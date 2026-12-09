"""Synthetic FAT images copied from the original V0.1 host fixtures."""
import struct
from session import pending_record

def fixture(bits=12,mbr=False,source_base=0x1000000):
    total,spc,spf=(32768,16,8) if bits==12 else (32768,1,128)
    base=32 if mbr else 0
    root=base+1+2*spf; data=root+16
    disk=bytearray((base+total)*512)
    disk[base*512]=0xeb
    struct.pack_into("<HBHBHHBHHHII",disk,base*512+11,512,spc,1,2,256,total,0xf8,spf,32,2,base,0)
    disk[base*512+510:base*512+512]=b"\x55\xaa"
    if mbr:
        disk[450]=1 if bits==12 else 6
        struct.pack_into("<II",disk,454,base,total)
        disk[510:512]=b"\x55\xaa"
    def fat(cluster,value,copy=None):
        for i in range(2) if copy is None else [copy]:
            off=(base+1+i*spf)*512
            if bits==12:
                off+=cluster*3//2; old=int.from_bytes(disk[off:off+2],"little")
                v=((old&15)|(value<<4)) if cluster&1 else ((old&0xf000)|value)
            else:off+=cluster*2;v=value
            disk[off:off+2]=v.to_bytes(2,"little")
    fat(0,0xff8 if bits==12 else 0xfff8);fat(1,0xfff if bits==12 else 0xffff)
    sectors=1024
    first=341; n=(sectors+spc-1)//spc; log_first=first+n+10
    for c in range(first,first+n):fat(c,c+1 if c+1<first+n else (0xfff if bits==12 else 0xffff))
    fat(log_first,0xfff if bits==12 else 0xffff)
    nor_first=log_first+10; nor_n=(192+spc-1)//spc
    for c in range(nor_first,nor_first+nor_n):fat(c,c+1 if c+1<nor_first+nor_n else (0xfff if bits==12 else 0xffff))
    for slot,name,cl,size in ((0,b"SDRAM   BIN",first,524288),(1,b"DUMP    LOG",log_first,512),
                             (2,b"PRESERVEBIN",nor_first,98304)):
        off=root*512+slot*32; disk[off:off+11]=name;disk[off+11]=0x20
        struct.pack_into("<HI",disk,off+26,cl,size)
    output=data+(first-2)*spc; log=data+(log_first-2)*spc
    disk[output*512:(output+sectors)*512]=b"\xa5"*524288
    disk[log*512:(log+1)*512]=pending_record(source_base,524288,bytes(range(32)))
    preserve=data+(nor_first-2)*spc
    disk[preserve*512:(preserve+192)*512]=b"\xa6"*98304
    return disk,output,log,root*512,fat,preserve
