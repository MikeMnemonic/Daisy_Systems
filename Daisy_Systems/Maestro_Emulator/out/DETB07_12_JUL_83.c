// ---- DETB07_12_JUL_83_0002 @ 01bc:0002

undefined2 __stdcall16far DETB07_12_JUL_83_0002(int *param_1,int *param_2)

{
  int iVar1;
  int *piVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  piVar2 = (int *)param_2;
  if ((uint)piVar2[6] < (uint)piVar2[4]) {
    iVar1 = piVar2[1];
    *param_1 = piVar2[3] * piVar2[6] + *param_2;
    ((int *)param_1)[1] = iVar1;
    piVar2[6] = piVar2[6] + 1;
    uVar3 = 2;
  }
  else {
    uVar3 = 3;
  }
  return uVar3;
}


