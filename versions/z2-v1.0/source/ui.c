#include "b3.h"
extern int thirds(unsigned,unsigned);
unsigned *exs_pair(void){State *s=state();return s?s->pair:0;}
unsigned exs_raw(void){State *s=state();return s && still()?s->pref[FORMAT]:0;}
int cycle_raw(void){
    State *s=state();
    if(!s)return 0;
    if(++s->pref[FORMAT]>2)s->pref[FORMAT]=0;
    return 1;
}
int skip_date(void){
    State *s=load();
    return s && s->pref[DATE];
}
int date_check(void){
    int result=stock_clock();
    /* Only these application consumers compare against -1. The clock,
     * native setup and file timestamp paths keep their original result. */
    int skip=skip_date();
    return result==-1 && skip ? 0 : result;
}
static char *append(char *p,const char *q){
    while(*q)*p++=*q++;
    *p=0;
    return p;
}
static char *number(char *p,unsigned n){
    if(n>=10)p=number(p,n/10);
    *p++='0'+n%10;
    *p=0;
    return p;
}
/* Keep the stock glyph mask. V1.0 used index 2 for live-view text,
 * which would be invisible against the dark panel. */
static void text(int y,const char *p){osd_text(p,y,12,0x10110100);}
/* Stock 177974 uses logical edges, exclusive right and bottom, and the
 * normal (14,15) inset. The palette is already set up by the camera. */
extern void osd_rect(unsigned,unsigned,unsigned,unsigned,unsigned);
enum { CLOSED, VISIBLE, PAINTING };
static void panel(unsigned row){
    unsigned top=40+24*row;
    osd_rect(4,4,284,202,2);
    osd_rect(12,37,276,39,5);
    osd_rect(12,165,276,167,5);
    osd_rect(8,top,280,top+24,5);
    osd_rect(8,top,11,top+24,4);
}
/* 2591C copies the two OSD pages. Avoid constant repaints. Look only at
 * the visible page's untouched top/bottom margins after a stock clear. */
static int erased(void){
    return !U8(0x1fd83d5) && !U32(0x10000800+21*192+12) &&
           !U32(0x10000800+214*192+144);
}
static const u8 *tab(State *s){return s->gui+122+16*s->tab;}
/* Insert the fifth FEATURES row locally so B2 and B3 share one card Core. */
enum { RAW_EXIF=32 };
static unsigned rows(State *s){return tab(s)[1]+(s->tab==0);}
static const u8 *row(State *s,unsigned i){
    static const u8 extra[36]={[0]=RAW_EXIF,[4]='R','A','W',' ','E','X','I','F'};
    if(!s->tab && i==3)return extra;
    if(!s->tab && i==4)i--;
    return s->gui+122+16*s->gui[6]+36*(tab(s)[0]+i);
}
static int index_of(int op){
    switch(op){
    case 1:return FORMAT;
    case 26:return DATE;
    case 27:return FLASH;
    case 22:return ISO;
    case 28:return EXT;
    case 29:return MIN_ISO;
    case 30:return MAX_ISO;
    case 31:return METER;
    case 7:return STOP;
    default:return -1;
    }
}
static const char *status(State *s){
    if(s->status==READY)return "READY";
    return (char*)s->gui+17+21*s->status;
}
static void draw(State *s,int reset){
    const u8 *t=tab(s);
    char line[48];
    s->open=PAINTING;
    s->painted=0;
    osd_lock(1);
    if(reset)osd_clear(1);
    panel(s->row);
    append(append(line,"EXS  "),(char*)t+2);
    text(12,line);
    for(unsigned i=0;i<rows(s);i++){
        const u8 *r=row(s,i);
        int k=index_of(*r);
        char *p=append(line,i==s->row?"> ":"  ");
        p=append(p,(char*)r+4);
        while(p<line+14)*p++=' ';
        *p=0;
        if(k==FORMAT)append(p,hal_raw()==2?"RAW+JPG":hal_raw()?"RAW":"JPG");
        else if(*r==RAW_EXIF)append(p,EXIF(s)?"ON":"OFF");
        else if(k==ISO || k==MIN_ISO || k==MAX_ISO){
            unsigned n=iso[s->pref[k]];
            if(n)number(p,n);
            else append(p,s->pref[EXT]?"AUTO":"STOCK");
        }else if(*r==9)append(p,status(s));
        else if(*r==5 && r[16]=='Z' && r[17]=='2')append(p,"Z2 V1.0B3");
        else append(p,(char*)r+16+(k>=0 && s->pref[k]?10:0));
        text(40+24*i,line);
    }
    text(168,s->status==READY?(char*)s->gui+17:status(s));
    osd_lock(0);
    s->open=VISIBLE;
}
void live_overlay(void);
static void close_menu(State *s){
    s->open=PAINTING;
    s->quick=s->painted=0;
    osd_lock(1);osd_clear(1);osd_lock(0);
    stock_redraw(1);
    s->open=CLOSED;
    live_overlay();
}
static void change(State *s,int k){
    u8 *p=s->pref;
    if(k==FORMAT)hal_toggle_raw();
    else if(k==ISO){
        if(++p[k]>13)p[k]=0;
    }else if(k==MIN_ISO){
        if(++p[k]>p[MAX_ISO])p[k]=1;
    }else if(k==MAX_ISO){
        if(++p[k]>13)p[k]=p[MIN_ISO];
    }else{
        p[k]^=1;
        if(k==EXT && p[k])p[ISO]=0;
    }
    save(s);
}
extern unsigned stock_key(void);
extern void stock_set_key(unsigned);
static const unsigned key_labels[]={0x1bca84,0x1bc8f4,0x1bc930,0x1bc994,0x1bca98,0x1bcc50};
static const unsigned key_menu[]={0x72,0x25,6,14,(unsigned)key_labels};
const unsigned *key_table(void){return state()?key_menu:0;}
unsigned key_choice(void){
    State *s=state();
    return s && s->pref[FLASH]?5:stock_key();
}
void key_set(unsigned choice){
    State *s=state();
    if(choice<5)stock_set_key(choice);
    if(s && choice<=5 && s->pref[FLASH]!=(choice==5)){
        s->pref[FLASH]=choice==5;
        save(s);
    }
}
int key(unsigned code){
    State *s=state();
    if(!available() || U32(0x1fc2a64)){
        if(s)s->open=s->painted=0;
        return 0;
    }
    if(!s && (code==0xe2 || code==0xc9))s=load();
    if(!s)return 0;
    if(!s->open){
        if(code!=0xe2 && !(code==0xc9 && s->pref[FLASH]))return 0;
        s->quick=code==0xc9;
        s->tab=s->quick;s->row=0;
        U8(0x1fd7158)=0;
    }else if(code==0xea || code==0x77){
        /* 14A218 and 14A560 both inspect the E2 latch. Neither companion
         * is another OK press. Do not send it to the stock long-press UI. */
        return 1;
    }else if(code==0xc5 || code==0xc6 || code==0x79 || code==0x7c){
        return 1;
    }else if(code==0xe1 || code==0xc9){
        close_menu(s);return 1;
    }else if(code==0xe3 || code==0xe4 || code==0xe6 || code==0xe7){
        int left=code==0xe3 || code==0xe6;
        int n=s->gui[6];
        s->tab=left?(s->tab?s->tab-1:n-1):(s->tab+1==n?0:s->tab+1);
        s->row=0;
    }else if(code==0x7a || code==0x7b || code==0x7d || code==0x7e){
        int n=rows(s);
        if(code==0x7a || code==0x7d){
            if(s->row)s->row--;
            else if(!s->pref[STOP])s->row=n-1;
        }else if(s->row+1<n)s->row++;
        else if(!s->pref[STOP])s->row=0;
    }else if(code==0xe2){
        const u8 *r=row(s,s->row);
        if(*r==4){close_menu(s);return 1;}
        int k=index_of(*r);
        if(*r==RAW_EXIF){EXIF(s)^=1;save(s);}
        else if(k>=0 && hal_has(r[2]|r[3]<<8))change(s,k);
    }else{
        /* Ignore idle dispatch slots. Let the original handler perform
         * release housekeeping without asking it to close the panel. */
        if(code==0xe0 || code==0xc0 || code==0x73 || code==0x74 ||
           code==0x78 || code==0x70 || code==0x7f || code==0xcc)return 0;
        close_menu(s);
        return 0;
    }
    if(available() && !U32(0x1fc2a64))draw(s,1);
    else s->open=CLOSED;
    return 1;
}
void display(void){
    State *s=state();
    if(!s || s->open==PAINTING)return;
    if(!available()){
        s->open=s->painted=0;
        return;
    }
    if(s->open && !U32(0x1fc2a64) && erased())draw(s,0);
}
/* 10D7D0 follows live AE publication at 171820. Use the high-contrast
 * palette from the menu. Skip unchanged frames while both margins survive. */
void live_overlay(void){
    State *s=state();
    if(!s || s->open || !available() || U32(0x1fc2a64) || U8(0x1fd83d5))return;
    char line[32];
    char *p=line;
    if(s->pref[METER] && AE(0x214)==1){
        unsigned selected=AE(0x238), measured=s->metered;
        if(!measured)measured=AE(0x70);
        int ev=selected==~0u || !selected || U8(0x1fc07d8) ? 99 :
            thirds(s->metered?s->selected:selected,measured);
        if(ev!=99){
            p=append(p,ev<0?"M -":"M +");
            if(ev<0)ev=-ev;
            *p++='0'+ev/3;*p++='.';*p++="037"[ev%3];
            p=append(p,"EV ");
        }else p=append(p,"M --.-EV ");
    }
    if(s->pref[ISO] || s->pref[EXT]){
        extern unsigned tag_iso(unsigned);
        /* The M monitor path resets +84 to 100 before publishing +1c8. */
        unsigned command=AE(0x214)==1?AE(0x1c8):AE(0x84);
        if(s->pref[ISO] || command)p=number(append(p,"ISO "),tag_iso(command));
    }
    int show=p!=line;
    if(!show && !s->painted)return;
    unsigned id=crc((u8 *)line,p-line);
    B3 *b=(B3 *)s;
    if(show && s->painted && b->last_line==id &&
       U8(0x10000800+48*192+35)==0x22 && U8(0x10000800+69*192+120)==0x22)return;
    osd_lock(1);
    if(!s->open && available()){
        osd_rect(54,32,236,56,show?2:0);
        if(show)osd_text(line,32,58,0x10110100);
        b->last_line=id;
        s->painted=show;
    }
    osd_lock(0);
}
