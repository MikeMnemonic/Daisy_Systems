// ---- FUN_00cf_0002 @ 00cf:0002

undefined2 FUN_00cf_0002(undefined4 param_1)

{
  uint *puVar1;
  uint *puVar2;
  int iVar3;
  uint uVar4;
  int iVar5;
  uint *puVar6;
  uint *puVar7;
  uint *puVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 unaff_SS;
  uint local_1a;
  int local_18;
  undefined1 local_16 [8];
  uint *local_e;
  undefined2 uStack_c;
  undefined4 local_a;
  uint *local_6;
  
  uVar9 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  local_6 = (uint *)*(undefined4 *)(iVar5 + 0x2e);
  uVar10 = (undefined2)((ulong)local_6 >> 0x10);
  puVar6 = (uint *)local_6;
  if (puVar6[2] == puVar6[5] || puVar6[2] - puVar6[5] < 0x16) {
    puVar6[3] = puVar6[2];
    puVar6[5] = puVar6[2];
    return 2;
  }
  iVar3 = SYSL_0087(0,*(undefined2 *)(iVar5 + 0x33),0,local_16,unaff_SS);
  if (-1 < iVar3) {
    uVar10 = (undefined2)((ulong)local_6 >> 0x10);
    puVar6 = (uint *)local_6;
    local_1a = puVar6[3];
    UTARI2_0002(puVar6[5],(int)local_16._0_4_,SUB42(local_16._0_4_,2));
    local_18 = 0;
    local_e = puVar6;
    uStack_c = uVar10;
    while( true ) {
      uVar10 = (undefined2)((ulong)local_6 >> 0x10);
      if (((uint *)local_6)[2] <= local_1a) break;
      uVar10 = (undefined2)((ulong)*(uint **)local_6 >> 0x10);
      puVar6 = (uint *)*(uint **)local_6;
      UTARI2_0002(local_1a,puVar6,uVar10);
      local_a = (uint *)CONCAT22(uVar10,puVar6);
      if (0x15 < *local_a && puVar6[1] != 0xffff) {
        puVar7 = puVar6;
        puVar8 = local_e;
        for (uVar4 = *local_a; uVar4 != 0; uVar4 = uVar4 - 1) {
          puVar2 = puVar8;
          puVar8 = (uint *)((int)puVar8 + 1);
          puVar1 = puVar7;
          puVar7 = (uint *)((int)puVar7 + 1);
          *(char *)puVar2 = (char)*puVar1;
        }
        UTARI2_0002(*local_a,local_e,uStack_c);
        local_18 = local_18 + *local_a;
        local_e = puVar6;
        uStack_c = uVar10;
      }
      local_1a = local_1a + *local_a;
    }
    if (local_18 + ((uint *)local_6)[5] == *(int *)(iVar5 + 0x33)) {
      iVar5 = SYSL_0090((int)*(undefined4 *)local_6,(int)((ulong)*(undefined4 *)local_6 >> 0x10));
      uVar9 = (undefined2)((ulong)local_6 >> 0x10);
      puVar6 = (uint *)local_6;
      *local_6 = (uint)local_16._0_4_;
      puVar6[1] = SUB42(local_16._0_4_,2);
      puVar6[3] = puVar6[5];
      if (-1 < iVar5) {
        return 2;
      }
      return 0xfef6;
    }
    return 0xfef5;
  }
  return 0xfef7;
}


// ---- FUN_00cf_01b8 @ 00cf:01b8

undefined2 FUN_00cf_01b8(int *param_1,uint *param_2,undefined4 param_3)

{
  uint uVar1;
  int *piVar2;
  int *piVar3;
  bool bVar4;
  int iVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  int local_8;
  
  uVar7 = (undefined2)((ulong)param_3 >> 0x10);
  iVar6 = (int)param_3;
  piVar2 = (int *)*(undefined4 *)(iVar6 + 0x2e);
  uVar8 = (undefined2)((ulong)piVar2 >> 0x10);
  piVar3 = (int *)piVar2;
  if (piVar3[1] == 0 && *piVar2 == 0 || piVar3[2] == 0) {
    if (*(int *)(iVar6 + 0x33) == 0) {
      return 0xfeea;
    }
    if (*(uint *)(iVar6 + 0x33) < *param_2) {
      return 0xfeeb;
    }
    iVar5 = SYSL_0087(0,*(undefined2 *)(iVar6 + 0x33),0,piVar3,uVar8);
    if (iVar5 < 0) {
      return 0xfef7;
    }
    piVar3[2] = *(int *)(iVar6 + 0x33);
    piVar3[3] = *(int *)(iVar6 + 0x33);
    piVar3[5] = *(int *)(iVar6 + 0x33);
  }
  else {
    bVar4 = false;
    if ((uint)piVar3[5] < *param_2) {
      bVar4 = true;
    }
    else if (((uint)piVar3[3] < *param_2) && (iVar5 = FUN_00cf_0002(iVar6,uVar7), iVar5 < 0)) {
      bVar4 = true;
    }
    if (bVar4) {
      if (piVar3[1] == 0 && *piVar2 == 0) {
        local_8 = 2;
      }
      else {
        local_8 = SYSL_0090((int)*(undefined4 *)piVar2,(int)((ulong)*(undefined4 *)piVar2 >> 0x10));
      }
      *piVar2 = 0;
      piVar3[1] = 0;
      piVar3[2] = 0;
      *(undefined1 *)(iVar6 + 0x32) = 0;
      if (-1 < local_8) {
        return 0xfeeb;
      }
      return 0xfef6;
    }
  }
  iVar6 = piVar3[3];
  uVar1 = *param_2;
  *param_1 = iVar6 - uVar1;
  if (iVar6 - uVar1 == 1) {
    *param_1 = 0;
    *param_2 = *param_2 + 1;
  }
  piVar3[3] = *param_1;
  piVar3[5] = piVar3[5] - *param_2;
  return 2;
}


// ---- DSHOVR_18_DEC_84_0387 @ 00cf:0387

int __stdcall16far
DSHOVR_18_DEC_84_0387
          (int param_1,int param_2,int param_3,int param_4,int param_5,undefined4 param_6)

{
  int iVar1;
  int iVar2;
  int *piVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  int local_34;
  undefined2 local_32;
  undefined2 uStack_30;
  undefined1 local_2e [26];
  undefined1 local_14;
  undefined1 local_13;
  int *local_12;
  undefined2 local_10;
  undefined4 local_e;
  undefined4 *local_a;
  undefined2 local_6;
  
  uVar4 = (undefined2)((ulong)param_6 >> 0x10);
  iVar2 = (int)param_6;
  if (*(char *)(iVar2 + 0x32) == '\0') {
    return 2;
  }
  local_34 = param_3 * param_2 * 2 + 0x15;
  iVar1 = FUN_00cf_01b8(&local_6,unaff_SS,&local_34,unaff_SS,iVar2,uVar4);
  if (-1 < iVar1) {
    local_a = (undefined4 *)*(undefined4 *)(iVar2 + 0x2e);
    uVar5 = (undefined2)((ulong)*local_a >> 0x10);
    piVar3 = (int *)(int *)*local_a;
    UTARI2_0002(local_6,piVar3,uVar5);
    local_e = (int *)CONCAT22(uVar5,piVar3);
    *local_e = local_34;
    piVar3[1] = param_1;
    *(undefined1 *)(piVar3 + 6) = 0xff;
    *(int *)((int)piVar3 + 0xd) = param_5 - *(int *)(iVar2 + 0x2a);
    *(int *)((int)piVar3 + 0xf) = param_4 - *(int *)(iVar2 + 0x2c);
    *(int *)((int)piVar3 + 0x13) = param_2;
    *(int *)((int)piVar3 + 0x11) = param_3;
    piVar3[2] = *(uint *)((int)piVar3 + 0xd) / *(uint *)(iVar2 + 0x3d);
    piVar3[3] = *(uint *)((int)piVar3 + 0xf) / *(uint *)(iVar2 + 0x3d);
    piVar3[4] = ((param_3 + *(int *)((int)piVar3 + 0xd)) - 1U) / *(uint *)(iVar2 + 0x3d);
    piVar3[5] = ((param_2 + *(int *)((int)piVar3 + 0xf)) - 1U) / *(uint *)(iVar2 + 0x3d);
    local_14 = *(undefined1 *)(iVar2 + 0x14);
    local_13 = *(undefined1 *)(iVar2 + 0x15);
    local_12 = piVar3 + 6;
    uStack_30 = (undefined2)((ulong)*(undefined4 *)(iVar2 + 0x10) >> 0x10);
    local_32 = (undefined2)*(undefined4 *)(iVar2 + 0x10);
    local_10 = uVar5;
    SCRL_0024(local_32,uStack_30);
    iVar2 = SCRL_006c(local_2e,unaff_SS);
    SCRL_001b(local_32,uStack_30);
    if (-1 < iVar2) {
      return 2;
    }
    return -0x113;
  }
  *(undefined1 *)(iVar2 + 0x32) = 0;
  if (iVar1 != -0x116 && iVar1 != -0x115) {
    DSHUTL_08_MAR_84_0615
              (iVar1,(int)*(undefined4 *)(iVar2 + 0x89),
               (int)((ulong)*(undefined4 *)(iVar2 + 0x89) >> 0x10));
    return iVar1;
  }
  return 2;
}


// ---- DSHOVR_18_DEC_84_056b @ 00cf:056b

undefined2 __stdcall16far DSHOVR_18_DEC_84_056b(int param_1,uint *param_2,undefined4 param_3)

{
  uint *puVar1;
  byte bVar2;
  byte bVar3;
  uint *puVar4;
  byte bVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  uint uVar9;
  uint uVar10;
  uint *puVar11;
  undefined2 uVar12;
  int iVar13;
  undefined2 uVar14;
  undefined2 uVar15;
  undefined2 unaff_SS;
  bool bVar16;
  uint local_36;
  undefined1 local_30 [26];
  undefined1 local_16;
  undefined1 local_15;
  uint *local_14;
  int local_12;
  uint *local_10;
  int iStack_e;
  undefined4 local_c;
  uint *local_8;
  
  uVar12 = (undefined2)((ulong)param_3 >> 0x10);
  iVar8 = (int)param_3;
  local_8 = (uint *)*(undefined4 *)(iVar8 + 0x2e);
  iVar13 = (int)((ulong)local_8 >> 0x10);
  puVar4 = (uint *)local_8;
  if (iVar13 == 0 && puVar4 == (uint *)0x0) {
    return 2;
  }
  local_c._2_2_ = (int)((ulong)*(undefined4 *)local_8 >> 0x10);
  local_c._0_2_ = (int)*(undefined4 *)local_8;
  if ((local_c._2_2_ == 0 && (int)local_c == 0 || param_1 == 0) || puVar4[2] == puVar4[5]) {
    return 2;
  }
  UTARI2_0002(puVar4[2],(int)local_c,local_c._2_2_);
  _local_10 = (uint *)CONCAT22(iVar13,puVar4);
  uVar14 = (undefined2)((ulong)local_8 >> 0x10);
  puVar4 = (uint *)local_8;
  UTARI2_0002(puVar4[3],(int)local_c,local_c._2_2_);
  local_c = (uint *)CONCAT22(uVar14,puVar4);
  local_16 = *(undefined1 *)(iVar8 + 0x14);
  local_15 = *(undefined1 *)(iVar8 + 0x15);
  uVar14 = (undefined2)((ulong)local_8 >> 0x10);
  local_36 = ((uint *)local_8)[2] - ((uint *)local_8)[5];
  do {
    iVar13 = (int)((ulong)local_c >> 0x10);
    puVar4 = (uint *)local_c;
    uVar9 = iVar13 + ((uint)puVar4 >> 4);
    uVar10 = (int)((ulong)_local_10 >> 0x10) + ((uint)(uint *)_local_10 >> 4);
    bVar16 = uVar9 < uVar10;
    if (uVar9 == uVar10) {
      bVar16 = ((byte)local_c & 0xf) < ((byte)_local_10 & 0xf);
    }
    if (!(bool)(bVar16 & local_36 != 0)) {
      return 2;
    }
    bVar2 = 0xff;
    if (*local_c < 0x16) {
      bVar2 = 0;
    }
    bVar5 = 0xff;
    if (puVar4[1] == 0xffff) {
      bVar5 = 0;
    }
    bVar16 = (bVar2 & bVar5) == 0;
    puVar11 = (uint *)param_2;
    iVar6 = param_1;
    do {
      iVar7 = iVar6;
      iVar6 = iVar7;
      if (iVar7 == 0) goto LAB_00cf_06a0;
      do {
        if (iVar6 == 0) break;
        iVar6 = iVar6 + -1;
        puVar1 = puVar11;
        puVar11 = puVar11 + 1;
        bVar16 = puVar4[1] == *puVar1;
      } while (!bVar16);
    } while (!bVar16);
    iVar7 = iVar7 - iVar6;
LAB_00cf_06a0:
    bVar3 = 0xff;
    if (iVar7 == 0) {
      bVar3 = 0;
    }
    if ((bVar3 & bVar2 & bVar5 & 1) != 0) {
      local_14 = puVar4 + 6;
      uVar15 = (undefined2)((ulong)*(undefined4 *)(iVar8 + 0x10) >> 0x10);
      uVar14 = (undefined2)*(undefined4 *)(iVar8 + 0x10);
      local_12 = iVar13;
      SCRL_0024(uVar14,uVar15);
      iVar13 = SCRL_0075(local_30,unaff_SS);
      SCRL_001b(uVar14,uVar15);
      if (iVar13 < 0) {
        return 0xfeec;
      }
      ((uint *)local_c)[1] = 0xffff;
      uVar14 = (undefined2)((ulong)local_8 >> 0x10);
      ((uint *)local_8)[5] = ((uint *)local_8)[5] + *local_c;
      if (local_36 < *local_c) {
        return 0xfef5;
      }
      local_36 = local_36 - *local_c;
    }
    uVar14 = (undefined2)((ulong)local_c >> 0x10);
    puVar4 = (uint *)local_c;
    UTARI2_0002(*local_c,puVar4,uVar14);
    local_c = (uint *)CONCAT22(uVar14,puVar4);
  } while( true );
}


// ---- DSHOVR_18_DEC_84_0766 @ 00cf:0766

uint __stdcall16far DSHOVR_18_DEC_84_0766(undefined4 param_1)

{
  uint *puVar1;
  uint *puVar2;
  uint uVar3;
  int iVar4;
  byte bVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  iVar6 = (int)param_1;
  puVar1 = (uint *)*(undefined4 *)(iVar6 + 0x2e);
  uVar8 = (undefined2)((ulong)puVar1 >> 0x10);
  puVar2 = (uint *)puVar1;
  uVar3 = puVar2[1] | *puVar1;
  iVar4 = CONCAT11((char)(uVar3 >> 8),0xff);
  if (uVar3 != 0) {
    iVar4 = iVar4 + 1;
  }
  bVar5 = 0xff;
  if (puVar2[2] != 0) {
    bVar5 = 0;
  }
  if (uVar3 != 0 && puVar2[2] != 0) {
    puVar2[2] = *(uint *)(iVar6 + 0x33);
    puVar2[3] = *(uint *)(iVar6 + 0x33);
    uVar3 = *(uint *)(iVar6 + 0x33);
    puVar2[5] = uVar3;
    return uVar3;
  }
  return CONCAT11((char)((uint)iVar4 >> 8),(byte)((byte)iVar4 | bVar5) >> 1);
}


