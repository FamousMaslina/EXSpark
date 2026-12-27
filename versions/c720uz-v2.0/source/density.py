"""Generate per-area scan bands in USER ROM. No heap and no integer division on target."""
from struct import pack
LEVELS=(20,50,75,100)
AREAS=((64,48,768),(240,144,960),(320,210,1400))

def layout(width,height,base,pct):
    # One bit per paired horizontal pixel. Round to eight sites once.
    limit=width*height*5//16
    count=(base*100+(limit-base)*pct+400)//800
    cols=width//16
    rows,extra=divmod(count,cols)
    start=(320-width)//4
    top=(210-height)//2
    bands=[]
    offset=0
    for blocks,h in ((cols-extra,rows),(extra,rows+1)):
        if not blocks:continue
        for y in range(h):
            a=top+(height*y+h//2)//h
            b=top+(height*(y+1)+h//2)//h
            assert 0<=a<b<=210 and 1<=b-a<=7
            assert start%4==0 and start+8*blocks<=160
            bands.append((a*160+start,offset,blocks,b-a,int(y>0),int(y+1<h)))
            offset+=blocks
        start+=8*blocks
    assert start==(320+width)//4 and offset==count<=2628
    if pct==100:assert count*8==limit
    return bands

def source():
    ranges=bytearray()
    bands=bytearray()
    for area in AREAS:
        for pct in LEVELS:
            rows=layout(*area,pct)
            ranges+=pack('<HH',len(bands)//8,len(rows))
            for r in rows:bands+=pack('<BBHBBBB',r[0]%160,r[0]//160,*r[1:])
    masks=bytearray()
    for bits in range(16):
        masks+=bytes(255 if bits&(1<<i) else 0 for i in range(4))
    return '.align 4\ndense_index: .hex '+ranges.hex()+'\ndense_rows: .hex '+bands.hex()+'\ndense_mask: .hex '+masks.hex()
