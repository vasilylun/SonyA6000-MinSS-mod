/*
 * view2_link.S — Typed ARM/Thumb symbol map for Sony A6000 v3.21
 * /usr/lib/viewUnified2.so (NOLOAD) + 3 atomic 4-byte hook branches:
 *   - 0x273ae8 : ACT_IconShutterSpeed::update (bl hook_shutter_label)
 *   - 0x2c62ac : ACT_IconShutterSpeed::~ACT_IconShutterSpeed (bl hook_shutter_dtor)
 *   - 0x182400 : getFuncEvent (b.w hook_get_func_event)
 *
 * Every ARM32 PLT entry address was verified directly against viewUnified2.so
 * .plt disassembly (accounting for 4-byte Thumb-to-ARM veneers where present).
 */
    .syntax unified
    .arch   armv7-a

    /* ARM32 PLT entries inside viewUnified2.so (verified via objdump) */
    .section .view2_arm, "ax", %nobits
    .arm

    .org    0x0e69e0
    .global sym_setDirType_plt
    .type   sym_setDirType_plt, %function
sym_setDirType_plt:

    .org    0x0e6aec
    .global sym_startBlink_plt
    .type   sym_startBlink_plt, %function
sym_startBlink_plt:

    .org    0x0e6d6c
    .global sym_deleteOwnList_plt
    .type   sym_deleteOwnList_plt, %function
sym_deleteOwnList_plt:

    .org    0x0e6f90
    .global sym_setFontStyle_plt
    .type   sym_setFontStyle_plt, %function
sym_setFontStyle_plt:

    .org    0x0e6fbc
    .global sym_op_new_plt
    .type   sym_op_new_plt, %function
sym_op_new_plt:

    .org    0x0e7664
    .global sym_setTextDirect_plt
    .type   sym_setTextDirect_plt, %function
sym_setTextDirect_plt:

    .org    0x0e77b8
    .global sym_setFontSize_plt
    .type   sym_setFontSize_plt, %function
sym_setFontSize_plt:

    .org    0x0e7de4
    .global sym_setTruncation_plt
    .type   sym_setTruncation_plt, %function
sym_setTruncation_plt:

    .org    0x0e8518
    .global sym_gen_label_ctor_plt
    .type   sym_gen_label_ctor_plt, %function
sym_gen_label_ctor_plt:

    .org    0x0e86f0
    .global sym_setHAlign_plt
    .type   sym_setHAlign_plt, %function
sym_setHAlign_plt:

    .org    0x0e8a04
    .global sym_setFont_plt
    .type   sym_setFont_plt, %function
sym_setFont_plt:

    .org    0x0e8d3c
    .global sym_bkup_read_plt
    .type   sym_bkup_read_plt, %function
sym_bkup_read_plt:

    .org    0x0e8ecc
    .global sym_setLineGap_plt
    .type   sym_setLineGap_plt, %function
sym_setLineGap_plt:

    .org    0x0e8f1c
    .global sym_setParent_plt
    .type   sym_setParent_plt, %function
sym_setParent_plt:

    .org    0x0e9668
    .global sym_setLocalPos_plt
    .type   sym_setLocalPos_plt, %function
sym_setLocalPos_plt:

    .org    0x0e96c0
    .global sym_op_del_plt
    .type   sym_op_del_plt, %function
sym_op_del_plt:

    .org    0x0e9a14
    .global sym_setVAlign_plt
    .type   sym_setVAlign_plt, %function
sym_setVAlign_plt:

    .org    0x0e9c5c
    .global sym_setLineBreakType_plt
    .type   sym_setLineBreakType_plt, %function
sym_setLineBreakType_plt:

    .org    0x0ea418
    .global sym_gen_setSize_plt
    .type   sym_gen_setSize_plt, %function
sym_gen_setSize_plt:

    .org    0x0ea46c
    .global sym_setScroll_plt
    .type   sym_setScroll_plt, %function
sym_setScroll_plt:

    .org    0x0ea7c4
    .global sym_setAutoLine_plt
    .type   sym_setAutoLine_plt, %function
sym_setAutoLine_plt:

    .org    0x0eb18c
    .global sym_gen_label_dtor_plt
    .type   sym_gen_label_dtor_plt, %function
sym_gen_label_dtor_plt:

    .org    0x0eb1dc
    .global sym_stopBlink_plt
    .type   sym_stopBlink_plt, %function
sym_stopBlink_plt:

    /* Thumb-2 internal functions inside viewUnified2.so (verified via objdump) */
    .section .view2_thumb, "ax", %nobits
    .thumb
    .org    0x182404
    .global sym_getFuncEvent_cont
    .thumb_func
sym_getFuncEvent_cont:

    .org    0x273820
    .global sym_shutter_update
    .thumb_func
sym_shutter_update:

    .org    0x2ed714
    .global sym_setVariantInfo
    .thumb_func
sym_setVariantInfo:

    /* 28-byte RW state block in viewUnified2.so .bss page tail (0x4cafe0..0x4caffb) */
    .section .bss_scratch, "aw", %nobits
    .global sym_g_state
    .type   sym_g_state, %object
sym_g_state:
    .space  28

    /* Hook 1 (0x273ae8): ACT_IconShutterSpeed::update bl setVariantInfo -> hook_shutter_label */
    .section .hook_hud, "ax", %progbits
    .thumb
    .global hook_hud_insn
    .thumb_func
hook_hud_insn:
    bl      hook_shutter_label

    /* Hook 2 (0x2c62ac): ~ACT_IconShutterSpeed blx deleteOwnListEv -> hook_shutter_dtor */
    .section .hook_dtor, "ax", %progbits
    .thumb
    .global hook_dtor_insn
    .thumb_func
hook_dtor_insn:
    bl      hook_shutter_dtor

    /* Hook 3 (0x182400): getFuncEvent entry push {r3-r9, lr} -> b.w hook_get_func_event */
    .section .hook_gfe, "ax", %progbits
    .thumb
    .global hook_gfe_insn
    .thumb_func
hook_gfe_insn:
    b.w     hook_get_func_event
