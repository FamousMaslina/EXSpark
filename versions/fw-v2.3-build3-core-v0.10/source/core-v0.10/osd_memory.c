#include "osd_memory.h"
#include "font.h"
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
static uint16_t mask(uint32_t w,const struct osd_layer *layer) {
    if(layer->rows==ISO_ROWS)return 0x7fff;
    uint16_t value=0;
    for(uint32_t slot=0;slot<5;slot++) {
        uint32_t x=w*5+slot;
        if(x>=layer->x&&x<layer->x+layer->width)value|=(uint16_t)(7u<<(12-slot*3));
    }
    return value;
}
static void paint(uint16_t *row,const struct osd_layer *layer,uint32_t y) {
    static const uint8_t tall[9]={0,0,1,2,3,3,4,5,6};
    if(layer->rows==ISO_ROWS) {
        /* Seven 11-pixel bands. Save the cursor with the painted layer so
         * conditional erase still matches after the next key press. */
        static const char names[][5]={"ISO","AUTO","100","141","200","283","400"};
        unsigned band=0;
        while(y>=11){y-=11;band++;}
        unsigned selected=band==(unsigned)layer->label[0];
        for(unsigned w=10;w<23;w++)row[w]=(selected?1u:2u)*0x1249u;
        if(y>=1 && y<10)osd_scanline(row,58,tall[y-1],names[band],selected?2:1,12);
        return;
    }
    for(uint32_t w=0;w<92;w++)row[w]=2u*0x1249u;
    /* Nine rows is the closest whole-pixel height to 7 * 1.35. Width and
     * character pitch stay unchanged. Script layers retain seven rows. */
    osd_scanline(row,layer->x,layer->rows==9?tall[y]:y,layer->label,1,layer->pitch);
}
/* Stock may repaint part of the live OSD. Retain the newest underlying
 * slots, never clear between frames, and skip unchanged framebuffer words. */
void osd_refresh(const struct exs_api *a,struct osd_layer *layer){
    uint16_t row[92],*saved=layer->saved;
    for(unsigned y=0;y<layer->rows;y++){
        paint(row,layer,y);
        for(unsigned w=10;w<10+(layer->rows==ISO_ROWS?13u:12u);w++,saved++){
            volatile uint16_t *p=a->framebuffer+(layer->y+y)*92+w;
            uint16_t v=*p,diff=(v^row[w])&0x7fff;
            if(!diff)continue;
            for(unsigned mask=7;mask<0x8000;mask<<=3)
                if(diff&mask)*saved=(*saved&~mask)|(v&mask);
            *p=(v&0x8000)|row[w];
        }
    }
}
void osd_layer_hide(const struct exs_api *a,struct osd_layer *layer) {
    if(!layer->shown)return;
    uint16_t row[92];uint32_t first=word(layer->x),last=word(layer->x+layer->width-1);
    for(uint32_t y=0;y<layer->rows;y++) {
        paint(row,layer,y);
        for(uint32_t w=first;w<=last;w++) {
            volatile uint16_t *p=a->framebuffer+(layer->y+y)*92+w;
            uint16_t current=*p,owned=mask(w,layer);
            for(uint32_t shift=0;shift<15;shift+=3)if((current^row[w])&(7u<<shift))owned&=(uint16_t)~(7u<<shift);
            *p=(uint16_t)((current&~owned)|(layer->saved[y*(last-first+1)+w-first]&owned));
        }
    }
    layer->shown=0;
}
void osd_layer_show(const struct exs_api *a,struct osd_layer *layer,uint16_t *saved,const char *label,
                    uint32_t x,uint32_t y,uint32_t width,uint32_t pitch,uint32_t rows) {
    osd_layer_hide(a,layer);
    if(!width||width>192||x>460-width||y>240-rows)return;
    layer->x=x;layer->y=y;layer->width=width;layer->pitch=pitch;layer->saved=saved;
    layer->rows=rows;
    uint32_t n=0;while(label[n]&&n+1<sizeof(layer->label)){layer->label[n]=label[n];n++;}layer->label[n]=0;
    uint16_t row[92];uint32_t first=word(x),last=word(x+width-1);
    for(uint32_t r=0;r<rows;r++) {
        paint(row,layer,r);
        for(uint32_t w=first;w<=last;w++) {
            volatile uint16_t *p=a->framebuffer+(y+r)*92+w;uint16_t owned=mask(w,layer);
            saved[r*(last-first+1)+w-first]=*p;*p=(uint16_t)((*p&~owned)|(row[w]&owned));
        }
    }
    layer->shown=1;
}
