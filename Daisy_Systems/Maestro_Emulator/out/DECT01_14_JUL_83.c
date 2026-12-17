// ---- DECT01_14_JUL_83_0002 @ 00fa:0002

int __stdcall16far DECT01_14_JUL_83_0002(undefined2 param_1,undefined4 param_2)

{
  undefined4 uVar1;
  undefined4 uVar2;
  int iVar3;
  undefined2 uVar4;
  
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  uVar1 = *(undefined4 *)((int)param_2 + 0x74);
  uVar2 = *(undefined4 *)((int)param_2 + 0x88);
  uVar4 = (undefined2)((ulong)uVar2 >> 0x10);
  iVar3 = (int)uVar2;
  DSHPTR_22_MAY_84_0002(param_1,iVar3,uVar4,(int)uVar1,(int)((ulong)uVar1 >> 0x10));
  return iVar3 + *(int *)(iVar3 + 1);
}


