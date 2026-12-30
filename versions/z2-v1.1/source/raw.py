"""Stock SX745 v745-79 still-capture calls only, ARM little endian."""
import struct


HOOKS = (
    (0x128880, 0xE51F99D4, "raw_gate"),
    (0x1288AC, 0xEBFF0A4B, "raw_open"),
    (0x128918, 0xEBFFF209, "raw_account"),
    (0x1289B4, 0xEB00134B, "raw_encode"),
    (0x128B6C, 0xEBFFA88B, "raw_dispatch"),
    (0x10E3AC, 0xEBFF738B, "raw_jpeg"),
    (0x10E618, 0xEBFF72F0, "raw_jpeg"),
)


def apply(patch, symbols):
    for pc, expected, entry in HOOKS:
        delta = symbols[entry] - pc - 8
        assert delta % 4 == 0 and -0x2000000 <= delta < 0x2000000
        opcode = 0xEB000000 | ((delta // 4) & 0xFFFFFF)
        patch(pc, struct.pack("<I", expected), struct.pack("<I", opcode))
