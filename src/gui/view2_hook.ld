SECTIONS {
    .view2_arm   0x00000000 (NOLOAD) : { *(.view2_arm) }
    .view2_thumb 0x00000000 (NOLOAD) : { *(.view2_thumb) }
    .bss_scratch 0x004cafe0 (NOLOAD) : { *(.bss_scratch) }
    .hook_gfe    0x00182400          : { *(.hook_gfe) }
    .hook_hud    0x00273ae8          : { *(.hook_hud) }
    .hook_dtor   0x002c62ac          : { *(.hook_dtor) }
    .text        0x0043ba00          : { *(.text) }
    /DISCARD/ : { *(.ARM.attributes) *(.comment) }
}
