"""Packed OSD preview using the recovered stock neutral palette entries.

Indices 1/2/6 are white/black/gray from 0x6cdd0 -> 0x13264. Other RGB colors
are display aids; this is not physical LCD calibration or scanout evidence.
"""
from pathlib import Path
import struct
import zlib

def png(path,frame):
    assert len(frame)==44160
    colors=[(26,30,34),(254,254,254),(0,0,0),(45,160,65),
            (180,145,35),(210,60,55),(128,128,128),(65,70,120)]
    pixels=bytearray()
    for y in range(240):
        pixels.append(0)
        for x in range(460):
            at=y*184+(x//5)*2;word=int.from_bytes(frame[at:at+2],'big')
            pixels.extend(colors[(word>>(12-3*(x%5)))&7])
    def chunk(name,data):return struct.pack('>I',len(data))+name+data+struct.pack('>I',zlib.crc32(name+data))
    Path(path).write_bytes(b'\x89PNG\r\n\x1a\n'+chunk(b'IHDR',struct.pack('>IIBBBBB',460,240,8,2,0,0,0))+
                          chunk(b'IDAT',zlib.compress(pixels))+chunk(b'IEND',b''))
