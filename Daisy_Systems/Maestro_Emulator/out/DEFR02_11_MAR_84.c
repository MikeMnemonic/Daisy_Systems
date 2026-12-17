// ---- DEFR02_11_MAR_84_0002 @ 015a:0002

void __stdcall16far DEFR02_11_MAR_84_0002(int param_1,int param_2,undefined4 param_3)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  
  iVar3 = (int)((ulong)param_3 >> 0x10);
  iVar1 = (int)param_3;
  *(int *)(iVar1 + 8) = *(int *)(iVar1 + 8) + param_2;
  *(int *)(iVar1 + 10) = *(int *)(iVar1 + 10) + param_1;
  iVar2 = iVar1;
  iVar4 = 0;
  iVar5 = 0;
  while( true ) {
    DEFI07_31_OCT_83_0002(0xff,0xff,iVar4,iVar5,iVar1,iVar3);
    if (iVar3 == 0 && iVar2 == 0) break;
    *(int *)(iVar2 + 10) = *(int *)(iVar2 + 10) + param_2;
    *(int *)(iVar2 + 0xc) = *(int *)(iVar2 + 0xc) + param_1;
    iVar4 = iVar2;
    iVar5 = iVar3;
  }
  return;
}


// ---- DEFR02_11_MAR_84_0062 @ 015a:0062

void __stdcall16far DEFR02_11_MAR_84_0062(int param_1,int param_2,int param_3,undefined4 param_4)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  
  if ((param_2 != 0) || (param_1 != 0)) {
    while (param_3 != 0) {
      param_3 = param_3 + -1;
      uVar1 = *(undefined4 *)((int)param_4 + param_3 * 4);
      iVar4 = (int)((ulong)uVar1 >> 0x10);
      iVar2 = (int)uVar1;
      *(int *)(iVar2 + 8) = *(int *)(iVar2 + 8) + param_2;
      *(int *)(iVar2 + 10) = *(int *)(iVar2 + 10) + param_1;
      iVar3 = iVar2;
      iVar5 = 0;
      iVar6 = 0;
      while( true ) {
        DEFI07_31_OCT_83_0002(0xff,0xff,iVar5,iVar6,iVar2,iVar4);
        if (iVar4 == 0 && iVar3 == 0) break;
        *(int *)(iVar3 + 10) = *(int *)(iVar3 + 10) + param_2;
        *(int *)(iVar3 + 0xc) = *(int *)(iVar3 + 0xc) + param_1;
        iVar5 = iVar3;
        iVar6 = iVar4;
      }
    }
  }
  return;
}


