import struct, subprocess

base = "firmware/unpacked/a6000_321/firmware.tar_unpacked/0700_part_image/dev"
liro_path = base + "/nflasha15_unpacked_unpacked/kmod/liro.ko"
vmlinux = open(base + "/nflasha3_unpacked_unpacked/vmlinux.bin", "rb").read()
VM_BASE = 0x40038000

print("=== liro.ko sections ===")
print(subprocess.check_output(["arm-linux-gnu-readelf", "-SW", liro_path], text=True))

print("=== liro.ko relocations in .gnu.linkonce.this_module ===")
print(subprocess.check_output(["arm-linux-gnu-readelf", "-r", liro_path], text=True).split("Relocation section '.rel.gnu.linkonce.this_module'")[1].split("\n\n")[0])

print("=== liro.ko UNDEFINED symbols (what liro.ko imports from vmlinux) ===")
syms = subprocess.check_output(["arm-linux-gnu-readelf", "-sW", liro_path], text=True)
for line in syms.splitlines():
    if " UND " in line:
        print(" ", line.strip())

# Check __ksymtab in vmlinux.bin!
# In Linux 3.0 ARM, struct kernel_symbol { unsigned long value; const char *name; } (8 bytes each).
# Let's locate __ksymtab_strings by searching for exact symbol names and finding pointers to them!
print("\n=== Checking exported kernel_symbol entries in vmlinux.bin ===")
check_syms = [
    "printk", "cpu_cache", "stop_machine", "smp_call_function",
    "create_proc_entry", "remove_proc_entry", "proc_create_data",
    "__copy_from_user", "__copy_to_user", "sprintf", "snprintf",
    "__memzero", "memcpy", "memset", "strncmp", "simple_strtoul", "simple_strtol",
    "schedule_work", "on_each_cpu", "outer_cache", "v7_coherent_kern_range",
    "__cpuc_coherent_kern_range", "flush_icache_range"
]
for name in check_syms:
    # find NUL-terminated string
    pat = b"\x00" + name.encode() + b"\x00"
    pos = 0
    found_ksym = []
    while True:
        i = vmlinux.find(pat, pos)
        if i == -1: break
        str_va = VM_BASE + i + 1
        # look for 4-byte pointer to str_va in vmlinux
        p = struct.pack("<I", str_va)
        ppos = 0
        while True:
            j = vmlinux.find(p, ppos)
            if j == -1: break
            if j >= 4 and (j % 4 == 0):
                val = struct.unpack_from("<I", vmlinux, j - 4)[0]
                if 0x40038000 <= val <= 0x40500000:
                    found_ksym.append((hex(VM_BASE + j - 4), hex(val)))
            ppos = j + 4
        pos = i + 1
    if found_ksym:
        print(f"  EXPORTED {name:26s}: {found_ksym[:3]}")
    else:
        print(f"  not found {name}")
