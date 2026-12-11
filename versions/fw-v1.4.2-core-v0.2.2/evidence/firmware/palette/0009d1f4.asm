0009d1f4  9de3bfa0  save %sp,-0x60,%sp
0009d1f8  05005f87  sethi %hi(0x17e1c00),%g2
0009d1fc  da00a3d8  lduw [%g2+0x3d8],%o5
0009d200  80a34000  cmp %o5,%g0
0009d204  02800006  be 0x0009d21c
0009d208  01000000  _nop
0009d20c  29005f87  sethi %hi(0x17e1c00),%l4
0009d210  c02523d8  stw %g0,[%l4+0x3d8]
0009d214  7ffe39d2  call 0x0002b95c
0009d218  01000000  _nop
0009d21c  81c7e008  ret
0009d220  91ee0000  _restore %i0,%g0,%o0
