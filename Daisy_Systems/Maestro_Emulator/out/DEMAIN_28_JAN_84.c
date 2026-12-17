// ---- FUN_0059_0008 @ 0059:0008

undefined2 FUN_0059_0008(char param_1,undefined4 param_2)

{
  int iVar1;
  undefined4 *puVar2;
  undefined2 uVar3;
  undefined2 unaff_DS;
  int local_12;
  uint local_10;
  undefined4 *local_a;
  
  if (*(char *)*(undefined4 *)((int)param_2 + 2) == -1) {
    puVar2 = (undefined4 *)0x0;
  }
  else {
    puVar2 = (undefined4 *)0x36a;
  }
  _local_a = (undefined4 *)CONCAT22(unaff_DS,puVar2);
  uVar3 = (undefined2)((ulong)*_local_a >> 0x10);
  iVar1 = (int)*_local_a;
  local_12 = -1;
  local_10 = 0;
  while ((local_10 < *(uint *)(puVar2 + 2) && (local_12 == -1))) {
    if (*(char *)(iVar1 + local_10 * 0x14 + 0xf) == param_1) {
      local_12 = 2;
    }
    else {
      local_10 = local_10 + 1;
    }
  }
  if (local_12 == -1) {
    uVar3 = 0xfe4d;
  }
  else {
    uVar3 = DEBGLD_15_FEB_83_0002(*(undefined2 *)(iVar1 + local_10 * 0x14 + 0x11));
  }
  return uVar3;
}


// ---- DEMAIN_28_JAN_84_00a0 @ 0059:00a0

uint __stdcall16far DEMAIN_28_JAN_84_00a0(undefined2 param_1,undefined4 param_2)

{
  uint uVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  uVar2 = (undefined2)param_2;
  uVar1 = FUN_0059_00f4(uVar2,uVar3);
  if (0x7fff < uVar1) {
    DEHK07_31_OCT_83_0002(uVar1,uVar2,uVar3);
  }
  uVar1 = FUN_0059_0008(param_1,uVar2,uVar3);
  if (uVar1 < 0x8000) {
    uVar1 = 2;
  }
  else {
    DEHK07_31_OCT_83_0002(uVar1,uVar2,uVar3);
  }
  return uVar1;
}


// ---- FUN_0059_00f4 @ 0059:00f4

uint FUN_0059_00f4(undefined4 param_1)

{
  char *pcVar1;
  uint uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  char local_41;
  char local_40;
  char local_3f;
  char local_3e;
  undefined1 local_3d [50];
  undefined1 local_b;
  undefined1 local_a;
  undefined1 local_9;
  uint local_8;
  char *local_6;
  undefined2 local_4;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  pcVar1 = (char *)*(undefined4 *)(iVar3 + 2);
  local_4 = (undefined2)((ulong)pcVar1 >> 0x10);
  local_6 = (char *)pcVar1;
  if (*pcVar1 == '\0') {
    local_8 = 2;
  }
  else {
    local_8 = DECNFG_21_JUN_84_0239(&local_3e,unaff_SS,0x542,0x5b1,unaff_DS,iVar3,uVar4);
    if (local_8 == 2) {
      uVar2 = 2;
      if (local_3e == -1) {
        uVar2 = DECT02_12_JUL_83_0002(iVar3,uVar4);
      }
      local_8 = uVar2;
      if (local_8 < 0x8000) {
        local_8 = DECNFG_21_JUN_84_0239(&local_3f,unaff_SS,0x542,0x5c0,unaff_DS,iVar3,uVar4);
        if ((local_8 == 2) &&
           (((uVar2 = 2, local_3f != -1 ||
             ((local_8 = DEBGLD_15_FEB_83_0002(8), -1 < (int)local_8 &&
              (local_8 = DEVALI_29_MAR_84_1444(iVar3,uVar4), uVar2 = local_8, -1 < (int)local_8))))
            && (local_8 = uVar2,
               local_8 = DECNFG_21_JUN_84_0239(&local_40,unaff_SS,0x542,0x5cf,unaff_DS,iVar3,uVar4),
               local_8 == 2)))) {
          uVar2 = 2;
          if (local_40 == -1) {
            local_8 = DEBGLD_15_FEB_83_0002(7);
            if ((int)local_8 < 0) {
              return local_8;
            }
            local_b = 0;
            local_9 = 0;
            local_a = 0xff;
            local_8 = DEUPDT_28_JAN_84_1a56(local_3d,unaff_SS,iVar3,uVar4);
            uVar2 = local_8;
            if (0x7fff < local_8) {
              DEHK07_31_OCT_83_0002(local_8,iVar3,uVar4);
              return 0xfe13;
            }
          }
          local_8 = uVar2;
          local_8 = DECNFG_21_JUN_84_0239(&local_41,unaff_SS,0x542,0x5de,unaff_DS,iVar3,uVar4);
          if (((local_8 == 2) && (local_41 == -1)) &&
             (local_8 = DEBGLD_15_FEB_83_0002(7), -1 < (int)local_8)) {
            local_a = 0;
            local_b = 0xff;
            local_8 = DEUPDT_28_JAN_84_1a56(local_3d,unaff_SS,iVar3,uVar4);
            if (0x7fff < local_8) {
              DEHK07_31_OCT_83_0002(local_8,iVar3,uVar4);
              local_8 = 0xfe12;
            }
          }
        }
      }
      else {
        DEHK07_31_OCT_83_0002(local_8,iVar3,uVar4);
        local_8 = 0xfe14;
      }
    }
  }
  return local_8;
}


// ---- FUN_0059_0279 @ 0059:0279

int FUN_0059_0279(undefined4 param_1)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  uVar1 = *(undefined4 *)(iVar3 + 0x1a);
  if (*(int *)((int)uVar1 + 0x21) != 3) {
    iVar2 = FUN_0059_0008(CONCAT11((char)((ulong)uVar1 >> 8),0x1b),iVar3,uVar4);
    if (iVar2 < 0) {
      return iVar2;
    }
    iVar3 = DEVERS_12_AUG_82_0854(iVar3,uVar4);
    if (iVar3 < 0) {
      return iVar3;
    }
  }
  return 2;
}


// ---- FUN_0059_02c3 @ 0059:02c3

uint FUN_0059_02c3(undefined4 param_1)

{
  byte *pbVar1;
  undefined1 uVar2;
  char cVar3;
  uint uVar4;
  int iVar5;
  int iVar6;
  byte *pbVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  byte bVar10;
  undefined1 local_f [13];
  
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  iVar6 = (int)param_1;
  pbVar1 = (byte *)*(undefined4 *)(iVar6 + 2);
  do {
    local_f._1_2_ = FUN_0059_0279(iVar6,uVar8);
    uVar9 = (undefined2)((ulong)pbVar1 >> 0x10);
    pbVar7 = (byte *)pbVar1;
    pbVar7[4] = 0xff;
    cVar3 = DEINPT_08_MAY_84_0c16(iVar6,uVar8);
    local_f[0] = cVar3;
    bVar10 = 0;
    if (cVar3 == -1) {
      uVar4 = FUN_0059_00f4(iVar6,uVar8);
      if ((((uint)bVar10 << 7 | (uint)*pbVar1 << 8) & 0x100) == 0) {
        DEDSTB_11_FEB_85_0184(iVar6,uVar8);
      }
      else {
        iVar5 = DEBGLD_15_FEB_83_0002(3);
        if (iVar5 < 2) {
          DEHK07_31_OCT_83_0002(iVar5,iVar6,uVar8);
          return uVar4;
        }
        DESAVE_07_JAN_85_077d(iVar6,uVar8);
      }
      return 2;
    }
    if (((cVar3 != '\0') && (cVar3 != '\x06')) && (cVar3 != '\v')) {
      uVar4 = DESING_18_JAN_85_030e(iVar6,uVar8);
      local_f._1_2_ = uVar4;
      if (0x7fff < uVar4) {
        DEHK07_31_OCT_83_0002(uVar4,iVar6,uVar8);
      }
    }
    iVar5 = FUN_0059_0008(local_f._0_2_,iVar6,uVar8);
    uVar2 = local_f[0];
    local_f._1_2_ = iVar5;
    if (1 < iVar5) {
      local_f._1_2_ = DEDCMD_18_JAN_85_000c(local_f._0_2_,iVar6,uVar8);
      local_f._0_3_ = CONCAT21(local_f._1_2_,uVar2);
    }
    if (0x7fff < (uint)local_f._1_2_) {
      DEHK07_31_OCT_83_0002(local_f._1_2_,iVar6,uVar8);
    }
    if ((local_f[0] != '\x06') && (local_f[0] != '\v')) {
      local_f._1_2_ = DESING_18_JAN_85_06e3(iVar6,uVar8);
    }
    if ((*pbVar1 == 0) && (pbVar7[4] == 0xff)) {
      local_f._1_2_ = DESING_18_JAN_85_0519(iVar6,uVar8);
    }
    if (0x7fff < (uint)local_f._1_2_) {
      DEHK07_31_OCT_83_0002(local_f._1_2_,iVar6,uVar8);
    }
  } while (pbVar7[4] == 0xff);
  return local_f._1_2_;
}


// ---- FUN_0059_041d @ 0059:041d

int FUN_0059_041d(char *param_1,byte *param_2,undefined4 param_3,undefined4 param_4)

{
  char cVar1;
  uint uVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  byte local_1f;
  undefined1 local_1c [2];
  undefined1 local_1a [4];
  undefined2 local_16;
  int local_14;
  int local_10;
  undefined4 local_e;
  int local_a;
  undefined2 uStack_8;
  int local_6;
  undefined2 uStack_4;
  
  uVar5 = (undefined2)((ulong)param_4 >> 0x10);
  iVar3 = (int)param_4;
  uStack_8 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 2) >> 0x10);
  local_a = (int)*(undefined4 *)(iVar3 + 2);
  uStack_4 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 0x24) >> 0x10);
  local_6 = (int)*(undefined4 *)(iVar3 + 0x24);
  if (*(char *)(local_6 + *(int *)(local_6 + 4) + 8) == -0x66) {
    if (*(char *)(local_a + 1) == -1) {
      return -0x110;
    }
    local_e = *(undefined4 *)(local_a + 7);
    uVar5 = (undefined2)((ulong)local_e >> 0x10);
    GIOL_002d((int)local_e,uVar5,local_1c,unaff_SS,*(char *)((int)local_e + 0xe) + '\x04',
              (int)*(undefined4 *)(local_a + 0x6a),
              (int)((ulong)*(undefined4 *)(local_a + 0x6a) >> 0x10));
    *param_1 = *(char *)(local_a + 1);
  }
  else {
    local_1f = 1;
    do {
      uVar6 = (undefined2)((ulong)param_2 >> 0x10);
      if (*param_2 < local_1f) break;
      if (((byte *)param_2)[(uint)local_1f * 5] == *(byte *)(local_6 + *(int *)(local_6 + 4) + 8)) {
        local_e = *(undefined4 *)((byte *)param_2 + (uint)local_1f * 5 + 1);
        uVar5 = (undefined2)((ulong)local_e >> 0x10);
        GIOL_002d((int)local_e,uVar5,local_1c,unaff_SS,*(char *)((int)local_e + 0xe) + '\x04',
                  (int)*(undefined4 *)(local_a + 0x6a),
                  (int)((ulong)*(undefined4 *)(local_a + 0x6a) >> 0x10));
        cVar1 = *(char *)((int)local_e + 0xf);
        *param_1 = cVar1;
        if (cVar1 == '\x06') {
          return 2;
        }
        if (cVar1 == '\v') {
          return 2;
        }
        if (cVar1 == '\0') {
          return 2;
        }
        goto LAB_0059_05e1;
      }
      local_1f = local_1f + 1;
    } while (local_1f != 0);
    uVar6 = (undefined2)((ulong)param_3 >> 0x10);
    iVar4 = (int)param_3;
    local_16 = *(undefined2 *)(iVar4 + 4);
    iVar3 = DEINPT_08_MAY_84_05ce
                      (&local_16,unaff_SS,(int)*(undefined4 *)(iVar3 + 0x16),
                       (int)((ulong)*(undefined4 *)(iVar3 + 0x16) >> 0x10),local_6,uStack_4);
    if (iVar3 < 0) {
      return iVar3;
    }
    *(undefined2 *)(iVar4 + 0xc) = 0xffff;
    uVar2 = SYML_007e(&local_e,unaff_SS,local_14,local_14,local_6 + local_10 + 8,uStack_4,iVar4,
                      uVar6);
    if (0x7fff < uVar2) {
      return -0x10e;
    }
    iVar3 = SYML_007e(local_1a,unaff_SS,local_14,local_14,local_6 + local_10 + 8,uStack_4,iVar4,
                      uVar6);
    if (1 < iVar3) {
      return -0x10f;
    }
    uVar5 = (undefined2)((ulong)local_e >> 0x10);
    GIOL_002d((int)local_e + local_14,uVar5,local_1c,unaff_SS,
              ((uint)*(byte *)((int)local_e + 0xe) - local_14) + 4,
              (int)*(undefined4 *)(local_a + 0x6a),
              (int)((ulong)*(undefined4 *)(local_a + 0x6a) >> 0x10));
    cVar1 = *(char *)((int)local_e + 0xf);
    *param_1 = cVar1;
    if (((cVar1 != '\x06') && (cVar1 != '\v')) && (cVar1 != '\0')) {
LAB_0059_05e1:
      *(char *)(local_a + 1) = cVar1;
      uVar5 = (undefined2)((ulong)local_e >> 0x10);
      *(undefined1 *)(local_a + 3) = *(undefined1 *)((int)local_e + 0x10);
      *(int *)(local_a + 7) = (int)local_e;
      *(undefined2 *)(local_a + 9) = uVar5;
    }
  }
  return 2;
}


// ---- DEMAIN_28_JAN_84_0611 @ 0059:0611

void __stdcall16far DEMAIN_28_JAN_84_0611(undefined4 param_1,undefined4 param_2)

{
  undefined2 uVar1;
  undefined2 uVar2;
  undefined2 local_c;
  
  uVar2 = (undefined2)((ulong)param_2 >> 0x10);
  if (*(char *)*(undefined4 *)((int)param_2 + 2) == -1) {
    local_c = 0;
    uVar1 = 0x558;
  }
  else {
    local_c = 0x36a;
    uVar1 = 0x57b;
  }
  FUN_0059_041d((int)param_1,(int)((ulong)param_1 >> 0x10),uVar1,DAT_0059_0000,local_c,DAT_0059_0000
                ,(int)param_2,uVar2);
  return;
}


// ---- FUN_0059_0671 @ 0059:0671

int FUN_0059_0671(undefined4 param_1,undefined4 param_2,undefined4 *param_3)

{
  int iVar1;
  uint uVar2;
  int iVar3;
  undefined4 *puVar4;
  undefined2 uVar5;
  bool bVar6;
  
  uVar5 = (undefined2)((ulong)param_3 >> 0x10);
  puVar4 = (undefined4 *)param_3;
  *(undefined2 *)param_3 = 0;
  *(undefined2 *)((int)puVar4 + 2) = 0;
  iVar1 = DEBGLD_15_FEB_83_0002(1);
  do {
    if (iVar1 < 0) goto LAB_0059_06ea;
    iVar1 = DEINIT_15_JAN_84_19cd((int)param_2,(int)((ulong)param_2 >> 0x10),puVar4,uVar5);
    bVar6 = iVar1 == 2;
    if (!bVar6) goto LAB_0059_0702;
    uVar2 = EXECL_0024(2);
    if (uVar2 == 2) goto LAB_0059_070e;
    iVar1 = DEBGLD_15_FEB_83_0002(uVar2 & 0xff00);
  } while (iVar1 < 0);
  DEHERE_07_MAY_84_0002((int)*param_3,(int)((ulong)*param_3 >> 0x10));
  iVar3 = EXECL_0024();
  if (iVar3 != 2) {
    iVar1 = DEBGLD_15_FEB_83_0002(3);
LAB_0059_06ea:
    if (iVar1 < 0) {
      return iVar1;
    }
    iVar1 = DEPAG1_08_JAN_85_0145(0xff,(int)*param_3,(int)((ulong)*param_3 >> 0x10));
    bVar6 = iVar1 == 2;
LAB_0059_0702:
    if (!bVar6) {
      return iVar1;
    }
    iVar3 = EXECL_0024(iVar1);
    if (iVar3 != 2) {
      iVar1 = FUN_0059_02c3((int)*param_3,(int)((ulong)*param_3 >> 0x10));
      if (iVar1 != 2) {
        return iVar1;
      }
      iVar1 = DEBGLD_15_FEB_83_0002(1);
      if (iVar1 < 0) {
        return iVar1;
      }
      iVar1 = DETERM_12_APR_84_07a8((int)param_1,(int)((ulong)param_1 >> 0x10),puVar4,uVar5);
      return iVar1;
    }
  }
LAB_0059_070e:
  EXECL_002d(iVar1);
  return -0x264;
}


// ---- FUN_0059_0756 @ 0059:0756

void __cdecl16near FUN_0059_0756(void)

{
  undefined2 uVar1;
  int iVar2;
  uint uVar3;
  undefined1 extraout_AH;
  undefined2 unaff_SS;
  undefined1 local_f;
  uint uStack_e;
  int local_c;
  undefined1 local_a [4];
  undefined1 local_6 [4];
  
  uVar1 = SYSL_0120(1,local_6,unaff_SS);
  _local_f = CONCAT21(uVar1,2);
  iVar2 = EXECL_0024();
  if (iVar2 == 2) {
    uStack_e = 0xfd9c;
    local_c = EXECL_002d();
  }
  else {
    uVar3 = FUN_0059_0671(&local_f,unaff_SS,local_6._0_2_,local_6._2_2_,local_a,unaff_SS);
    uStack_e = uVar3;
  }
  if (0x7fff < uStack_e) {
    DEHK07_31_OCT_83_0002(uStack_e,local_a._0_2_,local_a._2_2_);
    local_c = DEBGLD_15_FEB_83_0002(CONCAT11(extraout_AH,1));
    if (local_c == 2) {
      DECLEN_03_APR_84_0658(local_a,unaff_SS);
    }
  }
  _local_f = CONCAT21(2,local_f);
  EXECL_001b(_local_f,2);
  return;
}


