// ---- DEFR06_12_JUL_83_0002 @ 0162:0002

void __stdcall16far DEFR06_12_JUL_83_0002(undefined2 param_1,undefined4 param_2)

{
  undefined4 uVar1;
  int iVar2;
  undefined2 uVar3;
  
  uVar1 = *(undefined4 *)((int)param_2 + 0x1a);
  uVar3 = (undefined2)((ulong)uVar1 >> 0x10);
  iVar2 = (int)uVar1;
  *(int *)(iVar2 + 0x33) = *(int *)(iVar2 + 0x33) + 1;
  return;
}


