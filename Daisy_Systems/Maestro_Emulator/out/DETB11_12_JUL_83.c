// ---- DETB11_12_JUL_83_0002 @ 01c4:0002

int __stdcall16far DETB11_12_JUL_83_0002(uint *param_1,int *param_2,int *param_3)

{
  uint uVar1;
  int iVar2;
  int *piVar3;
  undefined2 uVar4;
  int local_6;
  
  uVar1 = *param_1;
  uVar4 = (undefined2)((ulong)param_3 >> 0x10);
  piVar3 = (int *)param_3;
  piVar3[6] = uVar1;
  if (((uint)piVar3[5] <= uVar1) && (iVar2 = DETB01_12_JUL_83_0002(piVar3,uVar4), iVar2 < 0)) {
    return iVar2;
  }
  if (*param_1 < (uint)piVar3[4]) {
    local_6 = 2;
  }
  else {
    piVar3[4] = *param_1 + 1;
    local_6 = 5;
  }
  iVar2 = piVar3[1];
  *param_2 = piVar3[6] * piVar3[3] + *param_3;
  ((int *)param_2)[1] = iVar2;
  piVar3[6] = piVar3[6] + 1;
  return local_6;
}


