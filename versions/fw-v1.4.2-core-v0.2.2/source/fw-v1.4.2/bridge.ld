OUTPUT_FORMAT("elf32-sparc")
OUTPUT_ARCH(sparc)
ENTRY(c2_playback_open)
SECTIONS {
    . = 0x86d94;
    .text : { *(.text*) }
    .rodata : { *(.rodata*) }
    .data : { *(.data*) }
    .bss (NOLOAD) : { *(.bss*) *(COMMON) }
    c2_payload_end = .;
    ASSERT(SIZEOF(.data) == 0 && SIZEOF(.bss) == 0, "unexpected bridge writable data")
    ASSERT(c2_payload_end <= 0x88f20, "bridge exceeds audited DPOF formatter")
    /DISCARD/ : { *(.comment) *(.note*) *(.eh_frame*) }
}
