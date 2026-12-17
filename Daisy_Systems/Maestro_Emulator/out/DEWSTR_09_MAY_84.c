// ---- DEWSTR_09_MAY_84_0002 @ 00b5:0002

uint __stdcall16far
DEWSTR_09_MAY_84_0002
          (undefined2 param_1,uint *param_2,undefined4 param_3,undefined4 *param_4,
          undefined4 param_5)

{
  undefined4 uVar1;
  uint uVar2;
  int iVar3;
  uint uVar4;
  undefined1 uVar6;
  uint uVar5;
  int iVar7;
  undefined2 *puVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  uint uVar11;
  int iVar12;
  uint uVar13;
  uint uVar14;
  uint local_26;
  uint local_24;
  int local_22;
  
  uVar9 = (undefined2)((ulong)param_5 >> 0x10);
  iVar7 = (int)param_5;
  *param_2 = *(uint *)(iVar7 + 0xa4);
  uVar10 = (undefined2)((ulong)*(undefined4 *)(iVar7 + 0x9c) >> 0x10);
  uVar2 = (uint)*(undefined4 *)(iVar7 + 0x9c);
  local_22 = 4;
  for (local_26 = 1; local_26 < *param_2; local_26 = local_26 + 1) {
    uVar1 = *(undefined4 *)(uVar2 + local_26 * 0x10 + 8);
    uVar11 = (uint)((ulong)uVar1 >> 0x10);
    iVar3 = (int)uVar1;
    uVar4 = 0;
    uVar5 = uVar2;
    uVar13 = 0;
    uVar14 = 0;
    while ((uVar6 = (undefined1)(uVar4 >> 8),
           DEFI07_31_OCT_83_0002(CONCAT11(uVar6,0xff),CONCAT11(uVar6,1),uVar13,uVar14,iVar3,uVar11),
           uVar11 != 0 || iVar3 != 0 && (uVar4 = uVar11 | uVar5, uVar4 != 0))) {
      local_22 = local_22 + 4;
      uVar13 = uVar5;
      uVar14 = uVar11;
    }
  }
  uVar5 = DEFR04_16_APR_84_06cf
                    (0xffff,(undefined4 *)param_4,(int)((ulong)param_4 >> 0x10),(int)param_3,
                     (int)((ulong)param_3 >> 0x10),local_22,iVar7,uVar9);
  if (uVar5 < 0x8000) {
    uVar1 = *(undefined4 *)(iVar7 + 0x38);
    uVar9 = (undefined2)((ulong)*param_4 >> 0x10);
    puVar8 = (undefined2 *)(undefined2 *)*param_4;
    *(undefined1 *)((int)puVar8 + 5) = 10;
    UTARI2_0002(*(undefined2 *)((int)puVar8 + 1),(int)*param_4,(int)((ulong)*param_4 >> 0x10));
    *puVar8 = (int)uVar1;
    puVar8[1] = (int)((ulong)uVar1 >> 0x10);
    local_24 = 1;
    for (local_26 = 1; local_26 < *param_2; local_26 = local_26 + 1) {
      uVar1 = *(undefined4 *)(uVar2 + local_26 * 0x10 + 8);
      iVar12 = (int)((ulong)uVar1 >> 0x10);
      iVar3 = (int)uVar1;
      uVar5 = uVar2;
      uVar13 = 0;
      iVar7 = 0;
      while ((DEFI07_31_OCT_83_0002(0xff,1,uVar13,iVar7,iVar3,iVar12), iVar12 != 0 || iVar3 != 0 &&
             (iVar12 != 0 || uVar5 != 0))) {
        puVar8[local_24 * 2] = uVar5;
        puVar8[local_24 * 2 + 1] = iVar12;
        local_24 = local_24 + 1;
        uVar13 = uVar5;
        iVar7 = iVar12;
      }
    }
    *param_2 = local_24;
    uVar5 = 2;
  }
  return uVar5;
}


// ---- DEWSTR_09_MAY_84_0199 @ 00b5:0199

uint __stdcall16far DEWSTR_09_MAY_84_0199(undefined4 param_1)

{
  undefined4 uVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  uint uVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 local_16;
  undefined2 local_14;
  
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  iVar6 = (int)param_1;
  uVar8 = (undefined2)((ulong)*(undefined4 *)(iVar6 + 0x9c) >> 0x10);
  iVar4 = (int)*(undefined4 *)(iVar6 + 0x9c);
  local_14 = 2;
  local_16 = 1;
  do {
    if (*(int *)(iVar6 + 0xa4) - 1U < local_16) break;
    iVar3 = local_16 * 0x10;
    uVar1 = *(undefined4 *)(iVar4 + iVar3 + 8);
    if ((int)((ulong)uVar1 >> 0x10) != 0 || (int)uVar1 != 0) {
      uVar1 = *(undefined4 *)(iVar4 + iVar3 + 0xc);
      uVar2 = *(undefined4 *)(iVar4 + iVar3 + 8);
      uVar5 = DEFR05_27_MAR_84_00cb
                        ((int)uVar2,(int)((ulong)uVar2 >> 0x10),(int)uVar1,
                         (int)((ulong)uVar1 >> 0x10),iVar6,uVar7);
      if (0x7fff < uVar5) {
        local_14 = uVar5;
      }
    }
    local_16 = local_16 + 1;
  } while (local_16 != 0);
  *(undefined2 *)(iVar6 + 0xa4) = 1;
  return local_14;
}


// ---- DEWSTR_09_MAY_84_02eb @ 00b5:02eb

undefined2 __stdcall16far DEWSTR_09_MAY_84_02eb(undefined2 param_1,undefined4 param_2)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 local_10;
  
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  iVar3 = (int)param_2;
  uVar5 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 0x9c) >> 0x10);
  iVar2 = (int)*(undefined4 *)(iVar3 + 0x9c);
  local_10 = 1;
  do {
    if (*(int *)(iVar3 + 0xa4) - 1U < local_10) {
      return 2;
    }
    uVar1 = *(undefined4 *)(iVar2 + local_10 * 0x10);
    if ((int)((ulong)uVar1 >> 0x10) != 0 || (int)uVar1 != 0) {
      uVar1 = *(undefined4 *)(iVar2 + local_10 * 0x10);
      DEDR12_21_DEC_83_0002(param_1,(int)uVar1,(int)((ulong)uVar1 >> 0x10),iVar3,uVar4);
    }
    local_10 = local_10 + 1;
  } while (local_10 != 0);
  return 2;
}


// ---- FUN_00b5_03d5 @ 00b5:03d5

undefined2 FUN_00b5_03d5(undefined2 param_1,undefined4 *param_2,undefined4 param_3)

{
  int iVar1;
  uint uVar2;
  int iVar3;
  undefined4 *puVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  int iVar7;
  
  uVar5 = (undefined2)((ulong)param_3 >> 0x10);
  iVar3 = (int)param_3;
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  puVar4 = (undefined4 *)param_2;
  *(undefined1 *)((int)*(undefined4 *)(iVar3 + 2) + 3) = *(undefined1 *)((int)puVar4 + 0x1f);
  iVar7 = (int)((ulong)*param_2 >> 0x10);
  iVar1 = (int)*param_2;
  if (iVar7 != 0 || iVar1 != 0) {
    uVar2 = DETB03_12_JUL_83_0002(iVar1,iVar7);
    if (0x7fff < uVar2) {
      DEHK07_31_OCT_83_0002(uVar2,iVar3,uVar5);
    }
  }
  iVar7 = (int)((ulong)puVar4[1] >> 0x10);
  iVar1 = (int)puVar4[1];
  if (iVar7 != 0 || iVar1 != 0) {
    uVar2 = DETB03_12_JUL_83_0002(iVar1,iVar7);
    if (0x7fff < uVar2) {
      DEHK07_31_OCT_83_0002(uVar2,iVar3,uVar5);
    }
  }
  if ((int)((ulong)puVar4[4] >> 0x10) != 0 || (int)puVar4[4] != 0) {
    uVar2 = DEFR05_27_MAR_84_00cb
                      ((int)puVar4[4],(int)((ulong)puVar4[4] >> 0x10),(int)puVar4[5],
                       (int)((ulong)puVar4[5] >> 0x10),iVar3,uVar5);
    if (0x7fff < uVar2) {
      DEHK07_31_OCT_83_0002(uVar2,iVar3,uVar5);
    }
  }
  return param_1;
}


// ---- FUN_00b5_0487 @ 00b5:0487

int FUN_00b5_0487(undefined4 param_1,undefined4 param_2)

{
  byte bVar1;
  byte bVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  int *piVar6;
  int iVar7;
  undefined2 uVar8;
  int iVar9;
  int iVar10;
  undefined2 unaff_SS;
  uint local_20;
  int local_1e;
  undefined2 local_1c;
  int local_1a;
  undefined2 uStack_18;
  int *local_16;
  int local_12;
  undefined2 uStack_10;
  int local_e;
  undefined2 uStack_c;
  undefined2 local_a;
  undefined2 uStack_8;
  undefined4 local_6;
  
  iVar7 = (int)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  uStack_18 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 8) >> 0x10);
  local_1a = (int)*(undefined4 *)(iVar3 + 8);
  local_6 = 0;
  do {
    do {
      uVar8 = (undefined2)((ulong)param_2 >> 0x10);
      uVar4 = (undefined2)param_2;
      iVar9 = iVar3;
      DEFI10_14_MAY_84_0002
                (*(undefined2 *)(iVar3 + 0x1e),uVar4,uVar8,&local_1c,unaff_SS,(int)local_6,
                 (int)((ulong)local_6 >> 0x10));
      local_6 = CONCAT22(iVar7,iVar9);
      if (iVar7 == 0 && iVar9 == 0) {
        return 2;
      }
      uVar5 = uVar4;
      DEFI08_31_OCT_83_0002(uVar4,uVar8,local_1c);
      _local_a = CONCAT22(uVar8,uVar5);
      local_20 = 0;
      iVar9 = (int)((ulong)local_6 >> 0x10);
      bVar2 = 0xff;
      if (*(int *)((int)local_6 + 3) == *(int *)(local_1a + 3)) {
        bVar2 = 0;
      }
      iVar10 = CONCAT11((char)((ulong)local_6 >> 8),0xff);
      DEPG01_18_JUL_83_0002(0,iVar10,(int)local_6,iVar9,&local_20,unaff_SS,uVar4,uVar8);
      bVar1 = 0xff;
      if (iVar9 != 0 || iVar10 != 0) {
        bVar1 = 0;
      }
      bVar2 = bVar2 & bVar1;
      uVar4 = (undefined2)((ulong)local_6 >> 0x10);
      iVar9 = (int)local_6;
      bVar1 = DEFI21_12_JUL_83_0002
                        (*(undefined2 *)(iVar9 + 0xc),*(undefined2 *)(iVar9 + 0xe),
                         *(undefined2 *)(iVar9 + 10),*(undefined2 *)(iVar9 + 8),
                         *(undefined2 *)(local_1a + 0xc),*(undefined2 *)(local_1a + 0xe),
                         *(undefined2 *)(local_1a + 10),*(undefined2 *)(local_1a + 8));
    } while ((bVar1 & bVar2 & 1) == 0);
    uVar4 = (undefined2)((ulong)local_6 >> 0x10);
    iVar9 = (int)local_6;
    DEFI07_31_OCT_83_0002(0xff,6,0,0,iVar9,uVar4);
    _local_e = CONCAT22(uVar4,iVar9);
    UTARI2_0002(0x12,iVar9,uVar4);
    _local_12 = CONCAT22(uVar4,iVar9);
    local_1e = 0;
    local_20 = 0;
    do {
      if (*(int *)((int)_local_e + 0x10) - 1U < local_20) break;
      if ((*(int *)(iVar9 + local_20 * 0xe) == *(int *)(local_1a + 3)) ||
         (*(int *)(iVar9 + local_20 * 0xe + 7) == *(int *)(local_1a + 3))) {
        local_1e = local_1e + 1;
      }
      local_20 = local_20 + 1;
    } while (local_20 != 0);
    if (local_1e != 0) {
      iVar9 = DETB12_12_JUL_83_0002
                        (&local_16,unaff_SS,(int)*(undefined4 *)(iVar3 + 4),
                         (int)((ulong)*(undefined4 *)(iVar3 + 4) >> 0x10));
      if (iVar9 < 0) {
        return iVar9;
      }
      iVar10 = (int)((ulong)local_6 >> 0x10);
      iVar9 = (int)local_6;
      uVar4 = (undefined2)((ulong)local_16 >> 0x10);
      piVar6 = (int *)local_16;
      *local_16 = iVar9;
      piVar6[1] = iVar10;
      piVar6[2] = (int)_local_a;
      piVar6[3] = (int)((ulong)_local_a >> 0x10);
      piVar6[4] = *(int *)(iVar9 + 3);
      piVar6[5] = local_1e;
      *(undefined1 *)(piVar6 + 6) = *(undefined1 *)(iVar9 + 5);
    }
  } while( true );
}


// ---- FUN_00b5_0634 @ 00b5:0634

uint FUN_00b5_0634(undefined4 *param_1,undefined4 param_2)

{
  undefined4 uVar1;
  undefined1 uVar2;
  int iVar3;
  undefined4 *puVar4;
  undefined2 uVar5;
  uint uVar6;
  undefined2 *puVar7;
  undefined4 *puVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined2 unaff_SS;
  byte local_33;
  byte local_32;
  byte local_31;
  uint local_2e;
  uint local_2c;
  undefined2 local_2a;
  undefined2 local_28;
  undefined1 local_26 [4];
  undefined1 local_22 [4];
  undefined4 local_1e;
  undefined2 *local_1a;
  undefined4 *local_16;
  ulong local_12;
  undefined2 local_e;
  undefined2 uStack_c;
  undefined2 local_a;
  undefined2 uStack_8;
  undefined4 local_6;
  
  uVar9 = (undefined2)((ulong)param_2 >> 0x10);
  local_6 = *(undefined4 *)((int)param_2 + 2);
  uVar10 = (undefined2)((ulong)param_1 >> 0x10);
  puVar4 = (undefined4 *)param_1;
  local_1e = puVar4[2];
  DETB08_12_JUL_83_0002((int)*param_1,(int)((ulong)*param_1 >> 0x10));
  DETB08_12_JUL_83_0002((int)puVar4[1],(int)((ulong)puVar4[1] >> 0x10));
  do {
    iVar3 = DETB07_12_JUL_83_0002(&local_16,unaff_SS,(int)puVar4[1],(int)((ulong)puVar4[1] >> 0x10))
    ;
    if (iVar3 != 2) {
      return 2;
    }
    local_2c = 0;
    local_31 = 0xff;
    while ((local_2c < *(uint *)((int)(undefined4 *)local_16 + 10) && ((local_31 & 1) != 0))) {
      uVar11 = (undefined2)((ulong)*local_16 >> 0x10);
      uVar5 = (undefined2)*local_16;
      DEFI07_31_OCT_83_0002(0xff,6,0,0,uVar5,uVar11);
      _local_a = CONCAT22(uVar11,uVar5);
      UTARI2_0002(0x12,uVar5,uVar11);
      _local_e = CONCAT22(uVar11,uVar5);
      local_12 = 0;
      local_33 = 0;
      local_32 = 0;
      local_2e = 0;
      while (((uVar6 = *(uint *)((int)_local_a + 0x10), local_2e < uVar6 && ((local_32 & 1) == 0))
             && (uVar2 = (undefined1)(uVar6 >> 8), (local_33 & 1) == 0))) {
        uVar6 = (uint)local_12;
        DEFI07_31_OCT_83_0002
                  (CONCAT11(uVar2,0xff),CONCAT11(uVar2,1),uVar6,0,(int)*local_16,
                   (int)((ulong)*local_16 >> 0x10));
        local_12 = (ulong)uVar6;
        uVar5 = (undefined2)((ulong)_local_e >> 0x10);
        uVar11 = (undefined2)((ulong)local_1e >> 0x10);
        local_32 = 0xff;
        if (*(int *)((int)_local_e + local_2e * 0xe) != *(int *)((int)local_1e + 3)) {
          local_32 = 0;
        }
        local_33 = 0xff;
        if (*(int *)((int)_local_e + local_2e * 0xe + 7) != *(int *)((int)local_1e + 3)) {
          local_33 = 0;
        }
        local_2e = local_2e + 1;
      }
      if (((local_32 & 1) != 0) || ((local_33 & 1) != 0)) {
        uVar6 = DETB12_12_JUL_83_0002
                          (&local_1a,unaff_SS,(int)*param_1,(int)((ulong)*param_1 >> 0x10));
        if (0x7fff < uVar6) {
          return uVar6;
        }
        uVar1 = *local_16;
        uVar5 = (undefined2)((ulong)local_1a >> 0x10);
        puVar7 = (undefined2 *)local_1a;
        *local_1a = (int)uVar1;
        puVar7[1] = (int)((ulong)uVar1 >> 0x10);
        uVar1 = ((undefined4 *)local_16)[1];
        puVar7[2] = (int)uVar1;
        puVar7[3] = (int)((ulong)uVar1 >> 0x10);
        uVar11 = (undefined2)(local_12 >> 0x10);
        iVar3 = (int)local_12;
        puVar7[4] = iVar3;
        puVar7[5] = uVar11;
        puVar7[10] = *(undefined2 *)((int)_local_e + (local_2e - 1) * 0xe + 7);
        puVar7[6] = *(undefined2 *)(iVar3 + 10);
        puVar7[7] = *(undefined2 *)(iVar3 + 0xc);
        DEWR08_20_JUL_83_0002(0x1c6,puVar7 + 8,uVar5,iVar3,uVar11);
        uVar5 = (undefined2)((ulong)local_1a >> 0x10);
        puVar7 = (undefined2 *)local_1a;
        *(byte *)(puVar7 + 0xb) = ~(local_32 ^ local_33);
        *(undefined1 *)((int)puVar7 + 0x17) = 0;
        if ((*(byte *)(puVar7 + 0xb) & 1) == 0) {
          iVar3 = (int)local_12;
          uVar11 = (undefined2)(local_12 >> 0x10);
          if ((local_33 & 1) != 0) {
            puVar7[6] = puVar7[8];
            puVar7[7] = puVar7[9];
            puVar7[8] = *(undefined2 *)(iVar3 + 10);
            puVar7[9] = *(undefined2 *)(iVar3 + 0xc);
            puVar7[10] = *(undefined2 *)((int)_local_e + (local_2e - 1) * 0xe);
            *(undefined1 *)((int)puVar7 + 0x17) = 0xff;
          }
          uVar5 = (undefined2)((ulong)local_16 >> 0x10);
          uVar12 = (undefined2)((ulong)local_6 >> 0x10);
          if (*(char *)((undefined4 *)local_16 + 3) == '\x03') {
            *(undefined1 *)((int)local_6 + 3) = 0;
          }
          else {
            *(undefined1 *)((int)local_6 + 3) = 1;
          }
          local_2a = 0;
          local_28 = 0;
          uVar1 = ((undefined4 *)local_16)[1];
          uVar6 = DEDISC_20_DEC_84_2203
                            (&local_2a,unaff_SS,&local_2a,unaff_SS,&local_2a,unaff_SS,&local_2a,
                             unaff_SS,puVar4 + 7,uVar10,local_26,unaff_SS,local_22,unaff_SS,iVar3,
                             uVar11,(int)uVar1,(int)((ulong)uVar1 >> 0x10),(int)*local_16,
                             (int)((ulong)*local_16 >> 0x10),(int)param_2,uVar9);
          if ((int)uVar6 < 0) {
            return uVar6;
          }
          uVar5 = (undefined2)((ulong)local_16 >> 0x10);
          puVar8 = (undefined4 *)local_16;
          *(int *)local_16 = local_22._0_2_;
          *(undefined2 *)((int)puVar8 + 2) = local_22._2_2_;
          *(int *)(puVar8 + 1) = local_26._0_2_;
          *(undefined2 *)((int)puVar8 + 6) = local_26._2_2_;
        }
      }
      local_2c = local_2c + 1;
      local_31 = local_32 ^ local_33;
    }
  } while( true );
}


// ---- FUN_00b5_0927 @ 00b5:0927

void FUN_00b5_0927(undefined4 *param_1,undefined4 param_2)

{
  undefined4 uVar1;
  undefined2 uVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  undefined4 *puVar6;
  undefined2 uVar7;
  undefined4 *puVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  undefined2 unaff_SS;
  undefined4 **ppuVar14;
  undefined1 local_62 [56];
  undefined2 local_2a;
  undefined1 local_27;
  undefined1 local_26;
  uint local_24;
  int local_22;
  int local_20;
  undefined4 local_1a;
  undefined4 *local_16;
  int iStack_14;
  undefined4 local_12;
  undefined4 *local_e;
  undefined4 local_a;
  undefined4 *local_6;
  
  local_6 = (undefined4 *)0x0;
  uVar9 = (undefined2)((ulong)param_2 >> 0x10);
  iVar5 = (int)param_2;
  local_24 = DEROUC_11_MAY_84_0306(local_62,unaff_SS,iVar5,uVar9);
  if (local_24 < 0x8000) {
    local_26 = 0;
    uVar10 = (undefined2)((ulong)param_1 >> 0x10);
    puVar6 = (undefined4 *)param_1;
    local_2a = *(undefined2 *)(puVar6 + 7);
    DETB14_12_JUL_83_0002(&local_22,unaff_SS,(int)*param_1,(int)((ulong)*param_1 >> 0x10));
    local_20 = 0;
    do {
      if (local_22 == 0) {
        *(undefined2 *)(puVar6 + 7) = local_2a;
        uVar3 = 2;
        break;
      }
      local_22 = local_22 + -1;
      local_24 = DETB06_12_JUL_83_0002
                           (local_22,&local_e,unaff_SS,(int)*param_1,(int)((ulong)*param_1 >> 0x10))
      ;
      if ((int)local_24 < 0) {
LAB_00b5_09f6:
        if ((int)local_24 < 0) {
LAB_00b5_0a72:
          if (-1 < (int)local_24) {
            local_24 = DEPG02_18_JUL_83_0002
                                 (&local_2a,unaff_SS,(int)((undefined4 *)local_e)[1],
                                  (int)((ulong)((undefined4 *)local_e)[1] >> 0x10),
                                  (int)((undefined4 *)local_6)[1],
                                  (int)((ulong)((undefined4 *)local_6)[1] >> 0x10),(int)*local_e,
                                  (int)((ulong)*local_e >> 0x10),(int)*local_6,
                                  (int)((ulong)*local_6 >> 0x10),iVar5,uVar9);
          }
          uVar3 = local_24;
          if (0x7fff < local_24) break;
        }
        else {
          uVar11 = (undefined2)((ulong)local_6 >> 0x10);
          puVar8 = (undefined4 *)local_6;
          local_20 = *(int *)((int)puVar8 + 10);
          local_27 = *(undefined1 *)(puVar8 + 3);
          if ((*(byte *)((int)(undefined4 *)local_e + 0x16) & 1) != 0) {
            local_24 = DEFR03_22_MAR_84_02b0
                                 (0xff,puVar8,uVar11,(int)*local_e,(int)((ulong)*local_e >> 0x10),
                                  iVar5,uVar9);
            DEFR15_31_OCT_83_0002
                      (*(undefined2 *)((int)puVar6 + 0x1a),*(undefined2 *)(puVar6 + 6),(int)*local_6
                       ,(int)((ulong)*local_6 >> 0x10),iVar5,uVar9);
            local_24 = DEFI04_10_MAY_84_0002
                                 ((undefined4 *)local_6 + 1,(int)((ulong)local_6 >> 0x10),
                                  (int)*local_6,(int)((ulong)*local_6 >> 0x10),iVar5,uVar9);
            goto LAB_00b5_0a72;
          }
        }
        if ((int)((ulong)*local_6 >> 0x10) == 0 && (int)*local_6 == 0) {
          local_1a = 0;
          iVar4 = (int)((ulong)local_e >> 0x10);
          puVar8 = (undefined4 *)local_e;
          DEFI14_31_OCT_83_0002
                    (CONCAT11((char)((uint)&local_1a >> 8),0xff),*(undefined2 *)(puVar8 + 5),
                     &local_1a,unaff_SS,iVar5,uVar9);
          _local_16 = (undefined4 *)CONCAT22(iVar4,puVar8);
          uVar11 = (undefined2)local_1a;
          uVar13 = (undefined2)((ulong)local_1a >> 0x10);
          if ((iVar4 != 0 || puVar8 != (undefined4 *)0x0) && (*(char *)((int)puVar8 + 5) == '\x04'))
          goto LAB_00b5_0b20;
          uVar3 = DEROUC_11_MAY_84_0f4b
                            ((uint)((undefined4 *)local_e + 4) & 0xff00,uVar11,uVar13,puVar8,iVar4,
                             (undefined4 *)local_e + 4,(int)((ulong)local_e >> 0x10),local_62,
                             unaff_SS,iVar5,uVar9);
        }
        else {
          iVar4 = (int)((ulong)*local_6 >> 0x10);
          puVar8 = (undefined4 *)(undefined4 *)*local_6;
          uVar13 = (undefined2)((ulong)((undefined4 *)local_6)[1] >> 0x10);
          uVar11 = (undefined2)((undefined4 *)local_6)[1];
LAB_00b5_0b20:
          uVar3 = DEROUC_11_MAY_84_0d6e(uVar11,uVar13,puVar8,iVar4,local_62,unaff_SS,iVar5,uVar9);
        }
        local_24 = uVar3;
        if (-1 < (int)uVar3) goto LAB_00b5_0b58;
LAB_00b5_0bb3:
        local_24 = uVar3;
        if (0x7fff < uVar3) break;
        uVar11 = SUB42(local_62._8_4_,2);
        iVar4 = (int)local_62._8_4_;
        uVar1 = *local_e;
        *(undefined2 *)(iVar4 + 4) = (int)uVar1;
        *(undefined2 *)(iVar4 + 6) = (int)((ulong)uVar1 >> 0x10);
        uVar13 = (undefined2)((ulong)local_e >> 0x10);
        puVar8 = (undefined4 *)local_e;
        uVar1 = puVar8[1];
        *(undefined2 *)(iVar4 + 8) = (int)uVar1;
        *(undefined2 *)(iVar4 + 10) = (int)((ulong)uVar1 >> 0x10);
        uVar1 = puVar8[2];
        *(undefined2 *)(iVar4 + 0xc) = (int)uVar1;
        *(undefined2 *)(iVar4 + 0xe) = (int)((ulong)uVar1 >> 0x10);
        *(undefined1 *)(iVar4 + 0x13) = *(undefined1 *)((int)puVar8 + 0x17);
        *(undefined2 *)(iVar4 + 0x44) = *(undefined2 *)(puVar6 + 6);
        *(undefined2 *)(iVar4 + 0x46) = *(undefined2 *)((int)puVar6 + 0x1a);
        *(undefined1 *)(iVar4 + 0x16) = 0;
        local_24 = DEROUT_09_MAY_84_0e41(local_62,unaff_SS,iVar5,uVar9);
        uVar3 = local_24;
        if ((int)local_24 < 0) break;
        uVar11 = (undefined2)((ulong)local_6 >> 0x10);
        puVar8 = (undefined4 *)local_6;
        *(int *)local_6 = (int)local_62._20_4_;
        *(undefined2 *)((int)puVar8 + 2) = SUB42(local_62._20_4_,2);
        *(int *)(puVar8 + 1) = (int)local_62._24_4_;
        *(undefined2 *)((int)puVar8 + 6) = SUB42(local_62._24_4_,2);
      }
      else {
        local_12 = *local_e;
        uVar11 = (undefined2)((ulong)local_12 >> 0x10);
        if (local_20 == 0) {
          local_a = param_2;
          uVar12 = (undefined2)((ulong)puVar6[1] >> 0x10);
          uVar7 = (undefined2)puVar6[1];
          ppuVar14 = &local_6;
          iVar4 = (int)local_12 + 3;
          uVar13 = unaff_SS;
          uVar2 = UTARI2_0026(iVar5,uVar9,iVar5 + 8,uVar9);
          local_24 = DETB15_12_JUL_83_0002(0xff,2,uVar2,iVar4,uVar11,ppuVar14,uVar13,uVar7,uVar12);
          goto LAB_00b5_09f6;
        }
LAB_00b5_0b58:
        uVar11 = (undefined2)((ulong)local_e >> 0x10);
        puVar8 = (undefined4 *)local_e;
        if ((*(byte *)((int)puVar8 + 0x16) & 1) == 0) {
          *(int *)(puVar8 + 3) = *(int *)(puVar8 + 3) + *(int *)(puVar6 + 6);
          *(int *)((int)puVar8 + 0xe) = *(int *)((int)puVar8 + 0xe) + *(int *)((int)puVar6 + 0x1a);
          uVar3 = DEROUC_11_MAY_84_0f4b
                            ((uint)(puVar8 + 3) & 0xff00,(int)puVar6[5],
                             (int)((ulong)puVar6[5] >> 0x10),(int)puVar6[4],
                             (int)((ulong)puVar6[4] >> 0x10),puVar8 + 3,uVar11,local_62,unaff_SS,
                             iVar5,uVar9);
          goto LAB_00b5_0bb3;
        }
      }
      local_20 = local_20 + -1;
    } while ((local_20 != 0) ||
            (local_24 = DEROUC_11_MAY_84_0d6e
                                  ((int)((undefined4 *)local_6)[1],
                                   (int)((ulong)((undefined4 *)local_6)[1] >> 0x10),(int)*local_6,
                                   (int)((ulong)*local_6 >> 0x10),local_62,unaff_SS,iVar5,uVar9),
            uVar3 = local_24, -1 < (int)local_24));
    DEROUC_11_MAY_84_052d(uVar3,local_62,unaff_SS,iVar5,uVar9);
  }
  return;
}


// ---- DEWSTR_09_MAY_84_0cca @ 00b5:0cca

int __stdcall16far DEWSTR_09_MAY_84_0cca(undefined2 *param_1,undefined4 param_2,undefined4 param_3)

{
  undefined1 **ppuVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined1 **ppuVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  undefined1 local_5a [20];
  undefined1 local_46 [20];
  undefined1 *local_32;
  undefined1 local_26 [4];
  undefined1 local_22 [4];
  undefined1 local_1e [4];
  undefined2 local_1a;
  undefined2 local_18;
  undefined2 local_16;
  undefined1 local_14;
  undefined1 local_13;
  int local_12;
  int local_10;
  undefined2 local_e;
  int local_c;
  undefined2 uStack_a;
  int local_8;
  undefined2 uStack_6;
  
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  iVar3 = (int)param_2;
  if (*(char *)(iVar3 + 5) == '\x03') {
    return 2;
  }
  uVar7 = (undefined2)((ulong)param_3 >> 0x10);
  iVar4 = (int)param_3;
  uStack_6 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 2) >> 0x10);
  local_8 = (int)*(undefined4 *)(iVar4 + 2);
  local_c = iVar4 + 0x9c;
  ppuVar5 = &local_32;
  local_10 = iVar4;
  local_e = uVar7;
  uStack_a = uVar7;
  for (iVar2 = 0x20; iVar2 != 0; iVar2 = iVar2 + -1) {
    ppuVar1 = ppuVar5;
    ppuVar5 = (undefined1 **)((int)ppuVar5 + 1);
    *(undefined1 *)ppuVar1 = 0;
  }
  local_13 = *(undefined1 *)(local_8 + 3);
  local_32 = local_46;
  local_16 = *(undefined2 *)(local_c + 8);
  local_12 = DETB02_12_JUL_83_0002(500,0x32,0x14,0,0x18,local_32,unaff_SS);
  if (local_12 < 0) {
    return local_12;
  }
  local_12 = DETB02_12_JUL_83_0002(500,10,10,0,0xe,local_5a,unaff_SS);
  if (-1 < local_12) {
    DETB08_12_JUL_83_0002(local_32,unaff_SS);
    DETB08_12_JUL_83_0002(local_5a,unaff_SS);
    local_12 = DEFI04_10_MAY_84_0002(local_26,unaff_SS,iVar3,uVar6,iVar4,uVar7);
    local_12 = DEFR03_22_MAR_84_02b0(0xff,local_22,unaff_SS,iVar3,uVar6,iVar4,uVar7);
    local_12 = DEFI04_10_MAY_84_0002(local_1e,unaff_SS,local_22._0_2_,local_22._2_2_,iVar4,uVar7);
  }
  if (-1 < local_12) {
    local_1a = *param_1;
    local_18 = ((undefined2 *)param_1)[1];
    DEFR02_11_MAR_84_0002(local_18,local_1a,local_22._0_2_,local_22._2_2_);
    local_14 = 3;
    local_12 = FUN_00b5_0487(&local_32,unaff_SS,iVar4,uVar7);
  }
  if (-1 < local_12) {
    if (*(char *)(iVar3 + 5) != '\x04') {
      local_14 = 4;
      local_12 = FUN_00b5_0487(&local_32,unaff_SS,iVar4,uVar7);
      if (local_12 < 0) goto LAB_00b5_0e6e;
    }
    local_14 = 0xff;
    local_12 = FUN_00b5_0634(&local_32,unaff_SS,iVar4,uVar7);
    if (-1 < local_12) {
      local_12 = FUN_00b5_0927(&local_32,unaff_SS,iVar4,uVar7);
    }
  }
LAB_00b5_0e6e:
  iVar3 = FUN_00b5_03d5(local_12,&local_32,unaff_SS,iVar4,uVar7);
  return iVar3;
}


