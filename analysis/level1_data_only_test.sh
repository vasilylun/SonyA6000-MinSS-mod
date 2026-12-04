#!/bin/sh
# =============================================================================
# level1_data_only_test.sh — Ultra-Conservative ZERO-CODE-PATCH RAM Test
# Sony ILCE-6000 (A6000) Official Firmware v3.21
#
# Uses Sony's OWN built-in factory override inside av-cam.bin (0x4383018a):
#   cfg2[0x87] (PA 0x83f6b865) : 1 = override FL->Tv lookup, 0 = stock
#   cfg2[0x88] (PA 0x83f6b866) : uint16_t LE APEX Tv (clamped to 1/60..1/500 by stock code)
#
# Zero code patched, zero kernel modules, zero I-cache risk, zero NAND writes!
# Use this as an optional sanity check before loading iso_min_ss.ko (which unlocks
# the full 30"..1/4000s range + SLOWER..FASTER focal-length presets).
# =============================================================================

ORIL_PAGE=537921
ORIL_OFF=4
ORIL_MD5="6800fd6280b5c1daaae0f253a447ebd8"

# cfg2[0x87..0x89] @ VA 0x43f6b865 = PA 0x83f6b865 (2213984357 = page 540523 + 2149)
CFG2_PA=2213984357
CFG2_PAGE=540523
CFG2_OFF=2149
CFG2_STOCK_MD5="693e9af84d3dfcc71e640e005bdc5e2e"

BB="/bin/busybox"
run_md5() { if [ -x "$BB" ]; then "$BB" md5sum "$@"; else md5sum "$@"; fi; }

read_phys_md5() {
    _h="$(dd if=/dev/mem bs=4096 skip="$1" count=1 2>/dev/null \
        | dd bs=1 skip="$2" count="$3" 2>/dev/null \
        | run_md5)"
    echo "${_h%% *}"
}

verify_oril() {
    if [ ! -c /dev/mem ]; then
        echo "FAIL: /dev/mem not found (need root shell)."
        return 1
    fi
    M_ORIL="$(read_phys_md5 "$ORIL_PAGE" "$ORIL_OFF" 4)"
    if [ "$M_ORIL" != "$ORIL_MD5" ]; then
        echo "ABORT: ORIL magic mismatch at PA 0x83541004 (got $M_ORIL, expected $ORIL_MD5)."
        return 1
    fi
    return 0
}

write_cfg2_3bytes() {
    OCT="$1"
    EXP_MD5="$2"
    LABEL="$3"

    verify_oril || return 1

    TMPF="/tmp/a6000_l1_cfg2.bin"
    rm -f "$TMPF"

    # Emit exact 3 bytes and self-verify MD5 BEFORE touching /dev/mem!
    echo -ne "$OCT" > "$TMPF"
    _h="$(run_md5 "$TMPF")"
    GOT_MD5="${_h%% *}"
    if [ "$GOT_MD5" != "$EXP_MD5" ]; then
        /bin/echo -ne "$OCT" > "$TMPF"
        _h="$(run_md5 "$TMPF")"
        GOT_MD5="${_h%% *}"
    fi
    if [ "$GOT_MD5" != "$EXP_MD5" ]; then
        rm -f "$TMPF"
        echo "ABORT: echo -ne did not generate expected 3 bytes (got $GOT_MD5, want $EXP_MD5)."
        echo "/dev/mem was NOT touched."
        return 1
    fi

    # Write 3 bytes directly to cfg2[0x87..0x89] in RAM (no conv=notrunc needed on char dev)
    dd if="$TMPF" of=/dev/mem bs=1 seek="$CFG2_PA" count=3 2>/dev/null
    rm -f "$TMPF"

    # Read back and confirm
    RB_MD5="$(read_phys_md5 "$CFG2_PAGE" "$CFG2_OFF" 3)"
    if [ "$RB_MD5" != "$EXP_MD5" ]; then
        echo "WARNING: Read-back MD5 mismatch ($RB_MD5 != $EXP_MD5)."
        return 1
    fi
    echo "OK: Level 1 data-only override -> $LABEL (verified in RAM at PA 0x83f6b865)"
}

case "$1" in
    verify)
        echo "=== Level 1 Read-Only Verification ==="
        verify_oril || exit 1
        echo "  OK  ORIL magic confirmed at PA 0x83541004"
        M_CFG="$(read_phys_md5 "$CFG2_PAGE" "$CFG2_OFF" 3)"
        echo "  cfg2[0x87..0x89] @ PA 0x83f6b865 MD5: $M_CFG"
        if [ "$M_CFG" = "$CFG2_STOCK_MD5" ]; then
            echo "  OK  cfg2[0x87..0x89] is stock (00 00 00 — override OFF)"
        else
            echo "  NOTE cfg2[0x87..0x89] currently modified (override active)"
        fi
        ;;
    off)   write_cfg2_3bytes '\0000\0000\0000' '693e9af84d3dfcc71e640e005bdc5e2e' 'OFF (stock)' ;;
    1/60)  write_cfg2_3bytes '\0001\0000\0026' '41d694c255776c5fdacfc8841ea0c91b' '1/60s' ;;
    1/80)  write_cfg2_3bytes '\0001\0125\0026' '8a4878615ab24dc562a09634ab4a2f3c' '1/80s' ;;
    1/100) write_cfg2_3bytes '\0001\0252\0026' 'e2f551d9a646c6dd1455fc7c93118dff' '1/100s' ;;
    1/125) write_cfg2_3bytes '\0001\0000\0027' '231de173bfb562474b8c5dbecea0aee2' '1/125s' ;;
    1/160) write_cfg2_3bytes '\0001\0125\0027' '543a604edda31514d3349d46be77e591' '1/160s' ;;
    1/200) write_cfg2_3bytes '\0001\0252\0027' '41ddbb32445c0152b1962fe32dc4fc83' '1/200s' ;;
    1/250) write_cfg2_3bytes '\0001\0000\0030' '7a94327c51a7bedcaccf9d6ff35b50cd' '1/250s' ;;
    1/320) write_cfg2_3bytes '\0001\0125\0030' 'ae597790b4927f1ddebd4017b1b89497' '1/320s' ;;
    1/400) write_cfg2_3bytes '\0001\0252\0030' '079f5b8423e6659708242166d946f0c5' '1/400s' ;;
    1/500) write_cfg2_3bytes '\0001\0000\0031' 'ddaa87ef1a1c322acf04c27cf82538b9' '1/500s' ;;
    *)
        echo "Usage: $0 {verify|off|1/60|1/80|1/100|1/125|1/160|1/200|1/250|1/320|1/400|1/500}"
        exit 1
        ;;
esac
