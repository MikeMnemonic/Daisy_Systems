// ---- DEEX03_12_JUL_83_0002 @ 011c:0002

undefined4 __stdcall16far DEEX03_12_JUL_83_0002(undefined4 param_1)

{
  long lVar1;
  int iVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  lVar1 = (ulong)*(uint *)(iVar2 + 0x12) * (ulong)*(uint *)(iVar2 + 0x14);
  return CONCAT22((int)((ulong)lVar1 >> 0x10),*(undefined2 *)(iVar2 + (int)lVar1 * 2 + 0x16));
}


