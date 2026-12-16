#ifndef EXSPARK_BRIDGE_H
#define EXSPARK_BRIDGE_H
#include "abi.h"
#include <stddef.h>
/* Let SPARClite load/store address the globals via its 13-bit signed
 * displacement. Keep register bases common across nearby accesses. */
static inline __attribute__((always_inline,const)) uintptr_t page(uintptr_t a) {
    __asm__ ("" : "+r"(a));
    return a;
}
#define ADDR(a) (__builtin_constant_p(a)?(page(((a)+4096u)&~8191u)+(((a)+4096u)&8191u)-4096u):(a))
#define WORD(a) (*(volatile uint32_t *)(uintptr_t)ADDR(a))
#define BYTE(a) (*(volatile uint8_t *)(uintptr_t)ADDR(a))
#define HALF(a) (*(volatile uint16_t *)(uintptr_t)ADDR(a))
#define FN(a,t) ((t)(uintptr_t)(a))
/* Only this word is private to the disabled writer. The adjacent word belongs
 * to the preserved DPOF reader and must not be used. Tag a 32-byte-aligned heap
 * pointer with five low flag bits so persistent state needs only one word. */
#define FLAGS WORD(0x17ef8d0)
#define STATE (FLAGS & ~31u)
static inline void state_set(uint32_t p) { FLAGS=(FLAGS&31u)|p; }
enum { ARMED=1, PENDING=2, ATTEMPTED=4, READY=8, FAILED=16 };
#define HEADER_BYTES 80u
#define MAX_IMAGE 21504u
#define MAX_MEMORY 25288u
#define MAX_RELOCS 1024u
#define MAX_FILE (HEADER_BYTES+MAX_MEMORY)
struct volume {
    uint32_t base, total, fat, root, data, spc, spf, roots, clusters, copies, bits;
};
struct sector_job {uint32_t lba, buffer, status, return_pc;};
struct loader {
    struct volume v;
    union {uint32_t file_lba[64];struct sector_job job;};
    uint32_t file_bytes, sectors, loaded, memory_bytes;
    uint32_t image_bytes, entry, relocs, crc, read_budget;
    uint32_t raw_allocation, up_down; /* Reuses the existing reserved word. */
    uint8_t header[HEADER_BYTES];
    uint8_t sector[512];
    uint8_t file[];
};
/* After READY the core-sector map is no longer used for loading. Reuse its
 * first four words as a foreground sector request, keeping the 936-byte state
 * and core base stable after loading. Assembly offsets are checked by the build. */
static inline struct sector_job *sector_job(struct loader *s) {
    return &s->job;
}
_Static_assert(sizeof(struct loader)==936,"Loader layout changed");
_Static_assert(offsetof(struct loader,job)==44,"Sector assembly offsets changed");
_Static_assert(offsetof(struct sector_job,status)==8 && offsetof(struct sector_job,return_pc)==12,
               "Sector continuation fields changed");
uint32_t c2_metadata(uint32_t);
uint32_t c2_playback_open(uint32_t,uint32_t,uint32_t);
uint32_t c2_playback_close(uint32_t);
uint32_t c2_idle(uint32_t,uint32_t);
uint32_t c2_key(uint32_t,uint32_t);
uint32_t c2_button(uint32_t);
uint32_t c2_meter_wait(uint32_t,uint32_t,uint32_t);
void c2_load_tick(void);
uint32_t c2_core(uint32_t);
int c2_live(void);
int c2_photo_io(void);
int c2_context(void);
_Static_assert(offsetof(struct loader,sector)==EXS_STAGE_OFFSET,"staging sector moved");
int c2_locate(struct loader *,int);
uint32_t c2_crc(uint32_t,const uint8_t *,uint32_t);
static inline __attribute__((always_inline)) int c2_read(uint32_t lba, void *p) {
    return FN(0x20098,int (*)(int,uint32_t,void *,uint32_t))(1,lba,p,1)==1;
}
#endif
