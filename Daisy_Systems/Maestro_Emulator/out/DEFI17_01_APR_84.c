// ---- DEFI17_01_APR_84_0002 @ 0142:0002

void __stdcall16far
DEFI17_01_APR_84_0002(byte param_1,undefined4 param_2,int param_3,undefined2 param_4)

{
  char cVar1;
  
  if (param_2._2_2_ != 0 || (int)param_2 != 0) goto LAB_0142_001e;
  param_3 = param_3 + 3;
  while( true ) {
    param_2 = CONCAT22(param_4,param_3);
    cVar1 = *(char *)(param_3 + 4);
    if ((((cVar1 != '\x02') && (cVar1 != '\0')) && (cVar1 != '\x01')) ||
       ((*(byte *)(param_3 + 4) == param_1 || (*(byte *)(param_3 + 4) < param_1)))) break;
LAB_0142_001e:
    param_4 = (undefined2)((ulong)param_2 >> 0x10);
    param_3 = (int)param_2 + *(int *)((int)param_2 + 5);
  }
  return;
}


