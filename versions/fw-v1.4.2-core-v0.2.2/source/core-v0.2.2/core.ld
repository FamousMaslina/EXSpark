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
    exs_memory_end = .;
    ASSERT(exs_image_end <= 8192, "core image too large")
    ASSERT(exs_memory_end <= 20480, "core memory too large")
    /DISCARD/ : { *(.comment) *(.note*) *(.eh_frame*) }
}
