/* EXSGUI owns the selection. Never store extended Sv in the native
 * four-choice property, its saved settings or the Auto limits. */
_Static_assert(__builtin_offsetof(struct memory,iso)==160,"image state");
static const u8 iso_labels[18][10]={"OLYMPUS","100","125","160","200","250","320",
    "400","500","640","800","1000","1250","1600","H 1800","","","80"};
static const u16 sensitivity[18]={0,1194,1280,1366,1450,1536,1622,1706,
    1792,1878,1963,2048,2134,2219,2262,0,0,1113};
static const u8 jpeg_labels[5][10]={"AUTO","SMALL","NORMAL","FINE","BEST"};
static const u8 quantizer[5]={0,80,64,43,24};

u32 image_sv(u32 original){
    u32 index=M.iso;
    if(!index || index==15 || index==16 || index>17 || DIAL-1>=6)return original;
    return sensitivity[index];
}

/* Only reached from native primary still descriptor initialization.
 * Keep the original reservation, retry state and cached Auto scale. */
void image_jpeg(u8 *job,u8 *msg){
    u32 q=M.quality;
    if(!q || q>4 || *(u16 *)(job+4) || *(u32 *)(job+1812) || msg[32])return;
    u32 mode=*(u16 *)(job+140);
    u8 *d=*(u8 **)(msg+44);
    if(!d || d[17] || d[19])return;
    u32 limit=*(u32 *)(d+4);
    if(!((mode==1 && msg[33]==2 && limit==739328) ||
         (mode==2 && !msg[33] && limit==2181120)))return;
    d[17]=1;
    d[18]=0;
    d[19]=2;
    *(u32 *)(d+20)=quantizer[q];
}

/* Native 5296C fills Bv, lens limit and mode before dispatch. Only change
 * the working Sv during this solve. Olympus ISO preference stays zero. */
extern void olympus_solve(u32 base,u8 *a);
extern void program_solve(u32 base,u8 *a);
extern int shake_tv(u32 base,u32 zoom);
/* The range uses ordered ranks 1..15. IDs 1..14 remain stable on disk. */
static u32 iso_id(u32 rank){return rank<3?17:rank-2;}
static int auto_allowed(void){
    return M.extended && !M.iso && DIAL-1<6;
}
void auto_solve(u32 base,u8 *a){
    short *p=(short *)a;
    u32 mode=a[5],lo=M.lower,hi=M.upper;
    if(!auto_allowed() || p[9] || mode==3 || mode>8 || lo<2 || lo>hi || hi>15 ||
       !a[12] || a[12]>46){
        olympus_solve(base,a);
        return;
    }
    int av=p[28];
    if(mode==1 && p[10]>av)av=p[10];
    int tv=mode==2?p[8]:shake_tv(base,a[12]);
    int need=tv+av-p[24]+p[11];
    while(lo<hi && sensitivity[iso_id(lo)]<need)lo++;
    p[9]=sensitivity[iso_id(lo)];
    /* The scene programs hard-code Sv and ignore the requested value.
     * Use the native fixed-Sv program line there, keeping the scene ID. */
    if(mode>=4 && !(a[9]==1 && a[11]==1))program_solve(base,a);
    else olympus_solve(base,a);
    p[9]=0;
}
/* The flash pass has its own Sv ceiling. Match the solved value for
 * eligible Auto only, preserving flash trigger logic and native Tv limits. */
u32 auto_reference(u8 *a,u32 normal){
    if(!auto_allowed() || a[5]==3 || a[5]>8 || ((u16 *)a)[9])return normal;
    return ((u16 *)a)[26];
}
u32 reported_sv(u32 original){
    if(!original && auto_allowed() && tag_at(0xc011,0)!=3){
        u32 sv=tag_at(0xa04a,0)&65535;
        if(sv>=sensitivity[iso_id(M.lower)] && sv<=sensitivity[iso_id(M.upper)])return sv;
    }
    return image_sv(original);
}
