"""Reproduce the exact EXSpark C-720UZ V2.0 USER update. No device I/O."""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import struct

import asm
from badge import badge as raw_badge
from layout import STOCK, present_source, bayer8_table, TIMER_HZ
from frontend import compile_c
import runpy

HERE = Path(__file__).resolve().parent
BASE = 0x40020000
EXT = 0x400b0000
LANES = (1, 3, 0, 2, 6, 4, 7, 5, 11, 10, 9, 8, 13, 14, 12, 15)
INVERT = bytes(reversed(range(256)))
META = json.loads((HERE.parent / "release.json").read_bytes())
MAP = json.loads((HERE.parent / "patch-map.json").read_bytes())


def require(ok, msg):
    if not ok:
        raise ValueError(msg)


def digest(data):
    return sha256(data).hexdigest()


def transform(data, encode=False):
    result = bytearray(data)
    for i, j in enumerate(LANES):
        dst, src = (j, i) if encode else (i, j)
        result[16+dst:-16:16] = data[16+src:-16:16].translate(INVERT)
    return bytes(result)


def word_sum(data):
    return sum(word for word, in struct.iter_unpack("<I", data)) & 0xffffffff


def rebuild(data):
    # With a release download, undo just the mapped spans in memory. Check
    # the exact reconstructed base before using it as assembler input.
    release_hash = META["firmware_sha256"]
    stock_hash = MAP["original_e_sha256"]
    require(len(data) == 0x1b0000 and digest(data) in (stock_hash, release_hash),
            "Expected the original E0031030 or the V2.0 release, never a full NOR dump")
    code = bytearray(transform(data[:0xe0000]))
    tail = data[0xe0000:]
    user_data = transform(tail)
    require(not word_sum(code) and not word_sum(user_data), "Invalid USER sum")
    require(digest(user_data) == MAP["user_data_decoded_sha256"], "Unexpected USER data")
    spans = MAP["spans"]
    used = set()
    for p in spans:
        i = int(p["decoded_offset"], 16)
        j = i + p["size"]
        require(BASE+i == int(p["address"], 16) and 16 <= i < j <= len(code)-12,
                "Invalid coordinates")
        require(not used.intersection(range(i, j)), "Overlapping patches")
        used.update(range(i, j))
        if digest(data) == release_hash:
            require(digest(code[i:j]) == p["after_sha256"], "Unexpected release bytes")
            original = (bytes.fromhex(p["original_fill"]) * (j-i) if "original_fill" in p
                        else bytes.fromhex(p["before"]))
            require(len(original) == j-i, "Invalid original span")
            code[i:j] = original
        require(digest(code[i:j]) == p["before_sha256"], "Unexpected original bytes")
    require(digest(transform(code, True)+tail) == stock_hash, "Base identity mismatch")
    original = bytes(code)
    units = [(HERE/name).read_text(encoding="utf-8") for name in
             ("usb.s", "partition.s", "mf.s")]
    compact="\n".join(f"ldl 1\nadc {2*i}\nlsinc\nldc 6\nshr\nldl 0\nadd\nlbinc\nldl 2\nadc {i}\nsbinc" for i in range(16))
    units.extend([(HERE/"playback.s").read_text(),
                    (HERE/"raw.s").read_text().replace("@COMPACT@",compact),
                    (HERE/"buttons.s").read_text(),present_source()])
    units.append(".align 4\nmarker: .hex "+META["trigger"]["marker"].encode("ascii").hex()+"\nbitmap: .hex "+raw_badge().hex())
    font=runpy.run_path(str(HERE.parents[1]/"core-v1.3/source/core-v1.3-rc1/make_font.py"))['FONT']
    line=lambda y:bytes([17]*2+[102 if x&(1<<y) else 17 for ch in 'RAW+JPEG ' for x in [*font[ch],0]])
    badge=bytes([17]*112)+b''.join(line(y)*2 for y in range(7))+bytes([17]*112)
    assert len(badge)==len(raw_badge())
    units.append('.align 4\npair_bitmap: .hex '+badge.hex())
    text="  BULB   "
    bulb=bytes([17]*112)+b''.join(bytes([17]*2+[102 if x&(1<<y) else 17 for ch in text for x in [*font[ch],0]])*2 for y in range(7))+bytes([17]*112)
    units.append('.align 4\nbulb_bitmap: .hex '+bulb.hex())
    units.append((HERE/'photo.s').read_text())
    lut=bytes((0,17,102,0)[(v>>shift)&3] for v in range(256) for shift in range(0,8,2))
    units.append('.align 4\nosd_lut: .hex '+lut.hex())
    units.append((HERE/'focus.s').read_text())
    units.append(".align 4\nbayer8_lut: .hex "+bayer8_table(user_data).hex())
    import density
    units.append(density.source())
    units.append((HERE/"image.s").read_text())
    glyphs = bytes(x for i in range(32,91) for x in font.get(chr(i),font["?"]))
    units.extend([compile_c(HERE/"runtime.c",[HERE],[f"TIMER_HZ={TIMER_HZ}u"]), "exs_glyphs: .hex "+glyphs.hex()])
    extension, symbols, _ = asm.link(units, EXT, STOCK)
    extension += b"EXSpark C720UZ FW V2.0 / Core V1.4\0"
    jumps = {"command","live_frame","live_stop","live_end","bayer","adjust",
             "resolved","dynamic","playback","wait_event","driver","iso_entry","wb_preview","bulb_tick",
             "mf_receive","mf_choose","mf_crop","mf_ready","iso_number","play_iso","play_digits","jpeg_start"}
    for p in spans:
        addr, n, label = int(p["address"],16), p["size"], p["purpose"]
        if label == "EXSpark":
            require(addr == EXT, "Wrong extension address")
            patch = extension
        elif label == "USER sum":
            require(addr == 0x400ffff0 and p == spans[-1], "Checksum must be last")
            prev, = struct.unpack_from("<I", original, addr-BASE)
            patch = struct.pack("<I", (prev-word_sum(code)) & 0xffffffff)
        elif label == "USER state and Core":
            patch = struct.pack("<I", 0x228+0xc0124800-STOCK["state"])
        elif label == "BSS end":
            patch = struct.pack("<I", 0xc0124800)
        elif label == "isolate adjustment mode":
            patch = asm.encode(12, -1)
        else:
            patch = asm.encode(0 if label in jumps else 9, symbols[label]-addr-n).rjust(n,b"\x20")
        require(len(patch) == n and digest(patch) == p["after_sha256"], "Mismatch at "+p["address"])
        code[addr-BASE:addr-BASE+n] = patch
    require(not word_sum(code) and code[0xc0000:0xd0000] == original[0xc0000:0xd0000],
            "Unexpected sum or modified reserved sector")
    require(sum(a!=b for a,b in zip(code,original)) == MAP["changed_bytes"], "Unexpected diff")
    result = transform(code, True) + tail
    require(digest(result) == release_hash == MAP["modified_e_sha256"], "Wrong release hash")
    return result


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("update", type=Path)
    parser.add_argument("--trigger", type=Path, help="verify the exact public leaf JPEG")
    parser.add_argument("--out", type=Path, help="optional new output file on the PC")
    args = parser.parse_args()
    image = rebuild(args.update.read_bytes())
    if args.trigger:
        jpg = args.trigger.read_bytes()
        asset = next(a for a in META["assets"] if a["name"]=="P1010010.JPG")
        require(len(jpg)==634744 and digest(jpg)==asset["sha256"], "Wrong leaf JPEG")
        require(jpg[0x3540:0x3550]==b"EXSPARK7RAW1ONCE", "Missing trigger")
        print("Leaf JPEG verified", digest(jpg))
    if args.out:
        with args.out.open("xb") as f:
            f.write(image)
    print("C-720UZ V2.0 verified", digest(image))
