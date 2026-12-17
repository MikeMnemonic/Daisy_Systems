// ---- DELECT_09_MAY_84_0002 @ 0051:0002

/* WARNING: Restarted to delay deadcode elimination for space: stack */

void __stdcall16far
DELECT_09_MAY_84_0002
          (byte param_1,uint param_2,undefined4 param_3,undefined2 *param_4,undefined4 param_5)

{
  undefined4 uVar1;
  int iVar2;
  undefined2 *puVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  
  uVar4 = (undefined2)((ulong)param_5 >> 0x10);
  iVar2 = (int)param_5;
  uVar1 = *(undefined4 *)(iVar2 + 2);
  if ((param_1 & 1) == 0) {
    uVar5 = (undefined2)((ulong)param_4 >> 0x10);
    puVar3 = (undefined2 *)param_4;
    UTARI2_0002(7,puVar3,uVar5);
    param_4 = (undefined2 *)CONCAT22(uVar5,puVar3);
  }
  puVar3 = (undefined2 *)param_4;
  uVar5 = (undefined2)((ulong)param_4 >> 0x10);
  if (param_3._2_2_ == 0 && (int)param_3 == 0) {
    *param_4 = 0;
    puVar3[1] = 0;
    *(undefined1 *)(puVar3 + 2) = 5;
    *(undefined2 *)((int)puVar3 + 5) = 0;
    return;
  }
  if (7 < *(byte *)((int)param_3 + 5)) {
    DEHK07_31_OCT_83_0002(0xfe6e,iVar2,uVar4);
    return;
  }
                    /* WARNING: Switch is manually overridden */
  switch(*(undefined1 *)((int)param_3 + 5)) {
  case 0:
    uVar4 = 0;
    *param_4 = 0;
    puVar3[1] = 0;
    *(undefined1 *)(puVar3 + 2) = 5;
    break;
  case 1:
    *(undefined1 *)(puVar3 + 2) = 1;
    *(uint *)((int)puVar3 + 5) = param_2 & 0xff;
    if (param_2._1_1_ == 0xff) {
      param_2 = 0xffff;
    }
    else {
      param_2 = (uint)param_2._1_1_;
    }
    goto LAB_0051_015b;
  case 2:
    *(undefined1 *)(puVar3 + 2) = 0;
    uVar4 = DEEX04_12_JUL_83_0002(param_2,(int)param_3,param_3._2_2_,iVar2,uVar4);
    break;
  case 3:
switchD_0051_0085_caseD_3:
    *(undefined1 *)(puVar3 + 2) = 3;
    goto LAB_0051_00d2;
  case 4:
    if (*(char *)((int)uVar1 + 3) != '\0') goto switchD_0051_0085_caseD_3;
    *(undefined1 *)(puVar3 + 2) = 2;
LAB_0051_00d2:
    *(undefined2 *)((int)puVar3 + 5) = 0;
    goto LAB_0051_015b;
  case 5:
    uVar4 = DEEX04_12_JUL_83_0002(param_2,(int)param_3,param_3._2_2_,iVar2,uVar4);
    *(undefined2 *)((int)puVar3 + 5) = uVar4;
    *(undefined1 *)(puVar3 + 2) = 4;
    goto LAB_0051_015b;
  }
  *(undefined2 *)((int)puVar3 + 5) = uVar4;
LAB_0051_015b:
  *param_4 = *(undefined2 *)((int)param_3 + 3);
  puVar3[1] = param_2;
  return;
}


// ---- DELECT_09_MAY_84_0179 @ 0051:0179

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far
DELECT_09_MAY_84_0179(undefined2 *param_1,byte *param_2,undefined4 param_3)

{
  byte *pbVar1;
  byte *pbVar2;
  byte *pbVar3;
  int iVar4;
  undefined2 uVar5;
  byte *pbVar6;
  byte *pbVar7;
  byte *pbVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 unaff_SS;
  undefined1 local_14 [4];
  undefined1 local_10 [4];
  int local_c;
  int local_a;
  int local_8;
  int local_6;
  
  uVar9 = (undefined2)((ulong)param_3 >> 0x10);
  uVar5 = (undefined2)param_3;
  uVar10 = (undefined2)((ulong)param_2 >> 0x10);
  pbVar6 = (byte *)param_2;
  local_6 = DEFR04_16_APR_84_06cf
                      (0xffff,local_10,unaff_SS,local_14,unaff_SS,*(undefined2 *)(pbVar6 + 1),uVar5,
                       uVar9);
  if (local_6 < 2) {
    DEHK07_31_OCT_83_0002(local_6,uVar5,uVar9);
    uVar5 = 0xffff;
  }
  else {
    uVar11 = local_10._2_2_;
    pbVar3 = local_10._0_2_;
    UTARI2_0002(*(undefined2 *)(pbVar3 + 1),pbVar3,uVar11);
    pbVar7 = pbVar6;
    pbVar8 = pbVar3;
    for (iVar4 = *(int *)(pbVar6 + 1); iVar4 != 0; iVar4 = iVar4 + -1) {
      pbVar2 = pbVar8;
      pbVar8 = pbVar8 + 1;
      pbVar1 = pbVar7;
      pbVar7 = pbVar7 + 1;
      *pbVar2 = *pbVar1;
    }
    pbVar7 = pbVar6;
    UTARI2_0002(0x19,pbVar6,uVar10);
    pbVar8 = pbVar3;
    UTARI2_0002(0x19,pbVar3,uVar11);
    local_a = 0;
    while (pbVar7[local_a * 4] != 4) {
      local_a = local_a + 1;
    }
    local_8 = local_a + -1;
    while (local_a != 0) {
      local_a = local_a + -1;
      local_c = local_8 - local_a;
      if (3 < pbVar7[local_c * 4]) {
        return 0xfeda;
      }
                    /* WARNING: Switch is manually overridden */
      switch(pbVar7[local_c * 4]) {
      case 0:
        pbVar8[local_a * 4] = 1;
        break;
      case 1:
        pbVar8[local_a * 4] = 0;
        break;
      case 2:
        pbVar8[local_a * 4] = 3;
        break;
      case 3:
        pbVar8[local_a * 4] = 2;
      }
      *(undefined2 *)(pbVar8 + local_a * 4 + 1) = *(undefined2 *)(pbVar7 + local_c * 4 + 1);
      if (local_a == 0) {
        if (*pbVar8 < 2) {
          pbVar8[3] = 3;
        }
        else {
          pbVar8[3] = 6;
        }
      }
      else {
        pbVar8[local_a * 4 + 3] = pbVar7[local_c * 4 + 7];
      }
    }
    *(undefined2 *)(pbVar3 + 10) = *param_1;
    *(undefined2 *)(pbVar3 + 0xc) = ((undefined2 *)param_1)[1];
    *(int *)(pbVar8 + 1) = *(int *)(pbVar8 + 1) + -1;
    *(int *)(pbVar8 + local_8 * 4 + 1) = *(int *)(pbVar8 + local_8 * 4 + 1) + 1;
    for (iVar4 = *(int *)(pbVar6 + 1); iVar4 != 0; iVar4 = iVar4 + -1) {
      pbVar2 = pbVar6;
      pbVar6 = pbVar6 + 1;
      pbVar1 = pbVar3;
      pbVar3 = pbVar3 + 1;
      *pbVar2 = *pbVar1;
    }
    uVar5 = DEFR05_27_MAR_84_00cb
                      (local_10._0_2_,local_10._2_2_,local_14._0_2_,local_14._2_2_,uVar5,uVar9);
  }
  return uVar5;
}


// ---- DELECT_09_MAY_84_0382 @ 0051:0382

undefined1 __stdcall16far
DELECT_09_MAY_84_0382(undefined2 *param_1,int *param_2,int *param_3,int param_4,byte param_5)

{
  undefined1 uVar1;
  int iVar2;
  int iVar3;
  undefined2 *puVar4;
  undefined2 uVar5;
  int iVar6;
  int iVar7;
  
  if (param_5 < 4) {
    puVar4 = (undefined2 *)param_1;
    uVar5 = (undefined2)((ulong)param_1 >> 0x10);
                    /* WARNING: Switch is manually overridden */
    switch(param_5) {
    case 0:
      uVar1 = DEFI20_14_JUL_83_0002(puVar4[1],*param_1,param_4,1,*param_2,*param_3);
      *param_3 = *param_3 + param_4;
      return uVar1;
    case 1:
      *param_3 = *param_3 - param_4;
      iVar2 = *param_3 + 1;
      iVar3 = *param_2;
      iVar7 = 1;
      iVar6 = param_4;
      break;
    case 2:
      uVar1 = DEFI20_14_JUL_83_0002(puVar4[1],*param_1,1,param_4,*param_2,*param_3);
      *param_2 = *param_2 + param_4;
      return uVar1;
    case 3:
      *param_2 = *param_2 - param_4;
      iVar2 = *param_3;
      iVar3 = *param_2 + 1;
      iVar6 = 1;
      iVar7 = param_4;
    }
    uVar1 = DEFI20_14_JUL_83_0002(puVar4[1],*param_1,iVar6,iVar7,iVar3,iVar2);
    return uVar1;
  }
  return 0;
}


// ---- FUN_0051_0465 @ 0051:0465

uint FUN_0051_0465(uint *param_1,undefined4 param_2)

{
  uint uVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  uint local_a;
  uint local_8;
  int local_6;
  undefined2 local_4;
  
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  iVar3 = iVar2;
  UTARI2_0002(0x19,iVar2,uVar4);
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  if ((*(uint *)(iVar2 + 10) != *param_1) ||
     (uVar1 = *(uint *)(iVar2 + 0xc), uVar1 != ((uint *)param_1)[1])) {
    local_6 = iVar3;
    local_4 = uVar4;
    DEWR08_20_JUL_83_0002(0x1e2,&local_a);
    uVar1 = *param_1;
    if ((uVar1 != local_a) || (uVar1 = ((uint *)param_1)[1], uVar1 != local_8)) {
      return uVar1 & 0xff00;
    }
  }
  return CONCAT11((char)(uVar1 >> 8),0xff);
}


// ---- DELECT_09_MAY_84_04cc @ 0051:04cc

uint __stdcall16far DELECT_09_MAY_84_04cc(byte *param_1,int *param_2,byte *param_3)

{
  byte bVar1;
  undefined1 uVar2;
  undefined1 uVar4;
  uint uVar3;
  byte *pbVar5;
  int *piVar6;
  byte *pbVar7;
  undefined2 uVar8;
  int iVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 unaff_SS;
  char local_1e;
  int local_1c;
  int local_1a;
  int local_18;
  int local_16;
  int local_14;
  int local_12;
  byte *local_c;
  int iStack_a;
  undefined4 local_8;
  
  if (param_3._2_2_ == 0 && (byte *)param_3 == (byte *)0x0) {
    uVar3 = 0;
LAB_0051_0570:
    uVar3 = uVar3 & 0xff00;
  }
  else {
    local_18 = 0;
    pbVar7 = (byte *)param_3;
    DEFI07_31_OCT_83_0002(0xff,1,0,0,(byte *)param_3,param_3._2_2_);
    _local_c = (byte *)CONCAT22(param_3._2_2_,pbVar7);
    local_1e = '\0';
    uVar8 = (undefined2)((ulong)param_1 >> 0x10);
    pbVar5 = (byte *)param_1;
    pbVar5[0xd] = 0;
    pbVar7 = pbVar5;
    while( true ) {
      iVar9 = (int)((ulong)_local_c >> 0x10);
      if (iVar9 == 0 && (byte *)_local_c == (byte *)0x0) break;
      UTARI2_0002(0x19,(byte *)_local_c,iVar9);
      local_8 = (byte *)CONCAT22(iVar9,pbVar7);
      local_18 = local_18 + 1;
      uVar10 = (undefined2)((ulong)_local_c >> 0x10);
      iVar9 = *(int *)((byte *)_local_c + 10);
      local_1c = *(int *)((byte *)_local_c + 0xc);
      local_12 = 0;
      uVar10 = (undefined2)((ulong)param_2 >> 0x10);
      piVar6 = (int *)param_2;
      local_1a = iVar9;
      if ((*param_2 == iVar9) && (piVar6[1] == local_1c)) {
        pbVar5[0xd] = 1;
      }
      while( true ) {
        bVar1 = *local_8;
        uVar4 = (undefined1)((uint)iVar9 >> 8);
        uVar3 = CONCAT11(uVar4,bVar1);
        if (3 < bVar1) break;
        uVar4 = 0;
        if (4 < bVar1) goto LAB_0051_0570;
        uVar2 = DELECT_09_MAY_84_0382
                          (piVar6,uVar10,&local_1c,unaff_SS,&local_1a,unaff_SS,
                           *(undefined2 *)((byte *)local_8 + 1),*(undefined2 *)local_8);
        pbVar7 = (byte *)local_8;
        uVar11 = (undefined2)((ulong)local_8 >> 0x10);
        if (((CONCAT11(uVar4,uVar2) >> 1 | CONCAT11(uVar4,uVar2) << 8) & 0x100) != 0) {
          *(int *)(pbVar5 + 4) = local_12;
          *(byte **)param_1 = (byte *)_local_c;
          *(int *)(pbVar5 + 2) = (int)((ulong)_local_c >> 0x10);
          *(int *)(pbVar5 + 6) = local_18;
          pbVar5[0xc] = *local_8;
          *(int *)(pbVar5 + 8) = local_1a;
          *(int *)(pbVar5 + 10) = local_1c;
          local_14 = local_1a;
          local_16 = local_1c;
                    /* WARNING: Switch is manually overridden */
          switch(*local_8) {
          case 0:
            local_14 = local_1a - *(int *)(pbVar7 + 1);
            break;
          case 1:
            local_14 = local_1a + *(int *)(pbVar7 + 1);
            break;
          case 2:
            local_16 = local_1c - *(int *)(pbVar7 + 1);
            break;
          case 3:
            local_16 = local_1c + *(int *)(pbVar7 + 1);
          }
          if ((*param_2 == local_14) && (piVar6[1] == local_16)) {
            pbVar5[0xd] = 2;
          }
          if (local_1e == -1) {
            pbVar5[0xd] = 5;
          }
          if (pbVar5[0xd] == 0) {
            pbVar5[0xd] = 3;
          }
          local_1e = -1;
        }
        local_12 = local_12 + 1;
        iVar9 = UTARI2_0002(4,pbVar7,uVar11);
        local_8 = (byte *)CONCAT22(uVar11,pbVar7);
      }
      uVar10 = (undefined2)((ulong)_local_c >> 0x10);
      pbVar7 = (byte *)_local_c;
      DEFI07_31_OCT_83_0002
                (CONCAT11(uVar4,0xff),CONCAT11(uVar4,1),pbVar7,uVar10,(byte *)param_3,param_3._2_2_)
      ;
      _local_c = (byte *)CONCAT22(uVar10,pbVar7);
    }
    if (local_1e == '\0') {
      uVar3 = 0;
      (pbVar5 + 4)[0] = 0;
      (pbVar5 + 4)[1] = 0;
      param_1[0] = 0;
      param_1[1] = 0;
      (pbVar5 + 2)[0] = 0;
      (pbVar5 + 2)[1] = 0;
      pbVar5[0xd] = 0;
      (pbVar5 + 6)[0] = 0;
      (pbVar5 + 6)[1] = 0;
    }
    else {
      uVar3 = CONCAT11((char)((ulong)_local_c >> 8),0xff);
    }
  }
  return uVar3;
}


// ---- DELECT_09_MAY_84_06df @ 0051:06df

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __stdcall16far DELECT_09_MAY_84_06df(undefined1 *param_1)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  int iVar3;
  undefined1 *puVar4;
  undefined1 *puVar5;
  undefined1 *puVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  undefined1 local_1a;
  int local_19;
  int local_b;
  undefined1 local_9;
  undefined1 *local_8;
  undefined2 uStack_6;
  
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  puVar4 = (undefined1 *)param_1;
  puVar6 = &local_1a;
  puVar5 = puVar4;
  for (iVar3 = 0x12; iVar3 != 0; iVar3 = iVar3 + -1) {
    puVar2 = puVar6;
    puVar6 = puVar6 + 1;
    puVar1 = puVar5;
    puVar5 = puVar5 + 1;
    *puVar2 = *puVar1;
  }
  puVar6 = puVar4;
  UTARI2_0002(0x12,puVar4,uVar7);
  local_8 = puVar6;
  uStack_6 = uVar7;
  UTARI2_0002(7,puVar6,uVar7);
  iVar3 = *(int *)(puVar4 + 1) + -0xe;
  puVar5 = local_8 + iVar3;
  puVar6 = puVar6 + iVar3;
  while( true ) {
    puVar6 = puVar6 + -1;
    puVar5 = puVar5 + -1;
    if (iVar3 == 0) break;
    iVar3 = iVar3 + -1;
    *puVar6 = *puVar5;
  }
  puVar6 = &local_1a;
  puVar5 = puVar4;
  for (iVar3 = 0x12; iVar3 != 0; iVar3 = iVar3 + -1) {
    puVar2 = puVar5;
    puVar5 = puVar5 + 1;
    puVar1 = puVar6;
    puVar6 = puVar6 + 1;
    *puVar2 = *puVar1;
  }
  puVar4[0xe] = 3;
  *(int *)(puVar4 + 0xf) = local_b + 0x28;
  *(int *)(puVar4 + 1) = local_19 + 0x28;
  puVar4[0x15] = 1;
  *(undefined2 *)(puVar4 + 0x11) = 0;
  *(undefined2 *)(puVar4 + 0x13) = 0;
  puVar4[0x18] = local_9;
  *(int *)(puVar4 + 0x16) = local_b + 4;
  UTARI2_0002(local_19 + 7,puVar4,uVar7);
  puVar4[0x20] = 5;
  *(undefined2 *)(puVar4 + 0x1c) = 0;
  *(undefined2 *)(puVar4 + 0x1c) = 0;
  return;
}


// ---- FUN_0051_07e9 @ 0051:07e9

ulong FUN_0051_07e9(int param_1,uint param_2)

{
  undefined2 unaff_DS;
  
  return CONCAT22((int)((ulong)param_2 * 0x10 >> 0x10),
                  *(undefined2 *)((int)((ulong)param_2 * 0x10) + param_1 * 2)) & 0xffff00ff;
}


// ---- DELECT_09_MAY_84_0806 @ 0051:0806

void __stdcall16far
DELECT_09_MAY_84_0806(undefined1 *param_1,undefined1 *param_2,int *param_3,undefined4 param_4)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  int iVar4;
  int iVar5;
  
  iVar2 = (int)((ulong)param_4 >> 0x10);
  iVar1 = (int)param_4;
  iVar4 = 0;
  iVar5 = 0;
  do {
    DEFI07_31_OCT_83_0002(0xff,8,iVar4,iVar5,(int)param_4,iVar2);
    uVar3 = (undefined2)((ulong)param_1 >> 0x10);
    if (iVar2 == 0 && iVar1 == 0) {
      ((undefined1 *)param_1)[1] = 0xff;
      return;
    }
    iVar4 = iVar1;
    iVar5 = iVar2;
  } while ((*param_3 != *(int *)(iVar1 + 10)) || (((int *)param_3)[1] != *(int *)(iVar1 + 0xc)));
  ((undefined1 *)param_1)[1] = *(undefined1 *)(iVar1 + 4);
  *param_1 = *(undefined1 *)(iVar1 + 0x2f);
  *param_2 = *(undefined1 *)(iVar1 + 0x2e);
  return;
}


// ---- DELECT_09_MAY_84_0898 @ 0051:0898

undefined2 __stdcall16far
DELECT_09_MAY_84_0898
          (uint param_1,byte *param_2,uint param_3,int *param_4,undefined4 param_5,
          undefined4 param_6)

{
  undefined4 uVar1;
  byte bVar2;
  byte bVar3;
  int iVar4;
  int iVar5;
  int *piVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 unaff_SS;
  undefined1 uVar11;
  bool bVar12;
  char local_11;
  byte local_10;
  byte local_f;
  byte local_e;
  byte local_d;
  int local_c;
  undefined2 uStack_a;
  int local_8;
  undefined2 uStack_6;
  
  uVar7 = (undefined2)((ulong)param_6 >> 0x10);
  uVar1 = *(undefined4 *)((int)param_6 + 2);
  uStack_a = (undefined2)((ulong)uVar1 >> 0x10);
  local_c = (int)uVar1;
  bVar2 = ~(*(char *)(local_c + 3) == '\0');
  uVar8 = (undefined2)((ulong)param_5 >> 0x10);
  iVar4 = (int)param_5;
  iVar5 = iVar4;
  UTARI2_0002(*(undefined2 *)(iVar4 + 1),iVar4,uVar8);
  local_d = 0;
  local_e = 0;
  local_f = 0;
  local_10 = 0;
  if (*param_4 == *(int *)(iVar5 + 10)) {
    local_e = 0xff;
  }
  uVar9 = (undefined2)((ulong)param_4 >> 0x10);
  piVar6 = (int *)param_4;
  if (piVar6[1] == *(int *)(iVar5 + 0xc)) {
    local_10 = 0xff;
  }
  if (*(int *)(iVar5 + 10) + *(int *)(iVar5 + 0x11) + -1 == *param_4) {
    local_d = 0xff;
  }
  if (*(int *)(iVar5 + 0xc) + *(int *)(iVar5 + 0x13) + -1 == piVar6[1]) {
    local_f = 0xff;
  }
  if ((local_d & 1) != 0) {
    *param_2 = 2;
  }
  if ((local_e & 1) != 0) {
    *param_2 = 1;
  }
  if ((local_f & 1) != 0) {
    *param_2 = 1;
  }
  if ((local_10 & 1) != 0) {
    *param_2 = 2;
  }
  if (param_1 == 0) {
    *param_2 = 1;
  }
  if (param_1 == 1) {
    *param_2 = 2;
  }
  if (param_1 == 3) {
    *param_2 = 0xd;
  }
  if (param_1 == 2) {
    *param_2 = 9;
  }
  uVar10 = (undefined2)((ulong)param_2 >> 0x10);
  local_8 = iVar5;
  uStack_6 = uVar8;
  DELECT_09_MAY_84_0806((byte *)param_2,uVar10,&local_11,unaff_SS,piVar6,uVar9,iVar4,uVar8);
  if (((byte *)param_2)[1] != 0xff) {
    if (((*(char *)(local_c + 3) != -1) && (local_11 == '\x01')) && ((bool)(bVar2 & 1))) {
      return 0xff;
    }
    if ((local_11 == '\x02') && (bVar2 == 0)) {
      return 0xff;
    }
    param_1 = (uint)*param_2;
    if (param_1 == 0) {
      *param_2 = 1;
      param_1 = 6;
    }
    else if (param_1 == 1) {
      *param_2 = 2;
      param_1 = 5;
    }
    else if (param_1 == 3) {
      *param_2 = 0xd;
      param_1 = 7;
    }
    else if (param_1 == 2) {
      *param_2 = 9;
    }
  }
  uVar11 = 0;
  bVar3 = DEFI20_14_JUL_83_0002
                    (piVar6[1],*param_4,*(undefined2 *)(local_8 + 0x11),
                     *(undefined2 *)(local_8 + 0x13),*(undefined2 *)(local_8 + 0xc),
                     *(undefined2 *)(local_8 + 10));
  if (((CONCAT11(uVar11,~bVar3) >> 1 | CONCAT11(uVar11,~bVar3) << 8) & 0x100) != 0) {
LAB_0051_0ab2:
    uVar7 = DEWR06_20_JUL_83_0002(param_3,(int)param_6,uVar7);
    return uVar7;
  }
  if (3 < (byte)param_3) {
    return 0xff;
  }
  if ((1 < *(uint *)(local_8 + 0x13)) && (1 < *(uint *)(local_8 + 0x11))) {
    bVar3 = 0;
    iVar5 = DEFI20_14_JUL_83_0002
                      (piVar6[1],*param_4,*(uint *)(local_8 + 0x11) - 2,
                       *(uint *)(local_8 + 0x13) - 2,*(int *)(local_8 + 0xc) + 1,
                       *(int *)(local_8 + 10) + 1);
    if ((((uint)bVar3 << 7 | iVar5 << 8) & 0x100) != 0) goto LAB_0051_0ab2;
  }
                    /* WARNING: Switch is manually overridden */
  switch(param_3 & 0xff) {
  case 0:
    bVar12 = (local_d & 1) != 0;
LAB_0051_0adb:
    if (!bVar12) goto LAB_0051_0b0f;
    if ((local_f & 1) == 0) {
      if ((local_10 & 1) == 0) {
        uVar7 = 4;
        goto LAB_0051_0b80;
      }
      goto LAB_0051_0b54;
    }
    break;
  case 1:
    bVar12 = (local_e & 1) != 0;
    if (!bVar12) goto LAB_0051_0adb;
    if ((local_f & 1) == 0) {
      if ((local_10 & 1) == 0) {
        uVar7 = 5;
        goto LAB_0051_0b80;
      }
      goto LAB_0051_0b6c;
    }
LAB_0051_0b30:
    if (bVar2 == 0) {
      uVar7 = 0;
    }
    else {
      uVar7 = 8;
    }
    goto LAB_0051_0b80;
  case 2:
    bVar12 = (local_f & 1) != 0;
LAB_0051_0b0f:
    if (!bVar12) {
      return 0xff;
    }
    if ((local_d & 1) == 0) {
      if ((local_e & 1) == 0) {
        uVar7 = 6;
        goto LAB_0051_0b80;
      }
      goto LAB_0051_0b30;
    }
    break;
  case 3:
    if ((local_10 & 1) == 0) {
      return 0xff;
    }
    if ((local_d & 1) == 0) {
      if ((local_e & 1) == 0) {
        uVar7 = 7;
        goto LAB_0051_0b80;
      }
LAB_0051_0b6c:
      if (bVar2 == 0) {
        uVar7 = 2;
      }
      else {
        uVar7 = 10;
      }
      goto LAB_0051_0b80;
    }
LAB_0051_0b54:
    if (bVar2 == 0) {
      uVar7 = 3;
    }
    else {
      uVar7 = 0xb;
    }
    goto LAB_0051_0b80;
  }
  if (bVar2 == 0) {
    uVar7 = 1;
  }
  else {
    uVar7 = 9;
  }
LAB_0051_0b80:
  uVar7 = FUN_0051_07e9(param_1,uVar7);
  return uVar7;
}


// ---- FUN_0051_0b93 @ 0051:0b93

byte FUN_0051_0b93(int param_1,byte *param_2,undefined2 param_3,int *param_4,undefined4 param_5,
                  undefined4 param_6)

{
  undefined4 uVar1;
  byte bVar2;
  byte bVar3;
  byte bVar4;
  int iVar5;
  int iVar6;
  int *piVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 unaff_SS;
  bool bVar11;
  char local_f;
  byte local_e;
  byte local_d;
  byte local_c;
  byte local_b;
  int local_a;
  undefined2 uStack_8;
  int local_6;
  undefined2 uStack_4;
  
  uVar1 = *(undefined4 *)((int)param_6 + 2);
  uStack_8 = (undefined2)((ulong)uVar1 >> 0x10);
  local_a = (int)uVar1;
  bVar11 = *(char *)(local_a + 3) != '\0';
  bVar3 = 0xff;
  if (bVar11) {
    bVar3 = 0;
  }
  bVar2 = ~!bVar11;
  uVar8 = (undefined2)((ulong)param_5 >> 0x10);
  iVar5 = (int)param_5;
  iVar6 = iVar5;
  UTARI2_0002(*(undefined2 *)(iVar5 + 1),iVar5,uVar8);
  _local_6 = CONCAT22(uVar8,iVar6);
  local_b = 0;
  local_c = 0;
  local_d = 0;
  local_e = 0;
  if (*param_4 == *(int *)(iVar6 + 10)) {
    local_c = 0xff;
  }
  uVar9 = (undefined2)((ulong)param_4 >> 0x10);
  piVar7 = (int *)param_4;
  if (piVar7[1] == *(int *)(iVar6 + 0xc)) {
    local_e = 0xff;
  }
  if (*(int *)(iVar6 + 10) + *(int *)(iVar6 + 0x11) + -1 == *param_4) {
    local_b = 0xff;
  }
  if (*(int *)(iVar6 + 0xc) + *(int *)(iVar6 + 0x13) + -1 == piVar7[1]) {
    local_d = 0xff;
  }
  if ((local_b & 1) != 0) {
    *param_2 = 2;
  }
  if ((local_c & 1) != 0) {
    *param_2 = 1;
  }
  if ((local_d & 1) != 0) {
    *param_2 = 1;
  }
  if ((local_e & 1) != 0) {
    *param_2 = 2;
  }
  if (param_1 == 0) {
    *param_2 = 1;
  }
  if (param_1 == 1) {
    *param_2 = 2;
  }
  if (param_1 == 3) {
    *param_2 = 0xd;
  }
  if (param_1 == 2) {
    *param_2 = 9;
  }
  uVar10 = (undefined2)((ulong)param_2 >> 0x10);
  DELECT_09_MAY_84_0806((byte *)param_2,uVar10,&local_f,unaff_SS,piVar7,uVar9,iVar5,uVar8);
  bVar4 = 0xff;
  if (((((byte *)param_2)[1] != 0xff) &&
      (((*(char *)(local_a + 3) == -1 || (local_f != '\x01')) ||
       (bVar4 = (byte)~bVar3 >> 1, !(bool)(bVar2 & 1))))) &&
     ((local_f != '\x02' || (bVar4 = (byte)~bVar3 >> 1, (bool)(bVar2 & 1))))) {
    bVar4 = *param_2;
    if (bVar4 == 0) {
      *param_2 = 1;
    }
    else if (bVar4 == 1) {
      *param_2 = 2;
    }
    else if (bVar4 == 3) {
      *param_2 = 0xd;
    }
    else if (bVar4 == 2) {
      *param_2 = 9;
    }
  }
  return bVar4;
}


// ---- FUN_0051_0d38 @ 0051:0d38

char FUN_0051_0d38(byte param_1,byte param_2,undefined4 param_3)

{
  byte bVar1;
  undefined4 uVar2;
  bool bVar3;
  
  uVar2 = *(undefined4 *)((int)param_3 + 2);
  bVar3 = *(char *)((int)uVar2 + 3) != '\0';
  bVar1 = param_1;
  if (param_1 < 4) {
    bVar1 = param_2;
  }
  if (bVar1 < 4) {
                    /* WARNING: Switch is manually overridden */
    switch(param_1) {
    case 0:
                    /* WARNING: Switch is manually overridden */
      switch(param_2) {
      case 1:
switchD_0051_0d74_caseD_b:
        return bVar3 + '\x03';
      case 2:
switchD_0051_0d74_caseD_c:
        return bVar3 + '\f';
      case 3:
switchD_0051_0d74_caseD_d:
        return bVar3 + '\t';
      }
      break;
    case 1:
                    /* WARNING: Switch is manually overridden */
      switch(param_2) {
      case 0:
        goto switchD_0051_0d74_caseD_b;
      case 2:
switchD_0051_0d74_caseD_16:
        return bVar3 + '\x15';
      case 3:
switchD_0051_0d74_caseD_17:
        return bVar3 + '\x0f';
      }
      break;
    case 2:
                    /* WARNING: Switch is manually overridden */
      switch(param_2) {
      case 0:
        goto switchD_0051_0d74_caseD_c;
      case 1:
        goto switchD_0051_0d74_caseD_16;
      case 3:
switchD_0051_0d74_caseD_25:
        return bVar3 + '\x06';
      }
      break;
    case 3:
                    /* WARNING: Switch is manually overridden */
      switch(param_2) {
      case 0:
        goto switchD_0051_0d74_caseD_d;
      case 1:
        goto switchD_0051_0d74_caseD_17;
      case 2:
        goto switchD_0051_0d74_caseD_25;
      }
    }
  }
  return -1;
}


// ---- DELECT_09_MAY_84_0e0a @ 0051:0e0a

undefined2 __stdcall16far
DELECT_09_MAY_84_0e0a
          (char param_1,undefined2 param_2,int *param_3,uint *param_4,undefined4 param_5,
          undefined4 param_6)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  uint local_1a;
  
  iVar5 = (int)((ulong)param_5 >> 0x10);
  iVar2 = (int)param_5;
  UTARI2_0002(*(undefined2 *)(iVar2 + 1),iVar2,iVar5);
  uVar6 = (undefined2)((ulong)param_6 >> 0x10);
  iVar3 = iVar2;
  DECT01_14_JUL_83_0002(*(undefined2 *)(iVar2 + 0xe),(int)param_6,uVar6);
  if (iVar5 != 0 || iVar3 != 0) {
    iVar4 = iVar3;
    UTARI2_0002(0xc,iVar3,iVar5);
    for (local_1a = 0; local_1a < *(uint *)(iVar3 + 4); local_1a = local_1a + 1) {
      iVar1 = local_1a * 0x13;
      if ((*(int *)(iVar2 + 10) + *(int *)(iVar4 + iVar1) == *param_3) &&
         (*(int *)(iVar2 + 0xc) + *(int *)(iVar4 + iVar1 + 2) == ((int *)param_3)[1])) {
        if (*(char *)(iVar4 + iVar1 + 0xe) != param_1) {
          return 0xff;
        }
        *param_4 = local_1a;
        uVar6 = FUN_0051_0d38(param_2,*(undefined2 *)(iVar4 + local_1a * 0x13 + 4),(int)param_6,
                              uVar6);
        return uVar6;
      }
    }
  }
  return 0xff;
}


// ---- DELECT_09_MAY_84_0ee6 @ 0051:0ee6

undefined2 __stdcall16far DELECT_09_MAY_84_0ee6(char param_1,char param_2,undefined4 *param_3)

{
  char cVar1;
  byte bVar2;
  undefined1 uVar3;
  undefined1 extraout_AH;
  undefined4 *puVar4;
  undefined4 *puVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  byte bVar8;
  
  puVar4 = (undefined4 *)param_3;
  uVar6 = (undefined2)((ulong)*param_3 >> 0x10);
  puVar5 = puVar4;
  UTARI2_0002(0x19,(int)*param_3,uVar6);
  uVar7 = (undefined2)((ulong)param_3 >> 0x10);
  if (*(char *)((int)puVar4 + 0xd) == '\x03') {
    if ((*(char *)(puVar4 + 3) != '\x01') && (*(char *)(puVar4 + 3) != '\0')) {
      if (param_1 == '\0') {
        if (param_2 != '\x01') {
          return 0xb4;
        }
        return 0xb5;
      }
      if (param_2 == '\x01') {
        return 0xb9;
      }
      return 0xb8;
    }
    if ((param_2 != '\x02') || (param_1 != '\0')) {
      if ((param_2 == '\x02') && (param_1 == -1)) {
        return 0xb7;
      }
      if (param_1 != '\0') {
        return 0xb6;
      }
      return 0xb2;
    }
  }
  else {
    if (*(char *)((int)puVar4 + 0xd) != '\x02') {
      return CONCAT11(extraout_AH,0xff);
    }
    bVar8 = 0xff;
    if (*(char *)(puVar5 + *(int *)(puVar4 + 1) + -1) != param_2) {
      bVar8 = 0;
    }
    cVar1 = DEWR04_14_JUN_84_0002(CONCAT11(extraout_AH,param_2));
    bVar2 = 0xff;
    if (cVar1 != *(char *)(puVar5 + *(int *)(puVar4 + 1) + -1)) {
      bVar2 = 0;
    }
    if (((bVar2 | bVar8) & 1) == 0) {
      uVar3 = DEWR04_14_JUN_84_0002(*(undefined2 *)(puVar5 + *(int *)(puVar4 + 1) + -1));
    }
    else {
      uVar3 = *(undefined1 *)(puVar5 + *(int *)(puVar4 + 1));
    }
    if (param_1 != '\0') {
                    /* WARNING: Switch is manually overridden */
      switch(uVar3) {
      case 0:
        return 0xb8;
      case 1:
        return 0xb9;
      case 2:
        return 0xb7;
      case 3:
        return 0xb6;
      }
    }
                    /* WARNING: Switch is manually overridden */
    switch(uVar3) {
    case 0:
      return 0xb4;
    case 1:
      return 0xb5;
    case 3:
      return 0xb2;
    }
  }
  return 0xb3;
}


// ---- FUN_0051_103a @ 0051:103a

undefined1
FUN_0051_103a(undefined4 *param_1,uint param_2,undefined4 param_3,undefined4 param_4,
             undefined4 param_5)

{
  undefined4 uVar1;
  byte bVar2;
  char cVar3;
  undefined1 uVar4;
  uint in_AX;
  int iVar5;
  int iVar6;
  undefined4 *puVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  byte bVar12;
  bool bVar13;
  bool bVar14;
  undefined4 local_6;
  
  uVar1 = *(undefined4 *)((int)param_5 + 2);
  uVar8 = (undefined2)((ulong)uVar1 >> 0x10);
  iVar6 = (int)uVar1;
  uVar11 = (undefined2)((ulong)param_4 >> 0x10);
  puVar7 = (undefined4 *)param_1;
  uVar9 = (undefined2)((ulong)param_1 >> 0x10);
  if (*(char *)(iVar6 + 3) != '\x01') goto switchD_0051_026d_caseD_7b;
  bVar13 = *(char *)((int)param_4 + 5) == '\x03';
  do {
    bVar14 = true;
    cVar3 = (char)in_AX;
    if (bVar13) {
LAB_0051_10d1:
      if (bVar14) goto LAB_0051_1151;
      bVar13 = cVar3 == '\x03';
      goto LAB_0051_1125;
    }
switchD_0051_026d_caseD_7b:
    bVar12 = 0;
    uVar10 = (undefined2)((ulong)param_3 >> 0x10);
    bVar2 = DELECT_09_MAY_84_04cc(puVar7,uVar9,(int)param_3,uVar10,(int)param_4,uVar11);
    bVar12 = (((uint)bVar12 << 7 | (uint)(byte)~bVar2 << 8) & 0x100) != 0;
    if (!(bool)bVar12) {
      local_6 = *param_1;
      iVar5 = FUN_0051_0465((int)param_3,uVar10,(int)local_6,(int)((ulong)local_6 >> 0x10));
      bVar12 = (((uint)bVar12 << 7 | iVar5 << 8) & 0x100) != 0;
    }
    if ((bool)bVar12) goto LAB_0051_1151;
    if (*(char *)((int)puVar7 + 0xd) != '\x03') {
      if (*(char *)((int)puVar7 + 0xd) != '\x02') goto LAB_0051_1151;
      uVar11 = (undefined2)((ulong)local_6 >> 0x10);
      iVar5 = (int)local_6;
      UTARI2_0002(0x19,iVar5,uVar11);
      cVar3 = DEWR04_14_JUN_84_0002(param_2);
      if (cVar3 == *(char *)(iVar5 + (*(int *)(puVar7 + 1) + -1) * 4)) goto LAB_0051_1151;
      bVar13 = *(char *)(iVar5 + *(int *)(puVar7 + 1) * 4) == (char)param_2;
      goto LAB_0051_1125;
    }
    if (3 < *(byte *)(puVar7 + 3)) goto LAB_0051_1151;
                    /* WARNING: Switch is manually overridden */
    switch(*(undefined1 *)(puVar7 + 3)) {
    case 2:
      bVar14 = (char)param_2 == '\x02';
      cVar3 = (char)param_2;
      goto LAB_0051_10d1;
    }
    in_AX = param_2 & 0xff;
    bVar13 = (char)param_2 == '\x01';
    if (!bVar13) {
      bVar13 = (char)param_2 == '\0';
LAB_0051_1125:
      if (bVar13) {
LAB_0051_1151:
        uVar4 = 0xff;
      }
      else {
        if (*(char *)(iVar6 + 3) == '\0') {
          uVar8 = 0;
        }
        else {
          uVar8 = 0xff;
        }
        uVar4 = DELECT_09_MAY_84_0ee6(uVar8,param_2,puVar7,uVar9);
      }
      return uVar4;
    }
  } while( true );
}


// ---- DELECT_09_MAY_84_115a @ 0051:115a

undefined2 __stdcall16far
DELECT_09_MAY_84_115a
          (undefined4 param_1,uint param_2,undefined4 param_3,undefined4 param_4,undefined4 param_5)

{
  undefined4 uVar1;
  byte bVar2;
  undefined2 uVar3;
  byte bVar4;
  byte bVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 unaff_SS;
  bool bVar10;
  bool bVar11;
  undefined1 local_20 [4];
  int local_1c;
  byte local_14;
  char local_13;
  int local_12;
  undefined2 local_10;
  int local_e;
  undefined2 uStack_c;
  int local_6;
  undefined2 uVar9;
  
  uVar7 = (undefined2)((ulong)param_5 >> 0x10);
  uVar1 = *(undefined4 *)((int)param_5 + 2);
  local_10 = (undefined2)((ulong)uVar1 >> 0x10);
  local_12 = (int)uVar1;
  uVar8 = (undefined2)((ulong)param_4 >> 0x10);
  uVar3 = (undefined2)param_3;
  uVar9 = (undefined2)((ulong)param_3 >> 0x10);
  if (*(char *)(local_12 + 3) == '\x01') {
    uVar3 = FUN_0051_103a((int)param_1,(int)((ulong)param_1 >> 0x10),param_2,uVar3,uVar9,
                          (int)param_4,uVar8,(int)param_5,uVar7);
    return uVar3;
  }
  bVar2 = DELECT_09_MAY_84_04cc(local_20,unaff_SS,uVar3,uVar9,(int)param_4,uVar8);
  bVar5 = 0xff;
  if (local_14 < 4) {
    bVar5 = 0;
  }
  bVar4 = 0xff;
  if ((byte)param_2 < 4) {
    bVar4 = 0;
  }
  if (((~bVar2 | bVar5 | bVar4) & 1) != 0) {
    return 0xff;
  }
  uVar7 = local_20._2_2_;
  iVar6 = local_20._0_2_;
  UTARI2_0002(0x19,iVar6,uVar7);
  local_6 = local_1c;
  local_e = iVar6;
  uStack_c = uVar7;
  bVar2 = FUN_0051_0465(uVar3,uVar9,local_20._0_2_,local_20._2_2_);
  bVar5 = 0xff;
  if (local_13 != '\x02') {
    bVar5 = 0;
  }
  if ((~bVar2 & bVar5 & 1) == 0) {
                    /* WARNING: Switch is manually overridden */
    switch(param_2 & 0xff) {
    case 1:
                    /* WARNING: Switch is manually overridden */
      switch(local_14) {
      default:
        return 0xff;
      case 2:
        return 0x78;
      }
    case 2:
                    /* WARNING: Switch is manually overridden */
      switch(local_14) {
      default:
        return 0x75;
      case 2:
        return 0xff;
      }
    case 3:
                    /* WARNING: Switch is manually overridden */
      switch(local_14) {
      default:
        return 0x6f;
      case 2:
        return 0xff;
      }
    }
                    /* WARNING: Switch is manually overridden */
    switch(local_14) {
    default:
      return 0xff;
    case 2:
      return 0x72;
    }
  }
                    /* WARNING: Switch is manually overridden */
  switch(param_2 & 0xff) {
  case 0:
    if (*(char *)(local_e + local_6 * 4 + 3) == '\x0f') {
      return 0xae;
    }
    bVar11 = false;
    if (*(char *)(local_e + local_6 * 4 + 3) == '\x15') {
      return 0xb0;
    }
    break;
  case 1:
    if (*(char *)(local_e + local_6 * 4 + 3) == '\t') {
      return 0xaf;
    }
    bVar10 = *(char *)(local_e + local_6 * 4 + 3) == '\f';
    goto LAB_0051_126c;
  case 2:
    if (*(char *)(local_e + local_6 * 4 + 3) == '\x0f') {
      return 0xab;
    }
    bVar11 = *(char *)(local_e + local_6 * 4 + 3) == '\t';
    break;
  case 3:
    if (*(char *)(local_e + local_6 * 4 + 3) == '\f') {
      return 0xac;
    }
    bVar11 = *(char *)(local_e + local_6 * 4 + 3) == '\x15';
    goto LAB_0051_12c4;
  }
  bVar10 = false;
  if (bVar11) {
    return 0xaa;
  }
LAB_0051_126c:
  bVar11 = false;
  if (bVar10) {
    return 0xb1;
  }
LAB_0051_12c4:
  if (!bVar11) {
    return 0xff;
  }
  return 0xad;
}


// ---- DELECT_09_MAY_84_134d @ 0051:134d

undefined2 __stdcall16far
DELECT_09_MAY_84_134d
          (int param_1,undefined4 param_2,undefined4 param_3,undefined2 param_4,int *param_5,
          int *param_6,undefined4 param_7)

{
  undefined4 uVar1;
  uint uVar2;
  uint uVar3;
  undefined2 uVar4;
  int iVar5;
  int iVar6;
  int *piVar7;
  int *piVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  undefined1 local_d;
  undefined1 uStack_c;
  undefined4 local_8;
  
  uVar10 = (undefined2)((ulong)param_7 >> 0x10);
  iVar5 = (int)param_7;
  uVar1 = *(undefined4 *)(iVar5 + 2);
  uVar11 = (undefined2)((ulong)uVar1 >> 0x10);
  iVar6 = (int)uVar1;
  uStack_c = (undefined1)uVar1;
  local_8 = (int *)CONCAT22(uVar11,(int *)(iVar6 + 0x1c));
  if (*(char *)(iVar6 + 3) == '\x01') {
    local_d = 2;
  }
  else {
    local_d = 1;
  }
  *param_6 = *param_5 - *local_8;
  uVar12 = (undefined2)((ulong)param_5 >> 0x10);
  piVar7 = (int *)param_5;
  uVar2 = piVar7[1] - *(int *)(iVar6 + 0x1e);
  uVar11 = (undefined2)((ulong)param_6 >> 0x10);
  piVar8 = (int *)param_6;
  piVar8[1] = uVar2;
  uVar3 = uVar2 & 0xff00;
  *(undefined1 *)(piVar8 + 2) = 0;
  *(undefined2 *)((int)piVar8 + 5) = 0xe;
  *(undefined1 *)((int)piVar8 + 7) = 4;
  piVar8[4] = 1;
  piVar8[5] = 1;
  if (param_3._2_2_ != 0 || (int)param_3 != 0) {
    uVar3 = CONCAT11((char)(uVar2 >> 8),*(undefined1 *)((int)param_3 + 5));
  }
  if (7 < (byte)uVar3) {
    return 0xfe6e;
  }
  uVar9 = (undefined2)param_2;
  uVar13 = (undefined2)((ulong)param_2 >> 0x10);
                    /* WARNING: Switch is manually overridden */
  switch(uVar3 & 0xff) {
  case 0:
    iVar5 = DEWR06_20_JUL_83_0002(param_4,iVar5,uVar10);
    break;
  case 1:
    if (param_1 != 4) {
      FUN_0051_0b93(param_1,uVar9,uVar13,param_4,piVar7,uVar12,(int)param_3,param_3._2_2_,iVar5,
                    uVar10);
      goto LAB_0051_14eb;
    }
    iVar5 = DELECT_09_MAY_84_0898
                      (4,uVar9,uVar13,param_4,piVar7,uVar12,(int)param_3,param_3._2_2_,iVar5,uVar10)
    ;
    break;
  case 2:
    uVar4 = CONCAT11(uStack_c,local_d);
    goto LAB_0051_148e;
  case 3:
    iVar5 = FUN_0051_103a(uVar9,uVar13,param_4,piVar7,uVar12,(int)param_3,param_3._2_2_,iVar5,uVar10
                         );
    break;
  case 4:
    iVar5 = DELECT_09_MAY_84_115a(uVar9,uVar13);
    break;
  case 5:
    uVar4 = CONCAT11((char)(uVar3 >> 8),3);
LAB_0051_148e:
    iVar5 = DELECT_09_MAY_84_0e0a
                      (uVar4,param_4,piVar7,uVar12,uVar9,uVar13,(int)param_3,param_3._2_2_,iVar5,
                       uVar10);
    break;
  case 6:
    piVar8[6] = 0xff;
    goto LAB_0051_14eb;
  }
  piVar8[6] = iVar5;
LAB_0051_14eb:
  if (piVar8[6] == 0xff) {
    uVar10 = 0xfede;
  }
  else {
    uVar10 = 2;
  }
  return uVar10;
}


