#include "osd_memory.h"
#include "font.h"
#include "raw.h"
void osd_scanline(uint8_t *row,uint32_t x,uint32_t y,const char *label,uint32_t shade,uint32_t pitch) {
    for(;*label;label++,x+=pitch) {
        uint8_t c=*label;if(c>='a'&&c<='z')c-=32;
        if(ram.render_cache && c<96 && y<7){
            const volatile uint8_t *cached=(void *)(ram.cache_base+40u*c+5u*y);
            for(unsigned col=0;col<5;col++)if(cached[col])row[x+col]=shade;
            continue;
        }
        uint32_t at=0;while(font_keys[at]&&(uint8_t)font_keys[at]!=c)at++;
        if(!font_keys[at])at=0;
        for(uint32_t col=0;col<5;col++)if(font[at][col]&(1u<<y))row[x+col]=shade;
    }
}
#define layer (work()->panels)
_Static_assert(sizeof layer==120,"OSD records must remain resident");
void osd_add(unsigned owner,unsigned dx,unsigned dy,const char *label,unsigned style){
    unsigned len=0;
    while(label[len])if(++len>19)return;
    struct rect r=claims[owner];
    unsigned width=style==3?20:len*(style>=4?5:6),height=style==3?ISO_ROWS:9;
    if(layers>=5 || width>r.w || height>r.h || dx>r.w-width || dy>r.h-height)return;
    __typeof__(layer[0]) *p=&layer[layers++];
    p->left=r.x+dx;p->top=r.y+dy;p->width=width;p->style=style;
    do {p->label[len]=label[len];} while(len--);
}
void osd_render(const struct exs_api *a,unsigned op) {
    (void)a;
    static const char names[][5] __attribute__((section(".picker")))={"ISO","AUTO","100","141","200","283","400","500","640","800","1000","1250","1600"};
    static const uint8_t tall[10]={0,0,1,2,3,3,4,5,6,6};
    uint8_t row[104],*saved=transfer.pixels;
    for(unsigned i=0;i<layers;i++){
        __typeof__(layer[0]) *p=&layer[i];
        unsigned style=p->style,iso=style==3;
        for(unsigned r=0,band=0,y=0;r<(iso?ISO_ROWS:9);r++,y++){
            if(iso&&y==8){y=0;band++;}
            /* Keep the original underlay and fixed ISO title. */
            unsigned cursor=(uint8_t)p->label[0];
            unsigned index=band;
            if(iso && band && cursor>6 && cursor<=12)index+=cursor-6;
            unsigned on=iso?index==cursor:style==1;
            unsigned shade=on?1:style==2?6:2;
            for(unsigned x=0;x<p->width;x++)row[x]=shade;
            if(!iso||y<7)osd_scanline(row,0,iso?y:tall[y],iso?names[index]:p->label,on?2:1,style>=3?5:6);
            UI.extension->display.row(p->left,p->top+r,p->width,row,saved,op);
            saved+=p->width;
        }
    }
    if(op==2)layers=0;
}

/* A disposable 96 x 8 x 5 glyph mask. Never interpret cached bytes
 * as a pointer, a length, an opcode or a palette value. */
void build_glyphs(volatile uint8_t *to){
    for(unsigned i=0;i<4096;i++)to[i]=0;
    for(unsigned i=0;font_keys[i];i++){
        unsigned ch=font_keys[i];
        if(ch<96)for(unsigned y=0;y<7;y++)for(unsigned x=0;x<5;x++)
            to[40*ch+5*y+x]=(font[i][x]>>y)&1;
    }
}
