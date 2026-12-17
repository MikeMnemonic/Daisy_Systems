// ---- DETB15_12_JUL_83_0002 @ 01cc:0002

undefined2 __stdcall16far
DETB15_12_JUL_83_0002(byte param_1,int param_2,int param_3,char *param_4,int *param_5,int *param_6)

{
  char *pcVar1;
  char *pcVar2;
  int iVar3;
  undefined4 uVar4;
  int iVar5;
  char *pcVar6;
  int iVar7;
  int *piVar8;
  int *piVar9;
  char *pcVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  bool bVar13;
  
  uVar11 = (undefined2)((ulong)param_6 >> 0x10);
  piVar8 = (int *)param_6;
  iVar3 = piVar8[6];
  if ((param_1 & 1) != 0) {
    piVar8[6] = 0;
  }
  uVar4 = *(undefined4 *)param_5;
  iVar5 = piVar8[3] * piVar8[6] + *param_6;
  iVar7 = piVar8[1];
  uVar12 = (undefined2)((ulong)param_5 >> 0x10);
  piVar9 = (int *)param_5;
  do {
    *param_5 = iVar5;
    piVar9[1] = iVar7;
    if ((uint)piVar8[4] <= (uint)piVar8[6]) {
      *param_5 = (int)uVar4;
      piVar9[1] = (int)((ulong)uVar4 >> 0x10);
      piVar8[6] = iVar3;
      return 3;
    }
    pcVar6 = (char *)(param_3 + *param_5);
    bVar13 = pcVar6 == (char *)0x0;
    pcVar10 = (char *)param_4;
    iVar7 = param_2;
    do {
      iVar5 = iVar7;
      iVar7 = iVar5;
      if (iVar5 == 0) goto LAB_01cc_007f;
      do {
        if (iVar7 == 0) break;
        iVar7 = iVar7 + -1;
        pcVar2 = pcVar10;
        pcVar10 = pcVar10 + 1;
        pcVar1 = pcVar6;
        pcVar6 = pcVar6 + 1;
        bVar13 = *pcVar1 == *pcVar2;
      } while (bVar13);
    } while (bVar13);
    iVar5 = iVar5 - iVar7;
LAB_01cc_007f:
    if (iVar5 == 0) {
      piVar8[6] = piVar8[6] + 1;
      return 2;
    }
    piVar8[6] = piVar8[6] + 1;
    iVar5 = piVar8[3] + *param_5;
    iVar7 = piVar9[1];
  } while( true );
}


