/* EXSGUI owns the selection. Never store extended Sv in the native
 * four-choice property, its saved settings or the Auto limits. */
_Static_assert(__builtin_offsetof(struct memory,iso)==160,"image state");
static const u8 iso_labels[15][10]={"OLYMPUS","100","125","160","200","250","320",
    "400","500","640","800","1000","1250","1600","H 1800"};
static const u16 sensitivity[15]={0,1194,1280,1366,1450,1536,1622,1706,
    1792,1878,1963,2048,2134,2219,2262};
static const u8 jpeg_labels[5][10]={"AUTO","SMALL","NORMAL","FINE","BEST"};
static const u8 quantizer[5]={0,80,64,43,24};

u32 image_sv(u32 original){
    u32 index=M.iso;
    if(!index || index>14 || DIAL-1>=6)return original;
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
