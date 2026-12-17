// ---- DEFN01_01_MAY_84_0002 @ 0156:0002

undefined2 __stdcall16far DEFN01_01_MAY_84_0002(int *param_1,undefined1 *param_2,undefined4 param_3)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined4 uVar3;
  int iVar4;
  undefined1 *puVar5;
  undefined1 *puVar6;
  undefined2 uVar7;
  
  uVar3 = *(undefined4 *)((int)param_3 + 0x24);
  uVar7 = (undefined2)((ulong)uVar3 >> 0x10);
  iVar4 = (int)uVar3;
  *param_1 = *(int *)(iVar4 + 2);
  DEHK08_12_JUL_83_0002(iVar4,uVar7);
  puVar5 = (undefined1 *)(iVar4 + *(int *)(iVar4 + 6) + 8);
  puVar6 = (undefined1 *)param_2;
  for (iVar4 = *param_1; iVar4 != 0; iVar4 = iVar4 + -1) {
    puVar2 = puVar6;
    puVar6 = puVar6 + 1;
    puVar1 = puVar5;
    puVar5 = puVar5 + 1;
    *puVar2 = *puVar1;
  }
  return 2;
}


