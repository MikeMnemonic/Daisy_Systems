// ---- DEFI07_31_OCT_83_0002 @ 0130:0002

void __stdcall16far
DEFI07_31_OCT_83_0002(char param_1,byte param_2,char *param_3,undefined4 param_4)

{
  int iVar1;
  undefined2 uVar2;
  
  iVar1 = (int)((ulong)param_4 >> 0x10);
  if (param_3._2_2_ == 0 && (char *)param_3 == (char *)0x0) {
    param_3._0_2_ = (char *)((int)param_4 + *(int *)((int)param_4 + 1));
    param_3._2_2_ = iVar1;
  }
  else {
    param_3._0_2_ = (char *)((int)(char *)param_3 + *(int *)((int)(char *)param_3 + 1));
  }
  do {
    if ((char *)((int)param_4 + *(int *)((int)param_4 + 6)) <= (char *)param_3) {
      return;
    }
    uVar2 = (undefined2)((ulong)param_3 >> 0x10);
    if (*param_3 == '\0') {
      param_3._0_2_ = (char *)param_3 + 1;
    }
    else {
      if ((((char *)param_3)[3] != 0) && ((((char *)param_3)[3] == param_2 || (10 < param_2)))) {
        if (((char *)param_3)[4] == param_1) {
          return;
        }
        if (param_1 == -1) {
          return;
        }
      }
      param_3._0_2_ = (char *)param_3 + *(int *)((char *)param_3 + 1);
    }
    param_3 = (char *)CONCAT22(uVar2,(char *)param_3);
  } while( true );
}


