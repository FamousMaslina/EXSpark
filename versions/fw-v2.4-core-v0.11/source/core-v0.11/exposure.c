/* Native feature: no interpreter, script file or script callback dependency. */
#include "exposure.h"
#include "osd_memory.h"
#include "raw.h"


/* Small bounded integer division, independent of SPARClite divscc. */
uint32_t quotient(uint32_t n,uint32_t d) {
    uint32_t q=0,r=0;
    for (uint32_t bit=32;bit;bit--) {
        r=(r<<1)|((n>>(bit-1))&1u);
        if (r>=d) {r-=d;q|=1u<<(bit-1);}
    }
    return q;
}
char *decimal(char *p,uint32_t n) {
    char tmp[10];uint32_t count=0;
    do {uint32_t q=quotient(n,10);tmp[count++]=(char)('0'+n-q*10);n=q;} while(n);
    while(count) *p++=tmp[--count];
    return p;
}
int exposure_format(char *out,const struct exs_snapshot *s) {
    uint32_t n=s->shutter_numerator,d=s->shutter_denominator;
    if (!n || !d || n>20000 || d>20000 ||
        (s->aperture_x10!=28 && s->aperture_x10!=56 && s->aperture_x10!=90 && s->aperture_x10!=91) ||
        !s->iso || s->iso>999) {out[0]=0;return 0;}
    char *p=out;
    /* Near one second, preserve tenths instead of rounding 0.8s to 1/1. */
    if (n*2u<=d) {
        *p++='1';*p++='/';p=decimal(p,quotient(d+n/2,n));
    } else {
        uint32_t tenths=quotient(n*10u+d/2,d),whole=quotient(tenths,10);
        p=decimal(p,whole);
        if (tenths!=whole*10) {*p++='.';*p++=(char)('0'+tenths-whole*10);}
    }
    /* The lens stop called F/9.1 by Olympus uses code 90 in this image. */
    unsigned av=s->aperture_x10==90?91:s->aperture_x10;
    unsigned unit=quotient(av,10);
    *p++=' ';*p++='F';*p++='/';*p++='0'+unit;
    *p++='.';*p++=(char)('0'+av-unit*10);
    *p++=' ';*p++='I';*p++='S';*p++='O';p=decimal(p,s->iso);*p=0;
    return p-out<=18;
}
void exposure_hide(const struct exs_api *a) {if(layers)osd_render(a,2);}
void exposure_forget(void) {layers=0;}
/* The read-only Olympus log approximation returns 16 units per stop.
 * The meter sample already includes the selected stop and current ISO. */
static int log16(unsigned us){
    return ((int (*)(unsigned))(uintptr_t)0x497a4)(us);
}
void exposure_show(const struct exs_api *a,const struct exs_snapshot *s,int enabled) {
    exposure_hide(a);char label[32];
    if((s->flags&(EXS_STATE_PHOTO|EXS_STATE_METERED|EXS_STATE_HALF))!=
       (EXS_STATE_PHOTO|EXS_STATE_METERED|EXS_STATE_HALF) ||
       s->framebuffer!=0x1000000u || s->origin_x_slots>100 || s->origin_y>40)return;
    if(enabled&&exposure_format(label,s))
        osd_add(((132u+s->origin_x_slots)*205)>>10,187u+s->origin_y,36,label,4);
    if(UI.binding[350]==3){
        unsigned ref=*(volatile uint32_t *)(UI.binding+SHOT_AE);
        char ev[]="EV +0.0";
        if(ref){
            int d=log16(*(volatile uint32_t *)(UI.binding+SHOT_US))-log16(ref);
            if(d<0){d=-d;ev[3]='-';}
            unsigned tenths=(10*d+8)>>4;
            if(tenths>99)tenths=99;
            unsigned whole=quotient(tenths,10);
            ev[4]+=whole;ev[6]+=tenths-whole*10;
            osd_add(37,172,17,ev,0);
        }
    }
    if(layers)osd_render(a,0);
}
