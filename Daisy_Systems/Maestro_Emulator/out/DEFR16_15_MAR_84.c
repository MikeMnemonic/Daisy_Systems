// ---- DEFR16_15_MAR_84_0002 @ 0178:0002

undefined2 __stdcall16far DEFR16_15_MAR_84_0002(undefined1 *param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  int iVar2;
  int iVar3;
  undefined1 *puVar4;
  undefined1 *puVar5;
  undefined2 uVar6;
  int iVar7;
  undefined2 unaff_SS;
  undefined1 local_a [2];
  int local_8;
  int iStack_6;
  
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  puVar4 = (undefined1 *)param_1;
  puVar5 = puVar4;
  for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
    puVar1 = puVar5;
    puVar5 = puVar5 + 1;
    *puVar1 = 0;
  }
  iVar7 = (int)((ulong)param_2 >> 0x10);
  iVar3 = (int)param_2;
  iVar2 = iVar3;
  DEFI10_14_MAY_84_0002(CONCAT11((char)((uint)local_a >> 8),0xff),iVar3,iVar7,local_a,unaff_SS,0,0);
  local_8 = iVar2;
  while (iVar7 != 0 || local_8 != 0) {
    if (*(uint *)(puVar4 + 6) < (uint)(*(int *)(local_8 + 8) + *(int *)(local_8 + 0xe))) {
      *(int *)(puVar4 + 6) = *(int *)(local_8 + 8) + *(int *)(local_8 + 0xe);
    }
    if (*(uint *)(puVar4 + 4) < (uint)(*(int *)(local_8 + 10) + *(int *)(local_8 + 0xc))) {
      *(int *)(puVar4 + 4) = *(int *)(local_8 + 10) + *(int *)(local_8 + 0xc);
    }
    iVar2 = iVar3;
    iStack_6 = iVar7;
    DEFI10_14_MAY_84_0002
              (CONCAT11((char)((uint)local_a >> 8),0xff),iVar3,iVar7,local_a,unaff_SS,local_8,iVar7)
    ;
    local_8 = iVar2;
  }
  return 2;
}


