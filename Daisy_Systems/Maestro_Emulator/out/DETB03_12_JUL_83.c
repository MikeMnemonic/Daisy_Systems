// ---- DETB03_12_JUL_83_0002 @ 01b4:0002

undefined2 __stdcall16far DETB03_12_JUL_83_0002(int *param_1)

{
  uint uVar1;
  
  if ((param_1._2_2_ != 0 || (int *)param_1 != (int *)0x0) &&
     (((int *)param_1)[1] != 0 || *param_1 != 0)) {
    uVar1 = SYSL_0090((int)*(undefined4 *)param_1,(int)((ulong)*(undefined4 *)param_1 >> 0x10));
    if (0x7fff < uVar1) {
      return 0xfeca;
    }
    *param_1 = 0;
    ((int *)param_1)[1] = 0;
    ((int *)param_1)[5] = 0;
  }
  return 2;
}


