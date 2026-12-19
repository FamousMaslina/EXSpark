"""EXSpark RAW 1. Work with a local copy. Standard library only."""
import argparse
import hashlib
import json
from pathlib import Path
import secrets
import struct
import zlib

ROWS=(602,601)
WIDTH=1616
STRIDE=2048
BYTES=sum(ROWS)*STRIDE
LAYOUT=(0x10ae800,602,0x11dd800,601,2048,1616,10,0x9365c)

def blank(token):
    if not 0<token<=0xffffffff:
        raise ValueError('Invalid slot ID')
    return b''.join(struct.pack('>4I',0x45584231,i,token,token^0xffffffff)+bytes(496)
                    for i in range(1+BYTES//512))

def validate(blob,core_crc):
    if len(blob)!=BYTES+512:
        raise ValueError('Wrong RAW slot length')
    h=struct.unpack_from('>128I',blob)
    if h[0]!=0x45585231:
        raise ValueError('No completed RAW header. Keep the original file for review.')
    if h[127]!=zlib.crc32(blob[:508]) or not h[1] or any(h[16:127]):
        raise ValueError('Invalid RAW header')
    if h[2]!=BYTES or h[4:12]!=LAYOUT or h[15]!=core_crc:
        raise ValueError('Wrong layout or companion Core')
    if h[3]!=zlib.crc32(blob[512:]):
        raise ValueError('Payload CRC mismatch')
    return h

def pixels(row):
    # Four ten-bit samples in each five-byte group. Exclude 28 trailing bytes.
    for offset in range(0,2020,5):
        word=int.from_bytes(row[offset:offset+5],'big')
        for shift in (30,20,10,0):
            yield (word>>shift)&1023

def preview(rows):
    # 8-bit linear preview with provisional A-first row interleaving.
    def chunk(name,data):
        return struct.pack('>I',len(data))+name+data+struct.pack('>I',zlib.crc32(name+data))
    scan=b''.join(b'\0'+rows[i//2+(i%2)*602] for i in range(1203))
    ihdr=struct.pack('>IIBBBBB',WIDTH,1203,8,0,0,0,0)
    return b'\x89PNG\r\n\x1a\n'+chunk(b'IHDR',ihdr)+chunk(b'IDAT',zlib.compress(scan))+chunk(b'IEND',b'')

def extract(blob,out,core_crc,slot_name='RAW0001.BIN'):
    if slot_name not in [f'RAW000{i}.BIN' for i in range(1,5)]:
        slot_name='RAW0001.BIN'
    h=validate(blob,core_crc)
    out.mkdir(parents=True,exist_ok=False)
    (out/slot_name).write_bytes(blob)
    result=dict(format='EXR1',slot_id=f'{h[1]:08x}',payload_crc32=f'{h[3]:08x}',
                file_sha256=hashlib.sha256(blob).hexdigest(),core_body_crc32=f'{h[15]:08x}',
                source_addresses=['0x010ae800','0x011dd800'],rows=ROWS,width=WIDTH,
                stride=STRIDE,gap_included=False,packed_bits=10,
                exposure_words=list(h[12:14]),mode_word=hex(h[14]),
                preview='A first, alternating rows. Linear value >> 2. Physical order unverified.',
                fields={})
    at=512
    lines=[]
    for name,height in zip('AB',ROWS):
        data=blob[at:at+height*STRIDE]
        at+=len(data)
        (out/(name+'.bin')).write_bytes(data)
        low,high=1023,0
        with (out/(name+'.pgm')).open('xb') as f:
            f.write(f'P5\n{WIDTH} {height}\n1023\n'.encode())
            for y in range(height):
                values=list(pixels(data[y*STRIDE:(y+1)*STRIDE]))
                f.write(struct.pack('>1616H',*values))
                low=min(low,min(values))
                high=max(high,max(values))
                lines.append(bytes(x>>2 for x in values))
        result['fields'][name]=dict(minimum=low,maximum=high,
                                   sha256=hashlib.sha256(data).hexdigest(),
                                   diag5_sample=data[300*STRIDE+960:300*STRIDE+1024].hex())
    (out/'preview-A-first.png').write_bytes(preview(lines))
    (out/'info.json').write_text(json.dumps(result,indent=2)+'\n',encoding='utf-8')
    return result

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    sub=parser.add_subparsers(dest='action',required=True)
    new=sub.add_parser('blank',help='create a fresh empty slot without replacing a file')
    new.add_argument('file',type=Path)
    read=sub.add_parser('extract',help='validate a capture and save both full fields')
    read.add_argument('file',type=Path)
    read.add_argument('output',type=Path)
    args=parser.parse_args()
    if args.action=='blank':
        token=secrets.randbelow(0xffffffff)+1
        with args.file.open('xb') as out:
            out.write(blank(token))
        print(f'New empty slot {token:08x}')
        return
    pkg=Path(__file__).resolve().parents[1]
    core=json.loads((pkg/'release.json').read_bytes())['core']
    binary=(pkg/core['path']).read_bytes()
    if hashlib.sha256(binary).hexdigest()!=core['sha256']:
        raise ValueError('Packaged Core differs')
    result=extract(args.file.read_bytes(),args.output,zlib.crc32(binary[80:]),args.file.name.upper())
    print(json.dumps(result,indent=2))

if __name__=='__main__':
    main()
