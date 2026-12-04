import struct, subprocess, os

base = "firmware/unpacked/a6000_321/firmware.tar_unpacked/0700_part_image/dev"
vmlinux = open(base + "/nflasha3_unpacked_unpacked/vmlinux.bin", "rb").read()
VM_BASE = 0x40038000

def disasm_vm(start, end):
    cmd = ["arm-linux-gnu-objdump", "-D", "-b", "binary", "-m", "armv7",
           f"--adjust-vma=0x{VM_BASE:x}", f"--start-address=0x{start:x}", f"--stop-address=0x{end:x}",
           base + "/nflasha3_unpacked_unpacked/vmlinux.bin"]
    return subprocess.check_output(cmd, text=True)

# 1. Find all references to cpu_cache (0x4036af84) in vmlinux.bin!
pat = struct.pack("<I", 0x4036af84)
pos = 0
refs = []
while True:
    i = vmlinux.find(pat, pos)
    if i == -1: break
    refs.append(VM_BASE + i)
    pos = i + 4
print("Refs to cpu_cache (0x4036af84):", [hex(r) for r in refs])

# Check code right before the first few refs (especially in .init or flush_icache_range callers)
# Better yet, search vmlinux for ARMv7 MCR p15, 0, Rt, c7, c11, 1 (DCCMVAU = 0xee07?f3b) and ICIMVAU (0xee07?f35)
# Wait: MCR p15, 0, r0, c7, c11, 1 = 0xee070f3b!
#       MCR p15, 0, r0, c7, c5, 1  = 0xee070f35!
for name, insn in [("DCCMVAU (c7,c11,1)", 0xee070f3b), ("ICIMVAU (c7,c5,1)", 0xee070f35), ("ICIALLUIS (c7,c1,0)", 0xee070f11)]:
    p = struct.pack("<I", insn)
    pos = 0
    hits = []
    while True:
        i = vmlinux.find(p, pos)
        if i == -1: break
        hits.append(VM_BASE + i)
        pos = i + 4
    print(f"ARMv7 {name}: {[hex(h) for h in hits]}")

# Find v7_cache_fns struct by looking for pointer to v7_coherent_kern_range (near DCCMVAU/ICIMVAU)!
p_ic = struct.pack("<I", 0xee070f35)
ic_pos = vmlinux.find(p_ic)
if ic_pos != -1:
    ic_va = VM_BASE + ic_pos
    print(f"\n=== Disasm around ICIMVAU @ 0x{ic_va:08x} ===")
    print(disasm_vm(ic_va - 0x40, ic_va + 0x40))

# Search for a table containing pointers into the v7 cache range (around ic_va)
if ic_pos != -1:
    print("Searching for v7_cache_fns table:")
    for off in range(0, len(vmlinux) - 40, 4):
        w4 = struct.unpack_from("<I", vmlinux, off + 16)[0]
        if ic_va - 0x60 <= w4 <= ic_va:
            vals = struct.unpack_from("<10I", vmlinux, off)
            if all(0x40038000 <= v <= 0x40200000 for v in vals[:10]):
                print(f"  v7_cache_fns @ 0x{VM_BASE+off:08x}:")
                for k, v in enumerate(vals):
                    print(f"    +0x{k*4:02x}: 0x{v:08x}")

# 2. Disassemble stop_machine @ 0x4009e97c!
print("\n=== stop_machine @ 0x4009e97c ===")
print(disasm_vm(0x4009e97c, 0x4009ea00))

# 3. Check rootfs /etc/fstab and /etc/init.d for /sys and /proc mounts
for root, _, files in os.walk("firmware/extracted/nflasha7_rootfs/etc"):
    for fn in files:
        fp = os.path.join(root, fn)
        try:
            txt = open(fp, errors="ignore").read()
            if "sysfs" in txt or "/sys" in txt or "proc" in txt:
                for line in txt.splitlines():
                    if any(k in line for k in ("sysfs", "/sys", "mount", "proc")):
                        print(f"  {fn}: {line.strip()}")
        except Exception:
            pass
