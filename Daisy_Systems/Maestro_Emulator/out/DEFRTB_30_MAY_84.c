// ---- FUN_0031_0002 @ 0031:0002

uint FUN_0031_0002(uint param_1,undefined4 *param_2)

{
  undefined4 *puVar1;
  undefined2 *puVar2;
  undefined2 *puVar3;
  uint uVar4;
  uint uVar5;
  int iVar6;
  undefined2 *puVar7;
  undefined4 *puVar8;
  undefined4 *puVar9;
  undefined2 *puVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined2 unaff_SS;
  undefined1 local_6 [4];
  
  uVar11 = (undefined2)((ulong)param_2 >> 0x10);
  puVar8 = (undefined4 *)param_2;
  puVar9 = puVar8;
  for (iVar6 = 0x18; iVar6 != 0; iVar6 = iVar6 + -1) {
    puVar1 = puVar9;
    puVar9 = (undefined4 *)((int)puVar9 + 1);
    *(undefined1 *)puVar1 = 0;
  }
  if ((param_1 < 0x4000) && (uVar4 = SYSL_0087(0,param_1 << 1,0,local_6,unaff_SS), uVar4 < 0x8000))
  {
    uVar5 = DETB02_12_JUL_83_0002(0x3fff,0x80,param_1,4,4,puVar8,uVar11);
    puVar7 = local_6._0_2_;
    uVar12 = local_6._2_2_;
    uVar4 = param_1;
    puVar10 = puVar7;
    if (uVar5 < 0x8000) {
      for (; uVar4 != 0; uVar4 = uVar4 - 1) {
        *puVar10 = 0xffff;
        puVar10 = puVar10 + 1;
      }
      puVar3 = (undefined2 *)*param_2;
      puVar10 = (undefined2 *)puVar3;
      for (iVar6 = param_1 << 1; iVar6 != 0; iVar6 = iVar6 + -1) {
        puVar2 = puVar10;
        puVar10 = puVar10 + 1;
        *puVar2 = 0;
      }
      *(undefined2 **)(puVar8 + 5) = puVar7;
      *(undefined2 *)((int)puVar8 + 0x16) = uVar12;
      uVar5 = 2;
    }
    else {
      SYSL_0090(puVar7,uVar12);
    }
  }
  else {
    uVar5 = 0xfe87;
  }
  return uVar5;
}


// ---- DEFRTB_30_MAY_84_00ac @ 0031:00ac

uint __stdcall16far DEFRTB_30_MAY_84_00ac(undefined4 param_1)

{
  int *piVar1;
  undefined2 *puVar2;
  int *piVar3;
  uint uVar4;
  undefined2 uVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  undefined4 *puVar9;
  int iVar10;
  undefined2 uVar11;
  int iVar12;
  undefined2 unaff_SS;
  uint local_28;
  uint local_22;
  int local_1a;
  int iStack_18;
  undefined2 local_c;
  uint local_a;
  undefined4 local_8;
  
  iVar10 = (int)((ulong)param_1 >> 0x10);
  iVar7 = (int)param_1;
  uVar4 = DEFRTB_30_MAY_84_021b(iVar7,iVar10);
  if (uVar4 < 0x8000) {
    local_8 = (undefined4 *)CONCAT22(iVar10,(undefined4 *)(iVar7 + 0x126));
    local_a = 0;
    local_c = 0;
    local_22 = 0;
    iVar6 = 0;
    iVar12 = 0;
    while (iVar8 = iVar7,
          DEFI10_14_MAY_84_0002
                    (CONCAT11((char)((uint)&local_c >> 8),0xff),iVar7,iVar10,&local_c,unaff_SS,iVar6
                     ,iVar12), iVar10 != 0 || iVar8 != 0) {
      if (local_22 < *(uint *)(iVar8 + 3)) {
        local_22 = *(uint *)(iVar8 + 3);
      }
      local_a = local_a + 1;
      iVar6 = iVar8;
      iVar12 = iVar10;
    }
    local_a = local_a + 1;
    uVar5 = UTARI2_0259(local_a,0x80);
    uVar4 = FUN_0031_0002(uVar5,(undefined4 *)local_8,(int)((ulong)local_8 >> 0x10));
    if (uVar4 < 0x8000) {
      piVar1 = (int *)*local_8;
      uVar5 = (undefined2)((ulong)piVar1 >> 0x10);
      piVar3 = (int *)piVar1;
      uVar11 = (undefined2)((ulong)local_8 >> 0x10);
      puVar9 = (undefined4 *)local_8;
      puVar2 = (undefined2 *)puVar9[5];
      iVar12 = (int)((ulong)*(undefined4 *)(iVar7 + 6) >> 0x10);
      iVar6 = (int)*(undefined4 *)(iVar7 + 6);
      *piVar1 = iVar6;
      piVar3[1] = iVar12;
      *puVar2 = *(undefined2 *)(iVar6 + 3);
      local_1a = 0;
      iStack_18 = 0;
      local_c = 0;
      *(uint *)(puVar9 + 2) = local_a;
      *(undefined2 *)(puVar9 + 3) = 0;
      for (local_28 = 1; local_28 < local_a; local_28 = local_28 + 1) {
        iVar6 = iVar7;
        DEFI10_14_MAY_84_0002
                  (CONCAT11((char)((uint)&local_c >> 8),0xff),iVar7,iVar10,&local_c,unaff_SS,
                   local_1a,iStack_18);
        piVar3[local_28 * 2] = iVar6;
        piVar3[local_28 * 2 + 1] = iVar10;
        ((undefined2 *)puVar2)[local_28] = *(undefined2 *)(iVar6 + 3);
        local_1a = iVar6;
        iStack_18 = iVar10;
      }
      uVar4 = 2;
    }
  }
  return uVar4;
}


// ---- DEFRTB_30_MAY_84_021b @ 0031:021b

undefined2 __stdcall16far DEFRTB_30_MAY_84_021b(undefined4 param_1)

{
  undefined4 *puVar1;
  int iVar2;
  uint uVar3;
  int iVar4;
  undefined4 *puVar5;
  undefined2 uVar6;
  int iVar7;
  
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  puVar5 = (undefined4 *)(iVar4 + 0x126);
  iVar7 = (int)((ulong)*puVar5 >> 0x10);
  iVar2 = (int)*puVar5;
  if (iVar7 != 0 || iVar2 != 0) {
    uVar3 = SYSL_0090(iVar2,iVar7);
    if (0x7fff < uVar3) {
      DEHK07_31_OCT_83_0002(0xfeca,iVar4,uVar6);
    }
  }
  iVar7 = (int)((ulong)*(undefined4 *)(iVar4 + 0x13a) >> 0x10);
  iVar2 = (int)*(undefined4 *)(iVar4 + 0x13a);
  if (iVar7 != 0 || iVar2 != 0) {
    uVar3 = SYSL_0090(iVar2,iVar7);
    if (0x7fff < uVar3) {
      DEHK07_31_OCT_83_0002(0xfeca,iVar4,uVar6);
    }
  }
  for (iVar2 = 0x18; iVar2 != 0; iVar2 = iVar2 + -1) {
    puVar1 = puVar5;
    puVar5 = (undefined4 *)((int)puVar5 + 1);
    *(undefined1 *)puVar1 = 0;
  }
  return 2;
}


// ---- FUN_0031_0293 @ 0031:0293

int FUN_0031_0293(undefined4 param_1,undefined4 *param_2)

{
  int *piVar1;
  undefined4 uVar2;
  int iVar3;
  int in_DX;
  int iVar4;
  undefined4 *puVar5;
  int *piVar6;
  undefined2 uVar7;
  bool bVar8;
  int local_12;
  int local_e;
  int local_c;
  undefined4 local_a;
  undefined4 local_6;
  
  puVar5 = (undefined4 *)param_2;
  uVar7 = (undefined2)((ulong)param_2 >> 0x10);
  bVar8 = true;
  if (param_1._2_2_ == 0 && (int)param_1 == 0) goto LAB_0031_02fa;
  local_12 = *(int *)((int)param_1 + 3);
  local_a = puVar5[5];
  local_6 = *param_2;
  local_c = *(int *)(puVar5 + 2);
  local_e = 0;
  do {
    bVar8 = local_c - local_e == 0;
    piVar6 = (int *)((int)local_a + local_e * 2);
    iVar3 = local_c - local_e;
    do {
      iVar4 = iVar3;
      iVar3 = iVar4;
      if (iVar4 == 0) goto LAB_0031_02f3;
      do {
        if (iVar3 == 0) break;
        iVar3 = iVar3 + -1;
        piVar1 = piVar6;
        piVar6 = piVar6 + 1;
        bVar8 = local_12 == *piVar1;
      } while (!bVar8);
    } while (!bVar8);
    iVar4 = iVar4 - iVar3;
LAB_0031_02f3:
    in_DX = iVar4 + -1;
    bVar8 = in_DX == -1;
LAB_0031_02fa:
    if (bVar8) {
      return -1;
    }
    iVar3 = in_DX + local_e;
    uVar2 = *(undefined4 *)((int)local_6 + iVar3 * 4);
    if ((int)((ulong)uVar2 >> 0x10) == param_1._2_2_ && (int)uVar2 == (int)param_1) {
      *(int *)(puVar5 + 3) = iVar3;
      return iVar3;
    }
    local_e = iVar3 + 1;
  } while( true );
}


// ---- DEFRTB_30_MAY_84_0334 @ 0031:0334

undefined2 __stdcall16far DEFRTB_30_MAY_84_0334(undefined4 param_1,undefined4 param_2)

{
  int iVar1;
  undefined2 uVar2;
  
  iVar1 = FUN_0031_0293((int)param_1,(int)((ulong)param_1 >> 0x10),(int)param_2 + 0x126,
                        (int)((ulong)param_2 >> 0x10));
  if (iVar1 == -1) {
    uVar2 = 0;
  }
  else {
    uVar2 = 0xff;
  }
  return uVar2;
}


// ---- DEFRTB_30_MAY_84_035e @ 0031:035e

undefined2 __stdcall16far DEFRTB_30_MAY_84_035e(undefined4 param_1)

{
  return *(undefined2 *)((int)param_1 + 0x12e);
}


// ---- DEFRTB_30_MAY_84_0381 @ 0031:0381

void __stdcall16far DEFRTB_30_MAY_84_0381(void)

{
  return;
}


// ---- FUN_0031_03a3 @ 0031:03a3

int FUN_0031_03a3(undefined2 *param_1,undefined2 *param_2,undefined4 *param_3,undefined4 param_4)

{
  undefined4 *puVar1;
  undefined4 *puVar2;
  int *piVar3;
  int *piVar4;
  int iVar5;
  int iVar6;
  undefined4 *puVar7;
  undefined4 *puVar8;
  undefined4 *puVar9;
  undefined2 uVar10;
  undefined2 unaff_SS;
  bool bVar11;
  undefined4 local_16;
  undefined2 local_12;
  undefined2 local_10;
  
  bVar11 = &stack0x0000 == (undefined1 *)0x1e;
  uVar10 = (undefined2)((ulong)param_3 >> 0x10);
  puVar7 = (undefined4 *)param_3;
  piVar4 = (int *)(int *)puVar7[5];
  iVar5 = *(int *)(puVar7 + 2);
  do {
    iVar6 = iVar5;
    iVar5 = iVar6;
    if (iVar6 == 0) goto LAB_0031_03cf;
    do {
      if (iVar5 == 0) break;
      iVar5 = iVar5 + -1;
      piVar3 = piVar4;
      piVar4 = piVar4 + 1;
      bVar11 = *piVar3 == -1;
    } while (!bVar11);
  } while (!bVar11);
  iVar6 = iVar6 - iVar5;
LAB_0031_03cf:
  *(int *)(puVar7 + 3) = iVar6 + -1;
  if (iVar6 + -1 == -1) {
    if (*(uint *)((int)puVar7 + 10) <= *(uint *)(puVar7 + 2)) {
      puVar8 = &local_16;
      puVar9 = puVar7;
      for (iVar5 = 0x14; iVar5 != 0; iVar5 = iVar5 + -1) {
        puVar2 = puVar8;
        puVar8 = (undefined4 *)((int)puVar8 + 1);
        puVar1 = puVar9;
        puVar9 = (undefined4 *)((int)puVar9 + 1);
        *(undefined1 *)puVar2 = *(undefined1 *)puVar1;
      }
      iVar5 = DETB01_12_JUL_83_0002(puVar7,uVar10);
      if (-1 < iVar5) {
        local_16 = puVar7[5];
        local_12 = 2;
        local_10 = 2;
        iVar5 = DETB01_12_JUL_83_0002(&local_16,unaff_SS);
      }
      if (iVar5 < 0) {
        return iVar5;
      }
      *(int *)(puVar7 + 5) = (int)local_16;
      *(undefined2 *)((int)puVar7 + 0x16) = (int)((ulong)local_16 >> 0x10);
    }
    *(undefined2 *)(puVar7 + 3) = *(undefined2 *)(puVar7 + 2);
    *(int *)(puVar7 + 2) = *(int *)(puVar7 + 2) + 1;
    iVar5 = DEIDSH_17_JAN_84_037f((int)param_4,(int)((ulong)param_4 >> 0x10));
    if (iVar5 < 0) {
      return iVar5;
    }
  }
  puVar8 = puVar7;
  UTARI2_0002(*(int *)(puVar7 + 3) << 1,(int)puVar7[5],(int)((ulong)puVar7[5] >> 0x10));
  *param_1 = puVar8;
  ((undefined2 *)param_1)[1] = uVar10;
  UTARI2_0002(*(int *)(puVar7 + 3) << 2,(int)*param_3,(int)((ulong)*param_3 >> 0x10));
  *param_2 = puVar7;
  ((undefined2 *)param_2)[1] = uVar10;
  return 2;
}


// ---- DEFRTB_30_MAY_84_04b5 @ 0031:04b5

int __stdcall16far DEFRTB_30_MAY_84_04b5(undefined4 param_1,undefined4 param_2)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 unaff_SS;
  undefined2 *local_10;
  int *local_c;
  int local_8;
  undefined2 uStack_6;
  
  uVar2 = (undefined2)((ulong)param_2 >> 0x10);
  iVar1 = (int)param_2 + 0x126;
  _local_8 = CONCAT22(uVar2,iVar1);
  if (param_1._2_2_ != 0 || (int)param_1 != 0) {
    iVar1 = FUN_0031_03a3(&local_10,unaff_SS,&local_c,unaff_SS,iVar1,uVar2,(int)param_2,uVar2);
    if (iVar1 < 0) {
      return iVar1;
    }
    *local_c = (int)param_1;
    ((int *)local_c)[1] = param_1._2_2_;
    *local_10 = *(undefined2 *)((int)param_1 + 3);
  }
  return 2;
}


// ---- DEFRTB_30_MAY_84_051c @ 0031:051c

undefined2 __stdcall16far DEFRTB_30_MAY_84_051c(undefined4 param_1,undefined4 param_2)

{
  int iVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined4 local_8;
  
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  iVar3 = (int)param_2;
  local_8 = (undefined4 *)CONCAT22(uVar4,(undefined4 *)(iVar3 + 0x126));
  iVar1 = FUN_0031_0293((int)param_1,(int)((ulong)param_1 >> 0x10),(undefined4 *)(iVar3 + 0x126),
                        uVar4);
  if (iVar1 != -1) {
    *(int *)(iVar3 + 0x132) = iVar1;
    uVar5 = (undefined2)((ulong)*local_8 >> 0x10);
    iVar2 = (int)*local_8;
    *(undefined2 *)(iVar2 + iVar1 * 4) = 0;
    *(undefined2 *)(iVar2 + iVar1 * 4 + 2) = 0;
    *(undefined2 *)((int)*(undefined4 *)(iVar3 + 0x13a) + iVar1 * 2) = 0xffff;
  }
  return 2;
}


// ---- DEFRTB_30_MAY_84_058f @ 0031:058f

void __stdcall16far
DEFRTB_30_MAY_84_058f(undefined4 param_1,uint param_2,undefined4 param_3,undefined4 param_4)

{
  undefined4 uVar1;
  undefined2 uVar2;
  undefined2 local_6;
  
  for (local_6 = 0; local_6 < param_2; local_6 = local_6 + 1) {
    uVar1 = *(undefined4 *)((int)param_3 + local_6 * 4);
    uVar2 = FUN_0031_0293((int)uVar1,(int)((ulong)uVar1 >> 0x10),(int)param_4 + 0x126,
                          (int)((ulong)param_4 >> 0x10));
    *(undefined2 *)((int)param_1 + local_6 * 2) = uVar2;
  }
  return;
}


