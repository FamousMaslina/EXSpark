/* Each bit covers one two-pixel wide segment of 1..7 scanlines.
 * Take it only when the entire segment is blank on BOTH planes.
 * An occupied byte blocks admission, even if it matches our ink. */
struct dense_row {u8 flags,y,band;};
struct dense_range {u16 first,count;};
extern const struct dense_range dense_index[];
extern const struct dense_row dense_rows[];
extern const u32 dense_mask[];
static const struct dense_range *region(void){
    return dense_index+4*F.paint_area+F.paint_density-1;
}
static u32 dense_pen(void){return F.paint_color?0x22222222u:0x66666666u;}
/* 0x01 per zero byte. The independent 7-bit adds cannot carry. */
static u32 blank(u32 word){
    return (~(((word&0x7f7f7f7fu)+0x7f7f7f7fu)|word)&0x80808080u)>>7;
}
static void apply_ink(volatile u32 *dst,u32 old,u32 want,u32 pen){
    u32 value=*dst;
    if(value==want)return;
    u32 next=want;
    if(value && value!=old){
        u32 ours=(blank(value)|(blank(value^pen)&~blank(old)))*255u;
        next=(value&~ours)|(want&ours);
    }
    if(value!=next && *dst==value)*dst=next;
}
static u32 dense_commit(u32 addr,u32 h,u32 prev,u32 bits,u32 pen){
    volatile u32 *a=(volatile u32 *)(0xc0fec500u+addr);
    volatile u32 *b=(volatile u32 *)(0xc0ff6280u+addr);
    if(bits&~prev){
        u32 busy=0;
        for(u32 j=0;j<h;j++)busy|=a[j*40]|b[j*40];
        if(busy)bits&=prev|((blank(busy)*0x01020408u)>>24);
    }
    u32 was=dense_mask[prev]&pen,ink=dense_mask[bits]&pen;
    if(was || ink){
        for(u32 j=0;j<h;j++){
            apply_ink(a+j*40,was,ink,pen);
            apply_ink(b+j*40,was,ink,pen);
        }
    }
    return bits;
}
/* Cached repairs consume no preview pixels. On retirement drop a block
 * only after clearing the owned bytes on both planes. */
static u32 dense_repair(u32 plane_id,u32 erase){
    const struct dense_range *r=region();
    u32 pen=dense_pen(),changes=0;
    u32 offset_cache=0;
    for(u32 i=0;i<r->count;i++){
        const struct dense_row *row=dense_rows+r->first+i;
        volatile u8 *mask=F.contour+offset_cache;
        offset_cache+=(row->band&31);
        for(u32 j=0;j<(row->band&31);j++){
            u32 v=mask[j];
            if(!v)continue;
            /* Eight adjacent marks in a dense texture. Retire a full
             * pair of display words without visiting each nibble. */
            if(erase && v==255){
                u32 offset=row->y*160+(row->flags&252)+j*8;
                volatile u32 *a=(volatile u32 *)(mf_plane(0)+offset);
                volatile u32 *b=(volatile u32 *)(mf_plane(1)+offset);
                for(u32 z=0;z<(row->band>>5);z++,a+=40,b+=40){
                    if(a[0]==pen)a[0]=0;else apply_ink(a,pen,0,pen);
                    if(a[1]==pen)a[1]=0;else apply_ink(a+1,pen,0,pen);
                    if(b[0]==pen)b[0]=0;else apply_ink(b,pen,0,pen);
                    if(b[1]==pen)b[1]=0;else apply_ink(b+1,pen,0,pen);
                }
                mask[j]=0;
                continue;
            }
            for(u32 k=0;k<2;k++,v>>=4){
                u32 bits=v&15;
                if(!bits)continue;
                u32 offset=row->y*160+(row->flags&252)+j*8+k*4;
                if(erase)dense_commit(offset,(row->band>>5),bits,0,pen);
                else{
                    volatile u32 *p=(volatile u32 *)(mf_plane(plane_id)+offset);
                    u32 ink=dense_mask[bits]&pen;
                    for(u32 y=0;y<(row->band>>5);y++,p+=40){
                        u32 seen=*p;
                        if(!seen){if(!*p){*p=ink;changes++;}continue;}
                        if((seen&dense_mask[bits])==ink)continue;
                        u32 missing=blank(seen)*255&ink;
                        if(missing && *p==seen){*p=seen|missing;changes++;}
                    }
                }
            }
            if(erase)mask[j]=0;
        }
    }
    return changes;
}
static void sample_line(const struct dense_row *r,volatile u8 *src,u32 threshold,u8 *out){
    u32 x0=(r->flags&252);
    u32 top=r->y*1280;
    u32 bottom=top+1280*(r->band>>5);
    if(bottom>=268800)bottom=268160;
    volatile u8 *mid=src+top+640*(r->band>>5);
    u32 span=(r->band>>5);
    /* Do not mistake a gradual ramp across a tall cell for a sharp
     * boundary. Never differentiate over more than four luma rows. */
    for(u32 j=0;j<(r->band&31);j++){
        u32 x=x0+8*j,bits=0;
        for(u32 k=0;k<8;k++,x++){
            int dx=mid[x*4+(x==159?3:4)]-mid[x*4];
            u32 begin=top+x*4,end=bottom+x*4;
            int dy=src[span<=2?end:begin+2560]-src[begin];
            u32 hot=dx*dx+dy*dy>threshold;
            if(span>2 && !hot){
                for(u32 p=begin+2560;p<end;p+=2560){
                    int diff=src[p+2560>end?end:p+2560]-src[p];
                    if(dx*dx+diff*diff>threshold){hot=1;break;}
                }
            }
            bits|=hot<<k;
        }
        out[j]=bits;
    }
}
static void dense_scan(u32 selector){
    const struct dense_range *r=region();
    volatile u8 *src=(volatile u8 *)(selector==0x401?0xc0eb1500u:0xc0f4ed00u);
    u32 threshold=F.peak==1?36*36:20*20,pen=dense_pen();
    u32 i=F.cursor,work=0,marks=F.tally;
    u8 scratch[3][20];
    u8 *prev=scratch[0],*cur=scratch[1],*next=scratch[2];
    if(!i){F.last_scan=CLOCK;marks=0;}
    const struct dense_row *row=dense_rows+r->first+i;
    u32 offset_cache=0;
    for(u32 j=0;j<i;j++)offset_cache+=dense_rows[r->first+j].band&31;
    if((row->flags&1))sample_line(row-1,src,threshold,prev);
    sample_line(row,src,threshold,cur);
    for(;i<r->count;i++,row++){
        if(work && work+(row->band&31)>320)break;
        if(F.clearing || !visible())return;
        if(!(row->flags&1) && work)sample_line(row,src,threshold,cur);
        if((row->flags&2))sample_line(row+1,src,threshold,next);
        u32 y=row->y;
        u32 hud=y<45 && y+(row->band>>5)>38;
        u32 badge=(STATE[0] || STATE[29]) && y<150 && y+(row->band>>5)>132;
        volatile u8 *cache=F.contour+offset_cache;
        offset_cache+=(row->band&31);
        for(u32 j=0;j<(row->band&31);j++){
            u32 bits=cur[j],old=cache[j];
            if(!(bits|old))continue;
            /* Suppress unconnected single samples. Horizontal neighbors
             * include adjacent groups. Re-probe the rows at band seams. */
            u32 support=(bits<<1)|(bits>>1);
            if(j)support|=cur[j-1]>>7;
            if(j+1<(row->band&31))support|=cur[j+1]<<7;
            u32 around=((row->flags&1)?prev[j]:0)|((row->flags&2)?next[j]:0);
            support|=around|(around<<1)|(around>>1);
            bits&=support;
            u32 addr=row->y*160+(row->flags&252)+j*8, x=addr-y*160;
            if(hud && x<132 && x+8>24)bits=0;
            if(badge && x<108 && x+8>52)bits=0;
            /* A TFT reader can preempt this block. Retire disappearing
             * bits before erasing ink, publish new bits after admission. */
            if(old&~bits)cache[j]=old&bits;
            u32 value=0;
            for(u32 k=0;k<2;k++,bits>>=4,old>>=4){
                if(!((bits|old)&15))continue;
                u32 v=dense_commit(addr+k*4,(row->band>>5),old&15,bits&15,pen);
                value|=v<<(k*4);
                v=v-((v>>1)&5);
                marks+=(v&3)+((v>>2)&3);
            }
            cache[j]=value;
        }
        work+=(row->band&31);
        u8 *swap=prev;prev=cur;cur=next;next=swap;
    }
    if(i==r->count){F.cursor=0;F.scans++;F.marks=marks;}
    else {F.cursor=i;F.tally=marks;}
}
