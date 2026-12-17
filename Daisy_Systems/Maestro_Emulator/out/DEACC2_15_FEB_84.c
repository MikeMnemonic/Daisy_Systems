// ---- DEACC2_15_FEB_84_0002 @ 0005:0002

int __stdcall16far DEACC2_15_FEB_84_0002(undefined4 param_1,undefined4 param_2)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  
  uVar1 = DAT_0005_0000;
  if (param_1._2_2_ == 0 && (int)param_1 == 0) {
    iVar2 = 2;
  }
  else {
    uVar3 = (undefined2)((ulong)param_2 >> 0x10);
    iVar2 = DEFI04_10_MAY_84_0002(8,DAT_0005_0000,(int)param_1,param_1._2_2_,(int)param_2,uVar3);
    *(int *)0x6 = iVar2;
    if (-1 < iVar2) {
      iVar2 = DEFR05_27_MAR_84_00cb
                        ((int)param_1,param_1._2_2_,(int)*(undefined4 *)0x8,
                         (int)((ulong)*(undefined4 *)0x8 >> 0x10),(int)param_2,uVar3);
    }
  }
  return iVar2;
}


// ---- DEACC2_15_FEB_84_004e @ 0005:004e

void __stdcall16far
DEACC2_15_FEB_84_004e(int param_1,int param_2,undefined4 param_3,undefined4 param_4)

{
  int iVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_3 >> 0x10);
  iVar1 = (int)param_3;
  DEHK06_17_FEB_84_004e
            (*(undefined2 *)(iVar1 + 0xe),*(undefined2 *)(iVar1 + 0xc),
             param_1 + *(int *)(iVar1 + 10),param_2 + *(int *)(iVar1 + 8),(int)param_4,
             (int)((ulong)param_4 >> 0x10));
  return;
}


// ---- DEACC2_15_FEB_84_0081 @ 0005:0081

undefined2 __stdcall16far
DEACC2_15_FEB_84_0081(undefined2 *param_1,undefined2 *param_2,uint param_3,undefined4 param_4)

{
  uint uVar1;
  undefined4 uVar2;
  undefined2 uVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  
  uVar3 = DAT_0005_0000;
  uVar5 = (undefined2)((ulong)param_4 >> 0x10);
  iVar4 = (int)param_4;
  *(int *)0xc = iVar4 + 0x9c;
  *(undefined2 *)0xe = uVar5;
  uVar1 = *(uint *)(iVar4 + 0xa4);
  *(uint *)0x14 = uVar1;
  if (param_3 < uVar1) {
    uVar6 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0x9c) >> 0x10);
    iVar4 = (int)*(undefined4 *)(iVar4 + 0x9c);
    *(int *)0x10 = iVar4;
    *(undefined2 *)0x12 = uVar6;
    uVar2 = *(undefined4 *)(iVar4 + param_3 * 0x10);
    *param_2 = (int)uVar2;
    ((undefined2 *)param_2)[1] = (int)((ulong)uVar2 >> 0x10);
    uVar2 = *(undefined4 *)((int)*(undefined4 *)0x10 + param_3 * 0x10 + 8);
    *param_1 = (int)uVar2;
    ((undefined2 *)param_1)[1] = (int)((ulong)uVar2 >> 0x10);
    uVar3 = 2;
  }
  else {
    uVar3 = 0xfdc0;
  }
  return uVar3;
}


// ---- DEACC2_15_FEB_84_00ef @ 0005:00ef

int __stdcall16far
DEACC2_15_FEB_84_00ef(undefined4 param_1,undefined4 param_2,uint param_3,undefined4 param_4)

{
  undefined4 uVar1;
  undefined2 uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  undefined2 uVar7;
  int iVar8;
  undefined2 uVar9;
  
  uVar2 = DAT_0005_0000;
  uVar7 = (undefined2)((ulong)param_4 >> 0x10);
  iVar5 = (int)param_4;
  *(int *)0x16 = iVar5 + 0x9c;
  *(undefined2 *)0x18 = uVar7;
  *(undefined2 *)0x1e = *(undefined2 *)(iVar5 + 0xa4);
  uVar1 = *(undefined4 *)(iVar5 + 0x9c);
  *(undefined2 *)0x1a = (int)uVar1;
  *(undefined2 *)0x1c = (int)((ulong)uVar1 >> 0x10);
  iVar4 = param_3 * 0x10;
  iVar8 = (int)((ulong)param_2 >> 0x10);
  iVar3 = (int)param_2;
  uVar9 = (undefined2)((ulong)*(undefined4 *)0x1a >> 0x10);
  iVar6 = (int)*(undefined4 *)0x1a;
  *(int *)(iVar6 + iVar4) = iVar3;
  *(int *)(iVar6 + iVar4 + 2) = iVar8;
  *(undefined2 *)(iVar6 + iVar4 + 4) = 0;
  *(undefined2 *)(iVar6 + iVar4 + 6) = 0;
  if (iVar8 != 0 || iVar3 != 0) {
    iVar4 = DEFI04_10_MAY_84_0002
                      ((int)*(undefined4 *)0x1a + iVar4 + 4,
                       (int)((ulong)*(undefined4 *)0x1a >> 0x10),iVar3,iVar8,iVar5,uVar7);
    *(int *)0x0 = iVar4;
    if (iVar4 < 0) {
      return iVar4;
    }
  }
  iVar4 = param_3 * 0x10;
  iVar8 = (int)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  uVar9 = (undefined2)((ulong)*(undefined4 *)0x1a >> 0x10);
  iVar6 = (int)*(undefined4 *)0x1a;
  *(int *)(iVar6 + iVar4 + 8) = iVar3;
  *(int *)(iVar6 + iVar4 + 10) = iVar8;
  *(undefined2 *)(iVar6 + iVar4 + 0xc) = 0;
  *(undefined2 *)(iVar6 + iVar4 + 0xe) = 0;
  if (iVar8 != 0 || iVar3 != 0) {
    iVar4 = DEFI04_10_MAY_84_0002
                      ((int)*(undefined4 *)0x1a + iVar4 + 0xc,
                       (int)((ulong)*(undefined4 *)0x1a >> 0x10),iVar3,iVar8,iVar5,uVar7);
    *(int *)0x0 = iVar4;
    if (iVar4 < 0) {
      return iVar4;
    }
  }
  if (*(uint *)0x1e <= param_3) {
    *(int *)((int)*(undefined4 *)0x16 + 8) = param_3 + 1;
  }
  return 2;
}


// ---- DEACC2_15_FEB_84_01d5 @ 0005:01d5

undefined2 __stdcall16far DEACC2_15_FEB_84_01d5(int param_1,undefined4 param_2)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  uint uVar6;
  int iVar7;
  undefined2 uVar8;
  bool bVar9;
  
  uVar4 = DAT_0005_0000;
  uVar8 = (undefined2)((ulong)param_2 >> 0x10);
  iVar7 = (int)param_2;
  *(int *)0x20 = iVar7 + 0x9c;
  *(undefined2 *)0x22 = uVar8;
  iVar1 = *(int *)(iVar7 + 0xa4);
  *(int *)0x26 = iVar1;
  uVar2 = *(undefined4 *)(iVar7 + 0x9c);
  *(undefined2 *)0x28 = (int)uVar2;
  *(undefined2 *)0x2a = (int)((ulong)uVar2 >> 0x10);
  if (iVar1 == 0) {
    uVar4 = 2;
  }
  else {
    uVar5 = DEACC2_15_FEB_84_04f5(iVar7,uVar8);
    *(undefined2 *)0x0 = uVar5;
    if (param_1 != 1) {
      uVar5 = DEACC2_15_FEB_84_03a8(0xfffe,iVar7,uVar8);
      *(undefined2 *)0x0 = uVar5;
      *(undefined2 *)0x24 = 0;
      *(undefined2 *)0x2 = 2;
      goto LAB_0005_02ac;
    }
    uVar5 = DEACC2_15_FEB_84_030c(0xfffe,iVar7,uVar8);
    *(undefined2 *)0x0 = uVar5;
    *(undefined2 *)0x24 = 0;
    *(undefined2 *)0x2 = 2;
    while( true ) {
      uVar6 = *(uint *)0x24;
      bVar9 = uVar6 < *(uint *)0x26;
      if (!bVar9) break;
      iVar1 = uVar6 * 0x10;
      uVar2 = *(undefined4 *)((int)*(undefined4 *)0x28 + iVar1 + 8);
      if ((int)((ulong)uVar2 >> 0x10) != 0 || (int)uVar2 != 0) {
        uVar2 = *(undefined4 *)((int)*(undefined4 *)0x28 + iVar1 + 0xc);
        uVar3 = *(undefined4 *)((int)*(undefined4 *)0x28 + iVar1 + 8);
        uVar5 = DEFR05_27_MAR_84_00cb
                          ((int)uVar3,(int)((ulong)uVar3 >> 0x10),(int)uVar2,
                           (int)((ulong)uVar2 >> 0x10),iVar7,uVar8);
        *(undefined2 *)0x0 = uVar5;
      }
      if (0x7fff < *(uint *)0x0) {
        *(uint *)0x2 = *(uint *)0x0;
      }
      *(int *)0x24 = *(int *)0x24 + 1;
    }
    while (bVar9) {
      iVar1 = uVar6 * 0x10;
      uVar2 = *(undefined4 *)((int)*(undefined4 *)0x28 + iVar1);
      if ((int)((ulong)uVar2 >> 0x10) != 0 || (int)uVar2 != 0) {
        uVar2 = *(undefined4 *)((int)*(undefined4 *)0x28 + iVar1 + 4);
        uVar3 = *(undefined4 *)((int)*(undefined4 *)0x28 + iVar1);
        uVar5 = DEFR05_27_MAR_84_00cb
                          ((int)uVar3,(int)((ulong)uVar3 >> 0x10),(int)uVar2,
                           (int)((ulong)uVar2 >> 0x10),iVar7,uVar8);
        *(undefined2 *)0x0 = uVar5;
      }
      if (0x7fff < *(uint *)0x0) {
        *(uint *)0x2 = *(uint *)0x0;
      }
      *(int *)0x24 = *(int *)0x24 + 1;
LAB_0005_02ac:
      uVar6 = *(uint *)0x24;
      bVar9 = uVar6 < *(uint *)0x26;
    }
    *(undefined2 *)((int)*(undefined4 *)0x20 + 8) = 0;
    uVar4 = *(undefined2 *)0x2;
  }
  return uVar4;
}


// ---- DEACC2_15_FEB_84_030c @ 0005:030c

undefined2 __stdcall16far DEACC2_15_FEB_84_030c(undefined2 param_1,undefined4 param_2)

{
  uint uVar1;
  undefined4 uVar2;
  int iVar3;
  undefined2 uVar4;
  int iVar5;
  int iVar6;
  undefined2 uVar7;
  int iVar8;
  
  uVar4 = DAT_0005_0000;
  uVar7 = (undefined2)((ulong)param_2 >> 0x10);
  iVar5 = (int)param_2;
  *(int *)0x30 = iVar5 + 0x9c;
  *(undefined2 *)0x32 = uVar7;
  *(undefined2 *)0x3c = *(undefined2 *)(iVar5 + 0xa4);
  uVar2 = *(undefined4 *)(iVar5 + 0x9c);
  *(undefined2 *)0x34 = (int)uVar2;
  *(undefined2 *)0x36 = (int)((ulong)uVar2 >> 0x10);
  *(undefined2 *)0x38 = 0;
  while (uVar1 = *(uint *)0x38, uVar1 < *(uint *)0x3c) {
    *(undefined2 *)0x3a = 0;
    iVar3 = uVar1 * 0x10;
    uVar2 = *(undefined4 *)((int)*(undefined4 *)0x34 + iVar3);
    iVar8 = (int)((ulong)uVar2 >> 0x10);
    iVar6 = (int)uVar2;
    DEPG01_18_JUL_83_0002
              (CONCAT11((char)((uint)iVar3 >> 8),0xff),0,iVar6,iVar8,0x3a,uVar4,iVar5,uVar7);
    if (iVar8 == 0 && iVar6 == 0) {
      uVar2 = *(undefined4 *)((int)*(undefined4 *)0x34 + *(int *)0x38 * 0x10);
      DEDR12_21_DEC_83_0002(param_1,(int)uVar2,(int)((ulong)uVar2 >> 0x10),iVar5,uVar7);
    }
    *(int *)0x38 = *(int *)0x38 + 1;
  }
  return 2;
}


// ---- DEACC2_15_FEB_84_03a8 @ 0005:03a8

undefined2 __stdcall16far DEACC2_15_FEB_84_03a8(undefined2 param_1,undefined4 param_2)

{
  uint uVar1;
  undefined4 uVar2;
  int iVar3;
  undefined2 uVar4;
  int iVar5;
  int iVar6;
  undefined2 uVar7;
  int iVar8;
  
  uVar4 = DAT_0005_0000;
  uVar7 = (undefined2)((ulong)param_2 >> 0x10);
  iVar5 = (int)param_2;
  *(int *)0x42 = iVar5 + 0x9c;
  *(undefined2 *)0x44 = uVar7;
  *(undefined2 *)0x4e = *(undefined2 *)(iVar5 + 0xa4);
  uVar2 = *(undefined4 *)(iVar5 + 0x9c);
  *(undefined2 *)0x46 = (int)uVar2;
  *(undefined2 *)0x48 = (int)((ulong)uVar2 >> 0x10);
  *(undefined2 *)0x4a = 0;
  while (uVar1 = *(uint *)0x4a, uVar1 < *(uint *)0x4e) {
    *(undefined2 *)0x4c = 0;
    iVar3 = uVar1 * 0x10;
    uVar2 = *(undefined4 *)((int)*(undefined4 *)0x46 + iVar3 + 8);
    iVar8 = (int)((ulong)uVar2 >> 0x10);
    iVar6 = (int)uVar2;
    DEPG01_18_JUL_83_0002
              (0,CONCAT11((char)((uint)iVar3 >> 8),0xff),iVar6,iVar8,0x4c,uVar4,iVar5,uVar7);
    if (iVar8 == 0 && iVar6 == 0) {
      uVar2 = *(undefined4 *)((int)*(undefined4 *)0x46 + *(int *)0x4a * 0x10 + 8);
      DEDR12_21_DEC_83_0002(param_1,(int)uVar2,(int)((ulong)uVar2 >> 0x10),iVar5,uVar7);
    }
    *(int *)0x4a = *(int *)0x4a + 1;
  }
  return 2;
}


// ---- DEACC2_15_FEB_84_0446 @ 0005:0446

int __stdcall16far DEACC2_15_FEB_84_0446(undefined4 param_1)

{
  undefined4 uVar1;
  undefined2 uVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  
  uVar2 = DAT_0005_0000;
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  iVar6 = (int)param_1;
  *(int *)0x50 = iVar6 + 0x9c;
  *(undefined2 *)0x52 = uVar7;
  *(undefined2 *)0x60 = *(undefined2 *)(iVar6 + 0xa4);
  uVar1 = *(undefined4 *)(iVar6 + 0x9c);
  *(undefined2 *)0x54 = (int)uVar1;
  *(undefined2 *)0x56 = (int)((ulong)uVar1 >> 0x10);
  iVar3 = DEACC2_15_FEB_84_051a(0,0x60,uVar2,0x5c,uVar2,0x58,uVar2,iVar6,uVar7);
  *(int *)0x0 = iVar3;
  if (-1 < iVar3) {
    if (*(int *)0x60 != 0) {
      uVar8 = (undefined2)((ulong)*(undefined4 *)0x58 >> 0x10);
      iVar4 = (int)*(undefined4 *)0x58;
      iVar3 = iVar6;
      uVar5 = uVar7;
      UTARI2_0002(*(undefined2 *)(iVar4 + 1),iVar4,uVar8);
      uVar5 = DEDR10_06_JAN_84_0002(0xfffe,0x4000,*(undefined2 *)0x60,iVar4,uVar8,iVar3,uVar5);
      *(undefined2 *)0x0 = uVar5;
    }
    uVar7 = DEFR05_27_MAR_84_00cb
                      ((int)*(undefined4 *)0x58,(int)((ulong)*(undefined4 *)0x58 >> 0x10),
                       (int)*(undefined4 *)0x5c,(int)((ulong)*(undefined4 *)0x5c >> 0x10),iVar6,
                       uVar7);
    *(undefined2 *)0x2 = uVar7;
    iVar3 = *(int *)0x0;
    if (-1 < iVar3) {
      iVar3 = *(int *)0x2;
    }
  }
  return iVar3;
}


// ---- DEACC2_15_FEB_84_04f5 @ 0005:04f5

void __stdcall16far DEACC2_15_FEB_84_04f5(undefined4 param_1)

{
  uint in_AX;
  undefined2 uVar1;
  
  uVar1 = (undefined2)((ulong)param_1 >> 0x10);
  DEPRMP_09_MAY_84_043f(in_AX & 0xff00,(int)param_1,uVar1);
  DEDR09_13_DEC_83_0002((int)param_1,uVar1);
  return;
}


// ---- DEACC2_15_FEB_84_051a @ 0005:051a

uint __cdecl16far
DEACC2_15_FEB_84_051a
          (undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
          undefined2 param_5,undefined2 param_6,undefined2 param_7,undefined2 param_8,
          undefined2 param_9)

{
  int iVar1;
  undefined4 uVar2;
  undefined2 uVar3;
  uint uVar4;
  int iVar5;
  int iVar6;
  undefined2 uVar7;
  int iVar8;
  
  uVar3 = DAT_0005_0000;
  *(undefined2 *)0x62 = param_1;
  *(undefined2 *)0x64 = param_2;
  *(undefined2 *)0x66 = param_3;
  *(undefined2 *)0x68 = param_4;
  *(undefined2 *)0x6a = param_5;
  *(undefined2 *)0x6c = param_6;
  *(undefined2 *)0x6e = param_7;
  *(undefined2 *)0x70 = param_8;
  *(undefined2 *)0x72 = param_9;
  uVar7 = (undefined2)((ulong)*(undefined4 *)0x70 >> 0x10);
  iVar5 = (int)*(undefined4 *)0x70;
  *(int *)0x78 = iVar5 + 0x9c;
  *(undefined2 *)0x7a = uVar7;
  *(undefined2 *)*(undefined4 *)0x64 = *(undefined2 *)(iVar5 + 0xa4);
  uVar2 = *(undefined4 *)((int)*(undefined4 *)0x70 + 0x9c);
  *(undefined2 *)0x74 = (int)uVar2;
  *(undefined2 *)0x76 = (int)((ulong)uVar2 >> 0x10);
  *(undefined2 *)0x90 = 4;
  *(undefined2 *)0x94 = 0;
  while (*(uint *)0x94 < *(uint *)*(undefined4 *)0x64) {
    *(undefined2 *)0x88 = 0;
    *(undefined2 *)0x8a = 0;
    while( true ) {
      uVar2 = *(undefined4 *)0x88;
      uVar7 = (undefined2)uVar2;
      FUN_0005_06bc();
      *(undefined2 *)0x88 = uVar7;
      *(undefined2 *)0x8a = (int)((ulong)uVar2 >> 0x10);
      if ((int)((ulong)*(undefined4 *)0x88 >> 0x10) == 0 && (int)*(undefined4 *)0x88 == 0) break;
      *(int *)0x90 = *(int *)0x90 + 4;
    }
    *(int *)0x94 = *(int *)0x94 + 1;
  }
  uVar4 = DEFR04_16_APR_84_06cf(0);
  *(uint *)0x0 = uVar4;
  if (uVar4 < 0x8000) {
    uVar7 = (undefined2)((ulong)*(undefined4 *)*(undefined4 *)0x6c >> 0x10);
    iVar5 = (int)*(undefined4 *)*(undefined4 *)0x6c;
    *(int *)0x80 = iVar5;
    *(undefined2 *)0x82 = uVar7;
    *(undefined1 *)(iVar5 + 5) = 10;
    UTARI2_0002();
    *(int *)0x84 = iVar5;
    *(undefined2 *)0x86 = uVar7;
    *(undefined2 *)0x92 = 0;
    *(undefined2 *)0x94 = 0;
    while (*(uint *)0x94 < *(uint *)*(undefined4 *)0x64) {
      *(undefined2 *)0x88 = 0;
      *(undefined2 *)0x8a = 0;
      while( true ) {
        uVar2 = *(undefined4 *)0x88;
        uVar7 = (undefined2)uVar2;
        FUN_0005_06bc();
        *(undefined2 *)0x88 = uVar7;
        *(undefined2 *)0x8a = (int)((ulong)uVar2 >> 0x10);
        iVar8 = (int)((ulong)*(undefined4 *)0x88 >> 0x10);
        iVar5 = (int)*(undefined4 *)0x88;
        if (iVar8 == 0 && iVar5 == 0) break;
        iVar1 = *(int *)0x92;
        uVar7 = (undefined2)((ulong)*(undefined4 *)0x84 >> 0x10);
        iVar6 = (int)*(undefined4 *)0x84;
        *(int *)(iVar6 + iVar1 * 4) = iVar5;
        *(int *)(iVar6 + iVar1 * 4 + 2) = iVar8;
        *(int *)0x92 = *(int *)0x92 + 1;
      }
      *(int *)0x94 = *(int *)0x94 + 1;
    }
    *(undefined2 *)*(undefined4 *)0x64 = *(undefined2 *)0x92;
    uVar4 = 2;
  }
  return uVar4;
}


// ---- FUN_0005_06bc @ 0005:06bc

void FUN_0005_06bc(undefined4 param_1,undefined4 param_2,int param_3)

{
  int iVar1;
  undefined2 uVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  int iVar6;
  undefined2 uVar7;
  int iVar8;
  undefined2 unaff_DS;
  
  iVar6 = (int)((ulong)param_2 >> 0x10);
  iVar1 = (int)param_2;
  if (iVar6 != 0 || iVar1 != 0) {
    *(undefined2 *)0x9a = 0;
    iVar4 = CONCAT11((char)((ulong)param_2 >> 8),0xff);
    DEPG01_18_JUL_83_0002
              (0,iVar4,iVar1,iVar6,0x9a,unaff_DS,(int)*(undefined4 *)0x70,
               (int)((ulong)*(undefined4 *)0x70 >> 0x10));
    if (iVar6 == 0 && iVar4 == 0) {
      *(int *)0x96 = (int)param_1;
      *(undefined2 *)0x98 = (int)((ulong)param_1 >> 0x10);
      iVar4 = (int)param_1;
      do {
        uVar7 = (undefined2)((ulong)*(undefined4 *)0x96 >> 0x10);
        uVar5 = (undefined2)*(undefined4 *)0x96;
        uVar2 = CONCAT11((char)((uint)iVar4 >> 8),0xff);
        DEFI07_31_OCT_83_0002(uVar2,uVar2,uVar5,uVar7,iVar1,iVar6);
        *(undefined2 *)0x96 = uVar5;
        *(undefined2 *)0x98 = uVar7;
        iVar8 = (int)((ulong)*(undefined4 *)0x96 >> 0x10);
        iVar3 = (int)*(undefined4 *)0x96;
        if (iVar8 == 0 && iVar3 == 0) {
          return;
        }
        if (*(char *)(iVar3 + 3) == '\x01') {
          return;
        }
        iVar4 = iVar3;
      } while (((param_3 != 0) || (*(char *)(iVar3 + 3) != '\x03')) ||
              (iVar4 = *(int *)(iVar3 + 0x14) * *(int *)(iVar3 + 0x12) * 2,
              *(int *)(iVar3 + iVar4 + 0x16) != -1));
    }
  }
  return;
}


