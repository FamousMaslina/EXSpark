#include "../fw-v2.2-build1/abi.h"
void raw_bind(const struct exs_volume *);
void raw_toggle(void);
uint32_t raw_step(void);
extern const char *raw_status;
extern uint32_t armed;
void raw_sync(void);
