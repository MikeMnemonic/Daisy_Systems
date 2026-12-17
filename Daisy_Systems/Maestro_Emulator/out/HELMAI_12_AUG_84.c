// ---- FUN_00ec_0002 @ 00ec:0002

undefined2 FUN_00ec_0002(undefined4 param_1)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  uint uVar7;
  int iVar8;
  undefined1 *puVar9;
  undefined1 *puVar10;
  undefined2 uVar11;
  undefined2 unaff_DS;
  
  uVar11 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  *(int *)0xe = iVar4;
  *(undefined2 *)0x10 = uVar11;
  *(undefined2 *)0x12 = 0;
  *(undefined1 *)0x62 = 0;
  iVar5 = CMDL_007e(6,unaff_DS,0x11,0xfd,unaff_DS,1);
  *(int *)0x18 = iVar5;
  if (1 < iVar5) {
    uVar6 = GIOSTR_0002(10,unaff_DS,(int)*(undefined4 *)0x6,(int)((ulong)*(undefined4 *)0x6 >> 0x10)
                       );
    *(undefined2 *)0x18 = uVar6;
  }
  if (1 < *(int *)0x18) {
    uVar7 = GIOSTR_0ec6(0x12,unaff_DS,0x78,(int)*(undefined4 *)0xe,
                        (int)((ulong)*(undefined4 *)0xe >> 0x10),(int)*(undefined4 *)0xa,
                        (int)((ulong)*(undefined4 *)0xa >> 0x10));
    *(uint *)0x18 = uVar7;
    if (0x7fff < uVar7) {
      uVar11 = GIOSTR_00d6((int)*(undefined4 *)0xa,(int)((ulong)*(undefined4 *)0xa >> 0x10));
      *(undefined2 *)0x18 = uVar11;
      return 0xfefd;
    }
    uVar6 = GIOSTR_00d6((int)*(undefined4 *)0xa,(int)((ulong)*(undefined4 *)0xa >> 0x10));
    *(undefined2 *)0x18 = uVar6;
    if (*(int *)0x12 != 0) {
      *(int *)0x12 = *(int *)0x12 + -1;
    }
    if (*(int *)0x12 != 0) {
      while (*(char *)((int)*(undefined4 *)0xe + *(int *)0x12 + -1) == ' ') {
        *(int *)0x12 = *(int *)0x12 + -1;
      }
    }
  }
  *(undefined2 *)0x18 = 2;
  puVar3 = (undefined1 *)*(undefined4 *)0xe;
  puVar9 = (undefined1 *)puVar3;
  puVar10 = (undefined1 *)0x63;
  for (iVar5 = *(int *)0x12; iVar5 != 0; iVar5 = iVar5 + -1) {
    puVar2 = puVar10;
    puVar10 = puVar10 + 1;
    puVar1 = puVar9;
    puVar9 = puVar9 + 1;
    *puVar2 = *puVar1;
  }
  iVar5 = *(int *)0x12;
  puVar9 = (undefined1 *)(iVar5 + 99);
  puVar10 = (undefined1 *)0x10e;
  for (iVar8 = 0x10; iVar8 != 0; iVar8 = iVar8 + -1) {
    puVar1 = puVar9;
    puVar9 = puVar9 + 1;
    puVar3 = puVar10;
    puVar10 = puVar10 + 1;
    *puVar1 = *puVar3;
  }
  iVar8 = *(int *)0x12;
  *(int *)0x14 = iVar8 + 0x10;
  iVar5 = CMDL_007e(6,unaff_DS,iVar8 + 0x10,99,unaff_DS,CONCAT11((char)((uint)iVar5 >> 8),1));
  *(int *)0x18 = iVar5;
  if (1 < iVar5) {
    uVar6 = GIOSTR_0002(10,unaff_DS,(int)*(undefined4 *)0x6,(int)((ulong)*(undefined4 *)0x6 >> 0x10)
                       );
    *(undefined2 *)0x18 = uVar6;
  }
  if (-1 < *(int *)0x18) {
    iVar5 = *(int *)0x12;
    *(int *)0x0 = iVar4 + iVar5;
    *(undefined2 *)0x2 = uVar11;
    *(undefined2 *)0x4 = 0;
    uVar6 = GIOSTR_0ec6(4,unaff_DS,0x78 - iVar5,(int)*(undefined4 *)0x0,
                        (int)((ulong)*(undefined4 *)0x0 >> 0x10),(int)*(undefined4 *)0xa,
                        (int)((ulong)*(undefined4 *)0xa >> 0x10));
    *(undefined2 *)0x18 = uVar6;
    uVar6 = GIOSTR_00d6((int)*(undefined4 *)0xa,(int)((ulong)*(undefined4 *)0xa >> 0x10));
    *(undefined2 *)0x16 = uVar6;
    if (*(uint *)0x18 < 0x8000) {
      if (*(int *)0x4 != 0) {
        *(int *)0x4 = *(int *)0x4 + -1;
      }
      if (*(int *)0x4 != 0) {
        while (*(char *)((int)*(undefined4 *)0x0 + *(int *)0x4 + -1) == ' ') {
          *(int *)0x4 = *(int *)0x4 + -1;
        }
      }
      if ((*(int *)0x4 != 0) &&
         (iVar5 = *(int *)0x4 + -1, *(char *)((int)*(undefined4 *)0x0 + iVar5) == '*')) {
        *(undefined1 *)0x62 = 0xff;
        *(int *)0x4 = iVar5;
      }
      if (*(int *)0x4 != 0) {
        uVar6 = (undefined2)((ulong)*(undefined4 *)0x0 >> 0x10);
        iVar5 = (int)*(undefined4 *)0x0;
        if (*(char *)(iVar5 + *(int *)0x4 + -1) != '/') {
          *(undefined1 *)(iVar5 + *(int *)0x4) = 0x2f;
          *(int *)0x4 = *(int *)0x4 + 1;
        }
      }
      *(int *)(iVar4 + 0x78) = *(int *)0x4 + *(int *)0x12;
      *(undefined1 *)(iVar4 + 0x1ae) = *(undefined1 *)0x62;
      return 2;
    }
  }
  return 0xfefd;
}


// ---- FUN_00ec_01f2 @ 00ec:01f2

void FUN_00ec_01f2(undefined2 param_1,undefined4 param_2)

{
  char *pcVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  undefined1 *puVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 unaff_DS;
  
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  iVar3 = (int)param_2;
  *(undefined2 *)(iVar3 + 0x1aa) = 0;
  *(undefined2 *)(iVar3 + 0x1ac) = 0;
  pcVar1 = (char *)*(undefined4 *)(iVar3 + 0xa0);
  uVar7 = (undefined2)((ulong)pcVar1 >> 0x10);
  *(undefined2 *)0x1a = (char *)pcVar1;
  *(undefined2 *)0x1c = uVar7;
  if (*pcVar1 == '\a') {
    uVar2 = *(undefined4 *)((char *)pcVar1 + 0xb);
    uVar7 = (undefined2)((ulong)uVar2 >> 0x10);
    iVar4 = (int)uVar2;
    *(int *)0x1e = iVar4;
    *(undefined2 *)0x20 = uVar7;
    uVar2 = *(undefined4 *)(iVar4 + 2);
    *(undefined2 *)(iVar3 + 0x1aa) = (int)uVar2;
    *(undefined2 *)(iVar3 + 0x1ac) = (int)((ulong)uVar2 >> 0x10);
  }
  GIOL_0090(param_1,(int)*(undefined4 *)(iVar3 + 0x1a6),
            (int)((ulong)*(undefined4 *)(iVar3 + 0x1a6) >> 0x10));
  uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 0x1a6) >> 0x10);
  puVar5 = (undefined1 *)(undefined1 *)*(undefined4 *)(iVar3 + 0x1a6);
  UTARI2_0002(0x1bf,puVar5,uVar7);
  *(undefined2 *)0x22 = puVar5;
  *(undefined2 *)0x24 = uVar7;
  *puVar5 = 0x95;
  puVar5[1] = 0x81;
  puVar5[2] = 1;
  uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 0x1a6) >> 0x10);
  puVar5 = (undefined1 *)(undefined1 *)*(undefined4 *)(iVar3 + 0x1a6);
  UTARI2_0002(0x27,puVar5,uVar7);
  *(undefined2 *)0x22 = puVar5;
  *(undefined2 *)0x24 = uVar7;
  *puVar5 = 0xd;
  puVar5[1] = 0x81;
  puVar5[2] = 0;
  *(undefined2 *)0x26 = 0;
  while (puVar5 = (undefined1 *)*(int *)0x26, (int)puVar5 < 6) {
    uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 0x1a6) >> 0x10);
    UTARI2_0002((uint)(byte)puVar5[0x11e] * 3,(int)*(undefined4 *)(iVar3 + 0x1a6),uVar7);
    *(undefined2 *)0x22 = puVar5;
    *(undefined2 *)0x24 = uVar7;
    *puVar5 = *(undefined1 *)(*(int *)0x26 + 0x11e);
    puVar5[1] = 0x81;
    puVar5[2] = 1;
    *(int *)0x26 = *(int *)0x26 + 1;
  }
  uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 0x1a6) >> 0x10);
  iVar4 = (int)*(undefined4 *)(iVar3 + 0x1a6);
  UTARI2_0002(0x255,iVar4,uVar7);
  *(int *)0x22 = iVar4;
  *(undefined2 *)0x24 = uVar7;
  *(undefined1 *)(iVar4 + 1) = 0x80;
  *(undefined1 *)(iVar4 + 2) = 2;
  uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 0x1a6) >> 0x10);
  iVar4 = (int)*(undefined4 *)(iVar3 + 0x1a6);
  UTARI2_0002(0x26d,iVar4,uVar7);
  *(int *)0x22 = iVar4;
  *(undefined2 *)0x24 = uVar7;
  *(undefined1 *)(iVar4 + 1) = 0x80;
  *(undefined1 *)(iVar4 + 2) = 2;
  GIOL_0087(param_1,(int)*(undefined4 *)(iVar3 + 0x1a6),
            (int)((ulong)*(undefined4 *)(iVar3 + 0x1a6) >> 0x10),(int)*(undefined4 *)0x1a,
            (int)((ulong)*(undefined4 *)0x1a >> 0x10));
  return;
}


// ---- HELMAI_12_AUG_84_0352 @ 00ec:0352

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far
HELMAI_12_AUG_84_0352
          (char param_1,undefined1 param_2,uint param_3,char *param_4,undefined4 param_5,
          undefined4 param_6,undefined4 param_7,undefined2 *param_8)

{
  int *piVar1;
  char *pcVar2;
  undefined1 *puVar3;
  char *pcVar4;
  undefined1 *puVar5;
  undefined4 uVar6;
  undefined2 uVar7;
  uint uVar8;
  char *pcVar9;
  int iVar10;
  uint uVar11;
  undefined2 uVar12;
  int iVar13;
  char *pcVar14;
  undefined1 *puVar15;
  undefined1 *puVar16;
  char *pcVar17;
  undefined2 uVar18;
  undefined2 uVar19;
  undefined2 uVar20;
  bool bVar21;
  
  uVar7 = _UNK_00ec_0000;
  uVar18 = (undefined2)((ulong)param_8 >> 0x10);
  *param_8 = 0;
  ((undefined2 *)param_8)[1] = 0;
  if (param_3 < 0x15) {
    *(undefined2 *)0x34 = 0x300;
    *(undefined2 *)0x30 = 0x4cd;
    *(undefined2 *)0x32 = 0;
    uVar8 = SYSL_0087(0,0x4cd,0,0x28,uVar7);
    if (uVar8 < 0x8000) {
      puVar5 = (undefined1 *)*(undefined4 *)0x28;
      puVar16 = (undefined1 *)puVar5;
      for (iVar10 = 0x1cd; iVar10 != 0; iVar10 = iVar10 + -1) {
        puVar3 = puVar16;
        puVar16 = puVar16 + 1;
        *puVar3 = 0;
      }
      uVar19 = (undefined2)((ulong)*(undefined4 *)0x28 >> 0x10);
      uVar12 = (undefined2)*(undefined4 *)0x28;
      UTARI2_0002(0x1cd,uVar12,uVar19);
      uVar20 = (undefined2)((ulong)*(undefined4 *)0x28 >> 0x10);
      iVar10 = (int)*(undefined4 *)0x28;
      *(undefined2 *)(iVar10 + 0x1a6) = uVar12;
      *(undefined2 *)(iVar10 + 0x1a8) = uVar19;
      *(undefined2 *)(iVar10 + 0x96) = 0xffff;
      *(undefined2 *)(iVar10 + 0x9e) = 0xffff;
      *(undefined2 *)(iVar10 + 0xa0) = (int)param_7;
      *(undefined2 *)(iVar10 + 0xa2) = (int)((ulong)param_7 >> 0x10);
      uVar12 = (undefined2)((ulong)param_6 >> 0x10);
      *(undefined2 *)(iVar10 + 0xa4) = (int)param_6;
      *(undefined2 *)(iVar10 + 0xa6) = uVar12;
      *(undefined2 *)(iVar10 + 0xa8) = (int)param_5;
      *(undefined2 *)(iVar10 + 0xaa) = (int)((ulong)param_5 >> 0x10);
      *(undefined1 *)(iVar10 + 0x1a4) = 0;
      *(undefined1 *)(iVar10 + 0x1b3) = 0;
      *(undefined1 *)(iVar10 + 0x1b2) = param_2;
      if (param_1 == '\0') {
        *(undefined1 *)(iVar10 + 0x1b1) = 0xf;
      }
      else {
        *(char *)((int)*(undefined4 *)0x28 + 0x1b1) = param_1;
      }
      HELDSP_18_MAR_85_0018((int)*(undefined4 *)0x28,(int)((ulong)*(undefined4 *)0x28 >> 0x10));
      UTIO_002e((int)param_6,uVar12);
      FUN_00ec_01f2(*(undefined2 *)0x34,(int)*(undefined4 *)0x28,
                    (int)((ulong)*(undefined4 *)0x28 >> 0x10));
      iVar10 = (int)((ulong)param_4 >> 0x10);
      pcVar9 = (char *)param_4;
      if ((iVar10 == 0 && pcVar9 == (char *)0x0) || (param_3 == 0)) {
        uVar12 = (undefined2)((ulong)*(undefined4 *)0x28 >> 0x10);
        iVar10 = (int)*(undefined4 *)0x28;
        *(undefined2 *)(iVar10 + 0x8e) = 9;
        puVar16 = (undefined1 *)(iVar10 + 0x7a);
        puVar15 = (undefined1 *)0x124;
        for (iVar10 = 9; iVar10 != 0; iVar10 = iVar10 + -1) {
          puVar3 = puVar16;
          puVar16 = puVar16 + 1;
          puVar5 = puVar15;
          puVar15 = puVar15 + 1;
          *puVar3 = *puVar5;
        }
      }
      else {
        uVar12 = (undefined2)((ulong)*(undefined4 *)0x28 >> 0x10);
        iVar13 = (int)*(undefined4 *)0x28;
        *(uint *)(iVar13 + 0x8e) = param_3;
        pcVar17 = (char *)(iVar13 + 0x7a);
        pcVar14 = pcVar9;
        for (uVar8 = param_3; uVar8 != 0; uVar8 = uVar8 - 1) {
          pcVar4 = pcVar17;
          pcVar17 = pcVar17 + 1;
          pcVar2 = pcVar14;
          pcVar14 = pcVar14 + 1;
          *pcVar4 = *pcVar2;
        }
        bVar21 = false;
        uVar8 = param_3;
        do {
          uVar11 = uVar8;
          uVar8 = uVar11;
          if (uVar11 == 0) goto LAB_00ec_04a3;
          do {
            if (uVar8 == 0) break;
            uVar8 = uVar8 - 1;
            pcVar2 = pcVar9;
            pcVar9 = pcVar9 + 1;
            bVar21 = *pcVar2 == '.';
          } while (!bVar21);
        } while (!bVar21);
        uVar11 = uVar11 - uVar8;
LAB_00ec_04a3:
        if (uVar11 == 0) {
          uVar12 = (undefined2)((ulong)*(undefined4 *)0x28 >> 0x10);
          iVar13 = (int)*(undefined4 *)0x28;
          *(undefined1 *)(iVar13 + param_3 + 0x7a) = 0x2e;
          iVar10 = *(int *)(iVar13 + 0x8e) + 1;
          *(int *)(iVar13 + 0x8e) = iVar10;
          puVar16 = (undefined1 *)(iVar13 + iVar10 + 0x7a);
          puVar15 = (undefined1 *)0x12d;
          for (iVar10 = 4; iVar10 != 0; iVar10 = iVar10 + -1) {
            puVar3 = puVar16;
            puVar16 = puVar16 + 1;
            puVar5 = puVar15;
            puVar15 = puVar15 + 1;
            *puVar3 = *puVar5;
          }
          piVar1 = (int *)((int)*(undefined4 *)0x28 + 0x8e);
          *piVar1 = *piVar1 + 4;
        }
      }
      iVar10 = FUN_00ec_0002((int)*(undefined4 *)0x28,(int)((ulong)*(undefined4 *)0x28 >> 0x10));
      *(int *)0x38 = iVar10;
      if (1 < iVar10) {
        uVar12 = HELNOD_11_MAY_84_068b
                           ((int)*(undefined4 *)0x28,(int)((ulong)*(undefined4 *)0x28 >> 0x10));
        *(undefined2 *)0x38 = uVar12;
      }
      if (1 < *(int *)0x38) {
        uVar12 = HELMEN_07_FEB_85_05cf
                           ((int)*(undefined4 *)0x28,(int)((ulong)*(undefined4 *)0x28 >> 0x10));
        *(undefined2 *)0x38 = uVar12;
      }
      if (*(uint *)0x38 < 0x8000) {
        uVar6 = *(undefined4 *)0x28;
        *param_8 = (int)uVar6;
        ((undefined2 *)param_8)[1] = (int)((ulong)uVar6 >> 0x10);
        uVar7 = 2;
      }
      else {
        uVar18 = HELMAI_12_AUG_84_0553
                           ((int)*(undefined4 *)0x28,(int)((ulong)*(undefined4 *)0x28 >> 0x10));
        *(undefined2 *)0x36 = uVar18;
        uVar7 = *(undefined2 *)0x38;
      }
    }
    else {
      uVar7 = 0xfeff;
    }
  }
  else {
    uVar7 = 0xfefd;
  }
  return uVar7;
}


// ---- HELMAI_12_AUG_84_0553 @ 00ec:0553

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far HELMAI_12_AUG_84_0553(undefined4 param_1)

{
  char *pcVar1;
  undefined4 uVar2;
  undefined2 uVar3;
  uint uVar4;
  int iVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  int iVar9;
  
  uVar3 = _UNK_00ec_0000;
  *(undefined2 *)0x44 = 2;
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  pcVar1 = (char *)*(undefined4 *)(iVar5 + 0xa0);
  uVar8 = (undefined2)((ulong)pcVar1 >> 0x10);
  *(undefined2 *)0x3a = (char *)pcVar1;
  *(undefined2 *)0x3c = uVar8;
  if (*pcVar1 == '\a') {
    uVar2 = *(undefined4 *)((char *)pcVar1 + 0xb);
    uVar8 = (undefined2)((ulong)uVar2 >> 0x10);
    iVar6 = (int)uVar2;
    *(int *)0x3e = iVar6;
    *(undefined2 *)0x40 = uVar8;
    uVar2 = *(undefined4 *)(iVar5 + 0x1aa);
    *(undefined2 *)(iVar6 + 2) = (int)uVar2;
    *(undefined2 *)(iVar6 + 4) = (int)((ulong)uVar2 >> 0x10);
  }
  *(undefined2 *)(iVar5 + 0x1aa) = 0;
  *(undefined2 *)(iVar5 + 0x1ac) = 0;
  iVar9 = (int)((ulong)*(undefined4 *)(iVar5 + 0xac) >> 0x10);
  iVar6 = (int)*(undefined4 *)(iVar5 + 0xac);
  if (iVar9 != 0 || iVar6 != 0) {
    uVar4 = GIOL_006c(iVar6,iVar9);
    if ((0x7fff < uVar4) && (1 < *(int *)0x44)) {
      *(undefined2 *)0x44 = 0xfefc;
    }
  }
  uVar8 = HELNOD_11_MAY_84_0781(iVar5,uVar7);
  *(undefined2 *)0x42 = uVar8;
  if (1 < *(int *)0x44) {
    *(undefined2 *)0x44 = uVar8;
  }
  if (*(char *)(iVar5 + 0x1b4) == -1) {
    uVar4 = HELMEN_07_FEB_85_0761(iVar5,uVar7);
    *(uint *)0x42 = uVar4;
    if ((0x7fff < uVar4) && (1 < *(int *)0x44)) {
      *(uint *)0x44 = uVar4;
    }
  }
  uVar4 = SYSL_0090(iVar5,uVar7);
  if ((0x7fff < uVar4) && (1 < *(int *)0x44)) {
    *(undefined2 *)0x44 = 0xfefe;
  }
  return *(undefined2 *)0x44;
}


// ---- HELMAI_12_AUG_84_0631 @ 00ec:0631

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far
HELMAI_12_AUG_84_0631(undefined1 *param_1,undefined2 param_2,uint param_3,undefined4 param_4)

{
  undefined2 uVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  
  uVar1 = _UNK_00ec_0000;
  *param_1 = 0;
  if ((0x3f0 < param_3) || (param_3 < 1000)) {
    return 0xfeec;
  }
  uVar3 = (undefined2)param_4;
  uVar4 = (undefined2)((ulong)param_4 >> 0x10);
                    /* WARNING: Switch is manually overridden */
  switch(param_3) {
  case 1000:
    uVar2 = HELNOD_11_MAY_84_0858(param_2,uVar3,uVar4);
    break;
  case 0x3e9:
    uVar2 = HELNOD_11_MAY_84_089a(param_2,uVar3,uVar4);
    break;
  case 0x3ea:
    uVar2 = HELNOD_11_MAY_84_08e5(param_2,uVar3,uVar4);
    break;
  default:
    *(undefined2 *)0x46 = 2;
    goto LAB_00ec_06d9;
  case 0x3ed:
    uVar2 = HELNOD_11_MAY_84_0949(uVar3,uVar4);
    break;
  case 0x3ee:
    *param_1 = 0xff;
    return 2;
  case 0x3ef:
    uVar2 = HELDSP_18_MAR_85_1792(uVar3,uVar4);
    break;
  case 0x3f0:
    uVar2 = HELDSP_18_MAR_85_10ee(uVar3,uVar4);
  }
  *(undefined2 *)0x46 = uVar2;
LAB_00ec_06d9:
  HELMEN_07_FEB_85_179f(param_2,param_3,uVar3,uVar4);
  return *(undefined2 *)0x46;
}


// ---- FUN_00ec_06f1 @ 00ec:06f1

int FUN_00ec_06f1(undefined4 param_1)

{
  int iVar1;
  uint uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 unaff_DS;
  undefined1 in_CF;
  undefined1 uVar5;
  
  do {
    *(undefined1 *)0xdb = 0;
    while( true ) {
      iVar3 = (int)param_1;
      uVar4 = (undefined2)((ulong)param_1 >> 0x10);
      if (((CONCAT11(in_CF,*(undefined1 *)0xdb) >> 1 | CONCAT11(in_CF,*(undefined1 *)0xdb) << 8) &
          0x100) != 0) break;
      iVar1 = HELLEX_07_AUG_84_0002(6,0x131,unaff_DS,0xdc,unaff_DS,iVar3,uVar4);
      *(int *)0x4c = iVar1;
      if (iVar1 < 0) {
        return iVar1;
      }
      if ((*(byte *)0xdc & 1) != 0) {
        return 2;
      }
      in_CF = 0;
      if (*(int *)(iVar3 + 0x1a2) != 0) {
        *(undefined1 *)0xdb = 0xff;
      }
    }
    iVar1 = HELLEX_07_AUG_84_0190(0x4a,unaff_DS,0x48,unaff_DS,iVar3,uVar4);
    *(int *)0x4c = iVar1;
    if (iVar1 < 0) {
      return iVar1;
    }
    uVar2 = HELMAI_12_AUG_84_0631(0xdc,unaff_DS,*(undefined2 *)0x4a,*(undefined2 *)0x48,iVar3,uVar4)
    ;
    *(uint *)0x4c = uVar2;
    uVar5 = 0;
    if (0x7fff < uVar2) {
      HELDSP_18_MAR_85_188b(uVar2,iVar3,uVar4);
    }
    if (((CONCAT11(uVar5,*(undefined1 *)0xdc) >> 1 | CONCAT11(uVar5,*(undefined1 *)0xdc) << 8) &
        0x100) != 0) {
      return 2;
    }
    in_CF = 0;
  } while( true );
}


// ---- HELMAI_12_AUG_84_0790 @ 00ec:0790

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

uint __stdcall16far
HELMAI_12_AUG_84_0790
          (char param_1,uint param_2,uint param_3,char *param_4,undefined4 param_5,
          undefined4 param_6,undefined4 param_7)

{
  undefined1 *puVar1;
  char *pcVar2;
  undefined1 *puVar3;
  undefined1 *puVar4;
  undefined2 uVar5;
  uint uVar6;
  byte bVar9;
  char *pcVar7;
  undefined2 uVar8;
  int iVar10;
  int iVar11;
  undefined1 *puVar12;
  undefined1 *puVar13;
  int iVar14;
  bool bVar15;
  
  uVar5 = _UNK_00ec_0000;
  if (param_7._2_2_ == 0 && (int)param_7 == 0) {
    uVar6 = 0xfee3;
  }
  else if (param_6._2_2_ == 0 && (int)param_6 == 0) {
    uVar6 = 0xfee2;
  }
  else {
    if (param_1 == '\0') {
      param_1 = '\x0f';
    }
    if (param_5._2_2_ == 0 && (int)param_5 == 0) {
      *(undefined1 *)0xfc = 0;
      uVar6 = 0;
      if ((param_2 & 1) != 0) {
        uVar6 = MENUL_0036(0xf1,uVar5,(int)param_7,param_7._2_2_);
        if (0x7fff < uVar6) {
          return 0xfee4;
        }
        if (*(char *)0xf1 == -1) {
          uVar6 = CONCAT11((char)(uVar6 >> 8),*(undefined1 *)0xf2);
          *(undefined1 *)0xfc = *(undefined1 *)0xf2;
        }
      }
      bVar9 = (byte)(uVar6 >> 8);
      uVar6 = HELPRT_08_AUG_84_0002
                        (0x5a,uVar5,*(undefined2 *)0xfc,param_1,(uint)bVar9 << 8,CONCAT11(bVar9,1));
      *(uint *)0x60 = uVar6;
      if (0x7fff < uVar6) {
        return uVar6;
      }
    }
    else {
      *(int *)0x5a = (int)param_5;
      *(int *)0x5c = param_5._2_2_;
    }
    *(uint *)0x58 = param_3;
    if (0x13 < param_3) {
      *(undefined2 *)0x58 = 0x14;
    }
    iVar14 = (int)((ulong)param_4 >> 0x10);
    pcVar7 = (char *)param_4;
    *(undefined2 *)0x54 = pcVar7;
    *(int *)0x56 = iVar14;
    bVar15 = iVar14 == 0 && pcVar7 == (char *)0x0;
    if (iVar14 != 0 || pcVar7 != (char *)0x0) {
      iVar10 = *(int *)0x58;
      do {
        iVar11 = iVar10;
        iVar10 = iVar11;
        if (iVar11 == 0) goto LAB_00ec_0857;
        do {
          if (iVar10 == 0) break;
          iVar10 = iVar10 + -1;
          pcVar2 = pcVar7;
          pcVar7 = pcVar7 + 1;
          bVar15 = *pcVar2 == '.';
        } while (!bVar15);
      } while (!bVar15);
      iVar11 = iVar11 - iVar10;
LAB_00ec_0857:
      if (iVar11 == 0) {
        puVar4 = (undefined1 *)*(undefined4 *)0x54;
        puVar12 = (undefined1 *)puVar4;
        puVar13 = (undefined1 *)0xdd;
        for (iVar14 = *(int *)0x58; iVar14 != 0; iVar14 = iVar14 + -1) {
          puVar3 = puVar13;
          puVar13 = puVar13 + 1;
          puVar1 = puVar12;
          puVar12 = puVar12 + 1;
          *puVar3 = *puVar1;
        }
        iVar14 = *(int *)0x58;
        *(undefined1 *)(iVar14 + 0xdd) = 0x2e;
        *(int *)0x58 = iVar14 + 1;
        puVar12 = (undefined1 *)(iVar14 + 0xde);
        puVar13 = (undefined1 *)0x137;
        for (iVar14 = 4; iVar14 != 0; iVar14 = iVar14 + -1) {
          puVar1 = puVar12;
          puVar12 = puVar12 + 1;
          puVar4 = puVar13;
          puVar13 = puVar13 + 1;
          *puVar1 = *puVar4;
        }
        *(int *)0x58 = *(int *)0x58 + 4;
        *(undefined2 *)0x54 = 0xdd;
        *(undefined2 *)0x56 = uVar5;
      }
    }
    uVar6 = HELMAI_12_AUG_84_0352
                      (param_1,param_2,*(undefined2 *)0x58,(int)*(undefined4 *)0x54,
                       (int)((ulong)*(undefined4 *)0x54 >> 0x10),(int)*(undefined4 *)0x5a,
                       (int)((ulong)*(undefined4 *)0x5a >> 0x10),(int)param_6,param_6._2_2_,
                       (int)param_7,param_7._2_2_,0x4e,uVar5);
    *(uint *)0x60 = uVar6;
    if (-1 < (int)uVar6) {
      HELDSP_18_MAR_85_17d5((int)*(undefined4 *)0x4e,(int)((ulong)*(undefined4 *)0x4e >> 0x10));
      uVar8 = FUN_00ec_06f1((int)*(undefined4 *)0x4e,(int)((ulong)*(undefined4 *)0x4e >> 0x10));
      *(undefined2 *)0x60 = uVar8;
      uVar8 = HELMAI_12_AUG_84_0553
                        ((int)*(undefined4 *)0x4e,(int)((ulong)*(undefined4 *)0x4e >> 0x10));
      *(undefined2 *)0x5e = uVar8;
      uVar6 = *(uint *)0x60;
      if (-1 < (int)uVar6) {
        uVar6 = *(uint *)0x5e;
      }
    }
  }
  return uVar6;
}


