// ---- DEFNDT_03_APR_84_0002 @ 002f:0002

undefined2 __stdcall16far
DEFNDT_03_APR_84_0002
          (uint param_1,undefined1 *param_2,undefined1 param_3,char *param_4,undefined4 param_5)

{
  char *pcVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  undefined4 uVar4;
  char *pcVar5;
  undefined1 *puVar6;
  undefined1 *puVar7;
  int iVar8;
  undefined2 uVar9;
  undefined2 unaff_SS;
  undefined1 local_62 [80];
  int local_12;
  undefined4 local_10;
  char *local_c;
  int local_8;
  undefined2 local_6;
  
  uVar4 = *(undefined4 *)((int)param_5 + 2);
  local_6 = (undefined2)((ulong)uVar4 >> 0x10);
  local_8 = (int)uVar4;
  local_c = (char *)*(undefined4 *)(local_8 + 0x76);
  iVar8 = (int)((ulong)local_c >> 0x10);
  if (iVar8 != 0 || (char *)local_c != (char *)0x0) {
    pcVar1 = (char *)local_c + 0xc;
    pcVar1[0] = -1;
    pcVar1[1] = -1;
    local_10 = (char *)0x0;
    puVar7 = local_62;
    for (iVar8 = 0x50; iVar8 != 0; iVar8 = iVar8 + -1) {
      puVar2 = puVar7;
      puVar7 = puVar7 + 1;
      *puVar2 = 0;
    }
    if (0x50 < param_1) {
      param_1 = 0x50;
    }
    puVar6 = (undefined1 *)param_2;
    puVar7 = local_62;
    for (; param_1 != 0; param_1 = param_1 - 1) {
      puVar3 = puVar7;
      puVar7 = puVar7 + 1;
      puVar2 = puVar6;
      puVar6 = puVar6 + 1;
      *puVar3 = *puVar2;
    }
    local_12 = SYML_0099(&local_10,unaff_SS,local_62,unaff_SS,(char *)local_c,
                         (int)((ulong)local_c >> 0x10));
    if (-1 < local_12) {
      uVar9 = (undefined2)((ulong)local_c >> 0x10);
      pcVar5 = (char *)local_c;
      UTARI2_0002(*(undefined2 *)(pcVar5 + 4),(int)local_10,(int)((ulong)local_10 >> 0x10));
      local_10 = (char *)CONCAT22(uVar9,pcVar5);
      if ((((*pcVar5 != -1) || (pcVar5[1] != -1)) || (pcVar5[2] != -1)) || (pcVar5[3] != -1)) {
        UTARI2_0002(param_3,pcVar5,uVar9);
        *param_4 = *pcVar5;
        return 2;
      }
    }
  }
  return 0xfe8d;
}


// ---- DEFNDT_03_APR_84_00e6 @ 002f:00e6

undefined2 __stdcall16far
DEFNDT_03_APR_84_00e6(int *param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  int iVar1;
  undefined2 uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  
  iVar7 = (int)((ulong)param_3 >> 0x10);
  iVar4 = (int)param_3;
  iVar8 = (int)((ulong)param_2 >> 0x10);
  iVar5 = (int)param_2;
  DEWR02_31_OCT_83_0002(iVar5,iVar8,iVar4,iVar7,(int)param_4,(int)((ulong)param_4 >> 0x10));
  if (iVar8 == 0 && iVar5 == 0) {
    uVar2 = 0xfedb;
  }
  else {
    iVar6 = iVar4;
    DEFI07_31_OCT_83_0002(0xff,6,0,0,iVar4,iVar7);
    if ((iVar7 == 0 && iVar6 == 0) || (UTARI2_0002(0x12,iVar6,iVar7), iVar7 == 0 && iVar6 == 0)) {
      uVar2 = 0xfeda;
    }
    else {
      *param_1 = 0;
      iVar3 = 0;
      iVar6 = 0;
      while (iVar1 = iVar4, DEFI07_31_OCT_83_0002(0xff,1,iVar3,iVar6,iVar4,iVar7), iVar3 = iVar1,
            iVar7 != iVar8 || iVar3 != iVar5) {
        *param_1 = *param_1 + 1;
        iVar6 = iVar7;
      }
      uVar2 = 2;
    }
  }
  return uVar2;
}


// ---- DEFNDT_03_APR_84_01a7 @ 002f:01a7

int __stdcall16far
DEFNDT_03_APR_84_01a7(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  undefined2 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  int iVar6;
  int iVar7;
  undefined2 uVar8;
  undefined2 unaff_SS;
  undefined1 local_3a [20];
  byte local_26;
  undefined1 local_25;
  int local_24;
  int local_22;
  undefined2 local_20;
  int local_1e;
  int local_1c;
  int iStack_1a;
  int local_18;
  int iStack_16;
  int local_14;
  int iStack_12;
  undefined4 local_10;
  int local_c;
  int iStack_a;
  int local_8;
  int iStack_6;
  
  uVar5 = (undefined2)((ulong)param_4 >> 0x10);
  iVar2 = (int)param_4;
  local_10 = *(undefined4 *)(iVar2 + 2);
  iVar6 = (int)((ulong)local_10 >> 0x10);
  iVar4 = (int)local_10;
  iVar7 = (int)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  DEWR02_31_OCT_83_0002(iVar4 + 0x20,iVar6,iVar3,iVar7,iVar2,uVar5);
  if (iVar6 == 0 && iVar4 == 0) {
    local_1e = -0x13e;
  }
  else {
    local_14 = iVar4;
    iStack_12 = iVar6;
    UTARI2_0002(*(int *)(iVar4 + 1) + -0x21,iVar4,iVar6);
    local_8 = iVar4;
    iStack_6 = iVar6;
    UTARI2_0002(0xe,iVar4,iVar6);
    _local_c = CONCAT22(iVar6,iVar4);
    DEFI07_31_OCT_83_0002(0xff,6,0,0,iVar3,iVar7);
    if ((iVar7 == 0 && iVar3 == 0) ||
       (local_1c = iVar3, iStack_1a = iVar7, UTARI2_0002(0x12,iVar3,iVar7),
       iStack_1a == 0 && local_1c == 0)) {
      local_1e = -0x126;
    }
    else {
      local_20 = 0x14;
      local_18 = iVar3;
      iStack_16 = iVar7;
      DEEX02_12_JUL_83_0002
                (&local_20,unaff_SS,local_3a,unaff_SS,(int)param_2,(int)((ulong)param_2 >> 0x10));
      uVar8 = (undefined2)((ulong)param_3 >> 0x10);
      iVar3 = (int)param_3;
      iVar4 = *(int *)(iVar3 + 8) * 0xe;
      if (((*(char *)(local_18 + iVar4 + 4) == '\x05') &&
          (*(char *)(local_18 + iVar4 + 0xb) != '\x05')) ||
         (*(char *)(local_18 + *(int *)(iVar3 + 8) * 0xe + 4) == '\x06')) {
        *(undefined1 *)(local_18 + *(int *)(iVar3 + 8) * 0xe + 4) = 6;
        local_24 = *(int *)(local_14 + 10);
        local_22 = *(undefined2 *)(local_14 + 0xc);
        uVar1 = DEWR03_20_JUL_83_0002(&local_24,unaff_SS,local_14,iStack_12);
        local_25 = (undefined1)uVar1;
        uVar1 = DEWR04_14_JUN_84_0002(uVar1);
        local_25 = (undefined1)uVar1;
        local_1e = DEFNDT_03_APR_84_0002
                             (local_20,local_3a,unaff_SS,uVar1,&local_26,unaff_SS,iVar2,uVar5);
        if (local_1e == 2) {
          *(uint *)(local_8 + 0xc) = (uint)local_26;
        }
        if (local_26 == 0xff) {
          local_1e = -0x13e;
        }
      }
      iVar4 = *(int *)(iVar3 + 8) * 0xe;
      if (((*(char *)(local_18 + iVar4 + 4) != '\x05') &&
          (*(char *)(local_18 + iVar4 + 0xb) == '\x05')) ||
         (*(char *)(local_18 + *(int *)(iVar3 + 8) * 0xe + 0xb) == '\x06')) {
        *(undefined1 *)(local_18 + *(int *)(iVar3 + 8) * 0xe + 0xb) = 6;
        local_24 = *(int *)(local_14 + 10) + 1;
        local_22 = *(int *)(local_14 + 0xc) + 1;
        uVar8 = DEWR03_20_JUL_83_0002(&local_24,unaff_SS,local_14,iStack_12);
        local_25 = (undefined1)uVar8;
        local_1e = DEFNDT_03_APR_84_0002
                             (local_20,local_3a,unaff_SS,uVar8,&local_26,unaff_SS,iVar2,uVar5);
        if (local_1e == 2) {
          *(uint *)((int)_local_c + 0xc) = (uint)local_26;
        }
        if (local_26 == 0xff) {
          local_1e = -0x13e;
        }
      }
    }
  }
  return local_1e;
}


// ---- DEFNDT_03_APR_84_03d1 @ 002f:03d1

undefined2 __stdcall16far
DEFNDT_03_APR_84_03d1(undefined2 param_1,undefined2 param_2,undefined4 param_3,undefined4 param_4)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  undefined2 uVar7;
  int iVar8;
  int iVar9;
  int local_1c;
  
  uVar1 = *(undefined4 *)((int)param_4 + 2);
  iVar6 = (int)((ulong)uVar1 >> 0x10);
  iVar4 = (int)uVar1;
  DEEX02_12_JUL_83_0002();
  iVar2 = DEFNDT_03_APR_84_0002();
  iVar3 = (int)param_3;
  uVar7 = (undefined2)((ulong)param_3 >> 0x10);
  if (iVar2 != 2) {
    *(undefined1 *)(iVar3 + 5) = 0;
    return 2;
  }
  DEWR02_31_OCT_83_0002();
  if (iVar6 != 0 || iVar4 != 0) {
    iVar8 = (int)((ulong)*(undefined4 *)(iVar3 + 0xc) >> 0x10);
    iVar2 = (int)*(undefined4 *)(iVar3 + 0xc);
    DEFI07_31_OCT_83_0002();
    if ((iVar8 == 0 && iVar2 == 0) || (iVar5 = iVar2, UTARI2_0002(), iVar8 == 0 && iVar2 == 0)) {
      return 0xfeda;
    }
    local_1c = 0;
    iVar2 = (int)*(undefined4 *)(iVar3 + 0xc);
    iVar9 = (int)((ulong)*(undefined4 *)(iVar3 + 0xc) >> 0x10);
    while (DEFI07_31_OCT_83_0002(), iVar9 != iVar6 || iVar2 != iVar4) {
      local_1c = local_1c + 1;
      iVar2 = (int)*(undefined4 *)(iVar3 + 0xc);
      iVar9 = (int)((ulong)*(undefined4 *)(iVar3 + 0xc) >> 0x10);
    }
    if ((((*(char *)(iVar5 + local_1c * 0xe + 4) == '\x05') &&
         (*(char *)(iVar5 + local_1c * 0xe + 0xb) != '\x05')) ||
        ((*(char *)(iVar5 + local_1c * 0xe + 4) != '\x05' &&
         (*(char *)(iVar5 + local_1c * 0xe + 0xb) == '\x05')))) ||
       ((*(char *)(iVar5 + local_1c * 0xe + 4) == '\x06' ||
        (*(char *)(iVar5 + local_1c * 0xe + 0xb) == '\x06')))) {
      *(int *)(iVar3 + 8) = local_1c;
      *(undefined1 *)(iVar3 + 5) = 0xff;
      return 2;
    }
  }
  return 0xfec2;
}


// ---- DEFNDT_03_APR_84_0556 @ 002f:0556

undefined2 __stdcall16far DEFNDT_03_APR_84_0556(undefined4 param_1,undefined4 param_2)

{
  uint uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  undefined2 uVar7;
  int iVar8;
  int iVar9;
  uint local_12;
  
  iVar6 = (int)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  iVar3 = iVar2;
  DEFI07_31_OCT_83_0002(0xff,6,0,0,iVar2,iVar6);
  if ((iVar6 != 0 || iVar3 != 0) &&
     (iVar4 = iVar3, UTARI2_0002(0x12,iVar3,iVar6), iVar6 != 0 || iVar3 != 0)) {
    local_12 = 0;
    iVar5 = iVar2;
    iVar8 = 0;
    iVar9 = 0;
    while ((DEFI07_31_OCT_83_0002(0xff,1,iVar8,iVar9,iVar2,iVar6),
           local_12 < *(uint *)(iVar3 + 0x10) || (iVar6 != 0 || iVar5 != 0))) {
      iVar8 = local_12 * 0xe;
      uVar7 = (undefined2)((ulong)param_2 >> 0x10);
      if (*(char *)(iVar4 + iVar8 + 4) == '\x06') {
        *(undefined1 *)(iVar4 + iVar8 + 4) = 5;
        DEWR07_20_JUL_83_0002
                  (CONCAT11((char)((uint)iVar8 >> 8),0xff),local_12,iVar2,iVar6,(int)param_2,uVar7);
      }
      uVar1 = local_12 * 0xe;
      if (*(char *)(iVar4 + uVar1 + 0xb) == '\x06') {
        *(undefined1 *)(iVar4 + uVar1 + 0xb) = 5;
        DEWR07_20_JUL_83_0002(uVar1 & 0xff00,local_12,iVar2,iVar6,(int)param_2,uVar7);
      }
      local_12 = local_12 + 1;
      iVar8 = iVar5;
      iVar9 = iVar6;
    }
    return 2;
  }
  return 0xfeda;
}


// ---- DEFNDT_03_APR_84_0653 @ 002f:0653

undefined2 __stdcall16far DEFNDT_03_APR_84_0653(undefined1 *param_1,undefined4 param_2)

{
  undefined4 uVar1;
  int iVar2;
  uint uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  undefined4 local_14;
  undefined1 *local_10;
  undefined2 uStack_e;
  undefined4 local_c;
  int local_8;
  undefined2 local_6;
  
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  local_c = *(undefined4 *)((int)param_2 + 0x24);
  uVar5 = (undefined2)((ulong)local_c >> 0x10);
  iVar2 = (int)local_c;
  uVar1 = *(undefined4 *)((int)param_2 + 2);
  local_6 = (undefined2)((ulong)uVar1 >> 0x10);
  local_8 = (int)uVar1;
  uStack_e = (undefined2)((ulong)*(undefined4 *)(local_8 + 0x7a) >> 0x10);
  local_10 = (undefined1 *)(undefined1 *)*(undefined4 *)(local_8 + 0x7a);
  *(undefined2 *)(local_10 + 0xc) = 0xffff;
  local_14 = 0;
  uVar3 = SYML_0090(&local_14,unaff_SS,*(undefined2 *)(iVar2 + 2),*(undefined2 *)(iVar2 + 2),
                    iVar2 + *(int *)(iVar2 + 6) + 8,uVar5,local_10,uStack_e);
  uVar4 = uStack_e;
  if (uVar3 < 0x8000) {
    UTARI2_0002(*(undefined2 *)(local_10 + 4),(int)local_14,(int)((ulong)local_14 >> 0x10));
    *param_1 = *local_10;
    uVar4 = 2;
  }
  else {
    uVar4 = 0xfe8c;
  }
  return uVar4;
}


// ---- DEFNDT_03_APR_84_06ee @ 002f:06ee

void __stdcall16far DEFNDT_03_APR_84_06ee(int param_1,undefined2 param_2,undefined4 param_3)

{
  undefined4 uVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  undefined2 uVar6;
  undefined1 local_22 [20];
  int local_e;
  undefined1 local_c [2];
  undefined2 local_a;
  int local_8;
  undefined2 uStack_6;
  
  uVar2 = DAT_002f_0000;
  uVar4 = (undefined2)((ulong)param_3 >> 0x10);
  uVar1 = *(undefined4 *)((int)param_3 + 2);
  uStack_6 = (undefined2)((ulong)uVar1 >> 0x10);
  local_8 = (int)uVar1;
  if ((*(char *)(local_8 + 3) == '\x01') && ((char)param_2 != -1)) {
    local_a = 0x14;
    local_e = DEEX24_23_SEP_83_0002(&local_a,unaff_SS,local_22,unaff_SS,param_2,(int)param_3,uVar4);
    if (-1 < local_e) {
      local_e = GIOL_002d(local_22,unaff_SS,local_c,unaff_SS,local_a,
                          (int)*(undefined4 *)(local_8 + 0x6a),
                          (int)((ulong)*(undefined4 *)(local_8 + 0x6a) >> 0x10));
      if (param_1 == -1) {
        uVar5 = (undefined2)((ulong)*(undefined4 *)(local_8 + 0x6a) >> 0x10);
        uVar3 = (undefined2)*(undefined4 *)(local_8 + 0x6a);
        uVar6 = 7;
        uVar4 = 6;
      }
      else {
        uVar5 = (undefined2)((ulong)*(undefined4 *)(local_8 + 0x6a) >> 0x10);
        uVar3 = (undefined2)*(undefined4 *)(local_8 + 0x6a);
        uVar6 = 6;
        uVar4 = 0;
      }
      local_e = GIOL_002d(uVar4,uVar2,local_c,unaff_SS,uVar6,uVar3,uVar5);
      GIOL_002d(0xd,uVar2,local_c,unaff_SS,2,(int)*(undefined4 *)(local_8 + 0x6a),
                (int)((ulong)*(undefined4 *)(local_8 + 0x6a) >> 0x10));
    }
  }
  return;
}


// ---- DEFNDT_03_APR_84_07be @ 002f:07be

void __stdcall16far
DEFNDT_03_APR_84_07be
          (char param_1,int param_2,undefined2 param_3,undefined2 param_4,undefined4 param_5,
          undefined4 param_6)

{
  int iVar1;
  int iVar2;
  
  while( true ) {
    iVar2 = (int)((ulong)param_5 >> 0x10);
    iVar1 = (int)param_5;
    DEFI07_31_OCT_83_0002(param_3,param_4,iVar1,iVar2,(int)param_6,(int)((ulong)param_6 >> 0x10));
    param_5 = CONCAT22(iVar2,iVar1);
    if (iVar2 == 0 && iVar1 == 0) {
      return;
    }
    iVar1 = *(int *)(iVar1 + *(int *)(iVar1 + 0x14) * *(int *)(iVar1 + 0x12) * 2 + 0x16);
    if ((param_1 == '\0') && (iVar1 == -1)) break;
    if (((param_1 == -1) && (iVar1 != -1)) && ((param_2 == iVar1 || (param_2 == -1)))) {
      return;
    }
  }
  return;
}


// ---- DEFNDT_03_APR_84_0838 @ 002f:0838

void __stdcall16far
DEFNDT_03_APR_84_0838
          (undefined2 param_1,undefined2 param_2,undefined2 *param_3,char param_4,undefined2 param_5
          ,undefined2 param_6,undefined4 param_7,undefined4 param_8)

{
  undefined4 uVar1;
  char cVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  int local_8;
  
  uVar3 = (undefined2)((ulong)param_8 >> 0x10);
  uVar1 = *(undefined4 *)((int)param_8 + 2);
  local_8 = 0;
  while( true ) {
    uVar4 = (undefined2)((ulong)param_7 >> 0x10);
    DEFNDT_03_APR_84_07be(param_1,param_2,param_5,param_6,local_8,0,(int)param_7,uVar4);
    if (local_8 == 0) break;
    cVar2 = DEFI06_01_MAY_84_019c(((undefined2 *)param_3)[1],*param_3,(int)param_8,uVar3,local_8,0);
    if (cVar2 == -1) {
      return;
    }
  }
  if ((param_4 != -1) && (*(char *)((int)uVar1 + 3) == '\x01')) {
    return;
  }
  DEFNDT_03_APR_84_07be(param_1,param_2,param_5,param_6,0,0,(int)param_7,uVar4);
  return;
}


// ---- DEFNDT_03_APR_84_08e0 @ 002f:08e0

undefined2 __stdcall16far
DEFNDT_03_APR_84_08e0(uint *param_1,int *param_2,undefined4 param_3,undefined4 param_4)

{
  int iVar1;
  undefined2 uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  uint local_12;
  
  iVar5 = (int)((ulong)param_3 >> 0x10);
  iVar1 = (int)param_3;
  UTARI2_0002(*(undefined2 *)(iVar1 + 1),iVar1,iVar5);
  iVar3 = iVar1;
  DECT01_14_JUL_83_0002(*(undefined2 *)(iVar1 + 0xe),(int)param_4,(int)((ulong)param_4 >> 0x10));
  if (iVar5 == 0 && iVar3 == 0) {
    uVar2 = 0xfe9c;
  }
  else {
    iVar4 = iVar3;
    UTARI2_0002(0xc,iVar3,iVar5);
    for (local_12 = 0; local_12 < *(uint *)(iVar3 + 4); local_12 = local_12 + 1) {
      if ((*(int *)(iVar1 + 10) + *(int *)(iVar4 + local_12 * 0x13) == *param_2) &&
         (*(int *)(iVar1 + 0xc) + *(int *)(iVar4 + local_12 * 0x13 + 2) == ((int *)param_2)[1])) {
        *param_1 = local_12;
        return 2;
      }
    }
    uVar2 = 0xfedb;
  }
  return uVar2;
}


