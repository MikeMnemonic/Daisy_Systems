// ---- FUN_007b_0002 @ 007b:0002

void FUN_007b_0002(undefined4 *param_1,undefined4 param_2)

{
  uint in_AX;
  int iVar1;
  undefined4 *puVar2;
  undefined2 uVar3;
  int iVar4;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  puVar2 = (undefined4 *)param_1;
  if ((*(int *)((int)puVar2 + 10) != 0) || (*(int *)(puVar2 + 3) != 0)) {
    DEPRMP_09_MAY_84_043f(in_AX & 0xff00,(int)param_2,(int)((ulong)param_2 >> 0x10));
  }
  iVar4 = (int)((ulong)*param_1 >> 0x10);
  iVar1 = (int)*param_1;
  if (iVar4 != 0 || iVar1 != 0) {
    SYSL_0090(iVar1,iVar4);
  }
  *(undefined2 *)param_1 = 0;
  *(undefined2 *)((int)puVar2 + 2) = 0;
  *(undefined2 *)(puVar2 + 1) = 0;
  return;
}


// ---- FUN_007b_0055 @ 007b:0055

int FUN_007b_0055(int *param_1,undefined4 param_2,undefined4 param_3)

{
  uint *puVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  uint uVar4;
  undefined4 uVar5;
  int iVar6;
  uint uVar7;
  int iVar8;
  undefined1 *puVar9;
  undefined1 *puVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  undefined2 unaff_SS;
  int local_22;
  undefined1 local_1e [4];
  int local_1a;
  undefined1 *local_18;
  int local_14;
  undefined2 uStack_12;
  int local_10;
  undefined2 uStack_e;
  int local_c;
  undefined2 uStack_a;
  undefined4 *local_8;
  int local_4;
  
  uVar11 = (undefined2)((ulong)param_3 >> 0x10);
  local_8 = (undefined4 *)*(undefined4 *)((int)param_3 + 0x1a);
  uVar12 = (undefined2)((ulong)param_2 >> 0x10);
  uVar5 = *(undefined4 *)((int)param_2 + 0x1a);
  uVar13 = (undefined2)((ulong)uVar5 >> 0x10);
  iVar8 = (int)uVar5;
  uVar5 = *(undefined4 *)((int)param_2 + 0x74);
  uStack_e = (undefined2)((ulong)uVar5 >> 0x10);
  local_10 = (int)uVar5;
  local_c = iVar8;
  uStack_a = uVar13;
  UTARI2_0002(*(undefined2 *)(iVar8 + 0x11),iVar8 + 0xf,uVar13);
  _local_14 = CONCAT22(uVar13,iVar8);
  iVar6 = *param_1 * 0x1a;
  local_4 = *(int *)(local_10 + iVar6);
  uVar7 = *(uint *)(local_10 + iVar6 + 2);
  puVar1 = (uint *)(iVar8 + local_4 * 8 + 2);
  uVar4 = *puVar1;
  iVar8 = *(int *)(iVar8 + local_4 * 8 + 4);
  *(int *)(local_c + 8) = uVar7 + *puVar1;
  *(int *)(local_c + 10) = iVar8 + (uint)CARRY2(uVar7,uVar4);
  local_1a = *(int *)(local_10 + iVar6 + 0x18);
  local_18 = (undefined1 *)0x0;
  uVar7 = SYSL_0087(0,local_1a,0,&local_18,unaff_SS);
  if (uVar7 < 0x8000) {
    uVar12 = (undefined2)((ulong)local_18 >> 0x10);
    puVar9 = (undefined1 *)local_18;
    for (iVar8 = local_1a; iVar8 != 0; iVar8 = iVar8 + -1) {
      puVar2 = puVar9;
      puVar9 = puVar9 + 1;
      *puVar2 = 0;
    }
    uVar7 = FILEL_003f(local_c + 0xe,uStack_a,&local_1a,unaff_SS,(undefined1 *)local_18,uVar12,
                       local_c + 8,uStack_a,*(undefined2 *)(local_c + 4),
                       *(undefined2 *)(local_c + 6),(int)*local_8,(int)((ulong)*local_8 >> 0x10));
    if (uVar7 < 0x8000) {
      local_22 = DECLIB_27_DEC_84_021c
                           (local_1e,unaff_SS,local_1a,(int *)param_1,(int)((ulong)param_1 >> 0x10),
                            *(undefined2 *)(local_10 + *param_1 * 0x1a + 4),
                            local_10 + *param_1 * 0x1a + 5,uStack_e,(int)param_3,uVar11);
    }
    else {
      local_22 = -0x11a;
    }
    uVar11 = (undefined2)((ulong)local_18 >> 0x10);
    if (-1 < local_22) {
      puVar10 = local_1e._0_2_;
      puVar9 = (undefined1 *)local_18;
      for (iVar8 = local_1a; iVar8 != 0; iVar8 = iVar8 + -1) {
        puVar3 = puVar10;
        puVar10 = puVar10 + 1;
        puVar2 = puVar9;
        puVar9 = puVar9 + 1;
        *puVar3 = *puVar2;
      }
    }
    SYSL_0090((undefined1 *)local_18,uVar11);
  }
  else {
    local_22 = -0x179;
  }
  return local_22;
}


// ---- FUN_007b_01bb @ 007b:01bb

void FUN_007b_01bb(undefined4 param_1,undefined4 param_2)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  uint uVar4;
  byte bVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 unaff_SS;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined1 local_29 [3];
  undefined1 local_26 [2];
  undefined2 local_24;
  int local_22;
  int iStack_20;
  int local_1e;
  undefined2 uStack_1c;
  undefined2 local_1a;
  undefined2 local_18;
  undefined2 local_16;
  int local_14;
  int iStack_12;
  undefined1 local_10 [2];
  int local_e;
  int iStack_c;
  undefined4 local_a;
  int local_6;
  int iStack_4;
  
  uVar9 = (undefined2)((ulong)param_2 >> 0x10);
  iVar6 = (int)param_2;
  local_a = *(undefined4 *)(iVar6 + 2);
  uVar10 = (undefined2)((ulong)param_1 >> 0x10);
  iVar7 = (int)param_1;
  iStack_4 = (int)((ulong)*(undefined4 *)(iVar7 + 0x12) >> 0x10);
  local_6 = (int)*(undefined4 *)(iVar7 + 0x12);
  local_18 = (undefined2)((ulong)*(undefined4 *)(iVar6 + 0x74) >> 0x10);
  local_1a = (undefined2)*(undefined4 *)(iVar6 + 0x74);
  uStack_1c = (undefined2)((ulong)*(undefined4 *)(local_6 + 0x74) >> 0x10);
  local_1e = (int)*(undefined4 *)(local_6 + 0x74);
  *(undefined2 *)(iVar7 + 4) = 0;
  uVar12 = 0;
  uVar11 = 0;
  while( true ) {
    iVar3 = iStack_4;
    iVar8 = local_6;
    DEFI10_14_MAY_84_0002
              (CONCAT11((char)((uint)local_10 >> 8),0xff),local_6,iStack_4,local_10,unaff_SS,uVar11,
               uVar12);
    _local_e = CONCAT22(iVar3,iVar8);
    if (iVar3 == 0 && iVar8 == 0) break;
    *(int *)(iVar7 + 4) = *(int *)(iVar7 + 4) + 1;
    if ((*(char *)(iVar8 + 5) == '\x02') || (*(char *)(iVar8 + 5) == '\x05')) {
      local_24 = 0;
      DEFI07_31_OCT_83_0002(0xff,1,0,0,iVar8,iVar3);
      _local_14 = CONCAT22(iVar3,iVar8);
      if (iVar3 == 0 && iVar8 == 0) {
        *(undefined1 *)((int)_local_e + 5) = 0;
        DEHK07_31_OCT_83_0002(0xfe9c,iVar6,uVar9);
      }
      else {
        DEEX06_31_OCT_83_0002
                  (local_26,unaff_SS,&local_24,unaff_SS,*(undefined2 *)(iVar8 + 0xe),local_6,
                   iStack_4);
        _local_22 = CONCAT22(iVar3,iVar8);
        iVar2 = *(int *)((int)_local_14 + 0xe) * 0x1a;
        local_29[0] = *(undefined1 *)(local_1e + iVar2 + 0x14);
        uVar4 = DEOB12_31_DEC_84_105a
                          (CONCAT11((char)((uint)iVar2 >> 8),local_29[0]),&local_16,unaff_SS,
                           local_24,iVar8,iVar3,iVar6,uVar9);
        if ((int)uVar4 < 2) {
          local_29._1_2_ =
               DECLIB_27_DEC_84_083e
                         (&local_16,unaff_SS,local_24,(int)_local_22,(int)((ulong)_local_22 >> 0x10)
                          ,iVar6,uVar9);
          if ((int)local_29._1_2_ < 2) {
            local_16 = *(undefined2 *)((int)_local_14 + 0xe);
            uVar4 = FUN_007b_0055(&local_16,unaff_SS,local_6,iStack_4,iVar6,uVar9);
          }
          else {
            bVar5 = (byte)((uint)local_29._1_2_ >> 8);
            uVar4 = DEOB12_31_DEC_84_1111
                              (local_29._0_2_,(uint)bVar5 << 8,CONCAT11(bVar5,0xff),local_16,iVar6,
                               uVar9);
          }
        }
        if (0x7fff < uVar4) {
          DEHK07_31_OCT_83_0002(uVar4,iVar6,uVar9);
          uVar1 = *(undefined4 *)((int)local_a + 0x82);
          UTIO_0002(local_24,(int)_local_22,(int)((ulong)_local_22 >> 0x10),(int)uVar1,
                    (int)((ulong)uVar1 >> 0x10));
        }
        *(undefined2 *)((int)_local_14 + 0xe) = local_16;
      }
    }
    uVar12 = (undefined2)((ulong)_local_e >> 0x10);
    uVar11 = (undefined2)_local_e;
  }
  return;
}


// ---- FUN_007b_0371 @ 007b:0371

uint FUN_007b_0371(undefined4 param_1,undefined4 param_2)

{
  undefined4 uVar1;
  uint uVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined1 local_1b;
  uint uStack_1a;
  int local_16;
  int local_14;
  int local_12;
  undefined2 uStack_10;
  undefined4 *local_e;
  int local_a;
  undefined2 uStack_8;
  int local_6;
  int local_4;
  
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  iVar3 = (int)param_2;
  uStack_8 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 2) >> 0x10);
  local_a = (int)*(undefined4 *)(iVar3 + 2);
  local_e = (undefined4 *)*(undefined4 *)(iVar3 + 0x1a);
  uStack_1a = DECNFG_21_JUN_84_0239(&local_1b,unaff_SS,0x42,0,unaff_DS,iVar3,uVar5);
  if (-1 < (int)uStack_1a) {
    uVar6 = (undefined2)((ulong)param_1 >> 0x10);
    iVar4 = (int)param_1;
    uVar2 = DBXL_0075(*(undefined2 *)(iVar4 + 0x66),iVar4 + 0x16,uVar6,
                      (int)*(undefined4 *)(local_a + 0x6e),
                      (int)((ulong)*(undefined4 *)(local_a + 0x6e) >> 0x10));
    _local_1b = CONCAT21(uVar2,local_1b);
    if (uVar2 < 0x8000) {
      uVar1 = *(undefined4 *)(local_a + 0x6e);
      uVar2 = DBXL_003f(&local_16,unaff_SS,0xeff,0xeee,_local_1b,0xffff,uVar2 & 0xff00,
                        CONCAT11((char)((ulong)uVar1 >> 8),1),uVar2 & 0xff00,(int)uVar1,
                        (int)((ulong)uVar1 >> 0x10));
      uStack_1a = uVar2;
      if (0x7fff < uVar2) {
        uStack_1a = 0xfee0;
      }
      *(undefined2 *)(iVar4 + 0x12) = 0;
      *(undefined2 *)(iVar4 + 0x14) = 0;
      if (-1 < (int)uStack_1a) {
        uStack_1a = DEHK03_29_MAY_84_07ff
                              (iVar4 + 0x12,uVar6,local_16,local_14,(int)*local_e,
                               (int)((ulong)*local_e >> 0x10));
        local_e = (undefined4 *)*(undefined4 *)(iVar3 + 0x1a);
      }
      uVar2 = DBXL_007e(1,(int)*(undefined4 *)(local_a + 0x6e),
                        (int)((ulong)*(undefined4 *)(local_a + 0x6e) >> 0x10));
      if ((0x7fff < uVar2) && (-1 < (int)uStack_1a)) {
        uStack_1a = 0xfdeb;
      }
      DEDBX1_11_MAY_84_00ed
                ((int)*(undefined4 *)(local_a + 0x6e),
                 (int)((ulong)*(undefined4 *)(local_a + 0x6e) >> 0x10));
      if (-1 < (int)uStack_1a) {
        FUN_007b_01bb(iVar4,uVar6,iVar3,uVar5);
      }
      local_4 = (int)((ulong)*(undefined4 *)(iVar4 + 0x12) >> 0x10);
      local_6 = (int)*(undefined4 *)(iVar4 + 0x12);
      if (local_4 != 0 || local_6 != 0) {
        uStack_10 = (undefined2)((ulong)*(undefined4 *)(local_6 + 0x1a) >> 0x10);
        local_12 = (int)*(undefined4 *)(local_6 + 0x1a);
        if (((local_14 != 0 || local_16 != 0) &&
            (uVar2 = FILEL_002d(*(undefined2 *)(local_12 + 4),*(undefined2 *)(local_12 + 6),
                                (int)*local_e,(int)((ulong)*local_e >> 0x10)), 0x7fff < uVar2)) &&
           (-1 < (int)uStack_1a)) {
          uStack_1a = 0xfee3;
        }
        if (*(int *)(local_12 + 6) != 0 || *(int *)(local_12 + 4) != 0) {
          *(undefined2 *)(local_12 + 4) = 0;
          *(undefined2 *)(local_12 + 6) = 0;
        }
      }
    }
    else {
      uStack_1a = 0xfdeb;
    }
  }
  return uStack_1a;
}


// ---- FUN_007b_0506 @ 007b:0506

void FUN_007b_0506(undefined4 param_1,int param_2,undefined4 param_3)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  undefined1 local_a [2];
  uint local_8;
  int local_6;
  undefined2 uStack_4;
  
  uVar3 = (undefined2)((ulong)param_3 >> 0x10);
  iVar1 = (int)param_3;
  iVar2 = iVar1;
  DEFI10_14_MAY_84_0002(CONCAT11((char)((uint)local_a >> 8),0xff),iVar1,uVar3,local_a,unaff_SS,0,0);
  if (param_2 != 0) {
    local_8 = 0;
    local_6 = iVar2;
    do {
      if (param_2 - 1U < local_8) {
        return;
      }
      *(undefined2 *)((int)param_1 + local_8 * 2) = *(undefined2 *)(local_6 + 3);
      iVar2 = iVar1;
      uStack_4 = uVar3;
      DEFI10_14_MAY_84_0002
                (CONCAT11((char)((uint)local_a >> 8),0xff),iVar1,uVar3,local_a,unaff_SS,local_6,
                 uVar3);
      local_8 = local_8 + 1;
      local_6 = iVar2;
    } while (local_8 != 0);
  }
  return;
}


// ---- FUN_007b_057a @ 007b:057a

int FUN_007b_057a(undefined4 *param_1,undefined4 param_2,uint param_3,undefined4 param_4,
                 undefined4 param_5)

{
  undefined2 uVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  char local_15;
  uint local_14;
  undefined1 local_12 [2];
  undefined2 local_10;
  undefined1 local_e [2];
  undefined4 local_c;
  undefined2 local_8;
  undefined2 uStack_6;
  uint local_4;
  
  uVar4 = (undefined2)((ulong)param_5 >> 0x10);
  uVar1 = (undefined2)param_5;
  local_14 = DECNFG_21_JUN_84_0239(&local_15,unaff_SS,0x42,0xf,unaff_DS,uVar1,uVar4);
  if (0x7fff < local_14) {
    DEHK07_31_OCT_83_0002(0xfe77,uVar1,uVar4);
  }
  local_10 = 0x80fb;
  if (local_15 == -1) {
    local_10 = 0xc0fb;
  }
  uVar5 = (undefined2)((ulong)param_4 >> 0x10);
  uVar2 = (undefined2)param_4;
  uVar3 = uVar2;
  DEFI10_14_MAY_84_0002(CONCAT11((char)((uint)local_e >> 8),0xff),uVar2,uVar5,local_e,unaff_SS,0,0);
  local_4 = 0;
  local_14 = 2;
  local_8 = uVar3;
  while ((uStack_6 = uVar5, local_4 < param_3 && (-1 < (int)local_14))) {
    local_14 = DEFR03_22_MAR_84_02b0(local_10,&local_c,unaff_SS,local_8,uVar5,uVar1,uVar4);
    uVar3 = (undefined2)((ulong)local_c >> 0x10);
    if (-1 < (int)local_14) {
      *(undefined2 *)((int)param_2 + local_4 * 2) = *(undefined2 *)((int)local_c + 3);
    }
    uVar6 = (undefined2)((ulong)param_1 >> 0x10);
    *(int *)((undefined4 *)param_1 + local_4) = (int)local_c;
    *(undefined2 *)((int)(undefined4 *)param_1 + local_4 * 4 + 2) = uVar3;
    local_4 = local_4 + 1;
    uVar3 = uVar2;
    DEFI10_14_MAY_84_0002
              (CONCAT11((char)((uint)local_e >> 8),0xff),uVar2,uVar5,local_e,unaff_SS,local_8,
               uStack_6);
    local_8 = uVar3;
  }
  local_c = *param_1;
  if (-1 < (int)local_14) {
    local_14 = DEHK06_17_FEB_84_00d0
                         (local_12,unaff_SS,(int)local_c + 8,(int)((ulong)local_c >> 0x10),uVar1,
                          uVar4);
  }
  return local_14;
}


// ---- FUN_007b_06cb @ 007b:06cb

void FUN_007b_06cb(undefined4 param_1,int *param_2,undefined4 *param_3,undefined4 param_4)

{
  undefined4 uVar1;
  int *piVar2;
  int iVar3;
  int iVar4;
  undefined4 *puVar5;
  int *piVar6;
  int *piVar7;
  int *piVar8;
  int *piVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined2 uVar15;
  bool bVar16;
  uint local_1c;
  uint local_1a;
  undefined4 local_18;
  undefined2 uVar13;
  undefined2 uVar14;
  
  uVar10 = (undefined2)((ulong)param_3 >> 0x10);
  puVar5 = (undefined4 *)param_3;
  *(undefined2 *)((int)puVar5 + 0xe) = 0;
  *(undefined2 *)(puVar5 + 4) = 0;
  uVar1 = *param_3;
  if (*(int *)(puVar5 + 1) != 0) {
    local_1a = 0;
    do {
      if (*(int *)(puVar5 + 1) - 1U < local_1a) break;
      piVar2 = (int *)*(undefined4 *)((int)uVar1 + local_1a * 4);
      uVar11 = (undefined2)((ulong)piVar2 >> 0x10);
      piVar6 = (int *)piVar2;
      if (*(uint *)(puVar5 + 4) < (uint)(piVar6[4] + piVar6[7])) {
        *(int *)(puVar5 + 4) = piVar6[4] + piVar6[7];
      }
      if (*(uint *)((int)puVar5 + 0xe) < (uint)(piVar6[5] + piVar6[6])) {
        *(uint *)((int)puVar5 + 0xe) = piVar6[5] + piVar6[6];
      }
      if ((*(char *)((int)piVar6 + 5) == '\x04') || (*(char *)((int)piVar6 + 5) == '\x03')) {
        piVar7 = piVar6;
        DEFI07_31_OCT_83_0002(0xff,6,0,0,piVar6,uVar11);
        piVar8 = piVar7;
        UTARI2_0002(0x12,piVar7,uVar11);
        local_18 = (int *)CONCAT22(uVar11,piVar8);
        local_1c = 1;
        do {
          if ((uint)piVar7[8] < local_1c) break;
          bVar16 = *local_18 == 0;
          piVar8 = (int *)param_2;
          uVar12 = (undefined2)((ulong)param_2 >> 0x10);
          uVar13 = (undefined2)((ulong)param_1 >> 0x10);
          uVar14 = (undefined2)((ulong)param_4 >> 0x10);
          if (!bVar16) {
            iVar3 = *(int *)(puVar5 + 1);
            piVar9 = piVar8;
            do {
              iVar4 = iVar3;
              iVar3 = iVar4;
              if (iVar4 == 0) goto LAB_007b_07c0;
              do {
                if (iVar3 == 0) break;
                iVar3 = iVar3 + -1;
                piVar2 = piVar9;
                piVar9 = piVar9 + 1;
                bVar16 = *local_18 == *piVar2;
              } while (!bVar16);
            } while (!bVar16);
            iVar4 = iVar4 - iVar3;
LAB_007b_07c0:
            if (iVar4 + -1 == -1) {
              DEGRPE_02_MAR_84_0002(local_1c * 2 + -1,piVar6,uVar11,(int)param_4,uVar14);
            }
            else {
              *local_18 = *(int *)((int)param_1 + (iVar4 + -1) * 2);
            }
          }
          uVar15 = (undefined2)((ulong)local_18 >> 0x10);
          piVar9 = (int *)local_18;
          bVar16 = *(int *)((int)piVar9 + 7) == 0;
          if (!bVar16) {
            iVar3 = *(int *)(puVar5 + 1);
            do {
              iVar4 = iVar3;
              iVar3 = iVar4;
              if (iVar4 == 0) goto LAB_007b_0814;
              do {
                if (iVar3 == 0) break;
                iVar3 = iVar3 + -1;
                piVar2 = piVar8;
                piVar8 = piVar8 + 1;
                bVar16 = *(int *)((int)piVar9 + 7) == *piVar2;
              } while (!bVar16);
            } while (!bVar16);
            iVar4 = iVar4 - iVar3;
LAB_007b_0814:
            if (iVar4 + -1 == -1) {
              DEGRPE_02_MAR_84_0002(local_1c << 1,piVar6,uVar11,(int)param_4,uVar14);
            }
            else {
              *(undefined2 *)((int)piVar9 + 7) = *(undefined2 *)((int)param_1 + (iVar4 + -1) * 2);
            }
          }
          UTARI2_0002(0xe,piVar9,uVar15);
          local_18 = (int *)CONCAT22(uVar15,piVar9);
          local_1c = local_1c + 1;
        } while (local_1c != 0);
      }
      local_1a = local_1a + 1;
    } while (local_1a != 0);
  }
  DEFR02_11_MAR_84_0062
            (*(undefined2 *)(puVar5 + 2),*(undefined2 *)((int)puVar5 + 6),
             *(undefined2 *)(puVar5 + 1),(int)*param_3,(int)((ulong)*param_3 >> 0x10));
  return;
}


// ---- FUN_007b_088e @ 007b:088e

int FUN_007b_088e(int *param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  int iVar3;
  int *piVar4;
  undefined1 *puVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  int local_e;
  undefined4 local_a;
  undefined4 local_6;
  
  local_6 = (undefined1 *)0x0;
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  piVar4 = (int *)param_1;
  iVar3 = SYSL_0087(0,piVar4[2] << 1,0,&local_6,unaff_SS);
  if (-1 < iVar3) {
    puVar5 = (undefined1 *)local_6;
    for (iVar3 = piVar4[2] << 1; iVar3 != 0; iVar3 = iVar3 + -1) {
      puVar1 = puVar5;
      puVar5 = puVar5 + 1;
      *puVar1 = 0;
    }
  }
  local_a = (undefined1 *)0x0;
  iVar3 = SYSL_0087(0,piVar4[2] << 1,0,&local_a,unaff_SS);
  if (-1 < iVar3) {
    puVar5 = (undefined1 *)local_a;
    for (iVar3 = piVar4[2] << 1; iVar3 != 0; iVar3 = iVar3 + -1) {
      puVar1 = puVar5;
      puVar5 = puVar5 + 1;
      *puVar1 = 0;
    }
  }
  *param_1 = 0;
  piVar4[1] = 0;
  local_e = SYSL_0087(0,piVar4[2] << 2,0,piVar4,uVar6);
  if (-1 < local_e) {
    puVar1 = *(undefined1 **)param_1;
    puVar5 = (undefined1 *)puVar1;
    for (iVar3 = piVar4[2] << 2; iVar3 != 0; iVar3 = iVar3 + -1) {
      puVar2 = puVar5;
      puVar5 = puVar5 + 1;
      *puVar2 = 0;
    }
  }
  if (local_6._2_2_ != 0 || (undefined1 *)local_6 != (undefined1 *)0x0) {
    if ((local_a._2_2_ != 0 || (undefined1 *)local_a != (undefined1 *)0x0) &&
       (piVar4[1] != 0 || *param_1 != 0)) goto LAB_007b_0977;
  }
  local_e = -0x179;
LAB_007b_0977:
  uVar7 = (undefined2)((ulong)param_2 >> 0x10);
  if (-1 < local_e) {
    FUN_007b_0506((undefined1 *)local_6,local_6._2_2_,piVar4[2],(int)*(undefined4 *)(piVar4 + 9),
                  (int)((ulong)*(undefined4 *)(piVar4 + 9) >> 0x10));
    local_e = FUN_007b_057a((int)*(undefined4 *)param_1,(int)((ulong)*(undefined4 *)param_1 >> 0x10)
                            ,(undefined1 *)local_a,(int)((ulong)local_a >> 0x10),piVar4[2],
                            (int)*(undefined4 *)(piVar4 + 9),
                            (int)((ulong)*(undefined4 *)(piVar4 + 9) >> 0x10),(int)param_2,uVar7);
  }
  if (-1 < local_e) {
    FUN_007b_06cb((undefined1 *)local_a,(int)((ulong)local_a >> 0x10),(undefined1 *)local_6,
                  (int)((ulong)local_6 >> 0x10),piVar4,uVar6,(int)param_2,uVar7);
  }
  iVar3 = (int)((ulong)local_6 >> 0x10);
  if (iVar3 != 0 || (undefined1 *)local_6 != (undefined1 *)0x0) {
    SYSL_0090((undefined1 *)local_6,iVar3);
  }
  iVar3 = (int)((ulong)local_a >> 0x10);
  if (iVar3 != 0 || (undefined1 *)local_a != (undefined1 *)0x0) {
    SYSL_0090((undefined1 *)local_a,iVar3);
  }
  return local_e;
}


// ---- FUN_007b_0a0f @ 007b:0a0f

undefined2 FUN_007b_0a0f(undefined4 param_1)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined2 local_4;
  
  local_4 = 2;
  iVar3 = (int)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (iVar3 != 0 || iVar1 != 0) {
    iVar4 = (int)((ulong)*(undefined4 *)(iVar1 + 0x74) >> 0x10);
    iVar2 = (int)*(undefined4 *)(iVar1 + 0x74);
    if (iVar4 != 0 || iVar2 != 0) {
      SYSL_0090(iVar2,iVar4);
    }
    DEHK03_29_MAY_84_0ec0(iVar1,iVar3);
    local_4 = SYSL_0090(iVar1,iVar3);
  }
  return local_4;
}


// ---- DEREAD_11_JUN_84_0a5a @ 007b:0a5a

int __stdcall16far DEREAD_11_JUN_84_0a5a(undefined4 param_1,undefined4 param_2)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  iVar1 = FUN_007b_0371(iVar2,uVar4,(int)param_2,uVar3);
  if (-1 < iVar1) {
    iVar1 = FUN_007b_088e(iVar2,uVar4,(int)param_2,uVar3);
    if (-1 < iVar1) {
      iVar1 = FUN_007b_0a0f((int)*(undefined4 *)(iVar2 + 0x12),
                            (int)((ulong)*(undefined4 *)(iVar2 + 0x12) >> 0x10));
      if (-1 < iVar1) {
        *(undefined2 *)(iVar2 + 0x12) = 0;
        *(undefined2 *)(iVar2 + 0x14) = 0;
      }
    }
  }
  return iVar1;
}


// ---- FUN_007b_0abc @ 007b:0abc

undefined2 FUN_007b_0abc(undefined4 param_1,undefined4 param_2)

{
  int *piVar1;
  int iVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined4 local_a;
  
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  iVar4 = (int)param_2;
  uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 2) >> 0x10);
  iVar2 = (int)*(undefined4 *)(iVar4 + 2);
  piVar1 = (int *)(iVar2 + 0x14);
  local_a = (int *)CONCAT22(uVar7,piVar1);
  DEPRMP_09_MAY_84_043f((uint)piVar1 & 0xff00,iVar4,uVar6);
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  *(int *)(iVar5 + 10) = *local_a - *(int *)(iVar5 + 6);
  uVar3 = *(int *)(iVar2 + 0x16) - *(int *)(iVar5 + 8);
  *(uint *)(iVar5 + 0xc) = uVar3;
  DEPRMP_09_MAY_84_03e0(CONCAT11((char)(uVar3 >> 8),1),uVar3 & 0xff00,iVar4,uVar6);
  return 2;
}


// ---- FUN_007b_0b22 @ 007b:0b22

undefined2 FUN_007b_0b22(undefined4 *param_1,undefined4 param_2)

{
  uint uVar1;
  uint uVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  undefined4 *puVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined4 local_e;
  undefined4 local_a;
  
  uVar7 = (undefined2)((ulong)param_2 >> 0x10);
  iVar4 = (int)param_2;
  uVar8 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 2) >> 0x10);
  iVar5 = (int)*(undefined4 *)(iVar4 + 2);
  local_a = (int *)CONCAT22(uVar8,(int *)(iVar5 + 0x14));
  local_e = (int *)CONCAT22(uVar8,(int *)(iVar5 + 0x18));
  uVar9 = (undefined2)((ulong)param_1 >> 0x10);
  puVar6 = (undefined4 *)param_1;
  uVar1 = *(int *)(iVar5 + 0x16) - *(int *)(puVar6 + 3);
  uVar3 = *local_a - *(int *)((int)puVar6 + 10);
  if (((!CARRY2(uVar1,*(uint *)((int)puVar6 + 0xe))) && (!CARRY2(uVar3,*(uint *)(puVar6 + 4)))) &&
     (uVar2 = DEHK06_17_FEB_84_004e
                        (*(undefined2 *)(puVar6 + 4),*(undefined2 *)((int)puVar6 + 0xe),uVar1,uVar3,
                         iVar4,uVar7), uVar2 < 0x8000)) {
    uVar2 = DEIDSH_17_JAN_84_05c3
                      ((int)*param_1,(int)((ulong)*param_1 >> 0x10),*(undefined2 *)(puVar6 + 1),
                       0x7ffe,1,iVar4,uVar7);
    if (0x7fff < uVar2) {
      uVar2 = DEHK07_31_OCT_83_0002(uVar2,iVar4,uVar7);
    }
    DEPRMP_09_MAY_84_043f(uVar2 & 0xff00,iVar4,uVar7);
    DEFR02_11_MAR_84_0062
              (uVar1 - *(int *)(puVar6 + 2),uVar3 - *(int *)((int)puVar6 + 6),
               *(undefined2 *)(puVar6 + 1),(int)*param_1,(int)((ulong)*param_1 >> 0x10));
    *(uint *)((int)puVar6 + 6) = uVar3;
    *(uint *)(puVar6 + 2) = uVar1;
    uVar1 = DEIDSH_17_JAN_84_04af
                      ((int)*param_1,(int)((ulong)*param_1 >> 0x10),*(undefined2 *)(puVar6 + 1),
                       0x7ffe,CONCAT11((char)(uVar1 >> 8),1),iVar4,uVar7);
    if (0x7fff < uVar1) {
      DEHK07_31_OCT_83_0002(uVar1,iVar4,uVar7);
    }
    *local_e = *local_a;
    uVar1 = *(uint *)(iVar5 + 0x16);
    *(uint *)(iVar5 + 0x1a) = uVar1;
    DEPRMP_09_MAY_84_03e0(CONCAT11((char)(uVar1 >> 8),1),uVar1 & 0xff00,iVar4,uVar7);
    return 2;
  }
  return 0xfd95;
}


// ---- FUN_007b_0c73 @ 007b:0c73

uint FUN_007b_0c73(undefined4 *param_1,undefined4 param_2)

{
  uint uVar1;
  byte extraout_AH;
  undefined4 *puVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  puVar2 = (undefined4 *)param_1;
  if ((!CARRY2(*(uint *)(puVar2 + 2),*(uint *)((int)puVar2 + 0xe))) &&
     (!CARRY2(*(uint *)((int)puVar2 + 6),*(uint *)(puVar2 + 4)))) {
    uVar5 = (undefined2)((ulong)param_2 >> 0x10);
    uVar3 = (undefined2)param_2;
    uVar1 = DEHK06_17_FEB_84_004e
                      (*(undefined2 *)(puVar2 + 4),*(undefined2 *)((int)puVar2 + 0xe),
                       *(undefined2 *)(puVar2 + 2),*(undefined2 *)((int)puVar2 + 6),uVar3,uVar5);
    if (uVar1 < 0x8000) {
      uVar1 = DEIDSH_17_JAN_84_05c3
                        ((int)*param_1,(int)((ulong)*param_1 >> 0x10),*(undefined2 *)(puVar2 + 1),
                         0x7ffe,1,uVar3,uVar5);
      if (0x7fff < uVar1) {
        DEHK07_31_OCT_83_0002(uVar1,uVar3,uVar5);
      }
      DEFR14_24_APR_84_0060
                (0,*(undefined2 *)(puVar2 + 1),(int)*param_1,(int)((ulong)*param_1 >> 0x10));
      uVar1 = DEIDSH_17_JAN_84_04af
                        ((int)*param_1,(int)((ulong)*param_1 >> 0x10),*(undefined2 *)(puVar2 + 1),
                         0x7ffe,(uint)extraout_AH << 8,uVar3,uVar5);
      if (0x7fff < uVar1) {
        DEHK07_31_OCT_83_0002(uVar1,uVar3,uVar5);
      }
      FUN_007b_0002(puVar2,uVar4,uVar3,uVar5);
      return uVar1;
    }
  }
  return 0xfd95;
}


// ---- FUN_007b_0d55 @ 007b:0d55

int FUN_007b_0d55(undefined4 *param_1,undefined4 param_2)

{
  int iVar1;
  int iVar2;
  undefined1 extraout_AH;
  int iVar3;
  undefined4 *puVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined4 local_a;
  
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  iVar3 = (int)param_2;
  uVar6 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 2) >> 0x10);
  iVar1 = (int)*(undefined4 *)(iVar3 + 2);
  local_a = (undefined2 *)CONCAT22(uVar6,(undefined2 *)(iVar1 + 0x14));
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  puVar4 = (undefined4 *)param_1;
  FUN_007b_0002(puVar4,uVar7,iVar3,uVar5);
  iVar2 = DEFN01_01_MAY_84_0002((int)puVar4 + 0x66,uVar7,(int)puVar4 + 0x16,uVar7,iVar3,uVar5);
  if (-1 < iVar2) {
    if (*(int *)((int)puVar4 + 0x66) == 0) {
      iVar2 = -0x125;
    }
    else {
      *(undefined2 *)((int)puVar4 + 6) = *local_a;
      *(undefined2 *)(puVar4 + 2) = *(undefined2 *)(iVar1 + 0x16);
      *(undefined2 *)((int)puVar4 + 10) = 0;
      *(undefined2 *)(puVar4 + 3) = 0;
      iVar2 = DEREAD_11_JUN_84_0a5a(puVar4,uVar7,iVar3,uVar5);
      if (-1 < iVar2) {
        DEFR14_24_APR_84_0060
                  (0x4000,*(undefined2 *)(puVar4 + 1),(int)*param_1,(int)((ulong)*param_1 >> 0x10));
        iVar2 = DEIDSH_17_JAN_84_04af
                          ((int)*param_1,(int)((ulong)*param_1 >> 0x10),*(undefined2 *)(puVar4 + 1),
                           0x7ffe,CONCAT11(extraout_AH,1),iVar3,uVar5);
      }
    }
  }
  return iVar2;
}


// ---- FUN_007b_0e2b @ 007b:0e2b

undefined2 FUN_007b_0e2b(undefined4 *param_1,undefined4 param_2)

{
  undefined4 uVar1;
  undefined4 uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined4 *puVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 unaff_SS;
  uint local_c;
  undefined1 local_6 [4];
  
  uVar1 = *param_1;
  uVar6 = (undefined2)((ulong)uVar1 >> 0x10);
  uVar7 = (undefined2)((ulong)param_2 >> 0x10);
  uVar4 = (undefined2)param_2;
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  puVar5 = (undefined4 *)param_1;
  DEIDSH_17_JAN_84_05c3
            ((int)*param_1,(int)((ulong)*param_1 >> 0x10),*(undefined2 *)(puVar5 + 1),0x7ffe,
             CONCAT11((char)((ulong)uVar1 >> 8),1),uVar4,uVar7);
  if (*(int *)(puVar5 + 1) != 0) {
    local_c = 0;
    do {
      if (*(int *)(puVar5 + 1) - 1U < local_c) break;
      uVar2 = *(undefined4 *)((int)uVar1 + local_c * 4);
      iVar3 = DEFI04_10_MAY_84_0002
                        (local_6,unaff_SS,(int)uVar2,(int)((ulong)uVar2 >> 0x10),uVar4,uVar7);
      if (1 < iVar3) {
        uVar2 = *(undefined4 *)((int)uVar1 + local_c * 4);
        DEFR05_27_MAR_84_00cb
                  ((int)uVar2,(int)((ulong)uVar2 >> 0x10),local_6._0_2_,local_6._2_2_,uVar4,uVar7);
      }
      local_c = local_c + 1;
    } while (local_c != 0);
  }
  FUN_007b_0002(puVar5,uVar8,uVar4,uVar7);
  return 2;
}


// ---- DEREAD_11_JUN_84_0edc @ 007b:0edc

void DEREAD_11_JUN_84_0edc(undefined2 param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  undefined1 uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined1 *puVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  uint local_6e;
  undefined1 local_6c [104];
  
  puVar5 = local_6c;
  for (iVar3 = 0x68; iVar3 != 0; iVar3 = iVar3 + -1) {
    puVar1 = puVar5;
    puVar5 = puVar5 + 1;
    *puVar1 = 0;
  }
  do {
    uVar6 = (undefined2)((ulong)param_2 >> 0x10);
    uVar4 = (undefined2)param_2;
    uVar2 = DEINPT_08_MAY_84_0a1c(uVar4,uVar6);
                    /* WARNING: Switch is manually overridden */
    switch(uVar2) {
    case 0:
      local_6e = FUN_007b_0abc(local_6c,unaff_SS,uVar4,uVar6);
      break;
    case 1:
      local_6e = FUN_007b_0b22(local_6c,unaff_SS,uVar4,uVar6);
      break;
    default:
      local_6e = 0xfef9;
      break;
    case 4:
      local_6e = FUN_007b_0d55(local_6c,unaff_SS,uVar4,uVar6);
      break;
    case 6:
      local_6e = FUN_007b_0c73(local_6c,unaff_SS,uVar4,uVar6);
      if (1 < (int)local_6e) {
        return;
      }
      break;
    case 7:
      FUN_007b_0e2b(local_6c,unaff_SS,uVar4,uVar6);
      return;
    }
    if (0x7fff < local_6e) {
      DEHK07_31_OCT_83_0002(local_6e,uVar4,uVar6);
    }
  } while( true );
}


