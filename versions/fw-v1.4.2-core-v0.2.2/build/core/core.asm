
D:\Tudi\Proiecte\c2proj\c2-exspark-loader\core-v0.2.2\build\final\core.elf:     file format elf32-sparc


Disassembly of section .text:

00000000 <number-0x34>:
       0:	00 00 05 0c 	unimp  0x50c
			0: R_SPARC_32	.text+0x50c
       4:	00 00 05 4c 	unimp  0x54c
			4: R_SPARC_32	.text+0x54c
       8:	00 00 05 64 	unimp  0x564
			8: R_SPARC_32	.text+0x564
       c:	00 00 04 98 	unimp  0x498
			c: R_SPARC_32	.text+0x498
      10:	00 00 07 c4 	unimp  0x7c4
			10: R_SPARC_32	.text+0x7c4
      14:	00 00 07 b8 	unimp  0x7b8
			14: R_SPARC_32	.text+0x7b8
      18:	00 00 04 98 	unimp  0x498
			18: R_SPARC_32	.text+0x498
      1c:	00 00 04 98 	unimp  0x498
			1c: R_SPARC_32	.text+0x498
      20:	00 00 05 e8 	unimp  0x5e8
			20: R_SPARC_32	.text+0x5e8
      24:	00 00 06 f8 	unimp  0x6f8
			24: R_SPARC_32	.text+0x6f8
      28:	00 00 07 58 	unimp  0x758
			28: R_SPARC_32	.text+0x758
      2c:	00 00 07 58 	unimp  0x758
			2c: R_SPARC_32	.text+0x758
      30:	00 00 07 a0 	unimp  0x7a0
			30: R_SPARC_32	.text+0x7a0

00000034 <number>:
      34:	82 10 20 00 	clr  %g1
      38:	80 a2 60 09 	cmp  %o1, 9
      3c:	38 80 00 0b 	bgu,a   68 <number+0x34>
      40:	92 02 7f f6 	add  %o1, -10, %o1
      44:	80 a0 60 00 	cmp  %g1, 0
      48:	02 80 00 05 	be  5c <number+0x28>
      4c:	92 02 60 30 	add  %o1, 0x30, %o1
      50:	82 00 60 30 	add  %g1, 0x30, %g1
      54:	90 02 20 01 	inc  %o0
      58:	c2 2a 3f ff 	stb  %g1, [ %o0 + -1 ]
      5c:	c0 2a 20 01 	clrb  [ %o0 + 1 ]
      60:	81 c3 e0 08 	retl 
      64:	d2 2a 00 00 	stb  %o1, [ %o0 ]
      68:	10 bf ff f4 	b  38 <number+0x4>
      6c:	82 00 60 01 	inc  %g1

00000070 <pixel>:
      70:	82 5a 60 cd 	smul  %o1, 0xcd, %g1
      74:	83 30 60 0a 	srl  %g1, 0xa, %g1
      78:	9b 28 60 02 	sll  %g1, 2, %o5
      7c:	9a 03 40 01 	add  %o5, %g1, %o5
      80:	92 22 40 0d 	sub  %o1, %o5, %o1
      84:	9a 02 40 09 	add  %o1, %o1, %o5
      88:	9a 03 40 09 	add  %o5, %o1, %o5
      8c:	82 00 40 01 	add  %g1, %g1, %g1
      90:	98 10 20 0c 	mov  0xc, %o4
      94:	d6 12 00 01 	lduh  [ %o0 + %g1 ], %o3
      98:	98 23 00 0d 	sub  %o4, %o5, %o4
      9c:	9a 10 20 07 	mov  7, %o5
      a0:	95 2a 80 0c 	sll  %o2, %o4, %o2
      a4:	9b 2b 40 0c 	sll  %o5, %o4, %o5
      a8:	9a 2a c0 0d 	andn  %o3, %o5, %o5
      ac:	9a 13 40 0a 	or  %o5, %o2, %o5
      b0:	81 c3 e0 08 	retl 
      b4:	da 32 00 01 	sth  %o5, [ %o0 + %g1 ]

000000b8 <text>:
      b8:	9d e3 bf a0 	save  %sp, -96, %sp
      bc:	80 a6 40 1b 	cmp  %i1, %i3
      c0:	0a 80 00 12 	bcs  108 <text+0x50>
      c4:	82 06 e0 07 	add  %i3, 7, %g1
      c8:	80 a0 40 19 	cmp  %g1, %i1
      cc:	08 80 00 0f 	bleu  108 <text+0x50>
      d0:	b2 26 40 1b 	sub  %i1, %i3, %i1
      d4:	a4 10 20 01 	mov  1, %l2
      d8:	27 00 00 06 	sethi  %hi(0x1800), %l3
			d8: R_SPARC_HI22	.rodata+0x1dd
      dc:	a5 2c 80 19 	sll  %l2, %i1, %l2
      e0:	a6 14 e3 9d 	or  %l3, 0x39d, %l3
			e0: R_SPARC_LO10	.rodata+0x1dd
      e4:	33 00 00 07 	sethi  %hi(0x1c00), %i1
			e4: R_SPARC_HI22	.rodata+0x2c8
      e8:	b2 16 60 88 	or  %i1, 0x88, %i1	! 1c88 <font_keys>
			e8: R_SPARC_LO10	.rodata+0x2c8
      ec:	80 a6 a0 e0 	cmp  %i2, 0xe0
      f0:	18 80 00 06 	bgu  108 <text+0x50>
      f4:	c2 0f 00 00 	ldub  [ %i4 ], %g1
      f8:	b7 28 60 18 	sll  %g1, 0x18, %i3
      fc:	80 a6 e0 00 	cmp  %i3, 0
     100:	12 80 00 04 	bne  110 <text+0x58>
     104:	b6 00 7f 9f 	add  %g1, -97, %i3
     108:	81 c7 e0 08 	ret 
     10c:	81 e8 00 00 	restore 
     110:	b6 0e e0 ff 	and  %i3, 0xff, %i3
     114:	80 a6 e0 19 	cmp  %i3, 0x19
     118:	28 80 00 02 	bleu,a   120 <text+0x68>
     11c:	82 00 7f e0 	add  %g1, -32, %g1
     120:	83 28 60 18 	sll  %g1, 0x18, %g1
     124:	b6 10 20 00 	clr  %i3
     128:	83 38 60 18 	sra  %g1, 0x18, %g1
     12c:	de 4e 40 1b 	ldsb  [ %i1 + %i3 ], %o7
     130:	80 a3 e0 00 	cmp  %o7, 0
     134:	02 80 00 22 	be  1bc <text+0x104>
     138:	80 a3 c0 01 	cmp  %o7, %g1
     13c:	32 bf ff fc 	bne,a   12c <text+0x74>
     140:	b6 06 e0 01 	inc  %i3
     144:	83 2e e0 02 	sll  %i3, 2, %g1
     148:	a2 06 80 1a 	add  %i2, %i2, %l1
     14c:	b6 00 40 1b 	add  %g1, %i3, %i3
     150:	a0 10 20 00 	clr  %l0
     154:	b6 06 c0 13 	add  %i3, %l3, %i3
     158:	c2 0e c0 10 	ldub  [ %i3 + %l0 ], %g1
     15c:	80 88 40 12 	btst  %g1, %l2
     160:	22 80 00 0b 	be,a   18c <text+0xd4>
     164:	a0 04 20 01 	inc  %l0
     168:	94 10 00 1d 	mov  %i5, %o2
     16c:	92 10 00 11 	mov  %l1, %o1
     170:	7f ff ff c0 	call  70 <pixel>
     174:	90 10 00 18 	mov  %i0, %o0
     178:	94 10 00 1d 	mov  %i5, %o2
     17c:	92 04 60 01 	add  %l1, 1, %o1
     180:	7f ff ff bc 	call  70 <pixel>
     184:	90 10 00 18 	mov  %i0, %o0
     188:	a0 04 20 01 	inc  %l0
     18c:	80 a4 20 05 	cmp  %l0, 5
     190:	12 bf ff f2 	bne  158 <text+0xa0>
     194:	a2 04 60 02 	add  %l1, 2, %l1
     198:	b8 07 20 01 	inc  %i4
     19c:	10 bf ff d4 	b  ec <text+0x34>
     1a0:	b4 06 a0 06 	add  %i2, 6, %i2
     1a4:	c2 4e 40 1b 	ldsb  [ %i1 + %i3 ], %g1
     1a8:	80 a0 60 3f 	cmp  %g1, 0x3f
     1ac:	32 bf ff fe 	bne,a   1a4 <text+0xec>
     1b0:	b6 06 e0 01 	inc  %i3
     1b4:	10 bf ff e5 	b  148 <text+0x90>
     1b8:	83 2e e0 02 	sll  %i3, 2, %g1
     1bc:	10 bf ff fa 	b  1a4 <text+0xec>
     1c0:	b6 10 20 00 	clr  %i3

000001c4 <message>:
     1c4:	9d e3 be d0 	save  %sp, -304, %sp
     1c8:	03 00 00 06 	sethi  %hi(0x1800), %g1
			1c8: R_SPARC_HI22	.rodata
     1cc:	82 10 61 c0 	or  %g1, 0x1c0, %g1	! 19c0 <catalog_tick+0x6ac>
			1cc: R_SPARC_LO10	.rodata
     1d0:	c2 27 bf 44 	st  %g1, [ %fp + -188 ]
     1d4:	03 00 00 06 	sethi  %hi(0x1800), %g1
			1d4: R_SPARC_HI22	.rodata+0xc8
     1d8:	82 10 62 88 	or  %g1, 0x288, %g1	! 1a88 <catalog_tick+0x774>
			1d8: R_SPARC_LO10	.rodata+0xc8
     1dc:	c2 27 bf 40 	st  %g1, [ %fp + -192 ]
     1e0:	03 00 00 06 	sethi  %hi(0x1800), %g1
			1e0: R_SPARC_HI22	.rodata+0x10
     1e4:	82 10 61 d0 	or  %g1, 0x1d0, %g1	! 19d0 <catalog_tick+0x6bc>
			1e4: R_SPARC_LO10	.rodata+0x10
     1e8:	c2 27 bf 3c 	st  %g1, [ %fp + -196 ]
     1ec:	03 00 00 06 	sethi  %hi(0x1800), %g1
			1ec: R_SPARC_HI22	.rodata+0x20
     1f0:	82 10 61 e0 	or  %g1, 0x1e0, %g1	! 19e0 <catalog_tick+0x6cc>
			1f0: R_SPARC_LO10	.rodata+0x20
     1f4:	35 00 00 07 	sethi  %hi(0x1c00), %i2
			1f4: R_SPARC_HI22	.bss+0x1c
     1f8:	21 00 00 0c 	sethi  %hi(0x3000), %l0
     1fc:	25 00 00 09 	sethi  %hi(0x2400), %l2
     200:	c2 27 bf 38 	st  %g1, [ %fp + -200 ]
     204:	27 00 00 05 	sethi  %hi(0x1400), %l3
     208:	03 00 00 06 	sethi  %hi(0x1800), %g1
			208: R_SPARC_HI22	.rodata+0x38
     20c:	b4 16 a0 d4 	or  %i2, 0xd4, %i2
			20c: R_SPARC_LO10	.bss+0x1c
     210:	82 10 61 f8 	or  %g1, 0x1f8, %g1
			210: R_SPARC_LO10	.rodata+0x38
     214:	a0 14 23 c8 	or  %l0, 0x3c8, %l0
     218:	ba 10 20 48 	mov  0x48, %i5
     21c:	a2 10 20 00 	clr  %l1
     220:	a4 14 a0 92 	or  %l2, 0x92, %l2
     224:	c2 27 bf 34 	st  %g1, [ %fp + -204 ]
     228:	29 00 00 07 	sethi  %hi(0x1c00), %l4
			228: R_SPARC_HI22	.bss+0x18
     22c:	a6 14 e1 00 	or  %l3, 0x100, %l3
     230:	82 10 20 00 	clr  %g1
     234:	b8 07 bf 48 	add  %fp, -184, %i4
     238:	b6 00 40 01 	add  %g1, %g1, %i3
     23c:	82 00 60 01 	inc  %g1
     240:	80 a0 60 5c 	cmp  %g1, 0x5c
     244:	12 bf ff fd 	bne  238 <message+0x74>
     248:	e4 36 c0 1c 	sth  %l2, [ %i3 + %i4 ]
     24c:	9a 10 20 01 	mov  1, %o5
     250:	d8 07 bf 44 	ld  [ %fp + -188 ], %o4
     254:	96 10 20 50 	mov  0x50, %o3
     258:	94 10 20 12 	mov  0x12, %o2
     25c:	92 10 00 1d 	mov  %i5, %o1
     260:	7f ff ff 96 	call  b8 <text>
     264:	90 10 00 1c 	mov  %i4, %o0
     268:	9a 10 20 01 	mov  1, %o5
     26c:	d8 07 bf 40 	ld  [ %fp + -192 ], %o4
     270:	96 10 20 5b 	mov  0x5b, %o3
     274:	94 10 20 12 	mov  0x12, %o2
     278:	92 10 00 1d 	mov  %i5, %o1
     27c:	7f ff ff 8f 	call  b8 <text>
     280:	90 10 00 1c 	mov  %i4, %o0
     284:	9a 10 20 01 	mov  1, %o5
     288:	d8 07 bf 3c 	ld  [ %fp + -196 ], %o4
     28c:	96 10 20 66 	mov  0x66, %o3
     290:	94 10 20 12 	mov  0x12, %o2
     294:	92 10 00 1d 	mov  %i5, %o1
     298:	7f ff ff 88 	call  b8 <text>
     29c:	90 10 00 1c 	mov  %i4, %o0
     2a0:	9a 10 20 01 	mov  1, %o5
     2a4:	d8 07 bf 38 	ld  [ %fp + -200 ], %o4
     2a8:	96 10 20 71 	mov  0x71, %o3
     2ac:	94 10 20 12 	mov  0x12, %o2
     2b0:	92 10 00 1d 	mov  %i5, %o1
     2b4:	7f ff ff 81 	call  b8 <text>
     2b8:	90 10 00 1c 	mov  %i4, %o0
     2bc:	92 10 00 1d 	mov  %i5, %o1
     2c0:	90 10 00 1c 	mov  %i4, %o0
     2c4:	9a 10 20 01 	mov  1, %o5
     2c8:	d8 07 bf 34 	ld  [ %fp + -204 ], %o4
     2cc:	96 10 20 7c 	mov  0x7c, %o3
     2d0:	7f ff ff 7a 	call  b8 <text>
     2d4:	94 10 20 12 	mov  0x12, %o2
     2d8:	c2 06 20 08 	ld  [ %i0 + 8 ], %g1
     2dc:	ea 05 20 d0 	ld  [ %l4 + 0xd0 ], %l5
			2dc: R_SPARC_LO10	.bss+0x18
     2e0:	82 00 40 10 	add  %g1, %l0, %g1
     2e4:	90 10 00 1c 	mov  %i4, %o0
     2e8:	92 00 60 a8 	add  %g1, 0xa8, %o1
     2ec:	9e 10 00 1a 	mov  %i2, %o7
     2f0:	ac 10 20 07 	mov  7, %l6
     2f4:	2f 3f ff e0 	sethi  %hi(0xffff8000), %l7
     2f8:	f8 10 40 00 	lduh  [ %g1 ], %i4
     2fc:	80 a5 60 00 	cmp  %l5, 0
     300:	02 80 00 14 	be  350 <message+0x18c>
     304:	b6 10 00 1c 	mov  %i4, %i3
     308:	f6 12 20 08 	lduh  [ %o0 + 8 ], %i3
     30c:	d6 13 c0 00 	lduh  [ %o7 ], %o3
     310:	b6 1e c0 1c 	xor  %i3, %i4, %i3
     314:	19 00 00 20 	sethi  %hi(0x8000), %o4
     318:	b7 2e e0 10 	sll  %i3, 0x10, %i3
     31c:	9a 10 20 00 	clr  %o5
     320:	b7 36 e0 10 	srl  %i3, 0x10, %i3
     324:	95 2d 80 0d 	sll  %l6, %o5, %o2
     328:	80 8e c0 0a 	btst  %i3, %o2
     32c:	32 80 00 02 	bne,a   334 <message+0x170>
     330:	98 13 00 0a 	or  %o4, %o2, %o4
     334:	9a 03 60 03 	add  %o5, 3, %o5
     338:	80 a3 60 0f 	cmp  %o5, 0xf
     33c:	32 bf ff fb 	bne,a   328 <message+0x164>
     340:	95 2d 80 0d 	sll  %l6, %o5, %o2
     344:	b6 1a c0 1c 	xor  %o3, %i4, %i3
     348:	b6 0e c0 0c 	and  %i3, %o4, %i3
     34c:	b6 1e c0 0b 	xor  %i3, %o3, %i3
     350:	80 a6 60 00 	cmp  %i1, 0
     354:	12 80 00 05 	bne  368 <message+0x1a4>
     358:	f6 33 c0 00 	sth  %i3, [ %o7 ]
     35c:	b6 0f 00 17 	and  %i4, %l7, %i3
     360:	da 12 20 08 	lduh  [ %o0 + 8 ], %o5
     364:	b6 16 c0 0d 	or  %i3, %o5, %i3
     368:	9b 2e e0 10 	sll  %i3, 0x10, %o5
     36c:	b9 2f 20 10 	sll  %i4, 0x10, %i4
     370:	80 a7 00 0d 	cmp  %i4, %o5
     374:	32 80 00 02 	bne,a   37c <message+0x1b8>
     378:	f6 30 40 00 	sth  %i3, [ %g1 ]
     37c:	82 00 60 02 	add  %g1, 2, %g1
     380:	9e 03 e0 02 	add  %o7, 2, %o7
     384:	80 a0 40 09 	cmp  %g1, %o1
     388:	12 bf ff dc 	bne  2f8 <message+0x134>
     38c:	90 02 20 02 	add  %o0, 2, %o0
     390:	a2 04 60 54 	add  %l1, 0x54, %l1
     394:	ba 07 60 01 	inc  %i5
     398:	b4 06 a0 a8 	add  %i2, 0xa8, %i2
     39c:	80 a4 40 13 	cmp  %l1, %l3
     3a0:	12 bf ff a4 	bne  230 <message+0x6c>
     3a4:	a0 04 20 b8 	add  %l0, 0xb8, %l0
     3a8:	b2 1e 60 01 	xor  %i1, 1, %i1
     3ac:	f2 25 20 d0 	st  %i1, [ %l4 + 0xd0 ]
			3ac: R_SPARC_LO10	.bss+0x18
     3b0:	81 c7 e0 08 	ret 
     3b4:	81 e8 00 00 	restore 

000003b8 <close>:
     3b8:	9d e3 bf a0 	save  %sp, -96, %sp
     3bc:	37 00 00 07 	sethi  %hi(0x1c00), %i3
			3bc: R_SPARC_HI22	.bss+0x18
     3c0:	c2 06 e0 d0 	ld  [ %i3 + 0xd0 ], %g1	! 1cd0 <visible>
			3c0: R_SPARC_LO10	.bss+0x18
     3c4:	80 a0 60 01 	cmp  %g1, 1
     3c8:	12 80 00 08 	bne  3e8 <close+0x30>
     3cc:	80 a0 60 02 	cmp  %g1, 2
     3d0:	92 10 20 01 	mov  1, %o1
     3d4:	7f ff ff 7c 	call  1c4 <message>
     3d8:	90 10 00 18 	mov  %i0, %o0
     3dc:	c0 26 e0 d0 	clr  [ %i3 + 0xd0 ]
			3dc: R_SPARC_LO10	.bss+0x18
     3e0:	81 c7 e0 08 	ret 
     3e4:	81 e8 00 00 	restore 
     3e8:	32 bf ff fe 	bne,a   3e0 <close+0x28>
     3ec:	c0 26 e0 d0 	clr  [ %i3 + 0xd0 ]
			3ec: R_SPARC_LO10	.bss+0x18
     3f0:	c2 06 20 08 	ld  [ %i0 + 8 ], %g1
     3f4:	3b 00 00 2b 	sethi  %hi(0xac00), %i5
     3f8:	c0 26 e0 d0 	clr  [ %i3 + 0xd0 ]
			3f8: R_SPARC_LO10	.bss+0x18
     3fc:	ba 17 60 80 	or  %i5, 0x80, %i5
     400:	33 3f ff e0 	sethi  %hi(0xffff8000), %i1
     404:	ba 00 40 1d 	add  %g1, %i5, %i5
     408:	f8 10 40 00 	lduh  [ %g1 ], %i4
     40c:	f4 10 40 00 	lduh  [ %g1 ], %i2
     410:	b8 0f 00 19 	and  %i4, %i1, %i4
     414:	b5 2e a0 10 	sll  %i2, 0x10, %i2
     418:	b1 2f 20 10 	sll  %i4, 0x10, %i0
     41c:	80 a6 80 18 	cmp  %i2, %i0
     420:	32 80 00 02 	bne,a   428 <close+0x70>
     424:	f8 30 40 00 	sth  %i4, [ %g1 ]
     428:	82 00 60 02 	add  %g1, 2, %g1
     42c:	80 a0 40 1d 	cmp  %g1, %i5
     430:	12 bf ff f6 	bne  408 <close+0x50>
     434:	01 00 00 00 	nop 
     438:	03 00 00 07 	sethi  %hi(0x1c00), %g1
			438: R_SPARC_HI22	.bss
     43c:	c2 00 60 b8 	ld  [ %g1 + 0xb8 ], %g1	! 1cb8 <services>
			43c: R_SPARC_LO10	.bss
     440:	80 a0 60 00 	cmp  %g1, 0
     444:	22 bf ff e7 	be,a   3e0 <close+0x28>
     448:	c0 26 e0 d0 	clr  [ %i3 + 0xd0 ]
			448: R_SPARC_LO10	.bss+0x18
     44c:	c2 00 60 1c 	ld  [ %g1 + 0x1c ], %g1
     450:	9f c0 40 00 	call  %g1
     454:	01 00 00 00 	nop 
     458:	c0 26 e0 d0 	clr  [ %i3 + 0xd0 ]
			458: R_SPARC_LO10	.bss+0x18
     45c:	81 c7 e0 08 	ret 
     460:	81 e8 00 00 	restore 

00000464 <exspark_main>:
     464:	9d e3 be d0 	save  %sp, -304, %sp
     468:	b6 10 00 18 	mov  %i0, %i3
     46c:	80 a6 60 08 	cmp  %i1, 8
     470:	12 80 00 0c 	bne  4a0 <exspark_main+0x3c>
     474:	f0 06 00 00 	ld  [ %i0 ], %i0
     478:	80 a6 20 01 	cmp  %i0, 1
     47c:	12 80 00 07 	bne  498 <exspark_main+0x34>
     480:	01 00 00 00 	nop 
     484:	c2 06 e0 04 	ld  [ %i3 + 4 ], %g1
     488:	80 a0 60 20 	cmp  %g1, 0x20
     48c:	12 80 00 03 	bne  498 <exspark_main+0x34>
     490:	03 00 00 07 	sethi  %hi(0x1c00), %g1
			490: R_SPARC_HI22	.bss
     494:	f6 20 60 b8 	st  %i3, [ %g1 + 0xb8 ]	! 1cb8 <services>
			494: R_SPARC_LO10	.bss
     498:	81 c7 e0 08 	ret 
     49c:	91 e8 20 00 	restore  %g0, 0, %o0
     4a0:	80 a6 20 01 	cmp  %i0, 1
     4a4:	12 bf ff fd 	bne  498 <exspark_main+0x34>
     4a8:	01 00 00 00 	nop 
     4ac:	c2 06 e0 04 	ld  [ %i3 + 4 ], %g1
     4b0:	80 a0 60 18 	cmp  %g1, 0x18
     4b4:	12 bf ff f9 	bne  498 <exspark_main+0x34>
     4b8:	01 00 00 00 	nop 
     4bc:	c2 06 e0 0c 	ld  [ %i3 + 0xc ], %g1
     4c0:	80 a0 60 b8 	cmp  %g1, 0xb8
     4c4:	12 bf ff f5 	bne  498 <exspark_main+0x34>
     4c8:	01 00 00 00 	nop 
     4cc:	c2 06 e0 10 	ld  [ %i3 + 0x10 ], %g1
     4d0:	80 a0 60 f0 	cmp  %g1, 0xf0
     4d4:	12 bf ff f1 	bne  498 <exspark_main+0x34>
     4d8:	01 00 00 00 	nop 
     4dc:	c2 06 e0 14 	ld  [ %i3 + 0x14 ], %g1
     4e0:	80 a0 61 cc 	cmp  %g1, 0x1cc
     4e4:	12 bf ff ed 	bne  498 <exspark_main+0x34>
     4e8:	82 06 7f ff 	add  %i1, -1, %g1
     4ec:	80 a0 60 0c 	cmp  %g1, 0xc
     4f0:	18 bf ff ea 	bgu  498 <exspark_main+0x34>
     4f4:	83 28 60 02 	sll  %g1, 2, %g1
     4f8:	3b 00 00 00 	sethi  %hi(0), %i5
			4f8: R_SPARC_HI22	.text
     4fc:	ba 17 60 00 	mov  %i5, %i5	! 0 <number-0x34>
			4fc: R_SPARC_LO10	.text
     500:	c2 07 40 01 	ld  [ %i5 + %g1 ], %g1
     504:	81 c0 40 00 	jmp  %g1
     508:	01 00 00 00 	nop 
     50c:	03 00 00 07 	sethi  %hi(0x1c00), %g1
			50c: R_SPARC_HI22	.bss+0x18
     510:	c0 20 60 d0 	clr  [ %g1 + 0xd0 ]	! 1cd0 <visible>
			510: R_SPARC_LO10	.bss+0x18
     514:	03 00 00 07 	sethi  %hi(0x1c00), %g1
			514: R_SPARC_HI22	.bss+0x14
     518:	c0 20 60 cc 	clr  [ %g1 + 0xcc ]	! 1ccc <category>
			518: R_SPARC_LO10	.bss+0x14
     51c:	03 00 00 07 	sethi  %hi(0x1c00), %g1
			51c: R_SPARC_HI22	.bss+0xc
     520:	ba 10 60 c4 	or  %g1, 0xc4, %i5	! 1cc4 <selection>
			520: R_SPARC_LO10	.bss+0xc
     524:	c0 20 60 c4 	clr  [ %g1 + 0xc4 ]
			524: R_SPARC_LO10	.bss+0xc
     528:	03 00 00 07 	sethi  %hi(0x1c00), %g1
			528: R_SPARC_HI22	.bss+0x8
     52c:	c0 20 60 c0 	clr  [ %g1 + 0xc0 ]	! 1cc0 <started>
			52c: R_SPARC_LO10	.bss+0x8
     530:	03 00 00 07 	sethi  %hi(0x1c00), %g1
			530: R_SPARC_HI22	.bss
     534:	c0 27 60 04 	clr  [ %i5 + 4 ]
     538:	c0 20 60 b8 	clr  [ %g1 + 0xb8 ]
			538: R_SPARC_LO10	.bss
     53c:	ba 10 20 f0 	mov  0xf0, %i5
     540:	03 00 00 07 	sethi  %hi(0x1c00), %g1
			540: R_SPARC_HI22	.bss+0x4
     544:	10 bf ff d5 	b  498 <exspark_main+0x34>
     548:	fa 20 60 bc 	st  %i5, [ %g1 + 0xbc ]	! 1cbc <dirty_row>
			548: R_SPARC_LO10	.bss+0x4
     54c:	7f ff ff 9b 	call  3b8 <close>
     550:	90 10 00 1b 	mov  %i3, %o0
     554:	92 10 20 00 	clr  %o1
     558:	7f ff ff 1b 	call  1c4 <message>
     55c:	90 10 00 1b 	mov  %i3, %o0
     560:	30 bf ff ce 	b,a   498 <exspark_main+0x34>
     564:	03 00 00 07 	sethi  %hi(0x1c00), %g1
			564: R_SPARC_HI22	.bss+0x18
     568:	c2 00 60 d0 	ld  [ %g1 + 0xd0 ], %g1	! 1cd0 <visible>
			568: R_SPARC_LO10	.bss+0x18
     56c:	80 a0 60 02 	cmp  %g1, 2
     570:	12 80 00 14 	bne  5c0 <exspark_main+0x15c>
     574:	80 a0 60 00 	cmp  %g1, 0
     578:	03 00 00 07 	sethi  %hi(0x1c00), %g1
			578: R_SPARC_HI22	.bss+0x14
     57c:	c2 00 60 cc 	ld  [ %g1 + 0xcc ], %g1	! 1ccc <category>
			57c: R_SPARC_LO10	.bss+0x14
     580:	80 a0 60 01 	cmp  %g1, 1
     584:	38 80 00 0c 	bgu,a   5b4 <exspark_main+0x150>
     588:	03 00 00 07 	sethi  %hi(0x1c00), %g1
			588: R_SPARC_HI22	.bss+0x4
     58c:	3b 00 00 07 	sethi  %hi(0x1c00), %i5
			58c: R_SPARC_HI22	.bss+0xc
     590:	83 28 60 02 	sll  %g1, 2, %g1
     594:	ba 17 60 c4 	or  %i5, 0xc4, %i5
			594: R_SPARC_LO10	.bss+0xc
     598:	f8 07 40 01 	ld  [ %i5 + %g1 ], %i4
     59c:	80 a7 20 00 	cmp  %i4, 0
     5a0:	22 80 00 05 	be,a   5b4 <exspark_main+0x150>
     5a4:	03 00 00 07 	sethi  %hi(0x1c00), %g1
			5a4: R_SPARC_HI22	.bss+0x4
     5a8:	b8 07 3f ff 	add  %i4, -1, %i4
     5ac:	f8 27 40 01 	st  %i4, [ %i5 + %g1 ]
     5b0:	03 00 00 07 	sethi  %hi(0x1c00), %g1
			5b0: R_SPARC_HI22	.bss+0x4
     5b4:	c0 20 60 bc 	clr  [ %g1 + 0xbc ]	! 1cbc <dirty_row>
			5b4: R_SPARC_LO10	.bss+0x4
     5b8:	81 c7 e0 08 	ret 
     5bc:	81 e8 00 00 	restore 
     5c0:	02 80 00 06 	be  5d8 <exspark_main+0x174>
     5c4:	92 10 20 00 	clr  %o1
     5c8:	7f ff ff 7c 	call  3b8 <close>
     5cc:	90 10 00 1b 	mov  %i3, %o0
     5d0:	81 c7 e0 08 	ret 
     5d4:	81 e8 00 00 	restore 
     5d8:	7f ff fe fb 	call  1c4 <message>
     5dc:	90 10 00 1b 	mov  %i3, %o0
     5e0:	81 c7 e0 08 	ret 
     5e4:	81 e8 00 00 	restore 
     5e8:	3b 00 00 07 	sethi  %hi(0x1c00), %i5
			5e8: R_SPARC_HI22	.bss+0x18
     5ec:	f8 07 60 d0 	ld  [ %i5 + 0xd0 ], %i4	! 1cd0 <visible>
			5ec: R_SPARC_LO10	.bss+0x18
     5f0:	80 a7 20 01 	cmp  %i4, 1
     5f4:	12 80 00 1f 	bne  670 <exspark_main+0x20c>
     5f8:	80 a7 20 02 	cmp  %i4, 2
     5fc:	35 00 00 07 	sethi  %hi(0x1c00), %i2
			5fc: R_SPARC_HI22	.bss
     600:	c2 06 a0 b8 	ld  [ %i2 + 0xb8 ], %g1	! 1cb8 <services>
			600: R_SPARC_LO10	.bss
     604:	80 a0 60 00 	cmp  %g1, 0
     608:	02 bf ff a4 	be  498 <exspark_main+0x34>
     60c:	01 00 00 00 	nop 
     610:	f2 00 60 18 	ld  [ %g1 + 0x18 ], %i1
     614:	80 a6 60 00 	cmp  %i1, 0
     618:	02 bf ff a0 	be  498 <exspark_main+0x34>
     61c:	01 00 00 00 	nop 
     620:	c2 00 60 1c 	ld  [ %g1 + 0x1c ], %g1
     624:	80 a0 60 00 	cmp  %g1, 0
     628:	02 bf ff 9c 	be  498 <exspark_main+0x34>
     62c:	01 00 00 00 	nop 
     630:	7f ff ff 62 	call  3b8 <close>
     634:	90 10 00 1b 	mov  %i3, %o0
     638:	03 00 00 07 	sethi  %hi(0x1c00), %g1
			638: R_SPARC_HI22	.bss+0x14
     63c:	c0 20 60 cc 	clr  [ %g1 + 0xcc ]	! 1ccc <category>
			63c: R_SPARC_LO10	.bss+0x14
     640:	82 10 20 02 	mov  2, %g1
     644:	c2 27 60 d0 	st  %g1, [ %i5 + 0xd0 ]
			644: R_SPARC_LO10	.bss+0x18
     648:	3b 00 00 07 	sethi  %hi(0x1c00), %i5
			648: R_SPARC_HI22	.bss+0x8
     64c:	c2 07 60 c0 	ld  [ %i5 + 0xc0 ], %g1	! 1cc0 <started>
			64c: R_SPARC_LO10	.bss+0x8
     650:	80 a0 60 00 	cmp  %g1, 0
     654:	12 bf ff d8 	bne  5b4 <exspark_main+0x150>
     658:	03 00 00 07 	sethi  %hi(0x1c00), %g1
			658: R_SPARC_HI22	.bss+0x4
     65c:	c2 06 a0 b8 	ld  [ %i2 + 0xb8 ], %g1
			65c: R_SPARC_LO10	.bss
     660:	40 00 03 0b 	call  128c <catalog_init>
			660: R_SPARC_WDISP30	catalog_init
     664:	d0 00 60 18 	ld  [ %g1 + 0x18 ], %o0
     668:	10 bf ff d2 	b  5b0 <exspark_main+0x14c>
     66c:	f8 27 60 c0 	st  %i4, [ %i5 + 0xc0 ]
			66c: R_SPARC_LO10	.bss+0x8
     670:	12 bf ff 8a 	bne  498 <exspark_main+0x34>
     674:	03 00 00 07 	sethi  %hi(0x1c00), %g1
			674: R_SPARC_HI22	.bss+0x14
     678:	f8 00 60 cc 	ld  [ %g1 + 0xcc ], %i4	! 1ccc <category>
			678: R_SPARC_LO10	.bss+0x14
     67c:	80 a7 20 02 	cmp  %i4, 2
     680:	12 80 00 0a 	bne  6a8 <exspark_main+0x244>
     684:	03 00 00 12 	sethi  %hi(0x4800), %g1
			684: R_SPARC_HI22	lists
     688:	7f ff ff 4c 	call  3b8 <close>
     68c:	90 10 00 1b 	mov  %i3, %o0
     690:	c2 07 60 d0 	ld  [ %i5 + 0xd0 ], %g1
			690: R_SPARC_LO10	.bss+0x18
     694:	80 a0 60 00 	cmp  %g1, 0
     698:	12 bf ff c7 	bne  5b4 <exspark_main+0x150>
     69c:	03 00 00 07 	sethi  %hi(0x1c00), %g1
			69c: R_SPARC_HI22	.bss+0x4
     6a0:	81 c7 e0 08 	ret 
     6a4:	81 e8 00 00 	restore 
     6a8:	b6 5f 21 cc 	smul  %i4, 0x1cc, %i3
     6ac:	ba 10 61 c0 	or  %g1, 0x1c0, %i5
			6ac: R_SPARC_LO10	lists
     6b0:	82 07 40 1b 	add  %i5, %i3, %g1
     6b4:	c2 00 61 c0 	ld  [ %g1 + 0x1c0 ], %g1
     6b8:	80 a0 60 00 	cmp  %g1, 0
     6bc:	02 bf ff be 	be  5b4 <exspark_main+0x150>
     6c0:	03 00 00 07 	sethi  %hi(0x1c00), %g1
			6c0: R_SPARC_HI22	.bss+0x4
     6c4:	03 00 00 07 	sethi  %hi(0x1c00), %g1
			6c4: R_SPARC_HI22	.bss+0xc
     6c8:	82 10 60 c4 	or  %g1, 0xc4, %g1	! 1cc4 <selection>
			6c8: R_SPARC_LO10	.bss+0xc
     6cc:	b9 2f 20 02 	sll  %i4, 2, %i4
     6d0:	f8 00 40 1c 	ld  [ %g1 + %i4 ], %i4
     6d4:	83 2f 20 03 	sll  %i4, 3, %g1
     6d8:	82 20 40 1c 	sub  %g1, %i4, %g1
     6dc:	82 00 40 01 	add  %g1, %g1, %g1
     6e0:	82 00 40 1b 	add  %g1, %i3, %g1
     6e4:	82 07 40 01 	add  %i5, %g1, %g1
     6e8:	fa 08 60 0d 	ldub  [ %g1 + 0xd ], %i5
     6ec:	ba 1f 60 01 	xor  %i5, 1, %i5
     6f0:	10 bf ff b0 	b  5b0 <exspark_main+0x14c>
     6f4:	fa 28 60 0d 	stb  %i5, [ %g1 + 0xd ]
     6f8:	03 00 00 07 	sethi  %hi(0x1c00), %g1
			6f8: R_SPARC_HI22	.bss+0x18
     6fc:	c2 00 60 d0 	ld  [ %g1 + 0xd0 ], %g1	! 1cd0 <visible>
			6fc: R_SPARC_LO10	.bss+0x18
     700:	80 a0 60 02 	cmp  %g1, 2
     704:	12 bf ff 65 	bne  498 <exspark_main+0x34>
     708:	03 00 00 07 	sethi  %hi(0x1c00), %g1
			708: R_SPARC_HI22	.bss+0x14
     70c:	c2 00 60 cc 	ld  [ %g1 + 0xcc ], %g1	! 1ccc <category>
			70c: R_SPARC_LO10	.bss+0x14
     710:	80 a0 60 01 	cmp  %g1, 1
     714:	38 bf ff a8 	bgu,a   5b4 <exspark_main+0x150>
     718:	03 00 00 07 	sethi  %hi(0x1c00), %g1
			718: R_SPARC_HI22	.bss+0x4
     71c:	b5 28 60 02 	sll  %g1, 2, %i2
     720:	ba 58 61 cc 	smul  %g1, 0x1cc, %i5
     724:	39 00 00 07 	sethi  %hi(0x1c00), %i4
			724: R_SPARC_HI22	.bss+0xc
     728:	03 00 00 12 	sethi  %hi(0x4800), %g1
			728: R_SPARC_HI22	lists
     72c:	b8 17 20 c4 	or  %i4, 0xc4, %i4
			72c: R_SPARC_LO10	.bss+0xc
     730:	82 10 61 c0 	or  %g1, 0x1c0, %g1
			730: R_SPARC_LO10	lists
     734:	f6 07 00 1a 	ld  [ %i4 + %i2 ], %i3
     738:	82 00 40 1d 	add  %g1, %i5, %g1
     73c:	b6 06 e0 01 	inc  %i3
     740:	c2 00 61 c0 	ld  [ %g1 + 0x1c0 ], %g1
     744:	80 a6 c0 01 	cmp  %i3, %g1
     748:	2a bf ff 9a 	bcs,a   5b0 <exspark_main+0x14c>
     74c:	f6 27 00 1a 	st  %i3, [ %i4 + %i2 ]
     750:	10 bf ff 99 	b  5b4 <exspark_main+0x150>
     754:	03 00 00 07 	sethi  %hi(0x1c00), %g1
			754: R_SPARC_HI22	.bss+0x4
     758:	03 00 00 07 	sethi  %hi(0x1c00), %g1
			758: R_SPARC_HI22	.bss+0x18
     75c:	f8 00 60 d0 	ld  [ %g1 + 0xd0 ], %i4	! 1cd0 <visible>
			75c: R_SPARC_LO10	.bss+0x18
     760:	80 a7 20 02 	cmp  %i4, 2
     764:	12 bf ff 4d 	bne  498 <exspark_main+0x34>
     768:	3b 00 00 07 	sethi  %hi(0x1c00), %i5
			768: R_SPARC_HI22	.bss+0x14
     76c:	80 a6 60 0c 	cmp  %i1, 0xc
     770:	12 80 00 07 	bne  78c <exspark_main+0x328>
     774:	c2 07 60 cc 	ld  [ %i5 + 0xcc ], %g1
			774: R_SPARC_LO10	.bss+0x14
     778:	80 a0 60 00 	cmp  %g1, 0
     77c:	32 80 00 02 	bne,a   784 <exspark_main+0x320>
     780:	b8 00 7f ff 	add  %g1, -1, %i4
     784:	10 bf ff 8b 	b  5b0 <exspark_main+0x14c>
     788:	f8 27 60 cc 	st  %i4, [ %i5 + 0xcc ]
			788: R_SPARC_LO10	.bss+0x14
     78c:	80 a0 60 02 	cmp  %g1, 2
     790:	02 bf ff fd 	be  784 <exspark_main+0x320>
     794:	b8 10 20 00 	clr  %i4
     798:	10 bf ff fb 	b  784 <exspark_main+0x320>
     79c:	b8 00 60 01 	add  %g1, 1, %i4
     7a0:	03 00 00 07 	sethi  %hi(0x1c00), %g1
			7a0: R_SPARC_HI22	.bss+0x18
     7a4:	c2 00 60 d0 	ld  [ %g1 + 0xd0 ], %g1	! 1cd0 <visible>
			7a4: R_SPARC_LO10	.bss+0x18
     7a8:	80 a0 60 00 	cmp  %g1, 0
     7ac:	02 bf ff 3b 	be  498 <exspark_main+0x34>
     7b0:	01 00 00 00 	nop 
     7b4:	30 bf ff 85 	b,a   5c8 <exspark_main+0x164>
     7b8:	7f ff ff 00 	call  3b8 <close>
     7bc:	90 10 00 1b 	mov  %i3, %o0
     7c0:	30 bf ff 36 	b,a   498 <exspark_main+0x34>
     7c4:	03 00 00 07 	sethi  %hi(0x1c00), %g1
			7c4: R_SPARC_HI22	.bss+0x18
     7c8:	c2 00 60 d0 	ld  [ %g1 + 0xd0 ], %g1	! 1cd0 <visible>
			7c8: R_SPARC_LO10	.bss+0x18
     7cc:	80 a0 60 02 	cmp  %g1, 2
     7d0:	12 80 01 61 	bne  d54 <exspark_main+0x8f0>
     7d4:	80 a0 60 01 	cmp  %g1, 1
     7d8:	2b 00 00 07 	sethi  %hi(0x1c00), %l5
			7d8: R_SPARC_HI22	.bss+0x4
     7dc:	fa 05 60 bc 	ld  [ %l5 + 0xbc ], %i5	! 1cbc <dirty_row>
			7dc: R_SPARC_LO10	.bss+0x4
     7e0:	80 a7 60 ef 	cmp  %i5, 0xef
     7e4:	38 80 01 55 	bgu,a   d38 <exspark_main+0x8d4>
     7e8:	3b 00 00 12 	sethi  %hi(0x4800), %i5
			7e8: R_SPARC_HI22	catalog_revision
     7ec:	a2 07 60 10 	add  %i5, 0x10, %l1	! 4810 <s+0x13c>
     7f0:	80 a4 60 f0 	cmp  %l1, 0xf0
     7f4:	38 80 00 02 	bgu,a   7fc <exspark_main+0x398>
     7f8:	a2 10 20 f0 	mov  0xf0, %l1
     7fc:	27 00 00 07 	sethi  %hi(0x1c00), %l3
			7fc: R_SPARC_HI22	.bss+0x14
     800:	2d 00 00 07 	sethi  %hi(0x1c00), %l6
			800: R_SPARC_HI22	.bss+0xc
     804:	31 00 00 12 	sethi  %hi(0x4800), %i0
			804: R_SPARC_HI22	lists
     808:	03 00 00 06 	sethi  %hi(0x1800), %g1
			808: R_SPARC_HI22	.rodata+0x128
     80c:	a4 5f 60 5c 	smul  %i5, 0x5c, %l2
     810:	82 10 62 e8 	or  %g1, 0x2e8, %g1
			810: R_SPARC_LO10	.rodata+0x128
     814:	a6 14 e0 cc 	or  %l3, 0xcc, %l3
			814: R_SPARC_LO10	.bss+0x14
     818:	ac 15 a0 c4 	or  %l6, 0xc4, %l6
			818: R_SPARC_LO10	.bss+0xc
     81c:	b0 16 21 c0 	or  %i0, 0x1c0, %i0
			81c: R_SPARC_LO10	lists
     820:	c2 27 bf 38 	st  %g1, [ %fp + -200 ]
     824:	80 a4 40 1d 	cmp  %l1, %i5
     828:	38 80 00 04 	bgu,a   838 <exspark_main+0x3d4>
     82c:	f8 04 c0 00 	ld  [ %l3 ], %i4
     830:	10 bf ff 1a 	b  498 <exspark_main+0x34>
     834:	e2 25 60 bc 	st  %l1, [ %l5 + 0xbc ]
			834: R_SPARC_LO10	.bss+0x4
     838:	80 a7 20 01 	cmp  %i4, 1
     83c:	18 80 00 99 	bgu  aa0 <exspark_main+0x63c>
     840:	03 00 00 09 	sethi  %hi(0x2400), %g1
     844:	83 2f 20 02 	sll  %i4, 2, %g1
     848:	e8 05 80 01 	ld  [ %l6 + %g1 ], %l4
     84c:	b2 10 00 14 	mov  %l4, %i1
     850:	80 a6 60 06 	cmp  %i1, 6
     854:	38 bf ff ff 	bgu,a   850 <exspark_main+0x3ec>
     858:	b2 06 7f f9 	add  %i1, -7, %i1
     85c:	82 5f 21 cc 	smul  %i4, 0x1cc, %g1
     860:	82 06 00 01 	add  %i0, %g1, %g1
     864:	f4 00 61 c0 	ld  [ %g1 + 0x1c0 ], %i2
     868:	03 00 00 09 	sethi  %hi(0x2400), %g1
     86c:	80 a6 a0 00 	cmp  %i2, 0
     870:	02 80 00 0f 	be  8ac <exspark_main+0x448>
     874:	82 10 60 92 	or  %g1, 0x92, %g1
     878:	b5 2e 60 04 	sll  %i1, 4, %i2
     87c:	03 00 00 09 	sethi  %hi(0x2400), %g1
     880:	9e 06 a0 4e 	add  %i2, 0x4e, %o7
     884:	80 a7 40 0f 	cmp  %i5, %o7
     888:	0a 80 00 09 	bcs  8ac <exspark_main+0x448>
     88c:	82 10 60 92 	or  %g1, 0x92, %g1
     890:	b4 06 a0 5b 	add  %i2, 0x5b, %i2
     894:	03 00 00 09 	sethi  %hi(0x2400), %g1
     898:	80 a7 40 1a 	cmp  %i5, %i2
     89c:	1a 80 00 04 	bcc  8ac <exspark_main+0x448>
     8a0:	82 10 60 92 	or  %g1, 0x92, %g1
     8a4:	03 00 00 1b 	sethi  %hi(0x6c00), %g1
     8a8:	82 10 61 b6 	or  %g1, 0x1b6, %g1	! 6db6 <exs_memory_end+0x205e>
     8ac:	b4 1f 60 30 	xor  %i5, 0x30, %i2
     8b0:	80 a0 00 1a 	cmp  %g0, %i2
     8b4:	b4 1f 60 be 	xor  %i5, 0xbe, %i2
     8b8:	9a 40 20 00 	addx  %g0, 0, %o5
     8bc:	80 a0 00 1a 	cmp  %g0, %i2
     8c0:	35 00 00 1b 	sethi  %hi(0x6c00), %i2
     8c4:	9e 40 20 00 	addx  %g0, 0, %o7
     8c8:	80 8b 40 0f 	btst  %o5, %o7
     8cc:	02 80 00 03 	be  8d8 <exspark_main+0x474>
     8d0:	b4 16 a1 b6 	or  %i2, 0x1b6, %i2
     8d4:	b4 10 00 01 	mov  %g1, %i2
     8d8:	82 10 20 00 	clr  %g1
     8dc:	9e 00 40 01 	add  %g1, %g1, %o7
     8e0:	9a 07 bf 48 	add  %fp, -184, %o5
     8e4:	82 00 60 01 	inc  %g1
     8e8:	80 a0 60 5c 	cmp  %g1, 0x5c
     8ec:	12 bf ff fc 	bne  8dc <exspark_main+0x478>
     8f0:	f4 33 40 0f 	sth  %i2, [ %o5 + %o7 ]
     8f4:	9a 10 20 01 	mov  1, %o5
     8f8:	19 00 00 06 	sethi  %hi(0x1800), %o4
			8f8: R_SPARC_HI22	.rodata+0xc0
     8fc:	96 10 20 0c 	mov  0xc, %o3
     900:	98 13 22 80 	or  %o4, 0x280, %o4
			900: R_SPARC_LO10	.rodata+0xc0
     904:	94 10 20 0a 	mov  0xa, %o2
     908:	92 10 00 1d 	mov  %i5, %o1
     90c:	7f ff fd eb 	call  b8 <text>
     910:	90 07 bf 48 	add  %fp, -184, %o0
     914:	80 a7 20 00 	cmp  %i4, 0
     918:	12 80 00 03 	bne  924 <exspark_main+0x4c0>
     91c:	9a 10 20 06 	mov  6, %o5
     920:	9a 10 20 01 	mov  1, %o5
     924:	19 00 00 06 	sethi  %hi(0x1800), %o4
			924: R_SPARC_HI22	.rodata+0x68
     928:	96 10 20 22 	mov  0x22, %o3
     92c:	98 13 22 28 	or  %o4, 0x228, %o4
			92c: R_SPARC_LO10	.rodata+0x68
     930:	94 10 20 0a 	mov  0xa, %o2
     934:	92 10 00 1d 	mov  %i5, %o1
     938:	7f ff fd e0 	call  b8 <text>
     93c:	90 07 bf 48 	add  %fp, -184, %o0
     940:	80 a7 20 01 	cmp  %i4, 1
     944:	12 80 00 03 	bne  950 <exspark_main+0x4ec>
     948:	9a 10 20 06 	mov  6, %o5
     94c:	9a 10 20 01 	mov  1, %o5
     950:	19 00 00 06 	sethi  %hi(0x1800), %o4
			950: R_SPARC_HI22	.rodata+0xd8
     954:	96 10 20 22 	mov  0x22, %o3
     958:	98 13 22 98 	or  %o4, 0x298, %o4
			958: R_SPARC_LO10	.rodata+0xd8
     95c:	94 10 20 5c 	mov  0x5c, %o2
     960:	92 10 00 1d 	mov  %i5, %o1
     964:	7f ff fd d5 	call  b8 <text>
     968:	90 07 bf 48 	add  %fp, -184, %o0
     96c:	80 a7 20 02 	cmp  %i4, 2
     970:	12 80 00 03 	bne  97c <exspark_main+0x518>
     974:	9a 10 20 06 	mov  6, %o5
     978:	9a 10 20 01 	mov  1, %o5
     97c:	19 00 00 06 	sethi  %hi(0x1800), %o4
			97c: R_SPARC_HI22	.rodata+0xe8
     980:	96 10 20 22 	mov  0x22, %o3
     984:	98 13 22 a8 	or  %o4, 0x2a8, %o4
			984: R_SPARC_LO10	.rodata+0xe8
     988:	94 10 20 ae 	mov  0xae, %o2
     98c:	92 10 00 1d 	mov  %i5, %o1
     990:	7f ff fd ca 	call  b8 <text>
     994:	90 07 bf 48 	add  %fp, -184, %o0
     998:	80 a7 20 02 	cmp  %i4, 2
     99c:	12 80 00 45 	bne  ab0 <exspark_main+0x64c>
     9a0:	80 a7 20 00 	cmp  %i4, 0
     9a4:	9a 10 20 01 	mov  1, %o5
     9a8:	96 10 20 40 	mov  0x40, %o3
     9ac:	19 00 00 06 	sethi  %hi(0x1800), %o4
			9ac: R_SPARC_HI22	.rodata+0xf0
     9b0:	94 10 20 0a 	mov  0xa, %o2
     9b4:	98 13 22 b0 	or  %o4, 0x2b0, %o4
			9b4: R_SPARC_LO10	.rodata+0xf0
     9b8:	92 10 00 1d 	mov  %i5, %o1
     9bc:	7f ff fd bf 	call  b8 <text>
     9c0:	90 07 bf 48 	add  %fp, -184, %o0
     9c4:	19 00 00 06 	sethi  %hi(0x1800), %o4
			9c4: R_SPARC_HI22	.rodata+0x108
     9c8:	9a 10 20 01 	mov  1, %o5
     9cc:	98 13 22 c8 	or  %o4, 0x2c8, %o4
			9cc: R_SPARC_LO10	.rodata+0x108
     9d0:	96 10 20 4e 	mov  0x4e, %o3
     9d4:	94 10 20 0a 	mov  0xa, %o2
     9d8:	92 10 00 1d 	mov  %i5, %o1
     9dc:	7f ff fd b7 	call  b8 <text>
     9e0:	90 07 bf 48 	add  %fp, -184, %o0
     9e4:	9a 10 20 06 	mov  6, %o5
     9e8:	96 10 20 c8 	mov  0xc8, %o3
     9ec:	94 10 20 0a 	mov  0xa, %o2
     9f0:	92 10 00 1d 	mov  %i5, %o1
     9f4:	90 07 bf 48 	add  %fp, -184, %o0
     9f8:	19 00 00 06 	sethi  %hi(0x1800), %o4
			9f8: R_SPARC_HI22	.rodata+0x150
     9fc:	7f ff fd af 	call  b8 <text>
     a00:	98 13 23 10 	or  %o4, 0x310, %o4	! 1b10 <catalog_tick+0x7fc>
			a00: R_SPARC_LO10	.rodata+0x150
     a04:	9a 10 20 06 	mov  6, %o5
     a08:	96 10 20 d5 	mov  0xd5, %o3
     a0c:	94 10 20 0a 	mov  0xa, %o2
     a10:	92 10 00 1d 	mov  %i5, %o1
     a14:	90 07 bf 48 	add  %fp, -184, %o0
     a18:	19 00 00 06 	sethi  %hi(0x1800), %o4
			a18: R_SPARC_HI22	.rodata+0x168
     a1c:	7f ff fd a7 	call  b8 <text>
     a20:	98 13 23 28 	or  %o4, 0x328, %o4	! 1b28 <catalog_tick+0x814>
			a20: R_SPARC_LO10	.rodata+0x168
     a24:	9a 10 20 01 	mov  1, %o5
     a28:	19 00 00 06 	sethi  %hi(0x1800), %o4
			a28: R_SPARC_HI22	.rodata+0x188
     a2c:	96 10 20 e2 	mov  0xe2, %o3
     a30:	98 13 23 48 	or  %o4, 0x348, %o4
			a30: R_SPARC_LO10	.rodata+0x188
     a34:	94 10 20 0a 	mov  0xa, %o2
     a38:	92 10 00 1d 	mov  %i5, %o1
     a3c:	7f ff fd 9f 	call  b8 <text>
     a40:	90 07 bf 48 	add  %fp, -184, %o0
     a44:	82 04 80 12 	add  %l2, %l2, %g1
     a48:	f4 06 e0 08 	ld  [ %i3 + 8 ], %i2
     a4c:	1f 3f ff e0 	sethi  %hi(0xffff8000), %o7
     a50:	b4 06 80 01 	add  %i2, %g1, %i2
     a54:	82 10 20 00 	clr  %g1
     a58:	b2 07 bf 48 	add  %fp, -184, %i1
     a5c:	f2 16 40 01 	lduh  [ %i1 + %g1 ], %i1
     a60:	f8 10 40 1a 	lduh  [ %g1 + %i2 ], %i4
     a64:	b8 0f 00 0f 	and  %i4, %o7, %i4
     a68:	b8 17 00 19 	or  %i4, %i1, %i4
     a6c:	f2 10 40 1a 	lduh  [ %g1 + %i2 ], %i1
     a70:	9b 2f 20 10 	sll  %i4, 0x10, %o5
     a74:	b3 2e 60 10 	sll  %i1, 0x10, %i1
     a78:	80 a6 40 0d 	cmp  %i1, %o5
     a7c:	32 80 00 02 	bne,a   a84 <exspark_main+0x620>
     a80:	f8 30 40 1a 	sth  %i4, [ %g1 + %i2 ]
     a84:	82 00 60 02 	add  %g1, 2, %g1
     a88:	80 a0 60 b8 	cmp  %g1, 0xb8
     a8c:	12 bf ff f4 	bne  a5c <exspark_main+0x5f8>
     a90:	b2 07 bf 48 	add  %fp, -184, %i1
     a94:	ba 07 60 01 	inc  %i5
     a98:	10 bf ff 63 	b  824 <exspark_main+0x3c0>
     a9c:	a4 04 a0 5c 	add  %l2, 0x5c, %l2
     aa0:	a8 10 20 00 	clr  %l4
     aa4:	b2 10 20 00 	clr  %i1
     aa8:	10 bf ff 81 	b  8ac <exspark_main+0x448>
     aac:	82 10 60 92 	or  %g1, 0x92, %g1
     ab0:	02 80 00 3f 	be  bac <exspark_main+0x748>
     ab4:	19 00 00 06 	sethi  %hi(0x1800), %o4
			ab4: R_SPARC_HI22	.rodata+0x60
     ab8:	19 00 00 06 	sethi  %hi(0x1800), %o4
			ab8: R_SPARC_HI22	.rodata+0x50
     abc:	98 13 22 10 	or  %o4, 0x210, %o4	! 1a10 <catalog_tick+0x6fc>
			abc: R_SPARC_LO10	.rodata+0x50
     ac0:	9a 10 20 06 	mov  6, %o5
     ac4:	96 10 20 3a 	mov  0x3a, %o3
     ac8:	94 10 20 0a 	mov  0xa, %o2
     acc:	92 10 00 1d 	mov  %i5, %o1
     ad0:	7f ff fd 7a 	call  b8 <text>
     ad4:	90 07 bf 48 	add  %fp, -184, %o0
     ad8:	b8 5f 21 cc 	smul  %i4, 0x1cc, %i4
     adc:	b4 06 00 1c 	add  %i0, %i4, %i2
     ae0:	c2 06 a1 c0 	ld  [ %i2 + 0x1c0 ], %g1
     ae4:	80 a0 60 00 	cmp  %g1, 0
     ae8:	32 80 00 18 	bne,a   b48 <exspark_main+0x6e4>
     aec:	b2 25 00 19 	sub  %l4, %i1, %i1
     af0:	40 00 02 00 	call  12f0 <catalog_busy>
			af0: R_SPARC_WDISP30	catalog_busy
     af4:	01 00 00 00 	nop 
     af8:	80 a2 20 00 	cmp  %o0, 0
     afc:	12 80 00 2e 	bne  bb4 <exspark_main+0x750>
     b00:	19 00 00 06 	sethi  %hi(0x1800), %o4
			b00: R_SPARC_HI22	.rodata+0x70
     b04:	c2 06 a1 c4 	ld  [ %i2 + 0x1c4 ], %g1
     b08:	80 a0 60 00 	cmp  %g1, 0
     b0c:	12 80 00 2c 	bne  bbc <exspark_main+0x758>
     b10:	19 00 00 06 	sethi  %hi(0x1800), %o4
			b10: R_SPARC_HI22	.rodata+0x80
     b14:	c2 04 c0 00 	ld  [ %l3 ], %g1
     b18:	80 a0 60 00 	cmp  %g1, 0
     b1c:	02 80 00 2a 	be  bc4 <exspark_main+0x760>
     b20:	19 00 00 06 	sethi  %hi(0x1800), %o4
			b20: R_SPARC_HI22	.rodata+0xa8
     b24:	19 00 00 06 	sethi  %hi(0x1800), %o4
			b24: R_SPARC_HI22	.rodata+0x90
     b28:	98 13 22 50 	or  %o4, 0x250, %o4	! 1a50 <catalog_tick+0x73c>
			b28: R_SPARC_LO10	.rodata+0x90
     b2c:	9a 10 20 01 	mov  1, %o5
     b30:	96 10 20 52 	mov  0x52, %o3
     b34:	94 10 20 0a 	mov  0xa, %o2
     b38:	92 10 00 1d 	mov  %i5, %o1
     b3c:	7f ff fd 5f 	call  b8 <text>
     b40:	90 07 bf 48 	add  %fp, -184, %o0
     b44:	b2 25 00 19 	sub  %l4, %i1, %i1
     b48:	82 06 00 1c 	add  %i0, %i4, %g1
     b4c:	b5 2e 60 03 	sll  %i1, 3, %i2
     b50:	a0 10 20 53 	mov  0x53, %l0
     b54:	b4 26 80 19 	sub  %i2, %i1, %i2
     b58:	c2 27 bf 3c 	st  %g1, [ %fp + -196 ]
     b5c:	b4 06 80 1a 	add  %i2, %i2, %i2
     b60:	b4 07 00 1a 	add  %i4, %i2, %i2
     b64:	b4 06 00 1a 	add  %i0, %i2, %i2
     b68:	c2 07 bf 3c 	ld  [ %fp + -196 ], %g1
     b6c:	c2 00 61 c0 	ld  [ %g1 + 0x1c0 ], %g1
     b70:	80 a0 40 19 	cmp  %g1, %i1
     b74:	18 80 00 16 	bgu  bcc <exspark_main+0x768>
     b78:	96 04 3f fe 	add  %l0, -2, %o3
     b7c:	80 a0 60 00 	cmp  %g1, 0
     b80:	12 80 00 2b 	bne  c2c <exspark_main+0x7c8>
     b84:	92 05 20 01 	add  %l4, 1, %o1
     b88:	b8 06 00 1c 	add  %i0, %i4, %i4
     b8c:	c2 07 21 c8 	ld  [ %i4 + 0x1c8 ], %g1
     b90:	80 a0 60 00 	cmp  %g1, 0
     b94:	02 bf ff 95 	be  9e8 <exspark_main+0x584>
     b98:	9a 10 20 06 	mov  6, %o5
     b9c:	19 00 00 06 	sethi  %hi(0x1800), %o4
			b9c: R_SPARC_HI22	.rodata+0x138
     ba0:	98 13 22 f8 	or  %o4, 0x2f8, %o4	! 1af8 <catalog_tick+0x7e4>
			ba0: R_SPARC_LO10	.rodata+0x138
     ba4:	10 bf ff 8c 	b  9d4 <exspark_main+0x570>
     ba8:	96 10 20 b8 	mov  0xb8, %o3
     bac:	10 bf ff c5 	b  ac0 <exspark_main+0x65c>
     bb0:	98 13 22 20 	or  %o4, 0x220, %o4
			bb0: R_SPARC_LO10	.rodata+0x60
     bb4:	10 bf ff de 	b  b2c <exspark_main+0x6c8>
     bb8:	98 13 22 30 	or  %o4, 0x230, %o4
			bb8: R_SPARC_LO10	.rodata+0x70
     bbc:	10 bf ff dc 	b  b2c <exspark_main+0x6c8>
     bc0:	98 13 22 40 	or  %o4, 0x240, %o4
			bc0: R_SPARC_LO10	.rodata+0x80
     bc4:	10 bf ff da 	b  b2c <exspark_main+0x6c8>
     bc8:	98 13 22 68 	or  %o4, 0x268, %o4
			bc8: R_SPARC_LO10	.rodata+0xa8
     bcc:	9a 10 20 01 	mov  1, %o5
     bd0:	d8 07 bf 38 	ld  [ %fp + -200 ], %o4
     bd4:	d6 27 bf 34 	st  %o3, [ %fp + -204 ]
     bd8:	94 10 20 0a 	mov  0xa, %o2
     bdc:	92 10 00 1d 	mov  %i5, %o1
     be0:	7f ff fd 36 	call  b8 <text>
     be4:	90 07 bf 48 	add  %fp, -184, %o0
     be8:	9a 10 20 01 	mov  1, %o5
     bec:	98 10 00 1a 	mov  %i2, %o4
     bf0:	d6 07 bf 34 	ld  [ %fp + -204 ], %o3
     bf4:	94 10 20 22 	mov  0x22, %o2
     bf8:	92 10 00 1d 	mov  %i5, %o1
     bfc:	7f ff fd 2f 	call  b8 <text>
     c00:	90 07 bf 48 	add  %fp, -184, %o0
     c04:	c2 0e a0 0d 	ldub  [ %i2 + 0xd ], %g1
     c08:	80 a0 60 00 	cmp  %g1, 0
     c0c:	12 80 00 26 	bne  ca4 <exspark_main+0x840>
     c10:	80 a7 40 10 	cmp  %i5, %l0
     c14:	a0 04 20 10 	add  %l0, 0x10, %l0
     c18:	b2 06 60 01 	inc  %i1
     c1c:	80 a4 20 c3 	cmp  %l0, 0xc3
     c20:	12 bf ff d2 	bne  b68 <exspark_main+0x704>
     c24:	b4 06 a0 0e 	add  %i2, 0xe, %i2
     c28:	92 05 20 01 	add  %l4, 1, %o1
     c2c:	7f ff fd 02 	call  34 <number>
     c30:	90 07 bf 40 	add  %fp, -192, %o0
     c34:	98 07 bf 40 	add  %fp, -192, %o4
     c38:	92 10 00 1d 	mov  %i5, %o1
     c3c:	90 07 bf 48 	add  %fp, -184, %o0
     c40:	9a 10 20 01 	mov  1, %o5
     c44:	96 10 20 ae 	mov  0xae, %o3
     c48:	7f ff fd 1c 	call  b8 <text>
     c4c:	94 10 20 a0 	mov  0xa0, %o2
     c50:	9a 10 20 06 	mov  6, %o5
     c54:	96 10 20 ae 	mov  0xae, %o3
     c58:	94 10 20 ac 	mov  0xac, %o2
     c5c:	92 10 00 1d 	mov  %i5, %o1
     c60:	90 07 bf 48 	add  %fp, -184, %o0
     c64:	19 00 00 06 	sethi  %hi(0x1800), %o4
			c64: R_SPARC_HI22	.rodata+0x130
     c68:	7f ff fd 14 	call  b8 <text>
     c6c:	98 13 22 f0 	or  %o4, 0x2f0, %o4	! 1af0 <catalog_tick+0x7dc>
			c6c: R_SPARC_LO10	.rodata+0x130
     c70:	82 06 00 1c 	add  %i0, %i4, %g1
     c74:	90 07 bf 40 	add  %fp, -192, %o0
     c78:	7f ff fc ef 	call  34 <number>
     c7c:	d2 00 61 c0 	ld  [ %g1 + 0x1c0 ], %o1
     c80:	9a 10 20 01 	mov  1, %o5
     c84:	98 07 bf 40 	add  %fp, -192, %o4
     c88:	96 10 20 ae 	mov  0xae, %o3
     c8c:	94 10 20 b8 	mov  0xb8, %o2
     c90:	92 10 00 1d 	mov  %i5, %o1
     c94:	7f ff fd 09 	call  b8 <text>
     c98:	90 07 bf 48 	add  %fp, -184, %o0
     c9c:	10 bf ff bc 	b  b8c <exspark_main+0x728>
     ca0:	b8 06 00 1c 	add  %i0, %i4, %i4
     ca4:	2a bf ff dd 	bcs,a   c18 <exspark_main+0x7b4>
     ca8:	a0 04 20 10 	add  %l0, 0x10, %l0
     cac:	82 04 20 04 	add  %l0, 4, %g1
     cb0:	80 a7 40 01 	cmp  %i5, %g1
     cb4:	38 bf ff d9 	bgu,a   c18 <exspark_main+0x7b4>
     cb8:	a0 04 20 10 	add  %l0, 0x10, %l0
     cbc:	03 00 00 06 	sethi  %hi(0x1800), %g1
			cbc: R_SPARC_HI22	.rodata+0x1d8
     cc0:	82 10 63 98 	or  %g1, 0x398, %g1	! 1b98 <ticks.0>
			cc0: R_SPARC_LO10	.rodata+0x1d8
     cc4:	82 07 40 01 	add  %i5, %g1, %g1
     cc8:	9e 20 00 10 	neg  %l0, %o7
     ccc:	ae 10 20 20 	mov  0x20, %l7
     cd0:	d8 08 40 0f 	ldub  [ %g1 + %o7 ], %o4
     cd4:	96 10 20 01 	mov  1, %o3
     cd8:	82 10 20 00 	clr  %g1
     cdc:	9f 2a c0 01 	sll  %o3, %g1, %o7
     ce0:	80 8b c0 0c 	btst  %o7, %o4
     ce4:	22 80 00 10 	be,a   d24 <exspark_main+0x8c0>
     ce8:	82 00 60 01 	inc  %g1
     cec:	c2 27 bf 30 	st  %g1, [ %fp + -208 ]
     cf0:	d8 27 bf 34 	st  %o4, [ %fp + -204 ]
     cf4:	94 10 20 01 	mov  1, %o2
     cf8:	92 10 00 17 	mov  %l7, %o1
     cfc:	7f ff fc dd 	call  70 <pixel>
     d00:	90 07 bf 48 	add  %fp, -184, %o0
     d04:	94 10 20 01 	mov  1, %o2
     d08:	92 05 e0 01 	add  %l7, 1, %o1
     d0c:	7f ff fc d9 	call  70 <pixel>
     d10:	90 07 bf 48 	add  %fp, -184, %o0
     d14:	96 10 20 01 	mov  1, %o3
     d18:	c2 07 bf 30 	ld  [ %fp + -208 ], %g1
     d1c:	d8 07 bf 34 	ld  [ %fp + -204 ], %o4
     d20:	82 00 60 01 	inc  %g1
     d24:	80 a0 60 05 	cmp  %g1, 5
     d28:	12 bf ff ed 	bne  cdc <exspark_main+0x878>
     d2c:	ae 05 e0 02 	add  %l7, 2, %l7
     d30:	10 bf ff ba 	b  c18 <exspark_main+0x7b4>
     d34:	a0 04 20 10 	add  %l0, 0x10, %l0
     d38:	40 00 01 77 	call  1314 <catalog_tick>
			d38: R_SPARC_WDISP30	catalog_tick
     d3c:	f8 07 61 bc 	ld  [ %i5 + 0x1bc ], %i4
			d3c: R_SPARC_LO10	catalog_revision
     d40:	c2 07 61 bc 	ld  [ %i5 + 0x1bc ], %g1
			d40: R_SPARC_LO10	catalog_revision
     d44:	80 a0 40 1c 	cmp  %g1, %i4
     d48:	32 bf fd d4 	bne,a   498 <exspark_main+0x34>
     d4c:	c0 25 60 bc 	clr  [ %l5 + 0xbc ]
			d4c: R_SPARC_LO10	.bss+0x4
     d50:	30 bf fd d2 	b,a   498 <exspark_main+0x34>
     d54:	12 bf fd d1 	bne  498 <exspark_main+0x34>
     d58:	92 10 20 00 	clr  %o1
     d5c:	30 bf fd ff 	b,a   558 <exspark_main+0xf4>
     d60:	00 00 13 6c 	unimp  0x136c
			d60: R_SPARC_32	.text+0x136c
     d64:	00 00 14 70 	unimp  0x1470
			d64: R_SPARC_32	.text+0x1470
     d68:	00 00 14 c4 	unimp  0x14c4
			d68: R_SPARC_32	.text+0x14c4
     d6c:	00 00 18 58 	unimp  0x1858
			d6c: R_SPARC_32	.text+0x1858
     d70:	00 00 19 2c 	unimp  0x192c
			d70: R_SPARC_32	.text+0x192c

00000d74 <le32>:
     d74:	c2 12 20 02 	lduh  [ %o0 + 2 ], %g1
     d78:	99 28 60 08 	sll  %g1, 8, %o4
     d7c:	83 28 60 10 	sll  %g1, 0x10, %g1
     d80:	83 30 60 18 	srl  %g1, 0x18, %g1
     d84:	da 12 00 00 	lduh  [ %o0 ], %o5
     d88:	98 13 00 01 	or  %o4, %g1, %o4
     d8c:	83 2b 60 08 	sll  %o5, 8, %g1
     d90:	99 2b 20 10 	sll  %o4, 0x10, %o4
     d94:	9b 2b 60 10 	sll  %o5, 0x10, %o5
     d98:	9b 33 60 18 	srl  %o5, 0x18, %o5
     d9c:	82 10 40 0d 	or  %g1, %o5, %g1
     da0:	83 28 60 10 	sll  %g1, 0x10, %g1
     da4:	83 30 60 10 	srl  %g1, 0x10, %g1
     da8:	81 c3 e0 08 	retl 
     dac:	90 13 00 01 	or  %o4, %g1, %o0

00000db0 <valid>:
     db0:	9a 10 00 08 	mov  %o0, %o5
     db4:	80 a3 60 01 	cmp  %o5, 1
     db8:	08 80 00 11 	bleu  dfc <valid+0x4c>
     dbc:	90 10 20 00 	clr  %o0
     dc0:	03 00 00 11 	sethi  %hi(0x4400), %g1
			dc0: R_SPARC_HI22	.bss+0x2a1c
     dc4:	82 10 62 d4 	or  %g1, 0x2d4, %g1	! 46d4 <s>
			dc4: R_SPARC_LO10	.bss+0x2a1c
     dc8:	d8 00 60 20 	ld  [ %g1 + 0x20 ], %o4
     dcc:	98 03 20 02 	add  %o4, 2, %o4
     dd0:	80 a3 00 0d 	cmp  %o4, %o5
     dd4:	08 80 00 0a 	bleu  dfc <valid+0x4c>
     dd8:	01 00 00 00 	nop 
     ddc:	d8 00 60 28 	ld  [ %g1 + 0x28 ], %o4
     de0:	03 00 00 3f 	sethi  %hi(0xfc00), %g1
     de4:	80 a3 20 0c 	cmp  %o4, 0xc
     de8:	12 80 00 03 	bne  df4 <valid+0x44>
     dec:	82 10 63 f0 	or  %g1, 0x3f0, %g1
     df0:	82 10 2f f0 	mov  0xff0, %g1
     df4:	80 a3 40 01 	cmp  %o5, %g1
     df8:	90 40 20 00 	addx  %g0, 0, %o0
     dfc:	81 c3 e0 08 	retl 
     e00:	01 00 00 00 	nop 

00000e04 <equal>:
     e04:	82 10 20 00 	clr  %g1	! 0 <number-0x34>
     e08:	d8 0a 00 01 	ldub  [ %o0 + %g1 ], %o4
     e0c:	da 0a 40 01 	ldub  [ %o1 + %g1 ], %o5
     e10:	80 a3 00 0d 	cmp  %o4, %o5
     e14:	12 80 00 07 	bne  e30 <equal+0x2c>
     e18:	82 00 60 01 	inc  %g1
     e1c:	80 a0 60 0b 	cmp  %g1, 0xb
     e20:	32 bf ff fb 	bne,a   e0c <equal+0x8>
     e24:	d8 0a 00 01 	ldub  [ %o0 + %g1 ], %o4
     e28:	81 c3 e0 08 	retl 
     e2c:	90 10 20 01 	mov  1, %o0
     e30:	81 c3 e0 08 	retl 
     e34:	90 10 20 00 	clr  %o0

00000e38 <directory>:
     e38:	03 00 00 11 	sethi  %hi(0x4400), %g1
			e38: R_SPARC_HI22	.bss+0x2a1c
     e3c:	9a 10 20 03 	mov  3, %o5
     e40:	82 10 62 d4 	or  %g1, 0x2d4, %g1
			e40: R_SPARC_LO10	.bss+0x2a1c
     e44:	d0 20 60 38 	st  %o0, [ %g1 + 0x38 ]
     e48:	d2 20 60 34 	st  %o1, [ %g1 + 0x34 ]
     e4c:	c0 20 60 3c 	clr  [ %g1 + 0x3c ]
     e50:	c0 20 60 c0 	clr  [ %g1 + 0xc0 ]
     e54:	80 a2 20 00 	cmp  %o0, 0
     e58:	02 80 00 05 	be  e6c <directory+0x34>
     e5c:	da 20 60 2c 	st  %o5, [ %g1 + 0x2c ]
     e60:	9a 10 20 01 	mov  1, %o5
     e64:	d0 20 60 40 	st  %o0, [ %g1 + 0x40 ]
     e68:	da 20 60 c0 	st  %o5, [ %g1 + 0xc0 ]
     e6c:	81 c3 e0 08 	retl 
     e70:	01 00 00 00 	nop 

00000e74 <finish>:
     e74:	1b 00 00 12 	sethi  %hi(0x4800), %o5
			e74: R_SPARC_HI22	catalog_revision
     e78:	c2 03 61 bc 	ld  [ %o5 + 0x1bc ], %g1	! 49bc <catalog_revision>
			e78: R_SPARC_LO10	catalog_revision
     e7c:	82 00 60 01 	inc  %g1
     e80:	c2 23 61 bc 	st  %g1, [ %o5 + 0x1bc ]
			e80: R_SPARC_LO10	catalog_revision
     e84:	03 00 00 11 	sethi  %hi(0x4400), %g1
			e84: R_SPARC_HI22	.bss+0x2a1c
     e88:	82 10 62 d4 	or  %g1, 0x2d4, %g1	! 46d4 <s>
			e88: R_SPARC_LO10	.bss+0x2a1c
     e8c:	d8 00 60 34 	ld  [ %g1 + 0x34 ], %o4
     e90:	80 a3 20 01 	cmp  %o4, 1
     e94:	18 80 00 1e 	bgu  f0c <finish+0x98>
     e98:	80 a2 20 00 	cmp  %o0, 0
     e9c:	02 80 00 0a 	be  ec4 <finish+0x50>
     ea0:	80 a3 20 00 	cmp  %o4, 0
     ea4:	98 10 20 01 	mov  1, %o4
     ea8:	1b 00 00 12 	sethi  %hi(0x4800), %o5
			ea8: R_SPARC_HI22	lists
     eac:	9a 13 61 c0 	or  %o5, 0x1c0, %o5	! 49c0 <lists>
			eac: R_SPARC_LO10	lists
     eb0:	d8 23 61 c4 	st  %o4, [ %o5 + 0x1c4 ]
     eb4:	d8 23 63 90 	st  %o4, [ %o5 + 0x390 ]
     eb8:	9a 10 20 06 	mov  6, %o5
     ebc:	81 c3 e0 08 	retl 
     ec0:	da 20 60 2c 	st  %o5, [ %g1 + 0x2c ]
     ec4:	32 80 00 09 	bne,a   ee8 <finish+0x74>
     ec8:	d0 00 60 cc 	ld  [ %g1 + 0xcc ], %o0
     ecc:	d0 00 60 c8 	ld  [ %g1 + 0xc8 ], %o0
     ed0:	80 a2 20 00 	cmp  %o0, 0
     ed4:	02 bf ff f9 	be  eb8 <finish+0x44>
     ed8:	92 10 20 01 	mov  1, %o1
     edc:	82 13 c0 00 	mov  %o7, %g1
     ee0:	7f ff ff d6 	call  e38 <directory>
     ee4:	9e 10 40 00 	mov  %g1, %o7
     ee8:	80 a2 20 00 	cmp  %o0, 0
     eec:	12 bf ff fc 	bne  edc <finish+0x68>
     ef0:	92 10 20 02 	mov  2, %o1
     ef4:	d0 00 60 d0 	ld  [ %g1 + 0xd0 ], %o0
     ef8:	80 a2 20 00 	cmp  %o0, 0
     efc:	02 bf ff f0 	be  ebc <finish+0x48>
     f00:	9a 10 20 06 	mov  6, %o5
     f04:	10 bf ff f6 	b  edc <finish+0x68>
     f08:	92 10 20 03 	mov  3, %o1
     f0c:	02 80 00 0a 	be  f34 <finish+0xc0>
     f10:	80 a3 20 02 	cmp  %o4, 2
     f14:	96 03 3f fe 	add  %o4, -2, %o3
     f18:	96 5a e1 cc 	smul  %o3, 0x1cc, %o3
     f1c:	1b 00 00 12 	sethi  %hi(0x4800), %o5
			f1c: R_SPARC_HI22	lists
     f20:	9a 13 61 c0 	or  %o5, 0x1c0, %o5	! 49c0 <lists>
			f20: R_SPARC_LO10	lists
     f24:	9a 03 40 0b 	add  %o5, %o3, %o5
     f28:	96 10 20 01 	mov  1, %o3
     f2c:	c0 23 61 c0 	clr  [ %o5 + 0x1c0 ]
     f30:	d6 23 61 c4 	st  %o3, [ %o5 + 0x1c4 ]
     f34:	12 bf ff e2 	bne  ebc <finish+0x48>
     f38:	9a 10 20 06 	mov  6, %o5
     f3c:	10 bf ff ef 	b  ef8 <finish+0x84>
     f40:	d0 00 60 d0 	ld  [ %g1 + 0xd0 ], %o0

00000f44 <mount>:
     f44:	9d e3 bf a0 	save  %sp, -96, %sp
     f48:	21 00 00 11 	sethi  %hi(0x4400), %l0
			f48: R_SPARC_HI22	.bss+0x2a1c
     f4c:	ba 14 22 d4 	or  %l0, 0x2d4, %i5	! 46d4 <s>
			f4c: R_SPARC_LO10	.bss+0x2a1c
     f50:	c2 0f 60 f5 	ldub  [ %i5 + 0xf5 ], %g1
     f54:	83 28 60 08 	sll  %g1, 8, %g1
     f58:	e2 0f 60 f6 	ldub  [ %i5 + 0xf6 ], %l1
     f5c:	f8 0f 60 f8 	ldub  [ %i5 + 0xf8 ], %i4
     f60:	a2 14 40 01 	or  %l1, %g1, %l1
     f64:	c2 0f 60 f7 	ldub  [ %i5 + 0xf7 ], %g1
     f68:	83 28 60 08 	sll  %g1, 8, %g1
     f6c:	b8 17 00 01 	or  %i4, %g1, %i4
     f70:	91 2f 20 08 	sll  %i4, 8, %o0
     f74:	b9 37 20 08 	srl  %i4, 8, %i4
     f78:	90 12 00 1c 	or  %o0, %i4, %o0
     f7c:	91 2a 20 10 	sll  %o0, 0x10, %o0
     f80:	91 32 20 10 	srl  %o0, 0x10, %o0
     f84:	80 a2 20 00 	cmp  %o0, 0
     f88:	12 80 00 04 	bne  f98 <mount+0x54>
     f8c:	e4 17 60 f2 	lduh  [ %i5 + 0xf2 ], %l2
     f90:	7f ff ff 79 	call  d74 <le32>
     f94:	90 07 61 04 	add  %i5, 0x104, %o0
     f98:	f6 17 60 fa 	lduh  [ %i5 + 0xfa ], %i3
     f9c:	c2 0f 60 f1 	ldub  [ %i5 + 0xf1 ], %g1
     fa0:	b9 2e e0 08 	sll  %i3, 8, %i4
     fa4:	b0 08 60 ff 	and  %g1, 0xff, %i0
     fa8:	f4 0f 60 f4 	ldub  [ %i5 + 0xf4 ], %i2
     fac:	b7 2e e0 10 	sll  %i3, 0x10, %i3
     fb0:	f0 27 60 14 	st  %i0, [ %i5 + 0x14 ]
     fb4:	b7 36 e0 18 	srl  %i3, 0x18, %i3
     fb8:	f4 27 60 24 	st  %i2, [ %i5 + 0x24 ]
     fbc:	b8 17 00 1b 	or  %i4, %i3, %i4
     fc0:	b9 2f 20 10 	sll  %i4, 0x10, %i4
     fc4:	b9 37 20 10 	srl  %i4, 0x10, %i4
     fc8:	f8 27 60 18 	st  %i4, [ %i5 + 0x18 ]
     fcc:	f2 17 62 e2 	lduh  [ %i5 + 0x2e2 ], %i1
     fd0:	37 00 00 15 	sethi  %hi(0x5400), %i3
     fd4:	b6 16 e1 aa 	or  %i3, 0x1aa, %i3	! 55aa <exs_memory_end+0x852>
     fd8:	80 a6 40 1b 	cmp  %i1, %i3
     fdc:	12 80 00 38 	bne  10bc <mount+0x178>
     fe0:	01 00 00 00 	nop 
     fe4:	f2 0f 60 ef 	ldub  [ %i5 + 0xef ], %i1
     fe8:	f6 0f 60 f0 	ldub  [ %i5 + 0xf0 ], %i3
     fec:	b3 2e 60 08 	sll  %i1, 8, %i1
     ff0:	b6 16 c0 19 	or  %i3, %i1, %i3
     ff4:	80 a6 e0 02 	cmp  %i3, 2
     ff8:	12 80 00 31 	bne  10bc <mount+0x178>
     ffc:	82 00 7f ff 	add  %g1, -1, %g1
    1000:	80 88 60 80 	btst  0x80, %g1
    1004:	12 80 00 2e 	bne  10bc <mount+0x178>
    1008:	83 2c a0 10 	sll  %l2, 0x10, %g1
    100c:	83 30 60 18 	srl  %g1, 0x18, %g1
    1010:	b3 2c a0 08 	sll  %l2, 8, %i1
    1014:	b2 16 40 01 	or  %i1, %g1, %i1
    1018:	82 06 3f ff 	add  %i0, -1, %g1
    101c:	b3 2e 60 10 	sll  %i1, 0x10, %i1
    1020:	80 88 40 18 	btst  %g1, %i0
    1024:	12 80 00 26 	bne  10bc <mount+0x178>
    1028:	b3 36 60 10 	srl  %i1, 0x10, %i1
    102c:	80 a6 60 00 	cmp  %i1, 0
    1030:	02 80 00 23 	be  10bc <mount+0x178>
    1034:	82 06 bf ff 	add  %i2, -1, %g1
    1038:	80 a0 60 01 	cmp  %g1, 1
    103c:	18 80 00 03 	bgu  1048 <mount+0x104>
    1040:	b6 10 20 01 	mov  1, %i3
    1044:	b6 10 20 00 	clr  %i3
    1048:	80 8e e0 01 	btst  1, %i3
    104c:	12 80 00 1c 	bne  10bc <mount+0x178>
    1050:	80 a7 20 00 	cmp  %i4, 0
    1054:	02 80 00 1a 	be  10bc <mount+0x178>
    1058:	83 2c 60 08 	sll  %l1, 8, %g1
    105c:	a3 34 60 08 	srl  %l1, 8, %l1
    1060:	82 10 40 11 	or  %g1, %l1, %g1
    1064:	83 28 60 10 	sll  %g1, 0x10, %g1
    1068:	83 30 60 10 	srl  %g1, 0x10, %g1
    106c:	b6 00 7f ff 	add  %g1, -1, %i3
    1070:	80 a6 ef ff 	cmp  %i3, 0xfff
    1074:	18 80 00 12 	bgu  10bc <mount+0x178>
    1078:	80 a2 20 00 	cmp  %o0, 0
    107c:	02 80 00 10 	be  10bc <mount+0x178>
    1080:	1f 00 01 00 	sethi  %hi(0x40000), %o7
    1084:	f6 04 22 d4 	ld  [ %l0 + 0x2d4 ], %i3
			1084: R_SPARC_LO10	.bss+0x2a1c
    1088:	9e 23 c0 1b 	sub  %o7, %i3, %o7
    108c:	80 a3 c0 08 	cmp  %o7, %o0
    1090:	0a 80 00 0b 	bcs  10bc <mount+0x178>
    1094:	01 00 00 00 	nop 
    1098:	da 07 60 04 	ld  [ %i5 + 4 ], %o5
    109c:	80 a3 40 08 	cmp  %o5, %o0
    10a0:	9e 40 20 00 	addx  %g0, 0, %o7
    10a4:	80 a0 00 0d 	cmp  %g0, %o5
    10a8:	9a 40 20 00 	addx  %g0, 0, %o5
    10ac:	9e 0b c0 0d 	and  %o7, %o5, %o7
    10b0:	80 a3 e0 00 	cmp  %o7, 0
    10b4:	02 80 00 04 	be  10c4 <mount+0x180>
    10b8:	9a 10 00 0f 	mov  %o7, %o5
    10bc:	7f ff ff 6e 	call  e74 <finish>
    10c0:	91 e8 20 01 	restore  %g0, 1, %o0
    10c4:	b2 06 c0 19 	add  %i3, %i1, %i1
    10c8:	82 00 60 0f 	add  %g1, 0xf, %g1
    10cc:	b4 5e 80 1c 	smul  %i2, %i4, %i2
    10d0:	83 30 60 04 	srl  %g1, 4, %g1
    10d4:	b4 06 80 19 	add  %i2, %i1, %i2
    10d8:	c2 27 60 1c 	st  %g1, [ %i5 + 0x1c ]
    10dc:	d0 27 60 04 	st  %o0, [ %i5 + 4 ]
    10e0:	82 00 40 1a 	add  %g1, %i2, %g1
    10e4:	f2 27 60 08 	st  %i1, [ %i5 + 8 ]
    10e8:	f4 27 60 0c 	st  %i2, [ %i5 + 0xc ]
    10ec:	b6 06 c0 08 	add  %i3, %o0, %i3
    10f0:	80 a0 40 1b 	cmp  %g1, %i3
    10f4:	1a bf ff f2 	bcc  10bc <mount+0x178>
    10f8:	c2 27 60 10 	st  %g1, [ %i5 + 0x10 ]
    10fc:	b6 26 c0 01 	sub  %i3, %g1, %i3
    1100:	82 10 00 1b 	mov  %i3, %g1
    1104:	80 a6 20 01 	cmp  %i0, 1
    1108:	32 80 00 20 	bne,a   1188 <mount+0x244>
    110c:	83 30 60 01 	srl  %g1, 1, %g1
    1110:	80 8b 60 01 	btst  1, %o5
    1114:	32 80 00 03 	bne,a   1120 <mount+0x1dc>
    1118:	c2 27 60 20 	st  %g1, [ %i5 + 0x20 ]
    111c:	f6 27 60 20 	st  %i3, [ %i5 + 0x20 ]
    1120:	c2 07 60 20 	ld  [ %i5 + 0x20 ], %g1
    1124:	80 a0 6f f4 	cmp  %g1, 0xff4
    1128:	18 80 00 03 	bgu  1134 <mount+0x1f0>
    112c:	b6 10 20 10 	mov  0x10, %i3
    1130:	b6 10 20 0c 	mov  0xc, %i3
    1134:	f6 27 60 28 	st  %i3, [ %i5 + 0x28 ]
    1138:	b4 00 7f ff 	add  %g1, -1, %i2
    113c:	3b 00 00 3f 	sethi  %hi(0xfc00), %i5
    1140:	ba 17 63 f3 	or  %i5, 0x3f3, %i5	! fff3 <exs_memory_end+0xb29b>
    1144:	80 a6 80 1d 	cmp  %i2, %i5
    1148:	18 bf ff dd 	bgu  10bc <mount+0x178>
    114c:	82 00 60 02 	add  %g1, 2, %g1
    1150:	80 a6 e0 0c 	cmp  %i3, 0xc
    1154:	12 80 00 03 	bne  1160 <mount+0x21c>
    1158:	ba 10 20 04 	mov  4, %i5
    115c:	ba 10 20 03 	mov  3, %i5
    1160:	82 58 40 1d 	smul  %g1, %i5, %g1
    1164:	b9 2f 20 09 	sll  %i4, 9, %i4
    1168:	82 00 60 01 	inc  %g1
    116c:	83 30 60 01 	srl  %g1, 1, %g1
    1170:	80 a0 40 1c 	cmp  %g1, %i4
    1174:	18 bf ff d2 	bgu  10bc <mount+0x178>
    1178:	01 00 00 00 	nop 
    117c:	b2 10 20 00 	clr  %i1	! 0 <number-0x34>
    1180:	7f ff ff 2e 	call  e38 <directory>
    1184:	91 e8 20 00 	restore  %g0, 0, %o0
    1188:	b1 36 20 01 	srl  %i0, 1, %i0
    118c:	10 bf ff de 	b  1104 <mount+0x1c0>
    1190:	9a 10 20 01 	mov  1, %o5

00001194 <next_value>:
    1194:	9d e3 bf a0 	save  %sp, -96, %sp
    1198:	3b 00 00 11 	sethi  %hi(0x4400), %i5
			1198: R_SPARC_HI22	.bss+0x2a1c
    119c:	ba 17 62 d4 	or  %i5, 0x2d4, %i5	! 46d4 <s>
			119c: R_SPARC_LO10	.bss+0x2a1c
    11a0:	c2 07 60 d8 	ld  [ %i5 + 0xd8 ], %g1
    11a4:	80 a0 60 00 	cmp  %g1, 0
    11a8:	02 80 00 09 	be  11cc <next_value+0x38>
    11ac:	82 00 60 01 	inc  %g1
    11b0:	f8 07 60 e0 	ld  [ %i5 + 0xe0 ], %i4
    11b4:	80 a7 00 18 	cmp  %i4, %i0
    11b8:	22 80 00 06 	be,a   11d0 <next_value+0x3c>
    11bc:	f0 27 60 e0 	st  %i0, [ %i5 + 0xe0 ]
    11c0:	b0 10 20 01 	mov  1, %i0
    11c4:	7f ff ff 2c 	call  e74 <finish>
    11c8:	81 e8 00 00 	restore 
    11cc:	f0 27 60 e0 	st  %i0, [ %i5 + 0xe0 ]
    11d0:	c2 27 60 d8 	st  %g1, [ %i5 + 0xd8 ]
    11d4:	f8 07 60 24 	ld  [ %i5 + 0x24 ], %i4
    11d8:	80 a0 40 1c 	cmp  %g1, %i4
    11dc:	3a 80 00 06 	bcc,a   11f4 <next_value+0x60>
    11e0:	f8 07 60 28 	ld  [ %i5 + 0x28 ], %i4
    11e4:	82 10 20 04 	mov  4, %g1
    11e8:	c2 27 60 2c 	st  %g1, [ %i5 + 0x2c ]
    11ec:	81 c7 e0 08 	ret 
    11f0:	81 e8 00 00 	restore 
    11f4:	03 00 00 3f 	sethi  %hi(0xfc00), %g1
    11f8:	80 a7 20 0c 	cmp  %i4, 0xc
    11fc:	12 80 00 03 	bne  1208 <next_value+0x74>
    1200:	82 10 63 f8 	or  %g1, 0x3f8, %g1
    1204:	82 10 2f f8 	mov  0xff8, %g1
    1208:	80 a6 00 01 	cmp  %i0, %g1
    120c:	0a 80 00 04 	bcs  121c <next_value+0x88>
    1210:	01 00 00 00 	nop 
    1214:	10 bf ff ec 	b  11c4 <next_value+0x30>
    1218:	b0 10 20 00 	clr  %i0	! 0 <number-0x34>
    121c:	7f ff fe e5 	call  db0 <valid>
    1220:	90 10 00 18 	mov  %i0, %o0
    1224:	80 a2 20 00 	cmp  %o0, 0
    1228:	22 bf ff e7 	be,a   11c4 <next_value+0x30>
    122c:	b0 10 20 01 	mov  1, %i0
    1230:	c2 07 60 c0 	ld  [ %i5 + 0xc0 ], %g1
    1234:	80 a0 60 20 	cmp  %g1, 0x20
    1238:	02 bf ff e2 	be  11c0 <next_value+0x2c>
    123c:	b6 10 00 1d 	mov  %i5, %i3
    1240:	b8 10 20 00 	clr  %i4
    1244:	80 a0 40 1c 	cmp  %g1, %i4
    1248:	32 80 00 0b 	bne,a   1274 <next_value+0xe0>
    124c:	b6 06 e0 04 	add  %i3, 4, %i3
    1250:	b8 00 60 01 	add  %g1, 1, %i4
    1254:	82 00 60 10 	add  %g1, 0x10, %g1
    1258:	83 28 60 02 	sll  %g1, 2, %g1
    125c:	f8 27 60 c0 	st  %i4, [ %i5 + 0xc0 ]
    1260:	f0 27 40 01 	st  %i0, [ %i5 + %g1 ]
    1264:	f0 27 60 38 	st  %i0, [ %i5 + 0x38 ]
    1268:	c0 27 60 3c 	clr  [ %i5 + 0x3c ]
    126c:	10 bf ff df 	b  11e8 <next_value+0x54>
    1270:	82 10 20 03 	mov  3, %g1
    1274:	f4 06 e0 3c 	ld  [ %i3 + 0x3c ], %i2
    1278:	80 a6 00 1a 	cmp  %i0, %i2
    127c:	02 bf ff d1 	be  11c0 <next_value+0x2c>
    1280:	b8 07 20 01 	inc  %i4
    1284:	10 bf ff f1 	b  1248 <next_value+0xb4>
    1288:	80 a0 40 1c 	cmp  %g1, %i4

0000128c <catalog_init>:
    128c:	03 00 00 12 	sethi  %hi(0x4800), %g1
			128c: R_SPARC_HI22	.bss+0x2d00
    1290:	d0 20 61 b8 	st  %o0, [ %g1 + 0x1b8 ]	! 49b8 <read_sector>
			1290: R_SPARC_LO10	.bss+0x2d00
    1294:	03 00 00 12 	sethi  %hi(0x4800), %g1
			1294: R_SPARC_HI22	catalog_revision
    1298:	1b 00 00 11 	sethi  %hi(0x4400), %o5
			1298: R_SPARC_HI22	.bss+0x2a1c
    129c:	c0 20 61 bc 	clr  [ %g1 + 0x1bc ]
			129c: R_SPARC_LO10	catalog_revision
    12a0:	82 13 62 d4 	or  %o5, 0x2d4, %g1
			12a0: R_SPARC_LO10	.bss+0x2a1c
    12a4:	98 10 20 01 	mov  1, %o4
    12a8:	c0 23 62 d4 	clr  [ %o5 + 0x2d4 ]
			12a8: R_SPARC_LO10	.bss+0x2a1c
    12ac:	d8 20 60 2c 	st  %o4, [ %g1 + 0x2c ]
    12b0:	c0 20 60 04 	clr  [ %g1 + 4 ]
    12b4:	9a 10 21 00 	mov  0x100, %o5
    12b8:	c0 20 60 34 	clr  [ %g1 + 0x34 ]
    12bc:	da 20 60 c4 	st  %o5, [ %g1 + 0xc4 ]
    12c0:	c0 20 60 c8 	clr  [ %g1 + 0xc8 ]
    12c4:	c0 20 60 d0 	clr  [ %g1 + 0xd0 ]
    12c8:	c0 20 60 cc 	clr  [ %g1 + 0xcc ]
    12cc:	03 00 00 12 	sethi  %hi(0x4800), %g1
			12cc: R_SPARC_HI22	lists
    12d0:	82 10 61 c0 	or  %g1, 0x1c0, %g1	! 49c0 <lists>
			12d0: R_SPARC_LO10	lists
    12d4:	c0 20 61 c0 	clr  [ %g1 + 0x1c0 ]
    12d8:	c0 20 61 c4 	clr  [ %g1 + 0x1c4 ]
    12dc:	c0 20 61 c8 	clr  [ %g1 + 0x1c8 ]
    12e0:	c0 20 63 8c 	clr  [ %g1 + 0x38c ]
    12e4:	c0 20 63 90 	clr  [ %g1 + 0x390 ]
    12e8:	81 c3 e0 08 	retl 
    12ec:	c0 20 63 94 	clr  [ %g1 + 0x394 ]

000012f0 <catalog_busy>:
    12f0:	03 00 00 11 	sethi  %hi(0x4400), %g1
			12f0: R_SPARC_HI22	.bss+0x2a48
    12f4:	c2 00 63 00 	ld  [ %g1 + 0x300 ], %g1	! 4700 <s+0x2c>
			12f4: R_SPARC_LO10	.bss+0x2a48
    12f8:	80 a0 00 01 	cmp  %g0, %g1
    12fc:	82 18 60 06 	xor  %g1, 6, %g1
    1300:	90 40 20 00 	addx  %g0, 0, %o0
    1304:	80 a0 00 01 	cmp  %g0, %g1
    1308:	82 40 20 00 	addx  %g0, 0, %g1
    130c:	81 c3 e0 08 	retl 
    1310:	90 0a 00 01 	and  %o0, %g1, %o0

00001314 <catalog_tick>:
    1314:	9d e3 bf a0 	save  %sp, -96, %sp
    1318:	03 00 00 12 	sethi  %hi(0x4800), %g1
			1318: R_SPARC_HI22	.bss+0x2d00
    131c:	f6 00 61 b8 	ld  [ %g1 + 0x1b8 ], %i3	! 49b8 <read_sector>
			131c: R_SPARC_LO10	.bss+0x2d00
    1320:	80 a6 e0 00 	cmp  %i3, 0
    1324:	02 80 01 42 	be  182c <catalog_tick+0x518>
    1328:	01 00 00 00 	nop 
    132c:	7f ff ff f1 	call  12f0 <catalog_busy>
			132c: R_SPARC_WDISP30	catalog_busy
    1330:	01 00 00 00 	nop 
    1334:	80 a2 20 00 	cmp  %o0, 0
    1338:	02 80 00 4c 	be  1468 <catalog_tick+0x154>
    133c:	35 00 00 11 	sethi  %hi(0x4400), %i2
			133c: R_SPARC_HI22	.bss+0x2a1c
    1340:	ba 16 a2 d4 	or  %i2, 0x2d4, %i5	! 46d4 <s>
			1340: R_SPARC_LO10	.bss+0x2a1c
    1344:	c2 07 60 2c 	ld  [ %i5 + 0x2c ], %g1
    1348:	82 00 7f ff 	add  %g1, -1, %g1
    134c:	80 a0 60 04 	cmp  %g1, 4
    1350:	18 80 00 46 	bgu  1468 <catalog_tick+0x154>
    1354:	83 28 60 02 	sll  %g1, 2, %g1
    1358:	39 00 00 03 	sethi  %hi(0xc00), %i4
			1358: R_SPARC_HI22	.text+0xd60
    135c:	b8 17 21 60 	or  %i4, 0x160, %i4	! d60 <exspark_main+0x8fc>
			135c: R_SPARC_LO10	.text+0xd60
    1360:	c2 07 00 01 	ld  [ %i4 + %g1 ], %g1
    1364:	81 c0 40 00 	jmp  %g1
    1368:	01 00 00 00 	nop 
    136c:	c2 07 60 c4 	ld  [ %i5 + 0xc4 ], %g1
    1370:	80 a0 60 00 	cmp  %g1, 0
    1374:	12 80 00 05 	bne  1388 <catalog_tick+0x74>
    1378:	96 10 20 01 	mov  1, %o3
    137c:	b0 10 20 01 	mov  1, %i0
    1380:	7f ff fe bd 	call  e74 <finish>
    1384:	81 e8 00 00 	restore 
    1388:	94 07 60 e4 	add  %i5, 0xe4, %o2
    138c:	92 10 20 00 	clr  %o1
    1390:	9f c6 c0 00 	call  %i3
    1394:	90 10 20 01 	mov  1, %o0
    1398:	80 a2 20 02 	cmp  %o0, 2
    139c:	02 80 00 33 	be  1468 <catalog_tick+0x154>
    13a0:	80 a2 20 01 	cmp  %o0, 1
    13a4:	12 bf ff f7 	bne  1380 <catalog_tick+0x6c>
    13a8:	b0 10 20 01 	mov  1, %i0
    13ac:	c2 07 60 c4 	ld  [ %i5 + 0xc4 ], %g1
    13b0:	82 00 7f ff 	add  %g1, -1, %g1
    13b4:	c2 27 60 c4 	st  %g1, [ %i5 + 0xc4 ]
    13b8:	f8 0f 60 ef 	ldub  [ %i5 + 0xef ], %i4
    13bc:	c2 0f 60 f0 	ldub  [ %i5 + 0xf0 ], %g1
    13c0:	b9 2f 20 08 	sll  %i4, 8, %i4
    13c4:	82 10 40 1c 	or  %g1, %i4, %g1
    13c8:	80 a0 60 02 	cmp  %g1, 2
    13cc:	12 80 00 04 	bne  13dc <catalog_tick+0xc8>
    13d0:	01 00 00 00 	nop 
    13d4:	7f ff fe dc 	call  f44 <mount>
    13d8:	81 e8 00 00 	restore 
    13dc:	7f ff fe 66 	call  d74 <le32>
    13e0:	90 07 62 aa 	add  %i5, 0x2aa, %o0
    13e4:	d0 26 a2 d4 	st  %o0, [ %i2 + 0x2d4 ]
			13e4: R_SPARC_LO10	.bss+0x2a1c
    13e8:	b8 10 00 08 	mov  %o0, %i4
    13ec:	7f ff fe 62 	call  d74 <le32>
    13f0:	90 07 62 ae 	add  %i5, 0x2ae, %o0
    13f4:	d0 27 60 04 	st  %o0, [ %i5 + 4 ]
    13f8:	f4 17 62 e2 	lduh  [ %i5 + 0x2e2 ], %i2
    13fc:	03 00 00 15 	sethi  %hi(0x5400), %g1
    1400:	82 10 61 aa 	or  %g1, 0x1aa, %g1	! 55aa <exs_memory_end+0x852>
    1404:	80 a6 80 01 	cmp  %i2, %g1
    1408:	12 bf ff dd 	bne  137c <catalog_tick+0x68>
    140c:	f6 0f 62 a6 	ldub  [ %i5 + 0x2a6 ], %i3
    1410:	b6 0e e0 ff 	and  %i3, 0xff, %i3
    1414:	80 a6 e0 0e 	cmp  %i3, 0xe
    1418:	18 bf ff da 	bgu  1380 <catalog_tick+0x6c>
    141c:	b0 10 20 01 	mov  1, %i0
    1420:	03 3f ff ef 	sethi  %hi(0xffffbc00), %g1
    1424:	82 10 63 ad 	or  %g1, 0x3ad, %g1	! ffffbfad <exs_memory_end+0xffff7255>
    1428:	83 38 40 1b 	sra  %g1, %i3, %g1
    142c:	80 88 60 01 	btst  1, %g1
    1430:	12 bf ff d4 	bne  1380 <catalog_tick+0x6c>
    1434:	82 07 3f ff 	add  %i4, -1, %g1
    1438:	37 00 00 ff 	sethi  %hi(0x3fc00), %i3
    143c:	b6 16 e3 fe 	or  %i3, 0x3fe, %i3	! 3fffe <exs_memory_end+0x3b2a6>
    1440:	80 a6 c0 01 	cmp  %i3, %g1
    1444:	0a bf ff cf 	bcs  1380 <catalog_tick+0x6c>
    1448:	80 a2 20 00 	cmp  %o0, 0
    144c:	02 bf ff cd 	be  1380 <catalog_tick+0x6c>
    1450:	03 00 01 00 	sethi  %hi(0x40000), %g1
    1454:	82 20 40 1c 	sub  %g1, %i4, %g1
    1458:	80 a2 00 01 	cmp  %o0, %g1
    145c:	18 bf ff c9 	bgu  1380 <catalog_tick+0x6c>
    1460:	82 10 20 02 	mov  2, %g1
    1464:	c2 27 60 2c 	st  %g1, [ %i5 + 0x2c ]
    1468:	81 c7 e0 08 	ret 
    146c:	81 e8 00 00 	restore 
    1470:	c2 07 60 c4 	ld  [ %i5 + 0xc4 ], %g1
    1474:	80 a0 60 00 	cmp  %g1, 0
    1478:	02 bf ff c1 	be  137c <catalog_tick+0x68>
    147c:	d2 06 a2 d4 	ld  [ %i2 + 0x2d4 ], %o1
			147c: R_SPARC_LO10	.bss+0x2a1c
    1480:	03 00 00 ff 	sethi  %hi(0x3fc00), %g1
    1484:	82 10 63 ff 	or  %g1, 0x3ff, %g1	! 3ffff <exs_memory_end+0x3b2a7>
    1488:	80 a0 40 09 	cmp  %g1, %o1
    148c:	0a bf ff bc 	bcs  137c <catalog_tick+0x68>
    1490:	96 10 20 01 	mov  1, %o3
    1494:	94 07 60 e4 	add  %i5, 0xe4, %o2
    1498:	9f c6 c0 00 	call  %i3
    149c:	90 10 20 01 	mov  1, %o0
    14a0:	80 a2 20 02 	cmp  %o0, 2
    14a4:	02 bf ff f1 	be  1468 <catalog_tick+0x154>
    14a8:	80 a2 20 01 	cmp  %o0, 1
    14ac:	12 bf ff b5 	bne  1380 <catalog_tick+0x6c>
    14b0:	b0 10 20 01 	mov  1, %i0
    14b4:	c2 07 60 c4 	ld  [ %i5 + 0xc4 ], %g1
    14b8:	82 00 7f ff 	add  %g1, -1, %g1
    14bc:	10 bf ff c6 	b  13d4 <catalog_tick+0xc0>
    14c0:	c2 27 60 c4 	st  %g1, [ %i5 + 0xc4 ]
    14c4:	f8 07 60 38 	ld  [ %i5 + 0x38 ], %i4
    14c8:	80 a7 20 00 	cmp  %i4, 0
    14cc:	22 80 00 0b 	be,a   14f8 <catalog_tick+0x1e4>
    14d0:	d2 07 60 0c 	ld  [ %i5 + 0xc ], %o1
    14d4:	7f ff fe 37 	call  db0 <valid>
    14d8:	90 10 00 1c 	mov  %i4, %o0
    14dc:	80 a2 20 00 	cmp  %o0, 0
    14e0:	02 bf ff a7 	be  137c <catalog_tick+0x68>
    14e4:	92 07 3f fe 	add  %i4, -2, %o1
    14e8:	c2 07 60 14 	ld  [ %i5 + 0x14 ], %g1
    14ec:	92 5a 40 01 	smul  %o1, %g1, %o1
    14f0:	c2 07 60 10 	ld  [ %i5 + 0x10 ], %g1
    14f4:	92 02 40 01 	add  %o1, %g1, %o1
    14f8:	c2 07 60 3c 	ld  [ %i5 + 0x3c ], %g1
    14fc:	92 02 40 01 	add  %o1, %g1, %o1
    1500:	c2 07 60 c4 	ld  [ %i5 + 0xc4 ], %g1
    1504:	80 a0 60 00 	cmp  %g1, 0
    1508:	02 bf ff 9d 	be  137c <catalog_tick+0x68>
    150c:	03 00 00 ff 	sethi  %hi(0x3fc00), %g1
    1510:	82 10 63 ff 	or  %g1, 0x3ff, %g1	! 3ffff <exs_memory_end+0x3b2a7>
    1514:	80 a0 40 09 	cmp  %g1, %o1
    1518:	0a bf ff 99 	bcs  137c <catalog_tick+0x68>
    151c:	96 10 20 01 	mov  1, %o3
    1520:	94 07 60 e4 	add  %i5, 0xe4, %o2
    1524:	9f c6 c0 00 	call  %i3
    1528:	90 10 20 01 	mov  1, %o0
    152c:	80 a2 20 02 	cmp  %o0, 2
    1530:	02 bf ff ce 	be  1468 <catalog_tick+0x154>
    1534:	80 a2 20 01 	cmp  %o0, 1
    1538:	12 bf ff 91 	bne  137c <catalog_tick+0x68>
    153c:	b8 07 60 e4 	add  %i5, 0xe4, %i4
    1540:	c2 07 60 c4 	ld  [ %i5 + 0xc4 ], %g1
    1544:	e0 07 60 34 	ld  [ %i5 + 0x34 ], %l0
    1548:	82 00 7f ff 	add  %g1, -1, %g1
    154c:	c2 27 60 c4 	st  %g1, [ %i5 + 0xc4 ]
    1550:	a2 07 62 e4 	add  %i5, 0x2e4, %l1
    1554:	c2 0f 00 00 	ldub  [ %i4 ], %g1
    1558:	80 a0 60 00 	cmp  %g1, 0
    155c:	12 80 00 04 	bne  156c <catalog_tick+0x258>
    1560:	80 a0 60 e5 	cmp  %g1, 0xe5
    1564:	10 bf ff 87 	b  1380 <catalog_tick+0x6c>
    1568:	b0 10 20 00 	clr  %i0
    156c:	02 80 00 29 	be  1610 <catalog_tick+0x2fc>
    1570:	80 a0 60 2e 	cmp  %g1, 0x2e
    1574:	22 80 00 28 	be,a   1614 <catalog_tick+0x300>
    1578:	b8 07 20 20 	add  %i4, 0x20, %i4
    157c:	c2 0f 20 0b 	ldub  [ %i4 + 0xb ], %g1
    1580:	b6 08 60 ff 	and  %g1, 0xff, %i3
    1584:	80 a6 e0 0f 	cmp  %i3, 0xf
    1588:	02 80 00 22 	be  1610 <catalog_tick+0x2fc>
    158c:	80 88 60 c8 	btst  0xc8, %g1
    1590:	12 80 00 20 	bne  1610 <catalog_tick+0x2fc>
    1594:	80 a4 20 01 	cmp  %l0, 1
    1598:	18 80 00 45 	bgu  16ac <catalog_tick+0x398>
    159c:	82 08 60 10 	and  %g1, 0x10, %g1
    15a0:	80 a0 60 00 	cmp  %g1, 0
    15a4:	22 80 00 1c 	be,a   1614 <catalog_tick+0x300>
    15a8:	b8 07 20 20 	add  %i4, 0x20, %i4
    15ac:	c2 17 20 14 	lduh  [ %i4 + 0x14 ], %g1
    15b0:	80 a0 60 00 	cmp  %g1, 0
    15b4:	32 bf ff 73 	bne,a   1380 <catalog_tick+0x6c>
    15b8:	b0 10 20 01 	mov  1, %i0
    15bc:	c2 17 20 1a 	lduh  [ %i4 + 0x1a ], %g1
    15c0:	b7 28 60 08 	sll  %g1, 8, %i3
    15c4:	83 28 60 10 	sll  %g1, 0x10, %g1
    15c8:	83 30 60 18 	srl  %g1, 0x18, %g1
    15cc:	b6 16 c0 01 	or  %i3, %g1, %i3
    15d0:	b7 2e e0 10 	sll  %i3, 0x10, %i3
    15d4:	b7 36 e0 10 	srl  %i3, 0x10, %i3
    15d8:	7f ff fd f6 	call  db0 <valid>
    15dc:	90 10 00 1b 	mov  %i3, %o0
    15e0:	80 a2 20 00 	cmp  %o0, 0
    15e4:	02 bf ff 66 	be  137c <catalog_tick+0x68>
    15e8:	80 a4 20 00 	cmp  %l0, 0
    15ec:	32 80 00 1a 	bne,a   1654 <catalog_tick+0x340>
    15f0:	13 00 00 06 	sethi  %hi(0x1800), %o1
			15f0: R_SPARC_HI22	.rodata+0x1a8
    15f4:	13 00 00 06 	sethi  %hi(0x1800), %o1
			15f4: R_SPARC_HI22	.rodata+0x198
    15f8:	90 10 00 1c 	mov  %i4, %o0
    15fc:	7f ff fe 02 	call  e04 <equal>
    1600:	92 12 63 58 	or  %o1, 0x358, %o1
			1600: R_SPARC_LO10	.rodata+0x198
    1604:	80 a2 20 00 	cmp  %o0, 0
    1608:	32 80 00 02 	bne,a   1610 <catalog_tick+0x2fc>
    160c:	f6 27 60 c8 	st  %i3, [ %i5 + 0xc8 ]
    1610:	b8 07 20 20 	add  %i4, 0x20, %i4
    1614:	80 a7 00 11 	cmp  %i4, %l1
    1618:	32 bf ff d0 	bne,a   1558 <catalog_tick+0x244>
    161c:	c2 0f 00 00 	ldub  [ %i4 ], %g1
    1620:	f8 07 60 3c 	ld  [ %i5 + 0x3c ], %i4
    1624:	b8 07 20 01 	inc  %i4
    1628:	f8 27 60 3c 	st  %i4, [ %i5 + 0x3c ]
    162c:	c2 07 60 38 	ld  [ %i5 + 0x38 ], %g1
    1630:	80 a0 60 00 	cmp  %g1, 0
    1634:	22 80 00 7b 	be,a   1820 <catalog_tick+0x50c>
    1638:	c2 07 60 1c 	ld  [ %i5 + 0x1c ], %g1
    163c:	f6 07 60 14 	ld  [ %i5 + 0x14 ], %i3
    1640:	80 a7 00 1b 	cmp  %i4, %i3
    1644:	3a 80 00 7c 	bcc,a   1834 <catalog_tick+0x520>
    1648:	f6 07 60 28 	ld  [ %i5 + 0x28 ], %i3
    164c:	81 c7 e0 08 	ret 
    1650:	81 e8 00 00 	restore 
    1654:	90 10 00 1c 	mov  %i4, %o0
    1658:	7f ff fd eb 	call  e04 <equal>
    165c:	92 12 63 68 	or  %o1, 0x368, %o1
			165c: R_SPARC_LO10	.rodata+0x1a8
    1660:	80 a2 20 00 	cmp  %o0, 0
    1664:	32 80 00 02 	bne,a   166c <catalog_tick+0x358>
    1668:	f6 27 60 cc 	st  %i3, [ %i5 + 0xcc ]
    166c:	13 00 00 06 	sethi  %hi(0x1800), %o1
			166c: R_SPARC_HI22	.rodata+0x1b8
    1670:	90 10 00 1c 	mov  %i4, %o0
    1674:	7f ff fd e4 	call  e04 <equal>
    1678:	92 12 63 78 	or  %o1, 0x378, %o1
			1678: R_SPARC_LO10	.rodata+0x1b8
    167c:	80 a2 20 00 	cmp  %o0, 0
    1680:	22 bf ff e5 	be,a   1614 <catalog_tick+0x300>
    1684:	b8 07 20 20 	add  %i4, 0x20, %i4
    1688:	f6 17 20 1a 	lduh  [ %i4 + 0x1a ], %i3
    168c:	83 2e e0 08 	sll  %i3, 8, %g1
    1690:	b7 2e e0 10 	sll  %i3, 0x10, %i3
    1694:	b7 36 e0 18 	srl  %i3, 0x18, %i3
    1698:	82 10 40 1b 	or  %g1, %i3, %g1
    169c:	83 28 60 10 	sll  %g1, 0x10, %g1
    16a0:	83 30 60 10 	srl  %g1, 0x10, %g1
    16a4:	10 bf ff db 	b  1610 <catalog_tick+0x2fc>
    16a8:	c2 27 60 d0 	st  %g1, [ %i5 + 0xd0 ]
    16ac:	80 a0 60 00 	cmp  %g1, 0
    16b0:	32 bf ff d9 	bne,a   1614 <catalog_tick+0x300>
    16b4:	b8 07 20 20 	add  %i4, 0x20, %i4
    16b8:	80 a4 20 03 	cmp  %l0, 3
    16bc:	12 80 00 09 	bne  16e0 <catalog_tick+0x3cc>
    16c0:	b0 04 3f fe 	add  %l0, -2, %i0
    16c4:	13 00 00 06 	sethi  %hi(0x1800), %o1
			16c4: R_SPARC_HI22	.rodata+0x1c8
    16c8:	90 10 00 1c 	mov  %i4, %o0
    16cc:	7f ff fd ce 	call  e04 <equal>
    16d0:	92 12 63 88 	or  %o1, 0x388, %o1
			16d0: R_SPARC_LO10	.rodata+0x1c8
    16d4:	80 a2 20 00 	cmp  %o0, 0
    16d8:	32 bf ff cf 	bne,a   1614 <catalog_tick+0x300>
    16dc:	b8 07 20 20 	add  %i4, 0x20, %i4
    16e0:	33 00 00 12 	sethi  %hi(0x4800), %i1
			16e0: R_SPARC_HI22	lists
    16e4:	b0 5e 21 cc 	smul  %i0, 0x1cc, %i0
    16e8:	b2 16 61 c0 	or  %i1, 0x1c0, %i1
			16e8: R_SPARC_LO10	lists
    16ec:	82 06 40 18 	add  %i1, %i0, %g1
    16f0:	f6 00 61 c0 	ld  [ %g1 + 0x1c0 ], %i3
    16f4:	80 a6 e0 20 	cmp  %i3, 0x20
    16f8:	12 80 00 0d 	bne  172c <catalog_tick+0x418>
    16fc:	1f 00 00 12 	sethi  %hi(0x4800), %o7
			16fc: R_SPARC_HI22	catalog_revision
    1700:	c2 00 61 c8 	ld  [ %g1 + 0x1c8 ], %g1
    1704:	80 a0 60 00 	cmp  %g1, 0
    1708:	12 80 00 06 	bne  1720 <catalog_tick+0x40c>
    170c:	b0 06 40 18 	add  %i1, %i0, %i0
    1710:	37 00 00 12 	sethi  %hi(0x4800), %i3
			1710: R_SPARC_HI22	catalog_revision
    1714:	c2 06 e1 bc 	ld  [ %i3 + 0x1bc ], %g1	! 49bc <catalog_revision>
			1714: R_SPARC_LO10	catalog_revision
    1718:	82 00 60 01 	inc  %g1
    171c:	c2 26 e1 bc 	st  %g1, [ %i3 + 0x1bc ]
			171c: R_SPARC_LO10	catalog_revision
    1720:	82 10 20 01 	mov  1, %g1
    1724:	10 bf ff bb 	b  1610 <catalog_tick+0x2fc>
    1728:	c2 26 21 c8 	st  %g1, [ %i0 + 0x1c8 ]
    172c:	f4 03 e1 bc 	ld  [ %o7 + 0x1bc ], %i2
			172c: R_SPARC_LO10	catalog_revision
    1730:	b4 06 a0 01 	inc  %i2
    1734:	f4 23 e1 bc 	st  %i2, [ %o7 + 0x1bc ]
			1734: R_SPARC_LO10	catalog_revision
    1738:	b4 06 e0 01 	add  %i3, 1, %i2
    173c:	f4 20 61 c0 	st  %i2, [ %g1 + 0x1c0 ]
    1740:	83 2e e0 03 	sll  %i3, 3, %g1
    1744:	82 20 40 1b 	sub  %g1, %i3, %g1
    1748:	b6 10 20 00 	clr  %i3
    174c:	b4 00 40 01 	add  %g1, %g1, %i2
    1750:	b4 06 80 18 	add  %i2, %i0, %i2
    1754:	b4 06 80 19 	add  %i2, %i1, %i2
    1758:	de 0f 00 1b 	ldub  [ %i4 + %i3 ], %o7
    175c:	9a 0b e0 ff 	and  %o7, 0xff, %o5
    1760:	80 a3 60 20 	cmp  %o5, 0x20
    1764:	22 80 00 08 	be,a   1784 <catalog_tick+0x470>
    1768:	de 0f 20 08 	ldub  [ %i4 + 8 ], %o7
    176c:	de 2e 80 1b 	stb  %o7, [ %i2 + %i3 ]
    1770:	b6 06 e0 01 	inc  %i3
    1774:	80 a6 e0 08 	cmp  %i3, 8
    1778:	32 bf ff f9 	bne,a   175c <catalog_tick+0x448>
    177c:	de 0f 00 1b 	ldub  [ %i4 + %i3 ], %o7
    1780:	de 0f 20 08 	ldub  [ %i4 + 8 ], %o7
    1784:	80 a3 e0 20 	cmp  %o7, 0x20
    1788:	02 80 00 13 	be  17d4 <catalog_tick+0x4c0>
    178c:	9a 10 20 2e 	mov  0x2e, %o5
    1790:	9e 00 40 01 	add  %g1, %g1, %o7
    1794:	9e 03 c0 18 	add  %o7, %i0, %o7
    1798:	9e 06 40 0f 	add  %i1, %o7, %o7
    179c:	96 06 bf ff 	add  %i2, -1, %o3
    17a0:	da 2b c0 1b 	stb  %o5, [ %o7 + %i3 ]
    17a4:	b6 06 e0 01 	inc  %i3
    17a8:	9e 10 20 08 	mov  8, %o7
    17ac:	da 0f 00 0f 	ldub  [ %i4 + %o7 ], %o5
    17b0:	98 0b 60 ff 	and  %o5, 0xff, %o4
    17b4:	80 a3 20 20 	cmp  %o4, 0x20
    17b8:	22 80 00 08 	be,a   17d8 <catalog_tick+0x4c4>
    17bc:	9a 10 20 00 	clr  %o5
    17c0:	b6 06 e0 01 	inc  %i3
    17c4:	9e 03 e0 01 	inc  %o7
    17c8:	80 a3 e0 0b 	cmp  %o7, 0xb
    17cc:	12 bf ff f8 	bne  17ac <catalog_tick+0x498>
    17d0:	da 2a c0 1b 	stb  %o5, [ %o3 + %i3 ]
    17d4:	9a 10 20 00 	clr  %o5
    17d8:	98 10 20 3f 	mov  0x3f, %o4
    17dc:	80 a3 40 1b 	cmp  %o5, %i3
    17e0:	32 80 00 08 	bne,a   1800 <catalog_tick+0x4ec>
    17e4:	de 0e 80 00 	ldub  [ %i2 ], %o7
    17e8:	82 00 40 01 	add  %g1, %g1, %g1
    17ec:	82 00 40 18 	add  %g1, %i0, %g1
    17f0:	b2 06 40 01 	add  %i1, %g1, %i1
    17f4:	c0 2e 40 0d 	clrb  [ %i1 + %o5 ]
    17f8:	10 bf ff 86 	b  1610 <catalog_tick+0x2fc>
    17fc:	c0 2e 60 0d 	clrb  [ %i1 + 0xd ]
    1800:	9e 03 ff e0 	add  %o7, -32, %o7
    1804:	9e 0b e0 ff 	and  %o7, 0xff, %o7
    1808:	80 a3 e0 5e 	cmp  %o7, 0x5e
    180c:	38 80 00 02 	bgu,a   1814 <catalog_tick+0x500>
    1810:	d8 2e 80 00 	stb  %o4, [ %i2 ]
    1814:	9a 03 60 01 	inc  %o5
    1818:	10 bf ff f1 	b  17dc <catalog_tick+0x4c8>
    181c:	b4 06 a0 01 	inc  %i2
    1820:	80 a7 00 01 	cmp  %i4, %g1
    1824:	1a bf fe d7 	bcc  1380 <catalog_tick+0x6c>
    1828:	b0 10 20 00 	clr  %i0
    182c:	81 c7 e0 08 	ret 
    1830:	81 e8 00 00 	restore 
    1834:	80 a6 e0 0c 	cmp  %i3, 0xc
    1838:	12 80 00 04 	bne  1848 <catalog_tick+0x534>
    183c:	b8 00 40 01 	add  %g1, %g1, %i4
    1840:	b9 30 60 01 	srl  %g1, 1, %i4
    1844:	b8 07 00 01 	add  %i4, %g1, %i4
    1848:	f8 27 60 d4 	st  %i4, [ %i5 + 0xd4 ]
    184c:	c0 27 60 d8 	clr  [ %i5 + 0xd8 ]
    1850:	10 bf ff 05 	b  1464 <catalog_tick+0x150>
    1854:	82 10 20 04 	mov  4, %g1
    1858:	c2 07 60 d4 	ld  [ %i5 + 0xd4 ], %g1
    185c:	d2 07 60 18 	ld  [ %i5 + 0x18 ], %o1
    1860:	83 30 60 09 	srl  %g1, 9, %g1
    1864:	80 a0 40 09 	cmp  %g1, %o1
    1868:	1a bf fe c6 	bcc  1380 <catalog_tick+0x6c>
    186c:	b0 10 20 01 	mov  1, %i0
    1870:	f8 07 60 d8 	ld  [ %i5 + 0xd8 ], %i4
    1874:	92 5a 40 1c 	smul  %o1, %i4, %o1
    1878:	92 02 40 01 	add  %o1, %g1, %o1
    187c:	c2 07 60 08 	ld  [ %i5 + 8 ], %g1
    1880:	92 02 40 01 	add  %o1, %g1, %o1
    1884:	c2 07 60 c4 	ld  [ %i5 + 0xc4 ], %g1
    1888:	80 a0 60 00 	cmp  %g1, 0
    188c:	02 bf fe bd 	be  1380 <catalog_tick+0x6c>
    1890:	03 00 00 ff 	sethi  %hi(0x3fc00), %g1
    1894:	82 10 63 ff 	or  %g1, 0x3ff, %g1	! 3ffff <exs_memory_end+0x3b2a7>
    1898:	80 a0 40 09 	cmp  %g1, %o1
    189c:	0a bf fe b9 	bcs  1380 <catalog_tick+0x6c>
    18a0:	96 10 20 01 	mov  1, %o3
    18a4:	94 07 60 e4 	add  %i5, 0xe4, %o2
    18a8:	9f c6 c0 00 	call  %i3
    18ac:	90 10 20 01 	mov  1, %o0
    18b0:	80 a2 20 02 	cmp  %o0, 2
    18b4:	02 bf fe ed 	be  1468 <catalog_tick+0x154>
    18b8:	80 a2 20 01 	cmp  %o0, 1
    18bc:	12 bf fe b1 	bne  1380 <catalog_tick+0x6c>
    18c0:	b0 10 20 01 	mov  1, %i0
    18c4:	c2 07 60 c4 	ld  [ %i5 + 0xc4 ], %g1
    18c8:	82 00 7f ff 	add  %g1, -1, %g1
    18cc:	c2 27 60 c4 	st  %g1, [ %i5 + 0xc4 ]
    18d0:	c2 07 60 d4 	ld  [ %i5 + 0xd4 ], %g1
    18d4:	82 08 61 ff 	and  %g1, 0x1ff, %g1
    18d8:	b8 07 40 01 	add  %i5, %g1, %i4
    18dc:	f0 0f 20 e4 	ldub  [ %i4 + 0xe4 ], %i0
    18e0:	80 a0 61 ff 	cmp  %g1, 0x1ff
    18e4:	12 80 00 04 	bne  18f4 <catalog_tick+0x5e0>
    18e8:	f0 27 60 dc 	st  %i0, [ %i5 + 0xdc ]
    18ec:	10 bf fe de 	b  1464 <catalog_tick+0x150>
    18f0:	82 10 20 05 	mov  5, %g1
    18f4:	c2 0f 20 e5 	ldub  [ %i4 + 0xe5 ], %g1
    18f8:	83 28 60 08 	sll  %g1, 8, %g1
    18fc:	b0 16 00 01 	or  %i0, %g1, %i0
    1900:	c2 07 60 28 	ld  [ %i5 + 0x28 ], %g1
    1904:	80 a0 60 0c 	cmp  %g1, 0xc
    1908:	12 80 00 07 	bne  1924 <catalog_tick+0x610>
    190c:	01 00 00 00 	nop 
    1910:	c2 07 60 38 	ld  [ %i5 + 0x38 ], %g1
    1914:	80 88 60 01 	btst  1, %g1
    1918:	22 80 00 03 	be,a   1924 <catalog_tick+0x610>
    191c:	b0 0e 2f ff 	and  %i0, 0xfff, %i0
    1920:	b1 36 20 04 	srl  %i0, 4, %i0
    1924:	7f ff fe 1c 	call  1194 <next_value>
    1928:	81 e8 00 00 	restore 
    192c:	f8 07 60 d4 	ld  [ %i5 + 0xd4 ], %i4
    1930:	c2 07 60 18 	ld  [ %i5 + 0x18 ], %g1
    1934:	b9 37 20 09 	srl  %i4, 9, %i4
    1938:	b4 07 20 01 	add  %i4, 1, %i2
    193c:	80 a6 80 01 	cmp  %i2, %g1
    1940:	1a bf fe 90 	bcc  1380 <catalog_tick+0x6c>
    1944:	b0 10 20 01 	mov  1, %i0
    1948:	d2 07 60 08 	ld  [ %i5 + 8 ], %o1
    194c:	92 02 60 01 	inc  %o1
    1950:	92 02 40 1c 	add  %o1, %i4, %o1
    1954:	f8 07 60 d8 	ld  [ %i5 + 0xd8 ], %i4
    1958:	82 58 40 1c 	smul  %g1, %i4, %g1
    195c:	92 02 40 01 	add  %o1, %g1, %o1
    1960:	c2 07 60 c4 	ld  [ %i5 + 0xc4 ], %g1
    1964:	80 a0 60 00 	cmp  %g1, 0
    1968:	02 bf fe 86 	be  1380 <catalog_tick+0x6c>
    196c:	03 00 00 ff 	sethi  %hi(0x3fc00), %g1
    1970:	82 10 63 ff 	or  %g1, 0x3ff, %g1	! 3ffff <exs_memory_end+0x3b2a7>
    1974:	80 a0 40 09 	cmp  %g1, %o1
    1978:	0a bf fe 82 	bcs  1380 <catalog_tick+0x6c>
    197c:	96 10 20 01 	mov  1, %o3
    1980:	94 07 60 e4 	add  %i5, 0xe4, %o2
    1984:	9f c6 c0 00 	call  %i3
    1988:	90 10 20 01 	mov  1, %o0
    198c:	80 a2 20 02 	cmp  %o0, 2
    1990:	02 bf fe b6 	be  1468 <catalog_tick+0x154>
    1994:	80 a2 20 01 	cmp  %o0, 1
    1998:	32 bf fe 7a 	bne,a   1380 <catalog_tick+0x6c>
    199c:	b0 10 20 01 	mov  1, %i0
    19a0:	c2 07 60 c4 	ld  [ %i5 + 0xc4 ], %g1
    19a4:	82 00 7f ff 	add  %g1, -1, %g1
    19a8:	f0 0f 60 e4 	ldub  [ %i5 + 0xe4 ], %i0
    19ac:	c2 27 60 c4 	st  %g1, [ %i5 + 0xc4 ]
    19b0:	b1 2e 20 08 	sll  %i0, 8, %i0
    19b4:	10 bf ff d2 	b  18fc <catalog_tick+0x5e8>
    19b8:	c2 07 60 dc 	ld  [ %i5 + 0xdc ], %g1
