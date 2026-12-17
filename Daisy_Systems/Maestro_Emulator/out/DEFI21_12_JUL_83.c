// ---- DEFI21_12_JUL_83_0002 @ 0148:0002

undefined2 __stdcall16far
DEFI21_12_JUL_83_0002
          (int param_1,int param_2,uint param_3,uint param_4,int param_5,int param_6,uint param_7,
          uint param_8)

{
  undefined2 uVar1;
  
  if ((param_4 < param_8) || (param_8 + param_6 < param_4)) {
    if ((param_4 <= param_8) && (param_8 <= param_4 + param_2)) goto LAB_0148_002d;
LAB_0148_0053:
    uVar1 = 0;
  }
  else {
LAB_0148_002d:
    if ((param_3 < param_7) || (param_7 + param_5 < param_3)) {
      if ((param_7 < param_3) || (param_3 + param_1 < param_7)) goto LAB_0148_0053;
    }
    uVar1 = 0xff;
  }
  return uVar1;
}


