// ---- DEDR03_05_JAN_84_0002 @ 0104:0002

uint __stdcall16far
DEDR03_05_JAN_84_0002(uint param_1,int param_2,undefined4 param_3,undefined4 param_4)

{
  undefined1 extraout_AH;
  uint uVar1;
  undefined2 uVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  int iVar6;
  int iVar7;
  undefined2 unaff_SS;
  byte bVar8;
  int iVar9;
  int iVar10;
  undefined1 local_d [9];
  
  if ((param_3._2_2_ | (uint)param_3) == 0) {
    return 2;
  }
  if ((param_1 & 0xfe) == 0) {
    DEFR14_24_APR_84_0002((uint)param_3,param_3._2_2_);
    uVar1 = DEIDSH_17_JAN_84_05c3
                      (&param_3,unaff_SS,1,0x7ffe,CONCAT11(extraout_AH,1),(int)param_4,
                       (int)((ulong)param_4 >> 0x10));
    DEFR13_24_APR_84_0002((int)param_3,(int)((ulong)param_3 >> 0x10));
    goto LAB_0104_0138;
  }
  bVar8 = 0;
  uVar2 = (undefined2)param_4;
  uVar5 = (undefined2)((ulong)param_4 >> 0x10);
  if (param_2 == 0) {
    uVar1 = CONCAT11((char)((param_3._2_2_ | (uint)param_3) >> 8),1);
LAB_0104_008e:
    local_d._1_2_ = DEIDSH_17_JAN_84_05c3(&param_3,unaff_SS,1,0x7ffe,uVar1,uVar2,uVar5);
  }
  else {
    uVar1 = DEFRTB_30_MAY_84_0334((uint)param_3,param_3._2_2_,uVar2,uVar5);
    if ((((uint)bVar8 << 7 | uVar1 << 8) & 0x100) != 0) {
      uVar5 = (undefined2)((ulong)param_4 >> 0x10);
      uVar2 = (undefined2)param_4;
      uVar1 = uVar1 & 0xff00;
      goto LAB_0104_008e;
    }
  }
  if (0x7fff < (uint)local_d._1_2_) {
    return local_d._1_2_;
  }
  iVar6 = (int)((ulong)param_3 >> 0x10);
  iVar3 = (int)param_3;
  iVar9 = 0;
  iVar10 = 0;
  iVar4 = iVar3;
  iVar7 = iVar6;
  while (DEFI07_31_OCT_83_0002(0xff,0xff,iVar9,iVar10,iVar4,iVar7), iVar6 != 0 || iVar3 != 0) {
    if (*(char *)(iVar3 + 3) == '\x01') {
      uVar2 = DEOB04_12_JUL_83_0002(param_2,iVar3,iVar6);
      *(undefined2 *)(iVar3 + 7) = uVar2;
      uVar2 = 0xff;
    }
    else {
      uVar2 = 0;
    }
    uVar2 = DEOB11_06_JAN_84_0002(uVar2,iVar3,iVar6);
    *(undefined2 *)(iVar3 + 5) = uVar2;
    iVar7 = (int)((ulong)param_3 >> 0x10);
    iVar4 = (int)param_3;
    iVar9 = iVar3;
    iVar10 = iVar6;
  }
  if (param_2 == 0) {
    local_d._0_2_ = local_d._1_2_ << 8;
  }
  else {
    local_d[0] = 1;
  }
  uVar1 = DEIDSH_17_JAN_84_04af
                    (&param_3,unaff_SS,1,0x7ffe,local_d._0_2_,(int)param_4,
                     (int)((ulong)param_4 >> 0x10));
LAB_0104_0138:
  if (-1 < (int)uVar1) {
    return 2;
  }
  return uVar1;
}


