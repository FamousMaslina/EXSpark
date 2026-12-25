/* EXSpark HAL V1.1, C-720UZ E0031030 application adapter. */
static int valid_volume(void){
    return VOL[0]==512 && VOL[1]>=2 && VOL[1]<=64 && !(VOL[1]&(VOL[1]-1)) &&
        VOL[6] && VOL[6]<=32 && VOL[12]>2 &&
        ((VOL[11]==12 && VOL[12]<4088) || (VOL[11]==16 && VOL[12]<65528));
}
static int cluster(u32 c){return c>=2 && c<=VOL[12];}
static int single(u32 c){
    u32 p=VOL[11]==12?c+(c>>1):c*2;
    u32 v=FAT[p]+256u*FAT[p+1];
    if(VOL[11]==12)return ((v>>((c&1)*4))&4095)>=4088;
    return v>=65528;
}
/* Request 83 reads from root (cluster 0) or an allocated file. Only
 * save() may submit 84, and only for one existing configuration sector. */
static int sector(u32 c,u32 offset,u32 write){
    if(!valid_volume() || (c?!cluster(c)||offset>=VOL[1]:write||offset>=VOL[6]))return 0;
    for(u32 i=0;i<32;i++)M.request[i]=0;
    M.request[0]=c<<16;
    M.request[1]=offset;
    M.request[2]=1;
    M.request[3]=(u32)BUF;
    return service(0xc00c3000,0x22660ea5,83+write,M.request)==0;
}
/* Require a terminator within the first cluster of subdirectories. */
static u32 find(u32 parent,const char *name,u32 kind){
    u32 found=0,limit=parent?VOL[1]:VOL[6];
    for(u32 s=0;s<limit;s++){
        if(!sector(parent,s,0))return 0;
        for(u32 i=0;i<512;i+=32){
            u8 *d=BUF+i;
            if(!d[0])return found;
            if(d[0]==229 || d[11]==15 || !equal(d,name,11))continue;
            if(found || (d[11]&0xce) || le16(d+20))return 0;
            found=le16(d+26);
            if(!cluster(found) || found==parent)return 0;
            u32 size=le16(d+28)+(le16(d+30)<<16);
            if(kind==0){
                if(!(d[11]&16) || size)return 0;
            }else if(d[11]&16)return 0;
            else if(kind==1){
                if(size<512 || size>512+24*8704)return 0;
                M.file_size=size;
            }else if(size!=512 || (d[11]&1) || !single(found))return 0;
        }
    }
    return 0;
}
