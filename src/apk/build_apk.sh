#!/bin/sh
# =============================================================================
# build_apk.sh — Builds & verifies the all-in-one persistent RAM-mod APK:
#   patch/A6000-MinSS.apk
#
# Bundles:
#   - lib/armeabi/libminss_ipc.so  (ARMv7 JNI -> bootin.elf UIPC 0x940005)
#   - classes.dex                  (DEX 035 for Android 2.3.7 API 10)
#   - assets/mods/{iso_min_ss.ko,iso_min_ss.sh,gui_patch,gui_min_ss.sh,autorun.sh,version.txt}
#   - AndroidManifest.xml + 48x48 PNG launcher icon (ScalarALauncher-safe)
# =============================================================================
set -eu

DIR="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(cd "${DIR}/../.." && pwd)"
PATCH_DIR="${ROOT}/patch"
OUT_APK="${PATCH_DIR}/A6000-MinSS.apk"
BUILD_DIR="${DIR}/.build"
VERSION_FILE="${DIR}/VERSION"

KEYSTORE="${MINSS_KEYSTORE:-${DIR}/minss.keystore}"
KS_PASS="${MINSS_KS_PASS:-a6000minss}"
KEY_ALIAS="${MINSS_KEY_ALIAS:-a6000minss}"

# Locate cross-toolchain & Android build tools
AS="${CROSS_COMPILE:-arm-linux-gnu-}as"
LD="${CROSS_COMPILE:-arm-linux-gnu-}ld"

require_tool() {
    if ! command -v "$1" >/dev/null 2>&1; then
        echo "ERROR: Required tool '$1' not found in PATH." >&2
        if [ -n "${2:-}" ]; then
            echo "       $2" >&2
        fi
        exit 1
    fi
}

require_tool "$AS" "Install ARM cross-binutils (e.g. binutils-arm-linux-gnu)"
require_tool "$LD" "Install ARM cross-binutils (e.g. binutils-arm-linux-gnu)"
require_tool javac "On Fedora, install with: sudo dnf install -y java-25-openjdk-devel"
require_tool keytool "Install OpenJDK tools (java-25-openjdk-headless / devel)"
require_tool aapt "Install Android build-tools (aapt)"
require_tool d8 "Install Android build-tools (d8)"
require_tool zipalign "Install Android build-tools (zipalign)"
require_tool apksigner "Install Android build-tools (apksigner)"
require_tool python3 "Install python3"

# Check required mod payloads already built in patch/
for req in iso_min_ss.ko iso_min_ss.sh gui_patch gui_min_ss.sh; do
    if [ ! -f "${PATCH_DIR}/${req}" ]; then
        echo "ERROR: Missing ${PATCH_DIR}/${req}. Run 'sh src/build_all.sh' first." >&2
        exit 1
    fi
done

# Locate framework-res.apk or android.jar for aapt -I
FW_RES="${ANDROID_JAR:-}"
if [ -z "$FW_RES" ] || [ ! -f "$FW_RES" ]; then
    CAND="${ROOT}/firmware/unpacked/a6000_321/firmware.tar_unpacked/0700_part_image/dev/nflasha16_unpacked_unpacked/framework/framework-res.apk"
    if [ -f "$CAND" ]; then
        FW_RES="$CAND"
    fi
fi
if [ -z "$FW_RES" ] || [ ! -f "$FW_RES" ]; then
    for cand in \
        "${ANDROID_HOME:-/nonexistent}"/platforms/android-*/android.jar \
        "${HOME}/Android/Sdk"/platforms/android-*/android.jar \
        /usr/share/android*/platforms/android-*/android.jar; do
        if [ -f "$cand" ]; then
            FW_RES="$cand"
            break
        fi
    done
fi
if [ -z "$FW_RES" ] || [ ! -f "$FW_RES" ]; then
    echo "ERROR: Cannot find framework-res.apk or android.jar for aapt -I." >&2
    echo "       Set ANDROID_JAR=/path/to/android.jar or unpack A6000 v3.21 firmware." >&2
    exit 1
fi

rm -rf "${BUILD_DIR}"
mkdir -p \
    "${BUILD_DIR}/native" \
    "${BUILD_DIR}/gen/com/a6000/minss" \
    "${BUILD_DIR}/stubs_classes" \
    "${BUILD_DIR}/app_classes" \
    "${BUILD_DIR}/dex" \
    "${BUILD_DIR}/assets/mods" \
    "${BUILD_DIR}/lib/armeabi"

# Read & validate SemVer (MAJOR.MINOR.PATCH) from src/apk/VERSION
if [ ! -f "${VERSION_FILE}" ]; then
    echo "ERROR: Missing ${VERSION_FILE} (expected MAJOR.MINOR.PATCH)" >&2
    exit 1
fi
APP_VERSION="$(tr -d ' \t\r\n' < "${VERSION_FILE}")"
VERSION_CODE="$(python3 - "${APP_VERSION}" <<'PYEOF'
import re, sys
v = sys.argv[1]
m = re.fullmatch(r"(\d+)\.(\d+)\.(\d+)", v)
if not m:
    sys.stderr.write(f"ERROR: Invalid SemVer in src/apk/VERSION: {v!r} (expected MAJOR.MINOR.PATCH)\n")
    sys.exit(1)
maj, minor, patch = int(m.group(1)), int(m.group(2)), int(m.group(3))
if minor >= 100 or patch >= 100:
    sys.stderr.write(f"ERROR: SemVer minor/patch must be < 100 (got {v})\n")
    sys.exit(1)
print(maj * 10000 + minor * 100 + patch + 1)
PYEOF
)"
echo "Building A6000-MinSS.apk v${APP_VERSION} (versionCode=${VERSION_CODE})..."

cat > "${BUILD_DIR}/gen/com/a6000/minss/BuildConfig.java" <<EOF
package com.a6000.minss;

public final class BuildConfig {
    public static final String VERSION_NAME = "${APP_VERSION}";
    public static final int VERSION_CODE = ${VERSION_CODE};
    private BuildConfig() {}
}
EOF

echo "[1/6] Building native JNI helper lib/armeabi/libminss_ipc.so..."
"$AS" -march=armv7-a -mfloat-abi=soft -o "${BUILD_DIR}/native/osal_uipc_stub.o" "${DIR}/osal_uipc_stub.S"
"$LD" -shared --hash-style=sysv -soname libosal_uipc.so \
    -o "${BUILD_DIR}/native/libosal_uipc.so" "${BUILD_DIR}/native/osal_uipc_stub.o"

"$AS" -march=armv7-a -mfloat-abi=soft -o "${BUILD_DIR}/native/libminss_ipc.o" "${DIR}/libminss_ipc.S"
"$LD" -shared --hash-style=sysv -soname libminss_ipc.so \
    -z noexecstack -z now -z norelro -Bsymbolic -s \
    -L "${BUILD_DIR}/native" -losal_uipc \
    -o "${BUILD_DIR}/lib/armeabi/libminss_ipc.so" "${BUILD_DIR}/native/libminss_ipc.o"

echo "[2/6] Compiling Android API 10 stubs & Java sources..."
STUB_SRCS="$(find "${DIR}/stubs" -name '*.java' | sort)"
APP_SRCS="$(find "${DIR}/java" "${BUILD_DIR}/gen" -name '*.java' | sort)"

# shellcheck disable=SC2086
javac --release 8 -encoding UTF-8 -Xlint:none \
    -d "${BUILD_DIR}/stubs_classes" ${STUB_SRCS}

# shellcheck disable=SC2086
javac --release 8 -encoding UTF-8 -Xlint:all,-serial,-options \
    -cp "${BUILD_DIR}/stubs_classes" \
    -d "${BUILD_DIR}/app_classes" ${APP_SRCS}

echo "[3/6] Converting app classes to DEX 035 (Android 2.3.7 API 10)..."
APP_CLASS_FILES="$(find "${BUILD_DIR}/app_classes" -name '*.class' | sort)"
# shellcheck disable=SC2086
d8 --min-api 10 --no-desugaring --output "${BUILD_DIR}/dex" ${APP_CLASS_FILES}
if [ ! -f "${BUILD_DIR}/dex/classes.dex" ]; then
    echo "ERROR: d8 did not produce classes.dex" >&2
    exit 1
fi

echo "[4/6] Staging bundled mod payloads & version fingerprint..."
cp "${PATCH_DIR}/iso_min_ss.ko"  "${BUILD_DIR}/assets/mods/iso_min_ss.ko"
cp "${PATCH_DIR}/iso_min_ss.sh"  "${BUILD_DIR}/assets/mods/iso_min_ss.sh"
cp "${PATCH_DIR}/gui_patch"      "${BUILD_DIR}/assets/mods/gui_patch"
cp "${PATCH_DIR}/gui_min_ss.sh"  "${BUILD_DIR}/assets/mods/gui_min_ss.sh"
cp "${DIR}/autorun.sh"           "${BUILD_DIR}/assets/mods/autorun.sh"

python3 - "${BUILD_DIR}/assets/mods" <<'PYEOF'
import hashlib, os, sys
d = sys.argv[1]
h = hashlib.sha256()
for name in ["iso_min_ss.ko", "iso_min_ss.sh", "gui_patch", "gui_min_ss.sh", "autorun.sh"]:
    data = open(os.path.join(d, name), "rb").read()
    h.update(name.encode("ascii") + b"\0" + data)
ver = "v3.21-" + h.hexdigest()[:12]
open(os.path.join(d, "version.txt"), "wb").write((ver + "\n").encode("ascii"))
print("  Bundled payload version:", ver)
PYEOF

echo "[5/6] Packaging, aligning, and v1-signing APK..."
aapt package -f \
    -M "${DIR}/AndroidManifest.xml" \
    -S "${DIR}/res" \
    -A "${BUILD_DIR}/assets" \
    -I "${FW_RES}" \
    --version-code "${VERSION_CODE}" \
    --version-name "${APP_VERSION}" \
    -F "${BUILD_DIR}/unsigned.apk"

python3 - "${BUILD_DIR}/unsigned.apk" "${BUILD_DIR}/dex/classes.dex" "${BUILD_DIR}/lib/armeabi/libminss_ipc.so" <<'PYEOF'
import sys, zipfile
apk_path, dex_path, so_path = sys.argv[1], sys.argv[2], sys.argv[3]
with zipfile.ZipFile(apk_path, "a", compression=zipfile.ZIP_DEFLATED) as z:
    for src, arcname, mode in [
        (dex_path, "classes.dex", 0o100644),
        (so_path, "lib/armeabi/libminss_ipc.so", 0o100755),
    ]:
        zi = zipfile.ZipInfo(arcname, date_time=(1980, 1, 1, 0, 0, 0))
        zi.compress_type = zipfile.ZIP_DEFLATED
        zi.external_attr = mode << 16
        z.writestr(zi, open(src, "rb").read())
PYEOF

zipalign -f 4 "${BUILD_DIR}/unsigned.apk" "${BUILD_DIR}/aligned.apk"

if [ ! -f "${KEYSTORE}" ]; then
    echo "  Generating local signing keystore: ${KEYSTORE}"
    keytool -genkeypair -noprompt \
        -keystore "${KEYSTORE}" \
        -storetype PKCS12 \
        -storepass "${KS_PASS}" \
        -keypass "${KS_PASS}" \
        -alias "${KEY_ALIAS}" \
        -dname "CN=A6000 MinSS, OU=RAMMod, O=Community, C=US" \
        -keyalg RSA \
        -keysize 2048 \
        -sigalg SHA256withRSA \
        -validity 10000
fi

apksigner sign \
    --min-sdk-version 10 \
    --v1-signing-enabled true \
    --v2-signing-enabled false \
    --v3-signing-enabled false \
    --v1-signer-name CERT \
    --ks "${KEYSTORE}" \
    --ks-key-alias "${KEY_ALIAS}" \
    --ks-pass "pass:${KS_PASS}" \
    --key-pass "pass:${KS_PASS}" \
    --out "${OUT_APK}" \
    "${BUILD_DIR}/aligned.apk"

# Normalize all ZIP header timestamps in-place to 1980-01-01 00:00:00 (DOS 0x0000 / 0x0021)
# so consecutive rebuilds produce byte-for-byte identical APKs while preserving zipalign & v1 sig.
python3 - "${OUT_APK}" <<'PYEOF'
import struct, sys, zipfile
apk_path = sys.argv[1]
buf = bytearray(open(apk_path, "rb").read())
dos_ts = struct.pack("<HH", 0x0000, 0x0021)  # 1980-01-01 00:00:00

with zipfile.ZipFile(apk_path, "r") as z:
    infos = z.infolist()

for info in infos:
    off = info.header_offset
    assert buf[off:off + 4] == b"PK\x03\x04", f"Bad LFH at {off}"
    buf[off + 10:off + 14] = dos_ts

eocd = buf.rfind(b"PK\x05\x06")
assert eocd >= 0, "EOCD not found"
cd_entries, cd_size, cd_off = struct.unpack_from("<HII", buf, eocd + 10)
assert cd_entries == len(infos), f"CD count mismatch: {cd_entries} != {len(infos)}"
pos = cd_off
for _ in range(cd_entries):
    assert buf[pos:pos + 4] == b"PK\x01\x02", f"Bad CDH at {pos}"
    buf[pos + 12:pos + 16] = dos_ts
    nlen, elen, clen = struct.unpack_from("<HHH", buf, pos + 28)
    pos += 46 + nlen + elen + clen
assert pos == cd_off + cd_size, "CD traversal size mismatch"

open(apk_path, "wb").write(buf)
PYEOF

rm -rf "${BUILD_DIR}"

echo "[6/6] Running offline APK & Android 2.3.7 compatibility verifier..."
python3 "${DIR}/verify_apk.py" "${OUT_APK}"
ls -lh "${OUT_APK}"
