#include "../fw-v2.3-build3/abi.h"
void raw_bind(const struct exs_volume *);
void raw_toggle(unsigned flush);
extern uint32_t flushing,scan;
void raw_stop(void);
void flush_tick(const struct exs_services *,const struct exs_services_ext *);
void raw_scan(const struct exs_services *);
extern char raw_badge[6];
uint32_t raw_step(void);
extern const char *raw_status;
extern uint32_t armed;
void raw_sync(void);
/* The foreground selector retires before the synchronous RAW job. */
/* GUI, exposure and RAW jobs run at disjoint foreground stages.
 * Keep two sectors for FAT12 boundary reads and the full CRC table. */
union transfer_store {
    struct { uint32_t words[256], table[256]; };
    uint16_t pixels[1024];
};
extern union transfer_store transfer;
extern volatile uint8_t *binding;
