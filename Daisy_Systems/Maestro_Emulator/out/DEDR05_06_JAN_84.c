// ---- DEDR05_06_JAN_84_0002 @ 0106:0002

void __stdcall16far
DEDR05_06_JAN_84_0002
          (undefined2 param_1,uint param_2,uint param_3,undefined2 param_4,undefined2 param_5,
          undefined4 param_6)

{
  uint uVar1;
  undefined2 uVar2;
  undefined2 unaff_SS;
  
  uVar2 = (undefined2)((ulong)param_6 >> 0x10);
  if ((param_3 | param_2) == 0) {
    uVar1 = DEIDSH_17_JAN_84_06d7((int)param_6,uVar2);
  }
  else {
    uVar1 = DEIDSH_17_JAN_84_05c3
                      (&param_2,unaff_SS,1,0x7ffe,CONCAT11((char)((param_3 | param_2) >> 8),1),
                       (int)param_6,uVar2);
  }
  if (0x7fff < uVar1) {
    DEHK07_31_OCT_83_0002(uVar1,(int)param_6,(int)((ulong)param_6 >> 0x10));
  }
  return;
}


