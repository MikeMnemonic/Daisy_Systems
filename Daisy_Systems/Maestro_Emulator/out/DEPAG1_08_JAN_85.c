// ---- FUN_0063_0002 @ 0063:0002

undefined2
FUN_0063_0002(undefined1 param_1,undefined4 param_2,undefined1 *param_3,char param_4,
             undefined4 param_5)

{
  int iVar1;
  uint uVar2;
  int iVar3;
  char *pcVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  undefined1 local_8 [2];
  char *local_6;
  
  uVar5 = (undefined2)((ulong)param_5 >> 0x10);
  iVar3 = (int)param_5;
  local_6 = (char *)*(undefined4 *)(iVar3 + 2);
  uVar6 = (undefined2)((ulong)local_6 >> 0x10);
  pcVar4 = (char *)local_6;
  pcVar4[5] = '\0';
  pcVar4[6] = '\0';
  if (param_4 == '\0') {
    uVar5 = 2;
  }
  else {
    iVar1 = GIOL_002d((undefined1 *)param_3 + 1,(int)((ulong)param_3 >> 0x10),local_8,unaff_SS,
                      *param_3,(int)*(undefined4 *)(pcVar4 + 0x6a),
                      (int)((ulong)*(undefined4 *)(pcVar4 + 0x6a) >> 0x10));
    if ((iVar1 < 0) ||
       (uVar2 = GIOL_002d((int)param_2,(int)((ulong)param_2 >> 0x10),local_8,unaff_SS,param_1,
                          (int)*(undefined4 *)((char *)local_6 + 0x6a),
                          (int)((ulong)*(undefined4 *)((char *)local_6 + 0x6a) >> 0x10)),
       0x7fff < uVar2)) {
      uVar5 = 0xfeb2;
    }
    else if (*local_6 == -1) {
      uVar5 = DESING_18_JAN_85_04c0(iVar3,uVar5);
    }
    else {
      uVar5 = DESING_18_JAN_85_0519(iVar3,uVar5);
    }
  }
  return uVar5;
}


// ---- DEPAG1_08_JAN_85_00a9 @ 0063:00a9

uint __stdcall16far
DEPAG1_08_JAN_85_00a9(undefined1 *param_1,undefined2 param_2,undefined2 param_3,undefined4 param_4)

{
  undefined4 uVar1;
  undefined4 uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 local_e;
  
  uVar4 = (undefined2)((ulong)param_4 >> 0x10);
  uVar1 = *(undefined4 *)((int)param_4 + 0x1a);
  uVar5 = (undefined2)((ulong)uVar1 >> 0x10);
  uVar2 = *(undefined4 *)((int)param_4 + 2);
  uVar6 = (undefined2)((ulong)uVar2 >> 0x10);
  iVar3 = (int)uVar2;
  uVar4 = CONCAT11((char)((ulong)uVar1 >> 8),1);
  *param_1 = 1;
  uVar2 = *(undefined4 *)(iVar3 + 0x6e);
  local_e = DBXL_003f((int)uVar1 + 4,uVar5,0xe00,0xeee,param_2,0xffff,uVar4,uVar4,param_3,(int)uVar2
                      ,(int)((ulong)uVar2 >> 0x10));
  if (0x7fff < local_e) {
    *param_1 = 0;
    uVar2 = *(undefined4 *)(iVar3 + 0x6e);
    local_e = DBXL_003f((int)uVar1 + 4,uVar5,local_e & 0xff00,0xeee,param_2,0xffff,local_e & 0xff00,
                        CONCAT11((char)((ulong)uVar2 >> 8),1),param_3,(int)uVar2,
                        (int)((ulong)uVar2 >> 0x10));
  }
  return local_e;
}


// ---- DEPAG1_08_JAN_85_0145 @ 0063:0145

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

uint __stdcall16far DEPAG1_08_JAN_85_0145(undefined2 param_1,undefined4 param_2)

{
  undefined4 uVar1;
  undefined2 uVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 unaff_SS;
  char local_4b;
  undefined2 local_4a;
  undefined1 local_35 [5];
  undefined1 local_30 [12];
  int local_24;
  int local_22;
  undefined1 local_20 [4];
  undefined2 local_1c;
  undefined2 uStack_1a;
  undefined2 local_16;
  int local_14;
  undefined2 local_12;
  undefined4 *local_10;
  undefined4 local_c;
  char *local_8;
  
  uVar8 = _UNK_0063_0000;
  uVar7 = (undefined2)((ulong)param_2 >> 0x10);
  iVar6 = (int)param_2;
  local_8 = (char *)*(undefined4 *)(iVar6 + 2);
  local_c = *(undefined4 *)((char *)local_8 + 0x6e);
  local_10 = (undefined4 *)*(undefined4 *)(iVar6 + 0x1a);
  local_35[0] = 4;
  local_4a = local_4a & 0xff00;
  if (*local_8 == -1) {
    local_35._0_3_ = (uint3)(uint)local_35._1_2_ << 8;
    uVar2 = 0x90;
  }
  else {
    uVar2 = 0x9f;
  }
  uVar3 = DECNFG_21_JUN_84_0239(&local_4a,unaff_SS,0x42,uVar2,_UNK_0063_0000,iVar6,uVar7);
  local_35._1_2_ = uVar3;
  if (0x7fff < uVar3) {
    DEHK07_31_OCT_83_0002(uVar3,iVar6,uVar7);
  }
  local_16 = 0x14;
  iVar4 = DBXL_0036(&local_16,unaff_SS,(int)&local_4a + 1,unaff_SS,
                    (int)*(undefined4 *)((char *)local_8 + 0x6e),
                    (int)((ulong)*(undefined4 *)((char *)local_8 + 0x6e) >> 0x10));
  local_35._1_2_ = iVar4;
  if (iVar4 < 0) {
    return 0xfec9;
  }
  if (iVar4 == 0x103) {
    uVar3 = DBXL_00a2(local_35._0_2_,0x100,(int)*(undefined4 *)((char *)local_8 + 0x6e),
                      (int)((ulong)*(undefined4 *)((char *)local_8 + 0x6e) >> 0x10));
    local_35._1_2_ = uVar3;
    if (0x7fff < uVar3) {
      return 0xfed1;
    }
  }
  uVar1 = *(undefined4 *)((int)local_c + 0x10);
  uVar3 = DBXL_0009(local_20,unaff_SS,1,local_35._0_2_,(int)uVar1,(int)((ulong)uVar1 >> 0x10));
  local_35._1_2_ = uVar3;
  if (0x7fff < uVar3) {
    return 0xfec9;
  }
  iVar4 = FILEL_00f3(local_30,unaff_SS,local_20._0_2_,local_20._2_2_,(int)*local_10,
                     (int)((ulong)*local_10 >> 0x10));
  local_35._1_2_ = iVar4;
  uVar2 = (undefined2)((ulong)local_10 >> 0x10);
  *(undefined2 *)((undefined4 *)local_10 + 1) = 0;
  *(undefined2 *)((int)(undefined4 *)local_10 + 6) = 0;
  if (iVar4 >= 0 && (local_22 != 0 || local_24 != 0)) {
    iVar5 = DEPAG1_08_JAN_85_00a9(&local_4b,unaff_SS,local_4a,local_35._0_2_,iVar6,uVar7);
    local_35._1_2_ = iVar5;
    if ((-1 < iVar5) && (local_4b == '\0')) {
      DEHK07_31_OCT_83_0002(0xfdb4,iVar6,uVar7);
    }
    if (0x7fff < (uint)local_35._1_2_) {
      return 0xfdb5;
    }
  }
  if ((iVar4 < 0 || local_22 == 0 && local_24 == 0) || (local_35._1_2_ == 0x102)) {
    uVar3 = DECNFG_21_JUN_84_0239
                      ((int)(undefined4 *)local_10 + 0x19,(int)((ulong)local_10 >> 0x10),0x57,0xae,
                       uVar8,iVar6,uVar7);
    local_35._1_2_ = uVar3;
    do {
      if ((int)uVar3 < 0) {
        return uVar3;
      }
      uVar3 = DECNFG_21_JUN_84_0239
                        ((int)(undefined4 *)local_10 + 0x1d,(int)((ulong)local_10 >> 0x10),0x57,0xbd
                         ,uVar8,iVar6,uVar7);
      local_35._1_2_ = uVar3;
      if ((int)uVar3 < 0) {
        return uVar3;
      }
      uVar3 = DECNFG_21_JUN_84_0239
                        ((int)(undefined4 *)local_10 + 0x15,(int)((ulong)local_10 >> 0x10),0x57,0xcc
                         ,uVar8,iVar6,uVar7);
      local_35._1_2_ = uVar3;
      if ((int)uVar3 < 0) {
        return uVar3;
      }
      uVar3 = DEHK03_29_MAY_84_0335(iVar6,uVar7);
      local_35._1_2_ = uVar3;
    } while ((int)uVar3 < 0);
    _local_1c = CONCAT22(uVar8,0x78);
    uVar3 = DBXL_003f((undefined4 *)local_10 + 1,(int)((ulong)local_10 >> 0x10),0xeff,0xeee,local_4a
                      ,0xffff,1,1,local_35._0_2_,(int)*(undefined4 *)((char *)local_8 + 0x6e),
                      (int)((ulong)*(undefined4 *)((char *)local_8 + 0x6e) >> 0x10));
    local_35._1_2_ = uVar3;
    if (0x7fff < uVar3) {
      return 0xfee0;
    }
  }
  else {
    uVar3 = DEHK03_29_MAY_84_0d4a(iVar6,uVar7);
    local_35._1_2_ = uVar3;
    if ((int)uVar3 < 0) goto LAB_0063_03d2;
    _local_1c = CONCAT22(uVar8,0x84);
  }
  local_12 = (undefined2)((ulong)*(undefined4 *)(iVar6 + 0xe9) >> 0x10);
  local_14 = (int)*(undefined4 *)(iVar6 + 0xe9);
  *(undefined1 *)(local_14 + 0x10) = 0xff;
  local_10 = (undefined4 *)*(undefined4 *)(iVar6 + 0x1a);
  local_35._1_2_ = DEHK04_31_DEC_84_0002(iVar6,uVar7);
  if ((uint)local_35._1_2_ < 0x8000) {
    local_35._1_2_ = FUN_0063_045a(iVar6,uVar7);
    if ((int)local_35._1_2_ < 0) {
      return local_35._1_2_;
    }
    uVar3 = DEFRTB_30_MAY_84_00ac(iVar6,uVar7);
    local_35._1_2_ = uVar3;
    if (-1 < (int)uVar3) {
      uVar3 = FUN_0063_0002(local_16,(int)&local_4a + 1,unaff_SS,(int)_local_1c,
                            (int)((ulong)_local_1c >> 0x10),param_1,iVar6,uVar7);
      local_35._1_2_ = uVar3;
      if (-1 < (int)uVar3) {
        DEDBX1_11_MAY_84_00ed
                  ((int)*(undefined4 *)((char *)local_8 + 0x6e),
                   (int)((ulong)*(undefined4 *)((char *)local_8 + 0x6e) >> 0x10));
        return 2;
      }
      return uVar3;
    }
    return uVar3;
  }
LAB_0063_03d2:
  uVar8 = (undefined2)((ulong)local_10 >> 0x10);
  FILEL_002d(*(undefined2 *)((undefined4 *)local_10 + 1),
             *(undefined2 *)((int)(undefined4 *)local_10 + 6),(int)*local_10,
             (int)((ulong)*local_10 >> 0x10));
  uVar8 = (undefined2)((ulong)local_10 >> 0x10);
  *(undefined2 *)((undefined4 *)local_10 + 1) = 0;
  *(undefined2 *)((int)(undefined4 *)local_10 + 6) = 0;
  return local_35._1_2_;
}


// ---- FUN_0063_045a @ 0063:045a

uint FUN_0063_045a(undefined1 *param_1)

{
  byte bVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  int iVar4;
  undefined1 *puVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  char local_17;
  char local_16;
  byte local_15;
  uint local_14;
  undefined4 local_12;
  undefined1 *local_e;
  undefined4 local_a;
  int local_6;
  undefined2 uStack_4;
  
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  puVar2 = (undefined1 *)param_1;
  local_a = *(undefined4 *)(puVar2 + 2);
  uStack_4 = (undefined2)((ulong)*(undefined4 *)(puVar2 + 0x1a) >> 0x10);
  local_6 = (int)*(undefined4 *)(puVar2 + 0x1a);
  local_e = *(undefined1 **)(puVar2 + 6);
  uVar7 = (undefined2)((ulong)local_e >> 0x10);
  puVar3 = puVar2;
  UTARI2_0002(0x12,(undefined1 *)local_e,uVar7);
  local_12 = (undefined1 *)CONCAT22(uVar7,puVar3);
  local_14 = DECNFG_21_JUN_84_0239(puVar3 + 7,uVar7,0x57,0xdb,unaff_DS,puVar2,uVar6);
  if (local_14 < 0x8000) {
    uVar7 = (undefined2)((ulong)local_12 >> 0x10);
    puVar3 = (undefined1 *)local_12;
    *local_12 = 1;
    *(undefined2 *)(puVar3 + 1) = 0x16;
    puVar3[3] = 1;
    puVar3[4] = 0;
    puVar3[9] = 0;
    puVar3[0xe] = 2;
    *(undefined2 *)(puVar3 + 0xf) = 8;
    *(undefined2 *)(puVar3 + 10) = 0;
    *(undefined2 *)(puVar3 + 0xc) = 0;
    *(undefined2 *)(puVar3 + 0x13) = 0x96;
    *(undefined2 *)(puVar3 + 0x11) = 0xe7;
    uVar7 = DEOB04_12_JUL_83_0002(0,puVar3,uVar7);
    uVar8 = (undefined2)((ulong)local_12 >> 0x10);
    puVar3 = (undefined1 *)local_12;
    *(undefined2 *)(puVar3 + 7) = uVar7;
    uVar7 = (undefined2)((ulong)local_e >> 0x10);
    puVar5 = (undefined1 *)local_e;
    *local_e = 4;
    *(undefined2 *)(puVar5 + 1) = 0x12;
    *(undefined2 *)(puVar5 + 3) = 0;
    puVar5[5] = 3;
    *(int *)(puVar5 + 6) = *(int *)(puVar3 + 1) + 0x12;
    *(undefined2 *)(puVar5 + 8) = *(undefined2 *)(puVar3 + 10);
    *(undefined2 *)(puVar5 + 10) = *(undefined2 *)(puVar3 + 0xc);
    *(undefined2 *)(puVar5 + 0xc) = *(undefined2 *)(puVar3 + 0x13);
    *(undefined2 *)(puVar5 + 0xe) = *(undefined2 *)(puVar3 + 0x11);
    *(undefined2 *)(puVar5 + 0x10) = 0;
    local_14 = DECNFG_21_JUN_84_0239(puVar3 + 0x15,uVar8,0x42,0xea,unaff_DS,puVar2,uVar6);
    if (-1 < (int)local_14) {
      uVar7 = (undefined2)((ulong)local_12 >> 0x10);
      if (*(char *)(local_6 + 0x27) == '\0') {
        local_14 = DECNFG_21_JUN_84_0239
                             ((undefined1 *)local_12 + 5,uVar7,0x57,0xf9,unaff_DS,puVar2,uVar6);
        if ((int)local_14 < 0) {
          return local_14;
        }
        *(uint *)((undefined1 *)local_12 + 5) = *(uint *)((undefined1 *)local_12 + 5) & 0xbfff;
        local_14 = DECNFG_21_JUN_84_0239(&local_17,unaff_SS,0x142,0x108,unaff_DS,puVar2,uVar6);
        if (0x7fff < local_14) {
          return local_14;
        }
      }
      else {
        local_17 = *(char *)(local_6 + 0x27);
        *(undefined2 *)((undefined1 *)local_12 + 5) = 0x3ffe;
      }
      local_15 = 0;
      local_16 = '\0';
      while ((local_16 == '\0' && (local_15 < 0xf))) {
        if (*(char *)((uint)local_15 * 8) == local_17) {
          local_16 = -1;
        }
        else {
          local_15 = local_15 + 1;
        }
      }
      if ((local_16 == -1) && (bVar1 = *(byte *)((uint)local_15 * 8 + 3), bVar1 < 3)) {
        puVar3 = (undefined1 *)local_12;
        uVar6 = (undefined2)((ulong)local_12 >> 0x10);
        iVar4 = (int)local_a;
        uVar7 = (undefined2)((ulong)local_a >> 0x10);
                    /* WARNING: Switch is manually overridden */
        switch(bVar1) {
        case 0:
          *(undefined2 *)(puVar3 + 0x13) = *(undefined2 *)((uint)local_15 * 8 + 6);
          uVar7 = *(undefined2 *)((uint)local_15 * 8 + 4);
          break;
        case 1:
          *(undefined2 *)(puVar3 + 0x13) = *(undefined2 *)(iVar4 + 0x5e);
          uVar7 = *(undefined2 *)(iVar4 + 0x60);
          break;
        case 2:
          *(undefined2 *)(puVar3 + 0x13) = *(undefined2 *)(iVar4 + 0x5a);
          uVar7 = *(undefined2 *)(iVar4 + 0x5c);
        }
        *(undefined2 *)(puVar3 + 0x11) = uVar7;
        uVar7 = (undefined2)((ulong)local_e >> 0x10);
        *(undefined2 *)((undefined1 *)local_e + 0xc) = *(undefined2 *)(puVar3 + 0x13);
        *(undefined2 *)((undefined1 *)local_e + 0xe) = *(undefined2 *)(puVar3 + 0x11);
      }
      else {
        DEHK07_31_OCT_83_0002(0xfef9,puVar2,uVar6);
      }
      local_14 = 2;
    }
  }
  return local_14;
}


