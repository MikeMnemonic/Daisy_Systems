// ---- caseD_41 @ 0091:0002

uint switchD_0091:01a6::caseD_41(char *param_1,undefined4 param_2,undefined4 param_3)

{
  undefined2 in_AX;
  byte bVar2;
  uint uVar1;
  undefined1 extraout_AH;
  undefined2 uVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  
  bVar2 = (byte)((uint)in_AX >> 8);
  uVar3 = (undefined2)param_3;
  uVar5 = (undefined2)((ulong)param_3 >> 0x10);
  if (*param_1 == -1) {
    DEPRMP_09_MAY_84_02e7((uint)bVar2 << 8,CONCAT11(bVar2,2),uVar3,uVar5);
    uVar6 = (undefined2)((ulong)param_2 >> 0x10);
    iVar4 = (int)param_2;
    DEDR05_06_JAN_84_0002(0xff,iVar4,uVar6,0,0,uVar3,uVar5);
    uVar1 = DEOB07_13_JAN_84_0002
                      (*(int *)(iVar4 + 0x12) + *(int *)(iVar4 + 0x14) + -1,iVar4,uVar6,uVar3,uVar5)
    ;
    DEDR06_13_DEC_83_0002(0xff,iVar4,uVar6,0,0,uVar3,uVar5);
    if (0x7fff < uVar1) {
      return uVar1;
    }
  }
  else {
    DEPRMP_09_MAY_84_043f(CONCAT11(bVar2,2),uVar3,uVar5);
    DEPRMP_09_MAY_84_02e7(CONCAT11(extraout_AH,1),CONCAT11(extraout_AH,2),uVar3,uVar5);
  }
  return 2;
}


// ---- FUN_0091_009f @ 0091:009f

uint FUN_0091_009f(char *param_1,undefined4 param_2,undefined4 param_3)

{
  undefined2 uVar1;
  int iVar2;
  uint uVar3;
  undefined1 uVar4;
  int iVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  bool bVar10;
  undefined4 local_e;
  undefined4 local_6;
  
  uVar7 = (undefined2)((ulong)param_3 >> 0x10);
  iVar5 = (int)param_3;
  uVar8 = (undefined2)((ulong)*(undefined4 *)(iVar5 + 2) >> 0x10);
  iVar2 = (int)*(undefined4 *)(iVar5 + 2);
  local_6 = (int *)CONCAT22(uVar8,(int *)(iVar2 + 0x1c));
  local_e = (int *)CONCAT22(uVar8,(int *)(iVar2 + 0x18));
  iVar6 = (int)param_2;
  uVar9 = (undefined2)((ulong)param_2 >> 0x10);
  if (*param_1 == -1) {
    uVar3 = DEHK06_17_FEB_84_004e
                      (*(undefined2 *)(iVar6 + 0x12),*(undefined2 *)(iVar6 + 0x14),
                       *(undefined2 *)(iVar2 + 0x1e),*local_6,iVar5,uVar7);
    if (0x7fff < uVar3) {
      return uVar3;
    }
    DEDR05_06_JAN_84_0002(0xff,iVar6,uVar9,0,0,iVar5,uVar7);
    *(int *)(iVar6 + 10) = *local_6;
    *(undefined2 *)(iVar6 + 0xc) = *(undefined2 *)(iVar2 + 0x1e);
    DEDR06_13_DEC_83_0002(0xff,iVar6,uVar9,0,0,iVar5,uVar7);
  }
  else {
    *(int *)(iVar6 + 10) = *local_6;
    uVar1 = *(undefined2 *)(iVar2 + 0x1e);
    *(undefined2 *)(iVar6 + 0xc) = uVar1;
    uVar4 = (undefined1)((uint)uVar1 >> 8);
    DEPRMP_09_MAY_84_0363(CONCAT11(uVar4,1),CONCAT11(uVar4,2),iVar5,uVar7);
  }
  if ((*local_6 != 0) || (bVar10 = *(char *)(iVar2 + 0x13) == '\x01', !bVar10)) {
    if (*(int *)(iVar2 + 0x1e) != 0) goto LAB_0091_019b;
    bVar10 = *(char *)(iVar2 + 0x13) == '\x03';
  }
  if (bVar10) {
    return 2;
  }
LAB_0091_019b:
                    /* WARNING: Switch is manually overridden */
  switch(*(undefined1 *)(iVar2 + 0x13)) {
  case 0:
    iVar5 = *local_6 + 1;
    break;
  case 1:
    iVar5 = *local_6 + -1;
    break;
  case 2:
    iVar5 = *local_6;
  }
  *local_e = iVar5;
                    /* WARNING: Switch is manually overridden */
  switch(*(undefined1 *)(iVar2 + 0x13)) {
  default:
    iVar5 = *(int *)(iVar2 + 0x1e);
    break;
  case 2:
    iVar5 = *(int *)(iVar2 + 0x1e) + 1;
    break;
  case 3:
    iVar5 = *(int *)(iVar2 + 0x1e) + -1;
  }
  *(int *)(iVar2 + 0x1a) = iVar5;
  return 2;
}


// ---- FUN_0091_0214 @ 0091:0214

void FUN_0091_0214(undefined4 param_1,undefined2 param_2,undefined2 param_3,undefined4 param_4)

{
  undefined4 uVar1;
  undefined4 uVar2;
  uint uVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  
  uVar5 = (undefined2)((ulong)param_4 >> 0x10);
  iVar4 = (int)param_4;
  uVar1 = *(undefined4 *)(iVar4 + 2);
  uVar3 = DEDR09_13_DEC_83_0002(iVar4,uVar5);
  if (0x7fff < uVar3) {
    DEHK07_31_OCT_83_0002(uVar3,iVar4,uVar5);
  }
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  uVar2 = *(undefined4 *)((int)param_1 + 0xc);
  if ((int)((ulong)uVar2 >> 0x10) != 0 || (int)uVar2 != 0) {
    uVar2 = *(undefined4 *)((int)param_1 + 0xc);
    DEDR12_21_DEC_83_0002(0xfffe,(int)uVar2,(int)((ulong)uVar2 >> 0x10),iVar4,uVar5);
  }
  if (*(char *)((int)uVar1 + 3) == '\x01') {
    DEMENP_23_FEB_84_081e(0,0,iVar4,uVar5);
  }
  return;
}


// ---- FUN_0091_0289 @ 0091:0289

uint FUN_0091_0289(int param_1,undefined4 param_2,undefined1 *param_3,undefined4 *param_4,
                  undefined4 *param_5,undefined4 param_6)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  int iVar8;
  undefined1 *puVar9;
  undefined1 *puVar10;
  undefined1 *puVar11;
  int iVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  undefined2 uVar15;
  undefined2 unaff_SS;
  undefined1 local_36;
  uint uStack_35;
  undefined1 *local_32;
  undefined2 uStack_30;
  undefined1 *local_2e;
  int iStack_2c;
  undefined1 *local_26;
  int iStack_24;
  undefined1 local_1e [4];
  undefined1 local_1a [4];
  undefined1 *local_16;
  int iStack_14;
  undefined1 *local_12;
  int iStack_10;
  uint local_e;
  undefined2 local_a;
  int local_8;
  int local_6;
  int local_4;
  
  local_4 = 0;
  local_26 = (undefined1 *)0x0;
  iStack_24 = 0;
  iVar12 = (int)((ulong)*param_4 >> 0x10);
  puVar3 = (undefined1 *)(undefined1 *)*param_4;
  if (param_1 == -1) {
    _local_36 = (uint3)uStack_35 << 8;
  }
  else {
    _local_36 = CONCAT21(uStack_35,0xff);
  }
  uVar13 = (undefined2)((ulong)param_6 >> 0x10);
  iVar8 = (int)param_6;
  puVar9 = (undefined1 *)param_3;
  iVar5 = (int)((ulong)param_3 >> 0x10);
  if (*(char *)((int)*(undefined4 *)(iVar8 + 2) + 3) == '\0') {
    _local_36 = CONCAT11(0xff,local_36);
    uVar6 = _local_36;
  }
  else {
    _local_36 = CONCAT11(puVar9[4],local_36);
    uVar6 = _local_36;
  }
  _local_36 = CONCAT12(uStack_35._1_1_,uVar6);
  puVar11 = (undefined1 *)0x0;
  iVar4 = 0;
  while( true ) {
    puVar10 = puVar9;
    DEFNDT_03_APR_84_07be
              (uVar6,param_1,uStack_35,*(undefined2 *)(puVar9 + 3),puVar11,iVar4,puVar3,iVar12);
    _local_12 = (undefined1 *)CONCAT22(iVar5,puVar10);
    if (iVar5 == 0 && puVar10 == (undefined1 *)0x0) break;
    puVar11 = puVar10;
    iVar4 = iVar5;
    if (*(int *)(puVar10 + 0x14) * *(int *)(puVar10 + 0x12) !=
        *(int *)(puVar9 + 0x14) * *(int *)(puVar9 + 0x12)) {
      local_4 = local_4 + 1;
      local_26 = puVar10;
      iStack_24 = iVar5;
    }
  }
  if ((local_4 == 0) || (iStack_24 == 0 && local_26 == (undefined1 *)0x0)) {
    local_26 = puVar9;
    iStack_24 = iVar5;
  }
  iVar4 = DEFR07_31_OCT_83_0002(puVar3,iVar12);
  local_6 = (*(int *)(puVar9 + 0x14) * *(int *)(puVar9 + 0x12) -
            *(int *)(local_26 + 0x14) * *(int *)(local_26 + 0x12)) * local_4 * 2 +
            ((*(int *)(puVar3 + 6) - iVar4) - *(int *)(puVar3 + 1));
  local_e = DEFR04_16_APR_84_06cf
                      (*(undefined2 *)(puVar3 + 3),local_1a,unaff_SS,local_1e,unaff_SS,local_6,iVar8
                       ,uVar13);
  if (local_e < 0x8000) {
    puVar11 = puVar9;
    DEFNDT_03_APR_84_07be(uVar6,param_1,uStack_35,*(undefined2 *)(puVar9 + 3),0,0,puVar3,iVar12);
    uStack_30 = local_1a._2_2_;
    local_32 = local_1a._0_2_;
    local_a = *(undefined2 *)(local_32 + 6);
    local_12 = puVar11;
    local_2e = puVar3;
    iStack_2c = iVar12;
    while (iStack_10 = iVar5, iVar5 != 0 || local_12 != (undefined1 *)0x0) {
      puVar11 = local_2e;
      puVar10 = local_32;
      uVar7 = uStack_30;
      uVar14 = UTARI2_0026(local_2e,iStack_2c,local_12,iVar5);
      UTARI2_0002(uVar14,puVar10,uVar7);
      _local_16 = (undefined1 *)CONCAT22(iStack_2c,puVar11);
      local_8 = UTARI2_0026(local_2e,iStack_2c,local_12,iStack_10);
      local_8 = local_8 + 0x18;
      for (iVar4 = local_8; iVar4 != 0; iVar4 = iVar4 + -1) {
        puVar2 = local_32;
        local_32 = local_32 + 1;
        puVar1 = local_2e;
        local_2e = local_2e + 1;
        *puVar2 = *puVar1;
      }
      uStack_30 = (undefined2)((ulong)_local_16 >> 0x10);
      local_32 = (undefined1 *)_local_16;
      *(undefined2 *)(local_32 + 1) = *(undefined2 *)(puVar9 + 1);
      *(undefined2 *)(local_32 + 0xf) = *(undefined2 *)(puVar9 + 0xf);
      if (local_32[0x11] == puVar9[0x11]) {
        *(undefined2 *)(local_32 + 0x14) = *(undefined2 *)(puVar9 + 0x14);
        *(undefined2 *)(local_32 + 0x12) = *(undefined2 *)(puVar9 + 0x12);
      }
      else {
        *(undefined2 *)(local_32 + 0x14) = *(undefined2 *)(puVar9 + 0x12);
        *(undefined2 *)(local_32 + 0x12) = *(undefined2 *)(puVar9 + 0x14);
      }
      puVar11 = puVar9 + 0x16;
      puVar10 = local_32 + 0x16;
      for (iVar4 = *(int *)(local_32 + 0x14) * 2 * *(int *)(local_32 + 0x12); iVar4 != 0;
          iVar4 = iVar4 + -1) {
        puVar2 = puVar10;
        puVar10 = puVar10 + 1;
        puVar1 = puVar11;
        puVar11 = puVar11 + 1;
        *puVar2 = *puVar1;
      }
      UTARI2_0002(*(int *)(local_32 + 1) + -2,local_32,uStack_30);
      iStack_2c = iStack_10;
      local_2e = local_12;
      UTARI2_0002(*(int *)(local_12 + 1) + -2,local_12,iStack_10);
      puVar11 = local_2e;
      puVar10 = local_32;
      for (iVar4 = 2; iVar4 != 0; iVar4 = iVar4 + -1) {
        puVar2 = puVar10;
        puVar10 = puVar10 + 1;
        puVar1 = puVar11;
        puVar11 = puVar11 + 1;
        *puVar2 = *puVar1;
      }
      UTARI2_0002(2,local_32,uStack_30);
      UTARI2_0002(2,local_2e,iStack_2c);
      puVar11 = puVar9;
      DEFNDT_03_APR_84_07be
                (uVar6,param_1,uStack_35,*(undefined2 *)(puVar9 + 3),local_12,iStack_10,puVar3,
                 iVar12);
      local_12 = puVar11;
    }
    *(undefined2 *)(local_1a._0_2_ + 6) = local_a;
    iVar5 = DEFR07_31_OCT_83_0002(puVar3,iVar12);
    iVar5 = *(int *)(puVar3 + 6) - iVar5;
    local_8 = UTARI2_0026(puVar3,iVar12,local_2e,iStack_2c);
    local_8 = iVar5 - local_8;
    for (iVar12 = local_8; iVar12 != 0; iVar12 = iVar12 + -1) {
      puVar2 = local_32;
      local_32 = local_32 + 1;
      puVar1 = local_2e;
      local_2e = local_2e + 1;
      *puVar2 = *puVar1;
    }
    uVar14 = (undefined2)((ulong)*param_4 >> 0x10);
    uVar6 = (undefined2)*param_4;
    uVar15 = (undefined2)((ulong)*param_5 >> 0x10);
    uVar7 = (undefined2)*param_5;
    local_e = DEPG02_18_JUL_83_0002
                        ((int)param_2,(int)((ulong)param_2 >> 0x10),uVar7,uVar15,uVar7,uVar15,uVar6,
                         uVar14,uVar6,uVar14,iVar8,uVar13);
    if (-1 < (int)local_e) {
      *(int *)param_5 = local_1e._0_2_;
      *(undefined2 *)((int)(undefined4 *)param_5 + 2) = local_1e._2_2_;
      *(undefined1 **)param_4 = local_1a._0_2_;
      *(undefined2 *)((int)(undefined4 *)param_4 + 2) = local_1a._2_2_;
      local_e = 2;
    }
  }
  return local_e;
}


// ---- FUN_0091_0606 @ 0091:0606

undefined2 FUN_0091_0606(undefined4 param_1,undefined4 param_2)

{
  undefined4 uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  
  uVar1 = *(undefined4 *)((int)param_2 + 0x24);
  uVar3 = (undefined2)((ulong)uVar1 >> 0x10);
  iVar2 = (int)uVar1;
  DEHK08_12_JUL_83_0002(iVar2,uVar3);
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  if (*(char *)(iVar2 + *(int *)(iVar2 + 6) + 8) == 'D') {
    *(undefined1 *)((int)param_1 + 7) = 0xff;
  }
  else {
    if (*(char *)(iVar2 + *(int *)(iVar2 + 6) + 8) != 'U') {
      return 0xfebe;
    }
    *(undefined1 *)((int)param_1 + 7) = 0;
  }
  return 2;
}


// ---- FUN_0091_065b @ 0091:065b

int FUN_0091_065b(int param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  int iVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_4 >> 0x10);
  *(undefined2 *)((int)param_4 + 0xa4) = 0;
  iVar1 = DEFR05_27_MAR_84_00cb
                    ((int)param_3,(int)((ulong)param_3 >> 0x10),(int)param_2,
                     (int)((ulong)param_2 >> 0x10),(int)param_4,uVar2);
  if (-1 < iVar1) {
    iVar1 = param_1;
  }
  return iVar1;
}


// ---- FUN_0091_069b @ 0091:069b

void FUN_0091_069b(undefined4 param_1,undefined4 param_2)

{
  uint uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 local_a;
  
  local_a = 0;
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  iVar4 = iVar3;
  DEFI07_31_OCT_83_0002(0xff,6,0,0,iVar3,uVar5);
  uVar1 = *(uint *)(iVar4 + 0x10);
  UTARI2_0002(0x12,iVar4,uVar5);
  for (; local_a < uVar1; local_a = local_a + 1) {
    iVar2 = local_a * 0xe;
    uVar6 = (undefined2)((ulong)param_2 >> 0x10);
    if (*(char *)(iVar4 + iVar2 + 4) == '\x06') {
      *(undefined2 *)(iVar4 + iVar2) = 0;
      *(undefined2 *)(iVar4 + iVar2 + 5) = 0;
      *(undefined2 *)(iVar4 + iVar2 + 2) = 0;
      *(undefined1 *)(iVar4 + iVar2 + 4) = 5;
      DEWR07_20_JUL_83_0002(0xff,local_a,iVar3,uVar5,(int)param_2,uVar6);
    }
    iVar2 = local_a * 0xe;
    if (*(char *)(iVar4 + iVar2 + 0xb) == '\x06') {
      *(undefined2 *)(iVar4 + iVar2 + 7) = 0;
      *(undefined2 *)(iVar4 + iVar2 + 0xc) = 0;
      *(undefined2 *)(iVar4 + iVar2 + 9) = 0;
      *(undefined1 *)(iVar4 + iVar2 + 0xb) = 5;
      DEWR07_20_JUL_83_0002(0,local_a,iVar3,uVar5,(int)param_2,uVar6);
    }
  }
  return;
}


// ---- FUN_0091_0763 @ 0091:0763

undefined2 FUN_0091_0763(undefined4 param_1)

{
  int iVar1;
  undefined1 uVar2;
  int local_6;
  
  iVar1 = 0;
  local_6 = 0;
  do {
    uVar2 = (undefined1)((uint)iVar1 >> 8);
    DEFI07_31_OCT_83_0002
              (CONCAT11(uVar2,0xff),CONCAT11(uVar2,3),local_6,0,(int)param_1,
               (int)((ulong)param_1 >> 0x10));
    if (local_6 == 0) {
      return 0;
    }
    iVar1 = *(int *)(local_6 + 0x12) * *(int *)(local_6 + 0x14) * 2;
  } while (*(int *)(local_6 + iVar1 + 0x16) != -1);
  return CONCAT11((char)((uint)iVar1 >> 8),0xff);
}


// ---- FUN_0091_07b3 @ 0091:07b3

int FUN_0091_07b3(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  char cVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  undefined1 *puVar7;
  undefined1 *puVar8;
  undefined1 *puVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  int iVar12;
  undefined2 uVar13;
  undefined2 unaff_SS;
  undefined1 local_38 [20];
  uint local_24;
  undefined2 local_22;
  int local_20;
  undefined2 local_1e;
  undefined2 local_1c;
  undefined1 *local_1a;
  undefined2 uStack_18;
  undefined1 local_16 [4];
  undefined1 *local_12;
  int iStack_10;
  undefined1 local_e [4];
  undefined1 *local_a;
  int iStack_8;
  undefined4 local_6;
  
  uVar10 = (undefined2)((ulong)param_3 >> 0x10);
  iVar5 = (int)param_3;
  local_6 = *(undefined4 *)(iVar5 + 2);
  uVar11 = (undefined2)((ulong)param_2 >> 0x10);
  iVar6 = (int)param_2;
  if (*(int *)(iVar6 + 0x16) != 0 || *(int *)(iVar6 + 0x14) != 0) {
    iVar12 = (int)((ulong)*(undefined4 *)(iVar6 + 0x14) >> 0x10);
    puVar7 = (undefined1 *)(undefined1 *)*(undefined4 *)(iVar6 + 0x14);
    DEFR08_16_DEC_83_000f
              (local_e,unaff_SS,0,0,puVar7,iVar12,(int)*(undefined4 *)(iVar6 + 0xc),
               (int)((ulong)*(undefined4 *)(iVar6 + 0xc) >> 0x10),(int)*(undefined4 *)(iVar6 + 0x10)
               ,(int)((ulong)*(undefined4 *)(iVar6 + 0x10) >> 0x10),iVar5,uVar10);
    if (iVar12 != 0 || puVar7 != (undefined1 *)0x0) {
      local_22 = 0;
      local_a = puVar7;
      iStack_8 = iVar12;
      local_24 = DEPG02_18_JUL_83_0002
                           (&local_22,unaff_SS,(int)*(undefined4 *)(iVar6 + 0x10),
                            (int)((ulong)*(undefined4 *)(iVar6 + 0x10) >> 0x10),local_e._0_2_,
                            local_e._2_2_,(int)*(undefined4 *)(iVar6 + 0xc),
                            (int)((ulong)*(undefined4 *)(iVar6 + 0xc) >> 0x10),puVar7,iVar12,iVar5,
                            uVar10);
      if ((int)local_24 < 0) {
        return local_24;
      }
      cVar3 = FUN_0091_0763(local_a,iStack_8);
      if (cVar3 == -1) {
        _local_12 = (undefined1 *)CONCAT22(iStack_8,local_a);
LAB_0091_09ad:
        local_24 = DEDR09_13_DEC_83_0002(iVar5,uVar10);
        if (0x7fff < local_24) {
          DEHK07_31_OCT_83_0002(local_24,iVar5,uVar10);
        }
        DEFR14_24_APR_84_0002
                  ((int)*(undefined4 *)(iVar6 + 0xc),
                   (int)((ulong)*(undefined4 *)(iVar6 + 0xc) >> 0x10));
        DEFR13_24_APR_84_0002
                  ((int)*(undefined4 *)(iVar6 + 0xc),
                   (int)((ulong)*(undefined4 *)(iVar6 + 0xc) >> 0x10));
        DEDR12_21_DEC_83_0002
                  (0xfffe,(undefined1 *)_local_12,(int)((ulong)_local_12 >> 0x10),iVar5,uVar10);
        if (*(char *)((int)local_6 + 3) == '\x01') {
          DEMENP_23_FEB_84_081e(0,0,iVar5,uVar10);
        }
        return 2;
      }
      if ((local_a[5] == '\x03') || (local_a[5] == '\x04')) {
        FUN_0091_069b(local_a,iStack_8,iVar5,uVar10);
      }
      local_1c = 0x14;
      local_24 = DEFR09_13_JAN_84_0002
                           (&local_1c,unaff_SS,local_38,unaff_SS,*(undefined2 *)(local_a + 5),iVar5,
                            uVar10);
      if (-1 < (int)local_24) {
        iVar4 = *(int *)(local_a + 6) - *(int *)(local_a + 1);
        iVar12 = DEFR07_31_OCT_83_0002(local_a,iStack_8);
        iVar4 = iVar4 - iVar12;
        local_20 = DEOB08_12_JUL_83_0002(local_1c);
        local_20 = local_20 + iVar4;
        local_24 = DEFR04_16_APR_84_06cf
                             (*(undefined2 *)(local_a + 3),&local_12,unaff_SS,local_16,unaff_SS,
                              local_20,iVar5,uVar10);
        if (local_24 < 0x8000) {
          local_1e = *(undefined2 *)((undefined1 *)_local_12 + 6);
          iVar12 = local_20 + *(int *)(local_a + 1);
          local_20 = DEOB08_12_JUL_83_0002(local_1c);
          uVar13 = (undefined2)((ulong)_local_12 >> 0x10);
          puVar8 = (undefined1 *)_local_12;
          local_20 = iVar12 - local_20;
          puVar7 = local_a;
          puVar9 = puVar8;
          for (iVar12 = local_20; iVar12 != 0; iVar12 = iVar12 + -1) {
            puVar2 = puVar9;
            puVar9 = puVar9 + 1;
            puVar1 = puVar7;
            puVar7 = puVar7 + 1;
            *puVar2 = *puVar1;
          }
          *(undefined2 *)(puVar8 + 6) = local_1e;
          UTARI2_0002(local_20,puVar8,uVar13);
          _local_1a = (undefined1 *)CONCAT22(uVar13,puVar8);
          DEFR10_12_JUL_83_0002
                    (puVar8,uVar13,(undefined1 *)_local_12,(int)((ulong)_local_12 >> 0x10),local_1c,
                     local_38,unaff_SS);
          uVar13 = DEOB04_12_JUL_83_0002(0,(int)param_1,(int)((ulong)param_1 >> 0x10));
          *(undefined2 *)((undefined1 *)_local_1a + 7) = uVar13;
          local_24 = DEPG02_18_JUL_83_0002
                               (&local_22,unaff_SS,local_e._0_2_,local_e._2_2_,local_16._0_2_,
                                local_16._2_2_,local_a,iStack_8,(undefined1 *)_local_12,
                                (int)((ulong)_local_12 >> 0x10),iVar5,uVar10);
          if ((int)local_24 < 0) {
            return local_24;
          }
          goto LAB_0091_09ad;
        }
      }
      iVar5 = FUN_0091_065b(local_24,local_e._0_2_,local_e._2_2_,local_a,iStack_8,iVar5,uVar10);
      return iVar5;
    }
  }
  return -0x142;
}


// ---- FUN_0091_0a1d @ 0091:0a1d

undefined2
FUN_0091_0a1d(undefined2 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
             undefined4 param_5,undefined4 param_6,undefined4 param_7)

{
  int iVar1;
  undefined2 uVar2;
  int iVar3;
  undefined2 unaff_DS;
  
  uVar2 = (undefined2)((ulong)param_7 >> 0x10);
  iVar1 = (int)param_7;
  *(undefined2 *)(iVar1 + 0xa4) = 0;
  iVar3 = (int)((ulong)param_5 >> 0x10);
  if (iVar3 != 0 || (int)param_5 != 0) {
    DEFR05_27_MAR_84_00cb((int)param_5,iVar3,(int)param_6,(int)((ulong)param_6 >> 0x10),iVar1,uVar2)
    ;
  }
  iVar3 = (int)((ulong)param_4 >> 0x10);
  if (iVar3 != 0 || (int)param_4 != 0) {
    DEFR05_27_MAR_84_00cb((int)param_4,iVar3,(int)param_3,(int)((ulong)param_3 >> 0x10),iVar1,uVar2)
    ;
  }
  DECNFG_21_JUN_84_0239((int)param_2 + 7,(int)((ulong)param_2 >> 0x10),0x57,0,unaff_DS,iVar1,uVar2);
  return param_1;
}


// ---- FUN_0091_0a9e @ 0091:0a9e

uint FUN_0091_0a9e(char *param_1,undefined4 param_2,undefined4 param_3)

{
  int iVar1;
  uint uVar2;
  undefined2 uVar3;
  int iVar4;
  undefined1 uVar5;
  char *pcVar6;
  int iVar7;
  uint uVar8;
  uint uVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  int iVar14;
  undefined2 unaff_SS;
  uint uVar15;
  uint uVar16;
  undefined2 local_2a;
  int local_28;
  uint local_24;
  undefined4 local_1e;
  undefined4 local_1a;
  undefined4 local_16;
  uint local_12;
  uint uStack_10;
  undefined4 local_e;
  uint local_a;
  uint uStack_8;
  int local_6;
  uint uStack_4;
  
  uVar10 = (undefined2)((ulong)param_1 >> 0x10);
  pcVar6 = (char *)param_1;
  if (*(int *)(pcVar6 + 0xe) == 0 && *(int *)(pcVar6 + 0xc) == 0) {
    return 0xfedb;
  }
  if (pcVar6[4] == -1) {
    return 0xfea4;
  }
  if (*param_1 == '\0') {
    return 0xfed6;
  }
  uVar11 = (undefined2)((ulong)param_3 >> 0x10);
  iVar7 = (int)param_3;
  uVar12 = (undefined2)((ulong)*(undefined4 *)(iVar7 + 2) >> 0x10);
  iVar1 = (int)*(undefined4 *)(iVar7 + 2);
  uVar13 = (undefined2)((ulong)param_2 >> 0x10);
  uVar9 = (uint)param_2;
  *(char *)(uVar9 + 4) = pcVar6[4];
  uStack_4 = (uint)((ulong)*(undefined4 *)(pcVar6 + 0x14) >> 0x10);
  local_6 = (int)*(undefined4 *)(pcVar6 + 0x14);
  local_e = *(undefined4 *)(pcVar6 + 0xc);
  if (pcVar6[7] == -1) {
    if (*param_1 == '\0') {
      DEPRMP_09_MAY_84_043f(CONCAT11((char)((ulong)local_e >> 8),2),iVar7,uVar11);
    }
    else {
      DEDR05_06_JAN_84_0002(0xff,uVar9,uVar13,0,0,iVar7,uVar11);
    }
    uVar12 = DEOB04_12_JUL_83_0002(0,uVar9,uVar13);
    *(undefined2 *)(uVar9 + 7) = uVar12;
    uVar9 = FUN_0091_07b3(uVar9,uVar13,pcVar6,uVar10,iVar7,uVar11);
    return uVar9;
  }
  if ((*(char *)(iVar1 + 3) == '\0') && (*(char *)((int)local_e + 5) == '\x03')) {
    local_24 = DEFNDT_03_APR_84_03d1(uVar9,uVar13,pcVar6,uVar10,iVar7,uVar11);
    if ((int)local_24 < 0) {
      return local_24;
    }
    if (pcVar6[5] == -1) {
      DEDR05_06_JAN_84_0002(0xff,uVar9,uVar13,0,0,iVar7,uVar11);
      *(undefined2 *)(uVar9 + 5) = 0;
      *(undefined1 *)(uVar9 + 4) = 2;
    }
  }
  uVar3 = DEOB04_12_JUL_83_0002(0,uVar9,uVar13);
  uVar2 = uStack_4;
  *(undefined2 *)(uVar9 + 7) = uVar3;
  local_28 = *(int *)(uVar9 + 0x12) * *(int *)(uVar9 + 0x14);
  iVar4 = local_28 * 2;
  *(int *)(uVar9 + 1) = iVar4 + 0x18;
  *(int *)(uVar9 + 0xf) = iVar4 + 10;
  *(undefined2 *)(uVar9 + iVar4 + 0x16) = *(undefined2 *)(pcVar6 + 10);
  uVar8 = uVar9;
  DEFR08_16_DEC_83_000f
            (&local_1a,unaff_SS,uVar9,uVar13,local_6,uStack_4,(int)*(undefined4 *)(pcVar6 + 0xc),
             (int)((ulong)*(undefined4 *)(pcVar6 + 0xc) >> 0x10),(int)*(undefined4 *)(pcVar6 + 0x10)
             ,(int)((ulong)*(undefined4 *)(pcVar6 + 0x10) >> 0x10),iVar7,uVar11);
  uStack_10 = uVar2;
  local_12 = uVar8;
  if ((uVar2 | uVar8) == 0) {
    FUN_0091_0214(pcVar6,uVar10,uVar9,uVar13,iVar7,uVar11);
    return 0xfefd;
  }
  uVar5 = (undefined1)((uVar2 | uVar8) >> 8);
  if (((pcVar6[3] & 1U) != 0) && (*(char *)(uVar9 + 3) == '\x03')) {
    uVar15 = 0;
    uVar16 = 0;
    while( true ) {
      DEFI07_31_OCT_83_0002(CONCAT11(uVar5,0xff),CONCAT11(uVar5,3),uVar15,uVar16,local_12,uStack_10)
      ;
      _local_a = CONCAT22(uVar2,uVar8);
      if (uVar2 == 0 && uVar8 == 0) break;
      iVar4 = *(int *)(uVar8 + 0x12) * *(int *)(uVar8 + 0x14) * 2;
      if (*(int *)(uVar8 + iVar4 + 0x16) == -1) {
        *(undefined1 *)(uVar8 + 4) = 0;
      }
      uVar5 = (undefined1)((uint)iVar4 >> 8);
      uVar15 = uVar8;
      uVar16 = uVar2;
    }
  }
  DEFR13_24_APR_84_0002(local_12,uStack_10);
  DEFR14_24_APR_84_0002(local_12,uStack_10);
  local_16 = 0;
  if ((((uStack_4 == 0 && local_6 == 0) || (*(char *)(iVar1 + 3) != '\0')) ||
      (*(char *)(local_6 + 4) != '\x02')) ||
     ((pcVar6[5] != '\0' ||
      (iVar4 = DEFNDT_03_APR_84_0556(local_12,uStack_10,iVar7,uVar11), -1 < iVar4)))) {
    if ((*(char *)((int)local_e + 5) == '\x03') && (pcVar6[5] == -1)) {
      if (*(int *)(pcVar6 + 10) != -1) goto LAB_0091_0dc4;
      iVar4 = DEFNDT_03_APR_84_01a7(local_12,uStack_10,uVar9,uVar13,pcVar6,uVar10,iVar7,uVar11);
      goto LAB_0091_0d71;
    }
  }
  else {
LAB_0091_0d71:
    if (iVar4 < 0) goto LAB_0091_0dc4;
  }
  local_2a = 0;
  if ((*(char *)(iVar1 + 3) == '\0') || (*(char *)(iVar1 + 3) == '\x01')) {
    local_16 = CONCAT22(uStack_10,local_12);
    local_1e = local_1a;
    local_24 = FUN_0091_0289(*(undefined2 *)(pcVar6 + 10),&local_2a,unaff_SS,uVar9,uVar13,&local_12,
                             unaff_SS,&local_1a,unaff_SS,iVar7,uVar11);
    if (0x7fff < local_24) {
LAB_0091_0dc4:
      DEFR05_27_MAR_84_00cb
                (local_12,uStack_10,(int)local_1a,(int)((ulong)local_1a >> 0x10),iVar7,uVar11);
      *(undefined2 *)(uVar9 + 5) = 0x20;
      return 0xfec2;
    }
  }
  local_24 = DEFR12_12_JUL_83_0002(local_12 + 8,uStack_10,local_12,uStack_10,iVar7,uVar11);
  if (0x7fff < local_24) {
    DEFR05_27_MAR_84_00cb
              (local_12,uStack_10,(int)local_1a,(int)((ulong)local_1a >> 0x10),iVar7,uVar11);
    *(undefined2 *)(uVar9 + 5) = 0x20;
    return local_24;
  }
  if (((*(char *)(local_12 + 5) == '\x01') && (*(char *)(iVar1 + 3) == '\0')) &&
     (uStack_4 != 0 || local_6 != 0)) {
    if (*(char *)(local_6 + 4) == '\x01') {
      local_24 = DEBLKU_16_FEB_83_0323(uVar9,uVar13,iVar7,uVar11);
    }
    else {
      local_24 = DEBLKU_16_FEB_83_03d5(uVar9,uVar13,local_6,uStack_4,iVar7,uVar11);
    }
    if ((int)local_24 < 2) {
      uVar9 = FUN_0091_0a1d(local_24,uVar9,uVar13,(int)local_1e,(int)((ulong)local_1e >> 0x10),
                            (int)local_16,(int)((ulong)local_16 >> 0x10),local_12,uStack_10,
                            (int)local_1a,(int)((ulong)local_1a >> 0x10),iVar7,uVar11);
      return uVar9;
    }
  }
  local_24 = DEPG02_18_JUL_83_0002
                       (&local_2a,unaff_SS,(int)*(undefined4 *)(pcVar6 + 0x10),
                        (int)((ulong)*(undefined4 *)(pcVar6 + 0x10) >> 0x10),(int)local_1a,
                        (int)((ulong)local_1a >> 0x10),(int)*(undefined4 *)(pcVar6 + 0xc),
                        (int)((ulong)*(undefined4 *)(pcVar6 + 0xc) >> 0x10),local_12,uStack_10,iVar7
                        ,uVar11);
  if ((int)local_24 < 0) {
    return local_24;
  }
  local_24 = DEDR09_13_DEC_83_0002(iVar7,uVar11);
  if (0x7fff < local_24) {
    DEHK07_31_OCT_83_0002(local_24,iVar7,uVar11);
  }
  iVar14 = (int)((ulong)*(undefined4 *)(pcVar6 + 0xc) >> 0x10);
  iVar4 = (int)*(undefined4 *)(pcVar6 + 0xc);
  if (iVar14 != 0 || iVar4 != 0) {
    DEFR13_24_APR_84_0002(iVar4,iVar14);
    DEFR14_24_APR_84_0002
              ((int)*(undefined4 *)(pcVar6 + 0xc),
               (int)((ulong)*(undefined4 *)(pcVar6 + 0xc) >> 0x10));
    DEDR12_21_DEC_83_0002
              (0,(int)*(undefined4 *)(pcVar6 + 0xc),
               (int)((ulong)*(undefined4 *)(pcVar6 + 0xc) >> 0x10),iVar7,uVar11);
  }
  DEDR12_21_DEC_83_0002(0x7ffe,local_12,uStack_10,iVar7,uVar11);
  if (*(char *)(iVar1 + 3) == '\x01') {
    DEMENP_23_FEB_84_081e(0,0,iVar7,uVar11);
  }
  return 2;
}


// ---- FUN_0091_0f65 @ 0091:0f65

void FUN_0091_0f65(undefined1 param_1,uint *param_2)

{
  uint *puVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_2 >> 0x10);
  puVar1 = (uint *)param_2;
  if (puVar1[1] < *param_2) {
    *(undefined1 *)((int)puVar1 + puVar1[1] + 8) = param_1;
    puVar1[1] = puVar1[1] + 1;
  }
  return;
}


// ---- FUN_0091_0f85 @ 0091:0f85

void FUN_0091_0f85(char param_1,undefined4 param_2,undefined4 param_3)

{
  char cVar1;
  undefined1 uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  uint local_4;
  
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  iVar3 = (int)param_2;
  *(undefined2 *)(iVar3 + 6) = 0;
  *(undefined2 *)(iVar3 + 2) = 0;
  *(undefined2 *)(iVar3 + 4) = 0;
  local_4 = 0;
  FUN_0091_0f65(0x27,iVar3,uVar4);
  while( true ) {
    uVar5 = (undefined2)((ulong)param_3 >> 0x10);
    uVar2 = (undefined1)(local_4 >> 8);
    if (*(uint *)((int)param_3 + 4) < local_4) break;
    cVar1 = *(char *)((int)param_3 + local_4 + 8);
    uVar5 = 0x27;
    if ((cVar1 == '\'') || (uVar5 = CONCAT11(uVar2,param_1), param_1 == cVar1)) {
      FUN_0091_0f65(uVar5,iVar3,uVar4);
    }
    FUN_0091_0f65(cVar1,iVar3,uVar4);
    local_4 = local_4 + 1;
  }
  FUN_0091_0f65(CONCAT11(uVar2,0x27),iVar3,uVar4);
  if (*(int *)(iVar3 + 2) != 0) {
    *(int *)(iVar3 + 4) = *(int *)(iVar3 + 6) + *(int *)(iVar3 + 4) + -1;
  }
  return;
}


// ---- DETEXT_18_DEC_84_1017 @ 0091:1017

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int __stdcall16far DETEXT_18_DEC_84_1017(char *param_1,undefined4 param_2,undefined4 param_3)

{
  undefined2 uVar1;
  uint uVar2;
  int iVar3;
  int iVar4;
  char *pcVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 unaff_SS;
  undefined1 local_1b [3];
  uint local_18;
  uint local_16;
  int local_14;
  int local_12;
  int local_10;
  undefined2 uStack_e;
  int local_c;
  undefined2 uStack_a;
  int local_8;
  undefined2 uStack_6;
  
  uVar1 = _caseD_9d;
  uVar7 = (undefined2)((ulong)param_3 >> 0x10);
  iVar4 = (int)param_3;
  uStack_a = (undefined2)((ulong)*(undefined4 *)(iVar4 + 2) >> 0x10);
  local_c = (int)*(undefined4 *)(iVar4 + 2);
  uStack_e = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0x114) >> 0x10);
  local_10 = (int)*(undefined4 *)(iVar4 + 0x114);
  uStack_6 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0x24) >> 0x10);
  local_8 = (int)*(undefined4 *)(iVar4 + 0x24);
  local_16 = *(uint *)(local_8 + 2);
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  pcVar5 = (char *)param_1;
  local_12 = (int)((ulong)*(undefined4 *)(pcVar5 + 0x14) >> 0x10);
  local_14 = (int)*(undefined4 *)(pcVar5 + 0x14);
  iVar6 = (int)param_2;
  uVar9 = (undefined2)((ulong)param_2 >> 0x10);
  if (local_16 == 0) {
    if ((pcVar5[2] == '\0') || (local_12 == 0 && local_14 == 0)) {
      return -0x12a;
    }
    *(undefined1 *)(local_c + 0xad) = 0xff;
    uVar2 = DECNFG_21_JUN_84_0239(local_1b,unaff_SS,0x42,0xf,uVar1,iVar4,uVar7);
    if (0x7fff < uVar2) {
      local_1b[0] = 0x5c;
    }
    local_1b._1_2_ = uVar2;
    *(undefined2 *)(local_10 + 6) = 0;
    iVar4 = *(int *)(iVar6 + 0x12) * *(int *)(iVar6 + 0x14);
    *(int *)(local_10 + 2) = iVar4;
    *(int *)(local_10 + 4) = iVar4 + -1;
    DEEX01_12_JUL_83_0002(*(undefined2 *)(local_10 + 2),local_10 + 8,uStack_e,iVar6 + 0x16,uVar9);
    FUN_0091_0f85(local_1b._0_2_,local_8,uStack_6,local_10,uStack_e);
    *(undefined2 *)(local_10 + 2) = 0;
    *(undefined2 *)(local_10 + 4) = 0;
    if (*(char *)(iVar6 + 0x11) == '\x01') {
      *(undefined1 *)(local_c + 0x13) = 0;
    }
    else {
      *(undefined1 *)(local_c + 0x13) = 2;
    }
  }
  else {
    if (*(char *)(local_c + 3) == '\0') {
      iVar3 = DECNFG_21_JUN_84_0239(&local_18,unaff_SS,0x57,0x1e,_caseD_9d,iVar4,uVar7);
      local_1b._1_2_ = iVar3;
      if (iVar3 < 0) {
        return iVar3;
      }
      if (local_18 < local_16) {
        return -0x23b;
      }
      DEHK08_12_JUL_83_0002(local_8,uStack_6);
    }
    if (*param_1 == -1) {
      DEDR05_06_JAN_84_0002(0xff,iVar6,uVar9,0,0,iVar4,uVar7);
    }
    else {
      DEPRMP_09_MAY_84_043f(2,iVar4,uVar7);
    }
    DEOB05_12_JUL_83_0002(local_16,iVar6 + 0x16,uVar9,local_8 + *(int *)(local_8 + 6) + 8,uStack_6);
    iVar3 = DEOB07_13_JAN_84_0002(local_16,iVar6,uVar9,iVar4,uVar7);
    if (1 < iVar3) {
      *(int *)(iVar6 + 0xf) = local_16 * 2 + 8;
      *(int *)(iVar6 + 1) = local_16 * 2 + 0x16;
    }
    local_1b._1_2_ = iVar3;
    DEDR06_13_DEC_83_0002(0xff,iVar6,uVar9,0,0,iVar4,uVar7);
    if ((int)local_1b._1_2_ < 0) {
      return local_1b._1_2_;
    }
  }
  *param_1 = -1;
  pcVar5[1] = -1;
  return 2;
}


// ---- DETEXT_18_DEC_84_1220 @ 0091:1220

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __stdcall16far DETEXT_18_DEC_84_1220(undefined4 param_1)

{
  uint *puVar1;
  undefined1 uVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  undefined1 *puVar6;
  uint uVar7;
  int iVar8;
  undefined2 uVar9;
  undefined1 auStack_100 [166];
  undefined2 uStack_5a;
  undefined2 uStack_58;
  undefined1 *puStack_56;
  undefined1 *puStack_54;
  uint local_48;
  undefined1 local_46 [2];
  int local_44;
  uint uStack_42;
  undefined4 local_40;
  uint local_3c;
  uint uStack_3a;
  uint local_38;
  uint uStack_36;
  int local_34;
  int iStack_32;
  undefined4 local_30;
  undefined4 local_2c;
  undefined4 local_28;
  undefined1 *local_24;
  int local_20;
  undefined2 uStack_1e;
  undefined1 local_1c;
  undefined1 local_1b;
  undefined1 local_1a;
  undefined1 local_19;
  undefined1 local_18;
  undefined1 local_17;
  undefined1 local_15;
  undefined2 local_12;
  undefined2 local_10;
  undefined2 local_e;
  undefined2 local_c;
  undefined2 local_a;
  undefined2 local_8;
  undefined2 local_6;
  
  uVar7 = (uint)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  local_24 = (undefined1 *)*(undefined4 *)(iVar4 + 0x38);
  uStack_1e = (undefined2)((ulong)*(undefined4 *)(iVar4 + 2) >> 0x10);
  local_20 = (int)*(undefined4 *)(iVar4 + 2);
  local_2c = (int *)CONCAT22(uStack_1e,(int *)(local_20 + 0x14));
  local_30 = (int *)CONCAT22(uStack_1e,(int *)(local_20 + 0x1c));
  local_28 = (int *)CONCAT22(uStack_1e,(int *)(local_20 + 0x18));
  local_1c = 0;
  local_1b = 0;
  local_1a = 0;
  local_19 = 0;
  local_18 = 0xff;
  local_c = 0;
  local_a = 0;
  local_10 = 0;
  local_e = 0;
  local_8 = 0;
  local_6 = 0;
  local_17 = 0;
  local_15 = 0;
  local_12 = 0xffff;
  iVar5 = *local_2c;
  *local_30 = iVar5;
  uVar9 = *(undefined2 *)(local_20 + 0x16);
  *(undefined2 *)(local_20 + 0x1e) = uVar9;
  *local_28 = iVar5 + 3;
  *(undefined2 *)(local_20 + 0x1a) = uVar9;
  uVar9 = 0x6d;
  puStack_54 = (undefined1 *)0x12d4;
  DEPRMP_09_MAY_84_03e0();
  if (*(char *)(local_20 + 3) == '\0') {
    puStack_54 = (undefined1 *)((ulong)local_24 >> 0x10);
    puStack_56 = (undefined1 *)local_24;
    puStack_56[3] = 3;
    *(undefined2 *)(puStack_56 + 5) = 0x20;
    puStack_56 = puStack_56 + 7;
    uStack_58 = 0x6d;
    uVar9 = 0x19;
    uStack_5a = 0x1306;
    local_48 = DECNFG_21_JUN_84_0239();
  }
  if (*(char *)(local_20 + 3) == '\x01') {
    while( true ) {
      puStack_56 = (undefined1 *)CONCAT11((char)((uint)local_46 >> 8),2);
      uStack_5a = 0x132f;
      iVar5 = iVar4;
      uStack_58 = uVar9;
      puStack_54 = (undefined1 *)iVar4;
      DEFI10_14_MAY_84_0002();
      _local_44 = CONCAT22(uVar7,iVar5);
      if (uVar7 == 0 && iVar5 == 0) break;
      uVar3 = iVar5 + *(int *)(iVar5 + 1);
      _local_38 = CONCAT22(uVar7,uVar3);
      uVar9 = 0xfa;
      DECT01_14_JUL_83_0002();
      _local_3c = CONCAT22(uVar7,uVar3);
      uVar3 = uVar7 | uVar3;
      if (uVar3 != 0) {
        iVar8 = (int)((ulong)_local_38 >> 0x10);
        iVar5 = (int)_local_38;
        puStack_56 = (undefined1 *)uVar9;
        while( true ) {
          puStack_54 = (undefined1 *)CONCAT11((char)(uVar3 >> 8),0xff);
          uVar9 = 0x130;
          uStack_58 = 0x1386;
          DEFI07_31_OCT_83_0002();
          _local_34 = CONCAT22(iVar8,iVar5);
          if (iVar8 == 0 && iVar5 == 0) break;
          puVar1 = (uint *)(iVar5 + *(int *)(iVar5 + 0x12) * *(int *)(iVar5 + 0x14) * 2 + 0x16);
          local_40 = (uint *)CONCAT22(iVar8,puVar1);
          uVar3 = *puVar1;
          puStack_56 = (undefined1 *)uVar9;
          if ((uVar3 != 0xffff) && (*(uint *)((int)_local_3c + 4) <= uVar3)) {
            *local_40 = 0xffff;
          }
        }
      }
    }
    puStack_54 = (undefined1 *)((ulong)local_24 >> 0x10);
    puStack_56 = (undefined1 *)local_24;
    puStack_56[3] = 2;
    *(undefined2 *)(puStack_56 + 5) = 0x200;
    puStack_56 = puStack_56 + 7;
    uStack_58 = 0x136;
    uVar9 = 0x19;
    uStack_5a = 0x13ff;
    local_48 = DECNFG_21_JUN_84_0239();
  }
  if (*(char *)(local_20 + 3) == '\x02') {
    puStack_54 = (undefined1 *)((ulong)local_24 >> 0x10);
    puStack_56 = (undefined1 *)local_24;
    puStack_56[3] = 7;
    *(undefined2 *)(puStack_56 + 5) = 0x40;
    puStack_56 = puStack_56 + 7;
    uStack_5a = 0x1434;
    uStack_58 = uVar9;
    local_48 = DECNFG_21_JUN_84_0239();
  }
  if (0x7fff < local_48) {
    DEHK07_31_OCT_83_0002();
    return;
  }
  local_12 = 0xffff;
  uVar9 = (undefined2)((ulong)local_24 >> 0x10);
  puVar6 = (undefined1 *)local_24;
  *local_24 = 1;
  *(undefined2 *)(puVar6 + 1) = 0x16;
  puVar6[4] = 0;
  puVar6[0x11] = 1;
  puVar6[9] = 0;
  *(int *)(puVar6 + 10) = *local_2c;
  *(int *)(puVar6 + 0xc) = ((int *)local_2c)[1];
  puVar6[0xe] = 0;
  *(undefined2 *)(puVar6 + 0xf) = 8;
  if ((*(char *)(local_20 + 0x13) == '\0') || (*(char *)(local_20 + 0x13) == '\x01')) {
    puVar6[0x11] = 1;
  }
  else {
    puVar6[0x11] = 2;
  }
  *(undefined2 *)(puVar6 + 0x12) = 0;
  *(undefined2 *)(puVar6 + 0x14) = 0;
  do {
    uVar2 = DEINPT_08_MAY_84_0a1c();
                    /* WARNING: Switch is manually overridden */
    switch(uVar2) {
    case 0:
      puStack_54 = &local_1c;
      puStack_56 = (undefined1 *)0x14ff;
      local_48 = switchD_0091:01a6::caseD_41();
      break;
    case 1:
      puStack_54 = &local_1c;
      puStack_56 = (undefined1 *)0x1513;
      local_48 = FUN_0091_009f();
      break;
    case 2:
      puStack_54 = &local_1c;
      puStack_56 = auStack_100;
      uStack_58 = 0x91;
      uStack_5a = 0x152c;
      local_48 = DETSEL_13_DEC_84_0547();
      break;
    case 3:
      puStack_54 = &local_1c;
      puStack_56 = auStack_100;
      uStack_58 = 0x91;
      uStack_5a = 0x1545;
      local_48 = DETSEL_13_DEC_84_094a();
      break;
    case 4:
      puStack_54 = &local_1c;
      puStack_56 = (undefined1 *)0x91;
      uStack_58 = 0x155b;
      local_48 = DETEXT_18_DEC_84_1017();
      break;
    case 5:
      local_48 = -0x107;
      break;
    case 6:
      puStack_54 = &local_1c;
      puStack_56 = (undefined1 *)0x156f;
      local_48 = FUN_0091_0a9e();
      if (local_48 == 2) {
        return;
      }
      break;
    case 7:
      puStack_54 = &local_1c;
      puStack_56 = (undefined1 *)0x158b;
      FUN_0091_0214();
      return;
    case 8:
      puStack_54 = &local_1c;
      puStack_56 = (undefined1 *)0x91;
      uStack_58 = 0x15a6;
      local_48 = DETSEL_13_DEC_84_0f8c();
      break;
    case 9:
      local_48 = FUN_0091_0606();
    }
    if ((int)local_48 < 2) {
      DEHK07_31_OCT_83_0002();
    }
  } while( true );
}


