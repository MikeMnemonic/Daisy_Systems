// ---- DEFI10_14_MAY_84_0002 @ 0136:0002

void __stdcall16far
DEFI10_14_MAY_84_0002(char param_1,undefined4 param_2,int *param_3,undefined4 param_4)

{
  int iVar1;
  uint uVar2;
  char *pcVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  undefined2 unaff_SS;
  undefined4 local_e;
  int local_8;
  int iStack_6;
  
  iVar4 = (int)param_2;
  iVar6 = (int)((ulong)param_2 >> 0x10);
  if (param_4._2_2_ == 0 && (int)param_4 == 0) {
    iVar1 = 0;
    while( true ) {
      *param_3 = iVar1;
      iVar5 = iVar4;
      DEFI08_31_OCT_83_0002(iVar4,iVar6,iVar1);
      _local_8 = CONCAT22(iVar6,iVar5);
      if (iVar6 == 0 && iVar5 == 0) break;
      pcVar3 = (char *)(iVar5 + *(int *)(iVar5 + 1));
      param_4._2_2_ = iVar6;
LAB_0136_0079:
      for (; local_e = (char *)CONCAT22(param_4._2_2_,pcVar3), *local_e != '\x03';
          pcVar3 = pcVar3 + *(int *)(pcVar3 + 6)) {
        if (pcVar3[5] == param_1) {
          return;
        }
        if ((pcVar3[5] != '\0') && (param_1 == -1)) {
          return;
        }
      }
      iVar1 = *param_3 + 1;
    }
  }
  else {
    uVar2 = DEFI04_10_MAY_84_0002(&local_8,unaff_SS,(int)param_4,param_4._2_2_,iVar4,iVar6);
    if ((-1 < (int)uVar2) &&
       (uVar2 = DEFI03_12_JUL_83_0002
                          ((int *)param_3,(int)((ulong)param_3 >> 0x10),(int)_local_8,
                           (int)((ulong)_local_8 >> 0x10),iVar4,iVar6), uVar2 < 0x8000)) {
      pcVar3 = (char *)((int)param_4 + *(int *)((int)param_4 + 6));
      goto LAB_0136_0079;
    }
    DEHK07_31_OCT_83_0002(uVar2,iVar4,iVar6);
  }
  return;
}


