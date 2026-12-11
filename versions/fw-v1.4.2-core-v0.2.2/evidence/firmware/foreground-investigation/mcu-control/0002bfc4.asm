0002bfc4  9de3bf98  save %sp,-0x68,%sp
0002bfc8  b20e60ff  and %i1,0xff,%i1
0002bfcc  84102004  mov 0x4,%g2
0002bfd0  c437bff8  sth %g2,[%fp+-0x8]
0002bfd4  8410200c  mov 0xc,%g2
0002bfd8  c42fbffa  stb %g2,[%fp+-0x6]
0002bfdc  f22fbffb  stb %i1,[%fp+-0x5]
0002bfe0  9b3e2018  sra %i0,0x18,%o5
0002bfe4  980b60ff  and %o5,0xff,%o4
0002bfe8  d82fbffc  stb %o4,[%fp+-0x4]
0002bfec  9407bffc  add %fp,-0x4,%o2
0002bff0  9602a001  add %o2,0x1,%o3
0002bff4  933e2010  sra %i0,0x10,%o1
0002bff8  900a60ff  and %o1,0xff,%o0
0002bffc  d02ae000  stb %o0,[%o3]
0002c000  9807bffc  add %fp,-0x4,%o4
0002c004  9a032002  add %o4,0x2,%o5
0002c008  973e2008  sra %i0,0x8,%o3
0002c00c  940ae0ff  and %o3,0xff,%o2
0002c010  d42b6000  stb %o2,[%o5]
0002c014  9007bffc  add %fp,-0x4,%o0
0002c018  92022003  add %o0,0x3,%o1
0002c01c  9a0e20ff  and %i0,0xff,%o5
0002c020  da2a6000  stb %o5,[%o1]
0002c024  9007bff8  add %fp,-0x8,%o0
0002c028  7ffff424  call 0x000290b8
0002c02c  01000000  _nop
0002c030  9e100008  mov %o0,%o7
0002c034  80a3c000  cmp %o7,%g0
0002c038  02800009  be 0x0002c05c
0002c03c  01000000  _nop
0002c040  9007bff8  add %fp,-0x8,%o0
0002c044  7ffff4c9  call 0x00029368
0002c048  01000000  _nop
0002c04c  9e100008  mov %o0,%o7
0002c050  80a3c000  cmp %o7,%g0
0002c054  02bffffb  be 0x0002c040
0002c058  01000000  _nop
0002c05c  81c7e008  ret
0002c060  91ee0000  _restore %i0,%g0,%o0
