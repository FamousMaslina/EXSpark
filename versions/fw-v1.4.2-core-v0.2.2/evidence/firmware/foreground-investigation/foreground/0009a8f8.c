
/* WARNING: Removing unreachable block (ram,0x0009ade8) */
/* WARNING: Removing unreachable block (ram,0x0009add8) */
/* WARNING: Removing unreachable block (ram,0x0009ad5c) */
/* WARNING: Removing unreachable block (ram,0x0009b678) */
/* WARNING: Removing unreachable block (ram,0x0009b63c) */
/* WARNING: Removing unreachable block (ram,0x0009b5f4) */
/* WARNING: Removing unreachable block (ram,0x0009b370) */
/* WARNING: Removing unreachable block (ram,0x0009af70) */
/* WARNING: Removing unreachable block (ram,0x0009b31c) */
/* WARNING: Removing unreachable block (ram,0x0009b2ec) */
/* WARNING: Removing unreachable block (ram,0x0009b2bc) */
/* WARNING: Removing unreachable block (ram,0x0009b28c) */
/* WARNING: Removing unreachable block (ram,0x0009b264) */
/* WARNING: Removing unreachable block (ram,0x0009b1e4) */
/* WARNING: Removing unreachable block (ram,0x0009b1b4) */
/* WARNING: Removing unreachable block (ram,0x0009b14c) */
/* WARNING: Removing unreachable block (ram,0x0009b11c) */
/* WARNING: Removing unreachable block (ram,0x0009b0f8) */
/* WARNING: Removing unreachable block (ram,0x0009b034) */
/* WARNING: Removing unreachable block (ram,0x0009afd4) */
/* WARNING: Removing unreachable block (ram,0x0009b364) */
/* WARNING: Removing unreachable block (ram,0x0009af44) */
/* WARNING: Removing unreachable block (ram,0x0009af18) */
/* WARNING: Removing unreachable block (ram,0x0009af00) */
/* WARNING: Removing unreachable block (ram,0x0009ae30) */
/* WARNING: Removing unreachable block (ram,0x0009acd8) */
/* WARNING: Removing unreachable block (ram,0x0009acb4) */
/* WARNING: Removing unreachable block (ram,0x0009abbc) */
/* WARNING: Removing unreachable block (ram,0x0009aba8) */
/* WARNING: Removing unreachable block (ram,0x0009ab94) */
/* WARNING: Removing unreachable block (ram,0x0009ab5c) */
/* WARNING: Removing unreachable block (ram,0x0009aaa8) */
/* WARNING: Removing unreachable block (ram,0x0009ab44) */
/* WARNING: Removing unreachable block (ram,0x0009ab8c) */
/* WARNING: Removing unreachable block (ram,0x0009aba0) */
/* WARNING: Removing unreachable block (ram,0x0009abb0) */
/* WARNING: Removing unreachable block (ram,0x0009ac2c) */
/* WARNING: Removing unreachable block (ram,0x0009acbc) */
/* WARNING: Removing unreachable block (ram,0x0009ace0) */
/* WARNING: Removing unreachable block (ram,0x0009aed0) */
/* WARNING: Removing unreachable block (ram,0x0009af08) */
/* WARNING: Removing unreachable block (ram,0x0009af24) */
/* WARNING: Removing unreachable block (ram,0x0009af4c) */
/* WARNING: Removing unreachable block (ram,0x0009b340) */
/* WARNING: Removing unreachable block (ram,0x0009aff0) */
/* WARNING: Removing unreachable block (ram,0x0009b03c) */
/* WARNING: Removing unreachable block (ram,0x0009b09c) */
/* WARNING: Removing unreachable block (ram,0x0009b134) */
/* WARNING: Removing unreachable block (ram,0x0009b194) */
/* WARNING: Removing unreachable block (ram,0x0009b1cc) */
/* WARNING: Removing unreachable block (ram,0x0009b24c) */
/* WARNING: Removing unreachable block (ram,0x0009b27c) */
/* WARNING: Removing unreachable block (ram,0x0009b2a4) */
/* WARNING: Removing unreachable block (ram,0x0009b2d4) */
/* WARNING: Removing unreachable block (ram,0x0009b304) */
/* WARNING: Removing unreachable block (ram,0x0009afb0) */
/* WARNING: Removing unreachable block (ram,0x0009af78) */
/* WARNING: Removing unreachable block (ram,0x0009b5d4) */
/* WARNING: Removing unreachable block (ram,0x0009b600) */
/* WARNING: Removing unreachable block (ram,0x0009b628) */
/* WARNING: Removing unreachable block (ram,0x0009b664) */
/* WARNING: Removing unreachable block (ram,0x0009ad80) */
/* WARNING: Removing unreachable block (ram,0x0009ade0) */
/* WARNING: Removing unreachable block (ram,0x0009adfc) */
/* WARNING: Removing unreachable block (ram,0x0009a970) */
/* WARNING: Removing unreachable block (ram,0x0009aaa4) */

void FUN_0009a8f8(void)

{
  undefined1 uVar1;
  uint uVar2;
  int iVar3;
  char cVar4;
  int unaff_fp;
  
code_r0x0009a8f8:
  *(undefined1 *)(unaff_fp + -0x16) = *(undefined1 *)(unaff_fp + -0xe);
  *(undefined1 *)(unaff_fp + -0x15) = *(undefined1 *)(unaff_fp + -0xd);
  uRam017dd824 = (uint)((uRam00a019b0 & 0x80) != 0);
  uRam00a009b0 = uRam00a009b0 & 0xffef;
  uVar2 = 4;
  func_0x0002c064();
  uRam017dd8d4 = (undefined1)((uVar2 & 0x800000) >> 0x17);
  uRam017f0809 = (undefined1)((uVar2 & 0x300000) >> 0x14);
  cRam017dd88b = (char)((uVar2 & 0xf000) >> 0xc);
  if (cRam017dd88b == '\0') {
    cRam017dd88b = '\b';
  }
  uRam017ef3d0 = (uVar2 & 0x800) >> 0xb;
  cVar4 = (char)((uVar2 & 0x600) >> 9);
  if (cVar4 == '\x02') {
    uRam017f0801 = 0x10;
  }
  else if (cVar4 == '\x01') {
    uRam017f0801 = 4;
  }
  else {
    uRam017f0801 = 9;
  }
  uRam017dd896 = *(undefined1 *)(unaff_fp + -0x15);
  if ((*(char *)(unaff_fp + -0x16) == '\x01') && (*(char *)(unaff_fp + -0x15) == '\0')) {
    uRam017f07ed = 0;
  }
  else if ((*(char *)(unaff_fp + -0x16) == '\x01') && (*(char *)(unaff_fp + -0x15) == '\x06')) {
    uRam017f07ed = 1;
  }
  else if ((*(char *)(unaff_fp + -0x16) == '\x01') && (*(char *)(unaff_fp + -0x15) == '\x01')) {
    uRam017f07ee = 1;
  }
  iVar3 = unaff_fp + -0x10;
  uRam017e3bbc = uVar2;
  func_0x00029ba8();
  uRam017f0822 = uRam017dd8d9;
  func_0x00044150();
  uRam017f07ee = 0;
  iRam017dd8fc = iRam017e1fe8 + -1;
  iRam017e1de0 = iVar3;
  func_0x0005564c();
  func_0x0009a60c();
  func_0x00029ba8(unaff_fp + -0x10);
  func_0x0002a0d8();
  func_0x0009a204();
  uVar2 = 2;
  func_0x0002c064();
  uRam017ef3ac = uVar2 & 0xffff;
  uRam017ef324 = (uVar2 & 0xff0000) >> 0x10;
  uRam017efc40 = (uVar2 & 0x7f000000) >> 0x18;
  uRam017e3100 = uVar2 >> 0x1f;
  uRam017f0822 = uRam017dd8d9;
  func_0x0009a228();
  uRam017eea88 = 4000;
  uRam017e30f0 = uRam017e1ffc;
  uRam017e30f4 = uRam017e2000;
  uRam017e30f8 = uRam017e2004;
  uRam017e30e0 = uRam017e1ffc;
  uRam017e30e4 = uRam017e2000;
  uRam017e30e8 = uRam017e2004;
  uRam017efc3c = 0;
  uRam017f07c3 = 1;
  func_0x0008d4e8();
  func_0x0008d52c();
  uRam017e1ce0 = 0xffffffff;
  func_0x0009a040(uRam017e1e08);
  func_0x0009a0ec();
  *(undefined1 *)(unaff_fp + -0xe) = *(undefined1 *)(unaff_fp + -0x16);
  *(undefined1 *)(unaff_fp + -0xd) = *(undefined1 *)(unaff_fp + -0x15);
LAB_0009ae14:
  uRam017f0867 = 0;
  if (uRam017ef3d0 == 1) {
    func_0x00090408();
    if ((*(char *)(unaff_fp + -0xe) == '\x01') &&
       ((((*(char *)(unaff_fp + -0xd) == '\v' || (*(char *)(unaff_fp + -0xd) == '\b')) ||
         (*(char *)(unaff_fp + -0xd) == '\t')) ||
        (((*(char *)(unaff_fp + -0xd) == '\x0e' || (*(char *)(unaff_fp + -0xd) == '\n')) ||
         (*(char *)(unaff_fp + -0xd) == '\a')))))) {
      uRam017e3bbc = uRam017e3bbc & 0xfdfff7ff;
      func_0x0002bfc4(uRam017e3bbc,4);
    }
    uVar1 = uRam017dd893;
    if ((uRam00a019b0 & 0x80) != 0) {
      uRam017dd893 = 0;
      func_0x0002acb8();
      func_0x0002b95c();
      uVar2 = 0;
      do {
        func_0x00029918(0);
        func_0x0008e62c(0xf0);
        uVar2 = uVar2 + 1;
      } while (uVar2 < 0xe);
      uRam017dd893 = uVar1;
      func_0x0002acb8();
      func_0x0002b95c();
      uRam017ef3d0 = 0;
    }
  }
  if (*(char *)(unaff_fp + -0xe) == '\n') {
    func_0x0002a51c(9);
    func_0x00054e74();
  }
  else if (*(char *)(unaff_fp + -0xe) == '\x01') {
    if (cRam017f0821 == '\x01') goto code_r0x0009a8f8;
    func_0x000b18b0(*(undefined1 *)(unaff_fp + -0xd));
  }
  else if (*(char *)(unaff_fp + -0xe) == '\x0e') {
    func_0x000b6bc8(*(undefined1 *)(unaff_fp + -0xd));
    if (iRam017dd84c == 0xd) {
      func_0x00029a2c();
      if (iRam017dd818 == 0) {
        puRam017e1cd4 = &LAB_000dbba0;
      }
      else {
        puRam017e1cd4 = (undefined1 *)0x6ddd00;
      }
      do {
        func_0x0009ca4c();
        func_0x00029a2c();
        if (iRam017dd814 == 2) goto LAB_0009b294;
        if (iRam017dd814 < 0x32) {
          if (cRam017f0870 == '\0') {
            if (iRam017e1cdc == -1) {
              bRam017f0869 = bRam017f0869 ^ 1;
              func_0x0006e558((int)(char)bRam017f0869,uRam017e30dc);
              iRam017e1cdc = 0xfa;
            }
          }
          else {
            bRam017f0869 = 1;
            func_0x0006e558(1,uRam017e30dc);
            iRam017e1cdc = 0xfa;
            cRam017f0870 = '\0';
          }
        }
        func_0x0002bdec(0xfe51,unaff_fp + -8,unaff_fp + -6);
        func_0x0002bdec(0xfe22,unaff_fp + -8,unaff_fp + -4);
        func_0x0002bdec(0xfe23,unaff_fp + -8,unaff_fp + -2);
        if ((((*(ushort *)(unaff_fp + -6) & 0x10) != 0) || ((*(ushort *)(unaff_fp + -4) & 4) != 0))
           || ((*(ushort *)(unaff_fp + -2) & 4) != 0)) {
          func_0x000a6878(1);
          goto LAB_0009b294;
        }
        func_0x0002bdec(0xfe63,unaff_fp + -8,unaff_fp + -6);
        func_0x0002bdec(0xfe51,unaff_fp + -8,unaff_fp + -4);
        func_0x0002bdec(0xfe37,unaff_fp + -8,unaff_fp + -2);
        if ((((*(ushort *)(unaff_fp + -6) & 0x10) != 0) || ((*(ushort *)(unaff_fp + -4) & 1) != 0))
           || ((*(ushort *)(unaff_fp + -2) & 0x40) != 0)) goto LAB_0009b294;
      } while (puRam017e1cd4 != (undefined1 *)0xffffffff);
      func_0x0002bd44(0xfe5e,0xfe,1);
      func_0x0002bd44(0xfe2f,0x7f,0x80);
      func_0x0002bd44(0xfe36,0x7f,0x80);
      func_0x00054c54(0x36d6ac);
LAB_0009b294:
      func_0x0002bd44(0xfe51,1,0);
      func_0x0002bd44(0xfe52,0xf9,0);
      func_0x0002bd44(0xfe53,0,0);
      func_0x0002bd44(0xfe54,0,0);
      func_0x0002bd44(0xfe55,0xc0,0);
      func_0x0002bd44(0xfe56,0xf8,0);
    }
  }
  else if (*(char *)(unaff_fp + -0xe) == '\f') {
    func_0x000b5a54(*(undefined1 *)(unaff_fp + -0xd));
  }
  else if (*(char *)(unaff_fp + -0xe) == '\a') {
    func_0x000b6f60(*(undefined1 *)(unaff_fp + -0xd));
  }
  func_0x0008e62c(2);
  if (cRam017f0836 == '\0') {
LAB_0009b52c:
    if (((cRam017f07d9 == '\0') || (cRam017f0868 != '\0')) ||
       ((cRam017f0847 == '\0' && (cRam017f0821 == '\x01')))) {
      func_0x0002bfc4(uRam017e3100 << 0x1f |
                      (uRam017efc40 & 0x7f) << 0x18 |
                      (uRam017ef324 & 0xff) << 0x10 | uRam017ef3ac & 0xffff,2);
      if (cRam017f0828 == '\0') {
        func_0x0002a51c(1);
        func_0x0008e62c(100);
      }
      cRam017f0828 = '\0';
      if (cRam017f0821 == '\x01') {
        func_0x0002a51c(4);
      }
      else {
        func_0x0002a51c(0);
      }
    }
    else if (cRam017f07d9 == '\x01') {
      func_0x0002a51c(4);
    }
    else {
      func_0x0002a51c(7);
    }
    do {
      while (sRam017f0718 == 0) {
        if ((iRam017ef8b0 == 0) && (cRam017f07c8 != '\x01')) {
          if (cRam017f078b == '\x01') {
            func_0x0009bf88();
          }
          if ((((cRam017f078c != '\0') || (cRam017f078b != '\0')) || (cRam017f07ff != '\0')) ||
             (cRam017f081a != '\0')) {
            func_0x0009c338();
          }
          FUN_0008d410();
          func_0x0009c6f8();
        }
        else {
          func_0x0009da54(1);
        }
      }
      iVar3 = unaff_fp + -0x10;
      func_0x00029368();
    } while (iVar3 == 0);
  }
  else if (cRam017f0836 == '\x12') {
    *(undefined1 *)(unaff_fp + -0xe) = 0xe;
    *(undefined1 *)(unaff_fp + -0xd) = 3;
    cRam017f0836 = '\0';
  }
  else if (cRam017f0836 == '\x13') {
    *(undefined1 *)(unaff_fp + -0xe) = 0xe;
    *(undefined1 *)(unaff_fp + -0xd) = 4;
    cRam017f0836 = '\0';
  }
  else if (cRam017f0836 == '\x14') {
    *(undefined1 *)(unaff_fp + -0xe) = 7;
    *(undefined1 *)(unaff_fp + -0xd) = 10;
    cRam017f0836 = '\0';
  }
  else if (cRam017f0836 == '\x15') {
    *(undefined1 *)(unaff_fp + -0xe) = 7;
    *(undefined1 *)(unaff_fp + -0xd) = 0xb;
    cRam017f0836 = '\0';
  }
  else if (cRam017f0836 == '\x19') {
    *(undefined1 *)(unaff_fp + -0xe) = 7;
    *(undefined1 *)(unaff_fp + -0xd) = 0xf;
    uRam017f081b = 1;
    cRam017f0836 = '\0';
  }
  else {
    if (cRam017f0836 != '\x1a') {
      if ((cRam017f0836 == '\x05') || (cRam017f0836 == '\x02')) {
        cRam017f0836 = '\0';
      }
      else if (cRam017f0836 == '\x18') {
        cRam017f0836 = '\0';
      }
      goto LAB_0009b52c;
    }
    *(undefined1 *)(unaff_fp + -0xe) = 7;
    *(undefined1 *)(unaff_fp + -0xd) = 0;
    uRam017f081b = 1;
    cRam017f0836 = '\0';
  }
  goto LAB_0009ae14;
}

