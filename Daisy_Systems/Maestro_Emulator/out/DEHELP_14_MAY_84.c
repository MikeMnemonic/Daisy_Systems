// ---- DEHELP_14_MAY_84_0002 @ 0041:0002

int __stdcall16far DEHELP_14_MAY_84_0002(undefined4 param_1)

{
  undefined4 uVar1;
  undefined4 uVar2;
  undefined2 uVar3;
  int iVar4;
  uint uVar5;
  undefined2 uVar6;
  int iVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  byte bVar11;
  bool bVar12;
  bool bVar13;
  bool bVar14;
  
  uVar3 = DAT_0041_0000;
  uVar9 = (undefined2)((ulong)param_1 >> 0x10);
  iVar7 = (int)param_1;
  uVar1 = *(undefined4 *)(iVar7 + 2);
  *(undefined2 *)0x0 = (int)uVar1;
  *(undefined2 *)0x2 = (int)((ulong)uVar1 >> 0x10);
  uVar1 = *(undefined4 *)(iVar7 + 0xe9);
  *(undefined2 *)0x4 = (int)uVar1;
  *(undefined2 *)0x6 = (int)((ulong)uVar1 >> 0x10);
  *(undefined2 *)0x24 = 2;
  iVar4 = DECNFG_21_JUN_84_0239(0x27,uVar3,0x42,0x2f,uVar3,iVar7,uVar9);
  *(int *)0x22 = iVar4;
  bVar14 = SBORROW2(iVar4,-1);
  bVar13 = iVar4 + 1 < 0;
  bVar12 = iVar4 == -1;
  if (-1 < iVar4) {
    iVar4 = DESCR1_06_MAR_84_040b(0x12,uVar3,iVar7,uVar9);
    *(int *)0x22 = iVar4;
    bVar14 = SBORROW2(iVar4,-1);
    bVar13 = iVar4 + 1 < 0;
    bVar12 = iVar4 == -1;
    if (-1 < iVar4) {
      iVar4 = DESCR1_06_MAR_84_00e2(8,uVar3,iVar7,uVar9);
      *(int *)0x22 = iVar4;
      bVar14 = SBORROW2(iVar4,-1);
      bVar13 = iVar4 + 1 < 0;
      bVar12 = iVar4 == -1;
      if (iVar4 < 0) goto LAB_0041_00ef;
      uVar5 = MBASRV_17_APR_84_1016
                        (0x26,uVar3,(int)*(undefined4 *)*(undefined4 *)0x4,
                         (int)((ulong)*(undefined4 *)*(undefined4 *)0x4 >> 0x10));
      *(uint *)0x22 = uVar5;
      if (0x7fff < uVar5) {
        *(undefined1 *)0x26 = 0;
      }
      uVar6 = MBASRV_17_APR_84_0f6a
                        (1,(int)*(undefined4 *)*(undefined4 *)0x4,
                         (int)((ulong)*(undefined4 *)*(undefined4 *)0x4 >> 0x10));
      *(undefined2 *)0x22 = uVar6;
      iVar4 = DECNFG_21_JUN_84_00ea(0x4d,uVar3,0x42,0x3e,uVar3,iVar7,uVar9);
      *(int *)0x22 = iVar4;
      bVar14 = SBORROW2(iVar4,-1);
      bVar13 = iVar4 + 1 < 0;
      bVar12 = iVar4 == -1;
    }
  }
  if (!bVar12 && bVar14 == bVar13) {
    *(undefined2 *)0x18 = 0;
    *(undefined2 *)0x1a = 0;
    iVar4 = DESCR2_12_JAN_84_0002(0x18,uVar3,iVar7,uVar9);
    *(int *)0x22 = iVar4;
    bVar14 = SBORROW2(iVar4,-1);
    bVar13 = iVar4 + 1 < 0;
    bVar12 = iVar4 == -1;
  }
LAB_0041_00ef:
  if (!bVar12 && bVar14 == bVar13) {
    if ((*(byte *)*(undefined4 *)0x0 & 1) == 0) {
      uVar6 = 0x2c;
    }
    else {
      uVar6 = 0x29;
    }
    *(undefined2 *)0x1c = uVar6;
    *(undefined2 *)0x1e = uVar3;
    *(undefined2 *)0x20 = 3;
    uVar1 = *(undefined4 *)((int)*(undefined4 *)0x0 + 0x66);
    uVar2 = *(undefined4 *)((int)*(undefined4 *)0x0 + 0x6a);
    uVar5 = HELMAI_12_AUG_84_0790
                      (0xf,0xff,*(undefined2 *)0x20,(int)*(undefined4 *)0x1c,
                       (int)((ulong)*(undefined4 *)0x1c >> 0x10),(int)*(undefined4 *)0x18,
                       (int)((ulong)*(undefined4 *)0x18 >> 0x10),(int)uVar2,
                       (int)((ulong)uVar2 >> 0x10),(int)uVar1,(int)((ulong)uVar1 >> 0x10));
    *(uint *)0x22 = uVar5;
    if (0x7fff < uVar5) {
      *(undefined2 *)0x24 = 0xfd98;
    }
    uVar6 = GIOL_006c((int)*(undefined4 *)0x18,(int)((ulong)*(undefined4 *)0x18 >> 0x10));
    *(undefined2 *)0x22 = uVar6;
    *(undefined2 *)0x18 = 0;
    *(undefined2 *)0x1a = 0;
    uVar5 = DECNFG_21_JUN_84_00ea(0x27,uVar3,0x42,0x4e,uVar3,iVar7,uVar9);
    *(uint *)0x22 = uVar5;
    if (0x7fff < uVar5) {
      *(uint *)0x24 = uVar5;
    }
    uVar5 = DESING_18_JAN_85_0002(iVar7,uVar9);
    *(uint *)0x22 = uVar5;
    bVar11 = 0;
    if (0x7fff < uVar5) {
      *(uint *)0x24 = uVar5;
    }
    uVar6 = MBASRV_17_APR_84_0338
                      ((int)*(undefined4 *)*(undefined4 *)0x4,
                       (int)((ulong)*(undefined4 *)*(undefined4 *)0x4 >> 0x10));
    *(undefined2 *)0x22 = uVar6;
    if ((((uint)bVar11 << 7 | (uint)*(byte *)0x26 << 8) & 0x100) == 0) {
      uVar10 = (undefined2)((ulong)*(undefined4 *)*(undefined4 *)0x4 >> 0x10);
      uVar8 = (undefined2)*(undefined4 *)*(undefined4 *)0x4;
      uVar6 = 1;
    }
    else {
      uVar10 = (undefined2)((ulong)*(undefined4 *)*(undefined4 *)0x4 >> 0x10);
      uVar8 = (undefined2)*(undefined4 *)*(undefined4 *)0x4;
      uVar6 = 2;
    }
    uVar6 = MBASRV_17_APR_84_0f6a(uVar6,uVar8,uVar10);
    *(undefined2 *)0x22 = uVar6;
    iVar4 = DESCR1_06_MAR_84_022b(8,uVar3,iVar7,uVar9);
    *(int *)0x22 = iVar4;
    if (-1 < iVar4) {
      uVar5 = DESING_18_JAN_85_04c0(iVar7,uVar9);
      *(uint *)0x22 = uVar5;
      if (0x7fff < uVar5) {
        *(uint *)0x24 = uVar5;
      }
      iVar4 = DESCR1_06_MAR_84_050b(0x28,uVar3,0x12,uVar3,iVar7,uVar9);
      *(int *)0x22 = iVar4;
      if ((iVar4 < 0) || ((*(byte *)0x28 & 1) == 0)) {
        uVar6 = (undefined2)((ulong)*(undefined4 *)0x0 >> 0x10);
        iVar4 = (int)*(undefined4 *)0x0;
        *(undefined1 *)0x12 = *(undefined1 *)(iVar4 + 0x58);
        *(undefined1 *)0x13 = *(undefined1 *)(iVar4 + 0x59);
        *(undefined2 *)0x14 = 0;
        *(undefined2 *)0x16 = 0;
        uVar9 = DESCR1_06_MAR_84_050b(0x28,uVar3,0x12,uVar3,iVar7,uVar9);
        *(undefined2 *)0x22 = uVar9;
      }
      iVar4 = *(int *)0x24;
    }
  }
  return iVar4;
}


