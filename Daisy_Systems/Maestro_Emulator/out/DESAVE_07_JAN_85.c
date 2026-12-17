// ---- caseD_54 @ 0083:0002

undefined2 switchD_0083:0434::caseD_54(int param_1,undefined4 param_2,undefined4 param_3)

{
  undefined2 uVar1;
  uint uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined1 local_37 [20];
  undefined1 local_23 [20];
  undefined1 local_f [3];
  undefined2 local_c;
  undefined2 local_a;
  int local_8;
  int local_6;
  undefined2 uStack_4;
  
  uVar4 = (undefined2)((ulong)param_3 >> 0x10);
  iVar3 = (int)param_3;
  uStack_4 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 2) >> 0x10);
  local_6 = (int)*(undefined4 *)(iVar3 + 2);
  local_f._1_2_ = DECNFG_21_JUN_84_0239(local_f,unaff_SS,0x42,0x3e,unaff_DS,iVar3,uVar4);
  uVar1 = DESAVE_07_JAN_85_06d8(iVar3,uVar4);
  local_f._1_2_ = uVar1;
  local_8 = 0;
  local_a = 0;
  if (param_1 == 0) {
    if (((*(byte *)(local_6 + 5) & 1) == 0) && ((*(byte *)(local_6 + 6) & 1) == 0)) {
      local_c = OFORMT_015b(0x26,0x4d,unaff_DS,(int)*(undefined4 *)(local_6 + 0x6a),
                            (int)((ulong)*(undefined4 *)(local_6 + 0x6a) >> 0x10));
    }
    else {
      iVar3 = DESTOR_20_MAY_84_0198(0,local_f._0_2_,iVar3,uVar4);
      local_f._1_2_ = iVar3;
      if (-1 < iVar3) {
        *(undefined1 *)(local_6 + 6) = 0;
        *(undefined1 *)(local_6 + 5) = 0;
        FUN_0083_0197((int)*(undefined4 *)(local_6 + 0x6e),
                      (int)((ulong)*(undefined4 *)(local_6 + 0x6e) >> 0x10),
                      (int)*(undefined4 *)(local_6 + 0x6a),
                      (int)((ulong)*(undefined4 *)(local_6 + 0x6a) >> 0x10));
      }
    }
  }
  else {
    uVar1 = DBXL_0036(&local_a,unaff_SS,local_37,unaff_SS,(int)*(undefined4 *)(local_6 + 0x6e),
                      (int)((ulong)*(undefined4 *)(local_6 + 0x6e) >> 0x10));
    local_f._1_2_ = uVar1;
    uVar2 = DBXL_0075(param_1,(int)param_2,(int)((ulong)param_2 >> 0x10),
                      (int)*(undefined4 *)(local_6 + 0x6e),
                      (int)((ulong)*(undefined4 *)(local_6 + 0x6e) >> 0x10));
    if (0x7fff < uVar2) {
      return 0xfdeb;
    }
    uVar2 = DBXL_0036(&local_8,unaff_SS,local_23,unaff_SS,(int)*(undefined4 *)(local_6 + 0x6e),
                      (int)((ulong)*(undefined4 *)(local_6 + 0x6e) >> 0x10));
    local_f._1_2_ = uVar2;
    if (local_8 == 0) {
      uVar2 = DBXL_006c(local_a,local_37,unaff_SS,(int)*(undefined4 *)(local_6 + 0x6e),
                        (int)((ulong)*(undefined4 *)(local_6 + 0x6e) >> 0x10));
      local_f._1_2_ = uVar2;
    }
    iVar3 = DESTOR_20_MAY_84_0198(uVar2 & 0xff00,local_f._0_2_,iVar3,uVar4);
    local_f._1_2_ = iVar3;
    if (-1 < iVar3) {
      FUN_0083_0197((int)*(undefined4 *)(local_6 + 0x6e),
                    (int)((ulong)*(undefined4 *)(local_6 + 0x6e) >> 0x10),
                    (int)*(undefined4 *)(local_6 + 0x6a),
                    (int)((ulong)*(undefined4 *)(local_6 + 0x6a) >> 0x10));
    }
    iVar3 = DBXL_007e(1,(int)*(undefined4 *)(local_6 + 0x6e),
                      (int)((ulong)*(undefined4 *)(local_6 + 0x6e) >> 0x10));
    if ((iVar3 < 2) && (-1 < (int3)local_f)) {
      local_f._1_2_ = 0xfdea;
    }
  }
  DEDBX1_11_MAY_84_00ed
            ((int)*(undefined4 *)(local_6 + 0x6e),
             (int)((ulong)*(undefined4 *)(local_6 + 0x6e) >> 0x10));
  return local_f._1_2_;
}


// ---- FUN_0083_0197 @ 0083:0197

void FUN_0083_0197(undefined4 param_1,undefined4 param_2)

{
  undefined2 uVar1;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined1 local_106 [256];
  int local_6;
  undefined2 local_4;
  
  uVar1 = (undefined2)((ulong)param_2 >> 0x10);
  local_6 = OFORMT_015b(8,0x73,unaff_DS,(int)param_2,uVar1);
  local_4 = 0x100;
  local_6 = DEDBX1_11_MAY_84_0002
                      (&local_4,unaff_SS,local_106,unaff_SS,(int)param_1,
                       (int)((ulong)param_1 >> 0x10));
  if (-1 < local_6) {
    OFORMT_015b(local_4,local_106,unaff_SS,(int)param_2,uVar1);
  }
  return;
}


// ---- FUN_0083_01f2 @ 0083:01f2

void FUN_0083_01f2(undefined4 param_1)

{
  undefined4 uVar1;
  undefined4 *puVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  undefined1 local_22 [12];
  int local_16;
  int local_14;
  undefined1 local_12 [4];
  int local_e;
  undefined2 uStack_c;
  undefined4 local_a;
  undefined4 *local_6;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  local_a = *(undefined4 *)((int)param_1 + 2);
  local_6 = (undefined4 *)*(undefined4 *)((int)param_1 + 0x1a);
  uVar4 = (undefined2)((ulong)local_6 >> 0x10);
  puVar2 = (undefined4 *)local_6;
  uVar1 = *(undefined4 *)((int)local_a + 0x6e);
  uStack_c = (undefined2)((ulong)uVar1 >> 0x10);
  local_e = (int)uVar1;
  if (*(int *)((int)puVar2 + 6) != 0 || *(int *)(puVar2 + 1) != 0) {
    FILEL_002d(*(undefined2 *)(puVar2 + 1),*(undefined2 *)((int)puVar2 + 6),(int)*local_6,
               (int)((ulong)*local_6 >> 0x10));
  }
  uVar4 = (undefined2)((ulong)local_6 >> 0x10);
  *(undefined2 *)((undefined4 *)local_6 + 1) = 0;
  *(undefined2 *)((int)(undefined4 *)local_6 + 6) = 0;
  iVar3 = DBXL_0009(local_12,unaff_SS,1,0,(int)*(undefined4 *)(local_e + 0x10),
                    (int)((ulong)*(undefined4 *)(local_e + 0x10) >> 0x10));
  if (-1 < iVar3) {
    iVar3 = FILEL_00f3(local_22,unaff_SS,local_12._0_2_,local_12._2_2_,(int)*local_6,
                       (int)((ulong)*local_6 >> 0x10));
    if ((-1 < iVar3) && (local_14 == 0 && local_16 == 0)) {
      FILEL_00d8(local_12._0_2_,local_12._2_2_,(int)*local_6,(int)((ulong)*local_6 >> 0x10));
    }
  }
  return;
}


// ---- DESAVE_07_JAN_85_02b4 @ 0083:02b4

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 DESAVE_07_JAN_85_02b4(undefined2 param_1,undefined4 param_2)

{
  undefined1 uVar1;
  undefined2 uVar2;
  int iVar3;
  uint uVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  undefined1 uStack_e;
  undefined1 local_d [3];
  int local_a;
  undefined2 local_8;
  undefined2 local_6;
  
  local_6 = 0;
  local_d._1_2_ = 2;
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  iVar5 = (int)param_2;
  local_8 = (undefined2)((ulong)*(undefined4 *)(iVar5 + 0x1a) >> 0x10);
  local_a = (int)*(undefined4 *)(iVar5 + 0x1a);
  uVar2 = DECNFG_21_JUN_84_0239(local_d,unaff_SS,0x42,0x7b,_caseD_68,iVar5,uVar6);
  local_d._1_2_ = uVar2;
  do {
    uVar1 = DEINPT_08_MAY_84_0a1c(iVar5,uVar6);
                    /* WARNING: Switch is manually overridden */
    switch(uVar1) {
    default:
      local_d._1_2_ = 0xfef9;
      break;
    case 4:
      uVar2 = DEFN01_01_MAY_84_0002
                        (&local_6,unaff_SS,(int)*(undefined4 *)(iVar5 + 0x38),
                         (int)((ulong)*(undefined4 *)(iVar5 + 0x38) >> 0x10),iVar5,uVar6);
      local_d._1_2_ = uVar2;
      break;
    case 6:
      iVar3 = switchD_0083:0434::caseD_54
                        (local_6,(int)*(undefined4 *)(iVar5 + 0x38),
                         (int)((ulong)*(undefined4 *)(iVar5 + 0x38) >> 0x10),iVar5,uVar6);
      local_d._1_2_ = iVar3;
      local_8 = (undefined2)((ulong)*(undefined4 *)(iVar5 + 0x1a) >> 0x10);
      local_a = (int)*(undefined4 *)(iVar5 + 0x1a);
      if (1 < iVar3) {
        uVar4 = DEHK04_31_DEC_84_0002(iVar5,uVar6);
        if (0x7fff < uVar4) {
          uVar4 = DEHK03_29_MAY_84_062b(iVar5,uVar6);
          local_d._1_2_ = uVar4;
          if (0x7fff < uVar4) {
            DEHK07_31_OCT_83_0002(uVar4,iVar5,uVar6);
          }
          return 0xfe18;
        }
        if (*(int *)(local_a + 6) != 0 || *(int *)(local_a + 4) != 0) {
          return 2;
        }
        DEPAG1_08_JAN_85_00a9(&uStack_e,unaff_SS,local_d._0_2_,0,iVar5,uVar6);
        return 2;
      }
      break;
    case 7:
      return 2;
    }
    if (0x7fff < (uint)local_d._1_2_) {
      DEHK07_31_OCT_83_0002(local_d._1_2_,iVar5,uVar6);
    }
  } while( true );
}


// ---- DESAVE_07_JAN_85_03da @ 0083:03da

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 DESAVE_07_JAN_85_03da(undefined2 param_1,undefined4 param_2)

{
  undefined4 uVar1;
  undefined1 uVar2;
  undefined2 uVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  undefined1 uStack_14;
  undefined1 local_13 [3];
  undefined2 uStack_10;
  undefined2 local_e;
  undefined4 local_c;
  undefined4 local_8;
  
  local_e = 0;
  local_13._1_2_ = 2;
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  iVar5 = (int)param_2;
  local_8 = *(undefined4 *)(iVar5 + 0x1a);
  local_c = *(undefined4 *)(iVar5 + 2);
  uVar3 = DECNFG_21_JUN_84_0239(local_13,unaff_SS,0x42,0x8a,_caseD_68,iVar5,uVar6);
  local_13._1_2_ = uVar3;
  do {
    uVar2 = DEINPT_08_MAY_84_0a1c(iVar5,uVar6);
                    /* WARNING: Switch is manually overridden */
    switch(uVar2) {
    default:
      local_13._1_2_ = 0xfef9;
      break;
    case 4:
      uVar3 = DEFN01_01_MAY_84_0002
                        (&local_e,unaff_SS,(int)*(undefined4 *)(iVar5 + 0x38),
                         (int)((ulong)*(undefined4 *)(iVar5 + 0x38) >> 0x10),iVar5,uVar6);
      local_13._1_2_ = uVar3;
      break;
    case 6:
      iVar4 = switchD_0083:0434::caseD_54
                        (local_e,(int)*(undefined4 *)(iVar5 + 0x38),
                         (int)((ulong)*(undefined4 *)(iVar5 + 0x38) >> 0x10),iVar5,uVar6);
      local_13._1_2_ = iVar4;
      local_8 = *(undefined4 *)(iVar5 + 0x1a);
      uVar3 = (undefined2)((ulong)local_8 >> 0x10);
      if (1 < iVar4) {
        FUN_0083_01f2(iVar5,uVar6);
        uVar3 = DEHK03_29_MAY_84_062b(iVar5,uVar6);
        uVar1 = *(undefined4 *)((int)local_c + 0x6e);
        local_13._1_2_ = uVar3;
        DEDBX1_11_MAY_84_0140((int)uVar1,(int)((ulong)uVar1 >> 0x10));
        return local_13._1_2_;
      }
      if (*(int *)((int)local_8 + 6) == 0 && *(int *)((int)local_8 + 4) == 0) {
        uStack_10 = DEPAG1_08_JAN_85_00a9(&uStack_14,unaff_SS,local_13._0_2_,0,iVar5,uVar6);
      }
      break;
    case 7:
      return 2;
    }
    if (0x7fff < (uint)local_13._1_2_) {
      DEHK07_31_OCT_83_0002(local_13._1_2_,iVar5,uVar6);
    }
  } while( true );
}


// ---- DESAVE_07_JAN_85_0505 @ 0083:0505

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

uint __stdcall16far DESAVE_07_JAN_85_0505(undefined4 param_1)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  undefined2 local_10;
  uint local_e;
  int local_c;
  undefined2 uStack_a;
  undefined2 local_8;
  undefined2 local_6;
  
  uVar4 = _caseD_68;
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  local_6 = (undefined2)((ulong)*(undefined4 *)(iVar2 + 0x1a) >> 0x10);
  local_8 = (undefined2)*(undefined4 *)(iVar2 + 0x1a);
  uStack_a = (undefined2)((ulong)*(undefined4 *)(iVar2 + 2) >> 0x10);
  local_c = (int)*(undefined4 *)(iVar2 + 2);
  local_10 = (uint)(byte)local_10;
  if (((*(byte *)(local_c + 5) & 1) != 0) || ((*(byte *)(local_c + 6) & 1) != 0)) {
    local_e = DEHK09_30_MAR_84_0002((int)&local_10 + 1,unaff_SS,0x3a,0,_caseD_68,iVar2,uVar3);
    if (0x7fff < local_e) {
      return -0x13f;
    }
    if (local_10._1_1_ == '\a') {
      return 7;
    }
    *(undefined1 *)(local_c + 6) = 0;
    *(undefined1 *)(local_c + 5) = 0;
  }
  local_e = DESAVE_07_JAN_85_06d8(iVar2,uVar3);
  if (local_10._1_1_ == -1) {
    local_e = DECNFG_21_JUN_84_0239(&local_10,unaff_SS,0x42,0x99,uVar4,iVar2,uVar3);
    uVar4 = 0x8d;
    local_e = DESTOR_20_MAY_84_0198(local_e & 0xff00,local_10,iVar2,uVar3);
    local_6 = (undefined2)((ulong)*(undefined4 *)(iVar2 + 0x1a) >> 0x10);
    local_8 = (undefined2)*(undefined4 *)(iVar2 + 0x1a);
    iVar1 = FUN_0083_0197((int)*(undefined4 *)(local_c + 0x6e),
                          (int)((ulong)*(undefined4 *)(local_c + 0x6e) >> 0x10),
                          (int)*(undefined4 *)(local_c + 0x6a),
                          (int)((ulong)*(undefined4 *)(local_c + 0x6a) >> 0x10));
  }
  else {
    FUN_0083_01f2(iVar2,uVar3);
    uVar4 = 0xb;
    iVar1 = DEBLKU_16_FEB_83_0672(iVar2,uVar3);
    local_e = iVar1;
  }
  if (-1 < (int)local_e) {
    local_10 = CONCAT11((char)((uint)iVar1 >> 8),0xff);
    local_e = iVar2;
    local_c = uVar3;
    DEIDSH_17_JAN_84_021e();
    local_10 = 0x45;
    uVar4 = 0x31;
    local_e = iVar2;
    local_c = uVar3;
    local_e = DEFRTB_30_MAY_84_021b();
  }
  if (-1 < (int)local_e) {
    local_10 = uVar4;
    local_e = iVar2;
    local_c = uVar3;
    DEHK03_29_MAY_84_062b();
    _local_c = CONCAT22(uStack_a,uVar3);
    local_10 = 0x17a;
    local_e = iVar2;
    local_e = DERASE_08_NOV_83_003d();
  }
  return local_e;
}


// ---- DESAVE_07_JAN_85_0643 @ 0083:0643

uint DESAVE_07_JAN_85_0643(undefined2 param_1,undefined4 param_2)

{
  undefined4 uVar1;
  undefined4 uVar2;
  undefined1 uVar3;
  int iVar4;
  undefined2 uVar5;
  uint local_c;
  
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  iVar4 = (int)param_2;
  uVar1 = *(undefined4 *)(iVar4 + 2);
  do {
    uVar3 = DEINPT_08_MAY_84_0a1c(iVar4,uVar5);
                    /* WARNING: Switch is manually overridden */
    switch(uVar3) {
    default:
      local_c = 0xfef9;
      break;
    case 6:
      local_c = DESAVE_07_JAN_85_0505(iVar4,uVar5);
      uVar2 = *(undefined4 *)((int)uVar1 + 0x6e);
      DEDBX1_11_MAY_84_0140((int)uVar2,(int)((ulong)uVar2 >> 0x10));
      if (1 < (int)local_c) {
        return local_c;
      }
      break;
    case 7:
      return 2;
    }
    if (0x7fff < local_c) {
      DEHK07_31_OCT_83_0002(local_c,iVar4,uVar5);
    }
  } while( true );
}


// ---- DESAVE_07_JAN_85_06d8 @ 0083:06d8

undefined2 __stdcall16far DESAVE_07_JAN_85_06d8(undefined4 param_1)

{
  undefined4 uVar1;
  byte bVar3;
  uint uVar2;
  int iVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  undefined1 local_10 [4];
  int local_c;
  undefined2 local_a;
  undefined4 *local_8;
  
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  local_8 = (undefined4 *)*(undefined4 *)(iVar4 + 0x1a);
  local_a = (undefined2)((ulong)*(undefined4 *)(iVar4 + 2) >> 0x10);
  local_c = (int)*(undefined4 *)(iVar4 + 2);
  uVar1 = *(undefined4 *)((int)*(undefined4 *)(local_c + 0x6e) + 0x10);
  bVar3 = (byte)((ulong)local_8 >> 8);
  uVar2 = DBXL_0009(local_10,unaff_SS,(uint)bVar3 << 8,CONCAT11(bVar3,0x26),(int)uVar1,
                    (int)((ulong)uVar1 >> 0x10));
  if (uVar2 < 0x8000) {
    uVar2 = FILEL_00d8(local_10._0_2_,local_10._2_2_,(int)*local_8,(int)((ulong)*local_8 >> 0x10));
    if (0x7fff < uVar2) {
      DEHK07_31_OCT_83_0002(0xfe24,iVar4,uVar5);
    }
    uVar2 = SYSL_0090(local_10._0_2_,local_10._2_2_);
    if (0x7fff < uVar2) {
      DEHK07_31_OCT_83_0002(0xfeca,iVar4,uVar5);
    }
    uVar5 = 2;
  }
  else {
    uVar5 = 0xfe31;
  }
  return uVar5;
}


// ---- DESAVE_07_JAN_85_077d @ 0083:077d

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __stdcall16far DESAVE_07_JAN_85_077d(undefined4 param_1)

{
  char *pcVar1;
  char *pcVar2;
  undefined2 uVar3;
  uint uVar4;
  int iVar5;
  int iVar6;
  char *pcVar7;
  char *pcVar8;
  undefined2 uVar9;
  undefined2 unaff_SS;
  bool bVar10;
  byte local_11;
  uint local_10;
  int local_e;
  undefined2 local_c;
  uint local_a;
  char *local_8;
  undefined2 uStack_6;
  
  uVar3 = _caseD_68;
  local_11 = 0x13;
  uVar9 = (undefined2)((ulong)param_1 >> 0x10);
  iVar6 = (int)param_1;
  uStack_6 = (undefined2)((ulong)*(undefined4 *)(iVar6 + 0x38) >> 0x10);
  local_8 = (char *)(char *)*(undefined4 *)(iVar6 + 0x38);
  local_c = (undefined2)((ulong)*(undefined4 *)(iVar6 + 2) >> 0x10);
  local_e = (int)*(undefined4 *)(iVar6 + 2);
  local_10 = DBXL_0036(&local_11,unaff_SS,local_8,uStack_6,(int)*(undefined4 *)(local_e + 0x6e),
                       (int)((ulong)*(undefined4 *)(local_e + 0x6e) >> 0x10));
  bVar10 = local_10 == 0xffff;
  if (local_10 < 0x8000) {
    uVar4 = (uint)local_11;
    pcVar8 = local_8;
    do {
      local_a = uVar4;
      uVar4 = local_a;
      if (local_a == 0) goto LAB_0083_07e3;
      do {
        if (uVar4 == 0) break;
        uVar4 = uVar4 - 1;
        pcVar1 = pcVar8;
        pcVar8 = pcVar8 + 1;
        bVar10 = *pcVar1 == '.';
      } while (!bVar10);
    } while (!bVar10);
    local_a = local_a - uVar4;
LAB_0083_07e3:
    local_a = local_a - 1;
    if (local_a == 0xffff) {
      local_a = (uint)local_11;
    }
    pcVar8 = local_8 + local_a;
    pcVar7 = (char *)0x3a;
    for (iVar5 = 4; iVar5 != 0; iVar5 = iVar5 + -1) {
      pcVar2 = pcVar8;
      pcVar8 = pcVar8 + 1;
      pcVar1 = pcVar7;
      pcVar7 = pcVar7 + 1;
      *pcVar2 = *pcVar1;
    }
    local_a = local_a + 4;
    local_10 = switchD_0083:0434::caseD_54(local_a,local_8,uStack_6,iVar6,uVar9);
    if (1 < (int)local_10) {
      FUN_0083_01f2(iVar6,uVar9);
      local_10 = DEHK03_29_MAY_84_062b(iVar6,uVar9);
    }
    uVar4 = local_10;
    if (local_10 < 0x8000) {
      return;
    }
  }
  else {
    uVar4 = 0xfec9;
  }
  DEHK07_31_OCT_83_0002(uVar4,iVar6,uVar9);
  return;
}


