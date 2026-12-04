import struct

cx = open("firmware/unpacked/a6000_321/firmware.tar_unpacked/0110_backup/SYSMUSASHI-DSLR/DM_UUD3/CX77500_ALLLANG.bin", "rb").read()
data_off = struct.unpack_from("<I", cx, 0x18)[0] # 0x19ce0
num_props = struct.unpack_from("<I", cx, 0x14)[0] # 0x430f

# Check exact start of 6-byte table: 0x19ccc - num_props*6 = ?
# Wait: last entry ends at 0x19ccc: 0x19ccc - 0x430f*6 = 0x19ccc - 0x1925a = 0xa72!
# Wait: 0xa6c + 0x430f*6 = 0x19cc6! Let's print 0xa58..0xa98!
print("Around 0xa58..0xa98:")
for off in range(0xa58, 0xa98, 2):
    h = struct.unpack_from("<H", cx, off)[0]
    print(f"  0x{off:04x}: 0x{h:04x}", end="\n" if (off % 16 == 14) else "")
print()

# Wait: look at 0x13d0..0x13f0 earlier:
#   0x013d0: 00000403  -> bytes: 03 04 00 00
#   0x013d4: 040373b0  -> bytes: b0 73 03 04
#   0x013d8: 73b40000  -> bytes: 00 00 b4 73
# OH!! 6-byte entries!
# Entry A @ 0x13d0: [03 04] [00 00 b0 73] -> wait: little endian!
# Byte 0 = 0x03 (flags/type?), Byte 1 = 0x04 (size = 4 bytes!), Bytes 2..5 = u32 offset (0x000073b0? No, wait: 00 00 b0 73 = 0x73b00000? NO!
# Look at consecutive entries:
# 0x13d0: 03 04  |  00 00  |  b0 73  --> 73b0 -> 73b4 -> 73b8 -> 73bc -> 73c0!
# Offset is at bytes [4..5] (or u32 [2..5] = 0x000073b0 if big-endian? NO: bytes 0x13d0..0x13d5 = 03 04 00 00 b0 73 -> NO!
# 0x13d4 is b0 73 03 04 -> b0 73 is at 0x13d4..0x13d5, 03 04 is at 0x13d6..0x13d7, 00 00 is at 0x13d8..0x13d9, b4 73 is at 0x13da..0x13db!
# WAIT A SECOND! Look at 0x13d2..0x13d8:
#   0x13d0: 03 04 (size=4, attr=3)
#   0x13d2: 00 00 (hi16 of offset?!) -> 00 00 b0 73 is NOT u32 LE 0x73b0; u32 LE 0x000073b0 would be b0 73 00 00!
# Look at 0x13d4..0x13d9:
#   0x13d4: b0 73 (lo16 of offset = 0x73b0!)
#   0x13d6: 03 04 (attr=3, size=4!)
#   0x13d8: 00 00 (hi16 of offset = 0x0000!)
#   0x13da: b4 73 (lo16 of offset = 0x73b4!)
# WAIT! Look at 0x13d8..0x13db: 0x73b40000 -> bytes 00 00 b4 73!
# So the 6 bytes starting at 0x13d6 are: [03] [04] [00 00] [b4 73] -> u8 attr, u8 size, u16 offset_hi, u16 offset_lo? OR [b0 73] [03 04] [00 00] -> wait:
# Check 0x19cbc..0x19ccb:
#   0x19cbc: 010d02a4 -> a4 02 0d 01
#   0x19cc0: 02a50000 -> 00 00 a5 02
#   0x19cc4: 0000010d -> 0d 01 00 00
#   0x19cc8: 010d02a6 -> a6 02 0d 01  <-- WAIT! 0x02a6 + 1 = 0x02a7! And file data_size is 0x0b65c7! Wait: 0x0b02a7?!
# Let's print the 6-byte entries at 0xa6c, 0x13d0, and 0x19ca0 as raw bytes!
for start in [0xa68, 0x13cc, 0x19ca0]:
    print(f"\nRaw bytes from 0x{start:x}:")
    for off in range(start, start + 48, 6):
        b = cx[off:off+6]
        print(f"  0x{off:05x}: {b.hex()}  u8s={list(b)}  u16s={struct.unpack('<3H', b)}")
