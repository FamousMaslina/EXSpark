OUTPUT_FORMAT("elf32-sparc")
OUTPUT_ARCH(sparc)
ENTRY(c2_playback_open)
stock_preview = 0x9bf88;
stock_meter = 0x297f8;
stock_still = 0x92818;
early_next = 0x93660;
SECTIONS {
    . = 0x86d94;
    .text : { *(EXCLUDE_FILE (*live.o) .text*) }
    .rodata : { *(EXCLUDE_FILE (*live.o) .rodata*) }
    .data : { *(.data*) }
    .bss (NOLOAD) : { *(.bss*) *(COMMON) }
    c2_payload_end = .;
    ASSERT(SIZEOF(.data) == 0 && SIZEOF(.bss) == 0, "unexpected bridge writable data")
    ASSERT(c2_payload_end <= 0x88f20, "bridge exceeds audited DPOF formatter")
    . = 0x8ab3c;
    .writer : { *(.extra) *live.o(.text* .rodata*) }
    c2_writer_end = .;
    ASSERT(c2_writer_end <= 0x8b600, "bridge exceeds audited DPOF writer")
    /DISCARD/ : { *(.comment) *(.note*) *(.eh_frame*) }
}
