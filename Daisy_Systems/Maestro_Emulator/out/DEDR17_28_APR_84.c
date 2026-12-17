// ---- DEDR17_28_APR_84_0002 @ 0116:0002

void __stdcall16far DEDR17_28_APR_84_0002(undefined2 param_1,undefined4 param_2,undefined4 param_3)

{
  undefined2 uVar1;
  uint uVar2;
  undefined2 unaff_SS;
  
  if ((param_2._2_2_ | (uint)param_2) != 0) {
    uVar1 = DEOB11_06_JAN_84_0002
                      (CONCAT11((char)((param_2._2_2_ | (uint)param_2) >> 8),0xff),(uint)param_2,
                       param_2._2_2_);
    *(undefined2 *)((int)param_2 + 5) = uVar1;
    uVar2 = DEIDSH_17_JAN_84_08a0
                      (param_1,&param_2,unaff_SS,1,0x7ffe,1,(int)param_3,
                       (int)((ulong)param_3 >> 0x10));
    if (0x7fff < uVar2) {
      DEHK07_31_OCT_83_0002(uVar2,(int)param_3,(int)((ulong)param_3 >> 0x10));
    }
  }
  return;
}


