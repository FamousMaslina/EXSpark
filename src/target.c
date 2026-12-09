#include "payload.h"
uint8_t c2_memory_byte(uint32_t address) {
    uint32_t value;
    /* Explicit address-zero load for a future NOR slice. No ASI/cache changes. */
    __asm__ volatile("ldub [%1], %0" : "=r"(value) : "r"(address) : "memory");
    return (uint8_t)value;
}
void c2_signal(uint32_t status) {
    typedef int32_t (*indicator_fn)(int16_t);
    typedef void (*delay_fn)(uint32_t);
    /* Red steady ON while running; OFF+two beeps on success, blink+five on error.
     * The MCU command bytes are checked; physical cadence remains unmeasured. */
    FN(0x29918, indicator_fn)(status == RUNNING ? 0x0a : status ? 0x0e : 0x02);
    if (status == RUNNING) return;
    for (unsigned i=0; i<(status ? 5u : 2u); i++) {
        FN(0x29918, indicator_fn)(4);
        FN(0x8e62c, delay_fn)(250);
    }
}
