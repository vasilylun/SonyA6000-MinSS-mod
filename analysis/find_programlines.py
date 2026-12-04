import struct, os, glob

base = "firmware/unpacked/a6000_321/firmware.tar_unpacked/0700_part_image/dev"
avcam = open(base + "/nflasha3_unpacked_unpacked/av-cam.bin", "rb").read()
BASE = 0x43541000

# 1. Check ALL references to 0x43adcd0c..0x43adcd18 (pointers, GOT, etc.)
for va in [0x43adcd0c, 0x43adcd0d, 0x43adcd10, 0x43adcd11, 0x43adcd14, 0x43adcd15, 0x43adcd18, 0x43adcd19, 0x436efb18, 0x436efb19]:
    p = struct.pack("<I", va)
    hits = []
    pos = 0
    while True:
        i = avcam.find(p, pos)
        if i == -1: break
        hits.append(hex(BASE + i))
        pos = i + 4
    if hits:
        print(f"Direct ref to 0x{va:08x}: {hits}")

# 2. Check what idt_cam.bin is!
idt = open(base + "/nflasha3_unpacked_unpacked/sabin/idt_cam.bin", "rb").read()
print("\nidt_cam.bin len=", hex(len(idt)), "first 64 bytes:", idt[:64].hex())

# 3. WAIT A SECOND! Check if 0x43adcd0c..0x43adcd18 is part of a table of functions, AND check who calls 0x438dbd22's enclosing function!
# Find start of function containing 0x438dbd22 (scan backwards for push/stmdb)
# Better yet, check ALL occurrences of 0x43f7d8b0 (AE_Cap) and 0x43f7d650 (AE_Mon) via PC-rel or direct!
# Wait: earlier we saw 0x4400eab4 = 0x43f7d8b0! What is 0x4400eaa0..0x4400eae0?
# 0x4400eac8: 0x438e10fd -> THUMB FUNCTION!
# AND check if 0x436efb2e is ACTUALLY bl 0x43adcd0c, OR WAIT:
# Let's check what 0x436efb18's neighbor functions around 0x436efa00..0x436efb18 do!
# AND check if ANY file in the entire unpacked firmware has 202-byte ProgramLines!
print("\nSearching ALL files in unpacked firmware for ProgramLine signature (e.g. 0x1c00 + 0x1000 in 202-byte layout):")
for root, _, files in os.walk("firmware/unpacked/a6000_321"):
    for fn in files:
        fp = os.path.join(root, fn)
        try:
            sz = os.path.getsize(fp)
            if sz < 200 or sz > 30_000_000: continue
            d = open(fp, "rb").read()
            # Look for repeating 0x1c00 0x1c00 or 0x1bf8 0x1bf8 AND 0x1000 0x1000 within 40 bytes (shut[] followed by agc[] at +40!)
            # In struct ProgramLine: shut is at +0x52 (40 bytes), agc is at +0x7a (40 bytes)
            # So shut[0..2] (at +0x52) might have 0x1c00 or 0x1bf8, and +40 bytes later agc[0..2] has 0x0800..0x1000!
            pos = 0
            cnt = 0
            first_hit = None
            while True:
                i = d.find(b"\x00\x1c\x00\x1c", pos)
                if i == -1: break
                # check if +40 bytes has 0x1000 (ISO 100) or 0x0800..0x1000
                if i + 44 < len(d):
                    a0, a1 = struct.unpack_from("<HH", d, i + 40)
                    if 0x0700 <= a0 <= 0x1100 and 0x0700 <= a1 <= 0x1100 and a0 <= a1:
                        cnt += 1
                        if first_hit is None: first_hit = i
                pos = i + 2
            if cnt > 0:
                print(f"  HIT ({cnt}x, first @0x{first_hit:x}): {fp}")
        except Exception:
            pass
