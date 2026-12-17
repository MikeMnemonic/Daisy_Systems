// ---- FUN_00a9_0002 @ 00a9:0002

undefined2 FUN_00a9_0002(char *param_1,undefined4 param_2,undefined4 param_3)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined1 local_e [4];
  undefined1 local_a [4];
  int local_6;
  undefined2 uStack_4;
  
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  iVar3 = (int)param_2;
  if (*(int *)(iVar3 + 4) == 0xff) {
    uVar1 = *(undefined4 *)((int)param_3 + 0x24);
    uStack_4 = (undefined2)((ulong)uVar1 >> 0x10);
    local_6 = (int)uVar1;
    *(undefined2 *)0xc = 0xffff;
    iVar2 = SYML_007e(local_a,unaff_SS,*(undefined2 *)(iVar3 + 2),*(undefined2 *)(iVar3 + 2),
                      local_6 + *(int *)(iVar3 + 6) + 8,uStack_4,0,unaff_DS);
    if (1 < iVar2) {
      iVar3 = SYML_007e(local_e,unaff_SS,*(undefined2 *)(iVar3 + 2),*(undefined2 *)(iVar3 + 2),
                        local_6 + *(int *)(iVar3 + 6) + 8,uStack_4,0,unaff_DS);
      if (1 < iVar3) {
        return 0xfe1e;
      }
      if (*param_1 == '\0') {
        ((char *)param_1)[1] = *(char *)(local_a._0_2_ + 7);
      }
      *param_1 = *param_1 + '\x01';
      return 2;
    }
  }
  return 0xfebe;
}


// ---- FUN_00a9_00b5 @ 00a9:00b5

undefined2 FUN_00a9_00b5(undefined4 param_1)

{
  undefined4 uVar1;
  int iVar2;
  uint uVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined1 local_e [2];
  int local_c;
  undefined2 uStack_a;
  uint local_8;
  int local_6;
  undefined2 uStack_4;
  
  uVar1 = *(undefined4 *)((int)param_1 + 2);
  uStack_4 = (undefined2)((ulong)uVar1 >> 0x10);
  local_6 = (int)uVar1;
  UTIO_002e((int)*(undefined4 *)(local_6 + 0x6a),
            (int)((ulong)*(undefined4 *)(local_6 + 0x6a) >> 0x10));
  iVar2 = GIOL_002d(0x134,unaff_DS,local_e,unaff_SS,0x14,(int)*(undefined4 *)(local_6 + 0x6a),
                    (int)((ulong)*(undefined4 *)(local_6 + 0x6a) >> 0x10));
  if (iVar2 < 0) {
LAB_00a9_014c:
    uVar4 = 0xfeb2;
  }
  else {
    uStack_a = (undefined2)((ulong)*(undefined4 *)0x0 >> 0x10);
    local_c = (int)*(undefined4 *)0x0;
    for (local_8 = 0; local_8 < *(uint *)0x8; local_8 = local_8 + 1) {
      uVar3 = GIOL_002d(local_c + local_8 * 8,uStack_a,local_e,unaff_SS,
                        *(int *)(local_c + local_8 * 8 + 5) + 1,(int)*(undefined4 *)(local_6 + 0x6a)
                        ,(int)((ulong)*(undefined4 *)(local_6 + 0x6a) >> 0x10));
      if (0x7fff < uVar3) goto LAB_00a9_014c;
    }
    UTIO_002e((int)*(undefined4 *)(local_6 + 0x6a),
              (int)((ulong)*(undefined4 *)(local_6 + 0x6a) >> 0x10));
    uVar4 = 2;
  }
  return uVar4;
}


// ---- FUN_00a9_016d @ 00a9:016d

uint FUN_00a9_016d(uint *param_1,undefined4 param_2)

{
  byte *pbVar1;
  uint uVar2;
  int iVar3;
  byte *pbVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  uint local_10;
  uint local_e;
  byte local_c;
  byte local_b;
  undefined2 local_a [4];
  
  pbVar4 = &local_c;
  for (iVar3 = 2; iVar3 != 0; iVar3 = iVar3 + -1) {
    pbVar1 = pbVar4;
    pbVar4 = pbVar4 + 1;
    *pbVar1 = 0;
  }
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  iVar3 = (int)param_2;
  DEHK08_12_JUL_83_0002
            ((int)*(undefined4 *)(iVar3 + 0x24),(int)((ulong)*(undefined4 *)(iVar3 + 0x24) >> 0x10))
  ;
  local_e = 2;
  local_a[0] = 0x50;
  local_10 = DEINPT_08_MAY_84_05ce
                       (local_a,unaff_SS,(int)*(undefined4 *)(iVar3 + 0x16),
                        (int)((ulong)*(undefined4 *)(iVar3 + 0x16) >> 0x10),
                        (int)*(undefined4 *)(iVar3 + 0x24),
                        (int)((ulong)*(undefined4 *)(iVar3 + 0x24) >> 0x10));
  if (local_10 == 0xfef3) {
    local_b = 0;
    local_c = 1;
  }
  else {
    if ((int)local_10 < 0) {
      return 2;
    }
    while (local_10 != 0xfef3) {
      if (0x7fff < local_10) {
        return local_e;
      }
      uVar2 = FUN_00a9_0002(&local_c,unaff_SS,local_a,unaff_SS,iVar3,uVar5);
      if (1 < (int)local_e) {
        local_e = uVar2;
      }
      local_10 = DEINPT_08_MAY_84_05ce
                           (local_a,unaff_SS,(int)*(undefined4 *)(iVar3 + 0x16),
                            (int)((ulong)*(undefined4 *)(iVar3 + 0x16) >> 0x10),
                            (int)*(undefined4 *)(iVar3 + 0x24),
                            (int)((ulong)*(undefined4 *)(iVar3 + 0x24) >> 0x10));
    }
  }
  if (local_c < 2) {
    if (local_e < 0x8000) {
      *param_1 = (uint)local_b;
    }
    else {
      DEHK07_31_OCT_83_0002(local_e,iVar3,uVar5);
      FUN_00a9_00b5(iVar3,uVar5);
    }
  }
  else {
    DEHK07_31_OCT_83_0002(0xfdfd,iVar3,uVar5);
  }
  return 2;
}


// ---- DEVISB_02_APR_84_0265 @ 00a9:0265

int __stdcall16far
DEVISB_02_APR_84_0265(undefined4 param_1,undefined2 *param_2,undefined4 param_3,undefined4 param_4)

{
  int iVar1;
  int iVar2;
  undefined2 *puVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  byte local_1d;
  uint local_1c;
  undefined1 local_1a [4];
  undefined1 local_16 [4];
  undefined2 local_12;
  undefined2 local_10;
  int local_e;
  undefined2 uStack_c;
  undefined2 local_a;
  undefined2 local_8;
  
  uVar4 = (undefined2)((ulong)param_4 >> 0x10);
  iVar1 = (int)param_4;
  uStack_c = (undefined2)((ulong)*(undefined4 *)(iVar1 + 0x24) >> 0x10);
  local_e = (int)*(undefined4 *)(iVar1 + 0x24);
  local_8 = (undefined2)((ulong)*(undefined4 *)(iVar1 + 2) >> 0x10);
  local_a = (undefined2)*(undefined4 *)(iVar1 + 2);
  uVar5 = (undefined2)((ulong)param_3 >> 0x10);
  iVar2 = (int)param_3;
  puVar3 = (undefined2 *)param_2;
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  if (*(int *)(iVar2 + 4) == 0xff) {
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    iVar1 = (int)param_1;
    *(undefined2 *)(iVar1 + 0xc) = 0xffff;
    local_1c = SYML_007e(local_16,unaff_SS,*(undefined2 *)(iVar2 + 2),*(undefined2 *)(iVar2 + 2),
                         local_e + *(int *)(iVar2 + 6) + 8,uStack_c,iVar1,uVar4);
    if (0x7fff < local_1c) {
      return -0x10e;
    }
    iVar1 = SYML_007e(local_1a,unaff_SS,*(undefined2 *)(iVar2 + 2),*(undefined2 *)(iVar2 + 2),
                      local_e + *(int *)(iVar2 + 6) + 8,uStack_c,iVar1,uVar4);
    if (1 < iVar1) {
      return -0x10f;
    }
    uVar4 = local_16._2_2_;
    iVar1 = local_16._0_2_;
    if (*(int *)(iVar1 + 0xe) == 0) {
      *param_2 = *(undefined2 *)(iVar1 + 0xc);
      puVar3[5] = puVar3[5] + 1;
    }
    else if (*(int *)(iVar1 + 0xe) == 1) {
      puVar3[1] = *(undefined2 *)(iVar1 + 0xc);
      puVar3[6] = puVar3[6] + 1;
    }
    else if (*(int *)(iVar1 + 0xe) == 2) {
      puVar3[3] = *(undefined2 *)(iVar1 + 0xc);
      puVar3[8] = puVar3[8] + 1;
    }
    else if (*(int *)(iVar1 + 0xe) == 3) {
      puVar3[4] = *(undefined2 *)(iVar1 + 0xc);
      puVar3[9] = puVar3[9] + 1;
    }
  }
  else {
    if (*(int *)(iVar2 + 4) != 0x2f) {
      return -0x1b7;
    }
    local_10 = *(undefined2 *)(local_e + 6);
    local_12 = *(undefined2 *)(local_e + 2);
    *(undefined2 *)(local_e + 6) = *(undefined2 *)(iVar2 + 6);
    *(undefined2 *)(local_e + 2) = *(undefined2 *)(iVar2 + 2);
    iVar1 = DEFNDT_03_APR_84_0653(&local_1d,unaff_SS,iVar1,uVar4);
    if (iVar1 < 0) {
      return iVar1;
    }
    *(undefined2 *)(local_e + 6) = local_10;
    *(undefined2 *)(local_e + 2) = local_12;
    puVar3[2] = (uint)local_1d;
    puVar3[7] = puVar3[7] + 1;
  }
  return 2;
}


// ---- DEVISB_02_APR_84_03f1 @ 00a9:03f1

void __stdcall16far DEVISB_02_APR_84_03f1(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  int local_6;
  
  local_6 = 0;
  while( true ) {
    iVar1 = (int)param_1;
    uVar2 = (undefined2)((ulong)param_1 >> 0x10);
    if (10 < local_6) break;
    *(undefined1 *)(iVar1 + local_6 + 0xc) = 0;
    local_6 = local_6 + 1;
  }
  if (*(int *)(iVar1 + 4) == 0xff) {
    *(undefined1 *)(iVar1 + 0xd) = 0xff;
    *(undefined1 *)(iVar1 + 0x14) = 0xff;
  }
  else if (*(int *)(iVar1 + 4) != 0xb) {
    if (*(int *)(iVar1 + 4) == 1) {
      *(undefined1 *)(iVar1 + 0xd) = 0xff;
      *(undefined1 *)(iVar1 + 0x14) = 0xff;
      return;
    }
    *(undefined1 *)(iVar1 + *(int *)(iVar1 + 4) + 0xc) = 0xff;
    return;
  }
  *(undefined1 *)(iVar1 + 0xf) = 0xff;
  *(undefined1 *)(iVar1 + 0x13) = 0xff;
  *(undefined1 *)(iVar1 + 0xe) = 0xff;
  return;
}


// ---- DEVISB_02_APR_84_0470 @ 00a9:0470

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

uint __stdcall16far DEVISB_02_APR_84_0470(undefined4 param_1,undefined4 param_2)

{
  undefined4 uVar1;
  undefined2 uVar2;
  undefined1 *puVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 unaff_SS;
  bool bVar9;
  int iVar10;
  undefined1 local_64;
  undefined1 local_63 [79];
  uint local_14;
  undefined2 local_12;
  undefined2 local_10;
  undefined2 uStack_e;
  int local_c;
  undefined2 uStack_a;
  undefined2 local_8;
  int local_6;
  
  uVar2 = _UNK_00a9_0000;
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  uVar1 = *(undefined4 *)((int)param_2 + 2);
  uStack_a = (undefined2)((ulong)uVar1 >> 0x10);
  local_c = (int)uVar1;
  UTIO_002e((int)*(undefined4 *)(local_c + 0x6a),
            (int)((ulong)*(undefined4 *)(local_c + 0x6a) >> 0x10));
  local_14 = GIOL_002d(0x184,uVar2,&local_6,unaff_SS,0xd,(int)*(undefined4 *)(local_c + 0x6a),
                       (int)((ulong)*(undefined4 *)(local_c + 0x6a) >> 0x10));
  if (0x7fff < local_14) {
    return 0xfeb2;
  }
  local_12 = 0;
  local_10 = 0;
  uStack_e = 0;
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  if (*(int *)(iVar4 + 2) == 0xff) {
    local_12 = 0x11;
    local_10 = 0x191;
    goto LAB_00a9_054a;
  }
                    /* WARNING: Switch is manually overridden */
  switch(*(undefined2 *)(iVar4 + 2)) {
  case 0:
    local_12 = 0;
    local_10 = 0;
    uStack_e = 0;
    goto override_jmp_00a9_04e9_case_6;
  case 1:
    local_12 = 7;
    local_10 = 0x1a2;
    break;
  case 2:
    local_12 = 0xb;
    local_10 = 0x1a9;
    break;
  case 3:
    local_12 = 6;
    local_10 = 0x1b4;
    break;
  case 4:
    local_12 = 8;
    local_10 = 0x1ba;
    break;
  case 5:
    local_12 = 10;
    local_10 = 0x1c2;
    break;
  case 6:
    goto override_jmp_00a9_04e9_case_6;
  case 7:
    local_12 = 6;
    local_10 = 0x1cc;
  }
LAB_00a9_054a:
  uStack_e = uVar2;
override_jmp_00a9_04e9_case_6:
  local_14 = GIOL_002d(local_10,uStack_e,&local_6,unaff_SS,local_12,
                       (int)*(undefined4 *)(local_c + 0x6a),
                       (int)((ulong)*(undefined4 *)(local_c + 0x6a) >> 0x10));
  if (0x7fff < local_14) {
    return 0xfeb2;
  }
  local_12 = 0;
  local_10 = 0;
  uStack_e = 0;
  if (*(int *)(iVar4 + 4) == 0xff) {
    local_12 = 0x1c;
    local_10 = 0x1d2;
LAB_00a9_05d5:
    uStack_e = uVar2;
  }
  else {
    if (*(int *)(iVar4 + 4) == 0xb) {
      local_12 = 0x13;
      local_10 = 0x1ee;
      goto LAB_00a9_05d5;
    }
    if (*(int *)(iVar4 + 4) == 1) {
      local_12 = 9;
      local_10 = 0x201;
      goto LAB_00a9_05d5;
    }
    if (*(int *)(iVar4 + 4) == 7) {
      local_12 = 6;
      local_10 = 0x20a;
      goto LAB_00a9_05d5;
    }
  }
  local_14 = GIOL_002d(local_10,uStack_e,&local_6,unaff_SS,local_12,
                       (int)*(undefined4 *)(local_c + 0x6a),
                       (int)((ulong)*(undefined4 *)(local_c + 0x6a) >> 0x10));
  if (0x7fff < local_14) {
    return 0xfeb2;
  }
  iVar10 = *(int *)(iVar4 + 4);
  if (((iVar10 == 3) || (iVar10 == 0xff)) || (iVar10 == 0xb)) {
    uVar5 = uVar2;
    if (*(int *)(iVar4 + 10) == 0) {
      uVar8 = (undefined2)((ulong)*(undefined4 *)(local_c + 0x6a) >> 0x10);
      uVar6 = (undefined2)*(undefined4 *)(local_c + 0x6a);
      iVar10 = 0x13;
      puVar3 = (undefined1 *)0x210;
    }
    else if (*(int *)(iVar4 + 10) == 1) {
      uVar8 = (undefined2)((ulong)*(undefined4 *)(local_c + 0x6a) >> 0x10);
      uVar6 = (undefined2)*(undefined4 *)(local_c + 0x6a);
      iVar10 = 0xe;
      puVar3 = (undefined1 *)0x223;
    }
    else {
      bVar9 = *(int *)(iVar4 + 10) == 2;
      if (!bVar9) goto LAB_00a9_0684;
      uVar8 = (undefined2)((ulong)*(undefined4 *)(local_c + 0x6a) >> 0x10);
      uVar6 = (undefined2)*(undefined4 *)(local_c + 0x6a);
      iVar10 = 0x16;
      puVar3 = (undefined1 *)0x231;
    }
  }
  else {
    bVar9 = *(int *)(iVar4 + 4) == 2;
LAB_00a9_0684:
    if (!bVar9) goto LAB_00a9_072f;
    local_14 = GIOL_002d(0x247,uVar2,&local_6,unaff_SS,0xb,(int)*(undefined4 *)(local_c + 0x6a),
                         (int)((ulong)*(undefined4 *)(local_c + 0x6a) >> 0x10));
    if (0x7fff < local_14) {
      return local_14;
    }
    if (*(int *)(iVar4 + 6) == 0xff) goto LAB_00a9_072f;
    local_6 = 0;
    local_14 = DEEX24_23_SEP_83_0002
                         (&local_6,unaff_SS,local_63,unaff_SS,*(int *)(iVar4 + 6),(int)param_2,uVar6
                         );
    if (local_14 < 0x8000) {
      local_64 = 0x2f;
    }
    else {
      local_6 = 0;
      UTNTX1_0069(local_63,unaff_SS,&local_6,unaff_SS,*(undefined2 *)(iVar4 + 6));
      local_64 = 0x21;
    }
    local_63[local_6] = 0x20;
    iVar10 = local_6 + 2;
    uVar8 = (undefined2)((ulong)*(undefined4 *)(local_c + 0x6a) >> 0x10);
    uVar6 = (undefined2)*(undefined4 *)(local_c + 0x6a);
    puVar3 = &local_64;
    uVar5 = unaff_SS;
    local_6 = iVar10;
  }
  local_14 = GIOL_002d(puVar3,uVar5,&local_6,unaff_SS,iVar10,uVar6,uVar8);
LAB_00a9_072f:
  if (*(int *)(iVar4 + 8) == 0xff) {
    local_12 = 0x11;
    uVar6 = 0x252;
  }
  else if (*(int *)(iVar4 + 8) == -1) {
    local_12 = 9;
    uVar6 = 0x263;
  }
  else {
    local_12 = 8;
    uVar6 = 0x26c;
  }
  _local_10 = CONCAT22(uVar2,uVar6);
  local_14 = GIOL_002d(uVar6,uVar2,&local_6,unaff_SS,local_12,(int)*(undefined4 *)(local_c + 0x6a),
                       (int)((ulong)*(undefined4 *)(local_c + 0x6a) >> 0x10));
  if (0x7fff < local_14) {
    return local_14;
  }
  if (*(int *)(iVar4 + 0x1a) == 0) {
    local_12 = 0xd;
    uVar6 = 0x274;
  }
  else if (*(int *)(iVar4 + 0x1a) == 5) {
    local_12 = 0xd;
    uVar6 = 0x281;
  }
  else if (*(int *)(iVar4 + 0x1a) == 3) {
    local_12 = 9;
    uVar6 = 0x28e;
  }
  else if (*(int *)(iVar4 + 0x1a) == 6) {
    local_12 = 9;
    uVar6 = 0x297;
  }
  else {
    local_12 = 4;
    uVar6 = 0x2a0;
  }
  _local_10 = CONCAT22(uVar2,uVar6);
  local_14 = GIOL_002d(uVar6,uVar2,&local_6,unaff_SS,local_12,(int)*(undefined4 *)(local_c + 0x6a),
                       (int)((ulong)*(undefined4 *)(local_c + 0x6a) >> 0x10));
  if (-1 < (int)local_14) {
    if ((*(int *)(iVar4 + 0x1a) == 0) && (*(int *)(iVar4 + 0x74) == 1)) {
      uVar8 = (undefined2)((ulong)*(undefined4 *)(local_c + 0x6a) >> 0x10);
      uVar5 = (undefined2)*(undefined4 *)(local_c + 0x6a);
      puVar3 = (undefined1 *)0x2a4;
      uVar6 = uVar2;
      uVar7 = 6;
    }
    else {
      local_8 = 0;
      UTNTX1_0069(&local_64,unaff_SS,&local_8,unaff_SS,*(undefined2 *)(iVar4 + 0x74));
      uVar8 = (undefined2)((ulong)*(undefined4 *)(local_c + 0x6a) >> 0x10);
      uVar5 = (undefined2)*(undefined4 *)(local_c + 0x6a);
      puVar3 = &local_64;
      uVar6 = unaff_SS;
      uVar7 = local_8;
    }
    local_14 = GIOL_002d(puVar3,uVar6,&local_6,unaff_SS,uVar7,uVar5,uVar8);
  }
  if ((-1 < (int)local_14) &&
     (local_14 = GIOL_002d(0x2aa,uVar2,&local_6,unaff_SS,0x14,(int)*(undefined4 *)(local_c + 0x6a),
                           (int)((ulong)*(undefined4 *)(local_c + 0x6a) >> 0x10)), local_14 < 0x8000
     )) {
    UTIO_002e((int)*(undefined4 *)(local_c + 0x6a),
              (int)((ulong)*(undefined4 *)(local_c + 0x6a) >> 0x10));
    return 2;
  }
  return 0xfeb2;
}


// ---- DEVISB_02_APR_84_08d5 @ 00a9:08d5

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far DEVISB_02_APR_84_08d5(undefined4 *param_1,undefined4 param_2)

{
  undefined4 uVar1;
  int iVar2;
  uint uVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  undefined1 local_12 [2];
  int local_10;
  undefined2 uStack_e;
  uint local_c;
  uint local_a;
  int local_8;
  undefined2 uStack_6;
  
  uVar4 = _UNK_00a9_0000;
  uVar1 = *(undefined4 *)((int)param_2 + 2);
  uStack_6 = (undefined2)((ulong)uVar1 >> 0x10);
  local_8 = (int)uVar1;
  UTIO_002e((int)*(undefined4 *)(local_8 + 0x6a),
            (int)((ulong)*(undefined4 *)(local_8 + 0x6a) >> 0x10));
  iVar2 = GIOL_002d(0x2be,uVar4,local_12,unaff_SS,0x19,(int)*(undefined4 *)(local_8 + 0x6a),
                    (int)((ulong)*(undefined4 *)(local_8 + 0x6a) >> 0x10));
  if (iVar2 < 0) {
LAB_00a9_0970:
    uVar4 = 0xfeb2;
  }
  else {
    uStack_e = (undefined2)((ulong)*param_1 >> 0x10);
    local_10 = (int)*param_1;
    local_c = *(int *)((undefined4 *)param_1 + 2) - 1;
    local_a = 0;
    do {
      if (local_c < local_a) break;
      uVar3 = GIOL_002d(local_10 + local_a * 0x10,uStack_e,local_12,unaff_SS,
                        *(int *)(local_10 + local_a * 0x10 + 10) + 1,
                        (int)*(undefined4 *)(local_8 + 0x6a),
                        (int)((ulong)*(undefined4 *)(local_8 + 0x6a) >> 0x10));
      if (0x7fff < uVar3) goto LAB_00a9_0970;
      local_a = local_a + 1;
    } while (local_a != 0);
    UTIO_002e((int)*(undefined4 *)(local_8 + 0x6a),
              (int)((ulong)*(undefined4 *)(local_8 + 0x6a) >> 0x10));
    uVar4 = 2;
  }
  return uVar4;
}


// ---- FUN_00a9_0992 @ 00a9:0992

void FUN_00a9_0992(undefined4 param_1,undefined4 param_2)

{
  undefined2 uVar1;
  
  uVar1 = (undefined2)((ulong)param_1 >> 0x10);
  DEVISB_02_APR_84_03f1((int)param_1,uVar1);
  DEVFLT_02_APR_84_07fb(2,0x4000,(int)param_1,uVar1,(int)param_2,(int)((ulong)param_2 >> 0x10));
  return;
}


// ---- DEVISB_02_APR_84_09c0 @ 00a9:09c0

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

uint __stdcall16far DEVISB_02_APR_84_09c0(undefined4 param_1,undefined4 param_2)

{
  undefined4 uVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  int iVar4;
  undefined2 uVar5;
  uint uVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  undefined2 uVar10;
  int iVar11;
  int iVar12;
  int iVar13;
  undefined2 unaff_SS;
  bool bVar14;
  undefined2 local_26;
  int local_24;
  undefined2 local_22;
  undefined2 local_20;
  undefined2 local_1e;
  int local_1c;
  int local_1a;
  int local_18;
  int local_16;
  int local_14;
  undefined2 local_12;
  undefined2 local_10 [4];
  undefined4 local_8;
  
  uVar5 = _UNK_00a9_0000;
  uVar10 = (undefined2)((ulong)param_2 >> 0x10);
  iVar8 = (int)param_2;
  local_8 = *(undefined4 *)(iVar8 + 0x24);
  DEHK08_12_JUL_83_0002((int)local_8,(int)((ulong)local_8 >> 0x10));
  local_10[0] = 0x50;
  local_26 = 0xff;
  local_24 = 0xff;
  local_22 = 0xff;
  local_20 = 0xffff;
  local_1e = 0;
  local_1c = 0;
  local_1a = 0;
  local_18 = 0;
  local_16 = 0;
  local_14 = 0;
  while (uVar6 = DEINPT_08_MAY_84_05ce
                           (local_10,unaff_SS,(int)*(undefined4 *)(iVar8 + 0x16),
                            (int)((ulong)*(undefined4 *)(iVar8 + 0x16) >> 0x10),(int)local_8,
                            (int)((ulong)local_8 >> 0x10)), uVar6 != 0xfef3) {
    if ((int)uVar6 < 0) {
      return uVar6;
    }
    uVar6 = DEVISB_02_APR_84_0265(0x26,uVar5,&local_26,unaff_SS,local_10,unaff_SS,iVar8,uVar10);
    if (0x7fff < uVar6) {
      if (((uVar6 == 0xfef2) || (uVar6 == 0xfef1)) &&
         (uVar6 = DEVISB_02_APR_84_08d5(0x26,uVar5,iVar8,uVar10), -1 < (int)uVar6)) {
        uVar6 = 2;
      }
      return uVar6;
    }
  }
  if (((1 < local_1c) || (1 < local_1a)) || ((1 < local_18 || ((1 < local_16 || (1 < local_14))))))
  {
    return 0xfe49;
  }
  iVar9 = (int)param_1;
  iVar11 = (int)((ulong)param_1 >> 0x10);
  if ((local_18 == 1) && (local_24 != 2)) {
    if (*(int *)(iVar9 + 4) != 2) {
      return 0xfe49;
    }
    if (local_1a != 0) {
      return 0xfe49;
    }
  }
  local_12 = *(undefined2 *)(iVar9 + 0x1a);
  iVar12 = (int)((ulong)*(undefined4 *)(iVar9 + 0x78) >> 0x10);
  iVar4 = (int)*(undefined4 *)(iVar9 + 0x78);
  uVar1 = *(undefined4 *)(iVar9 + 0x7c);
  uVar2 = *(undefined4 *)(iVar9 + 0x80);
  uVar3 = *(undefined4 *)(iVar9 + 0x84);
  uVar6 = DEVFLT_02_APR_84_08ef(2,iVar9,iVar11,iVar8,uVar10);
  if ((int)uVar6 < 0) {
    return uVar6;
  }
  if (local_1c == 1) {
    *(undefined2 *)(iVar9 + 2) = local_26;
  }
  if (local_1a == 1) {
    *(int *)(iVar9 + 4) = local_24;
  }
  if (local_18 == 1) {
    *(undefined2 *)(iVar9 + 6) = local_22;
  }
  if (local_16 == 1) {
    *(undefined2 *)(iVar9 + 8) = local_20;
  }
  if (local_14 == 1) {
    if (*(int *)(iVar9 + 4) != 0xb) {
      *(undefined2 *)(iVar9 + 4) = 3;
    }
    *(undefined2 *)(iVar9 + 10) = local_1e;
  }
  iVar7 = *(int *)(iVar9 + 0x1a);
  bVar14 = true;
  iVar13 = iVar11;
  if (iVar7 != 6) {
    if (iVar7 == 0) {
      DEVISB_02_APR_84_03f1(iVar9,iVar11);
      uVar6 = DEVISB_02_APR_84_0c3b(iVar9,iVar11,iVar8,uVar10);
      return uVar6;
    }
    bVar14 = iVar12 == 0 && iVar4 == 0;
    iVar7 = iVar4;
    iVar13 = iVar12;
  }
  if (!bVar14) {
    *(int *)(iVar9 + 0x78) = iVar7;
    *(int *)(iVar9 + 0x7a) = iVar13;
    *(undefined2 *)(iVar9 + 0x7c) = (int)uVar1;
    *(undefined2 *)(iVar9 + 0x7e) = (int)((ulong)uVar1 >> 0x10);
    *(undefined2 *)(iVar9 + 0x80) = (int)uVar2;
    *(undefined2 *)(iVar9 + 0x82) = (int)((ulong)uVar2 >> 0x10);
    *(undefined2 *)(iVar9 + 0x84) = (int)uVar3;
    *(undefined2 *)(iVar9 + 0x86) = (int)((ulong)uVar3 >> 0x10);
    if (((uint)*(byte *)(iVar7 + 5) != *(uint *)(iVar9 + 2)) && (*(uint *)(iVar9 + 2) != 0xff))
    goto LAB_00a9_0c22;
  }
  *(undefined2 *)(iVar9 + 0x18) = 0xff;
  uVar6 = FUN_00a9_0992(iVar9,iVar11,iVar8,uVar10);
  if ((int)uVar6 < 0) {
    return uVar6;
  }
LAB_00a9_0c22:
  uVar6 = DEVISB_02_APR_84_0470(iVar9,iVar11,iVar8,uVar10);
  return uVar6;
}


// ---- DEVISB_02_APR_84_0c3b @ 00a9:0c3b

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int __stdcall16far DEVISB_02_APR_84_0c3b(undefined4 param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined1 *puVar6;
  undefined1 *puVar7;
  undefined2 uVar8;
  int iVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 unaff_SS;
  undefined1 local_18 [4];
  undefined1 local_14 [4];
  undefined4 local_10;
  int local_c;
  undefined2 uStack_a;
  int local_8;
  undefined2 uStack_6;
  
  uVar11 = _UNK_00a9_0000;
  uVar8 = (undefined2)((ulong)param_2 >> 0x10);
  iVar4 = (int)param_2;
  uStack_6 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 2) >> 0x10);
  local_8 = (int)*(undefined4 *)(iVar4 + 2);
  uStack_a = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0x24) >> 0x10);
  local_c = (int)*(undefined4 *)(iVar4 + 0x24);
  local_10 = 0;
  iVar9 = (int)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  iVar3 = DEFI22_08_MAY_84_0267
                    (*(undefined2 *)(iVar5 + 2),local_14,unaff_SS,&local_10,unaff_SS,0,0,
                     *(undefined2 *)(local_8 + 0x28),local_8 + 0x20,uStack_6,iVar4,uVar8);
  if (-1 < iVar3) {
    uVar10 = (undefined2)((ulong)local_10 >> 0x10);
    if (((uint)*(byte *)((int)local_10 + 5) == *(uint *)(iVar5 + 2)) ||
       (*(uint *)(iVar5 + 2) == 0xff)) {
      iVar3 = iVar5;
      DEVFLT_02_APR_84_00cb(0xff,iVar5,iVar9,0,0,(int)local_10,uVar10);
      if (iVar9 == 0 && iVar3 == 0) {
        GIOL_002d(0x148,uVar11,local_18,unaff_SS,0x3c,(int)*(undefined4 *)(local_8 + 0x6a),
                  (int)((ulong)*(undefined4 *)(local_8 + 0x6a) >> 0x10));
        return -0x13b;
      }
      iVar3 = DEVFLT_02_APR_84_08ef(2,iVar5,iVar9,iVar4,uVar8);
      if (iVar3 < 0) {
        return iVar3;
      }
      *(undefined2 *)(iVar5 + 0x18) = 0xff;
      *(uint *)(iVar5 + 0x1a) = (uint)*(byte *)(local_8 + 0x28);
      *(undefined2 *)(iVar5 + 0x1c) = *(undefined2 *)(local_8 + 0x20);
      *(undefined2 *)(iVar5 + 0x1e) = *(undefined2 *)(local_8 + 0x22);
      *(undefined2 *)(iVar5 + 0x72) = 0x50;
      if (*(uint *)(local_c + 2) < 0x50) {
        *(uint *)(iVar5 + 0x72) = *(uint *)(local_c + 2);
      }
      puVar6 = (undefined1 *)(local_c + *(int *)(local_c + 6) + 8);
      puVar7 = (undefined1 *)(iVar5 + 0x22);
      for (iVar3 = *(int *)(iVar5 + 0x72); iVar3 != 0; iVar3 = iVar3 + -1) {
        puVar2 = puVar7;
        puVar7 = puVar7 + 1;
        puVar1 = puVar6;
        puVar6 = puVar6 + 1;
        *puVar2 = *puVar1;
      }
      uVar11 = (undefined2)((ulong)local_10 >> 0x10);
      *(undefined2 *)(iVar5 + 0x78) = (int)local_10;
      *(undefined2 *)(iVar5 + 0x7a) = uVar11;
      *(undefined2 *)(iVar5 + 0x7c) = local_14._0_2_;
      *(undefined2 *)(iVar5 + 0x7e) = local_14._2_2_;
      *(undefined2 *)(iVar5 + 0x80) = (int)local_10;
      *(undefined2 *)(iVar5 + 0x82) = uVar11;
      *(undefined2 *)(iVar5 + 0x84) = local_14._0_2_;
      *(undefined2 *)(iVar5 + 0x86) = local_14._2_2_;
      iVar3 = FUN_00a9_0992(iVar5,iVar9,iVar4,uVar8);
      if (iVar3 < 0) {
        return iVar3;
      }
      iVar3 = DEVISB_02_APR_84_0470(iVar5,iVar9,iVar4,uVar8);
      return iVar3;
    }
  }
  return -0x125;
}


// ---- FUN_00a9_0df2 @ 00a9:0df2

int FUN_00a9_0df2(undefined4 param_1,undefined4 param_2)

{
  int iVar1;
  undefined1 uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  undefined2 uVar7;
  int iVar8;
  undefined2 unaff_SS;
  byte bVar9;
  int iVar10;
  undefined2 uVar11;
  int iVar12;
  undefined2 uVar13;
  int iVar14;
  undefined1 local_18 [4];
  undefined1 local_14 [2];
  int local_12;
  int iStack_10;
  int local_e;
  int iStack_c;
  undefined4 local_a;
  int local_6;
  undefined2 local_4;
  
  iVar6 = (int)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  if (*(int *)(iVar3 + 4) == 2) {
    uVar7 = (undefined2)((ulong)param_2 >> 0x10);
    iVar4 = (int)param_2;
    local_4 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 2) >> 0x10);
    local_6 = (int)*(undefined4 *)(iVar4 + 2);
    local_a = (undefined2 *)CONCAT22(local_4,(undefined2 *)(local_6 + 0x14));
    uVar13 = 0;
    uVar11 = 0;
    while( true ) {
      iVar1 = iVar3;
      DEFI10_14_MAY_84_0002(*(undefined2 *)(iVar3 + 2),iVar4,uVar7,local_14,unaff_SS,uVar11,uVar13);
      _local_e = CONCAT22(iVar6,iVar1);
      bVar9 = 0;
      if (iVar6 == 0 && iVar1 == 0) break;
      iVar1 = DEFI20_14_JUL_83_0002
                        (((undefined2 *)local_a)[1],*local_a,*(undefined2 *)(iVar1 + 0xe),
                         *(undefined2 *)(iVar1 + 0xc),*(undefined2 *)(iVar1 + 10),
                         *(undefined2 *)(iVar1 + 8));
      if ((((uint)bVar9 << 7 | iVar1 << 8) & 0x100) != 0) {
        iVar8 = (int)((ulong)_local_e >> 0x10);
        iVar5 = (int)_local_e;
        uVar2 = 0;
        iVar1 = 0;
        iVar10 = 0;
        iVar12 = iVar5;
        iVar14 = iVar8;
        while( true ) {
          DEFI07_31_OCT_83_0002(CONCAT11(uVar2,0xff),CONCAT11(uVar2,2),iVar1,iVar10,iVar12,iVar14);
          _local_12 = CONCAT22(iVar8,iVar5);
          bVar9 = 0;
          if (iVar8 == 0 && iVar5 == 0) break;
          iVar1 = DEFI20_14_JUL_83_0002
                            (((undefined2 *)local_a)[1],*local_a,*(undefined2 *)(iVar5 + 0x12),
                             *(undefined2 *)(iVar5 + 0x14),*(undefined2 *)(iVar5 + 0xc),
                             *(undefined2 *)(iVar5 + 10));
          uVar2 = (undefined1)((uint)iVar1 >> 8);
          iVar12 = (int)_local_e;
          iVar14 = (int)((ulong)_local_e >> 0x10);
          if ((((uint)bVar9 << 7 | iVar1 << 8) & 0x100) != 0) {
            iVar1 = DEFI04_10_MAY_84_0002(local_18,unaff_SS,iVar12,iVar14,iVar4,uVar7);
            goto LAB_00a9_0edf;
          }
          iVar8 = (int)((ulong)_local_12 >> 0x10);
          iVar5 = (int)_local_12;
          iVar1 = iVar5;
          iVar10 = iVar8;
        }
      }
      uVar13 = (undefined2)((ulong)_local_e >> 0x10);
      uVar11 = (undefined2)_local_e;
    }
  }
  return -0x125;
  while (iVar1 = DEVFLT_02_APR_84_08ef(2,iVar3,iVar6,iVar4,uVar7), iVar1 < 0) {
LAB_00a9_0edf:
    if (iVar1 < 0) goto LAB_00a9_0f5d;
  }
  *(undefined2 *)(iVar3 + 0x18) = 0xff;
  *(uint *)(iVar3 + 6) = (uint)*(byte *)((int)_local_12 + 4);
  uVar11 = (undefined2)((ulong)_local_e >> 0x10);
  *(undefined2 *)(iVar3 + 0x78) = (int)_local_e;
  *(undefined2 *)(iVar3 + 0x7a) = uVar11;
  *(undefined2 *)(iVar3 + 0x7c) = local_18._0_2_;
  *(undefined2 *)(iVar3 + 0x7e) = local_18._2_2_;
  *(undefined2 *)(iVar3 + 0x80) = (int)_local_e;
  *(undefined2 *)(iVar3 + 0x82) = uVar11;
  *(undefined2 *)(iVar3 + 0x84) = local_18._0_2_;
  *(undefined2 *)(iVar3 + 0x86) = local_18._2_2_;
  iVar1 = FUN_00a9_0992(iVar3,iVar6,iVar4,uVar7);
LAB_00a9_0f5d:
  if (-1 < iVar1) {
    iVar1 = DEVISB_02_APR_84_0470(iVar3,iVar6,iVar4,uVar7);
  }
  return iVar1;
}


// ---- FUN_00a9_0f91 @ 00a9:0f91

void FUN_00a9_0f91(undefined2 *param_1,undefined4 param_2)

{
  int iVar1;
  int iVar2;
  undefined2 *puVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  *(undefined1 *)((int)*(undefined4 *)(iVar2 + 2) + 5) = 0xff;
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  puVar3 = (undefined2 *)param_1;
  if (puVar3[0xc] == 0xff) {
    DEVFLT_02_APR_84_08ef(*param_1,puVar3,uVar5,iVar2,uVar4);
  }
  else {
    DEVISB_02_APR_84_03f1(puVar3,uVar5);
    iVar1 = DEVFLT_02_APR_84_07fb(*param_1,0xff,puVar3,uVar5,iVar2,uVar4);
    if (-1 < iVar1) {
      DEVISB_02_APR_84_0470(puVar3,uVar5,iVar2,uVar4);
    }
  }
  return;
}


// ---- FUN_00a9_100c @ 00a9:100c

void FUN_00a9_100c(undefined4 param_1,undefined4 param_2)

{
  uint uVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_2 >> 0x10);
  uVar1 = DEVFLT_02_APR_84_08ef(2,(int)param_1,(int)((ulong)param_1 >> 0x10),(int)param_2,uVar2);
  if (0x7fff < uVar1) {
    DEHK07_31_OCT_83_0002(uVar1,(int)param_2,uVar2);
  }
  return;
}


// ---- DEVISB_02_APR_84_103c @ 00a9:103c

int __stdcall16far DEVISB_02_APR_84_103c(undefined4 param_1)

{
  undefined2 *puVar1;
  undefined1 *puVar2;
  undefined1 uVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 *puVar6;
  undefined1 *puVar7;
  undefined2 uVar8;
  undefined2 unaff_SS;
  undefined2 local_a3;
  undefined2 local_a1;
  undefined2 local_9f;
  undefined2 local_9d;
  undefined2 local_9b;
  undefined2 local_99;
  undefined2 local_8b;
  undefined2 local_89;
  undefined1 local_1b;
  undefined1 local_1a [9];
  undefined1 local_11 [11];
  uint local_6;
  
  puVar6 = &local_a3;
  for (iVar4 = 0x9d; iVar4 != 0; iVar4 = iVar4 + -1) {
    puVar1 = puVar6;
    puVar6 = (undefined2 *)((int)puVar6 + 1);
    *(undefined1 *)puVar1 = 0;
  }
  local_a3 = 0;
  local_a1 = 0xff;
  local_9f = 0xff;
  local_9d = 0xff;
  local_9b = 0xff;
  local_99 = 0;
  local_8b = 0;
  local_89 = 6;
  local_1b = 0;
  puVar7 = local_1a;
  for (iVar4 = 9; iVar4 != 0; iVar4 = iVar4 + -1) {
    puVar2 = puVar7;
    puVar7 = puVar7 + 1;
    *puVar2 = 0xff;
  }
  puVar7 = local_11;
  for (iVar4 = 0xb; iVar4 != 0; iVar4 = iVar4 + -1) {
    puVar2 = puVar7;
    puVar7 = puVar7 + 1;
    *puVar2 = 0xff;
  }
  DEVISB_02_APR_84_03f1(&local_a3,unaff_SS);
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  uVar5 = (undefined2)param_1;
  local_6 = DEIDSH_17_JAN_84_079f(0x2000,uVar5,uVar8);
  if ((int)local_6 < 0) {
    return local_6;
  }
  DEHK10_23_JAN_84_0002(uVar5,uVar8);
  do {
    do {
      local_6 = 2;
      uVar3 = DEINPT_08_MAY_84_0a1c(uVar5,uVar8);
                    /* WARNING: Switch is manually overridden */
      switch(uVar3) {
      default:
        local_6 = 0xfef9;
        break;
      case 2:
        local_6 = DEVISB_02_APR_84_0c3b(&local_a3,unaff_SS,uVar5,uVar8);
        break;
      case 4:
        local_6 = DEVISB_02_APR_84_09c0(&local_a3,unaff_SS,uVar5,uVar8);
        break;
      case 6:
        iVar4 = FUN_00a9_0f91(&local_a3,unaff_SS,uVar5,uVar8);
        return iVar4;
      case 7:
        FUN_00a9_100c(&local_a3,unaff_SS,uVar5,uVar8);
        return 2;
      case 8:
        local_6 = FUN_00a9_0df2(&local_a3,unaff_SS,uVar5,uVar8);
        break;
      case 9:
        local_6 = FUN_00a9_016d(&local_a3,unaff_SS,uVar5,uVar8);
      }
    } while (local_6 < 0x8000);
    DEHK07_31_OCT_83_0002(local_6,uVar5,uVar8);
  } while( true );
}


