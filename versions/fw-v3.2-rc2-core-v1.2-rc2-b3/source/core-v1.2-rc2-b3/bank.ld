OUTPUT_FORMAT("elf32-sparc")
OUTPUT_ARCH(sparc)
ENTRY(exspark_main)
SECTIONS {
  .text 0 : { *(.text*) . = ALIGN(8); }
  .rodata : { KEEP(*(.api)) *(.legacy) *(.rodata*) . = ALIGN(8); }
  .data : { *(.data*) . = ALIGN(8); }
  .bss (NOLOAD) : { *(.bss*) *(COMMON) . = ALIGN(8); }
  /DISCARD/ : { *(.comment) *(.note*) *(.eh_frame*) }
}
