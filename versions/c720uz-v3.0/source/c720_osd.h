/* Two bits encode an overlay byte (00, 11 or 66 hex). One indexed
 * load restores a whole 32-bit display word, including transparency. */
extern const u32 osd_lut[256];
static u32 shadow(u32 y,u32 x){return osd_lut[M.panel[y][x]];}
static u32 height(void){return M.aim?58:HEIGHT;}
static volatile u8 *plane(unsigned n){
    return (volatile u8 *)((n?0xc0ff6280:0xc0fec500)+(M.aim?74:32)*160+16);
}
/* Each record describes the measured nonzero bytes of one aligned word.
 * Offsets are relative to the menu, even during WB aiming. Never blanket
 * clear a rectangle or treat arbitrary nonzero AF-area pixels as ours. */
struct af_word { u16 display, cache; u32 ink, mask; };
extern const struct af_word af_words[];
extern const u32 af_count;
static volatile u32 *menu_base(u32 n){
    return (volatile u32 *)((n?0xc0ff6280:0xc0fec500)+32*160+16);
}
static int whole_target(volatile u32 *p){
    for(u32 i=0;i<af_count;i++){
        const struct af_word *w=af_words+i;
        if((p[w->display]&w->mask)!=w->ink)return 0;
    }
    return 1;
}
/* Called on entry, before navigation and repair, and by the native TFT
 * submission guard. When Olympus repaints just the two brackets, blend
 * back the exact shadow. After a wipe leave clean words for fast fill. */
void cover_focus(u32 n){
    volatile u32 *p=menu_base(n);
    if(!whole_target(p))return;
    M.covered[n]=1;
    u32 skip=M.aim?42*32:0;
    for(u32 i=0;i<af_count;i++){
        const struct af_word *w=af_words+i;
        u32 v=p[w->display];
        if((v&w->mask)!=w->ink)continue;
        u32 outside=v&~w->mask;
        u32 wanted=M.open?osd_lut[((u8 *)M.panel)[w->cache-skip]]:0;
        u32 next=outside|(wanted&w->mask);
        if(!outside && (!M.open || !M.editing))next=0;
        if(p[w->display]==v)p[w->display]=next;
    }
}
static void return_focus(void){
    for(u32 n=0;n<2;n++){
        if(!M.covered[n])continue;
        M.covered[n]=0;
        volatile u32 *p=menu_base(n);
        /* A new stock icon at even one target position wins. */
        u32 i;
        for(i=0;i<af_count;i++){
            const struct af_word *w=af_words+i;
            u32 seen=p[w->display]&w->mask;
            if(seen && seen!=w->ink)break;
        }
        if(i!=af_count)continue;
        for(i=0;i<af_count;i++){
            const struct af_word *w=af_words+i;
            u32 v=p[w->display];
            if(!(v&w->mask) && p[w->display]==v)p[w->display]=v|w->ink;
        }
    }
}
static int intact(void){
    cover_focus(0);
    cover_focus(1);
    for(u32 n=0;n<2;n++){
        volatile u32 *p=(volatile u32 *)plane(n);
        for(u32 y=0;y<height();y++,p+=40)
            for(u32 x=0;x<WIDTH/4;x++)
                if(p[x]){return_focus();return 0;}
    }
    return 1;
}
static void hide(void){
    if(!M.open){M.aim=0;return;}
    M.editing=1;
    M.open=0;
    for(u32 n=0;n<2;n++){
        volatile u32 *p=(volatile u32 *)plane(n);
        for(u32 y=0;y<height();y++,p+=40)
            for(u32 x=0;x<WIDTH/4;x++){
                u32 owned=shadow(y,x);
                if(p[x]==owned){p[x]=0;continue;}
                volatile u8 *d=(volatile u8 *)(p+x);
                for(u32 j=0;j<4;j++)if(d[j]==(u8)(owned>>(8*j)))d[j]=0;
            }
    }
    return_focus();
    M.aim=0;
    M.editing=0;
}

static void hide_without_target(void){
    /* Mode exit, raised flash or shutter. Olympus owns the new display. */
    M.covered[0]=M.covered[1]=0;
    hide();
}
