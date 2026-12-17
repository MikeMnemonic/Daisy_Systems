// ---- DETB02_12_JUL_83_0002 @ 01b2:0002

int __stdcall16far
DETB02_12_JUL_83_0002
          (undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
          undefined2 param_5,undefined2 *param_6)

{
  int iVar1;
  undefined2 *puVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)param_6 >> 0x10);
  puVar2 = (undefined2 *)param_6;
  *param_6 = 0;
  puVar2[1] = 0;
  puVar2[2] = param_4;
  puVar2[3] = param_5;
  puVar2[4] = 0;
  puVar2[5] = 0;
  puVar2[6] = param_3;
  puVar2[7] = param_3;
  puVar2[8] = param_2;
  puVar2[9] = param_1;
  iVar1 = DETB01_12_JUL_83_0002(puVar2,uVar3);
  if (-1 < iVar1) {
    puVar2[6] = 0;
    iVar1 = 2;
  }
  return iVar1;
}


