// ---- DEEX05_09_MAY_84_0002 @ 0120:0002

void __stdcall16far
DEEX05_09_MAY_84_0002(undefined1 *param_1,undefined2 *param_2,undefined4 param_3,undefined4 param_4)

{
  int iVar1;
  undefined1 uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  
  iVar4 = (int)((ulong)param_4 >> 0x10);
  iVar1 = 0;
  iVar3 = (int)param_4;
  iVar5 = 0;
  iVar6 = 0;
  do {
    uVar2 = (undefined1)((uint)iVar1 >> 8);
    DEFI07_31_OCT_83_0002(CONCAT11(uVar2,0xff),CONCAT11(uVar2,3),iVar5,iVar6,(int)param_4,iVar4);
    if (iVar4 == 0 && iVar3 == 0) {
      *param_1 = 0xff;
      *param_2 = 0;
      return;
    }
    iVar1 = *(int *)(iVar3 + 0x12) * *(int *)(iVar3 + 0x14) * 2;
    iVar5 = iVar3;
    iVar6 = iVar4;
  } while (*(int *)(iVar3 + iVar1 + 0x16) != -1);
  uVar2 = 0xff;
  if (*(char *)(iVar3 + 4) != '\x01') {
    uVar2 = 0;
  }
  *param_1 = uVar2;
  DEEX02_12_JUL_83_0002
            ((undefined2 *)param_2,(int)((ulong)param_2 >> 0x10),(int)param_3,
             (int)((ulong)param_3 >> 0x10),iVar3,iVar4);
  return;
}


