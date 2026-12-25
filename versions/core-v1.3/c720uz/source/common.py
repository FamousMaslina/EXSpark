"""ST20-C1 names and signed operands from EXS-Harness Full 3.6."""
MASK = 0xffffffff
PRIMARY = "j ldlp pfix ldnl ldc ldnlp nfix ldl adc fcall cj ajw eqc stl stnl opr".split()
OPS = """
rev dup rot arot add sub mul wsub not and or shl shr jab timeslice breakpoint
addc subc mac umac smul smacinit smacloop biquad divstep unsign saturate gt gtu order orderu ashr
xor xbword xsword bitld bitst bitmask statusset statusclr statustst rmw lbinc sbinc lsinc lsxinc ssinc lwinc
swinc ecall eret run stop signal wait enqueue dequeue ldtdesc ldpi gajw ldprodid io swap32 nop
""".split()


def signed(x, bits=32):
    sign = 1 << (bits - 1)
    return (x & (sign - 1)) - (x & sign)

from pathlib import Path
HERE = Path(__file__).resolve().parent
