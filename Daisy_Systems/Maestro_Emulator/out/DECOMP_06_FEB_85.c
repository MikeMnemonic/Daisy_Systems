// ---- FUN_001d_0002 @ 001d:0002

undefined1 * FUN_001d_0002(char *param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  ulong uVar3;
  undefined1 *puVar4;
  byte extraout_AH;
  int iVar5;
  char *pcVar6;
  undefined2 uVar7;
  undefined1 *puVar8;
  undefined1 *puVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 unaff_SS;
  undefined1 local_10 [4];
  undefined1 *local_c;
  undefined1 *local_8;
  undefined1 *local_4;
  
  uVar10 = (undefined2)((ulong)param_1 >> 0x10);
  pcVar6 = (char *)param_1;
  uVar7 = (undefined2)param_2;
  uVar11 = (undefined2)((ulong)param_2 >> 0x10);
  if ((pcVar6[1] == -1) || (pcVar6[2] == -1)) {
    if (*(int *)(pcVar6 + 0x2b) == 0 && *(int *)(pcVar6 + 0x29) == 0) {
      puVar4 = (undefined1 *)
               DEDR06_13_DEC_83_0002
                         (0xff,(int)*(undefined4 *)(pcVar6 + 3),
                          (int)((ulong)*(undefined4 *)(pcVar6 + 3) >> 0x10),0,0,uVar7,uVar11);
      local_4 = (undefined1 *)0x2;
    }
    else {
      puVar4 = (undefined1 *)
               DEDR02_13_MAY_84_0002
                         (0xfffe,0x4000,(int)*(undefined4 *)(pcVar6 + 0x29),
                          (int)((ulong)*(undefined4 *)(pcVar6 + 0x29) >> 0x10),uVar7,uVar11);
      local_4 = puVar4;
    }
    if (pcVar6[0x23] == -1) {
      local_8 = *(undefined1 **)(pcVar6 + 0xf);
      local_c = *(undefined1 **)(pcVar6 + 0x13);
      uVar3 = (ulong)local_c >> 0x10;
      puVar4 = (undefined1 *)local_c;
      puVar8 = local_10;
      puVar9 = puVar4;
      for (iVar5 = 4; iVar5 != 0; iVar5 = iVar5 + -1) {
        puVar2 = puVar8;
        puVar8 = puVar8 + 1;
        puVar1 = puVar9;
        puVar9 = puVar9 + 1;
        *puVar2 = *puVar1;
      }
      puVar8 = (undefined1 *)local_8;
      puVar9 = (undefined1 *)local_c;
      for (iVar5 = 4; iVar5 != 0; iVar5 = iVar5 + -1) {
        puVar2 = puVar9;
        puVar9 = puVar9 + 1;
        puVar1 = puVar8;
        puVar8 = puVar8 + 1;
        *puVar2 = *puVar1;
      }
    }
    DEPRMP_09_MAY_84_03e0(1,(uint)puVar4 & 0xff00,uVar7,uVar11);
    if (pcVar6[0x23] == -1) {
      puVar4 = local_10;
      puVar8 = (undefined1 *)local_c;
      for (iVar5 = 4; iVar5 != 0; iVar5 = iVar5 + -1) {
        puVar2 = puVar8;
        puVar8 = puVar8 + 1;
        puVar1 = puVar4;
        puVar4 = puVar4 + 1;
        *puVar2 = *puVar1;
      }
    }
  }
  else {
    DEPRMP_09_MAY_84_03e0(1,1,uVar7,uVar11);
    if (*param_1 == -1) {
      DEPRMP_09_MAY_84_03e0(CONCAT11(extraout_AH,1),(uint)extraout_AH << 8,uVar7,uVar11);
    }
    local_4 = (undefined1 *)0x2;
  }
  return local_4;
}


// ---- FUN_001d_010f @ 001d:010f

void FUN_001d_010f(char *param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  ulong uVar3;
  undefined2 in_AX;
  byte bVar5;
  undefined1 *puVar4;
  byte extraout_AH;
  int iVar6;
  char *pcVar7;
  undefined2 uVar8;
  undefined1 *puVar9;
  undefined1 *puVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined2 unaff_SS;
  undefined1 local_e [4];
  undefined1 *local_a;
  undefined1 *local_6;
  
  uVar11 = (undefined2)((ulong)param_1 >> 0x10);
  pcVar7 = (char *)param_1;
  bVar5 = (byte)((uint)in_AX >> 8);
  puVar4 = (undefined1 *)CONCAT11(bVar5,0xff);
  uVar8 = (undefined2)param_2;
  uVar12 = (undefined2)((ulong)param_2 >> 0x10);
  if ((pcVar7[1] == -1) || (pcVar7[2] == -1)) {
    if (pcVar7[0x23] == -1) {
      local_6 = *(undefined1 **)(pcVar7 + 0xf);
      local_a = *(undefined1 **)(pcVar7 + 0x13);
      uVar3 = (ulong)local_a >> 0x10;
      puVar4 = (undefined1 *)local_a;
      puVar9 = local_e;
      puVar10 = puVar4;
      for (iVar6 = 4; iVar6 != 0; iVar6 = iVar6 + -1) {
        puVar2 = puVar9;
        puVar9 = puVar9 + 1;
        puVar1 = puVar10;
        puVar10 = puVar10 + 1;
        *puVar2 = *puVar1;
      }
      puVar9 = (undefined1 *)local_6;
      puVar10 = (undefined1 *)local_a;
      for (iVar6 = 4; iVar6 != 0; iVar6 = iVar6 + -1) {
        puVar2 = puVar10;
        puVar10 = puVar10 + 1;
        puVar1 = puVar9;
        puVar9 = puVar9 + 1;
        *puVar2 = *puVar1;
      }
    }
    DEPRMP_09_MAY_84_043f((uint)puVar4 & 0xff00,uVar8,uVar12);
    if (pcVar7[0x23] == -1) {
      puVar4 = local_e;
      puVar9 = (undefined1 *)local_a;
      for (iVar6 = 4; iVar6 != 0; iVar6 = iVar6 + -1) {
        puVar2 = puVar9;
        puVar9 = puVar9 + 1;
        puVar1 = puVar4;
        puVar4 = puVar4 + 1;
        *puVar2 = *puVar1;
      }
    }
    if (*(int *)(pcVar7 + 0x2b) == 0 && *(int *)(pcVar7 + 0x29) == 0) {
      DEDR05_06_JAN_84_0002
                (0xff,(int)*(undefined4 *)(pcVar7 + 3),
                 (int)((ulong)*(undefined4 *)(pcVar7 + 3) >> 0x10),0,0,uVar8,uVar12);
    }
    else {
      DEDR12_21_DEC_83_0002
                (0,(int)*(undefined4 *)(pcVar7 + 0x29),
                 (int)((ulong)*(undefined4 *)(pcVar7 + 0x29) >> 0x10),uVar8,uVar12);
    }
  }
  else {
    if (*param_1 == -1) {
      DEPRMP_09_MAY_84_043f((uint)bVar5 << 8,uVar8,uVar12);
      bVar5 = extraout_AH;
    }
    DEPRMP_09_MAY_84_043f(CONCAT11(bVar5,1),uVar8,uVar12);
  }
  return;
}


// ---- FUN_001d_0203 @ 001d:0203

undefined2 FUN_001d_0203(uint param_1,undefined4 *param_2)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  int iVar3;
  undefined1 *puVar4;
  int iVar5;
  undefined4 *puVar6;
  undefined1 *puVar7;
  undefined2 uVar8;
  undefined2 unaff_SS;
  undefined1 local_6 [4];
  
  uVar8 = (undefined2)((ulong)param_2 >> 0x10);
  puVar6 = (undefined4 *)param_2;
  if (*(uint *)(puVar6 + 1) < param_1) {
    if (*(uint *)(puVar6 + 2) < param_1) {
      return 0xfe71;
    }
    iVar3 = SYSL_0087(0,param_1,0,local_6,unaff_SS);
    if (iVar3 != 2) {
      return 0xfe87;
    }
    iVar3 = (int)((ulong)*param_2 >> 0x10);
    puVar4 = (undefined1 *)(undefined1 *)*param_2;
    if (iVar3 != 0 || puVar4 != (undefined1 *)0x0) {
      puVar7 = local_6._0_2_;
      for (iVar5 = *(int *)(puVar6 + 1); iVar5 != 0; iVar5 = iVar5 + -1) {
        puVar2 = puVar7;
        puVar7 = puVar7 + 1;
        puVar1 = puVar4;
        puVar4 = puVar4 + 1;
        *puVar2 = *puVar1;
      }
      iVar3 = SYSL_0090((int)*param_2,(int)((ulong)*param_2 >> 0x10));
      if (iVar3 != 2) {
        SYSL_0090(local_6._0_2_,local_6._2_2_);
        return 0xfeca;
      }
    }
    *(uint *)(puVar6 + 1) = param_1;
    *(undefined1 **)param_2 = local_6._0_2_;
    *(undefined2 *)((int)puVar6 + 2) = local_6._2_2_;
  }
  return 2;
}


// ---- FUN_001d_02ad @ 001d:02ad

void FUN_001d_02ad(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  iVar1 = (int)param_2;
  iVar2 = (int)param_1;
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  if (*(int *)(iVar1 + 0x2b) == 0 && *(int *)(iVar1 + 0x29) == 0) {
    iVar1 = iVar2;
    DECT01_14_JUL_83_0002(*(undefined2 *)(iVar2 + 0xe),(int)param_3,(int)((ulong)param_3 >> 0x10));
    uVar5 = uVar4;
  }
  else {
    uVar5 = (undefined2)((ulong)*(undefined4 *)(iVar1 + 0x2d) >> 0x10);
    iVar1 = (int)*(undefined4 *)(iVar1 + 0x2d);
    UTARI2_0002(*(undefined2 *)(iVar1 + 1),iVar1,uVar5);
  }
  *(int *)(iVar2 + 10) = *(int *)(iVar2 + 10) - *(int *)(iVar1 + 8);
  *(int *)(iVar2 + 0xc) = *(int *)(iVar2 + 0xc) - *(int *)(iVar1 + 10);
  return;
}


// ---- FUN_001d_0314 @ 001d:0314

void FUN_001d_0314(undefined2 param_1,int *param_2,undefined4 param_3)

{
  int iVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_3 >> 0x10);
  iVar1 = (int)param_3;
  DECT01_14_JUL_83_0002(param_1,iVar1,uVar2);
  *param_2 = *param_2 + *(int *)(iVar1 + 8);
  ((int *)param_2)[1] = ((int *)param_2)[1] + *(int *)(iVar1 + 10);
  return;
}


// ---- FUN_001d_0349 @ 001d:0349

void FUN_001d_0349(int param_1,int param_2,char *param_3,undefined4 param_4)

{
  int iVar1;
  int iVar2;
  char *pcVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  int local_26;
  int local_24;
  undefined2 local_22;
  undefined2 local_20;
  undefined1 local_1e [2];
  int local_1c;
  int local_1a;
  undefined4 local_18;
  char *local_14;
  undefined4 local_10;
  int local_c;
  undefined2 local_a;
  int local_8;
  undefined2 uStack_6;
  
  uVar5 = (undefined2)((ulong)param_4 >> 0x10);
  iVar2 = (int)param_4;
  local_14 = (char *)*(undefined4 *)(iVar2 + 2);
  uVar6 = (undefined2)((ulong)param_3 >> 0x10);
  pcVar3 = (char *)param_3;
  if ((((pcVar3[2] == -1) || (pcVar3[1] == -1)) && (*param_3 == '\0')) && (*local_14 == -1)) {
    if (*(int *)(pcVar3 + 0x2b) == 0 && *(int *)(pcVar3 + 0x29) == 0) {
      local_18 = *(undefined4 *)(pcVar3 + 3);
      uVar7 = (undefined2)((ulong)local_18 >> 0x10);
      iVar1 = (int)local_18;
      DECT01_14_JUL_83_0002(*(undefined2 *)(iVar1 + 0xe),iVar2,uVar5);
    }
    else {
      uVar7 = (undefined2)((ulong)*(undefined4 *)(pcVar3 + 0x2d) >> 0x10);
      iVar1 = (int)*(undefined4 *)(pcVar3 + 0x2d);
      local_c = iVar1;
      local_a = uVar7;
      UTARI2_0002(*(undefined2 *)(iVar1 + 1),iVar1,uVar7);
    }
    _local_8 = CONCAT22(uVar7,iVar1);
    local_1a = param_2 - *(int *)(iVar1 + 8);
    param_1 = param_1 - *(int *)(iVar1 + 10);
  }
  else {
    local_1a = param_2;
  }
  local_1c = param_1;
  if (*(int *)(pcVar3 + 0x2b) == 0 && *(int *)(pcVar3 + 0x29) == 0) {
    local_22 = *(undefined2 *)(pcVar3 + 0x1d);
    local_20 = *(undefined2 *)(pcVar3 + 0x1b);
    local_26 = local_1a;
    local_24 = param_1;
  }
  else {
    local_10 = *(undefined4 *)(pcVar3 + 0x29);
    uVar6 = (undefined2)((ulong)local_10 >> 0x10);
    iVar1 = (int)local_10;
    UTARI2_0002(*(undefined2 *)(iVar1 + 1),iVar1,uVar6);
    local_18 = CONCAT22(uVar6,iVar1);
    uVar7 = (undefined2)((ulong)local_10 >> 0x10);
    iVar4 = (int)local_10;
    local_22 = *(undefined2 *)(iVar4 + 0xc);
    local_20 = *(undefined2 *)(iVar4 + 0xe);
    local_26 = *(int *)(iVar4 + 8) - (*(int *)(iVar1 + 10) - local_1a);
    local_24 = *(int *)(iVar4 + 10) - (*(int *)(iVar1 + 0xc) - local_1c);
  }
  DEHK06_17_FEB_84_00d0(local_1e,unaff_SS,&local_26,unaff_SS,iVar2,uVar5);
  return;
}


// ---- FUN_001d_048b @ 001d:048b

uint FUN_001d_048b(undefined1 *param_1,undefined4 param_2)

{
  undefined2 *puVar1;
  uint uVar2;
  undefined1 *puVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  int local_6;
  
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  puVar3 = (undefined1 *)param_1;
  FUN_001d_010f(puVar3,uVar5,(int)param_2,uVar4);
  *param_1 = 0xff;
  puVar3[0x23] = 0;
  uVar2 = FUN_001d_0002(puVar3,uVar5,(int)param_2,uVar4);
  if (uVar2 < 0x8000) {
    if ((puVar3[1] == -1) || (puVar3[2] == -1)) {
      if (*(int *)(puVar3 + 0x2b) == 0 && *(int *)(puVar3 + 0x29) == 0) {
        uVar4 = (undefined2)((ulong)*(undefined4 *)(puVar3 + 3) >> 0x10);
        local_6 = (int)*(undefined4 *)(puVar3 + 3);
      }
      else {
        uVar4 = (undefined2)((ulong)*(undefined4 *)(puVar3 + 0x29) >> 0x10);
        local_6 = (int)*(undefined4 *)(puVar3 + 0x29);
        UTARI2_0002(*(undefined2 *)(local_6 + 1),local_6,uVar4);
      }
      *(undefined2 *)(puVar3 + 0x17) = *(undefined2 *)(local_6 + 10);
      uVar4 = *(undefined2 *)(local_6 + 0xc);
    }
    else {
      puVar1 = *(undefined2 **)(puVar3 + 0xf);
      *(undefined2 *)(puVar3 + 0x17) = *puVar1;
      uVar4 = ((undefined2 *)puVar1)[1];
    }
    *(undefined2 *)(puVar3 + 0x19) = uVar4;
    uVar2 = 2;
  }
  return uVar2;
}


// ---- FUN_001d_0550 @ 001d:0550

uint FUN_001d_0550(char *param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  int iVar3;
  uint uVar4;
  int iVar5;
  char *pcVar6;
  int iVar7;
  undefined1 *puVar8;
  undefined1 *puVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  undefined2 unaff_SS;
  int local_24;
  int local_22;
  int local_1e;
  undefined1 local_1a [4];
  int *local_16;
  char *local_12;
  int *local_e;
  undefined1 *local_a;
  undefined2 uStack_8;
  undefined1 *local_6;
  undefined2 uStack_4;
  
  uVar10 = (undefined2)((ulong)param_1 >> 0x10);
  pcVar6 = (char *)param_1;
  if (*(int *)(pcVar6 + 0x2b) == 0 && *(int *)(pcVar6 + 0x29) == 0) {
    uStack_4 = (undefined2)((ulong)*(undefined1 **)(pcVar6 + 7) >> 0x10);
    local_6 = (undefined1 *)*(undefined1 **)(pcVar6 + 7);
    uVar11 = (undefined2)((ulong)*(undefined1 **)(pcVar6 + 3) >> 0x10);
    local_a = (undefined1 *)*(undefined1 **)(pcVar6 + 3);
  }
  else {
    uVar11 = (undefined2)((ulong)*(undefined1 **)(pcVar6 + 0x29) >> 0x10);
    puVar8 = (undefined1 *)*(undefined1 **)(pcVar6 + 0x29);
    local_6 = puVar8;
    uStack_4 = uVar11;
    UTARI2_0002(*(undefined2 *)(puVar8 + 1),puVar8,uVar11);
    local_a = puVar8;
  }
  local_e = *(int **)(pcVar6 + 0xf);
  uVar12 = (undefined2)((ulong)local_e >> 0x10);
  local_16 = *(int **)(pcVar6 + 0x13);
  uVar13 = (undefined2)((ulong)param_2 >> 0x10);
  iVar7 = (int)param_2;
  local_12 = (char *)*(undefined4 *)(iVar7 + 2);
  if (*param_1 == -1) {
    local_1e = (*(int *)(pcVar6 + 0x17) + *local_e) - *local_16;
    iVar3 = (*(int *)(pcVar6 + 0x19) + ((int *)local_e)[1]) - ((int *)local_16)[1];
  }
  else {
    local_1e = *local_e;
    iVar3 = ((int *)local_e)[1];
  }
  uStack_8 = uVar11;
  if ((pcVar6[1] == '\0') && (pcVar6[2] == '\0')) {
    FUN_001d_010f(pcVar6,uVar10,iVar7,uVar13);
    uVar4 = FUN_001d_0002(pcVar6,uVar10,iVar7,uVar13);
    if ((int)uVar4 < 0) {
      return uVar4;
    }
    *(int *)(local_a + 10) = local_1e;
    *(int *)(local_a + 0xc) = iVar3;
  }
  else {
    uVar4 = FUN_001d_0349(iVar3,local_1e,pcVar6,uVar10,iVar7,uVar13);
    if (0x7fff < uVar4) {
      *local_e = *(int *)(local_a + 10);
      ((int *)local_e)[1] = *(int *)(local_a + 0xc);
      return uVar4;
    }
    FUN_001d_010f(pcVar6,uVar10,iVar7,uVar13);
    pcVar6[0x23] = -1;
    if (*(int *)(pcVar6 + 0x2b) != 0 || *(int *)(pcVar6 + 0x29) != 0) {
      iVar5 = SYSL_0087(0,*(undefined2 *)(local_6 + 6),0,local_1a,unaff_SS);
      if (iVar5 != 2) {
        return 0xfe87;
      }
      puVar9 = local_1a._0_2_;
      puVar8 = local_6;
      for (iVar5 = *(int *)(local_6 + 6); iVar5 != 0; iVar5 = iVar5 + -1) {
        puVar2 = puVar9;
        puVar9 = puVar9 + 1;
        puVar1 = puVar8;
        puVar8 = puVar8 + 1;
        *puVar2 = *puVar1;
      }
      local_24 = *(int *)(local_6 + 8) - *(int *)(local_a + 10);
      local_22 = *(int *)(local_6 + 10) - *(int *)(local_a + 0xc);
    }
    *(int *)(local_a + 10) = local_1e;
    *(int *)(local_a + 0xc) = iVar3;
    if ((*local_12 == -1) && (*param_1 == '\0')) {
      FUN_001d_02ad(local_a,uStack_8,pcVar6,uVar10,iVar7,uVar13);
    }
    if (*(int *)(pcVar6 + 0x2b) != 0 || *(int *)(pcVar6 + 0x29) != 0) {
      iVar3 = *(int *)(local_a + 10);
      iVar5 = *(int *)(local_a + 0xc);
      DEOB01_31_OCT_83_0118(local_6,uStack_4,local_1a._0_2_,local_1a._2_2_);
      *(int *)(local_6 + 8) = local_24 + iVar3;
      *(int *)(local_6 + 10) = local_22 + iVar5;
      uVar11 = local_1a._2_2_;
      puVar8 = local_1a._0_2_;
      *(undefined2 *)(local_6 + 0xc) = *(undefined2 *)(puVar8 + 0xc);
      *(undefined2 *)(local_6 + 0xe) = *(undefined2 *)(puVar8 + 0xe);
      iVar3 = SYSL_0090(puVar8,uVar11);
      if (iVar3 != 2) {
        return 0xfeca;
      }
    }
    uVar4 = FUN_001d_0002(pcVar6,uVar10,iVar7,uVar13);
    if ((int)uVar4 < 0) {
      return uVar4;
    }
  }
  return 2;
}


// ---- FUN_001d_07b9 @ 001d:07b9

undefined2
FUN_001d_07b9(undefined2 param_1,undefined2 *param_2,undefined2 *param_3,undefined4 param_4,
             undefined2 param_5,undefined4 param_6,undefined4 param_7)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  
  uVar3 = (undefined2)((ulong)param_7 >> 0x10);
  iVar2 = (int)param_7;
  uVar4 = (undefined2)((ulong)*(undefined4 *)(iVar2 + 0x24) >> 0x10);
  iVar1 = (int)*(undefined4 *)(iVar2 + 0x24);
  uVar5 = (undefined2)((ulong)param_3 >> 0x10);
  *param_3 = 0;
  ((undefined2 *)param_3)[1] = 0;
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  *param_2 = 0;
  ((undefined2 *)param_2)[1] = 0;
  if ((char)param_5 == '\x01') {
    if (param_4._2_2_ == 0 && (int)param_4 == 0) {
      uVar3 = 0xffff;
    }
    else {
      uVar3 = DECLIB_27_DEC_84_088a
                        ((int)param_4,param_4._2_2_,*(undefined2 *)(iVar1 + 2),
                         iVar1 + *(int *)(iVar1 + 6) + 8,uVar4,iVar2,uVar3);
    }
  }
  else {
    uVar3 = DEFI22_08_MAY_84_0002
                      (*(undefined2 *)(iVar1 + 2),iVar1 + *(int *)(iVar1 + 6) + 8,uVar4,param_1,
                       (undefined2 *)param_2,uVar6,(undefined2 *)param_3,uVar5,(int)param_4,
                       param_4._2_2_,param_5,(int)param_6,(int)((ulong)param_6 >> 0x10),iVar2,uVar3)
    ;
  }
  return uVar3;
}


// ---- FUN_001d_085c @ 001d:085c

int FUN_001d_085c(undefined1 *param_1,undefined1 *param_2,undefined4 param_3)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  undefined1 *puVar6;
  undefined1 *puVar7;
  undefined1 *puVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  
  uVar9 = (undefined2)((ulong)param_2 >> 0x10);
  puVar6 = (undefined1 *)param_2;
  uVar10 = (undefined2)((ulong)param_1 >> 0x10);
  puVar7 = (undefined1 *)param_1;
  UTARI2_0002(0xe,puVar7,uVar10);
  uVar11 = (undefined2)((ulong)param_3 >> 0x10);
  iVar4 = FUN_001d_0203(*(int *)(puVar7 + 1) + 0xf,(int)param_3 + 0x38,uVar11);
  if (-1 < iVar4) {
    uVar3 = *(undefined4 *)((int)param_3 + 0x38);
    uVar11 = (undefined2)((ulong)uVar3 >> 0x10);
    iVar5 = (int)uVar3;
    *(int *)(puVar6 + 3) = iVar5;
    *(undefined2 *)(puVar6 + 5) = uVar11;
    UTARI2_0002(0xe,iVar5,uVar11);
    puVar8 = puVar7;
    for (iVar4 = *(int *)(puVar7 + 1); iVar4 != 0; iVar4 = iVar4 + -1) {
      puVar2 = puVar6;
      puVar6 = puVar6 + 1;
      puVar1 = puVar8;
      puVar8 = puVar8 + 1;
      *puVar2 = *puVar1;
    }
    *(int *)(iVar5 + 1) = *(int *)(puVar7 + 1) + 0xe;
    *(undefined1 *)(iVar5 + 9) = 0;
    iVar4 = 2;
  }
  return iVar4;
}


// ---- FUN_001d_08fe @ 001d:08fe

uint FUN_001d_08fe(undefined1 *param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  undefined1 *puVar6;
  char *pcVar7;
  undefined1 *puVar8;
  undefined1 *puVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  int iVar13;
  undefined2 unaff_SS;
  undefined1 uVar14;
  undefined1 local_7e [75];
  undefined1 local_33 [3];
  uint local_30;
  int local_2e;
  undefined2 local_2c;
  undefined4 local_2a;
  undefined4 local_26;
  undefined1 *local_22;
  undefined2 uStack_20;
  int local_1e;
  undefined2 uStack_1c;
  undefined1 *local_1a;
  undefined2 *local_16;
  int local_12;
  undefined2 uStack_10;
  undefined4 local_a;
  char *local_6;
  
  uVar10 = (undefined2)((ulong)param_2 >> 0x10);
  iVar5 = (int)param_2;
  local_6 = (char *)*(undefined4 *)(iVar5 + 2);
  _local_1e = CONCAT22(uVar10,iVar5 + 0x74);
  local_2e = *(int *)(iVar5 + 0x7c);
  uVar11 = (undefined2)((ulong)param_1 >> 0x10);
  puVar6 = (undefined1 *)param_1;
  local_1a = *(undefined1 **)(puVar6 + 3);
  local_16 = *(undefined2 **)(puVar6 + 0xf);
  puVar9 = local_7e;
  puVar8 = puVar6;
  for (iVar4 = 0x4b; iVar4 != 0; iVar4 = iVar4 + -1) {
    puVar2 = puVar9;
    puVar9 = puVar9 + 1;
    puVar1 = puVar8;
    puVar8 = puVar8 + 1;
    *puVar2 = *puVar1;
  }
  local_26 = *(undefined4 *)(puVar6 + 7);
  local_2a = *(undefined4 *)(puVar6 + 0xb);
  local_2c = *(undefined2 *)((undefined1 *)local_1a + 0xe);
  FUN_001d_010f(puVar6,uVar11,iVar5,uVar10);
  uVar12 = (undefined2)((ulong)local_6 >> 0x10);
  pcVar7 = (char *)local_6;
  if ((pcVar7[0x29] == '\0') && (*local_6 == '\0')) {
    local_22 = (undefined1 *)0x0;
    uStack_20 = 0;
    local_33[0] = 6;
  }
  else {
    uStack_20 = (undefined2)((ulong)local_1a >> 0x10);
    local_22 = (undefined1 *)local_1a + 0xe;
    local_33[0] = 2;
  }
  local_30 = FUN_001d_07b9(local_33._0_2_,puVar6 + 0xb,uVar11,puVar6 + 7,uVar11,local_22,uStack_20,
                           *(undefined2 *)(pcVar7 + 0x29),pcVar7 + 0x24,uVar12,iVar5,uVar10);
  if (((int)local_30 < 2) && (local_33[0] == '\x02')) {
    uVar12 = (undefined2)((ulong)local_6 >> 0x10);
    local_30 = FUN_001d_07b9(CONCAT11((char)((uint)(puVar6 + 0xb) >> 8),5),puVar6 + 0xb,uVar11,
                             puVar6 + 7,uVar11,local_22,uStack_20,
                             *(undefined2 *)((char *)local_6 + 0x29),(char *)local_6 + 0x24,uVar12,
                             iVar5,uVar10);
  }
  if ((int)local_30 < 2) {
    *(int *)(puVar6 + 7) = (int)local_26;
    *(int *)(puVar6 + 9) = (int)((ulong)local_26 >> 0x10);
    *(int *)(puVar6 + 0xb) = (int)local_2a;
    *(int *)(puVar6 + 0xd) = (int)((ulong)local_2a >> 0x10);
    *(undefined2 *)((undefined1 *)local_1a + 0xe) = local_2c;
    FUN_001d_0002(puVar6,uVar11,iVar5,uVar10);
    return local_30;
  }
  iVar4 = *(int *)((int)_local_1e + 8);
  if ((iVar4 != local_2e) &&
     (local_30 = DEMENU_27_MAR_84_06c8(CONCAT11((char)((uint)iVar4 >> 8),0xb),iVar5,uVar10),
     0x7fff < local_30)) {
    DEHK07_31_OCT_83_0002(local_30,iVar5,uVar10);
  }
  iVar13 = (int)((ulong)*(undefined4 *)(puVar6 + 0x29) >> 0x10);
  iVar4 = (int)*(undefined4 *)(puVar6 + 0x29);
  if (iVar13 == 0 && iVar4 == 0) {
LAB_001d_0abd:
    iVar13 = (int)((ulong)*(undefined4 *)(puVar6 + 0x2d) >> 0x10);
    iVar4 = (int)*(undefined4 *)(puVar6 + 0x2d);
    if (iVar13 != 0 || iVar4 != 0) {
      iVar4 = SYSL_0090(iVar4,iVar13);
      if (iVar4 != 2) goto LAB_001d_0ad6;
      *(undefined2 *)(puVar6 + 0x2d) = 0;
      *(undefined2 *)(puVar6 + 0x2f) = 0;
    }
    if ((*local_6 == '\0') && (((char *)local_6)[0x29] == '\0')) {
      local_a = *(undefined4 *)(puVar6 + 7);
      uVar12 = (undefined2)((ulong)local_a >> 0x10);
      iVar4 = (int)local_a;
      UTARI2_0002(*(undefined2 *)(iVar4 + 1),iVar4,uVar12);
      _local_12 = CONCAT22(uVar12,iVar4);
      local_30 = FUN_001d_085c(iVar4,uVar12,puVar6,uVar11,iVar5,uVar10);
      if ((int)local_30 < 0) {
        return local_30;
      }
      local_1a = *(undefined1 **)(puVar6 + 3);
      uVar12 = (undefined2)((ulong)local_a >> 0x10);
      *(undefined2 *)(puVar6 + 0x1d) = *(undefined2 *)((int)local_a + 0xc);
      *(undefined2 *)(puVar6 + 0x1b) = *(undefined2 *)((int)local_a + 0xe);
    }
    else {
      uVar14 = 0;
      puVar9 = (undefined1 *)local_1a;
      uVar12 = (undefined2)((ulong)local_1a >> 0x10);
      if (*local_6 == '\0') {
        *local_1a = 1;
        *(undefined2 *)(puVar9 + 1) = 0x10;
        puVar9[3] = 1;
        puVar9[4] = 0;
        *(undefined2 *)(puVar9 + 5) = 4;
        puVar9[9] = 3;
      }
      *(undefined2 *)(puVar9 + 10) = *local_16;
      *(undefined2 *)(puVar9 + 0xc) = ((undefined2 *)local_16)[1];
      DEFR01_14_JUL_83_0002(*(undefined2 *)(puVar9 + 0xe),puVar6,uVar11,iVar5,uVar10);
      if (((CONCAT11(uVar14,*local_6) >> 1 | CONCAT11(uVar14,*local_6) << 8) & 0x100) != 0) {
        FUN_001d_02ad((undefined1 *)local_1a,(int)((ulong)local_1a >> 0x10),puVar6,uVar11,iVar5,
                      uVar10);
      }
    }
    *(undefined2 *)(puVar6 + 7) = 0;
    *(undefined2 *)(puVar6 + 9) = 0;
    puVar6[1] = 0xff;
    puVar6[0x28] = 8;
    if ((*(int *)(puVar6 + 0x31) == 0) &&
       (iVar4 = DEFR09_13_JAN_84_0002(puVar6 + 0x31,uVar11,puVar6 + 0x33,uVar11,2,iVar5,uVar10),
       iVar4 < 2)) {
      FUN_001d_0fd5(puVar6,uVar11,iVar5,uVar10);
      uVar3 = 0xfecd;
    }
    else {
      uVar3 = FUN_001d_0349(((undefined2 *)local_16)[1],*local_16,puVar6,uVar11,iVar5,uVar10);
      local_33._1_2_ = uVar3;
      if (uVar3 < 0x8000) {
        if (puVar6[2] == -1) {
          puVar6[2] = 0;
          DEDR12_21_DEC_83_0002(0xfffe,(int)local_26,(int)((ulong)local_26 >> 0x10),iVar5,uVar10);
        }
        uVar3 = FUN_001d_0002(puVar6,uVar11,iVar5,uVar10);
        if (-1 < (int)uVar3) {
          uVar3 = 2;
        }
      }
      else {
        puVar9 = local_7e;
        for (iVar4 = 0x4b; iVar4 != 0; iVar4 = iVar4 + -1) {
          puVar2 = puVar6;
          puVar6 = puVar6 + 1;
          puVar1 = puVar9;
          puVar9 = puVar9 + 1;
          *puVar2 = *puVar1;
        }
        *(undefined2 *)((undefined1 *)local_1a + 0xe) = local_2c;
      }
    }
  }
  else {
    iVar4 = SYSL_0090(iVar4,iVar13);
    if (iVar4 == 2) {
      *(undefined2 *)(puVar6 + 0x29) = 0;
      *(undefined2 *)(puVar6 + 0x2b) = 0;
      goto LAB_001d_0abd;
    }
LAB_001d_0ad6:
    uVar3 = 0xfeca;
  }
  return uVar3;
}


// ---- FUN_001d_0caa @ 001d:0caa

int FUN_001d_0caa(undefined1 *param_1,undefined4 param_2)

{
  char cVar1;
  undefined2 uVar2;
  char *pcVar3;
  undefined2 *puVar4;
  undefined4 uVar5;
  int iVar6;
  int iVar7;
  char *pcVar8;
  undefined1 *puVar9;
  int iVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  undefined2 uVar15;
  undefined2 uVar16;
  int iVar17;
  undefined2 uVar18;
  undefined2 local_2d;
  int local_2a;
  int local_1e;
  undefined2 uStack_1c;
  
  uVar11 = (undefined2)((ulong)param_2 >> 0x10);
  iVar7 = (int)param_2;
  pcVar3 = (char *)*(undefined4 *)(iVar7 + 2);
  uVar12 = (undefined2)((ulong)pcVar3 >> 0x10);
  pcVar8 = (char *)pcVar3;
  if (pcVar8[0x28] == '\x01') {
    return -0x243;
  }
  uVar13 = (undefined2)((ulong)param_1 >> 0x10);
  puVar9 = (undefined1 *)param_1;
  puVar9[0x23] = 0xff;
  puVar4 = *(undefined2 **)(puVar9 + 0xf);
  uVar14 = (undefined2)((ulong)puVar4 >> 0x10);
  uVar15 = (undefined2)((ulong)*(undefined4 *)(puVar9 + 3) >> 0x10);
  iVar6 = (int)*(undefined4 *)(puVar9 + 3);
  uVar16 = (undefined2)((ulong)*(undefined4 *)(puVar9 + 7) >> 0x10);
  uVar18 = (undefined2)*(undefined4 *)(puVar9 + 7);
  uVar5 = *(undefined4 *)(puVar9 + 0xb);
  uVar2 = *(undefined2 *)(iVar6 + 0xe);
  FUN_001d_010f(puVar9,uVar13,iVar7,uVar11);
  if (*pcVar3 == -1) {
    local_1e = iVar6 + 0xe;
    _local_2d = CONCAT21(stack0xffd4,2);
    uStack_1c = uVar15;
  }
  else {
    local_1e = 0;
    uStack_1c = 0;
    _local_2d = CONCAT21(stack0xffd4,6);
  }
  local_2a = FUN_001d_07b9(local_2d,puVar9 + 0xb,uVar13,puVar9 + 7,uVar13,local_1e,uStack_1c,
                           *(undefined2 *)(pcVar8 + 0x28),pcVar8 + 0x20,uVar12,iVar7,uVar11);
  if ((local_2a < 2) && ((char)local_2d == '\x02')) {
    local_2a = FUN_001d_07b9(CONCAT11((char)((uint)(puVar9 + 0xb) >> 8),5),puVar9 + 0xb,uVar13,
                             puVar9 + 7,uVar13,local_1e,uStack_1c,*(undefined2 *)(pcVar8 + 0x28),
                             pcVar8 + 0x20,uVar12,iVar7,uVar11);
  }
  if (((*pcVar3 == '\0') && (1 < local_2a)) &&
     ((uVar12 = (undefined2)((ulong)*(undefined4 *)(puVar9 + 7) >> 0x10),
      iVar10 = (int)*(undefined4 *)(puVar9 + 7),
      cVar1 = *(char *)(iVar10 + *(int *)(iVar10 + 1) + 4), cVar1 == '\x03' || (cVar1 == '\x04'))))
  {
    local_2a = -0x27b;
  }
  if (local_2a < 2) {
    *(undefined2 *)(puVar9 + 7) = uVar18;
    *(undefined2 *)(puVar9 + 9) = uVar16;
    *(int *)(puVar9 + 0xb) = (int)uVar5;
    *(int *)(puVar9 + 0xd) = (int)((ulong)uVar5 >> 0x10);
    *(undefined2 *)(iVar6 + 0xe) = uVar2;
    FUN_001d_0002(puVar9,uVar13,iVar7,uVar11);
    return local_2a;
  }
  if (puVar9[2] == -1) {
    DEDR12_21_DEC_83_0002(0xfffe,uVar18,uVar16,iVar7,uVar11);
  }
  DEDR12_21_DEC_83_0002
            (0,(int)*(undefined4 *)(puVar9 + 7),(int)((ulong)*(undefined4 *)(puVar9 + 7) >> 0x10),
             iVar7,uVar11);
  iVar17 = (int)((ulong)*(undefined4 *)(puVar9 + 0x29) >> 0x10);
  iVar10 = (int)*(undefined4 *)(puVar9 + 0x29);
  if (iVar17 == 0 && iVar10 == 0) {
LAB_001d_0e9a:
    iVar17 = (int)((ulong)*(undefined4 *)(puVar9 + 0x2d) >> 0x10);
    iVar10 = (int)*(undefined4 *)(puVar9 + 0x2d);
    if (iVar17 != 0 || iVar10 != 0) {
      iVar10 = SYSL_0090(iVar10,iVar17);
      if (iVar10 != 2) goto LAB_001d_0eb3;
      *(undefined2 *)(puVar9 + 0x2d) = 0;
      *(undefined2 *)(puVar9 + 0x2f) = 0;
    }
    uVar18 = (undefined2)((ulong)*(undefined4 *)(puVar9 + 7) >> 0x10);
    iVar17 = (int)*(undefined4 *)(puVar9 + 7);
    iVar10 = iVar17;
    UTARI2_0002(*(undefined2 *)(iVar17 + 1),iVar17,uVar18);
    uVar12 = *(undefined2 *)(iVar10 + 10);
    *puVar4 = uVar12;
    uVar2 = *(undefined2 *)(iVar10 + 0xc);
    ((undefined2 *)puVar4)[1] = uVar2;
    *(undefined2 *)(iVar6 + 10) = uVar12;
    *(undefined2 *)(iVar6 + 0xc) = uVar2;
    *(undefined2 *)(iVar6 + 5) = 4;
    uVar12 = DEOB04_12_JUL_83_0002(0x4000,iVar10,uVar18);
    *(undefined2 *)(iVar6 + 7) = uVar12;
    *param_1 = 0;
    puVar9[0x28] = 8;
    if (*pcVar3 == '\0') {
      iVar6 = FUN_001d_085c(iVar10,uVar18,puVar9,uVar13,iVar7,uVar11);
      if (iVar6 < 0) {
        return iVar6;
      }
      *(undefined2 *)(puVar9 + 0x1d) = *(undefined2 *)(iVar17 + 0xc);
      *(undefined2 *)(puVar9 + 0x1b) = *(undefined2 *)(iVar17 + 0xe);
    }
    else {
      DEFR01_14_JUL_83_0002(*(undefined2 *)(iVar6 + 0xe),puVar9,uVar13,iVar7,uVar11);
      FUN_001d_0314(*(undefined2 *)(iVar6 + 0xe),(undefined2 *)puVar4,uVar14,iVar7,uVar11);
    }
    puVar9[2] = 0xff;
    puVar9[1] = 0;
    iVar7 = FUN_001d_0002(puVar9,uVar13,iVar7,uVar11);
    if (-1 < iVar7) {
      iVar7 = 2;
    }
  }
  else {
    iVar10 = SYSL_0090(iVar10,iVar17);
    if (iVar10 == 2) {
      *(undefined2 *)(puVar9 + 0x29) = 0;
      *(undefined2 *)(puVar9 + 0x2b) = 0;
      goto LAB_001d_0e9a;
    }
LAB_001d_0eb3:
    iVar7 = -0x136;
  }
  return iVar7;
}


// ---- FUN_001d_0fd5 @ 001d:0fd5

void FUN_001d_0fd5(undefined4 param_1,undefined4 param_2)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  iVar1 = (int)param_2;
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  FUN_001d_010f(iVar2,uVar4,iVar1,uVar3);
  if (*(char *)(iVar2 + 2) == -1) {
    DEDR12_21_DEC_83_0002
              (0xfffe,(int)*(undefined4 *)(iVar2 + 7),
               (int)((ulong)*(undefined4 *)(iVar2 + 7) >> 0x10),iVar1,uVar3);
  }
  *(undefined2 *)(iVar1 + 0xa4) = 0;
  return;
}


// ---- FUN_001d_1025 @ 001d:1025

int FUN_001d_1025(int param_1,int param_2,int *param_3,undefined2 param_4,int *param_5)

{
  int *piVar1;
  int *piVar2;
  uint uVar3;
  int iVar4;
  int *piVar5;
  undefined2 uVar6;
  int *piVar7;
  int *piVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  uint local_20;
  int *local_1e;
  undefined2 uStack_1c;
  undefined4 local_1a;
  int *local_16;
  undefined2 uStack_14;
  undefined2 local_12;
  undefined2 uStack_10;
  int *local_e;
  int local_c;
  int local_6;
  uint local_4;
  
  uVar9 = (undefined2)((ulong)param_5 >> 0x10);
  piVar5 = (int *)param_5;
  uVar10 = (undefined2)((ulong)*(undefined4 *)(piVar5 + 0x44) >> 0x10);
  uVar6 = (undefined2)*(undefined4 *)(piVar5 + 0x44);
  DSHPTR_22_MAY_84_0002
            (param_4,uVar6,uVar10,(int)*(undefined4 *)(piVar5 + 0x3a),
             (int)((ulong)*(undefined4 *)(piVar5 + 0x3a) >> 0x10));
  _local_12 = CONCAT22(uVar10,uVar6);
  piVar7 = piVar5;
  DECT01_14_JUL_83_0002(param_4,piVar5,uVar9);
  _local_1e = (int *)CONCAT22(uVar9,piVar7);
  UTARI2_0002(piVar7[2] * 0x13 + 0xc,piVar7,uVar9);
  _local_16 = (int *)CONCAT22(uVar9,piVar7);
  local_6 = 0;
  local_4 = 0;
  uVar3 = DECNFG_21_JUN_84_0239(&local_20,unaff_SS,0x57,0xa1,unaff_DS,piVar5,uVar9);
  if (uVar3 < 0x8000) {
    local_20 = local_20 & 0xbfff;
    for (; local_4 < (uint)((int *)_local_1e)[3]; local_4 = local_4 + 1) {
      uVar6 = (undefined2)((ulong)_local_16 >> 0x10);
      piVar7 = (int *)_local_16;
      UTARI2_0002(*(undefined2 *)((int)piVar7 + local_4 * 3),(int)_local_12,
                  (int)((ulong)_local_12 >> 0x10));
      local_1a = (int *)CONCAT22(uVar6,piVar7);
      local_6 = local_6 + *(int *)((int)piVar7 + 5) + 10;
      if (param_3._2_2_ != 0 || (int *)param_3 != (int *)0x0) {
        UTARI2_0002(4,piVar7,uVar6);
        piVar5 = piVar7;
        UTARI2_0002(0xe,(int *)param_3,param_3._2_2_);
        uVar9 = (undefined2)((ulong)local_1a >> 0x10);
        piVar8 = (int *)local_1a;
        for (iVar4 = *(int *)((int)piVar8 + 5) + -4; iVar4 != 0; iVar4 = iVar4 + -1) {
          piVar2 = piVar7;
          piVar7 = (int *)((int)piVar7 + 1);
          piVar1 = piVar5;
          piVar5 = (int *)((int)piVar5 + 1);
          *(char *)piVar2 = (char)*piVar1;
        }
        *(undefined1 *)param_3 = 1;
        *(int *)((int)(int *)param_3 + 1) = *(int *)((int)piVar8 + 5) + 10;
        *(undefined1 *)((int)(int *)param_3 + 3) = 2;
        *(undefined1 *)((int *)param_3 + 2) =
             *(undefined1 *)((int)(int *)_local_16 + local_4 * 3 + 2);
        *(undefined2 *)((int)(int *)param_3 + 5) = 4;
        *(uint *)((int)(int *)param_3 + 7) = local_20;
        *(undefined1 *)((int)(int *)param_3 + 9) = 0;
        ((int *)param_3)[5] = param_2 + *local_1a;
        ((int *)param_3)[6] = param_1 + piVar8[1];
        piVar7 = (int *)param_3;
        UTARI2_0002(0xe,(int *)param_3,param_3._2_2_);
        *(int *)((int)piVar7 + 1) = *(int *)((int)piVar7 + 1) + -4;
        uVar6 = (undefined2)((ulong)local_1a >> 0x10);
        piVar5 = (int *)local_1a;
        local_e = piVar7;
        local_c = param_3._2_2_;
        UTARI2_0002(*(int *)((int)piVar5 + 5) + 10,(int *)param_3,param_3._2_2_);
        param_3 = (int *)CONCAT22(uVar6,piVar5);
      }
    }
  }
  else {
    DEHK07_31_OCT_83_0002(uVar3,piVar5,uVar9);
  }
  return local_6;
}


// ---- FUN_001d_11db @ 001d:11db

void FUN_001d_11db(undefined4 param_1,undefined2 param_2,undefined4 param_3,undefined4 param_4)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 unaff_SS;
  undefined2 local_e;
  undefined2 local_c;
  undefined2 local_a;
  undefined2 local_8;
  int local_6;
  undefined1 local_4 [2];
  
  uVar2 = (undefined2)((ulong)param_3 >> 0x10);
  iVar1 = (int)param_3;
  local_a = *(undefined2 *)(iVar1 + 0xc);
  local_8 = *(undefined2 *)(iVar1 + 0xe);
  local_e = *(undefined2 *)(iVar1 + 8);
  local_c = *(undefined2 *)(iVar1 + 10);
  local_6 = DEOB12_31_DEC_84_0be4
                      ((int)param_1,(int)((ulong)param_1 >> 0x10),local_8,local_a,param_2,&local_e,
                       unaff_SS);
  if (-1 < local_6) {
    if (((char)param_2 == '\x01') || ((char)param_2 == '\0')) {
      local_a = *(undefined2 *)(iVar1 + 0xe);
      local_8 = *(undefined2 *)(iVar1 + 0xc);
    }
    DEHK06_17_FEB_84_00d0
              (local_4,unaff_SS,&local_e,unaff_SS,(int)param_4,(int)((ulong)param_4 >> 0x10));
  }
  return;
}


// ---- FUN_001d_1252 @ 001d:1252

uint FUN_001d_1252(char *param_1,undefined4 param_2)

{
  undefined2 *puVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  undefined4 uVar4;
  undefined1 *puVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  char *pcVar9;
  undefined2 *puVar10;
  undefined2 *puVar11;
  undefined1 *puVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  undefined2 uVar15;
  undefined2 uVar16;
  undefined2 uVar17;
  undefined2 uVar18;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  bool bVar19;
  undefined1 local_5b [9];
  undefined2 local_52 [2];
  int local_4e;
  uint local_4c;
  uint local_4a;
  int *local_46;
  int *local_42;
  int local_3e;
  undefined2 uStack_3c;
  undefined1 *local_3a;
  undefined2 uStack_38;
  undefined1 *local_36;
  undefined2 uStack_34;
  undefined2 *local_32;
  undefined2 uStack_30;
  undefined4 local_2e;
  undefined1 *local_2a;
  undefined2 uStack_28;
  undefined1 *local_26;
  undefined4 local_22;
  undefined4 local_1e;
  undefined4 local_1a;
  undefined2 local_16;
  undefined2 uStack_14;
  undefined4 local_12;
  int local_e;
  undefined2 uStack_c;
  byte *local_a;
  int local_6;
  undefined2 uStack_4;
  
  uVar13 = (undefined2)((ulong)param_2 >> 0x10);
  iVar8 = (int)param_2;
  uStack_4 = (undefined2)((ulong)*(undefined4 *)(iVar8 + 0x24) >> 0x10);
  local_6 = (int)*(undefined4 *)(iVar8 + 0x24);
  DEHK08_12_JUL_83_0002(local_6,uStack_4);
  pcVar9 = (char *)param_1;
  uVar14 = (undefined2)((ulong)param_1 >> 0x10);
  if (*(char *)(local_6 + *(int *)(local_6 + 6) + 8) == 'D') {
    pcVar9[0x24] = -1;
    return 2;
  }
  local_a = (byte *)*(undefined4 *)(iVar8 + 2);
  uVar15 = (undefined2)((ulong)local_a >> 0x10);
  if ((*local_a & 1) == 0) {
    return 0xfebe;
  }
  if (*(char *)(local_6 + *(int *)(local_6 + 6) + 8) == 'S') {
    uVar4 = *(undefined4 *)((byte *)local_a + 0x6a);
    OFORMT_015b(0x39,0x38,unaff_DS,(int)uVar4,(int)((ulong)uVar4 >> 0x10));
    return 2;
  }
  if (*(char *)(local_6 + *(int *)(local_6 + 6) + 8) == 'N') {
    uVar4 = *(undefined4 *)((byte *)local_a + 0x6a);
    OFORMT_015b(0x30,0x71,unaff_DS,(int)uVar4,(int)((ulong)uVar4 >> 0x10));
    pcVar9[0x25] = '\0';
    return 2;
  }
  if ((pcVar9[2] == '\0') && (pcVar9[1] == '\0')) {
    return 0xfed6;
  }
  if (2 < *(uint *)(local_6 + 2)) {
    return 0xfebe;
  }
  if (*(int *)(local_6 + 2) == 1) {
    if (*(char *)(local_6 + *(int *)(local_6 + 6) + 8) == 'L') {
LAB_001d_1370:
      local_5b._0_2_ = local_5b._1_2_ << 8;
    }
    else if (*(char *)(local_6 + *(int *)(local_6 + 6) + 8) == 'R') {
LAB_001d_1384:
      local_5b[0] = 1;
    }
    else {
      if (*(char *)(local_6 + *(int *)(local_6 + 6) + 8) != 'H') {
        bVar19 = *(char *)(local_6 + *(int *)(local_6 + 6) + 8) == 'V';
        goto LAB_001d_13b1;
      }
LAB_001d_139f:
      local_5b[0] = 2;
    }
  }
  else {
    if (*(char *)(local_6 + *(int *)(local_6 + 6) + 8) == 'R') {
      if (*(char *)(local_6 + *(int *)(local_6 + 6) + 9) == 'L') goto LAB_001d_1370;
      bVar19 = false;
      if (*(char *)(local_6 + *(int *)(local_6 + 6) + 9) == 'R') goto LAB_001d_1384;
    }
    else {
      bVar19 = false;
      if (*(char *)(local_6 + *(int *)(local_6 + 6) + 8) == 'F') {
        if (*(char *)(local_6 + *(int *)(local_6 + 6) + 9) == 'H') goto LAB_001d_139f;
        bVar19 = *(char *)(local_6 + *(int *)(local_6 + 6) + 9) == 'V';
      }
    }
LAB_001d_13b1:
    if (!bVar19) {
      return 0xfebe;
    }
    local_5b[0] = 3;
  }
  uStack_3c = (undefined2)((ulong)*(undefined4 *)(iVar8 + 0x74) >> 0x10);
  local_3e = (int)*(undefined4 *)(iVar8 + 0x74);
  local_42 = *(int **)(pcVar9 + 0xf);
  local_46 = *(int **)(pcVar9 + 0x13);
  local_26 = *(undefined1 **)(pcVar9 + 0x29);
  if (pcVar9[0x28] == '\b') {
    local_1a = *(undefined2 **)(pcVar9 + 3);
    if (pcVar9[2] == -1) {
      local_22 = *(undefined1 **)(pcVar9 + 7);
      uVar15 = (undefined2)((ulong)local_22 >> 0x10);
      puVar5 = (undefined1 *)local_22;
      UTARI2_0002(*(undefined2 *)(puVar5 + 1),puVar5,uVar15);
      _local_3a = (undefined1 *)CONCAT22(uVar15,puVar5);
      if (local_22._2_2_ == 0 && (undefined1 *)local_22 == (undefined1 *)0x0) {
        return 0xfe5f;
      }
      iVar7 = ((*(int *)((undefined1 *)local_22 + 6) - *(int *)((undefined1 *)local_22 + 1)) -
              *(int *)(puVar5 + 1)) + 0x24;
      iVar6 = DEFR07_31_OCT_83_0002((undefined1 *)local_22,local_22._2_2_);
      local_4c = iVar7 - iVar6;
    }
    else {
      local_4e = FUN_001d_1025(0,0,0,0,((undefined2 *)local_1a)[7],iVar8,uVar13);
      iVar6 = DEOB08_12_JUL_83_0002(*(undefined2 *)(pcVar9 + 0x31));
      local_4c = iVar6 + 0x24 + local_4e;
    }
    iVar6 = SYSL_0087(0,local_4c,0,&local_26,unaff_SS);
    if (iVar6 != 2) {
      return 0xfe87;
    }
    uVar15 = (undefined2)((ulong)local_26 >> 0x10);
    puVar5 = (undefined1 *)local_26;
    UTARI2_0002(0x12,puVar5,uVar15);
    _local_36 = (undefined1 *)CONCAT22(uVar15,puVar5);
    uVar15 = (undefined2)((ulong)local_1a >> 0x10);
    puVar10 = (undefined2 *)local_1a;
    DECT01_14_JUL_83_0002(puVar10[7],iVar8,uVar13);
    local_2e = (undefined2 *)CONCAT22(uVar15,puVar10);
    UTARI2_0002(0xc,puVar10,uVar15);
    _local_32 = (undefined2 *)CONCAT22(uVar15,puVar10);
    uVar18 = (undefined2)((ulong)local_26 >> 0x10);
    puVar5 = (undefined1 *)local_26;
    *local_26 = 4;
    *(undefined2 *)(puVar5 + 1) = 0x12;
    *(undefined2 *)(puVar5 + 3) = 1;
    *(uint *)(puVar5 + 6) = local_4c;
    uVar16 = (undefined2)((ulong)local_1a >> 0x10);
    puVar11 = (undefined2 *)local_1a;
    *(undefined2 *)(puVar5 + 8) = puVar11[5];
    *(undefined2 *)(puVar5 + 10) = puVar11[6];
    *(undefined2 *)(puVar5 + 0xc) = *local_2e;
    *(undefined2 *)(puVar5 + 0xe) = ((undefined2 *)local_2e)[1];
    *(undefined2 *)(puVar5 + 0x10) = 0;
    if (*(char *)(puVar10 + 7) == '\x03') {
      puVar5[5] = 5;
    }
    else {
      puVar5[5] = 2;
    }
    uVar15 = (undefined2)((ulong)_local_36 >> 0x10);
    puVar12 = (undefined1 *)_local_36;
    for (iVar6 = *(int *)((int)puVar11 + 1); iVar6 != 0; iVar6 = iVar6 + -1) {
      puVar2 = puVar12;
      puVar12 = puVar12 + 1;
      puVar1 = puVar11;
      puVar11 = (undefined2 *)((int)puVar11 + 1);
      *puVar2 = *(undefined1 *)puVar1;
    }
    *(undefined2 *)((undefined1 *)_local_36 + 1) = 0x12;
    if (pcVar9[1] == -1) {
      UTARI2_0002(*(int *)(puVar5 + 1) + 0x12,puVar5,uVar18);
      _local_2a = (undefined1 *)CONCAT22(uVar18,puVar5);
      DEFR10_12_JUL_83_0002
                (puVar5,uVar18,(undefined1 *)local_26,(int)((ulong)local_26 >> 0x10),
                 *(undefined2 *)(pcVar9 + 0x31),pcVar9 + 0x33,uVar14);
      local_4a = DECNFG_21_JUN_84_0239(local_52,unaff_SS,0x57,0xb0,unaff_DS,iVar8,uVar13);
      if (0x7fff < local_4a) {
        return local_4a;
      }
      uVar16 = (undefined2)((ulong)_local_2a >> 0x10);
      puVar5 = (undefined1 *)_local_2a;
      *(undefined2 *)(puVar5 + 7) = local_52[0];
      uVar15 = ((undefined2 *)local_1a)[7];
      iVar6 = iVar8;
      uVar18 = uVar13;
      UTARI2_0002(*(undefined2 *)(puVar5 + 1),puVar5,uVar16);
      uVar17 = (undefined2)((ulong)_local_36 >> 0x10);
      local_4e = FUN_001d_1025(*(undefined2 *)((undefined1 *)_local_36 + 0xc),
                               *(undefined2 *)((undefined1 *)_local_36 + 10),puVar5,uVar16,uVar15,
                               iVar6,uVar18);
    }
    else {
      uVar15 = (undefined2)((ulong)local_22 >> 0x10);
      puVar12 = (undefined1 *)local_22;
      *(undefined2 *)(puVar5 + 3) = *(undefined2 *)(puVar12 + 3);
      if (local_4c < 0x25) goto LAB_001d_16c1;
      UTARI2_0002(*(int *)((undefined1 *)_local_3a + 1) + *(int *)(puVar12 + 1),puVar12,uVar15);
      uVar18 = (undefined2)((ulong)local_26 >> 0x10);
      puVar5 = puVar12;
      UTARI2_0002(*(int *)((undefined1 *)_local_36 + 1) + *(int *)((undefined1 *)local_26 + 1),
                  (undefined1 *)local_26,uVar18);
      uVar16 = (undefined2)((ulong)local_26 >> 0x10);
      for (iVar6 = (local_4c - *(int *)((undefined1 *)local_26 + 1)) -
                   *(int *)((undefined1 *)_local_36 + 1); iVar6 != 0; iVar6 = iVar6 + -1) {
        puVar3 = puVar12;
        puVar12 = puVar12 + 1;
        puVar2 = puVar5;
        puVar5 = puVar5 + 1;
        *puVar3 = *puVar2;
      }
      DEOB01_31_OCT_83_0118
                ((undefined1 *)local_26,uVar16,(undefined1 *)local_22,(int)((ulong)local_22 >> 0x10)
                );
    }
    uVar15 = (undefined2)((ulong)local_26 >> 0x10);
    local_4a = DEFR12_12_JUL_83_0002
                         ((undefined1 *)local_26 + 8,uVar15,(undefined1 *)local_26,uVar15,iVar8,
                          uVar13);
    if ((int)local_4a < 0) {
      return local_4a;
    }
  }
LAB_001d_16c1:
  if (pcVar9[0x23] == -1) {
    uVar18 = (undefined2)((ulong)*(undefined4 *)(pcVar9 + 0xf) >> 0x10);
    uVar15 = (undefined2)*(undefined4 *)(pcVar9 + 0xf);
  }
  else {
    uVar18 = (undefined2)((ulong)*(undefined4 *)(pcVar9 + 0x13) >> 0x10);
    uVar15 = (undefined2)*(undefined4 *)(pcVar9 + 0x13);
  }
  _local_16 = CONCAT22(uVar18,uVar15);
  local_4a = FUN_001d_11db(uVar15,uVar18,local_5b._0_2_,(undefined1 *)local_26,
                           (int)((ulong)local_26 >> 0x10),iVar8,uVar13);
  if (0x7fff < local_4a) {
    if (pcVar9[0x28] == '\b') {
      SYSL_0090((undefined1 *)local_26,(int)((ulong)local_26 >> 0x10));
      return local_4a;
    }
    return local_4a;
  }
  FUN_001d_010f(pcVar9,uVar14,iVar8,uVar13);
  if (pcVar9[0x28] == '\b') {
    uVar15 = (undefined2)((ulong)local_1a >> 0x10);
    pcVar9[0x28] = *(char *)(local_3e + ((undefined2 *)local_1a)[7] * 0x1a + 0x14);
    iVar6 = iVar8;
    DEFI05_31_OCT_83_0002(iVar8,uVar13,(undefined2 *)local_1a,uVar15);
    ((undefined1 *)_local_36)[9] = 1;
    *(undefined1 **)(pcVar9 + 0x29) = (undefined1 *)local_26;
    *(int *)(pcVar9 + 0x2b) = (int)((ulong)local_26 >> 0x10);
    local_e = iVar6;
    uStack_c = uVar13;
  }
  else {
    uStack_c = (undefined2)((ulong)*(undefined4 *)(pcVar9 + 0x2d) >> 0x10);
    local_e = (int)*(undefined4 *)(pcVar9 + 0x2d);
  }
  uVar15 = (undefined2)((ulong)local_26 >> 0x10);
  puVar5 = (undefined1 *)local_26;
  UTARI2_0002(*(undefined2 *)(puVar5 + 1),puVar5,uVar15);
  local_1a = (undefined2 *)CONCAT22(uVar15,puVar5);
  uVar15 = (undefined2)((ulong)local_26 >> 0x10);
  puVar5 = (undefined1 *)local_26;
  UTARI2_0002(*(undefined2 *)(puVar5 + 1),puVar5,uVar15);
  pcVar9[0x28] = *(char *)((uint)(byte)pcVar9[0x28] + (local_5b._0_2_ & 0xff) * 8 + 0x18);
  local_36 = puVar5;
  uStack_34 = uVar15;
  iVar6 = SYSL_0087(0,*(int *)(local_e + 1) + 0xc,0,&local_1e,unaff_SS);
  if (iVar6 == 2) {
    uVar15 = (undefined2)((ulong)local_1e >> 0x10);
    local_12 = local_1e;
    *(int *)(local_36 + 0xe) = (int)local_1e;
    *(undefined2 *)(local_36 + 0x10) = uVar15;
    local_4a = DEOB12_31_DEC_84_0e3e
                         ((int)_local_16,(int)((ulong)_local_16 >> 0x10),local_5b._0_2_,
                          (int)local_1e,uVar15,local_e,uStack_c,(undefined1 *)local_26,
                          (int)((ulong)local_26 >> 0x10));
    if ((int)local_4a < 0) {
      return local_4a;
    }
    local_4a = FUN_001d_0002(pcVar9,uVar14,iVar8,uVar13);
    if (-1 < (int)local_4a) {
      iVar6 = (int)((ulong)*(undefined4 *)(pcVar9 + 0x2d) >> 0x10);
      iVar8 = (int)*(undefined4 *)(pcVar9 + 0x2d);
      if ((iVar6 != 0 || iVar8 != 0) && (iVar8 = SYSL_0090(iVar8,iVar6), iVar8 != 2)) {
        return 0xfeca;
      }
      *(int *)(pcVar9 + 0x2d) = (int)local_12;
      *(int *)(pcVar9 + 0x2f) = (int)((ulong)local_12 >> 0x10);
      puVar5 = (undefined1 *)local_1a;
      uVar13 = (undefined2)((ulong)local_1a >> 0x10);
      if (pcVar9[0x23] == '\0') {
        *(undefined2 *)(pcVar9 + 0x17) = *(undefined2 *)(puVar5 + 10);
        iVar8 = *(int *)(puVar5 + 0xc);
      }
      else {
        if (*param_1 != -1) {
          return 2;
        }
        *(int *)(pcVar9 + 0x17) = (*(int *)(puVar5 + 10) - *local_42) + *local_46;
        iVar8 = (*(int *)(puVar5 + 0xc) - ((int *)local_42)[1]) + ((int *)local_46)[1];
      }
      *(int *)(pcVar9 + 0x19) = iVar8;
      return 2;
    }
    return local_4a;
  }
  return 0xfe87;
}


// ---- FUN_001d_18d8 @ 001d:18d8

uint FUN_001d_18d8(undefined4 param_1,undefined1 *param_2)

{
  int *piVar1;
  undefined2 *puVar2;
  undefined2 *puVar3;
  undefined1 *puVar4;
  undefined1 *puVar5;
  undefined4 uVar6;
  uint uVar7;
  byte extraout_AH;
  undefined2 uVar8;
  undefined1 *puVar9;
  uint uVar10;
  int iVar11;
  int iVar12;
  undefined1 *puVar13;
  int iVar14;
  undefined1 *puVar15;
  undefined2 *puVar16;
  char *pcVar17;
  undefined2 *puVar18;
  undefined2 uVar19;
  undefined2 uVar20;
  undefined2 uVar21;
  undefined2 uVar22;
  undefined2 uVar23;
  int iVar24;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  int local_4c;
  uint local_4a [2];
  uint local_46;
  uint local_44;
  undefined1 *local_42;
  undefined2 uStack_40;
  undefined2 *local_3e;
  undefined1 local_3a [4];
  undefined1 *local_36;
  undefined2 uStack_34;
  undefined2 *local_32;
  undefined2 uStack_30;
  undefined2 *local_2e;
  undefined2 local_2c;
  undefined1 *local_2a;
  undefined2 uStack_28;
  undefined2 *local_26;
  undefined2 uStack_24;
  undefined1 *local_22;
  undefined2 uStack_20;
  undefined2 *local_1e;
  undefined2 uStack_1c;
  undefined1 local_1a [4];
  undefined1 *local_16;
  undefined4 local_12;
  undefined4 local_e;
  undefined2 *local_a;
  char *local_6;
  
  uVar19 = (undefined2)((ulong)param_1 >> 0x10);
  iVar12 = (int)param_1;
  if ((*(char *)(iVar12 + 1) == '\0') && (*(char *)(iVar12 + 2) == '\0')) {
    return 0xfed6;
  }
  uVar20 = (undefined2)((ulong)param_2 >> 0x10);
  puVar13 = (undefined1 *)param_2;
  _local_36 = (undefined1 *)CONCAT22(uVar20,puVar13 + 0x9c);
  local_e = *(undefined4 *)(puVar13 + 0x74);
  FUN_001d_010f(iVar12,uVar19,puVar13,uVar20);
  if (*(char *)(iVar12 + 0x24) == -1) {
    uVar7 = DEDLTE_01_JUN_84_16a1
                      ((int)*(undefined4 *)(iVar12 + 0xb),
                       (int)((ulong)*(undefined4 *)(iVar12 + 0xb) >> 0x10),
                       (int)*(undefined4 *)(iVar12 + 7),
                       (int)((ulong)*(undefined4 *)(iVar12 + 7) >> 0x10),puVar13,uVar20);
    return uVar7;
  }
  uStack_1c = (undefined2)((ulong)*(undefined4 *)(iVar12 + 3) >> 0x10);
  local_1e = (undefined2 *)(undefined2 *)*(undefined4 *)(iVar12 + 3);
  local_6 = *(char **)(puVar13 + 2);
  if (8 < *(byte *)(iVar12 + 0x28)) {
    return 0xfe61;
  }
  if (*(byte *)(iVar12 + 0x28) < 8) {
    local_12 = (undefined2 *)*(undefined4 *)(iVar12 + 0x29);
    uVar21 = (undefined2)((ulong)local_12 >> 0x10);
    local_44 = (((undefined2 *)local_12)[3] - *(int *)((int)(undefined2 *)local_12 + 1)) - 2;
  }
  else {
    local_12 = (undefined2 *)*(undefined4 *)(iVar12 + 7);
    uVar21 = (undefined2)((ulong)local_12 >> 0x10);
    puVar16 = (undefined2 *)local_12;
    if (*(char *)(iVar12 + 2) == -1) {
      iVar24 = puVar16[3] - *(int *)((int)puVar16 + 1);
      iVar11 = DEFR07_31_OCT_83_0002(puVar16,uVar21);
      local_44 = iVar24 - iVar11;
    }
    else {
      local_44 = 0x10;
    }
    uVar21 = uStack_1c;
    if (*local_6 == -1) {
      if (*(char *)(iVar12 + 2) == '\0') {
        iVar11 = DEOB08_12_JUL_83_0002(*(undefined2 *)(iVar12 + 0x31));
        local_44 = local_44 + iVar11;
        uVar7 = DECNFG_21_JUN_84_0239(local_4a,unaff_SS,0x57,0xbf,unaff_DS,puVar13,uVar20);
        if (0x7fff < uVar7) {
          return uVar7;
        }
        local_4a[0] = local_4a[0] & 0xbfff;
        local_46 = FUN_001d_1025(0,0,0,0,local_1e[7],puVar13,uVar20);
        local_44 = local_44 + local_46;
      }
    }
    else {
      puVar16 = local_1e;
      if ((*(char *)(iVar12 + 1) == -1) && (((char *)local_6)[0x29] != '\0')) {
        DSHPTR_22_MAY_84_0002
                  (local_1e[7],(int)*(undefined4 *)(puVar13 + 0x88),
                   (int)((ulong)*(undefined4 *)(puVar13 + 0x88) >> 0x10),
                   (int)*(undefined4 *)(puVar13 + 0x74),
                   (int)((ulong)*(undefined4 *)(puVar13 + 0x74) >> 0x10));
      }
      else {
        UTARI2_0002(0xe,local_1e,uStack_1c);
      }
      _local_26 = (undefined2 *)CONCAT22(uVar21,puVar16);
      if (*(char *)(iVar12 + 2) == '\0') {
        local_44 = *(int *)((int)puVar16 + 1) + 0xe;
      }
    }
  }
  if (((local_12._2_2_ | (uint)(undefined2 *)local_12) == 0) || (*(char *)(iVar12 + 1) == -1)) {
    local_4c = DEFR06_12_JUL_83_0002
                         (CONCAT11((char)((local_12._2_2_ | (uint)(undefined2 *)local_12) >> 8),2),
                          puVar13,uVar20);
    if (local_4c == 0) {
      return 0xfebc;
    }
  }
  else {
    local_4c = *(int *)((int)(undefined2 *)local_12 + 3);
  }
  uVar7 = DEFR04_16_APR_84_06cf
                    (local_4c,&local_16,unaff_SS,local_1a,unaff_SS,local_44,puVar13,uVar20);
  if ((int)uVar7 < 2) {
    FUN_001d_0fd5(iVar12,uVar19,puVar13,uVar20);
    return uVar7;
  }
  puVar9 = (undefined1 *)local_16;
  uVar21 = (undefined2)((ulong)local_16 >> 0x10);
  if (*(byte *)(iVar12 + 0x28) < 8) {
    uVar7 = local_1e[7];
    *local_16 = *(undefined1 *)local_12;
    uVar8 = (undefined2)((ulong)local_12 >> 0x10);
    puVar18 = (undefined2 *)local_12;
    puVar9[5] = *(undefined1 *)((int)puVar18 + 5);
    *(undefined2 *)(puVar9 + 8) = puVar18[4];
    *(undefined2 *)(puVar9 + 10) = puVar18[5];
    *(undefined2 *)(puVar9 + 0xc) = puVar18[6];
    *(undefined2 *)(puVar9 + 0xe) = puVar18[7];
    *(undefined2 *)(puVar9 + 0x10) = puVar18[8];
    UTARI2_0002(*(undefined2 *)(puVar9 + 1),puVar9,uVar21);
    uVar8 = (undefined2)((ulong)local_12 >> 0x10);
    puVar16 = (undefined2 *)local_12;
    local_1e = puVar18;
    uStack_1c = uVar21;
    UTARI2_0002(*(undefined2 *)((int)puVar16 + 1),puVar16,uVar8);
    puVar18 = local_1e;
    for (iVar11 = 0x10; iVar11 != 0; iVar11 = iVar11 + -1) {
      puVar3 = puVar18;
      puVar18 = (undefined2 *)((int)puVar18 + 1);
      puVar2 = puVar16;
      puVar16 = (undefined2 *)((int)puVar16 + 1);
      *(undefined1 *)puVar3 = *(undefined1 *)puVar2;
    }
    *(undefined2 *)((int)local_1e + 1) = 0x10;
    *(undefined1 *)((int)local_1e + 9) = 3;
    uVar21 = (undefined2)((ulong)local_12 >> 0x10);
    puVar16 = (undefined2 *)local_12;
    uVar10 = *(int *)((int)puVar16 + 1) + 0x12;
    if (uVar10 < (uint)puVar16[3]) {
      UTARI2_0002(uVar10,puVar16,uVar21);
      uVar8 = (undefined2)((ulong)local_12 >> 0x10);
      puVar18 = puVar16;
      UTARI2_0002(*(int *)((int)(undefined2 *)local_12 + 1) + 0x10,(undefined1 *)local_16,
                  (int)((ulong)local_16 >> 0x10));
      uVar22 = (undefined2)((ulong)local_12 >> 0x10);
      for (iVar11 = (((undefined2 *)local_12)[3] - *(int *)((int)(undefined2 *)local_12 + 1)) +
                    -0x12; iVar11 != 0; iVar11 = iVar11 + -1) {
        puVar3 = puVar16;
        puVar16 = (undefined2 *)((int)puVar16 + 1);
        puVar2 = puVar18;
        puVar18 = (undefined2 *)((int)puVar18 + 1);
        *(undefined1 *)puVar3 = *(undefined1 *)puVar2;
      }
    }
    uVar21 = (undefined2)((ulong)local_e >> 0x10);
    uVar10 = DEOB12_31_DEC_84_105a
                       (*(undefined2 *)(iVar12 + 0x28),local_1e + 7,uStack_1c,
                        *(undefined1 *)((int)local_e + uVar7 * 0x1a + 4),
                        (int)local_e + uVar7 * 0x1a + 5,uVar21,puVar13,uVar20);
    if (uVar10 == 0xfefe) {
      iVar24 = uVar7 * 0x1a;
      uVar21 = (undefined2)((ulong)local_e >> 0x10);
      iVar14 = (int)local_e;
      iVar11 = *(int *)(iVar14 + iVar24 + 0x18);
      uVar10 = DECLIB_27_DEC_84_021c
                         (local_3a,unaff_SS,iVar11,local_1e + 7,uStack_1c,
                          *(undefined2 *)(iVar14 + iVar24 + 4),iVar14 + iVar24 + 5,uVar21,puVar13,
                          uVar20);
      if (0x7fff < uVar10) {
        return uVar10;
      }
      *(undefined1 *)((int)local_e + local_1e[7] * 0x1a + 0x14) = *(undefined1 *)(iVar12 + 0x28);
      local_3e = (undefined2 *)*(undefined4 *)(iVar12 + 0x2d);
      uVar21 = (undefined2)((ulong)local_3e >> 0x10);
      puVar16 = (undefined2 *)local_3e;
      puVar9 = local_3a._0_2_;
      for (iVar24 = *(int *)((int)puVar16 + 1); iVar24 != 0; iVar24 = iVar24 + -1) {
        puVar4 = puVar9;
        puVar9 = puVar9 + 1;
        puVar2 = puVar16;
        puVar16 = (undefined2 *)((int)puVar16 + 1);
        *puVar4 = *(undefined1 *)puVar2;
      }
      puVar9 = puVar13;
      DECT01_14_JUL_83_0002(uVar7,puVar13,uVar20);
      _local_42 = (undefined1 *)CONCAT22(uVar20,puVar9);
      uVar21 = (undefined2)((ulong)local_3e >> 0x10);
      puVar16 = (undefined2 *)local_3e;
      UTARI2_0002(*(undefined2 *)((int)puVar16 + 1),local_3a._0_2_,local_3a._2_2_);
      _local_32 = (undefined2 *)CONCAT22(uVar21,puVar16);
      puVar9 = (undefined1 *)_local_42;
      for (iVar11 = iVar11 - *(int *)((int)(undefined2 *)local_3e + 1); iVar11 != 0;
          iVar11 = iVar11 + -1) {
        puVar2 = puVar16;
        puVar16 = (undefined2 *)((int)puVar16 + 1);
        puVar4 = puVar9;
        puVar9 = puVar9 + 1;
        *(undefined1 *)puVar2 = *puVar4;
      }
      uVar10 = DEOB12_31_DEC_84_1111
                         (*(undefined2 *)(iVar12 + 0x28),
                          *(undefined2 *)((int)local_e + uVar7 * 0x1a + 0x14),(uint)extraout_AH << 8
                          ,local_1e[7],puVar13,uVar20);
      if (0x7fff < uVar10) {
        return uVar10;
      }
    }
    if ((*(char *)(iVar12 + 2) == -1) && (uVar10 = uVar7, local_1e[7] != uVar7)) {
      uVar10 = uVar7 * 0x1a;
      piVar1 = (int *)((int)local_e + uVar10 + 0x16);
      *piVar1 = *piVar1 + -1;
    }
  }
  else {
    *local_16 = 4;
    puVar9[5] = 2;
    *(undefined2 *)(puVar9 + 8) = local_1e[5];
    *(undefined2 *)(puVar9 + 10) = local_1e[6];
    *(undefined2 *)(puVar9 + 0x10) = 0;
    uVar8 = DEOB04_12_JUL_83_0002(0,local_1e,uStack_1c);
    uVar21 = uStack_1c;
    *(undefined2 *)((int)local_1e + 7) = uVar8;
    if ((*local_6 == -1) || ((*(char *)(iVar12 + 1) == -1 && (((char *)local_6)[0x29] != '\0')))) {
      puVar16 = local_1e;
      DECT01_14_JUL_83_0002(local_1e[7],puVar13,uVar20);
      _local_32 = (undefined2 *)CONCAT22(uVar21,puVar16);
      uVar8 = (undefined2)((ulong)local_16 >> 0x10);
      *(undefined2 *)((undefined1 *)local_16 + 0xc) = *puVar16;
      *(undefined2 *)((undefined1 *)local_16 + 0xe) = puVar16[1];
      if (puVar16[2] != 0) {
        UTARI2_0002(0xc,puVar16,uVar21);
        local_2c = uVar21;
        local_2e = puVar16;
        if (*(char *)(puVar16 + 7) == '\x03') {
          ((undefined1 *)local_16)[5] = 5;
        }
      }
    }
    else {
      uVar21 = (undefined2)((ulong)local_16 >> 0x10);
      *(undefined2 *)((undefined1 *)local_16 + 0xc) = *(undefined2 *)(iVar12 + 0x1d);
      *(undefined2 *)((undefined1 *)local_16 + 0xe) = *(undefined2 *)(iVar12 + 0x1b);
    }
    uVar21 = (undefined2)((ulong)local_16 >> 0x10);
    puVar9 = (undefined1 *)local_16;
    UTARI2_0002(*(undefined2 *)(puVar9 + 1),puVar9,uVar21);
    puVar16 = local_1e;
    for (iVar11 = *(int *)((int)local_1e + 1); iVar11 != 0; iVar11 = iVar11 + -1) {
      puVar4 = puVar9;
      puVar9 = puVar9 + 1;
      puVar2 = puVar16;
      puVar16 = (undefined2 *)((int)puVar16 + 1);
      *puVar4 = *(undefined1 *)puVar2;
    }
    puVar9 = (undefined1 *)local_16;
    uVar21 = (undefined2)((ulong)local_16 >> 0x10);
    if (*local_6 == -1) {
      uVar10 = local_12._2_2_ | (uint)(undefined2 *)local_12;
      if (uVar10 == 0) {
        UTARI2_0002(*(int *)(puVar9 + 1) + 0x10,puVar9,uVar21);
        _local_22 = (undefined1 *)CONCAT22(uVar21,puVar9);
        DEFR10_12_JUL_83_0002
                  (puVar9,uVar21,(undefined1 *)local_16,(int)((ulong)local_16 >> 0x10),
                   *(undefined2 *)(iVar12 + 0x31),iVar12 + 0x33,uVar19);
        uVar22 = (undefined2)((ulong)_local_22 >> 0x10);
        puVar15 = (undefined1 *)_local_22;
        *(uint *)(puVar15 + 7) = local_4a[0];
        uVar21 = local_1e[7];
        puVar9 = puVar13;
        uVar8 = uVar20;
        UTARI2_0002(*(undefined2 *)(puVar15 + 1),puVar15,uVar22);
        uVar10 = FUN_001d_1025(local_1e[6],local_1e[5],puVar15,uVar22,uVar21,puVar9,uVar8);
        local_46 = uVar10;
      }
      if ((*(char *)(iVar12 + 2) != -1) || (uVar10 = 0, local_44 < 0x11)) goto LAB_001d_200e;
      uVar22 = (undefined2)((ulong)local_16 >> 0x10);
      puVar15 = (undefined1 *)local_16;
      UTARI2_0002(*(int *)(puVar15 + 1) + 0x10,(int)*(undefined4 *)(iVar12 + 7),
                  (int)((ulong)*(undefined4 *)(iVar12 + 7) >> 0x10));
      uVar21 = uStack_1c;
      uVar8 = (undefined2)((ulong)local_16 >> 0x10);
      puVar9 = puVar15;
      uVar10 = UTARI2_0002(*(int *)((undefined1 *)local_16 + 1) + *(int *)((int)local_1e + 1),
                           (undefined1 *)local_16,uVar8);
      iVar11 = local_44 - *(int *)((int)local_1e + 1);
    }
    else {
      puVar9[5] = 6;
      if (*(char *)(iVar12 + 2) == -1) {
        *(undefined2 *)(puVar9 + 0xc) = ((undefined2 *)local_12)[6];
        *(undefined2 *)(puVar9 + 0xe) = ((undefined2 *)local_12)[7];
      }
      UTARI2_0002(*(undefined2 *)(puVar9 + 1),puVar9,uVar21);
      _local_2a = (undefined1 *)CONCAT22(uVar21,puVar9);
      UTARI2_0002(0xe,puVar9,uVar21);
      uVar8 = (undefined2)((ulong)_local_26 >> 0x10);
      puVar18 = (undefined2 *)_local_26;
      puVar16 = puVar18;
      for (iVar11 = *(int *)((int)puVar18 + 1); iVar11 != 0; iVar11 = iVar11 + -1) {
        puVar4 = puVar9;
        puVar9 = puVar9 + 1;
        puVar2 = puVar16;
        puVar16 = (undefined2 *)((int)puVar16 + 1);
        *puVar4 = *(undefined1 *)puVar2;
      }
      uVar21 = (undefined2)((ulong)_local_2a >> 0x10);
      ((undefined1 *)_local_2a)[9] = 0;
      uVar10 = *(int *)((int)puVar18 + 1) + 0xe;
      *(uint *)((undefined1 *)_local_2a + 1) = uVar10;
      if ((*(char *)(iVar12 + 2) != -1) || (local_44 <= uVar10)) goto LAB_001d_200e;
      uVar22 = (undefined2)((ulong)local_16 >> 0x10);
      puVar15 = (undefined1 *)local_16;
      UTARI2_0002(uVar10 + *(int *)(puVar15 + 1),(int)*(undefined4 *)(iVar12 + 7),
                  (int)((ulong)*(undefined4 *)(iVar12 + 7) >> 0x10));
      uVar21 = (undefined2)((ulong)local_16 >> 0x10);
      puVar9 = puVar15;
      uVar10 = UTARI2_0002(*(int *)((undefined1 *)_local_2a + 1) +
                           *(int *)((undefined1 *)local_16 + 1),(undefined1 *)local_16,uVar21);
      iVar11 = local_44 - *(int *)((undefined1 *)_local_2a + 1);
    }
    for (; iVar11 != 0; iVar11 = iVar11 + -1) {
      puVar5 = puVar15;
      puVar15 = puVar15 + 1;
      puVar4 = puVar9;
      puVar9 = puVar9 + 1;
      *puVar5 = *puVar4;
    }
  }
LAB_001d_200e:
  if (((*local_6 == -1) && (*(char *)(iVar12 + 0x25) == '\0')) &&
     (iVar11 = DEDLTE_01_JUN_84_138c
                         (uVar10 & 0xff00,(undefined1 *)local_16,(int)((ulong)local_16 >> 0x10),
                          (int)*(undefined4 *)(iVar12 + 0xb),
                          (int)((ulong)*(undefined4 *)(iVar12 + 0xb) >> 0x10),
                          (int)*(undefined4 *)(iVar12 + 7),
                          (int)((ulong)*(undefined4 *)(iVar12 + 7) >> 0x10),puVar13,uVar20),
     iVar11 < 2)) {
    *(undefined2 *)((undefined1 *)_local_36 + 8) = 0;
    FUN_001d_0fd5(iVar12,uVar19,puVar13,uVar20);
    DEFR05_27_MAR_84_00cb
              ((undefined1 *)local_16,(int)((ulong)local_16 >> 0x10),local_1a._0_2_,local_1a._2_2_,
               puVar13,uVar20);
    uVar7 = 0xfed5;
  }
  else {
    local_a = *(undefined2 **)(puVar13 + 0x9c);
    uVar21 = (undefined2)((ulong)local_a >> 0x10);
    puVar16 = (undefined2 *)local_a;
    if (*(char *)(iVar12 + 2) == -1) {
      uVar22 = (undefined2)((ulong)*(undefined4 *)(iVar12 + 7) >> 0x10);
      uVar8 = (undefined2)*(undefined4 *)(iVar12 + 7);
      *local_a = uVar8;
      puVar16[1] = uVar22;
      uVar6 = *(undefined4 *)(iVar12 + 0xb);
      puVar16[2] = (int)uVar6;
      puVar16[3] = (int)((ulong)uVar6 >> 0x10);
      if ((*local_6 == -1) && (*(char *)(iVar12 + 0x28) == '\b')) {
        DEOB01_31_OCT_83_0118((undefined1 *)local_16,(int)((ulong)local_16 >> 0x10),uVar8,uVar22);
        uVar21 = (undefined2)((ulong)local_16 >> 0x10);
        uVar7 = DEFR12_12_JUL_83_0002
                          ((undefined1 *)local_16 + 8,uVar21,(undefined1 *)local_16,uVar21,puVar13,
                           uVar20);
        if (0x7fff < uVar7) {
          return uVar7;
        }
      }
    }
    else {
      *local_a = 0;
      puVar16[1] = 0;
      puVar16[2] = 0;
      puVar16[3] = 0;
    }
    uVar21 = (undefined2)((ulong)local_16 >> 0x10);
    puVar9 = (undefined1 *)local_16;
    uVar7 = DEHK06_17_FEB_84_004e
                      (*(undefined2 *)(puVar9 + 0xe),*(undefined2 *)(puVar9 + 0xc),
                       *(undefined2 *)(puVar9 + 10),*(undefined2 *)(puVar9 + 8),puVar13,uVar20);
    uVar21 = local_1a._0_2_;
    uVar8 = local_1a._2_2_;
    puVar9 = (undefined1 *)local_16;
    uVar22 = (undefined2)((ulong)local_16 >> 0x10);
    if (uVar7 < 0x8000) {
      uVar23 = (undefined2)((ulong)local_a >> 0x10);
      puVar16 = (undefined2 *)local_a;
      puVar16[4] = puVar9;
      puVar16[5] = uVar22;
      puVar16[6] = uVar21;
      puVar16[7] = uVar8;
      uVar23 = (undefined2)((ulong)local_6 >> 0x10);
      pcVar17 = (char *)local_6;
      *(undefined1 **)(pcVar17 + 0x32) = puVar9;
      *(undefined2 *)(pcVar17 + 0x34) = uVar22;
      *(undefined2 *)(pcVar17 + 0x36) = uVar21;
      *(undefined2 *)(pcVar17 + 0x38) = uVar8;
      local_e = *(undefined4 *)(puVar13 + 0x74);
      if (*local_6 == -1) {
        uVar7 = DEDLTE_01_JUN_84_0e00(3,puVar9,uVar22,puVar13,uVar20);
        if ((int)uVar7 < 0) {
          return uVar7;
        }
        uVar7 = DEDLTE_01_JUN_84_0e00
                          (4,(undefined1 *)local_16,(int)((ulong)local_16 >> 0x10),puVar13,uVar20);
        if (0x7fff < uVar7) {
          return uVar7;
        }
      }
      else {
        DEDR12_21_DEC_83_0002(0,puVar9,uVar22,puVar13,uVar20);
        DEDR12_21_DEC_83_0002
                  (0xfffe,(undefined1 *)local_16,(int)((ulong)local_16 >> 0x10),puVar13,uVar20);
      }
      if ((*(char *)((int)local_1e + 9) == '\x03') && (*(char *)(iVar12 + 1) == -1)) {
        piVar1 = (int *)((int)local_e + local_1e[7] * 0x1a + 0x16);
        *piVar1 = *piVar1 + 1;
      }
      iVar24 = (int)((ulong)*(undefined4 *)(iVar12 + 0x29) >> 0x10);
      iVar11 = (int)*(undefined4 *)(iVar12 + 0x29);
      if ((iVar24 == 0 && iVar11 == 0) || (iVar11 = SYSL_0090(iVar11,iVar24), iVar11 == 2)) {
        iVar11 = (int)((ulong)*(undefined4 *)(iVar12 + 0x2d) >> 0x10);
        iVar12 = (int)*(undefined4 *)(iVar12 + 0x2d);
        if ((iVar11 == 0 && iVar12 == 0) || (iVar12 = SYSL_0090(iVar12,iVar11), iVar12 == 2)) {
          return 2;
        }
      }
      uVar7 = 0xfeca;
    }
    else {
      DEFR05_27_MAR_84_00cb(puVar9,uVar22,uVar21,uVar8,puVar13,uVar20);
    }
  }
  return uVar7;
}


// ---- DECOMP_06_FEB_85_225f @ 001d:225f

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __stdcall16far DECOMP_06_FEB_85_225f(undefined4 param_1)

{
  undefined1 *puVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined1 uVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  undefined1 *puVar8;
  undefined2 uVar9;
  undefined2 unaff_SS;
  undefined1 local_6d;
  undefined1 local_6c;
  undefined1 local_6b;
  undefined1 *local_6a;
  undefined2 local_68;
  undefined2 local_66;
  undefined2 local_64;
  undefined2 local_62;
  undefined2 local_60;
  undefined2 *local_5e;
  undefined2 local_5c;
  undefined2 *local_5a;
  undefined2 local_58;
  undefined1 local_4a;
  undefined1 local_49;
  undefined1 local_48;
  undefined2 local_44;
  undefined2 local_42;
  undefined2 local_40;
  undefined2 local_3e;
  undefined2 local_3c;
  uint local_22;
  undefined1 *local_20;
  undefined2 local_1e;
  int local_1c;
  undefined2 uStack_1a;
  undefined4 local_18;
  undefined4 local_14;
  undefined4 local_10;
  undefined1 *local_c;
  undefined4 local_8;
  
  puVar8 = &local_6d;
  for (iVar6 = 0x4b; iVar6 != 0; iVar6 = iVar6 + -1) {
    puVar1 = puVar8;
    puVar8 = puVar8 + 1;
    *puVar1 = 0;
  }
  uVar9 = (undefined2)((ulong)param_1 >> 0x10);
  iVar6 = (int)param_1;
  local_c = (undefined1 *)*(undefined4 *)(iVar6 + 0x38);
  local_22 = DECNFG_21_JUN_84_0239
                       ((undefined1 *)local_c + 7,(int)((ulong)local_c >> 0x10),0x57,0xce,
                        _UNK_001d_0000,iVar6,uVar9);
  if (0x7fff < local_22) {
    DEHK07_31_OCT_83_0002(local_22,iVar6,uVar9);
    return;
  }
  local_8 = *(undefined4 *)(iVar6 + 2);
  local_5c = (undefined2)((ulong)local_8 >> 0x10);
  iVar5 = (int)local_8;
  local_18 = (undefined2 *)CONCAT22(local_5c,(undefined2 *)(iVar5 + 0x14));
  local_5e = (undefined2 *)(iVar5 + 0x1c);
  local_14 = (undefined2 *)CONCAT22(local_5c,local_5e);
  local_5a = (undefined2 *)(iVar5 + 0x18);
  local_10 = (undefined2 *)CONCAT22(local_5c,local_5a);
  _local_1c = CONCAT22(uVar9,iVar6 + 0x9c);
  local_1e = (undefined2)((ulong)*(undefined4 *)(iVar6 + 0x9c) >> 0x10);
  local_20 = (undefined1 *)(undefined1 *)*(undefined4 *)(iVar6 + 0x9c);
  puVar8 = local_20;
  for (iVar7 = 0x10; iVar7 != 0; iVar7 = iVar7 + -1) {
    puVar1 = puVar8;
    puVar8 = puVar8 + 1;
    *puVar1 = 0;
  }
  *(undefined2 *)(iVar6 + 0xa4) = 1;
  uVar2 = *local_18;
  *local_14 = uVar2;
  uVar3 = *(undefined2 *)(iVar5 + 0x16);
  *(undefined2 *)(iVar5 + 0x1e) = uVar3;
  local_6d = 0;
  local_6c = 0;
  local_6b = 0;
  local_68 = (undefined2)((ulong)local_c >> 0x10);
  local_6a = (undefined1 *)local_c;
  local_66 = 0;
  local_64 = 0;
  local_62 = 0;
  local_60 = 0;
  local_49 = 0;
  local_48 = 0;
  local_3c = 0;
  local_44 = 0;
  local_42 = 0;
  local_40 = 0;
  local_3e = 0;
  local_4a = 0xff;
  *local_c = 1;
  *(undefined2 *)(local_6a + 1) = 0x10;
  local_6a[3] = 1;
  local_6a[4] = 0;
  *(undefined2 *)(local_6a + 5) = 4;
  local_6a[9] = 3;
  *(undefined2 *)(local_6a + 10) = uVar2;
  *(undefined2 *)(local_6a + 0xc) = uVar3;
  *local_14 = uVar2;
  *local_10 = uVar2;
  *(undefined2 *)(iVar5 + 0x1e) = uVar3;
  *(undefined2 *)(iVar5 + 0x1a) = uVar3;
  local_58 = local_5c;
  DEPRMP_09_MAY_84_03e0(1,1,iVar6,uVar9);
  do {
    uVar4 = DEINPT_08_MAY_84_0a1c(iVar6,uVar9);
                    /* WARNING: Switch is manually overridden */
    switch(uVar4) {
    case 0:
      local_22 = FUN_001d_048b(&local_6d,unaff_SS,iVar6,uVar9);
      break;
    case 1:
      local_22 = FUN_001d_0550(&local_6d,unaff_SS,iVar6,uVar9);
      break;
    case 2:
      local_22 = FUN_001d_0caa(&local_6d,unaff_SS,iVar6,uVar9);
      break;
    case 3:
      local_22 = FUN_001d_08fe(&local_6d,unaff_SS,iVar6,uVar9);
      break;
    default:
      local_22 = 0xfef9;
      break;
    case 6:
      local_22 = FUN_001d_18d8(&local_6d,unaff_SS,iVar6,uVar9);
      if (local_22 == 2) {
        return;
      }
      break;
    case 7:
      FUN_001d_0fd5(&local_6d,unaff_SS,iVar6,uVar9);
      return;
    case 9:
      local_22 = FUN_001d_1252(&local_6d,unaff_SS,iVar6,uVar9);
    }
    if ((int)local_22 < 2) {
      DEHK07_31_OCT_83_0002(local_22,iVar6,uVar9);
    }
  } while( true );
}


