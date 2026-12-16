#ifndef EXS_OSD_MEMORY_H
#define EXS_OSD_MEMORY_H
#include <stdint.h>
#include "../fw-v2.4/abi.h"
/* Up to four disjoint packed rectangles. The ISO list replaces the
 * parameter and RAW rows while it is open. */
#define ISO_ROWS 56u
void osd_scanline(uint16_t *,uint32_t,uint32_t,const char *,uint32_t,uint32_t);
void osd_add(unsigned first,unsigned y,unsigned words,const char *,unsigned style);
void osd_render(const struct exs_api *,unsigned);
extern unsigned layers;
#endif
