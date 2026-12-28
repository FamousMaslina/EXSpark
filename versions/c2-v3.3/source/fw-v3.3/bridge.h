#ifndef EXSPARK_BRIDGE_H
#define EXSPARK_BRIDGE_H
#include "partition.h"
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
/* Only the nine-bank RC3 client can use the unused directory tail.
 * Bytes 0..191 remain immutable. No extension of the active heap. */
#define FILM_V1 0x464c4d31u
struct film_request {unsigned control,gains;};
#define FILM_REQUEST(s) ((volatile struct film_request *)((s)->file+HEADER_BYTES+DIR_OFFSET+192))
#define WB_V2 0x57423200u
_Static_assert(sizeof(unsigned)==4,"word size");
#define HEADER_BYTES 80u
#define MAX_FILE (512u+BANK_COUNT*ACTIVE_BYTES)
#define LEGACY_MAX 13680u
#define ACTIVE_BYTES 8704u
#define V4_WORK (13600u-ACTIVE_BYTES)
#define RAW_STAGE 1204u
#define DIR_OFFSET 3216u
#define DIR_BYTES 432u
#define BANK_COUNT 24u
struct bank {uint16_t size,fixups,entry,bss;uint32_t crc,offset;};
struct directory {
    uint32_t machine,api,version,flags;
    uint8_t helpers[32];
    struct bank banks[BANK_COUNT];
};
_Static_assert(sizeof(struct directory)==DIR_BYTES,"bank ABI");
#define TEXT_AT(s) ((s)->file+HEADER_BYTES+V4_WORK)
#define DIR(s) ((struct directory *)((s)->file+HEADER_BYTES+DIR_OFFSET))
#define SEG(name) __attribute__((noinline,section("." #name)))
#define CORE_LIMIT 7168u
#define WORK_OFFSET 1016u
#define WORK_BYTES (13600u-CORE_LIMIT)
_Static_assert(WORK_OFFSET+WORK_BYTES+CORE_LIMIT+31==14647,"RC3.1 allocator split");
enum { IMAGE_CHANGED=64u };
struct shooting {
    uint8_t paired,arm,busy,iso,mode,iris,latch,high_iso;
    uint32_t usec,ae;
    uint8_t disabled_modes,reserved[3];
    struct raw_job raw;
    uint32_t slot;
    uint32_t af;
    uint32_t mf;
    uint32_t wb_tag, gains, cycles, focus, transition;
    uint32_t paper, frames, spare;
};
struct volume {
    uint32_t base, total, fat, root, data, spc, spf, roots, clusters, copies, bits;
};
struct sector_job {uint32_t lba, buffer, status, return_pc;};
struct loader {
    struct volume v;
    union {uint32_t file_lba[64];struct {uint32_t cluster,remaining,within,running,start,index_crc,producer;} cursor;struct sector_job job;
            struct {uint32_t reserved[4]; volatile struct pool pool;};};
    uint32_t file_bytes, sectors, loaded, memory_bytes;
    uint32_t image_bytes, entry, relocs, crc, read_budget;
    uint32_t raw_allocation, up_down; /* Reuses the existing reserved word. */
    union {uint8_t header[HEADER_BYTES];struct shooting shoot;};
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
_Static_assert(offsetof(struct loader,crc)==328 && offsetof(struct loader,file_lba)==44, "loader offsets");
_Static_assert(offsetof(struct loader,pool)==60 && sizeof(struct pool)<=240, "retired map");
_Static_assert(offsetof(struct loader,pool.photos)==268,"gate_publish counter");
_Static_assert(offsetof(struct loader,shoot)==344 && sizeof(struct shooting)<=HEADER_BYTES,"shooting");
_Static_assert(offsetof(struct loader,shoot.arm)==RAW_ARM && offsetof(struct loader,shoot.busy)==RAW_BUSY,"RAW flags");
_Static_assert(offsetof(struct loader,shoot.iso)==ISO_REQUEST && offsetof(struct loader,shoot.mode)==SHOT_MODE &&
               offsetof(struct loader,shoot.iris)==SHOT_IRIS && offsetof(struct loader,shoot.latch)==350 && offsetof(struct loader,shoot.high_iso)==351,"still");
_Static_assert(offsetof(struct loader,shoot.usec)==SHOT_US && offsetof(struct loader,shoot.ae)==SHOT_AE,"meter");
_Static_assert(offsetof(struct loader,shoot.raw)==364 && offsetof(struct loader,shoot.slot)==380,"RAW job");
_Static_assert(offsetof(struct loader,shoot.af)==AF_SERVICE,"AF mailbox");
_Static_assert(offsetof(struct loader,shoot.mf)==388,"MF mailbox");
_Static_assert(offsetof(struct loader,shoot.wb_tag)==392 && offsetof(struct loader,shoot.focus)==404 &&
               offsetof(struct loader,shoot.paper)==412 && sizeof(struct shooting)==80,"RC2 mailbox");
uint32_t c2_playback_open(uint32_t,uint32_t,uint32_t);
uint32_t c2_playback_close(uint32_t);
uint32_t c2_idle(uint32_t,uint32_t);
uint32_t c2_key(uint32_t,uint32_t);
uint32_t c2_button(uint32_t);
uint32_t c2_meter_wait(uint32_t,uint32_t,uint32_t);
void c2_load_tick(void);
uint32_t c2_core(uint32_t);
int c2_bound(const struct loader *);
int c2_live(void);
int c2_photo_io(void);
int c2_context(void);
_Static_assert(offsetof(struct loader,sector)==EXS_STAGE_OFFSET,"staging sector moved");
int next_sector(struct loader *);
int c2_locate(struct loader *,int);
uint32_t c2_crc(uint32_t,const uint8_t *,uint32_t);
static inline __attribute__((always_inline)) int c2_read(uint32_t lba, void *p) {
    return FN(0x20098,int (*)(int,uint32_t,void *,uint32_t))(1,lba,p,1)==1;
}
#endif
