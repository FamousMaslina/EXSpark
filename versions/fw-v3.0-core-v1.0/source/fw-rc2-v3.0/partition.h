#ifndef EXS_PARTITION_H
#define EXS_PARTITION_H
#include "abi.h"

/* Firmware RC2-V3.0. Ownership is a constant of the application image.
 * No acquisition, handoff, timeout or interrupt can return this range. */
enum {
    PHOTO_START=0x0130c800u, PHOTO_END=0x016b2000u,
    POOL_BASE=0x016b7000u, POOL_SIZE=524288u, POOL_END=POOL_BASE+POOL_SIZE,
    POOL_CAP=0x1000, POOL_VERSION=0x52430201, POOL_SLOTS=24
};
_Static_assert(POOL_END==0x01737000 && PHOTO_END+20480==POOL_BASE &&
               POOL_END+4096==0x01738000,"SDRAM layout");
/* Single foreground client. ALLOC takes bytes, FREE and SIZE take exact
 * allocation bases. Free only releases to EXSpark. Zero signals failure. */
enum { POOL_ALLOC=1, POOL_FREE, POOL_SIZEOF, POOL_LARGEST, POOL_FAULT };
struct block { uint32_t span, check; };
struct pool {
    uint32_t version, fault, busy, frame;
    struct block slots[POOL_SLOTS];
    /* Counts persist across foreground gaps. Separate producers avoid
     * losing a capture to a nested file open or vice versa. */
    uint32_t photos, images;
};
typedef uint32_t (*service_fn)(uint32_t op,uint32_t arg,uint32_t version);
struct partition_api {
    struct exs_services_ext base;
    uint32_t version;
    service_fn request;
};
uint32_t pool_service(uint32_t,uint32_t,uint32_t);
#endif
