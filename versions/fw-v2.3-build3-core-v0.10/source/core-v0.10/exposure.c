/* Native feature: no interpreter, script file or script callback dependency. */
#include "exposure.h"
#include "osd_memory.h"
#include "raw.h"
struct osd_layer layer;

/* Small bounded integer division, independent of SPARClite divscc. */
static uint32_t quotient(uint32_t n,uint32_t d) {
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
        (s->aperture_x10!=28 && s->aperture_x10!=56 && s->aperture_x10!=91) ||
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
    *p++=' ';*p++='F';*p++='/';p=decimal(p,quotient(s->aperture_x10,10));
    *p++='.';*p++=(char)('0'+s->aperture_x10-quotient(s->aperture_x10,10)*10);
    *p++=' ';*p++='I';*p++='S';*p++='O';p=decimal(p,s->iso);*p=0;
    return p-out<=18;
}
void exposure_hide(const struct exs_api *a) {osd_layer_hide(a,&layer);}
void exposure_forget(void) {layer.shown=0;}
void exposure_show(const struct exs_api *a,const struct exs_snapshot *s,int enabled) {
    exposure_hide(a);char label[32];
    if(!enabled || (s->flags&(EXS_STATE_PHOTO|EXS_STATE_METERED|EXS_STATE_HALF))!=
       (EXS_STATE_PHOTO|EXS_STATE_METERED|EXS_STATE_HALF) ||
       s->framebuffer!=0x1000000u || s->origin_x_slots>100 || s->origin_y>40 ||
       !exposure_format(label,s))return;
    osd_layer_show(a,&layer,transfer.pixels,label,132u+s->origin_x_slots,187u+s->origin_y,180,10,9);
}
