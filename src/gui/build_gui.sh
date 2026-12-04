#!/bin/sh
# Rebuilds patch/gui_patch (zero-dependency static ARMv7 Linux ELF) and runs
# the offline Thumb-2 + ELF + disassembly verification suite.
set -eu

DIR="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(cd "${DIR}/../.." && pwd)"
OUT_DIR="${ROOT}/patch"
VIEW2="${ROOT}/firmware/unpacked/a6000_321/firmware.tar_unpacked/0700_part_image/dev/nflasha15_unpacked_unpacked/lib/viewUnified2.so"
TMP="${DIR}/.gui_build"

mkdir -p "${OUT_DIR}"
rm -rf "$TMP"
mkdir -p "$TMP"

echo "[1/5] Assembling & linking Thumb-2 HUD + Controls hook payload against viewUnified2.so map..."
arm-linux-gnu-as -march=armv7-a -meabi=5 -EL -o "${TMP}/view2_link.o" "${DIR}/view2_link.S"
arm-linux-gnu-as -march=armv7-a -mthumb -meabi=5 -EL -o "${TMP}/gui_hook_payload.o" "${DIR}/gui_hook_payload.S"
arm-linux-gnu-ld -EL -T "${DIR}/view2_hook.ld" -o "${TMP}/gui_hook_linked.elf" \
    "${TMP}/view2_link.o" "${TMP}/gui_hook_payload.o"

echo "[2/5] Extracting 3 hook words, payload bytes, and exact original cave bytes..."
arm-linux-gnu-objcopy -O binary -j .hook_hud  "${TMP}/gui_hook_linked.elf" "${TMP}/gui_hook_hud.bin"
arm-linux-gnu-objcopy -O binary -j .hook_dtor "${TMP}/gui_hook_linked.elf" "${TMP}/gui_hook_dtor.bin"
arm-linux-gnu-objcopy -O binary -j .hook_gfe  "${TMP}/gui_hook_linked.elf" "${TMP}/gui_hook_gfe.bin"
arm-linux-gnu-objcopy -O binary -j .text      "${TMP}/gui_hook_linked.elf" "${TMP}/gui_hook_payload.bin"

python3 - "${VIEW2}" "${TMP}/gui_hook_payload.bin" "${TMP}/gui_orig_cave.bin" <<'PY'
import sys
view2_path, pay_path, orig_path = sys.argv[1:4]
pay = open(pay_path, "rb").read()
assert len(pay) % 4 == 0, f"payload size {len(pay)} not 4-byte aligned!"
assert len(pay) <= 0x600, f"payload too large for 0x43ba00..0x43bfff cave ({len(pay)} bytes)!"
v2 = open(view2_path, "rb").read()
orig = v2[0x43ba00 : 0x43ba00 + len(pay)]
open(orig_path, "wb").write(orig)
print(f"  Payload size: {len(pay)} bytes ({len(pay)//4} words), fits in 1536-byte cave ({1536-len(pay)}B free).")
PY

echo "[3/5] Assembling & linking static ARMv7 Linux ELF patch/gui_patch..."
arm-linux-gnu-as -march=armv7-a -meabi=5 -EL -I "${TMP}" -o "${TMP}/gui_patch.o" "${DIR}/gui_patch.S"
arm-linux-gnu-ld -EL -static -e _start -o "${OUT_DIR}/gui_patch" "${TMP}/gui_patch.o"
chmod +x "${OUT_DIR}/gui_patch" "${OUT_DIR}/gui_min_ss.sh"

echo "[4/5] Cleaning temporary build artifacts..."
rm -rf "$TMP"

echo "[5/5] Running offline ELF, disassembly & logic verification suite..."
python3 "${DIR}/verify_gui_patch.py"
