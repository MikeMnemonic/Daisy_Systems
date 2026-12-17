// ---- HELMEN_07_FEB_85_0002 @ 00f2:0002

uint __stdcall16far HELMEN_07_FEB_85_0002(byte param_1,undefined4 param_2)

{
  undefined1 uVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  undefined1 *puVar4;
  undefined4 uVar5;
  uint uVar6;
  undefined2 uVar7;
  uint uVar8;
  byte extraout_AH;
  undefined1 *puVar9;
  undefined1 *puVar10;
  undefined2 uVar11;
  int iVar12;
  undefined2 uVar13;
  byte bVar14;
  undefined1 uVar15;
  
  uVar7 = DAT_00f2_0000;
  uVar11 = (undefined2)((ulong)param_2 >> 0x10);
  uVar5 = *(undefined4 *)((int)param_2 + 0x1b5);
  iVar12 = (int)((ulong)uVar5 >> 0x10);
  uVar8 = (uint)uVar5;
  *(uint *)0x0 = uVar8;
  *(int *)0x2 = iVar12;
  if (iVar12 != 0 || uVar8 != 0) {
    uVar13 = (undefined2)((ulong)*(undefined4 *)0x0 >> 0x10);
    puVar9 = (undefined1 *)(undefined1 *)*(undefined4 *)0x0;
    bVar14 = 0;
    UTARI2_0002(*(int *)(puVar9 + 6) * 3,(int)*(undefined4 *)*(undefined4 *)0x0,
                (int)((ulong)*(undefined4 *)*(undefined4 *)0x0 >> 0x10));
    *(undefined2 *)0x4 = puVar9;
    *(undefined2 *)0x6 = uVar13;
    uVar15 = (((uint)bVar14 << 7 | (uint)param_1 << 8) & 0x100) != 0;
    if ((bool)uVar15) {
      for (iVar12 = *(int *)((int)*(undefined4 *)0x0 + 6); iVar12 != 0; iVar12 = iVar12 + -1) {
        puVar3 = puVar9;
        puVar9 = puVar9 + 1;
        *puVar3 = 0;
      }
      puVar9 = (undefined1 *)0x221;
      puVar3 = (undefined1 *)*(undefined4 *)0x4;
      puVar10 = (undefined1 *)puVar3;
      for (iVar12 = 0x1d; iVar12 != 0; iVar12 = iVar12 + -1) {
        puVar4 = puVar10;
        puVar10 = puVar10 + 1;
        puVar2 = puVar9;
        puVar9 = puVar9 + 1;
        *puVar4 = *puVar2;
      }
      *(undefined1 *)0x11e = 2;
    }
    else {
      puVar3 = (undefined1 *)*(undefined4 *)0x4;
      puVar9 = (undefined1 *)puVar3;
      for (iVar12 = *(int *)((int)*(undefined4 *)0x0 + 4); iVar12 != 0; iVar12 = iVar12 + -1) {
        puVar2 = puVar9;
        puVar9 = puVar9 + 1;
        *puVar2 = 0x20;
      }
      *(undefined1 *)0x11e = 1;
    }
    uVar5 = *(undefined4 *)((int)param_2 + 0xa0);
    uVar1 = *(undefined1 *)0x11e;
    uVar11 = MENUL_0048(uVar1,uVar1,uVar1,3,(uint)extraout_AH << 8,(uint)extraout_AH << 8,(int)uVar5
                        ,(int)((ulong)uVar5 >> 0x10));
    *(undefined2 *)0x8 = uVar11;
    uVar6 = CONCAT11(uVar15,param_1) >> 1;
    uVar8 = uVar6 & 0xff;
    if (((uVar6 | (uint)param_1 << 8) & 0x100) == 0) {
      uVar8 = 0;
      puVar3 = (undefined1 *)*(undefined4 *)0x4;
      puVar9 = (undefined1 *)puVar3;
      for (iVar12 = *(int *)((int)*(undefined4 *)0x0 + 6); iVar12 != 0; iVar12 = iVar12 + -1) {
        puVar2 = puVar9;
        puVar9 = puVar9 + 1;
        *puVar2 = 0;
      }
    }
  }
  return uVar8;
}


// ---- FUN_00f2_00c8 @ 00f2:00c8

void FUN_00f2_00c8(int param_1,undefined1 *param_2)

{
  undefined2 *puVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  undefined1 *puVar4;
  int iVar5;
  undefined1 *puVar6;
  undefined2 uVar7;
  undefined2 unaff_DS;
  
  uVar7 = (undefined2)((ulong)param_2 >> 0x10);
  puVar4 = (undefined1 *)param_2;
  *(undefined2 *)0xa = puVar4;
  *(undefined2 *)0xc = uVar7;
  *(int *)0xe = param_1 + -2;
  puVar6 = (undefined1 *)0x1c2;
  for (iVar5 = 0x1f; iVar5 != 0; iVar5 = iVar5 + -1) {
    puVar3 = puVar4;
    puVar4 = puVar4 + 1;
    puVar2 = puVar6;
    puVar6 = puVar6 + 1;
    *puVar3 = *puVar2;
  }
  uVar7 = (undefined2)((ulong)*(undefined4 *)0xa >> 0x10);
  puVar1 = (undefined2 *)((int)*(undefined4 *)0xa + *(int *)0xe);
  *(undefined2 *)0x10 = puVar1;
  *(undefined2 *)0x12 = uVar7;
  *puVar1 = 0x3ef;
  uVar7 = (undefined2)((ulong)*(undefined4 *)0xa >> 0x10);
  puVar6 = (undefined1 *)((int)*(undefined4 *)0xa + param_1);
  *(int *)0xa = (int)puVar6;
  *(undefined2 *)0xc = uVar7;
  puVar4 = (undefined1 *)0x1e1;
  for (iVar5 = 0x20; iVar5 != 0; iVar5 = iVar5 + -1) {
    puVar3 = puVar6;
    puVar6 = puVar6 + 1;
    puVar2 = puVar4;
    puVar4 = puVar4 + 1;
    *puVar3 = *puVar2;
  }
  uVar7 = (undefined2)((ulong)*(undefined4 *)0xa >> 0x10);
  puVar1 = (undefined2 *)((int)*(undefined4 *)0xa + *(int *)0xe);
  *(undefined2 *)0x10 = puVar1;
  *(undefined2 *)0x12 = uVar7;
  *puVar1 = 0x3f0;
  uVar7 = (undefined2)((ulong)*(undefined4 *)0xa >> 0x10);
  puVar6 = (undefined1 *)((int)*(undefined4 *)0xa + param_1);
  *(int *)0xa = (int)puVar6;
  *(undefined2 *)0xc = uVar7;
  puVar4 = (undefined1 *)0x1b1;
  for (iVar5 = 0x11; iVar5 != 0; iVar5 = iVar5 + -1) {
    puVar3 = puVar6;
    puVar6 = puVar6 + 1;
    puVar2 = puVar4;
    puVar4 = puVar4 + 1;
    *puVar3 = *puVar2;
  }
  uVar7 = (undefined2)((ulong)*(undefined4 *)0xa >> 0x10);
  puVar1 = (undefined2 *)((int)*(undefined4 *)0xa + *(int *)0xe);
  *(undefined2 *)0x10 = puVar1;
  *(undefined2 *)0x12 = uVar7;
  *puVar1 = 0x3ee;
  uVar7 = (undefined2)((ulong)*(undefined4 *)0xa >> 0x10);
  iVar5 = (int)*(undefined4 *)0xa + param_1;
  *(int *)0xa = iVar5;
  *(undefined2 *)0xc = uVar7;
  puVar6 = (undefined1 *)(iVar5 + param_1);
  *(int *)0xa = (int)puVar6;
  *(undefined2 *)0xc = uVar7;
  puVar4 = (undefined1 *)0x201;
  for (iVar5 = 0x20; iVar5 != 0; iVar5 = iVar5 + -1) {
    puVar3 = puVar6;
    puVar6 = puVar6 + 1;
    puVar2 = puVar4;
    puVar4 = puVar4 + 1;
    *puVar3 = *puVar2;
  }
  uVar7 = (undefined2)((ulong)*(undefined4 *)0xa >> 0x10);
  puVar1 = (undefined2 *)((int)*(undefined4 *)0xa + *(int *)0xe);
  *(undefined2 *)0x10 = puVar1;
  *(undefined2 *)0x12 = uVar7;
  *puVar1 = 0x3ed;
  return;
}


// ---- HELMEN_07_FEB_85_01a8 @ 00f2:01a8

void __stdcall16far
HELMEN_07_FEB_85_01a8(int *param_1,int param_2,uint *param_3,undefined1 *param_4,undefined4 param_5)

{
  char *pcVar1;
  undefined1 *puVar2;
  char *pcVar3;
  undefined1 *puVar4;
  undefined4 uVar5;
  undefined4 *puVar6;
  undefined1 *puVar7;
  undefined2 uVar8;
  char cVar9;
  int iVar10;
  int iVar11;
  char *pcVar12;
  undefined1 *puVar13;
  char *pcVar14;
  undefined1 *puVar15;
  undefined2 uVar16;
  undefined2 uVar17;
  bool bVar18;
  undefined1 uVar19;
  
  uVar8 = DAT_00f2_0000;
  *(undefined2 *)0x1c = 0;
  *param_1 = -1;
  iVar10 = (int)param_5;
  uVar16 = (undefined2)((ulong)param_5 >> 0x10);
  if (param_2 < 0) {
    HELNOD_11_MAY_84_04f6(-1 - param_2,0x14,uVar8,iVar10,uVar16);
    HELNOD_11_MAY_84_04f6(-param_2,0x18,uVar8,iVar10,uVar16);
  }
  else {
    HELNOD_11_MAY_84_048d(param_2,0x14,uVar8,iVar10,uVar16);
    HELNOD_11_MAY_84_048d(param_2 + -1,0x18,uVar8,iVar10,uVar16);
  }
  if (*(int *)0x16 == 0 && *(int *)0x14 == 0) {
LAB_00f2_025f:
    *param_3 = 0;
  }
  else {
    if (*(int *)0x1a == 0 && *(int *)0x18 == 0) {
      *(int *)0x22 = iVar10 + 0x7a;
      *(undefined2 *)0x24 = uVar16;
      iVar10 = *(int *)(iVar10 + 0x8e);
      *(int *)0x1c = iVar10;
      if (iVar10 == 9) {
        pcVar12 = (char *)0x247;
        pcVar14 = (char *)(char *)*(undefined4 *)0x22;
        bVar18 = true;
        iVar10 = 9;
        do {
          iVar11 = iVar10;
          iVar10 = iVar11;
          if (iVar11 == 0) goto LAB_00f2_0259;
          do {
            if (iVar10 == 0) break;
            iVar10 = iVar10 + -1;
            pcVar3 = pcVar14;
            pcVar14 = pcVar14 + 1;
            pcVar1 = pcVar12;
            pcVar12 = pcVar12 + 1;
            bVar18 = *pcVar1 == *pcVar3;
          } while (bVar18);
        } while (bVar18);
        iVar11 = iVar11 - iVar10;
LAB_00f2_0259:
        if (iVar11 == 0) goto LAB_00f2_025f;
      }
      uVar19 = 0;
      uVar16 = (undefined2)((ulong)*(undefined4 *)0x22 >> 0x10);
      pcVar12 = (char *)(char *)*(undefined4 *)0x22;
      cVar9 = '.';
    }
    else {
      uVar5 = *(undefined4 *)((int)*(undefined4 *)0x18 + 10);
      uVar17 = (undefined2)((ulong)uVar5 >> 0x10);
      uVar16 = (undefined2)uVar5;
      *(undefined2 *)0x1e = uVar16;
      *(undefined2 *)0x20 = uVar17;
      iVar10 = HELMEN_07_FEB_85_130b(*(undefined2 *)((int)*(undefined4 *)0x14 + 4),uVar16,uVar17);
      *param_1 = iVar10;
      uVar19 = iVar10 == -1;
      if ((bool)uVar19) {
        return;
      }
      puVar6 = (undefined4 *)*(undefined4 *)0x1e;
      *(undefined2 *)0x1c = *(undefined2 *)((undefined4 *)puVar6 + 1);
      uVar16 = (undefined2)((ulong)*(undefined4 *)0x1e >> 0x10);
      pcVar12 = (char *)(char *)*(undefined4 *)0x1e;
      UTARI2_0002(*param_1 * *(int *)(pcVar12 + 6),(int)*puVar6,(int)((ulong)*puVar6 >> 0x10));
      *(int *)0x22 = (int)pcVar12;
      *(undefined2 *)0x24 = uVar16;
      cVar9 = '\0';
    }
    iVar10 = *(int *)0x1c;
    do {
      iVar11 = iVar10;
      iVar10 = iVar11;
      if (iVar11 == 0) goto LAB_00f2_02da;
      do {
        if (iVar10 == 0) break;
        iVar10 = iVar10 + -1;
        pcVar1 = pcVar12;
        pcVar12 = pcVar12 + 1;
        uVar19 = cVar9 == *pcVar1;
      } while (!(bool)uVar19);
    } while (!(bool)uVar19);
    iVar11 = iVar11 - iVar10;
LAB_00f2_02da:
    iVar11 = iVar11 + -1;
    *(int *)0x26 = iVar11;
    if (iVar11 != -1) {
      *(int *)0x1c = iVar11;
    }
    if (*param_3 < *(uint *)0x1c) {
      *(uint *)0x1c = *param_3;
    }
    puVar7 = (undefined1 *)*(undefined4 *)0x22;
    puVar13 = (undefined1 *)puVar7;
    puVar15 = (undefined1 *)param_4;
    for (iVar10 = *(int *)0x1c; iVar10 != 0; iVar10 = iVar10 + -1) {
      puVar4 = puVar15;
      puVar15 = puVar15 + 1;
      puVar2 = puVar13;
      puVar13 = puVar13 + 1;
      *puVar4 = *puVar2;
    }
    *param_3 = *(uint *)0x1c;
  }
  return;
}


// ---- FUN_00f2_031a @ 00f2:031a

void FUN_00f2_031a(undefined2 *param_1,undefined4 param_2)

{
  int *piVar1;
  char *pcVar2;
  undefined1 *puVar3;
  char *pcVar4;
  undefined1 *puVar5;
  undefined2 *puVar6;
  undefined4 *puVar7;
  undefined4 uVar8;
  int iVar9;
  uint uVar10;
  undefined4 *puVar11;
  int iVar12;
  undefined2 uVar13;
  undefined2 *puVar14;
  char *pcVar15;
  undefined1 *puVar16;
  char *pcVar17;
  undefined2 uVar18;
  undefined2 uVar19;
  undefined2 uVar20;
  undefined2 uVar21;
  undefined2 unaff_DS;
  bool bVar22;
  
  *(undefined2 *)0x50 = 0x11;
  *(undefined2 *)0x50 = 0x1f;
  if (*(uint *)0x50 < 0x20) {
    *(undefined2 *)0x50 = 0x20;
  }
  if (*(uint *)0x50 < 0x20) {
    *(undefined2 *)0x50 = 0x20;
  }
  uVar18 = (undefined2)((ulong)param_1 >> 0x10);
  *param_1 = 0;
  ((undefined2 *)param_1)[1] = 0;
  *(undefined2 *)0x36 = 5;
  *(undefined2 *)0x32 = *(undefined2 *)0x50;
  uVar19 = (undefined2)((ulong)param_2 >> 0x10);
  iVar12 = (int)param_2;
  *(int *)0x38 = iVar12 + 0xb0;
  *(undefined2 *)0x3a = uVar19;
  *(undefined2 *)0x52 = 0;
  while (iVar9 = *(int *)0x52, iVar9 <= *(int *)(iVar12 + 0x9e)) {
    *(undefined2 *)0x4a = 0x78;
    HELMEN_07_FEB_85_01a8
              (0x46,unaff_DS,iVar9,0x4a,unaff_DS,(int)*(undefined4 *)0x38,
               (int)((ulong)*(undefined4 *)0x38 >> 0x10),iVar12,uVar19);
    uVar10 = *(uint *)0x4a;
    if ((uVar10 != 0) && (*(int *)0x36 = *(int *)0x36 + 1, *(uint *)0x32 < uVar10)) {
      *(uint *)0x32 = uVar10;
    }
    *(int *)0x52 = *(int *)0x52 + 1;
  }
  iVar9 = *(int *)0x32;
  *(int *)0x32 = iVar9 + 1;
  iVar9 = iVar9 + 5;
  *(int *)0x34 = iVar9;
  iVar9 = iVar9 * *(int *)0x36 + 0xe;
  *(int *)0x2e = iVar9;
  *(undefined2 *)0x30 = 0;
  uVar10 = SYSL_0087(0,iVar9,0,0x2a,unaff_DS);
  if (uVar10 < 0x8000) {
    puVar5 = (undefined1 *)*(undefined4 *)0x2a;
    puVar16 = (undefined1 *)puVar5;
    for (iVar9 = *(int *)0x2e; iVar9 != 0; iVar9 = iVar9 + -1) {
      puVar3 = puVar16;
      puVar16 = puVar16 + 1;
      *puVar3 = 0;
    }
    uVar20 = (undefined2)((ulong)*(undefined4 *)0x2a >> 0x10);
    uVar13 = (undefined2)*(undefined4 *)0x2a;
    UTARI2_0002(0xe,uVar13,uVar20);
    puVar6 = (undefined2 *)*(undefined4 *)0x2a;
    uVar21 = (undefined2)((ulong)puVar6 >> 0x10);
    puVar14 = (undefined2 *)puVar6;
    *puVar6 = uVar13;
    puVar14[1] = uVar20;
    puVar14[2] = *(undefined2 *)0x32;
    puVar14[3] = *(undefined2 *)0x34;
    puVar14[4] = 0;
    puVar14[5] = *(undefined2 *)0x36;
    puVar14[6] = 0;
    FUN_00f2_00c8(*(undefined2 *)0x34,uVar13,uVar20);
    puVar7 = (undefined4 *)*(undefined4 *)0x2a;
    *(undefined2 *)((undefined4 *)puVar7 + 2) = 5;
    uVar20 = (undefined2)((ulong)*puVar7 >> 0x10);
    uVar13 = (undefined2)*puVar7;
    UTARI2_0002(*(int *)0x34 * 5,uVar13,uVar20);
    *(undefined2 *)0x38 = uVar13;
    *(undefined2 *)0x3a = uVar20;
    *(undefined2 *)0x52 = 0;
    while (iVar9 = *(int *)0x52, iVar9 <= *(int *)(iVar12 + 0x9e)) {
      *(undefined2 *)0x4a = *(undefined2 *)0x34;
      HELMEN_07_FEB_85_01a8
                (0x46,unaff_DS,iVar9,0x4a,unaff_DS,(int)*(undefined4 *)0x38,
                 (int)((ulong)*(undefined4 *)0x38 >> 0x10),iVar12,uVar19);
      if (*(int *)0x4a != 0) {
        uVar8 = *(undefined4 *)0x38;
        *(int *)0x42 = (int)uVar8 + *(int *)0x34 + -2;
        *(undefined2 *)0x44 = (int)((ulong)uVar8 >> 0x10);
        *(int *)*(undefined4 *)0x42 = *(int *)(iVar12 + 0x9e) - *(int *)0x52;
        uVar8 = *(undefined4 *)0x38;
        *(int *)0x38 = (int)uVar8 + *(int *)0x34;
        *(undefined2 *)0x3a = (int)((ulong)uVar8 >> 0x10);
        piVar1 = (int *)((int)*(undefined4 *)0x2a + 8);
        *piVar1 = *piVar1 + 1;
      }
      *(int *)0x52 = *(int *)0x52 + 1;
    }
    puVar7 = (undefined4 *)*(undefined4 *)(iVar12 + 0x1b5);
    iVar12 = (int)((ulong)puVar7 >> 0x10);
    puVar11 = (undefined4 *)puVar7;
    *(undefined2 *)0x4c = puVar11;
    *(int *)0x4e = iVar12;
    if (iVar12 != 0 || puVar11 != (undefined4 *)0x0) {
      bVar22 = false;
      if (*(int *)(puVar11 + 1) == *(int *)0x32) {
        bVar22 = *(int *)((int)*(undefined4 *)0x2a + 8) == *(int *)(puVar11 + 2);
      }
      if (bVar22) {
        *(undefined2 *)0x48 = 0;
        uVar8 = *puVar7;
        *(undefined2 *)0x3c = (int)uVar8;
        *(undefined2 *)0x3e = (int)((ulong)uVar8 >> 0x10);
        uVar8 = *(undefined4 *)*(undefined4 *)0x2a;
        *(undefined2 *)0x38 = (int)uVar8;
        *(undefined2 *)0x3a = (int)((ulong)uVar8 >> 0x10);
        *(undefined1 *)0x11f = 0;
        while ((uVar10 = *(uint *)((int)*(undefined4 *)0x2a + 8), bVar22 = uVar10 == *(uint *)0x48,
               *(uint *)0x48 < uVar10 && ((*(byte *)0x11f & 1) == 0))) {
          pcVar15 = (char *)(char *)*(undefined4 *)0x38;
          pcVar17 = (char *)(char *)*(undefined4 *)0x3c;
          iVar12 = *(int *)0x32;
          do {
            iVar9 = iVar12;
            iVar12 = iVar9;
            if (iVar9 == 0) goto LAB_00f2_0571;
            do {
              if (iVar12 == 0) break;
              iVar12 = iVar12 + -1;
              pcVar4 = pcVar17;
              pcVar17 = pcVar17 + 1;
              pcVar2 = pcVar15;
              pcVar15 = pcVar15 + 1;
              bVar22 = *pcVar2 == *pcVar4;
            } while (bVar22);
          } while (bVar22);
          iVar9 = iVar9 - iVar12;
LAB_00f2_0571:
          if (iVar9 == 0) {
            uVar8 = *(undefined4 *)0x3c;
            iVar12 = *(int *)0x34;
            *(int *)0x3c = (int)uVar8 + iVar12;
            *(undefined2 *)0x3e = (int)((ulong)uVar8 >> 0x10);
            uVar8 = *(undefined4 *)0x38;
            *(int *)0x38 = (int)uVar8 + iVar12;
            *(undefined2 *)0x3a = (int)((ulong)uVar8 >> 0x10);
            *(int *)0x48 = *(int *)0x48 + 1;
          }
          else {
            *(undefined1 *)0x11f = 0xff;
          }
        }
        if ((*(byte *)0x11f & 1) == 0) {
          uVar18 = SYSL_0090((int)*(undefined4 *)0x2a,(int)((ulong)*(undefined4 *)0x2a >> 0x10));
          *(undefined2 *)0x54 = uVar18;
          return;
        }
      }
    }
    uVar8 = *(undefined4 *)0x2a;
    *param_1 = (int)uVar8;
    ((undefined2 *)param_1)[1] = (int)((ulong)uVar8 >> 0x10);
  }
  return;
}


// ---- HELMEN_07_FEB_85_05cf @ 00f2:05cf

undefined2 __stdcall16far HELMEN_07_FEB_85_05cf(undefined4 param_1)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  undefined2 uVar3;
  int iVar4;
  uint uVar5;
  undefined2 uVar6;
  byte bVar7;
  byte bVar8;
  int iVar9;
  undefined1 *puVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  
  uVar3 = DAT_00f2_0000;
  uVar11 = (undefined2)((ulong)param_1 >> 0x10);
  iVar9 = (int)param_1;
  *(undefined1 *)(iVar9 + 0x1b4) = 0;
  *(undefined2 *)0x62 = 0;
  while (*(uint *)0x62 < 3) {
    iVar4 = *(uint *)0x62 * 4;
    *(undefined2 *)(iVar9 + iVar4 + 0x1b5) = 0;
    *(undefined2 *)(iVar9 + iVar4 + 0x1b7) = 0;
    iVar4 = *(int *)0x62;
    *(undefined2 *)(iVar9 + iVar4 * 2 + 0x1c1) = 0xffff;
    *(undefined2 *)(iVar9 + iVar4 * 2 + 0x1c7) = 0xffff;
    *(int *)0x62 = *(int *)0x62 + 1;
  }
  if (((*(byte *)(iVar9 + 0x1b2) & 1) != 0) ||
     (iVar4 = MENUL_0000((int)*(undefined4 *)(iVar9 + 0xa0),
                         (int)((ulong)*(undefined4 *)(iVar9 + 0xa0) >> 0x10)), -1 < iVar4)) {
    puVar10 = (undefined1 *)0x120;
    for (iVar4 = 0xb; iVar4 != 0; iVar4 = iVar4 + -1) {
      puVar1 = puVar10;
      puVar10 = puVar10 + 1;
      *puVar1 = 0;
    }
    *(undefined1 *)0x120 = 0xff;
    *(undefined1 *)0x121 = 0xff;
    *(undefined1 *)0x122 = 1;
    *(undefined2 *)0x123 = 0x250;
    *(undefined2 *)0x125 = uVar3;
    *(undefined1 *)0x127 = *(undefined1 *)(iVar9 + 0x1b3);
    *(undefined1 *)0x128 = 3;
    bVar7 = 2;
    *(char *)0x129 = *(char *)(iVar9 + 0x1b1) + -1;
    *(undefined1 *)0x12a = 0;
    uVar5 = MENUL_0012(0x120,uVar3,1,(int)*(undefined4 *)(iVar9 + 0xa0),
                       (int)((ulong)*(undefined4 *)(iVar9 + 0xa0) >> 0x10));
    if (uVar5 < 0x8000) {
      *(undefined1 *)(iVar9 + 0x1b4) = 0xff;
      FUN_00f2_031a(0x5e,uVar3,iVar9,uVar11);
      uVar12 = (undefined2)((ulong)*(undefined4 *)0x5e >> 0x10);
      uVar6 = (undefined2)*(undefined4 *)0x5e;
      *(undefined2 *)(iVar9 + 0x1b5) = uVar6;
      *(undefined2 *)(iVar9 + 0x1b7) = uVar12;
      bVar8 = 2;
      uVar6 = MENUL_001b(uVar6,uVar12,0x23e,uVar3,9,(uint)bVar7 << 8,(uint)bVar7 << 8,
                         (int)*(undefined4 *)(iVar9 + 0xa0),
                         (int)((ulong)*(undefined4 *)(iVar9 + 0xa0) >> 0x10));
      *(undefined2 *)0x64 = uVar6;
      *(undefined2 *)(iVar9 + 0x1c1) = 0xffff;
      HELNOD_11_MAY_84_04f6(0,0x5a,uVar3,iVar9,uVar11);
      uVar2 = *(undefined4 *)((int)*(undefined4 *)0x5a + 10);
      uVar12 = (undefined2)((ulong)uVar2 >> 0x10);
      uVar6 = (undefined2)uVar2;
      *(undefined2 *)(iVar9 + 0x1b9) = uVar6;
      *(undefined2 *)(iVar9 + 0x1bb) = uVar12;
      uVar2 = *(undefined4 *)(iVar9 + 0xa0);
      uVar6 = MENUL_001b(uVar6,uVar12,0,0,(uint)bVar8 << 8,(uint)bVar8 << 8,
                         CONCAT11((char)((ulong)uVar2 >> 8),1),(int)uVar2,
                         (int)((ulong)uVar2 >> 0x10));
      *(undefined2 *)0x64 = uVar6;
      *(undefined2 *)(iVar9 + 0x1c3) = *(undefined2 *)(iVar9 + 0x9e);
    }
    else if ((*(byte *)(iVar9 + 0x1b2) & 1) == 0) {
      uVar11 = MENUL_0009((int)*(undefined4 *)(iVar9 + 0xa0),
                          (int)((ulong)*(undefined4 *)(iVar9 + 0xa0) >> 0x10));
      *(undefined2 *)0x64 = uVar11;
    }
  }
  return 2;
}


// ---- HELMEN_07_FEB_85_0761 @ 00f2:0761

undefined2 __stdcall16far HELMEN_07_FEB_85_0761(undefined4 param_1)

{
  int *piVar1;
  undefined4 uVar2;
  undefined2 uVar3;
  uint in_AX;
  undefined2 uVar4;
  int iVar5;
  int iVar6;
  undefined2 uVar7;
  int iVar8;
  
  uVar3 = DAT_00f2_0000;
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  iVar6 = (int)param_1;
  uVar4 = MENUL_0012(0,0,in_AX & 0xff00,(int)*(undefined4 *)(iVar6 + 0xa0),
                     (int)((ulong)*(undefined4 *)(iVar6 + 0xa0) >> 0x10));
  *(undefined2 *)0x68 = uVar4;
  *(undefined2 *)0x66 = 0;
  do {
    if (2 < *(uint *)0x66) break;
    uVar2 = *(undefined4 *)(iVar6 + *(uint *)0x66 * 4 + 0x1b5);
    iVar8 = (int)((ulong)uVar2 >> 0x10);
    iVar5 = (int)uVar2;
    if (iVar8 != 0 || iVar5 != 0) {
      uVar4 = SYSL_0090(iVar5,iVar8);
      *(undefined2 *)0x68 = uVar4;
    }
    iVar5 = *(int *)0x66;
    *(undefined2 *)(iVar6 + iVar5 * 4 + 0x1b5) = 0;
    *(undefined2 *)(iVar6 + iVar5 * 4 + 0x1b7) = 0;
    piVar1 = (int *)0x66;
    *piVar1 = *piVar1 + 1;
  } while (*piVar1 != 0);
  if (*(char *)(iVar6 + 0x1b2) != -1) {
    UTIO_002e((int)*(undefined4 *)(iVar6 + 0xa4),(int)((ulong)*(undefined4 *)(iVar6 + 0xa4) >> 0x10)
             );
    uVar4 = MENUL_0009((int)*(undefined4 *)(iVar6 + 0xa0),
                       (int)((ulong)*(undefined4 *)(iVar6 + 0xa0) >> 0x10));
    *(undefined2 *)0x68 = uVar4;
  }
  return 2;
}


// ---- HELMEN_07_FEB_85_0806 @ 00f2:0806

undefined2 __stdcall16far
HELMEN_07_FEB_85_0806(undefined2 *param_1,undefined4 param_2,undefined4 *param_3,undefined4 param_4)

{
  int *piVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  undefined1 *puVar4;
  undefined2 *puVar5;
  undefined4 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  uint uVar9;
  int iVar10;
  undefined2 *puVar11;
  undefined1 *puVar12;
  undefined1 *puVar13;
  undefined2 uVar14;
  bool bVar15;
  
  uVar7 = DAT_00f2_0000;
  bVar15 = param_1._2_2_ == 0 && (undefined2 *)param_1 == (undefined2 *)0x0;
  if (param_1._2_2_ != 0 || (undefined2 *)param_1 != (undefined2 *)0x0) {
    *param_1 = 0;
    ((undefined2 *)param_1)[1] = 0;
    bVar15 = param_3._2_2_ == 0 && (undefined4 *)param_3 == (undefined4 *)0x0;
    if (param_3._2_2_ != 0 || (undefined4 *)param_3 != (undefined4 *)0x0) {
      bVar15 = param_2._2_2_ == 0 && (int)param_2 == 0;
    }
  }
  if (!bVar15) {
    uVar14 = (undefined2)((ulong)*param_3 >> 0x10);
    uVar8 = (undefined2)*param_3;
    *(undefined2 *)0x72 = uVar8;
    *(undefined2 *)0x74 = uVar14;
    uVar9 = GIOSTR_0825(*(undefined2 *)((int)param_2 + 6),*(undefined2 *)((int)param_2 + 8),uVar8,
                        uVar14);
    if (0x7fff < uVar9) {
      return 0xfef0;
    }
    *(int *)0x7a = (int)param_4 + 0xb0;
    *(undefined2 *)0x7c = (int)((ulong)param_4 >> 0x10);
    *(undefined2 *)0x7e = 0;
    if ((*(int *)((int)param_2 + 2) != 0) &&
       (uVar9 = GIOSTR_0ec6(0x7e,uVar7,0x78,(int)*(undefined4 *)0x7a,
                            (int)((ulong)*(undefined4 *)0x7a >> 0x10),(int)*(undefined4 *)0x72,
                            (int)((ulong)*(undefined4 *)0x72 >> 0x10)), (int)uVar9 < 0))
    goto LAB_00f2_08ee;
    uVar9 = GIOSTR_0793(0x76,uVar7,(int)*(undefined4 *)0x72,
                        (int)((ulong)*(undefined4 *)0x72 >> 0x10));
    if (0x7fff < uVar9) {
      return 0xfeef;
    }
    *(undefined2 *)0x8e = 0;
    *(undefined2 *)0x80 = 0;
    *(undefined1 *)0x12b = 0;
    while ((*(byte *)0x12b & 1) == 0) {
      uVar9 = GIOSTR_0ec6(0x7e,uVar7,0x78,(int)*(undefined4 *)0x7a,
                          (int)((ulong)*(undefined4 *)0x7a >> 0x10),(int)*(undefined4 *)0x72,
                          (int)((ulong)*(undefined4 *)0x72 >> 0x10));
      *(uint *)0x98 = uVar9;
LAB_00f2_08ee:
      if (0x7fff < uVar9) {
        return 0xfeee;
      }
      if (1 < *(uint *)0x7e) {
        iVar10 = *(uint *)0x7e - 1;
        *(int *)0x7e = iVar10;
        HELLEX_07_AUG_84_028b
                  (0x86,uVar7,0x84,uVar7,iVar10,(int)*(undefined4 *)0x7a,
                   (int)((ulong)*(undefined4 *)0x7a >> 0x10));
        iVar10 = HELLEX_07_AUG_84_03b2
                           (*(undefined2 *)0x86,(int)*(undefined4 *)0x7a + *(int *)0x84,
                            (int)((ulong)*(undefined4 *)0x7a >> 0x10));
        *(int *)0x82 = iVar10;
        if (*(int *)((int)param_2 + 2) + 1 == iVar10) {
          if (*(int *)((int)param_2 + 2) == 0) {
            HELLEX_07_AUG_84_02e8
                      (0x88,uVar7,*(undefined2 *)0x86,(int)*(undefined4 *)0x7a + *(int *)0x84,
                       (int)((ulong)*(undefined4 *)0x7a >> 0x10));
          }
          else {
            *(undefined2 *)0x88 = 0xffff;
          }
          if (*(int *)0x88 != 0) {
            *(int *)0x80 = *(int *)0x80 + 1;
            HELLEX_07_AUG_84_01fb
                      (0x86,uVar7,0x84,uVar7,0x3c - *(int *)0x86,*(int *)0x84 + *(int *)0x86,
                       *(undefined2 *)0x7e,(int)*(undefined4 *)0x7a,
                       (int)((ulong)*(undefined4 *)0x7a >> 0x10));
            if (*(uint *)0x8e < *(uint *)0x86) {
              *(uint *)0x8e = *(uint *)0x86;
            }
          }
        }
        else if (*(uint *)0x82 <= *(uint *)((int)param_2 + 2)) {
          *(undefined1 *)0x12b = 0xff;
        }
      }
      if (*(int *)0x98 == 0x101) {
        *(undefined1 *)0x12b = 0xff;
      }
    }
    if (*(int *)0x80 != 0) {
      iVar10 = *(int *)0x8e;
      *(int *)0x8a = iVar10 + 1;
      *(int *)0x8c = iVar10 + 5;
      iVar10 = 0;
      uVar9 = LQ_DWORD_DIVIDE_0050();
      iVar10 = iVar10 + (uint)(0xfff1 < uVar9);
      *(int *)0x6e = uVar9 + 0xe;
      *(int *)0x70 = iVar10;
      uVar9 = SYSL_0087(0,uVar9 + 0xe,iVar10,0x6a,uVar7);
      if (0x7fff < uVar9) {
        return 0xfeff;
      }
      puVar4 = (undefined1 *)*(undefined4 *)0x6a;
      puVar12 = (undefined1 *)puVar4;
      for (iVar10 = *(int *)0x6e; iVar10 != 0; iVar10 = iVar10 + -1) {
        puVar2 = puVar12;
        puVar12 = puVar12 + 1;
        *puVar2 = 0;
      }
      uVar14 = (undefined2)((ulong)*(undefined4 *)0x6a >> 0x10);
      uVar8 = (undefined2)*(undefined4 *)0x6a;
      *param_1 = uVar8;
      ((undefined2 *)param_1)[1] = uVar14;
      UTARI2_0002(0xe,uVar8,uVar14);
      puVar5 = (undefined2 *)*(undefined4 *)0x6a;
      uVar8 = (undefined2)((ulong)puVar5 >> 0x10);
      puVar11 = (undefined2 *)puVar5;
      *puVar5 = (undefined2 *)param_1;
      puVar11[1] = param_1._2_2_;
      puVar11[2] = *(undefined2 *)0x8a;
      puVar11[3] = *(undefined2 *)0x8c;
      puVar11[5] = *(undefined2 *)0x80;
      puVar11[4] = 0;
      puVar11[6] = 0;
      uVar9 = GIOSTR_0825(*(undefined2 *)0x76,*(undefined2 *)0x78,(int)*(undefined4 *)0x72,
                          (int)((ulong)*(undefined4 *)0x72 >> 0x10));
      if (0x7fff < uVar9) {
        return 0xfef0;
      }
      uVar6 = *(undefined4 *)*(undefined4 *)0x6a;
      *(undefined2 *)0x90 = (int)uVar6;
      *(undefined2 *)0x92 = (int)((ulong)uVar6 >> 0x10);
      *(undefined1 *)0x12b = 0;
      while ((uVar8 = (undefined2)((ulong)*(undefined4 *)0x6a >> 0x10),
             iVar10 = (int)*(undefined4 *)0x6a, *(uint *)(iVar10 + 8) < *(uint *)(iVar10 + 10) &&
             ((*(byte *)0x12b & 1) == 0))) {
        uVar9 = GIOSTR_0ec6(0x7e,uVar7,0x78,(int)*(undefined4 *)0x7a,
                            (int)((ulong)*(undefined4 *)0x7a >> 0x10),(int)*(undefined4 *)0x72,
                            (int)((ulong)*(undefined4 *)0x72 >> 0x10));
        *(uint *)0x98 = uVar9;
        if (0x7fff < uVar9) {
          return 0xfeee;
        }
        if (1 < *(uint *)0x7e) {
          iVar10 = *(uint *)0x7e - 1;
          *(int *)0x7e = iVar10;
          HELLEX_07_AUG_84_028b
                    (0x86,uVar7,0x84,uVar7,iVar10,(int)*(undefined4 *)0x7a,
                     (int)((ulong)*(undefined4 *)0x7a >> 0x10));
          iVar10 = HELLEX_07_AUG_84_03b2
                             (*(undefined2 *)0x86,(int)*(undefined4 *)0x7a + *(int *)0x84,
                              (int)((ulong)*(undefined4 *)0x7a >> 0x10));
          *(int *)0x82 = iVar10;
          if (*(int *)((int)param_2 + 2) + 1 == iVar10) {
            if (*(int *)((int)param_2 + 2) == 0) {
              HELLEX_07_AUG_84_02e8
                        (0x88,uVar7,*(undefined2 *)0x86,(int)*(undefined4 *)0x7a + *(int *)0x84,
                         (int)((ulong)*(undefined4 *)0x7a >> 0x10));
            }
            else {
              *(undefined2 *)0x88 = 0xffff;
            }
            if (*(int *)0x88 != 0) {
              HELLEX_07_AUG_84_01fb
                        (0x86,uVar7,0x84,uVar7,0x3c - *(int *)0x86,*(int *)0x84 + *(int *)0x86,
                         *(undefined2 *)0x7e,(int)*(undefined4 *)0x7a,
                         (int)((ulong)*(undefined4 *)0x7a >> 0x10));
              uVar9 = *(uint *)((int)*(undefined4 *)0x6a + 4);
              if (uVar9 < *(uint *)0x86) {
                *(uint *)0x86 = uVar9;
              }
              uVar6 = *(undefined4 *)0x7a;
              puVar12 = (undefined1 *)((int)uVar6 + *(int *)0x84);
              puVar4 = (undefined1 *)*(undefined4 *)0x90;
              puVar13 = (undefined1 *)puVar4;
              for (iVar10 = *(int *)0x86; iVar10 != 0; iVar10 = iVar10 + -1) {
                puVar3 = puVar13;
                puVar13 = puVar13 + 1;
                puVar2 = puVar12;
                puVar12 = puVar12 + 1;
                *puVar3 = *puVar2;
              }
              uVar6 = *(undefined4 *)0x90;
              *(int *)0x94 = (int)uVar6 + *(int *)0x8c + -2;
              *(undefined2 *)0x96 = (int)((ulong)uVar6 >> 0x10);
              HELLEX_07_AUG_84_02e8
                        ((int)*(undefined4 *)0x94,(int)((ulong)*(undefined4 *)0x94 >> 0x10),
                         *(undefined2 *)0x7e,(int)*(undefined4 *)0x7a,
                         (int)((ulong)*(undefined4 *)0x7a >> 0x10));
              piVar1 = (int *)((int)*(undefined4 *)0x6a + 8);
              *piVar1 = *piVar1 + 1;
              uVar6 = *(undefined4 *)0x90;
              *(int *)0x90 = (int)uVar6 + *(int *)0x8c;
              *(undefined2 *)0x92 = (int)((ulong)uVar6 >> 0x10);
            }
          }
          else if (*(uint *)0x82 <= *(uint *)((int)param_2 + 2)) {
            *(undefined1 *)0x12b = 0xff;
          }
        }
        if (*(int *)0x98 == 0x101) {
          *(undefined1 *)0x12b = 0xff;
        }
      }
    }
  }
  return 2;
}


// ---- FUN_00f2_0c22 @ 00f2:0c22

void FUN_00f2_0c22(int param_1,undefined4 param_2,undefined4 param_3)

{
  int *piVar1;
  byte bVar2;
  char cVar3;
  uint uVar4;
  undefined2 unaff_DS;
  
  if (param_1 != 0) {
    *(undefined2 *)0x9a = 0;
    do {
      uVar4 = *(uint *)0x9a;
      if (param_1 - 1U < uVar4) {
        return;
      }
      bVar2 = *(byte *)((int)param_3 + uVar4);
      *(byte *)0x12c = bVar2;
      if ((bVar2 < 0x61) || (0x7a < bVar2)) {
        cVar3 = *(char *)0x12c;
        uVar4 = *(uint *)0x9a;
      }
      else {
        cVar3 = bVar2 - 0x20;
      }
      *(char *)((int)param_2 + uVar4) = cVar3;
      piVar1 = (int *)0x9a;
      *piVar1 = *piVar1 + 1;
    } while (*piVar1 != 0);
  }
  return;
}


// ---- FUN_00f2_0c6e @ 00f2:0c6e

void FUN_00f2_0c6e(undefined2 *param_1,uint *param_2,undefined4 param_3)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  undefined1 *puVar4;
  undefined2 uVar5;
  undefined2 unaff_DS;
  
  *param_2 = 0xffff;
  *param_1 = 0xffff;
  uVar5 = (undefined2)((ulong)param_3 >> 0x10);
  if (*(char *)((int)param_3 + 0x1b4) != '\0') {
    puVar4 = (undefined1 *)0x12d;
    for (iVar3 = 0xb; iVar3 != 0; iVar3 = iVar3 + -1) {
      puVar1 = puVar4;
      puVar4 = puVar4 + 1;
      *puVar1 = 0;
    }
    uVar2 = *(undefined4 *)((int)param_3 + 0xa0);
    iVar3 = MENUL_0036(0x12d,unaff_DS,(int)uVar2,(int)((ulong)uVar2 >> 0x10));
    *(int *)0x9c = iVar3;
    if ((-1 < iVar3) && (*(char *)0x12d != '\0')) {
      *param_2 = (uint)*(byte *)0x12f;
      *param_1 = *(undefined2 *)0x136;
    }
  }
  return;
}


// ---- FUN_00f2_0cd3 @ 00f2:0cd3

undefined2
FUN_00f2_0cd3(byte param_1,uint param_2,char *param_3,int param_4,int param_5,char *param_6)

{
  char *pcVar1;
  char *pcVar2;
  int iVar3;
  int iVar4;
  uint uVar5;
  char *pcVar6;
  char *pcVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 unaff_DS;
  undefined1 in_ZF;
  bool bVar10;
  
  uVar8 = (undefined2)((ulong)param_6 >> 0x10);
  pcVar6 = (char *)param_6;
  iVar3 = param_4;
  pcVar7 = pcVar6;
  do {
    iVar4 = iVar3;
    iVar3 = iVar4;
    if (iVar4 == 0) goto LAB_00f2_0ce9;
    do {
      if (iVar3 == 0) break;
      iVar3 = iVar3 + -1;
      pcVar1 = pcVar7;
      pcVar7 = pcVar7 + 1;
      in_ZF = *pcVar1 == '\0';
    } while (!(bool)in_ZF);
  } while (!(bool)in_ZF);
  iVar4 = iVar4 - iVar3;
LAB_00f2_0ce9:
  *(int *)0xa2 = iVar4 + -1;
  if (iVar4 + -1 == -1) {
    *(int *)0xa2 = param_4;
  }
  if ((param_1 & 1) == 0) {
    *(undefined2 *)0x9e = pcVar6;
    *(undefined2 *)0xa0 = uVar8;
  }
  else {
    FUN_00f2_0c22(*(undefined2 *)0xa2,0x138,unaff_DS,pcVar6,uVar8);
    *(undefined2 *)0x9e = 0x138;
    *(undefined2 *)0xa0 = unaff_DS;
  }
  *(int *)0xa4 = (int)(pcVar6 + param_5 + -2);
  *(undefined2 *)0xa6 = uVar8;
  pcVar7 = (char *)param_3;
  uVar9 = (undefined2)((ulong)param_3 >> 0x10);
  if (*(uint *)(pcVar6 + param_5 + -2) < 1000) {
    iVar3 = SYML_0087(*(undefined2 *)0xa2,(int)*(undefined4 *)0x9e,
                      (int)((ulong)*(undefined4 *)0x9e >> 0x10),param_2,pcVar7,uVar9);
    if (1 < iVar3) {
      return 0xff;
    }
  }
  else {
    bVar10 = param_2 == *(uint *)0xa2;
    if (param_2 <= *(uint *)0xa2) {
      pcVar6 = (char *)(char *)*(undefined4 *)0x9e;
      do {
        uVar5 = param_2;
        param_2 = uVar5;
        if (uVar5 == 0) goto LAB_00f2_0d63;
        do {
          if (param_2 == 0) break;
          param_2 = param_2 - 1;
          pcVar2 = pcVar7;
          pcVar7 = pcVar7 + 1;
          pcVar1 = pcVar6;
          pcVar6 = pcVar6 + 1;
          bVar10 = *pcVar1 == *pcVar2;
        } while (bVar10);
      } while (bVar10);
      uVar5 = uVar5 - param_2;
LAB_00f2_0d63:
      if (uVar5 == 0) {
        return 0xff;
      }
    }
  }
  return 0;
}


// ---- HELMEN_07_FEB_85_0d93 @ 00f2:0d93

uint __stdcall16far
HELMEN_07_FEB_85_0d93(undefined2 param_1,uint param_2,undefined4 param_3,uint param_4,int *param_5)

{
  int *piVar1;
  undefined4 uVar2;
  undefined2 uVar3;
  int iVar4;
  uint in_CX;
  int *in_BX;
  int *piVar5;
  int unaff_ES;
  undefined2 uVar6;
  byte bVar7;
  bool bVar8;
  
  uVar3 = DAT_00f2_0000;
  bVar8 = param_5._2_2_ == 0 && (int *)param_5 == (int *)0x0;
  if ((param_5._2_2_ != 0 || (int *)param_5 != (int *)0x0) &&
     (bVar8 = ((int *)param_5)[1] == 0 && *param_5 == 0, in_BX = (int *)param_5,
     unaff_ES = param_5._2_2_, ((int *)param_5)[1] != 0 || *param_5 != 0)) {
    bVar8 = ((int *)param_5)[4] == 0;
  }
  if (!bVar8) {
    uVar6 = (undefined2)((ulong)param_3 >> 0x10);
    bVar8 = true;
    if ((uint)in_BX[2] < param_2) goto LAB_00f2_0e2e;
    if (param_4 < (uint)((int *)param_5)[4]) {
      bVar7 = 0;
      piVar5 = (int *)param_5;
      UTARI2_0002(param_4 * ((int *)param_5)[3],(int)*(undefined4 *)param_5,
                  (int)((ulong)*(undefined4 *)param_5 >> 0x10));
      *(undefined2 *)0xa8 = piVar5;
      *(int *)0xaa = param_5._2_2_;
      iVar4 = FUN_00f2_0cd3(param_1,param_2,(int)param_3,uVar6,((int *)param_5)[2],
                            ((int *)param_5)[3],piVar5,param_5._2_2_);
      if ((((uint)bVar7 << 7 | iVar4 << 8) & 0x100) != 0) {
        return param_4;
      }
    }
    uVar2 = *(undefined4 *)param_5;
    *(undefined2 *)0xa8 = (int)uVar2;
    *(undefined2 *)0xaa = (int)((ulong)uVar2 >> 0x10);
    *(undefined2 *)0xac = 0;
    do {
      in_CX = *(uint *)0xac;
      bVar8 = ((int *)param_5)[4] - 1U < in_CX;
LAB_00f2_0e2e:
      if (bVar8) {
        return 0xffff;
      }
      bVar7 = 0;
      if ((param_4 != in_CX) &&
         (iVar4 = FUN_00f2_0cd3(param_1,param_2,(int)param_3,uVar6,((int *)param_5)[2],
                                ((int *)param_5)[3],(int)*(undefined4 *)0xa8,
                                (int)((ulong)*(undefined4 *)0xa8 >> 0x10)),
         (((uint)bVar7 << 7 | iVar4 << 8) & 0x100) != 0)) {
        return *(uint *)0xac;
      }
      uVar2 = *(undefined4 *)0xa8;
      *(int *)0xa8 = (int)uVar2 + ((int *)param_5)[3];
      *(undefined2 *)0xaa = (int)((ulong)uVar2 >> 0x10);
      piVar1 = (int *)0xac;
      *piVar1 = *piVar1 + 1;
    } while (*piVar1 != 0);
  }
  return 0xffff;
}


// ---- FUN_00f2_0e81 @ 00f2:0e81

void FUN_00f2_0e81(undefined2 param_1,int *param_2,uint *param_3,undefined2 param_4,uint param_5,
                  undefined2 param_6,undefined4 param_7,undefined4 param_8)

{
  uint uVar1;
  undefined4 uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_DS;
  
  *param_3 = 0xffff;
  *param_2 = -1;
  uVar4 = (undefined2)((ulong)param_8 >> 0x10);
  uVar2 = *(undefined4 *)((int)param_8 + param_5 * 4 + 0x1b5);
  uVar5 = (undefined2)((ulong)param_7 >> 0x10);
  iVar3 = HELMEN_07_FEB_85_0d93
                    (param_1,param_6,(int)param_7,uVar5,param_4,(int)uVar2,
                     (int)((ulong)uVar2 >> 0x10));
  *param_2 = iVar3;
  if (iVar3 == -1) {
    *(undefined2 *)0xae = 0;
    while ((uVar1 = *(uint *)0xae, uVar1 < 3 && (*param_2 == -1))) {
      if (param_5 != uVar1) {
        uVar2 = *(undefined4 *)((int)param_8 + uVar1 * 4 + 0x1b5);
        iVar3 = HELMEN_07_FEB_85_0d93
                          (param_1,param_6,(int)param_7,uVar5,0,(int)uVar2,
                           (int)((ulong)uVar2 >> 0x10));
        *param_2 = iVar3;
        if (iVar3 != -1) {
          *param_3 = *(uint *)0xae;
        }
      }
      *(int *)0xae = *(int *)0xae + 1;
    }
  }
  else {
    *param_3 = param_5;
  }
  return;
}


// ---- FUN_00f2_0f29 @ 00f2:0f29

void FUN_00f2_0f29(undefined2 *param_1,undefined2 *param_2,uint param_3,int param_4,uint param_5,
                  char *param_6,undefined4 param_7)

{
  char *pcVar1;
  char *pcVar2;
  undefined4 uVar3;
  int iVar4;
  uint uVar5;
  uint uVar6;
  char *pcVar7;
  char *pcVar8;
  int iVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 unaff_DS;
  undefined1 uVar12;
  bool bVar13;
  
  *param_2 = 0xffff;
  *param_1 = 0xffff;
  uVar3 = *(undefined4 *)((int)param_7 + 0x1b5);
  iVar9 = (int)((ulong)uVar3 >> 0x10);
  iVar4 = (int)uVar3;
  *(int *)0xb2 = iVar4;
  *(int *)0xb4 = iVar9;
  if ((iVar9 != 0 || iVar4 != 0) && (param_5 <= *(uint *)((int)*(undefined4 *)0xb2 + 4))) {
    uVar10 = (undefined2)((ulong)param_6 >> 0x10);
    if ((param_4 == 0) && (uVar12 = param_3 == 5, param_3 < 5)) {
      uVar11 = (undefined2)((ulong)*(undefined4 *)0xb2 >> 0x10);
      pcVar7 = (char *)(char *)*(undefined4 *)0xb2;
      UTARI2_0002(param_3 * *(int *)(pcVar7 + 6),(int)*(undefined4 *)*(undefined4 *)0xb2,
                  (int)((ulong)*(undefined4 *)*(undefined4 *)0xb2 >> 0x10));
      *(int *)0xb6 = (int)pcVar7;
      *(undefined2 *)0xb8 = uVar11;
      iVar4 = *(int *)((int)*(undefined4 *)0xb2 + 4);
      do {
        iVar9 = iVar4;
        iVar4 = iVar9;
        if (iVar9 == 0) goto LAB_00f2_0fa9;
        do {
          if (iVar4 == 0) break;
          iVar4 = iVar4 + -1;
          pcVar1 = pcVar7;
          pcVar7 = pcVar7 + 1;
          uVar12 = *pcVar1 == '\0';
        } while (!(bool)uVar12);
      } while (!(bool)uVar12);
      iVar9 = iVar9 - iVar4;
LAB_00f2_0fa9:
      *(int *)0xba = iVar9 + -1;
      if (iVar9 + -1 == -1) {
        *(undefined2 *)0xba = *(undefined2 *)((int)*(undefined4 *)0xb2 + 4);
      }
      bVar13 = param_5 == *(uint *)0xba;
      if (param_5 <= *(uint *)0xba) {
        pcVar7 = (char *)(char *)*(undefined4 *)0xb6;
        uVar5 = param_5;
        pcVar8 = (char *)param_6;
        do {
          uVar6 = uVar5;
          uVar5 = uVar6;
          if (uVar6 == 0) goto LAB_00f2_0fe0;
          do {
            if (uVar5 == 0) break;
            uVar5 = uVar5 - 1;
            pcVar2 = pcVar8;
            pcVar8 = pcVar8 + 1;
            pcVar1 = pcVar7;
            pcVar7 = pcVar7 + 1;
            bVar13 = *pcVar1 == *pcVar2;
          } while (bVar13);
        } while (bVar13);
        uVar6 = uVar6 - uVar5;
LAB_00f2_0fe0:
        if (uVar6 == 0) {
LAB_00f2_1061:
          *param_2 = 0;
          *param_1 = *(undefined2 *)0xb0;
          return;
        }
      }
    }
    uVar3 = *(undefined4 *)*(undefined4 *)0xb2;
    *(undefined2 *)0xb6 = (int)uVar3;
    *(undefined2 *)0xb8 = (int)((ulong)uVar3 >> 0x10);
    *(undefined2 *)0xb0 = 0;
    while (*(uint *)0xb0 < 5) {
      bVar13 = param_3 == *(uint *)0xb0;
      if (!bVar13) {
        pcVar7 = (char *)(char *)*(undefined4 *)0xb6;
        iVar4 = *(int *)((int)*(undefined4 *)0xb2 + 4);
        do {
          iVar9 = iVar4;
          iVar4 = iVar9;
          if (iVar9 == 0) goto LAB_00f2_1022;
          do {
            if (iVar4 == 0) break;
            iVar4 = iVar4 + -1;
            pcVar1 = pcVar7;
            pcVar7 = pcVar7 + 1;
            bVar13 = *pcVar1 == '\0';
          } while (!bVar13);
        } while (!bVar13);
        iVar9 = iVar9 - iVar4;
LAB_00f2_1022:
        *(int *)0xba = iVar9 + -1;
        if (iVar9 + -1 == -1) {
          *(undefined2 *)0xba = *(undefined2 *)((int)*(undefined4 *)0xb2 + 4);
        }
        bVar13 = param_5 == *(uint *)0xba;
        if (param_5 <= *(uint *)0xba) {
          pcVar7 = (char *)(char *)*(undefined4 *)0xb6;
          uVar5 = param_5;
          pcVar8 = (char *)param_6;
          do {
            uVar6 = uVar5;
            uVar5 = uVar6;
            if (uVar6 == 0) goto LAB_00f2_1059;
            do {
              if (uVar5 == 0) break;
              uVar5 = uVar5 - 1;
              pcVar2 = pcVar8;
              pcVar8 = pcVar8 + 1;
              pcVar1 = pcVar7;
              pcVar7 = pcVar7 + 1;
              bVar13 = *pcVar1 == *pcVar2;
            } while (bVar13);
          } while (bVar13);
          uVar6 = uVar6 - uVar5;
LAB_00f2_1059:
          if (uVar6 == 0) goto LAB_00f2_1061;
        }
      }
      uVar3 = *(undefined4 *)0xb6;
      *(int *)0xb6 = (int)uVar3 + *(int *)((int)*(undefined4 *)0xb2 + 6);
      *(undefined2 *)0xb8 = (int)((ulong)uVar3 >> 0x10);
      *(int *)0xb0 = *(int *)0xb0 + 1;
    }
  }
  return;
}


// ---- FUN_00f2_1094 @ 00f2:1094

uint FUN_00f2_1094(uint param_1,uint *param_2,char *param_3)

{
  uint in_AX;
  uint uVar1;
  int iVar2;
  char *pcVar3;
  undefined2 uVar4;
  undefined2 unaff_DS;
  
  pcVar3 = (char *)param_3;
  uVar4 = (undefined2)((ulong)param_3 >> 0x10);
  if ((*param_3 == '*') && ((*param_2 == 0 || (pcVar3[*param_2 - 1] == '*')))) {
    uVar1 = in_AX & 0xff00;
  }
  else {
    if (*param_3 != '*') {
      if (*param_2 < param_1) {
        *param_2 = *param_2 + 1;
      }
      iVar2 = *param_2 - 1;
      while( true ) {
        *(int *)0xbc = iVar2;
        if (*(int *)0xbc == 0) break;
        iVar2 = *(int *)0xbc + -1;
        pcVar3[*(int *)0xbc] = pcVar3[iVar2];
      }
      *param_3 = '*';
    }
    uVar1 = *param_2;
    if (uVar1 < param_1) {
      *param_2 = *param_2 + 1;
    }
    pcVar3[*param_2 - 1] = '*';
    uVar1 = CONCAT11((char)(uVar1 >> 8),0xff);
  }
  return uVar1;
}


// ---- HELMEN_07_FEB_85_1120 @ 00f2:1120

uint __stdcall16far
HELMEN_07_FEB_85_1120
          (undefined2 *param_1,uint *param_2,undefined2 param_3,undefined4 param_4,
          undefined4 param_5)

{
  uint *puVar1;
  undefined4 *puVar2;
  uint uVar3;
  undefined2 uVar4;
  uint uVar5;
  uint uVar6;
  int iVar7;
  int iVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  byte bVar11;
  
  uVar4 = DAT_00f2_0000;
  *param_2 = 0xffff;
  *param_1 = 0;
  *(undefined2 *)0xc0 = 0xffff;
  *(undefined2 *)0xc6 = (int)param_4;
  *(undefined2 *)0xc8 = (int)((ulong)param_4 >> 0x10);
  *(undefined2 *)0xca = param_3;
  uVar9 = (undefined2)((ulong)param_5 >> 0x10);
  iVar7 = (int)param_5;
  FUN_00f2_0c6e(0xc4,uVar4,0xc2,uVar4,iVar7,uVar9);
  if (2 < *(uint *)0xc2) {
    *(undefined2 *)0xc2 = 0;
    *(undefined2 *)0xc4 = 0;
  }
  uVar5 = FUN_00f2_0e81(0,0xbe,uVar4,0xc0,uVar4,*(undefined2 *)0xc4,*(undefined2 *)0xc2,
                        *(undefined2 *)0xca,(int)*(undefined4 *)0xc6,
                        (int)((ulong)*(undefined4 *)0xc6 >> 0x10),iVar7,uVar9);
  if (*(int *)0xc0 == -1) {
    FUN_00f2_0c22(*(undefined2 *)0xca,iVar7 + 0xb0,uVar9,(int)*(undefined4 *)0xc6,
                  (int)((ulong)*(undefined4 *)0xc6 >> 0x10));
    *(int *)0xc6 = iVar7 + 0xb0;
    *(undefined2 *)0xc8 = uVar9;
    uVar5 = FUN_00f2_0f29(0xbe,uVar4,0xc0,uVar4,*(undefined2 *)0xc4,*(undefined2 *)0xc2,
                          *(undefined2 *)0xca,(int)*(undefined4 *)0xc6,
                          (int)((ulong)*(undefined4 *)0xc6 >> 0x10),iVar7,uVar9);
  }
  bVar11 = *(int *)0xc0 != -1;
  if (*(int *)0xc0 == -1) {
    uVar6 = FUN_00f2_1094(0x78,0xca,uVar4,(int)*(undefined4 *)0xc6,
                          (int)((ulong)*(undefined4 *)0xc6 >> 0x10));
    uVar3 = ((uint)bVar11 << 8 | uVar6 & 0xff) >> 1;
    uVar5 = uVar3 & 0xff;
    if (((uVar3 | uVar6 << 8) & 0x100) != 0) {
      uVar5 = FUN_00f2_0e81(0xff,0xbe,uVar4,0xc0,uVar4,*(undefined2 *)0xc4,*(undefined2 *)0xc2,
                            *(undefined2 *)0xca,(int)*(undefined4 *)0xc6,
                            (int)((ulong)*(undefined4 *)0xc6 >> 0x10),iVar7,uVar9);
    }
  }
  if (*(int *)0xc0 != -1) {
    FUN_00f2_138b(0xff,*(undefined2 *)0xbe,*(undefined2 *)0xc0,iVar7,uVar9);
    puVar2 = (undefined4 *)*(undefined4 *)(iVar7 + *(int *)0xc0 * 4 + 0x1b5);
    *(undefined2 *)0xcc = (undefined4 *)puVar2;
    *(undefined2 *)0xce = (int)((ulong)puVar2 >> 0x10);
    uVar10 = (undefined2)((ulong)*(undefined4 *)0xcc >> 0x10);
    iVar8 = (int)*(undefined4 *)0xcc;
    UTARI2_0002(*(int *)0xbe * *(int *)(iVar8 + 6),(int)*puVar2,(int)((ulong)*puVar2 >> 0x10));
    *(int *)0xd0 = iVar8;
    *(undefined2 *)0xd2 = uVar10;
    uVar10 = (undefined2)((ulong)*(undefined4 *)0xd0 >> 0x10);
    puVar1 = (uint *)((int)*(undefined4 *)0xd0 + *(int *)((int)*(undefined4 *)0xcc + 6) + -2);
    *(int *)0xd4 = (int)puVar1;
    *(undefined2 *)0xd6 = uVar10;
    uVar5 = *puVar1;
    if (uVar5 < 1000) {
      uVar5 = *(uint *)0xc0;
      if (uVar5 < 3) {
        *param_1 = *(undefined2 *)*(undefined4 *)0xd4;
        uVar5 = *(uint *)(iVar7 + uVar5 * 2 + 0x1c1);
        *(uint *)0xd8 = uVar5;
        if (*(int *)0xc0 == 0) {
          *param_2 = 1000;
        }
        else {
          uVar5 = *(uint *)(iVar7 + 0x9e);
          if (uVar5 == *(uint *)0xd8) {
            *param_2 = 0x3e9;
          }
          else {
            uVar5 = *(int *)(iVar7 + 0x9e) - 1;
            if (uVar5 == *(uint *)0xd8) {
              *param_2 = 0x3ea;
            }
          }
        }
      }
    }
    else {
      *param_2 = uVar5;
    }
  }
  return uVar5;
}


// ---- HELMEN_07_FEB_85_130b @ 00f2:130b

uint __stdcall16far HELMEN_07_FEB_85_130b(int param_1,undefined4 *param_2)

{
  undefined4 uVar1;
  undefined2 uVar2;
  int iVar3;
  int iVar4;
  
  uVar2 = DAT_00f2_0000;
  if (param_2._2_2_ != 0 || (undefined4 *)param_2 != (undefined4 *)0x0) {
    iVar4 = (int)((ulong)*param_2 >> 0x10);
    iVar3 = (int)*param_2;
    *(int *)0xdc = iVar3;
    *(int *)0xde = iVar4;
    if (iVar4 != 0 || iVar3 != 0) {
      iVar3 = *(int *)((int)(undefined4 *)param_2 + 6);
      *(int *)0xe0 = iVar3;
      iVar3 = iVar3 + -2;
      *(int *)0xe2 = iVar3;
      uVar1 = *(undefined4 *)0xdc;
      *(int *)0xdc = (int)uVar1 + iVar3;
      *(undefined2 *)0xde = (int)((ulong)uVar1 >> 0x10);
      *(undefined2 *)0xda = 0;
      while (*(uint *)0xda < *(uint *)((undefined4 *)param_2 + 2)) {
        if (*(int *)*(undefined4 *)0xdc == param_1) {
          return *(uint *)0xda;
        }
        uVar1 = *(undefined4 *)0xdc;
        *(int *)0xdc = (int)uVar1 + *(int *)0xe0;
        *(undefined2 *)0xde = (int)((ulong)uVar1 >> 0x10);
        *(int *)0xda = *(int *)0xda + 1;
      }
    }
  }
  return 0xffff;
}


// ---- FUN_00f2_138b @ 00f2:138b

void FUN_00f2_138b(byte param_1,uint param_2,uint param_3,undefined4 param_4)

{
  undefined4 uVar1;
  int iVar2;
  uint uVar3;
  int iVar4;
  undefined2 uVar5;
  int iVar6;
  undefined2 unaff_DS;
  bool bVar7;
  
  uVar5 = (undefined2)((ulong)param_4 >> 0x10);
  iVar4 = (int)param_4;
  bVar7 = true;
  if (*(char *)(iVar4 + 0x1b4) != '\0') {
    if (3 < param_3) {
      return;
    }
    uVar1 = *(undefined4 *)(iVar4 + param_3 * 4 + 0x1b5);
    iVar6 = (int)((ulong)uVar1 >> 0x10);
    iVar2 = (int)uVar1;
    *(int *)0xe4 = iVar2;
    *(int *)0xe6 = iVar6;
    bVar7 = true;
    if (iVar6 != 0 || iVar2 != 0) {
      if (*(uint *)((int)*(undefined4 *)0xe4 + 8) < param_2) {
        return;
      }
      uVar3 = *(uint *)(iVar4 + param_3 * 2 + 0x1c7);
      *(uint *)0xe8 = uVar3;
      if ((param_1 & 1) == 0) {
        if (param_2 != *(uint *)0xe8) {
          return;
        }
        *(undefined2 *)0xea = 1;
        *(undefined1 *)0x1b0 = 0;
        uVar3 = param_2;
        goto LAB_00f2_1449;
      }
      bVar7 = param_2 == uVar3;
    }
  }
  if (bVar7) {
    return;
  }
  uVar3 = *(uint *)0xe8;
  if (uVar3 < *(uint *)((int)*(undefined4 *)0xe4 + 8)) {
    uVar1 = *(undefined4 *)(iVar4 + 0xa0);
    uVar3 = MENUL_0048(1,1,1,uVar3,param_3,(uint)(byte)((ulong)uVar1 >> 8) << 8,(int)uVar1,
                       (int)((ulong)uVar1 >> 0x10));
    *(uint *)0xec = uVar3;
  }
  *(undefined2 *)(iVar4 + param_3 * 2 + 0x1c7) = 0xffff;
  *(undefined2 *)0xea = 2;
  *(undefined1 *)0x1b0 = 0xff;
LAB_00f2_1449:
  iVar2 = MENUL_0048(1,1,*(undefined2 *)0xea,param_2,param_3,uVar3 & 0xff00,
                     (int)*(undefined4 *)(iVar4 + 0xa0),
                     (int)((ulong)*(undefined4 *)(iVar4 + 0xa0) >> 0x10));
  if (1 < iVar2) {
    if (*(int *)0xea == 2) {
      *(uint *)(iVar4 + param_3 * 2 + 0x1c7) = param_2;
    }
    else {
      *(undefined2 *)(iVar4 + param_3 * 2 + 0x1c7) = 0xffff;
    }
  }
  return;
}


// ---- HELMEN_07_FEB_85_149c @ 00f2:149c

void __stdcall16far HELMEN_07_FEB_85_149c(undefined4 param_1)

{
  uint uVar1;
  undefined4 uVar2;
  undefined4 *puVar3;
  undefined4 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  int iVar7;
  int iVar8;
  undefined2 *puVar9;
  int iVar10;
  undefined2 uVar11;
  int iVar12;
  int iVar13;
  bool bVar14;
  
  uVar5 = DAT_00f2_0000;
  uVar11 = (undefined2)((ulong)param_1 >> 0x10);
  iVar8 = (int)param_1;
  FUN_00f2_031a(0xee,DAT_00f2_0000,iVar8,uVar11);
  uVar2 = *(undefined4 *)0xee;
  if ((int)((ulong)uVar2 >> 0x10) == 0 && (int)uVar2 == 0) {
    FUN_00f2_138b(0,*(undefined2 *)(iVar8 + 0x1c7),0,iVar8,uVar11);
  }
  else {
    if ((*(byte *)(iVar8 + 0x1b4) & 1) != 0) {
      iVar7 = (uint)(byte)((ulong)uVar2 >> 8) << 8;
      uVar6 = MENUL_001b((int)*(undefined4 *)0xee,(int)((ulong)*(undefined4 *)0xee >> 0x10),0x23e,
                         uVar5,9,iVar7,iVar7,(int)*(undefined4 *)(iVar8 + 0xa0),
                         (int)((ulong)*(undefined4 *)(iVar8 + 0xa0) >> 0x10));
      *(undefined2 *)0x110 = uVar6;
    }
    iVar12 = (int)((ulong)*(undefined4 *)(iVar8 + 0x1b5) >> 0x10);
    iVar7 = (int)*(undefined4 *)(iVar8 + 0x1b5);
    if (iVar12 != 0 || iVar7 != 0) {
      uVar6 = SYSL_0090(iVar7,iVar12);
      *(undefined2 *)0x110 = uVar6;
    }
    uVar2 = *(undefined4 *)0xee;
    *(undefined2 *)(iVar8 + 0x1b5) = (int)uVar2;
    *(undefined2 *)(iVar8 + 0x1b7) = (int)((ulong)uVar2 >> 0x10);
    *(undefined2 *)(iVar8 + 0x1c7) = 0xffff;
  }
  *(undefined2 *)0xf4 = 2;
  if (*(int *)(iVar8 + 0x9e) < 1) {
    *(int *)0xf6 = *(int *)(iVar8 + 0x9e);
  }
  else {
    *(int *)0xf6 = (*(int *)(iVar8 + 0x9e) + 1) - *(int *)0xf4;
  }
  *(int *)0xfc = iVar8 + 0xb0;
  *(undefined2 *)0xfe = uVar11;
  *(undefined2 *)0x102 = 1;
  while (*(uint *)0x102 < 3) {
    HELNOD_11_MAY_84_048d(*(undefined2 *)0xf6,0xf8,uVar5,iVar8,uVar11);
    if (*(int *)0xfa == 0 && *(int *)0xf8 == 0) {
      *(undefined2 *)0xee = 0;
      *(undefined2 *)0xf0 = 0;
    }
    else {
      uVar2 = *(undefined4 *)((int)*(undefined4 *)0xf8 + 10);
      *(undefined2 *)0xee = (int)uVar2;
      *(undefined2 *)0xf0 = (int)((ulong)uVar2 >> 0x10);
    }
    uVar2 = *(undefined4 *)(iVar8 + *(int *)0x102 * 4 + 0x1b5);
    iVar12 = (int)((ulong)uVar2 >> 0x10);
    iVar7 = (int)uVar2;
    *(int *)0x106 = iVar7;
    *(int *)0x108 = iVar12;
    bVar14 = false;
    if (iVar12 == *(int *)0xf0) {
      bVar14 = iVar7 == *(int *)0xee;
    }
    if (bVar14) {
      FUN_00f2_138b((uint)(byte)((ulong)param_1 >> 8) << 8,
                    *(undefined2 *)(iVar8 + *(int *)0x102 * 2 + 0x1c7),*(int *)0x102,iVar8,uVar11);
      HELMEN_07_FEB_85_01a8
                (0x104,uVar5,*(undefined2 *)0xf6,0x100,uVar5,(int)*(undefined4 *)0xfc,
                 (int)((ulong)*(undefined4 *)0xfc >> 0x10),iVar8,uVar11);
    }
    else {
      if (iVar12 != 0 || iVar7 != 0) {
        uVar1 = *(uint *)(iVar8 + *(int *)0x102 * 2 + 0x1c7);
        *(uint *)0x10e = uVar1;
        puVar3 = (undefined4 *)*(undefined4 *)0x106;
        if (uVar1 < *(uint *)((undefined4 *)puVar3 + 2)) {
          uVar6 = (undefined2)((ulong)*(undefined4 *)0x106 >> 0x10);
          puVar9 = (undefined2 *)(undefined2 *)*(undefined4 *)0x106;
          UTARI2_0002(uVar1 * puVar9[3] + puVar9[2],(int)*puVar3,(int)((ulong)*puVar3 >> 0x10));
          *(undefined2 *)0x10a = puVar9;
          *(undefined2 *)0x10c = uVar6;
          *puVar9 = 0;
        }
      }
      iVar10 = *(int *)0x102 * 2;
      uVar6 = 0xffff;
      *(undefined2 *)(iVar8 + iVar10 + 0x1c7) = 0xffff;
      iVar7 = *(int *)0x102;
      iVar13 = (int)((ulong)*(undefined4 *)0xee >> 0x10);
      iVar12 = (int)*(undefined4 *)0xee;
      *(int *)(iVar8 + iVar7 * 4 + 0x1b5) = iVar12;
      *(int *)(iVar8 + iVar7 * 4 + 0x1b7) = iVar13;
      if (iVar13 != 0 || iVar12 != 0) {
        iVar10 = *(int *)0x102 << 1;
        uVar6 = *(undefined2 *)0xf6;
      }
      *(undefined2 *)(iVar8 + iVar10 + 0x1c1) = uVar6;
      if ((*(byte *)(iVar8 + 0x1b4) & 1) != 0) {
        *(undefined2 *)0x100 = 0x78;
        HELMEN_07_FEB_85_01a8
                  (0x104,uVar5,*(undefined2 *)0xf6,0x100,uVar5,(int)*(undefined4 *)0xfc,
                   (int)((ulong)*(undefined4 *)0xfc >> 0x10),iVar8,uVar11);
        uVar2 = *(undefined4 *)(iVar8 + 0xa0);
        uVar4 = *(undefined4 *)(iVar8 + *(int *)0x102 * 4 + 0x1b5);
        uVar6 = MENUL_001b((int)uVar4,(int)((ulong)uVar4 >> 0x10),(int)*(undefined4 *)0xfc,
                           (int)((ulong)*(undefined4 *)0xfc >> 0x10),*(undefined2 *)0x100,
                           (uint)(byte)((ulong)uVar2 >> 8) << 8,*(int *)0x102,(int)uVar2,
                           (int)((ulong)uVar2 >> 0x10));
        *(undefined2 *)0x110 = uVar6;
      }
    }
    if (1 < *(uint *)0x102) {
      iVar7 = *(uint *)0x102 - 1;
      FUN_00f2_138b(CONCAT11((char)((uint)iVar7 >> 8),0xff),*(undefined2 *)0x104,iVar7,iVar8,uVar11)
      ;
    }
    *(int *)0x102 = *(int *)0x102 + 1;
    *(int *)0xf6 = *(int *)0xf6 + 1;
  }
  return;
}


// ---- HELMEN_07_FEB_85_1724 @ 00f2:1724

void __stdcall16far HELMEN_07_FEB_85_1724(int param_1,undefined4 param_2)

{
  int iVar1;
  undefined2 uVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  
  uVar2 = DAT_00f2_0000;
  *(undefined2 *)0x112 = 1;
  while (*(uint *)0x112 < 3) {
    iVar3 = *(uint *)0x112 * 2;
    uVar5 = (undefined2)((ulong)param_2 >> 0x10);
    iVar4 = (int)param_2;
    if (*(int *)(iVar4 + iVar3 + 0x1c1) == param_1) {
      iVar1 = *(int *)0x112;
      *(undefined2 *)(iVar4 + iVar1 * 4 + 0x1b5) = 0;
      *(undefined2 *)(iVar4 + iVar1 * 4 + 0x1b7) = 0;
      *(undefined2 *)(iVar4 + iVar3 + 0x1c1) = 0xffff;
      *(undefined2 *)(iVar4 + iVar3 + 0x1c7) = 0xffff;
      if ((*(byte *)(iVar4 + 0x1b4) & 1) != 0) {
        uVar5 = MENUL_001b(0,0,0,0,0xff00,0xff00,*(undefined2 *)0x112,
                           (int)*(undefined4 *)(iVar4 + 0xa0),
                           (int)((ulong)*(undefined4 *)(iVar4 + 0xa0) >> 0x10));
        *(undefined2 *)0x114 = uVar5;
      }
    }
    *(int *)0x112 = *(int *)0x112 + 1;
  }
  return;
}


// ---- HELMEN_07_FEB_85_179f @ 00f2:179f

void __stdcall16far HELMEN_07_FEB_85_179f(undefined2 param_1,int param_2,undefined4 param_3)

{
  undefined4 uVar1;
  undefined2 uVar2;
  int iVar3;
  undefined2 uVar4;
  int iVar5;
  
  uVar2 = DAT_00f2_0000;
  uVar4 = (undefined2)((ulong)param_3 >> 0x10);
  uVar1 = *(undefined4 *)((int)param_3 + 0x1b5);
  iVar5 = (int)((ulong)uVar1 >> 0x10);
  iVar3 = (int)uVar1;
  *(int *)0x116 = iVar3;
  *(int *)0x118 = iVar5;
  if ((iVar5 != 0 || iVar3 != 0) && (*(int *)((int)*(undefined4 *)0x116 + 8) != 0)) {
    if ((param_2 == 0x3ed) || (((param_2 == 0x3ee || (param_2 == 0x3ef)) || (param_2 == 0x3f0)))) {
      iVar3 = HELMEN_07_FEB_85_130b
                        (param_2,(int)*(undefined4 *)0x116,
                         (int)((ulong)*(undefined4 *)0x116 >> 0x10));
    }
    else {
      if (((param_2 != 1000) && (param_2 != 0x3e9)) && (param_2 != 0x3ea)) {
        return;
      }
      iVar3 = *(int *)((int)*(undefined4 *)0x116 + 8) + -1;
    }
    *(int *)0x11a = iVar3;
    FUN_00f2_138b(0xff,*(undefined2 *)0x11a,0,(int)param_3,uVar4);
  }
  return;
}


