#!/bin/sh
# Builds and verifies all Sony A6000 v3.21 RAM-only components into patch/:
#   1. patch/iso_min_ss.ko    (AE minimum shutter speed kernel module)
#   2. patch/gui_patch        (Shooting HUD Min.SS / [1/60] ptrace patcher)
#   3. patch/A6000-MinSS.apk  (All-in-one persistent installer & autostart APK)
set -eu

DIR="$(cd "$(dirname "$0")" && pwd)"

echo "============================================================"
echo " Building & verifying AE module (src/ae -> patch/iso_min_ss.ko)"
echo "============================================================"
sh "${DIR}/ae/build.sh"

echo ""
echo "============================================================"
echo " Building & verifying GUI patcher (src/gui -> patch/gui_patch)"
echo "============================================================"
sh "${DIR}/gui/build_gui.sh"

echo ""
echo "============================================================"
echo " Building & verifying all-in-one APK (src/apk -> patch/A6000-MinSS.apk)"
echo "============================================================"
sh "${DIR}/apk/build_apk.sh"

echo ""
echo "============================================================"
echo " Ready to deploy (PMCA-GUI install patch/A6000-MinSS.apk, or adb push):"
echo "============================================================"
ls -lh "${DIR}/../patch/"
