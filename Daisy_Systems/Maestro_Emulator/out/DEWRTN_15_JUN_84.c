// ---- FUN_00ad_0002 @ 00ad:0002

uint FUN_00ad_0002(undefined4 *param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  int iVar3;
  uint uVar4;
  int iVar5;
  undefined4 *puVar6;
  int iVar7;
  undefined1 *puVar8;
  undefined1 *puVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  undefined2 unaff_SS;
  int local_32;
  undefined2 local_30;
  uint local_2e;
  int local_2c;
  int local_2a;
  int local_28;
  int local_26;
  uint local_24;
  undefined1 *local_22;
  undefined2 uStack_20;
  undefined4 local_1a;
  undefined1 *local_16;
  undefined1 *local_12;
  undefined1 *local_e;
  int local_a;
  int iStack_8;
  int local_6;
  undefined2 uStack_4;
  
  uVar10 = (undefined2)((ulong)param_1 >> 0x10);
  puVar6 = (undefined4 *)param_1;
  iStack_8 = (int)((ulong)puVar6[1] >> 0x10);
  local_a = (int)puVar6[1];
  local_e = (undefined1 *)*param_1;
  uVar11 = (undefined2)((ulong)local_e >> 0x10);
  local_12 = (undefined1 *)puVar6[3];
  uVar12 = (undefined2)((ulong)param_2 >> 0x10);
  iVar7 = (int)param_2;
  uStack_4 = (undefined2)((ulong)*(undefined4 *)(iVar7 + 2) >> 0x10);
  local_6 = (int)*(undefined4 *)(iVar7 + 2);
  if ((*(byte *)(puVar6 + 5) & 1) == 0) {
    if (iStack_8 == 0 && local_a == 0) {
      local_24 = *(uint *)((undefined1 *)local_e + 1);
    }
    else {
      iVar5 = ((*(int *)(local_a + 6) - *(int *)(local_a + 1)) + *(int *)((undefined1 *)local_e + 1)
              ) - *(int *)((undefined1 *)local_12 + 1);
      iVar3 = DEFR07_31_OCT_83_0002(local_a,iStack_8);
      local_24 = iVar5 - iVar3;
    }
    if (iStack_8 == 0 && local_a == 0) {
      local_32 = DEFR06_12_JUL_83_0002(1,iVar7,uVar12);
      if (local_32 == 0) {
        return 0xfebc;
      }
    }
    else {
      local_32 = *(int *)(local_a + 3);
    }
    local_2e = DEFR04_16_APR_84_06cf
                         (local_32,&local_16,unaff_SS,&local_1a,unaff_SS,local_24,iVar7,uVar12);
    if ((int)local_2e < 2) {
      return local_2e;
    }
    uVar11 = (undefined2)((ulong)local_e >> 0x10);
    puVar8 = (undefined1 *)local_e;
    UTARI2_0002(0x12,puVar8,uVar11);
    _local_22 = (undefined1 *)CONCAT22(uVar11,puVar8);
    uVar13 = (undefined2)((ulong)local_e >> 0x10);
    DEWRUT_26_JUN_84_049d
              (&local_2c,unaff_SS,&local_2a,unaff_SS,&local_28,unaff_SS,&local_26,unaff_SS,
               *(undefined2 *)((undefined1 *)local_e + 0xc),
               *(undefined2 *)((undefined1 *)local_e + 10),puVar8,uVar11,local_a,iStack_8);
    *local_16 = 4;
    puVar8 = (undefined1 *)local_16;
    uVar11 = (undefined2)((ulong)local_16 >> 0x10);
    if (*(char *)(local_6 + 3) == '\0') {
      puVar8[5] = 3;
    }
    else {
      puVar8[5] = 4;
    }
    *(int *)(puVar8 + 8) = local_26;
    *(int *)(puVar8 + 10) = local_28;
    *(int *)(puVar8 + 0xc) = (local_2c - local_28) + 1;
    *(int *)(puVar8 + 0xe) = (local_2a - local_26) + 1;
    *(undefined2 *)(puVar8 + 0x10) = 0;
    UTARI2_0002(*(undefined2 *)(puVar8 + 1),puVar8,uVar11);
    uVar13 = (undefined2)((ulong)local_e >> 0x10);
    puVar9 = (undefined1 *)local_e;
    for (iVar3 = *(int *)(puVar9 + 1); iVar3 != 0; iVar3 = iVar3 + -1) {
      puVar2 = puVar8;
      puVar8 = puVar8 + 1;
      puVar1 = puVar9;
      puVar9 = puVar9 + 1;
      *puVar2 = *puVar1;
    }
    if ((iStack_8 != 0 || local_a != 0) && (0x12 < local_24)) {
      uVar11 = (undefined2)((ulong)local_12 >> 0x10);
      puVar9 = (undefined1 *)local_12;
      UTARI2_0002(*(int *)(local_a + 1) + *(int *)(puVar9 + 1),local_a,iStack_8);
      uVar13 = (undefined2)((ulong)local_e >> 0x10);
      puVar8 = puVar9;
      UTARI2_0002(*(int *)(local_a + 1) + *(int *)((undefined1 *)local_e + 1),(undefined1 *)local_16
                  ,(int)((ulong)local_16 >> 0x10));
      for (iVar3 = local_24 - *(int *)((undefined1 *)local_e + 1); iVar3 != 0; iVar3 = iVar3 + -1) {
        puVar2 = puVar9;
        puVar9 = puVar9 + 1;
        puVar1 = puVar8;
        puVar8 = puVar8 + 1;
        *puVar2 = *puVar1;
      }
    }
    uVar11 = (undefined2)((ulong)local_16 >> 0x10);
    local_2e = DEFR12_12_JUL_83_0002
                         ((undefined1 *)local_16 + 8,uVar11,(undefined1 *)local_16,uVar11,iVar7,
                          uVar12);
    if (0x7fff < local_2e) {
      DEFR05_27_MAR_84_00cb
                ((undefined1 *)local_16,(int)((ulong)local_16 >> 0x10),(int)local_1a,
                 (int)((ulong)local_1a >> 0x10),iVar7,uVar12);
      return local_2e;
    }
  }
  else {
    local_1a = 0;
    local_16 = (undefined1 *)0x0;
  }
  *(undefined2 *)(local_6 + 0x3a) = (undefined1 *)local_16;
  *(undefined2 *)(local_6 + 0x3c) = (int)((ulong)local_16 >> 0x10);
  *(undefined2 *)(local_6 + 0x3e) = (int)local_1a;
  *(undefined2 *)(local_6 + 0x40) = (int)((ulong)local_1a >> 0x10);
  if ((int)((ulong)puVar6[1] >> 0x10) != 0 || (int)puVar6[1] != 0) {
    DEDR12_21_DEC_83_0002(0,(int)puVar6[1],(int)((ulong)puVar6[1] >> 0x10),iVar7,uVar12);
    DEFR13_24_APR_84_0002((int)puVar6[1],(int)((ulong)puVar6[1] >> 0x10));
  }
  DEDR05_06_JAN_84_0002(0xff,(undefined1 *)local_e,(int)((ulong)local_e >> 0x10),0,0,iVar7,uVar12);
  DEDR12_21_DEC_83_0002(0,(undefined1 *)local_16,(int)((ulong)local_16 >> 0x10),iVar7,uVar12);
  DEDR12_21_DEC_83_0002(0xfffe,(undefined1 *)local_16,(int)((ulong)local_16 >> 0x10),iVar7,uVar12);
  local_30 = 0;
  uVar4 = DEPG02_18_JUL_83_0002
                    (&local_30,unaff_SS,(int)puVar6[2],(int)((ulong)puVar6[2] >> 0x10),(int)local_1a
                     ,(int)((ulong)local_1a >> 0x10),local_a,iStack_8,(undefined1 *)local_16,
                     (int)((ulong)local_16 >> 0x10),iVar7,uVar12);
  return uVar4;
}


// ---- FUN_00ad_02f3 @ 00ad:02f3

uint FUN_00ad_02f3(undefined4 param_1,undefined4 param_2)

{
  undefined4 uVar1;
  undefined4 uVar2;
  int iVar3;
  uint uVar4;
  uint uVar5;
  int iVar6;
  int iVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 unaff_SS;
  uint local_22;
  uint local_20;
  uint local_1c;
  undefined2 local_14;
  int local_12;
  undefined2 uStack_10;
  undefined2 local_e;
  undefined2 uStack_c;
  int local_a;
  int iStack_8;
  int local_6;
  int local_4;
  
  uVar8 = (undefined2)((ulong)param_2 >> 0x10);
  iVar6 = (int)param_2;
  uVar1 = *(undefined4 *)(iVar6 + 2);
  uVar9 = (undefined2)((ulong)param_1 >> 0x10);
  iVar7 = (int)param_1;
  local_4 = (int)((ulong)*(undefined4 *)(iVar7 + 4) >> 0x10);
  local_6 = (int)*(undefined4 *)(iVar7 + 4);
  if (local_4 == 0 && local_6 == 0) {
    return 2;
  }
  iStack_8 = (int)((ulong)*(undefined4 *)(iVar7 + 0x20) >> 0x10);
  local_a = (int)*(undefined4 *)(iVar7 + 0x20);
  uStack_c = (undefined2)((ulong)*(undefined4 *)(iVar7 + 0x24) >> 0x10);
  local_e = (undefined2)*(undefined4 *)(iVar7 + 0x24);
  if ((*(byte *)(iVar7 + 0x14) & 1) != 0) {
    if (iStack_8 != 0 || local_a != 0) {
      uVar4 = DEFR05_27_MAR_84_00cb(local_a,iStack_8,local_e,uStack_c,iVar6,uVar8);
      if ((int)uVar4 < 0) {
        return uVar4;
      }
      uVar4 = DEDR09_13_DEC_83_0002(iVar6,uVar8);
      if ((int)uVar4 < 0) {
        return uVar4;
      }
    }
    uVar4 = DEDLTE_01_JUN_84_16a1
                      ((int)*(undefined4 *)(iVar7 + 8),
                       (int)((ulong)*(undefined4 *)(iVar7 + 8) >> 0x10),
                       (int)*(undefined4 *)(iVar7 + 4),
                       (int)((ulong)*(undefined4 *)(iVar7 + 4) >> 0x10),iVar6,uVar8);
    return uVar4;
  }
  uVar4 = DEDLTE_01_JUN_84_16a1
                    ((int)*(undefined4 *)(iVar7 + 8),
                     (int)((ulong)*(undefined4 *)(iVar7 + 8) >> 0x10),
                     (int)*(undefined4 *)(iVar7 + 4),
                     (int)((ulong)*(undefined4 *)(iVar7 + 4) >> 0x10),iVar6,uVar8);
  if ((int)uVar4 < 0) {
    return uVar4;
  }
  local_12 = iVar6 + 0x9c;
  local_14 = *(undefined2 *)(iVar6 + 0xa4);
  uStack_10 = uVar8;
  local_22 = DEDLTE_01_JUN_84_0754(*(undefined2 *)(iVar7 + 0x16),&local_14);
  if (local_22 < 0x8000) {
    if (*(char *)((int)uVar1 + 3) == '\x01') {
      *(undefined2 *)(local_12 + 8) = local_14;
      local_22 = DEDLTE_01_JUN_84_0e00(3,local_a,iStack_8,iVar6,uVar8);
      if ((int)local_22 < 0) {
        uVar4 = *(uint *)(local_12 + 8);
        uVar9 = (undefined2)((ulong)*(undefined4 *)(iVar6 + 0x9c) >> 0x10);
        iVar7 = (int)*(undefined4 *)(iVar6 + 0x9c);
        if (uVar4 == 0) {
          return local_22;
        }
        local_20 = 2;
        for (local_1c = 0; local_1c < uVar4; local_1c = local_1c + 1) {
          iVar3 = local_1c * 0x10;
          uVar1 = *(undefined4 *)(iVar7 + iVar3 + 8);
          if (((int)((ulong)uVar1 >> 0x10) != 0 || (int)uVar1 != 0) &&
             (uVar1 = *(undefined4 *)(iVar7 + iVar3 + 0xc),
             uVar2 = *(undefined4 *)(iVar7 + iVar3 + 8),
             uVar5 = DEFR05_27_MAR_84_00cb
                               ((int)uVar2,(int)((ulong)uVar2 >> 0x10),(int)uVar1,
                                (int)((ulong)uVar1 >> 0x10),iVar6,uVar8), 0x7fff < uVar5)) {
            local_20 = uVar5;
          }
        }
        goto LAB_00ad_0511;
      }
    }
    local_22 = DEDR09_13_DEC_83_0002(iVar6,uVar8);
    if (-1 < (int)local_22) {
      local_14 = *(undefined2 *)(local_12 + 8);
      local_22 = DEPG02_18_JUL_83_0002
                           (&local_14,unaff_SS,0,0,local_e,uStack_c,0,0,local_a,iStack_8,iVar6,uVar8
                           );
    }
  }
  else {
    uVar4 = *(uint *)(local_12 + 8);
    uVar9 = (undefined2)((ulong)*(undefined4 *)(iVar6 + 0x9c) >> 0x10);
    iVar7 = (int)*(undefined4 *)(iVar6 + 0x9c);
    if (uVar4 == 0) {
      return local_22;
    }
    local_20 = 2;
    for (local_1c = 0; local_1c < uVar4; local_1c = local_1c + 1) {
      iVar3 = local_1c * 0x10;
      uVar1 = *(undefined4 *)(iVar7 + iVar3 + 8);
      if (((int)((ulong)uVar1 >> 0x10) != 0 || (int)uVar1 != 0) &&
         (uVar1 = *(undefined4 *)(iVar7 + iVar3 + 0xc), uVar2 = *(undefined4 *)(iVar7 + iVar3 + 8),
         uVar5 = DEFR05_27_MAR_84_00cb
                           ((int)uVar2,(int)((ulong)uVar2 >> 0x10),(int)uVar1,
                            (int)((ulong)uVar1 >> 0x10),iVar6,uVar8), 0x7fff < uVar5)) {
        local_20 = uVar5;
      }
    }
LAB_00ad_0511:
    *(undefined2 *)(local_12 + 8) = 0;
    if ((int)local_20 < 0) {
      return local_20;
    }
  }
  return local_22;
}


// ---- FUN_00ad_056e @ 00ad:056e

uint FUN_00ad_056e(char param_1,int *param_2,undefined4 *param_3,undefined4 param_4)

{
  int iVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  uint uVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  uint local_16;
  uint local_14;
  int local_12;
  int iStack_10;
  
  uVar7 = (undefined2)((ulong)param_4 >> 0x10);
  iVar6 = (int)param_4;
  uVar8 = (undefined2)((ulong)*(undefined4 *)(iVar6 + 0x9c) >> 0x10);
  iVar3 = (int)*(undefined4 *)(iVar6 + 0x9c);
  uVar9 = (undefined2)((ulong)param_3 >> 0x10);
  *(undefined2 *)param_3 = 0;
  *(undefined2 *)((int)(undefined4 *)param_3 + 2) = 0;
  *param_2 = 0;
  if (*(int *)(iVar6 + 0xa4) != 0) {
    uVar5 = SYSL_0087(0,*(int *)(iVar6 + 0xa4) << 2,0,(undefined4 *)param_3,uVar9);
    if (0x7fff < uVar5) {
      return uVar5;
    }
    uVar9 = (undefined2)((ulong)*param_3 >> 0x10);
    iVar4 = (int)*param_3;
    local_14 = 0;
    do {
      if (*(int *)(iVar6 + 0xa4) - 1U < local_14) {
        return 2;
      }
      local_16 = 0;
      if (param_1 == -1) {
        uVar2 = *(undefined4 *)(iVar3 + local_14 * 0x10 + 8);
        iStack_10 = (int)((ulong)uVar2 >> 0x10);
        local_12 = (int)uVar2;
        while ((local_16 < *(uint *)(iVar6 + 0xa4) &&
               (uVar2 = *(undefined4 *)(iVar3 + local_16 * 0x10),
               (int)((ulong)uVar2 >> 0x10) != iStack_10 || (int)uVar2 != local_12))) {
          local_16 = local_16 + 1;
        }
      }
      else {
        uVar2 = *(undefined4 *)(iVar3 + local_14 * 0x10);
        iStack_10 = (int)((ulong)uVar2 >> 0x10);
        local_12 = (int)uVar2;
        while ((local_16 < *(uint *)(iVar6 + 0xa4) &&
               (uVar2 = *(undefined4 *)(iVar3 + local_16 * 0x10 + 8),
               (int)((ulong)uVar2 >> 0x10) != iStack_10 || (int)uVar2 != local_12))) {
          local_16 = local_16 + 1;
        }
      }
      if (*(uint *)(iVar6 + 0xa4) <= local_16) {
        iVar1 = *param_2;
        *(int *)(iVar4 + iVar1 * 4) = local_12;
        *(int *)(iVar4 + iVar1 * 4 + 2) = iStack_10;
        *param_2 = *param_2 + 1;
      }
      local_14 = local_14 + 1;
    } while (local_14 != 0);
  }
  return 2;
}


// ---- FUN_00ad_06bf @ 00ad:06bf

void FUN_00ad_06bf(undefined4 *param_1,byte *param_2,byte *param_3,undefined4 param_4)

{
  byte *pbVar1;
  byte *pbVar2;
  byte bVar3;
  byte *pbVar4;
  byte *pbVar5;
  int iVar6;
  int iVar7;
  byte *pbVar8;
  byte *pbVar9;
  byte *pbVar10;
  undefined2 uVar11;
  int iVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  byte local_11;
  undefined4 local_e;
  undefined4 local_6;
  
  uVar11 = (undefined2)((ulong)param_2 >> 0x10);
  pbVar8 = (byte *)param_2;
  pbVar10 = pbVar8;
  UTARI2_0002(0x12,pbVar8,uVar11);
  local_6 = (byte *)CONCAT22(uVar11,pbVar10);
  if (*pbVar10 < 4) {
    pbVar2 = (byte *)*param_1;
    iVar12 = (int)((ulong)pbVar2 >> 0x10);
    pbVar4 = (byte *)pbVar2;
    if (iVar12 != 0 || pbVar4 != (byte *)0x0) {
      local_11 = DEWR10_20_JAN_84_0002(0x1e2,*(undefined2 *)local_6,*(undefined2 *)pbVar2);
      *(int *)(pbVar4 + 1) = *(int *)(pbVar4 + 1) + -1;
      if ((local_11 == 6) || (local_11 == 3)) {
        if (*local_6 == *pbVar2) {
          *(int *)(pbVar4 + 1) = *(int *)(pbVar4 + 1) + *(int *)(pbVar10 + 1);
        }
        else {
          DEHK07_31_OCT_83_0002(0xfeda,(int)param_4,(int)((ulong)param_4 >> 0x10));
        }
        UTARI2_0002(4,pbVar10,uVar11);
        local_6 = (byte *)CONCAT22(uVar11,pbVar10);
      }
    }
    uVar13 = (undefined2)((ulong)param_3 >> 0x10);
    pbVar5 = (byte *)param_3;
    pbVar9 = pbVar5;
    UTARI2_0002(*(int *)(pbVar5 + 1) + -1,pbVar5,uVar13);
    local_e = (byte *)CONCAT22(uVar13,pbVar9);
    UTARI2_0002(*(undefined2 *)(pbVar8 + 1),pbVar8,uVar11);
    uVar14 = (undefined2)((ulong)local_6 >> 0x10);
    pbVar10 = (byte *)local_6;
    iVar6 = UTARI2_0026(pbVar10,uVar14,pbVar8,uVar11);
    pbVar8 = pbVar9;
    for (iVar7 = iVar6; iVar7 != 0; iVar7 = iVar7 + -1) {
      pbVar1 = pbVar8;
      pbVar8 = pbVar8 + 1;
      pbVar2 = pbVar10;
      pbVar10 = pbVar10 + 1;
      *pbVar1 = *pbVar2;
    }
    if (iVar12 == 0 && pbVar4 == (byte *)0x0) {
      uVar11 = CONCAT11((char)((ulong)local_6 >> 0x18),*local_e);
      bVar3 = DEWR10_20_JAN_84_0002(0x1e2,uVar11,uVar11);
      pbVar9[3] = bVar3;
      iVar12 = iVar6 + -5;
      pbVar10 = pbVar9;
      uVar11 = uVar13;
    }
    else {
      if ((local_11 != 6) && (local_11 != 3)) {
        pbVar9[3] = local_11;
      }
      uVar11 = (undefined2)((ulong)*param_1 >> 0x10);
      pbVar10 = (byte *)(byte *)*param_1;
      iVar12 = iVar6 + -1;
    }
    UTARI2_0002(iVar12,pbVar10,uVar11);
    *(byte **)param_1 = pbVar10;
    *(undefined2 *)((int)(undefined4 *)param_1 + 2) = uVar11;
    UTARI2_0002(iVar6,pbVar9,uVar13);
    iVar12 = UTARI2_0026(pbVar5,uVar13,pbVar9,uVar13);
    *(int *)(pbVar5 + 1) = iVar12;
    *(int *)(pbVar5 + 0xf) = iVar12 + -0xe;
  }
  return;
}


// ---- FUN_00ad_0837 @ 00ad:0837

void FUN_00ad_0837(undefined4 *param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  undefined4 *puVar2;
  undefined1 *puVar3;
  undefined1 *puVar4;
  int iVar5;
  int iVar6;
  undefined4 *puVar7;
  undefined1 *puVar8;
  undefined4 *puVar9;
  undefined1 *puVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  undefined2 unaff_SS;
  undefined2 local_16;
  undefined2 local_14;
  undefined1 *local_12;
  undefined2 local_10;
  undefined1 *local_e;
  undefined2 uStack_c;
  int local_a;
  undefined2 uStack_8;
  undefined1 *local_6;
  
  uVar11 = (undefined2)((ulong)param_2 >> 0x10);
  iVar6 = (int)param_2;
  uVar12 = (undefined2)((ulong)*(undefined4 *)(iVar6 + 0x38) >> 0x10);
  puVar8 = (undefined1 *)(undefined1 *)*(undefined4 *)(iVar6 + 0x38);
  uVar13 = (undefined2)((ulong)param_1 >> 0x10);
  puVar7 = (undefined4 *)param_1;
  local_6 = (undefined1 *)puVar7[0xe];
  puVar4 = (undefined1 *)local_6;
  uStack_8 = (undefined2)((ulong)*param_1 >> 0x10);
  local_a = (int)*param_1;
  puVar10 = puVar8;
  for (iVar5 = 0x12; iVar5 != 0; iVar5 = iVar5 + -1) {
    puVar3 = puVar10;
    puVar10 = puVar10 + 1;
    puVar1 = puVar4;
    puVar4 = puVar4 + 1;
    *puVar3 = *puVar1;
  }
  *(undefined2 *)(puVar8 + 1) = 0x13;
  *(undefined2 *)(puVar8 + 0xf) = 5;
  local_e = puVar8;
  uStack_c = uVar12;
  UTARI2_0002(0x12,puVar8,uVar12);
  *puVar8 = 4;
  local_16 = 0;
  local_14 = 0;
  if (*(char *)(puVar7 + 0xb) == -1) {
    FUN_00ad_06bf(&local_16,unaff_SS,(int)puVar7[0xe],(int)((ulong)puVar7[0xe] >> 0x10),local_e,
                  uStack_c,iVar6,uVar11);
  }
  else {
    *(undefined2 *)(local_e + 10) = *(undefined2 *)(local_a + 10);
    *(undefined2 *)(local_e + 0xc) = *(undefined2 *)(local_a + 0xc);
  }
  FUN_00ad_06bf(&local_16,unaff_SS,(int)*param_1,(int)((ulong)*param_1 >> 0x10),local_e,uStack_c,
                iVar6,uVar11);
  FUN_00ad_06bf(&local_16,unaff_SS,(int)puVar7[0xf],(int)((ulong)puVar7[0xf] >> 0x10),local_e,
                uStack_c,iVar6,uVar11);
  uVar11 = (undefined2)((ulong)puVar7[8] >> 0x10);
  puVar4 = (undefined1 *)(undefined1 *)puVar7[8];
  local_12 = puVar4;
  local_10 = uVar11;
  UTARI2_0002(*(undefined2 *)(puVar4 + 1),puVar4,uVar11);
  puVar9 = puVar7;
  for (iVar5 = 0x48; iVar5 != 0; iVar5 = iVar5 + -1) {
    puVar1 = puVar4;
    puVar4 = puVar4 + 1;
    puVar2 = puVar9;
    puVar9 = (undefined4 *)((int)puVar9 + 1);
    *puVar1 = *(undefined1 *)puVar2;
  }
  *(undefined2 *)(puVar7 + 0x10) = 0;
  *(undefined2 *)((int)puVar7 + 0x42) = 0;
  *(undefined2 *)(puVar7 + 0xf) = 0;
  *(undefined2 *)((int)puVar7 + 0x3e) = 0;
  *(undefined2 *)(puVar7 + 0xe) = 0;
  *(undefined2 *)((int)puVar7 + 0x3a) = 0;
  *(undefined1 **)param_1 = local_e;
  *(undefined2 *)((int)puVar7 + 2) = uStack_c;
  return;
}


// ---- FUN_00ad_0984 @ 00ad:0984

uint FUN_00ad_0984(uint param_1,undefined4 param_2)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  uint local_1a;
  uint local_18;
  uint local_14;
  int local_12;
  int iStack_10;
  
  local_1a = FUN_00ad_056e();
  if (local_1a < 0x8000) {
    local_1a = 2;
    local_18 = 0;
    if (iStack_10 != 0 || local_12 != 0) {
      while ((local_18 < local_14 && (-1 < (int)local_1a))) {
        uVar1 = *(undefined4 *)(local_12 + local_18 * 4);
        iVar3 = (int)((ulong)uVar1 >> 0x10);
        iVar2 = (int)uVar1;
        if ((iVar3 != 0 || iVar2 != 0) && (*(char *)(iVar2 + 5) == '\x04')) {
          local_1a = DEDLTE_01_JUN_84_12a4();
        }
        local_18 = local_18 + 1;
      }
    }
    if ((param_2._2_2_ != 0 || (int)param_2 != 0) && (-1 < (int)local_1a)) {
      local_18 = 0;
      while ((local_18 < param_1 && (-1 < (int)local_1a))) {
        uVar1 = *(undefined4 *)((int)param_2 + local_18 * 4);
        iVar3 = (int)((ulong)uVar1 >> 0x10);
        iVar2 = (int)uVar1;
        if ((iVar3 != 0 || iVar2 != 0) && (*(char *)(iVar2 + 5) == '\x04')) {
          local_1a = DEDLTE_01_JUN_84_0e00();
        }
        local_18 = local_18 + 1;
      }
    }
    if (iStack_10 != 0 || local_12 != 0) {
      SYSL_0090();
    }
  }
  return local_1a;
}


// ---- FUN_00ad_0aa2 @ 00ad:0aa2

uint FUN_00ad_0aa2(int *param_1,int *param_2,undefined4 param_3,undefined4 param_4)

{
  undefined4 uVar1;
  undefined4 uVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 unaff_SS;
  byte bVar9;
  char local_27;
  uint local_1c;
  int local_a;
  int local_8;
  byte *local_6;
  
  uVar6 = (undefined2)((ulong)param_4 >> 0x10);
  iVar4 = (int)param_4;
  local_6 = (byte *)*(undefined4 *)(iVar4 + 2);
  if (((byte *)local_6)[3] == 0) {
    local_27 = '\x03';
  }
  else {
    local_27 = '\x04';
  }
  local_a = 0;
  local_8 = 0;
  uVar7 = (undefined2)((ulong)param_3 >> 0x10);
  iVar5 = (int)param_3;
  uVar3 = DECNCT_28_FEB_85_300a(0,&local_a,unaff_SS,iVar5,uVar7,iVar4,uVar6);
  if (uVar3 < 0x8000) {
    *(undefined1 *)(iVar5 + 0x12) = 0xff;
    bVar9 = 0;
    if ((int)((ulong)*(undefined4 *)(iVar5 + 4) >> 0x10) != 0 ||
        (int)*(undefined4 *)(iVar5 + 4) != 0) {
      DEDR12_21_DEC_83_0002
                (0,(int)*(undefined4 *)(iVar5 + 4),(int)((ulong)*(undefined4 *)(iVar5 + 4) >> 0x10),
                 iVar4,uVar6);
      DEFR13_24_APR_84_0002
                ((int)*(undefined4 *)(iVar5 + 4),(int)((ulong)*(undefined4 *)(iVar5 + 4) >> 0x10));
    }
    if ((((uint)bVar9 << 7 | (uint)*local_6 << 8) & 0x100) != 0) {
      uVar8 = (undefined2)((ulong)param_2 >> 0x10);
      uVar3 = FUN_00ad_056e(0xff,(int *)param_1,(int)((ulong)param_1 >> 0x10),(int *)param_2,uVar8,
                            iVar4,uVar6);
      uVar1 = *(undefined4 *)param_2;
      if (uVar3 < 0x8000) {
        if (((((int *)param_2)[1] != 0 || *param_2 != 0) && (*param_1 != 0)) &&
           ((*(byte *)(iVar5 + 0x29) & 1) != 0)) {
          local_1c = 0;
          do {
            if (*param_1 - 1U < local_1c) break;
            uVar2 = *(undefined4 *)((int)uVar1 + local_1c * 4);
            local_8 = (int)((ulong)uVar2 >> 0x10);
            local_a = (int)uVar2;
            if ((local_8 != 0 || local_a != 0) && (*(char *)(local_a + 5) == local_27)) {
              DEFR13_24_APR_84_0002(local_a,local_8);
            }
            local_1c = local_1c + 1;
          } while (local_1c != 0);
        }
      }
      else {
        DEHK07_31_OCT_83_0002(uVar3,iVar4,uVar6);
      }
    }
    uVar3 = 2;
  }
  return uVar3;
}


// ---- DEWRTN_15_JUN_84_0be2 @ 00ad:0be2

uint __stdcall16far DEWRTN_15_JUN_84_0be2(undefined4 *param_1,undefined4 param_2)

{
  uint *puVar1;
  undefined1 *puVar2;
  undefined4 *puVar3;
  uint uVar4;
  byte extraout_AH;
  undefined2 uVar5;
  byte extraout_AH_00;
  byte extraout_AH_01;
  byte bVar8;
  undefined2 uVar6;
  undefined1 *puVar7;
  byte extraout_AH_02;
  byte extraout_AH_03;
  int iVar9;
  int iVar10;
  undefined4 *puVar11;
  undefined4 *puVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  undefined2 unaff_SS;
  byte bVar15;
  undefined1 uVar16;
  undefined2 local_32;
  uint local_30;
  uint local_2e;
  uint local_2c;
  uint local_2a;
  undefined1 local_28 [2];
  undefined2 local_26;
  undefined4 local_24;
  undefined1 local_20 [4];
  byte *local_1c;
  undefined2 uStack_1a;
  undefined4 local_18;
  undefined1 *local_14;
  undefined2 local_12;
  undefined2 local_10;
  undefined2 local_e;
  byte *local_c;
  undefined4 local_8;
  
  uVar6 = DAT_00ad_0000;
  local_8 = *param_1;
  uVar13 = (undefined2)((ulong)param_2 >> 0x10);
  iVar10 = (int)param_2;
  local_c = (byte *)*(undefined4 *)(iVar10 + 2);
  uVar14 = (undefined2)((ulong)local_c >> 0x10);
  local_18 = (byte *)CONCAT22(uVar14,(byte *)local_c + 0x1c);
  _local_1c = (byte *)CONCAT22(uVar14,(byte *)local_c + 0x18);
  local_10 = 0;
  local_e = 0;
  uVar14 = (undefined2)((ulong)param_1 >> 0x10);
  puVar11 = (undefined4 *)param_1;
  if ((*(byte *)(puVar11 + 4) & 1) == 0) {
    uVar4 = 0;
    if (((*(byte *)(puVar11 + 5) & 1) == 0) ||
       (uVar4 = *(uint *)((int)puVar11 + 6) | *(uint *)(puVar11 + 1), uVar4 != 0)) {
      bVar15 = 0;
      DEPRMP_09_MAY_84_043f(CONCAT11((char)(uVar4 >> 8),1),iVar10,uVar13);
      if (((((uint)bVar15 << 7 | (uint)*(byte *)((int)puVar11 + 0x11) << 8) & 0x100) == 0) &&
         ((*(byte *)((int)puVar11 + 0x29) & 1) == 0)) {
        local_2a = 2;
      }
      else {
        if ((*(byte *)((int)puVar11 + 0x11) & 1) != 0) {
          DEPRMP_09_MAY_84_043f((uint)extraout_AH << 8,iVar10,uVar13);
        }
        uVar16 = 0;
        if (*(int *)((int)puVar11 + 0x36) != 0) {
          local_2a = DEDR09_13_DEC_83_0002(iVar10,uVar13);
          uVar16 = 0;
          if (0x7fff < local_2a) {
            DEHK07_31_OCT_83_0002(local_2a,iVar10,uVar13);
          }
        }
        uVar5 = DEOB04_12_JUL_83_0002(0,(int)local_8,(int)((ulong)local_8 >> 0x10));
        *(undefined2 *)((int)local_8 + 7) = uVar5;
        local_2e = 2;
        local_2c = 2;
        uVar4 = CONCAT11(uVar16,*(undefined1 *)((int)puVar11 + 0x29));
        if (((uVar4 >> 1 | uVar4 << 8) & 0x100) != 0) {
          local_2c = DEWSEG_13_DEC_84_097d(puVar11,uVar14,iVar10,uVar13);
          if ((-1 < (int)local_2c) &&
             (local_2e = DEWSEG_13_DEC_84_03fe(puVar11,uVar14,iVar10,uVar13), -1 < (int)local_2e)) {
            FUN_00ad_0837(puVar11,uVar14,iVar10,uVar13);
            local_8 = *param_1;
            uVar5 = (undefined2)((ulong)local_8 >> 0x10);
            iVar9 = (int)local_8;
            *(undefined2 *)local_18 = *(undefined2 *)(iVar9 + 10);
            *(undefined2 *)((byte *)local_18 + 2) = *(undefined2 *)(iVar9 + 0xc);
            local_30 = DEWRU1_15_FEB_84_0587
                                 (local_20,unaff_SS,local_28,unaff_SS,(byte *)_local_1c,
                                  (int)((ulong)_local_1c >> 0x10),iVar9,uVar5);
          }
          if (0x7fff < local_2e) {
            local_30 = DEFR05_27_MAR_84_00cb
                                 ((int)puVar11[8],(int)((ulong)puVar11[8] >> 0x10),(int)puVar11[9],
                                  (int)((ulong)puVar11[9] >> 0x10),iVar10,uVar13);
            if (0x7fff < local_30) {
              DEHK07_31_OCT_83_0002(local_30,iVar10,uVar13);
            }
            *(undefined2 *)(puVar11 + 8) = 0;
            *(undefined2 *)((int)puVar11 + 0x22) = 0;
            *(undefined2 *)(puVar11 + 9) = 0;
            *(undefined2 *)((int)puVar11 + 0x26) = 0;
            local_2c = local_2e;
          }
          bVar15 = 0;
          if (0x7fff < local_2c) {
            DEWRU1_15_FEB_84_0359(puVar11,uVar14,iVar10,uVar13);
            bVar8 = extraout_AH_00;
            if ((((uint)bVar15 << 7 | (uint)*(byte *)((int)puVar11 + 0x11) << 8) & 0x100) != 0) {
              DEPRMP_09_MAY_84_03e0
                        (CONCAT11(extraout_AH_00,1),(uint)extraout_AH_00 << 8,iVar10,uVar13);
              bVar8 = extraout_AH_01;
            }
            DEPRMP_09_MAY_84_03e0(CONCAT11(bVar8,1),CONCAT11(bVar8,1),iVar10,uVar13);
            return local_2c;
          }
        }
        if ((*(int *)((int)puVar11 + 0x36) == 0) && ((*(byte *)((int)puVar11 + 0x29) & 1) != 0)) {
          *(undefined1 *)(puVar11 + 5) = 0xff;
        }
        local_24 = 0;
        local_26 = 0;
        if ((*local_c & 1) == 0) {
          local_2a = FUN_00ad_0002(puVar11,uVar14,iVar10,uVar13);
        }
        else {
          local_2a = FUN_00ad_0aa2(&local_26,unaff_SS,&local_24,unaff_SS,puVar11,uVar14,iVar10,
                                   uVar13);
        }
        if ((((-1 < (int)local_2a) && (((byte *)local_c)[3] == 1)) && ((*local_c & 1) != 0)) &&
           (local_30 = FUN_00ad_0984(local_26,(int)local_24,(int)((ulong)local_24 >> 0x10),puVar11,
                                     uVar14,iVar10,uVar13), 0x7fff < local_30)) {
          uVar5 = (undefined2)((ulong)local_8 >> 0x10);
          puVar1 = (uint *)((int)local_8 + 5);
          *puVar1 = *puVar1 | 1;
          DEDR05_06_JAN_84_0002(0,(int)local_8,uVar5,0,0,iVar10,uVar13);
          DEPG05_20_JUL_83_0002(0,0,0,0,iVar10,uVar13);
          local_2a = local_30;
        }
        uVar16 = 0;
        if ((0x7fff < local_2a) && (uVar16 = 0, (*local_c & 1) != 0)) {
          local_30 = DECNFG_21_JUN_84_0239(&local_32,unaff_SS,0x57,0,uVar6,iVar10,uVar13);
          uVar16 = 0;
          if (0x7fff < local_30) {
            return local_30;
          }
          *(undefined1 *)((int)puVar11 + 0x12) = 0;
          uVar6 = DEOB04_12_JUL_83_0002(local_32,(int)local_8,(int)((ulong)local_8 >> 0x10));
          *(undefined2 *)((int)local_8 + 7) = uVar6;
          ((byte *)local_c)[4] = 0xff;
        }
        uVar4 = CONCAT11(uVar16,*(undefined1 *)((int)puVar11 + 0x29));
        if (((uVar4 >> 1 | uVar4 << 8) & 0x100) != 0) {
          if (0x7fff < local_2a) {
            uVar6 = (undefined2)((ulong)puVar11[8] >> 0x10);
            puVar7 = (undefined1 *)(undefined1 *)puVar11[8];
            local_14 = puVar7;
            local_12 = uVar6;
            UTARI2_0002(*(undefined2 *)(puVar7 + 1),puVar7,uVar6);
            puVar12 = puVar11;
            for (iVar9 = 0x48; iVar9 != 0; iVar9 = iVar9 + -1) {
              puVar3 = puVar12;
              puVar12 = (undefined4 *)((int)puVar12 + 1);
              puVar2 = puVar7;
              puVar7 = puVar7 + 1;
              *(undefined1 *)puVar3 = *puVar2;
            }
            DEWSEG_13_DEC_84_0c34(puVar11,uVar14,iVar10,uVar13);
            local_8 = *param_1;
            uVar6 = (undefined2)((ulong)local_8 >> 0x10);
            iVar9 = (int)local_8;
            *(undefined2 *)local_18 = *(undefined2 *)(iVar9 + 10);
            *(undefined2 *)((byte *)local_18 + 2) = *(undefined2 *)(iVar9 + 0xc);
            local_30 = DEWRU1_15_FEB_84_0587
                                 (local_20,unaff_SS,local_28,unaff_SS,(byte *)_local_1c,
                                  (int)((ulong)_local_1c >> 0x10),iVar9,uVar6);
          }
          local_30 = DEFR05_27_MAR_84_00cb
                               ((int)puVar11[8],(int)((ulong)puVar11[8] >> 0x10),(int)puVar11[9],
                                (int)((ulong)puVar11[9] >> 0x10),iVar10,uVar13);
          if (0x7fff < local_30) {
            DEHK07_31_OCT_83_0002(local_30,iVar10,uVar13);
          }
          *(undefined2 *)(puVar11 + 8) = 0;
          *(undefined2 *)((int)puVar11 + 0x22) = 0;
          *(undefined2 *)(puVar11 + 9) = 0;
          *(undefined2 *)((int)puVar11 + 0x26) = 0;
        }
        bVar15 = 0;
        if (0x7fff < local_2a) {
          DEWRU1_15_FEB_84_0359(puVar11,uVar14,iVar10,uVar13);
          bVar8 = extraout_AH_02;
          if ((((uint)bVar15 << 7 | (uint)*(byte *)((int)puVar11 + 0x11) << 8) & 0x100) != 0) {
            DEPRMP_09_MAY_84_03e0
                      (CONCAT11(extraout_AH_02,1),(uint)extraout_AH_02 << 8,iVar10,uVar13);
            bVar8 = extraout_AH_03;
          }
          DEPRMP_09_MAY_84_03e0(CONCAT11(bVar8,1),CONCAT11(bVar8,1),iVar10,uVar13);
        }
        iVar10 = (int)((ulong)local_24 >> 0x10);
        if (iVar10 != 0 || (int)local_24 != 0) {
          SYSL_0090((int)local_24,iVar10);
        }
      }
    }
    else {
      local_2a = 0xfec5;
    }
  }
  else {
    local_2a = FUN_00ad_02f3(puVar11,uVar14,iVar10,uVar13);
  }
  return local_2a;
}


