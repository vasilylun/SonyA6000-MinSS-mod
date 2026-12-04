import struct

avcam = open("firmware/unpacked/a6000_321/firmware.tar_unpacked/0700_part_image/dev/nflasha3_unpacked_unpacked/av-cam.bin", "rb").read()
BASE = 0x43541000
GOT = 0x4401eee4

# 1. Inspect 0x43bc2e10 struct!
print("0x43bc2e10 struct (32 bytes):")
for off in range(0, 32, 4):
    print(f"  +0x{off:02x}: 0x{struct.unpack_from('<I', avcam, 0x43bc2e10-BASE+off)[0]:08x}")

# 2. Check ALL occurrences of 0x43f7d8b0 (AE_Cap), 0x43f7d650 (AE_Mon), 0x43f7d71c (AE_Lock), 0x43f7d7e6 (AE_Scan) via PC-rel or GOT!
# In Thumb-2, ldr rX, [pc, #imm] loads delta, then add rX, pc (at addr A) computes A+4+delta = target!
# Let's scan for ANY 32-bit word in .text (0x43541000..0x43c00000) that equals (target - (va + k)) for small k in [-256..+256]!
# Actually simpler: check where 0x438d9cc0's parent starts, and search for all callers of it!
def find_bl_callers(target_va):
    callers = []
    for off in range(0, len(avcam) - 4, 2):
        hw1, hw2 = struct.unpack_from("<HH", avcam, off)
        if (hw1 & 0xf800) == 0xf000 and (hw2 & 0xd000) == 0xd000:
            S = (hw1 >> 10) & 1
            imm10 = hw1 & 0x3ff
            J1 = (hw2 >> 13) & 1
            J2 = (hw2 >> 11) & 1
            imm11 = hw2 & 0x7ff
            I1 = (~(J1 ^ S)) & 1
            I2 = (~(J2 ^ S)) & 1
            imm = (S << 24) | (I1 << 23) | (I2 << 22) | (imm10 << 12) | (imm11 << 1)
            if S: imm -= (1 << 25)
            if BASE + off + 4 + imm == target_va:
                callers.append(BASE + off)
    return callers

# Wait: also check ALL refs to 0x43c1ec2a (focal length table!)
# Remember 0x438d94d4 referenced 0x43c1ec2a! Are there OTHER functions referencing 0x43c1ec2a or 0x438d94d4?
print("\nCallers of 0x438d94d4 (focal length table lookup):", [hex(c) for c in find_bl_callers(0x438d94d4)])
print("Callers of 0x43b2199c:", [hex(c) for c in find_bl_callers(0x43b2199c)])
print("Callers of 0x43b219ac:", [hex(c) for c in find_bl_callers(0x43b219ac)])
print("Callers of 0x436f0d60:", [hex(c) for c in find_bl_callers(0x436f0d60)])
print("Callers of 0x43709220:", [hex(c) for c in find_bl_callers(0x43709220)])
print("Callers of 0x4370922c (is_mount_2!):", [hex(c) for c in find_bl_callers(0x4370922c)])

# WAIT A SECOND!! Check what 0x436efb18 ACTUALLY DOES if r3 == 2?!
# Wait: look at 0x436efb28 again:
# 436efb24: ldr r3, [r3, r2]  -> r3 = 0x43e84b2c
# 436efb26: ldr r3, [r3, #0]  -> r3 = 0x43bc2e10
# 436efb28: ldr r3, [r3, #0]  -> r3 = [0x43bc2e10] = 2!!
# Wait: WHO WRITES TO 0x43e84b2c or 0x43bc2e10?!
# Wait: 0x43bc2e10 is in .rodata (0x43bc2e10)! Nobody writes to .rodata!
# WAIT A MINUTE! Look at 0x436efb18..0x436efb44 AGAIN!!
# Why did 0x436efb2a compare r3 with 1?!
# Let's check ALL functions that use GOT+0x60b8! Earlier we saw 20+ hits in 0x436ef...
# Let's check what 0x436efb18's neighbor 0x436ef9a0, 0x436efa18, 0x436efb4c, 0x436efc00 do!
print("\nChecking ALL refs to 0x60b8 in 0x436ef000..0x436f1000:")
pat = struct.pack("<I", 0x60b8)
pos = 0x436ef000 - BASE
while True:
    i = avcam.find(pat, pos, 0x436f2000 - BASE)
    if i == -1: break
    print(f"  0x{BASE+i:08x}")
    pos = i + 4

# ALSO check who calls 0x438db860..0x438db920 (start of 0x438dbd22's function!)
for cand in range(0x438db860, 0x438db960, 2):
    hw = struct.unpack_from("<H", avcam, cand - BASE)[0]
    if hw == 0xe92d or (hw & 0xff00) == 0xb500:
        cs = find_bl_callers(cand)
        if cs:
            print(f"Function @ 0x{cand:08x} callers: {[hex(x) for x in cs]}")
