
/* WARNING: Removing unreachable block (ram,0x000a4184) */
/* WARNING: Removing unreachable block (ram,0x000a419c) */
/* WARNING: Removing unreachable block (ram,0x000a41b8) */
/* WARNING: Removing unreachable block (ram,0x000a41fc) */
/* WARNING: Removing unreachable block (ram,0x000a3cc8) */
/* WARNING: Removing unreachable block (ram,0x000a41c4) */
/* WARNING: Removing unreachable block (ram,0x000a41a4) */
/* WARNING: Removing unreachable block (ram,0x000a418c) */
/* WARNING: Removing unreachable block (ram,0x000a4108) */

undefined8 FUN_000a3cc8(undefined4 param_1,undefined4 param_2)

{
  if (cRam017f078c == '\0') {
    cRam017f07c9 = '\0';
    goto LAB_000a421c;
  }
  if (cRam017f07c9 == '\x01') {
    if ((iRam017dd84c == 0x40) || (iRam017f0190 < iRam017ef3cc)) {
      iRam017f0190 = iRam017f0190 + 1;
    }
    if ((iRam017dd814 < 0x32) && (cRam017f0840 == '\x01')) {
      iRam017e1cdc = iRam017e1cdc + -0x21;
      if (iRam017e1cdc < -1) {
        iRam017e1cdc = -1;
      }
    }
    else if ((cRam017f086a == '\x01') &&
            ((iRam017e1cd8 = iRam017e1cd8 + -0x21, iRam017e1cd8 < -1 || (0x2c < iRam017f0190)))) {
      iRam017e1cd8 = -1;
    }
    if (((((iRam017dd84c == 0x46) || (iRam017dd84c == 0x47)) || (iRam017dd84c == 0x48)) ||
        (iRam017dd84c == 0x49)) && (iRam017f0190 == iRam017ef3cc)) {
      cRam017f087e = '\x01';
    }
LAB_000a4118:
    if ((iRam017dd84c == 0x40) && ((iRam017ef3cc < iRam017f0190 || (iRam017f0190 < 1)))) {
      iRam017f0190 = 1;
      cRam017f07c9 = '\x03';
      cRam017f087e = '\x01';
      func_0x0006f390(1);
      func_0x0008d4c4();
    }
    func_0x000a4224(iRam017f0190);
    func_0x0002c5e8();
    func_0x000ba438(0,0,0);
    func_0x0002c598(0xb);
LAB_000a41cc:
    if ((iRam017f018c != iRam017dd800) || (cRam017f087e == '\x01')) {
      func_0x00069f2c();
      iRam017f018c = iRam017dd800;
    }
  }
  else {
    if (cRam017f07c9 == '\x02') {
      if (((iRam017dd84c == 0x40) || ((iRam017dd84c != 0x48 && (1 < iRam017f0190)))) ||
         ((iRam017dd84c == 0x48 && (iRam017f0188 < iRam017f0190)))) {
        iRam017f0190 = iRam017f0190 + -1;
      }
      if (((iRam017dd814 < 0x32) && (cRam017f0840 == '\x01')) &&
         (iRam017e1cdc = iRam017e1cdc + -0x21, iRam017e1cdc < -1)) {
        iRam017e1cdc = -1;
      }
      if ((iRam017dd84c == 0x48) && (iRam017f0188 == iRam017f0190)) {
        cRam017f087e = '\x01';
      }
      goto LAB_000a4118;
    }
    if (cRam017f07c9 == '\x05') {
      iRam017f0190 = iRam017f0190 + 3;
      if (((iRam017dd814 < 0x32) && (cRam017f0840 == '\x01')) &&
         (iRam017e1cdc = iRam017e1cdc + -0x21, iRam017e1cdc < -1)) {
        iRam017e1cdc = -1;
      }
      cRam017f087e = '\x01';
      goto LAB_000a4118;
    }
    if (cRam017f07c9 == '\x06') {
      iRam017f0190 = iRam017f0190 + -3;
      if (((iRam017dd814 < 0x32) && (cRam017f0840 == '\x01')) &&
         (iRam017e1cdc = iRam017e1cdc + -0x21, iRam017e1cdc < -1)) {
        iRam017e1cdc = -1;
      }
      cRam017f087e = '\x01';
      goto LAB_000a4118;
    }
    if (cRam017f087e == '\x01') {
      func_0x000a4224(iRam017f0190);
      goto LAB_000a41cc;
    }
  }
  cRam017f087e = '\0';
LAB_000a421c:
  return CONCAT44(param_2,param_1);
}

