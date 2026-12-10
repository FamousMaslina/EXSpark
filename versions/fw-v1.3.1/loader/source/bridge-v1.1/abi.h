#ifndef EXSPARK_ABI_H
#define EXSPARK_ABI_H
#include <stdint.h>
#define EXS_ABI 1u
enum { EXS_INIT=1, EXS_OPEN, EXS_UP, EXS_RELEASE, EXS_IDLE, EXS_LEAVE, EXS_PREPARE };
struct exs_api {
    uint32_t version, bytes;
    volatile uint16_t *framebuffer;
    uint32_t stride, rows, slots;
};
/* Return nonzero only when an UP or its matching release was consumed. */
typedef uint32_t (*exs_entry)(const struct exs_api *, uint32_t);
#endif
