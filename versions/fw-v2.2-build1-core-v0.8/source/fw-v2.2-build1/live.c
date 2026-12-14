#include "bridge.h"

/* Enter only from the foreground loop. 0x17f078b is the live monitor
 * context, distinct from playback, edit menus and temporary rec review. */
extern uint32_t stock_preview(uint32_t);
static int monitor(void) {
    return BYTE(0x17f078b)==1 && !BYTE(0x17f078c) && !BYTE(0x17f078d)
        && !BYTE(0x17f07ff) && !BYTE(0x17e1dda)
        && WORD(0x17dd84c)==15;
}
int c2_live(void) {
    return monitor() && !BYTE(0x17f07d1) && !BYTE(0x17f0821) && !BYTE(0x17f088f)
        && BYTE(0x17f07da)==7
        && !WORD(0x17ef8b0) && !BYTE(0x17f07c8)
        && !*(volatile uint16_t *)(uintptr_t)0x17f073e
        && WORD(0x17e1cec)==0xffffffffu && WORD(0x17dd904)==184;
}
int c2_photo_io(void) {
    return c2_live() && WORD(0x17dd82c) && WORD(0x17dd7cc)
        && WORD(0x17dd97c)==1 && WORD(0x17ee180)==0xffffffffu
        && WORD(0x17e1de0)==1 && !WORD(0x17e1cb8)
        && !*(volatile uint16_t *)(uintptr_t)0x17f0718;
}
uint32_t c2_live_prepare(uint32_t arg) {
    if ((FLAGS&READY) && c2_live()) c2_core(EXS_PREPARE);
    return stock_preview(arg);
}

/* The normal stock epilogue RESTORE executes in the branch delay slot.
 * %o7 is now the original display caller's CALL site. No card, allocator,
 * Core pointer, stock text scratch or logging call on this path. */
uint32_t c2_diagnostic(uint32_t code) {
    static const uint16_t digits[16]={
        0x7b6f,0x2c97,0x73e7,0x73cf,0x5bc9,0x79cf,0x79ef,0x7249,
        0x7bef,0x7bcf,0x7bed,0x6bae,0x7927,0x6b6e,0x79e7,0x79e4};
    uint32_t site=(uint32_t)(uintptr_t)__builtin_return_address(0);
    if ((code!=2 && code!=4 && code!=11) || WORD(0x17dd904)!=184) return code;
    uint32_t fields[]={code,site,WORD(0x17e1e9c),WORD(0x17e1ea0),
                       FLAGS,WORD(0x17dd84c),WORD(0x17e1cb8),WORD(0x17e1cbc),
                       WORD(0x17e1de0),BYTE(0x17e1cb4),WORD(0x17f0718),WORD(0x17e1cec)};
    /* Three rows, four 8-digit groups. One digit uses two halfwords,
     * each holding five packed slots. Preserve both high bits. */
    for (unsigned n=0;n<12;n++) {
        volatile uint16_t *base=(volatile uint16_t *)(uintptr_t)0x1000000
            +(183+(n/4)*16)*92+7+(n%4)*20;
        for (unsigned i=0;i<8;i++) {
            uint32_t glyph=digits[(fields[n]>>(28-4*i))&15u];
            for (unsigned y=0;y<12;y++) {
                volatile uint16_t *p=base+i*2+y*92;
                unsigned bits=y<10?(glyph>>(12-(y/2)*3))&7u:0;
                unsigned left=0x2492u,right=0x2492u;
                if(bits&4)left^=0x3600u;
                if(bits&2)left^=0x00d8u;
                if(bits&1)right^=0x3000u,left^=0x0003u;
                p[0]=(p[0]&0x8000u)|left;
                p[1]=(p[1]&0x8000u)|right;
            }
        }
    }
    return code;
}
