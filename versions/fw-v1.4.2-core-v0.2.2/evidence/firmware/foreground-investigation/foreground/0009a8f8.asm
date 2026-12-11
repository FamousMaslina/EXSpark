0009a8f8  d80fbff2  ldub [%fp+-0xe],%o4
0009a8fc  d82fbfea  stb %o4,[%fp+-0x16]
0009a900  d60fbff3  ldub [%fp+-0xd],%o3
0009a904  d62fbfeb  stb %o3,[%fp+-0x15]
0009a908  05002806  sethi %hi(0xa01800),%g2
0009a90c  d400a1b0  lduw [%g2+0x1b0],%o2
0009a910  940aa080  and %o2,0x80,%o2
0009a914  80a28000  cmp %o2,%g0
0009a918  12800006  bne 0x0009a930
0009a91c  01000000  _nop
0009a920  29005f76  sethi %hi(0x17dd800),%l4
0009a924  c0252024  stw %g0,[%l4+0x24]
0009a928  10800005  ba 0x0009a93c
0009a92c  01000000  _nop
0009a930  29005f76  sethi %hi(0x17dd800),%l4
0009a934  84102001  mov 0x1,%g2
0009a938  c4252024  stw %g2,[%l4+0x24]
0009a93c  05002802  sethi %hi(0xa00800),%g2
0009a940  d200a1b0  lduw [%g2+0x1b0],%o1
0009a944  92126010  or %o1,0x10,%o1
0009a948  29002802  sethi %hi(0xa00800),%l4
0009a94c  d22521b0  stw %o1,[%l4+0x1b0]
0009a950  05002802  sethi %hi(0xa00800),%g2
0009a954  d000a1b0  lduw [%g2+0x1b0],%o0
0009a958  2900003f  sethi %hi(0xfc00),%l4
0009a95c  a81523ef  or %l4,0x3ef,%l4
0009a960  900a0014  and %o0,%l4,%o0
0009a964  29002802  sethi %hi(0xa00800),%l4
0009a968  d02521b0  stw %o0,[%l4+0x1b0]
0009a96c  90102004  mov 0x4,%o0
0009a970  7ffe45bd  call 0x0002c064
0009a974  01000000  _nop
0009a978  9e100008  mov %o0,%o7
0009a97c  29005f8e  sethi %hi(0x17e3800),%l4
0009a980  de2523bc  stw %o7,[%l4+0x3bc]
0009a984  29002000  sethi %hi(0x800000),%l4
0009a988  9a0bc014  and %o7,%l4,%o5
0009a98c  99336017  srl %o5,0x17,%o4
0009a990  29005f76  sethi %hi(0x17dd800),%l4
0009a994  d82d20d4  stb %o4,[%l4+0xd4]
0009a998  29000c00  sethi %hi(0x300000),%l4
0009a99c  960bc014  and %o7,%l4,%o3
0009a9a0  9532e014  srl %o3,0x14,%o2
0009a9a4  29005fc2  sethi %hi(0x17f0800),%l4
0009a9a8  d42d2009  stb %o2,[%l4+0x9]
0009a9ac  2900003c  sethi %hi(0xf000),%l4
0009a9b0  920bc014  and %o7,%l4,%o1
0009a9b4  9132600c  srl %o1,0xc,%o0
0009a9b8  29005f76  sethi %hi(0x17dd800),%l4
0009a9bc  d02d208b  stb %o0,[%l4+0x8b]
0009a9c0  05005f76  sethi %hi(0x17dd800),%g2
0009a9c4  da48a08b  ldsb [%g2+0x8b],%o5
0009a9c8  80a34000  cmp %o5,%g0
0009a9cc  12800005  bne 0x0009a9e0
0009a9d0  01000000  _nop
0009a9d4  29005f76  sethi %hi(0x17dd800),%l4
0009a9d8  84102008  mov 0x8,%g2
0009a9dc  c42d208b  stb %g2,[%l4+0x8b]
0009a9e0  980be800  and %o7,0x800,%o4
0009a9e4  9733200b  srl %o4,0xb,%o3
0009a9e8  29005fbc  sethi %hi(0x17ef000),%l4
0009a9ec  d62523d0  stw %o3,[%l4+0x3d0]
0009a9f0  940be600  and %o7,0x600,%o2
0009a9f4  9332a009  srl %o2,0x9,%o1
0009a9f8  29005fc2  sethi %hi(0x17f0800),%l4
0009a9fc  d22d2001  stb %o1,[%l4+0x1]
0009aa00  05005fc2  sethi %hi(0x17f0800),%g2
0009aa04  d048a001  ldsb [%g2+0x1],%o0
0009aa08  80a22002  cmp %o0,0x2
0009aa0c  12800007  bne 0x0009aa28
0009aa10  01000000  _nop
0009aa14  29005fc2  sethi %hi(0x17f0800),%l4
0009aa18  84102010  mov 0x10,%g2
0009aa1c  c42d2001  stb %g2,[%l4+0x1]
0009aa20  1080000f  ba 0x0009aa5c
0009aa24  01000000  _nop
0009aa28  05005fc2  sethi %hi(0x17f0800),%g2
0009aa2c  da48a001  ldsb [%g2+0x1],%o5
0009aa30  80a36001  cmp %o5,0x1
0009aa34  12800007  bne 0x0009aa50
0009aa38  01000000  _nop
0009aa3c  29005fc2  sethi %hi(0x17f0800),%l4
0009aa40  84102004  mov 0x4,%g2
0009aa44  c42d2001  stb %g2,[%l4+0x1]
0009aa48  10800005  ba 0x0009aa5c
0009aa4c  01000000  _nop
0009aa50  29005fc2  sethi %hi(0x17f0800),%l4
0009aa54  84102009  mov 0x9,%g2
0009aa58  c42d2001  stb %g2,[%l4+0x1]
0009aa5c  d80fbfeb  ldub [%fp+-0x15],%o4
0009aa60  29005f76  sethi %hi(0x17dd800),%l4
0009aa64  d82d2096  stb %o4,[%l4+0x96]
0009aa68  d60fbfea  ldub [%fp+-0x16],%o3
0009aa6c  80a2e001  cmp %o3,0x1
0009aa70  1280001c  bne 0x0009aae0
0009aa74  01000000  _nop
0009aa78  d40fbfeb  ldub [%fp+-0x15],%o2
0009aa7c  80a28000  cmp %o2,%g0
0009aa80  12800018  bne 0x0009aae0
0009aa84  01000000  _nop
0009aa88  29005fc1  sethi %hi(0x17f0400),%l4
0009aa8c  c02d23ed  stb %g0,[%l4+0x3ed]
0009aa90  05005fc1  sethi %hi(0x17f0400),%g2
0009aa94  d248a3ed  ldsb [%g2+0x3ed],%o1
0009aa98  80a26001  cmp %o1,0x1
0009aa9c  12800029  bne 0x0009ab40
0009aaa0  01000000  _nop
0009aaa4  9010200a  mov 0xa,%o0
0009aaa8  7ffe456f  call 0x0002c064
0009aaac  01000000  _nop
0009aab0  9e100008  mov %o0,%o7
0009aab4  9133e018  srl %o7,0x18,%o0
0009aab8  9a0a20ff  and %o0,0xff,%o5
0009aabc  29005fbe  sethi %hi(0x17ef800),%l4
0009aac0  da252130  stw %o5,[%l4+0x130]
0009aac4  29003fff  sethi %hi(0xfffc00),%l4
0009aac8  a81523ff  or %l4,0x3ff,%l4
0009aacc  980bc014  and %o7,%l4,%o4
0009aad0  29005f76  sethi %hi(0x17dd800),%l4
0009aad4  d825203c  stw %o4,[%l4+0x3c]
0009aad8  1080001a  ba 0x0009ab40
0009aadc  01000000  _nop
0009aae0  d60fbfea  ldub [%fp+-0x16],%o3
0009aae4  80a2e001  cmp %o3,0x1
0009aae8  1280000b  bne 0x0009ab14
0009aaec  01000000  _nop
0009aaf0  d40fbfeb  ldub [%fp+-0x15],%o2
0009aaf4  80a2a006  cmp %o2,0x6
0009aaf8  12800007  bne 0x0009ab14
0009aafc  01000000  _nop
0009ab00  29005fc1  sethi %hi(0x17f0400),%l4
0009ab04  84102001  mov 0x1,%g2
0009ab08  c42d23ed  stb %g2,[%l4+0x3ed]
0009ab0c  1080000d  ba 0x0009ab40
0009ab10  01000000  _nop
0009ab14  d20fbfea  ldub [%fp+-0x16],%o1
0009ab18  80a26001  cmp %o1,0x1
0009ab1c  12800009  bne 0x0009ab40
0009ab20  01000000  _nop
0009ab24  d00fbfeb  ldub [%fp+-0x15],%o0
0009ab28  80a22001  cmp %o0,0x1
0009ab2c  12800005  bne 0x0009ab40
0009ab30  01000000  _nop
0009ab34  29005fc1  sethi %hi(0x17f0400),%l4
0009ab38  84102001  mov 0x1,%g2
0009ab3c  c42d23ee  stb %g2,[%l4+0x3ee]
0009ab40  9007bff0  add %fp,-0x10,%o0
0009ab44  7ffe3c19  call 0x00029ba8
0009ab48  01000000  _nop
0009ab4c  05005f76  sethi %hi(0x17dd800),%g2
0009ab50  da48a0d9  ldsb [%g2+0xd9],%o5
0009ab54  29005fc2  sethi %hi(0x17f0800),%l4
0009ab58  da2d2022  stb %o5,[%l4+0x22]
0009ab5c  7ffea57d  call 0x00044150
0009ab60  01000000  _nop
0009ab64  96100008  mov %o0,%o3
0009ab68  29005f87  sethi %hi(0x17e1c00),%l4
0009ab6c  d62521e0  stw %o3,[%l4+0x1e0]
0009ab70  29005fc1  sethi %hi(0x17f0400),%l4
0009ab74  c02d23ee  stb %g0,[%l4+0x3ee]
0009ab78  05005f87  sethi %hi(0x17e1c00),%g2
0009ab7c  d600a3e8  lduw [%g2+0x3e8],%o3
0009ab80  9822e001  sub %o3,0x1,%o4
0009ab84  29005f76  sethi %hi(0x17dd800),%l4
0009ab88  d82520fc  stw %o4,[%l4+0xfc]
0009ab8c  7ffeeab0  call 0x0005564c
0009ab90  01000000  _nop
0009ab94  7ffffe9e  call 0x0009a60c
0009ab98  01000000  _nop
0009ab9c  9007bff0  add %fp,-0x10,%o0
0009aba0  7ffe3c02  call 0x00029ba8
0009aba4  01000000  _nop
0009aba8  7ffe3d4c  call 0x0002a0d8
0009abac  01000000  _nop
0009abb0  7ffffd95  call 0x0009a204
0009abb4  01000000  _nop
0009abb8  90102002  mov 0x2,%o0
0009abbc  7ffe452a  call 0x0002c064
0009abc0  01000000  _nop
0009abc4  92100008  mov %o0,%o1
0009abc8  9e100009  mov %o1,%o7
0009abcc  2900003f  sethi %hi(0xfc00),%l4
0009abd0  a81523ff  or %l4,0x3ff,%l4
0009abd4  940bc014  and %o7,%l4,%o2
0009abd8  29005fbc  sethi %hi(0x17ef000),%l4
0009abdc  d42523ac  stw %o2,[%l4+0x3ac]
0009abe0  29003fc0  sethi %hi(0xff0000),%l4
0009abe4  920bc014  and %o7,%l4,%o1
0009abe8  91326010  srl %o1,0x10,%o0
0009abec  29005fbc  sethi %hi(0x17ef000),%l4
0009abf0  d0252324  stw %o0,[%l4+0x324]
0009abf4  291fc000  sethi %hi(0x7f000000),%l4
0009abf8  9a0bc014  and %o7,%l4,%o5
0009abfc  99336018  srl %o5,0x18,%o4
0009ac00  29005fbf  sethi %hi(0x17efc00),%l4
0009ac04  d8252040  stw %o4,[%l4+0x40]
0009ac08  29200000  sethi %hi(0x80000000),%l4
0009ac0c  960bc014  and %o7,%l4,%o3
0009ac10  9532e01f  srl %o3,0x1f,%o2
0009ac14  29005f8c  sethi %hi(0x17e3000),%l4
0009ac18  d4252100  stw %o2,[%l4+0x100]
0009ac1c  05005f76  sethi %hi(0x17dd800),%g2
0009ac20  d248a0d9  ldsb [%g2+0xd9],%o1
0009ac24  29005fc2  sethi %hi(0x17f0800),%l4
0009ac28  d22d2022  stb %o1,[%l4+0x22]
0009ac2c  7ffffd7f  call 0x0009a228
0009ac30  01000000  _nop
0009ac34  29005fba  sethi %hi(0x17ee800),%l4
0009ac38  84102fa0  mov 0xfa0,%g2
0009ac3c  c4252288  stw %g2,[%l4+0x288]
0009ac40  05005f87  sethi %hi(0x17e1c00),%g2
0009ac44  d000a3fc  lduw [%g2+0x3fc],%o0
0009ac48  29005f8c  sethi %hi(0x17e3000),%l4
0009ac4c  d02520f0  stw %o0,[%l4+0xf0]
0009ac50  05005f88  sethi %hi(0x17e2000),%g2
0009ac54  da00a000  lduw [%g2],%o5
0009ac58  29005f8c  sethi %hi(0x17e3000),%l4
0009ac5c  da2520f4  stw %o5,[%l4+0xf4]
0009ac60  05005f88  sethi %hi(0x17e2000),%g2
0009ac64  d800a004  lduw [%g2+0x4],%o4
0009ac68  29005f8c  sethi %hi(0x17e3000),%l4
0009ac6c  d82520f8  stw %o4,[%l4+0xf8]
0009ac70  05005f87  sethi %hi(0x17e1c00),%g2
0009ac74  d600a3fc  lduw [%g2+0x3fc],%o3
0009ac78  29005f8c  sethi %hi(0x17e3000),%l4
0009ac7c  d62520e0  stw %o3,[%l4+0xe0]
0009ac80  05005f88  sethi %hi(0x17e2000),%g2
0009ac84  d400a000  lduw [%g2],%o2
0009ac88  29005f8c  sethi %hi(0x17e3000),%l4
0009ac8c  d42520e4  stw %o2,[%l4+0xe4]
0009ac90  05005f88  sethi %hi(0x17e2000),%g2
0009ac94  d200a004  lduw [%g2+0x4],%o1
0009ac98  29005f8c  sethi %hi(0x17e3000),%l4
0009ac9c  d22520e8  stw %o1,[%l4+0xe8]
0009aca0  29005fbf  sethi %hi(0x17efc00),%l4
0009aca4  c025203c  stw %g0,[%l4+0x3c]
0009aca8  29005fc1  sethi %hi(0x17f0400),%l4
0009acac  84102001  mov 0x1,%g2
0009acb0  c42d23c3  stb %g2,[%l4+0x3c3]
0009acb4  7fffca0d  call 0x0008d4e8
0009acb8  01000000  _nop
0009acbc  7fffca1c  call 0x0008d52c
0009acc0  01000000  _nop
0009acc4  29005f87  sethi %hi(0x17e1c00),%l4
0009acc8  84103fff  mov -0x1,%g2
0009accc  c42520e0  stw %g2,[%l4+0xe0]
0009acd0  05005f87  sethi %hi(0x17e1c00),%g2
0009acd4  d010a208  lduh [%g2+0x208],%o0
0009acd8  7ffffcda  call 0x0009a040
0009acdc  01000000  _nop
0009ace0  7ffffd03  call 0x0009a0ec
0009ace4  01000000  _nop
0009ace8  d00fbfea  ldub [%fp+-0x16],%o0
0009acec  d02fbff2  stb %o0,[%fp+-0xe]
0009acf0  da0fbfeb  ldub [%fp+-0x15],%o5
0009acf4  da2fbff3  stb %o5,[%fp+-0xd]
0009acf8  10800047  ba 0x0009ae14
0009acfc  01000000  _nop
0009ad00  a0102000  mov 0x0,%l0
0009ad04  1080000e  ba 0x0009ad3c
0009ad08  01000000  _nop
0009ad0c  05005fbe  sethi %hi(0x17ef800),%g2
0009ad10  d800a0b0  lduw [%g2+0xb0],%o4
0009ad14  80a30000  cmp %o4,%g0
0009ad18  12800010  bne 0x0009ad58
0009ad1c  01000000  _nop
0009ad20  05005fc1  sethi %hi(0x17f0400),%g2
0009ad24  d608a3c8  ldub [%g2+0x3c8],%o3
0009ad28  80a2e001  cmp %o3,0x1
0009ad2c  12800010  bne 0x0009ad6c
0009ad30  01000000  _nop
0009ad34  10800009  ba 0x0009ad58
0009ad38  01000000  _nop
0009ad3c  05005fc1  sethi %hi(0x17f0400),%g2
0009ad40  d450a318  ldsh [%g2+0x318],%o2
0009ad44  80a28000  cmp %o2,%g0
0009ad48  02bffff1  be 0x0009ad0c
0009ad4c  01000000  _nop
0009ad50  1080002a  ba 0x0009adf8
0009ad54  01000000  _nop
0009ad58  90102001  mov 0x1,%o0
0009ad5c  40000b3e  call 0x0009da54
0009ad60  01000000  _nop
0009ad64  10bffff6  ba 0x0009ad3c
0009ad68  01000000  _nop
0009ad6c  05005fc1  sethi %hi(0x17f0400),%g2
0009ad70  d208a38b  ldub [%g2+0x38b],%o1
0009ad74  80a26001  cmp %o1,0x1
0009ad78  12800004  bne 0x0009ad88
0009ad7c  01000000  _nop
0009ad80  40000482  call 0x0009bf88
0009ad84  01000000  _nop
0009ad88  05005fc1  sethi %hi(0x17f0400),%g2
0009ad8c  d008a38c  ldub [%g2+0x38c],%o0
0009ad90  80a20000  cmp %o0,%g0
0009ad94  12800011  bne 0x0009add8
0009ad98  01000000  _nop
0009ad9c  05005fc1  sethi %hi(0x17f0400),%g2
0009ada0  da08a38b  ldub [%g2+0x38b],%o5
0009ada4  80a34000  cmp %o5,%g0
0009ada8  1280000c  bne 0x0009add8
0009adac  01000000  _nop
0009adb0  05005fc1  sethi %hi(0x17f0400),%g2
0009adb4  d808a3ff  ldub [%g2+0x3ff],%o4
0009adb8  80a30000  cmp %o4,%g0
0009adbc  12800007  bne 0x0009add8
0009adc0  01000000  _nop
0009adc4  05005fc2  sethi %hi(0x17f0800),%g2
0009adc8  d608a01a  ldub [%g2+0x1a],%o3
0009adcc  80a2c000  cmp %o3,%g0
0009add0  02800004  be 0x0009ade0
0009add4  01000000  _nop
0009add8  40000558  call 0x0009c338
0009addc  01000000  _nop
0009ade0  7fffc98c  call 0x0008d410
0009ade4  01000000  _nop
0009ade8  40000644  call 0x0009c6f8
0009adec  01000000  _nop
0009adf0  10bfffd3  ba 0x0009ad3c
0009adf4  01000000  _nop
0009adf8  9007bff0  add %fp,-0x10,%o0
0009adfc  7ffe395b  call 0x00029368
0009ae00  01000000  _nop
0009ae04  94100008  mov %o0,%o2
0009ae08  80a28000  cmp %o2,%g0
0009ae0c  02bfffbd  be 0x0009ad00
0009ae10  01000000  _nop
0009ae14  29005fc2  sethi %hi(0x17f0800),%l4
0009ae18  c02d2067  stb %g0,[%l4+0x67]
0009ae1c  05005fbc  sethi %hi(0x17ef000),%g2
0009ae20  d400a3d0  lduw [%g2+0x3d0],%o2
0009ae24  80a2a001  cmp %o2,0x1
0009ae28  1280004d  bne 0x0009af5c
0009ae2c  01000000  _nop
0009ae30  7fffd576  call 0x00090408
0009ae34  01000000  _nop
0009ae38  d20fbff2  ldub [%fp+-0xe],%o1
0009ae3c  80a26001  cmp %o1,0x1
0009ae40  12800026  bne 0x0009aed8
0009ae44  01000000  _nop
0009ae48  d00fbff3  ldub [%fp+-0xd],%o0
0009ae4c  80a2200b  cmp %o0,0xb
0009ae50  02800016  be 0x0009aea8
0009ae54  01000000  _nop
0009ae58  da0fbff3  ldub [%fp+-0xd],%o5
0009ae5c  80a36008  cmp %o5,0x8
0009ae60  02800012  be 0x0009aea8
0009ae64  01000000  _nop
0009ae68  d80fbff3  ldub [%fp+-0xd],%o4
0009ae6c  80a32009  cmp %o4,0x9
0009ae70  0280000e  be 0x0009aea8
0009ae74  01000000  _nop
0009ae78  d60fbff3  ldub [%fp+-0xd],%o3
0009ae7c  80a2e00e  cmp %o3,0xe
0009ae80  0280000a  be 0x0009aea8
0009ae84  01000000  _nop
0009ae88  d40fbff3  ldub [%fp+-0xd],%o2
0009ae8c  80a2a00a  cmp %o2,0xa
0009ae90  02800006  be 0x0009aea8
0009ae94  01000000  _nop
0009ae98  d20fbff3  ldub [%fp+-0xd],%o1
0009ae9c  80a26007  cmp %o1,0x7
0009aea0  1280000e  bne 0x0009aed8
0009aea4  01000000  _nop
0009aea8  05005f8e  sethi %hi(0x17e3800),%g2
0009aeac  da00a3bc  lduw [%g2+0x3bc],%o5
0009aeb0  293f7ffd  sethi %hi(0xfdfff400),%l4
0009aeb4  a81523ff  or %l4,0x3ff,%l4
0009aeb8  900b4014  and %o5,%l4,%o0
0009aebc  29005f8e  sethi %hi(0x17e3800),%l4
0009aec0  d02523bc  stw %o0,[%l4+0x3bc]
0009aec4  05005f8e  sethi %hi(0x17e3800),%g2
0009aec8  d000a3bc  lduw [%g2+0x3bc],%o0
0009aecc  92102004  mov 0x4,%o1
0009aed0  7ffe443d  call 0x0002bfc4
0009aed4  01000000  _nop
0009aed8  05002806  sethi %hi(0xa01800),%g2
0009aedc  d800a1b0  lduw [%g2+0x1b0],%o4
0009aee0  980b2080  and %o4,0x80,%o4
0009aee4  80a30000  cmp %o4,%g0
0009aee8  0280001d  be 0x0009af5c
0009aeec  01000000  _nop
0009aef0  05005f76  sethi %hi(0x17dd800),%g2
0009aef4  e208a093  ldub [%g2+0x93],%l1
0009aef8  29005f76  sethi %hi(0x17dd800),%l4
0009aefc  c02d2093  stb %g0,[%l4+0x93]
0009af00  7ffe3f6e  call 0x0002acb8
0009af04  01000000  _nop
0009af08  7ffe4295  call 0x0002b95c
0009af0c  01000000  _nop
0009af10  a0102000  mov 0x0,%l0
0009af14  90102000  mov 0x0,%o0
0009af18  7ffe3a80  call 0x00029918
0009af1c  01000000  _nop
0009af20  901020f0  mov 0xf0,%o0
0009af24  7fffcdc2  call 0x0008e62c
0009af28  01000000  _nop
0009af2c  a0042001  add %l0,0x1,%l0
0009af30  80a4200e  cmp %l0,0xe
0009af34  0abffff8  bcs 0x0009af14
0009af38  01000000  _nop
0009af3c  29005f76  sethi %hi(0x17dd800),%l4
0009af40  e22d2093  stb %l1,[%l4+0x93]
0009af44  7ffe3f5d  call 0x0002acb8
0009af48  01000000  _nop
0009af4c  7ffe4284  call 0x0002b95c
0009af50  01000000  _nop
0009af54  29005fbc  sethi %hi(0x17ef000),%l4
0009af58  c02523d0  stw %g0,[%l4+0x3d0]
0009af5c  d60fbff2  ldub [%fp+-0xe],%o3
0009af60  80a2e00a  cmp %o3,0xa
0009af64  12800009  bne 0x0009af88
0009af68  01000000  _nop
0009af6c  90102009  mov 0x9,%o0
0009af70  7ffe3d6b  call 0x0002a51c
0009af74  01000000  _nop
0009af78  7ffee7bf  call 0x00054e74
0009af7c  01000000  _nop
0009af80  108000fb  ba 0x0009b36c
0009af84  01000000  _nop
0009af88  d40fbff2  ldub [%fp+-0xe],%o2
0009af8c  80a2a001  cmp %o2,0x1
0009af90  1280000c  bne 0x0009afc0
0009af94  01000000  _nop
0009af98  05005fc2  sethi %hi(0x17f0800),%g2
0009af9c  d248a021  ldsb [%g2+0x21],%o1
0009afa0  80a26001  cmp %o1,0x1
0009afa4  02bffe55  be 0x0009a8f8
0009afa8  01000000  _nop
0009afac  d00fbff3  ldub [%fp+-0xd],%o0
0009afb0  40005a40  call 0x000b18b0
0009afb4  01000000  _nop
0009afb8  108000ed  ba 0x0009b36c
0009afbc  01000000  _nop
0009afc0  d00fbff2  ldub [%fp+-0xe],%o0
0009afc4  80a2200e  cmp %o0,0xe
0009afc8  128000d9  bne 0x0009b32c
0009afcc  01000000  _nop
0009afd0  d00fbff3  ldub [%fp+-0xd],%o0
0009afd4  40006efd  call 0x000b6bc8
0009afd8  01000000  _nop
0009afdc  05005f76  sethi %hi(0x17dd800),%g2
0009afe0  da00a04c  lduw [%g2+0x4c],%o5
0009afe4  80a3600d  cmp %o5,0xd
0009afe8  128000e1  bne 0x0009b36c
0009afec  01000000  _nop
0009aff0  7ffe3a8f  call 0x00029a2c
0009aff4  01000000  _nop
0009aff8  05005f76  sethi %hi(0x17dd800),%g2
0009affc  d800a018  lduw [%g2+0x18],%o4
0009b000  80a30000  cmp %o4,%g0
0009b004  12800008  bne 0x0009b024
0009b008  01000000  _nop
0009b00c  29005f87  sethi %hi(0x17e1c00),%l4
0009b010  0500036e  sethi %hi(0xdb800),%g2
0009b014  8410a3a0  or %g2,0x3a0,%g2
0009b018  c42520d4  stw %g2,[%l4+0xd4]
0009b01c  10800006  ba 0x0009b034
0009b020  01000000  _nop
0009b024  29005f87  sethi %hi(0x17e1c00),%l4
0009b028  05001b77  sethi %hi(0x6ddc00),%g2
0009b02c  8410a100  or %g2,0x100,%g2
0009b030  c42520d4  stw %g2,[%l4+0xd4]
0009b034  40000686  call 0x0009ca4c
0009b038  01000000  _nop
0009b03c  7ffe3a7c  call 0x00029a2c
0009b040  01000000  _nop
0009b044  05005f76  sethi %hi(0x17dd800),%g2
0009b048  d600a014  lduw [%g2+0x14],%o3
0009b04c  80a2e002  cmp %o3,0x2
0009b050  02800091  be 0x0009b294
0009b054  01000000  _nop
0009b058  05005f76  sethi %hi(0x17dd800),%g2
0009b05c  d400a014  lduw [%g2+0x14],%o2
0009b060  80a2a032  cmp %o2,0x32
0009b064  1680002a  bge 0x0009b10c
0009b068  01000000  _nop
0009b06c  05005fc2  sethi %hi(0x17f0800),%g2
0009b070  d208a070  ldub [%g2+0x70],%o1
0009b074  80a24000  cmp %o1,%g0
0009b078  02800012  be 0x0009b0c0
0009b07c  01000000  _nop
0009b080  29005fc2  sethi %hi(0x17f0800),%l4
0009b084  84102001  mov 0x1,%g2
0009b088  c42d2069  stb %g2,[%l4+0x69]
0009b08c  05005f8c  sethi %hi(0x17e3000),%g2
0009b090  d200a0dc  lduw [%g2+0xdc],%o1
0009b094  05005fc2  sethi %hi(0x17f0800),%g2
0009b098  d048a069  ldsb [%g2+0x69],%o0
0009b09c  7fff4d2f  call 0x0006e558
0009b0a0  01000000  _nop
0009b0a4  29005f87  sethi %hi(0x17e1c00),%l4
0009b0a8  841020fa  mov 0xfa,%g2
0009b0ac  c42520dc  stw %g2,[%l4+0xdc]
0009b0b0  29005fc2  sethi %hi(0x17f0800),%l4
0009b0b4  c02d2070  stb %g0,[%l4+0x70]
0009b0b8  10800015  ba 0x0009b10c
0009b0bc  01000000  _nop
0009b0c0  05005f87  sethi %hi(0x17e1c00),%g2
0009b0c4  d000a0dc  lduw [%g2+0xdc],%o0
0009b0c8  80a23fff  cmp %o0,-0x1
0009b0cc  12800010  bne 0x0009b10c
0009b0d0  01000000  _nop
0009b0d4  05005fc2  sethi %hi(0x17f0800),%g2
0009b0d8  da48a069  ldsb [%g2+0x69],%o5
0009b0dc  9a1b6001  xor %o5,0x1,%o5
0009b0e0  29005fc2  sethi %hi(0x17f0800),%l4
0009b0e4  da2d2069  stb %o5,[%l4+0x69]
0009b0e8  05005f8c  sethi %hi(0x17e3000),%g2
0009b0ec  d200a0dc  lduw [%g2+0xdc],%o1
0009b0f0  05005fc2  sethi %hi(0x17f0800),%g2
0009b0f4  d048a069  ldsb [%g2+0x69],%o0
0009b0f8  7fff4d18  call 0x0006e558
0009b0fc  01000000  _nop
0009b100  29005f87  sethi %hi(0x17e1c00),%l4
0009b104  841020fa  mov 0xfa,%g2
0009b108  c42520dc  stw %g2,[%l4+0xdc]
0009b10c  1100003f  sethi %hi(0xfc00),%o0
0009b110  90122251  or %o0,0x251,%o0
0009b114  9207bff8  add %fp,-0x8,%o1
0009b118  9407bffa  add %fp,-0x6,%o2
0009b11c  7ffe4334  call 0x0002bdec
0009b120  01000000  _nop
0009b124  1100003f  sethi %hi(0xfc00),%o0
0009b128  90122222  or %o0,0x222,%o0
0009b12c  9207bff8  add %fp,-0x8,%o1
0009b130  9407bffc  add %fp,-0x4,%o2
0009b134  7ffe432e  call 0x0002bdec
0009b138  01000000  _nop
0009b13c  1100003f  sethi %hi(0xfc00),%o0
0009b140  90122223  or %o0,0x223,%o0
0009b144  9207bff8  add %fp,-0x8,%o1
0009b148  9407bffe  add %fp,-0x2,%o2
0009b14c  7ffe4328  call 0x0002bdec
0009b150  01000000  _nop
0009b154  d617bffa  lduh [%fp+-0x6],%o3
0009b158  980ae010  and %o3,0x10,%o4
0009b15c  80a30000  cmp %o4,%g0
0009b160  1280000c  bne 0x0009b190
0009b164  01000000  _nop
0009b168  d217bffc  lduh [%fp+-0x4],%o1
0009b16c  940a6004  and %o1,0x4,%o2
0009b170  80a28000  cmp %o2,%g0
0009b174  12800007  bne 0x0009b190
0009b178  01000000  _nop
0009b17c  da17bffe  lduh [%fp+-0x2],%o5
0009b180  900b6004  and %o5,0x4,%o0
0009b184  80a20000  cmp %o0,%g0
0009b188  02800007  be 0x0009b1a4
0009b18c  01000000  _nop
0009b190  90102001  mov 0x1,%o0
0009b194  40002db9  call 0x000a6878
0009b198  01000000  _nop
0009b19c  1080003e  ba 0x0009b294
0009b1a0  01000000  _nop
0009b1a4  1100003f  sethi %hi(0xfc00),%o0
0009b1a8  90122263  or %o0,0x263,%o0
0009b1ac  9207bff8  add %fp,-0x8,%o1
0009b1b0  9407bffa  add %fp,-0x6,%o2
0009b1b4  7ffe430e  call 0x0002bdec
0009b1b8  01000000  _nop
0009b1bc  1100003f  sethi %hi(0xfc00),%o0
0009b1c0  90122251  or %o0,0x251,%o0
0009b1c4  9207bff8  add %fp,-0x8,%o1
0009b1c8  9407bffc  add %fp,-0x4,%o2
0009b1cc  7ffe4308  call 0x0002bdec
0009b1d0  01000000  _nop
0009b1d4  1100003f  sethi %hi(0xfc00),%o0
0009b1d8  90122237  or %o0,0x237,%o0
0009b1dc  9207bff8  add %fp,-0x8,%o1
0009b1e0  9407bffe  add %fp,-0x2,%o2
0009b1e4  7ffe4302  call 0x0002bdec
0009b1e8  01000000  _nop
0009b1ec  d617bffa  lduh [%fp+-0x6],%o3
0009b1f0  980ae010  and %o3,0x10,%o4
0009b1f4  80a30000  cmp %o4,%g0
0009b1f8  12800027  bne 0x0009b294
0009b1fc  01000000  _nop
0009b200  d217bffc  lduh [%fp+-0x4],%o1
0009b204  940a6001  and %o1,0x1,%o2
0009b208  80a28000  cmp %o2,%g0
0009b20c  12800022  bne 0x0009b294
0009b210  01000000  _nop
0009b214  da17bffe  lduh [%fp+-0x2],%o5
0009b218  900b6040  and %o5,0x40,%o0
0009b21c  80a20000  cmp %o0,%g0
0009b220  1280001d  bne 0x0009b294
0009b224  01000000  _nop
0009b228  05005f87  sethi %hi(0x17e1c00),%g2
0009b22c  d800a0d4  lduw [%g2+0xd4],%o4
0009b230  80a33fff  cmp %o4,-0x1
0009b234  12bfff80  bne 0x0009b034
0009b238  01000000  _nop
0009b23c  1100003f  sethi %hi(0xfc00),%o0
0009b240  9012225e  or %o0,0x25e,%o0
0009b244  921020fe  mov 0xfe,%o1
0009b248  94102001  mov 0x1,%o2
0009b24c  7ffe42be  call 0x0002bd44
0009b250  01000000  _nop
0009b254  1100003f  sethi %hi(0xfc00),%o0
0009b258  9012222f  or %o0,0x22f,%o0
0009b25c  9210207f  mov 0x7f,%o1
0009b260  94102080  mov 0x80,%o2
0009b264  7ffe42b8  call 0x0002bd44
0009b268  01000000  _nop
0009b26c  1100003f  sethi %hi(0xfc00),%o0
0009b270  90122236  or %o0,0x236,%o0
0009b274  9210207f  mov 0x7f,%o1
0009b278  94102080  mov 0x80,%o2
0009b27c  7ffe42b2  call 0x0002bd44
0009b280  01000000  _nop
0009b284  11000db5  sethi %hi(0x36d400),%o0
0009b288  901222ac  or %o0,0x2ac,%o0
0009b28c  7ffee672  call 0x00054c54
0009b290  01000000  _nop
0009b294  1100003f  sethi %hi(0xfc00),%o0
0009b298  90122251  or %o0,0x251,%o0
0009b29c  92102001  mov 0x1,%o1
0009b2a0  94102000  mov 0x0,%o2
0009b2a4  7ffe42a8  call 0x0002bd44
0009b2a8  01000000  _nop
0009b2ac  1100003f  sethi %hi(0xfc00),%o0
0009b2b0  90122252  or %o0,0x252,%o0
0009b2b4  921020f9  mov 0xf9,%o1
0009b2b8  94102000  mov 0x0,%o2
0009b2bc  7ffe42a2  call 0x0002bd44
0009b2c0  01000000  _nop
0009b2c4  1100003f  sethi %hi(0xfc00),%o0
0009b2c8  90122253  or %o0,0x253,%o0
0009b2cc  92102000  mov 0x0,%o1
0009b2d0  94102000  mov 0x0,%o2
0009b2d4  7ffe429c  call 0x0002bd44
0009b2d8  01000000  _nop
0009b2dc  1100003f  sethi %hi(0xfc00),%o0
0009b2e0  90122254  or %o0,0x254,%o0
0009b2e4  92102000  mov 0x0,%o1
0009b2e8  94102000  mov 0x0,%o2
0009b2ec  7ffe4296  call 0x0002bd44
0009b2f0  01000000  _nop
0009b2f4  1100003f  sethi %hi(0xfc00),%o0
0009b2f8  90122255  or %o0,0x255,%o0
0009b2fc  921020c0  mov 0xc0,%o1
0009b300  94102000  mov 0x0,%o2
0009b304  7ffe4290  call 0x0002bd44
0009b308  01000000  _nop
0009b30c  1100003f  sethi %hi(0xfc00),%o0
0009b310  90122256  or %o0,0x256,%o0
0009b314  921020f8  mov 0xf8,%o1
0009b318  94102000  mov 0x0,%o2
0009b31c  7ffe428a  call 0x0002bd44
0009b320  01000000  _nop
0009b324  10800012  ba 0x0009b36c
0009b328  01000000  _nop
0009b32c  d60fbff2  ldub [%fp+-0xe],%o3
0009b330  80a2e00c  cmp %o3,0xc
0009b334  12800007  bne 0x0009b350
0009b338  01000000  _nop
0009b33c  d00fbff3  ldub [%fp+-0xd],%o0
0009b340  400069c5  call 0x000b5a54
0009b344  01000000  _nop
0009b348  10800009  ba 0x0009b36c
0009b34c  01000000  _nop
0009b350  d40fbff2  ldub [%fp+-0xe],%o2
0009b354  80a2a007  cmp %o2,0x7
0009b358  12800005  bne 0x0009b36c
0009b35c  01000000  _nop
0009b360  d00fbff3  ldub [%fp+-0xd],%o0
0009b364  40006eff  call 0x000b6f60
0009b368  01000000  _nop
0009b36c  90102002  mov 0x2,%o0
0009b370  7fffccaf  call 0x0008e62c
0009b374  01000000  _nop
0009b378  05005fc2  sethi %hi(0x17f0800),%g2
0009b37c  d208a036  ldub [%g2+0x36],%o1
0009b380  80a24000  cmp %o1,%g0
0009b384  0880006a  bleu 0x0009b52c
0009b388  01000000  _nop
0009b38c  05005fc2  sethi %hi(0x17f0800),%g2
0009b390  d008a036  ldub [%g2+0x36],%o0
0009b394  80a22012  cmp %o0,0x12
0009b398  1280000a  bne 0x0009b3c0
0009b39c  01000000  _nop
0009b3a0  8410200e  mov 0xe,%g2
0009b3a4  c42fbff2  stb %g2,[%fp+-0xe]
0009b3a8  84102003  mov 0x3,%g2
0009b3ac  c42fbff3  stb %g2,[%fp+-0xd]
0009b3b0  29005fc2  sethi %hi(0x17f0800),%l4
0009b3b4  c02d2036  stb %g0,[%l4+0x36]
0009b3b8  10bffe97  ba 0x0009ae14
0009b3bc  01000000  _nop
0009b3c0  05005fc2  sethi %hi(0x17f0800),%g2
0009b3c4  da08a036  ldub [%g2+0x36],%o5
0009b3c8  80a36013  cmp %o5,0x13
0009b3cc  1280000a  bne 0x0009b3f4
0009b3d0  01000000  _nop
0009b3d4  8410200e  mov 0xe,%g2
0009b3d8  c42fbff2  stb %g2,[%fp+-0xe]
0009b3dc  84102004  mov 0x4,%g2
0009b3e0  c42fbff3  stb %g2,[%fp+-0xd]
0009b3e4  29005fc2  sethi %hi(0x17f0800),%l4
0009b3e8  c02d2036  stb %g0,[%l4+0x36]
0009b3ec  10bffe8a  ba 0x0009ae14
0009b3f0  01000000  _nop
0009b3f4  05005fc2  sethi %hi(0x17f0800),%g2
0009b3f8  d808a036  ldub [%g2+0x36],%o4
0009b3fc  80a32014  cmp %o4,0x14
0009b400  1280000a  bne 0x0009b428
0009b404  01000000  _nop
0009b408  84102007  mov 0x7,%g2
0009b40c  c42fbff2  stb %g2,[%fp+-0xe]
0009b410  8410200a  mov 0xa,%g2
0009b414  c42fbff3  stb %g2,[%fp+-0xd]
0009b418  29005fc2  sethi %hi(0x17f0800),%l4
0009b41c  c02d2036  stb %g0,[%l4+0x36]
0009b420  10bffe7d  ba 0x0009ae14
0009b424  01000000  _nop
0009b428  05005fc2  sethi %hi(0x17f0800),%g2
0009b42c  d608a036  ldub [%g2+0x36],%o3
0009b430  80a2e015  cmp %o3,0x15
0009b434  1280000a  bne 0x0009b45c
0009b438  01000000  _nop
0009b43c  84102007  mov 0x7,%g2
0009b440  c42fbff2  stb %g2,[%fp+-0xe]
0009b444  8410200b  mov 0xb,%g2
0009b448  c42fbff3  stb %g2,[%fp+-0xd]
0009b44c  29005fc2  sethi %hi(0x17f0800),%l4
0009b450  c02d2036  stb %g0,[%l4+0x36]
0009b454  10bffe70  ba 0x0009ae14
0009b458  01000000  _nop
0009b45c  05005fc2  sethi %hi(0x17f0800),%g2
0009b460  d408a036  ldub [%g2+0x36],%o2
0009b464  80a2a019  cmp %o2,0x19
0009b468  1280000d  bne 0x0009b49c
0009b46c  01000000  _nop
0009b470  84102007  mov 0x7,%g2
0009b474  c42fbff2  stb %g2,[%fp+-0xe]
0009b478  8410200f  mov 0xf,%g2
0009b47c  c42fbff3  stb %g2,[%fp+-0xd]
0009b480  29005fc2  sethi %hi(0x17f0800),%l4
0009b484  84102001  mov 0x1,%g2
0009b488  c42d201b  stb %g2,[%l4+0x1b]
0009b48c  29005fc2  sethi %hi(0x17f0800),%l4
0009b490  c02d2036  stb %g0,[%l4+0x36]
0009b494  10bffe60  ba 0x0009ae14
0009b498  01000000  _nop
0009b49c  05005fc2  sethi %hi(0x17f0800),%g2
0009b4a0  d208a036  ldub [%g2+0x36],%o1
0009b4a4  80a2601a  cmp %o1,0x1a
0009b4a8  1280000c  bne 0x0009b4d8
0009b4ac  01000000  _nop
0009b4b0  84102007  mov 0x7,%g2
0009b4b4  c42fbff2  stb %g2,[%fp+-0xe]
0009b4b8  c02fbff3  stb %g0,[%fp+-0xd]
0009b4bc  29005fc2  sethi %hi(0x17f0800),%l4
0009b4c0  84102001  mov 0x1,%g2
0009b4c4  c42d201b  stb %g2,[%l4+0x1b]
0009b4c8  29005fc2  sethi %hi(0x17f0800),%l4
0009b4cc  c02d2036  stb %g0,[%l4+0x36]
0009b4d0  10bffe51  ba 0x0009ae14
0009b4d4  01000000  _nop
0009b4d8  05005fc2  sethi %hi(0x17f0800),%g2
0009b4dc  d008a036  ldub [%g2+0x36],%o0
0009b4e0  80a22005  cmp %o0,0x5
0009b4e4  02800007  be 0x0009b500
0009b4e8  01000000  _nop
0009b4ec  05005fc2  sethi %hi(0x17f0800),%g2
0009b4f0  da08a036  ldub [%g2+0x36],%o5
0009b4f4  80a36002  cmp %o5,0x2
0009b4f8  12800006  bne 0x0009b510
0009b4fc  01000000  _nop
0009b500  29005fc2  sethi %hi(0x17f0800),%l4
0009b504  c02d2036  stb %g0,[%l4+0x36]
0009b508  10800009  ba 0x0009b52c
0009b50c  01000000  _nop
0009b510  05005fc2  sethi %hi(0x17f0800),%g2
0009b514  d808a036  ldub [%g2+0x36],%o4
0009b518  80a32018  cmp %o4,0x18
0009b51c  12800004  bne 0x0009b52c
0009b520  01000000  _nop
0009b524  29005fc2  sethi %hi(0x17f0800),%l4
0009b528  c02d2036  stb %g0,[%l4+0x36]
0009b52c  05005fc1  sethi %hi(0x17f0400),%g2
0009b530  d648a3d9  ldsb [%g2+0x3d9],%o3
0009b534  80a2c000  cmp %o3,%g0
0009b538  02800011  be 0x0009b57c
0009b53c  01000000  _nop
0009b540  05005fc2  sethi %hi(0x17f0800),%g2
0009b544  d448a068  ldsb [%g2+0x68],%o2
0009b548  80a28000  cmp %o2,%g0
0009b54c  1280000c  bne 0x0009b57c
0009b550  01000000  _nop
0009b554  05005fc2  sethi %hi(0x17f0800),%g2
0009b558  d208a047  ldub [%g2+0x47],%o1
0009b55c  80a24000  cmp %o1,%g0
0009b560  1280003b  bne 0x0009b64c
0009b564  01000000  _nop
0009b568  05005fc2  sethi %hi(0x17f0800),%g2
0009b56c  d048a021  ldsb [%g2+0x21],%o0
0009b570  80a22001  cmp %o0,0x1
0009b574  12800036  bne 0x0009b64c
0009b578  01000000  _nop
0009b57c  05005fbc  sethi %hi(0x17ef000),%g2
0009b580  de00a3ac  lduw [%g2+0x3ac],%o7
0009b584  2900003f  sethi %hi(0xfc00),%l4
0009b588  a81523ff  or %l4,0x3ff,%l4
0009b58c  9e0bc014  and %o7,%l4,%o7
0009b590  05005fbc  sethi %hi(0x17ef000),%g2
0009b594  da00a324  lduw [%g2+0x324],%o5
0009b598  9a0b60ff  and %o5,0xff,%o5
0009b59c  992b6010  sll %o5,0x10,%o4
0009b5a0  9e13000f  or %o4,%o7,%o7
0009b5a4  05005fbf  sethi %hi(0x17efc00),%g2
0009b5a8  d600a040  lduw [%g2+0x40],%o3
0009b5ac  960ae07f  and %o3,0x7f,%o3
0009b5b0  952ae018  sll %o3,0x18,%o2
0009b5b4  9e12800f  or %o2,%o7,%o7
0009b5b8  05005f8c  sethi %hi(0x17e3000),%g2
0009b5bc  d200a100  lduw [%g2+0x100],%o1
0009b5c0  920a6001  and %o1,0x1,%o1
0009b5c4  912a601f  sll %o1,0x1f,%o0
0009b5c8  9e12000f  or %o0,%o7,%o7
0009b5cc  9010000f  mov %o7,%o0
0009b5d0  92102002  mov 0x2,%o1
0009b5d4  7ffe427c  call 0x0002bfc4
0009b5d8  01000000  _nop
0009b5dc  05005fc2  sethi %hi(0x17f0800),%g2
0009b5e0  da08a028  ldub [%g2+0x28],%o5
0009b5e4  80a34000  cmp %o5,%g0
0009b5e8  12800008  bne 0x0009b608
0009b5ec  01000000  _nop
0009b5f0  90102001  mov 0x1,%o0
0009b5f4  7ffe3bca  call 0x0002a51c
0009b5f8  01000000  _nop
0009b5fc  90102064  mov 0x64,%o0
0009b600  7fffcc0b  call 0x0008e62c
0009b604  01000000  _nop
0009b608  29005fc2  sethi %hi(0x17f0800),%l4
0009b60c  c02d2028  stb %g0,[%l4+0x28]
0009b610  05005fc2  sethi %hi(0x17f0800),%g2
0009b614  d848a021  ldsb [%g2+0x21],%o4
0009b618  80a32001  cmp %o4,0x1
0009b61c  12800007  bne 0x0009b638
0009b620  01000000  _nop
0009b624  90102004  mov 0x4,%o0
0009b628  7ffe3bbd  call 0x0002a51c
0009b62c  01000000  _nop
0009b630  10bffdb4  ba 0x0009ad00
0009b634  01000000  _nop
0009b638  90102000  mov 0x0,%o0
0009b63c  7ffe3bb8  call 0x0002a51c
0009b640  01000000  _nop
0009b644  10bffdaf  ba 0x0009ad00
0009b648  01000000  _nop
0009b64c  05005fc1  sethi %hi(0x17f0400),%g2
0009b650  d648a3d9  ldsb [%g2+0x3d9],%o3
0009b654  80a2e001  cmp %o3,0x1
0009b658  12800007  bne 0x0009b674
0009b65c  01000000  _nop
0009b660  90102004  mov 0x4,%o0
0009b664  7ffe3bae  call 0x0002a51c
0009b668  01000000  _nop
0009b66c  10bffda5  ba 0x0009ad00
0009b670  01000000  _nop
0009b674  90102007  mov 0x7,%o0
0009b678  7ffe3ba9  call 0x0002a51c
0009b67c  01000000  _nop
0009b680  10bffda0  ba 0x0009ad00
0009b684  01000000  _nop
