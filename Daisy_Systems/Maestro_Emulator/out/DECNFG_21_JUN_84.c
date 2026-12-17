// ---- DECNFG_21_JUN_84_0002 @ 0019:0002

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far DECNFG_21_JUN_84_0002(undefined2 *param_1,undefined4 param_2)

{
  char *pcVar1;
  undefined4 uVar2;
  int iVar3;
  undefined2 uVar4;
  int iVar5;
  int iVar6;
  char *pcVar7;
  undefined2 uVar8;
  undefined2 unaff_SS;
  bool bVar9;
  undefined4 local_1c;
  undefined1 local_18 [6];
  undefined2 local_12;
  undefined2 local_10;
  undefined2 local_e;
  undefined2 local_c;
  undefined2 local_a;
  undefined2 local_8;
  undefined2 local_6;
  
  uVar4 = _UNK_0019_0000;
  local_12 = 0;
  local_10 = _UNK_0019_0000;
  local_e = 0xf;
  local_c = 0x16;
  local_a = 0x61;
  local_8 = 0x61;
  local_6 = 0xffff;
  iVar3 = SYML_0099(local_18,unaff_SS,(int)param_2,(int)((ulong)param_2 >> 0x10),&local_12,unaff_SS)
  ;
  if (iVar3 == 2) {
    uVar8 = SUB42(local_18._0_4_,2);
    iVar6 = (int)local_18._0_4_;
    local_1c = (undefined4 *)CONCAT22(uVar8,(undefined4 *)(iVar6 + 0x12));
    pcVar7 = (char *)0x856;
    bVar9 = true;
    iVar3 = 5;
    do {
      iVar5 = iVar3;
      iVar3 = iVar5;
      if (iVar5 == 0) goto LAB_0019_0077;
      do {
        if (iVar3 == 0) break;
        iVar3 = iVar3 + -1;
        pcVar1 = pcVar7;
        pcVar7 = pcVar7 + 1;
        bVar9 = *(char *)(iVar6 + 0x11) == *pcVar1;
      } while (!bVar9);
    } while (!bVar9);
    iVar5 = iVar5 - iVar3;
LAB_0019_0077:
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
                    /* WARNING: Switch is manually overridden */
    switch(iVar5) {
    case 1:
      *(undefined1 *)param_1 = *(undefined1 *)local_1c;
      break;
    case 2:
      *param_1 = *(undefined2 *)local_1c;
      break;
    case 3:
      *param_1 = *(undefined2 *)local_1c;
      break;
    case 4:
      uVar8 = *(undefined2 *)(iVar6 + 0x14);
      *param_1 = *(undefined2 *)local_1c;
      ((undefined2 *)param_1)[1] = uVar8;
      break;
    case 5:
      uVar2 = *local_1c;
      *param_1 = (int)uVar2;
      ((undefined2 *)param_1)[1] = (int)((ulong)uVar2 >> 0x10);
    }
    uVar4 = 2;
  }
  else {
    uVar4 = 0xfe77;
  }
  return uVar4;
}


// ---- DECNFG_21_JUN_84_00ea @ 0019:00ea

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far
DECNFG_21_JUN_84_00ea(undefined4 *param_1,char param_2,undefined4 param_3,undefined4 param_4)

{
  char *pcVar1;
  undefined4 uVar2;
  int iVar3;
  undefined2 uVar4;
  int iVar5;
  char *pcVar6;
  undefined2 uVar7;
  int iVar8;
  undefined2 unaff_SS;
  bool bVar9;
  uint local_18;
  undefined4 local_16;
  undefined4 local_12;
  undefined1 local_e [4];
  int local_a;
  int local_8;
  int iStack_6;
  
  uVar4 = _UNK_0019_0000;
  uVar2 = *(undefined4 *)((int)param_4 + 0xc4);
  iStack_6 = (int)((ulong)uVar2 >> 0x10);
  local_8 = (int)uVar2;
  if (iStack_6 == 0 && local_8 == 0) {
    return 0xfd96;
  }
  iVar3 = SYML_0099(local_e,unaff_SS,(int)param_3,(int)((ulong)param_3 >> 0x10),local_8,iStack_6);
  if (iVar3 == 2) {
    if (*(char *)(local_e._0_2_ + 0xf) == '\x04') {
      local_16 = (undefined4 *)CONCAT22(local_e._2_2_,(undefined4 *)(local_e._0_2_ + 0x12));
      iVar3 = SYML_0099(local_e,unaff_SS,(int)*local_16,(int)((ulong)*local_16 >> 0x10),local_8,
                        iStack_6);
      if ((iVar3 != 2) || (*(char *)(local_e._0_2_ + 0xf) == '\x04')) goto LAB_0019_0167;
    }
    local_18 = 2;
    uVar7 = local_e._2_2_;
    iVar3 = local_e._0_2_;
    if (*(char *)(iVar3 + 0x11) == param_2) {
      local_12 = (undefined4 *)CONCAT22(uVar7,(undefined4 *)(iVar3 + 0x12));
      pcVar6 = (char *)0x85b;
      bVar9 = true;
      iVar5 = 5;
      do {
        local_a = iVar5;
        iVar5 = local_a;
        if (local_a == 0) goto LAB_0019_019a;
        do {
          if (iVar5 == 0) break;
          iVar5 = iVar5 + -1;
          pcVar1 = pcVar6;
          pcVar6 = pcVar6 + 1;
          bVar9 = param_2 == *pcVar1;
        } while (!bVar9);
      } while (!bVar9);
      local_a = local_a - iVar5;
LAB_0019_019a:
      local_a = local_a + -1;
      if (local_a != -1) {
                    /* WARNING: Switch is manually overridden */
        switch(local_a) {
        case 0:
          *(undefined1 *)local_12 = *(undefined1 *)param_1;
          break;
        case 1:
          *(undefined2 *)local_12 = *(undefined2 *)param_1;
          break;
        case 2:
          *(undefined2 *)local_12 = *(undefined2 *)param_1;
          break;
        case 3:
          uVar4 = *(undefined2 *)((int)(undefined4 *)param_1 + 2);
          *(undefined2 *)local_12 = *(undefined2 *)param_1;
          *(undefined2 *)(iVar3 + 0x14) = uVar4;
          break;
        case 4:
          iVar8 = (int)((ulong)*local_12 >> 0x10);
          iVar5 = (int)*local_12;
          if (iVar8 != 0 || iVar5 != 0) {
            local_18 = SYSL_0090(iVar5,iVar8);
          }
          if (0x7fff < local_18) {
            return 0xfeca;
          }
          uVar2 = *param_1;
          *(int *)local_12 = (int)uVar2;
          *(undefined2 *)(iVar3 + 0x14) = (int)((ulong)uVar2 >> 0x10);
        }
        return 2;
      }
    }
    uVar4 = 0xfe76;
  }
  else {
LAB_0019_0167:
    uVar4 = 0xfe77;
  }
  return uVar4;
}


// ---- DECNFG_21_JUN_84_0239 @ 0019:0239

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far
DECNFG_21_JUN_84_0239(undefined2 *param_1,char param_2,undefined4 param_3,undefined4 param_4)

{
  char *pcVar1;
  undefined4 uVar2;
  undefined2 uVar3;
  int iVar4;
  int iVar5;
  char *pcVar6;
  int iVar7;
  undefined2 uVar8;
  undefined2 unaff_SS;
  bool bVar9;
  undefined4 local_12;
  undefined1 local_e [6];
  undefined4 local_8;
  
  uVar3 = _UNK_0019_0000;
  local_8 = *(undefined4 *)((int)param_4 + 0xc4);
  iVar7 = (int)((ulong)local_8 >> 0x10);
  if (iVar7 == 0 && (int)local_8 == 0) {
    uVar3 = 0xfd96;
  }
  else {
    iVar7 = SYML_0099(local_e,unaff_SS,(int)param_3,(int)((ulong)param_3 >> 0x10),(int)local_8,iVar7
                     );
    if (iVar7 == 2) {
      uVar8 = SUB42(local_e._0_4_,2);
      iVar7 = (int)local_e._0_4_;
      if (*(char *)(iVar7 + 0x11) == param_2) {
        local_12 = (undefined4 *)CONCAT22(uVar8,(undefined4 *)(iVar7 + 0x12));
        pcVar6 = (char *)0x860;
        bVar9 = true;
        iVar4 = 5;
        do {
          iVar5 = iVar4;
          iVar4 = iVar5;
          if (iVar5 == 0) goto LAB_0019_02ad;
          do {
            if (iVar4 == 0) break;
            iVar4 = iVar4 + -1;
            pcVar1 = pcVar6;
            pcVar6 = pcVar6 + 1;
            bVar9 = param_2 == *pcVar1;
          } while (!bVar9);
        } while (!bVar9);
        iVar5 = iVar5 - iVar4;
LAB_0019_02ad:
        if (iVar5 + -1 != -1) {
          uVar3 = (undefined2)((ulong)param_1 >> 0x10);
                    /* WARNING: Switch is manually overridden */
          switch(iVar5 + -1) {
          case 0:
            *(undefined1 *)param_1 = *(undefined1 *)local_12;
            break;
          case 1:
            *param_1 = *(undefined2 *)local_12;
            break;
          case 2:
            *param_1 = *(undefined2 *)local_12;
            break;
          case 3:
            uVar8 = *(undefined2 *)(iVar7 + 0x14);
            *param_1 = *(undefined2 *)local_12;
            ((undefined2 *)param_1)[1] = uVar8;
            break;
          case 4:
            uVar2 = *local_12;
            *param_1 = (int)uVar2;
            ((undefined2 *)param_1)[1] = (int)((ulong)uVar2 >> 0x10);
          }
          return 2;
        }
      }
      uVar3 = 0xfe76;
    }
    else {
      uVar3 = 0xfe77;
    }
  }
  return uVar3;
}


// ---- FUN_0019_032b @ 0019:032b

void FUN_0019_032b(int param_1,int param_2,byte param_3,undefined2 param_4,undefined1 param_5,
                  undefined1 *param_6)

{
  int iVar1;
  undefined2 uVar2;
  undefined1 *puVar3;
  undefined2 uVar4;
  uint local_a;
  
  uVar4 = (undefined2)((ulong)param_6 >> 0x10);
  puVar3 = (undefined1 *)param_6;
  iVar1 = param_2 * param_1;
  local_a = 0;
  do {
    if (iVar1 - 1U < local_a) break;
    *(undefined2 *)(puVar3 + local_a * 2 + 0x16) = param_4;
    local_a = local_a + 1;
  } while (local_a != 0);
  *param_6 = 1;
  *(uint *)(puVar3 + 1) = (iVar1 + 0x18) - (uint)param_3;
  puVar3[3] = 1;
  puVar3[4] = 0;
  *(undefined2 *)(puVar3 + 5) = 0x3ff;
  uVar2 = DEOB04_12_JUL_83_0002(0x6000,puVar3,uVar4);
  *(undefined2 *)(puVar3 + 7) = uVar2;
  puVar3[9] = 0;
  *(undefined2 *)(puVar3 + 10) = 0;
  *(undefined2 *)(puVar3 + 0xc) = 0;
  puVar3[0xe] = 0;
  *(uint *)(puVar3 + 0xf) = (iVar1 + 10) - (uint)param_3;
  puVar3[0x11] = param_5;
  *(int *)(puVar3 + 0x12) = param_2;
  *(int *)(puVar3 + 0x14) = param_1;
  return;
}


// ---- FUN_0019_03e3 @ 0019:03e3

uint FUN_0019_03e3(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
                  undefined2 param_5,undefined4 param_6,undefined4 param_7,undefined4 param_8)

{
  uint uVar1;
  undefined1 extraout_AH;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined2 local_a;
  undefined1 local_8 [6];
  
  uVar3 = (undefined2)((ulong)param_8 >> 0x10);
  uVar2 = (undefined2)param_8;
  uVar1 = DECNFG_21_JUN_84_0239
                    (&local_a,unaff_SS,0x57,(int)param_7,(int)((ulong)param_7 >> 0x10),uVar2,uVar3);
  if (-1 < (int)uVar1) {
    uVar1 = SYSL_0087(0,local_a,0,local_8,unaff_SS);
    if (uVar1 < 0x8000) {
      uVar1 = DECNFG_21_JUN_84_0239
                        ((int)local_8._0_4_ + 7,SUB42(local_8._0_4_,2),0x857,0x865,unaff_DS,uVar2,
                         uVar3);
      if (-1 < (int)uVar1) {
        FUN_0019_032b(param_1,param_2,param_3,param_4,param_5,(int)local_8._0_4_,
                      SUB42(local_8._0_4_,2));
        uVar1 = DECNFG_21_JUN_84_00ea
                          (local_8,unaff_SS,CONCAT11(extraout_AH,0x50),(int)param_6,
                           (int)((ulong)param_6 >> 0x10),uVar2,uVar3);
        if (0x7fff < uVar1) {
          SYSL_0090((int)local_8._0_4_,SUB42(local_8._0_4_,2));
        }
      }
    }
    else {
      uVar1 = 0xfeee;
    }
  }
  return uVar1;
}


// ---- DECNFG_21_JUN_84_0499 @ 0019:0499

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int __stdcall16far DECNFG_21_JUN_84_0499(undefined1 *param_1)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined2 uVar3;
  uint uVar4;
  int iVar5;
  undefined1 *puVar6;
  undefined2 *puVar7;
  undefined1 *puVar8;
  undefined1 *puVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 unaff_SS;
  bool bVar12;
  bool bVar13;
  bool bVar14;
  undefined1 local_14 [8];
  undefined1 local_c [4];
  undefined2 *local_8;
  
  uVar3 = _UNK_0019_0000;
  uVar4 = SYSL_0087(0,0x864,0,&local_8,unaff_SS);
  if (uVar4 < 0x8000) {
    uVar10 = (undefined2)((ulong)local_8 >> 0x10);
    uVar11 = (undefined2)((ulong)param_1 >> 0x10);
    puVar6 = (undefined1 *)param_1;
    *(undefined2 **)(puVar6 + 0xc4) = (undefined2 *)local_8;
    *(undefined2 *)(puVar6 + 0xc6) = uVar10;
    puVar9 = puVar6;
    UTARI2_0002(0xe,(undefined2 *)local_8,uVar10);
    uVar10 = (undefined2)((ulong)local_8 >> 0x10);
    puVar7 = (undefined2 *)local_8;
    *local_8 = puVar9;
    puVar7[1] = uVar11;
    puVar7[2] = 0xf;
    puVar7[3] = 0x16;
    puVar7[4] = 0x61;
    puVar7[5] = 0x61;
    puVar7[6] = 0xffff;
    puVar8 = (undefined1 *)0x0;
    for (iVar5 = 0x856; iVar5 != 0; iVar5 = iVar5 + -1) {
      puVar2 = puVar9;
      puVar9 = puVar9 + 1;
      puVar1 = puVar8;
      puVar8 = puVar8 + 1;
      *puVar2 = *puVar1;
    }
    iVar5 = FUN_0019_03e3(1,1,2,0x4d,0x801,0x883,uVar3,0x874,uVar3,puVar6,uVar11);
    bVar14 = SBORROW2(iVar5,-1);
    bVar13 = iVar5 + 1 < 0;
    bVar12 = iVar5 == -1;
LAB_0019_0542:
    if (!bVar12 && bVar14 == bVar13) {
      iVar5 = FUN_0019_03e3(1,1,2,0x50,0x801,0x8a1,uVar3,0x892,uVar3,puVar6,uVar11);
      while( true ) {
        bVar14 = SBORROW2(iVar5,-1);
        bVar13 = iVar5 + 1 < 0;
        bVar12 = iVar5 == -1;
        if (iVar5 < 0) break;
        iVar5 = FUN_0019_03e3(3,1,2,0x36,0x804,0x8bf,uVar3,0x8b0,uVar3,puVar6,uVar11);
        while( true ) {
          bVar14 = SBORROW2(iVar5,-1);
          bVar13 = iVar5 + 1 < 0;
          bVar12 = iVar5 == -1;
          if (iVar5 < 0) goto LAB_0019_0542;
          iVar5 = FUN_0019_03e3(3,1,2,0x33,0x804,0x8dd,uVar3,0x8ce,uVar3,puVar6,uVar11);
          if (iVar5 < 0) break;
          iVar5 = FUN_0019_03e3(1,3,2,0x3c,0x804,0x8fb,uVar3,0x8ec,uVar3,puVar6,uVar11);
          if (-1 < iVar5) {
            iVar5 = FUN_0019_03e3(1,3,2,0x39,0x904,0x919,uVar3,0x90a,uVar3,puVar6,uVar11);
            if (iVar5 < 0) {
              return iVar5;
            }
            iVar5 = SYSL_0087(0,0xf,0,local_14,unaff_SS);
            if (iVar5 < 0) {
              return iVar5;
            }
            puVar8 = (undefined1 *)0x928;
            puVar9 = (undefined1 *)local_14._0_4_;
            for (iVar5 = 0xf; iVar5 != 0; iVar5 = iVar5 + -1) {
              puVar2 = puVar9;
              puVar9 = puVar9 + 1;
              puVar1 = puVar8;
              puVar8 = puVar8 + 1;
              *puVar2 = *puVar1;
            }
            iVar5 = SYML_0099(local_c,unaff_SS,0x937,uVar3,(undefined2 *)local_8,
                              (int)((ulong)local_8 >> 0x10));
            if (iVar5 < 0) {
              return iVar5;
            }
            *(undefined2 *)(local_c._0_2_ + 0x12) = (undefined1 *)local_14._0_4_;
            *(undefined2 *)(local_c._0_2_ + 0x14) = SUB42(local_14._0_4_,2);
            return 2;
          }
        }
      }
      goto LAB_0019_0542;
    }
  }
  else {
    iVar5 = -0x112;
  }
  return iVar5;
}


// ---- DECNFG_21_JUN_84_0688 @ 0019:0688

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int __stdcall16far DECNFG_21_JUN_84_0688(undefined4 param_1)

{
  undefined2 uVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  bool bVar5;
  undefined2 local_8;
  undefined2 local_6;
  
  uVar1 = _UNK_0019_0000;
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  if (*(int *)(iVar3 + 0xc6) != 0 || *(int *)(iVar3 + 0xc4) != 0) {
    local_8 = 0;
    local_6 = 0;
    iVar2 = DECNFG_21_JUN_84_00ea(&local_8,unaff_SS,0x950,0x946,_UNK_0019_0000,iVar3,uVar4);
    bVar5 = iVar2 == 2;
    do {
      do {
        if (!bVar5) goto LAB_0019_072b;
        iVar2 = DECNFG_21_JUN_84_00ea(&local_8,unaff_SS,0x950,0x955,uVar1,iVar3,uVar4);
        bVar5 = iVar2 == 2;
      } while (!bVar5);
      iVar2 = DECNFG_21_JUN_84_00ea(&local_8,unaff_SS,0x950,0x964,uVar1,iVar3,uVar4);
      bVar5 = iVar2 == 2;
    } while (!bVar5);
    iVar2 = DECNFG_21_JUN_84_00ea(&local_8,unaff_SS,0x950,0x973,uVar1,iVar3,uVar4);
    bVar5 = iVar2 == 2;
LAB_0019_072b:
    if (!bVar5) {
      return iVar2;
    }
    iVar2 = DECNFG_21_JUN_84_00ea(&local_8,unaff_SS,0x950,0x982,uVar1,iVar3,uVar4);
    if (iVar2 != 2) {
      return iVar2;
    }
    iVar2 = DECNFG_21_JUN_84_00ea(&local_8,unaff_SS,0x950,0x991,uVar1,iVar3,uVar4);
    if (iVar2 != 2) {
      return iVar2;
    }
    iVar2 = SYSL_0090((int)*(undefined4 *)(iVar3 + 0xc4),
                      (int)((ulong)*(undefined4 *)(iVar3 + 0xc4) >> 0x10));
    if (iVar2 != 2) {
      return -0x136;
    }
    *(undefined2 *)(iVar3 + 0xc4) = 0;
    *(undefined2 *)(iVar3 + 0xc6) = 0;
  }
  return 2;
}


// ---- FUN_0019_07a3 @ 0019:07a3

undefined2 FUN_0019_07a3(int *param_1,undefined4 *param_2,undefined4 param_3,undefined4 param_4)

{
  char *pcVar1;
  undefined4 uVar2;
  int iVar3;
  undefined2 uVar4;
  int iVar5;
  char *pcVar6;
  int iVar7;
  int iVar8;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  bool bVar9;
  uint local_16;
  undefined4 local_14;
  undefined4 local_10;
  undefined1 local_c [4];
  int local_8;
  int local_6;
  int iStack_4;
  
  uVar2 = *(undefined4 *)((int)param_4 + 0xc4);
  iStack_4 = (int)((ulong)uVar2 >> 0x10);
  local_6 = (int)uVar2;
  if (iStack_4 == 0 && local_6 == 0) {
    return 0xfd96;
  }
  iVar3 = SYML_0099(local_c,unaff_SS,(int)param_3,(int)((ulong)param_3 >> 0x10),local_6,iStack_4);
  if (iVar3 == 2) {
    local_16 = 2;
    bVar9 = false;
    if (*(char *)(local_c._0_2_ + 0xf) == '\x04') {
      local_14 = (undefined4 *)CONCAT22(local_c._2_2_,(undefined4 *)(local_c._0_2_ + 0x12));
      local_16 = SYML_0099(local_c,unaff_SS,(int)*local_14,(int)((ulong)*local_14 >> 0x10),local_6,
                           iStack_4);
      bVar9 = local_16 == 2;
      if (!bVar9) goto LAB_0019_0810;
    }
    iVar7 = local_c._2_2_;
    iVar5 = local_c._0_2_;
    *param_1 = iVar5;
    ((int *)param_1)[1] = iVar7;
    local_10 = (undefined4 *)CONCAT22(iVar7,(undefined4 *)(iVar5 + 0x12));
    pcVar6 = (char *)0x9a0;
    iVar3 = 5;
    do {
      local_8 = iVar3;
      iVar3 = local_8;
      if (local_8 == 0) goto LAB_0019_084a;
      do {
        if (iVar3 == 0) break;
        iVar3 = iVar3 + -1;
        pcVar1 = pcVar6;
        pcVar6 = pcVar6 + 1;
        bVar9 = *(char *)(iVar5 + 0x11) == *pcVar1;
      } while (!bVar9);
    } while (!bVar9);
    local_8 = local_8 - iVar3;
LAB_0019_084a:
    local_8 = local_8 + -1;
    if (local_8 == -1) {
      uVar4 = 0xfe76;
    }
    else {
                    /* WARNING: Switch is manually overridden */
      switch(local_8) {
      case 0:
        *(undefined1 *)local_10 = *(undefined1 *)param_2;
        break;
      case 1:
        *(undefined2 *)local_10 = *(undefined2 *)param_2;
        break;
      case 2:
        *(undefined2 *)local_10 = *(undefined2 *)param_2;
        break;
      case 3:
        uVar4 = *(undefined2 *)((int)(undefined4 *)param_2 + 2);
        *(undefined2 *)local_10 = *(undefined2 *)param_2;
        *(undefined2 *)(iVar5 + 0x14) = uVar4;
        break;
      case 4:
        iVar8 = (int)((ulong)*local_10 >> 0x10);
        iVar3 = (int)*local_10;
        if (iVar8 != 0 || iVar3 != 0) {
          local_16 = SYSL_0090(iVar3,iVar8);
        }
        if (0x7fff < local_16) {
          return 0xfeca;
        }
        uVar2 = *param_2;
        *(int *)local_10 = (int)uVar2;
        *(undefined2 *)(iVar5 + 0x14) = (int)((ulong)uVar2 >> 0x10);
      }
      uVar4 = 2;
    }
  }
  else {
LAB_0019_0810:
    uVar4 = 0xfe77;
  }
  return uVar4;
}


// ---- DECNFG_21_JUN_84_08e8 @ 0019:08e8

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far DECNFG_21_JUN_84_08e8(undefined4 *param_1,undefined4 param_2)

{
  char *pcVar1;
  char *pcVar2;
  undefined2 uVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  undefined4 *puVar7;
  char *pcVar8;
  char *pcVar9;
  char *pcVar10;
  undefined2 uVar11;
  undefined2 unaff_SS;
  bool bVar12;
  char local_16;
  char local_15;
  undefined1 local_12 [4];
  uint local_e;
  undefined4 *local_c;
  int iStack_a;
  undefined4 *local_8;
  int iStack_6;
  
  uVar3 = _UNK_0019_0000;
  if (param_1._2_2_ == 0 && (undefined4 *)param_1 == (undefined4 *)0x0) {
    uVar3 = 0xfd96;
  }
  else {
    local_15 = '\0';
    local_16 = '\0';
    iStack_6 = (int)((ulong)*param_1 >> 0x10);
    local_8 = (undefined4 *)(undefined4 *)*param_1;
    uVar6 = (undefined2)param_2;
    uVar11 = (undefined2)((ulong)param_2 >> 0x10);
    if (*(int *)((undefined4 *)param_1 + 2) != 0) {
      local_e = 0;
      do {
        if (*(int *)((undefined4 *)param_1 + 2) - 1U < local_e) break;
        puVar7 = (undefined4 *)param_1;
        UTARI2_0002(*(undefined2 *)((undefined4 *)param_1 + 1),local_8,iStack_6);
        _local_c = (undefined4 *)CONCAT22(param_1._2_2_,puVar7);
        iVar4 = FUN_0019_07a3(local_12,unaff_SS,puVar7,param_1._2_2_,local_8,iStack_6,uVar6,uVar11);
        if (iVar4 == 2) {
          pcVar8 = (char *)0x9a5;
          pcVar9 = local_12._0_2_;
          bVar12 = true;
          iVar4 = 0xf;
          pcVar10 = pcVar9;
          do {
            iVar5 = iVar4;
            iVar4 = iVar5;
            if (iVar5 == 0) goto LAB_0019_098f;
            do {
              if (iVar4 == 0) break;
              iVar4 = iVar4 + -1;
              pcVar2 = pcVar10;
              pcVar10 = pcVar10 + 1;
              pcVar1 = pcVar8;
              pcVar8 = pcVar8 + 1;
              bVar12 = *pcVar1 == *pcVar2;
            } while (bVar12);
          } while (bVar12);
          iVar5 = iVar5 - iVar4;
LAB_0019_098f:
          bVar12 = iVar5 == 0;
          if (bVar12) {
            local_15 = -1;
          }
          else {
            pcVar8 = (char *)0x9b4;
            iVar4 = 0xf;
            do {
              iVar5 = iVar4;
              iVar4 = iVar5;
              if (iVar5 == 0) goto LAB_0019_09af;
              do {
                if (iVar4 == 0) break;
                iVar4 = iVar4 + -1;
                pcVar2 = pcVar9;
                pcVar9 = pcVar9 + 1;
                pcVar1 = pcVar8;
                pcVar8 = pcVar8 + 1;
                bVar12 = *pcVar1 == *pcVar2;
              } while (bVar12);
            } while (bVar12);
            iVar5 = iVar5 - iVar4;
LAB_0019_09af:
            if (iVar5 == 0) {
              local_16 = -1;
            }
          }
        }
        else {
          DEHK07_31_OCT_83_0002(iVar4,uVar6,uVar11);
        }
        puVar7 = (undefined4 *)param_1;
        UTARI2_0002(*(undefined2 *)((int)(undefined4 *)param_1 + 6),local_8,iStack_6);
        iStack_6 = param_1._2_2_;
        local_e = local_e + 1;
        local_8 = puVar7;
      } while (local_e != 0);
    }
    if ((local_15 == -1) && (local_16 == '\0')) {
      DECNFG_21_JUN_84_00ea(0x9d2,uVar3,0x957,0x9c3,uVar3,uVar6,uVar11);
    }
    uVar3 = 2;
  }
  return uVar3;
}


