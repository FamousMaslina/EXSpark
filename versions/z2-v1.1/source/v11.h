#pragma once
#include "runtime.h"

/* Preserve the Core V1.5 state offsets. Keep capture I/O separate from
 * the preferences and profile sector even when a write is in flight. */
typedef struct {
    State base;
    u8 tail[512] __attribute__((aligned(32)));
    u8 exif, hide_iso, af_osd, left;
    unsigned last_line;
    u8 battery;
} V11;
#define OPTIONS(s) ((V11 *)(s))
#define EXIF(s) (((V11 *)(s))->exif)
unsigned crc(const u8 *,unsigned);
