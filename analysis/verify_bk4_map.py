import struct

cx = open("firmware/unpacked/a6000_321/firmware.tar_unpacked/0110_backup/SYSMUSASHI-DSLR/DM_UUD3/CX77500_ALLLANG.bin", "rb").read()
avcam = open("firmware/unpacked/a6000_321/firmware.tar_unpacked/0700_part_image/dev/nflasha3_unpacked_unpacked/av-cam.bin", "rb").read()
BASE = 0x43541000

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

# Check all 148 entries in av-cam.bin table:
# IDs at 0x43ff2fac, ptrs at 0x43ff3200
entries = []
for i in range(148):
    pid = struct.unpack_from("<I", avcam, 0x43ff2fac - BASE + i*4)[0]
    ptr = struct.unpack_from("<I", avcam, 0x43ff3200 - BASE + i*4)[0]
    blob = read_bk4_prop(pid)
    entries.append((ptr, pid, len(blob) if blob else -1, i))

entries.sort()
print("Checking sorted RAM addresses vs BK4 sizes (first 25 and around cfg2/sl):")
for k in range(len(entries)):
    ptr, pid, sz, i = entries[k]
    gap = entries[k+1][0] - ptr if k+1 < len(entries) else -1
    if k < 15 or pid in (0x0003006a, 0x00030087) or (k > 0 and entries[k-1][1] in (0x0003006a, 0x00030087)):
        print(f"  ptr=0x{ptr:08x} next_gap=0x{gap:04x} ({gap:4d})  BK4_size=0x{sz:04x} ({sz:4d})  pid=0x{pid:08x} idx={i}")

# Wait! Check off-by-one in group index! What is group 2 vs group 3?
print("\nChecking BK4 groups 0..8:")
for g in range(10):
    cnt, start = struct.unpack_from("<HI", cx, 0x100 + g * 6)
    print(f"  g={g}: cnt=0x{cnt:04x} ({cnt}) start=0x{start:04x}")
