// ---- DESCR2_12_JAN_84_0002 @ 0087:0002

uint __stdcall16far DESCR2_12_JAN_84_0002(undefined2 *param_1,undefined4 param_2)

{
  uint uVar1;
  int iVar2;
  int iVar3;
  undefined1 *puVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 unaff_SS;
  char local_27;
  byte local_26 [2];
  uint local_24;
  undefined2 local_22;
  undefined2 local_20;
  undefined2 local_1e;
  undefined2 local_1c;
  undefined1 *local_16;
  undefined1 local_12 [4];
  undefined4 local_e;
  undefined4 local_a;
  undefined2 local_6;
  
  uVar9 = DAT_0087_0000;
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  local_e = *(undefined4 *)(iVar2 + 10);
  local_a = *(undefined4 *)(iVar2 + 2);
  DESING_18_JAN_85_01ed(iVar2,uVar6);
  local_1c = *(undefined2 *)0x3;
  local_1e = *(undefined2 *)0x7;
  local_20 = *(undefined2 *)0x17;
  local_22 = *(undefined2 *)0xb;
  local_26[1] = 0xff;
  local_24 = DECNFG_21_JUN_84_0239(local_26,unaff_SS,0x42,0x26,uVar9,iVar2,uVar6);
  if (-1 < (int)local_24) {
    local_24 = DEMENU_27_MAR_84_0d6e(&local_27,unaff_SS,iVar2,uVar6);
  }
  if (local_24 < 0x8000) {
    *(int *)0x3 = *(int *)0x3 + (uint)local_26[0];
    uVar1 = *(int *)0x7 - (uint)local_26[0];
    *(uint *)0x7 = uVar1;
    *(uint *)0x17 = uVar1 / 2;
    if (local_27 == -1) {
      *(int *)0xb = *(int *)0xb - (uint)local_26[0];
    }
    uVar7 = (undefined2)((ulong)local_a >> 0x10);
    iVar3 = (int)local_a;
    uVar8 = (undefined2)((ulong)local_e >> 0x10);
    iVar5 = (int)local_e;
    *(undefined1 *)(iVar5 + 0x1a) = *(undefined1 *)(iVar3 + 0x58);
    *(undefined1 *)(iVar5 + 0x1b) = *(undefined1 *)(iVar3 + 0x59);
    *(undefined2 *)(iVar5 + 0x10) = 0xc;
    *(undefined2 *)(iVar5 + 0x1c) = 0;
    *(undefined2 *)(iVar5 + 0x1e) = uVar9;
    local_24 = SYSL_0012(iVar5,uVar8,*(undefined2 *)(iVar3 + 0x52));
    *(undefined2 *)0x3 = local_1c;
    *(undefined2 *)0x7 = local_1e;
    *(undefined2 *)0x17 = local_20;
    *(undefined2 *)0xb = local_22;
    if (((int)local_24 < 0) || (0x7fff < *(uint *)((int)local_e + 0x18))) {
      local_24 = 0xfe69;
    }
    else {
      *(undefined1 *)(iVar2 + 0x118) = 0xff;
      FUN_0087_0200(iVar2,uVar6);
      uVar1 = SYSL_005a(0,&local_6,unaff_SS);
      if (uVar1 < 0x8000) {
        local_24 = SYSL_0009(local_6,1,0xb,0x2a,local_12,unaff_SS);
        if (local_24 < 0x8000) {
          uVar9 = local_12._2_2_;
          iVar2 = local_12._0_2_;
          *(undefined1 *)(iVar2 + 0x1a) = 1;
          *(undefined1 *)(iVar2 + 0x1b) = 0;
          *(undefined1 *)(iVar2 + 0x1c) = 0;
          *(undefined2 *)(iVar2 + 0x1d) = 0;
          *(undefined2 *)(iVar2 + 0x22) = 0xffff;
          uVar1 = SYSL_0087(0,0xf,0,&local_16,unaff_SS);
          if (uVar1 < 0x8000) {
            uVar9 = (undefined2)((ulong)local_16 >> 0x10);
            puVar4 = (undefined1 *)local_16;
            *local_16 = 3;
            *(undefined2 *)(puVar4 + 7) = local_6;
            *(int *)(puVar4 + 0xb) = local_12._0_2_;
            *(int *)(puVar4 + 0xd) = local_12._2_2_;
            *(undefined2 *)(puVar4 + 9) = 0;
            *(undefined2 *)(puVar4 + 3) = 0;
            *(undefined2 *)(puVar4 + 5) = 0;
            puVar4[3] = 0xfd;
            *param_1 = puVar4;
            ((undefined2 *)param_1)[1] = uVar9;
            local_24 = 2;
          }
          else {
            local_24 = 0xfeee;
          }
        }
        else {
          local_24 = 0xfe73;
        }
      }
      else {
        local_24 = 0xfe75;
      }
    }
  }
  return local_24;
}


// ---- FUN_0087_0200 @ 0087:0200

void FUN_0087_0200(undefined4 param_1)

{
  int iVar1;
  int iVar2;
  uint uVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  uVar6 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 10) >> 0x10);
  iVar1 = (int)*(undefined4 *)(iVar4 + 10);
  uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 2) >> 0x10);
  iVar2 = (int)*(undefined4 *)(iVar4 + 2);
  *(undefined2 *)(iVar1 + 0x10) = 1;
  *(undefined1 *)(iVar1 + 0x1a) = *(undefined1 *)(iVar2 + 0x58);
  *(undefined1 *)(iVar1 + 0x1b) = *(undefined1 *)(iVar2 + 0x59);
  *(undefined1 *)(iVar1 + 0x1c) = 1;
  uVar3 = SYSL_0012(iVar1,uVar6,*(undefined2 *)(iVar2 + 0x52));
  if (0x7fff < uVar3) {
    DEHK07_31_OCT_83_0002(0xfe69,iVar4,uVar5);
  }
  if (0x7fff < *(uint *)(iVar1 + 0x18)) {
    DEHK07_31_OCT_83_0002(0xfe68,iVar4,uVar5);
  }
  return;
}


// ---- DESCR2_12_JAN_84_028a @ 0087:028a

undefined2 __stdcall16far DESCR2_12_JAN_84_028a(undefined1 *param_1,char *param_2)

{
  char *pcVar1;
  char *pcVar2;
  byte bVar3;
  undefined2 uVar4;
  uint uVar5;
  uint uVar6;
  char *pcVar7;
  char *pcVar8;
  undefined2 uVar9;
  undefined2 unaff_SS;
  bool bVar10;
  char *local_8;
  
  uVar4 = DAT_0087_0000;
  *param_1 = 0;
  if (param_2._2_2_ == 0 && (char *)param_2 == (char *)0x0) {
    uVar5 = CMDL_0012(&local_8,unaff_SS,3);
    if (0x7fff < uVar5) {
      return 0xfe15;
    }
  }
  else {
    local_8 = param_2;
  }
  uVar9 = (undefined2)((ulong)local_8 >> 0x10);
  pcVar7 = (char *)local_8;
  if ((((*local_8 == '\b') && (pcVar7[3] == '\0')) && (bVar3 = pcVar7[9], bVar3 <= *(byte *)0x1c))
     && (bVar10 = bVar3 == 3, 2 < bVar3)) {
    pcVar7 = pcVar7 + 10;
    pcVar8 = (char *)0x1d;
    uVar5 = (uint)bVar3;
    do {
      uVar6 = uVar5;
      uVar5 = uVar6;
      if (uVar6 == 0) goto LAB_0087_0301;
      do {
        if (uVar5 == 0) break;
        uVar5 = uVar5 - 1;
        pcVar2 = pcVar8;
        pcVar8 = pcVar8 + 1;
        pcVar1 = pcVar7;
        pcVar7 = pcVar7 + 1;
        bVar10 = *pcVar1 == *pcVar2;
      } while (bVar10);
    } while (bVar10);
    uVar6 = uVar6 - uVar5;
LAB_0087_0301:
    if (uVar6 == 0) {
      *param_1 = 0xff;
    }
  }
  return 2;
}


// ---- DESCR2_12_JAN_84_0319 @ 0087:0319

undefined2 __stdcall16far DESCR2_12_JAN_84_0319(undefined4 param_1)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  uVar1 = *(undefined4 *)((int)param_1 + 2);
  uVar5 = (undefined2)((ulong)uVar1 >> 0x10);
  iVar2 = (int)uVar1;
  uVar1 = *(undefined4 *)((int)param_1 + 10);
  uVar4 = (undefined2)((ulong)uVar1 >> 0x10);
  iVar3 = (int)uVar1;
  *(undefined2 *)(iVar3 + 0x10) = 0x1c;
  *(undefined1 *)(iVar3 + 0x1a) = *(undefined1 *)(iVar2 + 0x58);
  *(undefined1 *)(iVar3 + 0x1b) = *(undefined1 *)(iVar2 + 0x59);
  *(undefined1 *)(iVar3 + 0x1c) = 0xff;
  iVar2 = SYSL_0012(iVar3,uVar4,*(undefined2 *)(iVar2 + 0x52));
  if ((iVar2 < 0) || (0x7fff < *(uint *)(iVar3 + 0x18))) {
    uVar4 = 0xfe69;
  }
  else {
    uVar4 = 2;
  }
  return uVar4;
}


