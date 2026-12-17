// ---- FUN_000f_0002 @ 000f:0002

void FUN_000f_0002(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
                  undefined4 param_5)

{
  undefined2 uVar1;
  undefined2 uVar2;
  undefined2 unaff_DS;
  
  uVar2 = (undefined2)((ulong)param_5 >> 0x10);
  if (*(char *)0x0 == '\x01') {
    DEDR05_06_JAN_84_0002(0,0,unaff_DS,0,0,(int)param_5,uVar2);
  }
  *(undefined1 *)0x0 = 1;
  *(undefined2 *)0x1 = 0x18;
  *(undefined1 *)0x3 = 1;
  *(undefined1 *)0x4 = 0;
  *(undefined2 *)0x5 = 2;
  *(undefined2 *)0x7 = param_2;
  *(undefined1 *)0x9 = 0;
  *(undefined2 *)0xa = param_4;
  *(undefined2 *)0xc = param_3;
  *(undefined1 *)0xe = 0;
  *(undefined2 *)0xf = 10;
  *(undefined1 *)0x11 = 4;
  *(undefined2 *)0x12 = 1;
  *(undefined2 *)0x14 = 1;
  *(undefined2 *)0x16 = param_1;
  uVar1 = DEOB04_12_JUL_83_0002(0x2000,0,unaff_DS);
  *(undefined2 *)0x7 = uVar1;
  DEDR06_13_DEC_83_0002(0,0,unaff_DS,0,0,(int)param_5,uVar2);
  return;
}


// ---- FUN_000f_00a3 @ 000f:00a3

void FUN_000f_00a3(undefined4 param_1,undefined4 param_2)

{
  undefined2 uVar1;
  undefined2 unaff_DS;
  int local_6;
  
  uVar1 = (undefined2)((ulong)param_2 >> 0x10);
  if (*(char *)0x0 == '\x01') {
    DEDR05_06_JAN_84_0002(0,0,unaff_DS,0,0,(int)param_2,uVar1);
  }
  if (param_1._2_2_ != 0 || (int)param_1 != 0) {
    local_6 = 0;
    while( true ) {
      DEFI07_31_OCT_83_0002(0xff,8,local_6,0,(int)param_1,param_1._2_2_);
      if (local_6 == 0) break;
      DEDR05_06_JAN_84_0002(0,local_6,0,0,0,(int)param_2,uVar1);
    }
  }
  return;
}


// ---- FUN_000f_011d @ 000f:011d

void FUN_000f_011d(undefined4 param_1,undefined4 param_2)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  uVar1 = DEOB11_06_JAN_84_0002(0xff,iVar2,uVar3);
  *(undefined2 *)(iVar2 + 5) = uVar1;
  DEDR06_13_DEC_83_0002(0,iVar2,uVar3,0,0,(int)param_2,(int)((ulong)param_2 >> 0x10));
  return;
}


// ---- FUN_000f_0151 @ 000f:0151

void FUN_000f_0151(undefined2 *param_1,int *param_2,undefined4 param_3,undefined2 param_4,
                  int param_5,int param_6)

{
  int iVar1;
  int *piVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 unaff_DS;
  uint local_8;
  
  uVar3 = (undefined2)((ulong)param_3 >> 0x10);
  local_8 = *(uint *)((int)param_3 + 2);
  if (local_8 != 0) {
    if (0x50 < local_8) {
      local_8 = 0x50;
    }
    uVar4 = (undefined2)((ulong)param_2 >> 0x10);
    piVar2 = (int *)param_2;
    UTARI2_0002(*param_2,0xbe,unaff_DS);
    *(undefined1 *)piVar2 = 1;
    iVar1 = (local_8 - 1) * 2;
    *(int *)((int)piVar2 + 1) = iVar1 + 0x18;
    *(undefined1 *)((int)piVar2 + 3) = 1;
    *(undefined1 *)(piVar2 + 2) = 0;
    *(undefined2 *)((int)piVar2 + 5) = 2;
    *(undefined2 *)((int)piVar2 + 7) = *(undefined2 *)0xb8;
    *(undefined1 *)((int)piVar2 + 9) = 0;
    piVar2[5] = param_6;
    piVar2[6] = param_5;
    *(undefined1 *)(piVar2 + 7) = 0;
    *(int *)((int)piVar2 + 0xf) = iVar1 + 10;
    *(undefined1 *)((int)piVar2 + 0x11) = 1;
    piVar2[9] = local_8;
    piVar2[10] = 1;
    DEOB05_12_JUL_83_0002(local_8,piVar2 + 0xb,uVar4,(int)param_3 + 8,uVar3);
    *param_1 = piVar2;
    ((undefined2 *)param_1)[1] = uVar4;
    *param_2 = *param_2 + *(int *)((int)piVar2 + 1);
    uVar3 = DEOB04_12_JUL_83_0002(param_4,piVar2,uVar4);
    *(undefined2 *)((int)piVar2 + 7) = uVar3;
  }
  return;
}


// ---- FUN_000f_022e @ 000f:022e

void FUN_000f_022e(int *param_1,int *param_2,undefined2 *param_3,int *param_4,undefined4 param_5,
                  undefined4 param_6)

{
  int iVar1;
  int iVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  int *piVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 unaff_DS;
  undefined4 local_12;
  
  uVar7 = (undefined2)((ulong)param_4 >> 0x10);
  piVar6 = (int *)param_4;
  UTARI2_0002(*param_4,0xbe,unaff_DS);
  local_12 = (int *)CONCAT22(uVar7,piVar6);
  uVar3 = *(undefined4 *)((int)param_5 + 4);
  uVar8 = (undefined2)((ulong)uVar3 >> 0x10);
  iVar4 = (int)uVar3;
  UTARI2_0002(*(undefined2 *)(iVar4 + 1),iVar4,uVar8);
  iVar5 = *(int *)(iVar4 + 10);
  *param_2 = iVar5;
  iVar1 = *(int *)(iVar4 + 0xc);
  *param_1 = iVar1;
  iVar2 = *(int *)(iVar4 + 0x11);
  iVar4 = *(int *)(iVar4 + 0x13);
  uVar9 = (undefined2)((ulong)param_6 >> 0x10);
  uVar8 = (undefined2)param_6;
  iVar5 = DEHK06_17_FEB_84_004e(0x1c,0xd,iVar1 + iVar4 + 2,iVar5 + iVar2 + 2,uVar8,uVar9);
  if (iVar5 < 0) {
    iVar5 = DEHK06_17_FEB_84_004e(0x1c,0xd,*param_1 + -0xf,*param_2 + -0x1e,uVar8,uVar9);
    if (iVar5 < 0) {
      iVar5 = DEHK06_17_FEB_84_004e(0x1c,0xd,*param_1 + -0xf,iVar2 + *param_2 + 2,uVar8,uVar9);
      if (iVar5 < 0) {
        iVar5 = DEHK06_17_FEB_84_004e(0x1c,0xd,iVar4 + *param_1 + 2,*param_2 + -0x1e,uVar8,uVar9);
        if (iVar5 < 0) {
          iVar5 = 0;
          *param_2 = 0;
          goto LAB_000f_03b1;
        }
        iVar5 = *param_2 + -0x1e;
        goto LAB_000f_0395;
      }
      iVar5 = iVar2 + *param_2 + 2;
    }
    else {
      iVar5 = *param_2 + -0x1e;
    }
    *param_2 = iVar5;
    iVar5 = *param_1 + -0xf;
  }
  else {
    iVar5 = iVar2 + *param_2 + 2;
LAB_000f_0395:
    *param_2 = iVar5;
    iVar5 = iVar4 + *param_1 + 2;
  }
LAB_000f_03b1:
  *param_1 = iVar5;
  *(undefined1 *)local_12 = 1;
  *(undefined2 *)((int)piVar6 + 1) = 0x16;
  *(undefined1 *)((int)piVar6 + 3) = 1;
  *(undefined1 *)(piVar6 + 2) = 0;
  *(undefined2 *)((int)piVar6 + 5) = 2;
  *(undefined2 *)((int)piVar6 + 7) = *(undefined2 *)0xba;
  *(undefined1 *)((int)piVar6 + 9) = 0;
  piVar6[5] = *param_2;
  piVar6[6] = *param_1;
  *(undefined1 *)(piVar6 + 7) = 2;
  *(undefined2 *)((int)piVar6 + 0xf) = 8;
  *(undefined2 *)((int)piVar6 + 0x11) = 0x1c;
  *(undefined2 *)((int)piVar6 + 0x13) = 0xd;
  *(undefined1 *)((int)piVar6 + 0x15) = 0;
  *param_3 = piVar6;
  ((undefined2 *)param_3)[1] = uVar7;
  *param_4 = *param_4 + 0x16;
  return;
}


// ---- FUN_000f_042b @ 000f:042b

int FUN_000f_042b(undefined1 *param_1,uint param_2)

{
  int iVar1;
  undefined2 unaff_SS;
  char acStack_c [6];
  int local_6;
  int local_4;
  
  if (param_2 == 0) {
    *param_1 = 0x30;
    iVar1 = 1;
  }
  else {
    local_4 = 0;
    for (; iVar1 = local_4, param_2 != 0; param_2 = param_2 / 10) {
      acStack_c[local_4 + 1] = (char)((ulong)param_2 % 10) + '0';
      local_4 = local_4 + 1;
    }
    local_6 = local_4;
    for (; local_4 != 0; local_4 = local_4 + -1) {
      ((undefined1 *)param_1)[iVar1 - local_4] = acStack_c[local_4];
    }
  }
  return iVar1;
}


// ---- FUN_000f_049b @ 000f:049b

uint FUN_000f_049b(undefined1 *param_1,char param_2)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  byte bVar3;
  int iVar4;
  uint uVar5;
  undefined1 *puVar6;
  undefined1 *puVar7;
  undefined2 unaff_DS;
  uint local_4;
  
  local_4 = 0;
  while( true ) {
    if (1 < local_4) {
      return 0;
    }
    iVar4 = local_4 * 0x10;
    if (*(char *)(iVar4 + 0x270) == param_2) break;
    local_4 = local_4 + 1;
    if (local_4 == 0) {
      return 0;
    }
  }
  bVar3 = *(byte *)(iVar4 + 0x26f);
  puVar6 = (undefined1 *)(iVar4 + 0x261);
  puVar7 = (undefined1 *)param_1;
  for (uVar5 = (uint)bVar3; uVar5 != 0; uVar5 = uVar5 - 1) {
    puVar2 = puVar7;
    puVar7 = puVar7 + 1;
    puVar1 = puVar6;
    puVar6 = puVar6 + 1;
    *puVar2 = *puVar1;
  }
  return (uint)bVar3;
}


// ---- FUN_000f_04e3 @ 000f:04e3

uint FUN_000f_04e3(undefined1 *param_1,uint param_2)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  byte bVar3;
  int iVar4;
  uint uVar5;
  undefined1 *puVar6;
  undefined1 *puVar7;
  undefined2 unaff_DS;
  uint local_4;
  
  local_4 = 0;
  while( true ) {
    if (2 < local_4) {
      return 0;
    }
    iVar4 = local_4 * 0x10;
    if (*(byte *)(iVar4 + 0x290) == param_2) break;
    local_4 = local_4 + 1;
    if (local_4 == 0) {
      return 0;
    }
  }
  bVar3 = *(byte *)(iVar4 + 0x28f);
  puVar6 = (undefined1 *)(iVar4 + 0x281);
  puVar7 = (undefined1 *)param_1;
  for (uVar5 = (uint)bVar3; uVar5 != 0; uVar5 = uVar5 - 1) {
    puVar2 = puVar7;
    puVar7 = puVar7 + 1;
    puVar1 = puVar6;
    puVar6 = puVar6 + 1;
    *puVar2 = *puVar1;
  }
  return (uint)bVar3;
}


// ---- FUN_000f_052d @ 000f:052d

void FUN_000f_052d(undefined4 param_1,undefined4 param_2)

{
  uint uVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 unaff_DS;
  
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  if (*(char *)((int)param_1 + 0x18) == -1) {
    uVar3 = (undefined2)((ulong)param_2 >> 0x10);
    uVar1 = DEDR02_13_MAY_84_0002(0,0,0xbe,unaff_DS,(int)param_2,uVar3);
    if (0x7fff < uVar1) {
      DEHK07_31_OCT_83_0002(uVar1,(int)param_2,uVar3);
    }
    *(undefined1 *)((int)param_1 + 0x18) = 0;
  }
  return;
}


// ---- FUN_000f_0570 @ 000f:0570

int FUN_000f_0570(undefined4 param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  ulong uVar3;
  int iVar4;
  undefined2 uVar5;
  int iVar6;
  undefined1 *puVar7;
  undefined1 *puVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined1 local_4f [2];
  int local_4d;
  undefined1 local_47 [8];
  undefined1 local_3f [15];
  undefined2 local_30;
  int local_2c;
  int local_2a;
  int local_28 [3];
  undefined1 local_22 [4];
  undefined1 local_1e [4];
  undefined1 local_1a [4];
  undefined1 local_16 [4];
  undefined1 local_12 [4];
  undefined1 local_e [4];
  undefined2 local_a;
  undefined2 local_8;
  undefined4 local_6;
  
  uVar9 = (undefined2)((ulong)param_2 >> 0x10);
  uVar5 = (undefined2)param_2;
  uVar10 = (undefined2)((ulong)param_1 >> 0x10);
  iVar6 = (int)param_1;
  FUN_000f_052d(iVar6,uVar10,uVar5,uVar9);
  local_a = 0x12;
  local_6 = *(undefined4 *)(iVar6 + 0xc);
  if ((int)((ulong)local_6 >> 0x10) != 0 || (int)local_6 != 0) {
    FUN_000f_022e(&local_2a,unaff_SS,local_28,unaff_SS,local_22,unaff_SS,&local_a,unaff_SS,iVar6,
                  uVar10,uVar5,uVar9);
    puVar8 = local_47;
    puVar7 = (undefined1 *)0x2b9;
    for (iVar4 = 8; iVar4 != 0; iVar4 = iVar4 + -1) {
      puVar2 = puVar8;
      puVar8 = puVar8 + 1;
      puVar1 = puVar7;
      puVar7 = puVar7 + 1;
      *puVar2 = *puVar1;
    }
    uVar3 = (ulong)local_6 >> 0x10;
    puVar7 = (undefined1 *)((int)local_6 + 0x1e);
    puVar8 = local_3f;
    for (iVar4 = 0x10; iVar4 != 0; iVar4 = iVar4 + -1) {
      puVar2 = puVar8;
      puVar8 = puVar8 + 1;
      puVar1 = puVar7;
      puVar7 = puVar7 + 1;
      *puVar2 = *puVar1;
    }
    local_4d = 0x18;
    if (*(char *)(iVar6 + 0x15) == '\0') {
      local_8 = 0x4000;
    }
    else {
      local_8 = 0;
    }
    FUN_000f_0151(local_1e,unaff_SS,&local_a,unaff_SS,local_4f,unaff_SS,local_8,local_2a + 10,
                  local_28[0] + 1,uVar5,uVar9);
    puVar8 = local_47;
    puVar7 = (undefined1 *)0x2c1;
    for (iVar4 = 8; iVar4 != 0; iVar4 = iVar4 + -1) {
      puVar2 = puVar8;
      puVar8 = puVar8 + 1;
      puVar1 = puVar7;
      puVar7 = puVar7 + 1;
      *puVar2 = *puVar1;
    }
    local_4d = FUN_000f_042b(local_3f,unaff_SS,*(undefined1 *)((int)local_6 + 0x1d));
    local_4d = local_4d + 8;
    if (*(char *)(iVar6 + 0x15) == '\x01') {
      local_8 = 0x4000;
    }
    else {
      local_8 = 0;
    }
    FUN_000f_0151(local_1a,unaff_SS,&local_a,unaff_SS,local_4f,unaff_SS,local_8,local_2a + 8,
                  local_28[0] + 1,uVar5,uVar9);
    puVar8 = local_47;
    puVar7 = (undefined1 *)0x2c9;
    for (iVar4 = 8; iVar4 != 0; iVar4 = iVar4 + -1) {
      puVar2 = puVar8;
      puVar8 = puVar8 + 1;
      puVar1 = puVar7;
      puVar7 = puVar7 + 1;
      *puVar2 = *puVar1;
    }
    local_4d = FUN_000f_049b(local_3f,unaff_SS,*(undefined2 *)((int)local_6 + 0x2e));
    local_4d = local_4d + 8;
    if (*(char *)(iVar6 + 0x15) == '\x02') {
      local_8 = 0x4000;
    }
    else {
      local_8 = 0;
    }
    FUN_000f_0151(local_16,unaff_SS,&local_a,unaff_SS,local_4f,unaff_SS,local_8,local_2a + 6,
                  local_28[0] + 1,uVar5,uVar9);
    puVar8 = local_47;
    puVar7 = (undefined1 *)0x2d1;
    for (iVar4 = 8; iVar4 != 0; iVar4 = iVar4 + -1) {
      puVar2 = puVar8;
      puVar8 = puVar8 + 1;
      puVar1 = puVar7;
      puVar7 = puVar7 + 1;
      *puVar2 = *puVar1;
    }
    local_4d = FUN_000f_04e3(local_3f,unaff_SS,*(undefined2 *)((int)local_6 + 0x2f));
    local_4d = local_4d + 8;
    if (*(char *)(iVar6 + 0x15) == '\x03') {
      local_8 = 0x4000;
    }
    else {
      local_8 = 0;
    }
    FUN_000f_0151(local_12,unaff_SS,&local_a,unaff_SS,local_4f,unaff_SS,local_8,local_2a + 4,
                  local_28[0] + 1,uVar5,uVar9);
    puVar8 = local_47;
    puVar7 = (undefined1 *)0x2d9;
    for (iVar4 = 8; iVar4 != 0; iVar4 = iVar4 + -1) {
      puVar2 = puVar8;
      puVar8 = puVar8 + 1;
      puVar1 = puVar7;
      puVar7 = puVar7 + 1;
      *puVar2 = *puVar1;
    }
    local_4d = FUN_000f_042b(local_3f,unaff_SS,*(undefined2 *)((int)local_6 + 0x31));
    local_4d = local_4d + 8;
    if (*(char *)(iVar6 + 0x15) == '\x04') {
      local_8 = 0x4000;
    }
    else {
      local_8 = 0;
    }
    FUN_000f_0151(local_e,unaff_SS,&local_a,unaff_SS,local_4f,unaff_SS,local_8,local_2a + 2,
                  local_28[0] + 1,uVar5,uVar9);
    local_30 = 0xbe;
    *(undefined1 *)0xbe = 4;
    *(undefined2 *)0xbf = 0x12;
    *(undefined2 *)0xc1 = 0;
    *(undefined1 *)0xc3 = 3;
    *(undefined2 *)0xc4 = local_a;
    local_2c = DEFR12_12_JUL_83_0002(0xc6,unaff_DS,0xbe,unaff_DS,uVar5,uVar9);
    if (local_2c < 0) {
      return local_2c;
    }
    iVar4 = DEDR02_13_MAY_84_0002(0x7ffe,0xbfff,0xbe,unaff_DS,uVar5,uVar9);
    if (iVar4 < 0) {
      return iVar4;
    }
    *(undefined1 *)(iVar6 + 0x18) = 0xff;
  }
  return 2;
}


// ---- FUN_000f_080b @ 000f:080b

undefined2 FUN_000f_080b(undefined4 param_1,undefined4 param_2)

{
  int iVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(int *)(iVar1 + 6) == 0 && *(int *)(iVar1 + 4) == 0) {
    uVar2 = 0xfe6f;
  }
  else {
    if (*(char *)(iVar1 + 0x15) == '\x04') {
      *(undefined1 *)(iVar1 + 0x15) = 0;
    }
    else {
      *(char *)(iVar1 + 0x15) = *(char *)(iVar1 + 0x15) + '\x01';
    }
    uVar2 = FUN_000f_0570(iVar1,uVar2,(int)param_2,(int)((ulong)param_2 >> 0x10));
  }
  return uVar2;
}


// ---- FUN_000f_084f @ 000f:084f

undefined2 FUN_000f_084f(undefined1 *param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  int iVar3;
  uint uVar4;
  int iVar5;
  undefined1 *puVar6;
  undefined1 *puVar7;
  undefined1 *puVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 unaff_DS;
  
  uVar9 = (undefined2)((ulong)param_2 >> 0x10);
  iVar5 = (int)param_2;
  uVar4 = *(uint *)(iVar5 + 2);
  puVar8 = (undefined1 *)param_1;
  uVar10 = (undefined2)((ulong)param_1 >> 0x10);
  if (uVar4 < 0x10) {
    puVar7 = puVar8 + uVar4;
    puVar6 = (undefined1 *)0x2e1;
    for (iVar3 = 0x10 - uVar4; iVar3 != 0; iVar3 = iVar3 + -1) {
      puVar2 = puVar7;
      puVar7 = puVar7 + 1;
      puVar1 = puVar6;
      puVar6 = puVar6 + 1;
      *puVar2 = *puVar1;
    }
  }
  else {
    iVar3 = 0x10;
    if (0x10 < uVar4) {
      puVar7 = (undefined1 *)(iVar5 + *(int *)(iVar5 + 6) + 8);
      for (; iVar3 != 0; iVar3 = iVar3 + -1) {
        puVar2 = puVar8;
        puVar8 = puVar8 + 1;
        puVar1 = puVar7;
        puVar7 = puVar7 + 1;
        *puVar2 = *puVar1;
      }
      return 0xfea9;
    }
  }
  puVar7 = (undefined1 *)(iVar5 + *(int *)(iVar5 + 6) + 8);
  for (; uVar4 != 0; uVar4 = uVar4 - 1) {
    puVar2 = puVar8;
    puVar8 = puVar8 + 1;
    puVar1 = puVar7;
    puVar7 = puVar7 + 1;
    *puVar2 = *puVar1;
  }
  return 2;
}


// ---- FUN_000f_08bc @ 000f:08bc

undefined2 FUN_000f_08bc(undefined1 *param_1,undefined4 param_2)

{
  byte bVar1;
  int iVar2;
  undefined2 uVar3;
  uint local_6;
  uint local_4;
  
  local_6 = 0;
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  local_4 = *(uint *)(iVar2 + 6);
  do {
    if (*(int *)(iVar2 + 2) - 1U < local_4) break;
    bVar1 = *(byte *)(iVar2 + local_4 + 8);
    if (0x20 < bVar1) {
      if ((bVar1 < 0x30) || (0x39 < bVar1)) {
        return 0xfea6;
      }
      local_6 = local_6 * 10 + (uint)(byte)(bVar1 - 0x30);
      if (0xff < local_6) {
        return 0xfeab;
      }
    }
    local_4 = local_4 + 1;
  } while (local_4 != 0);
  *param_1 = (char)local_6;
  return 2;
}


// ---- FUN_000f_0930 @ 000f:0930

undefined2 FUN_000f_0930(undefined1 *param_1,undefined4 param_2)

{
  char *pcVar1;
  char *pcVar2;
  uint uVar3;
  uint uVar4;
  int iVar5;
  char *pcVar6;
  char *pcVar7;
  undefined2 uVar8;
  undefined2 unaff_DS;
  bool bVar9;
  uint local_6;
  uint local_4;
  
  uVar8 = (undefined2)((ulong)param_2 >> 0x10);
  iVar5 = (int)param_2;
  local_4 = *(uint *)(iVar5 + 2);
  if (0xe < local_4) {
    local_4 = 0xe;
  }
  DEHK08_12_JUL_83_0002(iVar5,uVar8);
  local_6 = 0;
  do {
    bVar9 = local_6 == 1;
    if (1 < local_6) {
      return 0xfea8;
    }
    pcVar6 = (char *)(iVar5 + *(int *)(iVar5 + 6) + 8);
    pcVar7 = (char *)(local_6 * 0x10 + 0x261);
    uVar3 = local_4;
    do {
      uVar4 = uVar3;
      uVar3 = uVar4;
      if (uVar4 == 0) goto LAB_000f_0989;
      do {
        if (uVar3 == 0) break;
        uVar3 = uVar3 - 1;
        pcVar2 = pcVar7;
        pcVar7 = pcVar7 + 1;
        pcVar1 = pcVar6;
        pcVar6 = pcVar6 + 1;
        bVar9 = *pcVar1 == *pcVar2;
      } while (bVar9);
    } while (bVar9);
    uVar4 = uVar4 - uVar3;
LAB_000f_0989:
    if (uVar4 == 0) {
      *param_1 = *(undefined1 *)(local_6 * 0x10 + 0x270);
      return 2;
    }
    local_6 = local_6 + 1;
    if (local_6 == 0) {
      return 0xfea8;
    }
  } while( true );
}


// ---- FUN_000f_09ad @ 000f:09ad

undefined2 FUN_000f_09ad(uint *param_1,undefined4 param_2)

{
  char *pcVar1;
  char *pcVar2;
  uint uVar3;
  uint uVar4;
  int iVar5;
  char *pcVar6;
  char *pcVar7;
  undefined2 uVar8;
  undefined2 unaff_DS;
  bool bVar9;
  uint local_6;
  uint local_4;
  
  uVar8 = (undefined2)((ulong)param_2 >> 0x10);
  iVar5 = (int)param_2;
  local_4 = *(uint *)(iVar5 + 2);
  if (0xe < local_4) {
    local_4 = 0xe;
  }
  DEHK08_12_JUL_83_0002(iVar5,uVar8);
  local_6 = 0;
  do {
    bVar9 = local_6 == 2;
    if (2 < local_6) {
      return 0xfea7;
    }
    pcVar6 = (char *)(iVar5 + *(int *)(iVar5 + 6) + 8);
    pcVar7 = (char *)(local_6 * 0x10 + 0x281);
    uVar3 = local_4;
    do {
      uVar4 = uVar3;
      uVar3 = uVar4;
      if (uVar4 == 0) goto LAB_000f_0a08;
      do {
        if (uVar3 == 0) break;
        uVar3 = uVar3 - 1;
        pcVar2 = pcVar7;
        pcVar7 = pcVar7 + 1;
        pcVar1 = pcVar6;
        pcVar6 = pcVar6 + 1;
        bVar9 = *pcVar1 == *pcVar2;
      } while (bVar9);
    } while (bVar9);
    uVar4 = uVar4 - uVar3;
LAB_000f_0a08:
    if (uVar4 == 0) {
      *param_1 = (uint)*(byte *)(local_6 * 0x10 + 0x290);
      return 2;
    }
    local_6 = local_6 + 1;
    if (local_6 == 0) {
      return 0xfea7;
    }
  } while( true );
}


// ---- FUN_000f_0a2e @ 000f:0a2e

undefined2 FUN_000f_0a2e(uint *param_1,undefined4 param_2)

{
  byte bVar1;
  int iVar2;
  undefined2 uVar3;
  uint local_6;
  uint local_4;
  
  local_6 = 0;
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  local_4 = *(uint *)(iVar2 + 6);
  do {
    if (*(int *)(iVar2 + 2) - 1U < local_4) break;
    bVar1 = *(byte *)(iVar2 + local_4 + 8);
    if (0x20 < bVar1) {
      if ((bVar1 < 0x30) || (0x39 < bVar1)) {
        return 0xfea6;
      }
      if ((0x1998 < local_6) && ((0x1999 < local_6 || (0x35 < bVar1)))) {
        return 0xfeaa;
      }
      local_6 = local_6 * 10 + (uint)(byte)(bVar1 - 0x30);
    }
    local_4 = local_4 + 1;
  } while (local_4 != 0);
  *param_1 = local_6;
  return 2;
}


// ---- FUN_000f_0ab1 @ 000f:0ab1

int FUN_000f_0ab1(undefined4 param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined1 *puVar6;
  undefined1 *puVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  int iStack_16;
  undefined4 local_14;
  int local_10;
  undefined2 local_e;
  int local_c;
  undefined2 local_a;
  int iStack_8;
  undefined4 local_6;
  
  uVar8 = (undefined2)((ulong)param_2 >> 0x10);
  iVar4 = (int)param_2;
  local_6 = *(undefined4 *)(iVar4 + 0x24);
  uVar9 = (undefined2)((ulong)local_6 >> 0x10);
  iVar3 = (int)local_6;
  uVar10 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  if (*(byte *)(iVar5 + 0x15) < 5) {
    local_a = (undefined2)((ulong)*(undefined4 *)(iVar5 + 0xc) >> 0x10);
    local_c = (int)*(undefined4 *)(iVar5 + 0xc);
    if (*(int *)(iVar5 + 6) == 0 && *(int *)(iVar5 + 4) == 0) {
      iStack_8 = -0x191;
    }
    else {
      local_e = (undefined2)((ulong)*(undefined4 *)(iVar4 + 2) >> 0x10);
      local_10 = (int)*(undefined4 *)(iVar4 + 2);
      local_14 = (undefined2 *)CONCAT22(local_e,(undefined2 *)(local_10 + 0x14));
      if (*(byte *)(iVar5 + 0x15) < 6) {
        if (*(int *)(iVar3 + 2) == 0) {
                    /* WARNING: Switch is manually overridden */
          switch(*(undefined1 *)(iVar5 + 0x15)) {
          case 0:
            puVar7 = (undefined1 *)(local_c + 0x1e);
            puVar6 = (undefined1 *)0x2e9;
            for (iVar3 = 0x10; iVar3 != 0; iVar3 = iVar3 + -1) {
              puVar2 = puVar7;
              puVar7 = puVar7 + 1;
              puVar1 = puVar6;
              puVar6 = puVar6 + 1;
              *puVar2 = *puVar1;
            }
            break;
          case 1:
            *(undefined1 *)(local_c + 0x1d) = 1;
            break;
          case 2:
            *(undefined1 *)(local_c + 0x2e) = 1;
            break;
          case 3:
            *(undefined2 *)(local_c + 0x2f) = 0;
            break;
          case 4:
            *(undefined2 *)(local_c + 0x31) = 1;
          }
          iStack_8 = 2;
        }
        else {
                    /* WARNING: Switch is manually overridden */
          switch(*(undefined1 *)(iVar5 + 0x15)) {
          case 0:
            iStack_8 = FUN_000f_084f(local_c + 0x1e,local_a,iVar3,uVar9);
            break;
          case 1:
            iStack_8 = FUN_000f_08bc(local_c + 0x1d,local_a,iVar3,uVar9);
            break;
          case 2:
            iStack_8 = FUN_000f_0930(local_c + 0x2e,local_a,iVar3,uVar9);
            break;
          case 3:
            iStack_8 = FUN_000f_09ad(local_c + 0x2f,local_a,iVar3,uVar9);
            break;
          case 4:
            iStack_8 = FUN_000f_0a2e(&iStack_16,unaff_SS,iVar3,uVar9);
            if (((iStack_16 != 1) && (*(char *)(local_c + 0x2e) == '\x01')) && (iStack_8 == 2)) {
              iStack_8 = -0x158;
            }
            *(int *)(local_c + 0x31) = iStack_16;
          }
        }
        *local_14 = *(undefined2 *)(local_c + 10);
        ((undefined2 *)local_14)[1] = *(undefined2 *)(local_c + 0xc);
        if (iStack_8 < 2) {
          if (iStack_8 == -0x157) {
            iStack_8 = FUN_000f_0570(iVar5,uVar10,iVar4,uVar8);
            *(undefined1 *)(iVar5 + 0x17) = 0xff;
          }
        }
        else {
          if (*(char *)(iVar5 + 0x17) == -1) {
            iStack_8 = FUN_000f_0cf6(iVar5,uVar10,iVar4,uVar8);
          }
          else {
            FUN_000f_0002(*(undefined2 *)(local_c + 0x16),*(undefined2 *)(local_c + 7),
                          *(undefined2 *)(local_c + 0xc),*(undefined2 *)(local_c + 10),iVar4,uVar8);
          }
          if (1 < iStack_8) {
            iStack_8 = FUN_000f_080b(iVar5,uVar10,iVar4,uVar8);
          }
        }
      }
      else {
        iStack_8 = -0x192;
      }
    }
  }
  else {
    iStack_8 = -0x153;
  }
  return iStack_8;
}


// ---- FUN_000f_0cad @ 000f:0cad

undefined2 FUN_000f_0cad(undefined4 param_1)

{
  uint uVar1;
  undefined2 uVar2;
  char local_7;
  ulong local_6;
  
  uVar1 = 0;
  local_6 = 0;
  for (local_7 = '\0'; uVar2 = CONCAT11((char)(uVar1 >> 8),local_7), local_7 != -1;
      local_7 = local_7 + '\x01') {
    uVar1 = CONCAT11((char)(local_6 >> 8),8);
    DEFI07_31_OCT_83_0002(uVar2,uVar1,(int)local_6,0,(int)param_1,(int)((ulong)param_1 >> 0x10));
    local_6 = (ulong)uVar1;
    uVar2 = 0;
    if (uVar1 == 0) break;
  }
  return CONCAT11((char)((uint)uVar2 >> 8),local_7);
}


// ---- FUN_000f_0cf6 @ 000f:0cf6

undefined2 FUN_000f_0cf6(undefined4 param_1,undefined4 param_2)

{
  undefined2 *puVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  undefined1 uVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  int *piVar9;
  undefined1 *puVar10;
  undefined1 *puVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  undefined2 uVar15;
  undefined2 uVar16;
  int iVar17;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  char local_2e;
  char local_2d;
  undefined1 uStack_2c;
  undefined1 *local_24;
  undefined1 local_1c [2];
  undefined2 local_1a;
  undefined2 local_18;
  int local_16;
  int local_14;
  undefined4 local_12;
  int local_e;
  undefined2 uStack_c;
  int local_6;
  undefined2 uStack_4;
  
  uVar12 = (undefined2)((ulong)param_1 >> 0x10);
  iVar6 = (int)param_1;
  uVar13 = (undefined2)((ulong)*(undefined4 *)(iVar6 + 4) >> 0x10);
  iVar5 = (int)*(undefined4 *)(iVar6 + 4);
  uVar14 = (undefined2)((ulong)param_2 >> 0x10);
  iVar7 = (int)param_2;
  uVar15 = (undefined2)((ulong)*(undefined4 *)(iVar7 + 2) >> 0x10);
  iVar8 = (int)*(undefined4 *)(iVar7 + 2);
  local_12 = (int *)CONCAT22(uVar15,(int *)(iVar8 + 0x14));
  puVar1 = (undefined2 *)(iVar8 + 0x1c);
  uStack_2c = SUB21(puVar1,0);
  *puVar1 = *(undefined2 *)(iVar6 + 0x10);
  *(undefined2 *)(iVar8 + 0x1e) = *(undefined2 *)(iVar6 + 0x12);
  local_e = iVar8;
  uStack_c = uVar15;
  local_6 = iVar5;
  uStack_4 = uVar13;
  DEFI07_31_OCT_83_0002(0xff,1,0,0,iVar5,uVar13);
  local_2d = -1;
  if (*local_12 == *(int *)(iVar5 + 10)) {
    local_2d = '\x01';
  }
  if (*(int *)(iVar5 + 10) + *(int *)(iVar5 + 0x11) + -1 == *local_12) {
    local_2d = '\0';
  }
  uVar16 = (undefined2)((ulong)local_12 >> 0x10);
  piVar9 = (int *)local_12;
  if (piVar9[1] == *(int *)(iVar5 + 0xc)) {
    local_2d = '\x03';
  }
  if (*(int *)(iVar5 + 0xc) + *(int *)(iVar5 + 0x13) + -1 == piVar9[1]) {
    local_2d = '\x02';
  }
  if (local_2d != -1) {
    uVar4 = *(undefined1 *)(local_e + 3);
    *(undefined1 *)(local_e + 3) = 0xff;
    *(undefined2 *)(iVar6 + 0xc) = 0x22e;
    *(undefined2 *)(iVar6 + 0xe) = unaff_DS;
    _local_24 = (undefined1 *)CONCAT22(unaff_DS,(undefined1 *)0x22e);
    if (*(char *)(iVar6 + 0x17) == -1) {
      local_16 = *(int *)0x25d;
    }
    else {
      *(undefined1 *)(iVar6 + 0x15) = 0;
      local_16 = 0;
    }
    if (local_16 == 0) {
      local_1a = 6;
    }
    if (local_16 == 1) {
      local_1a = 5;
    }
    if (local_16 == 3) {
      local_1a = 7;
    }
    iVar17 = (int)((ulong)*(undefined4 *)(iVar6 + 8) >> 0x10);
    iVar5 = (int)*(undefined4 *)(iVar6 + 8);
    if (iVar17 != 0 || iVar5 != 0) {
      local_18 = *(undefined2 *)(iVar5 + 0x2f);
      *(int *)(iVar5 + 0x2f) = local_16;
      *(undefined2 *)0x235 = *(undefined2 *)(iVar5 + 7);
    }
    local_14 = DELECT_09_MAY_84_0898
                         (local_1a,local_1c,unaff_SS,CONCAT11(uStack_2c,local_2d),piVar9,uVar16,
                          local_6,uStack_4,iVar7,uVar14);
    if (*(int *)(iVar6 + 10) != 0 || *(int *)(iVar6 + 8) != 0) {
      *(undefined2 *)(iVar5 + 0x2f) = local_18;
    }
    *(undefined1 *)(local_e + 3) = uVar4;
    if (local_14 != 0xff) {
      FUN_000f_0002(local_14,*(undefined2 *)0x235,((int *)local_12)[1],*local_12,iVar7,uVar14);
      if (*(int *)(iVar6 + 10) == 0 && *(int *)(iVar6 + 8) == 0) {
        local_2e = FUN_000f_0cad(local_6,uStack_4);
        if (local_2e == -1) {
          return 0xfeab;
        }
        *(undefined2 *)0x235 = *(undefined2 *)0xbc;
      }
      else {
        local_2e = *(char *)(iVar5 + 4);
      }
      *_local_24 = 1;
      *(undefined2 *)0x22f = 0x33;
      *(undefined1 *)0x231 = 8;
      *(char *)0x232 = local_2e;
      *(undefined2 *)0x233 = 2;
      *(undefined1 *)0x237 = 0;
      *(int *)0x238 = *local_12;
      *(int *)0x23a = ((int *)local_12)[1];
      *(undefined1 *)0x23c = 0;
      *(undefined2 *)0x23d = 0x25;
      *(undefined1 *)0x23f = 4;
      *(undefined2 *)0x240 = 1;
      *(undefined2 *)0x242 = 1;
      *(int *)0x244 = local_14;
      *(undefined2 *)0x246 = 0;
      *(undefined2 *)0x248 = 0;
      if (*(char *)(iVar6 + 0x17) == '\0') {
        *(undefined1 *)0x24b = 0;
        *(int *)0x25d = local_16;
        puVar11 = (undefined1 *)0x24c;
        puVar10 = (undefined1 *)0x2f9;
        for (iVar5 = 0x10; iVar5 != 0; iVar5 = iVar5 + -1) {
          puVar3 = puVar11;
          puVar11 = puVar11 + 1;
          puVar2 = puVar10;
          puVar10 = puVar10 + 1;
          *puVar3 = *puVar2;
        }
        *(undefined1 *)0x25c = 1;
        *(undefined2 *)0x25f = 1;
      }
      *(char *)0x24a = local_2d;
      *(undefined2 *)CONCAT22(uVar15,puVar1) = *(undefined2 *)0x238;
      *(undefined2 *)(iVar8 + 0x1e) = *(undefined2 *)0x23a;
      return 2;
    }
  }
  return 0xfed8;
}


// ---- FUN_000f_0fbc @ 000f:0fbc

undefined2 FUN_000f_0fbc(char param_1,undefined4 param_2,undefined4 param_3)

{
  uint uVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined1 uVar6;
  uint uVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  int iVar15;
  bool bVar16;
  bool bVar17;
  int iVar18;
  int iVar19;
  undefined4 local_12;
  
  uVar11 = (undefined2)((ulong)param_3 >> 0x10);
  uVar2 = *(undefined4 *)((int)param_3 + 2);
  uVar12 = (undefined2)((ulong)uVar2 >> 0x10);
  iVar8 = (int)uVar2;
  local_12 = (uint *)CONCAT22(uVar12,(uint *)(iVar8 + 0x14));
  uVar13 = (undefined2)((ulong)param_2 >> 0x10);
  iVar9 = (int)param_2;
  uVar14 = (undefined2)((ulong)*(undefined4 *)(iVar9 + 0xc) >> 0x10);
  iVar3 = (int)*(undefined4 *)(iVar9 + 0xc);
  iVar15 = (int)((ulong)*(undefined4 *)(iVar9 + 4) >> 0x10);
  iVar4 = (int)*(undefined4 *)(iVar9 + 4);
  *(undefined2 *)(iVar8 + 0x1c) = *(undefined2 *)(iVar9 + 0x10);
  *(undefined2 *)(iVar8 + 0x1e) = *(undefined2 *)(iVar9 + 0x12);
  iVar5 = 0;
  iVar10 = iVar4;
  iVar18 = 0;
  iVar19 = 0;
  while (uVar6 = (undefined1)((uint)iVar5 >> 8),
        DEFI07_31_OCT_83_0002(CONCAT11(uVar6,0xff),CONCAT11(uVar6,8),iVar18,iVar19,iVar4,iVar15),
        iVar15 != 0 || iVar10 != 0) {
    if ((((*local_12 == *(uint *)(iVar10 + 10)) &&
         (*(int *)(iVar8 + 0x16) == *(int *)(iVar10 + 0xc))) && (param_1 == -1)) ||
       (((iVar5 = *(int *)(iVar10 + 10), iVar18 = iVar10, iVar19 = iVar15,
         iVar5 == *(int *)(iVar3 + 10) &&
         (iVar5 = *(int *)(iVar10 + 0xc), iVar5 == *(int *)(iVar3 + 0xc))) &&
        ((param_1 == '\0' &&
         (iVar5 = (int)*(undefined4 *)(iVar9 + 8),
         (int)((ulong)*(undefined4 *)(iVar9 + 8) >> 0x10) != iVar15 || iVar5 != iVar10)))))) {
      return 0xfeaf;
    }
  }
  if (param_1 == '\0') {
    return 2;
  }
  uVar14 = (undefined2)((ulong)*(undefined4 *)(iVar9 + 4) >> 0x10);
  iVar5 = iVar9;
  DEFI07_31_OCT_83_0002(0xff,1,0,0,(int)*(undefined4 *)(iVar9 + 4),uVar14);
  if (*local_12 == *(uint *)(iVar5 + 10)) {
    uVar1 = *(uint *)(iVar8 + 0x16);
    if (uVar1 <= *(uint *)(iVar5 + 0xc)) goto LAB_000f_1108;
    uVar7 = (*(uint *)(iVar5 + 0xc) + *(int *)(iVar5 + 0x13)) - 1;
    bVar16 = uVar7 < uVar1;
    bVar17 = uVar7 == uVar1;
    if (uVar7 <= uVar1) goto LAB_000f_1108;
LAB_000f_1132:
    if (!bVar16 && !bVar17) goto LAB_000f_118f;
  }
  else {
LAB_000f_1108:
    if ((*(int *)(iVar5 + 10) + *(int *)(iVar5 + 0x11)) - 1U == *local_12) {
      uVar1 = *(uint *)(iVar8 + 0x16);
      if (*(uint *)(iVar5 + 0xc) < uVar1) {
        uVar7 = (*(uint *)(iVar5 + 0xc) + *(int *)(iVar5 + 0x13)) - 1;
        bVar16 = uVar7 < uVar1;
        bVar17 = uVar7 == uVar1;
        goto LAB_000f_1132;
      }
    }
  }
  if (*(int *)(iVar8 + 0x16) == *(int *)(iVar5 + 0xc)) {
    if ((*(uint *)(iVar5 + 10) < *local_12) &&
       (*local_12 < (*(uint *)(iVar5 + 10) + *(int *)(iVar5 + 0x11)) - 1)) goto LAB_000f_118f;
  }
  if (*(int *)(iVar5 + 0xc) + *(int *)(iVar5 + 0x13) + -1 == *(int *)(iVar8 + 0x16)) {
    if ((*(uint *)(iVar5 + 10) < *local_12) &&
       (*local_12 < (*(uint *)(iVar5 + 10) + *(int *)(iVar5 + 0x11)) - 1)) {
LAB_000f_118f:
      uVar11 = FUN_000f_0cf6(iVar9,uVar13,(int)param_3,uVar11);
      return uVar11;
    }
  }
  return 0xfd86;
}


// ---- FUN_000f_11a2 @ 000f:11a2

undefined2
FUN_000f_11a2(int param_1,int param_2,undefined2 param_3,undefined2 param_4,undefined4 param_5,
             undefined4 param_6)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined4 local_1e;
  undefined2 local_1a;
  int local_12;
  undefined4 local_a;
  
  local_1a = 0xfe6f;
  uVar5 = (undefined2)((ulong)param_6 >> 0x10);
  iVar2 = (int)param_6;
  uVar6 = (undefined2)((ulong)*(undefined4 *)(iVar2 + 2) >> 0x10);
  iVar3 = (int)*(undefined4 *)(iVar2 + 2);
  local_a = (int *)CONCAT22(uVar6,(int *)(iVar3 + 0x14));
  local_1e = (int *)CONCAT22(uVar6,(int *)(iVar3 + 0x1c));
  uVar7 = (undefined2)((ulong)param_5 >> 0x10);
  iVar4 = (int)param_5;
  *(int *)(iVar3 + 0x1c) = *(int *)(iVar4 + 0x10);
  *(undefined2 *)(iVar3 + 0x1e) = *(undefined2 *)(iVar4 + 0x12);
  uVar1 = *(undefined4 *)(iVar4 + 4);
  local_12 = 0;
  while (DEFI07_31_OCT_83_0002(0xff,8,local_12,0,(int)uVar1,(int)((ulong)uVar1 >> 0x10)),
        local_12 != 0) {
    if ((*local_a == *(int *)(local_12 + 10)) &&
       (*(int *)(iVar3 + 0x16) == *(int *)(local_12 + 0xc))) {
      FUN_000f_0002(*(undefined2 *)(local_12 + 0x16),*(undefined2 *)(local_12 + 7),
                    *(int *)(iVar3 + 0x16),*local_a,iVar2,uVar5);
      *(int *)(iVar4 + 8) = local_12;
      *(undefined2 *)(iVar4 + 10) = 0;
      *local_1e = *local_a;
      *(undefined2 *)(iVar3 + 0x1e) = *(undefined2 *)(iVar3 + 0x16);
      local_1a = 2;
    }
    else if (param_2 != 0 || param_1 != local_12) {
      FUN_000f_011d(local_12,0,iVar2,uVar5);
    }
  }
  return local_1a;
}


// ---- FUN_000f_12a8 @ 000f:12a8

int FUN_000f_12a8(undefined4 param_1,undefined4 param_2)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  if (*(int *)(iVar2 + 6) == 0 && *(int *)(iVar2 + 4) == 0) {
    *(undefined1 *)(iVar2 + 0x14) = 0xff;
  }
  else {
    uVar5 = (undefined2)((ulong)param_2 >> 0x10);
    uVar3 = (undefined2)param_2;
    iVar1 = FUN_000f_11a2(0,0,0x2000,0,iVar2,uVar4,uVar3,uVar5);
    if (iVar1 < 0) {
      return iVar1;
    }
    if (*(char *)(iVar2 + 0x17) == -1) {
      FUN_000f_00a3((int)*(undefined4 *)(iVar2 + 4),(int)((ulong)*(undefined4 *)(iVar2 + 4) >> 0x10)
                    ,uVar3,uVar5);
      FUN_000f_052d(iVar2,uVar4,uVar3,uVar5);
    }
    if (*(char *)(iVar2 + 0x14) == -1) {
      *(undefined1 *)(iVar2 + 0x14) = 0;
    }
    else {
      *(undefined1 *)(iVar2 + 0x14) = 0xff;
    }
    *(undefined1 *)(iVar2 + 0x17) = 0;
  }
  return 2;
}


// ---- FUN_000f_1336 @ 000f:1336

uint FUN_000f_1336(undefined4 param_1,undefined4 param_2)

{
  undefined2 uVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  int iVar5;
  uint uVar6;
  undefined1 extraout_AH;
  int iVar7;
  int iVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined4 local_18;
  undefined4 local_10;
  undefined4 local_c;
  
  uVar9 = (undefined2)((ulong)param_2 >> 0x10);
  iVar7 = (int)param_2;
  uVar10 = (undefined2)((ulong)*(undefined4 *)(iVar7 + 2) >> 0x10);
  iVar5 = (int)*(undefined4 *)(iVar7 + 2);
  local_c = (undefined2 *)CONCAT22(uVar10,(undefined2 *)(iVar5 + 0x20));
  local_10 = (undefined2 *)CONCAT22(uVar10,(undefined2 *)(iVar5 + 0x14));
  local_18 = (undefined2 *)CONCAT22(uVar10,(undefined2 *)(iVar5 + 0x1c));
  uVar1 = *local_10;
  uVar2 = *(undefined2 *)(iVar5 + 0x16);
  uVar3 = *local_18;
  *(undefined2 *)(iVar5 + 0x14) = uVar3;
  uVar4 = *(undefined2 *)(iVar5 + 0x1e);
  *(undefined2 *)(iVar5 + 0x16) = uVar4;
  uVar11 = (undefined2)((ulong)param_1 >> 0x10);
  iVar8 = (int)param_1;
  if (*(int *)(iVar8 + 6) == 0 && *(int *)(iVar8 + 4) == 0) {
    *local_c = uVar3;
    *(undefined2 *)(iVar5 + 0x22) = uVar4;
    *(undefined1 *)(iVar5 + 0x28) = 0;
    uVar6 = FUN_000f_1505(iVar8,uVar11,iVar7,uVar9);
    if (0x7fff < uVar6) {
      *local_10 = uVar1;
      *(undefined2 *)(iVar5 + 0x16) = uVar2;
      return 0xfd86;
    }
  }
  FUN_000f_00a3((int)*(undefined4 *)(iVar8 + 4),(int)((ulong)*(undefined4 *)(iVar8 + 4) >> 0x10),
                iVar7,uVar9);
  FUN_000f_11a2(0,0,0x2000,0x2000,iVar8,uVar11,iVar7,uVar9);
  uVar6 = FUN_000f_0fbc(CONCAT11(extraout_AH,0xff),iVar8,uVar11,iVar7,uVar9);
  if (uVar6 < 0x8000) {
    uVar6 = FUN_000f_0570(iVar8,uVar11,iVar7,uVar9);
    if (uVar6 < 0x8000) {
      *(undefined1 *)(iVar8 + 0x17) = 0xff;
      *(undefined1 *)(iVar8 + 0x16) = 0xff;
      *local_10 = uVar1;
      *(undefined2 *)(iVar5 + 0x16) = uVar2;
      uVar6 = 2;
    }
    else {
      *local_10 = uVar1;
      *(undefined2 *)(iVar5 + 0x16) = uVar2;
    }
  }
  else {
    if (*(char *)(iVar8 + 0x17) == -1) {
      FUN_000f_00a3((int)*(undefined4 *)(iVar8 + 4),(int)((ulong)*(undefined4 *)(iVar8 + 4) >> 0x10)
                    ,iVar7,uVar9);
      FUN_000f_052d(iVar8,uVar11,iVar7,uVar9);
      *(undefined1 *)(iVar8 + 0x17) = 0;
    }
    *(undefined1 *)(iVar8 + 0x14) = 0;
    *local_10 = uVar1;
    *(undefined2 *)(iVar5 + 0x16) = uVar2;
  }
  return uVar6;
}


// ---- FUN_000f_14ca @ 000f:14ca

void FUN_000f_14ca(void)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  int iVar3;
  undefined1 *puVar4;
  undefined1 *puVar5;
  undefined2 unaff_DS;
  
  *(undefined1 *)0x24b = 1;
  *(undefined1 *)0x25c = 1;
  *(undefined2 *)0x25d = 0;
  *(undefined2 *)0x235 = *(undefined2 *)0xbc;
  *(undefined2 *)0x25f = 1;
  puVar5 = (undefined1 *)0x24c;
  puVar4 = (undefined1 *)0x309;
  for (iVar3 = 0x10; iVar3 != 0; iVar3 = iVar3 + -1) {
    puVar2 = puVar5;
    puVar5 = puVar5 + 1;
    puVar1 = puVar4;
    puVar4 = puVar4 + 1;
    *puVar2 = *puVar1;
  }
  return;
}


// ---- FUN_000f_1505 @ 000f:1505

uint FUN_000f_1505(undefined2 *param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  undefined1 *puVar4;
  undefined1 uVar5;
  uint uVar6;
  int iVar7;
  int iVar8;
  undefined2 *puVar9;
  undefined2 *puVar10;
  undefined1 *puVar11;
  undefined1 *puVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  char local_23;
  undefined1 local_1a [4];
  undefined1 local_16 [4];
  undefined2 local_12;
  int local_10;
  undefined2 uStack_e;
  undefined2 local_c;
  
  uVar13 = (undefined2)((ulong)param_2 >> 0x10);
  iVar8 = (int)param_2;
  uStack_e = (undefined2)((ulong)*(undefined4 *)(iVar8 + 2) >> 0x10);
  local_10 = (int)*(undefined4 *)(iVar8 + 2);
  uVar6 = DECNFG_21_JUN_84_0239(&local_12,unaff_SS,0x357,0x319,unaff_DS,iVar8,uVar13);
  if (0x7fff < uVar6) {
    return uVar6;
  }
  uVar6 = DEFI22_08_MAY_84_0267
                    (CONCAT11((char)((uint)local_1a >> 8),1),local_1a,unaff_SS,local_16,unaff_SS,0,0
                     ,*(undefined2 *)(local_10 + 0x28),local_10 + 0x20,uStack_e,iVar8,uVar13);
  if ((uVar6 < 0x8000) ||
     (uVar6 = DEFI22_08_MAY_84_0267
                        (CONCAT11((char)((uint)local_1a >> 8),7),local_1a,unaff_SS,local_16,unaff_SS
                         ,0,0,*(undefined2 *)(local_10 + 0x28),local_10 + 0x20,uStack_e,iVar8,uVar13
                        ), uVar6 < 0x8000)) {
    uVar14 = (undefined2)((ulong)param_1 >> 0x10);
    puVar9 = (undefined2 *)param_1;
    if ((int)((ulong)*(undefined4 *)(puVar9 + 2) >> 0x10) != 0 ||
        (int)*(undefined4 *)(puVar9 + 2) != 0) {
      FUN_000f_00a3((int)*(undefined4 *)(puVar9 + 2),
                    (int)((ulong)*(undefined4 *)(puVar9 + 2) >> 0x10),iVar8,uVar13);
      DEDR01_06_JAN_84_0002
                (0,(int)*(undefined4 *)(puVar9 + 2),
                 (int)((ulong)*(undefined4 *)(puVar9 + 2) >> 0x10),iVar8,uVar13);
    }
    DEDR01_06_JAN_84_0002(local_12,local_16._0_2_,local_16._2_2_,iVar8,uVar13);
    puVar9[2] = local_16._0_2_;
    puVar9[3] = local_16._2_2_;
    *param_1 = local_1a._0_2_;
    puVar9[1] = local_1a._2_2_;
    puVar10 = puVar9;
    DEFI07_31_OCT_83_0002(0xff,1,0,0,local_16._0_2_,local_16._2_2_);
    puVar9[8] = puVar10[5];
    puVar9[9] = puVar10[6];
    iVar7 = FUN_000f_11a2(0,0,0x2000,0x2000,puVar9,uVar14,iVar8,uVar13);
    *(undefined1 *)((int)puVar9 + 0x15) = 0;
    if (-1 < iVar7) {
      *(undefined1 *)(puVar9 + 0xb) = 0xff;
      puVar3 = *(undefined1 **)(puVar9 + 4);
      puVar11 = (undefined1 *)puVar3;
      puVar4 = *(undefined1 **)(puVar9 + 6);
      puVar12 = (undefined1 *)puVar4;
      for (iVar7 = 0x33; iVar7 != 0; iVar7 = iVar7 + -1) {
        puVar2 = puVar12;
        puVar12 = puVar12 + 1;
        puVar1 = puVar11;
        puVar11 = puVar11 + 1;
        *puVar2 = *puVar1;
      }
      uVar6 = FUN_000f_0570(puVar9,uVar14,iVar8,uVar13);
      *(undefined1 *)((int)puVar9 + 0x17) = 0xff;
      return uVar6;
    }
    if (puVar9[5] == 0 && puVar9[4] == 0) {
      local_23 = '\0';
    }
    else {
      local_23 = -1;
      uVar6 = FUN_000f_0cf6(puVar9,uVar14,iVar8,uVar13);
      if ((int)uVar6 < 0) {
        return uVar6;
      }
      _local_c = CONCAT22(unaff_DS,0x22e);
      uVar5 = FUN_000f_0cad((int)*(undefined4 *)(puVar9 + 2),
                            (int)((ulong)*(undefined4 *)(puVar9 + 2) >> 0x10));
      *(undefined1 *)((int)_local_c + 4) = uVar5;
    }
    if (((local_23 != '\0') || (*(char *)((int)puVar9 + 0x17) != '\0')) ||
       (*(char *)(local_10 + 2) != '\x02')) {
      puVar9[4] = 0;
      puVar9[5] = 0;
      if (*(char *)((int)puVar9 + 0x17) == '\0') {
        FUN_000f_14ca(puVar9,uVar14);
        *(undefined1 *)(puVar9 + 0xb) = 0;
      }
      else if (local_23 == '\0') {
        uVar6 = FUN_000f_0cf6(puVar9,uVar14,iVar8,uVar13);
        if ((int)uVar6 < 0) {
          return uVar6;
        }
        *(undefined1 *)(puVar9 + 0xb) = 0xff;
      }
      return 2;
    }
  }
  return 0xfd87;
}


// ---- FUN_000f_1768 @ 000f:1768

void FUN_000f_1768(uint param_1,int param_2,undefined4 param_3)

{
  char cVar1;
  int iVar2;
  undefined2 uVar3;
  int iVar4;
  undefined2 local_6;
  
  local_6 = 0;
  iVar2 = 0;
  while( true ) {
    uVar3 = CONCAT11((char)((uint)iVar2 >> 8),0xff);
    DEFI07_31_OCT_83_0002(uVar3,uVar3,local_6,0,(int)param_3,(int)((ulong)param_3 >> 0x10));
    if (local_6 == 0) break;
    cVar1 = *(char *)(local_6 + 3);
    if (((cVar1 == '\x02') || (cVar1 == '\x03')) ||
       (iVar2 = CONCAT11((char)((uint)local_6 >> 8),cVar1), cVar1 == '\a')) {
      iVar4 = *(int *)(local_6 + 0x14) * *(int *)(local_6 + 0x12) * 2;
      iVar2 = iVar4;
      if ((*(int *)(local_6 + iVar4 + 0x16) != -1) &&
         (iVar2 = *(int *)(local_6 + 0x14) * *(int *)(local_6 + 0x12),
         *(int *)(local_6 + iVar4 + 0x16) == param_2)) {
        *(uint *)(local_6 + iVar4 + 0x16) = param_1 | 0x8000;
      }
    }
  }
  return;
}


// ---- FUN_000f_17e6 @ 000f:17e6

void FUN_000f_17e6(undefined4 param_1)

{
  uint *puVar1;
  char cVar2;
  undefined1 uVar5;
  int iVar3;
  undefined2 uVar4;
  int iVar6;
  int iVar7;
  undefined2 local_c;
  undefined2 local_a;
  undefined2 local_6;
  
  iVar7 = (int)((ulong)param_1 >> 0x10);
  iVar6 = (int)param_1;
  local_6 = iVar6;
  DEFI07_31_OCT_83_0002(0xff,8,0,0,iVar6,iVar7);
  local_c = 0;
  while (iVar7 != 0 || local_6 != 0) {
    FUN_000f_1768(local_c,*(undefined1 *)(local_6 + 4),iVar6,iVar7);
    *(undefined1 *)(local_6 + 4) = (char)local_c;
    uVar5 = (undefined1)((uint)local_c >> 8);
    DEFI07_31_OCT_83_0002(CONCAT11(uVar5,0xff),CONCAT11(uVar5,8),local_6,iVar7,iVar6,iVar7);
    local_c = local_c + 1;
  }
  iVar3 = 0;
  local_a = 0;
  while( true ) {
    uVar4 = CONCAT11((char)((uint)iVar3 >> 8),0xff);
    DEFI07_31_OCT_83_0002(uVar4,uVar4,local_a,0,iVar6,iVar7);
    if (local_a == 0) break;
    cVar2 = *(char *)(local_a + 3);
    iVar3 = CONCAT11((char)((uint)local_a >> 8),cVar2);
    if (((cVar2 == '\x02') || (cVar2 == '\x03')) || (cVar2 == '\a')) {
      iVar3 = *(int *)(local_a + 0x14) * *(int *)(local_a + 0x12) * 2;
      if (*(int *)(local_a + iVar3 + 0x16) != -1) {
        puVar1 = (uint *)(local_a + iVar3 + 0x16);
        *puVar1 = *puVar1 & 0x7fff;
      }
    }
  }
  return;
}


// ---- FUN_000f_18b9 @ 000f:18b9

int FUN_000f_18b9(undefined4 param_1,undefined4 param_2)

{
  char cVar1;
  int iVar2;
  undefined2 uVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 local_8;
  undefined2 local_6;
  
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  iVar4 = (int)param_2;
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  local_8 = (*(int *)(iVar4 + 6) - *(int *)(iVar4 + 1)) - *(int *)((int)param_1 + 1);
  iVar2 = DEFR07_31_OCT_83_0002(iVar4,uVar5);
  local_8 = local_8 - iVar2;
  iVar2 = 0;
  local_6 = 0;
  while( true ) {
    uVar3 = CONCAT11((char)((uint)iVar2 >> 8),0xff);
    DEFI07_31_OCT_83_0002(uVar3,uVar3,local_6,0,iVar4,uVar5);
    if (local_6 == 0) break;
    cVar1 = *(char *)(local_6 + 3);
    iVar2 = CONCAT11((char)((uint)local_6 >> 8),cVar1);
    if (((cVar1 == '\a') || (cVar1 == '\x02')) || (cVar1 == '\x03')) {
      iVar2 = *(int *)(local_6 + 0x14) * *(int *)(local_6 + 0x12) * 2;
      if ((uint)*(byte *)((int)param_1 + 4) == *(uint *)(local_6 + iVar2 + 0x16)) {
        iVar2 = *(int *)(local_6 + 1);
        local_8 = local_8 - iVar2;
      }
    }
  }
  return local_8;
}


// ---- FUN_000f_1951 @ 000f:1951

void FUN_000f_1951(undefined4 param_1,undefined1 *param_2,undefined1 *param_3)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  char cVar3;
  int iVar4;
  undefined1 *puVar5;
  undefined1 *puVar6;
  undefined1 *puVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined1 *local_a;
  undefined2 uStack_8;
  undefined1 *local_6;
  
  uStack_8 = (undefined2)((ulong)param_3 >> 0x10);
  local_a = (undefined1 *)param_3;
  uVar9 = *(undefined2 *)(local_a + 6);
  uVar8 = (undefined2)((ulong)param_2 >> 0x10);
  puVar6 = (undefined1 *)param_2;
  puVar5 = puVar6;
  puVar7 = local_a;
  for (iVar4 = *(int *)(puVar6 + 1); iVar4 != 0; iVar4 = iVar4 + -1) {
    puVar2 = puVar7;
    puVar7 = puVar7 + 1;
    puVar1 = puVar5;
    puVar5 = puVar5 + 1;
    *puVar2 = *puVar1;
  }
  *(undefined2 *)(local_a + 6) = uVar9;
  UTARI2_0002(*(undefined2 *)(local_a + 1),local_a,uStack_8);
  local_6 = (undefined1 *)0x0;
LAB_000f_199c:
  do {
    DEFI07_31_OCT_83_0002(0xff,0xff,local_6,0,puVar6,uVar8);
    if (local_6 == (undefined1 *)0x0) {
      return;
    }
    cVar3 = local_6[3];
    uVar9 = (undefined2)((ulong)param_1 >> 0x10);
    puVar5 = local_6;
    puVar7 = local_a;
    if (((cVar3 != '\a') && (cVar3 != '\x02')) && (cVar3 != '\x03')) goto LAB_000f_19f9;
  } while ((uint)*(byte *)((int)param_1 + 4) ==
           *(uint *)(local_6 + *(int *)(local_6 + 0x14) * *(int *)(local_6 + 0x12) * 2 + 0x16));
  iVar4 = *(int *)(local_6 + 1);
  goto code_r0x000f1a20;
LAB_000f_19f9:
  if ((local_6[3] != '\b') || (local_6[4] != *(char *)((int)param_1 + 4))) {
    iVar4 = *(int *)(local_6 + 1);
code_r0x000f1a20:
    for (; iVar4 != 0; iVar4 = iVar4 + -1) {
      *puVar7 = *puVar5;
      puVar5 = puVar5 + 1;
      puVar7 = puVar7 + 1;
    }
    puVar5 = local_6;
    UTARI2_0002(*(undefined2 *)(local_6 + 1),local_a,uStack_8);
    uStack_8 = 0;
    local_a = puVar5;
  }
  goto LAB_000f_199c;
}


// ---- FUN_000f_1a44 @ 000f:1a44

uint FUN_000f_1a44(undefined4 *param_1,undefined4 param_2)

{
  undefined1 uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined4 *puVar4;
  int iVar5;
  uint uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  int iVar10;
  undefined2 unaff_SS;
  undefined2 local_16;
  undefined2 local_14;
  int local_12;
  undefined4 local_10;
  uint local_c;
  undefined1 local_a [4];
  uint local_6;
  int iStack_4;
  
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  puVar4 = (undefined4 *)param_1;
  if ((((*(char *)((int)puVar4 + 0x17) == '\0') && (*(char *)(puVar4 + 5) == '\0')) ||
      (*(int *)((int)puVar4 + 6) == 0 && *(int *)(puVar4 + 1) == 0)) ||
     (*(char *)((int)puVar4 + 0x16) == '\0')) {
    return 0xfedb;
  }
  uVar8 = (undefined2)((ulong)param_2 >> 0x10);
  iVar5 = (int)param_2;
  FUN_000f_00a3((int)puVar4[1],(int)((ulong)puVar4[1] >> 0x10),iVar5,uVar8);
  FUN_000f_052d(puVar4,uVar7,iVar5,uVar8);
  local_6 = 0;
  iStack_4 = 0;
  local_16 = 0;
  local_c = DEPG02_18_JUL_83_0002(&local_16,unaff_SS,0,0,0,0,0,0,0,0,iVar5,uVar8);
  local_16 = 0;
  local_10 = *(undefined4 *)(iVar5 + 2);
  local_c = DEDLTE_01_JUN_84_138c
                      (0xff,0,0,(int)*param_1,(int)((ulong)*param_1 >> 0x10),(int)puVar4[1],
                       (int)((ulong)puVar4[1] >> 0x10),iVar5,uVar8);
  if (local_c < 0x8000) {
    if (*(char *)(puVar4 + 5) == -1) {
      local_14 = FUN_000f_18b9((int)puVar4[2],(int)((ulong)puVar4[2] >> 0x10),(int)puVar4[1],
                               (int)((ulong)puVar4[1] >> 0x10));
      local_c = DEFR04_16_APR_84_06cf
                          (*(undefined2 *)((int)puVar4[1] + 3),&local_6,unaff_SS,local_a,unaff_SS,
                           local_14,iVar5,uVar8);
      if (0x7fff < local_c) {
LAB_000f_1c22:
        DEPG05_20_JUL_83_0002(local_6,iStack_4,local_a._0_2_,local_a._2_2_,iVar5,uVar8);
        *(undefined2 *)(iVar5 + 0xa4) = 0;
        return 0xfe9c;
      }
      FUN_000f_1951((int)puVar4[2],(int)((ulong)puVar4[2] >> 0x10),(int)puVar4[1],
                    (int)((ulong)puVar4[1] >> 0x10),local_6,iStack_4);
      FUN_000f_17e6(local_6,iStack_4,iVar5,uVar8);
      local_c = DEFR12_12_JUL_83_0002(local_6 + 8,iStack_4,local_6,iStack_4,iVar5,uVar8);
      if ((int)local_c < 0) goto LAB_000f_1c91;
    }
    else {
      local_c = FUN_000f_0fbc(local_c & 0xff00,puVar4,uVar7,iVar5,uVar8);
      if ((int)local_c < 0) goto LAB_000f_1c91;
      uVar9 = (undefined2)((ulong)puVar4[3] >> 0x10);
      iVar2 = (int)puVar4[3];
      uVar3 = DEOB04_12_JUL_83_0002(0,iVar2,uVar9);
      *(undefined2 *)(iVar2 + 7) = uVar3;
      iVar2 = (int)((ulong)puVar4[3] >> 0x10);
      uVar6 = (uint)puVar4[3];
      DEFR08_16_DEC_83_000f
                (local_a,unaff_SS,uVar6,iVar2,(int)puVar4[2],(int)((ulong)puVar4[2] >> 0x10),
                 (int)puVar4[1],(int)((ulong)puVar4[1] >> 0x10),(int)*param_1,
                 (int)((ulong)*param_1 >> 0x10),iVar5,uVar8);
      local_6 = uVar6;
      iStack_4 = iVar2;
      if (iVar2 == 0 && uVar6 == 0) goto LAB_000f_1c22;
    }
    local_c = DEDLTE_01_JUN_84_0e00(3,local_6,iStack_4,iVar5,uVar8);
    if (-1 < (int)local_c) {
      uVar3 = (undefined2)((ulong)local_10 >> 0x10);
      uVar1 = *(undefined1 *)((int)local_10 + 3);
      *(undefined1 *)((int)local_10 + 3) = 1;
      local_c = DEDLTE_01_JUN_84_0e00(4,local_6,iStack_4,iVar5,uVar8);
      *(undefined1 *)((int)local_10 + 3) = uVar1;
      if (local_c < 0x8000) {
        local_12 = *(int *)(iVar5 + 0xa4);
        local_c = DEPG02_18_JUL_83_0002
                            (&local_16,unaff_SS,(int)*param_1,(int)((ulong)*param_1 >> 0x10),
                             local_a._0_2_,local_a._2_2_,(int)puVar4[1],
                             (int)((ulong)puVar4[1] >> 0x10),local_6,iStack_4,iVar5,uVar8);
        if (local_12 == 0) {
          *(undefined2 *)(iVar5 + 0xa4) = 1;
        }
        else {
          *(int *)(iVar5 + 0xa4) = local_12;
        }
        if ((int)local_c < 0) {
          return local_c;
        }
        uVar6 = DEDR09_13_DEC_83_0002(iVar5,uVar8);
        if (0x7fff < uVar6) {
          DEHK07_31_OCT_83_0002(uVar6,iVar5,uVar8);
        }
        iVar10 = (int)((ulong)puVar4[1] >> 0x10);
        iVar2 = (int)puVar4[1];
        if (iVar10 != 0 || iVar2 != 0) {
          DEFR13_24_APR_84_0002(iVar2,iVar10);
          DEFR14_24_APR_84_0002((int)puVar4[1],(int)((ulong)puVar4[1] >> 0x10));
          DEDR12_21_DEC_83_0002(0,(int)puVar4[1],(int)((ulong)puVar4[1] >> 0x10),iVar5,uVar8);
        }
        DEFR13_24_APR_84_0002(local_6,iStack_4);
        DEFR14_24_APR_84_0002(local_6,iStack_4);
        DEDR12_21_DEC_83_0002(0xfffe,local_6,iStack_4,iVar5,uVar8);
        return 2;
      }
    }
  }
LAB_000f_1c91:
  DEPG05_20_JUL_83_0002(local_6,iStack_4,local_a._0_2_,local_a._2_2_,iVar5,uVar8);
  *(undefined2 *)(iVar5 + 0xa4) = 0;
  return local_c;
}


// ---- FUN_000f_1d94 @ 000f:1d94

undefined2 FUN_000f_1d94(undefined4 param_1,undefined4 param_2)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  int iVar5;
  
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  DEDR09_13_DEC_83_0002((int)param_2,uVar3);
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  iVar5 = (int)((ulong)*(undefined4 *)(iVar2 + 4) >> 0x10);
  iVar1 = (int)*(undefined4 *)(iVar2 + 4);
  if (iVar5 != 0 || iVar1 != 0) {
    DEFR13_24_APR_84_0002(iVar1,iVar5);
    DEFR14_24_APR_84_0002
              ((int)*(undefined4 *)(iVar2 + 4),(int)((ulong)*(undefined4 *)(iVar2 + 4) >> 0x10));
    DEDR12_21_DEC_83_0002
              (0xfffe,(int)*(undefined4 *)(iVar2 + 4),
               (int)((ulong)*(undefined4 *)(iVar2 + 4) >> 0x10),(int)param_2,uVar3);
  }
  return 2;
}


// ---- DEBPIN_10_JAN_84_1de7 @ 000f:1de7

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __stdcall16far DEBPIN_10_JAN_84_1de7(undefined4 param_1)

{
  undefined1 *puVar1;
  undefined2 uVar2;
  undefined1 uVar3;
  int iVar4;
  int iVar5;
  undefined1 *puVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  bool bVar8;
  bool bVar9;
  bool bVar10;
  undefined2 local_2b;
  undefined2 local_29;
  undefined2 local_27;
  undefined2 local_25;
  undefined2 local_23;
  undefined2 local_21;
  undefined2 local_1f;
  undefined2 local_1d;
  undefined1 local_17;
  undefined1 local_16;
  undefined1 local_15;
  undefined1 local_14;
  undefined1 local_13;
  uint local_12;
  undefined4 local_10;
  undefined2 *local_c;
  undefined2 local_a;
  undefined4 local_8;
  
  uVar2 = _UNK_000f_0000;
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  local_12 = DECNFG_21_JUN_84_0239(0xbc,_UNK_000f_0000,0x357,0x328,_UNK_000f_0000,iVar4,uVar7);
  bVar10 = SBORROW2(local_12,-1);
  bVar9 = (int)(local_12 + 1) < 0;
  bVar8 = local_12 == 0xffff;
  if (-1 < (int)local_12) {
    local_12 = DECNFG_21_JUN_84_0239(0xba,uVar2,0x357,0x337,uVar2,iVar4,uVar7);
    bVar10 = SBORROW2(local_12,-1);
    bVar9 = (int)(local_12 + 1) < 0;
    bVar8 = local_12 == 0xffff;
    if (-1 < (int)local_12) {
      local_12 = DECNFG_21_JUN_84_0239(0xb8,uVar2,0x357,0x346,uVar2,iVar4,uVar7);
      bVar10 = SBORROW2(local_12,-1);
      bVar9 = (int)(local_12 + 1) < 0;
      bVar8 = local_12 == 0xffff;
    }
  }
  if (bVar8 || bVar10 != bVar9) {
    return;
  }
  *(uint *)0xba = *(uint *)0xba & 0xbfff;
  *(uint *)0xb8 = *(uint *)0xb8 & 0xbfff;
  local_2b = 0;
  local_29 = 0;
  local_27 = 0;
  local_25 = 0;
  local_23 = 0;
  local_21 = 0;
  local_1f = 0x22e;
  local_1d = uVar2;
  local_17 = 0;
  local_16 = 0;
  local_14 = 0;
  local_15 = 0;
  local_13 = 0;
  local_8 = *(undefined4 *)(iVar4 + 2);
  local_a = (undefined2)((ulong)local_8 >> 0x10);
  iVar5 = (int)local_8;
  local_10 = (undefined2 *)CONCAT22(local_a,(undefined2 *)(iVar5 + 0x14));
  local_c = (undefined2 *)(iVar5 + 0x1c);
  *local_c = *local_10;
  *(undefined2 *)(iVar5 + 0x1e) = *(undefined2 *)(iVar5 + 0x16);
  puVar6 = (undefined1 *)0xbe;
  for (iVar5 = 0x170; iVar5 != 0; iVar5 = iVar5 + -1) {
    puVar1 = puVar6;
    puVar6 = puVar6 + 1;
    *puVar1 = 0;
  }
  puVar6 = (undefined1 *)0x0;
  for (iVar5 = 0xb8; iVar5 != 0; iVar5 = iVar5 + -1) {
    puVar1 = puVar6;
    puVar6 = puVar6 + 1;
    *puVar1 = 0;
  }
  puVar6 = (undefined1 *)0x22e;
  for (iVar5 = 0x33; iVar5 != 0; iVar5 = iVar5 + -1) {
    puVar1 = puVar6;
    puVar6 = puVar6 + 1;
    *puVar1 = 0;
  }
  FUN_000f_14ca(&local_2b,unaff_SS);
  do {
    uVar3 = DEINPT_08_MAY_84_0a1c(iVar4,uVar7);
                    /* WARNING: Switch is manually overridden */
    switch(uVar3) {
    default:
      local_12 = 0xfef9;
      break;
    case 1:
      local_12 = FUN_000f_1336(&local_2b,unaff_SS,iVar4,uVar7);
      break;
    case 2:
      local_12 = FUN_000f_1505(&local_2b,unaff_SS,iVar4,uVar7);
      break;
    case 4:
      local_12 = FUN_000f_0ab1(&local_2b,unaff_SS,iVar4,uVar7);
      break;
    case 5:
      local_12 = FUN_000f_080b(&local_2b,unaff_SS,iVar4,uVar7);
      break;
    case 6:
      local_12 = FUN_000f_1a44(&local_2b,unaff_SS,iVar4,uVar7);
      if (1 < (int)local_12) {
        return;
      }
      break;
    case 7:
      FUN_000f_1d94(&local_2b,unaff_SS,iVar4,uVar7);
      return;
    case 9:
      local_12 = FUN_000f_12a8(&local_2b,unaff_SS,iVar4,uVar7);
    }
    if (0x7fff < local_12) {
      DEHK07_31_OCT_83_0002(local_12,iVar4,uVar7);
    }
  } while( true );
}


