// ---- DETB12_12_JUL_83_0002 @ 01c6:0002

int __stdcall16far DETB12_12_JUL_83_0002(int *param_1,int *param_2)

{
  int iVar1;
  int iVar2;
  uint uVar3;
  int *piVar4;
  undefined2 uVar5;
  
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  piVar4 = (int *)param_2;
  if (((uint)piVar4[5] <= (uint)piVar4[6]) &&
     (iVar2 = DETB01_12_JUL_83_0002(piVar4,uVar5), iVar2 < 0)) {
    return iVar2;
  }
  iVar2 = piVar4[6];
  iVar1 = piVar4[1];
  *param_1 = iVar2 * piVar4[3] + *param_2;
  ((int *)param_1)[1] = iVar1;
  uVar3 = iVar2 + 1;
  piVar4[6] = uVar3;
  if ((uint)piVar4[4] < uVar3) {
    piVar4[4] = uVar3;
    iVar2 = 5;
  }
  else {
    iVar2 = 2;
  }
  return iVar2;
}


