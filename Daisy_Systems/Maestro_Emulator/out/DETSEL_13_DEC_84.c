// ---- DETSEL_13_DEC_84_0002 @ 0095:0002

undefined2 __stdcall16far DETSEL_13_DEC_84_0002(uint *param_1,int *param_2,undefined4 param_3)

{
  int iVar1;
  undefined1 uVar2;
  int local_8;
  
  iVar1 = 0;
  local_8 = 0;
  do {
    uVar2 = (undefined1)((uint)iVar1 >> 8);
    DEFI07_31_OCT_83_0002
              (CONCAT11(uVar2,0xff),CONCAT11(uVar2,8),local_8,0,(int)param_3,
               (int)((ulong)param_3 >> 0x10));
    if (local_8 == 0) {
      return 0xfdbb;
    }
    iVar1 = *param_2;
  } while ((iVar1 != *(int *)(local_8 + 10)) ||
          (iVar1 = ((int *)param_2)[1], iVar1 != *(int *)(local_8 + 0xc)));
  *param_1 = (uint)*(byte *)(local_8 + 4);
  return 2;
}


// ---- DETSEL_13_DEC_84_0074 @ 0095:0074

undefined2 __stdcall16far
DETSEL_13_DEC_84_0074
          (undefined2 *param_1,undefined2 *param_2,undefined2 *param_3,undefined2 param_4,
          undefined4 param_5)

{
  undefined2 uVar1;
  int iVar2;
  int iVar3;
  
  iVar3 = (int)((ulong)param_5 >> 0x10);
  iVar2 = (int)param_5;
  DEFI07_31_OCT_83_0002(param_4,8,0,0,iVar2,iVar3);
  if (iVar3 == 0 && iVar2 == 0) {
    uVar1 = 0xfedb;
  }
  else {
    *param_3 = *(undefined2 *)(iVar2 + 0x16);
    *param_2 = *(undefined2 *)(iVar2 + 10);
    ((undefined2 *)param_2)[1] = *(undefined2 *)(iVar2 + 0xc);
    *param_1 = *(undefined2 *)(iVar2 + 7);
    uVar1 = 2;
  }
  return uVar1;
}


// ---- FUN_0095_00e5 @ 0095:00e5

undefined2
FUN_0095_00e5(byte param_1,int *param_2,undefined4 param_3,undefined4 param_4,undefined4 param_5)

{
  int iVar1;
  uint uVar2;
  int iVar3;
  int iVar4;
  int *piVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 uVar10;
  undefined2 unaff_SS;
  undefined1 local_12 [4];
  undefined2 local_e;
  int local_c;
  undefined2 uStack_a;
  undefined4 local_6;
  undefined2 uVar9;
  
  uVar6 = (undefined2)((ulong)param_5 >> 0x10);
  iVar3 = (int)param_5;
  local_6 = *(undefined4 *)(iVar3 + 0x24);
  uVar7 = (undefined2)((ulong)local_6 >> 0x10);
  iVar4 = (int)local_6;
  iVar1 = iVar4 + *(int *)(iVar4 + 6) + 8;
  _local_c = CONCAT22(uVar7,iVar1);
  local_e = *(undefined2 *)(iVar4 + 2);
  if (5 < param_1) {
    return 0xfe6e;
  }
  iVar4 = (int)param_4;
  uVar8 = (undefined2)((ulong)param_4 >> 0x10);
  piVar5 = (int *)param_2;
  uVar9 = (undefined2)((ulong)param_2 >> 0x10);
  if (param_1 == 5) {
    if (*(char *)(iVar4 + 5) == '\x01') {
      uVar6 = DEFI24_29_SEP_83_00d6
                        (local_12,unaff_SS,piVar5,uVar9,local_e,iVar1,uVar7,iVar4,uVar8,iVar3,uVar6)
      ;
      return uVar6;
    }
    if (*(char *)(iVar4 + 5) == '\x02') {
      uVar6 = DEFI24_29_SEP_83_0002
                        (local_12,unaff_SS,piVar5,uVar9,local_e,iVar1,uVar7,iVar4,uVar8,iVar3,uVar6)
      ;
      return uVar6;
    }
    if ((*(char *)(iVar4 + 5) == '\x03') || (*(char *)(iVar4 + 5) == '\x04')) {
      uVar6 = DEFI25_17_FEB_84_00a5
                        (local_12,unaff_SS,piVar5,uVar9,local_e,iVar1,uVar7,iVar4,uVar8,iVar3,uVar6)
      ;
      return uVar6;
    }
  }
  else if (param_1 == 3) {
    if (*(char *)(iVar4 + 5) == '\x01') {
      uVar6 = DEFI24_29_SEP_83_016b
                        (local_12,unaff_SS,piVar5,uVar9,local_e,iVar1,uVar7,iVar4,uVar8,iVar3,uVar6)
      ;
      return uVar6;
    }
    if (*(char *)(iVar4 + 5) == '\x02') {
      uVar6 = DEFI24_29_SEP_83_01fe
                        (local_12,unaff_SS,piVar5,uVar9,local_e,iVar1,uVar7,iVar4,uVar8,iVar3,uVar6)
      ;
      return uVar6;
    }
    if ((*(char *)(iVar4 + 5) == '\x03') || (*(char *)(iVar4 + 5) == '\x04')) {
      uVar6 = DEFI25_17_FEB_84_0002
                        (local_12,unaff_SS,piVar5,uVar9,local_e,iVar1,uVar7,iVar4,uVar8,iVar3,uVar6)
      ;
      return uVar6;
    }
  }
  else if ((*(byte *)(iVar4 + 5) != 0) && (*(byte *)(iVar4 + 5) < 6)) {
    if ((param_1 != 1) || (*param_2 == -1)) {
      uVar7 = (undefined2)param_3;
      uVar10 = (undefined2)((ulong)param_3 >> 0x10);
                    /* WARNING: Switch is manually overridden */
      switch(*(undefined1 *)(iVar4 + 5)) {
      case 1:
        uVar2 = DETSEL_13_DEC_84_0002(piVar5,uVar9,uVar7,uVar10,iVar4,uVar8);
        break;
      case 2:
        uVar2 = DEFNDT_03_APR_84_08e0(piVar5,uVar9,uVar7,uVar10,iVar4,uVar8,iVar3,uVar6);
        break;
      case 3:
        uVar2 = DEFNDT_03_APR_84_00e6(piVar5,uVar9,uVar7,uVar10,iVar4,uVar8,iVar3,uVar6);
      }
      if ((param_1 != 1) && (0x7fff < uVar2)) {
                    /* WARNING: Switch is manually overridden */
        switch(param_1) {
        case 0:
          return 0xfdd4;
        default:
          return 0xfdb9;
        case 3:
          return 0xfdd2;
        case 5:
          return 0xfdd3;
        }
      }
    }
    return 2;
  }
  return 0xfdb9;
}


// ---- FUN_0095_031c @ 0095:031c

void FUN_0095_031c(undefined2 param_1,char param_2,undefined4 param_3,undefined1 *param_4,
                  undefined4 param_5,char *param_6,undefined4 param_7)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  int iVar3;
  uint uVar4;
  int iVar5;
  undefined1 *puVar6;
  undefined2 uVar7;
  int iVar8;
  int iVar9;
  char *pcVar10;
  undefined1 *puVar11;
  int iVar12;
  undefined1 *puVar13;
  undefined2 uVar14;
  undefined2 uVar15;
  int iVar16;
  undefined2 uVar17;
  int iVar18;
  undefined2 uVar19;
  int iVar20;
  bool bVar21;
  undefined2 local_c;
  undefined4 local_a;
  
  uVar14 = (undefined2)((ulong)param_7 >> 0x10);
  iVar9 = (int)param_7;
  uVar15 = (undefined2)((ulong)*(undefined4 *)(iVar9 + 2) >> 0x10);
  iVar3 = (int)*(undefined4 *)(iVar9 + 2);
  local_a = (undefined2 *)CONCAT22(uVar15,(undefined2 *)(iVar3 + 0x1c));
  uVar4 = DEDR09_13_DEC_83_0002(iVar9,uVar14);
  if (0x7fff < uVar4) {
    DEHK07_31_OCT_83_0002(uVar4,iVar9,uVar14);
  }
  iVar16 = (int)((ulong)param_3 >> 0x10);
  iVar5 = (int)param_3;
  pcVar10 = (char *)param_6;
  uVar17 = (undefined2)((ulong)param_6 >> 0x10);
  if (iVar16 != 0 || iVar5 != 0) {
    DEFR13_24_APR_84_0002(iVar5,iVar16);
    DEFR14_24_APR_84_0002(iVar5,iVar16);
    bVar21 = false;
    if (*(int *)(pcVar10 + 0xe) == iVar16) {
      bVar21 = *(int *)(pcVar10 + 0xc) == iVar5;
    }
    if (!bVar21) {
      DEDR12_21_DEC_83_0002(0x7ffe,iVar5,iVar16,iVar9,uVar14);
    }
  }
  iVar18 = (int)((ulong)param_4 >> 0x10);
  puVar6 = (undefined1 *)param_4;
  iVar12 = (int)param_5;
  uVar19 = (undefined2)((ulong)param_5 >> 0x10);
  if (iVar18 == 0 && puVar6 == (undefined1 *)0x0) {
    *(undefined2 *)(iVar12 + 10) = *local_a;
    *(undefined2 *)(iVar12 + 0xc) = *(undefined2 *)(iVar3 + 0x1e);
  }
  else {
    *(undefined2 *)(iVar12 + 10) = *(undefined2 *)(puVar6 + 10);
    *(undefined2 *)(iVar12 + 0xc) = *(undefined2 *)(puVar6 + 0xc);
    uVar7 = DEOB04_12_JUL_83_0002(0x4000,puVar6,iVar18);
    *(undefined2 *)(iVar12 + 7) = uVar7;
    if (pcVar10[1] == '\0') {
      *(undefined2 *)(iVar12 + 1) = *(undefined2 *)(puVar6 + 1);
      puVar11 = puVar6;
      UTARI2_0002(0xe,puVar6,iVar18);
      iVar20 = iVar18;
      puVar13 = puVar11;
      UTARI2_0002(0xe,iVar12,uVar19);
      for (iVar8 = *(int *)(puVar6 + 1) + -0xe; iVar8 != 0; iVar8 = iVar8 + -1) {
        puVar2 = puVar11;
        puVar11 = puVar11 + 1;
        puVar1 = puVar13;
        puVar13 = puVar13 + 1;
        *puVar2 = *puVar1;
      }
      *(undefined1 *)(iVar12 + 0x11) = puVar6[0x11];
      *local_a = *(undefined2 *)(iVar12 + 10);
      *(undefined2 *)(iVar3 + 0x1e) = *(undefined2 *)(iVar12 + 0xc);
    }
  }
  iVar20 = (int)((ulong)*(undefined4 *)(pcVar10 + 0xc) >> 0x10);
  iVar3 = (int)*(undefined4 *)(pcVar10 + 0xc);
  if (iVar20 != iVar16 || iVar3 != iVar5) {
    DEDR12_21_DEC_83_0002(0,iVar3,iVar20,iVar9,uVar14);
  }
  if (iVar18 != 0 || puVar6 != (undefined1 *)0x0) {
    local_c = DEOB11_06_JAN_84_0002((uint)(byte)((ulong)param_4 >> 8) << 8,puVar6,iVar18);
    *(undefined2 *)(puVar6 + 5) = 0;
  }
  DEDR01_06_JAN_84_0002
            (param_1,(int)*(undefined4 *)(pcVar10 + 0xc),
             (int)((ulong)*(undefined4 *)(pcVar10 + 0xc) >> 0x10),iVar9,uVar14);
  if (iVar18 != 0 || puVar6 != (undefined1 *)0x0) {
    *(undefined2 *)(puVar6 + 5) = local_c;
    uVar15 = DEOB04_12_JUL_83_0002(0,puVar6,iVar18);
    *(undefined2 *)(puVar6 + 7) = uVar15;
  }
  if (param_2 == '\0') {
    if ((iVar18 == 0 && puVar6 == (undefined1 *)0x0) && (*param_6 == '\0')) {
      DEPRMP_09_MAY_84_03e0(1,2,iVar9,uVar14);
    }
    else {
      DEDR06_13_DEC_83_0002(0xff,iVar12,uVar19,0,0,iVar9,uVar14);
      *param_6 = -1;
    }
    DEFNDT_03_APR_84_06ee(0xffff,*(undefined2 *)(pcVar10 + 4),iVar9,uVar14);
  }
  return;
}


// ---- DETSEL_13_DEC_84_0547 @ 0095:0547

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

uint __stdcall16far
DETSEL_13_DEC_84_0547(undefined2 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  char cVar1;
  undefined1 auVar2 [2];
  undefined4 uVar3;
  uint uVar4;
  undefined2 uVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  int iVar11;
  int iVar12;
  undefined2 unaff_SS;
  bool bVar13;
  undefined1 local_20 [2];
  uint local_1e;
  uint local_1c;
  undefined2 local_1a [2];
  undefined2 local_16;
  int local_14;
  undefined2 uStack_12;
  int local_10;
  int iStack_e;
  undefined4 local_c;
  int local_8;
  int iStack_6;
  
  uVar9 = (undefined2)((ulong)param_4 >> 0x10);
  iVar7 = (int)param_4;
  uVar4 = DECNFG_21_JUN_84_0239(local_1a,unaff_SS,0x57,0,_caseD_d3,iVar7,uVar9);
  _local_20 = CONCAT22(uVar4,local_20);
  if ((int)uVar4 < 0) {
    return uVar4;
  }
  uStack_12 = (undefined2)((ulong)*(undefined4 *)(iVar7 + 2) >> 0x10);
  local_14 = (int)*(undefined4 *)(iVar7 + 2);
  cVar1 = *(char *)(local_14 + 0x28);
  _local_20 = CONCAT31(stack0xffe1,cVar1);
  iVar6 = (int)param_3;
  uVar10 = (undefined2)((ulong)param_3 >> 0x10);
  if ((cVar1 == '\x01') && (*(char *)(iVar6 + 3) != '\x02')) {
    return 0xfdbd;
  }
  iVar11 = (int)((ulong)param_2 >> 0x10);
  iVar8 = (int)param_2;
  iStack_6 = (int)((ulong)*(undefined4 *)(iVar8 + 0xc) >> 0x10);
  local_8 = (int)*(undefined4 *)(iVar8 + 0xc);
  local_c = *(undefined4 *)(iVar8 + 0x10);
  if (cVar1 == '\x01') {
    uVar4 = DEFNDT_03_APR_84_0653(iVar8 + 4,iVar11,iVar7,uVar9);
    if ((int)uVar4 < 0) {
      return uVar4;
    }
    bVar13 = iStack_6 == 0 && local_8 == 0;
LAB_0095_05f2:
    if (bVar13) {
      return 0xfe6f;
    }
LAB_0095_06f5:
    if ((((int)((ulong)*(undefined4 *)(iVar8 + 0xc) >> 0x10) != iStack_6 ||
          (int)*(undefined4 *)(iVar8 + 0xc) != local_8) && (*(char *)(iVar6 + 3) == '\x02')) &&
       (uVar4 = FUN_0095_14b5(iVar8 + 0xc,iVar11,iVar8 + 0x10,iVar11,iVar7,uVar9), (int)uVar4 < 0))
    {
      return uVar4;
    }
    local_16 = *(undefined2 *)(iVar8 + 10);
    if ((char)param_1 == '\0') {
      local_1c = 2;
      *(undefined2 *)(iVar8 + 10) = 0xffff;
    }
    else {
      local_1c = FUN_0095_00e5(local_20,iVar8 + 10,iVar11,local_14 + 0x20,uStack_12,
                               (int)*(undefined4 *)(iVar8 + 0xc),
                               (int)((ulong)*(undefined4 *)(iVar8 + 0xc) >> 0x10),iVar7,uVar9);
      if (0x7fff < local_1c) {
        *(undefined2 *)(iVar8 + 10) = 0xffff;
      }
    }
    if (*(char *)(iVar8 + 3) == -1) {
      local_10 = 0;
      iStack_e = 0;
    }
    else {
      iVar12 = iVar8;
      if (local_20[0] == '\0') {
        DEFNDT_03_APR_84_0838
                  (param_1,*(undefined2 *)(iVar8 + 10),local_14 + 0x20,uStack_12,0xff,0xff,
                   *(undefined2 *)(iVar6 + 3),(int)*(undefined4 *)(iVar8 + 0xc),
                   (int)((ulong)*(undefined4 *)(iVar8 + 0xc) >> 0x10),iVar7,uVar9);
      }
      else {
        DEFNDT_03_APR_84_07be
                  (param_1,*(undefined2 *)(iVar8 + 10),*(undefined2 *)(iVar8 + 4),
                   *(undefined2 *)(iVar6 + 3),0,0,(int)*(undefined4 *)(iVar8 + 0xc),
                   (int)((ulong)*(undefined4 *)(iVar8 + 0xc) >> 0x10));
      }
      local_10 = iVar12;
      iStack_e = iVar11;
      if (((local_20[0] == '\x01') || ((int)local_1c < 0)) && (iVar11 == 0 && iVar12 == 0)) {
        *(int *)(iVar8 + 0xc) = local_8;
        *(int *)(iVar8 + 0xe) = iStack_6;
        *(undefined2 *)(iVar8 + 0x10) = (int)local_c;
        *(undefined2 *)(iVar8 + 0x12) = (int)((ulong)local_c >> 0x10);
        *(undefined2 *)(iVar8 + 10) = local_16;
        if (local_20[0] == '\x01') {
          return 0xfdbc;
        }
        if (*(char *)(iVar6 + 3) != '\x02') {
          return local_1c;
        }
        goto LAB_0095_08b5;
      }
    }
    *(undefined2 *)(iVar8 + 0x14) = 0;
    *(undefined2 *)(iVar8 + 0x16) = 0;
    if (iStack_e != 0 || local_10 != 0) {
      *(undefined1 *)(iVar8 + 4) = *(undefined1 *)(local_10 + 4);
      *(undefined2 *)(iVar8 + 10) =
           *(undefined2 *)
            (local_10 + *(int *)(local_10 + 0x12) * *(int *)(local_10 + 0x14) * 2 + 0x16);
      iVar12 = DEEX03_12_JUL_83_0002(local_10,iStack_e);
      if (iVar12 == -1) {
        bVar13 = (char)param_1 == '\0';
      }
      else {
        bVar13 = (char)param_1 == -1;
      }
      if (bVar13) {
        *(int *)(iVar8 + 0x14) = local_10;
        *(int *)(iVar8 + 0x16) = iStack_e;
      }
    }
    if ((*(char *)(iVar6 + 3) == '\a') || (*(char *)(iVar6 + 3) == '\x03')) {
      *(undefined1 *)(iVar8 + 4) = 0;
    }
    *(undefined1 *)(iVar8 + 2) = 0xff;
    FUN_0095_031c(local_1a[0],param_1,local_8,iStack_6,local_10,iStack_e,iVar6,uVar10,iVar8,iVar11,
                  iVar7,uVar9);
    if (*(char *)(local_14 + 3) == '\x01') {
      iVar12 = (int)((ulong)*(undefined4 *)(iVar8 + 0xc) >> 0x10);
      iVar6 = (int)*(undefined4 *)(iVar8 + 0xc);
      if (iVar12 != iStack_6 || iVar6 != local_8) {
        DEMENP_23_FEB_84_081e(iVar6,iVar12,iVar7,uVar9);
      }
    }
    uVar4 = 2;
  }
  else {
    if (((char)param_1 == -1) && (cVar1 != '\0')) {
      bVar13 = *(int *)(iVar8 + 0xe) == 0 && *(int *)(iVar8 + 0xc) == 0;
      goto LAB_0095_05f2;
    }
    if ((char)param_1 == -1) {
      local_20[1] = 2;
      local_20[0] = cVar1;
      auVar2 = local_20;
    }
    else {
      local_20[1] = 0xff;
      local_20[0] = cVar1;
      auVar2 = local_20;
    }
    _local_20 = CONCAT22(uVar4,auVar2);
    uVar4 = DEFI22_08_MAY_84_0267
                      (stack0xffe1,iVar8 + 0x10,iVar11,iVar8 + 0xc,iVar11,0,0,auVar2,local_14 + 0x20
                       ,uStack_12,iVar7,uVar9);
    _local_20 = CONCAT22(uVar4,auVar2);
    uVar3 = _local_20;
    local_20[1] = (char)((uint)auVar2 >> 8);
    bVar13 = local_20[1] == '\x02';
    _local_20 = uVar3;
    if (bVar13) {
      if (0x7fff < uVar4) {
        uVar5 = DEFI22_08_MAY_84_0267
                          (CONCAT11((char)((uint)(iVar8 + 0x10) >> 8),1),iVar8 + 0x10,iVar11,
                           iVar8 + 0xc,iVar11,0,0,auVar2,local_14 + 0x20,uStack_12,iVar7,uVar9);
        _local_20 = CONCAT22(uVar5,auVar2);
      }
      if (0x7fff < local_1e) {
        uVar5 = DEFI22_08_MAY_84_0267
                          (CONCAT11((char)((uint)(iVar8 + 0x10) >> 8),0xff),iVar8 + 0x10,iVar11,
                           iVar8 + 0xc,iVar11,0,0,local_20,local_14 + 0x20,uStack_12,iVar7,uVar9);
        _local_20 = CONCAT22(uVar5,local_20);
      }
    }
    if (local_1e < 0x8000) goto LAB_0095_06f5;
    *(int *)(iVar8 + 0xc) = local_8;
    *(int *)(iVar8 + 0xe) = iStack_6;
    *(undefined2 *)(iVar8 + 0x10) = (int)local_c;
    *(undefined2 *)(iVar8 + 0x12) = (int)((ulong)local_c >> 0x10);
    if (*(char *)(iVar6 + 3) != '\x02') {
      return local_1e;
    }
    if ((char)param_1 != -1) {
      return local_1e;
    }
LAB_0095_08b5:
    uVar4 = 0xfe1b;
  }
  return uVar4;
}


// ---- DETSEL_13_DEC_84_094a @ 0095:094a

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

uint __stdcall16far
DETSEL_13_DEC_84_094a(undefined2 param_1,char *param_2,undefined4 param_3,undefined4 param_4)

{
  char *pcVar1;
  char *pcVar2;
  uint uVar3;
  byte bVar5;
  char *pcVar4;
  int iVar6;
  int iVar7;
  int iVar8;
  char *pcVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  undefined2 uVar15;
  undefined2 unaff_SS;
  undefined2 local_1a;
  undefined4 local_18;
  undefined4 local_14;
  char *local_10;
  int iStack_e;
  undefined4 local_c;
  undefined4 local_8;
  char *pcVar9;
  int iVar14;
  
  uVar11 = (undefined2)((ulong)param_4 >> 0x10);
  iVar6 = (int)param_4;
  uVar3 = DECNFG_21_JUN_84_0239(&local_1a,unaff_SS,0x57,0xf,_caseD_d3,iVar6,uVar11);
  if ((int)uVar3 < 0) {
    return uVar3;
  }
  local_18 = *(undefined4 *)(iVar6 + 2);
  uVar12 = (undefined2)((ulong)local_18 >> 0x10);
  iVar7 = (int)local_18;
  local_14 = (undefined2 *)CONCAT22(uVar12,(undefined2 *)(iVar7 + 0x1c));
  iVar8 = (int)param_3;
  uVar13 = (undefined2)((ulong)param_3 >> 0x10);
  pcVar9 = (char *)param_2;
  iVar14 = (int)((ulong)param_2 >> 0x10);
  if (*(char *)(iVar7 + 0x29) == '\x01') {
    if (*(char *)(iVar8 + 3) != '\x02') {
      return 0xfdbd;
    }
    uVar3 = DEFNDT_03_APR_84_0653(pcVar9 + 4,iVar14,iVar6,uVar11);
    if ((int)uVar3 < 0) {
      return uVar3;
    }
    local_8 = *(undefined4 *)(pcVar9 + 0xc);
    local_c = *(undefined4 *)(pcVar9 + 0x10);
    uVar3 = (uint)((ulong)local_8 >> 0x10) | (uint)local_8;
    if (uVar3 == 0) {
      pcVar9[3] = -1;
      return 2;
    }
  }
  else {
    uVar3 = DEFI22_08_MAY_84_0267
                      (CONCAT11((char)((uint)&local_c >> 8),0xff),&local_c,unaff_SS,&local_8,
                       unaff_SS,0,0,*(undefined2 *)(iVar7 + 0x29),iVar7 + 0x24,uVar12,iVar6,uVar11);
    if ((int)uVar3 < 0) {
      return uVar3;
    }
  }
  uVar12 = (undefined2)((ulong)local_18 >> 0x10);
  uVar15 = (undefined2)((ulong)local_8 >> 0x10);
  pcVar4 = pcVar9;
  if (*(char *)((int)local_18 + 0x29) == '\0') {
    bVar5 = (byte)(uVar3 >> 8);
    DEFNDT_03_APR_84_0838
              (param_1,*(undefined2 *)(pcVar9 + 10),(int)local_18 + 0x24,uVar12,(uint)bVar5 << 8,
               CONCAT11(bVar5,0xff),*(undefined2 *)(iVar8 + 3),(int)local_8,uVar15,iVar6,uVar11);
  }
  else {
    DEFNDT_03_APR_84_07be
              (param_1,*(undefined2 *)(pcVar9 + 10),*(undefined2 *)(pcVar9 + 4),
               *(undefined2 *)(iVar8 + 3),0,0,(int)local_8,uVar15);
  }
  _local_10 = (char *)CONCAT22(iVar14,pcVar4);
  if (iVar14 != 0 || pcVar4 != (char *)0x0) {
    pcVar9[4] = pcVar4[4];
  }
  (pcVar9 + 0x14)[0] = '\0';
  (pcVar9 + 0x14)[1] = '\0';
  (pcVar9 + 0x16)[0] = '\0';
  (pcVar9 + 0x16)[1] = '\0';
  if ((*(char *)(iVar8 + 3) == '\a') || (*(char *)(iVar8 + 3) == '\x03')) {
    pcVar9[4] = '\0';
  }
  if (*param_2 == -1) {
    DEDR05_06_JAN_84_0002(0xff,iVar8,uVar13,0,0,iVar6,uVar11);
  }
  else {
    DEPRMP_09_MAY_84_043f(2,iVar6,uVar11);
  }
  if ((int)((ulong)*(undefined4 *)(pcVar9 + 0xc) >> 0x10) != 0 ||
      (int)*(undefined4 *)(pcVar9 + 0xc) != 0) {
    DEDR01_06_JAN_84_0002
              (0,(int)*(undefined4 *)(pcVar9 + 0xc),
               (int)((ulong)*(undefined4 *)(pcVar9 + 0xc) >> 0x10),iVar6,uVar11);
    DEFR13_24_APR_84_0002
              ((int)*(undefined4 *)(pcVar9 + 0xc),
               (int)((ulong)*(undefined4 *)(pcVar9 + 0xc) >> 0x10));
  }
  iVar7 = (int)((ulong)local_8 >> 0x10);
  if (iVar7 != 0 || (int)local_8 != 0) {
    *(int *)(pcVar9 + 0xc) = (int)local_8;
    *(int *)(pcVar9 + 0xe) = iVar7;
    *(int *)(pcVar9 + 0x10) = (int)local_c;
    *(int *)(pcVar9 + 0x12) = (int)((ulong)local_c >> 0x10);
  }
  iVar7 = (int)((ulong)_local_10 >> 0x10);
  pcVar4 = (char *)_local_10;
  if ((iVar7 != 0 || pcVar4 != (char *)0x0) && (pcVar9[1] == '\0')) {
    *(undefined2 *)(iVar8 + 10) = *local_14;
    *(undefined2 *)(iVar8 + 0xc) = ((undefined2 *)local_14)[1];
    *(undefined2 *)(iVar8 + 1) = *(undefined2 *)(pcVar4 + 1);
    uVar12 = DEOB04_12_JUL_83_0002(0x4000,pcVar4,iVar7);
    *(undefined2 *)(iVar8 + 7) = uVar12;
    uVar12 = (undefined2)((ulong)_local_10 >> 0x10);
    pcVar10 = (char *)_local_10;
    UTARI2_0002(0xe,pcVar10,uVar12);
    pcVar4 = pcVar10;
    UTARI2_0002(0xe,iVar8,uVar13);
    uVar15 = (undefined2)((ulong)_local_10 >> 0x10);
    for (iVar7 = *(int *)((char *)_local_10 + 1) + -0xe; iVar7 != 0; iVar7 = iVar7 + -1) {
      pcVar2 = pcVar10;
      pcVar10 = pcVar10 + 1;
      pcVar1 = pcVar4;
      pcVar4 = pcVar4 + 1;
      *pcVar2 = *pcVar1;
    }
    *(char *)(iVar8 + 0x11) = ((char *)_local_10)[0x11];
  }
  DEDR12_21_DEC_83_0002
            (0,(int)*(undefined4 *)(pcVar9 + 0xc),
             (int)((ulong)*(undefined4 *)(pcVar9 + 0xc) >> 0x10),iVar6,uVar11);
  DEDR01_06_JAN_84_0002
            (local_1a,(int)*(undefined4 *)(pcVar9 + 0xc),
             (int)((ulong)*(undefined4 *)(pcVar9 + 0xc) >> 0x10),iVar6,uVar11);
  if ((iStack_e == 0 && local_10 == (char *)0x0) && (*param_2 == '\0')) {
    DEPRMP_09_MAY_84_03e0(1,2,iVar6,uVar11);
  }
  else {
    DEDR06_13_DEC_83_0002(0xff,iVar8,uVar13,0,0,iVar6,uVar11);
    *param_2 = -1;
  }
  pcVar9[3] = -1;
  DEFNDT_03_APR_84_06ee(*(undefined2 *)(pcVar9 + 10),*(undefined2 *)(pcVar9 + 4),iVar6,uVar11);
  return 2;
}


// ---- DETSEL_13_DEC_84_0c81 @ 0095:0c81

undefined2 __stdcall16far
DETSEL_13_DEC_84_0c81
          (int param_1,undefined4 param_2,undefined1 *param_3,undefined1 *param_4,int *param_5,
          undefined4 param_6)

{
  undefined2 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  
  iVar4 = (int)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  iVar3 = iVar2;
  DECT01_14_JUL_83_0002(*(undefined2 *)(iVar2 + 0xe),(int)param_6,(int)((ulong)param_6 >> 0x10));
  if (iVar4 == 0 && iVar3 == 0) {
    uVar1 = 0xfe9c;
  }
  else {
    UTARI2_0002(0xc,iVar3,iVar4);
    param_1 = param_1 * 0x13;
    *param_5 = *(int *)(iVar2 + 10) + *(int *)(iVar3 + param_1);
    ((int *)param_5)[1] = *(int *)(iVar2 + 0xc) + *(int *)(iVar3 + param_1 + 2);
    *param_4 = *(undefined1 *)(iVar3 + param_1 + 4);
    *param_3 = *(undefined1 *)(iVar3 + param_1 + 0xe);
    uVar1 = 2;
  }
  return uVar1;
}


// ---- DETSEL_13_DEC_84_0d18 @ 0095:0d18

undefined2 __stdcall16far DETSEL_13_DEC_84_0d18(char param_1,undefined1 param_2)

{
  undefined2 uVar1;
  
  if (param_1 == '\x01') {
                    /* WARNING: Switch is manually overridden */
    switch(param_2) {
    case 0:
      uVar1 = 0x42a;
      break;
    case 1:
      uVar1 = 0x428;
      break;
    case 2:
      uVar1 = 0x42b;
      break;
    case 3:
      uVar1 = 0x429;
    }
  }
  else {
                    /* WARNING: Switch is manually overridden */
    switch(param_2) {
    case 0:
      uVar1 = 0x522;
      break;
    case 1:
      uVar1 = 0x520;
      break;
    case 2:
      uVar1 = 0x523;
      break;
    case 3:
      uVar1 = 0x521;
    }
  }
  return uVar1;
}


// ---- DETSEL_13_DEC_84_0d7a @ 0095:0d7a

uint __stdcall16far DETSEL_13_DEC_84_0d7a(int param_1,undefined4 param_2,undefined1 *param_3)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  bool bVar7;
  undefined4 local_12;
  undefined1 *local_e;
  undefined4 local_c;
  undefined4 local_8;
  
  bVar7 = param_2._2_2_ == 0 && (int)param_2 == 0;
  if (param_2._2_2_ != 0 || (int)param_2 != 0) {
    bVar7 = param_1 == -1;
  }
  if (!bVar7) {
    local_e = (undefined1 *)0x0;
    uVar4 = (undefined2)((ulong)param_3 >> 0x10);
    puVar2 = (undefined1 *)param_3;
    local_c = *(undefined1 **)(puVar2 + 0x38);
    uVar5 = (undefined2)((ulong)local_c >> 0x10);
    puVar1 = (undefined1 *)local_c;
    UTARI2_0002(*(undefined2 *)(puVar1 + 1),puVar1,uVar5);
    local_8 = (undefined1 *)CONCAT22(uVar5,puVar1);
    iVar3 = (int)param_2;
    UTARI2_0002(0x12,(int)param_2,param_2._2_2_);
    local_c._2_2_ = param_2._2_2_;
    puVar1 = (undefined1 *)local_8;
    uVar5 = (undefined2)((ulong)local_8 >> 0x10);
    local_c._0_2_ = iVar3;
    if (*(char *)((int)param_2 + 5) == '\x01') {
      uVar5 = DETSEL_13_DEC_84_0074
                        (puVar1 + 7,uVar5,puVar1 + 10,uVar5,&local_e,unaff_SS,param_1,(int)param_2,
                         param_2._2_2_);
      local_12 = CONCAT22(uVar5,(undefined2)local_12);
    }
    else {
      uVar5 = DETSEL_13_DEC_84_0c81
                        (param_1,iVar3,param_2._2_2_,&local_12,unaff_SS,(int)&local_12 + 1,unaff_SS,
                         puVar1 + 10,uVar5,puVar2,uVar4);
      local_12 = CONCAT22(uVar5,(undefined2)local_12);
      *(undefined2 *)((undefined1 *)local_8 + 7) = *(undefined2 *)((int)local_c + 7);
    }
    if (0x7fff < local_12._2_2_) {
      return local_12._2_2_;
    }
    uVar5 = (undefined2)((ulong)local_8 >> 0x10);
    puVar1 = (undefined1 *)local_8;
    *local_8 = 1;
    *(undefined2 *)(puVar1 + 1) = 0x18;
    puVar1[4] = 0;
    *(undefined2 *)(puVar1 + 5) = 0x200;
    puVar1[9] = 0;
    puVar1[0xe] = 0;
    *(undefined2 *)(puVar1 + 0xf) = 10;
    *(undefined2 *)(puVar1 + 0x12) = 1;
    *(undefined2 *)(puVar1 + 0x14) = 1;
    if (local_e == (undefined1 *)0x0) {
      puVar1[0x11] = 3;
      uVar5 = local_12._1_2_;
      local_e = (undefined1 *)DETSEL_13_DEC_84_0d18((undefined2)local_12,uVar5);
      uVar5 = (undefined2)((ulong)local_8 >> 0x10);
      puVar1 = (undefined1 *)local_8;
    }
    else {
      puVar1[0x11] = 4;
    }
    *(undefined1 **)(puVar1 + 0x16) = local_e;
    local_c._0_2_ = (int)((ulong)local_8 >> 0x10);
    local_e = (undefined1 *)local_8;
    local_12 = 0x20000095;
    uVar5 = DEOB04_12_JUL_83_0002();
    uVar6 = (undefined2)((ulong)local_8 >> 0x10);
    *(undefined2 *)((undefined1 *)local_8 + 7) = uVar5;
    local_c = (undefined1 *)CONCAT22(local_c._2_2_,uVar4);
    local_12 = 0;
    local_e = puVar2;
    DEDR06_13_DEC_83_0002(0,(undefined1 *)local_8,uVar6);
  }
  return 2;
}


// ---- DETSEL_13_DEC_84_0ed5 @ 0095:0ed5

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far DETSEL_13_DEC_84_0ed5(int param_1,undefined1 *param_2,undefined4 param_3)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  undefined2 uVar4;
  int iVar5;
  undefined1 *puVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  bool bVar9;
  
  bVar9 = param_2._2_2_ == 0 && (undefined1 *)param_2 == (undefined1 *)0x0;
  if (param_2._2_2_ != 0 || (undefined1 *)param_2 != (undefined1 *)0x0) {
    bVar9 = param_1 == -1;
  }
  if (!bVar9) {
    uVar7 = (undefined2)((ulong)param_3 >> 0x10);
    puVar2 = (undefined1 *)*(undefined4 *)((int)param_3 + 0x38);
    uVar8 = (undefined2)((ulong)puVar2 >> 0x10);
    puVar3 = (undefined1 *)puVar2;
    UTARI2_0002(*(undefined2 *)(puVar3 + 1),puVar3,uVar8);
    DEWR05_31_OCT_83_0002(param_1,(undefined1 *)param_2,param_2._2_2_);
    if (param_2._2_2_ == 0 && (undefined1 *)param_2 == (undefined1 *)0x0) {
      return 0xfeda;
    }
    puVar6 = puVar3;
    for (iVar5 = *(int *)((undefined1 *)param_2 + 1); iVar5 != 0; iVar5 = iVar5 + -1) {
      puVar1 = puVar6;
      puVar6 = puVar6 + 1;
      puVar2 = (undefined1 *)param_2;
      param_2._0_2_ = (undefined1 *)param_2 + 1;
      *puVar1 = *puVar2;
    }
    DEWR01_06_JUN_84_0002(puVar3,uVar8);
    *(undefined2 *)(puVar3 + 5) = 0x200;
    uVar4 = DEOB04_12_JUL_83_0002(0x2000,puVar3,uVar8);
    *(undefined2 *)(puVar3 + 7) = uVar4;
    DEDR06_13_DEC_83_0002(0,puVar3,uVar8,0,0,(int)param_3,uVar7);
  }
  return 2;
}


// ---- DETSEL_13_DEC_84_0f8c @ 0095:0f8c

uint __stdcall16far DETSEL_13_DEC_84_0f8c(char *param_1,undefined4 param_2,undefined4 param_3)

{
  char cVar1;
  uint uVar2;
  undefined2 uVar3;
  char *pcVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  
  uVar6 = (undefined2)((ulong)param_3 >> 0x10);
  uVar3 = (undefined2)param_3;
  uVar7 = (undefined2)((ulong)param_2 >> 0x10);
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  pcVar4 = (char *)param_1;
  uVar2 = DETSEL_13_DEC_84_0547(0xff,pcVar4,uVar8,(int)param_2,uVar7,uVar3,uVar6);
  if (uVar2 < 0x8000) {
    uVar9 = (undefined2)((ulong)*(undefined4 *)(pcVar4 + 0xc) >> 0x10);
    iVar5 = (int)*(undefined4 *)(pcVar4 + 0xc);
    cVar1 = *(char *)(iVar5 + 5);
    if (((cVar1 == '\x02') || (cVar1 == '\x05')) || (cVar1 == '\x01')) {
      uVar2 = DETSEL_13_DEC_84_0d7a(*(undefined2 *)(pcVar4 + 10),iVar5,uVar9,uVar3,uVar6);
    }
    else {
      uVar2 = DETSEL_13_DEC_84_0ed5(*(undefined2 *)(pcVar4 + 10),iVar5,uVar9,uVar3,uVar6);
    }
    if ((*(int *)(pcVar4 + 0x16) == 0 && *(int *)(pcVar4 + 0x14) == 0) && (*param_1 == '\0')) {
      DEPRMP_09_MAY_84_03e0(1,2,uVar3,uVar6);
    }
    else {
      DEDR06_13_DEC_83_0002(0xff,(int)param_2,uVar7,0,0,uVar3,uVar6);
      *param_1 = -1;
    }
    DEFNDT_03_APR_84_06ee(*(undefined2 *)(pcVar4 + 10),*(undefined2 *)(pcVar4 + 4),uVar3,uVar6);
  }
  return uVar2;
}


// ---- FUN_0095_106c @ 0095:106c

int FUN_0095_106c(undefined4 param_1,undefined4 param_2)

{
  int *piVar1;
  int *piVar2;
  undefined2 in_AX;
  int iVar3;
  byte bVar4;
  int iVar5;
  int iVar6;
  int *piVar7;
  int *piVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  bool bVar11;
  int local_c;
  int local_a;
  undefined2 uStack_8;
  int local_6;
  undefined2 uStack_4;
  
  uVar9 = (undefined2)((ulong)param_2 >> 0x10);
  iVar5 = (int)param_2;
  iVar3 = CONCAT11((char)((uint)in_AX >> 8),*(char *)(iVar5 + 4));
  uVar10 = (undefined2)((ulong)param_1 >> 0x10);
  iVar6 = (int)param_1;
  bVar11 = false;
  if (*(char *)(iVar5 + 4) == *(char *)(iVar6 + 4)) {
    UTARI2_0002(0xe,iVar5,uVar9);
    _local_6 = CONCAT22(uVar9,iVar5);
    UTARI2_0002(0xe,iVar6,uVar10);
    _local_a = CONCAT22(uVar10,iVar6);
    local_c = *(int *)(iVar5 + 4) * *(int *)(iVar5 + 6);
    iVar3 = *(int *)(iVar6 + 4) * *(int *)(iVar6 + 6) * 2;
    bVar11 = *(int *)(iVar5 + local_c * 2 + 8) == *(int *)(iVar6 + iVar3 + 8);
  }
  bVar4 = (byte)((uint)iVar3 >> 8);
  if (bVar11) {
    piVar7 = (int *)((int)_local_6 + 8);
    piVar8 = (int *)((int)_local_a + 8);
    bVar11 = true;
    do {
      iVar3 = local_c;
      local_c = iVar3;
      if (iVar3 == 0) goto LAB_0095_10fd;
      do {
        if (local_c == 0) break;
        local_c = local_c + -1;
        piVar2 = piVar8;
        piVar8 = piVar8 + 1;
        piVar1 = piVar7;
        piVar7 = piVar7 + 1;
        bVar11 = *piVar1 == *piVar2;
      } while (bVar11);
    } while (bVar11);
    iVar3 = iVar3 - local_c;
LAB_0095_10fd:
    if (iVar3 != 0) {
      return CONCAT11(bVar4,0xff);
    }
  }
  return (uint)bVar4 << 8;
}


// ---- FUN_0095_1111 @ 0095:1111

void FUN_0095_1111(undefined4 param_1,undefined4 param_2)

{
  char cVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  undefined4 *local_6;
  
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  DETB08_12_JUL_83_0002((int)param_2,uVar3);
  do {
    iVar2 = DETB07_12_JUL_83_0002(&local_6,unaff_SS,(int)param_2,uVar3);
    if (iVar2 != 2) {
      return;
    }
    uVar4 = (undefined2)((ulong)local_6 >> 0x10);
  } while ((*(int *)((int)(undefined4 *)local_6 + 6) != 0 ||
            *(int *)((undefined4 *)local_6 + 1) != 0) ||
          (cVar1 = FUN_0095_106c((int)param_1,(int)((ulong)param_1 >> 0x10),(int)*local_6,
                                 (int)((ulong)*local_6 >> 0x10)), cVar1 != -1));
  return;
}


// ---- FUN_0095_1166 @ 0095:1166

uint FUN_0095_1166(undefined1 *param_1,int *param_2,undefined4 param_3,undefined4 param_4)

{
  uint uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  int local_10;
  undefined4 local_e;
  int *local_a;
  int local_6;
  int iStack_4;
  
  *param_1 = 0;
  *param_2 = 0;
  iVar4 = (int)((ulong)param_3 >> 0x10);
  iVar2 = (int)param_3;
  iVar3 = iVar2;
  DEFI07_31_OCT_83_0002(0xff,0xff,0,0,iVar2,iVar4);
  local_10 = 0;
  local_6 = iVar3;
  iStack_4 = iVar4;
  do {
    if (iStack_4 == 0 && local_6 == 0) {
      return 2;
    }
    if (*(char *)(local_6 + 3) == '\x02') {
      iVar5 = (int)((ulong)param_4 >> 0x10);
      iVar3 = (int)param_4;
      uVar1 = DETB11_12_JUL_83_0002(&local_10,unaff_SS,&local_a,unaff_SS,iVar3,iVar5);
      if (0x7fff < uVar1) {
        return uVar1;
      }
      local_10 = local_10 + 1;
      *local_a = local_6;
      ((int *)local_a)[1] = iStack_4;
      FUN_0095_1111(local_6,iStack_4,iVar3,iVar5);
      local_e = CONCAT22(iVar5,iVar3);
      uVar6 = (undefined2)((ulong)local_a >> 0x10);
      ((int *)local_a)[2] = iVar3;
      ((int *)local_a)[3] = iVar5;
    }
    else {
      local_e = 0;
    }
    iVar3 = iStack_4;
    iVar5 = (int)((ulong)local_e >> 0x10);
    if (iVar5 == 0 && (int)local_e == 0) {
      iVar5 = *(int *)(local_6 + 1);
      *param_2 = *param_2 + iVar5;
    }
    else {
      iVar5 = *(int *)((int)local_e + 1);
      *param_2 = *param_2 + iVar5;
      *param_1 = 0xff;
    }
    uVar6 = CONCAT11((char)((uint)iVar5 >> 8),0xff);
    DEFI07_31_OCT_83_0002(uVar6,uVar6,local_6,iStack_4,iVar2,iVar4);
    iStack_4 = iVar3;
  } while( true );
}


// ---- FUN_0095_125c @ 0095:125c

void FUN_0095_125c(undefined4 param_1,undefined1 *param_2,undefined1 *param_3)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  int iVar3;
  int iVar4;
  undefined1 *puVar5;
  undefined4 *puVar6;
  undefined1 *puVar7;
  undefined1 *puVar8;
  undefined1 *puVar9;
  undefined1 *puVar10;
  undefined2 uVar11;
  int iVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  undefined2 uVar15;
  undefined2 uVar16;
  undefined2 unaff_SS;
  undefined1 *local_10;
  undefined4 *local_6;
  
  uVar11 = (undefined2)((ulong)param_2 >> 0x10);
  local_10 = (undefined1 *)param_2;
  uVar13 = *(undefined2 *)(local_10 + 6);
  iVar12 = (int)((ulong)param_3 >> 0x10);
  puVar8 = (undefined1 *)param_3;
  puVar5 = puVar8;
  puVar7 = local_10;
  for (iVar3 = 0x12; iVar3 != 0; iVar3 = iVar3 + -1) {
    puVar2 = puVar7;
    puVar7 = puVar7 + 1;
    puVar1 = puVar5;
    puVar5 = puVar5 + 1;
    *puVar2 = *puVar1;
  }
  *(undefined2 *)(local_10 + 6) = uVar13;
  UTARI2_0002(*(undefined2 *)(local_10 + 1),local_10,uVar11);
  puVar5 = puVar8;
  puVar7 = (undefined1 *)0x0;
  iVar3 = 0;
  while (DEFI07_31_OCT_83_0002(0xff,0xff,puVar7,iVar3,puVar8,iVar12),
        iVar12 != 0 || puVar5 != (undefined1 *)0x0) {
    puVar7 = puVar5;
    iVar3 = iVar12;
    if (puVar5[3] != '\x02') {
      puVar9 = puVar5;
      puVar10 = local_10;
      for (iVar4 = *(int *)(puVar5 + 1); iVar4 != 0; iVar4 = iVar4 + -1) {
        puVar2 = puVar10;
        puVar10 = puVar10 + 1;
        puVar1 = puVar9;
        puVar9 = puVar9 + 1;
        *puVar2 = *puVar1;
      }
      UTARI2_0002(*(undefined2 *)(local_10 + 1),local_10,uVar11);
    }
  }
  uVar13 = (undefined2)((ulong)param_1 >> 0x10);
  DETB08_12_JUL_83_0002((int)param_1,uVar13);
  while (iVar3 = DETB07_12_JUL_83_0002(&local_6,unaff_SS,(int)param_1,uVar13), iVar3 == 2) {
    uVar14 = (undefined2)((ulong)*local_6 >> 0x10);
    puVar5 = (undefined1 *)(undefined1 *)*local_6;
    uVar15 = (undefined2)((ulong)local_6 >> 0x10);
    puVar6 = (undefined4 *)local_6;
    if (*(int *)((int)puVar6 + 6) == 0 && *(int *)(puVar6 + 1) == 0) {
      puVar7 = local_10;
      for (iVar3 = *(int *)(puVar5 + 1); iVar3 != 0; iVar3 = iVar3 + -1) {
        puVar2 = puVar7;
        puVar7 = puVar7 + 1;
        puVar1 = puVar5;
        puVar5 = puVar5 + 1;
        *puVar2 = *puVar1;
      }
      uVar14 = *(undefined2 *)(local_10 + 1);
    }
    else {
      uVar16 = (undefined2)((ulong)puVar6[1] >> 0x10);
      puVar8 = (undefined1 *)(undefined1 *)puVar6[1];
      puVar7 = local_10;
      for (iVar3 = 0xe; iVar3 != 0; iVar3 = iVar3 + -1) {
        puVar2 = puVar7;
        puVar7 = puVar7 + 1;
        puVar1 = puVar5;
        puVar5 = puVar5 + 1;
        *puVar2 = *puVar1;
      }
      puVar5 = puVar8;
      UTARI2_0002(0xe,puVar8,uVar16);
      puVar7 = local_10;
      UTARI2_0002(0xe,local_10,uVar11);
      for (iVar3 = *(int *)(puVar5 + 6) * *(int *)(puVar5 + 4) * 2 + 10; iVar3 != 0;
          iVar3 = iVar3 + -1) {
        puVar2 = puVar7;
        puVar7 = puVar7 + 1;
        puVar1 = puVar5;
        puVar5 = puVar5 + 1;
        *puVar2 = *puVar1;
      }
      uVar14 = *(undefined2 *)(puVar8 + 1);
      *(undefined2 *)(local_10 + 1) = uVar14;
    }
    UTARI2_0002(uVar14,local_10,uVar11);
  }
  return;
}


// ---- FUN_0095_13e9 @ 0095:13e9

int FUN_0095_13e9(undefined4 param_1,undefined4 *param_2,undefined4 *param_3,undefined4 param_4)

{
  undefined2 uVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  char local_13;
  uint local_12;
  undefined4 local_10;
  undefined2 local_c;
  undefined1 local_a [4];
  undefined1 local_6 [4];
  
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  local_12 = FUN_0095_1166(&local_13,unaff_SS,&local_c,unaff_SS,(int)*param_2,
                           (int)((ulong)*param_2 >> 0x10),(int)param_1,uVar2);
  uVar1 = (undefined2)param_4;
  uVar3 = (undefined2)((ulong)param_4 >> 0x10);
  if (-1 < (int)local_12) {
    if (local_13 != -1) {
      return 2;
    }
    local_10 = *param_2;
    local_12 = DEFR04_16_APR_84_06cf
                         (*(undefined2 *)((int)local_10 + 3),local_6,unaff_SS,local_a,unaff_SS,
                          local_c,uVar1,uVar3);
  }
  if (-1 < (int)local_12) {
    FUN_0095_125c((int)param_1,uVar2,local_6._0_2_,local_6._2_2_,(int)*param_2,
                  (int)((ulong)*param_2 >> 0x10));
    local_12 = DEFR05_27_MAR_84_00cb
                         ((int)*param_2,(int)((ulong)*param_2 >> 0x10),(int)*param_3,
                          (int)((ulong)*param_3 >> 0x10),uVar1,uVar3);
    if (0x7fff < local_12) {
      DEHK07_31_OCT_83_0002(local_12,uVar1,uVar3);
    }
    *(int *)param_3 = local_a._0_2_;
    *(undefined2 *)((int)(undefined4 *)param_3 + 2) = local_a._2_2_;
    *(int *)param_2 = local_6._0_2_;
    *(undefined2 *)((int)(undefined4 *)param_2 + 2) = local_6._2_2_;
    return 2;
  }
  return local_12;
}


// ---- FUN_0095_14b5 @ 0095:14b5

int FUN_0095_14b5(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  undefined1 *puVar1;
  int iVar2;
  int iVar3;
  undefined1 *puVar4;
  undefined2 unaff_SS;
  undefined1 local_16 [20];
  
  puVar4 = local_16;
  for (iVar3 = 0x14; iVar3 != 0; iVar3 = iVar3 + -1) {
    puVar1 = puVar4;
    puVar4 = puVar4 + 1;
    *puVar1 = 0;
  }
  iVar3 = DETB02_12_JUL_83_0002(0x1fff,0x10,0x10,4,8,local_16,unaff_SS);
  if (-1 < iVar3) {
    iVar3 = FUN_0095_13e9(local_16,unaff_SS,(int)param_1,(int)((ulong)param_1 >> 0x10),(int)param_2,
                          (int)((ulong)param_2 >> 0x10),(int)param_3,(int)((ulong)param_3 >> 0x10));
    iVar2 = DETB03_12_JUL_83_0002(local_16,unaff_SS);
    if (-1 < iVar3) {
      iVar3 = iVar2;
    }
  }
  return iVar3;
}


