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
struct exs_api {
    uint32_t version, bytes;
    volatile uint16_t *framebuffer;
    uint32_t stride, rows, slots;
};
struct exs_services {
    struct exs_api display;
    /* V1.4.2: 2 means queued/pending; retry the identical request on a later
     * idle. 1 means complete and 0 failed. No physical read runs in this call. */
    int (*read_sector)(int, uint32_t, void *, uint32_t);
    void (*restore_osd)(void);
};
/* Nonzero means this input was consumed. Non-input return values are ignored. */
typedef uint32_t (*exs_entry)(const struct exs_api *, uint32_t);
#endif
