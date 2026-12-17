// ---- DETB06_12_JUL_83_0002 @ 01ba:0002

undefined2 __stdcall16far DETB06_12_JUL_83_0002(uint param_1,int *param_2,int *param_3)

{
  int iVar1;
  int *piVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)param_3 >> 0x10);
  piVar2 = (int *)param_3;
  if (param_1 < (uint)piVar2[4]) {
    iVar1 = piVar2[1];
    *param_2 = param_1 * piVar2[3] + *param_3;
    ((int *)param_2)[1] = iVar1;
    uVar3 = 2;
  }
  else {
    uVar3 = 3;
  }
  return uVar3;
}


