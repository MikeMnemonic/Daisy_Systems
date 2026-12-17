// ---- DEFI02_31_OCT_83_0002 @ 0126:0002

void __stdcall16far
DEFI02_31_OCT_83_0002
          (char param_1,undefined2 param_2,undefined4 param_3,int *param_4,undefined4 param_5,
          undefined4 param_6)

{
  char cVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined2 unaff_SS;
  bool bVar5;
  undefined2 local_a;
  int local_8;
  int iStack_6;
  
  while( true ) {
    iVar4 = (int)((ulong)param_6 >> 0x10);
    iVar2 = (int)param_6;
    iVar3 = iVar2;
    DEFI10_14_MAY_84_0002
              (CONCAT11((char)((uint)&local_a >> 8),0xff),iVar2,iVar4,&local_a,unaff_SS,(int)param_5
               ,(int)((ulong)param_5 >> 0x10));
    param_5 = CONCAT22(iVar4,iVar3);
    DEFI08_31_OCT_83_0002(iVar2,iVar4,local_a);
    *param_4 = iVar2;
    ((int *)param_4)[1] = iVar4;
    if ((iVar4 == 0 && iVar3 == 0) || (iVar4 == 0 && iVar2 == 0)) break;
    if (*(char *)(iVar3 + 5) == param_1) goto LAB_0126_0067;
    bVar5 = param_1 == -1;
    while (bVar5) {
LAB_0126_0067:
      iVar2 = iVar3;
      DEFI07_31_OCT_83_0002(0xff,3,0,0,iVar3,iVar4);
      _local_8 = CONCAT22(iVar4,iVar2);
      cVar1 = DEFI15_07_DEC_83_0002(iVar2,iVar4,param_2,(int)param_3,(int)((ulong)param_3 >> 0x10));
      bVar5 = false;
      if (cVar1 == -1) {
        return;
      }
    }
  }
  return;
}


// ---- DEFI02_31_OCT_83_00a4 @ 0126:00a4

void __stdcall16far
DEFI02_31_OCT_83_00a4
          (undefined2 param_1,undefined4 param_2,undefined4 param_3,undefined2 param_4,
          undefined4 param_5)

{
  DEFI02_31_OCT_83_0002
            (param_4,param_1,(int)param_2,(int)((ulong)param_2 >> 0x10),(int)param_3,
             (int)((ulong)param_3 >> 0x10),0,0,(int)param_5,(int)((ulong)param_5 >> 0x10));
  return;
}


