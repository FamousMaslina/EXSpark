/* Exspark Core v0.1.1, ABI 1, for the unchanged C2-EXSPARK-LOADER-V1.
 * Owns only its loader allocation and the supplied packed OSD rectangle.
 * No card writes, MCU requests, timers, stock-global writes or NOR changes.
 * UP notifications are treated as press events; physical repeat semantics
 * remain a camera-test condition of the V1 bridge's event delivery.
 */
#include "../abi.h"
#include "panel_runs.h"
static uint16_t saved[PANEL_ROWS * PANEL_WORDS];
static uint32_t visible, desired, up_release_pending;

/* Preserve the underlay for slots stock has observably changed. Comparing
 * individual three-bit slots avoids saving our other pixels as background
 * when stock changes just one slot in a shared halfword. Bit 15 is unowned. */
static uint16_t underlay(uint16_t old,uint16_t current,uint16_t painted) {
    uint32_t changed=(uint32_t)(current^painted),mask=0x8000u;
    for (uint32_t shift=0;shift<15;shift+=3)
        if (changed&(7u<<shift)) mask|=7u<<shift;
    return (uint16_t)(((uint32_t)old&~mask)|((uint32_t)current&mask));
}
static void compose(const struct exs_api *a,int hide) {
    uint32_t run=0,left=panel_runs[0],value=panel_runs[1],n=0;
    for (uint32_t row=0;row<PANEL_ROWS;row++) {
        volatile uint16_t *p=a->framebuffer+(row+PANEL_FIRST_ROW)*(a->stride>>1)+PANEL_FIRST_WORD;
        for (uint32_t col=0;col<PANEL_WORDS;col++,n++,p++) {
            uint16_t current=*p,out;
            if (!visible) saved[n]=current;
            else saved[n]=underlay(saved[n],current,(uint16_t)value);
            out=hide?saved[n]:(uint16_t)(value|(current&0x8000u));
            if (out!=current) *p=out;
            if (!--left && n+1u<PANEL_ROWS*PANEL_WORDS) {
                run+=2;left=panel_runs[run];value=panel_runs[run+1];
            }
        }
    }
    visible=!hide;
}
static void show(const struct exs_api *a) {compose(a,0);}
static void hide(const struct exs_api *a) {if (visible) compose(a,1);}

uint32_t exspark_main(const struct exs_api *a,uint32_t event) {
    if (a->version!=EXS_ABI || a->bytes!=sizeof(*a) ||
        a->stride!=184 || a->rows!=240 || a->slots!=460) return 0;
    switch (event) {
    case EXS_INIT: visible=0;desired=0;up_release_pending=0;break;
    case EXS_OPEN: desired=1;show(a);break;
    case EXS_UP:
        desired=!desired;
        if (desired) show(a);else hide(a);
        up_release_pending=1;return 1;
    case EXS_RELEASE:
        if (up_release_pending) {up_release_pending=0;return 1;}
        break;
    case EXS_LEAVE: hide(a);desired=0;up_release_pending=0;break;
    case EXS_PREPARE:
        /* Intentionally leave the panel drawn. V1 sends this even if stock
         * has no display work; uncovering here causes visible hide/show cycles. */
        break;
    case EXS_IDLE: if (desired) show(a);break;
    default: break;
    }
    return 0;
}
