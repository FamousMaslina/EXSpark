"""Decode the native core's packed framebuffer for visual inspection."""
from pathlib import Path
import struct,zlib
HERE=Path(__file__).resolve().parent
p=HERE/'evidence/panel.bin'
data=p.read_bytes();assert len(data)==44160
pixels=bytearray();colors=[(15,18,23),(34,41,51),(65,75,90),(95,108,124),
    (129,142,155),(163,175,185),(203,213,218),(242,247,248)]
for y in range(240):
    for x in range(460):
        w=int.from_bytes(data[y*184+(x//5)*2:y*184+(x//5)*2+2],'big')
        pixels.extend(colors[(w>>(12-3*(x%5)))&7])
def chunk(name,data):return struct.pack('>I',len(data))+name+data+struct.pack('>I',zlib.crc32(name+data))
scan=b''.join(b'\0'+pixels[y*460*3:(y+1)*460*3] for y in range(240))
png=b'\x89PNG\r\n\x1a\n'+chunk(b'IHDR',struct.pack('>IIBBBBB',460,240,8,2,0,0,0))+chunk(b'IDAT',zlib.compress(scan))+chunk(b'IEND',b'')
(HERE/'evidence/panel-preview.png').write_bytes(png)
print(HERE/'evidence/panel-preview.png')
