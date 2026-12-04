import struct

cx = open("firmware/unpacked/a6000_321/firmware.tar_unpacked/0110_backup/SYSMUSASHI-DSLR/DM_UUD3/CX77500_ALLLANG.bin", "rb").read()

# Group 0 at 0x10c, num_groups at 0x10 = 0x193 (403), num_props at 0x14 = 0x430f (17167), data_off at 0x18 = 0x19ce0
num_groups = struct.unpack_from("<I", cx, 0x10)[0]
num_props  = struct.unpack_from("<I", cx, 0x14)[0]
data_off   = struct.unpack_from("<I", cx, 0x18)[0]
print(f"num_groups={num_groups} (0x{num_groups:x}), num_props={num_props} (0x{num_props:x}), data_off=0x{data_off:x}")

# Check exact offset where group table ends and property entries start!
# Wait: 0x108 might be group 0? Let's check 0x100..0x120!
for off in range(0x100, 0x128, 4):
    w = struct.unpack_from("<I", cx, off)[0]
    print(f"  0x{off:04x}: 0x{w:08x}")

# Notice group 0 @ 0x10c: cA=9, sA=0, cB=0x140, sB=9 -> total 0x149
# Let's scan forward from 0x10c in 12-byte steps until sB+cB == num_props!
last_g = 0
for g in range(num_groups + 5):
    off = 0x10c + g * 12
    cA, sA, z0, cB, sB, z1 = struct.unpack_from("<6H", cx, off)
    if sB + cB == num_props:
        print(f"Matched num_props at g={g} (off=0x{off:x}, next=0x{off+12:x}): cA={cA} sA=0x{sA:x} cB={cB} sB=0x{sB:x}")
        last_g = g
        break

g_end = 0x10c + num_groups * 12
print(f"g_end (0x10c + {num_groups}*12) = 0x{g_end:x}")
print(f"data_off - g_end = 0x{data_off - g_end:x} = {data_off - g_end}, num_props*6 = {num_props*6}")
# Wait! Look at 0x19ce0 - 0x430f*6 = 0xa86, vs 0x19ce0 - 0x13f0 = 0x188f0!
# What is 0x188f0 / 0x430f? Wait: let's inspect bytes around 0x13d0..0x1460 and around data_off - 0x40 .. data_off + 0x40!
print("\nAround g_end (0x13d0..0x1460):")
for off in range(0x13d0, 0x1460, 4):
    w = struct.unpack_from("<I", cx, off)[0]
    print(f"  0x{off:05x}: 0x{w:08x}")

print("\nAround data_off (0x19ca0..0x19d20):")
for off in range(data_off - 0x40, data_off + 0x40, 4):
    w = struct.unpack_from("<I", cx, off)[0]
    print(f"  0x{off:05x}: 0x{w:08x}")
