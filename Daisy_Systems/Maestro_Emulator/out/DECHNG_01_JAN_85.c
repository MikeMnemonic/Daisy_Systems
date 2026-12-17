// ---- DECHNG_01_JAN_85_0002 @ 0011:0002

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far
DECHNG_01_JAN_85_0002
          (undefined2 *param_1,int *param_2,int *param_3,int *param_4,int *param_5,int *param_6,
          int param_7,undefined4 param_8,undefined4 param_9)

{
  char *pcVar1;
  undefined4 uVar2;
  undefined2 uVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  char *pcVar7;
  undefined2 uVar8;
  bool bVar9;
  
  uVar3 = _UNK_0011_0000;
  bVar9 = param_9._2_2_ == 0 && (int)param_9 == 0;
  if (param_9._2_2_ != 0 || (int)param_9 != 0) {
    bVar9 = param_8._2_2_ == 0 && (int)param_8 == 0;
  }
  if ((bVar9) || (param_7 == 0)) {
    return 0xffff;
  }
  if (param_6._2_2_ == 0 && (int *)param_6 == (int *)0x0) {
    return 0xffff;
  }
  if (param_4._2_2_ == 0 && (int *)param_4 == (int *)0x0) {
    return 0xffff;
  }
  if (param_5._2_2_ == 0 && (int *)param_5 == (int *)0x0) {
    return 0xffff;
  }
  if (param_3._2_2_ == 0 && (int *)param_3 == (int *)0x0) {
    return 0xffff;
  }
  if (param_2._2_2_ == 0 && (int *)param_2 == (int *)0x0) {
    return 0xffff;
  }
  *param_6 = 0;
  ((int *)param_6)[1] = 0;
  *param_5 = 0;
  *param_4 = 0;
  *param_3 = 0;
  ((int *)param_3)[1] = 0;
  *param_2 = 0;
  iVar4 = UTSYM1_0002(2,uVar3,(int)param_9,param_9._2_2_,param_7,(int)param_8,param_8._2_2_);
  *(int *)0x8 = iVar4;
  if (iVar4 != 2) {
    return 0xffff;
  }
  *param_1 = *(undefined2 *)((int)param_9 + 0xc);
  iVar4 = *(int *)((int)param_9 + 4);
  uVar2 = *(undefined4 *)0x2;
  *(int *)0x2 = (int)uVar2 + iVar4;
  *(undefined2 *)0x4 = (int)((ulong)uVar2 >> 0x10);
  iVar4 = *(int *)((int)param_9 + 6) - iVar4;
  bVar9 = iVar4 == 0;
  *(int *)0x6 = iVar4;
  pcVar7 = (char *)(char *)*(undefined4 *)0x2;
  do {
    iVar5 = iVar4;
    iVar4 = iVar5;
    if (iVar5 == 0) goto LAB_0011_00dc;
    do {
      if (iVar4 == 0) break;
      iVar4 = iVar4 + -1;
      pcVar1 = pcVar7;
      pcVar7 = pcVar7 + 1;
      bVar9 = *pcVar1 == ' ';
    } while (bVar9);
  } while (bVar9);
  iVar5 = iVar5 - iVar4;
LAB_0011_00dc:
  *(int *)0x0 = iVar5 + -1;
  if (iVar5 + -1 == -1) {
    return 0xfffa;
  }
  uVar8 = (undefined2)((ulong)*(undefined4 *)0x2 >> 0x10);
  iVar4 = *(int *)0x0;
  pcVar7 = (char *)((int)*(undefined4 *)0x2 + iVar4);
  *(int *)0x2 = (int)pcVar7;
  *(undefined2 *)0x4 = uVar8;
  iVar4 = *(int *)0x6 - iVar4;
  bVar9 = iVar4 == 0;
  *(int *)0x6 = iVar4;
  do {
    iVar5 = iVar4;
    iVar4 = iVar5;
    if (iVar5 == 0) goto LAB_0011_0110;
    do {
      if (iVar4 == 0) break;
      iVar4 = iVar4 + -1;
      pcVar1 = pcVar7;
      pcVar7 = pcVar7 + 1;
      bVar9 = *pcVar1 == '\0';
    } while (!bVar9);
  } while (!bVar9);
  iVar5 = iVar5 - iVar4;
LAB_0011_0110:
  iVar5 = iVar5 + -1;
  *(int *)0x0 = iVar5;
  if (iVar5 != -1) {
    *(int *)0x6 = iVar5;
  }
  iVar4 = *(int *)0x6;
  pcVar7 = (char *)((int)*(undefined4 *)0x2 + iVar4 + -1);
  bVar9 = pcVar7 == (char *)0x0;
  if (iVar4 != 0) {
    do {
      if (iVar4 == 0) break;
      iVar4 = iVar4 + -1;
      pcVar1 = pcVar7;
      pcVar7 = pcVar7 + -1;
      bVar9 = *pcVar1 == ' ';
    } while (bVar9);
    if (!bVar9) goto LAB_0011_0133;
  }
  iVar4 = iVar4 + -1;
LAB_0011_0133:
  *(int *)0x0 = iVar4;
  if (iVar4 != -1) {
    *(int *)0x6 = iVar4 + 1;
  }
  if (*(char *)((int)*(undefined4 *)0x2 + *(int *)0x6 + -1) == ':') {
    return 0xfffa;
  }
  iVar5 = (int)((ulong)*(undefined4 *)0x2 >> 0x10);
  pcVar7 = (char *)(char *)*(undefined4 *)0x2;
  *param_6 = (int)pcVar7;
  ((int *)param_6)[1] = iVar5;
  bVar9 = false;
  iVar4 = *(int *)0x6;
  do {
    iVar6 = iVar4;
    iVar4 = iVar6;
    if (iVar6 == 0) goto LAB_0011_017b;
    do {
      if (iVar4 == 0) break;
      iVar4 = iVar4 + -1;
      pcVar1 = pcVar7;
      pcVar7 = pcVar7 + 1;
      bVar9 = *pcVar1 == ':';
    } while (!bVar9);
  } while (!bVar9);
  iVar6 = iVar6 - iVar4;
LAB_0011_017b:
  *(int *)0x0 = iVar6 + -1;
  bVar9 = iVar6 + -1 == -1;
  if (bVar9) {
    iVar4 = *(int *)0x6;
    *param_5 = iVar4;
    pcVar7 = (char *)(char *)*(undefined4 *)0x2;
    bVar9 = true;
    do {
      iVar5 = iVar4;
      iVar4 = iVar5;
      if (iVar5 == 0) goto LAB_0011_01a1;
      do {
        if (iVar4 == 0) break;
        iVar4 = iVar4 + -1;
        pcVar1 = pcVar7;
        pcVar7 = pcVar7 + 1;
        bVar9 = *pcVar1 == ' ';
      } while (!bVar9);
    } while (!bVar9);
    iVar5 = iVar5 - iVar4;
LAB_0011_01a1:
    *param_4 = iVar5 + -1;
    *param_2 = -1;
  }
  else {
    iVar4 = *(int *)0x0;
    *param_5 = iVar4;
    pcVar7 = (char *)(char *)*(undefined4 *)0x2;
    do {
      iVar5 = iVar4;
      iVar4 = iVar5;
      if (iVar5 == 0) goto LAB_0011_01ce;
      do {
        if (iVar4 == 0) break;
        iVar4 = iVar4 + -1;
        pcVar1 = pcVar7;
        pcVar7 = pcVar7 + 1;
        bVar9 = *pcVar1 == ' ';
      } while (!bVar9);
    } while (!bVar9);
    iVar5 = iVar5 - iVar4;
LAB_0011_01ce:
    *param_4 = iVar5 + -1;
    uVar2 = *(undefined4 *)0x2;
    iVar4 = *(int *)0x0;
    *param_3 = (int)uVar2 + iVar4 + 1;
    ((int *)param_3)[1] = (int)((ulong)uVar2 >> 0x10);
    *param_2 = (*(int *)0x6 - iVar4) + -1;
  }
  return 2;
}


// ---- FUN_0011_0200 @ 0011:0200

uint FUN_0011_0200(undefined4 param_1,undefined4 param_2)

{
  int iVar1;
  uint uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_DS;
  
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  uVar3 = (undefined2)param_2;
  iVar1 = DEIDSH_17_JAN_84_0430(0xe,unaff_DS,uVar3,uVar4);
  *(int *)0x1a = iVar1;
  if (iVar1 < 2) goto LAB_0011_035e;
  iVar1 = (int)param_1;
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  if (*(int *)((int)*(undefined4 *)0xe + 0x27) == 1) {
    *(undefined2 *)0x12 = *(undefined2 *)(iVar1 + 8);
    *(undefined2 *)0x14 = *(undefined2 *)(iVar1 + 10);
  }
  else {
    uVar2 = DEOB09_12_JUL_83_0002(0x12,unaff_DS,iVar1,uVar5,uVar3,uVar4);
    *(uint *)0x1a = uVar2;
    if (0x7fff < uVar2) {
      return uVar2;
    }
  }
  uVar2 = *(uint *)0x12;
  *(uint *)0xa = uVar2;
  *(undefined2 *)0xc = *(undefined2 *)0x14;
  uVar5 = (undefined2)((ulong)*(undefined4 *)0xe >> 0x10);
  iVar1 = (int)*(undefined4 *)0xe;
  if (uVar2 < *(uint *)(iVar1 + 0xc)) {
    uVar2 = *(int *)(iVar1 + 0x27) * 0x1e;
    if (uVar2 < *(uint *)0xa) {
LAB_0011_02ab:
      *(int *)0xa = *(int *)0xa - uVar2;
    }
    else {
      *(undefined2 *)0xa = 0;
    }
  }
  else {
    uVar5 = (undefined2)((ulong)*(undefined4 *)0xe >> 0x10);
    iVar1 = (int)*(undefined4 *)0xe;
    if (*(int *)(iVar1 + 0x27) * 0x1e < *(int *)0xa - *(int *)(iVar1 + 0xc)) {
      uVar2 = *(int *)(iVar1 + 0x27) * 0x1e;
      goto LAB_0011_02ab;
    }
    *(undefined2 *)0xa = *(undefined2 *)((int)*(undefined4 *)0xe + 0xc);
  }
  uVar5 = (undefined2)((ulong)*(undefined4 *)0xe >> 0x10);
  iVar1 = (int)*(undefined4 *)0xe;
  if (*(uint *)0xc < *(uint *)(iVar1 + 0xe)) {
    uVar2 = *(int *)(iVar1 + 0x27) * 0x14;
    if (uVar2 < *(uint *)0xc) {
LAB_0011_0302:
      *(int *)0xc = *(int *)0xc - uVar2;
    }
    else {
      *(undefined2 *)0xc = 0;
    }
  }
  else {
    uVar5 = (undefined2)((ulong)*(undefined4 *)0xe >> 0x10);
    iVar1 = (int)*(undefined4 *)0xe;
    if (*(int *)(iVar1 + 0x27) * 0x14 < *(int *)0xc - *(int *)(iVar1 + 0xe)) {
      uVar2 = *(int *)(iVar1 + 0x27) * 0x14;
      goto LAB_0011_0302;
    }
    *(undefined2 *)0xc = *(undefined2 *)((int)*(undefined4 *)0xe + 0xe);
  }
  iVar1 = DESCR1_06_MAR_84_0a22(*(undefined2 *)0xc,*(undefined2 *)0xa,uVar3,uVar4);
  *(int *)0x1a = iVar1;
  if (1 < iVar1) {
    uVar3 = DESCR1_06_MAR_84_0ab0(*(undefined2 *)0x14,*(undefined2 *)0x12,uVar3,uVar4);
    *(undefined2 *)0x1a = uVar3;
  }
  uVar2 = SYSL_0090((int)*(undefined4 *)0xe,(int)((ulong)*(undefined4 *)0xe >> 0x10));
  if ((0x7fff < uVar2) && (1 < *(int *)0x1a)) {
    return 0xfeca;
  }
LAB_0011_035e:
  return *(uint *)0x1a;
}


// ---- FUN_0011_0365 @ 0011:0365

undefined2 FUN_0011_0365(undefined4 param_1)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined4 uVar3;
  undefined1 *puVar4;
  uint uVar5;
  undefined2 uVar6;
  int iVar7;
  undefined1 *puVar8;
  undefined1 *puVar9;
  undefined2 uVar10;
  undefined2 unaff_DS;
  
  uVar10 = (undefined2)((ulong)param_1 >> 0x10);
  iVar7 = (int)param_1;
  uVar3 = *(undefined4 *)(iVar7 + 2);
  *(undefined2 *)0x244 = (int)uVar3;
  *(undefined2 *)0x246 = (int)((ulong)uVar3 >> 0x10);
  uVar5 = DEPAG1_08_JAN_85_0145((uint)(byte)((ulong)uVar3 >> 8) << 8,iVar7,uVar10);
  *(uint *)0x24a = uVar5;
  if (uVar5 < 0x8000) {
    uVar6 = DEIDSH_17_JAN_84_081b(0,0,*(undefined2 *)0x238,iVar7,uVar10);
    *(undefined2 *)0x24a = uVar6;
    uVar6 = DESCR1_06_MAR_84_022b(0x23a,unaff_DS,iVar7,uVar10);
    *(undefined2 *)0x24a = uVar6;
    uVar10 = DESING_18_JAN_85_04c0(iVar7,uVar10);
    *(undefined2 *)0x24a = uVar10;
    puVar8 = (undefined1 *)0x28;
    puVar4 = (undefined1 *)*(undefined4 *)0x24;
    puVar9 = (undefined1 *)puVar4;
    for (iVar7 = 0x10e; iVar7 != 0; iVar7 = iVar7 + -1) {
      puVar2 = puVar9;
      puVar9 = puVar9 + 1;
      puVar1 = puVar8;
      puVar8 = puVar8 + 1;
      *puVar2 = *puVar1;
    }
    *(undefined1 *)((int)*(undefined4 *)0x244 + 4) = 0xff;
    uVar10 = 2;
  }
  else {
    uVar6 = DEHK03_29_MAY_84_062b(iVar7,uVar10);
    *(undefined2 *)0x248 = uVar6;
    if ((*(int *)0x24a != -0x278) && (*(int *)0x24a != -0x1db)) {
      uVar10 = DESAVE_07_JAN_85_06d8(iVar7,uVar10);
      *(undefined2 *)0x248 = uVar10;
    }
    uVar10 = *(undefined2 *)0x24a;
  }
  return uVar10;
}


// ---- FUN_0011_040b @ 0011:040b

void FUN_0011_040b(char param_1,int param_2,undefined2 param_3,undefined2 param_4,undefined4 param_5
                  ,undefined4 param_6)

{
  int iVar1;
  int iVar2;
  undefined2 unaff_DS;
  
  do {
    do {
      iVar2 = (int)((ulong)param_5 >> 0x10);
      iVar1 = (int)param_5;
      DEFI07_31_OCT_83_0002(param_3,param_4,iVar1,iVar2,(int)param_6,(int)((ulong)param_6 >> 0x10));
      param_5 = CONCAT22(iVar2,iVar1);
      if (iVar2 == 0 && iVar1 == 0) {
        return;
      }
      iVar1 = *(int *)(iVar1 + *(int *)(iVar1 + 0x14) * *(int *)(iVar1 + 0x12) * 2 + 0x16);
      *(int *)0x24c = iVar1;
      if ((param_1 == '\0') && (iVar1 == -1)) {
        return;
      }
    } while ((param_1 != -1) || (*(int *)0x24c == -1));
    if (param_2 == *(int *)0x24c) {
      return;
    }
  } while (param_2 != -1);
  return;
}


// ---- DECHNG_01_JAN_85_047b @ 0011:047b

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far
DECHNG_01_JAN_85_047b(undefined1 *param_1,undefined2 param_2,undefined4 param_3,undefined4 param_4)

{
  undefined4 uVar1;
  uint uVar2;
  undefined2 uVar3;
  int iVar4;
  undefined1 *puVar5;
  undefined2 uVar6;
  
  uVar3 = _UNK_0011_0000;
  uVar1 = *(undefined4 *)((int)param_4 + 2);
  uVar6 = (undefined2)((ulong)uVar1 >> 0x10);
  iVar4 = (int)uVar1;
  *(int *)0x24e = iVar4;
  *(undefined2 *)0x250 = uVar6;
  uVar1 = *(undefined4 *)(iVar4 + 0x7a);
  uVar6 = (undefined2)((ulong)uVar1 >> 0x10);
  iVar4 = (int)uVar1;
  *(int *)0x252 = iVar4;
  *(undefined2 *)0x254 = uVar6;
  *(undefined2 *)(iVar4 + 0xc) = 0xffff;
  uVar2 = SYML_0090(0x256,uVar3,param_2,param_2,(int)param_3,(int)((ulong)param_3 >> 0x10),iVar4,
                    uVar6);
  *(uint *)0x25a = uVar2;
  if (uVar2 < 0x8000) {
    uVar6 = (undefined2)((ulong)*(undefined4 *)0x252 >> 0x10);
    puVar5 = (undefined1 *)(undefined1 *)*(undefined4 *)0x252;
    UTARI2_0002(*(undefined2 *)(puVar5 + 4),(int)*(undefined4 *)0x256,
                (int)((ulong)*(undefined4 *)0x256 >> 0x10));
    *(undefined2 *)0x256 = puVar5;
    *(undefined2 *)0x258 = uVar6;
    *param_1 = *puVar5;
    uVar3 = 2;
  }
  else {
    uVar3 = 0xfe8c;
  }
  return uVar3;
}


// ---- FUN_0011_04f4 @ 0011:04f4

undefined2
FUN_0011_04f4(int *param_1,char *param_2,undefined2 param_3,undefined4 param_4,undefined4 param_5,
             undefined4 param_6)

{
  char *pcVar1;
  int iVar2;
  char *pcVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 unaff_DS;
  bool bVar6;
  
  iVar2 = DECHNG_01_JAN_85_047b
                    (0x304,unaff_DS,param_3,(int)param_4,(int)((ulong)param_4 >> 0x10),(int)param_6,
                     (int)((ulong)param_6 >> 0x10));
  *(int *)0x260 = iVar2;
  if (-1 < iVar2) {
    iVar4 = (int)((ulong)param_5 >> 0x10);
    iVar2 = (int)param_5;
    FUN_0011_040b(0,0,*(undefined2 *)0x304,2,0,0,iVar2,iVar4);
    *(int *)0x25c = iVar2;
    *(int *)0x25e = iVar4;
    if (iVar4 != 0 || iVar2 != 0) {
      uVar5 = (undefined2)((ulong)param_2 >> 0x10);
      pcVar3 = (char *)param_2;
      DEEX02_12_JUL_83_0002
                ((int *)param_1,(int)((ulong)param_1 >> 0x10),pcVar3,uVar5,(int)*(undefined4 *)0x25c
                 ,(int)((ulong)*(undefined4 *)0x25c >> 0x10));
      if (*param_1 == 0) {
        return 0xfe45;
      }
      bVar6 = false;
      iVar2 = *param_1;
      do {
        iVar4 = iVar2;
        iVar2 = iVar4;
        if (iVar4 == 0) goto LAB_0011_057d;
        do {
          if (iVar2 == 0) break;
          iVar2 = iVar2 + -1;
          pcVar1 = pcVar3;
          pcVar3 = pcVar3 + 1;
          bVar6 = *pcVar1 == ' ';
        } while (bVar6);
      } while (bVar6);
      iVar4 = iVar4 - iVar2;
LAB_0011_057d:
      if (iVar4 == 0) {
        return 0xfe43;
      }
      return 2;
    }
  }
  return 0xfe44;
}


// ---- FUN_0011_058f @ 0011:058f

undefined2
FUN_0011_058f(undefined2 param_1,undefined2 param_2,undefined4 param_3,undefined4 param_4)

{
  undefined2 uVar1;
  undefined2 uVar2;
  int iVar3;
  undefined2 uVar4;
  int iVar5;
  undefined2 unaff_DS;
  
  *(undefined2 *)0x266 = 0;
  *(undefined2 *)0x268 = 0;
  uVar4 = (undefined2)((ulong)param_4 >> 0x10);
  uVar2 = (undefined2)param_4;
  iVar5 = (int)((ulong)param_3 >> 0x10);
  iVar3 = (int)param_3;
  DEFI02_31_OCT_83_00a4(param_2,iVar3,iVar5,0x262,unaff_DS,7,uVar2,uVar4);
  *(int *)0x266 = iVar3;
  *(int *)0x268 = iVar5;
  if (iVar5 != 0 || iVar3 != 0) {
    uVar1 = FUN_0011_0200((int)*(undefined4 *)0x266,(int)((ulong)*(undefined4 *)0x266 >> 0x10),uVar2
                          ,uVar4);
    *(undefined2 *)0x26a = uVar1;
    DEDR01_06_JAN_84_0002
              (param_1,(int)*(undefined4 *)0x266,(int)((ulong)*(undefined4 *)0x266 >> 0x10),uVar2,
               uVar4);
  }
  uVar2 = CONCAT11((char)((*(uint *)0x268 | *(uint *)0x266) >> 8),0xff);
  if ((*(uint *)0x268 | *(uint *)0x266) == 0) {
    uVar2 = 0x100;
  }
  return uVar2;
}


// ---- FUN_0011_05fa @ 0011:05fa

undefined2
FUN_0011_05fa(undefined2 *param_1,undefined2 *param_2,int *param_3,undefined2 *param_4,
             undefined4 *param_5,undefined4 param_6)

{
  char *pcVar1;
  undefined4 uVar2;
  undefined1 *puVar3;
  byte bVar4;
  uint uVar5;
  int iVar6;
  undefined1 *puVar7;
  byte bVar8;
  int iVar9;
  int iVar10;
  undefined2 *puVar11;
  undefined1 *puVar12;
  char *pcVar13;
  undefined2 uVar14;
  undefined2 uVar15;
  undefined2 uVar16;
  undefined2 unaff_DS;
  undefined1 uVar17;
  byte bVar18;
  bool bVar19;
  
  uVar14 = (undefined2)((ulong)param_6 >> 0x10);
  iVar10 = (int)param_6;
  uVar2 = *(undefined4 *)(iVar10 + 2);
  *(undefined2 *)0x272 = (int)uVar2;
  *(undefined2 *)0x274 = (int)((ulong)uVar2 >> 0x10);
  uVar15 = (undefined2)((ulong)param_4 >> 0x10);
  puVar11 = (undefined2 *)param_4;
  *param_4 = 0;
  puVar11[1] = 0;
  *param_3 = 0;
  uVar5 = DEFI22_08_MAY_84_0267
                    (0x201,0x276,unaff_DS,(undefined4 *)param_5,(int)((ulong)param_5 >> 0x10),0,0,
                     *(undefined2 *)((int)*(undefined4 *)0x272 + 0x28),
                     (int)*(undefined4 *)0x272 + 0x20,(int)((ulong)*(undefined4 *)0x272 >> 0x10),
                     iVar10,uVar14);
  *(uint *)0x27e = uVar5;
  if (uVar5 < 0x8000) {
    *(undefined2 *)0x270 = 0x14;
    iVar6 = FUN_0011_04f4(0x270,unaff_DS,0x305,unaff_DS,3,0x331,unaff_DS,(int)*param_5,
                          (int)((ulong)*param_5 >> 0x10),iVar10,uVar14);
    *(int *)0x27e = iVar6;
    bVar19 = iVar6 == 2;
    if (1 < iVar6) {
      pcVar13 = (char *)0x305;
      iVar6 = *(int *)0x270;
      do {
        iVar9 = iVar6;
        iVar6 = iVar9;
        if (iVar9 == 0) goto LAB_0011_06a0;
        do {
          if (iVar6 == 0) break;
          iVar6 = iVar6 + -1;
          pcVar1 = pcVar13;
          pcVar13 = pcVar13 + 1;
          bVar19 = *pcVar1 == 'T';
        } while (!bVar19);
      } while (!bVar19);
      iVar9 = iVar9 - iVar6;
LAB_0011_06a0:
      if (iVar9 != 0) {
        return 0xfedb;
      }
    }
    *(undefined1 *)0x31a = 0;
    iVar6 = *(int *)0x27e;
    if (((iVar6 != -0x1bc) && (iVar6 != -0x1bd)) && (bVar19 = iVar6 == 2, 1 < iVar6)) {
      pcVar13 = (char *)0x305;
      iVar6 = *(int *)0x270;
      do {
        iVar9 = iVar6;
        iVar6 = iVar9;
        if (iVar9 == 0) goto LAB_0011_06d9;
        do {
          if (iVar6 == 0) break;
          iVar6 = iVar6 + -1;
          pcVar1 = pcVar13;
          pcVar13 = pcVar13 + 1;
          bVar19 = *pcVar1 == 'N';
        } while (!bVar19);
      } while (!bVar19);
      iVar9 = iVar9 - iVar6;
LAB_0011_06d9:
      uVar17 = 0xff;
      if (iVar9 == 0) {
        uVar17 = 0;
      }
      *(undefined1 *)0x31a = uVar17;
    }
    *(undefined2 *)0x270 = 0x14;
    iVar6 = FUN_0011_04f4(0x270,unaff_DS,0x305,unaff_DS,4,0x334,unaff_DS,(int)*param_5,
                          (int)((ulong)*param_5 >> 0x10),iVar10,uVar14);
    *(int *)0x27e = iVar6;
    bVar18 = 0xff;
    if (iVar6 == -0x1bc) {
      bVar18 = 0;
    }
    bVar8 = 0xff;
    if (iVar6 == -0x1bd) {
      bVar8 = 0;
    }
    bVar4 = 0xff;
    if (iVar6 < 2) {
      bVar4 = 0;
    }
    bVar4 = bVar4 & bVar18 & bVar8;
    *(byte *)0x31b = bVar4;
    uVar17 = (bVar4 & 1) != 0;
    if (!(bool)uVar17) {
      *(undefined2 *)0x270 = 0x14;
      DEEX05_09_MAY_84_0002
                (0x319,unaff_DS,0x270,unaff_DS,0x305,unaff_DS,(int)*param_5,
                 (int)((ulong)*param_5 >> 0x10),iVar10,uVar14);
      if ((((CONCAT11(uVar17,*(undefined1 *)0x319) >> 1 | CONCAT11(uVar17,*(undefined1 *)0x319) << 8
            ) & 0x100) != 0) || (*(int *)0x270 == 0)) {
        return 0xfecf;
      }
    }
    bVar18 = 0;
    *(undefined2 *)0x27e = 2;
    iVar6 = FUN_0011_058f(0x4000,*(undefined2 *)0x270,0x305,unaff_DS,iVar10,uVar14);
    uVar16 = (undefined2)((ulong)param_2 >> 0x10);
    if ((((uint)bVar18 << 7 | iVar6 << 8) & 0x100) == 0) {
      if ((*(byte *)0x31a & 1) == 0) {
        puVar3 = (undefined1 *)*(undefined4 *)(iVar10 + 0x38);
        uVar14 = (undefined2)((ulong)puVar3 >> 0x10);
        puVar7 = (undefined1 *)puVar3;
        *(undefined2 *)0x26c = puVar7;
        *(undefined2 *)0x26e = uVar14;
        *param_4 = puVar7;
        puVar11[1] = uVar14;
        *puVar3 = 0x2d;
        puVar12 = (undefined1 *)0x305;
        for (iVar10 = *(int *)0x270; puVar7 = puVar7 + 1, iVar10 != 0; iVar10 = iVar10 + -1) {
          puVar3 = puVar12;
          puVar12 = puVar12 + 1;
          *puVar7 = *puVar3;
        }
        *param_3 = *(int *)0x270 + 1;
      }
      else {
        uVar5 = DECHNG_01_JAN_85_0002
                          (0x27c,unaff_DS,(undefined2 *)param_1,(int)((ulong)param_1 >> 0x10),
                           (undefined2 *)param_2,uVar16,0x27a,unaff_DS,(int *)param_3,
                           (int)((ulong)param_3 >> 0x10),puVar11,uVar15,*(undefined2 *)0x270,0x305,
                           unaff_DS,(int)*(undefined4 *)(iVar10 + 0xd8),
                           (int)((ulong)*(undefined4 *)(iVar10 + 0xd8) >> 0x10));
        *(uint *)0x27e = uVar5;
        if (0x7fff < uVar5) {
          return 0xfe46;
        }
      }
    }
    else {
      *param_2 = 0x305;
      ((undefined2 *)param_2)[1] = unaff_DS;
      *param_1 = *(undefined2 *)0x270;
    }
    uVar14 = 2;
  }
  else {
    uVar14 = 0xfed0;
  }
  return uVar14;
}


// ---- FUN_0011_0834 @ 0011:0834

uint FUN_0011_0834(undefined2 *param_1,undefined2 *param_2,undefined2 *param_3,undefined2 *param_4,
                  undefined4 *param_5,undefined4 param_6)

{
  undefined1 *puVar1;
  char *pcVar2;
  undefined1 *puVar3;
  undefined4 uVar4;
  undefined1 uVar5;
  uint uVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  undefined1 *puVar10;
  char *pcVar11;
  undefined1 *puVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  undefined2 uVar15;
  undefined2 unaff_DS;
  byte bVar16;
  bool bVar17;
  
  uVar13 = (undefined2)((ulong)param_6 >> 0x10);
  iVar9 = (int)param_6;
  uVar4 = *(undefined4 *)(iVar9 + 2);
  *(undefined2 *)0x282 = (int)uVar4;
  *(undefined2 *)0x284 = (int)((ulong)uVar4 >> 0x10);
  uVar4 = *(undefined4 *)(iVar9 + 0x74);
  *(undefined2 *)0x286 = (int)uVar4;
  *(undefined2 *)0x288 = (int)((ulong)uVar4 >> 0x10);
  uVar14 = (undefined2)((ulong)param_4 >> 0x10);
  *param_4 = 0;
  ((undefined2 *)param_4)[1] = 0;
  *param_3 = 0;
  uVar6 = DEFI22_08_MAY_84_0267
                    (0x202,0x28a,unaff_DS,(undefined4 *)param_5,(int)((ulong)param_5 >> 0x10),0x28e,
                     unaff_DS,*(undefined2 *)((int)*(undefined4 *)0x282 + 0x28),
                     (int)*(undefined4 *)0x282 + 0x20,(int)((ulong)*(undefined4 *)0x282 >> 0x10),
                     iVar9,uVar13);
  *(uint *)0x294 = uVar6;
  if (0x7fff < uVar6) {
    return uVar6;
  }
  *(undefined2 *)0x280 = 0x14;
  iVar7 = FUN_0011_04f4(0x280,unaff_DS,0x31c,unaff_DS,3,0x338,unaff_DS,(int)*param_5,
                        (int)((ulong)*param_5 >> 0x10),iVar9,uVar13);
  *(int *)0x294 = iVar7;
  bVar17 = iVar7 == 2;
  if (iVar7 < 2) {
LAB_0011_08f2:
    *(undefined1 *)0x330 = 0;
    iVar7 = *(int *)0x294;
    if (((iVar7 != -0x1bc) && (iVar7 != -0x1bd)) && (bVar17 = iVar7 == 2, 1 < iVar7)) {
      pcVar11 = (char *)0x31c;
      iVar7 = *(int *)0x280;
      do {
        iVar8 = iVar7;
        iVar7 = iVar8;
        if (iVar8 == 0) goto LAB_0011_091f;
        do {
          if (iVar7 == 0) break;
          iVar7 = iVar7 + -1;
          pcVar2 = pcVar11;
          pcVar11 = pcVar11 + 1;
          bVar17 = *pcVar2 == 'N';
        } while (!bVar17);
      } while (!bVar17);
      iVar8 = iVar8 - iVar7;
LAB_0011_091f:
      uVar5 = 0xff;
      if (iVar8 == 0) {
        uVar5 = 0;
      }
      *(undefined1 *)0x330 = uVar5;
    }
    *(undefined2 *)0x280 = 0x14;
    iVar7 = FUN_0011_04f4(0x280,unaff_DS,0x31c,unaff_DS,4,0x33b,unaff_DS,(int)*param_5,
                          (int)((ulong)*param_5 >> 0x10),iVar9,uVar13);
    *(int *)0x294 = iVar7;
    if ((iVar7 == -0x1bc) || (iVar7 == -0x1bd)) {
      iVar7 = *(int *)0x28e;
      uVar15 = (undefined2)((ulong)*(undefined4 *)0x286 >> 0x10);
      iVar8 = (int)*(undefined4 *)0x286;
      uVar6 = (uint)*(byte *)(iVar8 + iVar7 * 0x1a + 4);
      *(uint *)0x280 = uVar6;
      puVar10 = (undefined1 *)(iVar8 + iVar7 * 0x1a + 5);
      puVar12 = (undefined1 *)0x31c;
      for (; uVar6 != 0; uVar6 = uVar6 - 1) {
        puVar3 = puVar12;
        puVar12 = puVar12 + 1;
        puVar1 = puVar10;
        puVar10 = puVar10 + 1;
        *puVar3 = *puVar1;
      }
      *(undefined2 *)0x294 = 2;
    }
    bVar16 = 0;
    if ((int)*(uint *)0x294 < 0) {
      return *(uint *)0x294;
    }
    iVar7 = FUN_0011_058f(0x4000,*(undefined2 *)0x280,0x31c,unaff_DS,iVar9,uVar13);
    uVar15 = (undefined2)((ulong)param_2 >> 0x10);
    if ((((uint)bVar16 << 7 | iVar7 << 8) & 0x100) == 0) {
      if ((*(byte *)0x330 & 1) == 0) goto LAB_0011_09cf;
      uVar6 = DECHNG_01_JAN_85_0002
                        (0x292,unaff_DS,(undefined2 *)param_1,(int)((ulong)param_1 >> 0x10),
                         (undefined2 *)param_2,uVar15,0x290,unaff_DS,(undefined2 *)param_3,
                         (int)((ulong)param_3 >> 0x10),(undefined2 *)param_4,uVar14,
                         *(undefined2 *)0x280,0x31c,unaff_DS,(int)*(undefined4 *)(iVar9 + 0xd8),
                         (int)((ulong)*(undefined4 *)(iVar9 + 0xd8) >> 0x10));
      *(uint *)0x294 = uVar6;
      if (0x7fff < uVar6) {
        return 0xfe46;
      }
    }
    else {
      *param_2 = 0x31c;
      ((undefined2 *)param_2)[1] = unaff_DS;
      *param_1 = *(undefined2 *)0x280;
    }
    uVar6 = 2;
  }
  else {
    pcVar11 = (char *)0x31c;
    iVar7 = *(int *)0x280;
    do {
      iVar8 = iVar7;
      iVar7 = iVar8;
      if (iVar8 == 0) goto LAB_0011_08e9;
      do {
        if (iVar7 == 0) break;
        iVar7 = iVar7 + -1;
        pcVar2 = pcVar11;
        pcVar11 = pcVar11 + 1;
        bVar17 = *pcVar2 == 'T';
      } while (!bVar17);
    } while (!bVar17);
    iVar8 = iVar8 - iVar7;
LAB_0011_08e9:
    if (iVar8 == 0) goto LAB_0011_08f2;
LAB_0011_09cf:
    uVar6 = 0xfedb;
  }
  return uVar6;
}


// ---- FUN_0011_0a1e @ 0011:0a1e

void FUN_0011_0a1e(undefined4 param_1)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  undefined1 *puVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 unaff_DS;
  
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  uVar8 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 2) >> 0x10);
  iVar5 = (int)*(undefined4 *)(iVar4 + 2);
  *(int *)0x296 = iVar5;
  *(undefined2 *)0x298 = uVar8;
  *(undefined2 *)0x28 = 0x100;
  uVar2 = *(undefined4 *)(iVar5 + 0x6e);
  uVar8 = DEDBX1_11_MAY_84_0002(0x28,unaff_DS,0x2a,unaff_DS,(int)uVar2,(int)((ulong)uVar2 >> 0x10));
  *(undefined2 *)0x29e = uVar8;
  uVar3 = DESCR1_06_MAR_84_00e2(300,unaff_DS,iVar4,uVar7);
  *(uint *)0x29e = uVar3;
  if (0x7fff < uVar3) {
    DEHK07_31_OCT_83_0002(uVar3,iVar4,uVar7);
  }
  uVar3 = DEIDSH_17_JAN_84_0430(0x29a,unaff_DS,iVar4,uVar7);
  *(uint *)0x29e = uVar3;
  if (0x7fff < uVar3) {
    DEHK07_31_OCT_83_0002(uVar3,iVar4,uVar7);
  }
  *(undefined2 *)0x12a = *(undefined2 *)((int)*(undefined4 *)0x29a + 0x27);
  puVar6 = (undefined1 *)0x136;
  for (iVar4 = 0x10e; iVar4 != 0; iVar4 = iVar4 + -1) {
    puVar1 = puVar6;
    puVar6 = puVar6 + 1;
    *puVar1 = 0;
  }
  *(undefined2 *)0x238 = 1;
  return;
}


// ---- FUN_0011_0ab4 @ 0011:0ab4

void FUN_0011_0ab4(undefined2 param_1,undefined4 param_2,int param_3,int param_4,undefined4 param_5,
                  undefined4 param_6)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  int iVar4;
  undefined2 unaff_DS;
  
  iVar2 = (int)((ulong)param_5 >> 0x10);
  uVar1 = (undefined2)param_6;
  uVar3 = (undefined2)((ulong)param_6 >> 0x10);
  if (iVar2 != 0 || (int)param_5 != 0) {
    DEDR01_06_JAN_84_0002(0,(int)param_5,iVar2,uVar1,uVar3);
  }
  if ((param_4 == 0 && param_3 == 0) &&
     (iVar4 = (int)((ulong)param_2 >> 0x10), iVar2 = (int)param_2, iVar4 != 0 || iVar2 != 0)) {
    *(undefined2 *)0x2a0 = 0;
    *(undefined2 *)0x2a2 = 0;
    DEFI02_31_OCT_83_00a4(param_1,iVar2,iVar4,0x2a4,unaff_DS,7,uVar1,uVar3);
    *(int *)0x2a0 = iVar2;
    *(int *)0x2a2 = iVar4;
    DEDR01_06_JAN_84_0002
              (0,(int)*(undefined4 *)0x2a0,(int)((ulong)*(undefined4 *)0x2a0 >> 0x10),uVar1,uVar3);
  }
  return;
}


// ---- FUN_0011_0b2b @ 0011:0b2b

uint FUN_0011_0b2b(undefined2 *param_1,undefined4 *param_2,undefined2 *param_3,undefined4 *param_4,
                  int *param_5,undefined4 param_6)

{
  undefined4 uVar1;
  uint uVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  int iVar10;
  undefined2 unaff_DS;
  
  uVar1 = *(undefined4 *)param_5;
  *(undefined2 *)0x2ac = (int)uVar1;
  *(undefined2 *)0x2ae = (int)((ulong)uVar1 >> 0x10);
  uVar5 = (undefined2)((ulong)param_6 >> 0x10);
  iVar4 = (int)param_6;
  *(int *)0x2a8 = iVar4 + 0x38;
  *(undefined2 *)0x2aa = uVar5;
  uVar2 = DECNFG_21_JUN_84_0239(0x2b0,unaff_DS,0x357,0x33f,unaff_DS,iVar4,uVar5);
  *(uint *)0x2b2 = uVar2;
  if (uVar2 < 0x8000) {
    FUN_0011_0ab4(*param_1,(int)*param_2,(int)((ulong)*param_2 >> 0x10),(int)*param_4,
                  (int)((ulong)*param_4 >> 0x10),(int)*(undefined4 *)param_5,
                  (int)((ulong)*(undefined4 *)param_5 >> 0x10),iVar4,uVar5);
    *param_3 = *(undefined2 *)((int)*(undefined4 *)0x2a8 + 4);
    uVar6 = (undefined2)((ulong)param_4 >> 0x10);
    uVar7 = (undefined2)((ulong)param_3 >> 0x10);
    uVar8 = (undefined2)((ulong)param_2 >> 0x10);
    uVar9 = (undefined2)((ulong)param_1 >> 0x10);
    iVar3 = FUN_0011_05fa((undefined2 *)param_1,uVar9,(undefined4 *)param_2,uVar8,
                          (undefined2 *)param_3,uVar7,(undefined4 *)param_4,uVar6,0x2ac,unaff_DS,
                          iVar4,uVar5);
    *(int *)0x2b2 = iVar3;
    if (iVar3 == -0x130) {
      *param_3 = *(undefined2 *)((int)*(undefined4 *)0x2a8 + 4);
      uVar1 = *(undefined4 *)param_5;
      *(undefined2 *)0x2ac = (int)uVar1;
      *(undefined2 *)0x2ae = (int)((ulong)uVar1 >> 0x10);
      uVar6 = FUN_0011_0834((undefined2 *)param_1,uVar9,(undefined4 *)param_2,uVar8,
                            (undefined2 *)param_3,uVar7,(undefined4 *)param_4,uVar6,0x2ac,unaff_DS,
                            iVar4,uVar5);
      *(undefined2 *)0x2b2 = uVar6;
    }
    uVar2 = *(uint *)0x2b2;
    if (-1 < (int)uVar2) {
      if ((int)((ulong)*(undefined4 *)0x2ac >> 0x10) != 0 || (int)*(undefined4 *)0x2ac != 0) {
        DEDR12_21_DEC_83_0002
                  (0,(int)*(undefined4 *)0x2ac,(int)((ulong)*(undefined4 *)0x2ac >> 0x10),iVar4,
                   uVar5);
      }
      iVar10 = (int)((ulong)*(undefined4 *)0x2ac >> 0x10);
      iVar3 = (int)*(undefined4 *)0x2ac;
      *param_5 = iVar3;
      ((int *)param_5)[1] = iVar10;
      if (iVar10 != 0 || iVar3 != 0) {
        DEDR01_06_JAN_84_0002
                  (*(undefined2 *)0x2b0,(int)*(undefined4 *)param_5,
                   (int)((ulong)*(undefined4 *)param_5 >> 0x10),iVar4,uVar5);
      }
      uVar2 = 2;
    }
  }
  return uVar2;
}


// ---- FUN_0011_0c5d @ 0011:0c5d

int FUN_0011_0c5d(int param_1,undefined4 param_2,int param_3,undefined1 *param_4,undefined4 param_5,
                 undefined4 param_6)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  undefined4 uVar4;
  uint uVar5;
  int iVar6;
  int iVar7;
  undefined1 *puVar8;
  int iVar9;
  undefined1 *puVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  int iVar13;
  undefined2 unaff_DS;
  byte bVar14;
  
  uVar11 = (undefined2)((ulong)param_6 >> 0x10);
  iVar7 = (int)param_6;
  uVar4 = *(undefined4 *)(iVar7 + 2);
  *(undefined2 *)0x2b6 = (int)uVar4;
  *(undefined2 *)0x2b8 = (int)((ulong)uVar4 >> 0x10);
  if (((param_5._2_2_ == 0 && (int)param_5 == 0) && (param_3 == 0)) &&
     (*(int *)*(undefined4 *)0x24 == 0)) {
    return -0x125;
  }
  uVar12 = (undefined2)((ulong)param_4 >> 0x10);
  puVar8 = (undefined1 *)param_4;
  iVar13 = (int)((ulong)param_2 >> 0x10);
  iVar9 = (int)param_2;
  FUN_0011_0ab4(param_1,iVar9,iVar13,puVar8,uVar12,(int)param_5,param_5._2_2_,iVar7,uVar11);
  if (((param_3 == 0) && (iVar13 != 0 || iVar9 != 0)) && (bVar14 = 0, param_1 != 0)) {
    *(undefined2 *)0x2c0 = 2;
    iVar7 = FUN_0011_058f(0,param_1,iVar9,iVar13,iVar7,uVar11);
    if ((((uint)bVar14 << 7 | iVar7 << 8) & 0x100) == 0) {
      *(undefined2 *)0x2c0 = 0xfd94;
    }
  }
  else {
    if (param_3 == 0) {
      puVar1 = (undefined1 *)*(undefined4 *)0x24;
      puVar8 = (undefined1 *)puVar1;
      puVar10 = (undefined1 *)0x136;
      for (iVar6 = 0x10e; iVar6 != 0; iVar6 = iVar6 + -1) {
        puVar3 = puVar10;
        puVar10 = puVar10 + 1;
        puVar2 = puVar8;
        puVar8 = puVar8 + 1;
        *puVar3 = *puVar2;
      }
    }
    else {
      puVar10 = (undefined1 *)0x138;
      for (iVar6 = param_3; iVar6 != 0; iVar6 = iVar6 + -1) {
        puVar2 = puVar10;
        puVar10 = puVar10 + 1;
        puVar1 = puVar8;
        puVar8 = puVar8 + 1;
        *puVar2 = *puVar1;
      }
      *(int *)0x136 = param_3;
    }
    iVar6 = DESAVE_07_JAN_85_0505(iVar7,uVar11);
    *(int *)0x2c0 = iVar6;
    if (iVar6 == 7) {
      return 2;
    }
    if (*(int *)0x2c0 < 0) {
      return *(int *)0x2c0;
    }
    if (param_5._2_2_ == 0 && (int)param_5 == 0) {
      uVar4 = *(undefined4 *)((int)*(undefined4 *)0x2b6 + 0x6e);
      uVar5 = DBXL_0087((int)uVar4,(int)((ulong)uVar4 >> 0x10));
      *(uint *)0x2c0 = uVar5;
      if (0x7fff < uVar5) {
        return -0x216;
      }
      uVar4 = *(undefined4 *)((int)*(undefined4 *)0x2b6 + 0x6e);
      uVar12 = DBXL_006c(*(undefined2 *)0x136,0x138,unaff_DS,(int)uVar4,(int)((ulong)uVar4 >> 0x10))
      ;
      *(undefined2 *)0x2c0 = uVar12;
      *(undefined2 *)((int)*(undefined4 *)0x1c + 8) = 0;
    }
    else {
      uVar4 = *(undefined4 *)((int)*(undefined4 *)0x2b6 + 0x6e);
      iVar6 = DBXL_0075(*(undefined2 *)0x136,0x138,unaff_DS,(int)uVar4,(int)((ulong)uVar4 >> 0x10));
      *(int *)0x2c0 = iVar6;
      if (-1 < iVar6) {
        uVar12 = (undefined2)((ulong)*(undefined4 *)0x1c >> 0x10);
        iVar6 = (int)*(undefined4 *)0x1c;
        uVar12 = DETB11_12_JUL_83_0002(iVar6 + 8,uVar12,0x20,unaff_DS,iVar6,uVar12);
        *(undefined2 *)0x2c0 = uVar12;
      }
      if (*(int *)0x2c0 == 5) {
        puVar8 = (undefined1 *)0x12a;
        puVar1 = (undefined1 *)*(undefined4 *)0x20;
        puVar10 = (undefined1 *)puVar1;
        for (iVar6 = 0xc; iVar6 != 0; iVar6 = iVar6 + -1) {
          puVar3 = puVar10;
          puVar10 = puVar10 + 1;
          puVar2 = puVar8;
          puVar8 = puVar8 + 1;
          *puVar3 = *puVar2;
        }
      }
    }
    if (*(int *)0x2c0 == 0x103) {
      uVar4 = *(undefined4 *)((int)*(undefined4 *)0x2b6 + 0x6e);
      uVar5 = DBXL_00a2(0,0,(int)uVar4,(int)((ulong)uVar4 >> 0x10));
      *(uint *)0x2c0 = uVar5;
      if (0x7fff < uVar5) {
        return -0x217;
      }
    }
    if (0x7fff < *(uint *)0x2c0) {
      return -0x215;
    }
    uVar12 = FUN_0011_0365(iVar7,uVar11);
    *(undefined2 *)0x2c0 = uVar12;
    if (((iVar13 != 0 || iVar9 != 0) && (bVar14 = 0, param_1 != 0)) &&
       (iVar9 = FUN_0011_058f(0,param_1,iVar9,iVar13,iVar7,uVar11),
       (((uint)bVar14 << 7 | iVar9 << 8) & 0x100) == 0)) {
      DEHK07_31_OCT_83_0002(0xfd94,iVar7,uVar11);
    }
  }
  return *(int *)0x2c0;
}


// ---- FUN_0011_0e54 @ 0011:0e54

undefined2
FUN_0011_0e54(undefined2 param_1,undefined4 param_2,undefined2 param_3,undefined4 param_4,
             undefined4 param_5,undefined4 param_6)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  uint uVar4;
  int iVar5;
  int iVar6;
  undefined1 *puVar7;
  undefined1 *puVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 unaff_DS;
  
  uVar9 = (undefined2)((ulong)param_6 >> 0x10);
  iVar5 = (int)param_6;
  uVar10 = (undefined2)((ulong)*(undefined4 *)(iVar5 + 2) >> 0x10);
  iVar6 = (int)*(undefined4 *)(iVar5 + 2);
  *(int *)0x2c2 = iVar6;
  *(undefined2 *)0x2c4 = uVar10;
  *(undefined2 *)0x2ca = 2;
  if (*(char *)(iVar6 + 4) == -1) {
    FUN_0011_0ab4(param_1,(int)param_2,(int)((ulong)param_2 >> 0x10),(int)param_4,
                  (int)((ulong)param_4 >> 0x10),(int)param_5,(int)((ulong)param_5 >> 0x10),iVar5,
                  uVar9);
  }
  else {
    uVar4 = DBXL_006c(*(undefined2 *)0x28,0x2a,unaff_DS,(int)*(undefined4 *)(iVar6 + 0x6e),
                      (int)((ulong)*(undefined4 *)(iVar6 + 0x6e) >> 0x10));
    *(uint *)0x2ca = uVar4;
    if (0x7fff < uVar4) {
      return 0xfe19;
    }
    puVar7 = (undefined1 *)0x28;
    puVar8 = (undefined1 *)0x136;
    for (iVar6 = 0x10e; iVar6 != 0; iVar6 = iVar6 + -1) {
      puVar2 = puVar8;
      puVar8 = puVar8 + 1;
      puVar1 = puVar7;
      puVar7 = puVar7 + 1;
      *puVar2 = *puVar1;
    }
    puVar1 = (undefined1 *)*(undefined4 *)0x24;
    puVar7 = (undefined1 *)puVar1;
    puVar8 = (undefined1 *)0x28;
    for (iVar6 = 0x10e; iVar6 != 0; iVar6 = iVar6 + -1) {
      puVar3 = puVar8;
      puVar8 = puVar8 + 1;
      puVar2 = puVar7;
      puVar7 = puVar7 + 1;
      *puVar3 = *puVar2;
    }
    uVar9 = FUN_0011_0365(iVar5,uVar9);
    *(undefined2 *)0x2ca = uVar9;
  }
  return *(undefined2 *)0x2ca;
}


// ---- FUN_0011_0ee4 @ 0011:0ee4

undefined2 FUN_0011_0ee4(void)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined4 uVar3;
  undefined1 *puVar4;
  undefined1 *puVar5;
  int iVar6;
  undefined1 *puVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 unaff_DS;
  int *in_stack_0000000a;
  undefined2 *in_stack_0000000e;
  undefined4 in_stack_00000012;
  
  uVar8 = (undefined2)((ulong)in_stack_00000012 >> 0x10);
  uVar3 = *(undefined4 *)((int)in_stack_00000012 + 0x24);
  uVar9 = (undefined2)((ulong)uVar3 >> 0x10);
  iVar6 = (int)uVar3;
  *(int *)0x2cc = iVar6;
  *(undefined2 *)0x2ce = uVar9;
  *(int *)0x2d0 = iVar6 + *(int *)(iVar6 + 6) + 8;
  *(undefined2 *)0x2d2 = uVar9;
  DEHK08_12_JUL_83_0002((int)*(undefined4 *)0x2cc,(int)((ulong)*(undefined4 *)0x2cc >> 0x10));
  puVar4 = (undefined1 *)*(undefined4 *)((int)in_stack_00000012 + 0x38);
  uVar8 = (undefined2)((ulong)puVar4 >> 0x10);
  puVar5 = (undefined1 *)puVar4;
  *in_stack_0000000e = puVar5;
  ((undefined2 *)in_stack_0000000e)[1] = uVar8;
  iVar6 = *(int *)((int)*(undefined4 *)0x2cc + 2);
  *in_stack_0000000a = iVar6;
  puVar4 = (undefined1 *)*(undefined4 *)0x2d0;
  puVar7 = (undefined1 *)puVar4;
  for (; iVar6 != 0; iVar6 = iVar6 + -1) {
    puVar2 = puVar5;
    puVar5 = puVar5 + 1;
    puVar1 = puVar7;
    puVar7 = puVar7 + 1;
    *puVar2 = *puVar1;
  }
  return 2;
}


// ---- FUN_0011_0f46 @ 0011:0f46

void __stdcall16far FUN_0011_0f46(void)

{
  undefined1 uVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_DS;
  undefined4 in_stack_00000002;
  
  uVar4 = (undefined2)((ulong)in_stack_00000002 >> 0x10);
  iVar2 = (int)in_stack_00000002;
  uVar5 = (undefined2)((ulong)*(undefined4 *)(iVar2 + 2) >> 0x10);
  iVar3 = (int)*(undefined4 *)(iVar2 + 2);
  *(int *)0x2e6 = iVar3;
  *(undefined2 *)0x2e8 = uVar5;
  *(undefined1 *)(iVar3 + 4) = 0xff;
  *(undefined2 *)0x2d6 = 0;
  *(undefined2 *)0x2d8 = 0;
  *(undefined2 *)0x2da = 0;
  *(undefined2 *)0x2dc = 0;
  *(undefined2 *)0x2e0 = 0;
  *(undefined2 *)0x2e2 = 0;
  *(undefined2 *)0x2de = 0;
  *(undefined2 *)0x2e4 = 0;
  *(undefined2 *)0x2ec = 2;
  *(undefined2 *)0x2ee = 2;
  do {
    uVar1 = DEINPT_08_MAY_84_0a1c(iVar2,uVar4);
                    /* WARNING: Switch is manually overridden */
    switch(uVar1) {
    default:
      *(undefined2 *)0x2ee = 0xfef9;
      goto LAB_0011_105a;
    case 2:
      uVar5 = FUN_0011_0b2b(0x2e4,unaff_DS,0x2e0,unaff_DS,0x2de,unaff_DS,0x2da,unaff_DS,0x2d6,
                            unaff_DS,iVar2,uVar4);
      break;
    case 4:
      uVar5 = FUN_0011_0ee4(0x2e4,unaff_DS,0x2e0,unaff_DS,0x2de,unaff_DS,0x2da,unaff_DS,iVar2,uVar4)
      ;
      break;
    case 6:
      iVar3 = FUN_0011_0c5d(*(undefined2 *)0x2e4,(int)*(undefined4 *)0x2e0,
                            (int)((ulong)*(undefined4 *)0x2e0 >> 0x10),*(undefined2 *)0x2de,
                            (int)*(undefined4 *)0x2da,(int)((ulong)*(undefined4 *)0x2da >> 0x10),
                            (int)*(undefined4 *)0x2d6,(int)((ulong)*(undefined4 *)0x2d6 >> 0x10),
                            iVar2,uVar4);
      *(int *)0x2ee = iVar3;
      if (iVar3 < 2) {
        DEHK07_31_OCT_83_0002(*(undefined2 *)0x2ee,iVar2,uVar4);
switchD_0011_0f99_caseD_7:
        FUN_0011_0e54(*(undefined2 *)0x2e4,(int)*(undefined4 *)0x2e0,
                      (int)((ulong)*(undefined4 *)0x2e0 >> 0x10),*(undefined2 *)0x2de,
                      (int)*(undefined4 *)0x2da,(int)((ulong)*(undefined4 *)0x2da >> 0x10),
                      (int)*(undefined4 *)0x2d6,(int)((ulong)*(undefined4 *)0x2d6 >> 0x10),iVar2,
                      uVar4);
      }
      return;
    case 7:
      goto switchD_0011_0f99_caseD_7;
    }
    *(undefined2 *)0x2ee = uVar5;
LAB_0011_105a:
    if (0x7fff < *(uint *)0x2ee) {
      DEHK07_31_OCT_83_0002(*(uint *)0x2ee,iVar2,uVar4);
    }
  } while( true );
}


// ---- FUN_0011_1070 @ 0011:1070

uint FUN_0011_1070(undefined2 param_1,undefined4 param_2)

{
  int *piVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  undefined4 uVar4;
  undefined1 *puVar5;
  int iVar6;
  uint uVar7;
  int iVar8;
  int iVar9;
  undefined1 *puVar10;
  undefined1 *puVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  undefined2 unaff_DS;
  
  uVar12 = (undefined2)((ulong)param_2 >> 0x10);
  iVar8 = (int)param_2;
  uVar4 = *(undefined4 *)(iVar8 + 2);
  *(undefined2 *)0x2f0 = (int)uVar4;
  *(undefined2 *)0x2f2 = (int)((ulong)uVar4 >> 0x10);
  iVar6 = DESAVE_07_JAN_85_0505(iVar8,uVar12);
  *(int *)0x2f6 = iVar6;
  if (iVar6 == 7) {
    return 2;
  }
  uVar7 = *(uint *)0x2f6;
  if ((int)uVar7 < 0) {
    return uVar7;
  }
  uVar13 = (undefined2)((ulong)*(undefined4 *)0x2f0 >> 0x10);
  iVar6 = (int)*(undefined4 *)0x2f0;
  if (*(char *)(iVar6 + 3) == '\x03') {
    uVar4 = *(undefined4 *)(iVar6 + 0x6e);
    iVar6 = DBXL_007e(1,(int)uVar4,(int)((ulong)uVar4 >> 0x10));
    *(int *)0x2f6 = iVar6;
    if (iVar6 != -0x117) {
      uVar13 = (undefined2)((ulong)*(undefined4 *)0x1c >> 0x10);
      iVar9 = (int)*(undefined4 *)0x1c;
      iVar6 = *(int *)(iVar9 + 8);
      if (iVar6 != 0) {
        uVar13 = DETB06_12_JUL_83_0002(iVar6 + -1,0x20,unaff_DS,iVar9,uVar13);
        *(undefined2 *)0x2f6 = uVar13;
        piVar1 = (int *)((int)*(undefined4 *)0x1c + 8);
        *piVar1 = *piVar1 + -1;
        puVar11 = (undefined1 *)0x238;
        puVar5 = (undefined1 *)*(undefined4 *)0x20;
        puVar10 = (undefined1 *)puVar5;
        for (iVar6 = 0xc; iVar6 != 0; iVar6 = iVar6 + -1) {
          puVar3 = puVar11;
          puVar11 = puVar11 + 1;
          puVar2 = puVar10;
          puVar10 = puVar10 + 1;
          *puVar3 = *puVar2;
        }
      }
      goto LAB_0011_115b;
    }
    uVar4 = *(undefined4 *)((int)*(undefined4 *)0x2f0 + 0x6e);
    uVar7 = DBXL_006c(0x307,0x34e,unaff_DS,(int)uVar4,(int)((ulong)uVar4 >> 0x10));
    *(uint *)0x2f6 = uVar7;
    if (0x7fff < uVar7) {
      uVar4 = *(undefined4 *)((int)*(undefined4 *)0x2f0 + 0x6e);
      uVar7 = DBXL_006c(0x301,0x355,unaff_DS,(int)uVar4,(int)((ulong)uVar4 >> 0x10));
      *(uint *)0x2f6 = uVar7;
    }
    if (0x7fff < *(uint *)0x2f6) {
      return 0xfed1;
    }
  }
  uVar4 = *(undefined4 *)((int)*(undefined4 *)0x2f0 + 0x6e);
  uVar13 = DBXL_00a2(uVar7 & 0xff00,param_1,(int)uVar4,(int)((ulong)uVar4 >> 0x10));
  *(undefined2 *)0x2f6 = uVar13;
LAB_0011_115b:
  if (0x7fff < *(uint *)0x2f6) {
    return 0xfed1;
  }
  uVar7 = FUN_0011_0365(iVar8,uVar12);
  *(uint *)0x2f6 = uVar7;
  return uVar7;
}


// ---- FUN_0011_1176 @ 0011:1176

void FUN_0011_1176(undefined2 param_1,undefined4 param_2)

{
  undefined4 uVar1;
  undefined1 uVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 unaff_DS;
  
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  iVar4 = (int)param_2;
  uVar1 = *(undefined4 *)(iVar4 + 2);
  *(undefined2 *)0x2f8 = (int)uVar1;
  *(undefined2 *)0x2fa = (int)((ulong)uVar1 >> 0x10);
  do {
    uVar2 = DEINPT_08_MAY_84_0a1c(iVar4,uVar5);
                    /* WARNING: Switch is manually overridden */
    switch(uVar2) {
    default:
      *(undefined2 *)0x2fc = 0xfef9;
      break;
    case 6:
      iVar3 = FUN_0011_1070(param_1,iVar4,uVar5);
      *(int *)0x2fc = iVar3;
      if (1 < iVar3) {
        return;
      }
      break;
    case 7:
      FUN_0011_0e54(0,0,0,0,0,0,0,0,iVar4,uVar5);
      return;
    }
    if (0x7fff < *(uint *)0x2fc) {
      DEHK07_31_OCT_83_0002(*(uint *)0x2fc,iVar4,uVar5);
    }
  } while( true );
}


// ---- DECHNG_01_JAN_85_11fc @ 0011:11fc

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 DECHNG_01_JAN_85_11fc(undefined2 param_1,undefined4 param_2)

{
  undefined2 uVar1;
  byte extraout_AH;
  int iVar2;
  int iVar3;
  undefined2 unaff_BP;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_DS;
  
  uVar1 = _UNK_0011_0000;
  DETRAN_14_MAY_84_0002(0x1c,_UNK_0011_0000,0x24,_UNK_0011_0000);
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  FUN_0011_0a1e(iVar2,uVar4);
  uVar5 = (undefined2)((ulong)*(undefined4 *)(iVar2 + 2) >> 0x10);
  iVar3 = (int)*(undefined4 *)(iVar2 + 2);
  *(int *)0x2fe = iVar3;
  *(undefined2 *)0x300 = uVar5;
                    /* WARNING: Switch is manually overridden */
  switch(*(undefined1 *)(iVar3 + 3)) {
  case 0:
    uVar4 = FUN_0011_0f46(uVar4,unaff_BP,unaff_DS);
    goto LAB_0011_1267;
  case 1:
    iVar3 = CONCAT11(extraout_AH,1);
    break;
  case 2:
    iVar3 = CONCAT11(extraout_AH,2);
    break;
  case 3:
    iVar3 = (uint)extraout_AH << 8;
  }
  uVar4 = FUN_0011_1176(iVar3,iVar2,uVar4);
LAB_0011_1267:
  *(undefined2 *)0x302 = uVar4;
  return *(undefined2 *)0x302;
}


