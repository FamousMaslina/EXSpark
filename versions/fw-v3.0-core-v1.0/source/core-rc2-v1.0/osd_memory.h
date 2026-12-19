#ifndef EXS_OSD_MEMORY_H
#define EXS_OSD_MEMORY_H
#include <stdint.h>
#include "../fw-rc2-v3.0/abi.h"
/* Up to five disjoint packed rectangles. The ISO list replaces the
 * parameter and RAW rows while it is open. */
#define ISO_ROWS 56u
void osd_scanline(uint8_t *,uint32_t,uint32_t,const char *,uint32_t,uint32_t);
void osd_add(unsigned owner,unsigned dx,unsigned dy,const char *,unsigned style);
void osd_render(const struct exs_api *,unsigned);

enum { EXPOSURE, MODE, ISO, RAW, IRIS, TIME, EV, SCRIPT, OWNERS };
enum { AUTO_SLOT,S1,S2,S3,S4,S5,RIGHT_SLOT,CUSTOM };
struct __attribute__((aligned(4))) rect { uint8_t x,y,w,h; };

int claim(unsigned owner,unsigned slot,unsigned x,unsigned y,unsigned w,unsigned h);
void arrange(void);
void script_tick(void);
void script_reset(void);
void library_change(void);
unsigned library_tick(void);
void library_select(void);
void library_cancel(void);

uint32_t checksum(const void *,unsigned);
void script_draw(void);
#endif
