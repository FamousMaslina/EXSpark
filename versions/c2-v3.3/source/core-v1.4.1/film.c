/* Cooperative startup scan. A recipe fits one sector. Reads never go
 * through the stock file cursor, and only the CFG service persists a name. */
#include "internal.h"
enum { ROOT, EXSPARK, FOLDER, FILES, FINISHED };
#define list FILMS
static unsigned le(const uint8_t *p){return p[0]+256u*p[1];}
static int equal(const uint8_t *a,const char *b,unsigned n){
    for(unsigned i=0;i<n;i++)if(a[i]!=b[i])return 0;
    return 1;
}
static int valid_char(unsigned x){
    return x-'A'<26 || x-'0'<10 || x=='_' || x=='-';
}
static int parse(struct recipe *item,const uint8_t *p,unsigned n){
    const uint8_t *end=p+n;
    if(n<12 || !equal(p,"FILM1\nNAME=",11))return 0;
    p+=11;
    unsigned len=0;
    while(p<end && *p!='\n'){
        if(len>=11 || (!valid_char(*p) && *p!=' '))return 0;
        item->label[len++]=*p++;
    }
    if(!len || item->label[0]==' ' || item->label[len-1]==' ')return 0;
    item->label[len]=0;
    static const char keys[][10]={"WB=","R=","B=","AB=","GM=","SHARP=","CONTRAST="};
    int v[7];
    for(unsigned i=0;i<7;i++){
        if(p==end || *p++!='\n')return 0;
        for(unsigned j=0;keys[i][j];j++)if(p==end || *p++!=keys[i][j])return 0;
        int negative=p<end && *p=='-';
        if(negative)p++;
        int value=0,digits=0;
        while(p<end && (unsigned)(*p-'0')<10){
            if(++digits>3)return 0;
            value=value*10+*p++-'0';
        }
        if(!digits)return 0;
        v[i]=negative?-value:value;
    }
    if(p<end && *p=='\n')p++;
    if(p!=end || (unsigned)v[0]>4 || (unsigned)(v[1]-128)>383 || (unsigned)(v[2]-128)>383 ||
       (unsigned)(v[3]+9)>18 || (unsigned)(v[4]+9)>18 ||
       (unsigned)(v[5]+1)>2 || (unsigned)(v[6]+1)>2)return 0;
    unsigned sharp=v[5]<0?1:v[5]?3:0,tone=v[6]<0?1:v[6]?2:0;
    item->control=0xf3000000u|((unsigned)v[0]<<16)|(sharp<<8)|tone;
    item->gains=(limited(v[1]+4*(v[4]+v[3]))<<16)|limited(v[2]+4*(v[4]-v[3]));
    return 1;
}
static unsigned finish(int error){
    if(error){list.count=0;list.errors++;}
    list.phase=FINISHED;
    return 2; /* let the catalogue start at the next safe idle */
}
static unsigned files(void){
    list.phase=FILES;
    list.limit=list.count;
    list.index=list.count=0;
    return 2;
}
static int load(struct recipe *item,uint8_t *b){
    unsigned n=0;
    for(unsigned i=0;i<item->gains;i++){
        if(b[i]=='\r' && i+1<item->gains && b[i+1]=='\n')continue;
        b[n++]=b[i];
    }
    return parse(item,b,n);
}
unsigned exspark_main(const struct exs_api *api,unsigned event){
    (void)api;
    if(event!=EXS_STARTUP || !film_available())return 2;
    const struct exs_volume *v=UI.volume;
    if(((const struct loader *)v)->up_down&128)return finish(0);
    uint8_t *b=(uint8_t *)UI.binding+EXS_STAGE_OFFSET;
    if(!list.at){list.at=v->root;list.end=v->data;}
    unsigned at=list.at;
    if(list.phase==FILES){
        if(list.index>=list.limit)return finish(0);
        at=list.items[list.index].control;
    }
    if(at<v->root || at>=v->base+v->total)return finish(1);
    int r=UI.services->read_sector(1,at,b,1);
    if(r==2)return 2;
    if(r!=1)return finish(1);
    if(list.phase==FILES){
        struct recipe *item=&list.items[list.index++];
        if(load(item,b)){
            if(&list.items[list.count]!=item)list.items[list.count]=*item;
            list.count++;
        }else list.errors++;
        return 2;
    }
    for(unsigned i=0;i<512;i+=32){
        const uint8_t *p=b+i;
        if(!*p)return list.phase==FOLDER?files():finish(0);
        if(*p==0xe5 || (p[11]&0xce))continue;
        unsigned c=le(p+26);
        int bad=le(p+20) || c-2>=v->clusters || c>=(v->bits==12?0xff0u:0xfff0u);
        unsigned sector=v->data+(c-2)*v->spc;
        if(list.phase<FOLDER){
            if(!(p[11]&16) || !equal(p,list.phase?"FILM       ":"EXSPARK    ",11))continue;
            if(bad)return finish(1);
            list.phase++;list.at=sector;list.end=sector+v->spc;
            return 2;
        }
        if((p[11]&16) || !equal(p+8,"FLM",3))continue;
        unsigned size=le(p+28),j=0;
        while(j<8 && valid_char(p[j]))j++;
        if(j)while(j<8 && p[j]==' ')j++;
        if(bad || j!=8 || !size || size>512 || le(p+30)){list.errors++;continue;}
        for(j=0;j<list.count;j++)if(equal(p,list.items[j].file,8))return finish(1);
        if(list.count==7){list.errors++;continue;}
        struct recipe *item=&list.items[list.count++];
        for(j=0;j<8;j++)item->file[j]=p[j];
        item->control=sector;item->gains=size;
    }
    /* A full directory without an end marker might continue in another
     * cluster. Refuse an incomplete listing rather than restoring by rank. */
    if(++list.at>=list.end)return finish(1);
    return 2;
}
