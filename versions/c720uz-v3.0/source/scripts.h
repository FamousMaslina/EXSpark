/* C-720UZ script service. The menu and VM have disjoint lifetimes.
 * Keep selection, status and run gate in the USER alignment gap. */
#include "vm.h"
#include "hybrid.h"
struct script_control {
    volatile u32 run;
    u32 tab,count,choice,status,output;
    u8 chosen[12];
    u32 printed,shots,dial,line,loaded,stamp,wait,owned;
};
#define X (*(struct script_control *)0xc01224b8u)
_Static_assert(sizeof(X)<=sizeof(M.gap) && __builtin_offsetof(struct memory,gap)==0xc01224b8u-0xc0122328u,"script gate");
struct stream {
    struct xl_lease lease;
    u32 first,size,id,page,cursor,cluster,validate,seen;
};
#define STREAM (*(struct stream *)0xc0122800u)
#define VM ((struct xl_vm *)0xc0122840u)
#define VM_BYTES 3072u
_Static_assert(sizeof(STREAM)<=64 && sizeof(*VM)+64+VM_BYTES<=sizeof(M.panel),"closed menu only");
struct script_file { u8 name[12]; u16 cluster,blocks; };
#define FILES ((struct script_file *)BUF)
#define SCRIPT_PAGE (X.tab && M.tab+1==X.tab)
#define SCRIPT_OP 33
static const struct row script_row={.op=SCRIPT_OP};

static int script_name(const u8 *d){
    if((d[11]&0xde) || le16(d+20) || !equal(d+8,"XL3",3) || d[0]==' ')return 0;
    for(u32 j=0;j<8;j++){
        u8 c=d[j];
        if(c==' '){if(j<7 && d[j+1]!=' ')return 0;}
        else if((c<'A'||c>'Z')&&(c<'0'||c>'9')&&c!='_')return 0;
    }
    return 1;
}
static u32 script_next(u32 c){
    u32 n=link_next(c);
    return n && n!=M.slots[0] && n!=M.slots[1]?n:0;
}
static void scan_scripts(void){
    struct script_file list[16];
    u32 count=0,c=find(0,"SCRIPTS    ",0);
    X.loaded=0;X.count=0;
    if(!c){X.loaded=1;return;}
    for(u32 block=0;block<32;block++){
        if(block && !(block&(VOL[1]-1))){
            if(single(c))break;
            c=script_next(c);
            if(!c)return;
        }
        if(!sector(c,block&(VOL[1]-1),0))return;
        for(u32 j=0;j<512;j+=32){
            u8 *d=BUF+j;
            if(!d[0])goto complete;
            u32 size=le16(d+28)+(le16(d+30)<<16),fc=le16(d+26);
            if(!script_name(d) || !cluster(fc) || fc==c || fc==M.core_cluster ||
               fc==M.slots[0] || fc==M.slots[1] || size<1024 || (size&511) || size>8458*512)continue;
            for(u32 i=0;i<count;i++)if(equal(list[i].name,(const char *)d,8))return;
            struct script_file *f=list+count++;
            for(u32 k=0;k<8;k++)f->name[k]=d[k];
            f->name[8]=0;
            f->name[9]=f->name[10]=f->name[11]=0;
            f->cluster=fc;f->blocks=size>>9;
            if(count==16)goto complete;
        }
    }
complete:
    X.choice=0;
    for(u32 i=0;i<count;i++){
        FILES[i]=list[i];
        if(equal(list[i].name,(const char *)X.chosen,8))X.choice=i+1;
    }
    X.count=count;X.loaded=1;
}
static int script_profile(u32 file,u32 off,u32 check){
    while(off>=VOL[1]){
        off-=VOL[1];
        file=link_next(file);
        if(!file)return 0;
    }
    return sector(file,off,0) && crc(BUF,22)==check &&
        equal(BUF,"EXSLUA3\0\1\3SCRIPTS\0XL3\0",22);
}
/* No C-720 lease provider until physical ownership is demonstrated. */
static unsigned xl_grant(unsigned cache,unsigned workspace){return 0;}
static int xl_transfer(unsigned epoch,unsigned offset,unsigned char *data,unsigned bytes,int write){return 0;}
static int valid_page(u32 page){
    return be32(BUF)==STREAM.id && be32(BUF+4)==page && crc(BUF,508)==be32(BUF+508);
}
static const u8 *xl_page(u32 page){
    if(page>=STREAM.size-1 || !valid_volume())return 0;
    if(STREAM.page==page+1)return BUF+8;
    STREAM.page=0;
    if(!xl_cached(&STREAM.lease,page,BUF,0) || !valid_page(page)){
        u32 block=page+1;
        if(STREAM.cursor>block){STREAM.cursor=0;STREAM.cluster=STREAM.first;}
        while(block-STREAM.cursor>=VOL[1]){
            STREAM.cluster=script_next(STREAM.cluster);
            if(!STREAM.cluster)return 0;
            STREAM.cursor+=VOL[1];
        }
        if(!sector(STREAM.cluster,block-STREAM.cursor,0) || !valid_page(page))return 0;
        if(block+1==STREAM.size && !single(STREAM.cluster))return 0;
        xl_cached(&STREAM.lease,page,BUF,1);
    }
    STREAM.page=page+1;
    return BUF+8;
}
static unsigned script_header(u32 first,u32 blocks){
    if(!sector(first,0,0) || !equal(BUF,"EXSLUA3\0",8) || crc(BUF,508)!=be32(BUF+508))return XL_IO;
    u32 hal=be32(BUF+8),src=be32(BUF+16),size=be32(BUF+20),ext=be32(BUF+40),n=be32(BUF+44);
    if((hal>>8)!=(EXS_HAL_VERSION>>8) || hal>EXS_HAL_VERSION || ext>1 || n>96)return XL_ABI;
    if(!src || src>(ext?262144u:65536u) || !size || size>4194304 || (size&7) ||
        1+(size+495)/496!=blocks || be32(BUF+32)>1048576 || be32(BUF+36)>1048576 ||
        (be32(BUF+32)&511) || (be32(BUF+36)&3))return XL_BAD;
    for(u32 i=0;i<n;i++)if(!xl_supports(be32(BUF+48+i*4)))return XL_ABI;
    STREAM.first=STREAM.cluster=first;
    STREAM.size=blocks;STREAM.id=be32(BUF+12);
    xl_begin(&STREAM.lease,be32(BUF+32),be32(BUF+36));
    STREAM.page=STREAM.validate=STREAM.cursor=STREAM.seen=0;
    return xl_init(VM,VM_BYTES,size/8,be32(BUF+24),be32(BUF+28));
}
static u32 script_idle(u32 event);
static void script_end(u32 rc);
static void script_start(void);
static const u8 *script_status(void){
    if(X.status==XL_DONE)return (const u8 *)"DONE";
    if(X.status==XL_OOM)return (const u8 *)"RAM LIMIT";
    if(X.status==XL_ABI)return (const u8 *)"NEEDS HAL";
    if(X.status==XL_CANCEL)return (const u8 *)"STOPPED";
    if(X.status==XL_DENIED)return (const u8 *)"BLOCKED";
    if(X.status==XL_TIMEOUT)return (const u8 *)"TIMEOUT";
    if(X.status==XL_SAVE_ERROR)return (const u8 *)"SHOT ERR";
    if(X.status==XL_IO)return (const u8 *)"READ ERR";
    return (const u8 *)(X.status?"BAD CODE":"READY");
}

