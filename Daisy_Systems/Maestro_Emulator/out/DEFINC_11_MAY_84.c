// ---- FUN_002b_0002 @ 002b:0002

void FUN_002b_0002(byte param_1,undefined2 param_2,undefined2 param_3,undefined4 param_4)

{
  undefined2 uVar1;
  undefined2 unaff_SS;
  byte in_CF;
  
  uVar1 = (undefined2)((ulong)param_4 >> 0x10);
  if ((((uint)in_CF << 7 | (uint)param_1 << 8) & 0x100) == 0) {
    DEIDSH_17_JAN_84_05c3(&param_2,unaff_SS,1,0x7ffe,1,(int)param_4,uVar1);
  }
  else {
    DEIDSH_17_JAN_84_09ba(1,&param_2,unaff_SS,1,0x7ffe,1,(int)param_4,uVar1);
  }
  return;
}


// ---- FUN_002b_0045 @ 002b:0045

void FUN_002b_0045(byte param_1,undefined2 param_2,undefined2 param_3,undefined4 param_4)

{
  undefined2 uVar1;
  undefined2 unaff_SS;
  byte in_CF;
  
  uVar1 = (undefined2)((ulong)param_4 >> 0x10);
  if ((((uint)in_CF << 7 | (uint)param_1 << 8) & 0x100) == 0) {
    DEIDSH_17_JAN_84_04af(&param_2,unaff_SS,1,0x7ffe,1,(int)param_4,uVar1);
  }
  else {
    DEIDSH_17_JAN_84_08a0(1,&param_2,unaff_SS,1,0x7ffe,1,(int)param_4,uVar1);
  }
  return;
}


// ---- FUN_002b_0088 @ 002b:0088

uint FUN_002b_0088(uint param_1,int param_2,undefined4 param_3,undefined4 param_4,undefined4 param_5
                  )

{
  char cVar1;
  uint uVar2;
  undefined2 uVar3;
  byte extraout_AH;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  undefined2 unaff_SS;
  byte bVar8;
  int iVar9;
  int iVar10;
  uint local_8;
  
  if (param_3._2_2_ != 0 || (int)param_3 != 0) {
    if ((param_1 & 0xfe) == 0) {
      DEFR14_24_APR_84_0002((int)param_3,param_3._2_2_);
      local_8 = FUN_002b_0002(*(undefined2 *)((int)param_4 + 0xd0),(int)param_3,
                              (int)((ulong)param_3 >> 0x10),(int)param_5,
                              (int)((ulong)param_5 >> 0x10));
      if (-1 < (int)local_8) {
        DEFR13_24_APR_84_0002((int)param_3,(int)((ulong)param_3 >> 0x10));
        return 2;
      }
    }
    else {
      bVar8 = 0;
      uVar3 = (undefined2)((ulong)param_5 >> 0x10);
      if (param_2 == 0) {
        local_8 = FUN_002b_0002(*(undefined2 *)((int)param_4 + 0xd0),(int)param_3,param_3._2_2_,
                                (int)param_5,uVar3);
      }
      else {
        uVar2 = DEFRTB_30_MAY_84_0334((int)param_3,param_3._2_2_,(int)param_5,uVar3);
        if ((((uint)bVar8 << 7 | uVar2 << 8) & 0x100) == 0) {
          local_8 = 2;
        }
        else {
          local_8 = DEIDSH_17_JAN_84_05c3
                              (&param_3,unaff_SS,1,0x7ffe,uVar2 & 0xff00,(int)param_5,
                               (int)((ulong)param_5 >> 0x10));
        }
      }
    }
    if (0x7fff < local_8) {
      return local_8;
    }
    if (param_2 != -0x4001) {
      iVar6 = (int)((ulong)param_3 >> 0x10);
      iVar4 = (int)param_3;
      iVar9 = 0;
      iVar10 = 0;
      iVar5 = iVar4;
      iVar7 = iVar6;
      while (DEFI07_31_OCT_83_0002(0xff,0xff,iVar9,iVar10,iVar5,iVar7), iVar6 != 0 || iVar4 != 0) {
        cVar1 = *(char *)(iVar4 + 3);
        if ((((cVar1 == '\x01') || (cVar1 == '\x03')) || (cVar1 == '\x02')) || (cVar1 == '\a')) {
          uVar3 = DEOB04_12_JUL_83_0002(param_2,iVar4,iVar6);
          *(undefined2 *)(iVar4 + 7) = uVar3;
          uVar3 = 0xff;
        }
        else {
          uVar3 = 0;
        }
        uVar3 = DEOB11_06_JAN_84_0002(uVar3,iVar4,iVar6);
        *(undefined2 *)(iVar4 + 5) = uVar3;
        iVar7 = (int)((ulong)param_3 >> 0x10);
        iVar5 = (int)param_3;
        iVar9 = iVar4;
        iVar10 = iVar6;
      }
    }
    uVar3 = (undefined2)((ulong)param_3 >> 0x10);
    if (param_2 == 0) {
      DEFR14_24_APR_84_0002((int)param_3,uVar3);
      local_8 = DEIDSH_17_JAN_84_04af
                          (&param_3,unaff_SS,1,0x7ffe,(uint)extraout_AH << 8,(int)param_5,
                           (int)((ulong)param_5 >> 0x10));
      DEFR13_24_APR_84_0002((int)param_3,(int)((ulong)param_3 >> 0x10));
    }
    else {
      local_8 = FUN_002b_0045(*(undefined2 *)((int)param_4 + 0xd0),(int)param_3,uVar3,(int)param_5,
                              (int)((ulong)param_5 >> 0x10));
    }
    if ((int)local_8 < 0) {
      return local_8;
    }
  }
  return 2;
}


// ---- FUN_002b_0211 @ 002b:0211

int FUN_002b_0211(undefined1 *param_1,undefined2 *param_2,undefined4 param_3)

{
  int iVar1;
  uint uVar2;
  int iVar3;
  undefined2 *puVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  undefined1 local_6 [4];
  
  iVar1 = DEIDSH_17_JAN_84_0430(local_6,unaff_SS,(int)param_3,(int)((ulong)param_3 >> 0x10));
  if (1 < iVar1) {
    uVar5 = local_6._2_2_;
    iVar3 = local_6._0_2_;
    uVar6 = (undefined2)((ulong)param_2 >> 0x10);
    puVar4 = (undefined2 *)param_2;
    *param_2 = *(undefined2 *)(iVar3 + 0xc);
    puVar4[1] = *(undefined2 *)(iVar3 + 0xe);
    puVar4[3] = *(undefined2 *)(iVar3 + 0x18);
    puVar4[2] = *(undefined2 *)(iVar3 + 0x16);
    *param_1 = *(undefined1 *)(iVar3 + 0x14);
    uVar2 = SYSL_0090(iVar3,uVar5);
    if ((uVar2 < 0x8000) || (iVar1 < 2)) {
      iVar1 = 2;
    }
    else {
      iVar1 = -0x136;
    }
  }
  return iVar1;
}


// ---- FUN_002b_0297 @ 002b:0297

uint FUN_002b_0297(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  uint uVar1;
  undefined2 uVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  uint local_14;
  uint local_12;
  uint local_10;
  undefined1 local_a [4];
  int local_6;
  int local_4;
  
  uVar5 = (undefined2)((ulong)param_3 >> 0x10);
  uVar2 = (undefined2)param_3;
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  DEHK11_26_JUN_84_0232(iVar3,uVar6,uVar2,uVar5);
  uVar1 = DEIDSH_17_JAN_84_0430(local_a,unaff_SS,uVar2,uVar5);
  if ((int)uVar1 < 2) {
    return uVar1;
  }
  iVar4 = local_a._0_2_;
  uVar7 = local_a._2_2_;
  if (*(char *)((int)param_2 + 1) == '\0') {
    local_12 = *(uint *)(iVar4 + 8);
    local_10 = *(uint *)(iVar4 + 10);
  }
  else if (*(int *)(iVar4 + 0x27) == 1) {
    local_12 = *(uint *)(iVar3 + 8);
    local_10 = *(uint *)(iVar3 + 10);
  }
  else {
    uVar1 = DEOB09_12_JUL_83_0002(&local_12,unaff_SS,iVar3,uVar6,uVar2,uVar5);
    if (0x7fff < uVar1) {
      return uVar1;
    }
  }
  uVar6 = local_a._2_2_;
  iVar3 = local_a._0_2_;
  if (local_12 < *(uint *)(iVar3 + 0xc)) {
    uVar1 = *(int *)(iVar3 + 0x27) * 0x1e;
    if (uVar1 < local_12) {
LAB_002b_0366:
      local_4 = local_12 - uVar1;
    }
    else {
      local_4 = 0;
    }
  }
  else {
    if (*(int *)(iVar3 + 0x27) * 0x1e < (int)(local_12 - *(int *)(iVar3 + 0xc))) {
      uVar1 = *(int *)(iVar3 + 0x27) * 0x1e;
      goto LAB_002b_0366;
    }
    local_4 = *(int *)(iVar3 + 0xc);
  }
  if (local_10 < *(uint *)(iVar3 + 0xe)) {
    uVar1 = *(int *)(iVar3 + 0x27) * 0x14;
    if (local_10 <= uVar1) {
      local_6 = 0;
      goto LAB_002b_03c5;
    }
  }
  else {
    if ((int)(local_10 - *(int *)(iVar3 + 0xe)) <= *(int *)(iVar3 + 0x27) * 0x14) {
      local_6 = *(int *)(iVar3 + 0xe);
      goto LAB_002b_03c5;
    }
    uVar1 = *(int *)(iVar3 + 0x27) * 0x14;
  }
  local_6 = local_10 - uVar1;
LAB_002b_03c5:
  local_14 = DESCR1_06_MAR_84_0a22(local_6,local_4,uVar2,uVar5);
  if (1 < (int)local_14) {
    local_14 = DESCR1_06_MAR_84_0ab0(local_10,local_12,uVar2,uVar5);
  }
  uVar1 = SYSL_0090(local_a._0_2_,local_a._2_2_);
  if ((0x7fff < uVar1) && (1 < (int)local_14)) {
    local_14 = 0xfeca;
  }
  return local_14;
}


// ---- FUN_002b_0413 @ 002b:0413

int FUN_002b_0413(undefined4 *param_1,uint *param_2,undefined4 param_3,undefined4 param_4)

{
  char cVar1;
  int iVar2;
  undefined1 uVar3;
  uint uVar4;
  uint uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  uint uVar9;
  undefined2 unaff_SS;
  bool bVar10;
  undefined2 local_8;
  uint local_6;
  uint uStack_4;
  
  uVar7 = (undefined2)((ulong)param_2 >> 0x10);
  uVar6 = (undefined2)param_4;
  uVar8 = (undefined2)((ulong)param_4 >> 0x10);
  if ((((uint *)param_2)[1] == 0 && *param_2 == 0) ||
     (iVar2 = DEFI03_12_JUL_83_0002
                        (&local_8,unaff_SS,(int)*param_1,(int)((ulong)*param_1 >> 0x10),uVar6,uVar8)
     , -1 < iVar2)) {
    uStack_4 = (uint)((ulong)*(undefined4 *)param_2 >> 0x10);
    local_6 = (uint)*(undefined4 *)param_2;
LAB_002b_0450:
    do {
      uVar9 = (uint)((ulong)param_3 >> 0x10);
      uVar4 = (uint)param_3;
      uVar5 = uVar4;
      DEFI10_14_MAY_84_0002
                (*(undefined2 *)(uVar4 + 0xb5),uVar6,uVar8,&local_8,unaff_SS,local_6,uStack_4);
      if ((uVar9 | uVar5) == 0) {
        return 0;
      }
      local_6 = uVar5;
      uStack_4 = uVar9;
      if (*(char *)(uVar4 + 1) == '\0') {
        cVar1 = DEFI20_14_JUL_83_0002
                          (*(undefined2 *)(uVar4 + 4),*(undefined2 *)(uVar4 + 2),
                           *(undefined2 *)(uVar5 + 0xe),*(undefined2 *)(uVar5 + 0xc),
                           *(undefined2 *)(uVar5 + 10),*(undefined2 *)(uVar5 + 8));
        if (cVar1 != -1) goto LAB_002b_0450;
        cVar1 = DEFI06_01_MAY_84_0315
                          (*(undefined2 *)(uVar4 + 4),*(undefined2 *)(uVar4 + 2),uVar6,uVar8,local_6
                           ,uStack_4);
LAB_002b_0510:
        bVar10 = cVar1 == -1;
      }
      else {
        uVar3 = (undefined1)((uVar9 | uVar5) >> 8);
        if (*(char *)(uVar4 + 1) == '\x03') {
          DEFI07_31_OCT_83_0002(CONCAT11(uVar3,0xff),CONCAT11(uVar3,3),0,0,uVar5,uVar9);
          if (uVar9 != 0 || uVar5 != 0) {
            cVar1 = DEFI15_07_DEC_83_0002(uVar5,uVar9,*(undefined2 *)(uVar4 + 0x56),uVar4 + 6,uVar9)
            ;
            goto LAB_002b_0510;
          }
          goto LAB_002b_0450;
        }
        if (*(char *)(uVar4 + 1) != '\x05') {
          if (*(char *)(uVar4 + 1) != '\x06') {
            return -0x192;
          }
          break;
        }
        bVar10 = *(int *)(uVar4 + 0x58) == *(int *)(uVar5 + 3);
      }
    } while (!bVar10);
    *param_2 = local_6;
    ((uint *)param_2)[1] = uStack_4;
    DEFI08_31_OCT_83_0002(uVar6,uVar8,local_8);
    *(undefined2 *)param_1 = uVar6;
    *(undefined2 *)((int)(undefined4 *)param_1 + 2) = uVar8;
    iVar2 = 2;
  }
  return iVar2;
}


// ---- FUN_002b_056e @ 002b:056e

uint FUN_002b_056e(int *param_1,int param_2,undefined4 param_3,undefined4 param_4)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  bool bVar7;
  bool bVar8;
  bool bVar9;
  uint uVar10;
  undefined2 local_a;
  undefined2 local_8;
  undefined4 local_6;
  
  *param_1 = 0;
  uVar10 = 2;
  uVar5 = (undefined2)((ulong)param_3 >> 0x10);
  iVar3 = (int)param_3;
  uVar4 = (undefined2)param_4;
  uVar6 = (undefined2)((ulong)param_4 >> 0x10);
  if (*(int *)(iVar3 + 0xc4) == 0 && *(int *)(iVar3 + 0xc2) == 0) {
    if ((*(int *)(iVar3 + 0xc0) != 0 || *(int *)(iVar3 + 0xbe) != 0) ||
       (uVar10 = FUN_002b_0413(iVar3 + 0xc6,uVar5,iVar3 + 0xbe,uVar5,iVar3,uVar5,uVar4,uVar6),
       -1 < (int)uVar10)) {
      uVar1 = *(undefined4 *)(iVar3 + 0xbe);
      *(undefined2 *)(iVar3 + 0xc2) = (int)uVar1;
      *(undefined2 *)(iVar3 + 0xc4) = (int)((ulong)uVar1 >> 0x10);
      uVar1 = *(undefined4 *)(iVar3 + 0xc6);
      *(undefined2 *)(iVar3 + 0xca) = (int)uVar1;
      *(undefined2 *)(iVar3 + 0xcc) = (int)((ulong)uVar1 >> 0x10);
      bVar7 = true;
      if (uVar10 == 0) goto LAB_002b_0663;
      uVar10 = FUN_002b_0088(0xfffe,0x6000,(int)*(undefined4 *)(iVar3 + 0xc2),
                             (int)((ulong)*(undefined4 *)(iVar3 + 0xc2) >> 0x10),iVar3,uVar5,uVar4,
                             uVar6);
    }
    if (-1 < (int)uVar10) {
      *(undefined2 *)(iVar3 + 0xce) = 1;
      goto LAB_002b_06d4;
    }
  }
  else {
    local_6 = *(undefined4 *)(iVar3 + 0xc2);
    uVar10 = FUN_002b_0413(iVar3 + 0xca,uVar5,iVar3 + 0xc2,uVar5,iVar3,uVar5,uVar4,uVar6);
    bVar9 = SBORROW2(uVar10,-1);
    bVar8 = (int)(uVar10 + 1) < 0;
    bVar7 = uVar10 == 0xffff;
    if ((int)uVar10 < 0) goto LAB_002b_06ca;
    bVar7 = uVar10 == 0;
LAB_002b_0663:
    if (bVar7) {
      return 2;
    }
    uVar10 = FUN_002b_0088(0,0,(int)local_6,(int)((ulong)local_6 >> 0x10),iVar3,uVar5,uVar4,uVar6);
  }
  bVar9 = SBORROW2(uVar10,-1);
  bVar8 = (int)(uVar10 + 1) < 0;
  bVar7 = uVar10 == 0xffff;
  if (-1 < (int)uVar10) {
    uVar10 = DEDR02_13_MAY_84_0002
                       (0xfffe,0x4000,(int)local_6,(int)((ulong)local_6 >> 0x10),uVar4,uVar6);
    if ((int)uVar10 < 0) goto LAB_002b_0710;
    uVar10 = FUN_002b_0088(0xfffe,0x6000,(int)*(undefined4 *)(iVar3 + 0xc2),
                           (int)((ulong)*(undefined4 *)(iVar3 + 0xc2) >> 0x10),iVar3,uVar5,uVar4,
                           uVar6);
    bVar9 = SBORROW2(uVar10,-1);
    bVar8 = (int)(uVar10 + 1) < 0;
    bVar7 = uVar10 == 0xffff;
  }
LAB_002b_06ca:
  do {
    if (bVar7 || bVar9 != bVar8) {
      return uVar10;
    }
    *(int *)(iVar3 + 0xce) = *(int *)(iVar3 + 0xce) + 1;
LAB_002b_06d4:
    *param_1 = 1;
    local_6 = *(undefined4 *)(iVar3 + 0xc2);
    local_8 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 0xca) >> 0x10);
    local_a = (undefined2)*(undefined4 *)(iVar3 + 0xca);
    uVar10 = FUN_002b_0297((int)local_6,(int)((ulong)local_6 >> 0x10),iVar3,uVar5,uVar4,uVar6);
LAB_002b_0710:
    bVar9 = SBORROW2(uVar10,-1);
    bVar8 = (int)(uVar10 + 1) < 0;
    bVar7 = uVar10 == 0xffff;
  } while ((int)uVar10 < 0);
  *param_1 = 1;
  while( true ) {
    if (param_2 + -1 < *param_1) {
      *param_1 = param_2;
      return 2;
    }
    iVar2 = EXECL_0024(uVar10);
    if (iVar2 == 2) {
      return 0xfd9c;
    }
    uVar10 = FUN_002b_0413(&local_a,unaff_SS,&local_6,unaff_SS,iVar3,uVar5,uVar4,uVar6);
    if ((int)uVar10 < 0) {
      return uVar10;
    }
    if (uVar10 == 0) break;
    uVar10 = DEDR02_13_MAY_84_0002
                       (0xfffe,0x4000,(int)local_6,(int)((ulong)local_6 >> 0x10),uVar4,uVar6);
    if (0x7fff < uVar10) {
      DEHK07_31_OCT_83_0002(uVar10,uVar4,uVar6);
    }
    *param_1 = *param_1 + 1;
  }
  return 2;
}


// ---- FUN_002b_079e @ 002b:079e

uint FUN_002b_079e(char *param_1,undefined4 param_2)

{
  undefined4 uVar1;
  int iVar2;
  uint uVar3;
  char *pcVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  int iVar7;
  undefined2 uVar8;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  int local_16;
  uint local_c;
  int local_a;
  int iStack_8;
  int local_6;
  int iStack_4;
  
  if (*param_1 == -1) {
    uVar6 = (undefined2)((ulong)param_1 >> 0x10);
    pcVar4 = (char *)param_1;
    local_16 = *(int *)(pcVar4 + 0xb3);
    if (local_16 != 0) {
      iStack_4 = (int)((ulong)*(undefined4 *)(pcVar4 + 0xbe) >> 0x10);
      local_6 = (int)*(undefined4 *)(pcVar4 + 0xbe);
      iStack_8 = (int)((ulong)*(undefined4 *)(pcVar4 + 0xc6) >> 0x10);
      local_a = (int)*(undefined4 *)(pcVar4 + 0xc6);
      iVar7 = (int)((ulong)*(undefined4 *)(pcVar4 + 0xc2) >> 0x10);
      iVar2 = (int)*(undefined4 *)(pcVar4 + 0xc2);
      uVar1 = *(undefined4 *)(pcVar4 + 0xca);
      (pcVar4 + 0xbe)[0] = '\0';
      (pcVar4 + 0xbe)[1] = '\0';
      (pcVar4 + 0xc0)[0] = '\0';
      (pcVar4 + 0xc0)[1] = '\0';
      (pcVar4 + 0xc2)[0] = '\0';
      (pcVar4 + 0xc2)[1] = '\0';
      (pcVar4 + 0xc4)[0] = '\0';
      (pcVar4 + 0xc4)[1] = '\0';
      uVar5 = (undefined2)param_2;
      uVar8 = (undefined2)((ulong)param_2 >> 0x10);
      if (*(int *)0x0 < *(int *)(pcVar4 + 0xb3)) {
        local_c = 2;
        do {
          if (local_c == 0) {
            uVar3 = DESING_18_JAN_85_04c0(uVar5,uVar8);
            return uVar3;
          }
          DEFR14_24_APR_84_0002(local_6,iStack_4);
          DEFR13_24_APR_84_0002(local_6,iStack_4);
          local_c = FUN_002b_0413(&local_a,unaff_SS,&local_6,unaff_SS,pcVar4,uVar6,uVar5,uVar8);
        } while (local_c < 0x8000);
        return local_c;
      }
      local_c = 2;
      while ((0 < local_16 && (local_c != 0))) {
        if ((iStack_4 == iVar7 && local_6 == iVar2) &&
           (iStack_8 == (int)((ulong)uVar1 >> 0x10) && local_a == (int)uVar1)) {
          uVar3 = FUN_002b_0088(0xfffe,0,iVar2,iVar7,pcVar4,uVar6,uVar5,uVar8);
        }
        else {
          uVar3 = DEDR02_13_MAY_84_0002(0xfffe,0,local_6,iStack_4,uVar5,uVar8);
        }
        if ((int)uVar3 < 0) {
          return uVar3;
        }
        local_c = FUN_002b_0413(&local_a,unaff_SS,&local_6,unaff_SS,pcVar4,uVar6,uVar5,uVar8);
        if ((int)local_c < 0) {
          return local_c;
        }
        local_16 = local_16 + -1;
      }
    }
  }
  return 2;
}


// ---- FUN_002b_0909 @ 002b:0909

undefined2 FUN_002b_0909(undefined4 param_1,undefined4 param_2)

{
  undefined4 uVar1;
  undefined2 uVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 unaff_DS;
  undefined2 uVar9;
  
  uVar1 = *(undefined4 *)((int)param_2 + 2);
  uVar6 = (undefined2)((ulong)uVar1 >> 0x10);
  iVar3 = (int)uVar1;
  OFORMT_015b(0x12,0xc,unaff_DS,(int)*(undefined4 *)(iVar3 + 0x6a),
              (int)((ulong)*(undefined4 *)(iVar3 + 0x6a) >> 0x10));
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  if (*(char *)(iVar4 + 0xb5) == '\x03') {
    uVar8 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 0x6a) >> 0x10);
    uVar5 = (undefined2)*(undefined4 *)(iVar3 + 0x6a);
    uVar9 = 0x1e;
    uVar2 = 8;
  }
  else {
    if (*(char *)(iVar4 + 0xb5) == '\x02') {
      uVar8 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 0x6a) >> 0x10);
      uVar5 = (undefined2)*(undefined4 *)(iVar3 + 0x6a);
      uVar9 = 0x26;
    }
    else {
      if (*(char *)(iVar4 + 0xb5) != '\x04') {
        if (*(char *)(iVar4 + 0xb5) == '\x01') {
          uVar8 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 0x6a) >> 0x10);
          uVar5 = (undefined2)*(undefined4 *)(iVar3 + 0x6a);
          uVar9 = 0x3a;
          uVar2 = 6;
        }
        else if (*(char *)(iVar4 + 0xb5) == '\x05') {
          uVar8 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 0x6a) >> 0x10);
          uVar5 = (undefined2)*(undefined4 *)(iVar3 + 0x6a);
          uVar9 = 0x40;
          uVar2 = 0x13;
        }
        else if (*(char *)(iVar4 + 0xb5) == '\a') {
          uVar8 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 0x6a) >> 0x10);
          uVar5 = (undefined2)*(undefined4 *)(iVar3 + 0x6a);
          uVar9 = 0x53;
          uVar2 = 5;
        }
        else {
          uVar8 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 0x6a) >> 0x10);
          uVar5 = (undefined2)*(undefined4 *)(iVar3 + 0x6a);
          uVar9 = 0x58;
          uVar2 = 0xb;
        }
        goto LAB_002b_09f3;
      }
      uVar8 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 0x6a) >> 0x10);
      uVar5 = (undefined2)*(undefined4 *)(iVar3 + 0x6a);
      uVar9 = 0x30;
    }
    uVar2 = 10;
  }
LAB_002b_09f3:
  OFORMT_015b(uVar2,uVar9,unaff_DS,uVar5,uVar8);
  if (*(char *)(iVar4 + 0x5a) == '\0') {
    *(int *)0x3 = iVar4 + 0x5b;
    *(undefined2 *)0x5 = uVar7;
    *(int *)0x8 = iVar4 + 0x5d;
    *(undefined2 *)0xa = uVar7;
    *(undefined1 *)0x2 = 2;
    *(undefined1 *)0x7 = 2;
    uVar9 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 0x6a) >> 0x10);
    uVar7 = (undefined2)*(undefined4 *)(iVar3 + 0x6a);
    uVar5 = 99;
    uVar6 = 0x16;
    uVar8 = 2;
  }
  else {
    if (*(char *)(iVar4 + 0x5a) == '\x05') {
      *(int *)0x3 = iVar4 + 0x5f;
      *(undefined2 *)0x5 = uVar7;
      *(undefined1 *)0x2 = *(undefined1 *)(iVar4 + 0xaf);
      uVar9 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 0x6a) >> 0x10);
      uVar7 = (undefined2)*(undefined4 *)(iVar3 + 0x6a);
      uVar5 = 0x8c;
      uVar6 = 9;
    }
    else {
      if (*(char *)(iVar4 + 0x5a) != '\x03') {
        if (*(char *)(iVar4 + 0x5a) == '\x06') {
          OFORMT_015b(8,0x84,unaff_DS,(int)*(undefined4 *)(iVar3 + 0x6a),
                      (int)((ulong)*(undefined4 *)(iVar3 + 0x6a) >> 0x10));
          return 2;
        }
        return 0xfe6e;
      }
      *(int *)0x3 = iVar4 + 0x5f;
      *(undefined2 *)0x5 = uVar7;
      *(undefined1 *)0x2 = *(undefined1 *)(iVar4 + 0xaf);
      uVar9 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 0x6a) >> 0x10);
      uVar7 = (undefined2)*(undefined4 *)(iVar3 + 0x6a);
      uVar5 = 0x79;
      uVar6 = 0xb;
    }
    uVar8 = 1;
  }
  OFORMT_08ca(2,unaff_DS,uVar8,uVar6,uVar5,unaff_DS,uVar7,uVar9);
  return 2;
}


// ---- FUN_002b_0ae2 @ 002b:0ae2

undefined2 FUN_002b_0ae2(int param_1)

{
  undefined4 uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined4 in_stack_0000000a;
  undefined2 uVar6;
  
  uVar1 = *(undefined4 *)((int)in_stack_0000000a + 2);
  uVar4 = (undefined2)((ulong)uVar1 >> 0x10);
  iVar2 = (int)uVar1;
  *(int *)0x3 = (int)&stack0x0004;
  *(undefined2 *)0x5 = unaff_SS;
  *(undefined1 *)0x2 = 2;
  if (param_1 == -0x264) {
    uVar1 = *(undefined4 *)(iVar2 + 0x6a);
    uVar5 = (undefined2)((ulong)uVar1 >> 0x10);
    uVar3 = (undefined2)uVar1;
    uVar6 = 0xa3;
    uVar4 = 0x24;
  }
  else {
    uVar1 = *(undefined4 *)(iVar2 + 0x6a);
    uVar5 = (undefined2)((ulong)uVar1 >> 0x10);
    uVar3 = (undefined2)uVar1;
    uVar6 = 0x95;
    uVar4 = 0xe;
  }
  OFORMT_0922(2,unaff_DS,1,uVar4,uVar6,unaff_DS,uVar3,uVar5);
  return 2;
}


// ---- FUN_002b_0b47 @ 002b:0b47

uint FUN_002b_0b47(char *param_1,undefined4 param_2)

{
  char *pcVar1;
  char *pcVar2;
  undefined4 uVar3;
  uint uVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  char *pcVar8;
  char *pcVar9;
  char *pcVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined1 uVar13;
  bool bVar14;
  undefined2 local_8;
  int local_6;
  undefined2 uStack_4;
  
  uVar11 = (undefined2)((ulong)param_2 >> 0x10);
  iVar7 = (int)param_2;
  uStack_4 = (undefined2)((ulong)*(undefined4 *)(iVar7 + 0x24) >> 0x10);
  local_6 = (int)*(undefined4 *)(iVar7 + 0x24);
  uVar3 = *(undefined4 *)(iVar7 + 2);
  pcVar8 = (char *)param_1;
  uVar12 = (undefined2)((ulong)param_1 >> 0x10);
  uVar13 = false;
  if (*param_1 == -1) {
    uVar4 = FUN_002b_079e(pcVar8,uVar12,iVar7,uVar11);
    uVar13 = uVar4 == 0xffff;
    if (0x7fff < uVar4) {
      return uVar4;
    }
  }
  DEHK08_12_JUL_83_0002(local_6,uStack_4);
  pcVar9 = (char *)(local_6 + *(int *)(local_6 + 6) + 8);
  pcVar10 = (char *)0x103;
  iVar5 = 1;
  do {
    iVar6 = iVar5;
    iVar5 = iVar6;
    if (iVar6 == 0) goto LAB_002b_0bb3;
    do {
      if (iVar5 == 0) break;
      iVar5 = iVar5 + -1;
      pcVar2 = pcVar10;
      pcVar10 = pcVar10 + 1;
      pcVar1 = pcVar9;
      pcVar9 = pcVar9 + 1;
      uVar13 = *pcVar1 == *pcVar2;
    } while ((bool)uVar13);
  } while ((bool)uVar13);
  iVar6 = iVar6 - iVar5;
LAB_002b_0bb3:
  bVar14 = iVar6 == 0;
  if (bVar14) {
    pcVar8[0xb5] = '\x03';
  }
  else {
    pcVar9 = (char *)(local_6 + *(int *)(local_6 + 6) + 8);
    pcVar10 = (char *)0x104;
    iVar5 = 2;
    do {
      iVar6 = iVar5;
      iVar5 = iVar6;
      if (iVar6 == 0) goto LAB_002b_0be6;
      do {
        if (iVar5 == 0) break;
        iVar5 = iVar5 + -1;
        pcVar2 = pcVar10;
        pcVar10 = pcVar10 + 1;
        pcVar1 = pcVar9;
        pcVar9 = pcVar9 + 1;
        bVar14 = *pcVar1 == *pcVar2;
      } while (bVar14);
    } while (bVar14);
    iVar6 = iVar6 - iVar5;
LAB_002b_0be6:
    if (iVar6 == 0) {
      pcVar8[0xb5] = '\a';
    }
    else {
      pcVar9 = (char *)(local_6 + *(int *)(local_6 + 6) + 8);
      pcVar10 = (char *)0x106;
      bVar14 = false;
      iVar5 = 1;
      do {
        iVar6 = iVar5;
        iVar5 = iVar6;
        if (iVar6 == 0) goto LAB_002b_0c19;
        do {
          if (iVar5 == 0) break;
          iVar5 = iVar5 + -1;
          pcVar2 = pcVar10;
          pcVar10 = pcVar10 + 1;
          pcVar1 = pcVar9;
          pcVar9 = pcVar9 + 1;
          bVar14 = *pcVar1 == *pcVar2;
        } while (bVar14);
      } while (bVar14);
      iVar6 = iVar6 - iVar5;
LAB_002b_0c19:
      if (iVar6 == 0) {
        pcVar8[0xb5] = '\x02';
      }
      else {
        pcVar9 = (char *)(local_6 + *(int *)(local_6 + 6) + 8);
        pcVar10 = (char *)0x107;
        bVar14 = false;
        iVar5 = 2;
        do {
          iVar6 = iVar5;
          iVar5 = iVar6;
          if (iVar6 == 0) goto LAB_002b_0c4c;
          do {
            if (iVar5 == 0) break;
            iVar5 = iVar5 + -1;
            pcVar2 = pcVar10;
            pcVar10 = pcVar10 + 1;
            pcVar1 = pcVar9;
            pcVar9 = pcVar9 + 1;
            bVar14 = *pcVar1 == *pcVar2;
          } while (bVar14);
        } while (bVar14);
        iVar6 = iVar6 - iVar5;
LAB_002b_0c4c:
        if (iVar6 == 0) {
          pcVar8[0xb5] = '\x01';
        }
        else {
          pcVar9 = (char *)(local_6 + *(int *)(local_6 + 6) + 8);
          pcVar10 = (char *)0x109;
          bVar14 = false;
          iVar5 = 1;
          do {
            iVar6 = iVar5;
            iVar5 = iVar6;
            if (iVar6 == 0) goto LAB_002b_0c7f;
            do {
              if (iVar5 == 0) break;
              iVar5 = iVar5 + -1;
              pcVar2 = pcVar10;
              pcVar10 = pcVar10 + 1;
              pcVar1 = pcVar9;
              pcVar9 = pcVar9 + 1;
              bVar14 = *pcVar1 == *pcVar2;
            } while (bVar14);
          } while (bVar14);
          iVar6 = iVar6 - iVar5;
LAB_002b_0c7f:
          if (iVar6 == 0) {
            pcVar8[0xb5] = '\x04';
          }
          else {
            pcVar9 = (char *)(local_6 + *(int *)(local_6 + 6) + 8);
            pcVar10 = (char *)0x10a;
            bVar14 = false;
            iVar5 = 1;
            do {
              iVar6 = iVar5;
              iVar5 = iVar6;
              if (iVar6 == 0) goto LAB_002b_0cb2;
              do {
                if (iVar5 == 0) break;
                iVar5 = iVar5 + -1;
                pcVar2 = pcVar10;
                pcVar10 = pcVar10 + 1;
                pcVar1 = pcVar9;
                pcVar9 = pcVar9 + 1;
                bVar14 = *pcVar1 == *pcVar2;
              } while (bVar14);
            } while (bVar14);
            iVar6 = iVar6 - iVar5;
LAB_002b_0cb2:
            if (iVar6 == 0) {
              pcVar8[0xb5] = '\x05';
            }
            else {
              if (*(int *)(local_6 + 2) != 0) {
                uVar3 = *(undefined4 *)((int)uVar3 + 0x6a);
                OFORMT_017f(0x3c,199,unaff_DS,(int)uVar3,(int)((ulong)uVar3 >> 0x10));
              }
              pcVar8[0xb5] = -1;
            }
          }
        }
      }
    }
  }
  if (*param_1 == -1) {
    FUN_002b_0909(pcVar8,uVar12,iVar7,uVar11);
    uVar4 = FUN_002b_056e(&local_8,unaff_SS,0x7fff,pcVar8,uVar12,iVar7,uVar11);
    if ((0x7fff < uVar4) && (uVar4 != 0xfd9c)) {
      return uVar4;
    }
    *(undefined2 *)(pcVar8 + 0xb3) = local_8;
    uVar4 = FUN_002b_0ae2(uVar4,local_8,pcVar8,uVar12,iVar7,uVar11);
    if (0x7fff < uVar4) {
      return uVar4;
    }
  }
  else {
    (pcVar8 + 0xbe)[0] = '\0';
    (pcVar8 + 0xbe)[1] = '\0';
    (pcVar8 + 0xc0)[0] = '\0';
    (pcVar8 + 0xc0)[1] = '\0';
  }
  return 2;
}


// ---- FUN_002b_0d6e @ 002b:0d6e

uint FUN_002b_0d6e(char *param_1,undefined4 param_2)

{
  char *pcVar1;
  char *pcVar2;
  char cVar3;
  uint uVar4;
  int iVar5;
  int iVar6;
  char *pcVar7;
  char *pcVar8;
  char *pcVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 unaff_SS;
  undefined2 local_14;
  undefined4 local_12;
  undefined4 local_e;
  int local_a;
  undefined2 uStack_8;
  int local_6;
  undefined2 uStack_4;
  
  uVar10 = (undefined2)((ulong)param_2 >> 0x10);
  iVar6 = (int)param_2;
  uStack_4 = (undefined2)((ulong)*(undefined4 *)(iVar6 + 2) >> 0x10);
  local_6 = (int)*(undefined4 *)(iVar6 + 2);
  uStack_8 = (undefined2)((ulong)*(undefined4 *)(iVar6 + 0x24) >> 0x10);
  local_a = (int)*(undefined4 *)(iVar6 + 0x24);
  local_e = 0;
  cVar3 = *(char *)(local_6 + 0x28);
  uVar11 = (undefined2)((ulong)param_1 >> 0x10);
  pcVar7 = (char *)param_1;
  uVar4 = DEFI22_08_MAY_84_0267
                    (*(undefined2 *)(pcVar7 + 0xb5),&local_12,unaff_SS,&local_e,unaff_SS,0,0,cVar3,
                     local_6 + 0x20,uStack_4,iVar6,uVar10);
  pcVar7[0x5a] = cVar3;
  *(undefined2 *)(pcVar7 + 0x5b) = *(undefined2 *)(local_6 + 0x20);
  *(undefined2 *)(pcVar7 + 0x5d) = *(undefined2 *)(local_6 + 0x22);
  (pcVar7 + 0xaf)[0] = 'P';
  (pcVar7 + 0xaf)[1] = '\0';
  if (*(uint *)(local_a + 2) < 0x50) {
    *(uint *)(pcVar7 + 0xaf) = *(uint *)(local_a + 2);
  }
  pcVar8 = (char *)(local_a + *(int *)(local_a + 6) + 8);
  pcVar9 = pcVar7 + 0x5f;
  for (iVar5 = *(int *)(pcVar7 + 0xaf); iVar5 != 0; iVar5 = iVar5 + -1) {
    pcVar2 = pcVar9;
    pcVar9 = pcVar9 + 1;
    pcVar1 = pcVar8;
    pcVar8 = pcVar8 + 1;
    *pcVar2 = *pcVar1;
  }
  iVar5 = (int)((ulong)local_e >> 0x10);
  if (iVar5 != 0 || (int)local_e != 0) {
    *(undefined2 *)(pcVar7 + 0xb1) = *(undefined2 *)((int)local_e + 3);
  }
  FUN_002b_0909(pcVar7,uVar11,iVar6,uVar10);
  if (uVar4 < 0x8000) {
    if ((pcVar7[0xb5] == -1) || (pcVar7[0xb5] == *(char *)((int)local_e + 5))) goto LAB_002b_0ec5;
  }
  else {
    local_14 = 0;
    FUN_002b_0ae2(2,0,pcVar7,uVar11,iVar6,uVar10);
    if (cVar3 != '\0') {
      return 2;
    }
    pcVar7[0x5a] = '\x06';
    FUN_002b_0909(pcVar7,uVar11,iVar6,uVar10);
  }
  local_e = 0;
  local_12 = 0;
LAB_002b_0ec5:
  if ((*param_1 != -1) || (uVar4 = FUN_002b_079e(pcVar7,uVar11,iVar6,uVar10), -1 < (int)uVar4)) {
    *param_1 = -1;
    pcVar7[1] = pcVar7[0x5a];
    *(undefined2 *)(pcVar7 + 2) = *(undefined2 *)(pcVar7 + 0x5b);
    *(undefined2 *)(pcVar7 + 4) = *(undefined2 *)(pcVar7 + 0x5d);
    *(undefined2 *)(pcVar7 + 0x58) = *(undefined2 *)(pcVar7 + 0xb1);
    iVar5 = *(int *)(pcVar7 + 0xaf);
    *(int *)(pcVar7 + 0x56) = iVar5;
    pcVar9 = pcVar7 + 0x5f;
    pcVar8 = pcVar7 + 6;
    for (; iVar5 != 0; iVar5 = iVar5 + -1) {
      pcVar2 = pcVar8;
      pcVar8 = pcVar8 + 1;
      pcVar1 = pcVar9;
      pcVar9 = pcVar9 + 1;
      *pcVar2 = *pcVar1;
    }
    *(int *)(pcVar7 + 0xbe) = (int)local_e;
    *(int *)(pcVar7 + 0xc0) = (int)((ulong)local_e >> 0x10);
    *(int *)(pcVar7 + 0xc6) = (int)local_12;
    *(int *)(pcVar7 + 200) = (int)((ulong)local_12 >> 0x10);
    (pcVar7 + 0xc2)[0] = '\0';
    (pcVar7 + 0xc2)[1] = '\0';
    (pcVar7 + 0xc4)[0] = '\0';
    (pcVar7 + 0xc4)[1] = '\0';
    uVar4 = FUN_002b_056e(&local_14,unaff_SS,0x7fff,pcVar7,uVar11,iVar6,uVar10);
    *(undefined2 *)(pcVar7 + 0xb3) = local_14;
    if ((uVar4 < 0x8000) || (uVar4 == 0xfd9c)) {
      uVar4 = FUN_002b_0ae2(uVar4,local_14,pcVar7,uVar11,iVar6,uVar10);
    }
  }
  return uVar4;
}


// ---- FUN_002b_0fa6 @ 002b:0fa6

int FUN_002b_0fa6(char *param_1,undefined4 param_2)

{
  int iVar1;
  int iVar2;
  char *pcVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  char local_13;
  int local_e;
  int local_a;
  int iStack_8;
  int local_6;
  int iStack_4;
  
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  iVar1 = (int)param_2;
  uVar5 = (undefined2)((ulong)*(undefined4 *)(iVar1 + 0x24) >> 0x10);
  iVar2 = (int)*(undefined4 *)(iVar1 + 0x24);
  pcVar3 = (char *)param_1;
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  if (*(int *)(iVar2 + 2) == 0) {
    if ((*param_1 == '\0') || (*(int *)(pcVar3 + 0xb3) == 0)) {
      return -0x191;
    }
    iStack_4 = (int)((ulong)*(undefined4 *)(pcVar3 + 0xc2) >> 0x10);
    local_6 = (int)*(undefined4 *)(pcVar3 + 0xc2);
    iStack_8 = (int)((ulong)*(undefined4 *)(pcVar3 + 0xca) >> 0x10);
    local_a = (int)*(undefined4 *)(pcVar3 + 0xca);
    iVar2 = FUN_002b_0413(&local_a,unaff_SS,&local_6,unaff_SS,pcVar3,uVar6,iVar1,uVar4);
    if (iVar2 < 0) {
      return iVar2;
    }
    if (iVar2 == 0) {
      iStack_4 = (int)((ulong)*(undefined4 *)(pcVar3 + 0xbe) >> 0x10);
      local_6 = (int)*(undefined4 *)(pcVar3 + 0xbe);
      iStack_8 = (int)((ulong)*(undefined4 *)(pcVar3 + 0xc6) >> 0x10);
      local_a = (int)*(undefined4 *)(pcVar3 + 0xc6);
      local_e = 1;
    }
    else {
      local_e = *(int *)(pcVar3 + 0xce) + 1;
    }
    if (((int)((ulong)*(undefined4 *)(pcVar3 + 0xc2) >> 0x10) != iStack_4 ||
         (int)*(undefined4 *)(pcVar3 + 0xc2) != local_6) ||
       ((int)((ulong)*(undefined4 *)(pcVar3 + 0xca) >> 0x10) != iStack_8 ||
        (int)*(undefined4 *)(pcVar3 + 0xca) != local_a)) {
      iVar2 = FUN_002b_0088(0,0,(int)*(undefined4 *)(pcVar3 + 0xc2),
                            (int)((ulong)*(undefined4 *)(pcVar3 + 0xc2) >> 0x10),pcVar3,uVar6,iVar1,
                            uVar4);
      if (iVar2 < 0) {
        return iVar2;
      }
      iVar2 = DEDR02_13_MAY_84_0002
                        (0xfffe,0x4000,(int)*(undefined4 *)(pcVar3 + 0xc2),
                         (int)((ulong)*(undefined4 *)(pcVar3 + 0xc2) >> 0x10),iVar1,uVar4);
      if (-1 < iVar2) {
        iVar2 = FUN_002b_0088(0xfffe,0x6000,local_6,iStack_4,pcVar3,uVar6,iVar1,uVar4);
        if (-1 < iVar2) {
          if (*(int *)(pcVar3 + 0xb3) < local_e) {
            *(int *)(pcVar3 + 0xb3) = local_e;
          }
          *(int *)(pcVar3 + 0xce) = local_e;
          iVar1 = FUN_002b_0297(local_6,iStack_4,pcVar3,uVar6,iVar1,uVar4);
          *(int *)(pcVar3 + 0xc2) = local_6;
          *(int *)(pcVar3 + 0xc4) = iStack_4;
          *(int *)(pcVar3 + 0xca) = local_a;
          *(int *)(pcVar3 + 0xcc) = iStack_8;
          return iVar1;
        }
        return iVar2;
      }
      return iVar2;
    }
  }
  else {
    DEHK08_12_JUL_83_0002(iVar2,uVar5);
    if (*(char *)(iVar2 + *(int *)(iVar2 + 6) + 8) == 'B') {
      local_13 = -1;
    }
    else {
      if (*(char *)(iVar2 + *(int *)(iVar2 + 6) + 8) != 'L') {
        return 2;
      }
      local_13 = '\0';
    }
    if (pcVar3[0xd0] != local_13) {
      iVar2 = FUN_002b_0088(0,0,(int)*(undefined4 *)(pcVar3 + 0xc2),
                            (int)((ulong)*(undefined4 *)(pcVar3 + 0xc2) >> 0x10),pcVar3,uVar6,iVar1,
                            uVar4);
      if (iVar2 < 0) {
        return iVar2;
      }
      pcVar3[0xd0] = local_13;
      iVar1 = FUN_002b_0088(0xfffe,0x6000,(int)*(undefined4 *)(pcVar3 + 0xc2),
                            (int)((ulong)*(undefined4 *)(pcVar3 + 0xc2) >> 0x10),pcVar3,uVar6,iVar1,
                            uVar4);
      if (iVar1 < 0) {
        return iVar1;
      }
    }
  }
  return 2;
}


// ---- FUN_002b_11da @ 002b:11da

undefined2 FUN_002b_11da(char *param_1,undefined4 param_2)

{
  undefined2 uVar1;
  
  if (*param_1 == '\0') {
    uVar1 = 2;
  }
  else {
    uVar1 = FUN_002b_079e((char *)param_1,(int)((ulong)param_1 >> 0x10),(int)param_2,
                          (int)((ulong)param_2 >> 0x10));
  }
  return uVar1;
}


// ---- FUN_002b_11fc @ 002b:11fc

undefined2 FUN_002b_11fc(char *param_1,undefined4 param_2)

{
  undefined2 uVar1;
  char *pcVar2;
  undefined2 uVar3;
  
  if (*param_1 == '\0') {
    uVar1 = 2;
  }
  else {
    uVar1 = (undefined2)((ulong)param_2 >> 0x10);
    uVar3 = (undefined2)((ulong)param_1 >> 0x10);
    pcVar2 = (char *)param_1;
    FUN_002b_079e(pcVar2,uVar3,(int)param_2,uVar1);
    uVar1 = DESCR1_06_MAR_84_0a22
                      (*(undefined2 *)(pcVar2 + 0xb8),*(undefined2 *)(pcVar2 + 0xb6),(int)param_2,
                       uVar1);
  }
  return uVar1;
}


// ---- DEFINC_11_MAY_84_124f @ 002b:124f

void __stdcall16far DEFINC_11_MAY_84_124f(undefined4 param_1)

{
  undefined1 uVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  undefined1 local_d8;
  undefined1 local_d7;
  undefined1 local_d6;
  undefined2 local_d5;
  undefined2 local_d3;
  undefined2 local_81;
  undefined2 local_7f;
  undefined2 local_24;
  undefined1 local_22;
  undefined1 local_21 [8];
  undefined2 local_19;
  undefined2 local_17;
  undefined2 local_15;
  undefined2 local_13;
  undefined1 local_7;
  uint local_6;
  
  local_19 = 0;
  local_17 = 0;
  local_15 = 0;
  local_13 = 0;
  local_22 = 0xff;
  local_d7 = 0;
  local_24 = 0;
  local_7 = 0;
  local_d6 = 0;
  local_d5 = 0;
  local_d3 = 0;
  local_7f = 0;
  local_81 = 0;
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  uVar2 = (undefined2)param_1;
  local_6 = FUN_002b_0211(&local_d8,unaff_SS,local_21,unaff_SS,uVar2,uVar3);
  if (0x7fff < local_6) {
    return;
  }
  do {
    if (0x7fff < local_6) {
      DEHK07_31_OCT_83_0002(local_6,uVar2,uVar3);
    }
    EXECL_002d();
    local_6 = 2;
    uVar1 = DEINPT_08_MAY_84_0a1c(uVar2,uVar3);
                    /* WARNING: Switch is manually overridden */
    switch(uVar1) {
    default:
      SYSL_0000();
      break;
    case 2:
      local_6 = FUN_002b_0d6e(&local_d7,unaff_SS,uVar2,uVar3);
      break;
    case 4:
      local_6 = FUN_002b_0b47(&local_d7,unaff_SS,uVar2,uVar3);
      break;
    case 6:
      FUN_002b_11da(&local_d7,unaff_SS,uVar2,uVar3);
      return;
    case 7:
      FUN_002b_11fc(&local_d7,unaff_SS,uVar2,uVar3);
      return;
    case 9:
      local_6 = FUN_002b_0fa6(&local_d7,unaff_SS,uVar2,uVar3);
    }
  } while( true );
}


