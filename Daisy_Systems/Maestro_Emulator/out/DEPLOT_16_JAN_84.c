// ---- FUN_006b_0002 @ 006b:0002

int FUN_006b_0002(undefined2 *param_1,undefined4 param_2)

{
  undefined2 *puVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  undefined2 *puVar5;
  undefined2 *puVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined1 local_166 [15];
  undefined1 local_157;
  int local_6;
  undefined2 uStack_4;
  
  uVar7 = (undefined2)((ulong)param_2 >> 0x10);
  uVar2 = *(undefined4 *)((int)param_2 + 6);
  uVar8 = (undefined2)((ulong)uVar2 >> 0x10);
  iVar4 = (int)uVar2;
  UTARI2_0002(0x12,iVar4,uVar8);
  uVar9 = (undefined2)((ulong)param_1 >> 0x10);
  puVar5 = (undefined2 *)param_1;
  puVar6 = puVar5;
  for (iVar3 = 0x41; iVar3 != 0; iVar3 = iVar3 + -1) {
    puVar1 = puVar6;
    puVar6 = (undefined2 *)((int)puVar6 + 1);
    *(undefined1 *)puVar1 = 0;
  }
  local_6 = iVar4;
  uStack_4 = uVar8;
  iVar3 = DECNFG_21_JUN_84_0239(puVar5 + 6,uVar9,0x57,0x29,unaff_DS,(int)param_2,uVar7);
  if (-1 < iVar3) {
    iVar3 = SYSL_013b(0x160,local_166,unaff_SS);
    if (-1 < iVar3) {
      *(undefined1 *)(puVar5 + 0xb) = local_157;
      *param_1 = *(undefined2 *)(local_6 + 10);
      puVar5[1] = *(undefined2 *)(local_6 + 0xc);
      puVar5[2] = *(undefined2 *)(local_6 + 0x11);
      puVar5[3] = *(undefined2 *)(local_6 + 0x13);
      *(undefined1 *)(puVar5 + 4) = 2;
      *(undefined1 *)((int)puVar5 + 9) = 1;
      *(undefined1 *)((int)puVar5 + 0xb) = 0xff;
      *(undefined1 *)(puVar5 + 10) = 0;
      *(undefined1 *)((int)puVar5 + 0x15) = 0xff;
      return 2;
    }
    return -0x241;
  }
  return iVar3;
}


// ---- FUN_006b_00f3 @ 006b:00f3

undefined2 FUN_006b_00f3(undefined4 param_1,undefined4 param_2)

{
  int iVar1;
  int in_CX;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  int local_6;
  int iStack_4;
  
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  local_6 = in_CX;
  iStack_4 = in_CX;
  iVar1 = SYSL_0009(*(undefined2 *)(iVar2 + 0x50),1,3,0x3a,&local_6,unaff_SS);
  if (-1 < iVar1) {
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    iVar1 = (int)param_1;
    *(int *)(iVar1 + 0x2d) = local_6;
    *(int *)(iVar1 + 0x2f) = iStack_4;
    *(undefined1 *)(local_6 + 0x1a) = *(undefined1 *)(iVar2 + 0x58);
    *(undefined1 *)(local_6 + 0x1b) = *(undefined1 *)(iVar2 + 0x59);
    *(undefined1 *)(local_6 + 0x24) = *(undefined1 *)(iVar1 + 8);
    *(undefined1 *)(local_6 + 0x25) = *(undefined1 *)(iVar1 + 0xb);
    *(undefined1 *)(local_6 + 0x26) = *(undefined1 *)(iVar1 + 9);
    *(undefined1 *)(local_6 + 0x27) = 3;
    *(undefined2 *)(local_6 + 0x28) = 0;
    *(undefined2 *)(local_6 + 0x2a) = 0;
    *(undefined2 *)(local_6 + 0x2c) = 0;
    *(undefined2 *)(local_6 + 0x2e) = 0;
    *(undefined2 *)(local_6 + 0x30) = 0;
    *(undefined2 *)(local_6 + 0x32) = 0;
    *(undefined2 *)(local_6 + 0x34) = 0;
    *(undefined2 *)(local_6 + 0x36) = 0;
    *(undefined2 *)(local_6 + 0x38) = unaff_DS;
    return 2;
  }
  return 0xfeb7;
}


// ---- FUN_006b_01d5 @ 006b:01d5

undefined2 FUN_006b_01d5(uint *param_1,undefined2 *param_2,undefined4 param_3)

{
  uint uVar1;
  uint uVar2;
  uint uVar3;
  uint uVar4;
  undefined4 uVar5;
  undefined1 uVar6;
  int iVar7;
  undefined2 *puVar8;
  uint *puVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 unaff_SS;
  undefined2 local_18;
  undefined2 local_16;
  undefined2 local_14;
  undefined2 local_12;
  uint local_10;
  uint local_e;
  uint local_c;
  uint local_a;
  int local_8;
  undefined1 local_6 [4];
  
  iVar7 = DEIDSH_17_JAN_84_0430(local_6,unaff_SS,(int)param_3,(int)((ulong)param_3 >> 0x10));
  if (iVar7 < 0) {
    return 0xfda5;
  }
  uVar10 = local_6._2_2_;
  iVar7 = local_6._0_2_;
  *param_2 = *(undefined2 *)(iVar7 + 0x10);
  uVar11 = (undefined2)((ulong)param_2 >> 0x10);
  puVar8 = (undefined2 *)param_2;
  puVar8[1] = *(undefined2 *)(iVar7 + 0x12);
  puVar8[2] = *(undefined2 *)(iVar7 + 4);
  puVar8[3] = *(undefined2 *)(iVar7 + 6);
  puVar8[4] = *(undefined2 *)(iVar7 + 0x1a);
  puVar8[5] = *(undefined2 *)(iVar7 + 0x1c);
  puVar8[6] = *(undefined2 *)(iVar7 + 0x1e);
  puVar8[7] = *(undefined2 *)(iVar7 + 0x20);
  uVar5 = *(undefined4 *)(iVar7 + 0x22);
  puVar8[8] = (int)uVar5;
  puVar8[9] = (int)((ulong)uVar5 >> 0x10);
  puVar8[10] = *(undefined2 *)(iVar7 + 0x27);
  puVar9 = (uint *)param_1;
  uVar11 = (undefined2)((ulong)param_1 >> 0x10);
  if (*(int *)(iVar7 + 0x27) != 1) {
    uVar1 = *param_1;
    uVar2 = puVar9[2];
    uVar3 = *(uint *)(iVar7 + 0x27);
    uVar4 = *(uint *)(iVar7 + 0x27);
    *param_1 = (uint)(((ulong)*param_1 / (ulong)*(uint *)(iVar7 + 0x27)) *
                     (ulong)*(uint *)(iVar7 + 0x27));
    puVar9[2] = ((int)(((ulong)((uVar1 + uVar2) - 1) / (ulong)uVar3) * (ulong)uVar4) - *param_1) /
                *(uint *)(iVar7 + 0x27) + 1;
    local_8 = (int)(((ulong)((puVar9[1] + puVar9[3]) - 1) / (ulong)*(uint *)(iVar7 + 0x27)) *
                   (ulong)*(uint *)(iVar7 + 0x27));
    puVar9[1] = (uint)(((ulong)puVar9[1] / (ulong)*(uint *)(iVar7 + 0x27)) *
                      (ulong)*(uint *)(iVar7 + 0x27));
    puVar9[3] = (local_8 - puVar9[1]) / *(uint *)(iVar7 + 0x27) + 1;
  }
  if (puVar9[2] == 0) {
    puVar9[2] = 1;
  }
  if (puVar9[3] == 0) {
    puVar9[3] = 1;
  }
  local_18 = *(undefined2 *)(iVar7 + 0x10);
  local_16 = *(undefined2 *)(iVar7 + 0x12);
  local_14 = *(undefined2 *)(iVar7 + 4);
  local_12 = *(undefined2 *)(iVar7 + 6);
  local_10 = *param_1;
  local_e = puVar9[1];
  local_c = puVar9[3];
  local_a = puVar9[2];
  iVar7 = DEHK06_17_FEB_84_03b5(&local_10,unaff_SS,&local_18,unaff_SS);
  uVar6 = 0xff;
  if (iVar7 != 1) {
    uVar6 = 0;
  }
  *(undefined1 *)(puVar9 + 0x20) = uVar6;
  iVar7 = SYSL_0090(local_6._0_2_,local_6._2_2_);
  if (iVar7 < 0) {
    return 0xfeca;
  }
  return 2;
}


// ---- FUN_006b_040d @ 006b:040d

undefined2 FUN_006b_040d(undefined4 *param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  int iVar3;
  undefined1 *puVar4;
  undefined1 *puVar5;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined1 local_1b [6];
  undefined1 local_15 [19];
  
  puVar4 = (undefined1 *)0x38;
  puVar5 = local_1b;
  for (iVar3 = 6; iVar3 != 0; iVar3 = iVar3 + -1) {
    puVar2 = puVar5;
    puVar5 = puVar5 + 1;
    puVar1 = puVar4;
    puVar4 = puVar4 + 1;
    *puVar2 = *puVar1;
  }
  CMDL_015f(local_15,unaff_SS);
  iVar3 = CMDL_006c((undefined4 *)param_1,(int)((ulong)param_1 >> 0x10),
                    CONCAT11((char)((uint)local_1b >> 8),0x15),local_1b,unaff_SS);
  if (-1 < iVar3) {
    iVar3 = FILEL_00ab(0xeee,0xff10,0xffff,(int)*param_1,(int)((ulong)*param_1 >> 0x10),(int)param_2
                       ,(int)((ulong)param_2 >> 0x10));
    if (-1 < iVar3) {
      return 2;
    }
    return 0xfe7a;
  }
  return 0xfe82;
}


// ---- FUN_006b_0488 @ 006b:0488

int FUN_006b_0488(undefined2 *param_1,uint param_2,undefined4 param_3,char param_4,uint param_5,
                 undefined2 param_6,undefined2 param_7,undefined4 param_8)

{
  undefined1 *puVar1;
  int iVar2;
  undefined1 *puVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined1 *local_12;
  uint local_e;
  undefined1 *local_c;
  uint local_8;
  uint local_6;
  int local_4;
  
  iVar2 = DECNFG_21_JUN_84_0239
                    (&local_6,unaff_SS,0x57,0x3e,unaff_DS,(int)param_8,(int)((ulong)param_8 >> 0x10)
                    );
  if (iVar2 < 0) {
    return iVar2;
  }
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  *param_1 = 0;
  ((undefined2 *)param_1)[1] = 0;
  if (param_2 != 0 && param_5 != 0) {
    if (param_4 != '\x02' && param_4 != '\0') {
      param_4 = '\0';
    }
    local_8 = param_2 / param_5;
    local_e = param_2 % param_5;
    if (local_e != 0) {
      local_8 = local_8 + 1;
    }
    local_4 = param_5 * local_8 * 2 + 0x16;
    iVar2 = SYSL_0087(0,local_4,0,&local_c,unaff_SS);
    if (-1 < iVar2) {
      uVar5 = (undefined2)((ulong)local_c >> 0x10);
      local_12 = (undefined1 *)local_c;
      puVar3 = local_12;
      for (iVar2 = local_4; iVar2 != 0; iVar2 = iVar2 + -1) {
        puVar1 = puVar3;
        puVar3 = puVar3 + 1;
        *puVar1 = 0;
      }
      *param_1 = local_12;
      ((undefined2 *)param_1)[1] = uVar5;
      *local_c = 1;
      *(int *)(local_12 + 1) = local_4;
      local_12[3] = 1;
      local_12[4] = 0;
      *(uint *)(local_12 + 7) = local_6 & 0xbfff;
      *(undefined2 *)(local_12 + 5) = 0xfffe;
      local_12[9] = 0;
      *(undefined2 *)(local_12 + 10) = param_7;
      *(undefined2 *)(local_12 + 0xc) = param_6;
      local_12[0xe] = 0;
      *(int *)(local_12 + 0xf) = local_4 + -0xe;
      if (param_4 == '\x02') {
        local_12[0x11] = 2;
        *(uint *)(local_12 + 0x12) = local_8;
        *(uint *)(local_12 + 0x14) = param_5;
      }
      else {
        local_12[0x11] = 1;
        *(uint *)(local_12 + 0x12) = param_5;
        *(uint *)(local_12 + 0x14) = local_8;
      }
      if (local_e == 0) {
        local_e = param_5;
      }
      local_12 = local_12 + 0x16;
      for (; local_8 != 0; local_8 = local_8 - 1) {
        uVar6 = (undefined2)((ulong)param_3 >> 0x10);
        uVar4 = (undefined2)param_3;
        UTARI2_0002((local_8 - 1) * param_5,uVar4,uVar6);
        DEOB05_12_JUL_83_0002(local_e,local_12,uVar5,uVar4,uVar6);
        UTARI2_0002(param_5 << 1,local_12,uVar5);
        local_e = param_5;
      }
      return 2;
    }
    return -0x112;
  }
  return 2;
}


// ---- FUN_006b_06ad @ 006b:06ad

undefined2 FUN_006b_06ad(int *param_1,uint param_2,undefined4 param_3,undefined4 param_4)

{
  undefined1 *puVar1;
  char *pcVar2;
  undefined1 *puVar3;
  int iVar4;
  uint uVar5;
  int iVar6;
  uint uVar7;
  undefined1 *puVar8;
  char *pcVar9;
  undefined1 *puVar10;
  undefined2 uVar11;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  bool bVar12;
  undefined1 local_13 [6];
  byte local_d [5];
  uint local_8;
  byte *local_6;
  
  local_6 = (byte *)*(undefined4 *)((int)param_4 + 2);
  iVar4 = UTTIME_0002(local_13,unaff_SS);
  iVar6 = (int)param_3;
  uVar11 = (undefined2)((ulong)param_3 >> 0x10);
  if (iVar4 == 2) {
    UTTIME_00e9(iVar6,uVar11,local_13,unaff_SS);
  }
  local_8 = 0x10;
  local_d[0] = (byte)(param_2 - 0x10 >> 8);
  iVar4 = DBXL_00b4(local_d,unaff_SS,iVar6 + 0x10,uVar11,
                    (int)*(undefined4 *)((byte *)local_6 + 0x6e),
                    (int)((ulong)*(undefined4 *)((byte *)local_6 + 0x6e) >> 0x10));
  if (iVar4 < 0) {
    return 0xfec9;
  }
  local_8 = local_d[0] + local_8 + 1;
  if (param_2 <= local_8) {
    return 0xfe45;
  }
  local_d[0] = (byte)(param_2 - local_8 >> 8);
  iVar4 = DBXL_0036(local_d,unaff_SS,iVar6 + local_8,uVar11,
                    (int)*(undefined4 *)((byte *)local_6 + 0x6e),
                    (int)((ulong)*(undefined4 *)((byte *)local_6 + 0x6e) >> 0x10));
  bVar12 = iVar4 == -1;
  if (iVar4 < 0) {
    return 0xfec9;
  }
  pcVar9 = (char *)(iVar6 + local_8);
  uVar5 = (uint)local_d[0];
  do {
    uVar7 = uVar5;
    uVar5 = uVar7;
    if (uVar7 == 0) goto LAB_006b_0793;
    do {
      if (uVar5 == 0) break;
      uVar5 = uVar5 - 1;
      pcVar2 = pcVar9;
      pcVar9 = pcVar9 + 1;
      bVar12 = *pcVar2 == '.';
    } while (!bVar12);
  } while (!bVar12);
  uVar7 = uVar7 - uVar5;
LAB_006b_0793:
  if (uVar7 == 0) {
    iVar4 = local_d[0] + local_8;
    if (param_2 <= iVar4 + 5U) {
      return 0xfe45;
    }
    if ((*local_6 & 1) == 0) {
      puVar10 = (undefined1 *)(iVar6 + iVar4);
      puVar8 = (undefined1 *)0x52;
      for (iVar6 = 5; iVar6 != 0; iVar6 = iVar6 + -1) {
        puVar3 = puVar10;
        puVar10 = puVar10 + 1;
        puVar1 = puVar8;
        puVar8 = puVar8 + 1;
        *puVar3 = *puVar1;
      }
    }
    else {
      puVar10 = (undefined1 *)(iVar6 + iVar4);
      puVar8 = (undefined1 *)0x4d;
      for (iVar6 = 5; iVar6 != 0; iVar6 = iVar6 + -1) {
        puVar3 = puVar10;
        puVar10 = puVar10 + 1;
        puVar1 = puVar8;
        puVar8 = puVar8 + 1;
        *puVar3 = *puVar1;
      }
    }
    local_8 = iVar4 + 5;
  }
  else {
    local_8 = local_d[0] + local_8;
  }
  *param_1 = local_8;
  return 2;
}


// ---- FUN_006b_081c @ 006b:081c

void FUN_006b_081c(uint param_1,undefined4 param_2)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 unaff_SS;
  byte local_c;
  byte local_b;
  undefined2 local_a;
  uint local_8;
  uint local_6;
  undefined2 local_4;
  
  uVar2 = (undefined2)((ulong)param_2 >> 0x10);
  iVar1 = (int)param_2;
  local_4 = *(undefined2 *)(iVar1 + 4);
  local_6 = param_1 / *(uint *)(iVar1 + 4);
  if (param_1 % *(uint *)(iVar1 + 4) != 0) {
    local_6 = local_6 + 1;
  }
  FUN_006b_0bda(&local_b,unaff_SS,local_6 + *(int *)(iVar1 + 6),*(undefined2 *)(iVar1 + 4),iVar1,
                uVar2);
  local_a = *(undefined2 *)(iVar1 + 6);
  local_8 = param_1 / *(uint *)(iVar1 + 6);
  if (param_1 % *(uint *)(iVar1 + 6) != 0) {
    local_8 = local_8 + 1;
  }
  FUN_006b_0bda(&local_c,unaff_SS,*(undefined2 *)(iVar1 + 6),local_8 + *(int *)(iVar1 + 4),iVar1,
                uVar2);
  if (local_b < local_c) {
    *(undefined2 *)(iVar1 + 0x3b) = local_4;
    *(uint *)(iVar1 + 0x3d) = local_6;
    *(undefined1 *)(iVar1 + 0x3f) = 0;
  }
  else {
    *(uint *)(iVar1 + 0x3b) = local_8;
    *(undefined2 *)(iVar1 + 0x3d) = local_a;
    *(undefined1 *)(iVar1 + 0x3f) = 1;
  }
  return;
}


// ---- FUN_006b_0913 @ 006b:0913

int FUN_006b_0913(undefined2 param_1,undefined2 param_2,undefined2 *param_3,undefined4 param_4)

{
  undefined1 *puVar1;
  int iVar2;
  byte extraout_AH;
  undefined2 uVar3;
  undefined2 *puVar4;
  undefined1 *puVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  int local_10;
  undefined2 local_8;
  undefined1 local_6 [4];
  
  iVar2 = SYSL_0087(0,0x1000,0,local_6,unaff_SS);
  if (iVar2 < 0) {
    return -0x179;
  }
  puVar5 = local_6._0_2_;
  for (iVar2 = 0x1000; iVar2 != 0; iVar2 = iVar2 + -1) {
    puVar1 = puVar5;
    puVar5 = puVar5 + 1;
    *puVar1 = 0x20;
  }
  uVar6 = (undefined2)((ulong)param_4 >> 0x10);
  uVar3 = (undefined2)param_4;
  iVar2 = FUN_006b_06ad(&local_8,unaff_SS,0x1000,local_6._0_2_,local_6._2_2_,uVar3,uVar6);
  if (-1 < iVar2) {
    uVar7 = (undefined2)((ulong)param_3 >> 0x10);
    puVar4 = (undefined2 *)param_3;
    FUN_006b_081c(local_8,puVar4,uVar7);
    if (*(char *)((int)puVar4 + 0x3f) == '\0') {
      local_10 = FUN_006b_0488((int)puVar4 + 0x29,uVar7,local_8,local_6._0_2_,local_6._2_2_,
                               (uint)extraout_AH << 8,puVar4[2],puVar4[1],*param_3,uVar3,uVar6);
    }
    else {
      local_10 = FUN_006b_0488((int)puVar4 + 0x29,uVar7,local_8,local_6._0_2_,local_6._2_2_,
                               CONCAT11(extraout_AH,2),puVar4[3],puVar4[1],*param_3,uVar3,uVar6);
    }
    if (-1 < local_10) {
      *(int *)((int)puVar4 + 0x39) =
           *(int *)((int)puVar4 + 0x39) + *(int *)((int)*(undefined4 *)((int)puVar4 + 0x29) + 0x14);
      iVar2 = SYSL_0090(local_6._0_2_,local_6._2_2_);
      if (-1 < iVar2) {
        return 2;
      }
      return -0x136;
    }
    SYSL_0090(local_6._0_2_,local_6._2_2_);
    return local_10;
  }
  SYSL_0090(local_6._0_2_,local_6._2_2_);
  return iVar2;
}


// ---- FUN_006b_0a6b @ 006b:0a6b

undefined2 FUN_006b_0a6b(uint param_1,undefined4 param_2)

{
  ulong uVar1;
  char cVar2;
  undefined2 uVar3;
  int iVar4;
  undefined2 uVar5;
  
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  iVar4 = (int)param_2;
  *(undefined1 *)(iVar4 + 10) = (char)(param_1 / *(uint *)(iVar4 + 0xc));
  uVar1 = (ulong)param_1 / (ulong)*(uint *)(iVar4 + 0xc);
  uVar3 = (undefined2)uVar1;
  if (param_1 % *(uint *)(iVar4 + 0xc) != 0) {
    cVar2 = *(char *)(iVar4 + 10) + '\x01';
    uVar3 = CONCAT11((char)(uVar1 >> 8),cVar2);
    *(char *)(iVar4 + 10) = cVar2;
  }
  return uVar3;
}


// ---- FUN_006b_0aae @ 006b:0aae

void FUN_006b_0aae(uint param_1,uint param_2,undefined4 param_3)

{
  byte bVar1;
  int iVar2;
  uint uVar3;
  int iVar4;
  undefined2 uVar5;
  
  uVar5 = (undefined2)((ulong)param_3 >> 0x10);
  iVar4 = (int)param_3;
  if (*(char *)(iVar4 + 0xb) == '\x01') {
    FUN_006b_0a6b((int)(((ulong)(*(byte *)(iVar4 + 8) * param_2) * 7 & 0xffff) / 8),iVar4,uVar5);
  }
  if (*(char *)(iVar4 + 0xb) == '\0') {
    FUN_006b_0a6b((int)(((ulong)(*(byte *)(iVar4 + 8) * param_1) * 7 & 0xffff) / 8),iVar4,uVar5);
  }
  if (*(char *)(iVar4 + 0xb) != -1) {
    return;
  }
  iVar2 = UTARI2_0259(param_1,param_2);
  uVar3 = (uint)(((ulong)((uint)*(byte *)(iVar4 + 8) * iVar2) * 7 & 0xffff) / 8);
  iVar2 = UTARI2_0240(param_1,param_2);
  bVar1 = *(byte *)(iVar4 + 8);
  if (*(uint *)(iVar4 + 0xc) < uVar3) {
    if (param_2 < param_1) {
      *(undefined1 *)(iVar4 + 0xb) = 1;
    }
    else {
      *(undefined1 *)(iVar4 + 0xb) = 0;
    }
    FUN_006b_0a6b((int)(((ulong)((uint)bVar1 * iVar2) * 7 & 0xffff) / 8),iVar4,uVar5);
  }
  else {
    if (param_2 < param_1) {
      *(undefined1 *)(iVar4 + 0xb) = 0;
    }
    else {
      *(undefined1 *)(iVar4 + 0xb) = 1;
    }
    FUN_006b_0a6b(uVar3,iVar4,uVar5);
  }
  return;
}


// ---- FUN_006b_0bda @ 006b:0bda

undefined2 FUN_006b_0bda(char *param_1,int param_2,int param_3,undefined4 param_4)

{
  ulong uVar1;
  ulong uVar2;
  undefined2 in_AX;
  int iVar3;
  uint uVar4;
  uint uVar5;
  undefined2 uVar6;
  int iVar7;
  undefined2 uVar8;
  
  uVar8 = (undefined2)((ulong)param_4 >> 0x10);
  iVar7 = (int)param_4;
  if (*(char *)(iVar7 + 0xb) == '\x01') {
    uVar1 = ((ulong)((uint)*(byte *)(iVar7 + 8) * param_3) * 7 & 0xffff) / 8;
    uVar4 = (uint)uVar1;
    *param_1 = (char)(uVar4 / *(uint *)(iVar7 + 0xc));
    uVar1 = uVar1 / *(uint *)(iVar7 + 0xc);
    in_AX = (undefined2)uVar1;
    if (uVar4 % *(uint *)(iVar7 + 0xc) != 0) {
      in_AX = CONCAT11((char)(uVar1 >> 8),*param_1 + '\x01');
      *param_1 = *param_1 + '\x01';
    }
  }
  if (*(char *)(iVar7 + 0xb) == '\0') {
    uVar1 = ((ulong)((uint)*(byte *)(iVar7 + 8) * param_2) * 7 & 0xffff) / 8;
    uVar4 = (uint)uVar1;
    *param_1 = (char)(uVar4 / *(uint *)(iVar7 + 0xc));
    uVar1 = uVar1 / *(uint *)(iVar7 + 0xc);
    in_AX = (undefined2)uVar1;
    if (uVar4 % *(uint *)(iVar7 + 0xc) != 0) {
      in_AX = CONCAT11((char)(uVar1 >> 8),*param_1 + '\x01');
      *param_1 = *param_1 + '\x01';
    }
  }
  if (*(char *)(iVar7 + 0xb) != -1) {
    return in_AX;
  }
  iVar3 = UTARI2_0259(param_2,param_3);
  uVar1 = ((ulong)((uint)*(byte *)(iVar7 + 8) * iVar3) * 7 & 0xffff) / 8;
  uVar4 = (uint)uVar1;
  iVar3 = UTARI2_0240(param_2,param_3);
  uVar2 = ((ulong)((uint)*(byte *)(iVar7 + 8) * iVar3) * 7 & 0xffff) / 8;
  uVar5 = (uint)uVar2;
  if (*(uint *)(iVar7 + 0xc) < uVar4) {
    *param_1 = (char)(uVar5 / *(uint *)(iVar7 + 0xc));
    uVar2 = uVar2 / *(uint *)(iVar7 + 0xc);
    uVar6 = (undefined2)uVar2;
    if (uVar5 % *(uint *)(iVar7 + 0xc) != 0) {
      uVar6 = CONCAT11((char)(uVar2 >> 8),*param_1 + '\x01');
      *param_1 = *param_1 + '\x01';
    }
  }
  else {
    *param_1 = (char)(uVar4 / *(uint *)(iVar7 + 0xc));
    uVar1 = uVar1 / *(uint *)(iVar7 + 0xc);
    uVar6 = (undefined2)uVar1;
    if (uVar4 % *(uint *)(iVar7 + 0xc) != 0) {
      uVar6 = CONCAT11((char)(uVar1 >> 8),*param_1 + '\x01');
      *param_1 = *param_1 + '\x01';
    }
  }
  return uVar6;
}


// ---- FUN_006b_0d76 @ 006b:0d76

uint FUN_006b_0d76(char *param_1,undefined4 param_2)

{
  char *pcVar1;
  undefined4 *puVar2;
  char *pcVar3;
  undefined4 *puVar4;
  int iVar5;
  uint uVar6;
  int iVar7;
  char *pcVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  
  uVar9 = (undefined2)((ulong)param_2 >> 0x10);
  iVar7 = (int)param_2;
  pcVar1 = (char *)*(undefined4 *)(iVar7 + 2);
  uVar10 = (undefined2)((ulong)pcVar1 >> 0x10);
  pcVar3 = (char *)pcVar1;
  puVar2 = (undefined4 *)*(undefined4 *)(iVar7 + 0x1a);
  if (*pcVar1 == '\0') {
    return 2;
  }
  uVar11 = (undefined2)((ulong)param_1 >> 0x10);
  pcVar8 = (char *)param_1;
  iVar5 = FILEL_00bd((undefined4 *)puVar2 + 1,(int)((ulong)puVar2 >> 0x10),0,pcVar8 + 6,uVar11,
                     (int)*puVar2,(int)((ulong)*puVar2 >> 0x10));
  if (iVar5 < 0) {
    FILEL_002d(*(undefined2 *)(pcVar8 + 2),*(undefined2 *)(pcVar8 + 4),(int)*puVar2,
               (int)((ulong)*puVar2 >> 0x10));
    return 0xfe81;
  }
  uVar6 = DEHK03_29_MAY_84_0d4a(iVar7,uVar9);
  puVar2 = (undefined4 *)*(undefined4 *)(iVar7 + 0x1a);
  uVar12 = (undefined2)((ulong)puVar2 >> 0x10);
  puVar4 = (undefined4 *)puVar2;
  if ((int)uVar6 < 0) {
    return uVar6;
  }
  uVar6 = DEFRTB_30_MAY_84_00ac(iVar7,uVar9);
  if (-1 < (int)uVar6) {
    pcVar3[5] = *param_1;
    pcVar3[6] = pcVar8[1];
    pcVar3[4] = -1;
    uVar6 = DEIDSH_17_JAN_84_021e(uVar6 & 0xff00,iVar7,uVar9);
    if ((int)uVar6 < 0) {
      return uVar6;
    }
    iVar7 = FILEL_002d(*(undefined2 *)(puVar4 + 1),*(undefined2 *)((int)puVar4 + 6),(int)*puVar2,
                       (int)((ulong)*puVar2 >> 0x10));
    uVar9 = *(undefined2 *)(pcVar8 + 4);
    *(undefined2 *)(puVar4 + 1) = *(undefined2 *)(pcVar8 + 2);
    *(undefined2 *)((int)puVar4 + 6) = uVar9;
    (pcVar8 + 2)[0] = '\0';
    (pcVar8 + 2)[1] = '\0';
    (pcVar8 + 4)[0] = '\0';
    (pcVar8 + 4)[1] = '\0';
    if (-1 < iVar7) {
      iVar7 = FILEL_00d8(pcVar8 + 6,uVar11,(int)*puVar2,(int)((ulong)*puVar2 >> 0x10));
      if (-1 < iVar7) {
        return 2;
      }
      return 0xfe7f;
    }
    return 0xfe7f;
  }
  return uVar6;
}


// ---- FUN_006b_0f15 @ 006b:0f15

uint FUN_006b_0f15(char *param_1,undefined4 param_2)

{
  int iVar1;
  uint uVar2;
  int iVar3;
  char *pcVar4;
  undefined4 *puVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined1 local_d;
  uint uStack_c;
  undefined4 *local_a;
  char *local_6;
  
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  iVar3 = (int)param_2;
  local_6 = (char *)*(undefined4 *)(iVar3 + 2);
  local_a = (undefined4 *)*(undefined4 *)(iVar3 + 0x1a);
  if (*local_6 == '\0') {
    return 2;
  }
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  pcVar4 = (char *)param_1;
  iVar1 = TMPFIL_0000(pcVar4 + 6,uVar7);
  _local_d = CONCAT21(iVar1,local_d);
  if (iVar1 < 0) {
    return 0xfe82;
  }
  uVar2 = DECNFG_21_JUN_84_0239(&local_d,unaff_SS,0x42,0x57,unaff_DS,iVar3,uVar6);
  _local_d = CONCAT21(uVar2,local_d);
  if ((int)uVar2 < 0) {
    return uVar2;
  }
  iVar1 = FILEL_00ab(0xeee,_local_d,0xffff,pcVar4 + 6,uVar7,(int)*local_a,
                     (int)((ulong)*local_a >> 0x10));
  _local_d = CONCAT21(iVar1,local_d);
  if (iVar1 < 0) {
    return 0xfe80;
  }
  uVar8 = (undefined2)((ulong)local_a >> 0x10);
  puVar5 = (undefined4 *)local_a;
  uVar9 = *(undefined2 *)((int)puVar5 + 6);
  *(undefined2 *)(pcVar4 + 2) = *(undefined2 *)(puVar5 + 1);
  *(undefined2 *)(pcVar4 + 4) = uVar9;
  *(undefined2 *)(puVar5 + 1) = 0;
  *(undefined2 *)((int)puVar5 + 6) = 0;
  iVar1 = FILEL_00bd(puVar5 + 1,uVar8,1,pcVar4 + 6,uVar7,(int)*local_a,
                     (int)((ulong)*local_a >> 0x10));
  _local_d = CONCAT21(iVar1,local_d);
  if (iVar1 < 0) {
    uVar6 = *(undefined2 *)(pcVar4 + 4);
    uVar9 = (undefined2)((ulong)local_a >> 0x10);
    *(undefined2 *)((undefined4 *)local_a + 1) = *(undefined2 *)(pcVar4 + 2);
    *(undefined2 *)((int)(undefined4 *)local_a + 6) = uVar6;
    (pcVar4 + 2)[0] = '\0';
    (pcVar4 + 2)[1] = '\0';
    (pcVar4 + 4)[0] = '\0';
    (pcVar4 + 4)[1] = '\0';
    return 0xfe81;
  }
  uVar9 = (undefined2)((ulong)local_6 >> 0x10);
  *param_1 = ((char *)local_6)[5];
  pcVar4[1] = ((char *)local_6)[6];
  uVar2 = DEHK12_24_JAN_84_1007(iVar3,uVar6);
  local_a = (undefined4 *)*(undefined4 *)(iVar3 + 0x1a);
  uVar7 = (undefined2)((ulong)local_a >> 0x10);
  uStack_c = uVar2;
  iVar1 = FILEL_002d(*(undefined2 *)((undefined4 *)local_a + 1),
                     *(undefined2 *)((int)(undefined4 *)local_a + 6),(int)*local_a,
                     (int)((ulong)*local_a >> 0x10));
  if ((iVar1 < 0) && (uStack_c < 0x8000)) {
    uStack_c = 0xfee3;
  }
  uVar7 = (undefined2)((ulong)local_a >> 0x10);
  *(undefined2 *)((undefined4 *)local_a + 1) = 0;
  *(undefined2 *)((int)(undefined4 *)local_a + 6) = 0;
  if ((int)uStack_c < 0) {
    return uStack_c;
  }
  uVar2 = DEHK03_29_MAY_84_062b(iVar3,uVar6);
  _local_d = CONCAT21(uVar2,local_d);
  if ((int)uVar2 < 0) {
    return uVar2;
  }
  uVar2 = DEFRTB_30_MAY_84_021b(iVar3,uVar6);
  if ((int)uVar2 < 0) {
    return uVar2;
  }
  return 2;
}


// ---- FUN_006b_111e @ 006b:111e

undefined2 FUN_006b_111e(int param_1,undefined4 param_2)

{
  undefined4 uVar1;
  int iVar2;
  undefined2 uVar3;
  
  uVar1 = *(undefined4 *)((int)param_2 + 2);
  uVar3 = (undefined2)((ulong)uVar1 >> 0x10);
  iVar2 = (int)uVar1;
  UTIO_002e((int)*(undefined4 *)(iVar2 + 0x82),(int)((ulong)*(undefined4 *)(iVar2 + 0x82) >> 0x10));
  SYSL_0132(6,2,(int)*(undefined4 *)(iVar2 + 0x82),
            (int)((ulong)*(undefined4 *)(iVar2 + 0x82) >> 0x10),0,0,-0x100 - param_1,param_1);
  SYSL_0000();
  if (*(char *)(iVar2 + 0xac) == -1) {
    UTIO_002e((int)*(undefined4 *)(iVar2 + 0x6a),(int)((ulong)*(undefined4 *)(iVar2 + 0x6a) >> 0x10)
             );
    SYSL_0132(6,2,(int)*(undefined4 *)(iVar2 + 0x6a),
              (int)((ulong)*(undefined4 *)(iVar2 + 0x6a) >> 0x10),0,0,-0x100 - param_1,param_1);
  }
  return 0xfda3;
}


// ---- FUN_006b_11c6 @ 006b:11c6

int FUN_006b_11c6(undefined4 param_1,undefined4 param_2)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  undefined1 local_3f [51];
  int local_c;
  int local_a;
  undefined2 uStack_8;
  int local_6;
  undefined2 uStack_4;
  
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  iVar3 = (int)param_2;
  uStack_8 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 2) >> 0x10);
  local_a = (int)*(undefined4 *)(iVar3 + 2);
  uVar1 = *(undefined4 *)((int)param_1 + 0x2d);
  uStack_4 = (undefined2)((ulong)uVar1 >> 0x10);
  local_6 = (int)uVar1;
  local_c = FUN_006b_0f15(local_3f,unaff_SS,iVar3,uVar4);
  if (local_c < 0) {
    return local_c;
  }
  iVar2 = SYSL_0012(local_6,uStack_4,*(undefined2 *)(local_a + 0x56));
  if (iVar2 < 0) {
    FUN_006b_0d76(local_3f,unaff_SS,iVar3,uVar4);
    return -0x1e6;
  }
  if (*(int *)(local_6 + 0x18) < 0) {
    local_c = FUN_006b_0d76(local_3f,unaff_SS,iVar3,uVar4);
    iVar3 = FUN_006b_111e(*(undefined2 *)(local_6 + 0x18),iVar3,uVar4);
    return iVar3;
  }
  iVar3 = FUN_006b_0d76(local_3f,unaff_SS,iVar3,uVar4);
  if (-1 < iVar3) {
    return 2;
  }
  return iVar3;
}


// ---- FUN_006b_129c @ 006b:129c

int FUN_006b_129c(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  
  uVar5 = (undefined2)((ulong)param_3 >> 0x10);
  iVar3 = (int)param_3;
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  iVar4 = (int)param_2;
  if ((*(int *)(iVar4 + 0x1d) == 0 && *(int *)(iVar4 + 0x1b) == 0) &&
     (iVar2 = FUN_006b_040d(iVar4 + 0x1b,uVar6,(int)*(undefined4 *)*(undefined4 *)(iVar3 + 0x1a),
                            (int)((ulong)*(undefined4 *)*(undefined4 *)(iVar3 + 0x1a) >> 0x10)),
     iVar2 < 0)) {
    return iVar2;
  }
  uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0x2d) >> 0x10);
  iVar2 = (int)*(undefined4 *)(iVar4 + 0x2d);
  *(undefined2 *)(iVar2 + 0x10) = 6;
  uVar1 = *(undefined4 *)(iVar4 + 0x1b);
  *(undefined2 *)(iVar2 + 0x28) = (int)uVar1;
  *(undefined2 *)(iVar2 + 0x2a) = (int)((ulong)uVar1 >> 0x10);
  *(undefined2 *)(iVar2 + 0x1c) = 0;
  *(undefined2 *)(iVar2 + 0x1e) = 0;
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  *(undefined2 *)(iVar2 + 0x20) = *(undefined2 *)((int)param_1 + 8);
  *(undefined2 *)(iVar2 + 0x22) = *(undefined2 *)((int)param_1 + 10);
  iVar4 = SYSL_0012(iVar2,uVar7,*(undefined2 *)((int)*(undefined4 *)(iVar3 + 2) + 0x56));
  if (iVar4 < 0) {
    return -0x1e6;
  }
  if (*(int *)(iVar2 + 0x18) < 0) {
    iVar3 = FUN_006b_111e(*(undefined2 *)(iVar2 + 0x18),iVar3,uVar5);
    return iVar3;
  }
  return 2;
}


// ---- FUN_006b_139c @ 006b:139c

uint FUN_006b_139c(undefined4 param_1,undefined4 param_2)

{
  undefined2 *puVar1;
  uint uVar2;
  byte bVar4;
  int iVar3;
  int iVar5;
  undefined2 *puVar6;
  undefined2 *puVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 unaff_SS;
  undefined1 local_14 [8];
  undefined2 local_c;
  undefined2 *local_a;
  undefined4 *local_6;
  
  local_6 = (undefined4 *)*(undefined4 *)((int)param_2 + 0x1a);
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  uVar2 = *(uint *)(iVar5 + 0x19) | *(uint *)(iVar5 + 0x17);
  if ((uVar2 == 0) &&
     (uVar2 = FUN_006b_040d(iVar5 + 0x17,uVar8,(int)*local_6,(int)((ulong)*local_6 >> 0x10)),
     (int)uVar2 < 0)) {
    return uVar2;
  }
  bVar4 = (byte)(uVar2 >> 8);
  iVar3 = SYML_0000(local_14,unaff_SS,(uint)bVar4 << 8,CONCAT11(bVar4,2),
                    (int)*(undefined4 *)(iVar5 + 0x17),
                    (int)((ulong)*(undefined4 *)(iVar5 + 0x17) >> 0x10));
  if (iVar3 < 0) {
    return 0xfda4;
  }
  iVar3 = GIOL_0000(iVar5 + 0x31,uVar8,(int)local_14._0_4_,SUB42(local_14._0_4_,2));
  if (-1 < iVar3) {
    iVar3 = SYSL_0087(0,0x88,0,&local_a,unaff_SS);
    if (iVar3 < 0) {
      GIOL_001b((int)*(undefined4 *)(iVar5 + 0x31),
                (int)((ulong)*(undefined4 *)(iVar5 + 0x31) >> 0x10));
      return 0xfe87;
    }
    uVar9 = (undefined2)((ulong)local_a >> 0x10);
    puVar6 = (undefined2 *)local_a;
    puVar7 = puVar6;
    for (iVar3 = 0x88; iVar3 != 0; iVar3 = iVar3 + -1) {
      puVar1 = puVar7;
      puVar7 = (undefined2 *)((int)puVar7 + 1);
      *(undefined1 *)puVar1 = 0;
    }
    *local_a = 0;
    *(undefined1 *)(puVar6 + 1) = *(undefined1 *)(iVar5 + 0x16);
    *(undefined1 *)((int)puVar6 + 3) = 0;
    if (*(char *)(iVar5 + 0x3f) == '\0') {
      puVar6[2] = *(int *)(iVar5 + 6) + *(int *)(iVar5 + 0x3d);
      puVar6[3] = *(undefined2 *)(iVar5 + 4);
    }
    else {
      puVar6[2] = *(undefined2 *)(iVar5 + 6);
      puVar6[3] = *(int *)(iVar5 + 4) + *(int *)(iVar5 + 0x3b);
    }
    *(undefined2 *)(iVar5 + 0x35) = 0;
    *(undefined2 *)(iVar5 + 0x37) = 0;
    local_c = 0x88;
    iVar5 = GIOL_0012(puVar6,uVar9,iVar5 + 0x35,uVar8,&local_c,unaff_SS,0x88,
                      (int)*(undefined4 *)(iVar5 + 0x31),
                      (int)((ulong)*(undefined4 *)(iVar5 + 0x31) >> 0x10));
    iVar3 = SYSL_0090((undefined2 *)local_a,(int)((ulong)local_a >> 0x10));
    if (iVar5 < 0) {
      return 0xfeb2;
    }
    if (iVar3 < 0) {
      return 0xfeca;
    }
    return 2;
  }
  return 0xfeb4;
}


// ---- FUN_006b_1567 @ 006b:1567

undefined2
FUN_006b_1567(char param_1,uint param_2,int param_3,undefined2 param_4,int param_5,int param_6,
             int param_7,undefined4 param_8,undefined4 param_9,undefined4 param_10)

{
  undefined4 uVar1;
  uint uVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  bool bVar12;
  undefined1 local_18 [2];
  undefined2 local_16;
  undefined2 local_14;
  undefined2 local_12;
  undefined2 uStack_10;
  uint local_e;
  uint local_c;
  uint local_a;
  uint local_8;
  int local_6;
  int local_4;
  
  uVar1 = *(undefined4 *)((int)param_10 + 0x1a);
  local_14 = (undefined2)((ulong)uVar1 >> 0x10);
  local_16 = (undefined2)uVar1;
  uVar9 = (undefined2)((ulong)param_8 >> 0x10);
  iVar6 = (int)param_8;
  SCRL_001b((int)*(undefined4 *)(iVar6 + 0x10),(int)((ulong)*(undefined4 *)(iVar6 + 0x10) >> 0x10));
  local_4 = (param_5 + -1) * *(int *)(iVar6 + 8);
  uVar10 = (undefined2)((ulong)param_9 >> 0x10);
  iVar7 = (int)param_9;
  if (*(char *)(iVar7 + 0x3f) == '\0') {
    iVar4 = 0;
    uVar3 = LQ_DWORD_DIVIDE_0050();
    iVar5 = 0;
    uVar2 = LQ_DWORD_DIVIDE_0050(iVar4,uVar3);
    local_8 = (uVar2 + uVar3) * 2;
    local_6 = ((iVar5 + iVar4 + (uint)CARRY2(uVar2,uVar3)) * 2 | (uint)((int)(uVar2 + uVar3) < 0)) +
              param_3 + (uint)CARRY2(local_8,param_2);
    iVar4 = *(int *)(iVar7 + 4) - param_7;
  }
  else {
    if (param_1 == '\0') {
      iVar4 = 0;
      uVar3 = LQ_DWORD_DIVIDE_0050();
      iVar5 = 0;
      uVar2 = LQ_DWORD_DIVIDE_0050(iVar4,uVar3);
      local_8 = (uVar2 + uVar3) * 2;
      local_6 = ((iVar5 + iVar4 + (uint)CARRY2(uVar2,uVar3)) * 2 | (uint)((int)(uVar2 + uVar3) < 0))
                + param_3 + (uint)CARRY2(local_8,param_2);
    }
    else {
      iVar5 = 0;
      uVar3 = LQ_DWORD_DIVIDE_0050();
      iVar4 = uVar3 + *(uint *)(iVar7 + 4);
      local_8 = iVar4 * 2;
      local_6 = ((iVar5 + (uint)CARRY2(uVar3,*(uint *)(iVar7 + 4))) * 2 | (uint)(iVar4 < 0)) +
                param_3 + (uint)CARRY2(local_8,param_2);
    }
    iVar4 = (*(int *)(iVar7 + 4) + *(int *)(iVar7 + 0x3b)) - param_7;
  }
  local_8 = local_8 + param_2;
  local_a = (uint)(iVar4 < 0);
  local_c = iVar4 * 2;
  local_e = param_6 + *(int *)(iVar6 + 0xe);
  while (local_e = local_e - 1, 0x7f < local_e) {
    uVar11 = (undefined2)((ulong)*(undefined4 *)*(undefined4 *)0x16a >> 0x10);
    uVar8 = (undefined2)*(undefined4 *)*(undefined4 *)0x16a;
    UTARI2_0002(local_e * 0x200,uVar8,uVar11);
    _local_12 = CONCAT22(uVar11,uVar8);
    iVar4 = GIOL_0012(uVar8,uVar11,&local_8,unaff_SS,local_18,unaff_SS,param_7 << 1,
                      (int)*(undefined4 *)(iVar7 + 0x31),
                      (int)((ulong)*(undefined4 *)(iVar7 + 0x31) >> 0x10));
    if (iVar4 < 0) {
      return 0xfeb2;
    }
    bVar12 = CARRY2(local_8,local_c);
    local_8 = local_8 + local_c;
    local_6 = local_6 + local_a + (uint)bVar12;
  }
  while( true ) {
    if (local_e < *(uint *)(iVar6 + 0xe)) {
      SCRL_0024((int)*(undefined4 *)(iVar6 + 0x10),
                (int)((ulong)*(undefined4 *)(iVar6 + 0x10) >> 0x10));
      return 2;
    }
    uVar11 = (undefined2)((ulong)*(undefined4 *)*(undefined4 *)0x166 >> 0x10);
    uVar8 = (undefined2)*(undefined4 *)*(undefined4 *)0x166;
    UTARI2_0002(local_e << 9,uVar8,uVar11);
    _local_12 = CONCAT22(uVar11,uVar8);
    iVar4 = GIOL_0012(uVar8,uVar11,&local_8,unaff_SS,local_18,unaff_SS,param_7 << 1,
                      (int)*(undefined4 *)(iVar7 + 0x31),
                      (int)((ulong)*(undefined4 *)(iVar7 + 0x31) >> 0x10));
    if (iVar4 < 0) break;
    bVar12 = CARRY2(local_8,local_c);
    local_8 = local_8 + local_c;
    local_6 = local_6 + local_a + (uint)bVar12;
    local_e = local_e - 1;
  }
  return 0xfeb2;
}


// ---- FUN_006b_17d9 @ 006b:17d9

uint FUN_006b_17d9(int *param_1,int *param_2,undefined4 param_3)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  int iVar4;
  uint uVar5;
  int iVar6;
  int iVar7;
  uint uVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  undefined2 uVar12;
  int *piVar13;
  int *piVar14;
  undefined2 uVar15;
  undefined2 uVar16;
  undefined2 uVar17;
  undefined2 uVar18;
  char local_2d;
  uint local_2c;
  uint local_28;
  int local_1a;
  int local_18;
  uint local_16;
  uint local_14;
  uint local_12;
  uint local_10;
  uint local_a;
  uint local_8;
  
  uVar15 = (undefined2)((ulong)param_3 >> 0x10);
  uVar12 = (undefined2)param_3;
  uVar16 = (undefined2)((ulong)param_2 >> 0x10);
  piVar13 = (int *)param_2;
  uVar5 = FUN_006b_139c(piVar13,uVar16,uVar12,uVar15);
  if ((int)uVar5 < 0) {
    return uVar5;
  }
  piVar14 = (int *)param_1;
  uVar17 = (undefined2)((ulong)param_1 >> 0x10);
  if (*(char *)((int)piVar13 + 0x3f) == '\0') {
    local_8 = (uint)piVar13[2] / (uint)piVar14[5];
    if ((uint)piVar13[2] % (uint)piVar14[5] != 0) {
      local_8 = local_8 + 1;
    }
    local_a = (uint)(piVar13[3] + *(int *)((int)piVar13 + 0x3d)) / (uint)piVar14[4];
    if ((uint)(piVar13[3] + *(int *)((int)piVar13 + 0x3d)) % (uint)piVar14[4] != 0) {
      local_a = local_a + 1;
    }
  }
  else {
    local_8 = (uint)(piVar13[2] + *(int *)((int)piVar13 + 0x3b)) / (uint)piVar14[5];
    if ((uint)(piVar13[2] + *(int *)((int)piVar13 + 0x3b)) % (uint)piVar14[5] != 0) {
      local_8 = local_8 + 1;
    }
    local_a = (uint)piVar13[3] / (uint)piVar14[4];
    if ((uint)piVar13[3] % (uint)piVar14[4] != 0) {
      local_a = local_a + 1;
    }
  }
  iVar9 = *param_2;
  iVar7 = piVar13[3];
  iVar11 = piVar14[10];
  iVar1 = piVar13[1];
  local_2c = 2;
  uVar2 = *(undefined2 *)((int)piVar13 + 0x35);
  uVar3 = *(undefined2 *)((int)piVar13 + 0x37);
  local_2d = '\0';
  uVar18 = (undefined2)((ulong)*(undefined4 *)((int)piVar13 + 0x29) >> 0x10);
  iVar4 = (int)*(undefined4 *)((int)piVar13 + 0x29);
  for (local_10 = 1; local_10 <= local_a && 1 < (int)local_2c; local_10 = local_10 + 1) {
    if (local_a == local_10) {
      local_16 = (uint)piVar13[3] % (uint)piVar14[4];
      if (local_16 == 0) {
        local_16 = piVar14[4];
      }
      if (*(char *)((int)piVar13 + 0x15) == -1 &&
          (*(int *)((int)piVar13 + 0x2b) != 0 || *(int *)((int)piVar13 + 0x29) != 0)) {
        local_2d = -1;
      }
      local_1a = piVar13[1];
    }
    else {
      local_16 = piVar14[4];
      local_1a = (((iVar7 + -1) * iVar11 + iVar1) - local_10 * piVar14[4] * piVar14[10]) + 1;
    }
    for (local_12 = 1; local_12 <= local_8 && 1 < (int)local_2c; local_12 = local_12 + 1) {
      if (local_8 == local_12) {
        local_14 = (uint)piVar13[2] % (uint)piVar14[5];
        if (local_14 == 0) {
          local_14 = piVar14[5];
        }
      }
      else {
        local_14 = piVar14[5];
      }
      local_18 = (local_12 - 1) * piVar14[5] * piVar14[10] + iVar9;
      local_2c = DEIDSH_17_JAN_84_0711
                           (piVar14[4] * piVar14[10],piVar14[5] * piVar14[10],local_1a,local_18,
                            uVar12,uVar15);
      if (1 < (int)local_2c) {
        local_2c = FUN_006b_1567(local_2c & 0xff00,uVar2,uVar3,local_12,local_10,local_16,local_14,
                                 piVar14,uVar17,piVar13,uVar16,uVar12,uVar15);
      }
      if ((1 < (int)local_2c && *(char *)((int)piVar13 + 0x15) == -1) &&
         (local_a == local_10 && *(char *)((int)piVar13 + 0x3f) == '\0' ||
          local_8 == local_12 && *(char *)((int)piVar13 + 0x3f) == '\x01')) {
        if (*(char *)((int)piVar13 + 0x3f) == '\0') {
          DEDR17_28_APR_84_0002(1,iVar4,uVar18,uVar12,uVar15);
          iVar10 = 0;
          iVar6 = LQ_DWORD_DIVIDE_0050();
          local_2c = FUN_006b_1567(0xff,iVar6 * 2 + *(uint *)((int)piVar13 + 0x35),
                                   (iVar10 << 1 | (uint)(iVar6 < 0)) + *(int *)((int)piVar13 + 0x37)
                                   + (uint)CARRY2(iVar6 * 2,*(uint *)((int)piVar13 + 0x35)),local_12
                                   ,1,*(undefined2 *)(iVar4 + 0x14),local_14,piVar14,uVar17,piVar13,
                                   uVar16,uVar12,uVar15);
        }
        else {
          *(int *)(iVar4 + 10) = local_18;
          DEDR17_28_APR_84_0002(1,iVar4,uVar18,uVar12,uVar15);
          local_2c = FUN_006b_1567(0xff,*(undefined2 *)((int)piVar13 + 0x35),
                                   *(undefined2 *)((int)piVar13 + 0x37),1,local_10,local_16,
                                   *(undefined2 *)(iVar4 + 0x12),piVar14,uVar17,piVar13,uVar16,
                                   uVar12,uVar15);
        }
        DEDR16_28_APR_84_0002(1,iVar4,uVar18,uVar12,uVar15);
      }
    }
  }
  if (1 < (int)local_2c) {
    iVar11 = 0;
    iVar7 = LQ_DWORD_DIVIDE_0050();
    uVar5 = *(uint *)((int)piVar13 + 0x35);
    iVar9 = *(int *)((int)piVar13 + 0x37);
    *(int *)((int)piVar13 + 0x35) = iVar7 * 2 + *(uint *)((int)piVar13 + 0x35);
    *(int *)((int)piVar13 + 0x37) =
         (iVar11 << 1 | (uint)(iVar7 < 0)) + iVar9 + (uint)CARRY2(iVar7 * 2,uVar5);
    if (local_2d == -1) {
      uVar8 = *(int *)(iVar4 + 0x12) * *(int *)(iVar4 + 0x14) * 2;
      uVar5 = *(uint *)((int)piVar13 + 0x35);
      iVar9 = *(int *)((int)piVar13 + 0x37);
      *(int *)((int)piVar13 + 0x35) = uVar8 + *(uint *)((int)piVar13 + 0x35);
      *(int *)((int)piVar13 + 0x37) = iVar9 + (uint)CARRY2(uVar8,uVar5);
    }
  }
  if (piVar14[4] * piVar14[10] - piVar14[2] == 0 &&
      (piVar14[5] * piVar14[10] - piVar14[3] == 0 &&
      (*param_1 == local_18 && piVar14[1] == local_1a))) {
    local_28 = 2;
  }
  else {
    local_28 = DEIDSH_17_JAN_84_0711(piVar14[2],piVar14[3],piVar14[1],*param_1,uVar12,uVar15);
  }
  iVar9 = GIOL_001b((int)*(undefined4 *)((int)piVar13 + 0x31),
                    (int)((ulong)*(undefined4 *)((int)piVar13 + 0x31) >> 0x10));
  if ((int)local_2c < 0) {
    return local_2c;
  }
  if ((int)local_28 < 0) {
    return local_28;
  }
  if (-1 < iVar9) {
    return 2;
  }
  return 0xfeb1;
}


// ---- FUN_006b_1d7a @ 006b:1d7a

int FUN_006b_1d7a(int *param_1,int *param_2,undefined4 param_3)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int *piVar5;
  int *piVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  
  uVar7 = (undefined2)((ulong)param_3 >> 0x10);
  iVar4 = (int)param_3;
  uVar8 = (undefined2)((ulong)param_2 >> 0x10);
  piVar5 = (int *)param_2;
  if ((*(int *)((int)piVar5 + 0x21) == 0 && *(int *)((int)piVar5 + 0x1f) == 0) &&
     (iVar3 = FUN_006b_040d((int)piVar5 + 0x1f,uVar8,
                            (int)*(undefined4 *)*(undefined4 *)(iVar4 + 0x1a),
                            (int)((ulong)*(undefined4 *)*(undefined4 *)(iVar4 + 0x1a) >> 0x10)),
     iVar3 < 0)) {
    return iVar3;
  }
  uVar9 = (undefined2)((ulong)*(undefined4 *)((int)piVar5 + 0x2d) >> 0x10);
  iVar3 = (int)*(undefined4 *)((int)piVar5 + 0x2d);
  if ((*(byte *)(piVar5 + 0x20) & 1) == 0) {
    *(undefined2 *)(iVar3 + 0x10) = 4;
    *(undefined2 *)(iVar3 + 0x1c) = 0;
    *(undefined2 *)(iVar3 + 0x1e) = 0;
  }
  else {
    *(undefined2 *)(iVar3 + 0x10) = 3;
    uVar10 = (undefined2)((ulong)param_1 >> 0x10);
    piVar6 = (int *)param_1;
    *(uint *)(iVar3 + 0x1c) = (uint)(*param_2 - *param_1) / (uint)piVar6[10];
    *(uint *)(iVar3 + 0x1e) = (uint)(piVar5[1] - piVar6[1]) / (uint)piVar6[10];
    uVar11 = (undefined2)((ulong)*(undefined4 *)((int)piVar5 + 0x29) >> 0x10);
    iVar2 = (int)*(undefined4 *)((int)piVar5 + 0x29);
    if (*(char *)((int)piVar5 + 0x3f) == '\x01') {
      *(int *)(iVar2 + 10) = piVar6[10] * piVar5[2] + *param_2;
    }
    DEDR17_28_APR_84_0002(1,iVar2,uVar11,iVar4,uVar7);
  }
  uVar1 = *(undefined4 *)((int)piVar5 + 0x17);
  *(undefined2 *)(iVar3 + 0x2e) = (int)uVar1;
  *(undefined2 *)(iVar3 + 0x30) = (int)((ulong)uVar1 >> 0x10);
  uVar1 = *(undefined4 *)((int)piVar5 + 0x1b);
  *(undefined2 *)(iVar3 + 0x32) = (int)uVar1;
  *(undefined2 *)(iVar3 + 0x34) = (int)((ulong)uVar1 >> 0x10);
  uVar1 = *(undefined4 *)((int)piVar5 + 0x1f);
  *(undefined2 *)(iVar3 + 0x28) = (int)uVar1;
  *(undefined2 *)(iVar3 + 0x2a) = (int)((ulong)uVar1 >> 0x10);
  if (*(char *)((int)piVar5 + 0x3f) == '\0') {
    *(int *)(iVar3 + 0x20) = piVar5[3] + *(int *)((int)piVar5 + 0x3d);
    *(int *)(iVar3 + 0x22) = piVar5[2];
  }
  else {
    *(int *)(iVar3 + 0x20) = piVar5[3];
    *(int *)(iVar3 + 0x22) = piVar5[2] + *(int *)((int)piVar5 + 0x3b);
  }
  if (*(int *)((int)piVar5 + 0x27) == 0 && (*(byte *)(piVar5 + 10) & 4) == 0) {
    *(undefined1 *)(iVar3 + 0x27) = 1;
  }
  else {
    *(undefined1 *)(iVar3 + 0x27) = 3;
  }
  iVar4 = FUN_006b_11c6(piVar5,uVar8,iVar4,uVar7);
  return iVar4;
}


// ---- FUN_006b_1f69 @ 006b:1f69

undefined2 FUN_006b_1f69(undefined4 param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  undefined4 uVar4;
  int iVar5;
  int iVar6;
  undefined1 *puVar7;
  undefined1 *puVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  int local_16;
  undefined1 local_12 [4];
  int local_e;
  undefined1 local_c [4];
  int local_8;
  undefined4 local_6;
  
  uVar9 = (undefined2)((ulong)param_2 >> 0x10);
  local_6 = *(undefined4 *)((int)param_2 + 2);
  uVar10 = (undefined2)((ulong)param_1 >> 0x10);
  iVar6 = (int)param_1;
  if (*(int *)(iVar6 + 0x19) != 0 || *(int *)(iVar6 + 0x17) != 0) {
    iVar5 = SYSL_0090((int)*(undefined4 *)(iVar6 + 0x17),
                      (int)((ulong)*(undefined4 *)(iVar6 + 0x17) >> 0x10));
    *(undefined2 *)(iVar6 + 0x17) = 0;
    *(undefined2 *)(iVar6 + 0x19) = 0;
    if (iVar5 < 0) {
      return 0xfeca;
    }
  }
  if (*(int *)(iVar6 + 0x1d) != 0 || *(int *)(iVar6 + 0x1b) != 0) {
    iVar5 = SYSL_0090((int)*(undefined4 *)(iVar6 + 0x1b),
                      (int)((ulong)*(undefined4 *)(iVar6 + 0x1b) >> 0x10));
    *(undefined2 *)(iVar6 + 0x1b) = 0;
    *(undefined2 *)(iVar6 + 0x1d) = 0;
    if (iVar5 < 0) {
      return 0xfeca;
    }
  }
  if (*(int *)(iVar6 + 0x21) != 0 || *(int *)(iVar6 + 0x1f) != 0) {
    iVar5 = SYSL_0090((int)*(undefined4 *)(iVar6 + 0x1f),
                      (int)((ulong)*(undefined4 *)(iVar6 + 0x1f) >> 0x10));
    *(undefined2 *)(iVar6 + 0x1f) = 0;
    *(undefined2 *)(iVar6 + 0x21) = 0;
    if (iVar5 < 0) {
      return 0xfeca;
    }
  }
  if (*(int *)(iVar6 + 0x10) == 0 && *(int *)(iVar6 + 0xe) == 0) {
    if (((*(byte *)(iVar6 + 0x14) & 1) == 0 && (*(byte *)(iVar6 + 0x14) & 2) == 0) &&
        (*(byte *)(iVar6 + 0x14) & 4) == 0) {
      return 2;
    }
    SYSL_0000();
    uVar4 = *(undefined4 *)((int)local_6 + 0x6a);
    UTIO_0002(0x23,0x66,unaff_DS,(int)uVar4,(int)((ulong)uVar4 >> 0x10));
    return 0xfda3;
  }
  local_8 = *(int *)(iVar6 + 0x12);
  local_e = local_8 + 5;
  iVar5 = SYSL_0087(0,local_e,0,local_c,unaff_SS);
  if (iVar5 < 0) {
    return 0xfeee;
  }
  puVar3 = (undefined1 *)*(undefined4 *)(iVar6 + 0xe);
  puVar7 = (undefined1 *)puVar3;
  puVar8 = local_c._0_2_;
  for (iVar5 = local_8; iVar5 != 0; iVar5 = iVar5 + -1) {
    puVar2 = puVar8;
    puVar8 = puVar8 + 1;
    puVar1 = puVar7;
    puVar7 = puVar7 + 1;
    *puVar2 = *puVar1;
  }
  uVar4 = *(undefined4 *)((int)param_2 + 0xe);
  CMDL_0105(local_12,unaff_SS,(int)uVar4,(int)((ulong)uVar4 >> 0x10));
  local_16 = 2;
  if ((*(byte *)(iVar6 + 0x14) & 1) != 0) {
    puVar7 = local_c._0_2_ + local_8;
    puVar8 = (undefined1 *)0x89;
    for (iVar5 = 5; iVar5 != 0; iVar5 = iVar5 + -1) {
      puVar1 = puVar7;
      puVar7 = puVar7 + 1;
      puVar3 = puVar8;
      puVar8 = puVar8 + 1;
      *puVar1 = *puVar3;
    }
    local_16 = CMDL_0168(iVar6 + 0x17,uVar10,local_12._0_2_,local_12._2_2_,local_e,local_c._0_2_,
                         local_c._2_2_);
  }
  if ((1 < local_16) && ((*(byte *)(iVar6 + 0x14) & 2) != 0)) {
    puVar7 = local_c._0_2_ + local_8;
    puVar8 = (undefined1 *)0x8e;
    for (iVar5 = 5; iVar5 != 0; iVar5 = iVar5 + -1) {
      puVar1 = puVar7;
      puVar7 = puVar7 + 1;
      puVar3 = puVar8;
      puVar8 = puVar8 + 1;
      *puVar1 = *puVar3;
    }
    local_16 = CMDL_0168(iVar6 + 0x1b,uVar10,local_12._0_2_,local_12._2_2_,local_e,local_c._0_2_,
                         local_c._2_2_);
  }
  if ((1 < local_16) && ((*(byte *)(iVar6 + 0x14) & 4) != 0)) {
    puVar7 = local_c._0_2_ + local_8;
    puVar8 = (undefined1 *)0x93;
    for (iVar5 = 5; iVar5 != 0; iVar5 = iVar5 + -1) {
      puVar1 = puVar7;
      puVar7 = puVar7 + 1;
      puVar3 = puVar8;
      puVar8 = puVar8 + 1;
      *puVar1 = *puVar3;
    }
    local_16 = CMDL_0168(iVar6 + 0x1f,uVar10,local_12._0_2_,local_12._2_2_,local_e,local_c._0_2_,
                         local_c._2_2_);
  }
  iVar6 = SYSL_0090(local_c._0_2_,local_c._2_2_);
  if (-1 < local_16) {
    if (-1 < iVar6) {
      return 2;
    }
    return 0xfeca;
  }
  return 0xfe7e;
}


// ---- FUN_006b_2231 @ 006b:2231

undefined2 FUN_006b_2231(undefined4 param_1,undefined4 param_2)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined1 local_4;
  char local_3;
  
  SYSL_0000();
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  uVar2 = (undefined2)param_2;
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  if ((*(byte *)(iVar1 + 0x14) & 1) != 0) {
    UTIO_0002(0x25,0x98,unaff_DS,uVar2,uVar4);
  }
  if ((*(byte *)(iVar1 + 0x14) & 2) != 0) {
    UTIO_0002(0x22,0xbd,unaff_DS,uVar2,uVar4);
  }
  if ((*(char *)(iVar1 + 0x14) == '\0' || (*(byte *)(iVar1 + 0x14) & 4) != 0) ||
      (*(byte *)(iVar1 + 0x14) & 8) != 0) {
    UTIO_0002(0x1e,0xdf,unaff_DS,uVar2,uVar4);
    if (*(char *)(iVar1 + 0x14) == '\0' || *(char *)(iVar1 + 0x14) == '\b') {
      UTIO_0002(0xd,0xfd,unaff_DS,uVar2,uVar4);
    }
    else if ((*(byte *)(iVar1 + 0x14) & 8) == 0) {
      UTIO_0002(0xb,0x10a,unaff_DS,uVar2,uVar4);
    }
    else {
      UTIO_0002(0x15,0x115,unaff_DS,uVar2,uVar4);
    }
    _local_4 = CONCAT11(*(char *)(iVar1 + 10) + '0',0xd);
    UTIO_0002(2,&local_4,unaff_SS,uVar2,uVar4);
    UTIO_0002(0x31,0x129,unaff_DS,uVar2,uVar4);
    if (*(char *)(iVar1 + 0x14) == '\0') {
      return 2;
    }
  }
  return 2;
}


// ---- FUN_006b_238c @ 006b:238c

undefined2 FUN_006b_238c(undefined4 param_1,undefined4 param_2)

{
  int iVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(int *)(iVar1 + 0x2b) != 0 || *(int *)(iVar1 + 0x29) != 0) {
    DEDR16_28_APR_84_0002
              (1,(int)*(undefined4 *)(iVar1 + 0x29),
               (int)((ulong)*(undefined4 *)(iVar1 + 0x29) >> 0x10),(int)param_2,
               (int)((ulong)param_2 >> 0x10));
    SYSL_0090((int)*(undefined4 *)(iVar1 + 0x29),(int)((ulong)*(undefined4 *)(iVar1 + 0x29) >> 0x10)
             );
    *(undefined2 *)(iVar1 + 0x29) = 0;
    *(undefined2 *)(iVar1 + 0x2b) = 0;
  }
  if (*(int *)(iVar1 + 0x10) != 0 || *(int *)(iVar1 + 0xe) != 0) {
    SYSL_0090((int)*(undefined4 *)(iVar1 + 0xe),(int)((ulong)*(undefined4 *)(iVar1 + 0xe) >> 0x10));
    *(undefined2 *)(iVar1 + 0xe) = 0;
    *(undefined2 *)(iVar1 + 0x10) = 0;
  }
  if (*(int *)(iVar1 + 0x25) != 0 || *(int *)(iVar1 + 0x23) != 0) {
    SYSL_0090((int)*(undefined4 *)(iVar1 + 0x23),(int)((ulong)*(undefined4 *)(iVar1 + 0x23) >> 0x10)
             );
    *(undefined2 *)(iVar1 + 0x23) = 0;
    *(undefined2 *)(iVar1 + 0x25) = 0;
  }
  if (*(int *)(iVar1 + 0x1d) != 0 || *(int *)(iVar1 + 0x1b) != 0) {
    SYSL_0090((int)*(undefined4 *)(iVar1 + 0x1b),(int)((ulong)*(undefined4 *)(iVar1 + 0x1b) >> 0x10)
             );
    *(undefined2 *)(iVar1 + 0x1b) = 0;
    *(undefined2 *)(iVar1 + 0x1d) = 0;
  }
  if (*(int *)(iVar1 + 0x19) != 0 || *(int *)(iVar1 + 0x17) != 0) {
    SYSL_0090((int)*(undefined4 *)(iVar1 + 0x17),(int)((ulong)*(undefined4 *)(iVar1 + 0x17) >> 0x10)
             );
    *(undefined2 *)(iVar1 + 0x17) = 0;
    *(undefined2 *)(iVar1 + 0x19) = 0;
  }
  if (*(int *)(iVar1 + 0x21) != 0 || *(int *)(iVar1 + 0x1f) != 0) {
    SYSL_0090((int)*(undefined4 *)(iVar1 + 0x1f),(int)((ulong)*(undefined4 *)(iVar1 + 0x1f) >> 0x10)
             );
    *(undefined2 *)(iVar1 + 0x1f) = 0;
    *(undefined2 *)(iVar1 + 0x21) = 0;
  }
  return 2;
}


// ---- FUN_006b_24d6 @ 006b:24d6

uint FUN_006b_24d6(undefined4 param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  undefined4 uVar4;
  int iVar5;
  int iVar6;
  byte bVar7;
  int iVar8;
  undefined1 *puVar9;
  undefined1 *puVar10;
  undefined1 *puVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  uint local_30;
  uint local_2e;
  uint local_2c;
  uint local_2a;
  undefined1 local_24 [2];
  undefined4 local_22;
  undefined4 local_1e;
  undefined4 local_1a;
  undefined4 local_16;
  undefined4 local_12;
  undefined1 local_e [4];
  int local_a;
  undefined4 local_8;
  int local_4;
  
  local_2c = 2;
  local_2e = 2;
  local_30 = 2;
  local_8 = (undefined1 *)0x0;
  local_12 = 0;
  local_16 = 0;
  local_1a = 0;
  uVar12 = (undefined2)((ulong)param_1 >> 0x10);
  iVar8 = (int)param_1;
  if (*(int *)(iVar8 + 0x21) == 0 && *(int *)(iVar8 + 0x1f) == 0) {
    return 2;
  }
  local_4 = 4;
  local_a = *(int *)(iVar8 + 0x27);
  if (local_a != 0 && (*(int *)(iVar8 + 0x25) != 0 || *(int *)(iVar8 + 0x23) != 0)) {
    local_4 = local_a + 5;
  }
  iVar5 = SYSL_0087(0,local_4,0,&local_8,unaff_SS);
  if (iVar5 < 0) {
    return 0xfeee;
  }
  iVar6 = CONCAT11((char)((uint)iVar5 >> 8),0x20);
  uVar13 = (undefined2)((ulong)local_8 >> 0x10);
  puVar10 = (undefined1 *)local_8;
  puVar9 = puVar10;
  for (iVar5 = local_4; iVar5 != 0; iVar5 = iVar5 + -1) {
    puVar1 = puVar9;
    puVar9 = puVar9 + 1;
    *puVar1 = 0x20;
  }
  if (local_a != 0) {
    puVar1 = (undefined1 *)*(undefined4 *)(iVar8 + 0x23);
    puVar9 = (undefined1 *)puVar1;
    puVar11 = puVar10;
    for (iVar5 = local_a; iVar5 != 0; iVar5 = iVar5 + -1) {
      puVar2 = puVar11;
      puVar11 = puVar11 + 1;
      puVar3 = puVar9;
      puVar9 = puVar9 + 1;
      *puVar2 = *puVar3;
    }
    iVar6 = local_a + 1;
    local_a = iVar6;
  }
  if (*(char *)(iVar8 + 8) == '\x04') {
    puVar10 = puVar10 + local_a;
    puVar9 = (undefined1 *)0x15a;
    for (iVar5 = 4; iVar5 != 0; iVar5 = iVar5 + -1) {
      puVar3 = puVar10;
      puVar10 = puVar10 + 1;
      puVar1 = puVar9;
      puVar9 = puVar9 + 1;
      *puVar3 = *puVar1;
    }
  }
  else if (*(char *)(iVar8 + 8) == '\x02') {
    puVar10 = puVar10 + local_a;
    puVar9 = (undefined1 *)0x15e;
    for (iVar5 = 4; iVar5 != 0; iVar5 = iVar5 + -1) {
      puVar3 = puVar10;
      puVar10 = puVar10 + 1;
      puVar1 = puVar9;
      puVar9 = puVar9 + 1;
      *puVar3 = *puVar1;
    }
  }
  else {
    puVar10 = puVar10 + local_a;
    puVar9 = (undefined1 *)0x162;
    for (iVar5 = 4; iVar5 != 0; iVar5 = iVar5 + -1) {
      puVar3 = puVar10;
      puVar10 = puVar10 + 1;
      puVar1 = puVar9;
      puVar9 = puVar9 + 1;
      *puVar3 = *puVar1;
    }
  }
  bVar7 = (byte)((uint)iVar6 >> 8);
  iVar5 = SYML_0000(&local_12,unaff_SS,(uint)bVar7 << 8,CONCAT11(bVar7,1),
                    (int)*(undefined4 *)(iVar8 + 0x1f),
                    (int)((ulong)*(undefined4 *)(iVar8 + 0x1f) >> 0x10));
  if (iVar5 < 0) {
    local_2c = 0xfda4;
  }
  uVar13 = (undefined2)((ulong)param_2 >> 0x10);
  uVar4 = *(undefined4 *)((int)param_2 + 0xe);
  iVar5 = CMDL_0105(local_e,unaff_SS,(int)uVar4,(int)((ulong)uVar4 >> 0x10));
  if ((local_2c < 0x8000) &&
     (iVar5 = CMDL_0168(&local_16,unaff_SS,local_e._0_2_,local_e._2_2_,local_4,(undefined1 *)local_8
                        ,(int)((ulong)local_8 >> 0x10)), iVar5 < 0)) {
    local_2c = 0xfe7e;
  }
  if ((local_2c < 0x8000) &&
     (bVar7 = (byte)((uint)iVar5 >> 8),
     iVar5 = SYML_0000(&local_1a,unaff_SS,(uint)bVar7 << 8,CONCAT11(bVar7,2),(int)local_16,
                       (int)((ulong)local_16 >> 0x10)), iVar5 < 0)) {
    local_2c = 0xfda4;
  }
  if (local_4 == 4) {
    *(undefined1 *)((int)local_1a + 3) = 0;
  }
  for (local_2a = 0; (local_2a < *(byte *)(iVar8 + 9) && local_2e < 0x8000) && local_2c < 0x8000;
      local_2a = local_2a + 1) {
    local_1e = 0;
    local_22 = 0;
    iVar5 = GIOSTR_0002(&local_1e,unaff_SS,(int)local_12,(int)((ulong)local_12 >> 0x10));
    if (iVar5 < 0) {
      local_2c = 0xfeb4;
    }
    if ((local_2c < 0x8000) &&
       (iVar5 = GIOSTR_0002(&local_22,unaff_SS,(int)local_1a,(int)((ulong)local_1a >> 0x10)),
       iVar5 < 0)) {
      local_2c = 0xfeb4;
    }
    while( true ) {
      if ((int)local_2c < 2 || local_2c == 0x101) break;
      local_2c = GIOSTR_15de(local_24,unaff_SS,0x1400,(int)local_22,(int)((ulong)local_22 >> 0x10),
                             (int)local_1e,local_1e._2_2_);
    }
    if ((local_1e._2_2_ != 0 || (int)local_1e != 0) &&
       (iVar5 = GIOSTR_00d6((int)local_1e,local_1e._2_2_), iVar5 < 0)) {
      local_2e = 0xfeb1;
    }
    if ((local_22._2_2_ != 0 || (int)local_22 != 0) &&
       (iVar5 = GIOSTR_00d6((int)local_22,local_22._2_2_), iVar5 < 0)) {
      local_2e = 0xfeb1;
    }
  }
  if (((*(byte *)(iVar8 + 0x14) & 4) == 0) &&
     (uVar4 = *(undefined4 *)*(undefined4 *)((int)param_2 + 0x1a),
     iVar8 = FILEL_00d8((int)*(undefined4 *)(iVar8 + 0x1f),
                        (int)((ulong)*(undefined4 *)(iVar8 + 0x1f) >> 0x10),(int)uVar4,
                        (int)((ulong)uVar4 >> 0x10)), iVar8 < 0)) {
    local_2e = 0xfe89;
  }
  if ((local_8._2_2_ != 0 || (undefined1 *)local_8 != (undefined1 *)0x0) &&
     (iVar8 = SYSL_0090((undefined1 *)local_8,local_8._2_2_), iVar8 < 0)) {
    local_30 = 0xfeca;
  }
  if ((local_12._2_2_ != 0 || (int)local_12 != 0) &&
     (iVar8 = SYSL_0090((int)local_12,local_12._2_2_), iVar8 < 0)) {
    local_30 = 0xfeca;
  }
  if ((local_1a._2_2_ != 0 || (int)local_1a != 0) &&
     (iVar8 = SYSL_0090((int)local_1a,local_1a._2_2_), iVar8 < 0)) {
    local_30 = 0xfeca;
  }
  if ((local_16._2_2_ != 0 || (int)local_16 != 0) &&
     (iVar8 = SYSL_0090((int)local_16,local_16._2_2_), iVar8 < 0)) {
    local_30 = 0xfeca;
  }
  if ((int)local_2c < 2) {
    return local_2c;
  }
  if ((int)local_2e < 2) {
    return local_2e;
  }
  if (1 < (int)local_30) {
    return 2;
  }
  return local_30;
}


// ---- FUN_006b_28e5 @ 006b:28e5

int FUN_006b_28e5(undefined4 param_1,undefined4 param_2)

{
  undefined4 uVar1;
  undefined4 *puVar2;
  int iVar3;
  byte bVar4;
  int iVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 unaff_SS;
  undefined1 local_1c [22];
  undefined4 local_6;
  
  uVar7 = (undefined2)((ulong)param_2 >> 0x10);
  iVar5 = (int)param_2;
  local_6 = *(undefined4 *)(iVar5 + 2);
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  iVar6 = (int)param_1;
  iVar3 = FUN_006b_1f69(iVar6,uVar8,iVar5,uVar7);
  if (iVar3 < 0) {
    return iVar3;
  }
  iVar3 = FUN_006b_01d5(iVar6,uVar8,local_1c,unaff_SS,iVar5,uVar7);
  if (iVar3 < 0) {
    return iVar3;
  }
  if (*(int *)(iVar6 + 0x2b) != 0 || *(int *)(iVar6 + 0x29) != 0) {
    iVar3 = SYSL_0090((int)*(undefined4 *)(iVar6 + 0x29),
                      (int)((ulong)*(undefined4 *)(iVar6 + 0x29) >> 0x10));
    if (iVar3 < 0) {
      return -0x136;
    }
    *(undefined2 *)(iVar6 + 0x29) = 0;
    *(undefined2 *)(iVar6 + 0x2b) = 0;
  }
  *(undefined2 *)(iVar6 + 0x39) = *(undefined2 *)(iVar6 + 6);
  *(undefined1 *)(iVar6 + 0x3f) = 0;
  *(undefined2 *)(iVar6 + 0x3b) = 0;
  *(undefined2 *)(iVar6 + 0x3d) = 0;
  if ((*(char *)(iVar6 + 0x15) == -1) &&
     (iVar3 = FUN_006b_0913(local_1c,unaff_SS,iVar6,uVar8,iVar5,uVar7), iVar3 < 0)) {
    return iVar3;
  }
  if (*(char *)(iVar6 + 0x3f) == '\0') {
    FUN_006b_0aae(*(int *)(iVar6 + 6) + *(int *)(iVar6 + 0x3d),*(undefined2 *)(iVar6 + 4),iVar6,
                  uVar8);
  }
  else {
    FUN_006b_0aae(*(undefined2 *)(iVar6 + 6),*(int *)(iVar6 + 4) + *(int *)(iVar6 + 0x3b),iVar6,
                  uVar8);
  }
  uVar1 = *(undefined4 *)((int)local_6 + 0x6a);
  iVar3 = FUN_006b_2231(iVar6,uVar8,(int)uVar1,(int)((ulong)uVar1 >> 0x10));
  if (iVar3 < 0) {
    return iVar3;
  }
  iVar3 = FUN_006b_00f3(iVar6,uVar8,(int)local_6,(int)((ulong)local_6 >> 0x10));
  if (iVar3 < 0) {
    return iVar3;
  }
  if ((*(char *)(iVar6 + 0x14) != '\x01') &&
     (iVar3 = FUN_006b_129c(local_1c,unaff_SS,iVar6,uVar8,iVar5,uVar7), iVar3 < 0)) {
    return iVar3;
  }
  if (*(char *)(iVar6 + 0x14) != '\x02') {
    bVar4 = 0xff;
    if ((*(byte *)(iVar6 + 0x14) & 1) == 0) {
      bVar4 = 0;
    }
    if ((((~*(byte *)(iVar6 + 0x40) | bVar4) & 1) != 0) &&
       (iVar3 = FUN_006b_17d9(local_1c,unaff_SS,iVar6,uVar8,iVar5,uVar7), iVar3 < 0)) {
      return iVar3;
    }
  }
  if ((((*(byte *)(iVar6 + 0x14) & 4) != 0 || (*(byte *)(iVar6 + 0x14) & 8) != 0) ||
       *(char *)(iVar6 + 0x14) == '\0') &&
     (iVar3 = FUN_006b_1d7a(local_1c,unaff_SS,iVar6,uVar8,iVar5,uVar7), iVar3 < 0)) {
    return iVar3;
  }
  puVar2 = (undefined4 *)*(undefined4 *)(iVar5 + 0x1a);
  if (((*(int *)(iVar6 + 0x1d) != 0 || *(int *)(iVar6 + 0x1b) != 0) &&
       (*(byte *)(iVar6 + 0x14) & 2) == 0) &&
     (uVar1 = *puVar2,
     iVar3 = FILEL_00d8((int)*(undefined4 *)(iVar6 + 0x1b),
                        (int)((ulong)*(undefined4 *)(iVar6 + 0x1b) >> 0x10),(int)uVar1,
                        (int)((ulong)uVar1 >> 0x10)), iVar3 < 0)) {
    return -0x177;
  }
  if (((*(int *)(iVar6 + 0x19) != 0 || *(int *)(iVar6 + 0x17) != 0) &&
       (*(byte *)(iVar6 + 0x14) & 1) == 0) &&
     (uVar1 = *puVar2,
     iVar3 = FILEL_00d8((int)*(undefined4 *)(iVar6 + 0x17),
                        (int)((ulong)*(undefined4 *)(iVar6 + 0x17) >> 0x10),(int)uVar1,
                        (int)((ulong)uVar1 >> 0x10)), iVar3 < 0)) {
    return -0x177;
  }
  if ((*(int *)(iVar6 + 0x27) != 0) &&
     (*(char *)(iVar6 + 0x14) == '\0' || (*(byte *)(iVar6 + 0x14) & 8) != 0)) {
    iVar3 = FUN_006b_24d6(iVar6,uVar8,iVar5,uVar7);
    return iVar3;
  }
  return 2;
}


// ---- FUN_006b_2c5f @ 006b:2c5f

undefined2 FUN_006b_2c5f(byte *param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  byte *pbVar2;
  char *pcVar3;
  undefined1 *puVar4;
  byte bVar5;
  undefined1 *puVar6;
  uint uVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  undefined1 *puVar11;
  byte *pbVar12;
  char *pcVar13;
  undefined1 *puVar14;
  undefined2 uVar15;
  undefined2 uVar16;
  undefined2 unaff_DS;
  bool bVar17;
  int iStack_a;
  uint local_4;
  
  uVar15 = (undefined2)((ulong)param_2 >> 0x10);
  iVar10 = (int)param_2;
  local_4 = *(uint *)(iVar10 + 6);
  uVar7 = *(int *)(iVar10 + 6) + *(int *)(iVar10 + 2);
  do {
    bVar17 = local_4 == uVar7;
    if (uVar7 <= local_4) {
      return 2;
    }
    bVar5 = *(byte *)(iVar10 + local_4 + 8);
    pbVar12 = (byte *)0x20;
    iVar8 = 9;
    do {
      iVar9 = iVar8;
      iVar8 = iVar9;
      if (iVar9 == 0) goto LAB_006b_2cac;
      do {
        if (iVar8 == 0) break;
        iVar8 = iVar8 + -1;
        pbVar2 = pbVar12;
        pbVar12 = pbVar12 + 1;
        bVar17 = bVar5 == *pbVar2;
      } while (!bVar17);
    } while (!bVar17);
    iVar9 = iVar9 - iVar8;
LAB_006b_2cac:
    pbVar12 = (byte *)param_1;
    uVar16 = (undefined2)((ulong)param_1 >> 0x10);
    if (iVar9 + -1 == -1) {
      if (bVar5 < 0x31 || 0x39 < bVar5) {
        if (bVar5 != 0x20) {
          return 0xfebe;
        }
      }
      else {
        pbVar12[2] = bVar5 - 0x30;
      }
    }
    else {
                    /* WARNING: Switch is manually overridden */
      switch(iVar9 + -1) {
      case 0:
        *param_1 = *param_1 | 1;
        break;
      case 1:
        *param_1 = *param_1 | 2;
        break;
      case 2:
        *param_1 = *param_1 | 4;
        break;
      case 3:
        *param_1 = *param_1 | 8;
        break;
      case 4:
        pbVar12[1] = 4;
        break;
      case 5:
        pbVar12[1] = 2;
        break;
      case 6:
        pbVar12[1] = 1;
        break;
      case 7:
        pbVar12[3] = 0;
        break;
      case 8:
        if (uVar7 - local_4 < 2) {
          return 0xfda2;
        }
        iVar8 = (uVar7 - local_4) + -1;
        bVar17 = iVar8 == 0;
        pcVar13 = (char *)(iVar10 + local_4 + 9);
        do {
          iStack_a = iVar8;
          iVar8 = iStack_a;
          if (iStack_a == 0) goto LAB_006b_2d6c;
          do {
            if (iVar8 == 0) break;
            iVar8 = iVar8 + -1;
            pcVar3 = pcVar13;
            pcVar13 = pcVar13 + 1;
            bVar17 = *pcVar3 == ' ';
          } while (!bVar17);
        } while (!bVar17);
        iStack_a = iStack_a - iVar8;
LAB_006b_2d6c:
        iStack_a = iStack_a + -1;
        if (iStack_a == -1) {
          iStack_a = (uVar7 - local_4) + -1;
        }
        if (iStack_a == 0) {
          return 0xfda2;
        }
        *(int *)(pbVar12 + 8) = iStack_a + 1;
        iVar8 = SYSL_0087(0,*(undefined2 *)(pbVar12 + 8),0,pbVar12 + 4,uVar16);
        if (iVar8 < 0) {
          return 0xfeee;
        }
        puVar11 = (undefined1 *)(iVar10 + local_4 + 8);
        puVar6 = *(undefined1 **)(pbVar12 + 4);
        puVar14 = (undefined1 *)puVar6;
        for (iVar8 = *(int *)(pbVar12 + 8); iVar8 != 0; iVar8 = iVar8 + -1) {
          puVar4 = puVar14;
          puVar14 = puVar14 + 1;
          puVar1 = puVar11;
          puVar11 = puVar11 + 1;
          *puVar4 = *puVar1;
        }
        local_4 = local_4 + iStack_a;
      }
    }
    local_4 = local_4 + 1;
  } while( true );
}


// ---- FUN_006b_2e61 @ 006b:2e61

int FUN_006b_2e61(undefined4 param_1,undefined4 param_2)

{
  byte *pbVar1;
  int iVar2;
  int iVar3;
  byte *pbVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  byte local_10;
  char local_f;
  char local_e;
  char local_d;
  int local_c;
  int iStack_a;
  int local_8;
  undefined4 local_6;
  
  local_6 = *(undefined4 *)((int)param_2 + 0x24);
  uVar5 = (undefined2)((ulong)local_6 >> 0x10);
  if (*(int *)((int)local_6 + 2) == 0) {
    return 2;
  }
  DEHK08_12_JUL_83_0002((int)local_6,uVar5);
  pbVar4 = &local_10;
  for (iVar3 = 10; iVar3 != 0; iVar3 = iVar3 + -1) {
    pbVar1 = pbVar4;
    pbVar4 = pbVar4 + 1;
    *pbVar1 = 0;
  }
  local_d = -1;
  iVar3 = FUN_006b_2c5f(&local_10,unaff_SS,(int)local_6,(int)((ulong)local_6 >> 0x10));
  if (-1 < iVar3) {
    iVar3 = (int)param_1;
    uVar5 = (undefined2)((ulong)param_1 >> 0x10);
    if (local_e != '\0') {
      *(char *)(iVar3 + 9) = local_e;
    }
    if (local_10 != 0) {
      *(byte *)(iVar3 + 0x14) = local_10 | *(byte *)(iVar3 + 0x14);
    }
    if (local_f != '\0') {
      *(char *)(iVar3 + 8) = local_f;
    }
    if (local_d == '\0') {
      *(undefined1 *)(iVar3 + 0x15) = 0;
    }
    if ((iStack_a != 0 || local_c != 0) && local_8 != 0 || (local_10 & 8) != 0) {
      if (*(int *)(iVar3 + 0x25) != 0 || *(int *)(iVar3 + 0x23) != 0) {
        iVar2 = SYSL_0090((int)*(undefined4 *)(iVar3 + 0x23),
                          (int)((ulong)*(undefined4 *)(iVar3 + 0x23) >> 0x10));
        *(undefined2 *)(iVar3 + 0x23) = 0;
        *(undefined2 *)(iVar3 + 0x25) = 0;
        if (iVar2 < 0) {
          return -0x136;
        }
      }
      *(undefined2 *)(iVar3 + 0x23) = (int)_local_c;
      *(undefined2 *)(iVar3 + 0x25) = (int)((ulong)_local_c >> 0x10);
      *(int *)(iVar3 + 0x27) = local_8;
    }
    return 2;
  }
  return iVar3;
}


// ---- FUN_006b_2fac @ 006b:2fac

undefined2 FUN_006b_2fac(undefined4 param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  char *pcVar2;
  undefined1 *puVar3;
  undefined4 uVar4;
  undefined1 *puVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  undefined1 *puVar9;
  char *pcVar10;
  undefined1 *puVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  bool bVar14;
  int local_e;
  
  uVar4 = *(undefined4 *)((int)param_2 + 0x24);
  uVar12 = (undefined2)((ulong)uVar4 >> 0x10);
  iVar6 = (int)uVar4;
  DEHK08_12_JUL_83_0002(iVar6,uVar12);
  local_e = *(int *)(iVar6 + 2);
  if (local_e == 0) {
    return 2;
  }
  pcVar10 = (char *)(iVar6 + *(int *)(iVar6 + 6) + 8);
  bVar14 = false;
  iVar7 = local_e;
  do {
    iVar8 = iVar7;
    iVar7 = iVar8;
    if (iVar8 == 0) goto LAB_006b_3003;
    do {
      if (iVar7 == 0) break;
      iVar7 = iVar7 + -1;
      pcVar2 = pcVar10;
      pcVar10 = pcVar10 + 1;
      bVar14 = *pcVar2 == '.';
    } while (!bVar14);
  } while (!bVar14);
  iVar8 = iVar8 - iVar7;
LAB_006b_3003:
  iVar8 = iVar8 + -1;
  if ((iVar8 != -1) && (local_e = iVar8, iVar8 == 0)) {
    return 0xfe88;
  }
  uVar13 = (undefined2)((ulong)param_1 >> 0x10);
  iVar7 = (int)param_1;
  if (*(int *)(iVar7 + 0x10) != 0 || *(int *)(iVar7 + 0xe) != 0) {
    iVar8 = SYSL_0090((int)*(undefined4 *)(iVar7 + 0xe),
                      (int)((ulong)*(undefined4 *)(iVar7 + 0xe) >> 0x10));
    *(undefined2 *)(iVar7 + 0xe) = 0;
    *(undefined2 *)(iVar7 + 0x10) = 0;
    *(undefined2 *)(iVar7 + 0x12) = 0;
    if (iVar8 < 0) {
      return 0xfeca;
    }
  }
  iVar8 = SYSL_0087(0,local_e,0,iVar7 + 0xe,uVar13);
  if (iVar8 < 0) {
    return 0xfeee;
  }
  *(int *)(iVar7 + 0x12) = local_e;
  puVar9 = (undefined1 *)(iVar6 + *(int *)(iVar6 + 6) + 8);
  puVar5 = (undefined1 *)*(undefined4 *)(iVar7 + 0xe);
  puVar11 = (undefined1 *)puVar5;
  for (; local_e != 0; local_e = local_e + -1) {
    puVar3 = puVar11;
    puVar11 = puVar11 + 1;
    puVar1 = puVar9;
    puVar9 = puVar9 + 1;
    *puVar3 = *puVar1;
  }
  return 2;
}


// ---- DEPLOT_16_JAN_84_30d6 @ 006b:30d6

int __stdcall16far DEPLOT_16_JAN_84_30d6(undefined4 param_1)

{
  undefined1 uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  undefined1 local_47 [65];
  int local_6;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  uVar3 = (undefined2)param_1;
  local_6 = FUN_006b_0002(local_47,unaff_SS,uVar3,uVar4);
  if (local_6 < 0) {
    return local_6;
  }
  do {
    uVar1 = DEINPT_08_MAY_84_0a1c(uVar3,uVar4);
                    /* WARNING: Switch is manually overridden */
    switch(uVar1) {
    case 0:
      local_6 = -0x107;
      break;
    case 1:
      local_6 = -0x107;
      break;
    case 2:
      local_6 = -0x107;
      break;
    case 3:
      local_6 = -0x107;
      break;
    case 4:
      local_6 = FUN_006b_2fac(local_47,unaff_SS,uVar3,uVar4);
      break;
    case 5:
      local_6 = -0x146;
      break;
    case 6:
      local_6 = FUN_006b_28e5(local_47,unaff_SS,uVar3,uVar4);
      if (1 < local_6) {
        iVar2 = FUN_006b_238c(local_47,unaff_SS,uVar3,uVar4);
        return iVar2;
      }
      break;
    case 7:
      iVar2 = FUN_006b_238c(local_47,unaff_SS,uVar3,uVar4);
      return iVar2;
    case 8:
      local_6 = -0x107;
      break;
    case 9:
      local_6 = FUN_006b_2e61(local_47,unaff_SS,uVar3,uVar4);
    }
    if (local_6 < 0 && local_6 != -0x25d) {
      DEHK07_31_OCT_83_0002(local_6,uVar3,uVar4);
    }
  } while( true );
}


