OUTPUT_FORMAT("elf32-sparc")
OUTPUT_ARCH(sparc)
ENTRY(exspark_main)
SECTIONS {
    .card 0 : {
        *(.text.exspark_main .text.process* .text.render* .text.labels* .text.menu_row* .text.rows)
        *(.rodata.titles.* .rodata.v.* .rodata.render.* .rodata.menu_row.* .card_data*)
        . = ALIGN(8);
    }
    ASSERT(SIZEOF(.card) <= 7168, "card image exceeds Tier 1 split")
    /* Every fixed section is part of the paired firmware, behind RC3.1
     * stock entry gates. No NOR caller may depend on the card base. */
    .catalog 0x94610 : {
        *(.text.library* .text.lba .text.status .text.match .text.next .text.start .text.checksum .text.row_sum)
        *(.text.frame_begin .text.request)
    }
    ASSERT(. <= 0x95ac8, "catalog overlaps Movie exit")
    .display 0xb9878 : { *(.text.paint .text.osd_render* .text.clear_tab_cache*) }
    ASSERT(. <= 0xb9e14, "display budget")
    .raw_io 0xc7660 : { *(.text.step .text.raw_scan .text.raw_toggle) }
    ASSERT(. <= 0xc87d4, "MOV parser budget")
    .script 0xc89e8 : {
        *(.text.script* .text.claim* .text.free_box* .text.arrange .text.signature)
        . = 0xbf0;
        *(.text.preview*)
        *(.level)
    }
    ASSERT(. <= 0xc98c0, "Movie table budget")
    .assets 0xc98c8 : { *(.rodata.*.str1.*)
        . = 0x360;
        *(.legacy)
        *(.rodata.layout_offsets .rodata.stops.* .rodata.modes.* .rodata.tall.* .rodata.names.* .rodata.order.* .rodata.shapes .rodata.controls.* .rodata.font .rodata.font_keys)
        . = 0x648;
        *(.rodata.selectors .rodata.iris.* .rodata.speeds)
        *(.rodata*)
        *(.value) *(.picker) }
    ASSERT(. <= 0xca16c, "Movie encoder budget")
    .native 0xca178 : { *(.text*) }
    ASSERT(. <= 0xcbd24, "Movie metadata writer budget")
    .data : { *(.data*) }
    .bss (NOLOAD) : { *(.bss*) *(COMMON) }
    ASSERT(SIZEOF(.data)==0 && SIZEOF(.bss)==0, "unexpected writable section")
    /DISCARD/ : { *(.comment) *(.note*) *(.eh_frame*) }
}
