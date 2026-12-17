// ---- DEFI13_31_OCT_83_0002 @ 013c:0002

void __stdcall16far
DEFI13_31_OCT_83_0002
          (undefined2 param_1,int param_2,int *param_3,undefined4 param_4,undefined4 param_5)

{
  undefined2 in_CX;
  int iVar1;
  int iVar2;
  int iVar3;
  undefined2 unaff_SS;
  undefined2 local_6;
  
  local_6 = in_CX;
  do {
    iVar3 = (int)((ulong)param_5 >> 0x10);
    iVar1 = (int)param_5;
    iVar2 = iVar1;
    DEFI10_14_MAY_84_0002
              (param_1,iVar1,iVar3,&local_6,unaff_SS,(int)param_4,(int)((ulong)param_4 >> 0x10));
    param_4 = CONCAT22(iVar3,iVar2);
    if (iVar3 == 0 && iVar2 == 0) {
      return;
    }
  } while ((*(int *)(iVar2 + 3) != param_2) ||
          ((*(char *)(iVar2 + 5) != (char)param_1 && ((char)param_1 != -1))));
  DEFI08_31_OCT_83_0002(iVar1,iVar3,local_6);
  *param_3 = iVar1;
  ((int *)param_3)[1] = iVar3;
  return;
}


// ---- DEFI13_31_OCT_83_0072 @ 013c:0072

void __stdcall16far
DEFI13_31_OCT_83_0072(undefined2 param_1,undefined4 param_2,undefined2 param_3,undefined4 param_4)

{
  DEFI13_31_OCT_83_0002
            (param_3,param_1,(int)param_2,(int)((ulong)param_2 >> 0x10),0,0,(int)param_4,
             (int)((ulong)param_4 >> 0x10));
  return;
}


