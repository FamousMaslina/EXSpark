"""Independent protocol negatives and saved-card ownership preflight checks."""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import struct
import zlib
import sys
ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/"support"))
sys.path.insert(0,str(ROOT/"src"))
from session import inspect
from check_card import check
from fixtures import fixture


def verify(out):
    data=bytes(i&255 for i in range(524288));nonce=bytes(range(32));crc=zlib.crc32(data)
    session={"session_id":nonce.hex(),"source_base":"0x1000000","source_bytes":len(data),
             "data_file":"SDRAM.BIN","placeholder_sha256":"0"*64,"nor_layout_id":1,
             "preserve_placeholder_sha256":"0"*64}
    preserve=bytes(((i*19)^(i>>8))&255 for i in range(98304));nc=zlib.crc32(preserve)
    record=bytearray(512);record[:8]=b"C2DREC2\0"
    struct.pack_into(">19I",record,8,2,0,4,0,0x1000000,len(data),1024,crc,crc,1,98304,192,nc,nc,100,200,300,0x17ef8d0,1112)
    record[128:160]=nonce
    def seal(r):
        struct.pack_into(">I",r,508,zlib.crc32(r[:508]));return bytes(r)
    record=seal(record)
    def examine(data=data,record=record,session=session,preserve=preserve):return inspect(data,record,session,preserve)
    result=examine()
    if result["sha256"]!=sha256(data).hexdigest():raise AssertionError("Positive inspector result differs")
    cases=["valid record"]
    def rejected(name,fn,reason=None):
        try:fn()
        except ValueError as exc:
            if reason and reason not in str(exc):raise
            cases.append(name)
        else:raise AssertionError(f"Accepted {name}")
    rejected("different attempt",lambda:examine(session={**session,"session_id":"ff"*32}),"different attempt")
    rejected("data corruption",lambda:examine(data=bytes([data[0]^1])+data[1:]),"data CRC")
    rejected("NOR corruption",lambda:examine(preserve=bytes([preserve[0]^1])+preserve[1:]),"NOR data CRC")
    rejected("log corruption",lambda:examine(record=record[:100]+b"\x01"+record[101:]),"record CRC")
    rejected("truncated file",lambda:examine(data=data[:-512]),"size")
    rejected("truncated NOR",lambda:examine(preserve=preserve[:-512]),"size")
    rejected("placeholder",lambda:examine(session={**session,"placeholder_sha256":sha256(data).hexdigest()}),"placeholder")
    for label,offset,value,reason in (("running",12,1,"failed attempt"),("write failure",12,6,"failed attempt"),
                                       ("partial verification",32,1023,"sector count"),
                                       ("partial NOR verification",52,191,"sector count"),
                                       ("wrong range",24,0x1080000,"memory range"),
                                       ("wrong NOR layout",44,2,"NOR preservation layout")):
        bad=bytearray(record);struct.pack_into(">I",bad,offset,value);bad=seal(bad)
        rejected(label,lambda r=bad:examine(record=r),reason)
    for bits,mbr in ((12,False),(16,True)):
        disk,first,log,root,fat,nor=fixture(bits,mbr)
        context={**session,"placeholder_sha256":sha256(disk[first*512:(first+1024)*512]).hexdigest(),
                 "preserve_placeholder_sha256":sha256(disk[nor*512:(nor+192)*512]).hexdigest()}
        preflight=check(disk,context)
        if not preflight["allocation_ownership_checked"]:raise AssertionError("Ownership missing")
        cases.append(f"FAT{bits} saved-image preflight")
        linked=bytearray(disk);linked[root+96:root+128]=linked[root:root+32]
        linked[root+96:root+107]=b"OTHER   BIN"
        rejected(f"FAT{bits} shared allocation",lambda:check(linked,context),"Cross-linked")
        badlog=bytearray(disk);badlog[log*512+128]^=1
        rejected(f"FAT{bits} wrong prepared log",lambda:check(badlog,context),"fresh log")
        readonly=bytearray(disk);readonly[root+11]=1
        rejected(f"FAT{bits} read-only output",lambda:check(readonly,context),"normal writable")
    report={"status":"passed","cases":cases,"scope":"host protocol and saved logical FAT images; no hardware"}
    with out.open("x",encoding="utf-8") as stream:stream.write(json.dumps(report,indent=2)+"\n")
    print(f"PASS {len(cases)} host cases: {out}")


if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__);p.add_argument("--out",type=Path,required=True)
    verify(p.parse_args().out)
