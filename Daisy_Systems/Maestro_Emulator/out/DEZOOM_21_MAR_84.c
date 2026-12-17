// ---- FUN_00b7_0002 @ 00b7:0002

int FUN_00b7_0002(undefined2 *param_1,undefined4 param_2,undefined4 param_3)

{
  uint uVar1;
  int iVar2;
  uint uVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  uint local_a;
  uint local_8;
  undefined1 local_6 [4];
  
  iVar2 = DEIDSH_17_JAN_84_0430(local_6,unaff_SS,(int)param_3,(int)((ulong)param_3 >> 0x10));
  if (-1 < iVar2) {
    uVar4 = (undefined2)((ulong)param_2 >> 0x10);
    uVar3 = *(uint *)((int)param_2 + 6);
    uVar1 = *(uint *)(local_6._0_2_ + 0x18);
    local_8 = uVar3 / uVar1;
    if (uVar3 % uVar1 != 0) {
      local_8 = local_8 + 1;
    }
    uVar3 = *(uint *)((int)param_2 + 4);
    uVar1 = *(uint *)(local_6._0_2_ + 0x16);
    local_a = uVar3 / uVar1;
    if (uVar3 % uVar1 != 0) {
      local_a = local_a + 1;
    }
    uVar4 = UTARI2_0259(local_a,local_8);
    *param_1 = uVar4;
    uVar3 = SYSL_0090(local_6._0_2_,local_6._2_2_);
    if (uVar3 < 0x8000) {
      iVar2 = 2;
    }
    else {
      iVar2 = -0x136;
    }
  }
  return iVar2;
}


// ---- FUN_00b7_0091 @ 00b7:0091

undefined2 FUN_00b7_0091(undefined2 *param_1,undefined4 param_2,undefined4 param_3)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  undefined2 *puVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 local_8;
  undefined2 uVar7;
  
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  iVar3 = (int)param_2;
  cVar1 = *(char *)(iVar3 + *(int *)(iVar3 + 6) + 8);
  uVar6 = (undefined2)((ulong)param_3 >> 0x10);
  puVar4 = (undefined2 *)param_1;
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  if ((cVar1 == 'F') || (cVar1 == 'f')) {
    local_8 = DEFR16_15_MAR_84_0002(puVar4,uVar7,(int)param_3,uVar6);
  }
  else {
    cVar1 = *(char *)(iVar3 + *(int *)(iVar3 + 6) + 8);
    if ((cVar1 == 'B') || (cVar1 == 'b')) {
      uVar2 = *(undefined4 *)((int)param_3 + 6);
      uVar5 = (undefined2)((ulong)uVar2 >> 0x10);
      iVar3 = (int)uVar2;
      UTARI2_0002(0x12,iVar3,uVar5);
      *param_1 = *(undefined2 *)(iVar3 + 10);
      puVar4[1] = *(undefined2 *)(iVar3 + 0xc);
      puVar4[3] = *(undefined2 *)(iVar3 + 0x11);
      puVar4[2] = *(undefined2 *)(iVar3 + 0x13);
    }
    else {
      local_8 = 0xffff;
    }
  }
  return local_8;
}


// ---- DEZOOM_21_MAR_84_012a @ 00b7:012a

void __stdcall16far DEZOOM_21_MAR_84_012a(char param_1,undefined4 param_2)

{
  char *pcVar1;
  uint uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  uint local_1c;
  undefined1 *local_1a;
  undefined2 uVar5;
  undefined1 local_16 [8];
  int local_e;
  char *local_c;
  undefined2 local_a;
  int local_8;
  undefined2 uStack_6;
  
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  iVar3 = (int)param_2;
  uStack_6 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 0x24) >> 0x10);
  local_8 = (int)*(undefined4 *)(iVar3 + 0x24);
  if (*(int *)(local_8 + 2) != 0) {
    pcVar1 = (char *)*(undefined4 *)(iVar3 + 2);
    local_a = (undefined2)((ulong)pcVar1 >> 0x10);
    local_c = (char *)pcVar1;
    if (*pcVar1 == '\0') {
      if (param_1 == -1) {
        local_1c = 0xfeff;
      }
      else {
        local_1c = 0xfef9;
      }
    }
    else {
      local_1c = 2;
      local_1a = (undefined1 *)0x0;
      uVar2 = UTNTX1_0002(&local_e,unaff_SS,local_8 + *(int *)(local_8 + 6) + 8,uStack_6,
                          *(int *)(local_8 + 2) + -1);
      uVar5 = 0;
      if (0x7fff < uVar2) {
        local_1c = FUN_00b7_0091(local_16,unaff_SS,local_8,uStack_6,iVar3,uVar4);
        if (1 < (int)local_1c) {
          local_1c = FUN_00b7_0002(&local_e,unaff_SS,local_16,unaff_SS,iVar3,uVar4);
        }
        local_1a = local_16;
        uVar5 = unaff_SS;
      }
      if ((local_e == 0) || (0x7fff < local_1c)) {
        local_1c = 0xfef8;
      }
      else {
        uVar2 = DEIDSH_17_JAN_84_081b(local_1a,uVar5,local_e,iVar3,uVar4);
        if (0x7fff < uVar2) {
          local_1c = 0xfdf0;
        }
      }
    }
    if (0x7fff < local_1c) {
      DEHK07_31_OCT_83_0002(local_1c,iVar3,uVar4);
    }
  }
  return;
}


