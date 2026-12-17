// ---- FUN_0049_0002 @ 0049:0002

int FUN_0049_0002(undefined2 *param_1)

{
  int *piVar1;
  int iVar2;
  int iVar3;
  int *piVar4;
  int *piVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  int local_24;
  int local_22;
  int local_1c;
  int local_16;
  int local_10;
  int local_a;
  int *local_8;
  int local_4;
  
  local_4 = 0x144;
  local_a = 0xae;
  local_10 = 0x28;
  local_16 = UTARI2_0259(0x33,0x1d);
  local_16 = UTARI2_0259(0x20,local_16);
  local_16 = UTARI2_0259(0x20,local_16);
  local_16 = UTARI2_0259(0x2c,local_16);
  local_16 = UTARI2_0259(0x1d,local_16);
  local_16 = UTARI2_0259(0x24,local_16);
  local_1c = UTARI2_0259(0x25,0x2c);
  iVar2 = DECNFG_21_JUN_84_0002(&local_24,unaff_SS,0,unaff_DS);
  if (iVar2 == 2) {
    local_22 = local_24 * 3;
    iVar2 = local_22 + local_4 + local_a + local_10 + local_16 + local_1c + 0x1a;
    iVar3 = SYSL_0087(0,iVar2,0,&local_8,unaff_SS);
    if (iVar3 == 2) {
      iVar6 = (int)((ulong)local_8 >> 0x10);
      piVar4 = (int *)local_8;
      *param_1 = piVar4;
      ((undefined2 *)param_1)[1] = iVar6;
      piVar5 = piVar4;
      for (iVar3 = iVar2; iVar3 != 0; iVar3 = iVar3 + -1) {
        piVar1 = piVar5;
        piVar5 = (int *)((int)piVar5 + 1);
        *(undefined1 *)piVar1 = 0;
      }
      *local_8 = iVar2;
      UTARI2_0002(local_4,piVar4,iVar6);
      iVar2 = (int)((ulong)local_8 >> 0x10);
      ((int *)local_8)[1] = (int)piVar4;
      ((int *)local_8)[2] = iVar6;
      UTARI2_0002(local_a,piVar4,iVar6);
      iVar3 = (int)((ulong)local_8 >> 0x10);
      ((int *)local_8)[3] = (int)piVar4;
      ((int *)local_8)[4] = iVar2;
      UTARI2_0002(local_10,piVar4,iVar2);
      iVar2 = (int)((ulong)local_8 >> 0x10);
      ((int *)local_8)[5] = (int)piVar4;
      ((int *)local_8)[6] = iVar3;
      UTARI2_0002(local_16,piVar4,iVar3);
      iVar3 = (int)((ulong)local_8 >> 0x10);
      ((int *)local_8)[9] = (int)piVar4;
      ((int *)local_8)[10] = iVar2;
      UTARI2_0002(local_1c,piVar4,iVar2);
      uVar7 = (undefined2)((ulong)local_8 >> 0x10);
      ((int *)local_8)[0xb] = (int)piVar4;
      ((int *)local_8)[0xc] = iVar3;
      UTARI2_0002(local_22,piVar4,iVar3);
      uVar8 = (undefined2)((ulong)local_8 >> 0x10);
      piVar5 = (int *)local_8;
      *(undefined2 *)((int)piVar5 + 0xe9) = piVar4;
      *(undefined2 *)((int)piVar5 + 0xeb) = uVar7;
      *(undefined1 *)(piVar5 + 0x8c) = 0xff;
      iVar2 = 2;
    }
    else {
      iVar2 = -0x179;
    }
  }
  return iVar2;
}


// ---- FUN_0049_0196 @ 0049:0196

undefined2 FUN_0049_0196(undefined4 param_1)

{
  undefined4 uVar1;
  undefined4 uVar2;
  uint uVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  undefined1 local_a [4];
  int local_6;
  undefined2 uStack_4;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  uVar1 = *(undefined4 *)((int)param_1 + 2);
  uStack_4 = (undefined2)((ulong)uVar1 >> 0x10);
  local_6 = (int)uVar1;
  uVar2 = *(undefined4 *)((int)param_1 + 0xe);
  CMDL_00b4(local_a,unaff_SS,CONCAT11((char)((ulong)uVar1 >> 8),2),(int)uVar2,
            (int)((ulong)uVar2 >> 0x10));
  uVar3 = GIOL_0063(local_6 + 0x82,uStack_4,local_a._0_2_,local_a._2_2_);
  if (uVar3 < 0x8000) {
    uVar4 = 2;
  }
  else {
    uVar4 = 0xfec6;
  }
  return uVar4;
}


// ---- FUN_0049_01e8 @ 0049:01e8

int FUN_0049_01e8(undefined4 param_1,undefined4 param_2)

{
  int iVar1;
  uint uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined1 local_f [5];
  undefined1 local_a [4];
  undefined1 local_6 [4];
  
  iVar1 = PROL_0009(0x17,0xf,unaff_DS,local_f,unaff_SS,local_a,unaff_SS,(int)param_1,
                    (int)((ulong)param_1 >> 0x10));
  local_f._1_2_ = iVar1;
  uVar3 = (undefined2)param_2;
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  if (-1 < iVar1) {
    iVar1 = DEPR01_08_JAN_85_0082
                      (0x17,0x26,unaff_DS,CONCAT11((char)((uint)local_f >> 8),1),local_f,unaff_SS,
                       local_a._0_2_,local_a._2_2_,uVar3,uVar4);
    local_f._1_2_ = iVar1;
  }
  if (-1 < iVar1) {
    DEHK11_26_JUN_84_012b
              ((int)*(undefined4 *)0x462,(int)((ulong)*(undefined4 *)0x462 >> 0x10),uVar3,uVar4);
    uVar2 = SYML_0009(local_6,unaff_SS,local_f._0_2_,local_a._0_2_,local_a._2_2_);
    local_f._1_2_ = uVar2;
    if (0x7fff < uVar2) {
      return -0x1ce;
    }
    iVar1 = DECNFG_21_JUN_84_08e8(local_6._0_2_,local_6._2_2_,uVar3,uVar4);
    local_f._1_2_ = iVar1;
    uVar2 = SYSL_0090(local_6._0_2_,local_6._2_2_);
    if ((int)local_f._1_2_ < 0) {
      return local_f._1_2_;
    }
    if (0x7fff < uVar2) {
      return -0x136;
    }
  }
  return 2;
}


// ---- FUN_0049_02a3 @ 0049:02a3

undefined2 FUN_0049_02a3(undefined4 param_1)

{
  int iVar1;
  uint uVar2;
  uint uVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  byte bVar6;
  undefined1 local_a [4];
  undefined4 local_6;
  
  bVar6 = 0;
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  iVar1 = CMDL_00c6(1,5,(int)*(undefined4 *)(iVar4 + 0xe),
                    (int)((ulong)*(undefined4 *)(iVar4 + 0xe) >> 0x10));
  if ((((uint)bVar6 << 7 | iVar1 << 8) & 0x100) == 0) {
    local_6 = 0;
  }
  else {
    CMDL_00bd(&local_6,unaff_SS,5,(int)*(undefined4 *)(iVar4 + 0xe),
              (int)((ulong)*(undefined4 *)(iVar4 + 0xe) >> 0x10));
  }
  uVar2 = PROL_0000((int)local_6,(int)((ulong)local_6 >> 0x10),local_a,unaff_SS,
                    (int)*(undefined4 *)(iVar4 + 0xe),
                    (int)((ulong)*(undefined4 *)(iVar4 + 0xe) >> 0x10));
  if (uVar2 < 0x8000) {
    uVar2 = FUN_0049_01e8(local_a._0_2_,local_a._2_2_,iVar4,uVar5);
    uVar3 = PROL_0012(local_a._0_2_,local_a._2_2_);
    if (uVar2 < 0x8000) {
      if (0x7fff < uVar3) {
        return 0xfd92;
      }
    }
    else {
      DEHK07_31_OCT_83_0002(uVar2,iVar4,uVar5);
    }
    uVar5 = 2;
  }
  else {
    uVar5 = 0xfd93;
  }
  return uVar5;
}


// ---- FUN_0049_034f @ 0049:034f

int FUN_0049_034f(undefined4 param_1)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 unaff_DS;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  *(undefined2 *)(iVar2 + 0xb6) = 0x15;
  *(undefined2 *)(iVar2 + 0xb8) = 0;
  *(undefined2 *)(iVar2 + 0xba) = 0;
  iVar1 = DECNFG_21_JUN_84_0239(iVar2 + 0xbe,uVar3,0x57,0x3d,unaff_DS,iVar2,uVar3);
  if (-1 < iVar1) {
    *(undefined2 *)(iVar2 + 0xc0) = *(undefined2 *)(iVar2 + 0xbe);
    *(undefined2 *)(iVar2 + 0xc2) = (int)(0xffff / (ulong)*(uint *)(iVar2 + 0xb6));
    *(undefined2 *)(iVar2 + 0xa2) = 0x10;
    *(undefined2 *)(iVar2 + 0xa4) = 0;
    *(undefined2 *)(iVar2 + 0xa6) = 0;
    iVar1 = DECNFG_21_JUN_84_0239(iVar2 + 0xaa,uVar3,0x57,0x4c,unaff_DS,iVar2,uVar3);
    if (-1 < iVar1) {
      *(undefined2 *)(iVar2 + 0xac) = *(undefined2 *)(iVar2 + 0xaa);
      *(undefined2 *)(iVar2 + 0xae) = (int)(0xffff / (ulong)*(uint *)(iVar2 + 0xa2));
      iVar1 = 2;
    }
  }
  return iVar1;
}


// ---- FUN_0049_0412 @ 0049:0412

int FUN_0049_0412(undefined4 param_1)

{
  byte *pbVar1;
  int iVar2;
  undefined2 uVar3;
  int iVar4;
  int iVar5;
  undefined1 uVar6;
  undefined2 uVar7;
  undefined2 unaff_DS;
  byte bVar8;
  bool bVar9;
  bool bVar10;
  bool bVar11;
  
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  pbVar1 = (byte *)*(undefined4 *)(iVar5 + 2);
  iVar4 = iVar5;
  iVar2 = DECNFG_21_JUN_84_0239(iVar5 + 0x122,uVar7,0x57,0x5b,unaff_DS,iVar5,uVar7);
  bVar11 = SBORROW2(iVar2,-1);
  bVar10 = iVar2 + 1 < 0;
  bVar9 = iVar2 == -1;
  if (-1 < iVar2) {
    if (*(int *)(iVar5 + 0x122) == 0) {
      *(undefined2 *)(iVar5 + 0x122) = 0x40;
    }
    if ((*pbVar1 & 1) == 0) {
      uVar3 = 0x79;
    }
    else {
      uVar3 = 0x6a;
    }
    iVar4 = iVar5;
    iVar2 = DECNFG_21_JUN_84_0239(iVar5 + 0x11a,uVar7,0x57,uVar3,unaff_DS,iVar5,uVar7);
    bVar11 = SBORROW2(iVar2,-1);
    bVar10 = iVar2 + 1 < 0;
    bVar9 = iVar2 == -1;
  }
  do {
    uVar6 = (undefined1)((uint)iVar4 >> 8);
    if (bVar9 || bVar11 != bVar10) goto LAB_0049_04f3;
    if ((*pbVar1 & 1) == 0) {
      uVar3 = 0x97;
    }
    else {
      uVar3 = 0x88;
    }
    iVar4 = iVar5;
    iVar2 = DECNFG_21_JUN_84_0239(iVar5 + 0x11c,uVar7,0x57,uVar3,unaff_DS,iVar5,uVar7);
    bVar11 = SBORROW2(iVar2,-1);
    bVar10 = iVar2 + 1 < 0;
    bVar9 = iVar2 == -1;
  } while (iVar2 < 0);
  iVar4 = iVar5;
  iVar2 = DECNFG_21_JUN_84_0239(iVar5 + 0x11e,uVar7,0x57,0xa6,unaff_DS,iVar5,uVar7);
  uVar6 = (undefined1)((uint)iVar4 >> 8);
  bVar11 = SBORROW2(iVar2,-1);
  bVar10 = iVar2 + 1 < 0;
  bVar9 = iVar2 == -1;
LAB_0049_04f3:
  if (!bVar9 && bVar11 == bVar10) {
    iVar2 = DECNFG_21_JUN_84_0239
                      (iVar5 + 0x120,uVar7,CONCAT11(uVar6,0x57),0xb5,unaff_DS,iVar5,uVar7);
    if (-1 < iVar2) {
      if ((*(uint *)(iVar5 + 0x11a) < *(uint *)(iVar5 + 0x11e)) ||
         (bVar8 = *(uint *)(iVar5 + 0x11c) < *(uint *)(iVar5 + 0x120), (bool)bVar8)) {
        iVar2 = -0x25a;
      }
      else {
        iVar4 = DEDSTB_11_FEB_85_0192(iVar2);
        if ((((uint)bVar8 << 7 | iVar4 << 8) & 0x100) == 0) {
          uVar3 = 0xd3;
        }
        else {
          uVar3 = 0xc4;
        }
        iVar2 = DECNFG_21_JUN_84_0239(iVar5 + 0x124,uVar7,0x57,uVar3,unaff_DS,iVar5,uVar7);
        if (-1 < iVar2) {
          iVar2 = 2;
        }
      }
    }
  }
  return iVar2;
}


// ---- FUN_0049_0575 @ 0049:0575

undefined2 FUN_0049_0575(undefined4 param_1)

{
  undefined1 *puVar1;
  char cVar2;
  int iVar3;
  uint uVar4;
  undefined1 *puVar5;
  undefined2 uVar6;
  undefined2 unaff_DS;
  
  puVar1 = (undefined1 *)*(undefined4 *)((int)param_1 + 2);
  uVar6 = (undefined2)((ulong)puVar1 >> 0x10);
  puVar5 = (undefined1 *)puVar1;
  iVar3 = SYSL_005a(0,puVar5 + 0x4a,uVar6);
  if (((-1 < iVar3) && (iVar3 = SYSL_005a(0,puVar5 + 0x4e,uVar6), -1 < iVar3)) &&
     (uVar4 = SYSL_005a(0,puVar5 + 0x50,uVar6), uVar4 < 0x8000)) {
    *(undefined2 *)(puVar5 + 0x52) = *(undefined2 *)*(undefined4 *)0x45a;
    *(undefined2 *)(puVar5 + 0x54) = 0;
    *(undefined2 *)(puVar5 + 0x56) = *(undefined2 *)*(undefined4 *)0x45e;
    puVar5[0x58] = 1;
    puVar5[0x59] = 0;
    cVar2 = DEDSTB_11_FEB_85_0192(uVar4);
    if (cVar2 == -1) {
      *puVar1 = 0xff;
    }
    else {
      *puVar1 = 0;
    }
    puVar5[1] = 0xff;
    puVar5[2] = 0xff;
    puVar5[4] = 0xff;
    puVar5[0x13] = 0;
    *(undefined2 *)(puVar5 + 0x14) = 0;
    *(undefined2 *)(puVar5 + 0x16) = 0;
    *(undefined2 *)(puVar5 + 0x2a) = 0;
    *(undefined2 *)(puVar5 + 0x2c) = 0;
    *(undefined2 *)(puVar5 + 0x2e) = 0;
    *(undefined2 *)(puVar5 + 0x30) = 0;
    *(undefined2 *)(puVar5 + 0x32) = 0;
    *(undefined2 *)(puVar5 + 0x34) = 0;
    *(undefined2 *)(puVar5 + 0x36) = 0;
    *(undefined2 *)(puVar5 + 0x38) = 0;
    *(undefined2 *)(puVar5 + 0x3a) = 0;
    *(undefined2 *)(puVar5 + 0x3c) = 0;
    *(undefined2 *)(puVar5 + 0x3e) = 0;
    *(undefined2 *)(puVar5 + 0x40) = 0;
    *(undefined2 *)(puVar5 + 0x42) = 0;
    *(undefined2 *)(puVar5 + 0x44) = 0;
    *(undefined2 *)(puVar5 + 0x46) = 0;
    *(undefined2 *)(puVar5 + 0x48) = 0;
    *(undefined2 *)(puVar5 + 0xb) = 0;
    *(undefined2 *)(puVar5 + 0xd) = 0;
    *(undefined2 *)(puVar5 + 0xf) = 0;
    *(undefined2 *)(puVar5 + 0x11) = 0;
    return 2;
  }
  return 0xfe75;
}


// ---- FUN_0049_06a7 @ 0049:06a7

undefined2 FUN_0049_06a7(undefined1 *param_1)

{
  undefined1 *puVar1;
  int iVar2;
  undefined1 *puVar3;
  undefined2 uVar4;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  puVar3 = (undefined1 *)param_1;
  for (iVar2 = 0x1a; iVar2 != 0; iVar2 = iVar2 + -1) {
    puVar1 = puVar3;
    puVar3 = puVar3 + 1;
    *puVar1 = 0;
  }
  puVar3 = (undefined1 *)param_1 + 5;
  for (iVar2 = 0xe; iVar2 != 0; iVar2 = iVar2 + -1) {
    puVar1 = puVar3;
    puVar3 = puVar3 + 1;
    *puVar1 = 0xff;
  }
  return 2;
}


// ---- FUN_0049_06ca @ 0049:06ca

int FUN_0049_06ca(undefined4 param_1)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  iVar1 = FUN_0049_034f(iVar2,uVar3);
  if (-1 < iVar1) {
    iVar1 = FUN_0049_0575(iVar2,uVar3);
    if (-1 < iVar1) {
      iVar1 = FUN_0049_06a7((int)*(undefined4 *)(iVar2 + 0xe9),
                            (int)((ulong)*(undefined4 *)(iVar2 + 0xe9) >> 0x10));
      if (-1 < iVar1) {
        iVar1 = FUN_0049_0412(iVar2,uVar3);
        if (-1 < iVar1) {
          iVar1 = 2;
        }
      }
    }
  }
  return iVar1;
}


// ---- FUN_0049_071c @ 0049:071c

uint FUN_0049_071c(undefined2 param_1,undefined2 param_2,undefined4 param_3)

{
  byte *pbVar1;
  uint uVar2;
  int iVar3;
  undefined2 uVar4;
  char local_1a;
  char local_18;
  int iStack_16;
  
  uVar4 = (undefined2)((ulong)param_3 >> 0x10);
  uVar2 = DECOLR_03_AUG_83_0b14();
  if (-1 < (int)uVar2) {
    pbVar1 = (byte *)*(undefined4 *)((int)param_3 + 2);
    uVar2 = DELOAD_03_FEB_85_0333();
    if (uVar2 < 0x8000) {
      DEHK11_26_JUN_84_012b();
      iVar3 = PROL_0009();
      if ((iVar3 < 0) || (uVar2 = DEPR01_08_JAN_85_0082(), 0x7fff < uVar2)) {
        uVar2 = 0xfe3e;
      }
      else {
        uVar2 = DELOAD_03_FEB_85_03b3();
        if (uVar2 < 0x8000) {
          iVar3 = PROL_0009();
          if ((iVar3 < 0) || (uVar2 = DEPR01_08_JAN_85_0082(), 0x7fff < uVar2)) {
            uVar2 = 0xfe3d;
          }
          else {
            uVar2 = DELOAD_03_FEB_85_03b3();
            if (uVar2 < 0x8000) {
              iVar3 = PROL_0009();
              if ((iVar3 < 0) || (uVar2 = DEPR01_08_JAN_85_0082(), 0x7fff < uVar2)) {
                uVar2 = 0xfe3c;
              }
              else {
                uVar2 = DELOAD_03_FEB_85_03b3();
                if (uVar2 < 0x8000) {
                  uVar2 = DELOAD_03_FEB_85_09b0();
                  if ((-1 < (int)uVar2) &&
                     (((iVar3 = PROL_0009(), iVar3 != 2 ||
                       (iVar3 = DEPR01_08_JAN_85_0082(), iVar3 < 2)) ||
                      (uVar2 = DEDEVI_07_MAR_84_02b0(), -1 < (int)uVar2)))) {
                    DEHK11_26_JUN_84_012b();
                    iVar3 = PROL_0009();
                    if (((iVar3 == 2) && (iVar3 = DEPR01_08_JAN_85_0082(), iVar3 == 2)) &&
                       (uVar2 = LBUUT0_03a5(), 0x7fff < uVar2)) {
                      uVar2 = 0xfe91;
                    }
                    else {
                      DEHK11_26_JUN_84_012b();
                      iVar3 = PROL_0009();
                      if ((iVar3 < 0) || (uVar2 = DEPR01_08_JAN_85_0082(), 0x7fff < uVar2)) {
                        uVar2 = 0xfe39;
                      }
                      else {
                        uVar2 = SYML_0009();
                        if (uVar2 < 0x8000) {
                          iVar3 = PROL_0009();
                          if ((iVar3 < 0) || (uVar2 = DEPR01_08_JAN_85_0082(), 0x7fff < uVar2)) {
                            uVar2 = 0xfe38;
                          }
                          else {
                            uVar2 = SYML_0009();
                            if (uVar2 < 0x8000) {
                              iVar3 = PROL_0009();
                              if (((iVar3 == 2) && (iVar3 = DEPR01_08_JAN_85_0082(), iVar3 == 2)) &&
                                 (uVar2 = SYML_0009(), 0x7fff < uVar2)) {
                                uVar2 = 0xfe33;
                              }
                              else {
                                iVar3 = DECNFG_21_JUN_84_0239();
                                if ((1 < iVar3) && (local_18 == -1)) {
                                  if ((*pbVar1 & 1) == 0) {
                                    iVar3 = PROL_0009();
                                  }
                                  else {
                                    iVar3 = PROL_0009();
                                  }
                                  if (iVar3 == 2) {
                                    DEPR01_08_JAN_85_0082();
                                  }
                                }
                                uVar2 = DEMENI_20_APR_84_0002();
                                if (uVar2 < 0x8000) {
                                  uVar2 = DECNFG_21_JUN_84_0239();
                                  if (0x7fff < uVar2) {
                                    local_1a = '\0';
                                  }
                                  if (local_1a == -1) {
                                    if ((*pbVar1 & 1) == 0) {
                                      iStack_16 = PROL_0009();
                                    }
                                    else {
                                      iStack_16 = PROL_0009();
                                    }
                                    if (iStack_16 == 2) {
                                      iStack_16 = DEPR01_08_JAN_85_0082();
                                    }
                                    if ((iStack_16 == 2) && (uVar2 = LBUUT0_03a5(), 0x7fff < uVar2))
                                    {
                                      return 0xfde2;
                                    }
                                  }
                                  if (*(char *)((int)param_3 + 0xe8) != '\0') {
                                    uVar2 = DECOLR_03_AUG_83_07cb();
                                    if ((int)uVar2 < 0) {
                                      return uVar2;
                                    }
                                    uVar2 = PROL_0009();
                                    if (-1 < (int)uVar2) {
                                      uVar2 = DEPR01_08_JAN_85_0082();
                                    }
                                    if (uVar2 < 0x8000) {
                                      uVar2 = SYML_0009();
                                      if (0x7fff < uVar2) {
                                        return 0xfe10;
                                      }
                                      iVar3 = PROL_0009();
                                      if ((iVar3 == 2) &&
                                         (iVar3 = DEPR01_08_JAN_85_0082(), iVar3 == 2)) {
                                        uVar2 = SYML_0009();
                                        if (0x7fff < uVar2) {
                                          return 0xfe03;
                                        }
                                        uVar2 = DECOLR_03_AUG_83_0862();
                                        if ((int)uVar2 < 0) {
                                          return uVar2;
                                        }
                                      }
                                    }
                                  }
                                  uVar2 = 2;
                                }
                              }
                            }
                            else {
                              uVar2 = 0xfe34;
                            }
                          }
                        }
                        else {
                          uVar2 = 0xfe35;
                        }
                      }
                    }
                  }
                }
                else {
                  uVar2 = 0xfe40;
                }
              }
            }
            else {
              uVar2 = 0xfe41;
            }
          }
        }
        else {
          uVar2 = 0xfe42;
        }
      }
    }
    else {
      uVar2 = 0xfe79;
    }
  }
  return uVar2;
}


// ---- FUN_0049_0e0e @ 0049:0e0e

uint FUN_0049_0e0e(undefined4 param_1,uint *param_2,undefined1 *param_3,byte *param_4)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  byte *pbVar3;
  byte bVar4;
  uint uVar5;
  int iVar6;
  undefined1 extraout_DH;
  byte *pbVar7;
  undefined1 *puVar8;
  undefined1 *puVar9;
  undefined1 *puVar10;
  byte *pbVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  bool bVar14;
  char local_21;
  uint local_20;
  undefined1 *local_1e;
  undefined2 local_1a;
  undefined1 *local_16;
  undefined4 local_12;
  undefined1 local_e [4];
  char *local_a;
  undefined4 *local_6;
  
  uVar12 = (undefined2)((ulong)param_4 >> 0x10);
  pbVar7 = (byte *)param_4;
  local_a = *(char **)(pbVar7 + 2);
  local_6 = *(undefined4 **)(pbVar7 + 0x1a);
  local_20 = DECNFG_21_JUN_84_0239(&local_21,unaff_SS,0x342,0x366,unaff_DS,pbVar7,uVar12);
  if (0x7fff < local_20) {
    return local_20;
  }
  if (local_21 == -1) {
    CMDL_0087();
    local_12 = (byte *)CONCAT22(uVar12,pbVar7);
    if ((byte)(*pbVar7 + 0x12) < 0x51) {
      if (*local_a == -1) {
        local_16 = (undefined1 *)0x375;
        local_1a = 0x381;
        local_1e = (undefined1 *)0x38d;
      }
      else {
        local_16 = (undefined1 *)0x399;
        local_1a = 0x3a5;
        local_1e = (undefined1 *)0x3b1;
      }
      puVar8 = (undefined1 *)0x3bd;
      uVar13 = (undefined2)((ulong)param_3 >> 0x10);
      puVar10 = (undefined1 *)param_3;
      puVar9 = puVar10;
      for (iVar6 = 6; iVar6 != 0; iVar6 = iVar6 + -1) {
        puVar2 = puVar9;
        puVar9 = puVar9 + 1;
        puVar1 = puVar8;
        puVar8 = puVar8 + 1;
        *puVar2 = *puVar1;
      }
      pbVar11 = puVar10 + 6;
      for (uVar5 = (uint)*local_12; pbVar7 = pbVar7 + 1, uVar5 != 0; uVar5 = uVar5 - 1) {
        pbVar3 = pbVar11;
        pbVar11 = pbVar11 + 1;
        *pbVar3 = *pbVar7;
      }
      puVar8 = puVar10 + (byte)(*local_12 + 6);
      for (iVar6 = 0xc; iVar6 != 0; iVar6 = iVar6 + -1) {
        puVar2 = puVar8;
        puVar8 = puVar8 + 1;
        puVar1 = local_16;
        local_16 = local_16 + 1;
        *puVar2 = *puVar1;
      }
      iVar6 = CMDL_007e(local_e,unaff_SS,*local_12 + 0x12,puVar10,uVar13,2);
      if (iVar6 < 0) {
LAB_0049_0f90:
        if (-1 < iVar6) {
          local_20 = FILEL_00ea(local_1a,unaff_DS,local_e._0_2_ + 4,local_e._2_2_,(int)*local_6,
                                (int)((ulong)*local_6 >> 0x10));
          if (((0x7fff < local_20) && (local_20 != 0xfed6)) && (local_20 != 0xfed5)) {
            bVar14 = local_20 == 0xfedb;
            goto LAB_0049_0fc1;
          }
          goto LAB_0049_0fc3;
        }
      }
      else {
        local_20 = FILEL_00d8(local_e._0_2_ + 4,local_e._2_2_,(int)*local_6,
                              (int)((ulong)*local_6 >> 0x10));
        if ((((local_20 < 0x8000) || (local_20 == 0xfed6)) || (local_20 == 0xfed5)) ||
           (bVar14 = false, local_20 == 0xfedb)) {
          puVar8 = puVar10 + (byte)(*local_12 + 6);
          puVar9 = local_1e;
          for (iVar6 = 0xc; iVar6 != 0; iVar6 = iVar6 + -1) {
            puVar2 = puVar8;
            puVar8 = puVar8 + 1;
            puVar1 = puVar9;
            puVar9 = puVar9 + 1;
            *puVar2 = *puVar1;
          }
          bVar4 = *local_12;
          *param_2 = (uint)(byte)(bVar4 + 0x12);
          iVar6 = CMDL_007e(local_e,unaff_SS,(uint)(byte)(bVar4 + 0x12),puVar10,uVar13,
                            CONCAT11(extraout_DH,2));
          goto LAB_0049_0f90;
        }
LAB_0049_0fc1:
        if (bVar14) {
LAB_0049_0fc3:
          iVar6 = FILEL_00ab(0xeee,0xff00,0xffff,local_e._0_2_ + 4,local_e._2_2_,(int)*local_6,
                             (int)((ulong)*local_6 >> 0x10));
          if ((-1 < iVar6) &&
             (uVar5 = FILEL_00bd((int)param_1,(int)((ulong)param_1 >> 0x10),1,local_e._0_2_ + 4,
                                 local_e._2_2_,(int)*local_6,(int)((ulong)*local_6 >> 0x10)),
             uVar5 < 0x8000)) goto LAB_0049_1010;
        }
      }
    }
    uVar5 = 0xfe21;
  }
  else {
LAB_0049_1010:
    uVar5 = 2;
  }
  return uVar5;
}


// ---- FUN_0049_1019 @ 0049:1019

undefined2
FUN_0049_1019(undefined2 *param_1,undefined2 *param_2,undefined4 param_3,undefined4 param_4)

{
  undefined4 uVar1;
  int iVar2;
  uint uVar3;
  undefined2 *puVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  undefined4 local_a;
  undefined4 *local_6;
  
  uVar5 = (undefined2)((ulong)param_4 >> 0x10);
  local_6 = (undefined4 *)*(undefined4 *)((int)param_4 + 0x1a);
  local_a = 0;
  uVar1 = *(undefined4 *)((int)param_4 + 0xe);
  CMDL_00bd(&local_a,unaff_SS,6,(int)uVar1,(int)((ulong)uVar1 >> 0x10));
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  puVar4 = (undefined2 *)param_1;
  iVar2 = FILEL_00bd(puVar4,uVar5,1,(int)local_a,(int)((ulong)local_a >> 0x10),(int)*local_6,
                     (int)((ulong)*local_6 >> 0x10));
  if (iVar2 < 2) {
    iVar2 = FILEL_00ab(0xeee,0xff00,0xffff,(int)local_a,(int)((ulong)local_a >> 0x10),(int)*local_6,
                       (int)((ulong)*local_6 >> 0x10));
    if ((iVar2 < 0) ||
       (uVar3 = FILEL_00bd(puVar4,uVar5,1,(int)local_a,(int)((ulong)local_a >> 0x10),(int)*local_6,
                           (int)((ulong)*local_6 >> 0x10)), 0x7fff < uVar3)) {
      return 0xfe21;
    }
  }
  else {
    uVar3 = FILEL_005a(0,0,*param_1,puVar4[1],(int)*local_6,(int)((ulong)*local_6 >> 0x10));
    if (0x7fff < uVar3) {
      return 0xfed4;
    }
  }
  *param_2 = 0x50;
  UTPORT_0002((undefined2 *)param_2,(int)((ulong)param_2 >> 0x10),(int)param_3,
              (int)((ulong)param_3 >> 0x10),(int)local_a,(int)((ulong)local_a >> 0x10));
  return 2;
}


// ---- FUN_0049_10ff @ 0049:10ff

int FUN_0049_10ff(undefined4 param_1)

{
  char cVar1;
  char *pcVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined1 local_5e [80];
  int local_e;
  int local_c;
  int local_a;
  int local_8;
  char *local_6;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  local_6 = (char *)*(undefined4 *)(iVar3 + 2);
  uVar5 = (undefined2)((ulong)local_6 >> 0x10);
  pcVar2 = (char *)local_6;
  (pcVar2 + 0x9a)[0] = '\0';
  (pcVar2 + 0x9a)[1] = '\0';
  (pcVar2 + 0x9c)[0] = '\0';
  (pcVar2 + 0x9c)[1] = '\0';
  (pcVar2 + 0x9e)[0] = '\0';
  (pcVar2 + 0x9e)[1] = '\0';
  (pcVar2 + 0xa0)[0] = '\0';
  (pcVar2 + 0xa0)[1] = '\0';
  (pcVar2 + 0xa2)[0] = '\0';
  (pcVar2 + 0xa2)[1] = '\0';
  (pcVar2 + 0xa4)[0] = '\0';
  (pcVar2 + 0xa4)[1] = '\0';
  (pcVar2 + 0xa6)[0] = '\0';
  (pcVar2 + 0xa6)[1] = '\0';
  (pcVar2 + 0xa8)[0] = '\0';
  (pcVar2 + 0xa8)[1] = '\0';
  (pcVar2 + 0xaa)[0] = '\0';
  (pcVar2 + 0xaa)[1] = '\0';
  local_8 = 0;
  local_c = 0;
  local_a = 0;
  cVar1 = CMDL_00c6(1,6,(int)*(undefined4 *)(iVar3 + 0xe),
                    (int)((ulong)*(undefined4 *)(iVar3 + 0xe) >> 0x10));
  if ((cVar1 == -1) && (*local_6 == -1)) {
    local_e = FUN_0049_1019(&local_c,unaff_SS,&local_8,unaff_SS,local_5e,unaff_SS,iVar3,uVar4);
  }
  else {
    local_e = FUN_0049_0e0e(&local_c,unaff_SS,&local_8,unaff_SS,local_5e,unaff_SS,iVar3,uVar4);
  }
  if (-1 < local_e) {
    if (local_a != 0 || local_c != 0) {
      if (local_8 != 0) {
        UTIO_002e((int)*(undefined4 *)((char *)local_6 + 0x6a),
                  (int)((ulong)*(undefined4 *)((char *)local_6 + 0x6a) >> 0x10));
        UTIO_0002(0x10,0x3c3,unaff_DS,(int)*(undefined4 *)((char *)local_6 + 0x6a),
                  (int)((ulong)*(undefined4 *)((char *)local_6 + 0x6a) >> 0x10));
        UTIO_0002(local_8,local_5e,unaff_SS,(int)*(undefined4 *)((char *)local_6 + 0x6a),
                  (int)((ulong)*(undefined4 *)((char *)local_6 + 0x6a) >> 0x10));
      }
      uVar4 = (undefined2)((ulong)local_6 >> 0x10);
      *(int *)((char *)local_6 + 0x9a) = local_c;
      *(int *)((char *)local_6 + 0x9c) = local_a;
    }
    local_e = 2;
  }
  return local_e;
}


// ---- FUN_0049_1211 @ 0049:1211

int FUN_0049_1211(undefined4 param_1)

{
  int iVar1;
  uint uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  byte bVar5;
  undefined1 local_12 [4];
  undefined1 local_e [4];
  undefined4 local_a;
  int local_6;
  undefined2 uStack_4;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  uStack_4 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 2) >> 0x10);
  local_6 = (int)*(undefined4 *)(iVar3 + 2);
  *(undefined2 *)(local_6 + 0x66) = 0;
  *(undefined2 *)(local_6 + 0x68) = 0;
  *(undefined2 *)(local_6 + 0x6a) = 0;
  *(undefined2 *)(local_6 + 0x6c) = 0;
  *(undefined2 *)(local_6 + 0x6e) = 0;
  *(undefined2 *)(local_6 + 0x70) = 0;
  *(undefined2 *)(local_6 + 0x72) = 0;
  *(undefined2 *)(local_6 + 0x74) = 0;
  *(undefined2 *)(local_6 + 0x76) = 0;
  *(undefined2 *)(local_6 + 0x78) = 0;
  *(undefined2 *)(local_6 + 0x7a) = 0;
  *(undefined2 *)(local_6 + 0x7c) = 0;
  *(undefined2 *)(local_6 + 0x96) = 0;
  *(undefined2 *)(local_6 + 0x98) = 0;
  *(undefined2 *)(local_6 + 0x9a) = 0;
  *(undefined2 *)(local_6 + 0x9c) = 0;
  *(undefined2 *)(local_6 + 0x9e) = 0;
  *(undefined2 *)(local_6 + 0xa0) = 0;
  iVar1 = CMDL_00e1(0,0,0,0,0,0,0xfffe,0,0,0,(int)*(undefined4 *)(iVar3 + 0x16),
                    (int)((ulong)*(undefined4 *)(iVar3 + 0x16) >> 0x10),local_6 + 0x66,uStack_4,
                    (int)*(undefined4 *)(iVar3 + 0xe),
                    (int)((ulong)*(undefined4 *)(iVar3 + 0xe) >> 0x10));
  if (-1 < iVar1) {
    CMDL_00b4(local_12,unaff_SS,1,(int)*(undefined4 *)(iVar3 + 0xe),
              (int)((ulong)*(undefined4 *)(iVar3 + 0xe) >> 0x10));
    uVar2 = GIOL_0063(local_6 + 0x6a,uStack_4,local_12._0_2_,local_12._2_2_);
    bVar5 = 0;
    if (uVar2 < 0x8000) {
      *(undefined1 *)(local_6 + 0xac) = 0;
      iVar1 = CMDL_00c6(1,1,(int)*(undefined4 *)(iVar3 + 0xe),
                        (int)((ulong)*(undefined4 *)(iVar3 + 0xe) >> 0x10));
      if ((((uint)bVar5 << 7 | iVar1 << 8) & 0x100) != 0) {
        *(undefined1 *)(local_6 + 0xac) = 0xff;
      }
      uVar2 = FUN_0049_10ff(iVar3,uVar4);
      if (0x7fff < uVar2) {
        *(undefined2 *)(local_6 + 0x9a) = 0;
        *(undefined2 *)(local_6 + 0x9c) = 0;
        *(undefined2 *)(local_6 + 0x9e) = 0;
        *(undefined2 *)(local_6 + 0xa0) = 0;
        DEHK07_31_OCT_83_0002(uVar2,iVar3,uVar4);
      }
      uVar2 = DBXL_0024(local_6 + 0x6e,uStack_4,4,(int)*(undefined4 *)(iVar3 + 0xe),
                        (int)((ulong)*(undefined4 *)(iVar3 + 0xe) >> 0x10));
      bVar5 = 0;
      if (0x7fff < uVar2) {
        *(undefined2 *)(local_6 + 0x6e) = 0;
        *(undefined2 *)(local_6 + 0x70) = 0;
        return -0x11e;
      }
      iVar1 = CMDL_00c6(1,5,(int)*(undefined4 *)(iVar3 + 0xe),
                        (int)((ulong)*(undefined4 *)(iVar3 + 0xe) >> 0x10));
      if ((((uint)bVar5 << 7 | iVar1 << 8) & 0x100) == 0) {
        local_a = 0;
      }
      else {
        CMDL_00bd(&local_a,unaff_SS,5,(int)*(undefined4 *)(iVar3 + 0xe),
                  (int)((ulong)*(undefined4 *)(iVar3 + 0xe) >> 0x10));
      }
      uVar2 = PROL_0000((int)local_a,(int)((ulong)local_a >> 0x10),local_e,unaff_SS,
                        (int)*(undefined4 *)(iVar3 + 0xe),
                        (int)((ulong)*(undefined4 *)(iVar3 + 0xe) >> 0x10));
      if (0x7fff < uVar2) {
        return -0x26d;
      }
      iVar1 = FUN_0049_071c(local_e._0_2_,local_e._2_2_,iVar3,uVar4);
      uVar2 = PROL_0012(local_e._0_2_,local_e._2_2_);
      if (iVar1 < 0) {
        return iVar1;
      }
      if (0x7fff < uVar2) {
        return -0x26e;
      }
      return 2;
    }
  }
  return -0x13a;
}


// ---- FUN_0049_1416 @ 0049:1416

int FUN_0049_1416(undefined4 param_1)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  int iVar3;
  uint uVar4;
  int iVar5;
  undefined1 *puVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  int local_c;
  int local_a;
  int local_8 [3];
  
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  iVar3 = DECNFG_21_JUN_84_0239(local_8,unaff_SS,0x357,0x3d3,unaff_DS,iVar5,uVar7);
  if (iVar3 < 0) goto LAB_0049_14b9;
  iVar3 = SYSL_0087(0,local_8[0],0,iVar5 + 0x42,uVar7);
  if (iVar3 < 0) goto LAB_0049_149a;
  iVar3 = DECNFG_21_JUN_84_0239(&local_a,unaff_SS,0x357,0x3e2,unaff_DS,iVar5,uVar7);
  do {
    if (iVar3 < 0) {
      return iVar3;
    }
    iVar3 = SYSL_0087(0,local_a,0,iVar5 + 0x4c,uVar7);
LAB_0049_149a:
    if (iVar3 < 0) goto LAB_0049_14dc;
    iVar3 = DECNFG_21_JUN_84_0239(&local_c,unaff_SS,0x357,0x3f1,unaff_DS,iVar5,uVar7);
LAB_0049_14b9:
  } while (iVar3 < 0);
  uVar4 = SYSL_0087(0,local_c,0,iVar5 + 0x56,uVar7);
  if (uVar4 < 0x8000) {
    puVar2 = (undefined1 *)*(undefined4 *)(iVar5 + 0x42);
    puVar6 = (undefined1 *)puVar2;
    for (iVar3 = local_8[0]; iVar3 != 0; iVar3 = iVar3 + -1) {
      puVar1 = puVar6;
      puVar6 = puVar6 + 1;
      *puVar1 = 0;
    }
    *(int *)((int)*(undefined4 *)(iVar5 + 0x42) + 9) = local_8[0];
    puVar2 = (undefined1 *)*(undefined4 *)(iVar5 + 0x4c);
    puVar6 = (undefined1 *)puVar2;
    for (iVar3 = local_a; iVar3 != 0; iVar3 = iVar3 + -1) {
      puVar1 = puVar6;
      puVar6 = puVar6 + 1;
      *puVar1 = 0;
    }
    *(int *)((int)*(undefined4 *)(iVar5 + 0x4c) + 9) = local_a;
    puVar2 = (undefined1 *)*(undefined4 *)(iVar5 + 0x56);
    puVar6 = (undefined1 *)puVar2;
    for (iVar3 = local_c; iVar3 != 0; iVar3 = iVar3 + -1) {
      puVar1 = puVar6;
      puVar6 = puVar6 + 1;
      *puVar1 = 0;
    }
    *(int *)((int)*(undefined4 *)(iVar5 + 0x56) + 9) = local_c;
    iVar3 = 2;
  }
  else {
LAB_0049_14dc:
    iVar3 = -0x179;
  }
  return iVar3;
}


// ---- FUN_0049_1557 @ 0049:1557

uint FUN_0049_1557(undefined4 param_1)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined2 *puVar3;
  int *piVar4;
  uint uVar5;
  undefined2 uVar6;
  undefined1 *puVar7;
  undefined2 *puVar8;
  undefined2 *puVar9;
  int iVar10;
  int iVar11;
  undefined1 *puVar12;
  undefined2 uVar13;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  bool bVar14;
  bool bVar15;
  bool bVar16;
  undefined2 *local_3c;
  int local_38;
  undefined2 *local_36;
  undefined2 local_34;
  undefined1 local_32 [4];
  int local_2e;
  undefined1 local_2c [4];
  int local_28;
  int local_26;
  int local_24;
  undefined2 local_22;
  int local_1c;
  int local_1a;
  undefined2 local_18;
  int local_16;
  int *local_14;
  undefined2 local_12;
  int local_10;
  int local_e;
  undefined2 *local_c;
  undefined2 local_a;
  int local_8;
  char *local_6;
  
  uVar13 = (undefined2)((ulong)param_1 >> 0x10);
  iVar11 = (int)param_1;
  local_6 = (char *)*(undefined4 *)(iVar11 + 2);
  local_8 = 0x243;
  uVar5 = SYSL_0087(0,0x243,0,iVar11 + 0x1a,uVar13);
  if (-1 < (int)uVar5) {
    puVar2 = (undefined1 *)*(undefined4 *)(iVar11 + 0x1a);
    puVar12 = (undefined1 *)puVar2;
    for (iVar10 = local_8; iVar10 != 0; iVar10 = iVar10 + -1) {
      puVar1 = puVar12;
      puVar12 = puVar12 + 1;
      *puVar1 = 0;
    }
    puVar3 = (undefined2 *)*(undefined4 *)(iVar11 + 0x1a);
    local_a = (undefined2)((ulong)puVar3 >> 0x10);
    local_c = (undefined2 *)puVar3;
    *puVar3 = 0;
    local_c[1] = 0;
    uVar5 = DECNFG_21_JUN_84_0239(&local_10,unaff_SS,0x457,0x400,unaff_DS,iVar11,uVar13);
    if (0x7fff < uVar5) {
      return uVar5;
    }
    local_e = local_10 + 8;
    uVar5 = SYSL_0087(0,local_e,0,iVar11 + 0x24,uVar13);
  }
  if (-1 < (int)uVar5) {
    uVar5 = SYSL_0087(0,local_e,0,iVar11 + 0x114,uVar13);
  }
  if (0x7fff < uVar5) {
    return 0xfe87;
  }
  puVar2 = (undefined1 *)*(undefined4 *)(iVar11 + 0x114);
  puVar12 = (undefined1 *)puVar2;
  for (iVar10 = local_e; iVar10 != 0; iVar10 = iVar10 + -1) {
    puVar1 = puVar12;
    puVar12 = puVar12 + 1;
    *puVar1 = 0;
  }
  *(int *)*(undefined4 *)(iVar11 + 0x114) = local_10;
  puVar2 = (undefined1 *)*(undefined4 *)(iVar11 + 0x24);
  puVar12 = (undefined1 *)puVar2;
  for (iVar10 = local_e; iVar10 != 0; iVar10 = iVar10 + -1) {
    puVar1 = puVar12;
    puVar12 = puVar12 + 1;
    *puVar1 = 0;
  }
  piVar4 = (int *)*(undefined4 *)(iVar11 + 0x24);
  local_12 = (undefined2)((ulong)piVar4 >> 0x10);
  local_14 = (int *)piVar4;
  *piVar4 = local_10;
  if (*local_6 == -1) {
    uVar6 = 0x40f;
  }
  else {
    uVar6 = 0x41e;
  }
  uVar5 = DECNFG_21_JUN_84_0239
                    (&local_16,unaff_SS,CONCAT11((char)((uint)uVar6 >> 8),0x57),uVar6,unaff_DS,
                     iVar11,uVar13);
  if ((int)uVar5 < 0) {
    return uVar5;
  }
  uVar5 = SYSL_0087(0,local_16,0,iVar11 + 0x2e,uVar13);
  if (0x7fff < uVar5) {
    return 0xfeed;
  }
  puVar2 = (undefined1 *)*(undefined4 *)(iVar11 + 0x2e);
  puVar12 = (undefined1 *)puVar2;
  for (iVar10 = local_16; iVar10 != 0; iVar10 = iVar10 + -1) {
    puVar1 = puVar12;
    puVar12 = puVar12 + 1;
    *puVar1 = 0;
  }
  local_18 = (undefined2)((ulong)*(undefined4 *)(iVar11 + 0x2e) >> 0x10);
  local_1a = (int)*(undefined4 *)(iVar11 + 0x2e);
  *(int *)(local_1a + 9) = local_16;
  uVar5 = DECNFG_21_JUN_84_0239(&local_1c,unaff_SS,0x457,0x42d,unaff_DS,iVar11,uVar13);
  bVar16 = SBORROW2(uVar5,-1);
  bVar15 = (int)(uVar5 + 1) < 0;
  bVar14 = uVar5 == 0xffff;
  do {
    if (bVar14 || bVar16 != bVar15) {
      return uVar5;
    }
    uVar5 = SYSL_0087(0,local_1c,0,iVar11 + 0x38,uVar13);
    if (0x7fff < uVar5) {
      return 0xfe87;
    }
    local_24 = iVar11 + 0x38;
    *(int *)(iVar11 + 0x3c) = local_1c;
    *(int *)(iVar11 + 0x3e) = local_1c;
    *(undefined2 *)(iVar11 + 0x40) = 0xffff;
    puVar2 = (undefined1 *)*(undefined4 *)(iVar11 + 0x38);
    puVar12 = (undefined1 *)puVar2;
    for (iVar10 = local_1c; iVar10 != 0; iVar10 = iVar10 + -1) {
      puVar1 = puVar12;
      puVar12 = puVar12 + 1;
      *puVar1 = 0;
    }
    local_22 = uVar13;
    uVar5 = FUN_0049_1416(iVar11,uVar13);
    while( true ) {
      bVar16 = SBORROW2(uVar5,-1);
      bVar15 = (int)(uVar5 + 1) < 0;
      bVar14 = uVar5 == 0xffff;
      if ((int)uVar5 < 0) break;
      uVar5 = DEBLKU_16_FEB_83_0143(iVar11 + 0x9c,uVar13,iVar11,uVar13);
      bVar16 = SBORROW2(uVar5,-1);
      bVar15 = (int)(uVar5 + 1) < 0;
      bVar14 = uVar5 == 0xffff;
      if ((int)uVar5 < 0) break;
      uVar5 = DECNFG_21_JUN_84_0239(&local_26,unaff_SS,0x457,0x43c,unaff_DS,iVar11,uVar13);
      while (-1 < (int)uVar5) {
        local_28 = local_26 + 0xc;
        uVar5 = SYSL_0087(0,local_28,0,local_2c,unaff_SS);
        if ((int)uVar5 < 0) goto LAB_0049_1841;
        uVar6 = local_2c._2_2_;
        puVar7 = local_2c._0_2_;
        *(undefined2 *)(iVar11 + 0xed) = puVar7;
        *(undefined2 *)(iVar11 + 0xef) = uVar6;
        puVar12 = puVar7;
        for (iVar10 = local_28; iVar10 != 0; iVar10 = iVar10 + -1) {
          puVar2 = puVar12;
          puVar12 = puVar12 + 1;
          *puVar2 = 0;
        }
        *(int *)(puVar7 + 4) = local_26;
        uVar5 = DECNFG_21_JUN_84_0239(&local_26,unaff_SS,0x457,1099,unaff_DS,iVar11,uVar13);
        if (-1 < (int)uVar5) {
          local_2e = (local_26 + 0xe) * 3 + 0x10;
          uVar5 = SYSL_0087(0,local_2e,0,local_32,unaff_SS);
LAB_0049_1841:
          if (0x7fff < uVar5) {
            return 0xfe87;
          }
          uVar6 = local_32._2_2_;
          puVar8 = local_32._0_2_;
          *(undefined2 *)(iVar11 + 0xf1) = puVar8;
          *(undefined2 *)(iVar11 + 0xf3) = uVar6;
          puVar9 = puVar8;
          for (iVar10 = local_2e; iVar10 != 0; iVar10 = iVar10 + -1) {
            puVar3 = puVar9;
            puVar9 = (undefined2 *)((int)puVar9 + 1);
            *(undefined1 *)puVar3 = 0;
          }
          UTARI2_0002(0x10,puVar8,uVar6);
          local_32._0_2_[2] = puVar8;
          local_32._0_2_[3] = uVar6;
          puVar8[3] = local_26;
          *puVar8 = 0xffff;
          puVar8[1] = 0xffff;
          local_36 = puVar8;
          local_34 = uVar6;
          UTARI2_0002(local_26 + 0xe,puVar8,uVar6);
          local_32._0_2_[4] = puVar8;
          local_32._0_2_[5] = uVar6;
          puVar8[3] = local_26;
          *puVar8 = 0xffff;
          puVar8[1] = 0xffff;
          local_36 = puVar8;
          local_34 = uVar6;
          UTARI2_0002(local_26 + 0xe,puVar8,uVar6);
          local_32._0_2_[6] = puVar8;
          local_32._0_2_[7] = uVar6;
          puVar8[3] = local_26;
          *puVar8 = 0xffff;
          puVar8[1] = 0xffff;
          local_38 = 0x6a;
          local_36 = puVar8;
          local_34 = uVar6;
          uVar5 = SYSL_0087(0,0x6a,0,&local_3c,unaff_SS);
          if (uVar5 < 0x8000) {
            uVar6 = (undefined2)((ulong)local_3c >> 0x10);
            puVar9 = (undefined2 *)local_3c;
            *(undefined2 *)(iVar11 + 0xf5) = puVar9;
            *(undefined2 *)(iVar11 + 0xf7) = uVar6;
            for (; local_38 != 0; local_38 = local_38 + -1) {
              puVar3 = puVar9;
              puVar9 = (undefined2 *)((int)puVar9 + 1);
              *(undefined1 *)puVar3 = 0;
            }
            *local_3c = 0x1a;
            return 2;
          }
          return 0xfe87;
        }
      }
    }
  } while( true );
}


// ---- FUN_0049_1961 @ 0049:1961

undefined2 FUN_0049_1961(undefined4 param_1)

{
  undefined2 *puVar1;
  undefined4 uVar2;
  undefined2 *puVar3;
  int iVar4;
  uint uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)*(undefined4 *)((int)param_1 + 0x1a);
  uVar7 = (undefined2)((ulong)puVar1 >> 0x10);
  puVar3 = (undefined2 *)puVar1;
  uVar2 = *(undefined4 *)((int)param_1 + 2);
  uVar6 = (undefined2)((ulong)uVar2 >> 0x10);
  iVar4 = (int)uVar2;
  puVar3[2] = 0;
  puVar3[3] = 0;
  *(undefined2 *)(iVar4 + 0x8e) = 0;
  *(undefined2 *)(iVar4 + 0x90) = 0;
  uVar5 = FILEL_0000(puVar3,uVar7);
  if (uVar5 < 0x8000) {
    uVar6 = 2;
  }
  else {
    *puVar1 = 0;
    puVar3[1] = 0;
    uVar6 = 0xfec4;
  }
  return uVar6;
}


// ---- DEINIT_15_JAN_84_19cd @ 0049:19cd

int __stdcall16far DEINIT_15_JAN_84_19cd(undefined4 param_1,undefined4 *param_2)

{
  undefined4 uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  bool bVar4;
  bool bVar5;
  undefined1 local_15;
  int local_14;
  undefined1 local_12;
  undefined1 local_11;
  undefined2 local_10;
  undefined2 local_e;
  int local_c;
  undefined2 local_a;
  undefined4 local_8;
  
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  *(undefined2 *)param_2 = 0;
  *(undefined2 *)((int)(undefined4 *)param_2 + 2) = 0;
  local_14 = DEPUBS_10_JAN_84_0002();
  bVar4 = local_14 == 2;
  if (bVar4) {
    iVar2 = EXECL_0024();
    bVar4 = true;
    if (iVar2 == 2) goto LAB_0049_1a6d;
    local_14 = FUN_0049_0002((undefined4 *)param_2,uVar3);
    bVar4 = false;
    if (local_14 == 2) {
      iVar2 = EXECL_0024();
      bVar4 = true;
      if (iVar2 == 2) goto LAB_0049_1a8a;
      local_8 = *param_2;
      uVar3 = (undefined2)((ulong)local_8 >> 0x10);
      iVar2 = (int)local_8;
      *(undefined2 *)(iVar2 + 0xe) = (int)param_1;
      *(undefined2 *)(iVar2 + 0x10) = (int)((ulong)param_1 >> 0x10);
      local_14 = FUN_0049_0196(iVar2,uVar3);
      bVar4 = local_14 == 2;
      if (!bVar4) goto LAB_0049_1abc;
      iVar2 = EXECL_0024();
      bVar4 = true;
      if (iVar2 == 2) goto LAB_0049_1ac6;
      local_14 = DECNFG_21_JUN_84_0499((int)*param_2,(int)((ulong)*param_2 >> 0x10));
      bVar4 = local_14 == 2;
      goto LAB_0049_1a63;
    }
  }
  else {
LAB_0049_1a63:
    if (!bVar4) goto LAB_0049_1ad9;
    iVar2 = EXECL_0024();
    bVar4 = iVar2 == 2;
LAB_0049_1a6d:
    bVar5 = true;
    if (bVar4) goto LAB_0049_1ae3;
    local_14 = FUN_0049_02a3((int)*param_2,(int)((ulong)*param_2 >> 0x10));
    bVar4 = local_14 == 2;
  }
  if (!bVar4) goto LAB_0049_1ad9;
  iVar2 = EXECL_0024();
  bVar4 = iVar2 == 2;
LAB_0049_1a8a:
  do {
    bVar5 = true;
    if (bVar4) goto LAB_0049_1b00;
    local_14 = FUN_0049_06ca((int)*param_2,(int)((ulong)*param_2 >> 0x10));
    bVar4 = local_14 == 2;
    if (!bVar4) goto LAB_0049_1b13;
    iVar2 = EXECL_0024();
    bVar4 = true;
  } while (iVar2 == 2);
  local_14 = DEDEVI_07_MAR_84_0235((int)*param_2,(int)((ulong)*param_2 >> 0x10));
  bVar4 = local_14 == 2;
LAB_0049_1abc:
  if (!bVar4) goto LAB_0049_1b32;
  iVar2 = EXECL_0024();
  bVar4 = iVar2 == 2;
LAB_0049_1ac6:
  if (!bVar4) goto code_r0x00491ac8;
  goto LAB_0049_1a8a;
code_r0x00491ac8:
  local_14 = FUN_0049_1557((int)*param_2,(int)((ulong)*param_2 >> 0x10));
  bVar4 = local_14 == 2;
LAB_0049_1ad9:
  if (!bVar4) goto LAB_0049_1abc;
  iVar2 = EXECL_0024();
  bVar5 = iVar2 == 2;
LAB_0049_1ae3:
  bVar4 = true;
  if (bVar5) goto LAB_0049_1a8a;
  local_14 = FUN_0049_1961((int)*param_2,(int)((ulong)*param_2 >> 0x10));
  if (local_14 < 0) goto LAB_0049_1b75;
  iVar2 = EXECL_0024();
  bVar5 = iVar2 == 2;
LAB_0049_1b00:
  if (bVar5) goto LAB_0049_1b81;
  local_14 = FUN_0049_1211((int)*param_2,(int)((ulong)*param_2 >> 0x10));
  bVar4 = local_14 == 2;
LAB_0049_1b13:
  if (!bVar4) goto LAB_0049_1abc;
  iVar2 = EXECL_0024();
  if (iVar2 == 2) goto LAB_0049_1b81;
  local_14 = DESING_18_JAN_85_0002((int)*param_2,(int)((ulong)*param_2 >> 0x10));
  bVar4 = local_14 == 2;
LAB_0049_1b32:
  if (bVar4) {
    uVar1 = *(undefined4 *)((int)local_8 + 2);
    local_a = (undefined2)((ulong)uVar1 >> 0x10);
    local_c = (int)uVar1;
    local_12 = *(undefined1 *)(local_c + 0x58);
    local_11 = *(undefined1 *)(local_c + 0x59);
    local_10 = 0;
    local_e = 0;
    local_14 = DESCR1_06_MAR_84_05b1
                         (&local_15,unaff_SS,&local_12,unaff_SS,(int)*param_2,
                          (int)((ulong)*param_2 >> 0x10));
LAB_0049_1b75:
    if (-1 < local_14) {
      iVar2 = EXECL_0024();
      if (iVar2 == 2) {
LAB_0049_1b81:
        EXECL_002d();
        local_14 = -0x264;
      }
      else {
        local_14 = DETRAN_14_MAY_84_002a();
      }
    }
  }
  return local_14;
}


