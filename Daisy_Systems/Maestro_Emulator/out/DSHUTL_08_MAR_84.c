// ---- DSHUTL_08_MAR_84_0144 @ 00c5:0144

void __stdcall16far
DSHUTL_08_MAR_84_0144(int param_1,uint *param_2,undefined4 param_3,undefined4 param_4)

{
  int iVar1;
  int iVar2;
  uint *puVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  uint local_1e;
  uint local_1c;
  uint local_1a;
  uint local_18;
  uint local_16;
  int local_14;
  int local_12;
  uint local_10;
  uint local_e;
  uint local_c;
  uint local_a;
  undefined4 local_8;
  
  if (param_1 == 0) {
    return;
  }
  uVar4 = (undefined2)((ulong)param_4 >> 0x10);
  iVar2 = (int)param_4;
  iVar1 = DSHUTL_08_MAR_84_04f7
                    (&local_1e,unaff_SS,(int)param_3,(int)((ulong)param_3 >> 0x10),iVar2,uVar4);
  if (-1 < iVar1) {
    local_8 = param_2;
    local_16 = 0;
    do {
      if (param_1 - 1U < local_16) {
        return;
      }
      uVar5 = (undefined2)((ulong)local_8 >> 0x10);
      puVar3 = (uint *)local_8;
      if (((*local_8 < local_1a && local_1e < puVar3[2]) && puVar3[1] < local_18) &&
          local_1c < puVar3[3]) {
        local_a = *local_8;
        if (local_a < local_1e) {
          local_a = local_1e;
        }
        local_e = puVar3[2];
        if (local_1a < local_e) {
          local_e = local_1a;
        }
        local_c = puVar3[1];
        if (local_c < local_1c) {
          local_c = local_1c;
        }
        local_10 = puVar3[3];
        if (local_18 < local_10) {
          local_10 = local_18;
        }
        if (*(int *)(iVar2 + 0x18) == 1) {
          local_14 = local_e - local_a;
          local_12 = local_10 - local_c;
          local_a = (local_a - *(int *)(iVar2 + 0x22)) + *(int *)(iVar2 + 0x2a);
          local_c = (local_c - *(int *)(iVar2 + 0x24)) + *(int *)(iVar2 + 0x2c);
        }
        else {
          local_a = (local_a - *(int *)(iVar2 + 0x22)) / *(uint *)(iVar2 + 0x18);
          local_14 = (local_e - *(int *)(iVar2 + 0x22)) / *(uint *)(iVar2 + 0x18) - local_a;
          local_c = (local_c - *(int *)(iVar2 + 0x24)) / *(uint *)(iVar2 + 0x18);
          local_12 = (local_10 - *(int *)(iVar2 + 0x24)) / *(uint *)(iVar2 + 0x18) - local_c;
          local_a = local_a + *(int *)(iVar2 + 0x2a);
          local_c = local_c + *(int *)(iVar2 + 0x2c);
        }
        iVar1 = CONCAT11((char)(local_c >> 8),0xff);
        if (local_14 == 0) {
          iVar1 = iVar1 + 1;
        }
        if (local_14 != 0 && local_12 != 0) {
          SCRL_0009(&local_14,unaff_SS,0,CONCAT11((char)((uint)iVar1 >> 8),1),local_c,local_a);
        }
      }
      uVar5 = (undefined2)((ulong)local_8 >> 0x10);
      puVar3 = (uint *)local_8;
      UTARI2_0002(8,puVar3,uVar5);
      local_8 = (uint *)CONCAT22(uVar5,puVar3);
      local_16 = local_16 + 1;
    } while (local_16 != 0);
    return;
  }
  return;
}


// ---- DSHUTL_08_MAR_84_0365 @ 00c5:0365

void __stdcall16far
DSHUTL_08_MAR_84_0365
          (byte *param_1,byte param_2,int param_3,int param_4,uint param_5,uint param_6,
          undefined4 param_7)

{
  byte bVar1;
  int iVar2;
  undefined2 uVar3;
  char local_c;
  byte local_a;
  char local_8;
  byte local_6;
  
  iVar2 = (int)param_7;
  uVar3 = (undefined2)((ulong)param_7 >> 0x10);
  if ((param_2 & 1) == 0) {
    local_6 = (byte)(param_6 / *(uint *)(iVar2 + 0x3d));
    local_a = (byte)(param_5 / *(uint *)(iVar2 + 0x3d));
    local_8 = (char)(((param_6 + param_4) - 1) / *(uint *)(iVar2 + 0x3d));
    local_c = (char)(((param_5 + param_3) - 1) / *(uint *)(iVar2 + 0x3d));
  }
  else {
    local_6 = (byte)param_6;
    local_a = (byte)param_5;
    local_8 = (char)param_4;
    local_c = (char)param_3;
  }
  bVar1 = (char)*(undefined2 *)(iVar2 + 0x4b) - local_8;
  *param_1 = (byte)((-1 << (local_6 & 0x1f)) << (bVar1 & 0x1f)) >> (bVar1 & 0x1f);
  bVar1 = (char)*(undefined2 *)(iVar2 + 0x4d) - local_c;
  ((byte *)param_1)[1] = (byte)((-1 << (local_a & 0x1f)) << (bVar1 & 0x1f)) >> (bVar1 & 0x1f);
  return;
}


// ---- DSHUTL_08_MAR_84_0435 @ 00c5:0435

uint __stdcall16far
DSHUTL_08_MAR_84_0435(undefined4 param_1,int param_2,undefined4 param_3,undefined4 param_4)

{
  undefined4 uVar1;
  uint uVar2;
  undefined2 in_AX;
  int iVar3;
  byte bVar4;
  byte bVar5;
  undefined2 uVar6;
  uint uVar7;
  undefined2 uVar8;
  uint local_a;
  
  iVar3 = CONCAT11((char)((uint)in_AX >> 8),0xff);
  if (param_2 != 0) {
    iVar3 = iVar3 + 1;
  }
  bVar4 = 0xff;
  if (param_3._2_2_ != 0 || (int)param_3 != 0) {
    bVar4 = 0;
  }
  bVar5 = 0xff;
  if (param_1._2_2_ != 0 || (int)param_1 != 0) {
    bVar5 = 0;
  }
  if ((param_2 != 0 && (param_3._2_2_ != 0 || (int)param_3 != 0)) &&
      (param_1._2_2_ != 0 || (int)param_1 != 0)) {
    local_a = 0;
    do {
      if (param_2 - 1U < local_a) {
        return param_2 - 1U;
      }
      uVar1 = *(undefined4 *)((int)param_3 + local_a * 4);
      uVar7 = (uint)((ulong)uVar1 >> 0x10);
      uVar2 = (uint)uVar1;
      uVar6 = (undefined2)param_1;
      uVar8 = (undefined2)((ulong)param_1 >> 0x10);
      if ((uVar7 | uVar2) != 0) {
        DSHUTL_08_MAR_84_0365
                  (uVar6,uVar8,(uVar7 | uVar2) & 0xff00,*(undefined2 *)(uVar2 + 0xc),
                   *(undefined2 *)(uVar2 + 0xe),*(undefined2 *)(uVar2 + 10),
                   *(undefined2 *)(uVar2 + 8),(int)param_4,(int)((ulong)param_4 >> 0x10));
      }
      UTARI2_0002(2,uVar6,uVar8);
      param_1 = CONCAT22(uVar8,uVar6);
      local_a = local_a + 1;
    } while (local_a != 0);
    return 0;
  }
  return CONCAT11((char)((uint)iVar3 >> 8),(byte)((byte)iVar3 | bVar4 | bVar5) >> 1);
}


// ---- DSHUTL_08_MAR_84_04f7 @ 00c5:04f7

undefined2 __stdcall16far
DSHUTL_08_MAR_84_04f7(uint *param_1,undefined1 *param_2,undefined4 param_3)

{
  undefined1 *puVar1;
  uint *puVar2;
  uint uVar3;
  uint uVar4;
  uint uVar5;
  uint uVar6;
  int iVar7;
  undefined1 *puVar8;
  uint *puVar9;
  uint *puVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  
  puVar8 = (undefined1 *)param_2;
  uVar11 = (undefined2)((ulong)param_1 >> 0x10);
  puVar9 = (uint *)param_1;
  puVar10 = puVar9;
  for (iVar7 = 8; iVar7 != 0; iVar7 = iVar7 + -1) {
    puVar2 = puVar10;
    puVar10 = (uint *)((int)puVar10 + 1);
    puVar1 = puVar8;
    puVar8 = puVar8 + 1;
    *(undefined1 *)puVar2 = *puVar1;
  }
  uVar12 = (undefined2)((ulong)param_3 >> 0x10);
  iVar7 = (int)param_3;
  uVar5 = UTARI2_0240(*(undefined2 *)(iVar7 + 0x1c),*(undefined2 *)(iVar7 + 0x26));
  uVar3 = *(uint *)(iVar7 + 0x22);
  uVar6 = UTARI2_0240(*(undefined2 *)(iVar7 + 0x1a),*(undefined2 *)(iVar7 + 0x28));
  uVar4 = *(uint *)(iVar7 + 0x24);
  if (((uVar3 < puVar9[2] && *param_1 < uVar5) && uVar4 < puVar9[3]) && puVar9[1] < uVar6) {
    if (*param_1 < uVar3) {
      *param_1 = uVar3;
    }
    if (uVar5 < puVar9[2]) {
      puVar9[2] = uVar5;
    }
    if (puVar9[1] < uVar4) {
      puVar9[1] = uVar4;
    }
    if (uVar6 < puVar9[3]) {
      puVar9[3] = uVar6;
    }
    return 2;
  }
  return 0xffff;
}


// ---- DSHUTL_08_MAR_84_0615 @ 00c5:0615

void __stdcall16far DSHUTL_08_MAR_84_0615(int param_1,undefined4 param_2)

{
  SYSL_0000();
  SYSL_0132(0x9a,2,(int)param_2,(int)((ulong)param_2 >> 0x10),0,0,-0x100 - param_1,param_1);
  return;
}


