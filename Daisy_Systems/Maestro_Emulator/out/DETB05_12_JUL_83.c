// ---- DETB05_12_JUL_83_0002 @ 01b8:0002

undefined2 __stdcall16far DETB05_12_JUL_83_0002(int *param_1,int *param_2,int *param_3)

{
  int iVar1;
  int iVar2;
  int *piVar3;
  undefined2 uVar4;
  
  uVar4 = (undefined2)((ulong)param_3 >> 0x10);
  piVar3 = (int *)param_3;
  iVar1 = *param_1;
  iVar2 = piVar3[1];
  *param_2 = piVar3[3] * iVar1 + *param_3;
  ((int *)param_2)[1] = iVar2;
  piVar3[6] = iVar1 + 1;
  return 2;
}


