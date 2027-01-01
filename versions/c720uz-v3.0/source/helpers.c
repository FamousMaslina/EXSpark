/* Compiled only for the helpers referenced at final link. */
#include <stdint.h>
typedef uint32_t u;
typedef unsigned char byte;
#ifdef NEED_memcpy
void *__c1_memcpy(byte *d,const byte *s,u n) {
    for (u i=0;i<n;++i) d[i]=s[i];
    return d;
}
#endif
#ifdef NEED_memmove
void *__c1_memmove(byte *d,const byte *s,u n) {
    if ((u)d<(u)s) {
        for(u i=0;i<n;++i) d[i]=s[i];
    } else {
        while(n){ --n; d[n]=s[n]; }
    }
    return d;
}
#endif
#ifdef NEED_memset
void *__c1_memset(byte *d,int x,u n) {
    for (u i=0;i<n;++i) d[i]=(byte)x;
    return d;
}
#endif
#ifdef NEED_ctpop
u __c1_ctpop(u x) {
    /* Stop LLVM from converting this implementation into a call to itself. */
    volatile u mask=0x55555555;
    x -= (x>>1)&mask;
    x = (x&0x33333333)+((x>>2)&0x33333333);
    return (((x+(x>>4))&0x0f0f0f0f)*0x1010101)>>24;
}
#endif
#ifdef NEED_bswap
u __c1_bswap(u x) {
    volatile u y=x;
    return y<<24 | (y&0xff00)<<8 | (y>>8&0xff00) | y>>24;
}
#endif
#ifdef NEED_abs
u __c1_abs(u x) { volatile u sign=x>>31; return sign ? -x : x; }
#endif
#ifdef NEED_ctlz
u __c1_ctlz(u x) {
    u n=0;
    for(volatile u mask=0x80000000;mask && !(mask&x);mask>>=1) ++n;
    return n;
}
#endif
#ifdef NEED_cttz
u __c1_cttz(u x) {
    u n=0;
    for(volatile u mask=1;mask && !(mask&x);mask<<=1) ++n;
    return n;
}
#endif
#if defined(NEED_udiv)||defined(NEED_urem)||defined(NEED_sdiv)||defined(NEED_srem)
static u divide(u a,u b,int remainder) {
    u q=0,r=0;
    for(u i=32;i;--i) {
        r=(r<<1)|((a>>(i-1))&1);
        q<<=1;
        if(r>=b){r-=b; q|=1;}
    }
    return remainder?r:q;
}
static u mag(u x) {return x>>31?-x:x;}
#ifdef NEED_udiv
u __c1_udiv(u a,u b){return divide(a,b,0);}
#endif
#ifdef NEED_urem
u __c1_urem(u a,u b){return divide(a,b,1);}
#endif
#ifdef NEED_sdiv
u __c1_sdiv(u a,u b){u q=divide(mag(a),mag(b),0);return (a^b)>>31?-q:q;}
#endif
#ifdef NEED_srem
u __c1_srem(u a,u b){u r=divide(mag(a),mag(b),1);return a>>31?-r:r;}
#endif
#endif
