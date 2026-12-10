
D:\Tudi\Proiecte\c2proj\c2-exspark-loader\build\v1-e\bridge.elf:     file format elf32-sparc


Disassembly of section .text:

00086d94 <c2_metadata>:
   86d94:	9d e3 bf 98 	save  %sp, -104, %sp
   86d98:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   86d9c:	82 10 60 d0 	or  %g1, 0xd0, %g1	! 17ef8d0 <c2_payload_end+0x176721c>
   86da0:	c2 00 40 00 	ld  [ %g1 ], %g1
   86da4:	80 88 60 01 	btst  1, %g1
   86da8:	02 80 00 14 	be  86df8 <c2_metadata+0x64>
   86dac:	b8 10 20 00 	clr  %i4
   86db0:	03 00 00 9c 	sethi  %hi(0x27000), %g1
   86db4:	82 10 61 fc 	or  %g1, 0x1fc, %g1	! 271fc <c2_metadata-0x5fb98>
   86db8:	9f c0 40 00 	call  %g1
   86dbc:	01 00 00 00 	nop 
   86dc0:	03 00 5f 87 	sethi  %hi(0x17e1c00), %g1
   86dc4:	82 10 60 c4 	or  %g1, 0xc4, %g1	! 17e1cc4 <c2_payload_end+0x1759610>
   86dc8:	c2 00 40 00 	ld  [ %g1 ], %g1
   86dcc:	80 a0 60 00 	cmp  %g1, 0
   86dd0:	12 80 00 0a 	bne  86df8 <c2_metadata+0x64>
   86dd4:	ba 10 00 08 	mov  %o0, %i5
   86dd8:	80 a2 20 03 	cmp  %o0, 3
   86ddc:	18 80 00 28 	bgu  86e7c <c2_metadata+0xe8>
   86de0:	b2 07 bf f8 	add  %fp, -8, %i1
   86de4:	b8 10 20 00 	clr  %i4
   86de8:	03 00 01 13 	sethi  %hi(0x44c00), %g1
   86dec:	82 10 63 24 	or  %g1, 0x324, %g1	! 44f24 <c2_metadata-0x41e70>
   86df0:	9f c0 40 00 	call  %g1
   86df4:	90 10 20 00 	clr  %o0
   86df8:	03 00 03 45 	sethi  %hi(0xd1400), %g1
   86dfc:	82 10 61 9c 	or  %g1, 0x19c, %g1	! d159c <c2_payload_end+0x48ee8>
   86e00:	9f c0 40 00 	call  %g1
   86e04:	90 10 00 18 	mov  %i0, %o0
   86e08:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   86e0c:	82 10 60 d0 	or  %g1, 0xd0, %g1	! 17ef8d0 <c2_payload_end+0x176721c>
   86e10:	fa 00 40 00 	ld  [ %g1 ], %i5
   86e14:	80 a7 20 00 	cmp  %i4, 0
   86e18:	02 80 00 17 	be  86e74 <c2_metadata+0xe0>
   86e1c:	b0 10 00 08 	mov  %o0, %i0
   86e20:	80 8f 60 01 	btst  1, %i5
   86e24:	02 80 00 14 	be  86e74 <c2_metadata+0xe0>
   86e28:	3b 00 5f 8c 	sethi  %hi(0x17e3000), %i5
   86e2c:	b8 17 60 3d 	or  %i5, 0x3d, %i4	! 17e303d <c2_payload_end+0x175a989>
   86e30:	f6 0f 00 00 	ldub  [ %i4 ], %i3
   86e34:	80 a6 e0 ee 	cmp  %i3, 0xee
   86e38:	02 80 00 0f 	be  86e74 <c2_metadata+0xe0>
   86e3c:	01 00 00 00 	nop 
   86e40:	f8 0f 00 00 	ldub  [ %i4 ], %i4
   86e44:	80 a7 20 ff 	cmp  %i4, 0xff
   86e48:	02 80 00 0b 	be  86e74 <c2_metadata+0xe0>
   86e4c:	ba 17 60 60 	or  %i5, 0x60, %i5
   86e50:	fa 17 40 00 	lduh  [ %i5 ], %i5
   86e54:	bb 2f 60 10 	sll  %i5, 0x10, %i5
   86e58:	bb 37 60 10 	srl  %i5, 0x10, %i5
   86e5c:	80 a7 60 04 	cmp  %i5, 4
   86e60:	02 80 00 05 	be  86e74 <c2_metadata+0xe0>
   86e64:	01 00 00 00 	nop 
   86e68:	fa 00 40 00 	ld  [ %g1 ], %i5
   86e6c:	ba 17 60 02 	or  %i5, 2, %i5
   86e70:	fa 20 40 00 	st  %i5, [ %g1 ]
   86e74:	81 c7 e0 08 	ret 
   86e78:	81 e8 00 00 	restore 
   86e7c:	21 00 00 97 	sethi  %hi(0x25c00), %l0
   86e80:	92 10 20 02 	mov  2, %o1
   86e84:	a0 14 20 40 	or  %l0, 0x40, %l0
   86e88:	9f c4 00 00 	call  %l0
   86e8c:	90 10 00 19 	mov  %i1, %o0
   86e90:	b6 92 20 00 	orcc  %o0, 0, %i3
   86e94:	12 bf ff d4 	bne  86de4 <c2_metadata+0x50>
   86e98:	c2 0f bf f8 	ldub  [ %fp + -8 ], %g1
   86e9c:	80 a0 60 ff 	cmp  %g1, 0xff
   86ea0:	12 bf ff d2 	bne  86de8 <c2_metadata+0x54>
   86ea4:	b8 10 20 00 	clr  %i4
   86ea8:	c2 0f bf f9 	ldub  [ %fp + -7 ], %g1
   86eac:	80 a0 60 d8 	cmp  %g1, 0xd8
   86eb0:	12 bf ff cf 	bne  86dec <c2_metadata+0x58>
   86eb4:	03 00 01 13 	sethi  %hi(0x44c00), %g1
   86eb8:	a8 07 7f fe 	add  %i5, -2, %l4
   86ebc:	80 a5 20 03 	cmp  %l4, 3
   86ec0:	08 bf ff ca 	bleu  86de8 <c2_metadata+0x54>
   86ec4:	23 00 00 3f 	sethi  %hi(0xfc00), %l1
   86ec8:	25 00 00 99 	sethi  %hi(0x26400), %l2
   86ecc:	a6 14 63 fe 	or  %l1, 0x3fe, %l3
   86ed0:	b8 10 20 02 	mov  2, %i4
   86ed4:	a4 14 a3 00 	or  %l2, 0x300, %l2
   86ed8:	a2 14 63 fc 	or  %l1, 0x3fc, %l1
   86edc:	92 10 20 04 	mov  4, %o1
   86ee0:	9f c4 00 00 	call  %l0
   86ee4:	90 10 00 19 	mov  %i1, %o0
   86ee8:	80 a2 20 00 	cmp  %o0, 0
   86eec:	12 bf ff be 	bne  86de4 <c2_metadata+0x50>
   86ef0:	c2 0f bf f8 	ldub  [ %fp + -8 ], %g1
   86ef4:	80 a0 60 ff 	cmp  %g1, 0xff
   86ef8:	12 bf ff bb 	bne  86de4 <c2_metadata+0x50>
   86efc:	f4 0f bf f9 	ldub  [ %fp + -7 ], %i2
   86f00:	82 06 a0 30 	add  %i2, 0x30, %g1
   86f04:	82 08 60 ff 	and  %g1, 0xff, %g1
   86f08:	80 a0 60 0a 	cmp  %g1, 0xa
   86f0c:	08 bf ff b6 	bleu  86de4 <c2_metadata+0x50>
   86f10:	b4 0e a0 ff 	and  %i2, 0xff, %i2
   86f14:	80 a6 a0 ff 	cmp  %i2, 0xff
   86f18:	02 bf ff b3 	be  86de4 <c2_metadata+0x50>
   86f1c:	80 a6 a0 01 	cmp  %i2, 1
   86f20:	08 bf ff b1 	bleu  86de4 <c2_metadata+0x50>
   86f24:	d0 17 bf fa 	lduh  [ %fp + -6 ], %o0
   86f28:	80 a2 20 01 	cmp  %o0, 1
   86f2c:	08 bf ff ae 	bleu  86de4 <c2_metadata+0x50>
   86f30:	a8 05 3f fe 	add  %l4, -2, %l4
   86f34:	80 a2 00 14 	cmp  %o0, %l4
   86f38:	18 bf ff ab 	bgu  86de4 <c2_metadata+0x50>
   86f3c:	9e 24 c0 1c 	sub  %l3, %i4, %o7
   86f40:	80 a2 00 0f 	cmp  %o0, %o7
   86f44:	18 bf ff a8 	bgu  86de4 <c2_metadata+0x50>
   86f48:	9e 02 20 02 	add  %o0, 2, %o7
   86f4c:	80 a2 20 0a 	cmp  %o0, 0xa
   86f50:	12 80 00 25 	bne  86fe4 <c2_metadata+0x250>
   86f54:	b8 07 00 0f 	add  %i4, %o7, %i4
   86f58:	80 a6 a0 ef 	cmp  %i2, 0xef
   86f5c:	12 80 00 23 	bne  86fe8 <c2_metadata+0x254>
   86f60:	80 a2 20 02 	cmp  %o0, 2
   86f64:	92 10 20 08 	mov  8, %o1
   86f68:	03 00 00 97 	sethi  %hi(0x25c00), %g1
   86f6c:	82 10 60 40 	or  %g1, 0x40, %g1	! 25c40 <c2_metadata-0x61154>
   86f70:	9f c0 40 00 	call  %g1
   86f74:	90 10 00 19 	mov  %i1, %o0
   86f78:	80 a2 20 00 	cmp  %o0, 0
   86f7c:	12 bf ff 9a 	bne  86de4 <c2_metadata+0x50>
   86f80:	03 00 02 21 	sethi  %hi(0x88400), %g1
   86f84:	82 10 62 40 	or  %g1, 0x240, %g1	! 88640 <magic.0>
   86f88:	de 0e 40 08 	ldub  [ %i1 + %o0 ], %o7
   86f8c:	f4 08 40 08 	ldub  [ %g1 + %o0 ], %i2
   86f90:	80 a3 c0 1a 	cmp  %o7, %i2
   86f94:	22 80 00 0f 	be,a   86fd0 <c2_metadata+0x23c>
   86f98:	90 02 20 01 	inc  %o0
   86f9c:	80 a7 40 1c 	cmp  %i5, %i4
   86fa0:	0a bf ff 91 	bcs  86de4 <c2_metadata+0x50>
   86fa4:	b6 06 e0 01 	inc  %i3
   86fa8:	80 a6 e0 40 	cmp  %i3, 0x40
   86fac:	02 bf ff 8e 	be  86de4 <c2_metadata+0x50>
   86fb0:	80 a4 40 1c 	cmp  %l1, %i4
   86fb4:	0a bf ff 8c 	bcs  86de4 <c2_metadata+0x50>
   86fb8:	a8 27 40 1c 	sub  %i5, %i4, %l4
   86fbc:	80 a5 20 03 	cmp  %l4, 3
   86fc0:	18 bf ff c8 	bgu  86ee0 <c2_metadata+0x14c>
   86fc4:	92 10 20 04 	mov  4, %o1
   86fc8:	10 bf ff 88 	b  86de8 <c2_metadata+0x54>
   86fcc:	b8 10 20 00 	clr  %i4
   86fd0:	80 a2 20 08 	cmp  %o0, 8
   86fd4:	32 bf ff ee 	bne,a   86f8c <c2_metadata+0x1f8>
   86fd8:	de 0e 40 08 	ldub  [ %i1 + %o0 ], %o7
   86fdc:	10 bf ff 83 	b  86de8 <c2_metadata+0x54>
   86fe0:	b8 10 20 01 	mov  1, %i4
   86fe4:	80 a2 20 02 	cmp  %o0, 2
   86fe8:	02 bf ff ee 	be  86fa0 <c2_metadata+0x20c>
   86fec:	80 a7 40 1c 	cmp  %i5, %i4
   86ff0:	9f c4 80 00 	call  %l2
   86ff4:	90 02 3f fe 	add  %o0, -2, %o0
   86ff8:	80 a2 20 00 	cmp  %o0, 0
   86ffc:	02 bf ff e9 	be  86fa0 <c2_metadata+0x20c>
   87000:	80 a7 40 1c 	cmp  %i5, %i4
   87004:	10 bf ff 79 	b  86de8 <c2_metadata+0x54>
   87008:	b8 10 20 00 	clr  %i4

0008700c <c2_playback_open>:
   8700c:	9d e3 bf a0 	save  %sp, -96, %sp
   87010:	40 00 01 84 	call  87620 <c2_core>
   87014:	90 10 20 06 	mov  6, %o0
   87018:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   8701c:	82 10 60 d0 	or  %g1, 0xd0, %g1	! 17ef8d0 <c2_payload_end+0x176721c>
   87020:	fa 00 40 00 	ld  [ %g1 ], %i5
   87024:	ba 0f 7f fc 	and  %i5, -4, %i5
   87028:	fa 20 40 00 	st  %i5, [ %g1 ]
   8702c:	80 a6 20 24 	cmp  %i0, 0x24
   87030:	32 80 00 17 	bne,a   8708c <c2_playback_open+0x80>
   87034:	90 10 00 18 	mov  %i0, %o0
   87038:	3b 00 5f 76 	sethi  %hi(0x17dd800), %i5
   8703c:	b8 17 60 2c 	or  %i5, 0x2c, %i4	! 17dd82c <c2_payload_end+0x1755178>
   87040:	f8 07 00 00 	ld  [ %i4 ], %i4
   87044:	80 a7 20 00 	cmp  %i4, 0
   87048:	22 80 00 11 	be,a   8708c <c2_playback_open+0x80>
   8704c:	90 10 00 18 	mov  %i0, %o0
   87050:	39 00 5f 75 	sethi  %hi(0x17dd400), %i4
   87054:	b8 17 23 cc 	or  %i4, 0x3cc, %i4	! 17dd7cc <c2_payload_end+0x1755118>
   87058:	f8 07 00 00 	ld  [ %i4 ], %i4
   8705c:	80 a7 20 00 	cmp  %i4, 0
   87060:	02 80 00 0b 	be  8708c <c2_playback_open+0x80>
   87064:	90 10 00 18 	mov  %i0, %o0
   87068:	ba 17 61 7c 	or  %i5, 0x17c, %i5
   8706c:	fa 07 40 00 	ld  [ %i5 ], %i5
   87070:	80 a7 60 01 	cmp  %i5, 1
   87074:	12 80 00 07 	bne  87090 <c2_playback_open+0x84>
   87078:	94 10 00 1a 	mov  %i2, %o2
   8707c:	fa 00 40 00 	ld  [ %g1 ], %i5
   87080:	ba 17 60 01 	or  %i5, 1, %i5
   87084:	fa 20 40 00 	st  %i5, [ %g1 ]
   87088:	90 10 00 18 	mov  %i0, %o0
   8708c:	94 10 00 1a 	mov  %i2, %o2
   87090:	03 00 01 1f 	sethi  %hi(0x47c00), %g1
   87094:	82 10 60 f4 	or  %g1, 0xf4, %g1	! 47cf4 <c2_metadata-0x3f0a0>
   87098:	9f c0 40 00 	call  %g1
   8709c:	92 10 00 19 	mov  %i1, %o1
   870a0:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   870a4:	82 10 60 d0 	or  %g1, 0xd0, %g1	! 17ef8d0 <c2_payload_end+0x176721c>
   870a8:	fa 00 40 00 	ld  [ %g1 ], %i5
   870ac:	ba 0f 7f fe 	and  %i5, -2, %i5
   870b0:	fa 20 40 00 	st  %i5, [ %g1 ]
   870b4:	80 a2 20 00 	cmp  %o0, 0
   870b8:	12 80 00 05 	bne  870cc <c2_playback_open+0xc0>
   870bc:	b0 10 00 08 	mov  %o0, %i0
   870c0:	fa 00 40 00 	ld  [ %g1 ], %i5
   870c4:	ba 0f 7f fd 	and  %i5, -3, %i5
   870c8:	fa 20 40 00 	st  %i5, [ %g1 ]
   870cc:	81 c7 e0 08 	ret 
   870d0:	81 e8 00 00 	restore 

000870d4 <c2_playback_close>:
   870d4:	9d e3 bf a0 	save  %sp, -96, %sp
   870d8:	03 00 01 22 	sethi  %hi(0x48800), %g1
   870dc:	82 10 63 94 	or  %g1, 0x394, %g1	! 48b94 <c2_metadata-0x3e200>
   870e0:	9f c0 40 00 	call  %g1
   870e4:	90 10 00 18 	mov  %i0, %o0
   870e8:	80 a6 20 24 	cmp  %i0, 0x24
   870ec:	12 80 00 13 	bne  87138 <c2_playback_close+0x64>
   870f0:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   870f4:	03 00 5f 8c 	sethi  %hi(0x17e3000), %g1
   870f8:	ba 10 60 3d 	or  %g1, 0x3d, %i5	! 17e303d <c2_payload_end+0x175a989>
   870fc:	f8 0f 40 00 	ldub  [ %i5 ], %i4
   87100:	80 a7 20 ee 	cmp  %i4, 0xee
   87104:	22 80 00 0d 	be,a   87138 <c2_playback_close+0x64>
   87108:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   8710c:	fa 0f 40 00 	ldub  [ %i5 ], %i5
   87110:	80 a7 60 ff 	cmp  %i5, 0xff
   87114:	02 80 00 08 	be  87134 <c2_playback_close+0x60>
   87118:	82 10 60 60 	or  %g1, 0x60, %g1
   8711c:	c2 10 40 00 	lduh  [ %g1 ], %g1
   87120:	83 28 60 10 	sll  %g1, 0x10, %g1
   87124:	83 30 60 10 	srl  %g1, 0x10, %g1
   87128:	80 a0 60 04 	cmp  %g1, 4
   8712c:	12 80 00 07 	bne  87148 <c2_playback_close+0x74>
   87130:	01 00 00 00 	nop 
   87134:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   87138:	82 10 60 d0 	or  %g1, 0xd0, %g1	! 17ef8d0 <c2_payload_end+0x176721c>
   8713c:	fa 00 40 00 	ld  [ %g1 ], %i5
   87140:	ba 0f 7f fd 	and  %i5, -3, %i5
   87144:	fa 20 40 00 	st  %i5, [ %g1 ]
   87148:	81 c7 e0 08 	ret 
   8714c:	91 e8 00 08 	restore  %g0, %o0, %o0

00087150 <c2_idle>:
   87150:	9d e3 bf a0 	save  %sp, -96, %sp
   87154:	40 00 00 fc 	call  87544 <c2_context>
   87158:	01 00 00 00 	nop 
   8715c:	80 a2 20 00 	cmp  %o0, 0
   87160:	02 80 00 05 	be  87174 <c2_idle+0x24>
   87164:	92 10 00 19 	mov  %i1, %o1
   87168:	40 00 01 2e 	call  87620 <c2_core>
   8716c:	90 10 20 07 	mov  7, %o0
   87170:	92 10 00 19 	mov  %i1, %o1
   87174:	03 00 02 71 	sethi  %hi(0x9c400), %g1
   87178:	82 10 62 f8 	or  %g1, 0x2f8, %g1	! 9c6f8 <c2_payload_end+0x14044>
   8717c:	9f c0 40 00 	call  %g1
   87180:	90 10 00 18 	mov  %i0, %o0
   87184:	40 00 01 3c 	call  87674 <c2_load_tick>
   87188:	b0 10 00 08 	mov  %o0, %i0
   8718c:	81 c7 e0 08 	ret 
   87190:	81 e8 00 00 	restore 

00087194 <c2_display>:
   87194:	9d e3 bf a0 	save  %sp, -96, %sp
   87198:	40 00 00 eb 	call  87544 <c2_context>
   8719c:	01 00 00 00 	nop 
   871a0:	80 a2 20 00 	cmp  %o0, 0
   871a4:	02 80 00 05 	be  871b8 <c2_display+0x24>
   871a8:	92 10 00 19 	mov  %i1, %o1
   871ac:	40 00 01 1d 	call  87620 <c2_core>
   871b0:	90 10 20 07 	mov  7, %o0
   871b4:	92 10 00 19 	mov  %i1, %o1
   871b8:	03 00 02 70 	sethi  %hi(0x9c000), %g1
   871bc:	82 10 63 38 	or  %g1, 0x338, %g1	! 9c338 <c2_payload_end+0x13c84>
   871c0:	9f c0 40 00 	call  %g1
   871c4:	90 10 00 18 	mov  %i0, %o0
   871c8:	81 c7 e0 08 	ret 
   871cc:	91 e8 00 08 	restore  %g0, %o0, %o0

000871d0 <c2_receive>:
   871d0:	9d e3 bf a0 	save  %sp, -96, %sp
   871d4:	03 00 00 a4 	sethi  %hi(0x29000), %g1
   871d8:	82 10 63 68 	or  %g1, 0x368, %g1	! 29368 <c2_metadata-0x5da2c>
   871dc:	9f c0 40 00 	call  %g1
   871e0:	90 10 00 18 	mov  %i0, %o0
   871e4:	b0 92 20 00 	orcc  %o0, 0, %i0
   871e8:	02 80 00 09 	be  8720c <c2_receive+0x3c>
   871ec:	01 00 00 00 	nop 
   871f0:	40 00 00 d5 	call  87544 <c2_context>
   871f4:	01 00 00 00 	nop 
   871f8:	80 a2 20 00 	cmp  %o0, 0
   871fc:	02 80 00 04 	be  8720c <c2_receive+0x3c>
   87200:	01 00 00 00 	nop 
   87204:	40 00 01 07 	call  87620 <c2_core>
   87208:	90 10 20 07 	mov  7, %o0	! 7 <c2_metadata-0x86d8d>
   8720c:	81 c7 e0 08 	ret 
   87210:	81 e8 00 00 	restore 

00087214 <c2_key>:
   87214:	9d e3 bf a0 	save  %sp, -96, %sp
   87218:	40 00 00 cb 	call  87544 <c2_context>
   8721c:	01 00 00 00 	nop 
   87220:	80 a2 20 00 	cmp  %o0, 0
   87224:	12 80 00 10 	bne  87264 <c2_key+0x50>
   87228:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   8722c:	40 00 00 c6 	call  87544 <c2_context>
   87230:	01 00 00 00 	nop 
   87234:	80 a2 20 00 	cmp  %o0, 0
   87238:	02 80 00 05 	be  8724c <c2_key+0x38>
   8723c:	92 10 00 19 	mov  %i1, %o1
   87240:	40 00 00 f8 	call  87620 <c2_core>
   87244:	90 10 20 06 	mov  6, %o0
   87248:	92 10 00 19 	mov  %i1, %o1
   8724c:	03 00 02 db 	sethi  %hi(0xb6c00), %g1
   87250:	82 10 63 60 	or  %g1, 0x360, %g1	! b6f60 <c2_payload_end+0x2e8ac>
   87254:	9f c0 40 00 	call  %g1
   87258:	90 10 00 18 	mov  %i0, %o0
   8725c:	81 c7 e0 08 	ret 
   87260:	91 e8 00 08 	restore  %g0, %o0, %o0
   87264:	82 10 60 d0 	or  %g1, 0xd0, %g1
   87268:	c2 00 40 00 	ld  [ %g1 ], %g1
   8726c:	80 88 60 08 	btst  8, %g1
   87270:	02 bf ff ef 	be  8722c <c2_key+0x18>
   87274:	82 0e 20 ff 	and  %i0, 0xff, %g1
   87278:	80 a0 60 0a 	cmp  %g1, 0xa
   8727c:	12 80 00 06 	bne  87294 <c2_key+0x80>
   87280:	80 a0 60 00 	cmp  %g1, 0
   87284:	40 00 00 e7 	call  87620 <c2_core>
   87288:	90 10 20 03 	mov  3, %o0
   8728c:	81 c7 e0 08 	ret 
   87290:	81 e8 00 00 	restore 
   87294:	12 bf ff e6 	bne  8722c <c2_key+0x18>
   87298:	01 00 00 00 	nop 
   8729c:	40 00 00 e1 	call  87620 <c2_core>
   872a0:	90 10 20 04 	mov  4, %o0	! 4 <c2_metadata-0x86d90>
   872a4:	80 a2 20 00 	cmp  %o0, 0
   872a8:	02 bf ff e1 	be  8722c <c2_key+0x18>
   872ac:	01 00 00 00 	nop 
   872b0:	81 c7 e0 08 	ret 
   872b4:	81 e8 00 00 	restore 

000872b8 <be32>:
   872b8:	c2 0a 00 00 	ldub  [ %o0 ], %g1
   872bc:	83 28 60 18 	sll  %g1, 0x18, %g1
   872c0:	da 0a 20 01 	ldub  [ %o0 + 1 ], %o5
   872c4:	9b 2b 60 10 	sll  %o5, 0x10, %o5
   872c8:	9a 13 40 01 	or  %o5, %g1, %o5
   872cc:	c2 0a 20 02 	ldub  [ %o0 + 2 ], %g1
   872d0:	d0 0a 20 03 	ldub  [ %o0 + 3 ], %o0
   872d4:	83 28 60 08 	sll  %g1, 8, %g1
   872d8:	82 10 40 0d 	or  %g1, %o5, %g1
   872dc:	81 c3 e0 08 	retl 
   872e0:	90 12 00 01 	or  %o0, %g1, %o0

000872e4 <fail>:
   872e4:	9d e3 bf a0 	save  %sp, -96, %sp
   872e8:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   872ec:	82 10 60 d0 	or  %g1, 0xd0, %g1	! 17ef8d0 <c2_payload_end+0x176721c>
   872f0:	fa 00 40 00 	ld  [ %g1 ], %i5
   872f4:	80 a7 60 1f 	cmp  %i5, 0x1f
   872f8:	28 80 00 0a 	bleu,a   87320 <fail+0x3c>
   872fc:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   87300:	c2 00 40 00 	ld  [ %g1 ], %g1
   87304:	82 08 7f e0 	and  %g1, -32, %g1
   87308:	d0 00 60 d0 	ld  [ %g1 + 0xd0 ], %o0
   8730c:	03 00 03 62 	sethi  %hi(0xd8800), %g1
   87310:	82 10 62 d8 	or  %g1, 0x2d8, %g1	! d8ad8 <c2_payload_end+0x50424>
   87314:	9f c0 40 00 	call  %g1
   87318:	01 00 00 00 	nop 
   8731c:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   87320:	82 10 60 d0 	or  %g1, 0xd0, %g1	! 17ef8d0 <c2_payload_end+0x176721c>
   87324:	fa 00 40 00 	ld  [ %g1 ], %i5
   87328:	ba 0f 60 1f 	and  %i5, 0x1f, %i5
   8732c:	fa 20 40 00 	st  %i5, [ %g1 ]
   87330:	fa 00 40 00 	ld  [ %g1 ], %i5
   87334:	ba 0f 7f e5 	and  %i5, -27, %i5
   87338:	ba 17 60 10 	or  %i5, 0x10, %i5
   8733c:	fa 20 40 00 	st  %i5, [ %g1 ]
   87340:	81 c7 e0 08 	ret 
   87344:	81 e8 00 00 	restore 

00087348 <c2_crc>:
   87348:	1b 3b 6e 20 	sethi  %hi(0xedb88000), %o5
   8734c:	82 10 20 00 	clr  %g1
   87350:	9a 13 63 20 	or  %o5, 0x320, %o5
   87354:	80 a2 80 01 	cmp  %o2, %g1
   87358:	32 80 00 04 	bne,a   87368 <c2_crc+0x20>
   8735c:	d8 0a 40 01 	ldub  [ %o1 + %g1 ], %o4
   87360:	81 c3 e0 08 	retl 
   87364:	01 00 00 00 	nop 
   87368:	90 1a 00 0c 	xor  %o0, %o4, %o0
   8736c:	98 10 20 08 	mov  8, %o4
   87370:	97 32 20 01 	srl  %o0, 1, %o3
   87374:	98 83 3f ff 	addcc  %o4, -1, %o4
   87378:	90 0a 20 01 	and  %o0, 1, %o0
   8737c:	90 20 00 08 	neg  %o0
   87380:	90 0a 00 0d 	and  %o0, %o5, %o0
   87384:	12 bf ff fb 	bne  87370 <c2_crc+0x28>
   87388:	90 1a c0 08 	xor  %o3, %o0, %o0
   8738c:	10 bf ff f2 	b  87354 <c2_crc+0xc>
   87390:	82 00 60 01 	inc  %g1

00087394 <header>:
   87394:	9d e3 bf a0 	save  %sp, -96, %sp
   87398:	3b 00 02 21 	sethi  %hi(0x88400), %i5
   8739c:	82 10 20 00 	clr  %g1
   873a0:	ba 17 62 48 	or  %i5, 0x248, %i5
   873a4:	f6 0e 40 01 	ldub  [ %i1 + %g1 ], %i3
   873a8:	f8 0f 40 01 	ldub  [ %i5 + %g1 ], %i4
   873ac:	80 a6 c0 1c 	cmp  %i3, %i4
   873b0:	02 80 00 04 	be  873c0 <header+0x2c>
   873b4:	82 00 60 01 	inc  %g1
   873b8:	81 c7 e0 08 	ret 
   873bc:	91 e8 20 00 	restore  %g0, 0, %o0
   873c0:	80 a0 60 08 	cmp  %g1, 8
   873c4:	32 bf ff f9 	bne,a   873a8 <header+0x14>
   873c8:	f6 0e 40 01 	ldub  [ %i1 + %g1 ], %i3
   873cc:	3b 00 02 21 	sethi  %hi(0x88400), %i5
   873d0:	82 10 20 00 	clr  %g1
   873d4:	b8 06 60 08 	add  %i1, 8, %i4
   873d8:	ba 17 62 68 	or  %i5, 0x268, %i5
   873dc:	f4 0f 00 01 	ldub  [ %i4 + %g1 ], %i2
   873e0:	f6 0f 40 01 	ldub  [ %i5 + %g1 ], %i3
   873e4:	80 a6 80 1b 	cmp  %i2, %i3
   873e8:	12 bf ff f4 	bne  873b8 <header+0x24>
   873ec:	82 00 60 01 	inc  %g1
   873f0:	80 a0 60 20 	cmp  %g1, 0x20
   873f4:	32 bf ff fb 	bne,a   873e0 <header+0x4c>
   873f8:	f4 0f 00 01 	ldub  [ %i4 + %g1 ], %i2
   873fc:	7f ff ff af 	call  872b8 <be32>
   87400:	90 06 60 28 	add  %i1, 0x28, %o0
   87404:	80 a2 20 01 	cmp  %o0, 1
   87408:	12 bf ff ec 	bne  873b8 <header+0x24>
   8740c:	01 00 00 00 	nop 
   87410:	7f ff ff aa 	call  872b8 <be32>
   87414:	90 06 60 2c 	add  %i1, 0x2c, %o0
   87418:	80 a2 20 50 	cmp  %o0, 0x50
   8741c:	12 bf ff e7 	bne  873b8 <header+0x24>
   87420:	01 00 00 00 	nop 
   87424:	7f ff ff a5 	call  872b8 <be32>
   87428:	90 06 60 4c 	add  %i1, 0x4c, %o0
   8742c:	80 a2 20 00 	cmp  %o0, 0
   87430:	12 bf ff e2 	bne  873b8 <header+0x24>
   87434:	01 00 00 00 	nop 
   87438:	7f ff ff a0 	call  872b8 <be32>
   8743c:	90 06 60 40 	add  %i1, 0x40, %o0
   87440:	e0 06 20 ac 	ld  [ %i0 + 0xac ], %l0
   87444:	80 a2 00 10 	cmp  %o0, %l0
   87448:	12 bf ff dc 	bne  873b8 <header+0x24>
   8744c:	01 00 00 00 	nop 
   87450:	7f ff ff 9a 	call  872b8 <be32>
   87454:	90 06 60 48 	add  %i1, 0x48, %o0
   87458:	94 10 20 48 	mov  0x48, %o2
   8745c:	ba 10 00 08 	mov  %o0, %i5
   87460:	92 10 00 19 	mov  %i1, %o1
   87464:	7f ff ff b9 	call  87348 <c2_crc>
   87468:	90 10 3f ff 	mov  -1, %o0
   8746c:	82 38 00 08 	xnor  %g0, %o0, %g1
   87470:	80 a7 40 01 	cmp  %i5, %g1
   87474:	12 bf ff d1 	bne  873b8 <header+0x24>
   87478:	01 00 00 00 	nop 
   8747c:	7f ff ff 8f 	call  872b8 <be32>
   87480:	90 06 60 30 	add  %i1, 0x30, %o0
   87484:	b8 10 00 08 	mov  %o0, %i4
   87488:	d0 26 20 bc 	st  %o0, [ %i0 + 0xbc ]
   8748c:	7f ff ff 8b 	call  872b8 <be32>
   87490:	90 06 60 34 	add  %i1, 0x34, %o0
   87494:	d0 26 20 b8 	st  %o0, [ %i0 + 0xb8 ]
   87498:	b6 10 00 08 	mov  %o0, %i3
   8749c:	7f ff ff 87 	call  872b8 <be32>
   874a0:	90 06 60 38 	add  %i1, 0x38, %o0
   874a4:	d0 26 20 c0 	st  %o0, [ %i0 + 0xc0 ]
   874a8:	b4 10 00 08 	mov  %o0, %i2
   874ac:	7f ff ff 83 	call  872b8 <be32>
   874b0:	90 06 60 3c 	add  %i1, 0x3c, %o0
   874b4:	d0 26 20 c4 	st  %o0, [ %i0 + 0xc4 ]
   874b8:	ba 10 00 08 	mov  %o0, %i5
   874bc:	7f ff ff 7f 	call  872b8 <be32>
   874c0:	90 06 60 44 	add  %i1, 0x44, %o0
   874c4:	b2 07 3f ff 	add  %i4, -1, %i1
   874c8:	03 00 00 07 	sethi  %hi(0x1c00), %g1
   874cc:	82 10 63 ff 	or  %g1, 0x3ff, %g1	! 1fff <c2_metadata-0x84d95>
   874d0:	80 a6 40 01 	cmp  %i1, %g1
   874d4:	18 bf ff b9 	bgu  873b8 <header+0x24>
   874d8:	d0 26 20 c8 	st  %o0, [ %i0 + 0xc8 ]
   874dc:	80 a6 c0 1c 	cmp  %i3, %i4
   874e0:	0a bf ff b6 	bcs  873b8 <header+0x24>
   874e4:	03 00 00 14 	sethi  %hi(0x5000), %g1
   874e8:	80 a0 40 1b 	cmp  %g1, %i3
   874ec:	0a bf ff b3 	bcs  873b8 <header+0x24>
   874f0:	80 a7 00 1a 	cmp  %i4, %i2
   874f4:	08 bf ff b1 	bleu  873b8 <header+0x24>
   874f8:	b6 17 00 1b 	or  %i4, %i3, %i3
   874fc:	b4 0e a0 03 	and  %i2, 3, %i2
   87500:	b6 0e e0 07 	and  %i3, 7, %i3
   87504:	80 96 c0 1a 	orcc  %i3, %i2, %g0
   87508:	12 bf ff ac 	bne  873b8 <header+0x24>
   8750c:	80 a7 61 00 	cmp  %i5, 0x100
   87510:	18 80 00 03 	bgu  8751c <header+0x188>
   87514:	82 10 20 01 	mov  1, %g1
   87518:	82 10 20 00 	clr  %g1
   8751c:	80 88 60 01 	btst  1, %g1
   87520:	12 bf ff a6 	bne  873b8 <header+0x24>
   87524:	b8 07 20 50 	add  %i4, 0x50, %i4
   87528:	bb 2f 60 03 	sll  %i5, 3, %i5
   8752c:	ba 07 40 1c 	add  %i5, %i4, %i5
   87530:	ba 1f 40 10 	xor  %i5, %l0, %i5
   87534:	80 a0 00 1d 	cmp  %g0, %i5
   87538:	b0 60 3f ff 	subx  %g0, -1, %i0
   8753c:	81 c7 e0 08 	ret 
   87540:	81 e8 00 00 	restore 

00087544 <c2_context>:
   87544:	03 00 5f 76 	sethi  %hi(0x17dd800), %g1
   87548:	9a 10 60 4c 	or  %g1, 0x4c, %o5	! 17dd84c <c2_payload_end+0x1755198>
   8754c:	da 03 40 00 	ld  [ %o5 ], %o5
   87550:	80 a3 60 01 	cmp  %o5, 1
   87554:	12 80 00 31 	bne  87618 <c2_context+0xd4>
   87558:	90 10 20 00 	clr  %o0
   8755c:	9a 10 60 2c 	or  %g1, 0x2c, %o5
   87560:	da 03 40 00 	ld  [ %o5 ], %o5
   87564:	80 a3 60 00 	cmp  %o5, 0
   87568:	02 80 00 2c 	be  87618 <c2_context+0xd4>
   8756c:	1b 00 5f 75 	sethi  %hi(0x17dd400), %o5
   87570:	9a 13 63 cc 	or  %o5, 0x3cc, %o5	! 17dd7cc <c2_payload_end+0x1755118>
   87574:	da 03 40 00 	ld  [ %o5 ], %o5
   87578:	80 a3 60 00 	cmp  %o5, 0
   8757c:	02 80 00 27 	be  87618 <c2_context+0xd4>
   87580:	82 10 61 7c 	or  %g1, 0x17c, %g1
   87584:	c2 00 40 00 	ld  [ %g1 ], %g1
   87588:	80 a0 60 01 	cmp  %g1, 1
   8758c:	12 80 00 23 	bne  87618 <c2_context+0xd4>
   87590:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   87594:	82 10 60 b0 	or  %g1, 0xb0, %g1	! 17ef8b0 <c2_payload_end+0x17671fc>
   87598:	c2 00 40 00 	ld  [ %g1 ], %g1
   8759c:	80 a0 60 00 	cmp  %g1, 0
   875a0:	12 80 00 1e 	bne  87618 <c2_context+0xd4>
   875a4:	03 00 5f c1 	sethi  %hi(0x17f0400), %g1
   875a8:	9a 10 63 c8 	or  %g1, 0x3c8, %o5	! 17f07c8 <c2_payload_end+0x1768114>
   875ac:	da 0b 40 00 	ldub  [ %o5 ], %o5
   875b0:	80 a3 60 00 	cmp  %o5, 0
   875b4:	12 80 00 19 	bne  87618 <c2_context+0xd4>
   875b8:	9a 10 63 8b 	or  %g1, 0x38b, %o5
   875bc:	da 0b 40 00 	ldub  [ %o5 ], %o5
   875c0:	80 a3 60 00 	cmp  %o5, 0
   875c4:	12 80 00 15 	bne  87618 <c2_context+0xd4>
   875c8:	82 10 63 8d 	or  %g1, 0x38d, %g1
   875cc:	c2 08 40 00 	ldub  [ %g1 ], %g1
   875d0:	80 a0 60 00 	cmp  %g1, 0
   875d4:	12 80 00 11 	bne  87618 <c2_context+0xd4>
   875d8:	03 00 5f c2 	sethi  %hi(0x17f0800), %g1
   875dc:	82 10 60 21 	or  %g1, 0x21, %g1	! 17f0821 <c2_payload_end+0x176816d>
   875e0:	c2 08 40 00 	ldub  [ %g1 ], %g1
   875e4:	80 a0 60 00 	cmp  %g1, 0
   875e8:	12 80 00 0c 	bne  87618 <c2_context+0xd4>
   875ec:	03 00 5f b8 	sethi  %hi(0x17ee000), %g1
   875f0:	82 10 61 80 	or  %g1, 0x180, %g1	! 17ee180 <c2_payload_end+0x1765acc>
   875f4:	c2 00 40 00 	ld  [ %g1 ], %g1
   875f8:	80 a0 7f ff 	cmp  %g1, -1
   875fc:	12 80 00 07 	bne  87618 <c2_context+0xd4>
   87600:	03 00 5f 87 	sethi  %hi(0x17e1c00), %g1
   87604:	82 10 60 ec 	or  %g1, 0xec, %g1	! 17e1cec <c2_payload_end+0x1759638>
   87608:	c2 00 40 00 	ld  [ %g1 ], %g1
   8760c:	82 38 00 01 	xnor  %g0, %g1, %g1
   87610:	80 a0 00 01 	cmp  %g0, %g1
   87614:	90 60 3f ff 	subx  %g0, -1, %o0
   87618:	81 c3 e0 08 	retl 
   8761c:	01 00 00 00 	nop 

00087620 <c2_core>:
   87620:	9d e3 bf a0 	save  %sp, -96, %sp
   87624:	3b 00 5f be 	sethi  %hi(0x17ef800), %i5
   87628:	ba 17 60 d0 	or  %i5, 0xd0, %i5	! 17ef8d0 <c2_payload_end+0x176721c>
   8762c:	c2 07 40 00 	ld  [ %i5 ], %g1
   87630:	fa 07 40 00 	ld  [ %i5 ], %i5
   87634:	80 8f 60 08 	btst  8, %i5
   87638:	02 80 00 0d 	be  8766c <c2_core+0x4c>
   8763c:	80 a0 60 1f 	cmp  %g1, 0x1f
   87640:	08 80 00 0b 	bleu  8766c <c2_core+0x4c>
   87644:	92 10 00 18 	mov  %i0, %o1
   87648:	82 08 7f e0 	and  %g1, -32, %g1
   8764c:	11 00 02 21 	sethi  %hi(0x88400), %o0
   87650:	fa 00 60 c0 	ld  [ %g1 + 0xc0 ], %i5
   87654:	ba 07 60 50 	add  %i5, 0x50, %i5
   87658:	82 00 63 28 	add  %g1, 0x328, %g1
   8765c:	9f c0 40 1d 	call  %g1 + %i5
   87660:	90 12 22 50 	or  %o0, 0x250, %o0
   87664:	81 c7 e0 08 	ret 
   87668:	91 e8 00 08 	restore  %g0, %o0, %o0
   8766c:	81 c7 e0 08 	ret 
   87670:	91 e8 20 00 	restore  %g0, 0, %o0

00087674 <c2_load_tick>:
   87674:	9d e3 bc 68 	save  %sp, -920, %sp
   87678:	7f ff ff b3 	call  87544 <c2_context>
   8767c:	01 00 00 00 	nop 
   87680:	80 a2 20 00 	cmp  %o0, 0
   87684:	02 80 00 2d 	be  87738 <c2_load_tick+0xc4>
   87688:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   8768c:	82 10 60 d0 	or  %g1, 0xd0, %g1	! 17ef8d0 <c2_payload_end+0x176721c>
   87690:	fa 00 40 00 	ld  [ %g1 ], %i5
   87694:	80 8f 60 08 	btst  8, %i5
   87698:	fa 00 40 00 	ld  [ %g1 ], %i5
   8769c:	02 80 00 0c 	be  876cc <c2_load_tick+0x58>
   876a0:	80 8f 60 02 	btst  2, %i5
   876a4:	02 80 00 08 	be  876c4 <c2_load_tick+0x50>
   876a8:	b0 10 20 05 	mov  5, %i0
   876ac:	fa 00 40 00 	ld  [ %g1 ], %i5
   876b0:	90 10 20 02 	mov  2, %o0
   876b4:	ba 0f 7f fd 	and  %i5, -3, %i5
   876b8:	fa 20 40 00 	st  %i5, [ %g1 ]
   876bc:	7f ff ff d9 	call  87620 <c2_core>
   876c0:	b0 10 20 05 	mov  5, %i0
   876c4:	7f ff ff d7 	call  87620 <c2_core>
   876c8:	81 e8 00 00 	restore 
   876cc:	02 80 01 21 	be  87b50 <c2_load_tick+0x4dc>
   876d0:	01 00 00 00 	nop 
   876d4:	f8 00 40 00 	ld  [ %g1 ], %i4
   876d8:	b8 8f 20 10 	andcc  %i4, 0x10, %i4
   876dc:	12 80 01 1d 	bne  87b50 <c2_load_tick+0x4dc>
   876e0:	01 00 00 00 	nop 
   876e4:	fa 00 40 00 	ld  [ %g1 ], %i5
   876e8:	80 a7 60 1f 	cmp  %i5, 0x1f
   876ec:	38 80 00 4e 	bgu,a   87824 <c2_load_tick+0x1b0>
   876f0:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   876f4:	fa 00 40 00 	ld  [ %g1 ], %i5
   876f8:	b4 07 bc d8 	add  %fp, -808, %i2
   876fc:	ba 17 60 04 	or  %i5, 4, %i5
   87700:	90 10 00 1a 	mov  %i2, %o0
   87704:	fa 20 40 00 	st  %i5, [ %g1 ]
   87708:	40 00 02 23 	call  87f94 <c2_locate>
   8770c:	01 00 00 00 	nop 
   87710:	80 a2 20 00 	cmp  %o0, 0
   87714:	02 80 00 07 	be  87730 <c2_load_tick+0xbc>
   87718:	92 07 be 00 	add  %fp, -512, %o1
   8771c:	7f ff ff 1e 	call  87394 <header>
   87720:	90 10 00 1a 	mov  %i2, %o0
   87724:	80 a2 20 00 	cmp  %o0, 0
   87728:	12 80 00 06 	bne  87740 <c2_load_tick+0xcc>
   8772c:	82 10 00 1a 	mov  %i2, %g1
   87730:	7f ff fe ed 	call  872e4 <fail>
   87734:	01 00 00 00 	nop 
   87738:	81 c7 e0 08 	ret 
   8773c:	81 e8 00 00 	restore 
   87740:	ba 07 bd 28 	add  %fp, -728, %i5
   87744:	f6 08 61 28 	ldub  [ %g1 + 0x128 ], %i3
   87748:	f6 28 60 d8 	stb  %i3, [ %g1 + 0xd8 ]
   8774c:	82 00 60 01 	inc  %g1
   87750:	80 a0 40 1d 	cmp  %g1, %i5
   87754:	32 bf ff fd 	bne,a   87748 <c2_load_tick+0xd4>
   87758:	f6 08 61 28 	ldub  [ %g1 + 0x128 ], %i3
   8775c:	c2 07 bd 84 	ld  [ %fp + -636 ], %g1
   87760:	fa 07 bd 90 	ld  [ %fp + -624 ], %i5
   87764:	ba 07 60 50 	add  %i5, 0x50, %i5
   87768:	80 a7 40 01 	cmp  %i5, %g1
   8776c:	2a 80 00 02 	bcs,a   87774 <c2_load_tick+0x100>
   87770:	ba 10 00 01 	mov  %g1, %i5
   87774:	03 00 03 62 	sethi  %hi(0xd8800), %g1
   87778:	82 10 62 b4 	or  %g1, 0x2b4, %g1	! d8ab4 <c2_payload_end+0x50400>
   8777c:	9f c0 40 00 	call  %g1
   87780:	90 07 63 47 	add  %i5, 0x347, %o0
   87784:	80 a2 20 00 	cmp  %o0, 0
   87788:	02 bf ff ea 	be  87730 <c2_load_tick+0xbc>
   8778c:	80 8a 20 07 	btst  7, %o0
   87790:	12 80 00 0d 	bne  877c4 <c2_load_tick+0x150>
   87794:	03 00 5f cd 	sethi  %hi(0x17f3400), %g1
   87798:	82 10 60 9f 	or  %g1, 0x9f, %g1	! 17f349f <c2_payload_end+0x176adeb>
   8779c:	80 a0 40 08 	cmp  %g1, %o0
   877a0:	1a 80 00 09 	bcc  877c4 <c2_load_tick+0x150>
   877a4:	82 02 20 1f 	add  %o0, 0x1f, %g1
   877a8:	37 00 5f ea 	sethi  %hi(0x17fa800), %i3
   877ac:	82 08 7f e0 	and  %g1, -32, %g1
   877b0:	b6 16 e1 78 	or  %i3, 0x178, %i3
   877b4:	b6 26 c0 1d 	sub  %i3, %i5, %i3
   877b8:	80 a6 c0 01 	cmp  %i3, %g1
   877bc:	1a 80 00 0a 	bcc  877e4 <c2_load_tick+0x170>
   877c0:	ba 10 20 00 	clr  %i5
   877c4:	3b 00 5f be 	sethi  %hi(0x17ef800), %i5
   877c8:	ba 17 60 d0 	or  %i5, 0xd0, %i5	! 17ef8d0 <c2_payload_end+0x176721c>
   877cc:	c2 07 40 00 	ld  [ %i5 ], %g1
   877d0:	82 08 7f ed 	and  %g1, -19, %g1
   877d4:	82 10 60 10 	or  %g1, 0x10, %g1
   877d8:	c2 27 40 00 	st  %g1, [ %i5 ]
   877dc:	81 c7 e0 08 	ret 
   877e0:	81 e8 00 00 	restore 
   877e4:	f6 0e 80 1d 	ldub  [ %i2 + %i5 ], %i3
   877e8:	f6 28 40 1d 	stb  %i3, [ %g1 + %i5 ]
   877ec:	ba 07 60 01 	inc  %i5
   877f0:	80 a7 63 28 	cmp  %i5, 0x328
   877f4:	32 bf ff fd 	bne,a   877e8 <c2_load_tick+0x174>
   877f8:	f6 0e 80 1d 	ldub  [ %i2 + %i5 ], %i3
   877fc:	c0 20 60 b4 	clr  [ %g1 + 0xb4 ]
   87800:	d0 20 60 d0 	st  %o0, [ %g1 + 0xd0 ]
   87804:	c0 20 60 d4 	clr  [ %g1 + 0xd4 ]
   87808:	37 00 5f be 	sethi  %hi(0x17ef800), %i3
   8780c:	b6 16 e0 d0 	or  %i3, 0xd0, %i3	! 17ef8d0 <c2_payload_end+0x176721c>
   87810:	fa 06 c0 00 	ld  [ %i3 ], %i5
   87814:	ba 0f 60 1f 	and  %i5, 0x1f, %i5
   87818:	82 17 40 01 	or  %i5, %g1, %g1
   8781c:	c2 26 c0 00 	st  %g1, [ %i3 ]
   87820:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   87824:	82 10 60 d0 	or  %g1, 0xd0, %g1	! 17ef8d0 <c2_payload_end+0x176721c>
   87828:	fa 00 40 00 	ld  [ %g1 ], %i5
   8782c:	ba 0f 7f e0 	and  %i5, -32, %i5
   87830:	f6 07 60 b4 	ld  [ %i5 + 0xb4 ], %i3
   87834:	c2 07 60 b0 	ld  [ %i5 + 0xb0 ], %g1
   87838:	b4 10 00 1d 	mov  %i5, %i2
   8783c:	80 a6 c0 01 	cmp  %i3, %g1
   87840:	1a 80 00 23 	bcc  878cc <c2_load_tick+0x258>
   87844:	94 07 61 28 	add  %i5, 0x128, %o2
   87848:	82 06 e0 0a 	add  %i3, 0xa, %g1
   8784c:	83 28 60 02 	sll  %g1, 2, %g1
   87850:	82 07 40 01 	add  %i5, %g1, %g1
   87854:	f8 07 60 ac 	ld  [ %i5 + 0xac ], %i4
   87858:	d2 00 60 04 	ld  [ %g1 + 4 ], %o1
   8785c:	96 10 20 01 	mov  1, %o3
   87860:	03 00 00 80 	sethi  %hi(0x20000), %g1
   87864:	82 10 60 98 	or  %g1, 0x98, %g1	! 20098 <c2_metadata-0x66cfc>
   87868:	9f c0 40 00 	call  %g1
   8786c:	90 10 20 01 	mov  1, %o0
   87870:	80 a2 20 01 	cmp  %o0, 1
   87874:	12 80 00 11 	bne  878b8 <c2_load_tick+0x244>
   87878:	01 00 00 00 	nop 
   8787c:	b7 2e e0 09 	sll  %i3, 9, %i3
   87880:	82 27 00 1b 	sub  %i4, %i3, %g1
   87884:	80 a0 62 00 	cmp  %g1, 0x200
   87888:	38 80 00 02 	bgu,a   87890 <c2_load_tick+0x21c>
   8788c:	82 10 22 00 	mov  0x200, %g1
   87890:	82 00 40 1d 	add  %g1, %i5, %g1
   87894:	b6 06 e3 28 	add  %i3, 0x328, %i3
   87898:	80 a0 40 1d 	cmp  %g1, %i5
   8789c:	32 80 00 09 	bne,a   878c0 <c2_load_tick+0x24c>
   878a0:	f8 0f 61 28 	ldub  [ %i5 + 0x128 ], %i4
   878a4:	c2 06 a0 b4 	ld  [ %i2 + 0xb4 ], %g1
   878a8:	82 00 60 01 	inc  %g1
   878ac:	c2 26 a0 b4 	st  %g1, [ %i2 + 0xb4 ]
   878b0:	81 c7 e0 08 	ret 
   878b4:	81 e8 00 00 	restore 
   878b8:	7f ff fe 8b 	call  872e4 <fail>
   878bc:	81 e8 00 00 	restore 
   878c0:	f8 2f 40 1b 	stb  %i4, [ %i5 + %i3 ]
   878c4:	10 bf ff f5 	b  87898 <c2_load_tick+0x224>
   878c8:	ba 07 60 01 	inc  %i5
   878cc:	82 07 60 d8 	add  %i5, 0xd8, %g1
   878d0:	f4 08 40 00 	ldub  [ %g1 ], %i2
   878d4:	f6 08 62 50 	ldub  [ %g1 + 0x250 ], %i3
   878d8:	80 a6 80 1b 	cmp  %i2, %i3
   878dc:	12 bf ff f7 	bne  878b8 <c2_load_tick+0x244>
   878e0:	01 00 00 00 	nop 
   878e4:	82 00 60 01 	inc  %g1
   878e8:	80 a0 40 0a 	cmp  %g1, %o2
   878ec:	32 bf ff fa 	bne,a   878d4 <c2_load_tick+0x260>
   878f0:	f4 08 40 00 	ldub  [ %g1 ], %i2
   878f4:	92 07 63 28 	add  %i5, 0x328, %o1
   878f8:	7f ff fe a7 	call  87394 <header>
   878fc:	90 10 00 1d 	mov  %i5, %o0
   87900:	80 a2 20 00 	cmp  %o0, 0
   87904:	02 bf ff ed 	be  878b8 <c2_load_tick+0x244>
   87908:	aa 07 63 78 	add  %i5, 0x378, %l5
   8790c:	d4 07 60 ac 	ld  [ %i5 + 0xac ], %o2
   87910:	92 10 00 15 	mov  %l5, %o1
   87914:	94 02 bf b0 	add  %o2, -80, %o2
   87918:	7f ff fe 8c 	call  87348 <c2_crc>
   8791c:	90 10 3f ff 	mov  -1, %o0
   87920:	c2 07 60 c8 	ld  [ %i5 + 0xc8 ], %g1
   87924:	90 38 00 08 	xnor  %g0, %o0, %o0
   87928:	80 a2 00 01 	cmp  %o0, %g1
   8792c:	12 bf ff e3 	bne  878b8 <c2_load_tick+0x244>
   87930:	ae 10 20 00 	clr  %l7
   87934:	c2 07 60 c4 	ld  [ %i5 + 0xc4 ], %g1
   87938:	f2 07 60 bc 	ld  [ %i5 + 0xbc ], %i1
   8793c:	c2 27 bc d0 	st  %g1, [ %fp + -816 ]
   87940:	37 00 3f ff 	sethi  %hi(0xfffc00), %i3
   87944:	82 06 7f fc 	add  %i1, -4, %g1
   87948:	35 00 0f ff 	sethi  %hi(0x3ffc00), %i2
   8794c:	c2 27 bc d4 	st  %g1, [ %fp + -812 ]
   87950:	98 10 20 00 	clr  %o4
   87954:	b6 16 e3 ff 	or  %i3, 0x3ff, %i3
   87958:	23 00 00 08 	sethi  %hi(0x2000), %l1
   8795c:	25 00 00 07 	sethi  %hi(0x1c00), %l2
   87960:	27 00 70 00 	sethi  %hi(0x1c00000), %l3
   87964:	29 00 40 00 	sethi  %hi(0x1000000), %l4
   87968:	b4 16 a3 ff 	or  %i2, 0x3ff, %i2
   8796c:	c2 07 bc d0 	ld  [ %fp + -816 ], %g1
   87970:	80 a5 c0 01 	cmp  %l7, %g1
   87974:	32 80 00 1d 	bne,a   879e8 <c2_load_tick+0x374>
   87978:	d8 27 bc c8 	st  %o4, [ %fp + -824 ]
   8797c:	33 00 3f ff 	sethi  %hi(0xfffc00), %i1
   87980:	21 3f f0 00 	sethi  %hi(0xffc00000), %l0
   87984:	b2 16 63 ff 	or  %i1, 0x3ff, %i1
   87988:	f6 07 60 c4 	ld  [ %i5 + 0xc4 ], %i3
   8798c:	80 a7 00 1b 	cmp  %i4, %i3
   87990:	0a 80 00 54 	bcs  87ae0 <c2_load_tick+0x46c>
   87994:	c2 07 60 bc 	ld  [ %i5 + 0xbc ], %g1
   87998:	f8 07 60 b8 	ld  [ %i5 + 0xb8 ], %i4
   8799c:	80 a0 40 1c 	cmp  %g1, %i4
   879a0:	0a 80 00 69 	bcs  87b44 <c2_load_tick+0x4d0>
   879a4:	b8 07 40 01 	add  %i5, %g1, %i4
   879a8:	3b 00 00 47 	sethi  %hi(0x11c00), %i5
   879ac:	82 17 62 30 	or  %i5, 0x230, %g1	! 11e30 <c2_metadata-0x74f64>
   879b0:	9f c0 40 00 	call  %g1
   879b4:	ba 17 62 08 	or  %i5, 0x208, %i5
   879b8:	9f c7 40 00 	call  %i5
   879bc:	01 00 00 00 	nop 
   879c0:	3b 00 5f be 	sethi  %hi(0x17ef800), %i5
   879c4:	ba 17 60 d0 	or  %i5, 0xd0, %i5	! 17ef8d0 <c2_payload_end+0x176721c>
   879c8:	c2 07 40 00 	ld  [ %i5 ], %g1
   879cc:	82 08 7f f5 	and  %g1, -11, %g1
   879d0:	82 10 60 08 	or  %g1, 8, %g1
   879d4:	90 10 20 01 	mov  1, %o0
   879d8:	c2 27 40 00 	st  %g1, [ %i5 ]
   879dc:	7f ff ff 11 	call  87620 <c2_core>
   879e0:	b0 10 20 02 	mov  2, %i0
   879e4:	30 bf ff 38 	b,a   876c4 <c2_load_tick+0x50>
   879e8:	ad 2d e0 03 	sll  %l7, 3, %l6
   879ec:	ac 05 80 19 	add  %l6, %i1, %l6
   879f0:	ac 05 40 16 	add  %l5, %l6, %l6
   879f4:	7f ff fe 31 	call  872b8 <be32>
   879f8:	90 10 00 16 	mov  %l6, %o0
   879fc:	d0 27 bc cc 	st  %o0, [ %fp + -820 ]
   87a00:	b0 0a 00 1b 	and  %o0, %i3, %i0
   87a04:	a1 32 20 18 	srl  %o0, 0x18, %l0
   87a08:	7f ff fe 2c 	call  872b8 <be32>
   87a0c:	90 05 a0 04 	add  %l6, 4, %o0
   87a10:	80 a5 e0 00 	cmp  %l7, 0
   87a14:	ac 10 00 08 	mov  %o0, %l6
   87a18:	02 80 00 06 	be  87a30 <c2_load_tick+0x3bc>
   87a1c:	d6 07 bc cc 	ld  [ %fp + -820 ], %o3
   87a20:	d8 07 bc c8 	ld  [ %fp + -824 ], %o4
   87a24:	80 a3 00 18 	cmp  %o4, %i0
   87a28:	1a bf ff a4 	bcc  878b8 <c2_load_tick+0x244>
   87a2c:	01 00 00 00 	nop 
   87a30:	80 8a e0 03 	btst  3, %o3
   87a34:	12 bf ff a1 	bne  878b8 <c2_load_tick+0x244>
   87a38:	01 00 00 00 	nop 
   87a3c:	c2 07 bc d4 	ld  [ %fp + -812 ], %g1
   87a40:	80 a6 00 01 	cmp  %i0, %g1
   87a44:	18 bf ff 9d 	bgu  878b8 <c2_load_tick+0x244>
   87a48:	01 00 00 00 	nop 
   87a4c:	de 07 60 b8 	ld  [ %i5 + 0xb8 ], %o7
   87a50:	80 a5 80 0f 	cmp  %l6, %o7
   87a54:	1a bf ff 99 	bcc  878b8 <c2_load_tick+0x244>
   87a58:	01 00 00 00 	nop 
   87a5c:	7f ff fe 17 	call  872b8 <be32>
   87a60:	90 05 40 18 	add  %l5, %i0, %o0
   87a64:	80 a4 20 03 	cmp  %l0, 3
   87a68:	12 80 00 07 	bne  87a84 <c2_load_tick+0x410>
   87a6c:	80 a4 20 09 	cmp  %l0, 9
   87a70:	80 a5 80 08 	cmp  %l6, %o0
   87a74:	12 bf ff 91 	bne  878b8 <c2_load_tick+0x244>
   87a78:	ae 05 e0 01 	inc  %l7
   87a7c:	10 bf ff bc 	b  8796c <c2_load_tick+0x2f8>
   87a80:	98 10 00 18 	mov  %i0, %o4
   87a84:	12 80 00 0d 	bne  87ab8 <c2_load_tick+0x444>
   87a88:	80 a4 20 0c 	cmp  %l0, 0xc
   87a8c:	83 32 20 1e 	srl  %o0, 0x1e, %g1
   87a90:	80 a0 60 00 	cmp  %g1, 0
   87a94:	12 bf ff 89 	bne  878b8 <c2_load_tick+0x244>
   87a98:	01 00 00 00 	nop 
   87a9c:	82 0a 00 13 	and  %o0, %l3, %g1
   87aa0:	80 a0 40 14 	cmp  %g1, %l4
   87aa4:	12 bf ff 85 	bne  878b8 <c2_load_tick+0x244>
   87aa8:	ad 35 a0 0a 	srl  %l6, 0xa, %l6
   87aac:	82 0a 00 1a 	and  %o0, %i2, %g1
   87ab0:	10 bf ff f1 	b  87a74 <c2_load_tick+0x400>
   87ab4:	80 a0 40 16 	cmp  %g1, %l6
   87ab8:	12 bf ff 80 	bne  878b8 <c2_load_tick+0x244>
   87abc:	80 a2 20 00 	cmp  %o0, 0
   87ac0:	16 bf ff 7e 	bge  878b8 <c2_load_tick+0x244>
   87ac4:	80 8a 00 11 	btst  %o0, %l1
   87ac8:	02 bf ff 7c 	be  878b8 <c2_load_tick+0x244>
   87acc:	ac 1d 80 08 	xor  %l6, %o0, %l6
   87ad0:	90 0a 00 12 	and  %o0, %l2, %o0
   87ad4:	ac 0d a3 ff 	and  %l6, 0x3ff, %l6
   87ad8:	10 bf ff e7 	b  87a74 <c2_load_tick+0x400>
   87adc:	80 95 80 08 	orcc  %l6, %o0, %g0
   87ae0:	b5 2f 20 03 	sll  %i4, 3, %i2
   87ae4:	b4 06 80 01 	add  %i2, %g1, %i2
   87ae8:	b4 05 40 1a 	add  %l5, %i2, %i2
   87aec:	7f ff fd f3 	call  872b8 <be32>
   87af0:	90 10 00 1a 	mov  %i2, %o0
   87af4:	b6 10 00 08 	mov  %o0, %i3
   87af8:	b1 32 20 18 	srl  %o0, 0x18, %i0
   87afc:	7f ff fd ef 	call  872b8 <be32>
   87b00:	90 06 a0 04 	add  %i2, 4, %o0
   87b04:	b6 0e c0 19 	and  %i3, %i1, %i3
   87b08:	80 a6 20 03 	cmp  %i0, 3
   87b0c:	02 80 00 08 	be  87b2c <c2_load_tick+0x4b8>
   87b10:	82 05 40 08 	add  %l5, %o0, %g1
   87b14:	80 a6 20 09 	cmp  %i0, 9
   87b18:	12 80 00 08 	bne  87b38 <c2_load_tick+0x4c4>
   87b1c:	f4 05 40 1b 	ld  [ %l5 + %i3 ], %i2
   87b20:	b4 0e 80 10 	and  %i2, %l0, %i2
   87b24:	83 30 60 0a 	srl  %g1, 0xa, %g1
   87b28:	82 16 80 01 	or  %i2, %g1, %g1
   87b2c:	c2 25 40 1b 	st  %g1, [ %l5 + %i3 ]
   87b30:	10 bf ff 96 	b  87988 <c2_load_tick+0x314>
   87b34:	b8 07 20 01 	inc  %i4
   87b38:	b4 0e bc 00 	and  %i2, -1024, %i2
   87b3c:	10 bf ff fb 	b  87b28 <c2_load_tick+0x4b4>
   87b40:	82 08 63 ff 	and  %g1, 0x3ff, %g1
   87b44:	82 00 60 01 	inc  %g1
   87b48:	10 bf ff 94 	b  87998 <c2_load_tick+0x324>
   87b4c:	c0 2f 23 78 	clrb  [ %i4 + 0x378 ]
   87b50:	81 c7 e0 08 	ret 
   87b54:	81 e8 00 00 	restore 

00087b58 <le32>:
   87b58:	da 0a 20 02 	ldub  [ %o0 + 2 ], %o5
   87b5c:	c2 0a 20 03 	ldub  [ %o0 + 3 ], %g1
   87b60:	9b 2b 60 08 	sll  %o5, 8, %o5
   87b64:	82 10 40 0d 	or  %g1, %o5, %g1
   87b68:	99 28 60 08 	sll  %g1, 8, %o4
   87b6c:	83 30 60 08 	srl  %g1, 8, %g1
   87b70:	98 13 00 01 	or  %o4, %g1, %o4
   87b74:	c2 0a 00 00 	ldub  [ %o0 ], %g1
   87b78:	83 28 60 08 	sll  %g1, 8, %g1
   87b7c:	da 0a 20 01 	ldub  [ %o0 + 1 ], %o5
   87b80:	99 2b 20 10 	sll  %o4, 0x10, %o4
   87b84:	9a 13 40 01 	or  %o5, %g1, %o5
   87b88:	83 2b 60 08 	sll  %o5, 8, %g1
   87b8c:	9b 33 60 08 	srl  %o5, 8, %o5
   87b90:	82 10 40 0d 	or  %g1, %o5, %g1
   87b94:	83 28 60 10 	sll  %g1, 0x10, %g1
   87b98:	83 30 60 10 	srl  %g1, 0x10, %g1
   87b9c:	81 c3 e0 08 	retl 
   87ba0:	90 13 00 01 	or  %o4, %g1, %o0

00087ba4 <cluster_ok>:
   87ba4:	80 a2 60 01 	cmp  %o1, 1
   87ba8:	08 80 00 0e 	bleu  87be0 <cluster_ok+0x3c>
   87bac:	9a 10 20 00 	clr  %o5
   87bb0:	c2 02 20 20 	ld  [ %o0 + 0x20 ], %g1
   87bb4:	82 00 60 02 	add  %g1, 2, %g1
   87bb8:	80 a0 40 09 	cmp  %g1, %o1
   87bbc:	08 80 00 09 	bleu  87be0 <cluster_ok+0x3c>
   87bc0:	03 00 00 3f 	sethi  %hi(0xfc00), %g1
   87bc4:	da 02 20 28 	ld  [ %o0 + 0x28 ], %o5
   87bc8:	80 a3 60 0c 	cmp  %o5, 0xc
   87bcc:	12 80 00 03 	bne  87bd8 <cluster_ok+0x34>
   87bd0:	82 10 63 f0 	or  %g1, 0x3f0, %g1
   87bd4:	82 10 2f f0 	mov  0xff0, %g1
   87bd8:	80 a2 40 01 	cmp  %o1, %g1
   87bdc:	9a 40 20 00 	addx  %g0, 0, %o5
   87be0:	81 c3 e0 08 	retl 
   87be4:	90 10 00 0d 	mov  %o5, %o0

00087be8 <find>:
   87be8:	9d e3 bf 18 	save  %sp, -232, %sp
   87bec:	a4 10 20 00 	clr  %l2
   87bf0:	fa 27 bf 7c 	st  %i5, [ %fp + -132 ]
   87bf4:	80 a6 60 00 	cmp  %i1, 0
   87bf8:	12 80 00 34 	bne  87cc8 <find+0xe0>
   87bfc:	92 10 00 19 	mov  %i1, %o1
   87c00:	e0 06 20 0c 	ld  [ %i0 + 0xc ], %l0
   87c04:	e2 06 20 1c 	ld  [ %i0 + 0x1c ], %l1
   87c08:	a2 04 00 11 	add  %l0, %l1, %l1
   87c0c:	80 a4 00 11 	cmp  %l0, %l1
   87c10:	32 80 00 4b 	bne,a   87d3c <find+0x154>
   87c14:	c2 06 20 cc 	ld  [ %i0 + 0xcc ], %g1
   87c18:	80 a6 60 00 	cmp  %i1, 0
   87c1c:	22 80 00 33 	be,a   87ce8 <find+0x100>
   87c20:	b0 10 20 00 	clr  %i0
   87c24:	c2 06 20 28 	ld  [ %i0 + 0x28 ], %g1
   87c28:	80 a0 60 0c 	cmp  %g1, 0xc
   87c2c:	12 80 00 04 	bne  87c3c <find+0x54>
   87c30:	a8 06 40 19 	add  %i1, %i1, %l4
   87c34:	a9 36 60 01 	srl  %i1, 1, %l4
   87c38:	a8 05 00 19 	add  %l4, %i1, %l4
   87c3c:	92 10 00 19 	mov  %i1, %o1
   87c40:	7f ff ff d9 	call  87ba4 <cluster_ok>
   87c44:	90 10 00 18 	mov  %i0, %o0
   87c48:	80 a2 20 00 	cmp  %o0, 0
   87c4c:	02 80 00 26 	be  87ce4 <find+0xfc>
   87c50:	bb 35 20 09 	srl  %l4, 9, %i5
   87c54:	c2 06 20 18 	ld  [ %i0 + 0x18 ], %g1
   87c58:	80 a7 40 01 	cmp  %i5, %g1
   87c5c:	1a 80 00 22 	bcc  87ce4 <find+0xfc>
   87c60:	2b 00 00 ff 	sethi  %hi(0x3fc00), %l5
   87c64:	ac 10 20 00 	clr  %l6
   87c68:	a6 10 20 00 	clr  %l3
   87c6c:	aa 15 63 ff 	or  %l5, 0x3ff, %l5
   87c70:	c2 06 20 24 	ld  [ %i0 + 0x24 ], %g1
   87c74:	80 a5 80 01 	cmp  %l6, %g1
   87c78:	2a 80 00 7c 	bcs,a   87e68 <find+0x280>
   87c7c:	c2 06 20 18 	ld  [ %i0 + 0x18 ], %g1
   87c80:	92 10 00 13 	mov  %l3, %o1
   87c84:	7f ff ff c8 	call  87ba4 <cluster_ok>
   87c88:	90 10 00 18 	mov  %i0, %o0
   87c8c:	80 a2 20 00 	cmp  %o0, 0
   87c90:	12 80 00 b7 	bne  87f6c <find+0x384>
   87c94:	f2 06 20 28 	ld  [ %i0 + 0x28 ], %i1
   87c98:	03 00 00 3f 	sethi  %hi(0xfc00), %g1
   87c9c:	80 a6 60 0c 	cmp  %i1, 0xc
   87ca0:	12 80 00 03 	bne  87cac <find+0xc4>
   87ca4:	82 10 63 f8 	or  %g1, 0x3f8, %g1
   87ca8:	82 10 2f f8 	mov  0xff8, %g1
   87cac:	80 a4 c0 01 	cmp  %l3, %g1
   87cb0:	0a 80 00 0d 	bcs  87ce4 <find+0xfc>
   87cb4:	80 a6 60 0c 	cmp  %i1, 0xc
   87cb8:	12 80 00 b1 	bne  87f7c <find+0x394>
   87cbc:	03 00 00 3f 	sethi  %hi(0xfc00), %g1
   87cc0:	81 c7 e0 08 	ret 
   87cc4:	91 e8 20 00 	restore  %g0, 0, %o0
   87cc8:	7f ff ff b7 	call  87ba4 <cluster_ok>
   87ccc:	90 10 00 18 	mov  %i0, %o0
   87cd0:	80 a2 20 00 	cmp  %o0, 0
   87cd4:	02 80 00 04 	be  87ce4 <find+0xfc>
   87cd8:	80 a4 a0 20 	cmp  %l2, 0x20
   87cdc:	12 80 00 16 	bne  87d34 <find+0x14c>
   87ce0:	82 10 20 00 	clr  %g1
   87ce4:	b0 10 20 00 	clr  %i0
   87ce8:	81 c7 e0 08 	ret 
   87cec:	81 e8 00 00 	restore 
   87cf0:	da 03 40 0f 	ld  [ %o5 + %o7 ], %o5
   87cf4:	80 a3 40 19 	cmp  %o5, %i1
   87cf8:	02 bf ff fb 	be  87ce4 <find+0xfc>
   87cfc:	82 00 60 01 	inc  %g1
   87d00:	80 a4 80 01 	cmp  %l2, %g1
   87d04:	12 bf ff fb 	bne  87cf0 <find+0x108>
   87d08:	9b 28 60 02 	sll  %g1, 2, %o5
   87d0c:	83 2c a0 02 	sll  %l2, 2, %g1
   87d10:	82 07 80 01 	add  %fp, %g1, %g1
   87d14:	e2 06 20 14 	ld  [ %i0 + 0x14 ], %l1
   87d18:	f2 20 7f 80 	st  %i1, [ %g1 + -128 ]
   87d1c:	a0 06 7f fe 	add  %i1, -2, %l0
   87d20:	c2 06 20 10 	ld  [ %i0 + 0x10 ], %g1
   87d24:	a0 5c 00 11 	smul  %l0, %l1, %l0
   87d28:	a4 04 a0 01 	inc  %l2
   87d2c:	10 bf ff b7 	b  87c08 <find+0x20>
   87d30:	a0 04 00 01 	add  %l0, %g1, %l0
   87d34:	10 bf ff f3 	b  87d00 <find+0x118>
   87d38:	9e 07 bf 80 	add  %fp, -128, %o7
   87d3c:	80 a0 60 00 	cmp  %g1, 0
   87d40:	02 bf ff e9 	be  87ce4 <find+0xfc>
   87d44:	1f 00 00 ff 	sethi  %hi(0x3fc00), %o7
   87d48:	9e 13 e3 ff 	or  %o7, 0x3ff, %o7	! 3ffff <c2_metadata-0x46d95>
   87d4c:	80 a3 c0 10 	cmp  %o7, %l0
   87d50:	0a bf ff e5 	bcs  87ce4 <find+0xfc>
   87d54:	82 00 7f ff 	add  %g1, -1, %g1
   87d58:	a6 06 21 28 	add  %i0, 0x128, %l3
   87d5c:	c2 26 20 cc 	st  %g1, [ %i0 + 0xcc ]
   87d60:	96 10 20 01 	mov  1, %o3
   87d64:	94 10 00 13 	mov  %l3, %o2
   87d68:	92 10 00 10 	mov  %l0, %o1
   87d6c:	03 00 00 80 	sethi  %hi(0x20000), %g1
   87d70:	82 10 60 98 	or  %g1, 0x98, %g1	! 20098 <c2_metadata-0x66cfc>
   87d74:	9f c0 40 00 	call  %g1
   87d78:	90 10 20 01 	mov  1, %o0
   87d7c:	80 a2 20 01 	cmp  %o0, 1
   87d80:	12 bf ff d9 	bne  87ce4 <find+0xfc>
   87d84:	9a 06 23 28 	add  %i0, 0x328, %o5
   87d88:	98 0e e0 01 	and  %i3, 1, %o4
   87d8c:	c2 0c c0 00 	ldub  [ %l3 ], %g1
   87d90:	80 a0 60 00 	cmp  %g1, 0
   87d94:	02 bf ff d4 	be  87ce4 <find+0xfc>
   87d98:	80 a0 60 e5 	cmp  %g1, 0xe5
   87d9c:	22 80 00 15 	be,a   87df0 <find+0x208>
   87da0:	a6 04 e0 20 	add  %l3, 0x20, %l3
   87da4:	de 0c e0 0b 	ldub  [ %l3 + 0xb ], %o7
   87da8:	82 0b e0 ff 	and  %o7, 0xff, %g1
   87dac:	80 a0 60 0f 	cmp  %g1, 0xf
   87db0:	02 80 00 0f 	be  87dec <find+0x204>
   87db4:	80 8b e0 c8 	btst  0xc8, %o7
   87db8:	32 80 00 0e 	bne,a   87df0 <find+0x208>
   87dbc:	a6 04 e0 20 	add  %l3, 0x20, %l3
   87dc0:	83 30 60 04 	srl  %g1, 4, %g1
   87dc4:	82 08 60 01 	and  %g1, 1, %g1
   87dc8:	80 a0 40 0c 	cmp  %g1, %o4
   87dcc:	32 80 00 09 	bne,a   87df0 <find+0x208>
   87dd0:	a6 04 e0 20 	add  %l3, 0x20, %l3
   87dd4:	82 10 20 00 	clr  %g1
   87dd8:	d6 0c c0 01 	ldub  [ %l3 + %g1 ], %o3
   87ddc:	de 0e 80 01 	ldub  [ %i2 + %g1 ], %o7
   87de0:	80 a2 c0 0f 	cmp  %o3, %o7
   87de4:	22 80 00 08 	be,a   87e04 <find+0x21c>
   87de8:	82 00 60 01 	inc  %g1
   87dec:	a6 04 e0 20 	add  %l3, 0x20, %l3
   87df0:	80 a4 c0 0d 	cmp  %l3, %o5
   87df4:	32 bf ff e7 	bne,a   87d90 <find+0x1a8>
   87df8:	c2 0c c0 00 	ldub  [ %l3 ], %g1
   87dfc:	10 bf ff 84 	b  87c0c <find+0x24>
   87e00:	a0 04 20 01 	inc  %l0
   87e04:	80 a0 60 0b 	cmp  %g1, 0xb
   87e08:	32 bf ff f5 	bne,a   87ddc <find+0x1f4>
   87e0c:	d6 0c c0 01 	ldub  [ %l3 + %g1 ], %o3
   87e10:	c2 0c e0 14 	ldub  [ %l3 + 0x14 ], %g1
   87e14:	f6 0c e0 15 	ldub  [ %l3 + 0x15 ], %i3
   87e18:	83 28 60 08 	sll  %g1, 8, %g1
   87e1c:	80 96 c0 01 	orcc  %i3, %g1, %g0
   87e20:	12 bf ff b1 	bne  87ce4 <find+0xfc>
   87e24:	90 04 e0 1c 	add  %l3, 0x1c, %o0
   87e28:	c2 0c e0 1a 	ldub  [ %l3 + 0x1a ], %g1
   87e2c:	83 28 60 08 	sll  %g1, 8, %g1
   87e30:	f6 0c e0 1b 	ldub  [ %l3 + 0x1b ], %i3
   87e34:	b6 16 c0 01 	or  %i3, %g1, %i3
   87e38:	83 2e e0 08 	sll  %i3, 8, %g1
   87e3c:	b7 36 e0 08 	srl  %i3, 8, %i3
   87e40:	82 10 40 1b 	or  %g1, %i3, %g1
   87e44:	83 28 60 10 	sll  %g1, 0x10, %g1
   87e48:	83 30 60 10 	srl  %g1, 0x10, %g1
   87e4c:	7f ff ff 43 	call  87b58 <le32>
   87e50:	c2 27 00 00 	st  %g1, [ %i4 ]
   87e54:	c2 07 bf 7c 	ld  [ %fp + -132 ], %g1
   87e58:	d0 20 40 00 	st  %o0, [ %g1 ]
   87e5c:	f2 07 00 00 	ld  [ %i4 ], %i1
   87e60:	7f ff ff 51 	call  87ba4 <cluster_ok>
   87e64:	81 e8 00 00 	restore 
   87e68:	82 5d 80 01 	smul  %l6, %g1, %g1
   87e6c:	e2 06 20 08 	ld  [ %i0 + 8 ], %l1
   87e70:	a2 07 40 11 	add  %i5, %l1, %l1
   87e74:	a2 04 40 01 	add  %l1, %g1, %l1
   87e78:	80 a5 40 11 	cmp  %l5, %l1
   87e7c:	0a bf ff 9a 	bcs  87ce4 <find+0xfc>
   87e80:	c2 06 20 cc 	ld  [ %i0 + 0xcc ], %g1
   87e84:	80 a0 60 00 	cmp  %g1, 0
   87e88:	02 bf ff 97 	be  87ce4 <find+0xfc>
   87e8c:	82 00 7f ff 	add  %g1, -1, %g1
   87e90:	94 06 21 28 	add  %i0, 0x128, %o2
   87e94:	c2 26 20 cc 	st  %g1, [ %i0 + 0xcc ]
   87e98:	2f 00 00 80 	sethi  %hi(0x20000), %l7
   87e9c:	96 10 20 01 	mov  1, %o3
   87ea0:	ae 15 e0 98 	or  %l7, 0x98, %l7
   87ea4:	d4 27 bf 78 	st  %o2, [ %fp + -136 ]
   87ea8:	92 10 00 11 	mov  %l1, %o1
   87eac:	9f c5 c0 00 	call  %l7
   87eb0:	90 10 20 01 	mov  1, %o0
   87eb4:	80 a2 20 01 	cmp  %o0, 1
   87eb8:	12 bf ff 8b 	bne  87ce4 <find+0xfc>
   87ebc:	9e 0d 21 ff 	and  %l4, 0x1ff, %o7
   87ec0:	d4 07 bf 78 	ld  [ %fp + -136 ], %o2
   87ec4:	82 06 00 0f 	add  %i0, %o7, %g1
   87ec8:	80 a3 e1 ff 	cmp  %o7, 0x1ff
   87ecc:	12 80 00 26 	bne  87f64 <find+0x37c>
   87ed0:	e0 08 61 28 	ldub  [ %g1 + 0x128 ], %l0
   87ed4:	82 07 60 01 	add  %i5, 1, %g1
   87ed8:	de 06 20 18 	ld  [ %i0 + 0x18 ], %o7
   87edc:	80 a0 40 0f 	cmp  %g1, %o7
   87ee0:	1a bf ff 81 	bcc  87ce4 <find+0xfc>
   87ee4:	92 04 60 01 	add  %l1, 1, %o1
   87ee8:	1f 00 01 00 	sethi  %hi(0x40000), %o7
   87eec:	80 a2 40 0f 	cmp  %o1, %o7
   87ef0:	02 bf ff 7d 	be  87ce4 <find+0xfc>
   87ef4:	c2 06 20 cc 	ld  [ %i0 + 0xcc ], %g1
   87ef8:	80 a0 60 00 	cmp  %g1, 0
   87efc:	02 bf ff 7a 	be  87ce4 <find+0xfc>
   87f00:	82 00 7f ff 	add  %g1, -1, %g1
   87f04:	96 10 20 01 	mov  1, %o3
   87f08:	9f c5 c0 00 	call  %l7
   87f0c:	c2 26 20 cc 	st  %g1, [ %i0 + 0xcc ]
   87f10:	80 a2 20 01 	cmp  %o0, 1
   87f14:	32 bf ff 75 	bne,a   87ce8 <find+0x100>
   87f18:	b0 10 20 00 	clr  %i0
   87f1c:	c2 0e 21 28 	ldub  [ %i0 + 0x128 ], %g1
   87f20:	83 28 60 08 	sll  %g1, 8, %g1
   87f24:	de 06 20 28 	ld  [ %i0 + 0x28 ], %o7
   87f28:	80 a3 e0 0c 	cmp  %o7, 0xc
   87f2c:	12 80 00 06 	bne  87f44 <find+0x35c>
   87f30:	82 10 40 10 	or  %g1, %l0, %g1
   87f34:	80 8e 60 01 	btst  1, %i1
   87f38:	22 80 00 03 	be,a   87f44 <find+0x35c>
   87f3c:	82 08 6f ff 	and  %g1, 0xfff, %g1
   87f40:	83 30 60 04 	srl  %g1, 4, %g1
   87f44:	80 a5 a0 00 	cmp  %l6, 0
   87f48:	02 80 00 04 	be  87f58 <find+0x370>
   87f4c:	80 a4 c0 01 	cmp  %l3, %g1
   87f50:	32 bf ff 66 	bne,a   87ce8 <find+0x100>
   87f54:	b0 10 20 00 	clr  %i0
   87f58:	ac 05 a0 01 	inc  %l6
   87f5c:	10 bf ff 45 	b  87c70 <find+0x88>
   87f60:	a6 10 00 01 	mov  %g1, %l3
   87f64:	10 bf ff ef 	b  87f20 <find+0x338>
   87f68:	c2 08 61 29 	ldub  [ %g1 + 0x129 ], %g1
   87f6c:	80 a6 60 0c 	cmp  %i1, 0xc
   87f70:	02 80 00 04 	be  87f80 <find+0x398>
   87f74:	82 10 2f f8 	mov  0xff8, %g1
   87f78:	03 00 00 3f 	sethi  %hi(0xfc00), %g1
   87f7c:	82 10 63 f8 	or  %g1, 0x3f8, %g1	! fff8 <c2_metadata-0x76d9c>
   87f80:	80 a4 c0 01 	cmp  %l3, %g1
   87f84:	3a bf ff 59 	bcc,a   87ce8 <find+0x100>
   87f88:	b0 10 20 00 	clr  %i0
   87f8c:	10 bf ff 1a 	b  87bf4 <find+0xc>
   87f90:	b2 10 00 13 	mov  %l3, %i1

00087f94 <c2_locate>:
   87f94:	9d e3 bf 18 	save  %sp, -232, %sp
   87f98:	82 10 20 ff 	mov  0xff, %g1
   87f9c:	c0 26 00 00 	clr  [ %i0 ]
   87fa0:	c2 26 20 cc 	st  %g1, [ %i0 + 0xcc ]
   87fa4:	b8 06 21 28 	add  %i0, 0x128, %i4
   87fa8:	37 00 00 80 	sethi  %hi(0x20000), %i3
   87fac:	96 10 20 01 	mov  1, %o3
   87fb0:	b6 16 e0 98 	or  %i3, 0x98, %i3
   87fb4:	94 10 00 1c 	mov  %i4, %o2
   87fb8:	92 10 20 00 	clr  %o1
   87fbc:	9f c6 c0 00 	call  %i3
   87fc0:	90 10 20 01 	mov  1, %o0
   87fc4:	80 a2 20 01 	cmp  %o0, 1
   87fc8:	12 80 01 9b 	bne  88634 <c2_locate+0x6a0>
   87fcc:	01 00 00 00 	nop 
   87fd0:	c2 0e 23 26 	ldub  [ %i0 + 0x326 ], %g1
   87fd4:	83 28 60 08 	sll  %g1, 8, %g1
   87fd8:	fa 0e 23 27 	ldub  [ %i0 + 0x327 ], %i5
   87fdc:	ba 17 40 01 	or  %i5, %g1, %i5
   87fe0:	03 00 00 15 	sethi  %hi(0x5400), %g1
   87fe4:	82 10 61 aa 	or  %g1, 0x1aa, %g1	! 55aa <c2_metadata-0x817ea>
   87fe8:	80 a7 40 01 	cmp  %i5, %g1
   87fec:	12 80 01 92 	bne  88634 <c2_locate+0x6a0>
   87ff0:	01 00 00 00 	nop 
   87ff4:	fa 0e 21 33 	ldub  [ %i0 + 0x133 ], %i5
   87ff8:	c2 0e 21 34 	ldub  [ %i0 + 0x134 ], %g1
   87ffc:	bb 2f 60 08 	sll  %i5, 8, %i5
   88000:	82 10 40 1d 	or  %g1, %i5, %g1
   88004:	80 a0 60 02 	cmp  %g1, 2
   88008:	02 80 00 3b 	be  880f4 <c2_locate+0x160>
   8800c:	a0 10 20 00 	clr  %l0
   88010:	fa 0e 22 ea 	ldub  [ %i0 + 0x2ea ], %i5
   88014:	80 a7 60 0e 	cmp  %i5, 0xe
   88018:	18 80 01 87 	bgu  88634 <c2_locate+0x6a0>
   8801c:	03 3f ff ef 	sethi  %hi(0xffffbc00), %g1
   88020:	82 10 63 ad 	or  %g1, 0x3ad, %g1	! ffffbfad <c2_payload_end+0xfff738f9>
   88024:	83 38 40 1d 	sra  %g1, %i5, %g1
   88028:	80 88 60 01 	btst  1, %g1
   8802c:	12 80 01 82 	bne  88634 <c2_locate+0x6a0>
   88030:	01 00 00 00 	nop 
   88034:	7f ff fe c9 	call  87b58 <le32>
   88038:	90 06 22 ee 	add  %i0, 0x2ee, %o0
   8803c:	ba 10 00 08 	mov  %o0, %i5
   88040:	d0 26 00 00 	st  %o0, [ %i0 ]
   88044:	7f ff fe c5 	call  87b58 <le32>
   88048:	90 06 22 f2 	add  %i0, 0x2f2, %o0
   8804c:	b4 07 7f ff 	add  %i5, -1, %i2
   88050:	03 00 00 ff 	sethi  %hi(0x3fc00), %g1
   88054:	82 10 63 fe 	or  %g1, 0x3fe, %g1	! 3fffe <c2_metadata-0x46d96>
   88058:	80 a0 40 1a 	cmp  %g1, %i2
   8805c:	0a 80 01 76 	bcs  88634 <c2_locate+0x6a0>
   88060:	a0 10 00 08 	mov  %o0, %l0
   88064:	80 a2 20 00 	cmp  %o0, 0
   88068:	02 80 01 73 	be  88634 <c2_locate+0x6a0>
   8806c:	03 00 01 00 	sethi  %hi(0x40000), %g1
   88070:	82 20 40 1d 	sub  %g1, %i5, %g1
   88074:	80 a2 00 01 	cmp  %o0, %g1
   88078:	18 80 01 6f 	bgu  88634 <c2_locate+0x6a0>
   8807c:	01 00 00 00 	nop 
   88080:	c2 06 20 cc 	ld  [ %i0 + 0xcc ], %g1
   88084:	80 a0 60 00 	cmp  %g1, 0
   88088:	02 80 01 6b 	be  88634 <c2_locate+0x6a0>
   8808c:	82 00 7f ff 	add  %g1, -1, %g1
   88090:	96 10 20 01 	mov  1, %o3
   88094:	c2 26 20 cc 	st  %g1, [ %i0 + 0xcc ]
   88098:	94 10 00 1c 	mov  %i4, %o2
   8809c:	92 10 00 1d 	mov  %i5, %o1
   880a0:	9f c6 c0 00 	call  %i3
   880a4:	90 10 20 01 	mov  1, %o0
   880a8:	80 a2 20 01 	cmp  %o0, 1
   880ac:	12 80 01 62 	bne  88634 <c2_locate+0x6a0>
   880b0:	01 00 00 00 	nop 
   880b4:	c2 0e 23 26 	ldub  [ %i0 + 0x326 ], %g1
   880b8:	83 28 60 08 	sll  %g1, 8, %g1
   880bc:	fa 0e 23 27 	ldub  [ %i0 + 0x327 ], %i5
   880c0:	ba 17 40 01 	or  %i5, %g1, %i5
   880c4:	03 00 00 15 	sethi  %hi(0x5400), %g1
   880c8:	82 10 61 aa 	or  %g1, 0x1aa, %g1	! 55aa <c2_metadata-0x817ea>
   880cc:	80 a7 40 01 	cmp  %i5, %g1
   880d0:	12 80 01 59 	bne  88634 <c2_locate+0x6a0>
   880d4:	01 00 00 00 	nop 
   880d8:	fa 0e 21 33 	ldub  [ %i0 + 0x133 ], %i5
   880dc:	c2 0e 21 34 	ldub  [ %i0 + 0x134 ], %g1
   880e0:	bb 2f 60 08 	sll  %i5, 8, %i5
   880e4:	82 10 40 1d 	or  %g1, %i5, %g1
   880e8:	80 a0 60 02 	cmp  %g1, 2
   880ec:	12 80 01 52 	bne  88634 <c2_locate+0x6a0>
   880f0:	01 00 00 00 	nop 
   880f4:	c2 0e 21 36 	ldub  [ %i0 + 0x136 ], %g1
   880f8:	83 28 60 08 	sll  %g1, 8, %g1
   880fc:	e4 0e 21 37 	ldub  [ %i0 + 0x137 ], %l2
   88100:	a4 14 80 01 	or  %l2, %g1, %l2
   88104:	c2 0e 21 39 	ldub  [ %i0 + 0x139 ], %g1
   88108:	83 28 60 08 	sll  %g1, 8, %g1
   8810c:	e2 0e 21 3a 	ldub  [ %i0 + 0x13a ], %l1
   88110:	fa 0e 21 3e 	ldub  [ %i0 + 0x13e ], %i5
   88114:	a2 14 40 01 	or  %l1, %g1, %l1
   88118:	bb 2f 60 08 	sll  %i5, 8, %i5
   8811c:	c2 0e 21 3f 	ldub  [ %i0 + 0x13f ], %g1
   88120:	82 10 40 1d 	or  %g1, %i5, %g1
   88124:	b7 28 60 08 	sll  %g1, 8, %i3
   88128:	83 30 60 08 	srl  %g1, 8, %g1
   8812c:	b6 16 c0 01 	or  %i3, %g1, %i3
   88130:	c2 0e 21 3b 	ldub  [ %i0 + 0x13b ], %g1
   88134:	83 28 60 08 	sll  %g1, 8, %g1
   88138:	f2 0e 21 35 	ldub  [ %i0 + 0x135 ], %i1
   8813c:	f4 0e 21 38 	ldub  [ %i0 + 0x138 ], %i2
   88140:	b7 2e e0 10 	sll  %i3, 0x10, %i3
   88144:	fa 0e 21 3c 	ldub  [ %i0 + 0x13c ], %i5
   88148:	b7 36 e0 10 	srl  %i3, 0x10, %i3
   8814c:	ba 17 40 01 	or  %i5, %g1, %i5
   88150:	f2 26 20 14 	st  %i1, [ %i0 + 0x14 ]
   88154:	83 2f 60 08 	sll  %i5, 8, %g1
   88158:	f4 26 20 24 	st  %i2, [ %i0 + 0x24 ]
   8815c:	bb 37 60 08 	srl  %i5, 8, %i5
   88160:	f6 26 20 18 	st  %i3, [ %i0 + 0x18 ]
   88164:	82 10 40 1d 	or  %g1, %i5, %g1
   88168:	83 28 60 10 	sll  %g1, 0x10, %g1
   8816c:	83 30 60 10 	srl  %g1, 0x10, %g1
   88170:	80 a0 60 00 	cmp  %g1, 0
   88174:	12 80 00 05 	bne  88188 <c2_locate+0x1f4>
   88178:	c2 26 20 04 	st  %g1, [ %i0 + 4 ]
   8817c:	7f ff fe 77 	call  87b58 <le32>
   88180:	90 06 21 48 	add  %i0, 0x148, %o0
   88184:	d0 26 20 04 	st  %o0, [ %i0 + 4 ]
   88188:	82 06 7f ff 	add  %i1, -1, %g1
   8818c:	80 a0 60 7f 	cmp  %g1, 0x7f
   88190:	18 80 01 29 	bgu  88634 <c2_locate+0x6a0>
   88194:	9f 2c a0 08 	sll  %l2, 8, %o7
   88198:	80 8e 40 01 	btst  %i1, %g1
   8819c:	a5 34 a0 08 	srl  %l2, 8, %l2
   881a0:	9e 13 c0 12 	or  %o7, %l2, %o7
   881a4:	9f 2b e0 10 	sll  %o7, 0x10, %o7
   881a8:	12 80 01 23 	bne  88634 <c2_locate+0x6a0>
   881ac:	9f 33 e0 10 	srl  %o7, 0x10, %o7
   881b0:	80 a3 e0 00 	cmp  %o7, 0
   881b4:	02 80 01 20 	be  88634 <c2_locate+0x6a0>
   881b8:	82 06 bf ff 	add  %i2, -1, %g1
   881bc:	80 a0 60 01 	cmp  %g1, 1
   881c0:	18 80 00 03 	bgu  881cc <c2_locate+0x238>
   881c4:	ba 10 20 01 	mov  1, %i5
   881c8:	ba 10 20 00 	clr  %i5
   881cc:	80 8f 60 01 	btst  1, %i5
   881d0:	12 80 01 19 	bne  88634 <c2_locate+0x6a0>
   881d4:	80 a6 e0 00 	cmp  %i3, 0
   881d8:	02 80 01 17 	be  88634 <c2_locate+0x6a0>
   881dc:	bb 2c 60 08 	sll  %l1, 8, %i5
   881e0:	a3 34 60 08 	srl  %l1, 8, %l1
   881e4:	ba 17 40 11 	or  %i5, %l1, %i5
   881e8:	bb 2f 60 10 	sll  %i5, 0x10, %i5
   881ec:	bb 37 60 10 	srl  %i5, 0x10, %i5
   881f0:	82 07 7f ff 	add  %i5, -1, %g1
   881f4:	80 a0 6f ff 	cmp  %g1, 0xfff
   881f8:	18 80 01 0f 	bgu  88634 <c2_locate+0x6a0>
   881fc:	19 00 01 00 	sethi  %hi(0x40000), %o4
   88200:	c2 06 20 04 	ld  [ %i0 + 4 ], %g1
   88204:	da 06 00 00 	ld  [ %i0 ], %o5
   88208:	98 23 00 0d 	sub  %o4, %o5, %o4
   8820c:	80 a0 40 0c 	cmp  %g1, %o4
   88210:	18 80 01 09 	bgu  88634 <c2_locate+0x6a0>
   88214:	80 a4 00 01 	cmp  %l0, %g1
   88218:	1a 80 00 04 	bcc  88228 <c2_locate+0x294>
   8821c:	80 a4 20 00 	cmp  %l0, 0
   88220:	12 80 01 05 	bne  88634 <c2_locate+0x6a0>
   88224:	01 00 00 00 	nop 
   88228:	9e 03 c0 0d 	add  %o7, %o5, %o7
   8822c:	ba 07 60 0f 	add  %i5, 0xf, %i5
   88230:	b4 5e 80 1b 	smul  %i2, %i3, %i2
   88234:	bb 37 60 04 	srl  %i5, 4, %i5
   88238:	b4 06 80 0f 	add  %i2, %o7, %i2
   8823c:	fa 26 20 1c 	st  %i5, [ %i0 + 0x1c ]
   88240:	de 26 20 08 	st  %o7, [ %i0 + 8 ]
   88244:	ba 07 40 1a 	add  %i5, %i2, %i5
   88248:	f4 26 20 0c 	st  %i2, [ %i0 + 0xc ]
   8824c:	82 00 40 0d 	add  %g1, %o5, %g1
   88250:	80 a7 40 01 	cmp  %i5, %g1
   88254:	1a 80 00 f8 	bcc  88634 <c2_locate+0x6a0>
   88258:	fa 26 20 10 	st  %i5, [ %i0 + 0x10 ]
   8825c:	82 20 40 1d 	sub  %g1, %i5, %g1
   88260:	80 a6 60 01 	cmp  %i1, 1
   88264:	32 80 00 64 	bne,a   883f4 <c2_locate+0x460>
   88268:	83 30 60 01 	srl  %g1, 1, %g1
   8826c:	b4 00 7f ff 	add  %g1, -1, %i2
   88270:	3b 00 00 3f 	sethi  %hi(0xfc00), %i5
   88274:	ba 17 63 f3 	or  %i5, 0x3f3, %i5	! fff3 <c2_metadata-0x76da1>
   88278:	80 a6 80 1d 	cmp  %i2, %i5
   8827c:	18 80 00 ee 	bgu  88634 <c2_locate+0x6a0>
   88280:	c2 26 20 20 	st  %g1, [ %i0 + 0x20 ]
   88284:	80 a0 6f f4 	cmp  %g1, 0xff4
   88288:	18 80 00 03 	bgu  88294 <c2_locate+0x300>
   8828c:	ba 10 20 10 	mov  0x10, %i5
   88290:	ba 10 20 0c 	mov  0xc, %i5
   88294:	fa 26 20 28 	st  %i5, [ %i0 + 0x28 ]
   88298:	82 00 60 02 	add  %g1, 2, %g1
   8829c:	80 a7 60 0c 	cmp  %i5, 0xc
   882a0:	12 80 00 03 	bne  882ac <c2_locate+0x318>
   882a4:	b4 10 20 04 	mov  4, %i2
   882a8:	b4 10 20 03 	mov  3, %i2
   882ac:	82 58 40 1a 	smul  %g1, %i2, %g1
   882b0:	b7 2e e0 09 	sll  %i3, 9, %i3
   882b4:	82 00 60 01 	inc  %g1
   882b8:	83 30 60 01 	srl  %g1, 1, %g1
   882bc:	80 a0 40 1b 	cmp  %g1, %i3
   882c0:	18 80 00 dd 	bgu  88634 <c2_locate+0x6a0>
   882c4:	9a 07 bf 7c 	add  %fp, -132, %o5
   882c8:	98 07 bf 78 	add  %fp, -136, %o4
   882cc:	96 10 20 01 	mov  1, %o3
   882d0:	15 00 02 21 	sethi  %hi(0x88400), %o2
   882d4:	92 10 20 00 	clr  %o1
   882d8:	94 12 a2 88 	or  %o2, 0x288, %o2
   882dc:	7f ff fe 43 	call  87be8 <find>
   882e0:	90 10 00 18 	mov  %i0, %o0
   882e4:	80 a2 20 00 	cmp  %o0, 0
   882e8:	02 80 00 d3 	be  88634 <c2_locate+0x6a0>
   882ec:	9a 07 bf 7c 	add  %fp, -132, %o5
   882f0:	98 07 bf 78 	add  %fp, -136, %o4
   882f4:	96 10 20 01 	mov  1, %o3
   882f8:	15 00 02 21 	sethi  %hi(0x88400), %o2
   882fc:	d2 07 bf 78 	ld  [ %fp + -136 ], %o1
   88300:	94 12 a2 98 	or  %o2, 0x298, %o2
   88304:	7f ff fe 39 	call  87be8 <find>
   88308:	90 10 00 18 	mov  %i0, %o0
   8830c:	80 a2 20 00 	cmp  %o0, 0
   88310:	02 80 00 c9 	be  88634 <c2_locate+0x6a0>
   88314:	9a 07 bf 7c 	add  %fp, -132, %o5
   88318:	98 07 bf 78 	add  %fp, -136, %o4
   8831c:	96 10 20 00 	clr  %o3
   88320:	15 00 02 21 	sethi  %hi(0x88400), %o2
   88324:	d2 07 bf 78 	ld  [ %fp + -136 ], %o1
   88328:	94 12 a2 a8 	or  %o2, 0x2a8, %o2
   8832c:	7f ff fe 2f 	call  87be8 <find>
   88330:	90 10 00 18 	mov  %i0, %o0
   88334:	80 a2 20 00 	cmp  %o0, 0
   88338:	02 80 00 bf 	be  88634 <c2_locate+0x6a0>
   8833c:	c2 07 bf 7c 	ld  [ %fp + -132 ], %g1
   88340:	3b 00 00 0a 	sethi  %hi(0x2800), %i5
   88344:	b6 00 7f b0 	add  %g1, -80, %i3
   88348:	80 a6 c0 1d 	cmp  %i3, %i5
   8834c:	18 80 00 ba 	bgu  88634 <c2_locate+0x6a0>
   88350:	b2 10 20 00 	clr  %i1
   88354:	c2 26 20 ac 	st  %g1, [ %i0 + 0xac ]
   88358:	82 00 61 ff 	add  %g1, 0x1ff, %g1
   8835c:	a0 10 20 00 	clr  %l0
   88360:	83 30 60 09 	srl  %g1, 9, %g1
   88364:	a4 07 bf 80 	add  %fp, -128, %l2
   88368:	c2 26 20 b0 	st  %g1, [ %i0 + 0xb0 ]
   8836c:	e2 06 20 b0 	ld  [ %i0 + 0xb0 ], %l1
   88370:	80 a4 40 19 	cmp  %l1, %i1
   88374:	18 80 00 22 	bgu  883fc <c2_locate+0x468>
   88378:	fa 07 bf 78 	ld  [ %fp + -136 ], %i5
   8837c:	f6 06 20 28 	ld  [ %i0 + 0x28 ], %i3
   88380:	03 00 00 3f 	sethi  %hi(0xfc00), %g1
   88384:	80 a6 e0 0c 	cmp  %i3, 0xc
   88388:	12 80 00 03 	bne  88394 <c2_locate+0x400>
   8838c:	82 10 63 f8 	or  %g1, 0x3f8, %g1
   88390:	82 10 2f f8 	mov  0xff8, %g1
   88394:	80 a0 40 1d 	cmp  %g1, %i5
   88398:	18 80 00 a7 	bgu  88634 <c2_locate+0x6a0>
   8839c:	01 00 00 00 	nop 
   883a0:	c2 06 20 cc 	ld  [ %i0 + 0xcc ], %g1
   883a4:	80 a0 60 00 	cmp  %g1, 0
   883a8:	02 80 00 a3 	be  88634 <c2_locate+0x6a0>
   883ac:	d2 06 20 2c 	ld  [ %i0 + 0x2c ], %o1
   883b0:	3b 00 00 ff 	sethi  %hi(0x3fc00), %i5
   883b4:	ba 17 63 ff 	or  %i5, 0x3ff, %i5	! 3ffff <c2_metadata-0x46d95>
   883b8:	80 a7 40 09 	cmp  %i5, %o1
   883bc:	0a 80 00 9e 	bcs  88634 <c2_locate+0x6a0>
   883c0:	82 00 7f ff 	add  %g1, -1, %g1
   883c4:	96 10 20 01 	mov  1, %o3
   883c8:	c2 26 20 cc 	st  %g1, [ %i0 + 0xcc ]
   883cc:	94 10 00 1c 	mov  %i4, %o2
   883d0:	03 00 00 80 	sethi  %hi(0x20000), %g1
   883d4:	82 10 60 98 	or  %g1, 0x98, %g1	! 20098 <c2_metadata-0x66cfc>
   883d8:	9f c0 40 00 	call  %g1
   883dc:	90 10 20 01 	mov  1, %o0
   883e0:	90 1a 20 01 	xor  %o0, 1, %o0
   883e4:	80 a0 00 08 	cmp  %g0, %o0
   883e8:	b0 60 3f ff 	subx  %g0, -1, %i0
   883ec:	81 c7 e0 08 	ret 
   883f0:	81 e8 00 00 	restore 
   883f4:	10 bf ff 9b 	b  88260 <c2_locate+0x2cc>
   883f8:	b3 36 60 01 	srl  %i1, 1, %i1
   883fc:	92 10 00 1d 	mov  %i5, %o1
   88400:	7f ff fd e9 	call  87ba4 <cluster_ok>
   88404:	90 10 00 18 	mov  %i0, %o0
   88408:	80 a4 20 20 	cmp  %l0, 0x20
   8840c:	02 80 00 8a 	be  88634 <c2_locate+0x6a0>
   88410:	80 a2 20 00 	cmp  %o0, 0
   88414:	02 80 00 88 	be  88634 <c2_locate+0x6a0>
   88418:	82 10 20 00 	clr  %g1
   8841c:	80 a4 00 01 	cmp  %l0, %g1
   88420:	12 80 00 36 	bne  884f8 <c2_locate+0x564>
   88424:	b7 28 60 02 	sll  %g1, 2, %i3
   88428:	83 2c 20 02 	sll  %l0, 2, %g1
   8842c:	de 06 20 14 	ld  [ %i0 + 0x14 ], %o7
   88430:	b4 07 7f fe 	add  %i5, -2, %i2
   88434:	fa 24 80 01 	st  %i5, [ %l2 + %g1 ]
   88438:	b4 5e 80 0f 	smul  %i2, %o7, %i2
   8843c:	b6 10 20 00 	clr  %i3
   88440:	9a 06 20 28 	add  %i0, 0x28, %o5
   88444:	80 a6 40 11 	cmp  %i1, %l1
   88448:	1a 80 00 04 	bcc  88458 <c2_locate+0x4c4>
   8844c:	80 a6 c0 0f 	cmp  %i3, %o7
   88450:	2a 80 00 30 	bcs,a   88510 <c2_locate+0x57c>
   88454:	c2 06 20 10 	ld  [ %i0 + 0x10 ], %g1
   88458:	c2 06 20 28 	ld  [ %i0 + 0x28 ], %g1
   8845c:	80 a0 60 0c 	cmp  %g1, 0xc
   88460:	12 80 00 04 	bne  88470 <c2_locate+0x4dc>
   88464:	a8 07 40 1d 	add  %i5, %i5, %l4
   88468:	a9 37 60 01 	srl  %i5, 1, %l4
   8846c:	a8 05 00 1d 	add  %l4, %i5, %l4
   88470:	92 10 00 1d 	mov  %i5, %o1
   88474:	7f ff fd cc 	call  87ba4 <cluster_ok>
   88478:	90 10 00 18 	mov  %i0, %o0
   8847c:	80 a2 20 00 	cmp  %o0, 0
   88480:	02 80 00 6d 	be  88634 <c2_locate+0x6a0>
   88484:	af 35 20 09 	srl  %l4, 9, %l7
   88488:	c2 06 20 18 	ld  [ %i0 + 0x18 ], %g1
   8848c:	80 a5 c0 01 	cmp  %l7, %g1
   88490:	1a 80 00 69 	bcc  88634 <c2_locate+0x6a0>
   88494:	2b 00 00 ff 	sethi  %hi(0x3fc00), %l5
   88498:	a6 10 20 00 	clr  %l3
   8849c:	a2 10 20 00 	clr  %l1
   884a0:	aa 15 63 ff 	or  %l5, 0x3ff, %l5
   884a4:	c2 06 20 24 	ld  [ %i0 + 0x24 ], %g1
   884a8:	80 a4 c0 01 	cmp  %l3, %g1
   884ac:	2a 80 00 20 	bcs,a   8852c <c2_locate+0x598>
   884b0:	c2 06 20 08 	ld  [ %i0 + 8 ], %g1
   884b4:	92 10 00 11 	mov  %l1, %o1
   884b8:	7f ff fd bb 	call  87ba4 <cluster_ok>
   884bc:	90 10 00 18 	mov  %i0, %o0
   884c0:	80 a2 20 00 	cmp  %o0, 0
   884c4:	32 80 00 0b 	bne,a   884f0 <c2_locate+0x55c>
   884c8:	a0 04 20 01 	inc  %l0
   884cc:	fa 06 20 28 	ld  [ %i0 + 0x28 ], %i5
   884d0:	03 00 00 3f 	sethi  %hi(0xfc00), %g1
   884d4:	80 a7 60 0c 	cmp  %i5, 0xc
   884d8:	12 80 00 03 	bne  884e4 <c2_locate+0x550>
   884dc:	82 10 63 f8 	or  %g1, 0x3f8, %g1
   884e0:	82 10 2f f8 	mov  0xff8, %g1
   884e4:	80 a4 40 01 	cmp  %l1, %g1
   884e8:	0a 80 00 53 	bcs  88634 <c2_locate+0x6a0>
   884ec:	a0 04 20 01 	inc  %l0
   884f0:	10 bf ff 9f 	b  8836c <c2_locate+0x3d8>
   884f4:	e2 27 bf 78 	st  %l1, [ %fp + -136 ]
   884f8:	f6 04 80 1b 	ld  [ %l2 + %i3 ], %i3
   884fc:	80 a6 c0 1d 	cmp  %i3, %i5
   88500:	02 80 00 4d 	be  88634 <c2_locate+0x6a0>
   88504:	82 00 60 01 	inc  %g1
   88508:	10 bf ff c6 	b  88420 <c2_locate+0x48c>
   8850c:	80 a4 00 01 	cmp  %l0, %g1
   88510:	b2 06 60 01 	inc  %i1
   88514:	82 06 80 01 	add  %i2, %g1, %g1
   88518:	99 2e 60 02 	sll  %i1, 2, %o4
   8851c:	82 00 40 1b 	add  %g1, %i3, %g1
   88520:	b6 06 e0 01 	inc  %i3
   88524:	10 bf ff c8 	b  88444 <c2_locate+0x4b0>
   88528:	c2 23 40 0c 	st  %g1, [ %o5 + %o4 ]
   8852c:	82 05 c0 01 	add  %l7, %g1, %g1
   88530:	d2 06 20 18 	ld  [ %i0 + 0x18 ], %o1
   88534:	92 5c c0 09 	smul  %l3, %o1, %o1
   88538:	b4 02 40 01 	add  %o1, %g1, %i2
   8853c:	80 a5 40 1a 	cmp  %l5, %i2
   88540:	0a 80 00 3d 	bcs  88634 <c2_locate+0x6a0>
   88544:	c2 06 20 cc 	ld  [ %i0 + 0xcc ], %g1
   88548:	80 a0 60 00 	cmp  %g1, 0
   8854c:	02 80 00 3a 	be  88634 <c2_locate+0x6a0>
   88550:	82 00 7f ff 	add  %g1, -1, %g1
   88554:	2d 00 00 80 	sethi  %hi(0x20000), %l6
   88558:	c2 26 20 cc 	st  %g1, [ %i0 + 0xcc ]
   8855c:	ac 15 a0 98 	or  %l6, 0x98, %l6
   88560:	96 10 20 01 	mov  1, %o3
   88564:	94 10 00 1c 	mov  %i4, %o2
   88568:	92 10 00 1a 	mov  %i2, %o1
   8856c:	9f c5 80 00 	call  %l6
   88570:	90 10 20 01 	mov  1, %o0
   88574:	80 a2 20 01 	cmp  %o0, 1
   88578:	12 80 00 2f 	bne  88634 <c2_locate+0x6a0>
   8857c:	9e 0d 21 ff 	and  %l4, 0x1ff, %o7
   88580:	82 06 00 0f 	add  %i0, %o7, %g1
   88584:	80 a3 e1 ff 	cmp  %o7, 0x1ff
   88588:	12 80 00 29 	bne  8862c <c2_locate+0x698>
   8858c:	f6 08 61 28 	ldub  [ %g1 + 0x128 ], %i3
   88590:	82 05 e0 01 	add  %l7, 1, %g1
   88594:	de 06 20 18 	ld  [ %i0 + 0x18 ], %o7
   88598:	80 a0 40 0f 	cmp  %g1, %o7
   8859c:	1a 80 00 26 	bcc  88634 <c2_locate+0x6a0>
   885a0:	01 00 00 00 	nop 
   885a4:	c2 06 20 cc 	ld  [ %i0 + 0xcc ], %g1
   885a8:	80 a0 60 00 	cmp  %g1, 0
   885ac:	02 80 00 22 	be  88634 <c2_locate+0x6a0>
   885b0:	92 06 a0 01 	add  %i2, 1, %o1
   885b4:	35 00 01 00 	sethi  %hi(0x40000), %i2
   885b8:	80 a2 40 1a 	cmp  %o1, %i2
   885bc:	02 80 00 1e 	be  88634 <c2_locate+0x6a0>
   885c0:	82 00 7f ff 	add  %g1, -1, %g1
   885c4:	96 10 20 01 	mov  1, %o3
   885c8:	c2 26 20 cc 	st  %g1, [ %i0 + 0xcc ]
   885cc:	9f c5 80 00 	call  %l6
   885d0:	94 10 00 1c 	mov  %i4, %o2
   885d4:	80 a2 20 01 	cmp  %o0, 1
   885d8:	12 80 00 17 	bne  88634 <c2_locate+0x6a0>
   885dc:	01 00 00 00 	nop 
   885e0:	c2 0e 21 28 	ldub  [ %i0 + 0x128 ], %g1
   885e4:	83 28 60 08 	sll  %g1, 8, %g1
   885e8:	82 10 40 1b 	or  %g1, %i3, %g1
   885ec:	f6 06 20 28 	ld  [ %i0 + 0x28 ], %i3
   885f0:	80 a6 e0 0c 	cmp  %i3, 0xc
   885f4:	12 80 00 07 	bne  88610 <c2_locate+0x67c>
   885f8:	80 a4 e0 00 	cmp  %l3, 0
   885fc:	80 8f 60 01 	btst  1, %i5
   88600:	22 80 00 03 	be,a   8860c <c2_locate+0x678>
   88604:	82 08 6f ff 	and  %g1, 0xfff, %g1
   88608:	83 30 60 04 	srl  %g1, 4, %g1
   8860c:	80 a4 e0 00 	cmp  %l3, 0
   88610:	02 80 00 04 	be  88620 <c2_locate+0x68c>
   88614:	80 a4 40 01 	cmp  %l1, %g1
   88618:	12 80 00 07 	bne  88634 <c2_locate+0x6a0>
   8861c:	01 00 00 00 	nop 
   88620:	a6 04 e0 01 	inc  %l3
   88624:	10 bf ff a0 	b  884a4 <c2_locate+0x510>
   88628:	a2 10 00 01 	mov  %g1, %l1
   8862c:	10 bf ff ee 	b  885e4 <c2_locate+0x650>
   88630:	c2 08 61 29 	ldub  [ %g1 + 0x129 ], %g1
   88634:	81 c7 e0 08 	ret 
   88638:	91 e8 20 00 	restore  %g0, 0, %o0
