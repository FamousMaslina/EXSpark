/* EXSpark HAL V1.1, C-720UZ E0031030 application adapter. */
/* Double each nibble horizontally. Use the same two inks as RAW ARMED.
 * Compare both planes against our last frame before accepting navigation. */
static volatile u8 *plane(unsigned n){
    return (volatile u8 *)((n?0xc0ff6280:0xc0fec500)+31*160+16);
}
static int intact(void){
    for(u32 n=0;n<2;n++){
        volatile u8 *p=plane(n);
        for(u32 y=0;y<HEIGHT;y++,p+=160)
            for(u32 x=0;x<WIDTH;x++)
                if(p[x]!=(M.open?M.panel[y][x]:0))return 0;
    }
    return 1;
}
static void hide(void){
    if(!M.open)return;
    for(u32 n=0;n<2;n++){
        volatile u8 *p=plane(n);
        for(u32 y=0;y<HEIGHT;y++,p+=160)
            for(u32 x=0;x<WIDTH;x++)
                if(p[x]==M.panel[y][x])p[x]=0;
    }
    M.open=0;
}
