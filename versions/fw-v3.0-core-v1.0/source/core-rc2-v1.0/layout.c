
#include "raw.h"
#include "osd_memory.h"
/* Half-open rectangles, logical 230 x 240. Preview stock exclusions
 * precede all reservations. A failed move changes nothing. */

static const struct rect shapes[]={
    {0}, {60,204,104,20},{174,12,40,60},{174,72,40,60},
    {174,132,40,60},{60,12,104,20},{174,12,40,180},
    {0,200,56,40},{168,200,62,40},{0,0,50,40},{100,105,30,30}
};
static int free_box(unsigned who,struct rect a){
    for(unsigned i=0;i<OWNERS+4;i++){
        struct rect b=i<OWNERS?claims[i]:shapes[i-OWNERS+7];
        if(i!=who && b.w && a.x<b.x+b.w && b.x<a.x+a.w &&
           a.y<b.y+b.h && b.y<a.y+a.h)return 0;
    }
    return 1;
}
static int same(struct rect a,struct rect b){
    union box {struct rect rect; uint32_t bits;};
    return ((union box){.rect=a}).bits==((union box){.rect=b}).bits;
}
int claim(unsigned who,unsigned slot,unsigned x,unsigned y,unsigned w,unsigned h){
    if(who>=OWNERS || slot>CUSTOM || !w || !h || w>230 || h>240)return 0;
    if(slot==CUSTOM){
        if(x>230-w||y>240-h)return 0;
        struct rect r={x,y,w,h};
        if(!free_box(who,r))return 0;
        claims[who]=r;
        return CUSTOM;
    }
    static const uint8_t order[]={5,1,2,3,4,2,3,4,5,1};
    for(unsigned i=0;i<6;i++){
        unsigned id=slot;
        if(!id){
            if(!i){
                for(id=S1;id<=S5;id++)
                    if(same(claims[who],shapes[id]))break;
                if(id>S5)continue;
            }else id=order[(h>20?5:0)+i-1];
        }
        struct rect r=shapes[id];
        if(r.w>=w && r.h>=h && free_box(who,r)){
            claims[who]=r;return id;
        }
        if(slot)break;
    }
    return 0;
}
void arrange(void){
    /* Native controls persist as a group across ISO and metering. */
    static const struct rect controls[]={
        {60,204,104,20},{60,12,104,20},{25,78,20,56},
        {25,172,30,9},{60,168,40,9},{110,168,42,9},{90,182,42,9}
    };
    for(unsigned i=0;i<SCRIPT;i++)claims[i]=controls[i];
    if(!UI.exposure)claims[EXPOSURE].w=0;
    if(claims[SCRIPT].w && !free_box(SCRIPT,claims[SCRIPT]))script_reset();
}
