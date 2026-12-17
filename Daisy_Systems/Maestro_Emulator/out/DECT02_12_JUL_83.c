// ---- DECT02_12_JUL_83_0002 @ 00fc:0002

void __stdcall16far DECT02_12_JUL_83_0002(undefined4 param_1)

{
  undefined4 uVar1;
  uint uVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  uint local_e;
  
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  uVar1 = *(undefined4 *)(iVar5 + 0x74);
  uVar2 = (uint)uVar1;
  uVar3 = uVar2;
  if (*(int *)(iVar5 + 0x7c) != 0) {
    local_e = 0;
    do {
      uVar3 = *(int *)(iVar5 + 0x7c) - 1;
      if (uVar3 < local_e) break;
      uVar3 = local_e * 0x1a;
      *(undefined2 *)(uVar2 + uVar3 + 0x16) = 0;
      local_e = local_e + 1;
    } while (local_e != 0);
  }
  iVar4 = FUN_00fc_0084(CONCAT11((char)(uVar3 >> 8),2),iVar5,uVar6);
  if (-1 < iVar4) {
    FUN_00fc_0084(5,iVar5,uVar6);
  }
  return;
}


// ---- FUN_00fc_0084 @ 00fc:0084

undefined2 FUN_00fc_0084(undefined2 param_1,undefined4 param_2)

{
  int *piVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined2 unaff_SS;
  int local_8;
  int iStack_6;
  undefined2 local_4;
  
  iVar5 = (int)((ulong)param_2 >> 0x10);
  iVar3 = (int)param_2;
  uVar2 = *(undefined4 *)(iVar3 + 0x74);
  local_8 = 0;
  iStack_6 = 0;
  local_4 = 0;
  while( true ) {
    iVar4 = iVar3;
    DEFI10_14_MAY_84_0002(param_1,iVar3,iVar5,&local_4,unaff_SS,local_8,iStack_6);
    if (iVar5 == 0 && iVar4 == 0) {
      return 2;
    }
    if (*(uint *)(iVar3 + 0x7c) <= *(uint *)(iVar4 + 0x20)) break;
    piVar1 = (int *)((int)uVar2 + *(int *)(iVar4 + 0x20) * 0x1a + 0x16);
    *piVar1 = *piVar1 + 1;
    local_8 = iVar4;
    iStack_6 = iVar5;
  }
  return 0xfe51;
}


