// ---- DSHGLB_17_JAN_84_0002 @ 00cd:0002

undefined2 __stdcall16far DSHGLB_17_JAN_84_0002(undefined4 param_1)

{
  int *piVar1;
  int iVar2;
  int *piVar3;
  undefined2 uVar4;
  undefined2 local_a;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  if (*(int *)(iVar2 + 0x33) == 0) {
    *(undefined1 *)(iVar2 + 0x32) = 0;
  }
  else {
    *(undefined1 *)(iVar2 + 0x32) = 0xff;
  }
  piVar1 = (int *)*(undefined4 *)(iVar2 + 0x2e);
  uVar4 = (undefined2)((ulong)piVar1 >> 0x10);
  piVar3 = (int *)piVar1;
  local_a = 2;
  if (piVar3[1] != 0 || *piVar1 != 0) {
    iVar2 = SYSL_0090((int)*(undefined4 *)piVar1,(int)((ulong)*(undefined4 *)piVar1 >> 0x10));
    if (iVar2 < 0) {
      local_a = 0xfefd;
    }
    *piVar1 = 0;
    piVar3[1] = 0;
  }
  for (iVar2 = 0xc; iVar2 != 0; iVar2 = iVar2 + -1) {
    piVar1 = piVar3;
    piVar3 = (int *)((int)piVar3 + 1);
    *(undefined1 *)piVar1 = 0;
  }
  return local_a;
}


// ---- FUN_00cd_008f @ 00cd:008f

undefined2 __cdecl16near FUN_00cd_008f(void)

{
  undefined1 *puVar1;
  int iVar2;
  undefined1 *puVar3;
  undefined2 unaff_DS;
  undefined2 local_4;
  
  if (*(int *)0x37 == 0) {
    *(undefined1 *)0x36 = 0;
  }
  else {
    *(undefined1 *)0x36 = 0xff;
  }
  local_4 = 2;
  if (*(int *)0x98 != 0 || *(int *)0x96 != 0) {
    iVar2 = SYSL_0090((int)*(undefined4 *)0x96,(int)((ulong)*(undefined4 *)0x96 >> 0x10));
    if (iVar2 < 0) {
      local_4 = 0xfefd;
    }
    *(undefined2 *)0x96 = 0;
    *(undefined2 *)0x98 = 0;
  }
  puVar3 = (undefined1 *)0x96;
  for (iVar2 = 0xc; iVar2 != 0; iVar2 = iVar2 + -1) {
    puVar1 = puVar3;
    puVar3 = puVar3 + 1;
    *puVar1 = 0;
  }
  return local_4;
}


// ---- DSHGLB_17_JAN_84_00f6 @ 00cd:00f6

int __stdcall16far DSHGLB_17_JAN_84_00f6(byte param_1,byte param_2,uint *param_3)

{
  undefined2 *puVar1;
  undefined2 *puVar2;
  undefined1 *puVar3;
  undefined2 *puVar4;
  undefined4 uVar5;
  undefined2 uVar6;
  int iVar7;
  int iVar8;
  uint *puVar9;
  undefined2 *puVar10;
  undefined1 *puVar11;
  undefined2 *puVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  undefined2 unaff_SS;
  undefined4 local_10;
  undefined1 local_8 [4];
  
  uVar6 = DAT_00cd_0000;
  *(undefined2 *)0x0 = 4;
  *(undefined2 *)0x2 = uVar6;
  puVar11 = (undefined1 *)0x4;
  for (iVar8 = 0x92; iVar8 != 0; iVar8 = iVar8 + -1) {
    puVar3 = puVar11;
    puVar11 = puVar11 + 1;
    *puVar3 = 0;
  }
  puVar11 = (undefined1 *)0x96;
  for (iVar8 = 0xc; iVar8 != 0; iVar8 = iVar8 + -1) {
    puVar3 = puVar11;
    puVar11 = puVar11 + 1;
    *puVar3 = 0;
  }
  puVar11 = (undefined1 *)0x308;
  for (iVar8 = 0x25; iVar8 != 0; iVar8 = iVar8 + -1) {
    puVar3 = puVar11;
    puVar11 = puVar11 + 1;
    *puVar3 = 0;
  }
  *(undefined1 *)0x308 = 5;
  *(undefined2 *)0x309 = 0x25;
  *(undefined2 *)0x1c = 1;
  *(undefined2 *)0x7f = 100;
  *(undefined2 *)0x81 = 0xa2;
  *(undefined2 *)0x83 = uVar6;
  *(undefined2 *)0x85 = 0x232;
  *(undefined2 *)0x87 = uVar6;
  *(undefined2 *)0x89 = 0x308;
  *(undefined2 *)0x8b = uVar6;
  *(undefined2 *)0x32 = 0x96;
  *(undefined2 *)0x34 = uVar6;
  uVar13 = (undefined2)((ulong)param_3 >> 0x10);
  puVar9 = (uint *)param_3;
  uVar5 = *(undefined4 *)(puVar9 + 8);
  *(undefined2 *)0x8d = (int)uVar5;
  *(undefined2 *)0x8f = (int)((ulong)uVar5 >> 0x10);
  *(undefined1 *)0x91 = (char)puVar9[10];
  *(undefined2 *)0x94 = 1;
  *(undefined2 *)0x92 = 1;
  iVar8 = SCRL_0063(local_8,unaff_SS,1);
  if (iVar8 < 0) {
    DSHUTL_08_MAR_84_0615(0xfefc,(int)*(undefined4 *)0x8d,(int)((ulong)*(undefined4 *)0x8d >> 0x10))
    ;
    return -0x104;
  }
  iVar8 = SCRL_0063(8,uVar6,3);
  if (iVar8 < 0) {
    DSHUTL_08_MAR_84_0615(0xfefc,(int)*(undefined4 *)0x8d,(int)((ulong)*(undefined4 *)0x8d >> 0x10))
    ;
    return -0x104;
  }
  iVar8 = SCRL_0063(0xc,uVar6,4);
  if (-1 < iVar8) {
    iVar8 = SCRL_0063(0x10,uVar6,5);
    if (iVar8 < 0) {
      DSHUTL_08_MAR_84_0615
                (0xfefc,(int)*(undefined4 *)0x8d,(int)((ulong)*(undefined4 *)0x8d >> 0x10));
      return -0x104;
    }
    if (puVar9[2] <= *param_3 && puVar9[3] <= puVar9[1]) {
      iVar8 = local_8._0_2_ + (uint)param_2 * 0x2d;
      uVar5 = *(undefined4 *)(iVar8 + 0x17);
      uVar14 = (undefined2)((ulong)uVar5 >> 0x10);
      puVar1 = (undefined2 *)((int)uVar5 + (uint)param_1 * 0x25);
      local_10 = (undefined2 *)CONCAT22(uVar14,puVar1);
      *(uint *)0x1e = *param_3;
      *(uint *)0x20 = puVar9[1];
      *(uint *)0x22 = puVar9[2];
      *(uint *)0x24 = puVar9[3];
      *(uint *)0x26 = puVar9[4];
      *(uint *)0x28 = puVar9[5];
      *(int *)0x2a = *(int *)0x26 + puVar9[3];
      *(int *)0x2c = *(int *)0x28 + puVar9[2];
      *(uint *)0x41 = puVar9[6];
      *(uint *)0x43 = *(uint *)0x20 / *(uint *)0x41;
      *(uint *)0x45 = *(uint *)0x1e / *(uint *)0x41;
      *(uint *)0x47 = *(uint *)0x24 / *(uint *)0x41;
      *(uint *)0x49 = *(uint *)0x22 / *(uint *)0x41;
      *(uint *)0x4b = *(uint *)0x26 / *(uint *)0x41;
      *(uint *)0x4d = *(uint *)0x28 / *(uint *)0x41;
      *(int *)0x4f = *(int *)0x47 + -1;
      *(int *)0x51 = *(int *)0x49 + -1;
      *(undefined2 *)0x2e = *local_10;
      *(undefined2 *)0x30 = puVar1[1];
      *(uint *)0x37 = puVar9[7];
      *(int *)0x4 = iVar8;
      *(undefined2 *)0x6 = local_8._2_2_;
      *(int *)0x14 = (int)puVar1;
      *(undefined2 *)0x16 = uVar14;
      *(byte *)0x18 = param_2;
      *(byte *)0x19 = param_1;
      puVar10 = (undefined2 *)((int)puVar9 + 0x15);
      puVar12 = (undefined2 *)0x2fa;
      for (iVar8 = 3; iVar8 != 0; iVar8 = iVar8 + -1) {
        puVar4 = puVar12;
        puVar12 = puVar12 + 1;
        puVar2 = puVar10;
        puVar10 = puVar10 + 1;
        *puVar4 = *puVar2;
      }
      puVar10 = (undefined2 *)((int)puVar9 + 0x1b);
      puVar12 = (undefined2 *)0x300;
      for (iVar8 = 4; iVar8 != 0; iVar8 = iVar8 + -1) {
        puVar4 = puVar12;
        puVar12 = puVar12 + 1;
        puVar2 = puVar10;
        puVar10 = puVar10 + 1;
        *puVar4 = *puVar2;
      }
      iVar8 = FUN_00cd_008f();
      iVar7 = DSHGLB_17_JAN_84_046c();
      SCRL_0024(puVar1,uVar14);
      if (-1 < iVar8) {
        if (-1 < iVar7) {
          return 2;
        }
        DSHUTL_08_MAR_84_0615
                  (iVar7,(int)*(undefined4 *)0x8d,(int)((ulong)*(undefined4 *)0x8d >> 0x10));
        return iVar7;
      }
      DSHUTL_08_MAR_84_0615
                (iVar8,(int)*(undefined4 *)0x8d,(int)((ulong)*(undefined4 *)0x8d >> 0x10));
      return iVar8;
    }
    return -0x10c;
  }
  DSHUTL_08_MAR_84_0615(0xfefc,(int)*(undefined4 *)0x8d,(int)((ulong)*(undefined4 *)0x8d >> 0x10));
  return -0x104;
}


// ---- DSHGLB_17_JAN_84_046c @ 00cd:046c

undefined2 __cdecl16far DSHGLB_17_JAN_84_046c(void)

{
  undefined2 uVar1;
  undefined2 *puVar2;
  undefined2 uVar3;
  uint in_AX;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  undefined1 local_14 [4];
  undefined2 *local_10;
  undefined2 local_c;
  undefined2 local_a;
  undefined4 local_8;
  
  uVar3 = DAT_00cd_0000;
  iVar4 = SCRL_0063(local_14,unaff_SS,in_AX & 0xff00);
  if (-1 < iVar4) {
    local_8 = *(undefined4 *)(local_14._0_2_ + 0x14);
    uVar5 = (undefined2)((ulong)local_8 >> 0x10);
    uVar1 = *(undefined2 *)((int)local_8 + 0xf);
    uVar5 = *(undefined2 *)((int)local_8 + 10);
    local_10 = (undefined2 *)*(undefined4 *)0x14;
    uVar6 = (undefined2)((ulong)local_10 >> 0x10);
    puVar2 = (undefined2 *)local_10;
    local_c = puVar2[2];
    local_a = puVar2[3];
    SCRL_0009(&local_c,unaff_SS,0,CONCAT11((char)((uint)local_a >> 8),1),puVar2[1],*local_10);
    SCRL_005a(*(undefined2 *)0x18);
    *(uint *)((int)(undefined2 *)local_10 + 0xf) = (uint)(byte)((char)uVar1 + (char)uVar5);
    return 2;
  }
  return 0xfefc;
}


// ---- DSHGLB_17_JAN_84_050e @ 00cd:050e

int __stdcall16far DSHGLB_17_JAN_84_050e(int *param_1)

{
  undefined4 uVar1;
  undefined2 uVar2;
  int iVar3;
  uint uVar4;
  int *piVar5;
  undefined2 uVar6;
  int local_c;
  
  uVar2 = DAT_00cd_0000;
  *(undefined2 *)0x1a = 0;
  iVar3 = FUN_00cd_008f();
  if (iVar3 < 0) {
    return iVar3;
  }
  iVar3 = DSHTAB_28_MAR_84_0277
                    (0x80,0,(int)*(undefined4 *)0x0,(int)((ulong)*(undefined4 *)0x0 >> 0x10));
  if (-1 < iVar3) {
    uVar6 = (undefined2)((ulong)param_1 >> 0x10);
    piVar5 = (int *)param_1;
    uVar1 = *(undefined4 *)(piVar5 + 3);
    *(undefined2 *)0x3d = (int)uVar1;
    *(undefined2 *)0x3f = (int)((ulong)uVar1 >> 0x10);
    uVar1 = *(undefined4 *)(piVar5 + 5);
    *(undefined2 *)0x39 = (int)uVar1;
    *(undefined2 *)0x3b = (int)((ulong)uVar1 >> 0x10);
    *(undefined2 *)0x53 = 0;
    *(undefined2 *)0x55 = 0;
    local_c = DSHTAB_28_MAR_84_0252
                        (0,0,(int)*(undefined4 *)0x0,(int)((ulong)*(undefined4 *)0x0 >> 0x10));
    uVar4 = CONCAT11((char)((uint)local_c >> 8),0xff);
    if (local_c < 2) {
      uVar4 = uVar4 + 1;
    }
    if (local_c >= 2 && *param_1 != 0) {
      local_c = DSHTAB_28_MAR_84_0358
                          (uVar4 & 0xff00,(int)*(undefined4 *)(piVar5 + 1),
                           (int)((ulong)*(undefined4 *)(piVar5 + 1) >> 0x10),*param_1,
                           (int)*(undefined4 *)0x0,(int)((ulong)*(undefined4 *)0x0 >> 0x10));
    }
    if (1 < local_c) {
      local_c = DSHGLB_17_JAN_84_046c();
    }
    if (-1 < local_c) {
      if (*(int *)0x63 == 0) {
        return 2;
      }
      iVar3 = DSHMOD_18_JAN_85_0d27
                        (1,0x26,uVar2,(int)*(undefined4 *)0x0,
                         (int)((ulong)*(undefined4 *)0x0 >> 0x10));
      return iVar3;
    }
    return local_c;
  }
  return iVar3;
}


// ---- DSHGLB_17_JAN_84_0636 @ 00cd:0636

int __stdcall16far DSHGLB_17_JAN_84_0636(undefined2 *param_1)

{
  undefined4 uVar1;
  undefined2 uVar2;
  int iVar3;
  undefined2 *puVar4;
  undefined2 uVar5;
  
  uVar2 = DAT_00cd_0000;
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  puVar4 = (undefined2 *)param_1;
  uVar1 = *(undefined4 *)(puVar4 + 3);
  *(undefined2 *)0x3d = (int)uVar1;
  *(undefined2 *)0x3f = (int)((ulong)uVar1 >> 0x10);
  uVar1 = *(undefined4 *)(puVar4 + 5);
  *(undefined2 *)0x39 = (int)uVar1;
  *(undefined2 *)0x3b = (int)((ulong)uVar1 >> 0x10);
  uVar1 = *(undefined4 *)(puVar4 + 1);
  *(undefined2 *)0x53 = (int)uVar1;
  *(undefined2 *)0x55 = (int)((ulong)uVar1 >> 0x10);
  iVar3 = DSHTAB_28_MAR_84_0252
                    ((uint)(byte)((ulong)uVar1 >> 8) << 8,*param_1,(int)*(undefined4 *)0x0,
                     (int)((ulong)*(undefined4 *)0x0 >> 0x10));
  if (iVar3 < 0) {
    DSHUTL_08_MAR_84_0615(iVar3,(int)*(undefined4 *)0x8d,(int)((ulong)*(undefined4 *)0x8d >> 0x10));
  }
  return iVar3;
}


// ---- DSHGLB_17_JAN_84_06a5 @ 00cd:06a5

undefined2 __stdcall16far DSHGLB_17_JAN_84_06a5(undefined2 *param_1)

{
  int *piVar1;
  int iVar2;
  int *piVar3;
  undefined2 uVar4;
  int iVar5;
  undefined2 *puVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 unaff_SS;
  undefined2 *local_8;
  
  uVar4 = DAT_00cd_0000;
  uVar7 = (undefined2)((ulong)*(undefined4 *)0x4 >> 0x10);
  iVar2 = (int)*(undefined4 *)0x4;
  piVar1 = (int *)*(undefined4 *)0x14;
  uVar8 = (undefined2)((ulong)piVar1 >> 0x10);
  piVar3 = (int *)piVar1;
  uVar9 = (undefined2)((ulong)param_1 >> 0x10);
  *param_1 = 0;
  ((undefined2 *)param_1)[1] = 0;
  iVar5 = SYSL_0087(0,0x29,0,&local_8,unaff_SS);
  if (-1 < iVar5) {
    uVar10 = (undefined2)((ulong)local_8 >> 0x10);
    puVar6 = (undefined2 *)local_8;
    *param_1 = puVar6;
    ((undefined2 *)param_1)[1] = uVar10;
    *local_8 = *(undefined2 *)0x1e;
    puVar6[1] = *(undefined2 *)0x20;
    puVar6[2] = *(undefined2 *)0x22;
    puVar6[3] = *(undefined2 *)0x24;
    puVar6[4] = (*(int *)((int)piVar3 + 0xb) - *piVar1) * *(int *)0x1c + *(int *)0x26;
    puVar6[5] = (*(int *)((int)piVar3 + 0xd) - piVar3[1]) * *(int *)0x1c + *(int *)0x28;
    puVar6[6] = (*(int *)(iVar2 + 0x21) - *piVar1) * *(int *)0x1c + *(int *)0x26;
    puVar6[7] = (((*(int *)(iVar2 + 0x23) - *(int *)(iVar2 + 0xb)) + 1) - piVar3[1]) * *(int *)0x1c
                + *(int *)0x28;
    puVar6[8] = *(undefined2 *)0x26;
    puVar6[9] = *(undefined2 *)0x28;
    puVar6[10] = 0x62;
    puVar6[0xb] = *(undefined2 *)(iVar2 + 0xb);
    puVar6[0xc] = *(undefined2 *)(iVar2 + 9);
    puVar6[0xd] = piVar3[3];
    puVar6[0xe] = piVar3[2];
    puVar6[0xf] = *(undefined2 *)0x2e;
    puVar6[0x10] = *(undefined2 *)0x30;
    puVar6[0x11] = piVar3;
    puVar6[0x12] = uVar8;
    *(undefined1 *)(puVar6 + 0x13) = *(undefined1 *)0x36;
    *(undefined2 *)((int)puVar6 + 0x27) = *(undefined2 *)0x1c;
    return 2;
  }
  return 0xfef7;
}


// ---- DSHGLB_17_JAN_84_0868 @ 00cd:0868

void __cdecl16far DSHGLB_17_JAN_84_0868(void)

{
  return;
}


// ---- DSHGLB_17_JAN_84_0878 @ 00cd:0878

void __cdecl16far DSHGLB_17_JAN_84_0878(void)

{
  SCRL_001b((int)*(undefined4 *)0x14,(int)((ulong)*(undefined4 *)0x14 >> 0x10));
  return;
}


// ---- DSHGLB_17_JAN_84_088f @ 00cd:088f

void __cdecl16far DSHGLB_17_JAN_84_088f(void)

{
  SCRL_0024((int)*(undefined4 *)0x14,(int)((ulong)*(undefined4 *)0x14 >> 0x10));
  return;
}


// ---- DSHGLB_17_JAN_84_08a6 @ 00cd:08a6

int __stdcall16far DSHGLB_17_JAN_84_08a6(uint *param_1)

{
  int iVar1;
  uint uVar2;
  undefined2 uVar3;
  uint *puVar4;
  undefined2 uVar5;
  int local_8;
  int local_6;
  
  uVar3 = DAT_00cd_0000;
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  puVar4 = (uint *)param_1;
  if (*param_1 < *(uint *)0x20 && puVar4[1] < *(uint *)0x1e) {
    *(uint *)0x26 = *param_1;
    *(uint *)0x28 = puVar4[1];
    iVar1 = *(int *)0x26;
    uVar2 = puVar4[3];
    *(uint *)0x2a = iVar1 + uVar2;
    if (*(uint *)0x20 < iVar1 + uVar2) {
      *(undefined2 *)0x2a = *(undefined2 *)0x20;
    }
    iVar1 = *(int *)0x28;
    uVar2 = puVar4[2];
    *(uint *)0x2c = iVar1 + uVar2;
    if (*(uint *)0x1e < iVar1 + uVar2) {
      *(undefined2 *)0x2c = *(undefined2 *)0x1e;
    }
    *(int *)0x22 = *(int *)0x2c - *(int *)0x28;
    *(int *)0x24 = *(int *)0x2a - *(int *)0x26;
    DSHGLB_17_JAN_84_0878();
    local_8 = 2;
    local_6 = DSHGLB_17_JAN_84_046c();
    if (1 < local_6) {
      if (*(int *)0x63 != 0) {
        local_6 = DSHMOD_18_JAN_85_0d27
                            (1,0x26,uVar3,(int)*(undefined4 *)0x0,
                             (int)((ulong)*(undefined4 *)0x0 >> 0x10));
      }
      if (*(int *)0x79 != 0) {
        local_8 = DSHMOD_18_JAN_85_0768
                            (1,0x26,uVar3,(int)*(undefined4 *)0x0,
                             (int)((ulong)*(undefined4 *)0x0 >> 0x10));
      }
    }
    DSHGLB_17_JAN_84_088f();
    if (1 < local_6) {
      local_6 = local_8;
    }
    if (local_6 < 0) {
      DSHUTL_08_MAR_84_0615
                (local_6,(int)*(undefined4 *)0x8d,(int)((ulong)*(undefined4 *)0x8d >> 0x10));
    }
    return local_6;
  }
  DSHUTL_08_MAR_84_0615(0xfef4,(int)*(undefined4 *)0x8d,(int)((ulong)*(undefined4 *)0x8d >> 0x10));
  return -0x10c;
}


// ---- DSHGLB_17_JAN_84_09f3 @ 00cd:09f3

undefined2 __stdcall16far DSHGLB_17_JAN_84_09f3(undefined2 *param_1)

{
  *(undefined2 *)0x1a = *param_1;
  return 2;
}


// ---- DSHGLB_17_JAN_84_0a0e @ 00cd:0a0e

int __stdcall16far DSHGLB_17_JAN_84_0a0e(uint *param_1)

{
  int *piVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  int iVar5;
  undefined2 unaff_SS;
  undefined1 local_3f [26];
  undefined1 local_25;
  undefined1 local_24;
  undefined1 local_23;
  uint local_22;
  uint local_20;
  uint local_1e;
  uint local_1c;
  uint local_1a;
  uint local_18;
  uint local_16;
  int local_14;
  undefined4 local_12;
  int *local_e;
  uint local_a;
  uint *local_8;
  
  uVar2 = DAT_00cd_0000;
  local_a = *param_1;
  if (local_a == 0 || local_a == *(uint *)0x1c) {
    return 2;
  }
  if (0xbf < local_a) {
    DSHUTL_08_MAR_84_0615(0xfee9,(int)*(undefined4 *)0x8d,(int)((ulong)*(undefined4 *)0x8d >> 0x10))
    ;
    return 2;
  }
  local_e = (int *)*(undefined4 *)0x14;
  uVar3 = (undefined2)((ulong)local_e >> 0x10);
  piVar1 = (int *)local_e;
  local_12 = *(undefined4 *)0x4;
  uVar4 = (undefined2)((ulong)local_12 >> 0x10);
  iVar5 = (int)local_12;
  if (((*(uint *)((int)piVar1 + 0xb) < *(uint *)(iVar5 + 0x21) ||
       (uint)(*(int *)(iVar5 + 0x21) + *(int *)(iVar5 + 9)) <= *(uint *)((int)piVar1 + 0xb)) ||
      *(uint *)(iVar5 + 0x23) < *(uint *)((int)piVar1 + 0xd)) ||
      *(uint *)((int)piVar1 + 0xd) <= (uint)(*(int *)(iVar5 + 0x23) - *(int *)(iVar5 + 0xb))) {
    local_1a = *(uint *)(iVar5 + 9) / 2;
    local_1c = *(uint *)(iVar5 + 0xb) / 2;
  }
  else {
    local_1a = *(int *)((int)piVar1 + 0xb) - *(int *)(iVar5 + 0x21);
    local_1c = *(int *)((int)piVar1 + 0xd) - ((*(int *)(iVar5 + 0x23) - *(int *)(iVar5 + 0xb)) + 1);
  }
  local_16 = ((*(int *)(iVar5 + 0x21) - *local_e) + local_1a) * *(int *)0x1c + *(int *)0x26;
  local_18 = ((((*(int *)(iVar5 + 0x23) - *(int *)(iVar5 + 0xb)) + 1) - piVar1[1]) + local_1c) *
             *(int *)0x1c + *(int *)0x28;
  if (*(uint *)0x20 <= local_16) {
    local_16 = *(int *)0x20 - 1;
  }
  if (*(uint *)0x1e <= local_18) {
    local_18 = *(int *)0x1e - 1;
  }
  local_8 = *(uint **)((uint *)param_1 + 1);
  iVar5 = (int)((ulong)local_8 >> 0x10);
  if (iVar5 == 0 && (uint *)local_8 == (uint *)0x0) {
    if (local_a * local_1a < local_16 || local_a * local_1a - local_16 == 0) {
      local_22 = local_16 - local_a * local_1a;
    }
    else {
      local_22 = 0;
    }
    if (local_a * local_1c < local_18 || local_a * local_1c - local_18 == 0) {
      local_20 = local_18 - local_a * local_1c;
    }
    else {
      local_20 = 0;
    }
  }
  else {
    local_22 = *local_8;
    local_20 = ((uint *)local_8)[1];
  }
  local_1e = local_a * *(int *)0x41;
  *(undefined2 *)0x26 = (int)(((ulong)local_22 / (ulong)local_1e) * (ulong)local_1e);
  *(int *)0x28 = (local_20 / local_1e) * local_1e;
  *(int *)0x22 = local_a * 0xc0;
  *(int *)0x24 = local_a * 0x100;
  *(int *)0x2a = *(int *)0x26 + *(int *)0x24;
  *(int *)0x2c = *(int *)0x28 + *(int *)0x22;
  *(uint *)0x94 = local_a;
  *(uint *)0x1c = local_a;
  DSHGLB_17_JAN_84_0878();
  local_14 = DSHGLB_17_JAN_84_046c();
  if (local_14 < 0) {
    DSHGLB_17_JAN_84_088f();
    DSHUTL_08_MAR_84_0615
              (local_14,(int)*(undefined4 *)0x8d,(int)((ulong)*(undefined4 *)0x8d >> 0x10));
    return local_14;
  }
  DSHGLB_17_JAN_84_088f();
  local_23 = 1;
  local_25 = *(undefined1 *)0x18;
  local_24 = *(undefined1 *)0x19;
  local_22 = (local_22 - *(int *)0x26) / local_a;
  local_20 = (local_20 - *(int *)0x28) / local_a;
  local_14 = SCRL_002d(local_3f,unaff_SS);
  if (local_14 < 0) {
    return local_14;
  }
  local_16 = (local_16 - *(int *)0x26) / *(uint *)0x1c + *local_e;
  uVar3 = (undefined2)((ulong)local_e >> 0x10);
  local_18 = (local_18 - *(int *)0x28) / *(uint *)0x1c + ((int *)local_e)[1];
  SCRL_0051(local_18,local_16,(int *)local_e,uVar3);
  DSHGLB_17_JAN_84_0878();
  local_14 = 2;
  if (*(int *)0x63 != 0) {
    local_14 = DSHMOD_18_JAN_85_0d27
                         (1,0x26,uVar2,(int)*(undefined4 *)0x0,
                          (int)((ulong)*(undefined4 *)0x0 >> 0x10));
  }
  DSHOVR_18_DEC_84_0766(4,uVar2);
  if (1 < local_14 && *(int *)0x79 != 0) {
    local_14 = DSHMOD_18_JAN_85_0768
                         (1,0x26,uVar2,(int)*(undefined4 *)0x0,
                          (int)((ulong)*(undefined4 *)0x0 >> 0x10));
  }
  DSHGLB_17_JAN_84_088f();
  if (local_14 < 0) {
    DSHUTL_08_MAR_84_0615
              (local_14,(int)*(undefined4 *)0x8d,(int)((ulong)*(undefined4 *)0x8d >> 0x10));
    return local_14;
  }
  return 2;
}


