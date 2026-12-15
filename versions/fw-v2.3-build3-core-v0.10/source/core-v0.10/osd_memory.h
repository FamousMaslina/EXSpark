#ifndef EXS_OSD_MEMORY_H
#define EXS_OSD_MEMORY_H
#include <stdint.h>
#include "../fw-v2.3-build3/abi.h"
#define ISO_ROWS 77u
struct osd_layer {
    uint16_t x,y,width;
    uint8_t pitch,shown;
    uint16_t *saved;
    char label[19];
    uint8_t rows;
};
void osd_scanline(uint16_t *,uint32_t,uint32_t,const char *,uint32_t,uint32_t);
void osd_pixel(uint16_t *,uint32_t,uint32_t);
void osd_refresh(const struct exs_api *,struct osd_layer *);
void osd_layer_hide(const struct exs_api *,struct osd_layer *);
void osd_layer_show(const struct exs_api *,struct osd_layer *,uint16_t *,const char *,uint32_t,uint32_t,uint32_t,uint32_t,uint32_t);
#endif
