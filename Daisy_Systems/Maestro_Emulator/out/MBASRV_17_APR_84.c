// ---- FUN_00e4_0002 @ 00e4:0002

uint FUN_00e4_0002(undefined4 param_1,undefined4 param_2)

{
  undefined4 uVar1;
  undefined4 *puVar2;
  uint uVar3;
  byte bVar4;
  int iVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 unaff_DS;
  
  uVar7 = (undefined2)((ulong)param_2 >> 0x10);
  iVar5 = (int)param_2;
  uVar1 = *(undefined4 *)(iVar5 + 0x28);
  uVar3 = (uint)uVar1;
  *(uint *)0x0 = uVar3;
  *(undefined2 *)0x2 = (int)((ulong)uVar1 >> 0x10);
  uVar8 = (undefined2)((ulong)*(undefined4 *)(iVar5 + 0x2c) >> 0x10);
  iVar6 = (int)*(undefined4 *)(iVar5 + 0x2c);
  *(int *)0x4 = iVar6;
  *(undefined2 *)0x6 = uVar8;
  if (*(char *)(iVar6 + 6) == -1) {
    iVar6 = (int)((ulong)param_1 >> 0x10);
    uVar3 = (uint)param_1;
    if (iVar6 == 0 && uVar3 == 0) goto LAB_00e4_003a;
    uVar3 = CONCAT11((char)((ulong)param_1 >> 8),*(undefined1 *)(uVar3 + 9));
  }
  else {
LAB_00e4_003a:
    if (*(char *)((int)*(undefined4 *)0x4 + 2) == '\0') {
      *(undefined1 *)0x14c = 0;
      goto LAB_00e4_0069;
    }
    if (*(char *)((int)*(undefined4 *)0x4 + 2) == '\x01') {
      *(undefined1 *)0x14c = 0xff;
      goto LAB_00e4_0069;
    }
    uVar3 = CONCAT11((char)(uVar3 >> 8),*(undefined1 *)((int)*(undefined4 *)0x0 + 0xe));
  }
  *(undefined1 *)0x14c = (char)uVar3;
LAB_00e4_0069:
  bVar4 = (byte)(uVar3 >> 8);
  if (*(char *)0x14c == '\0') {
    if (*(char *)((int)*(undefined4 *)0x0 + 0xd) == -1) {
      puVar2 = (undefined4 *)*(undefined4 *)(iVar5 + 0x18);
      *(undefined2 *)0x8 = (undefined4 *)puVar2;
      *(undefined2 *)0xa = (int)((ulong)puVar2 >> 0x10);
      uVar3 = MENUL_003f((uint)bVar4 << 8,(int)*puVar2,(int)((ulong)*puVar2 >> 0x10));
      *(uint *)0xc = uVar3;
      if (1 < (int)uVar3) {
        *(undefined1 *)((int)*(undefined4 *)0x0 + 0xe) = 0;
      }
    }
    uVar3 = uVar3 & 0xff00;
  }
  else {
    uVar3 = CONCAT11(bVar4,0xff);
  }
  return uVar3;
}


// ---- FUN_00e4_00b2 @ 00e4:00b2

uint FUN_00e4_00b2(int *param_1,undefined4 param_2)

{
  int iVar1;
  undefined4 uVar2;
  undefined2 *puVar3;
  int *piVar4;
  char cVar5;
  uint uVar6;
  undefined1 extraout_AH;
  int iVar7;
  int *piVar8;
  int *piVar9;
  int iVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  undefined2 unaff_DS;
  bool bVar14;
  bool bVar15;
  bool bVar16;
  
  uVar11 = (undefined2)((ulong)param_2 >> 0x10);
  iVar7 = (int)param_2;
  uVar2 = *(undefined4 *)(iVar7 + 0x28);
  *(undefined2 *)0x1e = (int)uVar2;
  *(undefined2 *)0x20 = (int)((ulong)uVar2 >> 0x10);
  uVar2 = *(undefined4 *)(iVar7 + 0x2c);
  *(undefined2 *)0x22 = (int)uVar2;
  *(undefined2 *)0x24 = (int)((ulong)uVar2 >> 0x10);
  uVar12 = (undefined2)((ulong)param_1 >> 0x10);
  piVar8 = (int *)param_1;
  uVar6 = MBACCS_21_JUN_84_011b
                    (0x12,unaff_DS,0x14d,unaff_DS,0xe,unaff_DS,piVar8[1],*param_1,iVar7,uVar11);
  *(uint *)0x26 = uVar6;
  if (-1 < (int)uVar6) {
    if (((*(char *)0x14d == '\0') || (*(int *)0x14 == 0 && *(int *)0x12 == 0)) &&
       (*(char *)*(undefined4 *)0x22 == '\0')) {
      return 2;
    }
    if ((*param_1 != -1) && (iVar1 = piVar8[1], iVar1 != -1)) {
      uVar13 = (undefined2)((ulong)*(undefined4 *)0x1e >> 0x10);
      iVar10 = (int)*(undefined4 *)0x1e;
      *(int *)(iVar10 + 4) = *param_1;
      *(int *)(iVar10 + 6) = iVar1;
      *(undefined1 *)(iVar10 + 9) = 0;
    }
    puVar3 = (undefined2 *)*(undefined4 *)0x1e;
    uVar6 = MBACCS_21_JUN_84_011b
                      (0x1a,unaff_DS,0x14e,unaff_DS,0x16,unaff_DS,((undefined2 *)puVar3)[1],*puVar3,
                       iVar7,uVar11);
    *(uint *)0x26 = uVar6;
  }
  bVar16 = SBORROW2(uVar6,-1);
  bVar15 = (int)(uVar6 + 1) < 0;
  bVar14 = uVar6 == 0xffff;
  if ((int)uVar6 < 0) {
LAB_00e4_01ea:
    if (bVar14 || bVar16 != bVar15) {
      return uVar6;
    }
    *(undefined1 *)((int)*(undefined4 *)0x16 + 9) = *(undefined1 *)0x150;
    *(undefined1 *)((int)*(undefined4 *)0x1e + 0xf) = 0xff;
  }
  else {
    MBADYN_04_NOV_83_0532
              ((int)*(undefined4 *)0x1a,(int)((ulong)*(undefined4 *)0x1a >> 0x10),
               *(undefined2 *)0x14e,iVar7,uVar11);
    cVar5 = *(char *)((int)*(undefined4 *)0x1e + 8);
    if (cVar5 != '\0') {
      uVar6 = MBACCS_21_JUN_84_0808
                        (0x1a,unaff_DS,0x14e,unaff_DS,*(undefined2 *)0x14e,
                         CONCAT11(extraout_AH,cVar5),(int)*(undefined4 *)0x16,
                         (int)((ulong)*(undefined4 *)0x16 >> 0x10));
      *(uint *)0x26 = uVar6;
      bVar16 = SBORROW2(uVar6,-1);
      bVar15 = (int)(uVar6 + 1) < 0;
      bVar14 = uVar6 == 0xffff;
      if ((int)uVar6 < 0) goto LAB_00e4_01ea;
      MBADYN_04_NOV_83_0532
                ((int)*(undefined4 *)0x1a,(int)((ulong)*(undefined4 *)0x1a >> 0x10),
                 *(undefined2 *)0x14e,iVar7,uVar11);
    }
    if ((*(char *)((int)*(undefined4 *)0x1e + 0xf) == '\0') &&
       (*(int *)0x18 != 0 || *(int *)0x16 != 0)) {
      uVar6 = MBASRV_17_APR_84_1016(0x150,unaff_DS,iVar7,uVar11);
      *(uint *)0x26 = uVar6;
      bVar16 = SBORROW2(uVar6,-1);
      bVar15 = (int)(uVar6 + 1) < 0;
      bVar14 = uVar6 == 0xffff;
      goto LAB_00e4_01ea;
    }
  }
  if (*(char *)((int)*(undefined4 *)0x22 + 3) == -1) {
    cVar5 = FUN_00e4_0002((int)*(undefined4 *)0xe,(int)((ulong)*(undefined4 *)0xe >> 0x10),iVar7,
                          uVar11);
    *(char *)0x14f = cVar5;
    if (cVar5 != -1) goto LAB_00e4_030a;
    piVar4 = (int *)*(undefined4 *)0x1e;
    uVar13 = (undefined2)((ulong)piVar4 >> 0x10);
    piVar9 = (int *)piVar4;
    *(undefined1 *)((int)piVar9 + 0xf) = 0;
    bVar14 = false;
    if (*param_1 == *piVar4) {
      bVar14 = piVar8[1] == piVar9[1];
    }
    if (!bVar14) goto LAB_00e4_02bd;
    *(undefined1 *)((int)piVar9 + 9) = (char)piVar9[4];
    uVar6 = FUN_00e4_0d1a(iVar7,uVar11);
    *(uint *)0x26 = uVar6;
  }
  else {
    piVar4 = (int *)*(undefined4 *)0x1e;
    uVar13 = (undefined2)((ulong)piVar4 >> 0x10);
    piVar9 = (int *)piVar4;
    if ((*param_1 != *piVar4) || (piVar8[1] != piVar9[1])) {
LAB_00e4_02bd:
      uVar6 = MBAMUH_21_JUN_84_07fb
                        ((int)*(undefined4 *)0x12,(int)((ulong)*(undefined4 *)0x12 >> 0x10),
                         *(undefined2 *)0x14d,(int)*(undefined4 *)0xe,
                         (int)((ulong)*(undefined4 *)0xe >> 0x10),piVar8[1],*param_1,iVar7,uVar11);
      *(uint *)0x26 = uVar6;
      if ((int)uVar6 < 0) {
        return uVar6;
      }
      piVar4 = (int *)*(undefined4 *)0x1e;
      uVar13 = (undefined2)((ulong)piVar4 >> 0x10);
      *(undefined1 *)((int *)piVar4 + 4) = 0;
      *piVar4 = *param_1;
      ((int *)piVar4)[1] = piVar8[1];
      goto LAB_00e4_030a;
    }
    *(undefined1 *)((int)piVar9 + 9) = (char)piVar9[4];
    if (*(char *)((int)*(undefined4 *)0x22 + 2) == '\0') {
      uVar12 = FUN_00e4_0f20(iVar7,uVar11);
LAB_00e4_02b0:
      *(undefined2 *)0x26 = uVar12;
    }
    else if (*(char *)((int)*(undefined4 *)0x22 + 2) == '\x01') {
      uVar12 = FUN_00e4_0d1a(iVar7,uVar11);
      goto LAB_00e4_02b0;
    }
    uVar6 = *(uint *)0x26;
  }
  if (0x7fff < uVar6) {
    return uVar6;
  }
LAB_00e4_030a:
  MBADYN_04_NOV_83_0562
            ((int)*(undefined4 *)0x12,(int)((ulong)*(undefined4 *)0x12 >> 0x10),*(undefined2 *)0x14d
             ,iVar7,uVar11);
  if (*(char *)0x14f != -1) {
    return 2;
  }
  uVar6 = MBADYN_04_NOV_83_0592(iVar7,uVar11);
  return uVar6;
}


// ---- MBASRV_17_APR_84_0338 @ 00e4:0338

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int __stdcall16far MBASRV_17_APR_84_0338(undefined4 param_1)

{
  int iVar1;
  int *piVar2;
  undefined2 *puVar3;
  undefined4 uVar4;
  undefined2 uVar5;
  uint uVar6;
  int iVar7;
  int *piVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  
  uVar5 = _UNK_00e4_0000;
  if (param_1._2_2_ == 0 && (int)param_1 == 0) {
    return 0x105;
  }
  piVar2 = (int *)*(undefined4 *)((int)param_1 + 0x28);
  uVar9 = (undefined2)((ulong)piVar2 >> 0x10);
  piVar8 = (int *)piVar2;
  *(undefined2 *)0x28 = piVar8;
  *(undefined2 *)0x2a = uVar9;
  iVar7 = *piVar2;
  *(int *)0x48 = iVar7;
  iVar1 = piVar8[1];
  *(int *)0x4a = iVar1;
  *(undefined1 *)0x151 = (char)piVar8[4];
  if ((iVar7 != -1) || (iVar1 != -1)) {
    puVar3 = (undefined2 *)*(undefined4 *)0x28;
    uVar9 = (undefined2)((ulong)puVar3 >> 0x10);
    *puVar3 = 0xffff;
    ((undefined2 *)puVar3)[1] = 0xffff;
    *(undefined1 *)((undefined2 *)puVar3 + 4) = 0;
    uVar9 = (undefined2)((ulong)*(undefined4 *)((int)param_1 + 0x18) >> 0x10);
    iVar7 = (int)*(undefined4 *)((int)param_1 + 0x18);
    *(int *)0x30 = iVar7;
    *(undefined2 *)0x32 = uVar9;
    uVar4 = *(undefined4 *)(iVar7 + 4);
    uVar9 = (undefined2)((ulong)uVar4 >> 0x10);
    iVar7 = (int)uVar4;
    *(int *)0x34 = iVar7;
    *(undefined2 *)0x36 = uVar9;
    *(undefined1 *)(iVar7 + 8) = 0;
    uVar9 = MBASRV_17_APR_84_1016(0x152,uVar5,(int)param_1,param_1._2_2_);
    *(undefined2 *)0x4c = uVar9;
    iVar7 = MBACCS_21_JUN_84_011b
                      (0x3e,uVar5,0x3c,uVar5,0x38,uVar5,*(undefined2 *)0x4a,*(undefined2 *)0x48,
                       (int)param_1,param_1._2_2_);
    *(int *)0x4c = iVar7;
    do {
      if (iVar7 < 0) goto LAB_00e4_0454;
      iVar7 = MBAMUH_21_JUN_84_07fb
                        ((int)*(undefined4 *)0x3e,(int)((ulong)*(undefined4 *)0x3e >> 0x10),
                         *(undefined2 *)0x3c,(int)*(undefined4 *)0x38,
                         (int)((ulong)*(undefined4 *)0x38 >> 0x10),*(undefined2 *)0x4a,
                         *(undefined2 *)0x48,(int)param_1,param_1._2_2_);
      *(int *)0x4c = iVar7;
    } while (iVar7 < 0);
    puVar3 = (undefined2 *)*(undefined4 *)0x28;
    *puVar3 = *(undefined2 *)0x48;
    uVar9 = *(undefined2 *)0x4a;
    ((undefined2 *)puVar3)[1] = uVar9;
    uVar6 = CONCAT11((char)((uint)uVar9 >> 8),*(char *)0x151);
    if (*(char *)0x151 != '\0') {
      iVar7 = MBACCS_21_JUN_84_0808
                        (0x44,uVar5,0x42,uVar5,*(undefined2 *)0x3c,uVar6,(int)*(undefined4 *)0x38,
                         (int)((ulong)*(undefined4 *)0x38 >> 0x10));
      *(int *)0x4c = iVar7;
LAB_00e4_0454:
      if (iVar7 < 0) {
        return iVar7;
      }
      iVar7 = MBAMUH_21_JUN_84_093a
                        ((int)*(undefined4 *)0x44,(int)((ulong)*(undefined4 *)0x44 >> 0x10),
                         *(undefined2 *)0x42,*(undefined2 *)0x3c,(int)*(undefined4 *)0x38,
                         (int)((ulong)*(undefined4 *)0x38 >> 0x10),(int)param_1,param_1._2_2_);
      *(int *)0x4c = iVar7;
      if (iVar7 < 0) {
        return iVar7;
      }
      uVar6 = CONCAT11((char)((uint)iVar7 >> 8),*(undefined1 *)0x151);
      *(undefined1 *)((int)*(undefined4 *)0x28 + 8) = *(undefined1 *)0x151;
    }
    if ((*(byte *)0x152 & 1) == 0) {
      uVar10 = (undefined2)((ulong)*(undefined4 *)*(undefined4 *)0x30 >> 0x10);
      uVar9 = (undefined2)*(undefined4 *)*(undefined4 *)0x30;
      uVar6 = uVar6 & 0xff00;
    }
    else {
      uVar10 = (undefined2)((ulong)*(undefined4 *)*(undefined4 *)0x30 >> 0x10);
      uVar9 = (undefined2)*(undefined4 *)*(undefined4 *)0x30;
      uVar6 = CONCAT11((char)(uVar6 >> 8),0xff);
    }
    uVar9 = MENUL_003f(uVar6,uVar9,uVar10);
    *(undefined2 *)0x4c = uVar9;
  }
  return 2;
}


// ---- MBASRV_17_APR_84_04b7 @ 00e4:04b7

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

uint __stdcall16far MBASRV_17_APR_84_04b7(undefined4 param_1,char param_2,undefined4 param_3)

{
  undefined2 uVar1;
  uint uVar2;
  undefined2 uVar3;
  int iVar4;
  undefined2 uVar5;
  
  uVar1 = _UNK_00e4_0000;
  if (param_3._2_2_ == 0 && (int)param_3 == 0) {
    uVar2 = 0x105;
  }
  else if (*(int *)((int)param_3 + 4) == 0) {
    uVar2 = 0x10a;
  }
  else {
    *(undefined2 *)0x4e = 0xffff;
    *(undefined2 *)0x50 = 0xffff;
    if (param_2 == '\0') {
      uVar3 = MBACCS_21_JUN_84_02f1(0x4e,uVar1,(int)param_3,param_3._2_2_);
    }
    else {
      uVar3 = (undefined2)param_1;
      uVar5 = (undefined2)((ulong)param_1 >> 0x10);
      if (param_2 == '\x01') {
        uVar3 = MBACCS_21_JUN_84_0393(0x4e,uVar1,uVar3,uVar5,(int)param_3,param_3._2_2_);
      }
      else if (param_2 == '\x02') {
        uVar3 = MBACCS_21_JUN_84_044b(0x4e,uVar1,uVar3,uVar5,(int)param_3,param_3._2_2_);
      }
      else {
        if (param_2 != '\x03') {
          return 0x104;
        }
        uVar3 = MBACCS_21_JUN_84_0540(0x4e,uVar1,uVar3,uVar5,(int)param_3,param_3._2_2_);
      }
    }
    *(undefined2 *)0x56 = uVar3;
    uVar2 = *(uint *)0x56;
    if (uVar2 < 0x8000) {
      uVar3 = (undefined2)((ulong)*(undefined4 *)((int)param_3 + 0x28) >> 0x10);
      iVar4 = (int)*(undefined4 *)((int)param_3 + 0x28);
      *(int *)0x52 = iVar4;
      *(undefined2 *)0x54 = uVar3;
      if (*(char *)(iVar4 + 0xc) == -1) {
        uVar2 = 2;
      }
      else {
        uVar2 = FUN_00e4_00b2(0x4e,uVar1,(int)param_3,param_3._2_2_);
      }
    }
  }
  return uVar2;
}


// ---- FUN_00e4_058d @ 00e4:058d

int FUN_00e4_058d(char param_1,undefined1 param_2,undefined4 param_3,undefined2 param_4,
                 undefined2 param_5,undefined4 param_6,undefined4 param_7)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_DS;
  undefined2 uVar7;
  
  uVar5 = (undefined2)((ulong)param_7 >> 0x10);
  iVar4 = (int)param_7;
  uVar2 = *(undefined4 *)(iVar4 + 0x28);
  *(undefined2 *)0x60 = (int)uVar2;
  *(undefined2 *)0x62 = (int)((ulong)uVar2 >> 0x10);
  uVar2 = *(undefined4 *)(iVar4 + 0x2c);
  *(undefined2 *)0x64 = (int)uVar2;
  *(undefined2 *)0x66 = (int)((ulong)uVar2 >> 0x10);
  cVar1 = *(char *)((int)*(undefined4 *)0x60 + 8);
  uVar6 = (undefined2)((ulong)param_6 >> 0x10);
  uVar7 = (undefined2)((ulong)param_3 >> 0x10);
  if (cVar1 == '\0') {
LAB_00e4_05ec:
    if (((param_1 != '\0') && (*(char *)((int)*(undefined4 *)0x64 + 3) != '\0')) &&
       (*(char *)((int)*(undefined4 *)0x60 + 0xe) != -1)) goto LAB_00e4_0635;
    iVar3 = MBAMUH_21_JUN_84_093a((int)param_3,uVar7,param_4,param_5,(int)param_6,uVar6,iVar4,uVar5)
    ;
    *(int *)0x68 = iVar3;
  }
  else {
    iVar3 = MBACCS_21_JUN_84_0808
                      (0x5c,unaff_DS,0x153,unaff_DS,param_5,
                       CONCAT11((char)((ulong)uVar2 >> 8),cVar1),(int)param_6,uVar6);
    *(int *)0x68 = iVar3;
    if (-1 < iVar3) {
      MBADYN_04_NOV_83_0532
                ((int)*(undefined4 *)0x5c,(int)((ulong)*(undefined4 *)0x5c >> 0x10),
                 *(undefined2 *)0x153,iVar4,uVar5);
      goto LAB_00e4_05ec;
    }
  }
  if (iVar3 < 0) {
    return iVar3;
  }
  *(undefined1 *)((int)*(undefined4 *)0x60 + 8) = param_2;
LAB_00e4_0635:
  MBADYN_04_NOV_83_0562((int)param_3,uVar7,param_4,iVar4,uVar5);
  if ((*(char *)((int)*(undefined4 *)0x64 + 3) == '\0') ||
     (*(char *)((int)*(undefined4 *)0x60 + 0xe) == -1)) {
    iVar4 = MBADYN_04_NOV_83_0592(iVar4,uVar5);
  }
  else {
    iVar4 = 2;
  }
  return iVar4;
}


// ---- MBASRV_17_APR_84_078c @ 00e4:078c

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int __stdcall16far
MBASRV_17_APR_84_078c(undefined1 *param_1,byte param_2,char *param_3,undefined4 param_4)

{
  byte bVar1;
  char *pcVar2;
  char *pcVar3;
  byte bVar4;
  undefined4 uVar5;
  byte *pbVar6;
  int *piVar7;
  undefined2 uVar8;
  int iVar9;
  undefined1 uVar10;
  uint uVar11;
  uint uVar12;
  int *piVar13;
  char *pcVar14;
  char *pcVar15;
  undefined2 uVar16;
  undefined2 uVar17;
  bool bVar18;
  
  uVar8 = _UNK_00e4_0000;
  if (param_4._2_2_ == 0 && (int)param_4 == 0) {
    iVar9 = 0x105;
  }
  else if (*(int *)((int)param_4 + 4) == 0) {
    iVar9 = 0x10a;
  }
  else {
    uVar5 = *(undefined4 *)((int)param_4 + 0x28);
    *(undefined2 *)0x88 = (int)uVar5;
    *(undefined2 *)0x8a = (int)((ulong)uVar5 >> 0x10);
    *param_1 = 0;
    *(undefined2 *)0x78 = 0;
    *(undefined2 *)0x7a = 0;
    uVar16 = (undefined2)((ulong)*(undefined4 *)0x88 >> 0x10);
    iVar9 = (int)*(undefined4 *)0x88;
    iVar9 = MBACCS_21_JUN_84_011b
                      (0x84,uVar8,0x159,uVar8,0x78,uVar8,*(undefined2 *)(iVar9 + 6),
                       *(undefined2 *)(iVar9 + 4),(int)param_4,param_4._2_2_);
    *(int *)0x8c = iVar9;
    if (-1 < iVar9) {
      bVar18 = *(int *)0x7a == 0 && *(int *)0x78 == 0;
      if (*(int *)0x7a != 0 || *(int *)0x78 != 0) {
        bVar18 = *(char *)((int)*(undefined4 *)0x78 + 4) == '\0';
      }
      if (bVar18) {
LAB_00e4_08d6:
        iVar9 = 2;
      }
      else {
        uVar5 = *(undefined4 *)0x84;
        *(int *)0x7c = (int)uVar5 + (uint)*(byte *)0x159 * 4;
        *(undefined2 *)0x7e = (int)((ulong)uVar5 >> 0x10);
        *(undefined1 *)0x156 = 0;
        while (bVar1 = *(byte *)0x156, bVar1 < *(byte *)((int)*(undefined4 *)0x78 + 4)) {
          pbVar6 = (byte *)*(undefined4 *)0x7c;
          bVar4 = *pbVar6;
          *(byte *)0x157 = bVar4;
          *(int *)0x80 = (int)((byte *)pbVar6 + 1);
          *(undefined2 *)0x82 = (int)((ulong)pbVar6 >> 0x10);
          uVar11 = (uint)bVar4;
          uVar16 = (undefined2)((ulong)*(undefined4 *)0x7c >> 0x10);
          iVar9 = (int)*(undefined4 *)0x7c;
          *(undefined1 *)0x158 = *(undefined1 *)(iVar9 + uVar11 + 1);
          *(int *)0x84 = iVar9 + uVar11 + 2;
          *(undefined2 *)0x86 = uVar16;
          bVar18 = false;
          if (param_2 == bVar4) {
            pcVar14 = (char *)param_3;
            pcVar15 = (char *)(char *)*(undefined4 *)0x80;
            bVar18 = true;
            do {
              uVar12 = uVar11;
              uVar11 = uVar12;
              if (uVar12 == 0) goto LAB_00e4_0891;
              do {
                if (uVar11 == 0) break;
                uVar11 = uVar11 - 1;
                pcVar3 = pcVar15;
                pcVar15 = pcVar15 + 1;
                pcVar2 = pcVar14;
                pcVar14 = pcVar14 + 1;
                bVar18 = *pcVar2 == *pcVar3;
              } while (bVar18);
            } while (bVar18);
            uVar12 = uVar12 - uVar11;
LAB_00e4_0891:
            bVar18 = uVar12 == 0;
          }
          if (bVar18) {
            *param_1 = 0xff;
            uVar16 = (undefined2)((ulong)*(undefined4 *)0x88 >> 0x10);
            iVar9 = (int)*(undefined4 *)0x88;
            *(char *)(iVar9 + 9) = bVar1 + 1;
            if (*(char *)(iVar9 + 0xc) != -1) {
              piVar7 = (int *)*(undefined4 *)0x88;
              uVar16 = (undefined2)((ulong)piVar7 >> 0x10);
              piVar13 = (int *)piVar7;
              if (((piVar13[2] == *piVar7) && (piVar13[3] == piVar13[1])) &&
                 (uVar17 = (undefined2)((ulong)*(undefined4 *)0x88 >> 0x10),
                 iVar9 = (int)*(undefined4 *)0x88, uVar10 = (undefined1)((uint)piVar13[3] >> 8),
                 *(char *)(iVar9 + 9) != *(char *)(iVar9 + 8))) {
                iVar9 = FUN_00e4_058d(CONCAT11(uVar10,0xff),CONCAT11(uVar10,*(char *)0x156 + '\x01')
                                      ,(int)*(undefined4 *)0x84,
                                      (int)((ulong)*(undefined4 *)0x84 >> 0x10),*(undefined2 *)0x158
                                      ,*(undefined2 *)0x159,(int)*(undefined4 *)0x78,
                                      (int)((ulong)*(undefined4 *)0x78 >> 0x10),(int)param_4,
                                      param_4._2_2_);
                *(int *)0x8c = iVar9;
                return iVar9;
              }
            }
            goto LAB_00e4_08d6;
          }
          uVar5 = *(undefined4 *)0x84;
          *(int *)0x7c = (int)uVar5 + (uint)*(byte *)0x158 * 4;
          *(undefined2 *)0x7e = (int)((ulong)uVar5 >> 0x10);
          *(char *)0x156 = *(char *)0x156 + '\x01';
        }
        iVar9 = 0x109;
      }
    }
  }
  return iVar9;
}


// ---- MBASRV_17_APR_84_092c @ 00e4:092c

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

uint __stdcall16far
MBASRV_17_APR_84_092c(undefined4 param_1,undefined2 param_2,undefined2 param_3,undefined4 param_4)

{
  byte bVar1;
  undefined1 uVar2;
  undefined4 uVar3;
  undefined2 *puVar4;
  undefined2 uVar5;
  uint uVar6;
  undefined2 in_CX;
  undefined1 uVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  bool bVar10;
  bool bVar11;
  
  uVar5 = _UNK_00e4_0000;
  if (param_4._2_2_ == 0 && (int)param_4 == 0) {
    uVar6 = 0x105;
  }
  else if (*(int *)((int)param_4 + 4) == 0) {
    uVar6 = 0x10a;
  }
  else {
    uVar3 = *(undefined4 *)((int)param_4 + 0x28);
    *(undefined2 *)0x9a = (int)uVar3;
    *(undefined2 *)0x9c = (int)((ulong)uVar3 >> 0x10);
    uVar3 = *(undefined4 *)((int)param_4 + 0x2c);
    *(undefined2 *)0x9e = (int)uVar3;
    *(undefined2 *)0xa0 = (int)((ulong)uVar3 >> 0x10);
    uVar9 = (undefined2)((ulong)param_1 >> 0x10);
    uVar8 = (undefined2)param_1;
    uVar6 = MBADYN_04_NOV_83_00a1
                      (0x8e,uVar5,param_3,uVar8,uVar9,param_2,
                       (int)*(undefined4 *)((int)param_4 + 0x20),
                       (int)((ulong)*(undefined4 *)((int)param_4 + 0x20) >> 0x10));
    *(uint *)0xa2 = uVar6;
    while (-1 < (int)uVar6) {
      if (*(char *)((int)*(undefined4 *)0x9e + 3) != -1) goto LAB_00e4_09aa;
      bVar10 = *(char *)((int)*(undefined4 *)0x9a + 0xe) == '\0';
      while( true ) {
        do {
          uVar7 = (undefined1)((uint)in_CX >> 8);
          bVar11 = true;
          if (bVar10) goto LAB_00e4_0a25;
LAB_00e4_09aa:
          bVar10 = *(int *)0x90 == 0 && *(int *)0x8e == 0;
          uVar6 = 0;
        } while (*(int *)0x90 == 0 && *(int *)0x8e == 0);
        puVar4 = (undefined2 *)*(undefined4 *)0x9a;
        uVar6 = MBACCS_21_JUN_84_011b
                          (0x92,uVar5,0x15a,uVar5,0x96,uVar5,((undefined2 *)puVar4)[1],*puVar4,
                           (int)param_4,param_4._2_2_);
        uVar7 = (undefined1)((uint)in_CX >> 8);
        *(uint *)0xa2 = uVar6;
        if ((int)uVar6 < 0) break;
        uVar6 = uVar6 & 0xff00;
        *(undefined1 *)((int)*(undefined4 *)0x8e + 2) = 0;
        bVar10 = *(int *)0x98 == 0 && *(int *)0x96 == 0;
        if (*(int *)0x98 != 0 || *(int *)0x96 != 0) {
          uVar6 = MBAMUH_21_JUN_84_097f
                            (uVar6,uVar8,uVar9,*(undefined2 *)0x15a,(int)*(undefined4 *)0x92,
                             (int)((ulong)*(undefined4 *)0x92 >> 0x10),param_3,param_2,(int)param_4,
                             param_4._2_2_);
          *(uint *)0xa2 = uVar6;
          if ((int)uVar6 < 0) {
            return uVar6;
          }
          bVar1 = *(byte *)((int)*(undefined4 *)0x9a + 9);
          uVar6 = (uint)bVar1;
          bVar11 = bVar1 == 0;
LAB_00e4_0a25:
          if (!bVar11) {
            uVar2 = *(undefined1 *)0x15a;
            *(undefined1 *)0x15b = uVar2;
            uVar6 = MBACCS_21_JUN_84_0808
                              (0x92,uVar5,0x15a,uVar5,CONCAT11(uVar7,uVar2),uVar6,
                               (int)*(undefined4 *)0x96,(int)((ulong)*(undefined4 *)0x96 >> 0x10));
            *(uint *)0xa2 = uVar6;
            if ((int)uVar6 < 0) {
              return uVar6;
            }
            uVar6 = MBAMUH_21_JUN_84_097f
                              (*(undefined2 *)0x15b,uVar8,uVar9,*(undefined2 *)0x15a,
                               (int)*(undefined4 *)0x92,(int)((ulong)*(undefined4 *)0x92 >> 0x10),
                               param_3,param_2,(int)param_4,param_4._2_2_);
            *(uint *)0xa2 = uVar6;
            if ((int)uVar6 < 0) {
              return uVar6;
            }
          }
          return 2;
        }
      }
    }
  }
  return uVar6;
}


// ---- MBASRV_17_APR_84_0a81 @ 00e4:0a81

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int __stdcall16far
MBASRV_17_APR_84_0a81(byte *param_1,byte param_2,undefined2 param_3,byte param_4,undefined4 param_5)

{
  byte *pbVar1;
  byte *pbVar2;
  undefined2 uVar3;
  int iVar4;
  uint uVar5;
  byte *pbVar6;
  byte *pbVar7;
  
  uVar3 = _UNK_00e4_0000;
  if (param_5._2_2_ == 0 && (int)param_5 == 0) {
    iVar4 = 0x105;
  }
  else if (*(int *)((int)param_5 + 4) == 0) {
    iVar4 = 0x10a;
  }
  else if ((param_4 & 4) == 0) {
    if ((param_2 == 0) || (param_1._2_2_ != 0 || (byte *)param_1 != (byte *)0x0)) {
      if (param_2 == 0) {
        *(undefined2 *)0xa4 = 0;
        *(undefined2 *)0xa6 = 0;
      }
      else {
        uVar5 = SYSL_0087(0,param_2 + 1,0,0xa4,_UNK_00e4_0000);
        if (0x7fff < uVar5) {
          return -0x22a;
        }
        pbVar2 = (byte *)*(undefined4 *)0xa4;
        pbVar6 = (byte *)pbVar2;
        *pbVar2 = param_2;
        pbVar7 = (byte *)param_1;
        for (uVar5 = (uint)param_2; pbVar6 = pbVar6 + 1, uVar5 != 0; uVar5 = uVar5 - 1) {
          pbVar1 = pbVar7;
          pbVar7 = pbVar7 + 1;
          *pbVar6 = *pbVar1;
        }
      }
      iVar4 = MBADYN_04_NOV_83_00a1
                        (0xaa,uVar3,param_4 | 2,(int)*(undefined4 *)0xa4,
                         (int)((ulong)*(undefined4 *)0xa4 >> 0x10),param_3,
                         (int)*(undefined4 *)((int)param_5 + 0x24),
                         (int)((ulong)*(undefined4 *)((int)param_5 + 0x24) >> 0x10));
      *(int *)0xae = iVar4;
      if (-1 < iVar4) {
        if ((((param_4 & 2) == 0) || (param_1._2_2_ == 0 && (byte *)param_1 == (byte *)0x0)) ||
           (uVar5 = SYSL_0090((byte *)param_1,param_1._2_2_), uVar5 < 0x8000)) {
          iVar4 = 2;
        }
        else {
          iVar4 = -0x22d;
        }
      }
    }
    else {
      iVar4 = -0x232;
    }
  }
  else {
    iVar4 = -0x22c;
  }
  return iVar4;
}


// ---- FUN_00e4_0b6c @ 00e4:0b6c

uint FUN_00e4_0b6c(undefined4 param_1,undefined2 param_2,undefined4 param_3,undefined4 param_4)

{
  undefined4 uVar1;
  undefined2 *puVar2;
  uint uVar3;
  int iVar4;
  undefined2 *puVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  
  uVar6 = (undefined2)((ulong)param_4 >> 0x10);
  iVar4 = (int)param_4;
  uVar1 = *(undefined4 *)(iVar4 + 0x2c);
  *(undefined2 *)0xb4 = (int)uVar1;
  *(undefined2 *)0xb6 = (int)((ulong)uVar1 >> 0x10);
  uVar1 = *(undefined4 *)(iVar4 + 0x28);
  *(undefined2 *)0xb0 = (int)uVar1;
  *(undefined2 *)0xb2 = (int)((ulong)uVar1 >> 0x10);
  if ((param_3._2_2_ != 0 || (int)param_3 != 0) && ((char)param_2 != '\0')) {
    if (param_1._2_2_ != 0 || (int)param_1 != 0) goto LAB_00e4_0bab;
  }
  if (*(char *)*(undefined4 *)0xb4 == '\0') {
    return 2;
  }
LAB_00e4_0bab:
  puVar2 = (undefined2 *)*(undefined4 *)0xb0;
  uVar3 = MBACCS_21_JUN_84_011b
                    (0xbc,unaff_DS,0x15d,unaff_DS,0xb8,unaff_DS,((undefined2 *)puVar2)[1],*puVar2,
                     iVar4,uVar6);
  *(uint *)0xc0 = uVar3;
  do {
    if ((int)uVar3 < 0) {
      return uVar3;
    }
    uVar6 = (undefined2)((ulong)*(undefined4 *)0xb0 >> 0x10);
    iVar4 = (int)*(undefined4 *)0xb0;
    uVar3 = MBAMUH_21_JUN_84_07fb
                      ((int)param_1,(int)((ulong)param_1 >> 0x10),param_2,(int)param_3,
                       (int)((ulong)param_3 >> 0x10),*(undefined2 *)(iVar4 + 6),
                       *(undefined2 *)(iVar4 + 4),(int)param_4,(int)((ulong)param_4 >> 0x10));
    *(uint *)0xc0 = uVar3;
  } while ((int)uVar3 < 0);
  puVar2 = (undefined2 *)*(undefined4 *)0xb0;
  uVar7 = (undefined2)((ulong)puVar2 >> 0x10);
  puVar5 = (undefined2 *)puVar2;
  *(undefined1 *)((int)puVar5 + 0xf) = 0;
  *(undefined1 *)(puVar5 + 4) = 0;
  *puVar2 = puVar5[2];
  uVar6 = puVar5[3];
  puVar5[1] = uVar6;
  if (*(char *)((int)puVar5 + 9) == '\0') {
    return 2;
  }
  *(undefined1 *)0x15c = (char)param_2;
  uVar3 = MBACCS_21_JUN_84_0808
                    (&param_1,unaff_SS,&param_2,unaff_SS,
                     CONCAT11((char)((uint)uVar6 >> 8),(char)param_2),
                     *(undefined2 *)((int)*(undefined4 *)0xb0 + 9),(int)param_3,
                     (int)((ulong)param_3 >> 0x10));
  *(uint *)0xc0 = uVar3;
  if ((int)uVar3 < 0) {
    return uVar3;
  }
  uVar3 = FUN_00e4_058d(uVar3 & 0xff00,*(undefined2 *)((int)*(undefined4 *)0xb0 + 9),(int)param_1,
                        (int)((ulong)param_1 >> 0x10),param_2,*(undefined2 *)0x15c,(int)param_3,
                        (int)((ulong)param_3 >> 0x10),(int)param_4,(int)((ulong)param_4 >> 0x10));
  *(uint *)0xc0 = uVar3;
  if (-1 < (int)uVar3) {
    return *(uint *)0xc0;
  }
  return uVar3;
}


// ---- FUN_00e4_0c89 @ 00e4:0c89

int FUN_00e4_0c89(undefined2 param_1,undefined4 param_2,undefined2 param_3,undefined4 param_4)

{
  undefined4 *puVar1;
  undefined4 uVar2;
  undefined2 *puVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_DS;
  
  uVar5 = (undefined2)((ulong)param_4 >> 0x10);
  puVar1 = (undefined4 *)*(undefined4 *)((int)param_4 + 0x20);
  *(undefined2 *)0xc6 = (undefined4 *)puVar1;
  *(undefined2 *)0xc8 = (int)((ulong)puVar1 >> 0x10);
  uVar2 = *puVar1;
  *(undefined2 *)0xc2 = (int)uVar2;
  *(undefined2 *)0xc4 = (int)((ulong)uVar2 >> 0x10);
  *(undefined2 *)0xca = 0;
  do {
    if (*(uint *)((int)*(undefined4 *)0xc6 + 0xc) <= *(uint *)0xca) {
      return 2;
    }
    uVar6 = (undefined2)((ulong)*(undefined4 *)0xc6 >> 0x10);
    iVar4 = (int)*(undefined4 *)0xc6;
    UTARI2_0002(*(undefined2 *)(iVar4 + 0xe),(int)*(undefined4 *)0xc2,
                (int)((ulong)*(undefined4 *)0xc2 >> 0x10));
    *(int *)0xc2 = iVar4;
    *(undefined2 *)0xc4 = uVar6;
    if (*(char *)(iVar4 + 2) == -1) {
      puVar3 = (undefined2 *)*(undefined4 *)0xc2;
      uVar2 = *(undefined4 *)((int)*(undefined4 *)0xc2 + 3);
      iVar4 = MBAMUH_21_JUN_84_097f
                        (param_1,(int)uVar2,(int)((ulong)uVar2 >> 0x10),param_3,(int)param_2,
                         (int)((ulong)param_2 >> 0x10),
                         *(undefined2 *)((int)(undefined2 *)puVar3 + 1),*puVar3,(int)param_4,uVar5);
      *(int *)0xcc = iVar4;
      if (iVar4 < 0) {
        return iVar4;
      }
    }
    *(int *)0xca = *(int *)0xca + 1;
  } while( true );
}


// ---- FUN_00e4_0d1a @ 00e4:0d1a

uint FUN_00e4_0d1a(undefined4 param_1)

{
  char cVar1;
  undefined4 uVar2;
  int *piVar3;
  byte bVar5;
  uint uVar4;
  int iVar6;
  int iVar7;
  int *piVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 unaff_DS;
  
  uVar9 = (undefined2)((ulong)param_1 >> 0x10);
  iVar6 = (int)param_1;
  uVar2 = *(undefined4 *)(iVar6 + 0x18);
  *(undefined2 *)0xce = (int)uVar2;
  *(undefined2 *)0xd0 = (int)((ulong)uVar2 >> 0x10);
  uVar2 = *(undefined4 *)(iVar6 + 0x28);
  *(undefined2 *)0xe2 = (int)uVar2;
  *(undefined2 *)0xe4 = (int)((ulong)uVar2 >> 0x10);
  uVar2 = *(undefined4 *)(iVar6 + 0x2c);
  *(undefined2 *)0xd2 = (int)uVar2;
  *(undefined2 *)0xd4 = (int)((ulong)uVar2 >> 0x10);
  if ((*(int *)(iVar6 + 4) == 0) || (*(char *)((int)*(undefined4 *)0xd2 + 3) != -1))
  goto LAB_00e4_0ef5;
  uVar10 = (undefined2)((ulong)*(undefined4 *)0xe2 >> 0x10);
  iVar7 = (int)*(undefined4 *)0xe2;
  uVar4 = MBACCS_21_JUN_84_011b
                    (0xde,unaff_DS,0x160,unaff_DS,0xda,unaff_DS,*(undefined2 *)(iVar7 + 6),
                     *(undefined2 *)(iVar7 + 4),iVar6,uVar9);
  *(uint *)0xe6 = uVar4;
  if ((int)uVar4 < 0) {
LAB_00e4_0ded:
    if ((int)uVar4 < 0) {
LAB_00e4_0e1b:
      if ((int)uVar4 < 0) goto LAB_00e4_0e81;
      uVar4 = FUN_00e4_0c89(*(undefined2 *)0x160,(int)*(undefined4 *)0xde,
                            (int)((ulong)*(undefined4 *)0xde >> 0x10),*(undefined2 *)0x15f,iVar6,
                            uVar9);
LAB_00e4_0ed3:
      *(uint *)0xe6 = uVar4;
      if ((int)uVar4 < 0) {
        return uVar4;
      }
    }
    else {
      cVar1 = *(char *)((int)*(undefined4 *)0xe2 + 9);
      if (cVar1 != '\0') {
        uVar4 = MBACCS_21_JUN_84_0808
                          (0xde,unaff_DS,0x15f,unaff_DS,*(undefined2 *)0x160,cVar1,
                           (int)*(undefined4 *)0xda,(int)((ulong)*(undefined4 *)0xda >> 0x10));
        *(uint *)0xe6 = uVar4;
        goto LAB_00e4_0e1b;
      }
    }
LAB_00e4_0edb:
    uVar4 = *(uint *)0xe6;
  }
  else {
    piVar3 = (int *)*(undefined4 *)0xe2;
    uVar10 = (undefined2)((ulong)piVar3 >> 0x10);
    piVar8 = (int *)piVar3;
    if ((piVar8[2] == *piVar3) && (piVar8[3] == piVar8[1])) {
      uVar11 = (undefined2)((ulong)*(undefined4 *)0xe2 >> 0x10);
      iVar7 = (int)*(undefined4 *)0xe2;
      bVar5 = (byte)((uint)piVar8[3] >> 8);
      if (*(char *)(iVar7 + 9) == *(char *)(iVar7 + 8)) {
        uVar4 = FUN_00e4_0c89((uint)bVar5 << 8,(int)*(undefined4 *)0xde,
                              (int)((ulong)*(undefined4 *)0xde >> 0x10),*(undefined2 *)0x160,iVar6,
                              uVar9);
        *(uint *)0xe6 = uVar4;
        goto LAB_00e4_0ded;
      }
      if (*(char *)((int)*(undefined4 *)0xe2 + 9) == '\0') {
        uVar10 = FUN_00e4_058d((uint)bVar5 << 8,(uint)bVar5 << 8,(int)*(undefined4 *)0xde,
                               (int)((ulong)*(undefined4 *)0xde >> 0x10),*(undefined2 *)0x15f,
                               *(undefined2 *)0x160,(int)*(undefined4 *)0xda,
                               (int)((ulong)*(undefined4 *)0xda >> 0x10),iVar6,uVar9);
        *(undefined2 *)0xe6 = uVar10;
        goto LAB_00e4_0edb;
      }
      uVar4 = FUN_00e4_0c89((uint)bVar5 << 8,(int)*(undefined4 *)0xde,
                            (int)((ulong)*(undefined4 *)0xde >> 0x10),*(undefined2 *)0x160,iVar6,
                            uVar9);
      *(uint *)0xe6 = uVar4;
LAB_00e4_0e81:
      if (-1 < (int)uVar4) {
        uVar4 = MBACCS_21_JUN_84_0808
                          (0xde,unaff_DS,0x15f,unaff_DS,*(undefined2 *)0x160,
                           *(undefined2 *)((int)*(undefined4 *)0xe2 + 9),(int)*(undefined4 *)0xda,
                           (int)((ulong)*(undefined4 *)0xda >> 0x10));
        *(uint *)0xe6 = uVar4;
      }
      if ((int)uVar4 < 0) {
        return uVar4;
      }
      uVar4 = FUN_00e4_058d(uVar4 & 0xff00,*(undefined2 *)((int)*(undefined4 *)0xe2 + 9),
                            (int)*(undefined4 *)0xde,(int)((ulong)*(undefined4 *)0xde >> 0x10),
                            *(undefined2 *)0x15f,*(undefined2 *)0x160,(int)*(undefined4 *)0xda,
                            (int)((ulong)*(undefined4 *)0xda >> 0x10),iVar6,uVar9);
      goto LAB_00e4_0ed3;
    }
    uVar4 = FUN_00e4_0b6c((int)*(undefined4 *)0xde,(int)((ulong)*(undefined4 *)0xde >> 0x10),
                          *(undefined2 *)0x160,(int)*(undefined4 *)0xda,
                          (int)((ulong)*(undefined4 *)0xda >> 0x10),iVar6,uVar9);
    *(uint *)0xe6 = uVar4;
  }
  if ((int)uVar4 < 0) {
    return uVar4;
  }
  uVar4 = MBADYN_04_NOV_83_0413(iVar6,uVar9);
  *(uint *)0xe6 = uVar4;
  if ((int)uVar4 < 0) {
    return uVar4;
  }
LAB_00e4_0ef5:
  uVar4 = MENUL_003f(0xff,(int)*(undefined4 *)*(undefined4 *)0xce,
                     (int)((ulong)*(undefined4 *)*(undefined4 *)0xce >> 0x10));
  if (uVar4 < 0x8000) {
    *(undefined1 *)((int)*(undefined4 *)0xe2 + 0xe) = 0xff;
    uVar4 = 2;
  }
  else {
    uVar4 = 0xfddb;
  }
  return uVar4;
}


// ---- FUN_00e4_0f20 @ 00e4:0f20

undefined2 FUN_00e4_0f20(undefined4 param_1)

{
  undefined4 uVar1;
  uint uVar2;
  undefined2 uVar3;
  undefined2 unaff_DS;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  uVar1 = *(undefined4 *)((int)param_1 + 0x18);
  *(undefined2 *)0xe8 = (int)uVar1;
  *(undefined2 *)0xea = (int)((ulong)uVar1 >> 0x10);
  uVar1 = *(undefined4 *)((int)param_1 + 0x28);
  *(undefined2 *)0xec = (int)uVar1;
  *(undefined2 *)0xee = (int)((ulong)uVar1 >> 0x10);
  uVar2 = MENUL_003f((uint)(byte)((ulong)uVar1 >> 8) << 8,(int)*(undefined4 *)*(undefined4 *)0xe8,
                     (int)((ulong)*(undefined4 *)*(undefined4 *)0xe8 >> 0x10));
  if (uVar2 < 0x8000) {
    *(undefined1 *)((int)*(undefined4 *)0xec + 0xe) = 0;
    uVar3 = 2;
  }
  else {
    uVar3 = 0xfdda;
  }
  return uVar3;
}


// ---- MBASRV_17_APR_84_0f6a @ 00e4:0f6a

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int __stdcall16far MBASRV_17_APR_84_0f6a(char param_1,undefined4 param_2)

{
  undefined4 uVar1;
  undefined2 uVar2;
  int iVar3;
  undefined2 uVar4;
  
  uVar2 = _UNK_00e4_0000;
  if (param_2._2_2_ == 0 && (int)param_2 == 0) {
    return 0x105;
  }
  uVar1 = *(undefined4 *)((int)param_2 + 0x28);
  *(undefined2 *)0xf2 = (int)uVar1;
  *(undefined2 *)0xf4 = (int)((ulong)uVar1 >> 0x10);
  uVar4 = (undefined2)((ulong)*(undefined4 *)((int)param_2 + 0x2c) >> 0x10);
  iVar3 = (int)*(undefined4 *)((int)param_2 + 0x2c);
  *(int *)0xf6 = iVar3;
  *(undefined2 *)0xf8 = uVar4;
  if (*(char *)(iVar3 + 3) == '\0') {
    iVar3 = MBASRV_17_APR_84_1016
                      ((int)*(undefined4 *)0xf2 + 0xe,(int)((ulong)*(undefined4 *)0xf2 >> 0x10),
                       (int)param_2,param_2._2_2_);
    *(int *)0xfa = iVar3;
    if (iVar3 < 0) {
      return iVar3;
    }
  }
  if (param_1 == '\0') {
    if (*(char *)((int)*(undefined4 *)0xf2 + 0xe) != -1) {
LAB_00e4_0fe9:
      iVar3 = FUN_00e4_0d1a((int)param_2,param_2._2_2_);
      return iVar3;
    }
  }
  else {
    if (param_1 == '\x02') {
      if (*(char *)((int)*(undefined4 *)0xf2 + 0xe) == -1) {
        return 2;
      }
      goto LAB_00e4_0fe9;
    }
    if ((param_1 != '\x01') || (*(char *)((int)*(undefined4 *)0xf2 + 0xe) == '\0')) {
      return 2;
    }
  }
  iVar3 = FUN_00e4_0f20((int)param_2,param_2._2_2_);
  return iVar3;
}


// ---- MBASRV_17_APR_84_1016 @ 00e4:1016

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far MBASRV_17_APR_84_1016(undefined1 *param_1,undefined4 param_2)

{
  undefined4 uVar1;
  undefined2 uVar2;
  uint uVar3;
  int iVar4;
  undefined2 uVar5;
  
  uVar2 = _UNK_00e4_0000;
  *param_1 = 0;
  if (param_2._2_2_ == 0 && (int)param_2 == 0) {
    uVar2 = 0x105;
  }
  else if (param_1._2_2_ == 0 && (undefined1 *)param_1 == (undefined1 *)0x0) {
    uVar2 = 0xfddc;
  }
  else {
    uVar5 = (undefined2)((ulong)*(undefined4 *)((int)param_2 + 0x18) >> 0x10);
    iVar4 = (int)*(undefined4 *)((int)param_2 + 0x18);
    *(int *)0xfc = iVar4;
    *(undefined2 *)0xfe = uVar5;
    uVar1 = *(undefined4 *)(iVar4 + 4);
    uVar5 = (undefined2)((ulong)uVar1 >> 0x10);
    iVar4 = (int)uVar1;
    *(int *)0x100 = iVar4;
    *(undefined2 *)0x102 = uVar5;
    if (*(char *)(iVar4 + 8) != '\0') {
      uVar3 = MENUL_0036(0x161,uVar2,(int)*(undefined4 *)*(undefined4 *)0xfc,
                         (int)((ulong)*(undefined4 *)*(undefined4 *)0xfc >> 0x10));
      *(uint *)0x104 = uVar3;
      if (0x7fff < uVar3) {
        return 0xfddd;
      }
      if (*(char *)0x161 == -1) {
        *param_1 = *(undefined1 *)0x162;
      }
    }
    uVar2 = 2;
  }
  return uVar2;
}


// ---- MBASRV_17_APR_84_109a @ 00e4:109a

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

uint __stdcall16far
MBASRV_17_APR_84_109a
          (undefined2 param_1,undefined2 param_2,undefined4 param_3,byte param_4,char param_5,
          undefined4 param_6)

{
  char cVar1;
  undefined4 uVar2;
  int *piVar3;
  undefined2 *puVar4;
  undefined2 uVar5;
  undefined1 uVar6;
  uint uVar7;
  int *piVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  bool bVar13;
  bool bVar14;
  bool bVar15;
  
  uVar5 = _UNK_00e4_0000;
  if (param_6._2_2_ == 0 && (int)param_6 == 0) {
    uVar7 = 0x105;
  }
  else if (*(int *)((int)param_6 + 4) == 0) {
    uVar7 = 0x10a;
  }
  else {
    uVar2 = *(undefined4 *)((int)param_6 + 0x28);
    *(undefined2 *)0x112 = (int)uVar2;
    *(undefined2 *)0x114 = (int)((ulong)uVar2 >> 0x10);
    uVar2 = *(undefined4 *)((int)param_6 + 0x2c);
    *(undefined2 *)0x116 = (int)uVar2;
    *(undefined2 *)0x118 = (int)((ulong)uVar2 >> 0x10);
    uVar6 = 2;
    if (((param_5 == '\x02') || (uVar6 = 1, param_5 == '\x01')) || (uVar6 = 3, param_5 == '\x03')) {
      *(undefined1 *)0x16f = uVar6;
    }
    else {
      if (param_5 != '\0') {
        return 0x104;
      }
      *(undefined1 *)0x16f = 0;
    }
    piVar3 = (int *)*(undefined4 *)0x112;
    uVar10 = (undefined2)((ulong)piVar3 >> 0x10);
    piVar8 = (int *)piVar3;
    if (((*piVar3 == piVar8[2]) && (piVar8[1] == piVar8[3])) &&
       ((*(char *)((int)*(undefined4 *)0x116 + 3) != -1 ||
        (*(char *)((int)*(undefined4 *)0x112 + 0xe) != '\0')))) {
      puVar4 = (undefined2 *)*(undefined4 *)0x112;
      uVar7 = MBACCS_21_JUN_84_011b
                        (0x10a,uVar5,0x16d,uVar5,0x106,uVar5,((undefined2 *)puVar4)[1],*puVar4,
                         (int)param_6,param_6._2_2_);
      *(uint *)0x11a = uVar7;
      bVar15 = SBORROW2(uVar7,-1);
      bVar14 = (int)(uVar7 + 1) < 0;
      bVar13 = uVar7 == 0xffff;
LAB_00e4_1160:
      if (!bVar13 && bVar15 == bVar14) {
        cVar1 = *(char *)0x16d;
        *(char *)0x16c = cVar1;
        if ((*(int *)0x108 != 0 || *(int *)0x106 != 0) && (cVar1 != '\0')) {
          uVar7 = *(uint *)0x10c | *(uint *)0x10a;
          bVar13 = uVar7 == 0;
LAB_00e4_117d:
          if (!bVar13) {
            uVar10 = (undefined2)param_3;
            uVar11 = (undefined2)((ulong)param_3 >> 0x10);
            if (param_4 == 0xff) {
              *(undefined1 *)0x16e = 0;
              goto LAB_00e4_118d;
            }
            if (param_4 < *(byte *)0x16d) {
              uVar7 = MBAMUH_21_JUN_84_01b5
                                (0x10e,uVar5,(int)*(undefined4 *)0x10a + (uint)param_4 * 4,
                                 (int)((ulong)*(undefined4 *)0x10a >> 0x10),(int)param_6,
                                 param_6._2_2_);
              *(uint *)0x11a = uVar7;
              if (-1 < (int)uVar7) {
                uVar12 = (undefined2)((ulong)*(undefined4 *)0x10e >> 0x10);
                uVar9 = (undefined2)*(undefined4 *)0x10e;
                goto LAB_00e4_133d;
              }
              while( true ) {
                if ((int)uVar7 < 0) goto LAB_00e4_11e6;
                uVar7 = MBAMUH_21_JUN_84_0c95
                                  (param_1,param_2,uVar10,uVar11,*(undefined2 *)0x16f,
                                   *(char *)0x16c + *(char *)0x16e,(int)*(undefined4 *)0x10e,
                                   (int)((ulong)*(undefined4 *)0x10e >> 0x10),(int)param_6,
                                   param_6._2_2_);
                *(uint *)0x11a = uVar7;
                if ((int)uVar7 < 0) {
                  while( true ) {
                    bVar15 = SBORROW2(uVar7,-1);
                    bVar14 = (int)(uVar7 + 1) < 0;
                    bVar13 = uVar7 == 0xffff;
                    if (-1 < (int)uVar7) break;
                    while( true ) {
                      do {
                        if (bVar13 || bVar15 != bVar14) goto LAB_00e4_1160;
                        uVar7 = MBAMUH_21_JUN_84_0c95
                                          (param_1,param_2,uVar10,uVar11,*(undefined2 *)0x16f,
                                           *(undefined2 *)0x16e,(int)*(undefined4 *)0x10e,
                                           (int)((ulong)*(undefined4 *)0x10e >> 0x10),(int)param_6,
                                           param_6._2_2_);
                        *(uint *)0x11a = uVar7;
LAB_00e4_11e6:
                        bVar13 = uVar7 == 0xffff;
                        bVar15 = SBORROW2(uVar7,-1);
                        bVar14 = (int)(uVar7 + 1) < 0;
                      } while ((int)uVar7 < 0);
                      *(char *)0x16e = *(char *)0x16e + '\x01';
LAB_00e4_118d:
                      if (*(byte *)0x16d <= *(byte *)0x16e) break;
                      uVar7 = MBAMUH_21_JUN_84_01b5
                                        (0x10e,uVar5,
                                         (int)*(undefined4 *)0x10a + (uint)*(byte *)0x16e * 4,
                                         (int)((ulong)*(undefined4 *)0x10a >> 0x10),(int)param_6,
                                         param_6._2_2_);
                      *(uint *)0x11a = uVar7;
                      bVar15 = SBORROW2(uVar7,-1);
                      bVar14 = (int)(uVar7 + 1) < 0;
                      bVar13 = uVar7 == 0xffff;
                    }
                    cVar1 = *(char *)((int)*(undefined4 *)0x112 + 8);
                    uVar7 = CONCAT11((char)(uVar7 >> 8),cVar1);
                    bVar13 = true;
                    if (cVar1 == '\0') goto LAB_00e4_117d;
                    uVar7 = MBACCS_21_JUN_84_0808
                                      (0x10a,uVar5,0x16d,uVar5,*(undefined2 *)0x16c,uVar7,
                                       (int)*(undefined4 *)0x106,
                                       (int)((ulong)*(undefined4 *)0x106 >> 0x10));
                    *(uint *)0x11a = uVar7;
                  }
                  *(undefined1 *)0x16e = 0;
                }
                else {
                  *(char *)0x16e = *(char *)0x16e + '\x01';
                }
                if (*(byte *)0x16d <= *(byte *)0x16e) break;
                uVar7 = MBAMUH_21_JUN_84_01b5
                                  (0x10e,uVar5,(int)*(undefined4 *)0x10a + (uint)*(byte *)0x16e * 4,
                                   (int)((ulong)*(undefined4 *)0x10a >> 0x10),(int)param_6,
                                   param_6._2_2_);
                *(uint *)0x11a = uVar7;
              }
            }
            else {
              cVar1 = *(char *)((int)*(undefined4 *)0x112 + 8);
              if (cVar1 != '\0') {
                uVar7 = MBACCS_21_JUN_84_0808
                                  (0x10a,uVar5,0x16d,uVar5,*(undefined2 *)0x16c,
                                   CONCAT11((char)(uVar7 >> 8),cVar1),(int)*(undefined4 *)0x106,
                                   (int)((ulong)*(undefined4 *)0x106 >> 0x10));
                *(uint *)0x11a = uVar7;
                if ((int)uVar7 < 0) {
                  return uVar7;
                }
                if (param_4 < *(byte *)0x16d) {
                  uVar7 = MBAMUH_21_JUN_84_01b5
                                    (0x10e,uVar5,(int)*(undefined4 *)0x10a + (uint)param_4 * 4,
                                     (int)((ulong)*(undefined4 *)0x10a >> 0x10),(int)param_6,
                                     param_6._2_2_);
                  *(uint *)0x11a = uVar7;
                  if ((int)uVar7 < 0) {
                    return uVar7;
                  }
                  uVar12 = (undefined2)((ulong)*(undefined4 *)0x10e >> 0x10);
                  uVar9 = (undefined2)*(undefined4 *)0x10e;
                  param_4 = param_4 + *(char *)0x16c;
LAB_00e4_133d:
                  uVar7 = MBAMUH_21_JUN_84_0c95
                                    (param_1,param_2,uVar10,uVar11,*(undefined2 *)0x16f,param_4,
                                     uVar9,uVar12,(int)param_6,param_6._2_2_);
                  *(uint *)0x11a = uVar7;
                  if ((int)uVar7 < 0) {
                    return uVar7;
                  }
                }
              }
            }
          }
        }
        goto LAB_00e4_1359;
      }
    }
    else {
LAB_00e4_1359:
      uVar7 = 2;
    }
  }
  return uVar7;
}


// ---- MBASRV_17_APR_84_1361 @ 00e4:1361

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far
MBASRV_17_APR_84_1361
          (undefined2 param_1,undefined1 *param_2,byte param_3,char param_4,undefined4 param_5)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined4 uVar3;
  undefined1 *puVar4;
  undefined2 uVar5;
  uint uVar6;
  int iVar7;
  undefined1 *puVar8;
  undefined1 *puVar9;
  undefined2 uVar10;
  int iVar11;
  
  uVar5 = _UNK_00e4_0000;
  if (param_5._2_2_ == 0 && (int)param_5 == 0) {
    uVar5 = 0x105;
  }
  else if ((((param_4 == '\x01') || (param_4 == '\x02')) || (param_4 == '\x03')) ||
          (param_4 == '\0')) {
    uVar10 = (undefined2)((ulong)*(undefined4 *)((int)param_5 + 0x18) >> 0x10);
    iVar7 = (int)*(undefined4 *)((int)param_5 + 0x18);
    *(int *)0x11c = iVar7;
    *(undefined2 *)0x11e = uVar10;
    uVar3 = *(undefined4 *)(iVar7 + 10);
    iVar11 = (int)((ulong)uVar3 >> 0x10);
    iVar7 = (int)uVar3;
    if (iVar11 != 0 || iVar7 != 0) {
      uVar6 = SYSL_0090(iVar7,iVar11);
      *(uint *)0x120 = uVar6;
      if (0x7fff < uVar6) {
        return 0xfde3;
      }
    }
    uVar10 = (undefined2)((ulong)*(undefined4 *)0x11c >> 0x10);
    iVar7 = (int)*(undefined4 *)0x11c;
    *(undefined1 *)(iVar7 + 0xe) = 0;
    *(undefined1 *)(iVar7 + 9) = 0;
    *(undefined2 *)(iVar7 + 10) = 0;
    *(undefined2 *)(iVar7 + 0xc) = 0;
    if (param_4 != '\0') {
      *(char *)(iVar7 + 0xe) = param_4;
      *(byte *)(iVar7 + 9) = param_3;
      if (param_3 != 0) {
        uVar6 = SYSL_0087(0,param_3,0,iVar7 + 10,uVar10);
        *(uint *)0x120 = uVar6;
        if (0x7fff < uVar6) {
          return 0xfde2;
        }
        puVar4 = (undefined1 *)*(undefined4 *)((int)*(undefined4 *)0x11c + 10);
        puVar9 = (undefined1 *)puVar4;
        puVar8 = (undefined1 *)param_2;
        for (uVar6 = (uint)param_3; uVar6 != 0; uVar6 = uVar6 - 1) {
          puVar2 = puVar9;
          puVar9 = puVar9 + 1;
          puVar1 = puVar8;
          puVar8 = puVar8 + 1;
          *puVar2 = *puVar1;
        }
      }
    }
    uVar5 = 2;
  }
  else {
    uVar5 = 0x104;
  }
  return uVar5;
}


// ---- MBASRV_17_APR_84_1432 @ 00e4:1432

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int __stdcall16far MBASRV_17_APR_84_1432(char param_1,uint param_2,undefined4 param_3)

{
  undefined4 uVar1;
  int *piVar2;
  undefined2 uVar3;
  int iVar4;
  int *piVar5;
  undefined2 uVar6;
  
  uVar3 = _UNK_00e4_0000;
  if (param_3._2_2_ == 0 && (int)param_3 == 0) {
    return 0x105;
  }
  if (param_2 < 9) {
    uVar1 = *(undefined4 *)((int)param_3 + 0x28);
    *(undefined2 *)0x12a = (int)uVar1;
    *(undefined2 *)0x12c = (int)((ulong)uVar1 >> 0x10);
    uVar1 = *(undefined4 *)((int)param_3 + 0x2c);
    *(undefined2 *)0x12e = (int)uVar1;
    *(undefined2 *)0x130 = (int)((ulong)uVar1 >> 0x10);
    uVar6 = (undefined2)((ulong)*(undefined4 *)((int)param_3 + 0x18) >> 0x10);
    iVar4 = (int)*(undefined4 *)((int)param_3 + 0x18);
    *(int *)0x122 = iVar4;
    *(undefined2 *)0x124 = uVar6;
    uVar1 = *(undefined4 *)(iVar4 + 4);
    *(undefined2 *)0x126 = (int)uVar1;
    *(undefined2 *)0x128 = (int)((ulong)uVar1 >> 0x10);
    *(undefined2 *)0x132 = 2;
                    /* WARNING: Switch is manually overridden */
    switch(param_2) {
    case 0:
      *(char *)((int)*(undefined4 *)0x12e + 2) = param_1;
      break;
    case 1:
      uVar6 = (undefined2)((ulong)*(undefined4 *)0x12a >> 0x10);
      iVar4 = (int)*(undefined4 *)0x12a;
      if (((*(char *)(iVar4 + 0xc) != param_1) && (*(char *)(iVar4 + 0xc) = param_1, param_1 == -1))
         && (*(int *)((int)param_3 + 4) != 0)) {
        piVar2 = (int *)*(undefined4 *)0x12a;
        uVar6 = (undefined2)((ulong)piVar2 >> 0x10);
        piVar5 = (int *)piVar2;
        if (((piVar5[2] != *piVar2) || (piVar5[3] != piVar5[1])) ||
           ((*(char *)((int)piVar5 + 9) != (char)piVar5[4] && (*(char *)((int)piVar5 + 9) != '\0')))
           ) {
          uVar6 = FUN_00e4_00b2((int)*(undefined4 *)0x12a + 4,
                                (int)((ulong)*(undefined4 *)0x12a >> 0x10),(int)param_3,
                                param_3._2_2_);
          *(undefined2 *)0x132 = uVar6;
        }
      }
      break;
    case 2:
      *(char *)((int)*(undefined4 *)0x12e + 5) = param_1;
      break;
    case 3:
      *(char *)((int)*(undefined4 *)0x12e + 6) = param_1;
      break;
    case 4:
      goto switchD_00e4_1493_caseD_4;
    case 5:
      *(char *)((int)*(undefined4 *)0x12e + 4) = param_1;
      break;
    case 6:
      iVar4 = MBASRV_17_APR_84_1016(0x170,uVar3,(int)param_3,param_3._2_2_);
      *(int *)0x132 = iVar4;
      if (iVar4 < 0) {
        return iVar4;
      }
      *(char *)((int)*(undefined4 *)0x12e + 3) = param_1;
      *(undefined1 *)((int)*(undefined4 *)0x12a + 0xe) = *(undefined1 *)0x170;
      break;
    case 7:
      *(char *)((int)*(undefined4 *)0x126 + 7) = param_1;
      break;
    case 8:
      *(char *)((int)*(undefined4 *)0x122 + 0xf) = param_1;
    }
    iVar4 = *(int *)0x132;
  }
  else {
switchD_00e4_1493_caseD_4:
    iVar4 = -0x21f;
  }
  return iVar4;
}


// ---- MBASRV_17_APR_84_158c @ 00e4:158c

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far MBASRV_17_APR_84_158c(undefined1 *param_1,uint param_2,undefined4 param_3)

{
  undefined4 uVar1;
  undefined2 uVar2;
  undefined1 uVar3;
  int iVar4;
  undefined2 uVar5;
  
  uVar2 = _UNK_00e4_0000;
  if (param_3._2_2_ == 0 && (int)param_3 == 0) {
    return 0x105;
  }
  if (8 < param_2) {
    return 0xfde1;
  }
  uVar1 = *(undefined4 *)((int)param_3 + 0x28);
  *(undefined2 *)0x13c = (int)uVar1;
  *(undefined2 *)0x13e = (int)((ulong)uVar1 >> 0x10);
  uVar1 = *(undefined4 *)((int)param_3 + 0x2c);
  *(undefined2 *)0x140 = (int)uVar1;
  *(undefined2 *)0x142 = (int)((ulong)uVar1 >> 0x10);
  uVar5 = (undefined2)((ulong)*(undefined4 *)((int)param_3 + 0x18) >> 0x10);
  iVar4 = (int)*(undefined4 *)((int)param_3 + 0x18);
  *(int *)0x134 = iVar4;
  *(undefined2 *)0x136 = uVar5;
  uVar1 = *(undefined4 *)(iVar4 + 4);
  *(undefined2 *)0x138 = (int)uVar1;
  *(undefined2 *)0x13a = (int)((ulong)uVar1 >> 0x10);
                    /* WARNING: Switch is manually overridden */
  switch(param_2) {
  case 0:
    uVar3 = *(undefined1 *)((int)*(undefined4 *)0x140 + 2);
    break;
  case 1:
    uVar3 = *(undefined1 *)((int)*(undefined4 *)0x13c + 0xc);
    break;
  case 2:
    uVar3 = *(undefined1 *)((int)*(undefined4 *)0x140 + 5);
    break;
  case 3:
    uVar3 = *(undefined1 *)((int)*(undefined4 *)0x140 + 6);
    break;
  case 4:
    goto switchD_00e4_15e9_caseD_4;
  case 5:
    uVar3 = *(undefined1 *)((int)*(undefined4 *)0x140 + 4);
    break;
  case 6:
    uVar3 = *(undefined1 *)((int)*(undefined4 *)0x140 + 3);
    break;
  case 7:
    uVar3 = *(undefined1 *)((int)*(undefined4 *)0x138 + 7);
    break;
  case 8:
    uVar3 = *(undefined1 *)((int)*(undefined4 *)0x134 + 0xf);
  }
  *param_1 = uVar3;
switchD_00e4_15e9_caseD_4:
  return 2;
}


// ---- MBASRV_17_APR_84_165c @ 00e4:165c

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int __stdcall16far
MBASRV_17_APR_84_165c(undefined4 param_1,undefined2 param_2,undefined4 param_3,undefined4 param_4)

{
  undefined2 uVar1;
  int iVar2;
  
  uVar1 = _UNK_00e4_0000;
  if (param_4._2_2_ == 0 && (int)param_4 == 0) {
    iVar2 = 0x105;
  }
  else {
    iVar2 = MBADYN_04_NOV_83_07dd
                      (0x146,_UNK_00e4_0000,param_2,(int)param_3,(int)((ulong)param_3 >> 0x10),
                       (int)param_4,param_4._2_2_);
    *(int *)0x14a = iVar2;
    if (-1 < iVar2) {
      iVar2 = MBADYN_04_NOV_83_09b7
                        ((int)param_1,(int)((ulong)param_1 >> 0x10),param_2,
                         (int)*(undefined4 *)0x146,(int)((ulong)*(undefined4 *)0x146 >> 0x10),
                         (int)param_4,param_4._2_2_);
      *(int *)0x14a = iVar2;
      if (-1 < iVar2) {
        iVar2 = 2;
      }
    }
  }
  return iVar2;
}


