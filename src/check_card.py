"""Read-only preflight of a saved logical FAT12/16 SmartMedia image.

Checks allocation ownership across files/directories, both output chains and
the fresh session log. Accepts an image file, never a Windows drive/device.
"""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import sys

HERE=Path(__file__).resolve().parent
ROOT=HERE.parent
sys.path.insert(0,str(ROOT/"support"))
from c2re.fat import FatVolume
from session import pending_record


def check(data,session):
    if not data or len(data)%512 or len(data)>128*1024*1024:
        raise ValueError("Require a logical 512-byte-sector image, at most 128 MiB")
    volume=FatVolume(lambda lba:data[lba*512:(lba+1)*512],len(data)//512)
    if volume.start and (data[450] not in (1,4,6,14) or int.from_bytes(data[454:458],"little")!=volume.start):
        raise ValueError("Payload requires the first MBR partition")
    if volume.volume_flags and (not volume.volume_flags["clean_shutdown"] or volume.volume_flags["io_error_recorded"]):
        raise ValueError("FAT16 volume is dirty or records an I/O error")
    files=volume.list_files() # Rejects file/file, file/directory and directory cross-links.
    by_name={f.path.upper():f for f in files}
    wanted=("/"+session["data_file"],"/PRESERVE.BIN","/DUMP.LOG")
    ranges=[]
    for path in wanted:
        entry=by_name.get(path.upper())
        if entry is None:raise ValueError(f"Missing root file {path}")
        expected=session["source_bytes"] if path==wanted[0] else 98304 if path=="/PRESERVE.BIN" else 512
        if entry.size!=expected:raise ValueError(f"Wrong size for {path}")
        stem,ext=path[1:].rsplit(".",1)
        short=stem.ljust(8).encode("ascii")+ext.ljust(3).encode("ascii")
        rows=data[volume.root_start*512:(volume.root_start+volume.root_sectors)*512]
        raw=next((rows[i:i+32] for i in range(0,len(rows),32) if rows[i:i+11]==short),None)
        if raw is None or raw[11]&0xdf:raise ValueError(f"Output {path} is not a normal writable/archive root file")
        chain=list(volume._file_chain(entry))
        if chain!=list(range(chain[0],chain[0]+len(chain))):raise ValueError(f"Fragmented {path}")
        ranges.append({"path":path,"first_cluster":chain[0],"clusters":len(chain),
                       "lba":volume.data_start+(chain[0]-2)*volume.spc,"bytes":entry.size})
    log=volume.read_file(by_name["/DUMP.LOG"])
    expected=pending_record(int(session["source_base"],16),session["source_bytes"],bytes.fromhex(session["session_id"]))
    if log!=expected:raise ValueError("DUMP.LOG is not the fresh log from this prepared attempt")
    output=volume.read_file(by_name[wanted[0].upper()])
    if sha256(output).hexdigest()!=session["placeholder_sha256"]:raise ValueError("Data file differs from prepared placeholder")
    nor=volume.read_file(by_name["/PRESERVE.BIN"])
    if sha256(nor).hexdigest()!=session["preserve_placeholder_sha256"]:raise ValueError("NOR file differs from prepared placeholder")
    return {"status":"passed saved-image preflight","logical_image_sha256":sha256(data).hexdigest(),
            "allocation_ownership_checked":True,"files_checked":len(files),"outputs":ranges,
            "volume":volume.identity(),"scope":"saved image only; live card, CIS, NAND health and later changes remain external"}


if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--image",type=Path,required=True);p.add_argument("--session",type=Path,required=True)
    p.add_argument("--out",type=Path,required=True);a=p.parse_args()
    resolved=a.image.resolve()
    if not resolved.is_file() or str(resolved).startswith(("\\\\.\\","\\\\?\\")):
        p.error("An ordinary saved image file is required")
    result=check(resolved.read_bytes(),json.loads(a.session.read_text()))
    with a.out.open("x",encoding="utf-8") as stream:stream.write(json.dumps(result,indent=2)+"\n")
    print(f"PASS: {a.out}")
