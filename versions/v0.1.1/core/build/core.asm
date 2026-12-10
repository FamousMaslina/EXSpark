
D:\Tudi\Proiecte\c2proj\c2-exspark-loader\core-v0.1.1\build\a\core.elf:     file format elf32-sparc


Disassembly of section .text:

00000000 <compose-0x18>:
   0:	00 00 01 f4 	unimp  0x1f4
			0: R_SPARC_32	.text+0x1f4
   4:	00 00 02 10 	unimp  0x210
			4: R_SPARC_32	.text+0x210
   8:	00 00 02 2c 	unimp  0x22c
			8: R_SPARC_32	.text+0x22c
   c:	00 00 02 80 	unimp  0x280
			c: R_SPARC_32	.text+0x280
  10:	00 00 02 c4 	unimp  0x2c4
			10: R_SPARC_32	.text+0x2c4
  14:	00 00 02 a0 	unimp  0x2a0
			14: R_SPARC_32	.text+0x2a0

00000018 <compose>:
  18:	9d e3 bf 98 	save  %sp, -104, %sp
  1c:	d8 06 20 0c 	ld  [ %i0 + 0xc ], %o4
  20:	bb 33 20 01 	srl  %o4, 1, %i5
  24:	83 2f 60 03 	sll  %i5, 3, %g1
  28:	82 00 40 1d 	add  %g1, %i5, %g1
  2c:	83 28 60 04 	sll  %g1, 4, %g1
  30:	82 00 60 b0 	add  %g1, 0xb0, %g1
  34:	f4 06 20 08 	ld  [ %i0 + 8 ], %i2
  38:	25 00 00 03 	sethi  %hi(0xc00), %l2
			38: R_SPARC_HI22	.bss+0x8
  3c:	b4 06 80 01 	add  %i2, %g1, %i2
  40:	37 00 00 03 	sethi  %hi(0xc00), %i3
			40: R_SPARC_HI22	.bss+0xc
  44:	31 00 00 04 	sethi  %hi(0x1000), %i0
  48:	3b 00 00 05 	sethi  %hi(0x1400), %i5
  4c:	15 00 00 00 	sethi  %hi(0), %o2
			4c: R_SPARC_HI22	.rodata
  50:	ba 17 61 00 	or  %i5, 0x100, %i5
  54:	ea 04 a1 58 	ld  [ %l2 + 0x158 ], %l5
			54: R_SPARC_LO10	.bss+0x8
  58:	98 0b 3f fe 	and  %o4, -2, %o4
  5c:	b6 16 e1 5c 	or  %i3, 0x15c, %i3
			5c: R_SPARC_LO10	.bss+0xc
  60:	9a 10 20 00 	clr  %o5
  64:	b0 16 22 49 	or  %i0, 0x249, %i0
  68:	96 10 22 a3 	mov  0x2a3, %o3
  6c:	82 10 20 00 	clr  %g1
  70:	ac 10 20 07 	mov  7, %l6
  74:	2f 3f ff e0 	sethi  %hi(0xffff8000), %l7
  78:	94 12 a2 dc 	or  %o2, 0x2dc, %o2
			78: R_SPARC_LO10	.rodata
  7c:	fa 27 bf fc 	st  %i5, [ %fp + -4 ]
  80:	b8 06 bf 58 	add  %i2, -168, %i4
  84:	92 10 00 1b 	mov  %i3, %o1
  88:	a0 10 00 0d 	mov  %o5, %l0
  8c:	fa 17 00 00 	lduh  [ %i4 ], %i5
  90:	80 a5 60 00 	cmp  %l5, 0
  94:	02 80 00 13 	be  e0 <compose+0xc8>
  98:	9e 10 00 1d 	mov  %i5, %o7
  9c:	9e 1e 00 1d 	xor  %i0, %i5, %o7
  a0:	e6 12 40 00 	lduh  [ %o1 ], %l3
  a4:	9f 2b e0 10 	sll  %o7, 0x10, %o7
  a8:	23 00 00 20 	sethi  %hi(0x8000), %l1
  ac:	9f 33 e0 10 	srl  %o7, 0x10, %o7
  b0:	90 10 20 00 	clr  %o0
  b4:	a9 2d 80 08 	sll  %l6, %o0, %l4
  b8:	80 8b c0 14 	btst  %o7, %l4
  bc:	32 80 00 02 	bne,a   c4 <compose+0xac>
  c0:	a2 14 40 14 	or  %l1, %l4, %l1
  c4:	90 02 20 03 	add  %o0, 3, %o0
  c8:	80 a2 20 0f 	cmp  %o0, 0xf
  cc:	32 bf ff fb 	bne,a   b8 <compose+0xa0>
  d0:	a9 2d 80 08 	sll  %l6, %o0, %l4
  d4:	9e 1c c0 1d 	xor  %l3, %i5, %o7
  d8:	9e 0b c0 11 	and  %o7, %l1, %o7
  dc:	9e 1b c0 13 	xor  %o7, %l3, %o7
  e0:	80 a6 60 00 	cmp  %i1, 0
  e4:	12 80 00 04 	bne  f4 <compose+0xdc>
  e8:	de 32 40 00 	sth  %o7, [ %o1 ]
  ec:	9e 0f 40 17 	and  %i5, %l7, %o7
  f0:	9e 13 c0 18 	or  %o7, %i0, %o7
  f4:	91 2b e0 10 	sll  %o7, 0x10, %o0
  f8:	bb 2f 60 10 	sll  %i5, 0x10, %i5
  fc:	80 a7 40 08 	cmp  %i5, %o0
 100:	32 80 00 02 	bne,a   108 <compose+0xf0>
 104:	de 37 00 00 	sth  %o7, [ %i4 ]
 108:	96 82 ff ff 	addcc  %o3, -1, %o3
 10c:	12 80 00 0e 	bne  144 <compose+0x12c>
 110:	a0 04 20 01 	inc  %l0
 114:	3b 00 00 05 	sethi  %hi(0x1400), %i5
 118:	ba 17 60 ff 	or  %i5, 0xff, %i5	! 14ff <saved+0x7a3>
 11c:	80 a4 00 1d 	cmp  %l0, %i5
 120:	38 80 00 0a 	bgu,a   148 <compose+0x130>
 124:	b8 07 20 02 	add  %i4, 2, %i4
 128:	ba 00 60 02 	add  %g1, 2, %i5
 12c:	82 00 60 03 	add  %g1, 3, %g1
 130:	b0 07 40 1d 	add  %i5, %i5, %i0
 134:	82 00 40 01 	add  %g1, %g1, %g1
 138:	d6 12 80 18 	lduh  [ %o2 + %i0 ], %o3
 13c:	f0 12 80 01 	lduh  [ %o2 + %g1 ], %i0
 140:	82 10 00 1d 	mov  %i5, %g1
 144:	b8 07 20 02 	add  %i4, 2, %i4
 148:	80 a7 00 1a 	cmp  %i4, %i2
 14c:	12 bf ff d0 	bne  8c <compose+0x74>
 150:	92 02 60 02 	add  %o1, 2, %o1
 154:	9a 03 60 54 	add  %o5, 0x54, %o5
 158:	fa 07 bf fc 	ld  [ %fp + -4 ], %i5
 15c:	b4 07 00 0c 	add  %i4, %o4, %i2
 160:	80 a3 40 1d 	cmp  %o5, %i5
 164:	12 bf ff c7 	bne  80 <compose+0x68>
 168:	b6 06 e0 a8 	add  %i3, 0xa8, %i3
 16c:	b2 1e 60 01 	xor  %i1, 1, %i1
 170:	f2 24 a1 58 	st  %i1, [ %l2 + 0x158 ]
			170: R_SPARC_LO10	.bss+0x8
 174:	81 c7 e0 08 	ret 
 178:	81 e8 00 00 	restore 

0000017c <exspark_main>:
 17c:	9d e3 bf a0 	save  %sp, -96, %sp
 180:	90 10 00 18 	mov  %i0, %o0
 184:	f0 06 00 00 	ld  [ %i0 ], %i0
 188:	80 a6 20 01 	cmp  %i0, 1
 18c:	12 80 00 26 	bne  224 <exspark_main+0xa8>
 190:	01 00 00 00 	nop 
 194:	c2 02 20 04 	ld  [ %o0 + 4 ], %g1
 198:	80 a0 60 18 	cmp  %g1, 0x18
 19c:	12 80 00 22 	bne  224 <exspark_main+0xa8>
 1a0:	01 00 00 00 	nop 
 1a4:	c2 02 20 0c 	ld  [ %o0 + 0xc ], %g1
 1a8:	80 a0 60 b8 	cmp  %g1, 0xb8
 1ac:	12 80 00 1e 	bne  224 <exspark_main+0xa8>
 1b0:	01 00 00 00 	nop 
 1b4:	c2 02 20 10 	ld  [ %o0 + 0x10 ], %g1
 1b8:	80 a0 60 f0 	cmp  %g1, 0xf0
 1bc:	12 80 00 1a 	bne  224 <exspark_main+0xa8>
 1c0:	01 00 00 00 	nop 
 1c4:	c2 02 20 14 	ld  [ %o0 + 0x14 ], %g1
 1c8:	80 a0 61 cc 	cmp  %g1, 0x1cc
 1cc:	12 80 00 16 	bne  224 <exspark_main+0xa8>
 1d0:	b2 06 7f ff 	add  %i1, -1, %i1
 1d4:	80 a6 60 05 	cmp  %i1, 5
 1d8:	18 80 00 13 	bgu  224 <exspark_main+0xa8>
 1dc:	b3 2e 60 02 	sll  %i1, 2, %i1
 1e0:	03 00 00 00 	sethi  %hi(0), %g1
			1e0: R_SPARC_HI22	.text
 1e4:	82 10 60 00 	mov  %g1, %g1	! 0 <compose-0x18>
			1e4: R_SPARC_LO10	.text
 1e8:	c2 00 40 19 	ld  [ %g1 + %i1 ], %g1
 1ec:	81 c0 40 00 	jmp  %g1
 1f0:	01 00 00 00 	nop 
 1f4:	03 00 00 03 	sethi  %hi(0xc00), %g1
			1f4: R_SPARC_HI22	.bss+0x8
 1f8:	c0 20 61 58 	clr  [ %g1 + 0x158 ]	! d58 <visible>
			1f8: R_SPARC_LO10	.bss+0x8
 1fc:	03 00 00 03 	sethi  %hi(0xc00), %g1
			1fc: R_SPARC_HI22	.bss+0x4
 200:	c0 20 61 54 	clr  [ %g1 + 0x154 ]	! d54 <desired>
			200: R_SPARC_LO10	.bss+0x4
 204:	03 00 00 03 	sethi  %hi(0xc00), %g1
			204: R_SPARC_HI22	.bss
 208:	10 80 00 07 	b  224 <exspark_main+0xa8>
 20c:	c0 20 61 50 	clr  [ %g1 + 0x150 ]	! d50 <up_release_pending>
			20c: R_SPARC_LO10	.bss
 210:	03 00 00 03 	sethi  %hi(0xc00), %g1
			210: R_SPARC_HI22	.bss+0x4
 214:	ba 10 20 01 	mov  1, %i5
 218:	fa 20 61 54 	st  %i5, [ %g1 + 0x154 ]
			218: R_SPARC_LO10	.bss+0x4
 21c:	7f ff ff 7f 	call  18 <compose>
 220:	92 10 20 00 	clr  %o1
 224:	81 c7 e0 08 	ret 
 228:	91 e8 20 00 	restore  %g0, 0, %o0
 22c:	3b 00 00 03 	sethi  %hi(0xc00), %i5
			22c: R_SPARC_HI22	.bss+0x4
 230:	c2 07 61 54 	ld  [ %i5 + 0x154 ], %g1	! d54 <desired>
			230: R_SPARC_LO10	.bss+0x4
 234:	80 a0 00 01 	cmp  %g0, %g1
 238:	b8 60 3f ff 	subx  %g0, -1, %i4
 23c:	f8 27 61 54 	st  %i4, [ %i5 + 0x154 ]
			23c: R_SPARC_LO10	.bss+0x4
 240:	80 a0 60 00 	cmp  %g1, 0
 244:	02 80 00 08 	be  264 <exspark_main+0xe8>
 248:	92 10 20 00 	clr  %o1
 24c:	03 00 00 03 	sethi  %hi(0xc00), %g1
			24c: R_SPARC_HI22	.bss+0x8
 250:	c2 00 61 58 	ld  [ %g1 + 0x158 ], %g1	! d58 <visible>
			250: R_SPARC_LO10	.bss+0x8
 254:	80 a0 60 00 	cmp  %g1, 0
 258:	02 80 00 06 	be  270 <exspark_main+0xf4>
 25c:	03 00 00 03 	sethi  %hi(0xc00), %g1
			25c: R_SPARC_HI22	.bss
 260:	92 10 20 01 	mov  1, %o1
 264:	7f ff ff 6d 	call  18 <compose>
 268:	01 00 00 00 	nop 
 26c:	03 00 00 03 	sethi  %hi(0xc00), %g1
			26c: R_SPARC_HI22	.bss
 270:	ba 10 20 01 	mov  1, %i5
 274:	fa 20 61 50 	st  %i5, [ %g1 + 0x150 ]
			274: R_SPARC_LO10	.bss
 278:	81 c7 e0 08 	ret 
 27c:	81 e8 00 00 	restore 
 280:	03 00 00 03 	sethi  %hi(0xc00), %g1
			280: R_SPARC_HI22	.bss
 284:	fa 00 61 50 	ld  [ %g1 + 0x150 ], %i5	! d50 <up_release_pending>
			284: R_SPARC_LO10	.bss
 288:	80 a7 60 00 	cmp  %i5, 0
 28c:	02 bf ff e6 	be  224 <exspark_main+0xa8>
 290:	01 00 00 00 	nop 
 294:	c0 20 61 50 	clr  [ %g1 + 0x150 ]
			294: R_SPARC_LO10	.bss
 298:	81 c7 e0 08 	ret 
 29c:	81 e8 00 00 	restore 
 2a0:	03 00 00 03 	sethi  %hi(0xc00), %g1
			2a0: R_SPARC_HI22	.bss+0x8
 2a4:	c2 00 61 58 	ld  [ %g1 + 0x158 ], %g1	! d58 <visible>
			2a4: R_SPARC_LO10	.bss+0x8
 2a8:	80 a0 60 00 	cmp  %g1, 0
 2ac:	22 bf ff d5 	be,a   200 <exspark_main+0x84>
 2b0:	03 00 00 03 	sethi  %hi(0xc00), %g1
			2b0: R_SPARC_HI22	.bss+0x4
 2b4:	7f ff ff 59 	call  18 <compose>
 2b8:	92 10 20 01 	mov  1, %o1
 2bc:	10 bf ff d1 	b  200 <exspark_main+0x84>
 2c0:	03 00 00 03 	sethi  %hi(0xc00), %g1
			2c0: R_SPARC_HI22	.bss+0x4
 2c4:	03 00 00 03 	sethi  %hi(0xc00), %g1
			2c4: R_SPARC_HI22	.bss+0x4
 2c8:	c2 00 61 54 	ld  [ %g1 + 0x154 ], %g1	! d54 <desired>
			2c8: R_SPARC_LO10	.bss+0x4
 2cc:	80 a0 60 00 	cmp  %g1, 0
 2d0:	02 bf ff d5 	be  224 <exspark_main+0xa8>
 2d4:	01 00 00 00 	nop 
 2d8:	30 bf ff d1 	b,a   21c <exspark_main+0xa0>
