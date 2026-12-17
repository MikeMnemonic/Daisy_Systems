// ---- DEHK08_12_JUL_83_0002 @ 0184:0002

void __stdcall16far DEHK08_12_JUL_83_0002(undefined4 param_1)

{
  char *pcVar1;
  byte bVar2;
  uint uVar3;
  int iVar4;
  undefined2 uVar5;
  byte local_5;
  
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  local_5 = *(byte *)(iVar4 + 6);
  do {
    uVar3 = (uint)local_5;
    if ((*(int *)(iVar4 + 6) + *(int *)(iVar4 + 2)) - 1U < uVar3) {
      return;
    }
    bVar2 = *(byte *)(iVar4 + uVar3 + 8);
    if ((0x60 < bVar2) && (bVar2 < 0x7b)) {
      pcVar1 = (char *)(iVar4 + uVar3 + 8);
      *pcVar1 = *pcVar1 + -0x20;
    }
    local_5 = local_5 + 1;
  } while (local_5 != 0);
  return;
}


