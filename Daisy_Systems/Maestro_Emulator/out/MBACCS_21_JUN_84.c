// ---- FUN_00de_0002 @ 00de:0002

undefined4 FUN_00de_0002(undefined2 *param_1,uint param_2,uint param_3,undefined4 param_4)

{
  undefined4 uVar1;
  undefined2 uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_DS;
  
  uVar2 = 0;
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  *param_1 = 0;
  ((undefined2 *)param_1)[1] = 0;
  if ((param_3 == 0xffff) && (param_2 == 0xffff)) {
LAB_00de_007c:
    uVar4 = 2;
  }
  else {
    uVar5 = (undefined2)((ulong)param_4 >> 0x10);
    if (param_3 < *(uint *)((int)param_4 + 4)) {
      uVar1 = *(undefined4 *)((int)param_4 + 6);
      uVar5 = (undefined2)((ulong)uVar1 >> 0x10);
      iVar3 = (int)uVar1;
      *(int *)0x0 = iVar3;
      *(undefined2 *)0x2 = uVar5;
      uVar2 = (undefined2)((ulong)param_3 * 0x12 >> 0x10);
      if (param_2 < *(uint *)(iVar3 + (int)((ulong)param_3 * 0x12) + 2)) {
        uVar1 = *(undefined4 *)((int)*(undefined4 *)0x0 + param_3 * 0x12 + 8);
        uVar2 = (undefined2)((ulong)uVar1 >> 0x10);
        uVar5 = (undefined2)uVar1;
        UTARI2_0002(param_2,uVar5,uVar2);
        *param_1 = uVar5;
        ((undefined2 *)param_1)[1] = uVar2;
        goto LAB_00de_007c;
      }
    }
    uVar4 = 0xfdee;
  }
  return CONCAT22(uVar2,uVar4);
}


// ---- FUN_00de_0083 @ 00de:0083

undefined2 FUN_00de_0083(int *param_1,undefined1 *param_2,uint *param_3)

{
  undefined4 uVar1;
  uint uVar2;
  uint *puVar3;
  undefined2 uVar4;
  undefined2 unaff_DS;
  
  *param_2 = 0;
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  *param_1 = 0;
  ((int *)param_1)[1] = 0;
  if (param_3._2_2_ != 0 || (uint *)param_3 != (uint *)0x0) {
    puVar3 = (uint *)param_3;
    UTARI2_0002(0x18,(uint *)param_3,param_3._2_2_);
    *(undefined2 *)0x6 = puVar3;
    *(int *)0x8 = param_3._2_2_;
    uVar2 = *puVar3;
    *(uint *)0xa = (uint)(byte)uVar2;
    UTARI2_0002((byte)uVar2 + 1,puVar3,param_3._2_2_);
    *(undefined2 *)0x6 = puVar3;
    *(int *)0x8 = param_3._2_2_;
    if (*param_3 < *(int *)0xa + 0x1a + (uint)(byte)*puVar3 * 4) {
      return 0xfded;
    }
    *param_2 = *(undefined1 *)*(undefined4 *)0x6;
    uVar1 = *(undefined4 *)0x6;
    *param_1 = (int)uVar1 + 1;
    ((int *)param_1)[1] = (int)((ulong)uVar1 >> 0x10);
  }
  return 2;
}


// ---- MBACCS_21_JUN_84_011b @ 00de:011b

void __stdcall16far
MBACCS_21_JUN_84_011b
          (undefined2 *param_1,undefined1 *param_2,undefined4 *param_3,undefined2 param_4,
          undefined2 param_5,undefined4 param_6)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  
  uVar1 = DAT_00de_0000;
  uVar3 = (undefined2)((ulong)param_3 >> 0x10);
  *(undefined2 *)param_3 = 0;
  *(undefined2 *)((int)(undefined4 *)param_3 + 2) = 0;
  *param_2 = 0;
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  *param_1 = 0;
  ((undefined2 *)param_1)[1] = 0;
  iVar2 = FUN_00de_0002((undefined4 *)param_3,uVar3,param_4,param_5,(int)param_6,
                        (int)((ulong)param_6 >> 0x10));
  *(int *)0xe = iVar2;
  if (-1 < iVar2) {
    uVar3 = FUN_00de_0083((undefined2 *)param_1,uVar4,(undefined1 *)param_2,
                          (int)((ulong)param_2 >> 0x10),(int)*param_3,(int)((ulong)*param_3 >> 0x10)
                         );
    *(undefined2 *)0xe = uVar3;
  }
  return;
}


// ---- FUN_00de_017c @ 00de:017c

undefined2 FUN_00de_017c(char *param_1,uint param_2,char *param_3,uint param_4)

{
  char *pcVar1;
  char *pcVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  char *pcVar6;
  char *pcVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 unaff_DS;
  bool bVar10;
  
  bVar10 = param_4 == param_2;
  uVar3 = param_4;
  if (param_2 <= param_4) {
    uVar3 = param_2;
  }
  *(uint *)0x10 = uVar3;
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  uVar9 = (undefined2)((ulong)param_3 >> 0x10);
  iVar4 = *(int *)0x10;
  pcVar6 = (char *)param_1;
  pcVar7 = (char *)param_3;
  do {
    iVar5 = iVar4;
    iVar4 = iVar5;
    if (iVar5 == 0) goto LAB_00de_01a7;
    do {
      if (iVar4 == 0) break;
      iVar4 = iVar4 + -1;
      pcVar2 = pcVar7;
      pcVar7 = pcVar7 + 1;
      pcVar1 = pcVar6;
      pcVar6 = pcVar6 + 1;
      bVar10 = *pcVar1 == *pcVar2;
    } while (bVar10);
  } while (bVar10);
  iVar5 = iVar5 - iVar4;
LAB_00de_01a7:
  iVar5 = iVar5 + -1;
  *(int *)0x12 = iVar5;
  if (iVar5 == -1) {
    if (param_4 == param_2) {
      return 1;
    }
    bVar10 = param_4 < param_2;
  }
  else {
    bVar10 = (byte)((char *)param_3)[iVar5] < (byte)((char *)param_1)[iVar5];
  }
  if (bVar10) {
    uVar8 = 0;
  }
  else {
    uVar8 = 2;
  }
  return uVar8;
}


// ---- FUN_00de_01e1 @ 00de:01e1

int FUN_00de_01e1(char param_1,int *param_2,undefined2 *param_3,undefined1 *param_4,
                 undefined4 param_5,undefined4 param_6)

{
  int *piVar1;
  undefined1 *puVar2;
  char cVar3;
  int iVar4;
  int iVar5;
  int extraout_DX;
  byte *pbVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 unaff_DS;
  bool bVar10;
  
  iVar5 = 0;
  uVar7 = (undefined2)((ulong)param_2 >> 0x10);
  *param_2 = 0;
  ((int *)param_2)[1] = 0;
  uVar8 = (undefined2)((ulong)param_3 >> 0x10);
  *param_3 = 0xffff;
  ((undefined2 *)param_3)[1] = 0xffff;
  *(int *)0x14 = (int)param_5 + 0x14;
  *(undefined2 *)0x16 = (int)((ulong)param_5 >> 0x10);
  *(undefined1 *)0xae = 0;
  while( true ) {
    piVar1 = (int *)*(undefined4 *)0x14;
    bVar10 = *piVar1 == -1;
    if (!bVar10) {
      iVar5 = ((int *)piVar1)[1];
      bVar10 = iVar5 == -1;
    }
    if ((bVar10) || (*(char *)0xae != '\0')) {
      if ((*(char *)0xae == '\x01') || (param_1 == '\0')) {
        *param_3 = *(undefined2 *)*(undefined4 *)0x14;
        ((undefined2 *)param_3)[1] = *(undefined2 *)((int)*(undefined4 *)0x14 + 2);
      }
      return 2;
    }
    iVar5 = FUN_00de_0002(0x18,unaff_DS,iVar5,*piVar1,(int)param_6,(int)((ulong)param_6 >> 0x10));
    *(int *)0x20 = iVar5;
    if (iVar5 < 0) {
      return iVar5;
    }
    uVar9 = (undefined2)((ulong)*(undefined4 *)0x18 >> 0x10);
    pbVar6 = (byte *)(byte *)*(undefined4 *)0x18;
    UTARI2_0002(0x18,pbVar6,uVar9);
    *(undefined2 *)0x1c = pbVar6;
    *(undefined2 *)0x1e = uVar9;
    if (*(uint *)*(undefined4 *)0x18 < *pbVar6 + 0x19) break;
    puVar2 = (undefined1 *)*(undefined4 *)0x1c;
    cVar3 = FUN_00de_017c((undefined1 *)param_4 + 1,(int)((ulong)param_4 >> 0x10),*param_4,
                          (undefined1 *)puVar2 + 1,(int)((ulong)puVar2 >> 0x10),*puVar2);
    *(char *)0xae = cVar3;
    iVar5 = extraout_DX;
    if (cVar3 == '\0') {
      iVar5 = (int)((ulong)*(undefined4 *)0x18 >> 0x10);
      iVar4 = (int)*(undefined4 *)0x18;
      *param_2 = iVar4;
      ((int *)param_2)[1] = iVar5;
      *(int *)0x14 = iVar4 + 0x10;
      *(int *)0x16 = iVar5;
    }
  }
  return -0x213;
}


// ---- MBACCS_21_JUN_84_02f1 @ 00de:02f1

int __stdcall16far MBACCS_21_JUN_84_02f1(undefined2 *param_1,undefined4 param_2)

{
  undefined2 *puVar1;
  int *piVar2;
  undefined4 uVar3;
  undefined2 uVar4;
  int iVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  
  uVar4 = DAT_00de_0000;
  uVar7 = (undefined2)((ulong)param_2 >> 0x10);
  iVar5 = (int)param_2;
  uVar3 = *(undefined4 *)(iVar5 + 0x28);
  *(undefined2 *)0x2a = (int)uVar3;
  *(undefined2 *)0x2c = (int)((ulong)uVar3 >> 0x10);
  uVar3 = *(undefined4 *)(iVar5 + 0x2c);
  *(undefined2 *)0x2e = (int)uVar3;
  *(undefined2 *)0x30 = (int)((ulong)uVar3 >> 0x10);
  uVar8 = (undefined2)((ulong)*(undefined4 *)0x2a >> 0x10);
  iVar6 = (int)*(undefined4 *)0x2a;
  iVar5 = FUN_00de_0002(0x22,uVar4,*(undefined2 *)(iVar6 + 6),*(undefined2 *)(iVar6 + 4),iVar5,uVar7
                       );
  *(int *)0x32 = iVar5;
  if (-1 < iVar5) {
    if (*(int *)0x24 == 0 && *(int *)0x22 == 0) {
      if (*(int *)((int)*(undefined4 *)0x2a + 10) == 0) {
        if (*(char *)((int)*(undefined4 *)0x2e + 1) == '\0') {
          return -0x214;
        }
      }
      else {
        piVar2 = (int *)((int)*(undefined4 *)0x2a + 10);
        *piVar2 = *piVar2 + -1;
      }
    }
    else {
      uVar7 = (undefined2)((ulong)*(undefined4 *)0x22 >> 0x10);
      puVar1 = (undefined2 *)((int)*(undefined4 *)0x22 + 0xc);
      *(int *)0x26 = (int)puVar1;
      *(undefined2 *)0x28 = uVar7;
      *param_1 = *puVar1;
      ((undefined2 *)param_1)[1] = *(undefined2 *)((int)*(undefined4 *)0x26 + 2);
    }
    iVar5 = 2;
  }
  return iVar5;
}


// ---- MBACCS_21_JUN_84_0393 @ 00de:0393

int __stdcall16far MBACCS_21_JUN_84_0393(undefined2 *param_1,undefined4 param_2,undefined4 param_3)

{
  int *piVar1;
  undefined4 uVar2;
  undefined2 uVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  
  uVar3 = DAT_00de_0000;
  uVar6 = (undefined2)((ulong)param_3 >> 0x10);
  iVar4 = (int)param_3;
  uVar2 = *(undefined4 *)(iVar4 + 0x28);
  *(undefined2 *)0x3c = (int)uVar2;
  *(undefined2 *)0x3e = (int)((ulong)uVar2 >> 0x10);
  uVar2 = *(undefined4 *)(iVar4 + 0x2c);
  *(undefined2 *)0x40 = (int)uVar2;
  *(undefined2 *)0x42 = (int)((ulong)uVar2 >> 0x10);
  uVar7 = (undefined2)((ulong)*(undefined4 *)0x3c >> 0x10);
  iVar5 = (int)*(undefined4 *)0x3c;
  iVar5 = FUN_00de_0002(0x34,uVar3,*(undefined2 *)(iVar5 + 6),*(undefined2 *)(iVar5 + 4),iVar4,uVar6
                       );
  *(int *)0x48 = iVar5;
  if (iVar5 < 0) {
    return iVar5;
  }
  if (*(int *)0x36 == 0 && *(int *)0x34 == 0) {
LAB_00de_0424:
    iVar5 = -0x214;
  }
  else {
    iVar5 = FUN_00de_01e1(0xff,0x44,uVar3,0x38,uVar3,(int)param_2,(int)((ulong)param_2 >> 0x10),
                          (int)*(undefined4 *)0x34,(int)((ulong)*(undefined4 *)0x34 >> 0x10),iVar4,
                          uVar6);
    *(int *)0x48 = iVar5;
    if (iVar5 < 0) {
      return iVar5;
    }
    if ((*(int *)0x38 == -1) && (*(int *)0x3a == -1)) {
      if (*(char *)((int)*(undefined4 *)0x40 + 1) == '\0') goto LAB_00de_0424;
      piVar1 = (int *)((int)*(undefined4 *)0x3c + 10);
      *piVar1 = *piVar1 + 1;
    }
    else {
      *param_1 = *(undefined2 *)0x38;
      ((undefined2 *)param_1)[1] = *(undefined2 *)0x3a;
    }
    iVar5 = 2;
  }
  return iVar5;
}


// ---- MBACCS_21_JUN_84_044b @ 00de:044b

uint __stdcall16far MBACCS_21_JUN_84_044b(undefined2 *param_1,undefined4 param_2,undefined4 param_3)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined4 uVar3;
  undefined2 *puVar4;
  undefined2 uVar5;
  uint uVar6;
  int iVar7;
  int iVar8;
  undefined1 *puVar9;
  undefined1 *puVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  
  uVar5 = DAT_00de_0000;
  uVar11 = (undefined2)((ulong)param_3 >> 0x10);
  iVar7 = (int)param_3;
  uVar3 = *(undefined4 *)(iVar7 + 0x28);
  *(undefined2 *)0x56 = (int)uVar3;
  *(undefined2 *)0x58 = (int)((ulong)uVar3 >> 0x10);
  uVar3 = *(undefined4 *)(iVar7 + 0x2c);
  *(undefined2 *)0x5a = (int)uVar3;
  *(undefined2 *)0x5c = (int)((ulong)uVar3 >> 0x10);
  uVar12 = (undefined2)((ulong)*(undefined4 *)0x56 >> 0x10);
  iVar8 = (int)*(undefined4 *)0x56;
  uVar6 = FUN_00de_0002(0x4a,uVar5,*(undefined2 *)(iVar8 + 6),*(undefined2 *)(iVar8 + 4),iVar7,
                        uVar11);
  *(uint *)0x62 = uVar6;
  if ((int)uVar6 < 0) {
    return uVar6;
  }
  if (param_2._2_2_ == 0 && (int)param_2 == 0) {
    uVar3 = *(undefined4 *)0x4a;
    puVar9 = (undefined1 *)((int)uVar3 + 0x10);
    puVar10 = (undefined1 *)0x4e;
    for (iVar7 = 4; iVar7 != 0; iVar7 = iVar7 + -1) {
      puVar2 = puVar10;
      puVar10 = puVar10 + 1;
      puVar1 = puVar9;
      puVar9 = puVar9 + 1;
      *puVar2 = *puVar1;
    }
  }
  else {
    uVar3 = *(undefined4 *)0x4a;
    *(int *)0x52 = (int)uVar3 + 0xc;
    *(undefined2 *)0x54 = (int)((ulong)uVar3 >> 0x10);
    puVar4 = (undefined2 *)*(undefined4 *)0x52;
    uVar6 = FUN_00de_0002(0x4a,uVar5,((undefined2 *)puVar4)[1],*puVar4,iVar7,uVar11);
    *(uint *)0x62 = uVar6;
    if ((int)uVar6 < 0) {
      return uVar6;
    }
    uVar6 = FUN_00de_01e1(0xff,0x5e,uVar5,0x4e,uVar5,(int)param_2,param_2._2_2_,
                          (int)*(undefined4 *)0x4a,(int)((ulong)*(undefined4 *)0x4a >> 0x10),iVar7,
                          uVar11);
    *(uint *)0x62 = uVar6;
    if (0x7fff < uVar6) {
      return uVar6;
    }
  }
  if ((*(int *)0x4e == -1) && (*(int *)0x50 == -1)) {
    if (*(char *)((int)*(undefined4 *)0x5a + 1) == '\0') {
      return 0xfdec;
    }
  }
  else {
    *param_1 = *(undefined2 *)0x4e;
    ((undefined2 *)param_1)[1] = *(undefined2 *)0x50;
  }
  return 2;
}


// ---- MBACCS_21_JUN_84_0540 @ 00de:0540

int __stdcall16far MBACCS_21_JUN_84_0540(undefined2 *param_1,char *param_2,undefined4 param_3)

{
  char cVar1;
  undefined4 uVar2;
  byte *pbVar3;
  undefined2 uVar4;
  int iVar5;
  undefined2 uVar6;
  int iVar7;
  bool bVar8;
  
  uVar4 = DAT_00de_0000;
  uVar6 = (undefined2)((ulong)param_3 >> 0x10);
  iVar5 = (int)param_3;
  uVar2 = *(undefined4 *)(iVar5 + 0x28);
  *(undefined2 *)0x74 = (int)uVar2;
  *(undefined2 *)0x76 = (int)((ulong)uVar2 >> 0x10);
  uVar2 = *(undefined4 *)(iVar5 + 0x2c);
  *(undefined2 *)0x78 = (int)uVar2;
  *(undefined2 *)0x7a = (int)((ulong)uVar2 >> 0x10);
  *(undefined2 *)0x6c = *(undefined2 *)(iVar5 + 0x30);
  *(undefined2 *)0x6e = *(undefined2 *)(iVar5 + 0x32);
  iVar7 = (int)((ulong)param_2 >> 0x10);
  bVar8 = true;
  if (iVar7 == 0 && (char *)param_2 == (char *)0x0) goto LAB_00de_059b;
  cVar1 = *param_2;
  *(char *)0xaf = cVar1;
  bVar8 = true;
  if (cVar1 == '\0') goto LAB_00de_059b;
  *(int *)0x70 = (int)((char *)param_2 + 1);
  *(int *)0x72 = iVar7;
  while( true ) {
    bVar8 = *(char *)0xaf == '\0';
LAB_00de_059b:
    if (bVar8) {
      *(undefined2 *)((int)*(undefined4 *)0x74 + 10) = 0;
      *param_1 = *(undefined2 *)0x6c;
      ((undefined2 *)param_1)[1] = *(undefined2 *)0x6e;
      goto LAB_00de_0664;
    }
    iVar7 = FUN_00de_0002(100,uVar4,*(undefined2 *)0x6e,*(undefined2 *)0x6c,iVar5,uVar6);
    *(int *)0x80 = iVar7;
    do {
      if (iVar7 < 0) {
        return iVar7;
      }
      iVar7 = FUN_00de_01e1(0xff,0x7c,uVar4,0x68,uVar4,(int)*(undefined4 *)0x70,
                            (int)((ulong)*(undefined4 *)0x70 >> 0x10),(int)*(undefined4 *)0x64,
                            (int)((ulong)*(undefined4 *)0x64 >> 0x10),iVar5,uVar6);
      *(int *)0x80 = iVar7;
    } while (iVar7 < 0);
    if ((*(int *)0x68 == -1) && (*(int *)0x6a == -1)) break;
    *(undefined2 *)0x6c = *(undefined2 *)0x68;
    *(undefined2 *)0x6e = *(undefined2 *)0x6a;
    pbVar3 = (byte *)*(undefined4 *)0x70;
    *(int *)0x70 = (int)((byte *)pbVar3 + *pbVar3 + 1);
    *(undefined2 *)0x72 = (int)((ulong)pbVar3 >> 0x10);
    *(char *)0xaf = *(char *)0xaf + -1;
  }
  if (*(char *)((int)*(undefined4 *)0x78 + 1) == '\0') {
    iVar5 = -0x214;
  }
  else {
    uVar6 = (undefined2)((ulong)*(undefined4 *)0x74 >> 0x10);
    iVar5 = (int)*(undefined4 *)0x74;
    *(undefined2 *)(iVar5 + 4) = *(undefined2 *)0x6c;
    *(undefined2 *)(iVar5 + 6) = *(undefined2 *)0x6e;
    *(uint *)(iVar5 + 10) = (uint)*(byte *)0xaf;
LAB_00de_0664:
    iVar5 = 2;
  }
  return iVar5;
}


// ---- MBACCS_21_JUN_84_066c @ 00de:066c

int __stdcall16far
MBACCS_21_JUN_84_066c(undefined2 *param_1,undefined4 param_2,char *param_3,undefined4 param_4)

{
  undefined1 *puVar1;
  undefined2 *puVar2;
  undefined1 *puVar3;
  char cVar4;
  undefined2 uVar5;
  int iVar6;
  int iVar7;
  undefined1 *puVar8;
  undefined2 *puVar9;
  undefined1 *puVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  
  uVar5 = DAT_00de_0000;
  iVar7 = (int)param_4;
  uVar12 = (undefined2)((ulong)param_4 >> 0x10);
  puVar9 = (undefined2 *)param_1;
  uVar11 = (undefined2)((ulong)param_1 >> 0x10);
  if ((param_3._2_2_ == 0 && (char *)param_3 == (char *)0x0) ||
     (cVar4 = *param_3, *(char *)0xb0 = cVar4, cVar4 == '\0')) {
    *(undefined2 *)(iVar7 + 0x30) = *param_1;
    *(undefined2 *)(iVar7 + 0x32) = puVar9[1];
  }
  else {
    *param_3 = *(char *)0xb0 + -1;
    iVar6 = MBACCS_21_JUN_84_0540(0x82,uVar5,(char *)param_3,param_3._2_2_,iVar7,uVar12);
    *(int *)0x9e = iVar6;
    *param_3 = *(char *)0xb0;
    if (-1 < iVar6) {
      MBACCS_21_JUN_84_0783(0x8a,uVar5,0xb0,uVar5,(char *)param_3,param_3._2_2_);
      iVar6 = FUN_00de_0002(0x8e,uVar5,*(undefined2 *)0x84,*(undefined2 *)0x82,iVar7,uVar12);
      *(int *)0x9e = iVar6;
    }
    if (iVar6 < 0) {
      return iVar6;
    }
    iVar7 = FUN_00de_01e1(0,0x96,uVar5,0x86,uVar5,(int)*(undefined4 *)0x8a,
                          (int)((ulong)*(undefined4 *)0x8a >> 0x10),(int)*(undefined4 *)0x8e,
                          (int)((ulong)*(undefined4 *)0x8e >> 0x10),iVar7,uVar12);
    *(int *)0x9e = iVar7;
    if (iVar7 < 0) {
      return iVar7;
    }
    uVar12 = (undefined2)((ulong)param_2 >> 0x10);
    puVar10 = (undefined1 *)((int)param_2 + 0xc);
    puVar8 = (undefined1 *)0x82;
    for (iVar7 = 4; iVar7 != 0; iVar7 = iVar7 + -1) {
      puVar3 = puVar10;
      puVar10 = puVar10 + 1;
      puVar1 = puVar8;
      puVar8 = puVar8 + 1;
      *puVar3 = *puVar1;
    }
    puVar10 = (undefined1 *)((int)param_2 + 0x10);
    puVar8 = (undefined1 *)0x86;
    for (iVar7 = 4; iVar7 != 0; iVar7 = iVar7 + -1) {
      puVar3 = puVar10;
      puVar10 = puVar10 + 1;
      puVar1 = puVar8;
      puVar8 = puVar8 + 1;
      *puVar3 = *puVar1;
    }
    if (*(int *)0x98 == 0 && *(int *)0x96 == 0) {
      uVar12 = (undefined2)((ulong)*(undefined4 *)0x8e >> 0x10);
      puVar10 = (undefined1 *)((int)*(undefined4 *)0x8e + 0x14);
    }
    else {
      uVar12 = (undefined2)((ulong)*(undefined4 *)0x96 >> 0x10);
      puVar10 = (undefined1 *)((int)*(undefined4 *)0x96 + 0x10);
    }
    for (iVar7 = 4; iVar7 != 0; iVar7 = iVar7 + -1) {
      puVar1 = puVar10;
      puVar10 = puVar10 + 1;
      puVar2 = puVar9;
      puVar9 = (undefined2 *)((int)puVar9 + 1);
      *puVar1 = *(undefined1 *)puVar2;
    }
  }
  return 2;
}


// ---- MBACCS_21_JUN_84_0783 @ 00de:0783

void __stdcall16far MBACCS_21_JUN_84_0783(undefined2 *param_1,byte *param_2,byte *param_3)

{
  byte bVar1;
  byte *pbVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  
  uVar3 = DAT_00de_0000;
  if (param_3._2_2_ == 0 && (byte *)param_3 == (byte *)0x0) {
    *param_2 = 0;
  }
  else {
    bVar1 = *param_3;
    *param_2 = bVar1;
    if (bVar1 != 0) {
      *(int *)0xa0 = (int)((byte *)param_3 + 1);
      *(int *)0xa2 = param_3._2_2_;
      *(undefined1 *)0xb3 = 1;
      while (*(byte *)0xb3 < *param_2) {
        pbVar2 = (byte *)*(undefined4 *)0xa0;
        *(int *)0xa0 = (int)((byte *)pbVar2 + *pbVar2 + 1);
        *(undefined2 *)0xa2 = (int)((ulong)pbVar2 >> 0x10);
        *(char *)0xb3 = *(char *)0xb3 + '\x01';
      }
      uVar4 = (undefined2)((ulong)*(undefined4 *)0xa0 >> 0x10);
      *param_1 = (int)*(undefined4 *)0xa0;
      goto LAB_00de_07ff;
    }
  }
  uVar4 = 0;
  *param_1 = 0;
LAB_00de_07ff:
  ((undefined2 *)param_1)[1] = uVar4;
  return;
}


// ---- MBACCS_21_JUN_84_0808 @ 00de:0808

uint __stdcall16far
MBACCS_21_JUN_84_0808
          (undefined2 *param_1,undefined1 *param_2,undefined2 param_3,byte param_4,
          undefined4 param_5)

{
  byte *pbVar1;
  char *pcVar2;
  byte bVar3;
  byte bVar4;
  undefined4 uVar5;
  byte *pbVar6;
  undefined2 uVar7;
  uint uVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  
  uVar7 = DAT_00de_0000;
  *param_2 = 0;
  uVar9 = (undefined2)((ulong)param_1 >> 0x10);
  *param_1 = 0;
  ((undefined2 *)param_1)[1] = 0;
  if (param_5._2_2_ != 0 || (int)param_5 != 0) {
    uVar8 = FUN_00de_0083(0xa8,uVar7,0xb6,uVar7,(int)param_5,param_5._2_2_);
    *(uint *)0xac = uVar8;
    if (0x7fff < uVar8) {
      return uVar8;
    }
    if ((param_4 != 0) && (param_4 <= *(byte *)((int)param_5 + 4))) {
      uVar5 = *(undefined4 *)0xa8;
      *(int *)0xa4 = (int)uVar5 + (uint)*(byte *)0xb6 * 4;
      *(undefined2 *)0xa6 = (int)((ulong)uVar5 >> 0x10);
      *(undefined1 *)0xb4 = 0;
      do {
        if ((byte)(param_4 - 1) < *(byte *)0xb4) break;
        pbVar6 = (byte *)*(undefined4 *)0xa4;
        uVar10 = (undefined2)((ulong)pbVar6 >> 0x10);
        bVar3 = *pbVar6;
        *(byte *)0xb5 = bVar3;
        bVar4 = ((byte *)pbVar6)[bVar3 + 1];
        *(byte *)0xb6 = bVar4;
        pbVar1 = (byte *)pbVar6 + bVar3 + 2;
        *(int *)0xa8 = (int)pbVar1;
        *(undefined2 *)0xaa = uVar10;
        *(int *)0xa4 = (int)(pbVar1 + (uint)bVar4 * 4);
        *(undefined2 *)0xa6 = uVar10;
        pcVar2 = (char *)0xb4;
        *pcVar2 = *pcVar2 + '\x01';
      } while (*pcVar2 != '\0');
    }
    *param_2 = *(undefined1 *)0xb6;
    uVar5 = *(undefined4 *)0xa8;
    *param_1 = (int)uVar5;
    ((undefined2 *)param_1)[1] = (int)((ulong)uVar5 >> 0x10);
  }
  return 2;
}


