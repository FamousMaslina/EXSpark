#include "runtime.h"
/* The four speed anchors are from 9656c. Piecewise linear interpolation
 * continues the final stock slope above 400. Physical response unmeasured. */
const u16 iso[]={0,50,64,80,100,125,160,200,250,320,400,500,640,800};
const u16 gain[]={0,100,122,147,178,219,275,340,423,538,670,835,1066,1330};

static State *photo(void){
    State *s=state();
    return s && still() ? s : 0;
}
static unsigned nearest(unsigned g,unsigned low,unsigned high){
    while(low<high && g>(gain[low]+gain[low+1])/2u)low++;
    return low;
}
/* Keep unknown service selectors intact. The sentinel stays in the internal
 * AE request only. No extended row is written to native user settings. */
unsigned select_ae(unsigned code){
    State *s=photo();
    if(!s || code>5)return code;
    if(s->pref[ISO])return 5;
    if(s->pref[EXT])return AE(0x214)==1 || AE(0x214)==4 ? 5 : 0;
    return code;
}
static int extended(State *s){
    return s && !s->pref[ISO] && s->pref[EXT];
}
extern unsigned aperture(void),at_aperture(unsigned,unsigned,unsigned);
/* S uses the widest opening, then lets the native solver stop down.
 * M has both constraints, so include the selected aperture in the demand. */
static unsigned shutter_gain(State *s,unsigned demand){
    unsigned time=AE(0x238);
    if(!time || time==~0u || !demand)return gain[s->pref[MIN_ISO]];
    unsigned long long required=(unsigned long long)demand*100/time;
    return gain[nearest(required>1330?1330:(unsigned)required,s->pref[MIN_ISO],s->pref[MAX_ISO])];
}
unsigned fixed_gain(unsigned code){
    State *s=photo();
    if(s && s->pref[ISO] && code<=5)return gain[s->pref[ISO]];
    if(extended(s) && code==5 && (AE(0x214)==1 || AE(0x214)==4)){
        unsigned demand=AE(0x6c);
        if(AE(0x214)==1)demand=at_aperture(demand,28,aperture());
        return shutter_gain(s,demand);
    }
    return stock_iso(code);
}
static State *automatic(void){
    State *s=photo();
    return extended(s) && !AE(0x23c) ? s : 0;
}
unsigned upper(void){
    State *s=automatic();
    return s ? gain[s->pref[MAX_ISO]] : stock_limit();
}
unsigned upper2(void){
    State *s=automatic();
    return s ? gain[s->pref[MAX_ISO]] : stock_limit2();
}
unsigned upper_a(void){
    State *s=automatic();
    return s ? gain[s->pref[MAX_ISO]] : 340;
}
unsigned bounded(unsigned g){
    State *s=automatic();
    return s ? gain[nearest(g,s->pref[MIN_ISO],s->pref[MAX_ISO])] : g;
}
/* Return the ARM EABI pair (gain, time). Preserve exposure when quantizing
 * the native solution, including a raised minimum in bright light. */
unsigned long long adjust(unsigned g,unsigned t){
    unsigned next=bounded(g);
    if(next!=g && g && t && t!=~0u){
        unsigned long long q=((unsigned long long)t*g+next/2)/next;
        t=q>30000000 ? 30000000 : q ? (unsigned)q : 1;
    }
    return ((unsigned long long)t<<32)|next;
}
unsigned tag_iso(unsigned g){
    State *s=photo();
    if(s && s->pref[ISO])return iso[s->pref[ISO]];
    if(extended(s))return iso[nearest(g,s->pref[MIN_ISO],s->pref[MAX_ISO])];
    return stock_tag(g);
}
/* Use the ISO-scaled reference at 962c0 for the manual display. The native
 * +/-3 stop warning and its source fields remain untouched. */
unsigned monitor(unsigned time,unsigned direction){
    unsigned scaled=stock_meter(time,direction);
    State *s=state();
    if(s){s->metered=AE(0x70);s->selected=time;}
    return scaled;
}
/* Sample each live meter update. Convert between the monitor gain and the
 * selected gain using the same time units as the stock warning. */
extern void stock_frame(unsigned,unsigned,unsigned,unsigned);
void frame(unsigned t,unsigned g,unsigned level,unsigned reference){
    stock_frame(t,g,level,reference);
    State *s=state();
    if(!s || !live() || AE(0x214)!=1 || !s->pref[METER])return;
    unsigned measured=AE(0x154), current=U32(0x1fc06d0);
    if(!measured || current<100 || current>3200 || !level){s->metered=0;return;}
    unsigned selected=stock_meter(AE(0x238),1);
    unsigned target=s->pref[ISO]?gain[s->pref[ISO]]:stock_iso(AE(0x23c));
    if(extended(s) && selected){
        unsigned long long request=(unsigned long long)measured*current/selected;
        target=gain[nearest(request>1330?1330:(unsigned)request,s->pref[MIN_ISO],s->pref[MAX_ISO])];
    }
    s->metered=(unsigned long long)measured*current/target;
    s->selected=selected;
}
int thirds(unsigned a,unsigned b){
    if(!a || !b || a==~0u || b==~0u)return 99;
    if(a<b)return -thirds(b,a);
    while(a>0x7fffff){a>>=1;b>>=1;}
    int n=0;
    while(n<9 && 256*a>=287*b){
        b=(b*323+128)>>8;
        n++;
    }
    return n;
}
