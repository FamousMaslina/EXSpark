/* C-720UZ USER extension. Only the application task calls this interpreter.
 * All card bytes are data. The SPARC code and its pointers are never executed. */
#include "c720.h"
typedef unsigned char u8;
typedef unsigned short u16;
typedef unsigned u32;
enum { WIDTH=128, HEIGHT=52, RAW_OP=1, MENU_OP, SWAP_OP, CLOSE_OP,
       INFO_OP, THEME_OP, WRAP_OP, RECALL_OP, MIRRORS_OP, HOLD_OP };
enum { CHANGE, SAVED, SESSION, FAILED, BUSY };
struct row { u16 op,required; u8 title[12],value[2][10]; };
struct tab { u8 first,count,name[14]; };
struct profile {
    u8 magic[4]; u16 abi; u8 tabs,rows,binding[2][2],brand[5],messages[5][21];
};
struct config { u32 magic,slot,gen,swap; u8 reserved[492]; u32 crc; };
struct memory {
    u32 ready, open, selected, swap, status, active, generation, valid;
    u32 caps, tab, theme, stop, recall, core_cluster;
    u8 pages[8], visible[32], page_count;
    u8 reserved[240-24-41];
    u32 request[32]; /* Olympus adds message, callback and async bookkeeping */
    /* V0.1.1 requested 0xc01224b8 and actually received data at 0xc01224a0.
     * Keep an entire aligned sector separate from request and panel. */
    u8 gap[0xc0122600u-0xc01224b8u];
    union { u8 sector[512]; struct config cfg; } io;
    union { u8 panel[HEIGHT][WIDTH]; u32 words[HEIGHT][WIDTH/4]; };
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
static int program_ok(u32 bytes){
    if(bytes<122 || !equal(P.magic,"GUI2",4) || P.abi!=EXS_HAL_VERSION ||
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
            if(!op || op==MENU_OP || op>HOLD_OP || !r->title[0] ||
               !label(r->title,12) || !label(r->value[0],10) ||
               !label(r->value[1],10))return 0;
            u32 need=op==RAW_OP?H_RAW:op==SWAP_OP?(H_PREFS|H_FLASH):
                     op==MIRRORS_OP?H_PREFS:op==HOLD_OP?H_FLASH:0;
            if((r->required&need)!=need)return 0;
            if((op==SWAP_OP || op==HOLD_OP) && !(M.caps&H_RAW))continue;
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
    u32 count=be32(BUF+8),end=512,off=0,size=0,sum=0;
    if(!equal(BUF,"EXC5",4) || be32(BUF+4)!=M.file_size || count<1 || count>24 ||
       crc(BUF,508)!=be32(BUF+508))return 0;
    for(u32 i=0;i<count;i++){
        const u8 *d=BUF+12+20*i;
        u32 abi=be32(d+4),start=be32(d+8),n=be32(d+12);
        if(!abi || !n || start!=((end+511)&~511u) || start>M.file_size ||
           n>M.file_size-start)return 0;
        end=start+n;
        if(equal(d,"C7UI",4)){
            if(size || abi!=2 || n>sizeof(M.gui.bytes))return 0;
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
    return crc(M.gui.bytes,size)==sum && program_ok(size);
}
static u32 slot(u32 index){
    return find(0,index?"C7201   CFG":"C7200   CFG",2);
}
static int config_ok(u32 index){
    struct config *c=&M.io.cfg;
    return c->magic==0x31503743 && c->slot==index && c->swap<=1 &&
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
            M.swap=M.io.cfg.swap;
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
       M.io.cfg.swap!=M.saved_swap||M.generation==~0u||!sector(c,0,0)||!config_ok(target)||
       M.io.cfg.gen>M.generation)return FAILED;
    M.io.cfg.swap=M.swap;
    M.io.cfg.gen=M.generation+1;
    M.io.cfg.crc=crc(BUF,508);
    if(!sector(c,0,1)||!sector(c,0,0)||!config_ok(target)||
       M.io.cfg.swap!=M.swap||M.io.cfg.gen!=M.generation+1)return FAILED;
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
    unsigned missing=0;
    for(unsigned n=0;n<2;n++){
        volatile u32 *p=(volatile u32 *)plane(n);
        for(unsigned y=0;y<HEIGHT;y++,p+=160/4){
            for(unsigned x=0;x<WIDTH/4;x++){
                u32 actual=p[x], expected=M.words[y][x];
                if(actual==expected)continue;
                missing=1;
                if(!actual){
                    if(restore)p[x]=expected;
                    continue;
                }
                volatile u8 *dst=(volatile u8 *)(p+x);
                for(unsigned j=0;j<4;j++){
                    u8 v=dst[j], want=M.panel[y][4*x+j];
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
    if(!safe || !M.ready){hide();return;}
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
        u32 next=M.line.words[i],old=M.words[y][i],left=a[i],right=b[i];
        if(!compatible(left,old)||!compatible(right,old))return 0;
        if(left!=next && a[i]==left)a[i]=next;
        if(right!=next && b[i]==right)b[i]=next;
        M.words[y][i]=next;
    }
    return 1;
}
static void draw(void){
    M.editing=1;
    if(!M.open){
        /* On a mid-draw conflict hide() can retire exactly the prefix
         * we committed, without treating stale shadow rows as ours. */
        for(unsigned y=0;y<HEIGHT;y++)
            for(unsigned x=0;x<WIDTH/4;x++)M.words[y][x]=0;
        M.open=1;
    }
    u32 raw=(M.caps&H_RAW)?!!hal_raw():0;
    u32 first=((int)M.selected>2)?(int)M.selected-2:0;
    for(u32 y=0;y<HEIGHT;y++){
        u32 line=y<11?0:y<21?1:y<31?2:y<41?3:4;
        u32 j=y-10*line;
        u32 index=first+line-1;
        u32 highlight=line && line<4 && index==M.selected;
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
            }else if(line==4)text(2,bit,P.messages[M.status],ink);
            else if(index<PAGE.count){
                struct row *r=&ITEM(index);
                u32 op=r->op;
                u32 v=op==RAW_OP?raw:op==SWAP_OP||op==HOLD_OP?M.swap:
                    op==THEME_OP?M.theme:op==WRAP_OP?M.stop:op==RECALL_OP?M.recall:
                    op==MIRRORS_OP?(M.valid==3):0;
                text(2,bit,r->title,ink);
                text(74,bit,r->value[v],ink);
            }
        }
        if(y==10||y==40)for(u32 x=1;x<WIDTH-1;x++)M.line.bytes[x]=ink;
        if(line && line<4 && ((line==1 && first) || (line==3 && first+3<PAGE.count)))
            M.line.bytes[127]=ink;
        if(!commit_row(y)){
            M.conflicts++;
            hide();
            M.editing=0;
            return;
        }
    }
    M.editing=0;
}
unsigned exs_input(unsigned gesture,unsigned event){
    if(gesture==3){hide();return 0;}
    if(!gesture && !M.open)return 0;
    if(gesture>2)return 0;
    if(!M.ready && !load()){
        if(gesture==1 && hal_has(H_RAW))hal_toggle_raw();
        return 0;
    }
    /* A wipe after Wait_Event began must not turn a menu key into a
     * stock action. Navigation paints a fresh panel after the edit. */
    if(M.open && panel_pass(0)<0){M.conflicts++;hide();return 0;}
    u32 op=0;
    if(gesture)op=(M.caps&H_RAW)?P.binding[M.swap][gesture-1]:MENU_OP;
    else if(event==0x02000004)op=ITEM(M.selected).op;
    else if(event==0x02000005){
        if(M.selected)M.selected--;
        else if(!M.stop)M.selected=PAGE.count-1;
    }else if(event==0x02000006){
        if(M.selected+1<PAGE.count)M.selected++;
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
    if(op==THEME_OP){M.theme^=1;M.status=SESSION;}
    if(op==WRAP_OP){M.stop^=1;M.status=SESSION;}
    if(op==RECALL_OP){M.recall^=1;M.status=SESSION;}
    if(op==RAW_OP){
        if(!(M.caps&H_RAW) || !hal_toggle_raw())M.status=BUSY;
        if(!was)return 1;
    }
    if(op==SWAP_OP){M.swap^=1;M.status=save();}
    if(was || intact())draw();
    return 1;
}
