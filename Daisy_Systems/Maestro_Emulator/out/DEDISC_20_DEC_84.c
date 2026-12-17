// ---- DEDISC_20_DEC_84_0002 @ 0025:0002

void __cdecl16far
DEDISC_20_DEC_84_0002
          (undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
          undefined2 param_5,undefined2 param_6,undefined2 param_7,undefined2 param_8,
          undefined2 param_9,undefined2 param_10)

{
  undefined2 uVar1;
  
  uVar1 = DAT_0025_0000;
  *(undefined2 *)0x0 = param_1;
  *(undefined2 *)0x2 = param_2;
  *(undefined2 *)0x4 = param_3;
  *(undefined2 *)0x6 = param_4;
  *(undefined2 *)0x8 = param_5;
  *(undefined2 *)0xa = param_6;
  *(undefined2 *)0xc = param_7;
  *(undefined2 *)0xe = param_8;
  *(undefined2 *)0x10 = param_9;
  *(undefined2 *)0x12 = param_10;
  FUN_0025_004e();
  FUN_0025_004e();
  FUN_0025_004e();
  return;
}


// ---- FUN_0025_004e @ 0025:004e

void FUN_0025_004e(undefined2 param_1)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined4 uVar3;
  undefined1 *puVar4;
  int *piVar5;
  int iVar6;
  undefined1 *puVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined1 *puVar10;
  undefined2 uVar11;
  int iVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  undefined2 unaff_DS;
  byte bVar15;
  undefined2 uVar16;
  
  uVar3 = *(undefined4 *)*(undefined4 *)0x8;
  *(undefined2 *)0x18 = (int)uVar3;
  *(undefined2 *)0x1a = (int)((ulong)uVar3 >> 0x10);
  uVar11 = (undefined2)((ulong)*(undefined4 *)0xc >> 0x10);
  uVar8 = (undefined2)*(undefined4 *)0xc;
  iVar6 = 0;
  uVar13 = 0;
  uVar16 = 0;
  uVar9 = uVar8;
  uVar14 = uVar11;
  while( true ) {
    DEFI07_31_OCT_83_0002
              (CONCAT11((char)((uint)iVar6 >> 8),0xff),param_1,uVar13,uVar16,uVar9,uVar14);
    *(undefined2 *)0x14 = uVar8;
    *(undefined2 *)0x16 = uVar11;
    iVar12 = (int)((ulong)*(undefined4 *)0x14 >> 0x10);
    puVar7 = (undefined1 *)(undefined1 *)*(undefined4 *)0x14;
    if (iVar12 == 0 && puVar7 == (undefined1 *)0x0) break;
    iVar6 = *(int *)(puVar7 + *(int *)(puVar7 + 0x12) * *(int *)(puVar7 + 0x14) * 2 + 0x16);
    if (iVar6 == *(int *)0x6) {
      puVar4 = *(undefined1 **)*(undefined4 *)0x8;
      puVar10 = (undefined1 *)puVar4;
      for (iVar6 = *(int *)(puVar7 + 1); iVar6 != 0; iVar6 = iVar6 + -1) {
        puVar2 = puVar10;
        puVar10 = puVar10 + 1;
        puVar1 = puVar7;
        puVar7 = puVar7 + 1;
        *puVar2 = *puVar1;
      }
      uVar13 = (undefined2)((ulong)*(undefined4 *)0x14 >> 0x10);
      iVar6 = (int)*(undefined4 *)0x14;
      bVar15 = 0;
      *(undefined2 *)
       ((int)*(undefined4 *)0x18 + *(int *)(iVar6 + 0x12) * *(int *)(iVar6 + 0x14) * 2 + 0x16) =
           *(undefined2 *)0x4;
      iVar6 = FUN_0025_0164();
      if ((((uint)bVar15 << 7 | iVar6 << 8) & 0x100) == 0) {
        *(undefined2 *)((int)*(undefined4 *)0x18 + 10) =
             *(undefined2 *)((int)*(undefined4 *)0x14 + 10);
        iVar6 = *(int *)((int)*(undefined4 *)0x14 + 0xc);
      }
      else {
        *(int *)((int)*(undefined4 *)0x18 + 10) =
             *(int *)0x2 + *(int *)((int)*(undefined4 *)0x14 + 10);
        iVar6 = *(int *)0x0 + *(int *)((int)*(undefined4 *)0x14 + 0xc);
      }
      *(int *)((int)*(undefined4 *)0x18 + 0xc) = iVar6;
      iVar12 = (int)((ulong)*(undefined4 *)0x14 >> 0x10);
      iVar6 = (int)*(undefined4 *)0x14;
      UTARI2_0002(*(undefined2 *)(iVar6 + 1),(int)*(undefined4 *)*(undefined4 *)0x8,
                  (int)((ulong)*(undefined4 *)*(undefined4 *)0x8 >> 0x10));
      piVar5 = (int *)*(undefined4 *)0x8;
      *piVar5 = iVar6;
      ((int *)piVar5)[1] = iVar12;
      uVar3 = *(undefined4 *)*(undefined4 *)0x8;
      iVar6 = (int)uVar3;
      *(int *)0x18 = iVar6;
      *(undefined2 *)0x1a = (int)((ulong)uVar3 >> 0x10);
    }
    uVar14 = (undefined2)((ulong)*(undefined4 *)0xc >> 0x10);
    uVar9 = (undefined2)*(undefined4 *)0xc;
    uVar11 = (undefined2)((ulong)*(undefined4 *)0x14 >> 0x10);
    uVar8 = (undefined2)*(undefined4 *)0x14;
    uVar13 = uVar8;
    uVar16 = uVar11;
  }
  return;
}


// ---- FUN_0025_0164 @ 0025:0164

undefined2 __cdecl16near FUN_0025_0164(void)

{
  uint uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 unaff_DS;
  
  uVar3 = (undefined2)((ulong)*(undefined4 *)0x14 >> 0x10);
  iVar2 = (int)*(undefined4 *)0x14;
  *(int *)0x1e = *(int *)0x2 + *(int *)(iVar2 + 10);
  *(int *)0x20 = *(int *)0x0 + *(int *)(iVar2 + 0xc);
  *(undefined2 *)0x22 = *(undefined2 *)(iVar2 + 0x14);
  *(undefined2 *)0x24 = *(undefined2 *)(iVar2 + 0x12);
  uVar1 = DEHK06_17_FEB_84_0261
                    (0x26,unaff_DS,0x1e,unaff_DS,(int)*(undefined4 *)0x10,
                     (int)((ulong)*(undefined4 *)0x10 >> 0x10));
  uVar3 = 0xff;
  if (0x7fff < uVar1) {
    uVar3 = 0;
  }
  return uVar3;
}


// ---- DEDISC_20_DEC_84_01ac @ 0025:01ac

void __stdcall16far DEDISC_20_DEC_84_01ac(undefined2 *param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  undefined2 *puVar2;
  undefined1 *puVar3;
  undefined1 *puVar4;
  undefined1 *puVar5;
  undefined2 uVar6;
  int iVar7;
  undefined1 *puVar8;
  undefined2 *puVar9;
  undefined2 *puVar10;
  undefined1 *puVar11;
  undefined2 uVar12;
  
  uVar6 = DAT_0025_0000;
  uVar12 = (undefined2)((ulong)param_2 >> 0x10);
  iVar7 = (int)param_2;
  UTARI2_0002(*(int *)(iVar7 + 1) + -0x21,iVar7,uVar12);
  *(int *)0x28 = iVar7;
  *(undefined2 *)0x2a = uVar12;
  UTARI2_0002(0xe,iVar7,uVar12);
  *(int *)0x2c = iVar7;
  *(undefined2 *)0x2e = uVar12;
  puVar5 = (undefined1 *)*(undefined4 *)0x28;
  puVar8 = (undefined1 *)puVar5;
  puVar11 = (undefined1 *)0x30;
  for (iVar7 = 0xe; iVar7 != 0; iVar7 = iVar7 + -1) {
    puVar3 = puVar11;
    puVar11 = puVar11 + 1;
    puVar1 = puVar8;
    puVar8 = puVar8 + 1;
    *puVar3 = *puVar1;
  }
  puVar5 = (undefined1 *)*(undefined4 *)0x2c;
  puVar8 = (undefined1 *)puVar5;
  puVar1 = (undefined1 *)*(undefined4 *)0x28;
  puVar11 = (undefined1 *)puVar1;
  for (iVar7 = 0xe; iVar7 != 0; iVar7 = iVar7 + -1) {
    puVar4 = puVar11;
    puVar11 = puVar11 + 1;
    puVar3 = puVar8;
    puVar8 = puVar8 + 1;
    *puVar4 = *puVar3;
  }
  puVar8 = (undefined1 *)0x30;
  puVar5 = (undefined1 *)*(undefined4 *)0x2c;
  puVar11 = (undefined1 *)puVar5;
  for (iVar7 = 0xe; iVar7 != 0; iVar7 = iVar7 + -1) {
    puVar3 = puVar11;
    puVar11 = puVar11 + 1;
    puVar1 = puVar8;
    puVar8 = puVar8 + 1;
    *puVar3 = *puVar1;
  }
  *(int *)*(undefined4 *)0x2c = -*(int *)*(undefined4 *)0x28;
  *(int *)((int)*(undefined4 *)0x2c + 2) = -*(int *)((int)*(undefined4 *)0x28 + 2);
  *(undefined2 *)*(undefined4 *)0x28 = 0;
  *(undefined2 *)((int)*(undefined4 *)0x28 + 2) = 0;
  uVar12 = (undefined2)((ulong)param_1 >> 0x10);
  puVar9 = (undefined2 *)param_1;
  puVar8 = (undefined1 *)0x3e;
  puVar10 = puVar9;
  for (iVar7 = 0xe; iVar7 != 0; iVar7 = iVar7 + -1) {
    puVar5 = puVar8;
    puVar8 = puVar8 + 1;
    puVar2 = puVar10;
    puVar10 = (undefined2 *)((int)puVar10 + 1);
    *puVar5 = *(undefined1 *)puVar2;
  }
  *param_1 = *(undefined2 *)0x45;
  puVar9[1] = *(undefined2 *)0x47;
  *(undefined1 *)(puVar9 + 2) = *(undefined1 *)0x49;
  *(undefined2 *)((int)puVar9 + 5) = *(undefined2 *)0x4a;
  *(undefined2 *)((int)puVar9 + 7) = *(undefined2 *)0x3e;
  *(undefined2 *)((int)puVar9 + 9) = *(undefined2 *)0x40;
  *(undefined1 *)((int)puVar9 + 0xb) = *(undefined1 *)0x42;
  puVar9[6] = *(undefined2 *)0x43;
  return;
}


// ---- FUN_0025_02b8 @ 0025:02b8

int FUN_0025_02b8(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
                 undefined4 param_5)

{
  int iVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 unaff_DS;
  
  uVar6 = (undefined2)((ulong)param_4 >> 0x10);
  iVar2 = (int)param_4;
  DEWR08_20_JUL_83_0002();
  uVar7 = (undefined2)((ulong)param_3 >> 0x10);
  iVar3 = (int)param_3;
  DEWR08_20_JUL_83_0002(0x1dc,0x52);
  if ((*(int *)(iVar3 + 10) == *(int *)0x4e) && (*(int *)(iVar3 + 0xc) == *(int *)0x50)) {
    return 2;
  }
  uVar4 = (undefined2)param_5;
  uVar8 = (undefined2)((ulong)param_5 >> 0x10);
  uVar5 = (undefined2)param_2;
  uVar9 = (undefined2)((ulong)param_2 >> 0x10);
  if ((*(int *)(iVar2 + 10) == *(int *)0x52) && (*(int *)(iVar2 + 0xc) == *(int *)0x54)) {
    iVar1 = DELECT_09_MAY_84_0179(0x4e,unaff_DS,iVar2,uVar6,uVar4,uVar8);
    *(int *)0x4c = iVar1;
    if (-1 < iVar1) {
      DEDISC_20_DEC_84_01ac(uVar5,uVar9,iVar2,uVar6);
LAB_0025_038e:
      iVar2 = DELECT_09_MAY_84_0179(0x52,unaff_DS,iVar3,uVar7,uVar4,uVar8);
      *(int *)0x4c = iVar2;
      if (iVar2 < 0) {
        return iVar2;
      }
      uVar9 = (undefined2)((ulong)param_1 >> 0x10);
      uVar5 = (undefined2)param_1;
      iVar2 = iVar3;
      uVar6 = uVar7;
      goto LAB_0025_03b2;
    }
  }
  else {
    if ((*(int *)(iVar2 + 10) != *(int *)(iVar3 + 10)) ||
       (*(int *)(iVar2 + 0xc) != *(int *)(iVar3 + 0xc))) {
      if ((*(int *)0x4e != *(int *)0x52) || (*(int *)0x50 != *(int *)0x54)) {
        return -0x126;
      }
      goto LAB_0025_038e;
    }
    iVar1 = DELECT_09_MAY_84_0179(0x4e,unaff_DS,iVar2,uVar6,uVar4,uVar8);
    *(int *)0x4c = iVar1;
  }
  if (iVar1 < 0) {
    return iVar1;
  }
LAB_0025_03b2:
  DEDISC_20_DEC_84_01ac(uVar5,uVar9,iVar2,uVar6);
  return 2;
}


// ---- FUN_0025_03c5 @ 0025:03c5

int FUN_0025_03c5(undefined1 *param_1,undefined4 param_2,int param_3,int param_4,undefined4 param_5,
                 undefined4 param_6)

{
  undefined4 uVar1;
  char cVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_DS;
  
  *(undefined2 *)0x66 = 0;
  *(undefined2 *)0x68 = 0;
  *(undefined2 *)0x6c = 0;
  *(undefined2 *)0x5e = 0;
  *(undefined2 *)0x60 = 0;
  *(undefined2 *)0x62 = 0;
  *(undefined2 *)0x64 = 0;
  while ((*(int *)0x60 == 0 && *(int *)0x5e == 0 || (*(int *)0x64 == 0 && *(int *)0x62 == 0))) {
    uVar5 = (undefined2)((ulong)*(undefined4 *)0x66 >> 0x10);
    uVar4 = (undefined2)*(undefined4 *)0x66;
    DEFI07_31_OCT_83_0002(0xff,1,uVar4,uVar5,(int)param_5,(int)((ulong)param_5 >> 0x10));
    *(undefined2 *)0x66 = uVar4;
    *(undefined2 *)0x68 = uVar5;
    if (param_4 == *(int *)0x6c) {
      *(undefined2 *)0x5e = uVar4;
      *(undefined2 *)0x60 = uVar5;
    }
    if (param_3 == *(int *)0x6c) {
      uVar1 = *(undefined4 *)0x66;
      *(undefined2 *)0x62 = (int)uVar1;
      *(undefined2 *)0x64 = (int)((ulong)uVar1 >> 0x10);
    }
    *(int *)0x6c = *(int *)0x6c + 1;
  }
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  iVar3 = FUN_0025_02b8((int)param_2 + param_3 * 0xe,uVar4,(int)param_2 + param_4 * 0xe,uVar4,
                        (int)*(undefined4 *)0x62,(int)((ulong)*(undefined4 *)0x62 >> 0x10),
                        (int)*(undefined4 *)0x5e,(int)((ulong)*(undefined4 *)0x5e >> 0x10),
                        (int)param_6,(int)((ulong)param_6 >> 0x10));
  *(int *)0x6a = iVar3;
  if (-1 < iVar3) {
    uVar5 = (undefined2)((ulong)*(undefined4 *)0x62 >> 0x10);
    uVar4 = (undefined2)*(undefined4 *)0x62;
    UTARI2_0002(0x19,uVar4,uVar5);
    *(undefined2 *)0x5a = uVar4;
    *(undefined2 *)0x5c = uVar5;
    *(int *)0x6e = *(int *)((int)*(undefined4 *)0x62 + 10) + 1;
    cVar2 = DEWR03_20_JUL_83_0002
                      (0x6e,unaff_DS,(int)*(undefined4 *)0x5e,
                       (int)((ulong)*(undefined4 *)0x5e >> 0x10));
    if (cVar2 == *(char *)*(undefined4 *)0x5a) {
      *param_1 = 0;
    }
    else {
      *param_1 = 0xff;
    }
    iVar3 = 2;
  }
  return iVar3;
}


// ---- FUN_0025_04d1 @ 0025:04d1

void FUN_0025_04d1(byte param_1,int param_2,int param_3,undefined1 *param_4,uint param_5,
                  undefined4 param_6)

{
  int *piVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  undefined1 *puVar4;
  undefined4 uVar5;
  undefined2 *puVar6;
  undefined1 uVar7;
  int iVar8;
  undefined1 *puVar9;
  undefined2 *puVar10;
  int *piVar11;
  undefined1 *puVar12;
  undefined1 *puVar13;
  undefined2 uVar14;
  undefined2 uVar15;
  undefined2 unaff_DS;
  
  *(undefined2 *)0x8c = 0;
  *(undefined2 *)0x82 = (int)param_6;
  *(undefined2 *)0x84 = (int)((ulong)param_6 >> 0x10);
  *(undefined2 *)0x72 = 0;
  *(undefined2 *)0x74 = 0;
  *(undefined2 *)0x76 = 0;
  *(undefined2 *)0x78 = 0;
  while ((*(uint *)0x8c < param_5 &&
         ((*(int *)0x74 == 0 && *(int *)0x72 == 0 || (*(int *)0x78 == 0 && *(int *)0x76 == 0))))) {
    if (param_3 == *(int *)0x8c) {
      uVar5 = *(undefined4 *)0x82;
      *(undefined2 *)0x72 = (int)uVar5;
      *(undefined2 *)0x74 = (int)((ulong)uVar5 >> 0x10);
    }
    if (param_2 == *(int *)0x8c) {
      uVar5 = *(undefined4 *)0x82;
      *(undefined2 *)0x76 = (int)uVar5;
      *(undefined2 *)0x78 = (int)((ulong)uVar5 >> 0x10);
    }
    uVar14 = (undefined2)((ulong)*(undefined4 *)0x82 >> 0x10);
    iVar8 = (int)*(undefined4 *)0x82;
    UTARI2_0002(*(undefined2 *)(iVar8 + 1),iVar8,uVar14);
    *(int *)0x82 = iVar8;
    *(undefined2 *)0x84 = uVar14;
    *(int *)0x8c = *(int *)0x8c + 1;
  }
  uVar14 = (undefined2)((ulong)*(undefined4 *)0x72 >> 0x10);
  puVar12 = (undefined1 *)(undefined1 *)*(undefined4 *)0x72;
  uVar15 = (undefined2)((ulong)param_4 >> 0x10);
  puVar13 = (undefined1 *)param_4;
  puVar9 = puVar13;
  for (iVar8 = *(int *)(puVar12 + 1); iVar8 != 0; iVar8 = iVar8 + -1) {
    puVar3 = puVar9;
    puVar9 = puVar9 + 1;
    puVar2 = puVar12;
    puVar12 = puVar12 + 1;
    *puVar3 = *puVar2;
  }
  *(int *)0x86 = *(int *)((int)*(undefined4 *)0x72 + 0x16) + -9;
  uVar14 = (undefined2)((ulong)*(undefined4 *)0x76 >> 0x10);
  iVar8 = (int)*(undefined4 *)0x76;
  *(int *)0x88 = *(int *)(iVar8 + 0x16) + -9;
  UTARI2_0002(0x19,iVar8,uVar14);
  *(int *)0x7e = iVar8;
  *(undefined2 *)0x80 = uVar14;
  uVar7 = 0;
  puVar12 = puVar13;
  UTARI2_0002(*(int *)0x86 + 0x15,puVar13,uVar15);
  *(undefined2 *)0x7a = puVar12;
  *(undefined2 *)0x7c = uVar15;
  if (((CONCAT11(uVar7,param_1) >> 1 | CONCAT11(uVar7,param_1) << 8) & 0x100) == 0) {
    *(int *)0x8a = *(int *)(puVar12 + 1) + *(int *)((int)*(undefined4 *)0x7e + 1) + -1;
    *(undefined1 *)0x1c1 = *(undefined1 *)((int)*(undefined4 *)0x7a + 3);
    *(int *)0x86 = *(int *)0x86 + -4;
  }
  uVar14 = (undefined2)((ulong)*(undefined4 *)0x76 >> 0x10);
  puVar9 = (undefined1 *)(undefined1 *)*(undefined4 *)0x76;
  UTARI2_0002(0x19,puVar9,uVar14);
  puVar12 = puVar9;
  UTARI2_0002(*(int *)0x86 + 0x19,puVar13,uVar15);
  for (iVar8 = *(int *)((int)*(undefined4 *)0x76 + 1) + -0x19; iVar8 != 0; iVar8 = iVar8 + -1) {
    puVar3 = puVar9;
    puVar9 = puVar9 + 1;
    puVar2 = puVar12;
    puVar12 = puVar12 + 1;
    *puVar3 = *puVar2;
  }
  if ((param_1 & 1) == 0) {
    *(undefined1 *)((int)*(undefined4 *)0x7a + 3) = *(undefined1 *)0x1c1;
    *(undefined2 *)((int)*(undefined4 *)0x7a + 1) = *(undefined2 *)0x8a;
  }
  else {
    piVar1 = (int *)((int)*(undefined4 *)0x7a + 1);
    *piVar1 = *piVar1 + -1;
    puVar6 = (undefined2 *)*(undefined4 *)0x7a;
    uVar14 = (undefined2)((ulong)puVar6 >> 0x10);
    puVar10 = (undefined2 *)puVar6;
    *(undefined1 *)0x1c2 = *(undefined1 *)puVar6;
    UTARI2_0002(4,puVar10,uVar14);
    *(undefined2 *)0x7a = puVar10;
    *(undefined2 *)0x7c = uVar14;
    uVar7 = DEWR10_20_JAN_84_0002(0x1e2,*puVar10,*(undefined2 *)0x1c2);
    *(undefined1 *)((int)*(undefined4 *)0x7a + 3) = uVar7;
  }
  puVar12 = puVar13;
  UTARI2_0002(*(int *)0x86 + *(int *)0x88 + 0x1a,puVar13,uVar15);
  *(undefined2 *)0x82 = puVar12;
  *(undefined2 *)0x84 = uVar15;
  uVar14 = (undefined2)((ulong)*(undefined4 *)0x72 >> 0x10);
  puVar12 = (undefined1 *)(undefined1 *)*(undefined4 *)0x72;
  UTARI2_0002(*(int *)(puVar12 + 1) + -0x21,puVar12,uVar14);
  puVar2 = (undefined1 *)*(undefined4 *)0x82;
  puVar9 = (undefined1 *)puVar2;
  for (iVar8 = 0xe; iVar8 != 0; iVar8 = iVar8 + -1) {
    puVar4 = puVar9;
    puVar9 = puVar9 + 1;
    puVar3 = puVar12;
    puVar12 = puVar12 + 1;
    *puVar4 = *puVar3;
  }
  uVar14 = (undefined2)((ulong)*(undefined4 *)0x82 >> 0x10);
  piVar11 = (int *)(int *)*(undefined4 *)0x82;
  UTARI2_0002(0xe,piVar11,uVar14);
  *(undefined2 *)0x82 = piVar11;
  *(undefined2 *)0x84 = uVar14;
  *(int *)*(undefined4 *)0x82 =
       (*(int *)((int)*(undefined4 *)0x76 + 10) + *piVar11) -
       *(int *)((int)*(undefined4 *)0x72 + 10);
  *(int *)((int)*(undefined4 *)0x82 + 2) =
       (*(int *)((int)*(undefined4 *)0x76 + 0xc) + *(int *)((int)*(undefined4 *)0x82 + 2)) -
       *(int *)((int)*(undefined4 *)0x72 + 0xc);
  *(undefined2 *)0x72 = puVar13;
  *(undefined2 *)0x74 = uVar15;
  *(int *)((int)*(undefined4 *)0x72 + 1) = *(int *)0x86 + *(int *)((int)*(undefined4 *)0x76 + 1);
  *(int *)((int)*(undefined4 *)0x72 + 0x16) =
       *(int *)0x86 + *(int *)((int)*(undefined4 *)0x76 + 0x16);
  *(int *)((int)*(undefined4 *)0x72 + 0xf) = *(int *)0x86 + *(int *)((int)*(undefined4 *)0x76 + 0xf)
  ;
  UTARI2_0002(*(undefined2 *)((int)*(undefined4 *)0x72 + 1),puVar13,uVar15);
  return;
}


// ---- FUN_0025_076f @ 0025:076f

void FUN_0025_076f(int param_1,int param_2,int param_3,undefined1 *param_4,undefined1 *param_5)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  int iVar3;
  undefined1 *puVar4;
  undefined1 *puVar5;
  undefined1 *puVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 unaff_DS;
  
  *(undefined2 *)0x90 = 0;
  while( true ) {
    uVar7 = (undefined2)((ulong)param_5 >> 0x10);
    puVar4 = (undefined1 *)param_5;
    if (puVar4[3] != '\x01') break;
    iVar3 = *(int *)0x90;
    if (((param_3 != iVar3) && (param_2 != iVar3)) && (param_1 != iVar3)) {
      uVar8 = (undefined2)((ulong)param_4 >> 0x10);
      puVar5 = puVar4;
      puVar6 = (undefined1 *)param_4;
      for (iVar3 = *(int *)(puVar4 + 1); iVar3 != 0; iVar3 = iVar3 + -1) {
        puVar2 = puVar6;
        puVar6 = puVar6 + 1;
        puVar1 = puVar5;
        puVar5 = puVar5 + 1;
        *puVar2 = *puVar1;
      }
      puVar5 = puVar4;
      UTARI2_0002(*(undefined2 *)(puVar4 + 1),(undefined1 *)param_4,uVar8);
      param_4 = (undefined1 *)CONCAT22(uVar7,puVar5);
    }
    UTARI2_0002(*(undefined2 *)(puVar4 + 1),puVar4,uVar7);
    param_5 = (undefined1 *)CONCAT22(uVar7,puVar4);
    *(int *)0x90 = *(int *)0x90 + 1;
  }
  return;
}


// ---- DEDISC_20_DEC_84_07e1 @ 0025:07e1

void __stdcall16far DEDISC_20_DEC_84_07e1(int param_1,int param_2,uint param_3,undefined4 param_4)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  
  uVar1 = DAT_0025_0000;
  *(undefined2 *)0x92 = 0;
  while (*(uint *)0x92 < param_3) {
    *(undefined2 *)0x94 = 0;
    while (*(uint *)0x94 < 4) {
      iVar2 = *(int *)0x92 * 8 + *(int *)0x94 * 2;
      uVar3 = (undefined2)((ulong)param_4 >> 0x10);
      if (param_2 + 1 == *(int *)((int)param_4 + iVar2)) {
        *(uint *)((int)param_4 + iVar2) = param_1 + 1U | 0x8000;
      }
      *(int *)0x94 = *(int *)0x94 + 1;
    }
    *(int *)0x92 = *(int *)0x92 + 1;
  }
  return;
}


// ---- FUN_0025_084f @ 0025:084f

void FUN_0025_084f(int param_1,undefined4 param_2)

{
  uint uVar1;
  int iVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  if (((*(char *)(iVar2 + 4) == '\x03') && (uVar1 = *(uint *)(iVar2 + 2), param_1 + 1U <= uVar1)) &&
     ((uVar1 & 0x8000) == 0)) {
    *(uint *)(iVar2 + 2) = uVar1 - 1 | 0x8000;
  }
  if (((*(char *)(iVar2 + 0xb) == '\x03') && (uVar1 = *(uint *)(iVar2 + 9), param_1 + 1U <= uVar1))
     && ((uVar1 & 0x8000) == 0)) {
    *(uint *)(iVar2 + 9) = uVar1 - 1 | 0x8000;
  }
  return;
}


// ---- DEDISC_20_DEC_84_089e @ 0025:089e

undefined2 __stdcall16far DEDISC_20_DEC_84_089e(int param_1,undefined4 param_2)

{
  undefined2 uVar1;
  int iVar2;
  undefined1 uVar4;
  int iVar3;
  int iVar5;
  int iVar6;
  int iVar7;
  
  uVar1 = DAT_0025_0000;
  if (param_2._2_2_ == 0 && (int)param_2 == 0) {
    uVar1 = 0;
  }
  else {
    *(undefined2 *)0x9a = 0;
    iVar2 = 0;
    iVar3 = (int)param_2;
    iVar5 = param_2._2_2_;
    iVar6 = 0;
    iVar7 = 0;
    while( true ) {
      uVar4 = (undefined1)((uint)iVar2 >> 8);
      DEFI07_31_OCT_83_0002
                (CONCAT11(uVar4,0xff),CONCAT11(uVar4,7),iVar6,iVar7,(int)param_2,param_2._2_2_);
      *(int *)0x96 = iVar3;
      *(int *)0x98 = iVar5;
      iVar5 = (int)((ulong)*(undefined4 *)0x96 >> 0x10);
      iVar3 = (int)*(undefined4 *)0x96;
      if (iVar5 == 0 && iVar3 == 0) break;
      iVar2 = *(int *)(iVar3 + *(int *)(iVar3 + 0x12) * *(int *)(iVar3 + 0x14) * 2 + 0x16);
      if (iVar2 == param_1) {
        iVar2 = *(int *)(iVar3 + 1);
        *(int *)0x9a = *(int *)0x9a + iVar2;
      }
      iVar5 = (int)((ulong)*(undefined4 *)0x96 >> 0x10);
      iVar3 = (int)*(undefined4 *)0x96;
      iVar6 = iVar3;
      iVar7 = iVar5;
    }
    iVar2 = 0;
    iVar3 = (int)param_2;
    iVar5 = param_2._2_2_;
    iVar6 = 0;
    iVar7 = 0;
    while( true ) {
      uVar4 = (undefined1)((uint)iVar2 >> 8);
      DEFI07_31_OCT_83_0002
                (CONCAT11(uVar4,0xff),CONCAT11(uVar4,2),iVar6,iVar7,(int)param_2,param_2._2_2_);
      *(int *)0x96 = iVar3;
      *(int *)0x98 = iVar5;
      iVar5 = (int)((ulong)*(undefined4 *)0x96 >> 0x10);
      iVar3 = (int)*(undefined4 *)0x96;
      if (iVar5 == 0 && iVar3 == 0) break;
      iVar2 = *(int *)(iVar3 + *(int *)(iVar3 + 0x12) * *(int *)(iVar3 + 0x14) * 2 + 0x16);
      if (iVar2 == param_1) {
        iVar2 = *(int *)(iVar3 + 1);
        *(int *)0x9a = *(int *)0x9a + iVar2;
      }
      iVar5 = (int)((ulong)*(undefined4 *)0x96 >> 0x10);
      iVar3 = (int)*(undefined4 *)0x96;
      iVar6 = iVar3;
      iVar7 = iVar5;
    }
    iVar2 = 0;
    iVar3 = (int)param_2;
    iVar5 = param_2._2_2_;
    iVar6 = 0;
    iVar7 = 0;
    while( true ) {
      uVar4 = (undefined1)((uint)iVar2 >> 8);
      DEFI07_31_OCT_83_0002
                (CONCAT11(uVar4,0xff),CONCAT11(uVar4,3),iVar6,iVar7,(int)param_2,param_2._2_2_);
      *(int *)0x96 = iVar3;
      *(int *)0x98 = iVar5;
      iVar5 = (int)((ulong)*(undefined4 *)0x96 >> 0x10);
      iVar3 = (int)*(undefined4 *)0x96;
      if (iVar5 == 0 && iVar3 == 0) break;
      iVar2 = *(int *)(iVar3 + *(int *)(iVar3 + 0x12) * *(int *)(iVar3 + 0x14) * 2 + 0x16);
      if (iVar2 == param_1) {
        iVar2 = *(int *)(iVar3 + 1);
        *(int *)0x9a = *(int *)0x9a + iVar2;
      }
      iVar5 = (int)((ulong)*(undefined4 *)0x96 >> 0x10);
      iVar3 = (int)*(undefined4 *)0x96;
      iVar6 = iVar3;
      iVar7 = iVar5;
    }
    uVar1 = *(undefined2 *)0x9a;
  }
  return uVar1;
}


// ---- DEDISC_20_DEC_84_09c2 @ 0025:09c2

void __stdcall16far
DEDISC_20_DEC_84_09c2(uint param_1,int param_2,undefined4 param_3,undefined4 param_4)

{
  undefined2 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  int iVar8;
  
  uVar1 = DAT_0025_0000;
  uVar7 = (undefined2)((ulong)param_3 >> 0x10);
  *(undefined2 *)0x9c = (int)param_3;
  while( true ) {
    *(undefined2 *)0x9e = uVar7;
    iVar8 = (int)((ulong)*(undefined4 *)0x9c >> 0x10);
    iVar2 = (int)*(undefined4 *)0x9c;
    if (iVar8 == 0 && iVar2 == 0) break;
    iVar3 = *(int *)(iVar2 + 0x14) * *(int *)(iVar2 + 0x12) * 2;
    iVar4 = iVar3;
    if (*(int *)(iVar2 + iVar3 + 0x16) == param_2) {
      iVar4 = *(int *)(iVar2 + 0x12) * *(int *)(iVar2 + 0x14);
      *(uint *)(iVar2 + iVar3 + 0x16) = param_1 | 0x8000;
    }
    uVar7 = (undefined2)((ulong)*(undefined4 *)0x9c >> 0x10);
    uVar6 = (undefined2)*(undefined4 *)0x9c;
    uVar5 = CONCAT11((char)((uint)iVar4 >> 8),0xff);
    DEFI07_31_OCT_83_0002(uVar5,uVar5,uVar6,uVar7,(int)param_4,(int)((ulong)param_4 >> 0x10));
    *(undefined2 *)0x9c = uVar6;
  }
  return;
}


// ---- DEDISC_20_DEC_84_0a29 @ 0025:0a29

void __stdcall16far
DEDISC_20_DEC_84_0a29
          (int param_1,undefined1 *param_2,undefined1 *param_3,undefined2 param_4,undefined2 param_5
          ,undefined4 param_6)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  char cVar3;
  undefined1 *puVar4;
  int iVar5;
  undefined1 *puVar6;
  undefined1 *puVar7;
  int iVar8;
  undefined2 uVar9;
  
  while( true ) {
    iVar8 = (int)((ulong)param_3 >> 0x10);
    puVar4 = (undefined1 *)param_3;
    if (iVar8 == 0 && puVar4 == (undefined1 *)0x0) break;
    cVar3 = puVar4[3];
    if (((cVar3 == '\x03') || (cVar3 == '\a')) || (cVar3 == '\x02')) {
      if (*(int *)(puVar4 + *(int *)(puVar4 + 0x12) * *(int *)(puVar4 + 0x14) * 2 + 0x16) != param_1
         ) {
        uVar9 = (undefined2)((ulong)param_2 >> 0x10);
        puVar6 = puVar4;
        puVar7 = (undefined1 *)param_2;
        for (iVar5 = *(int *)(puVar4 + 1); iVar5 != 0; iVar5 = iVar5 + -1) {
          puVar2 = puVar7;
          puVar7 = puVar7 + 1;
          puVar1 = puVar6;
          puVar6 = puVar6 + 1;
          *puVar2 = *puVar1;
        }
        puVar6 = puVar4;
        UTARI2_0002(*(undefined2 *)(puVar4 + 1),(undefined1 *)param_2,uVar9);
        param_2 = (undefined1 *)CONCAT22(iVar8,puVar6);
      }
    }
    DEFI07_31_OCT_83_0002(0xff,0xff,puVar4,iVar8,(int)param_6,(int)((ulong)param_6 >> 0x10));
    param_3 = (undefined1 *)CONCAT22(iVar8,puVar4);
  }
  return;
}


// ---- DEDISC_20_DEC_84_0ab2 @ 0025:0ab2

undefined2 __stdcall16far DEDISC_20_DEC_84_0ab2(undefined4 param_1,undefined4 param_2)

{
  undefined4 uVar1;
  undefined2 uVar2;
  uint uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  int iVar8;
  undefined2 uVar9;
  bool bVar10;
  
  uVar2 = DAT_0025_0000;
  *(undefined2 *)0xa0 = 0;
  uVar7 = (undefined2)((ulong)param_2 >> 0x10);
  uVar5 = (undefined2)param_2;
  uVar4 = uVar5;
  DEFI07_31_OCT_83_0002(0xff,0xff,0,0,uVar5,uVar7);
  *(undefined2 *)0xa2 = uVar4;
  *(undefined2 *)0xa4 = uVar7;
  while( true ) {
    uVar1 = *(undefined4 *)0xa2;
    iVar8 = (int)((ulong)uVar1 >> 0x10);
    if (iVar8 == 0 && (uint)uVar1 == 0) {
      return 0xfe9c;
    }
    uVar3 = (uint)param_1;
    bVar10 = false;
    if ((int)((ulong)param_1 >> 0x10) + (uVar3 >> 4) == iVar8 + ((uint)uVar1 >> 4)) {
      uVar3 = uVar3 & 0xff0f;
      bVar10 = (byte)uVar3 == ((byte)uVar1 & 0xf);
    }
    if (bVar10) break;
    uVar9 = (undefined2)((ulong)*(undefined4 *)0xa2 >> 0x10);
    uVar6 = (undefined2)*(undefined4 *)0xa2;
    uVar4 = CONCAT11((char)(uVar3 >> 8),0xff);
    DEFI07_31_OCT_83_0002(uVar4,uVar4,uVar6,uVar9,uVar5,uVar7);
    *(undefined2 *)0xa2 = uVar6;
    *(undefined2 *)0xa4 = uVar9;
    *(int *)0xa0 = *(int *)0xa0 + 1;
  }
  return *(undefined2 *)0xa0;
}


// ---- FUN_0025_0b3b @ 0025:0b3b

void FUN_0025_0b3b(undefined4 param_1,undefined4 param_2,uint param_3,undefined4 param_4,
                  uint param_5,undefined4 param_6)

{
  uint *puVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 unaff_DS;
  
  *(undefined2 *)0xa6 = 0;
  while (*(uint *)0xa6 < param_5) {
    *(undefined2 *)0xaa = 0;
    while (*(uint *)0xaa < 4) {
      puVar1 = (uint *)((int)param_6 + *(int *)0xa6 * 8 + *(int *)0xaa * 2);
      *puVar1 = *puVar1 & 0x7fff;
      *(int *)0xaa = *(int *)0xaa + 1;
    }
    *(int *)0xa6 = *(int *)0xa6 + 1;
  }
  *(undefined2 *)0xa6 = 0;
  while (*(uint *)0xa6 < param_3) {
    iVar2 = *(uint *)0xa6 * 0xe;
    uVar5 = (undefined2)((ulong)param_4 >> 0x10);
    iVar4 = (int)param_4;
    if (*(char *)(iVar4 + iVar2 + 4) == '\x03') {
      puVar1 = (uint *)(iVar4 + iVar2 + 2);
      *puVar1 = *puVar1 & 0x7fff;
    }
    if (*(char *)(iVar4 + *(int *)0xa6 * 0xe + 0xb) == '\x03') {
      puVar1 = (uint *)(iVar4 + *(int *)0xa6 * 0xe + 9);
      *puVar1 = *puVar1 & 0x7fff;
    }
    *(int *)0xa6 = *(int *)0xa6 + 1;
  }
  while( true ) {
    iVar4 = (int)((ulong)param_1 >> 0x10);
    iVar2 = (int)param_1;
    if (iVar4 == 0 && iVar2 == 0) break;
    iVar3 = *(int *)(iVar2 + 0x14) * *(int *)(iVar2 + 0x12);
    *(int *)0xa8 = iVar3;
    iVar3 = iVar3 * 2;
    if (*(int *)(iVar2 + iVar3 + 0x16) != -1) {
      puVar1 = (uint *)(iVar2 + iVar3 + 0x16);
      *puVar1 = *puVar1 & 0x7fff;
    }
    uVar5 = CONCAT11((char)((uint)iVar3 >> 8),0xff);
    DEFI07_31_OCT_83_0002(uVar5,uVar5,iVar2,iVar4,(int)param_2,(int)((ulong)param_2 >> 0x10));
    param_1 = CONCAT22(iVar4,iVar2);
  }
  return;
}


// ---- FUN_0025_0c0c @ 0025:0c0c

void FUN_0025_0c0c(uint param_1,uint param_2,uint param_3,undefined1 *param_4,undefined1 *param_5,
                  undefined4 param_6,undefined4 param_7)

{
  int *piVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  undefined1 *puVar6;
  undefined1 *puVar7;
  uint uVar8;
  undefined2 uVar9;
  int iVar10;
  undefined1 *puVar11;
  undefined1 *puVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  undefined2 uVar15;
  undefined2 unaff_DS;
  bool bVar16;
  
  *(undefined2 *)0xcc = 0;
  uVar13 = (undefined2)((ulong)param_4 >> 0x10);
  puVar6 = (undefined1 *)param_4;
  *(undefined2 *)0xac = puVar6;
  *(undefined2 *)0xae = uVar13;
  uVar14 = (undefined2)((ulong)param_5 >> 0x10);
  puVar7 = (undefined1 *)param_5;
  *(undefined2 *)0xb0 = puVar7;
  *(undefined2 *)0xb2 = uVar14;
  uVar15 = (undefined2)((ulong)*(undefined4 *)0xac >> 0x10);
  uVar9 = (undefined2)*(undefined4 *)0xac;
  UTARI2_0002(0x12,uVar9,uVar15);
  *(undefined2 *)0xbc = uVar9;
  *(undefined2 *)0xbe = uVar15;
  uVar15 = (undefined2)((ulong)*(undefined4 *)0xb0 >> 0x10);
  uVar9 = (undefined2)*(undefined4 *)0xb0;
  UTARI2_0002(0x12,uVar9,uVar15);
  *(undefined2 *)0xc0 = uVar9;
  *(undefined2 *)0xc2 = uVar15;
  uVar9 = (undefined2)((ulong)*(undefined4 *)0xb0 >> 0x10);
  iVar10 = (int)*(undefined4 *)0xb0;
  UTARI2_0002((*(int *)(iVar10 + 0x10) + -2) * 0xe,(int)*(undefined4 *)0xbc,
              (int)((ulong)*(undefined4 *)0xbc >> 0x10));
  *(int *)0xb4 = iVar10;
  *(undefined2 *)0xb6 = uVar9;
  uVar9 = (undefined2)((ulong)*(undefined4 *)0xb0 >> 0x10);
  iVar10 = (int)*(undefined4 *)0xb0;
  UTARI2_0002(*(int *)(iVar10 + 0x10) * 0xe,(int)*(undefined4 *)0xc0,
              (int)((ulong)*(undefined4 *)0xc0 >> 0x10));
  *(int *)0xb8 = iVar10;
  *(undefined2 *)0xba = uVar9;
  puVar11 = puVar7;
  puVar12 = puVar6;
  for (iVar10 = 0x12; iVar10 != 0; iVar10 = iVar10 + -1) {
    puVar3 = puVar12;
    puVar12 = puVar12 + 1;
    puVar2 = puVar11;
    puVar11 = puVar11 + 1;
    *puVar3 = *puVar2;
  }
  piVar1 = (int *)((int)*(undefined4 *)0xac + 0x10);
  *piVar1 = *piVar1 + -2;
  piVar1 = (int *)((int)*(undefined4 *)0xac + 0xe);
  *piVar1 = *piVar1 + -1;
  UTARI2_0002(0x12,puVar7,uVar14);
  UTARI2_0002(0x12,puVar6,uVar13);
  *(int *)((int)*(undefined4 *)0xac + 1) = *(int *)((int)*(undefined4 *)0xb0 + 1) + -0x24;
  *(undefined2 *)*(undefined4 *)0xbc = *(undefined2 *)((int)*(undefined4 *)0xc0 + param_2 * 0xe);
  *(undefined2 *)((int)*(undefined4 *)0xbc + 2) =
       *(undefined2 *)((int)*(undefined4 *)0xc0 + param_2 * 0xe + 2);
  *(undefined1 *)((int)*(undefined4 *)0xbc + 4) =
       *(undefined1 *)((int)*(undefined4 *)0xc0 + param_2 * 0xe + 4);
  *(undefined2 *)((int)*(undefined4 *)0xbc + 5) =
       *(undefined2 *)((int)*(undefined4 *)0xc0 + param_2 * 0xe + 5);
  *(undefined2 *)((int)*(undefined4 *)0xbc + 7) =
       *(undefined2 *)((int)*(undefined4 *)0xc0 + param_1 * 0xe + 7);
  *(undefined2 *)((int)*(undefined4 *)0xbc + 9) =
       *(undefined2 *)((int)*(undefined4 *)0xc0 + param_1 * 0xe + 9);
  *(undefined1 *)((int)*(undefined4 *)0xbc + 0xb) =
       *(undefined1 *)((int)*(undefined4 *)0xc0 + param_1 * 0xe + 0xb);
  *(undefined2 *)((int)*(undefined4 *)0xbc + 0xc) =
       *(undefined2 *)((int)*(undefined4 *)0xc0 + param_1 * 0xe + 0xc);
  *(undefined2 *)0xcc = 0;
  *(undefined2 *)0xd0 = 0;
  uVar9 = (undefined2)((ulong)*(undefined4 *)0xc0 >> 0x10);
  iVar10 = (int)*(undefined4 *)0xc0;
  if (*(char *)(iVar10 + param_3 * 0xe + 4) == '\x03') {
    iVar10 = *(int *)(iVar10 + param_3 * 0xe + 2);
  }
  else {
    iVar10 = *(int *)((int)*(undefined4 *)0xc0 + param_3 * 0xe + 9);
  }
  *(int *)0xce = iVar10 + -1;
  while (uVar8 = *(int *)0xcc + *(int *)0xd0, uVar8 < *(uint *)((int)*(undefined4 *)0xb0 + 0xe)) {
    if (uVar8 == *(uint *)0xce) {
      *(undefined2 *)0xd0 = 1;
    }
    else {
      uVar4 = *(undefined4 *)0xb8;
      puVar11 = (undefined1 *)((int)uVar4 + uVar8 * 8);
      uVar5 = *(undefined4 *)0xb4;
      puVar12 = (undefined1 *)((int)uVar5 + *(int *)0xcc * 8);
      for (iVar10 = 8; iVar10 != 0; iVar10 = iVar10 + -1) {
        puVar3 = puVar12;
        puVar12 = puVar12 + 1;
        puVar2 = puVar11;
        puVar11 = puVar11 + 1;
        *puVar3 = *puVar2;
      }
      *(int *)0xcc = *(int *)0xcc + 1;
    }
  }
  uVar9 = (undefined2)((ulong)*(undefined4 *)0xb0 >> 0x10);
  iVar10 = (int)*(undefined4 *)0xb0;
  UTARI2_0002(*(undefined2 *)(iVar10 + 1),iVar10,uVar9);
  *(int *)0xc4 = iVar10;
  *(undefined2 *)0xc6 = uVar9;
  uVar9 = (undefined2)((ulong)*(undefined4 *)0xac >> 0x10);
  iVar10 = (int)*(undefined4 *)0xac;
  UTARI2_0002(*(undefined2 *)(iVar10 + 1),iVar10,uVar9);
  *(int *)0xc8 = iVar10;
  *(undefined2 *)0xca = uVar9;
  uVar13 = (undefined2)((ulong)param_6 >> 0x10);
  uVar9 = (undefined2)param_6;
  DEDISC_20_DEC_84_0a29
            (param_3,(int)*(undefined4 *)0xc8,(int)((ulong)*(undefined4 *)0xc8 >> 0x10),
             (int)*(undefined4 *)0xc4,(int)((ulong)*(undefined4 *)0xc4 >> 0x10),uVar9,uVar13,
             (int)param_7,(int)((ulong)param_7 >> 0x10));
  DEDISC_20_DEC_84_07e1
            (0,param_2,*(undefined2 *)((int)*(undefined4 *)0xac + 0xe),(int)*(undefined4 *)0xb4,
             (int)((ulong)*(undefined4 *)0xb4 >> 0x10));
  DEDISC_20_DEC_84_07e1
            (0,param_1,*(undefined2 *)((int)*(undefined4 *)0xac + 0xe),(int)*(undefined4 *)0xb4,
             (int)((ulong)*(undefined4 *)0xb4 >> 0x10));
  FUN_0025_084f(*(undefined2 *)0xce,(int)*(undefined4 *)0xbc,
                (int)((ulong)*(undefined4 *)0xbc >> 0x10));
  DEDISC_20_DEC_84_09c2
            (0,param_2,(int)*(undefined4 *)0xc8,(int)((ulong)*(undefined4 *)0xc8 >> 0x10),uVar9,
             uVar13);
  DEDISC_20_DEC_84_09c2
            (0,param_1,(int)*(undefined4 *)0xc8,(int)((ulong)*(undefined4 *)0xc8 >> 0x10),uVar9,
             uVar13);
  *(undefined2 *)0xcc = 0;
  *(undefined2 *)0xd0 = 0;
  while (uVar8 = *(int *)0xcc + *(int *)0xd0, uVar8 < *(uint *)((int)*(undefined4 *)0xb0 + 0x10)) {
    bVar16 = uVar8 == param_3;
    if ((!bVar16) && (bVar16 = uVar8 == param_2, !bVar16)) {
      bVar16 = uVar8 == param_1;
    }
    if (bVar16) {
      *(int *)0xd0 = *(int *)0xd0 + 1;
    }
    else {
      uVar4 = *(undefined4 *)0xc0;
      puVar11 = (undefined1 *)((int)uVar4 + uVar8 * 0xe);
      uVar5 = *(undefined4 *)0xbc;
      puVar12 = (undefined1 *)((int)uVar5 + *(int *)0xcc * 0xe + 0xe);
      for (iVar10 = 0xe; iVar10 != 0; iVar10 = iVar10 + -1) {
        puVar3 = puVar12;
        puVar12 = puVar12 + 1;
        puVar2 = puVar11;
        puVar11 = puVar11 + 1;
        *puVar3 = *puVar2;
      }
      FUN_0025_084f(*(undefined2 *)0xce,(int)*(undefined4 *)0xbc + *(int *)0xcc * 0xe + 0xe,
                    (int)((ulong)*(undefined4 *)0xbc >> 0x10));
      DEDISC_20_DEC_84_07e1
                (*(int *)0xcc + 1,*(int *)0xd0 + *(int *)0xcc,
                 *(undefined2 *)((int)*(undefined4 *)0xac + 0xe),(int)*(undefined4 *)0xb4,
                 (int)((ulong)*(undefined4 *)0xb4 >> 0x10));
      DEDISC_20_DEC_84_09c2
                (*(int *)0xcc + 1,*(int *)0xd0 + *(int *)0xcc,(int)*(undefined4 *)0xc8,
                 (int)((ulong)*(undefined4 *)0xc8 >> 0x10),uVar9,uVar13);
      *(int *)0xcc = *(int *)0xcc + 1;
    }
  }
  FUN_0025_0b3b((int)*(undefined4 *)0xc8,(int)((ulong)*(undefined4 *)0xc8 >> 0x10),uVar9,uVar13,
                *(undefined2 *)((int)*(undefined4 *)0xac + 0x10),(int)*(undefined4 *)0xbc,
                (int)((ulong)*(undefined4 *)0xbc >> 0x10),
                *(undefined2 *)((int)*(undefined4 *)0xac + 0xe),(int)*(undefined4 *)0xb4,
                (int)((ulong)*(undefined4 *)0xb4 >> 0x10));
  return;
}


// ---- DEDISC_20_DEC_84_0fe7 @ 0025:0fe7

int __stdcall16far
DEDISC_20_DEC_84_0fe7
          (undefined4 *param_1,undefined4 *param_2,undefined4 param_3,undefined1 *param_4,
          undefined4 param_5)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined4 uVar3;
  undefined1 *puVar4;
  undefined2 uVar5;
  uint uVar6;
  undefined1 uVar7;
  undefined1 *puVar8;
  int iVar9;
  undefined1 *puVar10;
  int iVar11;
  undefined1 *puVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  undefined2 uVar15;
  undefined2 uVar16;
  undefined2 uVar17;
  bool bVar18;
  
  uVar5 = DAT_0025_0000;
  uVar13 = (undefined2)((ulong)param_2 >> 0x10);
  *(undefined2 *)param_2 = 0;
  *(undefined2 *)((int)(undefined4 *)param_2 + 2) = 0;
  uVar14 = (undefined2)((ulong)param_1 >> 0x10);
  *(undefined2 *)param_1 = 0;
  *(undefined2 *)((int)(undefined4 *)param_1 + 2) = 0;
  uVar15 = (undefined2)((ulong)param_4 >> 0x10);
  puVar8 = (undefined1 *)param_4;
  puVar10 = puVar8;
  DEFI07_31_OCT_83_0002(0xff,6,0,0,puVar8,uVar15);
  *(undefined2 *)0xde = puVar10;
  *(undefined2 *)0xe0 = uVar15;
  UTARI2_0002(0x12,puVar10,uVar15);
  *(undefined2 *)0xe6 = puVar10;
  *(undefined2 *)0xe8 = uVar15;
  uVar16 = (undefined2)((ulong)*(undefined4 *)0xde >> 0x10);
  iVar9 = (int)*(undefined4 *)0xde;
  UTARI2_0002(*(int *)(iVar9 + 0x10) * 0xe,puVar10,uVar15);
  *(int *)0xe2 = iVar9;
  *(undefined2 *)0xe4 = uVar16;
  if (*(int *)((int)*(undefined4 *)0xde + 0x10) == 1) {
    return 2;
  }
  *(undefined2 *)0xf4 = 0;
  uVar6 = 0;
  puVar10 = puVar8;
  uVar16 = uVar15;
  puVar12 = (undefined1 *)0x0;
  uVar17 = 0;
  while( true ) {
    uVar7 = (undefined1)(uVar6 >> 8);
    DEFI07_31_OCT_83_0002(CONCAT11(uVar7,0xff),CONCAT11(uVar7,1),puVar12,uVar17,puVar8,uVar15);
    *(undefined2 *)0xea = puVar10;
    *(undefined2 *)0xec = uVar16;
    uVar6 = (uint)param_3;
    uVar3 = *(undefined4 *)0xea;
    bVar18 = false;
    if ((int)((ulong)param_3 >> 0x10) + (uVar6 >> 4) ==
        (int)((ulong)uVar3 >> 0x10) + ((uint)uVar3 >> 4)) {
      uVar6 = uVar6 & 0xff0f;
      bVar18 = (byte)uVar6 == ((byte)uVar3 & 0xf);
    }
    if (bVar18) break;
    *(int *)0xf4 = *(int *)0xf4 + 1;
    uVar16 = (undefined2)((ulong)*(undefined4 *)0xea >> 0x10);
    puVar10 = (undefined1 *)(undefined1 *)*(undefined4 *)0xea;
    puVar12 = puVar10;
    uVar17 = uVar16;
  }
  iVar9 = *(int *)0xf4 * 0xe;
  uVar16 = (undefined2)((ulong)*(undefined4 *)0xe6 >> 0x10);
  iVar11 = (int)*(undefined4 *)0xe6;
  if (*(char *)(iVar11 + iVar9 + 4) == '\x03') {
    *(int *)0xee = *(int *)((int)*(undefined4 *)0xe2 + (*(int *)(iVar11 + iVar9 + 2) + -1) * 8) + -1
    ;
    *(int *)0xf0 = *(int *)((int)*(undefined4 *)0xe2 +
                            (*(int *)((int)*(undefined4 *)0xe6 + iVar9 + 2) + -1) * 8 + 2) + -1;
    iVar9 = *(int *)((int)*(undefined4 *)0xe6 + iVar9 + 2);
  }
  else {
    iVar9 = *(int *)0xf4 * 0xe;
    *(int *)0xee = *(int *)((int)*(undefined4 *)0xe2 +
                           (*(int *)((int)*(undefined4 *)0xe6 + iVar9 + 9) + -1) * 8) + -1;
    *(int *)0xf0 = *(int *)((int)*(undefined4 *)0xe2 +
                            (*(int *)((int)*(undefined4 *)0xe6 + iVar9 + 9) + -1) * 8 + 2) + -1;
    iVar9 = *(int *)((int)*(undefined4 *)0xe6 + iVar9 + 9);
  }
  *(int *)0xf2 = *(int *)((int)*(undefined4 *)0xe2 + (iVar9 + -1) * 8 + 4) + -1;
  iVar9 = *(int *)0xf4;
  if (*(int *)0xf0 == iVar9) {
    *(undefined2 *)0xf0 = *(undefined2 *)0xee;
  }
  else {
    iVar9 = *(int *)0xf4;
    if (*(int *)0xf2 != iVar9) goto LAB_0025_118d;
    *(undefined2 *)0xf2 = *(undefined2 *)0xee;
  }
  *(int *)0xee = iVar9;
LAB_0025_118d:
  iVar11 = *(int *)(puVar8 + 6) - *(int *)(puVar8 + 1);
  iVar9 = DEFR07_31_OCT_83_0002(puVar8,uVar15);
  iVar11 = iVar11 - iVar9;
  iVar9 = DEDISC_20_DEC_84_089e(*(undefined2 *)0xee,puVar8,uVar15);
  *(int *)0xf8 = ((iVar11 - iVar9) - *(int *)((int)*(undefined4 *)0xea + 1)) + -0x5f;
  uVar17 = (undefined2)((ulong)param_5 >> 0x10);
  uVar16 = (undefined2)param_5;
  iVar9 = FUN_0025_03c5(0x1c3,uVar5,(int)*(undefined4 *)0xe6,
                        (int)((ulong)*(undefined4 *)0xe6 >> 0x10),*(undefined2 *)0xf2,
                        *(undefined2 *)0xf0,puVar8,uVar15,uVar16,uVar17);
  *(int *)0xfa = iVar9;
  if (-1 < iVar9) {
    if (*(char *)0x1c3 == '\0') {
      *(int *)0xf8 = *(int *)0xf8 + -4;
    }
    iVar9 = DEFR04_16_APR_84_06cf
                      (*(undefined2 *)(puVar8 + 3),(undefined4 *)param_2,uVar13,
                       (undefined4 *)param_1,uVar14,*(undefined2 *)0xf8,uVar16,uVar17);
    *(int *)0xfa = iVar9;
    if (iVar9 < 2) {
      DEHK07_31_OCT_83_0002(iVar9,uVar16,uVar17);
      iVar9 = *(int *)0xfa;
    }
    else {
      uVar13 = (undefined2)((ulong)*param_2 >> 0x10);
      iVar9 = (int)*param_2;
      *(int *)0xda = iVar9;
      *(undefined2 *)0xdc = uVar13;
      *(undefined2 *)0xf6 = *(undefined2 *)(iVar9 + 6);
      puVar4 = (undefined1 *)*param_2;
      puVar12 = (undefined1 *)puVar4;
      puVar10 = puVar8;
      for (iVar9 = *(int *)(puVar8 + 1); iVar9 != 0; iVar9 = iVar9 + -1) {
        puVar2 = puVar12;
        puVar12 = puVar12 + 1;
        puVar1 = puVar10;
        puVar10 = puVar10 + 1;
        *puVar2 = *puVar1;
      }
      *(undefined2 *)((int)*(undefined4 *)0xda + 6) = *(undefined2 *)0xf6;
      puVar10 = puVar8;
      UTARI2_0002(*(undefined2 *)(puVar8 + 1),puVar8,uVar15);
      *(undefined2 *)0xd2 = puVar10;
      *(undefined2 *)0xd4 = uVar15;
      uVar13 = (undefined2)((ulong)*(undefined4 *)0xda >> 0x10);
      iVar9 = (int)*(undefined4 *)0xda;
      UTARI2_0002(*(undefined2 *)(iVar9 + 1),(int)*param_2,(int)((ulong)*param_2 >> 0x10));
      *(int *)0xd6 = iVar9;
      *(undefined2 *)0xd8 = uVar13;
      iVar11 = (int)((ulong)*(undefined4 *)0xd6 >> 0x10);
      iVar9 = (int)*(undefined4 *)0xd6;
      FUN_0025_04d1(*(undefined2 *)0x1c3,*(undefined2 *)0xf2,*(undefined2 *)0xf0,iVar9,iVar11,
                    *(undefined2 *)((int)*(undefined4 *)0xde + 0x10),(int)*(undefined4 *)0xd2,
                    (int)((ulong)*(undefined4 *)0xd2 >> 0x10),uVar16,uVar17);
      *(int *)0xd6 = iVar9;
      *(int *)0xd8 = iVar11;
      if (iVar11 == 0 && iVar9 == 0) {
        iVar9 = DEFR05_27_MAR_84_00cb
                          ((int)*param_2,(int)((ulong)*param_2 >> 0x10),(int)*param_1,
                           (int)((ulong)*param_1 >> 0x10),uVar16,uVar17);
        *(int *)0xfa = iVar9;
        if (-1 < iVar9) {
          iVar9 = -0x145;
        }
      }
      else {
        uVar14 = (undefined2)((ulong)*(undefined4 *)0xd6 >> 0x10);
        uVar13 = (undefined2)*(undefined4 *)0xd6;
        FUN_0025_076f(*(undefined2 *)0xf2,*(undefined2 *)0xf0,*(undefined2 *)0xee,uVar13,uVar14,
                      (int)*(undefined4 *)0xd2,(int)((ulong)*(undefined4 *)0xd2 >> 0x10));
        *(undefined2 *)0xd6 = uVar13;
        *(undefined2 *)0xd8 = uVar14;
        uVar3 = *(undefined4 *)0xde;
        *(undefined2 *)0xd2 = (int)uVar3;
        *(undefined2 *)0xd4 = (int)((ulong)uVar3 >> 0x10);
        uVar14 = (undefined2)((ulong)*(undefined4 *)0xd6 >> 0x10);
        uVar13 = (undefined2)*(undefined4 *)0xd6;
        FUN_0025_0c0c(*(undefined2 *)0xf2,*(undefined2 *)0xf0,*(undefined2 *)0xee,uVar13,uVar14,
                      (int)*(undefined4 *)0xd2,(int)((ulong)*(undefined4 *)0xd2 >> 0x10),
                      (int)*param_2,(int)((ulong)*param_2 >> 0x10),puVar8,uVar15);
        *(undefined2 *)0xd6 = uVar13;
        *(undefined2 *)0xd8 = uVar14;
        iVar9 = DEFR12_12_JUL_83_0002
                          ((int)*(undefined4 *)0xda + 8,(int)((ulong)*(undefined4 *)0xda >> 0x10),
                           (int)*param_2,(int)((ulong)*param_2 >> 0x10),uVar16,uVar17);
        *(int *)0xfa = iVar9;
      }
    }
  }
  return iVar9;
}


// ---- FUN_0025_1385 @ 0025:1385

uint FUN_0025_1385(undefined1 param_1,int param_2,undefined4 param_3,int *param_4,int *param_5,
                  undefined4 param_6,undefined4 param_7,undefined4 param_8,undefined4 param_9)

{
  char *pcVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  undefined1 *puVar4;
  uint uVar5;
  int iVar6;
  int iVar7;
  undefined1 *puVar8;
  int iVar9;
  undefined1 *puVar10;
  undefined2 uVar11;
  undefined2 unaff_DS;
  bool bVar12;
  
  uVar11 = (undefined2)((ulong)param_3 >> 0x10);
  iVar7 = (int)param_3;
  iVar6 = iVar7;
  UTARI2_0002(0x12,iVar7,uVar11);
  *(int *)0xfc = iVar6;
  *(undefined2 *)0xfe = uVar11;
  iVar9 = iVar7;
  UTARI2_0002(*(int *)(iVar7 + 0x10) * 0xe,iVar6,uVar11);
  *(int *)0x100 = iVar9;
  *(undefined2 *)0x102 = uVar11;
  iVar6 = (*(int *)(iVar7 + 0xe) + 1) * 6;
  *(int *)0x10a = iVar6;
  uVar5 = SYSL_0087(0,iVar6,0,0x10e,unaff_DS);
  *(uint *)0x104 = uVar5;
  if (uVar5 < 0x8000) {
    iVar6 = iVar7;
    UTARI2_0002((*(int *)(iVar7 + 0xe) + 1) * 2,(int)*(undefined4 *)0x10e,
                (int)((ulong)*(undefined4 *)0x10e >> 0x10));
    *(int *)0x112 = iVar6;
    *(undefined2 *)0x114 = uVar11;
    iVar9 = iVar7;
    UTARI2_0002((*(int *)(iVar7 + 0xe) + 1) * 2,iVar6,uVar11);
    *(int *)0x11a = iVar9;
    *(undefined2 *)0x11c = uVar11;
    UTARI2_0002(*(int *)(iVar7 + 0xe) + 1,iVar9,uVar11);
    *(int *)0x116 = iVar7;
    *(undefined2 *)0x118 = uVar11;
    *(undefined2 *)0x10c = 0;
    *(undefined1 *)0x1c4 = 0;
    *(undefined2 *)*(undefined4 *)0x10e = 0;
    uVar11 = (undefined2)((ulong)*(undefined4 *)0x10e >> 0x10);
    puVar8 = (undefined1 *)(undefined1 *)*(undefined4 *)0x10e;
    UTARI2_0002(1,puVar8,uVar11);
    iVar6 = *(int *)0x10a;
    puVar4 = (undefined1 *)*(undefined4 *)0x10e;
    puVar10 = (undefined1 *)puVar4;
    while (iVar6 = iVar6 + -1, iVar6 != 0) {
      puVar3 = puVar8;
      puVar8 = puVar8 + 1;
      puVar2 = puVar10;
      puVar10 = puVar10 + 1;
      *puVar3 = *puVar2;
    }
    *(int *)((int)*(undefined4 *)0x10e + *(int *)0x10c * 2) = param_2 + 1;
    *(undefined1 *)((int)*(undefined4 *)0x11a + *(int *)0x10c) = param_1;
    *param_5 = 0;
    *param_4 = 0;
    while (*(char *)0x1c4 == '\0') {
      *(undefined2 *)((int)param_9 + *param_5 * 2) =
           *(undefined2 *)((int)*(undefined4 *)0x10e + *(int *)0x10c * 2);
      *(int *)((int)param_7 + (*(int *)((int)*(undefined4 *)0x10e + *(int *)0x10c * 2) + -1) * 2) =
           *param_5 + 1;
      *param_5 = *param_5 + 1;
      if (*(char *)((int)*(undefined4 *)0x11a + *(int *)0x10c) == -1) {
        iVar6 = *(int *)0x10c * 2;
        *(undefined1 *)0x1c5 =
             *(undefined1 *)
              ((int)*(undefined4 *)0xfc + (*(int *)((int)*(undefined4 *)0x10e + iVar6) + -1) * 0xe +
              4);
        uVar11 = *(undefined2 *)
                  ((int)*(undefined4 *)0xfc +
                   (*(int *)((int)*(undefined4 *)0x10e + iVar6) + -1) * 0xe + 2);
      }
      else {
        iVar6 = *(int *)0x10c * 2;
        *(undefined1 *)0x1c5 =
             *(undefined1 *)
              ((int)*(undefined4 *)0xfc + (*(int *)((int)*(undefined4 *)0x10e + iVar6) + -1) * 0xe +
              0xb);
        uVar11 = *(undefined2 *)
                  ((int)*(undefined4 *)0xfc +
                   (*(int *)((int)*(undefined4 *)0x10e + iVar6) + -1) * 0xe + 9);
      }
      *(undefined2 *)((int)*(undefined4 *)0x112 + iVar6) = uVar11;
      if (*(char *)0x1c5 == '\x03') {
        *(undefined2 *)((int)param_8 + *param_4 * 2) =
             *(undefined2 *)((int)*(undefined4 *)0x112 + *(int *)0x10c * 2);
        *(int *)((int)param_6 + (*(int *)((int)*(undefined4 *)0x112 + *(int *)0x10c * 2) + -1) * 2)
             = *param_4 + 1;
        *param_4 = *param_4 + 1;
        *(undefined1 *)((int)*(undefined4 *)0x116 + *(int *)0x10c) = 0;
      }
      else {
        FUN_0025_16f6();
      }
      bVar12 = false;
      if (*(char *)0x1c4 == '\0') {
        while ((*(undefined2 *)0x108 =
                     *(undefined2 *)
                      ((int)*(undefined4 *)0x100 +
                      (*(int *)((int)*(undefined4 *)0x112 + *(int *)0x10c * 2) + -1) * 8 +
                      (uint)*(byte *)((int)*(undefined4 *)0x116 + *(int *)0x10c) * 2),
               *(char *)0x1c4 == '\0' &&
               ((*(int *)0x108 == 0 ||
                (*(int *)((int)*(undefined4 *)0x10e + *(int *)0x10c * 2) == *(int *)0x108))))) {
          pcVar1 = (char *)((int)*(undefined4 *)0x116 + *(int *)0x10c);
          *pcVar1 = *pcVar1 + '\x01';
          if (3 < *(byte *)((int)*(undefined4 *)0x116 + *(int *)0x10c)) {
            FUN_0025_16f6();
          }
        }
        bVar12 = *(char *)0x1c4 == '\0';
      }
      if (bVar12) {
        iVar6 = (*(int *)0x108 + -1) * 0xe;
        uVar11 = (undefined2)((ulong)*(undefined4 *)0xfc >> 0x10);
        iVar9 = (int)*(undefined4 *)0xfc;
        if ((*(char *)(iVar9 + iVar6 + 4) == '\x03') &&
           (*(int *)(iVar9 + iVar6 + 2) == *(int *)((int)*(undefined4 *)0x112 + *(int *)0x10c * 2)))
        {
          iVar6 = (*(int *)0x108 + -1) * 0xe;
          uVar11 = (undefined2)((ulong)*(undefined4 *)0xfc >> 0x10);
          iVar9 = (int)*(undefined4 *)0xfc;
          if ((*(char *)(iVar9 + iVar6 + 0xb) == '\x03') &&
             (*(int *)(iVar9 + iVar6 + 9) == *(int *)((int)*(undefined4 *)0x112 + *(int *)0x10c * 2)
             )) {
            *(undefined2 *)0x104 = 0xfeda;
            *(undefined1 *)0x1c4 = 0xff;
          }
          else {
            iVar6 = *(int *)0x10c;
            *(int *)0x10c = iVar6 + 1;
            *(undefined2 *)((int)*(undefined4 *)0x10e + (iVar6 + 1) * 2) = *(undefined2 *)0x108;
            *(undefined1 *)((int)*(undefined4 *)0x11a + *(int *)0x10c) = 0;
          }
        }
        else {
          iVar6 = *(int *)0x10c;
          *(int *)0x10c = iVar6 + 1;
          *(undefined2 *)((int)*(undefined4 *)0x10e + (iVar6 + 1) * 2) = *(undefined2 *)0x108;
          *(undefined1 *)((int)*(undefined4 *)0x11a + *(int *)0x10c) = 0xff;
        }
      }
    }
    uVar5 = SYSL_0090((int)*(undefined4 *)0x10e,(int)((ulong)*(undefined4 *)0x10e >> 0x10));
    *(uint *)0x106 = uVar5;
    if (-1 < (int)uVar5) {
      uVar5 = *(uint *)0x104;
    }
  }
  return uVar5;
}


// ---- FUN_0025_16f6 @ 0025:16f6

void __cdecl16near FUN_0025_16f6(void)

{
  char *pcVar1;
  int iVar2;
  undefined2 unaff_DS;
  
  while ((*(int *)0x10c != 0 &&
         (iVar2 = *(int *)0x10c + -1, 2 < *(byte *)((int)*(undefined4 *)0x116 + iVar2)))) {
    *(int *)0x10c = iVar2;
  }
  if (*(int *)0x10c != 0) {
    iVar2 = *(int *)0x10c + -1;
    *(int *)0x10c = iVar2;
    pcVar1 = (char *)((int)*(undefined4 *)0x116 + iVar2);
    *pcVar1 = *pcVar1 + '\x01';
    return;
  }
  *(undefined2 *)0x104 = 2;
  *(undefined1 *)0x1c4 = 0xff;
  return;
}


// ---- FUN_0025_1735 @ 0025:1735

uint FUN_0025_1735(char param_1,undefined2 param_2,int param_3,int *param_4,undefined4 param_5,
                  undefined4 *param_6,undefined4 param_7,undefined4 param_8)

{
  char *pcVar1;
  int *piVar2;
  undefined1 *puVar3;
  undefined1 *puVar4;
  undefined1 *puVar5;
  undefined4 uVar6;
  undefined4 uVar7;
  uint uVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  undefined1 *puVar12;
  int iVar13;
  undefined1 *puVar14;
  undefined2 uVar15;
  undefined2 uVar16;
  undefined2 uVar17;
  undefined2 uVar18;
  undefined2 uVar19;
  undefined2 unaff_DS;
  
  uVar15 = (undefined2)((ulong)param_7 >> 0x10);
  iVar9 = (int)param_7;
  iVar11 = iVar9;
  DEFI07_31_OCT_83_0002(0xff,6,0,0,iVar9,uVar15);
  *(int *)0x12e = iVar11;
  *(undefined2 *)0x130 = uVar15;
  UTARI2_0002(0x12,iVar11,uVar15);
  *(int *)0x132 = iVar11;
  *(undefined2 *)0x134 = uVar15;
  uVar16 = (undefined2)((ulong)*(undefined4 *)0x12e >> 0x10);
  iVar10 = (int)*(undefined4 *)0x12e;
  UTARI2_0002(*(int *)(iVar10 + 0x10) * 0xe,iVar11,uVar15);
  *(int *)0x136 = iVar10;
  *(undefined2 *)0x138 = uVar16;
  uVar16 = (undefined2)((ulong)*(undefined4 *)0x12e >> 0x10);
  iVar11 = (int)*(undefined4 *)0x12e;
  iVar11 = *(int *)(iVar11 + 0x10) * 4 + *(int *)(iVar11 + 0xe) * 4;
  *(int *)0x16a = iVar11;
  uVar8 = SYSL_0087(0,iVar11,0,0x146,unaff_DS);
  *(uint *)0x170 = uVar8;
  if (0x7fff < uVar8) {
    return uVar8;
  }
  uVar16 = (undefined2)((ulong)*(undefined4 *)0x12e >> 0x10);
  iVar11 = (int)*(undefined4 *)0x12e;
  UTARI2_0002(*(int *)(iVar11 + 0x10) << 1,(int)*(undefined4 *)0x146,
              (int)((ulong)*(undefined4 *)0x146 >> 0x10));
  *(int *)0x14e = iVar11;
  *(undefined2 *)0x150 = uVar16;
  uVar17 = (undefined2)((ulong)*(undefined4 *)0x12e >> 0x10);
  iVar10 = (int)*(undefined4 *)0x12e;
  UTARI2_0002(*(int *)(iVar10 + 0x10) << 1,iVar11,uVar16);
  *(int *)0x14a = iVar10;
  *(undefined2 *)0x14c = uVar17;
  uVar16 = (undefined2)((ulong)*(undefined4 *)0x12e >> 0x10);
  iVar11 = (int)*(undefined4 *)0x12e;
  UTARI2_0002(*(int *)(iVar11 + 0xe) << 1,iVar10,uVar17);
  *(int *)0x152 = iVar11;
  *(undefined2 *)0x154 = uVar16;
  *(undefined2 *)*(undefined4 *)0x146 = 0;
  uVar16 = (undefined2)((ulong)*(undefined4 *)0x146 >> 0x10);
  puVar12 = (undefined1 *)(undefined1 *)*(undefined4 *)0x146;
  UTARI2_0002(1,puVar12,uVar16);
  iVar11 = *(int *)0x16a;
  puVar5 = (undefined1 *)*(undefined4 *)0x146;
  puVar14 = (undefined1 *)puVar5;
  while (iVar11 = iVar11 + -1, iVar11 != 0) {
    puVar4 = puVar12;
    puVar12 = puVar12 + 1;
    puVar3 = puVar14;
    puVar14 = puVar14 + 1;
    *puVar4 = *puVar3;
  }
  *(undefined2 *)0x164 = 0;
  *(undefined2 *)0x162 = 0;
  uVar8 = FUN_0025_1385(param_2,param_3,(int)*(undefined4 *)0x12e,
                        (int)((ulong)*(undefined4 *)0x12e >> 0x10),0x164,unaff_DS,0x162,unaff_DS,
                        (int)*(undefined4 *)0x152,(int)((ulong)*(undefined4 *)0x152 >> 0x10),
                        (int)*(undefined4 *)0x14e,(int)((ulong)*(undefined4 *)0x14e >> 0x10),
                        (int)*(undefined4 *)0x14a,(int)((ulong)*(undefined4 *)0x14a >> 0x10),
                        (int)*(undefined4 *)0x146,(int)((ulong)*(undefined4 *)0x146 >> 0x10));
  *(uint *)0x170 = uVar8;
  if (0x7fff < uVar8) {
    return uVar8;
  }
  uVar17 = (undefined2)((ulong)param_8 >> 0x10);
  uVar16 = (undefined2)param_8;
  uVar8 = DEFR04_16_APR_84_06cf
                    (*(undefined2 *)(iVar9 + 3),0x122,unaff_DS,0x126,unaff_DS,
                     *(int *)(iVar9 + 6) - *(int *)(iVar9 + 1),uVar16,uVar17);
  *(uint *)0x170 = uVar8;
  if (0x7fff < uVar8) goto LAB_0025_1dc0;
  uVar18 = (undefined2)((ulong)*(undefined4 *)0x122 >> 0x10);
  iVar11 = (int)*(undefined4 *)0x122;
  UTARI2_0002(*(undefined2 *)(iVar11 + 1),iVar11,uVar18);
  *(int *)0x12a = iVar11;
  *(undefined2 *)0x12c = uVar18;
  iVar11 = iVar9;
  UTARI2_0002(*(undefined2 *)(iVar9 + 1),iVar9,uVar15);
  *(int *)0x11e = iVar11;
  *(undefined2 *)0x120 = uVar15;
  *(undefined2 *)0x166 = 0;
  *(undefined2 *)0x168 = 0;
  while (*(uint *)0x168 < *(uint *)0x162) {
    if (*(char *)((int)*(undefined4 *)0x11e + 3) != '\x01') {
      uVar15 = DEFR05_27_MAR_84_00cb
                         ((int)*(undefined4 *)0x122,(int)((ulong)*(undefined4 *)0x122 >> 0x10),
                          (int)*(undefined4 *)0x126,(int)((ulong)*(undefined4 *)0x126 >> 0x10),
                          uVar16,uVar17);
      *(undefined2 *)0x172 = uVar15;
      uVar15 = SYSL_0090((int)*(undefined4 *)0x146,(int)((ulong)*(undefined4 *)0x146 >> 0x10));
      *(undefined2 *)0x172 = uVar15;
      return 0xfeda;
    }
    if (*(int *)((int)*(undefined4 *)0x14e + *(int *)0x166 * 2) != 0) {
      uVar18 = (undefined2)((ulong)*(undefined4 *)0x11e >> 0x10);
      puVar14 = (undefined1 *)(undefined1 *)*(undefined4 *)0x11e;
      puVar5 = (undefined1 *)*(undefined4 *)0x12a;
      puVar12 = (undefined1 *)puVar5;
      for (iVar11 = *(int *)(puVar14 + 1); iVar11 != 0; iVar11 = iVar11 + -1) {
        puVar4 = puVar12;
        puVar12 = puVar12 + 1;
        puVar3 = puVar14;
        puVar14 = puVar14 + 1;
        *puVar4 = *puVar3;
      }
      uVar18 = (undefined2)((ulong)*(undefined4 *)0x12a >> 0x10);
      iVar11 = (int)*(undefined4 *)0x12a;
      UTARI2_0002(*(undefined2 *)(iVar11 + 1),iVar11,uVar18);
      *(int *)0x12a = iVar11;
      *(undefined2 *)0x12c = uVar18;
      *(int *)((int)*(undefined4 *)0x14e + *(int *)0x166 * 2) = *(int *)0x168 + 1;
      *(int *)((int)*(undefined4 *)0x146 + *(int *)0x168 * 2) = *(int *)0x166 + 1;
      *(int *)0x168 = *(int *)0x168 + 1;
    }
    uVar18 = (undefined2)((ulong)*(undefined4 *)0x11e >> 0x10);
    iVar11 = (int)*(undefined4 *)0x11e;
    UTARI2_0002(*(undefined2 *)(iVar11 + 1),iVar11,uVar18);
    *(int *)0x11e = iVar11;
    *(undefined2 *)0x120 = uVar18;
    *(int *)0x166 = *(int *)0x166 + 1;
  }
  uVar18 = (undefined2)((ulong)*(undefined4 *)0x12a >> 0x10);
  puVar12 = (undefined1 *)(undefined1 *)*(undefined4 *)0x12a;
  *(undefined2 *)0x13a = puVar12;
  *(undefined2 *)0x13c = uVar18;
  puVar5 = (undefined1 *)*(undefined4 *)0x12e;
  puVar14 = (undefined1 *)puVar5;
  for (iVar11 = 0x12; iVar11 != 0; iVar11 = iVar11 + -1) {
    puVar4 = puVar12;
    puVar12 = puVar12 + 1;
    puVar3 = puVar14;
    puVar14 = puVar14 + 1;
    *puVar4 = *puVar3;
  }
  *(undefined2 *)((int)*(undefined4 *)0x13a + 0x10) = *(undefined2 *)0x162;
  *(undefined2 *)((int)*(undefined4 *)0x13a + 0xe) = *(undefined2 *)0x164;
  uVar19 = (undefined2)((ulong)*(undefined4 *)0x13a >> 0x10);
  uVar18 = (undefined2)*(undefined4 *)0x13a;
  UTARI2_0002(0x12,uVar18,uVar19);
  *(undefined2 *)0x13e = uVar18;
  *(undefined2 *)0x140 = uVar19;
  *(undefined2 *)0x168 = 0;
  do {
    if (*(int *)0x162 - 1U < *(uint *)0x168) break;
    uVar7 = *(undefined4 *)0x132;
    puVar14 = (undefined1 *)
              ((int)uVar7 + (*(int *)((int)*(undefined4 *)0x146 + *(uint *)0x168 * 2) + -1) * 0xe);
    uVar6 = *(undefined4 *)0x13e;
    puVar12 = (undefined1 *)((int)uVar6 + *(int *)0x168 * 0xe);
    for (iVar11 = 0xe; iVar11 != 0; iVar11 = iVar11 + -1) {
      puVar3 = puVar12;
      puVar12 = puVar12 + 1;
      puVar5 = puVar14;
      puVar14 = puVar14 + 1;
      *puVar3 = *puVar5;
    }
    iVar11 = *(int *)0x168 * 0xe;
    uVar18 = (undefined2)((ulong)*(undefined4 *)0x13e >> 0x10);
    iVar10 = (int)*(undefined4 *)0x13e;
    if (*(char *)(iVar10 + iVar11 + 4) == '\x03') {
      *(undefined2 *)(iVar10 + iVar11 + 2) =
           *(undefined2 *)((int)*(undefined4 *)0x152 + (*(int *)(iVar10 + iVar11 + 2) + -1) * 2);
    }
    iVar11 = *(int *)0x168 * 0xe;
    uVar18 = (undefined2)((ulong)*(undefined4 *)0x13e >> 0x10);
    iVar10 = (int)*(undefined4 *)0x13e;
    if (*(char *)(iVar10 + iVar11 + 0xb) == '\x03') {
      *(undefined2 *)(iVar10 + iVar11 + 9) =
           *(undefined2 *)((int)*(undefined4 *)0x152 + (*(int *)(iVar10 + iVar11 + 9) + -1) * 2);
    }
    piVar2 = (int *)0x168;
    *piVar2 = *piVar2 + 1;
  } while (*piVar2 != 0);
  uVar19 = (undefined2)((ulong)*(undefined4 *)0x13e >> 0x10);
  uVar18 = (undefined2)*(undefined4 *)0x13e;
  UTARI2_0002(*(int *)0x162 * 0xe,uVar18,uVar19);
  *(undefined2 *)0x142 = uVar18;
  *(undefined2 *)0x144 = uVar19;
  *(undefined2 *)0x168 = 0;
  do {
    if (*(int *)0x164 - 1U < *(uint *)0x168) break;
    uVar7 = *(undefined4 *)0x136;
    puVar14 = (undefined1 *)
              ((int)uVar7 + (*(int *)((int)*(undefined4 *)0x14a + *(uint *)0x168 * 2) + -1) * 8);
    uVar6 = *(undefined4 *)0x142;
    puVar12 = (undefined1 *)((int)uVar6 + *(int *)0x168 * 8);
    for (iVar11 = 8; iVar11 != 0; iVar11 = iVar11 + -1) {
      puVar3 = puVar12;
      puVar12 = puVar12 + 1;
      puVar5 = puVar14;
      puVar14 = puVar14 + 1;
      *puVar3 = *puVar5;
    }
    *(undefined1 *)0x1da = 0;
    do {
      if (3 < *(byte *)0x1da) break;
      iVar10 = *(int *)0x168 * 8 + (uint)*(byte *)0x1da * 2;
      uVar18 = (undefined2)((ulong)*(undefined4 *)0x142 >> 0x10);
      iVar13 = (int)*(undefined4 *)0x142;
      iVar11 = *(int *)(iVar13 + iVar10);
      if (iVar11 != 0) {
        *(undefined2 *)(iVar13 + iVar10) =
             *(undefined2 *)((int)*(undefined4 *)0x14e + (iVar11 + -1) * 2);
      }
      pcVar1 = (char *)0x1da;
      *pcVar1 = *pcVar1 + '\x01';
    } while (*pcVar1 != '\0');
    piVar2 = (int *)0x168;
    *piVar2 = *piVar2 + 1;
  } while (*piVar2 != 0);
  iVar11 = *(int *)((int)*(undefined4 *)0x14e + param_3 * 2) + -1;
  *(int *)0x168 = iVar11;
  if ((char)param_2 == -1) {
    *(undefined2 *)((int)*(undefined4 *)0x13e + iVar11 * 0xe + 7) = 0;
    *(undefined2 *)((int)*(undefined4 *)0x13e + *(int *)0x168 * 0xe + 9) = 0;
    *(undefined1 *)((int)*(undefined4 *)0x13e + *(int *)0x168 * 0xe + 0xb) = 5;
    *(undefined2 *)((int)*(undefined4 *)0x13e + *(int *)0x168 * 0xe + 0xc) = 0;
  }
  else {
    *(undefined2 *)((int)*(undefined4 *)0x13e + *(int *)0x168 * 0xe) = 0;
    *(undefined2 *)((int)*(undefined4 *)0x13e + *(int *)0x168 * 0xe + 2) = 0;
    *(undefined1 *)((int)*(undefined4 *)0x13e + *(int *)0x168 * 0xe + 4) = 5;
    *(undefined2 *)((int)*(undefined4 *)0x13e + *(int *)0x168 * 0xe + 5) = 0;
  }
  *(int *)((int)*(undefined4 *)0x13a + 1) = *(int *)0x164 * 8 + *(int *)0x162 * 0xe + 0x12;
  uVar18 = (undefined2)((ulong)*(undefined4 *)0x13a >> 0x10);
  iVar11 = (int)*(undefined4 *)0x13a;
  UTARI2_0002(*(undefined2 *)(iVar11 + 1),iVar11,uVar18);
  *(int *)0x12a = iVar11;
  *(undefined2 *)0x12c = uVar18;
  *(undefined2 *)0x168 = 0;
  do {
    if (*(int *)0x162 - 1U < *(uint *)0x168) break;
    DEDISC_20_DEC_84_0002
              (0,0,*(undefined2 *)0x168,
               *(int *)((int)*(undefined4 *)0x146 + *(uint *)0x168 * 2) + -1,0x12a,unaff_DS,iVar9,
               uVar15,uVar16,uVar17);
    piVar2 = (int *)0x168;
    *piVar2 = *piVar2 + 1;
  } while (*piVar2 != 0);
  *(undefined2 *)0x156 = 0;
  *(undefined2 *)0x158 = 0;
  if (param_1 == -1) {
    DEDISC_20_DEC_84_0002(0,0,0xffff,0xffff,0x12a,unaff_DS,iVar9,uVar15,uVar16,uVar17);
    *(int *)0x156 = iVar9;
    *(undefined2 *)0x158 = uVar15;
LAB_0025_1d45:
    iVar11 = UTARI2_0026((int)*(undefined4 *)0x122,(int)((ulong)*(undefined4 *)0x122 >> 0x10),
                         (int)*(undefined4 *)0x12a,(int)((ulong)*(undefined4 *)0x12a >> 0x10));
    iVar11 = iVar11 - *(int *)((int)*(undefined4 *)0x122 + 1);
    *(int *)0x16a = iVar11;
    if (param_1 == -1) {
      uVar15 = *(undefined2 *)((int)*(undefined4 *)0x122 + 3);
    }
    else {
      iVar11 = *(int *)0x16a;
      uVar15 = 0xffff;
    }
    uVar15 = DEFR04_16_APR_84_06cf
                       (uVar15,(undefined4 *)param_6,(int)((ulong)param_6 >> 0x10),(int)param_5,
                        (int)((ulong)param_5 >> 0x10),iVar11,uVar16,uVar17);
    *(undefined2 *)0x170 = uVar15;
    if (*(uint *)0x170 < 0x8000) {
      uVar15 = (undefined2)((ulong)*param_6 >> 0x10);
      iVar11 = (int)*param_6;
      *(int *)0x15a = iVar11;
      *(undefined2 *)0x15c = uVar15;
      *(undefined2 *)0x16c = *(undefined2 *)(iVar11 + 6);
      *(undefined2 *)0x16e = *(undefined2 *)(iVar11 + 3);
      uVar15 = (undefined2)((ulong)*(undefined4 *)0x122 >> 0x10);
      puVar14 = (undefined1 *)(undefined1 *)*(undefined4 *)0x122;
      puVar5 = (undefined1 *)*param_6;
      puVar12 = (undefined1 *)puVar5;
      for (iVar11 = *(int *)0x16a + *(int *)(puVar14 + 1); iVar11 != 0; iVar11 = iVar11 + -1) {
        puVar4 = puVar12;
        puVar12 = puVar12 + 1;
        puVar3 = puVar14;
        puVar14 = puVar14 + 1;
        *puVar4 = *puVar3;
      }
      *(undefined2 *)((int)*(undefined4 *)0x15a + 6) = *(undefined2 *)0x16c;
      *(undefined2 *)((int)*(undefined4 *)0x15a + 3) = *(undefined2 *)0x16e;
      DEWRUT_26_JUN_84_0626
                (0,0,(int)*(undefined4 *)0x156,(int)((ulong)*(undefined4 *)0x156 >> 0x10),
                 (int)*param_6,(int)((ulong)*param_6 >> 0x10),uVar16,uVar17);
      iVar9 = (int)((ulong)*(undefined4 *)0x14e >> 0x10);
      iVar11 = (int)*(undefined4 *)0x14e;
      DEWR05_31_OCT_83_0002
                (*(int *)(iVar11 + param_3 * 2) + -1,(int)*param_6,(int)((ulong)*param_6 >> 0x10));
      *param_4 = iVar11;
      ((int *)param_4)[1] = iVar9;
      uVar18 = (undefined2)((ulong)*param_6 >> 0x10);
      uVar15 = (undefined2)*param_6;
      DEFI07_31_OCT_83_0002(0xff,6,0,0,uVar15,uVar18);
      *(undefined2 *)0x13a = uVar15;
      *(undefined2 *)0x13c = uVar18;
      UTARI2_0002(0x12,uVar15,uVar18);
      *(undefined2 *)0x13e = uVar15;
      *(undefined2 *)0x140 = uVar18;
      *(undefined2 *)0x168 = 0;
      do {
        if (*(int *)0x162 - 1U < *(uint *)0x168) break;
        iVar11 = *(uint *)0x168 * 0xe;
        uVar15 = (undefined2)((ulong)*(undefined4 *)0x13e >> 0x10);
        iVar9 = (int)*(undefined4 *)0x13e;
        if (*(char *)(iVar9 + iVar11 + 4) == '\x03') {
          *(undefined2 *)(iVar9 + iVar11) = *(undefined2 *)((int)*(undefined4 *)0x15a + 3);
        }
        uVar15 = (undefined2)((ulong)*(undefined4 *)0x13e >> 0x10);
        iVar11 = (int)*(undefined4 *)0x13e;
        if (*(char *)(iVar11 + *(int *)0x168 * 0xe + 0xb) == '\x03') {
          *(undefined2 *)(iVar11 + *(int *)0x168 * 0xe + 7) =
               *(undefined2 *)((int)*(undefined4 *)0x15a + 3);
        }
        piVar2 = (int *)0x168;
        *piVar2 = *piVar2 + 1;
      } while (*piVar2 != 0);
      uVar15 = DEFR05_27_MAR_84_00cb
                         ((int)*(undefined4 *)0x122,(int)((ulong)*(undefined4 *)0x122 >> 0x10),
                          (int)*(undefined4 *)0x126,(int)((ulong)*(undefined4 *)0x126 >> 0x10),
                          uVar16,uVar17);
      *(undefined2 *)0x170 = uVar15;
      uVar15 = SYSL_0090((int)*(undefined4 *)0x146,(int)((ulong)*(undefined4 *)0x146 >> 0x10));
      *(undefined2 *)0x170 = uVar15;
      return 2;
    }
  }
  else {
    iVar11 = DEFR09_13_JAN_84_0002
                       (0x174,unaff_DS,0x1c6,unaff_DS,*(undefined2 *)(iVar9 + 5),uVar16,uVar17);
    *(int *)0x170 = iVar11;
    if (-1 < iVar11) {
      uVar7 = *(undefined4 *)0x12a;
      *(undefined2 *)0x15e = (int)uVar7;
      *(undefined2 *)0x160 = (int)((ulong)uVar7 >> 0x10);
      DEFR10_12_JUL_83_0002
                ((int)*(undefined4 *)0x15e,(int)((ulong)*(undefined4 *)0x15e >> 0x10),
                 (int)*(undefined4 *)0x122,(int)((ulong)*(undefined4 *)0x122 >> 0x10),
                 *(undefined2 *)0x174,0x1c6,unaff_DS);
      iVar11 = DECNFG_21_JUN_84_0239
                         ((int)*(undefined4 *)0x15e + 7,(int)((ulong)*(undefined4 *)0x15e >> 0x10),
                          0x157,0x1dc,unaff_DS,uVar16,uVar17);
      *(int *)0x170 = iVar11;
    }
    if (-1 < iVar11) {
      uVar15 = (undefined2)((ulong)*(undefined4 *)0x15e >> 0x10);
      iVar11 = (int)*(undefined4 *)0x15e;
      UTARI2_0002(*(undefined2 *)(iVar11 + 1),iVar11,uVar15);
      *(int *)0x12a = iVar11;
      *(undefined2 *)0x12c = uVar15;
      goto LAB_0025_1d45;
    }
  }
  uVar15 = DEFR05_27_MAR_84_00cb
                     ((int)*(undefined4 *)0x122,(int)((ulong)*(undefined4 *)0x122 >> 0x10),
                      (int)*(undefined4 *)0x126,(int)((ulong)*(undefined4 *)0x126 >> 0x10),uVar16,
                      uVar17);
  *(undefined2 *)0x172 = uVar15;
LAB_0025_1dc0:
  uVar15 = SYSL_0090((int)*(undefined4 *)0x146,(int)((ulong)*(undefined4 *)0x146 >> 0x10));
  *(undefined2 *)0x172 = uVar15;
  return *(uint *)0x170;
}


// ---- FUN_0025_1f29 @ 0025:1f29

int FUN_0025_1f29(undefined4 param_1,undefined2 *param_2,undefined2 *param_3,undefined4 *param_4,
                 undefined4 *param_5,undefined4 param_6,undefined4 param_7,undefined4 param_8)

{
  undefined4 uVar1;
  undefined2 *puVar2;
  char cVar3;
  int iVar4;
  undefined2 uVar5;
  uint uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  uint uVar9;
  int iVar10;
  int iVar11;
  undefined2 unaff_DS;
  bool bVar12;
  bool bVar13;
  bool bVar14;
  undefined2 uVar15;
  undefined2 uVar16;
  
  iVar11 = (int)((ulong)param_7 >> 0x10);
  uVar9 = (uint)param_7;
  iVar4 = DEDISC_20_DEC_84_0ab2((int)param_6,(int)((ulong)param_6 >> 0x10),uVar9,iVar11);
  *(int *)0x19e = iVar4;
  bVar14 = SBORROW2(iVar4,-1);
  bVar13 = iVar4 + 1 < 0;
  bVar12 = iVar4 == -1;
  iVar10 = (int)param_8;
  uVar7 = (undefined2)((ulong)param_8 >> 0x10);
  if (-1 < iVar4) {
    iVar4 = FUN_0025_1735(0x1ff,0x1ff,*(undefined2 *)0x19e,0x17e,unaff_DS,0x17a,unaff_DS,0x176,
                          unaff_DS,uVar9,iVar11,iVar10,uVar7);
    *(int *)0x1a0 = iVar4;
    bVar14 = SBORROW2(iVar4,-1);
    bVar13 = iVar4 + 1 < 0;
    bVar12 = iVar4 == -1;
    if (-1 < iVar4) {
      uVar5 = DEDISC_20_DEC_84_0fe7
                        (0x186,unaff_DS,0x182,unaff_DS,(int)*(undefined4 *)0x17e,
                         (int)((ulong)*(undefined4 *)0x17e >> 0x10),(int)*(undefined4 *)0x176,
                         (int)((ulong)*(undefined4 *)0x176 >> 0x10),iVar10,uVar7);
      *(undefined2 *)0x1a0 = uVar5;
      uVar5 = DEFR05_27_MAR_84_00cb
                        ((int)*(undefined4 *)0x176,(int)((ulong)*(undefined4 *)0x176 >> 0x10),
                         (int)*(undefined4 *)0x17a,(int)((ulong)*(undefined4 *)0x17a >> 0x10),iVar10
                         ,uVar7);
      *(undefined2 *)0x1a2 = uVar5;
      iVar4 = *(int *)0x1a0;
      bVar14 = SBORROW2(iVar4,-1);
      bVar13 = iVar4 + 1 < 0;
      bVar12 = iVar4 == -1;
    }
  }
  if (bVar12 || bVar14 != bVar13) {
    return iVar4;
  }
  if (*(int *)0x1a2 < 0) goto LAB_0025_20cd;
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  uVar6 = DEPG02_18_JUL_83_0002
                    ((int)param_1,uVar5,0,0,(int)*(undefined4 *)0x186,
                     (int)((ulong)*(undefined4 *)0x186 >> 0x10),0,0,(int)*(undefined4 *)0x182,
                     (int)((ulong)*(undefined4 *)0x182 >> 0x10),iVar10,uVar7);
  *(uint *)0x1a0 = uVar6;
  if (0x7fff < uVar6) {
    uVar7 = DEFR05_27_MAR_84_00cb
                      ((int)*(undefined4 *)0x182,(int)((ulong)*(undefined4 *)0x182 >> 0x10),
                       (int)*(undefined4 *)0x186,(int)((ulong)*(undefined4 *)0x186 >> 0x10),iVar10,
                       uVar7);
    *(undefined2 *)0x1a2 = uVar7;
    goto LAB_0025_20cd;
  }
  iVar4 = FUN_0025_1735(0x100,0x100,*(undefined2 *)0x19e,0x17e,unaff_DS,0x17a,unaff_DS,0x176,
                        unaff_DS,uVar9,iVar11,iVar10,uVar7);
  *(int *)0x1a0 = iVar4;
  if (iVar4 < 0) {
LAB_0025_2074:
    uVar16 = 0;
    uVar5 = 0;
    uVar15 = 0;
    uVar8 = 0;
  }
  else {
    uVar8 = DEDISC_20_DEC_84_0fe7
                      (0x18e,unaff_DS,0x18a,unaff_DS,(int)*(undefined4 *)0x17e,
                       (int)((ulong)*(undefined4 *)0x17e >> 0x10),(int)*(undefined4 *)0x176,
                       (int)((ulong)*(undefined4 *)0x176 >> 0x10),iVar10,uVar7);
    *(undefined2 *)0x1a0 = uVar8;
    uVar8 = DEFR05_27_MAR_84_00cb
                      ((int)*(undefined4 *)0x176,(int)((ulong)*(undefined4 *)0x176 >> 0x10),
                       (int)*(undefined4 *)0x17a,(int)((ulong)*(undefined4 *)0x17a >> 0x10),iVar10,
                       uVar7);
    *(undefined2 *)0x1a2 = uVar8;
    if (0x7fff < *(uint *)0x1a0) goto LAB_0025_2074;
    if (*(int *)0x1a2 < 0) goto LAB_0025_20cd;
    uVar6 = DEPG02_18_JUL_83_0002
                      ((int)param_1,uVar5,0,0,(int)*(undefined4 *)0x18e,
                       (int)((ulong)*(undefined4 *)0x18e >> 0x10),0,0,(int)*(undefined4 *)0x18a,
                       (int)((ulong)*(undefined4 *)0x18a >> 0x10),iVar10,uVar7);
    *(uint *)0x1a0 = uVar6;
    if (uVar6 < 0x8000) {
      uVar5 = (undefined2)((ulong)*(undefined4 *)(iVar10 + 2) >> 0x10);
      iVar4 = (int)*(undefined4 *)(iVar10 + 2);
      *(int *)0x192 = iVar4;
      *(undefined2 *)0x194 = uVar5;
      *(int *)0x196 = iVar4 + 0x1c;
      *(undefined2 *)0x198 = uVar5;
      uVar1 = *(undefined4 *)0x192;
      *(int *)0x19a = (int)uVar1 + 0x18;
      *(undefined2 *)0x19c = (int)((ulong)uVar1 >> 0x10);
      uVar1 = *param_5;
      if ((int)((ulong)uVar1 >> 0x10) + ((uint)uVar1 >> 4) == iVar11 + (uVar9 >> 4) &&
          ((byte)uVar1 & 0xf) == ((byte)param_7 & 0xf)) {
        puVar2 = (undefined2 *)*(undefined4 *)0x196;
        cVar3 = DEFI06_01_MAY_84_0315
                          (((undefined2 *)puVar2)[1],*puVar2,iVar10,uVar7,(int)*(undefined4 *)0x182,
                           (int)((ulong)*(undefined4 *)0x182 >> 0x10));
        *(char *)0x1db = cVar3;
        uVar5 = (undefined2)((ulong)param_5 >> 0x10);
        if (cVar3 == -1) {
          uVar1 = *(undefined4 *)0x182;
          *(int *)param_5 = (int)uVar1;
          *(undefined2 *)((int)(undefined4 *)param_5 + 2) = (int)((ulong)uVar1 >> 0x10);
          uVar8 = (undefined2)((ulong)*(undefined4 *)0x186 >> 0x10);
          uVar5 = (undefined2)*(undefined4 *)0x186;
        }
        else {
          uVar1 = *(undefined4 *)0x18a;
          *(int *)param_5 = (int)uVar1;
          *(undefined2 *)((int)(undefined4 *)param_5 + 2) = (int)((ulong)uVar1 >> 0x10);
          uVar8 = (undefined2)((ulong)*(undefined4 *)0x18e >> 0x10);
          uVar5 = (undefined2)*(undefined4 *)0x18e;
        }
        *param_3 = uVar5;
        ((undefined2 *)param_3)[1] = uVar8;
      }
      uVar1 = *param_4;
      if ((int)((ulong)uVar1 >> 0x10) + ((uint)uVar1 >> 4) == iVar11 + (uVar9 >> 4) &&
          ((byte)uVar1 & 0xf) == ((byte)param_7 & 0xf)) {
        puVar2 = (undefined2 *)*(undefined4 *)0x19a;
        cVar3 = DEFI06_01_MAY_84_0315
                          (((undefined2 *)puVar2)[1],*puVar2,iVar10,uVar7,(int)*(undefined4 *)0x18a,
                           (int)((ulong)*(undefined4 *)0x18a >> 0x10));
        *(char *)0x1db = cVar3;
        uVar7 = (undefined2)((ulong)param_4 >> 0x10);
        if (cVar3 == -1) {
          uVar1 = *(undefined4 *)0x18a;
          *(int *)param_4 = (int)uVar1;
          *(undefined2 *)((int)(undefined4 *)param_4 + 2) = (int)((ulong)uVar1 >> 0x10);
          uVar5 = (undefined2)((ulong)*(undefined4 *)0x18e >> 0x10);
          uVar7 = (undefined2)*(undefined4 *)0x18e;
        }
        else {
          uVar1 = *(undefined4 *)0x182;
          *(int *)param_4 = (int)uVar1;
          *(undefined2 *)((int)(undefined4 *)param_4 + 2) = (int)((ulong)uVar1 >> 0x10);
          uVar5 = (undefined2)((ulong)*(undefined4 *)0x186 >> 0x10);
          uVar7 = (undefined2)*(undefined4 *)0x186;
        }
        *param_2 = uVar7;
        ((undefined2 *)param_2)[1] = uVar5;
      }
      return 2;
    }
    uVar16 = (undefined2)((ulong)*(undefined4 *)0x18e >> 0x10);
    uVar5 = (undefined2)*(undefined4 *)0x18e;
    uVar15 = (undefined2)((ulong)*(undefined4 *)0x18a >> 0x10);
    uVar8 = (undefined2)*(undefined4 *)0x18a;
  }
  DEPG05_20_JUL_83_0002(uVar8,uVar15,uVar5,uVar16,iVar10,uVar7);
LAB_0025_20cd:
  return *(int *)0x1a0;
}


// ---- DEDISC_20_DEC_84_2203 @ 0025:2203

int __stdcall16far
DEDISC_20_DEC_84_2203
          (undefined2 *param_1,undefined2 *param_2,undefined4 *param_3,undefined4 *param_4,
          undefined4 param_5,undefined4 *param_6,undefined4 *param_7,undefined4 param_8,
          undefined2 param_9,undefined2 param_10,undefined4 param_11,undefined4 param_12)

{
  undefined4 uVar1;
  undefined2 uVar2;
  int iVar3;
  undefined4 *puVar4;
  undefined4 *puVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 uVar9;
  undefined2 uVar10;
  int iVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  bool bVar19;
  undefined2 uVar8;
  undefined2 uVar14;
  undefined2 uVar15;
  undefined2 uVar16;
  undefined2 uVar17;
  undefined2 uVar18;
  
  uVar2 = DAT_0025_0000;
  uVar9 = (undefined2)((ulong)param_6 >> 0x10);
  puVar4 = (undefined4 *)param_6;
  *(undefined2 *)param_6 = 0;
  *(undefined2 *)((int)puVar4 + 2) = 0;
  uVar10 = (undefined2)((ulong)param_7 >> 0x10);
  puVar5 = (undefined4 *)param_7;
  *(undefined2 *)param_7 = 0;
  *(undefined2 *)((int)puVar5 + 2) = 0;
  bVar19 = param_11._2_2_ == 0 && (uint)param_11 == 0;
  iVar6 = (int)param_8;
  iVar11 = (int)((ulong)param_8 >> 0x10);
  if (param_11._2_2_ != 0 || (uint)param_11 != 0) {
    iVar3 = iVar6;
    DEWRUT_26_JUN_84_0682(iVar6,iVar11,(uint)param_11,param_11._2_2_);
    *(int *)0x1a4 = iVar3;
    *(int *)0x1a6 = iVar11;
    bVar19 = iVar11 == 0 && iVar3 == 0;
  }
  if (bVar19) {
LAB_0025_241b:
    iVar3 = 2;
  }
  else {
    uVar12 = (undefined2)((ulong)*(undefined4 *)0x1a4 >> 0x10);
    iVar3 = (int)*(undefined4 *)0x1a4;
    uVar7 = (undefined2)param_12;
    uVar13 = (undefined2)((ulong)param_12 >> 0x10);
    uVar8 = (undefined2)param_5;
    uVar14 = (undefined2)((ulong)param_5 >> 0x10);
    uVar15 = (undefined2)((ulong)param_2 >> 0x10);
    uVar16 = (undefined2)((ulong)param_4 >> 0x10);
    uVar17 = (undefined2)((ulong)param_1 >> 0x10);
    uVar18 = (undefined2)((ulong)param_3 >> 0x10);
    if ((*(char *)(iVar3 + 4) == '\x03') && (*(char *)(iVar3 + 0xb) == '\x03')) {
      iVar3 = FUN_0025_1f29(uVar8,uVar14,(undefined2 *)param_1,uVar17,(undefined2 *)param_2,uVar15,
                            (undefined4 *)param_3,uVar18,(undefined4 *)param_4,uVar16,iVar6,iVar11,
                            (uint)param_11,param_11._2_2_,uVar7,uVar13);
    }
    else {
      *(undefined2 *)0x1ac = 0;
      *(undefined2 *)0x1ae = 0;
      *(undefined2 *)0x1b0 = 0;
      *(undefined2 *)0x1b2 = 0;
      *(undefined2 *)0x1b4 = 0;
      *(undefined2 *)0x1b6 = 0;
      if (*(char *)((int)*(undefined4 *)0x1a4 + 4) != '\x03') goto LAB_0025_2308;
      iVar3 = DEDISC_20_DEC_84_0fe7
                        (puVar4,uVar9,puVar5,uVar10,iVar6,iVar11,(uint)param_11,param_11._2_2_,uVar7
                         ,uVar13);
      *(int *)0x1ba = iVar3;
LAB_0025_22d6:
      if (-1 < iVar3) {
        iVar3 = DEPG02_18_JUL_83_0002
                          (uVar8,uVar14,0,0,(int)*param_6,(int)((ulong)*param_6 >> 0x10),0,0,
                           (int)*param_7,(int)((ulong)*param_7 >> 0x10),uVar7,uVar13);
        *(int *)0x1ba = iVar3;
LAB_0025_2306:
        if (iVar3 < 0) {
          return iVar3;
        }
LAB_0025_2308:
        *(undefined2 *)0x1ac = 0;
        *(undefined2 *)0x1ae = 0;
        *(undefined2 *)0x1b0 = 0;
        *(undefined2 *)0x1b2 = 0;
        *(undefined2 *)0x1b4 = 0;
        *(undefined2 *)0x1b6 = 0;
        if (*(char *)((int)*(undefined4 *)0x1a4 + 0xb) != '\x03') goto LAB_0025_2383;
        iVar3 = DEDISC_20_DEC_84_0fe7
                          (puVar4,uVar9,puVar5,uVar10,iVar6,iVar11,(uint)param_11,param_11._2_2_,
                           uVar7,uVar13);
        *(int *)0x1ba = iVar3;
        if (-1 < iVar3) goto code_r0x00252353;
        goto LAB_0025_22d6;
      }
    }
  }
  return iVar3;
code_r0x00252353:
  iVar3 = DEPG02_18_JUL_83_0002
                    (uVar8,uVar14,0,0,(int)*param_6,(int)((ulong)*param_6 >> 0x10),0,0,(int)*param_7
                     ,(int)((ulong)*param_7 >> 0x10),uVar7,uVar13);
  *(int *)0x1ba = iVar3;
  if (-1 < iVar3) {
LAB_0025_2383:
    uVar1 = *param_4;
    if ((int)((ulong)uVar1 >> 0x10) + ((uint)uVar1 >> 4) == param_11._2_2_ + ((uint)param_11 >> 4)
        && ((byte)uVar1 & 0xf) == ((byte)param_11 & 0xf)) {
      uVar1 = *param_6;
      *param_2 = (int)uVar1;
      ((undefined2 *)param_2)[1] = (int)((ulong)uVar1 >> 0x10);
      uVar1 = *param_7;
      *(int *)param_4 = (int)uVar1;
      *(undefined2 *)((int)(undefined4 *)param_4 + 2) = (int)((ulong)uVar1 >> 0x10);
    }
    uVar1 = *param_3;
    if ((int)((ulong)uVar1 >> 0x10) + ((uint)uVar1 >> 4) == param_11._2_2_ + ((uint)param_11 >> 4)
        && ((byte)uVar1 & 0xf) == ((byte)param_11 & 0xf)) {
      uVar1 = *param_6;
      *param_1 = (int)uVar1;
      ((undefined2 *)param_1)[1] = (int)((ulong)uVar1 >> 0x10);
      uVar1 = *param_7;
      *(int *)param_3 = (int)uVar1;
      *(undefined2 *)((int)(undefined4 *)param_3 + 2) = (int)((ulong)uVar1 >> 0x10);
    }
    goto LAB_0025_241b;
  }
  goto LAB_0025_2306;
}


