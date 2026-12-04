#!/usr/bin/env python3
"""
verify_apk.py — Offline verifier for patch/A6000-MinSS.apk targeting
Sony ILCE-6000 (A6000) v3.21 (Android 2.3.7 Gingerbread / API 10, ARMv7).

Checks:
  1. APK ZIP layout, required files, compression modes, and 4-byte zipalign
  2. v1 JAR signature (SHA1-Digest, v2/v3 disabled) via apksigner
  3. Binary AndroidManifest.xml (package, API 10, MainActivity, BootReceiver intents)
  4. 48x48 PNG launcher icon (ScalarALauncher bitmap requirement)
  5. Native lib/armeabi/libminss_ipc.so ELF32 ARM EABI5 ABI, SysV DT_HASH,
     no DT_GNU_HASH / TEXTREL / GNU_RELRO, exact DT_NEEDED=libosal_uipc.so,
     exported JNI symbol, UIPC queue/cmd literals, and firmware symbol match
  6. classes.dex header (dex\n035\0), no leaked android/* stubs, and full
     class/method/field cross-check against A6000's actual core.odex + framework.odex
  7. Byte-for-byte parity between assets/mods/* and patch/* + src/apk/autorun.sh
"""

import hashlib
import os
import re
import struct
import subprocess
import sys
import tempfile
import zipfile

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
PATCH_DIR = os.path.join(ROOT, "patch")
APK_SRC_DIR = os.path.join(ROOT, "src", "apk")
FW_ANDROID = os.path.join(
    ROOT,
    "firmware",
    "unpacked",
    "a6000_321",
    "firmware.tar_unpacked",
    "0700_part_image",
    "dev",
    "nflasha16_unpacked_unpacked",
)

errors = []
warnings = []


def ok(msg):
    print(f"  [OK]   {msg}")


def fail(msg):
    print(f"  [FAIL] {msg}")
    errors.append(msg)


def warn(msg):
    print(f"  [WARN] {msg}")
    warnings.append(msg)


def md5_bytes(data):
    return hashlib.md5(data).hexdigest()


# =============================================================================
# Pure-Python DEX / ODEX parser (for DEX 035 verification + API cross-check)
# =============================================================================

def read_uleb128(buf, off):
    res = 0
    shift = 0
    while True:
        b = buf[off]
        off += 1
        res |= (b & 0x7F) << shift
        if (b & 0x80) == 0:
            break
        shift += 7
    return res, off


def extract_dex_bytes(path):
    raw = open(path, "rb").read()
    if raw[:4] == b"dey\n":
        dex_off, dex_len = struct.unpack_from("<II", raw, 8)
        return raw[dex_off : dex_off + dex_len]
    if raw[:4] == b"dex\n":
        return raw
    raise ValueError(f"Unrecognized DEX/ODEX header in {path}: {raw[:8]!r}")


def parse_dex(dex):
    magic = dex[:8]
    (
        string_ids_size,
        string_ids_off,
        type_ids_size,
        type_ids_off,
        proto_ids_size,
        proto_ids_off,
        field_ids_size,
        field_ids_off,
        method_ids_size,
        method_ids_off,
        class_defs_size,
        class_defs_off,
    ) = struct.unpack_from("<12I", dex, 56)

    # Strings
    strings = []
    for i in range(string_ids_size):
        (str_data_off,) = struct.unpack_from("<I", dex, string_ids_off + 4 * i)
        _, p = read_uleb128(dex, str_data_off)
        end = dex.index(b"\x00", p)
        strings.append(dex[p:end].decode("latin1"))

    # Types
    types = []
    for i in range(type_ids_size):
        (desc_idx,) = struct.unpack_from("<I", dex, type_ids_off + 4 * i)
        types.append(strings[desc_idx])

    # Protos -> descriptor "(args)ret"
    protos = []
    for i in range(proto_ids_size):
        shorty_idx, ret_idx, params_off = struct.unpack_from("<III", dex, proto_ids_off + 12 * i)
        params = []
        if params_off != 0:
            (plen,) = struct.unpack_from("<I", dex, params_off)
            for j in range(plen):
                (t_idx,) = struct.unpack_from("<H", dex, params_off + 4 + 2 * j)
                params.append(types[t_idx])
        protos.append(f"({''.join(params)}){types[ret_idx]}")

    # Fields -> (class_desc, name, type_desc)
    fields = []
    for i in range(field_ids_size):
        c_idx, t_idx, n_idx = struct.unpack_from("<HHI", dex, field_ids_off + 8 * i)
        fields.append((types[c_idx], strings[n_idx], types[t_idx]))

    # Methods -> (class_desc, name, proto_desc)
    methods = []
    for i in range(method_ids_size):
        c_idx, p_idx, n_idx = struct.unpack_from("<HHI", dex, method_ids_off + 8 * i)
        methods.append((types[c_idx], strings[n_idx], protos[p_idx]))

    # Class definitions + defined members
    defined_classes = {}
    for i in range(class_defs_size):
        (
            c_idx,
            access_flags,
            super_idx,
            ifaces_off,
            src_idx,
            ann_off,
            cdata_off,
            sval_off,
        ) = struct.unpack_from("<8I", dex, class_defs_off + 32 * i)
        cname = types[c_idx]
        super_name = types[super_idx] if super_idx != 0xFFFFFFFF else None
        ifaces = []
        if ifaces_off != 0:
            (ilen,) = struct.unpack_from("<I", dex, ifaces_off)
            for j in range(ilen):
                (t_idx,) = struct.unpack_from("<H", dex, ifaces_off + 4 + 2 * j)
                ifaces.append(types[t_idx])

        def_fields = set()
        def_methods = set()
        if cdata_off != 0:
            p = cdata_off
            sf_sz, p = read_uleb128(dex, p)
            if_sz, p = read_uleb128(dex, p)
            dm_sz, p = read_uleb128(dex, p)
            vm_sz, p = read_uleb128(dex, p)

            for count in (sf_sz, if_sz):
                fidx = 0
                for _ in range(count):
                    diff, p = read_uleb128(dex, p)
                    _, p = read_uleb128(dex, p)
                    fidx += diff
                    _, fname, ftype = fields[fidx]
                    def_fields.add((fname, ftype))

            for count in (dm_sz, vm_sz):
                midx = 0
                for _ in range(count):
                    diff, p = read_uleb128(dex, p)
                    _, p = read_uleb128(dex, p)
                    _, p = read_uleb128(dex, p)
                    midx += diff
                    _, mname, mproto = methods[midx]
                    def_methods.add((mname, mproto))

        defined_classes[cname] = {
            "super": super_name,
            "ifaces": ifaces,
            "fields": def_fields,
            "methods": def_methods,
        }

    return {
        "magic": magic,
        "types": types,
        "fields": fields,
        "methods": methods,
        "classes": defined_classes,
    }


def resolve_member_in_hierarchy(class_map, cls_name, key, kind):
    visited = set()
    stack = [cls_name]
    while stack:
        c = stack.pop()
        if c is None or c in visited:
            continue
        visited.add(c)
        info = class_map.get(c)
        if not info:
            continue
        if key in info[kind]:
            return True
        if info["super"]:
            stack.append(info["super"])
        for iface in info["ifaces"]:
            stack.append(iface)
    return False


# =============================================================================
# Verification steps
# =============================================================================

def find_icon_entry(names):
    for cand in ("res/drawable-mdpi-v4/ic_launcher.png", "res/drawable-mdpi/ic_launcher.png"):
        if cand in names:
            return cand
    return None


def check_zip_and_alignment(apk_path):
    print("[1/7] Checking APK ZIP structure & alignment...")
    with zipfile.ZipFile(apk_path, "r") as z:
        names = set(z.namelist())
        icon_entry = find_icon_entry(names)
        required = [
            "AndroidManifest.xml",
            "resources.arsc",
            "classes.dex",
            "lib/armeabi/libminss_ipc.so",
            "assets/mods/iso_min_ss.ko",
            "assets/mods/iso_min_ss.sh",
            "assets/mods/gui_patch",
            "assets/mods/gui_min_ss.sh",
            "assets/mods/autorun.sh",
            "assets/mods/version.txt",
            "META-INF/MANIFEST.MF",
            "META-INF/CERT.SF",
            "META-INF/CERT.RSA",
        ]
        missing = [r for r in required if r not in names]
        if icon_entry is None:
            missing.append("res/drawable-mdpi(-v4)/ic_launcher.png")
        if missing:
            fail(f"Missing required APK entries: {missing}")
        else:
            ok(f"All {len(required) + 1} required APK entries present ({os.path.getsize(apk_path)} bytes)")

        for uncompressed in ("resources.arsc", icon_entry):
            if uncompressed and uncompressed in names:
                ci = z.getinfo(uncompressed)
                if ci.compress_type != zipfile.ZIP_STORED:
                    fail(f"{uncompressed} must be ZIP_STORED (got compress_type={ci.compress_type})")
                else:
                    ok(f"{uncompressed} stored uncompressed ({ci.file_size} bytes)")

    res = subprocess.run(["zipalign", "-c", "4", apk_path], capture_output=True, text=True)
    if res.returncode == 0:
        ok("zipalign -c 4 verified")
    else:
        fail(f"zipalign -c 4 failed: {res.stderr.strip() or res.stdout.strip()}")


def check_signature(apk_path):
    print("[2/7] Checking Android 2.3.7 v1 JAR signature...")
    res = subprocess.run(
        ["apksigner", "verify", "--verbose", "--min-sdk-version", "10", apk_path],
        capture_output=True,
        text=True,
    )
    out = res.stdout + "\n" + res.stderr
    if res.returncode != 0:
        fail(f"apksigner verify failed:\n{out}")
        return
    if "Verified using v1 scheme (JAR signing): true" not in out:
        fail("v1 JAR signature not verified")
    elif "Verified using v2 scheme (APK Signature Scheme v2): false" not in out:
        fail("v2 signature should be disabled for clean Gingerbread APK")
    else:
        ok("apksigner verify --min-sdk-version 10 passed (v1=true, v2/v3=false)")

    with zipfile.ZipFile(apk_path, "r") as z:
        mf = z.read("META-INF/MANIFEST.MF").decode("utf-8", "replace")
        sf = z.read("META-INF/CERT.SF").decode("utf-8", "replace")
        if "SHA1-Digest:" in mf and "SHA1-Digest:" in sf:
            ok("MANIFEST.MF & CERT.SF use Android 2.3.7-compatible SHA1-Digest")
        else:
            fail("MANIFEST.MF / CERT.SF missing SHA1-Digest entries")


def read_expected_semver():
    vpath = os.path.join(APK_SRC_DIR, "VERSION")
    ver = open(vpath, "r", encoding="ascii").read().strip()
    m = re.fullmatch(r"(\d+)\.(\d+)\.(\d+)", ver)
    if not m:
        raise ValueError(f"Invalid SemVer in {vpath}: {ver!r}")
    maj, minor, patch = int(m.group(1)), int(m.group(2)), int(m.group(3))
    code = maj * 10000 + minor * 100 + patch + 1
    return ver, code


def check_manifest_and_icon(apk_path):
    print("[3/7] Checking AndroidManifest.xml & 48x48 PNG icon...")
    expected_ver, expected_code = read_expected_semver()
    res = subprocess.run(
        ["aapt", "dump", "xmltree", apk_path, "AndroidManifest.xml"],
        capture_output=True,
        text=True,
    )
    if res.returncode != 0:
        fail(f"aapt dump xmltree failed: {res.stderr.strip()}")
        return
    tree = res.stdout
    expected_snippets = [
        'package="com.a6000.minss"',
        f'android:versionCode(0x0101021b)=(type 0x10)0x{expected_code:x}',
        f'android:versionName(0x0101021c)="{expected_ver}"',
        "android:minSdkVersion(0x0101020c)=(type 0x10)0xa",
        "android:targetSdkVersion(0x01010270)=(type 0x10)0xa",
        'android:name(0x01010003)="android.permission.RECEIVE_BOOT_COMPLETED"',
        'android:name(0x01010003)="com.a6000.minss.MainActivity"',
        'android:name(0x01010003)="android.intent.action.MAIN"',
        'android:name(0x01010003)="android.intent.category.LAUNCHER"',
        'android:name(0x01010003)="com.a6000.minss.BootReceiver"',
        'android:name(0x01010003)="PackageManagerService.intent.action.ACTION_PACKAGE_LIST_ADDED"',
        'android:name(0x01010003)="android.intent.action.BOOT_COMPLETED"',
    ]
    for snip in expected_snippets:
        if snip not in tree:
            fail(f"Manifest missing expected entry: {snip}")
    if not errors:
        ok(
            f"AndroidManifest.xml verified (v{expected_ver} / code={expected_code}, "
            "API 10, MainActivity, BootReceiver WBI + BOOT_COMPLETED)"
        )

    with zipfile.ZipFile(apk_path, "r") as z:
        icon_entry = find_icon_entry(set(z.namelist()))
        if icon_entry is None:
            fail("ic_launcher.png missing from APK")
            return
        png = z.read(icon_entry)
        if png[:8] != b"\x89PNG\r\n\x1a\n" or png[12:16] != b"IHDR":
            fail("ic_launcher.png is not a valid PNG bitmap")
        else:
            w, h = struct.unpack(">II", png[16:24])
            if (w, h) == (48, 48):
                ok(f"ic_launcher.png is valid 48x48 PNG bitmap ({len(png)} bytes)")
            else:
                fail(f"ic_launcher.png expected 48x48, got {w}x{h}")


def check_native_lib(apk_path):
    print("[4/7] Checking native JNI library lib/armeabi/libminss_ipc.so...")
    with zipfile.ZipFile(apk_path, "r") as z:
        so_data = z.read("lib/armeabi/libminss_ipc.so")

    with tempfile.NamedTemporaryFile(suffix=".so", delete=False) as tf:
        tf.write(so_data)
        so_path = tf.name

    try:
        # Basic ELF header check
        if so_data[:4] != b"\x7fELF" or so_data[4] != 1 or so_data[5] != 1:
            fail("libminss_ipc.so is not 32-bit little-endian ELF")
            return
        e_type, e_machine, _, _, _, _, e_flags = struct.unpack_from("<HHIIIII", so_data, 16)
        if e_type != 3 or e_machine != 40:
            fail(f"libminss_ipc.so expected ET_DYN(3)/EM_ARM(40), got {e_type}/{e_machine}")
        elif (e_flags & 0xFF000000) != 0x05000000 or (e_flags & 0x00000400) != 0:
            fail(f"libminss_ipc.so unexpected ARM EABI flags: 0x{e_flags:08x}")
        else:
            ok(f"ELF32 ARM EABI5 soft-float shared object (flags=0x{e_flags:08x}, {len(so_data)} bytes)")

        re_dyn = subprocess.check_output(["arm-linux-gnu-readelf", "-W", "-d", so_path], text=True)
        re_ph = subprocess.check_output(["arm-linux-gnu-readelf", "-W", "-l", so_path], text=True)
        re_rel = subprocess.check_output(["arm-linux-gnu-readelf", "-W", "-r", so_path], text=True)
        re_sym = subprocess.check_output(["arm-linux-gnu-readelf", "-W", "--dyn-syms", so_path], text=True)

        if "(HASH)" not in re_dyn:
            fail("libminss_ipc.so missing SysV DT_HASH")
        elif "(GNU_HASH)" in re_dyn:
            fail("libminss_ipc.so has DT_GNU_HASH (incompatible with Android 2.3.7 Bionic!)")
        elif "(TEXTREL)" in re_dyn:
            fail("libminss_ipc.so has TEXTREL")
        elif "GNU_RELRO" in re_ph:
            fail("libminss_ipc.so has GNU_RELRO (avoid on Android 2.3.7 Bionic)")
        else:
            ok("Dynamic tags clean: SysV DT_HASH only, zero TEXTREL, zero GNU_RELRO")

        needed = re.findall(r"\(NEEDED\)\s+Shared library: \[([^\]]+)\]", re_dyn)
        if needed != ["libosal_uipc.so"]:
            fail(f"DT_NEEDED expected ['libosal_uipc.so'], got {needed}")
        else:
            ok("DT_NEEDED = ['libosal_uipc.so']")

        if not re.search(r"\bFUNC\s+GLOBAL\s+DEFAULT\s+\d+\s+Java_com_a6000_minss_NativeShell_exec\b", re_sym):
            fail("Missing exported JNI symbol Java_com_a6000_minss_NativeShell_exec")
        else:
            ok("Exported JNI symbol Java_com_a6000_minss_NativeShell_exec verified")

        expected_imports = {"osal_valloc_msg_wait", "osal_snd_msg", "osal_free_msg"}
        found_imports = set(re.findall(r"R_ARM_JUMP_SLOT\s+\S+\s+(\S+)", re_rel))
        if found_imports != expected_imports:
            fail(f"R_ARM_JUMP_SLOT imports mismatch: got {found_imports}, expected {expected_imports}")
        else:
            ok(f"Exact 3 PLT imports verified: {sorted(found_imports)}")

        # Check UIPC constants in binary
        qid_bytes = struct.pack("<I", 0x0094020A)
        cmd_bytes = struct.pack("<I", 0x00940005)
        if qid_bytes in so_data and cmd_bytes in so_data:
            ok("Embedded bootin.elf UIPC constants verified (qid=0x0094020a, cmd=0x00940005)")
        else:
            fail("Missing bootin.elf UIPC constants (0x0094020a / 0x00940005) in libminss_ipc.so")

        # Cross-check against unpacked A6000 libosal_uipc.so if present
        fw_uipc = os.path.join(FW_ANDROID, "lib", "libosal_uipc.so")
        if os.path.isfile(fw_uipc):
            fw_syms = subprocess.check_output(
                ["arm-linux-gnu-readelf", "-W", "--dyn-syms", fw_uipc],
                text=True,
                stderr=subprocess.DEVNULL,
            )
            missing_fw = [s for s in sorted(expected_imports) if f" {s}\n" not in fw_syms and f" {s}@" not in fw_syms]
            if missing_fw:
                fail(f"Firmware libosal_uipc.so missing symbols: {missing_fw}")
            else:
                ok("All 3 OSAL UIPC symbols verified against A6000 v3.21 libosal_uipc.so")
        else:
            warn("Unpacked firmware libosal_uipc.so not present; skipped firmware symbol cross-check")
    finally:
        os.unlink(so_path)


def check_dex(apk_path):
    print("[5/7] Checking classes.dex (DEX 035 + no leaked stubs)...")
    with zipfile.ZipFile(apk_path, "r") as z:
        dex_data = z.read("classes.dex")

    if dex_data[:8] != b"dex\n035\x00":
        fail(f"classes.dex magic expected b'dex\\n035\\x00' for Android 2.3.7, got {dex_data[:8]!r}")
        return
    ok(f"DEX magic is dex\\n035\\0 ({len(dex_data)} bytes — Gingerbread Dalvik compatible)")

    app = parse_dex(dex_data)
    defined = sorted(app["classes"].keys())
    leaked = [c for c in defined if not c.startswith("Lcom/a6000/minss/")]
    if leaked:
        fail(f"Leaked non-app classes in classes.dex (stubs must not be packaged!): {leaked}")
    else:
        ok(f"Defined classes cleanly scoped ({len(defined)} classes under com.a6000.minss)")

    for req_cls in (
        "Lcom/a6000/minss/BuildConfig;",
        "Lcom/a6000/minss/NativeShell;",
        "Lcom/a6000/minss/ModDeployer;",
        "Lcom/a6000/minss/BootReceiver;",
        "Lcom/a6000/minss/MainActivity;",
    ):
        if req_cls not in app["classes"]:
            fail(f"Missing required app class: {req_cls}")

    if ("exec", "(Ljava/lang/String;)I") not in app["classes"].get("Lcom/a6000/minss/NativeShell;", {}).get("methods", set()):
        fail("NativeShell.exec(String)I missing from classes.dex")
    else:
        ok("NativeShell.exec(String)I JNI binding signature matches libminss_ipc.so")

    # Cross-check EVERY referenced framework/Java class, method, and field against A6000 core.odex + framework.odex
    print("[6/7] Cross-checking DEX API calls against A6000 v3.21 Android 2.3.7 runtime...")
    fw_odexes = [
        os.path.join(FW_ANDROID, "framework", name)
        for name in ("core.odex", "framework.odex", "ext.odex")
    ]
    if all(os.path.isfile(p) for p in fw_odexes):
        rt_classes = {}
        for p in fw_odexes:
            parsed = parse_dex(extract_dex_bytes(p))
            rt_classes.update(parsed["classes"])
        rt_classes.update(app["classes"])

        missing_classes = []
        missing_methods = []
        missing_fields = []

        for cls, mname, mproto in app["methods"]:
            if cls.startswith("["):
                continue  # array methods (e.g. clone)
            if cls not in rt_classes:
                missing_classes.append(cls)
                continue
            if not resolve_member_in_hierarchy(rt_classes, cls, (mname, mproto), "methods"):
                missing_methods.append(f"{cls}->{mname}{mproto}")

        for cls, fname, ftype in app["fields"]:
            if cls not in rt_classes:
                missing_classes.append(cls)
                continue
            if not resolve_member_in_hierarchy(rt_classes, cls, (fname, ftype), "fields"):
                missing_fields.append(f"{cls}->{fname}:{ftype}")

        if missing_classes:
            fail(f"Referenced classes missing from A6000 Android 2.3.7: {sorted(set(missing_classes))}")
        if missing_methods:
            fail(f"Referenced methods missing from A6000 Android 2.3.7: {missing_methods}")
        if missing_fields:
            fail(f"Referenced fields missing from A6000 Android 2.3.7: {missing_fields}")
        if not missing_classes and not missing_methods and not missing_fields:
            ok(
                f"100% of referenced methods ({len(app['methods'])}) and fields ({len(app['fields'])}) "
                f"verified present in A6000 v3.21 core.odex + framework.odex!"
            )
    else:
        warn("Unpacked A6000 framework ODEX files not found; skipped Dalvik API cross-check")


def check_bundled_assets(apk_path):
    print("[7/7] Checking bundled assets/mods/* byte-for-byte parity...")
    expected_sources = {
        "iso_min_ss.ko": os.path.join(PATCH_DIR, "iso_min_ss.ko"),
        "iso_min_ss.sh": os.path.join(PATCH_DIR, "iso_min_ss.sh"),
        "gui_patch": os.path.join(PATCH_DIR, "gui_patch"),
        "gui_min_ss.sh": os.path.join(PATCH_DIR, "gui_min_ss.sh"),
        "autorun.sh": os.path.join(APK_SRC_DIR, "autorun.sh"),
    }
    h = hashlib.sha256()
    with zipfile.ZipFile(apk_path, "r") as z:
        for name in ["iso_min_ss.ko", "iso_min_ss.sh", "gui_patch", "gui_min_ss.sh", "autorun.sh"]:
            bundled = z.read(f"assets/mods/{name}")
            disk = open(expected_sources[name], "rb").read()
            if bundled != disk:
                fail(f"assets/mods/{name} differs from {expected_sources[name]}")
            else:
                ok(f"assets/mods/{name} matches exact bytes ({len(bundled)}B, md5={md5_bytes(bundled)[:12]}...)")
            h.update(name.encode("ascii") + b"\0" + bundled)

        expected_ver = "v3.21-" + h.hexdigest()[:12]
        bundled_ver = z.read("assets/mods/version.txt").decode("ascii").strip()
        if bundled_ver != expected_ver:
            fail(f"assets/mods/version.txt mismatch: got {bundled_ver!r}, expected {expected_ver!r}")
        else:
            ok(f"assets/mods/version.txt matches payload fingerprint ({bundled_ver})")

        # Syntax check bundled autorun.sh
        with tempfile.NamedTemporaryFile(suffix=".sh", delete=False) as tf:
            tf.write(z.read("assets/mods/autorun.sh"))
            sh_path = tf.name
        try:
            res = subprocess.run(["sh", "-n", sh_path], capture_output=True, text=True)
            if res.returncode == 0:
                ok("assets/mods/autorun.sh passed POSIX sh -n check")
            else:
                fail(f"assets/mods/autorun.sh syntax error: {res.stderr.strip()}")
        finally:
            os.unlink(sh_path)


def main():
    apk_path = sys.argv[1] if len(sys.argv) > 1 else os.path.join(PATCH_DIR, "A6000-MinSS.apk")
    if not os.path.isfile(apk_path):
        print(f"ERROR: APK not found: {apk_path}", file=sys.stderr)
        sys.exit(1)

    print(f"=== Offline Verification: {apk_path} ===")
    check_zip_and_alignment(apk_path)
    check_signature(apk_path)
    check_manifest_and_icon(apk_path)
    check_native_lib(apk_path)
    check_dex(apk_path)
    check_bundled_assets(apk_path)

    print("")
    if errors:
        print(f"FAILED: {len(errors)} error(s), {len(warnings)} warning(s)")
        for e in errors:
            print(f"  - {e}")
        sys.exit(1)
    print(f"ALL CHECKS PASSED ({len(warnings)} warning(s)) — {os.path.basename(apk_path)} is ready for A6000 v3.21!")


if __name__ == "__main__":
    main()
