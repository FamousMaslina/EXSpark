
/* WARNING: Removing unreachable block (ram,0x0002c044) */
/* WARNING: Removing unreachable block (ram,0x0002bfc4) */
/* WARNING: Removing unreachable block (ram,0x0002c028) */

ulonglong FUN_0002bfc4(undefined4 param_1,undefined4 param_2)

{
  undefined2 *puVar1;
  undefined2 uStack_8;
  undefined1 uStack_6;
  undefined1 uStack_5;
  undefined1 uStack_4;
  undefined1 uStack_3;
  undefined1 uStack_2;
  undefined1 uStack_1;
  
  uStack_8 = 4;
  uStack_6 = 0xc;
  uStack_5 = (undefined1)param_2;
  uStack_4 = (undefined1)((uint)param_1 >> 0x18);
  uStack_3 = (undefined1)((uint)param_1 >> 0x10);
  uStack_2 = (undefined1)((uint)param_1 >> 8);
  uStack_1 = (undefined1)param_1;
  puVar1 = &uStack_8;
  func_0x000290b8();
  if (puVar1 != (undefined2 *)0x0) {
    do {
      puVar1 = &uStack_8;
      func_0x00029368();
    } while (puVar1 == (undefined2 *)0x0);
  }
  return CONCAT44(param_2,param_1) & 0xffffffffff;
}

