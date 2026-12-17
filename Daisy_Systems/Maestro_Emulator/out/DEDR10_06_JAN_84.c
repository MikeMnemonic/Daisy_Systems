// ---- DEDR10_06_JAN_84_0002 @ 0110:0002

undefined2 __stdcall16far
DEDR10_06_JAN_84_0002(int param_1,int param_2,uint param_3,undefined4 param_4,undefined4 param_5)

{
  undefined4 uVar1;
  undefined2 uVar2;
  int iVar3;
  undefined1 uVar4;
  undefined2 uVar5;
  undefined2 local_a;
  
  if ((param_4._2_2_ == 0 && (int)param_4 == 0) || (param_3 == 0)) {
    uVar2 = 2;
  }
  else {
    for (local_a = 0; local_a < param_3; local_a = local_a + 1) {
      uVar1 = *(undefined4 *)((int)param_4 + local_a * 4);
      uVar5 = (undefined2)((ulong)uVar1 >> 0x10);
      iVar3 = (int)uVar1;
      uVar2 = DEOB11_06_JAN_84_0002(CONCAT11((char)((ulong)uVar1 >> 8),0xff),iVar3,uVar5);
      *(undefined2 *)(iVar3 + 5) = uVar2;
      if (param_2 != -0x4001) {
        uVar2 = DEOB04_12_JUL_83_0002(param_2,iVar3,uVar5);
        *(undefined2 *)(iVar3 + 7) = uVar2;
      }
    }
    uVar4 = (undefined1)(local_a >> 8);
    uVar2 = (undefined2)((ulong)param_5 >> 0x10);
    if (param_1 == 0) {
      uVar2 = DEIDSH_17_JAN_84_05c3
                        ((int)param_4,param_4._2_2_,param_3,0x7ffe,CONCAT11(uVar4,1),(int)param_5,
                         uVar2);
    }
    else {
      uVar2 = DEIDSH_17_JAN_84_04af
                        ((int)param_4,param_4._2_2_,param_3,0x7ffe,CONCAT11(uVar4,1),(int)param_5,
                         uVar2);
    }
  }
  return uVar2;
}


// ---- DEDR10_06_JAN_84_00b5 @ 0110:00b5

void __stdcall16far DEDR10_06_JAN_84_00b5(undefined2 param_1,undefined4 param_2,undefined4 param_3)

{
  DEDR10_06_JAN_84_0002
            (0x7ffe,0xbfff,param_1,(int)param_2,(int)((ulong)param_2 >> 0x10),(int)param_3,
             (int)((ulong)param_3 >> 0x10));
  return;
}


