/* EXSLUA3 integer VM. No target addresses or native pointer operands.
 * A port supplies xl_page, xl_supports and xl_native. The caller owns all memory. */
#pragma once
#include "services.h"
enum xl_result { XL_MORE, XL_DONE, XL_BAD, XL_OOM, XL_IO, XL_DENIED, XL_CANCEL, XL_TIMEOUT, XL_SAVE_ERROR, XL_ABI };
enum xl_opcode { I_INT=1,I_STR,I_BOOL,I_NIL,I_GET,I_SET,I_CALL,I_ADD,I_SUB,I_MUL,I_DIV,I_FLOOR,I_MOD,
    I_EQ,I_NE,I_LT,I_LE,I_GT,I_GE,I_CONCAT,I_NOT,I_NEG,I_JMP,I_FALSE,I_TRUE,I_DUP,I_POP,I_RETURN,I_USER,I_ENTER,I_HAS,I_INDEX,I_AGET,I_ASET };
#define XNIL 0x80000000u
#define XFALSE (XNIL+1)
#define XTRUE (XNIL+2)
struct xl_vm {
    unsigned code,globals,limit,pc,sp,fp,floor,enter,ret,line,fuel;
    unsigned data[];
};
static const unsigned char *xl_page(unsigned page);
static int xl_supports(unsigned id);
static unsigned xl_native(unsigned id,unsigned value,unsigned second,unsigned *result);
static unsigned xl_word(const unsigned char *p){
    return ((unsigned)p[0]<<24)|(p[1]<<16)|(p[2]<<8)|p[3];
}
static int xl_num(unsigned x){return x<XNIL || x>XTRUE;}
static int xl_truth(unsigned x){return x!=XNIL && x!=XFALSE;}
static unsigned xl_init(struct xl_vm *v,unsigned capacity,unsigned words,unsigned globals,unsigned bytes){
    if(!words || words>524288)return XL_BAD;
    if(!bytes)bytes=capacity;
    if(bytes>capacity || (bytes&3) || bytes<64 || globals>=bytes/4)return XL_OOM;
    v->limit=bytes/4;v->code=words;v->globals=v->floor=v->sp=globals;
    v->pc=v->fp=v->enter=v->line=v->fuel=0;
    for(unsigned i=0;i<globals;i++)v->data[i]=XNIL;
    return XL_MORE;
}
/* Frames sit below the operand stack. Three protected words save the
 * previous frame, stack floor and return PC. Never recurse on the C stack. */
static unsigned xl_slice(struct xl_vm *v){
    unsigned *d=v->data;
    unsigned page=v->pc/62;
    if(v->pc>=v->code)return XL_BAD;
    const unsigned char *p=xl_page(page);
    if(!p)return XL_IO;
    for(unsigned count=0;count<64;count++){
        unsigned off=v->pc-page*62;
        if(v->pc>=v->code)return XL_BAD;
        if(off>=62)return XL_MORE;
        if(++v->fuel>1000000)return XL_TIMEOUT;
        const unsigned char *q=p+8*off;
        unsigned op=q[0],n=q[1],arg=xl_word(q+4),x=arg,y=0;
        v->line=q[2]*256u+q[3];v->pc++;
        unsigned avail=v->sp-v->floor;
        if(op==I_JMP || op==I_FALSE || op==I_TRUE || op==I_USER){
            if((arg&7) || arg/8>=v->code)return XL_BAD;
            arg/=8;
        }
        if(v->enter){
            if(op!=I_ENTER || n+1!=v->enter || arg<n)return XL_BAD;
            unsigned base=v->sp-n;
            if(arg>v->limit-base || v->limit-base-arg<3)return XL_OOM;
            while(v->sp<base+arg)d[v->sp++]=XNIL;
            d[v->sp++]=v->fp;d[v->sp++]=v->floor;d[v->sp++]=v->ret;
            v->fp=base;v->floor=v->sp;v->enter=0;
            continue;
        }
        if(op==I_INT){if(!xl_num(arg))return XL_BAD;}
        else if(op==I_NIL)x=XNIL;
        else if(op==I_BOOL)x=arg?XTRUE:XFALSE;
        else if(op==I_HAS)x=xl_supports(arg)?XTRUE:XFALSE;
        else if(op==I_INDEX){
            if(!avail || !xl_num(x=d[--v->sp]) || x-1>=arg || x>v->limit)return XL_BAD;
            x--;
        }else if(op==I_GET || op==I_SET || op==I_AGET || op==I_ASET){
            if(op==I_AGET || op==I_ASET){
                if(op==I_ASET){
                    if(!avail || !xl_num(y=d[--v->sp]))return XL_BAD;
                    avail--;
                }
                if(!avail)return XL_BAD;
                unsigned i=d[--v->sp];
                if(i>=v->limit || (arg&~XNIL)>=v->limit)return XL_BAD;
                arg+=i;
            }
            if(arg&XNIL){
                arg&=~XNIL;
                if(v->floor==v->globals || arg>=v->floor-v->fp-3)return XL_BAD;
                arg+=v->fp;
            }else if(arg>=v->globals)return XL_BAD;
            if(op==I_ASET){d[arg]=y;continue;}
            if(op==I_SET){
                if(!avail)return XL_BAD;
                d[arg]=d[--v->sp];continue;
            }
            x=d[arg];
        }else if(op==I_USER){
            if(n>avail || arg>=v->code)return XL_BAD;
            v->ret=v->pc;v->pc=arg;v->enter=n+1;continue;
        }else if(op==I_RETURN){
            if(avail!=1)return XL_BAD;
            if(v->floor==v->globals)return XL_DONE;
            x=d[v->sp-1];v->sp=v->fp;v->fp=d[v->floor-3];
            v->pc=d[v->floor-1];v->floor=d[v->floor-2];
        }else if(op==I_CALL){
            unsigned arity=arg==XL_SCRATCH_WRITE?2:((arg>=XL_SLEEP && arg<=XL_PRINT)||arg==XL_SCRATCH_READ || arg==XL_WB_SAMPLE);
            if(!xl_supports(arg) || n!=arity || n>avail)return XL_DENIED;
            unsigned second=0;
            if(n==2){second=d[--v->sp];if(!xl_num(second))return XL_BAD;}
            if(n){y=d[--v->sp];if(!xl_num(y))return XL_BAD;}
            if(v->sp>=v->limit)return XL_OOM;
            unsigned rc=xl_native(arg,y,second,&x);
            if(rc)return rc;
            d[v->sp++]=x;
            if(arg==XL_SHOOT || (arg==XL_SLEEP && y))v->fuel=0;
            return XL_MORE;
        }else if(op==I_JMP){v->pc=arg;continue;}
        else if(op>=I_ADD && op<=I_GE){
            if(avail<2)return XL_BAD;
            y=d[--v->sp];x=d[--v->sp];
            if(op==I_EQ || op==I_NE)x=((x==y)==(op==I_EQ))?XTRUE:XFALSE;
            else{
                if(!xl_num(x)||!xl_num(y))return XL_BAD;
                int a=(int)x,b=(int)y;
                if(op==I_ADD)x+=y;
                else if(op==I_SUB)x-=y;
                else if(op==I_MUL)x*=y;
                else if(op<=I_MOD){
                    if(!b)return XL_BAD;
                    int quotient=a/b,rem=a%b;
                    if(rem && (a<0)!=(b<0) && op!=I_DIV){quotient--;rem+=b;}
                    x=(unsigned)(op==I_MOD?rem:quotient);
                }else x=(op==I_LT?a<b:op==I_LE?a<=b:op==I_GT?a>b:a>=b)?XTRUE:XFALSE;
                if(op<=I_MOD && !xl_num(x))return XL_BAD;
            }
        }else{
            if(!avail)return XL_BAD;
            x=d[v->sp-1];
            if(op!=I_DUP)v->sp--;
            if(op==I_TRUE || op==I_FALSE){
                if(xl_truth(x)==(op==I_TRUE))v->pc=arg;
                continue;
            }
            if(op==I_POP)continue;
            if(op==I_NOT)x=xl_truth(x)?XFALSE:XTRUE;
            else if(op==I_NEG){if(!xl_num(x)||!xl_num(0u-x))return XL_BAD;x=0u-x;}
            else if(op!=I_DUP)return XL_BAD;
        }
        if(v->sp>=v->limit)return XL_OOM;
        d[v->sp++]=x;
    }
    return XL_MORE;
}
