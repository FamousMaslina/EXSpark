"""Prepare fresh placeholders and verify a returned slice plus completion log.

No device or drive access. Inputs are never changed. Output directories must be new.
"""
import argparse
from datetime import datetime, timezone
from hashlib import sha256
import json
from pathlib import Path
import secrets
import struct
import zlib


def pending_record(base,size,nonce):
    if len(nonce)!=32:raise ValueError("32-byte session ID required")
    record=bytearray(512);record[:8]=b"C2WAIT2\0"
    struct.pack_into(">6I",record,8,2,1,base,size,1,0x18000)
    record[128:160]=nonce
    struct.pack_into(">I",record,508,zlib.crc32(record[:508]))
    return bytes(record)


def prepare(build,out):
    config=json.loads((build/"build.json").read_text())
    if config.get("output_profile")!="ram-and-nor-preservation-v2":raise ValueError("Build is not the current two-file profile")
    base=int(config["source_base"],16);size=config["source_bytes"]
    nonce=secrets.token_bytes(32)
    record=pending_record(base,size,nonce)
    out.mkdir(parents=True,exist_ok=False)
    name="SDRAM.BIN"
    placeholder=(b"C2 SLICE PLACEHOLDER - NOT A CAMERA DUMP\r\n".ljust(512,b"\xa5"))*(size//512)
    preserve=(b"C2 NOR PRESERVATION PLACEHOLDER - NOT A CAMERA DUMP\r\n".ljust(512,b"\xa5"))*192
    (out/name).write_bytes(placeholder);(out/"PRESERVE.BIN").write_bytes(preserve);(out/"DUMP.LOG").write_bytes(record)
    report={"created_utc":datetime.now(timezone.utc).isoformat(),"session_id":nonce.hex(),
            "source_base":hex(base),"source_bytes":size,"data_file":name,
            "pending_log_sha256":sha256(record).hexdigest(),
            "placeholder_sha256":sha256(placeholder).hexdigest(),
            "preserve_file":"PRESERVE.BIN","preserve_bytes":0x18000,
            "preserve_placeholder_sha256":sha256(preserve).hexdigest(),
            "nor_layout_id":1,"nor_sources":[{"address":"0x0","bytes":0x10000},{"address":"0xf8000","bytes":0x8000}],
            "requirement":"Fresh preparation for each power-cycle attempt; archive previous outputs before copying"}
    (out/"session.json").write_text(json.dumps(report,indent=2)+"\n",encoding="utf-8")
    print(f"Prepared {name} ({size} bytes), PRESERVE.BIN (98304 bytes), DUMP.LOG and session.json in {out}")
    return report


def inspect(data,record,session,preserve):
    if len(record)!=512 or record[:8]!=b"C2DREC2\0":raise ValueError("No completion record from the dumper")
    if zlib.crc32(record[:508])!=int.from_bytes(record[508:],"big"):raise ValueError("Completion record CRC does not match")
    fields=struct.unpack(">21I",record[:84])
    if fields[2]!=2:raise ValueError("Unknown record version")
    if record[128:160].hex()!=session["session_id"]:raise ValueError("Record belongs to a different attempt")
    if (fields[6],fields[7])!=(int(session["source_base"],16),session["source_bytes"]):
        raise ValueError("Record memory range differs from prepared session")
    if (fields[11],fields[12])!=(1,0x18000) or session["nor_layout_id"]!=1:
        raise ValueError("Wrong NOR preservation layout")
    if fields[3]!=0 or fields[4]!=4:
        raise ValueError(f"Incomplete/failed attempt, status {fields[3]}, phase {fields[4]}, verified RAM/NOR sectors {fields[8]}/{fields[13]}")
    if len(data)!=fields[7] or fields[8]*512!=len(data):raise ValueError("Wrong RAM data size or verified-sector count")
    actual=zlib.crc32(data)
    if actual!=fields[9] or actual!=fields[10]:raise ValueError("RAM data CRC differs from source/card CRCs")
    if sha256(data).hexdigest()==session["placeholder_sha256"]:raise ValueError("Data remains the prepared placeholder")
    if len(preserve)!=0x18000 or fields[13]!=192:raise ValueError("Wrong NOR data size or verified-sector count")
    nor_crc=zlib.crc32(preserve)
    if nor_crc!=fields[14] or nor_crc!=fields[15]:raise ValueError("NOR data CRC differs from source/card CRCs")
    if sha256(preserve).hexdigest()==session["preserve_placeholder_sha256"]:raise ValueError("NOR data remains the prepared placeholder")
    parts={name:{"bytes":len(blob),"sha256":sha256(blob).hexdigest(),"crc32":f"{zlib.crc32(blob):08x}"}
           for name,blob in (("BOOT64K",preserve[:0x10000]),("CALIB8K",preserve[0x10000:0x12000]),
                             ("SETTINGS8K",preserve[0x12000:0x14000]),("MARKER16K",preserve[0x14000:]))}
    return {"status":"verified software completion record", "source_base":hex(fields[6]),"bytes":len(data),
            "session_id":session["session_id"],"sha256":sha256(data).hexdigest(),"crc32":f"{actual:08x}",
            "verified_sectors":fields[8],"flag_address":hex(fields[19]),"work_struct_bytes":fields[20],
            "nor":{"bytes":len(preserve),"sha256":sha256(preserve).hexdigest(),"crc32":f"{nor_crc:08x}","parts":parts},
            "scope":"live CPU-visible memory slice; does not establish a frozen snapshot or physical decode mapping"}


if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__);sub=p.add_subparsers(dest="command",required=True)
    a=sub.add_parser("prepare");a.add_argument("--build",type=Path,required=True);a.add_argument("--out",type=Path,required=True)
    a=sub.add_parser("inspect");a.add_argument("--data",type=Path,required=True);a.add_argument("--record",type=Path,required=True)
    a.add_argument("--preserve",type=Path,required=True)
    a.add_argument("--session",type=Path,required=True);a.add_argument("--out",type=Path)
    args=p.parse_args()
    if args.command=="prepare":prepare(args.build,args.out)
    else:
        result=inspect(args.data.read_bytes(),args.record.read_bytes(),json.loads(args.session.read_text()),args.preserve.read_bytes())
        text=json.dumps(result,indent=2)+"\n"
        if args.out:
            with args.out.open("x",encoding="utf-8") as stream:stream.write(text)
        print(text,end="")
