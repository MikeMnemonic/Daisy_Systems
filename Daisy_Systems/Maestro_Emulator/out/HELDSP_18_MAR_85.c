// ---- FUN_00f4_0002 @ 00f4:0002

undefined1 FUN_00f4_0002(char *param_1)

{
  undefined1 uVar1;
  
  if (*param_1 == '\x03') {
    uVar1 = 0xff;
  }
  else {
    uVar1 = 0;
  }
  return uVar1;
}


// ---- HELDSP_18_MAR_85_0018 @ 00f4:0018

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __stdcall16far HELDSP_18_MAR_85_0018(undefined4 param_1)

{
  undefined4 uVar1;
  undefined2 uVar2;
  char cVar3;
  undefined2 uVar4;
  int iVar5;
  int iVar6;
  undefined2 uVar7;
  
  uVar2 = _UNK_00f4_0000;
  uVar1 = *(undefined4 *)((int)param_1 + 0xa8);
  uVar7 = (undefined2)((ulong)uVar1 >> 0x10);
  uVar4 = (undefined2)uVar1;
  *(undefined2 *)0x4 = uVar4;
  *(undefined2 *)0x6 = uVar7;
  cVar3 = FUN_00f4_0002(uVar4,uVar7);
  if (cVar3 != '\0') {
    *(undefined2 *)0x8 = *(undefined2 *)((int)*(undefined4 *)0x4 + 7);
    iVar5 = SYSL_0156(0,0,0xe,10,uVar2,0x17ce,uVar2);
    if ((-1 < iVar5) && (iVar5 = SYSL_0009(*(undefined2 *)0x8,1,0x1c,0x1d,0,uVar2), -1 < iVar5)) {
      uVar1 = *(undefined4 *)((int)*(undefined4 *)0x4 + 0xb);
      uVar4 = (undefined2)((ulong)uVar1 >> 0x10);
      iVar5 = (int)uVar1;
      *(int *)0xc = iVar5;
      *(undefined2 *)0xe = uVar4;
      uVar7 = (undefined2)((ulong)*(undefined4 *)0x0 >> 0x10);
      iVar6 = (int)*(undefined4 *)0x0;
      *(undefined1 *)(iVar6 + 0x1a) = *(undefined1 *)(iVar5 + 0x1a);
      *(undefined1 *)(iVar6 + 0x1b) = *(undefined1 *)((int)*(undefined4 *)0xc + 0x1b);
      *(undefined1 *)(iVar6 + 0x1c) = 0xff;
      uVar4 = SYSL_0012(iVar6,uVar7,*(undefined2 *)0xa);
      *(undefined2 *)0x10 = uVar4;
      uVar4 = SYSL_0090((int)*(undefined4 *)0x0,(int)((ulong)*(undefined4 *)0x0 >> 0x10));
      *(undefined2 *)0x10 = uVar4;
    }
  }
  return;
}


// ---- FUN_00f4_00d2 @ 00f4:00d2

void FUN_00f4_00d2(undefined2 param_1,undefined4 param_2,undefined4 param_3)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 unaff_DS;
  
  uVar2 = (undefined2)((ulong)param_3 >> 0x10);
  iVar1 = (int)param_3;
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  HELDSP_18_MAR_85_04a8(param_1,(int)param_2,uVar3,iVar1,uVar2);
  UTIO_0002(10,0x170,unaff_DS,(int)*(undefined4 *)(iVar1 + 0xa8),
            (int)((ulong)*(undefined4 *)(iVar1 + 0xa8) >> 0x10));
  UTIO_0002(param_1,(int)param_2,uVar3,(int)*(undefined4 *)(iVar1 + 0xa8),
            (int)((ulong)*(undefined4 *)(iVar1 + 0xa8) >> 0x10));
  UTIO_0002(0x40,0x17a,unaff_DS,(int)*(undefined4 *)(iVar1 + 0xa8),
            (int)((ulong)*(undefined4 *)(iVar1 + 0xa8) >> 0x10));
  HELDSP_18_MAR_85_0478(iVar1,uVar2);
  return;
}


// ---- FUN_00f4_013c @ 00f4:013c

int FUN_00f4_013c(undefined4 param_1)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  char cVar3;
  undefined4 uVar4;
  uint uVar5;
  byte extraout_AH;
  int iVar6;
  int iVar7;
  undefined1 *puVar8;
  undefined1 *puVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 unaff_DS;
  
  uVar10 = (undefined2)((ulong)param_1 >> 0x10);
  iVar6 = (int)param_1;
  HELMEN_07_FEB_85_0002(0xff,iVar6,uVar10);
  uVar11 = (undefined2)((ulong)*(undefined4 *)(iVar6 + 0x1a6) >> 0x10);
  iVar7 = (int)*(undefined4 *)(iVar6 + 0x1a6);
  *(int *)0x12 = iVar7;
  *(undefined2 *)0x14 = uVar11;
  puVar8 = (undefined1 *)(iVar7 + 0x216);
  puVar9 = (undefined1 *)0xfc;
  for (iVar7 = 3; iVar7 != 0; iVar7 = iVar7 + -1) {
    puVar2 = puVar9;
    puVar9 = puVar9 + 1;
    puVar1 = puVar8;
    puVar8 = puVar8 + 1;
    *puVar2 = *puVar1;
  }
  uVar4 = *(undefined4 *)0x12;
  puVar8 = (undefined1 *)((int)uVar4 + 0x216);
  puVar9 = (undefined1 *)0x1ba;
  for (iVar7 = 3; iVar7 != 0; iVar7 = iVar7 + -1) {
    puVar2 = puVar8;
    puVar8 = puVar8 + 1;
    puVar1 = puVar9;
    puVar9 = puVar9 + 1;
    *puVar2 = *puVar1;
  }
  *(undefined1 *)(iVar6 + 0x1a4) = 0;
  uVar5 = HELLEX_07_AUG_84_0002(0x27,0x1bd,unaff_DS,0xff,unaff_DS,iVar6,uVar10);
  *(uint *)0x16 = uVar5;
  uVar4 = *(undefined4 *)0x12;
  puVar8 = (undefined1 *)((int)uVar4 + 0x216);
  puVar9 = (undefined1 *)0xfc;
  for (iVar7 = 3; iVar7 != 0; iVar7 = iVar7 + -1) {
    puVar2 = puVar8;
    puVar8 = puVar8 + 1;
    puVar1 = puVar9;
    puVar9 = puVar9 + 1;
    *puVar2 = *puVar1;
  }
  HELMEN_07_FEB_85_0002(uVar5 & 0xff00,iVar6,uVar10);
  if ((-1 < *(int *)0x16) && (*(char *)0xff != -1)) {
    if (*(int *)(iVar6 + 0x1a2) == 0) {
LAB_00f4_0204:
      return CONCAT11(extraout_AH,0xff);
    }
    cVar3 = *(char *)(iVar6 + *(int *)(iVar6 + 0x1a2) + 0x129);
    *(char *)0x100 = cVar3;
    if (cVar3 != -0x4e) {
      if (*(int *)(iVar6 + 0x1a2) == 1) {
        if ((*(char *)0x100 == 'Y') || (*(char *)0x100 == 'y')) goto LAB_00f4_0204;
        if ((*(char *)0x100 == 'N') || (*(char *)0x100 == 'n')) goto LAB_00f4_021c;
      }
      *(undefined1 *)(iVar6 + 0x1a4) = 0xff;
    }
  }
LAB_00f4_021c:
  return (uint)extraout_AH << 8;
}


// ---- HELDSP_18_MAR_85_0222 @ 00f4:0222

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int __stdcall16far
HELDSP_18_MAR_85_0222
          (uint param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,undefined4 param_5,
          undefined4 param_6)

{
  int *piVar1;
  char *pcVar2;
  undefined2 uVar3;
  char cVar4;
  int iVar5;
  undefined2 uVar6;
  uint uVar7;
  int iVar8;
  int iVar9;
  char *pcVar10;
  undefined2 uVar11;
  byte bVar12;
  bool bVar13;
  
  uVar3 = _UNK_00f4_0000;
  uVar11 = (undefined2)((ulong)param_6 >> 0x10);
  iVar9 = (int)param_6;
  iVar5 = HELNOD_11_MAY_84_053d
                    (0x18,_UNK_00f4_0000,param_4,(int)param_5,(int)((ulong)param_5 >> 0x10),iVar9,
                     uVar11);
  *(int *)0x2c = iVar5;
  if (-1 < iVar5) {
    uVar6 = GIOSTR_0002(0x1c,uVar3,(int)*(undefined4 *)0x18,
                        (int)((ulong)*(undefined4 *)0x18 >> 0x10));
    *(undefined2 *)0x2c = uVar6;
    uVar6 = SYSL_0090((int)*(undefined4 *)0x18,(int)((ulong)*(undefined4 *)0x18 >> 0x10));
    *(undefined2 *)0x2a = uVar6;
    if (*(uint *)0x2c < 0x8000) {
      uVar7 = GIOSTR_0825(param_2,param_3,(int)*(undefined4 *)0x1c,
                          (int)((ulong)*(undefined4 *)0x1c >> 0x10));
      if (uVar7 < 0x8000) {
        HELDSP_18_MAR_85_0018(iVar9,uVar11);
        cVar4 = FUN_00f4_0002((int)*(undefined4 *)(iVar9 + 0xa8),
                              (int)((ulong)*(undefined4 *)(iVar9 + 0xa8) >> 0x10));
        *(char *)0x101 = cVar4;
        if (cVar4 == -1) {
          *(uint *)0x28 = (uint)(byte)(0x2b - *(char *)(iVar9 + 0x1b1));
        }
        else {
          *(undefined2 *)0x28 = 0xffff;
        }
        *(undefined2 *)0x2c = 2;
        *(undefined2 *)0x22 = 0;
        *(undefined2 *)0x20 = 0;
        while (((*(uint *)0x22 < param_1 && (iVar5 = EXECL_002d(), iVar5 != 2)) &&
               (*(int *)0x2c == 2))) {
          uVar7 = GIOSTR_0ec6(iVar9 + 0x128,uVar11,0x78,iVar9 + 0xb0,uVar11,(int)*(undefined4 *)0x1c
                              ,(int)((ulong)*(undefined4 *)0x1c >> 0x10));
          *(uint *)0x2c = uVar7;
          if (uVar7 < 0x8000) {
            if (*(int *)0x2c == 0x101) {
              *(undefined2 *)0x2c = 0xfeea;
            }
            else {
              *(undefined2 *)0x2c = 2;
              piVar1 = (int *)0x22;
              *piVar1 = *piVar1 + 1;
              bVar13 = *piVar1 == 0;
              *(undefined1 *)0x102 = 0;
              pcVar10 = (char *)(iVar9 + 0xb0);
              iVar5 = *(int *)(iVar9 + 0x128);
              do {
                iVar8 = iVar5;
                iVar5 = iVar8;
                if (iVar8 == 0) goto LAB_00f4_0373;
                do {
                  if (iVar5 == 0) break;
                  iVar5 = iVar5 + -1;
                  pcVar2 = pcVar10;
                  pcVar10 = pcVar10 + 1;
                  bVar13 = *pcVar2 == ' ';
                } while (bVar13);
              } while (bVar13);
              iVar8 = iVar8 - iVar5;
LAB_00f4_0373:
              if (iVar8 - 1U < *(int *)(iVar9 + 0x128) - 1U) {
                *(undefined2 *)0x24 = 0;
                if ((*(char *)0x101 == -1) &&
                   (bVar12 = *(uint *)0x20 < *(uint *)0x28, !(bool)bVar12)) {
                  iVar5 = FUN_00f4_013c(iVar9,uVar11);
                  if ((((uint)bVar12 << 7 | iVar5 << 8) & 0x100) == 0) {
                    uVar7 = GIOSTR_00d6((int)*(undefined4 *)0x1c,
                                        (int)((ulong)*(undefined4 *)0x1c >> 0x10));
                    if (uVar7 < 0x8000) {
                      return 2;
                    }
                    goto LAB_00f4_046b;
                  }
                  HELDSP_18_MAR_85_0018(iVar9,uVar11);
                  *(undefined2 *)0x20 = 0;
                }
                *(undefined1 *)0x102 = 0xff;
              }
              else if (((*(char *)0x101 == -1) && (*(uint *)0x28 <= *(uint *)0x20)) ||
                      (2 < *(uint *)0x24)) {
                *(undefined1 *)0x102 = 0;
              }
              else {
                *(undefined1 *)0x102 = 0xff;
                *(int *)0x24 = *(int *)0x24 + 1;
              }
              if (*(char *)0x102 == -1) {
                *(int *)0x20 = *(int *)0x20 + 1;
                UTIO_0002(*(undefined2 *)(iVar9 + 0x128),iVar9 + 0xb0,uVar11,
                          (int)*(undefined4 *)(iVar9 + 0xa8),
                          (int)((ulong)*(undefined4 *)(iVar9 + 0xa8) >> 0x10));
                iVar8 = (int)((ulong)*(undefined4 *)(iVar9 + 0xac) >> 0x10);
                iVar5 = (int)*(undefined4 *)(iVar9 + 0xac);
                if ((iVar8 != 0 || iVar5 != 0) &&
                   (uVar7 = GIOL_002d(iVar9 + 0xb0,uVar11,0x26,uVar3,*(undefined2 *)(iVar9 + 0x128),
                                      iVar5,iVar8), 0x7fff < uVar7)) {
                  *(undefined2 *)0x2c = 0xfef7;
                }
              }
            }
          }
          else {
            *(undefined2 *)0x2c = 0xfeeb;
          }
        }
        uVar7 = GIOSTR_00d6((int)*(undefined4 *)0x1c,(int)((ulong)*(undefined4 *)0x1c >> 0x10));
        if ((uVar7 < 0x8000) || (*(int *)0x2c < 2)) {
          iVar5 = *(int *)0x2c;
        }
        else {
LAB_00f4_046b:
          iVar5 = -0x107;
        }
      }
      else {
        uVar11 = GIOSTR_00d6((int)*(undefined4 *)0x1c,(int)((ulong)*(undefined4 *)0x1c >> 0x10));
        *(undefined2 *)0x2c = uVar11;
        iVar5 = -0x110;
      }
    }
    else {
      iVar5 = -0x10d;
    }
  }
  return iVar5;
}


// ---- HELDSP_18_MAR_85_0478 @ 00f4:0478

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __stdcall16far HELDSP_18_MAR_85_0478(undefined4 param_1)

{
  undefined4 uVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  
  uVar2 = _UNK_00f4_0000;
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  HELDSP_18_MAR_85_0018((int)param_1,uVar3);
  uVar1 = *(undefined4 *)((int)param_1 + 0xa8);
  UTIO_0002(0x6a,0x1e4,uVar2,(int)uVar1,(int)((ulong)uVar1 >> 0x10));
  return;
}


// ---- HELDSP_18_MAR_85_04a8 @ 00f4:04a8

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __stdcall16far HELDSP_18_MAR_85_04a8(uint param_1,undefined1 *param_2,undefined4 param_3)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined2 uVar3;
  uint uVar4;
  int iVar5;
  undefined1 *puVar6;
  undefined1 *puVar7;
  undefined2 uVar8;
  
  uVar3 = _UNK_00f4_0000;
  puVar7 = (undefined1 *)0x103;
  for (iVar5 = 100; iVar5 != 0; iVar5 = iVar5 + -1) {
    puVar1 = puVar7;
    puVar7 = puVar7 + 1;
    *puVar1 = 0x3d;
  }
  if (param_1 != 0) {
    if (100 < param_1) {
      param_1 = 100;
    }
    uVar4 = (100 - param_1) / 2;
    *(uint *)0x2e = uVar4;
    puVar7 = (undefined1 *)(uVar4 + 0x103);
    puVar6 = (undefined1 *)param_2;
    for (; param_1 != 0; param_1 = param_1 - 1) {
      puVar2 = puVar7;
      puVar7 = puVar7 + 1;
      puVar1 = puVar6;
      puVar6 = puVar6 + 1;
      *puVar2 = *puVar1;
    }
  }
  uVar8 = (undefined2)((ulong)param_3 >> 0x10);
  iVar5 = (int)param_3;
  HELDSP_18_MAR_85_0018(iVar5,uVar8);
  UTIO_002e((int)*(undefined4 *)(iVar5 + 0xa8),(int)((ulong)*(undefined4 *)(iVar5 + 0xa8) >> 0x10));
  UTIO_0002(100,0x103,uVar3,(int)*(undefined4 *)(iVar5 + 0xa8),
            (int)((ulong)*(undefined4 *)(iVar5 + 0xa8) >> 0x10));
  UTIO_002e((int)*(undefined4 *)(iVar5 + 0xa8),(int)((ulong)*(undefined4 *)(iVar5 + 0xa8) >> 0x10));
  return;
}


// ---- FUN_00f4_0539 @ 00f4:0539

void FUN_00f4_0539(undefined2 param_1,undefined4 param_2,undefined4 param_3)

{
  uint uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_DS;
  
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  HELLEX_07_AUG_84_028b(0x3a,unaff_DS,0x36,unaff_DS,param_1,iVar2,uVar4);
  HELLEX_07_AUG_84_01fb
            (0x3a,unaff_DS,0x36,unaff_DS,0x3c - *(int *)0x3a,*(int *)0x36 + *(int *)0x3a,param_1,
             iVar2,uVar4);
  uVar5 = (undefined2)((ulong)param_3 >> 0x10);
  uVar3 = (undefined2)param_3;
  HELDSP_18_MAR_85_04a8(*(undefined2 *)0x3a,iVar2 + *(int *)0x36,uVar4,uVar3,uVar5);
  HELLEX_07_AUG_84_01fb(0x3a,unaff_DS,0x36,unaff_DS,0x14,0x3c,param_1,iVar2,uVar4);
  *(int *)0x30 = iVar2 + *(int *)0x36;
  *(undefined2 *)0x32 = uVar4;
  *(undefined2 *)0x34 = *(undefined2 *)0x3a;
  HELLEX_07_AUG_84_01fb(0x3a,unaff_DS,0x36,unaff_DS,9,0x50,param_1,iVar2,uVar4);
  uVar1 = UTNTX2_06fe(0x3c,unaff_DS,iVar2 + *(int *)0x36,uVar4,*(undefined2 *)0x3a);
  if (0x7fff < uVar1) {
    *(undefined2 *)0x3c = 0;
    *(undefined2 *)0x3e = 0;
  }
  HELLEX_07_AUG_84_01fb(0x3a,unaff_DS,0x36,unaff_DS,5,0x61,param_1,iVar2,uVar4);
  uVar1 = UTNTX2_04ed(0x40,unaff_DS,iVar2 + *(int *)0x36,uVar4,*(undefined2 *)0x3a);
  if (0x7fff < uVar1) {
    *(undefined2 *)0x40 = 0;
  }
  uVar4 = HELDSP_18_MAR_85_0222
                    (*(undefined2 *)0x40,*(undefined2 *)0x3c,*(undefined2 *)0x3e,*(undefined2 *)0x34
                     ,(int)*(undefined4 *)0x30,(int)((ulong)*(undefined4 *)0x30 >> 0x10),uVar3,uVar5
                    );
  *(undefined2 *)0x42 = uVar4;
  HELDSP_18_MAR_85_04a8(0,0,0,uVar3,uVar5);
  return;
}


// ---- HELDSP_18_MAR_85_068d @ 00f4:068d

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __stdcall16far HELDSP_18_MAR_85_068d(undefined4 param_1)

{
  char *pcVar1;
  char *pcVar2;
  int iVar3;
  undefined2 uVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  undefined2 uVar8;
  char *pcVar9;
  char *pcVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  bool bVar13;
  undefined2 uVar14;
  
  iVar3 = _UNK_00f4_0000;
  uVar11 = (undefined2)((ulong)param_1 >> 0x10);
  iVar7 = (int)param_1;
  *(int *)0x44 = iVar7 + 0x7a;
  *(undefined2 *)0x46 = uVar11;
  iVar5 = *(int *)(iVar7 + 0x8e);
  *(int *)0x48 = iVar5;
  if (iVar5 == 9) {
    pcVar9 = (char *)0x24e;
    pcVar10 = (char *)(char *)*(undefined4 *)0x44;
    bVar13 = true;
    iVar5 = 9;
    do {
      iVar6 = iVar5;
      iVar5 = iVar6;
      if (iVar6 == 0) goto LAB_00f4_06c7;
      do {
        if (iVar5 == 0) break;
        iVar5 = iVar5 + -1;
        pcVar2 = pcVar10;
        pcVar10 = pcVar10 + 1;
        pcVar1 = pcVar9;
        pcVar9 = pcVar9 + 1;
        bVar13 = *pcVar1 == *pcVar2;
      } while (bVar13);
    } while (bVar13);
    iVar6 = iVar6 - iVar5;
LAB_00f4_06c7:
    if (iVar6 == 0) {
      *(undefined2 *)0x44 = 599;
      *(int *)0x46 = iVar3;
      *(undefined2 *)0x48 = 0xf;
      goto LAB_00f4_0702;
    }
  }
  bVar13 = false;
  pcVar9 = (char *)(char *)*(undefined4 *)0x44;
  iVar5 = *(int *)0x48;
  do {
    iVar6 = iVar5;
    iVar5 = iVar6;
    if (iVar6 == 0) goto LAB_00f4_06f4;
    do {
      if (iVar5 == 0) break;
      iVar5 = iVar5 + -1;
      pcVar1 = pcVar9;
      pcVar9 = pcVar9 + 1;
      bVar13 = *pcVar1 == '.';
    } while (!bVar13);
  } while (!bVar13);
  iVar6 = iVar6 - iVar5;
LAB_00f4_06f4:
  iVar6 = iVar6 + -1;
  *(int *)0x4a = iVar6;
  if (iVar6 != -1) {
    *(int *)0x48 = iVar6;
  }
LAB_00f4_0702:
  HELDSP_18_MAR_85_04a8
            (*(undefined2 *)0x48,(int)*(undefined4 *)0x44,(int)((ulong)*(undefined4 *)0x44 >> 0x10),
             iVar7,uVar11);
  UTIO_0002(0x11,0x266,iVar3,(int)*(undefined4 *)(iVar7 + 0xa8),
            (int)((ulong)*(undefined4 *)(iVar7 + 0xa8) >> 0x10));
  UTIO_0002(*(undefined2 *)0x48,(int)*(undefined4 *)0x44,(int)((ulong)*(undefined4 *)0x44 >> 0x10),
            (int)*(undefined4 *)(iVar7 + 0xa8),(int)((ulong)*(undefined4 *)(iVar7 + 0xa8) >> 0x10));
  UTIO_0002(0x3b,0x277,iVar3,(int)*(undefined4 *)(iVar7 + 0xa8),
            (int)((ulong)*(undefined4 *)(iVar7 + 0xa8) >> 0x10));
  bVar13 = false;
  if (iVar3 == *(int *)0x46) {
    bVar13 = *(int *)0x44 == 599;
  }
  if (bVar13) {
    uVar12 = (undefined2)((ulong)*(undefined4 *)(iVar7 + 0xa8) >> 0x10);
    uVar8 = (undefined2)*(undefined4 *)(iVar7 + 0xa8);
    uVar14 = 0x2e5;
    uVar4 = 0x27;
  }
  else {
    uVar12 = (undefined2)((ulong)*(undefined4 *)(iVar7 + 0xa8) >> 0x10);
    uVar8 = (undefined2)*(undefined4 *)(iVar7 + 0xa8);
    uVar14 = 0x2b2;
    uVar4 = 0x33;
  }
  UTIO_0002(uVar4,uVar14,iVar3,uVar8,uVar12);
  HELDSP_18_MAR_85_04a8(0,0,0,iVar7,uVar11);
  return;
}


// ---- FUN_00f4_07b6 @ 00f4:07b6

undefined2 FUN_00f4_07b6(undefined2 param_1,undefined4 param_2)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 unaff_DS;
  
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  HELLEX_07_AUG_84_028b(0x50,unaff_DS,0x4e,unaff_DS,param_1,iVar2,uVar3);
  if (((*(int *)0x50 != 0) &&
      (iVar1 = HELLEX_07_AUG_84_03b2(*(undefined2 *)0x50,iVar2 + *(int *)0x4e,uVar3), iVar1 == 1))
     && (HELLEX_07_AUG_84_02e8(0x4c,unaff_DS,*(undefined2 *)0x50,iVar2 + *(int *)0x4e,uVar3),
        *(int *)0x4c == 0)) {
    return 0xff;
  }
  return 0;
}


// ---- HELDSP_18_MAR_85_081a @ 00f4:081a

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far HELDSP_18_MAR_85_081a(undefined4 param_1)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  undefined2 uVar4;
  char cVar5;
  undefined2 uVar6;
  uint uVar7;
  int iVar8;
  undefined2 uVar9;
  int iVar10;
  undefined1 *puVar11;
  undefined1 *puVar12;
  undefined2 uVar13;
  bool bVar14;
  
  uVar4 = _UNK_00f4_0000;
  uVar13 = (undefined2)((ulong)param_1 >> 0x10);
  iVar10 = (int)param_1;
  HELMEN_07_FEB_85_149c(iVar10,uVar13);
  HELNOD_11_MAY_84_04f6(0,0x52,uVar4,iVar10,uVar13);
  bVar14 = *(int *)0x54 == 0 && *(int *)0x52 == 0;
  if (*(int *)0x54 != 0 || *(int *)0x52 != 0) {
    HELNOD_11_MAY_84_03dd(*(undefined2 *)*(undefined4 *)0x52,0x56,uVar4,iVar10,uVar13);
    bVar14 = *(int *)0x58 == 0 && *(int *)0x56 == 0;
  }
  if (!bVar14) {
    *(int *)0x5a = iVar10 + 0xb0;
    *(undefined2 *)0x5c = uVar13;
    uVar6 = 0;
    *(undefined2 *)0x5e = 0;
    if (*(int *)((int)*(undefined4 *)0x52 + 2) == 0) {
      uVar9 = 0;
    }
    else {
      uVar9 = (undefined2)((ulong)*(undefined4 *)0x52 >> 0x10);
      iVar8 = (int)*(undefined4 *)0x52;
      uVar6 = *(undefined2 *)(iVar8 + 6);
      uVar9 = *(undefined2 *)(iVar8 + 8);
    }
    *(undefined2 *)0x66 = uVar6;
    *(undefined2 *)0x68 = uVar9;
    uVar7 = GIOSTR_0825(*(undefined2 *)0x66,*(undefined2 *)0x68,
                        (int)*(undefined4 *)*(undefined4 *)0x56,
                        (int)((ulong)*(undefined4 *)*(undefined4 *)0x56 >> 0x10));
    if (0x7fff < uVar7) {
      return 0xfef0;
    }
    uVar7 = GIOSTR_0ec6(0x5e,uVar4,0x78,(int)*(undefined4 *)0x5a,
                        (int)((ulong)*(undefined4 *)0x5a >> 0x10),
                        (int)*(undefined4 *)*(undefined4 *)0x56,
                        (int)((ulong)*(undefined4 *)*(undefined4 *)0x56 >> 0x10));
    if (0x7fff < uVar7) {
      return 0xfeee;
    }
    if (*(int *)0x5e != 0) {
      *(int *)0x5e = *(int *)0x5e + -1;
    }
    *(undefined2 *)0x62 = 0;
    if (*(int *)((int)*(undefined4 *)0x52 + 2) == 0) {
      cVar5 = FUN_00f4_07b6(*(undefined2 *)0x5e,(int)*(undefined4 *)0x5a,
                            (int)((ulong)*(undefined4 *)0x5a >> 0x10));
      if ((cVar5 == -1) &&
         (HELLEX_07_AUG_84_01fb
                    (0x62,uVar4,0x60,uVar4,9,0x50,*(undefined2 *)0x5e,(int)*(undefined4 *)0x5a,
                     (int)((ulong)*(undefined4 *)0x5a >> 0x10)), *(int *)0x62 != 0)) {
        puVar3 = (undefined1 *)*(undefined4 *)0x5a;
        puVar11 = (undefined1 *)puVar3;
        for (iVar8 = 0x3c; iVar8 != 0; iVar8 = iVar8 + -1) {
          puVar1 = puVar11;
          puVar11 = puVar11 + 1;
          *puVar1 = 0x20;
        }
        puVar11 = (undefined1 *)0x17df;
        puVar3 = (undefined1 *)*(undefined4 *)0x5a;
        puVar12 = (undefined1 *)puVar3;
        for (iVar8 = 2; iVar8 != 0; iVar8 = iVar8 + -1) {
          puVar2 = puVar12;
          puVar12 = puVar12 + 1;
          puVar1 = puVar11;
          puVar11 = puVar11 + 1;
          *puVar2 = *puVar1;
        }
        *(undefined2 *)0x6a = 0x3a;
        HELMEN_07_FEB_85_01a8
                  (100,uVar4,0xffff,0x6a,uVar4,(int)*(undefined4 *)0x5a + 2,
                   (int)((ulong)*(undefined4 *)0x5a >> 0x10),iVar10,uVar13);
      }
    }
    else {
      HELLEX_07_AUG_84_01fb
                (0x62,uVar4,0x60,uVar4,9,0x50,*(undefined2 *)0x5e,(int)*(undefined4 *)0x5a,
                 (int)((ulong)*(undefined4 *)0x5a >> 0x10));
    }
    if (*(int *)0x62 == 0) {
      if (*(int *)(iVar10 + 0x9e) < 1) {
        HELDSP_18_MAR_85_068d(iVar10,uVar13);
      }
      else {
        *(undefined2 *)0x5e = 0x78;
        HELMEN_07_FEB_85_01a8
                  (100,uVar4,0xffff,0x5e,uVar4,(int)*(undefined4 *)0x5a,
                   (int)((ulong)*(undefined4 *)0x5a >> 0x10),iVar10,uVar13);
        FUN_00f4_00d2(*(undefined2 *)0x5e,(int)*(undefined4 *)0x5a,
                      (int)((ulong)*(undefined4 *)0x5a >> 0x10),iVar10,uVar13);
      }
    }
    else {
      FUN_00f4_0539(*(undefined2 *)0x5e,(int)*(undefined4 *)0x5a,
                    (int)((ulong)*(undefined4 *)0x5a >> 0x10),iVar10,uVar13);
    }
  }
  return 2;
}


// ---- FUN_00f4_0a0f @ 00f4:0a0f

undefined2
FUN_00f4_0a0f(byte *param_1,undefined4 param_2,undefined4 *param_3,uint *param_4,undefined4 param_5,
             int param_6,undefined4 param_7)

{
  undefined2 uVar1;
  uint uVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 unaff_DS;
  bool bVar9;
  bool bVar10;
  
  *param_1 = 0;
  *(uint *)0x8e = *param_4;
  uVar5 = (undefined2)((ulong)param_3 >> 0x10);
  *(undefined2 *)param_3 = 0;
  *(undefined2 *)((int)(undefined4 *)param_3 + 2) = 0;
  uVar6 = (undefined2)((ulong)param_7 >> 0x10);
  HELNOD_11_MAY_84_04f6(0,0x70,unaff_DS,(int)param_7,uVar6);
  bVar9 = *(int *)0x72 == 0 && *(int *)0x70 == 0;
  if (*(int *)0x72 != 0 || *(int *)0x70 != 0) {
    HELNOD_11_MAY_84_03dd(*(undefined2 *)*(undefined4 *)0x70,0x74,unaff_DS,(int)param_7,uVar6);
    bVar9 = *(int *)0x76 == 0 && *(int *)0x74 == 0;
  }
  iVar3 = (int)param_5;
  uVar6 = (undefined2)((ulong)param_5 >> 0x10);
  uVar7 = (undefined2)((ulong)param_4 >> 0x10);
  bVar10 = true;
  if (bVar9) goto LAB_00f4_0adc;
  uVar8 = (undefined2)((ulong)*(undefined4 *)*(undefined4 *)0x74 >> 0x10);
  uVar1 = (undefined2)*(undefined4 *)*(undefined4 *)0x74;
  *(undefined2 *)param_3 = uVar1;
  *(undefined2 *)((int)(undefined4 *)param_3 + 2) = uVar8;
  uVar5 = (undefined2)((ulong)*(undefined4 *)0x70 >> 0x10);
  iVar4 = (int)*(undefined4 *)0x70;
  uVar2 = GIOSTR_0825(*(undefined2 *)(iVar4 + 6),*(undefined2 *)(iVar4 + 8),uVar1,uVar8);
  if (uVar2 < 0x8000) {
    if ((*(int *)((int)*(undefined4 *)0x70 + 2) == 0) ||
       (iVar4 = GIOSTR_0ec6((uint *)param_4,uVar7,*(undefined2 *)0x8e,iVar3,uVar6,(int)*param_3,
                            (int)((ulong)*param_3 >> 0x10)), -1 < iVar4)) {
      *(undefined2 *)0x9a = 2;
      while (1 < *(int *)0x9a) {
        bVar10 = *(int *)0x9a == 0x101;
LAB_00f4_0adc:
        if ((bVar10) || ((*param_1 & 1) != 0)) break;
        uVar2 = GIOSTR_0793((int)param_2,(int)((ulong)param_2 >> 0x10),(int)*param_3,
                            (int)((ulong)*param_3 >> 0x10));
        if (0x7fff < uVar2) {
          return 0xfeef;
        }
        uVar2 = GIOSTR_0ec6((uint *)param_4,uVar7,*(undefined2 *)0x8e,iVar3,uVar6,(int)*param_3,
                            (int)((ulong)*param_3 >> 0x10));
        *(uint *)0x9a = uVar2;
        if (0x7fff < uVar2) goto LAB_00f4_0b2d;
        if (1 < *param_4) {
          uVar2 = *param_4 - 1;
          *param_4 = uVar2;
          HELLEX_07_AUG_84_028b(0x94,unaff_DS,0x92,unaff_DS,uVar2,iVar3,uVar6);
          iVar4 = HELLEX_07_AUG_84_03b2(*(undefined2 *)0x94,iVar3 + *(int *)0x92,uVar6);
          *(int *)0x96 = iVar4;
          if ((*(int *)((int)*(undefined4 *)0x70 + 2) + 1 == iVar4) &&
             (HELLEX_07_AUG_84_02e8(0x98,unaff_DS,*param_4,iVar3,uVar6), param_6 == *(int *)0x98)) {
            *param_1 = 0xff;
          }
        }
      }
      uVar5 = 2;
    }
    else {
LAB_00f4_0b2d:
      uVar5 = 0xfeee;
    }
  }
  else {
    uVar5 = 0xfef0;
  }
  return uVar5;
}


// ---- FUN_00f4_0ba9 @ 00f4:0ba9

undefined2
FUN_00f4_0ba9(char param_1,undefined2 param_2,undefined2 param_3,undefined4 param_4,
             undefined4 param_5,undefined4 param_6)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined1 uVar3;
  int iVar4;
  uint uVar5;
  int iVar6;
  undefined2 uVar7;
  undefined1 *puVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 unaff_DS;
  undefined2 uVar11;
  
  uVar9 = (undefined2)((ulong)param_6 >> 0x10);
  iVar6 = (int)param_6;
  *(int *)0x9c = iVar6 + 0xb0;
  *(undefined2 *)0x9e = uVar9;
  *(undefined2 *)0xa0 = 0;
  uVar7 = (undefined2)param_5;
  uVar10 = (undefined2)((ulong)param_5 >> 0x10);
  uVar11 = (undefined2)((ulong)param_4 >> 0x10);
  if (param_1 == '\0') {
    iVar4 = GIOSTR_0825(param_2,param_3,uVar7,uVar10);
    if (iVar4 < 0) goto LAB_00f4_0c19;
    iVar4 = GIOSTR_0ec6(0xa0,unaff_DS,0x78,(int)*(undefined4 *)0x9c,
                        (int)((ulong)*(undefined4 *)0x9c >> 0x10),uVar7,uVar10);
    if (-1 < iVar4) {
      if (*(int *)0xa0 != 0) {
        *(int *)0xa0 = *(int *)0xa0 + -1;
      }
      goto LAB_00f4_0c9f;
    }
  }
  else {
    iVar4 = GIOSTR_0825(0,0,(int)param_4,uVar11);
LAB_00f4_0c19:
    if (iVar4 < 0) {
      return 0xfef0;
    }
    iVar4 = GIOSTR_0ec6(0xa0,unaff_DS,0x78,(int)*(undefined4 *)0x9c,
                        (int)((ulong)*(undefined4 *)0x9c >> 0x10),(int)param_4,uVar11);
  }
  if (-1 < iVar4) {
    if (*(int *)0xa0 != 0) {
      *(int *)0xa0 = *(int *)0xa0 + -1;
    }
    uVar3 = FUN_00f4_07b6(*(undefined2 *)0xa0,(int)*(undefined4 *)0x9c,
                          (int)((ulong)*(undefined4 *)0x9c >> 0x10));
    *(undefined1 *)0x167 = uVar3;
    uVar5 = GIOSTR_0825(param_2,param_3,uVar7,uVar10);
    if (0x7fff < uVar5) {
      return 0xfef0;
    }
    if (*(char *)0x167 != -1) {
      uVar5 = GIOSTR_0ec6(0xa0,unaff_DS,0x78,(int)*(undefined4 *)0x9c,
                          (int)((ulong)*(undefined4 *)0x9c >> 0x10),uVar7,uVar10);
      if (uVar5 < 0x8000) {
        HELLEX_07_AUG_84_028b
                  (0xa4,unaff_DS,0xa2,unaff_DS,*(undefined2 *)0xa0,(int)*(undefined4 *)0x9c,
                   (int)((ulong)*(undefined4 *)0x9c >> 0x10));
        HELLEX_07_AUG_84_01fb
                  (0xa4,unaff_DS,0xa2,unaff_DS,0x3c - *(int *)0xa4,*(int *)0xa2 + *(int *)0xa4,
                   *(undefined2 *)0xa0,(int)*(undefined4 *)0x9c,
                   (int)((ulong)*(undefined4 *)0x9c >> 0x10));
        FUN_00f4_00d2(*(undefined2 *)0xa4,(int)*(undefined4 *)0x9c + *(int *)0xa2,
                      (int)((ulong)*(undefined4 *)0x9c >> 0x10),iVar6,uVar9);
        return 2;
      }
      return 0xfeee;
    }
    puVar2 = (undefined1 *)*(undefined4 *)0x9c;
    puVar8 = (undefined1 *)puVar2;
    for (iVar4 = 0x3c; iVar4 != 0; iVar4 = iVar4 + -1) {
      puVar1 = puVar8;
      puVar8 = puVar8 + 1;
      *puVar1 = 0x20;
    }
    iVar4 = GIOSTR_0ec6(0xa6,unaff_DS,0x3c,(int)*(undefined4 *)0x9c,
                        (int)((ulong)*(undefined4 *)0x9c >> 0x10),uVar7,uVar10);
  }
  if (iVar4 < 0) {
    return 0xfeee;
  }
LAB_00f4_0c9f:
  FUN_00f4_0539(*(undefined2 *)0xa0,(int)*(undefined4 *)0x9c,
                (int)((ulong)*(undefined4 *)0x9c >> 0x10),iVar6,uVar9);
  return 2;
}


// ---- HELDSP_18_MAR_85_0d37 @ 00f4:0d37

/* WARNING: Type propagation algorithm not settling */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

uint __stdcall16far HELDSP_18_MAR_85_0d37(undefined2 param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  undefined2 *puVar4;
  undefined4 uVar5;
  undefined2 uVar6;
  uint uVar7;
  undefined2 uVar8;
  int iVar9;
  int iVar10;
  undefined1 *puVar11;
  undefined1 *puVar12;
  undefined2 uVar13;
  byte bVar14;
  undefined1 uVar15;
  
  uVar6 = _UNK_00f4_0000;
  puVar11 = (undefined1 *)0xc2;
  for (iVar10 = 6; iVar10 != 0; iVar10 = iVar10 + -1) {
    puVar2 = puVar11;
    puVar11 = puVar11 + 1;
    *puVar2 = 0;
  }
  puVar11 = (undefined1 *)0xb2;
  for (iVar10 = 0x10; iVar10 != 0; iVar10 = iVar10 + -1) {
    puVar2 = puVar11;
    puVar11 = puVar11 + 1;
    *puVar2 = 0;
  }
  uVar13 = (undefined2)((ulong)param_2 >> 0x10);
  iVar10 = (int)param_2;
  *(int *)0xcc = iVar10 + 0xb0;
  *(undefined2 *)0xce = uVar13;
  *(undefined2 *)0xd0 = 0x78;
  uVar7 = FUN_00f4_0a0f(0x168,uVar6,200,uVar6,0xe0,uVar6,0xd0,uVar6,(int)*(undefined4 *)0xcc,
                        (int)((ulong)*(undefined4 *)0xcc >> 0x10),param_1,iVar10,uVar13);
  *(uint *)0xe6 = uVar7;
  if ((int)uVar7 < 0) {
    return uVar7;
  }
  if ((*(byte *)0x168 & 1) == 0) {
    return 0xfeed;
  }
  *(undefined2 *)0xd4 = 0;
  HELLEX_07_AUG_84_01fb
            (0xd4,uVar6,0xd2,uVar6,9,0x50,*(undefined2 *)0xd0,(int)*(undefined4 *)0xcc,
             (int)((ulong)*(undefined4 *)0xcc >> 0x10));
  *(undefined1 *)0x16a = 0;
  if (*(int *)0xd4 == 0) {
    *(undefined1 *)0x169 = 0xff;
    HELLEX_07_AUG_84_01fb
              (0xd4,uVar6,0xd2,uVar6,0x14,0x3c,*(undefined2 *)0xd0,(int)*(undefined4 *)0xcc,
               (int)((ulong)*(undefined4 *)0xcc >> 0x10));
    uVar7 = HELNOD_11_MAY_84_053d
                      (0xd8,uVar6,*(undefined2 *)0xd4,(int)*(undefined4 *)0xcc + *(int *)0xd2,
                       (int)((ulong)*(undefined4 *)0xcc >> 0x10),iVar10,uVar13);
    *(uint *)0xe6 = uVar7;
LAB_00f4_0eeb:
    if ((int)uVar7 < 0) {
      return uVar7;
    }
    uVar8 = GIOSTR_0002(0xdc,uVar6,(int)*(undefined4 *)0xd8,
                        (int)((ulong)*(undefined4 *)0xd8 >> 0x10));
    *(undefined2 *)0xe6 = uVar8;
    uVar8 = SYSL_0090((int)*(undefined4 *)0xd8,(int)((ulong)*(undefined4 *)0xd8 >> 0x10));
    *(undefined2 *)0xe4 = uVar8;
    if (0x7fff < *(uint *)0xe6) {
      return 0xfefb;
    }
    iVar9 = GIOSTR_0ec6(0xd0,uVar6,0x78,(int)*(undefined4 *)0xcc,
                        (int)((ulong)*(undefined4 *)0xcc >> 0x10),(int)*(undefined4 *)0xdc,
                        (int)((ulong)*(undefined4 *)0xdc >> 0x10));
    if (iVar9 < 0) {
LAB_00f4_0f6a:
      uVar13 = GIOSTR_00d6((int)*(undefined4 *)0xdc,(int)((ulong)*(undefined4 *)0xdc >> 0x10));
      *(undefined2 *)0xe4 = uVar13;
      return 0xfeee;
    }
    bVar14 = 0;
    if (*(int *)0xd0 != 0) {
      *(int *)0xd0 = *(int *)0xd0 + -1;
    }
    iVar9 = FUN_00f4_07b6(*(undefined2 *)0xd0,(int)*(undefined4 *)0xcc,
                          (int)((ulong)*(undefined4 *)0xcc >> 0x10));
    if ((((uint)bVar14 << 7 | iVar9 << 8) & 0x100) == 0) {
      *(undefined2 *)0xb8 = 0;
      *(undefined2 *)0xba = 0;
    }
    else {
      uVar7 = GIOSTR_0793(0xb8,uVar6,(int)*(undefined4 *)0xdc,
                          (int)((ulong)*(undefined4 *)0xdc >> 0x10));
      if (0x7fff < uVar7) goto LAB_00f4_0f6a;
    }
    uVar5 = *(undefined4 *)0xdc;
    *(undefined2 *)0xc2 = (int)uVar5;
    *(undefined2 *)0xc4 = (int)((ulong)uVar5 >> 0x10);
    *(int *)0xb2 = *(int *)(iVar10 + 0x96) + 1;
    *(undefined2 *)0xb4 = 0;
    *(undefined2 *)0xb6 = param_1;
    *(undefined2 *)0xbc = 0;
    *(undefined2 *)0xbe = 0;
    uVar7 = HELMEN_07_FEB_85_0806(0xbc,uVar6,0xb2,uVar6,0xc2,uVar6,iVar10,uVar13);
    *(uint *)0xe6 = uVar7;
    if (0x7fff < uVar7) {
      uVar13 = GIOSTR_00d6((int)*(undefined4 *)0xdc,(int)((ulong)*(undefined4 *)0xdc >> 0x10));
      *(undefined2 *)0xe4 = uVar13;
      return *(uint *)0xe6;
    }
    if (*(int *)0xbe == 0 && *(int *)0xbc == 0) {
      *(undefined1 *)0x16a = 0xff;
      goto LAB_00f4_102c;
    }
    uVar7 = HELNOD_11_MAY_84_0180(0xc2,uVar6,iVar10,uVar13);
    *(uint *)0xe6 = uVar7;
    if ((int)uVar7 < 0) {
      return uVar7;
    }
    *(undefined2 *)0xb2 = *(undefined2 *)(iVar10 + 0x96);
  }
  else {
    *(undefined1 *)0x169 = 0;
    HELLEX_07_AUG_84_02e8
              (0xd6,uVar6,*(undefined2 *)0xd0,(int)*(undefined4 *)0xcc,
               (int)((ulong)*(undefined4 *)0xcc >> 0x10));
    HELNOD_11_MAY_84_04f6(0,0xaa,uVar6,iVar10,uVar13);
    if (*(int *)0xac == 0 && *(int *)0xaa == 0) {
      return 2;
    }
    puVar4 = (undefined2 *)*(undefined4 *)0xaa;
    *(undefined2 *)0xb2 = *puVar4;
    *(int *)0xb4 = ((undefined2 *)puVar4)[1] + 1;
    *(undefined2 *)0xb6 = *(undefined2 *)0xd6;
    uVar8 = *(undefined2 *)0xca;
    *(undefined2 *)0xb8 = *(undefined2 *)0xc8;
    *(undefined2 *)0xba = uVar8;
    *(undefined2 *)0xbc = 0;
    *(undefined2 *)0xbe = 0;
    HELNOD_11_MAY_84_0446(0,0xae,uVar6,iVar10,uVar13);
    puVar2 = (undefined1 *)*(undefined4 *)0xae;
    puVar11 = (undefined1 *)puVar2;
    puVar12 = (undefined1 *)0xc2;
    for (iVar9 = 6; iVar9 != 0; iVar9 = iVar9 + -1) {
      puVar3 = puVar12;
      puVar12 = puVar12 + 1;
      puVar1 = puVar11;
      puVar11 = puVar11 + 1;
      *puVar3 = *puVar1;
    }
    uVar7 = HELMEN_07_FEB_85_0806(0xbc,uVar6,0xb2,uVar6,0xc2,uVar6,iVar10,uVar13);
    *(uint *)0xe6 = uVar7;
    if ((int)uVar7 < 0) goto LAB_00f4_0eeb;
    if (*(int *)0xbe == 0 && *(int *)0xbc == 0) goto LAB_00f4_102c;
  }
  uVar7 = HELNOD_11_MAY_84_01dc(0xb2,uVar6,iVar10,uVar13);
  *(uint *)0xe6 = uVar7;
  if (0x7fff < uVar7) {
    return uVar7;
  }
LAB_00f4_102c:
  uVar15 = 0;
  if (*(int *)0xbe == 0 && *(int *)0xbc == 0) {
    uVar13 = FUN_00f4_0ba9(*(undefined2 *)0x169,*(undefined2 *)0xc8,*(undefined2 *)0xca,
                           (int)*(undefined4 *)0xc2,(int)((ulong)*(undefined4 *)0xc2 >> 0x10),
                           (int)*(undefined4 *)0xe0,(int)((ulong)*(undefined4 *)0xe0 >> 0x10),iVar10
                           ,uVar13);
    *(undefined2 *)0xe6 = uVar13;
    if (((CONCAT11(uVar15,*(undefined1 *)0x16a) >> 1 | CONCAT11(uVar15,*(undefined1 *)0x16a) << 8) &
        0x100) != 0) {
      uVar13 = GIOSTR_00d6((int)*(undefined4 *)0xc2,(int)((ulong)*(undefined4 *)0xc2 >> 0x10));
      *(undefined2 *)0xe4 = uVar13;
    }
  }
  else {
    uVar13 = HELDSP_18_MAR_85_081a(iVar10,uVar13);
    *(undefined2 *)0xe6 = uVar13;
  }
  if (-1 < (int)*(uint *)0xe6) {
    return 2;
  }
  return *(uint *)0xe6;
}


// ---- FUN_00f4_108c @ 00f4:108c

void FUN_00f4_108c(uint param_1,undefined4 param_2)

{
  char *pcVar1;
  uint uVar2;
  byte bVar3;
  undefined2 uVar4;
  undefined2 unaff_DS;
  
  *(undefined2 *)0xe8 = 0;
  while (uVar2 = *(uint *)0xe8, uVar2 < param_1) {
    uVar4 = (undefined2)((ulong)param_2 >> 0x10);
    bVar3 = *(byte *)((int)param_2 + uVar2);
    if ((0x60 < bVar3) && (bVar3 < 0x7b)) {
      pcVar1 = (char *)((int)param_2 + uVar2);
      *pcVar1 = *pcVar1 + -0x20;
    }
    *(int *)0xe8 = *(int *)0xe8 + 1;
  }
  return;
}


// ---- FUN_00f4_10bd @ 00f4:10bd

undefined2 FUN_00f4_10bd(uint param_1,char *param_2)

{
  char *pcVar1;
  char *pcVar2;
  uint uVar3;
  char *pcVar4;
  char *pcVar5;
  undefined2 unaff_DS;
  bool bVar6;
  
  bVar6 = *(byte *)0x30c == param_1;
  if (param_1 <= *(byte *)0x30c) {
    pcVar4 = (char *)0x30d;
    pcVar5 = (char *)param_2;
    do {
      uVar3 = param_1;
      param_1 = uVar3;
      if (uVar3 == 0) goto LAB_00f4_10de;
      do {
        if (param_1 == 0) break;
        param_1 = param_1 - 1;
        pcVar2 = pcVar5;
        pcVar5 = pcVar5 + 1;
        pcVar1 = pcVar4;
        pcVar4 = pcVar4 + 1;
        bVar6 = *pcVar1 == *pcVar2;
      } while (bVar6);
    } while (bVar6);
    uVar3 = uVar3 - param_1;
LAB_00f4_10de:
    if (uVar3 == 0) {
      return 0xff;
    }
  }
  return 0;
}


// ---- HELDSP_18_MAR_85_10ee @ 00f4:10ee

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far HELDSP_18_MAR_85_10ee(undefined4 param_1)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined4 uVar3;
  undefined2 uVar4;
  char cVar5;
  uint uVar6;
  int iVar7;
  int iVar8;
  undefined2 uVar9;
  undefined1 *puVar10;
  undefined1 *puVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  undefined2 uVar15;
  
  uVar4 = _UNK_00f4_0000;
  *(undefined2 *)0xea = 0;
  *(undefined2 *)0xec = 0;
  *(undefined2 *)0xee = 0;
  *(undefined2 *)0xf0 = 0;
  uVar12 = (undefined2)((ulong)param_1 >> 0x10);
  iVar7 = (int)param_1;
  HELDSP_18_MAR_85_04a8(0x3c,0x319,uVar4,iVar7,uVar12);
  UTIO_0002(0x6b,0x355,uVar4,(int)*(undefined4 *)(iVar7 + 0xa8),
            (int)((ulong)*(undefined4 *)(iVar7 + 0xa8) >> 0x10));
  UTIO_0002(0x8f,0x3c0,uVar4,(int)*(undefined4 *)(iVar7 + 0xa8),
            (int)((ulong)*(undefined4 *)(iVar7 + 0xa8) >> 0x10));
  uVar13 = (undefined2)((ulong)*(undefined4 *)(iVar7 + 0x1a6) >> 0x10);
  iVar8 = (int)*(undefined4 *)(iVar7 + 0x1a6);
  *(int *)0xf2 = iVar8;
  *(undefined2 *)0xf4 = uVar13;
  puVar10 = (undefined1 *)(iVar8 + 0x216);
  puVar11 = (undefined1 *)0x16b;
  for (iVar8 = 3; iVar8 != 0; iVar8 = iVar8 + -1) {
    puVar2 = puVar11;
    puVar11 = puVar11 + 1;
    puVar1 = puVar10;
    puVar10 = puVar10 + 1;
    *puVar2 = *puVar1;
  }
  uVar3 = *(undefined4 *)0xf2;
  puVar10 = (undefined1 *)((int)uVar3 + 0x216);
  puVar11 = (undefined1 *)0x316;
  for (iVar8 = 3; iVar8 != 0; iVar8 = iVar8 + -1) {
    puVar2 = puVar10;
    puVar10 = puVar10 + 1;
    puVar1 = puVar11;
    puVar11 = puVar11 + 1;
    *puVar2 = *puVar1;
  }
  uVar13 = HELLEX_07_AUG_84_0002(0x11,0x613,uVar4,0x16e,uVar4,iVar7,uVar12);
  *(undefined2 *)0xf6 = uVar13;
  uVar3 = *(undefined4 *)0xf2;
  puVar10 = (undefined1 *)((int)uVar3 + 0x216);
  puVar11 = (undefined1 *)0x16b;
  for (iVar8 = 3; iVar8 != 0; iVar8 = iVar8 + -1) {
    puVar2 = puVar10;
    puVar10 = puVar10 + 1;
    puVar1 = puVar11;
    puVar11 = puVar11 + 1;
    *puVar2 = *puVar1;
  }
  if (*(int *)0xf6 < 0) {
    return 2;
  }
  if (*(char *)0x16e == -1) {
    return 2;
  }
  if ((*(byte *)(iVar7 + 0x1a5) & 1) != 0) {
    UTIO_0002(0x30,0x5e3,uVar4,(int)*(undefined4 *)(iVar7 + 0xa8),
              (int)((ulong)*(undefined4 *)(iVar7 + 0xa8) >> 0x10));
    *(undefined1 *)(iVar7 + 0x1a4) = 0xff;
    return 2;
  }
  FUN_00f4_108c(*(undefined2 *)(iVar7 + 0x1a2),iVar7 + 0x12a,uVar12);
  HELDSP_18_MAR_85_0018(iVar7,uVar12);
  if (*(int *)(iVar7 + 0x1a2) == 0) {
    if (*(int *)(iVar7 + 0xae) == 0 && *(int *)(iVar7 + 0xac) == 0) {
      UTIO_0002(0x28,0x4a8,uVar4,(int)*(undefined4 *)(iVar7 + 0xa8),
                (int)((ulong)*(undefined4 *)(iVar7 + 0xa8) >> 0x10));
    }
    else {
      UTIO_0002(0x1f,0x489,uVar4,(int)*(undefined4 *)(iVar7 + 0xa8),
                (int)((ulong)*(undefined4 *)(iVar7 + 0xa8) >> 0x10));
      uVar13 = GIOL_006c((int)*(undefined4 *)(iVar7 + 0xac),
                         (int)((ulong)*(undefined4 *)(iVar7 + 0xac) >> 0x10));
      *(undefined2 *)0xf6 = uVar13;
    }
    *(undefined1 *)(iVar7 + 0x1af) = 0;
    *(undefined2 *)(iVar7 + 0xac) = 0;
    *(undefined2 *)(iVar7 + 0xae) = 0;
  }
  else if (*(char *)(iVar7 + *(int *)(iVar7 + 0x1a2) + 0x129) == -0x4e) {
    UTIO_0002(0x30,0x5e3,uVar4,(int)*(undefined4 *)(iVar7 + 0xa8),
              (int)((ulong)*(undefined4 *)(iVar7 + 0xa8) >> 0x10));
  }
  else {
    cVar5 = FUN_00f4_0002((int)*(undefined4 *)(iVar7 + 0xa8),
                          (int)((ulong)*(undefined4 *)(iVar7 + 0xa8) >> 0x10));
    if ((cVar5 == -1) &&
       (cVar5 = FUN_00f4_10bd(*(undefined2 *)(iVar7 + 0x1a2),iVar7 + 0x12a,uVar12), cVar5 == -1)) {
      uVar14 = (undefined2)((ulong)*(undefined4 *)(iVar7 + 0xa8) >> 0x10);
      uVar9 = (undefined2)*(undefined4 *)(iVar7 + 0xa8);
      uVar15 = 0x4d0;
      uVar13 = 0x7d;
    }
    else {
      uVar6 = CMDL_007e(0xea,uVar4,*(undefined2 *)(iVar7 + 0x1a2),iVar7 + 0x12a,uVar12,2);
      *(uint *)0xf6 = uVar6;
      if (uVar6 < 0x8000) {
        uVar6 = GIOL_0063(0xee,uVar4,(int)*(undefined4 *)0xea,
                          (int)((ulong)*(undefined4 *)0xea >> 0x10));
        *(uint *)0xf6 = uVar6;
        if (uVar6 < 0x8000) {
          UTIO_0002(0x2c,0x44f,uVar4,(int)*(undefined4 *)(iVar7 + 0xa8),
                    (int)((ulong)*(undefined4 *)(iVar7 + 0xa8) >> 0x10));
          UTIO_0002(*(undefined2 *)(iVar7 + 0x1a2),iVar7 + 0x12a,uVar12,
                    (int)*(undefined4 *)(iVar7 + 0xa8),
                    (int)((ulong)*(undefined4 *)(iVar7 + 0xa8) >> 0x10));
          UTIO_0002(0xe,0x47b,uVar4,(int)*(undefined4 *)(iVar7 + 0xa8),
                    (int)((ulong)*(undefined4 *)(iVar7 + 0xa8) >> 0x10));
          *(undefined1 *)(iVar7 + 0x1af) = 0xff;
          uVar3 = *(undefined4 *)0xee;
          *(undefined2 *)(iVar7 + 0xac) = (int)uVar3;
          *(undefined2 *)(iVar7 + 0xae) = (int)((ulong)uVar3 >> 0x10);
          goto LAB_00f4_13c7;
        }
        uVar14 = (undefined2)((ulong)*(undefined4 *)(iVar7 + 0xa8) >> 0x10);
        uVar9 = (undefined2)*(undefined4 *)(iVar7 + 0xa8);
        uVar15 = 0x590;
        uVar13 = 0x53;
      }
      else {
        uVar14 = (undefined2)((ulong)*(undefined4 *)(iVar7 + 0xa8) >> 0x10);
        uVar9 = (undefined2)*(undefined4 *)(iVar7 + 0xa8);
        uVar15 = 0x54d;
        uVar13 = 0x43;
      }
    }
    UTIO_0002(uVar13,uVar15,uVar4,uVar9,uVar14);
    HELDSP_18_MAR_85_183e(0xfef2,iVar7,uVar12);
  }
LAB_00f4_13c7:
  HELDSP_18_MAR_85_04a8(0,0,0,iVar7,uVar12);
  iVar7 = (int)((ulong)*(undefined4 *)0xea >> 0x10);
  iVar8 = (int)*(undefined4 *)0xea;
  if (iVar7 != 0 || iVar8 != 0) {
    uVar12 = SYSL_0090(iVar8,iVar7);
    *(undefined2 *)0xf6 = uVar12;
    *(undefined2 *)0xea = 0;
    *(undefined2 *)0xec = 0;
  }
  return 2;
}


// ---- HELDSP_18_MAR_85_1670 @ 00f4:1670

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

uint __stdcall16far HELDSP_18_MAR_85_1670(undefined4 param_1)

{
  uint uVar1;
  undefined2 uVar2;
  uint uVar3;
  uint uVar4;
  int iVar5;
  undefined2 uVar6;
  byte in_CF;
  
  uVar2 = _UNK_00f4_0000;
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  UTIO_0002(0x152,0x6d2,_UNK_00f4_0000,(int)*(undefined4 *)(iVar5 + 0xa8),
            (int)((ulong)*(undefined4 *)(iVar5 + 0xa8) >> 0x10));
  UTIO_0002(0x110,0x824,uVar2,(int)*(undefined4 *)(iVar5 + 0xa8),
            (int)((ulong)*(undefined4 *)(iVar5 + 0xa8) >> 0x10));
  UTIO_0002(0x177,0x934,uVar2,(int)*(undefined4 *)(iVar5 + 0xa8),
            (int)((ulong)*(undefined4 *)(iVar5 + 0xa8) >> 0x10));
  UTIO_0002(0x85,0xaab,uVar2,(int)*(undefined4 *)(iVar5 + 0xa8),
            (int)((ulong)*(undefined4 *)(iVar5 + 0xa8) >> 0x10));
  UTIO_0002(0x14d,0xb30,uVar2,(int)*(undefined4 *)(iVar5 + 0xa8),
            (int)((ulong)*(undefined4 *)(iVar5 + 0xa8) >> 0x10));
  UTIO_0002(0xe4,0xc7d,uVar2,(int)*(undefined4 *)(iVar5 + 0xa8),
            (int)((ulong)*(undefined4 *)(iVar5 + 0xa8) >> 0x10));
  uVar3 = FUN_00f4_013c(iVar5,uVar6);
  uVar1 = ((uint)in_CF << 8 | uVar3 & 0xff) >> 1;
  uVar4 = uVar1 & 0xff;
  if (((uVar1 | uVar3 << 8) & 0x100) != 0) {
    UTIO_0002(200,0xd61,uVar2,(int)*(undefined4 *)(iVar5 + 0xa8),
              (int)((ulong)*(undefined4 *)(iVar5 + 0xa8) >> 0x10));
    UTIO_0002(0x13e,0xe29,uVar2,(int)*(undefined4 *)(iVar5 + 0xa8),
              (int)((ulong)*(undefined4 *)(iVar5 + 0xa8) >> 0x10));
    UTIO_0002(0xac,0xf67,uVar2,(int)*(undefined4 *)(iVar5 + 0xa8),
              (int)((ulong)*(undefined4 *)(iVar5 + 0xa8) >> 0x10));
    UTIO_0002(0xc9,0x1013,uVar2,(int)*(undefined4 *)(iVar5 + 0xa8),
              (int)((ulong)*(undefined4 *)(iVar5 + 0xa8) >> 0x10));
    uVar4 = UTIO_0002(0x7d,0x10dc,uVar2,(int)*(undefined4 *)(iVar5 + 0xa8),
                      (int)((ulong)*(undefined4 *)(iVar5 + 0xa8) >> 0x10));
  }
  return uVar4;
}


// ---- HELDSP_18_MAR_85_1792 @ 00f4:1792

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far HELDSP_18_MAR_85_1792(undefined4 param_1)

{
  undefined2 uVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  uVar1 = (undefined2)param_1;
  HELDSP_18_MAR_85_04a8(0x33,0x1159,_UNK_00f4_0000,uVar1,uVar2);
  HELDSP_18_MAR_85_1670(uVar1,uVar2);
  HELDSP_18_MAR_85_04a8(0,0,0,uVar1,uVar2);
  return 2;
}


// ---- HELDSP_18_MAR_85_17d5 @ 00f4:17d5

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __stdcall16far HELDSP_18_MAR_85_17d5(undefined4 param_1)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  
  uVar1 = _UNK_00f4_0000;
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  HELDSP_18_MAR_85_04a8(0x25,0x118c,_UNK_00f4_0000,iVar2,uVar3);
  UTIO_0002(0x40,0x11b1,uVar1,(int)*(undefined4 *)(iVar2 + 0xa8),
            (int)((ulong)*(undefined4 *)(iVar2 + 0xa8) >> 0x10));
  UTIO_0002(*(int *)(iVar2 + 0x78) + -1,iVar2,uVar3,(int)*(undefined4 *)(iVar2 + 0xa8),
            (int)((ulong)*(undefined4 *)(iVar2 + 0xa8) >> 0x10));
  HELDSP_18_MAR_85_1670(iVar2,uVar3);
  HELDSP_18_MAR_85_0478(iVar2,uVar3);
  return;
}


// ---- HELDSP_18_MAR_85_183e @ 00f4:183e

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __stdcall16far HELDSP_18_MAR_85_183e(int param_1,undefined4 param_2)

{
  undefined4 uVar1;
  undefined2 uVar2;
  undefined1 uVar3;
  undefined2 uVar4;
  
  uVar2 = _UNK_00f4_0000;
  SYSL_0000();
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  uVar1 = *(undefined4 *)((int)param_2 + 0xa4);
  UTIO_002e((int)uVar1,(int)((ulong)uVar1 >> 0x10));
  uVar1 = *(undefined4 *)((int)param_2 + 0xa4);
  uVar3 = SYSL_0132(0x99,2,(int)uVar1,(int)((ulong)uVar1 >> 0x10),0,0,-0x100 - param_1,param_1);
  *(undefined1 *)0x16f = uVar3;
  return;
}


// ---- HELDSP_18_MAR_85_188b @ 00f4:188b

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __stdcall16far HELDSP_18_MAR_85_188b(int param_1,undefined4 param_2)

{
  undefined2 uVar1;
  uint uVar2;
  undefined2 uVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  
  uVar1 = _UNK_00f4_0000;
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  iVar4 = (int)param_2;
  HELDSP_18_MAR_85_183e(param_1,iVar4,uVar6);
  HELDSP_18_MAR_85_0018(iVar4,uVar6);
  UTIO_0002(0x45,0x11f1,uVar1,(int)*(undefined4 *)(iVar4 + 0xa8),
            (int)((ulong)*(undefined4 *)(iVar4 + 0xa8) >> 0x10));
  UTIO_019f(-0x100 - param_1,(int)*(undefined4 *)(iVar4 + 0xa8),
            (int)((ulong)*(undefined4 *)(iVar4 + 0xa8) >> 0x10));
  UTIO_0002(0x20,0x1236,uVar1,(int)*(undefined4 *)(iVar4 + 0xa8),
            (int)((ulong)*(undefined4 *)(iVar4 + 0xa8) >> 0x10));
  uVar2 = 0xfeff - param_1;
  *(uint *)0xfa = uVar2;
  if (0x18 < uVar2) {
    uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0xa8) >> 0x10);
    uVar5 = (undefined2)*(undefined4 *)(iVar4 + 0xa8);
    uVar8 = 0x17f9;
    uVar3 = 8;
    goto LAB_00f4_1b2a;
  }
                    /* WARNING: Switch is manually overridden */
  switch(uVar2) {
  case 0:
    uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0xa8) >> 0x10);
    uVar5 = (undefined2)*(undefined4 *)(iVar4 + 0xa8);
    uVar8 = 0x1256;
    goto LAB_00f4_1ae9;
  case 1:
    uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0xa8) >> 0x10);
    uVar5 = (undefined2)*(undefined4 *)(iVar4 + 0xa8);
    uVar8 = 0x1278;
    goto LAB_00f4_1a99;
  case 2:
    uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0xa8) >> 0x10);
    uVar5 = (undefined2)*(undefined4 *)(iVar4 + 0xa8);
    uVar8 = 0x12a4;
    goto LAB_00f4_1a52;
  case 3:
    uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0xa8) >> 0x10);
    uVar5 = (undefined2)*(undefined4 *)(iVar4 + 0xa8);
    uVar8 = 0x12d6;
    uVar3 = 0x34;
    break;
  case 4:
    uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0xa8) >> 0x10);
    uVar5 = (undefined2)*(undefined4 *)(iVar4 + 0xa8);
    uVar8 = 0x130a;
    goto LAB_00f4_19c6;
  case 5:
    uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0xa8) >> 0x10);
    uVar5 = (undefined2)*(undefined4 *)(iVar4 + 0xa8);
    uVar8 = 0x1349;
    uVar3 = 0x39;
    break;
  case 6:
    uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0xa8) >> 0x10);
    uVar5 = (undefined2)*(undefined4 *)(iVar4 + 0xa8);
    uVar8 = 0x1382;
    uVar3 = 0x3b;
    break;
  case 7:
    uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0xa8) >> 0x10);
    uVar5 = (undefined2)*(undefined4 *)(iVar4 + 0xa8);
    uVar8 = 0x13bd;
LAB_00f4_19c6:
    uVar3 = 0x3f;
    break;
  case 8:
    uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0xa8) >> 0x10);
    uVar5 = (undefined2)*(undefined4 *)(iVar4 + 0xa8);
    uVar8 = 0x13fc;
    uVar3 = 0x2e;
    break;
  case 9:
    uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0xa8) >> 0x10);
    uVar5 = (undefined2)*(undefined4 *)(iVar4 + 0xa8);
    uVar8 = 0x142a;
    uVar3 = 0x35;
    break;
  case 10:
    uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0xa8) >> 0x10);
    uVar5 = (undefined2)*(undefined4 *)(iVar4 + 0xa8);
    uVar8 = 0x145f;
    uVar3 = 0x3d;
    break;
  case 0xb:
    uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0xa8) >> 0x10);
    uVar5 = (undefined2)*(undefined4 *)(iVar4 + 0xa8);
    uVar8 = 0x149c;
    uVar3 = 0x1f;
    break;
  case 0xc:
    uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0xa8) >> 0x10);
    uVar5 = (undefined2)*(undefined4 *)(iVar4 + 0xa8);
    uVar8 = 0x14bb;
    uVar3 = 0x28;
    break;
  case 0xd:
    uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0xa8) >> 0x10);
    uVar5 = (undefined2)*(undefined4 *)(iVar4 + 0xa8);
    uVar8 = 0x14e3;
    uVar3 = 0x36;
    break;
  case 0xe:
    uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0xa8) >> 0x10);
    uVar5 = (undefined2)*(undefined4 *)(iVar4 + 0xa8);
    uVar8 = 0x1519;
LAB_00f4_1a52:
    uVar3 = 0x32;
    break;
  case 0xf:
    uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0xa8) >> 0x10);
    uVar5 = (undefined2)*(undefined4 *)(iVar4 + 0xa8);
    uVar8 = 0x154b;
    goto LAB_00f4_1afd;
  case 0x10:
    uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0xa8) >> 0x10);
    uVar5 = (undefined2)*(undefined4 *)(iVar4 + 0xa8);
    uVar8 = 0x157e;
    goto LAB_00f4_1afd;
  case 0x11:
    uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0xa8) >> 0x10);
    uVar5 = (undefined2)*(undefined4 *)(iVar4 + 0xa8);
    uVar8 = 0x15b1;
    uVar3 = 0x27;
    break;
  case 0x12:
    uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0xa8) >> 0x10);
    uVar5 = (undefined2)*(undefined4 *)(iVar4 + 0xa8);
    uVar8 = 0x15d8;
LAB_00f4_1a99:
    uVar3 = 0x2c;
    break;
  case 0x13:
    uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0xa8) >> 0x10);
    uVar5 = (undefined2)*(undefined4 *)(iVar4 + 0xa8);
    uVar8 = 0x1604;
    uVar3 = 0xd5;
    break;
  case 0x14:
    uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0xa8) >> 0x10);
    uVar5 = (undefined2)*(undefined4 *)(iVar4 + 0xa8);
    uVar8 = 0x16d9;
    uVar3 = 0x37;
    break;
  case 0x15:
    uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0xa8) >> 0x10);
    uVar5 = (undefined2)*(undefined4 *)(iVar4 + 0xa8);
    uVar8 = 0x1710;
    uVar3 = 0x43;
    break;
  case 0x16:
    uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0xa8) >> 0x10);
    uVar5 = (undefined2)*(undefined4 *)(iVar4 + 0xa8);
    uVar8 = 0x1753;
LAB_00f4_1ae9:
    uVar3 = 0x22;
    break;
  case 0x17:
    uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0xa8) >> 0x10);
    uVar5 = (undefined2)*(undefined4 *)(iVar4 + 0xa8);
    uVar8 = 0x1775;
LAB_00f4_1afd:
    uVar3 = 0x33;
    break;
  case 0x18:
    uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0xa8) >> 0x10);
    uVar5 = (undefined2)*(undefined4 *)(iVar4 + 0xa8);
    uVar8 = 0x17a8;
    uVar3 = 0x26;
  }
LAB_00f4_1b2a:
  UTIO_0002(uVar3,uVar8,uVar1,uVar5,uVar7);
  UTIO_002e((int)*(undefined4 *)(iVar4 + 0xa8),(int)((ulong)*(undefined4 *)(iVar4 + 0xa8) >> 0x10));
  return;
}


