import struct

avcam_path = "firmware/unpacked/a6000_321/firmware.tar_unpacked/0700_part_image/dev/nflasha3_unpacked_unpacked/av-cam.bin"
data = open(avcam_path, "rb").read()
BASE = 0x43541000
GOT = 0x4401eee4

# 1. Check GOT+0x60b8 and 0x436efb2e
g60b8 = struct.unpack_from("<I", data, GOT - BASE + 0x60b8)[0]
print(f"GOT+0x60b8 = 0x{g60b8:08x}, [g60b8] = 0x{struct.unpack_from('<I', data, g60b8 - BASE)[0]:08x}")

# Check 0x436efb2e raw bytes & decode Thumb-2 BL
hw1, hw2 = struct.unpack_from("<HH", data, 0x436efb2e - BASE)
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
target = 0x436efb2e + 4 + imm
print(f"0x436efb2e: hw1=0x{hw1:04x} hw2=0x{hw2:04x} -> target=0x{target:08x}")

# Check 0x436f0aa8
print(f"0x436f0aa8 bytes: {data[0x436f0aa8-BASE:0x436f0aa8-BASE+32].hex()}")

# 2. Find bounds of the pointer table containing 0x43ff3264 and 0x43ff3290
start = 0x43ff3200
while start >= BASE:
    v = struct.unpack_from("<I", data, start - 4 - BASE)[0]
    if 0x43e00000 <= v < 0x44030000:
        start -= 4
    else:
        break
end = 0x43ff3340
while end < BASE + len(data):
    v = struct.unpack_from("<I", data, end - BASE)[0]
    if 0x43e00000 <= v < 0x44030000:
        end += 4
    else:
        break
print(f"\nPointer table: 0x{start:08x} .. 0x{end:08x} ({(end-start)//4} entries)")
idx_sl = (0x43ff3264 - start) // 4
idx_cfg2 = (0x43ff3290 - start) // 4
print(f"  sl (0x43f74a42) is entry #{idx_sl} (0x{idx_sl:x})")
print(f"  cfg2 (0x43f6b7de) is entry #{idx_cfg2} (0x{idx_cfg2:x})")

print("Words before table:")
for va in range(start - 32, start, 4):
    v = struct.unpack_from("<I", data, va - BASE)[0]
    print(f"  0x{va:08x}: 0x{v:08x}")
print("Words after table:")
for va in range(end, end + 64, 4):
    v = struct.unpack_from("<I", data, va - BASE)[0]
    print(f"  0x{va:08x}: 0x{v:08x}")

# Find references to `start` in av-cam.bin (either absolute or GOT or PC-rel)
pat = struct.pack("<I", start)
pos = 0
hits = []
while True:
    i = data.find(pat, pos)
    if i == -1: break
    hits.append(BASE + i)
    pos = i + 4
print(f"Direct refs to table start 0x{start:08x}: {[hex(h) for h in hits]}")

# 3. Inspect CX77500_ALLLANG.bin header
cx_path = "firmware/unpacked/a6000_321/firmware.tar_unpacked/0110_backup/SYSMUSASHI-DSLR/DM_UUD3/CX77500_ALLLANG.bin"
cx = open(cx_path, "rb").read()
print(f"\nCX77500_ALLLANG.bin len={len(cx)} (0x{len(cx):x})")
print("Header 64 bytes:", cx[:64].hex())
print("Header ASCII:", repr(cx[:64]))

# Also check bk1.bak header
bk_path = "firmware/unpacked/a6000_321/firmware.tar_unpacked/0800_appli/setting/init_bk.bak_unpacked/data/backup/bk1.bak"
bk = open(bk_path, "rb").read()
print(f"\nbk1.bak len={len(bk)} (0x{len(bk):x})")
print("bk1 Header 64 bytes:", bk[:64].hex())
