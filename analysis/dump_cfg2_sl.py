import struct

cx = open("firmware/unpacked/a6000_321/firmware.tar_unpacked/0110_backup/SYSMUSASHI-DSLR/DM_UUD3/CX77500_ALLLANG.bin", "rb").read()
num_groups = struct.unpack_from("<I", cx, 0x10)[0] # 0x193 = 403
num_props  = struct.unpack_from("<I", cx, 0x14)[0] # 0x430f = 17167
PROP_BASE  = 0x100 + num_groups * 6 # 0xa72? Wait: 0xa74 was first! Let's check 0xa72 vs 0xa74!
# Wait: 0xa74 - 0x100 = 0x974; 403 * 6 = 0x972 -> 2 bytes padding or group table starts at 0x102?
# Wait: at 0x10c we had 09 00 00 00 00 00, at 0x112 we had 40 01 09 00 00 00, at 0x118 we had 00 00 49 01 00 00, at 0x11e we had fd 02 49 01 00 00!
# So 0x100 + g*6:
#   g=0 @ 0x100: c=0, s=0
#   g=1 @ 0x106: c=0, s=0
#   g=2 @ 0x10c: c=9, s=0
#   g=3 @ 0x112: c=0x140, s=9
#   g=4 @ 0x118: c=0, s=0x149
#   g=5 @ 0x11e: c=0x2fd, s=0x149
# And at g=402 @ 0x100 + 402*6 = 0xa6c: c=0, s=0x430f!
# Then 0xa72..0xa73 is 00 00 (4-byte alignment padding before prop table at 0xa74!).
# Verify: 0xa74 + (0x430f - 1)*6 = 0x19cc8 (last prop @ 0x0d02a6, size 1)!

def read_bk4_prop(prop_id):
    grp = (prop_id >> 16) & 0xffff
    idx = prop_id & 0xffff
    goff = 0x100 + grp * 6
    cnt, start = struct.unpack_from("<HI", cx, goff)
    if idx >= cnt:
        return None
    poff = 0xa74 + (start + idx) * 6
    raw = cx[poff:poff+6]
    foff = raw[0] | (raw[1] << 8) | (raw[2] << 16)
    size = raw[3] | (raw[4] << 8) | (raw[5] << 16)
    return cx[foff:foff+size]

# Verify by checking sizes of all 148 entries in av-cam.bin's table vs address spacing!
avcam = open("firmware/unpacked/a6000_321/firmware.tar_unpacked/0700_part_image/dev/nflasha3_unpacked_unpacked/av-cam.bin", "rb").read()
BASE = 0x43541000

for name, pid, target_va in [("sl (0x43f74a42)", 0x0003006a, 0x43f74a42), ("cfg2 (0x43f6b7de)", 0x00030087, 0x43f6b7de)]:
    blob = read_bk4_prop(pid)
    print(f"\n=== {name}  ID=0x{pid:08x}  len={len(blob)} (0x{len(blob):x}) ===")
    for i in range(0, len(blob), 16):
        chunk = blob[i:i+16]
        hexstr = " ".join(f"{b:02x}" for b in chunk)
        print(f"  +0x{i:03x}: {hexstr}")

cfg2 = read_bk4_prop(0x00030087)
print("\n=== KEY cfg2 (0x43f6b7de) FIELDS ===")
print(f"  cfg2[13] (0x0d) [JumpTable selector! 1=JT1, !=1=JT2]: {cfg2[13]}")
print(f"  cfg2[14] (0x0e): {cfg2[14]}")
print(f"  cfg2[26] (0x1a) [early return if 1 or 2!]:            {cfg2[26]}")
print(f"  cfg2[44] (0x2c): {cfg2[44]}")
print(f"  cfg2[45] (0x2d): {cfg2[45]}")
print(f"  cfg2[46] (0x2e): {cfg2[46]}")
print(f"  cfg2[72] (0x48): {cfg2[72]}")
print(f"  cfg2[129] (0x81) [splicer extra point mode]:          {cfg2[129] if len(cfg2)>129 else 'OOB'}")
print(f"  cfg2[132] (0x84):                                     {cfg2[132] if len(cfg2)>132 else 'OOB'}")
if len(cfg2) >= 152:
    print(f"  cfg2[144..151] u16s: {[hex(x) for x in struct.unpack_from('<4H', cfg2, 144)]}")

sl = read_bk4_prop(0x0003006a)
print("\n=== KEY sl (0x43f74a42) FIELDS ===")
if len(sl) >= 0x5a:
    print(f"  sl[0x50] (enable flag): {sl[0x50]}")
    print(f"  sl[0x52..0x59] u16s:    {[hex(x) for x in struct.unpack_from('<4H', sl, 0x52)]}")

# Also search ALL BK4 properties for ProgramLine-shaped data (202 bytes = 0xca or multiples, or shut/agc APEX patterns)!
print("\n=== Searching BK4 for ProgramLine-like properties (or size 0xca / multiples) ===")
for g in range(num_groups):
    cnt, start = struct.unpack_from("<HI", cx, 0x100 + g * 6)
    for idx in range(cnt):
        poff = 0xa74 + (start + idx) * 6
        raw = cx[poff:poff+6]
        foff = raw[0] | (raw[1] << 8) | (raw[2] << 16)
        size = raw[3] | (raw[4] << 8) | (raw[5] << 16)
        if size == 202 or (size >= 202 and size % 202 == 0):
            print(f"  Exact 202*N match: ID=0x{g:04x}{idx:04x} size={size} (N={size//202})")
        elif size >= 160 and size <= 12000:
            blob = cx[foff:foff+min(size, 256)]
            # check if 0x1c00 or 0x1bf8 appears with 0x1000
            if (b"\x00\x1c" in blob or b"\xf8\x1b" in blob) and b"\x00\x10" in blob:
                print(f"  APEX-like blob: ID=0x{g:04x}{idx:04x} size={size} first32={blob[:32].hex()}")
