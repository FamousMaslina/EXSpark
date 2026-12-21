#include "sdk/screen.h"
#include "font.h"
static void point(ex_surface *s,int x,int y,int c){
    ex_rect r=s->clip;
    if(x<r.x || y<r.y || x>=r.x+r.w || y>=r.y+r.h || x>=s->width || y>=s->height || c>7)return;
    uint8_t *p=s->pixels+y*s->pitch+x;
    if(*p==c)return;
    *p=c;
    ex_rect *d=&s->dirty;
    if(!d->w){*d=(ex_rect){x,y,1,1};return;}
    if(x<d->x){d->w+=d->x-x;d->x=x;}
    if(y<d->y){d->h+=d->y-y;d->y=y;}
    if(x>=d->x+d->w)d->w=x-d->x+1;
    if(y>=d->y+d->h)d->h=y-d->y+1;
}
static void line(ex_surface *s,int x,int y,int a,int b,int c){
    int dx=a>x?a-x:x-a,dy=b>y?y-b:b-y,sx=x<a?1:-1,sy=y<b?1:-1;
    for(int err=dx+dy;;){
        point(s,x,y,c);
        if(x==a && y==b)break;
        int e=err*2;
        if(e>=dy){err+=dy;x+=sx;}
        if(e<=dx){err+=dx;y+=sy;}
    }
}
int ex_draw_to(uint32_t op,void *arg,uint32_t bytes){
    if(!arg || bytes!=sizeof(ex_draw_command))return EX_INVALID;
    ex_draw_command *d=arg;
    ex_surface *s=d->surface;
    int x=d->x,y=d->y,a=d->x2,b=d->y2,c=d->color;
    if(!s || !s->pixels || !s->width || s->pitch<s->width || !s->height ||
       s->width>1024 || s->height>1024 || c>7)return EX_INVALID;
    if(op==EX_PIXEL)point(s,x,y,c);
    else if(op==EX_LINE)line(s,x,y,a,b,c);
    else if(op==EX_CIRCLE){
        int i=d->value,j=0,e=1-i;
        if(i>1024)return EX_INVALID;
        while(i>=j){
            for(int u=-1;u<=1;u+=2)for(int v=-1;v<=1;v+=2){
                point(s,x+u*i,y+v*j,c);point(s,x+u*j,y+v*i,c);
            }
            j++;
            if(e<0)e+=2*j+1;else{i--;e+=2*(j-i)+1;}
        }
    }else if(op==EX_TEXT || op==EX_MEASURE_TEXT){
        if(!d->text)return EX_INVALID;
        unsigned n=0;
        for(;d->text[n];n++){
            if(n>=160)return EX_INVALID;
            if(op==EX_MEASURE_TEXT)continue;
            unsigned ch=(uint8_t)d->text[n],k=0;
            const uint8_t *glyph;
            if(d->font)glyph=d->font+5*ch;
            else{
                if(ch>='a' && ch<='z')ch-=32;
                while(font_keys[k] && (unsigned)font_keys[k]!=ch)k++;
                glyph=font[font_keys[k]?k:0];
            }
            for(int i=0;i<5;i++)for(int j=0;j<8;j++)if(glyph[i]&(1<<j))point(s,x+i,y+j,c);
            x+=6;
        }
        d->value=n*6;
    }else{
        if(a<x || b<y || a-x>=1024 || b-y>=1024)return EX_INVALID;
        if(op==EX_ICON && !d->bitmap)return EX_INVALID;
        if(op!=EX_ICON && op!=EX_FILL && op!=EX_OUTLINE && op!=EX_PROGRESS && op!=EX_CHECKBOX)return EX_UNSUPPORTED;
        for(int j=y;j<=b;j++)for(int i=x;i<=a;i++){
            int set=(i==x || j==y || i==a || j==b);
            if(op==EX_ICON)point(s,i,j,d->bitmap[(j-y)*(a-x+1)+i-x]);
            else if(set || op==EX_FILL || (op==EX_PROGRESS && (i-x)*100<(a-x)*d->value))point(s,i,j,c);
        }
        if(op==EX_CHECKBOX && d->value){line(s,x,y,a,b,c);line(s,x,b,a,y,c);}
    }
    return EX_OK;
}
