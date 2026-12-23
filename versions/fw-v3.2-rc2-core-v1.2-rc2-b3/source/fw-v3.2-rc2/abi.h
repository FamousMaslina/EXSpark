#ifndef EXSPARK_ABI_H
#define EXSPARK_ABI_H
#include <stdint.h>
#define EXS_ABI 1u
enum { EXS_INIT=1, EXS_OPEN, EXS_UP, EXS_RELEASE, EXS_IDLE, EXS_LEAVE, EXS_PREPARE };
/* Optional events extend ABI 1 without changing its 24-byte display contract.
 * EXS_BIND alone supplies exs_services; old cores reject its larger byte count.
 * All other events retain the original exs_api exactly. */
enum { EXS_BIND=8, EXS_MENU, EXS_DOWN, EXS_LEFT, EXS_RIGHT, EXS_DISPLAY,
       EXS_DOWN_END };
enum { EXS_BIND_EXT=15, EXS_METER, EXS_METER_END, EXS_BACKGROUND };
/* Optional cooperative startup barrier: 2 means more safe playback idles
 * needed, 1 means ready, 0 means unsupported (legacy core). No new binding. */
enum { EXS_STARTUP=19, EXS_LIVE_FRAME=20, EXS_LIVE_READY=21, EXS_IMAGE_CHANGE=22, EXS_SCAN=23, EXS_RAW=24,
       EXS_ISO_UP=25, EXS_ISO_DOWN, EXS_ISO_OK, EXS_ISO_CANCEL, EXS_ISO_PAUSE, EXS_SHOT_RIGHT, EXS_SHOT_LEFT };
#define EXS_SERVICES_REVISION 1u
enum { EXS_CAP_STATE=1, EXS_CAP_CONFIG_WRITE=2, EXS_CAP_VOLUME=4, EXS_CAP_SCRATCH=8, EXS_CAP_RAW=512 };
enum { EXS_STATE_PHOTO=1, EXS_STATE_PLAYBACK=2, EXS_STATE_METERED=4,
       EXS_STATE_HALF=8, EXS_STATE_FULL=16, EXS_STATE_SHOOTING_CONTEXT=32 };
/* SHOOTING_CONTEXT identifies the stock photo/Quick View context even while
 * busy. PHOTO/PLAYBACK retain their stricter safe-paint meanings. */
/* A paired row contains one palette index per logical column. */
typedef void (*exs_row)(unsigned,unsigned,unsigned,const uint8_t *,uint8_t *,unsigned);
#define EXS_CAP_ROWS 1024u
#define STOCK_MODES 360u
struct exs_api {
    uint32_t version, bytes;
    union {volatile uint16_t *framebuffer; exs_row row;};
    uint32_t stride, rows, slots;
};
struct exs_services {
    struct exs_api display;
    /* V1.4.2: 2 means queued/pending; retry the identical request on a later
     * idle. 1 means complete and 0 failed. No physical read runs in this call. */
    int (*read_sector)(int, uint32_t, void *, uint32_t);
    void (*restore_osd)(void);
};
/* Optional versioned extension; the original descriptor and ABI stay intact.
 * Tick units are foreground callbacks, not calibrated milliseconds. */
struct exs_snapshot {
    uint32_t bytes, flags, mode, ticks;
    uint32_t shutter_numerator, shutter_denominator, aperture_x10, iso;
    uint32_t framebuffer, origin_x_slots, origin_y;
};
struct exs_services_ext {
    struct exs_api display;
    uint32_t revision, capabilities;
    int (*snapshot)(struct exs_snapshot *,uint32_t);
    int (*write_sector)(int,uint32_t,const void *,uint32_t);
    const struct exs_volume *(*volume)(void);
};
/* RC2 only. The dedicated job starts at volume + 364. The foreground
 * bridge calls the Core again after each synchronous transfer. */
struct raw_job {uint32_t lba, buffer, count, result;};
#define RAW_ARM 345u
#define RAW_BUSY 346u
#define ISO_REQUEST 347u
#define SHOT_MODE 348u
#define SHOT_IRIS 349u
/* 350 is the firmware latch, 352 the time in us, 356 AE, 360 reserved (blocked modes). */
#define SHOT_US 352u
#define SHOT_AE 356u
/* Optional AF v1 mailbox in the cleared shooting header. No descriptor change.
 * The loader owns the upper 24 bits. The Core can set the low byte. */
#define AF_SERVICE 384u
#define AF_V1 0x41463100u
enum { AF_STOCK, AF_COMBINED, AF_PRIMARY };
#define EXS_STAGE_OFFSET 424u
struct exs_volume {uint32_t base,total,fat,root,data,spc,spf,roots,clusters,copies,bits;};
/* Nonzero means this input was consumed. Non-input return values are ignored. */
typedef uint32_t (*exs_entry)(const struct exs_api *, uint32_t);
#endif
