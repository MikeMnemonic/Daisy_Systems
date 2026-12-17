// ---- DEEX01_12_JUL_83_0002 @ 0118:0002

void __stdcall16far DEEX01_12_JUL_83_0002(uint param_1,undefined4 param_2,undefined4 param_3)

{
  undefined2 local_6;
  
  for (local_6 = 0; local_6 < param_1; local_6 = local_6 + 1) {
    *(undefined1 *)((int)param_2 + local_6) = (char)*(undefined2 *)((int)param_3 + local_6 * 2);
  }
  return;
}


