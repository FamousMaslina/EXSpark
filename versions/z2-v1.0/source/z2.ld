ENTRY(keys)
SECTIONS {
  . = 0x1f3248;
  .exs : { *(.text*) *(.rodata*) . = ALIGN(4); }
  .mutable : { *(.data*) *(.bss*) *(COMMON) }
  ASSERT(SIZEOF(.mutable) == 0, "Use only allocated state")
  ASSERT(. <= 0x1f7fa0, "Container size exceeds card limit")
  /DISCARD/ : { *(.ARM.exidx*) *(.ARM.extab*) *(.comment*) }
}
stock_clock = 0xcb530;
stock_key = 0x1530bc;
stock_set_key = 0x15333c;
pool_get = 0x147ec;
read_sector = 0x37730;
write_sector = 0x3781c;
osd_lock = 0x2591c;
osd_clear = 0x173b34;
osd_text = 0x17706c;
osd_rect = 0x177974;
stock_redraw = 0x140d30;
stock_iso = 0x9656c;
stock_tag = 0x965c8;
stock_limit = 0x939f8;
stock_limit2 = 0x939d0;
stock_meter = 0x963e4;
stock_frame = 0x931c4;
at_aperture = 0x45ca4;
aperture = 0x94560;

stock_write = 0xe7b50;
