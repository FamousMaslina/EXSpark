#include "bridge.h"
extern unsigned stock_wb(unsigned),stock_isp(unsigned);
/* The two consumers see a single foreground-published request. No Core
 * bank switch, card transaction or hardware write inside this gate. */
static SEG(directory) volatile struct loader *client(unsigned op){
    unsigned p=FLAGS;
    volatile struct loader *s=(void *)(uintptr_t)(p&~31u);
    if((p&28)!=READY || (uintptr_t)s-0x17f34a0u>30720u-14616u ||
       s->shoot.paired!=1 || s->shoot.wb_tag!=WB_V2 || op==4 || op>10 ||
       WORD(0x17dd84c)!=15 || BYTE(0x17dd8c8) || BYTE(0x17e1dda) ||
       WORD(0x17dd7dc)==2 || BYTE(0x17f078b)!=1)return 0;
    return s;
}
static SEG(compat) unsigned film_control(volatile struct loader *s,unsigned op){
    if(op || !s || s->shoot.spare!=FILM_V1 || s->relocs!=9 || s->shoot.paper ||
       BYTE(0x17dd89e)>1 || BYTE(0x17dd8c2)>1)return 0;
    unsigned k=FILM_REQUEST(s)->control,g=FILM_REQUEST(s)->gains;
    unsigned sharp=(k>>8)&255;
    if((k>>16)-0xf300u>4 || sharp>3 || sharp==2 || (k&255)>2 ||
       (g>>16)-128>383 || (g&65535)-128>383)return 0;
    return k;
}
static unsigned scale_gain(unsigned gain,unsigned base){
    if(!base || base>1023)return 0;
    unsigned v=(gain*base+128)>>8;
    return v<128?128:v>511?511:v;
}
/* Only the call at 54564, after the corresponding 54558 WB dispatch.
 * Project the fixed preset into the red ratio input used by 57484. */
SEG(legacy) unsigned film_setup(unsigned arg,unsigned op){
    unsigned k=film_control(client(op),op);
    if(!k || arg!=1)return stock_isp(arg);
    static const unsigned char mult[]={0,236,142,205,241};
    unsigned index=(k>>16)&255;
    unsigned red=WORD(0x17ef388),sharp=BYTE(0x17e1dc7),tone=BYTE(0x17dd8b7);
    if(index)WORD(0x17ef388)=(WORD(0x17ef394)*mult[index])>>8;
    BYTE(0x17e1dc7)=k>>8;
    BYTE(0x17dd8b7)=k;
    unsigned result=stock_isp(arg);
    BYTE(0x17dd8b7)=tone;
    BYTE(0x17e1dc7)=sharp;
    if(index)WORD(0x17ef388)=red;
    return result;
}
/* Keep stock Auto state and MakerNote inputs intact. Restrict changes to
 * the ordinary monitor and still processing paths. Operation 4 is factory
 * measurement and is never requested or overridden here. */
SEG(dispatch4) unsigned wb_coefficients(unsigned arg,unsigned caller,unsigned op){
    volatile struct loader *s=client(op);
    if(!s)return stock_wb(arg);
    unsigned gains=s->shoot.gains;
    unsigned k=caller==0x54558?film_control(s,op):0;
    if(k){
        gains=FILM_REQUEST(s)->gains;
        if(!((k>>16)&255)){
            unsigned r=scale_gain(gains>>16,WORD(0x17ef388));
            unsigned b=scale_gain(gains&65535,WORD(0x17ef390));
            gains=(r<<16)|b;
        }
    }
    if(s->shoot.paper==1){
        if(caller==0x4f94c && op==1)s->shoot.cycles++;
        gains=0x01000100; /* known 256:128:256 for monitor sums */
    }
    unsigned r=gains>>16,b=gains&65535;
    if(r-128>383 || b-128>383)return stock_wb(arg);
    unsigned red=WORD(0x17ef388),blue=WORD(0x17ef390);
    WORD(0x17ef388)=r;WORD(0x17ef390)=b;
    unsigned result=stock_wb(arg);
    WORD(0x17ef388)=red;WORD(0x17ef390)=blue;
    return result;
}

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
