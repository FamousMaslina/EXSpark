"""Reproduce the exact EXSpark C-720UZ V3.0 USER update. No device I/O."""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import struct

import asm
from layout import bayer8_table
from frontend import compile_c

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
            "Expected the original E0031030 or the V3.0 release, never a full NOR dump")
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
    STOCK = {'exif_tv': 1074162532, 'exif_av': 1074162648, 'exif_iso': 1074162596, 'pop_event': 1073903188, 'after_pop': 1073900450, 'half_entry': 1074034272, 'key_again': 1073900471, 'key_return': 1073900631, 'key_call': 1073900477, 'key_received': 1073900482, 'register_shot': 1074052400, 'record_resume': 1074158156, 'pc_link': 3222414740, 'auto_switch': 3222414724, 'solve_resume': 1074080409, 'program_solve': 1074080524, 'shake_tv': 1074084372, 'flash_resume': 1074083481, 'shake_resume': 1074084187, 'af_step': 1074265529, 'af_drain': 1074265655, 'af_prep': 1074212242, 'exp_send': 1074197981, 'af_native': 1074261156, 'af_done': 1074261149, 'af_alloc': 1074261171, 'af_refs': 1074262542, 'af_prime_next': 1074263058, 'af_compare': 1074271824, 'af_ready_token': 1074212580, 'af_notify': 1074212525, 'format_sv': 1074162568, 'image_index': 3222414280, 'number_resume': 1074162601, 'play_coords': 1073964519, 'play_check': 1073964517, 'play_three': 1073964580, 'play_draw': 1073964608, 'format_digits': 1074168112, 'jpeg_resume': 1074156731, 'display_submit': 1073893404, 'switch_read': 1073900224, 'no_medium': 1073899320, 'usb_control': 1073899488, 'filter': 1073902404, 'resume': 1074242245, 'transfer': 1074241444, 'status': 1074242536, 'show': 1074230668, 'live_resume': 1074228329, 'stop_resume': 1074227762, 'end_resume': 1074228462, 'b_busy': 1074094930, 'b_continue': 1074094918, 'a_busy': 1074095421, 'a_continue': 1074095420, 'dyn_continue': 1074097399, 'play_continue': 1074095890, 'service': 1074308508, 'wait_resume': 1073900416, 'job_setup': 1074209628, 'tag': 1074206668, 'object': 1074206700, 'allocate': 1074094608, 'release': 1074095908, 'dispatch': 1074383520, 'driver_resume': 1074406950, 'writer': 1074159208, 'post_event': 1073902032, 'state': 3222413992, 'arena': 3230662656, 'owner': 3222031548, 'frame': 3223563008, 'idle_table': 1082399016, 'idle_dispatch': 1074048228, 'idle_cleanup': 1074048812, 'key_matrix': 3222033780, 'static_base': 3222024192, 'param_get': 1073894064, 'queue_read': 1074417804, 'timer_count': 536872036, 'hold_ticks': 3000000, 'bulb_limit': 180000000, 'native_ok': 1074018176, 'menu_wait': 1074053034, 'menu_event': 1074053040, 'shortcut_entry': 1074053132, 'jpeg_worker': 1074158312, 'matrix': 1074350732, 'wb_result': 1074230688, 'preview_resume': 1074229373, 'tag_value': 1074239452, 'count_resume': 1074396785, 'mf_post': 1074417824, 'mf_position': 1074128396, 'mf_select': 1074198992, 'lens_loop': 1074127967, 'lens_resume': 1074127992, 'lens_wait': 1074418792, 'release_continue': 1074201574, 'crop_resume': 1074229606, 'check_continue': 1074056664}
    units = []
    for name in ['usb', 'partition', 'mf', 'playback', 'raw', 'buttons', 'present', 'marker', 'af_labels', 'pair', 'bulb', 'photo', 'osd', 'focus', 'bayer8', 'density', 'image', 'af', 'runtime', 'glyphs']:
        if name == 'runtime':
            units.append(compile_c(HERE/'helpers.c',defines=['NEED_'+n for n in ('abs','memcpy','memset','udiv','urem','sdiv','srem')],opt='1'))
            units.append(compile_c(HERE/'runtime.c',[HERE],['TIMER_HZ=3000000u']))
        elif name == 'bayer8':
            units.append(".align 4\nbayer8_lut: .hex "+bayer8_table(user_data).hex())
        else:
            units.append((HERE/(name+'.s')).read_text(encoding="utf-8"))
    extension, symbols, _ = asm.link(units, EXT, STOCK)
    extension += b"EXSpark C720UZ FW V3.0 / Core V1.6\0"
    jumps = 'live_frame live_stop live_end bayer adjust resolved dynamic playback wait_event driver'.split() + ['af_budget', 'af_cancel_init', 'af_clock', 'af_dispatch', 'af_metric', 'af_midpoint', 'af_prime', 'af_release_done', 'auto_solve', 'bulb_tick', 'command', 'exp_clock', 'exp_end', 'flash_bound', 'iso_entry', 'iso_number', 'jpeg_start', 'mf_choose', 'mf_crop', 'mf_ready', 'mf_receive', 'pc_after_drain', 'pc_receive', 'pc_record', 'play_digits', 'play_iso', 'shake_reference', 'wb_preview']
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
    parser.add_argument("--out", type=Path, help="optional new output file on the PC")
    args = parser.parse_args()
    image = rebuild(args.update.read_bytes())
    if args.out:
        with args.out.open("xb") as f:
            f.write(image)
    print("C-720UZ V3.0 verified", digest(image))
