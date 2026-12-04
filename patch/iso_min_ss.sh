#!/bin/sh
# =============================================================================
# iso_min_ss.sh — Safe RAM-only "ISO AUTO Min. SS" controller for
# Sony ILCE-6000 (A6000) Official Firmware v3.21
#
# Uses ONLY BusyBox applets verified present in A6000 v3.21 rootfs:
#   sh, echo, cat, dd, md5sum, cut, grep, tail, dmesg, insmod, rmmod, lsmod, uname
#
# Zero NAND writes. Battery pull or `iso_min_ss.sh unload` restores 100% stock.
# =============================================================================

case "$0" in
    */*) SCRIPT_DIR="$(cd "${0%/*}" && pwd)" ;;
    *)   SCRIPT_DIR="$(pwd)" ;;
esac
KO_PATH="${SCRIPT_DIR}/iso_min_ss.ko"
PARAM_DIR="/sys/module/iso_min_ss/parameters"

BB="/bin/busybox"
run_md5()  { if [ -x "$BB" ]; then "$BB" md5sum "$@"; else md5sum "$@"; fi; }
run_tail() { if [ -x "$BB" ]; then "$BB" tail "$@"; else tail "$@"; fi; }

# Verified Sony A6000 v3.21 physical RAM signatures (PA = VA + 0x40000000)
# ORIL magic @ VA 0x43541004 = PA 0x83541004 (page 537921, offset 4)
ORIL_PAGE=537921
ORIL_OFF=4
ORIL_MD5="6800fd6280b5c1daaae0f253a447ebd8"

# Stock 8 bytes @ VA 0x438df240 = PA 0x838df240 (page 538847, offset 576)
HOOK_PAGE=538847
HOOK_OFF=576
HOOK_STOCK_MD5="45152241ff6c85759f5bdf426b6b7c9c"

# Expected kernel release string
EXPECTED_UNAME="3.0.27_nl-rt106"

read_phys_md5() {
    # $1=4K page index, $2=offset within page, $3=byte count
    _h="$(dd if=/dev/mem bs=4096 skip="$1" count=1 2>/dev/null \
        | dd bs=1 skip="$2" count="$3" 2>/dev/null \
        | run_md5)"
    echo "${_h%% *}"
}

decode_mode() {
    case "$1" in
        0) echo "P (Program Auto)" ;;
        1) echo "A (Aperture Priority)" ;;
        2) echo "S (Shutter Priority)" ;;
        3) echo "M (Manual)" ;;
        4) echo "iAuto / Superior Auto" ;;
        -1) echo "N/A (not yet called)" ;;
        *) echo "SCN / Other ($1)" ;;
    esac
}

decode_tv() {
    case "$1" in
        0)    echo "STOCK (pass-through)" ;;
        2816) echo '30" (0x0b00)' ;;
        2901) echo '25" (0x0b55)' ;;
        2986) echo '20" (0x0baa)' ;;
        3072) echo '15" (0x0c00)' ;;
        3157) echo '13" (0x0c55)' ;;
        3242) echo '10" (0x0caa)' ;;
        3328) echo '8" (0x0d00)' ;;
        3413) echo '6" (0x0d55)' ;;
        3498) echo '5" (0x0daa)' ;;
        3584) echo '4" (0x0e00)' ;;
        3669) echo '3.2" (0x0e55)' ;;
        3754) echo '2.5" (0x0eaa)' ;;
        3840) echo '2" (0x0f00)' ;;
        3925) echo '1.6" (0x0f55)' ;;
        4010) echo '1.3" (0x0faa)' ;;
        4096) echo '1" (0x1000)' ;;
        4181) echo '0.8" (0x1055)' ;;
        4266) echo '0.6" (0x10aa)' ;;
        4352) echo '1/2s (0x1100)' ;;
        4437) echo '0.4" (0x1155)' ;;
        4522) echo '1/3s (0x11aa)' ;;
        4608) echo '1/4s (0x1200)' ;;
        4693) echo '1/5s (0x1255)' ;;
        4778) echo '1/6s (0x12aa)' ;;
        4864) echo '1/8s (0x1300)' ;;
        4949) echo '1/10s (0x1355)' ;;
        5034) echo '1/13s (0x13aa)' ;;
        5120) echo '1/15s (0x1400)' ;;
        5205) echo '1/20s (0x1455)' ;;
        5290) echo '1/25s (0x14aa)' ;;
        5376) echo '1/30s (0x1500)' ;;
        5461) echo '1/40s (0x1555)' ;;
        5546) echo '1/50s (0x15aa)' ;;
        5632) echo '1/60s (0x1600)' ;;
        5717) echo '1/80s (0x1655)' ;;
        5802) echo '1/100s (0x16aa)' ;;
        5888) echo '1/125s (0x1700)' ;;
        5973) echo '1/160s (0x1755)' ;;
        6058) echo '1/200s (0x17aa)' ;;
        6144) echo '1/250s (0x1800)' ;;
        6229) echo '1/320s (0x1855)' ;;
        6314) echo '1/400s (0x18aa)' ;;
        6400) echo '1/500s (0x1900)' ;;
        6485) echo '1/640s (0x1955)' ;;
        6570) echo '1/800s (0x19aa)' ;;
        6656) echo '1/1000s (0x1a00)' ;;
        6741) echo '1/1250s (0x1a55)' ;;
        6826) echo '1/1600s (0x1aaa)' ;;
        6912) echo '1/2000s (0x1b00)' ;;
        6997) echo '1/2500s (0x1b55)' ;;
        7082) echo '1/3200s (0x1baa)' ;;
        7168) echo '1/4000s (0x1c00)' ;;
        *)    echo "APEX decimal $1" ;;
    esac
}

speed_to_apex() {
    case "$1" in
        30s|30\")       echo 2816 ;;
        25s|25\")       echo 2901 ;;
        20s|20\")       echo 2986 ;;
        15s|15\")       echo 3072 ;;
        13s|13\")       echo 3157 ;;
        10s|10\")       echo 3242 ;;
        8s|8\")         echo 3328 ;;
        6s|6\")         echo 3413 ;;
        5s|5\")         echo 3498 ;;
        4s|4\")         echo 3584 ;;
        3.2s|3.2\")     echo 3669 ;;
        2.5s|2.5\")     echo 3754 ;;
        2s|2\")         echo 3840 ;;
        1.6s|1.6\")     echo 3925 ;;
        1.3s|1.3\")     echo 4010 ;;
        1s|1\")         echo 4096 ;;
        0.8s|0.8\")     echo 4181 ;;
        0.6s|0.6\")     echo 4266 ;;
        1/2|0.5s)       echo 4352 ;;
        0.4s)           echo 4437 ;;
        1/3)            echo 4522 ;;
        1/4)            echo 4608 ;;
        1/5)            echo 4693 ;;
        1/6)            echo 4778 ;;
        1/8)            echo 4864 ;;
        1/10)           echo 4949 ;;
        1/13)           echo 5034 ;;
        1/15)           echo 5120 ;;
        1/20)           echo 5205 ;;
        1/25)           echo 5290 ;;
        1/30)           echo 5376 ;;
        1/40)           echo 5461 ;;
        1/50)           echo 5546 ;;
        1/60)           echo 5632 ;;
        1/80)           echo 5717 ;;
        1/100)          echo 5802 ;;
        1/125)          echo 5888 ;;
        1/160)          echo 5973 ;;
        1/200)          echo 6058 ;;
        1/250)          echo 6144 ;;
        1/320)          echo 6229 ;;
        1/400)          echo 6314 ;;
        1/500)          echo 6400 ;;
        1/640)          echo 6485 ;;
        1/800)          echo 6570 ;;
        1/1000)         echo 6656 ;;
        1/1250)         echo 6741 ;;
        1/1600)         echo 6826 ;;
        1/2000)         echo 6912 ;;
        1/2500)         echo 6997 ;;
        1/3200)         echo 7082 ;;
        1/4000)         echo 7168 ;;
        *)              echo "" ;;
    esac
}

cmd_verify() {
    echo "=== READ-ONLY A6000 v3.21 RAM Verification ==="
    KREL="$(uname -r)"
    echo "Kernel release : $KREL"
    if [ "$KREL" != "$EXPECTED_UNAME" ]; then
        echo "FAIL: Expected kernel $EXPECTED_UNAME (got $KREL). DO NOT LOAD."
        return 1
    fi

    if [ ! -c /dev/mem ]; then
        echo "FAIL: /dev/mem not found (need root shell)."
        return 1
    fi

    M_ORIL="$(read_phys_md5 "$ORIL_PAGE" "$ORIL_OFF" 4)"
    echo "ORIL @ 0x83541004 MD5 : $M_ORIL"
    if [ "$M_ORIL" != "$ORIL_MD5" ]; then
        echo "FAIL: ORIL magic mismatch (expected $ORIL_MD5). Wrong firmware or PA!"
        return 1
    fi
    echo "  OK  av-cam.bin ORIL header confirmed at PA 0x83541004!"

    M_HOOK="$(read_phys_md5 "$HOOK_PAGE" "$HOOK_OFF" 8)"
    echo "Hook @ 0x838df240 MD5 : $M_HOOK"
    if [ "$M_HOOK" = "$HOOK_STOCK_MD5" ]; then
        echo "  OK  Exact stock A6000 v3.21 bytes confirmed at PA 0x838df240!"
        echo "SAFE TO LOAD: run '$0 load'"
        return 0
    elif [ -d "$PARAM_DIR" ]; then
        echo "  NOTE iso_min_ss module is ALREADY loaded (hook veneer installed)."
        return 0
    else
        echo "FAIL: Bytes at 0x838df240 do not match stock v3.21 ($HOOK_STOCK_MD5)."
        echo "DO NOT LOAD (wrong firmware version?)."
        return 1
    fi
}

require_loaded() {
    if [ ! -d "$PARAM_DIR" ]; then
        echo "Module iso_min_ss is not loaded. Run '$0 load' first."
        exit 1
    fi
}

cmd_load() {
    if [ -d "$PARAM_DIR" ]; then
        echo "iso_min_ss is already loaded."
        cmd_status
        return 0
    fi
    if [ ! -f "$KO_PATH" ]; then
        echo "ERROR: $KO_PATH not found."
        return 1
    fi
    cmd_verify || return 1
    echo "Loading $KO_PATH (starts in mode=0 OFF — 100% stock behavior until enabled)..."
    insmod "$KO_PATH" || {
        echo "insmod FAILED! Recent dmesg:"
        dmesg | run_tail -n 15
        return 1
    }
    echo "Loaded successfully! Kernel log:"
    dmesg | grep iso_min_ss | run_tail -n 5
}

cmd_unload() {
    if [ ! -d "$PARAM_DIR" ]; then
        echo "iso_min_ss is not loaded."
        return 0
    fi
    echo 0 > "${PARAM_DIR}/mode" 2>/dev/null
    rmmod iso_min_ss || {
        echo "rmmod FAILED! Recent dmesg:"
        dmesg | run_tail -n 15
        return 1
    }
    echo "Unloaded cleanly! Original stock v3.21 bytes restored:"
    dmesg | grep iso_min_ss | run_tail -n 5
}

cmd_status() {
    require_loaded
    M="$(cat "${PARAM_DIR}/mode")"
    EV="$(cat "${PARAM_DIR}/ev_shift")"
    FTV="$(cat "${PARAM_DIR}/fixed_tv")"
    HITS="$(cat "${PARAM_DIR}/hits")"
    LM="$(cat "${PARAM_DIR}/last_mode")"
    LFL="$(cat "${PARAM_DIR}/last_fl")"
    LTV="$(cat "${PARAM_DIR}/last_tv")"
    ELIG="$(cat "${PARAM_DIR}/eligible" 2>/dev/null)"
    UILBL="$(cat "${PARAM_DIR}/ui" 2>/dev/null)"

    echo "=== ISO AUTO Min. SS (A6000 v3.21 RAM Mod) ==="
    case "$M" in
        0) echo "Setting   : OFF (100% stock A6000 AE)" ;;
        1)
            case "$EV" in
                -2) PNAME="SLOWER (-2 EV)" ;;
                -1) PNAME="SLOW (-1 EV)" ;;
                0)  PNAME="STD (0 EV, 1/FL_35eq)" ;;
                1)  PNAME="FAST (+1 EV)" ;;
                2)  PNAME="FASTER (+2 EV)" ;;
                *)  PNAME="RELATIVE (${EV} EV)" ;;
            esac
            echo "Setting   : $PNAME"
            ;;
        2) echo "Setting   : FIXED $(decode_tv "$FTV")" ;;
        *) echo "Setting   : Unknown mode=$M" ;;
    esac
    echo "Hook hits : $HITS"
    echo "Eligible  : $ELIG (1 = Still A + ISO AUTO, ui='$UILBL')"
    echo "Last mode : $(decode_mode "$LM")"
    echo "Last FL   : ${LFL}mm (35mm-eq; 0 = manual lens)"
    echo "Last Tv   : $(decode_tv "$LTV")"
}

usage() {
    cat <<EOF
Usage: $0 <command>

Setup / Safety (100% RAM-only, zero NAND writes):
  verify                 Read-only check of kernel, ORIL magic, and v3.21 hook bytes
  load                   Verify and load iso_min_ss.ko (starts in OFF/stock mode)
  unload                 Atomically restore stock v3.21 bytes and unload module
  status                 Show current setting and live AE hook diagnostics

Feature Presets (active ONLY in Still A mode with ISO AUTO):
  off                    Disable override (instant stock A6000 behavior)
  slower                 Focal-length relative: SLOWER (-2 EV)
  slow                   Focal-length relative: SLOW   (-1 EV)
  std                    Focal-length relative: STD    (0 EV, 1/FL_35eq)
  fast                   Focal-length relative: FAST   (+1 EV)
  faster                 Focal-length relative: FASTER (+2 EV)

Fixed Minimum Shutter Speeds (any 1/3-stop from 30s to 1/4000):
  Examples: 30s, 4s, 1s, 1/4, 1/15, 1/30, 1/60, 1/125, 1/250, 1/500, 1/1000, 1/4000
EOF
}

case "$1" in
    verify) cmd_verify ;;
    load)   cmd_load ;;
    unload) cmd_unload ;;
    status) cmd_status ;;
    off)
        require_loaded
        echo 0 > "${PARAM_DIR}/mode"
        echo "ISO AUTO Min. SS -> OFF (stock A6000 behavior)"
        ;;
    slower)
        require_loaded
        echo -2 > "${PARAM_DIR}/ev_shift"
        echo 1 > "${PARAM_DIR}/mode"
        echo "ISO AUTO Min. SS -> SLOWER (-2 EV)"
        ;;
    slow)
        require_loaded
        echo -1 > "${PARAM_DIR}/ev_shift"
        echo 1 > "${PARAM_DIR}/mode"
        echo "ISO AUTO Min. SS -> SLOW (-1 EV)"
        ;;
    std)
        require_loaded
        echo 0 > "${PARAM_DIR}/ev_shift"
        echo 1 > "${PARAM_DIR}/mode"
        echo "ISO AUTO Min. SS -> STD (0 EV, 1/FL_35eq)"
        ;;
    fast)
        require_loaded
        echo 1 > "${PARAM_DIR}/ev_shift"
        echo 1 > "${PARAM_DIR}/mode"
        echo "ISO AUTO Min. SS -> FAST (+1 EV)"
        ;;
    faster)
        require_loaded
        echo 2 > "${PARAM_DIR}/ev_shift"
        echo 1 > "${PARAM_DIR}/mode"
        echo "ISO AUTO Min. SS -> FASTER (+2 EV)"
        ;;
    ""|-h|--help|help)
        usage
        ;;
    *)
        APEX="$(speed_to_apex "$1")"
        if [ -z "$APEX" ]; then
            echo "Unknown command or shutter speed: $1"
            usage
            exit 1
        fi
        require_loaded
        echo "$APEX" > "${PARAM_DIR}/fixed_tv"
        echo 2 > "${PARAM_DIR}/mode"
        echo "ISO AUTO Min. SS -> FIXED $1 (APEX $APEX)"
        ;;
esac
