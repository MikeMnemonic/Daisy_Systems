// ---- DEGRPU_11_APR_84_0002 @ 003f:0002

undefined2 __stdcall16far DEGRPU_11_APR_84_0002(undefined4 param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  char *pcVar2;
  undefined1 *puVar3;
  byte bVar4;
  undefined4 uVar5;
  undefined2 uVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  undefined1 *puVar10;
  undefined1 *puVar11;
  char *pcVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  bool bVar15;
  
  uVar6 = DAT_003f_0000;
  uVar5 = *(undefined4 *)((int)param_2 + 0x24);
  uVar13 = (undefined2)((ulong)uVar5 >> 0x10);
  iVar8 = (int)uVar5;
  while( true ) {
    bVar15 = true;
    if ((*(int *)(iVar8 + 2) == 0) ||
       (bVar15 = *(char *)(iVar8 + *(int *)(iVar8 + 6) + 8) == ' ', !bVar15)) break;
    *(int *)(iVar8 + 2) = *(int *)(iVar8 + 2) + -1;
    *(int *)(iVar8 + 6) = *(int *)(iVar8 + 6) + 1;
  }
  pcVar12 = (char *)(iVar8 + *(int *)(iVar8 + 6) + 8);
  iVar7 = *(int *)(iVar8 + 2);
  do {
    iVar9 = iVar7;
    iVar7 = iVar9;
    if (iVar9 == 0) goto LAB_003f_0055;
    do {
      if (iVar7 == 0) break;
      iVar7 = iVar7 + -1;
      pcVar2 = pcVar12;
      pcVar12 = pcVar12 + 1;
      bVar15 = *pcVar2 == '.';
    } while (!bVar15);
  } while (!bVar15);
  iVar9 = iVar9 - iVar7;
LAB_003f_0055:
  if (iVar9 + -1 != -1) {
    *(int *)(iVar8 + 2) = iVar9 + -1;
  }
  if (((*(int *)(iVar8 + 2) != 0) &&
      (bVar4 = *(byte *)(iVar8 + *(int *)(iVar8 + 6) + 8), 0x40 < bVar4)) && (bVar4 < 0x7b)) {
    uVar14 = (undefined2)((ulong)param_1 >> 0x10);
    iVar9 = (int)param_1;
    *(int *)(iVar9 + 0x12) = *(int *)(iVar8 + 2) + 6;
    puVar11 = (undefined1 *)(iVar9 + 0xaa);
    puVar10 = (undefined1 *)0x0;
    for (iVar7 = 6; iVar7 != 0; iVar7 = iVar7 + -1) {
      puVar3 = puVar11;
      puVar11 = puVar11 + 1;
      puVar1 = puVar10;
      puVar10 = puVar10 + 1;
      *puVar3 = *puVar1;
    }
    puVar11 = (undefined1 *)(iVar8 + *(int *)(iVar8 + 6) + 8);
    puVar10 = (undefined1 *)(iVar9 + 0xb0);
    for (iVar8 = *(int *)(iVar8 + 2); iVar8 != 0; iVar8 = iVar8 + -1) {
      puVar3 = puVar10;
      puVar10 = puVar10 + 1;
      puVar1 = puVar11;
      puVar11 = puVar11 + 1;
      *puVar3 = *puVar1;
    }
    puVar11 = (undefined1 *)(iVar9 + *(int *)(iVar9 + 0x12) + 0xaa);
    puVar10 = (undefined1 *)0x6;
    for (iVar8 = 5; iVar8 != 0; iVar8 = iVar8 + -1) {
      puVar3 = puVar11;
      puVar11 = puVar11 + 1;
      puVar1 = puVar10;
      puVar10 = puVar10 + 1;
      *puVar3 = *puVar1;
    }
    *(int *)(iVar9 + 0x12) = *(int *)(iVar9 + 0x12) + 5;
  }
  return 2;
}


// ---- DEGRPU_11_APR_84_00dd @ 003f:00dd

void __stdcall16far DEGRPU_11_APR_84_00dd(int param_1,undefined4 param_2)

{
  char cVar1;
  int iVar2;
  undefined2 uVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  int iVar7;
  int iVar8;
  undefined2 unaff_SS;
  int iVar9;
  undefined4 *local_8;
  
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  DETB08_12_JUL_83_0002((int)param_2,uVar6);
  while( true ) {
    iVar2 = DETB07_12_JUL_83_0002(&local_8,unaff_SS,(int)param_2,uVar6);
    if (iVar2 != 2) break;
    iVar7 = (int)((ulong)*local_8 >> 0x10);
    iVar4 = (int)*local_8;
    iVar2 = 0;
    iVar9 = 0;
    iVar5 = iVar4;
    iVar8 = iVar7;
    while( true ) {
      DEFI07_31_OCT_83_0002(0xff,0xff,iVar2,iVar9,iVar5,iVar8);
      if (iVar7 == 0 && iVar4 == 0) break;
      cVar1 = *(char *)(iVar4 + 3);
      if ((((cVar1 == '\x01') || (cVar1 == '\x03')) || (cVar1 == '\x02')) || (cVar1 == '\a')) {
        uVar3 = DEOB04_12_JUL_83_0002(0,iVar4,iVar7);
        *(undefined2 *)(iVar4 + 7) = uVar3;
        if (param_1 != 0) {
          uVar3 = DEOB04_12_JUL_83_0002(param_1,iVar4,iVar7);
          *(undefined2 *)(iVar4 + 7) = uVar3;
        }
      }
      iVar8 = (int)((ulong)*local_8 >> 0x10);
      iVar5 = (int)*local_8;
      iVar2 = iVar4;
      iVar9 = iVar7;
    }
  }
  return;
}


// ---- DEGRPU_11_APR_84_034a @ 003f:034a

void __stdcall16far DEGRPU_11_APR_84_034a(undefined4 param_1,undefined4 param_2)

{
  undefined4 uVar1;
  undefined4 *puVar2;
  uint in_AX;
  undefined1 extraout_AH;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  uVar3 = (undefined2)param_2;
  DEPRMP_09_MAY_84_043f(in_AX & 0xff00,uVar3,uVar4);
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  uVar1 = *(undefined4 *)((int)param_1 + 0x56);
  DEDR05_06_JAN_84_0002(0,(int)uVar1,(int)((ulong)uVar1 >> 0x10),0,0,uVar3,uVar4);
  puVar2 = (undefined4 *)*(undefined4 *)((int)param_1 + 0x4a);
  DEIDSH_17_JAN_84_05c3
            ((int)*puVar2,(int)((ulong)*puVar2 >> 0x10),*(undefined2 *)((undefined4 *)puVar2 + 2),
             0x7ffe,CONCAT11(extraout_AH,1),uVar3,uVar4);
  return;
}


// ---- DEGRPU_11_APR_84_03b1 @ 003f:03b1

uint __stdcall16far DEGRPU_11_APR_84_03b1(undefined4 param_1,undefined4 param_2)

{
  undefined4 *puVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  uint local_a;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined4 *)*(undefined4 *)((int)param_1 + 0x4a);
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  uVar2 = (undefined2)param_2;
  local_a = DEIDSH_17_JAN_84_04af
                      ((int)*puVar1,(int)((ulong)*puVar1 >> 0x10),
                       *(undefined2 *)((undefined4 *)puVar1 + 2),0x7ffe,1,uVar2,uVar4);
  if (1 < (int)local_a) {
    local_a = DEDR10_06_JAN_84_0002(0x7ffe,0x4000,1,(int)param_1 + 0x56,uVar3,uVar2,uVar4);
    DEPRMP_09_MAY_84_03e0(1,local_a & 0xff00,uVar2,uVar4);
  }
  return local_a;
}


// ---- DEGRPU_11_APR_84_042a @ 003f:042a

int __stdcall16far DEGRPU_11_APR_84_042a(undefined2 param_1,undefined4 param_2,undefined4 param_3)

{
  undefined4 uVar1;
  uint uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  int local_16;
  uint local_12;
  undefined1 local_10 [4];
  undefined4 *local_c;
  int local_8;
  undefined2 uStack_6;
  
  local_16 = 2;
  uVar1 = *(undefined4 *)((int)param_2 + 0x46);
  uStack_6 = (undefined2)((ulong)uVar1 >> 0x10);
  local_8 = (int)uVar1;
  DETB08_12_JUL_83_0002(local_8,uStack_6);
  if (*(int *)(local_8 + 8) != 0) {
    uVar2 = SYSL_0087(0,*(int *)(local_8 + 8) << 2,0,local_10,unaff_SS);
    if (uVar2 < 0x8000) {
      local_16 = DETB07_12_JUL_83_0002(&local_c,unaff_SS,local_8,uStack_6);
      local_12 = 0;
      while( true ) {
        iVar3 = local_10._0_2_;
        uVar4 = local_10._2_2_;
        if ((local_16 != 2) || (*(uint *)(local_8 + 8) <= local_12)) break;
        uVar1 = *local_c;
        *(undefined2 *)(iVar3 + local_12 * 4) = (int)uVar1;
        *(undefined2 *)(iVar3 + local_12 * 4 + 2) = (int)((ulong)uVar1 >> 0x10);
        local_12 = local_12 + 1;
        local_16 = DETB07_12_JUL_83_0002(&local_c,unaff_SS,local_8,uStack_6);
      }
      local_16 = DEIDSH_17_JAN_84_05c3
                           (iVar3,uVar4,*(undefined2 *)(local_8 + 8),0x7ffe,param_1,(int)param_3,
                            (int)((ulong)param_3 >> 0x10));
      SYSL_0090(local_10._0_2_,local_10._2_2_);
    }
    else {
      local_16 = 0xfe87;
    }
  }
  return local_16;
}


// ---- DEGRPU_11_APR_84_0511 @ 003f:0511

int __stdcall16far
DEGRPU_11_APR_84_0511
          (uint param_1,undefined2 param_2,undefined2 param_3,undefined4 param_4,undefined4 param_5)

{
  undefined4 uVar1;
  uint uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  int local_18;
  uint local_14;
  undefined1 local_12 [4];
  undefined4 *local_e;
  int local_a;
  undefined2 uStack_8;
  uint local_6;
  
  local_18 = 2;
  uVar1 = *(undefined4 *)((int)param_4 + 0x46);
  uStack_8 = (undefined2)((ulong)uVar1 >> 0x10);
  local_a = (int)uVar1;
  if (param_1 < *(uint *)(local_a + 8)) {
    local_6 = *(uint *)(local_a + 8) - param_1;
    uVar2 = SYSL_0087(0,local_6 * 4,0,local_12,unaff_SS);
    if (uVar2 < 0x8000) {
      DETB09_12_JUL_83_0002(param_1,local_a,uStack_8);
      local_18 = DETB07_12_JUL_83_0002(&local_e,unaff_SS,local_a,uStack_8);
      local_14 = 0;
      while( true ) {
        iVar3 = local_12._0_2_;
        uVar4 = local_12._2_2_;
        if ((local_18 != 2) || (local_6 <= local_14)) break;
        uVar1 = *local_e;
        *(undefined2 *)(iVar3 + local_14 * 4) = (int)uVar1;
        *(undefined2 *)(iVar3 + local_14 * 4 + 2) = (int)((ulong)uVar1 >> 0x10);
        local_14 = local_14 + 1;
        local_18 = DETB07_12_JUL_83_0002(&local_e,unaff_SS,local_a,uStack_8);
      }
      DEFR14_24_APR_84_0060(param_3,local_6,iVar3,uVar4);
      local_18 = DEIDSH_17_JAN_84_04af
                           (local_12._0_2_,local_12._2_2_,local_6,0x7ffe,param_2,(int)param_5,
                            (int)((ulong)param_5 >> 0x10));
      SYSL_0090(local_12._0_2_,local_12._2_2_);
    }
    else {
      local_18 = 0xfe87;
    }
  }
  return local_18;
}


// ---- DEGRPU_11_APR_84_060e @ 003f:060e

void __stdcall16far
DEGRPU_11_APR_84_060e(undefined2 param_1,undefined2 param_2,undefined4 param_3,undefined4 param_4)

{
  DEGRPU_11_APR_84_0511
            (0,param_1,param_2,(int)param_3,(int)((ulong)param_3 >> 0x10),(int)param_4,
             (int)((ulong)param_4 >> 0x10));
  return;
}


// ---- DEGRPU_11_APR_84_0635 @ 003f:0635

int __stdcall16far DEGRPU_11_APR_84_0635(uint *param_1,undefined4 param_2,undefined4 param_3)

{
  uint uVar1;
  uint uVar2;
  undefined4 uVar3;
  int iVar4;
  uint uVar5;
  uint *puVar6;
  uint uVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 unaff_SS;
  bool bVar12;
  bool bVar13;
  undefined4 *local_10;
  int local_c;
  undefined2 local_a;
  undefined4 local_8;
  
  uVar8 = (undefined2)((ulong)param_3 >> 0x10);
  uVar3 = *(undefined4 *)((int)param_3 + 2);
  local_a = (undefined2)((ulong)uVar3 >> 0x10);
  local_c = (int)uVar3;
  uVar1 = *(uint *)(local_c + 0x5c);
  uVar2 = *(uint *)(local_c + 0x5a);
  *param_1 = 0x7fff;
  uVar9 = (undefined2)((ulong)param_2 >> 0x10);
  DETB08_12_JUL_83_0002((int)param_2,uVar9);
  while( true ) {
    iVar4 = DETB07_12_JUL_83_0002(&local_10,unaff_SS,(int)param_2,uVar9);
    if (iVar4 < 0) {
      return iVar4;
    }
    if (iVar4 == 3) break;
    local_8 = *local_10;
    uVar10 = (undefined2)((ulong)local_8 >> 0x10);
    iVar4 = (int)local_8;
    uVar5 = *(uint *)(iVar4 + 8);
    bVar12 = uVar5 < uVar1;
    bVar13 = uVar5 == uVar1;
    if (uVar5 <= uVar1) {
      uVar5 = *(uint *)(iVar4 + 10);
      bVar12 = uVar5 < uVar2;
      bVar13 = uVar5 == uVar2;
      if (uVar5 <= uVar2) {
        uVar7 = *(int *)(iVar4 + 8) + *(int *)(iVar4 + 0xe);
        bVar12 = uVar7 < uVar1;
        bVar13 = uVar7 == uVar1;
        if (uVar7 <= uVar1) {
          uVar5 = uVar5 + *(int *)(iVar4 + 0xc);
          bVar12 = uVar5 < uVar2;
          bVar13 = uVar5 == uVar2;
        }
      }
    }
    if (!bVar12 && !bVar13) {
      return -0x19b;
    }
    uVar11 = (undefined2)((ulong)param_1 >> 0x10);
    puVar6 = (uint *)param_1;
    if (*param_1 == 0x7fff) {
      *param_1 = *(uint *)(iVar4 + 8);
      puVar6[1] = *(uint *)(iVar4 + 10);
      puVar6[3] = *(uint *)(iVar4 + 0xe);
      uVar5 = *(uint *)(iVar4 + 0xc);
    }
    else {
      uVar5 = UTARI2_0240(*(undefined2 *)(iVar4 + 8),*param_1);
      uVar10 = (undefined2)((ulong)local_8 >> 0x10);
      iVar4 = UTARI2_0259(*(int *)((int)local_8 + 8) + *(int *)((int)local_8 + 0xe),
                          *param_1 + puVar6[3]);
      *param_1 = uVar5;
      puVar6[3] = iVar4 - uVar5;
      uVar5 = UTARI2_0240(*(undefined2 *)((int)local_8 + 10),puVar6[1]);
      uVar10 = (undefined2)((ulong)local_8 >> 0x10);
      iVar4 = UTARI2_0259(*(int *)((int)local_8 + 10) + *(int *)((int)local_8 + 0xc),
                          puVar6[1] + puVar6[2]);
      puVar6[1] = uVar5;
      uVar5 = iVar4 - uVar5;
    }
    puVar6[2] = uVar5;
    if ((((uVar1 < *param_1) || (uVar2 < puVar6[1])) || (uVar1 < *param_1 + puVar6[3])) ||
       (uVar2 < puVar6[1] + puVar6[2])) {
      DEHK07_31_OCT_83_0002(0xfe65,(int)param_3,uVar8);
      return -0x19b;
    }
  }
  return 2;
}


// ---- DEGRPU_11_APR_84_07d6 @ 003f:07d6

uint __stdcall16far DEGRPU_11_APR_84_07d6(undefined4 param_1,undefined4 param_2)

{
  uint uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  undefined4 *local_c;
  undefined1 local_8 [4];
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  DETB08_12_JUL_83_0002(iVar2,uVar3);
  do {
    uVar1 = DETB07_12_JUL_83_0002(&local_c,unaff_SS,iVar2,uVar3);
    if ((int)uVar1 < 0) {
      return uVar1;
    }
    if (uVar1 == 3) {
      *(undefined2 *)(iVar2 + 8) = 0;
      return 2;
    }
    uVar4 = (undefined2)((ulong)param_2 >> 0x10);
    uVar1 = DEFI04_10_MAY_84_0002
                      (local_8,unaff_SS,(int)*local_c,(int)((ulong)*local_c >> 0x10),(int)param_2,
                       uVar4);
    if ((int)uVar1 < 0) {
      return uVar1;
    }
    uVar1 = DEFR05_27_MAR_84_00cb
                      ((int)*local_c,(int)((ulong)*local_c >> 0x10),local_8._0_2_,local_8._2_2_,
                       (int)param_2,uVar4);
  } while (uVar1 < 0x8000);
  return uVar1;
}


// ---- DEGRPU_11_APR_84_085c @ 003f:085c

uint __stdcall16far DEGRPU_11_APR_84_085c(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  uint uVar1;
  int iVar2;
  undefined2 *puVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  undefined4 local_26;
  undefined4 local_22;
  undefined2 local_1e;
  undefined4 local_1c;
  undefined4 local_18;
  undefined2 *local_14;
  int local_10;
  undefined2 uStack_e;
  undefined4 *local_c [2];
  
  if ((param_2._2_2_ == 0 && (int)param_2 == 0) && (param_1._2_2_ == 0 && (int)param_1 == 0)) {
    return 2;
  }
  if (param_2._2_2_ == 0 && (int)param_2 == 0) {
    local_18 = 0;
    local_1c = 0;
  }
  else {
    uVar1 = DETB09_12_JUL_83_0002(0,(int)param_2,param_2._2_2_);
    if (0x7fff < uVar1) {
      return uVar1;
    }
  }
  if (param_1._2_2_ == 0 && (int)param_1 == 0) {
    local_22 = 0;
    local_26 = 0;
  }
  else {
    uVar1 = DETB09_12_JUL_83_0002(0,(int)param_1,param_1._2_2_);
    if ((int)uVar1 < 0) {
      return uVar1;
    }
  }
  uVar4 = (undefined2)((ulong)param_3 >> 0x10);
  iVar2 = (int)param_3;
  local_10 = iVar2 + 0x9c;
  uStack_e = uVar4;
  DETB14_12_JUL_83_0002(&local_1e,unaff_SS,local_10,uVar4);
  DETB09_12_JUL_83_0002(local_1e,local_10,uStack_e);
  do {
    if (param_2._2_2_ != 0 || (int)param_2 != 0) {
      uVar1 = DETB07_12_JUL_83_0002(local_c,unaff_SS,(int)param_2,param_2._2_2_);
      if ((int)uVar1 < 0) {
        return uVar1;
      }
      if (uVar1 == 3) {
        return 2;
      }
      local_18 = *local_c[0];
      uVar1 = DEFI04_10_MAY_84_0002
                        (&local_1c,unaff_SS,(int)local_18,(int)((ulong)local_18 >> 0x10),iVar2,uVar4
                        );
      if ((int)uVar1 < 0) {
        return uVar1;
      }
    }
    if (param_1._2_2_ != 0 || (int)param_1 != 0) {
      uVar1 = DETB07_12_JUL_83_0002(local_c,unaff_SS,(int)param_1,param_1._2_2_);
      if ((int)uVar1 < 0) {
        return uVar1;
      }
      if (uVar1 == 3) {
        return 2;
      }
      local_22 = *local_c[0];
      uVar1 = DEFI04_10_MAY_84_0002
                        (&local_26,unaff_SS,(int)local_22,(int)((ulong)local_22 >> 0x10),iVar2,uVar4
                        );
      if ((int)uVar1 < 0) {
        return uVar1;
      }
    }
    uVar1 = DETB12_12_JUL_83_0002(&local_14,unaff_SS,local_10,uStack_e);
    if ((int)uVar1 < 0) {
      return uVar1;
    }
    uVar5 = (undefined2)((ulong)local_14 >> 0x10);
    puVar3 = (undefined2 *)local_14;
    *local_14 = (int)local_18;
    puVar3[1] = (int)((ulong)local_18 >> 0x10);
    puVar3[2] = (int)local_1c;
    puVar3[3] = (int)((ulong)local_1c >> 0x10);
    puVar3[4] = (int)local_22;
    puVar3[5] = (int)((ulong)local_22 >> 0x10);
    puVar3[6] = (int)local_26;
    puVar3[7] = (int)((ulong)local_26 >> 0x10);
  } while( true );
}


// ---- DEGRPU_11_APR_84_0a02 @ 003f:0a02

uint __stdcall16far DEGRPU_11_APR_84_0a02(undefined2 param_1,undefined4 param_2,undefined4 param_3)

{
  int iVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 *puVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  uint local_1e;
  int local_1c;
  undefined1 local_18 [4];
  undefined4 local_14;
  undefined4 *local_10;
  undefined4 *local_c;
  int local_8;
  undefined2 uStack_6;
  
  local_1e = 2;
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  uVar2 = *(undefined4 *)((int)param_2 + 0x46);
  uStack_6 = (undefined2)((ulong)uVar2 >> 0x10);
  local_8 = (int)uVar2;
  local_c = (undefined4 *)*(undefined4 *)((int)param_2 + 0x4a);
  uVar6 = (undefined2)((ulong)local_c >> 0x10);
  *(int *)((undefined4 *)local_c + 3) = *(int *)(local_8 + 8) + *(int *)((undefined4 *)local_c + 2);
  while (-1 < (int)local_1e) {
    uVar6 = (undefined2)((ulong)local_c >> 0x10);
    puVar4 = (undefined4 *)local_c;
    if (*(uint *)(puVar4 + 3) <= *(uint *)((int)puVar4 + 10)) break;
    local_1e = DETB01_12_JUL_83_0002(puVar4,uVar6);
  }
  if (0x7fff < local_1e) {
    return local_1e;
  }
  DETB08_12_JUL_83_0002(local_8,uStack_6);
  DETB08_12_JUL_83_0002((undefined4 *)local_c,(int)((ulong)local_c >> 0x10));
  local_14 = *local_c;
  iVar1 = *(int *)((undefined4 *)local_c + 2);
  local_1c = iVar1;
  do {
    local_1e = DETB07_12_JUL_83_0002(&local_10,unaff_SS,local_8,uStack_6);
    do {
      if (((int)local_1e < 0) || (local_1e == 3)) {
        *(int *)((undefined4 *)local_c + 2) = local_1c;
        if ((int)local_1e < 0) {
          return local_1e;
        }
        DEFR14_24_APR_84_0060
                  (0x4000,*(undefined2 *)(local_8 + 8),(int)local_14 + iVar1 * 4,
                   (int)((ulong)local_14 >> 0x10));
        return 2;
      }
      uVar6 = (undefined2)((ulong)param_3 >> 0x10);
      iVar5 = (int)param_3;
      local_1e = DEFR03_22_MAR_84_02b0
                           (param_1,local_18,unaff_SS,(int)*local_10,(int)((ulong)*local_10 >> 0x10)
                            ,iVar5,uVar6);
    } while ((int)local_1e < 0);
    uVar7 = local_18._2_2_;
    iVar3 = local_18._0_2_;
    UTARI2_0002(*(undefined2 *)(iVar3 + 6),iVar3,uVar7);
    *(int *)(iVar5 + 0x140) = iVar3;
    *(undefined2 *)(iVar5 + 0x142) = uVar7;
    uVar6 = (undefined2)((ulong)local_14 >> 0x10);
    *(undefined2 *)((int)local_14 + local_1c * 4) = local_18._0_2_;
    *(undefined2 *)((int)local_14 + local_1c * 4 + 2) = local_18._2_2_;
    local_1c = local_1c + 1;
  } while( true );
}


