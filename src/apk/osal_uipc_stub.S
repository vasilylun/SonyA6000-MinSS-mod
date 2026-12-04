/*
 * osal_uipc_stub.S — Link-time stub for Sony A6000 /android/system/lib/libosal_uipc.so.
 * Only used at host link time so libminss_ipc.so records DT_NEEDED: libosal_uipc.so
 * without requiring the gitignored firmware/ dump to be present.
 */
    .syntax unified
    .arch   armv7-a
    .arm
    .text
    .align  2
    .global osal_valloc_msg_wait
    .type   osal_valloc_msg_wait, %function
osal_valloc_msg_wait:
    bx      lr
    .global osal_snd_msg
    .type   osal_snd_msg, %function
osal_snd_msg:
    bx      lr
    .global osal_free_msg
    .type   osal_free_msg, %function
osal_free_msg:
    bx      lr
    .section .note.GNU-stack,"",%progbits
