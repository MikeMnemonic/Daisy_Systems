// ---- FUN_00e2_0002 @ 00e2:0002

undefined2 FUN_00e2_0002(undefined4 *param_1,undefined4 param_2)

{
  undefined4 uVar1;
  char *pcVar2;
  uint uVar3;
  undefined4 *puVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_DS;
  
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  uVar1 = *(undefined4 *)((int)param_2 + 0x28);
  *(undefined2 *)0x4 = (int)uVar1;
  *(undefined2 *)0x6 = (int)((ulong)uVar1 >> 0x10);
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  puVar4 = (undefined4 *)param_1;
  uVar3 = MENUL_0012((int)puVar4[1],(int)((ulong)puVar4[1] >> 0x10),*(undefined2 *)(puVar4 + 2),
                     (int)*param_1,(int)((ulong)*param_1 >> 0x10));
  *(uint *)0x8 = uVar3;
  if (uVar3 < 0x8000) {
    pcVar2 = (char *)puVar4[1];
    *(undefined2 *)0x0 = (char *)pcVar2;
    *(undefined2 *)0x2 = (int)((ulong)pcVar2 >> 0x10);
    if (*pcVar2 == '\x01') {
      *(undefined1 *)((int)*(undefined4 *)0x4 + 0xe) = 0xff;
    }
    else if (*(char *)*(undefined4 *)0x0 == '\0') {
      *(undefined1 *)((int)*(undefined4 *)0x4 + 0xe) = 0;
    }
    else {
      uVar5 = MBASRV_17_APR_84_1016
                        ((int)*(undefined4 *)0x4 + 0xe,(int)((ulong)*(undefined4 *)0x4 >> 0x10),
                         (int)param_2,uVar5);
      *(undefined2 *)0x8 = uVar5;
    }
    uVar5 = 2;
  }
  else {
    uVar5 = 0xfdeb;
  }
  return uVar5;
}


// ---- FUN_00e2_008c @ 00e2:008c

undefined2
FUN_00e2_008c(undefined4 param_1,undefined4 param_2,undefined2 param_3,undefined2 param_4,
             undefined4 *param_5)

{
  uint uVar1;
  undefined2 uVar2;
  undefined2 unaff_DS;
  
  uVar1 = MENUL_001b((int)param_1,(int)((ulong)param_1 >> 0x10),(int)param_2,
                     (int)((ulong)param_2 >> 0x10),param_3,
                     *(undefined2 *)((int)(undefined4 *)param_5 + 0xf),param_4,(int)*param_5,
                     (int)((ulong)*param_5 >> 0x10));
  *(uint *)0xa = uVar1;
  if (uVar1 < 0x8000) {
    uVar2 = 2;
  }
  else {
    uVar2 = 65000;
  }
  return uVar2;
}


// ---- FUN_00e2_00c7 @ 00e2:00c7

undefined2
FUN_00e2_00c7(undefined4 param_1,undefined4 param_2,undefined2 param_3,undefined2 param_4,
             undefined4 *param_5)

{
  uint uVar1;
  undefined2 uVar2;
  undefined2 unaff_DS;
  
  uVar1 = MENUL_002d((int)param_1,(int)((ulong)param_1 >> 0x10),(int)param_2,
                     (int)((ulong)param_2 >> 0x10),param_3,
                     *(undefined2 *)((undefined4 *)param_5 + 6),param_4,(int)*param_5,
                     (int)((ulong)*param_5 >> 0x10));
  *(uint *)0xc = uVar1;
  if (uVar1 < 0x8000) {
    uVar2 = 2;
  }
  else {
    uVar2 = 65000;
  }
  return uVar2;
}


// ---- FUN_00e2_0102 @ 00e2:0102

undefined2 FUN_00e2_0102(undefined2 param_1,undefined4 *param_2)

{
  uint in_AX;
  uint uVar1;
  undefined2 uVar2;
  undefined2 unaff_DS;
  
  uVar1 = MENUL_001b(0,0,0,0,in_AX & 0xff00,*(undefined2 *)((int)(undefined4 *)param_2 + 0xf),
                     param_1,(int)*param_2,(int)((ulong)*param_2 >> 0x10));
  *(uint *)0xe = uVar1;
  if (uVar1 < 0x8000) {
    uVar2 = 2;
  }
  else {
    uVar2 = 65000;
  }
  return uVar2;
}


// ---- FUN_00e2_013c @ 00e2:013c

undefined2 FUN_00e2_013c(int *param_1,undefined1 *param_2,byte param_3,undefined4 param_4)

{
  int iVar1;
  undefined2 uVar2;
  int iVar3;
  int iVar4;
  undefined2 unaff_DS;
  
  *(undefined2 *)0x10 = 0x14;
  if ((param_3 < 6) && (param_3 != 0)) {
    *(undefined1 *)0xb0 = 1;
    while (iVar3 = (int)param_4, iVar4 = (int)((ulong)param_4 >> 0x10), param_3 != *(byte *)0xb0) {
      *(int *)0x10 = (uint)*(byte *)(iVar3 + *(int *)0x10) + *(int *)0x10 + 1;
      *(char *)0xb0 = *(char *)0xb0 + '\x01';
    }
    if (param_3 == 5) {
      iVar3 = iVar3 + *(int *)0x10;
    }
    else {
      iVar1 = *(int *)0x10;
      *param_2 = *(undefined1 *)(iVar3 + iVar1);
      iVar3 = iVar3 + iVar1 + 1;
    }
    *param_1 = iVar3;
    ((int *)param_1)[1] = iVar4;
    uVar2 = 2;
  }
  else {
    uVar2 = 0xfdea;
  }
  return uVar2;
}


// ---- MBAMUH_21_JUN_84_01b5 @ 00e2:01b5

int __stdcall16far MBAMUH_21_JUN_84_01b5(undefined2 *param_1,uint *param_2,undefined4 param_3)

{
  undefined4 uVar1;
  undefined2 uVar2;
  int iVar3;
  int iVar4;
  uint *puVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  
  uVar2 = DAT_00e2_0000;
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  *param_1 = 0;
  ((undefined2 *)param_1)[1] = 0;
  uVar7 = (undefined2)((ulong)param_2 >> 0x10);
  puVar5 = (uint *)param_2;
  if ((*param_2 == 0xffff) && (puVar5[1] == 0xffff)) {
LAB_00e2_0266:
    iVar4 = 2;
  }
  else {
    uVar8 = (undefined2)((ulong)param_3 >> 0x10);
    iVar4 = (int)param_3;
    if (*param_2 < *(uint *)(iVar4 + 0xe)) {
      iVar3 = MBADYN_04_NOV_83_064a(*param_2,iVar4,uVar8);
      *(int *)0x18 = iVar3;
      if (iVar3 < 0) {
        return iVar3;
      }
      uVar1 = *(undefined4 *)(iVar4 + 0x10);
      *(undefined2 *)0x14 = (int)uVar1;
      *(undefined2 *)0x16 = (int)((ulong)uVar1 >> 0x10);
      if (puVar5[1] < *(uint *)((int)*(undefined4 *)0x14 + *param_2 * 0x12 + 2)) {
        uVar1 = *(undefined4 *)((int)*(undefined4 *)0x14 + *param_2 * 0x12 + 8);
        UTARI2_0002(puVar5[1],(int)uVar1,(int)((ulong)uVar1 >> 0x10));
        *param_1 = puVar5;
        ((undefined2 *)param_1)[1] = uVar7;
        goto LAB_00e2_0266;
      }
    }
    iVar4 = -0x21a;
  }
  return iVar4;
}


// ---- FUN_00e2_026e @ 00e2:026e

int FUN_00e2_026e(char param_1,undefined4 param_2,undefined4 param_3)

{
  char *pcVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  byte bVar4;
  undefined4 uVar5;
  undefined1 *puVar6;
  uint uVar7;
  int iVar8;
  int iVar9;
  undefined1 *puVar10;
  undefined1 *puVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  undefined2 unaff_DS;
  
  uVar12 = (undefined2)((ulong)param_3 >> 0x10);
  iVar8 = (int)param_3;
  uVar13 = (undefined2)((ulong)*(undefined4 *)(iVar8 + 0x18) >> 0x10);
  iVar9 = (int)*(undefined4 *)(iVar8 + 0x18);
  *(int *)0x1a = iVar9;
  *(undefined2 *)0x1c = uVar13;
  uVar5 = *(undefined4 *)(iVar9 + 4);
  *(undefined2 *)0x1e = (int)uVar5;
  *(undefined2 *)0x20 = (int)((ulong)uVar5 >> 0x10);
  uVar13 = (undefined2)((ulong)*(undefined4 *)0x1a >> 0x10);
  iVar9 = (int)*(undefined4 *)0x1a;
  bVar4 = *(byte *)(iVar9 + 9);
  *(uint *)0x22 = (uint)bVar4;
  if ((bVar4 == 0) ||
     (uVar5 = *(undefined4 *)(iVar9 + 10), (int)((ulong)uVar5 >> 0x10) == 0 && (int)uVar5 == 0)) {
    *(undefined2 *)0x22 = 0;
    if (param_1 == '\0') {
      return 2;
    }
    *(undefined1 *)0xb1 = 0;
    do {
      uVar13 = (undefined2)((ulong)param_2 >> 0x10);
      if ((byte)(param_1 - 1U) < *(byte *)0xb1) break;
      iVar9 = MBAMUH_21_JUN_84_01b5
                        (0x28,unaff_DS,(int)param_2 + (uint)*(byte *)0xb1 * 4,uVar13,iVar8,uVar12);
      *(int *)0x30 = iVar9;
      if (iVar9 < 0) {
        return iVar9;
      }
      iVar9 = FUN_00e2_013c(0x2c,unaff_DS,0xb2,unaff_DS,2,(int)*(undefined4 *)0x28,
                            (int)((ulong)*(undefined4 *)0x28 >> 0x10));
      *(int *)0x30 = iVar9;
      if (iVar9 < 0) {
        return iVar9;
      }
      *(int *)0x22 = *(int *)0x22 + (uint)*(byte *)0xb2;
      pcVar1 = (char *)0xb1;
      *pcVar1 = *pcVar1 + '\x01';
    } while (*pcVar1 != '\0');
    if (*(int *)0x22 == 0) {
      iVar8 = SYSL_0087(0,1,0,0x24,unaff_DS);
      *(int *)0x30 = iVar8;
      if (-1 < iVar8) {
        *(undefined1 *)*(undefined4 *)0x24 = 0;
        uVar12 = (undefined2)((ulong)*(undefined4 *)0x1e >> 0x10);
        iVar8 = (int)*(undefined4 *)0x1e;
        *(undefined1 *)(iVar8 + 2) = 1;
        uVar5 = *(undefined4 *)0x24;
        *(undefined2 *)(iVar8 + 3) = (int)uVar5;
        *(undefined2 *)(iVar8 + 5) = (int)((ulong)uVar5 >> 0x10);
        return 2;
      }
      return -0x21e;
    }
    if (0xff < *(uint *)0x22) {
      *(undefined2 *)0x22 = 0xff;
    }
    uVar7 = SYSL_0087(0,*(undefined2 *)0x22,0,0x24,unaff_DS);
    *(uint *)0x30 = uVar7;
    if (0x7fff < uVar7) {
      return -0x21e;
    }
    *(undefined1 *)0xb3 = 0;
    *(undefined1 *)0xb1 = 0;
    do {
      if ((byte)(param_1 - 1U) < *(byte *)0xb1) break;
      iVar9 = MBAMUH_21_JUN_84_01b5
                        (0x28,unaff_DS,(int)param_2 + (uint)*(byte *)0xb1 * 4,uVar13,iVar8,uVar12);
      *(int *)0x30 = iVar9;
      if (iVar9 < 0) {
LAB_00e2_0407:
        uVar12 = SYSL_0090((int)*(undefined4 *)0x24,(int)((ulong)*(undefined4 *)0x24 >> 0x10));
        *(undefined2 *)0x32 = uVar12;
        return *(int *)0x30;
      }
      uVar7 = FUN_00e2_013c(0x2c,unaff_DS,0xb2,unaff_DS,2,(int)*(undefined4 *)0x28,
                            (int)((ulong)*(undefined4 *)0x28 >> 0x10));
      *(uint *)0x30 = uVar7;
      if (0x7fff < uVar7) goto LAB_00e2_0407;
      if (*(int *)0x22 - (uint)*(byte *)0xb3 < (uint)*(byte *)0xb2) {
        *(undefined1 *)0xb2 = (char)(*(int *)0x22 - (uint)*(byte *)0xb3);
      }
      uVar5 = *(undefined4 *)0x24;
      puVar11 = (undefined1 *)((int)uVar5 + (uint)*(byte *)0xb3);
      puVar6 = (undefined1 *)*(undefined4 *)0x2c;
      puVar10 = (undefined1 *)puVar6;
      for (uVar7 = (uint)*(byte *)0xb2; uVar7 != 0; uVar7 = uVar7 - 1) {
        puVar3 = puVar11;
        puVar11 = puVar11 + 1;
        puVar2 = puVar10;
        puVar10 = puVar10 + 1;
        *puVar3 = *puVar2;
      }
      *(char *)0xb3 = *(char *)0xb3 + *(char *)0xb2;
      pcVar1 = (char *)0xb1;
      *pcVar1 = *pcVar1 + '\x01';
    } while (*pcVar1 != '\0');
    uVar13 = (undefined2)((ulong)*(undefined4 *)0x1e >> 0x10);
    iVar8 = (int)*(undefined4 *)0x1e;
    *(undefined1 *)(iVar8 + 2) = *(undefined1 *)0x22;
    uVar14 = (undefined2)((ulong)*(undefined4 *)0x24 >> 0x10);
    uVar12 = (undefined2)*(undefined4 *)0x24;
  }
  else {
    uVar13 = (undefined2)((ulong)*(undefined4 *)0x1e >> 0x10);
    iVar8 = (int)*(undefined4 *)0x1e;
    *(byte *)(iVar8 + 2) = bVar4;
    uVar5 = *(undefined4 *)((int)*(undefined4 *)0x1a + 10);
    uVar14 = (undefined2)((ulong)uVar5 >> 0x10);
    uVar12 = (undefined2)uVar5;
  }
  *(undefined2 *)(iVar8 + 3) = uVar12;
  *(undefined2 *)(iVar8 + 5) = uVar14;
  return 2;
}


// ---- FUN_00e2_048c @ 00e2:048c

undefined2 FUN_00e2_048c(undefined4 *param_1)

{
  int iVar1;
  undefined4 *puVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 unaff_DS;
  
  if (param_1._2_2_ != 0 || (undefined4 *)param_1 != (undefined4 *)0x0) {
    iVar3 = (int)((ulong)*param_1 >> 0x10);
    iVar1 = (int)*param_1;
    *(int *)0x34 = iVar1;
    *(int *)0x36 = iVar3;
    if (iVar3 != 0 || iVar1 != 0) {
      *(undefined2 *)0x38 = 0;
      while( true ) {
        if (*(uint *)((undefined4 *)param_1 + 2) <= *(uint *)0x38) break;
        uVar4 = (undefined2)((ulong)*(undefined4 *)0x34 >> 0x10);
        iVar1 = (int)*(undefined4 *)0x34;
        *(undefined1 *)(iVar1 + *(int *)((undefined4 *)param_1 + 1)) = 0;
        *(int *)0x38 = *(int *)0x38 + 1;
        puVar2 = (undefined4 *)param_1;
        UTARI2_0002(*(undefined2 *)((int)(undefined4 *)param_1 + 6),iVar1,uVar4);
        *(undefined2 *)0x34 = puVar2;
        *(int *)0x36 = param_1._2_2_;
      }
    }
  }
  return 2;
}


// ---- FUN_00e2_04ec @ 00e2:04ec

int FUN_00e2_04ec(undefined1 *param_1,undefined2 *param_2,int *param_3,undefined1 *param_4,
                 undefined4 param_5,undefined4 param_6)

{
  undefined4 uVar1;
  undefined1 *puVar2;
  int *piVar3;
  undefined2 *puVar4;
  int iVar5;
  int *piVar6;
  undefined2 *puVar7;
  int iVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 unaff_DS;
  bool bVar12;
  bool bVar13;
  bool bVar14;
  
  *param_4 = 0;
  uVar9 = (undefined2)((ulong)param_3 >> 0x10);
  piVar6 = (int *)param_3;
  *param_3 = 0;
  piVar6[1] = 0;
  uVar10 = (undefined2)((ulong)param_2 >> 0x10);
  puVar7 = (undefined2 *)param_2;
  *param_2 = 0;
  puVar7[1] = 0;
  *param_1 = 0;
  uVar11 = (undefined2)((ulong)param_6 >> 0x10);
  iVar8 = (int)param_6;
  iVar5 = MBAMUH_21_JUN_84_01b5
                    (0x3a,unaff_DS,(int)param_5,(int)((ulong)param_5 >> 0x10),iVar8,uVar11);
  *(int *)0x4a = iVar5;
  bVar14 = SBORROW2(iVar5,-1);
  bVar13 = iVar5 + 1 < 0;
  bVar12 = iVar5 == -1;
  if (-1 < iVar5) {
    if ((*(uint *)0x3c | *(uint *)0x3a) == 0) {
      return 2;
    }
    iVar5 = FUN_00e2_013c(piVar6,uVar9,(undefined1 *)param_4,(int)((ulong)param_4 >> 0x10),
                          CONCAT11((char)((*(uint *)0x3c | *(uint *)0x3a) >> 8),1),
                          (int)*(undefined4 *)0x3a,(int)((ulong)*(undefined4 *)0x3a >> 0x10));
    *(int *)0x4a = iVar5;
    bVar14 = SBORROW2(iVar5,-1);
    bVar13 = iVar5 + 1 < 0;
    bVar12 = iVar5 == -1;
    if (-1 < iVar5) {
      iVar5 = FUN_00e2_013c(0x3e,unaff_DS,0xb4,unaff_DS,4,(int)*(undefined4 *)0x3a,
                            (int)((ulong)*(undefined4 *)0x3a >> 0x10));
      *(int *)0x4a = iVar5;
      bVar14 = SBORROW2(iVar5,-1);
      bVar13 = iVar5 + 1 < 0;
      bVar12 = iVar5 == -1;
    }
  }
  if (!bVar12 && bVar14 == bVar13) {
    if (*(char *)0xb4 != '\0') {
      *(undefined1 *)0xb5 = 0;
      *(undefined2 *)0x42 = 0;
      *(undefined2 *)0x44 = 0;
      while (*(byte *)0xb5 < *(byte *)0xb4) {
        iVar5 = MBADYN_04_NOV_83_029e
                          (0xb6,unaff_DS,0x42,unaff_DS,
                           *(undefined2 *)((int)*(undefined4 *)0x3e + (uint)*(byte *)0xb5),
                           (int)*(undefined4 *)(iVar8 + 0x20),
                           (int)((ulong)*(undefined4 *)(iVar8 + 0x20) >> 0x10));
        *(int *)0x4a = iVar5;
        if ((*(int *)0x44 != 0 || *(int *)0x42 != 0) && (1 < iVar5)) {
          if ((*(byte *)0xb6 & 4) != 0) {
            *param_1 = 0xff;
          }
          uVar1 = *(undefined4 *)0x42;
          *param_2 = (int)uVar1;
          puVar7[1] = (int)((ulong)uVar1 >> 0x10);
          iVar5 = MBADYN_04_NOV_83_029e
                            (0xb6,unaff_DS,0x46,unaff_DS,
                             *(undefined2 *)((int)*(undefined4 *)0x3e + (uint)*(byte *)0xb5),
                             (int)*(undefined4 *)(iVar8 + 0x24),
                             (int)((ulong)*(undefined4 *)(iVar8 + 0x24) >> 0x10));
          *(int *)0x4a = iVar5;
          puVar2 = (undefined1 *)*(undefined4 *)0x46;
          if ((int)((ulong)puVar2 >> 0x10) == 0 && (undefined1 *)puVar2 == (undefined1 *)0x0) {
            return 2;
          }
          if (iVar5 < 2) {
            return 2;
          }
          *param_4 = *puVar2;
          uVar1 = *(undefined4 *)0x46;
          *param_3 = (int)uVar1 + 1;
          piVar6[1] = (int)((ulong)uVar1 >> 0x10);
          return 2;
        }
        *(char *)0xb5 = *(char *)0xb5 + '\x01';
      }
    }
    iVar5 = FUN_00e2_013c(0x42,unaff_DS,0xb6,unaff_DS,5,(int)*(undefined4 *)0x3a,
                          (int)((ulong)*(undefined4 *)0x3a >> 0x10));
    *(int *)0x4a = iVar5;
    if (-1 < iVar5) {
      if (*(int *)0x44 != 0 || *(int *)0x42 != 0) {
        piVar3 = (int *)*(undefined4 *)0x42;
        uVar9 = (undefined2)((ulong)piVar3 >> 0x10);
        piVar6 = (int *)piVar3;
        *param_2 = piVar6;
        puVar7[1] = uVar9;
        if (piVar6[1] != 0 || *piVar3 != 0) {
          UTARI2_0002(0xe,piVar6,uVar9);
          puVar4 = (undefined2 *)*(undefined4 *)0x42;
          *puVar4 = piVar6;
          ((undefined2 *)puVar4)[1] = uVar9;
        }
      }
      return 2;
    }
    return iVar5;
  }
  return iVar5;
}


// ---- FUN_00e2_06b7 @ 00e2:06b7

int FUN_00e2_06b7(byte param_1,undefined2 param_2,char param_3,undefined4 param_4,undefined4 param_5
                 )

{
  undefined4 uVar1;
  int iVar2;
  undefined2 uVar3;
  byte bVar4;
  int iVar5;
  int iVar6;
  undefined2 uVar7;
  int iVar8;
  undefined2 unaff_DS;
  
  uVar7 = (undefined2)((ulong)param_5 >> 0x10);
  iVar6 = (int)param_5;
  uVar1 = *(undefined4 *)(iVar6 + 0x2c);
  iVar2 = (int)uVar1;
  *(int *)0x54 = iVar2;
  *(undefined2 *)0x56 = (int)((ulong)uVar1 >> 0x10);
  *(undefined1 *)0xb9 = 0;
  do {
    if (param_3 == *(char *)0xb9) {
      iVar2 = CONCAT11((char)((uint)iVar2 >> 8),param_3 + (char)param_2);
      *(char *)0xb9 = param_3 + (char)param_2;
      while( true ) {
        bVar4 = (byte)((uint)iVar2 >> 8);
        if (param_1 <= *(byte *)0xb9) {
          if (*(char *)((int)*(undefined4 *)0x54 + 4) == -1) {
            uVar7 = FUN_00e2_0b69(0,param_2,(uint)bVar4 << 8,iVar6,uVar7);
            *(undefined2 *)0x58 = uVar7;
          }
          return 2;
        }
        iVar2 = FUN_00e2_0102(CONCAT11(bVar4,*(byte *)0xb9),(int)*(undefined4 *)(iVar6 + 0x18),
                              (int)((ulong)*(undefined4 *)(iVar6 + 0x18) >> 0x10));
        *(int *)0x58 = iVar2;
        if (iVar2 < 0) break;
        *(char *)0xb9 = *(char *)0xb9 + '\x01';
      }
      return iVar2;
    }
    if (param_1 < (byte)(*(char *)0xb9 + (char)param_2)) {
      return 2;
    }
    iVar2 = FUN_00e2_04ec(0xba,unaff_DS,0x50,unaff_DS,0x4c,unaff_DS,0xb8,unaff_DS,
                          (int)param_4 + (uint)*(byte *)0xb9 * 4,(int)((ulong)param_4 >> 0x10),iVar6
                          ,uVar7);
    *(int *)0x58 = iVar2;
    iVar8 = (int)((ulong)*(undefined4 *)0x50 >> 0x10);
    iVar5 = (int)*(undefined4 *)0x50;
    if ((iVar8 == 0 && iVar5 == 0) || (iVar2 < 2)) {
      uVar3 = FUN_00e2_0102((char)param_2 + *(char *)0xb9,(int)*(undefined4 *)(iVar6 + 0x18),
                            (int)((ulong)*(undefined4 *)(iVar6 + 0x18) >> 0x10));
LAB_00e2_0797:
      *(undefined2 *)0x58 = uVar3;
      iVar2 = *(int *)0x58;
    }
    else {
      if (*(char *)0xba != '\0') {
        uVar3 = FUN_00e2_00c7((int)*(undefined4 *)0x50,(int)((ulong)*(undefined4 *)0x50 >> 0x10),
                              (int)*(undefined4 *)0x4c,(int)((ulong)*(undefined4 *)0x4c >> 0x10),
                              *(undefined2 *)0xb8,(char)param_2 + *(char *)0xb9,
                              (int)*(undefined4 *)(iVar6 + 0x18),
                              (int)((ulong)*(undefined4 *)(iVar6 + 0x18) >> 0x10));
        goto LAB_00e2_0797;
      }
      iVar2 = FUN_00e2_048c(iVar5,iVar8);
      *(int *)0x58 = iVar2;
      if (-1 < iVar2) {
        uVar3 = FUN_00e2_008c((int)*(undefined4 *)0x50,(int)((ulong)*(undefined4 *)0x50 >> 0x10),
                              (int)*(undefined4 *)0x4c,(int)((ulong)*(undefined4 *)0x4c >> 0x10),
                              *(undefined2 *)0xb8,(char)param_2 + *(char *)0xb9,
                              (int)*(undefined4 *)(iVar6 + 0x18),
                              (int)((ulong)*(undefined4 *)(iVar6 + 0x18) >> 0x10));
        goto LAB_00e2_0797;
      }
    }
    if (iVar2 < 0) {
      return iVar2;
    }
    *(char *)0xb9 = *(char *)0xb9 + '\x01';
  } while( true );
}


// ---- MBAMUH_21_JUN_84_07fb @ 00e2:07fb

uint __stdcall16far
MBAMUH_21_JUN_84_07fb
          (undefined4 param_1,undefined2 param_2,undefined4 param_3,undefined2 param_4,
          undefined2 param_5,undefined4 param_6)

{
  char cVar1;
  undefined4 uVar2;
  undefined2 uVar3;
  undefined1 uVar4;
  uint uVar5;
  int iVar6;
  int iVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  
  uVar3 = DAT_00e2_0000;
  uVar8 = (undefined2)((ulong)param_6 >> 0x10);
  iVar6 = (int)param_6;
  uVar2 = *(undefined4 *)(iVar6 + 0x2c);
  *(undefined2 *)0x66 = (int)uVar2;
  *(undefined2 *)0x68 = (int)((ulong)uVar2 >> 0x10);
  uVar2 = *(undefined4 *)(iVar6 + 0x28);
  *(undefined2 *)0x62 = (int)uVar2;
  *(undefined2 *)0x64 = (int)((ulong)uVar2 >> 0x10);
  uVar9 = (undefined2)((ulong)*(undefined4 *)(iVar6 + 0x18) >> 0x10);
  iVar7 = (int)*(undefined4 *)(iVar6 + 0x18);
  *(int *)0x5a = iVar7;
  *(undefined2 *)0x5c = uVar9;
  uVar2 = *(undefined4 *)(iVar7 + 4);
  uVar9 = (undefined2)((ulong)uVar2 >> 0x10);
  iVar7 = (int)uVar2;
  *(int *)0x5e = iVar7;
  *(undefined2 *)0x60 = uVar9;
  *(undefined1 *)(iVar7 + 1) = 0xff;
  if ((*(char *)((int)*(undefined4 *)0x66 + 6) == -1) && (param_3._2_2_ != 0 || (uint)param_3 != 0))
  {
    uVar4 = *(undefined1 *)((uint)param_3 + 9);
  }
  else {
    uVar4 = *(undefined1 *)((int)*(undefined4 *)0x66 + 2);
  }
  *(undefined1 *)*(undefined4 *)0x5e = uVar4;
  uVar5 = param_3._2_2_ | (uint)param_3;
  if ((uVar5 != 0) && ((char)param_2 != '\0')) {
    uVar5 = 0;
    if ((param_1._2_2_ | (uint)param_1) != 0) {
      cVar1 = *(char *)((uint)param_3 + 5);
      uVar5 = CONCAT11((char)((param_1._2_2_ | (uint)param_1) >> 8),cVar1);
      uVar9 = (undefined2)((ulong)*(undefined4 *)0x5e >> 0x10);
      iVar7 = (int)*(undefined4 *)0x5e;
      if (cVar1 != *(char *)(iVar7 + 8)) {
        *(char *)(iVar7 + 8) = cVar1;
        uVar5 = FUN_00e2_026e(uVar5,(uint)param_1,param_1._2_2_,iVar6,uVar8);
        *(uint *)0x6a = uVar5;
        if ((int)uVar5 < 0) {
          return uVar5;
        }
        uVar5 = FUN_00e2_0002((int)*(undefined4 *)0x5a,(int)((ulong)*(undefined4 *)0x5a >> 0x10),
                              iVar6,uVar8);
        *(uint *)0x6a = uVar5;
        if ((int)uVar5 < 0) {
          return uVar5;
        }
      }
      uVar5 = FUN_00e2_06b7(*(undefined2 *)((int)*(undefined4 *)0x5e + 8),uVar5 & 0xff00,param_2,
                            (uint)param_1,param_1._2_2_,iVar6,uVar8);
      *(uint *)0x6a = uVar5;
      goto LAB_00e2_0924;
    }
  }
  if (*(char *)*(undefined4 *)0x66 == '\0') {
    return 2;
  }
  uVar9 = (undefined2)((ulong)*(undefined4 *)0x5e >> 0x10);
  iVar7 = (int)*(undefined4 *)0x5e;
  if (*(char *)(iVar7 + 8) == '\x01') {
    uVar8 = FUN_00e2_0102(CONCAT11((char)(uVar5 >> 8),1),(int)*(undefined4 *)(iVar6 + 0x18),
                          (int)((ulong)*(undefined4 *)(iVar6 + 0x18) >> 0x10));
  }
  else {
    *(undefined1 *)(iVar7 + 8) = 1;
    uVar8 = FUN_00e2_0002((int)*(undefined4 *)0x5a,(int)((ulong)*(undefined4 *)0x5a >> 0x10),iVar6,
                          uVar8);
  }
  *(undefined2 *)0x6a = uVar8;
  uVar5 = *(uint *)0x6a;
LAB_00e2_0924:
  if (-1 < (int)uVar5) {
    *(undefined1 *)((int)*(undefined4 *)0x62 + 0xd) = 0xff;
    return 2;
  }
  return uVar5;
}


// ---- MBAMUH_21_JUN_84_093a @ 00e2:093a

void __stdcall16far
MBAMUH_21_JUN_84_093a
          (undefined4 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
          undefined2 param_5,undefined4 param_6)

{
  undefined4 uVar1;
  undefined2 uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  
  uVar2 = DAT_00e2_0000;
  uVar4 = (undefined2)((ulong)param_6 >> 0x10);
  uVar1 = *(undefined4 *)((int)param_6 + 0x18);
  uVar5 = (undefined2)((ulong)uVar1 >> 0x10);
  iVar3 = (int)uVar1;
  *(int *)0x6c = iVar3;
  *(undefined2 *)0x6e = uVar5;
  uVar1 = *(undefined4 *)(iVar3 + 4);
  *(undefined2 *)0x70 = (int)uVar1;
  *(undefined2 *)0x72 = (int)((ulong)uVar1 >> 0x10);
  FUN_00e2_06b7(*(undefined2 *)((int)*(undefined4 *)0x70 + 8),param_3,param_2,(int)param_1,
                (int)((ulong)param_1 >> 0x10),(int)param_6,uVar4);
  return;
}


// ---- MBAMUH_21_JUN_84_097f @ 00e2:097f

uint __stdcall16far
MBAMUH_21_JUN_84_097f
          (char param_1,undefined4 param_2,byte param_3,undefined4 param_4,byte param_5,
          undefined2 param_6,undefined4 param_7)

{
  char *pcVar1;
  int *piVar2;
  undefined2 *puVar3;
  undefined1 *puVar4;
  undefined2 uVar5;
  uint uVar6;
  int *piVar7;
  uint uVar8;
  int iVar9;
  char *pcVar10;
  undefined2 uVar11;
  int iVar12;
  bool bVar13;
  
  uVar5 = DAT_00e2_0000;
  *(undefined1 *)0xbc = 0;
  do {
    if (param_3 <= *(byte *)0xbc) {
      return 2;
    }
    uVar11 = (undefined2)((ulong)param_7 >> 0x10);
    iVar9 = (int)param_7;
    uVar6 = MBAMUH_21_JUN_84_01b5
                      (0x76,uVar5,(int)param_4 + (uint)*(byte *)0xbc * 4,
                       (int)((ulong)param_4 >> 0x10),iVar9,uVar11);
    *(uint *)0x8a = uVar6;
    if (-1 < (int)uVar6) {
      uVar6 = FUN_00e2_013c(0x82,uVar5,0xbe,uVar5,4,(int)*(undefined4 *)0x76,
                            (int)((ulong)*(undefined4 *)0x76 >> 0x10));
      *(uint *)0x8a = uVar6;
    }
    bVar13 = uVar6 == 0xffff;
    if (0x7fff < uVar6) {
      return uVar6;
    }
    pcVar10 = (char *)(char *)*(undefined4 *)0x82;
    uVar6 = (uint)*(byte *)0xbe;
    do {
      uVar8 = uVar6;
      uVar6 = uVar8;
      if (uVar8 == 0) goto LAB_00e2_09f7;
      do {
        if (uVar6 == 0) break;
        uVar6 = uVar6 - 1;
        pcVar1 = pcVar10;
        pcVar10 = pcVar10 + 1;
        bVar13 = (char)param_6 == *pcVar1;
      } while (!bVar13);
    } while (!bVar13);
    uVar8 = uVar8 - uVar6;
LAB_00e2_09f7:
    if (uVar8 != 0) {
      iVar12 = (int)((ulong)param_2 >> 0x10);
      *(int *)0x86 = (int)param_2;
      *(int *)0x88 = iVar12;
      if (iVar12 == 0 && (int)param_2 == 0) {
        iVar12 = FUN_00e2_013c(0x86,uVar5,0xbf,uVar5,5,(int)*(undefined4 *)0x76,
                               (int)((ulong)*(undefined4 *)0x76 >> 0x10));
        *(int *)0x8a = iVar12;
        if (1 < iVar12) {
          piVar2 = (int *)*(undefined4 *)0x86;
          iVar12 = (int)((ulong)piVar2 >> 0x10);
          piVar7 = (int *)piVar2;
          if ((iVar12 != 0 || piVar7 != (int *)0x0) && (piVar7[1] != 0 || *piVar2 != 0)) {
            UTARI2_0002(0xe,piVar7,iVar12);
            puVar3 = (undefined2 *)*(undefined4 *)0x86;
            *puVar3 = piVar7;
            ((undefined2 *)puVar3)[1] = iVar12;
          }
        }
      }
      if (*(int *)0x88 == 0 && *(int *)0x86 == 0) {
        uVar11 = FUN_00e2_0102(param_1 + *(char *)0xbc,(int)*(undefined4 *)(iVar9 + 0x18),
                               (int)((ulong)*(undefined4 *)(iVar9 + 0x18) >> 0x10));
      }
      else {
        iVar12 = MBADYN_04_NOV_83_029e
                           (0xbf,uVar5,0x7e,uVar5,param_6,(int)*(undefined4 *)(iVar9 + 0x24),
                            (int)((ulong)*(undefined4 *)(iVar9 + 0x24) >> 0x10));
        *(int *)0x8a = iVar12;
        if (iVar12 < 2) {
LAB_00e2_0aa9:
          uVar6 = FUN_00e2_013c(0x7a,uVar5,0xbd,uVar5,1,(int)*(undefined4 *)0x76,
                                (int)((ulong)*(undefined4 *)0x76 >> 0x10));
          *(uint *)0x8a = uVar6;
          if (0x7fff < uVar6) {
            *(undefined1 *)0xbd = 0;
            *(undefined2 *)0x7a = 0;
            *(undefined2 *)0x7c = 0;
          }
        }
        else {
          puVar4 = (undefined1 *)*(undefined4 *)0x7e;
          iVar12 = (int)((ulong)puVar4 >> 0x10);
          if (iVar12 == 0 && (undefined1 *)puVar4 == (undefined1 *)0x0) goto LAB_00e2_0aa9;
          *(undefined1 *)0xbd = *puVar4;
          *(int *)0x7a = (int)((undefined1 *)puVar4 + 1);
          *(int *)0x7c = iVar12;
        }
        if ((param_5 & 4) == 0) {
          uVar6 = FUN_00e2_048c((int)*(undefined4 *)0x86,(int)((ulong)*(undefined4 *)0x86 >> 0x10));
          *(uint *)0x8a = uVar6;
          if ((int)uVar6 < 0) {
            return uVar6;
          }
          uVar11 = FUN_00e2_008c((int)*(undefined4 *)0x86,(int)((ulong)*(undefined4 *)0x86 >> 0x10),
                                 (int)*(undefined4 *)0x7a,(int)((ulong)*(undefined4 *)0x7a >> 0x10),
                                 *(undefined2 *)0xbd,param_1 + *(char *)0xbc,
                                 (int)*(undefined4 *)(iVar9 + 0x18),
                                 (int)((ulong)*(undefined4 *)(iVar9 + 0x18) >> 0x10));
        }
        else {
          uVar11 = FUN_00e2_00c7((int)*(undefined4 *)0x86,(int)((ulong)*(undefined4 *)0x86 >> 0x10),
                                 (int)*(undefined4 *)0x7a,(int)((ulong)*(undefined4 *)0x7a >> 0x10),
                                 *(undefined2 *)0xbd,param_1 + *(char *)0xbc,
                                 (int)*(undefined4 *)(iVar9 + 0x18),
                                 (int)((ulong)*(undefined4 *)(iVar9 + 0x18) >> 0x10));
        }
      }
      *(undefined2 *)0x8a = uVar11;
      if ((int)*(uint *)0x8a < 0) {
        return *(uint *)0x8a;
      }
    }
    *(char *)0xbc = *(char *)0xbc + '\x01';
  } while( true );
}


// ---- FUN_00e2_0b69 @ 00e2:0b69

undefined2 FUN_00e2_0b69(undefined2 param_1,undefined2 param_2,char param_3,undefined4 param_4)

{
  undefined4 uVar1;
  undefined2 uVar2;
  undefined2 unaff_DS;
  
  uVar1 = *(undefined4 *)((int)param_4 + 0x18);
  *(undefined2 *)0x8c = (int)uVar1;
  *(undefined2 *)0x8e = (int)((ulong)uVar1 >> 0x10);
  if (param_3 == '\x01') {
    *(undefined1 *)0xc0 = 0;
  }
  else {
    *(undefined1 *)0xc0 = 0xff;
  }
  uVar2 = MENUL_0048(1,1,param_3,param_1,param_2,(uint)(byte)((ulong)uVar1 >> 8) << 8,
                     (int)*(undefined4 *)*(undefined4 *)0x8c,
                     (int)((ulong)*(undefined4 *)*(undefined4 *)0x8c >> 0x10));
  *(undefined2 *)0x90 = uVar2;
  return 2;
}


// ---- FUN_00e2_0bb8 @ 00e2:0bb8

undefined2 FUN_00e2_0bb8(undefined2 *param_1,uint param_2,char *param_3,undefined4 *param_4)

{
  char *pcVar1;
  char *pcVar2;
  undefined4 uVar3;
  int iVar4;
  uint uVar5;
  int iVar6;
  uint uVar7;
  undefined4 *puVar8;
  undefined4 *puVar9;
  char *pcVar10;
  char *pcVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  undefined2 unaff_DS;
  bool bVar14;
  
  uVar12 = (undefined2)((ulong)param_1 >> 0x10);
  *param_1 = 0;
  ((undefined2 *)param_1)[1] = 0;
  uVar3 = *param_4;
  *(undefined2 *)0x94 = (int)uVar3;
  *(undefined2 *)0x96 = (int)((ulong)uVar3 >> 0x10);
  uVar13 = (undefined2)((ulong)param_4 >> 0x10);
  puVar8 = (undefined4 *)param_4;
  if (param_2 <= *(uint *)(puVar8 + 1)) {
    *(undefined2 *)0x92 = 0;
    while (*(int *)(puVar8 + 2) != *(int *)0x92) {
      pcVar10 = (char *)(char *)*(undefined4 *)0x94;
      bVar14 = false;
      iVar4 = *(int *)(puVar8 + 1);
      do {
        iVar6 = iVar4;
        iVar4 = iVar6;
        if (iVar6 == 0) goto LAB_00e2_0c11;
        do {
          if (iVar4 == 0) break;
          iVar4 = iVar4 + -1;
          pcVar1 = pcVar10;
          pcVar10 = pcVar10 + 1;
          bVar14 = *pcVar1 == '\0';
        } while (!bVar14);
      } while (!bVar14);
      iVar6 = iVar6 - iVar4;
LAB_00e2_0c11:
      *(int *)0x98 = iVar6 + -1;
      if (iVar6 + -1 == -1) {
        *(undefined2 *)0x98 = *(undefined2 *)(puVar8 + 1);
      }
      if (param_2 == *(uint *)0x98) {
        pcVar10 = (char *)param_3;
        pcVar11 = (char *)(char *)*(undefined4 *)0x94;
        bVar14 = true;
        uVar5 = *(uint *)0x98;
        do {
          uVar7 = uVar5;
          uVar5 = uVar7;
          if (uVar7 == 0) goto LAB_00e2_0c46;
          do {
            if (uVar5 == 0) break;
            uVar5 = uVar5 - 1;
            pcVar2 = pcVar11;
            pcVar11 = pcVar11 + 1;
            pcVar1 = pcVar10;
            pcVar10 = pcVar10 + 1;
            bVar14 = *pcVar1 == *pcVar2;
          } while (bVar14);
        } while (bVar14);
        uVar7 = uVar7 - uVar5;
LAB_00e2_0c46:
        if (uVar7 == 0) {
          uVar3 = *(undefined4 *)0x94;
          *param_1 = (int)uVar3;
          ((undefined2 *)param_1)[1] = (int)((ulong)uVar3 >> 0x10);
          *(undefined2 *)(puVar8 + 3) = *(undefined2 *)0x92;
          return 2;
        }
      }
      puVar9 = puVar8;
      UTARI2_0002(*(undefined2 *)((int)puVar8 + 6),(int)*(undefined4 *)0x94,
                  (int)((ulong)*(undefined4 *)0x94 >> 0x10));
      *(undefined2 *)0x94 = puVar9;
      *(undefined2 *)0x96 = uVar13;
      *(int *)0x92 = *(int *)0x92 + 1;
    }
  }
  return 0xfddf;
}


// ---- MBAMUH_21_JUN_84_0c95 @ 00e2:0c95

int __stdcall16far
MBAMUH_21_JUN_84_0c95
          (int param_1,undefined2 param_2,undefined4 param_3,undefined2 param_4,undefined2 param_5,
          undefined4 param_6,undefined4 param_7)

{
  undefined4 uVar1;
  int *piVar2;
  undefined2 *puVar3;
  undefined2 uVar4;
  int iVar5;
  int iVar6;
  int *piVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  bool bVar10;
  
  uVar4 = DAT_00e2_0000;
  if ((param_6._2_2_ | (uint)param_6) == 0) {
    return 2;
  }
  iVar5 = FUN_00e2_013c(0xa0,DAT_00e2_0000,0xc2,DAT_00e2_0000,
                        CONCAT11((char)((param_6._2_2_ | (uint)param_6) >> 8),4),(uint)param_6,
                        param_6._2_2_);
  *(int *)0xae = iVar5;
  if (iVar5 < 0) {
    return iVar5;
  }
  *(undefined1 *)0xc3 = 0xff;
  iVar5 = (int)param_7;
  uVar8 = (undefined2)((ulong)param_7 >> 0x10);
  if (*(char *)0xc2 == '\0') {
    iVar6 = FUN_00e2_013c(0x9c,uVar4,0xc1,uVar4,5,(uint)param_6,param_6._2_2_);
    *(int *)0xae = iVar6;
    if (iVar6 < 0) {
      return iVar6;
    }
    piVar2 = (int *)*(undefined4 *)0x9c;
    uVar9 = (undefined2)((ulong)piVar2 >> 0x10);
    piVar7 = (int *)piVar2;
    if (piVar7[1] != 0 || *piVar2 != 0) {
      UTARI2_0002(0xe,piVar7,uVar9);
      puVar3 = (undefined2 *)*(undefined4 *)0x9c;
      *puVar3 = piVar7;
      ((undefined2 *)puVar3)[1] = uVar9;
      *(undefined1 *)0xc3 = 0;
    }
  }
  else {
    *(undefined1 *)0xc4 = 0;
    *(undefined2 *)0xa4 = 0;
    *(undefined2 *)0xa6 = 0;
    while ((*(byte *)0xc4 < *(byte *)0xc2 && (*(int *)0xa6 == 0 && *(int *)0xa4 == 0))) {
      iVar6 = MBADYN_04_NOV_83_029e
                        (0xc5,uVar4,0xa4,uVar4,
                         *(undefined2 *)((int)*(undefined4 *)0xa0 + (uint)*(byte *)0xc4),
                         (int)*(undefined4 *)(iVar5 + 0x20),
                         (int)((ulong)*(undefined4 *)(iVar5 + 0x20) >> 0x10));
      *(int *)0xae = iVar6;
      if ((iVar6 < 2) || (*(int *)0xa6 == 0 && *(int *)0xa4 == 0)) {
        *(char *)0xc4 = *(char *)0xc4 + '\x01';
      }
      else {
        if ((*(byte *)0xc5 & 4) != 0) {
          return 2;
        }
        *(undefined1 *)0xc3 = 0;
        uVar1 = *(undefined4 *)0xa4;
        *(undefined2 *)0x9c = (int)uVar1;
        *(undefined2 *)0x9e = (int)((ulong)uVar1 >> 0x10);
      }
    }
  }
  bVar10 = false;
  if (*(char *)0xc3 == '\0') {
    if (param_3._2_2_ == 0 && (int)param_3 == 0) {
      if (param_1 == -1) {
        *(undefined2 *)0xa8 = 0;
        while( true ) {
          if (*(uint *)((int)*(undefined4 *)0x9c + 10) <= *(uint *)0xa8) {
            return 2;
          }
          iVar6 = FUN_00e2_0b69(*(uint *)0xa8,param_5,param_4,iVar5,uVar8);
          *(int *)0xae = iVar6;
          if (iVar6 < 0) break;
          *(int *)0xa8 = *(int *)0xa8 + 1;
        }
        return iVar6;
      }
      goto LAB_00e2_0e26;
    }
    iVar6 = FUN_00e2_0bb8(0xaa,uVar4,param_2,(int)param_3,param_3._2_2_,(int)*(undefined4 *)0x9c,
                          (int)((ulong)*(undefined4 *)0x9c >> 0x10));
    *(int *)0xae = iVar6;
    bVar10 = iVar6 == 2;
  }
  if (!bVar10) {
    return 2;
  }
  param_1 = *(int *)((int)*(undefined4 *)0x9c + 0xc);
LAB_00e2_0e26:
  iVar5 = FUN_00e2_0b69(param_1,param_5,param_4,iVar5,uVar8);
  *(int *)0xae = iVar5;
  if (-1 < iVar5) {
    return 2;
  }
  return iVar5;
}


