#include "bridge.h"

/* Enter only from the foreground loop. 0x17f078b is the live monitor
 * context, distinct from playback, edit menus and temporary rec review. */
int c2_live(void) {
    return WORD(0x17dd84c)==15 && BYTE(0x17f078b)==1 &&
        BYTE(0x17f07da)==7 && WORD(0x17dd904)==184 &&
        !( HALF(0x17f078c) | BYTE(0x17f07ff)
          | BYTE(0x17e1dda) | WORD(0x17dd7e4) | HALF(0x17dd8c2) | BYTE(0x17dd8c8) | BYTE(0x17f07d1)
          | BYTE(0x17f0821) | BYTE(0x17f088f) | WORD(0x17ef8b0)
          | BYTE(0x17f07c8) | HALF(0x17f073e)
          | ~WORD(0x17e1cec));
}
int c2_photo_io(void) {
    return c2_live() && WORD(0x17dd82c) && WORD(0x17dd7cc)
        && WORD(0x17dd97c)==1 && WORD(0x17ee180)==0xffffffffu
        && WORD(0x17e1de0)==1 && !WORD(0x17e1cb8)
        && !HALF(0x17f0718);
}

