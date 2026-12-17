// ---- FUN_00da_0002 @ 00da:0002

int FUN_00da_0002(byte *param_1,undefined4 param_2)

{
  byte *pbVar1;
  undefined4 uVar2;
  byte *pbVar3;
  int iVar4;
  uint uVar5;
  uint uVar6;
  uint uVar7;
  int iVar8;
  int iVar9;
  byte *pbVar10;
  byte *pbVar11;
  byte *pbVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  undefined2 unaff_DS;
  bool bVar15;
  bool bVar16;
  
  uVar13 = (undefined2)((ulong)param_2 >> 0x10);
  iVar8 = (int)param_2;
  *(int *)0x0 = iVar8 + 0x20;
  *(undefined2 *)0x2 = uVar13;
  uVar2 = *(undefined4 *)(iVar8 + 0x12);
  *(undefined2 *)0x4 = (int)uVar2;
  *(undefined2 *)0x6 = (int)((ulong)uVar2 >> 0x10);
  iVar4 = LBUFND_0002(iVar8,uVar13);
  while( true ) {
    *(int *)0x10 = iVar4;
    if (iVar4 != 2) {
      return iVar4;
    }
    uVar5 = *(uint *)(iVar8 + 0x1c) + 0x20;
    uVar7 = *(int *)(iVar8 + 0x1e) + (uint)(0xffdf < *(uint *)(iVar8 + 0x1c));
    iVar4 = (uint)*(byte *)(iVar8 + 0x18) * 0x26;
    uVar14 = (undefined2)((ulong)*(undefined4 *)0x0 >> 0x10);
    iVar9 = (int)*(undefined4 *)0x0;
    uVar6 = *(uint *)(iVar9 + iVar4 + 0xd);
    bVar15 = uVar7 < uVar6;
    bVar16 = false;
    if (uVar7 == uVar6) {
      uVar6 = *(uint *)(iVar9 + iVar4 + 0xb);
      bVar15 = uVar5 < uVar6;
      bVar16 = uVar5 == uVar6;
    }
    if (!bVar15 && !bVar16) break;
    uVar14 = (undefined2)((ulong)*(undefined4 *)0x4 >> 0x10);
    iVar4 = (int)*(undefined4 *)0x4 + *(int *)(iVar8 + 0x1a) * 0x20;
    *(int *)0xc = iVar4;
    *(undefined2 *)0xe = uVar14;
    if ((*(byte *)(iVar4 + 0x1a) & 1) == 0) {
      uVar14 = (undefined2)((ulong)param_1 >> 0x10);
      pbVar10 = (byte *)param_1;
      pbVar11 = pbVar10;
      UTARI2_0002(*(int *)(pbVar10 + 6) * *(int *)(pbVar10 + 8),(int)*(undefined4 *)param_1,
                  (int)((ulong)*(undefined4 *)param_1 >> 0x10));
      *(undefined2 *)0x8 = pbVar11;
      *(undefined2 *)0xa = uVar14;
      pbVar3 = (byte *)*(undefined4 *)0xc;
      pbVar12 = (byte *)pbVar3;
      for (uVar6 = (uint)*pbVar3; pbVar12 = pbVar12 + 1, uVar6 != 0; uVar6 = uVar6 - 1) {
        pbVar1 = pbVar11;
        pbVar11 = pbVar11 + 1;
        *pbVar1 = *pbVar12;
      }
      *(undefined1 *)((int)*(undefined4 *)0x8 + *(int *)(pbVar10 + 4)) =
           *(undefined1 *)*(undefined4 *)0xc;
      *(int *)(pbVar10 + 8) = *(int *)(pbVar10 + 8) + 1;
    }
    iVar4 = LBUFND_009a(iVar8,uVar13);
  }
  return 2;
}


// ---- LBUUT2_19_JAN_83_00f9 @ 00da:00f9

uint __stdcall16far LBUUT2_19_JAN_83_00f9(undefined2 *param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined2 *puVar3;
  undefined4 uVar4;
  undefined2 uVar5;
  int iVar6;
  uint uVar7;
  int iVar8;
  undefined2 uVar9;
  undefined1 *puVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  
  uVar5 = DAT_00da_0000;
  uVar11 = (undefined2)((ulong)param_1 >> 0x10);
  *param_1 = 0;
  ((undefined2 *)param_1)[1] = 0;
  uVar12 = (undefined2)((ulong)param_2 >> 0x10);
  iVar8 = (int)param_2;
  *(int *)0x12 = iVar8 + 0x20;
  *(undefined2 *)0x14 = uVar12;
  *(undefined2 *)0x1c = 0;
  *(undefined2 *)0x1a = 0;
  while ((uint)*(byte *)(iVar8 + 0x19) != *(uint *)0x1a) {
    *(int *)0x1c = *(int *)0x1c + *(int *)((int)*(undefined4 *)0x12 + *(uint *)0x1a * 0x26 + 9);
    *(int *)0x1a = *(int *)0x1a + 1;
  }
  iVar6 = *(int *)0x1c * 0x10 + 0xe;
  *(int *)0x1e = iVar6;
  uVar7 = SYSL_0087(0,iVar6,0,0x16,uVar5);
  *(uint *)0x22 = uVar7;
  if (uVar7 < 0x8000) {
    puVar2 = (undefined1 *)*(undefined4 *)0x16;
    puVar10 = (undefined1 *)puVar2;
    for (iVar6 = *(int *)0x1e; iVar6 != 0; iVar6 = iVar6 + -1) {
      puVar1 = puVar10;
      puVar10 = puVar10 + 1;
      *puVar1 = 0;
    }
    uVar13 = (undefined2)((ulong)*(undefined4 *)0x16 >> 0x10);
    uVar9 = (undefined2)*(undefined4 *)0x16;
    UTARI2_0002(0xe,uVar9,uVar13);
    puVar3 = (undefined2 *)*(undefined4 *)0x16;
    *puVar3 = uVar9;
    ((undefined2 *)puVar3)[1] = uVar13;
    *(undefined2 *)((int)*(undefined4 *)0x16 + 4) = 0xf;
    *(undefined2 *)((int)*(undefined4 *)0x16 + 6) = 0x10;
    *(undefined2 *)((int)*(undefined4 *)0x16 + 8) = 0;
    *(undefined2 *)((int)*(undefined4 *)0x16 + 10) = *(undefined2 *)0x1c;
    *(undefined2 *)((int)*(undefined4 *)0x16 + 0xc) = 0;
    *(undefined1 *)(iVar8 + 0x18) = 0;
    while (*(char *)(iVar8 + 0x18) != *(char *)(iVar8 + 0x19)) {
      uVar7 = FUN_00da_0002((int)*(undefined4 *)0x16,(int)((ulong)*(undefined4 *)0x16 >> 0x10),iVar8
                            ,uVar12);
      *(uint *)0x22 = uVar7;
      if (0x7fff < uVar7) {
        uVar11 = SYSL_0090((int)*(undefined4 *)0x16,(int)((ulong)*(undefined4 *)0x16 >> 0x10));
        *(undefined2 *)0x20 = uVar11;
        return *(uint *)0x22;
      }
      *(char *)(iVar8 + 0x18) = *(char *)(iVar8 + 0x18) + '\x01';
    }
    uVar4 = *(undefined4 *)0x16;
    *param_1 = (int)uVar4;
    ((undefined2 *)param_1)[1] = (int)((ulong)uVar4 >> 0x10);
    uVar7 = 2;
  }
  return uVar7;
}


