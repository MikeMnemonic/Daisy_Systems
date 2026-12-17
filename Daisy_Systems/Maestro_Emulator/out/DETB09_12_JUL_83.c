// ---- DETB09_12_JUL_83_0002 @ 01c0:0002

undefined2 __stdcall16far DETB09_12_JUL_83_0002(uint param_1,undefined4 param_2)

{
  undefined2 uVar1;
  
  uVar1 = (undefined2)((ulong)param_2 >> 0x10);
  *(uint *)((int)param_2 + 0xc) = param_1;
  if (param_1 < *(uint *)((int)param_2 + 8)) {
    uVar1 = 2;
  }
  else {
    uVar1 = 3;
  }
  return uVar1;
}


