// ---- UTNTX1_0002 @ 01e6:0002

undefined2 __stdcall16far UTNTX1_0002(int *param_1,undefined4 param_2,byte param_3)

{
  byte bVar1;
  uint uVar2;
  
  *param_1 = 0;
  bVar1 = 1;
  while( true ) {
    if (param_3 < bVar1) {
      return 2;
    }
    uVar2 = (uint)*(byte *)((int)param_2 + (uint)(byte)(bVar1 - 1));
    if ((uVar2 < 0x30) || (0x39 < uVar2)) break;
    *param_1 = *param_1 * 10 + (uVar2 - 0x30);
    bVar1 = bVar1 + 1;
    if (bVar1 == 0) {
      return 2;
    }
  }
  return 0xffff;
}


// ---- UTNTX1_0069 @ 01e6:0069

void __stdcall16far UTNTX1_0069(char *param_1,byte *param_2,uint param_3)

{
  char *pcVar1;
  char *pcVar2;
  byte bVar3;
  uint uVar4;
  char *pcVar5;
  char *pcVar6;
  undefined2 unaff_SS;
  char acStack_18 [16];
  byte local_8;
  byte local_7;
  uint local_6;
  
  if ((int)param_3 < 0) {
    local_7 = 0xff;
    param_3 = -param_3;
  }
  else {
    local_7 = 0;
  }
  local_6 = param_3;
  local_8 = 0xf;
  *param_2 = 0;
  while (bVar3 = local_8, 9 < local_6) {
    acStack_18[local_8] = (char)((ulong)local_6 % 10) + '0';
    local_6 = local_6 / 10;
    local_8 = local_8 - 1;
    *param_2 = *param_2 + 1;
  }
  acStack_18[local_8] = (char)local_6 + '0';
  *param_2 = *param_2 + 1;
  if ((local_7 & 1) != 0) {
    local_8 = bVar3 - 1;
    acStack_18[(byte)(bVar3 - 1)] = '-';
    *param_2 = *param_2 + 1;
  }
  pcVar5 = acStack_18 + local_8;
  pcVar6 = (char *)param_1;
  for (uVar4 = (uint)*param_2; uVar4 != 0; uVar4 = uVar4 - 1) {
    pcVar2 = pcVar6;
    pcVar6 = pcVar6 + 1;
    pcVar1 = pcVar5;
    pcVar5 = pcVar5 + 1;
    *pcVar2 = *pcVar1;
  }
  return;
}


// ---- UTNTX1_011f @ 01e6:011f

undefined2 __stdcall16far
UTNTX1_011f(undefined4 param_1,byte param_2,undefined1 param_3,byte param_4)

{
  byte bVar1;
  undefined2 uVar2;
  int iVar3;
  undefined2 uVar4;
  byte local_7;
  undefined2 local_6;
  
  uVar2 = DAT_01e6_0000;
  if ((param_4 < 2) || (0x10 < param_4)) {
    local_6 = 0xfffe;
  }
  else {
    local_6 = 2;
    local_7 = 1;
    do {
      iVar3 = (int)param_1;
      uVar4 = (undefined2)((ulong)param_1 >> 0x10);
      if (param_2 < local_7) break;
      LQ_DWORD_DIVIDE_0000();
      *(undefined1 *)(iVar3 + (uint)(byte)(param_2 - local_7)) = *(undefined1 *)0x0;
      LQ_DWORD_DIVIDE_0000();
      local_7 = local_7 + 1;
    } while (local_7 != 0);
    for (bVar1 = 0; (*(char *)(iVar3 + (uint)bVar1) == '0' && (bVar1 < (byte)(param_2 - 1)));
        bVar1 = bVar1 + 1) {
      *(undefined1 *)(iVar3 + (uint)bVar1) = param_3;
    }
  }
  return local_6;
}


