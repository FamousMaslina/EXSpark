#include "b3.h"

extern unsigned stock_write(const void *,unsigned);
enum { RAW_BYTES=0x599000, SECTOR=512, PREFIX=RAW_BYTES-SECTOR };

/* Last 512 bytes contain 88 sample bytes and 424 non-image bytes.
 * The first 216 padding bytes were identical on the eight reference frames.
 * Two marker bytes, Exif signature, little-endian TIFF and trailing CRC32. */
static void put16(u8 *p,unsigned n){p[0]=n;p[1]=n>>8;}
static void put32(u8 *p,unsigned n){put16(p,n);put16(p+2,n>>16);}
static void field(u8 *p,unsigned tag,unsigned type,unsigned count,unsigned value){
    put16(p,tag);put16(p+2,type);put32(p+4,count);put32(p+8,value);
}
static void string(u8 *p,const char *q){while(*q)*p++=*q++;}
static void encode(u8 *t,unsigned us,unsigned f,unsigned speed,unsigned mode){
    for(int i=-8;i<208;i++)t[i]=0;
    string(t-8,"Z2Exif");
    string(t,"II");put16(t+2,42);put32(t+4,8);
    put16(t+8,4);
    field(t+10,271,2,sizeof("Konica Minolta"),160);
    field(t+22,272,2,sizeof("DiMAGE Z2"),176);
    field(t+34,305,2,sizeof("EXS-Z2 V1.0B3"),188);
    field(t+46,34665,4,1,64);
    put16(t+64,6);
    field(t+66,33434,5,1,144);
    field(t+78,33437,5,1,152);
    field(t+90,34850,3,1,mode);
    field(t+102,34855,3,1,speed);
    field(t+114,36864,7,4,0x30333230); /* 0230 */
    field(t+126,41986,3,1,mode==1);
    put32(t+144,us);put32(t+148,1000000);
    put32(t+152,f);put32(t+156,10);
    string(t+160,"Konica Minolta");
    string(t+176,"DiMAGE Z2");
    string(t+188,"EXS-Z2 V1.0B3");
    put32(t+204,crc(t-8,212));
}

unsigned raw_write(const u8 *src,unsigned n){
    unsigned kind=U8(0x1fd71aa);
    State *s=state();
    if((kind!=2 && kind!=3) || n!=RAW_BYTES || !s || !EXIF(s))
        return stock_write(src,n);
    /* Native capture result copied by 0x12e618, not live preview gain.
     * The camera's M/P/A/S codes coincide with Exif ExposureProgram. */
    unsigned us=U32(0x1fc4b4c),f=U32(0x1fc4b50),speed=U32(0x1fc4b54),mode=AE(0x214);
    if(!us || us>30000000 || f<28 || f>80 || speed<1 || speed>800 || mode<1 || mode>4)
        return stock_write(src,n);
    const u8 *last=src+PREFIX;
    for(unsigned j=88;j<304;j+=4)
        if(*(const u32 *)(last+j)!=0xb84de22d)return stock_write(src,n);
    u8 *tail=(u8 *)((unsigned)((B3 *)s)->tail | 0x10000000u);
    for(unsigned j=0;j<SECTOR;j++)tail[j]=last[j];
    encode(tail+96,us,f,speed,mode);
    unsigned written=stock_write(src,PREFIX);
    if(written!=PREFIX || U32(0x1fd0efc))return written;
    return written+stock_write(tail,SECTOR);
}
