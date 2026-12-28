OUTPUT_FORMAT("elf32-sparc")
OUTPUT_ARCH(sparc)
ENTRY(c2_playback_open)
scanner_resume = 0xd2290;
stock_preview = 0x9bf88;
selection_end = 0x9e564;
drive_apply = 0xa4c4c;
pano_yes = 0xa8528;
pano_no = 0xa85bc;
stock_drive = 0xa4618;
capture_next = 0x9281c;
encoder_next = 0xb93a0;
dma_next = 0xbcb70;
launch_next = 0xbe540;
main_next = 0xbd808;
thumb_next = 0xbd698;
band_next = 0xbee88;
band_ack = 0xbf17c;
read_next = 0xc0c0c;
index_small = 0xc6b10;
index_small_close = 0xc6ad0;
index_full = 0xc6c5c;
index_full_close = 0xc6c20;
play_next = 0xc3cb0;
cache_next = 0xc1588;
index_next = 0xc6cfc;
other_next = 0xc085c;
small_next = 0xc4748;
publish_next = 0xbfd5c;
copy_next = 0xbfe58;
save_next = 0x9dd50;
store_c0aa8 = 0xc0aa8;
store_c0ac4 = 0xc0ac4;
store_c1a18 = 0xc1a18;
store_c1cf8 = 0xc1cf8;
store_c3468 = 0xc3468;
store_c3484 = 0xc3484;
store_c3ef0 = 0xc3ef0;
store_c3f0c = 0xc3f0c;
store_c4890 = 0xc4890;
store_c6e7c = 0xc6e7c;
stock_meter = 0x297f8;
focus_next = 0x5e3e4;
stock_isp = 0x582c0;
stock_wb = 0x57fa0;
stock_mode = 0xb18b0;
af_scan = 0x5f800;
af_fixed = 0x52ef4;
af_threshold = 0x5d1f0;
af_track = 0x5d340;
af_check_primary = 0x5d7f8;
af_check_combined = 0x5d980;
af_fallback = 0x5e190;
stock_selector = 0x49320;
stock_convert = 0x550ac;
stock_gain = 0x552e4;
private_next = 0x549d8;
stock_still = 0x92818;
stock_split = 0x4be44;
stock_iris = 0x5b95c;
iris_correction = 0x5ba1c;
report_time = 0x53464;
check_time = 0x533d8;
early_next = 0x93660;
SECTIONS {
    . = 0x86d94;
    .text : { *(EXCLUDE_FILE (*live.o *raw.o) .text*) *(.decode) }
    .banks : { *(.banks) }
    .rodata : { *(EXCLUDE_FILE (*live.o) .rodata*) }
    .after ALIGN(4) : { *(.after) }
    .data : { *(.data*) }
    .bss (NOLOAD) : { *(.bss*) *(COMMON) }
    c2_payload_end = .;
    ASSERT(SIZEOF(.data) == 0 && SIZEOF(.bss) == 0, "unexpected bridge writable data")
    ASSERT(c2_payload_end <= 0x88f20, "bridge exceeds audited DPOF formatter")
    . = 0x8ab3c;
    .writer 0x8ab3c : { *(EXCLUDE_FILE (*raw.o) .extra) *live.o(.text* .rodata*) *(.writer_const) }
    c2_writer_end = .;
    ASSERT(c2_writer_end <= 0x8b600, "bridge exceeds audited DPOF writer")
    .capture 0xc406c : { *raw.o(.extra) }
    ASSERT(. <= 0xc4508, "capture budget")
    .pool 0xc4b6c : { *(.request) }
    ASSERT(. <= 0xc4f4c, "pool budget")
    .shoot 0xc72a8 : { *raw.o(.text*) *(.resident) }
    ASSERT(. <= 0xc7654, "shoot budget")
    .stream 0xb9e1c : { *(.stream) }
    ASSERT(. <= 0xb9fc8, "stream budget")
    .compat 0xba1e0 : { *(.compat) }
    ASSERT(. <= 0xba438, "compat budget")
    .directory 0xba440 : { *(.directory) }
    ASSERT(. <= 0xba6f8, "directory budget")
    .activate 0xba700 : { *(.activate) }
    ASSERT(. <= 0xbabd8, "activate budget")
    .staging 0xbabe0 : { *(.staging) }
    ASSERT(. <= 0xbad5c, "staging budget")
    .legacy 0xbad64 : { *(.legacy) }
    ASSERT(. <= 0xbaf4c, "legacy budget")
    .dispatch4 0xbb21c : { *(.dispatch4) }
    ASSERT(. <= 0xbb770, "dispatch4 budget")
    /DISCARD/ : { *(.comment) *(.note*) *(.eh_frame*) }
}
