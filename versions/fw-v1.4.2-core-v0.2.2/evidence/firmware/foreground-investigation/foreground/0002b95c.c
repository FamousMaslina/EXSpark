
/* WARNING: Removing unreachable block (ram,0x0002bc84) */
/* WARNING: Removing unreachable block (ram,0x0002b95c) */
/* WARNING: Removing unreachable block (ram,0x0002bc68) */

undefined8 FUN_0002b95c(undefined4 param_1,undefined4 param_2)

{
  char cVar1;
  char cVar2;
  char cVar3;
  undefined2 *puVar4;
  byte bVar5;
  byte bVar6;
  undefined2 uStack_8;
  undefined1 uStack_6;
  undefined1 uStack_5;
  byte bStack_4;
  byte bStack_3;
  byte bStack_2;
  byte bStack_1;
  
  uStack_8 = 4;
  uStack_6 = 10;
  uStack_5 = 3;
  if (cRam017dd8fb == '\x01') {
    bVar6 = 0;
  }
  else {
    bVar6 = 0x80;
  }
  if (cRam017dd8c9 == '\0') {
    cVar1 = '\0';
  }
  else if (cRam017dd8c9 == '\x05') {
    cVar1 = '\x01';
  }
  else if (cRam017dd8c9 == '\x02') {
    cVar1 = '\x02';
  }
  else if (cRam017dd8c9 == '\x04') {
    cVar1 = '\x03';
  }
  else {
    cVar1 = '\0';
  }
  if (cRam017dd8a9 == '\0') {
    bVar5 = 0;
  }
  else if (cRam017dd8a9 == '\x01') {
    bVar5 = 1;
  }
  else if (cRam017dd8a9 == '\x04') {
    bVar5 = 2;
  }
  else if (cRam017dd8a9 == '\x02') {
    bVar5 = 3;
  }
  else if (cRam017dd8a9 == '\x03') {
    bVar5 = 4;
  }
  else {
    bVar5 = 0;
  }
  if (cRam017dd8b4 == '\x05') {
    cVar2 = '\0';
  }
  else if (cRam017dd8b4 == '\x03') {
    cVar2 = '\x01';
  }
  else {
    cVar2 = '\0';
  }
  if (cRam017e1dc7 == '\x01') {
    bStack_2 = 1;
  }
  else if (cRam017e1dc7 == '\x03') {
    bStack_2 = 2;
  }
  else {
    bStack_2 = 0;
  }
  if (cRam017dd8b7 == '\x01') {
    cVar3 = '\x01';
  }
  else if (cRam017dd8b7 == '\x02') {
    cVar3 = '\x02';
  }
  else {
    cVar3 = '\0';
  }
  bStack_4 = (byte)uRam017dd850 & 7 | (bRam017dd8d1 & 3) << 4 | cRam017dd8a0 << 7;
  bStack_3 = cVar1 << 6 | cVar3 << 4 | bVar5;
  bStack_2 = bStack_2 | (bRam017dd8fa & 1) << 2 | cVar2 << 7;
  bStack_1 = (byte)uRam017e1fd8 & 1 | (bRam017dd8dc & 1) << 1 | (bRam017dd8ca & 1) << 5 | bVar6;
  puVar4 = &uStack_8;
  func_0x000290b8();
  if (puVar4 != (undefined2 *)0x0) {
    do {
      puVar4 = &uStack_8;
      func_0x00029368();
    } while (puVar4 == (undefined2 *)0x0);
  }
  return CONCAT44(param_2,param_1);
}

