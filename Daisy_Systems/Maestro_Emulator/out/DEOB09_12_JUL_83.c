// ---- DEOB09_12_JUL_83_0002 @ 019c:0002

int __stdcall16far DEOB09_12_JUL_83_0002(int *param_1,undefined4 param_2,undefined4 param_3)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int *piVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  int local_1c;
  int local_1a;
  int local_18;
  int local_16;
  int local_14;
  int local_12;
  int local_10;
  int local_e;
  undefined4 local_8;
  
  local_8 = 0;
  iVar5 = (int)((ulong)param_2 >> 0x10);
  iVar3 = (int)param_2;
  iVar1 = iVar3;
  DEFI07_31_OCT_83_0002(0xff,1,0,0,iVar3,iVar5);
  if (iVar5 == 0 && iVar1 == 0) {
LAB_019c_0060:
    iVar1 = -0x164;
  }
  else {
    local_1c = *(int *)(iVar1 + 10);
    local_1a = *(int *)(iVar1 + 0xc);
    local_18 = local_1c;
    local_16 = local_1a;
    local_8._0_2_ = iVar1;
    local_8._2_2_ = iVar5;
    while (local_8._2_2_ != 0 || (int)local_8 != 0) {
      if (10 < *(byte *)((int)local_8 + 3)) goto LAB_019c_0060;
      iVar2 = DEOB10_03_APR_84_0364
                        (&local_14,unaff_SS,&local_10,unaff_SS,(int)local_8,local_8._2_2_,
                         (int)param_3,(int)((ulong)param_3 >> 0x10));
      iVar1 = local_8._2_2_;
      if (iVar2 < 0) {
        return iVar2;
      }
      if (local_10 < local_18) {
        local_18 = local_10;
      }
      if (local_e < local_16) {
        local_16 = local_e;
      }
      if (local_1c < local_14) {
        local_1c = local_14;
      }
      if (local_1a < local_12) {
        local_1a = local_12;
      }
      DEFI07_31_OCT_83_0002(0xff,1,(int)local_8,local_8._2_2_,iVar3,iVar5);
      local_8._2_2_ = iVar1;
    }
    uVar6 = (undefined2)((ulong)param_1 >> 0x10);
    piVar4 = (int *)param_1;
    *param_1 = local_18;
    piVar4[1] = local_16;
    piVar4[3] = (local_1c - local_18) + 1;
    piVar4[2] = (local_1a - local_16) + 1;
    iVar1 = 2;
  }
  return iVar1;
}


