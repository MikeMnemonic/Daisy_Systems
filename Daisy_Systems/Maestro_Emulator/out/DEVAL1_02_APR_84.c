// ---- DEVAL1_02_APR_84_0002 @ 009b:0002

undefined2 __stdcall16far DEVAL1_02_APR_84_0002(int *param_1)

{
  if (*param_1 < 0) {
    *param_1 = *param_1 + 1;
  }
  else {
    if (*param_1 < 1) {
      return 0xfffb;
    }
    *param_1 = *param_1 + -1;
  }
  return 2;
}


// ---- DEVAL1_02_APR_84_0037 @ 009b:0037

undefined2 __stdcall16far DEVAL1_02_APR_84_0037(void)

{
  undefined2 uVar1;
  undefined2 unaff_SS;
  undefined4 in_stack_0000000a;
  int in_stack_0000000e;
  undefined1 local_10;
  undefined2 *local_f;
  
  if (in_stack_0000000e == 0) {
    uVar1 = 2;
  }
  else {
    local_10 = 4;
    local_f = &stack0x000e;
    OFORMT_08ca(&local_10,unaff_SS,2,0x3a,0,DAT_009b_0000,(int)in_stack_0000000a,
                (int)((ulong)in_stack_0000000a >> 0x10));
    uVar1 = 0xfffd;
  }
  return uVar1;
}


// ---- FUN_009b_0093 @ 009b:0093

int FUN_009b_0093(void)

{
  undefined4 uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  int in_stack_00000008;
  undefined4 in_stack_0000000a;
  int in_stack_0000000e;
  undefined4 in_stack_00000010;
  undefined4 in_stack_00000014;
  undefined1 local_33 [15];
  undefined1 local_24;
  undefined2 *local_23;
  int local_10;
  uint local_e;
  uint local_c;
  
  uVar1 = *(undefined4 *)((int)in_stack_00000010 + 0x74);
  uVar3 = (undefined2)((ulong)uVar1 >> 0x10);
  iVar2 = (int)uVar1;
  local_c = (uint)*(byte *)(iVar2 + in_stack_0000000e * 0x1a + 4);
  if (0xf < local_c) {
    local_c = 0xf;
  }
  local_e = 0;
  do {
    if (local_c - 1 < local_e) break;
    local_33[local_e] = *(undefined1 *)(iVar2 + in_stack_0000000e * 0x1a + 5 + local_e);
    local_e = local_e + 1;
  } while (local_e != 0);
  local_24 = 2;
  local_23 = &stack0x000e;
  if (in_stack_00000008 == -1) {
    uVar3 = 0xa0;
  }
  else if (in_stack_00000008 == -2) {
    uVar3 = 0x6d;
  }
  else {
    uVar3 = 0x3a;
  }
  OFORMT_0922(&local_24,unaff_SS,3,0x33,uVar3,unaff_DS,(int)in_stack_00000014,
              (int)((ulong)in_stack_00000014 >> 0x10));
  local_10 = DEVAL1_02_APR_84_0002((int)in_stack_0000000a,(int)((ulong)in_stack_0000000a >> 0x10));
  if (in_stack_00000008 < local_10) {
    local_10 = in_stack_00000008;
  }
  return local_10;
}


// ---- DEVAL1_02_APR_84_0179 @ 009b:0179

int __stdcall16far DEVAL1_02_APR_84_0179(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  undefined4 *puVar1;
  undefined2 uVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  int local_1c;
  
  uVar2 = DAT_009b_0000;
  local_1c = 2;
  uVar7 = (undefined2)((ulong)param_2 >> 0x10);
  iVar5 = (int)param_2;
  puVar1 = (undefined4 *)*(undefined4 *)(iVar5 + 0x88);
  uVar8 = (undefined2)((ulong)param_3 >> 0x10);
  uVar6 = (undefined2)param_3;
  uVar3 = DEVAL1_02_APR_84_0037
                    (7,0x2f4,DAT_009b_0000,uVar6,uVar8,(undefined4 *)puVar1,
                     (int)((ulong)puVar1 >> 0x10));
  if (uVar3 < 0x8000) {
    if ((*(int *)(iVar5 + 0x90) == 0) && (*(int *)(iVar5 + 0x7c) != 0)) {
      local_1c = -3;
      OFORMT_017f(0x60,0xd3,uVar2,uVar6,uVar8);
      iVar4 = DEVAL1_02_APR_84_0002((int)param_1,(int)((ulong)param_1 >> 0x10));
      if (iVar4 < -3) {
        local_1c = iVar4;
      }
      if (local_1c < -4) {
        return local_1c;
      }
    }
    if ((*(int *)(iVar5 + 0x90) != 0) &&
       (iVar5 = DEVAL1_02_APR_84_0037
                          (0xf,0x2fb,uVar2,uVar6,uVar8,(int)*puVar1,(int)((ulong)*puVar1 >> 0x10)),
       iVar5 < local_1c)) {
      local_1c = iVar5;
    }
  }
  else {
    local_1c = -3;
  }
  return local_1c;
}


// ---- DEVAL1_02_APR_84_027d @ 009b:027d

int __stdcall16far DEVAL1_02_APR_84_027d(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  uint uVar1;
  uint uVar2;
  undefined2 uVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 uVar9;
  undefined2 unaff_SS;
  undefined1 local_25;
  uint *local_24;
  int local_1e;
  uint local_1a;
  int local_18;
  uint local_16;
  int local_14;
  undefined2 uStack_12;
  int local_10;
  undefined2 uStack_e;
  undefined4 local_c;
  int local_8;
  undefined2 uStack_6;
  undefined2 uVar8;
  undefined2 uVar10;
  
  uVar3 = DAT_009b_0000;
  iVar4 = 2;
  local_1e = 2;
  uStack_e = (undefined2)((ulong)param_2 >> 0x10);
  iVar6 = (int)param_2;
  _local_8 = CONCAT22(uStack_e,iVar6 + 0x88);
  iVar5 = *(int *)(iVar6 + 0x90);
  local_10 = iVar6 + 0x74;
  if (*(int *)(iVar6 + 0x7c) != 0) {
    local_c = *(undefined4 *)(iVar6 + 0x88);
    uStack_12 = (undefined2)((ulong)*(undefined4 *)(iVar6 + 0x74) >> 0x10);
    local_14 = (int)*(undefined4 *)(iVar6 + 0x74);
    local_1a = 0;
    do {
      uVar7 = (undefined2)param_3;
      uVar9 = (undefined2)((ulong)param_3 >> 0x10);
      uVar8 = (undefined2)param_1;
      uVar10 = (undefined2)((ulong)param_1 >> 0x10);
      if (*(int *)(local_10 + 8) - 1U < local_1a) break;
      local_16 = *(uint *)(local_14 + local_1a * 0x1a);
      local_25 = 2;
      local_24 = &local_1a;
      if (iVar5 - 1U < local_16) {
        OFORMT_08ca(&local_25,unaff_SS,1,0x25,0x17d,uVar3,uVar7,uVar9);
        OFORMT_017f(0x38,0x1a2,uVar3,uVar7,uVar9);
        if (-3 < local_1e) {
          local_1e = -3;
        }
        iVar4 = DEVAL1_02_APR_84_0002(uVar8,uVar10);
        if (iVar4 < local_1e) {
          local_1e = iVar4;
        }
        if (local_1e < -4) {
          return local_1e;
        }
      }
      uVar1 = *(uint *)((int)local_c + local_16 * 8 + 4);
      uVar2 = *(uint *)(local_14 + local_1a * 0x1a + 2);
      if ((uVar1 <= uVar2) || (uVar1 < uVar2 + *(int *)(local_14 + local_1a * 0x1a + 0x18))) {
        OFORMT_08ca(&local_25,unaff_SS,1,0x25,0x17d,uVar3,uVar7,uVar9);
        OFORMT_017f(0x3e,0x1da,uVar3,uVar7,uVar9);
        if (-3 < local_1e) {
          local_1e = -3;
        }
        iVar4 = DEVAL1_02_APR_84_0002(uVar8,uVar10);
        if (iVar4 < local_1e) {
          local_1e = iVar4;
        }
        if (local_1e < -4) {
          return local_1e;
        }
      }
      if (*(uint *)((int)local_c + local_16 * 8 + 6) <
          (uint)(*(int *)(local_14 + local_1a * 0x1a + 2) +
                *(int *)(local_14 + local_1a * 0x1a + 0x18))) {
        OFORMT_08ca(&local_25,unaff_SS,1,0x25,0x17d,uVar3,uVar7,uVar9);
        OFORMT_017f(0x3c,0x218,uVar3,uVar7,uVar9);
        if (-3 < local_1e) {
          local_1e = -3;
        }
        iVar4 = DEVAL1_02_APR_84_0002(uVar8,uVar10);
        if (iVar4 < local_1e) {
          local_1e = iVar4;
        }
        if (-5 < local_1e) goto LAB_009b_0485;
LAB_009b_04de:
        if (local_1e < -4) {
          return local_1e;
        }
      }
      else {
LAB_009b_0485:
        if (0xf < *(byte *)(local_14 + local_1a * 0x1a + 4)) {
          OFORMT_0922(&local_25,unaff_SS,1,0x52,0x254,uVar3,uVar7,uVar9);
          if (-2 < local_1e) {
            local_1e = -2;
          }
          iVar4 = DEVAL1_02_APR_84_0002(uVar8,uVar10);
          if (iVar4 < local_1e) {
            local_1e = iVar4;
          }
          goto LAB_009b_04de;
        }
      }
      local_1a = local_1a + 1;
    } while (local_1a != 0);
    for (local_16 = 0; iVar4 = local_1e, local_16 < *(uint *)((int)_local_8 + 8);
        local_16 = local_16 + 1) {
      local_18 = 0;
      local_1a = 0;
      do {
        if (*(int *)(local_10 + 8) - 1U < local_1a) break;
        if (*(uint *)(local_14 + local_1a * 0x1a) == local_16) {
          local_18 = local_18 + *(int *)(local_14 + local_1a * 0x1a + 0x18);
        }
        local_1a = local_1a + 1;
      } while (local_1a != 0);
      if (*(int *)((int)local_c + local_16 * 8 + 6) != local_18) {
        local_25 = 2;
        local_24 = &local_16;
        OFORMT_0922(&local_25,unaff_SS,1,0x4e,0x2a6,uVar3,uVar7,uVar9);
        if (-2 < local_1e) {
          local_1e = -2;
        }
        iVar5 = DEVAL1_02_APR_84_0002(uVar8,uVar10);
        if (iVar5 < local_1e) {
          local_1e = iVar5;
        }
        if (local_1e < -4) {
          return local_1e;
        }
      }
    }
  }
  return iVar4;
}


// ---- DEVAL1_02_APR_84_05b1 @ 009b:05b1

undefined2 __stdcall16far
DEVAL1_02_APR_84_05b1(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  int iVar1;
  uint uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 local_1a;
  
  uVar4 = (undefined2)((ulong)param_3 >> 0x10);
  iVar3 = (int)param_3;
  uVar5 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 0x38) >> 0x10);
  iVar1 = (int)*(undefined4 *)(iVar3 + 0x38);
  if (*(int *)(iVar3 + 0x7c) != 0) {
    local_1a = 0;
    do {
      if (*(int *)(iVar3 + 0x7c) - 1U < local_1a) break;
      *(undefined2 *)(iVar1 + local_1a * 2) = 0;
      local_1a = local_1a + 1;
    } while (local_1a != 0);
    local_1a = 0;
    do {
      if (*(int *)(iVar3 + 0x7c) - 1U < local_1a) {
        return 2;
      }
      uVar2 = FUN_009b_0652((int)param_1,(int)((ulong)param_1 >> 0x10),(int)param_2,
                            (int)((ulong)param_2 >> 0x10),local_1a,iVar3,uVar4,(int)param_4,
                            (int)((ulong)param_4 >> 0x10));
      if (0x7fff < uVar2) {
        *(undefined2 *)(iVar1 + local_1a * 2) = 0xffff;
      }
      local_1a = local_1a + 1;
    } while (local_1a != 0);
  }
  return 2;
}


// ---- FUN_009b_0652 @ 009b:0652

undefined2
FUN_009b_0652(undefined2 param_1,undefined2 param_2,undefined4 param_3,undefined2 param_4,
             undefined4 param_5,undefined4 param_6)

{
  undefined2 uVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  undefined2 local_1e;
  undefined1 local_1c [4];
  uint local_18;
  undefined2 local_16;
  undefined2 local_14;
  undefined1 local_12 [3];
  undefined1 local_f;
  undefined1 local_9;
  undefined2 local_4;
  
  local_12[0] = 1;
  local_f = 1;
  local_9 = 3;
  local_4 = param_4;
  uVar3 = (undefined2)((ulong)param_5 >> 0x10);
  uVar2 = (undefined2)param_5;
  uVar1 = uVar2;
  DEFI05_31_OCT_83_0002(uVar2,uVar3,local_12,unaff_SS);
  local_16 = uVar1;
  local_14 = uVar3;
  local_18 = DEVAL4_02_APR_84_040c(&local_1e,unaff_SS,local_1c,unaff_SS,uVar1,uVar3,0,0);
  if (local_18 < 0x8000) {
    uVar1 = 2;
  }
  else {
    uVar1 = FUN_009b_0093(local_1e,local_1c._0_2_,local_1c._2_2_,local_18,(int)param_3,
                          (int)((ulong)param_3 >> 0x10),param_4,uVar2,uVar3,(int)param_6,
                          (int)((ulong)param_6 >> 0x10));
  }
  return uVar1;
}


