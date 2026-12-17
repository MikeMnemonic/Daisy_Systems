// ---- DEFI12_31_OCT_83_0002 @ 013a:0002

void __stdcall16far DEFI12_31_OCT_83_0002(int param_1,int *param_2,undefined4 param_3)

{
  int iVar1;
  int iVar2;
  int iVar3;
  undefined2 unaff_SS;
  undefined2 local_a;
  int local_8;
  int iStack_6;
  
  local_8 = 0;
  iStack_6 = 0;
  while( true ) {
    iVar3 = (int)((ulong)param_3 >> 0x10);
    iVar1 = (int)param_3;
    iVar2 = iVar1;
    DEFI10_14_MAY_84_0002
              (CONCAT11((char)((uint)&local_a >> 8),0xff),iVar1,iVar3,&local_a,unaff_SS,local_8,
               iStack_6);
    local_8 = iVar2;
    iStack_6 = iVar3;
    DEFI08_31_OCT_83_0002(iVar1,iVar3,local_a);
    *param_2 = iVar1;
    ((int *)param_2)[1] = iVar3;
    if (iStack_6 == 0 && local_8 == 0) {
      return;
    }
    if (iVar3 == 0 && iVar1 == 0) break;
    if (*(int *)(local_8 + 3) == param_1) {
      return;
    }
  }
  return;
}


