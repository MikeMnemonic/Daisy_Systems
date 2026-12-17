// ---- DEHERE_07_MAY_84_0002 @ 0043:0002

void __stdcall16far DEHERE_07_MAY_84_0002(undefined4 param_1)

{
  undefined2 uVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  if (*(char *)*(undefined4 *)((int)param_1 + 2) == -1) {
    uVar3 = (undefined2)((ulong)*(undefined4 *)0x0 >> 0x10);
    uVar1 = (undefined2)*(undefined4 *)0x0;
  }
  else {
    uVar3 = (undefined2)((ulong)*(undefined4 *)0x4 >> 0x10);
    uVar1 = (undefined2)*(undefined4 *)0x4;
  }
  DEHK11_26_JUN_84_019c(uVar1,uVar3,(int)param_1,uVar2);
  return;
}


