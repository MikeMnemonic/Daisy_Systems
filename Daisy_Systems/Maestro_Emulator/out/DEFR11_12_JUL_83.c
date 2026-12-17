// ---- DEFR11_12_JUL_83_0002 @ 016c:0002

void __stdcall16far DEFR11_12_JUL_83_0002(undefined4 param_1,undefined4 param_2)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  iVar4 = (int)param_2;
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  iVar1 = UTARI2_0240(*(undefined2 *)(iVar5 + 10),*(undefined2 *)(iVar4 + 8));
  iVar2 = UTARI2_0240(*(undefined2 *)(iVar5 + 0xc),*(undefined2 *)(iVar4 + 10));
  iVar3 = UTARI2_0259(*(int *)(iVar5 + 10) + *(int *)(iVar5 + 0x12),
                      *(int *)(iVar4 + 8) + *(int *)(iVar4 + 0xe));
  iVar5 = UTARI2_0259(*(int *)(iVar5 + 0xc) + *(int *)(iVar5 + 0x14),
                      *(int *)(iVar4 + 10) + *(int *)(iVar4 + 0xc));
  *(int *)(iVar4 + 8) = iVar1;
  *(int *)(iVar4 + 10) = iVar2;
  *(int *)(iVar4 + 0xe) = (iVar3 - iVar1) + 1;
  *(int *)(iVar4 + 0xc) = (iVar5 - iVar2) + 1;
  return;
}


