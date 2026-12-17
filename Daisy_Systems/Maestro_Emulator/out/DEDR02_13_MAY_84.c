// ---- DEDR02_13_MAY_84_0002 @ 0102:0002

uint __stdcall16far
DEDR02_13_MAY_84_0002(uint param_1,int param_2,undefined4 param_3,undefined4 param_4)

{
  char cVar1;
  undefined1 extraout_AH;
  uint uVar2;
  undefined2 uVar3;
  byte extraout_AH_00;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  int iVar7;
  int iVar8;
  undefined2 unaff_SS;
  byte bVar9;
  int iVar10;
  int iVar11;
  uint local_e;
  
  if ((param_3._2_2_ | (uint)param_3) == 0) {
    return 2;
  }
  if ((param_1 & 0xfe) == 0) {
    DEFR14_24_APR_84_0002((uint)param_3,param_3._2_2_);
    local_e = DEIDSH_17_JAN_84_05c3
                        (&param_3,unaff_SS,1,0x7ffe,CONCAT11(extraout_AH,1),(int)param_4,
                         (int)((ulong)param_4 >> 0x10));
    if (-1 < (int)local_e) {
      DEFR13_24_APR_84_0002((int)param_3,(int)((ulong)param_3 >> 0x10));
      return 2;
    }
  }
  else {
    bVar9 = 0;
    uVar3 = (undefined2)param_4;
    uVar6 = (undefined2)((ulong)param_4 >> 0x10);
    if (param_2 == 0) {
      uVar2 = CONCAT11((char)((param_3._2_2_ | (uint)param_3) >> 8),1);
    }
    else {
      uVar2 = DEFRTB_30_MAY_84_0334((uint)param_3,param_3._2_2_,uVar3,uVar6);
      if ((((uint)bVar9 << 7 | uVar2 << 8) & 0x100) == 0) {
        local_e = 2;
        goto LAB_0102_00a8;
      }
      uVar6 = (undefined2)((ulong)param_4 >> 0x10);
      uVar3 = (undefined2)param_4;
      uVar2 = uVar2 & 0xff00;
    }
    local_e = DEIDSH_17_JAN_84_05c3(&param_3,unaff_SS,1,0x7ffe,uVar2,uVar3,uVar6);
  }
LAB_0102_00a8:
  if (0x7fff < local_e) {
    return local_e;
  }
  if (param_2 != -0x4001) {
    iVar7 = (int)((ulong)param_3 >> 0x10);
    iVar4 = (int)param_3;
    iVar10 = 0;
    iVar11 = 0;
    iVar5 = iVar4;
    iVar8 = iVar7;
    while (DEFI07_31_OCT_83_0002(0xff,0xff,iVar10,iVar11,iVar5,iVar8), iVar7 != 0 || iVar4 != 0) {
      cVar1 = *(char *)(iVar4 + 3);
      if ((((cVar1 == '\x01') || (cVar1 == '\x03')) || (cVar1 == '\x02')) || (cVar1 == '\a')) {
        uVar3 = DEOB04_12_JUL_83_0002(param_2,iVar4,iVar7);
        *(undefined2 *)(iVar4 + 7) = uVar3;
        uVar3 = 0xff;
      }
      else {
        uVar3 = 0;
      }
      uVar3 = DEOB11_06_JAN_84_0002(uVar3,iVar4,iVar7);
      *(undefined2 *)(iVar4 + 5) = uVar3;
      iVar8 = (int)((ulong)param_3 >> 0x10);
      iVar5 = (int)param_3;
      iVar10 = iVar4;
      iVar11 = iVar7;
    }
  }
  if (param_2 == 0) {
    DEFR14_24_APR_84_0002((int)param_3,(int)((ulong)param_3 >> 0x10));
    local_e = DEIDSH_17_JAN_84_04af
                        (&param_3,unaff_SS,1,0x7ffe,(uint)extraout_AH_00 << 8,(int)param_4,
                         (int)((ulong)param_4 >> 0x10));
    DEFR13_24_APR_84_0002((int)param_3,(int)((ulong)param_3 >> 0x10));
  }
  else {
    local_e = DEIDSH_17_JAN_84_04af
                        (&param_3,unaff_SS,1,0x7ffe,1,(int)param_4,(int)((ulong)param_4 >> 0x10));
  }
  if (-1 < (int)local_e) {
    return 2;
  }
  return local_e;
}


