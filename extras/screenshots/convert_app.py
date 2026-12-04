#!/usr/bin/env python3
"""
Convert a Sony A6000 Android WindowServer framebuffer dump (ws_image_space,
640x480 32-bit RGBA8888 after 0x5080 header) into a PNG.

Usage:
    python3 convert_app.py [input_raw] [output_png] [--offset 0x5980] [--swap-rb]

Defaults:
    input_raw  = /tmp/fb_b.raw
    output_png = /tmp/app.png
    --offset   = 0x5980 (for skip=597688; use 0x5a80 for skip=597993, 0x5f80 for skip=599213)
"""

import argparse
import struct
import sys
import zlib

W, H = 640, 480


def save_png(path, w, h, data, channels=4):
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
    parser = argparse.ArgumentParser(description="Convert A6000 Android ws_image_space dump to PNG")
    parser.add_argument("input_raw", nargs="?", default="/tmp/fb_b.raw")
    parser.add_argument("output_png", nargs="?", default="/tmp/app.png")
    parser.add_argument(
        "--offset",
        type=lambda s: int(s, 0),
        default=0x5980,
        help="Byte offset to 640x480 RGBA8888 pixels (default: 0x5980)",
    )
    parser.add_argument(
        "--swap-rb",
        action="store_true",
        help="Swap Red and Blue channels (BGRA8888 -> RGBA8888)",
    )
    args = parser.parse_args()

    with open(args.input_raw, "rb") as f:
        buf = f.read()

    size = W * H * 4
    if len(buf) < args.offset + size:
        sys.exit(
            f"ERROR: {args.input_raw} is {len(buf)} bytes "
            f"(need at least {args.offset + size} for offset 0x{args.offset:x})"
        )

    rgba = bytearray(buf[args.offset : args.offset + size])
    if args.swap_rb:
        for i in range(0, size, 4):
            rgba[i], rgba[i + 2] = rgba[i + 2], rgba[i]

    save_png(args.output_png, W, H, rgba, 4)
    print(f"Saved {args.output_png}")


if __name__ == "__main__":
    main()
