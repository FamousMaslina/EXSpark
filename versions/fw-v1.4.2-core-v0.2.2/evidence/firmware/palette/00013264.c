
/* WARNING: Removing unreachable block (ram,0x00013264) */
/* WARNING: Removing unreachable block (ram,0x000133cc) */

undefined8 FUN_00013264(byte param_1,byte *param_2)

{
  uint uVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  
  if ((param_1 == 0) || (7 < param_1)) {
    uVar4 = 0xffffffff;
  }
  else {
    uVar1 = (uint)*param_2;
    iVar2 = (int)(char)param_2[2];
    iVar3 = (int)(char)param_2[1];
    switch(param_1) {
    case 1:
      uRam00a00430 = uVar1;
      iRam00a00450 = iVar2;
      iRam00a00470 = iVar3;
      break;
    case 2:
      uRam00a00434 = uVar1;
      iRam00a00454 = iVar2;
      iRam00a00474 = iVar3;
      break;
    case 3:
      uRam00a00438 = uVar1;
      iRam00a00458 = iVar2;
      iRam00a00478 = iVar3;
      break;
    case 4:
      uRam00a0043c = uVar1;
      iRam00a0045c = iVar2;
      iRam00a0047c = iVar3;
      break;
    case 5:
      uRam00a00440 = uVar1;
      iRam00a00460 = iVar2;
      iRam00a00480 = iVar3;
      break;
    case 6:
      uRam00a00444 = uVar1;
      iRam00a00464 = iVar2;
      iRam00a00484 = iVar3;
      break;
    case 7:
      uRam00a00448 = uVar1;
      iRam00a00468 = iVar2;
      iRam00a00488 = iVar3;
    }
    uVar4 = 0;
  }
  return CONCAT44(param_2,uVar4);
}

