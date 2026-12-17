// ---- caseD_b @ 007f:0002

void switchD_007f:09cb::caseD_b(undefined4 param_1)

{
  undefined4 uVar1;
  int iVar2;
  uint uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 unaff_DS;
  bool bVar8;
  undefined2 local_4;
  
  bVar8 = *(int *)0x1c == 0 && *(int *)0x1a == 0;
  if (*(int *)0x1c != 0 || *(int *)0x1a != 0) {
    bVar8 = *(int *)0x18 == 0;
  }
  if (!bVar8) {
    local_4 = 0;
    do {
      uVar4 = (undefined2)param_1;
      uVar5 = (undefined2)((ulong)param_1 >> 0x10);
      if (*(int *)0x18 - 1U < local_4) break;
      uVar1 = *(undefined4 *)((int)*(undefined4 *)0x1a + local_4 * 4);
      iVar6 = (int)((ulong)uVar1 >> 0x10);
      iVar2 = (int)uVar1;
      if (iVar6 != 0 || iVar2 != 0) {
        DEDR05_06_JAN_84_0002(0,iVar2,iVar6,0,0,uVar4,uVar5);
        uVar3 = SYSL_0090(iVar2,iVar6);
        if (0x7fff < uVar3) {
          DEHK07_31_OCT_83_0002(0xfeca,uVar4,uVar5);
        }
        uVar7 = (undefined2)((ulong)*(undefined4 *)0x1a >> 0x10);
        iVar2 = (int)*(undefined4 *)0x1a;
        *(undefined2 *)(iVar2 + local_4 * 4) = 0;
        *(undefined2 *)(iVar2 + local_4 * 4 + 2) = 0;
      }
      local_4 = local_4 + 1;
    } while (local_4 != 0);
    uVar3 = SYSL_0090((int)*(undefined4 *)0x1a,(int)((ulong)*(undefined4 *)0x1a >> 0x10));
    if (0x7fff < uVar3) {
      DEHK07_31_OCT_83_0002(0xfeca,uVar4,uVar5);
    }
    *(undefined2 *)0x1a = 0;
    *(undefined2 *)0x1c = 0;
    *(undefined2 *)0x18 = 0;
  }
  return;
}


// ---- FUN_007f_00cc @ 007f:00cc

void FUN_007f_00cc(undefined4 param_1)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined2 *puVar3;
  bool bVar4;
  uint uVar5;
  int iVar6;
  undefined2 uVar7;
  int iVar8;
  undefined1 *puVar9;
  undefined1 *puVar10;
  undefined2 *puVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined1 local_10 [4];
  uint local_c;
  uint local_a;
  undefined2 local_8;
  undefined2 *local_6;
  
  uVar5 = SYSL_0087(0,0x18,0,local_10,unaff_SS);
  uVar7 = (undefined2)param_1;
  uVar12 = (undefined2)((ulong)param_1 >> 0x10);
  if (-1 < (int)uVar5) {
    puVar9 = (undefined1 *)0x0;
    puVar10 = local_10._0_2_;
    for (iVar6 = 0x18; iVar6 != 0; iVar6 = iVar6 + -1) {
      puVar2 = puVar10;
      puVar10 = puVar10 + 1;
      puVar1 = puVar9;
      puVar9 = puVar9 + 1;
      *puVar2 = *puVar1;
    }
    if ((*(int *)0x1c != 0 || *(int *)0x1a != 0) && (*(int *)0x18 != 0)) {
      local_c = 0;
      bVar4 = false;
      while ((local_c < *(uint *)0x18 && (!bVar4))) {
        iVar6 = local_c * 4;
        uVar13 = (undefined2)((ulong)*(undefined4 *)0x1a >> 0x10);
        iVar8 = (int)*(undefined4 *)0x1a;
        if (*(int *)(iVar8 + iVar6 + 2) == 0 && *(int *)(iVar8 + iVar6) == 0) {
          *(undefined2 *)(iVar8 + iVar6) = local_10._0_2_;
          *(undefined2 *)(iVar8 + iVar6 + 2) = local_10._2_2_;
          bVar4 = true;
        }
        local_c = local_c + 1;
      }
      if (bVar4) goto LAB_007f_0232;
      local_a = *(int *)0x18 * 4;
      local_8 = 0;
      uVar5 = SYSL_0087(0,local_a + 4,0xfffb < local_a,&local_6,unaff_SS);
      if (uVar5 < 0x8000) {
        puVar1 = (undefined1 *)*(undefined4 *)0x1a;
        puVar9 = (undefined1 *)puVar1;
        puVar11 = (undefined2 *)local_6;
        for (uVar5 = local_a; uVar5 != 0; uVar5 = uVar5 - 1) {
          puVar3 = puVar11;
          puVar11 = (undefined2 *)((int)puVar11 + 1);
          puVar2 = puVar9;
          puVar9 = puVar9 + 1;
          *(undefined1 *)puVar3 = *puVar2;
        }
        uVar5 = SYSL_0090((int)*(undefined4 *)0x1a,(int)((ulong)*(undefined4 *)0x1a >> 0x10));
        if (0x7fff < uVar5) {
          DEHK07_31_OCT_83_0002(0xfeca,uVar7,uVar12);
        }
        uVar13 = (undefined2)((ulong)local_6 >> 0x10);
        puVar11 = (undefined2 *)local_6;
        *(undefined2 *)0x1a = puVar11;
        *(undefined2 *)0x1c = uVar13;
        iVar6 = *(int *)0x18;
        puVar11[iVar6 * 2] = local_10._0_2_;
        puVar11[iVar6 * 2 + 1] = local_10._2_2_;
        *(int *)0x18 = *(int *)0x18 + 1;
        goto LAB_007f_0232;
      }
      goto LAB_007f_01c7;
    }
    uVar5 = SYSL_0087(0,4,0,&local_6,unaff_SS);
  }
  if (uVar5 < 0x8000) {
    *(undefined2 *)0x18 = 1;
    uVar13 = (undefined2)((ulong)local_6 >> 0x10);
    *(undefined2 *)0x1a = (undefined2 *)local_6;
    *(undefined2 *)0x1c = uVar13;
    *local_6 = local_10._0_2_;
    ((undefined2 *)local_6)[1] = local_10._2_2_;
LAB_007f_0232:
    DEDR06_13_DEC_83_0002(0,local_10._0_2_,local_10._2_2_,0,0,uVar7,uVar12);
    return;
  }
LAB_007f_01c7:
  DEHK07_31_OCT_83_0002(0xfe87,uVar7,uVar12);
  return;
}


// ---- FUN_007f_0251 @ 007f:0251

void FUN_007f_0251(undefined4 param_1)

{
  undefined4 uVar1;
  int iVar2;
  uint uVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 unaff_DS;
  bool bVar6;
  uint local_4;
  
  bVar6 = *(int *)0x1c == 0 && *(int *)0x1a == 0;
  if (*(int *)0x1c != 0 || *(int *)0x1a != 0) {
    bVar6 = *(int *)0x18 == 0;
  }
  if (!bVar6) {
    local_4 = 0;
    do {
      if (*(int *)0x18 - 1U < local_4) {
        return;
      }
      uVar1 = *(undefined4 *)((int)*(undefined4 *)0x1a + local_4 * 4);
      iVar4 = (int)((ulong)uVar1 >> 0x10);
      iVar2 = (int)uVar1;
      if (((iVar4 != 0 || iVar2 != 0) && (*(int *)(iVar2 + 10) == *(int *)0xa)) &&
         (*(int *)(iVar2 + 0xc) == *(int *)0xc)) {
        uVar5 = (undefined2)((ulong)param_1 >> 0x10);
        DEDR05_06_JAN_84_0002(0,iVar2,iVar4,0,0,(int)param_1,uVar5);
        uVar3 = SYSL_0090(iVar2,iVar4);
        if (0x7fff < uVar3) {
          DEHK07_31_OCT_83_0002(0xfeca,(int)param_1,uVar5);
        }
        uVar5 = (undefined2)((ulong)*(undefined4 *)0x1a >> 0x10);
        iVar2 = (int)*(undefined4 *)0x1a;
        *(undefined2 *)(iVar2 + local_4 * 4) = 0;
        *(undefined2 *)(iVar2 + local_4 * 4 + 2) = 0;
        return;
      }
      local_4 = local_4 + 1;
    } while (local_4 != 0);
  }
  return;
}


// ---- DEROUC_11_MAY_84_0306 @ 007f:0306

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int __stdcall16far DEROUC_11_MAY_84_0306(undefined4 *param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  undefined4 *puVar2;
  undefined2 *puVar3;
  undefined2 uVar4;
  uint uVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined1 *puVar9;
  undefined4 *puVar10;
  undefined4 *puVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  
  uVar4 = _caseD_ae;
  uVar12 = (undefined2)((ulong)param_1 >> 0x10);
  puVar10 = (undefined4 *)param_1;
  puVar11 = puVar10;
  for (iVar6 = 0x3e; iVar6 != 0; iVar6 = iVar6 + -1) {
    puVar2 = puVar11;
    puVar11 = (undefined4 *)((int)puVar11 + 1);
    *(undefined1 *)puVar2 = 0;
  }
  iVar6 = SYSL_0087(0,0x170,0,puVar10,uVar12);
  if (-1 < iVar6) {
    uVar5 = DETB02_12_JUL_83_0002(100,10,10,4,0x1c,(int)*param_1,(int)((ulong)*param_1 >> 0x10));
    uVar8 = (undefined2)((ulong)param_2 >> 0x10);
    if (-1 < (int)uVar5) {
      uVar13 = (undefined2)((ulong)*param_1 >> 0x10);
      uVar7 = (undefined2)*param_1;
      UTARI2_0002(0x14,uVar7,uVar13);
      *(undefined2 *)(puVar10 + 1) = uVar7;
      *(undefined2 *)((int)puVar10 + 6) = uVar13;
      uVar5 = DETB02_12_JUL_83_0002
                        (100,10,10,4,0x1c,(int)puVar10[1],(int)((ulong)puVar10[1] >> 0x10));
      if (uVar5 < 0x8000) {
        DETB08_12_JUL_83_0002((int)*param_1,(int)((ulong)*param_1 >> 0x10));
        DETB08_12_JUL_83_0002((int)puVar10[1],(int)((ulong)puVar10[1] >> 0x10));
        uVar13 = (undefined2)((ulong)puVar10[1] >> 0x10);
        uVar7 = (undefined2)puVar10[1];
        UTARI2_0002(0x14,uVar7,uVar13);
        *(undefined2 *)(puVar10 + 2) = uVar7;
        *(undefined2 *)((int)puVar10 + 10) = uVar13;
        puVar3 = (undefined2 *)puVar10[2];
        uVar7 = (undefined2)((ulong)puVar3 >> 0x10);
        DEWRU1_15_FEB_84_010e((undefined2 *)puVar3,uVar7,(int)param_2,uVar8);
        uVar13 = (undefined2)((ulong)puVar10[2] >> 0x10);
        uVar8 = (undefined2)puVar10[2];
        UTARI2_0002(0x48,uVar8,uVar13);
        *puVar3 = uVar8;
        ((undefined2 *)puVar3)[1] = uVar13;
        *(undefined2 *)(puVar10 + 3) = 0;
        *(undefined2 *)((int)puVar10 + 0xe) = 0;
        *(undefined2 *)(puVar10 + 4) = 0;
        *(undefined2 *)((int)puVar10 + 0x12) = 0;
        *(undefined2 *)(puVar10 + 5) = 0;
        *(undefined2 *)((int)puVar10 + 0x16) = 0;
        *(undefined2 *)(puVar10 + 6) = 0;
        *(undefined2 *)((int)puVar10 + 0x1a) = 0;
        puVar11 = puVar10 + 9;
        puVar9 = (undefined1 *)0x1e;
        for (iVar6 = 4; iVar6 != 0; iVar6 = iVar6 + -1) {
          puVar2 = puVar11;
          puVar11 = (undefined4 *)((int)puVar11 + 1);
          puVar1 = puVar9;
          puVar9 = puVar9 + 1;
          *(undefined1 *)puVar2 = *puVar1;
        }
        puVar11 = puVar10 + 10;
        puVar9 = (undefined1 *)0x22;
        for (iVar6 = 4; iVar6 != 0; iVar6 = iVar6 + -1) {
          puVar2 = puVar11;
          puVar11 = (undefined4 *)((int)puVar11 + 1);
          puVar1 = puVar9;
          puVar9 = puVar9 + 1;
          *(undefined1 *)puVar2 = *puVar1;
        }
        puVar11 = puVar10 + 0xb;
        puVar9 = (undefined1 *)0x26;
        for (iVar6 = 4; iVar6 != 0; iVar6 = iVar6 + -1) {
          puVar2 = puVar11;
          puVar11 = (undefined4 *)((int)puVar11 + 1);
          puVar1 = puVar9;
          puVar9 = puVar9 + 1;
          *(undefined1 *)puVar2 = *puVar1;
        }
        puVar11 = puVar10 + 0xc;
        puVar9 = (undefined1 *)0x2a;
        for (iVar6 = 4; iVar6 != 0; iVar6 = iVar6 + -1) {
          puVar2 = puVar11;
          puVar11 = (undefined4 *)((int)puVar11 + 1);
          puVar1 = puVar9;
          puVar9 = puVar9 + 1;
          *(undefined1 *)puVar2 = *puVar1;
        }
        puVar11 = puVar10 + 0xd;
        puVar9 = (undefined1 *)0x2e;
        for (iVar6 = 4; iVar6 != 0; iVar6 = iVar6 + -1) {
          puVar2 = puVar11;
          puVar11 = (undefined4 *)((int)puVar11 + 1);
          puVar1 = puVar9;
          puVar9 = puVar9 + 1;
          *(undefined1 *)puVar2 = *puVar1;
        }
        *(undefined2 *)(puVar10 + 0xe) = 0;
        *(undefined1 *)((int)puVar10 + 0x3a) = 0xff;
        *(undefined1 *)((int)puVar10 + 0x3b) = 3;
        *(undefined1 *)(puVar10 + 0xf) = 0xff;
        *(undefined1 *)0x0 = 1;
        *(undefined2 *)0x1 = 0x18;
        *(undefined1 *)0x3 = 1;
        *(undefined1 *)0x4 = 0;
        *(undefined2 *)0x5 = 0x3ff;
        *(undefined2 *)0x7 = 0x4000;
        *(undefined1 *)0x9 = 0;
        *(undefined2 *)0xa = 0;
        *(undefined2 *)0xc = 0;
        *(undefined1 *)0xe = 0;
        *(undefined2 *)0xf = 10;
        *(undefined1 *)0x11 = 1;
        *(undefined2 *)0x12 = 1;
        *(undefined2 *)0x14 = 1;
        *(undefined2 *)0x16 = 0x2b;
        *(undefined2 *)0x1a = 0;
        *(undefined2 *)0x1c = 0;
        *(undefined2 *)0x18 = 0;
        return 2;
      }
    }
    iVar6 = DEROUC_11_MAY_84_052d(uVar5,puVar10,uVar12,(int)param_2,uVar8);
  }
  return iVar6;
}


// ---- DEROUC_11_MAY_84_052d @ 007f:052d

undefined2 __stdcall16far DEROUC_11_MAY_84_052d(undefined2 param_1,int *param_2,undefined4 param_3)

{
  undefined4 uVar1;
  byte bVar2;
  int iVar3;
  uint uVar4;
  int *piVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  int iVar8;
  undefined2 uVar9;
  undefined2 unaff_SS;
  undefined1 local_c [8];
  
  uVar7 = (undefined2)((ulong)param_2 >> 0x10);
  piVar5 = (int *)param_2;
  iVar8 = (int)((ulong)*(undefined4 *)(piVar5 + 2) >> 0x10);
  iVar3 = (int)*(undefined4 *)(piVar5 + 2);
  uVar6 = (undefined2)param_3;
  uVar9 = (undefined2)((ulong)param_3 >> 0x10);
  if (iVar8 != 0 || iVar3 != 0) {
    DETB08_12_JUL_83_0002(iVar3,iVar8);
    while( true ) {
      iVar3 = DETB07_12_JUL_83_0002
                        (local_c,unaff_SS,(int)*(undefined4 *)(piVar5 + 2),
                         (int)((ulong)*(undefined4 *)(piVar5 + 2) >> 0x10));
      bVar2 = 0xff;
      if (iVar3 != 2) {
        bVar2 = 0;
      }
      if ((bVar2 & *(byte *)(piVar5 + 0x1e) & 1) == 0) break;
      uVar1 = *(undefined4 *)((int)local_c._0_4_ + 4);
      DEDR03_05_JAN_84_0002(0xfffe,0,(int)uVar1,(int)((ulong)uVar1 >> 0x10),uVar6,uVar9);
    }
    uVar4 = DETB03_12_JUL_83_0002
                      ((int)*(undefined4 *)(piVar5 + 2),
                       (int)((ulong)*(undefined4 *)(piVar5 + 2) >> 0x10));
    if (0x7fff < uVar4) {
      DEHK07_31_OCT_83_0002(uVar4,uVar6,uVar9);
    }
  }
  if (piVar5[1] != 0 || *param_2 != 0) {
    switchD_007f:09cb::caseD_b(uVar6,uVar9);
    uVar4 = DETB03_12_JUL_83_0002
                      ((int)*(undefined4 *)param_2,(int)((ulong)*(undefined4 *)param_2 >> 0x10));
    if (0x7fff < uVar4) {
      DEHK07_31_OCT_83_0002(uVar4,uVar6,uVar9);
    }
    uVar4 = SYSL_0090((int)*(undefined4 *)param_2,(int)((ulong)*(undefined4 *)param_2 >> 0x10));
    if (0x7fff < uVar4) {
      DEHK07_31_OCT_83_0002(uVar4,uVar6,uVar9);
    }
  }
  return param_1;
}


// ---- FUN_007f_0612 @ 007f:0612

undefined2 FUN_007f_0612(undefined4 param_1,undefined4 param_2)

{
  char *pcVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  char *pcVar6;
  undefined2 uVar7;
  undefined2 unaff_DS;
  undefined1 uVar8;
  undefined2 uStack_8;
  
  uVar8 = &stack0x0000 == (undefined1 *)0x8;
  uVar2 = *(undefined4 *)((int)param_2 + 0x24);
  uVar7 = (undefined2)((ulong)uVar2 >> 0x10);
  iVar3 = (int)uVar2;
  DEHK08_12_JUL_83_0002(iVar3,uVar7);
  uStack_8 = 2;
  pcVar6 = (char *)0x32;
  iVar4 = 4;
  do {
    iVar5 = iVar4;
    iVar4 = iVar5;
    if (iVar5 == 0) goto LAB_007f_064f;
    do {
      if (iVar4 == 0) break;
      iVar4 = iVar4 + -1;
      pcVar1 = pcVar6;
      pcVar6 = pcVar6 + 1;
      uVar8 = *(char *)(iVar3 + *(int *)(iVar3 + 6) + 8) == *pcVar1;
    } while (!(bool)uVar8);
  } while (!(bool)uVar8);
  iVar5 = iVar5 - iVar4;
LAB_007f_064f:
  iVar4 = (int)param_1;
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
                    /* WARNING: Switch is manually overridden */
  switch(iVar5) {
  case 0:
    uStack_8 = 0xfebe;
    break;
  case 1:
    *(undefined1 *)(iVar4 + 0x3a) = 0;
    break;
  case 2:
    *(undefined1 *)(iVar4 + 0x3a) = 0xff;
    break;
  case 3:
    *(undefined1 *)(iVar4 + 0x3b) = 3;
    break;
  case 4:
    *(undefined1 *)(iVar4 + 0x3b) = 4;
  }
  return uStack_8;
}


// ---- FUN_007f_069a @ 007f:069a

undefined2 FUN_007f_069a(int *param_1,undefined4 param_2)

{
  undefined2 uVar1;
  
  if (param_2._2_2_ == 0 && (int)param_2 == 0) {
    uVar1 = 0xfe9c;
  }
  else {
    *param_1 = *(uint *)((int)param_2 + 0xe) / 2 + *(int *)((int)param_2 + 8);
    ((int *)param_1)[1] = *(uint *)((int)param_2 + 0xc) / 2 + *(int *)((int)param_2 + 10);
    uVar1 = 2;
  }
  return uVar1;
}


// ---- FUN_007f_06de @ 007f:06de

void FUN_007f_06de(undefined4 param_1)

{
  *(undefined1 *)((int)param_1 + 0x1a) = 0xf;
  return;
}


// ---- FUN_007f_06ed @ 007f:06ed

undefined2 FUN_007f_06ed(int *param_1,undefined4 param_2)

{
  int iVar1;
  int *piVar2;
  undefined2 uVar3;
  int iVar4;
  undefined2 unaff_SS;
  char local_d [3];
  int local_a;
  int iStack_8;
  int local_6;
  int iStack_4;
  
  local_d[1] = 0;
  local_d[2] = -1;
  local_d[0] = -1;
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  piVar2 = (int *)param_1;
  iVar4 = (int)((ulong)*(undefined4 *)(piVar2 + 2) >> 0x10);
  iVar1 = (int)*(undefined4 *)(piVar2 + 2);
  local_6 = iVar1;
  iStack_4 = iVar4;
  UTARI2_0002(*(undefined2 *)(iVar1 + 1),iVar1,iVar4);
  _local_a = CONCAT22(iVar4,iVar1);
  piVar2[6] = iVar1;
  piVar2[7] = iVar4;
  *(undefined1 *)(piVar2 + 0xd) = 0;
  if (*param_1 == *(int *)(iVar1 + 10)) {
    *(byte *)(piVar2 + 0xd) = *(byte *)(piVar2 + 0xd) | 1;
  }
  if (piVar2[1] == *(int *)(iVar1 + 0xc)) {
    *(byte *)(piVar2 + 0xd) = *(byte *)(piVar2 + 0xd) | 4;
  }
  if (*(int *)(iVar1 + 10) + *(int *)(iVar1 + 0x11) + -1 == *param_1) {
    *(byte *)(piVar2 + 0xd) = *(byte *)(piVar2 + 0xd) | 2;
  }
  if (*(int *)(iVar1 + 0xc) + *(int *)(iVar1 + 0x13) + -1 == piVar2[1]) {
    *(byte *)(piVar2 + 0xd) = *(byte *)(piVar2 + 0xd) | 8;
  }
  DELECT_09_MAY_84_0806(local_d + 1,unaff_SS,local_d,unaff_SS,piVar2,uVar3,local_6,iStack_4);
  *(char *)((int)piVar2 + 0x19) = local_d[0];
  piVar2[8] = (uint)(byte)(local_d[2] + 1);
  if ((local_d[2] == -1) ||
     (((uVar3 = (undefined2)((ulong)param_2 >> 0x10), local_d[0] != '\x01' ||
       (*(char *)((int)param_2 + 0x3b) == '\x03')) &&
      ((local_d[0] != '\x02' || (*(char *)((int)param_2 + 0x3b) == '\x04')))))) {
    uVar3 = 2;
  }
  else {
    uVar3 = 0xfdd5;
  }
  return uVar3;
}


// ---- FUN_007f_07fb @ 007f:07fb

undefined2 FUN_007f_07fb(int *param_1,undefined4 param_2,undefined4 param_3)

{
  int iVar1;
  int iVar2;
  int *piVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  int iVar7;
  undefined2 uVar8;
  bool bVar9;
  uint local_14;
  
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  piVar3 = (int *)param_1;
  iVar7 = (int)((ulong)*(undefined4 *)(piVar3 + 2) >> 0x10);
  iVar2 = (int)*(undefined4 *)(piVar3 + 2);
  UTARI2_0002(*(undefined2 *)(iVar2 + 1),iVar2,iVar7);
  iVar5 = iVar2;
  DECT01_14_JUL_83_0002(*(undefined2 *)(iVar2 + 0xe),(int)param_3,(int)((ulong)param_3 >> 0x10));
  piVar3[6] = iVar2;
  piVar3[7] = iVar7;
  if (iVar7 == 0 && iVar5 == 0) {
    uVar6 = 0xfe9c;
  }
  else {
    iVar4 = iVar5;
    UTARI2_0002(0xc,iVar5,iVar7);
    for (local_14 = 0; local_14 < *(uint *)(iVar5 + 4); local_14 = local_14 + 1) {
      iVar1 = local_14 * 0x13;
      bVar9 = false;
      if (*(int *)(iVar2 + 10) + *(int *)(iVar4 + iVar1) == *param_1) {
        bVar9 = *(int *)(iVar2 + 0xc) + *(int *)(iVar4 + iVar1 + 2) == piVar3[1];
      }
      if (bVar9) {
        *(undefined1 *)((int)piVar3 + 0x19) = *(undefined1 *)(iVar4 + iVar1 + 0xe);
        piVar3[8] = local_14 + 1;
        uVar8 = (undefined2)((ulong)param_2 >> 0x10);
        iVar5 = (int)param_2;
        *(undefined1 *)(piVar3 + 0xd) =
             *(undefined1 *)(iVar5 + (uint)*(byte *)(iVar4 + local_14 * 0x13 + 4) + 0x24);
        if (((*(char *)((int)piVar3 + 0x19) == '\x01') && (*(char *)(iVar5 + 0x3b) != '\x03')) ||
           ((*(char *)((int)piVar3 + 0x19) == '\x02' && (*(char *)(iVar5 + 0x3b) != '\x04')))) {
          return 0xfdd5;
        }
        break;
      }
    }
    uVar6 = 2;
  }
  return uVar6;
}


// ---- FUN_007f_092b @ 007f:092b

undefined2 FUN_007f_092b(undefined4 param_1,undefined4 param_2)

{
  byte *pbVar1;
  undefined1 uVar2;
  byte *pbVar3;
  int iVar4;
  byte bVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  byte *pbVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined2 unaff_SS;
  bool bVar13;
  byte local_19;
  undefined1 local_18 [4];
  int local_14;
  undefined2 local_12;
  char local_b;
  byte *local_a;
  undefined2 local_8;
  int local_6;
  undefined2 uStack_4;
  
  uVar10 = (undefined2)((ulong)param_1 >> 0x10);
  iVar7 = (int)param_1;
  uStack_4 = (undefined2)((ulong)*(undefined4 *)(iVar7 + 4) >> 0x10);
  local_6 = (int)*(undefined4 *)(iVar7 + 4);
  DELECT_09_MAY_84_04cc(local_18,unaff_SS,iVar7,uVar10,local_6,uStack_4);
  uVar11 = local_18._2_2_;
  pbVar3 = local_18._0_2_;
  *(undefined2 *)(iVar7 + 0xc) = pbVar3;
  *(undefined2 *)(iVar7 + 0xe) = uVar11;
  *(char *)(iVar7 + 0x19) = local_b;
  *(undefined2 *)(iVar7 + 0x10) = local_12;
  *(int *)(iVar7 + 0x12) = local_14 + 1;
  *(undefined1 *)(iVar7 + 0x1a) = 0;
  uVar12 = (undefined2)((ulong)param_2 >> 0x10);
  iVar8 = (int)param_2;
  if ((*(char *)(iVar8 + 0x3b) == '\x04') && (*(char *)(local_6 + 5) != '\x04')) {
    return 0xfdd5;
  }
  UTARI2_0002(local_14 * 4 + 0x19,pbVar3,uVar11);
  _local_a = (byte *)CONCAT22(uVar11,pbVar3);
  local_19 = *pbVar3;
  bVar13 = local_b == '\0';
                    /* WARNING: Switch is manually overridden */
  switch(local_b) {
  case '\0':
    goto LAB_007f_0a50;
  case '\x01':
    if (local_14 == 0) {
      local_19 = DEWR04_14_JUN_84_0002(CONCAT11(local_18[0],local_19));
    }
    uVar2 = *(undefined1 *)(iVar8 + (uint)local_19 + 0x2c);
    break;
  case '\x02':
    pbVar9 = (byte *)(iVar8 + 0x28);
    iVar4 = 4;
    do {
      iVar6 = iVar4;
      iVar4 = iVar6;
      if (iVar6 == 0) goto LAB_007f_0a18;
      do {
        if (iVar4 == 0) break;
        iVar4 = iVar4 + -1;
        pbVar1 = pbVar9;
        pbVar9 = pbVar9 + 1;
        bVar13 = pbVar3[3] == *pbVar1;
      } while (!bVar13);
    } while (!bVar13);
    iVar6 = iVar6 - iVar4;
LAB_007f_0a18:
    bVar5 = (char)iVar6 - 1;
    if (3 < bVar5) {
      return 0xfeda;
    }
    uVar2 = *(undefined1 *)(iVar8 + (uint)bVar5 + 0x30);
    break;
  case '\x03':
    uVar2 = *(undefined1 *)(iVar8 + (uint)local_19 + 0x34);
  }
  *(undefined1 *)(iVar7 + 0x1a) = uVar2;
LAB_007f_0a50:
  return 2;
}


// ---- FUN_007f_0a56 @ 007f:0a56

undefined2
FUN_007f_0a56(undefined2 *param_1,undefined2 *param_2,undefined4 param_3,undefined4 param_4,
             undefined4 param_5,undefined4 param_6)

{
  undefined2 *puVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 *puVar4;
  undefined2 *puVar5;
  undefined2 uVar6;
  int iVar7;
  undefined2 uVar8;
  byte local_3;
  undefined2 uVar9;
  
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  puVar4 = (undefined2 *)param_1;
  puVar5 = puVar4;
  for (iVar2 = 0x1c; iVar2 != 0; iVar2 = iVar2 + -1) {
    puVar1 = puVar5;
    puVar5 = (undefined2 *)((int)puVar5 + 1);
    *(undefined1 *)puVar1 = 0;
  }
  *param_1 = *param_2;
  puVar4[1] = ((undefined2 *)param_2)[1];
  iVar7 = (int)((ulong)param_4 >> 0x10);
  iVar2 = (int)param_4;
  puVar4[2] = iVar2;
  puVar4[3] = iVar7;
  puVar4[4] = (int)param_3;
  puVar4[5] = (int)((ulong)param_3 >> 0x10);
  if (iVar7 == 0 && iVar2 == 0) {
    local_3 = 0;
  }
  else {
    local_3 = *(byte *)(iVar2 + 5);
  }
  if (local_3 < 8) {
    uVar3 = (undefined2)param_5;
    uVar8 = (undefined2)((ulong)param_5 >> 0x10);
    uVar9 = (undefined2)((ulong)param_6 >> 0x10);
                    /* WARNING: Switch is manually overridden */
    switch(local_3) {
    case 0:
      FUN_007f_06de(puVar4,uVar6);
      uVar6 = 2;
      break;
    case 1:
      uVar6 = FUN_007f_06ed(puVar4,uVar6,uVar3,uVar8,(int)param_6,uVar9);
      break;
    case 2:
      uVar6 = FUN_007f_07fb(puVar4,uVar6,uVar3,uVar8,(int)param_6,uVar9);
      break;
    case 3:
      uVar6 = FUN_007f_092b(puVar4,uVar6,uVar3,uVar8);
    }
  }
  else {
    uVar6 = 0xfe9c;
  }
  return uVar6;
}


// ---- DEROUC_11_MAY_84_0b28 @ 007f:0b28

int __stdcall16far DEROUC_11_MAY_84_0b28(undefined4 param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  undefined1 *puVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  undefined1 local_a [2];
  undefined1 local_8 [4];
  
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  DETB14_12_JUL_83_0002
            (local_a,unaff_SS,(int)*(undefined4 *)(iVar4 + 4),
             (int)((ulong)*(undefined4 *)(iVar4 + 4) >> 0x10));
  iVar3 = DETB11_12_JUL_83_0002
                    (local_a,unaff_SS,local_8,unaff_SS,(int)*(undefined4 *)(iVar4 + 4),
                     (int)((ulong)*(undefined4 *)(iVar4 + 4) >> 0x10));
  if (-1 < iVar3) {
    puVar5 = local_8._0_2_;
    for (iVar3 = 0x1c; iVar3 != 0; iVar3 = iVar3 + -1) {
      puVar1 = puVar5;
      puVar5 = puVar5 + 1;
      *puVar1 = 0;
    }
    iVar3 = FUN_007f_069a(local_8._0_2_,local_8._2_2_,(int)*(undefined4 *)(iVar4 + 0x14),
                          (int)((ulong)*(undefined4 *)(iVar4 + 0x14) >> 0x10));
  }
  if (-1 < iVar3) {
    uVar2 = *(undefined4 *)(iVar4 + 0x14);
    uVar7 = local_8._2_2_;
    puVar5 = local_8._0_2_;
    *(int *)(puVar5 + 4) = (int)uVar2;
    *(int *)(puVar5 + 6) = (int)((ulong)uVar2 >> 0x10);
    uVar2 = *(undefined4 *)(iVar4 + 0x18);
    *(int *)(puVar5 + 8) = (int)uVar2;
    *(int *)(puVar5 + 10) = (int)((ulong)uVar2 >> 0x10);
    *(undefined2 *)(iVar4 + 0x20) = puVar5;
    *(undefined2 *)(iVar4 + 0x22) = uVar7;
    if ((*(byte *)(iVar4 + 0x3c) & 1) != 0) {
      DEDR03_05_JAN_84_0002
                (0xfffe,0x4000,(int)*(undefined4 *)(iVar4 + 0x14),
                 (int)((ulong)*(undefined4 *)(iVar4 + 0x14) >> 0x10),(int)param_2,
                 (int)((ulong)param_2 >> 0x10));
    }
    iVar3 = 2;
  }
  return iVar3;
}


// ---- DEROUC_11_MAY_84_0bf6 @ 007f:0bf6

int __stdcall16far DEROUC_11_MAY_84_0bf6(undefined2 param_1,undefined4 param_2,undefined4 param_3)

{
  undefined4 uVar1;
  undefined4 uVar2;
  int iVar3;
  undefined2 unaff_SS;
  undefined1 local_8 [4];
  
  uVar1 = *(undefined4 *)((int)param_2 + 4);
  iVar3 = DETB05_12_JUL_83_0002
                    (&param_1,unaff_SS,local_8,unaff_SS,(int)uVar1,(int)((ulong)uVar1 >> 0x10));
  if (-1 < iVar3) {
    uVar1 = *(undefined4 *)(local_8._0_2_ + 4);
    uVar2 = *(undefined4 *)((int)param_2 + 4);
    iVar3 = DETB10_12_JUL_83_0002((int)uVar2,(int)((ulong)uVar2 >> 0x10));
    if (-1 < iVar3) {
      if ((*(byte *)((int)param_2 + 0x3c) & 1) != 0) {
        DEDR03_05_JAN_84_0002
                  (0xfffe,0,(int)uVar1,(int)((ulong)uVar1 >> 0x10),(int)param_3,
                   (int)((ulong)param_3 >> 0x10));
      }
      iVar3 = 2;
    }
  }
  return iVar3;
}


// ---- DEROUC_11_MAY_84_0c74 @ 007f:0c74

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int __stdcall16far DEROUC_11_MAY_84_0c74(undefined1 *param_1,undefined4 *param_2,undefined4 param_3)

{
  undefined1 *puVar1;
  undefined2 *puVar2;
  undefined2 uVar3;
  int iVar4;
  undefined4 *puVar5;
  undefined1 *puVar6;
  undefined2 *puVar7;
  undefined2 *puVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 unaff_SS;
  undefined1 local_a [2];
  undefined2 *local_8;
  
  uVar3 = _caseD_ae;
  DETB14_12_JUL_83_0002(local_a,unaff_SS,(int)*param_2,(int)((ulong)*param_2 >> 0x10));
  iVar4 = DETB11_12_JUL_83_0002
                    (local_a,unaff_SS,&local_8,unaff_SS,(int)*param_2,(int)((ulong)*param_2 >> 0x10)
                    );
  if (-1 < iVar4) {
    puVar6 = (undefined1 *)param_1;
    uVar9 = (undefined2)((ulong)local_8 >> 0x10);
    puVar7 = (undefined2 *)local_8;
    puVar8 = puVar7;
    for (iVar4 = 0x1c; iVar4 != 0; iVar4 = iVar4 + -1) {
      puVar2 = puVar8;
      puVar8 = (undefined2 *)((int)puVar8 + 1);
      puVar1 = puVar6;
      puVar6 = puVar6 + 1;
      *(undefined1 *)puVar2 = *puVar1;
    }
    uVar10 = (undefined2)((ulong)param_2 >> 0x10);
    puVar5 = (undefined4 *)param_2;
    *(undefined2 **)(puVar5 + 7) = puVar7;
    *(undefined2 *)((int)puVar5 + 0x1e) = uVar9;
    if ((*(byte *)(puVar5 + 0xf) & 1) != 0) {
      *(undefined2 *)0xa = *local_8;
      *(undefined2 *)0xc = puVar7[1];
      FUN_007f_00cc((int)param_3,(int)((ulong)param_3 >> 0x10));
    }
    iVar4 = 2;
  }
  return iVar4;
}


// ---- DEROUC_11_MAY_84_0d01 @ 007f:0d01

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int __stdcall16far DEROUC_11_MAY_84_0d01(undefined2 param_1,undefined4 *param_2,undefined4 param_3)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 unaff_SS;
  undefined2 *local_8;
  
  uVar1 = _caseD_ae;
  iVar2 = DETB05_12_JUL_83_0002
                    (&param_1,unaff_SS,&local_8,unaff_SS,(int)*param_2,
                     (int)((ulong)*param_2 >> 0x10));
  if (-1 < iVar2) {
    *(undefined2 *)0xa = *local_8;
    *(undefined2 *)0xc = ((undefined2 *)local_8)[1];
    iVar2 = DETB10_12_JUL_83_0002((int)*param_2,(int)((ulong)*param_2 >> 0x10));
    if (-1 < iVar2) {
      if ((*(byte *)((undefined4 *)param_2 + 0xf) & 1) != 0) {
        FUN_007f_0251((int)param_3,(int)((ulong)param_3 >> 0x10));
      }
      iVar2 = 2;
    }
  }
  return iVar2;
}


// ---- DEROUC_11_MAY_84_0d6e @ 007f:0d6e

uint __stdcall16far
DEROUC_11_MAY_84_0d6e(undefined4 param_1,undefined4 param_2,undefined4 *param_3,undefined4 param_4)

{
  char cVar1;
  undefined2 uVar2;
  uint uVar3;
  int iVar4;
  undefined4 *puVar5;
  undefined2 unaff_SS;
  undefined1 local_1f [5];
  int local_1a;
  int local_18;
  undefined2 uStack_16;
  undefined2 local_14;
  undefined2 local_12;
  undefined2 local_10;
  undefined2 local_e;
  undefined2 local_c;
  undefined2 uStack_a;
  undefined4 local_8;
  
  local_8 = *param_3;
  uStack_a = (undefined2)((ulong)((undefined4 *)param_3)[1] >> 0x10);
  local_c = (undefined2)((undefined4 *)param_3)[1];
  uStack_16 = (undefined2)((ulong)param_4 >> 0x10);
  local_18 = (int)param_4;
  local_14 = 0;
  local_12 = 0;
  local_10 = 0;
  local_e = 0;
  uVar2 = UTARI2_0026(local_18,uStack_16,local_18 + 4,uStack_16);
  local_1f._1_2_ =
       DETB15_12_JUL_83_0002(0xff,4,uVar2,&param_2,unaff_SS,&local_14,unaff_SS,local_c,uStack_a);
  if (local_1f._1_2_ == 2) {
    DETB13_12_JUL_83_0002(&local_1a,unaff_SS,local_c,uStack_a);
    local_1a = local_1a + -1;
    uVar3 = DEROUC_11_MAY_84_0bf6
                      (local_1a,(undefined4 *)param_3,(int)((ulong)param_3 >> 0x10),(int)param_4,
                       (int)((ulong)param_4 >> 0x10));
  }
  else {
    cVar1 = *(char *)((int)param_2 + 5);
    if ((*(char *)((int)(undefined4 *)param_3 + 0x3b) == cVar1) || (cVar1 == '\x04')) {
      local_1f[0] = 0xff;
      uVar2 = UTARI2_0026(local_18,uStack_16,local_18 + 4,uStack_16);
      while( true ) {
        iVar4 = DETB15_12_JUL_83_0002
                          (local_1f._0_2_,4,uVar2,&param_2,unaff_SS,&local_10,unaff_SS,(int)local_8,
                           (int)((ulong)local_8 >> 0x10));
        if (iVar4 != 2) break;
        DETB13_12_JUL_83_0002(&local_1a,unaff_SS,(int)local_8,(int)((ulong)local_8 >> 0x10));
        local_1a = local_1a + -1;
        uVar3 = DEROUC_11_MAY_84_0d01
                          (local_1a,(undefined4 *)param_3,(int)((ulong)param_3 >> 0x10),(int)param_4
                           ,(int)((ulong)param_4 >> 0x10));
        if ((int)uVar3 < 0) {
          return uVar3;
        }
        local_1f._0_3_ = (uint3)uVar3 << 8;
      }
      uVar2 = (undefined2)((ulong)param_3 >> 0x10);
      puVar5 = (undefined4 *)param_3;
      *(int *)(puVar5 + 5) = (int)param_2;
      *(undefined2 *)((int)puVar5 + 0x16) = (int)((ulong)param_2 >> 0x10);
      *(int *)(puVar5 + 6) = (int)param_1;
      *(undefined2 *)((int)puVar5 + 0x1a) = (int)((ulong)param_1 >> 0x10);
      uVar3 = DEROUC_11_MAY_84_0b28(puVar5,uVar2,(int)param_4,(int)((ulong)param_4 >> 0x10));
      if (-1 < (int)uVar3) {
        uVar3 = 2;
      }
    }
    else {
      uVar3 = 0xfdd6;
    }
  }
  return uVar3;
}


// ---- FUN_007f_0ed8 @ 007f:0ed8

void FUN_007f_0ed8(undefined4 param_1,undefined4 param_2)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  undefined4 local_e;
  undefined4 local_a;
  undefined4 local_6;
  
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  local_6 = *(undefined4 *)(iVar2 + 2);
  uVar4 = (undefined2)((ulong)local_6 >> 0x10);
  local_a = 0;
  local_e = 0;
  iVar1 = DEFI23_31_OCT_83_0002
                    (CONCAT11((char)((uint)&local_e >> 8),0xff),&local_e,unaff_SS,&local_a,unaff_SS,
                     0,0,*(undefined2 *)((int)local_6 + 0x28),(int)local_6 + 0x20,uVar4,iVar2,uVar3)
  ;
  if (-1 < iVar1) {
    DEROUC_11_MAY_84_0d6e
              ((int)local_e,(int)((ulong)local_e >> 0x10),(int)local_a,(int)((ulong)local_a >> 0x10)
               ,(int)param_1,(int)((ulong)param_1 >> 0x10),iVar2,uVar3);
  }
  return;
}


// ---- DEROUC_11_MAY_84_0f4b @ 007f:0f4b

uint __stdcall16far
DEROUC_11_MAY_84_0f4b
          (byte param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,undefined4 *param_5
          ,undefined4 param_6)

{
  bool bVar1;
  uint uVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  undefined1 local_3a [26];
  char local_20;
  uint local_1e;
  undefined2 local_1c;
  int local_1a;
  undefined4 local_18;
  undefined2 local_14;
  undefined2 local_12;
  undefined2 local_10;
  undefined2 local_e;
  undefined4 local_c;
  undefined2 local_8;
  undefined2 uStack_6;
  
  uVar3 = (undefined2)((ulong)param_6 >> 0x10);
  local_18 = param_6;
  uStack_6 = (undefined2)((ulong)*param_5 >> 0x10);
  local_8 = (undefined2)*param_5;
  local_c = ((undefined4 *)param_5)[1];
  bVar1 = param_3._2_2_ != 0 || (int)param_3 != 0;
  local_10 = 0;
  local_e = 0;
  local_14 = 0;
  local_12 = 0;
  local_1c = UTARI2_0026((int)param_6,uVar3,(int)param_6,uVar3);
  local_1e = DETB15_12_JUL_83_0002
                       (0xff,4,local_1c,(int)param_4,(int)((ulong)param_4 >> 0x10),&local_10,
                        unaff_SS,local_8,uStack_6);
  if (local_1e == 2) {
    DETB13_12_JUL_83_0002(&local_1a,unaff_SS,local_8,uStack_6);
    local_1a = local_1a + -1;
    uVar2 = DEROUC_11_MAY_84_0d01
                      (local_1a,(undefined4 *)param_5,(int)((ulong)param_5 >> 0x10),(int)param_6,
                       (int)((ulong)param_6 >> 0x10));
    return uVar2;
  }
  if ((param_1 & 1) != 0) {
    local_1e = DEFI23_31_OCT_83_0002
                         (CONCAT11((char)((uint)&param_2 >> 8),0xff),&param_2,unaff_SS,&param_3,
                          unaff_SS,0,0,local_1e & 0xff00,(int)param_4,(int)((ulong)param_4 >> 0x10),
                          (int)param_6,(int)((ulong)param_6 >> 0x10));
    if ((0x7fff < local_1e) && (local_1e != 0xfdd4)) {
      return local_1e;
    }
    bVar1 = local_1e < 0x8000;
  }
  if ((bVar1) && (*(char *)((int)(undefined4 *)param_5 + 0x3b) == *(char *)((int)param_3 + 5))) {
    uVar3 = (undefined2)((ulong)local_18 >> 0x10);
    local_1c = UTARI2_0026((int)local_18,uVar3,(int)local_18 + 4,uVar3);
    local_1e = DETB15_12_JUL_83_0002
                         (0xff,4,local_1c,&param_3,unaff_SS,&local_10,unaff_SS,local_8,uStack_6);
    if (local_1e == 2) {
      return 0xfdd7;
    }
  }
  local_1e = FUN_007f_0a56(local_3a,unaff_SS,(int)param_4,(int)((ulong)param_4 >> 0x10),(int)param_2
                           ,(int)((ulong)param_2 >> 0x10),(int)param_3,(int)((ulong)param_3 >> 0x10)
                           ,(undefined4 *)param_5,(int)((ulong)param_5 >> 0x10),(int)param_6,
                           (int)((ulong)param_6 >> 0x10));
  if (-1 < (int)local_1e) {
    if (local_20 == '\0') {
      return 0xfdd8;
    }
    if (!bVar1) goto LAB_007f_1132;
    uVar3 = (undefined2)((ulong)local_18 >> 0x10);
    local_1c = UTARI2_0026((int)local_18,uVar3,(int)local_18 + 4,uVar3);
    local_1e = DETB15_12_JUL_83_0002
                         (0xff,4,local_1c,&param_3,unaff_SS,&local_14,unaff_SS,(int)local_c,
                          (int)((ulong)local_c >> 0x10));
    if (local_1e != 2) goto LAB_007f_1132;
    DETB13_12_JUL_83_0002(&local_1a,unaff_SS,(int)local_c,(int)((ulong)local_c >> 0x10));
    local_1a = local_1a + -1;
    local_1e = DEROUC_11_MAY_84_0bf6
                         (local_1a,(undefined4 *)param_5,(int)((ulong)param_5 >> 0x10),(int)param_6,
                          (int)((ulong)param_6 >> 0x10));
  }
  if ((int)local_1e < 0) {
    return local_1e;
  }
LAB_007f_1132:
  uVar2 = DEROUC_11_MAY_84_0c74
                    (local_3a,unaff_SS,(undefined4 *)param_5,(int)((ulong)param_5 >> 0x10),
                     (int)param_6,(int)((ulong)param_6 >> 0x10));
  if (-1 < (int)uVar2) {
    uVar2 = 2;
  }
  return uVar2;
}


// ---- FUN_007f_1158 @ 007f:1158

void FUN_007f_1158(undefined4 param_1,undefined4 param_2)

{
  undefined4 uVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_2 >> 0x10);
  uVar1 = *(undefined4 *)((int)param_2 + 2);
  DEROUC_11_MAY_84_0f4b
            (0xff,0,0,0,0,(int)uVar1 + 0x1c,(int)((ulong)uVar1 >> 0x10),(int)param_1,
             (int)((ulong)param_1 >> 0x10),(int)param_2,uVar2);
  return;
}


// ---- DEROUC_11_MAY_84_1193 @ 007f:1193

void __stdcall16far DEROUC_11_MAY_84_1193(undefined4 param_1)

{
  undefined1 uVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  undefined1 local_44 [62];
  uint local_6;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  uVar2 = (undefined2)param_1;
  local_6 = DEROUC_11_MAY_84_0306(local_44,unaff_SS,uVar2,uVar3);
  if (-1 < (int)local_6) {
LAB_007f_129c:
    uVar1 = DEINPT_08_MAY_84_0a1c(uVar2,uVar3);
                    /* WARNING: Switch is manually overridden */
    switch(uVar1) {
    default:
      local_6 = 2;
      break;
    case 1:
      local_6 = FUN_007f_1158(local_44,unaff_SS,uVar2,uVar3);
      break;
    case 2:
      local_6 = FUN_007f_0ed8(local_44,unaff_SS,uVar2,uVar3);
      break;
    case 5:
      local_6 = DEROUT_09_MAY_84_0e41(local_44,unaff_SS,uVar2,uVar3);
      break;
    case 6:
      local_6 = DEROUT_09_MAY_84_0e41(local_44,unaff_SS,uVar2,uVar3);
      if (local_6 == 2) {
        DEROUC_11_MAY_84_052d(2,local_44,unaff_SS,uVar2,uVar3);
        return;
      }
      break;
    case 7:
      goto override_jmp_007f_12ac_case_7;
    case 9:
      local_6 = FUN_007f_0612(local_44);
      break;
    case 10:
      local_6 = 0xfef9;
    }
    if (0x7fff < local_6) {
      DEHK07_31_OCT_83_0002(local_6,uVar2,uVar3);
    }
    goto LAB_007f_129c;
  }
LAB_007f_1259:
  DEHK07_31_OCT_83_0002(local_6,uVar2,uVar3);
  return;
override_jmp_007f_12ac_case_7:
  local_6 = DEROUC_11_MAY_84_052d(2,local_44,unaff_SS,uVar2,uVar3);
  local_6 = DESING_18_JAN_85_0899(uVar2,uVar3);
  if (local_6 < 0x8000) {
    return;
  }
  goto LAB_007f_1259;
}


