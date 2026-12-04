#!/usr/bin/env python3
import sys, re, struct, subprocess

AV_PATH = "firmware/unpacked/a6000_321/firmware.tar_unpacked/0700_part_image/dev/nflasha3_unpacked_unpacked/av-cam.bin"
BASE = 0x43541000

def annotate(start_va, stop_va):
    av = open(AV_PATH, "rb").read()
    cmd = [
        "arm-linux-gnu-objdump", "-D", "-b", "binary", "-m", "arm", "-M", "force-thumb",
        f"--adjust-vma={hex(BASE)}", f"--start-address={hex(start_va)}", f"--stop-address={hex(stop_va)}",
        AV_PATH
    ]
    out = subprocess.check_output(cmd, text=True)
    lines = out.splitlines()
    # Track recent ldr rX, [pc, #imm] -> value
    reg_lit = {}
    for line in lines:
        m = re.match(r"\s*([0-9a-f]+):\s+([0-9a-f ]+)\t(.*)$", line)
        if not m:
            print(line)
            continue
        va = int(m.group(1), 16)
        ins = m.group(3)
        note = ""
        # Check ldr rX, [pc, #imm] @ (0xADDR)
        ml = re.search(r"ldr(?:\.w)?\s+(r\d+|sb|sl|fp|ip),\s*\[pc,\s*#-?\d+\].*\((0x[0-9a-f]+)\)", ins)
        if ml:
            reg = ml.group(1)
            pool_va = int(ml.group(2), 16)
            poff = pool_va - BASE
            if 0 <= poff <= len(av) - 4:
                val = struct.unpack_from("<i", av, poff)[0]
                uval = val & 0xffffffff
                reg_lit[reg] = (va, val, uval)
                note = f"  ; ={hex(uval)} (signed {val})"
        # Check add rX, pc
        ma = re.match(r"add\s+(r\d+|sb|sl|fp|ip),\s*pc", ins)
        if ma:
            reg = ma.group(1)
            if reg in reg_lit and (va - reg_lit[reg][0]) <= 32:
                _, sval, _ = reg_lit[reg]
                target = (va + 4 + sval) & 0xffffffff
                fo = target - BASE
                desc = f"-> VA 0x{target:08x}"
                if 0 <= fo < len(av) - 4:
                    if all(32 <= b < 127 or b in (9, 10, 13) for b in av[fo:fo+4]):
                        e = av.find(b"\x00", fo, fo+80)
                        if e != -1:
                            s = av[fo:e].decode("ascii", "ignore")
                            desc += f" STR {s!r}"
                    else:
                        w0, w1 = struct.unpack_from("<II", av, fo)
                        desc += f" [0x{w0:08x}, 0x{w1:08x}]"
                else:
                    desc += " (BSS/RAM)"
                note = f"  ; {desc}"
        print(line + note)

if __name__ == "__main__":
    s = int(sys.argv[1], 0)
    e = int(sys.argv[2], 0)
    annotate(s, e)
