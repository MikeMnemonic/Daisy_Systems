// ---- DEFI11_31_OCT_83_0002 @ 0138:0002

void __stdcall16far
DEFI11_31_OCT_83_0002(undefined2 param_1,undefined2 param_2,int *param_3,undefined4 param_4)

{
  char cVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined2 unaff_SS;
  bool bVar6;
  undefined2 local_a;
  int local_8;
  int iStack_6;
  
  local_8 = 0;
  iStack_6 = 0;
  while( true ) {
    iVar5 = (int)((ulong)param_4 >> 0x10);
    iVar2 = (int)param_4;
    iVar3 = iVar2;
    DEFI10_14_MAY_84_0002
              (CONCAT11((char)((uint)&local_a >> 8),0xff),iVar2,iVar5,&local_a,unaff_SS,local_8,
               iStack_6);
    iVar4 = iVar2;
    local_8 = iVar3;
    iStack_6 = iVar5;
    DEFI08_31_OCT_83_0002(iVar2,iVar5,local_a);
    *param_3 = iVar4;
    ((int *)param_3)[1] = iVar5;
    if ((iStack_6 == 0 && local_8 == 0) || (iVar5 == 0 && iVar4 == 0)) break;
    cVar1 = DEFI20_14_JUL_83_0002
                      (param_1,param_2,*(undefined2 *)(local_8 + 0xe),*(undefined2 *)(local_8 + 0xc)
                       ,*(undefined2 *)(local_8 + 10),*(undefined2 *)(local_8 + 8));
    bVar6 = cVar1 == -1;
    while (bVar6) {
      cVar1 = DEFI06_01_MAY_84_0315(param_1,param_2,iVar2,iVar5,local_8,iStack_6);
      bVar6 = false;
      if (cVar1 == -1) {
        return;
      }
    }
  }
  return;
}


