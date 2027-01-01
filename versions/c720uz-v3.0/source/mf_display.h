/* Cache desired ink separately from the bytes each plane accepted. A native
 * warning can block a mark on just one plane. Repairs touch transparent bytes
 * or our own last value only. Each row has one 32-bit mask or two 20-bit masks. */
static volatile u8 *mf_plane(u32 n){
    return (volatile u8 *)(n?0xc0ff6280u:0xc0fec500u);
}
static int visible(void){
    return F.enabled && (F.active || F.notice) && !M.open && !M.editing &&
        ACTIVE==1 && !STOPPING && !STATE[1] && !F.hold && F.dial==DIAL &&
        (CONTACT&0x02003000u)==0x02003000u && (!F.active || geometry());
}
#include "density.h"
static u32 blend(u32 n,u32 erase){
    volatile u8 *base=mf_plane(n);
    u32 changes=0;
    for(u32 y=0;y<7;y++){
        volatile u32 *row=(volatile u32 *)(base+(38+y)*160+24);
        for(u32 x=0;x<27;x++){
            u32 seen=row[x],old=osd_lut[F.hud[n][y][x]],next=erase?0:osd_lut[F.line[y][x]];
            if(seen==old && old==next)continue;
            if((!seen || seen==old) && row[x]==seen){
                row[x]=next;
                F.hud[n][y][x]=erase?0:F.line[y][x];
                changes++;
                continue;
            }
            /* A partial clear or conflict can split a word. */
            volatile u8 *dst=(volatile u8 *)(row+x);
            u32 kept=0;
            for(u32 j=0;j<4;j++){
                u32 shift=j*8,v=dst[j],ink=(next>>shift)&255;
                if(v && v!=((old>>shift)&255))continue;
                if(dst[j]!=v)continue;
                if(v!=ink){dst[j]=ink;changes++;}
                kept|=ink<<shift;
            }
            F.hud[n][y][x]=((kept&0x03030303u)*0x01041040u)>>24;
        }
    }
    if(F.paint_density)return changes;
    u32 area=F.paint_area,pen=F.paint_color?0x22:0x66;
    u32 total=area==2?70:area?48:24;
    u32 dx=area==2?4:area?3:1;
    for(u32 y=0;y<total;y++){
        u32 old=F.edges[n][y],next=erase?0:F.mask[y],both=old|next;
        if(!both)continue;
        u32 line=area?(area==2?3:36)+6*(y>>1):81+2*y;
        u32 start=area?(area==2?2:21)+20*dx*(y&1):64;
        volatile u8 *row=base+line*160+start;
        u32 kept=0;
        for(u32 x=0;both;x++,both>>=1){
            if(!(both&1))continue;
            u32 bit=1u<<x,offset=x*dx,v=row[offset],ink=(next&bit)?pen:0;
            if(v && (!(old&bit) || v!=pen))continue;
            if(row[offset]!=v)continue;
            if(v!=ink){row[offset]=ink;changes++;}
            if(ink)kept|=bit;
        }
        F.edges[n][y]=kept;
    }
    return changes;
}
static void erase_focus(void){
    if(F.dirty){blend(0,1);blend(1,1);}
    if(F.paint_density)dense_repair(0,1);
    else for(u32 y=0;y<70;y++)F.mask[y]=0;
    F.late=F.cursor=F.tally=0;
    F.dirty=F.drawn=F.last_scan=F.clearing=0;
}
static void clear_marks(void){
    if(F.painting){F.clearing=1;return;}
    if(!F.dirty)return;
    F.painting=1;
    erase_focus();
    F.painting=0;
}
/* Only the preview owner may change layout or retire the cache. During
 * sampling (painting == 2) the TFT task can consume the published mask.
 * No wait for the preview task and no recursion into luma processing. */
static void repair_plane(u32 n){
    u32 count=blend(n,0);
    if(F.paint_density)count+=dense_repair(n,0);
    if(count)F.repairs++;
}
static void finish_paint(void){
    if(F.clearing || !visible())erase_focus();
    else if(F.late){
        u32 pending=F.late;
        F.late=0;
        if(pending&1)repair_plane(0);
        if(pending&2)repair_plane(1);
        if(F.clearing || !visible())erase_focus();
    }
    F.painting=0;
    if(F.clearing)clear_marks();
}
/* Half-press overlay. Show the real worker path or PRESET only. */
extern const u32 af_labels[5][42];
static void show_activity(u32 n){
    u32 old=M.badge[n],next=M.activity;
    if(!M.indicator || !M.ready || M.open || M.editing || !next || next>4 ||
       F.dirty || F.painting || STATE[1] || STAGE>6 || ACTIVE!=1 || STOPPING ||
       DIAL<1 || DIAL>6 || (CONTACT&0x3000u)!=0x2000u ||
       U16(0xc00c73ecu)!=(next==4?5:3))next=0;
    if(old>4)old=0;
    if(!old && !next)return;
    /* Require a transparent rectangle or exact owned ink. On a warning
     * withdraw remaining owned pixels on this plane. */
    volatile u32 *base=(volatile u32 *)(mf_plane(n)+140*160+24);
    u32 i=0;
    for(u32 y=0;y<7;y++)for(u32 x=0;x<6;x++,i++){
        u32 v=base[y*40+x];
        if(v && v!=af_labels[old][i])next=0;
    }
    i=0;
    for(u32 y=0;y<7;y++)for(u32 x=0;x<6;x++,i++){
        volatile u32 *p=base+y*40+x;
        u32 v=*p,prev=af_labels[old][i],ink=af_labels[next][i];
        if(v==ink)continue;
        if(!v || v==prev){if(*p==v)*p=ink;}
        else if(old && !next){
            volatile u8 *q=(volatile u8 *)p;
            for(u32 k=0;k<4;k++)if(q[k]==((prev>>(k*8))&255))q[k]=0;
        }
    }
    M.badge[n]=next;
}
void mf_present(u32 selector){
    if((selector==0x501 || selector==0x502) && (M.indicator || M.badge[0] || M.badge[1]))
        show_activity(selector-0x501);
    if(selector<0x501 || selector>0x502 || !F.dirty)return;
    if(!visible()){clear_marks();return;}
    u32 n=selector-0x501;
    F.presents++;
    if(F.painting==2 && !F.clearing){
        F.interrupts++;
        repair_plane(n);
        return;
    }
    if(F.painting){
        if(!F.clearing){F.late|=1u<<n;F.deferred++;}
        return;
    }
    F.painting=1;
    repair_plane(n);
    finish_paint();
}
static const u8 messages[][19]={
    "MF 0000 F 1.5X P0","MF SESSION SAVED","MF LIMIT","AF FIRST","MF ERROR RESTART","MF MOVING","MF UNAVAILABLE"
};
static void hud(void){
    u32 status=F.notice;
    u32 num=F.position;
    for(u32 i=0;i<18;i++){
        u32 ch=messages[status][i];
        if(!status && i>=3 && i<=6){
            u32 step=i==3?1000:i==4?100:i==5?10:1;
            while(num>=step && ch<'9'){num-=step;ch++;}
        }
        if(!status){
            if(i==8 && F.coarse)ch='C';
            if(i>=10 && i<14){
                ch=scales[F.mag][i-10];
                if(!ch)ch=' ';
            }
            if(i==16)ch+=F.peak;
            if(i==17 && F.peak)ch=areas[F.area][0];
        }
        for(u32 x=0;x<6;x++){
            u32 bits=ch && x<5?exs_glyphs[ch-32][x]:0;
            for(u32 y=0;y<7;y++){
                u32 col=i*6+x;
                u32 ink=!ch?0:(bits&(1u<<y))?0x66:0x11;
                u32 shift=(col&3)*2;
                volatile u8 *b=&F.line[y][col>>2];
                *b=(*b&~(3u<<shift))|((ink&3)<<shift);
            }
        }
    }
}
static u32 jump_energy(int a,int b){int d=a-b;return d*d;}
/* Sample a cross in each wider cell. Comparing adjacent four-sample
 * increments catches an edge between grid centers without turning a
 * gradual gradient into a strong edge. Endpoints share a boundary.
 * Clamp the final row/column of the 640 x 420 source. */
static int wide_edge(volatile u8 *s,u32 line,u32 col,u32 area,u32 threshold){
    int a=s[-4],b=s[0],c=s[4];
    if(jump_energy(a,b)>threshold || jump_energy(b,c)>threshold ||
       (area==2 && jump_energy(s[-8],a)>threshold) ||
       jump_energy(c,s[col==158?7:8])>threshold)return 1;
    int top=s[-1280],bottom=s[1280];
    return jump_energy(top,bottom)>threshold ||
        jump_energy(s[-3840],top)>threshold ||
        jump_energy(bottom,s[line==207?3200:3840])>threshold;
}
static void edges(u32 selector){
    volatile u8 *src=(volatile u8 *)(selector==0x401?0xc0eb1500u:0xc0f4ed00u);
    u32 threshold=F.peak==1?36*36:20*20,marks=0;
    /* Low retains the B2 crop. Medium samples 240x144 centered.
     * High spans 320x210. Coordinates are OSD byte columns and rows.
     * The luma baseline stays four samples to reject gradual ramps. */
    u32 area=F.paint_area,total=area==2?70:area?48:24;
    u32 dx=area==2?4:area?3:1,columns=area?20:32;
    u32 badge=STATE[0] || STATE[29];
    for(u32 y=0;y<total;y++){
        if(!F.active || M.open || STOPPING || (CONTACT&0x3000u)!=0x3000u)return;
        u32 bits=0;
        u32 line=area?(area==2?3:36)+6*(y>>1):81+2*y;
        u32 start=area?(area==2?2:21)+20*dx*(y&1):64;
        volatile u8 *s=src+line*1280+start*4;
        for(u32 x=0;x<columns;x++,s+=4*dx){
            u32 col=start+x*dx;
            if((line>=38 && line<=44 && col>=24 && col<132) ||
               (badge && line>=132 && line<150 && col>=52 && col<108))continue;
            u32 mark;
            if(area)mark=wide_edge(s,line,col,area,threshold);
            else{
                int a=s[0];
                mark=jump_energy(s[4],a)+jump_energy(s[2560],a)>threshold;
            }
            marks+=mark;
            bits|=mark<<x;
        }
        F.mask[y]=bits;
    }
    F.scans++;F.marks=marks;F.last_scan=CLOCK;
}
/* Zero reply in 76c60, before handing this selector to the display.
 * No pointer retained. C05 is dynamic and gets no luma reads. */
void mf_frame(u32 selector){
    if(!F.enabled || F.painting)return;
    F.frame++;F.selector=selector;
    if(F.active && !geometry())retire();
    if(!visible()){clear_marks();return;}
    if(F.notice==STORED && CLOCK-F.notice_time>=TIMER_HZ*2)F.notice=NORMAL;
    u32 now=CLOCK,signature=1+F.notice+(F.position<<4);
    u32 scan=F.active && F.peak && (F.cursor || !F.last_scan || now-F.last_scan>=TIMER_HZ/2) &&
        (selector==0x401 || selector==0x402) && U16(0xc00c8e90u)==640 &&
        U16(0xc00c8e92u)==420 && U16(0xc00c8ea6u)==selector;
    F.painting=1;
    /* Erase through the old layout and ink before reusing its masks. */
    if(F.dirty && (F.paint_area!=F.area || F.paint_color!=F.color || F.paint_density!=F.density))erase_focus();
    F.paint_area=F.area;
    if(F.paint_density!=F.density && F.density){
        for(u32 i=0;i<2628;i++)F.contour[i]=0;
    }
    F.paint_density=F.density;
    F.paint_color=F.color;
    if(F.drawn!=signature){hud();F.drawn=signature;}
    F.dirty=1;
    if(scan){
        F.painting=2;
        if(F.paint_density)dense_scan(selector);
        else edges(selector);
        F.painting=1;
    }
    if(!F.clearing && visible()){
        blend(0,0);
        blend(1,0);
    }
    finish_paint();
}
