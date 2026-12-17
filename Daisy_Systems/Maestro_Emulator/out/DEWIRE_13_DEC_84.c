// ---- FUN_00ab_0002 @ 00ab:0002

uint FUN_00ab_0002(int *param_1,undefined4 param_2,undefined4 param_3)

{
  undefined4 uVar1;
  int iVar2;
  uint uVar3;
  undefined2 uVar4;
  int iVar5;
  undefined2 uVar6;
  int iVar7;
  undefined2 unaff_SS;
  int iVar8;
  int iVar9;
  undefined2 local_10;
  undefined4 local_e;
  int local_a;
  int local_8;
  uint local_4;
  
  uVar1 = *(undefined4 *)((int)param_2 + 0x20);
  iVar5 = (int)((ulong)uVar1 >> 0x10);
  iVar2 = (int)uVar1;
  iVar7 = iVar2;
  UTARI2_0002(*(undefined2 *)(iVar2 + 1),iVar2,iVar5);
  local_8 = *param_1 - *(int *)(iVar7 + 10);
  local_a = ((int *)param_1)[1] - *(int *)(iVar7 + 0xc);
  uVar6 = (undefined2)((ulong)param_3 >> 0x10);
  uVar4 = (undefined2)param_3;
  local_4 = DEHK06_17_FEB_84_004e
                      (*(undefined2 *)(iVar2 + 0xe),*(undefined2 *)(iVar2 + 0xc),
                       local_a + *(int *)(iVar2 + 10),local_8 + *(int *)(iVar2 + 8),uVar4,uVar6);
  if (-1 < (int)local_4) {
    DEPRMP_09_MAY_84_043f(1,uVar4,uVar6);
    local_4 = DEDR09_13_DEC_83_0002(uVar4,uVar6);
  }
  if (local_4 < 0x8000) {
    *(int *)(iVar2 + 8) = *(int *)(iVar2 + 8) + local_8;
    *(int *)(iVar2 + 10) = *(int *)(iVar2 + 10) + local_a;
    iVar7 = iVar2;
    iVar8 = 0;
    iVar9 = 0;
    while (DEFI07_31_OCT_83_0002(0xff,0xff,iVar8,iVar9,iVar2,iVar5), iVar5 != 0 || iVar7 != 0) {
      iVar8 = iVar7;
      iVar9 = iVar5;
      if (*(char *)(iVar7 + 3) != '\0') {
        *(int *)(iVar7 + 10) = *(int *)(iVar7 + 10) + local_8;
        *(int *)(iVar7 + 0xc) = *(int *)(iVar7 + 0xc) + local_a;
      }
    }
    local_e = 0;
    local_4 = FUN_00ab_033f(&local_10,unaff_SS,&local_e,unaff_SS,iVar2,iVar5,uVar4,uVar6);
    if (-1 < (int)local_4) {
      local_4 = DEDR10_06_JAN_84_00b5
                          (local_10,(int)local_e,(int)((ulong)local_e >> 0x10),uVar4,uVar6);
      DEPRMP_09_MAY_84_03e0(1,1,uVar4,uVar6);
      iVar7 = (int)((ulong)local_e >> 0x10);
      if (((iVar7 != 0 || (int)local_e != 0) &&
          (uVar3 = SYSL_0090((int)local_e,iVar7), 0x7fff < uVar3)) && (1 < (int)local_4)) {
        local_4 = 0xfeca;
      }
    }
  }
  return local_4;
}


// ---- FUN_00ab_016f @ 00ab:016f

uint FUN_00ab_016f(undefined4 param_1,int *param_2,undefined4 *param_3,undefined4 param_4)

{
  undefined4 uVar1;
  uint uVar2;
  byte extraout_AH;
  byte extraout_AH_00;
  undefined4 *puVar3;
  undefined2 uVar4;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 uVar9;
  undefined2 unaff_SS;
  undefined1 local_c [2];
  undefined1 local_a [4];
  int local_6;
  undefined2 uStack_4;
  int *piVar5;
  undefined2 uVar8;
  
  uVar6 = (undefined2)((ulong)param_3 >> 0x10);
  puVar3 = (undefined4 *)param_3;
  uVar4 = (undefined2)param_4;
  uVar7 = (undefined2)((ulong)param_4 >> 0x10);
  piVar5 = (int *)param_2;
  uVar8 = (undefined2)((ulong)param_2 >> 0x10);
  if ((*(char *)(puVar3 + 4) == -1) &&
     (*(int *)((int)puVar3 + 0x22) != 0 || *(int *)(puVar3 + 8) != 0)) {
    uVar2 = FUN_00ab_0002(piVar5,uVar8,puVar3,uVar6,uVar4,uVar7);
  }
  else {
    uVar9 = (undefined2)((ulong)param_1 >> 0x10);
    if (*(char *)((int)puVar3 + 0x29) == -1) {
      uVar2 = DEWSEG_13_DEC_84_0d52((int)param_1,uVar9,piVar5,uVar8,puVar3,uVar6,uVar4,uVar7);
    }
    else {
      uVar1 = *param_3;
      uStack_4 = (undefined2)((ulong)uVar1 >> 0x10);
      local_6 = (int)uVar1;
      if (*(char *)((int)puVar3 + 0x11) == '\0') {
        DEPRMP_09_MAY_84_043f(CONCAT11((char)((ulong)uVar1 >> 8),1),uVar4,uVar7);
        *(int *)(local_6 + 10) = *param_2;
        *(int *)(local_6 + 0xc) = piVar5[1];
      }
      else {
        uVar2 = DEWRU1_15_FEB_84_0423(piVar5,uVar8,local_6,uStack_4,uVar4,uVar7);
        if (0x7fff < uVar2) {
          *param_2 = *(int *)(local_6 + 10);
          piVar5[1] = *(int *)(local_6 + 0xc);
          return uVar2;
        }
        if (*(char *)((int)puVar3 + 0x11) == -1) {
          DEPRMP_09_MAY_84_043f(1,uVar4,uVar7);
          DEPRMP_09_MAY_84_043f((uint)extraout_AH << 8,uVar4,uVar7);
          DEDR05_06_JAN_84_0002(0xff,local_6,uStack_4,0,0,uVar4,uVar7);
        }
        *(int *)(puVar3 + 0x11) = *(int *)(puVar3 + 0x11) + (*param_2 - *(int *)(local_6 + 10));
        *(int *)((int)puVar3 + 0x46) =
             *(int *)((int)puVar3 + 0x46) + (piVar5[1] - *(int *)(local_6 + 0xc));
        *(int *)(local_6 + 10) = *param_2;
        *(int *)(local_6 + 0xc) = piVar5[1];
        DEWRU1_15_FEB_84_0587(local_a,unaff_SS,local_c,unaff_SS,(int)param_1,uVar9,local_6,uStack_4)
        ;
        DEWRU1_15_FEB_84_0359(puVar3,uVar6,uVar4,uVar7);
        DEPRMP_09_MAY_84_03e0(CONCAT11(extraout_AH_00,1),(uint)extraout_AH_00 << 8,uVar4,uVar7);
      }
      DEPRMP_09_MAY_84_03e0(1,1,uVar4,uVar7);
      uVar2 = 2;
    }
  }
  return uVar2;
}


// ---- FUN_00ab_0313 @ 00ab:0313

void FUN_00ab_0313(undefined4 param_1,undefined4 param_2)

{
  uint uVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_2 >> 0x10);
  uVar1 = DEWRU1_15_FEB_84_021e((int)param_1,(int)((ulong)param_1 >> 0x10),(int)param_2,uVar2);
  if (0x7fff < uVar1) {
    DEHK07_31_OCT_83_0002(uVar1,(int)param_2,uVar2);
  }
  return;
}


// ---- FUN_00ab_033f @ 00ab:033f

undefined2 FUN_00ab_033f(int *param_1,int *param_2,undefined4 param_3)

{
  int iVar1;
  uint uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  int iVar6;
  undefined2 unaff_SS;
  int local_a;
  undefined1 local_6 [4];
  
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  *param_2 = 0;
  ((int *)param_2)[1] = 0;
  *param_1 = 0;
  local_a = 0;
  while( true ) {
    uVar5 = (undefined2)((ulong)param_3 >> 0x10);
    DEFI07_31_OCT_83_0002(0xff,1,local_a,0,(int)param_3,uVar5);
    if (local_a == 0) break;
    *param_1 = *param_1 + 1;
  }
  if (*param_1 != 0) {
    uVar2 = SYSL_0087(0,*param_1 << 2,0,local_6,unaff_SS);
    if (0x7fff < uVar2) {
      return 0xfe87;
    }
    *param_1 = 0;
    local_a = 0;
    while( true ) {
      DEFI07_31_OCT_83_0002(0xff,1,local_a,0,(int)param_3,uVar5);
      iVar3 = local_6._0_2_;
      iVar6 = local_6._2_2_;
      if (local_a == 0) break;
      iVar1 = *param_1;
      *(int *)(iVar3 + iVar1 * 4) = local_a;
      *(undefined2 *)(iVar3 + iVar1 * 4 + 2) = 0;
      *param_1 = *param_1 + 1;
    }
    *param_2 = iVar3;
    ((int *)param_2)[1] = iVar6;
  }
  return 2;
}


// ---- FUN_00ab_042b @ 00ab:042b

int FUN_00ab_042b(undefined4 param_1,undefined4 param_2)

{
  undefined2 uVar1;
  int in_BX;
  int unaff_ES;
  undefined2 uVar2;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  bool bVar3;
  undefined2 local_c;
  undefined2 local_a;
  undefined4 local_8;
  int local_4;
  
  bVar3 = true;
  if (param_1._2_2_ == 0 && (int)param_1 == 0) goto LAB_00ab_04b5;
  uVar1 = (undefined2)((ulong)param_2 >> 0x10);
  if (*(char *)((int)param_1 + 5) == '\x03') {
    local_4 = DECNFG_21_JUN_84_0239(&local_c,unaff_SS,0x57,0xf,unaff_DS,(int)param_2,uVar1);
    local_a = 8;
  }
  else {
    local_4 = DECNFG_21_JUN_84_0239(&local_c,unaff_SS,0x57,0,unaff_DS,(int)param_2,uVar1);
    local_a = 0x10;
  }
  if (-1 < local_4) {
    local_8 = 0;
    while( true ) {
      unaff_ES = (int)((ulong)local_8 >> 0x10);
      in_BX = (int)local_8;
      DEFI07_31_OCT_83_0002(0xff,1,in_BX,unaff_ES,(int)param_1,param_1._2_2_);
      local_8 = CONCAT22(unaff_ES,in_BX);
      bVar3 = unaff_ES == 0 && in_BX == 0;
LAB_00ab_04b5:
      if (bVar3) break;
      uVar1 = DEOB04_12_JUL_83_0002(local_c,in_BX,unaff_ES);
      uVar2 = (undefined2)((ulong)local_8 >> 0x10);
      *(undefined2 *)((int)local_8 + 7) = uVar1;
      *(undefined2 *)((int)local_8 + 5) = local_a;
    }
    local_4 = 2;
  }
  return local_4;
}


// ---- FUN_00ab_04dd @ 00ab:04dd

undefined2 FUN_00ab_04dd(undefined4 param_1)

{
  undefined2 uVar1;
  int local_8;
  
  if (param_1._2_2_ != 0 || (int)param_1 != 0) {
    local_8 = 0;
    while( true ) {
      DEFI07_31_OCT_83_0002(0xff,1,local_8,0,(int)param_1,param_1._2_2_);
      if (local_8 == 0) break;
      uVar1 = DEOB04_12_JUL_83_0002(0,local_8,0);
      *(undefined2 *)(local_8 + 7) = uVar1;
    }
  }
  return 2;
}


// ---- FUN_00ab_0537 @ 00ab:0537

uint FUN_00ab_0537(undefined2 *param_1,undefined2 param_2,undefined2 param_3,undefined4 param_4,
                  undefined4 param_5)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined4 uVar3;
  char *pcVar4;
  uint uVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  undefined1 *puVar9;
  undefined1 *puVar10;
  undefined1 *puVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  undefined2 unaff_SS;
  bool bVar15;
  undefined2 uStack_2b;
  uint uStack_28;
  uint uStack_26;
  undefined2 uStack_24;
  undefined2 uStack_22;
  int iStack_20;
  undefined4 uStack_1e;
  undefined1 *puStack_1a;
  undefined2 uStack_18;
  undefined1 auStack_16 [4];
  undefined1 auStack_12 [4];
  undefined1 auStack_e [4];
  undefined1 auStack_a [4];
  char *pcStack_6;
  
  uVar12 = (undefined2)((ulong)param_5 >> 0x10);
  iVar7 = (int)param_5;
  pcStack_6 = (char *)*(undefined4 *)(iVar7 + 2);
  uVar13 = (undefined2)((ulong)pcStack_6 >> 0x10);
  pcVar4 = (char *)pcStack_6;
  if (*pcStack_6 == '\0') {
    return 0xfef9;
  }
  if (pcVar4[3] == '\0') {
    _uStack_2b = CONCAT21(stack0xffd6,3);
  }
  else {
    _uStack_2b = CONCAT21(stack0xffd6,4);
  }
  uVar5 = DEFI22_08_MAY_84_0267
                    (uStack_2b,auStack_12,unaff_SS,auStack_a,unaff_SS,0,0,
                     *(undefined2 *)(pcVar4 + 0x28),pcVar4 + 0x20,uVar13,iVar7,uVar12);
  if (-1 < (int)uVar5) {
    uVar13 = (undefined2)((ulong)param_4 >> 0x10);
    iVar8 = (int)param_4;
    uVar3 = *(undefined4 *)(iVar8 + 0x20);
    bVar15 = false;
    if ((int)((ulong)uVar3 >> 0x10) + ((uint)uVar3 >> 4) ==
        auStack_a._2_2_ + ((uint)auStack_a._0_2_ >> 4)) {
      bVar15 = ((byte)uVar3 & 0xf) == (auStack_a[0] & 0xf);
    }
    if (bVar15) {
      return 0xfedb;
    }
    iVar6 = DEFR07_31_OCT_83_0002(auStack_a._0_2_,auStack_a._2_2_);
    uVar14 = auStack_a._2_2_;
    puVar9 = auStack_a._0_2_;
    iStack_20 = (*(int *)(puVar9 + 6) - iVar6) - *(int *)(puVar9 + 1);
    uVar5 = DEFR04_16_APR_84_06cf
                      (*(undefined2 *)(puVar9 + 3),auStack_e,unaff_SS,auStack_16,unaff_SS,iStack_20,
                       iVar7,uVar12);
    if ((int)uVar5 < 0) {
      return uVar5;
    }
    uVar14 = auStack_e._2_2_;
    puVar10 = auStack_e._0_2_;
    uStack_22 = *(undefined2 *)(puVar10 + 6);
    puVar9 = auStack_a._0_2_;
    puVar11 = puVar10;
    for (iVar6 = iStack_20 + *(int *)(puVar9 + 1); iVar6 != 0; iVar6 = iVar6 + -1) {
      puVar2 = puVar11;
      puVar11 = puVar11 + 1;
      puVar1 = puVar9;
      puVar9 = puVar9 + 1;
      *puVar2 = *puVar1;
    }
    *(undefined2 *)(puVar10 + 6) = uStack_22;
    uStack_1e = 0;
    uStack_26 = FUN_00ab_033f(&uStack_24,unaff_SS,&uStack_1e,unaff_SS,puVar10,uVar14,iVar7,uVar12);
    if (1 < (int)uStack_26) {
      uStack_26 = FUN_00ab_042b(auStack_e._0_2_,auStack_e._2_2_,iVar7,uVar12);
    }
    if (1 < (int)uStack_26) {
      uStack_26 = DEWRU1_15_FEB_84_021e(iVar8,uVar13,iVar7,uVar12);
    }
    if (uStack_26 < 0x8000) {
      *(undefined1 *)(iVar8 + 0x10) = 0xff;
      *(undefined2 *)(iVar8 + 0xc) = 0;
      *(undefined2 *)(iVar8 + 0xe) = 0;
      *(undefined1 *)(iVar8 + 0x10) = 0xff;
      *(undefined2 *)(iVar8 + 4) = auStack_a._0_2_;
      *(undefined2 *)(iVar8 + 6) = auStack_a._2_2_;
      uVar14 = auStack_e._2_2_;
      puVar9 = auStack_e._0_2_;
      *(undefined2 *)(iVar8 + 0x20) = puVar9;
      *(undefined2 *)(iVar8 + 0x22) = uVar14;
      *(undefined2 *)(iVar8 + 8) = auStack_12._0_2_;
      *(undefined2 *)(iVar8 + 10) = auStack_12._2_2_;
      *(undefined2 *)(iVar8 + 0x24) = auStack_16._0_2_;
      *(undefined2 *)(iVar8 + 0x26) = auStack_16._2_2_;
      UTARI2_0002(*(undefined2 *)(puVar9 + 1),puVar9,uVar14);
      _puStack_1a = (undefined1 *)CONCAT22(uVar14,puVar9);
      *param_1 = *(undefined2 *)(puVar9 + 10);
      ((undefined2 *)param_1)[1] = *(undefined2 *)(puVar9 + 0xc);
      DEDR12_21_DEC_83_0002(0,auStack_a._0_2_,auStack_a._2_2_,iVar7,uVar12);
      uStack_26 = DEDR10_06_JAN_84_00b5
                            (uStack_24,(int)uStack_1e,(int)((ulong)uStack_1e >> 0x10),iVar7,uVar12);
      DEPRMP_09_MAY_84_03e0(1,1,iVar7,uVar12);
      iVar7 = (int)((ulong)uStack_1e >> 0x10);
      if (((iVar7 != 0 || (int)uStack_1e != 0) &&
          (uVar5 = SYSL_0090((int)uStack_1e,iVar7), 0x7fff < uVar5)) && (1 < (int)uStack_26)) {
        return 0xfeca;
      }
    }
    else {
      iVar8 = (int)((ulong)uStack_1e >> 0x10);
      if (iVar8 != 0 || (int)uStack_1e != 0) {
        uStack_28 = SYSL_0090((int)uStack_1e,iVar8);
      }
      uVar5 = DEFR05_27_MAR_84_00cb
                        (auStack_e._0_2_,auStack_e._2_2_,auStack_16._0_2_,auStack_16._2_2_,iVar7,
                         uVar12);
      if (0x7fff < uStack_28) {
        return 0xfeca;
      }
      if ((int)uVar5 < 0) {
        return uVar5;
      }
    }
    return uStack_26;
  }
  return uVar5;
}


// ---- FUN_00ab_07bf @ 00ab:07bf

uint FUN_00ab_07bf(undefined2 *param_1,undefined4 param_2,undefined4 *param_3,undefined4 param_4)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  uint uVar3;
  undefined1 *puVar4;
  undefined1 *puVar5;
  byte extraout_AH;
  undefined1 extraout_AH_00;
  int iVar6;
  int iVar7;
  char *pcVar8;
  undefined4 *puVar9;
  char *pcVar10;
  undefined1 *puVar11;
  undefined1 *puVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  undefined2 uVar15;
  int iVar16;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined2 local_29;
  undefined2 local_26;
  undefined1 local_24 [4];
  uint local_20;
  undefined1 local_1e [4];
  int local_1a;
  undefined2 uStack_18;
  char *local_16;
  int iStack_14;
  undefined1 local_12 [4];
  int local_e;
  int iStack_c;
  undefined1 local_a [4];
  char *local_6;
  
  uVar13 = (undefined2)((ulong)param_4 >> 0x10);
  iVar7 = (int)param_4;
  local_6 = (char *)*(undefined4 *)(iVar7 + 2);
  uVar14 = (undefined2)((ulong)local_6 >> 0x10);
  pcVar8 = (char *)local_6;
  if (pcVar8[3] == '\0') {
    _local_29 = CONCAT21(stack0xffd8,3);
  }
  else {
    _local_29 = CONCAT21(stack0xffd8,4);
  }
  uVar15 = (undefined2)((ulong)param_3 >> 0x10);
  puVar9 = (undefined4 *)param_3;
  iStack_c = (int)((ulong)puVar9[8] >> 0x10);
  local_e = (int)puVar9[8];
  if (iStack_c != 0 || local_e != 0) {
    *(undefined1 *)(local_e + 5) = 0;
  }
  local_20 = DEFI22_08_MAY_84_0267
                       (local_29,local_12,unaff_SS,local_a,unaff_SS,0,0,
                        *(undefined2 *)(pcVar8 + 0x28),pcVar8 + 0x20,uVar14,iVar7,uVar13);
  if (iStack_c != 0 || local_e != 0) {
    *(char *)(local_e + 5) = (char)local_29;
  }
  if (-1 < (int)local_20) {
    iVar16 = (int)((ulong)local_6 >> 0x10);
    pcVar10 = (char *)local_6;
    pcVar8 = local_a._0_2_;
    iVar6 = local_a._2_2_;
    if ((*local_6 == -1) && (pcVar10[0x28] == '\0')) {
      DEWR02_31_OCT_83_0002(pcVar10 + 0x20,iVar16,pcVar8,iVar6,iVar7,uVar13);
      pcVar8 = pcVar10;
      iVar6 = iVar16;
    }
    else {
      UTARI2_0002(*(undefined2 *)(pcVar8 + 1),pcVar8,iVar6);
    }
    _local_16 = (char *)CONCAT22(iVar6,pcVar8);
    if (iVar6 == 0 && pcVar8 == (char *)0x0) {
      return 0xfeda;
    }
    local_20 = DEWRU1_15_FEB_84_021e(puVar9,uVar15,iVar7,uVar13);
  }
  if (0x7fff < local_20) {
    return local_20;
  }
  *(int *)(puVar9 + 2) = local_12._0_2_;
  *(undefined2 *)((int)puVar9 + 10) = local_12._2_2_;
  *(char **)(puVar9 + 1) = local_a._0_2_;
  *(undefined2 *)((int)puVar9 + 6) = local_a._2_2_;
  uVar14 = (undefined2)((ulong)_local_16 >> 0x10);
  *(char **)(puVar9 + 3) = (char *)_local_16;
  *(undefined2 *)((int)puVar9 + 0xe) = uVar14;
  puVar4 = (undefined1 *)puVar9[3];
  puVar11 = (undefined1 *)puVar4;
  puVar5 = (undefined1 *)*param_3;
  puVar12 = (undefined1 *)puVar5;
  for (iVar6 = *(int *)((char *)_local_16 + 1); iVar6 != 0; iVar6 = iVar6 + -1) {
    puVar2 = puVar12;
    puVar12 = puVar12 + 1;
    puVar1 = puVar11;
    puVar11 = puVar11 + 1;
    *puVar2 = *puVar1;
  }
  if (*local_6 == -1) {
    DEWR01_06_JUN_84_0002((int)*param_3,(int)((ulong)*param_3 >> 0x10));
  }
  *(undefined1 *)((int)puVar9 + 0x15) = 0xff;
  *(undefined1 *)((int)puVar9 + 0x11) = 0xff;
  uVar14 = (undefined2)((ulong)_local_16 >> 0x10);
  *param_1 = *(undefined2 *)((char *)_local_16 + 10);
  ((undefined2 *)param_1)[1] = *(undefined2 *)((char *)_local_16 + 0xc);
  local_20 = DEWRU1_15_FEB_84_0587
                       (local_1e,unaff_SS,local_24,unaff_SS,(int)param_2,
                        (int)((ulong)param_2 >> 0x10),(int)*param_3,(int)((ulong)*param_3 >> 0x10));
  if (0x7fff < local_20) {
    return 0xfeda;
  }
  iStack_14 = (int)((ulong)*param_3 >> 0x10);
  local_16 = (char *)*param_3;
  uStack_18 = (undefined2)((ulong)puVar9[3] >> 0x10);
  local_1a = (int)puVar9[3];
  if ((char)local_29 == '\x03') {
    local_20 = DECNFG_21_JUN_84_0239(&local_26,unaff_SS,0x57,0x2d,unaff_DS,iVar7,uVar13);
    uVar14 = DEOB04_12_JUL_83_0002(local_26,local_16,iStack_14);
    *(undefined2 *)((int)local_16 + 7) = uVar14;
    *(undefined2 *)(local_1a + 5) = 9;
  }
  else {
    local_20 = DECNFG_21_JUN_84_0239(&local_26,unaff_SS,0x57,0x1e,unaff_DS,iVar7,uVar13);
    uVar14 = DEOB04_12_JUL_83_0002(local_26,local_16,iStack_14);
    *(undefined2 *)((int)local_16 + 7) = uVar14;
    *(undefined2 *)(local_1a + 5) = 0x11;
  }
  if (local_20 < 0x8000) {
    DEDR12_21_DEC_83_0002(0,(int)puVar9[1],(int)((ulong)puVar9[1] >> 0x10),iVar7,uVar13);
    uVar3 = *(uint *)(local_1a + 5);
    *(undefined2 *)(local_1a + 5) = 0;
    DEDR12_21_DEC_83_0002(0x7ffe,(int)puVar9[1],(int)((ulong)puVar9[1] >> 0x10),iVar7,uVar13);
    *(uint *)(local_1a + 5) = uVar3;
    uVar14 = DEOB11_06_JAN_84_0002(uVar3 & 0xff00,local_1a,uStack_18);
    *(undefined2 *)(local_1a + 5) = uVar14;
    if ((char)local_29 == '\x03') {
      *(undefined2 *)((int)local_16 + 5) = 8;
    }
    else {
      *(undefined2 *)((int)local_16 + 5) = 0x10;
    }
    DEWRU1_15_FEB_84_0359(puVar9,uVar15,iVar7,uVar13);
    DEPRMP_09_MAY_84_03e0(CONCAT11(extraout_AH,1),(uint)extraout_AH << 8,iVar7,uVar13);
    DEPRMP_09_MAY_84_03e0(CONCAT11(extraout_AH_00,1),CONCAT11(extraout_AH_00,1),iVar7,uVar13);
    return 2;
  }
  return local_20;
}


// ---- FUN_00ab_0aaa @ 00ab:0aaa

undefined2 FUN_00ab_0aaa(undefined4 param_1,undefined4 param_2)

{
  int iVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  uVar5 = (undefined2)((ulong)*(undefined4 *)(iVar2 + 0x24) >> 0x10);
  iVar1 = (int)*(undefined4 *)(iVar2 + 0x24);
  DEHK08_12_JUL_83_0002(iVar1,uVar5);
  iVar3 = (int)param_1;
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  if (*(char *)(iVar1 + *(int *)(iVar1 + 6) + 8) == 'G') {
    uVar5 = (undefined2)((ulong)*(undefined4 *)(iVar2 + 2) >> 0x10);
    iVar1 = (int)*(undefined4 *)(iVar2 + 2);
    uVar4 = DEWSEG_13_DEC_84_10d5(iVar1 + 0x1c,uVar5,iVar1 + 0x18,uVar5,iVar3,uVar6,iVar2,uVar4);
  }
  else {
    if (*(char *)(iVar1 + *(int *)(iVar1 + 6) + 8) == 'D') {
      *(undefined1 *)(iVar3 + 0x14) = 0xff;
    }
    else {
      *(undefined1 *)(iVar3 + 0x16) = 0xff;
      if (*(char *)(iVar1 + *(int *)(iVar1 + 6) + 8) == 'I') {
        *(undefined2 *)(iVar3 + 0x17) = 0;
      }
      else if (*(char *)(iVar1 + *(int *)(iVar1 + 6) + 8) == 'O') {
        *(undefined2 *)(iVar3 + 0x17) = 1;
      }
      else {
        if (*(char *)(iVar1 + *(int *)(iVar1 + 6) + 8) != 'B') {
          if (*(char *)(iVar1 + *(int *)(iVar1 + 6) + 8) == 'T') {
            *(undefined2 *)(iVar3 + 0x17) = 2;
            return 2;
          }
          *(undefined1 *)(iVar3 + 0x16) = 0;
          return 0xfebe;
        }
        *(undefined2 *)(iVar3 + 0x17) = 3;
      }
    }
    uVar4 = 2;
  }
  return uVar4;
}


// ---- DEWIRE_13_DEC_84_0b99 @ 00ab:0b99

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __stdcall16far DEWIRE_13_DEC_84_0b99(undefined4 param_1)

{
  undefined1 uVar1;
  undefined2 uVar2;
  int iVar3;
  undefined2 *puVar4;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  undefined1 auStack_66 [16];
  byte bStack_56;
  undefined4 uStack_46;
  uint local_1e;
  undefined4 local_1c;
  undefined1 local_18 [4];
  undefined4 local_14;
  undefined4 local_10;
  int local_8;
  undefined2 uStack_6;
  undefined2 *puVar5;
  
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  uStack_6 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 2) >> 0x10);
  local_8 = (int)*(undefined4 *)(iVar3 + 2);
  local_1e = DECNFG_21_JUN_84_0239(local_18,unaff_SS,0x50,0x3c,_UNK_00ab_0000,iVar3,uVar6);
  if (local_1e < 0x8000) {
    uVar1 = 0xff;
    if (*(char *)(local_8 + 3) != '\0') {
      uVar1 = 0;
    }
    local_1c = (undefined2 *)CONCAT22(uStack_6,(undefined2 *)(local_8 + 0x14));
    local_14 = (undefined2 *)CONCAT22(uStack_6,(undefined2 *)(local_8 + 0x1c));
    local_10 = (undefined2 *)CONCAT22(uStack_6,(undefined2 *)(local_8 + 0x18));
    DEWRU1_15_FEB_84_010e(auStack_66,unaff_SS,iVar3,uVar6);
    uVar2 = *local_1c;
    *local_10 = uVar2;
    *local_14 = uVar2;
    uVar2 = ((undefined2 *)local_1c)[1];
    ((undefined2 *)local_10)[1] = uVar2;
    ((undefined2 *)local_14)[1] = uVar2;
    uVar2 = CONCAT11((char)((uint)uVar2 >> 8),1);
    DEPRMP_09_MAY_84_03e0(uVar2,uVar2,iVar3,uVar6);
    local_1e = DEWRU1_15_FEB_84_0002
                         (CONCAT11(auStack_66[0],uVar1),(undefined2 *)local_14,
                          (int)((ulong)local_14 >> 0x10),(int)auStack_66._0_4_,
                          SUB42(auStack_66._0_4_,2),iVar3,uVar6);
    if (-1 < (int)local_1e) {
      do {
        uVar1 = DEINPT_08_MAY_84_0a1c(iVar3,uVar6);
        puVar4 = (undefined2 *)local_10;
        uVar2 = (undefined2)((ulong)local_10 >> 0x10);
        puVar5 = (undefined2 *)local_14;
        uVar7 = (undefined2)((ulong)local_14 >> 0x10);
                    /* WARNING: Switch is manually overridden */
        switch(uVar1) {
        case 0:
          local_1e = DEWRU1_15_FEB_84_07f1
                               (puVar5,uVar7,puVar4,uVar2,auStack_66,unaff_SS,iVar3,uVar6);
          break;
        case 1:
          local_1e = FUN_00ab_016f(puVar4,uVar2,puVar5,uVar7,auStack_66,unaff_SS,iVar3,uVar6);
          break;
        case 2:
          local_1e = FUN_00ab_0537(puVar5,uVar7,puVar4,uVar2,auStack_66);
          break;
        default:
          local_1e = 0xfef9;
          break;
        case 6:
          if ((bStack_56 & 1) != 0) {
            local_1e = FUN_00ab_04dd((int)uStack_46,(int)((ulong)uStack_46 >> 0x10),iVar3,uVar6);
          }
          local_1e = DEWRTN_15_JUN_84_0be2(auStack_66,unaff_SS,iVar3,uVar6);
          if (1 < (int)local_1e) {
            return;
          }
          if ((bStack_56 & 1) != 0) {
            DEHK07_31_OCT_83_0002(local_1e,iVar3,uVar6);
            local_1e = FUN_00ab_042b((int)uStack_46,(int)((ulong)uStack_46 >> 0x10),iVar3,uVar6);
          }
          break;
        case 7:
          FUN_00ab_0313(auStack_66,unaff_SS,iVar3,uVar6);
          return;
        case 8:
          local_1e = FUN_00ab_07bf(puVar5,uVar7,puVar4,uVar2,auStack_66,unaff_SS,iVar3,uVar6);
          break;
        case 9:
          local_1e = FUN_00ab_0aaa(auStack_66,unaff_SS,iVar3,uVar6);
        }
        if (0x7fff < local_1e) {
          DEHK07_31_OCT_83_0002(local_1e,iVar3,uVar6);
        }
      } while( true );
    }
  }
  DEHK07_31_OCT_83_0002(local_1e,iVar3,uVar6);
  return;
}


