0006cdd0  9de3bfa0  save %sp,-0x60,%sp
0006cdd4  b12e2018  sll %i0,0x18,%i0
0006cdd8  b13e2018  sra %i0,0x18,%i0
0006cddc  29005fc4  sethi %hi(0x17f1000),%l4
0006cde0  f02d2154  stb %i0,[%l4+0x154]
0006cde4  841020fe  mov 0xfe,%g2
0006cde8  c42fbffd  stb %g2,[%fp+-0x3]
0006cdec  c02fbffe  stb %g0,[%fp+-0x2]
0006cdf0  c02fbfff  stb %g0,[%fp+-0x1]
0006cdf4  90102001  mov 0x1,%o0
0006cdf8  9207bffd  add %fp,-0x3,%o1
0006cdfc  7ffe991a  call 0x00013264
0006ce00  01000000  _nop
0006ce04  c02fbffd  stb %g0,[%fp+-0x3]
0006ce08  c02fbffe  stb %g0,[%fp+-0x2]
0006ce0c  c02fbfff  stb %g0,[%fp+-0x1]
0006ce10  90102002  mov 0x2,%o0
0006ce14  9207bffd  add %fp,-0x3,%o1
0006ce18  7ffe9913  call 0x00013264
0006ce1c  01000000  _nop
0006ce20  84102080  mov 0x80,%g2
0006ce24  c42fbffd  stb %g2,[%fp+-0x3]
0006ce28  c02fbfff  stb %g0,[%fp+-0x1]
0006ce2c  c02fbffe  stb %g0,[%fp+-0x2]
0006ce30  90102006  mov 0x6,%o0
0006ce34  9207bffd  add %fp,-0x3,%o1
0006ce38  7ffe990b  call 0x00013264
0006ce3c  01000000  _nop
0006ce40  90100018  mov %i0,%o0
0006ce44  80a22005  cmp %o0,0x5
0006ce48  1480010b  bg 0x0006d274
0006ce4c  01000000  _nop
0006ce50  80a20000  cmp %o0,%g0
0006ce54  06800108  bl 0x0006d274
0006ce58  01000000  _nop
0006ce5c  992a2002  sll %o0,0x2,%o4
0006ce60  170001b3  sethi %hi(0x6cc00),%o3
0006ce64  9612e274  or %o3,0x274,%o3
0006ce68  da02c00c  lduw [%o3+%o4],%o5
0006ce6c  81c34000  jmpl %o5+%g0
0006ce70  01000000  _nop
0006d274  81c7e008  ret
0006d278  91ee0000  _restore %i0,%g0,%o0
