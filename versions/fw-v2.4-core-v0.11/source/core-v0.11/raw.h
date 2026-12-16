#include "../fw-v2.4/abi.h"
void raw_bind(const struct exs_volume *);
void raw_toggle(unsigned flush);
void raw_stop(void);
void flush_tick(const struct exs_services *,const struct exs_services_ext *);
void raw_scan(const struct exs_services *);
extern char raw_badge[6];
uint32_t raw_step(void);
void raw_sync(void);
/* The foreground selector retires before the synchronous RAW job. */
/* GUI, exposure and RAW jobs run at disjoint foreground stages.
 * Keep two sectors for FAT12 boundary reads and a nibble CRC table. */
union transfer_store {
    struct { uint32_t words[256], table[16]; };
    uint16_t pixels[544];
};
extern union transfer_store transfer;
struct ui_state {
    unsigned confirm,visible,selection,dirty_row,render_wait,exposure,iso_disabled;
    const struct exs_services *services;
    const struct exs_services_ext *extension;
    struct exs_snapshot snapshot;
    unsigned cursor,experimental;
    struct {
        unsigned mode,field,edit,draft,click,previous,value[2];
    } shot;
    unsigned scan,flushing,armed;
    const char *raw_status;
    const struct exs_volume *volume;
    volatile struct raw_job *job;
    volatile uint8_t *binding;
};
extern struct ui_state ui;
static inline __attribute__((always_inline)) struct ui_state *state(void) {
    struct ui_state *p=&ui;
    __asm__ ("" : "+r"(p));
    return p;
}
#define UI (*state())
