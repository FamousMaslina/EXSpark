
D:\Tudi\Proiecte\c2proj\c2-exspark-loader\build\v1-e\core.elf:     file format elf32-sparc


Disassembly of section .text:

00000000 <hide-0x1c>:
   0:	00 00 03 4c 	unimp  0x34c
			0: R_SPARC_32	.text+0x34c
   4:	00 00 03 68 	unimp  0x368
			4: R_SPARC_32	.text+0x368
   8:	00 00 03 84 	unimp  0x384
			8: R_SPARC_32	.text+0x384
   c:	00 00 03 dc 	unimp  0x3dc
			c: R_SPARC_32	.text+0x3dc
  10:	00 00 04 18 	unimp  0x418
			10: R_SPARC_32	.text+0x418
  14:	00 00 03 fc 	unimp  0x3fc
			14: R_SPARC_32	.text+0x3fc
  18:	00 00 04 0c 	unimp  0x40c
			18: R_SPARC_32	.text+0x40c

0000001c <hide>:
  1c:	9d e3 bf a0 	save  %sp, -96, %sp
  20:	1f 00 00 01 	sethi  %hi(0x400), %o7
			20: R_SPARC_HI22	.bss+0x8
  24:	c2 03 e1 08 	ld  [ %o7 + 0x108 ], %g1	! 508 <visible>
			24: R_SPARC_LO10	.bss+0x8
  28:	80 a0 60 00 	cmp  %g1, 0
  2c:	02 80 00 1c 	be  9c <hide+0x80>
  30:	35 00 00 01 	sethi  %hi(0x400), %i2
			30: R_SPARC_HI22	.bss+0xc
  34:	f6 06 20 0c 	ld  [ %i0 + 0xc ], %i3
  38:	da 06 20 08 	ld  [ %i0 + 8 ], %o5
  3c:	b7 36 e0 01 	srl  %i3, 1, %i3
  40:	83 2e e0 03 	sll  %i3, 3, %g1
  44:	31 00 00 05 	sethi  %hi(0x1400), %i0
  48:	82 00 40 1b 	add  %g1, %i3, %g1
  4c:	b4 16 a1 0c 	or  %i2, 0x10c, %i2
			4c: R_SPARC_LO10	.bss+0xc
  50:	83 28 60 03 	sll  %g1, 3, %g1
  54:	b2 10 20 00 	clr  %i1
  58:	b0 16 21 00 	or  %i0, 0x100, %i0
  5c:	ba 00 40 01 	add  %g1, %g1, %i5
  60:	b8 10 20 00 	clr  %i4
  64:	ba 03 40 1d 	add  %o5, %i5, %i5
  68:	ba 07 60 08 	add  %i5, 8, %i5
  6c:	d8 16 80 1c 	lduh  [ %i2 + %i4 ], %o4
  70:	d8 37 40 1c 	sth  %o4, [ %i5 + %i4 ]
  74:	b8 07 20 02 	add  %i4, 2, %i4
  78:	80 a7 20 a8 	cmp  %i4, 0xa8
  7c:	32 bf ff fd 	bne,a   70 <hide+0x54>
  80:	d8 16 80 1c 	lduh  [ %i2 + %i4 ], %o4
  84:	b2 06 60 54 	add  %i1, 0x54, %i1
  88:	82 00 40 1b 	add  %g1, %i3, %g1
  8c:	80 a6 40 18 	cmp  %i1, %i0
  90:	12 bf ff f3 	bne  5c <hide+0x40>
  94:	b4 06 a0 a8 	add  %i2, 0xa8, %i2
  98:	c0 23 e1 08 	clr  [ %o7 + 0x108 ]
			98: R_SPARC_LO10	.bss+0x8
  9c:	81 c7 e0 08 	ret 
  a0:	81 e8 00 00 	restore 

000000a4 <text>:
  a4:	9d e3 bf a0 	save  %sp, -96, %sp
  a8:	15 00 00 01 	sethi  %hi(0x400), %o2
			a8: R_SPARC_HI22	.rodata+0xb8
  ac:	13 00 00 01 	sethi  %hi(0x400), %o1
			ac: R_SPARC_HI22	.rodata+0x40
  b0:	b8 10 20 12 	mov  0x12, %i4
  b4:	94 12 a0 e8 	or  %o2, 0xe8, %o2
			b4: R_SPARC_LO10	.rodata+0xb8
  b8:	92 12 60 70 	or  %o1, 0x70, %o1
			b8: R_SPARC_LO10	.rodata+0x40
  bc:	90 10 20 0c 	mov  0xc, %o0
  c0:	a0 10 20 07 	mov  7, %l0
  c4:	fa 4e 40 00 	ldsb  [ %i1 ], %i5
  c8:	80 a7 60 00 	cmp  %i5, 0
  cc:	02 80 00 04 	be  dc <text+0x38>
  d0:	80 a7 20 d2 	cmp  %i4, 0xd2
  d4:	12 80 00 04 	bne  e4 <text+0x40>
  d8:	82 10 20 00 	clr  %g1
  dc:	81 c7 e0 08 	ret 
  e0:	81 e8 00 00 	restore 
  e4:	f6 4a 80 01 	ldsb  [ %o2 + %g1 ], %i3
  e8:	80 a6 e0 00 	cmp  %i3, 0
  ec:	02 80 00 3d 	be  1e0 <text+0x13c>
  f0:	80 a6 c0 1d 	cmp  %i3, %i5
  f4:	32 bf ff fc 	bne,a   e4 <text+0x40>
  f8:	82 00 60 01 	inc  %g1
  fc:	9f 28 60 02 	sll  %g1, 2, %o7
 100:	98 07 00 1c 	add  %i4, %i4, %o4
 104:	9e 03 c0 01 	add  %o7, %g1, %o7
 108:	9a 10 20 00 	clr  %o5
 10c:	9e 03 c0 09 	add  %o7, %o1, %o7
 110:	e2 0b c0 0d 	ldub  [ %o7 + %o5 ], %l1
 114:	b6 10 20 00 	clr  %i3
 118:	83 34 40 1b 	srl  %l1, %i3, %g1
 11c:	80 88 60 01 	btst  1, %g1
 120:	22 80 00 26 	be,a   1b8 <text+0x114>
 124:	b6 06 e0 01 	inc  %i3
 128:	82 06 80 1b 	add  %i2, %i3, %g1
 12c:	e4 06 20 0c 	ld  [ %i0 + 0xc ], %l2
 130:	d6 06 20 08 	ld  [ %i0 + 8 ], %o3
 134:	a5 34 a0 01 	srl  %l2, 1, %l2
 138:	a6 10 00 0c 	mov  %o4, %l3
 13c:	a4 5c 80 01 	smul  %l2, %g1, %l2
 140:	82 10 20 00 	clr  %g1
 144:	a6 04 ff fb 	add  %l3, -5, %l3
 148:	80 a4 e0 04 	cmp  %l3, 4
 14c:	18 bf ff fe 	bgu  144 <text+0xa0>
 150:	82 00 60 01 	inc  %g1
 154:	82 04 80 01 	add  %l2, %g1, %g1
 158:	82 00 40 01 	add  %g1, %g1, %g1
 15c:	ba 04 c0 13 	add  %l3, %l3, %i5
 160:	e8 12 c0 01 	lduh  [ %o3 + %g1 ], %l4
 164:	ba 07 40 13 	add  %i5, %l3, %i5
 168:	a6 03 20 01 	add  %o4, 1, %l3
 16c:	ba 22 00 1d 	sub  %o0, %i5, %i5
 170:	bb 2c 00 1d 	sll  %l0, %i5, %i5
 174:	ba 17 40 14 	or  %i5, %l4, %i5
 178:	fa 32 c0 01 	sth  %i5, [ %o3 + %g1 ]
 17c:	82 10 20 00 	clr  %g1
 180:	a6 04 ff fb 	add  %l3, -5, %l3
 184:	80 a4 e0 04 	cmp  %l3, 4
 188:	18 bf ff fe 	bgu  180 <text+0xdc>
 18c:	82 00 60 01 	inc  %g1
 190:	82 00 40 12 	add  %g1, %l2, %g1
 194:	ba 04 c0 13 	add  %l3, %l3, %i5
 198:	82 00 40 01 	add  %g1, %g1, %g1
 19c:	ba 07 40 13 	add  %i5, %l3, %i5
 1a0:	e4 12 c0 01 	lduh  [ %o3 + %g1 ], %l2
 1a4:	ba 22 00 1d 	sub  %o0, %i5, %i5
 1a8:	bb 2c 00 1d 	sll  %l0, %i5, %i5
 1ac:	ba 17 40 12 	or  %i5, %l2, %i5
 1b0:	fa 32 c0 01 	sth  %i5, [ %o3 + %g1 ]
 1b4:	b6 06 e0 01 	inc  %i3
 1b8:	80 a6 e0 07 	cmp  %i3, 7
 1bc:	12 bf ff d8 	bne  11c <text+0x78>
 1c0:	83 34 40 1b 	srl  %l1, %i3, %g1
 1c4:	9a 03 60 01 	inc  %o5
 1c8:	80 a3 60 05 	cmp  %o5, 5
 1cc:	12 bf ff d1 	bne  110 <text+0x6c>
 1d0:	98 03 20 02 	add  %o4, 2, %o4
 1d4:	b8 07 20 06 	add  %i4, 6, %i4
 1d8:	10 bf ff bb 	b  c4 <text+0x20>
 1dc:	b2 06 60 01 	inc  %i1
 1e0:	10 bf ff c7 	b  fc <text+0x58>
 1e4:	82 10 20 00 	clr  %g1

000001e8 <show>:
 1e8:	9d e3 bf a0 	save  %sp, -96, %sp
 1ec:	21 00 00 01 	sethi  %hi(0x400), %l0
			1ec: R_SPARC_HI22	.bss+0x8
 1f0:	c2 04 21 08 	ld  [ %l0 + 0x108 ], %g1	! 508 <visible>
			1f0: R_SPARC_LO10	.bss+0x8
 1f4:	80 a0 60 00 	cmp  %g1, 0
 1f8:	12 80 00 34 	bne  2c8 <show+0xe0>
 1fc:	35 00 00 01 	sethi  %hi(0x400), %i2
			1fc: R_SPARC_HI22	.bss+0xc
 200:	f6 06 20 0c 	ld  [ %i0 + 0xc ], %i3
 204:	b7 36 e0 01 	srl  %i3, 1, %i3
 208:	1f 00 00 04 	sethi  %hi(0x1000), %o7
 20c:	83 2e e0 03 	sll  %i3, 3, %g1
 210:	1b 00 00 05 	sethi  %hi(0x1400), %o5
 214:	82 00 40 1b 	add  %g1, %i3, %g1
 218:	d8 06 20 08 	ld  [ %i0 + 8 ], %o4
 21c:	83 28 60 03 	sll  %g1, 3, %g1
 220:	b4 16 a1 0c 	or  %i2, 0x10c, %i2
			220: R_SPARC_LO10	.bss+0xc
 224:	b2 10 20 00 	clr  %i1
 228:	9e 13 e2 49 	or  %o7, 0x249, %o7
 22c:	9a 13 61 00 	or  %o5, 0x100, %o5
 230:	ba 00 40 01 	add  %g1, %g1, %i5
 234:	b8 10 20 00 	clr  %i4
 238:	ba 03 00 1d 	add  %o4, %i5, %i5
 23c:	ba 07 60 08 	add  %i5, 8, %i5
 240:	d6 17 40 1c 	lduh  [ %i5 + %i4 ], %o3
 244:	d6 36 80 1c 	sth  %o3, [ %i2 + %i4 ]
 248:	de 37 40 1c 	sth  %o7, [ %i5 + %i4 ]
 24c:	b8 07 20 02 	add  %i4, 2, %i4
 250:	80 a7 20 a8 	cmp  %i4, 0xa8
 254:	12 bf ff fb 	bne  240 <show+0x58>
 258:	01 00 00 00 	nop 
 25c:	b2 06 60 54 	add  %i1, 0x54, %i1
 260:	82 00 40 1b 	add  %g1, %i3, %g1
 264:	80 a6 40 0d 	cmp  %i1, %o5
 268:	12 bf ff f2 	bne  230 <show+0x48>
 26c:	b4 06 a0 a8 	add  %i2, 0xa8, %i2
 270:	94 10 20 50 	mov  0x50, %o2
 274:	90 10 00 18 	mov  %i0, %o0
 278:	13 00 00 01 	sethi  %hi(0x400), %o1
			278: R_SPARC_HI22	.rodata
 27c:	7f ff ff 8a 	call  a4 <text>
 280:	92 12 60 30 	or  %o1, 0x30, %o1	! 430 <exspark_main+0x160>
			280: R_SPARC_LO10	.rodata
 284:	94 10 20 5d 	mov  0x5d, %o2
 288:	90 10 00 18 	mov  %i0, %o0
 28c:	13 00 00 01 	sethi  %hi(0x400), %o1
			28c: R_SPARC_HI22	.rodata+0x8
 290:	7f ff ff 85 	call  a4 <text>
 294:	92 12 60 38 	or  %o1, 0x38, %o1	! 438 <exspark_main+0x168>
			294: R_SPARC_LO10	.rodata+0x8
 298:	94 10 20 6a 	mov  0x6a, %o2
 29c:	90 10 00 18 	mov  %i0, %o0
 2a0:	13 00 00 01 	sethi  %hi(0x400), %o1
			2a0: R_SPARC_HI22	.rodata+0x18
 2a4:	7f ff ff 80 	call  a4 <text>
 2a8:	92 12 60 48 	or  %o1, 0x48, %o1	! 448 <exspark_main+0x178>
			2a8: R_SPARC_LO10	.rodata+0x18
 2ac:	94 10 20 77 	mov  0x77, %o2
 2b0:	13 00 00 01 	sethi  %hi(0x400), %o1
			2b0: R_SPARC_HI22	.rodata+0x28
 2b4:	90 10 00 18 	mov  %i0, %o0
 2b8:	7f ff ff 7b 	call  a4 <text>
 2bc:	92 12 60 58 	or  %o1, 0x58, %o1
			2bc: R_SPARC_LO10	.rodata+0x28
 2c0:	82 10 20 01 	mov  1, %g1
 2c4:	c2 24 21 08 	st  %g1, [ %l0 + 0x108 ]
			2c4: R_SPARC_LO10	.bss+0x8
 2c8:	81 c7 e0 08 	ret 
 2cc:	81 e8 00 00 	restore 

000002d0 <exspark_main>:
 2d0:	9d e3 bf a0 	save  %sp, -96, %sp
 2d4:	90 10 00 18 	mov  %i0, %o0
 2d8:	f0 06 00 00 	ld  [ %i0 ], %i0
 2dc:	80 a6 20 01 	cmp  %i0, 1
 2e0:	32 80 00 39 	bne,a   3c4 <exspark_main+0xf4>
 2e4:	b0 10 20 00 	clr  %i0
 2e8:	c2 02 20 04 	ld  [ %o0 + 4 ], %g1
 2ec:	80 a0 60 18 	cmp  %g1, 0x18
 2f0:	32 80 00 35 	bne,a   3c4 <exspark_main+0xf4>
 2f4:	b0 10 20 00 	clr  %i0
 2f8:	c2 02 20 0c 	ld  [ %o0 + 0xc ], %g1
 2fc:	80 a0 60 b8 	cmp  %g1, 0xb8
 300:	32 80 00 31 	bne,a   3c4 <exspark_main+0xf4>
 304:	b0 10 20 00 	clr  %i0
 308:	c2 02 20 10 	ld  [ %o0 + 0x10 ], %g1
 30c:	80 a0 60 f0 	cmp  %g1, 0xf0
 310:	32 80 00 2d 	bne,a   3c4 <exspark_main+0xf4>
 314:	b0 10 20 00 	clr  %i0
 318:	c2 02 20 14 	ld  [ %o0 + 0x14 ], %g1
 31c:	80 a0 61 cc 	cmp  %g1, 0x1cc
 320:	32 80 00 29 	bne,a   3c4 <exspark_main+0xf4>
 324:	b0 10 20 00 	clr  %i0
 328:	b2 06 7f ff 	add  %i1, -1, %i1
 32c:	80 a6 60 06 	cmp  %i1, 6
 330:	18 80 00 13 	bgu  37c <exspark_main+0xac>
 334:	b3 2e 60 02 	sll  %i1, 2, %i1
 338:	03 00 00 00 	sethi  %hi(0), %g1
			338: R_SPARC_HI22	.text
 33c:	82 10 60 00 	mov  %g1, %g1	! 0 <hide-0x1c>
			33c: R_SPARC_LO10	.text
 340:	c2 00 40 19 	ld  [ %g1 + %i1 ], %g1
 344:	81 c0 40 00 	jmp  %g1
 348:	01 00 00 00 	nop 
 34c:	03 00 00 01 	sethi  %hi(0x400), %g1
			34c: R_SPARC_HI22	.bss+0x8
 350:	c0 20 61 08 	clr  [ %g1 + 0x108 ]	! 508 <visible>
			350: R_SPARC_LO10	.bss+0x8
 354:	03 00 00 01 	sethi  %hi(0x400), %g1
			354: R_SPARC_HI22	.bss+0x4
 358:	c0 20 61 04 	clr  [ %g1 + 0x104 ]	! 504 <held>
			358: R_SPARC_LO10	.bss+0x4
 35c:	03 00 00 01 	sethi  %hi(0x400), %g1
			35c: R_SPARC_HI22	.bss
 360:	10 80 00 07 	b  37c <exspark_main+0xac>
 364:	c0 20 61 00 	clr  [ %g1 + 0x100 ]	! 500 <desired>
			364: R_SPARC_LO10	.bss
 368:	03 00 00 01 	sethi  %hi(0x400), %g1
			368: R_SPARC_HI22	.bss
 36c:	ba 10 20 01 	mov  1, %i5
 370:	fa 20 61 00 	st  %i5, [ %g1 + 0x100 ]
			370: R_SPARC_LO10	.bss
 374:	7f ff ff 9d 	call  1e8 <show>
 378:	01 00 00 00 	nop 
 37c:	81 c7 e0 08 	ret 
 380:	91 e8 20 00 	restore  %g0, 0, %o0
 384:	3b 00 00 01 	sethi  %hi(0x400), %i5
			384: R_SPARC_HI22	.bss+0x4
 388:	c2 07 61 04 	ld  [ %i5 + 0x104 ], %g1	! 504 <held>
			388: R_SPARC_LO10	.bss+0x4
 38c:	80 a0 60 00 	cmp  %g1, 0
 390:	12 80 00 0c 	bne  3c0 <exspark_main+0xf0>
 394:	82 10 20 01 	mov  1, %g1
 398:	39 00 00 01 	sethi  %hi(0x400), %i4
			398: R_SPARC_HI22	.bss
 39c:	c2 07 21 00 	ld  [ %i4 + 0x100 ], %g1	! 500 <desired>
			39c: R_SPARC_LO10	.bss
 3a0:	80 a0 00 01 	cmp  %g0, %g1
 3a4:	b6 60 3f ff 	subx  %g0, -1, %i3
 3a8:	80 a0 60 00 	cmp  %g1, 0
 3ac:	12 80 00 08 	bne  3cc <exspark_main+0xfc>
 3b0:	f6 27 21 00 	st  %i3, [ %i4 + 0x100 ]
			3b0: R_SPARC_LO10	.bss
 3b4:	7f ff ff 8d 	call  1e8 <show>
 3b8:	01 00 00 00 	nop 
 3bc:	82 10 20 01 	mov  1, %g1	! 1 <hide-0x1b>
 3c0:	c2 27 61 04 	st  %g1, [ %i5 + 0x104 ]
			3c0: R_SPARC_LO10	.bss+0x4
 3c4:	81 c7 e0 08 	ret 
 3c8:	81 e8 00 00 	restore 
 3cc:	7f ff ff 14 	call  1c <hide>
 3d0:	01 00 00 00 	nop 
 3d4:	10 bf ff fb 	b  3c0 <exspark_main+0xf0>
 3d8:	82 10 20 01 	mov  1, %g1	! 1 <hide-0x1b>
 3dc:	03 00 00 01 	sethi  %hi(0x400), %g1
			3dc: R_SPARC_HI22	.bss+0x4
 3e0:	fa 00 61 04 	ld  [ %g1 + 0x104 ], %i5	! 504 <held>
			3e0: R_SPARC_LO10	.bss+0x4
 3e4:	80 a7 60 00 	cmp  %i5, 0
 3e8:	22 bf ff f7 	be,a   3c4 <exspark_main+0xf4>
 3ec:	b0 10 20 00 	clr  %i0
 3f0:	c0 20 61 04 	clr  [ %g1 + 0x104 ]
			3f0: R_SPARC_LO10	.bss+0x4
 3f4:	81 c7 e0 08 	ret 
 3f8:	81 e8 00 00 	restore 
 3fc:	7f ff ff 08 	call  1c <hide>
 400:	01 00 00 00 	nop 
 404:	10 bf ff d7 	b  360 <exspark_main+0x90>
 408:	03 00 00 01 	sethi  %hi(0x400), %g1
			408: R_SPARC_HI22	.bss
 40c:	7f ff ff 04 	call  1c <hide>
 410:	b0 10 20 00 	clr  %i0
 414:	30 bf ff f8 	b,a   3f4 <exspark_main+0x124>
 418:	03 00 00 01 	sethi  %hi(0x400), %g1
			418: R_SPARC_HI22	.bss
 41c:	c2 00 61 00 	ld  [ %g1 + 0x100 ], %g1	! 500 <desired>
			41c: R_SPARC_LO10	.bss
 420:	80 a0 60 00 	cmp  %g1, 0
 424:	22 bf ff e8 	be,a   3c4 <exspark_main+0xf4>
 428:	b0 10 20 00 	clr  %i0
 42c:	30 bf ff d2 	b,a   374 <exspark_main+0xa4>
