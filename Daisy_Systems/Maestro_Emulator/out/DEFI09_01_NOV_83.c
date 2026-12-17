// ---- DEFI09_01_NOV_83_0002 @ 0134:0002

undefined2 __stdcall16far
DEFI09_01_NOV_83_0002(uint *param_1,int *param_2,uint *param_3,undefined4 param_4)

{
  uint uVar1;
  undefined2 uVar2;
  int *piVar3;
  int iVar4;
  int iVar5;
  
  piVar3 = (int *)param_2;
  uVar2 = (undefined2)((ulong)param_2 >> 0x10);
  if (*param_3 == 0) {
    iVar5 = (int)((ulong)param_4 >> 0x10);
    iVar4 = (int)param_4;
    DEFI07_31_OCT_83_0002(0xff,6,0,0,iVar4,iVar5);
    if ((iVar5 == 0 && iVar4 == 0) ||
       (uVar1 = *(int *)(iVar4 + 0x10) << 1, *param_1 = uVar1, uVar1 < 2)) {
      return 0xfe4a;
    }
    *param_2 = iVar4 + 0xb;
    piVar3[1] = iVar5;
  }
  if (*param_3 < *param_1) {
    iVar4 = piVar3[1];
    *param_2 = *param_2 + 7;
    piVar3[1] = iVar4;
    *param_3 = *param_3 + 1;
    uVar2 = 2;
  }
  else {
    uVar2 = 0xfe5e;
  }
  return uVar2;
}


