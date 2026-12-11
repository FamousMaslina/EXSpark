/* EXSpark Core V0.2.2: GUI, categories, directory policy and checkmarks are
 * entirely on SmartMedia. No interpreter, exposure operations or card writes.
 * V1.4.2 queues physical reads until all core frames have returned. */
#include "../fw-v1.4.2/abi.h"
#include "catalog.h"
#include "font.h"
#define FIRST_ROW 72u
#define PANEL_ROWS 64u
#define FIRST_WORD 4u
#define PANEL_WORDS 84u
#define WORDS 92u
#define PAGE 7u
#define RENDER_ROWS 16u
#define BLACK 2u
#define WHITE 1u
#define GRAY 6u
static uint16_t saved[PANEL_ROWS*PANEL_WORDS];
static uint32_t visible,category,selection[2],started;
static uint32_t dirty_row;
static const struct exs_services *services;

/* A single scanline keeps the complete GUI within the existing core heap.
 * Logical glyph columns are doubled into the stock packed OSD slots. */
static void pixel(uint16_t *row,uint32_t x,uint32_t shade) {
    if (x>=460) return;
    /* Exact floor(x/5) for 0<=x<460, without divscc or a subtract loop. */
    uint32_t word=(x*205u)>>10;
    uint32_t shift=12-3*(x-word*5u);
    row[word]=(uint16_t)((row[word]&~(7u<<shift))|(shade<<shift));
}
static void text(uint16_t *row,uint32_t y,uint32_t x,uint32_t top,const char *s,uint32_t shade) {
    if (y<top || y>=top+7) return;
    for (;*s && x<225;s++,x+=6) {
        uint8_t ch=(uint8_t)*s;
        if (ch>='a' && ch<='z') ch-=32;
        uint32_t at=0;
        while (font_keys[at] && (uint8_t)font_keys[at]!=ch) at++;
        if (!font_keys[at]) {at=0;while(font_keys[at]!='?') at++;}
        for (uint32_t col=0;col<5;col++) if (font[at][col]&(1u<<(y-top))) {
            pixel(row,2*(x+col),shade);pixel(row,2*(x+col)+1,shade);
        }
    }
}
static uint16_t underlay(uint16_t old,uint16_t current,uint16_t painted) {
    uint32_t changed=current^painted,mask=0x8000u;
    for (uint32_t shift=0;shift<15;shift+=3) if (changed&(7u<<shift)) mask|=7u<<shift;
    return (uint16_t)((old&~mask)|(current&mask));
}
static void message_row(uint16_t *row,uint32_t y) {
    for (uint32_t x=0;x<WORDS;x++) row[x]=BLACK*0x1249u;
    text(row,y,18,80,"EXSPARK",WHITE);
    text(row,y,18,91,"CORE V0.2.2",WHITE);
    text(row,y,18,102,"CORE LOADED",WHITE);
    text(row,y,18,113,"UP - HIDE OR SHOW",WHITE);
    text(row,y,18,124,"OK/MENU - OPEN MENU",WHITE);
}
static void message(const struct exs_api *a,int hide) {
    uint16_t row[WORDS];uint32_t n=0;
    for (uint32_t y=FIRST_ROW;y<FIRST_ROW+PANEL_ROWS;y++) {
        message_row(row,y);
        volatile uint16_t *p=a->framebuffer+y*WORDS+FIRST_WORD;
        for (uint32_t x=FIRST_WORD;x<FIRST_WORD+PANEL_WORDS;x++,n++,p++) {
            uint16_t current=*p;
            if (!visible) saved[n]=current;
            else saved[n]=underlay(saved[n],current,row[x]);
            uint16_t value=hide?saved[n]:(uint16_t)(row[x]|(current&0x8000u));
            if (value!=current) *p=value;
        }
    }
    visible=hide?0:1;
}
static void clear(const struct exs_api *a) {
    for (uint32_t n=0;n<WORDS*240;n++) {
        uint16_t value=(uint16_t)(a->framebuffer[n]&0x8000u);
        if (a->framebuffer[n]!=value) a->framebuffer[n]=value;
    }
}
static void close(const struct exs_api *a) {
    if (visible==1) message(a,1);
    else if (visible==2) {
        visible=0;clear(a);
        if (services) services->restore_osd();
    }
    visible=0;
}
static void number(char *out,uint32_t n) {
    uint32_t tens=0;
    while (n>=10) {n-=10;tens++;}
    if (tens) *out++=(char)('0'+tens);
    *out++=(char)('0'+n);*out=0;
}
static void menu_row(uint16_t *row,uint32_t y) {
    uint32_t selected=category<2?selection[category]:0;
    uint32_t first=selected;
    while (first>=PAGE) first-=PAGE;
    first=selected-first;
    uint32_t highlight=category<2 && lists[category].count &&
        y>=78+(selected-first)*16 && y<91+(selected-first)*16;
    uint16_t bg=(highlight?GRAY:BLACK)*0x1249u;
    for (uint32_t x=0;x<WORDS;x++) row[x]=(y==48 || y==190)?GRAY*0x1249u:bg;
    text(row,y,10,12,"EXSPARK CORE V0.2.2",WHITE);
    text(row,y,10,34,"SCRIPTS",category==0?WHITE:GRAY);
    text(row,y,92,34,"FEATURES",category==1?WHITE:GRAY);
    text(row,y,174,34,"EXIT",category==2?WHITE:GRAY);
    if (category==2) {
        text(row,y,10,64,"OK/MENU WILL CLOSE THE",WHITE);
        text(row,y,10,78,"EXSPARK CORE GUI NAVIGATOR",WHITE);
    } else {
        struct listing *l=&lists[category];
        text(row,y,10,58,category?"EXSPARK/CORE":"EXSPARK/SCRIPTS",GRAY);
        if (!l->count) text(row,y,10,82,catalog_busy()?"READING CARD...":
            l->error?"CARD READ ERROR":category?"NO FEATURES FOUND":"NO SCRIPTS FOUND",WHITE);
        for (uint32_t i=0;i<PAGE && first+i<l->count;i++) {
            struct item *item=&l->items[first+i];uint32_t top=81+i*16;
            text(row,y,10,top,"[ ]",WHITE);text(row,y,34,top,item->name,WHITE);
            /* A real checkmark fits the five-column character cell. */
            if (item->enabled && y>=top+2 && y<=top+6) {
                static const uint8_t ticks[5]={16,8,5,2,0};
                uint32_t bits=ticks[y-top-2];
                for(uint32_t x=0;x<5;x++) if(bits&(1u<<x)) {
                    pixel(row,32+2*x,WHITE);pixel(row,33+2*x,WHITE);
                }
            }
        }
        if (l->count) {
            char value[3];number(value,selected+1);text(row,y,160,174,value,WHITE);
            text(row,y,172,174,"/",GRAY);number(value,l->count);text(row,y,184,174,value,WHITE);
        }
        if (l->more) text(row,y,10,184,"MORE FILES ON CARD",GRAY);
    }
    text(row,y,10,200,"LEFT/RIGHT - CATEGORY",GRAY);
    text(row,y,10,213,"UP/DOWN - SELECT  OK - TOGGLE",GRAY);
    text(row,y,10,226,"DISPLAY - CLOSE",WHITE);
}
static void invalidate_menu(void) {dirty_row=0;}
static void menu_slice(const struct exs_api *a) {
    uint16_t row[WORDS];
    uint32_t stop=dirty_row+RENDER_ROWS;
    if (stop>240) stop=240;
    for (uint32_t y=dirty_row;y<stop;y++) {
        menu_row(row,y);
        for (uint32_t x=0;x<WORDS;x++) {
            volatile uint16_t *p=a->framebuffer+y*WORDS+x;
            uint16_t value=(uint16_t)(row[x]|(*p&0x8000u));
            if (*p!=value) *p=value;
        }
    }
    dirty_row=stop;
}
uint32_t exspark_main(const struct exs_api *a,uint32_t event) {
    if (event==EXS_BIND) {
        if (a->version==EXS_ABI && a->bytes==sizeof(struct exs_services))
            services=(const struct exs_services *)(const void *)a;
        return 0;
    }
    if (a->version!=EXS_ABI || a->bytes!=sizeof(*a) || a->stride!=184 || a->rows!=240 || a->slots!=460) return 0;
    switch(event) {
    case EXS_INIT: visible=0;category=0;selection[0]=selection[1]=0;started=0;services=0;dirty_row=240;break;
    case EXS_OPEN: close(a);message(a,0);break;
    case EXS_UP:
        if (visible==2) {
            if (category<2 && selection[category]) selection[category]--;
            invalidate_menu();
        } else if (visible) close(a);else message(a,0);
        return 1;
    case EXS_MENU:
        if (visible==1 && services && services->read_sector && services->restore_osd) {
            close(a);category=0;visible=2;
            if (!started) {catalog_init(services->read_sector);started=1;}
            invalidate_menu();return 1;
        }
        if (visible==2) {
            if (category==2) close(a);
            else if (lists[category].count) lists[category].items[selection[category]].enabled^=1u;
            if (visible) invalidate_menu();
            return 1;
        }
        break;
    case EXS_DOWN:
        if (visible!=2) break;
        if (category<2 && selection[category]+1<lists[category].count) selection[category]++;
        invalidate_menu();return 1;
    case EXS_LEFT: case EXS_RIGHT:
        if (visible!=2) break;
        /* V1.4.2 emits EXS_LEFT for the physical RIGHT button,
         * and EXS_RIGHT for LEFT. Adapt the existing private event
         * convention here so the accepted firmware need not change. */
        if (event==EXS_RIGHT) category=category?category-1:2;
        else category=category==2?0:category+1;
        invalidate_menu();return 1;
    case EXS_DISPLAY:
        if (visible) {close(a);return 1;}break;
    case EXS_LEAVE: close(a);break;
    case EXS_IDLE:
        if (visible==2) {
            if (dirty_row<240) menu_slice(a);
            else {
                uint32_t revision=catalog_revision;
                catalog_tick();
                if (revision!=catalog_revision) invalidate_menu();
            }
        }
        else if (visible==1) message(a,0);
        break;
    default:break;
    }
    return 0;
}
