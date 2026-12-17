// ---- DEPG04_01_JUN_84_0002 @ 01a8:0002

uint __stdcall16far DEPG04_01_JUN_84_0002(undefined2 param_1,undefined2 param_2,undefined4 param_3)

{
  char *pcVar1;
  char *pcVar2;
  uint uVar3;
  undefined4 uVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  char *pcVar9;
  char *pcVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined2 unaff_SS;
  bool bVar13;
  uint local_12;
  
  uVar11 = (undefined2)((ulong)param_3 >> 0x10);
  uVar4 = *(undefined4 *)((int)param_3 + 0x9c);
  uVar12 = (undefined2)((ulong)uVar4 >> 0x10);
  iVar6 = (int)uVar4;
  local_12 = 0;
  do {
    uVar3 = *(uint *)((int)param_3 + 0xa4);
    bVar13 = uVar3 == local_12;
    if (uVar3 <= local_12) {
      return local_12 & 0xff00;
    }
    iVar5 = local_12 * 0x10;
    pcVar9 = (char *)(iVar6 + iVar5 + 8);
    pcVar10 = (char *)&param_1;
    iVar7 = 4;
    do {
      iVar8 = iVar7;
      iVar7 = iVar8;
      if (iVar8 == 0) goto LAB_01a8_005d;
      do {
        if (iVar7 == 0) break;
        iVar7 = iVar7 + -1;
        pcVar2 = pcVar10;
        pcVar10 = pcVar10 + 1;
        pcVar1 = pcVar9;
        pcVar9 = pcVar9 + 1;
        bVar13 = *pcVar1 == *pcVar2;
      } while (bVar13);
    } while (bVar13);
    iVar8 = iVar8 - iVar7;
LAB_01a8_005d:
    if (iVar8 == 0) {
LAB_01a8_0089:
      return CONCAT11((char)((uint)iVar5 >> 8),0xff);
    }
    pcVar9 = (char *)(iVar6 + iVar5);
    pcVar10 = (char *)&param_1;
    bVar13 = false;
    iVar7 = 4;
    do {
      iVar8 = iVar7;
      iVar7 = iVar8;
      if (iVar8 == 0) goto LAB_01a8_0082;
      do {
        if (iVar7 == 0) break;
        iVar7 = iVar7 + -1;
        pcVar2 = pcVar10;
        pcVar10 = pcVar10 + 1;
        pcVar1 = pcVar9;
        pcVar9 = pcVar9 + 1;
        bVar13 = *pcVar1 == *pcVar2;
      } while (bVar13);
    } while (bVar13);
    iVar8 = iVar8 - iVar7;
LAB_01a8_0082:
    if (iVar8 == 0) goto LAB_01a8_0089;
    local_12 = local_12 + 1;
  } while( true );
}


