
D:\Tudi\Proiecte\c2proj\c2-exspark-loader\bridge-v1.1\build\a\bridge.elf:     file format elf32-sparc


Disassembly of section .text:

00086d94 <c2_metadata>:
   86d94:	9d e3 bf 98 	save  %sp, -104, %sp
   86d98:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   86d9c:	82 10 60 d0 	or  %g1, 0xd0, %g1	! 17ef8d0 <c2_payload_end+0x17671dc>
   86da0:	c2 00 40 00 	ld  [ %g1 ], %g1
   86da4:	80 88 60 01 	btst  1, %g1
   86da8:	02 80 00 14 	be  86df8 <c2_metadata+0x64>
   86dac:	b8 10 20 00 	clr  %i4
   86db0:	03 00 00 9c 	sethi  %hi(0x27000), %g1
   86db4:	82 10 61 fc 	or  %g1, 0x1fc, %g1	! 271fc <c2_metadata-0x5fb98>
   86db8:	9f c0 40 00 	call  %g1
   86dbc:	01 00 00 00 	nop 
   86dc0:	03 00 5f 87 	sethi  %hi(0x17e1c00), %g1
   86dc4:	82 10 60 c4 	or  %g1, 0xc4, %g1	! 17e1cc4 <c2_payload_end+0x17595d0>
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
   86dfc:	82 10 61 9c 	or  %g1, 0x19c, %g1	! d159c <c2_payload_end+0x48ea8>
   86e00:	9f c0 40 00 	call  %g1
   86e04:	90 10 00 18 	mov  %i0, %o0
   86e08:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   86e0c:	82 10 60 d0 	or  %g1, 0xd0, %g1	! 17ef8d0 <c2_payload_end+0x17671dc>
   86e10:	fa 00 40 00 	ld  [ %g1 ], %i5
   86e14:	80 a7 20 00 	cmp  %i4, 0
   86e18:	02 80 00 17 	be  86e74 <c2_metadata+0xe0>
   86e1c:	b0 10 00 08 	mov  %o0, %i0
   86e20:	80 8f 60 01 	btst  1, %i5
   86e24:	02 80 00 14 	be  86e74 <c2_metadata+0xe0>
   86e28:	3b 00 5f 8c 	sethi  %hi(0x17e3000), %i5
   86e2c:	b8 17 60 3d 	or  %i5, 0x3d, %i4	! 17e303d <c2_payload_end+0x175a949>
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
   86f84:	82 10 62 80 	or  %g1, 0x280, %g1	! 88680 <magic.0>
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
   87010:	40 00 01 94 	call  87660 <c2_core>
   87014:	90 10 20 06 	mov  6, %o0
   87018:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   8701c:	82 10 60 d0 	or  %g1, 0xd0, %g1	! 17ef8d0 <c2_payload_end+0x17671dc>
   87020:	fa 00 40 00 	ld  [ %g1 ], %i5
   87024:	ba 0f 7f fc 	and  %i5, -4, %i5
   87028:	fa 20 40 00 	st  %i5, [ %g1 ]
   8702c:	80 a6 20 24 	cmp  %i0, 0x24
   87030:	32 80 00 17 	bne,a   8708c <c2_playback_open+0x80>
   87034:	90 10 00 18 	mov  %i0, %o0
   87038:	3b 00 5f 76 	sethi  %hi(0x17dd800), %i5
   8703c:	b8 17 60 2c 	or  %i5, 0x2c, %i4	! 17dd82c <c2_payload_end+0x1755138>
   87040:	f8 07 00 00 	ld  [ %i4 ], %i4
   87044:	80 a7 20 00 	cmp  %i4, 0
   87048:	22 80 00 11 	be,a   8708c <c2_playback_open+0x80>
   8704c:	90 10 00 18 	mov  %i0, %o0
   87050:	39 00 5f 75 	sethi  %hi(0x17dd400), %i4
   87054:	b8 17 23 cc 	or  %i4, 0x3cc, %i4	! 17dd7cc <c2_payload_end+0x17550d8>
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
   870a4:	82 10 60 d0 	or  %g1, 0xd0, %g1	! 17ef8d0 <c2_payload_end+0x17671dc>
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
   870f8:	ba 10 60 3d 	or  %g1, 0x3d, %i5	! 17e303d <c2_payload_end+0x175a949>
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
   87138:	82 10 60 d0 	or  %g1, 0xd0, %g1	! 17ef8d0 <c2_payload_end+0x17671dc>
   8713c:	fa 00 40 00 	ld  [ %g1 ], %i5
   87140:	ba 0f 7f fd 	and  %i5, -3, %i5
   87144:	fa 20 40 00 	st  %i5, [ %g1 ]
   87148:	81 c7 e0 08 	ret 
   8714c:	91 e8 00 08 	restore  %g0, %o0, %o0

00087150 <c2_idle>:
   87150:	9d e3 bf a0 	save  %sp, -96, %sp
   87154:	40 00 01 0c 	call  87584 <c2_context>
   87158:	01 00 00 00 	nop 
   8715c:	80 a2 20 00 	cmp  %o0, 0
   87160:	02 80 00 05 	be  87174 <c2_idle+0x24>
   87164:	92 10 00 19 	mov  %i1, %o1
   87168:	40 00 01 3e 	call  87660 <c2_core>
   8716c:	90 10 20 07 	mov  7, %o0
   87170:	92 10 00 19 	mov  %i1, %o1
   87174:	03 00 02 71 	sethi  %hi(0x9c400), %g1
   87178:	82 10 62 f8 	or  %g1, 0x2f8, %g1	! 9c6f8 <c2_payload_end+0x14004>
   8717c:	9f c0 40 00 	call  %g1
   87180:	90 10 00 18 	mov  %i0, %o0
   87184:	40 00 01 4c 	call  876b4 <c2_load_tick>
   87188:	b0 10 00 08 	mov  %o0, %i0
   8718c:	81 c7 e0 08 	ret 
   87190:	81 e8 00 00 	restore 

00087194 <c2_display>:
   87194:	9d e3 bf a0 	save  %sp, -96, %sp
   87198:	40 00 00 fb 	call  87584 <c2_context>
   8719c:	01 00 00 00 	nop 
   871a0:	80 a2 20 00 	cmp  %o0, 0
   871a4:	02 80 00 05 	be  871b8 <c2_display+0x24>
   871a8:	92 10 00 19 	mov  %i1, %o1
   871ac:	40 00 01 2d 	call  87660 <c2_core>
   871b0:	90 10 20 07 	mov  7, %o0
   871b4:	92 10 00 19 	mov  %i1, %o1
   871b8:	03 00 02 70 	sethi  %hi(0x9c000), %g1
   871bc:	82 10 63 38 	or  %g1, 0x338, %g1	! 9c338 <c2_payload_end+0x13c44>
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
   871f0:	40 00 00 e5 	call  87584 <c2_context>
   871f4:	01 00 00 00 	nop 
   871f8:	80 a2 20 00 	cmp  %o0, 0
   871fc:	02 80 00 04 	be  8720c <c2_receive+0x3c>
   87200:	01 00 00 00 	nop 
   87204:	40 00 01 17 	call  87660 <c2_core>
   87208:	90 10 20 07 	mov  7, %o0	! 7 <c2_metadata-0x86d8d>
   8720c:	81 c7 e0 08 	ret 
   87210:	81 e8 00 00 	restore 

00087214 <c2_key>:
   87214:	9d e3 bf a0 	save  %sp, -96, %sp
   87218:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   8721c:	82 10 60 d0 	or  %g1, 0xd0, %g1	! 17ef8d0 <c2_payload_end+0x17671dc>
   87220:	fa 00 40 00 	ld  [ %g1 ], %i5
   87224:	80 8f 60 08 	btst  8, %i5
   87228:	12 80 00 10 	bne  87268 <c2_key+0x54>
   8722c:	01 00 00 00 	nop 
   87230:	40 00 00 d5 	call  87584 <c2_context>
   87234:	01 00 00 00 	nop 
   87238:	80 a2 20 00 	cmp  %o0, 0
   8723c:	02 80 00 05 	be  87250 <c2_key+0x3c>
   87240:	90 10 00 18 	mov  %i0, %o0
   87244:	40 00 01 07 	call  87660 <c2_core>
   87248:	90 10 20 06 	mov  6, %o0
   8724c:	90 10 00 18 	mov  %i0, %o0
   87250:	03 00 02 db 	sethi  %hi(0xb6c00), %g1
   87254:	82 10 63 60 	or  %g1, 0x360, %g1	! b6f60 <c2_payload_end+0x2e86c>
   87258:	9f c0 40 00 	call  %g1
   8725c:	92 10 00 19 	mov  %i1, %o1
   87260:	81 c7 e0 08 	ret 
   87264:	91 e8 00 08 	restore  %g0, %o0, %o0
   87268:	fa 00 40 00 	ld  [ %g1 ], %i5
   8726c:	80 a7 60 1f 	cmp  %i5, 0x1f
   87270:	08 bf ff f0 	bleu  87230 <c2_key+0x1c>
   87274:	01 00 00 00 	nop 
   87278:	fa 00 40 00 	ld  [ %g1 ], %i5
   8727c:	b8 0e 20 ff 	and  %i0, 0xff, %i4
   87280:	80 a7 20 0f 	cmp  %i4, 0xf
   87284:	12 80 00 0b 	bne  872b0 <c2_key+0x9c>
   87288:	ba 0f 7f e0 	and  %i5, -32, %i5
   8728c:	c2 07 60 d4 	ld  [ %i5 + 0xd4 ], %g1
   87290:	80 a0 60 00 	cmp  %g1, 0
   87294:	02 80 00 07 	be  872b0 <c2_key+0x9c>
   87298:	90 10 20 04 	mov  4, %o0
   8729c:	c0 27 60 d4 	clr  [ %i5 + 0xd4 ]
   872a0:	40 00 00 f0 	call  87660 <c2_core>
   872a4:	01 00 00 00 	nop 
   872a8:	81 c7 e0 08 	ret 
   872ac:	81 e8 00 00 	restore 
   872b0:	40 00 00 b5 	call  87584 <c2_context>
   872b4:	01 00 00 00 	nop 
   872b8:	80 a2 20 00 	cmp  %o0, 0
   872bc:	02 bf ff dd 	be  87230 <c2_key+0x1c>
   872c0:	80 a7 20 0a 	cmp  %i4, 0xa
   872c4:	12 80 00 09 	bne  872e8 <c2_key+0xd4>
   872c8:	80 a7 20 0f 	cmp  %i4, 0xf
   872cc:	c2 07 60 d4 	ld  [ %i5 + 0xd4 ], %g1
   872d0:	80 a0 60 00 	cmp  %g1, 0
   872d4:	12 bf ff f5 	bne  872a8 <c2_key+0x94>
   872d8:	82 10 20 01 	mov  1, %g1
   872dc:	90 10 20 03 	mov  3, %o0
   872e0:	10 bf ff f0 	b  872a0 <c2_key+0x8c>
   872e4:	c2 27 60 d4 	st  %g1, [ %i5 + 0xd4 ]
   872e8:	12 bf ff d2 	bne  87230 <c2_key+0x1c>
   872ec:	01 00 00 00 	nop 
   872f0:	81 c7 e0 08 	ret 
   872f4:	81 e8 00 00 	restore 

000872f8 <be32>:
   872f8:	c2 0a 00 00 	ldub  [ %o0 ], %g1
   872fc:	83 28 60 18 	sll  %g1, 0x18, %g1
   87300:	da 0a 20 01 	ldub  [ %o0 + 1 ], %o5
   87304:	9b 2b 60 10 	sll  %o5, 0x10, %o5
   87308:	9a 13 40 01 	or  %o5, %g1, %o5
   8730c:	c2 0a 20 02 	ldub  [ %o0 + 2 ], %g1
   87310:	d0 0a 20 03 	ldub  [ %o0 + 3 ], %o0
   87314:	83 28 60 08 	sll  %g1, 8, %g1
   87318:	82 10 40 0d 	or  %g1, %o5, %g1
   8731c:	81 c3 e0 08 	retl 
   87320:	90 12 00 01 	or  %o0, %g1, %o0

00087324 <fail>:
   87324:	9d e3 bf a0 	save  %sp, -96, %sp
   87328:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   8732c:	82 10 60 d0 	or  %g1, 0xd0, %g1	! 17ef8d0 <c2_payload_end+0x17671dc>
   87330:	fa 00 40 00 	ld  [ %g1 ], %i5
   87334:	80 a7 60 1f 	cmp  %i5, 0x1f
   87338:	28 80 00 0a 	bleu,a   87360 <fail+0x3c>
   8733c:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   87340:	c2 00 40 00 	ld  [ %g1 ], %g1
   87344:	82 08 7f e0 	and  %g1, -32, %g1
   87348:	d0 00 60 d0 	ld  [ %g1 + 0xd0 ], %o0
   8734c:	03 00 03 62 	sethi  %hi(0xd8800), %g1
   87350:	82 10 62 d8 	or  %g1, 0x2d8, %g1	! d8ad8 <c2_payload_end+0x503e4>
   87354:	9f c0 40 00 	call  %g1
   87358:	01 00 00 00 	nop 
   8735c:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   87360:	82 10 60 d0 	or  %g1, 0xd0, %g1	! 17ef8d0 <c2_payload_end+0x17671dc>
   87364:	fa 00 40 00 	ld  [ %g1 ], %i5
   87368:	ba 0f 60 1f 	and  %i5, 0x1f, %i5
   8736c:	fa 20 40 00 	st  %i5, [ %g1 ]
   87370:	fa 00 40 00 	ld  [ %g1 ], %i5
   87374:	ba 0f 7f e5 	and  %i5, -27, %i5
   87378:	ba 17 60 10 	or  %i5, 0x10, %i5
   8737c:	fa 20 40 00 	st  %i5, [ %g1 ]
   87380:	81 c7 e0 08 	ret 
   87384:	81 e8 00 00 	restore 

00087388 <c2_crc>:
   87388:	1b 3b 6e 20 	sethi  %hi(0xedb88000), %o5
   8738c:	82 10 20 00 	clr  %g1
   87390:	9a 13 63 20 	or  %o5, 0x320, %o5
   87394:	80 a2 80 01 	cmp  %o2, %g1
   87398:	32 80 00 04 	bne,a   873a8 <c2_crc+0x20>
   8739c:	d8 0a 40 01 	ldub  [ %o1 + %g1 ], %o4
   873a0:	81 c3 e0 08 	retl 
   873a4:	01 00 00 00 	nop 
   873a8:	90 1a 00 0c 	xor  %o0, %o4, %o0
   873ac:	98 10 20 08 	mov  8, %o4
   873b0:	97 32 20 01 	srl  %o0, 1, %o3
   873b4:	98 83 3f ff 	addcc  %o4, -1, %o4
   873b8:	90 0a 20 01 	and  %o0, 1, %o0
   873bc:	90 20 00 08 	neg  %o0
   873c0:	90 0a 00 0d 	and  %o0, %o5, %o0
   873c4:	12 bf ff fb 	bne  873b0 <c2_crc+0x28>
   873c8:	90 1a c0 08 	xor  %o3, %o0, %o0
   873cc:	10 bf ff f2 	b  87394 <c2_crc+0xc>
   873d0:	82 00 60 01 	inc  %g1

000873d4 <header>:
   873d4:	9d e3 bf a0 	save  %sp, -96, %sp
   873d8:	3b 00 02 21 	sethi  %hi(0x88400), %i5
   873dc:	82 10 20 00 	clr  %g1
   873e0:	ba 17 62 88 	or  %i5, 0x288, %i5
   873e4:	f6 0e 40 01 	ldub  [ %i1 + %g1 ], %i3
   873e8:	f8 0f 40 01 	ldub  [ %i5 + %g1 ], %i4
   873ec:	80 a6 c0 1c 	cmp  %i3, %i4
   873f0:	02 80 00 04 	be  87400 <header+0x2c>
   873f4:	82 00 60 01 	inc  %g1
   873f8:	81 c7 e0 08 	ret 
   873fc:	91 e8 20 00 	restore  %g0, 0, %o0
   87400:	80 a0 60 08 	cmp  %g1, 8
   87404:	32 bf ff f9 	bne,a   873e8 <header+0x14>
   87408:	f6 0e 40 01 	ldub  [ %i1 + %g1 ], %i3
   8740c:	3b 00 02 21 	sethi  %hi(0x88400), %i5
   87410:	82 10 20 00 	clr  %g1
   87414:	b8 06 60 08 	add  %i1, 8, %i4
   87418:	ba 17 62 a8 	or  %i5, 0x2a8, %i5
   8741c:	f4 0f 00 01 	ldub  [ %i4 + %g1 ], %i2
   87420:	f6 0f 40 01 	ldub  [ %i5 + %g1 ], %i3
   87424:	80 a6 80 1b 	cmp  %i2, %i3
   87428:	12 bf ff f4 	bne  873f8 <header+0x24>
   8742c:	82 00 60 01 	inc  %g1
   87430:	80 a0 60 20 	cmp  %g1, 0x20
   87434:	32 bf ff fb 	bne,a   87420 <header+0x4c>
   87438:	f4 0f 00 01 	ldub  [ %i4 + %g1 ], %i2
   8743c:	7f ff ff af 	call  872f8 <be32>
   87440:	90 06 60 28 	add  %i1, 0x28, %o0
   87444:	80 a2 20 01 	cmp  %o0, 1
   87448:	12 bf ff ec 	bne  873f8 <header+0x24>
   8744c:	01 00 00 00 	nop 
   87450:	7f ff ff aa 	call  872f8 <be32>
   87454:	90 06 60 2c 	add  %i1, 0x2c, %o0
   87458:	80 a2 20 50 	cmp  %o0, 0x50
   8745c:	12 bf ff e7 	bne  873f8 <header+0x24>
   87460:	01 00 00 00 	nop 
   87464:	7f ff ff a5 	call  872f8 <be32>
   87468:	90 06 60 4c 	add  %i1, 0x4c, %o0
   8746c:	80 a2 20 00 	cmp  %o0, 0
   87470:	12 bf ff e2 	bne  873f8 <header+0x24>
   87474:	01 00 00 00 	nop 
   87478:	7f ff ff a0 	call  872f8 <be32>
   8747c:	90 06 60 40 	add  %i1, 0x40, %o0
   87480:	e0 06 20 ac 	ld  [ %i0 + 0xac ], %l0
   87484:	80 a2 00 10 	cmp  %o0, %l0
   87488:	12 bf ff dc 	bne  873f8 <header+0x24>
   8748c:	01 00 00 00 	nop 
   87490:	7f ff ff 9a 	call  872f8 <be32>
   87494:	90 06 60 48 	add  %i1, 0x48, %o0
   87498:	94 10 20 48 	mov  0x48, %o2
   8749c:	ba 10 00 08 	mov  %o0, %i5
   874a0:	92 10 00 19 	mov  %i1, %o1
   874a4:	7f ff ff b9 	call  87388 <c2_crc>
   874a8:	90 10 3f ff 	mov  -1, %o0
   874ac:	82 38 00 08 	xnor  %g0, %o0, %g1
   874b0:	80 a7 40 01 	cmp  %i5, %g1
   874b4:	12 bf ff d1 	bne  873f8 <header+0x24>
   874b8:	01 00 00 00 	nop 
   874bc:	7f ff ff 8f 	call  872f8 <be32>
   874c0:	90 06 60 30 	add  %i1, 0x30, %o0
   874c4:	b8 10 00 08 	mov  %o0, %i4
   874c8:	d0 26 20 bc 	st  %o0, [ %i0 + 0xbc ]
   874cc:	7f ff ff 8b 	call  872f8 <be32>
   874d0:	90 06 60 34 	add  %i1, 0x34, %o0
   874d4:	d0 26 20 b8 	st  %o0, [ %i0 + 0xb8 ]
   874d8:	b6 10 00 08 	mov  %o0, %i3
   874dc:	7f ff ff 87 	call  872f8 <be32>
   874e0:	90 06 60 38 	add  %i1, 0x38, %o0
   874e4:	d0 26 20 c0 	st  %o0, [ %i0 + 0xc0 ]
   874e8:	b4 10 00 08 	mov  %o0, %i2
   874ec:	7f ff ff 83 	call  872f8 <be32>
   874f0:	90 06 60 3c 	add  %i1, 0x3c, %o0
   874f4:	d0 26 20 c4 	st  %o0, [ %i0 + 0xc4 ]
   874f8:	ba 10 00 08 	mov  %o0, %i5
   874fc:	7f ff ff 7f 	call  872f8 <be32>
   87500:	90 06 60 44 	add  %i1, 0x44, %o0
   87504:	b2 07 3f ff 	add  %i4, -1, %i1
   87508:	03 00 00 07 	sethi  %hi(0x1c00), %g1
   8750c:	82 10 63 ff 	or  %g1, 0x3ff, %g1	! 1fff <c2_metadata-0x84d95>
   87510:	80 a6 40 01 	cmp  %i1, %g1
   87514:	18 bf ff b9 	bgu  873f8 <header+0x24>
   87518:	d0 26 20 c8 	st  %o0, [ %i0 + 0xc8 ]
   8751c:	80 a6 c0 1c 	cmp  %i3, %i4
   87520:	0a bf ff b6 	bcs  873f8 <header+0x24>
   87524:	03 00 00 14 	sethi  %hi(0x5000), %g1
   87528:	80 a0 40 1b 	cmp  %g1, %i3
   8752c:	0a bf ff b3 	bcs  873f8 <header+0x24>
   87530:	80 a7 00 1a 	cmp  %i4, %i2
   87534:	08 bf ff b1 	bleu  873f8 <header+0x24>
   87538:	b6 17 00 1b 	or  %i4, %i3, %i3
   8753c:	b4 0e a0 03 	and  %i2, 3, %i2
   87540:	b6 0e e0 07 	and  %i3, 7, %i3
   87544:	80 96 c0 1a 	orcc  %i3, %i2, %g0
   87548:	12 bf ff ac 	bne  873f8 <header+0x24>
   8754c:	80 a7 61 00 	cmp  %i5, 0x100
   87550:	18 80 00 03 	bgu  8755c <header+0x188>
   87554:	82 10 20 01 	mov  1, %g1
   87558:	82 10 20 00 	clr  %g1
   8755c:	80 88 60 01 	btst  1, %g1
   87560:	12 bf ff a6 	bne  873f8 <header+0x24>
   87564:	b8 07 20 50 	add  %i4, 0x50, %i4
   87568:	bb 2f 60 03 	sll  %i5, 3, %i5
   8756c:	ba 07 40 1c 	add  %i5, %i4, %i5
   87570:	ba 1f 40 10 	xor  %i5, %l0, %i5
   87574:	80 a0 00 1d 	cmp  %g0, %i5
   87578:	b0 60 3f ff 	subx  %g0, -1, %i0
   8757c:	81 c7 e0 08 	ret 
   87580:	81 e8 00 00 	restore 

00087584 <c2_context>:
   87584:	03 00 5f 76 	sethi  %hi(0x17dd800), %g1
   87588:	9a 10 60 4c 	or  %g1, 0x4c, %o5	! 17dd84c <c2_payload_end+0x1755158>
   8758c:	da 03 40 00 	ld  [ %o5 ], %o5
   87590:	80 a3 60 01 	cmp  %o5, 1
   87594:	12 80 00 31 	bne  87658 <c2_context+0xd4>
   87598:	90 10 20 00 	clr  %o0
   8759c:	9a 10 60 2c 	or  %g1, 0x2c, %o5
   875a0:	da 03 40 00 	ld  [ %o5 ], %o5
   875a4:	80 a3 60 00 	cmp  %o5, 0
   875a8:	02 80 00 2c 	be  87658 <c2_context+0xd4>
   875ac:	1b 00 5f 75 	sethi  %hi(0x17dd400), %o5
   875b0:	9a 13 63 cc 	or  %o5, 0x3cc, %o5	! 17dd7cc <c2_payload_end+0x17550d8>
   875b4:	da 03 40 00 	ld  [ %o5 ], %o5
   875b8:	80 a3 60 00 	cmp  %o5, 0
   875bc:	02 80 00 27 	be  87658 <c2_context+0xd4>
   875c0:	82 10 61 7c 	or  %g1, 0x17c, %g1
   875c4:	c2 00 40 00 	ld  [ %g1 ], %g1
   875c8:	80 a0 60 01 	cmp  %g1, 1
   875cc:	12 80 00 23 	bne  87658 <c2_context+0xd4>
   875d0:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   875d4:	82 10 60 b0 	or  %g1, 0xb0, %g1	! 17ef8b0 <c2_payload_end+0x17671bc>
   875d8:	c2 00 40 00 	ld  [ %g1 ], %g1
   875dc:	80 a0 60 00 	cmp  %g1, 0
   875e0:	12 80 00 1e 	bne  87658 <c2_context+0xd4>
   875e4:	03 00 5f c1 	sethi  %hi(0x17f0400), %g1
   875e8:	9a 10 63 c8 	or  %g1, 0x3c8, %o5	! 17f07c8 <c2_payload_end+0x17680d4>
   875ec:	da 0b 40 00 	ldub  [ %o5 ], %o5
   875f0:	80 a3 60 00 	cmp  %o5, 0
   875f4:	12 80 00 19 	bne  87658 <c2_context+0xd4>
   875f8:	9a 10 63 8b 	or  %g1, 0x38b, %o5
   875fc:	da 0b 40 00 	ldub  [ %o5 ], %o5
   87600:	80 a3 60 00 	cmp  %o5, 0
   87604:	12 80 00 15 	bne  87658 <c2_context+0xd4>
   87608:	82 10 63 8d 	or  %g1, 0x38d, %g1
   8760c:	c2 08 40 00 	ldub  [ %g1 ], %g1
   87610:	80 a0 60 00 	cmp  %g1, 0
   87614:	12 80 00 11 	bne  87658 <c2_context+0xd4>
   87618:	03 00 5f c2 	sethi  %hi(0x17f0800), %g1
   8761c:	82 10 60 21 	or  %g1, 0x21, %g1	! 17f0821 <c2_payload_end+0x176812d>
   87620:	c2 08 40 00 	ldub  [ %g1 ], %g1
   87624:	80 a0 60 00 	cmp  %g1, 0
   87628:	12 80 00 0c 	bne  87658 <c2_context+0xd4>
   8762c:	03 00 5f b8 	sethi  %hi(0x17ee000), %g1
   87630:	82 10 61 80 	or  %g1, 0x180, %g1	! 17ee180 <c2_payload_end+0x1765a8c>
   87634:	c2 00 40 00 	ld  [ %g1 ], %g1
   87638:	80 a0 7f ff 	cmp  %g1, -1
   8763c:	12 80 00 07 	bne  87658 <c2_context+0xd4>
   87640:	03 00 5f 87 	sethi  %hi(0x17e1c00), %g1
   87644:	82 10 60 ec 	or  %g1, 0xec, %g1	! 17e1cec <c2_payload_end+0x17595f8>
   87648:	c2 00 40 00 	ld  [ %g1 ], %g1
   8764c:	82 38 00 01 	xnor  %g0, %g1, %g1
   87650:	80 a0 00 01 	cmp  %g0, %g1
   87654:	90 60 3f ff 	subx  %g0, -1, %o0
   87658:	81 c3 e0 08 	retl 
   8765c:	01 00 00 00 	nop 

00087660 <c2_core>:
   87660:	9d e3 bf a0 	save  %sp, -96, %sp
   87664:	3b 00 5f be 	sethi  %hi(0x17ef800), %i5
   87668:	ba 17 60 d0 	or  %i5, 0xd0, %i5	! 17ef8d0 <c2_payload_end+0x17671dc>
   8766c:	c2 07 40 00 	ld  [ %i5 ], %g1
   87670:	fa 07 40 00 	ld  [ %i5 ], %i5
   87674:	80 8f 60 08 	btst  8, %i5
   87678:	02 80 00 0d 	be  876ac <c2_core+0x4c>
   8767c:	80 a0 60 1f 	cmp  %g1, 0x1f
   87680:	08 80 00 0b 	bleu  876ac <c2_core+0x4c>
   87684:	92 10 00 18 	mov  %i0, %o1
   87688:	82 08 7f e0 	and  %g1, -32, %g1
   8768c:	11 00 02 21 	sethi  %hi(0x88400), %o0
   87690:	fa 00 60 c0 	ld  [ %g1 + 0xc0 ], %i5
   87694:	ba 07 60 50 	add  %i5, 0x50, %i5
   87698:	82 00 63 28 	add  %g1, 0x328, %g1
   8769c:	9f c0 40 1d 	call  %g1 + %i5
   876a0:	90 12 22 90 	or  %o0, 0x290, %o0
   876a4:	81 c7 e0 08 	ret 
   876a8:	91 e8 00 08 	restore  %g0, %o0, %o0
   876ac:	81 c7 e0 08 	ret 
   876b0:	91 e8 20 00 	restore  %g0, 0, %o0

000876b4 <c2_load_tick>:
   876b4:	9d e3 bc 68 	save  %sp, -920, %sp
   876b8:	7f ff ff b3 	call  87584 <c2_context>
   876bc:	01 00 00 00 	nop 
   876c0:	80 a2 20 00 	cmp  %o0, 0
   876c4:	02 80 00 2d 	be  87778 <c2_load_tick+0xc4>
   876c8:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   876cc:	82 10 60 d0 	or  %g1, 0xd0, %g1	! 17ef8d0 <c2_payload_end+0x17671dc>
   876d0:	fa 00 40 00 	ld  [ %g1 ], %i5
   876d4:	80 8f 60 08 	btst  8, %i5
   876d8:	fa 00 40 00 	ld  [ %g1 ], %i5
   876dc:	02 80 00 0c 	be  8770c <c2_load_tick+0x58>
   876e0:	80 8f 60 02 	btst  2, %i5
   876e4:	02 80 00 08 	be  87704 <c2_load_tick+0x50>
   876e8:	b0 10 20 05 	mov  5, %i0
   876ec:	fa 00 40 00 	ld  [ %g1 ], %i5
   876f0:	90 10 20 02 	mov  2, %o0
   876f4:	ba 0f 7f fd 	and  %i5, -3, %i5
   876f8:	fa 20 40 00 	st  %i5, [ %g1 ]
   876fc:	7f ff ff d9 	call  87660 <c2_core>
   87700:	b0 10 20 05 	mov  5, %i0
   87704:	7f ff ff d7 	call  87660 <c2_core>
   87708:	81 e8 00 00 	restore 
   8770c:	02 80 01 21 	be  87b90 <c2_load_tick+0x4dc>
   87710:	01 00 00 00 	nop 
   87714:	f8 00 40 00 	ld  [ %g1 ], %i4
   87718:	b8 8f 20 10 	andcc  %i4, 0x10, %i4
   8771c:	12 80 01 1d 	bne  87b90 <c2_load_tick+0x4dc>
   87720:	01 00 00 00 	nop 
   87724:	fa 00 40 00 	ld  [ %g1 ], %i5
   87728:	80 a7 60 1f 	cmp  %i5, 0x1f
   8772c:	38 80 00 4e 	bgu,a   87864 <c2_load_tick+0x1b0>
   87730:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   87734:	fa 00 40 00 	ld  [ %g1 ], %i5
   87738:	b4 07 bc d8 	add  %fp, -808, %i2
   8773c:	ba 17 60 04 	or  %i5, 4, %i5
   87740:	90 10 00 1a 	mov  %i2, %o0
   87744:	fa 20 40 00 	st  %i5, [ %g1 ]
   87748:	40 00 02 23 	call  87fd4 <c2_locate>
   8774c:	01 00 00 00 	nop 
   87750:	80 a2 20 00 	cmp  %o0, 0
   87754:	02 80 00 07 	be  87770 <c2_load_tick+0xbc>
   87758:	92 07 be 00 	add  %fp, -512, %o1
   8775c:	7f ff ff 1e 	call  873d4 <header>
   87760:	90 10 00 1a 	mov  %i2, %o0
   87764:	80 a2 20 00 	cmp  %o0, 0
   87768:	12 80 00 06 	bne  87780 <c2_load_tick+0xcc>
   8776c:	82 10 00 1a 	mov  %i2, %g1
   87770:	7f ff fe ed 	call  87324 <fail>
   87774:	01 00 00 00 	nop 
   87778:	81 c7 e0 08 	ret 
   8777c:	81 e8 00 00 	restore 
   87780:	ba 07 bd 28 	add  %fp, -728, %i5
   87784:	f6 08 61 28 	ldub  [ %g1 + 0x128 ], %i3
   87788:	f6 28 60 d8 	stb  %i3, [ %g1 + 0xd8 ]
   8778c:	82 00 60 01 	inc  %g1
   87790:	80 a0 40 1d 	cmp  %g1, %i5
   87794:	32 bf ff fd 	bne,a   87788 <c2_load_tick+0xd4>
   87798:	f6 08 61 28 	ldub  [ %g1 + 0x128 ], %i3
   8779c:	c2 07 bd 84 	ld  [ %fp + -636 ], %g1
   877a0:	fa 07 bd 90 	ld  [ %fp + -624 ], %i5
   877a4:	ba 07 60 50 	add  %i5, 0x50, %i5
   877a8:	80 a7 40 01 	cmp  %i5, %g1
   877ac:	2a 80 00 02 	bcs,a   877b4 <c2_load_tick+0x100>
   877b0:	ba 10 00 01 	mov  %g1, %i5
   877b4:	03 00 03 62 	sethi  %hi(0xd8800), %g1
   877b8:	82 10 62 b4 	or  %g1, 0x2b4, %g1	! d8ab4 <c2_payload_end+0x503c0>
   877bc:	9f c0 40 00 	call  %g1
   877c0:	90 07 63 47 	add  %i5, 0x347, %o0
   877c4:	80 a2 20 00 	cmp  %o0, 0
   877c8:	02 bf ff ea 	be  87770 <c2_load_tick+0xbc>
   877cc:	80 8a 20 07 	btst  7, %o0
   877d0:	12 80 00 0d 	bne  87804 <c2_load_tick+0x150>
   877d4:	03 00 5f cd 	sethi  %hi(0x17f3400), %g1
   877d8:	82 10 60 9f 	or  %g1, 0x9f, %g1	! 17f349f <c2_payload_end+0x176adab>
   877dc:	80 a0 40 08 	cmp  %g1, %o0
   877e0:	1a 80 00 09 	bcc  87804 <c2_load_tick+0x150>
   877e4:	82 02 20 1f 	add  %o0, 0x1f, %g1
   877e8:	37 00 5f ea 	sethi  %hi(0x17fa800), %i3
   877ec:	82 08 7f e0 	and  %g1, -32, %g1
   877f0:	b6 16 e1 78 	or  %i3, 0x178, %i3
   877f4:	b6 26 c0 1d 	sub  %i3, %i5, %i3
   877f8:	80 a6 c0 01 	cmp  %i3, %g1
   877fc:	1a 80 00 0a 	bcc  87824 <c2_load_tick+0x170>
   87800:	ba 10 20 00 	clr  %i5
   87804:	3b 00 5f be 	sethi  %hi(0x17ef800), %i5
   87808:	ba 17 60 d0 	or  %i5, 0xd0, %i5	! 17ef8d0 <c2_payload_end+0x17671dc>
   8780c:	c2 07 40 00 	ld  [ %i5 ], %g1
   87810:	82 08 7f ed 	and  %g1, -19, %g1
   87814:	82 10 60 10 	or  %g1, 0x10, %g1
   87818:	c2 27 40 00 	st  %g1, [ %i5 ]
   8781c:	81 c7 e0 08 	ret 
   87820:	81 e8 00 00 	restore 
   87824:	f6 0e 80 1d 	ldub  [ %i2 + %i5 ], %i3
   87828:	f6 28 40 1d 	stb  %i3, [ %g1 + %i5 ]
   8782c:	ba 07 60 01 	inc  %i5
   87830:	80 a7 63 28 	cmp  %i5, 0x328
   87834:	32 bf ff fd 	bne,a   87828 <c2_load_tick+0x174>
   87838:	f6 0e 80 1d 	ldub  [ %i2 + %i5 ], %i3
   8783c:	c0 20 60 b4 	clr  [ %g1 + 0xb4 ]
   87840:	d0 20 60 d0 	st  %o0, [ %g1 + 0xd0 ]
   87844:	c0 20 60 d4 	clr  [ %g1 + 0xd4 ]
   87848:	37 00 5f be 	sethi  %hi(0x17ef800), %i3
   8784c:	b6 16 e0 d0 	or  %i3, 0xd0, %i3	! 17ef8d0 <c2_payload_end+0x17671dc>
   87850:	fa 06 c0 00 	ld  [ %i3 ], %i5
   87854:	ba 0f 60 1f 	and  %i5, 0x1f, %i5
   87858:	82 17 40 01 	or  %i5, %g1, %g1
   8785c:	c2 26 c0 00 	st  %g1, [ %i3 ]
   87860:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   87864:	82 10 60 d0 	or  %g1, 0xd0, %g1	! 17ef8d0 <c2_payload_end+0x17671dc>
   87868:	fa 00 40 00 	ld  [ %g1 ], %i5
   8786c:	ba 0f 7f e0 	and  %i5, -32, %i5
   87870:	f6 07 60 b4 	ld  [ %i5 + 0xb4 ], %i3
   87874:	c2 07 60 b0 	ld  [ %i5 + 0xb0 ], %g1
   87878:	b4 10 00 1d 	mov  %i5, %i2
   8787c:	80 a6 c0 01 	cmp  %i3, %g1
   87880:	1a 80 00 23 	bcc  8790c <c2_load_tick+0x258>
   87884:	94 07 61 28 	add  %i5, 0x128, %o2
   87888:	82 06 e0 0a 	add  %i3, 0xa, %g1
   8788c:	83 28 60 02 	sll  %g1, 2, %g1
   87890:	82 07 40 01 	add  %i5, %g1, %g1
   87894:	f8 07 60 ac 	ld  [ %i5 + 0xac ], %i4
   87898:	d2 00 60 04 	ld  [ %g1 + 4 ], %o1
   8789c:	96 10 20 01 	mov  1, %o3
   878a0:	03 00 00 80 	sethi  %hi(0x20000), %g1
   878a4:	82 10 60 98 	or  %g1, 0x98, %g1	! 20098 <c2_metadata-0x66cfc>
   878a8:	9f c0 40 00 	call  %g1
   878ac:	90 10 20 01 	mov  1, %o0
   878b0:	80 a2 20 01 	cmp  %o0, 1
   878b4:	12 80 00 11 	bne  878f8 <c2_load_tick+0x244>
   878b8:	01 00 00 00 	nop 
   878bc:	b7 2e e0 09 	sll  %i3, 9, %i3
   878c0:	82 27 00 1b 	sub  %i4, %i3, %g1
   878c4:	80 a0 62 00 	cmp  %g1, 0x200
   878c8:	38 80 00 02 	bgu,a   878d0 <c2_load_tick+0x21c>
   878cc:	82 10 22 00 	mov  0x200, %g1
   878d0:	82 00 40 1d 	add  %g1, %i5, %g1
   878d4:	b6 06 e3 28 	add  %i3, 0x328, %i3
   878d8:	80 a0 40 1d 	cmp  %g1, %i5
   878dc:	32 80 00 09 	bne,a   87900 <c2_load_tick+0x24c>
   878e0:	f8 0f 61 28 	ldub  [ %i5 + 0x128 ], %i4
   878e4:	c2 06 a0 b4 	ld  [ %i2 + 0xb4 ], %g1
   878e8:	82 00 60 01 	inc  %g1
   878ec:	c2 26 a0 b4 	st  %g1, [ %i2 + 0xb4 ]
   878f0:	81 c7 e0 08 	ret 
   878f4:	81 e8 00 00 	restore 
   878f8:	7f ff fe 8b 	call  87324 <fail>
   878fc:	81 e8 00 00 	restore 
   87900:	f8 2f 40 1b 	stb  %i4, [ %i5 + %i3 ]
   87904:	10 bf ff f5 	b  878d8 <c2_load_tick+0x224>
   87908:	ba 07 60 01 	inc  %i5
   8790c:	82 07 60 d8 	add  %i5, 0xd8, %g1
   87910:	f4 08 40 00 	ldub  [ %g1 ], %i2
   87914:	f6 08 62 50 	ldub  [ %g1 + 0x250 ], %i3
   87918:	80 a6 80 1b 	cmp  %i2, %i3
   8791c:	12 bf ff f7 	bne  878f8 <c2_load_tick+0x244>
   87920:	01 00 00 00 	nop 
   87924:	82 00 60 01 	inc  %g1
   87928:	80 a0 40 0a 	cmp  %g1, %o2
   8792c:	32 bf ff fa 	bne,a   87914 <c2_load_tick+0x260>
   87930:	f4 08 40 00 	ldub  [ %g1 ], %i2
   87934:	92 07 63 28 	add  %i5, 0x328, %o1
   87938:	7f ff fe a7 	call  873d4 <header>
   8793c:	90 10 00 1d 	mov  %i5, %o0
   87940:	80 a2 20 00 	cmp  %o0, 0
   87944:	02 bf ff ed 	be  878f8 <c2_load_tick+0x244>
   87948:	aa 07 63 78 	add  %i5, 0x378, %l5
   8794c:	d4 07 60 ac 	ld  [ %i5 + 0xac ], %o2
   87950:	92 10 00 15 	mov  %l5, %o1
   87954:	94 02 bf b0 	add  %o2, -80, %o2
   87958:	7f ff fe 8c 	call  87388 <c2_crc>
   8795c:	90 10 3f ff 	mov  -1, %o0
   87960:	c2 07 60 c8 	ld  [ %i5 + 0xc8 ], %g1
   87964:	90 38 00 08 	xnor  %g0, %o0, %o0
   87968:	80 a2 00 01 	cmp  %o0, %g1
   8796c:	12 bf ff e3 	bne  878f8 <c2_load_tick+0x244>
   87970:	ae 10 20 00 	clr  %l7
   87974:	c2 07 60 c4 	ld  [ %i5 + 0xc4 ], %g1
   87978:	f2 07 60 bc 	ld  [ %i5 + 0xbc ], %i1
   8797c:	c2 27 bc d0 	st  %g1, [ %fp + -816 ]
   87980:	37 00 3f ff 	sethi  %hi(0xfffc00), %i3
   87984:	82 06 7f fc 	add  %i1, -4, %g1
   87988:	35 00 0f ff 	sethi  %hi(0x3ffc00), %i2
   8798c:	c2 27 bc d4 	st  %g1, [ %fp + -812 ]
   87990:	98 10 20 00 	clr  %o4
   87994:	b6 16 e3 ff 	or  %i3, 0x3ff, %i3
   87998:	23 00 00 08 	sethi  %hi(0x2000), %l1
   8799c:	25 00 00 07 	sethi  %hi(0x1c00), %l2
   879a0:	27 00 70 00 	sethi  %hi(0x1c00000), %l3
   879a4:	29 00 40 00 	sethi  %hi(0x1000000), %l4
   879a8:	b4 16 a3 ff 	or  %i2, 0x3ff, %i2
   879ac:	c2 07 bc d0 	ld  [ %fp + -816 ], %g1
   879b0:	80 a5 c0 01 	cmp  %l7, %g1
   879b4:	32 80 00 1d 	bne,a   87a28 <c2_load_tick+0x374>
   879b8:	d8 27 bc c8 	st  %o4, [ %fp + -824 ]
   879bc:	33 00 3f ff 	sethi  %hi(0xfffc00), %i1
   879c0:	21 3f f0 00 	sethi  %hi(0xffc00000), %l0
   879c4:	b2 16 63 ff 	or  %i1, 0x3ff, %i1
   879c8:	f6 07 60 c4 	ld  [ %i5 + 0xc4 ], %i3
   879cc:	80 a7 00 1b 	cmp  %i4, %i3
   879d0:	0a 80 00 54 	bcs  87b20 <c2_load_tick+0x46c>
   879d4:	c2 07 60 bc 	ld  [ %i5 + 0xbc ], %g1
   879d8:	f8 07 60 b8 	ld  [ %i5 + 0xb8 ], %i4
   879dc:	80 a0 40 1c 	cmp  %g1, %i4
   879e0:	0a 80 00 69 	bcs  87b84 <c2_load_tick+0x4d0>
   879e4:	b8 07 40 01 	add  %i5, %g1, %i4
   879e8:	3b 00 00 47 	sethi  %hi(0x11c00), %i5
   879ec:	82 17 62 30 	or  %i5, 0x230, %g1	! 11e30 <c2_metadata-0x74f64>
   879f0:	9f c0 40 00 	call  %g1
   879f4:	ba 17 62 08 	or  %i5, 0x208, %i5
   879f8:	9f c7 40 00 	call  %i5
   879fc:	01 00 00 00 	nop 
   87a00:	3b 00 5f be 	sethi  %hi(0x17ef800), %i5
   87a04:	ba 17 60 d0 	or  %i5, 0xd0, %i5	! 17ef8d0 <c2_payload_end+0x17671dc>
   87a08:	c2 07 40 00 	ld  [ %i5 ], %g1
   87a0c:	82 08 7f f5 	and  %g1, -11, %g1
   87a10:	82 10 60 08 	or  %g1, 8, %g1
   87a14:	90 10 20 01 	mov  1, %o0
   87a18:	c2 27 40 00 	st  %g1, [ %i5 ]
   87a1c:	7f ff ff 11 	call  87660 <c2_core>
   87a20:	b0 10 20 02 	mov  2, %i0
   87a24:	30 bf ff 38 	b,a   87704 <c2_load_tick+0x50>
   87a28:	ad 2d e0 03 	sll  %l7, 3, %l6
   87a2c:	ac 05 80 19 	add  %l6, %i1, %l6
   87a30:	ac 05 40 16 	add  %l5, %l6, %l6
   87a34:	7f ff fe 31 	call  872f8 <be32>
   87a38:	90 10 00 16 	mov  %l6, %o0
   87a3c:	d0 27 bc cc 	st  %o0, [ %fp + -820 ]
   87a40:	b0 0a 00 1b 	and  %o0, %i3, %i0
   87a44:	a1 32 20 18 	srl  %o0, 0x18, %l0
   87a48:	7f ff fe 2c 	call  872f8 <be32>
   87a4c:	90 05 a0 04 	add  %l6, 4, %o0
   87a50:	80 a5 e0 00 	cmp  %l7, 0
   87a54:	ac 10 00 08 	mov  %o0, %l6
   87a58:	02 80 00 06 	be  87a70 <c2_load_tick+0x3bc>
   87a5c:	d6 07 bc cc 	ld  [ %fp + -820 ], %o3
   87a60:	d8 07 bc c8 	ld  [ %fp + -824 ], %o4
   87a64:	80 a3 00 18 	cmp  %o4, %i0
   87a68:	1a bf ff a4 	bcc  878f8 <c2_load_tick+0x244>
   87a6c:	01 00 00 00 	nop 
   87a70:	80 8a e0 03 	btst  3, %o3
   87a74:	12 bf ff a1 	bne  878f8 <c2_load_tick+0x244>
   87a78:	01 00 00 00 	nop 
   87a7c:	c2 07 bc d4 	ld  [ %fp + -812 ], %g1
   87a80:	80 a6 00 01 	cmp  %i0, %g1
   87a84:	18 bf ff 9d 	bgu  878f8 <c2_load_tick+0x244>
   87a88:	01 00 00 00 	nop 
   87a8c:	de 07 60 b8 	ld  [ %i5 + 0xb8 ], %o7
   87a90:	80 a5 80 0f 	cmp  %l6, %o7
   87a94:	1a bf ff 99 	bcc  878f8 <c2_load_tick+0x244>
   87a98:	01 00 00 00 	nop 
   87a9c:	7f ff fe 17 	call  872f8 <be32>
   87aa0:	90 05 40 18 	add  %l5, %i0, %o0
   87aa4:	80 a4 20 03 	cmp  %l0, 3
   87aa8:	12 80 00 07 	bne  87ac4 <c2_load_tick+0x410>
   87aac:	80 a4 20 09 	cmp  %l0, 9
   87ab0:	80 a5 80 08 	cmp  %l6, %o0
   87ab4:	12 bf ff 91 	bne  878f8 <c2_load_tick+0x244>
   87ab8:	ae 05 e0 01 	inc  %l7
   87abc:	10 bf ff bc 	b  879ac <c2_load_tick+0x2f8>
   87ac0:	98 10 00 18 	mov  %i0, %o4
   87ac4:	12 80 00 0d 	bne  87af8 <c2_load_tick+0x444>
   87ac8:	80 a4 20 0c 	cmp  %l0, 0xc
   87acc:	83 32 20 1e 	srl  %o0, 0x1e, %g1
   87ad0:	80 a0 60 00 	cmp  %g1, 0
   87ad4:	12 bf ff 89 	bne  878f8 <c2_load_tick+0x244>
   87ad8:	01 00 00 00 	nop 
   87adc:	82 0a 00 13 	and  %o0, %l3, %g1
   87ae0:	80 a0 40 14 	cmp  %g1, %l4
   87ae4:	12 bf ff 85 	bne  878f8 <c2_load_tick+0x244>
   87ae8:	ad 35 a0 0a 	srl  %l6, 0xa, %l6
   87aec:	82 0a 00 1a 	and  %o0, %i2, %g1
   87af0:	10 bf ff f1 	b  87ab4 <c2_load_tick+0x400>
   87af4:	80 a0 40 16 	cmp  %g1, %l6
   87af8:	12 bf ff 80 	bne  878f8 <c2_load_tick+0x244>
   87afc:	80 a2 20 00 	cmp  %o0, 0
   87b00:	16 bf ff 7e 	bge  878f8 <c2_load_tick+0x244>
   87b04:	80 8a 00 11 	btst  %o0, %l1
   87b08:	02 bf ff 7c 	be  878f8 <c2_load_tick+0x244>
   87b0c:	ac 1d 80 08 	xor  %l6, %o0, %l6
   87b10:	90 0a 00 12 	and  %o0, %l2, %o0
   87b14:	ac 0d a3 ff 	and  %l6, 0x3ff, %l6
   87b18:	10 bf ff e7 	b  87ab4 <c2_load_tick+0x400>
   87b1c:	80 95 80 08 	orcc  %l6, %o0, %g0
   87b20:	b5 2f 20 03 	sll  %i4, 3, %i2
   87b24:	b4 06 80 01 	add  %i2, %g1, %i2
   87b28:	b4 05 40 1a 	add  %l5, %i2, %i2
   87b2c:	7f ff fd f3 	call  872f8 <be32>
   87b30:	90 10 00 1a 	mov  %i2, %o0
   87b34:	b6 10 00 08 	mov  %o0, %i3
   87b38:	b1 32 20 18 	srl  %o0, 0x18, %i0
   87b3c:	7f ff fd ef 	call  872f8 <be32>
   87b40:	90 06 a0 04 	add  %i2, 4, %o0
   87b44:	b6 0e c0 19 	and  %i3, %i1, %i3
   87b48:	80 a6 20 03 	cmp  %i0, 3
   87b4c:	02 80 00 08 	be  87b6c <c2_load_tick+0x4b8>
   87b50:	82 05 40 08 	add  %l5, %o0, %g1
   87b54:	80 a6 20 09 	cmp  %i0, 9
   87b58:	12 80 00 08 	bne  87b78 <c2_load_tick+0x4c4>
   87b5c:	f4 05 40 1b 	ld  [ %l5 + %i3 ], %i2
   87b60:	b4 0e 80 10 	and  %i2, %l0, %i2
   87b64:	83 30 60 0a 	srl  %g1, 0xa, %g1
   87b68:	82 16 80 01 	or  %i2, %g1, %g1
   87b6c:	c2 25 40 1b 	st  %g1, [ %l5 + %i3 ]
   87b70:	10 bf ff 96 	b  879c8 <c2_load_tick+0x314>
   87b74:	b8 07 20 01 	inc  %i4
   87b78:	b4 0e bc 00 	and  %i2, -1024, %i2
   87b7c:	10 bf ff fb 	b  87b68 <c2_load_tick+0x4b4>
   87b80:	82 08 63 ff 	and  %g1, 0x3ff, %g1
   87b84:	82 00 60 01 	inc  %g1
   87b88:	10 bf ff 94 	b  879d8 <c2_load_tick+0x324>
   87b8c:	c0 2f 23 78 	clrb  [ %i4 + 0x378 ]
   87b90:	81 c7 e0 08 	ret 
   87b94:	81 e8 00 00 	restore 

00087b98 <le32>:
   87b98:	da 0a 20 02 	ldub  [ %o0 + 2 ], %o5
   87b9c:	c2 0a 20 03 	ldub  [ %o0 + 3 ], %g1
   87ba0:	9b 2b 60 08 	sll  %o5, 8, %o5
   87ba4:	82 10 40 0d 	or  %g1, %o5, %g1
   87ba8:	99 28 60 08 	sll  %g1, 8, %o4
   87bac:	83 30 60 08 	srl  %g1, 8, %g1
   87bb0:	98 13 00 01 	or  %o4, %g1, %o4
   87bb4:	c2 0a 00 00 	ldub  [ %o0 ], %g1
   87bb8:	83 28 60 08 	sll  %g1, 8, %g1
   87bbc:	da 0a 20 01 	ldub  [ %o0 + 1 ], %o5
   87bc0:	99 2b 20 10 	sll  %o4, 0x10, %o4
   87bc4:	9a 13 40 01 	or  %o5, %g1, %o5
   87bc8:	83 2b 60 08 	sll  %o5, 8, %g1
   87bcc:	9b 33 60 08 	srl  %o5, 8, %o5
   87bd0:	82 10 40 0d 	or  %g1, %o5, %g1
   87bd4:	83 28 60 10 	sll  %g1, 0x10, %g1
   87bd8:	83 30 60 10 	srl  %g1, 0x10, %g1
   87bdc:	81 c3 e0 08 	retl 
   87be0:	90 13 00 01 	or  %o4, %g1, %o0

00087be4 <cluster_ok>:
   87be4:	80 a2 60 01 	cmp  %o1, 1
   87be8:	08 80 00 0e 	bleu  87c20 <cluster_ok+0x3c>
   87bec:	9a 10 20 00 	clr  %o5
   87bf0:	c2 02 20 20 	ld  [ %o0 + 0x20 ], %g1
   87bf4:	82 00 60 02 	add  %g1, 2, %g1
   87bf8:	80 a0 40 09 	cmp  %g1, %o1
   87bfc:	08 80 00 09 	bleu  87c20 <cluster_ok+0x3c>
   87c00:	03 00 00 3f 	sethi  %hi(0xfc00), %g1
   87c04:	da 02 20 28 	ld  [ %o0 + 0x28 ], %o5
   87c08:	80 a3 60 0c 	cmp  %o5, 0xc
   87c0c:	12 80 00 03 	bne  87c18 <cluster_ok+0x34>
   87c10:	82 10 63 f0 	or  %g1, 0x3f0, %g1
   87c14:	82 10 2f f0 	mov  0xff0, %g1
   87c18:	80 a2 40 01 	cmp  %o1, %g1
   87c1c:	9a 40 20 00 	addx  %g0, 0, %o5
   87c20:	81 c3 e0 08 	retl 
   87c24:	90 10 00 0d 	mov  %o5, %o0

00087c28 <find>:
   87c28:	9d e3 bf 18 	save  %sp, -232, %sp
   87c2c:	a4 10 20 00 	clr  %l2
   87c30:	fa 27 bf 7c 	st  %i5, [ %fp + -132 ]
   87c34:	80 a6 60 00 	cmp  %i1, 0
   87c38:	12 80 00 34 	bne  87d08 <find+0xe0>
   87c3c:	92 10 00 19 	mov  %i1, %o1
   87c40:	e0 06 20 0c 	ld  [ %i0 + 0xc ], %l0
   87c44:	e2 06 20 1c 	ld  [ %i0 + 0x1c ], %l1
   87c48:	a2 04 00 11 	add  %l0, %l1, %l1
   87c4c:	80 a4 00 11 	cmp  %l0, %l1
   87c50:	32 80 00 4b 	bne,a   87d7c <find+0x154>
   87c54:	c2 06 20 cc 	ld  [ %i0 + 0xcc ], %g1
   87c58:	80 a6 60 00 	cmp  %i1, 0
   87c5c:	22 80 00 33 	be,a   87d28 <find+0x100>
   87c60:	b0 10 20 00 	clr  %i0
   87c64:	c2 06 20 28 	ld  [ %i0 + 0x28 ], %g1
   87c68:	80 a0 60 0c 	cmp  %g1, 0xc
   87c6c:	12 80 00 04 	bne  87c7c <find+0x54>
   87c70:	a8 06 40 19 	add  %i1, %i1, %l4
   87c74:	a9 36 60 01 	srl  %i1, 1, %l4
   87c78:	a8 05 00 19 	add  %l4, %i1, %l4
   87c7c:	92 10 00 19 	mov  %i1, %o1
   87c80:	7f ff ff d9 	call  87be4 <cluster_ok>
   87c84:	90 10 00 18 	mov  %i0, %o0
   87c88:	80 a2 20 00 	cmp  %o0, 0
   87c8c:	02 80 00 26 	be  87d24 <find+0xfc>
   87c90:	bb 35 20 09 	srl  %l4, 9, %i5
   87c94:	c2 06 20 18 	ld  [ %i0 + 0x18 ], %g1
   87c98:	80 a7 40 01 	cmp  %i5, %g1
   87c9c:	1a 80 00 22 	bcc  87d24 <find+0xfc>
   87ca0:	2b 00 00 ff 	sethi  %hi(0x3fc00), %l5
   87ca4:	ac 10 20 00 	clr  %l6
   87ca8:	a6 10 20 00 	clr  %l3
   87cac:	aa 15 63 ff 	or  %l5, 0x3ff, %l5
   87cb0:	c2 06 20 24 	ld  [ %i0 + 0x24 ], %g1
   87cb4:	80 a5 80 01 	cmp  %l6, %g1
   87cb8:	2a 80 00 7c 	bcs,a   87ea8 <find+0x280>
   87cbc:	c2 06 20 18 	ld  [ %i0 + 0x18 ], %g1
   87cc0:	92 10 00 13 	mov  %l3, %o1
   87cc4:	7f ff ff c8 	call  87be4 <cluster_ok>
   87cc8:	90 10 00 18 	mov  %i0, %o0
   87ccc:	80 a2 20 00 	cmp  %o0, 0
   87cd0:	12 80 00 b7 	bne  87fac <find+0x384>
   87cd4:	f2 06 20 28 	ld  [ %i0 + 0x28 ], %i1
   87cd8:	03 00 00 3f 	sethi  %hi(0xfc00), %g1
   87cdc:	80 a6 60 0c 	cmp  %i1, 0xc
   87ce0:	12 80 00 03 	bne  87cec <find+0xc4>
   87ce4:	82 10 63 f8 	or  %g1, 0x3f8, %g1
   87ce8:	82 10 2f f8 	mov  0xff8, %g1
   87cec:	80 a4 c0 01 	cmp  %l3, %g1
   87cf0:	0a 80 00 0d 	bcs  87d24 <find+0xfc>
   87cf4:	80 a6 60 0c 	cmp  %i1, 0xc
   87cf8:	12 80 00 b1 	bne  87fbc <find+0x394>
   87cfc:	03 00 00 3f 	sethi  %hi(0xfc00), %g1
   87d00:	81 c7 e0 08 	ret 
   87d04:	91 e8 20 00 	restore  %g0, 0, %o0
   87d08:	7f ff ff b7 	call  87be4 <cluster_ok>
   87d0c:	90 10 00 18 	mov  %i0, %o0
   87d10:	80 a2 20 00 	cmp  %o0, 0
   87d14:	02 80 00 04 	be  87d24 <find+0xfc>
   87d18:	80 a4 a0 20 	cmp  %l2, 0x20
   87d1c:	12 80 00 16 	bne  87d74 <find+0x14c>
   87d20:	82 10 20 00 	clr  %g1
   87d24:	b0 10 20 00 	clr  %i0
   87d28:	81 c7 e0 08 	ret 
   87d2c:	81 e8 00 00 	restore 
   87d30:	da 03 40 0f 	ld  [ %o5 + %o7 ], %o5
   87d34:	80 a3 40 19 	cmp  %o5, %i1
   87d38:	02 bf ff fb 	be  87d24 <find+0xfc>
   87d3c:	82 00 60 01 	inc  %g1
   87d40:	80 a4 80 01 	cmp  %l2, %g1
   87d44:	12 bf ff fb 	bne  87d30 <find+0x108>
   87d48:	9b 28 60 02 	sll  %g1, 2, %o5
   87d4c:	83 2c a0 02 	sll  %l2, 2, %g1
   87d50:	82 07 80 01 	add  %fp, %g1, %g1
   87d54:	e2 06 20 14 	ld  [ %i0 + 0x14 ], %l1
   87d58:	f2 20 7f 80 	st  %i1, [ %g1 + -128 ]
   87d5c:	a0 06 7f fe 	add  %i1, -2, %l0
   87d60:	c2 06 20 10 	ld  [ %i0 + 0x10 ], %g1
   87d64:	a0 5c 00 11 	smul  %l0, %l1, %l0
   87d68:	a4 04 a0 01 	inc  %l2
   87d6c:	10 bf ff b7 	b  87c48 <find+0x20>
   87d70:	a0 04 00 01 	add  %l0, %g1, %l0
   87d74:	10 bf ff f3 	b  87d40 <find+0x118>
   87d78:	9e 07 bf 80 	add  %fp, -128, %o7
   87d7c:	80 a0 60 00 	cmp  %g1, 0
   87d80:	02 bf ff e9 	be  87d24 <find+0xfc>
   87d84:	1f 00 00 ff 	sethi  %hi(0x3fc00), %o7
   87d88:	9e 13 e3 ff 	or  %o7, 0x3ff, %o7	! 3ffff <c2_metadata-0x46d95>
   87d8c:	80 a3 c0 10 	cmp  %o7, %l0
   87d90:	0a bf ff e5 	bcs  87d24 <find+0xfc>
   87d94:	82 00 7f ff 	add  %g1, -1, %g1
   87d98:	a6 06 21 28 	add  %i0, 0x128, %l3
   87d9c:	c2 26 20 cc 	st  %g1, [ %i0 + 0xcc ]
   87da0:	96 10 20 01 	mov  1, %o3
   87da4:	94 10 00 13 	mov  %l3, %o2
   87da8:	92 10 00 10 	mov  %l0, %o1
   87dac:	03 00 00 80 	sethi  %hi(0x20000), %g1
   87db0:	82 10 60 98 	or  %g1, 0x98, %g1	! 20098 <c2_metadata-0x66cfc>
   87db4:	9f c0 40 00 	call  %g1
   87db8:	90 10 20 01 	mov  1, %o0
   87dbc:	80 a2 20 01 	cmp  %o0, 1
   87dc0:	12 bf ff d9 	bne  87d24 <find+0xfc>
   87dc4:	9a 06 23 28 	add  %i0, 0x328, %o5
   87dc8:	98 0e e0 01 	and  %i3, 1, %o4
   87dcc:	c2 0c c0 00 	ldub  [ %l3 ], %g1
   87dd0:	80 a0 60 00 	cmp  %g1, 0
   87dd4:	02 bf ff d4 	be  87d24 <find+0xfc>
   87dd8:	80 a0 60 e5 	cmp  %g1, 0xe5
   87ddc:	22 80 00 15 	be,a   87e30 <find+0x208>
   87de0:	a6 04 e0 20 	add  %l3, 0x20, %l3
   87de4:	de 0c e0 0b 	ldub  [ %l3 + 0xb ], %o7
   87de8:	82 0b e0 ff 	and  %o7, 0xff, %g1
   87dec:	80 a0 60 0f 	cmp  %g1, 0xf
   87df0:	02 80 00 0f 	be  87e2c <find+0x204>
   87df4:	80 8b e0 c8 	btst  0xc8, %o7
   87df8:	32 80 00 0e 	bne,a   87e30 <find+0x208>
   87dfc:	a6 04 e0 20 	add  %l3, 0x20, %l3
   87e00:	83 30 60 04 	srl  %g1, 4, %g1
   87e04:	82 08 60 01 	and  %g1, 1, %g1
   87e08:	80 a0 40 0c 	cmp  %g1, %o4
   87e0c:	32 80 00 09 	bne,a   87e30 <find+0x208>
   87e10:	a6 04 e0 20 	add  %l3, 0x20, %l3
   87e14:	82 10 20 00 	clr  %g1
   87e18:	d6 0c c0 01 	ldub  [ %l3 + %g1 ], %o3
   87e1c:	de 0e 80 01 	ldub  [ %i2 + %g1 ], %o7
   87e20:	80 a2 c0 0f 	cmp  %o3, %o7
   87e24:	22 80 00 08 	be,a   87e44 <find+0x21c>
   87e28:	82 00 60 01 	inc  %g1
   87e2c:	a6 04 e0 20 	add  %l3, 0x20, %l3
   87e30:	80 a4 c0 0d 	cmp  %l3, %o5
   87e34:	32 bf ff e7 	bne,a   87dd0 <find+0x1a8>
   87e38:	c2 0c c0 00 	ldub  [ %l3 ], %g1
   87e3c:	10 bf ff 84 	b  87c4c <find+0x24>
   87e40:	a0 04 20 01 	inc  %l0
   87e44:	80 a0 60 0b 	cmp  %g1, 0xb
   87e48:	32 bf ff f5 	bne,a   87e1c <find+0x1f4>
   87e4c:	d6 0c c0 01 	ldub  [ %l3 + %g1 ], %o3
   87e50:	c2 0c e0 14 	ldub  [ %l3 + 0x14 ], %g1
   87e54:	f6 0c e0 15 	ldub  [ %l3 + 0x15 ], %i3
   87e58:	83 28 60 08 	sll  %g1, 8, %g1
   87e5c:	80 96 c0 01 	orcc  %i3, %g1, %g0
   87e60:	12 bf ff b1 	bne  87d24 <find+0xfc>
   87e64:	90 04 e0 1c 	add  %l3, 0x1c, %o0
   87e68:	c2 0c e0 1a 	ldub  [ %l3 + 0x1a ], %g1
   87e6c:	83 28 60 08 	sll  %g1, 8, %g1
   87e70:	f6 0c e0 1b 	ldub  [ %l3 + 0x1b ], %i3
   87e74:	b6 16 c0 01 	or  %i3, %g1, %i3
   87e78:	83 2e e0 08 	sll  %i3, 8, %g1
   87e7c:	b7 36 e0 08 	srl  %i3, 8, %i3
   87e80:	82 10 40 1b 	or  %g1, %i3, %g1
   87e84:	83 28 60 10 	sll  %g1, 0x10, %g1
   87e88:	83 30 60 10 	srl  %g1, 0x10, %g1
   87e8c:	7f ff ff 43 	call  87b98 <le32>
   87e90:	c2 27 00 00 	st  %g1, [ %i4 ]
   87e94:	c2 07 bf 7c 	ld  [ %fp + -132 ], %g1
   87e98:	d0 20 40 00 	st  %o0, [ %g1 ]
   87e9c:	f2 07 00 00 	ld  [ %i4 ], %i1
   87ea0:	7f ff ff 51 	call  87be4 <cluster_ok>
   87ea4:	81 e8 00 00 	restore 
   87ea8:	82 5d 80 01 	smul  %l6, %g1, %g1
   87eac:	e2 06 20 08 	ld  [ %i0 + 8 ], %l1
   87eb0:	a2 07 40 11 	add  %i5, %l1, %l1
   87eb4:	a2 04 40 01 	add  %l1, %g1, %l1
   87eb8:	80 a5 40 11 	cmp  %l5, %l1
   87ebc:	0a bf ff 9a 	bcs  87d24 <find+0xfc>
   87ec0:	c2 06 20 cc 	ld  [ %i0 + 0xcc ], %g1
   87ec4:	80 a0 60 00 	cmp  %g1, 0
   87ec8:	02 bf ff 97 	be  87d24 <find+0xfc>
   87ecc:	82 00 7f ff 	add  %g1, -1, %g1
   87ed0:	94 06 21 28 	add  %i0, 0x128, %o2
   87ed4:	c2 26 20 cc 	st  %g1, [ %i0 + 0xcc ]
   87ed8:	2f 00 00 80 	sethi  %hi(0x20000), %l7
   87edc:	96 10 20 01 	mov  1, %o3
   87ee0:	ae 15 e0 98 	or  %l7, 0x98, %l7
   87ee4:	d4 27 bf 78 	st  %o2, [ %fp + -136 ]
   87ee8:	92 10 00 11 	mov  %l1, %o1
   87eec:	9f c5 c0 00 	call  %l7
   87ef0:	90 10 20 01 	mov  1, %o0
   87ef4:	80 a2 20 01 	cmp  %o0, 1
   87ef8:	12 bf ff 8b 	bne  87d24 <find+0xfc>
   87efc:	9e 0d 21 ff 	and  %l4, 0x1ff, %o7
   87f00:	d4 07 bf 78 	ld  [ %fp + -136 ], %o2
   87f04:	82 06 00 0f 	add  %i0, %o7, %g1
   87f08:	80 a3 e1 ff 	cmp  %o7, 0x1ff
   87f0c:	12 80 00 26 	bne  87fa4 <find+0x37c>
   87f10:	e0 08 61 28 	ldub  [ %g1 + 0x128 ], %l0
   87f14:	82 07 60 01 	add  %i5, 1, %g1
   87f18:	de 06 20 18 	ld  [ %i0 + 0x18 ], %o7
   87f1c:	80 a0 40 0f 	cmp  %g1, %o7
   87f20:	1a bf ff 81 	bcc  87d24 <find+0xfc>
   87f24:	92 04 60 01 	add  %l1, 1, %o1
   87f28:	1f 00 01 00 	sethi  %hi(0x40000), %o7
   87f2c:	80 a2 40 0f 	cmp  %o1, %o7
   87f30:	02 bf ff 7d 	be  87d24 <find+0xfc>
   87f34:	c2 06 20 cc 	ld  [ %i0 + 0xcc ], %g1
   87f38:	80 a0 60 00 	cmp  %g1, 0
   87f3c:	02 bf ff 7a 	be  87d24 <find+0xfc>
   87f40:	82 00 7f ff 	add  %g1, -1, %g1
   87f44:	96 10 20 01 	mov  1, %o3
   87f48:	9f c5 c0 00 	call  %l7
   87f4c:	c2 26 20 cc 	st  %g1, [ %i0 + 0xcc ]
   87f50:	80 a2 20 01 	cmp  %o0, 1
   87f54:	32 bf ff 75 	bne,a   87d28 <find+0x100>
   87f58:	b0 10 20 00 	clr  %i0
   87f5c:	c2 0e 21 28 	ldub  [ %i0 + 0x128 ], %g1
   87f60:	83 28 60 08 	sll  %g1, 8, %g1
   87f64:	de 06 20 28 	ld  [ %i0 + 0x28 ], %o7
   87f68:	80 a3 e0 0c 	cmp  %o7, 0xc
   87f6c:	12 80 00 06 	bne  87f84 <find+0x35c>
   87f70:	82 10 40 10 	or  %g1, %l0, %g1
   87f74:	80 8e 60 01 	btst  1, %i1
   87f78:	22 80 00 03 	be,a   87f84 <find+0x35c>
   87f7c:	82 08 6f ff 	and  %g1, 0xfff, %g1
   87f80:	83 30 60 04 	srl  %g1, 4, %g1
   87f84:	80 a5 a0 00 	cmp  %l6, 0
   87f88:	02 80 00 04 	be  87f98 <find+0x370>
   87f8c:	80 a4 c0 01 	cmp  %l3, %g1
   87f90:	32 bf ff 66 	bne,a   87d28 <find+0x100>
   87f94:	b0 10 20 00 	clr  %i0
   87f98:	ac 05 a0 01 	inc  %l6
   87f9c:	10 bf ff 45 	b  87cb0 <find+0x88>
   87fa0:	a6 10 00 01 	mov  %g1, %l3
   87fa4:	10 bf ff ef 	b  87f60 <find+0x338>
   87fa8:	c2 08 61 29 	ldub  [ %g1 + 0x129 ], %g1
   87fac:	80 a6 60 0c 	cmp  %i1, 0xc
   87fb0:	02 80 00 04 	be  87fc0 <find+0x398>
   87fb4:	82 10 2f f8 	mov  0xff8, %g1
   87fb8:	03 00 00 3f 	sethi  %hi(0xfc00), %g1
   87fbc:	82 10 63 f8 	or  %g1, 0x3f8, %g1	! fff8 <c2_metadata-0x76d9c>
   87fc0:	80 a4 c0 01 	cmp  %l3, %g1
   87fc4:	3a bf ff 59 	bcc,a   87d28 <find+0x100>
   87fc8:	b0 10 20 00 	clr  %i0
   87fcc:	10 bf ff 1a 	b  87c34 <find+0xc>
   87fd0:	b2 10 00 13 	mov  %l3, %i1

00087fd4 <c2_locate>:
   87fd4:	9d e3 bf 18 	save  %sp, -232, %sp
   87fd8:	82 10 20 ff 	mov  0xff, %g1
   87fdc:	c0 26 00 00 	clr  [ %i0 ]
   87fe0:	c2 26 20 cc 	st  %g1, [ %i0 + 0xcc ]
   87fe4:	b8 06 21 28 	add  %i0, 0x128, %i4
   87fe8:	37 00 00 80 	sethi  %hi(0x20000), %i3
   87fec:	96 10 20 01 	mov  1, %o3
   87ff0:	b6 16 e0 98 	or  %i3, 0x98, %i3
   87ff4:	94 10 00 1c 	mov  %i4, %o2
   87ff8:	92 10 20 00 	clr  %o1
   87ffc:	9f c6 c0 00 	call  %i3
   88000:	90 10 20 01 	mov  1, %o0
   88004:	80 a2 20 01 	cmp  %o0, 1
   88008:	12 80 01 9b 	bne  88674 <c2_locate+0x6a0>
   8800c:	01 00 00 00 	nop 
   88010:	c2 0e 23 26 	ldub  [ %i0 + 0x326 ], %g1
   88014:	83 28 60 08 	sll  %g1, 8, %g1
   88018:	fa 0e 23 27 	ldub  [ %i0 + 0x327 ], %i5
   8801c:	ba 17 40 01 	or  %i5, %g1, %i5
   88020:	03 00 00 15 	sethi  %hi(0x5400), %g1
   88024:	82 10 61 aa 	or  %g1, 0x1aa, %g1	! 55aa <c2_metadata-0x817ea>
   88028:	80 a7 40 01 	cmp  %i5, %g1
   8802c:	12 80 01 92 	bne  88674 <c2_locate+0x6a0>
   88030:	01 00 00 00 	nop 
   88034:	fa 0e 21 33 	ldub  [ %i0 + 0x133 ], %i5
   88038:	c2 0e 21 34 	ldub  [ %i0 + 0x134 ], %g1
   8803c:	bb 2f 60 08 	sll  %i5, 8, %i5
   88040:	82 10 40 1d 	or  %g1, %i5, %g1
   88044:	80 a0 60 02 	cmp  %g1, 2
   88048:	02 80 00 3b 	be  88134 <c2_locate+0x160>
   8804c:	a0 10 20 00 	clr  %l0
   88050:	fa 0e 22 ea 	ldub  [ %i0 + 0x2ea ], %i5
   88054:	80 a7 60 0e 	cmp  %i5, 0xe
   88058:	18 80 01 87 	bgu  88674 <c2_locate+0x6a0>
   8805c:	03 3f ff ef 	sethi  %hi(0xffffbc00), %g1
   88060:	82 10 63 ad 	or  %g1, 0x3ad, %g1	! ffffbfad <c2_payload_end+0xfff738b9>
   88064:	83 38 40 1d 	sra  %g1, %i5, %g1
   88068:	80 88 60 01 	btst  1, %g1
   8806c:	12 80 01 82 	bne  88674 <c2_locate+0x6a0>
   88070:	01 00 00 00 	nop 
   88074:	7f ff fe c9 	call  87b98 <le32>
   88078:	90 06 22 ee 	add  %i0, 0x2ee, %o0
   8807c:	ba 10 00 08 	mov  %o0, %i5
   88080:	d0 26 00 00 	st  %o0, [ %i0 ]
   88084:	7f ff fe c5 	call  87b98 <le32>
   88088:	90 06 22 f2 	add  %i0, 0x2f2, %o0
   8808c:	b4 07 7f ff 	add  %i5, -1, %i2
   88090:	03 00 00 ff 	sethi  %hi(0x3fc00), %g1
   88094:	82 10 63 fe 	or  %g1, 0x3fe, %g1	! 3fffe <c2_metadata-0x46d96>
   88098:	80 a0 40 1a 	cmp  %g1, %i2
   8809c:	0a 80 01 76 	bcs  88674 <c2_locate+0x6a0>
   880a0:	a0 10 00 08 	mov  %o0, %l0
   880a4:	80 a2 20 00 	cmp  %o0, 0
   880a8:	02 80 01 73 	be  88674 <c2_locate+0x6a0>
   880ac:	03 00 01 00 	sethi  %hi(0x40000), %g1
   880b0:	82 20 40 1d 	sub  %g1, %i5, %g1
   880b4:	80 a2 00 01 	cmp  %o0, %g1
   880b8:	18 80 01 6f 	bgu  88674 <c2_locate+0x6a0>
   880bc:	01 00 00 00 	nop 
   880c0:	c2 06 20 cc 	ld  [ %i0 + 0xcc ], %g1
   880c4:	80 a0 60 00 	cmp  %g1, 0
   880c8:	02 80 01 6b 	be  88674 <c2_locate+0x6a0>
   880cc:	82 00 7f ff 	add  %g1, -1, %g1
   880d0:	96 10 20 01 	mov  1, %o3
   880d4:	c2 26 20 cc 	st  %g1, [ %i0 + 0xcc ]
   880d8:	94 10 00 1c 	mov  %i4, %o2
   880dc:	92 10 00 1d 	mov  %i5, %o1
   880e0:	9f c6 c0 00 	call  %i3
   880e4:	90 10 20 01 	mov  1, %o0
   880e8:	80 a2 20 01 	cmp  %o0, 1
   880ec:	12 80 01 62 	bne  88674 <c2_locate+0x6a0>
   880f0:	01 00 00 00 	nop 
   880f4:	c2 0e 23 26 	ldub  [ %i0 + 0x326 ], %g1
   880f8:	83 28 60 08 	sll  %g1, 8, %g1
   880fc:	fa 0e 23 27 	ldub  [ %i0 + 0x327 ], %i5
   88100:	ba 17 40 01 	or  %i5, %g1, %i5
   88104:	03 00 00 15 	sethi  %hi(0x5400), %g1
   88108:	82 10 61 aa 	or  %g1, 0x1aa, %g1	! 55aa <c2_metadata-0x817ea>
   8810c:	80 a7 40 01 	cmp  %i5, %g1
   88110:	12 80 01 59 	bne  88674 <c2_locate+0x6a0>
   88114:	01 00 00 00 	nop 
   88118:	fa 0e 21 33 	ldub  [ %i0 + 0x133 ], %i5
   8811c:	c2 0e 21 34 	ldub  [ %i0 + 0x134 ], %g1
   88120:	bb 2f 60 08 	sll  %i5, 8, %i5
   88124:	82 10 40 1d 	or  %g1, %i5, %g1
   88128:	80 a0 60 02 	cmp  %g1, 2
   8812c:	12 80 01 52 	bne  88674 <c2_locate+0x6a0>
   88130:	01 00 00 00 	nop 
   88134:	c2 0e 21 36 	ldub  [ %i0 + 0x136 ], %g1
   88138:	83 28 60 08 	sll  %g1, 8, %g1
   8813c:	e4 0e 21 37 	ldub  [ %i0 + 0x137 ], %l2
   88140:	a4 14 80 01 	or  %l2, %g1, %l2
   88144:	c2 0e 21 39 	ldub  [ %i0 + 0x139 ], %g1
   88148:	83 28 60 08 	sll  %g1, 8, %g1
   8814c:	e2 0e 21 3a 	ldub  [ %i0 + 0x13a ], %l1
   88150:	fa 0e 21 3e 	ldub  [ %i0 + 0x13e ], %i5
   88154:	a2 14 40 01 	or  %l1, %g1, %l1
   88158:	bb 2f 60 08 	sll  %i5, 8, %i5
   8815c:	c2 0e 21 3f 	ldub  [ %i0 + 0x13f ], %g1
   88160:	82 10 40 1d 	or  %g1, %i5, %g1
   88164:	b7 28 60 08 	sll  %g1, 8, %i3
   88168:	83 30 60 08 	srl  %g1, 8, %g1
   8816c:	b6 16 c0 01 	or  %i3, %g1, %i3
   88170:	c2 0e 21 3b 	ldub  [ %i0 + 0x13b ], %g1
   88174:	83 28 60 08 	sll  %g1, 8, %g1
   88178:	f2 0e 21 35 	ldub  [ %i0 + 0x135 ], %i1
   8817c:	f4 0e 21 38 	ldub  [ %i0 + 0x138 ], %i2
   88180:	b7 2e e0 10 	sll  %i3, 0x10, %i3
   88184:	fa 0e 21 3c 	ldub  [ %i0 + 0x13c ], %i5
   88188:	b7 36 e0 10 	srl  %i3, 0x10, %i3
   8818c:	ba 17 40 01 	or  %i5, %g1, %i5
   88190:	f2 26 20 14 	st  %i1, [ %i0 + 0x14 ]
   88194:	83 2f 60 08 	sll  %i5, 8, %g1
   88198:	f4 26 20 24 	st  %i2, [ %i0 + 0x24 ]
   8819c:	bb 37 60 08 	srl  %i5, 8, %i5
   881a0:	f6 26 20 18 	st  %i3, [ %i0 + 0x18 ]
   881a4:	82 10 40 1d 	or  %g1, %i5, %g1
   881a8:	83 28 60 10 	sll  %g1, 0x10, %g1
   881ac:	83 30 60 10 	srl  %g1, 0x10, %g1
   881b0:	80 a0 60 00 	cmp  %g1, 0
   881b4:	12 80 00 05 	bne  881c8 <c2_locate+0x1f4>
   881b8:	c2 26 20 04 	st  %g1, [ %i0 + 4 ]
   881bc:	7f ff fe 77 	call  87b98 <le32>
   881c0:	90 06 21 48 	add  %i0, 0x148, %o0
   881c4:	d0 26 20 04 	st  %o0, [ %i0 + 4 ]
   881c8:	82 06 7f ff 	add  %i1, -1, %g1
   881cc:	80 a0 60 7f 	cmp  %g1, 0x7f
   881d0:	18 80 01 29 	bgu  88674 <c2_locate+0x6a0>
   881d4:	9f 2c a0 08 	sll  %l2, 8, %o7
   881d8:	80 8e 40 01 	btst  %i1, %g1
   881dc:	a5 34 a0 08 	srl  %l2, 8, %l2
   881e0:	9e 13 c0 12 	or  %o7, %l2, %o7
   881e4:	9f 2b e0 10 	sll  %o7, 0x10, %o7
   881e8:	12 80 01 23 	bne  88674 <c2_locate+0x6a0>
   881ec:	9f 33 e0 10 	srl  %o7, 0x10, %o7
   881f0:	80 a3 e0 00 	cmp  %o7, 0
   881f4:	02 80 01 20 	be  88674 <c2_locate+0x6a0>
   881f8:	82 06 bf ff 	add  %i2, -1, %g1
   881fc:	80 a0 60 01 	cmp  %g1, 1
   88200:	18 80 00 03 	bgu  8820c <c2_locate+0x238>
   88204:	ba 10 20 01 	mov  1, %i5
   88208:	ba 10 20 00 	clr  %i5
   8820c:	80 8f 60 01 	btst  1, %i5
   88210:	12 80 01 19 	bne  88674 <c2_locate+0x6a0>
   88214:	80 a6 e0 00 	cmp  %i3, 0
   88218:	02 80 01 17 	be  88674 <c2_locate+0x6a0>
   8821c:	bb 2c 60 08 	sll  %l1, 8, %i5
   88220:	a3 34 60 08 	srl  %l1, 8, %l1
   88224:	ba 17 40 11 	or  %i5, %l1, %i5
   88228:	bb 2f 60 10 	sll  %i5, 0x10, %i5
   8822c:	bb 37 60 10 	srl  %i5, 0x10, %i5
   88230:	82 07 7f ff 	add  %i5, -1, %g1
   88234:	80 a0 6f ff 	cmp  %g1, 0xfff
   88238:	18 80 01 0f 	bgu  88674 <c2_locate+0x6a0>
   8823c:	19 00 01 00 	sethi  %hi(0x40000), %o4
   88240:	c2 06 20 04 	ld  [ %i0 + 4 ], %g1
   88244:	da 06 00 00 	ld  [ %i0 ], %o5
   88248:	98 23 00 0d 	sub  %o4, %o5, %o4
   8824c:	80 a0 40 0c 	cmp  %g1, %o4
   88250:	18 80 01 09 	bgu  88674 <c2_locate+0x6a0>
   88254:	80 a4 00 01 	cmp  %l0, %g1
   88258:	1a 80 00 04 	bcc  88268 <c2_locate+0x294>
   8825c:	80 a4 20 00 	cmp  %l0, 0
   88260:	12 80 01 05 	bne  88674 <c2_locate+0x6a0>
   88264:	01 00 00 00 	nop 
   88268:	9e 03 c0 0d 	add  %o7, %o5, %o7
   8826c:	ba 07 60 0f 	add  %i5, 0xf, %i5
   88270:	b4 5e 80 1b 	smul  %i2, %i3, %i2
   88274:	bb 37 60 04 	srl  %i5, 4, %i5
   88278:	b4 06 80 0f 	add  %i2, %o7, %i2
   8827c:	fa 26 20 1c 	st  %i5, [ %i0 + 0x1c ]
   88280:	de 26 20 08 	st  %o7, [ %i0 + 8 ]
   88284:	ba 07 40 1a 	add  %i5, %i2, %i5
   88288:	f4 26 20 0c 	st  %i2, [ %i0 + 0xc ]
   8828c:	82 00 40 0d 	add  %g1, %o5, %g1
   88290:	80 a7 40 01 	cmp  %i5, %g1
   88294:	1a 80 00 f8 	bcc  88674 <c2_locate+0x6a0>
   88298:	fa 26 20 10 	st  %i5, [ %i0 + 0x10 ]
   8829c:	82 20 40 1d 	sub  %g1, %i5, %g1
   882a0:	80 a6 60 01 	cmp  %i1, 1
   882a4:	32 80 00 64 	bne,a   88434 <c2_locate+0x460>
   882a8:	83 30 60 01 	srl  %g1, 1, %g1
   882ac:	b4 00 7f ff 	add  %g1, -1, %i2
   882b0:	3b 00 00 3f 	sethi  %hi(0xfc00), %i5
   882b4:	ba 17 63 f3 	or  %i5, 0x3f3, %i5	! fff3 <c2_metadata-0x76da1>
   882b8:	80 a6 80 1d 	cmp  %i2, %i5
   882bc:	18 80 00 ee 	bgu  88674 <c2_locate+0x6a0>
   882c0:	c2 26 20 20 	st  %g1, [ %i0 + 0x20 ]
   882c4:	80 a0 6f f4 	cmp  %g1, 0xff4
   882c8:	18 80 00 03 	bgu  882d4 <c2_locate+0x300>
   882cc:	ba 10 20 10 	mov  0x10, %i5
   882d0:	ba 10 20 0c 	mov  0xc, %i5
   882d4:	fa 26 20 28 	st  %i5, [ %i0 + 0x28 ]
   882d8:	82 00 60 02 	add  %g1, 2, %g1
   882dc:	80 a7 60 0c 	cmp  %i5, 0xc
   882e0:	12 80 00 03 	bne  882ec <c2_locate+0x318>
   882e4:	b4 10 20 04 	mov  4, %i2
   882e8:	b4 10 20 03 	mov  3, %i2
   882ec:	82 58 40 1a 	smul  %g1, %i2, %g1
   882f0:	b7 2e e0 09 	sll  %i3, 9, %i3
   882f4:	82 00 60 01 	inc  %g1
   882f8:	83 30 60 01 	srl  %g1, 1, %g1
   882fc:	80 a0 40 1b 	cmp  %g1, %i3
   88300:	18 80 00 dd 	bgu  88674 <c2_locate+0x6a0>
   88304:	9a 07 bf 7c 	add  %fp, -132, %o5
   88308:	98 07 bf 78 	add  %fp, -136, %o4
   8830c:	96 10 20 01 	mov  1, %o3
   88310:	15 00 02 21 	sethi  %hi(0x88400), %o2
   88314:	92 10 20 00 	clr  %o1
   88318:	94 12 a2 c8 	or  %o2, 0x2c8, %o2
   8831c:	7f ff fe 43 	call  87c28 <find>
   88320:	90 10 00 18 	mov  %i0, %o0
   88324:	80 a2 20 00 	cmp  %o0, 0
   88328:	02 80 00 d3 	be  88674 <c2_locate+0x6a0>
   8832c:	9a 07 bf 7c 	add  %fp, -132, %o5
   88330:	98 07 bf 78 	add  %fp, -136, %o4
   88334:	96 10 20 01 	mov  1, %o3
   88338:	15 00 02 21 	sethi  %hi(0x88400), %o2
   8833c:	d2 07 bf 78 	ld  [ %fp + -136 ], %o1
   88340:	94 12 a2 d8 	or  %o2, 0x2d8, %o2
   88344:	7f ff fe 39 	call  87c28 <find>
   88348:	90 10 00 18 	mov  %i0, %o0
   8834c:	80 a2 20 00 	cmp  %o0, 0
   88350:	02 80 00 c9 	be  88674 <c2_locate+0x6a0>
   88354:	9a 07 bf 7c 	add  %fp, -132, %o5
   88358:	98 07 bf 78 	add  %fp, -136, %o4
   8835c:	96 10 20 00 	clr  %o3
   88360:	15 00 02 21 	sethi  %hi(0x88400), %o2
   88364:	d2 07 bf 78 	ld  [ %fp + -136 ], %o1
   88368:	94 12 a2 e8 	or  %o2, 0x2e8, %o2
   8836c:	7f ff fe 2f 	call  87c28 <find>
   88370:	90 10 00 18 	mov  %i0, %o0
   88374:	80 a2 20 00 	cmp  %o0, 0
   88378:	02 80 00 bf 	be  88674 <c2_locate+0x6a0>
   8837c:	c2 07 bf 7c 	ld  [ %fp + -132 ], %g1
   88380:	3b 00 00 0a 	sethi  %hi(0x2800), %i5
   88384:	b6 00 7f b0 	add  %g1, -80, %i3
   88388:	80 a6 c0 1d 	cmp  %i3, %i5
   8838c:	18 80 00 ba 	bgu  88674 <c2_locate+0x6a0>
   88390:	b2 10 20 00 	clr  %i1
   88394:	c2 26 20 ac 	st  %g1, [ %i0 + 0xac ]
   88398:	82 00 61 ff 	add  %g1, 0x1ff, %g1
   8839c:	a0 10 20 00 	clr  %l0
   883a0:	83 30 60 09 	srl  %g1, 9, %g1
   883a4:	a4 07 bf 80 	add  %fp, -128, %l2
   883a8:	c2 26 20 b0 	st  %g1, [ %i0 + 0xb0 ]
   883ac:	e2 06 20 b0 	ld  [ %i0 + 0xb0 ], %l1
   883b0:	80 a4 40 19 	cmp  %l1, %i1
   883b4:	18 80 00 22 	bgu  8843c <c2_locate+0x468>
   883b8:	fa 07 bf 78 	ld  [ %fp + -136 ], %i5
   883bc:	f6 06 20 28 	ld  [ %i0 + 0x28 ], %i3
   883c0:	03 00 00 3f 	sethi  %hi(0xfc00), %g1
   883c4:	80 a6 e0 0c 	cmp  %i3, 0xc
   883c8:	12 80 00 03 	bne  883d4 <c2_locate+0x400>
   883cc:	82 10 63 f8 	or  %g1, 0x3f8, %g1
   883d0:	82 10 2f f8 	mov  0xff8, %g1
   883d4:	80 a0 40 1d 	cmp  %g1, %i5
   883d8:	18 80 00 a7 	bgu  88674 <c2_locate+0x6a0>
   883dc:	01 00 00 00 	nop 
   883e0:	c2 06 20 cc 	ld  [ %i0 + 0xcc ], %g1
   883e4:	80 a0 60 00 	cmp  %g1, 0
   883e8:	02 80 00 a3 	be  88674 <c2_locate+0x6a0>
   883ec:	d2 06 20 2c 	ld  [ %i0 + 0x2c ], %o1
   883f0:	3b 00 00 ff 	sethi  %hi(0x3fc00), %i5
   883f4:	ba 17 63 ff 	or  %i5, 0x3ff, %i5	! 3ffff <c2_metadata-0x46d95>
   883f8:	80 a7 40 09 	cmp  %i5, %o1
   883fc:	0a 80 00 9e 	bcs  88674 <c2_locate+0x6a0>
   88400:	82 00 7f ff 	add  %g1, -1, %g1
   88404:	96 10 20 01 	mov  1, %o3
   88408:	c2 26 20 cc 	st  %g1, [ %i0 + 0xcc ]
   8840c:	94 10 00 1c 	mov  %i4, %o2
   88410:	03 00 00 80 	sethi  %hi(0x20000), %g1
   88414:	82 10 60 98 	or  %g1, 0x98, %g1	! 20098 <c2_metadata-0x66cfc>
   88418:	9f c0 40 00 	call  %g1
   8841c:	90 10 20 01 	mov  1, %o0
   88420:	90 1a 20 01 	xor  %o0, 1, %o0
   88424:	80 a0 00 08 	cmp  %g0, %o0
   88428:	b0 60 3f ff 	subx  %g0, -1, %i0
   8842c:	81 c7 e0 08 	ret 
   88430:	81 e8 00 00 	restore 
   88434:	10 bf ff 9b 	b  882a0 <c2_locate+0x2cc>
   88438:	b3 36 60 01 	srl  %i1, 1, %i1
   8843c:	92 10 00 1d 	mov  %i5, %o1
   88440:	7f ff fd e9 	call  87be4 <cluster_ok>
   88444:	90 10 00 18 	mov  %i0, %o0
   88448:	80 a4 20 20 	cmp  %l0, 0x20
   8844c:	02 80 00 8a 	be  88674 <c2_locate+0x6a0>
   88450:	80 a2 20 00 	cmp  %o0, 0
   88454:	02 80 00 88 	be  88674 <c2_locate+0x6a0>
   88458:	82 10 20 00 	clr  %g1
   8845c:	80 a4 00 01 	cmp  %l0, %g1
   88460:	12 80 00 36 	bne  88538 <c2_locate+0x564>
   88464:	b7 28 60 02 	sll  %g1, 2, %i3
   88468:	83 2c 20 02 	sll  %l0, 2, %g1
   8846c:	de 06 20 14 	ld  [ %i0 + 0x14 ], %o7
   88470:	b4 07 7f fe 	add  %i5, -2, %i2
   88474:	fa 24 80 01 	st  %i5, [ %l2 + %g1 ]
   88478:	b4 5e 80 0f 	smul  %i2, %o7, %i2
   8847c:	b6 10 20 00 	clr  %i3
   88480:	9a 06 20 28 	add  %i0, 0x28, %o5
   88484:	80 a6 40 11 	cmp  %i1, %l1
   88488:	1a 80 00 04 	bcc  88498 <c2_locate+0x4c4>
   8848c:	80 a6 c0 0f 	cmp  %i3, %o7
   88490:	2a 80 00 30 	bcs,a   88550 <c2_locate+0x57c>
   88494:	c2 06 20 10 	ld  [ %i0 + 0x10 ], %g1
   88498:	c2 06 20 28 	ld  [ %i0 + 0x28 ], %g1
   8849c:	80 a0 60 0c 	cmp  %g1, 0xc
   884a0:	12 80 00 04 	bne  884b0 <c2_locate+0x4dc>
   884a4:	a8 07 40 1d 	add  %i5, %i5, %l4
   884a8:	a9 37 60 01 	srl  %i5, 1, %l4
   884ac:	a8 05 00 1d 	add  %l4, %i5, %l4
   884b0:	92 10 00 1d 	mov  %i5, %o1
   884b4:	7f ff fd cc 	call  87be4 <cluster_ok>
   884b8:	90 10 00 18 	mov  %i0, %o0
   884bc:	80 a2 20 00 	cmp  %o0, 0
   884c0:	02 80 00 6d 	be  88674 <c2_locate+0x6a0>
   884c4:	af 35 20 09 	srl  %l4, 9, %l7
   884c8:	c2 06 20 18 	ld  [ %i0 + 0x18 ], %g1
   884cc:	80 a5 c0 01 	cmp  %l7, %g1
   884d0:	1a 80 00 69 	bcc  88674 <c2_locate+0x6a0>
   884d4:	2b 00 00 ff 	sethi  %hi(0x3fc00), %l5
   884d8:	a6 10 20 00 	clr  %l3
   884dc:	a2 10 20 00 	clr  %l1
   884e0:	aa 15 63 ff 	or  %l5, 0x3ff, %l5
   884e4:	c2 06 20 24 	ld  [ %i0 + 0x24 ], %g1
   884e8:	80 a4 c0 01 	cmp  %l3, %g1
   884ec:	2a 80 00 20 	bcs,a   8856c <c2_locate+0x598>
   884f0:	c2 06 20 08 	ld  [ %i0 + 8 ], %g1
   884f4:	92 10 00 11 	mov  %l1, %o1
   884f8:	7f ff fd bb 	call  87be4 <cluster_ok>
   884fc:	90 10 00 18 	mov  %i0, %o0
   88500:	80 a2 20 00 	cmp  %o0, 0
   88504:	32 80 00 0b 	bne,a   88530 <c2_locate+0x55c>
   88508:	a0 04 20 01 	inc  %l0
   8850c:	fa 06 20 28 	ld  [ %i0 + 0x28 ], %i5
   88510:	03 00 00 3f 	sethi  %hi(0xfc00), %g1
   88514:	80 a7 60 0c 	cmp  %i5, 0xc
   88518:	12 80 00 03 	bne  88524 <c2_locate+0x550>
   8851c:	82 10 63 f8 	or  %g1, 0x3f8, %g1
   88520:	82 10 2f f8 	mov  0xff8, %g1
   88524:	80 a4 40 01 	cmp  %l1, %g1
   88528:	0a 80 00 53 	bcs  88674 <c2_locate+0x6a0>
   8852c:	a0 04 20 01 	inc  %l0
   88530:	10 bf ff 9f 	b  883ac <c2_locate+0x3d8>
   88534:	e2 27 bf 78 	st  %l1, [ %fp + -136 ]
   88538:	f6 04 80 1b 	ld  [ %l2 + %i3 ], %i3
   8853c:	80 a6 c0 1d 	cmp  %i3, %i5
   88540:	02 80 00 4d 	be  88674 <c2_locate+0x6a0>
   88544:	82 00 60 01 	inc  %g1
   88548:	10 bf ff c6 	b  88460 <c2_locate+0x48c>
   8854c:	80 a4 00 01 	cmp  %l0, %g1
   88550:	b2 06 60 01 	inc  %i1
   88554:	82 06 80 01 	add  %i2, %g1, %g1
   88558:	99 2e 60 02 	sll  %i1, 2, %o4
   8855c:	82 00 40 1b 	add  %g1, %i3, %g1
   88560:	b6 06 e0 01 	inc  %i3
   88564:	10 bf ff c8 	b  88484 <c2_locate+0x4b0>
   88568:	c2 23 40 0c 	st  %g1, [ %o5 + %o4 ]
   8856c:	82 05 c0 01 	add  %l7, %g1, %g1
   88570:	d2 06 20 18 	ld  [ %i0 + 0x18 ], %o1
   88574:	92 5c c0 09 	smul  %l3, %o1, %o1
   88578:	b4 02 40 01 	add  %o1, %g1, %i2
   8857c:	80 a5 40 1a 	cmp  %l5, %i2
   88580:	0a 80 00 3d 	bcs  88674 <c2_locate+0x6a0>
   88584:	c2 06 20 cc 	ld  [ %i0 + 0xcc ], %g1
   88588:	80 a0 60 00 	cmp  %g1, 0
   8858c:	02 80 00 3a 	be  88674 <c2_locate+0x6a0>
   88590:	82 00 7f ff 	add  %g1, -1, %g1
   88594:	2d 00 00 80 	sethi  %hi(0x20000), %l6
   88598:	c2 26 20 cc 	st  %g1, [ %i0 + 0xcc ]
   8859c:	ac 15 a0 98 	or  %l6, 0x98, %l6
   885a0:	96 10 20 01 	mov  1, %o3
   885a4:	94 10 00 1c 	mov  %i4, %o2
   885a8:	92 10 00 1a 	mov  %i2, %o1
   885ac:	9f c5 80 00 	call  %l6
   885b0:	90 10 20 01 	mov  1, %o0
   885b4:	80 a2 20 01 	cmp  %o0, 1
   885b8:	12 80 00 2f 	bne  88674 <c2_locate+0x6a0>
   885bc:	9e 0d 21 ff 	and  %l4, 0x1ff, %o7
   885c0:	82 06 00 0f 	add  %i0, %o7, %g1
   885c4:	80 a3 e1 ff 	cmp  %o7, 0x1ff
   885c8:	12 80 00 29 	bne  8866c <c2_locate+0x698>
   885cc:	f6 08 61 28 	ldub  [ %g1 + 0x128 ], %i3
   885d0:	82 05 e0 01 	add  %l7, 1, %g1
   885d4:	de 06 20 18 	ld  [ %i0 + 0x18 ], %o7
   885d8:	80 a0 40 0f 	cmp  %g1, %o7
   885dc:	1a 80 00 26 	bcc  88674 <c2_locate+0x6a0>
   885e0:	01 00 00 00 	nop 
   885e4:	c2 06 20 cc 	ld  [ %i0 + 0xcc ], %g1
   885e8:	80 a0 60 00 	cmp  %g1, 0
   885ec:	02 80 00 22 	be  88674 <c2_locate+0x6a0>
   885f0:	92 06 a0 01 	add  %i2, 1, %o1
   885f4:	35 00 01 00 	sethi  %hi(0x40000), %i2
   885f8:	80 a2 40 1a 	cmp  %o1, %i2
   885fc:	02 80 00 1e 	be  88674 <c2_locate+0x6a0>
   88600:	82 00 7f ff 	add  %g1, -1, %g1
   88604:	96 10 20 01 	mov  1, %o3
   88608:	c2 26 20 cc 	st  %g1, [ %i0 + 0xcc ]
   8860c:	9f c5 80 00 	call  %l6
   88610:	94 10 00 1c 	mov  %i4, %o2
   88614:	80 a2 20 01 	cmp  %o0, 1
   88618:	12 80 00 17 	bne  88674 <c2_locate+0x6a0>
   8861c:	01 00 00 00 	nop 
   88620:	c2 0e 21 28 	ldub  [ %i0 + 0x128 ], %g1
   88624:	83 28 60 08 	sll  %g1, 8, %g1
   88628:	82 10 40 1b 	or  %g1, %i3, %g1
   8862c:	f6 06 20 28 	ld  [ %i0 + 0x28 ], %i3
   88630:	80 a6 e0 0c 	cmp  %i3, 0xc
   88634:	12 80 00 07 	bne  88650 <c2_locate+0x67c>
   88638:	80 a4 e0 00 	cmp  %l3, 0
   8863c:	80 8f 60 01 	btst  1, %i5
   88640:	22 80 00 03 	be,a   8864c <c2_locate+0x678>
   88644:	82 08 6f ff 	and  %g1, 0xfff, %g1
   88648:	83 30 60 04 	srl  %g1, 4, %g1
   8864c:	80 a4 e0 00 	cmp  %l3, 0
   88650:	02 80 00 04 	be  88660 <c2_locate+0x68c>
   88654:	80 a4 40 01 	cmp  %l1, %g1
   88658:	12 80 00 07 	bne  88674 <c2_locate+0x6a0>
   8865c:	01 00 00 00 	nop 
   88660:	a6 04 e0 01 	inc  %l3
   88664:	10 bf ff a0 	b  884e4 <c2_locate+0x510>
   88668:	a2 10 00 01 	mov  %g1, %l1
   8866c:	10 bf ff ee 	b  88624 <c2_locate+0x650>
   88670:	c2 08 61 29 	ldub  [ %g1 + 0x129 ], %g1
   88674:	81 c7 e0 08 	ret 
   88678:	91 e8 20 00 	restore  %g0, 0, %o0
