#include "osd_memory.h"
#include "font.h"
#include "raw.h"
static uint32_t word(uint32_t x){return (x*205u)>>10;}
void __attribute__((noinline)) osd_pixel(uint16_t *row,uint32_t x,uint32_t shade) {
    if(x>=460)return;
    uint32_t w=word(x),shift=12-3*(x-w*5);
    row[w]=(uint16_t)((row[w]&~(7u<<shift))|(shade<<shift));
}
void osd_scanline(uint16_t *row,uint32_t x,uint32_t y,const char *label,uint32_t shade,uint32_t pitch) {
    for(;*label;label++,x+=pitch) {
        uint8_t c=(uint8_t)*label;if(c>='a'&&c<='z')c-=32;
        uint32_t at=0;while(font_keys[at]&&(uint8_t)font_keys[at]!=c)at++;
        if(!font_keys[at])at=0; /* Generator places the fallback glyph first. */
        for(uint32_t col=0;col<5;col++)if(font[at][col]&(1u<<y))for(uint32_t dup=0;dup<2;dup++) {
            osd_pixel(row,x+col*2+dup,shade);
        }
    }
}
/* One underlying word per five slots. Retain the newest stock slots on
 * partial redraws, and only restore slots which still match our paint. */
struct panel {uint8_t first,top,words,style; char label[20];};
_Static_assert(4*sizeof(struct panel)==96,"Panel state size");
/* The final 96 bytes of the retired sector map, disjoint from either sector job. */
#define layer ((struct panel *)(UI.binding+204))
unsigned layers;
void osd_add(unsigned x,unsigned y,unsigned words,const char *label,unsigned style){
    struct panel *p=&layer[layers++];
    p->first=x;p->top=y;p->words=words;p->style=style;
    unsigned i=0;
    do {p->label[i]=label[i];} while(label[i++]);
}
/* style 0 normal, 1 highlighted, 2 editing, 3 ISO, 4 metered. */
void osd_render(const struct exs_api *a,unsigned op) {
    static const char names[][5]={"ISO","AUTO","100","141","200","283","400"};
    static const uint8_t tall[10]={0,0,1,2,3,3,4,5,6,6};
    uint16_t row[92],*saved=transfer.pixels;
    for(unsigned i=0;i<layers;i++){
        struct panel *p=&layer[i];
        unsigned style=p->style,iso=style==3;
        for(unsigned r=0,band=0,y=0;r<(iso?ISO_ROWS:9);r++,y++){
            if(iso&&y==8){y=0;band++;}
            unsigned on=iso?band==(unsigned)p->label[0]:style==1;
            unsigned shade=on?1:style==2?6:2;
            for(unsigned x=0;x<p->words;x++)row[x]=shade*0x1249u;
            if(!iso||y<7)osd_scanline(row,0,iso?y:tall[y],iso?names[band]:p->label,on?2:1,style>=3?10:12);
            volatile uint16_t *dst=a->framebuffer+92*(p->top+r)+p->first;
            for(unsigned x=0;x<p->words;x++,saved++,dst++){
                unsigned v=*dst,paint=row[x],diff=(v^paint)&0x7fff;
                if(!op)*saved=v;
                else {
                    if(!diff&&op==1)continue;
                    unsigned mask=0;
                    for(unsigned m=7;m<0x8000;m<<=3)if(diff&m)mask|=m;
                    if(op==1)*saved=(*saved&~mask)|(v&mask);
                    else paint=(*saved&~mask&0x7fff)|(v&mask);
                }
                if(diff||op==2)*dst=(v&0x8000)|paint;
            }
        }
    }
    if(op==2)layers=0;
}
