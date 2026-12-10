#ifndef EXSPARK_BRIDGE_H
#define EXSPARK_BRIDGE_H
#include "abi.h"
#define WORD(a) (*(volatile uint32_t *)(uintptr_t)(a))
#define BYTE(a) (*(volatile uint8_t *)(uintptr_t)(a))
#define FN(a,t) ((t)(uintptr_t)(a))
/* Only this word is private to the disabled writer. The adjacent word belongs
 * to the preserved DPOF reader and must not be used. Tag a 32-byte-aligned heap
 * pointer with five low flag bits so persistent state needs only one word. */
#define FLAGS WORD(0x17ef8d0)
#define STATE (FLAGS & ~31u)
static inline void state_set(uint32_t p) { FLAGS=(FLAGS&31u)|p; }
enum { ARMED=1, PENDING=2, ATTEMPTED=4, READY=8, FAILED=16 };
#define HEADER_BYTES 80u
#define MAX_IMAGE 8192u
#define MAX_MEMORY 20480u
#define MAX_RELOCS 256u
#define MAX_FILE (HEADER_BYTES+MAX_IMAGE+MAX_RELOCS*8u)
struct volume {
    uint32_t base, total, fat, root, data, spc, spf, roots, clusters, copies, bits;
};
struct loader {
    struct volume v;
    uint32_t file_lba[32], file_bytes, sectors, loaded, memory_bytes;
    uint32_t image_bytes, entry, relocs, crc, read_budget;
    uint32_t raw_allocation, up_down; /* Reuses the existing reserved word. */
    uint8_t header[HEADER_BYTES];
    uint8_t sector[512];
    uint8_t file[];
};
uint32_t c2_metadata(uint32_t);
uint32_t c2_playback_open(uint32_t,uint32_t,uint32_t);
uint32_t c2_playback_close(uint32_t);
uint32_t c2_idle(uint32_t,uint32_t);
uint32_t c2_key(uint32_t,uint32_t);
void c2_load_tick(void);
uint32_t c2_core(uint32_t);
int c2_context(void);
int c2_locate(struct loader *);
uint32_t c2_crc(uint32_t,const uint8_t *,uint32_t);
static inline __attribute__((always_inline)) int c2_read(uint32_t lba, void *p) {
    return FN(0x20098,int (*)(int,uint32_t,void *,uint32_t))(1,lba,p,1)==1;
}
#endif
