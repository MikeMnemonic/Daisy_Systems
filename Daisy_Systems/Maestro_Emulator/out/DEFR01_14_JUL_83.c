// ---- DEFR01_14_JUL_83_0002 @ 0158:0002

void __stdcall16far DEFR01_14_JUL_83_0002(undefined2 param_1,undefined4 param_2,undefined2 *param_3)

{
  int iVar1;
  int iVar2;
  undefined2 *puVar3;
  undefined2 uVar4;
  int iVar5;
  undefined2 uVar6;
  undefined4 local_8;
  
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  iVar5 = (int)((ulong)*(undefined4 *)(iVar2 + 7) >> 0x10);
  iVar1 = (int)*(undefined4 *)(iVar2 + 7);
  if (iVar5 == 0 && iVar1 == 0) {
    uVar6 = (undefined2)((ulong)param_3 >> 0x10);
    puVar3 = (undefined2 *)param_3;
    DECT01_14_JUL_83_0002(param_1,puVar3,uVar6);
    local_8 = (undefined2 *)CONCAT22(uVar6,puVar3);
    *(undefined2 *)(iVar2 + 0x1b) = puVar3[1];
    uVar6 = *local_8;
  }
  else {
    *(undefined2 *)(iVar2 + 0x1b) = *(undefined2 *)(iVar1 + 0xe);
    uVar6 = *(undefined2 *)(iVar1 + 0xc);
  }
  *(undefined2 *)(iVar2 + 0x1d) = uVar6;
  return;
}


