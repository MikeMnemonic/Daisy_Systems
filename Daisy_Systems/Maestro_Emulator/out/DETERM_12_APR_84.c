// ---- FUN_008f_0002 @ 008f:0002

int FUN_008f_0002(undefined4 param_1)

{
  undefined4 uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 unaff_DS;
  
  uVar1 = *(undefined4 *)((int)param_1 + 2);
  uVar3 = (undefined2)((ulong)uVar1 >> 0x10);
  iVar2 = (int)uVar1;
  *(int *)0x0 = iVar2;
  *(undefined2 *)0x2 = uVar3;
  if (*(int *)(iVar2 + 0x4a) != 0) {
    *(undefined2 *)0x4 = 8;
    *(undefined2 *)0x6 = unaff_DS;
    iVar2 = SYSL_0009(*(undefined2 *)((int)*(undefined4 *)0x0 + 0x4a),1,0x20,0,4,unaff_DS);
    *(int *)0x24 = iVar2;
    if (iVar2 < 0) {
      return iVar2;
    }
    uVar3 = (undefined2)((ulong)*(undefined4 *)0x0 >> 0x10);
    iVar2 = (int)*(undefined4 *)0x0;
    *(undefined1 *)0x22 = *(undefined1 *)(iVar2 + 0x58);
    *(undefined1 *)0x23 = *(undefined1 *)(iVar2 + 0x59);
    iVar2 = SYSL_0012(8,unaff_DS,*(undefined2 *)(iVar2 + 0x52));
    *(int *)0x24 = iVar2;
    if ((iVar2 < 0) || (0x7fff < *(uint *)0x20)) {
      return -0x197;
    }
  }
  return 2;
}


// ---- FUN_008f_0086 @ 008f:0086

undefined2 FUN_008f_0086(undefined4 param_1)

{
  undefined4 uVar1;
  uint uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 unaff_DS;
  
  uVar1 = *(undefined4 *)((int)param_1 + 2);
  uVar4 = (undefined2)((ulong)uVar1 >> 0x10);
  iVar3 = (int)uVar1;
  *(int *)0x26 = iVar3;
  *(undefined2 *)0x28 = uVar4;
  iVar3 = SYSL_007e(*(undefined2 *)(iVar3 + 0x50));
  *(int *)0x2a = iVar3;
  if (-1 < iVar3) {
    uVar4 = (undefined2)((ulong)*(undefined4 *)0x26 >> 0x10);
    iVar3 = (int)*(undefined4 *)0x26;
    *(undefined2 *)(iVar3 + 0x50) = 0;
    iVar3 = SYSL_007e(*(undefined2 *)(iVar3 + 0x4e));
    *(int *)0x2a = iVar3;
    if (-1 < iVar3) {
      uVar4 = (undefined2)((ulong)*(undefined4 *)0x26 >> 0x10);
      iVar3 = (int)*(undefined4 *)0x26;
      *(undefined2 *)(iVar3 + 0x4e) = 0;
      uVar2 = SYSL_007e(*(undefined2 *)(iVar3 + 0x4a));
      *(uint *)0x2a = uVar2;
      if (uVar2 < 0x8000) {
        *(undefined2 *)((int)*(undefined4 *)0x26 + 0x4a) = 0;
        return 2;
      }
    }
  }
  return 0xfe74;
}


// ---- FUN_008f_00f5 @ 008f:00f5

undefined2 FUN_008f_00f5(undefined4 param_1)

{
  undefined4 uVar1;
  undefined4 *puVar2;
  undefined2 *puVar3;
  uint uVar4;
  int iVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 unaff_DS;
  bool bVar9;
  
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  uVar1 = *(undefined4 *)(iVar5 + 0x1a);
  *(undefined2 *)0x2c = (int)uVar1;
  *(undefined2 *)0x2e = (int)((ulong)uVar1 >> 0x10);
  uVar1 = *(undefined4 *)(iVar5 + 2);
  *(undefined2 *)0x30 = (int)uVar1;
  *(undefined2 *)0x32 = (int)((ulong)uVar1 >> 0x10);
  bVar9 = *(int *)0x2e == 0 && *(int *)0x2c == 0;
  if ((*(int *)0x2e != 0 || *(int *)0x2c != 0) &&
     (bVar9 = *(int *)0x32 == 0 && *(int *)0x30 == 0, *(int *)0x32 != 0 || *(int *)0x30 != 0)) {
    DETRAN_14_MAY_84_0117(iVar5,uVar7);
    bVar9 = (int)((ulong)*(undefined4 *)*(undefined4 *)0x2c >> 0x10) == 0 &&
            (int)*(undefined4 *)*(undefined4 *)0x2c == 0;
  }
  if (!bVar9) {
    puVar2 = (undefined4 *)*(undefined4 *)0x2c;
    uVar8 = (undefined2)((ulong)puVar2 >> 0x10);
    if (*(int *)((int)(undefined4 *)puVar2 + 6) != 0 || *(int *)((undefined4 *)puVar2 + 1) != 0) {
      uVar8 = (undefined2)((ulong)*(undefined4 *)0x2c >> 0x10);
      iVar6 = (int)*(undefined4 *)0x2c;
      uVar4 = FILEL_002d(*(undefined2 *)(iVar6 + 4),*(undefined2 *)(iVar6 + 6),(int)*puVar2,
                         (int)((ulong)*puVar2 >> 0x10));
      *(uint *)0x36 = uVar4;
      if (0x7fff < uVar4) {
        DEHK07_31_OCT_83_0002(0xfe28,iVar5,uVar7);
      }
      uVar8 = (undefined2)((ulong)*(undefined4 *)0x2c >> 0x10);
      iVar6 = (int)*(undefined4 *)0x2c;
      *(undefined2 *)(iVar6 + 4) = 0;
      *(undefined2 *)(iVar6 + 6) = 0;
    }
    uVar8 = (undefined2)((ulong)*(undefined4 *)0x30 >> 0x10);
    iVar6 = (int)*(undefined4 *)0x30;
    if (*(int *)(iVar6 + 0x9c) != 0 || *(int *)(iVar6 + 0x9a) != 0) {
      *(undefined2 *)0x34 = 1;
      uVar8 = (undefined2)((ulong)*(undefined4 *)0x30 >> 0x10);
      iVar6 = (int)*(undefined4 *)0x30;
      uVar4 = FILEL_0048(0x34,unaff_DS,0x60,unaff_DS,iVar6 + 0x9e,uVar8,
                         *(undefined2 *)(iVar6 + 0x9a),*(undefined2 *)(iVar6 + 0x9c),
                         (int)*(undefined4 *)*(undefined4 *)0x2c,
                         (int)((ulong)*(undefined4 *)*(undefined4 *)0x2c >> 0x10));
      *(uint *)0x36 = uVar4;
      if (0x7fff < uVar4) {
        DEHK07_31_OCT_83_0002(0xfe20,iVar5,uVar7);
      }
      uVar8 = (undefined2)((ulong)*(undefined4 *)0x30 >> 0x10);
      iVar6 = (int)*(undefined4 *)0x30;
      uVar4 = FILEL_002d(*(undefined2 *)(iVar6 + 0x9a),*(undefined2 *)(iVar6 + 0x9c),
                         (int)*(undefined4 *)*(undefined4 *)0x2c,
                         (int)((ulong)*(undefined4 *)*(undefined4 *)0x2c >> 0x10));
      *(uint *)0x36 = uVar4;
      if (0x7fff < uVar4) {
        DEHK07_31_OCT_83_0002(0xfe1f,iVar5,uVar7);
      }
      uVar8 = (undefined2)((ulong)*(undefined4 *)0x30 >> 0x10);
      iVar6 = (int)*(undefined4 *)0x30;
      *(undefined2 *)(iVar6 + 0x9a) = 0;
      *(undefined2 *)(iVar6 + 0x9c) = 0;
    }
    uVar8 = (undefined2)((ulong)*(undefined4 *)0x30 >> 0x10);
    iVar6 = (int)*(undefined4 *)0x30;
    if (*(int *)(iVar6 + 0x90) != 0 || *(int *)(iVar6 + 0x8e) != 0) {
      uVar8 = (undefined2)((ulong)*(undefined4 *)0x30 >> 0x10);
      iVar6 = (int)*(undefined4 *)0x30;
      uVar4 = FILEL_002d(*(undefined2 *)(iVar6 + 0x8e),*(undefined2 *)(iVar6 + 0x90),
                         (int)*(undefined4 *)*(undefined4 *)0x2c,
                         (int)((ulong)*(undefined4 *)*(undefined4 *)0x2c >> 0x10));
      *(uint *)0x36 = uVar4;
      if (0x7fff < uVar4) {
        DEHK07_31_OCT_83_0002(0xfe2f,iVar5,uVar7);
      }
      uVar8 = (undefined2)((ulong)*(undefined4 *)0x30 >> 0x10);
      iVar6 = (int)*(undefined4 *)0x30;
      *(undefined2 *)(iVar6 + 0x8e) = 0;
      *(undefined2 *)(iVar6 + 0x90) = 0;
    }
    uVar4 = FILEL_0009((int)*(undefined4 *)*(undefined4 *)0x2c,
                       (int)((ulong)*(undefined4 *)*(undefined4 *)0x2c >> 0x10));
    *(uint *)0x36 = uVar4;
    if (0x7fff < uVar4) {
      DEHK07_31_OCT_83_0002(0xfec3,iVar5,uVar7);
    }
    puVar3 = (undefined2 *)*(undefined4 *)0x2c;
    *puVar3 = 0;
    ((undefined2 *)puVar3)[1] = 0;
  }
  return 2;
}


// ---- FUN_008f_02bb @ 008f:02bb

undefined2 FUN_008f_02bb(undefined4 param_1)

{
  undefined4 uVar1;
  undefined4 *puVar2;
  int iVar3;
  undefined2 uVar4;
  int iVar5;
  undefined2 uVar6;
  int iVar7;
  undefined2 uVar8;
  undefined2 unaff_DS;
  bool bVar9;
  bool bVar10;
  bool bVar11;
  
  *(undefined2 *)0x44 = 2;
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  iVar7 = (int)((ulong)*(undefined4 *)(iVar5 + 0x1a) >> 0x10);
  iVar3 = (int)*(undefined4 *)(iVar5 + 0x1a);
  *(int *)0x38 = iVar3;
  *(int *)0x3a = iVar7;
  if (iVar7 != 0 || iVar3 != 0) {
    uVar4 = SYSL_0090(iVar3,iVar7);
    *(undefined2 *)0x44 = uVar4;
  }
  *(undefined2 *)(iVar5 + 0x1a) = 0;
  *(undefined2 *)(iVar5 + 0x1c) = 0;
  iVar3 = *(int *)0x44;
  if (iVar3 < 0) {
LAB_008f_0356:
    if (-1 < iVar3) {
      iVar7 = (int)((ulong)*(undefined4 *)(iVar5 + 0x2e) >> 0x10);
      iVar3 = (int)*(undefined4 *)(iVar5 + 0x2e);
      if (iVar7 != 0 || iVar3 != 0) {
        uVar4 = SYSL_0090(iVar3,iVar7);
        *(undefined2 *)0x44 = uVar4;
      }
      *(undefined2 *)(iVar5 + 0x2e) = 0;
      *(undefined2 *)(iVar5 + 0x30) = 0;
      iVar3 = *(int *)0x44;
      goto LAB_008f_0384;
    }
LAB_008f_03b2:
    if (-1 < iVar3) {
      iVar7 = (int)((ulong)*(undefined4 *)(iVar5 + 0x4c) >> 0x10);
      iVar3 = (int)*(undefined4 *)(iVar5 + 0x4c);
      if (iVar7 != 0 || iVar3 != 0) {
        uVar4 = SYSL_0090(iVar3,iVar7);
        *(undefined2 *)0x44 = uVar4;
      }
      *(undefined2 *)(iVar5 + 0x4c) = 0;
      *(undefined2 *)(iVar5 + 0x4e) = 0;
      iVar3 = *(int *)0x44;
      goto LAB_008f_03e0;
    }
LAB_008f_040e:
    if (-1 < iVar3) {
      iVar7 = (int)((ulong)*(undefined4 *)(iVar5 + 0x56) >> 0x10);
      iVar3 = (int)*(undefined4 *)(iVar5 + 0x56);
      if (iVar7 != 0 || iVar3 != 0) {
        uVar4 = SYSL_0090(iVar3,iVar7);
        *(undefined2 *)0x44 = uVar4;
      }
      *(undefined2 *)(iVar5 + 0x56) = 0;
      *(undefined2 *)(iVar5 + 0x58) = 0;
      iVar3 = *(int *)0x44;
      goto LAB_008f_043c;
    }
  }
  else {
    iVar7 = (int)((ulong)*(undefined4 *)(iVar5 + 0x114) >> 0x10);
    iVar3 = (int)*(undefined4 *)(iVar5 + 0x114);
    if (iVar7 != 0 || iVar3 != 0) {
      uVar4 = SYSL_0090(iVar3,iVar7);
      *(undefined2 *)0x44 = uVar4;
    }
    *(undefined2 *)(iVar5 + 0x114) = 0;
    *(undefined2 *)(iVar5 + 0x116) = 0;
    iVar3 = *(int *)0x44;
    if (-1 < iVar3) {
      iVar7 = (int)((ulong)*(undefined4 *)(iVar5 + 0x24) >> 0x10);
      iVar3 = (int)*(undefined4 *)(iVar5 + 0x24);
      if (iVar7 != 0 || iVar3 != 0) {
        uVar4 = SYSL_0090(iVar3,iVar7);
        *(undefined2 *)0x44 = uVar4;
      }
      *(undefined2 *)(iVar5 + 0x24) = 0;
      *(undefined2 *)(iVar5 + 0x26) = 0;
      iVar3 = *(int *)0x44;
      goto LAB_008f_0356;
    }
LAB_008f_0384:
    if (-1 < iVar3) {
      iVar7 = (int)((ulong)*(undefined4 *)(iVar5 + 0x38) >> 0x10);
      iVar3 = (int)*(undefined4 *)(iVar5 + 0x38);
      if (iVar7 != 0 || iVar3 != 0) {
        uVar4 = SYSL_0090(iVar3,iVar7);
        *(undefined2 *)0x44 = uVar4;
      }
      *(undefined2 *)(iVar5 + 0x38) = 0;
      *(undefined2 *)(iVar5 + 0x3a) = 0;
      iVar3 = *(int *)0x44;
      goto LAB_008f_03b2;
    }
LAB_008f_03e0:
    if (-1 < iVar3) {
      iVar7 = (int)((ulong)*(undefined4 *)(iVar5 + 0x42) >> 0x10);
      iVar3 = (int)*(undefined4 *)(iVar5 + 0x42);
      if (iVar7 != 0 || iVar3 != 0) {
        uVar4 = SYSL_0090(iVar3,iVar7);
        *(undefined2 *)0x44 = uVar4;
      }
      *(undefined2 *)(iVar5 + 0x42) = 0;
      *(undefined2 *)(iVar5 + 0x44) = 0;
      iVar3 = *(int *)0x44;
      goto LAB_008f_040e;
    }
LAB_008f_043c:
    if (iVar3 < 0) goto LAB_008f_049e;
    iVar7 = (int)((ulong)*(undefined4 *)(iVar5 + 0x9c) >> 0x10);
    iVar3 = (int)*(undefined4 *)(iVar5 + 0x9c);
    if (iVar7 != 0 || iVar3 != 0) {
      uVar4 = SYSL_0090(iVar3,iVar7);
      *(undefined2 *)0x44 = uVar4;
    }
    *(undefined2 *)(iVar5 + 0x9c) = 0;
    *(undefined2 *)(iVar5 + 0x9e) = 0;
    iVar3 = *(int *)0x44;
  }
  bVar11 = SBORROW2(iVar3,-1);
  bVar10 = iVar3 + 1 < 0;
  bVar9 = iVar3 == -1;
  if (iVar3 < 0) goto LAB_008f_04d4;
  iVar7 = (int)((ulong)*(undefined4 *)(iVar5 + 0xb0) >> 0x10);
  iVar3 = (int)*(undefined4 *)(iVar5 + 0xb0);
  if (iVar7 != 0 || iVar3 != 0) {
    uVar4 = SYSL_0090(iVar3,iVar7);
    *(undefined2 *)0x44 = uVar4;
  }
  *(undefined2 *)(iVar5 + 0xb0) = 0;
  *(undefined2 *)(iVar5 + 0xb2) = 0;
  iVar3 = *(int *)0x44;
LAB_008f_049e:
  bVar11 = SBORROW2(iVar3,-1);
  bVar10 = iVar3 + 1 < 0;
  bVar9 = iVar3 == -1;
  if (iVar3 < 0) goto LAB_008f_04d4;
  uVar1 = *(undefined4 *)(iVar5 + 0xed);
  *(undefined2 *)0x40 = (int)uVar1;
  *(undefined2 *)0x42 = (int)((ulong)uVar1 >> 0x10);
  while (puVar2 = (undefined4 *)*(undefined4 *)0x40,
        (int)((ulong)puVar2 >> 0x10) != 0 || (undefined4 *)puVar2 != (undefined4 *)0x0) {
    uVar1 = *puVar2;
    *(undefined2 *)0x3c = (int)uVar1;
    *(undefined2 *)0x3e = (int)((ulong)uVar1 >> 0x10);
    iVar3 = SYSL_0090((int)*(undefined4 *)0x40,(int)((ulong)*(undefined4 *)0x40 >> 0x10));
    bVar11 = SBORROW2(iVar3,-1);
    bVar10 = iVar3 + 1 < 0;
    bVar9 = iVar3 == -1;
LAB_008f_04d4:
    if (bVar9 || bVar11 != bVar10) goto LAB_008f_0530;
    uVar8 = (undefined2)((ulong)*(undefined4 *)0x3c >> 0x10);
    uVar4 = (undefined2)*(undefined4 *)0x3c;
    *(undefined2 *)0x40 = uVar4;
    *(undefined2 *)0x42 = uVar8;
    *(undefined2 *)(iVar5 + 0xed) = uVar4;
    *(undefined2 *)(iVar5 + 0xef) = uVar8;
  }
  *(undefined2 *)(iVar5 + 0xed) = 0;
  *(undefined2 *)(iVar5 + 0xef) = 0;
  iVar7 = (int)((ulong)*(undefined4 *)(iVar5 + 0xf1) >> 0x10);
  iVar3 = (int)*(undefined4 *)(iVar5 + 0xf1);
  if (iVar7 != 0 || iVar3 != 0) {
    uVar4 = SYSL_0090(iVar3,iVar7);
    *(undefined2 *)0x44 = uVar4;
  }
  *(undefined2 *)(iVar5 + 0xf1) = 0;
  *(undefined2 *)(iVar5 + 0xf3) = 0;
  iVar3 = *(int *)0x44;
  bVar11 = SBORROW2(iVar3,-1);
  bVar10 = iVar3 + 1 < 0;
  bVar9 = iVar3 == -1;
LAB_008f_0530:
  if (!bVar9 && bVar11 == bVar10) {
    iVar7 = (int)((ulong)*(undefined4 *)(iVar5 + 0xf5) >> 0x10);
    iVar3 = (int)*(undefined4 *)(iVar5 + 0xf5);
    if (iVar7 != 0 || iVar3 != 0) {
      uVar4 = SYSL_0090(iVar3,iVar7);
      *(undefined2 *)0x44 = uVar4;
    }
    *(undefined2 *)(iVar5 + 0xf5) = 0;
    *(undefined2 *)(iVar5 + 0xf7) = 0;
    iVar3 = *(int *)0x44;
    bVar11 = SBORROW2(iVar3,-1);
    bVar10 = iVar3 + 1 < 0;
    bVar9 = iVar3 == -1;
  }
  if (!bVar9 && bVar11 == bVar10) {
    iVar7 = (int)((ulong)*(undefined4 *)(iVar5 + 0xf9) >> 0x10);
    iVar3 = (int)*(undefined4 *)(iVar5 + 0xf9);
    if (iVar7 != 0 || iVar3 != 0) {
      uVar4 = SYSL_0090(iVar3,iVar7);
      *(undefined2 *)0x44 = uVar4;
    }
    *(undefined2 *)(iVar5 + 0xf9) = 0;
    *(undefined2 *)(iVar5 + 0xfb) = 0;
    if (-1 < *(int *)0x44) {
      iVar7 = (int)((ulong)*(undefined4 *)(iVar5 + 0x126) >> 0x10);
      iVar3 = (int)*(undefined4 *)(iVar5 + 0x126);
      if (iVar7 != 0 || iVar3 != 0) {
        uVar4 = SYSL_0090(iVar3,iVar7);
        *(undefined2 *)0x44 = uVar4;
        *(undefined2 *)(iVar5 + 0x126) = 0;
        *(undefined2 *)(iVar5 + 0x128) = 0;
      }
      if (*(uint *)0x44 < 0x8000) {
        return 2;
      }
    }
  }
  return 0xfeca;
}


// ---- FUN_008f_05d1 @ 008f:05d1

int FUN_008f_05d1(undefined4 param_1)

{
  undefined4 uVar1;
  int *piVar2;
  undefined2 *puVar3;
  undefined4 uVar4;
  int iVar5;
  uint uVar6;
  int iVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  int iVar10;
  undefined2 unaff_DS;
  
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  iVar7 = (int)param_1;
  uVar1 = *(undefined4 *)(iVar7 + 2);
  *(undefined2 *)0x46 = (int)uVar1;
  *(undefined2 *)0x48 = (int)((ulong)uVar1 >> 0x10);
  uVar1 = *(undefined4 *)(iVar7 + 0x1a);
  *(undefined2 *)0x4a = (int)uVar1;
  *(undefined2 *)0x4c = (int)((ulong)uVar1 >> 0x10);
  piVar2 = (int *)*(undefined4 *)(iVar7 + 0xe9);
  uVar9 = (undefined2)((ulong)piVar2 >> 0x10);
  *(undefined2 *)0x4e = (int *)piVar2;
  *(undefined2 *)0x50 = uVar9;
  if (((int *)piVar2)[1] != 0 || *piVar2 != 0) {
    iVar5 = DEMENI_20_APR_84_02c3(iVar7,uVar8);
    *(int *)0x52 = iVar5;
    if (iVar5 < 0) {
      return iVar5;
    }
    puVar3 = (undefined2 *)*(undefined4 *)0x4e;
    *puVar3 = 0;
    ((undefined2 *)puVar3)[1] = 0;
  }
  uVar1 = *(undefined4 *)((int)*(undefined4 *)0x46 + 0x66);
  uVar4 = *(undefined4 *)((int)*(undefined4 *)0x46 + 0x6a);
  uVar6 = CMDL_00f3(0,0,0,0,(int)uVar4,(int)((ulong)uVar4 >> 0x10),(int)uVar1,
                    (int)((ulong)uVar1 >> 0x10));
  *(uint *)0x52 = uVar6;
  if (0x7fff < uVar6) {
    return -0x139;
  }
  uVar9 = (undefined2)((ulong)*(undefined4 *)0x46 >> 0x10);
  iVar5 = (int)*(undefined4 *)0x46;
  *(undefined2 *)(iVar5 + 0x66) = 0;
  *(undefined2 *)(iVar5 + 0x68) = 0;
  *(undefined2 *)(iVar5 + 0x6a) = 0;
  *(undefined2 *)(iVar5 + 0x6c) = 0;
  *(undefined2 *)0x52 = 2;
  iVar10 = (int)((ulong)*(undefined4 *)(iVar5 + 0x6e) >> 0x10);
  iVar5 = (int)*(undefined4 *)(iVar5 + 0x6e);
  if (iVar10 != 0 || iVar5 != 0) {
    uVar9 = DBXL_002d(iVar5,iVar10);
    *(undefined2 *)0x52 = uVar9;
  }
  if (0x7fff < *(uint *)0x52) {
    return -0x11f;
  }
  uVar9 = (undefined2)((ulong)*(undefined4 *)0x46 >> 0x10);
  iVar5 = (int)*(undefined4 *)0x46;
  *(undefined2 *)(iVar5 + 0x6e) = 0;
  *(undefined2 *)(iVar5 + 0x70) = 0;
  iVar10 = (int)((ulong)*(undefined4 *)(iVar5 + 0x72) >> 0x10);
  iVar5 = (int)*(undefined4 *)(iVar5 + 0x72);
  if (iVar10 != 0 || iVar5 != 0) {
    uVar9 = LBUUT0_05e8(iVar5,iVar10);
    *(undefined2 *)0x52 = uVar9;
  }
  if (*(uint *)0x52 < 0x8000) {
    uVar9 = (undefined2)((ulong)*(undefined4 *)0x46 >> 0x10);
    iVar5 = (int)*(undefined4 *)0x46;
    *(undefined2 *)(iVar5 + 0x72) = 0;
    *(undefined2 *)(iVar5 + 0x74) = 0;
    iVar10 = (int)((ulong)*(undefined4 *)(iVar5 + 0x7a) >> 0x10);
    iVar5 = (int)*(undefined4 *)(iVar5 + 0x7a);
    if (iVar10 != 0 || iVar5 != 0) {
      uVar9 = SYML_0012(iVar5,iVar10);
      *(undefined2 *)0x52 = uVar9;
    }
    if (-1 < *(int *)0x52) {
      uVar9 = (undefined2)((ulong)*(undefined4 *)0x46 >> 0x10);
      iVar5 = (int)*(undefined4 *)0x46;
      *(undefined2 *)(iVar5 + 0x7a) = 0;
      *(undefined2 *)(iVar5 + 0x7c) = 0;
      iVar10 = (int)((ulong)*(undefined4 *)(iVar5 + 0x76) >> 0x10);
      iVar5 = (int)*(undefined4 *)(iVar5 + 0x76);
      if (iVar10 != 0 || iVar5 != 0) {
        uVar9 = SYML_0012(iVar5,iVar10);
        *(undefined2 *)0x52 = uVar9;
      }
      if (-1 < *(int *)0x52) {
        uVar9 = (undefined2)((ulong)*(undefined4 *)0x46 >> 0x10);
        iVar5 = (int)*(undefined4 *)0x46;
        *(undefined2 *)(iVar5 + 0x76) = 0;
        *(undefined2 *)(iVar5 + 0x78) = 0;
        iVar10 = (int)((ulong)*(undefined4 *)(iVar7 + 0xd8) >> 0x10);
        iVar5 = (int)*(undefined4 *)(iVar7 + 0xd8);
        if (iVar10 != 0 || iVar5 != 0) {
          uVar9 = SYML_0012(iVar5,iVar10);
          *(undefined2 *)0x52 = uVar9;
        }
        if (*(uint *)0x52 < 0x8000) {
          *(undefined2 *)(iVar7 + 0xd8) = 0;
          *(undefined2 *)(iVar7 + 0xda) = 0;
          uVar1 = *(undefined4 *)((int)*(undefined4 *)0x46 + 0x96);
          iVar5 = (int)((ulong)uVar1 >> 0x10);
          iVar7 = (int)uVar1;
          if (iVar5 != 0 || iVar7 != 0) {
            uVar8 = LBUUT0_05e8(iVar7,iVar5);
            *(undefined2 *)0x52 = uVar8;
          }
          if (*(uint *)0x52 < 0x8000) {
            uVar8 = (undefined2)((ulong)*(undefined4 *)0x46 >> 0x10);
            iVar7 = (int)*(undefined4 *)0x46;
            *(undefined2 *)(iVar7 + 0x96) = 0;
            *(undefined2 *)(iVar7 + 0x98) = 0;
            return 2;
          }
          goto LAB_008f_0789;
        }
      }
    }
    iVar7 = -0x172;
  }
  else {
LAB_008f_0789:
    iVar7 = -0x170;
  }
  return iVar7;
}


// ---- DETERM_12_APR_84_07a8 @ 008f:07a8

int __stdcall16far DETERM_12_APR_84_07a8(undefined1 *param_1,undefined4 *param_2)

{
  undefined4 uVar1;
  undefined2 uVar2;
  uint uVar3;
  int iVar4;
  undefined2 uVar5;
  
  uVar2 = DAT_008f_0000;
  uVar5 = (undefined2)((ulong)*param_2 >> 0x10);
  iVar4 = (int)*param_2;
  *(int *)0x54 = iVar4;
  *(undefined2 *)0x56 = uVar5;
  uVar1 = *(undefined4 *)(iVar4 + 2);
  *(undefined2 *)0x58 = (int)uVar1;
  *(undefined2 *)0x5a = (int)((ulong)uVar1 >> 0x10);
  uVar3 = DECNFG_21_JUN_84_0239
                    ((undefined1 *)param_1,(int)((ulong)param_1 >> 0x10),0x49,0x61,uVar2,
                     (int)*(undefined4 *)0x54,(int)((ulong)*(undefined4 *)0x54 >> 0x10));
  *(uint *)0x5e = uVar3;
  if (0x7fff < uVar3) {
    *param_1 = 2;
  }
  uVar1 = *(undefined4 *)0x58;
  iVar4 = (int)((ulong)uVar1 >> 0x10);
  if ((iVar4 != 0 || (int)uVar1 != 0) && (*(int *)((int)uVar1 + 0x5c) != 0)) {
    uVar3 = DEIDSH_17_JAN_84_021e
                      (CONCAT11((char)((ulong)uVar1 >> 8),0xff),(int)*(undefined4 *)0x54,
                       (int)((ulong)*(undefined4 *)0x54 >> 0x10));
    *(uint *)0x5e = uVar3;
    if (0x7fff < uVar3) {
      DEHK07_31_OCT_83_0002
                (uVar3,(int)*(undefined4 *)0x54,(int)((ulong)*(undefined4 *)0x54 >> 0x10));
    }
    uVar3 = DELOAD_03_FEB_85_0333
                      ((int)*(undefined4 *)0x54,(int)((ulong)*(undefined4 *)0x54 >> 0x10));
    *(uint *)0x5e = uVar3;
    if (0x7fff < uVar3) {
      DEHK07_31_OCT_83_0002
                (uVar3,(int)*(undefined4 *)0x54,(int)((ulong)*(undefined4 *)0x54 >> 0x10));
    }
    uVar1 = *(undefined4 *)((int)*(undefined4 *)0x58 + 0x6a);
    uVar5 = GIOL_002d(0x70,uVar2,0x5c,uVar2,1,(int)uVar1,(int)((ulong)uVar1 >> 0x10));
    *(undefined2 *)0x5e = uVar5;
  }
  iVar4 = FUN_008f_0002((int)*(undefined4 *)0x54,(int)((ulong)*(undefined4 *)0x54 >> 0x10));
  *(int *)0x5e = iVar4;
  do {
    if (iVar4 < 0) goto LAB_008f_0896;
    iVar4 = FUN_008f_00f5((int)*(undefined4 *)0x54,(int)((ulong)*(undefined4 *)0x54 >> 0x10));
    *(int *)0x5e = iVar4;
  } while (iVar4 < 0);
  iVar4 = FUN_008f_02bb((int)*(undefined4 *)0x54,(int)((ulong)*(undefined4 *)0x54 >> 0x10));
  *(int *)0x5e = iVar4;
LAB_008f_0896:
  if (-1 < iVar4) {
    iVar4 = FUN_008f_0086((int)*(undefined4 *)0x54,(int)((ulong)*(undefined4 *)0x54 >> 0x10));
    *(int *)0x5e = iVar4;
    if (-1 < iVar4) {
      iVar4 = FUN_008f_05d1((int)*(undefined4 *)0x54,(int)((ulong)*(undefined4 *)0x54 >> 0x10));
      *(int *)0x5e = iVar4;
      if (-1 < iVar4) {
        iVar4 = DECNFG_21_JUN_84_0688
                          ((int)*(undefined4 *)0x54,(int)((ulong)*(undefined4 *)0x54 >> 0x10));
        *(int *)0x5e = iVar4;
        if (-1 < iVar4) {
          uVar1 = *(undefined4 *)((int)*(undefined4 *)0x58 + 0x82);
          uVar3 = GIOL_006c((int)uVar1,(int)((ulong)uVar1 >> 0x10));
          *(uint *)0x5e = uVar3;
          if (uVar3 < 0x8000) {
            uVar3 = SYSL_0090((int)*(undefined4 *)0x54,(int)((ulong)*(undefined4 *)0x54 >> 0x10));
            *(uint *)0x5e = uVar3;
            if (uVar3 < 0x8000) {
              *(undefined2 *)param_2 = 0;
              *(undefined2 *)((int)(undefined4 *)param_2 + 2) = 0;
              iVar4 = *(int *)0x5e;
            }
            else {
              iVar4 = -0x136;
            }
          }
          else {
            iVar4 = -0x139;
          }
        }
      }
    }
  }
  return iVar4;
}


