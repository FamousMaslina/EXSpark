/* C-720UZ USER extension. Only the application task calls this interpreter.
 * All card bytes are data. The SPARC code and its pointers are never executed. */
#include "c720.h"
typedef unsigned char u8;
typedef unsigned short u16;
typedef unsigned u32;
enum { WIDTH=128, HEIGHT=100, RAW_OP=1, MENU_OP, SWAP_OP, CLOSE_OP,
       INFO_OP, THEME_OP, WRAP_OP, RECALL_OP, MIRRORS_OP, HOLD_OP, DOUBLE_OP, WB_OP, PAPER_OP, BULB_OP, MF_OP, STEP_OP, MAG_OP, PEAK_OP, COLOR_OP, AREA_OP, DENSITY_OP, ISO_OP, HIGH_OP, JPEG_OP };
enum { CHANGE, SAVED, SESSION, FAILED, BUSY };
struct row { u16 op,required; u8 title[12],value[2][10]; };
struct tab { u8 first,count,name[14]; };
struct profile {
    u8 magic[4]; u16 abi; u8 tabs,rows,binding[2][2],brand[5],messages[5][21];
};
struct config { u32 magic,slot,gen,swap; u32 keys; u8 reserved[488]; u32 crc; };
struct memory {
    u32 ready, open, selected, swap, status, active, generation, valid;
    u32 caps, tab, theme, stop, recall, core_cluster;
    u8 pages[8], visible[32], page_count;
    u32 waiting,released,second;
    volatile u32 aim, serial, override, last, count, previous, sample, stamp;
    u32 wb_mode, retry;
    volatile u32 covered[2]; /* exact target seen on each Olympus plane */
    volatile u32 iso, quality;
    u8 reserved[240-24-44-12-48-8];
    u32 request[32]; /* Olympus adds message, callback and async bookkeeping */
    /* V0.1.1 requested 0xc01224b8 and actually received data at 0xc01224a0.
     * Keep an entire aligned sector separate from request and panel. */
    u8 gap[0xc0122600u-0xc01224b8u];
    union { u8 sector[512]; struct config cfg; } io;
    u8 panel[HEIGHT][WIDTH/4]; /* four palette indices per byte */
    u8 spare[6656-HEIGHT*WIDTH/4]; /* retain the existing USB offsets */
    u32 file_size, slots[2], saved_swap;
    u32 refreshes, repairs, conflicts;
    volatile u32 submissions, prefills, deferred, editing;
    union { u8 bytes[WIDTH]; u32 words[WIDTH/4]; } line;
    union { struct profile program; u8 bytes[1344]; } gui;
};
#define M (*(struct memory *)0xc0122328u)
#define P M.gui.program
#define TABS ((struct tab *)(M.gui.bytes+122))
#define ROWS ((struct row *)(M.gui.bytes+122+16*P.tabs))
#define PAGE TABS[M.pages[M.tab]]
#define ITEM(i) ROWS[M.visible[PAGE.first+(i)]]
#define BUF M.io.sector
#define VOL ((volatile u16 *)0xc0113d3cu)
#define FAT ((volatile u8 *)0xc0124800u)
_Static_assert(__builtin_offsetof(struct memory,waiting)==100,"double tap offset");
_Static_assert(sizeof(M)<=0xc0124800u-0xc0122328u,"USER overflow");
_Static_assert(0xc0122328u+__builtin_offsetof(struct memory,io)==0xc0122600u,"sector alignment");
_Static_assert(__builtin_offsetof(struct memory,open)==4,"wait_event open offset");
_Static_assert(0xc0122328u+__builtin_offsetof(struct memory,refreshes)==0xc0124210u,"diagnostic counters");
_Static_assert(0xc0122328u+__builtin_offsetof(struct memory,panel)==0xc0122800u,"present source");
_Static_assert(0xc0122328u+__builtin_offsetof(struct memory,submissions)==0xc012421cu,"present counters");
_Static_assert(0xc0122328u+__builtin_offsetof(struct memory,editing)==0xc0124228u,"present guard");
_Static_assert(sizeof(P)==122 && sizeof(struct tab)==16 && sizeof(struct row)==36 && sizeof(struct config)==512,"card layouts");
extern u32 service(u32 base,u32 queue,u32 command,u32 *req);
extern const u8 exs_glyphs[][5];

static u32 crc(const u8 *p,u32 n){
    u32 c=~0u;
    while(n--){
        c^=*p++;
        for(u32 j=0;j<8;j++)c=(c>>1)^((0u-(c&1))&0xedb88320u);
    }
    return ~c;
}
static int equal(const u8 *a,const char *b,u32 n){
    while(n--)if(*a++!=(u8)*b++)return 0;
    return 1;
}
static u32 le16(const u8 *b){return b[0]+256u*b[1];}
static u32 be32(const u8 *b){return ((u32)b[0]<<24)|(b[1]<<16)|(b[2]<<8)|b[3];}
#include "c720_storage.h"
static int label(const u8 *s,u32 n){
    while(n--){
        if(!*s)return 1;
        if(*s<32 || *s++>90)return 0;
    }
    return 0;
}
/* Filter before first paint. Never use a card-supplied mask to authorize
 * an operation whose mandatory service is absent. */
static int program_ok(u32 bytes,u32 image){
    if(bytes<122 || !equal(P.magic,"GUI3",4) || P.abi!=EXS_HAL_VERSION ||
       !P.tabs || P.tabs>8 || !P.rows || P.rows>32 ||
       bytes!=122+16*P.tabs+36*P.rows || !label(P.brand,5))return 0;
    for(u32 j=0;j<2;j++)
        if(!((P.binding[j][0]==RAW_OP && P.binding[j][1]==MENU_OP) ||
             (P.binding[j][0]==MENU_OP && P.binding[j][1]==RAW_OP)))return 0;
    if(P.binding[0][0]==P.binding[1][0])return 0;
    for(u32 j=0;j<5;j++)if(!label(P.messages[j],21))return 0;
    u32 at=0,n=0;
    M.page_count=0;
    for(u32 j=0;j<P.tabs;j++){
        struct tab *t=TABS+j;
        if(!t->name[0] || !label(t->name,14) || t->first!=at ||
           !t->count || at+t->count>P.rows)return 0;
        u32 first=n,end=at+t->count;
        for(;at<end;at++){
            struct row *r=ROWS+at;
            u32 op=r->op;
            if(!op || op==MENU_OP || (op>PEAK_OP && (!image || op<ISO_OP || op>JPEG_OP)) || !r->title[0] ||
               !label(r->title,12) || !label(r->value[0],10) ||
               !label(r->value[1],10))return 0;
            u32 need=op>=ISO_OP?H_EXPOSURE:op>=MF_OP?H_AF:op==RAW_OP?H_RAW:op==SWAP_OP||op==DOUBLE_OP?H_FLASH:op==BULB_OP?H_EXPOSURE:op==WB_OP||op==PAPER_OP?H_WB:
                     op==MIRRORS_OP?H_PREFS:op==HOLD_OP?H_FLASH:0;
            if((r->required&need)!=need)return 0;
            if((op==SWAP_OP || op==HOLD_OP || op==DOUBLE_OP) && !(M.caps&H_RAW))continue;
            if((M.caps&r->required)==r->required)M.visible[n++]=at;
        }
        if(n>first){
            t->first=first;
            t->count=n-first;
            M.pages[M.page_count++]=j;
        }
    }
    return at==P.rows && M.page_count;
}

/* Seek by mounted FAT links, never by assuming adjacent clusters. Sector
 * offsets are bounded by the EXC5 file limit and the mounted geometry. */
static u32 link_next(u32 c){
    u32 p=VOL[11]==12?c+(c>>1):c*2;
    u32 v=FAT[p]+256u*FAT[p+1];
    if(VOL[11]==12)v=(v>>((c&1)*4))&4095;
    if(!cluster(v) || v==c || v==M.core_cluster ||
       v>=(VOL[11]==12?0xff0:0xfff0))return 0;
    return v;
}
static int read_program(u32 file){
    u32 legacy=0,focus=0,image=0;
    u32 count=be32(BUF+8),end=512,off=0,size=0,sum=0;
    if(!equal(BUF,"EXC5",4) || be32(BUF+4)!=M.file_size || count<1 || count>24 ||
       crc(BUF,508)!=be32(BUF+508))return 0;
    for(u32 i=0;i<count;i++){
        const u8 *d=BUF+12+20*i;
        u32 abi=be32(d+4),start=be32(d+8),n=be32(d+12);
        if(!abi || !n || start!=((end+511)&~511u) || start>M.file_size ||
           n>M.file_size-start)return 0;
        end=start+n;
        int modern=equal(d,"C7MF",4);
        int iq=equal(d,"C7IQ",4);
        if(iq || modern || equal(d,"C7UI",4)){
            if(abi!=3 || n>sizeof(M.gui.bytes))return 0;
            if(iq){if(image++)return 0;}
            else if(modern){if(focus++)return 0;if(image)continue;}
            else {if(legacy++)return 0;if(focus || image)continue;}
            off=start>>9;size=n;sum=be32(d+16);
        }
    }
    if(!size || end!=M.file_size)return 0;
    M.core_cluster=file;
    u32 c=file,done=0;
    while(done<size){
        while(off>=VOL[1]){
            off-=VOL[1];
            c=link_next(c);
            if(!c)return 0;
        }
        if(!sector(c,off++,0))return 0;
        for(u32 j=0;j<512 && done<size;j++)M.gui.bytes[done++]=BUF[j];
    }
    M.core_cluster=c; /* Also exclude the last UI cluster from mirror writes. */
    return crc(M.gui.bytes,size)==sum && program_ok(size,image);
}
static u32 slot(u32 index){
    return find(0,index?"C7201   CFG":"C7200   CFG",2);
}
/* Keep the C7P1 legacy swap field readable by V0.2. Only a marked,
 * validated extension can change the three independent bindings. */
enum { NONE, KEY_RAW, KEY_MENU, KEY_ISO, KEY_PAIR };
static int keys_ok(u32 keys){
    return !keys || ((keys&0xfffff000u)==0x4b330000u &&
        (keys&15)<=KEY_PAIR && ((keys>>4)&15)<=KEY_PAIR && ((keys>>8)&15)<=KEY_PAIR);
}
static u32 loaded_keys(void){
    return M.io.cfg.keys?M.io.cfg.keys:M.io.cfg.swap;
}
static u32 bindings(void){
    if(M.swap>1)return M.swap&4095;
    return P.binding[M.swap][0]+(P.binding[M.swap][1]<<8);
}
static u32 key(u32 shift){return (bindings()>>shift)&15;}
static u32 change_key(u32 shift){
    u32 k=key(shift);
    u32 map=(bindings()&~(15u<<shift))|((k==KEY_PAIR?0:k+1)<<shift);
    return map==0x201?0:map==0x102?1:0x4b330000u|map;
}
static int config_ok(u32 index){
    struct config *c=&M.io.cfg;
    return c->magic==0x31503743 && c->slot==index && c->swap<=1 && keys_ok(c->keys) &&
        crc(BUF,508)==c->crc;
}
static int load(void){
    if(!valid_volume())return 0;
    u32 folder=find(0,"EXSPARK    ",0);
    if(!folder)return 0;
    u32 dir=find(folder,"CORE       ",0);
    if(!dir)return 0;
    u32 file=find(dir,"CORE    BIN",1);
    if(!file || file==folder || !sector(file,0,0))return 0;
    M.caps=hal_caps();
    if((M.caps&(H_OSD|H_FLASH))!=(H_OSD|H_FLASH) || !read_program(file))return 0;
    M.valid=M.swap=M.generation=0;
    if(M.caps&H_PREFS)for(u32 i=0;i<2;i++){
        u32 c=slot(i);
        if(!c||c==file||c==M.core_cluster||c==folder||c==dir||!sector(c,0,0)||!config_ok(i))continue;
        M.slots[i]=c;
        if(!M.valid || M.io.cfg.gen>M.generation){
            M.swap=loaded_keys();
            M.active=i;
            M.generation=M.io.cfg.gen;
        }
        M.valid|=1u<<i;
    }
    M.saved_swap=M.swap;
    M.ready=1;
    return 1;
}
static unsigned save(void){
    if(M.valid!=3)return SESSION;
    u32 target=1-M.active;
    u32 c=slot(target);
    u32 a=slot(M.active);
    if(!a||!c||a==c||a!=M.slots[M.active]||c!=M.slots[target]||
       !sector(a,0,0)||!config_ok(M.active)||M.io.cfg.gen!=M.generation||
       loaded_keys()!=M.saved_swap||M.generation==~0u||!sector(c,0,0)||!config_ok(target)||
       M.io.cfg.gen>M.generation)return FAILED;
    M.io.cfg.swap=(key(0)==KEY_MENU);
    M.io.cfg.keys=M.swap>1?M.swap:0;
    M.io.cfg.gen=M.generation+1;
    M.io.cfg.crc=crc(BUF,508);
    if(!sector(c,0,1)||!sector(c,0,0)||!config_ok(target)||
       loaded_keys()!=M.swap||M.io.cfg.gen!=M.generation+1)return FAILED;
    M.active=target;
    M.saved_swap=M.swap;
    M.generation++;
    return SAVED;
}

#include "c720_osd.h"
/* The camera clears live overlays independently. A zero is recoverable.
 * A nonzero byte different from the last panel belongs to Olympus.
 * Check both planes before restoring. Recheck each word before writing.
 * Even a partial clear can straddle word and scanline boundaries. */
static int panel_pass(unsigned restore){
    cover_focus(0);
    cover_focus(1);
    unsigned missing=0;
    for(unsigned n=0;n<2;n++){
        volatile u32 *p=(volatile u32 *)plane(n);
        for(unsigned y=0;y<height();y++,p+=160/4){
            for(unsigned x=0;x<WIDTH/4;x++){
                u32 actual=p[x], expected=shadow(y,x);
                if(actual==expected)continue;
                missing=1;
                if(!actual){
                    if(restore)p[x]=expected;
                    continue;
                }
                volatile u8 *dst=(volatile u8 *)(p+x);
                for(unsigned j=0;j<4;j++){
                    u8 v=dst[j], want=expected>>(8*j);
                    if(v && v!=want)return -1;
                    if(restore && !v)dst[j]=want;
                }
            }
        }
    }
    return missing;
}
void exs_redraw(unsigned safe){
    if(!M.open || M.editing)return;
    if(!safe || !M.ready){hide_without_target();return;}
    M.refreshes++;
    int dirty=panel_pass(0);
    if(!dirty)return;
    if(dirty<0 || panel_pass(1)<0){
        M.conflicts++;
        hide();
        return;
    }
    M.repairs++;
}

/* Build one scanline privately. Never clear a visible panel just to move
 * the cursor, update a value or show a save result. */
static void text(u32 x,u32 bit,const u8 *s,u8 ink){
    while(*s && x+5<=WIDTH){
        const u8 *glyph=exs_glyphs[*s++-32];
        for(u32 j=0;j<5;j++)if(glyph[j]&bit)M.line.bytes[x+j]=ink;
        x+=6;
    }
}
static int compatible(u32 seen,u32 old){
    if(!seen || seen==old)return 1;
    for(unsigned j=0;j<4;j++){
        u32 v=(seen>>(8*j))&255;
        if(v && v!=((old>>(8*j))&255))return 0;
    }
    return 1;
}
static int commit_row(u32 y){
    volatile u32 *a=(volatile u32 *)(plane(0)+160*y);
    volatile u32 *b=(volatile u32 *)(plane(1)+160*y);
    for(u32 i=0;i<WIDTH/4;i++){
        u32 next=M.line.words[i],old=shadow(y,i),left=a[i],right=b[i];
        if(!compatible(left,old)||!compatible(right,old))return 0;
        if(left!=next && a[i]==left)a[i]=next;
        if(right!=next && b[i]==right)b[i]=next;
        M.panel[y][i]=((next&0x03030303u)*0x01041040u)>>24;
    }
    return 1;
}
#define STATE ((volatile u32 *)0xc01222a8u)
#define CLOCK (*(volatile u32 *)0x20000464u)
_Static_assert(__builtin_offsetof(struct memory,aim)==112,"paper OSD");
_Static_assert(__builtin_offsetof(struct memory,serial)==116,"WB callback");
#include "wb.h"
#include "mf.h"
#include "mf_display.h"
#include "image.h"
static const u8 names[5][10]={"NONE","RAW","EXSGUI","ISO","RAW+JPEG"};
static u32 shift_of(u32 op){return op==SWAP_OP?0:op==DOUBLE_OP?4:8;}
static int is_key(u32 op){return op==SWAP_OP || op==DOUBLE_OP || op==HOLD_OP;}
/* Only extend a complete MF tab. Keep validation, row limits and
 * the shared card program unchanged. No new card opcode is accepted. */
static const struct row extra_mf[3]={
    {.op=COLOR_OP,.required=H_AF,.title="COLOR"},
    {.op=AREA_OP,.required=H_AF,.title="AREA"},
    {.op=DENSITY_OP,.required=H_AF,.title="DENSITY"}
};
static int full_mf(void){
    return PAGE.count==5 && ITEM(0).op==MF_OP && ITEM(1).op==STEP_OP &&
        ITEM(2).op==MAG_OP && ITEM(3).op==PEAK_OP && ITEM(4).op==CLOSE_OP;
}
static u32 row_count(void){return full_mf()?8:PAGE.count;}
static const struct row *shown_row(u32 index){
    if(index>=4 && full_mf()){
        if(index<7)return &extra_mf[index-4];
        index=4;
    }
    return &ITEM(index);
}
static void draw(void){
    M.editing=1;
    if(!M.open){
        /* On a mid-draw conflict hide() can retire exactly the prefix
         * we committed, without treating stale shadow rows as ours. */
        for(unsigned y=0;y<height();y++)
            for(unsigned x=0;x<WIDTH/4;x++)M.panel[y][x]=0;
        M.open=1;
    }
    u32 raw=(M.caps&H_RAW)?!!hal_raw():0;
    u32 count=row_count();
    u32 image=count==4 && shown_row(0)->op==ISO_OP && shown_row(1)->op==HIGH_OP &&
        shown_row(2)->op==JPEG_OP && shown_row(3)->op==CLOSE_OP;
    u32 record=image?tag_at(0x8141,0):0;
    u32 first=((int)M.selected>7)?(int)M.selected-7:0;
    for(u32 y=0;y<height();y++){
        u32 line=y<11?0:y<21?1:y<31?2:y<41?3:y<51?4:y<61?5:y<71?6:y<81?7:y<91?8:9;
        u32 j=y-10*line;
        u32 index=first+line-1;
        u32 highlight=line && line<9 && index==M.selected;
        u8 ink=(highlight^M.theme)?0x11:0x66;
        u32 bg=ink==0x11?0x66666666:0x11111111;
        for(u32 x=0;x<WIDTH/4;x++)M.line.words[x]=bg;
        if(j>=2 && j<9){
            u32 bit=1u<<(j-2);
            if(!line){
                text(2,bit,P.brand,ink);
                text(32,bit,PAGE.name,ink);
                for(u32 k=0;k<M.page_count;k++)
                    if(k==M.tab || j==5)M.line.bytes[111+2*k]=ink;
            }else if(line==9){
                const u8 *msg=P.messages[M.status];
                if(image)msg=(const u8 *)"OK CHANGE   L/R TABS";
                text(2,bit,msg,ink);
            }
            else if(image && line==6){
                text(2,bit,(const u8 *)"JPEG",ink);
                text(74,bit,(const u8 *)(record==1?"HQ":record==2?"SHQ":"OTHER"),ink);
            }else if(image && line==7){
                text(2,bit,(const u8 *)"SMALL",ink);
                text(100,bit,(const u8 *)"FINE",ink);
                for(u32 k=0;k<4;k++){
                    u32 len=M.quality==k+1?12:2;
                    if(j==5 || M.quality==k+1)
                        for(u32 x=0;x<len;x++)M.line.bytes[35+16*k+x]=ink;
                }
            }else if(image && line==8){
                text(2,bit,(const u8 *)(record==1 || record==2?
                     "SINGLE SHOT ONLY":"SELECT HQ OR SHQ"),ink);
            }else if(index<count){
                const struct row *r=shown_row(index);
                u32 op=r->op;
                u32 v=op==RAW_OP?raw:
                    op==THEME_OP?M.theme:op==WRAP_OP?M.stop:op==RECALL_OP?M.recall:
                    op==MIRRORS_OP?(M.valid==3):0;
                text(2,bit,r->title,ink);
                const u8 *value=r->value[v];
                if(is_key(op))value=names[key(shift_of(op))];
                if(op==RAW_OP && raw && STATE[25])value=names[KEY_PAIR];
                if(op==BULB_OP)value=r->value[!!STATE[29]];
                if(op==MF_OP)value=r->value[F.enabled];
                if(op==STEP_OP)value=r->value[F.coarse];
                if(op==MAG_OP)value=scales[F.mag];
                if(op==PEAK_OP)value=peaks[F.peak];
                if(op==COLOR_OP)value=colors[F.color];
                if(op==AREA_OP)value=areas[F.area];
                if(op==DENSITY_OP)value=densities[F.density];
                if(op==WB_OP)value=kelvin[M.wb_mode];
                if(op==ISO_OP)value=iso_labels[M.iso];
                if(op==HIGH_OP)value=r->value[M.iso==14];
                if(op==JPEG_OP)value=jpeg_labels[M.quality];
                text(74,bit,value,ink);
            }
        }
        if(y==10||y==90)for(u32 x=1;x<WIDTH-1;x++)M.line.bytes[x]=ink;
        if(line && line<9 && ((line==1 && first) || (line==8 && first+8<count)))
            M.line.bytes[127]=ink;
        if(M.aim){
            for(u32 x=0;x<WIDTH;x++)M.line.bytes[x]=0;
            if(y>=23 && y<=39){
                for(u32 x=53;x<=69;x++)
                    if(x==61 || y==31)M.line.bytes[x]=0x66;
                    else if(x==60 || x==62 || y==30 || y==32)M.line.bytes[x]=0x11;
            }
            if(y<10 || y>=50){
                for(u32 x=0;x<WIDTH;x++)M.line.bytes[x]=0x11;
                u32 j=y<10?y:y-49;
                if(j>=1 && j<=7)text(4,1u<<(j-1),(const u8 *)(y>=50?"OK LOCK    LEFT BACK":
                    M.retry?"AUTO WB  TRY AGAIN":"FILL W/ WHITE PAPER"),0x66);
            }
        }
        if(!commit_row(y)){
            M.conflicts++;
            hide();
            M.editing=0;
            return;
        }
    }
    M.editing=0;
}
static int set_mode(u32 enable,u32 pair){
    if(STATE[1])return 0;
    /* Remove the exact existing badge before changing its bitmap. */
    if(hal_raw() && !raw_set(0))return 0;
    STATE[25]=enable && pair;
    return !enable || raw_set(1);
}
unsigned exs_input(unsigned gesture,unsigned event){
    if(gesture==3){M.waiting=M.second=0;hide_without_target();return 0;}
    if(!gesture && !M.open)return 0;
    if(gesture>6)return 0;
    if(!M.ready && !load()){
        if(gesture==1 && hal_has(H_RAW))hal_toggle_raw();
        return 0;
    }
    /* A wipe after Wait_Event began must not turn a menu key into a
     * stock action. Navigation paints a fresh panel after the edit. */
    if(M.open && panel_pass(0)<0){M.conflicts++;hide();return 0;}
    u32 op=0;
    if(M.aim){
        if(!gesture && event==0x02000004){
            if(!lock_wb()){M.retry=1;draw();return 1;}
        }else if(!gesture && event!=0x02000007)return 1;
        hide();
        if(intact()){M.status=SESSION;draw();}
        return 1;
    }
    if(gesture){
        /* 1 release, 2 hold, 4 pending single, 5 double, 6 rescue. */
        if(gesture==1 && M.second)gesture=5;
        M.waiting=M.second=0;
        if(gesture==1 && key(4) && (M.caps&H_RAW)){
            M.released=CLOCK;
            M.waiting=1;
            return 1;
        }
        if(gesture==2 && key(0)!=KEY_MENU && key(4)!=KEY_MENU && key(8)!=KEY_MENU){
            if(CLOCK-STATE[18]>=3*TIMER_HZ)gesture=6;
            else if(event==0x02000103 && !(*(volatile u8 *)0xc00c5577u&32))return 2;
        }
        op=gesture==6 || !(M.caps&H_RAW)?KEY_MENU:key(gesture==2?8:gesture==5?4:0);
        if(op==NONE)return 1;
        if(op==KEY_ISO){M.iso=0;hide();STATE[24]=1;return 1;}
        if(op==KEY_PAIR || op==KEY_RAW){
            unsigned pair=op==KEY_PAIR;
            unsigned enable=!hal_raw() || STATE[25]!=pair;
            M.status=set_mode(enable,pair)?CHANGE:BUSY;
            if(M.open)draw();
            return 1;
        }
    }
    else if(event==0x02000004)op=shown_row(M.selected)->op;
    else if(event==0x02000005){
        if(M.selected)M.selected--;
        else if(!M.stop)M.selected=row_count()-1;
    }else if(event==0x02000006){
        if(M.selected+1<row_count())M.selected++;
        else if(!M.stop)M.selected=0;
    }else if(event==0x02000007 || event==0x02000008){
        if(event==0x02000007)M.tab=M.tab?M.tab-1:M.page_count-1;
        else M.tab=M.tab+1==M.page_count?0:M.tab+1;
        M.selected=0;
    }else return 0;
    u32 was=M.open;
    M.status=CHANGE;
    if(op==CLOSE_OP || (op==MENU_OP && was)){hide();return 1;}
    if(op==MENU_OP && !M.recall)M.tab=M.selected=0;
    if(op==ISO_OP){M.iso=M.iso>=13?0:M.iso+1;M.status=SESSION;}
    if(op==HIGH_OP){M.iso=M.iso==14?0:14;M.status=SESSION;}
    if(op==JPEG_OP){M.quality=M.quality>=4?0:M.quality+1;M.status=SESSION;}
    if(op==THEME_OP){M.theme^=1;M.status=SESSION;}
    if(op==WRAP_OP){M.stop^=1;M.status=SESSION;}
    if(op==RECALL_OP){M.recall^=1;M.status=SESSION;}
    if(op==RAW_OP){
        unsigned raw=hal_raw(), pair=STATE[25];
        if(!(M.caps&H_RAW) || !set_mode(!raw || !pair,raw && !pair))M.status=BUSY;
        if(!was)return 1;
    }
    if(op>=MF_OP && op<=DENSITY_OP){
        retire();clear_marks();
        if(op==MF_OP)F.enabled^=1;
        if(op==STEP_OP)F.coarse^=1;
        if(op==MAG_OP)F.mag=(F.mag+1)&3;
        if(op==PEAK_OP)F.peak=F.peak==2?0:F.peak+1;
        if(op==COLOR_OP)F.color^=1;
        if(op==AREA_OP)F.area=F.area==2?0:F.area+1;
        if(op==DENSITY_OP)F.density=F.density==4?0:F.density+1;
        M.status=SESSION;
    }
    if(op==WB_OP){M.status=choose_wb()?SESSION:BUSY;}
    if(op==PAPER_OP){
        hide();
        M.last=M.serial;M.count=0;M.retry=0;M.aim=1;
        if(!intact()){M.aim=0;return 1;}
    }
    if(op==BULB_OP){STATE[29]^=1;paint();M.status=SESSION;}
    if(is_key(op)){M.swap=change_key(shift_of(op));M.status=save();}
    if(was || intact())draw();
    return 1;
}

/* Called in rec_idle only, after dial, shutter and head validation. */
void pending_tap(u32 press){
    if(!M.waiting)return;
    if(CLOCK-M.released>=(TIMER_HZ/100)*35)exs_input(4,0);
    else if(press){M.waiting=0;M.second=1;}
}
