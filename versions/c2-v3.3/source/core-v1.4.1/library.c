/* All media work is a single cooperative sector job. No allocator, file
 * creation, FAT mutation, or write while the shutter is being serviced. */
#include "internal.h"
#include "osd_memory.h"


uint32_t checksum(const void *p,unsigned n){
    uint32_t v=~0u;
    const uint8_t *s=p;
    while(n--){
        v^=*s++;
        for(unsigned j=0;j<8;j++)v=(v>>1)^(0xedb88320u&(0u-(v&1u)));
    }
    return ~v;
}

enum {ROOT,FOLDER,COPY0,COPY1,DB_READY,SOURCE,CACHE,CHECK,FAT0,FAT1,GUARD,STORE,VERIFY};
#define MAGIC 0x45585332u
struct prefs {uint32_t magic,id,generation,bits,name[2],pad[121],sum;};
_Static_assert(sizeof(struct prefs)==512,"one sector");
#define db (work()->catalog)

/* Version 1 occupies only reserved bytes of the EXS2 mirror. */
static void read_preferences(const struct prefs *p){
    if(film_available())select_film(0);
    WB=(struct wb_settings){.red=256,.blue=256};
    publish_wb();
    RT.mf_on=0;
    if(af_available())AF_MODE=AF_STOCK;
    publish_mf();
    RT.apps=0;
    for(unsigned i=0;i<4;i++)RT.prefs[i]=(ex_value){0};
    if(p->pad[0]!=0x45585031 || p->pad[1]>31)return;
    const ex_value *values=(const void *)(p->pad+2);
    for(unsigned i=0;i<4;i++){
        const ex_value *v=values+i;
        if(v->type>EX_STRING || v->length>24 || (v->key && v->type!=EX_STRING && v->length!=4))return;
    }
    RT.apps=p->pad[1]&APP_MASK;
    /* EXP1 records and LOG1 occupy pad[0..79]. Require the AF1 tag. */
    if(af_available() && !(((const struct loader *)UI.volume)->up_down&128) &&
       p->pad[80]-AF_V1<=AF_PRIMARY){
        AF_MODE=p->pad[80];
        RT.mf_on=p->pad[81]==0x4d463101;
        publish_mf();
    }
    if(rc2() && !(((const struct loader *)UI.volume)->up_down&128) && p->pad[82]==WB_V2){
        struct wb_settings t;
        __builtin_memcpy(&t,p->pad+83,sizeof(t));
        if(t.red>=128 && t.red<=511 && t.blue>=128 && t.blue<=511 &&
           t.amber>=-9 && t.amber<=9 && t.magenta>=-9 && t.magenta<=9 &&
           t.manual<=1 && t.visual<=1){
            WB=t;
            if(!af_available())WB.visual=0;
            publish_wb();
        }
    }
    if(film_available() && !(((const struct loader *)UI.volume)->up_down&128) && p->pad[85]==FILM_V1){
        for(unsigned i=0;i<FILMS.count;i++){
            const char *name=(const char *)(p->pad+86);
            unsigned j=0;
            while(j<8 && FILMS.items[i].file[j]==name[j])j++;
            if(j==8)select_film(i+1);
        }
    }
    if(p->pad[38]==0x4c4f4731){
        RT.cursor=p->pad[39];
        for(unsigned j=0;j<8;j++){
            for(unsigned k=0;k<19;k++)RT.trace[j][k]=((const char *)(p->pad+40))[20*j+k];
            RT.trace[j][19]=0;
        }
    }
    for(unsigned i=0;i<4;i++)RT.prefs[i]=values[i];
}
static void save_preferences(struct prefs *p){
    p->pad[88]=HIGH_ISO?HIGH_PREF:0;
    if(rc2()){
        p->pad[82]=WB_V2;
        __builtin_memcpy(p->pad+83,&WB,sizeof(WB));
    }
    if(film_available() && FILMS.active){
        p->pad[85]=FILM_V1;
        __builtin_memcpy(p->pad+86,FILMS.items[FILMS.active-1].file,8);
    }
    if(af_available())p->pad[80]=AF_WORD;
    if(RT.mf_on)p->pad[81]=0x4d463101;
    p->pad[0]=0x45585031;p->pad[1]=RT.apps&APP_MASK;
    p->pad[38]=0x4c4f4731;p->pad[39]=RT.cursor;
    for(unsigned i=0;i<sizeof(RT.trace);i++)((char *)(p->pad+40))[i]=((char *)RT.trace)[i];
    ex_value *values=(void *)(p->pad+2);
    for(unsigned i=0;i<4;i++)values[i]=RT.prefs[i];
}
static unsigned le(const uint8_t *p){return p[0]+256u*p[1];}
static unsigned lba(unsigned c){return UI.volume->data+(c-2)*UI.volume->spc;}

static void status(const char *s){keep(RT.message,s);UI.status=RT.message;UI.dirty_row=20;}
static int match(const char *p,const char *q,unsigned n){
    for(unsigned i=0;i<n;i++)if(p[i]!=q[i])return 0;
    return 1;
}

static unsigned options(void){
    return UI.exposure|(UI.iso_disabled<<1)|(UI.experimental<<2)|(UI.stock<<3)|(UI.preferred_raw<<5)|(UI.lua<<6);
}
static void start(unsigned i){
    UI.active=0;script_reset();db.want=i;
    db.phase=SOURCE;db.at=lba(UI.items[i-1].source);
    status("LOADING SCRIPT");
}
void library_change(void){
    if(db.valid==3){db.changed=1;status("SAVING");}
    else status("SESSION ONLY");
}
void library_cancel(void){
    if(db.phase<DB_READY||(db.phase==DB_READY&&!db.changed))return;
    UI.extension->write_sector(0,0,0,0);
    if(db.phase>=STORE)db.valid=0;
    db.phase=DB_READY;db.changed=0;
    status("SAVE CANCELLED");
}
void library_select(void){
    if(!UI.lua||!UI.count||db.phase!=DB_READY)return;
    unsigned i=UI.selection+1;
    if(i!=UI.active){start(i);db.manual=1;}
    else {UI.active=0;script_reset();library_change();}
}
static unsigned next(unsigned phase,unsigned at){
    db.phase=phase;db.at=at;return 2;
}
static int scan(const uint8_t *b,unsigned dir){
    for(unsigned k=0;k<512;k+=32){
        const uint8_t *p=b+k;
        if(!*p)return 0;
        if(*p==0xe5||p[11]==15)continue;
        unsigned c=le(p+26),size=le(p+28);
        int bad=le(p+20)||le(p+30)||c-2>=UI.volume->clusters ||
            c>=(UI.volume->bits==12?0xff0u:0xfff0u);
        if(!dir){
            if(match((const char *)p,"SCRIPTS    ",11)){
                if(bad||db.dir||!(p[11]&16))return -1;
                db.dir=lba(c);
            }
            unsigned i=p[3]-'0';
            if(i<2&&match((const char *)p,"EXS",3)&&match((const char *)p+4,"    CFG",7)){
                if(bad||(p[11]&0xdf)||size!=512||db.mirror[i])return -1;
                db.mirror[i]=c;
            }
        }else{
            int src=match((const char *)p+8,"LUA",3);
            if(!src&&!match((const char *)p+8,"LBC",3))continue;
            if(bad||!size||size>384||(p[11]&0xd8))return -1;
            unsigned i=0;
            while(i<UI.count&&!match(UI.items[i].name,(const char *)p,8))i++;
            if(i==8)return -1;
            struct item *e=&UI.items[i];
            if(i==UI.count){
                UI.count++;
                for(unsigned j=0;j<8;j++)e->name[j]=p[j];
            }
            if(src){
                if(e->source)return -1;
                e->source=c;e->bytes=size;
            }else{
                if(e->cache)return -1;
                e->cache=c;e->size=size;
            }
        }
    }
    return 1;
}
unsigned library_tick(void){
    unsigned phase=db.phase;
    const struct exs_volume *v=UI.volume;
    unsigned id=db.best^1,c=db.mirror[id],off=v->bits==12?c+c/2:c*2;
    uint8_t *buf=(uint8_t *)UI.binding+EXS_STAGE_OFFSET;
    if(phase==DB_READY){
        if(!db.changed || db.valid!=3)return 1;
        db.changed=0;
        db.mirror[0]=db.mirror[1]=db.dir=0;
        return next(CHECK,v->root);
    }
    if(!db.at)db.at=v->root;
    if(phase==CACHE)buf=(uint8_t *)program;
    int r=phase==STORE?UI.extension->write_sector(1,db.at,transfer.words,1):
                        UI.services->read_sector(1,db.at,buf,1);
    if(r==2)return 2;
    if(!r)goto fail;
    if(phase<=FOLDER||phase==CHECK){
        int found=scan(buf,phase==FOLDER);
        if(found<0)goto fail;
        if(found){
            if(++db.at<(phase==FOLDER?db.end:v->data))return 2;
            if(phase==FOLDER)goto fail;
        }
        if(phase==CHECK){
            c=db.mirror[id];
            off=v->bits==12?c+c/2:c*2;
            if(!c||!db.mirror[db.best]||c==db.mirror[db.best]||v->copies!=2||
               (off&511)==511||(off>>9)>=v->spf)goto fail;
            return next(FAT0,v->fat+(off>>9));
        }
        if(!phase&&db.dir){
            db.end=db.dir+v->spc;
            return next(FOLDER,db.dir);
        }
        for(unsigned i=0;i<UI.count;i++)
            if(!UI.items[i].source||!UI.items[i].cache){UI.count=0;break;}
        if(!db.mirror[0]||!db.mirror[1]||db.mirror[0]==db.mirror[1])goto done;
        return next(COPY0,lba(db.mirror[0]));
    }
    struct prefs *p=(void *)buf;
    if(phase==COPY0||phase==COPY1||phase==GUARD||phase==VERIFY){
        unsigned index=phase<=COPY1?phase-COPY0:id;
        int valid=p->magic==MAGIC&&p->id==index&&p->bits<128&&p->sum==checksum(p,508);
        if(phase<=COPY1){
            if(valid){
                db.saved[index]=p->sum;
                if(!db.valid||(int32_t)(p->generation-db.gen)>0){
                    db.best=index;db.gen=p->generation;read_preferences(p);
                    UI.exposure=p->bits&1;UI.iso_disabled=(p->bits>>1)&1;
                    HIGH_ISO=!UI.iso_disabled && p->pad[88]==HIGH_PREF;
                    UI.experimental=(p->bits>>2)&1;UI.preferred_raw=(p->bits>>5)&1;UI.lua=scripts_available()?(p->bits>>6):0;
                    UI.stock=(p->bits>>3)&3; /* Preserve intent. Firmware keeps both disabled. */
                    db.want=0;
                    for(unsigned i=0;i<UI.count;i++)
                        if(match(UI.items[i].name,(char *)p->name,8))db.want=i+1;
                }
                db.valid|=1u<<index;
            }
            if(!index)return next(COPY1,lba(db.mirror[1]));
            if(((const struct loader *)UI.volume)->up_down&128){
                UI.lua=UI.active=UI.preferred_raw=RT.apps=db.want=db.valid=0;
                HIGH_ISO=0;status("SAFE SESSION");
            }
            arrange();
            if(UI.lua&&db.want){start(db.want);return 2;}
            goto done;
        }
        if(!valid)goto fail;
        if(phase==VERIFY){
            if(p->sum!=db.expected)goto fail;
            db.gen++;db.best=id;db.saved[id]=p->sum;
            goto done;
        }
        if(p->sum!=db.saved[id])goto fail;
        struct prefs *q=(void *)transfer.words;
        for(unsigned i=0;i<128;i++)transfer.words[i]=0;
        q->magic=MAGIC;q->id=id;q->generation=db.gen+1;q->bits=options();
        if(UI.active)for(unsigned j=0;j<8;j++)((char *)q->name)[j]=UI.items[UI.active-1].name[j];
        save_preferences(q);q->sum=db.expected=checksum(q,508);
        /* Schedule from the validating idle itself. The row underlay
         * may reuse transfer only after the sector tail returns. */
        if(UI.extension->write_sector(1,db.at,q,1)!=2)goto fail;
        return next(STORE,db.at);
    }
    if(phase==FAT0||phase==FAT1){
        unsigned n=le(buf+(off&511));
        if(v->bits==12)n=c&1?n>>4:n&4095;
        if(n!=(v->bits==12?4095u:65535u))goto fail;
        if(phase==FAT0)return next(FAT1,db.at+v->spf);
        return next(GUARD,lba(c));
    }
    if(phase==STORE)return next(VERIFY,db.at);
    struct item *e=&UI.items[db.want-1];
    if(phase==SOURCE){
        db.source_crc=checksum(buf,e->bytes);
        return next(CACHE,lba(e->cache));
    }
    if(e->size<40||program[0]!=0x4558534c||program[1]!=0x55413200||
       program[2]!=0x20020||program[3]!=db.source_crc||program[4]>>16!=e->bytes||
       program[6]!=e->size||(program[4]&65535)-1>=40||
       32+8*(program[4]&65535)+program[5]!=e->size||program[5]>352||
       program[7]!=checksum(buf+32,e->size-32))goto fail;
    if(UI.lua)UI.active=db.want;
    if(db.manual)library_change();
done:
    if(phase<=CACHE&&!db.manual&&UI.preferred_raw)raw_toggle(0);
    db.phase=DB_READY;
    status(db.valid==3?(db.changed?"SAVING":"SAVED"):"SESSION ONLY");
    return 1;
fail:
    if(phase<=FOLDER)UI.count=0;
    if(phase!=SOURCE&&phase!=CACHE)db.valid=0;
    db.changed=0;db.phase=DB_READY;
    status(phase==CACHE||phase==SOURCE?"SCRIPT ERROR":"CONFIG ERROR");
    return 1;
}

unsigned exspark_main(const struct exs_api *a,unsigned event){
    (void)a;
    if(event==EXS_MENU){library_select();return 1;}
    if(event==EXS_STARTUP && film_available() && FILMS.phase!=4){
        next_bank(FILM_BANK);return 2;
    }
    return library_tick();
}
