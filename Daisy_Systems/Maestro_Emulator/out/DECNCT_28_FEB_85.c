// ---- caseD_2e @ 0017:0002

undefined2
switchD_0017:0626::caseD_2e
          (undefined2 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  uint uVar1;
  undefined2 uVar2;
  undefined2 unaff_DS;
  
  uVar2 = (undefined2)((ulong)param_4 >> 0x10);
  uVar1 = DEFR05_27_MAR_84_00cb
                    ((int)param_2,(int)((ulong)param_2 >> 0x10),(int)param_3,
                     (int)((ulong)param_3 >> 0x10),(int)param_4,uVar2);
  *(uint *)0x2 = uVar1;
  if (0x7fff < uVar1) {
    DEHK07_31_OCT_83_0002(uVar1,(int)param_4,uVar2);
  }
  return param_1;
}


// ---- FUN_0017_0033 @ 0017:0033

undefined2 FUN_0017_0033(undefined2 param_1,undefined2 param_2,undefined4 param_3)

{
  int *piVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  int iVar4;
  uint uVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 unaff_DS;
  
  uVar7 = (undefined2)((ulong)param_3 >> 0x10);
  iVar6 = (int)param_3;
  *(int *)0x4 = iVar6 + 0x9c;
  *(undefined2 *)0x6 = uVar7;
  uVar2 = *(undefined4 *)(iVar6 + 0x9c);
  *(undefined2 *)0x8 = (int)uVar2;
  *(undefined2 *)0xa = (int)((ulong)uVar2 >> 0x10);
  if (*(int *)((int)*(undefined4 *)0x4 + 8) != 0) {
    *(undefined2 *)0x10 = 2;
    *(undefined2 *)0xc = param_2;
    do {
      if (*(int *)((int)*(undefined4 *)0x4 + 8) - 1U < *(uint *)0xc) break;
      iVar4 = *(uint *)0xc * 0x10;
      uVar2 = *(undefined4 *)((int)*(undefined4 *)0x8 + iVar4 + 8);
      if ((int)((ulong)uVar2 >> 0x10) != 0 || (int)uVar2 != 0) {
        uVar2 = *(undefined4 *)((int)*(undefined4 *)0x8 + iVar4 + 0xc);
        uVar3 = *(undefined4 *)((int)*(undefined4 *)0x8 + iVar4 + 8);
        uVar5 = DEFR05_27_MAR_84_00cb
                          ((int)uVar3,(int)((ulong)uVar3 >> 0x10),(int)uVar2,
                           (int)((ulong)uVar2 >> 0x10),iVar6,uVar7);
        *(uint *)0xe = uVar5;
        if (0x7fff < uVar5) {
          *(uint *)0x10 = uVar5;
        }
      }
      piVar1 = (int *)0xc;
      *piVar1 = *piVar1 + 1;
    } while (*piVar1 != 0);
    if (0x7fff < *(uint *)0x10) {
      DEHK07_31_OCT_83_0002(*(uint *)0x10,iVar6,uVar7);
    }
    *(undefined2 *)((int)*(undefined4 *)0x4 + 8) = param_2;
  }
  return param_1;
}


// ---- FUN_0017_00e9 @ 0017:00e9

void FUN_0017_00e9(int param_1,undefined2 param_2,undefined2 param_3,undefined4 param_4,
                  undefined4 param_5)

{
  int iVar1;
  int iVar2;
  
  do {
    iVar2 = (int)((ulong)param_4 >> 0x10);
    iVar1 = (int)param_4;
    DEFI07_31_OCT_83_0002(param_2,param_3,iVar1,iVar2,(int)param_5,(int)((ulong)param_5 >> 0x10));
    param_4 = CONCAT22(iVar2,iVar1);
    if (iVar2 == 0 && iVar1 == 0) {
      return;
    }
  } while (*(int *)(iVar1 + *(int *)(iVar1 + 0x14) * *(int *)(iVar1 + 0x12) * 2 + 0x16) != param_1);
  return;
}


// ---- FUN_0017_012b @ 0017:012b

undefined4 FUN_0017_012b(undefined4 param_1,undefined4 param_2)

{
  uint uVar1;
  long lVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 unaff_DS;
  
  *(undefined1 *)0x2a9 = 0;
  uVar7 = (undefined2)((ulong)param_2 >> 0x10);
  iVar5 = (int)param_2;
  uVar1 = *(int *)(iVar5 + 0x14) * *(int *)(iVar5 + 0x12);
  *(uint *)0x12 = uVar1;
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  iVar6 = (int)param_1;
  lVar2 = (ulong)*(uint *)(iVar6 + 0x14) * (ulong)*(uint *)(iVar6 + 0x12);
  uVar3 = (uint)lVar2;
  if (uVar1 == uVar3) {
    *(undefined2 *)0x14 = 0;
    while ((*(uint *)0x14 < *(uint *)0x12 &&
           (iVar4 = *(uint *)0x14 * 2,
           *(char *)(iVar5 + iVar4 + 0x16) == *(char *)(iVar6 + iVar4 + 0x16)))) {
      *(int *)0x14 = *(int *)0x14 + 1;
    }
    uVar3 = *(uint *)0x12;
    if (uVar3 <= *(uint *)0x14) {
      *(undefined1 *)0x2a9 = 0xff;
    }
  }
  return CONCAT22((int)((ulong)lVar2 >> 0x10),CONCAT11((char)(uVar3 >> 8),*(undefined1 *)0x2a9));
}


// ---- FUN_0017_0192 @ 0017:0192

void FUN_0017_0192(undefined2 param_1,int param_2,undefined2 param_3,int *param_4,undefined4 param_5
                  )

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined4 uVar3;
  undefined1 *puVar4;
  int iVar5;
  undefined1 *puVar6;
  undefined1 *puVar7;
  undefined2 uVar8;
  int iVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 unaff_DS;
  undefined2 uVar12;
  undefined2 uVar13;
  
  uVar3 = *(undefined4 *)param_4;
  *(undefined2 *)0x1a = (int)uVar3;
  *(undefined2 *)0x1c = (int)((ulong)uVar3 >> 0x10);
  uVar8 = (undefined2)((ulong)param_5 >> 0x10);
  iVar5 = 0;
  uVar10 = (int)param_5;
  uVar11 = uVar8;
  uVar12 = 0;
  uVar13 = 0;
  while( true ) {
    DEFI07_31_OCT_83_0002
              (CONCAT11((char)((uint)iVar5 >> 8),0xff),param_3,uVar12,uVar13,(int)param_5,uVar8);
    *(undefined2 *)0x16 = uVar10;
    *(undefined2 *)0x18 = uVar11;
    iVar9 = (int)((ulong)*(undefined4 *)0x16 >> 0x10);
    puVar6 = (undefined1 *)(undefined1 *)*(undefined4 *)0x16;
    if (iVar9 == 0 && puVar6 == (undefined1 *)0x0) break;
    iVar5 = *(int *)(puVar6 + *(int *)(puVar6 + 0x12) * *(int *)(puVar6 + 0x14) * 2 + 0x16);
    if (iVar5 == param_2) {
      puVar4 = *(undefined1 **)param_4;
      puVar7 = (undefined1 *)puVar4;
      for (iVar5 = *(int *)(puVar6 + 1); iVar5 != 0; iVar5 = iVar5 + -1) {
        puVar2 = puVar7;
        puVar7 = puVar7 + 1;
        puVar1 = puVar6;
        puVar6 = puVar6 + 1;
        *puVar2 = *puVar1;
      }
      uVar10 = (undefined2)((ulong)*(undefined4 *)0x16 >> 0x10);
      iVar5 = (int)*(undefined4 *)0x16;
      *(undefined2 *)
       ((int)*(undefined4 *)0x1a + *(int *)(iVar5 + 0x12) * *(int *)(iVar5 + 0x14) * 2 + 0x16) =
           param_1;
      iVar9 = (int)((ulong)*(undefined4 *)0x16 >> 0x10);
      iVar5 = (int)*(undefined4 *)0x16;
      UTARI2_0002(*(undefined2 *)(iVar5 + 1),(int)*(undefined4 *)param_4,
                  (int)((ulong)*(undefined4 *)param_4 >> 0x10));
      *param_4 = iVar5;
      ((int *)param_4)[1] = iVar9;
      uVar3 = *(undefined4 *)param_4;
      iVar5 = (int)uVar3;
      *(int *)0x1a = iVar5;
      *(undefined2 *)0x1c = (int)((ulong)uVar3 >> 0x10);
    }
    uVar11 = (undefined2)((ulong)*(undefined4 *)0x16 >> 0x10);
    uVar10 = (undefined2)*(undefined4 *)0x16;
    uVar12 = uVar10;
    uVar13 = uVar11;
  }
  return;
}


// ---- FUN_0017_0256 @ 0017:0256

int FUN_0017_0256(undefined2 *param_1,char param_2,undefined4 param_3,undefined4 param_4)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 unaff_DS;
  
  uVar2 = (undefined2)((ulong)param_4 >> 0x10);
  iVar1 = DEDLTE_01_JUN_84_0371(0x1e,unaff_DS,(int)param_4,uVar2);
  *(int *)0x24 = iVar1;
  if (-1 < iVar1) {
    iVar1 = DEDISC_20_DEC_84_0ab2((int)param_3,(int)((ulong)param_3 >> 0x10),(int)param_4,uVar2);
    *(int *)0x24 = iVar1;
  }
  if (iVar1 < 0) {
    return iVar1;
  }
  iVar1 = *(int *)0x24;
  *(int *)0x22 = iVar1;
  if (param_2 == -1) {
    if (*(char *)((int)*(undefined4 *)0x1e + iVar1 * 0xe + 4) == '\x01') {
      uVar2 = *(undefined2 *)((int)*(undefined4 *)0x1e + *(int *)0x22 * 0xe + 5);
LAB_0017_02ea:
      uVar2 = DEDLTE_01_JUN_84_0002(0xff,0,uVar2);
      *param_1 = uVar2;
      return 2;
    }
  }
  else if (*(char *)((int)*(undefined4 *)0x1e + *(int *)0x22 * 0xe + 0xb) == '\x01') {
    uVar2 = *(undefined2 *)((int)*(undefined4 *)0x1e + *(int *)0x22 * 0xe + 0xc);
    goto LAB_0017_02ea;
  }
  *param_1 = 4;
  return 2;
}


// ---- FUN_0017_0303 @ 0017:0303

undefined2
FUN_0017_0303(undefined2 param_1,int *param_2,undefined1 *param_3,undefined1 *param_4,
             undefined1 *param_5,undefined4 param_6)

{
  int *piVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  undefined1 *puVar4;
  undefined4 uVar5;
  byte bVar6;
  int iVar7;
  undefined1 *puVar8;
  undefined1 *puVar9;
  int *piVar10;
  int iVar11;
  undefined1 *puVar12;
  undefined1 *puVar13;
  undefined1 *puVar14;
  int iVar15;
  undefined2 uVar16;
  undefined2 uVar17;
  undefined2 uVar18;
  undefined2 uVar19;
  undefined2 uVar20;
  undefined2 unaff_DS;
  
  uVar5 = *(undefined4 *)((int)param_6 + 2);
  *(undefined2 *)0x36 = (int)uVar5;
  *(undefined2 *)0x38 = (int)((ulong)uVar5 >> 0x10);
  uVar16 = (undefined2)((ulong)param_3 >> 0x10);
  puVar8 = (undefined1 *)param_3;
  if (puVar8[0xd] == '\x02') {
    *(undefined2 *)0x3a = 0;
  }
  else {
    *(undefined2 *)0x3a = 1;
  }
  uVar17 = (undefined2)((ulong)param_5 >> 0x10);
  puVar12 = (undefined1 *)param_5;
  uVar18 = (undefined2)((ulong)param_4 >> 0x10);
  puVar13 = (undefined1 *)param_4;
  puVar9 = puVar12;
  puVar14 = puVar13;
  for (iVar7 = 0x19; iVar7 != 0; iVar7 = iVar7 + -1) {
    puVar3 = puVar14;
    puVar14 = puVar14 + 1;
    puVar2 = puVar9;
    puVar9 = puVar9 + 1;
    *puVar3 = *puVar2;
  }
  *(int *)(puVar13 + 0x16) = (*(int *)0x3a + *(int *)(puVar8 + 4)) * 4 + 9;
  *(int *)(puVar13 + 0xf) = *(int *)(puVar13 + 0x16) + 0x24;
  *(int *)(puVar13 + 1) = *(int *)(puVar13 + 0xf) + 0xe;
  puVar9 = puVar13;
  UTARI2_0002(0x19,puVar13,uVar18);
  *(undefined2 *)0x26 = puVar9;
  *(undefined2 *)0x28 = uVar18;
  puVar9 = puVar12;
  UTARI2_0002(0x19,puVar12,uVar17);
  puVar2 = (undefined1 *)*(undefined4 *)0x26;
  puVar14 = (undefined1 *)puVar2;
  for (iVar7 = *(int *)(puVar13 + 0x16) + -8; iVar7 != 0; iVar7 = iVar7 + -1) {
    puVar4 = puVar14;
    puVar14 = puVar14 + 1;
    puVar3 = puVar9;
    puVar9 = puVar9 + 1;
    *puVar4 = *puVar3;
  }
  *(undefined1 *)((int)*(undefined4 *)0x26 + (*(int *)0x3a + *(int *)(puVar8 + 4)) * 4) = 4;
  piVar10 = (int *)param_2;
  uVar19 = (undefined2)((ulong)param_2 >> 0x10);
  if (puVar8[0xd] == '\x02') {
    piVar1 = (int *)((int)*(undefined4 *)0x26 + (*(int *)(puVar8 + 4) + -1) * 4 + 1);
    *piVar1 = *piVar1 + 1;
  }
  else {
                    /* WARNING: Switch is manually overridden */
    switch(puVar8[0xc]) {
    case 0:
      iVar15 = *(int *)(puVar8 + 4) << 2;
      iVar7 = *(int *)(puVar8 + 8) - *param_2;
      break;
    case 1:
      iVar15 = *(int *)(puVar8 + 4) << 2;
      iVar7 = *param_2 - *(int *)(puVar8 + 8);
      break;
    case 2:
      iVar15 = *(int *)(puVar8 + 4) << 2;
      iVar7 = *(int *)(puVar8 + 10) - piVar10[1];
      break;
    case 3:
      iVar15 = *(int *)(puVar8 + 4) << 2;
      iVar7 = piVar10[1] - *(int *)(puVar8 + 10);
    }
    uVar20 = (undefined2)((ulong)*(undefined4 *)0x26 >> 0x10);
    iVar11 = (int)*(undefined4 *)0x26;
    *(int *)(iVar11 + iVar15 + 1) = (*(int *)(iVar11 + iVar15 + 1) - iVar7) + 1;
  }
  uVar20 = (undefined2)((ulong)*(undefined4 *)0x26 >> 0x10);
  iVar7 = (int)*(undefined4 *)0x26;
  UTARI2_0002(1,iVar7 + (*(int *)0x3a + *(int *)(puVar8 + 4)) * 4,uVar20);
  *(int *)0x2a = iVar7;
  *(undefined2 *)0x2c = uVar20;
  puVar9 = puVar12;
  UTARI2_0002(*(int *)(puVar12 + 0x16) + 0x11,puVar12,uVar17);
  puVar2 = (undefined1 *)*(undefined4 *)0x2a;
  puVar14 = (undefined1 *)puVar2;
  for (iVar7 = 0x21; iVar7 != 0; iVar7 = iVar7 + -1) {
    puVar4 = puVar14;
    puVar14 = puVar14 + 1;
    puVar3 = puVar9;
    puVar9 = puVar9 + 1;
    *puVar4 = *puVar3;
  }
  uVar5 = *(undefined4 *)0x2a;
  iVar7 = (int)uVar5 + 0xe;
  *(int *)0x32 = iVar7;
  *(undefined2 *)0x34 = (int)((ulong)uVar5 >> 0x10);
  bVar6 = (byte)((uint)iVar7 >> 8);
  if (*(char *)((int)*(undefined4 *)0x36 + 3) == '\0') {
    iVar7 = (uint)bVar6 << 8;
  }
  else {
    iVar7 = CONCAT11(bVar6,0xff);
  }
  bVar6 = DELECT_09_MAY_84_0ee6(iVar7,param_1,puVar8,uVar16);
  *(uint *)((int)*(undefined4 *)0x32 + 0xc) = (uint)bVar6;
  *(int *)*(undefined4 *)0x32 = *param_2 - *(int *)(puVar13 + 10);
  *(int *)((int)*(undefined4 *)0x32 + 2) = piVar10[1] - *(int *)(puVar13 + 0xc);
  *(undefined1 *)((int)*(undefined4 *)0x2a + 0x20) = 5;
  UTARI2_0002(*(undefined2 *)(puVar13 + 1),puVar13,uVar18);
  puVar9 = puVar12;
  puVar14 = puVar13;
  for (iVar7 = 0x19; iVar7 != 0; iVar7 = iVar7 + -1) {
    puVar3 = puVar14;
    puVar14 = puVar14 + 1;
    puVar2 = puVar9;
    puVar9 = puVar9 + 1;
    *puVar3 = *puVar2;
  }
  iVar7 = ((*(int *)(puVar12 + 0x16) - 9U) / 4 - *(int *)(puVar8 + 4)) * 4;
  *(int *)0x3c = iVar7;
  *(int *)(puVar13 + 0x16) = iVar7 + 9;
  *(int *)(puVar13 + 0xf) = *(int *)(puVar13 + 0x16) + 0x24;
  *(int *)(puVar13 + 1) = *(int *)(puVar13 + 0xf) + 0xe;
  *(int *)(puVar13 + 10) = *param_2;
  *(int *)(puVar13 + 0xc) = piVar10[1];
  puVar9 = puVar13;
  UTARI2_0002(0x19,puVar13,uVar18);
  *(undefined2 *)0x26 = puVar9;
  *(undefined2 *)0x28 = uVar18;
  puVar9 = puVar8;
  UTARI2_0002(*(int *)(puVar8 + 4) * 4 + 0x19,puVar12,uVar17);
  puVar2 = (undefined1 *)*(undefined4 *)0x26;
  puVar14 = (undefined1 *)puVar2;
  for (iVar7 = *(int *)(puVar13 + 0x16) + -8; iVar7 != 0; iVar7 = iVar7 + -1) {
    puVar4 = puVar14;
    puVar14 = puVar14 + 1;
    puVar3 = puVar9;
    puVar9 = puVar9 + 1;
    *puVar4 = *puVar3;
  }
  if (puVar8[0xd] != '\x02') {
                    /* WARNING: Switch is manually overridden */
    switch(puVar8[0xc]) {
    case 0:
      iVar7 = *(int *)(puVar8 + 8) - *param_2;
      break;
    case 1:
      iVar7 = *param_2 - *(int *)(puVar8 + 8);
      break;
    case 2:
      iVar7 = *(int *)(puVar8 + 10) - piVar10[1];
      break;
    case 3:
      iVar7 = piVar10[1] - *(int *)(puVar8 + 10);
    }
    *(int *)((int)*(undefined4 *)0x26 + 1) = iVar7;
  }
  uVar20 = (undefined2)((ulong)*(undefined4 *)0x26 >> 0x10);
  uVar18 = (undefined2)*(undefined4 *)0x26;
  UTARI2_0002(*(int *)0x3c + 1,uVar18,uVar20);
  *(undefined2 *)0x2a = uVar18;
  *(undefined2 *)0x2c = uVar20;
  puVar9 = puVar12;
  UTARI2_0002(*(int *)(puVar12 + 0x16) + 0x11,puVar12,uVar17);
  puVar2 = (undefined1 *)*(undefined4 *)0x2a;
  puVar14 = (undefined1 *)puVar2;
  for (iVar7 = 0x21; iVar7 != 0; iVar7 = iVar7 + -1) {
    puVar4 = puVar14;
    puVar14 = puVar14 + 1;
    puVar3 = puVar9;
    puVar9 = puVar9 + 1;
    *puVar4 = *puVar3;
  }
  uVar18 = (undefined2)((ulong)*(undefined4 *)0x2a >> 0x10);
  iVar7 = (int)*(undefined4 *)0x2a;
  *(int *)0x2e = iVar7;
  *(undefined2 *)0x30 = uVar18;
  *(int *)0x32 = iVar7 + 0xe;
  *(undefined2 *)0x34 = uVar18;
  uVar18 = 0;
  *(undefined2 *)*(undefined4 *)0x2e = 0;
  *(undefined2 *)((int)*(undefined4 *)0x2e + 2) = 0;
  *(int *)*(undefined4 *)0x32 = (*(int *)(puVar12 + 10) + *(int *)*(undefined4 *)0x32) - *param_2;
  *(int *)((int)*(undefined4 *)0x32 + 2) =
       (*(int *)(puVar12 + 0xc) + *(int *)((int)*(undefined4 *)0x32 + 2)) - piVar10[1];
  if (*(char *)((int)*(undefined4 *)0x36 + 3) != '\0') {
    uVar18 = 0xff;
  }
  bVar6 = DELECT_09_MAY_84_0ee6(uVar18,param_1,puVar8,uVar16);
  *(uint *)((int)*(undefined4 *)0x2e + 0xc) = (uint)bVar6;
  *(undefined1 *)((int)*(undefined4 *)0x2a + 0x20) = 5;
  return 2;
}


// ---- FUN_0017_075f @ 0017:075f

void FUN_0017_075f(int param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
                  undefined4 param_5,undefined4 param_6)

{
  int *piVar1;
  uint uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 unaff_DS;
  uint uVar5;
  
  *(undefined2 *)0x3e = 0;
  do {
    uVar4 = (undefined2)((ulong)param_4 >> 0x10);
    uVar5 = *(uint *)0x3e;
    if (*(int *)((int)param_4 + 0x10) - 1U < uVar5) {
      return;
    }
    uVar2 = *(int *)((int)param_3 + 6) - 1;
    if (uVar5 < uVar2) {
      uVar5 = *(uint *)0x3e;
      iVar3 = uVar5 + param_1;
    }
    else {
      if (uVar2 == uVar5) {
        uVar2 = *(uint *)((int)param_4 + 0x10);
      }
      else {
        uVar5 = *(uint *)0x3e;
        uVar2 = uVar5;
      }
      iVar3 = param_1 + uVar2 + -1;
    }
    DEDISC_20_DEC_84_0002
              (0,0,iVar3,uVar5,(int)param_2,(int)((ulong)param_2 >> 0x10),(int)param_5,
               (int)((ulong)param_5 >> 0x10),(int)param_6,(int)((ulong)param_6 >> 0x10));
    piVar1 = (int *)0x3e;
    *piVar1 = *piVar1 + 1;
  } while (*piVar1 != 0);
  return;
}


// ---- FUN_0017_07e8 @ 0017:07e8

void FUN_0017_07e8(undefined2 param_1,int param_2,int param_3,undefined4 param_4,undefined2 param_5,
                  undefined2 param_6,undefined4 param_7,undefined4 param_8)

{
  int *piVar1;
  int *piVar2;
  undefined1 *puVar3;
  undefined1 *puVar4;
  uint uVar5;
  undefined4 uVar6;
  undefined1 *puVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  undefined1 *puVar12;
  undefined1 *puVar13;
  undefined2 uVar14;
  undefined2 uVar15;
  undefined2 uVar16;
  undefined2 uVar17;
  undefined2 unaff_DS;
  
  uVar14 = (undefined2)((ulong)param_8 >> 0x10);
  iVar9 = (int)param_8;
  iVar8 = iVar9;
  UTARI2_0002(0x12,iVar9,uVar14);
  *(int *)0x40 = iVar8;
  *(undefined2 *)0x42 = uVar14;
  iVar10 = iVar9;
  UTARI2_0002(*(int *)(iVar9 + 0x10) * 0xe,iVar8,uVar14);
  *(int *)0x44 = iVar10;
  *(undefined2 *)0x46 = uVar14;
  uVar15 = (undefined2)((ulong)param_4 >> 0x10);
  iVar11 = (int)param_4;
  iVar8 = iVar11;
  UTARI2_0002(0x12,iVar11,uVar15);
  *(int *)0x48 = iVar8;
  *(undefined2 *)0x4a = uVar15;
  iVar10 = iVar11;
  UTARI2_0002(*(int *)(iVar11 + 0x10) * 0xe,iVar8,uVar15);
  *(int *)0x4c = iVar10;
  *(undefined2 *)0x4e = uVar15;
  uVar6 = *(undefined4 *)0x4c;
  puVar13 = (undefined1 *)((int)uVar6 + *(int *)(iVar11 + 0xe) * 8);
  puVar7 = (undefined1 *)*(undefined4 *)0x44;
  puVar12 = (undefined1 *)puVar7;
  for (iVar8 = *(int *)(iVar9 + 0xe) * 8; iVar8 != 0; iVar8 = iVar8 + -1) {
    puVar4 = puVar13;
    puVar13 = puVar13 + 1;
    puVar3 = puVar12;
    puVar12 = puVar12 + 1;
    *puVar4 = *puVar3;
  }
  *(undefined2 *)0x54 = *(undefined2 *)(iVar11 + 0xe);
  do {
    if (*(int *)(iVar9 + 0xe) + *(int *)(iVar11 + 0xe) + -1 < *(int *)0x54) {
      *(int *)((int)*(undefined4 *)0x4c + *(int *)0x54 * 8) = param_3;
      *(int *)((int)*(undefined4 *)0x4c + *(int *)0x54 * 8 + 2) = param_3 + 1;
      *(undefined2 *)((int)*(undefined4 *)0x4c + *(int *)0x54 * 8 + 4) = param_1;
      *(undefined2 *)((int)*(undefined4 *)0x4c + *(int *)0x54 * 8 + 6) = 0;
      *(int *)(iVar11 + 0xe) = *(int *)0x54 + 1;
      return;
    }
    *(undefined2 *)0x56 = 0;
    do {
      if (3 < *(uint *)0x56) break;
      uVar16 = (undefined2)((ulong)*(undefined4 *)0x4c >> 0x10);
      piVar1 = (int *)((int)*(undefined4 *)0x4c + *(int *)0x54 * 8 + *(int *)0x56 * 2);
      *(int *)0x50 = (int)piVar1;
      *(undefined2 *)0x52 = uVar16;
      uVar17 = (undefined2)((ulong)param_7 >> 0x10);
      iVar8 = *(int *)((int)param_7 + 6);
      if (iVar8 == *piVar1) {
        iVar10 = (iVar8 + -1) * 0xe;
        if ((*(char *)((int)*(undefined4 *)0x40 + iVar10 + 4) != '\x03') ||
           (iVar8 = param_3,
           (*(int *)0x54 + 1) - *(int *)(iVar11 + 0xe) !=
           *(int *)((int)*(undefined4 *)0x40 + iVar10 + 2))) {
          iVar8 = param_3 + 1;
        }
LAB_0017_0933:
        *(int *)*(undefined4 *)0x50 = iVar8;
      }
      else {
        uVar5 = *(uint *)*(undefined4 *)0x50;
        if (uVar5 != 0) {
          if (*(uint *)((int)param_7 + 6) < uVar5) {
            iVar8 = uVar5 + param_2 + -1;
            goto LAB_0017_0933;
          }
          *(int *)*(undefined4 *)0x50 = *(int *)*(undefined4 *)0x50 + param_2;
        }
      }
      piVar2 = (int *)0x56;
      *piVar2 = *piVar2 + 1;
    } while (*piVar2 != 0);
    *(int *)0x54 = *(int *)0x54 + 1;
  } while( true );
}


// ---- FUN_0017_09b1 @ 0017:09b1

void FUN_0017_09b1(int param_1,undefined2 param_2,undefined4 param_3,undefined2 param_4,
                  undefined2 param_5,undefined4 param_6,undefined4 param_7)

{
  int *piVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  undefined4 uVar4;
  undefined1 *puVar5;
  undefined4 uVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  undefined1 *puVar11;
  undefined1 *puVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  undefined2 uVar15;
  undefined2 unaff_DS;
  
  uVar13 = (undefined2)((ulong)param_7 >> 0x10);
  iVar8 = (int)param_7;
  iVar7 = iVar8;
  UTARI2_0002(0x12,iVar8,uVar13);
  *(int *)0x58 = iVar7;
  *(undefined2 *)0x5a = uVar13;
  uVar14 = (undefined2)((ulong)param_3 >> 0x10);
  iVar9 = (int)param_3;
  iVar7 = iVar9;
  UTARI2_0002(0x12,iVar9,uVar14);
  *(int *)0x5c = iVar7;
  *(undefined2 *)0x5e = uVar14;
  uVar15 = (undefined2)((ulong)param_6 >> 0x10);
  iVar10 = (int)param_6;
  uVar4 = *(undefined4 *)0x5c;
  puVar12 = (undefined1 *)((int)uVar4 + *(int *)(iVar9 + 0x10) * 0xe);
  puVar5 = (undefined1 *)*(undefined4 *)0x58;
  puVar11 = (undefined1 *)puVar5;
  for (iVar7 = (*(int *)(iVar10 + 6) + -1) * 0xe; iVar7 != 0; iVar7 = iVar7 + -1) {
    puVar3 = puVar12;
    puVar12 = puVar12 + 1;
    puVar2 = puVar11;
    puVar11 = puVar11 + 1;
    *puVar3 = *puVar2;
  }
  iVar7 = *(int *)(iVar10 + 6);
  uVar4 = *(undefined4 *)0x58;
  puVar12 = (undefined1 *)((int)uVar4 + iVar7 * 0xe);
  uVar6 = *(undefined4 *)0x5c;
  puVar11 = (undefined1 *)((int)uVar6 + (*(int *)(iVar9 + 0x10) + iVar7 + -1) * 0xe);
  for (iVar7 = (*(int *)(iVar8 + 0x10) - iVar7) * 0xe; iVar7 != 0; iVar7 = iVar7 + -1) {
    puVar2 = puVar11;
    puVar11 = puVar11 + 1;
    puVar5 = puVar12;
    puVar12 = puVar12 + 1;
    *puVar2 = *puVar5;
  }
  *(int *)0x60 = *(int *)(iVar8 + 0x10) + *(int *)(iVar9 + 0x10) + -1;
  *(undefined2 *)((int)*(undefined4 *)0x5c + *(int *)0x60 * 0xe) =
       *(undefined2 *)((int)*(undefined4 *)0x58 + (*(int *)(iVar10 + 6) + -1) * 0xe);
  *(undefined2 *)((int)*(undefined4 *)0x5c + *(int *)0x60 * 0xe + 2) =
       *(undefined2 *)((int)*(undefined4 *)0x58 + (*(int *)(iVar10 + 6) + -1) * 0xe + 2);
  *(undefined1 *)((int)*(undefined4 *)0x5c + *(int *)0x60 * 0xe + 4) =
       *(undefined1 *)((int)*(undefined4 *)0x58 + (*(int *)(iVar10 + 6) + -1) * 0xe + 4);
  *(undefined2 *)((int)*(undefined4 *)0x5c + *(int *)0x60 * 0xe + 5) =
       *(undefined2 *)((int)*(undefined4 *)0x58 + (*(int *)(iVar10 + 6) + -1) * 0xe + 5);
  *(undefined2 *)((int)*(undefined4 *)0x5c + *(int *)0x60 * 0xe + 7) = 0;
  *(undefined2 *)((int)*(undefined4 *)0x5c + *(int *)0x60 * 0xe + 9) = param_2;
  *(undefined1 *)((int)*(undefined4 *)0x5c + *(int *)0x60 * 0xe + 0xb) = 3;
  *(undefined2 *)((int)*(undefined4 *)0x5c + *(int *)0x60 * 0xe + 0xc) = 0;
  iVar7 = *(int *)0x60;
  *(int *)0x60 = iVar7 + 1;
  *(undefined2 *)((int)*(undefined4 *)0x5c + (iVar7 + 1) * 0xe) = 0;
  *(undefined2 *)((int)*(undefined4 *)0x5c + *(int *)0x60 * 0xe + 2) = param_2;
  *(undefined1 *)((int)*(undefined4 *)0x5c + *(int *)0x60 * 0xe + 4) = 3;
  *(undefined2 *)((int)*(undefined4 *)0x5c + *(int *)0x60 * 0xe + 5) = 0;
  *(undefined2 *)((int)*(undefined4 *)0x5c + *(int *)0x60 * 0xe + 7) =
       *(undefined2 *)((int)*(undefined4 *)0x58 + (*(int *)(iVar10 + 6) + -1) * 0xe + 7);
  *(undefined2 *)((int)*(undefined4 *)0x5c + *(int *)0x60 * 0xe + 9) =
       *(undefined2 *)((int)*(undefined4 *)0x58 + (*(int *)(iVar10 + 6) + -1) * 0xe + 9);
  *(undefined1 *)((int)*(undefined4 *)0x5c + *(int *)0x60 * 0xe + 0xb) =
       *(undefined1 *)((int)*(undefined4 *)0x58 + (*(int *)(iVar10 + 6) + -1) * 0xe + 0xb);
  *(undefined2 *)((int)*(undefined4 *)0x5c + *(int *)0x60 * 0xe + 0xc) =
       *(undefined2 *)((int)*(undefined4 *)0x58 + (*(int *)(iVar10 + 6) + -1) * 0xe + 0xc);
  *(undefined2 *)0x60 = *(undefined2 *)(iVar9 + 0x10);
  while (*(int *)0x60 <= *(int *)(iVar8 + 0x10) + *(int *)(iVar9 + 0x10)) {
    iVar7 = *(int *)0x60 * 0xe;
    uVar15 = (undefined2)((ulong)*(undefined4 *)0x5c >> 0x10);
    iVar10 = (int)*(undefined4 *)0x5c;
    if (*(char *)(iVar10 + iVar7 + 4) == '\x03') {
      piVar1 = (int *)(iVar10 + iVar7 + 2);
      *piVar1 = *piVar1 + param_1;
    }
    uVar15 = (undefined2)((ulong)*(undefined4 *)0x5c >> 0x10);
    iVar7 = (int)*(undefined4 *)0x5c;
    if (*(char *)(iVar7 + *(int *)0x60 * 0xe + 0xb) == '\x03') {
      piVar1 = (int *)(iVar7 + *(int *)0x60 * 0xe + 9);
      *piVar1 = *piVar1 + param_1;
    }
    *(int *)0x60 = *(int *)0x60 + 1;
  }
  *(undefined2 *)(iVar9 + 0x10) = *(undefined2 *)0x60;
  return;
}


// ---- FUN_0017_0c7c @ 0017:0c7c

uint FUN_0017_0c7c(char param_1,undefined4 param_2,undefined4 param_3,int *param_4,
                  undefined2 param_5,undefined2 param_6,undefined4 *param_7,undefined4 param_8,
                  undefined4 param_9)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  undefined1 *puVar5;
  undefined1 uVar6;
  uint uVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  undefined4 *puVar11;
  undefined1 *puVar12;
  undefined1 *puVar13;
  undefined2 uVar14;
  undefined2 uVar15;
  undefined2 uVar16;
  undefined2 uVar17;
  undefined2 uVar18;
  undefined2 uVar19;
  undefined2 unaff_DS;
  bool bVar20;
  undefined2 uVar21;
  undefined2 uVar22;
  
  uVar14 = (undefined2)((ulong)param_9 >> 0x10);
  iVar9 = (int)param_9;
  uVar15 = (undefined2)((ulong)*(undefined4 *)(iVar9 + 2) >> 0x10);
  iVar10 = (int)*(undefined4 *)(iVar9 + 2);
  *(int *)0x62 = iVar10;
  *(undefined2 *)0x64 = uVar15;
  iVar8 = (int)param_2;
  if (param_1 == -1) {
    *(int *)0x66 = iVar10 + 0x1c;
    *(undefined2 *)0x68 = uVar15;
  }
  else {
    uVar3 = *(undefined4 *)0x62;
    *(int *)0x66 = (int)uVar3 + 0x18;
    *(undefined2 *)0x68 = (int)((ulong)uVar3 >> 0x10);
    iVar8 = iVar8 + 0xe;
  }
  uVar15 = DEWR03_20_JUL_83_0002
                     ((int)*(undefined4 *)0x66,(int)((ulong)*(undefined4 *)0x66 >> 0x10),
                      (int)param_3,(int)((ulong)param_3 >> 0x10));
  *(undefined1 *)0x2aa = (char)uVar15;
  if (param_1 == '\0') {
    uVar6 = DEWR04_14_JUN_84_0002(uVar15);
    *(undefined1 *)0x2aa = uVar6;
  }
  uVar16 = (undefined2)((ulong)param_8 >> 0x10);
  uVar15 = (undefined2)param_8;
  uVar17 = (undefined2)((ulong)param_7 >> 0x10);
  puVar11 = (undefined4 *)param_7;
  uVar7 = DELECT_09_MAY_84_134d
                    (4,puVar11,uVar17,uVar15,uVar16,*(undefined2 *)0x2aa,(int)*(undefined4 *)0x66,
                     (int)((ulong)*(undefined4 *)0x66 >> 0x10),iVar8,(int)((ulong)param_2 >> 0x10),
                     iVar9,uVar14);
  *(uint *)0x72 = uVar7;
  if (uVar7 < 0x8000) {
    uVar18 = (undefined2)((ulong)*param_7 >> 0x10);
    iVar8 = (int)*param_7;
    *(int *)0x6a = iVar8;
    *(undefined2 *)0x6c = uVar18;
    uVar7 = (*(int *)(iVar8 + 0x16) - 9U) / 4;
    *(uint *)0x76 = uVar7;
    *(int *)0x74 = *(int *)(iVar8 + 1) * 2 + *(int *)(puVar11 + 1) * -4 +
                   ((uVar7 - *(int *)(puVar11 + 1)) + -1) * -4;
    if (*(char *)((int)puVar11 + 0xd) == '\x02') {
      *(int *)0x74 = *(int *)0x74 + -4;
    }
    uVar18 = uVar15;
    uVar19 = uVar16;
    uVar21 = 0;
    uVar22 = 0;
    while( true ) {
      DEFI07_31_OCT_83_0002(0xff,1,uVar21,uVar22,uVar15,uVar16);
      *(undefined2 *)0x6e = uVar18;
      *(undefined2 *)0x70 = uVar19;
      uVar3 = *(undefined4 *)0x6e;
      iVar8 = (int)((ulong)uVar3 >> 0x10);
      uVar18 = (undefined2)((ulong)param_4 >> 0x10);
      if (iVar8 == 0 && (uint)uVar3 == 0) break;
      uVar4 = *param_7;
      bVar20 = false;
      if ((int)((ulong)uVar4 >> 0x10) + ((uint)uVar4 >> 4) == iVar8 + ((uint)uVar3 >> 4)) {
        bVar20 = ((byte)uVar4 & 0xf) == ((byte)uVar3 & 0xf);
      }
      if (!bVar20) {
        uVar19 = (undefined2)((ulong)*(undefined4 *)0x6e >> 0x10);
        puVar12 = (undefined1 *)(undefined1 *)*(undefined4 *)0x6e;
        puVar5 = *(undefined1 **)param_4;
        puVar13 = (undefined1 *)puVar5;
        for (iVar8 = *(int *)(puVar12 + 1); iVar8 != 0; iVar8 = iVar8 + -1) {
          puVar2 = puVar13;
          puVar13 = puVar13 + 1;
          puVar1 = puVar12;
          puVar12 = puVar12 + 1;
          *puVar2 = *puVar1;
        }
        iVar10 = (int)((ulong)*(undefined4 *)0x6e >> 0x10);
        iVar8 = (int)*(undefined4 *)0x6e;
        UTARI2_0002(*(undefined2 *)(iVar8 + 1),(int)*(undefined4 *)param_4,
                    (int)((ulong)*(undefined4 *)param_4 >> 0x10));
        *param_4 = iVar8;
        ((int *)param_4)[1] = iVar10;
      }
      uVar19 = (undefined2)((ulong)*(undefined4 *)0x6e >> 0x10);
      uVar18 = (undefined2)*(undefined4 *)0x6e;
      uVar21 = uVar18;
      uVar22 = uVar19;
    }
    uVar7 = FUN_0017_0303(*(undefined2 *)0x2aa,(int)*(undefined4 *)0x66,
                          (int)((ulong)*(undefined4 *)0x66 >> 0x10),puVar11,uVar17,
                          (int)*(undefined4 *)param_4,(int)((ulong)*(undefined4 *)param_4 >> 0x10),
                          (int)*param_7,(int)((ulong)*param_7 >> 0x10),iVar9,uVar14);
    *(uint *)0x72 = uVar7;
    if (-1 < (int)uVar7) {
      iVar9 = (int)((ulong)*(undefined4 *)param_4 >> 0x10);
      iVar8 = (int)*(undefined4 *)param_4;
      UTARI2_0002(*(undefined2 *)0x74,iVar8,iVar9);
      *param_4 = iVar8;
      ((int *)param_4)[1] = iVar9;
      uVar7 = 2;
    }
  }
  return uVar7;
}


// ---- FUN_0017_0e4d @ 0017:0e4d

undefined2
FUN_0017_0e4d(int *param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
             undefined4 param_5)

{
  char cVar1;
  undefined4 uVar2;
  byte bVar3;
  undefined2 uVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  undefined2 uVar10;
  undefined2 unaff_DS;
  byte bVar11;
  
  uVar2 = *(undefined4 *)((int)param_5 + 2);
  *(undefined2 *)0x80 = (int)uVar2;
  *(undefined2 *)0x82 = (int)((ulong)uVar2 >> 0x10);
  iVar8 = (int)((ulong)param_4 >> 0x10);
  iVar5 = (int)param_4;
  iVar6 = iVar5;
  FUN_0017_00e9(0xffff,0xff,3,0,0,iVar5,iVar8);
  *(int *)0x78 = iVar6;
  *(int *)0x7a = iVar8;
  iVar9 = (int)((ulong)param_3 >> 0x10);
  iVar7 = (int)param_3;
  iVar6 = iVar7;
  FUN_0017_00e9(0xffff,0xff,3,0,0,iVar7,iVar9);
  *(int *)0x7c = iVar6;
  *(int *)0x7e = iVar9;
  if ((*(int *)0x7a == 0 && *(int *)0x78 == 0) || (iVar9 == 0 && iVar6 == 0)) {
    uVar4 = 0xfeda;
  }
  else {
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    *param_1 = iVar5;
    ((int *)param_1)[1] = iVar8;
    uVar10 = (undefined2)((ulong)param_2 >> 0x10);
    if ((*(char *)((int)*(undefined4 *)0x7c + 4) == '\x01') ||
       (*(char *)((int)*(undefined4 *)0x78 + 4) != '\x01')) {
      cVar1 = *(char *)((int)*(undefined4 *)0x78 + 4);
      if ((cVar1 == *(char *)((int)*(undefined4 *)0x7c + 4)) && (bVar11 = 0, cVar1 != '\x01')) {
        bVar3 = FUN_0017_012b((int)*(undefined4 *)0x7c,(int)((ulong)*(undefined4 *)0x7c >> 0x10),
                              (int)*(undefined4 *)0x78,(int)((ulong)*(undefined4 *)0x78 >> 0x10));
        if ((((uint)bVar11 << 7 | (uint)(byte)~bVar3 << 8) & 0x100) == 0) {
          FUN_0017_0192(0xffff,0xffff,3,(int)param_2,uVar10,iVar7,iVar9);
        }
        else {
          SYSL_0000();
          *(undefined2 *)0x0 = 0x14;
          DEEX02_12_JUL_83_0002
                    (0,unaff_DS,0x281,unaff_DS,(int)*(undefined4 *)0x78,
                     (int)((ulong)*(undefined4 *)0x78 >> 0x10));
          *(undefined1 *)0x272 = *(undefined1 *)0x0;
          *(undefined2 *)0x273 = 0x281;
          *(undefined2 *)0x275 = unaff_DS;
          *(undefined2 *)0x0 = 0x14;
          DEEX02_12_JUL_83_0002
                    (0,unaff_DS,0x295,unaff_DS,(int)*(undefined4 *)0x7c,
                     (int)((ulong)*(undefined4 *)0x7c >> 0x10));
          *(undefined1 *)0x277 = *(undefined1 *)0x0;
          *(undefined2 *)0x278 = 0x295;
          *(undefined2 *)0x27a = unaff_DS;
          uVar2 = *(undefined4 *)((int)*(undefined4 *)0x80 + 0x6a);
          uVar4 = OFORMT_08ca(0x272,unaff_DS,2,0x3f,0x2c8,unaff_DS,(int)uVar2,
                              (int)((ulong)uVar2 >> 0x10));
          *(undefined2 *)0x84 = uVar4;
        }
      }
    }
    else {
      *param_1 = iVar7;
      ((int *)param_1)[1] = iVar9;
    }
    FUN_0017_0192(0xffff,0xffff,3,(int)param_2,uVar10,(int)*(undefined4 *)param_1,
                  (int)((ulong)*(undefined4 *)param_1 >> 0x10));
    uVar4 = 2;
  }
  return uVar4;
}


// ---- FUN_0017_0fcf @ 0017:0fcf

undefined2 FUN_0017_0fcf(int *param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined4 uVar3;
  undefined1 *puVar4;
  undefined1 uVar5;
  int iVar6;
  undefined1 *puVar7;
  undefined1 *puVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  int iVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  undefined2 unaff_DS;
  undefined2 uVar15;
  undefined2 uVar16;
  
  uVar3 = *(undefined4 *)((int)param_4 + 2);
  *(undefined2 *)0x8e = (int)uVar3;
  *(undefined2 *)0x90 = (int)((ulong)uVar3 >> 0x10);
  uVar9 = (undefined2)((ulong)param_3 >> 0x10);
  uVar10 = (undefined2)((ulong)param_1 >> 0x10);
  FUN_0017_0192(0xffff,0xffff,CONCAT11((char)((ulong)uVar3 >> 8),2),(int *)param_1,uVar10,
                (int)param_3,uVar9);
  uVar11 = (undefined2)((ulong)param_2 >> 0x10);
  uVar13 = (int)param_2;
  uVar14 = uVar11;
  uVar15 = 0;
  uVar16 = 0;
  while( true ) {
    FUN_0017_00e9(0xffff,0xff,2,uVar15,uVar16,(int)param_2,uVar11);
    *(undefined2 *)0x8a = uVar13;
    *(undefined2 *)0x8c = uVar14;
    if ((int)((ulong)*(undefined4 *)0x8a >> 0x10) == 0 && (int)*(undefined4 *)0x8a == 0) break;
    iVar12 = (int)((ulong)*(undefined4 *)0x8a >> 0x10);
    iVar6 = (int)*(undefined4 *)0x8a;
    FUN_0017_00e9(0xffff,*(undefined2 *)(iVar6 + 4),2,0,0,(int)param_3,uVar9);
    *(int *)0x86 = iVar6;
    *(int *)0x88 = iVar12;
    if (iVar12 == 0 && iVar6 == 0) {
      *(undefined1 *)0x2ab = 0xff;
    }
    else {
      uVar5 = FUN_0017_012b((int)*(undefined4 *)0x8a,(int)((ulong)*(undefined4 *)0x8a >> 0x10),
                            (int)*(undefined4 *)0x86,(int)((ulong)*(undefined4 *)0x86 >> 0x10));
      *(undefined1 *)0x2ab = uVar5;
    }
    if (*(char *)0x2ab == '\0') {
      SYSL_0000();
      *(undefined1 *)0x272 = 1;
      uVar3 = *(undefined4 *)0x86;
      *(int *)0x273 = (int)uVar3 + 4;
      *(undefined2 *)0x275 = (int)((ulong)uVar3 >> 0x10);
      *(undefined2 *)0x0 = 0x14;
      DEEX02_12_JUL_83_0002
                (0,unaff_DS,0x281,unaff_DS,(int)*(undefined4 *)0x86,
                 (int)((ulong)*(undefined4 *)0x86 >> 0x10));
      *(undefined1 *)0x277 = *(undefined1 *)0x0;
      *(undefined2 *)0x278 = 0x281;
      *(undefined2 *)0x27a = unaff_DS;
      *(undefined2 *)0x0 = 0x14;
      DEEX02_12_JUL_83_0002
                (0,unaff_DS,0x295,unaff_DS,(int)*(undefined4 *)0x8a,
                 (int)((ulong)*(undefined4 *)0x8a >> 0x10));
      *(undefined1 *)0x27c = *(undefined1 *)0x0;
      *(undefined2 *)0x27d = 0x295;
      *(undefined2 *)0x27f = unaff_DS;
      uVar3 = *(undefined4 *)((int)*(undefined4 *)0x8e + 0x6a);
      uVar13 = OFORMT_08ca(0x272,unaff_DS,3,0x52,0x307,unaff_DS,(int)uVar3,
                           (int)((ulong)uVar3 >> 0x10));
      *(undefined2 *)0x92 = uVar13;
    }
    else {
      uVar13 = (undefined2)((ulong)*(undefined4 *)0x8a >> 0x10);
      puVar7 = (undefined1 *)(undefined1 *)*(undefined4 *)0x8a;
      puVar4 = *(undefined1 **)param_1;
      puVar8 = (undefined1 *)puVar4;
      for (iVar6 = *(int *)(puVar7 + 1); iVar6 != 0; iVar6 = iVar6 + -1) {
        puVar2 = puVar8;
        puVar8 = puVar8 + 1;
        puVar1 = puVar7;
        puVar7 = puVar7 + 1;
        *puVar2 = *puVar1;
      }
      iVar12 = (int)((ulong)*(undefined4 *)0x8a >> 0x10);
      iVar6 = (int)*(undefined4 *)0x8a;
      UTARI2_0002(*(undefined2 *)(iVar6 + 1),(int)*(undefined4 *)param_1,
                  (int)((ulong)*(undefined4 *)param_1 >> 0x10));
      *param_1 = iVar6;
      ((int *)param_1)[1] = iVar12;
    }
    uVar14 = (undefined2)((ulong)*(undefined4 *)0x8a >> 0x10);
    uVar13 = (undefined2)*(undefined4 *)0x8a;
    uVar15 = uVar13;
    uVar16 = uVar14;
  }
  return 2;
}


// ---- FUN_0017_1154 @ 0017:1154

uint __cdecl16near
FUN_0017_1154(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6,undefined2 param_7,undefined2 param_8,
             undefined2 param_9,undefined2 param_10,undefined2 param_11,undefined2 param_12,
             undefined2 param_13,undefined2 param_14,undefined2 param_15)

{
  char cVar1;
  undefined2 uVar2;
  int iVar3;
  int iVar4;
  undefined2 unaff_DS;
  
  *(undefined2 *)0x94 = param_1;
  *(undefined2 *)0x96 = param_2;
  *(undefined2 *)0x98 = param_3;
  *(undefined2 *)0x9a = param_4;
  *(undefined2 *)0x9c = param_5;
  *(undefined2 *)0x9e = param_6;
  *(undefined2 *)0xa0 = param_7;
  *(undefined2 *)0xa2 = param_8;
  *(undefined2 *)0xa4 = param_9;
  *(undefined2 *)0xa6 = param_10;
  *(undefined2 *)0xa8 = param_11;
  *(undefined2 *)0xaa = param_12;
  *(undefined2 *)0xac = param_13;
  *(undefined2 *)0xae = param_14;
  *(undefined2 *)0xb0 = param_15;
  *(undefined2 *)*(undefined4 *)0x98 = 4;
  if ((int)((ulong)*(undefined4 *)0x9e >> 0x10) != 0 || (int)*(undefined4 *)0x9e != 0) {
    uVar2 = FUN_0017_12f0();
    *(undefined2 *)0xb2 = uVar2;
    if (0x7fff < *(uint *)0xb2) {
      return *(uint *)0xb2;
    }
  }
  if ((*(byte *)((int)*(undefined4 *)0xaa + 0x16) & 1) != 0) {
    iVar4 = (int)((ulong)*(undefined4 *)0xa6 >> 0x10);
    iVar3 = (int)*(undefined4 *)0xa6;
    if (((iVar4 != 0 || iVar3 != 0) &&
        ((cVar1 = *(char *)(iVar3 + 5), cVar1 == '\x01' || (cVar1 == '\a')))) &&
       ((*(int *)0xa4 == 0 && *(int *)0xa2 == 0 ||
        ((cVar1 = *(char *)((int)*(undefined4 *)0xa2 + 5), cVar1 != '\x01' && (cVar1 != '\a')))))) {
      *(undefined2 *)*(undefined4 *)0x98 = *(undefined2 *)((int)*(undefined4 *)0xaa + 0x17);
    }
  }
  *(undefined2 *)*(undefined4 *)0x94 = 4;
  if ((int)((ulong)*(undefined4 *)0x9e >> 0x10) != 0 || (int)*(undefined4 *)0x9e != 0) {
    uVar2 = FUN_0017_12f0();
    *(undefined2 *)0xb2 = uVar2;
    if (0x7fff < *(uint *)0xb2) {
      return *(uint *)0xb2;
    }
  }
  if ((*(byte *)((int)*(undefined4 *)0xaa + 0x16) & 1) != 0) {
    iVar4 = (int)((ulong)*(undefined4 *)0xa2 >> 0x10);
    iVar3 = (int)*(undefined4 *)0xa2;
    if ((iVar4 != 0 || iVar3 != 0) &&
       ((cVar1 = *(char *)(iVar3 + 5), cVar1 == '\x01' || (cVar1 == '\a')))) {
      *(undefined2 *)*(undefined4 *)0x94 = *(undefined2 *)((int)*(undefined4 *)0xaa + 0x17);
    }
  }
  return 2;
}


// ---- FUN_0017_12f0 @ 0017:12f0

int FUN_0017_12f0(undefined4 param_1,undefined2 param_2,undefined4 param_3,int param_4)

{
  undefined4 uVar1;
  undefined4 uVar2;
  int iVar3;
  undefined2 uVar4;
  int iVar5;
  undefined2 unaff_DS;
  
  uVar4 = (undefined2)((ulong)*(undefined4 *)0xaa >> 0x10);
  iVar3 = (int)*(undefined4 *)0xaa;
  if (*(int *)(iVar3 + 6) != 0 || *(int *)(iVar3 + 4) != 0) {
    iVar5 = (int)((ulong)param_3 >> 0x10);
    iVar3 = (int)param_3;
    if ((iVar5 != 0 || iVar3 != 0) &&
       (((*(char *)(iVar3 + 5) == '\x01' || (*(char *)(iVar3 + 5) == '\a')) &&
        (*(int *)(iVar3 + 3) == param_4)))) {
      uVar1 = *(undefined4 *)((int)*(undefined4 *)0xaa + 4);
      uVar2 = *(undefined4 *)((int)*(undefined4 *)0xaa + 0xc);
      iVar3 = FUN_0017_0256((int)param_1,(int)((ulong)param_1 >> 0x10),param_2,(int)uVar2,
                            (int)((ulong)uVar2 >> 0x10),(int)uVar1,(int)((ulong)uVar1 >> 0x10));
      *(int *)0xb2 = iVar3;
      if (iVar3 < 0) {
        return iVar3;
      }
    }
  }
  return 2;
}


// ---- FUN_0017_1354 @ 0017:1354

void FUN_0017_1354(undefined1 *param_1)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  int iVar4;
  undefined1 *puVar5;
  undefined1 *puVar6;
  undefined2 unaff_DS;
  
  if (param_1._2_2_ != 0 || (undefined1 *)param_1 != (undefined1 *)0x0) {
    puVar5 = (undefined1 *)param_1;
    UTARI2_0002(0xe,(undefined1 *)param_1,param_1._2_2_);
    *(undefined2 *)0xb4 = puVar5;
    *(int *)0xb6 = param_1._2_2_;
    puVar6 = (undefined1 *)0xb8;
    puVar5 = (undefined1 *)param_1;
    for (iVar4 = 0xe; iVar4 != 0; iVar4 = iVar4 + -1) {
      puVar2 = puVar6;
      puVar6 = puVar6 + 1;
      puVar1 = puVar5;
      puVar5 = puVar5 + 1;
      *puVar2 = *puVar1;
    }
    puVar1 = (undefined1 *)*(undefined4 *)0xb4;
    puVar5 = (undefined1 *)puVar1;
    for (iVar4 = 0xe; iVar4 != 0; iVar4 = iVar4 + -1) {
      puVar3 = (undefined1 *)param_1;
      param_1._0_2_ = (undefined1 *)param_1 + 1;
      puVar2 = puVar5;
      puVar5 = puVar5 + 1;
      *puVar3 = *puVar2;
    }
    puVar5 = (undefined1 *)0xb8;
    puVar1 = (undefined1 *)*(undefined4 *)0xb4;
    puVar6 = (undefined1 *)puVar1;
    for (iVar4 = 0xe; iVar4 != 0; iVar4 = iVar4 + -1) {
      puVar3 = puVar6;
      puVar6 = puVar6 + 1;
      puVar2 = puVar5;
      puVar5 = puVar5 + 1;
      *puVar3 = *puVar2;
    }
  }
  return;
}


// ---- FUN_0017_13ad @ 0017:13ad

uint FUN_0017_13ad(undefined4 *param_1,undefined2 *param_2,undefined4 param_3,char param_4,
                  undefined2 param_5,undefined4 param_6,undefined4 param_7)

{
  int *piVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  undefined1 *puVar4;
  undefined4 uVar5;
  uint uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined1 *puVar9;
  int iVar10;
  int iVar11;
  undefined4 *puVar12;
  int iVar13;
  undefined4 *puVar15;
  undefined1 *puVar16;
  undefined2 uVar17;
  undefined2 uVar18;
  int iVar19;
  int iVar20;
  undefined2 uVar22;
  int iVar23;
  undefined2 uVar24;
  undefined2 unaff_DS;
  undefined4 in_stack_00000022;
  undefined4 in_stack_00000026;
  undefined4 *in_stack_0000002a;
  undefined4 in_stack_0000002e;
  int iVar14;
  int iVar21;
  
  uVar17 = (undefined2)((ulong)in_stack_0000002e >> 0x10);
  iVar10 = (int)in_stack_0000002e;
  uVar18 = (undefined2)((ulong)*(undefined4 *)(iVar10 + 2) >> 0x10);
  iVar11 = (int)*(undefined4 *)(iVar10 + 2);
  *(int *)0xea = iVar11;
  *(undefined2 *)0xec = uVar18;
  *(int *)0xe2 = iVar11 + 0x18;
  *(undefined2 *)0xe4 = uVar18;
  uVar5 = *(undefined4 *)0xea;
  *(int *)0xe6 = (int)uVar5 + 0x1c;
  *(undefined2 *)0xe8 = (int)((ulong)uVar5 >> 0x10);
  *(undefined2 *)0x108 = 0;
  *(undefined2 *)0x10a = 0;
  uVar5 = *in_stack_0000002a;
  *(undefined2 *)0xca = (int)uVar5;
  *(undefined2 *)0xcc = (int)((ulong)uVar5 >> 0x10);
  uVar18 = (undefined2)((ulong)in_stack_0000002a >> 0x10);
  puVar12 = (undefined4 *)in_stack_0000002a;
  iVar19 = (int)((ulong)puVar12[1] >> 0x10);
  iVar11 = (int)puVar12[1];
  *(int *)0xce = iVar11;
  *(int *)0xd0 = iVar19;
  iVar23 = (int)in_stack_00000022;
  iVar20 = (int)((ulong)in_stack_00000022 >> 0x10);
  iVar13 = (int)param_7;
  uVar8 = (undefined2)((ulong)param_7 >> 0x10);
  iVar14 = (int)in_stack_00000026;
  iVar21 = (int)((ulong)in_stack_00000026 >> 0x10);
  if (iVar19 == 0 && iVar11 == 0) {
    *(undefined2 *)0x10c = 0;
    *(undefined2 *)0xf2 = 0;
    *(undefined2 *)0xf4 = 0;
    *(undefined2 *)0x12e = 0;
    *(undefined2 *)0x130 = 0;
LAB_0017_1468:
    if ((*(byte *)((int)puVar12 + 0x13) & 1) != 0) {
      FUN_0017_1354(iVar13,uVar8);
    }
    iVar11 = iVar10;
    uVar22 = uVar17;
    uVar6 = FUN_0017_1154(0x102);
    *(uint *)0x104 = uVar6;
  }
  else {
    puVar15 = puVar12;
    DEFI07_31_OCT_83_0002(0xff,6,0,0,iVar11,iVar19);
    *(undefined2 *)0xf2 = puVar15;
    *(int *)0xf4 = iVar19;
    uVar22 = (undefined2)((ulong)*(undefined4 *)0xce >> 0x10);
    iVar11 = (int)*(undefined4 *)0xce;
    uVar6 = DEDISC_20_DEC_84_0ab2((int)puVar12[3],(int)((ulong)puVar12[3] >> 0x10),iVar11,uVar22);
    *(uint *)0x104 = uVar6;
    if (-1 < (int)uVar6) {
      *(undefined2 *)0x10c = *(undefined2 *)0x104;
      uVar5 = *(undefined4 *)0xf2;
      *(int *)0x12e = (int)uVar5 + 0x12;
      *(undefined2 *)0x130 = (int)((ulong)uVar5 >> 0x10);
      goto LAB_0017_1468;
    }
  }
  if (-1 < (int)uVar6) {
    uVar7 = DEWR03_20_JUL_83_0002
                      ((int)*(undefined4 *)0xe6,(int)((ulong)*(undefined4 *)0xe6 >> 0x10),
                       (int)*(undefined4 *)0xca,(int)((ulong)*(undefined4 *)0xca >> 0x10));
    *(undefined1 *)0x2ac = (char)uVar7;
    uVar6 = DELECT_09_MAY_84_134d
                      (*(undefined2 *)0x100,0x108,unaff_DS,iVar14,iVar21,uVar7,
                       (int)*(undefined4 *)0xe6,(int)((ulong)*(undefined4 *)0xe6 >> 0x10),iVar13,
                       uVar8,iVar10,uVar17);
    *(uint *)0x104 = uVar6;
  }
  if (0x7fff < uVar6) {
    return uVar6;
  }
  *(int *)0x13c = iVar13;
  *(undefined2 *)0x13e = uVar8;
  if (((((*(byte *)((int)puVar12 + 0x16) & 1) != 0) && (iVar21 != 0 || iVar14 != 0)) &&
      ((*(char *)(iVar14 + 5) == '\x01' || (*(char *)(iVar14 + 5) == '\a')))) &&
     ((iVar20 == 0 && iVar23 == 0 ||
      ((*(char *)(iVar23 + 5) != '\x01' && (*(char *)(iVar23 + 5) != '\a')))))) {
    uVar7 = DELECT_09_MAY_84_0898
                      (*(undefined2 *)0x100,0x108,unaff_DS,*(undefined2 *)0x2ac,
                       (int)*(undefined4 *)0xe6,(int)((ulong)*(undefined4 *)0xe6 >> 0x10),iVar14,
                       iVar21,iVar10,uVar17);
    *(undefined2 *)((int)*(undefined4 *)0x13c + 0xc) = uVar7;
  }
  DELECT_09_MAY_84_0002(0x1ff,*(undefined2 *)0x108,iVar14,iVar21,0x120,unaff_DS,iVar10,uVar17);
  uVar7 = DEWR03_20_JUL_83_0002
                    ((int)*(undefined4 *)0xe2,(int)((ulong)*(undefined4 *)0xe2 >> 0x10),
                     (int)*(undefined4 *)0xca,(int)((ulong)*(undefined4 *)0xca >> 0x10));
  *(undefined1 *)0x2ac = (char)uVar7;
  uVar7 = DEWR04_14_JUN_84_0002(uVar7);
  *(undefined1 *)0x2ac = (char)uVar7;
  uVar6 = DELECT_09_MAY_84_134d
                    (*(undefined2 *)0x102,0x10a,unaff_DS,iVar23,iVar20,uVar7,
                     (int)*(undefined4 *)0xe2,(int)((ulong)*(undefined4 *)0xe2 >> 0x10),iVar13 + 0xe
                     ,uVar8,iVar10,uVar17);
  *(uint *)0x104 = uVar6;
  if (0x7fff < uVar6) {
    return uVar6;
  }
  *(int *)0x13c = iVar13 + 0xe;
  *(undefined2 *)0x13e = uVar8;
  if ((((*(byte *)((int)puVar12 + 0x16) & 1) != 0) && (iVar20 != 0 || iVar23 != 0)) &&
     ((*(char *)(iVar23 + 5) == '\x01' || (*(char *)(iVar23 + 5) == '\a')))) {
    uVar8 = DELECT_09_MAY_84_0898
                      (*(undefined2 *)0x102,0x10a,unaff_DS,*(undefined2 *)0x2ac,
                       (int)*(undefined4 *)0xe2,(int)((ulong)*(undefined4 *)0xe2 >> 0x10),iVar23,
                       iVar20,iVar10,uVar17);
    *(undefined2 *)((int)*(undefined4 *)0x13c + 0xc) = uVar8;
  }
  DELECT_09_MAY_84_0002(0x1ff,*(undefined2 *)0x10a,iVar23,iVar20,0x127,unaff_DS,iVar10,uVar17);
  *(undefined2 *)0x11e = 1;
  *(undefined2 *)0x11c = 0;
  *(undefined1 *)0x10e = 4;
  *(undefined2 *)0x10f = 0x20;
  *(undefined1 *)0x111 = 6;
  *(int *)0x106 = *(int *)((int)*(undefined4 *)0xca + 1) + 0x20;
  if ((*(int *)0xd0 == 0 && *(int *)0xce == 0) ||
     ((param_4 == -1 && (*(int *)((int)*(undefined4 *)0xf2 + 0x10) != 1)))) {
    iVar11 = DEOB08_12_JUL_83_0002(param_5);
    *(int *)0x106 = *(int *)0x106 + iVar11;
    iVar23 = (int)((ulong)*(undefined4 *)0xce >> 0x10);
    iVar11 = (int)*(undefined4 *)0xce;
    uVar8 = uVar22;
    if (iVar23 != 0 || iVar11 != 0) {
      iVar11 = DEDISC_20_DEC_84_089e(*(undefined2 *)0x10c,iVar11,iVar23);
      uVar8 = uVar22;
      goto LAB_0017_1708;
    }
  }
  else {
    uVar8 = (undefined2)((ulong)*(undefined4 *)0xce >> 0x10);
    iVar23 = (int)*(undefined4 *)0xce;
    DEFI07_31_OCT_83_0002(0xff,6,0,0,iVar23,uVar8);
    *(int *)0xee = iVar23;
    *(undefined2 *)0xf0 = uVar8;
    UTARI2_0002(*(undefined2 *)(iVar23 + 1),iVar23,uVar8);
    *(int *)0xee = iVar23;
    *(undefined2 *)0xf0 = uVar8;
    uVar24 = (undefined2)((ulong)*(undefined4 *)0xce >> 0x10);
    uVar7 = (undefined2)*(undefined4 *)0xce;
    iVar23 = DEFR07_31_OCT_83_0002(uVar7,uVar24);
    uVar8 = uVar22;
    UTARI2_0002(*(int *)(iVar11 + 6) - iVar23,uVar7,uVar24);
    iVar11 = UTARI2_0026((int)*(undefined4 *)0xee,(int)((ulong)*(undefined4 *)0xee >> 0x10),iVar11,
                         uVar22);
    *(int *)0xfe = iVar11;
LAB_0017_1708:
    *(int *)0x106 = *(int *)0x106 + iVar11;
  }
  uVar6 = DEFR04_16_APR_84_06cf
                    (0xffff,0xc6,unaff_DS,(undefined4 *)param_1,(int)((ulong)param_1 >> 0x10),
                     *(undefined2 *)0x106,iVar10,uVar17);
  *(uint *)0x104 = uVar6;
  if (0x7fff < uVar6) {
    return uVar6;
  }
  uVar5 = *(undefined4 *)0xc6;
  *param_2 = (int)uVar5;
  ((undefined2 *)param_2)[1] = (int)((ulong)uVar5 >> 0x10);
  uVar22 = (undefined2)((ulong)*(undefined4 *)0xc6 >> 0x10);
  puVar9 = (undefined1 *)(undefined1 *)*(undefined4 *)0xc6;
  UTARI2_0002(*(undefined2 *)(puVar9 + 1),puVar9,uVar22);
  *(undefined2 *)0xfa = puVar9;
  *(undefined2 *)0xfc = uVar22;
  uVar22 = (undefined2)((ulong)*(undefined4 *)0xca >> 0x10);
  puVar16 = (undefined1 *)(undefined1 *)*(undefined4 *)0xca;
  for (iVar11 = *(int *)(puVar16 + 1); iVar11 != 0; iVar11 = iVar11 + -1) {
    puVar3 = puVar9;
    puVar9 = puVar9 + 1;
    puVar2 = puVar16;
    puVar16 = puVar16 + 1;
    *puVar3 = *puVar2;
  }
  uVar22 = (undefined2)((ulong)*(undefined4 *)0xca >> 0x10);
  puVar9 = (undefined1 *)(undefined1 *)*(undefined4 *)0xca;
  UTARI2_0002(*(undefined2 *)(puVar9 + 1),(int)*(undefined4 *)0xfa,
              (int)((ulong)*(undefined4 *)0xfa >> 0x10));
  *(undefined2 *)0xfa = puVar9;
  *(undefined2 *)0xfc = uVar22;
  puVar16 = (undefined1 *)0x10e;
  for (iVar11 = 0x20; iVar11 != 0; iVar11 = iVar11 + -1) {
    puVar3 = puVar9;
    puVar9 = puVar9 + 1;
    puVar2 = puVar16;
    puVar16 = puVar16 + 1;
    *puVar3 = *puVar2;
  }
  uVar7 = (undefined2)((ulong)*(undefined4 *)0xfa >> 0x10);
  uVar22 = (undefined2)*(undefined4 *)0xfa;
  UTARI2_0002(0x20,uVar22,uVar7);
  *(undefined2 *)0xfa = uVar22;
  *(undefined2 *)0xfc = uVar7;
  if ((*(int *)0xd0 == 0 && *(int *)0xce == 0) ||
     ((param_4 == -1 && (*(int *)((int)*(undefined4 *)0xf2 + 0x10) != 1)))) {
    uVar5 = *(undefined4 *)0xfa;
    *(undefined2 *)0xf6 = (int)uVar5;
    *(undefined2 *)0xf8 = (int)((ulong)uVar5 >> 0x10);
    DEFR10_12_JUL_83_0002
              ((int)*(undefined4 *)0xf6,(int)((ulong)*(undefined4 *)0xf6 >> 0x10),
               (int)*(undefined4 *)0xc6,(int)((ulong)*(undefined4 *)0xc6 >> 0x10),param_5,
               (int)param_6,(int)((ulong)param_6 >> 0x10));
    uVar8 = (undefined2)((ulong)*(undefined4 *)0xf6 >> 0x10);
    iVar11 = (int)*(undefined4 *)0xf6;
    UTARI2_0002(*(undefined2 *)(iVar11 + 1),(int)*(undefined4 *)0xfa,
                (int)((ulong)*(undefined4 *)0xfa >> 0x10));
    *(int *)0xfa = iVar11;
    *(undefined2 *)0xfc = uVar8;
    uVar6 = DECNFG_21_JUN_84_0239
                      ((int)*(undefined4 *)0xf6 + 7,(int)((ulong)*(undefined4 *)0xf6 >> 0x10),0x357,
                       0x359,unaff_DS,iVar10,uVar17);
    *(uint *)0x104 = uVar6;
    if (0x7fff < uVar6) goto LAB_0017_19a0;
    if ((int)((ulong)*(undefined4 *)0xce >> 0x10) != 0 || (int)*(undefined4 *)0xce != 0) {
      DEDISC_20_DEC_84_0002
                (*(undefined2 *)((int)puVar12 + 0x46),*(undefined2 *)(puVar12 + 0x11),0,
                 *(undefined2 *)0x10c,0xfa);
    }
    uVar7 = (undefined2)((ulong)*(undefined4 *)0xc6 >> 0x10);
    uVar8 = (undefined2)*(undefined4 *)0xc6;
    uVar24 = 0;
    uVar22 = 0;
  }
  else {
    puVar2 = (undefined1 *)*(undefined4 *)0xfa;
    puVar9 = (undefined1 *)puVar2;
    *(undefined2 *)0xf6 = puVar9;
    *(undefined2 *)0xf8 = (int)((ulong)puVar2 >> 0x10);
    puVar2 = (undefined1 *)*(undefined4 *)0xee;
    puVar16 = (undefined1 *)puVar2;
    for (iVar11 = *(int *)0xfe; iVar11 != 0; iVar11 = iVar11 + -1) {
      puVar4 = puVar9;
      puVar9 = puVar9 + 1;
      puVar3 = puVar16;
      puVar16 = puVar16 + 1;
      *puVar4 = *puVar3;
    }
    uVar22 = (undefined2)((ulong)*(undefined4 *)0xfa >> 0x10);
    uVar8 = (undefined2)*(undefined4 *)0xfa;
    UTARI2_0002(*(undefined2 *)0xfe,uVar8,uVar22);
    *(undefined2 *)0xfa = uVar8;
    *(undefined2 *)0xfc = uVar22;
    while (*(uint *)0xf6 < *(uint *)0xfa) {
      uVar8 = (undefined2)((ulong)*(undefined4 *)0xf6 >> 0x10);
      iVar11 = (int)*(undefined4 *)0xf6;
      *(int *)0x134 = *(int *)(puVar12 + 0x11) + *(int *)(iVar11 + 10);
      *(int *)0x136 = *(int *)((int)puVar12 + 0x46) + *(int *)(iVar11 + 0xc);
      *(undefined2 *)0x138 = *(undefined2 *)(iVar11 + 0x14);
      *(undefined2 *)0x13a = *(undefined2 *)(iVar11 + 0x12);
      iVar11 = DEHK06_17_FEB_84_0002(0x134,unaff_DS,iVar10,uVar17);
      if (iVar11 < 0) {
        DEFR11_12_JUL_83_0002
                  ((int)*(undefined4 *)0xf6,(int)((ulong)*(undefined4 *)0xf6 >> 0x10),
                   (int)*(undefined4 *)0xc6,(int)((ulong)*(undefined4 *)0xc6 >> 0x10));
      }
      else {
        piVar1 = (int *)((int)*(undefined4 *)0xf6 + 10);
        *piVar1 = *piVar1 + *(int *)(puVar12 + 0x11);
        piVar1 = (int *)((int)*(undefined4 *)0xf6 + 0xc);
        *piVar1 = *piVar1 + *(int *)((int)puVar12 + 0x46);
      }
      uVar8 = (undefined2)((ulong)*(undefined4 *)0xf6 >> 0x10);
      iVar11 = (int)*(undefined4 *)0xf6;
      UTARI2_0002(*(undefined2 *)(iVar11 + 1),iVar11,uVar8);
      *(int *)0xf6 = iVar11;
      *(undefined2 *)0xf8 = uVar8;
    }
    uVar7 = (undefined2)((ulong)*(undefined4 *)0xc6 >> 0x10);
    uVar8 = (undefined2)*(undefined4 *)0xc6;
    uVar24 = (undefined2)((ulong)*(undefined4 *)0xce >> 0x10);
    uVar22 = (undefined2)*(undefined4 *)0xce;
  }
  DEWRUT_26_JUN_84_0626
            ((int)*(undefined4 *)0xca,(int)((ulong)*(undefined4 *)0xca >> 0x10),uVar22,uVar24,uVar8,
             uVar7,iVar10,uVar17);
  uVar6 = DEPG02_18_JUL_83_0002
                    ((int)param_3,(int)((ulong)param_3 >> 0x10),(int)puVar12[2],
                     (int)((ulong)puVar12[2] >> 0x10),(int)*param_1,(int)((ulong)*param_1 >> 0x10),
                     (int)*(undefined4 *)0xce,(int)((ulong)*(undefined4 *)0xce >> 0x10),
                     (int)*(undefined4 *)0xc6,(int)((ulong)*(undefined4 *)0xc6 >> 0x10),iVar10,
                     uVar17);
  *(uint *)0x104 = uVar6;
  if (uVar6 < 0x8000) {
    uVar5 = *(undefined4 *)0xc6;
    uVar17 = (undefined2)((ulong)*(undefined4 *)0xea >> 0x10);
    iVar11 = (int)*(undefined4 *)0xea;
    *(undefined2 *)(iVar11 + 0x3a) = (int)uVar5;
    *(undefined2 *)(iVar11 + 0x3c) = (int)((ulong)uVar5 >> 0x10);
    uVar5 = *param_1;
    uVar17 = (undefined2)((ulong)*(undefined4 *)0xea >> 0x10);
    iVar11 = (int)*(undefined4 *)0xea;
    *(undefined2 *)(iVar11 + 0x3e) = (int)uVar5;
    *(undefined2 *)(iVar11 + 0x40) = (int)((ulong)uVar5 >> 0x10);
    return 2;
  }
LAB_0017_19a0:
  uVar6 = switchD_0017:0626::caseD_2e
                    (uVar6,(int)*(undefined4 *)0xc6,(int)((ulong)*(undefined4 *)0xc6 >> 0x10),
                     (int)*param_1,(int)((ulong)*param_1 >> 0x10),iVar10,uVar17);
  return uVar6;
}


// ---- FUN_0017_19e6 @ 0017:19e6

uint FUN_0017_19e6(undefined4 *param_1,undefined2 *param_2,undefined4 param_3,undefined4 param_4,
                  undefined4 param_5,undefined4 param_6,undefined4 param_7,undefined4 param_8,
                  undefined4 *param_9,undefined4 param_10)

{
  int *piVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  undefined4 uVar4;
  undefined1 *puVar5;
  undefined1 uVar6;
  int iVar7;
  uint uVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  int iVar11;
  int iVar12;
  int iVar13;
  undefined4 *puVar14;
  undefined4 *puVar15;
  undefined1 *puVar16;
  undefined1 *puVar17;
  undefined2 uVar18;
  undefined2 uVar19;
  int iVar20;
  int iVar21;
  undefined2 uVar22;
  undefined2 uVar23;
  undefined2 uVar24;
  undefined2 uVar25;
  undefined2 unaff_DS;
  
  uVar18 = (undefined2)((ulong)param_10 >> 0x10);
  iVar12 = (int)param_10;
  uVar19 = (undefined2)((ulong)*(undefined4 *)(iVar12 + 2) >> 0x10);
  iVar13 = (int)*(undefined4 *)(iVar12 + 2);
  *(int *)0x160 = iVar13;
  *(undefined2 *)0x162 = uVar19;
  *(int *)0x158 = iVar13 + 0x18;
  *(undefined2 *)0x15a = uVar19;
  uVar4 = *(undefined4 *)0x160;
  *(int *)0x15c = (int)uVar4 + 0x1c;
  *(undefined2 *)0x15e = (int)((ulong)uVar4 >> 0x10);
  *(undefined2 *)0x1ae = 0;
  *(undefined2 *)0x1b0 = 0;
  *(undefined2 *)0x164 = 0x1ae;
  *(undefined2 *)0x166 = unaff_DS;
  *(undefined2 *)0x168 = 0x1b0;
  *(undefined2 *)0x16a = unaff_DS;
  uVar4 = *param_9;
  *(undefined2 *)0x144 = (int)uVar4;
  *(undefined2 *)0x146 = (int)((ulong)uVar4 >> 0x10);
  iVar13 = (int)param_7;
  iVar20 = (int)((ulong)param_7 >> 0x10);
  if ((param_8._2_2_ == 0 && (int)param_8 == 0) ||
     (((*(char *)((int)*(undefined4 *)0x160 + 3) != '\0' || (*(char *)((int)param_8 + 5) != '\x03'))
      && ((*(char *)((int)*(undefined4 *)0x160 + 3) != '\x01' ||
          (*(char *)((int)param_8 + 5) != '\x04')))))) {
    *(int *)0x170 = iVar13;
    *(int *)0x172 = iVar20;
    *(undefined2 *)0x174 = (int)param_5;
    *(undefined2 *)0x176 = (int)((ulong)param_5 >> 0x10);
    iVar11 = *(int *)(iVar13 + 6) - *(int *)(iVar13 + 1);
    iVar7 = DEFR07_31_OCT_83_0002(iVar13,iVar20);
    *(int *)0x19c = iVar11 - iVar7;
    uVar4 = *(undefined4 *)0x158;
    *(undefined2 *)0x16c = (int)uVar4;
    *(undefined2 *)0x16e = (int)((ulong)uVar4 >> 0x10);
    *(undefined2 *)0x168 = 0x1b2;
    *(undefined2 *)0x16a = unaff_DS;
    uVar19 = DEWR03_20_JUL_83_0002
                       ((int)*(undefined4 *)0x158,(int)((ulong)*(undefined4 *)0x158 >> 0x10),
                        (int)*(undefined4 *)0x144,(int)((ulong)*(undefined4 *)0x144 >> 0x10));
    *(undefined1 *)0x2ae = (char)uVar19;
    uVar6 = DEWR04_14_JUN_84_0002(uVar19);
  }
  else {
    *(int *)0x170 = (int)param_8;
    *(int *)0x172 = param_8._2_2_;
    *(undefined2 *)0x174 = (int)param_6;
    *(undefined2 *)0x176 = (int)((ulong)param_6 >> 0x10);
    iVar11 = *(int *)((int)param_8 + 6) - *(int *)((int)param_8 + 1);
    iVar7 = DEFR07_31_OCT_83_0002((int)param_8,param_8._2_2_);
    *(int *)0x19c = iVar11 - iVar7;
    uVar4 = *(undefined4 *)0x15c;
    *(undefined2 *)0x16c = (int)uVar4;
    *(undefined2 *)0x16e = (int)((ulong)uVar4 >> 0x10);
    *(undefined2 *)0x164 = 0x1b2;
    *(undefined2 *)0x166 = unaff_DS;
    uVar6 = DEWR03_20_JUL_83_0002
                      ((int)*(undefined4 *)0x15c,(int)((ulong)*(undefined4 *)0x15c >> 0x10),
                       (int)*(undefined4 *)0x144,(int)((ulong)*(undefined4 *)0x144 >> 0x10));
  }
  *(undefined1 *)0x2ae = uVar6;
  uVar19 = (undefined2)((ulong)param_9 >> 0x10);
  puVar14 = (undefined4 *)param_9;
  iVar21 = (int)((ulong)puVar14[1] >> 0x10);
  iVar7 = (int)puVar14[1];
  iVar11 = (int)param_4;
  uVar10 = (undefined2)((ulong)param_4 >> 0x10);
  if (iVar21 == 0 && iVar7 == 0) {
    *(undefined2 *)0x19e = 0;
    *(undefined2 *)0x1a0 = 0;
    *(undefined2 *)0x1a2 = 0;
    *(undefined2 *)0x1a4 = 0;
    *(undefined2 *)0x1a6 = 0;
  }
  else {
    puVar15 = puVar14;
    DEFI07_31_OCT_83_0002(0xff,6,0,0,iVar7,iVar21);
    *(undefined2 *)0x1a0 = puVar15;
    *(int *)0x1a2 = iVar21;
    uVar22 = (undefined2)((ulong)puVar14[1] >> 0x10);
    iVar7 = (int)puVar14[1];
    uVar8 = DEDISC_20_DEC_84_0ab2((int)puVar14[3],(int)((ulong)puVar14[3] >> 0x10),iVar7,uVar22);
    *(uint *)0x190 = uVar8;
    if ((int)uVar8 < 0) goto LAB_0017_1be4;
    *(undefined2 *)0x19e = *(undefined2 *)0x190;
    uVar4 = *(undefined4 *)0x1a0;
    *(int *)0x1a4 = (int)uVar4 + 0x12;
    *(undefined2 *)0x1a6 = (int)((ulong)uVar4 >> 0x10);
  }
  if ((*(byte *)((int)puVar14 + 0x13) & 1) != 0) {
    FUN_0017_1354(iVar11,uVar10);
  }
  iVar7 = iVar12;
  uVar22 = uVar18;
  uVar8 = FUN_0017_1154(0x194);
  *(uint *)0x190 = uVar8;
LAB_0017_1be4:
  if (-1 < (int)uVar8) {
    uVar9 = DEWR03_20_JUL_83_0002
                      ((int)*(undefined4 *)0x15c,(int)((ulong)*(undefined4 *)0x15c >> 0x10),
                       (int)*(undefined4 *)0x144,(int)((ulong)*(undefined4 *)0x144 >> 0x10));
    *(undefined1 *)0x2ad = (char)uVar9;
    uVar8 = DELECT_09_MAY_84_134d
                      (*(undefined2 *)0x192,(int)*(undefined4 *)0x164,
                       (int)((ulong)*(undefined4 *)0x164 >> 0x10),(int)param_8,param_8._2_2_,uVar9,
                       (int)*(undefined4 *)0x15c,(int)((ulong)*(undefined4 *)0x15c >> 0x10),iVar11,
                       uVar10,iVar12,uVar18);
    *(uint *)0x190 = uVar8;
  }
  if (uVar8 < 0x8000) {
    *(int *)0x1c0 = iVar11;
    *(undefined2 *)0x1c2 = uVar10;
    if (((((*(byte *)((int)puVar14 + 0x16) & 1) != 0) && (param_8._2_2_ != 0 || (int)param_8 != 0))
        && ((*(char *)((int)param_8 + 5) == '\x01' || (*(char *)((int)param_8 + 5) == '\a')))) &&
       ((iVar20 == 0 && iVar13 == 0 ||
        ((*(char *)(iVar13 + 5) != '\x01' && (*(char *)(iVar13 + 5) != '\a')))))) {
      uVar9 = DELECT_09_MAY_84_0898
                        (*(undefined2 *)0x192,(int)*(undefined4 *)0x164,
                         (int)((ulong)*(undefined4 *)0x164 >> 0x10),*(undefined2 *)0x2ad,
                         (int)*(undefined4 *)0x15c,(int)((ulong)*(undefined4 *)0x15c >> 0x10),
                         (int)param_8,param_8._2_2_,iVar12,uVar18);
      *(undefined2 *)((int)*(undefined4 *)0x1c0 + 0xc) = uVar9;
    }
    uVar9 = DEWR03_20_JUL_83_0002
                      ((int)*(undefined4 *)0x158,(int)((ulong)*(undefined4 *)0x158 >> 0x10),
                       (int)*(undefined4 *)0x144,(int)((ulong)*(undefined4 *)0x144 >> 0x10));
    *(undefined1 *)0x2ad = (char)uVar9;
    uVar9 = DEWR04_14_JUN_84_0002(uVar9);
    *(undefined1 *)0x2ad = (char)uVar9;
    uVar8 = DELECT_09_MAY_84_134d
                      (*(undefined2 *)0x194,(int)*(undefined4 *)0x168,
                       (int)((ulong)*(undefined4 *)0x168 >> 0x10),iVar13,iVar20,uVar9,
                       (int)*(undefined4 *)0x158,(int)((ulong)*(undefined4 *)0x158 >> 0x10),
                       iVar11 + 0xe,uVar10,iVar12,uVar18);
    *(uint *)0x190 = uVar8;
    if (uVar8 < 0x8000) {
      *(int *)0x1c0 = iVar11 + 0xe;
      *(undefined2 *)0x1c2 = uVar10;
      if ((((*(byte *)((int)puVar14 + 0x16) & 1) != 0) && (iVar20 != 0 || iVar13 != 0)) &&
         ((*(char *)(iVar13 + 5) == '\x01' || (*(char *)(iVar13 + 5) == '\a')))) {
        uVar10 = DELECT_09_MAY_84_0898
                           (*(undefined2 *)0x194,(int)*(undefined4 *)0x168,
                            (int)((ulong)*(undefined4 *)0x168 >> 0x10),*(undefined2 *)0x2ad,
                            (int)*(undefined4 *)0x158,(int)((ulong)*(undefined4 *)0x158 >> 0x10),
                            iVar13,iVar20,iVar12,uVar18);
        *(undefined2 *)((int)*(undefined4 *)0x1c0 + 0xc) = uVar10;
      }
      uVar4 = *(undefined4 *)0x1b2;
      *(undefined2 *)0x17c = (int)uVar4;
      *(undefined2 *)0x17e = (int)((ulong)uVar4 >> 0x10);
      uVar9 = (undefined2)((ulong)*(undefined4 *)0x170 >> 0x10);
      uVar10 = (undefined2)*(undefined4 *)0x170;
      DEFI07_31_OCT_83_0002(0xff,6,0,0,uVar10,uVar9);
      *(undefined2 *)0x18c = uVar10;
      *(undefined2 *)0x18e = uVar9;
      UTARI2_0002(0x12,uVar10,uVar9);
      *(undefined2 *)0x184 = uVar10;
      *(undefined2 *)0x186 = uVar9;
      uVar23 = (undefined2)((ulong)*(undefined4 *)0x18c >> 0x10);
      iVar11 = (int)*(undefined4 *)0x18c;
      UTARI2_0002(*(int *)(iVar11 + 0x10) * 0xe,uVar10,uVar9);
      *(int *)0x188 = iVar11;
      *(undefined2 *)0x18a = uVar23;
      uVar10 = (undefined2)((ulong)*(undefined4 *)0x17c >> 0x10);
      iVar11 = (int)*(undefined4 *)0x17c;
      uVar8 = (*(int *)(iVar11 + 0x16) - 9U) / 4;
      *(uint *)0x1ac = uVar8;
      *(int *)0x19a =
           *(int *)(iVar11 + 1) * 2 + *(int *)0x1b6 * -4 + ((uVar8 - *(int *)0x1b6) + -1) * -4;
      if (*(char *)0x1bf == '\x02') {
        *(int *)0x19a = *(int *)0x19a + -4;
      }
      iVar21 = (*(int *)0x19c + *(int *)((int)*(undefined4 *)0x144 + 1) + *(int *)0x19a + 0x24) -
               *(int *)((int)*(undefined4 *)0x17c + 1);
      iVar11 = DEDISC_20_DEC_84_089e
                         (*(undefined2 *)0x19e,(int)puVar14[1],(int)((ulong)puVar14[1] >> 0x10));
      *(int *)0x19c = iVar11 + iVar21;
      uVar8 = DEFR04_16_APR_84_06cf
                        (*(undefined2 *)((int)*(undefined4 *)0x170 + 3),0x140,unaff_DS,
                         (undefined4 *)param_1,(int)((ulong)param_1 >> 0x10),iVar11 + iVar21,iVar12,
                         uVar18);
      *(uint *)0x190 = uVar8;
      if (uVar8 < 0x8000) {
        uVar4 = *(undefined4 *)0x140;
        *param_2 = (int)uVar4;
        ((undefined2 *)param_2)[1] = (int)((ulong)uVar4 >> 0x10);
        *(undefined2 *)0x196 = *(undefined2 *)((int)*(undefined4 *)0x140 + 6);
        uVar10 = (undefined2)((ulong)*(undefined4 *)0x17c >> 0x10);
        iVar11 = (int)*(undefined4 *)0x17c;
        UTARI2_0002(*(undefined2 *)(iVar11 + 1),iVar11,uVar10);
        *(int *)0x164 = iVar11;
        *(undefined2 *)0x166 = uVar10;
        uVar24 = (undefined2)((ulong)*(undefined4 *)0x140 >> 0x10);
        uVar9 = (undefined2)*(undefined4 *)0x140;
        uVar25 = (undefined2)((ulong)*(undefined4 *)0x170 >> 0x10);
        uVar23 = (undefined2)*(undefined4 *)0x170;
        uVar10 = UTARI2_0026(uVar23,uVar25,(int)*(undefined4 *)0x17c,
                             (int)((ulong)*(undefined4 *)0x17c >> 0x10));
        UTARI2_0002(uVar10,uVar9,uVar24);
        *(undefined2 *)0x168 = uVar23;
        *(undefined2 *)0x16a = uVar25;
        iVar11 = UTARI2_0026((int)*(undefined4 *)0x170,(int)((ulong)*(undefined4 *)0x170 >> 0x10),
                             (int)*(undefined4 *)0x17c,(int)((ulong)*(undefined4 *)0x17c >> 0x10));
        puVar16 = (undefined1 *)(undefined1 *)*(undefined4 *)0x170;
        puVar5 = (undefined1 *)*(undefined4 *)0x140;
        puVar17 = (undefined1 *)puVar5;
        for (; iVar11 != 0; iVar11 = iVar11 + -1) {
          puVar3 = puVar17;
          puVar17 = puVar17 + 1;
          puVar2 = puVar16;
          puVar16 = puVar16 + 1;
          *puVar3 = *puVar2;
        }
        *(undefined2 *)((int)*(undefined4 *)0x140 + 6) = *(undefined2 *)0x196;
        puVar16 = (undefined1 *)(undefined1 *)*(undefined4 *)0x144;
        puVar5 = (undefined1 *)*(undefined4 *)0x168;
        puVar17 = (undefined1 *)puVar5;
        for (iVar11 = *(int *)(puVar16 + 1); iVar11 != 0; iVar11 = iVar11 + -1) {
          puVar3 = puVar17;
          puVar17 = puVar17 + 1;
          puVar2 = puVar16;
          puVar16 = puVar16 + 1;
          *puVar3 = *puVar2;
        }
        uVar10 = (undefined2)((ulong)*(undefined4 *)0x144 >> 0x10);
        iVar11 = (int)*(undefined4 *)0x144;
        UTARI2_0002(*(undefined2 *)(iVar11 + 1),(int)*(undefined4 *)0x168,
                    (int)((ulong)*(undefined4 *)0x168 >> 0x10));
        *(int *)0x168 = iVar11;
        *(undefined2 *)0x16a = uVar10;
        iVar11 = UTARI2_0026((int)*(undefined4 *)0x164,(int)((ulong)*(undefined4 *)0x164 >> 0x10),
                             (int)*(undefined4 *)0x18c,(int)((ulong)*(undefined4 *)0x18c >> 0x10));
        puVar16 = (undefined1 *)(undefined1 *)*(undefined4 *)0x164;
        puVar5 = (undefined1 *)*(undefined4 *)0x168;
        puVar17 = (undefined1 *)puVar5;
        for (; iVar11 != 0; iVar11 = iVar11 + -1) {
          puVar3 = puVar17;
          puVar17 = puVar17 + 1;
          puVar2 = puVar16;
          puVar16 = puVar16 + 1;
          *puVar3 = *puVar2;
        }
        uVar24 = (undefined2)((ulong)*(undefined4 *)0x168 >> 0x10);
        uVar9 = (undefined2)*(undefined4 *)0x168;
        uVar25 = (undefined2)((ulong)*(undefined4 *)0x164 >> 0x10);
        uVar23 = (undefined2)*(undefined4 *)0x164;
        uVar10 = UTARI2_0026(uVar23,uVar25,(int)*(undefined4 *)0x18c,
                             (int)((ulong)*(undefined4 *)0x18c >> 0x10));
        UTARI2_0002(uVar10,uVar9,uVar24);
        *(undefined2 *)0x168 = uVar23;
        *(undefined2 *)0x16a = uVar25;
        uVar4 = *(undefined4 *)0x18c;
        *(undefined2 *)0x164 = (int)uVar4;
        *(undefined2 *)0x166 = (int)((ulong)uVar4 >> 0x10);
        uVar8 = FUN_0017_0303(*(undefined2 *)0x2ae,(int)*(undefined4 *)0x16c,
                              (int)((ulong)*(undefined4 *)0x16c >> 0x10),0x1b2,unaff_DS,
                              (int)*(undefined4 *)0x168,(int)((ulong)*(undefined4 *)0x168 >> 0x10),
                              (int)*(undefined4 *)0x17c,(int)((ulong)*(undefined4 *)0x17c >> 0x10),
                              iVar12,uVar18);
        *(uint *)0x190 = uVar8;
        if (uVar8 < 0x8000) {
          uVar10 = (undefined2)((ulong)*(undefined4 *)0x168 >> 0x10);
          puVar17 = (undefined1 *)(undefined1 *)*(undefined4 *)0x168;
          UTARI2_0002(*(undefined2 *)0x19a,puVar17,uVar10);
          *(undefined2 *)0x168 = puVar17;
          *(undefined2 *)0x16a = uVar10;
          puVar5 = (undefined1 *)*(undefined4 *)0x164;
          puVar16 = (undefined1 *)puVar5;
          for (iVar11 = *(int *)((int)*(undefined4 *)0x18c + 1); iVar11 != 0; iVar11 = iVar11 + -1)
          {
            puVar3 = puVar17;
            puVar17 = puVar17 + 1;
            puVar2 = puVar16;
            puVar16 = puVar16 + 1;
            *puVar3 = *puVar2;
          }
          if ((param_8._2_2_ == 0 && (int)param_8 == 0) ||
             (((*(char *)((int)param_8 + 5) != '\x03' ||
               (*(char *)((int)*(undefined4 *)0x160 + 3) != '\0')) &&
              ((*(char *)((int)param_8 + 5) != '\x04' ||
               (*(char *)((int)*(undefined4 *)0x160 + 3) != '\x01')))))) {
            *(int *)0x1b0 = *(int *)((int)*(undefined4 *)0x18c + 0xe) + 1;
          }
          else {
            *(int *)0x1ae = *(int *)((int)*(undefined4 *)0x18c + 0xe) + 1;
          }
          uVar9 = (undefined2)((ulong)*(undefined4 *)0x168 >> 0x10);
          uVar10 = (undefined2)*(undefined4 *)0x168;
          UTARI2_0002(0x12,uVar10,uVar9);
          *(undefined2 *)0x180 = uVar10;
          *(undefined2 *)0x182 = uVar9;
          iVar11 = (int)*(undefined4 *)0x180 + (*(int *)0x1b8 + -1) * 0xe;
          DELECT_09_MAY_84_0002
                    (CONCAT11((char)((uint)iVar11 >> 8),0xff),*(undefined2 *)0x1ae,(int)param_8,
                     param_8._2_2_,iVar11,(int)((ulong)*(undefined4 *)0x180 >> 0x10),iVar12,uVar18);
          uVar8 = (int)*(undefined4 *)0x180 + (*(int *)0x1b8 + -1) * 0xe;
          DELECT_09_MAY_84_0002
                    (uVar8 & 0xff00,*(undefined2 *)0x1b0,iVar13,iVar20,uVar8,
                     (int)((ulong)*(undefined4 *)0x180 >> 0x10),iVar12,uVar18);
          *(undefined2 *)
           ((int)*(undefined4 *)0x180 + *(int *)((int)*(undefined4 *)0x18c + 0x10) * 0xe) =
               *(undefined2 *)((int)*(undefined4 *)0x184 + (*(int *)0x1b8 + -1) * 0xe);
          *(undefined1 *)
           ((int)*(undefined4 *)0x180 + *(int *)((int)*(undefined4 *)0x18c + 0x10) * 0xe + 4) =
               *(undefined1 *)((int)*(undefined4 *)0x184 + (*(int *)0x1b8 + -1) * 0xe + 4);
          *(undefined2 *)
           ((int)*(undefined4 *)0x180 + *(int *)((int)*(undefined4 *)0x18c + 0x10) * 0xe + 5) =
               *(undefined2 *)((int)*(undefined4 *)0x184 + (*(int *)0x1b8 + -1) * 0xe + 5);
          *(undefined2 *)
           ((int)*(undefined4 *)0x180 + *(int *)((int)*(undefined4 *)0x18c + 0x10) * 0xe + 2) =
               *(undefined2 *)((int)*(undefined4 *)0x184 + (*(int *)0x1b8 + -1) * 0xe + 2);
          *(undefined2 *)
           ((int)*(undefined4 *)0x180 + *(int *)((int)*(undefined4 *)0x18c + 0x10) * 0xe + 7) =
               *(undefined2 *)((int)*(undefined4 *)0x140 + 3);
          *(undefined1 *)
           ((int)*(undefined4 *)0x180 + *(int *)((int)*(undefined4 *)0x18c + 0x10) * 0xe + 0xb) = 3;
          *(undefined2 *)
           ((int)*(undefined4 *)0x180 + *(int *)((int)*(undefined4 *)0x18c + 0x10) * 0xe + 0xc) = 0;
          uVar10 = (undefined2)((ulong)*(undefined4 *)0x18c >> 0x10);
          iVar13 = (int)*(undefined4 *)0x18c;
          *(int *)((int)*(undefined4 *)0x180 + *(int *)(iVar13 + 0x10) * 0xe + 9) =
               *(int *)(iVar13 + 0xe) + 1;
          *(undefined2 *)
           ((int)*(undefined4 *)0x180 + *(int *)((int)*(undefined4 *)0x18c + 0x10) * 0xe + 0x15) =
               *(undefined2 *)((int)*(undefined4 *)0x184 + (*(int *)0x1b8 + -1) * 0xe + 7);
          *(undefined1 *)
           ((int)*(undefined4 *)0x180 + *(int *)((int)*(undefined4 *)0x18c + 0x10) * 0xe + 0x19) =
               *(undefined1 *)((int)*(undefined4 *)0x184 + (*(int *)0x1b8 + -1) * 0xe + 0xb);
          *(undefined2 *)
           ((int)*(undefined4 *)0x180 + *(int *)((int)*(undefined4 *)0x18c + 0x10) * 0xe + 0x1a) =
               *(undefined2 *)((int)*(undefined4 *)0x184 + (*(int *)0x1b8 + -1) * 0xe + 0xc);
          *(undefined2 *)
           ((int)*(undefined4 *)0x180 + *(int *)((int)*(undefined4 *)0x18c + 0x10) * 0xe + 0x17) =
               *(undefined2 *)((int)*(undefined4 *)0x184 + (*(int *)0x1b8 + -1) * 0xe + 9);
          *(undefined2 *)
           ((int)*(undefined4 *)0x180 + *(int *)((int)*(undefined4 *)0x18c + 0x10) * 0xe + 0xe) =
               *(undefined2 *)((int)*(undefined4 *)0x140 + 3);
          *(undefined1 *)
           ((int)*(undefined4 *)0x180 + *(int *)((int)*(undefined4 *)0x18c + 0x10) * 0xe + 0x12) = 3
          ;
          *(undefined2 *)
           ((int)*(undefined4 *)0x180 + *(int *)((int)*(undefined4 *)0x18c + 0x10) * 0xe + 0x13) = 0
          ;
          uVar10 = (undefined2)((ulong)*(undefined4 *)0x18c >> 0x10);
          iVar13 = (int)*(undefined4 *)0x18c;
          *(int *)((int)*(undefined4 *)0x180 + *(int *)(iVar13 + 0x10) * 0xe + 0x10) =
               *(int *)(iVar13 + 0xe) + 1;
          if (*(char *)((int)*(undefined4 *)0x180 + *(int *)((int)*(undefined4 *)0x18c + 0x10) * 0xe
                       + 4) == '\x03') {
            *(undefined2 *)0x1a8 = 1;
          }
          else {
            *(undefined2 *)0x1a8 = 2;
          }
          uVar10 = (undefined2)((ulong)*(undefined4 *)0x168 >> 0x10);
          iVar13 = (int)*(undefined4 *)0x168;
          *(int *)0x18c = iVar13;
          *(undefined2 *)0x18e = uVar10;
          piVar1 = (int *)(iVar13 + 0x10);
          *piVar1 = *piVar1 + 2;
          uVar10 = (undefined2)((ulong)*(undefined4 *)0x18c >> 0x10);
          iVar13 = (int)*(undefined4 *)0x18c;
          *(int *)(iVar13 + 1) = *(int *)(iVar13 + 1) + 0x24;
          uVar4 = *(undefined4 *)0x188;
          *(undefined2 *)0x164 = (int)uVar4;
          *(undefined2 *)0x166 = (int)((ulong)uVar4 >> 0x10);
          uVar10 = (undefined2)((ulong)*(undefined4 *)0x18c >> 0x10);
          iVar13 = (int)*(undefined4 *)0x18c;
          UTARI2_0002(*(int *)(iVar13 + 0x10) * 0xe + 0x12,(int)*(undefined4 *)0x168,
                      (int)((ulong)*(undefined4 *)0x168 >> 0x10));
          *(int *)0x168 = iVar13;
          *(undefined2 *)0x16a = uVar10;
          puVar16 = (undefined1 *)(undefined1 *)*(undefined4 *)0x164;
          puVar5 = (undefined1 *)*(undefined4 *)0x168;
          puVar17 = (undefined1 *)puVar5;
          for (iVar13 = *(int *)((int)*(undefined4 *)0x18c + 0xe) * 8; iVar13 != 0;
              iVar13 = iVar13 + -1) {
            puVar3 = puVar17;
            puVar17 = puVar17 + 1;
            puVar2 = puVar16;
            puVar16 = puVar16 + 1;
            *puVar3 = *puVar2;
          }
          uVar4 = *(undefined4 *)0x168;
          *(undefined2 *)0x188 = (int)uVar4;
          *(undefined2 *)0x18a = (int)((ulong)uVar4 >> 0x10);
          if (*(char *)((int)*(undefined4 *)0x184 + (*(int *)0x1b8 + -1) * 0xe + 4) == '\x03') {
            *(undefined2 *)0x198 = 0;
            while (*(uint *)0x198 < 4) {
              iVar13 = (*(int *)((int)*(undefined4 *)0x184 + (*(int *)0x1b8 + -1) * 0xe + 2) + -1) *
                       8 + *(int *)0x198 * 2;
              if (*(int *)((int)*(undefined4 *)0x188 + iVar13) == *(int *)0x1b8) {
                *(int *)((int)*(undefined4 *)0x188 + iVar13) =
                     *(int *)((int)*(undefined4 *)0x18c + 0x10) + -1;
              }
              *(int *)0x198 = *(int *)0x198 + 1;
            }
          }
          if (*(char *)((int)*(undefined4 *)0x184 + (*(int *)0x1b8 + -1) * 0xe + 0xb) == '\x03') {
            *(undefined2 *)0x198 = 0;
            while (*(uint *)0x198 < 4) {
              iVar13 = (*(int *)((int)*(undefined4 *)0x184 + (*(int *)0x1b8 + -1) * 0xe + 9) + -1) *
                       8 + *(int *)0x198 * 2;
              if (*(int *)((int)*(undefined4 *)0x188 + iVar13) == *(int *)0x1b8) {
                *(undefined2 *)((int)*(undefined4 *)0x188 + iVar13) =
                     *(undefined2 *)((int)*(undefined4 *)0x18c + 0x10);
              }
              *(int *)0x198 = *(int *)0x198 + 1;
            }
          }
          *(undefined2 *)((int)*(undefined4 *)0x188 + *(int *)((int)*(undefined4 *)0x18c + 0xe) * 8)
               = *(undefined2 *)0x1b8;
          uVar10 = (undefined2)((ulong)*(undefined4 *)0x18c >> 0x10);
          iVar13 = (int)*(undefined4 *)0x18c;
          *(int *)((int)*(undefined4 *)0x188 + *(int *)(iVar13 + 0xe) * 8 + 2) =
               *(int *)(iVar13 + 0x10) + -1;
          uVar10 = (undefined2)((ulong)*(undefined4 *)0x18c >> 0x10);
          iVar13 = (int)*(undefined4 *)0x18c;
          *(undefined2 *)((int)*(undefined4 *)0x188 + *(int *)(iVar13 + 0xe) * 8 + 4) =
               *(undefined2 *)(iVar13 + 0x10);
          *(undefined2 *)
           ((int)*(undefined4 *)0x188 + *(int *)((int)*(undefined4 *)0x18c + 0xe) * 8 + 6) = 0;
          piVar1 = (int *)((int)*(undefined4 *)0x18c + 0xe);
          *piVar1 = *piVar1 + 1;
          uVar10 = (undefined2)((ulong)*(undefined4 *)0x18c >> 0x10);
          iVar13 = (int)*(undefined4 *)0x18c;
          UTARI2_0002((*(int *)(iVar13 + 0xe) + -1) * 8,(int)*(undefined4 *)0x164,
                      (int)((ulong)*(undefined4 *)0x164 >> 0x10));
          *(int *)0x164 = iVar13;
          *(undefined2 *)0x166 = uVar10;
          uVar10 = (undefined2)((ulong)*(undefined4 *)0x18c >> 0x10);
          iVar13 = (int)*(undefined4 *)0x18c;
          UTARI2_0002(*(int *)(iVar13 + 0xe) * 8,(int)*(undefined4 *)0x168,
                      (int)((ulong)*(undefined4 *)0x168 >> 0x10));
          *(int *)0x168 = iVar13;
          *(undefined2 *)0x16a = uVar10;
          if (*(int *)((int)puVar14 + 6) != 0 || *(int *)(puVar14 + 1) != 0) {
            uVar10 = DEDISC_20_DEC_84_0ab2
                               ((int)*(undefined4 *)0x17c,(int)((ulong)*(undefined4 *)0x17c >> 0x10)
                                ,(int)*(undefined4 *)0x170,
                                (int)((ulong)*(undefined4 *)0x170 >> 0x10));
            *(undefined2 *)0x1aa = uVar10;
            DEDISC_20_DEC_84_0002
                      (*(undefined2 *)((int)puVar14 + 0x46),*(undefined2 *)(puVar14 + 0x11),uVar10,
                       *(undefined2 *)0x19e,0x168);
          }
          uVar23 = (undefined2)((ulong)*(undefined4 *)0x170 >> 0x10);
          uVar9 = (undefined2)*(undefined4 *)0x170;
          iVar13 = DEFR07_31_OCT_83_0002(uVar9,uVar23);
          uVar10 = uVar22;
          UTARI2_0002(*(int *)(iVar7 + 6) - iVar13,uVar9,uVar23);
          iVar13 = UTARI2_0026((int)*(undefined4 *)0x164,(int)((ulong)*(undefined4 *)0x164 >> 0x10),
                               iVar7,uVar22);
          puVar16 = (undefined1 *)(undefined1 *)*(undefined4 *)0x164;
          puVar5 = (undefined1 *)*(undefined4 *)0x168;
          puVar17 = (undefined1 *)puVar5;
          for (; iVar13 != 0; iVar13 = iVar13 + -1) {
            puVar3 = puVar17;
            puVar17 = puVar17 + 1;
            puVar2 = puVar16;
            puVar16 = puVar16 + 1;
            *puVar3 = *puVar2;
          }
          DEWRUT_26_JUN_84_0626
                    ((int)*(undefined4 *)0x144,(int)((ulong)*(undefined4 *)0x144 >> 0x10),
                     (int)*(undefined4 *)0x170,(int)((ulong)*(undefined4 *)0x170 >> 0x10),
                     (int)*(undefined4 *)0x140,(int)((ulong)*(undefined4 *)0x140 >> 0x10),iVar12,
                     uVar18);
          uVar10 = (undefined2)((ulong)param_3 >> 0x10);
          uVar8 = DEPG02_18_JUL_83_0002
                            ((int)param_3,uVar10,(int)*(undefined4 *)0x174,
                             (int)((ulong)*(undefined4 *)0x174 >> 0x10),0,0,
                             (int)*(undefined4 *)0x170,(int)((ulong)*(undefined4 *)0x170 >> 0x10),0,
                             0,iVar12,uVar18);
          *(uint *)0x190 = uVar8;
          if (-1 < (int)uVar8) {
            uVar8 = DEPG02_18_JUL_83_0002
                              ((int)param_3,uVar10,(int)puVar14[2],(int)((ulong)puVar14[2] >> 0x10),
                               (int)*param_1,(int)((ulong)*param_1 >> 0x10),(int)puVar14[1],
                               (int)((ulong)puVar14[1] >> 0x10),(int)*(undefined4 *)0x140,
                               (int)((ulong)*(undefined4 *)0x140 >> 0x10),iVar12,uVar18);
            *(uint *)0x190 = uVar8;
            if (uVar8 < 0x8000) {
              uVar4 = *(undefined4 *)0x140;
              uVar18 = (undefined2)((ulong)*(undefined4 *)0x160 >> 0x10);
              iVar13 = (int)*(undefined4 *)0x160;
              *(undefined2 *)(iVar13 + 0x3a) = (int)uVar4;
              *(undefined2 *)(iVar13 + 0x3c) = (int)((ulong)uVar4 >> 0x10);
              uVar4 = *param_1;
              uVar18 = (undefined2)((ulong)*(undefined4 *)0x160 >> 0x10);
              iVar13 = (int)*(undefined4 *)0x160;
              *(undefined2 *)(iVar13 + 0x3e) = (int)uVar4;
              *(undefined2 *)(iVar13 + 0x40) = (int)((ulong)uVar4 >> 0x10);
              return 2;
            }
          }
        }
        uVar8 = switchD_0017:0626::caseD_2e
                          (uVar8,(int)*(undefined4 *)0x140,
                           (int)((ulong)*(undefined4 *)0x140 >> 0x10),(int)*param_1,
                           (int)((ulong)*param_1 >> 0x10),iVar12,uVar18);
      }
    }
  }
  return uVar8;
}


// ---- FUN_0017_25e5 @ 0017:25e5

int FUN_0017_25e5(undefined4 *param_1,undefined4 *param_2,undefined4 param_3,undefined4 param_4,
                 undefined4 param_5,undefined4 param_6,undefined4 param_7,undefined4 param_8,
                 undefined4 *param_9,undefined4 param_10)

{
  int *piVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  undefined1 *puVar4;
  undefined4 uVar5;
  undefined1 *puVar6;
  undefined4 uVar7;
  uint uVar8;
  int iVar9;
  uint uVar10;
  uint uVar11;
  uint uVar12;
  uint uVar13;
  uint uVar14;
  undefined4 *puVar15;
  undefined2 uVar16;
  undefined1 *puVar17;
  undefined1 *puVar18;
  int iVar19;
  int iVar20;
  undefined2 uVar21;
  int iVar22;
  undefined2 uVar23;
  undefined2 uVar24;
  undefined2 uVar25;
  undefined2 uVar26;
  undefined2 unaff_DS;
  
  iVar19 = (int)((ulong)param_8 >> 0x10);
  uVar8 = (uint)param_8;
  iVar20 = (int)((ulong)param_7 >> 0x10);
  uVar14 = (uint)param_7;
  if (iVar19 + (uVar8 >> 4) == iVar20 + (uVar14 >> 4) &&
      ((byte)param_8 & 0xf) == ((byte)param_7 & 0xf)) {
    return -0x229;
  }
  uVar5 = *param_9;
  *(undefined2 *)0x1c4 = (int)uVar5;
  *(undefined2 *)0x1c6 = (int)((ulong)uVar5 >> 0x10);
  *(undefined2 *)0x200 = 0;
  uVar21 = (undefined2)((ulong)param_9 >> 0x10);
  puVar15 = (undefined4 *)param_9;
  iVar22 = (int)((ulong)puVar15[1] >> 0x10);
  iVar9 = (int)puVar15[1];
  if (iVar22 != 0 || iVar9 != 0) {
    iVar9 = DEDISC_20_DEC_84_0ab2((int)puVar15[3],(int)((ulong)puVar15[3] >> 0x10),iVar9,iVar22);
    *(int *)0x1f8 = iVar9;
    if (iVar9 < 0) {
      return iVar9;
    }
    *(undefined2 *)0x200 = *(undefined2 *)0x1f8;
  }
  uVar11 = *(uint *)(uVar8 + 6) + *(uint *)(uVar14 + 6);
  uVar10 = *(uint *)((int)*(undefined4 *)0x1c4 + 1);
  uVar12 = uVar11 + uVar10;
  uVar13 = uVar12 + 0xe;
  iVar9 = (uint)CARRY2(*(uint *)(uVar8 + 6),*(uint *)(uVar14 + 6)) + (uint)CARRY2(uVar11,uVar10) +
          (uint)(0xfff1 < uVar12);
  uVar10 = DEDISC_20_DEC_84_089e
                     (*(undefined2 *)0x200,(int)puVar15[1],(int)((ulong)puVar15[1] >> 0x10));
  iVar9 = iVar9 + (uint)CARRY2(uVar10,uVar13) + (uint)(0xff6d < uVar10 + uVar13);
  *(int *)0x1f4 = uVar10 + uVar13 + 0x92;
  *(int *)0x1f6 = iVar9;
  if (iVar9 != 0) {
    return -0x166;
  }
  uVar23 = (undefined2)((ulong)param_10 >> 0x10);
  uVar16 = (undefined2)param_10;
  iVar9 = DEFR04_16_APR_84_06cf
                    (0xffff,0x1c8,unaff_DS,0x1cc,unaff_DS,*(undefined2 *)0x1f4,uVar16,uVar23);
  *(int *)0x1f8 = iVar9;
  if (iVar9 < 0) {
    return iVar9;
  }
  uVar24 = (undefined2)((ulong)*(undefined4 *)0x1c8 >> 0x10);
  iVar9 = (int)*(undefined4 *)0x1c8;
  UTARI2_0002(*(undefined2 *)(iVar9 + 1),iVar9,uVar24);
  *(int *)0x1d0 = iVar9;
  *(undefined2 *)0x1d2 = uVar24;
  uVar24 = (undefined2)((ulong)param_4 >> 0x10);
  uVar10 = FUN_0017_0c7c(0x1ff,(int)param_4,uVar24,(int)*(undefined4 *)0x1c4,
                         (int)((ulong)*(undefined4 *)0x1c4 >> 0x10),0x1d0,unaff_DS,
                         (int)*(undefined4 *)0x1c8,(int)((ulong)*(undefined4 *)0x1c8 >> 0x10),0x206,
                         unaff_DS,uVar8,iVar19,uVar16,uVar23);
  *(uint *)0x1f8 = uVar10;
  if (-1 < (int)uVar10) {
    uVar10 = FUN_0017_0c7c(0x100,(int)param_4,uVar24,(int)*(undefined4 *)0x1c4,
                           (int)((ulong)*(undefined4 *)0x1c4 >> 0x10),0x1d0,unaff_DS,
                           (int)*(undefined4 *)0x1c8,(int)((ulong)*(undefined4 *)0x1c8 >> 0x10),
                           0x214,unaff_DS,uVar14,iVar20,uVar16,uVar23);
    *(uint *)0x1f8 = uVar10;
  }
  if (uVar10 < 0x8000) {
    uVar24 = (undefined2)((ulong)*(undefined4 *)0x1c4 >> 0x10);
    puVar17 = (undefined1 *)(undefined1 *)*(undefined4 *)0x1c4;
    puVar6 = (undefined1 *)*(undefined4 *)0x1d0;
    puVar18 = (undefined1 *)puVar6;
    for (iVar9 = *(int *)(puVar17 + 1); iVar9 != 0; iVar9 = iVar9 + -1) {
      puVar3 = puVar18;
      puVar18 = puVar18 + 1;
      puVar2 = puVar17;
      puVar17 = puVar17 + 1;
      *puVar3 = *puVar2;
    }
    uVar24 = (undefined2)((ulong)*(undefined4 *)0x1c4 >> 0x10);
    iVar9 = (int)*(undefined4 *)0x1c4;
    UTARI2_0002(*(undefined2 *)(iVar9 + 1),(int)*(undefined4 *)0x1d0,
                (int)((ulong)*(undefined4 *)0x1d0 >> 0x10));
    *(int *)0x1d0 = iVar9;
    *(undefined2 *)0x1d2 = uVar24;
    *(int *)0x1d4 = iVar9;
    *(undefined2 *)0x1d6 = uVar24;
    UTARI2_0002(0x12,iVar9,uVar24);
    *(int *)0x1d8 = iVar9;
    *(undefined2 *)0x1da = uVar24;
    uVar10 = uVar8;
    DEFI07_31_OCT_83_0002(0xff,6,0,0,uVar8,iVar19);
    *(uint *)0x1e0 = uVar10;
    *(int *)0x1e2 = iVar19;
    uVar10 = uVar14;
    DEFI07_31_OCT_83_0002(0xff,6,0,0,uVar14,iVar20);
    *(uint *)0x1e4 = uVar10;
    *(int *)0x1e6 = iVar20;
    puVar6 = (undefined1 *)*(undefined4 *)0x1e0;
    puVar17 = (undefined1 *)puVar6;
    puVar2 = (undefined1 *)*(undefined4 *)0x1d4;
    puVar18 = (undefined1 *)puVar2;
    for (iVar9 = 0x12; iVar9 != 0; iVar9 = iVar9 + -1) {
      puVar4 = puVar18;
      puVar18 = puVar18 + 1;
      puVar3 = puVar17;
      puVar17 = puVar17 + 1;
      *puVar4 = *puVar3;
    }
    *(undefined2 *)((int)*(undefined4 *)0x1d4 + 0xe) = 0;
    *(undefined2 *)((int)*(undefined4 *)0x1d4 + 0x10) = 0;
    uVar24 = (undefined2)((ulong)*(undefined4 *)0x1e0 >> 0x10);
    iVar22 = (int)*(undefined4 *)0x1e0;
    uVar5 = *(undefined4 *)0x1c8;
    uVar7 = *(undefined4 *)0x1d4;
    iVar9 = *(int *)(iVar22 + 0xe) + 1;
    *(int *)0x1fa = iVar9;
    FUN_0017_09b1(0,iVar9,(int)uVar7,(int)((ulong)uVar7 >> 0x10),(int)uVar5,
                  (int)((ulong)uVar5 >> 0x10),0x206,unaff_DS,iVar22,uVar24,uVar8,iVar19,uVar16,
                  uVar23);
    uVar24 = (undefined2)((ulong)*(undefined4 *)0x1e4 >> 0x10);
    iVar9 = (int)*(undefined4 *)0x1e4;
    uVar5 = *(undefined4 *)0x1c8;
    uVar7 = *(undefined4 *)0x1d4;
    iVar22 = *(int *)(iVar9 + 0xe) + 1;
    *(int *)0x1fc = iVar22;
    FUN_0017_09b1(*(undefined2 *)0x1fa,iVar22,(int)uVar7,(int)((ulong)uVar7 >> 0x10),(int)uVar5,
                  (int)((ulong)uVar5 >> 0x10),0x214,unaff_DS,iVar9,uVar24,uVar14,iVar20,uVar16,
                  uVar23);
    iVar9 = (int)*(undefined4 *)0x1d8 + *(int *)((int)*(undefined4 *)0x1d4 + 0x10) * 0xe;
    DELECT_09_MAY_84_0002
              (CONCAT11((char)((uint)iVar9 >> 8),0xff),*(undefined2 *)0x1fa,uVar8,iVar19,iVar9,
               (int)((ulong)*(undefined4 *)0x1d8 >> 0x10),uVar16,uVar23);
    DELECT_09_MAY_84_0002
              (*(int *)0x1fa + *(int *)0x1fc & 0xff00,*(int *)0x1fa + *(int *)0x1fc,uVar14,iVar20,
               (int)*(undefined4 *)0x1d8 + *(int *)((int)*(undefined4 *)0x1d4 + 0x10) * 0xe,
               (int)((ulong)*(undefined4 *)0x1d8 >> 0x10),uVar16,uVar23);
    piVar1 = (int *)((int)*(undefined4 *)0x1d4 + 0x10);
    *piVar1 = *piVar1 + 1;
    uVar25 = (undefined2)((ulong)*(undefined4 *)0x1e0 >> 0x10);
    iVar9 = (int)*(undefined4 *)0x1e0;
    uVar5 = *(undefined4 *)0x1c8;
    uVar26 = (undefined2)((ulong)*(undefined4 *)0x1d4 >> 0x10);
    iVar22 = (int)*(undefined4 *)0x1d4;
    uVar24 = *(undefined2 *)(iVar9 + 0x10);
    *(undefined2 *)0x1fe = uVar24;
    FUN_0017_07e8(*(undefined2 *)(iVar22 + 0x10),0,uVar24,iVar22,uVar26,(int)uVar5,
                  (int)((ulong)uVar5 >> 0x10),0x206,unaff_DS,iVar9,uVar25,uVar8,iVar19,uVar16,uVar23
                 );
    uVar24 = (undefined2)((ulong)*(undefined4 *)0x1e4 >> 0x10);
    iVar9 = (int)*(undefined4 *)0x1e4;
    uVar25 = (undefined2)((ulong)*(undefined4 *)0x1d4 >> 0x10);
    iVar22 = (int)*(undefined4 *)0x1d4;
    FUN_0017_07e8(*(undefined2 *)(iVar22 + 0x10),*(int *)0x1fe + 1,
                  *(int *)0x1fe + 1 + *(int *)(iVar9 + 0x10),iVar22,uVar25,(int)*(undefined4 *)0x1c8
                  ,(int)((ulong)*(undefined4 *)0x1c8 >> 0x10),0x214,unaff_DS,iVar9,uVar24,uVar14,
                  iVar20,uVar16,uVar23);
    uVar24 = (undefined2)((ulong)*(undefined4 *)0x1d4 >> 0x10);
    iVar9 = (int)*(undefined4 *)0x1d4;
    *(int *)(iVar9 + 1) = *(int *)(iVar9 + 0xe) * 8 + *(int *)(iVar9 + 0x10) * 0xe + 0x12;
    uVar24 = (undefined2)((ulong)*(undefined4 *)0x1d4 >> 0x10);
    iVar9 = (int)*(undefined4 *)0x1d4;
    UTARI2_0002(*(undefined2 *)(iVar9 + 1),iVar9,uVar24);
    *(int *)0x1d0 = iVar9;
    *(undefined2 *)0x1d2 = uVar24;
    FUN_0017_075f(0,0x1d0,unaff_DS,0x206,unaff_DS,(int)*(undefined4 *)0x1e0,
                  (int)((ulong)*(undefined4 *)0x1e0 >> 0x10),uVar8,iVar19,uVar16,uVar23);
    uVar24 = uVar23;
    FUN_0017_075f(*(int *)0x1fe + 1,0x1d0,unaff_DS,0x214,unaff_DS,(int)*(undefined4 *)0x1e4,
                  (int)((ulong)*(undefined4 *)0x1e4 >> 0x10),uVar14,iVar20,uVar16,uVar23);
    if ((int)((ulong)puVar15[1] >> 0x10) != 0 || (int)puVar15[1] != 0) {
      uVar24 = uVar23;
      DEDISC_20_DEC_84_0002
                (*(undefined2 *)((int)puVar15 + 0x46),*(undefined2 *)(puVar15 + 0x11),
                 *(int *)((int)*(undefined4 *)0x1d4 + 0x10) + -1,*(undefined2 *)0x200,0x1d0);
    }
    uVar10 = FUN_0017_0e4d(0x1e8,unaff_DS,0x1d0,unaff_DS,uVar14,iVar20,uVar8,iVar19,uVar16,uVar23);
    *(uint *)0x1f8 = uVar10;
    if (-1 < (int)uVar10) {
      FUN_0017_0192(0xffff,0xffff,0x107,0x1d0,unaff_DS,uVar8,iVar19);
      FUN_0017_0192(0xffff,0xffff,0x107,0x1d0,unaff_DS,uVar14,iVar20);
      uVar5 = *(undefined4 *)0x1e8;
      uVar10 = uVar8;
      iVar9 = iVar19;
      if (iVar19 + (uVar8 >> 4) == (int)((ulong)uVar5 >> 0x10) + ((uint)uVar5 >> 4) &&
          ((byte)param_8 & 0xf) == ((byte)uVar5 & 0xf)) {
        uVar10 = uVar14;
        iVar9 = iVar20;
      }
      *(uint *)0x1ec = uVar10;
      *(int *)0x1ee = iVar9;
      uVar10 = FUN_0017_0fcf(0x1d0,unaff_DS,(int)*(undefined4 *)0x1ec,
                             (int)((ulong)*(undefined4 *)0x1ec >> 0x10),(int)*(undefined4 *)0x1e8,
                             (int)((ulong)*(undefined4 *)0x1e8 >> 0x10),uVar16,uVar23);
      *(uint *)0x1f8 = uVar10;
    }
    if (-1 < (int)uVar10) {
      iVar9 = UTARI2_0026((int)*(undefined4 *)0x1c8,(int)((ulong)*(undefined4 *)0x1c8 >> 0x10),
                          (int)*(undefined4 *)0x1d0,(int)((ulong)*(undefined4 *)0x1d0 >> 0x10));
      iVar9 = iVar9 - *(int *)((int)*(undefined4 *)0x1c8 + 1);
      *(int *)0x1f4 = iVar9;
      *(undefined2 *)0x1f6 = 0;
      uVar10 = DEFR04_16_APR_84_06cf
                         (*(undefined2 *)((int)*(undefined4 *)0x1c8 + 3),(undefined4 *)param_2,
                          (int)((ulong)param_2 >> 0x10),(undefined4 *)param_1,
                          (int)((ulong)param_1 >> 0x10),iVar9,uVar16,uVar23);
      *(uint *)0x1f8 = uVar10;
      if (uVar10 < 0x8000) {
        uVar25 = (undefined2)((ulong)*param_2 >> 0x10);
        iVar9 = (int)*param_2;
        *(int *)0x1f0 = iVar9;
        *(undefined2 *)0x1f2 = uVar25;
        *(undefined2 *)0x202 = *(undefined2 *)(iVar9 + 6);
        puVar17 = (undefined1 *)(undefined1 *)*(undefined4 *)0x1c8;
        puVar6 = (undefined1 *)*param_2;
        puVar18 = (undefined1 *)puVar6;
        for (iVar9 = *(int *)(puVar17 + 1) + *(int *)0x1f4; iVar9 != 0; iVar9 = iVar9 + -1) {
          puVar3 = puVar18;
          puVar18 = puVar18 + 1;
          puVar2 = puVar17;
          puVar17 = puVar17 + 1;
          *puVar3 = *puVar2;
        }
        *(undefined2 *)((int)*(undefined4 *)0x1f0 + 6) = *(undefined2 *)0x202;
        DEWRUT_26_JUN_84_0626
                  (0,0,(int)*(undefined4 *)0x1e8,(int)((ulong)*(undefined4 *)0x1e8 >> 0x10),
                   (int)*param_2,(int)((ulong)*param_2 >> 0x10),uVar16,uVar23);
        uVar25 = (undefined2)((ulong)*param_2 >> 0x10);
        uVar24 = (undefined2)*param_2;
        DEFI07_31_OCT_83_0002(0xff,6,0,0,uVar24,uVar25);
        *(undefined2 *)0x1d4 = uVar24;
        *(undefined2 *)0x1d6 = uVar25;
        UTARI2_0002(0x12,uVar24,uVar25);
        *(undefined2 *)0x1d8 = uVar24;
        *(undefined2 *)0x1da = uVar25;
        *(undefined2 *)0x204 = 0;
        do {
          if (*(int *)((int)*(undefined4 *)0x1d4 + 0x10) - 1U < *(uint *)0x204) break;
          iVar9 = *(uint *)0x204 * 0xe;
          uVar24 = (undefined2)((ulong)*(undefined4 *)0x1d8 >> 0x10);
          iVar22 = (int)*(undefined4 *)0x1d8;
          if (*(char *)(iVar22 + iVar9 + 4) == '\x03') {
            *(undefined2 *)(iVar22 + iVar9) = *(undefined2 *)((int)*(undefined4 *)0x1f0 + 3);
          }
          uVar24 = (undefined2)((ulong)*(undefined4 *)0x1d8 >> 0x10);
          iVar9 = (int)*(undefined4 *)0x1d8;
          if (*(char *)(iVar9 + *(int *)0x204 * 0xe + 0xb) == '\x03') {
            *(undefined2 *)(iVar9 + *(int *)0x204 * 0xe + 7) =
                 *(undefined2 *)((int)*(undefined4 *)0x1f0 + 3);
          }
          piVar1 = (int *)0x204;
          *piVar1 = *piVar1 + 1;
        } while (*piVar1 != 0);
        uVar10 = DEFR05_27_MAR_84_00cb
                           ((int)*(undefined4 *)0x1c8,(int)((ulong)*(undefined4 *)0x1c8 >> 0x10),
                            (int)*(undefined4 *)0x1cc,(int)((ulong)*(undefined4 *)0x1cc >> 0x10),
                            uVar16,uVar23);
        *(uint *)0x1f8 = uVar10;
        if (-1 < (int)uVar10) {
          uVar25 = (undefined2)((ulong)param_3 >> 0x10);
          uVar24 = (undefined2)param_3;
          uVar10 = DEPG02_18_JUL_83_0002
                             (uVar24,uVar25,(int)puVar15[2],(int)((ulong)puVar15[2] >> 0x10),
                              (int)*param_1,(int)((ulong)*param_1 >> 0x10),(int)puVar15[1],
                              (int)((ulong)puVar15[1] >> 0x10),(int)*param_2,
                              (int)((ulong)*param_2 >> 0x10),uVar16,uVar23);
          *(uint *)0x1f8 = uVar10;
          if (uVar10 < 0x8000) {
            iVar19 = DEPG02_18_JUL_83_0002
                               (uVar24,uVar25,(int)param_6,(int)((ulong)param_6 >> 0x10),0,0,uVar8,
                                iVar19,0,0,uVar16,uVar23);
            *(int *)0x1f8 = iVar19;
            if (iVar19 < 0) {
              return iVar19;
            }
            iVar19 = DEPG02_18_JUL_83_0002
                               (uVar24,uVar25,(int)param_5,(int)((ulong)param_5 >> 0x10),0,0,uVar14,
                                iVar20,0,0,uVar16,uVar23);
            *(int *)0x1f8 = iVar19;
            if (iVar19 < 0) {
              return iVar19;
            }
            return 2;
          }
        }
        uVar25 = (undefined2)((ulong)*param_1 >> 0x10);
        uVar21 = (undefined2)*param_1;
        uVar26 = (undefined2)((ulong)*param_2 >> 0x10);
        uVar24 = (undefined2)*param_2;
        goto LAB_0017_2c6f;
      }
    }
  }
  uVar25 = (undefined2)((ulong)*(undefined4 *)0x1cc >> 0x10);
  uVar21 = (undefined2)*(undefined4 *)0x1cc;
  uVar26 = (undefined2)((ulong)*(undefined4 *)0x1c8 >> 0x10);
  uVar24 = (undefined2)*(undefined4 *)0x1c8;
LAB_0017_2c6f:
  iVar19 = switchD_0017:0626::caseD_2e(uVar10,uVar24,uVar26,uVar21,uVar25,uVar16,uVar23);
  return iVar19;
}


// ---- FUN_0017_2cd2 @ 0017:2cd2

void FUN_0017_2cd2(undefined1 param_1,int *param_2,undefined4 param_3,undefined4 param_4,
                  undefined4 param_5)

{
  undefined4 uVar1;
  int iVar2;
  uint uVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  int iVar7;
  undefined2 uVar8;
  undefined2 uVar11;
  undefined2 unaff_DS;
  undefined1 uVar12;
  undefined2 uVar9;
  undefined2 uVar10;
  
  uVar6 = (undefined2)((ulong)param_4 >> 0x10);
  iVar4 = (int)param_4;
  uVar1 = *(undefined4 *)(iVar4 + 0xc);
  *(undefined2 *)0x222 = (int)uVar1;
  *(undefined2 *)0x224 = (int)((ulong)uVar1 >> 0x10);
  iVar7 = (int)((ulong)*(undefined4 *)(iVar4 + 4) >> 0x10);
  iVar2 = (int)*(undefined4 *)(iVar4 + 4);
  *(int *)0x226 = iVar2;
  *(int *)0x228 = iVar7;
  *(undefined2 *)0x234 = 0;
  uVar8 = (undefined2)((ulong)param_2 >> 0x10);
  uVar9 = (undefined2)((ulong)param_5 >> 0x10);
  uVar10 = (undefined2)((ulong)param_3 >> 0x10);
  if (iVar7 != 0 || iVar2 != 0) {
    uVar3 = DEDISC_20_DEC_84_0ab2
                      ((int)*(undefined4 *)0x222,(int)((ulong)*(undefined4 *)0x222 >> 0x10),iVar2,
                       iVar7);
    *(uint *)0x232 = uVar3;
    uVar12 = 0;
    if (0x7fff < uVar3) {
      return;
    }
    *(undefined2 *)0x234 = *(undefined2 *)0x232;
    uVar11 = (undefined2)((ulong)*(undefined4 *)0x226 >> 0x10);
    uVar5 = (undefined2)*(undefined4 *)0x226;
    DEFI07_31_OCT_83_0002(0xff,6,0,0,uVar5,uVar11);
    *(undefined2 *)0x22a = uVar5;
    *(undefined2 *)0x22c = uVar11;
    UTARI2_0002(0x12,uVar5,uVar11);
    *(undefined2 *)0x22e = uVar5;
    *(undefined2 *)0x230 = uVar11;
    if (((CONCAT11(uVar12,param_1) >> 1 | CONCAT11(uVar12,param_1) << 8) & 0x100) == 0) {
      DEWR08_20_JUL_83_0002(0x1e2,0x238);
      uVar5 = *(undefined2 *)((int)*(undefined4 *)0x22e + *(int *)0x234 * 0xe + 7);
    }
    else {
      uVar5 = (undefined2)((ulong)*(undefined4 *)0x222 >> 0x10);
      iVar2 = (int)*(undefined4 *)0x222;
      *(undefined2 *)0x238 = *(undefined2 *)(iVar2 + 10);
      *(undefined2 *)0x23a = *(undefined2 *)(iVar2 + 0xc);
      uVar5 = *(undefined2 *)((int)*(undefined4 *)0x22e + *(int *)0x234 * 0xe);
    }
    *(undefined2 *)0x236 = uVar5;
    if (((*param_2 == *(int *)0x238) && (((int *)param_2)[1] == *(int *)0x23a)) &&
       (*(char *)(iVar4 + 0x29) == -1)) {
      if (*(int *)0x236 == 0) {
        return;
      }
      DEFI12_31_OCT_83_0002(*(undefined2 *)0x236,(int)param_3,uVar10,(int)param_5,uVar9);
      return;
    }
  }
  DEFI06_01_MAY_84_063e
            ((int *)param_2,uVar8,(int)param_3,uVar10,(int)*(undefined4 *)0x222,
             (int)((ulong)*(undefined4 *)0x222 >> 0x10),(int)*(undefined4 *)0x226,
             (int)((ulong)*(undefined4 *)0x226 >> 0x10),(int)param_5,uVar9);
  return;
}


// ---- DECNCT_28_FEB_85_2e09 @ 0017:2e09

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far
DECNCT_28_FEB_85_2e09
          (undefined2 param_1,int *param_2,undefined4 param_3,undefined4 param_4,undefined4 param_5,
          undefined4 param_6,undefined4 param_7,undefined4 param_8,undefined4 *param_9,
          undefined4 param_10)

{
  int iVar1;
  undefined1 uVar2;
  byte bVar3;
  uint uVar4;
  undefined2 uVar5;
  byte bVar6;
  undefined2 uVar7;
  undefined4 *puVar8;
  undefined2 uVar13;
  undefined2 uVar14;
  bool bVar21;
  int *piVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined2 uVar15;
  undefined2 uVar16;
  undefined2 uVar17;
  undefined2 uVar18;
  undefined2 uVar19;
  undefined2 uVar20;
  
  uVar5 = _caseD_9d;
  *(int *)0x242 = *param_2;
  *(undefined2 *)0x244 = 0;
  uVar2 = 0xff;
  if (*param_2 == 0) {
    uVar2 = 0;
  }
  *(undefined1 *)0x2c6 = uVar2;
  uVar13 = (undefined2)((ulong)*param_9 >> 0x10);
  uVar7 = (undefined2)*param_9;
  DELECT_09_MAY_84_06df(uVar7,uVar13);
  *(undefined2 *)0x23c = uVar7;
  *(undefined2 *)0x23e = uVar13;
  if (param_8._2_2_ == 0 && (int)param_8 == 0) {
    *(undefined1 *)0x2c3 = 0xff;
  }
  else {
    uVar2 = 0xff;
    if (*(char *)((int)param_8 + 5) == (char)param_1) {
      uVar2 = 0;
    }
    *(undefined1 *)0x2c3 = uVar2;
  }
  if (param_6._2_2_ == 0 && (int)param_6 == 0) {
    *(undefined1 *)0x2c4 = 0xff;
  }
  else {
    uVar2 = 0xff;
    if (*(char *)((int)param_6 + 5) == (char)param_1) {
      uVar2 = 0;
    }
    *(undefined1 *)0x2c4 = uVar2;
  }
  bVar21 = false;
  if ((*(byte *)0x2c3 & 1) != 0) {
    bVar21 = (*(byte *)0x2c4 & 1) != 0;
  }
  puVar8 = (undefined4 *)param_9;
  uVar14 = (undefined2)((ulong)param_9 >> 0x10);
  uVar7 = (undefined2)param_7;
  uVar15 = (undefined2)((ulong)param_7 >> 0x10);
  uVar13 = (undefined2)param_5;
  uVar16 = (undefined2)((ulong)param_5 >> 0x10);
  piVar9 = (int *)param_2;
  uVar17 = (undefined2)((ulong)param_2 >> 0x10);
  uVar10 = (undefined2)param_4;
  uVar18 = (undefined2)((ulong)param_4 >> 0x10);
  uVar11 = (undefined2)param_3;
  uVar19 = (undefined2)((ulong)param_3 >> 0x10);
  uVar12 = (undefined2)param_10;
  uVar20 = (undefined2)((ulong)param_10 >> 0x10);
  if (bVar21) {
    if ((*(int *)((int)puVar8 + 6) == 0 && *(int *)(puVar8 + 1) == 0) || ((*(byte *)0x2c6 & 1) != 0)
       ) {
      uVar4 = DEFR09_13_JAN_84_0002(0x244,uVar5,0x2af,uVar5,param_1,uVar12,uVar20);
      *(uint *)0x240 = uVar4;
      if (0x7fff < uVar4) {
        DEWR01_06_JUN_84_0002((int)*param_9,(int)((ulong)*param_9 >> 0x10));
        goto LAB_0017_2fea;
      }
    }
    uVar7 = FUN_0017_13ad(uVar11,uVar19,uVar10,uVar18,piVar9,uVar17,*(undefined2 *)0x2c6,
                          *(undefined2 *)0x244,0x2af,uVar5,(int)*(undefined4 *)0x23c,
                          (int)((ulong)*(undefined4 *)0x23c >> 0x10),uVar13,uVar16,uVar7,uVar15,
                          (int)param_6,param_6._2_2_,(int)param_8,param_8._2_2_,puVar8,uVar14,uVar12
                          ,uVar20);
  }
  else {
    bVar6 = 0xff;
    if (param_8._2_2_ == 0 && (int)param_8 == 0) {
      bVar6 = 0;
    }
    bVar3 = 0xff;
    if (param_6._2_2_ == 0 && (int)param_6 == 0) {
      bVar3 = 0;
    }
    *(byte *)0x2c5 = bVar3 & bVar6;
    if ((bVar3 & bVar6 & 1) != 0) {
      bVar6 = 0xff;
      if (*(char *)((int)param_8 + 5) != (char)param_1) {
        bVar6 = 0;
      }
      bVar3 = 0xff;
      if (*(char *)((int)param_6 + 5) != (char)param_1) {
        bVar3 = 0;
      }
      *(byte *)0x2c5 = bVar3 & bVar6;
    }
    if ((*(byte *)0x2c5 & 1) == 0) {
      uVar7 = FUN_0017_19e6(uVar11,uVar19,uVar10,uVar18,piVar9,uVar17,(int)*(undefined4 *)0x23c,
                            (int)((ulong)*(undefined4 *)0x23c >> 0x10),uVar13,uVar16,uVar7,uVar15,
                            (int)param_6,param_6._2_2_,(int)param_8,param_8._2_2_,puVar8,uVar14,
                            uVar12,uVar20);
    }
    else {
      uVar7 = FUN_0017_25e5(uVar11,uVar19,uVar10,uVar18,piVar9,uVar17,(int)*(undefined4 *)0x23c,
                            (int)((ulong)*(undefined4 *)0x23c >> 0x10),uVar13,uVar16,uVar7,uVar15,
                            (int)param_6,param_6._2_2_,(int)param_8,param_8._2_2_,puVar8,uVar14,
                            uVar12,uVar20);
    }
  }
  *(undefined2 *)0x240 = uVar7;
  DEWR01_06_JUN_84_0002((int)*param_9,(int)((ulong)*param_9 >> 0x10));
  if (*(uint *)0x240 < 0x8000) {
    return *(undefined2 *)0x240;
  }
LAB_0017_2fea:
  iVar1 = *(int *)0x242;
  *param_2 = iVar1;
  uVar5 = FUN_0017_0033(*(undefined2 *)0x240,iVar1,uVar12,uVar20);
  return uVar5;
}


// ---- DECNCT_28_FEB_85_300a @ 0017:300a

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far
DECNCT_28_FEB_85_300a(undefined2 param_1,undefined2 *param_2,undefined4 param_3,undefined4 param_4)

{
  undefined4 uVar1;
  int iVar2;
  uint uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  
  uVar4 = _caseD_9d;
  uVar5 = (undefined2)((ulong)param_4 >> 0x10);
  uVar1 = *(undefined4 *)((int)param_4 + 2);
  uVar6 = (undefined2)((ulong)uVar1 >> 0x10);
  iVar2 = (int)uVar1;
  *(int *)0x246 = iVar2;
  *(undefined2 *)0x248 = uVar6;
  *(int *)0x24a = iVar2 + 0x1c;
  *(undefined2 *)0x24c = uVar6;
  uVar1 = *(undefined4 *)0x246;
  *(int *)0x24e = (int)uVar1 + 0x18;
  *(undefined2 *)0x250 = (int)((ulong)uVar1 >> 0x10);
  *(undefined2 *)0x26e = param_1;
  uVar7 = (undefined2)((ulong)*(undefined4 *)0x24a >> 0x10);
  uVar6 = (undefined2)*(undefined4 *)0x24a;
  FUN_0017_2cd2(0x2ff,uVar6,uVar7,0x25a,uVar4,(int)param_3,(int)((ulong)param_3 >> 0x10),
                (int)param_4,uVar5);
  *(undefined2 *)0x252 = uVar6;
  *(undefined2 *)0x254 = uVar7;
  uVar5 = (undefined2)((ulong)*(undefined4 *)0x24e >> 0x10);
  uVar6 = (undefined2)*(undefined4 *)0x24e;
  FUN_0017_2cd2(0x200,uVar6,uVar5,0x25e,uVar4,(int)param_3,(int)((ulong)param_3 >> 0x10),
                (int)param_4,(int)((ulong)param_4 >> 0x10));
  *(undefined2 *)0x256 = uVar6;
  *(undefined2 *)0x258 = uVar5;
  if (*(char *)((int)*(undefined4 *)0x246 + 3) == '\0') {
    *(undefined1 *)0x2c7 = 3;
  }
  else {
    *(undefined1 *)0x2c7 = 4;
  }
  uVar6 = (undefined2)((ulong)param_3 >> 0x10);
  iVar2 = (int)param_3;
  uVar3 = DEDISC_20_DEC_84_2203
                    (0x25e,uVar4,0x25a,uVar4,0x256,uVar4,0x252,uVar4,&param_1,unaff_SS,0x266,uVar4,
                     0x262,uVar4,(int)*(undefined4 *)(iVar2 + 0xc),
                     (int)((ulong)*(undefined4 *)(iVar2 + 0xc) >> 0x10),
                     (int)*(undefined4 *)(iVar2 + 8),
                     (int)((ulong)*(undefined4 *)(iVar2 + 8) >> 0x10),
                     (int)*(undefined4 *)(iVar2 + 4),
                     (int)((ulong)*(undefined4 *)(iVar2 + 4) >> 0x10),(int)param_4,
                     (int)((ulong)param_4 >> 0x10));
  *(uint *)0x270 = uVar3;
  if (uVar3 < 0x8000) {
    uVar6 = (undefined2)((ulong)param_3 >> 0x10);
    iVar2 = (int)param_3;
    uVar5 = (undefined2)((ulong)param_2 >> 0x10);
    uVar7 = (undefined2)((ulong)param_4 >> 0x10);
    if (*(char *)(iVar2 + 0x14) == -1) {
      uVar1 = *(undefined4 *)0x262;
      *param_2 = (int)uVar1;
      ((undefined2 *)param_2)[1] = (int)((ulong)uVar1 >> 0x10);
      uVar4 = DEPG02_18_JUL_83_0002
                        (&param_1,unaff_SS,(int)*(undefined4 *)(iVar2 + 8),
                         (int)((ulong)*(undefined4 *)(iVar2 + 8) >> 0x10),0,0,
                         (int)*(undefined4 *)(iVar2 + 4),
                         (int)((ulong)*(undefined4 *)(iVar2 + 4) >> 0x10),0,0,(int)param_4,uVar7);
      return uVar4;
    }
    uVar3 = DECNCT_28_FEB_85_2e09
                      (*(undefined2 *)0x2c7,&param_1,unaff_SS,0x26a,uVar4,(undefined2 *)param_2,
                       uVar5,(int)*(undefined4 *)0x25e,(int)((ulong)*(undefined4 *)0x25e >> 0x10),
                       (int)*(undefined4 *)0x256,(int)((ulong)*(undefined4 *)0x256 >> 0x10),
                       (int)*(undefined4 *)0x25a,(int)((ulong)*(undefined4 *)0x25a >> 0x10),
                       (int)*(undefined4 *)0x252,(int)((ulong)*(undefined4 *)0x252 >> 0x10),iVar2,
                       uVar6,(int)param_4,uVar7);
    *(uint *)0x270 = uVar3;
    if (uVar3 < 0x8000) {
      return *(undefined2 *)0x270;
    }
  }
  uVar4 = FUN_0017_0033(uVar3,*(undefined2 *)0x26e,(int)param_4,(int)((ulong)param_4 >> 0x10));
  return uVar4;
}


