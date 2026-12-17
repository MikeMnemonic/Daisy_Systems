// ---- FUN_0099_0002 @ 0099:0002

undefined2 FUN_0099_0002(undefined4 param_1)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 local_8;
  undefined2 local_6;
  undefined2 uStack_4;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(int *)(iVar1 + 1) == *(int *)(iVar1 + 6)) {
    *(undefined2 *)(iVar1 + 6) = 0;
LAB_0099_0081:
    uVar3 = 2;
  }
  else if (*(int *)(iVar1 + 1) == 0x12) {
    local_8 = *(uint *)(iVar1 + 1);
    do {
      if (*(uint *)(iVar1 + 6) <= local_8) {
        if (*(uint *)(iVar1 + 6) != local_8) goto LAB_0099_0067;
        uVar4 = (undefined2)((ulong)_local_6 >> 0x10);
        if (*(char *)((int)_local_6 + 3) == '\0') {
          *(int *)(iVar1 + 6) = *(int *)(iVar1 + 6) - *(int *)((int)_local_6 + 1);
        }
        goto LAB_0099_0081;
      }
      iVar2 = iVar1;
      UTARI2_0002(local_8,iVar1,uVar3);
      _local_6 = CONCAT22(uVar3,iVar2);
      local_8 = local_8 + *(int *)(iVar2 + 1);
    } while (*(int *)(iVar2 + 1) != 0);
    uVar3 = 0xfe51;
  }
  else {
LAB_0099_0067:
    uVar3 = 0xfe4a;
  }
  return uVar3;
}


// ---- FUN_0099_008a @ 0099:008a

undefined2 FUN_0099_008a(int param_1,undefined1 *param_2)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined2 uVar3;
  
  if (param_1 != 0) {
    uVar3 = (undefined2)((ulong)param_2 >> 0x10);
    puVar1 = (undefined1 *)param_2;
    puVar2 = puVar1;
    UTARI2_0002(*(undefined2 *)(puVar1 + 6),puVar1,uVar3);
    *puVar2 = 4;
    *(int *)(puVar2 + 1) = param_1;
    puVar2[3] = 0;
    *(int *)(puVar1 + 6) = *(int *)(puVar1 + 6) + param_1;
  }
  return 2;
}


// ---- FUN_0099_00cc @ 0099:00cc

uint FUN_0099_00cc(int *param_1,uint param_2,uint param_3,undefined4 param_4)

{
  uint uVar1;
  int iVar2;
  int iVar3;
  uint local_c;
  
  local_c = 0;
  while( true ) {
    if (param_3 <= local_c) {
      return local_c & 0xff00;
    }
    iVar3 = (int)((ulong)param_4 >> 0x10);
    iVar2 = (int)param_4;
    DEFI08_31_OCT_83_0002(iVar2,iVar3,local_c);
    *param_1 = iVar2;
    ((int *)param_1)[1] = iVar3;
    uVar1 = *(uint *)(iVar2 + 9);
    if ((uVar1 != *(uint *)(iVar2 + 5)) && ((uVar1 == param_2 || (param_2 + 0x12 <= uVar1)))) break;
    local_c = local_c + 1;
  }
  return CONCAT11((char)(uVar1 >> 8),0xff);
}


// ---- FUN_0099_0129 @ 0099:0129

undefined2 FUN_0099_0129(undefined1 *param_1,undefined1 *param_2)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  int iVar3;
  undefined1 *puVar4;
  int iVar5;
  undefined1 *puVar6;
  undefined1 *puVar7;
  undefined1 *puVar8;
  undefined1 *puVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  
  uVar10 = (undefined2)((ulong)param_2 >> 0x10);
  puVar4 = (undefined1 *)param_2;
  puVar6 = puVar4;
  UTARI2_0002(*(int *)(puVar4 + 3) - (*(int *)(puVar4 + 9) + 1),puVar4,uVar10);
  uVar11 = (undefined2)((ulong)param_1 >> 0x10);
  puVar7 = (undefined1 *)param_1;
  puVar8 = puVar7;
  puVar9 = puVar6;
  for (iVar5 = *(int *)(puVar7 + 6); iVar5 != 0; iVar5 = iVar5 + -1) {
    puVar2 = puVar9;
    puVar9 = puVar9 + 1;
    puVar1 = puVar8;
    puVar8 = puVar8 + 1;
    *puVar2 = *puVar1;
  }
  iVar5 = *(int *)(puVar4 + 9);
  iVar3 = *(int *)(puVar7 + 6);
  *(int *)(puVar4 + 9) = iVar5 - iVar3;
  *(int *)(puVar4 + 0xb) = *(int *)(puVar4 + 0xb) + 1;
  if (iVar5 - iVar3 != 0) {
    UTARI2_0002(*(undefined2 *)(puVar7 + 6),puVar6,uVar10);
    *puVar7 = 4;
    puVar7[5] = 0;
    *(undefined2 *)(puVar7 + 3) = 0;
    uVar10 = *(undefined2 *)(puVar4 + 9);
    *(undefined2 *)(puVar7 + 6) = uVar10;
    *(undefined2 *)(puVar7 + 1) = uVar10;
  }
  return 2;
}


// ---- FUN_0099_01c1 @ 0099:01c1

undefined2 FUN_0099_01c1(undefined2 *param_1,undefined1 *param_2,undefined1 *param_3)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  int iVar4;
  undefined1 *puVar5;
  undefined1 *puVar6;
  int iVar7;
  int iVar8;
  
  iVar7 = (int)((ulong)param_3 >> 0x10);
  puVar3 = (undefined1 *)param_3;
  puVar5 = puVar3;
  UTARI2_0002(*(undefined2 *)(puVar3 + 7),puVar3,iVar7);
  *param_1 = *(undefined2 *)(puVar3 + 7);
  iVar8 = (int)((ulong)param_2 >> 0x10);
  puVar6 = (undefined1 *)param_2;
  iVar4 = *(int *)(puVar6 + 6);
  *(int *)(puVar3 + 7) = *(int *)(puVar3 + 7) + iVar4;
  *(int *)(puVar3 + 0xb) = *(int *)(puVar3 + 0xb) + 1;
  if (iVar8 != iVar7 || puVar6 != puVar5) {
    for (; iVar4 != 0; iVar4 = iVar4 + -1) {
      puVar2 = puVar5;
      puVar5 = puVar5 + 1;
      puVar1 = puVar6;
      puVar6 = puVar6 + 1;
      *puVar2 = *puVar1;
    }
  }
  return 2;
}


// ---- FUN_0099_0221 @ 0099:0221

int FUN_0099_0221(undefined2 param_1,undefined1 *param_2)

{
  int iVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  byte bVar6;
  int local_1a;
  uint local_18;
  undefined1 local_16 [4];
  undefined2 local_12;
  uint local_10;
  undefined1 *local_e;
  undefined2 uStack_c;
  undefined1 *local_6;
  undefined2 uStack_4;
  
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  puVar2 = (undefined1 *)param_2;
  puVar3 = puVar2;
  DEFI08_31_OCT_83_0002(puVar2,uVar4,param_1);
  local_18 = *(uint *)(puVar3 + 1);
  *(uint *)(puVar3 + 7) = local_18;
  *(undefined2 *)(puVar3 + 0xb) = 0;
  local_10 = local_18;
  local_e = puVar3;
  uStack_c = uVar4;
  do {
    uVar5 = uStack_c;
    if (*(int *)(local_e + 3) - 1U <= local_10) {
      if (*(int *)(local_e + 3) - 1U != local_10) {
        return -0x1b5;
      }
      iVar1 = *(int *)(local_e + 3) - (*(int *)(local_e + 7) + 1);
      *(int *)(local_e + 9) = iVar1;
      *(undefined2 *)(local_e + 7) = 0;
      if (iVar1 != 0) {
        if (*(uint *)(local_e + 9) < 0x12) {
          _local_6 = (undefined1 *)CONCAT22(uStack_c,local_e + local_18);
          FUN_0099_008a(*(uint *)(local_e + 9),local_e + local_18,uStack_c);
          *(undefined2 *)(local_e + 9) = 0;
        }
        else {
          puVar3 = local_e;
          UTARI2_0002(*(int *)(local_e + 3) - (*(int *)(local_e + 9) + 1),local_e,uStack_c);
          *puVar3 = 4;
          puVar3[5] = 0;
          *(undefined2 *)(puVar3 + 3) = 0;
          uVar4 = *(undefined2 *)(local_e + 9);
          *(undefined2 *)(puVar3 + 6) = uVar4;
          *(undefined2 *)(puVar3 + 1) = uVar4;
        }
      }
      return 2;
    }
    puVar3 = local_e;
    UTARI2_0002(local_10,local_e,uStack_c);
    _local_6 = (undefined1 *)CONCAT22(uVar5,puVar3);
    local_10 = local_10 + *(int *)(puVar3 + 6);
    if (*(int *)(puVar3 + 6) == 0) {
      return -0x1b6;
    }
    local_12 = *(undefined2 *)(puVar3 + 6);
    iVar1 = FUN_0099_0002(puVar3,uVar5,puVar2,uVar4);
    if (iVar1 != 2) {
      return iVar1;
    }
    bVar6 = 0;
    local_1a = 2;
    if (*(int *)((undefined1 *)_local_6 + 6) != 0) {
      iVar1 = FUN_0099_00cc(local_16,unaff_SS,*(int *)((undefined1 *)_local_6 + 6),param_1,puVar2,
                            uVar4);
      uVar5 = (undefined2)((ulong)_local_6 >> 0x10);
      if ((((uint)bVar6 << 7 | iVar1 << 8) & 0x100) == 0) {
        local_1a = FUN_0099_01c1(&local_18,unaff_SS,(undefined1 *)_local_6,uVar5,local_e,uStack_c);
      }
      else {
        local_1a = FUN_0099_0129((undefined1 *)_local_6,uVar5,local_16._0_2_,local_16._2_2_);
      }
    }
  } while (local_1a == 2);
  return local_1a;
}


// ---- DEUPDT_28_JAN_84_0393 @ 0099:0393

int __stdcall16far DEUPDT_28_JAN_84_0393(undefined4 param_1)

{
  undefined4 uVar1;
  ulong uVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  int iVar6;
  char *pcVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined1 auStack_100 [208];
  undefined2 uStack_30;
  undefined2 uStack_2e;
  undefined1 *puStack_2c;
  int iStack_2a;
  undefined2 uStack_28;
  uint *puStack_26;
  int local_1e;
  int local_1c;
  uint local_1a;
  char *local_18;
  undefined2 local_16;
  char *local_14;
  int local_10;
  undefined2 uStack_e;
  int local_c;
  undefined2 uStack_a;
  undefined4 local_8;
  
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  iVar6 = (int)param_1;
  local_8 = *(undefined4 *)(iVar6 + 2);
  local_c = iVar6 + 0x60;
  uStack_e = (undefined2)((ulong)*(undefined4 *)(iVar6 + 0x60) >> 0x10);
  local_10 = (int)*(undefined4 *)(iVar6 + 0x60);
  *(undefined2 *)(iVar6 + 0x140) = 0;
  *(undefined2 *)(iVar6 + 0x142) = 0;
  if (*(int *)(iVar6 + 0x68) != 0) {
    puStack_26 = (uint *)0x99;
    uStack_a = uVar8;
    for (local_1a = 0; local_1a < *(uint *)(local_c + 8); local_1a = local_1a + 1) {
      if (*(char *)(local_10 + local_1a * 5) != '\x02') {
        return -0x1b4;
      }
      local_14 = (char *)*(undefined4 *)(local_10 + local_1a * 5 + 1);
      uVar9 = (undefined2)((ulong)local_14 >> 0x10);
      pcVar7 = (char *)local_14;
      if (*local_14 != '\x04') {
        return -0x1b5;
      }
      uStack_28 = 0x434;
      UTARI2_0002();
      if (*pcVar7 != '\x03') {
        return -0x1b5;
      }
      puStack_26 = (uint *)0x1e2;
      local_18 = pcVar7;
      local_16 = uVar9;
    }
    if (*(char *)(local_10 + local_1a * 5) != '\x03') {
      return -0x1b4;
    }
    uStack_28 = 0x470;
    local_1c = DEIDSH_17_JAN_84_021e();
    if (1 < local_1c) {
      puStack_26 = (uint *)0x482;
      local_1c = DEFRTB_30_MAY_84_021b();
    }
    if (local_1c < 0) {
      return local_1c;
    }
    local_1a = 0;
    local_1c = 2;
    while ((local_1a < *(uint *)(local_c + 8) && (local_1c == 2))) {
      puStack_26 = (uint *)0x4b2;
      local_1c = FUN_0099_0221();
      local_1a = local_1a + 1;
    }
    if (local_1c == 2) {
      local_1a = 0;
      while ((*(char *)(local_10 + local_1a * 5) != '\x03' && (1 < local_1c))) {
        local_14 = (char *)*(undefined4 *)(local_10 + local_1a * 5 + 1);
        uVar9 = (undefined2)((ulong)local_14 >> 0x10);
        if (*(int *)((char *)local_14 + 9) == *(int *)((char *)local_14 + 5)) {
          puStack_26 = (uint *)0x4fc;
          iVar3 = SYSL_0090();
          if (iVar3 < 2) {
            local_1c = -0x136;
          }
          else {
            iVar4 = *(int *)(local_c + 8) + -1;
            *(int *)(local_c + 8) = iVar4;
            iVar3 = local_1a * 5;
            *(undefined2 *)(local_10 + iVar3 + 1) = 0;
            *(undefined2 *)(local_10 + iVar3 + 3) = 0;
            iVar4 = iVar4 * 5;
            uVar1 = *(undefined4 *)(local_10 + iVar4 + 1);
            *(undefined2 *)(local_10 + iVar3 + 1) = (int)uVar1;
            *(undefined2 *)(local_10 + iVar3 + 3) = (int)((ulong)uVar1 >> 0x10);
            *(undefined1 *)(local_10 + iVar4) = 3;
          }
        }
        else {
          local_1a = local_1a + 1;
        }
      }
    }
    iVar3 = (int)local_8;
    uVar9 = (undefined2)((ulong)local_8 >> 0x10);
    if (local_1c < 2) {
      *(undefined1 *)(iVar3 + 5) = 0;
    }
    else if (*(char *)(iVar3 + 1) != '\a') {
      *(undefined1 *)(iVar3 + 5) = 0xff;
    }
    uVar9 = 0x31;
    puStack_26 = (uint *)0x57b;
    local_1e = DEFRTB_30_MAY_84_00ac();
    if (1 < local_1e) {
      uVar9 = 0x89;
      puStack_26 = (uint *)0x58d;
      local_1e = DESING_18_JAN_85_04c0();
    }
    if (local_1c < 0) {
      return local_1c;
    }
    if (local_1e < 0) {
      return local_1e;
    }
    if (*(int *)(local_c + 8) == 0) {
      *(undefined2 *)(iVar6 + 0x140) = 0;
      *(undefined2 *)(iVar6 + 0x142) = 0;
    }
    else {
      local_1a = *(int *)(local_c + 8) - 1;
      local_14 = (char *)*(undefined4 *)(local_10 + local_1a * 5 + 1);
      uVar2 = (ulong)local_14 >> 0x10;
      uVar5 = SUB42(local_14,0);
      uStack_28 = 0x5d0;
      puStack_26 = (uint *)uVar9;
      UTARI2_0002();
      puStack_26 = &local_1a;
      puStack_2c = auStack_100;
      uStack_2e = 0x1e2;
      uStack_30 = 0x5ea;
      iVar3 = iVar6;
      iStack_2a = iVar6;
      uStack_28 = uVar8;
      local_18 = (char *)uVar5;
      local_16 = (int)uVar2;
      DEFI10_14_MAY_84_0002();
      *(int *)(iVar6 + 0x140) = iVar3;
      *(undefined2 *)(iVar6 + 0x142) = uVar8;
    }
  }
  return 2;
}


// ---- FUN_0099_0617 @ 0099:0617

undefined2 FUN_0099_0617(undefined2 *param_1,int param_2)

{
  undefined1 *puVar1;
  uint uVar2;
  undefined2 uVar3;
  int iVar4;
  undefined1 *puVar5;
  undefined1 *puVar6;
  undefined2 unaff_SS;
  uint local_8;
  undefined1 local_6 [4];
  
  uVar2 = SYSL_0087(0,param_2 << 1,0,local_6,unaff_SS);
  if (uVar2 < 0x8000) {
    uVar3 = local_6._2_2_;
    puVar5 = local_6._0_2_;
    puVar6 = puVar5;
    for (iVar4 = param_2 << 1; iVar4 != 0; iVar4 = iVar4 + -1) {
      puVar1 = puVar6;
      puVar6 = puVar6 + 1;
      *puVar1 = 0;
    }
    local_8 = 0;
    do {
      if (param_2 - 1U < local_8) break;
      *(uint *)(puVar5 + local_8 * 2) = local_8;
      local_8 = local_8 + 1;
    } while (local_8 != 0);
    *param_1 = puVar5;
    ((undefined2 *)param_1)[1] = uVar3;
    uVar3 = 2;
  }
  else {
    uVar3 = 0xfe87;
  }
  return uVar3;
}


// ---- FUN_0099_0689 @ 0099:0689

int FUN_0099_0689(int param_1,undefined4 param_2,int param_3)

{
  int iVar1;
  int local_4;
  
  iVar1 = param_1;
  if (0 < param_1) {
    local_4 = param_3;
    while ((iVar1 = param_1, local_4 <= param_1 + -1 &&
           (iVar1 = local_4, *(int *)((int)param_2 + local_4 * 0x1a + 0x16) != 0))) {
      local_4 = local_4 + 1;
    }
  }
  return iVar1;
}


// ---- FUN_0099_06ca @ 0099:06ca

int FUN_0099_06ca(undefined4 param_1,int param_2)

{
  int local_4;
  
  local_4 = 0;
  while( true ) {
    if (param_2 < local_4) {
      return -1;
    }
    if (*(int *)((int)param_1 + (param_2 - local_4) * 0x1a + 0x16) != 0) break;
    local_4 = local_4 + 1;
  }
  return param_2 - local_4;
}


// ---- FUN_0099_0705 @ 0099:0705

void FUN_0099_0705(int *param_1,undefined4 param_2,undefined4 param_3)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined1 *puVar6;
  undefined1 *puVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  int local_e;
  int local_c;
  
  uVar8 = (undefined2)((ulong)param_3 >> 0x10);
  iVar5 = (int)param_3;
  uVar9 = (undefined2)((ulong)*(undefined4 *)(iVar5 + 0x74) >> 0x10);
  iVar3 = (int)*(undefined4 *)(iVar5 + 0x74);
  local_c = 0;
  local_e = *(int *)(iVar5 + 0x7c) + -1;
  *param_1 = *(int *)(iVar5 + 0x7c);
  while (local_c <= local_e) {
    local_c = FUN_0099_0689(*(undefined2 *)(iVar5 + 0x7c),iVar3,uVar9,local_c);
    local_e = FUN_0099_06ca(iVar3,uVar9,local_e);
    if (local_c < local_e) {
      puVar6 = (undefined1 *)(iVar3 + local_e * 0x1a);
      puVar7 = (undefined1 *)(iVar3 + local_c * 0x1a);
      for (iVar4 = 0x1a; iVar4 != 0; iVar4 = iVar4 + -1) {
        puVar2 = puVar7;
        puVar7 = puVar7 + 1;
        puVar1 = puVar6;
        puVar6 = puVar6 + 1;
        *puVar2 = *puVar1;
      }
      *(int *)((int)param_2 + local_e * 2) = local_c;
      *(undefined2 *)(iVar3 + local_e * 0x1a + 0x16) = 0;
    }
  }
  if (local_e + 1 != local_c) {
    DEHK07_31_OCT_83_0002(0xfe61,iVar5,uVar8);
  }
  *param_1 = local_c;
  return;
}


// ---- FUN_0099_07d8 @ 0099:07d8

void FUN_0099_07d8(undefined2 param_1,undefined4 param_2,undefined4 param_3)

{
  int iVar1;
  int iVar2;
  int iVar3;
  undefined2 unaff_SS;
  int local_8;
  int iStack_6;
  undefined2 local_4;
  
  local_8 = 0;
  iStack_6 = 0;
  local_4 = 0;
  while( true ) {
    iVar3 = (int)((ulong)param_3 >> 0x10);
    iVar1 = (int)param_3;
    DEFI10_14_MAY_84_0002(param_1,iVar1,iVar3,&local_4,unaff_SS,local_8,iStack_6);
    if (iVar3 == 0 && iVar1 == 0) break;
    iVar2 = iVar1;
    UTARI2_0002(0x12,iVar1,iVar3);
    *(undefined2 *)(iVar2 + 0xe) = *(undefined2 *)((int)param_2 + *(int *)(iVar2 + 0xe) * 2);
    local_8 = iVar1;
    iStack_6 = iVar3;
  }
  return;
}


// ---- FUN_0099_0843 @ 0099:0843

uint FUN_0099_0843(char param_1,undefined1 *param_2,undefined4 param_3)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  undefined1 *puVar6;
  undefined1 *puVar7;
  int iVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 unaff_SS;
  bool bVar11;
  byte local_37;
  uint local_36;
  int local_34;
  undefined1 local_32 [4];
  undefined1 *local_2e;
  int local_2c;
  undefined2 local_2a;
  undefined2 local_28;
  undefined2 local_26;
  int local_24;
  undefined1 *local_22;
  int iStack_20;
  undefined1 *local_1e;
  int iStack_1c;
  undefined4 local_1a;
  undefined1 *local_16;
  int local_12;
  undefined2 uStack_10;
  int local_a;
  undefined2 uStack_8;
  int local_6;
  undefined2 local_4;
  
  iVar5 = (int)param_3;
  uVar10 = (undefined2)((ulong)param_3 >> 0x10);
  if (param_1 == -1) {
    DEPRMU_27_FEB_84_13d1(0xffff,iVar5,uVar10);
  }
  _local_12 = CONCAT22(uVar10,iVar5 + 0x74);
  if (*(int *)(iVar5 + 0x7c) != 0) {
    iStack_1c = (int)((ulong)*(undefined4 *)(iVar5 + 0x74) >> 0x10);
    local_1e = (undefined1 *)(undefined1 *)*(undefined4 *)(iVar5 + 0x74);
    local_24 = *(int *)(iVar5 + 0x7c);
    local_26 = *(undefined2 *)(iVar5 + 0x7e);
    *(undefined2 *)(iVar5 + 0x74) = 0;
    *(undefined2 *)(iVar5 + 0x76) = 0;
    *(undefined2 *)(iVar5 + 0x7c) = 0;
    *(undefined2 *)(iVar5 + 0x7e) = 0;
    _local_a = CONCAT22(uVar10,iVar5 + 0x88);
    local_1a = *(undefined4 *)(iVar5 + 0x88);
    local_28 = *(undefined2 *)(iVar5 + 0x90);
    local_2a = *(undefined2 *)(iVar5 + 0x92);
    *(undefined2 *)(iVar5 + 0x88) = 0;
    *(undefined2 *)(iVar5 + 0x8a) = 0;
    *(undefined2 *)(iVar5 + 0x90) = 0;
    *(undefined2 *)(iVar5 + 0x92) = 0;
    local_4 = (undefined2)((ulong)*(undefined4 *)(iVar5 + 2) >> 0x10);
    local_6 = (int)*(undefined4 *)(iVar5 + 2);
    *(undefined1 *)(local_6 + 6) = 0xff;
    puVar6 = (undefined1 *)param_2;
    iVar8 = (int)((ulong)*(undefined1 **)(puVar6 + 0xd) >> 0x10);
    local_22 = (undefined1 *)*(undefined1 **)(puVar6 + 0xd);
    local_37 = 0;
    iStack_20 = iVar8;
    do {
      iVar4 = iStack_1c;
      if (local_24 - 1U < (uint)local_37) break;
      if (param_1 == -1) {
        iVar8 = (uint)local_37 * 0x1a;
        puVar6 = local_1e;
        local_36 = DECLIB_27_DEC_84_083e
                             (&local_34,unaff_SS,*(undefined2 *)(local_1e + iVar8 + 4),
                              local_1e + iVar8 + 5,iStack_1c,iVar5,uVar10);
        iVar8 = iVar4;
        if ((1 < (int)local_36) &&
           (iVar8 = iStack_20, iStack_20 != 0 || local_22 != (undefined1 *)0x0)) {
          local_22[local_34] = 0xff;
          puVar6 = local_22;
        }
      }
      else {
        local_36 = 0xfe93;
      }
      bVar11 = false;
      if (local_36 == 0xfe93) {
        iVar8 = (uint)local_37 * 0x1a;
        local_36 = DECLIB_27_DEC_84_021c
                             (local_32,unaff_SS,*(undefined2 *)(local_1e + iVar8 + 0x18),&local_34,
                              unaff_SS,*(undefined2 *)(local_1e + iVar8 + 4),local_1e + iVar8 + 5,
                              iStack_1c,iVar5,uVar10);
        iVar8 = iStack_1c;
        uVar3 = *(undefined4 *)((int)local_1a + *(int *)(local_1e + (uint)local_37 * 0x1a) * 8);
        puVar6 = local_1e;
        UTARI2_0002(*(undefined2 *)(local_1e + (uint)local_37 * 0x1a + 2),(int)uVar3,
                    (int)((ulong)uVar3 >> 0x10));
        local_2c = iVar8;
        bVar11 = local_36 == 2;
        local_2e = puVar6;
      }
      if (bVar11) {
        puVar7 = local_32._0_2_;
        for (iVar4 = *(int *)(local_1e + (uint)local_37 * 0x1a + 0x18); iVar4 != 0;
            iVar4 = iVar4 + -1) {
          puVar2 = puVar7;
          puVar7 = puVar7 + 1;
          puVar1 = puVar6;
          puVar6 = puVar6 + 1;
          *puVar2 = *puVar1;
        }
      }
      if ((0x7fff < local_36) && (local_36 != 0xfe93)) {
        DECLIB_27_DEC_84_03ba
                  (*(undefined2 *)((int)_local_a + 8),(int)*(undefined4 *)(iVar5 + 0x88),
                   (int)((ulong)*(undefined4 *)(iVar5 + 0x88) >> 0x10),
                   (int)*(undefined4 *)(iVar5 + 0x74),
                   (int)((ulong)*(undefined4 *)(iVar5 + 0x74) >> 0x10),iVar5,uVar10);
        *(undefined2 *)(iVar5 + 0x88) = (int)local_1a;
        *(undefined2 *)(iVar5 + 0x8a) = (int)((ulong)local_1a >> 0x10);
        uVar9 = (undefined2)((ulong)_local_a >> 0x10);
        *(undefined2 *)((int)_local_a + 8) = local_28;
        *(undefined2 *)((int)_local_a + 10) = local_2a;
        *(undefined2 *)(iVar5 + 0x74) = local_1e;
        *(int *)(iVar5 + 0x76) = iStack_1c;
        uVar10 = (undefined2)((ulong)_local_12 >> 0x10);
        *(int *)((int)_local_12 + 8) = local_24;
        *(undefined2 *)((int)_local_12 + 10) = local_26;
        return local_36;
      }
      local_16 = (undefined1 *)*(undefined4 *)(iVar5 + 0x74);
      iVar8 = (int)((ulong)local_16 >> 0x10);
      puVar6 = (undefined1 *)local_16;
      iVar4 = (*(int *)((int)_local_12 + 8) + -1) * 0x1a;
      *(undefined2 *)(puVar6 + iVar4 + 0x16) =
           *(undefined2 *)(local_1e + (uint)local_37 * 0x1a + 0x16);
      puVar6[iVar4 + 0x14] = local_1e[(uint)local_37 * 0x1a + 0x14];
      local_37 = local_37 + 1;
    } while (local_37 != 0);
    DECLIB_27_DEC_84_03ba
              (local_28,(int)local_1a,(int)((ulong)local_1a >> 0x10),local_1e,iStack_1c,iVar5,uVar10
              );
  }
  return 2;
}


// ---- FUN_0099_0ae4 @ 0099:0ae4

int FUN_0099_0ae4(undefined4 param_1,undefined4 param_2)

{
  int iVar1;
  undefined1 extraout_AH;
  uint uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  undefined2 local_c;
  undefined1 local_a [4];
  int local_6;
  undefined2 uStack_4;
  
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  iVar3 = (int)param_2;
  _local_6 = CONCAT22(uVar4,iVar3 + 0x74);
  if (*(int *)(iVar3 + 0x7c) != 0) {
    iVar1 = DECT02_12_JUL_83_0002(iVar3,uVar4);
    do {
      if (iVar1 < 0) {
        return iVar1;
      }
      iVar1 = FUN_0099_0617(local_a,unaff_SS,*(undefined2 *)((int)_local_6 + 8));
    } while (iVar1 < 0);
    FUN_0099_0705(&local_c,unaff_SS,local_a._0_2_,local_a._2_2_,iVar3,uVar4);
    *(undefined2 *)((int)_local_6 + 8) = local_c;
    FUN_0099_07d8(2,local_a._0_2_,local_a._2_2_,iVar3,uVar4);
    FUN_0099_07d8(CONCAT11(extraout_AH,5),local_a._0_2_,local_a._2_2_,iVar3,uVar4);
    uVar2 = SYSL_0090(local_a._0_2_,local_a._2_2_);
    if (0x7fff < uVar2) {
      return -0x136;
    }
    iVar1 = FUN_0099_0843(uVar2 & 0xff00,(int)param_1,(int)((ulong)param_1 >> 0x10),iVar3,uVar4);
    if (iVar1 < 0) {
      return iVar1;
    }
    uVar2 = DEMENU_27_MAR_84_06c8(0xb,iVar3,uVar4);
    if (0x7fff < uVar2) {
      DEHK07_31_OCT_83_0002(uVar2,iVar3,uVar4);
    }
  }
  return 2;
}


// ---- FUN_0099_0bbd @ 0099:0bbd

int FUN_0099_0bbd(undefined2 *param_1,int param_2,undefined4 param_3,undefined4 param_4)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 unaff_SS;
  undefined1 local_1c [4];
  int local_18;
  undefined2 uStack_16;
  undefined4 local_14;
  int local_10;
  undefined2 local_e;
  undefined2 local_c;
  undefined2 local_a;
  undefined2 local_8;
  undefined2 local_6;
  undefined2 local_4;
  
  if (param_2 != 0) {
    uVar2 = (undefined2)((ulong)param_4 >> 0x10);
    iVar1 = (int)param_4;
    local_14 = *(undefined4 *)(iVar1 + 0x74);
    local_e = (undefined2)((ulong)local_14 >> 0x10);
    _local_18 = CONCAT22(uVar2,iVar1 + 0x74);
    local_10 = (int)local_14 + 5;
    local_c = 0xf;
    local_a = 0x1a;
    local_8 = *(undefined2 *)(iVar1 + 0x7c);
    local_6 = *(undefined2 *)(iVar1 + 0x7e);
    local_4 = *param_1;
    iVar1 = SYML_0090(local_1c,unaff_SS,param_2,param_2,(int)param_3,(int)((ulong)param_3 >> 0x10),
                      &local_10,unaff_SS);
    *param_1 = local_4;
    if (1 < iVar1) {
      return iVar1;
    }
  }
  return -0x107;
}


// ---- FUN_0099_0c45 @ 0099:0c45

void FUN_0099_0c45(undefined1 *param_1,char *param_2)

{
  *param_1 = 4;
  if (*param_2 == 'R') {
    *param_1 = 0;
  }
  else if (*param_2 == 'L') {
    *param_1 = 1;
  }
  else if (*param_2 == 'U') {
    *param_1 = 2;
  }
  else if (*param_2 == 'D') {
    *param_1 = 3;
  }
  return;
}


// ---- FUN_0099_0c99 @ 0099:0c99

uint FUN_0099_0c99(char param_1,int param_2,byte param_3,undefined1 *param_4,undefined4 param_5,
                  int *param_6)

{
  int *piVar1;
  int *piVar2;
  undefined2 *puVar3;
  char cVar4;
  undefined2 *puVar5;
  int iVar6;
  int iVar7;
  int *piVar8;
  int iVar9;
  undefined1 *puVar10;
  byte bVar12;
  int *piVar11;
  int *piVar13;
  undefined2 *puVar14;
  undefined2 uVar15;
  undefined2 uVar16;
  undefined2 uVar17;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  bool bVar18;
  byte local_30;
  byte local_2f;
  uint local_2e;
  uint local_2a;
  uint local_28;
  undefined4 local_26;
  undefined4 local_22;
  undefined4 local_1e;
  undefined1 local_16 [4];
  int *local_12;
  undefined2 uStack_10;
  int local_a;
  undefined2 uStack_8;
  undefined4 local_6;
  
  uVar15 = (undefined2)((ulong)param_6 >> 0x10);
  piVar8 = (int *)param_6;
  uStack_8 = (undefined2)((ulong)*(undefined4 *)(piVar8 + 0x3a) >> 0x10);
  local_a = (int)*(undefined4 *)(piVar8 + 0x3a);
  local_6 = *(undefined4 *)(piVar8 + 1);
  uVar16 = (undefined2)((ulong)param_5 >> 0x10);
  iVar9 = (int)param_5;
  *(int *)(iVar9 + 0x30) = param_2;
  DEPRMU_27_FEB_84_13d1(param_2,piVar8,uVar15);
  piVar11 = piVar8;
  DECT01_14_JUL_83_0002(param_2,piVar8,uVar15);
  local_12 = piVar11;
  uStack_10 = uVar15;
  local_2e = SYSL_0087(0,piVar11[3] * 3 + piVar11[2] * 0x13 + 0xc,0,local_16,unaff_SS);
  if (0x7fff < local_2e) {
    return local_2e;
  }
  piVar13 = local_16._0_2_;
  piVar11 = local_12;
  for (iVar6 = local_12[2] * 0x13 + 0xc + local_12[3] * 3; iVar6 != 0; iVar6 = iVar6 + -1) {
    piVar2 = piVar13;
    piVar13 = (int *)((int)piVar13 + 1);
    piVar1 = piVar11;
    piVar11 = (int *)((int)piVar11 + 1);
    *(char *)piVar2 = (char)*piVar1;
  }
  uVar17 = (undefined2)((ulong)param_4 >> 0x10);
  puVar10 = (undefined1 *)param_4;
  local_2e = DECLIB_27_DEC_84_0864(param_2,param_3,puVar10,uVar17,piVar8,uVar15);
  if ((local_2e == 0xfe93) && (param_1 == -1)) {
    FUN_0099_0c45(&local_30,unaff_SS,puVar10,uVar17);
    if (3 < local_30) {
      return local_2e;
    }
    if (param_3 < 2) {
      return local_2e;
    }
    *param_4 = *(undefined1 *)0xda;
    local_2e = DECLIB_27_DEC_84_0864(param_2,param_3,puVar10,uVar17,piVar8,uVar15);
    if ((int)local_2e < 0) {
      return local_2e;
    }
    iVar6 = param_2 * 0x1a;
    *(undefined1 *)(local_a + iVar6 + 5) = *(undefined1 *)0xda;
    *(undefined1 *)(local_a + iVar6 + 0x14) =
         *(undefined1 *)((uint)*(byte *)(local_a + iVar6 + 0x14) + (uint)local_30 * 8 + 0xba);
  }
  else if ((int)local_2e < 0) {
    return local_2e;
  }
  cVar4 = *(char *)(local_a + param_2 * 0x1a + 0x14);
  if (cVar4 != '\0') {
    bVar12 = (byte)((ulong)param_6 >> 8);
    local_2e = DEOB12_31_DEC_84_1111
                         (cVar4,(uint)bVar12 << 8,CONCAT11(bVar12,0xff),param_2,piVar8,uVar15);
  }
  if (-1 < (int)local_2e) {
    *(undefined1 *)((int)local_6 + 6) = 0xff;
    local_2e = SYSL_0087(0,local_16._0_2_[2] << 1,0,iVar9 + 0x2c,uVar16);
    if (-1 < (int)local_2e) {
      puVar5 = (undefined2 *)*(undefined4 *)(iVar9 + 0x2c);
      puVar14 = (undefined2 *)puVar5;
      for (iVar6 = local_16._0_2_[2]; iVar6 != 0; iVar6 = iVar6 + -1) {
        puVar3 = puVar14;
        puVar14 = puVar14 + 1;
        *puVar3 = 0xffff;
      }
      local_26 = *(undefined4 *)(iVar9 + 0x2c);
      DECT01_14_JUL_83_0002(param_2,piVar8,uVar15);
      local_12 = piVar8;
      uStack_10 = uVar15;
      UTARI2_0002(0xc,piVar8,uVar15);
      local_22 = (int *)CONCAT22(uVar15,piVar8);
      if (local_12[2] != 0) {
        local_2a = 0;
        do {
          if (local_12[2] - 1U < local_2a) break;
          local_2f = 0;
          local_28 = 0;
          uVar17 = local_16._2_2_;
          piVar11 = local_16._0_2_;
          uVar15 = 0xc;
          while( true ) {
            UTARI2_0002(uVar15,piVar11,uVar17);
            local_1e = (int *)CONCAT22(uVar17,piVar11);
            uVar15 = local_16._2_2_;
            piVar8 = local_16._0_2_;
            bVar18 = piVar8[2] == local_28;
            if (((uint)piVar8[2] <= local_28) || ((local_2f & 1) != 0)) break;
            piVar8 = piVar11 + 3;
            piVar13 = (int *)local_22 + 3;
            iVar6 = 8;
            do {
              iVar7 = iVar6;
              iVar6 = iVar7;
              if (iVar7 == 0) goto LAB_0099_0f02;
              do {
                if (iVar6 == 0) break;
                iVar6 = iVar6 + -1;
                piVar2 = piVar13;
                piVar13 = (int *)((int)piVar13 + 1);
                piVar1 = piVar8;
                piVar8 = (int *)((int)piVar8 + 1);
                bVar18 = (char)*piVar1 == (char)*piVar2;
              } while (bVar18);
            } while (bVar18);
            iVar7 = iVar7 - iVar6;
LAB_0099_0f02:
            local_2f = 0xff;
            if (iVar7 != 0) {
              local_2f = 0;
            }
            if ((local_2f & 1) != 0) {
              uVar15 = (undefined2)((ulong)local_26 >> 0x10);
              if (*(int *)((int)local_26 + local_28 * 2) == -1) {
                *(uint *)((int)local_26 + local_28 * 2) = local_2a;
              }
            }
            local_28 = local_28 + 1;
            uVar15 = 0x13;
          }
          local_28 = 0;
          uVar17 = 0xc;
          while( true ) {
            UTARI2_0002(uVar17,piVar8,uVar15);
            local_1e = (int *)CONCAT22(uVar15,piVar8);
            piVar11 = (int *)local_22;
            uVar17 = (undefined2)((ulong)local_22 >> 0x10);
            if (((uint)local_16._0_2_[2] <= local_28) || ((local_2f & 1) != 0)) break;
            local_2f = 0xff;
            if (*local_1e != *local_22) {
              local_2f = 0;
            }
            bVar12 = 0xff;
            if (piVar8[1] != piVar11[1]) {
              bVar12 = 0;
            }
            local_2f = local_2f & bVar12;
            if ((local_2f & 1) != 0) {
              uVar17 = (undefined2)((ulong)local_26 >> 0x10);
              if (*(int *)((int)local_26 + local_28 * 2) == -1) {
                *(uint *)((int)local_26 + local_28 * 2) = local_2a;
              }
            }
            local_28 = local_28 + 1;
            uVar17 = 0x13;
          }
          UTARI2_0002(0x13,piVar11,uVar17);
          local_22 = (int *)CONCAT22(uVar17,piVar11);
          local_2a = local_2a + 1;
        } while (local_2a != 0);
      }
      SYSL_0090(local_16._0_2_,local_16._2_2_);
      iVar6 = (int)((ulong)*(undefined4 *)(iVar9 + 0xd) >> 0x10);
      iVar9 = (int)*(undefined4 *)(iVar9 + 0xd);
      if (iVar6 != 0 || iVar9 != 0) {
        *(undefined1 *)(iVar9 + param_2) = 0xff;
      }
      local_2e = 2;
    }
  }
  return local_2e;
}


// ---- FUN_0099_0ffb @ 0099:0ffb

int FUN_0099_0ffb(char *param_1,undefined4 param_2,undefined4 param_3)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_DS;
  undefined2 uVar7;
  
  uVar4 = (undefined2)((ulong)param_3 >> 0x10);
  iVar3 = (int)param_3;
  uVar5 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 2) >> 0x10);
  iVar2 = (int)*(undefined4 *)(iVar3 + 2);
  *param_1 = '\0';
  FUN_0099_1603((int)param_2,(int)((ulong)param_2 >> 0x10),iVar3,uVar4);
  iVar3 = DEHK09_30_MAR_84_0002
                    ((char *)param_1,(int)((ulong)param_1 >> 0x10),0x10,0x170,unaff_DS,iVar3,uVar4);
  if (-1 < iVar3) {
    if (*param_1 == -1) {
      uVar1 = *(undefined4 *)(iVar2 + 0x6a);
      uVar6 = (undefined2)((ulong)uVar1 >> 0x10);
      uVar5 = (undefined2)uVar1;
      uVar7 = 0x180;
      uVar4 = 0x30;
    }
    else {
      uVar1 = *(undefined4 *)(iVar2 + 0x6a);
      uVar6 = (undefined2)((ulong)uVar1 >> 0x10);
      uVar5 = (undefined2)uVar1;
      uVar7 = 0x1b0;
      uVar4 = 0x1d;
    }
    UTIO_0002(uVar4,uVar7,unaff_DS,uVar5,uVar6);
    iVar3 = 2;
  }
  return iVar3;
}


// ---- FUN_0099_1081 @ 0099:1081

void FUN_0099_1081(undefined4 param_1,undefined4 param_2)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 local_4;
  
  iVar5 = (int)((ulong)param_2 >> 0x10);
  iVar3 = (int)param_2;
  if (*(int *)(iVar3 + 0x7c) != 0) {
    uVar6 = (undefined2)((ulong)param_1 >> 0x10);
    if (*(int *)((int)param_1 + 0x2a) != 0) {
      uVar1 = *(undefined4 *)((int)param_1 + 0x26);
      uVar6 = (undefined2)((ulong)uVar1 >> 0x10);
      iVar2 = (int)uVar1;
      local_4 = 0;
      do {
        if (*(int *)(iVar3 + 0x7c) - 1U < local_4) {
          return;
        }
        iVar4 = iVar3;
        DECT01_14_JUL_83_0002(local_4,iVar3,iVar5);
        if (iVar5 == 0 && iVar4 == 0) {
          return;
        }
        *(undefined2 *)(iVar2 + local_4 * 4) = *(undefined2 *)(iVar4 + 8);
        *(undefined2 *)(iVar2 + local_4 * 4 + 2) = *(undefined2 *)(iVar4 + 10);
        local_4 = local_4 + 1;
      } while (local_4 != 0);
    }
  }
  return;
}


// ---- FUN_0099_1108 @ 0099:1108

int FUN_0099_1108(undefined2 param_1,char param_2,undefined2 param_3,uint param_4,undefined4 param_5
                 ,undefined4 param_6,undefined4 param_7)

{
  bool bVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  int iVar8;
  undefined2 unaff_SS;
  int local_6;
  undefined2 local_4;
  undefined2 uVar7;
  
  uVar5 = (undefined2)((ulong)param_6 >> 0x10);
  iVar3 = (int)param_6;
  *(undefined2 *)(iVar3 + 0x30) = 0xffff;
  bVar1 = true;
  local_4 = param_3;
  do {
    if (!bVar1) {
      return 2;
    }
    uVar4 = (undefined2)param_7;
    uVar6 = (undefined2)((ulong)param_7 >> 0x10);
    uVar7 = (undefined2)((ulong)param_5 >> 0x10);
    if ((param_2 == '\0') ||
       (iVar2 = FUN_0099_0bbd(&local_4,unaff_SS,param_4 & 0xff,(int)param_5,uVar7,uVar4,uVar6),
       iVar2 == 2)) {
      bVar1 = false;
    }
    else if (iVar2 != 0x104) {
      return -0x107;
    }
    local_6 = FUN_0099_0c99(param_1,local_4,param_4,(int)param_5,uVar7,iVar3,uVar5,uVar4,uVar6);
    if (1 < local_6) {
      local_6 = DEPRMU_27_FEB_84_0fd5(iVar3,uVar5,uVar4,uVar6);
    }
    iVar8 = (int)((ulong)*(undefined4 *)(iVar3 + 0x2c) >> 0x10);
    iVar2 = (int)*(undefined4 *)(iVar3 + 0x2c);
    if (iVar8 != 0 || iVar2 != 0) {
      local_6 = SYSL_0090(iVar2,iVar8);
    }
    *(undefined2 *)(iVar3 + 0x2c) = 0;
    *(undefined2 *)(iVar3 + 0x2e) = 0;
  } while (-1 < local_6);
  return local_6;
}


// ---- FUN_0099_11d5 @ 0099:11d5

undefined2 FUN_0099_11d5(undefined4 param_1,uint param_2,char *param_3,undefined4 param_4)

{
  char *pcVar1;
  char *pcVar2;
  uint uVar3;
  char *pcVar4;
  char *pcVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  char local_18;
  char local_17 [15];
  int local_8;
  undefined2 local_6;
  uint local_4;
  
  if (param_2 < 0x10) {
    local_18 = '\0';
    pcVar5 = local_17;
    pcVar4 = (char *)param_3;
    for (uVar3 = param_2; uVar3 != 0; uVar3 = uVar3 - 1) {
      pcVar2 = pcVar5;
      pcVar5 = pcVar5 + 1;
      pcVar1 = pcVar4;
      pcVar4 = pcVar4 + 1;
      *pcVar2 = *pcVar1;
    }
    if (local_17[0] == *(char *)0xda) {
      local_4 = 1;
      do {
        if (3 < local_4) break;
        local_6 = 0xffff;
        uVar6 = (undefined2)((ulong)param_1 >> 0x10);
        *(undefined1 *)((int)param_1 + local_4) = 0;
        local_17[0] = *(char *)(local_4 + 0xda);
        local_8 = FUN_0099_0bbd(&local_6,unaff_SS,param_2,local_17,unaff_SS,(int)param_4,
                                (int)((ulong)param_4 >> 0x10));
        if ((local_8 == 2) || (local_8 == 0x104)) {
          local_18 = -1;
          *(undefined1 *)((int)param_1 + local_4) = 1;
        }
        local_4 = local_4 + 1;
      } while (local_4 != 0);
      if (local_18 == -1) {
        return 2;
      }
    }
  }
  return 0xffff;
}


// ---- FUN_0099_126e @ 0099:126e

uint FUN_0099_126e(undefined1 *param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  undefined1 *puVar6;
  undefined1 *puVar7;
  undefined1 *puVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  int iVar12;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined2 local_3d;
  undefined1 local_3b [15];
  char local_2c [4];
  uint local_28;
  uint local_26;
  uint local_24;
  uint local_22;
  undefined2 local_20 [7];
  undefined4 local_12;
  int local_e;
  undefined2 uStack_c;
  char *local_a;
  int local_6;
  undefined2 uStack_4;
  
  uVar9 = (undefined2)((ulong)param_2 >> 0x10);
  iVar5 = (int)param_2;
  uStack_4 = (undefined2)((ulong)*(undefined4 *)(iVar5 + 0x24) >> 0x10);
  local_6 = (int)*(undefined4 *)(iVar5 + 0x24);
  local_a = (char *)*(undefined4 *)(iVar5 + 2);
  _local_e = CONCAT22(uVar9,iVar5 + 0x74);
  local_12 = *(undefined4 *)(iVar5 + 0x74);
  local_20[0] = 0xffff;
  if (*(int *)(iVar5 + 0x7c) == 0) {
    UTIO_0002(0x40,0x1cd,unaff_DS,(int)*(undefined4 *)((char *)local_a + 0x6a),
              (int)((ulong)*(undefined4 *)((char *)local_a + 0x6a) >> 0x10));
    return 2;
  }
  local_24 = DECNFG_21_JUN_84_0239(&local_3d,unaff_SS,0x242,0x20d,unaff_DS,iVar5,uVar9);
  if ((int)local_24 < 0) {
    return local_24;
  }
  if (*(int *)(local_6 + 2) == 0) {
LAB_0099_136f:
    local_24 = 0xfef9;
  }
  else {
    if (*(char *)(local_6 + *(int *)(local_6 + 6) + 8) != '*') {
      local_24 = FUN_0099_0bbd(local_20,unaff_SS,*(undefined2 *)(local_6 + 2),
                               local_6 + *(int *)(local_6 + 6) + 8,uStack_4,iVar5,uVar9);
      if ((char)local_3d == -1) {
        local_26 = FUN_0099_11d5(local_2c,unaff_SS,*(undefined2 *)(local_6 + 2),
                                 local_6 + *(int *)(local_6 + 6) + 8,uStack_4,iVar5,uVar9);
      }
      else {
        local_26 = -1;
      }
      if (((local_24 != 2) && (local_24 != 0x104)) && (local_26 != 2)) goto LAB_0099_136f;
    }
    *param_1 = 0xff;
    uVar10 = (undefined2)((ulong)param_1 >> 0x10);
    puVar6 = (undefined1 *)param_1;
    local_24 = FUN_0099_0ffb((int)&local_3d + 1,unaff_SS,puVar6,uVar10,iVar5,uVar9);
    if ((local_24 < 0x8000) && (local_3d._1_1_ == -1)) {
      uVar11 = *(undefined2 *)((int)_local_e + 8);
      *(undefined2 *)(puVar6 + 0x13) = uVar11;
      local_24 = SYSL_0087(0,uVar11,0,puVar6 + 0xd,uVar10);
      do {
        if ((int)local_24 < 0) {
          return local_24;
        }
        uVar11 = (undefined2)((ulong)_local_e >> 0x10);
        puVar2 = *(undefined1 **)(puVar6 + 0xd);
        puVar7 = (undefined1 *)puVar2;
        for (iVar4 = *(int *)((int)_local_e + 8); iVar4 != 0; iVar4 = iVar4 + -1) {
          puVar1 = puVar7;
          puVar7 = puVar7 + 1;
          *puVar1 = 0;
        }
        iVar4 = *(int *)((int)_local_e + 8) << 2;
        *(int *)(puVar6 + 0x2a) = iVar4;
        local_24 = SYSL_0087(0,iVar4,0,puVar6 + 0x26,uVar10);
      } while ((int)local_24 < 0);
      puVar2 = *(undefined1 **)(puVar6 + 0x26);
      puVar7 = (undefined1 *)puVar2;
      for (iVar4 = *(int *)(puVar6 + 0x2a); iVar4 != 0; iVar4 = iVar4 + -1) {
        puVar1 = puVar7;
        puVar7 = puVar7 + 1;
        *puVar1 = 0;
      }
      FUN_0099_1081(puVar6,uVar10,iVar5,uVar9);
      if (*(char *)(local_6 + *(int *)(local_6 + 6) + 8) == '*') {
        local_22 = 0;
        do {
          if (*(int *)((int)_local_e + 8) - 1U < local_22) break;
          uVar3 = local_22 * 0x1a;
          uVar11 = (undefined2)((ulong)local_12 >> 0x10);
          local_24 = FUN_0099_1108(local_3d,uVar3 & 0xff00,local_22,
                                   *(undefined2 *)((int)local_12 + uVar3 + 4),
                                   (int)local_12 + uVar3 + 5,uVar11,puVar6,uVar10,iVar5,uVar9);
          local_22 = local_22 + 1;
        } while (local_22 != 0);
      }
      else {
        local_24 = FUN_0099_1108(local_3d,0xffff,0xffff,*(undefined2 *)(local_6 + 2),
                                 local_6 + *(int *)(local_6 + 6) + 8,uStack_4,puVar6,uVar10,iVar5,
                                 uVar9);
        uVar11 = uStack_4;
        if (local_26 == 2) {
          puVar7 = (undefined1 *)(local_6 + *(int *)(local_6 + 6) + 8);
          puVar8 = local_3b;
          for (iVar4 = *(int *)(local_6 + 2); iVar4 != 0; iVar4 = iVar4 + -1) {
            puVar1 = puVar8;
            puVar8 = puVar8 + 1;
            puVar2 = puVar7;
            puVar7 = puVar7 + 1;
            *puVar1 = *puVar2;
          }
          local_22 = 1;
          do {
            if (3 < local_22) break;
            if (local_2c[local_22] == '\x01') {
              local_3b[0] = *(undefined1 *)(local_22 + 0xda);
              local_24 = FUN_0099_1108(local_3d,0xffff,0xffff,*(undefined2 *)(local_6 + 2),local_3b,
                                       unaff_SS,puVar6,uVar10,iVar5,uVar9);
            }
            local_22 = local_22 + 1;
          } while (local_22 != 0);
        }
      }
      DEPRMU_27_FEB_84_1358(iVar5,uVar9);
      if (1 < (int)local_24) {
        local_24 = DEPINU_02_NOV_83_03a4(puVar6,uVar10,iVar5,uVar9);
      }
      if (1 < (int)local_24) {
        puVar6[0x34] = 0xff;
      }
      iVar12 = (int)((ulong)*(undefined4 *)(puVar6 + 0xd) >> 0x10);
      iVar4 = (int)*(undefined4 *)(puVar6 + 0xd);
      if (iVar12 != 0 || iVar4 != 0) {
        local_28 = SYSL_0090(iVar4,iVar12);
        *(undefined2 *)(puVar6 + 0x13) = 0;
        *(undefined2 *)(puVar6 + 0xd) = 0;
        *(undefined2 *)(puVar6 + 0xf) = 0;
        if (1 < (int)local_24) {
          local_24 = local_28;
        }
      }
      iVar12 = (int)((ulong)*(undefined4 *)(puVar6 + 0x26) >> 0x10);
      iVar4 = (int)*(undefined4 *)(puVar6 + 0x26);
      if (iVar12 != 0 || iVar4 != 0) {
        local_28 = SYSL_0090(iVar4,iVar12);
        *(undefined2 *)(puVar6 + 0x2a) = 0;
        *(undefined2 *)(puVar6 + 0x26) = 0;
        *(undefined2 *)(puVar6 + 0x28) = 0;
        if (1 < (int)local_24) {
          local_24 = local_28;
        }
      }
      local_26 = DEIDSH_17_JAN_84_037f(iVar5,uVar9);
      if (0x7fff < local_26) {
        DEHK07_31_OCT_83_0002(local_26,iVar5,uVar9);
      }
      if (1 < (int)local_24) {
        if (*local_a == -1) {
          local_24 = DESING_18_JAN_85_04c0(iVar5,uVar9);
        }
        else {
          local_24 = DESING_18_JAN_85_0519(iVar5,uVar9);
        }
      }
    }
  }
  return local_24;
}


// ---- FUN_0099_1603 @ 0099:1603

undefined2 FUN_0099_1603(undefined4 param_1,undefined4 param_2)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 unaff_DS;
  byte local_11;
  
  uVar1 = *(undefined4 *)((int)param_2 + 2);
  uVar6 = (undefined2)((ulong)uVar1 >> 0x10);
  iVar2 = (int)uVar1;
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  uVar8 = (undefined2)((ulong)*(undefined4 *)*(undefined4 *)(iVar5 + 5) >> 0x10);
  iVar3 = (int)*(undefined4 *)*(undefined4 *)(iVar5 + 5);
  UTIO_0002(0x16,0x21c,unaff_DS,(int)*(undefined4 *)(iVar2 + 0x6a),
            (int)((ulong)*(undefined4 *)(iVar2 + 0x6a) >> 0x10));
  iVar4 = (uint)(*(char *)(iVar5 + 1) != -1) * 0xc;
  UTIO_0002(*(char *)(iVar3 + iVar4 + 10) + '\x01',iVar3 + iVar4,uVar8,
            (int)*(undefined4 *)(iVar2 + 0x6a),(int)((ulong)*(undefined4 *)(iVar2 + 0x6a) >> 0x10));
  if (*(char *)(iVar5 + 2) == -1) {
    local_11 = 2;
  }
  else {
    local_11 = 3;
  }
  UTIO_0002(*(char *)(iVar3 + (uint)local_11 * 0xc + 10) + '\x01',iVar3 + (uint)local_11 * 0xc,uVar8
            ,(int)*(undefined4 *)(iVar2 + 0x6a),(int)((ulong)*(undefined4 *)(iVar2 + 0x6a) >> 0x10))
  ;
  if (*(char *)(iVar5 + 3) == -1) {
    local_11 = 4;
  }
  else {
    local_11 = 5;
  }
  UTIO_0002(*(char *)(iVar3 + (uint)local_11 * 0xc + 10) + '\x01',iVar3 + (uint)local_11 * 0xc,uVar8
            ,(int)*(undefined4 *)(iVar2 + 0x6a),(int)((ulong)*(undefined4 *)(iVar2 + 0x6a) >> 0x10))
  ;
  if (*(char *)(iVar5 + 4) == -1) {
    local_11 = 6;
  }
  else {
    local_11 = 7;
  }
  UTIO_0002(*(char *)(iVar3 + (uint)local_11 * 0xc + 10) + '\x01',iVar3 + (uint)local_11 * 0xc,uVar8
            ,(int)*(undefined4 *)(iVar2 + 0x6a),(int)((ulong)*(undefined4 *)(iVar2 + 0x6a) >> 0x10))
  ;
  UTIO_0002(4,0x232,unaff_DS,(int)*(undefined4 *)(iVar2 + 0x6a),
            (int)((ulong)*(undefined4 *)(iVar2 + 0x6a) >> 0x10));
  return 2;
}


// ---- FUN_0099_175b @ 0099:175b

undefined2 FUN_0099_175b(undefined4 param_1,undefined4 param_2)

{
  undefined2 *puVar1;
  byte bVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  undefined2 *puVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 unaff_SS;
  undefined1 local_1a [4];
  undefined1 local_16 [4];
  undefined2 local_12;
  int local_10;
  int local_e;
  int local_c;
  int local_a;
  undefined2 uStack_8;
  undefined4 local_6;
  
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  local_6 = *(undefined4 *)(iVar5 + 5);
  uVar9 = (undefined2)((ulong)param_2 >> 0x10);
  iVar6 = (int)param_2;
  uStack_8 = (undefined2)((ulong)*(undefined4 *)(iVar6 + 0x24) >> 0x10);
  local_a = (int)*(undefined4 *)(iVar6 + 0x24);
  puVar7 = &local_12;
  for (iVar4 = 8; iVar4 != 0; iVar4 = iVar4 + -1) {
    puVar1 = puVar7;
    puVar7 = (undefined2 *)((int)puVar7 + 1);
    *(undefined1 *)puVar1 = 0;
  }
  local_12 = 0x50;
  DEHK08_12_JUL_83_0002(local_a,uStack_8);
  while( true ) {
    while( true ) {
      iVar4 = DEINPT_08_MAY_84_05ce
                        (&local_12,unaff_SS,(int)*(undefined4 *)(iVar6 + 0x16),
                         (int)((ulong)*(undefined4 *)(iVar6 + 0x16) >> 0x10),local_a,uStack_8);
      if ((iVar4 < 0) || (local_10 == 0)) {
        uVar8 = FUN_0099_1603(iVar5,uVar8,iVar6,uVar9);
        return uVar8;
      }
      if (local_e == 0xff) break;
      DEHK07_31_OCT_83_0002(0xfef9,iVar6,uVar9);
    }
    uVar10 = (undefined2)((ulong)local_6 >> 0x10);
    *(undefined2 *)((int)local_6 + 0xc) = 0xffff;
    uVar3 = SYML_007e(local_16,unaff_SS,local_10,local_10,local_a + local_c + 8,uStack_8,
                      (int)local_6,uVar10);
    if (0x7fff < uVar3) {
      return 0xfef2;
    }
    iVar4 = SYML_007e(local_1a,unaff_SS,local_10,local_10,local_a + local_c + 8,uStack_8,
                      (int)local_6,(int)((ulong)local_6 >> 0x10));
    if (1 < iVar4) break;
    bVar2 = *(byte *)(local_16._0_2_ + 0xb);
    if (bVar2 < 8) {
                    /* WARNING: Switch is manually overridden */
      switch(bVar2) {
      case 0:
        *(undefined1 *)(iVar5 + 1) = 0xff;
        break;
      case 1:
        *(undefined1 *)(iVar5 + 1) = 0;
        break;
      case 2:
        *(undefined1 *)(iVar5 + 2) = 0xff;
        break;
      case 3:
        *(undefined1 *)(iVar5 + 2) = 0;
        break;
      case 4:
        *(undefined1 *)(iVar5 + 3) = 0xff;
        break;
      case 5:
        *(undefined1 *)(iVar5 + 3) = 0;
        break;
      case 6:
        *(undefined1 *)(iVar5 + 4) = 0xff;
        break;
      case 7:
        *(undefined1 *)(iVar5 + 4) = 0;
      }
    }
  }
  return 0xfef1;
}


// ---- DEUPDT_28_JAN_84_18bc @ 0099:18bc

int __stdcall16far DEUPDT_28_JAN_84_18bc(undefined4 param_1)

{
  undefined1 *puVar1;
  int iVar2;
  int iVar3;
  undefined1 *puVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  undefined1 local_41 [53];
  uint local_c;
  int local_a;
  int local_8;
  undefined2 uStack_6;
  
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  uStack_6 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 2) >> 0x10);
  local_8 = (int)*(undefined4 *)(iVar3 + 2);
  puVar4 = local_41;
  for (iVar2 = 0x35; iVar2 != 0; iVar2 = iVar2 + -1) {
    puVar1 = puVar4;
    puVar4 = puVar4 + 1;
    *puVar1 = 0;
  }
  local_a = FUN_0099_0ae4(local_41,unaff_SS,iVar3,uVar5);
  if (local_a < 2) {
    *(undefined1 *)(local_8 + 6) = 0;
  }
  else if (*(char *)(local_8 + 1) != '\a') {
    *(undefined1 *)(local_8 + 6) = 0xff;
  }
  local_c = DEIDSH_17_JAN_84_037f(iVar3,uVar5);
  if (0x7fff < local_c) {
    DEHK07_31_OCT_83_0002(local_c,iVar3,uVar5);
  }
  return local_a;
}


// ---- FUN_0099_1937 @ 0099:1937

undefined2 FUN_0099_1937(undefined1 *param_1,undefined4 param_2)

{
  undefined4 uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  
  uVar1 = *(undefined4 *)((int)param_2 + 0x24);
  uVar3 = (undefined2)((ulong)uVar1 >> 0x10);
  iVar2 = (int)uVar1;
  DEHK08_12_JUL_83_0002(iVar2,uVar3);
  *param_1 = 0xff;
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  if (*(char *)(iVar2 + *(int *)(iVar2 + 6) + 8) == 'C') {
    ((undefined1 *)param_1)[0x32] = 0xff;
  }
  else {
    if (*(char *)(iVar2 + *(int *)(iVar2 + 6) + 8) != 'S') {
      *param_1 = 0;
      return 0xfef9;
    }
    ((undefined1 *)param_1)[0x33] = 0xff;
  }
  return 2;
}


// ---- FUN_0099_199b @ 0099:199b

void FUN_0099_199b(undefined4 param_1,undefined4 param_2)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_DS;
  
  uVar1 = *(undefined4 *)((int)param_2 + 2);
  uVar4 = (undefined2)((ulong)uVar1 >> 0x10);
  iVar2 = (int)uVar1;
  UTIO_002e((int)*(undefined4 *)(iVar2 + 0x6a),(int)((ulong)*(undefined4 *)(iVar2 + 0x6a) >> 0x10));
  UTIO_0002(0x23,0x236,unaff_DS,(int)*(undefined4 *)(iVar2 + 0x6a),
            (int)((ulong)*(undefined4 *)(iVar2 + 0x6a) >> 0x10));
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  if (*(char *)(iVar3 + 0x32) == -1) {
    UTIO_0002(0x10,0x259,unaff_DS,(int)*(undefined4 *)(iVar2 + 0x6a),
              (int)((ulong)*(undefined4 *)(iVar2 + 0x6a) >> 0x10));
  }
  if ((*(char *)(iVar3 + 0x32) == -1) && (*(char *)(iVar3 + 0x33) == -1)) {
    UTIO_0002(4,0x269,unaff_DS,(int)*(undefined4 *)(iVar2 + 0x6a),
              (int)((ulong)*(undefined4 *)(iVar2 + 0x6a) >> 0x10));
  }
  if (*(char *)(iVar3 + 0x33) == -1) {
    UTIO_0002(0xd,0x26d,unaff_DS,(int)*(undefined4 *)(iVar2 + 0x6a),
              (int)((ulong)*(undefined4 *)(iVar2 + 0x6a) >> 0x10));
  }
  UTIO_0002(4,0x27a,unaff_DS,(int)*(undefined4 *)(iVar2 + 0x6a),
            (int)((ulong)*(undefined4 *)(iVar2 + 0x6a) >> 0x10));
  return;
}


// ---- DEUPDT_28_JAN_84_1a56 @ 0099:1a56

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int __stdcall16far DEUPDT_28_JAN_84_1a56(undefined4 param_1,undefined4 param_2)

{
  int iVar1;
  undefined2 uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  
  uVar2 = _UNK_0099_0000;
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  iVar4 = (int)param_2;
  uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 2) >> 0x10);
  iVar1 = (int)*(undefined4 *)(iVar4 + 2);
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  if ((*(char *)(iVar5 + 0x32) == -1) || (*(char *)(iVar5 + 0x34) == -1)) {
    *(undefined1 *)(iVar5 + 0x32) = 0;
    *(undefined1 *)(iVar5 + 0x34) = 0;
    UTIO_0002(0x37,0xfe,uVar2,(int)*(undefined4 *)(iVar1 + 0x6a),
              (int)((ulong)*(undefined4 *)(iVar1 + 0x6a) >> 0x10));
    iVar3 = DEUPDT_28_JAN_84_18bc(iVar4,uVar6);
    if (iVar3 < 0) {
      return iVar3;
    }
    UTIO_0002(0xe,0x135,uVar2,(int)*(undefined4 *)(iVar1 + 0x6a),
              (int)((ulong)*(undefined4 *)(iVar1 + 0x6a) >> 0x10));
  }
  if (*(char *)(iVar5 + 0x33) == -1) {
    *(undefined1 *)(iVar5 + 0x33) = 0;
    UTIO_0002(0x20,0x143,uVar2,(int)*(undefined4 *)(iVar1 + 0x6a),
              (int)((ulong)*(undefined4 *)(iVar1 + 0x6a) >> 0x10));
    iVar4 = DEUPDT_28_JAN_84_0393(iVar4,uVar6);
    if (iVar4 < 0) {
      return iVar4;
    }
    UTIO_0002(0xd,0x163,uVar2,(int)*(undefined4 *)(iVar1 + 0x6a),
              (int)((ulong)*(undefined4 *)(iVar1 + 0x6a) >> 0x10));
  }
  return 2;
}


// ---- FUN_0099_1b26 @ 0099:1b26

void FUN_0099_1b26(undefined4 param_1,undefined4 param_2)

{
  DEUPDT_28_JAN_84_1a56
            ((int)param_1,(int)((ulong)param_1 >> 0x10),(int)param_2,(int)((ulong)param_2 >> 0x10));
  return;
}


// ---- DEUPDT_28_JAN_84_1b51 @ 0099:1b51

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 DEUPDT_28_JAN_84_1b51(undefined2 param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  undefined1 uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined1 *puVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  undefined1 local_3b;
  undefined1 local_3a;
  undefined1 local_39;
  undefined1 local_38;
  undefined1 local_37;
  undefined2 local_36;
  undefined2 local_34;
  undefined1 local_9;
  undefined1 local_8;
  undefined1 local_7;
  uint uStack_6;
  
  puVar5 = &local_3b;
  for (iVar3 = 0x35; iVar3 != 0; iVar3 = iVar3 + -1) {
    puVar1 = puVar5;
    puVar5 = puVar5 + 1;
    *puVar1 = 0;
  }
  local_3b = 0;
  local_9 = 0;
  local_8 = 0;
  local_7 = 0;
  local_3a = 0xff;
  local_39 = 0xff;
  local_38 = 0;
  local_37 = 0;
  local_36 = 0;
  local_34 = _UNK_0099_0000;
  do {
    do {
      uVar6 = (undefined2)((ulong)param_2 >> 0x10);
      uVar4 = (undefined2)param_2;
      uVar2 = DEINPT_08_MAY_84_0a1c(uVar4,uVar6);
                    /* WARNING: Switch is manually overridden */
      switch(uVar2) {
      default:
        uStack_6 = 0xfef9;
        break;
      case 3:
        uStack_6 = FUN_0099_126e(&local_3b,unaff_SS,uVar4,uVar6);
        break;
      case 4:
        uStack_6 = FUN_0099_175b(&local_3b,unaff_SS,uVar4,uVar6);
        break;
      case 5:
        uStack_6 = DEUPDT_28_JAN_84_1a56(&local_3b,unaff_SS,uVar4,uVar6);
        break;
      case 6:
        uVar4 = FUN_0099_1b26(&local_3b,unaff_SS,uVar4,uVar6);
        return uVar4;
      case 7:
        return 2;
      case 9:
        uStack_6 = FUN_0099_1937(&local_3b,unaff_SS,uVar4,uVar6);
      }
    } while (uStack_6 < 0x8000);
    DEHK07_31_OCT_83_0002(uStack_6,uVar4,uVar6);
  } while( true );
}


