
/* Bounded EXSLUA2 interpreter, one context. No arbitrary pointers or
 * native calls in the bytecode. Only executes in an eligible preview. */
#include "raw.h"

#include "osd_memory.h"
#include "exposure.h"
enum {INT=1,STR,BOOL,NIL,GET,SET,CALL,ADD,SUB,MUL,DIV,FLOOR,MOD,EQ,NE,LT,LE,
      GT,GE,CONCAT,NOT,NEG,JMP,JFALSE,JTRUE,DUP,POP,RETURN};
enum {DELAY=1,PRINT,CLEAR,LIVE,TICKS,CLAIM,SIZE,AT,TEXT,RELEASE,DRAW};
#define NONE 0x80000000u
#define FALSE (NONE+1)
#define TRUE (NONE+2)
#define STRING (NONE+3)
#define vm (work()->interpreter)

void script_reset(void){
    claims[SCRIPT].w=0;vm.sp=vm.pc=vm.wait=vm.w=vm.h=vm.label[0]=0;
    for(unsigned i=0;i<8;i++)vm.vars[i]=NONE;
}
void script_draw(void){
    if(vm.label[0])osd_add(SCRIPT,vm.x,vm.y,vm.label,5);
}
static unsigned execute(unsigned *s){
    unsigned count=program[4]&65535;
    for(unsigned budget=0;budget<40;budget++){
        if(vm.pc>=count)return 0;
        uint32_t *cmd=program+8+2*vm.pc++;
        unsigned op=cmd[0]>>24,k=(cmd[0]>>16)&255,v=cmd[1],n=vm.sp;

        if(op==INT){if(v>=NONE)return 0;}
        else if(op==STR){
            if(v>=program[5])return 0;
            v+=STRING;
        }else if(op==BOOL)v=v?TRUE:FALSE;
        else if(op==NIL)v=NONE;
        else if(op==GET||op==SET){
            if(k>=8)return 0;
            if(op==SET){if(!n)return 0;vm.vars[k]=s[--vm.sp];continue;}
            v=vm.vars[k];
        }else if(op==CALL){
            if(k>n||k>3)return 0;
            n-=k;
            unsigned *arg=s+n;
            unsigned a=k?arg[0]:0,b=k>=2?arg[1]:0;
            struct rect r=claims[SCRIPT];
            if(v==DELAY){if(k!=1||a>65535)return 0;vm.wait=a;v=NONE;}
            else if(v==LIVE)v=TRUE;
            else if(v==TICKS)v=UI.snapshot.ticks;
            else if(v==CLEAR||v==RELEASE){if(v==RELEASE)claims[SCRIPT].w=0;vm.label[0]=0;v=NONE;}
            else if(v==SIZE){vm.w=a;vm.h=b;v=NONE;}
            else if(v==CLAIM||v==AT){
                unsigned id=v==CLAIM?claim(SCRIPT,a,0,0,vm.w?vm.w:5,vm.h?vm.h:9):
                                     claim(SCRIPT,CUSTOM,a,b,vm.w,vm.h);
                if(id)vm.label[0]=0;
                v=id?id:NONE;
            }else if((v==PRINT&&k==1)||((v==TEXT||v==DRAW)&&k==3)){
                unsigned val=arg[k-1],len=0;
                char tmp[14];
                if(val>=STRING){
                    unsigned off=val-STRING;
                    char *pool=(char *)(program+8+2*count);
                    for(;;){
                        if(off>=program[5]||len>=14)return 0;
                        if(!(tmp[len]=pool[off++]))break;
                        len++;
                    }
                }else if(val<NONE){
                    len=decimal(tmp,val)-tmp;tmp[len]=0;
                }else return 0;
                if(v==PRINT||v==DRAW){
                    unsigned id=v==DRAW?claim(SCRIPT,CUSTOM,a,b,5*len,9):
                                        claim(SCRIPT,AUTO_SLOT,0,0,5*len,9);
                    if(!id)return 0;
                    r=claims[SCRIPT];a=b=0;
                }
                if(5*len>r.w||9>r.h||a>r.w-5*len||b+9>r.h||b>240)return 0;
                vm.x=a;vm.y=b;
                do {vm.label[len]=tmp[len];}while(len--);
                v=TRUE;
            }else return 0;
        }else if(op==JMP){vm.pc=v;continue;}
        else if(op==RETURN)return 2;
        else if(!n)return 0;
        else{
            unsigned a=s[--n],t=a!=NONE&&a!=FALSE;
            if(op==JTRUE||op==JFALSE||op==POP){
                vm.sp=n;
                if((op==JTRUE&&t)||(op==JFALSE&&!t))vm.pc=v;
                continue;
            }
            if(op==DUP){v=a;n++;}
            else if(op==NOT)v=t?FALSE:TRUE;
            else{
                if(!n)return 0;
                unsigned b=a;a=s[--n];
                if(op==EQ||op==NE)v=((a==b)==(op==EQ))?TRUE:FALSE;
                else if(a>=NONE||b>=NONE)return 0;
                else if(op==ADD)v=a+b;
                else if(op==SUB)v=a-b;
                else if(op==MOD&&b)v=a-quotient(a,b)*b;
                else if(op>=LT&&op<=GE)v=(op==LT?a<b:op==LE?a<=b:op==GT?a>b:a>=b)?TRUE:FALSE;
                else return 0;
                if(v>=NONE&&op<EQ)return 0;
            }
        }
        if(n>=6)return 0;
        s[n]=v;vm.sp=n+1;
        if(vm.wait)return 1;
    }
    return 1;
}
/* Only the on-screen position and text can change this one-line layer. */
static __attribute__((noinline)) unsigned signature(void){
    return checksum(vm.label,sizeof vm.label) ^ (vm.x+claims[SCRIPT].x) ^
           ((vm.y+claims[SCRIPT].y)<<8);
}
__attribute__((noinline)) void script_tick(void){
    if(!UI.active||!UI.lua)return;
    if(vm.wait&&--vm.wait)return;
    unsigned frame=signature();
    unsigned result=execute(vm.stack);
    if(result!=1||frame!=signature())exposure_hide(0);
    if(result!=1){
        UI.active=0;script_reset();UI.status=result?"SCRIPT FINISHED":"SCRIPT ERROR";
    }
}
