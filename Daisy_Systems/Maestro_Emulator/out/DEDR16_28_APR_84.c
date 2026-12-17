// ---- DEDR16_28_APR_84_0002 @ 0114:0002

void __stdcall16far
DEDR16_28_APR_84_0002(undefined2 param_1,uint param_2,uint param_3,undefined4 param_4)

{
  uint uVar1;
  undefined2 unaff_SS;
  
  if ((param_3 | param_2) != 0) {
    uVar1 = DEIDSH_17_JAN_84_09ba
                      (param_1,&param_2,unaff_SS,1,0x7ffe,
                       CONCAT11((char)((param_3 | param_2) >> 8),1),(int)param_4,
                       (int)((ulong)param_4 >> 0x10));
    if (0x7fff < uVar1) {
      DEHK07_31_OCT_83_0002(uVar1,(int)param_4,(int)((ulong)param_4 >> 0x10));
    }
  }
  return;
}


