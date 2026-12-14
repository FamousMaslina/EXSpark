OUTPUT_FORMAT("elf32-sparc")
OUTPUT_ARCH(sparc)
ENTRY(exspark_main)
SECTIONS {
    . = 0;
    .text : { *(.text*) }
    .rodata : { *(.rodata*) }
    .data : { *(.data*) }
    . = ALIGN(8);
    exs_image_end = .;
    .bss (NOLOAD) : { *(.bss*) *(COMMON) }
    . = ALIGN(8);
    /* Keep a tested allocator split. Recheck the 257 + Core + 4096
     * allocation control whenever this resident size changes. */
    ASSERT(. <= 15272, "Core exceeds Tier 1 budget")
    . = 15272;
    exs_memory_end = .;
    ASSERT(exs_image_end <= 21504, "core image too large")
    ASSERT(exs_memory_end <= 15272, "core memory too large")
    /DISCARD/ : { *(.comment) *(.note*) *(.eh_frame*) }
}
