#ifndef C2_SLICE_PAYLOAD_H
#define C2_SLICE_PAYLOAD_H
#include <stdint.h>
#ifndef SOURCE_BASE
#define SOURCE_BASE 0x01780000u
#endif
#ifndef SOURCE_BYTES
#define SOURCE_BYTES 0x00080000u
#endif
#ifndef OUTPUT_NAME
#define OUTPUT_NAME "SDRAM   BIN"
#endif
#define C2_FLAGS (*(volatile uint32_t *)(uintptr_t)0x017ef8d0u)
#define C2_WORD(a) (*(volatile uint32_t *)(uintptr_t)(a))
#define C2_BYTE(a) (*(volatile uint8_t *)(uintptr_t)(a))
#define FN(a,t) ((t)(uintptr_t)(a))
enum { ARMED=1, PENDING=2, ATTEMPTED=4 };
enum { OK=0, RUNNING=1, BAD_VOLUME=2, NO_FILE=3, BAD_CHAIN=4,
       READ_ERROR=5, WRITE_ERROR=6, VERIFY_ERROR=7, BAD_CONTEXT=8 };
struct work {
    uint8_t sector[512];
    uint8_t captured[512];
    uint8_t session[32];
    struct file_state {
        uint32_t lba, allocated_sectors, verified, crc_source, crc_card;
    } file[2];
    uint32_t log_lba, log_allocated_sectors, failing_lba, phase;
};
static inline __attribute__((always_inline)) int c2_read(uint32_t lba, void *buffer) {
    return FN(0x20098, int (*)(int,uint32_t,void *,uint32_t))(1,lba,buffer,1);
}
static inline __attribute__((always_inline)) int c2_write(uint32_t lba, const void *buffer) {
    return FN(0x20174, int (*)(int,uint32_t,const void *,uint32_t))(1,lba,buffer,1);
}
uint8_t c2_memory_byte(uint32_t address);
void c2_signal(uint32_t status);
int c2_dump(void);
uint32_t c2_playback_open(uint32_t kind, uint32_t index, uint32_t option);
uint32_t c2_playback_close(uint32_t kind);
uint32_t c2_metadata(uint32_t option);
#endif
