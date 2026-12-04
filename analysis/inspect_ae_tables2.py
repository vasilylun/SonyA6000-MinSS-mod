import struct

avcam_path = "firmware/unpacked/a6000_321/firmware.tar_unpacked/0700_part_image/dev/nflasha3_unpacked_unpacked/av-cam.bin"
data = open(avcam_path, "rb").read()
BASE = 0x43541000
GOT = 0x4401eee4

# Check all functions around 0x436efa00..0x436efb60 and callers of 0x43adcd0c
# Wait: check 0x438d9f68 bytes!
print("0x438d9f68 bytes:", data[0x438d9f68-BASE:0x438d9f68-BASE+4].hex())
# Check GOT+0x60b8 references
pat = struct.pack("<I", 0x60b8)
hits = []
pos = 0
while True:
    i = data.find(pat, pos)
    if i == -1: break
    hits.append(BASE + i)
    pos = i + 4
print("Refs to 0x60b8:", [hex(h) for h in hits[:20]])

# Check references to 0x43ff3200 (GOT entry 0x4401f080 -> offset 0x19c)
got_off = 0x4401f080 - GOT
print(f"0x43ff3200 is at GOT+{hex(got_off)}")

# Check the parallel table after 0x43ff345c!
# Wait: 0x43ff3200 has 148 entries, then 0x43ff3450=0, 0x43ff3454=0x43f6c482, 0x43ff3458=0, 0x43ff345c=0x00030000...
# Let's see how many 0x0003xxxx entries start at 0x43ff345c, and also before 0x43ff3200!
t_before_start = 0x43ff31fc
while t_before_start > BASE:
    v = struct.unpack_from("<I", data, t_before_start - 4 - BASE)[0]
    if 0x00010000 <= v <= 0x00ffffff:
        t_before_start -= 4
    else:
        break
print(f"ID table BEFORE 0x43ff3200: 0x{t_before_start:08x} .. 0x43ff31fc ({(0x43ff31fc - t_before_start)//4} entries)")

t_after_end = 0x43ff345c
while t_after_end < BASE + len(data):
    v = struct.unpack_from("<I", data, t_after_end - BASE)[0]
    if 0x00010000 <= v <= 0x00ffffff:
        t_after_end += 4
    else:
        break
print(f"ID table AFTER 0x43ff345c: 0x43ff345c .. 0x{t_after_end:08x} ({(t_after_end - 0x43ff345c)//4} entries)")

# Check entry #25 (sl) and #36 (cfg2) in BOTH ID tables!
for label, base_id in [("BEFORE", t_before_start), ("AFTER", 0x43ff345c)]:
    cnt = (0x43ff31fc - base_id)//4 if label == "BEFORE" else (t_after_end - base_id)//4
    print(f"  {label} count={cnt}: entry[25]=0x{struct.unpack_from('<I', data, base_id - BASE + 25*4)[0]:08x}, entry[36]=0x{struct.unpack_from('<I', data, base_id - BASE + 36*4)[0]:08x}")

# Check if there is a parallel pointer table BEFORE t_before_start or AFTER t_after_end!
print("Around t_before_start:")
for va in range(t_before_start - 16, t_before_start + 32, 4):
    print(f"  0x{va:08x}: 0x{struct.unpack_from('<I', data, va-BASE)[0]:08x}")
print("Around t_after_end:")
for va in range(t_after_end - 16, t_after_end + 32, 4):
    print(f"  0x{va:08x}: 0x{struct.unpack_from('<I', data, va-BASE)[0]:08x}")

# Also search av-cam.bin for the function that references GOT+0x19c (0x43ff3200)
pat2 = struct.pack("<I", got_off)
pos = 0
hits2 = []
while True:
    i = data.find(pat2, pos)
    if i == -1: break
    hits2.append(BASE + i)
    pos = i + 4
print(f"Refs to GOT+{hex(got_off)}: {[hex(h) for h in hits2[:20]]}")

# Parse BK4 format of CX77500_ALLLANG.bin!
cx_path = "firmware/unpacked/a6000_321/firmware.tar_unpacked/0110_backup/SYSMUSASHI-DSLR/DM_UUD3/CX77500_ALLLANG.bin"
cx = open(cx_path, "rb").read()
# Header: 0x0c='BK4\0', 0x10=u32?, 0x14=u32?, 0x18=u32?, 0x1c=u32?
print("\nBK4 header words:")
for off in range(0, 0x60, 4):
    w = struct.unpack_from("<I", cx, off)[0]
    print(f"  +0x{off:02x}: 0x{w:08x} ({w})")

# Search CX77500_ALLLANG.bin for 0x00030000..0x00030010 to find its directory table!
p3 = struct.pack("<I", 0x00030000)
idx = cx.find(p3)
print(f"\nFound 0x00030000 in CX77500_ALLLANG.bin at offset 0x{idx:x}")
if idx != -1:
    for off in range(max(0, idx - 32), idx + 96, 4):
        w = struct.unpack_from("<I", cx, off)[0]
        print(f"  +0x{off:06x}: 0x{w:08x}")
