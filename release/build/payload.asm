
D:\Tudi\Proiecte\c2proj\c2-dump-update\build\ram-preserve-final-c\payload.elf:     file format elf32-sparc


Disassembly of section .text:

00086d94 <le32>:
   86d94:	da 0a 20 02 	ldub  [ %o0 + 2 ], %o5
   86d98:	c2 0a 20 03 	ldub  [ %o0 + 3 ], %g1
   86d9c:	9b 2b 60 08 	sll  %o5, 8, %o5
   86da0:	82 10 40 0d 	or  %g1, %o5, %g1
   86da4:	99 28 60 08 	sll  %g1, 8, %o4
   86da8:	83 30 60 08 	srl  %g1, 8, %g1
   86dac:	98 13 00 01 	or  %o4, %g1, %o4
   86db0:	c2 0a 00 00 	ldub  [ %o0 ], %g1
   86db4:	83 28 60 08 	sll  %g1, 8, %g1
   86db8:	da 0a 20 01 	ldub  [ %o0 + 1 ], %o5
   86dbc:	99 2b 20 10 	sll  %o4, 0x10, %o4
   86dc0:	9a 13 40 01 	or  %o5, %g1, %o5
   86dc4:	83 2b 60 08 	sll  %o5, 8, %g1
   86dc8:	9b 33 60 08 	srl  %o5, 8, %o5
   86dcc:	82 10 40 0d 	or  %g1, %o5, %g1
   86dd0:	83 28 60 10 	sll  %g1, 0x10, %g1
   86dd4:	83 30 60 10 	srl  %g1, 0x10, %g1
   86dd8:	81 c3 e0 08 	retl 
   86ddc:	90 13 00 01 	or  %o4, %g1, %o0

00086de0 <getbe32>:
   86de0:	81 c3 e0 08 	retl 
   86de4:	d0 02 00 00 	ld  [ %o0 ], %o0

00086de8 <crc_update>:
   86de8:	1b 3b 6e 20 	sethi  %hi(0xedb88000), %o5
   86dec:	82 10 20 00 	clr  %g1
   86df0:	9a 13 63 20 	or  %o5, 0x320, %o5
   86df4:	d8 0a 40 01 	ldub  [ %o1 + %g1 ], %o4
   86df8:	90 1a 00 0c 	xor  %o0, %o4, %o0
   86dfc:	98 10 20 08 	mov  8, %o4
   86e00:	97 32 20 01 	srl  %o0, 1, %o3
   86e04:	98 83 3f ff 	addcc  %o4, -1, %o4
   86e08:	90 0a 20 01 	and  %o0, 1, %o0
   86e0c:	90 20 00 08 	neg  %o0
   86e10:	90 0a 00 0d 	and  %o0, %o5, %o0
   86e14:	12 bf ff fb 	bne  86e00 <crc_update+0x18>
   86e18:	90 1a c0 08 	xor  %o3, %o0, %o0
   86e1c:	82 00 60 01 	inc  %g1
   86e20:	80 a2 80 01 	cmp  %o2, %g1
   86e24:	32 bf ff f5 	bne,a   86df8 <crc_update+0x10>
   86e28:	d8 0a 40 01 	ldub  [ %o1 + %g1 ], %o4
   86e2c:	81 c3 e0 08 	retl 
   86e30:	01 00 00 00 	nop 

00086e34 <locate>:
   86e34:	9d e3 bf 78 	save  %sp, -136, %sp
   86e38:	3b 00 00 80 	sethi  %hi(0x20000), %i5
   86e3c:	f2 27 bf ec 	st  %i1, [ %fp + -20 ]
   86e40:	f4 27 bf f4 	st  %i2, [ %fp + -12 ]
   86e44:	f6 27 bf e8 	st  %i3, [ %fp + -24 ]
   86e48:	f8 27 bf e4 	st  %i4, [ %fp + -28 ]
   86e4c:	c0 26 24 50 	clr  [ %i0 + 0x450 ]
   86e50:	ba 17 60 98 	or  %i5, 0x98, %i5
   86e54:	96 10 20 01 	mov  1, %o3
   86e58:	94 10 00 18 	mov  %i0, %o2
   86e5c:	92 10 20 00 	clr  %o1
   86e60:	90 10 20 01 	mov  1, %o0
   86e64:	9f c7 40 00 	call  %i5
   86e68:	a6 10 00 18 	mov  %i0, %l3
   86e6c:	80 a2 20 01 	cmp  %o0, 1
   86e70:	22 80 00 05 	be,a   86e84 <locate+0x50>
   86e74:	f2 16 21 fe 	lduh  [ %i0 + 0x1fe ], %i1
   86e78:	b4 10 20 05 	mov  5, %i2
   86e7c:	81 c7 e0 08 	ret 
   86e80:	91 e8 00 1a 	restore  %g0, %i2, %o0
   86e84:	03 00 00 15 	sethi  %hi(0x5400), %g1
   86e88:	82 10 61 aa 	or  %g1, 0x1aa, %g1	! 55aa <le32-0x817ea>
   86e8c:	80 a6 40 01 	cmp  %i1, %g1
   86e90:	22 80 00 04 	be,a   86ea0 <locate+0x6c>
   86e94:	f8 0e 20 0b 	ldub  [ %i0 + 0xb ], %i4
   86e98:	10 bf ff f9 	b  86e7c <locate+0x48>
   86e9c:	b4 10 20 02 	mov  2, %i2
   86ea0:	c2 0e 20 0c 	ldub  [ %i0 + 0xc ], %g1
   86ea4:	b9 2f 20 08 	sll  %i4, 8, %i4
   86ea8:	82 10 40 1c 	or  %g1, %i4, %g1
   86eac:	80 a0 60 02 	cmp  %g1, 2
   86eb0:	02 80 00 ef 	be  8726c <locate+0x438>
   86eb4:	b6 10 20 00 	clr  %i3
   86eb8:	f8 0e 21 c2 	ldub  [ %i0 + 0x1c2 ], %i4
   86ebc:	80 a7 20 0e 	cmp  %i4, 0xe
   86ec0:	18 bf ff ef 	bgu  86e7c <locate+0x48>
   86ec4:	b4 10 20 02 	mov  2, %i2
   86ec8:	03 3f ff ef 	sethi  %hi(0xffffbc00), %g1
   86ecc:	82 10 63 ad 	or  %g1, 0x3ad, %g1	! ffffbfad <c2_payload_end+0xfff73fed>
   86ed0:	83 38 40 1c 	sra  %g1, %i4, %g1
   86ed4:	80 88 60 01 	btst  1, %g1
   86ed8:	12 bf ff e9 	bne  86e7c <locate+0x48>
   86edc:	01 00 00 00 	nop 
   86ee0:	7f ff ff ad 	call  86d94 <le32>
   86ee4:	90 06 21 c6 	add  %i0, 0x1c6, %o0
   86ee8:	b6 10 00 08 	mov  %o0, %i3
   86eec:	7f ff ff aa 	call  86d94 <le32>
   86ef0:	90 06 21 ca 	add  %i0, 0x1ca, %o0
   86ef4:	b0 06 ff ff 	add  %i3, -1, %i0
   86ef8:	03 00 00 ff 	sethi  %hi(0x3fc00), %g1
   86efc:	82 10 63 fe 	or  %g1, 0x3fe, %g1	! 3fffe <le32-0x46d96>
   86f00:	80 a0 40 18 	cmp  %g1, %i0
   86f04:	0a bf ff e5 	bcs  86e98 <locate+0x64>
   86f08:	b8 10 00 08 	mov  %o0, %i4
   86f0c:	80 a2 20 00 	cmp  %o0, 0
   86f10:	02 bf ff e2 	be  86e98 <locate+0x64>
   86f14:	03 00 01 00 	sethi  %hi(0x40000), %g1
   86f18:	82 20 40 1b 	sub  %g1, %i3, %g1
   86f1c:	80 a0 40 08 	cmp  %g1, %o0
   86f20:	0a bf ff de 	bcs  86e98 <locate+0x64>
   86f24:	96 10 20 01 	mov  1, %o3
   86f28:	f6 24 e4 50 	st  %i3, [ %l3 + 0x450 ]
   86f2c:	94 10 00 13 	mov  %l3, %o2
   86f30:	92 10 00 1b 	mov  %i3, %o1
   86f34:	9f c7 40 00 	call  %i5
   86f38:	90 10 20 01 	mov  1, %o0
   86f3c:	80 a2 20 01 	cmp  %o0, 1
   86f40:	32 bf ff cf 	bne,a   86e7c <locate+0x48>
   86f44:	b4 10 20 05 	mov  5, %i2
   86f48:	c2 14 e1 fe 	lduh  [ %l3 + 0x1fe ], %g1
   86f4c:	80 a0 40 19 	cmp  %g1, %i1
   86f50:	32 bf ff cb 	bne,a   86e7c <locate+0x48>
   86f54:	b4 10 20 02 	mov  2, %i2
   86f58:	fa 0c e0 0b 	ldub  [ %l3 + 0xb ], %i5
   86f5c:	c2 0c e0 0c 	ldub  [ %l3 + 0xc ], %g1
   86f60:	bb 2f 60 08 	sll  %i5, 8, %i5
   86f64:	82 10 40 1d 	or  %g1, %i5, %g1
   86f68:	80 a0 60 02 	cmp  %g1, 2
   86f6c:	32 bf ff c4 	bne,a   86e7c <locate+0x48>
   86f70:	b4 10 20 02 	mov  2, %i2
   86f74:	c2 14 e0 0e 	lduh  [ %l3 + 0xe ], %g1
   86f78:	a5 28 60 08 	sll  %g1, 8, %l2
   86f7c:	83 28 60 10 	sll  %g1, 0x10, %g1
   86f80:	83 30 60 18 	srl  %g1, 0x18, %g1
   86f84:	fa 0c e0 13 	ldub  [ %l3 + 0x13 ], %i5
   86f88:	a4 14 80 01 	or  %l2, %g1, %l2
   86f8c:	bb 2f 60 08 	sll  %i5, 8, %i5
   86f90:	c2 0c e0 11 	ldub  [ %l3 + 0x11 ], %g1
   86f94:	83 28 60 08 	sll  %g1, 8, %g1
   86f98:	a5 2c a0 10 	sll  %l2, 0x10, %l2
   86f9c:	f0 0c e0 12 	ldub  [ %l3 + 0x12 ], %i0
   86fa0:	e8 0c e0 0d 	ldub  [ %l3 + 0xd ], %l4
   86fa4:	b0 16 00 01 	or  %i0, %g1, %i0
   86fa8:	a5 34 a0 10 	srl  %l2, 0x10, %l2
   86fac:	c2 0c e0 14 	ldub  [ %l3 + 0x14 ], %g1
   86fb0:	ea 0c e0 10 	ldub  [ %l3 + 0x10 ], %l5
   86fb4:	82 10 40 1d 	or  %g1, %i5, %g1
   86fb8:	bb 28 60 08 	sll  %g1, 8, %i5
   86fbc:	83 30 60 08 	srl  %g1, 8, %g1
   86fc0:	ba 17 40 01 	or  %i5, %g1, %i5
   86fc4:	bb 2f 60 10 	sll  %i5, 0x10, %i5
   86fc8:	bb 37 60 10 	srl  %i5, 0x10, %i5
   86fcc:	80 a7 60 00 	cmp  %i5, 0
   86fd0:	12 80 00 05 	bne  86fe4 <locate+0x1b0>
   86fd4:	f2 14 e0 16 	lduh  [ %l3 + 0x16 ], %i1
   86fd8:	7f ff ff 6f 	call  86d94 <le32>
   86fdc:	90 04 e0 20 	add  %l3, 0x20, %o0
   86fe0:	ba 10 00 08 	mov  %o0, %i5
   86fe4:	82 05 3f ff 	add  %l4, -1, %g1
   86fe8:	80 a0 60 7f 	cmp  %g1, 0x7f
   86fec:	18 bf ff ab 	bgu  86e98 <locate+0x64>
   86ff0:	80 88 40 14 	btst  %g1, %l4
   86ff4:	12 bf ff a9 	bne  86e98 <locate+0x64>
   86ff8:	80 a4 a0 00 	cmp  %l2, 0
   86ffc:	02 bf ff a7 	be  86e98 <locate+0x64>
   87000:	aa 0d 60 ff 	and  %l5, 0xff, %l5
   87004:	82 05 7f ff 	add  %l5, -1, %g1
   87008:	80 a0 60 01 	cmp  %g1, 1
   8700c:	18 bf ff a3 	bgu  86e98 <locate+0x64>
   87010:	a1 2e 20 08 	sll  %i0, 8, %l0
   87014:	a3 2e 60 08 	sll  %i1, 8, %l1
   87018:	b1 36 20 08 	srl  %i0, 8, %i0
   8701c:	b3 2e 60 10 	sll  %i1, 0x10, %i1
   87020:	a0 14 00 18 	or  %l0, %i0, %l0
   87024:	b3 36 60 18 	srl  %i1, 0x18, %i1
   87028:	a1 2c 20 10 	sll  %l0, 0x10, %l0
   8702c:	a2 14 40 19 	or  %l1, %i1, %l1
   87030:	a1 34 20 10 	srl  %l0, 0x10, %l0
   87034:	a3 2c 60 10 	sll  %l1, 0x10, %l1
   87038:	82 04 3f ff 	add  %l0, -1, %g1
   8703c:	80 a0 6f ff 	cmp  %g1, 0xfff
   87040:	18 bf ff 96 	bgu  86e98 <locate+0x64>
   87044:	a3 34 60 10 	srl  %l1, 0x10, %l1
   87048:	80 a4 60 00 	cmp  %l1, 0
   8704c:	02 bf ff 93 	be  86e98 <locate+0x64>
   87050:	03 00 01 00 	sethi  %hi(0x40000), %g1
   87054:	82 20 40 1b 	sub  %g1, %i3, %g1
   87058:	80 a0 40 1d 	cmp  %g1, %i5
   8705c:	0a bf ff 8f 	bcs  86e98 <locate+0x64>
   87060:	80 a7 20 00 	cmp  %i4, 0
   87064:	02 80 00 04 	be  87074 <locate+0x240>
   87068:	80 a7 00 1d 	cmp  %i4, %i5
   8706c:	2a bf ff 84 	bcs,a   86e7c <locate+0x48>
   87070:	b4 10 20 02 	mov  2, %i2
   87074:	9e 04 20 0f 	add  %l0, 0xf, %o7
   87078:	92 5d 40 11 	smul  %l5, %l1, %o1
   8707c:	9f 33 e0 04 	srl  %o7, 4, %o7
   87080:	92 02 40 12 	add  %o1, %l2, %o1
   87084:	b0 03 c0 09 	add  %o7, %o1, %i0
   87088:	80 a7 40 18 	cmp  %i5, %i0
   8708c:	08 bf ff 83 	bleu  86e98 <locate+0x64>
   87090:	c2 07 bf f4 	ld  [ %fp + -12 ], %g1
   87094:	83 30 60 09 	srl  %g1, 9, %g1
   87098:	ba 27 40 18 	sub  %i5, %i0, %i5
   8709c:	80 a7 40 01 	cmp  %i5, %g1
   870a0:	0a bf ff 7e 	bcs  86e98 <locate+0x64>
   870a4:	c2 27 bf f8 	st  %g1, [ %fp + -8 ]
   870a8:	82 10 00 14 	mov  %l4, %g1
   870ac:	c0 27 bf fc 	clr  [ %fp + -4 ]
   870b0:	80 a0 60 01 	cmp  %g1, 1
   870b4:	12 80 00 70 	bne  87274 <locate+0x440>
   870b8:	f8 07 bf fc 	ld  [ %fp + -4 ], %i4
   870bc:	c2 07 bf fc 	ld  [ %fp + -4 ], %g1
   870c0:	bb 37 40 01 	srl  %i5, %g1, %i5
   870c4:	03 00 00 3f 	sethi  %hi(0xfc00), %g1
   870c8:	b8 07 7f ff 	add  %i5, -1, %i4
   870cc:	82 10 63 f3 	or  %g1, 0x3f3, %g1
   870d0:	80 a7 00 01 	cmp  %i4, %g1
   870d4:	18 bf ff 71 	bgu  86e98 <locate+0x64>
   870d8:	82 07 60 02 	add  %i5, 2, %g1
   870dc:	80 a7 6f f4 	cmp  %i5, 0xff4
   870e0:	18 80 00 03 	bgu  870ec <locate+0x2b8>
   870e4:	b8 10 20 04 	mov  4, %i4
   870e8:	b8 10 20 03 	mov  3, %i4
   870ec:	b8 58 40 1c 	smul  %g1, %i4, %i4
   870f0:	9b 2c 60 09 	sll  %l1, 9, %o5
   870f4:	b8 07 20 01 	inc  %i4
   870f8:	b9 37 20 01 	srl  %i4, 1, %i4
   870fc:	80 a7 00 0d 	cmp  %i4, %o5
   87100:	18 bf ff 66 	bgu  86e98 <locate+0x64>
   87104:	b9 2b e0 04 	sll  %o7, 4, %i4
   87108:	2d 00 00 80 	sethi  %hi(0x20000), %l6
   8710c:	f8 27 bf f0 	st  %i4, [ %fp + -16 ]
   87110:	9e 04 e1 e0 	add  %l3, 0x1e0, %o7
   87114:	b2 02 40 1b 	add  %o1, %i3, %i1
   87118:	b4 10 20 00 	clr  %i2
   8711c:	b8 10 20 00 	clr  %i4
   87120:	ac 15 a0 98 	or  %l6, 0x98, %l6
   87124:	de 27 bf e0 	st  %o7, [ %fp + -32 ]
   87128:	c2 27 bf dc 	st  %g1, [ %fp + -36 ]
   8712c:	f2 24 e4 50 	st  %i1, [ %l3 + 0x450 ]
   87130:	96 10 20 01 	mov  1, %o3
   87134:	94 10 00 13 	mov  %l3, %o2
   87138:	92 10 00 19 	mov  %i1, %o1
   8713c:	9f c5 80 00 	call  %l6
   87140:	90 10 20 01 	mov  1, %o0
   87144:	80 a2 20 01 	cmp  %o0, 1
   87148:	12 bf ff 4c 	bne  86e78 <locate+0x44>
   8714c:	80 a6 80 10 	cmp  %i2, %l0
   87150:	1a 80 00 1d 	bcc  871c4 <locate+0x390>
   87154:	c2 07 bf dc 	ld  [ %fp + -36 ], %g1
   87158:	ae 10 00 13 	mov  %l3, %l7
   8715c:	98 10 00 1a 	mov  %i2, %o4
   87160:	de 0d c0 00 	ldub  [ %l7 ], %o7
   87164:	80 a3 e0 00 	cmp  %o7, 0
   87168:	02 80 00 1c 	be  871d8 <locate+0x3a4>
   8716c:	80 a3 e0 e5 	cmp  %o7, 0xe5
   87170:	02 80 00 0e 	be  871a8 <locate+0x374>
   87174:	de 07 bf e0 	ld  [ %fp + -32 ], %o7
   87178:	de 0d e0 0b 	ldub  [ %l7 + 0xb ], %o7
   8717c:	80 8b e0 df 	btst  0xdf, %o7
   87180:	12 80 00 0a 	bne  871a8 <locate+0x374>
   87184:	de 07 bf e0 	ld  [ %fp + -32 ], %o7
   87188:	9e 10 20 00 	clr  %o7
   8718c:	d0 0d c0 0f 	ldub  [ %l7 + %o7 ], %o0
   87190:	da 07 bf ec 	ld  [ %fp + -20 ], %o5
   87194:	d6 0b 40 0f 	ldub  [ %o5 + %o7 ], %o3
   87198:	80 a2 00 0b 	cmp  %o0, %o3
   8719c:	02 80 00 3a 	be  87284 <locate+0x450>
   871a0:	9e 03 e0 01 	inc  %o7
   871a4:	de 07 bf e0 	ld  [ %fp + -32 ], %o7
   871a8:	80 a5 c0 0f 	cmp  %l7, %o7
   871ac:	22 80 00 07 	be,a   871c8 <locate+0x394>
   871b0:	b4 06 a0 10 	add  %i2, 0x10, %i2
   871b4:	98 03 20 01 	inc  %o4
   871b8:	80 a4 00 0c 	cmp  %l0, %o4
   871bc:	18 bf ff e9 	bgu  87160 <locate+0x32c>
   871c0:	ae 05 e0 20 	add  %l7, 0x20, %l7
   871c4:	b4 06 a0 10 	add  %i2, 0x10, %i2
   871c8:	de 07 bf f0 	ld  [ %fp + -16 ], %o7
   871cc:	80 a3 c0 1a 	cmp  %o7, %i2
   871d0:	12 bf ff d6 	bne  87128 <locate+0x2f4>
   871d4:	b2 06 60 01 	inc  %i1
   871d8:	80 a7 20 00 	cmp  %i4, 0
   871dc:	02 bf ff 28 	be  86e7c <locate+0x48>
   871e0:	b4 10 20 03 	mov  3, %i2
   871e4:	f4 07 bf f8 	ld  [ %fp + -8 ], %i2
   871e8:	80 a0 40 1c 	cmp  %g1, %i4
   871ec:	b2 06 bf ff 	add  %i2, -1, %i1
   871f0:	f4 07 bf fc 	ld  [ %fp + -4 ], %i2
   871f4:	b2 06 40 14 	add  %i1, %l4, %i1
   871f8:	08 80 00 40 	bleu  872f8 <locate+0x4c4>
   871fc:	b3 36 40 1a 	srl  %i1, %i2, %i1
   87200:	82 20 40 1c 	sub  %g1, %i4, %g1
   87204:	80 a0 40 19 	cmp  %g1, %i1
   87208:	0a 80 00 3c 	bcs  872f8 <locate+0x4c4>
   8720c:	80 a7 6f f4 	cmp  %i5, 0xff4
   87210:	b4 06 7f ff 	add  %i1, -1, %i2
   87214:	03 00 00 3f 	sethi  %hi(0xfc00), %g1
   87218:	b4 06 80 1c 	add  %i2, %i4, %i2
   8721c:	18 80 00 03 	bgu  87228 <locate+0x3f4>
   87220:	82 10 63 f0 	or  %g1, 0x3f0, %g1
   87224:	82 10 2f f0 	mov  0xff0, %g1
   87228:	80 a6 80 01 	cmp  %i2, %g1
   8722c:	1a 80 00 33 	bcc  872f8 <locate+0x4c4>
   87230:	80 a7 6f f4 	cmp  %i5, 0xff4
   87234:	2f 00 00 3f 	sethi  %hi(0xfc00), %l7
   87238:	82 15 e3 f8 	or  %l7, 0x3f8, %g1	! fff8 <le32-0x76d9c>
   8723c:	18 80 00 04 	bgu  8724c <locate+0x418>
   87240:	c2 27 bf f4 	st  %g1, [ %fp + -12 ]
   87244:	82 10 2f f8 	mov  0xff8, %g1
   87248:	c2 27 bf f4 	st  %g1, [ %fp + -12 ]
   8724c:	19 00 00 80 	sethi  %hi(0x20000), %o4
   87250:	b4 06 c0 12 	add  %i3, %l2, %i2
   87254:	c0 27 bf f8 	clr  [ %fp + -8 ]
   87258:	98 13 20 98 	or  %o4, 0x98, %o4
   8725c:	ac 10 00 1c 	mov  %i4, %l6
   87260:	ae 10 20 00 	clr  %l7
   87264:	10 80 00 53 	b  873b0 <locate+0x57c>
   87268:	9e 10 3f ff 	mov  -1, %o7
   8726c:	10 bf ff 42 	b  86f74 <locate+0x140>
   87270:	b8 10 20 00 	clr  %i4
   87274:	83 30 60 01 	srl  %g1, 1, %g1
   87278:	b8 07 20 01 	inc  %i4
   8727c:	10 bf ff 8d 	b  870b0 <locate+0x27c>
   87280:	f8 27 bf fc 	st  %i4, [ %fp + -4 ]
   87284:	80 a3 e0 0b 	cmp  %o7, 0xb
   87288:	32 bf ff c2 	bne,a   87190 <locate+0x35c>
   8728c:	d0 0d c0 0f 	ldub  [ %l7 + %o7 ], %o0
   87290:	80 a7 20 00 	cmp  %i4, 0
   87294:	32 bf fe fa 	bne,a   86e7c <locate+0x48>
   87298:	b4 10 20 04 	mov  4, %i2
   8729c:	c2 27 bf dc 	st  %g1, [ %fp + -36 ]
   872a0:	d8 27 bf d8 	st  %o4, [ %fp + -40 ]
   872a4:	7f ff fe bc 	call  86d94 <le32>
   872a8:	90 05 e0 1c 	add  %l7, 0x1c, %o0
   872ac:	c2 07 bf f4 	ld  [ %fp + -12 ], %g1
   872b0:	80 a2 00 01 	cmp  %o0, %g1
   872b4:	32 bf fe f2 	bne,a   86e7c <locate+0x48>
   872b8:	b4 10 20 04 	mov  4, %i2
   872bc:	f8 15 e0 14 	lduh  [ %l7 + 0x14 ], %i4
   872c0:	80 a7 20 00 	cmp  %i4, 0
   872c4:	32 bf fe ee 	bne,a   86e7c <locate+0x48>
   872c8:	b4 10 20 04 	mov  4, %i2
   872cc:	de 15 e0 1a 	lduh  [ %l7 + 0x1a ], %o7
   872d0:	c2 07 bf dc 	ld  [ %fp + -36 ], %g1
   872d4:	b9 2b e0 08 	sll  %o7, 8, %i4
   872d8:	9f 2b e0 10 	sll  %o7, 0x10, %o7
   872dc:	9f 33 e0 18 	srl  %o7, 0x18, %o7
   872e0:	b8 17 00 0f 	or  %i4, %o7, %i4
   872e4:	b9 2f 20 10 	sll  %i4, 0x10, %i4
   872e8:	b9 37 20 10 	srl  %i4, 0x10, %i4
   872ec:	80 a7 20 01 	cmp  %i4, 1
   872f0:	18 bf ff ad 	bgu  871a4 <locate+0x370>
   872f4:	d8 07 bf d8 	ld  [ %fp + -40 ], %o4
   872f8:	10 bf fe e1 	b  86e7c <locate+0x48>
   872fc:	b4 10 20 04 	mov  4, %i2
   87300:	18 80 00 04 	bgu  87310 <locate+0x4dc>
   87304:	a0 05 80 16 	add  %l6, %l6, %l0
   87308:	a1 35 a0 01 	srl  %l6, 1, %l0
   8730c:	a0 04 00 16 	add  %l0, %l6, %l0
   87310:	a5 34 20 09 	srl  %l0, 9, %l2
   87314:	a4 04 80 1a 	add  %l2, %i2, %l2
   87318:	80 a3 c0 12 	cmp  %o7, %l2
   8731c:	32 80 00 30 	bne,a   873dc <locate+0x5a8>
   87320:	e4 24 e4 50 	st  %l2, [ %l3 + 0x450 ]
   87324:	9e 0c 21 ff 	and  %l0, 0x1ff, %o7
   87328:	80 a3 e1 ff 	cmp  %o7, 0x1ff
   8732c:	12 80 00 37 	bne  87408 <locate+0x5d4>
   87330:	e0 0c c0 0f 	ldub  [ %l3 + %o7 ], %l0
   87334:	a4 04 a0 01 	inc  %l2
   87338:	96 10 20 01 	mov  1, %o3
   8733c:	e4 24 e4 50 	st  %l2, [ %l3 + 0x450 ]
   87340:	94 10 00 13 	mov  %l3, %o2
   87344:	92 10 00 12 	mov  %l2, %o1
   87348:	9f c3 00 00 	call  %o4
   8734c:	90 10 20 01 	mov  1, %o0
   87350:	80 a2 20 01 	cmp  %o0, 1
   87354:	12 bf fe c9 	bne  86e78 <locate+0x44>
   87358:	03 00 00 80 	sethi  %hi(0x20000), %g1
   8735c:	de 0c c0 00 	ldub  [ %l3 ], %o7
   87360:	9f 2b e0 08 	sll  %o7, 8, %o7
   87364:	98 10 60 98 	or  %g1, 0x98, %o4
   87368:	a0 13 c0 10 	or  %o7, %l0, %l0
   8736c:	80 a7 6f f4 	cmp  %i5, 0xff4
   87370:	38 80 00 07 	bgu,a   8738c <locate+0x558>
   87374:	ae 05 e0 01 	inc  %l7
   87378:	80 8d a0 01 	btst  1, %l6
   8737c:	22 80 00 03 	be,a   87388 <locate+0x554>
   87380:	a0 0c 2f ff 	and  %l0, 0xfff, %l0
   87384:	a1 34 20 04 	srl  %l0, 4, %l0
   87388:	ae 05 e0 01 	inc  %l7
   8738c:	80 a5 c0 19 	cmp  %l7, %i1
   87390:	1a 80 00 23 	bcc  8741c <locate+0x5e8>
   87394:	c2 07 bf f4 	ld  [ %fp + -12 ], %g1
   87398:	9e 05 a0 01 	add  %l6, 1, %o7
   8739c:	80 a4 00 0f 	cmp  %l0, %o7
   873a0:	32 bf fe b7 	bne,a   86e7c <locate+0x48>
   873a4:	b4 10 20 04 	mov  4, %i2
   873a8:	ac 05 a0 01 	inc  %l6
   873ac:	9e 10 00 12 	mov  %l2, %o7
   873b0:	80 a5 c0 19 	cmp  %l7, %i1
   873b4:	12 bf ff d3 	bne  87300 <locate+0x4cc>
   873b8:	80 a7 6f f4 	cmp  %i5, 0xff4
   873bc:	c2 07 bf f8 	ld  [ %fp + -8 ], %g1
   873c0:	ac 00 60 01 	add  %g1, 1, %l6
   873c4:	80 a5 40 16 	cmp  %l5, %l6
   873c8:	08 80 00 1a 	bleu  87430 <locate+0x5fc>
   873cc:	b4 06 80 11 	add  %i2, %l1, %i2
   873d0:	82 10 20 01 	mov  1, %g1
   873d4:	10 bf ff a2 	b  8725c <locate+0x428>
   873d8:	c2 27 bf f8 	st  %g1, [ %fp + -8 ]
   873dc:	96 10 20 01 	mov  1, %o3
   873e0:	94 10 00 13 	mov  %l3, %o2
   873e4:	92 10 00 12 	mov  %l2, %o1
   873e8:	9f c3 00 00 	call  %o4
   873ec:	90 10 20 01 	mov  1, %o0
   873f0:	03 00 00 80 	sethi  %hi(0x20000), %g1
   873f4:	80 a2 20 01 	cmp  %o0, 1
   873f8:	02 bf ff cb 	be  87324 <locate+0x4f0>
   873fc:	98 10 60 98 	or  %g1, 0x98, %o4
   87400:	10 bf fe 9f 	b  86e7c <locate+0x48>
   87404:	b4 10 20 05 	mov  5, %i2
   87408:	9e 04 c0 0f 	add  %l3, %o7, %o7
   8740c:	de 0b e0 01 	ldub  [ %o7 + 1 ], %o7
   87410:	9f 2b e0 08 	sll  %o7, 8, %o7
   87414:	10 bf ff d6 	b  8736c <locate+0x538>
   87418:	a0 13 c0 10 	or  %o7, %l0, %l0
   8741c:	80 a4 00 01 	cmp  %l0, %g1
   87420:	3a bf ff e3 	bcc,a   873ac <locate+0x578>
   87424:	ac 05 a0 01 	inc  %l6
   87428:	10 bf fe 95 	b  86e7c <locate+0x48>
   8742c:	b4 10 20 04 	mov  4, %i2
   87430:	c2 07 bf fc 	ld  [ %fp + -4 ], %g1
   87434:	b8 07 3f fe 	add  %i4, -2, %i4
   87438:	b6 06 00 1b 	add  %i0, %i3, %i3
   8743c:	b9 2f 00 01 	sll  %i4, %g1, %i4
   87440:	c2 07 bf e8 	ld  [ %fp + -24 ], %g1
   87444:	b8 07 00 1b 	add  %i4, %i3, %i4
   87448:	f8 20 40 00 	st  %i4, [ %g1 ]
   8744c:	9a 5d 00 17 	smul  %l4, %l7, %o5
   87450:	c2 07 bf e4 	ld  [ %fp + -28 ], %g1
   87454:	b4 10 20 00 	clr  %i2
   87458:	10 bf fe 89 	b  86e7c <locate+0x48>
   8745c:	da 20 40 00 	st  %o5, [ %g1 ]

00087460 <dump_range>:
   87460:	9d e3 bf a0 	save  %sp, -96, %sp
   87464:	27 00 00 80 	sethi  %hi(0x20000), %l3
   87468:	83 2e 60 02 	sll  %i1, 2, %g1
   8746c:	a8 14 e1 74 	or  %l3, 0x174, %l4
   87470:	b2 00 40 19 	add  %g1, %i1, %i1
   87474:	a0 10 20 00 	clr  %l0
   87478:	a3 2e 60 02 	sll  %i1, 2, %l1
   8747c:	a4 06 22 00 	add  %i0, 0x200, %l2
   87480:	a2 06 00 11 	add  %i0, %l1, %l1
   87484:	a6 14 e0 98 	or  %l3, 0x98, %l3
   87488:	ab 2c 20 09 	sll  %l0, 9, %l5
   8748c:	ba 10 20 00 	clr  %i5
   87490:	aa 05 40 1a 	add  %l5, %i2, %l5
   87494:	40 00 01 a5 	call  87b28 <c2_memory_byte>
   87498:	90 05 40 1d 	add  %l5, %i5, %o0
   8749c:	d0 2c 80 1d 	stb  %o0, [ %l2 + %i5 ]
   874a0:	ba 07 60 01 	inc  %i5
   874a4:	80 a7 62 00 	cmp  %i5, 0x200
   874a8:	12 bf ff fb 	bne  87494 <dump_range+0x34>
   874ac:	94 10 22 00 	mov  0x200, %o2
   874b0:	d0 04 64 2c 	ld  [ %l1 + 0x42c ], %o0
   874b4:	7f ff fe 4d 	call  86de8 <crc_update>
   874b8:	92 10 00 12 	mov  %l2, %o1
   874bc:	d0 24 64 2c 	st  %o0, [ %l1 + 0x42c ]
   874c0:	fa 04 64 20 	ld  [ %l1 + 0x420 ], %i5
   874c4:	96 10 20 01 	mov  1, %o3
   874c8:	ba 06 c0 1d 	add  %i3, %i5, %i5
   874cc:	94 10 00 12 	mov  %l2, %o2
   874d0:	ba 07 40 10 	add  %i5, %l0, %i5
   874d4:	90 10 20 01 	mov  1, %o0
   874d8:	fa 26 24 50 	st  %i5, [ %i0 + 0x450 ]
   874dc:	9f c5 00 00 	call  %l4
   874e0:	92 10 00 1d 	mov  %i5, %o1
   874e4:	80 a2 20 01 	cmp  %o0, 1
   874e8:	12 80 00 20 	bne  87568 <dump_range+0x108>
   874ec:	96 10 20 01 	mov  1, %o3
   874f0:	fa 26 24 50 	st  %i5, [ %i0 + 0x450 ]
   874f4:	94 10 00 18 	mov  %i0, %o2
   874f8:	9f c4 c0 00 	call  %l3
   874fc:	92 10 00 1d 	mov  %i5, %o1
   87500:	80 a2 20 01 	cmp  %o0, 1
   87504:	12 80 00 1b 	bne  87570 <dump_range+0x110>
   87508:	82 10 00 18 	mov  %i0, %g1
   8750c:	de 08 40 00 	ldub  [ %g1 ], %o7
   87510:	fa 08 62 00 	ldub  [ %g1 + 0x200 ], %i5
   87514:	80 a3 c0 1d 	cmp  %o7, %i5
   87518:	12 80 00 18 	bne  87578 <dump_range+0x118>
   8751c:	82 00 60 01 	inc  %g1
   87520:	80 a0 40 12 	cmp  %g1, %l2
   87524:	32 bf ff fb 	bne,a   87510 <dump_range+0xb0>
   87528:	de 08 40 00 	ldub  [ %g1 ], %o7
   8752c:	bb 2e 60 02 	sll  %i1, 2, %i5
   87530:	94 10 22 00 	mov  0x200, %o2
   87534:	ba 06 00 1d 	add  %i0, %i5, %i5
   87538:	92 10 00 18 	mov  %i0, %o1
   8753c:	7f ff fe 2b 	call  86de8 <crc_update>
   87540:	d0 07 64 30 	ld  [ %i5 + 0x430 ], %o0
   87544:	c2 07 64 28 	ld  [ %i5 + 0x428 ], %g1
   87548:	d0 27 64 30 	st  %o0, [ %i5 + 0x430 ]
   8754c:	82 00 60 01 	inc  %g1
   87550:	a0 04 20 01 	inc  %l0
   87554:	80 a7 00 10 	cmp  %i4, %l0
   87558:	12 bf ff cc 	bne  87488 <dump_range+0x28>
   8755c:	c2 27 64 28 	st  %g1, [ %i5 + 0x428 ]
   87560:	81 c7 e0 08 	ret 
   87564:	91 e8 20 00 	restore  %g0, 0, %o0
   87568:	81 c7 e0 08 	ret 
   8756c:	91 e8 20 06 	restore  %g0, 6, %o0
   87570:	81 c7 e0 08 	ret 
   87574:	91 e8 20 05 	restore  %g0, 5, %o0
   87578:	81 c7 e0 08 	ret 
   8757c:	91 e8 20 07 	restore  %g0, 7, %o0

00087580 <record>:
   87580:	9d e3 bf 48 	save  %sp, -184, %sp
   87584:	82 10 20 00 	clr  %g1
   87588:	ba 10 00 18 	mov  %i0, %i5
   8758c:	b6 06 22 00 	add  %i0, 0x200, %i3
   87590:	c0 2e c0 01 	clrb  [ %i3 + %g1 ]
   87594:	82 00 60 01 	inc  %g1
   87598:	80 a0 62 00 	cmp  %g1, 0x200
   8759c:	32 bf ff fe 	bne,a   87594 <record+0x14>
   875a0:	c0 2e c0 01 	clrb  [ %i3 + %g1 ]
   875a4:	03 10 cc 91 	sethi  %hi(0x43324400), %g1
   875a8:	82 10 60 52 	or  %g1, 0x52, %g1	! 43324452 <c2_payload_end+0x4329c492>
   875ac:	c2 27 bf ac 	st  %g1, [ %fp + -84 ]
   875b0:	03 11 50 cc 	sethi  %hi(0x45433000), %g1
   875b4:	82 10 62 00 	or  %g1, 0x200, %g1	! 45433200 <c2_payload_end+0x453ab240>
   875b8:	c2 27 bf b0 	st  %g1, [ %fp + -80 ]
   875bc:	82 10 20 02 	mov  2, %g1
   875c0:	c2 27 bf b4 	st  %g1, [ %fp + -76 ]
   875c4:	c2 07 64 54 	ld  [ %i5 + 0x454 ], %g1
   875c8:	c2 27 bf bc 	st  %g1, [ %fp + -68 ]
   875cc:	c2 07 64 50 	ld  [ %i5 + 0x450 ], %g1
   875d0:	c2 27 bf c0 	st  %g1, [ %fp + -64 ]
   875d4:	03 00 5e 00 	sethi  %hi(0x1780000), %g1
   875d8:	c2 27 bf c4 	st  %g1, [ %fp + -60 ]
   875dc:	03 00 02 00 	sethi  %hi(0x80000), %g1
   875e0:	c2 27 bf c8 	st  %g1, [ %fp + -56 ]
   875e4:	c2 07 64 28 	ld  [ %i5 + 0x428 ], %g1
   875e8:	c2 27 bf cc 	st  %g1, [ %fp + -52 ]
   875ec:	c2 07 64 2c 	ld  [ %i5 + 0x42c ], %g1
   875f0:	82 38 00 01 	xnor  %g0, %g1, %g1
   875f4:	c2 27 bf d0 	st  %g1, [ %fp + -48 ]
   875f8:	c2 07 64 30 	ld  [ %i5 + 0x430 ], %g1
   875fc:	82 38 00 01 	xnor  %g0, %g1, %g1
   87600:	c2 27 bf d4 	st  %g1, [ %fp + -44 ]
   87604:	82 10 20 01 	mov  1, %g1
   87608:	c2 27 bf d8 	st  %g1, [ %fp + -40 ]
   8760c:	03 00 00 60 	sethi  %hi(0x18000), %g1
   87610:	c2 27 bf dc 	st  %g1, [ %fp + -36 ]
   87614:	c2 07 64 3c 	ld  [ %i5 + 0x43c ], %g1
   87618:	c2 27 bf e0 	st  %g1, [ %fp + -32 ]
   8761c:	c2 07 64 40 	ld  [ %i5 + 0x440 ], %g1
   87620:	82 38 00 01 	xnor  %g0, %g1, %g1
   87624:	c2 27 bf e4 	st  %g1, [ %fp + -28 ]
   87628:	c2 07 64 44 	ld  [ %i5 + 0x444 ], %g1
   8762c:	82 38 00 01 	xnor  %g0, %g1, %g1
   87630:	c2 27 bf e8 	st  %g1, [ %fp + -24 ]
   87634:	c2 07 64 20 	ld  [ %i5 + 0x420 ], %g1
   87638:	c2 27 bf ec 	st  %g1, [ %fp + -20 ]
   8763c:	c2 07 64 34 	ld  [ %i5 + 0x434 ], %g1
   87640:	c2 27 bf f0 	st  %g1, [ %fp + -16 ]
   87644:	c2 07 64 48 	ld  [ %i5 + 0x448 ], %g1
   87648:	c2 27 bf f4 	st  %g1, [ %fp + -12 ]
   8764c:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   87650:	82 10 60 d0 	or  %g1, 0xd0, %g1	! 17ef8d0 <c2_payload_end+0x1767910>
   87654:	c2 27 bf f8 	st  %g1, [ %fp + -8 ]
   87658:	82 10 24 58 	mov  0x458, %g1
   8765c:	f2 27 bf b8 	st  %i1, [ %fp + -72 ]
   87660:	c2 27 bf fc 	st  %g1, [ %fp + -4 ]
   87664:	b2 07 bf ac 	add  %fp, -84, %i1
   87668:	82 10 00 1b 	mov  %i3, %g1
   8766c:	b8 10 00 1d 	mov  %i5, %i4
   87670:	b0 07 62 54 	add  %i5, 0x254, %i0
   87674:	f4 06 40 00 	ld  [ %i1 ], %i2
   87678:	9f 36 a0 18 	srl  %i2, 0x18, %o7
   8767c:	de 28 40 00 	stb  %o7, [ %g1 ]
   87680:	9f 36 a0 10 	srl  %i2, 0x10, %o7
   87684:	f4 28 60 03 	stb  %i2, [ %g1 + 3 ]
   87688:	de 28 60 01 	stb  %o7, [ %g1 + 1 ]
   8768c:	9f 36 a0 08 	srl  %i2, 8, %o7
   87690:	de 28 60 02 	stb  %o7, [ %g1 + 2 ]
   87694:	82 00 60 04 	add  %g1, 4, %g1
   87698:	80 a0 40 18 	cmp  %g1, %i0
   8769c:	12 bf ff f6 	bne  87674 <record+0xf4>
   876a0:	b2 06 60 04 	add  %i1, 4, %i1
   876a4:	82 07 62 80 	add  %i5, 0x280, %g1
   876a8:	b4 07 62 a0 	add  %i5, 0x2a0, %i2
   876ac:	f2 08 61 80 	ldub  [ %g1 + 0x180 ], %i1
   876b0:	f2 28 40 00 	stb  %i1, [ %g1 ]
   876b4:	82 00 60 01 	inc  %g1
   876b8:	80 a0 40 1a 	cmp  %g1, %i2
   876bc:	32 bf ff fd 	bne,a   876b0 <record+0x130>
   876c0:	f2 08 61 80 	ldub  [ %g1 + 0x180 ], %i1
   876c4:	94 10 21 fc 	mov  0x1fc, %o2
   876c8:	92 10 00 1b 	mov  %i3, %o1
   876cc:	7f ff fd c7 	call  86de8 <crc_update>
   876d0:	90 10 3f ff 	mov  -1, %o0
   876d4:	90 38 00 08 	xnor  %g0, %o0, %o0
   876d8:	f2 07 64 48 	ld  [ %i5 + 0x448 ], %i1
   876dc:	d0 27 63 fc 	st  %o0, [ %i5 + 0x3fc ]
   876e0:	f2 27 64 50 	st  %i1, [ %i5 + 0x450 ]
   876e4:	35 00 00 80 	sethi  %hi(0x20000), %i2
   876e8:	96 10 20 01 	mov  1, %o3
   876ec:	82 16 a1 74 	or  %i2, 0x174, %g1
   876f0:	94 10 00 1b 	mov  %i3, %o2
   876f4:	92 10 00 19 	mov  %i1, %o1
   876f8:	90 10 20 01 	mov  1, %o0
   876fc:	9f c0 40 00 	call  %g1
   87700:	b0 10 20 06 	mov  6, %i0
   87704:	80 a2 20 01 	cmp  %o0, 1
   87708:	12 80 00 16 	bne  87760 <record+0x1e0>
   8770c:	b4 16 a0 98 	or  %i2, 0x98, %i2
   87710:	f2 27 64 50 	st  %i1, [ %i5 + 0x450 ]
   87714:	96 10 20 01 	mov  1, %o3
   87718:	94 10 00 1d 	mov  %i5, %o2
   8771c:	92 10 00 19 	mov  %i1, %o1
   87720:	9f c6 80 00 	call  %i2
   87724:	b0 10 20 05 	mov  5, %i0
   87728:	80 a2 20 01 	cmp  %o0, 1
   8772c:	12 80 00 0d 	bne  87760 <record+0x1e0>
   87730:	01 00 00 00 	nop 
   87734:	fa 0f 00 00 	ldub  [ %i4 ], %i5
   87738:	c2 0f 22 00 	ldub  [ %i4 + 0x200 ], %g1
   8773c:	80 a7 40 01 	cmp  %i5, %g1
   87740:	12 80 00 07 	bne  8775c <record+0x1dc>
   87744:	b8 07 20 01 	inc  %i4
   87748:	80 a6 c0 1c 	cmp  %i3, %i4
   8774c:	32 bf ff fb 	bne,a   87738 <record+0x1b8>
   87750:	fa 0f 00 00 	ldub  [ %i4 ], %i5
   87754:	81 c7 e0 08 	ret 
   87758:	91 e8 20 00 	restore  %g0, 0, %o0
   8775c:	b0 10 20 07 	mov  7, %i0
   87760:	81 c7 e0 08 	ret 
   87764:	81 e8 00 00 	restore 

00087768 <c2_dump>:
   87768:	9d e3 bb 48 	save  %sp, -1208, %sp
   8776c:	82 10 3f ff 	mov  -1, %g1
   87770:	c0 27 bf f0 	clr  [ %fp + -16 ]
   87774:	c2 27 bf f8 	st  %g1, [ %fp + -8 ]
   87778:	c2 27 bf d4 	st  %g1, [ %fp + -44 ]
   8777c:	c2 27 bf d8 	st  %g1, [ %fp + -40 ]
   87780:	c2 27 bf e8 	st  %g1, [ %fp + -24 ]
   87784:	c2 27 bf ec 	st  %g1, [ %fp + -20 ]
   87788:	c0 27 bf f4 	clr  [ %fp + -12 ]
   8778c:	c0 27 bf fc 	clr  [ %fp + -4 ]
   87790:	c0 27 bf c8 	clr  [ %fp + -56 ]
   87794:	c0 27 bf cc 	clr  [ %fp + -52 ]
   87798:	c0 27 bf d0 	clr  [ %fp + -48 ]
   8779c:	c0 27 bf dc 	clr  [ %fp + -36 ]
   877a0:	c0 27 bf e0 	clr  [ %fp + -32 ]
   877a4:	c0 27 bf e4 	clr  [ %fp + -28 ]
   877a8:	03 00 5f 76 	sethi  %hi(0x17dd800), %g1
   877ac:	ba 10 60 2c 	or  %g1, 0x2c, %i5	! 17dd82c <c2_payload_end+0x175586c>
   877b0:	fa 07 40 00 	ld  [ %i5 ], %i5
   877b4:	80 a7 60 00 	cmp  %i5, 0
   877b8:	12 80 00 04 	bne  877c8 <c2_dump+0x60>
   877bc:	3b 00 5f 75 	sethi  %hi(0x17dd400), %i5
   877c0:	81 c7 e0 08 	ret 
   877c4:	91 e8 20 08 	restore  %g0, 8, %o0
   877c8:	ba 17 63 cc 	or  %i5, 0x3cc, %i5
   877cc:	fa 07 40 00 	ld  [ %i5 ], %i5
   877d0:	80 a7 60 00 	cmp  %i5, 0
   877d4:	02 bf ff fb 	be  877c0 <c2_dump+0x58>
   877d8:	82 10 61 7c 	or  %g1, 0x17c, %g1
   877dc:	c2 00 40 00 	ld  [ %g1 ], %g1
   877e0:	80 a0 60 01 	cmp  %g1, 1
   877e4:	12 bf ff f7 	bne  877c0 <c2_dump+0x58>
   877e8:	03 00 5f b8 	sethi  %hi(0x17ee000), %g1
   877ec:	ba 10 61 1c 	or  %g1, 0x11c, %i5	! 17ee11c <c2_payload_end+0x176615c>
   877f0:	fa 0f 40 00 	ldub  [ %i5 ], %i5
   877f4:	80 a7 60 00 	cmp  %i5, 0
   877f8:	12 bf ff f2 	bne  877c0 <c2_dump+0x58>
   877fc:	ba 10 61 80 	or  %g1, 0x180, %i5
   87800:	fa 07 40 00 	ld  [ %i5 ], %i5
   87804:	80 a7 7f ff 	cmp  %i5, -1
   87808:	12 bf ff ee 	bne  877c0 <c2_dump+0x58>
   8780c:	82 10 61 98 	or  %g1, 0x198, %g1
   87810:	c2 00 40 00 	ld  [ %g1 ], %g1
   87814:	80 a0 60 00 	cmp  %g1, 0
   87818:	12 bf ff ea 	bne  877c0 <c2_dump+0x58>
   8781c:	98 07 bf cc 	add  %fp, -52, %o4
   87820:	96 07 bf c8 	add  %fp, -56, %o3
   87824:	15 00 02 00 	sethi  %hi(0x80000), %o2
   87828:	13 00 02 1f 	sethi  %hi(0x87c00), %o1
   8782c:	90 07 bb a8 	add  %fp, -1112, %o0
   87830:	7f ff fd 81 	call  86e34 <locate>
   87834:	92 12 63 88 	or  %o1, 0x388, %o1
   87838:	b0 92 20 00 	orcc  %o0, 0, %i0
   8783c:	12 80 00 b9 	bne  87b20 <c2_dump+0x3b8>
   87840:	98 07 bf e0 	add  %fp, -32, %o4
   87844:	96 07 bf dc 	add  %fp, -36, %o3
   87848:	15 00 00 60 	sethi  %hi(0x18000), %o2
   8784c:	13 00 02 1f 	sethi  %hi(0x87c00), %o1
   87850:	90 07 bb a8 	add  %fp, -1112, %o0
   87854:	7f ff fd 78 	call  86e34 <locate>
   87858:	92 12 63 98 	or  %o1, 0x398, %o1
   8785c:	b0 92 20 00 	orcc  %o0, 0, %i0
   87860:	12 80 00 b0 	bne  87b20 <c2_dump+0x3b8>
   87864:	98 07 bf f4 	add  %fp, -12, %o4
   87868:	96 07 bf f0 	add  %fp, -16, %o3
   8786c:	94 10 22 00 	mov  0x200, %o2
   87870:	13 00 02 1f 	sethi  %hi(0x87c00), %o1
   87874:	90 07 bb a8 	add  %fp, -1112, %o0
   87878:	7f ff fd 6f 	call  86e34 <locate>
   8787c:	92 12 63 a8 	or  %o1, 0x3a8, %o1
   87880:	b0 92 20 00 	orcc  %o0, 0, %i0
   87884:	12 80 00 a7 	bne  87b20 <c2_dump+0x3b8>
   87888:	c2 07 bf c8 	ld  [ %fp + -56 ], %g1
   8788c:	f6 07 bf dc 	ld  [ %fp + -36 ], %i3
   87890:	f8 07 bf e0 	ld  [ %fp + -32 ], %i4
   87894:	b8 06 c0 1c 	add  %i3, %i4, %i4
   87898:	80 a0 40 1c 	cmp  %g1, %i4
   8789c:	1a 80 00 06 	bcc  878b4 <c2_dump+0x14c>
   878a0:	f4 07 bf cc 	ld  [ %fp + -52 ], %i2
   878a4:	ba 00 40 1a 	add  %g1, %i2, %i5
   878a8:	80 a6 c0 1d 	cmp  %i3, %i5
   878ac:	0a 80 00 9d 	bcs  87b20 <c2_dump+0x3b8>
   878b0:	b0 10 20 04 	mov  4, %i0
   878b4:	d2 07 bf f0 	ld  [ %fp + -16 ], %o1
   878b8:	fa 07 bf f4 	ld  [ %fp + -12 ], %i5
   878bc:	ba 02 40 1d 	add  %o1, %i5, %i5
   878c0:	80 a0 40 1d 	cmp  %g1, %i5
   878c4:	1a 80 00 07 	bcc  878e0 <c2_dump+0x178>
   878c8:	80 a2 40 1c 	cmp  %o1, %i4
   878cc:	82 00 40 1a 	add  %g1, %i2, %g1
   878d0:	80 a2 40 01 	cmp  %o1, %g1
   878d4:	0a 80 00 93 	bcs  87b20 <c2_dump+0x3b8>
   878d8:	b0 10 20 04 	mov  4, %i0
   878dc:	80 a2 40 1c 	cmp  %o1, %i4
   878e0:	1a 80 00 04 	bcc  878f0 <c2_dump+0x188>
   878e4:	80 a6 c0 1d 	cmp  %i3, %i5
   878e8:	0a 80 00 8e 	bcs  87b20 <c2_dump+0x3b8>
   878ec:	b0 10 20 04 	mov  4, %i0
   878f0:	d2 27 bf f8 	st  %o1, [ %fp + -8 ]
   878f4:	96 10 20 01 	mov  1, %o3
   878f8:	94 07 bb a8 	add  %fp, -1112, %o2
   878fc:	90 10 20 01 	mov  1, %o0
   87900:	03 00 00 80 	sethi  %hi(0x20000), %g1
   87904:	82 10 60 98 	or  %g1, 0x98, %g1	! 20098 <le32-0x66cfc>
   87908:	9f c0 40 00 	call  %g1
   8790c:	b0 10 20 05 	mov  5, %i0
   87910:	80 a2 20 01 	cmp  %o0, 1
   87914:	12 80 00 83 	bne  87b20 <c2_dump+0x3b8>
   87918:	01 00 00 00 	nop 
   8791c:	7f ff fd 31 	call  86de0 <getbe32>
   87920:	90 07 bb a8 	add  %fp, -1112, %o0
   87924:	03 10 cc 95 	sethi  %hi(0x43325400), %g1
   87928:	82 10 63 41 	or  %g1, 0x341, %g1	! 43325741 <c2_payload_end+0x4329d781>
   8792c:	80 a2 00 01 	cmp  %o0, %g1
   87930:	12 bf ff a4 	bne  877c0 <c2_dump+0x58>
   87934:	01 00 00 00 	nop 
   87938:	7f ff fd 2a 	call  86de0 <getbe32>
   8793c:	90 07 bb ac 	add  %fp, -1108, %o0
   87940:	03 12 55 0c 	sethi  %hi(0x49543000), %g1
   87944:	82 10 62 00 	or  %g1, 0x200, %g1	! 49543200 <c2_payload_end+0x494bb240>
   87948:	80 a2 00 01 	cmp  %o0, %g1
   8794c:	12 bf ff 9d 	bne  877c0 <c2_dump+0x58>
   87950:	01 00 00 00 	nop 
   87954:	7f ff fd 23 	call  86de0 <getbe32>
   87958:	90 07 bd a4 	add  %fp, -604, %o0
   8795c:	94 10 21 fc 	mov  0x1fc, %o2
   87960:	ba 10 00 08 	mov  %o0, %i5
   87964:	92 07 bb a8 	add  %fp, -1112, %o1
   87968:	7f ff fd 20 	call  86de8 <crc_update>
   8796c:	90 10 3f ff 	mov  -1, %o0
   87970:	82 38 00 08 	xnor  %g0, %o0, %g1
   87974:	80 a7 40 01 	cmp  %i5, %g1
   87978:	12 bf ff 92 	bne  877c0 <c2_dump+0x58>
   8797c:	01 00 00 00 	nop 
   87980:	7f ff fd 18 	call  86de0 <getbe32>
   87984:	90 07 bb b0 	add  %fp, -1104, %o0
   87988:	80 a2 20 02 	cmp  %o0, 2
   8798c:	12 bf ff 8d 	bne  877c0 <c2_dump+0x58>
   87990:	01 00 00 00 	nop 
   87994:	7f ff fd 13 	call  86de0 <getbe32>
   87998:	90 07 bb b4 	add  %fp, -1100, %o0
   8799c:	80 a2 20 01 	cmp  %o0, 1
   879a0:	12 bf ff 88 	bne  877c0 <c2_dump+0x58>
   879a4:	01 00 00 00 	nop 
   879a8:	7f ff fd 0e 	call  86de0 <getbe32>
   879ac:	90 07 bb b8 	add  %fp, -1096, %o0
   879b0:	03 00 5e 00 	sethi  %hi(0x1780000), %g1
   879b4:	80 a2 00 01 	cmp  %o0, %g1
   879b8:	12 bf ff 82 	bne  877c0 <c2_dump+0x58>
   879bc:	01 00 00 00 	nop 
   879c0:	7f ff fd 08 	call  86de0 <getbe32>
   879c4:	90 07 bb bc 	add  %fp, -1092, %o0
   879c8:	03 00 02 00 	sethi  %hi(0x80000), %g1
   879cc:	80 a2 00 01 	cmp  %o0, %g1
   879d0:	12 bf ff 7c 	bne  877c0 <c2_dump+0x58>
   879d4:	01 00 00 00 	nop 
   879d8:	7f ff fd 02 	call  86de0 <getbe32>
   879dc:	90 07 bb c0 	add  %fp, -1088, %o0
   879e0:	80 a2 20 01 	cmp  %o0, 1
   879e4:	12 bf ff 77 	bne  877c0 <c2_dump+0x58>
   879e8:	01 00 00 00 	nop 
   879ec:	7f ff fc fd 	call  86de0 <getbe32>
   879f0:	90 07 bb c4 	add  %fp, -1084, %o0
   879f4:	03 00 00 60 	sethi  %hi(0x18000), %g1
   879f8:	80 a2 00 01 	cmp  %o0, %g1
   879fc:	12 bf ff 71 	bne  877c0 <c2_dump+0x58>
   87a00:	82 07 bb a8 	add  %fp, -1112, %g1
   87a04:	ba 07 bb c8 	add  %fp, -1080, %i5
   87a08:	f8 08 60 80 	ldub  [ %g1 + 0x80 ], %i4
   87a0c:	f8 28 64 00 	stb  %i4, [ %g1 + 0x400 ]
   87a10:	82 00 60 01 	inc  %g1
   87a14:	80 a7 40 01 	cmp  %i5, %g1
   87a18:	32 bf ff fd 	bne,a   87a0c <c2_dump+0x2a4>
   87a1c:	f8 08 60 80 	ldub  [ %g1 + 0x80 ], %i4
   87a20:	82 10 20 01 	mov  1, %g1
   87a24:	92 10 20 01 	mov  1, %o1
   87a28:	c2 27 bf fc 	st  %g1, [ %fp + -4 ]
   87a2c:	7f ff fe d5 	call  87580 <record>
   87a30:	90 07 bb a8 	add  %fp, -1112, %o0
   87a34:	b0 92 20 00 	orcc  %o0, 0, %i0
   87a38:	12 80 00 3a 	bne  87b20 <c2_dump+0x3b8>
   87a3c:	98 10 24 00 	mov  0x400, %o4
   87a40:	96 10 20 00 	clr  %o3
   87a44:	15 00 5e 00 	sethi  %hi(0x1780000), %o2
   87a48:	92 10 20 00 	clr  %o1
   87a4c:	7f ff fe 85 	call  87460 <dump_range>
   87a50:	90 07 bb a8 	add  %fp, -1112, %o0
   87a54:	ba 92 20 00 	orcc  %o0, 0, %i5
   87a58:	12 80 00 2d 	bne  87b0c <c2_dump+0x3a4>
   87a5c:	92 10 00 1d 	mov  %i5, %o1
   87a60:	82 10 20 02 	mov  2, %g1
   87a64:	98 10 20 80 	mov  0x80, %o4
   87a68:	c2 27 bf fc 	st  %g1, [ %fp + -4 ]
   87a6c:	96 10 20 00 	clr  %o3
   87a70:	94 10 20 00 	clr  %o2
   87a74:	92 10 20 01 	mov  1, %o1
   87a78:	7f ff fe 7a 	call  87460 <dump_range>
   87a7c:	90 07 bb a8 	add  %fp, -1112, %o0
   87a80:	ba 92 20 00 	orcc  %o0, 0, %i5
   87a84:	12 80 00 22 	bne  87b0c <c2_dump+0x3a4>
   87a88:	92 10 00 1d 	mov  %i5, %o1
   87a8c:	82 10 20 03 	mov  3, %g1
   87a90:	98 10 20 40 	mov  0x40, %o4
   87a94:	c2 27 bf fc 	st  %g1, [ %fp + -4 ]
   87a98:	96 10 20 80 	mov  0x80, %o3
   87a9c:	15 00 03 e0 	sethi  %hi(0xf8000), %o2
   87aa0:	92 10 20 01 	mov  1, %o1
   87aa4:	7f ff fe 6f 	call  87460 <dump_range>
   87aa8:	90 07 bb a8 	add  %fp, -1112, %o0
   87aac:	ba 92 20 00 	orcc  %o0, 0, %i5
   87ab0:	12 80 00 17 	bne  87b0c <c2_dump+0x3a4>
   87ab4:	92 10 00 1d 	mov  %i5, %o1
   87ab8:	c2 07 bf d0 	ld  [ %fp + -48 ], %g1
   87abc:	80 a0 64 00 	cmp  %g1, 0x400
   87ac0:	32 80 00 12 	bne,a   87b08 <c2_dump+0x3a0>
   87ac4:	ba 10 20 07 	mov  7, %i5
   87ac8:	c2 07 bf e4 	ld  [ %fp + -28 ], %g1
   87acc:	80 a0 60 c0 	cmp  %g1, 0xc0
   87ad0:	32 80 00 0e 	bne,a   87b08 <c2_dump+0x3a0>
   87ad4:	ba 10 20 07 	mov  7, %i5
   87ad8:	f8 07 bf d4 	ld  [ %fp + -44 ], %i4
   87adc:	c2 07 bf d8 	ld  [ %fp + -40 ], %g1
   87ae0:	80 a7 00 01 	cmp  %i4, %g1
   87ae4:	32 80 00 09 	bne,a   87b08 <c2_dump+0x3a0>
   87ae8:	ba 10 20 07 	mov  7, %i5
   87aec:	f8 07 bf e8 	ld  [ %fp + -24 ], %i4
   87af0:	c2 07 bf ec 	ld  [ %fp + -20 ], %g1
   87af4:	80 a7 00 01 	cmp  %i4, %g1
   87af8:	32 80 00 04 	bne,a   87b08 <c2_dump+0x3a0>
   87afc:	ba 10 20 07 	mov  7, %i5
   87b00:	82 10 20 04 	mov  4, %g1
   87b04:	c2 27 bf fc 	st  %g1, [ %fp + -4 ]
   87b08:	92 10 00 1d 	mov  %i5, %o1
   87b0c:	7f ff fe 9d 	call  87580 <record>
   87b10:	90 07 bb a8 	add  %fp, -1112, %o0
   87b14:	b0 92 20 00 	orcc  %o0, 0, %i0
   87b18:	22 80 00 02 	be,a   87b20 <c2_dump+0x3b8>
   87b1c:	b0 10 00 1d 	mov  %i5, %i0
   87b20:	81 c7 e0 08 	ret 
   87b24:	81 e8 00 00 	restore 

00087b28 <c2_memory_byte>:
   87b28:	d0 0a 00 00 	ldub  [ %o0 ], %o0
   87b2c:	81 c3 e0 08 	retl 
   87b30:	90 0a 20 ff 	and  %o0, 0xff, %o0

00087b34 <c2_signal>:
   87b34:	9d e3 bf a0 	save  %sp, -96, %sp
   87b38:	80 a6 20 01 	cmp  %i0, 1
   87b3c:	02 80 00 06 	be  87b54 <c2_signal+0x20>
   87b40:	90 10 20 0a 	mov  0xa, %o0
   87b44:	80 a6 20 00 	cmp  %i0, 0
   87b48:	02 80 00 03 	be  87b54 <c2_signal+0x20>
   87b4c:	90 10 20 02 	mov  2, %o0
   87b50:	90 10 20 0e 	mov  0xe, %o0
   87b54:	91 2a 20 10 	sll  %o0, 0x10, %o0
   87b58:	03 00 00 a6 	sethi  %hi(0x29800), %g1
   87b5c:	82 10 61 18 	or  %g1, 0x118, %g1	! 29918 <le32-0x5d47c>
   87b60:	9f c0 40 00 	call  %g1
   87b64:	91 32 20 10 	srl  %o0, 0x10, %o0
   87b68:	80 a6 20 01 	cmp  %i0, 1
   87b6c:	02 80 00 12 	be  87bb4 <c2_signal+0x80>
   87b70:	80 a6 20 00 	cmp  %i0, 0
   87b74:	02 80 00 03 	be  87b80 <c2_signal+0x4c>
   87b78:	b4 10 20 02 	mov  2, %i2
   87b7c:	b4 10 20 05 	mov  5, %i2
   87b80:	37 00 00 a6 	sethi  %hi(0x29800), %i3
   87b84:	39 00 02 39 	sethi  %hi(0x8e400), %i4
   87b88:	ba 10 20 00 	clr  %i5
   87b8c:	b6 16 e1 18 	or  %i3, 0x118, %i3
   87b90:	b8 17 22 2c 	or  %i4, 0x22c, %i4
   87b94:	9f c6 c0 00 	call  %i3
   87b98:	90 10 20 04 	mov  4, %o0
   87b9c:	9f c7 00 00 	call  %i4
   87ba0:	90 10 20 fa 	mov  0xfa, %o0
   87ba4:	ba 07 60 01 	inc  %i5
   87ba8:	80 a6 80 1d 	cmp  %i2, %i5
   87bac:	12 bf ff fa 	bne  87b94 <c2_signal+0x60>
   87bb0:	01 00 00 00 	nop 
   87bb4:	81 c7 e0 08 	ret 
   87bb8:	81 e8 00 00 	restore 

00087bbc <c2_metadata>:
   87bbc:	9d e3 bf 98 	save  %sp, -104, %sp
   87bc0:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   87bc4:	82 10 60 d0 	or  %g1, 0xd0, %g1	! 17ef8d0 <c2_payload_end+0x1767910>
   87bc8:	c2 00 40 00 	ld  [ %g1 ], %g1
   87bcc:	82 08 60 05 	and  %g1, 5, %g1
   87bd0:	80 a0 60 01 	cmp  %g1, 1
   87bd4:	12 80 00 14 	bne  87c24 <c2_metadata+0x68>
   87bd8:	b8 10 20 00 	clr  %i4
   87bdc:	03 00 00 9c 	sethi  %hi(0x27000), %g1
   87be0:	82 10 61 fc 	or  %g1, 0x1fc, %g1	! 271fc <le32-0x5fb98>
   87be4:	9f c0 40 00 	call  %g1
   87be8:	01 00 00 00 	nop 
   87bec:	03 00 5f 87 	sethi  %hi(0x17e1c00), %g1
   87bf0:	82 10 60 c4 	or  %g1, 0xc4, %g1	! 17e1cc4 <c2_payload_end+0x1759d04>
   87bf4:	c2 00 40 00 	ld  [ %g1 ], %g1
   87bf8:	80 a0 60 00 	cmp  %g1, 0
   87bfc:	12 80 00 0a 	bne  87c24 <c2_metadata+0x68>
   87c00:	ba 10 00 08 	mov  %o0, %i5
   87c04:	80 a2 20 03 	cmp  %o0, 3
   87c08:	18 80 00 20 	bgu  87c88 <c2_metadata+0xcc>
   87c0c:	b2 07 bf f8 	add  %fp, -8, %i1
   87c10:	b8 10 20 00 	clr  %i4
   87c14:	03 00 01 13 	sethi  %hi(0x44c00), %g1
   87c18:	82 10 63 24 	or  %g1, 0x324, %g1	! 44f24 <le32-0x41e70>
   87c1c:	9f c0 40 00 	call  %g1
   87c20:	90 10 20 00 	clr  %o0
   87c24:	03 00 03 45 	sethi  %hi(0xd1400), %g1
   87c28:	82 10 61 9c 	or  %g1, 0x19c, %g1	! d159c <c2_payload_end+0x495dc>
   87c2c:	9f c0 40 00 	call  %g1
   87c30:	90 10 00 18 	mov  %i0, %o0
   87c34:	80 a7 20 00 	cmp  %i4, 0
   87c38:	02 80 00 12 	be  87c80 <c2_metadata+0xc4>
   87c3c:	b0 10 00 08 	mov  %o0, %i0
   87c40:	03 00 5f 8c 	sethi  %hi(0x17e3000), %g1
   87c44:	ba 10 60 3d 	or  %g1, 0x3d, %i5	! 17e303d <c2_payload_end+0x175b07d>
   87c48:	fa 0f 40 00 	ldub  [ %i5 ], %i5
   87c4c:	80 a7 60 ff 	cmp  %i5, 0xff
   87c50:	02 80 00 0c 	be  87c80 <c2_metadata+0xc4>
   87c54:	82 10 60 60 	or  %g1, 0x60, %g1
   87c58:	c2 10 40 00 	lduh  [ %g1 ], %g1
   87c5c:	83 28 60 10 	sll  %g1, 0x10, %g1
   87c60:	83 30 60 10 	srl  %g1, 0x10, %g1
   87c64:	80 a0 60 04 	cmp  %g1, 4
   87c68:	02 80 00 06 	be  87c80 <c2_metadata+0xc4>
   87c6c:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   87c70:	82 10 60 d0 	or  %g1, 0xd0, %g1	! 17ef8d0 <c2_payload_end+0x1767910>
   87c74:	fa 00 40 00 	ld  [ %g1 ], %i5
   87c78:	ba 17 60 02 	or  %i5, 2, %i5
   87c7c:	fa 20 40 00 	st  %i5, [ %g1 ]
   87c80:	81 c7 e0 08 	ret 
   87c84:	81 e8 00 00 	restore 
   87c88:	21 00 00 97 	sethi  %hi(0x25c00), %l0
   87c8c:	92 10 20 02 	mov  2, %o1
   87c90:	a0 14 20 40 	or  %l0, 0x40, %l0
   87c94:	9f c4 00 00 	call  %l0
   87c98:	90 10 00 19 	mov  %i1, %o0
   87c9c:	b6 92 20 00 	orcc  %o0, 0, %i3
   87ca0:	12 bf ff dc 	bne  87c10 <c2_metadata+0x54>
   87ca4:	c2 0f bf f8 	ldub  [ %fp + -8 ], %g1
   87ca8:	80 a0 60 ff 	cmp  %g1, 0xff
   87cac:	12 bf ff da 	bne  87c14 <c2_metadata+0x58>
   87cb0:	b8 10 20 00 	clr  %i4
   87cb4:	c2 0f bf f9 	ldub  [ %fp + -7 ], %g1
   87cb8:	80 a0 60 d8 	cmp  %g1, 0xd8
   87cbc:	12 bf ff d7 	bne  87c18 <c2_metadata+0x5c>
   87cc0:	03 00 01 13 	sethi  %hi(0x44c00), %g1
   87cc4:	a8 07 7f fe 	add  %i5, -2, %l4
   87cc8:	80 a5 20 03 	cmp  %l4, 3
   87ccc:	08 bf ff d2 	bleu  87c14 <c2_metadata+0x58>
   87cd0:	23 00 00 3f 	sethi  %hi(0xfc00), %l1
   87cd4:	25 00 00 99 	sethi  %hi(0x26400), %l2
   87cd8:	a6 14 63 fe 	or  %l1, 0x3fe, %l3
   87cdc:	b8 10 20 02 	mov  2, %i4
   87ce0:	a4 14 a3 00 	or  %l2, 0x300, %l2
   87ce4:	a2 14 63 fc 	or  %l1, 0x3fc, %l1
   87ce8:	92 10 20 04 	mov  4, %o1
   87cec:	9f c4 00 00 	call  %l0
   87cf0:	90 10 00 19 	mov  %i1, %o0
   87cf4:	80 a2 20 00 	cmp  %o0, 0
   87cf8:	12 bf ff c6 	bne  87c10 <c2_metadata+0x54>
   87cfc:	c2 0f bf f8 	ldub  [ %fp + -8 ], %g1
   87d00:	80 a0 60 ff 	cmp  %g1, 0xff
   87d04:	12 bf ff c3 	bne  87c10 <c2_metadata+0x54>
   87d08:	f4 0f bf f9 	ldub  [ %fp + -7 ], %i2
   87d0c:	82 06 a0 30 	add  %i2, 0x30, %g1
   87d10:	82 08 60 ff 	and  %g1, 0xff, %g1
   87d14:	80 a0 60 0a 	cmp  %g1, 0xa
   87d18:	08 bf ff be 	bleu  87c10 <c2_metadata+0x54>
   87d1c:	b4 0e a0 ff 	and  %i2, 0xff, %i2
   87d20:	80 a6 a0 ff 	cmp  %i2, 0xff
   87d24:	02 bf ff bb 	be  87c10 <c2_metadata+0x54>
   87d28:	80 a6 a0 01 	cmp  %i2, 1
   87d2c:	08 bf ff b9 	bleu  87c10 <c2_metadata+0x54>
   87d30:	d0 17 bf fa 	lduh  [ %fp + -6 ], %o0
   87d34:	80 a2 20 01 	cmp  %o0, 1
   87d38:	08 bf ff b6 	bleu  87c10 <c2_metadata+0x54>
   87d3c:	a8 05 3f fe 	add  %l4, -2, %l4
   87d40:	80 a2 00 14 	cmp  %o0, %l4
   87d44:	18 bf ff b3 	bgu  87c10 <c2_metadata+0x54>
   87d48:	9e 24 c0 1c 	sub  %l3, %i4, %o7
   87d4c:	80 a2 00 0f 	cmp  %o0, %o7
   87d50:	18 bf ff b0 	bgu  87c10 <c2_metadata+0x54>
   87d54:	9e 02 20 02 	add  %o0, 2, %o7
   87d58:	80 a2 20 0a 	cmp  %o0, 0xa
   87d5c:	12 80 00 25 	bne  87df0 <c2_metadata+0x234>
   87d60:	b8 07 00 0f 	add  %i4, %o7, %i4
   87d64:	80 a6 a0 ef 	cmp  %i2, 0xef
   87d68:	12 80 00 23 	bne  87df4 <c2_metadata+0x238>
   87d6c:	80 a2 20 02 	cmp  %o0, 2
   87d70:	92 10 20 08 	mov  8, %o1
   87d74:	03 00 00 97 	sethi  %hi(0x25c00), %g1
   87d78:	82 10 60 40 	or  %g1, 0x40, %g1	! 25c40 <le32-0x61154>
   87d7c:	9f c0 40 00 	call  %g1
   87d80:	90 10 00 19 	mov  %i1, %o0
   87d84:	80 a2 20 00 	cmp  %o0, 0
   87d88:	12 bf ff a2 	bne  87c10 <c2_metadata+0x54>
   87d8c:	03 00 02 1f 	sethi  %hi(0x87c00), %g1
   87d90:	82 10 63 b8 	or  %g1, 0x3b8, %g1	! 87fb8 <magic.0>
   87d94:	de 0e 40 08 	ldub  [ %i1 + %o0 ], %o7
   87d98:	f4 08 40 08 	ldub  [ %g1 + %o0 ], %i2
   87d9c:	80 a3 c0 1a 	cmp  %o7, %i2
   87da0:	22 80 00 0f 	be,a   87ddc <c2_metadata+0x220>
   87da4:	90 02 20 01 	inc  %o0
   87da8:	80 a7 40 1c 	cmp  %i5, %i4
   87dac:	0a bf ff 99 	bcs  87c10 <c2_metadata+0x54>
   87db0:	b6 06 e0 01 	inc  %i3
   87db4:	80 a6 e0 40 	cmp  %i3, 0x40
   87db8:	02 bf ff 96 	be  87c10 <c2_metadata+0x54>
   87dbc:	80 a4 40 1c 	cmp  %l1, %i4
   87dc0:	0a bf ff 94 	bcs  87c10 <c2_metadata+0x54>
   87dc4:	a8 27 40 1c 	sub  %i5, %i4, %l4
   87dc8:	80 a5 20 03 	cmp  %l4, 3
   87dcc:	18 bf ff c8 	bgu  87cec <c2_metadata+0x130>
   87dd0:	92 10 20 04 	mov  4, %o1
   87dd4:	10 bf ff 90 	b  87c14 <c2_metadata+0x58>
   87dd8:	b8 10 20 00 	clr  %i4
   87ddc:	80 a2 20 08 	cmp  %o0, 8
   87de0:	32 bf ff ee 	bne,a   87d98 <c2_metadata+0x1dc>
   87de4:	de 0e 40 08 	ldub  [ %i1 + %o0 ], %o7
   87de8:	10 bf ff 8b 	b  87c14 <c2_metadata+0x58>
   87dec:	b8 10 20 01 	mov  1, %i4
   87df0:	80 a2 20 02 	cmp  %o0, 2
   87df4:	02 bf ff ee 	be  87dac <c2_metadata+0x1f0>
   87df8:	80 a7 40 1c 	cmp  %i5, %i4
   87dfc:	9f c4 80 00 	call  %l2
   87e00:	90 02 3f fe 	add  %o0, -2, %o0
   87e04:	80 a2 20 00 	cmp  %o0, 0
   87e08:	02 bf ff e9 	be  87dac <c2_metadata+0x1f0>
   87e0c:	80 a7 40 1c 	cmp  %i5, %i4
   87e10:	10 bf ff 81 	b  87c14 <c2_metadata+0x58>
   87e14:	b8 10 20 00 	clr  %i4

00087e18 <c2_playback_close>:
   87e18:	9d e3 bf a0 	save  %sp, -96, %sp
   87e1c:	03 00 01 22 	sethi  %hi(0x48800), %g1
   87e20:	82 10 63 94 	or  %g1, 0x394, %g1	! 48b94 <le32-0x3e200>
   87e24:	9f c0 40 00 	call  %g1
   87e28:	90 10 00 18 	mov  %i0, %o0
   87e2c:	ba 10 00 18 	mov  %i0, %i5
   87e30:	80 a7 60 24 	cmp  %i5, 0x24
   87e34:	12 80 00 24 	bne  87ec4 <c2_playback_close+0xac>
   87e38:	b0 10 00 08 	mov  %o0, %i0
   87e3c:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   87e40:	82 10 60 d0 	or  %g1, 0xd0, %g1	! 17ef8d0 <c2_payload_end+0x1767910>
   87e44:	fa 00 40 00 	ld  [ %g1 ], %i5
   87e48:	ba 0f 60 06 	and  %i5, 6, %i5
   87e4c:	80 a7 60 02 	cmp  %i5, 2
   87e50:	12 80 00 1d 	bne  87ec4 <c2_playback_close+0xac>
   87e54:	01 00 00 00 	nop 
   87e58:	fa 00 40 00 	ld  [ %g1 ], %i5
   87e5c:	ba 0f 7f fd 	and  %i5, -3, %i5
   87e60:	fa 20 40 00 	st  %i5, [ %g1 ]
   87e64:	3b 00 5f 8c 	sethi  %hi(0x17e3000), %i5
   87e68:	b8 17 60 3d 	or  %i5, 0x3d, %i4	! 17e303d <c2_payload_end+0x175b07d>
   87e6c:	f8 0f 00 00 	ldub  [ %i4 ], %i4
   87e70:	80 a7 20 ee 	cmp  %i4, 0xee
   87e74:	02 80 00 14 	be  87ec4 <c2_playback_close+0xac>
   87e78:	80 a7 20 ff 	cmp  %i4, 0xff
   87e7c:	02 80 00 12 	be  87ec4 <c2_playback_close+0xac>
   87e80:	ba 17 60 60 	or  %i5, 0x60, %i5
   87e84:	fa 17 40 00 	lduh  [ %i5 ], %i5
   87e88:	bb 2f 60 10 	sll  %i5, 0x10, %i5
   87e8c:	bb 37 60 10 	srl  %i5, 0x10, %i5
   87e90:	80 a7 60 04 	cmp  %i5, 4
   87e94:	02 80 00 0c 	be  87ec4 <c2_playback_close+0xac>
   87e98:	01 00 00 00 	nop 
   87e9c:	fa 00 40 00 	ld  [ %g1 ], %i5
   87ea0:	90 10 20 01 	mov  1, %o0
   87ea4:	ba 17 60 04 	or  %i5, 4, %i5
   87ea8:	fa 20 40 00 	st  %i5, [ %g1 ]
   87eac:	7f ff ff 22 	call  87b34 <c2_signal>
   87eb0:	01 00 00 00 	nop 
   87eb4:	7f ff fe 2d 	call  87768 <c2_dump>
   87eb8:	01 00 00 00 	nop 
   87ebc:	7f ff ff 1e 	call  87b34 <c2_signal>
   87ec0:	01 00 00 00 	nop 
   87ec4:	81 c7 e0 08 	ret 
   87ec8:	81 e8 00 00 	restore 

00087ecc <c2_playback_open>:
   87ecc:	9c 23 a0 60 	sub  %sp, 0x60, %sp
   87ed0:	de 23 a0 5c 	st  %o7, [ %sp + 0x5c ]
   87ed4:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   87ed8:	82 10 60 d0 	or  %g1, 0xd0, %g1	! 17ef8d0 <c2_payload_end+0x1767910>
   87edc:	d6 00 40 00 	ld  [ %g1 ], %o3
   87ee0:	96 2a e0 03 	andn  %o3, 3, %o3
   87ee4:	d6 20 40 00 	st  %o3, [ %g1 ]
   87ee8:	80 8a e0 04 	btst  4, %o3
   87eec:	12 80 00 19 	bne  87f50 <c2_playback_open+0x84>
   87ef0:	01 00 00 00 	nop 
   87ef4:	80 a2 20 24 	cmp  %o0, 0x24
   87ef8:	12 80 00 16 	bne  87f50 <c2_playback_open+0x84>
   87efc:	01 00 00 00 	nop 
   87f00:	19 00 5f 76 	sethi  %hi(0x17dd800), %o4
   87f04:	98 13 20 2c 	or  %o4, 0x2c, %o4	! 17dd82c <c2_payload_end+0x175586c>
   87f08:	da 03 00 00 	ld  [ %o4 ], %o5
   87f0c:	80 93 40 00 	tst  %o5
   87f10:	02 80 00 10 	be  87f50 <c2_playback_open+0x84>
   87f14:	01 00 00 00 	nop 
   87f18:	19 00 5f 75 	sethi  %hi(0x17dd400), %o4
   87f1c:	98 13 23 cc 	or  %o4, 0x3cc, %o4	! 17dd7cc <c2_payload_end+0x175580c>
   87f20:	da 03 00 00 	ld  [ %o4 ], %o5
   87f24:	80 93 40 00 	tst  %o5
   87f28:	02 80 00 0a 	be  87f50 <c2_playback_open+0x84>
   87f2c:	01 00 00 00 	nop 
   87f30:	19 00 5f 76 	sethi  %hi(0x17dd800), %o4
   87f34:	98 13 21 7c 	or  %o4, 0x17c, %o4	! 17dd97c <c2_payload_end+0x17559bc>
   87f38:	da 03 00 00 	ld  [ %o4 ], %o5
   87f3c:	80 a3 60 01 	cmp  %o5, 1
   87f40:	12 80 00 04 	bne  87f50 <c2_playback_open+0x84>
   87f44:	01 00 00 00 	nop 
   87f48:	96 12 e0 01 	or  %o3, 1, %o3
   87f4c:	d6 20 40 00 	st  %o3, [ %g1 ]
   87f50:	7f fe ff 69 	call  47cf4 <le32-0x3f0a0>
   87f54:	01 00 00 00 	nop 
   87f58:	03 00 5f be 	sethi  %hi(0x17ef800), %g1
   87f5c:	82 10 60 d0 	or  %g1, 0xd0, %g1	! 17ef8d0 <c2_payload_end+0x1767910>
   87f60:	d6 00 40 00 	ld  [ %g1 ], %o3
   87f64:	96 2a e0 01 	andn  %o3, 1, %o3
   87f68:	80 92 00 00 	tst  %o0
   87f6c:	12 80 00 03 	bne  87f78 <c2_playback_open+0xac>
   87f70:	01 00 00 00 	nop 
   87f74:	96 2a e0 02 	andn  %o3, 2, %o3
   87f78:	d6 20 40 00 	st  %o3, [ %g1 ]
   87f7c:	de 03 a0 5c 	ld  [ %sp + 0x5c ], %o7
   87f80:	81 c3 e0 08 	retl 
   87f84:	9c 03 a0 60 	add  %sp, 0x60, %sp
