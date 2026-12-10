"""Verify the marked owned-camera JPEG against stock metadata and host pixels."""
from hashlib import sha256
import json
from pathlib import Path
import sys

HERE=Path(__file__).resolve().parent
ROOT=HERE.parent
sys.path.insert(0,str(ROOT/"exsharness-full"))
from c2re.firmware import load_firmware
from c2re.jpeg import native_metadata
from c2re.imaging import _jpeg_dimensions
from trigger import insert
import pymupdf


def verify(out):
    original=(ROOT/"P7100009.JPG").read_bytes()
    if sha256(original).hexdigest()!="72b5b4a3f0807df7963f5503b8cacabd811b5008c2a4c99f9ca09d3bc7425b10":
        raise ValueError("Owned-camera JPEG source differs")
    if b"SR973" not in original or b"v973u-75" not in original:
        raise ValueError("Source lacks expected owned camera identity")
    marked,offset=insert(original)
    if marked[:offset]+marked[offset+12:]!=original:raise AssertionError("Original JPEG bytes changed")
    fw=load_firmware("global")
    a=native_metadata(fw,original);b=native_metadata(fw,marked)
    keys=("main_dimensions","thumbnail_dimensions","thumbnail_offset","thumbnail_length","stock_type","stock_format_byte")
    if any(a[k]!=b[k] for k in keys):raise AssertionError("Native metadata changed")
    # Full decoded pixels, not just a downsampled preview.
    left=pymupdf.Pixmap(original);right=pymupdf.Pixmap(marked)
    if (left.width,left.height,left.n,left.samples)!=(right.width,right.height,right.n,right.samples):
        raise AssertionError("Full host-decoded pixels differ")
    # The frozen Full host preview validator rejects this untouched Olympus
    # sample too. Retain that observation; do not alter or weaken the harness.
    preview_validation=[]
    for data in (original,marked):
        try:preview_validation.append({"dimensions":_jpeg_dimensions(data)})
        except ValueError as exc:preview_validation.append({"rejected":str(exc)})
    if preview_validation[0]!=preview_validation[1]:raise AssertionError("Full host validator outcomes changed")
    result={"status":"passed","source":"P7100009.JPG","source_sha256":sha256(original).hexdigest(),
            "trigger_sha256":sha256(marked).hexdigest(),"insert_offset":offset,"all_original_bytes_retained":True,
            "full_host_pixels_identical":True,"pixel_sha256":sha256(left.samples).hexdigest(),
            "original_native_metadata":a,"marked_native_metadata":b,
            "frozen_full_host_preview_validator":preview_validation,
            "host_codec":{"name":"PyMuPDF","version":pymupdf.VersionBind,
                          "dimensions":[left.width,left.height],"channels":left.n},
            "scope":"stock metadata parser with host file services and independent host JPEG decoding; no ASIC pixel decode or hardware playback"}
    with out.open("x",encoding="utf-8") as stream:stream.write(json.dumps(result,indent=2)+"\n")
    print(f"PASS owned Olympus JPEG metadata and full decoded pixels: {out}")


if __name__=="__main__":
    import argparse
    p=argparse.ArgumentParser(description=__doc__);p.add_argument("--out",type=Path,required=True)
    verify(p.parse_args().out)
