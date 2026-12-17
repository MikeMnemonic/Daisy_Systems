// ---- DEMENI_20_APR_84_0002 @ 005b:0002

uint __stdcall16far DEMENI_20_APR_84_0002(int param_1,undefined4 param_2,undefined4 param_3)

{
  undefined4 uVar1;
  undefined2 uVar2;
  uint uVar3;
  int iVar4;
  undefined2 *puVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  undefined1 local_11 [5];
  undefined2 *local_c;
  undefined4 local_8;
  
  uVar2 = DAT_005b_0000;
  uVar6 = (undefined2)((ulong)param_3 >> 0x10);
  iVar4 = (int)param_3;
  local_8 = *(undefined4 *)(iVar4 + 2);
  local_c = (undefined2 *)*(undefined4 *)(iVar4 + 0xe9);
  uVar7 = (undefined2)((ulong)local_c >> 0x10);
  puVar5 = (undefined2 *)local_c;
  *local_c = 0;
  puVar5[1] = 0;
  *(undefined1 *)((int)puVar5 + 0x17) = 0;
  if ((param_2._2_2_ == 0 && (int)param_2 == 0) || (param_1 == 0)) {
    *(undefined1 *)(puVar5 + 0xc) = 0xff;
  }
  uVar3 = DECNFG_21_JUN_84_0239(puVar5 + 2,uVar7,0x42,9,uVar2,iVar4,uVar6);
  local_11._1_2_ = uVar3;
  if (-1 < (int)uVar3) {
    uVar3 = DECNFG_21_JUN_84_0239(local_11,unaff_SS,0x42,0x18,uVar2,iVar4,uVar6);
    local_11._1_2_ = uVar3;
  }
  if (-1 < (int)uVar3) {
    uVar1 = *(undefined4 *)((int)local_8 + 0x66);
    uVar3 = MBAPIT_14_MAR_84_0002
                      (local_11._0_2_,param_1,(int)param_2,param_2._2_2_,0,(int)uVar1,
                       (int)((ulong)uVar1 >> 0x10),(undefined2 *)local_c,
                       (int)((ulong)local_c >> 0x10));
    local_11._1_2_ = uVar3;
    if (uVar3 < 0x8000) {
      uVar3 = FUN_005b_00fc(iVar4,uVar6);
      local_11._1_2_ = uVar3;
      if ((-1 < (int)uVar3) &&
         (local_11._1_2_ = FUN_005b_0282(iVar4,uVar6), (uint)local_11._1_2_ < 0x8000)) {
        return 2;
      }
      DEMENI_20_APR_84_02c3(iVar4,uVar6);
      uVar3 = local_11._1_2_;
    }
    else {
      uVar3 = 0xfe0b;
    }
  }
  return uVar3;
}


// ---- FUN_005b_00fc @ 005b:00fc

int FUN_005b_00fc(undefined4 param_1)

{
  byte bVar1;
  int iVar2;
  uint uVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  byte local_1b;
  undefined1 local_1a [2];
  uint local_18;
  undefined2 local_16;
  undefined2 local_14;
  int *local_12;
  int local_e [2];
  undefined4 local_a;
  undefined4 *local_6;
  
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  local_6 = (undefined4 *)*(undefined4 *)(iVar4 + 0xe9);
  local_14 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 2) >> 0x10);
  local_16 = (undefined2)*(undefined4 *)(iVar4 + 2);
  iVar2 = MBASRV_17_APR_84_1432(0xff,6,(int)*local_6,(int)((ulong)*local_6 >> 0x10));
  _local_1a = CONCAT22(iVar2,local_1a);
  if (-1 < iVar2) {
    iVar2 = MBASRV_17_APR_84_1432(1,2,(int)*local_6,(int)((ulong)*local_6 >> 0x10));
    _local_1a = CONCAT22(iVar2,local_1a);
  }
  if (-1 < iVar2) {
    iVar2 = DECNFG_21_JUN_84_0239(local_1a,unaff_SS,0x42,0x27,unaff_DS,iVar4,uVar5);
    _local_1a = CONCAT22(iVar2,local_1a);
    if (iVar2 < 0) {
      return iVar2;
    }
    iVar2 = MBASRV_17_APR_84_1432(local_1a,3,(int)*local_6,(int)((ulong)*local_6 >> 0x10));
    _local_1a = CONCAT22(iVar2,local_1a);
    if (-1 < iVar2) {
      iVar2 = DECNFG_21_JUN_84_0239(local_1a + 1,unaff_SS,0x42,0x36,unaff_DS,iVar4,uVar5);
      _local_1a = CONCAT22(iVar2,local_1a);
      if (iVar2 < 0) {
        return iVar2;
      }
      uVar3 = MBASRV_17_APR_84_1432(stack0xffe7,0,(int)*local_6,(int)((ulong)*local_6 >> 0x10));
      _local_1a = CONCAT22(uVar3,local_1a);
      if (uVar3 < 0x8000) {
        iVar2 = DECNFG_21_JUN_84_0239(local_e,unaff_SS,0x44,0x45,unaff_DS,iVar4,uVar5);
        _local_1a = CONCAT22(iVar2,local_1a);
        if (iVar2 < 0) {
          return iVar2;
        }
        uVar6 = (undefined2)((ulong)local_6 >> 0x10);
        *(int *)((int)(undefined4 *)local_6 + 0x13) = local_e[0];
        *(int *)((int)(undefined4 *)local_6 + 0x15) = local_e[1];
        if (local_e[1] != 0 || local_e[0] != 0) {
          local_a = *(undefined4 *)(iVar4 + 0x16);
          uVar5 = (undefined2)((ulong)local_a >> 0x10);
          _local_12 = (int *)CONCAT22(unaff_SS,local_e);
          local_1b = 0;
          do {
            uVar3 = (uint)local_1b;
            if (3 < uVar3) break;
            bVar1 = *(byte *)((int)local_e + uVar3);
            uVar3 = 0;
            if (bVar1 != 0) {
              uVar3 = (uint)bVar1 * 3;
              *(undefined1 *)((int)local_a + uVar3 + 1) = 0x81;
              *(undefined1 *)((int)local_a + uVar3 + 2) = 1;
            }
            local_1b = local_1b + 1;
          } while (local_1b != 0);
          uVar3 = MBASRV_17_APR_84_1361
                            (CONCAT11((char)((uint)local_e >> 8),0xff),local_e,unaff_SS,4,
                             CONCAT11((char)(uVar3 >> 8),3),(int)*local_6,
                             (int)((ulong)*local_6 >> 0x10));
          if (0x7fff < uVar3) {
            return -0x204;
          }
        }
        return 2;
      }
    }
  }
  return -0x202;
}


// ---- FUN_005b_0282 @ 005b:0282

undefined2 FUN_005b_0282(undefined4 param_1)

{
  undefined4 uVar1;
  uint uVar2;
  undefined2 uVar3;
  undefined2 unaff_DS;
  
  uVar1 = *(undefined4 *)*(undefined4 *)((int)param_1 + 0xe9);
  uVar2 = MBASRV_17_APR_84_165c(0x54,unaff_DS,1,0,unaff_DS,(int)uVar1,(int)((ulong)uVar1 >> 0x10));
  if (uVar2 < 0x8000) {
    uVar3 = 2;
  }
  else {
    uVar3 = 0xfdcc;
  }
  return uVar3;
}


// ---- DEMENI_20_APR_84_02c3 @ 005b:02c3

undefined2 __stdcall16far DEMENI_20_APR_84_02c3(undefined4 param_1)

{
  int *piVar1;
  uint uVar2;
  undefined2 uVar3;
  
  piVar1 = (int *)*(undefined4 *)((int)param_1 + 0xe9);
  uVar3 = (undefined2)((ulong)piVar1 >> 0x10);
  if (((int *)piVar1)[1] != 0 || *piVar1 != 0) {
    uVar2 = MBAPIT_14_MAR_84_005d
                      ((int)*(undefined4 *)piVar1,(int)((ulong)*(undefined4 *)piVar1 >> 0x10));
    if (0x7fff < uVar2) {
      return 0xfe0a;
    }
    *piVar1 = 0;
    ((int *)piVar1)[1] = 0;
  }
  return 2;
}


