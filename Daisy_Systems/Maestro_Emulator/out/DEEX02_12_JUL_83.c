// ---- DEEX02_12_JUL_83_0002 @ 011a:0002

void __stdcall16far
DEEX02_12_JUL_83_0002(uint *param_1,undefined4 param_2,int param_3,undefined2 param_4)

{
  uint uVar1;
  
  uVar1 = *(int *)(param_3 + 0x12) * *(int *)(param_3 + 0x14);
  if (uVar1 < *param_1) {
    *param_1 = uVar1;
  }
  DEEX01_12_JUL_83_0002(*param_1,(int)param_2,(int)((ulong)param_2 >> 0x10),param_3 + 0x16,param_4);
  return;
}


