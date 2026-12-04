import struct, subprocess

base = "firmware/unpacked/a6000_321/firmware.tar_unpacked/0700_part_image/dev"
avcam = open(base + "/nflasha3_unpacked_unpacked/av-cam.bin", "rb").read()
BASE = 0x43541000

# Check strings mentioning idt_cam, sabin, program, psenzu, overlay, lens in av-cam.bin and nflasha15!
for term in [b"idt_cam", b"sabin", b"av-cam", b"liro", b"ORIL", b"LensAberration"]:
    i = avcam.find(term)
    if i != -1:
        end = avcam.find(b"\x00", i, i+80)
        print(f"av-cam.bin string {term} @ 0x{BASE+i:08x}: {avcam[i:end]}")

# Check the 4 pointers near 0x43541000 header!
# Earlier: +0x0c=0x43541044, +0x10=0x43541058, +0x14=0x435410b4, +0x18=0x43541068...
# Wait: what is at 0x43adccf0..0x43adcd20?
# 43adcce8: b.w 0x436dd064
# 43adccec: b.w 0x436dd0f8
# ...
# 43adcd08: b.w 0x436dd2c4
# 43adcd0c: movs r0, #0; bx lr
# 43adcd10: movs r0, #0; bx lr
# 43adcd14: movs r0, #0; bx lr
# 43adcd18: movs r0, #0; bx lr
# WAIT A SECOND!! Check 0x43adcd0c in `idt_cam.bin` or `nflasha15` or `nflasha7`!
# Better yet, check ALL symbols/strings in `liro.ko`!
liro = open(base + "/nflasha15_unpacked_unpacked/kmod/liro.ko", "rb").read()
print("\nliro.ko size:", len(liro))
# Find strings in idt_cam.bin
idt = open(base + "/nflasha3_unpacked_unpacked/sabin/idt_cam.bin", "rb").read()
import re
strs = re.findall(rb"[ -~]{6,}", idt)
print("idt_cam.bin strings (first 25):", strs[:25])

# WAIT A SECOND! Check if `av-cam.bin` has ANY other occurrences of `0x438d9cc0` or `0x438d9530` or `0x43f7d586`
# AND check what 0x436efb24 loads! GOT+0x60b8 -> 0x43e84b2c!
# Let's disassemble 0x436ef7c0..0x436ef860 (where 0x60b8 is used!)
