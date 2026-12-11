
/* WARNING: Removing unreachable block (ram,0x0002a7d0) */
/* WARNING: Removing unreachable block (ram,0x0002a808) */
/* WARNING: Removing unreachable block (ram,0x0002a640) */
/* WARNING: Removing unreachable block (ram,0x0002a668) */
/* WARNING: Removing unreachable block (ram,0x0002a6c0) */
/* WARNING: Removing unreachable block (ram,0x0002a704) */
/* WARNING: Removing unreachable block (ram,0x0002a5dc) */
/* WARNING: Removing unreachable block (ram,0x0002a858) */
/* WARNING: Removing unreachable block (ram,0x0002a73c) */
/* WARNING: Removing unreachable block (ram,0x0002a51c) */
/* WARNING: Removing unreachable block (ram,0x0002a874) */
/* WARNING: Removing unreachable block (ram,0x0002a618) */
/* WARNING: Removing unreachable block (ram,0x0002a84c) */
/* WARNING: Removing unreachable block (ram,0x0002a728) */
/* WARNING: Removing unreachable block (ram,0x0002a6b4) */
/* WARNING: Removing unreachable block (ram,0x0002a64c) */
/* WARNING: Removing unreachable block (ram,0x0002a810) */
/* WARNING: Removing unreachable block (ram,0x0002a7ec) */
/* WARNING: Removing unreachable block (ram,0x0002a78c) */
/* WARNING: Removing unreachable block (ram,0x0002a770) */

undefined8 FUN_0002a51c(short param_1,undefined4 param_2)

{
  undefined2 *puVar1;
  int iVar2;
  undefined2 uStack_8;
  undefined1 uStack_6;
  byte bStack_5;
  
  iVar2 = (int)param_1;
  uRam017e1ddc = 1;
  uStack_8 = 0;
  uStack_6 = 7;
  bStack_5 = (byte)param_1 & 0xf;
  if (0xd < iVar2) {
    if (iVar2 == 0x1a) {
      puVar1 = &uStack_8;
      func_0x000290b8();
      if (puVar1 != (undefined2 *)0x0) {
        do {
          puVar1 = &uStack_8;
          func_0x00029368();
        } while (puVar1 == (undefined2 *)0x0);
      }
    }
    goto LAB_0002a854;
  }
  switch(iVar2) {
  case 0:
  case 4:
    puVar1 = &uStack_8;
    func_0x000290b8();
    if (puVar1 != (undefined2 *)0x0) {
      do {
      } while (sRam017f071a != 0);
    }
    goto LAB_0002a88c;
  case 1:
  case 5:
    if (cRam017f07c3 == '\0') goto LAB_0002a88c;
    func_0x00054e74();
    uRam00a00010 = 1;
    uRam00a00014 = 1;
    uRam00a009a4 = uRam00a009a4 | 0x20;
    cRam017f07c3 = '\0';
    func_0x0005a340();
    break;
  case 2:
    if (cRam017dd8b6 == '\0') goto LAB_0002a88c;
    cRam017dd8b6 = '\0';
    func_0x0002c528(0);
    break;
  case 9:
  case 0xd:
    if (cRam017f07c3 == '\0') {
      func_0x000290b8(&uStack_8);
      do {
        puVar1 = &uStack_8;
        func_0x00029368();
      } while (puVar1 == (undefined2 *)0x0);
      func_0x0008e62c(100);
      if (cRam017f078b == '\x01') {
        uRam00a00014 = 0x10;
      }
      else {
        uRam00a00014 = 0x11;
      }
      uRam00a00010 = 0;
      func_0x00054e74();
      func_0x0008e62c(0x15e);
      cRam017f07c3 = '\x01';
      goto LAB_0002a88c;
    }
    if (cRam017f078b == '\x01') {
      uRam00a00014 = 0x10;
      uRam00a00010 = 0;
      func_0x00054e74();
    }
    else {
      uRam00a00014 = 0x11;
      uRam00a00010 = 0;
      func_0x00054e74();
    }
    break;
  case 10:
    if (cRam017dd8b6 != '\x01') {
      cRam017dd8b6 = '\x01';
      puVar1 = &uStack_8;
      func_0x000290b8();
      if (puVar1 != (undefined2 *)0x0) {
        do {
          puVar1 = &uStack_8;
          func_0x00029368();
        } while (puVar1 == (undefined2 *)0x0);
        func_0x0008e62c(100);
        func_0x0008d008();
      }
      uRam017e1cec = 0x15e;
    }
    goto LAB_0002a88c;
  }
LAB_0002a854:
  puVar1 = &uStack_8;
  func_0x000290b8();
  if (puVar1 != (undefined2 *)0x0) {
    do {
      puVar1 = &uStack_8;
      func_0x00029368();
    } while (puVar1 == (undefined2 *)0x0);
  }
LAB_0002a88c:
  return CONCAT44(param_2,iVar2);
}

