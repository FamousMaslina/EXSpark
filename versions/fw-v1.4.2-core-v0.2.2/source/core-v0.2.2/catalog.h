#ifndef EXS_CATALOG_H
#define EXS_CATALOG_H
#include <stdint.h>
#define CATALOG_MAX 32u
struct item { char name[13]; uint8_t enabled; };
struct listing { struct item items[CATALOG_MAX]; uint32_t count, error, more; };
extern struct listing lists[2];
extern uint32_t catalog_revision;
void catalog_init(int (*)(int,uint32_t,void *,uint32_t));
void catalog_tick(void);
int catalog_busy(void);
#endif
