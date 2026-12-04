import struct

cx = open("firmware/unpacked/a6000_321/firmware.tar_unpacked/0110_backup/SYSMUSASHI-DSLR/DM_UUD3/CX77500_ALLLANG.bin", "rb").read()

def inspect_prop(pid, name):
    grp = (pid >> 16) & 0xffff
    idx = pid & 0xffff
    cnt, start = struct.unpack_from("<HI", cx, 0x100 + grp * 6)
    poff = 0xa74 + (start + idx) * 6
    raw = cx[poff:poff+6]
    foff = raw[0] | (raw[1] << 8) | (raw[2] << 16)
    sz_lo = raw[3]
    flags = raw[4]
    b5 = raw[5]
    # Also check NEXT prop's foff!
    raw_next = cx[poff+6:poff+12]
    foff_next = raw_next[0] | (raw_next[1] << 8) | (raw_next[2] << 16)
    actual_len = foff_next - foff
    blob = cx[foff:foff_next]
    print(f"\n=== {name} (ID 0x{pid:08x}) ===")
    print(f"  raw={raw.hex()}  foff=0x{foff:06x}  foff_next=0x{foff_next:06x}  actual_len={actual_len} (0x{actual_len:x})  sz_lo=0x{sz_lo:02x} flags=0x{flags:02x} b5=0x{b5:02x}")
    for i in range(0, min(len(blob), 288), 16):
        ch = blob[i:i+16]
        print(f"  +0x{i:03x}: " + " ".join(f"{x:02x}" for x in ch))
    return blob

sl = inspect_prop(0x0003006a, "sl (0x43f74a42)")
cfg2 = inspect_prop(0x00030087, "cfg2 (0x43f6b7de)")
p8e = inspect_prop(0x0003008e, "next after cfg2 (0x43f6b8de)")
p72 = inspect_prop(0x00030072, "0x43e95950 (gap 0x100)")
p00 = inspect_prop(0x00030000, "0x43e964a4 (gap 0x600)")
