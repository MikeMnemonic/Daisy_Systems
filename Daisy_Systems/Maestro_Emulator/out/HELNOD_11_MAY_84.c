// ---- FUN_00ee_0002 @ 00ee:0002

undefined2 FUN_00ee_0002(undefined4 param_1)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  undefined1 *puVar4;
  undefined4 uVar5;
  int iVar6;
  uint uVar7;
  undefined2 uVar8;
  int iVar9;
  undefined1 *puVar10;
  undefined1 *puVar11;
  undefined2 uVar12;
  undefined2 unaff_DS;
  
  uVar12 = (undefined2)((ulong)param_1 >> 0x10);
  iVar9 = (int)param_1;
  if (*(int *)(iVar9 + 0x94) + -1 <= *(int *)(iVar9 + 0x96)) {
    iVar6 = *(int *)(iVar9 + 0x94) + 4;
    *(int *)0x8 = iVar6;
    iVar6 = iVar6 * 6;
    *(int *)0x4 = iVar6;
    *(undefined2 *)0x6 = 0;
    uVar7 = SYSL_0087(0,iVar6,0,0,unaff_DS);
    if (0x7fff < uVar7) {
      return 0xfefa;
    }
    puVar4 = (undefined1 *)*(undefined4 *)0x0;
    puVar10 = (undefined1 *)puVar4;
    for (iVar6 = *(int *)0x4; iVar6 != 0; iVar6 = iVar6 + -1) {
      puVar2 = puVar10;
      puVar10 = puVar10 + 1;
      *puVar2 = 0;
    }
    if ((int)((ulong)*(undefined4 *)(iVar9 + 0x90) >> 0x10) != 0 ||
        (int)*(undefined4 *)(iVar9 + 0x90) != 0) {
      puVar4 = (undefined1 *)*(undefined4 *)(iVar9 + 0x90);
      puVar10 = (undefined1 *)puVar4;
      puVar2 = (undefined1 *)*(undefined4 *)0x0;
      puVar11 = (undefined1 *)puVar2;
      for (iVar6 = *(int *)(iVar9 + 0x94) * 6; iVar6 != 0; iVar6 = iVar6 + -1) {
        puVar3 = puVar11;
        puVar11 = puVar11 + 1;
        puVar1 = puVar10;
        puVar10 = puVar10 + 1;
        *puVar3 = *puVar1;
      }
      uVar8 = SYSL_0090((int)*(undefined4 *)(iVar9 + 0x90),
                        (int)((ulong)*(undefined4 *)(iVar9 + 0x90) >> 0x10));
      *(undefined2 *)0xa = uVar8;
    }
    uVar5 = *(undefined4 *)0x0;
    *(undefined2 *)(iVar9 + 0x90) = (int)uVar5;
    *(undefined2 *)(iVar9 + 0x92) = (int)((ulong)uVar5 >> 0x10);
    *(undefined2 *)(iVar9 + 0x94) = *(undefined2 *)0x8;
  }
  return 2;
}


// ---- FUN_00ee_00c1 @ 00ee:00c1

undefined2 FUN_00ee_00c1(undefined4 param_1)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  undefined1 *puVar4;
  undefined4 uVar5;
  int iVar6;
  uint uVar7;
  undefined2 uVar8;
  int iVar9;
  undefined1 *puVar10;
  undefined1 *puVar11;
  undefined2 uVar12;
  undefined2 unaff_DS;
  
  uVar12 = (undefined2)((ulong)param_1 >> 0x10);
  iVar9 = (int)param_1;
  if (*(int *)(iVar9 + 0x9c) + -1 <= *(int *)(iVar9 + 0x9e)) {
    iVar6 = *(int *)(iVar9 + 0x9c) + 4;
    *(int *)0x14 = iVar6;
    iVar6 = iVar6 * 0x10;
    *(int *)0x10 = iVar6;
    *(undefined2 *)0x12 = 0;
    uVar7 = SYSL_0087(0,iVar6,0,0xc,unaff_DS);
    if (0x7fff < uVar7) {
      return 0xfefa;
    }
    puVar4 = (undefined1 *)*(undefined4 *)0xc;
    puVar10 = (undefined1 *)puVar4;
    for (iVar6 = *(int *)0x10; iVar6 != 0; iVar6 = iVar6 + -1) {
      puVar2 = puVar10;
      puVar10 = puVar10 + 1;
      *puVar2 = 0;
    }
    if ((int)((ulong)*(undefined4 *)(iVar9 + 0x98) >> 0x10) != 0 ||
        (int)*(undefined4 *)(iVar9 + 0x98) != 0) {
      puVar4 = (undefined1 *)*(undefined4 *)(iVar9 + 0x98);
      puVar10 = (undefined1 *)puVar4;
      puVar2 = (undefined1 *)*(undefined4 *)0xc;
      puVar11 = (undefined1 *)puVar2;
      for (iVar6 = *(int *)(iVar9 + 0x9c) * 0x10; iVar6 != 0; iVar6 = iVar6 + -1) {
        puVar3 = puVar11;
        puVar11 = puVar11 + 1;
        puVar1 = puVar10;
        puVar10 = puVar10 + 1;
        *puVar3 = *puVar1;
      }
      uVar8 = SYSL_0090((int)*(undefined4 *)(iVar9 + 0x98),
                        (int)((ulong)*(undefined4 *)(iVar9 + 0x98) >> 0x10));
      *(undefined2 *)0x16 = uVar8;
    }
    uVar5 = *(undefined4 *)0xc;
    *(undefined2 *)(iVar9 + 0x98) = (int)uVar5;
    *(undefined2 *)(iVar9 + 0x9a) = (int)((ulong)uVar5 >> 0x10);
    *(undefined2 *)(iVar9 + 0x9c) = *(undefined2 *)0x14;
  }
  return 2;
}


// ---- HELNOD_11_MAY_84_0180 @ 00ee:0180

int __stdcall16far HELNOD_11_MAY_84_0180(undefined1 *param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined4 uVar3;
  undefined2 uVar4;
  int iVar5;
  int iVar6;
  undefined1 *puVar7;
  undefined1 *puVar8;
  undefined2 uVar9;
  
  uVar4 = DAT_00ee_0000;
  uVar9 = (undefined2)((ulong)param_2 >> 0x10);
  iVar6 = (int)param_2;
  iVar5 = FUN_00ee_0002(iVar6,uVar9);
  *(int *)0x1c = iVar5;
  if (-1 < iVar5) {
    iVar5 = *(int *)(iVar6 + 0x96) + 1;
    *(int *)(iVar6 + 0x96) = iVar5;
    uVar3 = *(undefined4 *)(iVar6 + 0x90);
    *(undefined2 *)0x18 = (int)uVar3;
    *(undefined2 *)0x1a = (int)((ulong)uVar3 >> 0x10);
    uVar9 = (undefined2)((ulong)param_1 >> 0x10);
    puVar7 = (undefined1 *)param_1;
    *(undefined2 *)(puVar7 + 4) = 0;
    uVar3 = *(undefined4 *)0x18;
    puVar8 = (undefined1 *)((int)uVar3 + iVar5 * 6);
    for (iVar5 = 6; iVar5 != 0; iVar5 = iVar5 + -1) {
      puVar2 = puVar8;
      puVar8 = puVar8 + 1;
      puVar1 = puVar7;
      puVar7 = puVar7 + 1;
      *puVar2 = *puVar1;
    }
    iVar5 = 2;
  }
  return iVar5;
}


// ---- HELNOD_11_MAY_84_01dc @ 00ee:01dc

int __stdcall16far HELNOD_11_MAY_84_01dc(int *param_1,undefined4 param_2)

{
  int *piVar1;
  undefined1 *puVar2;
  undefined4 uVar3;
  undefined2 uVar4;
  int iVar5;
  int iVar6;
  int *piVar7;
  undefined1 *puVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  
  uVar4 = DAT_00ee_0000;
  uVar9 = (undefined2)((ulong)param_2 >> 0x10);
  iVar6 = (int)param_2;
  iVar5 = FUN_00ee_00c1(iVar6,uVar9);
  *(int *)0x28 = iVar5;
  if (-1 < iVar5) {
    iVar5 = *param_1;
    *(int *)0x26 = iVar5;
    if (((*(int *)(iVar6 + 0x96) < 0) || (*(int *)(iVar6 + 0x96) < iVar5)) ||
       (*(int *)(iVar6 + 0x92) == 0 && *(int *)(iVar6 + 0x90) == 0)) {
      iVar5 = -0x10c;
    }
    else {
      uVar3 = *(undefined4 *)(iVar6 + 0x90);
      *(undefined2 *)0x1e = (int)uVar3;
      *(undefined2 *)0x20 = (int)((ulong)uVar3 >> 0x10);
      piVar1 = (int *)((int)*(undefined4 *)0x1e + *(int *)0x26 * 6 + 4);
      *piVar1 = *piVar1 + 1;
      iVar5 = *(int *)(iVar6 + 0x9e) + 1;
      *(int *)(iVar6 + 0x9e) = iVar5;
      uVar10 = (undefined2)((ulong)*(undefined4 *)(iVar6 + 0x98) >> 0x10);
      iVar6 = (int)*(undefined4 *)(iVar6 + 0x98);
      *(int *)0x22 = iVar6;
      *(undefined2 *)0x24 = uVar10;
      puVar8 = (undefined1 *)(iVar6 + iVar5 * 0x10);
      piVar7 = (int *)param_1;
      for (iVar5 = 0x10; iVar5 != 0; iVar5 = iVar5 + -1) {
        puVar2 = puVar8;
        puVar8 = puVar8 + 1;
        piVar1 = piVar7;
        piVar7 = (int *)((int)piVar7 + 1);
        *puVar2 = (char)*piVar1;
      }
      iVar5 = 2;
    }
  }
  return iVar5;
}


// ---- HELNOD_11_MAY_84_027b @ 00ee:027b

void __stdcall16far HELNOD_11_MAY_84_027b(undefined4 *param_1)

{
  undefined4 *puVar1;
  undefined2 uVar2;
  int iVar3;
  undefined2 uVar4;
  int iVar5;
  
  uVar2 = DAT_00ee_0000;
  if (param_1._2_2_ != 0 || (undefined4 *)param_1 != (undefined4 *)0x0) {
    iVar5 = (int)((ulong)*param_1 >> 0x10);
    iVar3 = (int)*param_1;
    if (iVar5 != 0 || iVar3 != 0) {
      uVar4 = GIOSTR_00d6(iVar3,iVar5);
      *(undefined2 *)0x2a = uVar4;
    }
    for (iVar3 = 6; iVar3 != 0; iVar3 = iVar3 + -1) {
      puVar1 = (undefined4 *)param_1;
      param_1._0_2_ = (undefined4 *)((int)(undefined4 *)param_1 + 1);
      *(undefined1 *)puVar1 = 0;
    }
  }
  return;
}


// ---- HELNOD_11_MAY_84_02b2 @ 00ee:02b2

undefined2 __stdcall16far HELNOD_11_MAY_84_02b2(undefined4 param_1)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  
  uVar1 = DAT_00ee_0000;
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  HELNOD_11_MAY_84_0446(0,0x2c,DAT_00ee_0000,iVar2,uVar3);
  if (*(int *)0x2e == 0 && *(int *)0x2c == 0) {
    uVar1 = 0xfef4;
  }
  else {
    *(int *)(iVar2 + 0x96) = *(int *)(iVar2 + 0x96) + -1;
    HELNOD_11_MAY_84_027b
              ((int)*(undefined4 *)0x2c,(int)((ulong)*(undefined4 *)0x2c >> 0x10),iVar2,uVar3);
    uVar1 = 2;
  }
  return uVar1;
}


// ---- HELNOD_11_MAY_84_02f9 @ 00ee:02f9

void __stdcall16far HELNOD_11_MAY_84_02f9(int *param_1,undefined4 param_2)

{
  int *piVar1;
  undefined2 uVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  int iVar6;
  
  uVar2 = DAT_00ee_0000;
  if (param_1._2_2_ != 0 || (int *)param_1 != (int *)0x0) {
    uVar5 = (undefined2)((ulong)param_2 >> 0x10);
    iVar4 = (int)param_2;
    HELNOD_11_MAY_84_03dd(*param_1,0x32,DAT_00ee_0000,iVar4,uVar5);
    iVar6 = (int)((ulong)*(undefined4 *)0x32 >> 0x10);
    iVar3 = (int)*(undefined4 *)0x32;
    if (iVar6 != 0 || iVar3 != 0) {
      if (*(int *)(iVar3 + 4) != 0) {
        *(int *)(iVar3 + 4) = *(int *)(iVar3 + 4) + -1;
      }
      if ((*(int *)((int)*(undefined4 *)0x32 + 4) == 0) && (*(int *)(iVar4 + 0x96) == *param_1)) {
        uVar5 = HELNOD_11_MAY_84_02b2(iVar4,uVar5);
        *(undefined2 *)0x38 = uVar5;
      }
    }
    iVar4 = (int)((ulong)*(undefined4 *)((int *)param_1 + 5) >> 0x10);
    iVar3 = (int)*(undefined4 *)((int *)param_1 + 5);
    if (iVar4 != 0 || iVar3 != 0) {
      uVar5 = SYSL_0090(iVar3,iVar4);
      *(undefined2 *)0x38 = uVar5;
    }
    for (iVar3 = 0x10; iVar3 != 0; iVar3 = iVar3 + -1) {
      piVar1 = (int *)param_1;
      param_1._0_2_ = (int *)((int)(int *)param_1 + 1);
      *(undefined1 *)piVar1 = 0;
    }
  }
  return;
}


// ---- HELNOD_11_MAY_84_0385 @ 00ee:0385

undefined2 __stdcall16far HELNOD_11_MAY_84_0385(undefined4 param_1)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  
  uVar1 = DAT_00ee_0000;
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  HELNOD_11_MAY_84_04f6(0,0x3a,DAT_00ee_0000,iVar2,uVar3);
  if (*(int *)0x3c == 0 && *(int *)0x3a == 0) {
    uVar1 = 0xfef4;
  }
  else {
    HELMEN_07_FEB_85_1724(*(undefined2 *)(iVar2 + 0x9e),iVar2,uVar3);
    *(int *)(iVar2 + 0x9e) = *(int *)(iVar2 + 0x9e) + -1;
    HELNOD_11_MAY_84_02f9
              ((int)*(undefined4 *)0x3a,(int)((ulong)*(undefined4 *)0x3a >> 0x10),iVar2,uVar3);
    uVar1 = 2;
  }
  return uVar1;
}


// ---- HELNOD_11_MAY_84_03dd @ 00ee:03dd

void __stdcall16far HELNOD_11_MAY_84_03dd(uint param_1,int *param_2,undefined4 param_3)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  int iVar5;
  
  uVar1 = DAT_00ee_0000;
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  *param_2 = 0;
  ((int *)param_2)[1] = 0;
  uVar4 = (undefined2)((ulong)param_3 >> 0x10);
  iVar2 = (int)param_3;
  if (((-1 < *(int *)(iVar2 + 0x96)) && (*(int *)(iVar2 + 0x92) != 0 || *(int *)(iVar2 + 0x90) != 0)
      ) && (param_1 <= *(uint *)(iVar2 + 0x96))) {
    iVar5 = (int)((ulong)*(undefined4 *)(iVar2 + 0x90) >> 0x10);
    iVar2 = (int)*(undefined4 *)(iVar2 + 0x90);
    *(int *)0x40 = iVar2;
    *(int *)0x42 = iVar5;
    *param_2 = iVar2 + param_1 * 6;
    ((int *)param_2)[1] = iVar5;
  }
  return;
}


// ---- HELNOD_11_MAY_84_0446 @ 00ee:0446

void __stdcall16far HELNOD_11_MAY_84_0446(uint param_1,undefined2 *param_2,undefined4 param_3)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  
  uVar2 = (undefined2)((ulong)param_2 >> 0x10);
  *param_2 = 0;
  ((undefined2 *)param_2)[1] = 0;
  uVar3 = (undefined2)((ulong)param_3 >> 0x10);
  iVar1 = (int)param_3;
  if (param_1 <= *(uint *)(iVar1 + 0x96)) {
    HELNOD_11_MAY_84_03dd(*(int *)(iVar1 + 0x96) - param_1,(undefined2 *)param_2,uVar2,iVar1,uVar3);
  }
  return;
}


// ---- HELNOD_11_MAY_84_048d @ 00ee:048d

void __stdcall16far HELNOD_11_MAY_84_048d(uint param_1,int *param_2,undefined4 param_3)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  int iVar5;
  
  uVar1 = DAT_00ee_0000;
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  *param_2 = 0;
  ((int *)param_2)[1] = 0;
  uVar4 = (undefined2)((ulong)param_3 >> 0x10);
  iVar2 = (int)param_3;
  if (((-1 < *(int *)(iVar2 + 0x9e)) && (*(int *)(iVar2 + 0x9a) != 0 || *(int *)(iVar2 + 0x98) != 0)
      ) && (param_1 <= *(uint *)(iVar2 + 0x9e))) {
    iVar5 = (int)((ulong)*(undefined4 *)(iVar2 + 0x98) >> 0x10);
    iVar2 = (int)*(undefined4 *)(iVar2 + 0x98);
    *(int *)0x44 = iVar2;
    *(int *)0x46 = iVar5;
    *param_2 = iVar2 + param_1 * 0x10;
    ((int *)param_2)[1] = iVar5;
  }
  return;
}


// ---- HELNOD_11_MAY_84_04f6 @ 00ee:04f6

void __stdcall16far HELNOD_11_MAY_84_04f6(uint param_1,undefined2 *param_2,undefined4 param_3)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  
  uVar2 = (undefined2)((ulong)param_2 >> 0x10);
  *param_2 = 0;
  ((undefined2 *)param_2)[1] = 0;
  uVar3 = (undefined2)((ulong)param_3 >> 0x10);
  iVar1 = (int)param_3;
  if (param_1 <= *(uint *)(iVar1 + 0x9e)) {
    HELNOD_11_MAY_84_048d(*(int *)(iVar1 + 0x9e) - param_1,(undefined2 *)param_2,uVar2,iVar1,uVar3);
  }
  return;
}


// ---- HELNOD_11_MAY_84_053d @ 00ee:053d

undefined2 __stdcall16far
HELNOD_11_MAY_84_053d(undefined4 param_1,int param_2,undefined1 *param_3,undefined4 param_4)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined4 uVar3;
  uint uVar4;
  undefined2 uVar5;
  int iVar6;
  int iVar7;
  undefined1 *puVar8;
  undefined1 *puVar9;
  undefined2 uVar10;
  undefined1 in_CF;
  
  uVar5 = DAT_00ee_0000;
  uVar10 = (undefined2)((ulong)param_4 >> 0x10);
  iVar7 = (int)param_4;
  iVar6 = *(int *)(iVar7 + 0x78);
  *(int *)0x50 = iVar6;
  *(int *)0x4c = iVar7;
  *(undefined2 *)0x4e = uVar10;
  uVar4 = CONCAT11(in_CF,*(undefined1 *)(iVar7 + 0x1ae));
  if (((uVar4 >> 1 | uVar4 << 8) & 0x100) != 0) {
    *(undefined1 *)(iVar7 + iVar6) = *param_3;
    *(undefined1 *)(iVar7 + iVar6 + 1) = 0x2f;
    *(int *)0x50 = *(int *)0x50 + 2;
  }
  uVar3 = *(undefined4 *)0x4c;
  puVar9 = (undefined1 *)((int)uVar3 + *(int *)0x50);
  puVar8 = (undefined1 *)param_3;
  for (iVar6 = param_2; iVar6 != 0; iVar6 = iVar6 + -1) {
    puVar2 = puVar9;
    puVar9 = puVar9 + 1;
    puVar1 = puVar8;
    puVar8 = puVar8 + 1;
    *puVar2 = *puVar1;
  }
  iVar6 = *(int *)0x50;
  *(int *)0x50 = param_2 + iVar6;
  uVar4 = CMDL_007e((int)param_1,(int)((ulong)param_1 >> 0x10),param_2 + iVar6,
                    (int)*(undefined4 *)0x4c,(int)((ulong)*(undefined4 *)0x4c >> 0x10),
                    CONCAT11((char)((ulong)uVar3 >> 8),1));
  if (uVar4 < 0x8000) {
    uVar5 = 2;
  }
  else {
    uVar5 = 0xfef8;
  }
  return uVar5;
}


// ---- FUN_00ee_05c4 @ 00ee:05c4

undefined2 FUN_00ee_05c4(undefined2 *param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 *puVar6;
  undefined1 *puVar7;
  undefined1 *puVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 unaff_DS;
  
  uVar9 = (undefined2)((ulong)param_1 >> 0x10);
  puVar6 = (undefined2 *)param_1;
  *param_1 = 0;
  puVar6[1] = 0;
  uVar10 = (undefined2)((ulong)param_2 >> 0x10);
  iVar3 = (int)param_2;
  iVar4 = HELNOD_11_MAY_84_053d
                    (0x54,unaff_DS,*(undefined2 *)(iVar3 + 0x8e),iVar3 + 0x7a,uVar10,iVar3,uVar10);
  *(int *)0x5c = iVar4;
  if (-1 < iVar4) {
    uVar5 = GIOSTR_0002(puVar6,uVar9,(int)*(undefined4 *)0x54,
                        (int)((ulong)*(undefined4 *)0x54 >> 0x10));
    *(undefined2 *)0x5c = uVar5;
    uVar5 = SYSL_0090((int)*(undefined4 *)0x54,(int)((ulong)*(undefined4 *)0x54 >> 0x10));
    *(undefined2 *)0x5e = uVar5;
    if (1 < *(int *)0x5c) {
      return 2;
    }
    puVar8 = (undefined1 *)(iVar3 + 0x7a);
    puVar7 = (undefined1 *)0xa2;
    for (iVar4 = 9; iVar4 != 0; iVar4 = iVar4 + -1) {
      puVar2 = puVar8;
      puVar8 = puVar8 + 1;
      puVar1 = puVar7;
      puVar7 = puVar7 + 1;
      *puVar2 = *puVar1;
    }
    *(undefined2 *)(iVar3 + 0x8e) = 9;
    iVar4 = HELNOD_11_MAY_84_053d(0x54,unaff_DS,9,iVar3 + 0x7a,uVar10,iVar3,uVar10);
    *(int *)0x5c = iVar4;
  }
  if (-1 < iVar4) {
    uVar9 = GIOSTR_0002(puVar6,uVar9,(int)*(undefined4 *)0x54,
                        (int)((ulong)*(undefined4 *)0x54 >> 0x10));
    *(undefined2 *)0x5c = uVar9;
    uVar9 = SYSL_0090((int)*(undefined4 *)0x54,(int)((ulong)*(undefined4 *)0x54 >> 0x10));
    *(undefined2 *)0x5e = uVar9;
    if (1 < *(int *)0x5c) {
      return 2;
    }
  }
  return 0xfee8;
}


// ---- HELNOD_11_MAY_84_068b @ 00ee:068b

int __stdcall16far HELNOD_11_MAY_84_068b(undefined4 param_1)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  undefined2 uVar3;
  int iVar4;
  uint uVar5;
  int iVar6;
  undefined1 *puVar7;
  undefined2 uVar8;
  bool bVar9;
  bool bVar10;
  bool bVar11;
  
  uVar3 = DAT_00ee_0000;
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  iVar6 = (int)param_1;
  iVar4 = FUN_00ee_00c1(iVar6,uVar8);
  *(int *)0x86 = iVar4;
  bVar11 = SBORROW2(iVar4,-1);
  bVar10 = iVar4 + 1 < 0;
  bVar9 = iVar4 == -1;
  do {
    do {
      if (bVar9 || bVar11 != bVar10) goto LAB_00ee_06fc;
      iVar4 = FUN_00ee_0002(iVar6,uVar8);
      *(int *)0x86 = iVar4;
      bVar11 = SBORROW2(iVar4,-1);
      bVar10 = iVar4 + 1 < 0;
      bVar9 = iVar4 == -1;
    } while (iVar4 < 0);
    iVar4 = FUN_00ee_05c4(0x80,uVar3,iVar6,uVar8);
    *(int *)0x86 = iVar4;
    bVar11 = SBORROW2(iVar4,-1);
    bVar10 = iVar4 + 1 < 0;
    bVar9 = iVar4 == -1;
  } while (iVar4 < 0);
  puVar7 = (undefined1 *)0x60;
  for (iVar4 = 6; iVar4 != 0; iVar4 = iVar4 + -1) {
    puVar1 = puVar7;
    puVar7 = puVar7 + 1;
    *puVar1 = 0;
  }
  *(undefined2 *)0x64 = 0;
  uVar2 = *(undefined4 *)0x80;
  *(undefined2 *)0x60 = (int)uVar2;
  *(undefined2 *)0x62 = (int)((ulong)uVar2 >> 0x10);
  iVar4 = HELNOD_11_MAY_84_0180(0x60,uVar3,iVar6,uVar8);
  *(int *)0x86 = iVar4;
  bVar11 = SBORROW2(iVar4,-1);
  bVar10 = iVar4 + 1 < 0;
  bVar9 = iVar4 == -1;
LAB_00ee_06fc:
  if (!bVar9 && bVar11 == bVar10) {
    puVar7 = (undefined1 *)0x66;
    for (iVar4 = 0x10; iVar4 != 0; iVar4 = iVar4 + -1) {
      puVar1 = puVar7;
      puVar7 = puVar7 + 1;
      *puVar1 = 0;
    }
    *(undefined2 *)0x66 = *(undefined2 *)(iVar6 + 0x96);
    *(undefined2 *)0x68 = 0;
    *(undefined2 *)0x6c = 0;
    *(undefined2 *)0x6e = 0;
    *(undefined2 *)0x70 = 0;
    *(undefined2 *)0x72 = 0;
    uVar5 = HELMEN_07_FEB_85_0806(0x70,uVar3,0x66,uVar3,0x60,uVar3,iVar6,uVar8);
    *(uint *)0x86 = uVar5;
    if (uVar5 < 0x8000) {
      iVar4 = HELNOD_11_MAY_84_01dc(0x66,uVar3,iVar6,uVar8);
      *(int *)0x86 = iVar4;
      if (-1 < iVar4) {
        iVar4 = 2;
      }
    }
    else {
      uVar8 = HELNOD_11_MAY_84_02b2(iVar6,uVar8);
      *(undefined2 *)0x84 = uVar8;
      iVar4 = *(int *)0x86;
    }
  }
  return iVar4;
}


// ---- HELNOD_11_MAY_84_0781 @ 00ee:0781

undefined2 __stdcall16far HELNOD_11_MAY_84_0781(undefined4 param_1)

{
  undefined2 uVar1;
  undefined2 uVar2;
  int iVar3;
  uint uVar4;
  undefined2 uVar5;
  int iVar6;
  int iVar7;
  
  uVar1 = DAT_00ee_0000;
  uVar2 = 2;
  *(undefined2 *)0x92 = 2;
  while( true ) {
    *(undefined2 *)0x90 = uVar2;
    iVar6 = (int)param_1;
    uVar2 = (undefined2)((ulong)param_1 >> 0x10);
    if (*(int *)0x90 < 2) break;
    uVar2 = HELNOD_11_MAY_84_0385(iVar6,uVar2);
  }
  iVar7 = (int)((ulong)*(undefined4 *)(iVar6 + 0x98) >> 0x10);
  iVar3 = (int)*(undefined4 *)(iVar6 + 0x98);
  if (iVar7 != 0 || iVar3 != 0) {
    uVar4 = SYSL_0090(iVar3,iVar7);
    if ((0x7fff < uVar4) && (1 < *(int *)0x92)) {
      *(undefined2 *)0x92 = 0xfefe;
    }
  }
  *(undefined2 *)(iVar6 + 0x98) = 0;
  *(undefined2 *)(iVar6 + 0x9a) = 0;
  *(undefined2 *)(iVar6 + 0x9c) = 0;
  *(undefined2 *)(iVar6 + 0x9e) = 0xffff;
  *(undefined2 *)0x90 = 2;
  while (1 < *(int *)0x90) {
    uVar5 = HELNOD_11_MAY_84_02b2(iVar6,uVar2);
    *(undefined2 *)0x90 = uVar5;
  }
  iVar7 = (int)((ulong)*(undefined4 *)(iVar6 + 0x90) >> 0x10);
  iVar3 = (int)*(undefined4 *)(iVar6 + 0x90);
  if (iVar7 != 0 || iVar3 != 0) {
    uVar4 = SYSL_0090(iVar3,iVar7);
    if ((0x7fff < uVar4) && (1 < *(int *)0x92)) {
      *(undefined2 *)0x92 = 0xfefe;
    }
  }
  *(undefined2 *)(iVar6 + 0x90) = 0;
  *(undefined2 *)(iVar6 + 0x92) = 0;
  *(undefined2 *)(iVar6 + 0x94) = 0;
  *(undefined2 *)(iVar6 + 0x96) = 0xffff;
  return *(undefined2 *)0x92;
}


// ---- HELNOD_11_MAY_84_0858 @ 00ee:0858

void __stdcall16far HELNOD_11_MAY_84_0858(uint param_1,undefined4 param_2)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  
  uVar1 = DAT_00ee_0000;
  *(undefined2 *)0x94 = 0;
  while( true ) {
    uVar3 = (undefined2)((ulong)param_2 >> 0x10);
    if (param_1 <= *(uint *)0x94) {
      uVar3 = HELDSP_18_MAR_85_081a((int)param_2,uVar3);
      *(undefined2 *)0x96 = uVar3;
      return;
    }
    iVar2 = HELNOD_11_MAY_84_0385((int)param_2,uVar3);
    *(int *)0x96 = iVar2;
    if (iVar2 < 0) break;
    *(int *)0x94 = *(int *)0x94 + 1;
  }
  return;
}


// ---- HELNOD_11_MAY_84_089a @ 00ee:089a

int __stdcall16far HELNOD_11_MAY_84_089a(undefined2 param_1,undefined4 param_2)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  
  uVar1 = DAT_00ee_0000;
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  uVar4 = (undefined2)param_2;
  iVar2 = FUN_00ee_0002(uVar4,uVar5);
  *(int *)0x98 = iVar2;
  if (-1 < iVar2) {
    iVar2 = FUN_00ee_00c1(uVar4,uVar5);
    *(int *)0x98 = iVar2;
    if (-1 < iVar2) {
      uVar3 = HELDSP_18_MAR_85_0d37(param_1,uVar4,uVar5);
      *(undefined2 *)0x98 = uVar3;
      HELMEN_07_FEB_85_149c(uVar4,uVar5);
      iVar2 = *(int *)0x98;
    }
  }
  return iVar2;
}


// ---- HELNOD_11_MAY_84_08e5 @ 00ee:08e5

void __stdcall16far HELNOD_11_MAY_84_08e5(int param_1,undefined4 param_2)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  int iVar5;
  
  uVar1 = DAT_00ee_0000;
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  uVar3 = (undefined2)param_2;
  HELNOD_11_MAY_84_04f6(0,0x9a,DAT_00ee_0000,uVar3,uVar4);
  iVar5 = (int)((ulong)*(undefined4 *)0x9a >> 0x10);
  iVar2 = (int)*(undefined4 *)0x9a;
  if ((iVar5 == 0 && iVar2 == 0) || (*(int *)(iVar2 + 4) == param_1)) {
    uVar3 = HELDSP_18_MAR_85_081a(uVar3,uVar4);
  }
  else {
    iVar2 = HELNOD_11_MAY_84_0385(uVar3,uVar4);
    *(int *)0x9e = iVar2;
    if (iVar2 < 0) {
      return;
    }
    uVar3 = HELNOD_11_MAY_84_089a(param_1,uVar3,uVar4);
  }
  *(undefined2 *)0x9e = uVar3;
  return;
}


// ---- HELNOD_11_MAY_84_0949 @ 00ee:0949

uint __stdcall16far HELNOD_11_MAY_84_0949(undefined4 param_1)

{
  char *pcVar1;
  undefined1 *puVar2;
  char *pcVar3;
  undefined1 *puVar4;
  undefined2 uVar5;
  uint uVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  char *pcVar10;
  undefined1 *puVar11;
  char *pcVar12;
  undefined1 *puVar13;
  undefined2 uVar14;
  bool bVar15;
  
  uVar5 = DAT_00ee_0000;
  uVar14 = (undefined2)((ulong)param_1 >> 0x10);
  iVar9 = (int)param_1;
  if (*(int *)(iVar9 + 0x8e) == 9) {
    pcVar10 = (char *)(iVar9 + 0x7a);
    pcVar12 = (char *)0xab;
    bVar15 = true;
    iVar7 = 9;
    do {
      iVar8 = iVar7;
      iVar7 = iVar8;
      if (iVar8 == 0) goto LAB_00ee_0976;
      do {
        if (iVar7 == 0) break;
        iVar7 = iVar7 + -1;
        pcVar3 = pcVar12;
        pcVar12 = pcVar12 + 1;
        pcVar1 = pcVar10;
        pcVar10 = pcVar10 + 1;
        bVar15 = *pcVar1 == *pcVar3;
      } while (bVar15);
    } while (bVar15);
    iVar8 = iVar8 - iVar7;
LAB_00ee_0976:
    if (iVar8 == 0) {
      if (*(int *)(iVar9 + 0x9e) < 1) {
        uVar14 = HELDSP_18_MAR_85_081a(iVar9,uVar14);
      }
      else {
        uVar14 = HELNOD_11_MAY_84_0858(*(int *)(iVar9 + 0x9e),iVar9,uVar14);
      }
      *(undefined2 *)0xa0 = uVar14;
      if (*(uint *)0xa0 < 0x8000) {
        return 2;
      }
      return *(uint *)0xa0;
    }
  }
  uVar6 = HELNOD_11_MAY_84_0781(iVar9,uVar14);
  *(uint *)0xa0 = uVar6;
  if ((int)uVar6 < 0) {
    return uVar6;
  }
  *(undefined2 *)(iVar9 + 0x8e) = 9;
  puVar13 = (undefined1 *)(iVar9 + 0x7a);
  puVar11 = (undefined1 *)0xab;
  for (iVar7 = *(int *)(iVar9 + 0x8e); iVar7 != 0; iVar7 = iVar7 + -1) {
    puVar4 = puVar13;
    puVar13 = puVar13 + 1;
    puVar2 = puVar11;
    puVar11 = puVar11 + 1;
    *puVar4 = *puVar2;
  }
  uVar6 = HELNOD_11_MAY_84_068b(iVar9,uVar14);
  *(uint *)0xa0 = uVar6;
  if (-1 < (int)uVar6) {
    HELMEN_07_FEB_85_149c(iVar9,uVar14);
    HELDSP_18_MAR_85_068d(iVar9,uVar14);
    return 2;
  }
  return uVar6;
}


