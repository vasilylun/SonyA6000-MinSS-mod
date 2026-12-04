#!/usr/bin/env python3
"""
Convert a Sony A6000 native HUD / menu framebuffer dump (640x480 LE RGBA4444)
into both an opaque dark-background PNG and a transparent RGBA PNG.

Usage:
    python3 convert_hud.py [input_raw] [output_prefix]

Defaults:
    input_raw     = /tmp/fb_a.raw
    output_prefix = /tmp/hud  (writes /tmp/hud_dark.png and /tmp/hud_transparent.png)
"""

import struct
import sys
import zlib

W, H = 640, 480


def save_png(path, w, h, data, channels):
    def chunk(tag, payload):
        return (
            struct.pack(">I", len(payload))
            + tag
            + payload
            + struct.pack(">I", zlib.crc32(tag + payload) & 0xFFFFFFFF)
        )

    stride = w * channels
    raw = b"".join(b"\x00" + data[y * stride : (y + 1) * stride] for y in range(h))
    ihdr = struct.pack(">IIBBBBB", w, h, 8, 6 if channels == 4 else 2, 0, 0, 0)
    png = (
        b"\x89PNG\r\n\x1a\n"
        + chunk(b"IHDR", ihdr)
        + chunk(b"IDAT", zlib.compress(raw, 9))
        + chunk(b"IEND", b"")
    )
    with open(path, "wb") as f:
        f.write(png)


def main():
    in_path = sys.argv[1] if len(sys.argv) > 1 else "/tmp/fb_a.raw"
    out_prefix = sys.argv[2] if len(sys.argv) > 2 else "/tmp/hud"

    with open(in_path, "rb") as f:
        fa = f.read()

    expected = W * H * 2
    if len(fa) < expected:
        sys.exit(f"ERROR: {in_path} is {len(fa)} bytes (expected at least {expected})")

    rgba = bytearray(W * H * 4)
    dark = bytearray(W * H * 3)
    for i in range(W * H):
        v = fa[2 * i] | (fa[2 * i + 1] << 8)
        r = ((v >> 12) & 0xF) * 17
        g = ((v >> 8) & 0xF) * 17
        b = ((v >> 4) & 0xF) * 17
        a = (v & 0xF) * 17
        rgba[4 * i : 4 * i + 4] = bytes((r, g, b, a))
        dark[3 * i : 3 * i + 3] = bytes(
            ((r * a + 127) // 255, (g * a + 127) // 255, (b * a + 127) // 255)
        )

    dark_path = f"{out_prefix}_dark.png"
    trans_path = f"{out_prefix}_transparent.png"
    save_png(dark_path, W, H, dark, 3)
    save_png(trans_path, W, H, rgba, 4)
    print(f"Saved {dark_path} and {trans_path}")


if __name__ == "__main__":
    main()
