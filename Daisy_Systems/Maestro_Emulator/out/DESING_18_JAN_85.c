// ---- DESING_18_JAN_85_0002 @ 0089:0002

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

uint __stdcall16far DESING_18_JAN_85_0002(undefined4 param_1)

{
  undefined2 uVar1;
  int iVar2;
  uint uVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  char local_19 [3];
  uint local_16;
  undefined2 local_14;
  undefined2 local_12;
  undefined2 local_10;
  undefined2 local_e;
  int local_c;
  undefined2 uStack_a;
  int local_8;
  undefined2 uStack_6;
  
  uVar1 = _caseD_10;
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  uStack_6 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 2) >> 0x10);
  local_8 = (int)*(undefined4 *)(iVar4 + 2);
  uStack_a = (undefined2)((ulong)*(undefined4 *)(iVar4 + 10) >> 0x10);
  local_c = (int)*(undefined4 *)(iVar4 + 10);
  local_16 = SYSL_0009(*(undefined2 *)(local_8 + 0x4a),1,0,0,&local_c,unaff_SS);
  if (local_16 < 0x8000) {
    local_e = *(undefined2 *)0x3;
    local_10 = *(undefined2 *)0x7;
    local_12 = *(undefined2 *)0x17;
    local_14 = *(undefined2 *)0xb;
    local_19[1] = 0xff;
    local_16 = DECNFG_21_JUN_84_0239(local_19 + 2,unaff_SS,0x42,0x1c,uVar1,iVar4,uVar5);
    if ((-1 < (int)local_16) &&
       (local_16 = DEMENU_27_MAR_84_0d6e(local_19,unaff_SS,iVar4,uVar5), -1 < (int)local_16)) {
      uVar3 = (uint)(byte)local_19[2];
      *(int *)0x3 = *(int *)0x3 + uVar3;
      *(int *)0x7 = *(int *)0x7 - uVar3;
      *(int *)0x17 = *(int *)0x17 - uVar3;
      if (local_19[0] == -1) {
        *(int *)0xb = *(int *)0xb - (uVar3 * 0xf + 6) / 7;
      }
      *(undefined1 *)(local_c + 0x1a) = *(undefined1 *)(local_8 + 0x58);
      *(undefined1 *)(local_c + 0x1b) = *(undefined1 *)(local_8 + 0x59);
      *(undefined2 *)(local_c + 0x10) = 0xc;
      *(undefined2 *)(local_c + 0x1c) = 0;
      *(undefined2 *)(local_c + 0x1e) = uVar1;
      local_16 = SYSL_0012(local_c,uStack_a,*(undefined2 *)(local_8 + 0x52));
      *(undefined2 *)0x3 = local_e;
      *(undefined2 *)0x7 = local_10;
      *(undefined2 *)0x17 = local_12;
      *(undefined2 *)0xb = local_14;
      iVar2 = local_16;
      do {
        if (iVar2 < 0) goto LAB_0089_0189;
        iVar2 = *(int *)(local_c + 0x18);
      } while (iVar2 < 0);
      *(undefined1 *)(iVar4 + 0x118) = 0;
      *(undefined2 *)(local_c + 0x10) = 0x11;
      *(undefined1 *)(local_c + 0x1a) = *(undefined1 *)(local_8 + 0x58);
      *(undefined1 *)(local_c + 0x1b) = *(undefined1 *)(local_8 + 0x59);
      *(int *)(local_c + 0x1c) = local_c + 0x20;
      *(undefined2 *)(local_c + 0x1e) = uStack_a;
      iVar2 = SYSL_0012(local_c,uStack_a,*(undefined2 *)(local_8 + 0x52));
      local_16 = iVar2;
LAB_0089_0189:
      if ((-1 < iVar2) && (-1 < *(int *)(local_c + 0x18))) {
        *(undefined2 *)(local_8 + 0x5c) = *(undefined2 *)(iVar4 + 0x11c);
        *(undefined2 *)(local_8 + 0x5a) = *(undefined2 *)(iVar4 + 0x11a);
        *(undefined2 *)(local_8 + 0x60) = *(undefined2 *)(local_c + 0x25);
        *(undefined2 *)(local_8 + 0x5e) = *(undefined2 *)(local_c + 0x27);
        uVar3 = DEIDSH_17_JAN_84_02e7(iVar4,uVar5);
        if (uVar3 < 0x8000) {
          return 2;
        }
      }
      local_16 = -0x197;
    }
  }
  else {
    local_16 = -0x18d;
  }
  return local_16;
}


// ---- DESING_18_JAN_85_01ed @ 0089:01ed

void __stdcall16far DESING_18_JAN_85_01ed(undefined4 param_1)

{
  uint uVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  uVar1 = DEIDSH_17_JAN_84_021e(0xff,(int)param_1,uVar2);
  if (0x7fff < uVar1) {
    DEHK07_31_OCT_83_0002(uVar1,(int)param_1,uVar2);
  }
  return;
}


// ---- DESING_18_JAN_85_021e @ 0089:021e

void __stdcall16far DESING_18_JAN_85_021e(undefined4 param_1,undefined4 param_2)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  int iVar5;
  
  uVar1 = *(undefined4 *)((int)param_2 + 2);
  uVar4 = (undefined2)((ulong)uVar1 >> 0x10);
  iVar2 = (int)uVar1;
  iVar5 = (int)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
                    /* WARNING: Switch is manually overridden */
  switch(*(undefined1 *)(iVar3 + 5)) {
  case 1:
    if ((int)((ulong)*(undefined4 *)(iVar2 + 0x2a) >> 0x10) == iVar5 &&
        (int)*(undefined4 *)(iVar2 + 0x2a) == iVar3) {
      *(undefined2 *)(iVar2 + 0x2a) = 0;
      *(undefined2 *)(iVar2 + 0x2c) = 0;
    }
    break;
  case 2:
    if ((int)((ulong)*(undefined4 *)(iVar2 + 0x32) >> 0x10) == iVar5 &&
        (int)*(undefined4 *)(iVar2 + 0x32) == iVar3) {
      *(undefined2 *)(iVar2 + 0x32) = 0;
      *(undefined2 *)(iVar2 + 0x34) = 0;
    }
    break;
  case 3:
    if ((int)((ulong)*(undefined4 *)(iVar2 + 0x3a) >> 0x10) == iVar5 &&
        (int)*(undefined4 *)(iVar2 + 0x3a) == iVar3) {
      *(undefined2 *)(iVar2 + 0x3a) = 0;
      *(undefined2 *)(iVar2 + 0x3c) = 0;
    }
    break;
  case 4:
    if ((int)((ulong)*(undefined4 *)(iVar2 + 0x42) >> 0x10) == iVar5 &&
        (int)*(undefined4 *)(iVar2 + 0x42) == iVar3) {
      *(undefined2 *)(iVar2 + 0x42) = 0;
      *(undefined2 *)(iVar2 + 0x44) = 0;
    }
  }
  if ((int)((ulong)*(undefined4 *)(iVar2 + 0xb) >> 0x10) == iVar5 &&
      (int)*(undefined4 *)(iVar2 + 0xb) == iVar3) {
    *(undefined2 *)(iVar2 + 0xb) = 0;
    *(undefined2 *)(iVar2 + 0xd) = 0;
  }
  return;
}


// ---- DESING_18_JAN_85_030e @ 0089:030e

undefined2 __stdcall16far DESING_18_JAN_85_030e(undefined4 param_1)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  uint uVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 local_10;
  
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar5 + 0x9c) >> 0x10);
  iVar3 = (int)*(undefined4 *)(iVar5 + 0x9c);
  for (local_10 = 0; local_10 < *(uint *)(iVar5 + 0xa4); local_10 = local_10 + 1) {
    iVar2 = local_10 * 0x10;
    if ((int)((ulong)*(undefined4 *)(iVar3 + iVar2) >> 0x10) != 0 ||
        (int)*(undefined4 *)(iVar3 + iVar2) != 0) {
      uVar1 = *(undefined4 *)(iVar3 + iVar2 + 4);
      uVar4 = DEFR05_27_MAR_84_00cb
                        ((int)*(undefined4 *)(iVar3 + iVar2),
                         (int)((ulong)*(undefined4 *)(iVar3 + iVar2) >> 0x10),(int)uVar1,
                         (int)((ulong)uVar1 >> 0x10),iVar5,uVar6);
      if (0x7fff < uVar4) {
        DEHK07_31_OCT_83_0002(uVar4,iVar5,uVar6);
      }
      uVar1 = *(undefined4 *)(iVar3 + local_10 * 0x10);
      DESING_18_JAN_85_021e((int)uVar1,(int)((ulong)uVar1 >> 0x10));
    }
  }
  *(undefined2 *)(iVar5 + 0xa4) = 0;
  return 2;
}


// ---- FUN_0089_042d @ 0089:042d

void FUN_0089_042d(byte param_1,undefined4 param_2)

{
  undefined4 uVar1;
  undefined4 uVar2;
  int iVar3;
  uint uVar4;
  int iVar5;
  undefined2 uVar6;
  int iVar7;
  undefined2 local_10;
  
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  iVar5 = (int)param_2;
  uVar1 = *(undefined4 *)(iVar5 + 0x9c);
  for (local_10 = 0; local_10 < *(uint *)(iVar5 + 0xa4); local_10 = local_10 + 1) {
    uVar2 = *(undefined4 *)((int)uVar1 + local_10 * 0x10);
    iVar7 = (int)((ulong)uVar2 >> 0x10);
    iVar3 = (int)uVar2;
    if (iVar7 != 0 || iVar3 != 0) {
      if ((param_1 & 1) == 0) {
        uVar4 = DEFRTB_30_MAY_84_051c(iVar3,iVar7,iVar5,uVar6);
      }
      else {
        uVar4 = DEFRTB_30_MAY_84_04b5(iVar3,iVar7,iVar5,uVar6);
      }
      if (0x7fff < uVar4) {
        DEHK07_31_OCT_83_0002(uVar4,iVar5,uVar6);
      }
    }
  }
  return;
}


// ---- DESING_18_JAN_85_04c0 @ 0089:04c0

undefined2 __stdcall16far DESING_18_JAN_85_04c0(undefined4 param_1)

{
  byte extraout_AH;
  uint uVar1;
  int iVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  FUN_0089_042d((uint)(byte)((ulong)*(undefined4 *)(iVar2 + 2) >> 8) << 8,iVar2,uVar3);
  uVar1 = DEIDSH_17_JAN_84_021e((uint)extraout_AH << 8,iVar2,uVar3);
  if (0x7fff < uVar1) {
    DEHK07_31_OCT_83_0002(uVar1,iVar2,uVar3);
  }
  FUN_0089_042d(0xff,iVar2,uVar3);
  return 2;
}


// ---- DESING_18_JAN_85_0519 @ 0089:0519

void __stdcall16far DESING_18_JAN_85_0519(undefined4 param_1)

{
  undefined4 uVar1;
  int iVar2;
  undefined2 uVar3;
  int iVar4;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  uVar1 = *(undefined4 *)((int)param_1 + 6);
  iVar4 = (int)((ulong)uVar1 >> 0x10);
  iVar2 = (int)uVar1;
  if (iVar4 != 0 || iVar2 != 0) {
    *(undefined2 *)(iVar2 + 5) = 0;
  }
  DESING_18_JAN_85_04c0((int)param_1,uVar3);
  return;
}


// ---- FUN_0089_0550 @ 0089:0550

uint FUN_0089_0550(int param_1,int param_2,undefined4 param_3)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  uint local_8;
  
  uVar4 = (undefined2)((ulong)param_3 >> 0x10);
  uVar1 = *(undefined4 *)((int)param_3 + 0x9c);
  uVar5 = (undefined2)((ulong)uVar1 >> 0x10);
  iVar2 = (int)uVar1;
  local_8 = 0;
  while( true ) {
    if (*(uint *)((int)param_3 + 0xa4) <= local_8) {
      return local_8 & 0xff00;
    }
    uVar1 = *(undefined4 *)(iVar2 + local_8 * 0x10 + 8);
    iVar3 = (int)uVar1;
    if (((int)((ulong)uVar1 >> 0x10) == param_2 && iVar3 == param_1) ||
       (uVar1 = *(undefined4 *)(iVar2 + local_8 * 0x10), iVar3 = (int)uVar1,
       (int)((ulong)uVar1 >> 0x10) == param_2 && iVar3 == param_1)) break;
    local_8 = local_8 + 1;
  }
  return CONCAT11((char)((uint)iVar3 >> 8),0xff);
}


// ---- FUN_0089_05c9 @ 0089:05c9

void FUN_0089_05c9(undefined4 param_1,undefined4 param_2)

{
  char cVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  bool bVar8;
  undefined4 local_e;
  undefined2 local_a;
  uint local_8;
  undefined2 local_6;
  undefined2 uStack_4;
  
  iVar2 = (int)param_2;
  iVar5 = (int)((ulong)param_2 >> 0x10);
  bVar8 = true;
  if (param_1._2_2_ == 0 && (int)param_1 == 0) goto LAB_0089_062a;
  local_e = 0;
  local_a = 0;
  while( true ) {
    iVar3 = iVar2;
    DEFI10_14_MAY_84_0002
              (CONCAT11((char)((uint)&local_a >> 8),3),iVar2,iVar5,&local_a,unaff_SS,(int)local_e,
               (int)((ulong)local_e >> 0x10));
    local_e = CONCAT22(iVar5,iVar3);
    DEFI08_31_OCT_83_0002(iVar2,iVar5,local_a);
    bVar8 = iVar5 == 0 && iVar3 == 0;
    if (iVar5 != 0 || iVar3 != 0) {
      bVar8 = iVar5 == 0 && iVar3 == 0;
    }
LAB_0089_062a:
    if (bVar8) break;
    uVar6 = (undefined2)((ulong)local_e >> 0x10);
    uVar4 = (undefined2)local_e;
    uVar7 = uVar4;
    DEFI07_31_OCT_83_0002(0xff,6,0,0,uVar4,uVar6);
    _local_6 = CONCAT22(uVar6,uVar7);
    UTARI2_0002(0x12,uVar7,uVar6);
    _local_6 = CONCAT22(uVar6,uVar7);
    cVar1 = FUN_0089_0550(uVar4,uVar6,iVar2,iVar5);
    if (cVar1 == '\0') {
      local_8 = 0;
      while( true ) {
        uVar7 = (undefined2)((ulong)_local_6 >> 0x10);
        if (*(uint *)((int)_local_6 + 0x10) <= local_8) break;
        if (*(int *)((int)_local_6 + local_8 * 0xe) == *(int *)((int)param_1 + 3)) {
          DEDR12_21_DEC_83_0002(0xfffe,uVar4,uVar6,iVar2,iVar5);
        }
        if (*(int *)((int)_local_6 + local_8 * 0xe + 7) == *(int *)((int)param_1 + 3)) {
          DEDR12_21_DEC_83_0002(0xfffe,uVar4,uVar6,iVar2,iVar5);
        }
        local_8 = local_8 + 1;
      }
    }
  }
  return;
}


// ---- DESING_18_JAN_85_06e3 @ 0089:06e3

uint __stdcall16far DESING_18_JAN_85_06e3(undefined4 param_1)

{
  char *pcVar1;
  undefined4 uVar2;
  undefined2 uVar3;
  uint uVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  undefined2 uVar9;
  undefined2 unaff_SS;
  int local_1c;
  undefined2 uStack_1a;
  int local_18;
  int local_16;
  int local_14;
  int local_12;
  int local_10;
  uint local_e;
  int local_c;
  undefined2 uStack_a;
  int local_8;
  undefined2 uStack_6;
  
  uVar9 = (undefined2)((ulong)param_1 >> 0x10);
  iVar8 = (int)param_1;
  pcVar1 = (char *)*(undefined4 *)(iVar8 + 2);
  _local_8 = CONCAT22(uVar9,iVar8 + 0x9c);
  uStack_a = (undefined2)((ulong)*(undefined4 *)(iVar8 + 0x9c) >> 0x10);
  local_c = (int)*(undefined4 *)(iVar8 + 0x9c);
  local_10 = *(int *)(iVar8 + 0xa4);
  if (local_10 != 0) {
    uVar4 = SYSL_0087(0,local_10 * 8,0,&local_1c,unaff_SS);
    if (0x7fff < uVar4) {
      return 0xfe87;
    }
    iVar5 = local_10 * 4 + local_1c;
    uVar3 = uStack_1a;
    for (local_12 = 0; local_12 <= local_10 + -1; local_12 = local_12 + 1) {
      iVar6 = local_12 * 4;
      uVar2 = *(undefined4 *)(local_c + local_12 * 0x10);
      *(undefined2 *)(local_1c + iVar6) = (int)uVar2;
      *(undefined2 *)(local_1c + iVar6 + 2) = (int)((ulong)uVar2 >> 0x10);
      uVar2 = *(undefined4 *)(local_c + local_12 * 0x10 + 8);
      *(undefined2 *)(iVar5 + iVar6) = (int)uVar2;
      *(undefined2 *)(iVar5 + iVar6 + 2) = (int)((ulong)uVar2 >> 0x10);
    }
    for (local_12 = 0; local_12 <= (int)(local_10 - 2U); local_12 = local_12 + 1) {
      uVar2 = *(undefined4 *)(iVar5 + local_12 * 4);
      local_16 = (int)((ulong)uVar2 >> 0x10);
      local_18 = (int)uVar2;
      iVar6 = local_12;
      if (local_16 != 0 || local_18 != 0) {
        while (local_14 = iVar6 + 1, local_14 <= local_10 + -1) {
          iVar7 = local_14 * 4;
          iVar6 = local_14;
          if ((int)((ulong)*(undefined4 *)(local_1c + iVar7) >> 0x10) == local_16 &&
              (int)*(undefined4 *)(local_1c + iVar7) == local_18) {
            *(undefined2 *)(local_1c + iVar7) = 0;
            *(undefined2 *)(local_1c + iVar7 + 2) = 0;
            *(undefined2 *)(iVar5 + local_12 * 4) = 0;
            *(undefined2 *)(iVar5 + local_12 * 4 + 2) = 0;
          }
        }
      }
    }
    local_e = DEIDSH_17_JAN_84_05c3
                        (local_1c,uStack_1a,local_10,0x7ffe,local_10 - 2U & 0xff00,iVar8,uVar9);
    if ((int)local_e < 0) {
      return local_e;
    }
    if ((*pcVar1 == -1) &&
       (local_e = DEIDSH_17_JAN_84_04af(iVar5,uVar3,local_10,0x7ffe,local_e & 0xff00,iVar8,uVar9),
       (int)local_e < 0)) {
      return local_e;
    }
    uVar4 = SYSL_0090((int)_local_1c,(int)((ulong)_local_1c >> 0x10));
    if ((int)uVar4 < 0) {
      return uVar4;
    }
  }
  return 2;
}


// ---- DESING_18_JAN_85_0899 @ 0089:0899

uint __stdcall16far DESING_18_JAN_85_0899(undefined4 param_1)

{
  undefined4 uVar1;
  uint uVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined2 unaff_SS;
  bool bVar13;
  bool bVar14;
  bool bVar15;
  undefined1 local_24 [4];
  int local_20;
  int local_1e;
  undefined2 uStack_1c;
  uint local_1a;
  uint local_18;
  uint local_16;
  undefined4 local_10;
  undefined4 local_c;
  
  uVar9 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  _local_1e = CONCAT22(uVar9,iVar5 + 0x9c);
  local_10 = *(undefined4 *)(iVar5 + 0x9c);
  local_16 = DEBLKU_16_FEB_83_0795(iVar5,uVar9);
  if (0x7fff < local_16) {
    DEHK07_31_OCT_83_0002(local_16,iVar5,uVar9);
  }
  local_20 = *(int *)((int)_local_1e + 8);
  if (local_20 != 0) {
    uVar2 = SYSL_0087(0,local_20 * 8,0,local_24,unaff_SS);
    if (0x7fff < uVar2) {
      return 0xfe87;
    }
    uVar10 = local_24._2_2_;
    iVar6 = local_24._0_2_;
    UTARI2_0002(local_20 << 2,iVar6,uVar10);
    local_18 = 0;
    do {
      iVar7 = local_24._0_2_;
      uVar11 = local_24._2_2_;
      if (local_20 - 1U < local_18) break;
      iVar8 = local_18 * 4;
      uVar12 = (undefined2)((ulong)local_10 >> 0x10);
      uVar1 = *(undefined4 *)((int)local_10 + local_18 * 0x10 + 8);
      *(undefined2 *)(iVar7 + iVar8) = (int)uVar1;
      *(undefined2 *)(iVar7 + iVar8 + 2) = (int)((ulong)uVar1 >> 0x10);
      uVar1 = *(undefined4 *)((int)local_10 + local_18 * 0x10);
      *(undefined2 *)(iVar6 + iVar8) = (int)uVar1;
      *(undefined2 *)(iVar6 + iVar8 + 2) = (int)((ulong)uVar1 >> 0x10);
      local_18 = local_18 + 1;
    } while (local_18 != 0);
    local_18 = 1;
    do {
      uVar2 = local_20 - 1;
      if (uVar2 < local_18) break;
      uVar1 = *(undefined4 *)(iVar6 + local_18 * 4);
      iVar8 = (int)((ulong)uVar1 >> 0x10);
      uVar3 = (uint)uVar1;
      uVar2 = uVar3;
      if (iVar8 != 0 || uVar3 != 0) {
        local_1a = 0;
        do {
          uVar2 = local_18 - 1;
          if (uVar2 < local_1a) break;
          iVar4 = local_1a * 4;
          uVar2 = (uint)*(undefined4 *)(iVar7 + iVar4);
          if ((int)((ulong)*(undefined4 *)(iVar7 + iVar4) >> 0x10) == iVar8 && uVar2 == uVar3) {
            uVar2 = 0;
            *(undefined2 *)(iVar7 + iVar4) = 0;
            *(undefined2 *)(iVar7 + iVar4 + 2) = 0;
            *(undefined2 *)(iVar6 + local_18 * 4) = 0;
            *(undefined2 *)(iVar6 + local_18 * 4 + 2) = 0;
          }
          local_1a = local_1a + 1;
        } while (local_1a != 0);
      }
      local_18 = local_18 + 1;
    } while (local_18 != 0);
    local_16 = DEIDSH_17_JAN_84_05c3(iVar7,uVar11,local_20,0x7ffe,uVar2 & 0xff00,iVar5,uVar9);
    bVar15 = SBORROW2(local_16,-1);
    bVar14 = (int)(local_16 + 1) < 0;
    bVar13 = local_16 == 0xffff;
    if (-1 < (int)local_16) {
      local_16 = DEIDSH_17_JAN_84_04af(iVar6,uVar10,local_20,0x7ffe,local_16 & 0xff00,iVar5,uVar9);
      bVar15 = SBORROW2(local_16,-1);
      bVar14 = (int)(local_16 + 1) < 0;
      bVar13 = local_16 == 0xffff;
      if (-1 < (int)local_16) {
        local_16 = SYSL_0090(local_24._0_2_,local_24._2_2_);
        bVar15 = SBORROW2(local_16,-1);
        bVar14 = (int)(local_16 + 1) < 0;
        bVar13 = local_16 == 0xffff;
      }
    }
    if (bVar13 || bVar15 != bVar14) {
      return local_16;
    }
    local_18 = 0;
    do {
      if (local_20 - 1U < local_18) break;
      uVar10 = (undefined2)((ulong)local_10 >> 0x10);
      local_c = *(undefined4 *)((int)local_10 + local_18 * 0x10 + 8);
      iVar6 = (int)((ulong)local_c >> 0x10);
      if (iVar6 != 0 || (int)local_c != 0) {
        uVar1 = *(undefined4 *)((int)local_10 + local_18 * 0x10 + 0xc);
        local_16 = DEFR05_27_MAR_84_00cb
                             ((int)local_c,iVar6,(int)uVar1,(int)((ulong)uVar1 >> 0x10),iVar5,uVar9)
        ;
        if (0x7fff < local_16) {
          DEHK07_31_OCT_83_0002(local_16,iVar5,uVar9);
        }
        uVar1 = *(undefined4 *)((int)local_10 + local_18 * 0x10 + 8);
        DESING_18_JAN_85_021e((int)uVar1,(int)((ulong)uVar1 >> 0x10));
      }
      local_18 = local_18 + 1;
    } while (local_18 != 0);
  }
  *(undefined2 *)((int)_local_1e + 8) = 0;
  return 2;
}


// ---- DESING_18_JAN_85_0ad0 @ 0089:0ad0

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far DESING_18_JAN_85_0ad0(undefined4 param_1)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  char local_b;
  undefined2 local_a;
  int local_8;
  undefined2 uStack_6;
  
  uVar1 = _caseD_10;
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  uStack_6 = (undefined2)((ulong)*(undefined4 *)(iVar2 + 2) >> 0x10);
  local_8 = (int)*(undefined4 *)(iVar2 + 2);
  SYSL_0000();
  local_a = DEHK09_30_MAR_84_0002(&local_b,unaff_SS,0x23,0x2b,uVar1,iVar2,uVar3);
  if (local_b == -1) {
    SYSL_0000();
    DEHK09_30_MAR_84_0002(&local_b,unaff_SS,0x15,0x4f,uVar1,iVar2,uVar3);
    if (local_b == -1) {
      *(undefined1 *)(local_8 + 4) = 0;
    }
  }
  return 2;
}


