/* SX745 FAT16. Never change current directory, open file state, FAT or directory.
 * Only the older, provisioned, single-cluster preference slot may be updated. */
#include "v11.h"
#define SPC U16(0x1fd15ae)
#define FATLEN U16(0x1fd15b0)
#define FAT1 U32(0x1fc04d4)
#define FAT2 U32(0x1fc04d8)
#define ROOT U32(0x1fc04dc)
#define DATA U32(0x1fc04e0)
#define DRIVE U32(0x1fc04f0)
/* EC250 selects the SD implementation. The low drive numbers dispatch
 * to stubs. Keep the aligned transfer area in the 0x1xxxxxxx bus window
 * used by the stock sector buffers, without aliasing live CPU fields. */
#define SD 11u
#define LIMIT 0xfff0
#define IO ((u8*)((unsigned)S->io | 0x10000000u))
typedef struct { unsigned limit, file, dirs[2], cfg[2], size; } Volume;
static unsigned le(const u8 *p){return *(const u32*)p;}
static unsigned be(const u8 *p){return (unsigned)p[0]<<24|p[1]<<16|p[2]<<8|p[3];}
unsigned crc(const u8 *p,unsigned n){
    unsigned x=~0u;
    while(n--){
        x^=*p++;
        for(int i=0;i<8;i++)x=(x>>1)^(0xedb88320u & -(x&1));
    }
    return ~x;
}
static int same(const u8 *p,const char *q,unsigned n){
    while(n--)if(*p++!=(u8)*q++)return 0;
    return 1;
}
static int read(unsigned lba){
    return DRIVE==SD && read_sector(SD,lba,IO,1)==1;
}
static unsigned link_of(unsigned c){
    unsigned i=c>>8, j=(c&255)*2;
    if(i>=FATLEN || !read(FAT1+i))return 0;
    unsigned t=*(u16*)(IO+j);
    if(!read(FAT2+i) || *(u16*)(IO+j)!=t)return 0;
    return t;
}
static unsigned first(unsigned c){return DATA+(c-2)*SPC;}
static int valid(Volume *v,unsigned c){return c>=2 && c<v->limit;}
static int find(Volume *v,unsigned dir,const char *name,int type,unsigned *out){
    unsigned found=0;
    for(unsigned depth=0;depth<8;depth++){
        unsigned lba=dir?first(dir):ROOT,n=dir?SPC:DATA-ROOT;
        for(unsigned j=0;j<n;j++){
            if(!read(lba+j))return 0;
            for(u8 *p=IO;p<IO+512;p+=32){
                if(!*p)goto done;
                if(*p==0xe5 || p[11]==15)continue;
                /* The main updater directory may stay on the shooting card.
                 * The separate peripheral update remains excluded. */
                if(!dir && same(p,"SUB_FIRMHEX",11))return 0;
                if(!same(p,name,11))continue;
                if(found || (p[11]&~32u)!=(type?0:16) || *(u16*)(p+20))return 0;
                found=*(u16*)(p+26);
                if(!valid(v,found))return 0;
                if(type==2 && le(p+28)!=512)return 0;
                if(type==1)v->size=le(p+28);
            }
        }
        if(!dir)goto done;
        dir=link_of(dir);
        if(dir>=0xfff8)goto done;
        if(!valid(v,dir))return 0;
    }
    return 0;
done:
    *out=found;
    return found!=0;
}
static int mount(Volume *v){
    unsigned total=U32(0x1fc04cc),base=U32(0x1fc04d0);
    if(U8(0x1fd3d4c)!=16 || !U32(UI+0x40) || !SPC || SPC>128 || (SPC&(SPC-1)) || !FATLEN || FATLEN>256 ||
       total>0x800000 || base>0xffffff || FAT1<=base || FAT1+FATLEN!=FAT2 ||
       FAT2+FATLEN!=ROOT || DATA<=ROOT || DATA-ROOT>256 || DATA>=base+total ||
       DATA-ROOT!=U32(0x1fc04e4))return 0;
    unsigned sectors=total+base-DATA;
    for(unsigned n=SPC;n>1;n>>=1)sectors>>=1;
    v->limit=sectors+2;
    if(v->limit<4087 || v->limit>LIMIT || v->limit>256u*FATLEN ||
       link_of(0)<0xfff8 || link_of(1)<0xfff8)return 0;
    if(!find(v,0,"EXSPARK    ",0,&v->dirs[0]) ||
       !find(v,v->dirs[0],"CORE       ",0,&v->dirs[1]) || v->dirs[0]==v->dirs[1] ||
       !find(v,v->dirs[1],"CORE    BIN",1,&v->file) ||
       v->file==v->dirs[0] || v->file==v->dirs[1] || v->size<1024 || v->size>209408)return 0;
    return 1;
}
static int program(Volume *v,int check_slots){
    State *s=S;
    if(!read(first(v->file)))return 0;
    u8 *h=IO;
    unsigned count=be(h+8),off=0,end=512;
    if(!same(h,"EXC5",4)||be(h+4)!=v->size||!count||count>24||crc(h,508)!=be(h+508))return 0;
    for(unsigned i=0;i<count;i++){
        u8 *d=h+12+i*20;
        unsigned start=be(d+8),n=be(d+12);
        if(!be(d+4)||start!=((end+511)&~511u)||!n||start>v->size||n>v->size-start)return 0;
        if(same(d,"Z2UI",4)){
            if(off||be(d+4)!=3||n!=GUI_LEN||be(d+16)!=GUI_CRC)return 0;
            off=start>>9;
        }
        end=start+n;
    }
    if(!off || end!=v->size)return 0;
    unsigned copied=0,c=v->file;
    for(unsigned i=0;i<(v->size+511)/512;i++){
        if(i && !(i&(SPC-1)))c=link_of(c);
        if(!valid(v,c)||c==v->dirs[0]||c==v->dirs[1]||
           (check_slots && (c==v->cfg[0]||c==v->cfg[1])))return 0;
        if(i>=off && copied<GUI_LEN){
            if(!read(first(c)+(i&(SPC-1))))return 0;
            for(unsigned k=0;k<512 && copied<GUI_LEN;k++,copied++){
                if(check_slots){if(s->gui[copied]!=IO[k])return 0;}
                else s->gui[copied]=IO[k];
            }
        }
    }
    return link_of(c)>=0xfff8 && copied==GUI_LEN && crc(s->gui,GUI_LEN)==GUI_CRC;
}
static int slots(Volume *v){
    for(unsigned i=0;i<2;i++){
        if(!find(v,0,i?"Z2PREF1 CFG":"Z2PREF0 CFG",2,&v->cfg[i]))return 0;
        unsigned c=v->cfg[i];
        if(c==v->dirs[0]||c==v->dirs[1]||c==v->file||link_of(c)<0xfff8)return 0;
    }
    return v->cfg[0]!=v->cfg[1];
}
static int pref(Volume *v,unsigned i){
    u8 *p=IO, *a=p+12;
    if(!read(first(v->cfg[i]))||!same(p,"Z2P1",4)||le(p+4)!=i||crc(p,508)!=le(p+508))return 0;
    return a[FORMAT]<=2 && a[DATE]<=1 && a[FLASH]<=1 && a[ISO]<=13 &&
           a[EXT]<=1 && a[MIN_ISO] && a[MIN_ISO]<=a[MAX_ISO] && a[MAX_ISO]<=13 &&
           a[METER]<=1 && a[STOP]<=1 && a[NSET]<=1 && a[NSET+1]<=1 && a[NSET+2]<=1 && a[NSET+3]<=1;
}
State *load(void){
    State *s=S;
    Volume v;
    if(!U32(UI+0x40) || U32(0x1fc2a64) || U8(0x1fd3d4c)!=16)return 0;
    if(!s){
        void *block=0;
        if(pool_get(&block,1,sizeof(V11)+31) || !block)return 0;
        s=(State*)(((unsigned)block+31)&~31u);
        for(unsigned i=0;i<__builtin_offsetof(State,io);i++)((u8*)s)[i]=0;
        S=s;
    }
    if(s->active)return s;
    if(!mount(&v)||!program(&v,0))return 0;
    s->status=SESSION;
    /* B3 zeroes unused Z2P1 bytes. Zero keeps ISO visible and AF off. */
    EXIF(s)=OPTIONS(s)->hide_iso=OPTIONS(s)->af_osd=OPTIONS(s)->battery=0;
    for(unsigned i=0;i<NSET;i++)s->pref[i]=0;
    s->pref[MIN_ISO]=1;s->pref[MAX_ISO]=13;s->pref[METER]=1;
    if(slots(&v)){
        for(unsigned i=0;i<2;i++){
            if(!pref(&v,i))continue;
            unsigned g=le(IO+8);
            if(s->status==SESSION || (int)(g-s->gen)>0){
                s->slot=i;s->gen=g;s->status=READY;
                for(unsigned j=0;j<NSET;j++)s->pref[j]=IO[12+j];
                EXIF(s)=IO[12+NSET];
                OPTIONS(s)->hide_iso=IO[13+NSET];
                OPTIONS(s)->af_osd=IO[14+NSET];
                OPTIONS(s)->battery=IO[15+NSET];
            }
        }
        s->id=v.cfg[0]|(v.cfg[1]<<16);
    }
    s->card=v.file;s->active=1;
    return s;
}
void save(State *s){
    if(s->status==SESSION)return;
    Volume v;
    unsigned i=s->slot^1;
    s->status=FAILED;
    if(U32(0x1fc2a64)||!mount(&v)||v.file!=s->card||!slots(&v)||s->id!=(v.cfg[0]|v.cfg[1]<<16)||
       !program(&v,1)||!pref(&v,s->slot)||le(IO+8)!=s->gen)return;
    /* A foreign slot or a replaced/newer card must never be overwritten. */
    if(!read(first(v.cfg[i])) || !same(IO,"Z2P1",4) || le(IO+4)!=i)return;
    if(crc(IO,508)==le(IO+508) && (int)(le(IO+8)-s->gen)>0)return;
    for(unsigned j=12;j<508;j++)IO[j]=j<12+NSET?s->pref[j-12]:0;
    IO[12+NSET]=EXIF(s);
    IO[13+NSET]=OPTIONS(s)->hide_iso;
    IO[14+NSET]=OPTIONS(s)->af_osd;
    IO[15+NSET]=OPTIONS(s)->battery;
    *(u32*)(IO+8)=s->gen+1;
    unsigned sum=crc(IO,508);
    *(u32*)(IO+508)=sum;
    int key_menu=U32(UI+0x60)==0x72 && still() && !U8(0x1fd4762);
    if(DRIVE!=SD || U32(0x1fc2a64) || (!available() && !key_menu) || write_sector(SD,first(v.cfg[i]),IO,1)!=1 ||
       !pref(&v,i) || le(IO+508)!=sum || le(IO+8)!=s->gen+1)return;
    s->slot=i;s->gen++;s->status=SAVED;
}
