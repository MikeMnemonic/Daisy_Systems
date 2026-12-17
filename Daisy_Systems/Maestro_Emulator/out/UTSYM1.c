// ---- UTSYM1_0002 @ 01ec:0002

undefined2 __stdcall16far
UTSYM1_0002(undefined4 param_1,undefined4 param_2,byte param_3,undefined1 *param_4)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined2 uVar3;
  int iVar4;
  uint uVar5;
  undefined1 *puVar6;
  undefined1 *puVar7;
  undefined2 uVar8;
  
  uVar3 = DAT_01ec_0000;
  puVar6 = (undefined1 *)0x12;
  for (iVar4 = 0x13; iVar4 != 0; iVar4 = iVar4 + -1) {
    puVar1 = puVar6;
    puVar6 = puVar6 + 1;
    *puVar1 = 0;
  }
  uVar8 = (undefined2)((ulong)param_2 >> 0x10);
  uVar5 = *(uint *)((int)param_2 + 4);
  if (param_3 <= uVar5) {
    uVar5 = (uint)param_3;
  }
  puVar6 = (undefined1 *)param_4;
  puVar7 = (undefined1 *)0x12;
  for (; uVar5 != 0; uVar5 = uVar5 - 1) {
    puVar2 = puVar7;
    puVar7 = puVar7 + 1;
    puVar1 = puVar6;
    puVar6 = puVar6 + 1;
    *puVar2 = *puVar1;
  }
  iVar4 = SYML_0099((int)param_1,(int)((ulong)param_1 >> 0x10),0x12,uVar3,(int)param_2,uVar8);
  *(int *)0x0 = iVar4;
  if (iVar4 == -0x102) {
    uVar3 = 0x104;
  }
  else {
    uVar3 = 2;
  }
  return uVar3;
}


// ---- UTSYM1_01a6 @ 01ec:01a6

undefined1 __stdcall16far UTSYM1_01a6(char param_1)

{
  undefined1 uVar1;
  
  if (((param_1 == ' ') || (param_1 == '\r')) || (param_1 == '\t')) {
    uVar1 = 0xff;
  }
  else {
    uVar1 = 0;
  }
  return uVar1;
}


// ---- FUN_01ec_01c9 @ 01ec:01c9

uint FUN_01ec_01c9(undefined4 param_1)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  byte bVar4;
  uint local_4;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  if (*(uint *)(iVar2 + 1) < *(uint *)(iVar2 + 3)) {
    local_4 = *(uint *)(iVar2 + 1);
    do {
      bVar4 = *(uint *)(iVar2 + 3) < local_4;
      if ((bool)bVar4) {
        return 0xffff;
      }
      iVar1 = UTSYM1_01a6(*(undefined2 *)(iVar2 + local_4 + 5));
      if ((((uint)bVar4 << 7 | iVar1 << 8) & 0x100) != 0) {
        return local_4;
      }
      local_4 = local_4 + 1;
    } while (local_4 != 0);
  }
  return 0xffff;
}


// ---- FUN_01ec_0212 @ 01ec:0212

uint FUN_01ec_0212(undefined4 param_1)

{
  uint uVar1;
  uint uVar2;
  int iVar3;
  undefined2 uVar4;
  byte bVar5;
  
  while( true ) {
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    iVar3 = (int)param_1;
    uVar1 = *(uint *)(iVar3 + 1);
    bVar5 = uVar1 < *(uint *)(iVar3 + 3);
    if (!(bool)bVar5) {
      return uVar1;
    }
    uVar2 = UTSYM1_01a6(*(undefined2 *)(iVar3 + uVar1 + 5));
    uVar1 = ((uint)bVar5 << 8 | uVar2 & 0xff) >> 1;
    if (((uVar1 | uVar2 << 8) & 0x100) == 0) break;
    *(int *)(iVar3 + 1) = *(int *)(iVar3 + 1) + 1;
  }
  return uVar1 & 0xff;
}


