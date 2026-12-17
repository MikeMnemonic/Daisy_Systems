// ---- FUN_0061_0002 @ 0061:0002

undefined2 FUN_0061_0002(undefined1 *param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  uint uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined1 *puVar5;
  undefined1 *puVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  puVar5 = (undefined1 *)param_1;
  puVar6 = puVar5;
  for (iVar3 = 0xb; iVar3 != 0; iVar3 = iVar3 + -1) {
    puVar1 = puVar6;
    puVar6 = puVar6 + 1;
    *puVar1 = 0;
  }
  uVar8 = (undefined2)((ulong)param_2 >> 0x10);
  uVar4 = (undefined2)param_2;
  iVar3 = MBADYN_04_NOV_83_0307(puVar5,uVar7,puVar5 + 1,uVar7,1,uVar4,uVar8);
  if ((((-1 < iVar3) &&
       (iVar3 = MBADYN_04_NOV_83_0379
                          (CONCAT11((char)((uint)iVar3 >> 8),*param_1) & 0xfffd,1,uVar4,uVar8),
       -1 < iVar3)) &&
      (iVar3 = MBADYN_04_NOV_83_0340(puVar5 + 5,uVar7,puVar5 + 6,uVar7,1,uVar4,uVar8), -1 < iVar3))
     && (uVar2 = MBADYN_04_NOV_83_03c6
                           (CONCAT11((char)((uint)iVar3 >> 8),puVar5[5]) & 0xfffd,1,uVar4,uVar8),
        uVar2 < 0x8000)) {
    uVar2 = MBASRV_17_APR_84_158c(puVar5 + 10,uVar7,1,uVar4,uVar8);
    if (0x7fff < uVar2) {
      return 0xfdc9;
    }
    return 2;
  }
  return 0xfdca;
}


// ---- DEMENW_09_NOV_83_00cd @ 0061:00cd

uint __stdcall16far DEMENW_09_NOV_83_00cd(char param_1,undefined4 param_2,undefined4 param_3)

{
  undefined2 uVar1;
  byte bVar3;
  uint uVar2;
  int iVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  char local_c;
  byte local_b;
  uint local_a;
  int *local_8;
  
  uVar1 = DAT_0061_0000;
  uVar5 = (undefined2)((ulong)param_3 >> 0x10);
  iVar4 = (int)param_3;
  local_a = DECNFG_21_JUN_84_0239(&local_b,unaff_SS,0x42,9,DAT_0061_0000,iVar4,uVar5);
  if ((int)local_a < 0) {
    return local_a;
  }
  if (local_b < 2) {
    DEHK07_31_OCT_83_0002(0xfdc6,iVar4,uVar5);
  }
  else {
    local_8 = (int *)*(undefined4 *)(iVar4 + 0xe9);
    if (((int *)local_8)[1] == 0 && *local_8 == 0) {
      return 0xfdcc;
    }
    local_a = DEMENU_27_MAR_84_0d6e(&local_c,unaff_SS,iVar4,uVar5);
    if ((int)local_a < 0) {
      return local_a;
    }
    uVar5 = (undefined2)((ulong)local_8 >> 0x10);
    if (local_c == -1) {
      *(undefined1 *)((int)(int *)local_8 + 0x19) = 1;
    }
    else {
      *(undefined1 *)((int)(int *)local_8 + 0x19) = 2;
    }
    local_a = FUN_0061_0002((int)param_2,(int)((ulong)param_2 >> 0x10),(int)*(undefined4 *)local_8,
                            (int)((ulong)*(undefined4 *)local_8 >> 0x10));
    if ((int)local_a < 0) {
      return local_a;
    }
    if (param_1 == -1) {
      bVar3 = (byte)(local_a >> 8);
      uVar5 = CONCAT11(bVar3,1);
      local_a = MBASRV_17_APR_84_0a81
                          (0,0,(uint)bVar3 << 8,uVar5,uVar5,(int)*(undefined4 *)local_8,
                           (int)((ulong)*(undefined4 *)local_8 >> 0x10));
      local_a = MBASRV_17_APR_84_092c
                          (0,0,1,1,(int)*(undefined4 *)local_8,
                           (int)((ulong)*(undefined4 *)local_8 >> 0x10));
      if (0x7fff < local_a) {
        return 0xfe06;
      }
    }
    local_a = MBASRV_17_APR_84_04b7
                        (0,uVar1,3,(int)*(undefined4 *)local_8,
                         (int)((ulong)*(undefined4 *)local_8 >> 0x10));
    if (0x7fff < local_a) {
      return 0xfe0c;
    }
    local_a = MBASRV_17_APR_84_1432
                        (0xff,1,(int)*(undefined4 *)local_8,
                         (int)((ulong)*(undefined4 *)local_8 >> 0x10));
    if (0x7fff < local_a) {
      return 0xfdfe;
    }
    uVar2 = MBASRV_17_APR_84_0f6a
                      (2,(int)*(undefined4 *)local_8,(int)((ulong)*(undefined4 *)local_8 >> 0x10));
    if (0x7fff < uVar2) {
      return 0xfdcd;
    }
  }
  return 2;
}


// ---- FUN_0061_0226 @ 0061:0226

uint FUN_0061_0226(byte *param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  undefined2 uVar2;
  int iVar3;
  uint uVar4;
  undefined2 in_CX;
  undefined1 uVar5;
  byte *pbVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  int iVar10;
  uint local_f;
  undefined1 local_d;
  uint uStack_c;
  undefined1 *local_a;
  int iStack_8;
  
  uVar5 = (undefined1)((uint)in_CX >> 8);
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  pbVar6 = (byte *)param_1;
  if ((*(int *)(pbVar6 + 8) == 0 && *(int *)(pbVar6 + 6) == 0) &&
     (*(int *)(pbVar6 + 3) == 0 && *(int *)(pbVar6 + 1) == 0)) {
    local_f._0_1_ = 0;
  }
  else {
    local_f._0_1_ = 0xff;
  }
  puVar1 = *(undefined1 **)(pbVar6 + 6);
  iStack_8 = (int)((ulong)puVar1 >> 0x10);
  if (iStack_8 == 0 && (undefined1 *)puVar1 == (undefined1 *)0x0) {
    _local_d = uStack_c << 8;
    local_a = (undefined1 *)0x0;
    iStack_8 = 0;
  }
  else {
    _local_d = CONCAT21(uStack_c,*puVar1);
    local_a = (undefined1 *)puVar1 + 1;
  }
  uVar9 = (undefined2)((ulong)param_2 >> 0x10);
  uVar7 = (undefined2)param_2;
  uVar2 = CONCAT11((char)((uint)local_a >> 8),1);
  uStack_c = MBASRV_17_APR_84_0a81(local_a,iStack_8,_local_d,uVar2,uVar2,uVar7,uVar9);
  if (uStack_c < 0x8000) {
    if ((pbVar6[5] & 2) != 0) {
      iVar10 = (int)((ulong)*(undefined4 *)(pbVar6 + 6) >> 0x10);
      iVar3 = (int)*(undefined4 *)(pbVar6 + 6);
      if ((iVar10 != 0 || iVar3 != 0) && (uVar4 = SYSL_0090(iVar3,iVar10), 0x7fff < uVar4)) {
        uStack_c = 0xfeca;
      }
    }
    pbVar6[5] = 0;
    (pbVar6 + 6)[0] = 0;
    (pbVar6 + 6)[1] = 0;
    (pbVar6 + 8)[0] = 0;
    (pbVar6 + 8)[1] = 0;
    local_f = CONCAT11(*param_1,(undefined1)local_f) | 0x100;
    uVar4 = MBASRV_17_APR_84_092c
                      ((int)*(undefined4 *)(pbVar6 + 1),
                       (int)((ulong)*(undefined4 *)(pbVar6 + 1) >> 0x10),CONCAT11(uVar5,1),
                       *param_1 | 1,uVar7,uVar9);
    if (uVar4 < 0x8000) {
      *param_1 = 0;
      (pbVar6 + 1)[0] = 0;
      (pbVar6 + 1)[1] = 0;
      (pbVar6 + 3)[0] = 0;
      (pbVar6 + 3)[1] = 0;
      uVar4 = MBASRV_17_APR_84_1432(local_f,1,uVar7,uVar9);
      if (0x7fff < uVar4) {
        uStack_c = 0xfdfe;
      }
    }
    else {
      uStack_c = 0xfe06;
    }
  }
  else {
    uStack_c = 0xfdcb;
  }
  return uStack_c;
}


// ---- DEMENW_09_NOV_83_0341 @ 0061:0341

uint __stdcall16far DEMENW_09_NOV_83_0341(undefined4 param_1,undefined4 param_2)

{
  uint uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  undefined1 local_19;
  uint local_18;
  undefined2 local_16;
  undefined2 local_14;
  undefined1 local_12;
  undefined1 local_11;
  undefined2 local_10;
  undefined2 local_e;
  int local_c;
  undefined2 local_a;
  int *local_8;
  
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  local_8 = (int *)*(undefined4 *)(iVar2 + 0xe9);
  if (((int *)local_8)[1] == 0 && *local_8 == 0) {
    return 0xfdcc;
  }
  local_a = (undefined2)((ulong)*(undefined4 *)(iVar2 + 2) >> 0x10);
  local_c = (int)*(undefined4 *)(iVar2 + 2);
  local_12 = *(undefined1 *)(local_c + 0x58);
  local_11 = *(undefined1 *)(local_c + 0x59);
  local_10 = 0;
  local_e = 0;
  local_18 = DESCR1_06_MAR_84_0002(&local_16,unaff_SS,iVar2,uVar4);
  if (1 < (int)local_18) {
    local_10 = local_16;
    local_e = local_14;
  }
  local_18 = FUN_0061_0226((int)param_1,(int)((ulong)param_1 >> 0x10),(int)*(undefined4 *)local_8,
                           (int)((ulong)*(undefined4 *)local_8 >> 0x10));
  if ((int)local_18 < 0) {
    return local_18;
  }
  uVar5 = (undefined2)((ulong)local_8 >> 0x10);
  if (*(char *)((int)(int *)local_8 + 0x19) == '\x01') {
    uVar6 = (undefined2)((ulong)*(undefined4 *)local_8 >> 0x10);
    uVar3 = (undefined2)*(undefined4 *)local_8;
    uVar5 = 2;
  }
  else {
    if (*(char *)((int)(int *)local_8 + 0x19) != '\x02') goto LAB_0061_03f8;
    uVar6 = (undefined2)((ulong)*(undefined4 *)local_8 >> 0x10);
    uVar3 = (undefined2)*(undefined4 *)local_8;
    uVar5 = 1;
  }
  local_18 = MBASRV_17_APR_84_0f6a(uVar5,uVar3,uVar6);
LAB_0061_03f8:
  *(undefined1 *)((int)(int *)local_8 + 0x19) = 0;
  if (local_18 < 0x8000) {
    local_18 = DESCR1_06_MAR_84_05b1(&local_19,unaff_SS,&local_12,unaff_SS,iVar2,uVar4);
    if (0x7fff < local_18) {
      DEHK07_31_OCT_83_0002(local_18,iVar2,uVar4);
    }
    uVar1 = 2;
  }
  else {
    uVar1 = 0xfdcd;
  }
  return uVar1;
}


// ---- DEMENW_09_NOV_83_043c @ 0061:043c

int __stdcall16far DEMENW_09_NOV_83_043c(byte *param_1)

{
  int iVar1;
  uint uVar2;
  byte *pbVar3;
  undefined2 uVar4;
  int iVar5;
  int local_8;
  int local_6;
  
  local_6 = 2;
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  pbVar3 = (byte *)param_1;
  if ((pbVar3[5] & 2) != 0) {
    iVar5 = (int)((ulong)*(undefined4 *)(pbVar3 + 6) >> 0x10);
    iVar1 = (int)*(undefined4 *)(pbVar3 + 6);
    if (iVar5 != 0 || iVar1 != 0) {
      uVar2 = SYSL_0090(iVar1,iVar5);
      if (0x7fff < uVar2) {
        local_6 = -0x136;
      }
    }
  }
  local_8 = 2;
  if ((*param_1 & 2) != 0) {
    iVar5 = (int)((ulong)*(undefined4 *)(pbVar3 + 1) >> 0x10);
    iVar1 = (int)*(undefined4 *)(pbVar3 + 1);
    if (iVar5 != 0 || iVar1 != 0) {
      if ((*param_1 & 4) == 0) {
        uVar2 = SYSL_0090((int)*(undefined4 *)(pbVar3 + 1),
                          (int)((ulong)*(undefined4 *)(pbVar3 + 1) >> 0x10));
        if (0x7fff < uVar2) {
          local_8 = -0x136;
        }
      }
      else {
        uVar2 = GIOL_006c(iVar1,iVar5);
        if (0x7fff < uVar2) {
          local_8 = -0x14f;
        }
        (pbVar3 + 1)[0] = 0;
        (pbVar3 + 1)[1] = 0;
        (pbVar3 + 3)[0] = 0;
        (pbVar3 + 3)[1] = 0;
      }
    }
  }
  if (-1 < local_6) {
    local_6 = local_8;
  }
  return local_6;
}


// ---- DEMENW_09_NOV_83_04dd @ 0061:04dd

undefined2 __stdcall16far DEMENW_09_NOV_83_04dd(char param_1,undefined4 param_2,undefined4 param_3)

{
  uint *puVar1;
  uint uVar2;
  undefined2 uVar3;
  undefined2 local_b;
  
  puVar1 = (uint *)*(undefined4 *)((int)param_3 + 0xe9);
  uVar2 = ((uint *)puVar1)[1] | *puVar1;
  if (uVar2 == 0) {
    uVar3 = 0xfdcc;
  }
  else {
    uVar3 = stack0xfff6;
    _local_b = CONCAT21(stack0xfff6,1);
    if (param_1 == -1) {
      _local_b = CONCAT21(uVar3,3);
    }
    uVar2 = MBASRV_17_APR_84_092c
                      ((int)param_2,(int)((ulong)param_2 >> 0x10),CONCAT11((char)(uVar2 >> 8),1),
                       local_b,(int)*(undefined4 *)puVar1,
                       (int)((ulong)*(undefined4 *)puVar1 >> 0x10));
    if (uVar2 < 0x8000) {
      uVar3 = 2;
    }
    else {
      uVar3 = 0xfe06;
    }
  }
  return uVar3;
}


// ---- DEMENW_09_NOV_83_0542 @ 0061:0542

undefined2 __stdcall16far DEMENW_09_NOV_83_0542(char param_1,undefined4 param_2,undefined4 param_3)

{
  uint *puVar1;
  uint uVar2;
  undefined2 uVar3;
  undefined2 local_b;
  
  puVar1 = (uint *)*(undefined4 *)((int)param_3 + 0xe9);
  uVar2 = ((uint *)puVar1)[1] | *puVar1;
  if (uVar2 == 0) {
    uVar3 = 0xfdcc;
  }
  else {
    uVar3 = stack0xfff6;
    _local_b = CONCAT21(stack0xfff6,5);
    if (param_1 == -1) {
      _local_b = CONCAT21(uVar3,7);
    }
    uVar2 = MBASRV_17_APR_84_092c
                      ((int)param_2,(int)((ulong)param_2 >> 0x10),CONCAT11((char)(uVar2 >> 8),1),
                       local_b,(int)*(undefined4 *)puVar1,
                       (int)((ulong)*(undefined4 *)puVar1 >> 0x10));
    if (uVar2 < 0x8000) {
      uVar3 = 2;
    }
    else {
      uVar3 = 0xfe06;
    }
  }
  return uVar3;
}


// ---- DEMENW_09_NOV_83_05a7 @ 0061:05a7

undefined2 __stdcall16far
DEMENW_09_NOV_83_05a7(undefined4 param_1,undefined2 param_2,undefined4 param_3)

{
  uint *puVar1;
  uint uVar2;
  undefined2 uVar3;
  
  puVar1 = (uint *)*(undefined4 *)((int)param_3 + 0xe9);
  uVar2 = ((uint *)puVar1)[1] | *puVar1;
  if (uVar2 == 0) {
    uVar3 = 0xfdcc;
  }
  else {
    uVar3 = CONCAT11((char)(uVar2 >> 8),1);
    uVar2 = MBASRV_17_APR_84_0a81
                      ((int)param_1,(int)((ulong)param_1 >> 0x10),param_2,uVar3,uVar3,
                       (int)*(undefined4 *)puVar1,(int)((ulong)*(undefined4 *)puVar1 >> 0x10));
    if (uVar2 < 0x8000) {
      uVar3 = 2;
    }
    else {
      uVar3 = 0xfdcb;
    }
  }
  return uVar3;
}


// ---- DEMENW_09_NOV_83_05ff @ 0061:05ff

undefined2 __stdcall16far DEMENW_09_NOV_83_05ff(undefined4 param_1)

{
  undefined4 uVar1;
  uint uVar2;
  undefined2 unaff_SS;
  undefined1 local_f;
  int local_e;
  uint local_c;
  uint local_a;
  uint *local_8;
  
  local_8 = (uint *)*(undefined4 *)((int)param_1 + 0xe9);
  uVar2 = ((uint *)local_8)[1] | *local_8;
  if (uVar2 != 0) {
    local_e = MBADYN_04_NOV_83_0307
                        (&local_f,unaff_SS,&local_c,unaff_SS,CONCAT11((char)(uVar2 >> 8),1),
                         (int)*(undefined4 *)local_8,(int)((ulong)*(undefined4 *)local_8 >> 0x10));
    if (local_e < 0) {
      return 0xfdbe;
    }
    if ((local_a | local_c) != 0) {
      uVar2 = CONCAT11((char)((local_a | local_c) >> 8),local_f) | 2;
      local_f = (undefined1)uVar2;
      uVar1 = *(undefined4 *)local_8;
      uVar2 = MBADYN_04_NOV_83_0379
                        (uVar2,CONCAT11((char)((ulong)uVar1 >> 8),1),(int)uVar1,
                         (int)((ulong)uVar1 >> 0x10));
      if (0x7fff < uVar2) {
        return 0xfdbe;
      }
    }
  }
  return 2;
}


