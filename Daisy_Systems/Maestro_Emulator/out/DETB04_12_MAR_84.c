// ---- DETB04_12_MAR_84_0002 @ 01b6:0002

undefined2 __stdcall16far DETB04_12_MAR_84_0002(char *param_1,int *param_2,undefined4 *param_3)

{
  char *pcVar1;
  char *pcVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  int *piVar6;
  undefined4 *puVar7;
  char *pcVar8;
  char *pcVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  bool bVar12;
  
  uVar3 = *param_3;
  uVar10 = (undefined2)((ulong)param_2 >> 0x10);
  piVar6 = (int *)param_2;
  *param_2 = (int)uVar3;
  piVar6[1] = (int)((ulong)uVar3 >> 0x10);
  uVar11 = (undefined2)((ulong)param_3 >> 0x10);
  puVar7 = (undefined4 *)param_3;
  *(undefined2 *)(puVar7 + 3) = 0;
  do {
    bVar12 = *(uint *)(puVar7 + 3) == *(uint *)(puVar7 + 2);
    if (*(uint *)(puVar7 + 2) <= *(uint *)(puVar7 + 3)) {
      *(undefined2 *)(puVar7 + 3) = *(undefined2 *)(puVar7 + 2);
      uVar10 = DETB12_12_JUL_83_0002(piVar6,uVar10,puVar7,uVar11);
      return uVar10;
    }
    pcVar9 = (char *)*(char **)param_2;
    pcVar8 = (char *)param_1;
    iVar4 = *(int *)(puVar7 + 1);
    do {
      iVar5 = iVar4;
      iVar4 = iVar5;
      if (iVar5 == 0) goto LAB_01b6_0053;
      do {
        if (iVar4 == 0) break;
        iVar4 = iVar4 + -1;
        pcVar2 = pcVar9;
        pcVar9 = pcVar9 + 1;
        pcVar1 = pcVar8;
        pcVar8 = pcVar8 + 1;
        bVar12 = *pcVar1 == *pcVar2;
      } while (bVar12);
    } while (bVar12);
    iVar5 = iVar5 - iVar4;
LAB_01b6_0053:
    if (iVar5 == 0) {
      *(int *)(puVar7 + 3) = *(int *)(puVar7 + 3) + 1;
      return 2;
    }
    *(int *)(puVar7 + 3) = *(int *)(puVar7 + 3) + 1;
    iVar4 = piVar6[1];
    *param_2 = *(int *)((int)puVar7 + 6) + *param_2;
    piVar6[1] = iVar4;
  } while( true );
}


// ---- DETB04_12_MAR_84_00a6 @ 01b6:00a6

undefined2 __stdcall16far
DETB04_12_MAR_84_00a6(uint param_1,char *param_2,int *param_3,undefined4 *param_4)

{
  int *piVar1;
  char *pcVar2;
  char *pcVar3;
  undefined4 uVar4;
  int iVar5;
  int iVar6;
  int *piVar7;
  undefined4 *puVar8;
  char *pcVar9;
  char *pcVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  bool bVar13;
  
  uVar4 = *param_4;
  uVar11 = (undefined2)((ulong)param_3 >> 0x10);
  piVar7 = (int *)param_3;
  *param_3 = (int)uVar4;
  piVar7[1] = (int)((ulong)uVar4 >> 0x10);
  uVar12 = (undefined2)((ulong)param_4 >> 0x10);
  puVar8 = (undefined4 *)param_4;
  *(undefined2 *)(puVar8 + 3) = 0;
  do {
    if (param_1 <= *(uint *)(puVar8 + 3)) {
      *(undefined2 *)(puVar8 + 3) = *(undefined2 *)(puVar8 + 2);
      uVar11 = DETB12_12_JUL_83_0002(piVar7,uVar11,puVar8,uVar12);
      return uVar11;
    }
    piVar1 = (int *)(puVar8 + 3);
    *piVar1 = *piVar1 + 1;
    bVar13 = *piVar1 == 0;
    pcVar10 = (char *)*(char **)param_3;
    pcVar9 = (char *)param_2;
    iVar5 = *(int *)(puVar8 + 1);
    do {
      iVar6 = iVar5;
      iVar5 = iVar6;
      if (iVar6 == 0) goto LAB_01b6_00fa;
      do {
        if (iVar5 == 0) break;
        iVar5 = iVar5 + -1;
        pcVar3 = pcVar10;
        pcVar10 = pcVar10 + 1;
        pcVar2 = pcVar9;
        pcVar9 = pcVar9 + 1;
        bVar13 = *pcVar2 == *pcVar3;
      } while (bVar13);
    } while (bVar13);
    iVar6 = iVar6 - iVar5;
LAB_01b6_00fa:
    if (iVar6 == 0) {
      return 2;
    }
    iVar5 = piVar7[1];
    *param_3 = *(int *)((int)puVar8 + 6) + *param_3;
    piVar7[1] = iVar5;
  } while( true );
}


