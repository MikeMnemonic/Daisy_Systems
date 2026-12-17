// ---- DEHK05_12_JUL_83_0002 @ 017e:0002

void __stdcall16far DEHK05_12_JUL_83_0002(int *param_1,uint *param_2,uint param_3,uint param_4)

{
  if (param_3 < param_4) {
    *param_2 = param_3;
    *param_1 = (param_4 - param_3) + 1;
  }
  else {
    *param_2 = param_4;
    *param_1 = (param_3 - param_4) + 1;
  }
  return;
}


