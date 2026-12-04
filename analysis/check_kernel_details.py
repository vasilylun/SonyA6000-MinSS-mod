import struct, subprocess

base = "firmware/unpacked/a6000_321/firmware.tar_unpacked/0700_part_image/dev"
liro_path = base + "/nflasha15_unpacked_unpacked/kmod/liro.ko"
vmlinux = open(base + "/nflasha3_unpacked_unpacked/vmlinux.bin", "rb").read()
VM_BASE = 0x40038000

# 1. Inspect liro.ko .gnu.linkonce.this_module and __param!
print("=== liro.ko .gnu.linkonce.this_module ===")
print(subprocess.check_output(["arm-linux-gnu-objdump", "-s", "-j", ".gnu.linkonce.this_module", liro_path], text=True))
print("=== liro.ko __param + relocations ===")
print(subprocess.check_output(["arm-linux-gnu-objdump", "-s", "-j", "__param", liro_path], text=True))
print(subprocess.check_output(["arm-linux-gnu-readelf", "-r", liro_path], text=True).split("Relocation section '.rel__param'")[1].split("\n\n")[0])

# 2. Inspect cpu_cache struct at 0x4036af84 in vmlinux.bin!
print("=== cpu_cache @ 0x4036af84 (12 function pointers) ===")
# Linux 3.0 arch/arm/include/asm/cacheflush.h struct cpu_cache_fns:
#  +0x00: flush_icache_all
#  +0x04: flush_kern_all
#  +0x08: flush_user_all
#  +0x0c: flush_user_range
#  +0x10: coherent_kern_range
#  +0x14: coherent_user_range
#  +0x18: flush_kern_dcache_area
#  +0x1c: dma_map_area
#  +0x20: dma_unmap_area
#  +0x24: dma_flush_range
names = [
    "flush_icache_all", "flush_kern_all", "flush_user_all", "flush_user_range",
    "coherent_kern_range", "coherent_user_range", "flush_kern_dcache_area",
    "dma_map_area", "dma_unmap_area", "dma_flush_range", "extra1", "extra2"
]
ptrs = {}
for i, nm in enumerate(names):
    va = struct.unpack_from("<I", vmlinux, 0x4036af84 - VM_BASE + i*4)[0]
    ptrs[nm] = va
    print(f"  +0x{i*4:02x} {nm:24s}: 0x{va:08x}")

# Disassemble flush_icache_all and coherent_kern_range and write_mem!
def disasm_vm(start, end):
    off_s = start - VM_BASE
    off_e = end - VM_BASE
    cmd = ["arm-linux-gnu-objdump", "-D", "-b", "binary", "-m", "armv7",
           f"--adjust-vma=0x{VM_BASE:x}", f"--start-address=0x{start:x}", f"--stop-address=0x{end:x}",
           base + "/nflasha3_unpacked_unpacked/vmlinux.bin"]
    return subprocess.check_output(cmd, text=True)

for nm in ["flush_icache_all", "coherent_kern_range"]:
    va = ptrs[nm]
    if 0x40038000 <= va < 0x40380000:
        print(f"\n=== {nm} @ 0x{va:08x} ===")
        print(disasm_vm(va, va + 0x50))

print("\n=== write_mem @ 0x401b4440 ===")
print(disasm_vm(0x401b4440, 0x401b44f0))
