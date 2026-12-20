#ifndef EXS_SCREEN_H
#define EXS_SCREEN_H
#include "exsapi.h"
enum ex_draw { EX_PIXEL,EX_LINE,EX_OUTLINE,EX_FILL,EX_CIRCLE,EX_TEXT,EX_ICON,EX_PROGRESS,EX_CHECKBOX,EX_MEASURE_TEXT };
typedef struct {
    uint8_t *pixels;
    uint16_t width,height,pitch;
    ex_rect clip,dirty;
} ex_surface;
typedef struct {
    ex_surface *surface;
    int16_t x,y,x2,y2;
    uint16_t color,value;
    const uint8_t *bitmap;
    const char *text;
    /* Custom fonts have 256 glyphs of five columns, bit 0 at top. */
    const uint8_t *font;
} ex_draw_command;
int ex_draw_to(uint32_t,void *,uint32_t);
#endif
