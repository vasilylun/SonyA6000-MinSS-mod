import struct

avcam = open("firmware/unpacked/a6000_321/firmware.tar_unpacked/0700_part_image/dev/nflasha3_unpacked_unpacked/av-cam.bin", "rb").read()
cx = open("firmware/unpacked/a6000_321/firmware.tar_unpacked/0110_backup/SYSMUSASHI-DSLR/DM_UUD3/CX77500_ALLLANG.bin", "rb").read()
BASE = 0x43541000

# 1. What BK4 property contains offset 0x2b451?
num_groups = struct.unpack_from("<I", cx, 0x10)[0]
for g in range(num_groups):
    cnt, start = struct.unpack_from("<HI", cx, 0x100 + g * 6)
    for idx in range(cnt):
        poff = 0xa74 + (start + idx) * 6
        raw = cx[poff:poff+6]
        foff = raw[0] | (raw[1] << 8) | (raw[2] << 16)
        raw2 = cx[poff+6:poff+12]
        foff2 = raw2[0] | (raw2[1] << 8) | (raw2[2] << 16)
        if foff <= 0x2b451 < foff2:
            print(f"CX77500 offset 0x2b451 is in BK4 ID 0x{g:04x}{idx:04x}, foff=0x{foff:x}..0x{foff2:x} (len={foff2-foff})")
            blob = cx[foff:foff2]
            print("  raw around hit:", cx[0x2b451-32:0x2b451+64].hex())

# 2. Search av-cam.bin for ProgramLine-like structs!
# Remember from 0x438d984c..0x438d98f0:
#   +0x00: u8 num_points (between 4 and 20)
#   +0x01: u8 pad (0)
#   +0x02..+0x29: u16 iris1[20]
#   +0x2a..+0x51: u16 iris2[20]
#   +0x52..+0x79: u16 shut[20]
#   +0x7a..+0xa1: u16 agc[20]
#   +0xa2..+0xc9: u16 sum[20] (optional/computed)
# And in 0x438d98c0..0x438d98e0:
#   diff[1] == 8 (agc changes between pt 0 and pt 1 -> agc[0] < agc[1], shut[0]==shut[1], iris1[0]==iris1[1]!)
#   diff[2] == 4 (shut changes between pt 1 and pt 2 -> shut[1] < shut[2], agc[1]==agc[2], iris1[1]==iris1[2]!)
#   diff[3] & 3 != 0 (iris changes between pt 2 and pt 3!)
# WHOA!! That signature is ULTRA-SPECIFIC!! Let's scan ALL of av-cam.bin for that exact 202-byte struct!!
print("\nScanning av-cam.bin for exact ProgramLine structs matching 0x438d98c0 invariants:")
hits = []
for off in range(0, len(avcam) - 202, 2):
    n = avcam[off]
    pad = avcam[off+1]
    if not (4 <= n <= 20 and pad == 0):
        continue
    i1_0, i1_1, i1_2, i1_3 = struct.unpack_from("<4H", avcam, off + 0x02)
    i2_0, i2_1, i2_2, i2_3 = struct.unpack_from("<4H", avcam, off + 0x2a)
    s0, s1, s2, s3 = struct.unpack_from("<4H", avcam, off + 0x52)
    a0, a1, a2, a3 = struct.unpack_from("<4H", avcam, off + 0x7a)
    # Check:
    # pt0->pt1: only agc changes (a0 != a1, s0==s1, i1_0==i1_1, i2_0==i2_1)
    # pt1->pt2: only shut changes (s1 != s2, a1==a2, i1_1==i1_2, i2_1==i2_2)
    # pt2->pt3: iris1 or iris2 changes
    if (i1_0 == i1_1 == i1_2 and i2_0 == i2_1 == i2_2 and
        s0 == s1 and s1 != s2 and
        a0 != a1 and a1 == a2 and
        (i1_2 != i1_3 or i2_2 != i2_3) and
        0x0800 <= s0 <= 0x2000 and 0x0800 <= s2 <= 0x2200 and
        0x0400 <= a0 <= 0x1400 and 0x0400 <= a1 <= 0x1400):
        hits.append(BASE + off)

print(f"Found {len(hits)} exact ProgramLine structs in av-cam.bin!!")
for va in hits[:15]:
    off = va - BASE
    n = avcam[off]
    i1 = struct.unpack_from(f"<{n}H", avcam, off + 0x02)
    i2 = struct.unpack_from(f"<{n}H", avcam, off + 0x2a)
    sh = struct.unpack_from(f"<{n}H", avcam, off + 0x52)
    ag = struct.unpack_from(f"<{n}H", avcam, off + 0x7a)
    print(f"\n  PL @ 0x{va:08x} (n={n}):")
    print("    iris1:", [hex(x) for x in i1])
    print("    shut :", [hex(x) for x in sh])
    print("    agc  :", [hex(x) for x in ag])
