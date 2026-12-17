// ---- DEFI14_31_OCT_83_0002 @ 013e:0002

void __stdcall16far
DEFI14_31_OCT_83_0002(undefined2 param_1,undefined2 param_2,undefined4 param_3,undefined4 param_4)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  int iVar4;
  undefined2 unaff_SS;
  undefined2 local_a;
  undefined4 local_8;
  
  local_8 = 0;
  do {
    uVar3 = (undefined2)((ulong)param_4 >> 0x10);
    iVar4 = (int)((ulong)param_3 >> 0x10);
    iVar1 = (int)param_3;
    DEFI13_31_OCT_83_0002
              (param_1,param_2,iVar1,iVar4,(int)local_8,(int)((ulong)local_8 >> 0x10),(int)param_4,
               uVar3);
    local_8 = CONCAT22(iVar4,iVar1);
    if (iVar4 == 0 && iVar1 == 0) {
      return;
    }
    local_a = 0;
    iVar2 = CONCAT11((char)((uint)iVar1 >> 8),0xff);
    DEPG01_18_JUL_83_0002(0,iVar2,iVar1,iVar4,&local_a,unaff_SS,(int)param_4,uVar3);
  } while (iVar4 != 0 || iVar2 != 0);
  return;
}


