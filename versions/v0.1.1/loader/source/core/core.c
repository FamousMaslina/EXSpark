/* All panel content, geometry, font, visibility and press latching live here.
 * No card writes, hardware-control calls, timers, loops waiting for events,
 * stock function addresses or exposure operations. */
#include "../abi.h"
#define FIRST_ROW 72u
#define ROWS 64u
#define FIRST_WORD 4u
#define WORDS 84u
static uint16_t saved[ROWS * WORDS];
static uint32_t visible, held, desired;
/* Five columns, seven rows. A small independent Latin subset for this panel. */
static const char letters[] = " ACDEHIKLOPRSTUVWX012.-";
static const uint8_t font[][5] = {
 {0,0,0,0,0}, {126,17,17,17,126}, {62,65,65,65,34},
 {127,65,65,34,28}, {127,73,73,73,65}, {127,8,8,8,127},
 {0,65,127,65,0}, {127,8,20,34,65}, {127,64,64,64,64},
 {62,65,65,65,62}, {127,9,9,9,6}, {127,9,25,41,70},
 {38,73,73,73,50}, {1,1,127,1,1}, {63,64,64,64,63},
 {31,32,64,32,31}, {63,64,56,64,63}, {99,20,8,20,99}, {62,81,73,69,62},
 {0,66,127,64,0}, {66,97,81,73,70}, {0,96,96,0,0}, {8,8,8,8,8}
};

static void pixel(const struct exs_api *a, uint32_t x, uint32_t y, uint32_t color) {
    /* Each logical horizontal pixel occupies two stock packed slots. */
    for (uint32_t j=0;j<2;j++) {
        uint32_t slot=x*2u+j, word=0, shift;
        while (slot>=5) {slot-=5;word++;}
        shift=12u-slot*3u;
        volatile uint16_t *p=a->framebuffer+y*(a->stride/2u)+word;
        *p=(uint16_t)((*p & ~(7u<<shift)) | (color<<shift));
    }
}
static void text(const struct exs_api *a, const char *s, uint32_t y) {
    uint32_t x=18;
    while (*s && x<210) {
        uint32_t i=0;
        while (letters[i] && letters[i]!=*s) i++;
        if (!letters[i]) i=0;
        for (uint32_t col=0;col<5;col++)
            for (uint32_t row=0;row<7;row++)
                if (font[i][col] & (1u<<row)) pixel(a,x+col,y+row,7);
        x+=6;s++;
    }
}
static void show(const struct exs_api *a) {
    if (visible) return;
    for (uint32_t y=0;y<ROWS;y++) for (uint32_t x=0;x<WORDS;x++) {
        volatile uint16_t *p=a->framebuffer+(y+FIRST_ROW)*(a->stride/2u)+FIRST_WORD+x;
        saved[y*WORDS+x]=*p;
        *p=0x1249u;
    }
    text(a,"EXSPARK",80);
    text(a,"CORE V0.1",93);
    text(a,"CORE LOADED",106);
    text(a,"UP - HIDE OR SHOW",119);
    visible=1;
}
static void hide(const struct exs_api *a) {
    if (!visible) return;
    for (uint32_t y=0;y<ROWS;y++) for (uint32_t x=0;x<WORDS;x++)
        a->framebuffer[(y+FIRST_ROW)*(a->stride/2u)+FIRST_WORD+x]=saved[y*WORDS+x];
    visible=0;
}
uint32_t exspark_main(const struct exs_api *a, uint32_t event) {
    if (a->version!=EXS_ABI || a->bytes!=sizeof(*a) ||
        a->stride!=184 || a->rows!=240 || a->slots!=460) return 0;
    switch (event) {
    case EXS_INIT: visible=0;held=0;desired=0;break;
    case EXS_OPEN: desired=1;show(a);break;
    case EXS_UP:
        if (!held) {desired=!desired;if (desired) show(a);else hide(a);}
        held=1;return 1;
    case EXS_RELEASE:
        if (held) {held=0;return 1;}
        break;
    case EXS_LEAVE: hide(a);desired=0;break;
    case EXS_PREPARE: hide(a);break;
    case EXS_IDLE: if (desired) show(a);break;
    default: break;
    }
    return 0;
}
