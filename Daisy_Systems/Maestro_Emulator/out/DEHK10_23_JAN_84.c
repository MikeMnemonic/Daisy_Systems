// ---- DEHK10_23_JAN_84_0002 @ 0188:0002

void __stdcall16far DEHK10_23_JAN_84_0002(undefined4 param_1)

{
  int iVar1;
  int iVar2;
  undefined2 unaff_SS;
  int local_e;
  undefined2 local_a;
  int local_8;
  int iStack_6;
  
  local_a = 0;
  local_8 = 0;
  iStack_6 = 0;
  while( true ) {
    iVar2 = (int)((ulong)param_1 >> 0x10);
    iVar1 = (int)param_1;
    DEFI10_14_MAY_84_0002
              (CONCAT11((char)((uint)&local_a >> 8),0xff),iVar1,iVar2,&local_a,unaff_SS,local_8,
               iStack_6);
    if (iVar2 == 0 && iVar1 == 0) break;
    local_e = 0;
    local_8 = iVar1;
    iStack_6 = iVar2;
    while( true ) {
      DEFI07_31_OCT_83_0002(0xff,0xff,local_e,0,local_8,iStack_6);
      if (local_e == 0) break;
      *(uint *)(local_e + 5) = *(uint *)(local_e + 5) & 0x5fff;
    }
  }
  return;
}


