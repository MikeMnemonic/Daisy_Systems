// ---- DEGRPT_07_JAN_85_0002 @ 003d:0002

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int __stdcall16far DEGRPT_07_JAN_85_0002(undefined4 *param_1,undefined4 param_2)

{
  undefined4 uVar1;
  undefined2 uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  
  uVar2 = _UNK_003d_0000;
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  uVar5 = (undefined2)param_2;
  DETB14_12_JUL_83_0002(0x2a,_UNK_003d_0000,uVar5,uVar6);
  uVar4 = *(undefined2 *)0x2a;
  iVar3 = DETB02_12_JUL_83_0002(uVar4,uVar4,uVar4,2,2,10,uVar2);
  *(int *)0x2c = iVar3;
  if (iVar3 < 0) goto LAB_003d_009a;
  *(undefined2 *)param_1 = 10;
  *(undefined2 *)((int)(undefined4 *)param_1 + 2) = uVar2;
  DETB08_12_JUL_83_0002(uVar5,uVar6);
  DETB08_12_JUL_83_0002((int)*param_1,(int)((ulong)*param_1 >> 0x10));
  while( true ) {
    uVar4 = DETB07_12_JUL_83_0002(0x1e,uVar2,uVar5,uVar6);
    *(undefined2 *)0x2c = uVar4;
    if (*(int *)0x2c != 2) {
      iVar3 = *(int *)0x2c;
      if (-1 < iVar3) {
        iVar3 = 2;
      }
      return iVar3;
    }
    uVar1 = *(undefined4 *)*(undefined4 *)0x1e;
    *(undefined2 *)0x26 = (int)uVar1;
    *(undefined2 *)0x28 = (int)((ulong)uVar1 >> 0x10);
    iVar3 = DETB12_12_JUL_83_0002(0x22,uVar2,(int)*param_1,(int)((ulong)*param_1 >> 0x10));
    *(int *)0x2c = iVar3;
LAB_003d_009a:
    if (iVar3 < 0) break;
    *(undefined2 *)*(undefined4 *)0x22 = *(undefined2 *)((int)*(undefined4 *)0x26 + 3);
  }
  return iVar3;
}


// ---- FUN_003d_00bd @ 003d:00bd

undefined2 FUN_003d_00bd(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 unaff_DS;
  int iVar4;
  
  iVar1 = 0;
  iVar4 = 0;
  while( true ) {
    uVar3 = (undefined2)((ulong)param_1 >> 0x10);
    uVar2 = (undefined2)param_1;
    DEFI10_14_MAY_84_0002(0xff,uVar2,uVar3,0x32,unaff_DS,iVar1,iVar4);
    *(undefined2 *)0x2e = uVar2;
    *(undefined2 *)0x30 = uVar3;
    iVar4 = (int)((ulong)*(undefined4 *)0x2e >> 0x10);
    iVar1 = (int)*(undefined4 *)0x2e;
    if (iVar4 == 0 && iVar1 == 0) break;
    *(byte *)(iVar1 + 5) = *(byte *)(iVar1 + 5) & 0x7f;
  }
  return 2;
}


// ---- FUN_003d_00fc @ 003d:00fc

int FUN_003d_00fc(undefined4 param_1,undefined4 param_2)

{
  byte *pbVar1;
  undefined4 uVar2;
  undefined2 *puVar3;
  undefined2 uVar4;
  int iVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  int iVar10;
  undefined2 unaff_DS;
  undefined2 uVar11;
  
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  DETB08_12_JUL_83_0002
            ((int)*(undefined4 *)(iVar5 + 0x4a),(int)((ulong)*(undefined4 *)(iVar5 + 0x4a) >> 0x10))
  ;
  while( true ) {
    uVar4 = DETB07_12_JUL_83_0002
                      (0x36,unaff_DS,(int)*(undefined4 *)(iVar5 + 0x4a),
                       (int)((ulong)*(undefined4 *)(iVar5 + 0x4a) >> 0x10));
    *(undefined2 *)0x42 = uVar4;
    if (*(int *)0x42 != 2) break;
    uVar4 = (undefined2)((ulong)*(undefined4 *)*(undefined4 *)0x36 >> 0x10);
    iVar6 = (int)*(undefined4 *)*(undefined4 *)0x36;
    *(int *)0x3c = iVar6;
    *(undefined2 *)0x3e = uVar4;
    pbVar1 = (byte *)(iVar6 + 5);
    *pbVar1 = *pbVar1 | 0x80;
  }
  iVar6 = *(int *)0x42;
  if (-1 < iVar6) {
    DETB08_12_JUL_83_0002
              ((int)*(undefined4 *)(iVar5 + 0x46),
               (int)((ulong)*(undefined4 *)(iVar5 + 0x46) >> 0x10));
    while( true ) {
      uVar4 = DETB07_12_JUL_83_0002
                        (0x36,unaff_DS,(int)*(undefined4 *)(iVar5 + 0x46),
                         (int)((ulong)*(undefined4 *)(iVar5 + 0x46) >> 0x10));
      *(undefined2 *)0x42 = uVar4;
      if (*(int *)0x42 != 2) break;
      uVar4 = (undefined2)((ulong)*(undefined4 *)*(undefined4 *)0x36 >> 0x10);
      iVar6 = (int)*(undefined4 *)*(undefined4 *)0x36;
      *(int *)0x3c = iVar6;
      *(undefined2 *)0x3e = uVar4;
      pbVar1 = (byte *)(iVar6 + 5);
      *pbVar1 = *pbVar1 | 0x80;
    }
    iVar6 = *(int *)0x42;
  }
  if (iVar6 < 0) goto LAB_003d_020c;
  DETB14_12_JUL_83_0002
            (iVar5 + 0xc,uVar8,(int)*(undefined4 *)(iVar5 + 0x46),
             (int)((ulong)*(undefined4 *)(iVar5 + 0x46) >> 0x10));
  uVar4 = DETB09_12_JUL_83_0002
                    (*(undefined2 *)(iVar5 + 0xc),(int)*(undefined4 *)(iVar5 + 0x46),
                     (int)((ulong)*(undefined4 *)(iVar5 + 0x46) >> 0x10));
  *(undefined2 *)0x42 = uVar4;
  uVar11 = 0;
  uVar4 = 0;
  do {
    uVar9 = (undefined2)((ulong)param_2 >> 0x10);
    uVar7 = (undefined2)param_2;
    DEFI10_14_MAY_84_0002(0xff,uVar7,uVar9,0x40,unaff_DS,uVar4,uVar11);
    *(undefined2 *)0x3c = uVar7;
    *(undefined2 *)0x3e = uVar9;
    iVar10 = (int)((ulong)*(undefined4 *)0x3c >> 0x10);
    iVar6 = (int)*(undefined4 *)0x3c;
    if (iVar10 == 0 && iVar6 == 0) {
      uVar4 = DEGRPT_07_JAN_85_0002
                        (iVar5 + 0x4e,uVar8,(int)*(undefined4 *)(iVar5 + 0x46),
                         (int)((ulong)*(undefined4 *)(iVar5 + 0x46) >> 0x10));
      *(undefined2 *)0x42 = uVar4;
      DETB14_12_JUL_83_0002
                (iVar5 + 8,uVar8,(int)*(undefined4 *)(iVar5 + 0x46),
                 (int)((ulong)*(undefined4 *)(iVar5 + 0x46) >> 0x10));
      return 2;
    }
    if ((*(byte *)(iVar6 + 5) & 0x80) == 0) {
      iVar6 = DETB12_12_JUL_83_0002
                        (0x36,unaff_DS,(int)*(undefined4 *)(iVar5 + 0x46),
                         (int)((ulong)*(undefined4 *)(iVar5 + 0x46) >> 0x10));
      *(int *)0x42 = iVar6;
LAB_003d_020c:
      if (iVar6 < 0) {
        return iVar6;
      }
      uVar2 = *(undefined4 *)0x3c;
      puVar3 = (undefined2 *)*(undefined4 *)0x36;
      *puVar3 = (int)uVar2;
      ((undefined2 *)puVar3)[1] = (int)((ulong)uVar2 >> 0x10);
    }
    else {
      pbVar1 = (byte *)((int)*(undefined4 *)0x3c + 5);
      *pbVar1 = *pbVar1 & 0x7f;
    }
    uVar11 = (undefined2)((ulong)*(undefined4 *)0x3c >> 0x10);
    uVar4 = (undefined2)*(undefined4 *)0x3c;
  } while( true );
}


// ---- FUN_003d_0268 @ 003d:0268

undefined2 FUN_003d_0268(int param_1,undefined4 param_2,undefined4 param_3)

{
  undefined4 uVar1;
  undefined4 uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  uint uVar5;
  int iVar6;
  int iVar7;
  undefined2 uVar8;
  int iVar9;
  undefined2 unaff_DS;
  
  uVar8 = (undefined2)((ulong)param_3 >> 0x10);
  iVar7 = (int)param_3;
  uVar3 = FUN_003d_00bd(iVar7,uVar8);
  *(undefined2 *)0x4e = uVar3;
  iVar6 = (int)param_2;
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  if (param_1 < 0) {
    DEHK07_31_OCT_83_0002(param_1,iVar7,uVar8);
    *(int *)0x44 = iVar7 + 0x9c;
    *(undefined2 *)0x46 = uVar8;
    uVar1 = *(undefined4 *)(iVar7 + 0x9c);
    *(undefined2 *)0x48 = (int)uVar1;
    *(undefined2 *)0x4a = (int)((ulong)uVar1 >> 0x10);
    *(undefined2 *)0x4c = 0;
    while (*(uint *)0x4c < *(uint *)((int)*(undefined4 *)0x44 + 8)) {
      iVar9 = *(uint *)0x4c * 0x10;
      uVar1 = *(undefined4 *)((int)*(undefined4 *)0x48 + iVar9 + 0xc);
      uVar2 = *(undefined4 *)((int)*(undefined4 *)0x48 + iVar9 + 8);
      uVar4 = DEFR05_27_MAR_84_00cb
                        ((int)uVar2,(int)((ulong)uVar2 >> 0x10),(int)uVar1,
                         (int)((ulong)uVar1 >> 0x10),iVar7,uVar8);
      *(undefined2 *)0x4e = uVar4;
      *(int *)0x4c = *(int *)0x4c + 1;
    }
    *(undefined2 *)((int)*(undefined4 *)0x44 + 8) = 0;
    if (0x7fff < *(uint *)0x4e) {
      DEHK07_31_OCT_83_0002(*(uint *)0x4e,iVar7,uVar8);
    }
    uVar5 = DEGRPU_11_APR_84_07d6
                      ((int)*(undefined4 *)(iVar6 + 0x4a),
                       (int)((ulong)*(undefined4 *)(iVar6 + 0x4a) >> 0x10),iVar7,uVar8);
    *(uint *)0x4e = uVar5;
    if (0x7fff < uVar5) {
      DEHK07_31_OCT_83_0002(uVar5,iVar7,uVar8);
    }
  }
  uVar5 = DESING_18_JAN_85_04c0(iVar7,uVar8);
  *(uint *)0x4e = uVar5;
  if (0x7fff < uVar5) {
    DEHK07_31_OCT_83_0002(uVar5,iVar7,uVar8);
  }
  uVar5 = DEDR07_13_DEC_83_0002(iVar7,uVar8);
  *(uint *)0x4e = uVar5;
  if (0x7fff < uVar5) {
    DEHK07_31_OCT_83_0002(uVar5,iVar7,uVar8);
  }
  uVar5 = DETB03_12_JUL_83_0002
                    ((int)*(undefined4 *)(iVar6 + 0x46),
                     (int)((ulong)*(undefined4 *)(iVar6 + 0x46) >> 0x10));
  *(uint *)0x4e = uVar5;
  if (0x7fff < uVar5) {
    DEHK07_31_OCT_83_0002(uVar5,iVar7,uVar8);
  }
  uVar5 = DETB03_12_JUL_83_0002
                    ((int)*(undefined4 *)(iVar6 + 0x4a),
                     (int)((ulong)*(undefined4 *)(iVar6 + 0x4a) >> 0x10));
  *(uint *)0x4e = uVar5;
  if (0x7fff < uVar5) {
    DEHK07_31_OCT_83_0002(uVar5,iVar7,uVar8);
  }
  uVar5 = DETB03_12_JUL_83_0002
                    ((int)*(undefined4 *)(iVar6 + 0x52),
                     (int)((ulong)*(undefined4 *)(iVar6 + 0x52) >> 0x10));
  *(uint *)0x4e = uVar5;
  if (0x7fff < uVar5) {
    DEHK07_31_OCT_83_0002(uVar5,iVar7,uVar8);
  }
  iVar9 = (int)((ulong)*(undefined4 *)(iVar6 + 0x4e) >> 0x10);
  iVar6 = (int)*(undefined4 *)(iVar6 + 0x4e);
  if (iVar9 != 0 || iVar6 != 0) {
    uVar5 = DETB03_12_JUL_83_0002(iVar6,iVar9);
    *(uint *)0x4e = uVar5;
    if (0x7fff < uVar5) {
      DEHK07_31_OCT_83_0002(uVar5,iVar7,uVar8);
    }
  }
  return *(undefined2 *)0x4e;
}


// ---- FUN_003d_03f4 @ 003d:03f4

uint FUN_003d_03f4(char *param_1,undefined4 param_2)

{
  byte extraout_AH;
  undefined2 uVar1;
  uint uVar2;
  undefined2 uVar3;
  char *pcVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 unaff_DS;
  bool bVar8;
  bool bVar9;
  bool bVar10;
  
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  pcVar4 = (char *)param_1;
  DEGRPU_11_APR_84_00dd
            (0,(int)*(undefined4 *)(pcVar4 + 0x46),
             (int)((ulong)*(undefined4 *)(pcVar4 + 0x46) >> 0x10));
  DEGRPU_11_APR_84_00dd
            (0,(int)*(undefined4 *)(pcVar4 + 0x4a),
             (int)((ulong)*(undefined4 *)(pcVar4 + 0x4a) >> 0x10));
  *(undefined2 *)0x52 = 2;
  uVar3 = (undefined2)param_2;
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  if (*param_1 != '\x01') {
    DEPRMP_09_MAY_84_043f((uint)extraout_AH << 8,uVar3,uVar6);
  }
  DETB14_12_JUL_83_0002
            (0x50,unaff_DS,(int)*(undefined4 *)(pcVar4 + 0x46),
             (int)((ulong)*(undefined4 *)(pcVar4 + 0x46) >> 0x10));
  if (*(int *)0x50 != 0) {
    uVar1 = DEGRPA_20_MAY_84_0002
                      ((int)*(undefined4 *)(pcVar4 + 0x46),
                       (int)((ulong)*(undefined4 *)(pcVar4 + 0x46) >> 0x10),
                       *(undefined2 *)(pcVar4 + 0x12),pcVar4 + 0xaa,uVar5,uVar3,uVar6);
    *(undefined2 *)0x52 = uVar1;
  }
  if (0x7fff < *(uint *)0x52) {
    DEHK07_31_OCT_83_0002(*(uint *)0x52,uVar3,uVar6);
  }
  uVar2 = FUN_003d_00fc(pcVar4,uVar5,uVar3,uVar6);
  *(uint *)0x52 = uVar2;
  if ((int)uVar2 < 0) {
LAB_003d_0514:
    bVar10 = SBORROW2(uVar2,-1);
    bVar9 = (int)(uVar2 + 1) < 0;
    bVar8 = uVar2 == 0xffff;
    if (-1 < (int)uVar2) {
      uVar7 = (undefined2)((ulong)*(undefined4 *)(pcVar4 + 0x46) >> 0x10);
      uVar1 = (undefined2)*(undefined4 *)(pcVar4 + 0x46);
LAB_003d_058c:
      uVar2 = DEGRPU_11_APR_84_085c
                        ((int)*(undefined4 *)(pcVar4 + 0x4a),
                         (int)((ulong)*(undefined4 *)(pcVar4 + 0x4a) >> 0x10),uVar1,uVar7,uVar3,
                         uVar6);
      *(uint *)0x52 = uVar2;
      if (0x7fff < uVar2) {
        return uVar2;
      }
      goto LAB_003d_05a9;
    }
LAB_003d_04d1:
    do {
      if (bVar8 || bVar10 != bVar9) goto LAB_003d_054f;
      uVar2 = DEGRPE_02_MAR_84_084a(pcVar4,uVar5,uVar3,uVar6);
      *(uint *)0x52 = uVar2;
      bVar10 = SBORROW2(uVar2,-1);
      bVar9 = (int)(uVar2 + 1) < 0;
      bVar8 = uVar2 == 0xffff;
    } while ((int)uVar2 < 0);
    uVar1 = (undefined2)((ulong)*(undefined4 *)(pcVar4 + 0x46) >> 0x10);
    uVar5 = (undefined2)*(undefined4 *)(pcVar4 + 0x46);
  }
  else {
    if (*param_1 == '\x01') goto LAB_003d_05a9;
    if (*param_1 == '\x02') {
      if (pcVar4[4] != '\x02') {
        uVar2 = DEGRPE_02_MAR_84_0621(pcVar4,uVar5,uVar3,uVar6);
        *(uint *)0x52 = uVar2;
        goto LAB_003d_0514;
      }
      uVar2 = DEGRPU_11_APR_84_07d6
                        ((int)*(undefined4 *)(pcVar4 + 0x4a),
                         (int)((ulong)*(undefined4 *)(pcVar4 + 0x4a) >> 0x10),uVar3,uVar6);
      *(uint *)0x52 = uVar2;
      bVar10 = SBORROW2(uVar2,-1);
      bVar9 = (int)(uVar2 + 1) < 0;
      bVar8 = uVar2 == 0xffff;
      goto LAB_003d_04d1;
    }
    if (*param_1 != '\x03') {
      return 0xfe62;
    }
    if (pcVar4[4] != '\x02') {
      uVar2 = DEGRPE_02_MAR_84_0739(pcVar4,uVar5,uVar3,uVar6);
      *(uint *)0x52 = uVar2;
      if ((int)uVar2 < 0) {
        return uVar2;
      }
      uVar7 = 0;
      uVar1 = 0;
      goto LAB_003d_058c;
    }
    uVar2 = DEGRPU_11_APR_84_07d6
                      ((int)*(undefined4 *)(pcVar4 + 0x4a),
                       (int)((ulong)*(undefined4 *)(pcVar4 + 0x4a) >> 0x10),uVar3,uVar6);
    *(uint *)0x52 = uVar2;
    bVar10 = SBORROW2(uVar2,-1);
    bVar9 = (int)(uVar2 + 1) < 0;
    bVar8 = uVar2 == 0xffff;
LAB_003d_054f:
    if (bVar8 || bVar10 != bVar9) {
      return uVar2;
    }
    uVar1 = 0;
    uVar5 = 0;
  }
  uVar3 = DEGRPU_11_APR_84_085c(0,0,uVar5,uVar1,uVar3,uVar6);
  *(undefined2 *)0x52 = uVar3;
LAB_003d_05a9:
  return *(uint *)0x52;
}


// ---- FUN_003d_05b0 @ 003d:05b0

undefined2 FUN_003d_05b0(char *param_1,undefined4 param_2)

{
  undefined4 uVar1;
  uint uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_DS;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  uVar1 = *(undefined4 *)((char *)param_1 + 0x46);
  DEGRPU_11_APR_84_00dd(0,(int)uVar1,(int)((ulong)uVar1 >> 0x10));
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  uVar3 = (undefined2)param_2;
  uVar1 = *(undefined4 *)((char *)param_1 + 0x4a);
  uVar2 = DEGRPU_11_APR_84_07d6((int)uVar1,(int)((ulong)uVar1 >> 0x10),uVar3,uVar5);
  *(uint *)0x54 = uVar2;
  if (0x7fff < uVar2) {
    uVar2 = DEHK07_31_OCT_83_0002(uVar2,uVar3,uVar5);
  }
  if (*param_1 != '\x01') {
    DEPRMP_09_MAY_84_043f(uVar2 & 0xff00,uVar3,uVar5);
  }
  return *(undefined2 *)0x54;
}


// ---- DEGRPT_07_JAN_85_0608 @ 003d:0608

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __stdcall16far DEGRPT_07_JAN_85_0608(undefined4 param_1)

{
  undefined2 *puVar1;
  char cVar2;
  undefined1 *puVar3;
  undefined1 *puVar4;
  undefined4 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  uint uVar8;
  int iVar9;
  int iVar10;
  undefined1 *puVar11;
  undefined1 *puVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  bool bVar15;
  bool bVar16;
  bool bVar17;
  
  uVar6 = _UNK_003d_0000;
  uVar13 = (undefined2)((ulong)param_1 >> 0x10);
  iVar10 = (int)param_1;
  uVar5 = *(undefined4 *)(iVar10 + 2);
  *(undefined2 *)0x56 = (int)uVar5;
  *(undefined2 *)0x58 = (int)((ulong)uVar5 >> 0x10);
  uVar5 = *(undefined4 *)(iVar10 + 0x38);
  *(undefined2 *)0x6a = (int)uVar5;
  *(undefined2 *)0x6c = (int)((ulong)uVar5 >> 0x10);
  puVar11 = (undefined1 *)0x6e;
  for (iVar9 = 0xfa; iVar9 != 0; iVar9 = iVar9 + -1) {
    puVar3 = puVar11;
    puVar11 = puVar11 + 1;
    *puVar3 = 0;
  }
  uVar14 = (undefined2)((ulong)*(undefined4 *)0x6a >> 0x10);
  uVar7 = (undefined2)*(undefined4 *)0x6a;
  *(undefined2 *)0xc4 = uVar7;
  *(undefined2 *)0xc6 = uVar14;
  *(undefined2 *)0x5e = uVar7;
  *(undefined2 *)0x60 = uVar14;
  *(undefined2 *)0x5a = 0x8c;
  *(undefined2 *)0x5c = uVar6;
  uVar7 = (undefined2)((ulong)*(undefined4 *)0x56 >> 0x10);
  iVar9 = (int)*(undefined4 *)0x56;
  puVar1 = (undefined2 *)(iVar9 + 0x14);
  *(int *)0x62 = (int)puVar1;
  *(undefined2 *)0x64 = uVar7;
  *(undefined2 *)0x8c = *puVar1;
  *(undefined2 *)0x8e = *(undefined2 *)(iVar9 + 0x16);
  *(undefined2 *)0x90 = 3;
  *(undefined2 *)0x92 = 3;
  iVar9 = DECNFG_21_JUN_84_0239
                    ((int)*(undefined4 *)0x5e + 7,(int)((ulong)*(undefined4 *)0x5e >> 0x10),0x157,
                     0x1c8,uVar6,iVar10,uVar13);
  *(int *)0x1ac = iVar9;
  if (-1 < iVar9) {
    DEOB03_12_JUL_83_0002
              ((int)*(undefined4 *)0x5e,(int)((ulong)*(undefined4 *)0x5e >> 0x10),0x4000,0,
               (int)*(undefined4 *)0x5a,(int)((ulong)*(undefined4 *)0x5a >> 0x10));
    *(int *)0x66 = iVar10 + 0x9c;
    *(undefined2 *)0x68 = uVar13;
    *(undefined2 *)(iVar10 + 0xa4) = 0;
    *(undefined2 *)(iVar10 + 0xa8) = 0;
    *(undefined2 *)0xb4 = 0x168;
    *(undefined2 *)0xb6 = uVar6;
    iVar9 = DETB02_12_JUL_83_0002
                      (*(undefined2 *)0x4,*(undefined2 *)0x2,*(undefined2 *)0x0,4,7,0x168,uVar6);
    *(int *)0x1ac = iVar9;
  }
  bVar17 = SBORROW2(iVar9,-1);
  bVar16 = iVar9 + 1 < 0;
  bVar15 = iVar9 == -1;
  if (-1 < iVar9) {
    *(undefined2 *)0xb8 = 0x17c;
    *(undefined2 *)0xba = uVar6;
    iVar9 = DETB02_12_JUL_83_0002
                      (*(undefined2 *)0x4,*(undefined2 *)0x2,*(undefined2 *)0x0,4,4,0x17c,uVar6);
    *(int *)0x1ac = iVar9;
    bVar17 = SBORROW2(iVar9,-1);
    bVar16 = iVar9 + 1 < 0;
    bVar15 = iVar9 == -1;
    if (-1 < iVar9) {
      *(undefined2 *)0xc0 = 0x194;
      *(undefined2 *)0xc2 = uVar6;
      iVar9 = DETB02_12_JUL_83_0002
                        (*(int *)0x4 << 1,*(undefined2 *)0x2,*(undefined2 *)0x0,4,4,0x194,uVar6);
      *(int *)0x1ac = iVar9;
      bVar17 = SBORROW2(iVar9,-1);
      bVar16 = iVar9 + 1 < 0;
      bVar15 = iVar9 == -1;
    }
  }
  if (bVar15 || bVar17 != bVar16) {
    return;
  }
  *(undefined2 *)0xbc = 0;
  *(undefined2 *)0xbe = 0;
  *(undefined2 *)0x80 = 0x10;
  puVar12 = (undefined1 *)0x118;
  puVar11 = (undefined1 *)0x1ae;
  for (iVar9 = 0x10; iVar9 != 0; iVar9 = iVar9 + -1) {
    puVar4 = puVar12;
    puVar12 = puVar12 + 1;
    puVar3 = puVar11;
    puVar11 = puVar11 + 1;
    *puVar4 = *puVar3;
  }
  *(undefined2 *)0x78 = 0x32;
  *(undefined2 *)0x76 = 0;
  *(undefined1 *)0x74 = 0xff;
  *(undefined2 *)0x84 = 0xff;
  uVar8 = DECNFG_21_JUN_84_0239(0x1c7,uVar6,0x142,0x1d7,uVar6,iVar10,uVar13);
  *(uint *)0x1ac = uVar8;
  if (0x7fff < uVar8) {
    DEHK07_31_OCT_83_0002(0xfe77,iVar10,uVar13);
  }
  *(undefined2 *)0x82 = 0x80fb;
  if (*(char *)0x1c7 == -1) {
    *(uint *)0x82 = *(uint *)0x82 | 0x4000;
  }
  *(undefined1 *)0x1be = 10;
  *(undefined1 *)0x1bf = 8;
  do {
    *(undefined2 *)0x1ac = 2;
                    /* WARNING: Switch is manually overridden */
    switch((undefined4)*(undefined2 *)((uint)*(byte *)0x1bf * 2 + 0x821)) {
    case 0x3d0835:
      uVar7 = DEGRPO_24_MAY_84_0969(0x1be,uVar6,0x6e,uVar6,iVar10,uVar13);
      break;
    case 0x3d084b:
      uVar7 = FUN_003d_03f4(0x6e,uVar6,iVar10,uVar13);
LAB_003d_0867:
      *(undefined2 *)0x1ac = uVar7;
      uVar13 = FUN_003d_0268(uVar7,0x6e,uVar6,iVar10,uVar13);
      *(undefined2 *)0x1ac = uVar13;
      return;
    case 0x3d085a:
      uVar7 = FUN_003d_05b0(0x6e,uVar6,iVar10,uVar13);
      goto LAB_003d_0867;
    case 0x3d0880:
      uVar7 = DEGRPI_25_APR_84_0be7(0x1be,uVar6,0x6e,uVar6,iVar10,uVar13);
      break;
    case 0x3d0899:
      *(undefined2 *)0x1ac = 0xfe62;
      goto LAB_003d_089f;
    }
    *(undefined2 *)0x1ac = uVar7;
LAB_003d_089f:
    if (0x7fff < *(uint *)0x1ac) {
      DEHK07_31_OCT_83_0002(*(uint *)0x1ac,iVar10,uVar13);
    }
    cVar2 = *(char *)0x1be;
    *(char *)0x1bf = cVar2;
    if (cVar2 == '\b') {
      *(undefined1 *)0x1be = 10;
    }
  } while( true );
}


