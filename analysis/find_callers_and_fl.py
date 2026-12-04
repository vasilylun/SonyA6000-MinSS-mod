import struct

avcam_path = "firmware/unpacked/a6000_321/firmware.tar_unpacked/0700_part_image/dev/nflasha3_unpacked_unpacked/av-cam.bin"
data = open(avcam_path, "rb").read()
BASE = 0x43541000

def find_bl_callers(target_va):
    callers = []
    # Scan all halfwords for Thumb-2 BL/B.W (0xf000..0xf7ff followed by 0xd000..0xffff or 0x9000..0xbfff)
    for off in range(0, len(data) - 4, 2):
        hw1, hw2 = struct.unpack_from("<HH", data, off)
        if (hw1 & 0xf800) == 0xf000 and (hw2 & 0xd000) == 0xd000:
            S = (hw1 >> 10) & 1
            imm10 = hw1 & 0x3ff
            J1 = (hw2 >> 13) & 1
            J2 = (hw2 >> 11) & 1
            imm11 = hw2 & 0x7ff
            I1 = (~(J1 ^ S)) & 1
            I2 = (~(J2 ^ S)) & 1
            imm = (S << 24) | (I1 << 23) | (I2 << 22) | (imm10 << 12) | (imm11 << 1)
            if S:
                imm -= (1 << 25)
            pc = BASE + off + 4
            if pc + imm == target_va:
                callers.append(BASE + off)
    return callers

print("Callers of 0x438d9cc0:", [hex(c) for c in find_bl_callers(0x438d9cc0)])
print("Callers of 0x438d9530:", [hex(c) for c in find_bl_callers(0x438d9530)])
print("Callers of 0x43b219ac:", [hex(c) for c in find_bl_callers(0x43b219ac)])
print("Callers of 0x436efb18:", [hex(c) for c in find_bl_callers(0x436efb18)])

# Also search for strh/str with offset 0x51c (1308) in Thumb-2:
# strh.w Rt, [Rn, #0x51c] -> hw1 = 0xf8a0 | Rn, hw2 = (Rt<<12) | 0x51c
print("\nWriters to offset +0x51c (strh.w / str.w):")
for off in range(0, len(data) - 4, 2):
    hw1, hw2 = struct.unpack_from("<HH", data, off)
    if (hw1 & 0xfff0) in (0xf8a0, 0xf8c0) and (hw2 & 0x0fff) == 0x51c:
        rn = hw1 & 0xf
        rt = (hw2 >> 12) & 0xf
        op = "strh.w" if (hw1 & 0xfff0) == 0xf8a0 else "str.w"
        print(f"  0x{BASE+off:08x}: {op} r{rt}, [r{rn}, #0x51c]")

# Also search for 0x438d9530's flash mode strings (SBAUTO / SBON / SBSLOW / SBOFF) near Psenzu or anywhere in av-cam.bin
for s in [b"SBAUTO", b"SBOFF", b"SBSLOW", b"FocalLength", b"ProgramLine", b"Psenzu"]:
    pos = 0
    hits = []
    while True:
        i = data.find(s, pos)
        if i == -1: break
        # grab full string
        end = data.find(b"\x00", i, i+120)
        hits.append((hex(BASE+i), data[i:end]))
        pos = i + 1
    print(f"\nString {s}: {len(hits)} hits")
    for a, txt in hits[:10]:
        print(f"  {a}: {txt}")
