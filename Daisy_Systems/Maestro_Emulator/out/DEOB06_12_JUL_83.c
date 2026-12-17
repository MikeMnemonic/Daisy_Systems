// ---- DEOB06_12_JUL_83_0002 @ 0196:0002

undefined2 __stdcall16far DEOB06_12_JUL_83_0002(int param_1,int param_2,int param_3,int param_4)

{
  undefined2 uVar1;
  int iVar2;
  
  iVar2 = param_2 - param_4;
  if (iVar2 < 0) {
    iVar2 = -iVar2;
  }
  if (iVar2 < param_1 - param_3) {
    uVar1 = 2;
  }
  else {
    iVar2 = param_2 - param_4;
    if (iVar2 < 0) {
      iVar2 = -iVar2;
    }
    if (param_1 - param_3 < -iVar2) {
      uVar1 = 3;
    }
    else if (param_4 < param_2) {
      uVar1 = 0;
    }
    else {
      uVar1 = 1;
    }
  }
  return uVar1;
}


