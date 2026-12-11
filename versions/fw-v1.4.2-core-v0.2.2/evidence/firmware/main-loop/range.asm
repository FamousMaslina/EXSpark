
D:\Tudi\Proiecte\c2proj\c2-exspark-loader\work-v0.2.1\main-loop\range.bin:     file format binary


Disassembly of section .data:

0009ad00 <.data>:
   9ad00:	a0 10 20 00 	clr  %l0
   9ad04:	10 80 00 0e 	b  0x9ad3c
   9ad08:	01 00 00 00 	nop 
   9ad0c:	05 00 5f be 	sethi  %hi(0x17ef800), %g2
   9ad10:	d8 00 a0 b0 	ld  [ %g2 + 0xb0 ], %o4	! 0x17ef8b0
   9ad14:	80 a3 00 00 	cmp  %o4, %g0
   9ad18:	12 80 00 10 	bne  0x9ad58
   9ad1c:	01 00 00 00 	nop 
   9ad20:	05 00 5f c1 	sethi  %hi(0x17f0400), %g2
   9ad24:	d6 08 a3 c8 	ldub  [ %g2 + 0x3c8 ], %o3	! 0x17f07c8
   9ad28:	80 a2 e0 01 	cmp  %o3, 1
   9ad2c:	12 80 00 10 	bne  0x9ad6c
   9ad30:	01 00 00 00 	nop 
   9ad34:	10 80 00 09 	b  0x9ad58
   9ad38:	01 00 00 00 	nop 
   9ad3c:	05 00 5f c1 	sethi  %hi(0x17f0400), %g2
   9ad40:	d4 50 a3 18 	ldsh  [ %g2 + 0x318 ], %o2	! 0x17f0718
   9ad44:	80 a2 80 00 	cmp  %o2, %g0
   9ad48:	02 bf ff f1 	be  0x9ad0c
   9ad4c:	01 00 00 00 	nop 
   9ad50:	10 80 00 2a 	b  0x9adf8
   9ad54:	01 00 00 00 	nop 
   9ad58:	90 10 20 01 	mov  1, %o0	! 0x1
   9ad5c:	40 00 0b 3e 	call  0x9da54
   9ad60:	01 00 00 00 	nop 
   9ad64:	10 bf ff f6 	b  0x9ad3c
   9ad68:	01 00 00 00 	nop 
   9ad6c:	05 00 5f c1 	sethi  %hi(0x17f0400), %g2
   9ad70:	d2 08 a3 8b 	ldub  [ %g2 + 0x38b ], %o1	! 0x17f078b
   9ad74:	80 a2 60 01 	cmp  %o1, 1
   9ad78:	12 80 00 04 	bne  0x9ad88
   9ad7c:	01 00 00 00 	nop 
   9ad80:	40 00 04 82 	call  0x9bf88
   9ad84:	01 00 00 00 	nop 
   9ad88:	05 00 5f c1 	sethi  %hi(0x17f0400), %g2
   9ad8c:	d0 08 a3 8c 	ldub  [ %g2 + 0x38c ], %o0	! 0x17f078c
   9ad90:	80 a2 00 00 	cmp  %o0, %g0
   9ad94:	12 80 00 11 	bne  0x9add8
   9ad98:	01 00 00 00 	nop 
   9ad9c:	05 00 5f c1 	sethi  %hi(0x17f0400), %g2
   9ada0:	da 08 a3 8b 	ldub  [ %g2 + 0x38b ], %o5	! 0x17f078b
   9ada4:	80 a3 40 00 	cmp  %o5, %g0
   9ada8:	12 80 00 0c 	bne  0x9add8
   9adac:	01 00 00 00 	nop 
   9adb0:	05 00 5f c1 	sethi  %hi(0x17f0400), %g2
   9adb4:	d8 08 a3 ff 	ldub  [ %g2 + 0x3ff ], %o4	! 0x17f07ff
   9adb8:	80 a3 00 00 	cmp  %o4, %g0
   9adbc:	12 80 00 07 	bne  0x9add8
   9adc0:	01 00 00 00 	nop 
   9adc4:	05 00 5f c2 	sethi  %hi(0x17f0800), %g2
   9adc8:	d6 08 a0 1a 	ldub  [ %g2 + 0x1a ], %o3	! 0x17f081a
   9adcc:	80 a2 c0 00 	cmp  %o3, %g0
   9add0:	02 80 00 04 	be  0x9ade0
   9add4:	01 00 00 00 	nop 
   9add8:	40 00 05 58 	call  0x9c338
   9addc:	01 00 00 00 	nop 
   9ade0:	7f ff c9 8c 	call  0x8d410
   9ade4:	01 00 00 00 	nop 
   9ade8:	40 00 06 44 	call  0x9c6f8
   9adec:	01 00 00 00 	nop 
   9adf0:	10 bf ff d3 	b  0x9ad3c
   9adf4:	01 00 00 00 	nop 
   9adf8:	90 07 bf f0 	add  %fp, -16, %o0
   9adfc:	7f fe 39 5b 	call  0x29368
   9ae00:	01 00 00 00 	nop 
   9ae04:	94 10 00 08 	mov  %o0, %o2
   9ae08:	80 a2 80 00 	cmp  %o2, %g0
   9ae0c:	02 bf ff bd 	be  0x9ad00
   9ae10:	01 00 00 00 	nop 
