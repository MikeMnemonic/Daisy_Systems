// ---- DETB10_12_JUL_83_0002 @ 01c2:0002

undefined2 __stdcall16far DETB10_12_JUL_83_0002(int *param_1)

{
  int *piVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  int iVar4;
  undefined1 *puVar5;
  undefined1 *puVar6;
  int iVar7;
  int *piVar8;
  undefined2 uVar9;
  
  uVar9 = (undefined2)((ulong)param_1 >> 0x10);
  piVar8 = (int *)param_1;
  if ((piVar8[6] == 0) || (iVar7 = piVar8[6], piVar8[6] = iVar7 - 1U, (uint)piVar8[4] <= iVar7 - 1U)
     ) {
    return 0xfe63;
  }
  iVar7 = piVar8[3];
  puVar5 = (undefined1 *)(piVar8[6] * iVar7 + *param_1);
  iVar4 = piVar8[1];
  puVar6 = puVar5 + iVar7;
  for (iVar7 = ((piVar8[4] - piVar8[6]) + -1) * iVar7; iVar7 != 0; iVar7 = iVar7 + -1) {
    puVar3 = puVar5;
    puVar5 = puVar5 + 1;
    puVar2 = puVar6;
    puVar6 = puVar6 + 1;
    *puVar3 = *puVar2;
  }
  piVar1 = piVar8 + 4;
  *piVar1 = *piVar1 + -1;
  if (*piVar1 == 0) {
    return 3;
  }
  return 2;
}


