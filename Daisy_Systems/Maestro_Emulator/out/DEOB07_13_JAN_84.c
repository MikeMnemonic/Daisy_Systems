// ---- DEOB07_13_JAN_84_0002 @ 0198:0002

int __stdcall16far DEOB07_13_JAN_84_0002(int param_1,undefined4 param_2,undefined4 param_3)

{
  int iVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  
  uVar4 = (undefined2)((ulong)param_3 >> 0x10);
  iVar1 = (int)param_3;
  uVar5 = (undefined2)((ulong)*(undefined4 *)(iVar1 + 2) >> 0x10);
  iVar2 = (int)*(undefined4 *)(iVar1 + 2);
  if (4 < *(byte *)(iVar2 + 0x13)) {
    return -0x1af;
  }
  iVar3 = (int)param_2;
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
                    /* WARNING: Switch is manually overridden */
  switch(*(undefined1 *)(iVar2 + 0x13)) {
  case 0:
    iVar2 = *(int *)(iVar3 + 10);
    uVar5 = *(undefined2 *)(iVar3 + 0xc);
    break;
  case 1:
    iVar2 = *(int *)(iVar3 + 10) - param_1;
    uVar5 = *(undefined2 *)(iVar3 + 0xc);
    break;
  case 2:
    uVar5 = *(undefined2 *)(iVar3 + 10);
    iVar2 = *(int *)(iVar3 + 0xc);
    goto LAB_0198_00c4;
  case 3:
    uVar5 = *(undefined2 *)(iVar3 + 10);
    iVar2 = *(int *)(iVar3 + 0xc) - param_1;
LAB_0198_00c4:
    iVar1 = DEHK06_17_FEB_84_004e(1,param_1,iVar2,uVar5,iVar1,uVar4);
    if (iVar1 < 0) {
      return iVar1;
    }
    *(undefined2 *)(iVar3 + 0x12) = 1;
    *(int *)(iVar3 + 0x14) = param_1;
    *(undefined1 *)(iVar3 + 0x11) = 2;
    goto LAB_0198_00ea;
  }
  iVar1 = DEHK06_17_FEB_84_004e(param_1,1,uVar5,iVar2,iVar1,uVar4);
  if (-1 < iVar1) {
    *(int *)(iVar3 + 0x12) = param_1;
    *(undefined2 *)(iVar3 + 0x14) = 1;
    *(undefined1 *)(iVar3 + 0x11) = 1;
LAB_0198_00ea:
    iVar1 = 2;
  }
  return iVar1;
}


