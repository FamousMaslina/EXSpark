#include "sdk/image.h"
static uint16_t clamp10(int v){return v<0?0:v>1023?1023:v;}
static unsigned distance(unsigned a,unsigned b){return a>b?a-b:b-a;}
int ex_process(uint32_t op,void *arg,uint32_t bytes){
    ex_image *a=arg;
    if(op>=EX_FILTER_COUNT)return EX_UNSUPPORTED;
    if(!a || bytes!=sizeof(*a) || !a->src || !a->dst || !a->width || !a->height ||
       a->width>4096 || a->height>4096 || a->pitch>65536 || a->out_pitch>65536)return EX_INVALID;
    unsigned w=a->width,h=a->height,n=op==EX_MATRIX?3*w:w;
    if(a->pitch<n || a->out_pitch<(op==EX_BOX2?w/2:n))return EX_INVALID;
    if((op==EX_SMOOTH || op==EX_DEFECT || op==EX_NOISE || op==EX_BOX2) && a->src==a->dst)return EX_INVALID;
    int32_t *p=a->p;
    for(unsigned i=0;i<9;i++)if(p[i]<-16384 || p[i]>16384)return EX_INVALID;
    if((op==EX_DEFECT && p[0]<0) || (op==EX_LUT && !a->lut) || (op==EX_CLAMP && p[0]>p[1]) ||
       (op==EX_BOX2 && ((w|h)&1)) || (op==EX_GRAIN && (p[0]<0 || p[0]>1023)))return EX_INVALID;
    a->samples=a->noise=0;
    for(unsigned y=0;y<h;y++){
        const uint16_t *s=a->src+y*a->pitch;
        uint16_t *d=a->dst+(op==EX_BOX2?y/2:y)*a->out_pitch;
        for(unsigned x=0;x<w;x++){
            unsigned phase=(((y&1)*2+(x&1))^a->phase)&3;
            int v=s[x];
            if(op==EX_MATRIX){
                int r=s[3*x],g=s[3*x+1],b=s[3*x+2];
                if((r|g|b)>1023)return EX_INVALID;
                for(unsigned i=0;i<3;i++)d[3*x+i]=clamp10((p[3*i]*r+p[3*i+1]*g+p[3*i+2]*b+2048)>>12);
                continue;
            }
            if(v>1023)return EX_INVALID;
            switch(op){
            case EX_GAIN:v=(v*p[phase]+128)>>8;break;
            case EX_BLACK:v-=p[phase];break;
            case EX_LUT:v=a->lut[v];break;
            case EX_CONTRAST:v=512+p[1]+(((v-512)*p[0]+128)>>8);break;
            case EX_CLAMP:v=v<p[0]?p[0]:v>p[1]?p[1]:v;break;
            case EX_NOISE:case EX_SMOOTH:case EX_DEFECT:
                if(x>=2 && x+2<w && y>=2 && y+2<h){
                    unsigned mean=(s[x-2]+s[x+2]+s[(int)x-2*(int)a->pitch]+s[x+2*a->pitch]+2u)>>2;
                    unsigned delta=distance(v,mean);
                    if(op==EX_NOISE){
                        if(UINT32_MAX-a->noise<delta)return EX_SPACE;
                        a->noise+=delta;a->samples++;
                    }else if(op==EX_SMOOTH)v=(v+mean+1)>>1;
                    else if(delta>(unsigned)p[0])v=mean;
                }
                break;
            case EX_GRAIN:
                a->seed=a->seed*1664525u+1013904223u;
                v+=(((int)(a->seed>>16)-32768)*p[0])>>15;break;
            case EX_BOX2:
                if(!(x&1))d[x/2]=clamp10((s[x]+s[x+1]+s[x+a->pitch]+s[x+1+a->pitch]+2)>>2);
                continue;
            }
            d[x]=clamp10(v);
        }
        if(op==EX_BOX2)y++;
    }
    return EX_OK;
}
