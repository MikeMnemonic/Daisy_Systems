// ---- DEOB11_06_JAN_84_0002 @ 01a0:0002

uint __stdcall16far DEOB11_06_JAN_84_0002(undefined1 param_1,undefined4 param_2)

{
  uint uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined1 in_CF;
  
  iVar2 = (int)param_2;
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  if (((CONCAT11(in_CF,param_1) >> 1 | CONCAT11(in_CF,param_1) << 8) & 0x100) == 0) {
    if (*(int *)(iVar2 + 5) == 0) {
      uVar1 = 0;
    }
    else {
      uVar1 = *(uint *)(iVar2 + 5) | 0x4000;
    }
  }
  else {
    uVar1 = *(uint *)(iVar2 + 5) & 0xbfff;
  }
  return uVar1;
}


