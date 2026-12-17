// ---- DEDR12_21_DEC_83_0002 @ 0112:0002

void __stdcall16far DEDR12_21_DEC_83_0002(int param_1,undefined4 param_2,undefined4 param_3)

{
  int iVar1;
  uint uVar2;
  undefined2 in_CX;
  undefined2 uVar3;
  undefined2 unaff_SS;
  byte bVar4;
  undefined1 auStack_8 [2];
  undefined2 uStack_6;
  
  bVar4 = 0;
  if (param_2._2_2_ != 0 || (int)param_2 != 0) {
    DEFR14_24_APR_84_0002((int)param_2,param_2._2_2_);
    iVar1 = DEFRTB_30_MAY_84_0334
                      ((int)param_2,(int)((ulong)param_2 >> 0x10),(int)param_3,
                       (int)((ulong)param_3 >> 0x10));
    if ((((uint)bVar4 << 7 | iVar1 << 8) & 0x100) == 0) {
      auStack_8 = (undefined1  [2])0x100;
    }
    else {
      auStack_8 = (undefined1  [2])0x0;
    }
    _auStack_8 = CONCAT22(in_CX,auStack_8);
    uVar3 = (undefined2)((ulong)param_3 >> 0x10);
    if (param_1 == 0) {
      uVar2 = DEIDSH_17_JAN_84_05c3(&param_2,unaff_SS,1,0x7ffe,stack0xfff9,(int)param_3,uVar3);
    }
    else {
      uVar2 = DEIDSH_17_JAN_84_04af(&param_2,unaff_SS,1,0x7ffe,stack0xfff9,(int)param_3,uVar3);
    }
    DEFR13_24_APR_84_0002((int)param_2,(int)((ulong)param_2 >> 0x10));
    if (0x7fff < uVar2) {
      DEHK07_31_OCT_83_0002(uVar2,(int)param_3,(int)((ulong)param_3 >> 0x10));
    }
  }
  return;
}


