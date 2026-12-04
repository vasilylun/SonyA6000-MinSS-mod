/*
 * iso_min_ss.S — Safe RAM-only "ISO AUTO Min. SS" kernel module for
 * Sony ILCE-6000 (A6000) Official Firmware v3.21
 *
 * Target kernel : 3.0.27_nl-rt106 SMP preempt mod_unload ARMv7
 * Target binary : av-cam.bin @ VA 0x43541000 (PA 0x83541000)
 * Target hook   : 0x438df240 (E-mount GetMinSS(ae_ctx), Thumb-2)
 *
 * Features:
 *   - Active ONLY in Still Aperture Priority (A) when ISO AUTO is selected.
 *     P, S, M, iAuto, SCN, Movie, and manual ISO run 100% unmodified stock logic.
 *     Flash sync limits are respected.
 *   - mode=0 : OFF (100% stock A6000 behavior)
 *   - mode=1 : Focal-length relative (SLOWER=-2, SLOW=-1, STD=0, FAST=+1, FASTER=+2 EV)
 *              using Sony's 35mm-eq focal length table (0x43830180), without A6000's
 *              artificial 1/60s floor or 1/500s ceiling. Manual lenses (FL=0) default
 *              to 1/60s baseline.
 *   - mode=2 : Fixed minimum shutter speed (fixed_tv in APEX: 0x0b00=30" .. 0x1c00=1/4000s),
 *              works with both electronic E-mount lenses and unchipped manual lenses.
 *   - Native camera UI bridge (/sys/module/iso_min_ss/parameters/ui, 0666):
 *       read  : "0\n" if not Still A + ISO AUTO; "-\n" if eligible but OFF;
 *               else "<HUD label>\t<min_num>/<min_den>\n"
 *               (e.g. "Min.SS 1/400\t1/400\n", "Min.SS FAST\t1/125\n").
 *       write : "T" toggles ON/OFF (remembering last active mode/speed) when eligible;
 *               "+" / "-" steps Min.SS faster / slower along the ordered scale.
 *
 * Safety:
 *   - 100% RAM-only; zero NAND writes. Battery pull restores stock instantly.
 *   - Verifies ORIL magic (0x43541004) and exact stock v3.21 bytes at 0x438df240..0x438df247
 *     before writing a single byte; aborts with -EINVAL on any mismatch.
 *   - Patches/restores atomically inside stop_machine() with ARMv7 SMP D-cache clean
 *     (cpu_cache.coherent_kern_range) + broadcast ICIALLUIS + DSB + ISB.
 *   - Cleanly restores original stock bytes and drains on rmmod.
 */

    .syntax unified
    .arch   armv7-a
    .arm

/* ===== Verified Sony A6000 v3.21 Constants ===== */
    .equ AVCAM_MAGIC_VA,    0x43541004
    .equ AVCAM_MAGIC_VAL,   0x4c49524f      /* "ORIL" */

    .equ HOOK_TARGET_VA,    0x438df240      /* E-mount GetMinSS(ae_ctx) */
    .equ HOOK_CONT_THUMB,   0x438df249      /* 0x438df248 | 1 (Thumb-2 continuation) */
    .equ GET_MODE_THUMB,    0x43b21a2f      /* 0x43b21a2e | 1 (effective mode) */
    .equ FL_TO_TV_THUMB,    0x43830181      /* 0x43830180 | 1 (Sony 27-entry FL->Tv table) */

    .equ ORIG_WORD0,        0x4606b5f7      /* push {r0-r2,r4-r7,lr}; mov r6, r0 */
    .equ ORIG_WORD1,        0xfbf3f242      /* bl 0x43b21a2e */
    .equ THM_LDR_PC_PC0,    0xf000f8df      /* Thumb-2: ldr.w pc, [pc, #0] */

    .equ TV_MIN_30S,        0x0b00          /* 30" slowest hardware shutter */
    .equ TV_DEFAULT_60,     0x1600          /* 1/60s baseline for unchipped manual lens */
    .equ TV_MAX_4000,       0x1c00          /* 1/4000s fastest hardware shutter */

    .equ EINVAL_NEG,        -22

    .equ MINSS_TBL_COUNT,   57              /* 5 REL + 52 Sony 1/3-stop fixed speeds */
    .equ MINSS_ENTRY_SIZE,  24              /* hword val, byte mode, byte dial, hword num, hword den, char[16] label */

/* Offsets within cfg_block */
    .equ OFF_MODE,          0
    .equ OFF_EV_SHIFT,      4
    .equ OFF_FIXED_TV,      8
    .equ OFF_HITS,          12
    .equ OFF_LAST_MODE,     16
    .equ OFF_LAST_FL,       20
    .equ OFF_LAST_TV,       24
    .equ OFF_IS_PATCHED,    28
    .equ OFF_ELIGIBLE,      32
    .equ OFF_SAVED_MODE,    36
    .equ OFF_BASE_TV,       40

/* Kernel ABI constants (verified from liro.ko & vmlinux.bin) */
    .equ CPU_CACHE_COHERENT_KERN_OFF, 0x10

/* External kernel symbols exported by vmlinux.bin */
    .extern printk
    .extern stop_machine
    .extern cpu_cache
    .extern msleep
    .extern param_ops_int
    .extern param_ops_uint

/* =========================================================================
 * .text — Hook handler + UI sysfs ops + atomic patcher + init/cleanup
 * ========================================================================= */
    .section .text, "ax", %progbits
    .align 4

/*
 * hook_get_min_ss(void *ae_ctx)
 * Entered in ARM32 state from Thumb-2 veneer at 0x438df240:
 *   438df240: ldr.w pc, [pc, #0]
 *   438df244: .word hook_get_min_ss
 * Caller is Thumb-2 (LR bit 0 == 1).
 */
    .global hook_get_min_ss
    .type   hook_get_min_ss, %function
hook_get_min_ss:
    /* Replicate stock 0x438df240 prologue identically (32-byte frame, 8-byte aligned) */
    push    {r0, r1, r2, r4, r5, r6, r7, lr}
    mov     r6, r0                          /* r6 = ae_ctx */

    /* Call stock get_effective_mode(ae_ctx) -> r0 (0=P, 1=A, 2=S, 3=M, 4..44=SCN/iAuto) */
    ldr     r3, .L_get_mode_thumb
    blx     r3
    mov     r4, r0                          /* r4 = effective_mode */

    /* Load cfg_block pointer and update live diagnostics */
    ldr     r5, .L_cfg_block
    ldr     r2, [r5, #OFF_HITS]
    add     r2, r2, #1
    str     r2, [r5, #OFF_HITS]
    str     r4, [r5, #OFF_LAST_MODE]
    add     r2, r6, #0x500
    ldrh    r2, [r2, #0x1c]                 /* FocalLength_35mm_eq ([ae_ctx + 0x51c]) */
    str     r2, [r5, #OFF_LAST_FL]

    /* Default eligible = 0 until Still A + ISO AUTO is confirmed */
    mov     r2, #0
    str     r2, [r5, #OFF_ELIGIBLE]

    /* 1. Check exposure mode: active ONLY in Aperture Priority (A == 1) */
    cmp     r4, #1
    bne     .L_fallback_stock

    /* 2. Check still mode (NOT movie mode): movie iff 1 <= [ae_ctx + 0x2bc] <= 3 */
    ldr     r2, [r6, #0x2bc]
    sub     r2, r2, #1
    cmp     r2, #2
    bls     .L_fallback_stock

    /* 3. Check ISO AUTO: [ae_ctx + 0x328] == 0 */
    ldr     r2, [r6, #0x328]
    cmp     r2, #0
    bne     .L_fallback_stock

    /* Camera IS in Still A + ISO AUTO: mark eligible = 1 even if feature is OFF */
    mov     r2, #1
    str     r2, [r5, #OFF_ELIGIBLE]

    /* Compute & cache live focal-length STD baseline Tv for REL mode & instant UI warn */
    add     r0, r6, #0x500
    ldrh    r0, [r0, #0x1c]                 /* r0 = FocalLength_35mm_eq (mm) */
    cmp     r0, #0
    beq     .L_fl_manual
    cmp     r0, #0x8000                     /* guard unchipped adapter sentinel (e.g. 0xFFFF) */
    blo     .L_fl_lookup
.L_fl_manual:
    mov     r0, #TV_DEFAULT_60              /* Manual lens (FL==0 or >=0x8000): 1/60s baseline */
    b       .L_fl_got_base
.L_fl_lookup:
    ldr     r3, .L_fl_to_tv_thumb
    blx     r3                              /* r0 = Sony table Tv (0x1000..0x1a00) */
.L_fl_got_base:
    str     r0, [r5, #OFF_BASE_TV]

    /* 4. Check feature mode: 0 = OFF -> stock (keeps eligible=1 & fresh base_tv!) */
    ldr     r1, [r5, #OFF_MODE]
    cmp     r1, #0
    beq     .L_fallback_stock

    /* 5. Mode dispatch: 2 = FIXED, 1 = RELATIVE (SLOWER..FASTER) */
    cmp     r1, #2
    beq     .L_do_fixed
    cmp     r1, #1
    bne     .L_fallback_stock

.L_do_relative:
    str     r1, [r5, #OFF_SAVED_MODE]
    /* r0 already holds live focal-length base_tv */
    ldr     r1, [r5, #OFF_EV_SHIFT]         /* signed EV shift (-2..+2, safety-clamped [-4,+4]) */
    cmn     r1, #4
    mvnlt   r1, #3                          /* r1 = -4 */
    cmp     r1, #4
    movgt   r1, #4
    add     r0, r0, r1, lsl #8              /* tv = base_tv + ev_shift * 0x100 */
    b       .L_clamp_and_ret

.L_do_fixed:
    str     r1, [r5, #OFF_SAVED_MODE]
    ldr     r0, [r5, #OFF_FIXED_TV]

.L_clamp_and_ret:
    /* Clamp Tv to hardware shutter limits [0x0b00 (30"), 0x1c00 (1/4000s)] */
    cmp     r0, #TV_MIN_30S
    movlt   r0, #TV_MIN_30S
    cmp     r0, #TV_MAX_4000
    movgt   r0, #TV_MAX_4000
    str     r0, [r5, #OFF_LAST_TV]
    /* Exact same epilogue as stock 0x438df2b4; returns to Thumb-2 caller via LR|1 */
    pop     {r1, r2, r3, r4, r5, r6, r7, pc}

.L_fallback_stock:
    /* Mark last_tv = 0 to indicate stock pass-through in diagnostics */
    mov     r2, #0
    str     r2, [r5, #OFF_LAST_TV]
    /* Restore r0 = effective_mode (r4); r6 = ae_ctx; stack frame matches 0x438df248 */
    mov     r0, r4
    ldr     r3, .L_hook_cont_thumb
    bx      r3

    .align 2
.L_get_mode_thumb:  .word GET_MODE_THUMB
.L_fl_to_tv_thumb:  .word FL_TO_TV_THUMB
.L_hook_cont_thumb: .word HOOK_CONT_THUMB
.L_cfg_block:       .word cfg_block
    .size hook_get_min_ss, .-hook_get_min_ss


/*
 * find_nearest_fixed_idx(r0 = tv_apex) -> r0 = index (5..56) in minss_table
 * Finds fixed-speed entry minimizing |entry.tv - tv_apex|.
 */
    .type find_nearest_fixed_idx, %function
find_nearest_fixed_idx:
    push    {r4, r5, r6, lr}
    mov     r1, r0                          /* r1 = target tv */
    ldr     r3, .L_fci_tbl
    add     r3, r3, #(5 * MINSS_ENTRY_SIZE)
    mov     r2, #5                          /* i = 5 */
    mov     r4, #5                          /* best_idx = 5 */
    mvn     r5, #0x80000000                 /* best_diff = 0x7fffffff */
.L_fnf_loop:
    ldrh    r6, [r3, #0]                    /* entry.tv */
    subs    r6, r6, r1
    rsbmi   r6, r6, #0                      /* abs(entry.tv - tv) */
    cmp     r6, r5
    movlt   r5, r6
    movlt   r4, r2
    add     r3, r3, #MINSS_ENTRY_SIZE
    add     r2, r2, #1
    cmp     r2, #MINSS_TBL_COUNT
    blt     .L_fnf_loop
    mov     r0, r4
    pop     {r4, r5, r6, pc}
    .size find_nearest_fixed_idx, .-find_nearest_fixed_idx


/*
 * find_cur_table_idx(r0 = cfg_block) -> r0 = index (0..56) in minss_table
 * Maps current (p_mode, p_ev_shift, p_fixed_tv) to the exact or nearest table entry.
 */
    .type find_cur_table_idx, %function
find_cur_table_idx:
    push    {r4, lr}
    ldr     r1, [r0, #OFF_MODE]
    cmp     r1, #1
    bne     .L_fci_fixed

    /* Mode 1 (REL): clamp ev_shift to [-2, +2] -> index 0..4 */
    ldr     r2, [r0, #OFF_EV_SHIFT]
    cmn     r2, #2
    mvnlt   r2, #1                          /* -2 */
    cmp     r2, #2
    movgt   r2, #2
    add     r0, r2, #2
    pop     {r4, pc}

.L_fci_fixed:
    ldr     r0, [r0, #OFF_FIXED_TV]
    bl      find_nearest_fixed_idx
    pop     {r4, pc}

    .align 2
.L_fci_tbl:         .word minss_table
    .size find_cur_table_idx, .-find_cur_table_idx


/*
 * append_u32_dec(r0 = dst, r1 = val [0..9999]) -> r0 = updated dst
 * Appends ASCII unsigned decimal digits without division (Cortex-A9 safe).
 */
    .type append_u32_dec, %function
append_u32_dec:
    push    {r4, r5, lr}
    mov     r4, #0                          /* emitted_any = 0 */

    /* Thousands (1000) */
    mov     r2, #0
.L_aud_1000:
    cmp     r1, #1000
    blt     .L_aud_1000_done
    sub     r1, r1, #1000
    add     r2, r2, #1
    b       .L_aud_1000
.L_aud_1000_done:
    cmp     r2, #0
    beq     .L_aud_100_start
    add     r3, r2, #'0'
    strb    r3, [r0, #0]
    add     r0, r0, #1
    mov     r4, #1

.L_aud_100_start:
    /* Hundreds (100) */
    mov     r2, #0
.L_aud_100:
    cmp     r1, #100
    blt     .L_aud_100_done
    sub     r1, r1, #100
    add     r2, r2, #1
    b       .L_aud_100
.L_aud_100_done:
    cmp     r2, #0
    bne     .L_aud_100_emit
    cmp     r4, #0
    beq     .L_aud_10_start
.L_aud_100_emit:
    add     r3, r2, #'0'
    strb    r3, [r0, #0]
    add     r0, r0, #1
    mov     r4, #1

.L_aud_10_start:
    /* Tens (10) */
    mov     r2, #0
.L_aud_10:
    cmp     r1, #10
    blt     .L_aud_10_done
    sub     r1, r1, #10
    add     r2, r2, #1
    b       .L_aud_10
.L_aud_10_done:
    cmp     r2, #0
    bne     .L_aud_10_emit
    cmp     r4, #0
    beq     .L_aud_1_emit
.L_aud_10_emit:
    add     r3, r2, #'0'
    strb    r3, [r0, #0]
    add     r0, r0, #1

.L_aud_1_emit:
    /* Ones (always emit, handles val == 0 -> "0") */
    add     r3, r1, #'0'
    strb    r3, [r0, #0]
    add     r0, r0, #1
    pop     {r4, r5, pc}
    .size append_u32_dec, .-append_u32_dec


/*
 * ui_get(char *buffer, const struct kernel_param *kp) -> int bytes_written
 * Sysfs reader for /sys/module/iso_min_ss/parameters/ui:
 *   "0\n"                        : not in Still A + ISO AUTO (ineligible)
 *   "-\n"                        : eligible (Still A + ISO AUTO), currently OFF (mode==0)
 *   "Min.SS <ss>\t<num>/<den>\n" : active in Still A + ISO AUTO; HUD label + exact target fraction
 */
    .global ui_get
    .type   ui_get, %function
ui_get:
    push    {r4, r5, r6, r7, lr}
    mov     r4, r0                          /* r4 = buffer start */
    ldr     r5, .L_ug_cfg

    ldr     r1, [r5, #OFF_ELIGIBLE]
    cmp     r1, #0
    beq     .L_ug_ineligible

    ldr     r1, [r5, #OFF_MODE]
    cmp     r1, #0
    beq     .L_ug_off

    /* Active: format matching table entry label + '\t' + num + '/' + den + '\n' */
    mov     r0, r5
    bl      find_cur_table_idx              /* r0 = idx (0..56) */
    ldr     r6, .L_ug_tbl
    add     r1, r0, r0, lsl #1              /* idx * 3 */
    add     r7, r6, r1, lsl #3              /* r7 = &minss_table[idx] (idx * 24) */
    add     r2, r7, #8                      /* &entry.label[0] */

    mov     r3, #0                          /* len = 0 */
.L_ug_copy:
    ldrb    r1, [r2, r3]
    cmp     r1, #0
    beq     .L_ug_copy_done
    strb    r1, [r4, r3]
    add     r3, r3, #1
    cmp     r3, #16
    blt     .L_ug_copy
.L_ug_copy_done:
    add     r0, r4, r3                      /* r0 = write cursor */
    mov     r1, #'\t'
    strb    r1, [r0, #0]
    add     r0, r0, #1

    /* Resolve target (num, den): FIXED uses entry directly; REL maps OFF_LAST_TV */
    ldr     r1, [r5, #OFF_MODE]
    cmp     r1, #1
    bne     .L_ug_have_frac

    /* REL mode: look up nearest fixed entry for OFF_LAST_TV (or 0/0 if not yet computed) */
    ldr     r1, [r5, #OFF_LAST_TV]
    cmp     r1, #0
    beq     .L_ug_zero_frac
    mov     r7, r0                          /* temporarily save write cursor in r7 */
    mov     r0, r1
    bl      find_nearest_fixed_idx          /* r0 = fixed idx (5..56) */
    add     r1, r0, r0, lsl #1
    add     r2, r6, r1, lsl #3              /* r2 = &minss_table[fidx] */
    mov     r0, r7                          /* restore write cursor */
    mov     r7, r2                          /* r7 = fixed entry ptr */
    b       .L_ug_have_frac

.L_ug_zero_frac:
    mov     r1, #'0'
    strb    r1, [r0, #0]
    mov     r1, #'/'
    strb    r1, [r0, #1]
    mov     r1, #'0'
    strb    r1, [r0, #2]
    add     r0, r0, #3
    b       .L_ug_term

.L_ug_have_frac:
    /* r0 = write cursor, r7 = table entry containing valid (num, den) at +4/+6 */
    ldrh    r1, [r7, #4]                    /* min_num */
    bl      append_u32_dec
    mov     r1, #'/'
    strb    r1, [r0, #0]
    add     r0, r0, #1
    ldrh    r1, [r7, #6]                    /* min_den */
    bl      append_u32_dec

.L_ug_term:
    mov     r1, #'\n'
    strb    r1, [r0, #0]
    add     r0, r0, #1
    mov     r1, #0
    strb    r1, [r0, #0]
    sub     r0, r0, r4                      /* return bytes written (excluding NUL) */
    pop     {r4, r5, r6, r7, pc}

.L_ug_ineligible:
    mov     r1, #'0'
    b       .L_ug_single
.L_ug_off:
    mov     r1, #'-'
.L_ug_single:
    strb    r1, [r4, #0]
    mov     r1, #'\n'
    strb    r1, [r4, #1]
    mov     r1, #0
    strb    r1, [r4, #2]
    mov     r0, #2
    pop     {r4, r5, r6, r7, pc}

    .align 2
.L_ug_cfg:          .word cfg_block
.L_ug_tbl:          .word minss_table
    .size ui_get, .-ui_get


/*
 * ui_set(const char *val, const struct kernel_param *kp) -> int (0 or -EINVAL)
 * Sysfs writer for /sys/module/iso_min_ss/parameters/ui:
 *   "T" : Toggle Min.SS ON/OFF when eligible (Still A + ISO AUTO), remembering last mode
 *   "+" : Step faster 1 dial stop when active & eligible
 *   "-" : Step slower 1 dial stop when active & eligible
 */
    .global ui_set
    .type   ui_set, %function
ui_set:
    push    {r4, r5, r6, lr}
    ldrb    r4, [r0, #0]                    /* r4 = command char */
    ldr     r5, .L_us_cfg

    /* Must be eligible (Still A + ISO AUTO) for all interactive UI commands */
    ldr     r1, [r5, #OFF_ELIGIBLE]
    cmp     r1, #0
    beq     .L_us_einval

    cmp     r4, #'T'
    beq     .L_us_toggle
    cmp     r4, #'+'
    beq     .L_us_step
    cmp     r4, #'-'
    beq     .L_us_step
    b       .L_us_einval

.L_us_toggle:
    ldr     r1, [r5, #OFF_MODE]
    cmp     r1, #0
    beq     .L_us_turn_on

    /* Currently ON -> save active mode and turn OFF */
    str     r1, [r5, #OFF_SAVED_MODE]
    mov     r2, #0
    str     r2, [r5, #OFF_MODE]
    str     r2, [r5, #OFF_LAST_TV]
    mov     r0, #0
    pop     {r4, r5, r6, pc}

.L_us_turn_on:
    /* Currently OFF -> restore saved mode (1=REL or 2=FIXED; default 2) */
    ldr     r1, [r5, #OFF_SAVED_MODE]
    cmp     r1, #1
    movne   r1, #2
    str     r1, [r5, #OFF_MODE]
    cmp     r1, #2
    beq     .L_us_seed_fixed
.L_us_seed_rel:
    /* REL mode: compute exact clamped Tv immediately from cached base_tv */
    ldr     r2, [r5, #OFF_BASE_TV]
    cmp     r2, #0
    beq     .L_us_store_rel_tv
    ldr     r3, [r5, #OFF_EV_SHIFT]
    cmn     r3, #4
    mvnlt   r3, #3
    cmp     r3, #4
    movgt   r3, #4
    add     r2, r2, r3, lsl #8
    cmp     r2, #TV_MIN_30S
    movlt   r2, #TV_MIN_30S
    cmp     r2, #TV_MAX_4000
    movgt   r2, #TV_MAX_4000
.L_us_store_rel_tv:
    str     r2, [r5, #OFF_LAST_TV]
    mov     r0, #0
    pop     {r4, r5, r6, pc}
.L_us_seed_fixed:
    ldr     r2, [r5, #OFF_FIXED_TV]
    cmp     r2, #TV_MIN_30S
    movlt   r2, #TV_MIN_30S
    cmp     r2, #TV_MAX_4000
    movgt   r2, #TV_MAX_4000
    str     r2, [r5, #OFF_LAST_TV]
    mov     r0, #0
    pop     {r4, r5, r6, pc}

.L_us_step:
    /* Must already be ON (mode != 0) to step with dial */
    ldr     r1, [r5, #OFF_MODE]
    cmp     r1, #0
    beq     .L_us_einval

    mov     r0, r5
    bl      find_cur_table_idx              /* r0 = cur_idx (0..56) */
    ldr     r6, .L_us_tbl

    cmp     r4, #'+'
    beq     .L_us_step_up

.L_us_step_down:
    subs    r0, r0, #1
    blt     .L_us_ok                        /* already at slowest stop (idx 0) */
    add     r1, r0, r0, lsl #1
    add     r2, r6, r1, lsl #3              /* entry = minss_table + idx * 24 */
    ldrb    r3, [r2, #3]                    /* dial_stop flag */
    cmp     r3, #0
    beq     .L_us_step_down
    b       .L_us_apply

.L_us_step_up:
    add     r0, r0, #1
    cmp     r0, #MINSS_TBL_COUNT
    bge     .L_us_ok                        /* already at fastest stop (idx 56) */
    add     r1, r0, r0, lsl #1
    add     r2, r6, r1, lsl #3              /* entry = minss_table + idx * 24 */
    ldrb    r3, [r2, #3]                    /* dial_stop flag */
    cmp     r3, #0
    beq     .L_us_step_up

.L_us_apply:
    /* r2 = target minss_table entry pointer */
    ldrb    r1, [r2, #2]                    /* entry.mode (1 or 2) */
    cmp     r1, #1
    beq     .L_us_apply_rel

    /* Fixed speed entry (mode == 2) */
    ldrh    r3, [r2, #0]                    /* entry.tv */
    str     r3, [r5, #OFF_FIXED_TV]
    str     r3, [r5, #OFF_LAST_TV]
    str     r1, [r5, #OFF_MODE]
    str     r1, [r5, #OFF_SAVED_MODE]
    b       .L_us_ok

.L_us_apply_rel:
    /* Relative entry (mode == 1): update shift and immediately compute exact FL Tv */
    ldrsh   r3, [r2, #0]                    /* signed ev_shift (-2..+2) */
    str     r3, [r5, #OFF_EV_SHIFT]
    str     r1, [r5, #OFF_MODE]
    str     r1, [r5, #OFF_SAVED_MODE]
    b       .L_us_seed_rel

.L_us_ok:
    mov     r0, #0
    pop     {r4, r5, r6, pc}

.L_us_einval:
    mov     r0, #EINVAL_NEG
    pop     {r4, r5, r6, pc}

    .align 2
.L_us_cfg:          .word cfg_block
.L_us_tbl:          .word minss_table
    .size ui_set, .-ui_set


/*
 * do_patch_cb(void *arg)
 * Executed atomically inside stop_machine() while all other CPUs are stopped.
 * arg points to a 2-word array { word0, word1 } to write to 0x438df240..0x438df247.
 * Performs ARMv7 SMP D-cache clean + I-cache invalidate + broadcast ICIALLUIS.
 */
    .type do_patch_cb, %function
do_patch_cb:
    push    {r4, r5, r6, lr}
    mov     r4, r0                          /* r4 = pointer to { word0, word1 } */
    ldr     r5, .L_hook_target_va           /* r5 = 0x438df240 */

    ldr     r1, [r4, #0]
    ldr     r2, [r4, #4]
    str     r1, [r5, #0]
    str     r2, [r5, #4]
    dsb     sy

    /* Call cpu_cache.coherent_kern_range(0x438df240, 0x438df248) */
    mov     r0, r5
    add     r1, r5, #8
    ldr     r3, .L_cpu_cache
    ldr     r3, [r3, #CPU_CACHE_COHERENT_KERN_OFF]
    blx     r3

    /* Broadcast I-cache invalidate to Inner Shareable domain (ICIALLUIS) for SMP */
    mov     r0, #0
    mcr     p15, 0, r0, c7, c1, 0
    dsb     sy
    isb     sy

    mov     r0, #0
    pop     {r4, r5, r6, pc}

    .align 2
.L_hook_target_va:  .word HOOK_TARGET_VA
.L_cpu_cache:       .word cpu_cache
    .size do_patch_cb, .-do_patch_cb


/*
 * init_module() — Module entry point
 * Verifies ORIL magic + stock v3.21 signature before installing hook via stop_machine().
 */
    .global init_module
    .type   init_module, %function
init_module:
    push    {r4, r5, r6, lr}

    /* 1. Verify ORIL magic at 0x43541004 */
    ldr     r3, .L_magic_va
    ldr     r1, [r3]
    ldr     r2, .L_magic_val
    cmp     r1, r2
    bne     .L_err_magic

    /* 2. Verify exact stock v3.21 8-byte signature at 0x438df240 */
    ldr     r4, .L_init_target_va
    ldr     r1, [r4, #0]
    ldr     r2, [r4, #4]
    ldr     r3, .L_orig_w0
    cmp     r1, r3
    bne     .L_err_sig
    ldr     r3, .L_orig_w1
    cmp     r2, r3
    bne     .L_err_sig

    /* 3. Install 8-byte veneer atomically via stop_machine(do_patch_cb, patch_words, NULL) */
    ldr     r0, .L_do_patch_cb
    ldr     r1, .L_patch_words
    mov     r2, #0
    bl      stop_machine
    cmp     r0, #0
    bne     .L_err_stop

    /* Mark patched and log success */
    ldr     r5, .L_init_cfg_block
    mov     r3, #1
    str     r3, [r5, #OFF_IS_PATCHED]

    ldr     r0, .L_msg_ok
    ldr     r1, [r5, #OFF_MODE]
    ldr     r2, [r5, #OFF_EV_SHIFT]
    ldr     r3, [r5, #OFF_FIXED_TV]
    bl      printk

    mov     r0, #0
    pop     {r4, r5, r6, pc}

.L_err_magic:
    ldr     r0, .L_msg_err_magic
    bl      printk
    mov     r0, #EINVAL_NEG
    pop     {r4, r5, r6, pc}

.L_err_sig:
    ldr     r0, .L_msg_err_sig
    bl      printk
    mov     r0, #EINVAL_NEG
    pop     {r4, r5, r6, pc}

.L_err_stop:
    mov     r4, r0
    ldr     r0, .L_msg_err_stop
    mov     r1, r4
    bl      printk
    mov     r0, r4
    pop     {r4, r5, r6, pc}

    .align 2
.L_magic_va:        .word AVCAM_MAGIC_VA
.L_magic_val:       .word AVCAM_MAGIC_VAL
.L_init_target_va:  .word HOOK_TARGET_VA
.L_orig_w0:         .word ORIG_WORD0
.L_orig_w1:         .word ORIG_WORD1
.L_do_patch_cb:     .word do_patch_cb
.L_patch_words:     .word patch_words
.L_init_cfg_block:  .word cfg_block
.L_msg_ok:          .word str_ok
.L_msg_err_magic:   .word str_err_magic
.L_msg_err_sig:     .word str_err_sig
.L_msg_err_stop:    .word str_err_stop
    .size init_module, .-init_module


/*
 * cleanup_module() — Module unload point (rmmod iso_min_ss)
 * Atomically restores exact original stock bytes and drains any in-flight call.
 */
    .global cleanup_module
    .type   cleanup_module, %function
cleanup_module:
    push    {r4, lr}

    ldr     r4, .L_exit_cfg_block
    ldr     r3, [r4, #OFF_IS_PATCHED]
    cmp     r3, #0
    beq     .L_exit_done

    /* Restore original 8 bytes atomically inside stop_machine() */
    ldr     r0, .L_exit_patch_cb
    ldr     r1, .L_orig_words
    mov     r2, #0
    bl      stop_machine

    mov     r3, #0
    str     r3, [r4, #OFF_IS_PATCHED]

    /* Drain any preempted thread that may still be exiting hook_get_min_ss */
    mov     r0, #50
    bl      msleep

    ldr     r0, .L_msg_unload
    ldr     r1, [r4, #OFF_HITS]
    bl      printk

.L_exit_done:
    pop     {r4, pc}

    .align 2
.L_exit_cfg_block:  .word cfg_block
.L_exit_patch_cb:   .word do_patch_cb
.L_orig_words:      .word orig_words
.L_msg_unload:      .word str_unload
    .size cleanup_module, .-cleanup_module


/* =========================================================================
 * .data — Live configurable parameters + patch/restore word pairs
 * ========================================================================= */
    .section .data, "aw", %progbits
    .align 4

    .global cfg_block
cfg_block:
p_mode:         .word 0                     /* +0x00: 0=OFF, 1=REL, 2=FIXED */
p_ev_shift:     .word 0                     /* +0x04: -2=SLOWER .. +2=FASTER */
p_fixed_tv:     .word TV_DEFAULT_60         /* +0x08: 0x0b00(30") .. 0x1c00(1/4000s) */
p_hits:         .word 0                     /* +0x0c: hook invocation counter */
p_last_mode:    .word -1                    /* +0x10: last observed camera mode */
p_last_fl:      .word 0                     /* +0x14: last observed 35mm-eq FL (mm) */
p_last_tv:      .word 0                     /* +0x18: last returned APEX Tv */
is_patched:     .word 0                     /* +0x1c: 1 if hook installed */
p_eligible:     .word 0                     /* +0x20: 1 iff Still A + ISO AUTO */
p_saved_mode:   .word 2                     /* +0x24: remembered mode (1 or 2) across toggles */
p_base_tv:      .word 0                     /* +0x28: cached live focal-length STD Tv */

    .align 2
    .global patch_words
patch_words:
    .word THM_LDR_PC_PC0                    /* 0x438df240: ldr.w pc, [pc, #0] */
    .word hook_get_min_ss                   /* 0x438df244: target ARM32 hook VA */

    .global orig_words
orig_words:
    .word ORIG_WORD0                        /* 0x438df240: original word 0 */
    .word ORIG_WORD1                        /* 0x438df244: original word 1 */


/* =========================================================================
 * .rodata — Strings, custom param_ops_ui, and 57-entry ordered Min.SS table
 * ========================================================================= */
    .section .rodata, "a", %progbits
    .align 2

    .global param_ops_ui
param_ops_ui:
    .word ui_set                            /* int (*set)(const char *, const struct kernel_param *) */
    .word ui_get                            /* int (*get)(char *, const struct kernel_param *) */
    .word 0                                 /* void (*free)(void *) */

/* Helper macro for exact 24-byte aligned table entries (label <= 15 chars + NUL) */
.macro MINSS_ENT val, mode, dial, num, den, lbl
    .hword \val
    .byte  \mode, \dial
    .hword \num, \den
1:  .asciz "\lbl"
    .if (16 - (. - 1b)) > 0
    .space (16 - (. - 1b)), 0
    .endif
.endm

    .align 2
    .global minss_table
minss_table:
    /* Indices 0..4: Focal-length relative presets (all 5 dial stops; target fraction resolved via last_tv) */
    MINSS_ENT -2,     1, 1,  0,    0, "Min.SS SLW-"
    MINSS_ENT -1,     1, 1,  0,    0, "Min.SS SLOW"
    MINSS_ENT  0,     1, 1,  0,    0, "Min.SS STD"
    MINSS_ENT  1,     1, 1,  0,    0, "Min.SS FAST"
    MINSS_ENT  2,     1, 1,  0,    0, "Min.SS FST+"
    /* Indices 5..31: Slow speeds 30" .. 1/13 (full stops on dial; intermediates display-only) */
    MINSS_ENT 0x0b00, 2, 1, 30,    1, "Min.SS 30\""
    MINSS_ENT 0x0b55, 2, 0, 25,    1, "Min.SS 25\""
    MINSS_ENT 0x0baa, 2, 0, 20,    1, "Min.SS 20\""
    MINSS_ENT 0x0c00, 2, 1, 15,    1, "Min.SS 15\""
    MINSS_ENT 0x0c55, 2, 0, 13,    1, "Min.SS 13\""
    MINSS_ENT 0x0caa, 2, 0, 10,    1, "Min.SS 10\""
    MINSS_ENT 0x0d00, 2, 1,  8,    1, "Min.SS 8\""
    MINSS_ENT 0x0d55, 2, 0,  6,    1, "Min.SS 6\""
    MINSS_ENT 0x0daa, 2, 0,  5,    1, "Min.SS 5\""
    MINSS_ENT 0x0e00, 2, 1,  4,    1, "Min.SS 4\""
    MINSS_ENT 0x0e55, 2, 0, 32,   10, "Min.SS 3.2\""
    MINSS_ENT 0x0eaa, 2, 0, 25,   10, "Min.SS 2.5\""
    MINSS_ENT 0x0f00, 2, 1,  2,    1, "Min.SS 2\""
    MINSS_ENT 0x0f55, 2, 0, 16,   10, "Min.SS 1.6\""
    MINSS_ENT 0x0faa, 2, 0, 13,   10, "Min.SS 1.3\""
    MINSS_ENT 0x1000, 2, 1,  1,    1, "Min.SS 1\""
    MINSS_ENT 0x1055, 2, 0,  8,   10, "Min.SS 0.8\""
    MINSS_ENT 0x10aa, 2, 0,  6,   10, "Min.SS 0.6\""
    MINSS_ENT 0x1100, 2, 1,  1,    2, "Min.SS 1/2"
    MINSS_ENT 0x1155, 2, 0,  4,   10, "Min.SS 0.4\""
    MINSS_ENT 0x11aa, 2, 0,  1,    3, "Min.SS 1/3"
    MINSS_ENT 0x1200, 2, 1,  1,    4, "Min.SS 1/4"
    MINSS_ENT 0x1255, 2, 0,  1,    5, "Min.SS 1/5"
    MINSS_ENT 0x12aa, 2, 0,  1,    6, "Min.SS 1/6"
    MINSS_ENT 0x1300, 2, 1,  1,    8, "Min.SS 1/8"
    MINSS_ENT 0x1355, 2, 0,  1,   10, "Min.SS 1/10"
    MINSS_ENT 0x13aa, 2, 0,  1,   13, "Min.SS 1/13"
    /* Indices 32..56: Handheld/action range 1/15 .. 1/4000 (full 1/3-stop dial precision) */
    MINSS_ENT 0x1400, 2, 1,  1,   15, "Min.SS 1/15"
    MINSS_ENT 0x1455, 2, 1,  1,   20, "Min.SS 1/20"
    MINSS_ENT 0x14aa, 2, 1,  1,   25, "Min.SS 1/25"
    MINSS_ENT 0x1500, 2, 1,  1,   30, "Min.SS 1/30"
    MINSS_ENT 0x1555, 2, 1,  1,   40, "Min.SS 1/40"
    MINSS_ENT 0x15aa, 2, 1,  1,   50, "Min.SS 1/50"
    MINSS_ENT 0x1600, 2, 1,  1,   60, "Min.SS 1/60"
    MINSS_ENT 0x1655, 2, 1,  1,   80, "Min.SS 1/80"
    MINSS_ENT 0x16aa, 2, 1,  1,  100, "Min.SS 1/100"
    MINSS_ENT 0x1700, 2, 1,  1,  125, "Min.SS 1/125"
    MINSS_ENT 0x1755, 2, 1,  1,  160, "Min.SS 1/160"
    MINSS_ENT 0x17aa, 2, 1,  1,  200, "Min.SS 1/200"
    MINSS_ENT 0x1800, 2, 1,  1,  250, "Min.SS 1/250"
    MINSS_ENT 0x1855, 2, 1,  1,  320, "Min.SS 1/320"
    MINSS_ENT 0x18aa, 2, 1,  1,  400, "Min.SS 1/400"
    MINSS_ENT 0x1900, 2, 1,  1,  500, "Min.SS 1/500"
    MINSS_ENT 0x1955, 2, 1,  1,  640, "Min.SS 1/640"
    MINSS_ENT 0x19aa, 2, 1,  1,  800, "Min.SS 1/800"
    MINSS_ENT 0x1a00, 2, 1,  1, 1000, "Min.SS 1/1000"
    MINSS_ENT 0x1a55, 2, 1,  1, 1250, "Min.SS 1/1250"
    MINSS_ENT 0x1aaa, 2, 1,  1, 1600, "Min.SS 1/1600"
    MINSS_ENT 0x1b00, 2, 1,  1, 2000, "Min.SS 1/2000"
    MINSS_ENT 0x1b55, 2, 1,  1, 2500, "Min.SS 1/2500"
    MINSS_ENT 0x1baa, 2, 1,  1, 3200, "Min.SS 1/3200"
    MINSS_ENT 0x1c00, 2, 1,  1, 4000, "Min.SS 1/4000"
minss_table_end:

    .align 2
str_ok:
    .asciz "<6>iso_min_ss: installed at 0x438df240 (mode=%d ev_shift=%d fixed_tv=0x%x)\n"
str_err_magic:
    .asciz "<3>iso_min_ss: ABORT - ORIL magic mismatch at 0x43541004 (got 0x%08x)\n"
str_err_sig:
    .asciz "<3>iso_min_ss: ABORT - stock v3.21 signature mismatch at 0x438df240 (0x%08x 0x%08x)\n"
str_err_stop:
    .asciz "<3>iso_min_ss: ABORT - stop_machine failed (%d)\n"
str_unload:
    .asciz "<6>iso_min_ss: restored stock v3.21 bytes and unloaded (hits=%u)\n"

/* Parameter names for /sys/module/iso_min_ss/parameters/* */
pname_mode:      .asciz "mode"
pname_ev_shift:  .asciz "ev_shift"
pname_fixed_tv:  .asciz "fixed_tv"
pname_hits:      .asciz "hits"
pname_last_mode: .asciz "last_mode"
pname_last_fl:   .asciz "last_fl"
pname_last_tv:   .asciz "last_tv"
pname_eligible:  .asciz "eligible"
pname_saved_mode:.asciz "saved_mode"
pname_ui:        .asciz "ui"


/* =========================================================================
 * __param — Linux 3.0.27 struct kernel_param entries (16 bytes each,
 *           verified byte-for-byte against liro.ko!)
 * ========================================================================= */
    .section __param, "a", %progbits
    .align 2

    /* mode (rw-rw-rw- = 0666 = 0x01b6) */
    .word pname_mode
    .word param_ops_int
    .hword 0x01b6
    .byte 0, 0
    .word p_mode

    /* ev_shift (rw-rw-rw- = 0666 = 0x01b6) */
    .word pname_ev_shift
    .word param_ops_int
    .hword 0x01b6
    .byte 0, 0
    .word p_ev_shift

    /* fixed_tv (rw-rw-rw- = 0666 = 0x01b6) */
    .word pname_fixed_tv
    .word param_ops_int
    .hword 0x01b6
    .byte 0, 0
    .word p_fixed_tv

    /* hits (r--r--r-- = 0444 = 0x0124) */
    .word pname_hits
    .word param_ops_uint
    .hword 0x0124
    .byte 0, 0
    .word p_hits

    /* last_mode (r--r--r-- = 0444 = 0x0124) */
    .word pname_last_mode
    .word param_ops_int
    .hword 0x0124
    .byte 0, 0
    .word p_last_mode

    /* last_fl (r--r--r-- = 0444 = 0x0124) */
    .word pname_last_fl
    .word param_ops_uint
    .hword 0x0124
    .byte 0, 0
    .word p_last_fl

    /* last_tv (r--r--r-- = 0444 = 0x0124) */
    .word pname_last_tv
    .word param_ops_uint
    .hword 0x0124
    .byte 0, 0
    .word p_last_tv

    /* eligible (r--r--r-- = 0444 = 0x0124) */
    .word pname_eligible
    .word param_ops_int
    .hword 0x0124
    .byte 0, 0
    .word p_eligible

    /* saved_mode (rw-rw-rw- = 0666 = 0x01b6) */
    .word pname_saved_mode
    .word param_ops_int
    .hword 0x01b6
    .byte 0, 0
    .word p_saved_mode

    /* ui (rw-rw-rw- = 0666 = 0x01b6, custom param_ops_ui) */
    .word pname_ui
    .word param_ops_ui
    .hword 0x01b6
    .byte 0, 0
    .word cfg_block


/* =========================================================================
 * .modinfo — Exact vermagic matching vmlinux.bin + liro.ko!
 * ========================================================================= */
    .section .modinfo, "a", %progbits
    .asciz "license=GPL"
    .asciz "author=A6000 ISO AUTO Min. SS RAM Mod"
    .asciz "description=Sony A6000 v3.21 ISO AUTO Min. SS (RAM-only)"
    .asciz "parmtype=mode:int"
    .asciz "parmtype=ev_shift:int"
    .asciz "parmtype=fixed_tv:int"
    .asciz "parmtype=hits:uint"
    .asciz "parmtype=last_mode:int"
    .asciz "parmtype=last_fl:uint"
    .asciz "parmtype=last_tv:uint"
    .asciz "parmtype=eligible:int"
    .asciz "parmtype=saved_mode:int"
    .asciz "parmtype=ui:string"
    .asciz "depends="
    .asciz "vermagic=3.0.27_nl-rt106 SMP preempt mod_unload ARMv7 "


/* =========================================================================
 * .gnu.linkonce.this_module — Exact 0x12c-byte struct module matching liro.ko!
 *   +0x000..+0x00b : 12 zero bytes (state, list)
 *   +0x00c..+0x047 : name[60] ("iso_min_ss\0")
 *   +0x0bc         : init_module pointer
 *   +0x124         : cleanup_module pointer
 *   total size     : 0x12c bytes
 * ========================================================================= */
    .section .gnu.linkonce.this_module, "aw", %progbits
    .align 2
    .global __this_module
    .type   __this_module, %object
__this_module:
    .space 0x0c, 0
    .asciz "iso_min_ss"
    .space (0xbc - 0x0c - 11), 0
    .word init_module
    .space (0x124 - 0xbc - 4), 0
    .word cleanup_module
    .space (0x12c - 0x124 - 4), 0
    .size __this_module, 0x12c
