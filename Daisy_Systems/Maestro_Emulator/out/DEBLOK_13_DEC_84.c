// ---- FUN_0009_0002 @ 0009:0002

int FUN_0009_0002(int *param_1,int *param_2,undefined4 param_3,undefined4 param_4)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  uint uStack_a;
  uint uStack_8;
  int iStack_6;
  int iStack_4;
  
  uVar4 = (undefined2)((ulong)param_3 >> 0x10);
  iVar2 = (int)param_3;
  DEHK05_12_JUL_83_0002(&uStack_a,unaff_SS,&iStack_4,unaff_SS,*param_2,*(undefined2 *)(iVar2 + 10));
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  DEHK05_12_JUL_83_0002
            (&uStack_8,unaff_SS,&iStack_6,unaff_SS,((int *)param_2)[1],*(undefined2 *)(iVar2 + 0xc))
  ;
  uVar6 = (undefined2)((ulong)param_4 >> 0x10);
  uVar3 = (undefined2)param_4;
  iVar1 = DEHK06_17_FEB_84_004e(uStack_a,uStack_8,iStack_6,iStack_4,uVar3,uVar6);
  if (-1 < iVar1) {
    if ((uStack_a < 2) || (uStack_8 < 2)) {
      iVar1 = -0x183;
    }
    else {
      DEDR05_06_JAN_84_0002(0xff,iVar2,uVar4,0,0,uVar3,uVar6);
      *(int *)(iVar2 + 10) = iStack_4;
      *(int *)(iVar2 + 0xc) = iStack_6;
      *param_1 = iStack_4;
      ((int *)param_1)[1] = iStack_6;
      *param_2 = iStack_4 + uStack_a + -1;
      ((int *)param_2)[1] = iStack_6 + uStack_8 + -1;
      *(uint *)(iVar2 + 0x13) = uStack_8;
      *(uint *)(iVar2 + 0x11) = uStack_a;
      DEDR06_13_DEC_83_0002(0xff,iVar2,uVar4,0,0,uVar3,uVar6);
      iVar1 = 2;
    }
  }
  return iVar1;
}


// ---- FUN_0009_00e8 @ 0009:00e8

int FUN_0009_00e8(int *param_1,int *param_2,undefined4 param_3,undefined4 param_4)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  
  uVar5 = (undefined2)((ulong)param_4 >> 0x10);
  uVar3 = (undefined2)param_4;
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  uVar7 = (undefined2)((ulong)param_3 >> 0x10);
  iVar4 = (int)param_3;
  iVar2 = DEHK06_17_FEB_84_004e
                    (*(undefined2 *)(iVar4 + 0x11),*(undefined2 *)(iVar4 + 0x13),((int *)param_2)[1]
                     ,*param_2,uVar3,uVar5);
  if (-1 < iVar2) {
    DEDR05_06_JAN_84_0002(0xff,iVar4,uVar7,0,0,uVar3,uVar5);
    iVar2 = *param_2;
    *(int *)(iVar4 + 10) = iVar2;
    iVar1 = ((int *)param_2)[1];
    *(int *)(iVar4 + 0xc) = iVar1;
    *param_1 = iVar2 + *(int *)(iVar4 + 0x11);
    ((int *)param_1)[1] = iVar1 + *(int *)(iVar4 + 0x13);
    DEDR06_13_DEC_83_0002(0xff,iVar4,uVar7,0,0,uVar3,uVar5);
    iVar2 = 2;
  }
  return iVar2;
}


// ---- FUN_0009_0181 @ 0009:0181

uint FUN_0009_0181(undefined2 *param_1,undefined2 *param_2,undefined4 *param_3,int *param_4,
                  undefined4 param_5,undefined4 param_6)

{
  int iVar1;
  undefined4 uVar2;
  int iVar3;
  uint uVar4;
  undefined2 uVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  int iVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  undefined4 local_1a;
  undefined4 local_16;
  
  uVar9 = (undefined2)((ulong)param_6 >> 0x10);
  iVar6 = (int)param_6;
  uVar10 = (undefined2)((ulong)*(undefined4 *)(iVar6 + 2) >> 0x10);
  iVar3 = (int)*(undefined4 *)(iVar6 + 2);
  iVar11 = (int)((ulong)*(undefined4 *)param_4 >> 0x10);
  iVar1 = (int)*(undefined4 *)param_4;
  uVar2 = *param_3;
  local_16 = (int *)CONCAT22(uVar10,(int *)(iVar3 + 0x1c));
  local_1a = (int *)CONCAT22(uVar10,(int *)(iVar3 + 0x18));
  uVar12 = (undefined2)((ulong)param_4 >> 0x10);
  uVar13 = (undefined2)((ulong)param_3 >> 0x10);
  uVar4 = DEFI22_08_MAY_84_0267
                    (*param_1,(undefined4 *)param_3,uVar13,(int *)param_4,uVar12,0,0,
                     *(undefined2 *)(iVar3 + 0x28),iVar3 + 0x20,uVar10,iVar6,uVar9);
  if (uVar4 < 0x8000) {
    uVar12 = (undefined2)((ulong)*(undefined4 *)param_4 >> 0x10);
    iVar8 = (int)*(undefined4 *)param_4;
    uVar13 = (undefined2)((ulong)param_5 >> 0x10);
    iVar7 = (int)param_5;
    DEDR05_06_JAN_84_0002(0xff,iVar7,uVar13,0,0,iVar6,uVar9);
    if (iVar11 != 0 || iVar1 != 0) {
      DEDR12_21_DEC_83_0002(0xfffe,iVar1,iVar11,iVar6,uVar9);
    }
    DEDR12_21_DEC_83_0002
              (0,(int)*(undefined4 *)param_4,(int)((ulong)*(undefined4 *)param_4 >> 0x10),iVar6,
               uVar9);
    *(undefined2 *)(iVar7 + 5) = ((undefined2 *)param_1)[1];
    UTARI2_0002(*(undefined2 *)(iVar8 + 1),(int)*(undefined4 *)param_4,
                (int)((ulong)*(undefined4 *)param_4 >> 0x10));
    *(undefined2 *)(iVar7 + 10) = *(undefined2 *)(iVar8 + 10);
    *(undefined2 *)(iVar7 + 0xc) = *(undefined2 *)(iVar8 + 0xc);
    *(undefined2 *)(iVar7 + 0x13) = *(undefined2 *)(iVar8 + 0x13);
    *(undefined2 *)(iVar7 + 0x11) = *(undefined2 *)(iVar8 + 0x11);
    uVar5 = DEOB04_12_JUL_83_0002(0x4000,iVar8,uVar12);
    *(undefined2 *)(iVar7 + 7) = uVar5;
    iVar1 = *(int *)(iVar8 + 10);
    *local_16 = iVar1;
    iVar11 = *(int *)(iVar8 + 0xc);
    *(int *)(iVar3 + 0x1e) = iVar11;
    *local_1a = iVar1 + *(int *)(iVar8 + 0x11) + -1;
    *(int *)(iVar3 + 0x1a) = iVar11 + *(int *)(iVar8 + 0x13) + -1;
    DEDR06_13_DEC_83_0002(0xff,iVar7,uVar13,0,0,iVar6,uVar9);
    *param_2 = 0;
    ((undefined2 *)param_2)[1] = 0;
    uVar4 = 2;
  }
  else {
    *param_4 = iVar1;
    ((int *)param_4)[1] = iVar11;
    *(int *)param_3 = (int)uVar2;
    *(undefined2 *)((int)(undefined4 *)param_3 + 2) = (int)((ulong)uVar2 >> 0x10);
  }
  return uVar4;
}


// ---- FUN_0009_034c @ 0009:034c

uint FUN_0009_034c(undefined2 *param_1,undefined2 *param_2,undefined4 *param_3,undefined4 *param_4,
                  undefined4 param_5,undefined4 param_6)

{
  int iVar1;
  int iVar2;
  int iVar3;
  uint uVar4;
  undefined2 uVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined2 unaff_SS;
  undefined4 local_1e;
  undefined4 local_1a;
  undefined1 local_12 [8];
  undefined2 local_a;
  undefined2 uStack_8;
  undefined4 local_6;
  
  uVar9 = (undefined2)((ulong)param_6 >> 0x10);
  iVar6 = (int)param_6;
  local_6 = *(undefined4 *)(iVar6 + 2);
  uVar10 = (undefined2)((ulong)local_6 >> 0x10);
  iVar3 = (int)local_6;
  uStack_8 = (undefined2)((ulong)*param_4 >> 0x10);
  local_a = (undefined2)*param_4;
  local_1a = (int *)CONCAT22(uVar10,(int *)(iVar3 + 0x1c));
  local_1e = (int *)CONCAT22(uVar10,(int *)(iVar3 + 0x18));
  uVar11 = (undefined2)((ulong)param_4 >> 0x10);
  uVar4 = DEFI22_08_MAY_84_0267
                    (*param_1,local_12,unaff_SS,(undefined4 *)param_4,uVar11,0,0,
                     *(undefined2 *)(iVar3 + 0x29),iVar3 + 0x24,uVar10,iVar6,uVar9);
  if (uVar4 < 0x8000) {
    uVar11 = (undefined2)((ulong)*param_4 >> 0x10);
    iVar8 = (int)*param_4;
    uVar12 = (undefined2)((ulong)param_5 >> 0x10);
    iVar7 = (int)param_5;
    DEDR05_06_JAN_84_0002(0xff,iVar7,uVar12,0,0,iVar6,uVar9);
    if ((int)((ulong)*param_3 >> 0x10) != 0 || (int)*param_3 != 0) {
      DEDR12_21_DEC_83_0002(0xfffe,(int)*param_3,(int)((ulong)*param_3 >> 0x10),iVar6,uVar9);
    }
    *(undefined2 *)(iVar7 + 5) = ((undefined2 *)param_1)[1];
    UTARI2_0002(*(undefined2 *)(iVar8 + 1),(int)*param_4,(int)((ulong)*param_4 >> 0x10));
    *(undefined2 *)(iVar7 + 10) = *(undefined2 *)(iVar8 + 10);
    *(undefined2 *)(iVar7 + 0xc) = *(undefined2 *)(iVar8 + 0xc);
    *(undefined2 *)(iVar7 + 0x13) = *(undefined2 *)(iVar8 + 0x13);
    *(undefined2 *)(iVar7 + 0x11) = *(undefined2 *)(iVar8 + 0x11);
    uVar5 = DEOB04_12_JUL_83_0002(0x4000,iVar8,uVar11);
    *(undefined2 *)(iVar7 + 7) = uVar5;
    iVar1 = *(int *)(iVar8 + 10);
    *local_1a = iVar1;
    iVar2 = *(int *)(iVar8 + 0xc);
    *(int *)(iVar3 + 0x1e) = iVar2;
    *local_1e = iVar1 + *(int *)(iVar8 + 0x11) + -1;
    *(int *)(iVar3 + 0x1a) = iVar2 + *(int *)(iVar8 + 0x13) + -1;
    DEDR06_13_DEC_83_0002(0xff,iVar7,uVar12,0,0,iVar6,uVar9);
    *(undefined2 *)param_3 = 0;
    *(undefined2 *)((int)(undefined4 *)param_3 + 2) = 0;
    *param_2 = 0;
    ((undefined2 *)param_2)[1] = 0;
    uVar4 = 2;
  }
  else {
    *(undefined2 *)param_4 = local_a;
    *(undefined2 *)((int)(undefined4 *)param_4 + 2) = uStack_8;
  }
  return uVar4;
}


// ---- FUN_0009_04f6 @ 0009:04f6

int FUN_0009_04f6(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  int local_8;
  int local_6;
  
  if (param_1._2_2_ == 0 && (int)param_1 == 0) {
    local_8 = 0;
  }
  else {
    local_8 = 0;
    iVar1 = 0;
    local_6 = 0;
    while (uVar2 = CONCAT11((char)((uint)iVar1 >> 8),0xff),
          DEFI07_31_OCT_83_0002(uVar2,uVar2,local_6,0,(int)param_1,param_1._2_2_), local_6 != 0) {
      if ((*(char *)(local_6 + 3) != '\x03') ||
         (iVar1 = *(int *)(local_6 + 0x14) * *(int *)(local_6 + 0x12) * 2,
         *(int *)(local_6 + iVar1 + 0x16) != -1)) {
        iVar1 = *(int *)(local_6 + 1);
        local_8 = local_8 + iVar1;
      }
    }
  }
  return local_8;
}


// ---- FUN_0009_056a @ 0009:056a

void FUN_0009_056a(undefined1 *param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  int iVar3;
  int iVar4;
  undefined1 *puVar5;
  undefined1 *puVar6;
  undefined1 *puVar7;
  undefined2 uVar8;
  undefined1 *puStack_a;
  undefined2 uStack_8;
  undefined1 *puStack_6;
  
  if (param_2._2_2_ != 0 || (int)param_2 != 0) {
    iVar4 = (int)param_2;
    UTARI2_0002(*(undefined2 *)((int)param_2 + 1),(int)param_2,param_2._2_2_);
    uVar8 = (undefined2)((ulong)param_1 >> 0x10);
    puStack_a = (undefined1 *)param_1;
    puVar5 = puStack_a;
    UTARI2_0002(*(undefined2 *)(puStack_a + 1),puStack_a,uVar8);
    DEFI07_31_OCT_83_0002(0xff,3,0,0,puStack_a,uVar8);
    UTARI2_0002(*(undefined2 *)(puStack_a + 1),puStack_a,uVar8);
    puStack_6 = (undefined1 *)0x0;
    uStack_8 = uVar8;
    while (DEFI07_31_OCT_83_0002(0xff,0xff,puStack_6,0,(int)param_2,param_2._2_2_),
          puStack_6 != (undefined1 *)0x0) {
      if (((puStack_6[3] != '\x03') ||
          (*(int *)(puStack_6 + *(int *)(puStack_6 + 0x14) * *(int *)(puStack_6 + 0x12) * 2 + 0x16)
           != -1)) && (puStack_6[3] != '\x01')) {
        puVar6 = puStack_6;
        puVar7 = puStack_a;
        for (iVar3 = *(int *)(puStack_6 + 1); iVar3 != 0; iVar3 = iVar3 + -1) {
          puVar2 = puVar7;
          puVar7 = puVar7 + 1;
          puVar1 = puVar6;
          puVar6 = puVar6 + 1;
          *puVar2 = *puVar1;
        }
        *(int *)(puStack_a + 10) =
             (*(int *)(puStack_6 + 10) - *(int *)(iVar4 + 10)) + *(int *)(puVar5 + 10);
        *(int *)(puStack_a + 0xc) =
             (*(int *)(puStack_6 + 0xc) - *(int *)(iVar4 + 0xc)) + *(int *)(puVar5 + 0xc);
        puVar6 = puStack_6;
        UTARI2_0002(*(undefined2 *)(puStack_6 + 1),puStack_a,uStack_8);
        uStack_8 = 0;
        puStack_a = puVar6;
      }
    }
  }
  return;
}


// ---- FUN_0009_0691 @ 0009:0691

undefined2
FUN_0009_0691(undefined2 param_1,undefined2 param_2,undefined4 param_3,undefined4 param_4,
             undefined4 param_5)

{
  int iVar1;
  undefined2 uVar2;
  int iVar3;
  
  uVar2 = (undefined2)((ulong)param_5 >> 0x10);
  iVar1 = (int)param_5;
  DEPG05_20_JUL_83_0002(0,0,0,0,iVar1,uVar2);
  *(undefined2 *)(iVar1 + 0xa4) = 0;
  DEDR05_06_JAN_84_0002(0xff,(int)param_4,(int)((ulong)param_4 >> 0x10),0,0,iVar1,uVar2);
  iVar3 = (int)((ulong)param_3 >> 0x10);
  if (iVar3 != 0 || (int)param_3 != 0) {
    DEDR12_21_DEC_83_0002(0xfffe,(int)param_3,iVar3,iVar1,uVar2);
  }
  return 2;
}


// ---- FUN_0009_06fd @ 0009:06fd

undefined2 FUN_0009_06fd(undefined1 *param_1,undefined4 param_2)

{
  undefined4 uVar1;
  int iVar2;
  undefined2 uVar3;
  
  uVar1 = *(undefined4 *)((int)param_2 + 0x24);
  uVar3 = (undefined2)((ulong)uVar1 >> 0x10);
  iVar2 = (int)uVar1;
  DEHK08_12_JUL_83_0002(iVar2,uVar3);
  if (*(char *)(iVar2 + *(int *)(iVar2 + 6) + 8) == 'D') {
    *param_1 = 0xff;
  }
  else {
    if (*(char *)(iVar2 + *(int *)(iVar2 + 6) + 8) != 'U') {
      return 0xfebe;
    }
    *param_1 = 0;
  }
  return 2;
}


// ---- FUN_0009_0750 @ 0009:0750

undefined2 FUN_0009_0750(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  int iVar1;
  int iVar2;
  int iVar3;
  undefined1 uVar4;
  int iVar5;
  int iVar6;
  undefined2 uVar7;
  int local_12;
  
  iVar6 = (int)((ulong)param_2 >> 0x10);
  iVar1 = (int)param_2;
  if (iVar6 == 0 && iVar1 == 0) {
    iVar6 = (int)((ulong)param_1 >> 0x10);
    iVar1 = (int)param_1;
    if (iVar6 == 0 && iVar1 == 0) {
      return 2;
    }
  }
  uVar7 = (undefined2)((ulong)param_3 >> 0x10);
  iVar2 = (int)param_3;
  iVar5 = iVar2;
  UTARI2_0002(*(undefined2 *)(iVar2 + 1),iVar2,uVar7);
  UTARI2_0002(*(undefined2 *)(iVar1 + 1),iVar1,iVar6);
  iVar3 = 0;
  local_12 = 0;
  do {
    uVar4 = (undefined1)((uint)iVar3 >> 8);
    DEFI07_31_OCT_83_0002(CONCAT11(uVar4,0xff),CONCAT11(uVar4,8),local_12,0,iVar2,uVar7);
    if (local_12 == 0) {
      return 2;
    }
    if ((*(int *)(iVar5 + 10) == *(int *)(local_12 + 10)) ||
       (*(int *)(iVar5 + 10) + *(int *)(iVar1 + 0x11) + -1 == *(int *)(local_12 + 10))) {
      if (((*(int *)(iVar5 + 0x13) + *(int *)(iVar5 + 0xc)) - 1U <= *(uint *)(local_12 + 0xc)) &&
         (*(uint *)(local_12 + 0xc) <= (*(int *)(iVar5 + 0xc) + *(int *)(iVar1 + 0x13)) - 1U)) {
        return 0xfe1d;
      }
    }
    if ((*(int *)(iVar5 + 0xc) == *(int *)(local_12 + 0xc)) ||
       (*(int *)(iVar5 + 0xc) + *(int *)(iVar1 + 0x13) + -1 == *(int *)(local_12 + 0xc))) {
      if (((*(int *)(iVar5 + 0x11) + *(int *)(iVar5 + 10)) - 1U <= *(uint *)(local_12 + 10)) &&
         (*(uint *)(local_12 + 10) <= (*(int *)(iVar5 + 10) + *(int *)(iVar1 + 0x11)) - 1U)) {
        return 0xfe1d;
      }
    }
    if (*(int *)(iVar1 + 0x11) + *(int *)(iVar5 + 10) + -1 == *(int *)(local_12 + 10)) {
      *(int *)(local_12 + 10) = *(int *)(iVar5 + 10) + *(int *)(iVar5 + 0x11) + -1;
    }
    iVar3 = *(int *)(iVar1 + 0x13) + *(int *)(iVar5 + 0xc) + -1;
    if (iVar3 == *(int *)(local_12 + 0xc)) {
      *(int *)(local_12 + 0xc) = *(int *)(iVar5 + 0xc) + *(int *)(iVar5 + 0x13) + -1;
    }
  } while( true );
}


// ---- FUN_0009_08b0 @ 0009:08b0

uint FUN_0009_08b0(undefined2 *param_1,char param_2,undefined4 param_3,undefined4 param_4,
                  undefined1 *param_5,undefined1 *param_6,undefined4 param_7)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  int iVar3;
  int iVar4;
  undefined1 *puVar5;
  int iVar6;
  int iVar7;
  undefined1 *puVar9;
  undefined2 *puVar10;
  char *pcVar11;
  undefined2 uVar12;
  int iVar14;
  undefined2 uVar15;
  undefined2 uVar16;
  undefined2 uVar17;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined1 auStack_45 [20];
  char cStack_31;
  uint uStack_30;
  int iStack_2e;
  uint uStack_2c;
  int iStack_2a;
  undefined2 uStack_28;
  uint uStack_26;
  undefined2 uStack_22;
  uint uStack_20;
  undefined1 auStack_1a [4];
  undefined1 *puStack_16;
  undefined1 *puStack_12;
  undefined2 uStack_10;
  undefined1 *puStack_e;
  undefined2 *puStack_a;
  char *pcStack_6;
  undefined1 *puVar8;
  undefined2 uVar13;
  
  iVar7 = (int)param_7;
  uVar12 = (undefined2)((ulong)param_7 >> 0x10);
  puVar8 = (undefined1 *)param_6;
  uVar13 = (undefined2)((ulong)param_6 >> 0x10);
  uVar16 = (undefined2)param_4;
  uVar17 = (undefined2)((ulong)param_4 >> 0x10);
  if ((param_2 == -1) && (param_5._2_2_ != 0 || (undefined1 *)param_5 != (undefined1 *)0x0)) {
    DEDR05_06_JAN_84_0002(0xff,puVar8,uVar13,0,0,iVar7,uVar12);
    uStack_30 = DEDLTE_01_JUN_84_16a1
                          (uVar16,uVar17,(undefined1 *)param_5,param_5._2_2_,iVar7,uVar12);
    if (uStack_30 < 0x8000) {
      return uStack_30;
    }
    DEDR06_13_DEC_83_0002(0xff,puVar8,uVar13,0,0,iVar7,uVar12);
    return uStack_30;
  }
  puStack_e = param_5;
  pcStack_6 = (char *)*(undefined4 *)(iVar7 + 2);
  _iStack_2a = CONCAT22(uVar12,iVar7 + 0x9c);
  uStack_22 = 0;
  iVar3 = (int)param_3;
  iVar14 = (int)((ulong)param_3 >> 0x10);
  if (param_5._2_2_ == 0 && (undefined1 *)param_5 == (undefined1 *)0x0) {
    if (iVar14 == 0 && iVar3 == 0) {
      uStack_20 = 0x16;
    }
    else {
      uStack_20 = FUN_0009_04f6(iVar3,iVar14);
    }
  }
  else {
    iVar6 = *(int *)((undefined1 *)param_5 + 6) - *(int *)((undefined1 *)param_5 + 1);
    iVar4 = DEFR07_31_OCT_83_0002((undefined1 *)param_5,param_5._2_2_);
    uStack_20 = iVar6 - iVar4;
  }
  if ((*pcStack_6 == -1) && (param_5._2_2_ == 0 && (undefined1 *)param_5 == (undefined1 *)0x0)) {
    uStack_22 = 0x14;
    iVar4 = DEFR09_13_JAN_84_0002(&uStack_22,unaff_SS,auStack_45,unaff_SS,*param_1,iVar7,uVar12);
    if (iVar4 < 2) {
      FUN_0009_0691(uVar16,uVar17,(undefined1 *)param_5,param_5._2_2_,puVar8,uVar13,iVar7,uVar12);
      return 0xfecd;
    }
    uStack_26 = DECNFG_21_JUN_84_0239(&uStack_2c,unaff_SS,0x57,0x6e,unaff_DS,iVar7,uVar12);
    if ((int)uStack_26 < 0) {
      return uStack_26;
    }
    uStack_2c = uStack_2c & 0xbfff;
    iVar4 = DEOB08_12_JUL_83_0002(uStack_22);
    uStack_20 = uStack_20 + iVar4;
  }
  if (param_5._2_2_ == 0 && (undefined1 *)param_5 == (undefined1 *)0x0) {
    iStack_2e = DEFR06_12_JUL_83_0002(*param_1,iVar7,uVar12);
    if (iStack_2e == 0) {
      return 0xfebc;
    }
  }
  else {
    iStack_2e = *(int *)((undefined1 *)puStack_e + 3);
  }
  uStack_26 = DEFR04_16_APR_84_06cf
                        (iStack_2e,&puStack_16,unaff_SS,auStack_1a,unaff_SS,uStack_20,iVar7,uVar12);
  if (1 < (int)uStack_26) {
    *(undefined2 *)((int)_iStack_2a + 8) = 1;
    uVar15 = (undefined2)((ulong)puStack_16 >> 0x10);
    puVar9 = (undefined1 *)puStack_16;
    *puStack_16 = 4;
    puVar9[5] = *(undefined1 *)param_1;
    *(undefined2 *)(puVar9 + 8) = *(undefined2 *)(puVar8 + 10);
    *(undefined2 *)(puVar9 + 10) = *(undefined2 *)(puVar8 + 0xc);
    *(undefined2 *)(puVar9 + 0xc) = *(undefined2 *)(puVar8 + 0x13);
    *(undefined2 *)(puVar9 + 0xe) = *(undefined2 *)(puVar8 + 0x11);
    uVar15 = DEOB04_12_JUL_83_0002(0,puVar8,uVar13);
    *(undefined2 *)(puVar8 + 7) = uVar15;
    uVar15 = (undefined2)((ulong)puStack_16 >> 0x10);
    puVar5 = (undefined1 *)puStack_16;
    UTARI2_0002(*(undefined2 *)(puVar5 + 1),puVar5,uVar15);
    puVar9 = puVar8;
    for (iVar4 = *(int *)(puVar8 + 1); iVar4 != 0; iVar4 = iVar4 + -1) {
      puVar2 = puVar5;
      puVar5 = puVar5 + 1;
      puVar1 = puVar9;
      puVar9 = puVar9 + 1;
      *puVar2 = *puVar1;
    }
    if ((param_5._2_2_ != 0 || (undefined1 *)param_5 != (undefined1 *)0x0) && (0x16 < uStack_20)) {
      uVar15 = (undefined2)((ulong)puStack_e >> 0x10);
      puVar5 = (undefined1 *)puStack_e;
      UTARI2_0002(*(int *)(puVar5 + 1) + 0x16,(undefined1 *)param_5,param_5._2_2_);
      puVar9 = puVar5;
      UTARI2_0002(*(int *)((undefined1 *)puStack_e + 1) + *(int *)(puVar8 + 1),
                  (undefined1 *)puStack_16,(int)((ulong)puStack_16 >> 0x10));
      for (iVar4 = uStack_20 - *(int *)(puVar8 + 1); iVar4 != 0; iVar4 = iVar4 + -1) {
        puVar2 = puVar5;
        puVar5 = puVar5 + 1;
        puVar1 = puVar9;
        puVar9 = puVar9 + 1;
        *puVar2 = *puVar1;
      }
    }
    puStack_a = (undefined2 *)*(undefined4 *)(iVar7 + 0x9c);
    uVar15 = (undefined2)((ulong)puStack_a >> 0x10);
    puVar10 = (undefined2 *)puStack_a;
    if (param_5._2_2_ == 0 && (undefined1 *)param_5 == (undefined1 *)0x0) {
      *puStack_a = 0;
      puVar10[1] = 0;
      puVar10[2] = 0;
      puVar10[3] = 0;
    }
    else {
      *puStack_a = (undefined1 *)param_5;
      puVar10[1] = param_5._2_2_;
      puVar10[2] = uVar16;
      puVar10[3] = uVar17;
      DEOB01_31_OCT_83_0118
                ((undefined1 *)puStack_16,(int)((ulong)puStack_16 >> 0x10),(undefined1 *)param_5,
                 param_5._2_2_);
    }
    uVar16 = (undefined2)((ulong)puStack_16 >> 0x10);
    puVar9 = (undefined1 *)puStack_16;
    uVar17 = (undefined2)((ulong)puStack_a >> 0x10);
    puVar10 = (undefined2 *)puStack_a;
    puVar10[4] = puVar9;
    puVar10[5] = uVar16;
    puVar10[6] = auStack_1a._0_2_;
    puVar10[7] = auStack_1a._2_2_;
    if (*pcStack_6 == -1) {
      if (param_5._2_2_ == 0 && (undefined1 *)param_5 == (undefined1 *)0x0) {
        puVar5 = puVar8;
        UTARI2_0002(*(int *)(puVar9 + 1) + *(int *)(puVar8 + 1),puVar9,uVar16);
        _puStack_12 = (undefined1 *)CONCAT22(uVar13,puVar5);
        DEFR10_12_JUL_83_0002
                  (puVar5,uVar13,(undefined1 *)puStack_16,(int)((ulong)puStack_16 >> 0x10),uStack_22
                   ,auStack_45,unaff_SS);
        *(uint *)((undefined1 *)_puStack_12 + 7) = uStack_2c;
      }
      FUN_0009_056a((undefined1 *)puStack_16,(int)((ulong)puStack_16 >> 0x10),iVar3,iVar14);
      uVar16 = (undefined2)((ulong)puStack_16 >> 0x10);
      uStack_30 = DEFR12_12_JUL_83_0002
                            ((undefined1 *)puStack_16 + 8,uVar16,(undefined1 *)puStack_16,uVar16,
                             iVar7,uVar12);
      uStack_26 = FUN_0009_0750(iVar3,iVar14,(undefined1 *)param_5,param_5._2_2_,
                                (undefined1 *)puStack_16,(int)((ulong)puStack_16 >> 0x10));
      if (((int)uStack_26 < 0) || (0x7fff < uStack_30)) {
        DEPG05_20_JUL_83_0002(0,0,0,0,iVar7,uVar12);
        *(undefined2 *)((int)_iStack_2a + 8) = 0;
        *(undefined2 *)(puVar8 + 7) = ((undefined2 *)param_1)[2];
        return uStack_26;
      }
      uStack_26 = DEDLTE_01_JUN_84_0e00
                            (3,(undefined1 *)puStack_16,(int)((ulong)puStack_16 >> 0x10),iVar7,
                             uVar12);
      if ((int)uStack_26 < 0) {
        return uStack_26;
      }
      uVar16 = (undefined2)((ulong)pcStack_6 >> 0x10);
      cStack_31 = ((char *)pcStack_6)[3];
      ((char *)pcStack_6)[3] = '\x01';
      uStack_26 = DEDLTE_01_JUN_84_0e00
                            (4,(undefined1 *)puStack_16,(int)((ulong)puStack_16 >> 0x10),iVar7,
                             uVar12);
      ((char *)pcStack_6)[3] = cStack_31;
      if ((int)uStack_26 < 0) {
        return uStack_26;
      }
      DEDR05_06_JAN_84_0002(0xff,puVar8,uVar13,0,0,iVar7,uVar12);
    }
    else {
      DEDR05_06_JAN_84_0002(0xff,puVar8,uVar13,0,0,iVar7,uVar12);
      DEDR12_21_DEC_83_0002
                (0,(undefined1 *)puStack_16,(int)((ulong)puStack_16 >> 0x10),iVar7,uVar12);
      DEDR12_21_DEC_83_0002
                (0xfffe,(undefined1 *)puStack_16,(int)((ulong)puStack_16 >> 0x10),iVar7,uVar12);
    }
    uVar16 = (undefined2)((ulong)pcStack_6 >> 0x10);
    pcVar11 = (char *)pcStack_6;
    *(undefined1 **)(pcVar11 + 0x2a) = (undefined1 *)puStack_16;
    *(int *)(pcVar11 + 0x2c) = (int)((ulong)puStack_16 >> 0x10);
    *(int *)(pcVar11 + 0x2e) = auStack_1a._0_2_;
    *(int *)(pcVar11 + 0x30) = auStack_1a._2_2_;
    return 2;
  }
  FUN_0009_0691(uVar16,uVar17,(undefined1 *)param_5,param_5._2_2_,puVar8,uVar13,iVar7,uVar12);
  return uStack_26;
}


// ---- FUN_0009_0d65 @ 0009:0d65

void FUN_0009_0d65(undefined4 param_1,undefined4 param_2)

{
  int iVar1;
  undefined1 uVar2;
  int iVar3;
  uint uVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  undefined1 *puVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  undefined2 unaff_SS;
  undefined1 local_29 [3];
  undefined4 local_26;
  undefined4 local_22;
  undefined4 local_1e [2];
  undefined4 local_16;
  undefined4 local_12;
  undefined4 local_e;
  undefined1 *local_a;
  undefined4 local_6;
  undefined2 uVar14;
  undefined2 uVar15;
  
  local_22 = 0;
  local_1e[0] = 0;
  local_26 = 0;
  uVar9 = (undefined2)((ulong)param_2 >> 0x10);
  iVar6 = (int)param_2;
  local_a = (undefined1 *)*(undefined4 *)(iVar6 + 0x38);
  uVar10 = (undefined2)((ulong)local_a >> 0x10);
  puVar8 = (undefined1 *)local_a;
  local_6 = *(undefined4 *)(iVar6 + 2);
  uVar11 = (undefined2)((ulong)local_6 >> 0x10);
  iVar3 = (int)local_6;
  local_16 = (int *)CONCAT22(uVar11,(int *)(iVar3 + 0x14));
  local_12 = (int *)CONCAT22(uVar11,(int *)(iVar3 + 0x1c));
  local_e = (int *)CONCAT22(uVar11,(int *)(iVar3 + 0x18));
  *local_a = 1;
  *(undefined2 *)(puVar8 + 1) = 0x16;
  puVar8[3] = 1;
  puVar8[4] = 0;
  uVar12 = (undefined2)((ulong)param_1 >> 0x10);
  iVar7 = (int)param_1;
  *(undefined2 *)(puVar8 + 5) = *(undefined2 *)(iVar7 + 2);
  *(undefined2 *)(puVar8 + 7) = *(undefined2 *)(iVar7 + 4);
  puVar8[0x15] = *(undefined1 *)(iVar7 + 6);
  puVar8[9] = 0;
  puVar8[0xe] = 2;
  *(undefined2 *)(puVar8 + 0xf) = 8;
  iVar5 = *local_16;
  *(int *)(puVar8 + 10) = iVar5;
  iVar1 = *(int *)(iVar3 + 0x16);
  *(int *)(puVar8 + 0xc) = iVar1;
  *(undefined2 *)(puVar8 + 0x13) = 5;
  *(undefined2 *)(puVar8 + 0x11) = 5;
  local_29 = (undefined1  [3])((uint3)local_29 & 0xffff00);
  *local_12 = iVar5;
  *(int *)(iVar3 + 0x1e) = iVar1;
  *local_e = iVar5 + 4;
  *(int *)(iVar3 + 0x1a) = iVar1 + 4;
  uVar4 = DEHK06_17_FEB_84_004e(5,5,iVar1,*local_16,iVar6,uVar9);
  local_29._1_2_ = uVar4;
  if (0x7fff < uVar4) {
    return;
  }
  DEDR06_13_DEC_83_0002(0xff,(undefined1 *)local_a,(int)((ulong)local_a >> 0x10),0,0,iVar6,uVar9);
  do {
    uVar2 = DEINPT_08_MAY_84_0a1c(iVar6,uVar9);
    puVar8 = (undefined1 *)local_a;
    uVar10 = (undefined2)((ulong)local_a >> 0x10);
    uVar11 = (undefined2)((ulong)local_e >> 0x10);
    uVar13 = (undefined2)((ulong)local_12 >> 0x10);
    uVar14 = (undefined2)((ulong)local_22 >> 0x10);
    uVar15 = (undefined2)((ulong)local_26 >> 0x10);
                    /* WARNING: Switch is manually overridden */
    switch(uVar2) {
    case 0:
      uVar10 = FUN_0009_0002((int *)local_12,uVar13,(int *)local_e,uVar11,puVar8,uVar10,iVar6,uVar9)
      ;
      break;
    case 1:
      uVar10 = FUN_0009_00e8((int *)local_e,uVar11,(int *)local_12,uVar13,puVar8,uVar10,iVar6,uVar9)
      ;
      break;
    case 2:
      uVar10 = FUN_0009_0181(iVar7,uVar12,local_1e,unaff_SS,&local_26,unaff_SS,&local_22,unaff_SS,
                             puVar8,uVar10,iVar6,uVar9);
      break;
    case 3:
      uVar10 = FUN_0009_034c(iVar7,uVar12,&local_26,unaff_SS,&local_22,unaff_SS,local_1e,unaff_SS,
                             puVar8,uVar10,iVar6,uVar9);
      break;
    default:
      local_29._1_2_ = 0xfef9;
      goto LAB_0009_0f8f;
    case 6:
      iVar5 = FUN_0009_08b0(iVar7,uVar12,local_29._0_2_,(int)local_1e[0],
                            (int)((ulong)local_1e[0] >> 0x10),(int)local_26,uVar15,(int)local_22,
                            uVar14,puVar8,uVar10,iVar6,uVar9);
      local_29._1_2_ = iVar5;
      if (1 < iVar5) {
        return;
      }
      goto LAB_0009_0f8f;
    case 7:
      FUN_0009_0691((int)local_26,uVar15,(int)local_22,uVar14,puVar8,uVar10,iVar6,uVar9);
      return;
    case 9:
      uVar10 = FUN_0009_06fd(local_29,unaff_SS,iVar6,uVar9);
    }
    local_29._1_2_ = uVar10;
LAB_0009_0f8f:
    if ((int)local_29._1_2_ < 2) {
      DEHK07_31_OCT_83_0002(local_29._1_2_,iVar6,uVar9);
    }
  } while( true );
}


// ---- DEBLOK_13_DEC_84_0fa5 @ 0009:0fa5

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int __stdcall16far DEBLOK_13_DEC_84_0fa5(undefined4 param_1)

{
  undefined2 uVar1;
  int iVar2;
  uint uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  
  uVar1 = _UNK_0009_0000;
  *(undefined2 *)0x0 = 7;
  *(undefined2 *)0x2 = 0x400;
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  uVar4 = (undefined2)param_1;
  iVar2 = DECNFG_21_JUN_84_0239(4,uVar1,0x57,0x7d,uVar1,uVar4,uVar5);
  if (-1 < iVar2) {
    iVar2 = DECNFG_21_JUN_84_0239(6,uVar1,0x42,0x8c,uVar1,uVar4,uVar5);
    if (-1 < iVar2) {
      uVar3 = FUN_0009_0d65(0,uVar1,uVar4,uVar5);
      if (0x7fff < uVar3) {
        DEHK07_31_OCT_83_0002(uVar3,uVar4,uVar5);
      }
      iVar2 = 2;
    }
  }
  return iVar2;
}


// ---- DEBLOK_13_DEC_84_1025 @ 0009:1025

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __stdcall16far DEBLOK_13_DEC_84_1025(undefined4 param_1)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  
  uVar1 = _UNK_0009_0000;
  *(undefined2 *)0x0 = 1;
  *(undefined2 *)0x2 = 2;
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  uVar3 = (undefined2)param_1;
  iVar2 = DECNFG_21_JUN_84_0239(4,uVar1,0x57,0x9b,uVar1,uVar3,uVar4);
  if (-1 < iVar2) {
    iVar2 = DECNFG_21_JUN_84_0239(6,uVar1,0x42,0xaa,uVar1,uVar3,uVar4);
    if (-1 < iVar2) {
      FUN_0009_0d65(0,uVar1,uVar3,uVar4);
    }
  }
  return;
}


