import struct, os

print("Scanning ALL files in firmware/unpacked/a6000_321 for ProgramLine structs (strict AND relaxed):")
for root, _, files in os.walk("firmware/unpacked/a6000_321"):
    for fn in files:
        fp = os.path.join(root, fn)
        try:
            sz = os.path.getsize(fp)
            if sz < 202 or sz > 30_000_000: continue
            d = open(fp, "rb").read()
            hits = []
            for off in range(0, len(d) - 202, 2):
                n = d[off]
                pad = d[off+1]
                if not (4 <= n <= 20 and pad == 0):
                    continue
                i1_0, i1_1, i1_2, i1_3 = struct.unpack_from("<4H", d, off + 0x02)
                i2_0, i2_1, i2_2, i2_3 = struct.unpack_from("<4H", d, off + 0x2a)
                s0, s1, s2, s3 = struct.unpack_from("<4H", d, off + 0x52)
                a0, a1, a2, a3 = struct.unpack_from("<4H", d, off + 0x7a)
                if (i1_0 == i1_1 == i1_2 and i2_0 == i2_1 == i2_2 and
                    s0 == s1 and s1 < s2 and
                    a0 < a1 and a1 == a2 and
                    0x0400 <= s0 <= 0x2000 and 0x0800 <= s2 <= 0x2400 and
                    0x0400 <= a0 <= 0x1600 and 0x0400 <= a1 <= 0x1600):
                    hits.append(off)
            if hits:
                print(f"  HIT ({len(hits)}x) in {fp}")
                for off in hits[:5]:
                    n = d[off]
                    i1 = struct.unpack_from(f"<{n}H", d, off + 0x02)
                    i2 = struct.unpack_from(f"<{n}H", d, off + 0x2a)
                    sh = struct.unpack_from(f"<{n}H", d, off + 0x52)
                    ag = struct.unpack_from(f"<{n}H", d, off + 0x7a)
                    print(f"    @0x{off:x} (n={n}): iris1={[hex(x) for x in i1]} shut={[hex(x) for x in sh]} agc={[hex(x) for x in ag]}")
        except Exception:
            pass
