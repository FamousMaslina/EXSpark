"""Add a bounded APP15 trigger after the original leading Exif APP1 segment."""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import struct

HERE=Path(__file__).resolve().parent
ROOT=HERE.parent
MARKER=b"\xff\xef\x00\x0aEXSLDR1\x00"


def insert(original):
    if original[:4]!=b"\xff\xd8\xff\xe1" or original[6:12]!=b"Exif\0\0":
        raise ValueError("Expected the known camera JPEG with a leading Exif APP1 segment")
    length=struct.unpack_from(">H",original,4)[0]
    end=4+length
    if length<8 or end>65520 or end+4>len(original):
        raise ValueError("Exif APP1 outside the trigger scan bound")
    if MARKER in original:raise ValueError("Already contains a trigger")
    return original[:end]+MARKER+original[end:],end


if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--source",type=Path,default=ROOT/"P7100009.JPG")
    p.add_argument("--out",type=Path,required=True)
    a=p.parse_args(); original=a.source.read_bytes(); marked,offset=insert(original)
    a.out.mkdir(parents=True,exist_ok=False)
    (a.out/a.source.name.upper()).write_bytes(marked)
    report={"source":str(a.source),"source_sha256":sha256(original).hexdigest(),
            "trigger_sha256":sha256(marked).hexdigest(),"insert_offset":offset,
            "insert_bytes":MARKER.hex(),"source_prefix_and_suffix_unchanged":True,
            "all_original_bytes_retained_in_order":marked[:offset]+marked[offset+len(MARKER):]==original}
    (a.out/"trigger.json").write_text(json.dumps(report,indent=2)+"\n")
    print(json.dumps(report))
