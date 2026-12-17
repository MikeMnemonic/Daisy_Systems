// ---- HELLEX_07_AUG_84_0002 @ 00f0:0002

undefined2 __stdcall16far
HELLEX_07_AUG_84_0002(undefined2 param_1,undefined4 param_2,undefined1 *param_3,undefined4 param_4)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  char *pcVar3;
  undefined1 *puVar4;
  char cVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  uint uVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  undefined1 *puVar12;
  undefined1 *puVar13;
  char *pcVar14;
  undefined2 uVar15;
  undefined1 in_CF;
  bool bVar16;
  
  uVar6 = DAT_00f0_0000;
  *param_3 = 0;
  uVar15 = (undefined2)((ulong)param_4 >> 0x10);
  iVar11 = (int)param_4;
  uVar8 = CONCAT11(in_CF,*(undefined1 *)(iVar11 + 0x1a4));
  if ((((uVar8 >> 1 | uVar8 << 8) & 0x100) == 0) || (uVar8 = *(uint *)(iVar11 + 0x1a2), uVar8 == 0))
  {
    *(undefined1 *)(iVar11 + 0x1a4) = 0;
    *(undefined2 *)(iVar11 + 0x1a2) = 0;
    *(undefined1 *)(iVar11 + 0x1a5) = 0;
    *(undefined2 *)0x4 = 0;
    UTIO_0002(param_1,(int)param_2,(int)((ulong)param_2 >> 0x10),(int)*(undefined4 *)(iVar11 + 0xa4)
              ,(int)((ulong)*(undefined4 *)(iVar11 + 0xa4) >> 0x10));
    uVar8 = HELINP_07_AUG_84_0002
                      (0x36,uVar6,4,uVar6,0x78,(int)*(undefined4 *)(iVar11 + 0xa0),
                       (int)((ulong)*(undefined4 *)(iVar11 + 0xa0) >> 0x10));
    *(uint *)0x8 = uVar8;
    if (0x7fff < uVar8) {
      return 0xfef6;
    }
  }
  else {
    *(undefined1 *)(iVar11 + 0x1a4) = 0;
    *(undefined2 *)0x8 = 2;
    uVar7 = 0x78;
    if (uVar8 < 0x79) {
      uVar7 = *(undefined2 *)(iVar11 + 0x1a2);
    }
    *(undefined2 *)0x4 = uVar7;
    puVar12 = (undefined1 *)(iVar11 + 0x12a);
    puVar13 = (undefined1 *)0x36;
    for (iVar9 = *(int *)0x4; iVar9 != 0; iVar9 = iVar9 + -1) {
      puVar2 = puVar13;
      puVar13 = puVar13 + 1;
      puVar1 = puVar12;
      puVar12 = puVar12 + 1;
      *puVar2 = *puVar1;
    }
  }
  iVar9 = *(int *)0x4;
  if (iVar9 != 0) {
    cVar5 = *(char *)(iVar9 + 0x35);
    *(char *)0xae = cVar5;
    if (cVar5 == '\r') {
      *(int *)0x4 = iVar9 + -1;
    }
    else {
      if (*(char *)0xae == -0x6b) {
        *(int *)0x4 = *(int *)0x4 + -1;
        *(undefined1 *)(iVar11 + 0x1a5) = 0xff;
      }
      UTIO_002e((int)*(undefined4 *)(iVar11 + 0xa4),
                (int)((ulong)*(undefined4 *)(iVar11 + 0xa4) >> 0x10));
    }
  }
  if (*(int *)0x8 == 0x101) {
    *param_3 = 0xff;
    return 2;
  }
  pcVar14 = (char *)0x36;
  bVar16 = false;
  iVar9 = *(int *)0x4;
  do {
    iVar10 = iVar9;
    iVar9 = iVar10;
    if (iVar10 == 0) goto LAB_00f0_011b;
    do {
      if (iVar9 == 0) break;
      iVar9 = iVar9 + -1;
      pcVar3 = pcVar14;
      pcVar14 = pcVar14 + 1;
      bVar16 = *pcVar3 == ' ';
    } while (bVar16);
  } while (bVar16);
  iVar10 = iVar10 - iVar9;
LAB_00f0_011b:
  iVar9 = iVar10 + -1;
  *(int *)0x6 = iVar9;
  if (iVar9 == -1) {
    *(undefined2 *)0x0 = 0x36;
    *(undefined2 *)0x2 = uVar6;
    *(undefined2 *)0x4 = 0;
    goto LAB_00f0_0160;
  }
  *(int *)0x0 = iVar10 + 0x35;
  *(undefined2 *)0x2 = uVar6;
  iVar9 = *(int *)0x4 - iVar9;
  pcVar14 = (char *)((int)*(undefined4 *)0x0 + iVar9 + -1);
  bVar16 = pcVar14 == (char *)0x0;
  if (iVar9 == 0) {
LAB_00f0_0148:
    iVar9 = iVar9 + -1;
  }
  else {
    do {
      if (iVar9 == 0) break;
      iVar9 = iVar9 + -1;
      pcVar3 = pcVar14;
      pcVar14 = pcVar14 + -1;
      bVar16 = *pcVar3 == ' ';
    } while (bVar16);
    if (bVar16) goto LAB_00f0_0148;
  }
  *(int *)0x4 = iVar9 + 1;
LAB_00f0_0160:
  if (*(int *)0x4 != 0) {
    iVar9 = *(int *)0x4;
    *(int *)(iVar11 + 0x1a2) = iVar9;
    puVar12 = (undefined1 *)(iVar11 + 0x12a);
    puVar1 = (undefined1 *)*(undefined4 *)0x0;
    puVar13 = (undefined1 *)puVar1;
    for (; iVar9 != 0; iVar9 = iVar9 + -1) {
      puVar4 = puVar12;
      puVar12 = puVar12 + 1;
      puVar2 = puVar13;
      puVar13 = puVar13 + 1;
      *puVar4 = *puVar2;
    }
  }
  return 2;
}


// ---- HELLEX_07_AUG_84_0190 @ 00f0:0190

undefined2 __stdcall16far
HELLEX_07_AUG_84_0190(undefined2 *param_1,undefined2 *param_2,undefined4 param_3)

{
  undefined2 uVar1;
  undefined2 uVar2;
  int iVar3;
  undefined2 uVar4;
  
  uVar2 = DAT_00f0_0000;
  *param_2 = 0xffff;
  *param_1 = 0;
  uVar4 = (undefined2)((ulong)param_3 >> 0x10);
  iVar3 = (int)param_3;
  *(int *)0xa = iVar3 + 0x12a;
  *(undefined2 *)0xc = uVar4;
  uVar1 = *(undefined2 *)(iVar3 + 0x1a2);
  *(undefined2 *)0xe = uVar1;
  HELMEN_07_FEB_85_1120
            (0x10,uVar2,0x12,uVar2,uVar1,(int)*(undefined4 *)0xa,
             (int)((ulong)*(undefined4 *)0xa >> 0x10),iVar3,uVar4);
  if (*(int *)0x12 != -1) {
    *param_2 = *(undefined2 *)0x12;
    *param_1 = *(undefined2 *)0x10;
  }
  return 2;
}


// ---- HELLEX_07_AUG_84_01fb @ 00f0:01fb

void __stdcall16far
HELLEX_07_AUG_84_01fb
          (int *param_1,uint *param_2,uint param_3,uint param_4,uint param_5,undefined4 param_6)

{
  char *pcVar1;
  undefined2 uVar2;
  int iVar3;
  int iVar4;
  char *pcVar5;
  undefined2 uVar6;
  bool bVar7;
  
  uVar2 = DAT_00f0_0000;
  *param_2 = param_4;
  *param_1 = 0;
  if (param_5 <= param_4) {
    return;
  }
  param_5 = param_5 - param_4;
  bVar7 = param_5 == param_3;
  if (param_5 < param_3) {
    *(uint *)0x18 = param_5;
  }
  else {
    *(uint *)0x18 = param_3;
  }
  uVar6 = (undefined2)((ulong)param_6 >> 0x10);
  pcVar5 = (char *)((int)param_6 + param_4);
  iVar3 = *(int *)0x18;
  do {
    iVar4 = iVar3;
    iVar3 = iVar4;
    if (iVar4 == 0) goto LAB_00f0_024c;
    do {
      if (iVar3 == 0) break;
      iVar3 = iVar3 + -1;
      pcVar1 = pcVar5;
      pcVar5 = pcVar5 + 1;
      bVar7 = *pcVar1 == ' ';
    } while (bVar7);
  } while (bVar7);
  iVar4 = iVar4 - iVar3;
LAB_00f0_024c:
  *(uint *)0x16 = iVar4 - 1U;
  if (*(uint *)0x18 <= iVar4 - 1U) {
    return;
  }
  iVar3 = *(int *)0x16;
  param_4 = param_4 + iVar3;
  *param_2 = param_4;
  iVar3 = *(int *)0x18 - iVar3;
  pcVar5 = (char *)((int)param_6 + param_4 + iVar3 + -1);
  bVar7 = pcVar5 == (char *)0x0;
  if (iVar3 != 0) {
    do {
      if (iVar3 == 0) break;
      iVar3 = iVar3 + -1;
      pcVar1 = pcVar5;
      pcVar5 = pcVar5 + -1;
      bVar7 = *pcVar1 == ' ';
    } while (bVar7);
    if (!bVar7) goto LAB_00f0_027f;
  }
  iVar3 = iVar3 + -1;
LAB_00f0_027f:
  *param_1 = iVar3 + 1;
  return;
}


// ---- HELLEX_07_AUG_84_028b @ 00f0:028b

void __stdcall16far
HELLEX_07_AUG_84_028b(undefined2 *param_1,undefined2 *param_2,uint param_3,char *param_4)

{
  char *pcVar1;
  undefined2 uVar2;
  int iVar3;
  int iVar4;
  char *pcVar5;
  bool bVar6;
  
  uVar2 = DAT_00f0_0000;
  *param_2 = 0;
  *param_1 = 0;
  bVar6 = param_3 == 0x3c;
  if (param_3 < 0x3c) {
    *(uint *)0x1c = param_3;
  }
  else {
    *(undefined2 *)0x1c = 0x3c;
  }
  pcVar5 = (char *)param_4;
  iVar3 = *(int *)0x1c;
  do {
    iVar4 = iVar3;
    iVar3 = iVar4;
    if (iVar4 == 0) goto LAB_00f0_02ca;
    do {
      if (iVar3 == 0) break;
      iVar3 = iVar3 + -1;
      pcVar1 = pcVar5;
      pcVar5 = pcVar5 + 1;
      bVar6 = *pcVar1 == ' ';
    } while (!bVar6);
  } while (!bVar6);
  iVar4 = iVar4 - iVar3;
LAB_00f0_02ca:
  *(int *)0x1a = iVar4 + -1;
  if (iVar4 + -1 == -1) {
    *(undefined2 *)0x1a = *(undefined2 *)0x1c;
  }
  *param_1 = *(undefined2 *)0x1a;
  return;
}


// ---- HELLEX_07_AUG_84_02e8 @ 00f0:02e8

void __stdcall16far HELLEX_07_AUG_84_02e8(undefined2 *param_1,uint param_2,undefined4 param_3)

{
  char *pcVar1;
  int iVar2;
  undefined4 uVar3;
  undefined2 uVar4;
  int iVar5;
  int iVar6;
  char *pcVar7;
  undefined2 uVar8;
  bool bVar9;
  
  uVar4 = DAT_00f0_0000;
  *param_1 = 0;
  uVar8 = (undefined2)((ulong)param_3 >> 0x10);
  iVar6 = (int)param_3;
  HELLEX_07_AUG_84_028b(0x30,uVar4,0x2e,uVar4,param_2,iVar6,uVar8);
  if (*(int *)0x30 == 0) {
    return;
  }
  if (*(char *)(iVar6 + *(int *)0x2e) == '/') {
    *(int *)0x2e = *(int *)0x2e + 1;
  }
  if (param_2 < *(uint *)0x2e) {
    return;
  }
  iVar2 = *(int *)0x2e;
  *(int *)0x2a = iVar6 + iVar2;
  *(undefined2 *)0x2c = uVar8;
  iVar5 = *(int *)0x30;
  pcVar7 = (char *)(iVar6 + iVar2 + iVar5 + -1);
  bVar9 = pcVar7 == (char *)0x0;
  if (iVar5 != 0) {
    do {
      if (iVar5 == 0) break;
      iVar5 = iVar5 + -1;
      pcVar1 = pcVar7;
      pcVar7 = pcVar7 + -1;
      bVar9 = *pcVar1 == '.';
    } while (!bVar9);
    if (bVar9) goto LAB_00f0_0357;
  }
  iVar5 = iVar5 + -1;
LAB_00f0_0357:
  *(int *)0x1e = iVar5;
  if (iVar5 == -1) {
    uVar3 = *(undefined4 *)0x2a;
    *(undefined2 *)0x22 = (int)uVar3;
    *(undefined2 *)0x24 = (int)((ulong)uVar3 >> 0x10);
    iVar6 = *(int *)0x30;
  }
  else {
    uVar3 = *(undefined4 *)0x2a;
    iVar6 = *(int *)0x1e;
    *(int *)0x22 = (int)uVar3 + iVar6 + 1;
    *(undefined2 *)0x24 = (int)((ulong)uVar3 >> 0x10);
    iVar6 = (*(int *)0x30 - iVar6) + -1;
  }
  *(int *)0x26 = iVar6;
  iVar6 = UTNTX2_04ed(0x28,uVar4,(int)*(undefined4 *)0x22,(int)((ulong)*(undefined4 *)0x22 >> 0x10),
                      *(undefined2 *)0x26);
  if (-1 < iVar6) {
    *param_1 = *(undefined2 *)0x28;
  }
  return;
}


// ---- HELLEX_07_AUG_84_03b2 @ 00f0:03b2

undefined2 __stdcall16far HELLEX_07_AUG_84_03b2(uint param_1,undefined4 param_2)

{
  undefined2 uVar1;
  
  uVar1 = DAT_00f0_0000;
  if (param_1 == 0) {
    uVar1 = 0;
  }
  else {
    *(undefined2 *)0x34 = 1;
    *(undefined2 *)0x32 = 0;
    while (*(uint *)0x32 < param_1) {
      if (*(char *)((int)param_2 + *(uint *)0x32) == '.') {
        *(int *)0x34 = *(int *)0x34 + 1;
      }
      *(int *)0x32 = *(int *)0x32 + 1;
    }
    uVar1 = *(undefined2 *)0x34;
  }
  return uVar1;
}


