#include "../fw-rc2-v3.0/bridge.h"
/* The paired GUI covers complete words. Convert five logical columns
 * into ten packed samples with a single read and write per halfword. */
void panel_row(unsigned y,const uint8_t *row) {
    volatile uint16_t *d=(volatile uint16_t *)0x1000000+92*y+4;
    for(unsigned i=0;i<210;i+=5,d+=2){
        unsigned left=0,right=0;
        if(row){
            unsigned edge=row[i+2]&7;
            left=(row[i]&7)*4608u+(row[i+1]&7)*72u+edge;
            right=(edge<<12)+(row[i+3]&7)*576u+(row[i+4]&7)*9u;
        }
        d[0]=(d[0]&0x8000)|left;
        d[1]=(d[1]&0x8000)|right;
    }
}
/* A row is synchronous. 0 installs, 1 refreshes, 2 retires. Preserve
 * packed neighbours, high bits and Olympus changes on retirement. */

__attribute__((used, externally_visible)) void paint(unsigned x,unsigned y,unsigned n,const uint8_t *row,uint8_t *save,unsigned op){
    if(!(FLAGS&READY)||op>2||(op&&!save)||y>=240||x>=230||n>230-x||WORD(0x17dd904)!=184)return;
    if(!save&&x==10&&n==210){panel_row(y,row);return;}
    for(unsigned i=0;i<n;i++){
        unsigned next=0;
        for(unsigned j=0;j<2;j++){
            unsigned a=2*(x+i)+j,w=(a*205)>>10,shift=12-3*(a-w*5);
            volatile uint16_t *d=(volatile uint16_t *)0x1000000+y*92+w;
            unsigned v=*d,old=(v>>shift)&7,color=row?row[i]&7:0;
            unsigned under=old;
            if(op && old==color){
                under=(save[i]>>(j*3))&7;
                if(op==2)color=under;
            }else if(op==2)color=old;
            next|=under<<(j*3);
            if(old!=color)*d=v^((old^color)<<shift);
        }
        if(save)save[i]=next;
    }
}
