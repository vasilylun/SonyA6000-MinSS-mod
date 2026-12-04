#!/bin/sh
# Rebuilds patch/iso_min_ss.ko using Fedora's official binutils-arm-linux-gnu
# and runs the offline ELF ABI + ARMv7 machine-code verification suite.
set -eu

DIR="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(cd "${DIR}/../.." && pwd)"
OUT_DIR="${ROOT}/patch"
mkdir -p "${OUT_DIR}"

echo "[1/3] Assembling iso_min_ss.S (ARMv7-A EABI5 LE)..."
arm-linux-gnu-as -march=armv7-a -meabi=5 -EL -o "${DIR}/iso_min_ss.o" "${DIR}/iso_min_ss.S"

echo "[2/3] Linking relocatable kernel module patch/iso_min_ss.ko..."
arm-linux-gnu-ld -r -EL -o "${OUT_DIR}/iso_min_ss.ko" "${DIR}/iso_min_ss.o"
rm -f "${DIR}/iso_min_ss.o"

echo "[3/3] Running offline ABI validator & ARMv7 machine-code simulator..."
python3 "${DIR}/verify_patch.py"
