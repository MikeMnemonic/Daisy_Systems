// ---- FUN_001b_0002 @ 001b:0002

int FUN_001b_0002(uint *param_1,uint param_2,char *param_3)

{
  char *pcVar1;
  char *pcVar2;
  uint uVar3;
  uint uVar4;
  uint uVar5;
  char *pcVar6;
  char *pcVar7;
  undefined2 uVar8;
  undefined2 unaff_DS;
  bool bVar9;
  char *local_c;
  int iVar10;
  uint local_6;
  uint local_4;
  
  bVar9 = &stack0x0000 == (undefined1 *)0xc;
  uVar8 = (undefined2)((ulong)param_3 >> 0x10);
  uVar3 = param_2;
  pcVar6 = (char *)param_3;
  do {
    local_4 = uVar3;
    uVar3 = local_4;
    if (local_4 == 0) goto LAB_001b_001b;
    do {
      if (uVar3 == 0) break;
      uVar3 = uVar3 - 1;
      pcVar1 = pcVar6;
      pcVar6 = pcVar6 + 1;
      bVar9 = *pcVar1 == '\0';
    } while (!bVar9);
  } while (!bVar9);
  local_4 = local_4 - uVar3;
LAB_001b_001b:
  local_4 = local_4 - 1;
  if (local_4 == 0xffff) {
    local_4 = param_2;
  }
  if (0x14 < local_4) {
    local_4 = 0x14;
  }
  iVar10 = -0x10e;
  local_c = (char *)0x180;
  *param_1 = 0;
  do {
    uVar3 = *param_1;
    bVar9 = uVar3 == 0xc;
    uVar4 = local_4;
    pcVar6 = local_c;
    pcVar7 = (char *)param_3;
    if (0xb < uVar3) {
      if (iVar10 == 2) {
        *param_1 = local_6;
      }
      else {
        *param_1 = 0xffff;
      }
      return iVar10;
    }
    do {
      uVar5 = uVar4;
      uVar4 = uVar5;
      if (uVar5 == 0) goto LAB_001b_006f;
      do {
        if (uVar4 == 0) break;
        uVar4 = uVar4 - 1;
        pcVar2 = pcVar7;
        pcVar7 = pcVar7 + 1;
        pcVar1 = pcVar6;
        pcVar6 = pcVar6 + 1;
        bVar9 = *pcVar1 == *pcVar2;
      } while (bVar9);
    } while (bVar9);
    uVar5 = uVar5 - uVar4;
LAB_001b_006f:
    if (uVar5 == 0) {
      if (iVar10 != -0x10e) {
        *param_1 = local_6;
        return -0x209;
      }
      iVar10 = 2;
      local_6 = uVar3;
    }
    UTARI2_0002(0x14,local_c,unaff_DS);
    *param_1 = *param_1 + 1;
  } while( true );
}


// ---- FUN_001b_00d2 @ 001b:00d2

undefined2 FUN_001b_00d2(int param_1,uint param_2,char *param_3,undefined4 param_4)

{
  char *pcVar1;
  undefined2 *puVar2;
  int iVar3;
  uint uVar4;
  undefined2 *puVar5;
  char *pcVar6;
  char *pcVar7;
  char *pcVar8;
  char *pcVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 unaff_SS;
  bool bVar12;
  undefined1 local_1c [4];
  uint local_18;
  undefined4 local_12;
  undefined1 local_e [4];
  undefined2 *local_a;
  undefined2 uStack_8;
  undefined4 *local_6;
  
  bVar12 = &stack0x0000 == (undefined1 *)0x1e;
  uVar10 = (undefined2)((ulong)param_4 >> 0x10);
  local_6 = (undefined4 *)*(undefined4 *)((int)param_4 + 0xe0);
  puVar2 = (undefined2 *)*(undefined4 *)((int)param_4 + 0xdc);
  uStack_8 = (undefined2)((ulong)puVar2 >> 0x10);
  local_a = (undefined2 *)puVar2;
  uVar10 = (undefined2)((ulong)param_3 >> 0x10);
  pcVar7 = (char *)param_3;
  uVar4 = param_2;
  pcVar8 = pcVar7;
  do {
    local_18 = uVar4;
    uVar4 = local_18;
    if (local_18 == 0) goto LAB_001b_0107;
    do {
      if (uVar4 == 0) break;
      uVar4 = uVar4 - 1;
      pcVar1 = pcVar8;
      pcVar8 = pcVar8 + 1;
      bVar12 = *pcVar1 == '\0';
    } while (!bVar12);
  } while (!bVar12);
  local_18 = local_18 - uVar4;
LAB_001b_0107:
  local_18 = local_18 - 1;
  if (local_18 == 0xffff) {
    local_18 = param_2;
  }
  if (0x14 < local_18) {
    local_18 = 0x14;
  }
  local_a[6] = 0xffff;
  uVar4 = SYML_007e(local_e,unaff_SS,local_18,local_18,pcVar7,uVar10,local_a,uStack_8);
  if (uVar4 < 0x8000) {
    iVar3 = SYML_007e(local_1c,unaff_SS,local_18,local_18,pcVar7,uVar10,local_a,uStack_8);
    uVar11 = uStack_8;
    if (iVar3 < 2) {
      puVar5 = local_a;
      UTARI2_0002(local_a[2],local_e._0_2_,local_e._2_2_);
      local_12 = (undefined2 *)CONCAT22(uVar11,puVar5);
      uVar11 = (undefined2)((ulong)*local_6 >> 0x10);
      pcVar6 = (char *)(char *)*local_6;
      UTARI2_0002(param_1 * 0x16,pcVar6,uVar11);
      pcVar8 = pcVar6;
      for (iVar3 = 0x14; pcVar9 = pcVar6, iVar3 != 0; iVar3 = iVar3 + -1) {
        pcVar1 = pcVar8;
        pcVar8 = pcVar8 + 1;
        *pcVar1 = ' ';
      }
      for (; local_18 != 0; local_18 = local_18 - 1) {
        pcVar1 = pcVar7;
        pcVar7 = pcVar7 + 1;
        *pcVar9 = *pcVar1;
        pcVar9 = pcVar9 + 1;
      }
      *(undefined2 *)(pcVar6 + 0x14) = *local_12;
      uVar10 = 2;
    }
    else {
      uVar10 = 0xfdf6;
    }
  }
  else {
    uVar10 = 0xfe0e;
  }
  return uVar10;
}


// ---- FUN_001b_01d9 @ 001b:01d9

undefined2 FUN_001b_01d9(byte param_1,uint *param_2,uint param_3,char *param_4)

{
  char *pcVar1;
  char *pcVar2;
  undefined2 uVar3;
  uint uVar4;
  uint uVar5;
  char *pcVar6;
  char *pcVar7;
  char *pcVar8;
  undefined2 uVar9;
  undefined2 unaff_DS;
  bool bVar10;
  int local_16;
  char *local_14;
  int local_10;
  int local_e;
  uint local_c;
  uint local_8;
  char *local_6;
  
  bVar10 = &stack0x0000 == (undefined1 *)0x16;
  if ((param_1 & 1) == 0) {
    local_6 = (char *)0x0;
    local_e = 7;
    local_14 = (char *)0xa8;
    local_16 = 9;
  }
  else {
    local_6 = (char *)0xa8;
    local_e = 9;
    local_14 = (char *)0x0;
    local_16 = 7;
  }
  uVar9 = (undefined2)((ulong)param_4 >> 0x10);
  pcVar7 = (char *)param_4;
  uVar4 = param_3;
  pcVar6 = pcVar7;
  do {
    local_8 = uVar4;
    uVar4 = local_8;
    if (local_8 == 0) goto LAB_001b_0233;
    do {
      if (uVar4 == 0) break;
      uVar4 = uVar4 - 1;
      pcVar1 = pcVar6;
      pcVar6 = pcVar6 + 1;
      bVar10 = *pcVar1 == '\0';
    } while (!bVar10);
  } while (!bVar10);
  local_8 = local_8 - uVar4;
LAB_001b_0233:
  local_8 = local_8 - 1;
  if (local_8 == 0xffff) {
    local_8 = param_3;
  }
  if (9 < local_8) {
    local_8 = 9;
  }
  local_10 = -0x10e;
  *param_2 = 0;
  do {
    bVar10 = local_e - 1U == *param_2;
    uVar4 = local_8;
    pcVar6 = local_6;
    pcVar8 = pcVar7;
    if (local_e - 1U < *param_2) break;
    do {
      uVar5 = uVar4;
      uVar4 = uVar5;
      if (uVar5 == 0) goto LAB_001b_0281;
      do {
        if (uVar4 == 0) break;
        uVar4 = uVar4 - 1;
        pcVar2 = pcVar8;
        pcVar8 = pcVar8 + 1;
        pcVar1 = pcVar6;
        pcVar6 = pcVar6 + 1;
        bVar10 = *pcVar1 == *pcVar2;
      } while (bVar10);
    } while (bVar10);
    uVar5 = uVar5 - uVar4;
LAB_001b_0281:
    if (uVar5 == 0) {
      if (local_10 != -0x10e) {
        return 0xfdf7;
      }
      local_c = *param_2;
      local_10 = 2;
    }
    UTARI2_0002(0x18,local_6,unaff_DS);
    *param_2 = *param_2 + 1;
  } while (*param_2 != 0);
  uVar3 = 2;
  if (local_10 == 2) {
    *param_2 = local_c;
  }
  else {
    *param_2 = 0;
    do {
      bVar10 = local_16 - 1U == *param_2;
      uVar4 = local_8;
      pcVar6 = local_14;
      pcVar8 = pcVar7;
      if (local_16 - 1U < *param_2) break;
      do {
        uVar5 = uVar4;
        uVar4 = uVar5;
        if (uVar5 == 0) goto LAB_001b_0301;
        do {
          if (uVar4 == 0) break;
          uVar4 = uVar4 - 1;
          pcVar2 = pcVar8;
          pcVar8 = pcVar8 + 1;
          pcVar1 = pcVar6;
          pcVar6 = pcVar6 + 1;
          bVar10 = *pcVar1 == *pcVar2;
        } while (bVar10);
      } while (bVar10);
      uVar5 = uVar5 - uVar4;
LAB_001b_0301:
      if (uVar5 == 0) {
        return 0xfe26;
      }
      UTARI2_0002(0x18,local_14,unaff_DS);
      *param_2 = *param_2 + 1;
    } while (*param_2 != 0);
    uVar3 = 0xfe0f;
  }
  return uVar3;
}


// ---- FUN_001b_0333 @ 001b:0333

undefined2 FUN_001b_0333(undefined2 param_1,int param_2,uint param_3,int *param_4,char *param_5)

{
  int *piVar1;
  char *pcVar2;
  int iVar3;
  uint uVar4;
  int iVar5;
  char *pcVar6;
  int *piVar7;
  int *piVar8;
  char *pcVar9;
  char *pcVar10;
  int *piVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  undefined2 unaff_SS;
  undefined1 uVar14;
  bool bVar15;
  uint local_e;
  int local_c;
  char *local_6;
  undefined2 uStack_4;
  
  uVar14 = &stack0x0000 == (undefined1 *)0x12;
  uVar12 = (undefined2)((ulong)param_5 >> 0x10);
  pcVar6 = (char *)param_5;
  (pcVar6 + 0xc)[0] = -1;
  (pcVar6 + 0xc)[1] = -1;
  uVar13 = (undefined2)((ulong)param_4 >> 0x10);
  piVar7 = (int *)param_4;
  piVar8 = piVar7;
  UTARI2_0002(param_3,piVar7,uVar13);
  uVar4 = param_3;
  piVar11 = piVar7;
  do {
    local_e = uVar4;
    uVar4 = local_e;
    if (local_e == 0) goto LAB_001b_0368;
    do {
      if (uVar4 == 0) break;
      uVar4 = uVar4 - 1;
      piVar1 = piVar11;
      piVar11 = (int *)((int)piVar11 + 1);
      uVar14 = (char)*piVar1 == '\0';
    } while (!(bool)uVar14);
  } while (!(bool)uVar14);
  local_e = local_e - uVar4;
LAB_001b_0368:
  local_e = local_e - 1;
  if (local_e == 0xffff) {
    local_e = param_3;
  }
  if (9 < local_e) {
    local_e = 9;
  }
  iVar3 = SYML_0090(&local_6,unaff_SS,local_e,local_e,piVar7,uVar13,pcVar6,uVar12);
  bVar15 = false;
  iVar5 = param_2;
  piVar11 = piVar8;
  if (iVar3 == -0x102) {
    pcVar9 = pcVar6;
    UTARI2_0002(*(int *)(pcVar6 + 8) * 0xd,(int)*(undefined4 *)param_5,
                (int)((ulong)*(undefined4 *)param_5 >> 0x10));
    _local_6 = (char *)CONCAT22(uVar12,pcVar9);
    piVar1 = (int *)(pcVar6 + 8);
    *piVar1 = *piVar1 + 1;
    bVar15 = *piVar1 == 0;
    pcVar6 = pcVar9;
    for (iVar5 = 9; pcVar10 = pcVar9, iVar5 != 0; iVar5 = iVar5 + -1) {
      pcVar2 = pcVar6;
      pcVar6 = pcVar6 + 1;
      *pcVar2 = ' ';
    }
    for (; local_e != 0; local_e = local_e - 1) {
      piVar1 = piVar7;
      piVar7 = (int *)((int)piVar7 + 1);
      *pcVar10 = (char)*piVar1;
      pcVar10 = pcVar10 + 1;
    }
    *(undefined2 *)(pcVar9 + 0xb) = param_1;
    (pcVar9 + 9)[0] = '\0';
    (pcVar9 + 9)[1] = '\0';
    iVar5 = param_2;
  }
  do {
    iVar3 = iVar5;
    iVar5 = iVar3;
    if (iVar3 == 0) goto LAB_001b_040b;
    do {
      if (iVar5 == 0) break;
      iVar5 = iVar5 + -1;
      piVar1 = piVar11;
      piVar11 = (int *)((int)piVar11 + 1);
      bVar15 = (char)*piVar1 == '\0';
    } while (!bVar15);
  } while (!bVar15);
  iVar3 = iVar3 - iVar5;
LAB_001b_040b:
  iVar3 = iVar3 + -1;
  bVar15 = iVar3 == -1;
  iVar5 = param_2;
  piVar7 = piVar8;
  if (!bVar15) {
    iVar5 = iVar3;
    param_2 = iVar3;
  }
  do {
    local_c = iVar5;
    iVar5 = local_c;
    if (local_c == 0) goto LAB_001b_042a;
    do {
      if (iVar5 == 0) break;
      iVar5 = iVar5 + -1;
      piVar1 = piVar7;
      piVar7 = (int *)((int)piVar7 + 1);
      bVar15 = (char)*piVar1 == ' ';
    } while (bVar15);
  } while (bVar15);
  local_c = local_c - iVar5;
LAB_001b_042a:
  local_c = local_c + -1;
  if (local_c == -1) {
    local_c = 0;
  }
  if (param_2 - local_c == 1) {
    UTARI2_0002(local_c,piVar8,uVar13);
    uVar4 = *piVar8 - 0x30;
    if ((uVar4 != 0) && ((byte)uVar4 < 4)) {
      uVar12 = (undefined2)((ulong)_local_6 >> 0x10);
      if ((byte)uVar4 == 1) {
        pcVar2 = (char *)_local_6 + 9;
        pcVar2[0] = '\0';
        pcVar2[1] = '\0';
      }
      else {
        *(uint *)((char *)_local_6 + 9) = uVar4 & 0xff;
      }
      return 2;
    }
  }
  return 0xfe04;
}


// ---- FUN_001b_0490 @ 001b:0490

uint FUN_001b_0490(undefined4 param_1)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined4 uVar5;
  uint uVar6;
  int iVar7;
  int *piVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined4 local_48;
  int local_44;
  uint local_42;
  uint local_40;
  undefined1 *local_3e;
  undefined1 local_3a [26];
  undefined1 local_20;
  undefined1 local_1f;
  undefined2 local_1e;
  int *local_1c;
  undefined2 local_1a;
  undefined4 local_16;
  int *local_12;
  int local_e;
  undefined2 uStack_c;
  undefined4 *local_a;
  int *local_6;
  undefined2 uStack_4;
  
  uVar9 = (undefined2)((ulong)param_1 >> 0x10);
  uVar5 = *(undefined4 *)((int)param_1 + 2);
  uStack_c = (undefined2)((ulong)uVar5 >> 0x10);
  local_e = (int)uVar5;
  uVar6 = SYSL_0087(0,0x40,0,&local_12,unaff_SS);
  if (uVar6 < 0x8000) {
    _local_3e = (undefined1 *)CONCAT22(unaff_SS,local_3a);
    uVar6 = SYSL_0009(*(undefined2 *)(local_e + 0x4a),0xf,0x73,0,&local_3e,unaff_SS);
    if (uVar6 < 0x8000) {
      local_20 = 1;
      local_1e = 0x10;
      local_1f = 0;
      local_1a = (undefined2)((ulong)local_12 >> 0x10);
      local_1c = (int *)local_12;
      local_16 = local_12;
      local_a = (undefined4 *)*(undefined4 *)((int)param_1 + 0xe0);
      uVar9 = (undefined2)((ulong)local_a >> 0x10);
      uVar10 = (undefined2)((ulong)*local_a >> 0x10);
      piVar8 = (int *)(int *)*local_a;
      iVar1 = *(int *)((int)(undefined4 *)local_a + 6);
      iVar2 = *(int *)((undefined4 *)local_a + 1);
      local_6 = piVar8;
      uStack_4 = uVar10;
      UTARI2_0002(iVar1 + iVar2,piVar8,uVar10);
      uVar9 = uStack_4;
      iVar3 = *piVar8;
      piVar8 = local_6;
      UTARI2_0002(iVar1 * 5 + iVar2,local_6,uStack_4);
      iVar4 = *piVar8;
      if (iVar3 == iVar4) {
        uVar6 = 0xfdf8;
      }
      else {
        for (local_40 = 0; local_40 < 3; local_40 = local_40 + 1) {
          local_44 = *(int *)(local_40 * 2 + 0x270);
          local_42 = 0;
          do {
            uVar9 = uStack_4;
            if (3 < local_42) break;
            piVar8 = local_6;
            UTARI2_0002(iVar2,local_6,uStack_4);
            uVar10 = uStack_4;
            local_48 = (int *)CONCAT22(uVar9,piVar8);
            if ((local_42 != 1) && ((*piVar8 == iVar3 || (*piVar8 == iVar4)))) {
              return 0xfe0d;
            }
            iVar7 = iVar3;
            if (local_42 != 1) {
              iVar7 = *local_48;
            }
            ((int *)local_16)[1] = iVar7;
            *local_16 = local_44;
            local_44 = local_44 + 8;
            UTARI2_0002(iVar1,local_6,uStack_4);
            uVar9 = (undefined2)((ulong)local_16 >> 0x10);
            piVar8 = (int *)local_16;
            uStack_4 = uVar10;
            UTARI2_0002(4,piVar8,uVar9);
            local_16 = (int *)CONCAT22(uVar9,piVar8);
            local_42 = local_42 + 1;
          } while (local_42 != 0);
        }
        local_44 = 0;
        local_42 = 0;
        do {
          if (3 < local_42) break;
          piVar8 = (int *)local_16;
          uVar9 = (undefined2)((ulong)local_16 >> 0x10);
          if (local_42 == 1) {
            piVar8[1] = iVar4;
          }
          else {
            piVar8[1] = 0;
          }
          *local_16 = local_44;
          UTARI2_0002(4,piVar8,uVar9);
          local_16 = (int *)CONCAT22(uVar9,piVar8);
          local_44 = local_44 + 8;
          local_42 = local_42 + 1;
        } while (local_42 != 0);
        uVar6 = SYSL_0012((undefined1 *)_local_3e,(int)((ulong)_local_3e >> 0x10),
                          *(undefined2 *)*(undefined4 *)0x37e);
        if (uVar6 < 0x8000) {
          uVar6 = SYSL_0090((int *)local_12,(int)((ulong)local_12 >> 0x10));
          if (0x7fff < uVar6) {
            uVar6 = 0xfeca;
          }
        }
        else {
          uVar6 = 0xfeb6;
        }
      }
    }
    else {
      uVar6 = 0xfeb7;
    }
  }
  else {
    uVar6 = 0xfeee;
  }
  return uVar6;
}


// ---- FUN_001b_06be @ 001b:06be

void FUN_001b_06be(uint param_1,uint *param_2)

{
  *param_2 = ((param_1 << 1 | param_1) & 5) << 0xd | *param_2 & 0x5fff;
  return;
}


// ---- FUN_001b_06f0 @ 001b:06f0

int FUN_001b_06f0(byte param_1,undefined4 *param_2,undefined4 param_3)

{
  undefined2 uVar1;
  undefined2 uVar2;
  undefined1 extraout_AH;
  int iVar3;
  undefined1 extraout_AH_00;
  undefined2 uVar4;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  uint local_10;
  undefined1 local_e [2];
  int local_c;
  undefined2 uStack_a;
  int local_8;
  undefined2 uStack_6;
  int local_4;
  
  local_4 = *(int *)((undefined4 *)param_2 + 2);
  if (local_4 != 0) {
    local_8 = (int)*param_2;
    if ((param_1 & 1) == 0) {
      uVar2 = 0;
    }
    else {
      uVar2 = 0xa8;
    }
    local_10 = 0;
    uStack_6 = (int)((ulong)*param_2 >> 0x10);
    do {
      uVar1 = uStack_6;
      if (local_4 - 1U < local_10) {
        return 2;
      }
      iVar3 = local_8;
      UTARI2_0002(*(int *)(local_8 + 0xb) * 0x18 + 9,uVar2,unaff_DS);
      _local_c = CONCAT22(uVar1,iVar3);
      uVar4 = (undefined2)((ulong)param_3 >> 0x10);
      iVar3 = DECNFG_21_JUN_84_0239
                        (local_e,unaff_SS,CONCAT11(extraout_AH,0x57),iVar3,uVar1,(int)param_3,uVar4)
      ;
      if (iVar3 < 0) {
        return iVar3;
      }
      FUN_001b_06be(*(undefined2 *)(local_8 + 9),local_e,unaff_SS);
      iVar3 = DECNFG_21_JUN_84_00ea
                        (local_e,unaff_SS,CONCAT11(extraout_AH_00,0x57),(int)_local_c,
                         (int)((ulong)_local_c >> 0x10),(int)param_3,uVar4);
      uVar1 = uStack_6;
      if (iVar3 < 0) {
        return iVar3;
      }
      UTARI2_0002(0xd,local_8,uStack_6);
      local_10 = local_10 + 1;
      uStack_6 = uVar1;
    } while (local_10 != 0);
  }
  return 2;
}


// ---- DECOLR_03_AUG_83_07cb @ 001b:07cb

undefined2 __stdcall16far DECOLR_03_AUG_83_07cb(undefined1 *param_1)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  uint uVar3;
  undefined2 uVar4;
  int iVar5;
  undefined1 *puVar6;
  undefined1 *puVar7;
  undefined2 *puVar8;
  undefined1 *puVar9;
  undefined1 *puVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined2 unaff_SS;
  undefined2 *local_c;
  undefined1 *local_8;
  undefined2 local_6;
  
  uVar4 = DAT_001b_0000;
  uVar3 = SYSL_0087(0,0x116,0,&local_c,unaff_SS);
  if (uVar3 < 0x8000) {
    uVar11 = (undefined2)((ulong)local_c >> 0x10);
    uVar12 = (undefined2)((ulong)param_1 >> 0x10);
    puVar6 = (undefined1 *)param_1;
    *(undefined2 **)(puVar6 + 0xe0) = (undefined2 *)local_c;
    *(undefined2 *)(puVar6 + 0xe2) = uVar11;
    puVar7 = puVar6;
    UTARI2_0002(0xe,(undefined2 *)local_c,uVar11);
    uVar11 = (undefined2)((ulong)local_c >> 0x10);
    puVar8 = (undefined2 *)local_c;
    *local_c = puVar7;
    puVar8[1] = uVar12;
    puVar8[2] = 0x14;
    puVar8[3] = 0x16;
    puVar8[4] = 0xc;
    puVar8[5] = 0xc;
    puVar8[6] = 0xffff;
    puVar9 = (undefined1 *)0x276;
    puVar10 = puVar7;
    for (iVar5 = 0x108; iVar5 != 0; iVar5 = iVar5 + -1) {
      puVar2 = puVar10;
      puVar10 = puVar10 + 1;
      puVar1 = puVar9;
      puVar9 = puVar9 + 1;
      *puVar2 = *puVar1;
    }
    local_8 = puVar7;
    local_6 = uVar12;
    uVar4 = FUN_001b_0490(puVar6,uVar12);
  }
  else {
    uVar4 = 0xfeee;
  }
  return uVar4;
}


// ---- DECOLR_03_AUG_83_0862 @ 001b:0862

uint __stdcall16far DECOLR_03_AUG_83_0862(undefined4 *param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  char *pcVar3;
  byte *pbVar4;
  undefined4 *puVar5;
  undefined1 *puVar6;
  int iVar7;
  uint uVar8;
  int iVar9;
  uint uVar10;
  int iVar11;
  undefined4 *puVar12;
  char *pcVar13;
  undefined2 *puVar14;
  undefined1 *puVar15;
  undefined2 *puVar16;
  undefined1 *puVar17;
  undefined2 uVar18;
  undefined2 uVar19;
  undefined2 uVar20;
  undefined2 unaff_SS;
  bool bVar21;
  char local_2f;
  int local_2e;
  undefined1 local_22 [4];
  undefined2 local_1e;
  int local_1c;
  uint local_1a;
  undefined2 *local_18;
  undefined2 local_16;
  undefined4 local_14;
  int local_10;
  int local_e;
  int local_c;
  uint local_a;
  char *local_8;
  undefined2 uStack_6;
  
  uVar18 = (undefined2)((ulong)param_2 >> 0x10);
  iVar11 = (int)param_2;
  pbVar4 = (byte *)*(undefined4 *)(iVar11 + 2);
  uVar19 = (undefined2)((ulong)param_1 >> 0x10);
  puVar12 = (undefined4 *)param_1;
  local_c = *(int *)(puVar12 + 2);
  local_14 = (undefined2 *)0x0;
  uStack_6 = (undefined2)((ulong)*param_1 >> 0x10);
  local_8 = (char *)(char *)*param_1;
  local_a = *(uint *)(puVar12 + 1);
  local_e = *(int *)((int)puVar12 + 6);
  local_1c = local_e - local_a;
  local_2f = '\0';
  puVar5 = (undefined4 *)*(undefined4 *)(iVar11 + 0xe0);
  uVar19 = (undefined2)((ulong)puVar5 >> 0x10);
  iVar9 = *(int *)((int)(undefined4 *)puVar5 + 6) * *(int *)((undefined4 *)puVar5 + 2);
  local_1a = SYSL_0087(0,iVar9,0,local_22,unaff_SS);
  if (local_1a < 0x8000) {
    puVar6 = (undefined1 *)*puVar5;
    puVar15 = (undefined1 *)puVar6;
    puVar17 = local_22._0_2_;
    for (iVar7 = iVar9; iVar7 != 0; iVar7 = iVar7 + -1) {
      puVar2 = puVar17;
      puVar17 = puVar17 + 1;
      puVar1 = puVar15;
      puVar15 = puVar15 + 1;
      *puVar2 = *puVar1;
    }
    for (; local_c != 0; local_c = local_c + -1) {
      local_1a = FUN_001b_0002(&local_10,unaff_SS,local_a,local_8,uStack_6);
      uVar19 = uStack_6;
      if (local_1a == 2) {
        pcVar13 = local_8;
        iVar7 = iVar11;
        uVar20 = uVar18;
        UTARI2_0002(local_a,local_8,uStack_6);
        local_1a = FUN_001b_00d2(local_10,local_1c,pcVar13,uVar19,iVar7,uVar20);
        if (local_1a == 2) {
          local_2f = -1;
        }
      }
      else {
        bVar21 = local_1a == 0xfef2;
        if ((!bVar21) &&
           (((uVar8 = local_a, pcVar13 = local_8, (*pbVar4 & 1) != 0 ||
             (bVar21 = local_10 == 4, !bVar21)) || (bVar21 = local_a == 4, 4 < local_a)))) {
          do {
            uVar10 = uVar8;
            uVar8 = uVar10;
            if (uVar10 == 0) goto LAB_001b_097f;
            do {
              if (uVar8 == 0) break;
              uVar8 = uVar8 - 1;
              pcVar3 = pcVar13;
              pcVar13 = pcVar13 + 1;
              bVar21 = *pcVar3 == '\0';
            } while (!bVar21);
          } while (!bVar21);
          uVar10 = uVar10 - uVar8;
LAB_001b_097f:
          if (4 < uVar10 - 1) goto LAB_001b_0a57;
        }
        local_1a = FUN_001b_01d9(*(undefined2 *)pbVar4,&local_1e,unaff_SS,local_a,local_8,uStack_6);
        if (local_1a == 2) {
          if (local_14._2_2_ == 0 && (undefined2 *)local_14 == (undefined2 *)0x0) {
            if ((*pbVar4 & 1) == 0) {
              local_2e = 7;
            }
            else {
              local_2e = 9;
            }
            local_1a = SYSL_0087(0,local_2e * 0xd + 0xe,0,&local_14,unaff_SS);
            if (0x7fff < local_1a) goto LAB_001b_09ea;
            uVar19 = (undefined2)((ulong)local_14 >> 0x10);
            puVar14 = (undefined2 *)local_14;
            UTARI2_0002(0xe,puVar14,uVar19);
            uVar20 = (undefined2)((ulong)local_14 >> 0x10);
            puVar16 = (undefined2 *)local_14;
            *local_14 = puVar14;
            puVar16[1] = uVar19;
            puVar16[2] = 9;
            puVar16[3] = 0xd;
            puVar16[4] = 0;
            puVar16[5] = local_2e;
            puVar16[6] = 0xffff;
            *(undefined2 *)(iVar11 + 0xe4) = puVar16;
            *(undefined2 *)(iVar11 + 0xe6) = uVar20;
            local_18 = puVar14;
            local_16 = uVar19;
          }
          else {
            local_1a = 2;
          }
          local_1a = FUN_001b_0333(local_1e,local_1c,local_a,local_8,uStack_6,(undefined2 *)local_14
                                   ,(int)((ulong)local_14 >> 0x10));
        }
      }
LAB_001b_0a57:
      if ((0x7fff < local_1a) && (local_1a != 0xfe26)) {
        DEHK07_31_OCT_83_0002(local_1a,iVar11,uVar18);
      }
      uVar19 = uStack_6;
      UTARI2_0002(local_e,local_8,uStack_6);
      uStack_6 = uVar19;
    }
    if (local_2f == -1) {
      local_1a = FUN_001b_0490(iVar11,uVar18);
      if ((local_1a == 0xfe0d) || (local_1a == 0xfdf8)) {
        puVar6 = (undefined1 *)*puVar5;
        puVar17 = (undefined1 *)puVar6;
        puVar15 = local_22._0_2_;
        for (; iVar9 != 0; iVar9 = iVar9 + -1) {
          puVar2 = puVar17;
          puVar17 = puVar17 + 1;
          puVar1 = puVar15;
          puVar15 = puVar15 + 1;
          *puVar2 = *puVar1;
        }
        DEHK07_31_OCT_83_0002(local_1a,iVar11,uVar18);
      }
      else if (0x7fff < local_1a) {
        return local_1a;
      }
    }
    local_1a = SYSL_0090(local_22._0_2_,local_22._2_2_);
    if (local_1a < 0x8000) {
      iVar9 = (int)((ulong)local_14 >> 0x10);
      if ((iVar9 == 0 && (undefined2 *)local_14 == (undefined2 *)0x0) ||
         (local_1a = FUN_001b_06f0(*(undefined2 *)pbVar4,(undefined2 *)local_14,iVar9,iVar11,uVar18)
         , -1 < (int)local_1a)) {
        local_1a = 2;
      }
    }
  }
  else {
LAB_001b_09ea:
    local_1a = 0xfeee;
  }
  return local_1a;
}


// ---- DECOLR_03_AUG_83_0b14 @ 001b:0b14

int __stdcall16far DECOLR_03_AUG_83_0b14(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 unaff_SS;
  undefined1 local_164 [15];
  char local_155;
  
  iVar1 = SYSL_013b(0x160,local_164,unaff_SS);
  if (-1 < iVar1) {
    uVar2 = (undefined2)((ulong)param_1 >> 0x10);
    if (local_155 == '\x01') {
      *(undefined1 *)((int)param_1 + 0xe8) = 0xff;
    }
    else {
      *(undefined1 *)((int)param_1 + 0xe8) = 0;
    }
    iVar1 = 2;
  }
  return iVar1;
}


