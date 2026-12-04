import struct, subprocess, re

base = "firmware/unpacked/a6000_321/firmware.tar_unpacked/0700_part_image/dev"
vmlinux = open(base + "/nflasha3_unpacked_unpacked/vmlinux.bin", "rb").read()
VM_BASE = 0x40038000

# 1. Check liro.ko strings & .modinfo & relocations in liro_init
liro_path = base + "/nflasha15_unpacked_unpacked/kmod/liro.ko"
out = subprocess.check_output(["arm-linux-gnu-readelf", "-p", ".modinfo", "-p", ".rodata.str1.1", liro_path], text=True)
print("=== liro.ko .modinfo + .rodata.str1.1 ===")
for line in out.splitlines()[:60]:
    print(" ", line)

# 2. Check initrd.img strings mentioning liro or av-cam or adr=
initrd = open(base + "/nflasha3_unpacked_unpacked/initrd.img", "rb").read()
for m in re.finditer(rb"[^\x00\n]{0,40}(?:liro|av-cam|0x8|0x43)[^\x00\n]{0,60}", initrd):
    s = m.group(0)
    if b"liro" in s or b"av-cam" in s:
        print("initrd:", s)

# 3. Check vmlinux.bin exported symbols (__ksymtab_strings) for cache / flush / proc / stop_machine / module!
print("\n=== vmlinux.bin interesting kernel symbols ===")
for kw in [b"flush_icache", b"coherent_kern", b"cpu_cache", b"cache_flush", b"create_proc", b"proc_create", b"remove_proc", b"printk", b"stop_machine", b"__pv_phys_offset", b"dma_sync", b"v7_coherent", b"smp_call_function", b"phys_to_virt"]:
    pos = 0
    found = set()
    while True:
        i = vmlinux.find(kw, pos)
        if i == -1: break
        s_start = vmlinux.rfind(b"\x00", max(0, i-40), i) + 1
        s_end = vmlinux.find(b"\x00", i, i+60)
        if s_end != -1:
            sym = vmlinux[s_start:s_end]
            if all(32 <= b < 127 for b in sym):
                found.add(sym.decode())
        pos = i + 1
    if found:
        print(f"  {kw.decode()}: {sorted(found)[:15]}")

# 4. Check vmlinux.bin write_mem (0x401b4440) and read_mem (0x401b4568) and mmap_mem (0x401b4668)!
# Also check __pv_phys_offset / PHYS_OFFSET in vmlinux.bin!
# Look for "cxd90014" or "mem=" or "PHYS" strings in vmlinux
print("\n=== vmlinux.bin memory / boot strings ===")
for kw in [b"cxd90014", b"DDR", b"liro", b"ORIL", b"0x80000000", b"0x40000000", b"PAGE_OFFSET", b"mem="]:
    pos = 0
    hits = []
    while True:
        i = vmlinux.find(kw, pos)
        if i == -1: break
        s_start = vmlinux.rfind(b"\x00", max(0, i-40), i) + 1
        s_end = vmlinux.find(b"\x00", i, i+80)
        if s_end != -1:
            sym = vmlinux[s_start:s_end]
            if len(sym) < 100 and all(32 <= b < 127 or b in (9, 10) for b in sym):
                hits.append(sym.decode(errors="replace").strip())
        pos = i + 1
    if hits:
        print(f"  {kw.decode()}: {hits[:8]}")
