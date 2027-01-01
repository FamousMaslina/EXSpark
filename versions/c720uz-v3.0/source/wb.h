/* Application state lives in USER BSS. Publish a gain pair and matrix
 * together in a single aligned 32-bit store. Bits 20..22 store 7-index. */
extern unsigned tag_value(unsigned base,unsigned tag,unsigned zero,unsigned index);
extern unsigned param_get(unsigned base,unsigned id);
extern void paint(void);
static const u8 kelvin[9][10]={"OLYMPUS","3000 K","3700 K","4000 K","4500 K",
                              "5500 K","6500 K","7500 K","LOCKED"};
static u32 pack_wb(u32 r,u32 b,u32 i){
    if(r<32 || b<32 || r>768 || b>768 || i>6)return 0;
    return r|(b<<10)|((7-i)<<20);
}
static u32 gain(u32 tag){return tag_value(0xc00c3000,tag,0,0)&65535;}
static int choose_wb(void){
    if(M.wb_mode>=7){M.override=0;M.wb_mode=0;return 1;}
    u32 t=M.wb_mode*32;
    u32 v=pack_wb(gain(0x192+t)*gain(0x5bf2+t)>>8,
                  gain(0x1a2+t)*gain(0x5c02+t)>>8,M.wb_mode);
    if(!v)return 0;
    M.override=v;M.wb_mode++;
    return 1;
}
static u32 near_gain(u32 x,u32 y){
    x&=1023;y&=1023;
    return (x>y?x-y:y-x)<=8;
}
u32 exs_preview(u16 *gain_block,u32 index){
    if(!M.ready)return index;
    if(M.aim || WB_SAMPLE){
        /* Observe original automatic results while the user is aiming.
         * Repeated display of the same solution is not a new sample. */
        u32 seq=M.serial;
        if(seq!=M.last){
            u32 v=pack_wb(gain_block[0],gain_block[1],index);
            u32 prev=M.previous;
            u32 now=CLOCK;
            M.last=seq;
            M.previous=v;
            if(!v || !prev || now-M.stamp>TIMER_HZ || !near_gain(v,prev) ||
               !near_gain(v>>10,prev>>10) || (v>>20)!=(prev>>20))M.count=0;
            M.stamp=now;
            M.sample=v;
            if(v && M.count<5)M.count++;
        }
        return index;
    }
    u32 v=M.override;
    if(!v)return index;
    gain_block[0]=v&1023;
    gain_block[1]=(v>>10)&1023;
    return 7-(v>>20);
}
static int lock_wb(void){
    if(param_get(0xc00c3000,13)!=0)return 0;
    u32 seq=M.last, n=M.count, v=M.sample;
    if(n<5 || !v || CLOCK-M.stamp>TIMER_HZ || seq!=M.last)return 0;
    M.override=v;M.wb_mode=8;
    return 1;
}
void exs_still(u16 *packet){
    u32 v=M.override;
    if(!v)return;
    packet[0]=v&1023;
    packet[1]=(v>>10)&1023;
    packet[2]=v>>20;
}
