# Two pixels per byte, doubled vertically. The two identical nibbles make
# this independent of the still-unverified left/right nibble order.
def badge():
    font = {
        "R": (30,17,17,30,20,18,17), "A": (14,17,17,31,17,17,17),
        "W": (17,17,17,21,21,21,10), "M": (17,27,21,21,17,17,17),
        "E": (31,16,16,30,16,16,31), "D": (30,17,17,17,17,17,30),
        " ": (0,)*7,
    }
    out = bytearray(b"\x11"*112)
    for y in range(7):
        line = bytearray(b"\x11"*2)
        for letter in "RAW ARMED":
            line.extend(0x66 if font[letter][y] & (16 >> x) else 0x11 for x in range(6))
        out.extend(line*2)
    out.extend(b"\x11"*112)
    assert len(out) == 56*18
    return out
