// ---- DEVAL3__30_APR_84_0002 @ 009f:0002

uint __stdcall16far
DEVAL3__30_APR_84_0002(undefined4 *param_1,undefined4 *param_2,undefined4 param_3)

{
  undefined4 uVar1;
  undefined2 *puVar2;
  undefined2 uVar3;
  uint uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  
  uVar3 = DAT_009f_0000;
  uVar4 = DETB02_12_JUL_83_0002
                    (*(undefined2 *)0xa1,*(undefined2 *)0x9f,*(undefined2 *)0x9d,4,4,0,DAT_009f_0000
                    );
  *(uint *)0x34 = uVar4;
  if (-1 < (int)uVar4) {
    *(undefined2 *)param_2 = 0;
    *(undefined2 *)((int)(undefined4 *)param_2 + 2) = uVar3;
    uVar4 = DETB02_12_JUL_83_0002
                      (*(undefined2 *)0xa1,*(undefined2 *)0x9f,*(undefined2 *)0x9d,2,2,0x14,uVar3);
    *(uint *)0x34 = uVar4;
  }
  if ((int)uVar4 < 0) goto LAB_009f_00b4;
  *(undefined2 *)param_1 = 0x14;
  *(undefined2 *)((int)(undefined4 *)param_1 + 2) = uVar3;
  DETB08_12_JUL_83_0002((int)*param_2,(int)((ulong)*param_2 >> 0x10));
  DETB08_12_JUL_83_0002((int)*param_1,(int)((ulong)*param_1 >> 0x10));
  uVar6 = 0;
  uVar5 = 0;
  while( true ) {
    uVar4 = DEFND1_31_OCT_83_0002
                      (0xff,0x30,uVar3,uVar5,uVar6,(int)param_3,(int)((ulong)param_3 >> 0x10));
    *(uint *)0x34 = uVar4;
    if (0x7fff < uVar4) {
      return uVar4;
    }
    if (*(int *)0x32 == 0 && *(int *)0x30 == 0) break;
    uVar4 = DETB12_12_JUL_83_0002(0x28,uVar3,(int)*param_2,(int)((ulong)*param_2 >> 0x10));
    *(uint *)0x34 = uVar4;
LAB_009f_00b4:
    if ((int)uVar4 < 0) {
      return uVar4;
    }
    uVar1 = *(undefined4 *)0x30;
    puVar2 = (undefined2 *)*(undefined4 *)0x28;
    *puVar2 = (int)uVar1;
    ((undefined2 *)puVar2)[1] = (int)((ulong)uVar1 >> 0x10);
    uVar4 = DETB12_12_JUL_83_0002(0x2c,uVar3,(int)*param_1,(int)((ulong)*param_1 >> 0x10));
    *(uint *)0x34 = uVar4;
    if ((int)uVar4 < 0) {
      return uVar4;
    }
    *(undefined2 *)*(undefined4 *)0x2c = *(undefined2 *)((int)*(undefined4 *)0x30 + 3);
    uVar6 = (undefined2)((ulong)*(undefined4 *)0x30 >> 0x10);
    uVar5 = (undefined2)*(undefined4 *)0x30;
  }
  return 2;
}


// ---- DEVAL3__30_APR_84_011b @ 009f:011b

undefined2 __stdcall16far
DEVAL3__30_APR_84_011b(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  undefined2 uVar1;
  uint uVar2;
  undefined2 uVar3;
  
  uVar1 = DAT_009f_0000;
  uVar2 = DETB03_12_JUL_83_0002((int)param_2,(int)((ulong)param_2 >> 0x10));
  *(uint *)0x36 = uVar2;
  uVar3 = (undefined2)((ulong)param_3 >> 0x10);
  if (0x7fff < uVar2) {
    DEHK07_31_OCT_83_0002(uVar2,(int)param_3,uVar3);
  }
  uVar2 = DETB03_12_JUL_83_0002((int)param_1,(int)((ulong)param_1 >> 0x10));
  *(uint *)0x36 = uVar2;
  if (0x7fff < uVar2) {
    DEHK07_31_OCT_83_0002(uVar2,(int)param_3,uVar3);
  }
  return *(undefined2 *)0x36;
}


// ---- DEVAL3__30_APR_84_0166 @ 009f:0166

int __stdcall16far
DEVAL3__30_APR_84_0166
          (undefined4 param_1,undefined4 *param_2,undefined2 param_3,undefined2 param_4,
          undefined4 param_5)

{
  undefined4 uVar1;
  int *piVar2;
  undefined2 uVar3;
  int iVar4;
  int iVar5;
  int *piVar6;
  undefined2 uVar7;
  bool bVar8;
  
  uVar3 = DAT_009f_0000;
  uVar1 = *param_2;
  *(undefined2 *)0x38 = (int)uVar1;
  *(undefined2 *)0x3a = (int)((ulong)uVar1 >> 0x10);
  *(undefined2 *)0x3e = *(undefined2 *)((undefined4 *)param_2 + 2);
  *(undefined2 *)0x40 = 1;
  do {
    if (*(uint *)0x3e <= *(uint *)0x40) {
      return 2;
    }
    piVar2 = (int *)*(undefined4 *)0x38;
    uVar7 = (undefined2)((ulong)piVar2 >> 0x10);
    piVar6 = (int *)piVar2;
    *(int *)0x3c = *piVar2;
    UTARI2_0002(2,piVar6,uVar7);
    *(int *)0x38 = (int)piVar6;
    *(undefined2 *)0x3a = uVar7;
    bVar8 = *(int *)0x3e - *(int *)0x40 == 0;
    iVar4 = *(int *)0x3e - *(int *)0x40;
    do {
      iVar5 = iVar4;
      iVar4 = iVar5;
      if (iVar5 == 0) goto LAB_009f_01cd;
      do {
        if (iVar4 == 0) break;
        iVar4 = iVar4 + -1;
        piVar2 = piVar6;
        piVar6 = piVar6 + 1;
        bVar8 = *(int *)0x3c == *piVar2;
      } while (!bVar8);
    } while (!bVar8);
    iVar5 = iVar5 - iVar4;
LAB_009f_01cd:
    *(int *)0x42 = iVar5 + -1;
    if (iVar5 + -1 != -1) {
      *(undefined1 *)0x7a = 2;
      *(undefined2 *)0x7b = 0x3c;
      *(undefined2 *)0x7d = uVar3;
      uVar7 = OFORMT_0922(0x7a,uVar3,1,0x38,0xa3,uVar3,(int)param_5,(int)((ulong)param_5 >> 0x10));
      *(undefined2 *)0x44 = uVar7;
      iVar4 = DEVAL1_02_APR_84_0002((int)param_1,(int)((ulong)param_1 >> 0x10));
      *(int *)0x44 = iVar4;
      if (iVar4 < 0) {
        return iVar4;
      }
    }
    *(int *)0x40 = *(int *)0x40 + 1;
  } while( true );
}


// ---- DEVAL3__30_APR_84_0226 @ 009f:0226

int __stdcall16far
DEVAL3__30_APR_84_0226
          (undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
          undefined4 param_5)

{
  uint uVar1;
  char cVar2;
  undefined4 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  byte extraout_AH;
  undefined2 uVar6;
  int iVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  int iVar11;
  undefined2 uVar12;
  undefined2 uVar14;
  undefined2 uVar15;
  undefined2 uVar16;
  undefined2 uVar13;
  
  uVar4 = DAT_009f_0000;
  uVar10 = (undefined2)((ulong)param_3 >> 0x10);
  uVar6 = (undefined2)param_3;
  DETB08_12_JUL_83_0002(uVar6,uVar10);
  do {
    while( true ) {
      do {
        uVar5 = DETB07_12_JUL_83_0002(0x4a,uVar4,uVar6,uVar10);
        *(undefined2 *)0x5a = uVar5;
        if (*(int *)0x5a != 2) {
          return 2;
        }
        uVar5 = (undefined2)((ulong)*(undefined4 *)*(undefined4 *)0x4a >> 0x10);
        iVar7 = (int)*(undefined4 *)*(undefined4 *)0x4a;
        *(int *)0x4e = iVar7;
        *(undefined2 *)0x50 = uVar5;
        cVar2 = *(char *)(iVar7 + 5);
      } while ((cVar2 != '\x03') && (cVar2 != '\x04'));
      iVar11 = (int)((ulong)*(undefined4 *)0x4e >> 0x10);
      iVar7 = (int)*(undefined4 *)0x4e;
      DEFI07_31_OCT_83_0002(0xff,6,0,0,iVar7,iVar11);
      *(int *)0x56 = iVar7;
      *(int *)0x58 = iVar11;
      uVar5 = (undefined2)param_5;
      uVar12 = (undefined2)((ulong)param_5 >> 0x10);
      uVar8 = (undefined2)param_1;
      uVar13 = (undefined2)((ulong)param_1 >> 0x10);
      if (iVar11 != 0 || iVar7 != 0) break;
      *(undefined1 *)0x7f = 4;
      *(undefined2 *)0x80 = 0x4e;
      *(undefined2 *)0x82 = uVar4;
      *(undefined1 *)0x84 = 2;
      uVar3 = *(undefined4 *)0x4e;
      *(int *)0x85 = (int)uVar3 + 3;
      *(undefined2 *)0x87 = (int)((ulong)uVar3 >> 0x10);
      uVar5 = OFORMT_0922(0x7f,uVar4,2,0x53,0xdb,uVar4,uVar5,uVar12);
      *(undefined2 *)0x5a = uVar5;
      iVar7 = DEVAL1_02_APR_84_0002(uVar8,uVar13);
      *(int *)0x5a = iVar7;
      if (iVar7 < 0) {
        return iVar7;
      }
    }
    uVar14 = (undefined2)((ulong)*(undefined4 *)0x56 >> 0x10);
    iVar7 = (int)*(undefined4 *)0x56;
    *(undefined2 *)0x48 = *(undefined2 *)(iVar7 + 0x10);
    UTARI2_0002(0x12,iVar7,uVar14);
    *(int *)0x52 = iVar7;
    *(undefined2 *)0x54 = uVar14;
    *(undefined2 *)0x46 = 1;
    while (uVar1 = *(uint *)0x46, uVar1 <= *(uint *)0x48) {
      uVar14 = (undefined2)((ulong)param_4 >> 0x10);
      uVar15 = (undefined2)((ulong)param_2 >> 0x10);
      iVar7 = FUN_009f_03c7(CONCAT11((char)(uVar1 >> 8),0xff),uVar1,(int)*(undefined4 *)0x52,
                            (int)((ulong)*(undefined4 *)0x52 >> 0x10),(int)*(undefined4 *)0x4e,
                            (int)((ulong)*(undefined4 *)0x4e >> 0x10),uVar6,uVar10,(int)param_2,
                            uVar15,uVar8,uVar13,uVar5,uVar12,(int)param_4,uVar14);
      *(int *)0x5a = iVar7;
      if (iVar7 < 0) {
        return iVar7;
      }
      uVar16 = (undefined2)((ulong)*(undefined4 *)0x52 >> 0x10);
      uVar9 = (undefined2)*(undefined4 *)0x52;
      UTARI2_0002(7,uVar9,uVar16);
      *(undefined2 *)0x52 = uVar9;
      *(undefined2 *)0x54 = uVar16;
      iVar7 = FUN_009f_03c7((uint)extraout_AH << 8,*(undefined2 *)0x46,(int)*(undefined4 *)0x52,
                            (int)((ulong)*(undefined4 *)0x52 >> 0x10),(int)*(undefined4 *)0x4e,
                            (int)((ulong)*(undefined4 *)0x4e >> 0x10),uVar6,uVar10,(int)param_2,
                            uVar15,uVar8,uVar13,uVar5,uVar12,(int)param_4,uVar14);
      *(int *)0x5a = iVar7;
      if (iVar7 < 0) {
        return iVar7;
      }
      uVar15 = (undefined2)((ulong)*(undefined4 *)0x52 >> 0x10);
      uVar14 = (undefined2)*(undefined4 *)0x52;
      UTARI2_0002(7,uVar14,uVar15);
      *(undefined2 *)0x52 = uVar14;
      *(undefined2 *)0x54 = uVar15;
      *(int *)0x46 = *(int *)0x46 + 1;
    }
  } while( true );
}


// ---- FUN_009f_03c7 @ 009f:03c7

undefined2
FUN_009f_03c7(undefined2 param_1,undefined2 param_2,int *param_3,undefined4 param_4,
             undefined4 param_5,undefined4 *param_6,undefined4 param_7,undefined4 param_8)

{
  int *piVar1;
  char cVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  int *piVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  bool bVar8;
  
  uVar3 = *param_6;
  *(undefined2 *)0x64 = (int)uVar3;
  *(undefined2 *)0x66 = (int)((ulong)uVar3 >> 0x10);
  *(undefined2 *)0x68 = *(undefined2 *)((undefined4 *)param_6 + 2);
  uVar7 = (undefined2)((ulong)param_3 >> 0x10);
  if ((char)((int *)param_3)[2] == '\x03') {
    bVar8 = true;
    if (*(int *)((int)param_4 + 3) != *param_3) {
      *(undefined2 *)0x72 = 0x1a5;
      *(undefined2 *)0x74 = unaff_DS;
      *(undefined2 *)0x76 = 0x1b;
      goto LAB_009f_0519;
    }
  }
  else {
    cVar2 = (char)((int *)param_3)[2];
    bVar8 = cVar2 == '\x05';
    if (!bVar8) {
      bVar8 = cVar2 == '\x06';
    }
  }
  if (bVar8) {
    return 2;
  }
  if (*param_3 != 0) {
    piVar6 = (int *)(int *)*(undefined4 *)0x64;
    bVar8 = false;
    iVar4 = *(int *)0x68;
    do {
      iVar5 = iVar4;
      iVar4 = iVar5;
      if (iVar5 == 0) goto LAB_009f_043f;
      do {
        if (iVar4 == 0) break;
        iVar4 = iVar4 + -1;
        piVar1 = piVar6;
        piVar6 = piVar6 + 1;
        bVar8 = *param_3 == *piVar1;
      } while (!bVar8);
    } while (!bVar8);
    iVar5 = iVar5 - iVar4;
LAB_009f_043f:
    *(int *)0x6e = iVar5 + -1;
    if (iVar5 + -1 != -1) {
      uVar7 = (undefined2)((ulong)param_5 >> 0x10);
      *(undefined2 *)0x70 = *(undefined2 *)((int)param_5 + 0xc);
      iVar4 = DETB05_12_JUL_83_0002(0x6e,unaff_DS,0x5c,unaff_DS,(int)param_5,uVar7);
      *(int *)0x78 = iVar4;
      *(undefined2 *)((int)param_5 + 0xc) = *(undefined2 *)0x70;
      if (iVar4 != 2) {
        return 0xfe60;
      }
      uVar3 = *(undefined4 *)*(undefined4 *)0x5c;
      *(undefined2 *)0x60 = (int)uVar3;
      *(undefined2 *)0x62 = (int)((ulong)uVar3 >> 0x10);
      uVar7 = (undefined2)((ulong)param_3 >> 0x10);
      piVar6 = (int *)param_3;
      if (((char)piVar6[2] == '\x02') &&
         ((cVar2 = *(char *)((int)*(undefined4 *)0x60 + 5), cVar2 == '\x03' || (cVar2 == '\x04'))))
      {
        return 2;
      }
      if (((char)piVar6[2] == '\0') && (*(char *)((int)*(undefined4 *)0x60 + 5) == '\x02')) {
        return 2;
      }
      if (((char)piVar6[2] == '\x04') && (*(char *)((int)*(undefined4 *)0x60 + 5) == '\x05')) {
        return 2;
      }
      if ((char)piVar6[2] == '\x01') {
        cVar2 = *(char *)((int)*(undefined4 *)0x60 + 5);
        if (cVar2 == '\x01') {
          return 2;
        }
        if (cVar2 == '\a') {
          return 2;
        }
      }
      *(undefined2 *)0x72 = 0x188;
      *(undefined2 *)0x74 = unaff_DS;
      *(undefined2 *)0x76 = 0x1d;
      goto LAB_009f_0519;
    }
  }
  *(undefined2 *)0x72 = 0x179;
  *(undefined2 *)0x74 = unaff_DS;
  *(undefined2 *)0x76 = 0xf;
LAB_009f_0519:
  *(undefined1 *)0x89 = 4;
  *(int *)0x8a = (int)&param_4;
  *(undefined2 *)0x8c = unaff_SS;
  *(undefined1 *)0x8e = 2;
  *(int *)0x8f = (int)param_4 + 3;
  *(undefined2 *)0x91 = (int)((ulong)param_4 >> 0x10);
  *(undefined1 *)0x93 = 2;
  *(int *)0x94 = (int)&param_2;
  *(undefined2 *)0x96 = unaff_SS;
  *(undefined1 *)0x98 = 2;
  *(undefined2 *)0x99 = (int *)param_3;
  *(undefined2 *)0x9b = (int)((ulong)param_3 >> 0x10);
  uVar7 = OFORMT_08ca(0x89,unaff_DS,4,0x4b,0x12e,unaff_DS,(int)param_8,(int)((ulong)param_8 >> 0x10)
                     );
  *(undefined2 *)0x78 = uVar7;
  uVar7 = OFORMT_017f(*(undefined2 *)0x76,(int)*(undefined4 *)0x72,
                      (int)((ulong)*(undefined4 *)0x72 >> 0x10),(int)param_8,
                      (int)((ulong)param_8 >> 0x10));
  *(undefined2 *)0x78 = uVar7;
  uVar7 = DEVAL1_02_APR_84_0002((int)param_7,(int)((ulong)param_7 >> 0x10));
  return uVar7;
}


