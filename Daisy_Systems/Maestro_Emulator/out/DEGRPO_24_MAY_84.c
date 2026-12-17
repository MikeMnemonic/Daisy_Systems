// ---- FUN_003b_0002 @ 003b:0002

uint FUN_003b_0002(char param_1,char *param_2,undefined4 param_3)

{
  uint uVar1;
  undefined2 uVar2;
  char *pcVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  undefined1 local_18 [6];
  undefined2 local_12;
  undefined2 local_10;
  undefined4 local_e;
  undefined2 local_8;
  undefined4 *local_6;
  
  if (*param_2 != param_1) {
    uVar4 = (undefined2)((ulong)param_3 >> 0x10);
    uVar2 = (undefined2)param_3;
    uVar5 = (undefined2)((ulong)param_2 >> 0x10);
    pcVar3 = (char *)param_2;
    DEGRPU_11_APR_84_034a(pcVar3,uVar5,uVar2,uVar4);
    uVar1 = DEGRPU_11_APR_84_07d6
                      ((int)*(undefined4 *)(pcVar3 + 0x4a),
                       (int)((ulong)*(undefined4 *)(pcVar3 + 0x4a) >> 0x10),uVar2,uVar4);
    if (0x7fff < uVar1) {
      return uVar1;
    }
    if (*param_2 == '\x01') {
      if (param_1 == '\x02') {
        DEGRPU_11_APR_84_042a(1,pcVar3,uVar5,uVar2,uVar4);
        DEGRPU_11_APR_84_042a(0,pcVar3,uVar5,uVar2,uVar4);
      }
      else {
        DEGRPU_11_APR_84_00dd
                  (0,(int)*(undefined4 *)(pcVar3 + 0x46),
                   (int)((ulong)*(undefined4 *)(pcVar3 + 0x46) >> 0x10));
      }
    }
    if (*param_2 == '\x02') {
      DEGRPU_11_APR_84_060e(0,0,pcVar3,uVar5,uVar2,uVar4);
    }
    if ((*param_2 == '\x03') && (param_1 == '\x02')) {
      DEGRPU_11_APR_84_042a(0,pcVar3,uVar5,uVar2,uVar4);
    }
    *param_2 = param_1;
    if (param_1 != '\x01') {
      local_8 = *(undefined2 *)(pcVar3 + 0x14);
      if (param_1 == '\x02') {
        local_8 = *(undefined2 *)(pcVar3 + 0x16);
      }
      if ((pcVar3[5] & 1U) == 0) {
        DEGRPU_11_APR_84_0a02(local_8,pcVar3,uVar5,uVar2,uVar4);
        DESCR1_06_MAR_84_00e2(local_18,unaff_SS,uVar2,uVar4);
        local_12 = *(undefined2 *)(pcVar3 + 0x26);
        local_10 = *(undefined2 *)(pcVar3 + 0x28);
        uVar1 = DESCR1_06_MAR_84_022b(local_18,unaff_SS,uVar2,uVar4);
      }
      else {
        uVar1 = FUN_003b_078a(pcVar3,uVar5,uVar2,uVar4);
      }
      local_6 = *(undefined4 **)(pcVar3 + 0x4a);
      DEFR14_24_APR_84_0060
                (0x4000,*(undefined2 *)((undefined4 *)local_6 + 2),(int)*local_6,
                 (int)((ulong)*local_6 >> 0x10));
      local_e = (char *)CONCAT22(uVar5,pcVar3 + 0x2e);
      if ((int)uVar1 < 0) {
        return uVar1;
      }
      DEFR02_11_MAR_84_0062
                (*(undefined2 *)(pcVar3 + 0x30),*(undefined2 *)local_e,
                 *(undefined2 *)((undefined4 *)local_6 + 2),(int)*local_6,
                 (int)((ulong)*local_6 >> 0x10));
      uVar1 = DEGRPU_11_APR_84_03b1(pcVar3,uVar5,uVar2,uVar4);
      return uVar1;
    }
  }
  return 2;
}


// ---- FUN_003b_01dc @ 003b:01dc

void FUN_003b_01dc(char *param_1,undefined4 param_2)

{
  undefined2 uVar1;
  undefined2 uVar2;
  
  uVar1 = (undefined2)((ulong)param_2 >> 0x10);
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  if (*param_1 != '\x02') {
    DEGRPU_11_APR_84_042a(0,(char *)param_1,uVar2,(int)param_2,uVar1);
  }
  FUN_003b_0002(2,(char *)param_1,uVar2,(int)param_2,uVar1);
  return;
}


// ---- FUN_003b_0218 @ 003b:0218

void FUN_003b_0218(undefined4 param_1,undefined4 param_2)

{
  undefined1 extraout_AH;
  undefined2 uVar1;
  undefined2 uVar2;
  
  uVar1 = (undefined2)((ulong)param_2 >> 0x10);
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  DEGRPU_11_APR_84_0002((int)param_1,uVar2,(int)param_2,uVar1);
  FUN_003b_0002(CONCAT11(extraout_AH,3),(int)param_1,uVar2,(int)param_2,uVar1);
  return;
}


// ---- FUN_003b_0247 @ 003b:0247

undefined2 FUN_003b_0247(undefined4 param_1,undefined4 param_2)

{
  char *pcVar1;
  char *pcVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  char *pcVar7;
  char *pcVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 unaff_DS;
  undefined1 uVar11;
  bool bVar12;
  
  uVar11 = &stack0x0000 == (undefined1 *)0x10;
  uVar9 = (undefined2)((ulong)param_2 >> 0x10);
  uVar3 = *(undefined4 *)((int)param_2 + 0x24);
  uVar10 = (undefined2)((ulong)uVar3 >> 0x10);
  iVar4 = (int)uVar3;
  DEHK08_12_JUL_83_0002(iVar4,uVar10);
  pcVar7 = (char *)(iVar4 + *(int *)(iVar4 + 6) + 8);
  pcVar8 = (char *)0x0;
  iVar5 = 1;
  do {
    iVar6 = iVar5;
    iVar5 = iVar6;
    if (iVar6 == 0) goto LAB_003b_0282;
    do {
      if (iVar5 == 0) break;
      iVar5 = iVar5 + -1;
      pcVar2 = pcVar8;
      pcVar8 = pcVar8 + 1;
      pcVar1 = pcVar7;
      pcVar7 = pcVar7 + 1;
      uVar11 = *pcVar1 == *pcVar2;
    } while ((bool)uVar11);
  } while ((bool)uVar11);
  iVar6 = iVar6 - iVar5;
LAB_003b_0282:
  if (iVar6 == 0) {
    uVar9 = FUN_003b_03a4((int)param_1,(int)((ulong)param_1 >> 0x10),(int)param_2,uVar9);
    return uVar9;
  }
  pcVar7 = (char *)(iVar4 + *(int *)(iVar4 + 6) + 8);
  pcVar8 = (char *)0x1;
  bVar12 = false;
  iVar5 = 1;
  do {
    iVar6 = iVar5;
    iVar5 = iVar6;
    if (iVar6 == 0) goto LAB_003b_02bd;
    do {
      if (iVar5 == 0) break;
      iVar5 = iVar5 + -1;
      pcVar2 = pcVar8;
      pcVar8 = pcVar8 + 1;
      pcVar1 = pcVar7;
      pcVar7 = pcVar7 + 1;
      bVar12 = *pcVar1 == *pcVar2;
    } while (bVar12);
  } while (bVar12);
  iVar6 = iVar6 - iVar5;
LAB_003b_02bd:
  bVar12 = true;
  if (iVar6 == 0) {
LAB_003b_033f:
    if (!bVar12) {
      pcVar7 = (char *)(iVar4 + *(int *)(iVar4 + 6) + 8);
      pcVar8 = (char *)0x5;
      iVar5 = 1;
      do {
        iVar6 = iVar5;
        iVar5 = iVar6;
        if (iVar6 == 0) goto LAB_003b_0362;
        do {
          if (iVar5 == 0) break;
          iVar5 = iVar5 + -1;
          pcVar2 = pcVar8;
          pcVar8 = pcVar8 + 1;
          pcVar1 = pcVar7;
          pcVar7 = pcVar7 + 1;
          bVar12 = *pcVar1 == *pcVar2;
        } while (bVar12);
      } while (bVar12);
      iVar6 = iVar6 - iVar5;
LAB_003b_0362:
      bVar12 = iVar6 == 0;
      if (!bVar12) {
        pcVar7 = (char *)(iVar4 + *(int *)(iVar4 + 6) + 8);
        pcVar8 = (char *)0x6;
        iVar5 = 1;
        do {
          iVar4 = iVar5;
          iVar5 = iVar4;
          if (iVar4 == 0) goto LAB_003b_038a;
          do {
            if (iVar5 == 0) break;
            iVar5 = iVar5 + -1;
            pcVar2 = pcVar8;
            pcVar8 = pcVar8 + 1;
            pcVar1 = pcVar7;
            pcVar7 = pcVar7 + 1;
            bVar12 = *pcVar1 == *pcVar2;
          } while (bVar12);
        } while (bVar12);
        iVar4 = iVar4 - iVar5;
LAB_003b_038a:
        if (iVar4 != 0) {
          return 0xfebe;
        }
      }
    }
    uVar9 = 0xfeba;
  }
  else {
    pcVar7 = (char *)(iVar4 + *(int *)(iVar4 + 6) + 8);
    pcVar8 = (char *)0x2;
    bVar12 = false;
    iVar5 = 1;
    do {
      iVar6 = iVar5;
      iVar5 = iVar6;
      if (iVar6 == 0) goto LAB_003b_02e5;
      do {
        if (iVar5 == 0) break;
        iVar5 = iVar5 + -1;
        pcVar2 = pcVar8;
        pcVar8 = pcVar8 + 1;
        pcVar1 = pcVar7;
        pcVar7 = pcVar7 + 1;
        bVar12 = *pcVar1 == *pcVar2;
      } while (bVar12);
    } while (bVar12);
    iVar6 = iVar6 - iVar5;
LAB_003b_02e5:
    bVar12 = iVar6 == 0;
    if (!bVar12) {
      pcVar7 = (char *)(iVar4 + *(int *)(iVar4 + 6) + 8);
      pcVar8 = (char *)0x3;
      iVar5 = 1;
      do {
        iVar6 = iVar5;
        iVar5 = iVar6;
        if (iVar6 == 0) goto LAB_003b_030d;
        do {
          if (iVar5 == 0) break;
          iVar5 = iVar5 + -1;
          pcVar2 = pcVar8;
          pcVar8 = pcVar8 + 1;
          pcVar1 = pcVar7;
          pcVar7 = pcVar7 + 1;
          bVar12 = *pcVar1 == *pcVar2;
        } while (bVar12);
      } while (bVar12);
      iVar6 = iVar6 - iVar5;
LAB_003b_030d:
      bVar12 = iVar6 == 0;
      if (!bVar12) {
        pcVar7 = (char *)(iVar4 + *(int *)(iVar4 + 6) + 8);
        pcVar8 = (char *)0x4;
        iVar5 = 1;
        do {
          iVar6 = iVar5;
          iVar5 = iVar6;
          if (iVar6 == 0) goto LAB_003b_033a;
          do {
            if (iVar5 == 0) break;
            iVar5 = iVar5 + -1;
            pcVar2 = pcVar8;
            pcVar8 = pcVar8 + 1;
            pcVar1 = pcVar7;
            pcVar7 = pcVar7 + 1;
            bVar12 = *pcVar1 == *pcVar2;
          } while (bVar12);
        } while (bVar12);
        iVar6 = iVar6 - iVar5;
LAB_003b_033a:
        bVar12 = iVar6 == 0;
        goto LAB_003b_033f;
      }
    }
    uVar9 = 0xfde3;
  }
  return uVar9;
}


// ---- FUN_003b_03a4 @ 003b:03a4

int FUN_003b_03a4(undefined4 param_1,undefined4 param_2)

{
  undefined4 uVar1;
  uint uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined1 local_a [2];
  int local_8;
  undefined2 uStack_6;
  int local_4;
  
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  uVar1 = *(undefined4 *)((int)param_2 + 2);
  uStack_6 = (undefined2)((ulong)uVar1 >> 0x10);
  local_8 = (int)uVar1;
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  *(undefined1 *)((int)param_1 + 4) = 2;
  local_4 = DEGRPU_11_APR_84_034a((int)param_1,uVar4,(int)param_2,uVar3);
  if (-1 < local_4) {
    uVar2 = GIOL_002d(7,unaff_DS,local_a,unaff_SS,0xe,(int)*(undefined4 *)(local_8 + 0x6a),
                      (int)((ulong)*(undefined4 *)(local_8 + 0x6a) >> 0x10));
    if (uVar2 < 0x8000) {
      local_4 = 2;
    }
    else {
      local_4 = -0x14e;
    }
  }
  return local_4;
}


// ---- FUN_003b_0408 @ 003b:0408

undefined2 FUN_003b_0408(undefined4 param_1,undefined4 param_2)

{
  uint uVar1;
  int iVar2;
  byte extraout_AH;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined4 local_6;
  
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  iVar3 = (int)param_2;
  uVar6 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 2) >> 0x10);
  iVar2 = (int)*(undefined4 *)(iVar3 + 2);
  local_6 = (undefined2 *)CONCAT22(uVar6,(undefined2 *)(iVar2 + 0x18));
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  if (*(char *)(iVar4 + 4) != '\x01') {
    *(undefined1 *)(iVar4 + 4) = 1;
    DEGRPU_11_APR_84_03b1(iVar4,uVar7,iVar3,uVar5);
  }
  *(undefined2 *)(iVar4 + 0x36) = *local_6;
  uVar1 = *(uint *)(iVar2 + 0x1a);
  *(uint *)(iVar4 + 0x38) = uVar1;
  DEPRMP_09_MAY_84_043f(uVar1 & 0xff00,iVar3,uVar5);
  DEPRMP_09_MAY_84_03e0(CONCAT11(extraout_AH,1),(uint)extraout_AH << 8,iVar3,uVar5);
  return 2;
}


// ---- FUN_003b_0491 @ 003b:0491

void FUN_003b_0491(undefined4 param_1,undefined4 param_2)

{
  undefined2 uVar1;
  undefined2 uVar2;
  undefined4 *puVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  undefined4 local_22;
  undefined4 local_1e;
  undefined4 local_1a;
  undefined4 local_16;
  undefined4 local_12;
  undefined4 local_a;
  undefined4 local_6;
  
  uVar11 = (undefined2)((ulong)param_2 >> 0x10);
  iVar8 = (int)param_2;
  uVar12 = (undefined2)((ulong)*(undefined4 *)(iVar8 + 2) >> 0x10);
  iVar9 = (int)*(undefined4 *)(iVar8 + 2);
  local_12 = (int *)CONCAT22(uVar12,(int *)(iVar9 + 0x1c));
  local_16 = (int *)CONCAT22(uVar12,(int *)(iVar9 + 0x18));
  uVar13 = (undefined2)((ulong)param_1 >> 0x10);
  iVar10 = (int)param_1;
  local_1e = (int *)CONCAT22(uVar13,(int *)(iVar10 + 0x2e));
  puVar3 = (undefined4 *)*(undefined4 *)(iVar10 + 0x4a);
  if (*(char *)(iVar10 + 4) != '\x01') {
    *(undefined1 *)(iVar10 + 4) = 1;
  }
  local_6 = (int *)CONCAT22(uVar13,(int *)(iVar10 + 0x3a));
  local_a = (int *)CONCAT22(uVar13,(int *)(iVar10 + 0x26));
  local_22 = (int *)CONCAT22(uVar13,(int *)(iVar10 + 0x36));
  local_1a = (int *)CONCAT22(uVar13,(int *)(iVar10 + 0x32));
  iVar4 = *local_12 - *local_22;
  iVar6 = *(int *)(iVar9 + 0x1e) - *(int *)(iVar10 + 0x38);
  iVar5 = *local_a;
  *local_6 = iVar4 + iVar5;
  iVar7 = iVar6 + *(int *)(iVar10 + 0x28);
  *(int *)(iVar10 + 0x3c) = iVar7;
  uVar1 = *(undefined2 *)(iVar10 + 0x2a);
  *(undefined2 *)(iVar10 + 0x3e) = uVar1;
  uVar2 = *(undefined2 *)(iVar10 + 0x2c);
  *(undefined2 *)(iVar10 + 0x40) = uVar2;
  iVar5 = DEHK06_17_FEB_84_004e(uVar2,uVar1,iVar7,iVar4 + iVar5,iVar8,uVar11);
  do {
    if (iVar5 < 0) goto LAB_003b_05cc;
    iVar5 = DEGRPU_11_APR_84_034a(iVar10,uVar13,iVar8,uVar11);
  } while (iVar5 < 0);
  DEOB03_12_JUL_83_0002
            ((int)*(undefined4 *)(iVar10 + 0x56),
             (int)((ulong)*(undefined4 *)(iVar10 + 0x56) >> 0x10),0x4000,0,(int *)(iVar10 + 0x3a),
             uVar13);
  DEFR02_11_MAR_84_0062
            (iVar6,iVar4,*(undefined2 *)((undefined4 *)puVar3 + 2),(int)*puVar3,
             (int)((ulong)*puVar3 >> 0x10));
LAB_003b_05cc:
  if (-1 < iVar5) {
    *local_1e = *local_1e + iVar4;
    *(int *)(iVar10 + 0x30) = *(int *)(iVar10 + 0x30) + iVar6;
    *local_a = *local_6;
    *(undefined2 *)(iVar10 + 0x28) = *(undefined2 *)(iVar10 + 0x3c);
    iVar5 = *local_12;
    *local_22 = iVar5;
    iVar7 = *(int *)(iVar9 + 0x1e);
    *(int *)(iVar10 + 0x38) = iVar7;
    *local_1a = iVar4 + iVar5;
    *(int *)(iVar10 + 0x34) = iVar6 + iVar7;
    *local_16 = iVar5;
    *(int *)(iVar9 + 0x1a) = iVar7;
    DEGRPU_11_APR_84_03b1(iVar10,uVar13,iVar8,uVar11);
  }
  return;
}


// ---- FUN_003b_0641 @ 003b:0641

undefined2 FUN_003b_0641(char *param_1)

{
  undefined2 uVar1;
  
  if (*param_1 == '\x02') {
    SYSL_0000();
    uVar1 = 2;
  }
  else {
    SYSL_0000();
    uVar1 = 0xfeba;
  }
  return uVar1;
}


// ---- FUN_003b_0666 @ 003b:0666

int FUN_003b_0666(undefined4 param_1,undefined4 param_2)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 unaff_SS;
  undefined4 local_18;
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_c;
  uint local_8;
  undefined4 local_6;
  
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  uVar1 = *(undefined4 *)((int)param_2 + 2);
  uVar7 = (undefined2)((ulong)uVar1 >> 0x10);
  iVar3 = (int)uVar1;
  local_18 = (undefined2 *)CONCAT22(uVar7,(undefined2 *)(iVar3 + 0x18));
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  local_c = (undefined2 *)CONCAT22(uVar8,(undefined2 *)(iVar4 + 0x32));
  local_14 = (undefined2 *)CONCAT22(uVar8,(undefined2 *)(iVar4 + 0x2e));
  local_10 = (undefined2 *)CONCAT22(uVar8,(undefined2 *)(iVar4 + 0x36));
  if ((*(byte *)(iVar4 + 5) & 1) == 0) {
    uVar9 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0x46) >> 0x10);
    uVar5 = (undefined2)*(undefined4 *)(iVar4 + 0x46);
  }
  else {
    uVar9 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0x4a) >> 0x10);
    uVar5 = (undefined2)*(undefined4 *)(iVar4 + 0x4a);
  }
  DETB14_12_JUL_83_0002(&local_8,unaff_SS,uVar5,uVar9);
  if (*(uint *)(iVar4 + 10) < local_8) {
    *(undefined1 *)(iVar4 + 6) = 0;
  }
  local_6 = (undefined2 *)CONCAT22(uVar8,(undefined2 *)(iVar4 + 0x26));
  if ((*(byte *)(iVar4 + 5) & 1) == 0) {
    uVar9 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0x46) >> 0x10);
    uVar5 = (undefined2)*(undefined4 *)(iVar4 + 0x46);
  }
  else {
    uVar9 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0x4a) >> 0x10);
    uVar5 = (undefined2)*(undefined4 *)(iVar4 + 0x4a);
  }
  iVar2 = DEGRPU_11_APR_84_0635((undefined2 *)(iVar4 + 0x26),uVar8,uVar5,uVar9,(int)param_2,uVar6);
  if (-1 < iVar2) {
    DEOB03_12_JUL_83_0002
              ((int)*(undefined4 *)(iVar4 + 0x56),
               (int)((ulong)*(undefined4 *)(iVar4 + 0x56) >> 0x10),0x4000,0,(undefined2 *)local_6,
               (int)((ulong)local_6 >> 0x10));
    uVar6 = *local_6;
    *local_10 = uVar6;
    uVar5 = ((undefined2 *)local_6)[1];
    *(undefined2 *)(iVar4 + 0x38) = uVar5;
    *local_c = uVar6;
    *(undefined2 *)(iVar4 + 0x34) = uVar5;
    *local_14 = 0;
    *(undefined2 *)(iVar4 + 0x30) = 0;
    *local_18 = uVar6;
    *(undefined2 *)(iVar3 + 0x1a) = uVar5;
    *(undefined1 *)(iVar4 + 4) = 1;
  }
  return iVar2;
}


// ---- FUN_003b_078a @ 003b:078a

uint FUN_003b_078a(undefined4 param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  undefined4 *puVar2;
  undefined1 *puVar3;
  undefined4 uVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  undefined1 *puVar9;
  undefined4 *puVar10;
  undefined1 *puVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  undefined2 unaff_SS;
  uint local_88;
  uint local_86;
  undefined4 local_84;
  undefined1 local_7c [4];
  uint local_78;
  undefined4 local_76;
  undefined4 local_72;
  uint local_6e;
  undefined2 local_6c;
  undefined2 local_6a;
  undefined1 local_5c [80];
  undefined2 local_c;
  undefined2 *local_a [2];
  
  uVar12 = (undefined2)((ulong)param_2 >> 0x10);
  iVar6 = (int)param_2;
  uVar13 = (undefined2)((ulong)*(undefined4 *)(iVar6 + 2) >> 0x10);
  iVar7 = (int)*(undefined4 *)(iVar6 + 2);
  local_84 = (undefined2 *)CONCAT22(uVar13,(undefined2 *)(iVar7 + 0x14));
  puVar10 = &local_72;
  for (iVar5 = 0x68; iVar5 != 0; iVar5 = iVar5 + -1) {
    puVar2 = puVar10;
    puVar10 = (undefined4 *)((int)puVar10 + 1);
    *(undefined1 *)puVar2 = 0;
  }
  uVar14 = (undefined2)((ulong)param_1 >> 0x10);
  iVar8 = (int)param_1;
  puVar9 = (undefined1 *)(iVar8 + 0xaa);
  puVar11 = local_5c;
  for (iVar5 = *(int *)(iVar8 + 0x12); iVar5 != 0; iVar5 = iVar5 + -1) {
    puVar3 = puVar11;
    puVar11 = puVar11 + 1;
    puVar1 = puVar9;
    puVar9 = puVar9 + 1;
    *puVar3 = *puVar1;
  }
  local_c = *(undefined2 *)(iVar8 + 0x12);
  local_6c = *local_84;
  local_6a = *(undefined2 *)(iVar7 + 0x16);
  local_88 = DEREAD_11_JUN_84_0a5a(&local_72,unaff_SS,iVar6,uVar12);
  if (local_88 < 0x8000) {
    local_78 = 0;
    local_76 = local_72;
    DETB08_12_JUL_83_0002
              ((int)*(undefined4 *)(iVar8 + 0x4a),
               (int)((ulong)*(undefined4 *)(iVar8 + 0x4a) >> 0x10));
    while ((local_78 < local_6e && (-1 < (int)local_88))) {
      local_88 = DETB12_12_JUL_83_0002
                           (local_a,unaff_SS,(int)*(undefined4 *)(iVar8 + 0x4a),
                            (int)((ulong)*(undefined4 *)(iVar8 + 0x4a) >> 0x10));
      if (-1 < (int)local_88) {
        uVar4 = *(undefined4 *)((int)local_76 + local_78 * 4);
        DEFR14_24_APR_84_0002((int)uVar4,(int)((ulong)uVar4 >> 0x10));
        uVar4 = *(undefined4 *)((int)local_76 + local_78 * 4);
        DEFR13_24_APR_84_0002((int)uVar4,(int)((ulong)uVar4 >> 0x10));
        uVar4 = *(undefined4 *)((int)local_76 + local_78 * 4);
        *local_a[0] = (int)uVar4;
        ((undefined2 *)local_a[0])[1] = (int)((ulong)uVar4 >> 0x10);
        local_78 = local_78 + 1;
      }
    }
    for (; local_78 < local_6e; local_78 = local_78 + 1) {
      uVar4 = *(undefined4 *)((int)local_76 + local_78 * 4);
      local_86 = DEFI04_10_MAY_84_0002
                           (local_7c,unaff_SS,(int)uVar4,(int)((ulong)uVar4 >> 0x10),iVar6,uVar12);
      if (1 < (int)local_86) {
        uVar4 = *(undefined4 *)((int)local_76 + local_78 * 4);
        local_86 = DEFR05_27_MAR_84_00cb
                             ((int)uVar4,(int)((ulong)uVar4 >> 0x10),local_7c._0_2_,local_7c._2_2_,
                              iVar6,uVar12);
      }
      if (0x7fff < local_86) {
        DEHK07_31_OCT_83_0002(local_86,iVar6,uVar12);
      }
    }
    iVar5 = (int)((ulong)local_72 >> 0x10);
    if (iVar5 != 0 || (int)local_72 != 0) {
      SYSL_0090((int)local_72,iVar5);
    }
    local_88 = FUN_003b_0666(iVar8,uVar14,iVar6,uVar12);
    DETB08_12_JUL_83_0002
              ((int)*(undefined4 *)(iVar8 + 0x4a),
               (int)((ulong)*(undefined4 *)(iVar8 + 0x4a) >> 0x10));
  }
  return local_88;
}


// ---- FUN_003b_0935 @ 003b:0935

undefined2 FUN_003b_0935(char *param_1)

{
  char *pcVar1;
  undefined2 uVar2;
  
  if (*param_1 == '\x03') {
    uVar2 = (undefined2)((ulong)param_1 >> 0x10);
    pcVar1 = (char *)param_1;
    if (((*(int *)(pcVar1 + 0x2e) == 0) && (*(int *)(pcVar1 + 0x30) == 0)) &&
       ((pcVar1[5] & 1U) == 0)) {
      return 0xfdc3;
    }
  }
  return 2;
}


// ---- DEGRPO_24_MAY_84_0969 @ 003b:0969

uint __stdcall16far DEGRPO_24_MAY_84_0969(byte *param_1,undefined4 param_2,undefined4 param_3)

{
  byte bVar1;
  uint uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  uint local_8;
  
  uVar5 = (undefined2)((ulong)param_3 >> 0x10);
  uVar3 = (undefined2)param_3;
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  uVar4 = (undefined2)param_2;
  uVar2 = FUN_003b_0666(uVar4,uVar6,uVar3,uVar5);
  if (0x7fff < uVar2) {
    *param_1 = 8;
    return uVar2;
  }
  if (*param_1 < 10) goto LAB_003b_09ac;
  do {
    bVar1 = DEINPT_08_MAY_84_0a1c(uVar3,uVar5);
    *param_1 = bVar1;
LAB_003b_09ac:
                    /* WARNING: Switch is manually overridden */
    switch(*param_1) {
    case 0:
      local_8 = FUN_003b_0408(uVar4,uVar6,uVar3,uVar5);
      break;
    case 1:
      local_8 = FUN_003b_0491(uVar4,uVar6,uVar3,uVar5);
      break;
    case 2:
      local_8 = FUN_003b_01dc(uVar4,uVar6,uVar3,uVar5);
      goto LAB_003b_0a09;
    case 3:
      local_8 = FUN_003b_0218(uVar4,uVar6,uVar3,uVar5);
LAB_003b_0a09:
      if ((int)local_8 < 0) {
        FUN_003b_0002(1,uVar4,uVar6,uVar3,uVar5);
        *param_1 = 8;
        return local_8;
      }
      break;
    case 4:
      local_8 = DEGRPU_11_APR_84_0002(uVar4,uVar6,uVar3,uVar5);
      break;
    case 5:
      local_8 = FUN_003b_0641(uVar4,uVar6,uVar3,uVar5);
      break;
    case 6:
      local_8 = FUN_003b_0935(uVar4,uVar6,uVar3,uVar5);
      if (1 < (int)local_8) {
        return 2;
      }
      break;
    case 7:
      return 2;
    case 8:
      uVar2 = FUN_003b_0002(1,uVar4,uVar6,uVar3,uVar5);
      return uVar2;
    case 9:
      local_8 = FUN_003b_0247(uVar4,uVar6,uVar3,uVar5);
    }
    if (0x7fff < local_8) {
      DEHK07_31_OCT_83_0002(local_8,uVar3,uVar5);
    }
  } while( true );
}


