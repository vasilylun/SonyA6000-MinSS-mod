/*
 * libminss_ipc.S — Minimal Android 2.3.7 (armeabi) JNI shared library for
 * Sony ILCE-6000 (A6000) v3.21 root command execution via bootin.elf UIPC.
 *
 * Exports:
 *   jint Java_com_a6000_minss_NativeShell_exec(JNIEnv *env, jclass cls, jstring cmd)
 *
 * Protocol (verified against bootin.elf @ 0x9ba8 and OpenMemories-Tweak libtweak.so @ 0x3da0):
 *   - Queue ID : 0x0094020a (bootin.elf message queue)
 *   - Cmd ID   : 0x00940005 (executes msg+4 via native Linux root system())
 *   - Max len  : 255 bytes (bootin.elf copies up to 256 bytes onto its stack)
 *   - Always pass background commands ending with "&" so bootin.elf never blocks!
 *
 * Return codes:
 *    0 : message queued to bootin.elf successfully
 *   -1 : NULL env or cmd
 *   -2 : GetStringUTFChars failed
 *   -3 : empty command or command length > 255
 *   -4 : osal_valloc_msg_wait returned NULL msg pointer
 *   other non-zero : OSAL error code from osal_valloc_msg_wait / osal_snd_msg
 */

    .syntax unified
    .arch   armv7-a
    .arm

    .equ BOOTIN_QID,            0x0094020a
    .equ BOOTIN_CMD_SHELL,      0x00940005
    .equ MAX_CMD_LEN,           255
    .equ JNI_GET_UTF_CHARS,     (169 * 4)   /* 0x2a4: JNINativeInterface->GetStringUTFChars */
    .equ JNI_REL_UTF_CHARS,     (170 * 4)   /* 0x2a8: JNINativeInterface->ReleaseStringUTFChars */

    .extern osal_valloc_msg_wait
    .extern osal_snd_msg
    .extern osal_free_msg

    .text
    .align  2
    .global Java_com_a6000_minss_NativeShell_exec
    .type   Java_com_a6000_minss_NativeShell_exec, %function
Java_com_a6000_minss_NativeShell_exec:
    push    {r4, r5, r6, r7, r8, lr}        /* 24 bytes: 8-byte aligned */
    sub     sp, sp, #8                      /* [sp, #0] = void *msg_ptr; 32 bytes total */

    cmp     r0, #0
    cmpne   r2, #0
    mvneq   r0, #0                          /* return -1 if env==NULL or cmd==NULL */
    beq     .L_ret

    mov     r4, r0                          /* r4 = JNIEnv *env */
    mov     r8, r2                          /* r8 = jstring cmd */

    /* utf = (*env)->GetStringUTFChars(env, cmd, NULL) */
    mov     r1, r8
    mov     r2, #0
    ldr     r3, [r4, #0]
    ldr     r3, [r3, #JNI_GET_UTF_CHARS]
    blx     r3
    movs    r5, r0                          /* r5 = const char *utf */
    mvneq   r0, #1                          /* return -2 on OOM */
    beq     .L_ret

    /* Inline strlen(r5) -> r6 */
    mov     r6, #0
.L_strlen:
    ldrb    r3, [r5, r6]
    cmp     r3, #0
    addne   r6, r6, #1
    bne     .L_strlen

    /* Require 1 <= len <= 255 */
    cmp     r6, #0
    beq     .L_bad_len
    cmp     r6, #MAX_CMD_LEN
    bls     .L_len_ok
.L_bad_len:
    mvn     r7, #2                          /* rc = -3 */
    b       .L_release_utf

.L_len_ok:
    /* Zero msg slot, then osal_valloc_msg_wait(BOOTIN_QID, &msg, len + 5, 1) */
    mov     r3, #0
    str     r3, [sp, #0]
    ldr     r0, .L_bootin_qid
    mov     r1, sp
    add     r2, r6, #5                      /* 4-byte cmd header + len + NUL */
    mov     r3, #1
    bl      osal_valloc_msg_wait(PLT)
    movs    r7, r0                          /* r7 = rc */
    bne     .L_release_utf

    ldr     r3, [sp, #0]                    /* r3 = void *msg */
    cmp     r3, #0
    mvneq   r7, #3                          /* rc = -4 if NULL msg */
    beq     .L_release_utf

    /* Write cmd ID at msg[0..3] and copy utf[0..len] (including NUL) to msg[4..] */
    ldr     r0, .L_bootin_cmd
    str     r0, [r3, #0]
    add     r1, r3, #4                      /* dst = msg + 4 */
    mov     r2, #0
.L_copy:
    ldrb    r0, [r5, r2]
    strb    r0, [r1, r2]
    add     r2, r2, #1
    cmp     r2, r6
    bls     .L_copy                         /* copies indices 0..len inclusive */

    /* Send async message to bootin.elf */
    ldr     r0, .L_bootin_qid
    mov     r1, r3                          /* msg */
    mov     r6, r3                          /* preserve msg for free-on-error */
    bl      osal_snd_msg(PLT)
    movs    r7, r0
    beq     .L_release_utf

    /* Free allocated UIPC buffer if osal_snd_msg failed */
    ldr     r0, .L_bootin_qid
    mov     r1, r6
    bl      osal_free_msg(PLT)

.L_release_utf:
    /* (*env)->ReleaseStringUTFChars(env, cmd, utf) */
    mov     r0, r4
    mov     r1, r8
    mov     r2, r5
    ldr     r3, [r4, #0]
    ldr     r3, [r3, #JNI_REL_UTF_CHARS]
    blx     r3
    mov     r0, r7

.L_ret:
    add     sp, sp, #8
    pop     {r4, r5, r6, r7, r8, pc}

    .align  2
.L_bootin_qid:
    .word   BOOTIN_QID
.L_bootin_cmd:
    .word   BOOTIN_CMD_SHELL
    .size   Java_com_a6000_minss_NativeShell_exec, .-Java_com_a6000_minss_NativeShell_exec

    .section .note.GNU-stack,"",%progbits
