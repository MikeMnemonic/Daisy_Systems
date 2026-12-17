// ---- DEFI23_31_OCT_83_0002 @ 014e:0002

int __stdcall16far
DEFI23_31_OCT_83_0002
          (undefined2 param_1,undefined2 *param_2,undefined4 *param_3,undefined4 param_4,
          undefined2 param_5,undefined4 param_6,undefined4 param_7)

{
  char *pcVar1;
  undefined4 uVar2;
  undefined2 uVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  char *pcVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 unaff_SS;
  bool bVar12;
  undefined2 local_a;
  int local_8;
  undefined2 uStack_6;
  
  uVar3 = DAT_014e_0000;
  uVar9 = (undefined2)((ulong)param_3 >> 0x10);
  *(undefined2 *)param_3 = 0;
  *(undefined2 *)((int)(undefined4 *)param_3 + 2) = 0;
  uVar10 = (undefined2)((ulong)param_2 >> 0x10);
  *param_2 = 0;
  ((undefined2 *)param_2)[1] = 0;
  uVar11 = (undefined2)((ulong)param_7 >> 0x10);
  iVar7 = (int)param_7;
  uStack_6 = (undefined2)((ulong)*(undefined4 *)(iVar7 + 0x24) >> 0x10);
  local_8 = (int)*(undefined4 *)(iVar7 + 0x24);
  do {
    iVar4 = DEFI22_08_MAY_84_0002
                      (*(undefined2 *)(local_8 + 2),local_8 + *(int *)(local_8 + 6) + 8,uStack_6,
                       param_1,(undefined2 *)param_2,uVar10,(undefined4 *)param_3,uVar9,(int)param_4
                       ,(int)((ulong)param_4 >> 0x10),param_5,(int)param_6,
                       (int)((ulong)param_6 >> 0x10),iVar7,uVar11);
    bVar12 = iVar4 == -1;
    if (iVar4 < 0) {
      return iVar4;
    }
    pcVar8 = (char *)0x0;
    iVar5 = 3;
    do {
      iVar6 = iVar5;
      iVar5 = iVar6;
      if (iVar6 == 0) goto LAB_014e_008d;
      do {
        if (iVar5 == 0) break;
        iVar5 = iVar5 + -1;
        pcVar1 = pcVar8;
        pcVar8 = pcVar8 + 1;
        bVar12 = (char)param_5 == *pcVar1;
      } while (!bVar12);
    } while (!bVar12);
    iVar6 = iVar6 - iVar5;
LAB_014e_008d:
    if (iVar6 == 0) {
      return iVar4;
    }
    local_a = 0;
    uVar2 = *param_3;
    iVar6 = (int)((ulong)uVar2 >> 0x10);
    iVar5 = CONCAT11((char)((ulong)uVar2 >> 8),0xff);
    DEPG01_18_JUL_83_0002(0,iVar5,(int)uVar2,iVar6,&local_a,unaff_SS,iVar7,uVar11);
    if (iVar6 == 0 && iVar5 == 0) {
      return iVar4;
    }
  } while( true );
}


