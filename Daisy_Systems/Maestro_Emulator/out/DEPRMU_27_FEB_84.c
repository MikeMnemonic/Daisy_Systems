// ---- FUN_006f_0002 @ 006f:0002

uint FUN_006f_0002(undefined4 param_1)

{
  undefined1 *puVar1;
  uint uVar2;
  int iVar3;
  undefined1 *puVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  undefined1 local_6 [4];
  
  uVar2 = SYSL_0087(0,0x16,0,local_6,unaff_SS);
  if (-1 < (int)uVar2) {
    puVar4 = local_6._0_2_;
    for (iVar3 = 0x16; iVar3 != 0; iVar3 = iVar3 + -1) {
      puVar1 = puVar4;
      puVar4 = puVar4 + 1;
      *puVar1 = 0;
    }
    uVar5 = (undefined2)((ulong)param_1 >> 0x10);
    iVar3 = (int)param_1;
    *(undefined2 *)(iVar3 + 9) = local_6._0_2_;
    *(undefined2 *)(iVar3 + 0xb) = local_6._2_2_;
    *(undefined2 *)(iVar3 + 0x11) = 0x16;
    uVar2 = FUN_006f_0113(0xff,iVar3,uVar5);
    if (uVar2 < 0x8000) {
      uVar2 = 2;
    }
    else {
      SYSL_0090(local_6._0_2_,local_6._2_2_);
      *(undefined2 *)(iVar3 + 9) = 0;
      *(undefined2 *)(iVar3 + 0xb) = 0;
      *(undefined2 *)(iVar3 + 0x11) = 0;
    }
  }
  return uVar2;
}


// ---- FUN_006f_0089 @ 006f:0089

int FUN_006f_0089(undefined4 param_1)

{
  int iVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  int iVar5;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  iVar5 = (int)((ulong)*(undefined4 *)(iVar3 + 9) >> 0x10);
  iVar1 = (int)*(undefined4 *)(iVar3 + 9);
  if (iVar5 != 0 || iVar1 != 0) {
    iVar2 = FUN_006f_0234(iVar3,uVar4);
    if (iVar2 < 0) {
      return iVar2;
    }
    iVar1 = SYSL_0090(iVar1,iVar5);
    if (iVar1 < 0) {
      return iVar1;
    }
    *(undefined2 *)(iVar3 + 9) = 0;
    *(undefined2 *)(iVar3 + 0xb) = 0;
    *(undefined2 *)(iVar3 + 0x11) = 0;
  }
  return 2;
}


// ---- FUN_006f_00e3 @ 006f:00e3

undefined2 FUN_006f_00e3(undefined4 param_1)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = *(undefined4 *)((int)param_1 + 9);
  iVar3 = (int)((ulong)uVar1 >> 0x10);
  iVar2 = (int)uVar1;
  if (iVar3 != 0 || iVar2 != 0) {
    *(undefined2 *)(iVar2 + 0x12) = 0;
    *(undefined2 *)(iVar2 + 0x14) = 0;
  }
  return 2;
}


// ---- FUN_006f_0113 @ 006f:0113

int FUN_006f_0113(uint param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  undefined4 *puVar2;
  undefined1 *puVar3;
  undefined4 *puVar4;
  int iVar5;
  uint uVar6;
  undefined1 *puVar7;
  undefined2 uVar8;
  int iVar9;
  bool bVar10;
  bool bVar11;
  bool bVar12;
  
  uVar8 = (undefined2)((ulong)param_2 >> 0x10);
  puVar2 = (undefined4 *)*(undefined4 *)((int)param_2 + 9);
  iVar9 = (int)((ulong)puVar2 >> 0x10);
  puVar4 = (undefined4 *)puVar2;
  if ((iVar9 != 0 || puVar4 != (undefined4 *)0x0) && (*(uint *)(puVar4 + 4) < param_1)) {
    iVar5 = FUN_006f_0234((int)param_2,uVar8);
    bVar12 = SBORROW2(iVar5,-1);
    bVar11 = iVar5 + 1 < 0;
    bVar10 = iVar5 == -1;
    do {
      do {
        if (bVar10 || bVar12 != bVar11) goto LAB_006f_01cd;
        iVar5 = SYSL_0087(0,param_1,0,puVar4,iVar9);
        bVar12 = SBORROW2(iVar5,-1);
        bVar11 = iVar5 + 1 < 0;
        bVar10 = iVar5 == -1;
      } while (iVar5 < 0);
      puVar3 = (undefined1 *)*puVar2;
      puVar7 = (undefined1 *)puVar3;
      for (uVar6 = param_1; uVar6 != 0; uVar6 = uVar6 - 1) {
        puVar1 = puVar7;
        puVar7 = puVar7 + 1;
        *puVar1 = 0;
      }
      iVar5 = SYSL_0087(0,param_1 << 1,0,puVar4 + 1,iVar9);
      bVar12 = SBORROW2(iVar5,-1);
      bVar11 = iVar5 + 1 < 0;
      bVar10 = iVar5 == -1;
    } while (iVar5 < 0);
    puVar3 = (undefined1 *)puVar4[1];
    puVar7 = (undefined1 *)puVar3;
    for (iVar5 = param_1 << 1; iVar5 != 0; iVar5 = iVar5 + -1) {
      puVar1 = puVar7;
      puVar7 = puVar7 + 1;
      *puVar1 = 0;
    }
    iVar5 = SYSL_0087(0,param_1,0,puVar4 + 2,iVar9);
    bVar12 = SBORROW2(iVar5,-1);
    bVar11 = iVar5 + 1 < 0;
    bVar10 = iVar5 == -1;
LAB_006f_01cd:
    if (bVar10 || bVar12 != bVar11) {
      return iVar5;
    }
    puVar3 = (undefined1 *)puVar4[2];
    puVar7 = (undefined1 *)puVar3;
    for (uVar6 = param_1; uVar6 != 0; uVar6 = uVar6 - 1) {
      puVar1 = puVar7;
      puVar7 = puVar7 + 1;
      *puVar1 = 0;
    }
    iVar5 = SYSL_0087(0,param_1 << 2,0,puVar4 + 3,iVar9);
    if (iVar5 < 0) {
      return iVar5;
    }
    puVar3 = (undefined1 *)puVar4[3];
    puVar7 = (undefined1 *)puVar3;
    for (iVar5 = param_1 << 2; iVar5 != 0; iVar5 = iVar5 + -1) {
      puVar1 = puVar7;
      puVar7 = puVar7 + 1;
      *puVar1 = 0;
    }
    *(uint *)(puVar4 + 4) = param_1;
    *(undefined2 *)((int)puVar4 + 0x12) = 0;
    *(undefined2 *)(puVar4 + 5) = 0;
  }
  return 2;
}


// ---- FUN_006f_0234 @ 006f:0234

int FUN_006f_0234(undefined4 param_1)

{
  undefined4 *puVar1;
  undefined4 *puVar2;
  int iVar3;
  int iVar4;
  
  puVar1 = (undefined4 *)*(undefined4 *)((int)param_1 + 9);
  iVar4 = (int)((ulong)puVar1 >> 0x10);
  puVar2 = (undefined4 *)puVar1;
  if (iVar4 != 0 || puVar2 != (undefined4 *)0x0) {
    if (*(int *)(puVar2 + 4) != 0) {
      iVar3 = SYSL_0090((int)*puVar1,(int)((ulong)*puVar1 >> 0x10));
      if (iVar3 < 0) {
        return iVar3;
      }
      iVar3 = SYSL_0090((int)puVar2[1],(int)((ulong)puVar2[1] >> 0x10));
      if (iVar3 < 0) {
        return iVar3;
      }
      iVar3 = SYSL_0090((int)puVar2[2],(int)((ulong)puVar2[2] >> 0x10));
      if (iVar3 < 0) {
        return iVar3;
      }
      iVar3 = SYSL_0090((int)puVar2[3],(int)((ulong)puVar2[3] >> 0x10));
      if (iVar3 < 0) {
        return iVar3;
      }
    }
    for (iVar3 = 0x16; iVar3 != 0; iVar3 = iVar3 + -1) {
      puVar1 = puVar2;
      puVar2 = (undefined4 *)((int)puVar2 + 1);
      *(undefined1 *)puVar1 = 0;
    }
  }
  return 2;
}


// ---- FUN_006f_02bf @ 006f:02bf

undefined2 FUN_006f_02bf(undefined2 *param_1,undefined4 param_2)

{
  undefined4 uVar1;
  int iVar2;
  undefined2 uVar3;
  int iVar4;
  
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  uVar1 = *(undefined4 *)((int)param_2 + 9);
  iVar4 = (int)((ulong)uVar1 >> 0x10);
  iVar2 = (int)uVar1;
  if ((iVar4 == 0 && iVar2 == 0) || (*(uint *)(iVar2 + 0x10) <= *(uint *)(iVar2 + 0x12))) {
    uVar3 = 0xfe71;
  }
  else {
    *param_1 = *(undefined2 *)(iVar2 + 0x12);
    *(int *)(iVar2 + 0x12) = *(int *)(iVar2 + 0x12) + 1;
    uVar3 = FUN_006f_0314((undefined2 *)param_1,(int)((ulong)param_1 >> 0x10),(int)param_2,uVar3);
  }
  return uVar3;
}


// ---- FUN_006f_0314 @ 006f:0314

undefined2 FUN_006f_0314(uint *param_1,undefined4 param_2)

{
  uint uVar1;
  undefined4 *puVar2;
  undefined4 uVar3;
  undefined4 *puVar4;
  undefined2 uVar5;
  uint *puVar6;
  int iVar7;
  undefined2 uVar8;
  
  puVar2 = (undefined4 *)*(undefined4 *)((int)param_2 + 9);
  iVar7 = (int)((ulong)puVar2 >> 0x10);
  puVar4 = (undefined4 *)puVar2;
  if ((iVar7 == 0 && puVar4 == (undefined4 *)0x0) ||
     (uVar1 = *param_1, *(uint *)((int)puVar4 + 0x12) <= uVar1)) {
    uVar5 = 0xfe93;
  }
  else {
    uVar5 = (undefined2)((ulong)param_1 >> 0x10);
    puVar6 = (uint *)param_1;
    *(undefined1 *)((int)*puVar2 + uVar1) = (char)puVar6[1];
    *(undefined2 *)((int)puVar4[1] + uVar1 * 2) = *(undefined2 *)((int)puVar6 + 3);
    *(undefined1 *)((int)puVar4[2] + uVar1) = *(undefined1 *)((int)puVar6 + 9);
    uVar8 = (undefined2)((ulong)puVar4[3] >> 0x10);
    iVar7 = (int)puVar4[3];
    uVar3 = *(undefined4 *)((int)puVar6 + 5);
    *(undefined2 *)(iVar7 + uVar1 * 4) = (int)uVar3;
    *(undefined2 *)(iVar7 + uVar1 * 4 + 2) = (int)((ulong)uVar3 >> 0x10);
    uVar5 = 2;
  }
  return uVar5;
}


// ---- FUN_006f_03c7 @ 006f:03c7

undefined2 FUN_006f_03c7(uint *param_1,undefined4 param_2)

{
  uint uVar1;
  undefined4 *puVar2;
  undefined4 uVar3;
  undefined4 *puVar4;
  undefined2 uVar5;
  uint *puVar6;
  int iVar7;
  
  puVar2 = (undefined4 *)*(undefined4 *)((int)param_2 + 9);
  iVar7 = (int)((ulong)puVar2 >> 0x10);
  puVar4 = (undefined4 *)puVar2;
  if ((iVar7 == 0 && puVar4 == (undefined4 *)0x0) ||
     (uVar1 = *param_1, *(uint *)((int)puVar4 + 0x12) <= uVar1)) {
    uVar5 = 0xfe93;
  }
  else {
    uVar5 = (undefined2)((ulong)param_1 >> 0x10);
    puVar6 = (uint *)param_1;
    *(undefined1 *)(puVar6 + 1) = *(undefined1 *)((int)*puVar2 + uVar1);
    *(undefined2 *)((int)puVar6 + 3) = *(undefined2 *)((int)puVar4[1] + uVar1 * 2);
    *(undefined1 *)((int)puVar6 + 9) = *(undefined1 *)((int)puVar4[2] + uVar1);
    uVar3 = *(undefined4 *)((int)puVar4[3] + uVar1 * 4);
    *(undefined2 *)((int)puVar6 + 5) = (int)uVar3;
    *(undefined2 *)((int)puVar6 + 7) = (int)((ulong)uVar3 >> 0x10);
    uVar5 = 2;
  }
  return uVar5;
}


// ---- FUN_006f_046f @ 006f:046f

undefined2 FUN_006f_046f(uint *param_1,undefined4 param_2)

{
  char *pcVar1;
  undefined4 *puVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  undefined4 *puVar5;
  int iVar6;
  int iVar7;
  uint *puVar8;
  char *pcVar9;
  int iVar10;
  undefined2 uVar11;
  bool bVar12;
  char local_20;
  char local_1f;
  uint local_18;
  
  puVar2 = (undefined4 *)*(undefined4 *)((int)param_2 + 9);
  iVar10 = (int)((ulong)puVar2 >> 0x10);
  puVar5 = (undefined4 *)puVar2;
  bVar12 = iVar10 == 0 && puVar5 == (undefined4 *)0x0;
  if (iVar10 != 0 || puVar5 != (undefined4 *)0x0) {
    bVar12 = *(int *)((int)puVar5 + 0x12) == 0;
  }
  if (!bVar12) {
    uVar3 = puVar5[2];
    uVar4 = puVar5[3];
    local_18 = *param_1 + 1;
    if (local_18 < *(uint *)((int)puVar5 + 0x12)) {
      local_1f = '\0';
      local_20 = '\0';
      while( true ) {
        puVar8 = (uint *)param_1;
        uVar11 = (undefined2)((ulong)param_1 >> 0x10);
        if ((local_20 != '\0') || (local_1f != '\0')) break;
        iVar6 = *(int *)((int)puVar5 + 0x12) - local_18;
        bVar12 = iVar6 == 0;
        pcVar9 = (char *)((int)*puVar2 + local_18);
        do {
          iVar7 = iVar6;
          iVar6 = iVar7;
          if (iVar7 == 0) goto LAB_006f_051c;
          do {
            if (iVar6 == 0) break;
            iVar6 = iVar6 + -1;
            pcVar1 = pcVar9;
            pcVar9 = pcVar9 + 1;
            bVar12 = (char)puVar8[1] == *pcVar1;
          } while (!bVar12);
        } while (!bVar12);
        iVar7 = iVar7 - iVar6;
LAB_006f_051c:
        if (iVar7 + -1 == -1) {
          local_20 = -1;
        }
        else {
          local_18 = local_18 + iVar7 + -1;
          if (*(int *)((int)puVar8 + 3) == *(int *)((int)puVar5[1] + local_18 * 2)) {
            local_1f = -1;
          }
          else {
            local_18 = local_18 + 1;
          }
        }
        if (*(uint *)((int)puVar5 + 0x12) <= local_18) {
          local_20 = -1;
        }
      }
      if (local_1f != '\0') {
        *param_1 = local_18;
        *(undefined1 *)((int)puVar8 + 9) = *(undefined1 *)((int)uVar3 + local_18);
        uVar3 = *(undefined4 *)((int)uVar4 + local_18 * 4);
        *(undefined2 *)((int)puVar8 + 5) = (int)uVar3;
        *(undefined2 *)((int)puVar8 + 7) = (int)((ulong)uVar3 >> 0x10);
        return 2;
      }
    }
  }
  return 0xfe93;
}


// ---- FUN_006f_05a9 @ 006f:05a9

undefined1 FUN_006f_05a9(undefined4 param_1)

{
  undefined1 uVar1;
  
  if ((*(uint *)((int)param_1 + 7) & 8) == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = 0xff;
  }
  return uVar1;
}


// ---- FUN_006f_05c1 @ 006f:05c1

undefined1 FUN_006f_05c1(undefined4 param_1,char param_2,undefined4 param_3)

{
  char cVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  
  iVar2 = (int)param_3;
  uVar3 = (undefined2)((ulong)param_3 >> 0x10);
  if (param_2 == '\0') {
    cVar1 = *(char *)(iVar2 + 1);
  }
  else {
    if (*(char *)(iVar2 + 4) != '\0') {
      if (*(char *)(iVar2 + 4) != -1) {
        return 0;
      }
      uVar4 = (undefined2)((ulong)param_1 >> 0x10);
      if ((*(char *)(iVar2 + 2) != -1) || (cVar1 = FUN_006f_05a9((int)param_1,uVar4), cVar1 != -1))
      {
        if (*(char *)(iVar2 + 2) != '\0') {
          return 0;
        }
        cVar1 = FUN_006f_05a9((int)param_1,uVar4);
        if (cVar1 != '\0') {
          return 0;
        }
      }
      return 0xff;
    }
    cVar1 = *(char *)(iVar2 + 2);
  }
  if (cVar1 != -1) {
    return 0;
  }
  return 0xff;
}


// ---- FUN_006f_0626 @ 006f:0626

undefined2 FUN_006f_0626(int *param_1,undefined4 param_2,undefined4 param_3)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  
  iVar1 = (int)((ulong)param_3 >> 0x10);
  if (iVar1 == 0 && (int)param_3 == 0) {
    *param_1 = 0;
  }
  else {
    *param_1 = *(int *)((int)param_3 + 6);
  }
  iVar2 = (int)((ulong)param_2 >> 0x10);
  iVar1 = (int)param_2;
  iVar3 = 0;
  iVar4 = 0;
  while( true ) {
    DEFI07_31_OCT_83_0002(0xff,2,iVar3,iVar4,(int)param_2,iVar2);
    if (iVar2 == 0 && iVar1 == 0) break;
    *param_1 = *param_1 + 1;
    iVar3 = iVar1;
    iVar4 = iVar2;
  }
  return 2;
}


// ---- FUN_006f_068c @ 006f:068c

uint FUN_006f_068c(int *param_1,undefined4 param_2,undefined4 param_3)

{
  char cVar1;
  uint uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  undefined2 unaff_BP;
  undefined2 uVar8;
  undefined2 uVar9;
  int iVar10;
  int iVar11;
  undefined2 unaff_SS;
  bool bVar12;
  undefined2 local_2e;
  int local_2c;
  undefined4 local_2a;
  undefined4 local_26;
  int local_22;
  undefined4 local_20;
  int local_18;
  undefined2 uStack_16;
  int local_14;
  undefined2 uStack_12;
  int local_10;
  undefined2 uStack_e;
  undefined2 local_c;
  undefined1 local_a;
  int local_9;
  undefined4 local_7;
  undefined1 local_3;
  undefined2 uVar13;
  
  _local_3 = CONCAT21(unaff_BP,local_3);
  uVar8 = (undefined2)((ulong)param_3 >> 0x10);
  iVar3 = (int)param_3;
  uVar9 = (undefined2)((ulong)param_2 >> 0x10);
  iVar4 = (int)param_2;
  iVar7 = iVar4;
  DSHPTR_22_MAY_84_0002
            (*(undefined2 *)(iVar4 + 0x15),(int)*(undefined4 *)(iVar3 + 0x88),
             (int)((ulong)*(undefined4 *)(iVar3 + 0x88) >> 0x10),(int)*(undefined4 *)(iVar3 + 0x74),
             (int)((ulong)*(undefined4 *)(iVar3 + 0x74) >> 0x10));
  *(int *)(iVar4 + 0x22) = iVar7;
  *(undefined2 *)(iVar4 + 0x24) = uVar9;
  iVar7 = iVar4;
  DECT01_14_JUL_83_0002(*(undefined2 *)(iVar4 + 0x15),iVar3,uVar8);
  local_10 = iVar7;
  uStack_e = uVar9;
  UTARI2_0002(*(int *)(iVar7 + 4) * 0x13 + 0xc,iVar7,uVar9);
  _local_14 = CONCAT22(uVar9,iVar7);
  local_2a = *(undefined4 *)(iVar4 + 0x18);
  local_20 = *(undefined4 *)(iVar4 + 0x2c);
  uVar2 = FUN_006f_0626(&local_2e,unaff_SS,(int)local_2a,(int)((ulong)local_2a >> 0x10),local_10,
                        uStack_e);
  if (-1 < (int)uVar2) {
    uVar2 = FUN_006f_0113(local_2e,iVar4,uVar9);
  }
  if (uVar2 < 0x8000) {
    FUN_006f_00e3(iVar4,uVar9);
    *param_1 = 0;
    iVar10 = (int)((ulong)local_2a >> 0x10);
    iVar5 = (int)local_2a;
    iVar7 = 0;
    iVar3 = 0;
    iVar6 = iVar5;
    iVar11 = iVar10;
    while( true ) {
      DEFI07_31_OCT_83_0002(0xff,2,iVar7,iVar3,iVar6,iVar11);
      local_26 = CONCAT22(iVar10,iVar5);
      if (iVar10 == 0 && iVar5 == 0) break;
      *param_1 = *param_1 + *(int *)(iVar5 + 1);
      UTARI2_0002(0xe,iVar5,iVar10);
      local_c = 0xffff;
      local_a = *(undefined1 *)((int)local_26 + 4);
      uVar13 = (undefined2)(_local_3 >> 8);
      _local_3 = CONCAT21(uVar13,1);
      local_7 = local_26;
      bVar12 = false;
      local_22 = *(int *)(iVar5 + *(int *)(iVar5 + 4) * *(int *)(iVar5 + 6) * 2 + 8);
      local_9 = local_22;
      if (local_22 != -1) {
        iVar7 = (int)((ulong)local_20 >> 0x10);
        if (iVar7 != 0 || (int)local_20 != 0) {
          local_9 = *(int *)((int)local_20 + local_22 * 2);
          bVar12 = local_9 == -1;
          *(int *)(iVar5 + *(int *)(iVar5 + 6) * *(int *)(iVar5 + 4) * 2 + 8) = local_9;
        }
      }
      if ((!bVar12) && (uVar2 = FUN_006f_02bf(&local_c,unaff_SS,iVar4,uVar9), 0x7fff < uVar2)) {
        return uVar2;
      }
      iVar11 = (int)((ulong)local_2a >> 0x10);
      iVar6 = (int)local_2a;
      iVar10 = (int)((ulong)local_26 >> 0x10);
      iVar5 = (int)local_26;
      iVar7 = iVar5;
      iVar3 = iVar10;
    }
    for (local_2c = 0; *(int *)(local_10 + 6) != local_2c; local_2c = local_2c + 1) {
      uVar8 = (undefined2)((ulong)_local_14 >> 0x10);
      iVar7 = (int)_local_14;
      UTARI2_0002(*(undefined2 *)(iVar7 + local_2c * 3),(int)*(undefined4 *)(iVar4 + 0x22),
                  (int)((ulong)*(undefined4 *)(iVar4 + 0x22) >> 0x10));
      _local_18 = CONCAT22(uVar8,iVar7);
      local_c = 0xffff;
      local_a = *(undefined1 *)((int)_local_14 + local_2c * 3 + 2);
      local_9 = *(int *)(iVar7 + *(int *)(iVar7 + 8) * *(int *)(iVar7 + 10) * 2 + 0xc);
      uVar2 = FUN_006f_046f(&local_c,unaff_SS,iVar4,uVar9);
      if (uVar2 < 0x8000) {
        cVar1 = FUN_006f_05c1((int)local_7,(int)((ulong)local_7 >> 0x10),_local_3,iVar4,uVar9);
        uVar13 = (undefined2)(_local_3 >> 8);
        if (cVar1 == -1) {
          _local_3 = CONCAT21(uVar13,2);
        }
        else {
          _local_3 = CONCAT21(uVar13,3);
          local_7 = CONCAT22((int)((ulong)_local_14 >> 0x10),(int)_local_14 + local_2c * 3);
        }
        uVar2 = FUN_006f_0314(&local_c,unaff_SS,iVar4,uVar9);
        if ((int)uVar2 < 0) {
          return uVar2;
        }
        if (cVar1 == '\0') {
          while (iVar7 = FUN_006f_046f(&local_c,unaff_SS,iVar4,uVar9), 1 < iVar7) {
            _local_3 = _local_3 & 0xffff00;
            local_7 = 0;
            uVar2 = FUN_006f_0314(&local_c,unaff_SS,iVar4,uVar9);
            if (0x7fff < uVar2) {
              return uVar2;
            }
          }
        }
      }
      else {
        uVar13 = (undefined2)(_local_3 >> 8);
        _local_3 = CONCAT21(uVar13,4);
        local_7 = CONCAT22((int)((ulong)_local_14 >> 0x10),(int)_local_14 + local_2c * 3);
        uVar2 = FUN_006f_02bf(&local_c,unaff_SS,iVar4,uVar9);
        if ((int)uVar2 < 0) {
          return uVar2;
        }
      }
    }
    uVar2 = 2;
  }
  return uVar2;
}


// ---- FUN_006f_097e @ 006f:097e

int FUN_006f_097e(undefined4 param_1,undefined4 param_2)

{
  int iVar1;
  int iVar2;
  uint uVar3;
  int iVar4;
  undefined2 *puVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  int local_20;
  undefined4 local_1e;
  undefined2 *local_1a;
  undefined2 uStack_18;
  undefined2 *local_12;
  int local_e [2];
  undefined2 *local_9;
  byte local_5;
  int local_4;
  
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  local_1e = *(undefined4 *)(iVar4 + 0x18);
  iVar1 = FUN_006f_068c(&local_20,unaff_SS,iVar4,uVar6,(int)param_2,(int)((ulong)param_2 >> 0x10));
  if (-1 < iVar1) {
    iVar1 = 0;
    local_4 = 0;
    while (local_e[0] = iVar1, iVar2 = FUN_006f_03c7(local_e,unaff_SS,iVar4,uVar6), 1 < iVar2) {
      if (4 < local_5) {
        return -0x192;
      }
      uVar7 = (undefined2)((ulong)local_9 >> 0x10);
      local_12 = local_9;
      puVar5 = (undefined2 *)local_9;
      UTARI2_0002(*local_9,(int)*(undefined4 *)(iVar4 + 0x22),
                  (int)((ulong)*(undefined4 *)(iVar4 + 0x22) >> 0x10));
      _local_1a = (undefined2 *)CONCAT22(uVar7,puVar5);
                    /* WARNING: Switch is manually overridden */
      switch(local_5) {
      case 0:
        break;
      case 1:
        if (*(char *)(iVar4 + 1) == -1) goto switchD_006f_0a0c_caseD_2;
        break;
      case 2:
switchD_006f_0a0c_caseD_2:
        local_4 = local_4 + *(int *)((int)(undefined2 *)local_12 + 1);
        break;
      case 3:
switchD_006f_0a0c_caseD_3:
        local_4 = local_4 + *(int *)((int)puVar5 + 5) + 10;
        break;
      case 4:
        if (*(char *)(iVar4 + 3) == -1) goto switchD_006f_0a0c_caseD_3;
      }
      iVar1 = iVar1 + 1;
    }
    uVar7 = (undefined2)((ulong)local_1e >> 0x10);
    iVar1 = (int)local_1e;
    uVar3 = local_4 + *(int *)(iVar1 + 6);
    iVar2 = local_20 + *(int *)(iVar1 + 1);
    iVar1 = DEFR07_31_OCT_83_0002(iVar1,uVar7);
    if (uVar3 < (uint)(iVar1 + iVar2)) {
      iVar1 = -0x164;
    }
    else {
      *(int *)(iVar4 + 0x20) = uVar3 - (iVar1 + iVar2);
      iVar1 = 2;
    }
  }
  return iVar1;
}


// ---- FUN_006f_0a9c @ 006f:0a9c

undefined2 FUN_006f_0a9c(int *param_1,undefined1 *param_2,undefined4 param_3)

{
  int *piVar1;
  int *piVar2;
  undefined4 uVar3;
  int iVar4;
  int *piVar5;
  int iVar6;
  int *piVar7;
  int *piVar8;
  undefined1 *puVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  undefined4 local_12;
  
  uVar10 = (undefined2)((ulong)param_3 >> 0x10);
  uVar3 = *(undefined4 *)((int)param_3 + 0x1c);
  uVar11 = (undefined2)((ulong)uVar3 >> 0x10);
  iVar6 = (int)uVar3;
  uVar3 = *(undefined4 *)((int)param_3 + 0x22);
  uVar12 = (undefined2)((ulong)param_1 >> 0x10);
  piVar5 = (int *)param_1;
  UTARI2_0002(*param_1,(int)uVar3,(int)((ulong)uVar3 >> 0x10));
  local_12 = (int *)CONCAT22(uVar12,piVar5);
  DEFI07_31_OCT_83_0002(0xff,1,0,0,iVar6,uVar11);
  piVar7 = piVar5;
  UTARI2_0002(4,piVar5,uVar12);
  uVar13 = (undefined2)((ulong)param_2 >> 0x10);
  puVar9 = (undefined1 *)param_2;
  uVar10 = uVar12;
  piVar8 = piVar7;
  UTARI2_0002(0xe,puVar9,uVar13);
  for (iVar4 = *(int *)((int)piVar5 + 5) + -4; iVar4 != 0; iVar4 = iVar4 + -1) {
    piVar2 = piVar7;
    piVar7 = (int *)((int)piVar7 + 1);
    piVar1 = piVar8;
    piVar8 = (int *)((int)piVar8 + 1);
    *(char *)piVar2 = (char)*piVar1;
  }
  *param_2 = 1;
  *(int *)(puVar9 + 1) = *(int *)((int)piVar5 + 5) + 10;
  puVar9[3] = 2;
  puVar9[4] = (char)((int *)param_1)[1];
  *(undefined2 *)(puVar9 + 5) = 4;
  *(undefined2 *)(puVar9 + 7) = 0;
  puVar9[9] = 0;
  *(int *)(puVar9 + 10) = *(int *)(iVar6 + 10) + *local_12;
  *(int *)(puVar9 + 0xc) = *(int *)(iVar6 + 0xc) + piVar5[1];
  UTARI2_0002(0xe,puVar9,uVar13);
  *(int *)(puVar9 + 1) = *(int *)(puVar9 + 1) + -4;
  return 2;
}


// ---- FUN_006f_0ba4 @ 006f:0ba4

void FUN_006f_0ba4(undefined4 param_1,undefined4 param_2)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  undefined2 uVar7;
  int iVar8;
  undefined2 uVar9;
  
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  iVar8 = (int)((ulong)*(undefined4 *)(iVar4 + 0x1c) >> 0x10);
  iVar5 = (int)*(undefined4 *)(iVar4 + 0x1c);
  uVar9 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0x26) >> 0x10);
  iVar3 = (int)*(undefined4 *)(iVar4 + 0x26);
  iVar4 = *(int *)(iVar4 + 0x15);
  DEFI07_31_OCT_83_0002(0xff,1,0,0,iVar5,iVar8);
  if (iVar8 != 0 || iVar5 != 0) {
    uVar7 = (undefined2)((ulong)param_2 >> 0x10);
    iVar6 = (int)param_2;
    DECT01_14_JUL_83_0002(iVar4,iVar6,uVar7);
    iVar4 = iVar4 * 4;
    iVar1 = *(int *)(iVar3 + iVar4 + 2);
    iVar2 = *(int *)(iVar5 + 0xc);
    *(int *)(iVar5 + 10) = (*(int *)(iVar3 + iVar4) + *(int *)(iVar5 + 10)) - *(int *)(iVar6 + 8);
    *(int *)(iVar5 + 0xc) = (iVar1 + iVar2) - *(int *)(iVar6 + 10);
  }
  return;
}


// ---- FUN_006f_0c4d @ 006f:0c4d

uint FUN_006f_0c4d(undefined4 param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined4 uVar3;
  undefined1 uVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  undefined1 *puVar8;
  undefined1 *puVar9;
  undefined2 uVar10;
  undefined1 *puVar11;
  undefined1 *puVar12;
  undefined1 *puVar13;
  undefined1 *puVar14;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  bool bVar15;
  undefined1 local_34;
  undefined1 local_33 [5];
  undefined1 local_2e;
  char local_2d;
  uint local_2c;
  undefined2 local_2a;
  undefined4 local_28;
  int local_24;
  undefined2 local_22;
  int local_20 [4];
  char local_17;
  undefined1 *local_16;
  undefined1 *puStack_14;
  undefined1 *local_12;
  undefined1 *local_e;
  undefined1 *puStack_c;
  undefined1 *local_a;
  undefined1 *puStack_8;
  
  uVar10 = (undefined2)((ulong)param_2 >> 0x10);
  iVar6 = (int)param_2;
  local_28 = *(undefined4 *)(iVar6 + 2);
  puVar11 = (undefined1 *)((ulong)param_1 >> 0x10);
  iVar7 = (int)param_1;
  local_12 = (undefined1 *)*(undefined4 *)(iVar7 + 0x18);
  puVar12 = (undefined1 *)((ulong)local_12 >> 0x10);
  puVar8 = (undefined1 *)local_12;
  puVar13 = (undefined1 *)((ulong)*(undefined4 *)(iVar7 + 0x1c) >> 0x10);
  local_16 = (undefined1 *)(undefined1 *)*(undefined4 *)(iVar7 + 0x1c);
  local_22 = *(undefined2 *)(local_16 + 6);
  puVar14 = puVar8;
  puVar9 = local_16;
  for (iVar5 = 0x12; iVar5 != 0; iVar5 = iVar5 + -1) {
    puVar2 = puVar9;
    puVar9 = puVar9 + 1;
    puVar1 = puVar14;
    puVar14 = puVar14 + 1;
    *puVar2 = *puVar1;
  }
  *(undefined2 *)(local_16 + 6) = local_22;
  puStack_14 = puVar13;
  DEFI07_31_OCT_83_0002(0xff,0xff,0,0,puVar8,puVar12);
  puVar14 = puStack_14;
  puVar9 = local_16;
  local_a = puVar8;
  puStack_8 = puVar12;
  UTARI2_0002(*(undefined2 *)(local_16 + 1),local_16,puStack_14);
  puStack_c = puVar14;
  local_e = puVar9;
  while (puVar14 = puStack_c, puStack_8 != (undefined1 *)0x0 || local_a != (undefined1 *)0x0) {
    if (local_a[3] != '\x02') {
      puVar13 = local_a;
      puVar9 = local_e;
      for (iVar5 = *(int *)(local_a + 1); iVar5 != 0; iVar5 = iVar5 + -1) {
        puVar2 = puVar9;
        puVar9 = puVar9 + 1;
        puVar1 = puVar13;
        puVar13 = puVar13 + 1;
        *puVar2 = *puVar1;
      }
      puVar13 = puStack_8;
      UTARI2_0002(*(undefined2 *)(local_e + 1),local_e,puStack_c);
    }
    puVar9 = puStack_8;
    puStack_c = puVar14;
    DEFI07_31_OCT_83_0002
              (0xff,0xff,local_a,puStack_8,(undefined1 *)local_12,(int)((ulong)local_12 >> 0x10));
    puStack_8 = puVar9;
  }
  FUN_006f_0ba4(iVar7,puVar11,iVar6,uVar10);
  local_24 = 0;
  do {
    local_20[0] = local_24;
    local_2c = FUN_006f_03c7(local_20,unaff_SS,iVar7,puVar11);
    puVar14 = puStack_14;
    if ((int)local_2c < 2) {
      puVar13 = local_16;
      DEFI07_31_OCT_83_0002(0xff,3,0,0,local_16,puStack_14);
      puStack_c = puVar14;
      local_2e = puVar13[4];
      puVar13[4] = 0;
      local_e = puVar13;
      local_2c = DEFR12_12_JUL_83_0002(local_16 + 8,puStack_14,local_16,puStack_14,iVar6,uVar10);
      local_e[4] = local_2e;
      local_2c = DEHK06_17_FEB_84_004e
                           (*(undefined2 *)(local_16 + 0xe),*(undefined2 *)(local_16 + 0xc),
                            *(undefined2 *)(local_16 + 10),*(undefined2 *)(local_16 + 8),iVar6,
                            uVar10);
      if (0x7fff < local_2c) {
        uVar3 = *(undefined4 *)((int)local_28 + 0x6a);
        UTIO_002e((int)uVar3,(int)((ulong)uVar3 >> 0x10));
        uVar3 = *(undefined4 *)((int)local_28 + 0x6a);
        UTIO_0002(0x31,0x48,unaff_DS,(int)uVar3,(int)((ulong)uVar3 >> 0x10));
        uVar4 = (undefined1)((uint)*(undefined2 *)((undefined1 *)local_12 + 3) >> 8);
        local_2a = UTNTX1_011f(local_33,unaff_SS,CONCAT11(uVar4,5),CONCAT11(uVar4,0x20),
                               CONCAT11(uVar4,10),*(undefined2 *)((undefined1 *)local_12 + 3),0);
        local_34 = 0x21;
        uVar3 = *(undefined4 *)((int)local_28 + 0x6a);
        UTIO_0002(6,&local_34,unaff_SS,(int)uVar3,(int)((ulong)uVar3 >> 0x10));
        FUN_006f_0edc(local_16,puStack_14,iVar6,uVar10);
      }
      return local_2c;
    }
    bVar15 = local_17 == '\0';
    puVar14 = puVar11;
    if (!bVar15) {
      puVar14 = (undefined1 *)((ulong)stack0xffe5 >> 0x10);
      puVar13 = (undefined1 *)stack0xffe5;
      bVar15 = puVar14 == (undefined1 *)0x0 && puVar13 == (undefined1 *)0x0;
    }
    if (!bVar15) {
      local_2d = local_17;
      puStack_8 = puVar14;
      local_a = puVar13;
      if (((local_17 == '\x01') && (*(char *)(iVar7 + 1) == -1)) || (local_17 == '\x02')) {
        iVar5 = *(int *)(puVar13 + 1);
        puVar9 = local_e;
        for (; iVar5 != 0; iVar5 = iVar5 + -1) {
          puVar2 = puVar9;
          puVar9 = puVar9 + 1;
          puVar1 = puVar13;
          puVar13 = puVar13 + 1;
          *puVar2 = *puVar1;
        }
        *(undefined2 *)(local_e + 7) = 0;
      }
      else {
        if (((local_17 != '\x04') || (*(char *)(iVar7 + 3) != -1)) && (local_17 != '\x03'))
        goto LAB_006f_0dec;
        local_2c = FUN_006f_0a9c(puVar13,puVar14,local_e,puStack_c,iVar7,puVar11,iVar6,uVar10);
        puVar14 = puVar13;
      }
      puVar9 = puStack_c;
      UTARI2_0002(*(undefined2 *)(local_e + 1),local_e,puStack_c);
      puVar13 = puVar14;
      puStack_c = puVar9;
    }
LAB_006f_0dec:
    local_24 = local_24 + 1;
  } while( true );
}


// ---- FUN_006f_0edc @ 006f:0edc

void FUN_006f_0edc(undefined4 param_1,undefined4 param_2)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 local_a;
  undefined2 local_8;
  
  uVar1 = *(undefined4 *)((int)param_2 + 2);
  uVar4 = (undefined2)((ulong)uVar1 >> 0x10);
  iVar2 = (int)uVar1;
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  if (*(int *)(iVar3 + 8) < 0) {
    local_8 = 0;
  }
  else {
    local_8 = *(int *)(iVar2 + 0x5c);
    if (*(int *)(iVar3 + 8) <= local_8) {
      local_8 = *(int *)(iVar3 + 8);
    }
  }
  if (*(int *)(iVar3 + 10) < 0) {
    local_a = 0;
  }
  else {
    local_a = *(int *)(iVar2 + 0x5a);
    if (*(int *)(iVar3 + 10) <= local_a) {
      local_a = *(int *)(iVar3 + 10);
    }
  }
  *(int *)(iVar3 + 0xe) = (*(int *)(iVar3 + 8) + *(int *)(iVar3 + 0xe)) - local_8;
  *(int *)(iVar3 + 0xc) = (*(int *)(iVar3 + 10) + *(int *)(iVar3 + 0xc)) - local_a;
  *(int *)(iVar3 + 8) = local_8;
  *(int *)(iVar3 + 10) = local_a;
  return;
}


// ---- FUN_006f_0f78 @ 006f:0f78

void FUN_006f_0f78(undefined4 param_1)

{
  undefined2 uVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  int iVar6;
  int iVar7;
  undefined2 uVar8;
  
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  iVar7 = (int)param_1;
  uVar1 = *(undefined2 *)(iVar7 + 6);
  uVar2 = *(undefined2 *)(iVar7 + 4);
  uVar3 = *(undefined2 *)(iVar7 + 0xe);
  uVar4 = *(undefined2 *)(iVar7 + 0x10);
  uVar5 = *(undefined2 *)(iVar7 + 0x12);
  iVar6 = DETB03_12_JUL_83_0002(iVar7,uVar8);
  if (-1 < iVar6) {
    DETB02_12_JUL_83_0002(uVar5,uVar4,uVar3,uVar2,uVar1,iVar7,uVar8);
  }
  return;
}


// ---- DEPRMU_27_FEB_84_0fd5 @ 006f:0fd5

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

uint __stdcall16far DEPRMU_27_FEB_84_0fd5(undefined4 param_1,undefined4 param_2)

{
  undefined4 uVar1;
  undefined2 uVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  undefined2 *puVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 unaff_SS;
  undefined2 uVar11;
  uint local_12;
  undefined2 *local_c;
  int local_8;
  undefined2 uStack_6;
  
  uVar2 = _UNK_006f_0000;
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  if (*(int *)(iVar4 + 0x13) == 0) {
    local_12 = 2;
  }
  else {
    uVar8 = (undefined2)((ulong)param_2 >> 0x10);
    iVar5 = (int)param_2;
    local_8 = iVar5 + 0x9c;
    uStack_6 = uVar8;
    local_12 = FUN_006f_0f78(local_8,uVar8);
    if ((-1 < (int)local_12) &&
       (local_12 = DETB12_12_JUL_83_0002(&local_c,unaff_SS,local_8,uStack_6), -1 < (int)local_12)) {
      uVar9 = (undefined2)((ulong)local_c >> 0x10);
      puVar6 = (undefined2 *)local_c;
      *local_c = 0;
      puVar6[1] = 0;
      puVar6[2] = 0;
      puVar6[3] = 0;
      puVar6[4] = 0;
      puVar6[5] = 0;
      puVar6[6] = 0;
      puVar6[7] = 0;
      local_12 = FUN_006f_0002(iVar4,uVar7);
      if (-1 < (int)local_12) {
        local_12 = FUN_006f_10f0(2,iVar4,uVar7,iVar5,uVar8);
        if (1 < (int)local_12) {
          local_12 = FUN_006f_10f0(5,iVar4,uVar7,iVar5,uVar8);
        }
        uVar9 = (undefined2)((ulong)*(undefined4 *)(iVar5 + 2) >> 0x10);
        iVar5 = (int)*(undefined4 *)(iVar5 + 2);
        if (local_12 < 0x8000) {
          uVar1 = *(undefined4 *)(iVar5 + 0x6a);
          uVar10 = (undefined2)((ulong)uVar1 >> 0x10);
          uVar9 = (undefined2)uVar1;
          uVar11 = 0x35;
          uVar8 = 0x13;
        }
        else {
          uVar1 = *(undefined4 *)(iVar5 + 0x6a);
          uVar10 = (undefined2)((ulong)uVar1 >> 0x10);
          uVar9 = (undefined2)uVar1;
          uVar11 = 0;
          uVar8 = 0x35;
        }
        UTIO_0002(uVar8,uVar11,uVar2,uVar9,uVar10);
        uVar3 = FUN_006f_0f78(local_8,uStack_6);
        if (1 < (int)local_12) {
          local_12 = uVar3;
        }
        uVar3 = FUN_006f_0089(iVar4,uVar7);
        if (1 < (int)local_12) {
          local_12 = uVar3;
        }
      }
    }
  }
  return local_12;
}


// ---- FUN_006f_10f0 @ 006f:10f0

uint FUN_006f_10f0(undefined2 param_1,undefined4 param_2,undefined4 param_3)

{
  undefined4 uVar1;
  char cVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  undefined2 *puVar7;
  undefined2 uVar8;
  int iVar9;
  undefined2 uVar10;
  undefined2 unaff_SS;
  bool bVar11;
  uint local_26;
  undefined2 *local_24;
  int local_20;
  int iStack_1e;
  undefined2 local_1c;
  undefined2 local_1a;
  int local_18;
  int iStack_16;
  undefined1 local_14 [4];
  int local_10;
  int iStack_e;
  undefined2 local_c [3];
  int local_6;
  int iStack_4;
  
  uVar8 = (undefined2)((ulong)param_2 >> 0x10);
  iVar3 = (int)param_2;
  if (*(int *)(iVar3 + 0x13) == 0) {
    local_26 = 2;
  }
  else {
    local_1a = (undefined2)((ulong)*(undefined4 *)(iVar3 + 0xd) >> 0x10);
    local_1c = (undefined2)*(undefined4 *)(iVar3 + 0xd);
    iVar9 = (int)((ulong)param_3 >> 0x10);
    iVar4 = (int)param_3;
    _local_20 = CONCAT22(iVar9,iVar4 + 0x9c);
    iVar5 = iVar4;
    DEFI10_14_MAY_84_0002(param_1,iVar4,iVar9,local_c,unaff_SS,0,0);
    local_26 = 2;
    local_6 = iVar5;
    iStack_4 = iVar9;
    while ((iVar5 = iStack_4, iStack_4 != 0 || local_6 != 0 && (1 < (int)local_26))) {
      *(undefined2 *)(iVar3 + 0x1c) = 0;
      *(undefined2 *)(iVar3 + 0x1e) = 0;
      iVar6 = local_6;
      UTARI2_0002(0x12,local_6,iStack_4);
      _local_10 = CONCAT22(iVar5,iVar6);
      if (*(uint *)(iVar6 + 0xe) < *(uint *)(iVar3 + 0x13)) {
        bVar11 = false;
        if (*(uint *)(iVar3 + 0x30) == *(uint *)(iVar6 + 0xe)) {
          cVar2 = DEPG04_01_JUN_84_0002(local_6,iStack_4,iVar4,iVar9);
          bVar11 = cVar2 == '\0';
        }
        if (bVar11) {
          *(undefined2 *)(iVar3 + 0x15) = *(undefined2 *)((int)_local_10 + 0xe);
          iVar5 = iVar4;
          DEFI08_31_OCT_83_0002(iVar4,iVar9,local_c[0]);
          _local_18 = CONCAT22(iVar9,iVar5);
          *(int *)(iVar3 + 0x18) = local_6;
          *(int *)(iVar3 + 0x1a) = iStack_4;
          local_26 = FUN_006f_097e(iVar3,uVar8,iVar4,iVar9);
          if (1 < (int)local_26) {
            local_26 = DEFR04_16_APR_84_06cf
                                 (*(undefined2 *)(local_6 + 3),iVar3 + 0x1c,uVar8,local_14,unaff_SS,
                                  *(undefined2 *)(iVar3 + 0x20),iVar4,iVar9);
          }
          if (1 < (int)local_26) {
            local_26 = FUN_006f_0c4d(iVar3,uVar8,iVar4,iVar9);
          }
          if (1 < (int)local_26) {
            local_26 = DETB12_12_JUL_83_0002
                                 (&local_24,unaff_SS,(int)_local_20,(int)((ulong)_local_20 >> 0x10))
            ;
          }
          if (1 < (int)local_26) {
            uVar10 = (undefined2)((ulong)local_24 >> 0x10);
            puVar7 = (undefined2 *)local_24;
            *local_24 = 0;
            puVar7[1] = 0;
            puVar7[2] = 0;
            puVar7[3] = 0;
            uVar1 = *(undefined4 *)(iVar3 + 0x1c);
            puVar7[4] = (int)uVar1;
            puVar7[5] = (int)((ulong)uVar1 >> 0x10);
            puVar7[6] = local_14._0_2_;
            puVar7[7] = local_14._2_2_;
            local_26 = DEFR05_27_MAR_84_00cb
                                 ((int)*(undefined4 *)(iVar3 + 0x18),
                                  (int)((ulong)*(undefined4 *)(iVar3 + 0x18) >> 0x10),(int)_local_18
                                  ,(int)((ulong)_local_18 >> 0x10),iVar4,iVar9);
          }
        }
      }
      if (1 < (int)local_26) {
        iVar5 = iVar4;
        DEFI10_14_MAY_84_0002(param_1,iVar4,iVar9,local_c,unaff_SS,local_6,iStack_4);
        local_6 = iVar5;
        iStack_4 = iVar9;
      }
    }
    if (((int)((ulong)*(undefined4 *)(iVar3 + 0x1c) >> 0x10) != 0 ||
         (int)*(undefined4 *)(iVar3 + 0x1c) != 0) && (0x7fff < local_26)) {
      DEFR05_27_MAR_84_00cb
                ((int)*(undefined4 *)(iVar3 + 0x1c),
                 (int)((ulong)*(undefined4 *)(iVar3 + 0x1c) >> 0x10),local_14._0_2_,local_14._2_2_,
                 iVar4,iVar9);
    }
  }
  return local_26;
}


// ---- FUN_006f_12fd @ 006f:12fd

void FUN_006f_12fd(int param_1,undefined4 param_2,undefined4 param_3)

{
  int iVar1;
  int iVar2;
  undefined2 unaff_SS;
  undefined1 local_4 [2];
  
  while( true ) {
    iVar2 = (int)((ulong)param_2 >> 0x10);
    iVar1 = (int)param_2;
    DEFI10_14_MAY_84_0002
              (CONCAT11((char)((uint)local_4 >> 8),2),iVar1,iVar2,local_4,unaff_SS,(int)param_3,
               (int)((ulong)param_3 >> 0x10));
    param_3 = CONCAT22(iVar2,iVar1);
    if (iVar2 == 0 && iVar1 == 0) {
      return;
    }
    UTARI2_0002(0x12,iVar1,iVar2);
    if (param_1 == -1) break;
    if (*(int *)(iVar1 + 0xe) == param_1) {
      return;
    }
  }
  return;
}


// ---- DEPRMU_27_FEB_84_1358 @ 006f:1358

void __stdcall16far DEPRMU_27_FEB_84_1358(undefined4 param_1)

{
  int iVar1;
  int iVar2;
  undefined2 unaff_SS;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  undefined1 local_e [2];
  int local_c;
  int iStack_a;
  int local_8;
  int iStack_6;
  
  iVar6 = 0;
  iVar5 = 0;
  while( true ) {
    iVar2 = (int)((ulong)param_1 >> 0x10);
    iVar1 = (int)param_1;
    DEFI10_14_MAY_84_0002
              (CONCAT11((char)((uint)local_e >> 8),2),iVar1,iVar2,local_e,unaff_SS,iVar5,iVar6);
    _local_8 = CONCAT22(iVar2,iVar1);
    if (iVar2 == 0 && iVar1 == 0) break;
    iVar3 = 0;
    iVar4 = 0;
    iVar5 = iVar1;
    iVar6 = iVar2;
    while( true ) {
      DEFI07_31_OCT_83_0002(0xff,2,iVar3,iVar4,iVar5,iVar6);
      _local_c = CONCAT22(iVar2,iVar1);
      iVar5 = (int)_local_8;
      iVar6 = (int)((ulong)_local_8 >> 0x10);
      if (iVar2 == 0 && iVar1 == 0) break;
      *(uint *)(iVar1 + 7) = *(uint *)(iVar1 + 7) & 0xf7;
      iVar3 = iVar1;
      iVar4 = iVar2;
    }
  }
  return;
}


// ---- DEPRMU_27_FEB_84_13d1 @ 006f:13d1

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __stdcall16far DEPRMU_27_FEB_84_13d1(undefined2 param_1,undefined4 param_2)

{
  int *piVar1;
  int *piVar2;
  undefined1 uVar3;
  int iVar4;
  undefined1 extraout_AH;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  int iVar12;
  int *piVar13;
  int *piVar14;
  int iVar15;
  bool bVar16;
  int iVar17;
  int iVar18;
  int local_2a;
  
  iVar4 = 0;
  iVar11 = 0;
LAB_006f_13e4:
  iVar15 = (int)((ulong)param_2 >> 0x10);
  iVar7 = (int)param_2;
  iVar8 = iVar7;
  FUN_006f_12fd(param_1,iVar7,iVar15,iVar4,iVar11);
  if (iVar15 == 0 && iVar8 == 0) {
    return;
  }
  iVar9 = iVar8;
  DEFI07_31_OCT_83_0002(0xff,1,0,0,iVar8,iVar15);
  iVar10 = iVar9;
  DSHPTR_22_MAY_84_0002
            (*(undefined2 *)(iVar9 + 0xe),(int)*(undefined4 *)(iVar7 + 0x88),
             (int)((ulong)*(undefined4 *)(iVar7 + 0x88) >> 0x10),(int)*(undefined4 *)(iVar7 + 0x74),
             (int)((ulong)*(undefined4 *)(iVar7 + 0x74) >> 0x10));
  DECT01_14_JUL_83_0002(*(undefined2 *)(iVar9 + 0xe),iVar7,iVar15);
  iVar7 = iVar9;
  UTARI2_0002(*(int *)(iVar9 + 4) * 0x13 + 0xc,iVar9,iVar15);
  local_2a = 0;
LAB_006f_1476:
  iVar4 = iVar8;
  iVar11 = iVar15;
  if (*(int *)(iVar9 + 6) != local_2a) {
    uVar3 = *(undefined1 *)(iVar7 + local_2a * 3 + 2);
    iVar11 = iVar7;
    UTARI2_0002(*(undefined2 *)(iVar7 + local_2a * 3),iVar10,iVar15);
    iVar4 = 0;
    iVar12 = iVar8;
    iVar17 = 0;
    iVar18 = 0;
LAB_006f_14ba:
    do {
      DEFI07_31_OCT_83_0002(uVar3,CONCAT11((char)((uint)iVar4 >> 8),2),iVar17,iVar18,iVar8,iVar15);
      if (iVar15 == 0 && iVar12 == 0) goto LAB_006f_155c;
      iVar5 = iVar12;
      UTARI2_0002(0xe,iVar12,iVar15);
      iVar4 = CONCAT11(extraout_AH,*(char *)(iVar11 + 7));
      iVar17 = iVar12;
      iVar18 = iVar15;
      if (((*(char *)(iVar11 + 7) == *(char *)(iVar5 + 3)) &&
          (iVar4 = *(int *)(iVar11 + 10), iVar4 == *(int *)(iVar5 + 6))) &&
         (*(int *)(iVar11 + 8) == *(int *)(iVar5 + 4))) {
        iVar4 = iVar4 * *(int *)(iVar11 + 8) + 1;
        bVar16 = iVar4 == 0;
        piVar13 = (int *)(iVar5 + 8);
        piVar14 = (int *)(iVar11 + 0xc);
        iVar5 = iVar4;
        do {
          iVar6 = iVar5;
          iVar5 = iVar6;
          if (iVar6 == 0) goto LAB_006f_1533;
          do {
            if (iVar5 == 0) break;
            iVar5 = iVar5 + -1;
            piVar2 = piVar14;
            piVar14 = piVar14 + 1;
            piVar1 = piVar13;
            piVar13 = piVar13 + 1;
            bVar16 = *piVar1 == *piVar2;
          } while (bVar16);
        } while (bVar16);
        iVar6 = iVar6 - iVar5;
LAB_006f_1533:
        if (iVar6 == 0) {
          *(uint *)(iVar12 + 7) = *(uint *)(iVar12 + 7) | 8;
          goto LAB_006f_14ba;
        }
      }
      *(uint *)(iVar12 + 7) = *(uint *)(iVar12 + 7) & 0xf7;
    } while( true );
  }
  goto LAB_006f_13e4;
LAB_006f_155c:
  local_2a = local_2a + 1;
  goto LAB_006f_1476;
}


