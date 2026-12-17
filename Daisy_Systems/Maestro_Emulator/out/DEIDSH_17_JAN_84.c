// ---- DEIDSH_17_JAN_84_0002 @ 0045:0002

undefined2 __stdcall16far DEIDSH_17_JAN_84_0002(undefined4 param_1)

{
  undefined4 uVar1;
  undefined2 uVar2;
  uint uVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  undefined1 local_2e [24];
  uint local_16;
  undefined1 local_14;
  undefined1 local_13;
  undefined2 local_12;
  undefined2 local_10;
  undefined2 local_e;
  undefined2 local_c;
  undefined2 local_a;
  undefined1 *local_8;
  
  uVar2 = DAT_0045_0000;
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  if (*(char *)((int)param_1 + 0x118) != -1) {
    uVar1 = *(undefined4 *)((int)param_1 + 2);
    uVar5 = (undefined2)((ulong)uVar1 >> 0x10);
    iVar4 = (int)uVar1;
    local_8 = local_2e;
    uVar3 = SYSL_0009(*(undefined2 *)(iVar4 + 0x4a),1,0x1f,0,&local_8,unaff_SS);
    if (0x7fff < uVar3) {
      return 0xfe73;
    }
    local_14 = *(undefined1 *)(iVar4 + 0x58);
    local_13 = *(undefined1 *)(iVar4 + 0x59);
    local_12 = 0xd;
    local_10 = 0;
    local_e = uVar2;
    local_c = 0x1a;
    local_a = uVar2;
    iVar4 = SYSL_0012(local_2e,unaff_SS,*(undefined2 *)(iVar4 + 0x52));
    if ((iVar4 < 0) || (0x7fff < local_16)) {
      return 0xfe69;
    }
  }
  return 2;
}


// ---- FUN_0045_00ac @ 0045:00ac

undefined2 FUN_0045_00ac(undefined4 param_1,undefined1 param_2,int param_3,undefined4 *param_4)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  uint uVar3;
  int iVar4;
  undefined1 *puVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  
  uVar6 = (undefined2)((ulong)*param_4 >> 0x10);
  puVar2 = (undefined1 *)(undefined1 *)*param_4;
  puVar5 = puVar2;
  for (; param_3 != 0; param_3 = param_3 + -1) {
    puVar1 = puVar5;
    puVar5 = puVar5 + 1;
    *puVar1 = 0;
  }
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  uVar3 = SYSL_0009(*(undefined2 *)(iVar4 + 0x4a),1,param_2,0,(undefined4 *)param_4,
                    (int)((ulong)param_4 >> 0x10));
  if (uVar3 < 0x8000) {
    puVar2[0x1a] = *(undefined1 *)(iVar4 + 0x58);
    puVar2[0x1b] = *(undefined1 *)(iVar4 + 0x59);
    uVar6 = 2;
  }
  else {
    uVar6 = 0xfe73;
  }
  return uVar6;
}


// ---- DEIDSH_17_JAN_84_0114 @ 0045:0114

uint __stdcall16far DEIDSH_17_JAN_84_0114(undefined1 *param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  byte *pbVar3;
  byte *pbVar4;
  uint uVar5;
  int iVar6;
  int iVar7;
  undefined1 *puVar8;
  undefined1 *puVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 unaff_SS;
  undefined1 local_4d [24];
  uint local_35;
  undefined1 local_31 [16];
  undefined2 local_21;
  undefined2 local_1f;
  undefined1 local_1d;
  undefined2 local_1c;
  undefined2 local_1a;
  undefined2 local_18;
  undefined2 local_16;
  undefined2 local_14;
  undefined2 local_12;
  undefined2 local_10;
  uint local_e;
  undefined1 *local_c;
  
  uVar10 = (undefined2)((ulong)param_2 >> 0x10);
  iVar7 = (int)param_2;
  if (*(char *)(iVar7 + 0x118) != -1) {
    pbVar3 = (byte *)*(undefined4 *)(iVar7 + 2);
    uVar11 = (undefined2)((ulong)pbVar3 >> 0x10);
    pbVar4 = (byte *)pbVar3;
    _local_c = (undefined1 *)CONCAT22(unaff_SS,local_4d);
    local_e = FUN_0045_00ac(pbVar4,uVar11,0x26,0x3f,&local_c,unaff_SS);
    if (0x7fff < local_e) {
      return local_e;
    }
    puVar9 = local_31;
    puVar8 = (undefined1 *)param_1;
    for (iVar6 = 0x23; iVar6 != 0; iVar6 = iVar6 + -1) {
      puVar2 = puVar9;
      puVar9 = puVar9 + 1;
      puVar1 = puVar8;
      puVar8 = puVar8 + 1;
      *puVar2 = *puVar1;
    }
    local_1f = (undefined2)((ulong)*(undefined4 *)(pbVar4 + 0x82) >> 0x10);
    local_21 = (undefined2)*(undefined4 *)(pbVar4 + 0x82);
    local_1d = *(undefined1 *)(iVar7 + 0xe8);
    if ((*pbVar3 & 1) == 0) {
      local_1a = 8;
      local_18 = 0xffff;
      local_14 = 0x7f86;
      local_12 = 8;
      local_10 = 0x60;
    }
    else {
      local_1a = 0x10;
      local_18 = 8;
      local_14 = 0x7fe6;
      local_12 = 0x10;
      local_10 = 8;
    }
    local_16 = 0;
    local_1c = 0xffff;
    uVar5 = SYSL_0012((undefined1 *)_local_c,(int)((ulong)_local_c >> 0x10),
                      *(undefined2 *)(pbVar4 + 0x52));
    if (0x7fff < uVar5) {
      return 0xfe69;
    }
    if (0x7fff < local_35) {
      return 0xfe68;
    }
  }
  return 2;
}


// ---- DEIDSH_17_JAN_84_021e @ 0045:021e

int __stdcall16far DEIDSH_17_JAN_84_021e(char param_1,undefined4 param_2)

{
  int iVar1;
  int iVar2;
  uint uVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  undefined1 *local_36;
  undefined1 local_2e [24];
  uint local_16;
  undefined2 local_12;
  int local_10;
  undefined2 local_e;
  undefined2 local_c;
  undefined2 local_a;
  undefined2 local_8;
  undefined2 local_6;
  
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  iVar4 = (int)param_2;
  if (*(char *)(iVar4 + 0x118) != -1) {
    uVar6 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 2) >> 0x10);
    iVar1 = (int)*(undefined4 *)(iVar4 + 2);
    _local_36 = (undefined1 *)CONCAT22(unaff_SS,local_2e);
    iVar2 = FUN_0045_00ac(iVar1,uVar6,0x27,0x2a,&local_36,unaff_SS);
    if (iVar2 < 0) {
      return iVar2;
    }
    local_a = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0x74) >> 0x10);
    local_c = (undefined2)*(undefined4 *)(iVar4 + 0x74);
    local_6 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0x88) >> 0x10);
    local_8 = (undefined2)*(undefined4 *)(iVar4 + 0x88);
    if (param_1 == -1) {
      local_12 = 0;
      local_10 = 0;
      local_e = 0;
    }
    else {
      local_12 = DEFRTB_30_MAY_84_035e(iVar4,uVar5);
      DEFRTB_30_MAY_84_0381(iVar4,uVar5);
      local_10 = iVar4;
      local_e = uVar5;
    }
    uVar3 = SYSL_0012((undefined1 *)_local_36,(int)((ulong)_local_36 >> 0x10),
                      *(undefined2 *)(iVar1 + 0x52));
    if (0x7fff < uVar3) {
      return -0x197;
    }
    if (0x7fff < local_16) {
      return -0x198;
    }
  }
  return 2;
}


// ---- DEIDSH_17_JAN_84_02e7 @ 0045:02e7

int __stdcall16far DEIDSH_17_JAN_84_02e7(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 unaff_SS;
  undefined2 local_29;
  undefined2 local_27;
  undefined2 local_25;
  undefined2 local_23;
  undefined2 local_21;
  undefined2 local_1f;
  undefined2 local_1d;
  undefined2 local_1b;
  int local_6;
  
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(char *)(iVar1 + 0x118) != -1) {
    local_29 = *(undefined2 *)(iVar1 + 0x11a);
    local_27 = *(undefined2 *)(iVar1 + 0x11c);
    local_25 = *(undefined2 *)(iVar1 + 0x11e);
    local_23 = *(undefined2 *)(iVar1 + 0x120);
    local_21 = 0;
    local_1f = 0;
    local_1d = *(undefined2 *)(iVar1 + 0x122);
    local_1b = *(undefined2 *)(iVar1 + 0x124);
    local_6 = DEIDSH_17_JAN_84_0002(iVar1,uVar2);
    if (local_6 < 0) {
      return local_6;
    }
    local_6 = DEIDSH_17_JAN_84_0114(&local_29,unaff_SS,iVar1,uVar2);
    if (local_6 < 0) {
      return local_6;
    }
    iVar1 = DEIDSH_17_JAN_84_021e(0xff,iVar1,uVar2);
    if (iVar1 < 0) {
      return iVar1;
    }
  }
  return 2;
}


// ---- DEIDSH_17_JAN_84_037f @ 0045:037f

int __stdcall16far DEIDSH_17_JAN_84_037f(undefined4 param_1)

{
  int iVar1;
  uint uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  undefined1 *local_36;
  undefined1 local_32 [24];
  uint local_1a;
  undefined2 local_16;
  int local_14;
  undefined2 local_12;
  undefined2 local_10;
  undefined2 local_e;
  undefined2 local_c;
  undefined2 local_a;
  int local_8;
  undefined2 uStack_6;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  if (*(char *)(iVar3 + 0x118) != -1) {
    uStack_6 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 2) >> 0x10);
    local_8 = (int)*(undefined4 *)(iVar3 + 2);
    local_36 = local_32;
    iVar1 = FUN_0045_00ac(local_8,uStack_6,0x28,0x2a,&local_36,unaff_SS);
    if (iVar1 < 0) {
      return iVar1;
    }
    local_16 = DEFRTB_30_MAY_84_035e(iVar3,uVar4);
    iVar1 = iVar3;
    DEFRTB_30_MAY_84_0381(iVar3,uVar4);
    local_e = (undefined2)((ulong)*(undefined4 *)(iVar3 + 0x74) >> 0x10);
    local_10 = (undefined2)*(undefined4 *)(iVar3 + 0x74);
    local_a = (undefined2)((ulong)*(undefined4 *)(iVar3 + 0x88) >> 0x10);
    local_c = (undefined2)*(undefined4 *)(iVar3 + 0x88);
    local_14 = iVar1;
    local_12 = uVar4;
    uVar2 = SYSL_0012(local_36,unaff_SS,*(undefined2 *)(local_8 + 0x52));
    if (0x7fff < uVar2) {
      return -0x197;
    }
    if (0x7fff < local_1a) {
      return -0x198;
    }
  }
  return 2;
}


// ---- DEIDSH_17_JAN_84_0430 @ 0045:0430

int __stdcall16far DEIDSH_17_JAN_84_0430(undefined4 param_1,undefined4 param_2)

{
  undefined4 uVar1;
  int iVar2;
  uint uVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  undefined1 *local_2c;
  undefined1 local_28 [24];
  uint local_10;
  undefined2 local_c;
  undefined2 local_a;
  int local_8;
  undefined2 uStack_6;
  
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  if (*(char *)((int)param_2 + 0x118) != -1) {
    uVar1 = *(undefined4 *)((int)param_2 + 2);
    uStack_6 = (undefined2)((ulong)uVar1 >> 0x10);
    local_8 = (int)uVar1;
    local_2c = local_28;
    iVar2 = FUN_0045_00ac(local_8,uStack_6,0x2b,0x20,&local_2c,unaff_SS);
    if (iVar2 < 0) {
      return iVar2;
    }
    local_a = (undefined2)((ulong)param_1 >> 0x10);
    local_c = (undefined2)param_1;
    uVar3 = SYSL_0012(local_2c,unaff_SS,*(undefined2 *)(local_8 + 0x52));
    if (0x7fff < uVar3) {
      return -0x197;
    }
    if (0x7fff < local_10) {
      return -0x198;
    }
  }
  return 2;
}


// ---- DEIDSH_17_JAN_84_04af @ 0045:04af

int __stdcall16far
DEIDSH_17_JAN_84_04af
          (undefined4 param_1,int param_2,undefined2 param_3,char param_4,undefined4 param_5)

{
  int iVar1;
  uint uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  undefined1 local_39 [24];
  uint local_21;
  undefined1 local_1d;
  undefined2 local_1c;
  int local_1a;
  undefined2 local_18;
  undefined2 local_16;
  int local_14;
  undefined4 local_10;
  undefined1 *local_c;
  
  uVar4 = (undefined2)((ulong)param_5 >> 0x10);
  iVar3 = (int)param_5;
  if ((*(char *)(iVar3 + 0x118) == -1) || (param_2 == 0)) {
    local_14 = 2;
  }
  else {
    uVar5 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 2) >> 0x10);
    iVar1 = (int)*(undefined4 *)(iVar3 + 2);
    _local_c = (undefined1 *)CONCAT22(unaff_SS,local_39);
    local_14 = FUN_0045_00ac(iVar1,uVar5,0x29,0x25,&local_c,unaff_SS);
    if (-1 < local_14) {
      if (param_4 == '\0') {
        uVar2 = SYSL_0087(0,param_2 << 1,0,&local_10,unaff_SS);
        if (0x7fff < uVar2) {
          return -0x179;
        }
        DEFRTB_30_MAY_84_058f
                  ((int)local_10,(int)((ulong)local_10 >> 0x10),param_2,(int)param_1,
                   (int)((ulong)param_1 >> 0x10),iVar3,uVar4);
        local_1d = 0;
      }
      else {
        local_10 = param_1;
        local_1d = 0x80;
      }
      local_1c = param_3;
      local_1a = param_2;
      local_16 = (undefined2)((ulong)local_10 >> 0x10);
      local_18 = (undefined2)local_10;
      local_14 = 2;
      uVar2 = SYSL_0012((undefined1 *)_local_c,(int)((ulong)_local_c >> 0x10),
                        *(undefined2 *)(iVar1 + 0x52));
      if (0x7fff < uVar2) {
        local_14 = -0x197;
      }
      if ((0x7fff < local_21) && (1 < local_14)) {
        local_14 = -0x198;
      }
      if (((param_4 == '\0') &&
          (uVar2 = SYSL_0090((int)local_10,(int)((ulong)local_10 >> 0x10)), 0x7fff < uVar2)) &&
         (1 < local_14)) {
        local_14 = -0x136;
      }
    }
  }
  return local_14;
}


// ---- DEIDSH_17_JAN_84_05c3 @ 0045:05c3

int __stdcall16far
DEIDSH_17_JAN_84_05c3
          (undefined4 param_1,int param_2,undefined2 param_3,char param_4,undefined4 param_5)

{
  int iVar1;
  uint uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  undefined1 local_39 [24];
  uint local_21;
  undefined1 local_1d;
  undefined2 local_1c;
  int local_1a;
  undefined2 local_18;
  undefined2 local_16;
  int local_14;
  undefined4 local_10;
  undefined1 *local_c;
  
  uVar4 = (undefined2)((ulong)param_5 >> 0x10);
  iVar3 = (int)param_5;
  if ((*(char *)(iVar3 + 0x118) == -1) || (param_2 == 0)) {
    local_14 = 2;
  }
  else {
    uVar5 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 2) >> 0x10);
    iVar1 = (int)*(undefined4 *)(iVar3 + 2);
    _local_c = (undefined1 *)CONCAT22(unaff_SS,local_39);
    local_14 = FUN_0045_00ac(iVar1,uVar5,0x2a,0x25,&local_c,unaff_SS);
    if (-1 < local_14) {
      if (param_4 == '\0') {
        uVar2 = SYSL_0087(0,param_2 << 1,0,&local_10,unaff_SS);
        if (0x7fff < uVar2) {
          return -0x179;
        }
        DEFRTB_30_MAY_84_058f
                  ((int)local_10,(int)((ulong)local_10 >> 0x10),param_2,(int)param_1,
                   (int)((ulong)param_1 >> 0x10),iVar3,uVar4);
        local_1d = 0;
      }
      else {
        local_10 = param_1;
        local_1d = 0x80;
      }
      local_1c = param_3;
      local_1a = param_2;
      local_16 = (undefined2)((ulong)local_10 >> 0x10);
      local_18 = (undefined2)local_10;
      local_14 = 2;
      uVar2 = SYSL_0012((undefined1 *)_local_c,(int)((ulong)_local_c >> 0x10),
                        *(undefined2 *)(iVar1 + 0x52));
      if (0x7fff < uVar2) {
        local_14 = -0x197;
      }
      if ((0x7fff < local_21) && (1 < local_14)) {
        local_14 = -0x198;
      }
      if (((param_4 == '\0') &&
          (uVar2 = SYSL_0090((int)local_10,(int)((ulong)local_10 >> 0x10)), 0x7fff < uVar2)) &&
         (1 < local_14)) {
        local_14 = -0x136;
      }
    }
  }
  return local_14;
}


// ---- DEIDSH_17_JAN_84_06d7 @ 0045:06d7

undefined2 __stdcall16far DEIDSH_17_JAN_84_06d7(undefined4 param_1)

{
  undefined2 uVar1;
  
  uVar1 = (undefined2)((ulong)param_1 >> 0x10);
  if (*(char *)((int)param_1 + 0x118) == -1) {
    uVar1 = 2;
  }
  else {
    uVar1 = DEIDSH_17_JAN_84_05c3(0,0,0xffff,0x7ffe,1,(int)param_1,uVar1);
  }
  return uVar1;
}


// ---- DEIDSH_17_JAN_84_0711 @ 0045:0711

int __stdcall16far
DEIDSH_17_JAN_84_0711
          (undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
          undefined4 param_5)

{
  undefined4 uVar1;
  int iVar2;
  uint uVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  undefined1 *local_30;
  undefined1 local_2c [24];
  uint local_14;
  undefined2 local_10;
  undefined2 local_e;
  undefined2 local_c;
  undefined2 local_a;
  int local_8;
  undefined2 uStack_6;
  
  uVar4 = (undefined2)((ulong)param_5 >> 0x10);
  if (*(char *)((int)param_5 + 0x118) != -1) {
    uVar1 = *(undefined4 *)((int)param_5 + 2);
    uStack_6 = (undefined2)((ulong)uVar1 >> 0x10);
    local_8 = (int)uVar1;
    local_30 = local_2c;
    iVar2 = FUN_0045_00ac(local_8,uStack_6,0x2d,0x24,&local_30,unaff_SS);
    if (iVar2 < 0) {
      return iVar2;
    }
    local_10 = param_4;
    local_e = param_3;
    local_c = param_1;
    local_a = param_2;
    uVar3 = SYSL_0012(local_30,unaff_SS,*(undefined2 *)(local_8 + 0x52));
    if (0x7fff < uVar3) {
      return -0x197;
    }
    if (0x7fff < local_14) {
      return -0x198;
    }
  }
  return 2;
}


// ---- DEIDSH_17_JAN_84_079f @ 0045:079f

int __stdcall16far DEIDSH_17_JAN_84_079f(undefined2 param_1,undefined4 param_2)

{
  undefined4 uVar1;
  int iVar2;
  uint uVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  undefined1 local_2a [24];
  uint local_12;
  undefined2 local_e;
  int local_c;
  undefined2 uStack_a;
  undefined1 *local_8;
  
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  if (*(char *)((int)param_2 + 0x118) != -1) {
    uVar1 = *(undefined4 *)((int)param_2 + 2);
    uStack_a = (undefined2)((ulong)uVar1 >> 0x10);
    local_c = (int)uVar1;
    local_8 = local_2a;
    iVar2 = FUN_0045_00ac(local_c,uStack_a,0x2e,0x1e,&local_8,unaff_SS);
    if (iVar2 < 0) {
      return iVar2;
    }
    local_e = param_1;
    uVar3 = SYSL_0012(local_8,unaff_SS,*(undefined2 *)(local_c + 0x52));
    if (0x7fff < uVar3) {
      return -0x197;
    }
    if (0x7fff < local_12) {
      return -0x198;
    }
  }
  return 2;
}


// ---- DEIDSH_17_JAN_84_081b @ 0045:081b

int __stdcall16far DEIDSH_17_JAN_84_081b(undefined4 param_1,undefined2 param_2,undefined4 param_3)

{
  undefined4 uVar1;
  int iVar2;
  uint uVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  undefined1 local_2e [24];
  uint local_16;
  undefined2 local_12;
  undefined2 local_10;
  undefined2 local_e;
  int local_c;
  undefined2 uStack_a;
  undefined1 *local_8;
  
  uVar4 = (undefined2)((ulong)param_3 >> 0x10);
  if (*(char *)((int)param_3 + 0x118) != -1) {
    uVar1 = *(undefined4 *)((int)param_3 + 2);
    uStack_a = (undefined2)((ulong)uVar1 >> 0x10);
    local_c = (int)uVar1;
    local_8 = local_2e;
    iVar2 = FUN_0045_00ac(local_c,uStack_a,0x2f,0x22,&local_8,unaff_SS);
    if (iVar2 < 0) {
      return iVar2;
    }
    local_12 = param_2;
    local_e = (undefined2)((ulong)param_1 >> 0x10);
    local_10 = (undefined2)param_1;
    uVar3 = SYSL_0012(local_8,unaff_SS,*(undefined2 *)(local_c + 0x52));
    if (0x7fff < uVar3) {
      return -0x197;
    }
    if (0x7fff < local_16) {
      return -0x198;
    }
  }
  return 2;
}


// ---- DEIDSH_17_JAN_84_08a0 @ 0045:08a0

int __stdcall16far
DEIDSH_17_JAN_84_08a0
          (undefined2 param_1,undefined4 param_2,int param_3,undefined2 param_4,char param_5,
          undefined4 param_6)

{
  int iVar1;
  uint uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  undefined1 local_3b [24];
  uint local_23;
  undefined1 local_1f;
  undefined2 local_1e;
  int local_1c;
  undefined2 local_1a;
  undefined2 local_18;
  undefined2 local_16;
  int local_14;
  undefined4 local_10;
  undefined1 *local_c;
  
  uVar4 = (undefined2)((ulong)param_6 >> 0x10);
  iVar3 = (int)param_6;
  if ((*(char *)(iVar3 + 0x118) == -1) || (param_3 == 0)) {
    local_14 = 2;
  }
  else {
    uVar5 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 2) >> 0x10);
    iVar1 = (int)*(undefined4 *)(iVar3 + 2);
    _local_c = (undefined1 *)CONCAT22(unaff_SS,local_3b);
    local_14 = FUN_0045_00ac(iVar1,uVar5,0x30,0x27,&local_c,unaff_SS);
    if (-1 < local_14) {
      if (param_5 == '\0') {
        uVar2 = SYSL_0087(0,param_3 << 1,0,&local_10,unaff_SS);
        if (0x7fff < uVar2) {
          return -0x179;
        }
        DEFRTB_30_MAY_84_058f
                  ((int)local_10,(int)((ulong)local_10 >> 0x10),param_3,(int)param_2,
                   (int)((ulong)param_2 >> 0x10),iVar3,uVar4);
        local_1f = 0;
      }
      else {
        local_1f = 0x80;
        local_10 = param_2;
      }
      local_1e = param_4;
      local_1c = param_3;
      local_18 = (undefined2)((ulong)local_10 >> 0x10);
      local_1a = (undefined2)local_10;
      local_16 = param_1;
      local_14 = 2;
      uVar2 = SYSL_0012((undefined1 *)_local_c,(int)((ulong)_local_c >> 0x10),
                        *(undefined2 *)(iVar1 + 0x52));
      if (0x7fff < uVar2) {
        local_14 = -0x197;
      }
      if ((0x7fff < local_23) && (1 < local_14)) {
        local_14 = -0x198;
      }
      if (((param_5 == '\0') &&
          (uVar2 = SYSL_0090((int)local_10,(int)((ulong)local_10 >> 0x10)), 0x7fff < uVar2)) &&
         (1 < local_14)) {
        local_14 = -0x136;
      }
    }
  }
  return local_14;
}


// ---- DEIDSH_17_JAN_84_09ba @ 0045:09ba

int __stdcall16far
DEIDSH_17_JAN_84_09ba
          (undefined2 param_1,undefined4 param_2,int param_3,undefined2 param_4,char param_5,
          undefined4 param_6)

{
  int iVar1;
  uint uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  undefined1 local_39 [24];
  uint local_21;
  undefined1 local_1d;
  undefined2 local_1c;
  int local_1a;
  undefined2 local_18;
  undefined2 local_16;
  undefined2 local_14;
  int local_12;
  undefined4 local_10;
  undefined1 *local_c;
  
  uVar4 = (undefined2)((ulong)param_6 >> 0x10);
  iVar3 = (int)param_6;
  if ((*(char *)(iVar3 + 0x118) == -1) || (param_3 == 0)) {
    local_12 = 2;
  }
  else {
    uVar5 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 2) >> 0x10);
    iVar1 = (int)*(undefined4 *)(iVar3 + 2);
    _local_c = (undefined1 *)CONCAT22(unaff_SS,local_39);
    local_12 = FUN_0045_00ac(iVar1,uVar5,0x31,0x27,&local_c,unaff_SS);
    if (-1 < local_12) {
      if (param_5 == '\0') {
        uVar2 = SYSL_0087(0,param_3 << 1,0,&local_10,unaff_SS);
        if (0x7fff < uVar2) {
          return -0x179;
        }
        DEFRTB_30_MAY_84_058f
                  ((int)local_10,(int)((ulong)local_10 >> 0x10),param_3,(int)param_2,
                   (int)((ulong)param_2 >> 0x10),iVar3,uVar4);
        local_1d = 0;
      }
      else {
        local_1d = 0x80;
        local_10 = param_2;
      }
      local_1c = param_4;
      local_1a = param_3;
      local_16 = (undefined2)((ulong)local_10 >> 0x10);
      local_18 = (undefined2)local_10;
      local_14 = param_1;
      local_12 = 2;
      uVar2 = SYSL_0012((undefined1 *)_local_c,(int)((ulong)_local_c >> 0x10),
                        *(undefined2 *)(iVar1 + 0x52));
      if (0x7fff < uVar2) {
        local_12 = -0x197;
      }
      if ((0x7fff < local_21) && (1 < local_12)) {
        local_12 = -0x198;
      }
      if (((param_5 == '\0') &&
          (uVar2 = SYSL_0090((int)local_10,(int)((ulong)local_10 >> 0x10)), 0x7fff < uVar2)) &&
         (1 < local_12)) {
        local_12 = -0x136;
      }
    }
  }
  return local_12;
}


