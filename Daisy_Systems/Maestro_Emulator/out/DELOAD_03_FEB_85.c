// ---- FUN_0055_0002 @ 0055:0002

undefined2 FUN_0055_0002(undefined4 *param_1,undefined4 param_2,undefined4 param_3)

{
  undefined4 uVar1;
  uint uVar2;
  undefined4 *puVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  undefined1 local_33 [3];
  undefined2 local_30;
  undefined2 local_2e;
  undefined2 local_2c;
  undefined2 local_2a;
  undefined2 local_28;
  undefined2 *local_26;
  undefined1 local_22 [12];
  undefined2 local_16;
  int local_14;
  undefined2 local_12;
  undefined2 local_10;
  undefined2 local_e;
  undefined2 uStack_c;
  undefined4 *local_a;
  uint local_6;
  uint local_4;
  
  uVar4 = (undefined2)((ulong)param_3 >> 0x10);
  local_a = (undefined4 *)*(undefined4 *)((int)param_3 + 0x1a);
  uVar1 = *(undefined4 *)((int)param_3 + 2);
  local_2e = (undefined2)((ulong)uVar1 >> 0x10);
  local_30 = (undefined2)uVar1;
  uStack_c = (undefined2)((ulong)*local_a >> 0x10);
  local_e = (undefined2)*local_a;
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  puVar3 = (undefined4 *)param_1;
  *(undefined2 *)param_1 = 0;
  *(undefined2 *)((int)puVar3 + 2) = 0;
  local_4 = FILEL_00bd(&local_12,unaff_SS,0,(int)param_2,(int)((ulong)param_2 >> 0x10),local_e,
                       uStack_c);
  if (local_4 < 0x8000) {
    local_4 = FILEL_0075(local_22,unaff_SS,local_12,local_10,local_e,uStack_c);
    if (local_4 < 0x8000) {
      _local_26 = (undefined2 *)CONCAT22(unaff_SS,&local_16);
      if (local_14 == 0) {
        local_6 = SYSL_0087(0,*_local_26,0,puVar3,uVar4);
        if (local_6 < 0x8000) {
          local_2a = 0;
          local_28 = 0;
          local_2c = *_local_26;
          local_4 = FILEL_003f(local_33,unaff_SS,&local_2c,unaff_SS,(int)*param_1,
                               (int)((ulong)*param_1 >> 0x10),&local_2a,unaff_SS,local_12,local_10,
                               local_e,uStack_c);
          if (local_4 < 0x8000) {
            uVar2 = FILEL_002d(local_12,local_10,local_e,uStack_c);
            if (uVar2 < 0x8000) {
              uVar4 = 2;
            }
            else {
              uVar4 = 0xfee3;
            }
          }
          else {
            uVar2 = SYSL_0090((int)*param_1,(int)((ulong)*param_1 >> 0x10));
            if (uVar2 < 0x8000) {
              *(undefined2 *)param_1 = 0;
              *(undefined2 *)((int)puVar3 + 2) = 0;
              uVar4 = 0xfee6;
            }
            else {
              uVar4 = 0xfeca;
            }
          }
        }
        else {
          uVar4 = 0xfe9d;
        }
      }
      else {
        uVar4 = 0xfeb9;
      }
    }
    else {
      uVar4 = 0xfe7b;
    }
  }
  else {
    uVar4 = 0xfe7c;
  }
  return uVar4;
}


// ---- FUN_0055_0154 @ 0055:0154

undefined2 FUN_0055_0154(char param_1,char param_2,undefined4 *param_3,undefined4 param_4)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  byte bVar3;
  uint uVar4;
  int iVar5;
  undefined1 *puVar6;
  undefined1 *puVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 unaff_SS;
  undefined1 uVar11;
  undefined2 uVar12;
  int local_16;
  undefined1 local_12 [4];
  int local_e;
  int local_c;
  int local_a;
  int local_8;
  undefined1 *local_6;
  undefined2 uStack_4;
  
  uStack_4 = (undefined2)((ulong)*param_3 >> 0x10);
  local_6 = (undefined1 *)(undefined1 *)*param_3;
  uVar8 = (undefined2)((ulong)param_4 >> 0x10);
  bVar3 = *(byte *)((int)param_4 + 0xe8);
  if ((bVar3 == 0xff) && (*(int *)(local_6 + 0xe) == 2)) {
    return 2;
  }
  if ((bVar3 == 0) && (*(int *)(local_6 + 0xe) == 1)) {
    return 2;
  }
  if (param_1 != -1) {
    return 2;
  }
  if ((bVar3 & 1) == 0) {
    *(undefined2 *)(local_6 + 0xe) = 1;
    return 2;
  }
  *(undefined2 *)(local_6 + 0xe) = 2;
  local_a = *(int *)(local_6 + 0x10) * 8;
  local_c = *(int *)(local_6 + 0x12) * 2;
  local_8 = 0x14;
  local_e = *(int *)(local_6 + 0x10) * 0x18 + local_c + 0x14;
  uVar4 = SYSL_0087(0,local_e,0,local_12,unaff_SS);
  uVar12 = uStack_4;
  if (0x7fff < uVar4) {
    return 0xfe9d;
  }
  uVar9 = local_12._2_2_;
  puVar7 = local_12._0_2_;
  puVar6 = puVar7;
  for (iVar5 = local_e; iVar5 != 0; iVar5 = iVar5 + -1) {
    puVar1 = puVar6;
    puVar6 = puVar6 + 1;
    *puVar1 = 0xff;
  }
  iVar5 = local_8;
  puVar6 = local_6;
  if (param_2 == '\x03') {
    for (iVar5 = local_8 + local_a; iVar5 != 0; iVar5 = iVar5 + -1) {
      puVar2 = puVar7;
      puVar7 = puVar7 + 1;
      puVar1 = puVar6;
      puVar6 = puVar6 + 1;
      *puVar2 = *puVar1;
    }
    puVar7 = local_6;
    UTARI2_0002(local_8 + local_a,local_6,uStack_4);
    uVar10 = local_12._2_2_;
    uVar11 = 0;
    puVar6 = puVar7;
    UTARI2_0002(local_e - local_c,local_12._0_2_,uVar10);
    uVar9 = uStack_4;
    for (iVar5 = local_c; iVar5 != 0; iVar5 = iVar5 + -1) {
      puVar2 = puVar7;
      puVar7 = puVar7 + 1;
      puVar1 = puVar6;
      puVar6 = puVar6 + 1;
      *puVar2 = *puVar1;
    }
    uVar4 = CONCAT11(uVar11,*(undefined1 *)*(undefined4 *)((int)param_4 + 2));
    if (((uVar4 >> 1 | uVar4 << 8) & 0x100) == 0) goto LAB_0055_0304;
    if (*(uint *)(local_6 + 0x10) / 2 < 0x60) {
      local_16 = *(int *)(local_6 + 0x10);
    }
    else {
      local_16 = 0xc0;
    }
    puVar7 = local_6;
    UTARI2_0002(local_8,local_6,uStack_4);
    uVar8 = local_12._2_2_;
    puVar6 = puVar7;
    UTARI2_0002(local_8 + local_a,local_12._0_2_,uVar8);
    local_16 = local_16 * 8;
  }
  else {
    for (; iVar5 != 0; iVar5 = iVar5 + -1) {
      puVar1 = puVar7;
      puVar7 = puVar7 + 1;
      *puVar1 = *puVar6;
      puVar6 = puVar6 + 1;
    }
    puVar7 = local_6;
    UTARI2_0002(local_8,local_6,uStack_4);
    uVar8 = local_12._2_2_;
    puVar6 = puVar7;
    UTARI2_0002((local_e - local_a) - local_c,local_12._0_2_,uVar8);
    local_16 = local_a + local_c;
    uVar9 = uVar12;
  }
  for (; local_16 != 0; local_16 = local_16 + -1) {
    puVar2 = puVar7;
    puVar7 = puVar7 + 1;
    puVar1 = puVar6;
    puVar6 = puVar6 + 1;
    *puVar2 = *puVar1;
  }
LAB_0055_0304:
  uVar4 = SYSL_0090(local_6,uStack_4);
  if (uVar4 < 0x8000) {
    *(undefined1 **)param_3 = local_12._0_2_;
    *(undefined2 *)((int)(undefined4 *)param_3 + 2) = local_12._2_2_;
    return 2;
  }
  return 0xfeca;
}


// ---- DELOAD_03_FEB_85_0333 @ 0055:0333

undefined2 __stdcall16far DELOAD_03_FEB_85_0333(undefined4 param_1)

{
  undefined4 uVar1;
  undefined2 uVar2;
  uint uVar3;
  undefined2 unaff_SS;
  undefined2 local_e;
  undefined2 uStack_c;
  int local_a;
  int local_8;
  undefined2 local_6;
  
  uVar2 = DAT_0055_0000;
  uVar1 = *(undefined4 *)((int)param_1 + 2);
  local_6 = (undefined2)((ulong)uVar1 >> 0x10);
  local_8 = (int)uVar1;
  local_e = 0;
  uStack_c = DAT_0055_0000;
  local_a = SYSL_0009(*(undefined2 *)(local_8 + 0x4a),0xf,0x6a,0,&local_e,unaff_SS);
  if (-1 < local_a) {
    *(undefined1 *)0x1b = 0;
    *(undefined1 *)0x1a = 0;
    uVar3 = SYSL_0012(local_e,uStack_c,*(undefined2 *)*(undefined4 *)0xa2);
    if (uVar3 < 0x8000) {
      if (0x7fff < *(uint *)0x18) {
        return 0xfeb6;
      }
      return 2;
    }
  }
  return 0xfeb7;
}


// ---- DELOAD_03_FEB_85_03b3 @ 0055:03b3

uint __stdcall16far
DELOAD_03_FEB_85_03b3(char param_1,char param_2,undefined4 *param_3,undefined4 param_4)

{
  undefined2 uVar1;
  uint uVar2;
  int iVar3;
  undefined2 in_CX;
  undefined1 uVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  undefined2 local_10;
  undefined2 uStack_e;
  undefined4 *local_c;
  uint local_6;
  
  uVar1 = DAT_0055_0000;
  uVar4 = (undefined1)((uint)in_CX >> 8);
  iVar3 = (int)param_4;
  uVar5 = (undefined2)((ulong)param_4 >> 0x10);
  if ((param_2 == '\x03') && (param_1 == -1)) {
    local_c = param_3;
  }
  else {
    local_6 = FUN_0055_0002(&local_c,unaff_SS,(int)*param_3,(int)((ulong)*param_3 >> 0x10),iVar3,
                            uVar5);
    if (0x7fff < local_6) {
      return local_6;
    }
  }
  local_10 = 0;
  uStack_e = uVar1;
  local_6 = SYSL_0009(*(undefined2 *)((int)*(undefined4 *)(iVar3 + 2) + 0x4a),0xf,0x71,0,&local_10,
                      unaff_SS);
  if (local_6 < 0x8000) {
    *(undefined1 *)0x1b = 0;
    *(undefined1 *)0x1a = 0;
    *(char *)0x1c = param_2;
    *(char *)0x1d = param_1;
    local_6 = FUN_0055_0154(CONCAT11(uVar4,param_1),param_2,&local_c,unaff_SS,iVar3,uVar5);
    uVar5 = (undefined2)((ulong)local_c >> 0x10);
    if (local_6 < 0x8000) {
      *(undefined2 *)0x20 = (undefined4 *)local_c;
      *(undefined2 *)0x22 = uVar5;
      local_6 = SYSL_0012(local_10,uStack_e,*(undefined2 *)*(undefined4 *)0xa2);
      uVar5 = (undefined2)((ulong)local_c >> 0x10);
      if (((int)local_6 < 0) || (0x7fff < *(uint *)0x18)) {
        iVar3 = SYSL_0090((undefined4 *)local_c,uVar5);
        if (-1 < iVar3) {
          return 0xfeb6;
        }
      }
      else {
        uVar2 = SYSL_0090((undefined4 *)local_c,uVar5);
        if (uVar2 < 0x8000) {
          return 2;
        }
      }
    }
    else {
      iVar3 = SYSL_0090((undefined4 *)local_c,uVar5);
      if (-1 < iVar3) {
        return 0xfee6;
      }
    }
  }
  else {
    uVar2 = SYSL_0090((undefined4 *)local_c,(int)((ulong)local_c >> 0x10));
    if (uVar2 < 0x8000) {
      return 0xfeb7;
    }
  }
  return 0xfeca;
}


// ---- FUN_0055_04eb @ 0055:04eb

void FUN_0055_04eb(undefined1 *param_1,int *param_2,undefined1 *param_3,undefined1 *param_4,
                  char param_5,uint param_6,uint param_7,undefined4 param_8)

{
  uint uVar1;
  undefined2 uVar2;
  undefined2 unaff_DS;
  undefined2 local_c;
  undefined2 local_a;
  undefined2 local_6;
  undefined2 local_4;
  
  *param_1 = 0;
  if (((param_6 == 0) && (0x22e < param_7)) && (param_5 != '\x01')) {
    *param_4 = 0xff;
    *param_3 = 0xff;
    *param_1 = 0xff;
    param_6 = param_7 - 0x22e;
    param_7 = 0x22e;
  }
  local_a = param_7;
  local_c = param_6;
  *param_2 = 0;
  local_4 = 0;
  while ((local_4 < 4 && ((param_7 != 0 || (param_6 != 0))))) {
    uVar1 = *(uint *)(local_4 * 5 + 0x25);
    if (*(char *)(local_4 * 5 + 0x24) == '\x01') {
      if (param_7 < uVar1) {
        local_6 = uVar1 - param_7;
        param_7 = 0;
      }
      else {
        local_6 = 0;
        param_7 = param_7 - uVar1;
      }
    }
    else if (param_6 < uVar1) {
      local_6 = uVar1 - param_6;
      param_6 = 0;
    }
    else {
      local_6 = 0;
      param_6 = param_6 - uVar1;
    }
    *param_2 = *param_2 + uVar1;
    local_4 = local_4 + 1;
  }
  *param_2 = *param_2 - local_6;
  if (param_7 != 0) {
    *param_4 = 0xff;
    local_a = local_a - param_7;
  }
  if (param_6 != 0) {
    *param_3 = 0xff;
    local_c = local_c - param_6;
  }
  uVar2 = (undefined2)((ulong)param_8 >> 0x10);
  *(uint *)((int)param_8 + 0x10e) = local_a;
  *(uint *)((int)param_8 + 0x110) = local_c;
  return;
}


// ---- FUN_0055_05fd @ 0055:05fd

void FUN_0055_05fd(undefined4 *param_1,uint param_2,uint param_3)

{
  uint *puVar1;
  uint *puVar2;
  uint *puVar3;
  int iVar4;
  undefined2 uVar5;
  uint *puVar6;
  uint *puVar7;
  undefined2 uVar8;
  undefined2 unaff_SS;
  uint local_16;
  uint local_14;
  uint local_12;
  uint local_10;
  uint local_e;
  uint local_c;
  uint local_a;
  uint local_8;
  uint local_6;
  uint local_4;
  
  local_6 = 1;
  do {
    if (param_2 < local_6) {
      return;
    }
    local_4 = param_3 + 1;
    local_16 = param_3;
    local_14 = local_4;
    local_12 = param_3 | 0x1800;
    local_10 = local_4 | 0x1800;
    local_e = param_3 | 0x800;
    local_c = local_4 | 0x800;
    local_a = param_3 | 0x1000;
    local_8 = local_4 | 0x1000;
    puVar3 = (uint *)*param_1;
    puVar7 = (uint *)puVar3;
    puVar6 = &local_16;
    for (iVar4 = 8; iVar4 != 0; iVar4 = iVar4 + -1) {
      puVar2 = puVar7;
      puVar7 = puVar7 + 1;
      puVar1 = puVar6;
      puVar6 = puVar6 + 1;
      *puVar2 = *puVar1;
    }
    param_3 = param_3 + 2;
    uVar8 = (undefined2)((ulong)*param_1 >> 0x10);
    uVar5 = (undefined2)*param_1;
    UTARI2_0002(0x10,uVar5,uVar8);
    *(undefined2 *)param_1 = uVar5;
    *(undefined2 *)((int)(undefined4 *)param_1 + 2) = uVar8;
    local_6 = local_6 + 1;
  } while (local_6 != 0);
  return;
}


// ---- FUN_0055_068a @ 0055:068a

void FUN_0055_068a(byte param_1,int param_2,undefined4 *param_3,undefined4 *param_4,uint param_5,
                  undefined4 *param_6,undefined4 *param_7,int *param_8)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  undefined1 *puVar4;
  int iVar5;
  uint uVar6;
  int iVar7;
  undefined2 uVar8;
  undefined4 *puVar9;
  undefined1 *puVar10;
  undefined1 *puVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  
  uVar6 = UTARI2_0240(param_5,*param_8);
  puVar9 = (undefined4 *)param_4;
  uVar12 = (undefined2)((ulong)param_4 >> 0x10);
  if (uVar6 != 0) {
    puVar3 = (undefined1 *)*param_7;
    puVar10 = (undefined1 *)puVar3;
    puVar4 = (undefined1 *)*param_4;
    puVar11 = (undefined1 *)puVar4;
    iVar5 = uVar6 * 8;
    for (iVar7 = iVar5; iVar7 != 0; iVar7 = iVar7 + -1) {
      puVar2 = puVar11;
      puVar11 = puVar11 + 1;
      puVar1 = puVar10;
      puVar10 = puVar10 + 1;
      *puVar2 = *puVar1;
    }
    puVar3 = (undefined1 *)*param_6;
    puVar10 = (undefined1 *)puVar3;
    puVar4 = (undefined1 *)*param_3;
    puVar11 = (undefined1 *)puVar4;
    for (iVar7 = iVar5; iVar7 != 0; iVar7 = iVar7 + -1) {
      puVar2 = puVar11;
      puVar11 = puVar11 + 1;
      puVar1 = puVar10;
      puVar10 = puVar10 + 1;
      *puVar2 = *puVar1;
    }
    uVar13 = (undefined2)((ulong)*param_7 >> 0x10);
    uVar8 = (undefined2)*param_7;
    UTARI2_0002(iVar5,uVar8,uVar13);
    *(undefined2 *)param_7 = uVar8;
    *(undefined2 *)((int)(undefined4 *)param_7 + 2) = uVar13;
    uVar13 = (undefined2)((ulong)*param_6 >> 0x10);
    uVar8 = (undefined2)*param_6;
    UTARI2_0002(iVar5,uVar8,uVar13);
    *(undefined2 *)param_6 = uVar8;
    *(undefined2 *)((int)(undefined4 *)param_6 + 2) = uVar13;
    *param_8 = *param_8 - uVar6;
    uVar13 = (undefined2)((ulong)*param_4 >> 0x10);
    uVar8 = (undefined2)*param_4;
    UTARI2_0002(iVar5,uVar8,uVar13);
    *(undefined2 *)param_4 = uVar8;
    *(undefined2 *)((int)puVar9 + 2) = uVar13;
  }
  if (uVar6 < param_5) {
    if ((param_1 & 1) == 0) {
      FUN_0055_05fd(puVar9,uVar12,(param_5 - uVar6) / 2,param_2 + uVar6);
    }
    else {
      uVar13 = (undefined2)((ulong)*param_4 >> 0x10);
      uVar8 = (undefined2)*param_4;
      UTARI2_0002((param_5 - uVar6) * 8,uVar8,uVar13);
      *(undefined2 *)param_4 = uVar8;
      *(undefined2 *)((int)puVar9 + 2) = uVar13;
    }
  }
  return;
}


// ---- FUN_0055_0793 @ 0055:0793

void FUN_0055_0793(char param_1,undefined2 param_2,uint *param_3,undefined4 param_4,
                  undefined4 param_5,undefined4 param_6)

{
  uint uVar1;
  undefined2 uVar2;
  int iVar3;
  int iVar4;
  int *piVar5;
  int in_BX;
  int iVar6;
  uint *puVar7;
  uint *puVar8;
  uint *puVar9;
  int iVar10;
  int iVar11;
  undefined2 uVar12;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  int *piVar13;
  undefined2 *puVar14;
  uint local_28;
  int local_26;
  int local_24;
  int local_22;
  int local_20;
  int local_1e;
  int iStack_1c;
  int local_1a;
  int iStack_18;
  uint *local_16;
  undefined2 uStack_14;
  undefined4 local_12;
  int local_e;
  undefined2 local_c;
  int local_a;
  uint local_8;
  undefined2 local_6;
  undefined2 local_4;
  
  iVar10 = (int)((ulong)param_5 >> 0x10);
  iVar3 = (int)param_5;
  if (iVar10 != 0 || iVar3 != 0) {
    UTARI2_0002(0x14,iVar3,iVar10);
    _local_1e = CONCAT22(iVar10,in_BX);
    UTARI2_0002(*(int *)(iVar3 + 0x10) * 8,in_BX,iVar10);
    _local_1a = CONCAT22(iVar10,iVar3);
    in_BX = iVar3;
  }
  iVar10 = (int)((ulong)param_4 >> 0x10);
  iVar3 = (int)param_4;
  if (iVar10 == 0 && iVar3 == 0) {
    if (param_1 != -1) goto LAB_0055_0825;
    iVar11 = (int)((ulong)_local_1e >> 0x10);
    iVar6 = (int)_local_1e;
    UTARI2_0002(0x1170,iVar6,iVar11);
    iVar10 = (int)((ulong)_local_1a >> 0x10);
    iVar3 = (int)_local_1a;
    iVar4 = 0x1170;
    in_BX = iVar3;
    local_26 = iVar6;
    local_24 = iVar11;
  }
  else {
    UTARI2_0002(0x14,iVar3,iVar10);
    iVar4 = *(int *)(iVar3 + 0x10) * 8;
    local_26 = in_BX;
    local_24 = iVar10;
  }
  UTARI2_0002(iVar4,in_BX,iVar10);
  local_22 = iVar3;
  local_20 = iVar10;
LAB_0055_0825:
  uVar12 = (undefined2)((ulong)param_6 >> 0x10);
  local_4 = *(undefined2 *)((int)param_6 + 0x110);
  local_6 = *(undefined2 *)((int)param_6 + 0x10e);
  uVar12 = (undefined2)((ulong)param_3 >> 0x10);
  puVar7 = (uint *)param_3;
  puVar9 = puVar7;
  UTARI2_0002(0x14,puVar7,uVar12);
  puVar8 = puVar7;
  local_16 = puVar9;
  uStack_14 = uVar12;
  UTARI2_0002(puVar7[8] * 8,puVar9,uVar12);
  local_12 = (uint *)CONCAT22(uVar12,puVar8);
  local_a = 0;
  for (local_8 = 0; local_8 < puVar7[8]; local_8 = local_8 + local_e) {
    local_e = *(int *)(local_a * 5 + 0x25);
    local_c = UTARI2_0240(puVar7[8] - local_8,local_e);
    if (*(char *)(local_a * 5 + 0x24) == '\x01') {
      puVar14 = &local_6;
      piVar13 = &local_1a;
      piVar5 = &local_1e;
    }
    else {
      puVar14 = &local_4;
      piVar13 = &local_22;
      piVar5 = &local_26;
    }
    FUN_0055_068a(param_2,local_8,&local_16,unaff_SS,&local_12,unaff_SS,local_c,piVar5,unaff_SS,
                  piVar13,unaff_SS,puVar14,unaff_SS);
    uVar2 = uStack_14;
    UTARI2_0002(local_e * 8,local_16,uStack_14);
    local_a = local_a + 1;
    uStack_14 = uVar2;
  }
  local_12 = (uint *)CONCAT22(uVar12,puVar8);
  uVar1 = puVar7[8];
  local_28 = 1;
  do {
    if (uVar1 / 2 < local_28) {
      return;
    }
    uVar12 = (undefined2)((ulong)local_12 >> 0x10);
    puVar9 = (uint *)local_12;
    *local_12 = *local_12 & 0x67ff;
    puVar9[1] = puVar9[1] & 0x67ff;
    puVar9[2] = puVar9[2] & 0x67ff | 0x1800;
    puVar9[3] = puVar9[3] & 0x67ff | 0x1800;
    puVar9[4] = puVar9[4] & 0x67ff | 0x800;
    puVar9[5] = puVar9[5] & 0x67ff | 0x800;
    puVar9[6] = puVar9[6] & 0x67ff | 0x1000;
    puVar9[7] = puVar9[7] & 0x67ff | 0x1000;
    UTARI2_0002(0x10,puVar9,uVar12);
    local_12 = (uint *)CONCAT22(uVar12,puVar9);
    local_28 = local_28 + 1;
  } while (local_28 != 0);
  return;
}


// ---- DELOAD_03_FEB_85_09b0 @ 0055:09b0

undefined2 __stdcall16far DELOAD_03_FEB_85_09b0(undefined4 param_1,undefined4 param_2)

{
  uint uVar1;
  undefined2 uVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  undefined2 local_26;
  undefined1 local_24;
  undefined1 local_23;
  uint local_22;
  int local_20 [2];
  undefined2 local_1c;
  undefined4 local_18;
  undefined1 local_14 [4];
  byte *local_10;
  undefined4 *local_c;
  undefined1 local_8 [4];
  
  uVar2 = DAT_0055_0000;
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  iVar3 = (int)param_2;
  local_10 = (byte *)*(undefined4 *)(iVar3 + 2);
  local_24 = 0;
  local_26 = (uint)(byte)local_26;
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  local_22 = PROL_0009(0x1d,0x38,DAT_0055_0000,&local_23,unaff_SS,&local_c,unaff_SS,(int)param_1,
                       uVar6);
  if (((int)local_22 < 0) ||
     (local_22 = DEPR01_08_JAN_85_0082
                           (0x1d,0x55,uVar2,CONCAT11((char)((uint)&local_23 >> 8),1),&local_23,
                            unaff_SS,(undefined4 *)local_c,(int)((ulong)local_c >> 0x10),iVar3,uVar5
                           ), 0x7fff < local_22)) {
    return 0xfe3b;
  }
  local_22 = FUN_0055_0002(local_14,unaff_SS,(int)*local_c,(int)((ulong)*local_c >> 0x10),iVar3,
                           uVar5);
  if ((int)local_22 < 0) {
LAB_0055_0ba2:
    uVar2 = 0xfe3f;
  }
  else {
    local_18 = 0;
    local_1c = 0;
    local_22 = PROL_0009(0x18,0x72,uVar2,&local_23,unaff_SS,&local_c,unaff_SS,(int)param_1,uVar6);
    if ((1 < (int)local_22) &&
       (local_22 = DEPR01_08_JAN_85_0082
                             (0x18,0x8a,uVar2,CONCAT11((char)((uint)&local_23 >> 8),1),&local_23,
                              unaff_SS,(undefined4 *)local_c,(int)((ulong)local_c >> 0x10),iVar3,
                              uVar5), local_22 == 2)) {
      local_22 = FUN_0055_0002(&local_18,unaff_SS,(int)*local_c,(int)((ulong)*local_c >> 0x10),iVar3
                               ,uVar5);
      if (local_22 < 0x8000) {
        local_1c = *(undefined2 *)((int)local_18 + 0x10);
      }
      else if (local_22 != 0xfe7c) goto LAB_0055_0ba2;
    }
    FUN_0055_04eb(&local_26,unaff_SS,local_20,unaff_SS,(int)&local_26 + 1,unaff_SS,&local_24,
                  unaff_SS,*(undefined2 *)(local_14._0_2_ + 0xd),local_1c,
                  *(undefined2 *)(local_14._0_2_ + 0x10),iVar3,uVar5);
    local_22 = SYSL_0087(0,local_20[0] * 0x10 + 0x14,0,local_8,unaff_SS);
    if (0x7fff < local_22) {
      return 0xfeee;
    }
    uVar2 = local_8._2_2_;
    iVar4 = local_8._0_2_;
    *(int *)(iVar4 + 0x10) = local_20[0];
    *(int *)(iVar4 + 0x12) = local_20[0] << 2;
    *(undefined2 *)(iVar4 + 0xe) = 1;
    FUN_0055_0793(local_26,*(undefined2 *)local_10,iVar4,uVar2,(int)local_18,
                  (int)((ulong)local_18 >> 0x10),local_14._0_2_,local_14._2_2_,iVar3,uVar5);
    local_22 = SYSL_0090(local_14._0_2_,local_14._2_2_);
    if (-1 < (int)local_22) {
      iVar4 = (int)((ulong)local_18 >> 0x10);
      if ((iVar4 == 0 && (int)local_18 == 0) ||
         (local_22 = SYSL_0090((int)local_18,iVar4), local_22 < 0x8000)) {
        uVar1 = DELOAD_03_FEB_85_03b3(0xff,3,local_8._0_2_,local_8._2_2_,iVar3,uVar5);
        if (uVar1 < 0x8000) {
          if ((*local_10 & 1) == 0) {
            *(undefined1 *)(iVar3 + 0x112) = local_24;
            *(undefined1 *)(iVar3 + 0x113) = local_26._1_1_;
          }
          return 2;
        }
        goto LAB_0055_0ba2;
      }
    }
    uVar2 = 0xfeca;
  }
  return uVar2;
}


