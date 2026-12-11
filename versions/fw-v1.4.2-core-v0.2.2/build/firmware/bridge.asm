
D:\Tudi\Proiecte\c2proj\c2-exspark-loader\fw-v1.4.2\build\final\bridge.elf:     file format elf32-sparc


Disassembly of section .text:

00086d94 <c2_metadata>:
   86d94:	9d e3 bf 98 	save  %sp, -104, %sp
   86d98:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   86d9c:	82 10 60 d0 	or  %g1, 0xd0, %g1	! 17ef8d0 <c2_payload_end+0x1766e74>
   86da0:	c2 00 40 00 	ld  [ %g1 ], %g1
   86da4:	80 88 60 01 	btst  1, %g1
   86da8:	02 80 00 14 	be  86df8 <c2_metadata+0x64>
   86dac:	b8 10 20 00 	clr  %i4
   86db0:	03 00 00 9c 	sethi  %hi(0x27000), %g1
   86db4:	82 10 61 fc 	or  %g1, 0x1fc, %g1	! 271fc <c2_metadata-0x5fb98>
   86db8:	9f c0 40 00 	call  %g1
   86dbc:	01 00 00 00 	nop 
   86dc0:	03 00 5f 87 	sethi  %hi(0x17e1c00), %g1
   86dc4:	82 10 60 c4 	or  %g1, 0xc4, %g1	! 17e1cc4 <c2_payload_end+0x1759268>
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
   86dfc:	82 10 61 9c 	or  %g1, 0x19c, %g1	! d159c <c2_payload_end+0x48b40>
   86e00:	9f c0 40 00 	call  %g1
   86e04:	90 10 00 18 	mov  %i0, %o0
   86e08:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   86e0c:	82 10 60 d0 	or  %g1, 0xd0, %g1	! 17ef8d0 <c2_payload_end+0x1766e74>
   86e10:	fa 00 40 00 	ld  [ %g1 ], %i5
   86e14:	80 a7 20 00 	cmp  %i4, 0
   86e18:	02 80 00 17 	be  86e74 <c2_metadata+0xe0>
   86e1c:	b0 10 00 08 	mov  %o0, %i0
   86e20:	80 8f 60 01 	btst  1, %i5
   86e24:	02 80 00 14 	be  86e74 <c2_metadata+0xe0>
   86e28:	3b 00 5f 8c 	sethi  %hi(0x17e3000), %i5
   86e2c:	b8 17 60 3d 	or  %i5, 0x3d, %i4	! 17e303d <c2_payload_end+0x175a5e1>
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
   86f80:	03 00 02 22 	sethi  %hi(0x88800), %g1
   86f84:	82 10 61 c8 	or  %g1, 0x1c8, %g1	! 889c8 <magic.0>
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
   87010:	40 00 02 49 	call  87934 <c2_core>
   87014:	90 10 20 06 	mov  6, %o0
   87018:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   8701c:	82 10 60 d0 	or  %g1, 0xd0, %g1	! 17ef8d0 <c2_payload_end+0x1766e74>
   87020:	fa 00 40 00 	ld  [ %g1 ], %i5
   87024:	ba 0f 7f fc 	and  %i5, -4, %i5
   87028:	fa 20 40 00 	st  %i5, [ %g1 ]
   8702c:	80 a6 20 24 	cmp  %i0, 0x24
   87030:	32 80 00 17 	bne,a   8708c <c2_playback_open+0x80>
   87034:	90 10 00 18 	mov  %i0, %o0
   87038:	3b 00 5f 76 	sethi  %hi(0x17dd800), %i5
   8703c:	b8 17 60 2c 	or  %i5, 0x2c, %i4	! 17dd82c <c2_payload_end+0x1754dd0>
   87040:	f8 07 00 00 	ld  [ %i4 ], %i4
   87044:	80 a7 20 00 	cmp  %i4, 0
   87048:	22 80 00 11 	be,a   8708c <c2_playback_open+0x80>
   8704c:	90 10 00 18 	mov  %i0, %o0
   87050:	39 00 5f 75 	sethi  %hi(0x17dd400), %i4
   87054:	b8 17 23 cc 	or  %i4, 0x3cc, %i4	! 17dd7cc <c2_payload_end+0x1754d70>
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
   870a4:	82 10 60 d0 	or  %g1, 0xd0, %g1	! 17ef8d0 <c2_payload_end+0x1766e74>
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
   870f8:	ba 10 60 3d 	or  %g1, 0x3d, %i5	! 17e303d <c2_payload_end+0x175a5e1>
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
   87138:	82 10 60 d0 	or  %g1, 0xd0, %g1	! 17ef8d0 <c2_payload_end+0x1766e74>
   8713c:	fa 00 40 00 	ld  [ %g1 ], %i5
   87140:	ba 0f 7f fd 	and  %i5, -3, %i5
   87144:	fa 20 40 00 	st  %i5, [ %g1 ]
   87148:	81 c7 e0 08 	ret 
   8714c:	91 e8 00 08 	restore  %g0, %o0, %o0

00087150 <c2_idle>:
   87150:	9d e3 bf a0 	save  %sp, -96, %sp
   87154:	40 00 01 c1 	call  87858 <c2_context>
   87158:	01 00 00 00 	nop 
   8715c:	80 a2 20 00 	cmp  %o0, 0
   87160:	02 80 00 05 	be  87174 <c2_idle+0x24>
   87164:	92 10 00 19 	mov  %i1, %o1
   87168:	40 00 01 f3 	call  87934 <c2_core>
   8716c:	90 10 20 07 	mov  7, %o0
   87170:	92 10 00 19 	mov  %i1, %o1
   87174:	03 00 02 71 	sethi  %hi(0x9c400), %g1
   87178:	82 10 62 f8 	or  %g1, 0x2f8, %g1	! 9c6f8 <c2_payload_end+0x13c9c>
   8717c:	9f c0 40 00 	call  %g1
   87180:	90 10 00 18 	mov  %i0, %o0
   87184:	40 00 02 06 	call  8799c <c2_load_tick>
   87188:	b0 10 00 08 	mov  %o0, %i0
   8718c:	3b 00 5f be 	sethi  %hi(0x17ef800), %i5
   87190:	ba 17 60 d0 	or  %i5, 0xd0, %i5	! 17ef8d0 <c2_payload_end+0x1766e74>
   87194:	c2 07 40 00 	ld  [ %i5 ], %g1
   87198:	80 88 60 08 	btst  8, %g1
   8719c:	02 80 00 1f 	be  87218 <c2_idle+0xc8>
   871a0:	01 00 00 00 	nop 
   871a4:	c2 07 40 00 	ld  [ %i5 ], %g1
   871a8:	80 a0 60 1f 	cmp  %g1, 0x1f
   871ac:	08 80 00 1b 	bleu  87218 <c2_idle+0xc8>
   871b0:	01 00 00 00 	nop 
   871b4:	40 00 01 a9 	call  87858 <c2_context>
   871b8:	01 00 00 00 	nop 
   871bc:	80 a2 20 00 	cmp  %o0, 0
   871c0:	02 80 00 16 	be  87218 <c2_idle+0xc8>
   871c4:	01 00 00 00 	nop 
   871c8:	c2 07 40 00 	ld  [ %i5 ], %g1
   871cc:	82 08 7f e0 	and  %g1, -32, %g1
   871d0:	fa 00 60 d4 	ld  [ %g1 + 0xd4 ], %i5
   871d4:	80 8f 60 04 	btst  4, %i5
   871d8:	22 80 00 0b 	be,a   87204 <c2_idle+0xb4>
   871dc:	fa 00 60 34 	ld  [ %g1 + 0x34 ], %i5
   871e0:	ba 0f 7f fb 	and  %i5, -5, %i5
   871e4:	fa 20 60 d4 	st  %i5, [ %g1 + 0xd4 ]
   871e8:	03 00 5f c2 	sethi  %hi(0x17f0800), %g1
   871ec:	82 10 60 70 	or  %g1, 0x70, %g1	! 17f0870 <c2_payload_end+0x1767e14>
   871f0:	c2 08 40 00 	ldub  [ %g1 ], %g1
   871f4:	80 a0 00 01 	cmp  %g0, %g1
   871f8:	b0 40 20 00 	addx  %g0, 0, %i0
   871fc:	40 00 05 dd 	call  88970 <c2_repaint_tail>
   87200:	81 e8 00 00 	restore 
   87204:	80 a7 60 01 	cmp  %i5, 1
   87208:	12 80 00 04 	bne  87218 <c2_idle+0xc8>
   8720c:	01 00 00 00 	nop 
   87210:	40 00 05 db 	call  8897c <c2_sector_tail>
   87214:	91 e8 00 01 	restore  %g0, %g1, %o0
   87218:	81 c7 e0 08 	ret 
   8721c:	81 e8 00 00 	restore 

00087220 <c2_display>:
   87220:	9d e3 bf a0 	save  %sp, -96, %sp
   87224:	40 00 01 8d 	call  87858 <c2_context>
   87228:	01 00 00 00 	nop 
   8722c:	80 a2 20 00 	cmp  %o0, 0
   87230:	02 80 00 05 	be  87244 <c2_display+0x24>
   87234:	92 10 00 19 	mov  %i1, %o1
   87238:	40 00 01 bf 	call  87934 <c2_core>
   8723c:	90 10 20 07 	mov  7, %o0
   87240:	92 10 00 19 	mov  %i1, %o1
   87244:	03 00 02 70 	sethi  %hi(0x9c000), %g1
   87248:	82 10 63 38 	or  %g1, 0x338, %g1	! 9c338 <c2_payload_end+0x138dc>
   8724c:	9f c0 40 00 	call  %g1
   87250:	90 10 00 18 	mov  %i0, %o0
   87254:	81 c7 e0 08 	ret 
   87258:	91 e8 00 08 	restore  %g0, %o0, %o0

0008725c <c2_receive>:
   8725c:	9d e3 bf a0 	save  %sp, -96, %sp
   87260:	03 00 00 a4 	sethi  %hi(0x29000), %g1
   87264:	90 10 00 18 	mov  %i0, %o0
   87268:	82 10 63 68 	or  %g1, 0x368, %g1
   8726c:	9f c0 40 00 	call  %g1
   87270:	ba 10 00 18 	mov  %i0, %i5
   87274:	b0 92 20 00 	orcc  %o0, 0, %i0
   87278:	02 80 00 0f 	be  872b4 <c2_receive+0x58>
   8727c:	01 00 00 00 	nop 
   87280:	40 00 01 76 	call  87858 <c2_context>
   87284:	01 00 00 00 	nop 
   87288:	80 a2 20 00 	cmp  %o0, 0
   8728c:	02 80 00 0a 	be  872b4 <c2_receive+0x58>
   87290:	01 00 00 00 	nop 
   87294:	c2 0f 60 02 	ldub  [ %i5 + 2 ], %g1
   87298:	80 a0 60 01 	cmp  %g1, 1
   8729c:	12 80 00 04 	bne  872ac <c2_receive+0x50>
   872a0:	01 00 00 00 	nop 
   872a4:	40 00 01 a4 	call  87934 <c2_core>
   872a8:	90 10 20 06 	mov  6, %o0	! 6 <c2_metadata-0x86d8e>
   872ac:	40 00 01 a2 	call  87934 <c2_core>
   872b0:	90 10 20 07 	mov  7, %o0
   872b4:	81 c7 e0 08 	ret 
   872b8:	81 e8 00 00 	restore 

000872bc <c2_button>:
   872bc:	9d e3 bf a0 	save  %sp, -96, %sp
   872c0:	40 00 01 66 	call  87858 <c2_context>
   872c4:	01 00 00 00 	nop 
   872c8:	80 a2 20 00 	cmp  %o0, 0
   872cc:	02 80 00 0f 	be  87308 <c2_button+0x4c>
   872d0:	03 00 02 da 	sethi  %hi(0xb6800), %g1
   872d4:	82 0e 20 ff 	and  %i0, 0xff, %g1
   872d8:	80 a0 60 04 	cmp  %g1, 4
   872dc:	22 80 00 13 	be,a   87328 <c2_button+0x6c>
   872e0:	90 10 20 0c 	mov  0xc, %o0
   872e4:	18 80 00 0e 	bgu  8731c <c2_button+0x60>
   872e8:	80 a0 60 01 	cmp  %g1, 1
   872ec:	02 80 00 16 	be  87344 <c2_button+0x88>
   872f0:	80 a0 60 03 	cmp  %g1, 3
   872f4:	02 80 00 0d 	be  87328 <c2_button+0x6c>
   872f8:	90 10 20 0b 	mov  0xb, %o0
   872fc:	40 00 01 8e 	call  87934 <c2_core>
   87300:	90 10 20 06 	mov  6, %o0
   87304:	03 00 02 da 	sethi  %hi(0xb6800), %g1
   87308:	82 10 63 c8 	or  %g1, 0x3c8, %g1	! b6bc8 <c2_payload_end+0x2e16c>
   8730c:	9f c0 40 00 	call  %g1
   87310:	90 10 00 18 	mov  %i0, %o0
   87314:	81 c7 e0 08 	ret 
   87318:	91 e8 00 08 	restore  %g0, %o0, %o0
   8731c:	80 a0 60 05 	cmp  %g1, 5
   87320:	12 bf ff f7 	bne  872fc <c2_button+0x40>
   87324:	90 10 20 0d 	mov  0xd, %o0
   87328:	40 00 01 83 	call  87934 <c2_core>
   8732c:	01 00 00 00 	nop 
   87330:	80 a2 20 00 	cmp  %o0, 0
   87334:	02 bf ff f2 	be  872fc <c2_button+0x40>
   87338:	01 00 00 00 	nop 
   8733c:	81 c7 e0 08 	ret 
   87340:	81 e8 00 00 	restore 
   87344:	10 bf ff f9 	b  87328 <c2_button+0x6c>
   87348:	90 10 20 09 	mov  9, %o0

0008734c <c2_key>:
   8734c:	9d e3 bf a0 	save  %sp, -96, %sp
   87350:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   87354:	82 10 60 d0 	or  %g1, 0xd0, %g1	! 17ef8d0 <c2_payload_end+0x1766e74>
   87358:	fa 00 40 00 	ld  [ %g1 ], %i5
   8735c:	80 8f 60 08 	btst  8, %i5
   87360:	02 80 00 3f 	be  8745c <c2_key+0x110>
   87364:	01 00 00 00 	nop 
   87368:	fa 00 40 00 	ld  [ %g1 ], %i5
   8736c:	80 a7 60 1f 	cmp  %i5, 0x1f
   87370:	08 80 00 3b 	bleu  8745c <c2_key+0x110>
   87374:	01 00 00 00 	nop 
   87378:	fa 00 40 00 	ld  [ %g1 ], %i5
   8737c:	b8 0e 20 ff 	and  %i0, 0xff, %i4
   87380:	80 a7 20 0f 	cmp  %i4, 0xf
   87384:	12 80 00 0c 	bne  873b4 <c2_key+0x68>
   87388:	ba 0f 7f e0 	and  %i5, -32, %i5
   8738c:	c2 07 60 d4 	ld  [ %i5 + 0xd4 ], %g1
   87390:	80 88 60 01 	btst  1, %g1
   87394:	02 80 00 12 	be  873dc <c2_key+0x90>
   87398:	82 08 7f fe 	and  %g1, -2, %g1
   8739c:	90 10 20 04 	mov  4, %o0
   873a0:	c2 27 60 d4 	st  %g1, [ %i5 + 0xd4 ]
   873a4:	40 00 01 64 	call  87934 <c2_core>
   873a8:	01 00 00 00 	nop 
   873ac:	81 c7 e0 08 	ret 
   873b0:	81 e8 00 00 	restore 
   873b4:	80 a7 20 00 	cmp  %i4, 0
   873b8:	12 80 00 09 	bne  873dc <c2_key+0x90>
   873bc:	01 00 00 00 	nop 
   873c0:	c2 07 60 d4 	ld  [ %i5 + 0xd4 ], %g1
   873c4:	80 88 60 02 	btst  2, %g1
   873c8:	02 80 00 05 	be  873dc <c2_key+0x90>
   873cc:	82 08 7f fd 	and  %g1, -3, %g1
   873d0:	90 10 20 0e 	mov  0xe, %o0
   873d4:	10 bf ff f4 	b  873a4 <c2_key+0x58>
   873d8:	c2 27 60 d4 	st  %g1, [ %i5 + 0xd4 ]
   873dc:	40 00 01 1f 	call  87858 <c2_context>
   873e0:	01 00 00 00 	nop 
   873e4:	80 a2 20 00 	cmp  %o0, 0
   873e8:	02 80 00 1d 	be  8745c <c2_key+0x110>
   873ec:	80 a7 20 0a 	cmp  %i4, 0xa
   873f0:	12 80 00 09 	bne  87414 <c2_key+0xc8>
   873f4:	80 a7 20 0f 	cmp  %i4, 0xf
   873f8:	c2 07 60 d4 	ld  [ %i5 + 0xd4 ], %g1
   873fc:	80 88 60 01 	btst  1, %g1
   87400:	12 bf ff eb 	bne  873ac <c2_key+0x60>
   87404:	82 10 60 01 	or  %g1, 1, %g1
   87408:	90 10 20 03 	mov  3, %o0
   8740c:	10 bf ff e6 	b  873a4 <c2_key+0x58>
   87410:	c2 27 60 d4 	st  %g1, [ %i5 + 0xd4 ]
   87414:	02 bf ff e6 	be  873ac <c2_key+0x60>
   87418:	80 a7 20 0b 	cmp  %i4, 0xb
   8741c:	12 80 00 10 	bne  8745c <c2_key+0x110>
   87420:	01 00 00 00 	nop 
   87424:	c2 07 60 d4 	ld  [ %i5 + 0xd4 ], %g1
   87428:	80 88 60 02 	btst  2, %g1
   8742c:	12 80 00 19 	bne  87490 <c2_key+0x144>
   87430:	01 00 00 00 	nop 
   87434:	40 00 01 40 	call  87934 <c2_core>
   87438:	90 10 20 0a 	mov  0xa, %o0	! a <c2_metadata-0x86d8a>
   8743c:	80 a2 20 00 	cmp  %o0, 0
   87440:	02 80 00 07 	be  8745c <c2_key+0x110>
   87444:	01 00 00 00 	nop 
   87448:	c2 07 60 d4 	ld  [ %i5 + 0xd4 ], %g1
   8744c:	82 10 60 02 	or  %g1, 2, %g1
   87450:	c2 27 60 d4 	st  %g1, [ %i5 + 0xd4 ]
   87454:	81 c7 e0 08 	ret 
   87458:	81 e8 00 00 	restore 
   8745c:	40 00 00 ff 	call  87858 <c2_context>
   87460:	01 00 00 00 	nop 
   87464:	80 a2 20 00 	cmp  %o0, 0
   87468:	02 80 00 05 	be  8747c <c2_key+0x130>
   8746c:	90 10 00 18 	mov  %i0, %o0
   87470:	40 00 01 31 	call  87934 <c2_core>
   87474:	90 10 20 06 	mov  6, %o0
   87478:	90 10 00 18 	mov  %i0, %o0
   8747c:	03 00 02 db 	sethi  %hi(0xb6c00), %g1
   87480:	82 10 63 60 	or  %g1, 0x360, %g1	! b6f60 <c2_payload_end+0x2e504>
   87484:	9f c0 40 00 	call  %g1
   87488:	92 10 00 19 	mov  %i1, %o1
   8748c:	b0 10 00 08 	mov  %o0, %i0
   87490:	81 c7 e0 08 	ret 
   87494:	81 e8 00 00 	restore 

00087498 <be32>:
   87498:	c2 0a 00 00 	ldub  [ %o0 ], %g1
   8749c:	83 28 60 18 	sll  %g1, 0x18, %g1
   874a0:	da 0a 20 01 	ldub  [ %o0 + 1 ], %o5
   874a4:	9b 2b 60 10 	sll  %o5, 0x10, %o5
   874a8:	9a 13 40 01 	or  %o5, %g1, %o5
   874ac:	c2 0a 20 02 	ldub  [ %o0 + 2 ], %g1
   874b0:	d0 0a 20 03 	ldub  [ %o0 + 3 ], %o0
   874b4:	83 28 60 08 	sll  %g1, 8, %g1
   874b8:	82 10 40 0d 	or  %g1, %o5, %g1
   874bc:	81 c3 e0 08 	retl 
   874c0:	90 12 00 01 	or  %o0, %g1, %o0

000874c4 <service_read>:
   874c4:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   874c8:	82 10 60 d0 	or  %g1, 0xd0, %g1	! 17ef8d0 <c2_payload_end+0x1766e74>
   874cc:	d8 00 40 00 	ld  [ %g1 ], %o4
   874d0:	80 8b 20 08 	btst  8, %o4
   874d4:	02 80 00 28 	be  87574 <service_read+0xb0>
   874d8:	9a 10 20 00 	clr  %o5
   874dc:	d8 00 40 00 	ld  [ %g1 ], %o4
   874e0:	80 a3 20 1f 	cmp  %o4, 0x1f
   874e4:	08 80 00 24 	bleu  87574 <service_read+0xb0>
   874e8:	96 1a e0 01 	xor  %o3, 1, %o3
   874ec:	90 1a 20 01 	xor  %o0, 1, %o0
   874f0:	80 a0 00 08 	cmp  %g0, %o0
   874f4:	98 40 20 00 	addx  %g0, 0, %o4
   874f8:	80 a0 00 0b 	cmp  %g0, %o3
   874fc:	9a 40 20 00 	addx  %g0, 0, %o5
   87500:	80 93 00 0d 	orcc  %o4, %o5, %g0
   87504:	12 80 00 1c 	bne  87574 <service_read+0xb0>
   87508:	9a 10 20 00 	clr  %o5
   8750c:	1b 00 00 ff 	sethi  %hi(0x3fc00), %o5
   87510:	9a 13 63 ff 	or  %o5, 0x3ff, %o5	! 3ffff <c2_metadata-0x46d95>
   87514:	80 a3 40 09 	cmp  %o5, %o1
   87518:	2a 80 00 17 	bcs,a   87574 <service_read+0xb0>
   8751c:	9a 10 20 00 	clr  %o5
   87520:	c2 00 40 00 	ld  [ %g1 ], %g1
   87524:	82 08 7f e0 	and  %g1, -32, %g1
   87528:	96 00 63 78 	add  %g1, 0x378, %o3
   8752c:	80 a2 80 0b 	cmp  %o2, %o3
   87530:	0a 80 00 11 	bcs  87574 <service_read+0xb0>
   87534:	9a 10 20 00 	clr  %o5
   87538:	d8 00 60 b8 	ld  [ %g1 + 0xb8 ], %o4
   8753c:	98 03 3e 00 	add  %o4, -512, %o4
   87540:	98 03 00 0b 	add  %o4, %o3, %o4
   87544:	80 a2 80 0c 	cmp  %o2, %o4
   87548:	18 80 00 0b 	bgu  87574 <service_read+0xb0>
   8754c:	01 00 00 00 	nop 
   87550:	d8 00 60 34 	ld  [ %g1 + 0x34 ], %o4
   87554:	80 a3 20 00 	cmp  %o4, 0
   87558:	32 80 00 09 	bne,a   8757c <service_read+0xb8>
   8755c:	d6 00 60 2c 	ld  [ %g1 + 0x2c ], %o3
   87560:	9a 10 20 01 	mov  1, %o5
   87564:	d2 20 60 2c 	st  %o1, [ %g1 + 0x2c ]
   87568:	d4 20 60 30 	st  %o2, [ %g1 + 0x30 ]
   8756c:	da 20 60 34 	st  %o5, [ %g1 + 0x34 ]
   87570:	9a 10 20 02 	mov  2, %o5
   87574:	81 c3 e0 08 	retl 
   87578:	90 10 00 0d 	mov  %o5, %o0
   8757c:	80 a2 40 0b 	cmp  %o1, %o3
   87580:	12 bf ff fd 	bne  87574 <service_read+0xb0>
   87584:	9a 10 20 00 	clr  %o5
   87588:	d6 00 60 30 	ld  [ %g1 + 0x30 ], %o3
   8758c:	80 a2 80 0b 	cmp  %o2, %o3
   87590:	12 bf ff f9 	bne  87574 <service_read+0xb0>
   87594:	80 a3 20 01 	cmp  %o4, 1
   87598:	22 bf ff f7 	be,a   87574 <service_read+0xb0>
   8759c:	9a 10 20 02 	mov  2, %o5
   875a0:	98 1b 20 02 	xor  %o4, 2, %o4
   875a4:	c0 20 60 34 	clr  [ %g1 + 0x34 ]
   875a8:	80 a0 00 0c 	cmp  %g0, %o4
   875ac:	10 bf ff f2 	b  87574 <service_read+0xb0>
   875b0:	9a 60 3f ff 	subx  %g0, -1, %o5

000875b4 <service_restore>:
   875b4:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   875b8:	82 10 60 d0 	or  %g1, 0xd0, %g1	! 17ef8d0 <c2_payload_end+0x1766e74>
   875bc:	da 00 40 00 	ld  [ %g1 ], %o5
   875c0:	80 8b 60 08 	btst  8, %o5
   875c4:	02 80 00 0b 	be  875f0 <service_restore+0x3c>
   875c8:	01 00 00 00 	nop 
   875cc:	da 00 40 00 	ld  [ %g1 ], %o5
   875d0:	80 a3 60 1f 	cmp  %o5, 0x1f
   875d4:	08 80 00 07 	bleu  875f0 <service_restore+0x3c>
   875d8:	01 00 00 00 	nop 
   875dc:	c2 00 40 00 	ld  [ %g1 ], %g1
   875e0:	82 08 7f e0 	and  %g1, -32, %g1
   875e4:	da 00 60 d4 	ld  [ %g1 + 0xd4 ], %o5
   875e8:	9a 13 60 04 	or  %o5, 4, %o5
   875ec:	da 20 60 d4 	st  %o5, [ %g1 + 0xd4 ]
   875f0:	81 c3 e0 08 	retl 
   875f4:	01 00 00 00 	nop 

000875f8 <fail>:
   875f8:	9d e3 bf a0 	save  %sp, -96, %sp
   875fc:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   87600:	82 10 60 d0 	or  %g1, 0xd0, %g1	! 17ef8d0 <c2_payload_end+0x1766e74>
   87604:	fa 00 40 00 	ld  [ %g1 ], %i5
   87608:	80 a7 60 1f 	cmp  %i5, 0x1f
   8760c:	28 80 00 0a 	bleu,a   87634 <fail+0x3c>
   87610:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   87614:	c2 00 40 00 	ld  [ %g1 ], %g1
   87618:	82 08 7f e0 	and  %g1, -32, %g1
   8761c:	d0 00 60 d0 	ld  [ %g1 + 0xd0 ], %o0
   87620:	03 00 03 62 	sethi  %hi(0xd8800), %g1
   87624:	82 10 62 d8 	or  %g1, 0x2d8, %g1	! d8ad8 <c2_payload_end+0x5007c>
   87628:	9f c0 40 00 	call  %g1
   8762c:	01 00 00 00 	nop 
   87630:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   87634:	82 10 60 d0 	or  %g1, 0xd0, %g1	! 17ef8d0 <c2_payload_end+0x1766e74>
   87638:	fa 00 40 00 	ld  [ %g1 ], %i5
   8763c:	ba 0f 60 1f 	and  %i5, 0x1f, %i5
   87640:	fa 20 40 00 	st  %i5, [ %g1 ]
   87644:	fa 00 40 00 	ld  [ %g1 ], %i5
   87648:	ba 0f 7f e5 	and  %i5, -27, %i5
   8764c:	ba 17 60 10 	or  %i5, 0x10, %i5
   87650:	fa 20 40 00 	st  %i5, [ %g1 ]
   87654:	81 c7 e0 08 	ret 
   87658:	81 e8 00 00 	restore 

0008765c <c2_crc>:
   8765c:	1b 3b 6e 20 	sethi  %hi(0xedb88000), %o5
   87660:	82 10 20 00 	clr  %g1
   87664:	9a 13 63 20 	or  %o5, 0x320, %o5
   87668:	80 a2 80 01 	cmp  %o2, %g1
   8766c:	32 80 00 04 	bne,a   8767c <c2_crc+0x20>
   87670:	d8 0a 40 01 	ldub  [ %o1 + %g1 ], %o4
   87674:	81 c3 e0 08 	retl 
   87678:	01 00 00 00 	nop 
   8767c:	90 1a 00 0c 	xor  %o0, %o4, %o0
   87680:	98 10 20 08 	mov  8, %o4
   87684:	97 32 20 01 	srl  %o0, 1, %o3
   87688:	98 83 3f ff 	addcc  %o4, -1, %o4
   8768c:	90 0a 20 01 	and  %o0, 1, %o0
   87690:	90 20 00 08 	neg  %o0
   87694:	90 0a 00 0d 	and  %o0, %o5, %o0
   87698:	12 bf ff fb 	bne  87684 <c2_crc+0x28>
   8769c:	90 1a c0 08 	xor  %o3, %o0, %o0
   876a0:	10 bf ff f2 	b  87668 <c2_crc+0xc>
   876a4:	82 00 60 01 	inc  %g1

000876a8 <header>:
   876a8:	9d e3 bf a0 	save  %sp, -96, %sp
   876ac:	3b 00 02 22 	sethi  %hi(0x88800), %i5
   876b0:	82 10 20 00 	clr  %g1
   876b4:	ba 17 61 d0 	or  %i5, 0x1d0, %i5
   876b8:	f6 0e 40 01 	ldub  [ %i1 + %g1 ], %i3
   876bc:	f8 0f 40 01 	ldub  [ %i5 + %g1 ], %i4
   876c0:	80 a6 c0 1c 	cmp  %i3, %i4
   876c4:	02 80 00 04 	be  876d4 <header+0x2c>
   876c8:	82 00 60 01 	inc  %g1
   876cc:	81 c7 e0 08 	ret 
   876d0:	91 e8 20 00 	restore  %g0, 0, %o0
   876d4:	80 a0 60 08 	cmp  %g1, 8
   876d8:	32 bf ff f9 	bne,a   876bc <header+0x14>
   876dc:	f6 0e 40 01 	ldub  [ %i1 + %g1 ], %i3
   876e0:	3b 00 02 22 	sethi  %hi(0x88800), %i5
   876e4:	82 10 20 00 	clr  %g1
   876e8:	b8 06 60 08 	add  %i1, 8, %i4
   876ec:	ba 17 62 10 	or  %i5, 0x210, %i5
   876f0:	f4 0f 00 01 	ldub  [ %i4 + %g1 ], %i2
   876f4:	f6 0f 40 01 	ldub  [ %i5 + %g1 ], %i3
   876f8:	80 a6 80 1b 	cmp  %i2, %i3
   876fc:	12 bf ff f4 	bne  876cc <header+0x24>
   87700:	82 00 60 01 	inc  %g1
   87704:	80 a0 60 20 	cmp  %g1, 0x20
   87708:	32 bf ff fb 	bne,a   876f4 <header+0x4c>
   8770c:	f4 0f 00 01 	ldub  [ %i4 + %g1 ], %i2
   87710:	7f ff ff 62 	call  87498 <be32>
   87714:	90 06 60 28 	add  %i1, 0x28, %o0
   87718:	80 a2 20 01 	cmp  %o0, 1
   8771c:	12 bf ff ec 	bne  876cc <header+0x24>
   87720:	01 00 00 00 	nop 
   87724:	7f ff ff 5d 	call  87498 <be32>
   87728:	90 06 60 2c 	add  %i1, 0x2c, %o0
   8772c:	80 a2 20 50 	cmp  %o0, 0x50
   87730:	12 bf ff e7 	bne  876cc <header+0x24>
   87734:	01 00 00 00 	nop 
   87738:	7f ff ff 58 	call  87498 <be32>
   8773c:	90 06 60 4c 	add  %i1, 0x4c, %o0
   87740:	80 a2 20 00 	cmp  %o0, 0
   87744:	12 bf ff e2 	bne  876cc <header+0x24>
   87748:	01 00 00 00 	nop 
   8774c:	7f ff ff 53 	call  87498 <be32>
   87750:	90 06 60 40 	add  %i1, 0x40, %o0
   87754:	e0 06 20 ac 	ld  [ %i0 + 0xac ], %l0
   87758:	80 a2 00 10 	cmp  %o0, %l0
   8775c:	12 bf ff dc 	bne  876cc <header+0x24>
   87760:	01 00 00 00 	nop 
   87764:	7f ff ff 4d 	call  87498 <be32>
   87768:	90 06 60 48 	add  %i1, 0x48, %o0
   8776c:	94 10 20 48 	mov  0x48, %o2
   87770:	ba 10 00 08 	mov  %o0, %i5
   87774:	92 10 00 19 	mov  %i1, %o1
   87778:	7f ff ff b9 	call  8765c <c2_crc>
   8777c:	90 10 3f ff 	mov  -1, %o0
   87780:	82 38 00 08 	xnor  %g0, %o0, %g1
   87784:	80 a7 40 01 	cmp  %i5, %g1
   87788:	12 bf ff d1 	bne  876cc <header+0x24>
   8778c:	01 00 00 00 	nop 
   87790:	7f ff ff 42 	call  87498 <be32>
   87794:	90 06 60 30 	add  %i1, 0x30, %o0
   87798:	b8 10 00 08 	mov  %o0, %i4
   8779c:	d0 26 20 bc 	st  %o0, [ %i0 + 0xbc ]
   877a0:	7f ff ff 3e 	call  87498 <be32>
   877a4:	90 06 60 34 	add  %i1, 0x34, %o0
   877a8:	d0 26 20 b8 	st  %o0, [ %i0 + 0xb8 ]
   877ac:	b6 10 00 08 	mov  %o0, %i3
   877b0:	7f ff ff 3a 	call  87498 <be32>
   877b4:	90 06 60 38 	add  %i1, 0x38, %o0
   877b8:	d0 26 20 c0 	st  %o0, [ %i0 + 0xc0 ]
   877bc:	b4 10 00 08 	mov  %o0, %i2
   877c0:	7f ff ff 36 	call  87498 <be32>
   877c4:	90 06 60 3c 	add  %i1, 0x3c, %o0
   877c8:	d0 26 20 c4 	st  %o0, [ %i0 + 0xc4 ]
   877cc:	ba 10 00 08 	mov  %o0, %i5
   877d0:	7f ff ff 32 	call  87498 <be32>
   877d4:	90 06 60 44 	add  %i1, 0x44, %o0
   877d8:	b2 07 3f ff 	add  %i4, -1, %i1
   877dc:	03 00 00 07 	sethi  %hi(0x1c00), %g1
   877e0:	82 10 63 ff 	or  %g1, 0x3ff, %g1	! 1fff <c2_metadata-0x84d95>
   877e4:	80 a6 40 01 	cmp  %i1, %g1
   877e8:	18 bf ff b9 	bgu  876cc <header+0x24>
   877ec:	d0 26 20 c8 	st  %o0, [ %i0 + 0xc8 ]
   877f0:	80 a6 c0 1c 	cmp  %i3, %i4
   877f4:	0a bf ff b6 	bcs  876cc <header+0x24>
   877f8:	03 00 00 14 	sethi  %hi(0x5000), %g1
   877fc:	80 a0 40 1b 	cmp  %g1, %i3
   87800:	0a bf ff b3 	bcs  876cc <header+0x24>
   87804:	80 a7 00 1a 	cmp  %i4, %i2
   87808:	08 bf ff b1 	bleu  876cc <header+0x24>
   8780c:	b6 17 00 1b 	or  %i4, %i3, %i3
   87810:	b4 0e a0 03 	and  %i2, 3, %i2
   87814:	b6 0e e0 07 	and  %i3, 7, %i3
   87818:	80 96 c0 1a 	orcc  %i3, %i2, %g0
   8781c:	12 bf ff ac 	bne  876cc <header+0x24>
   87820:	80 a7 61 00 	cmp  %i5, 0x100
   87824:	18 80 00 03 	bgu  87830 <header+0x188>
   87828:	82 10 20 01 	mov  1, %g1
   8782c:	82 10 20 00 	clr  %g1
   87830:	80 88 60 01 	btst  1, %g1
   87834:	12 bf ff a6 	bne  876cc <header+0x24>
   87838:	b8 07 20 50 	add  %i4, 0x50, %i4
   8783c:	bb 2f 60 03 	sll  %i5, 3, %i5
   87840:	ba 07 40 1c 	add  %i5, %i4, %i5
   87844:	ba 1f 40 10 	xor  %i5, %l0, %i5
   87848:	80 a0 00 1d 	cmp  %g0, %i5
   8784c:	b0 60 3f ff 	subx  %g0, -1, %i0
   87850:	81 c7 e0 08 	ret 
   87854:	81 e8 00 00 	restore 

00087858 <c2_context>:
   87858:	03 00 5f 76 	sethi  %hi(0x17dd800), %g1
   8785c:	9a 10 60 4c 	or  %g1, 0x4c, %o5	! 17dd84c <c2_payload_end+0x1754df0>
   87860:	da 03 40 00 	ld  [ %o5 ], %o5
   87864:	80 a3 60 01 	cmp  %o5, 1
   87868:	12 80 00 31 	bne  8792c <c2_context+0xd4>
   8786c:	90 10 20 00 	clr  %o0
   87870:	9a 10 60 2c 	or  %g1, 0x2c, %o5
   87874:	da 03 40 00 	ld  [ %o5 ], %o5
   87878:	80 a3 60 00 	cmp  %o5, 0
   8787c:	02 80 00 2c 	be  8792c <c2_context+0xd4>
   87880:	1b 00 5f 75 	sethi  %hi(0x17dd400), %o5
   87884:	9a 13 63 cc 	or  %o5, 0x3cc, %o5	! 17dd7cc <c2_payload_end+0x1754d70>
   87888:	da 03 40 00 	ld  [ %o5 ], %o5
   8788c:	80 a3 60 00 	cmp  %o5, 0
   87890:	02 80 00 27 	be  8792c <c2_context+0xd4>
   87894:	82 10 61 7c 	or  %g1, 0x17c, %g1
   87898:	c2 00 40 00 	ld  [ %g1 ], %g1
   8789c:	80 a0 60 01 	cmp  %g1, 1
   878a0:	12 80 00 23 	bne  8792c <c2_context+0xd4>
   878a4:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   878a8:	82 10 60 b0 	or  %g1, 0xb0, %g1	! 17ef8b0 <c2_payload_end+0x1766e54>
   878ac:	c2 00 40 00 	ld  [ %g1 ], %g1
   878b0:	80 a0 60 00 	cmp  %g1, 0
   878b4:	12 80 00 1e 	bne  8792c <c2_context+0xd4>
   878b8:	03 00 5f c1 	sethi  %hi(0x17f0400), %g1
   878bc:	9a 10 63 c8 	or  %g1, 0x3c8, %o5	! 17f07c8 <c2_payload_end+0x1767d6c>
   878c0:	da 0b 40 00 	ldub  [ %o5 ], %o5
   878c4:	80 a3 60 00 	cmp  %o5, 0
   878c8:	12 80 00 19 	bne  8792c <c2_context+0xd4>
   878cc:	9a 10 63 8b 	or  %g1, 0x38b, %o5
   878d0:	da 0b 40 00 	ldub  [ %o5 ], %o5
   878d4:	80 a3 60 00 	cmp  %o5, 0
   878d8:	12 80 00 15 	bne  8792c <c2_context+0xd4>
   878dc:	82 10 63 8d 	or  %g1, 0x38d, %g1
   878e0:	c2 08 40 00 	ldub  [ %g1 ], %g1
   878e4:	80 a0 60 00 	cmp  %g1, 0
   878e8:	12 80 00 11 	bne  8792c <c2_context+0xd4>
   878ec:	03 00 5f c2 	sethi  %hi(0x17f0800), %g1
   878f0:	82 10 60 21 	or  %g1, 0x21, %g1	! 17f0821 <c2_payload_end+0x1767dc5>
   878f4:	c2 08 40 00 	ldub  [ %g1 ], %g1
   878f8:	80 a0 60 00 	cmp  %g1, 0
   878fc:	12 80 00 0c 	bne  8792c <c2_context+0xd4>
   87900:	03 00 5f b8 	sethi  %hi(0x17ee000), %g1
   87904:	82 10 61 80 	or  %g1, 0x180, %g1	! 17ee180 <c2_payload_end+0x1765724>
   87908:	c2 00 40 00 	ld  [ %g1 ], %g1
   8790c:	80 a0 7f ff 	cmp  %g1, -1
   87910:	12 80 00 07 	bne  8792c <c2_context+0xd4>
   87914:	03 00 5f 87 	sethi  %hi(0x17e1c00), %g1
   87918:	82 10 60 ec 	or  %g1, 0xec, %g1	! 17e1cec <c2_payload_end+0x1759290>
   8791c:	c2 00 40 00 	ld  [ %g1 ], %g1
   87920:	82 38 00 01 	xnor  %g0, %g1, %g1
   87924:	80 a0 00 01 	cmp  %g0, %g1
   87928:	90 60 3f ff 	subx  %g0, -1, %o0
   8792c:	81 c3 e0 08 	retl 
   87930:	01 00 00 00 	nop 

00087934 <c2_core>:
   87934:	9d e3 bf a0 	save  %sp, -96, %sp
   87938:	3b 00 5f be 	sethi  %hi(0x17ef800), %i5
   8793c:	ba 17 60 d0 	or  %i5, 0xd0, %i5	! 17ef8d0 <c2_payload_end+0x1766e74>
   87940:	c2 07 40 00 	ld  [ %i5 ], %g1
   87944:	fa 07 40 00 	ld  [ %i5 ], %i5
   87948:	80 8f 60 08 	btst  8, %i5
   8794c:	02 80 00 12 	be  87994 <c2_core+0x60>
   87950:	80 a0 60 1f 	cmp  %g1, 0x1f
   87954:	08 80 00 10 	bleu  87994 <c2_core+0x60>
   87958:	82 08 7f e0 	and  %g1, -32, %g1
   8795c:	80 a6 20 08 	cmp  %i0, 8
   87960:	fa 00 60 c0 	ld  [ %g1 + 0xc0 ], %i5
   87964:	82 00 63 28 	add  %g1, 0x328, %g1
   87968:	12 80 00 08 	bne  87988 <c2_core+0x54>
   8796c:	ba 07 60 50 	add  %i5, 0x50, %i5
   87970:	11 00 02 22 	sethi  %hi(0x88800), %o0
   87974:	90 12 21 d8 	or  %o0, 0x1d8, %o0	! 889d8 <services>
   87978:	9f c0 40 1d 	call  %g1 + %i5
   8797c:	92 10 00 18 	mov  %i0, %o1
   87980:	81 c7 e0 08 	ret 
   87984:	91 e8 00 08 	restore  %g0, %o0, %o0
   87988:	11 00 02 22 	sethi  %hi(0x88800), %o0
   8798c:	10 bf ff fb 	b  87978 <c2_core+0x44>
   87990:	90 12 21 f8 	or  %o0, 0x1f8, %o0	! 889f8 <api>
   87994:	81 c7 e0 08 	ret 
   87998:	91 e8 20 00 	restore  %g0, 0, %o0

0008799c <c2_load_tick>:
   8799c:	9d e3 bc 68 	save  %sp, -920, %sp
   879a0:	7f ff ff ae 	call  87858 <c2_context>
   879a4:	01 00 00 00 	nop 
   879a8:	80 a2 20 00 	cmp  %o0, 0
   879ac:	02 80 00 2d 	be  87a60 <c2_load_tick+0xc4>
   879b0:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   879b4:	82 10 60 d0 	or  %g1, 0xd0, %g1	! 17ef8d0 <c2_payload_end+0x1766e74>
   879b8:	fa 00 40 00 	ld  [ %g1 ], %i5
   879bc:	80 8f 60 08 	btst  8, %i5
   879c0:	fa 00 40 00 	ld  [ %g1 ], %i5
   879c4:	02 80 00 0c 	be  879f4 <c2_load_tick+0x58>
   879c8:	80 8f 60 02 	btst  2, %i5
   879cc:	02 80 00 08 	be  879ec <c2_load_tick+0x50>
   879d0:	b0 10 20 05 	mov  5, %i0
   879d4:	fa 00 40 00 	ld  [ %g1 ], %i5
   879d8:	90 10 20 02 	mov  2, %o0
   879dc:	ba 0f 7f fd 	and  %i5, -3, %i5
   879e0:	fa 20 40 00 	st  %i5, [ %g1 ]
   879e4:	7f ff ff d4 	call  87934 <c2_core>
   879e8:	b0 10 20 05 	mov  5, %i0
   879ec:	7f ff ff d2 	call  87934 <c2_core>
   879f0:	81 e8 00 00 	restore 
   879f4:	02 80 01 24 	be  87e84 <c2_load_tick+0x4e8>
   879f8:	01 00 00 00 	nop 
   879fc:	f8 00 40 00 	ld  [ %g1 ], %i4
   87a00:	b8 8f 20 10 	andcc  %i4, 0x10, %i4
   87a04:	12 80 01 20 	bne  87e84 <c2_load_tick+0x4e8>
   87a08:	01 00 00 00 	nop 
   87a0c:	fa 00 40 00 	ld  [ %g1 ], %i5
   87a10:	80 a7 60 1f 	cmp  %i5, 0x1f
   87a14:	38 80 00 4e 	bgu,a   87b4c <c2_load_tick+0x1b0>
   87a18:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   87a1c:	fa 00 40 00 	ld  [ %g1 ], %i5
   87a20:	b4 07 bc d8 	add  %fp, -808, %i2
   87a24:	ba 17 60 04 	or  %i5, 4, %i5
   87a28:	90 10 00 1a 	mov  %i2, %o0
   87a2c:	fa 20 40 00 	st  %i5, [ %g1 ]
   87a30:	40 00 02 26 	call  882c8 <c2_locate>
   87a34:	01 00 00 00 	nop 
   87a38:	80 a2 20 00 	cmp  %o0, 0
   87a3c:	02 80 00 07 	be  87a58 <c2_load_tick+0xbc>
   87a40:	92 07 be 00 	add  %fp, -512, %o1
   87a44:	7f ff ff 19 	call  876a8 <header>
   87a48:	90 10 00 1a 	mov  %i2, %o0
   87a4c:	80 a2 20 00 	cmp  %o0, 0
   87a50:	12 80 00 06 	bne  87a68 <c2_load_tick+0xcc>
   87a54:	82 10 00 1a 	mov  %i2, %g1
   87a58:	7f ff fe e8 	call  875f8 <fail>
   87a5c:	01 00 00 00 	nop 
   87a60:	81 c7 e0 08 	ret 
   87a64:	81 e8 00 00 	restore 
   87a68:	ba 07 bd 28 	add  %fp, -728, %i5
   87a6c:	f6 08 61 28 	ldub  [ %g1 + 0x128 ], %i3
   87a70:	f6 28 60 d8 	stb  %i3, [ %g1 + 0xd8 ]
   87a74:	82 00 60 01 	inc  %g1
   87a78:	80 a0 40 1d 	cmp  %g1, %i5
   87a7c:	32 bf ff fd 	bne,a   87a70 <c2_load_tick+0xd4>
   87a80:	f6 08 61 28 	ldub  [ %g1 + 0x128 ], %i3
   87a84:	c2 07 bd 84 	ld  [ %fp + -636 ], %g1
   87a88:	fa 07 bd 90 	ld  [ %fp + -624 ], %i5
   87a8c:	ba 07 60 50 	add  %i5, 0x50, %i5
   87a90:	80 a7 40 01 	cmp  %i5, %g1
   87a94:	2a 80 00 02 	bcs,a   87a9c <c2_load_tick+0x100>
   87a98:	ba 10 00 01 	mov  %g1, %i5
   87a9c:	03 00 03 62 	sethi  %hi(0xd8800), %g1
   87aa0:	82 10 62 b4 	or  %g1, 0x2b4, %g1	! d8ab4 <c2_payload_end+0x50058>
   87aa4:	9f c0 40 00 	call  %g1
   87aa8:	90 07 63 47 	add  %i5, 0x347, %o0
   87aac:	80 a2 20 00 	cmp  %o0, 0
   87ab0:	02 bf ff ea 	be  87a58 <c2_load_tick+0xbc>
   87ab4:	80 8a 20 07 	btst  7, %o0
   87ab8:	12 80 00 0d 	bne  87aec <c2_load_tick+0x150>
   87abc:	03 00 5f cd 	sethi  %hi(0x17f3400), %g1
   87ac0:	82 10 60 9f 	or  %g1, 0x9f, %g1	! 17f349f <c2_payload_end+0x176aa43>
   87ac4:	80 a0 40 08 	cmp  %g1, %o0
   87ac8:	1a 80 00 09 	bcc  87aec <c2_load_tick+0x150>
   87acc:	82 02 20 1f 	add  %o0, 0x1f, %g1
   87ad0:	37 00 5f ea 	sethi  %hi(0x17fa800), %i3
   87ad4:	82 08 7f e0 	and  %g1, -32, %g1
   87ad8:	b6 16 e1 78 	or  %i3, 0x178, %i3
   87adc:	b6 26 c0 1d 	sub  %i3, %i5, %i3
   87ae0:	80 a6 c0 01 	cmp  %i3, %g1
   87ae4:	1a 80 00 0a 	bcc  87b0c <c2_load_tick+0x170>
   87ae8:	ba 10 20 00 	clr  %i5
   87aec:	3b 00 5f be 	sethi  %hi(0x17ef800), %i5
   87af0:	ba 17 60 d0 	or  %i5, 0xd0, %i5	! 17ef8d0 <c2_payload_end+0x1766e74>
   87af4:	c2 07 40 00 	ld  [ %i5 ], %g1
   87af8:	82 08 7f ed 	and  %g1, -19, %g1
   87afc:	82 10 60 10 	or  %g1, 0x10, %g1
   87b00:	c2 27 40 00 	st  %g1, [ %i5 ]
   87b04:	81 c7 e0 08 	ret 
   87b08:	81 e8 00 00 	restore 
   87b0c:	f6 0e 80 1d 	ldub  [ %i2 + %i5 ], %i3
   87b10:	f6 28 40 1d 	stb  %i3, [ %g1 + %i5 ]
   87b14:	ba 07 60 01 	inc  %i5
   87b18:	80 a7 63 28 	cmp  %i5, 0x328
   87b1c:	32 bf ff fd 	bne,a   87b10 <c2_load_tick+0x174>
   87b20:	f6 0e 80 1d 	ldub  [ %i2 + %i5 ], %i3
   87b24:	c0 20 60 b4 	clr  [ %g1 + 0xb4 ]
   87b28:	d0 20 60 d0 	st  %o0, [ %g1 + 0xd0 ]
   87b2c:	c0 20 60 d4 	clr  [ %g1 + 0xd4 ]
   87b30:	37 00 5f be 	sethi  %hi(0x17ef800), %i3
   87b34:	b6 16 e0 d0 	or  %i3, 0xd0, %i3	! 17ef8d0 <c2_payload_end+0x1766e74>
   87b38:	fa 06 c0 00 	ld  [ %i3 ], %i5
   87b3c:	ba 0f 60 1f 	and  %i5, 0x1f, %i5
   87b40:	82 17 40 01 	or  %i5, %g1, %g1
   87b44:	c2 26 c0 00 	st  %g1, [ %i3 ]
   87b48:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   87b4c:	82 10 60 d0 	or  %g1, 0xd0, %g1	! 17ef8d0 <c2_payload_end+0x1766e74>
   87b50:	fa 00 40 00 	ld  [ %g1 ], %i5
   87b54:	ba 0f 7f e0 	and  %i5, -32, %i5
   87b58:	f6 07 60 b4 	ld  [ %i5 + 0xb4 ], %i3
   87b5c:	c2 07 60 b0 	ld  [ %i5 + 0xb0 ], %g1
   87b60:	b4 10 00 1d 	mov  %i5, %i2
   87b64:	80 a6 c0 01 	cmp  %i3, %g1
   87b68:	1a 80 00 23 	bcc  87bf4 <c2_load_tick+0x258>
   87b6c:	94 07 61 28 	add  %i5, 0x128, %o2
   87b70:	82 06 e0 0a 	add  %i3, 0xa, %g1
   87b74:	83 28 60 02 	sll  %g1, 2, %g1
   87b78:	82 07 40 01 	add  %i5, %g1, %g1
   87b7c:	f8 07 60 ac 	ld  [ %i5 + 0xac ], %i4
   87b80:	d2 00 60 04 	ld  [ %g1 + 4 ], %o1
   87b84:	96 10 20 01 	mov  1, %o3
   87b88:	03 00 00 80 	sethi  %hi(0x20000), %g1
   87b8c:	82 10 60 98 	or  %g1, 0x98, %g1	! 20098 <c2_metadata-0x66cfc>
   87b90:	9f c0 40 00 	call  %g1
   87b94:	90 10 20 01 	mov  1, %o0
   87b98:	80 a2 20 01 	cmp  %o0, 1
   87b9c:	12 80 00 11 	bne  87be0 <c2_load_tick+0x244>
   87ba0:	01 00 00 00 	nop 
   87ba4:	b7 2e e0 09 	sll  %i3, 9, %i3
   87ba8:	82 27 00 1b 	sub  %i4, %i3, %g1
   87bac:	80 a0 62 00 	cmp  %g1, 0x200
   87bb0:	38 80 00 02 	bgu,a   87bb8 <c2_load_tick+0x21c>
   87bb4:	82 10 22 00 	mov  0x200, %g1
   87bb8:	82 00 40 1d 	add  %g1, %i5, %g1
   87bbc:	b6 06 e3 28 	add  %i3, 0x328, %i3
   87bc0:	80 a0 40 1d 	cmp  %g1, %i5
   87bc4:	32 80 00 09 	bne,a   87be8 <c2_load_tick+0x24c>
   87bc8:	f8 0f 61 28 	ldub  [ %i5 + 0x128 ], %i4
   87bcc:	c2 06 a0 b4 	ld  [ %i2 + 0xb4 ], %g1
   87bd0:	82 00 60 01 	inc  %g1
   87bd4:	c2 26 a0 b4 	st  %g1, [ %i2 + 0xb4 ]
   87bd8:	81 c7 e0 08 	ret 
   87bdc:	81 e8 00 00 	restore 
   87be0:	7f ff fe 86 	call  875f8 <fail>
   87be4:	81 e8 00 00 	restore 
   87be8:	f8 2f 40 1b 	stb  %i4, [ %i5 + %i3 ]
   87bec:	10 bf ff f5 	b  87bc0 <c2_load_tick+0x224>
   87bf0:	ba 07 60 01 	inc  %i5
   87bf4:	82 07 60 d8 	add  %i5, 0xd8, %g1
   87bf8:	f4 08 40 00 	ldub  [ %g1 ], %i2
   87bfc:	f6 08 62 50 	ldub  [ %g1 + 0x250 ], %i3
   87c00:	80 a6 80 1b 	cmp  %i2, %i3
   87c04:	12 bf ff f7 	bne  87be0 <c2_load_tick+0x244>
   87c08:	01 00 00 00 	nop 
   87c0c:	82 00 60 01 	inc  %g1
   87c10:	80 a0 40 0a 	cmp  %g1, %o2
   87c14:	32 bf ff fa 	bne,a   87bfc <c2_load_tick+0x260>
   87c18:	f4 08 40 00 	ldub  [ %g1 ], %i2
   87c1c:	92 07 63 28 	add  %i5, 0x328, %o1
   87c20:	7f ff fe a2 	call  876a8 <header>
   87c24:	90 10 00 1d 	mov  %i5, %o0
   87c28:	80 a2 20 00 	cmp  %o0, 0
   87c2c:	02 bf ff ed 	be  87be0 <c2_load_tick+0x244>
   87c30:	aa 07 63 78 	add  %i5, 0x378, %l5
   87c34:	d4 07 60 ac 	ld  [ %i5 + 0xac ], %o2
   87c38:	92 10 00 15 	mov  %l5, %o1
   87c3c:	94 02 bf b0 	add  %o2, -80, %o2
   87c40:	7f ff fe 87 	call  8765c <c2_crc>
   87c44:	90 10 3f ff 	mov  -1, %o0
   87c48:	c2 07 60 c8 	ld  [ %i5 + 0xc8 ], %g1
   87c4c:	90 38 00 08 	xnor  %g0, %o0, %o0
   87c50:	80 a2 00 01 	cmp  %o0, %g1
   87c54:	12 bf ff e3 	bne  87be0 <c2_load_tick+0x244>
   87c58:	ae 10 20 00 	clr  %l7
   87c5c:	c2 07 60 c4 	ld  [ %i5 + 0xc4 ], %g1
   87c60:	f2 07 60 bc 	ld  [ %i5 + 0xbc ], %i1
   87c64:	c2 27 bc d0 	st  %g1, [ %fp + -816 ]
   87c68:	37 00 3f ff 	sethi  %hi(0xfffc00), %i3
   87c6c:	82 06 7f fc 	add  %i1, -4, %g1
   87c70:	35 00 0f ff 	sethi  %hi(0x3ffc00), %i2
   87c74:	c2 27 bc d4 	st  %g1, [ %fp + -812 ]
   87c78:	98 10 20 00 	clr  %o4
   87c7c:	b6 16 e3 ff 	or  %i3, 0x3ff, %i3
   87c80:	23 00 00 08 	sethi  %hi(0x2000), %l1
   87c84:	25 00 00 07 	sethi  %hi(0x1c00), %l2
   87c88:	27 00 70 00 	sethi  %hi(0x1c00000), %l3
   87c8c:	29 00 40 00 	sethi  %hi(0x1000000), %l4
   87c90:	b4 16 a3 ff 	or  %i2, 0x3ff, %i2
   87c94:	c2 07 bc d0 	ld  [ %fp + -816 ], %g1
   87c98:	80 a5 c0 01 	cmp  %l7, %g1
   87c9c:	32 80 00 20 	bne,a   87d1c <c2_load_tick+0x380>
   87ca0:	d8 27 bc c8 	st  %o4, [ %fp + -824 ]
   87ca4:	33 00 3f ff 	sethi  %hi(0xfffc00), %i1
   87ca8:	21 3f f0 00 	sethi  %hi(0xffc00000), %l0
   87cac:	b2 16 63 ff 	or  %i1, 0x3ff, %i1
   87cb0:	f6 07 60 c4 	ld  [ %i5 + 0xc4 ], %i3
   87cb4:	80 a7 00 1b 	cmp  %i4, %i3
   87cb8:	0a 80 00 57 	bcs  87e14 <c2_load_tick+0x478>
   87cbc:	c2 07 60 bc 	ld  [ %i5 + 0xbc ], %g1
   87cc0:	f8 07 60 b8 	ld  [ %i5 + 0xb8 ], %i4
   87cc4:	80 a0 40 1c 	cmp  %g1, %i4
   87cc8:	2a 80 00 6c 	bcs,a   87e78 <c2_load_tick+0x4dc>
   87ccc:	b8 07 40 01 	add  %i5, %g1, %i4
   87cd0:	39 00 00 47 	sethi  %hi(0x11c00), %i4
   87cd4:	82 17 22 30 	or  %i4, 0x230, %g1	! 11e30 <c2_metadata-0x74f64>
   87cd8:	9f c0 40 00 	call  %g1
   87cdc:	b8 17 22 08 	or  %i4, 0x208, %i4
   87ce0:	9f c7 00 00 	call  %i4
   87ce4:	01 00 00 00 	nop 
   87ce8:	39 00 5f be 	sethi  %hi(0x17ef800), %i4
   87cec:	b8 17 20 d0 	or  %i4, 0xd0, %i4	! 17ef8d0 <c2_payload_end+0x1766e74>
   87cf0:	c2 07 00 00 	ld  [ %i4 ], %g1
   87cf4:	82 08 7f f5 	and  %g1, -11, %g1
   87cf8:	82 10 60 08 	or  %g1, 8, %g1
   87cfc:	c2 27 00 00 	st  %g1, [ %i4 ]
   87d00:	c0 27 60 34 	clr  [ %i5 + 0x34 ]
   87d04:	7f ff ff 0c 	call  87934 <c2_core>
   87d08:	90 10 20 01 	mov  1, %o0
   87d0c:	90 10 20 08 	mov  8, %o0
   87d10:	7f ff ff 09 	call  87934 <c2_core>
   87d14:	b0 10 20 02 	mov  2, %i0
   87d18:	30 bf ff 35 	b,a   879ec <c2_load_tick+0x50>
   87d1c:	ad 2d e0 03 	sll  %l7, 3, %l6
   87d20:	ac 05 80 19 	add  %l6, %i1, %l6
   87d24:	ac 05 40 16 	add  %l5, %l6, %l6
   87d28:	7f ff fd dc 	call  87498 <be32>
   87d2c:	90 10 00 16 	mov  %l6, %o0
   87d30:	d0 27 bc cc 	st  %o0, [ %fp + -820 ]
   87d34:	b0 0a 00 1b 	and  %o0, %i3, %i0
   87d38:	a1 32 20 18 	srl  %o0, 0x18, %l0
   87d3c:	7f ff fd d7 	call  87498 <be32>
   87d40:	90 05 a0 04 	add  %l6, 4, %o0
   87d44:	80 a5 e0 00 	cmp  %l7, 0
   87d48:	ac 10 00 08 	mov  %o0, %l6
   87d4c:	02 80 00 06 	be  87d64 <c2_load_tick+0x3c8>
   87d50:	d6 07 bc cc 	ld  [ %fp + -820 ], %o3
   87d54:	d8 07 bc c8 	ld  [ %fp + -824 ], %o4
   87d58:	80 a3 00 18 	cmp  %o4, %i0
   87d5c:	1a bf ff a1 	bcc  87be0 <c2_load_tick+0x244>
   87d60:	01 00 00 00 	nop 
   87d64:	80 8a e0 03 	btst  3, %o3
   87d68:	12 bf ff 9e 	bne  87be0 <c2_load_tick+0x244>
   87d6c:	01 00 00 00 	nop 
   87d70:	c2 07 bc d4 	ld  [ %fp + -812 ], %g1
   87d74:	80 a6 00 01 	cmp  %i0, %g1
   87d78:	18 bf ff 9a 	bgu  87be0 <c2_load_tick+0x244>
   87d7c:	01 00 00 00 	nop 
   87d80:	de 07 60 b8 	ld  [ %i5 + 0xb8 ], %o7
   87d84:	80 a5 80 0f 	cmp  %l6, %o7
   87d88:	1a bf ff 96 	bcc  87be0 <c2_load_tick+0x244>
   87d8c:	01 00 00 00 	nop 
   87d90:	7f ff fd c2 	call  87498 <be32>
   87d94:	90 05 40 18 	add  %l5, %i0, %o0
   87d98:	80 a4 20 03 	cmp  %l0, 3
   87d9c:	12 80 00 07 	bne  87db8 <c2_load_tick+0x41c>
   87da0:	80 a4 20 09 	cmp  %l0, 9
   87da4:	80 a5 80 08 	cmp  %l6, %o0
   87da8:	12 bf ff 8e 	bne  87be0 <c2_load_tick+0x244>
   87dac:	ae 05 e0 01 	inc  %l7
   87db0:	10 bf ff b9 	b  87c94 <c2_load_tick+0x2f8>
   87db4:	98 10 00 18 	mov  %i0, %o4
   87db8:	12 80 00 0d 	bne  87dec <c2_load_tick+0x450>
   87dbc:	80 a4 20 0c 	cmp  %l0, 0xc
   87dc0:	83 32 20 1e 	srl  %o0, 0x1e, %g1
   87dc4:	80 a0 60 00 	cmp  %g1, 0
   87dc8:	12 bf ff 86 	bne  87be0 <c2_load_tick+0x244>
   87dcc:	01 00 00 00 	nop 
   87dd0:	82 0a 00 13 	and  %o0, %l3, %g1
   87dd4:	80 a0 40 14 	cmp  %g1, %l4
   87dd8:	12 bf ff 82 	bne  87be0 <c2_load_tick+0x244>
   87ddc:	ad 35 a0 0a 	srl  %l6, 0xa, %l6
   87de0:	82 0a 00 1a 	and  %o0, %i2, %g1
   87de4:	10 bf ff f1 	b  87da8 <c2_load_tick+0x40c>
   87de8:	80 a0 40 16 	cmp  %g1, %l6
   87dec:	12 bf ff 7d 	bne  87be0 <c2_load_tick+0x244>
   87df0:	80 a2 20 00 	cmp  %o0, 0
   87df4:	16 bf ff 7b 	bge  87be0 <c2_load_tick+0x244>
   87df8:	80 8a 00 11 	btst  %o0, %l1
   87dfc:	02 bf ff 79 	be  87be0 <c2_load_tick+0x244>
   87e00:	ac 1d 80 08 	xor  %l6, %o0, %l6
   87e04:	90 0a 00 12 	and  %o0, %l2, %o0
   87e08:	ac 0d a3 ff 	and  %l6, 0x3ff, %l6
   87e0c:	10 bf ff e7 	b  87da8 <c2_load_tick+0x40c>
   87e10:	80 95 80 08 	orcc  %l6, %o0, %g0
   87e14:	b5 2f 20 03 	sll  %i4, 3, %i2
   87e18:	b4 06 80 01 	add  %i2, %g1, %i2
   87e1c:	b4 05 40 1a 	add  %l5, %i2, %i2
   87e20:	7f ff fd 9e 	call  87498 <be32>
   87e24:	90 10 00 1a 	mov  %i2, %o0
   87e28:	b6 10 00 08 	mov  %o0, %i3
   87e2c:	b1 32 20 18 	srl  %o0, 0x18, %i0
   87e30:	7f ff fd 9a 	call  87498 <be32>
   87e34:	90 06 a0 04 	add  %i2, 4, %o0
   87e38:	b6 0e c0 19 	and  %i3, %i1, %i3
   87e3c:	80 a6 20 03 	cmp  %i0, 3
   87e40:	02 80 00 08 	be  87e60 <c2_load_tick+0x4c4>
   87e44:	82 05 40 08 	add  %l5, %o0, %g1
   87e48:	80 a6 20 09 	cmp  %i0, 9
   87e4c:	12 80 00 08 	bne  87e6c <c2_load_tick+0x4d0>
   87e50:	f4 05 40 1b 	ld  [ %l5 + %i3 ], %i2
   87e54:	b4 0e 80 10 	and  %i2, %l0, %i2
   87e58:	83 30 60 0a 	srl  %g1, 0xa, %g1
   87e5c:	82 16 80 01 	or  %i2, %g1, %g1
   87e60:	c2 25 40 1b 	st  %g1, [ %l5 + %i3 ]
   87e64:	10 bf ff 93 	b  87cb0 <c2_load_tick+0x314>
   87e68:	b8 07 20 01 	inc  %i4
   87e6c:	b4 0e bc 00 	and  %i2, -1024, %i2
   87e70:	10 bf ff fb 	b  87e5c <c2_load_tick+0x4c0>
   87e74:	82 08 63 ff 	and  %g1, 0x3ff, %g1
   87e78:	82 00 60 01 	inc  %g1
   87e7c:	10 bf ff 91 	b  87cc0 <c2_load_tick+0x324>
   87e80:	c0 2f 23 78 	clrb  [ %i4 + 0x378 ]
   87e84:	81 c7 e0 08 	ret 
   87e88:	81 e8 00 00 	restore 

00087e8c <le32>:
   87e8c:	da 0a 20 02 	ldub  [ %o0 + 2 ], %o5
   87e90:	c2 0a 20 03 	ldub  [ %o0 + 3 ], %g1
   87e94:	9b 2b 60 08 	sll  %o5, 8, %o5
   87e98:	82 10 40 0d 	or  %g1, %o5, %g1
   87e9c:	99 28 60 08 	sll  %g1, 8, %o4
   87ea0:	83 30 60 08 	srl  %g1, 8, %g1
   87ea4:	98 13 00 01 	or  %o4, %g1, %o4
   87ea8:	c2 0a 00 00 	ldub  [ %o0 ], %g1
   87eac:	83 28 60 08 	sll  %g1, 8, %g1
   87eb0:	da 0a 20 01 	ldub  [ %o0 + 1 ], %o5
   87eb4:	99 2b 20 10 	sll  %o4, 0x10, %o4
   87eb8:	9a 13 40 01 	or  %o5, %g1, %o5
   87ebc:	83 2b 60 08 	sll  %o5, 8, %g1
   87ec0:	9b 33 60 08 	srl  %o5, 8, %o5
   87ec4:	82 10 40 0d 	or  %g1, %o5, %g1
   87ec8:	83 28 60 10 	sll  %g1, 0x10, %g1
   87ecc:	83 30 60 10 	srl  %g1, 0x10, %g1
   87ed0:	81 c3 e0 08 	retl 
   87ed4:	90 13 00 01 	or  %o4, %g1, %o0

00087ed8 <cluster_ok>:
   87ed8:	80 a2 60 01 	cmp  %o1, 1
   87edc:	08 80 00 0e 	bleu  87f14 <cluster_ok+0x3c>
   87ee0:	9a 10 20 00 	clr  %o5
   87ee4:	c2 02 20 20 	ld  [ %o0 + 0x20 ], %g1
   87ee8:	82 00 60 02 	add  %g1, 2, %g1
   87eec:	80 a0 40 09 	cmp  %g1, %o1
   87ef0:	08 80 00 09 	bleu  87f14 <cluster_ok+0x3c>
   87ef4:	03 00 00 3f 	sethi  %hi(0xfc00), %g1
   87ef8:	da 02 20 28 	ld  [ %o0 + 0x28 ], %o5
   87efc:	80 a3 60 0c 	cmp  %o5, 0xc
   87f00:	12 80 00 03 	bne  87f0c <cluster_ok+0x34>
   87f04:	82 10 63 f0 	or  %g1, 0x3f0, %g1
   87f08:	82 10 2f f0 	mov  0xff0, %g1
   87f0c:	80 a2 40 01 	cmp  %o1, %g1
   87f10:	9a 40 20 00 	addx  %g0, 0, %o5
   87f14:	81 c3 e0 08 	retl 
   87f18:	90 10 00 0d 	mov  %o5, %o0

00087f1c <find>:
   87f1c:	9d e3 bf 18 	save  %sp, -232, %sp
   87f20:	a4 10 20 00 	clr  %l2
   87f24:	fa 27 bf 7c 	st  %i5, [ %fp + -132 ]
   87f28:	80 a6 60 00 	cmp  %i1, 0
   87f2c:	12 80 00 34 	bne  87ffc <find+0xe0>
   87f30:	92 10 00 19 	mov  %i1, %o1
   87f34:	e0 06 20 0c 	ld  [ %i0 + 0xc ], %l0
   87f38:	e2 06 20 1c 	ld  [ %i0 + 0x1c ], %l1
   87f3c:	a2 04 00 11 	add  %l0, %l1, %l1
   87f40:	80 a4 00 11 	cmp  %l0, %l1
   87f44:	32 80 00 4b 	bne,a   88070 <find+0x154>
   87f48:	c2 06 20 cc 	ld  [ %i0 + 0xcc ], %g1
   87f4c:	80 a6 60 00 	cmp  %i1, 0
   87f50:	22 80 00 33 	be,a   8801c <find+0x100>
   87f54:	b0 10 20 00 	clr  %i0
   87f58:	c2 06 20 28 	ld  [ %i0 + 0x28 ], %g1
   87f5c:	80 a0 60 0c 	cmp  %g1, 0xc
   87f60:	12 80 00 04 	bne  87f70 <find+0x54>
   87f64:	a8 06 40 19 	add  %i1, %i1, %l4
   87f68:	a9 36 60 01 	srl  %i1, 1, %l4
   87f6c:	a8 05 00 19 	add  %l4, %i1, %l4
   87f70:	92 10 00 19 	mov  %i1, %o1
   87f74:	7f ff ff d9 	call  87ed8 <cluster_ok>
   87f78:	90 10 00 18 	mov  %i0, %o0
   87f7c:	80 a2 20 00 	cmp  %o0, 0
   87f80:	02 80 00 26 	be  88018 <find+0xfc>
   87f84:	bb 35 20 09 	srl  %l4, 9, %i5
   87f88:	c2 06 20 18 	ld  [ %i0 + 0x18 ], %g1
   87f8c:	80 a7 40 01 	cmp  %i5, %g1
   87f90:	1a 80 00 22 	bcc  88018 <find+0xfc>
   87f94:	2b 00 00 ff 	sethi  %hi(0x3fc00), %l5
   87f98:	ac 10 20 00 	clr  %l6
   87f9c:	a6 10 20 00 	clr  %l3
   87fa0:	aa 15 63 ff 	or  %l5, 0x3ff, %l5
   87fa4:	c2 06 20 24 	ld  [ %i0 + 0x24 ], %g1
   87fa8:	80 a5 80 01 	cmp  %l6, %g1
   87fac:	2a 80 00 7c 	bcs,a   8819c <find+0x280>
   87fb0:	c2 06 20 18 	ld  [ %i0 + 0x18 ], %g1
   87fb4:	92 10 00 13 	mov  %l3, %o1
   87fb8:	7f ff ff c8 	call  87ed8 <cluster_ok>
   87fbc:	90 10 00 18 	mov  %i0, %o0
   87fc0:	80 a2 20 00 	cmp  %o0, 0
   87fc4:	12 80 00 b7 	bne  882a0 <find+0x384>
   87fc8:	f2 06 20 28 	ld  [ %i0 + 0x28 ], %i1
   87fcc:	03 00 00 3f 	sethi  %hi(0xfc00), %g1
   87fd0:	80 a6 60 0c 	cmp  %i1, 0xc
   87fd4:	12 80 00 03 	bne  87fe0 <find+0xc4>
   87fd8:	82 10 63 f8 	or  %g1, 0x3f8, %g1
   87fdc:	82 10 2f f8 	mov  0xff8, %g1
   87fe0:	80 a4 c0 01 	cmp  %l3, %g1
   87fe4:	0a 80 00 0d 	bcs  88018 <find+0xfc>
   87fe8:	80 a6 60 0c 	cmp  %i1, 0xc
   87fec:	12 80 00 b1 	bne  882b0 <find+0x394>
   87ff0:	03 00 00 3f 	sethi  %hi(0xfc00), %g1
   87ff4:	81 c7 e0 08 	ret 
   87ff8:	91 e8 20 00 	restore  %g0, 0, %o0
   87ffc:	7f ff ff b7 	call  87ed8 <cluster_ok>
   88000:	90 10 00 18 	mov  %i0, %o0
   88004:	80 a2 20 00 	cmp  %o0, 0
   88008:	02 80 00 04 	be  88018 <find+0xfc>
   8800c:	80 a4 a0 20 	cmp  %l2, 0x20
   88010:	12 80 00 16 	bne  88068 <find+0x14c>
   88014:	82 10 20 00 	clr  %g1
   88018:	b0 10 20 00 	clr  %i0
   8801c:	81 c7 e0 08 	ret 
   88020:	81 e8 00 00 	restore 
   88024:	da 03 40 0f 	ld  [ %o5 + %o7 ], %o5
   88028:	80 a3 40 19 	cmp  %o5, %i1
   8802c:	02 bf ff fb 	be  88018 <find+0xfc>
   88030:	82 00 60 01 	inc  %g1
   88034:	80 a4 80 01 	cmp  %l2, %g1
   88038:	12 bf ff fb 	bne  88024 <find+0x108>
   8803c:	9b 28 60 02 	sll  %g1, 2, %o5
   88040:	83 2c a0 02 	sll  %l2, 2, %g1
   88044:	82 07 80 01 	add  %fp, %g1, %g1
   88048:	e2 06 20 14 	ld  [ %i0 + 0x14 ], %l1
   8804c:	f2 20 7f 80 	st  %i1, [ %g1 + -128 ]
   88050:	a0 06 7f fe 	add  %i1, -2, %l0
   88054:	c2 06 20 10 	ld  [ %i0 + 0x10 ], %g1
   88058:	a0 5c 00 11 	smul  %l0, %l1, %l0
   8805c:	a4 04 a0 01 	inc  %l2
   88060:	10 bf ff b7 	b  87f3c <find+0x20>
   88064:	a0 04 00 01 	add  %l0, %g1, %l0
   88068:	10 bf ff f3 	b  88034 <find+0x118>
   8806c:	9e 07 bf 80 	add  %fp, -128, %o7
   88070:	80 a0 60 00 	cmp  %g1, 0
   88074:	02 bf ff e9 	be  88018 <find+0xfc>
   88078:	1f 00 00 ff 	sethi  %hi(0x3fc00), %o7
   8807c:	9e 13 e3 ff 	or  %o7, 0x3ff, %o7	! 3ffff <c2_metadata-0x46d95>
   88080:	80 a3 c0 10 	cmp  %o7, %l0
   88084:	0a bf ff e5 	bcs  88018 <find+0xfc>
   88088:	82 00 7f ff 	add  %g1, -1, %g1
   8808c:	a6 06 21 28 	add  %i0, 0x128, %l3
   88090:	c2 26 20 cc 	st  %g1, [ %i0 + 0xcc ]
   88094:	96 10 20 01 	mov  1, %o3
   88098:	94 10 00 13 	mov  %l3, %o2
   8809c:	92 10 00 10 	mov  %l0, %o1
   880a0:	03 00 00 80 	sethi  %hi(0x20000), %g1
   880a4:	82 10 60 98 	or  %g1, 0x98, %g1	! 20098 <c2_metadata-0x66cfc>
   880a8:	9f c0 40 00 	call  %g1
   880ac:	90 10 20 01 	mov  1, %o0
   880b0:	80 a2 20 01 	cmp  %o0, 1
   880b4:	12 bf ff d9 	bne  88018 <find+0xfc>
   880b8:	9a 06 23 28 	add  %i0, 0x328, %o5
   880bc:	98 0e e0 01 	and  %i3, 1, %o4
   880c0:	c2 0c c0 00 	ldub  [ %l3 ], %g1
   880c4:	80 a0 60 00 	cmp  %g1, 0
   880c8:	02 bf ff d4 	be  88018 <find+0xfc>
   880cc:	80 a0 60 e5 	cmp  %g1, 0xe5
   880d0:	22 80 00 15 	be,a   88124 <find+0x208>
   880d4:	a6 04 e0 20 	add  %l3, 0x20, %l3
   880d8:	de 0c e0 0b 	ldub  [ %l3 + 0xb ], %o7
   880dc:	82 0b e0 ff 	and  %o7, 0xff, %g1
   880e0:	80 a0 60 0f 	cmp  %g1, 0xf
   880e4:	02 80 00 0f 	be  88120 <find+0x204>
   880e8:	80 8b e0 c8 	btst  0xc8, %o7
   880ec:	32 80 00 0e 	bne,a   88124 <find+0x208>
   880f0:	a6 04 e0 20 	add  %l3, 0x20, %l3
   880f4:	83 30 60 04 	srl  %g1, 4, %g1
   880f8:	82 08 60 01 	and  %g1, 1, %g1
   880fc:	80 a0 40 0c 	cmp  %g1, %o4
   88100:	32 80 00 09 	bne,a   88124 <find+0x208>
   88104:	a6 04 e0 20 	add  %l3, 0x20, %l3
   88108:	82 10 20 00 	clr  %g1
   8810c:	d6 0c c0 01 	ldub  [ %l3 + %g1 ], %o3
   88110:	de 0e 80 01 	ldub  [ %i2 + %g1 ], %o7
   88114:	80 a2 c0 0f 	cmp  %o3, %o7
   88118:	22 80 00 08 	be,a   88138 <find+0x21c>
   8811c:	82 00 60 01 	inc  %g1
   88120:	a6 04 e0 20 	add  %l3, 0x20, %l3
   88124:	80 a4 c0 0d 	cmp  %l3, %o5
   88128:	32 bf ff e7 	bne,a   880c4 <find+0x1a8>
   8812c:	c2 0c c0 00 	ldub  [ %l3 ], %g1
   88130:	10 bf ff 84 	b  87f40 <find+0x24>
   88134:	a0 04 20 01 	inc  %l0
   88138:	80 a0 60 0b 	cmp  %g1, 0xb
   8813c:	32 bf ff f5 	bne,a   88110 <find+0x1f4>
   88140:	d6 0c c0 01 	ldub  [ %l3 + %g1 ], %o3
   88144:	c2 0c e0 14 	ldub  [ %l3 + 0x14 ], %g1
   88148:	f6 0c e0 15 	ldub  [ %l3 + 0x15 ], %i3
   8814c:	83 28 60 08 	sll  %g1, 8, %g1
   88150:	80 96 c0 01 	orcc  %i3, %g1, %g0
   88154:	12 bf ff b1 	bne  88018 <find+0xfc>
   88158:	90 04 e0 1c 	add  %l3, 0x1c, %o0
   8815c:	c2 0c e0 1a 	ldub  [ %l3 + 0x1a ], %g1
   88160:	83 28 60 08 	sll  %g1, 8, %g1
   88164:	f6 0c e0 1b 	ldub  [ %l3 + 0x1b ], %i3
   88168:	b6 16 c0 01 	or  %i3, %g1, %i3
   8816c:	83 2e e0 08 	sll  %i3, 8, %g1
   88170:	b7 36 e0 08 	srl  %i3, 8, %i3
   88174:	82 10 40 1b 	or  %g1, %i3, %g1
   88178:	83 28 60 10 	sll  %g1, 0x10, %g1
   8817c:	83 30 60 10 	srl  %g1, 0x10, %g1
   88180:	7f ff ff 43 	call  87e8c <le32>
   88184:	c2 27 00 00 	st  %g1, [ %i4 ]
   88188:	c2 07 bf 7c 	ld  [ %fp + -132 ], %g1
   8818c:	d0 20 40 00 	st  %o0, [ %g1 ]
   88190:	f2 07 00 00 	ld  [ %i4 ], %i1
   88194:	7f ff ff 51 	call  87ed8 <cluster_ok>
   88198:	81 e8 00 00 	restore 
   8819c:	82 5d 80 01 	smul  %l6, %g1, %g1
   881a0:	e2 06 20 08 	ld  [ %i0 + 8 ], %l1
   881a4:	a2 07 40 11 	add  %i5, %l1, %l1
   881a8:	a2 04 40 01 	add  %l1, %g1, %l1
   881ac:	80 a5 40 11 	cmp  %l5, %l1
   881b0:	0a bf ff 9a 	bcs  88018 <find+0xfc>
   881b4:	c2 06 20 cc 	ld  [ %i0 + 0xcc ], %g1
   881b8:	80 a0 60 00 	cmp  %g1, 0
   881bc:	02 bf ff 97 	be  88018 <find+0xfc>
   881c0:	82 00 7f ff 	add  %g1, -1, %g1
   881c4:	94 06 21 28 	add  %i0, 0x128, %o2
   881c8:	c2 26 20 cc 	st  %g1, [ %i0 + 0xcc ]
   881cc:	2f 00 00 80 	sethi  %hi(0x20000), %l7
   881d0:	96 10 20 01 	mov  1, %o3
   881d4:	ae 15 e0 98 	or  %l7, 0x98, %l7
   881d8:	d4 27 bf 78 	st  %o2, [ %fp + -136 ]
   881dc:	92 10 00 11 	mov  %l1, %o1
   881e0:	9f c5 c0 00 	call  %l7
   881e4:	90 10 20 01 	mov  1, %o0
   881e8:	80 a2 20 01 	cmp  %o0, 1
   881ec:	12 bf ff 8b 	bne  88018 <find+0xfc>
   881f0:	9e 0d 21 ff 	and  %l4, 0x1ff, %o7
   881f4:	d4 07 bf 78 	ld  [ %fp + -136 ], %o2
   881f8:	82 06 00 0f 	add  %i0, %o7, %g1
   881fc:	80 a3 e1 ff 	cmp  %o7, 0x1ff
   88200:	12 80 00 26 	bne  88298 <find+0x37c>
   88204:	e0 08 61 28 	ldub  [ %g1 + 0x128 ], %l0
   88208:	82 07 60 01 	add  %i5, 1, %g1
   8820c:	de 06 20 18 	ld  [ %i0 + 0x18 ], %o7
   88210:	80 a0 40 0f 	cmp  %g1, %o7
   88214:	1a bf ff 81 	bcc  88018 <find+0xfc>
   88218:	92 04 60 01 	add  %l1, 1, %o1
   8821c:	1f 00 01 00 	sethi  %hi(0x40000), %o7
   88220:	80 a2 40 0f 	cmp  %o1, %o7
   88224:	02 bf ff 7d 	be  88018 <find+0xfc>
   88228:	c2 06 20 cc 	ld  [ %i0 + 0xcc ], %g1
   8822c:	80 a0 60 00 	cmp  %g1, 0
   88230:	02 bf ff 7a 	be  88018 <find+0xfc>
   88234:	82 00 7f ff 	add  %g1, -1, %g1
   88238:	96 10 20 01 	mov  1, %o3
   8823c:	9f c5 c0 00 	call  %l7
   88240:	c2 26 20 cc 	st  %g1, [ %i0 + 0xcc ]
   88244:	80 a2 20 01 	cmp  %o0, 1
   88248:	32 bf ff 75 	bne,a   8801c <find+0x100>
   8824c:	b0 10 20 00 	clr  %i0
   88250:	c2 0e 21 28 	ldub  [ %i0 + 0x128 ], %g1
   88254:	83 28 60 08 	sll  %g1, 8, %g1
   88258:	de 06 20 28 	ld  [ %i0 + 0x28 ], %o7
   8825c:	80 a3 e0 0c 	cmp  %o7, 0xc
   88260:	12 80 00 06 	bne  88278 <find+0x35c>
   88264:	82 10 40 10 	or  %g1, %l0, %g1
   88268:	80 8e 60 01 	btst  1, %i1
   8826c:	22 80 00 03 	be,a   88278 <find+0x35c>
   88270:	82 08 6f ff 	and  %g1, 0xfff, %g1
   88274:	83 30 60 04 	srl  %g1, 4, %g1
   88278:	80 a5 a0 00 	cmp  %l6, 0
   8827c:	02 80 00 04 	be  8828c <find+0x370>
   88280:	80 a4 c0 01 	cmp  %l3, %g1
   88284:	32 bf ff 66 	bne,a   8801c <find+0x100>
   88288:	b0 10 20 00 	clr  %i0
   8828c:	ac 05 a0 01 	inc  %l6
   88290:	10 bf ff 45 	b  87fa4 <find+0x88>
   88294:	a6 10 00 01 	mov  %g1, %l3
   88298:	10 bf ff ef 	b  88254 <find+0x338>
   8829c:	c2 08 61 29 	ldub  [ %g1 + 0x129 ], %g1
   882a0:	80 a6 60 0c 	cmp  %i1, 0xc
   882a4:	02 80 00 04 	be  882b4 <find+0x398>
   882a8:	82 10 2f f8 	mov  0xff8, %g1
   882ac:	03 00 00 3f 	sethi  %hi(0xfc00), %g1
   882b0:	82 10 63 f8 	or  %g1, 0x3f8, %g1	! fff8 <c2_metadata-0x76d9c>
   882b4:	80 a4 c0 01 	cmp  %l3, %g1
   882b8:	3a bf ff 59 	bcc,a   8801c <find+0x100>
   882bc:	b0 10 20 00 	clr  %i0
   882c0:	10 bf ff 1a 	b  87f28 <find+0xc>
   882c4:	b2 10 00 13 	mov  %l3, %i1

000882c8 <c2_locate>:
   882c8:	9d e3 bf 18 	save  %sp, -232, %sp
   882cc:	82 10 20 ff 	mov  0xff, %g1
   882d0:	c0 26 00 00 	clr  [ %i0 ]
   882d4:	c2 26 20 cc 	st  %g1, [ %i0 + 0xcc ]
   882d8:	b8 06 21 28 	add  %i0, 0x128, %i4
   882dc:	37 00 00 80 	sethi  %hi(0x20000), %i3
   882e0:	96 10 20 01 	mov  1, %o3
   882e4:	b6 16 e0 98 	or  %i3, 0x98, %i3
   882e8:	94 10 00 1c 	mov  %i4, %o2
   882ec:	92 10 20 00 	clr  %o1
   882f0:	9f c6 c0 00 	call  %i3
   882f4:	90 10 20 01 	mov  1, %o0
   882f8:	80 a2 20 01 	cmp  %o0, 1
   882fc:	12 80 01 9b 	bne  88968 <c2_locate+0x6a0>
   88300:	01 00 00 00 	nop 
   88304:	c2 0e 23 26 	ldub  [ %i0 + 0x326 ], %g1
   88308:	83 28 60 08 	sll  %g1, 8, %g1
   8830c:	fa 0e 23 27 	ldub  [ %i0 + 0x327 ], %i5
   88310:	ba 17 40 01 	or  %i5, %g1, %i5
   88314:	03 00 00 15 	sethi  %hi(0x5400), %g1
   88318:	82 10 61 aa 	or  %g1, 0x1aa, %g1	! 55aa <c2_metadata-0x817ea>
   8831c:	80 a7 40 01 	cmp  %i5, %g1
   88320:	12 80 01 92 	bne  88968 <c2_locate+0x6a0>
   88324:	01 00 00 00 	nop 
   88328:	fa 0e 21 33 	ldub  [ %i0 + 0x133 ], %i5
   8832c:	c2 0e 21 34 	ldub  [ %i0 + 0x134 ], %g1
   88330:	bb 2f 60 08 	sll  %i5, 8, %i5
   88334:	82 10 40 1d 	or  %g1, %i5, %g1
   88338:	80 a0 60 02 	cmp  %g1, 2
   8833c:	02 80 00 3b 	be  88428 <c2_locate+0x160>
   88340:	a0 10 20 00 	clr  %l0
   88344:	fa 0e 22 ea 	ldub  [ %i0 + 0x2ea ], %i5
   88348:	80 a7 60 0e 	cmp  %i5, 0xe
   8834c:	18 80 01 87 	bgu  88968 <c2_locate+0x6a0>
   88350:	03 3f ff ef 	sethi  %hi(0xffffbc00), %g1
   88354:	82 10 63 ad 	or  %g1, 0x3ad, %g1	! ffffbfad <c2_payload_end+0xfff73551>
   88358:	83 38 40 1d 	sra  %g1, %i5, %g1
   8835c:	80 88 60 01 	btst  1, %g1
   88360:	12 80 01 82 	bne  88968 <c2_locate+0x6a0>
   88364:	01 00 00 00 	nop 
   88368:	7f ff fe c9 	call  87e8c <le32>
   8836c:	90 06 22 ee 	add  %i0, 0x2ee, %o0
   88370:	ba 10 00 08 	mov  %o0, %i5
   88374:	d0 26 00 00 	st  %o0, [ %i0 ]
   88378:	7f ff fe c5 	call  87e8c <le32>
   8837c:	90 06 22 f2 	add  %i0, 0x2f2, %o0
   88380:	b4 07 7f ff 	add  %i5, -1, %i2
   88384:	03 00 00 ff 	sethi  %hi(0x3fc00), %g1
   88388:	82 10 63 fe 	or  %g1, 0x3fe, %g1	! 3fffe <c2_metadata-0x46d96>
   8838c:	80 a0 40 1a 	cmp  %g1, %i2
   88390:	0a 80 01 76 	bcs  88968 <c2_locate+0x6a0>
   88394:	a0 10 00 08 	mov  %o0, %l0
   88398:	80 a2 20 00 	cmp  %o0, 0
   8839c:	02 80 01 73 	be  88968 <c2_locate+0x6a0>
   883a0:	03 00 01 00 	sethi  %hi(0x40000), %g1
   883a4:	82 20 40 1d 	sub  %g1, %i5, %g1
   883a8:	80 a2 00 01 	cmp  %o0, %g1
   883ac:	18 80 01 6f 	bgu  88968 <c2_locate+0x6a0>
   883b0:	01 00 00 00 	nop 
   883b4:	c2 06 20 cc 	ld  [ %i0 + 0xcc ], %g1
   883b8:	80 a0 60 00 	cmp  %g1, 0
   883bc:	02 80 01 6b 	be  88968 <c2_locate+0x6a0>
   883c0:	82 00 7f ff 	add  %g1, -1, %g1
   883c4:	96 10 20 01 	mov  1, %o3
   883c8:	c2 26 20 cc 	st  %g1, [ %i0 + 0xcc ]
   883cc:	94 10 00 1c 	mov  %i4, %o2
   883d0:	92 10 00 1d 	mov  %i5, %o1
   883d4:	9f c6 c0 00 	call  %i3
   883d8:	90 10 20 01 	mov  1, %o0
   883dc:	80 a2 20 01 	cmp  %o0, 1
   883e0:	12 80 01 62 	bne  88968 <c2_locate+0x6a0>
   883e4:	01 00 00 00 	nop 
   883e8:	c2 0e 23 26 	ldub  [ %i0 + 0x326 ], %g1
   883ec:	83 28 60 08 	sll  %g1, 8, %g1
   883f0:	fa 0e 23 27 	ldub  [ %i0 + 0x327 ], %i5
   883f4:	ba 17 40 01 	or  %i5, %g1, %i5
   883f8:	03 00 00 15 	sethi  %hi(0x5400), %g1
   883fc:	82 10 61 aa 	or  %g1, 0x1aa, %g1	! 55aa <c2_metadata-0x817ea>
   88400:	80 a7 40 01 	cmp  %i5, %g1
   88404:	12 80 01 59 	bne  88968 <c2_locate+0x6a0>
   88408:	01 00 00 00 	nop 
   8840c:	fa 0e 21 33 	ldub  [ %i0 + 0x133 ], %i5
   88410:	c2 0e 21 34 	ldub  [ %i0 + 0x134 ], %g1
   88414:	bb 2f 60 08 	sll  %i5, 8, %i5
   88418:	82 10 40 1d 	or  %g1, %i5, %g1
   8841c:	80 a0 60 02 	cmp  %g1, 2
   88420:	12 80 01 52 	bne  88968 <c2_locate+0x6a0>
   88424:	01 00 00 00 	nop 
   88428:	c2 0e 21 36 	ldub  [ %i0 + 0x136 ], %g1
   8842c:	83 28 60 08 	sll  %g1, 8, %g1
   88430:	e4 0e 21 37 	ldub  [ %i0 + 0x137 ], %l2
   88434:	a4 14 80 01 	or  %l2, %g1, %l2
   88438:	c2 0e 21 39 	ldub  [ %i0 + 0x139 ], %g1
   8843c:	83 28 60 08 	sll  %g1, 8, %g1
   88440:	e2 0e 21 3a 	ldub  [ %i0 + 0x13a ], %l1
   88444:	fa 0e 21 3e 	ldub  [ %i0 + 0x13e ], %i5
   88448:	a2 14 40 01 	or  %l1, %g1, %l1
   8844c:	bb 2f 60 08 	sll  %i5, 8, %i5
   88450:	c2 0e 21 3f 	ldub  [ %i0 + 0x13f ], %g1
   88454:	82 10 40 1d 	or  %g1, %i5, %g1
   88458:	b7 28 60 08 	sll  %g1, 8, %i3
   8845c:	83 30 60 08 	srl  %g1, 8, %g1
   88460:	b6 16 c0 01 	or  %i3, %g1, %i3
   88464:	c2 0e 21 3b 	ldub  [ %i0 + 0x13b ], %g1
   88468:	83 28 60 08 	sll  %g1, 8, %g1
   8846c:	f2 0e 21 35 	ldub  [ %i0 + 0x135 ], %i1
   88470:	f4 0e 21 38 	ldub  [ %i0 + 0x138 ], %i2
   88474:	b7 2e e0 10 	sll  %i3, 0x10, %i3
   88478:	fa 0e 21 3c 	ldub  [ %i0 + 0x13c ], %i5
   8847c:	b7 36 e0 10 	srl  %i3, 0x10, %i3
   88480:	ba 17 40 01 	or  %i5, %g1, %i5
   88484:	f2 26 20 14 	st  %i1, [ %i0 + 0x14 ]
   88488:	83 2f 60 08 	sll  %i5, 8, %g1
   8848c:	f4 26 20 24 	st  %i2, [ %i0 + 0x24 ]
   88490:	bb 37 60 08 	srl  %i5, 8, %i5
   88494:	f6 26 20 18 	st  %i3, [ %i0 + 0x18 ]
   88498:	82 10 40 1d 	or  %g1, %i5, %g1
   8849c:	83 28 60 10 	sll  %g1, 0x10, %g1
   884a0:	83 30 60 10 	srl  %g1, 0x10, %g1
   884a4:	80 a0 60 00 	cmp  %g1, 0
   884a8:	12 80 00 05 	bne  884bc <c2_locate+0x1f4>
   884ac:	c2 26 20 04 	st  %g1, [ %i0 + 4 ]
   884b0:	7f ff fe 77 	call  87e8c <le32>
   884b4:	90 06 21 48 	add  %i0, 0x148, %o0
   884b8:	d0 26 20 04 	st  %o0, [ %i0 + 4 ]
   884bc:	82 06 7f ff 	add  %i1, -1, %g1
   884c0:	80 a0 60 7f 	cmp  %g1, 0x7f
   884c4:	18 80 01 29 	bgu  88968 <c2_locate+0x6a0>
   884c8:	9f 2c a0 08 	sll  %l2, 8, %o7
   884cc:	80 8e 40 01 	btst  %i1, %g1
   884d0:	a5 34 a0 08 	srl  %l2, 8, %l2
   884d4:	9e 13 c0 12 	or  %o7, %l2, %o7
   884d8:	9f 2b e0 10 	sll  %o7, 0x10, %o7
   884dc:	12 80 01 23 	bne  88968 <c2_locate+0x6a0>
   884e0:	9f 33 e0 10 	srl  %o7, 0x10, %o7
   884e4:	80 a3 e0 00 	cmp  %o7, 0
   884e8:	02 80 01 20 	be  88968 <c2_locate+0x6a0>
   884ec:	82 06 bf ff 	add  %i2, -1, %g1
   884f0:	80 a0 60 01 	cmp  %g1, 1
   884f4:	18 80 00 03 	bgu  88500 <c2_locate+0x238>
   884f8:	ba 10 20 01 	mov  1, %i5
   884fc:	ba 10 20 00 	clr  %i5
   88500:	80 8f 60 01 	btst  1, %i5
   88504:	12 80 01 19 	bne  88968 <c2_locate+0x6a0>
   88508:	80 a6 e0 00 	cmp  %i3, 0
   8850c:	02 80 01 17 	be  88968 <c2_locate+0x6a0>
   88510:	bb 2c 60 08 	sll  %l1, 8, %i5
   88514:	a3 34 60 08 	srl  %l1, 8, %l1
   88518:	ba 17 40 11 	or  %i5, %l1, %i5
   8851c:	bb 2f 60 10 	sll  %i5, 0x10, %i5
   88520:	bb 37 60 10 	srl  %i5, 0x10, %i5
   88524:	82 07 7f ff 	add  %i5, -1, %g1
   88528:	80 a0 6f ff 	cmp  %g1, 0xfff
   8852c:	18 80 01 0f 	bgu  88968 <c2_locate+0x6a0>
   88530:	19 00 01 00 	sethi  %hi(0x40000), %o4
   88534:	c2 06 20 04 	ld  [ %i0 + 4 ], %g1
   88538:	da 06 00 00 	ld  [ %i0 ], %o5
   8853c:	98 23 00 0d 	sub  %o4, %o5, %o4
   88540:	80 a0 40 0c 	cmp  %g1, %o4
   88544:	18 80 01 09 	bgu  88968 <c2_locate+0x6a0>
   88548:	80 a4 00 01 	cmp  %l0, %g1
   8854c:	1a 80 00 04 	bcc  8855c <c2_locate+0x294>
   88550:	80 a4 20 00 	cmp  %l0, 0
   88554:	12 80 01 05 	bne  88968 <c2_locate+0x6a0>
   88558:	01 00 00 00 	nop 
   8855c:	9e 03 c0 0d 	add  %o7, %o5, %o7
   88560:	ba 07 60 0f 	add  %i5, 0xf, %i5
   88564:	b4 5e 80 1b 	smul  %i2, %i3, %i2
   88568:	bb 37 60 04 	srl  %i5, 4, %i5
   8856c:	b4 06 80 0f 	add  %i2, %o7, %i2
   88570:	fa 26 20 1c 	st  %i5, [ %i0 + 0x1c ]
   88574:	de 26 20 08 	st  %o7, [ %i0 + 8 ]
   88578:	ba 07 40 1a 	add  %i5, %i2, %i5
   8857c:	f4 26 20 0c 	st  %i2, [ %i0 + 0xc ]
   88580:	82 00 40 0d 	add  %g1, %o5, %g1
   88584:	80 a7 40 01 	cmp  %i5, %g1
   88588:	1a 80 00 f8 	bcc  88968 <c2_locate+0x6a0>
   8858c:	fa 26 20 10 	st  %i5, [ %i0 + 0x10 ]
   88590:	82 20 40 1d 	sub  %g1, %i5, %g1
   88594:	80 a6 60 01 	cmp  %i1, 1
   88598:	32 80 00 64 	bne,a   88728 <c2_locate+0x460>
   8859c:	83 30 60 01 	srl  %g1, 1, %g1
   885a0:	b4 00 7f ff 	add  %g1, -1, %i2
   885a4:	3b 00 00 3f 	sethi  %hi(0xfc00), %i5
   885a8:	ba 17 63 f3 	or  %i5, 0x3f3, %i5	! fff3 <c2_metadata-0x76da1>
   885ac:	80 a6 80 1d 	cmp  %i2, %i5
   885b0:	18 80 00 ee 	bgu  88968 <c2_locate+0x6a0>
   885b4:	c2 26 20 20 	st  %g1, [ %i0 + 0x20 ]
   885b8:	80 a0 6f f4 	cmp  %g1, 0xff4
   885bc:	18 80 00 03 	bgu  885c8 <c2_locate+0x300>
   885c0:	ba 10 20 10 	mov  0x10, %i5
   885c4:	ba 10 20 0c 	mov  0xc, %i5
   885c8:	fa 26 20 28 	st  %i5, [ %i0 + 0x28 ]
   885cc:	82 00 60 02 	add  %g1, 2, %g1
   885d0:	80 a7 60 0c 	cmp  %i5, 0xc
   885d4:	12 80 00 03 	bne  885e0 <c2_locate+0x318>
   885d8:	b4 10 20 04 	mov  4, %i2
   885dc:	b4 10 20 03 	mov  3, %i2
   885e0:	82 58 40 1a 	smul  %g1, %i2, %g1
   885e4:	b7 2e e0 09 	sll  %i3, 9, %i3
   885e8:	82 00 60 01 	inc  %g1
   885ec:	83 30 60 01 	srl  %g1, 1, %g1
   885f0:	80 a0 40 1b 	cmp  %g1, %i3
   885f4:	18 80 00 dd 	bgu  88968 <c2_locate+0x6a0>
   885f8:	9a 07 bf 7c 	add  %fp, -132, %o5
   885fc:	98 07 bf 78 	add  %fp, -136, %o4
   88600:	96 10 20 01 	mov  1, %o3
   88604:	15 00 02 22 	sethi  %hi(0x88800), %o2
   88608:	92 10 20 00 	clr  %o1
   8860c:	94 12 a2 30 	or  %o2, 0x230, %o2
   88610:	7f ff fe 43 	call  87f1c <find>
   88614:	90 10 00 18 	mov  %i0, %o0
   88618:	80 a2 20 00 	cmp  %o0, 0
   8861c:	02 80 00 d3 	be  88968 <c2_locate+0x6a0>
   88620:	9a 07 bf 7c 	add  %fp, -132, %o5
   88624:	98 07 bf 78 	add  %fp, -136, %o4
   88628:	96 10 20 01 	mov  1, %o3
   8862c:	15 00 02 22 	sethi  %hi(0x88800), %o2
   88630:	d2 07 bf 78 	ld  [ %fp + -136 ], %o1
   88634:	94 12 a2 40 	or  %o2, 0x240, %o2
   88638:	7f ff fe 39 	call  87f1c <find>
   8863c:	90 10 00 18 	mov  %i0, %o0
   88640:	80 a2 20 00 	cmp  %o0, 0
   88644:	02 80 00 c9 	be  88968 <c2_locate+0x6a0>
   88648:	9a 07 bf 7c 	add  %fp, -132, %o5
   8864c:	98 07 bf 78 	add  %fp, -136, %o4
   88650:	96 10 20 00 	clr  %o3
   88654:	15 00 02 22 	sethi  %hi(0x88800), %o2
   88658:	d2 07 bf 78 	ld  [ %fp + -136 ], %o1
   8865c:	94 12 a2 50 	or  %o2, 0x250, %o2
   88660:	7f ff fe 2f 	call  87f1c <find>
   88664:	90 10 00 18 	mov  %i0, %o0
   88668:	80 a2 20 00 	cmp  %o0, 0
   8866c:	02 80 00 bf 	be  88968 <c2_locate+0x6a0>
   88670:	c2 07 bf 7c 	ld  [ %fp + -132 ], %g1
   88674:	3b 00 00 0a 	sethi  %hi(0x2800), %i5
   88678:	b6 00 7f b0 	add  %g1, -80, %i3
   8867c:	80 a6 c0 1d 	cmp  %i3, %i5
   88680:	18 80 00 ba 	bgu  88968 <c2_locate+0x6a0>
   88684:	b2 10 20 00 	clr  %i1
   88688:	c2 26 20 ac 	st  %g1, [ %i0 + 0xac ]
   8868c:	82 00 61 ff 	add  %g1, 0x1ff, %g1
   88690:	a0 10 20 00 	clr  %l0
   88694:	83 30 60 09 	srl  %g1, 9, %g1
   88698:	a4 07 bf 80 	add  %fp, -128, %l2
   8869c:	c2 26 20 b0 	st  %g1, [ %i0 + 0xb0 ]
   886a0:	e2 06 20 b0 	ld  [ %i0 + 0xb0 ], %l1
   886a4:	80 a4 40 19 	cmp  %l1, %i1
   886a8:	18 80 00 22 	bgu  88730 <c2_locate+0x468>
   886ac:	fa 07 bf 78 	ld  [ %fp + -136 ], %i5
   886b0:	f6 06 20 28 	ld  [ %i0 + 0x28 ], %i3
   886b4:	03 00 00 3f 	sethi  %hi(0xfc00), %g1
   886b8:	80 a6 e0 0c 	cmp  %i3, 0xc
   886bc:	12 80 00 03 	bne  886c8 <c2_locate+0x400>
   886c0:	82 10 63 f8 	or  %g1, 0x3f8, %g1
   886c4:	82 10 2f f8 	mov  0xff8, %g1
   886c8:	80 a0 40 1d 	cmp  %g1, %i5
   886cc:	18 80 00 a7 	bgu  88968 <c2_locate+0x6a0>
   886d0:	01 00 00 00 	nop 
   886d4:	c2 06 20 cc 	ld  [ %i0 + 0xcc ], %g1
   886d8:	80 a0 60 00 	cmp  %g1, 0
   886dc:	02 80 00 a3 	be  88968 <c2_locate+0x6a0>
   886e0:	d2 06 20 2c 	ld  [ %i0 + 0x2c ], %o1
   886e4:	3b 00 00 ff 	sethi  %hi(0x3fc00), %i5
   886e8:	ba 17 63 ff 	or  %i5, 0x3ff, %i5	! 3ffff <c2_metadata-0x46d95>
   886ec:	80 a7 40 09 	cmp  %i5, %o1
   886f0:	0a 80 00 9e 	bcs  88968 <c2_locate+0x6a0>
   886f4:	82 00 7f ff 	add  %g1, -1, %g1
   886f8:	96 10 20 01 	mov  1, %o3
   886fc:	c2 26 20 cc 	st  %g1, [ %i0 + 0xcc ]
   88700:	94 10 00 1c 	mov  %i4, %o2
   88704:	03 00 00 80 	sethi  %hi(0x20000), %g1
   88708:	82 10 60 98 	or  %g1, 0x98, %g1	! 20098 <c2_metadata-0x66cfc>
   8870c:	9f c0 40 00 	call  %g1
   88710:	90 10 20 01 	mov  1, %o0
   88714:	90 1a 20 01 	xor  %o0, 1, %o0
   88718:	80 a0 00 08 	cmp  %g0, %o0
   8871c:	b0 60 3f ff 	subx  %g0, -1, %i0
   88720:	81 c7 e0 08 	ret 
   88724:	81 e8 00 00 	restore 
   88728:	10 bf ff 9b 	b  88594 <c2_locate+0x2cc>
   8872c:	b3 36 60 01 	srl  %i1, 1, %i1
   88730:	92 10 00 1d 	mov  %i5, %o1
   88734:	7f ff fd e9 	call  87ed8 <cluster_ok>
   88738:	90 10 00 18 	mov  %i0, %o0
   8873c:	80 a4 20 20 	cmp  %l0, 0x20
   88740:	02 80 00 8a 	be  88968 <c2_locate+0x6a0>
   88744:	80 a2 20 00 	cmp  %o0, 0
   88748:	02 80 00 88 	be  88968 <c2_locate+0x6a0>
   8874c:	82 10 20 00 	clr  %g1
   88750:	80 a4 00 01 	cmp  %l0, %g1
   88754:	12 80 00 36 	bne  8882c <c2_locate+0x564>
   88758:	b7 28 60 02 	sll  %g1, 2, %i3
   8875c:	83 2c 20 02 	sll  %l0, 2, %g1
   88760:	de 06 20 14 	ld  [ %i0 + 0x14 ], %o7
   88764:	b4 07 7f fe 	add  %i5, -2, %i2
   88768:	fa 24 80 01 	st  %i5, [ %l2 + %g1 ]
   8876c:	b4 5e 80 0f 	smul  %i2, %o7, %i2
   88770:	b6 10 20 00 	clr  %i3
   88774:	9a 06 20 28 	add  %i0, 0x28, %o5
   88778:	80 a6 40 11 	cmp  %i1, %l1
   8877c:	1a 80 00 04 	bcc  8878c <c2_locate+0x4c4>
   88780:	80 a6 c0 0f 	cmp  %i3, %o7
   88784:	2a 80 00 30 	bcs,a   88844 <c2_locate+0x57c>
   88788:	c2 06 20 10 	ld  [ %i0 + 0x10 ], %g1
   8878c:	c2 06 20 28 	ld  [ %i0 + 0x28 ], %g1
   88790:	80 a0 60 0c 	cmp  %g1, 0xc
   88794:	12 80 00 04 	bne  887a4 <c2_locate+0x4dc>
   88798:	a8 07 40 1d 	add  %i5, %i5, %l4
   8879c:	a9 37 60 01 	srl  %i5, 1, %l4
   887a0:	a8 05 00 1d 	add  %l4, %i5, %l4
   887a4:	92 10 00 1d 	mov  %i5, %o1
   887a8:	7f ff fd cc 	call  87ed8 <cluster_ok>
   887ac:	90 10 00 18 	mov  %i0, %o0
   887b0:	80 a2 20 00 	cmp  %o0, 0
   887b4:	02 80 00 6d 	be  88968 <c2_locate+0x6a0>
   887b8:	af 35 20 09 	srl  %l4, 9, %l7
   887bc:	c2 06 20 18 	ld  [ %i0 + 0x18 ], %g1
   887c0:	80 a5 c0 01 	cmp  %l7, %g1
   887c4:	1a 80 00 69 	bcc  88968 <c2_locate+0x6a0>
   887c8:	2b 00 00 ff 	sethi  %hi(0x3fc00), %l5
   887cc:	a6 10 20 00 	clr  %l3
   887d0:	a2 10 20 00 	clr  %l1
   887d4:	aa 15 63 ff 	or  %l5, 0x3ff, %l5
   887d8:	c2 06 20 24 	ld  [ %i0 + 0x24 ], %g1
   887dc:	80 a4 c0 01 	cmp  %l3, %g1
   887e0:	2a 80 00 20 	bcs,a   88860 <c2_locate+0x598>
   887e4:	c2 06 20 08 	ld  [ %i0 + 8 ], %g1
   887e8:	92 10 00 11 	mov  %l1, %o1
   887ec:	7f ff fd bb 	call  87ed8 <cluster_ok>
   887f0:	90 10 00 18 	mov  %i0, %o0
   887f4:	80 a2 20 00 	cmp  %o0, 0
   887f8:	32 80 00 0b 	bne,a   88824 <c2_locate+0x55c>
   887fc:	a0 04 20 01 	inc  %l0
   88800:	fa 06 20 28 	ld  [ %i0 + 0x28 ], %i5
   88804:	03 00 00 3f 	sethi  %hi(0xfc00), %g1
   88808:	80 a7 60 0c 	cmp  %i5, 0xc
   8880c:	12 80 00 03 	bne  88818 <c2_locate+0x550>
   88810:	82 10 63 f8 	or  %g1, 0x3f8, %g1
   88814:	82 10 2f f8 	mov  0xff8, %g1
   88818:	80 a4 40 01 	cmp  %l1, %g1
   8881c:	0a 80 00 53 	bcs  88968 <c2_locate+0x6a0>
   88820:	a0 04 20 01 	inc  %l0
   88824:	10 bf ff 9f 	b  886a0 <c2_locate+0x3d8>
   88828:	e2 27 bf 78 	st  %l1, [ %fp + -136 ]
   8882c:	f6 04 80 1b 	ld  [ %l2 + %i3 ], %i3
   88830:	80 a6 c0 1d 	cmp  %i3, %i5
   88834:	02 80 00 4d 	be  88968 <c2_locate+0x6a0>
   88838:	82 00 60 01 	inc  %g1
   8883c:	10 bf ff c6 	b  88754 <c2_locate+0x48c>
   88840:	80 a4 00 01 	cmp  %l0, %g1
   88844:	b2 06 60 01 	inc  %i1
   88848:	82 06 80 01 	add  %i2, %g1, %g1
   8884c:	99 2e 60 02 	sll  %i1, 2, %o4
   88850:	82 00 40 1b 	add  %g1, %i3, %g1
   88854:	b6 06 e0 01 	inc  %i3
   88858:	10 bf ff c8 	b  88778 <c2_locate+0x4b0>
   8885c:	c2 23 40 0c 	st  %g1, [ %o5 + %o4 ]
   88860:	82 05 c0 01 	add  %l7, %g1, %g1
   88864:	d2 06 20 18 	ld  [ %i0 + 0x18 ], %o1
   88868:	92 5c c0 09 	smul  %l3, %o1, %o1
   8886c:	b4 02 40 01 	add  %o1, %g1, %i2
   88870:	80 a5 40 1a 	cmp  %l5, %i2
   88874:	0a 80 00 3d 	bcs  88968 <c2_locate+0x6a0>
   88878:	c2 06 20 cc 	ld  [ %i0 + 0xcc ], %g1
   8887c:	80 a0 60 00 	cmp  %g1, 0
   88880:	02 80 00 3a 	be  88968 <c2_locate+0x6a0>
   88884:	82 00 7f ff 	add  %g1, -1, %g1
   88888:	2d 00 00 80 	sethi  %hi(0x20000), %l6
   8888c:	c2 26 20 cc 	st  %g1, [ %i0 + 0xcc ]
   88890:	ac 15 a0 98 	or  %l6, 0x98, %l6
   88894:	96 10 20 01 	mov  1, %o3
   88898:	94 10 00 1c 	mov  %i4, %o2
   8889c:	92 10 00 1a 	mov  %i2, %o1
   888a0:	9f c5 80 00 	call  %l6
   888a4:	90 10 20 01 	mov  1, %o0
   888a8:	80 a2 20 01 	cmp  %o0, 1
   888ac:	12 80 00 2f 	bne  88968 <c2_locate+0x6a0>
   888b0:	9e 0d 21 ff 	and  %l4, 0x1ff, %o7
   888b4:	82 06 00 0f 	add  %i0, %o7, %g1
   888b8:	80 a3 e1 ff 	cmp  %o7, 0x1ff
   888bc:	12 80 00 29 	bne  88960 <c2_locate+0x698>
   888c0:	f6 08 61 28 	ldub  [ %g1 + 0x128 ], %i3
   888c4:	82 05 e0 01 	add  %l7, 1, %g1
   888c8:	de 06 20 18 	ld  [ %i0 + 0x18 ], %o7
   888cc:	80 a0 40 0f 	cmp  %g1, %o7
   888d0:	1a 80 00 26 	bcc  88968 <c2_locate+0x6a0>
   888d4:	01 00 00 00 	nop 
   888d8:	c2 06 20 cc 	ld  [ %i0 + 0xcc ], %g1
   888dc:	80 a0 60 00 	cmp  %g1, 0
   888e0:	02 80 00 22 	be  88968 <c2_locate+0x6a0>
   888e4:	92 06 a0 01 	add  %i2, 1, %o1
   888e8:	35 00 01 00 	sethi  %hi(0x40000), %i2
   888ec:	80 a2 40 1a 	cmp  %o1, %i2
   888f0:	02 80 00 1e 	be  88968 <c2_locate+0x6a0>
   888f4:	82 00 7f ff 	add  %g1, -1, %g1
   888f8:	96 10 20 01 	mov  1, %o3
   888fc:	c2 26 20 cc 	st  %g1, [ %i0 + 0xcc ]
   88900:	9f c5 80 00 	call  %l6
   88904:	94 10 00 1c 	mov  %i4, %o2
   88908:	80 a2 20 01 	cmp  %o0, 1
   8890c:	12 80 00 17 	bne  88968 <c2_locate+0x6a0>
   88910:	01 00 00 00 	nop 
   88914:	c2 0e 21 28 	ldub  [ %i0 + 0x128 ], %g1
   88918:	83 28 60 08 	sll  %g1, 8, %g1
   8891c:	82 10 40 1b 	or  %g1, %i3, %g1
   88920:	f6 06 20 28 	ld  [ %i0 + 0x28 ], %i3
   88924:	80 a6 e0 0c 	cmp  %i3, 0xc
   88928:	12 80 00 07 	bne  88944 <c2_locate+0x67c>
   8892c:	80 a4 e0 00 	cmp  %l3, 0
   88930:	80 8f 60 01 	btst  1, %i5
   88934:	22 80 00 03 	be,a   88940 <c2_locate+0x678>
   88938:	82 08 6f ff 	and  %g1, 0xfff, %g1
   8893c:	83 30 60 04 	srl  %g1, 4, %g1
   88940:	80 a4 e0 00 	cmp  %l3, 0
   88944:	02 80 00 04 	be  88954 <c2_locate+0x68c>
   88948:	80 a4 40 01 	cmp  %l1, %g1
   8894c:	12 80 00 07 	bne  88968 <c2_locate+0x6a0>
   88950:	01 00 00 00 	nop 
   88954:	a6 04 e0 01 	inc  %l3
   88958:	10 bf ff a0 	b  887d8 <c2_locate+0x510>
   8895c:	a2 10 00 01 	mov  %g1, %l1
   88960:	10 bf ff ee 	b  88918 <c2_locate+0x650>
   88964:	c2 08 61 29 	ldub  [ %g1 + 0x129 ], %g1
   88968:	81 c7 e0 08 	ret 
   8896c:	91 e8 20 00 	restore  %g0, 0, %o0

00088970 <c2_repaint_tail>:
   88970:	03 00 01 bc 	sethi  %hi(0x6f000), %g1
   88974:	81 c0 63 90 	jmp  %g1 + 0x390	! 6f390 <c2_metadata-0x17a04>
   88978:	01 00 00 00 	nop 

0008897c <c2_sector_tail>:
   8897c:	de 22 20 38 	st  %o7, [ %o0 + 0x38 ]
   88980:	d2 02 20 2c 	ld  [ %o0 + 0x2c ], %o1
   88984:	d4 02 20 30 	ld  [ %o0 + 0x30 ], %o2
   88988:	96 10 20 01 	mov  1, %o3
   8898c:	03 00 00 80 	sethi  %hi(0x20000), %g1
   88990:	9f c0 60 98 	call  %g1 + 0x98	! 20098 <c2_metadata-0x66cfc>
   88994:	90 10 20 01 	mov  1, %o0
   88998:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   8899c:	c2 00 60 d0 	ld  [ %g1 + 0xd0 ], %g1	! 17ef8d0 <c2_payload_end+0x1766e74>
   889a0:	82 08 7f e0 	and  %g1, -32, %g1
   889a4:	80 a2 20 01 	cmp  %o0, 1
   889a8:	02 80 00 03 	be  889b4 <c2_sector_tail+0x38>
   889ac:	94 10 20 02 	mov  2, %o2
   889b0:	94 10 20 03 	mov  3, %o2
   889b4:	d4 20 60 34 	st  %o2, [ %g1 + 0x34 ]
   889b8:	de 00 60 38 	ld  [ %g1 + 0x38 ], %o7
   889bc:	81 c3 e0 08 	retl 
   889c0:	01 00 00 00 	nop 
