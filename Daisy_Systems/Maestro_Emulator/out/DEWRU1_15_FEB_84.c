// ---- DEWRU1_15_FEB_84_0002 @ 00af:0002

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int __stdcall16far
DEWRU1_15_FEB_84_0002(undefined1 param_1,undefined2 *param_2,undefined1 *param_3,undefined4 param_4)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined1 *puVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined1 in_CF;
  
  uVar1 = _caseD_1c;
  *param_3 = 1;
  uVar6 = (undefined2)((ulong)param_3 >> 0x10);
  puVar4 = (undefined1 *)param_3;
  *(undefined2 *)(puVar4 + 1) = 0x13;
  puVar4[3] = 1;
  puVar4[4] = 0;
  uVar5 = (undefined2)param_4;
  uVar7 = (undefined2)((ulong)param_4 >> 0x10);
  if (((CONCAT11(in_CF,param_1) >> 1 | CONCAT11(in_CF,param_1) << 8) & 0x100) == 0) {
    *(undefined2 *)(puVar4 + 5) = 0x10;
    iVar2 = DECNFG_21_JUN_84_0239(puVar4 + 7,uVar6,0x57,0x1e,uVar1,uVar5,uVar7);
  }
  else {
    *(undefined2 *)(puVar4 + 5) = 8;
    iVar2 = DECNFG_21_JUN_84_0239(puVar4 + 7,uVar6,0x57,0,uVar1,uVar5,uVar7);
    if (-1 < iVar2) {
      uVar3 = 0xf;
      goto LAB_00af_009b;
    }
  }
  if (iVar2 < 0) {
    return iVar2;
  }
  uVar3 = 0x2d;
LAB_00af_009b:
  iVar2 = DECNFG_21_JUN_84_0239(puVar4 + 0x11,uVar6,0x42,uVar3,uVar1,uVar5,uVar7);
  if (-1 < iVar2) {
    puVar4[9] = 0;
    puVar4[0xe] = 1;
    *(undefined2 *)(puVar4 + 0xf) = 5;
    *(undefined2 *)(puVar4 + 10) = *param_2;
    *(undefined2 *)(puVar4 + 0xc) = ((undefined2 *)param_2)[1];
    UTARI2_0002(0x12,puVar4,uVar6);
    *puVar4 = 4;
    iVar2 = 2;
  }
  return iVar2;
}


// ---- DEWRU1_15_FEB_84_010e @ 00af:010e

void __stdcall16far DEWRU1_15_FEB_84_010e(undefined2 *param_1,undefined4 param_2)

{
  undefined4 uVar1;
  undefined2 *puVar2;
  undefined2 uVar3;
  
  uVar1 = *(undefined4 *)((int)param_2 + 0x38);
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  puVar2 = (undefined2 *)param_1;
  *param_1 = (int)uVar1;
  puVar2[1] = (int)((ulong)uVar1 >> 0x10);
  puVar2[0x10] = 0;
  puVar2[0x11] = 0;
  puVar2[0x12] = 0;
  puVar2[0x13] = 0;
  puVar2[6] = 0;
  puVar2[7] = 0;
  puVar2[2] = 0;
  puVar2[3] = 0;
  puVar2[4] = 0;
  puVar2[5] = 0;
  *(undefined1 *)(puVar2 + 8) = 0;
  *(undefined1 *)(puVar2 + 10) = 0;
  *(undefined1 *)((int)puVar2 + 0x11) = 0;
  *(undefined1 *)(puVar2 + 9) = 0;
  *(undefined1 *)((int)puVar2 + 0x13) = 0;
  *(undefined1 *)((int)puVar2 + 0x15) = 0;
  *(undefined1 *)(puVar2 + 0xb) = 0;
  *(undefined2 *)((int)puVar2 + 0x17) = 4;
  puVar2[0x1b] = 0;
  puVar2[0x23] = 0;
  puVar2[0x22] = 0;
  puVar2[0x1c] = 0;
  puVar2[0x1d] = 0;
  puVar2[0x1e] = 0;
  puVar2[0x1f] = 0;
  puVar2[0x20] = 0;
  puVar2[0x21] = 0;
  *(undefined1 *)((int)puVar2 + 0x29) = 0;
  *(undefined1 *)(puVar2 + 0x14) = 0;
  puVar2[0x15] = 0;
  *(undefined1 *)((int)puVar2 + 0x2d) = 0;
  *(undefined1 *)(puVar2 + 0x16) = 0;
  puVar2[0x18] = 0;
  puVar2[0x17] = 0;
  puVar2[0x1a] = 0;
  puVar2[0x19] = 0;
  return;
}


// ---- DEWRU1_15_FEB_84_021e @ 00af:021e

uint __stdcall16far DEWRU1_15_FEB_84_021e(undefined4 param_1,undefined4 param_2)

{
  undefined1 uVar1;
  undefined2 uVar2;
  byte extraout_AH;
  uint uVar3;
  byte extraout_AH_00;
  byte bVar4;
  undefined2 uVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 local_a;
  
  local_a = 2;
  uVar7 = (undefined2)((ulong)param_2 >> 0x10);
  uVar5 = (undefined2)param_2;
  DEPRMP_09_MAY_84_043f(1,uVar5,uVar7);
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  iVar6 = (int)param_1;
  bVar4 = extraout_AH;
  if (*(char *)(iVar6 + 0x10) == -1) {
    uVar3 = DEDR09_13_DEC_83_0002(uVar5,uVar7);
    if (0x7fff < uVar3) {
      DEHK07_31_OCT_83_0002(uVar3,uVar5,uVar7);
    }
    local_a = DEFR05_27_MAR_84_00cb
                        ((int)*(undefined4 *)(iVar6 + 0x20),
                         (int)((ulong)*(undefined4 *)(iVar6 + 0x20) >> 0x10),
                         (int)*(undefined4 *)(iVar6 + 0x24),
                         (int)((ulong)*(undefined4 *)(iVar6 + 0x24) >> 0x10),uVar5,uVar7);
    DEFR13_24_APR_84_0002
              ((int)*(undefined4 *)(iVar6 + 4),(int)((ulong)*(undefined4 *)(iVar6 + 4) >> 0x10));
    DEDR12_21_DEC_83_0002
              (0xfffe,(int)*(undefined4 *)(iVar6 + 4),
               (int)((ulong)*(undefined4 *)(iVar6 + 4) >> 0x10),uVar5,uVar7);
    bVar4 = extraout_AH_00;
  }
  if (*(char *)(iVar6 + 0x11) == -1) {
    DEPRMP_09_MAY_84_043f((uint)bVar4 << 8,uVar5,uVar7);
  }
  if (*(int *)(iVar6 + 0x36) != 0) {
    local_a = DEDR09_13_DEC_83_0002(uVar5,uVar7);
    if (0x7fff < local_a) {
      DEHK07_31_OCT_83_0002(local_a,uVar5,uVar7);
    }
  }
  if ((*(char *)(iVar6 + 0x15) == -1) || (*(char *)(iVar6 + 0x29) == -1)) {
    DEFR13_24_APR_84_0002
              ((int)*(undefined4 *)(iVar6 + 4),(int)((ulong)*(undefined4 *)(iVar6 + 4) >> 0x10));
    DEDR12_21_DEC_83_0002
              (0xfffe,(int)*(undefined4 *)(iVar6 + 4),
               (int)((ulong)*(undefined4 *)(iVar6 + 4) >> 0x10),uVar5,uVar7);
  }
  uVar1 = *(undefined1 *)(iVar6 + 0x16);
  uVar2 = *(undefined2 *)(iVar6 + 0x17);
  DEWRU1_15_FEB_84_010e(iVar6,uVar8,uVar5,uVar7);
  *(undefined1 *)(iVar6 + 0x16) = uVar1;
  *(undefined2 *)(iVar6 + 0x17) = uVar2;
  return local_a;
}


// ---- DEWRU1_15_FEB_84_0359 @ 00af:0359

void __stdcall16far DEWRU1_15_FEB_84_0359(char *param_1,undefined4 param_2)

{
  int iVar1;
  uint uVar2;
  char *pcVar3;
  char *pcVar4;
  undefined2 uVar5;
  int iVar6;
  undefined2 unaff_SS;
  byte local_28;
  byte local_27;
  int local_1c [6];
  undefined2 local_10;
  undefined2 local_e;
  undefined2 local_c;
  undefined2 local_a;
  undefined2 local_8;
  undefined2 local_6;
  
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  pcVar3 = (char *)param_1;
  local_10 = (int)*(undefined4 *)(pcVar3 + 0x38);
  local_e = (int)((ulong)*(undefined4 *)(pcVar3 + 0x38) >> 0x10);
  local_c = (int)*(undefined4 *)(pcVar3 + 0x3c);
  local_a = (int)((ulong)*(undefined4 *)(pcVar3 + 0x3c) >> 0x10);
  local_8 = (int)*(undefined4 *)param_1;
  local_6 = (int)((ulong)*(undefined4 *)param_1 >> 0x10);
  local_27 = 0;
  local_28 = 0;
  pcVar4 = pcVar3;
  do {
    if (2 < local_28) break;
    iVar6 = (int)((ulong)*(undefined4 *)(&local_10 + (uint)local_28 * 2) >> 0x10);
    iVar1 = (int)*(undefined4 *)(&local_10 + (uint)local_28 * 2);
    if (iVar6 != 0 || iVar1 != 0) {
      UTARI2_0002(0x12,iVar1,iVar6);
      if (*pcVar4 != '\x04') {
        local_1c[(uint)local_27 * 2] = iVar1;
        local_1c[(uint)local_27 * 2 + 1] = iVar6;
        local_27 = local_27 + 1;
      }
    }
    local_28 = local_28 + 1;
  } while (local_28 != 0);
  *(uint *)(pcVar3 + 0x36) = (uint)local_27;
  if (local_27 != 0) {
    uVar5 = (undefined2)((ulong)param_2 >> 0x10);
    uVar2 = DEDR10_06_JAN_84_00b5(local_27,local_1c,unaff_SS,(int)param_2,uVar5);
    if (0x7fff < uVar2) {
      DEHK07_31_OCT_83_0002(uVar2,(int)param_2,uVar5);
    }
  }
  return;
}


// ---- DEWRU1_15_FEB_84_0423 @ 00af:0423

int __stdcall16far DEWRU1_15_FEB_84_0423(int *param_1,byte *param_2,undefined4 param_3)

{
  byte *pbVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  undefined1 local_1e [2];
  int local_1c;
  int local_1a;
  undefined2 local_18;
  undefined2 local_16;
  int local_14;
  int local_12;
  byte *local_10;
  undefined2 local_e;
  undefined4 local_c;
  byte *local_8;
  undefined2 uStack_6;
  
  uVar2 = (undefined2)((ulong)param_2 >> 0x10);
  pbVar1 = (byte *)param_2;
  UTARI2_0002(0xe,pbVar1,uVar2);
  local_8 = pbVar1;
  uStack_6 = uVar2;
  UTARI2_0002(4,pbVar1,uVar2);
  uVar4 = uStack_6;
  local_c = (byte *)CONCAT22(uVar2,pbVar1);
  pbVar1 = local_8;
  UTARI2_0002(*(int *)(local_8 + 1) + -1,local_8,uStack_6);
  local_e = uVar4;
  local_12 = 0;
  local_1c = *param_1;
  local_1a = ((int *)param_1)[1];
  local_10 = pbVar1;
  do {
    if (local_10 <= (byte *)local_c) {
      return 2;
    }
    if (3 < *local_c) {
      return -0x1af;
    }
    uVar2 = (undefined2)((ulong)local_c >> 0x10);
    uVar4 = (undefined2)param_3;
    uVar3 = (undefined2)((ulong)param_3 >> 0x10);
                    /* WARNING: Switch is manually overridden */
    switch(*local_c) {
    case 0:
      local_18 = 1;
      local_16 = *(undefined2 *)((byte *)local_c + 1);
      local_14 = DEHK06_17_FEB_84_0261(local_1e,unaff_SS,&local_1c,unaff_SS,uVar4,uVar3);
      local_1c = local_1c + *(int *)((byte *)local_c + 1);
      break;
    case 1:
      local_1c = local_1c - *(int *)((byte *)local_c + 1);
      local_18 = 1;
      local_16 = *(undefined2 *)((byte *)local_c + 1);
      goto LAB_00af_0544;
    case 2:
      local_18 = *(undefined2 *)((byte *)local_c + 1);
      local_16 = 1;
      local_14 = DEHK06_17_FEB_84_0261(local_1e,unaff_SS,&local_1c,unaff_SS,uVar4,uVar3);
      local_1a = local_1a + *(int *)((byte *)local_c + 1);
      break;
    case 3:
      local_1a = local_1a - *(int *)((byte *)local_c + 1);
      local_18 = *(undefined2 *)((byte *)local_c + 1);
      local_16 = 1;
LAB_00af_0544:
      local_14 = DEHK06_17_FEB_84_0261(local_1e,unaff_SS,&local_1c,unaff_SS,uVar4,uVar3);
    }
    if (local_14 < 0) {
      return local_14;
    }
    local_12 = local_12 + 1;
    uVar4 = (undefined2)((ulong)local_c >> 0x10);
    pbVar1 = (byte *)local_c;
    UTARI2_0002(4,pbVar1,uVar4);
    local_c = (byte *)CONCAT22(uVar4,pbVar1);
  } while( true );
}


// ---- DEWRU1_15_FEB_84_0587 @ 00af:0587

undefined2 __stdcall16far
DEWRU1_15_FEB_84_0587(undefined2 *param_1,int *param_2,int *param_3,byte *param_4)

{
  byte *pbVar1;
  byte *pbVar2;
  int *piVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  byte local_9;
  undefined4 local_8;
  
  uVar4 = (undefined2)((ulong)param_4 >> 0x10);
  pbVar1 = (byte *)param_4;
  pbVar2 = pbVar1;
  UTARI2_0002(0x12,pbVar1,uVar4);
  local_8 = (byte *)CONCAT22(uVar4,pbVar2);
  pbVar2 = pbVar1;
  UTARI2_0002(*(int *)(pbVar1 + 1) + -1,pbVar1,uVar4);
  *param_1 = pbVar2;
  ((undefined2 *)param_1)[1] = uVar4;
  *param_3 = *(int *)(pbVar1 + 10);
  uVar5 = (undefined2)((ulong)param_3 >> 0x10);
  piVar3 = (int *)param_3;
  piVar3[1] = *(int *)(pbVar1 + 0xc);
  local_9 = 4;
  *param_2 = 0;
  while( true ) {
    if ((byte *)*param_1 <= (byte *)local_8) {
                    /* WARNING: Switch is manually overridden */
      switch((undefined4)*(undefined2 *)((uint)local_9 * 2 + 0x686)) {
      case 0xaf0690:
        *param_3 = *param_3 + -1;
        break;
      case 0xaf0698:
        *param_3 = *param_3 + 1;
        break;
      case 0xaf06a0:
        piVar3[1] = piVar3[1] + -1;
        break;
      case 0xaf06a9:
        piVar3[1] = piVar3[1] + 1;
      }
      return 2;
    }
    local_9 = *local_8;
    if (3 < local_9) break;
    uVar4 = (undefined2)((ulong)local_8 >> 0x10);
                    /* WARNING: Switch is manually overridden */
    switch(local_9) {
    case 0:
      *param_3 = *param_3 + *(int *)((byte *)local_8 + 1);
      break;
    case 1:
      *param_3 = *param_3 - *(int *)((byte *)local_8 + 1);
      break;
    case 2:
      piVar3[1] = piVar3[1] + *(int *)((byte *)local_8 + 1);
      break;
    case 3:
      piVar3[1] = piVar3[1] - *(int *)((byte *)local_8 + 1);
    }
    UTARI2_0002(4,(byte *)local_8,uVar4);
    local_8 = (byte *)CONCAT22(uVar4,(byte *)local_8);
    *param_2 = *param_2 + 1;
  }
  return 0xfeda;
}


// ---- DEWRU1_15_FEB_84_06ba @ 00af:06ba

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int __stdcall16far
DEWRU1_15_FEB_84_06ba(undefined2 param_1,undefined2 param_2,undefined4 param_3,undefined4 param_4)

{
  uint uVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  undefined4 local_c;
  undefined1 local_8 [4];
  
  uVar6 = _caseD_1c;
  uVar4 = (undefined2)((ulong)param_4 >> 0x10);
  iVar3 = (int)param_4;
  uVar5 = (undefined2)((ulong)param_3 >> 0x10);
  DEWRU1_15_FEB_84_0359((int)param_3,uVar5,iVar3,uVar4);
  iVar2 = DECNFG_21_JUN_84_0239(local_8,unaff_SS,0x50,0x3c,uVar6,iVar3,uVar4);
  if (-1 < iVar2) {
    uVar6 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 2) >> 0x10);
    iVar2 = (int)*(undefined4 *)(iVar3 + 2);
    local_c = (undefined2 *)CONCAT22(uVar6,(undefined2 *)(iVar2 + 0x18));
    if (*(char *)((int)param_3 + 0x11) == -1) {
      *local_c = *(undefined2 *)(local_8._0_2_ + 10);
      uVar1 = *(uint *)(local_8._0_2_ + 0xc);
      *(uint *)(iVar2 + 0x1a) = uVar1;
      DEPRMP_09_MAY_84_03e0(CONCAT11((char)(uVar1 >> 8),1),uVar1 & 0xff00,iVar3,uVar4);
    }
    DEPRMP_09_MAY_84_03e0(1,1,iVar3,uVar4);
    iVar2 = 2;
  }
  return iVar2;
}


// ---- DEWRU1_15_FEB_84_0757 @ 00af:0757

int __stdcall16far
DEWRU1_15_FEB_84_0757(undefined4 param_1,undefined2 *param_2,undefined4 *param_3,undefined4 param_4)

{
  byte bVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 *puVar4;
  undefined4 *puVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined1 in_CF;
  
  uVar6 = (undefined2)((ulong)param_4 >> 0x10);
  uVar3 = (undefined2)param_4;
  uVar7 = (undefined2)((ulong)param_2 >> 0x10);
  puVar4 = (undefined2 *)param_2;
  uVar8 = (undefined2)((ulong)param_3 >> 0x10);
  puVar5 = (undefined4 *)param_3;
  bVar1 = DEWRUT_26_JUN_84_004d
                    ((int)puVar5 + 0x1b,uVar8,(int)puVar5 + 0x19,uVar8,(int)puVar5 + 0x1e,uVar8,
                     puVar4[1],*param_2,uVar3,uVar6,(int)*param_3,(int)((ulong)*param_3 >> 0x10));
  uVar9 = (undefined2)((ulong)param_1 >> 0x10);
  if (((CONCAT11(in_CF,~bVar1) >> 1 | CONCAT11(in_CF,~bVar1) << 8) & 0x100) == 0) {
    iVar2 = DEWRUT_26_JUN_84_1169((int)param_1,uVar9,puVar4,uVar7,puVar5,uVar8,uVar3,uVar6);
    if (iVar2 < 0) {
      return iVar2;
    }
  }
  else {
    iVar2 = DEWRUT_26_JUN_84_09ee((int)param_1,uVar9,puVar4,uVar7,puVar5,uVar8,uVar3,uVar6);
    if (iVar2 < 0) {
      return iVar2;
    }
    *(undefined1 *)((int)puVar5 + 0x11) = 0xff;
  }
  return 2;
}


// ---- DEWRU1_15_FEB_84_07f1 @ 00af:07f1

uint __stdcall16far
DEWRU1_15_FEB_84_07f1(undefined4 param_1,undefined4 param_2,undefined4 *param_3,undefined4 param_4)

{
  byte extraout_AH;
  byte extraout_AH_00;
  byte extraout_AH_01;
  byte bVar1;
  undefined4 *puVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  byte bVar7;
  undefined1 local_8 [2];
  uint local_6;
  
  uVar4 = (undefined2)((ulong)param_3 >> 0x10);
  puVar2 = (undefined4 *)param_3;
  if (*(char *)(puVar2 + 4) == -1) {
    local_6 = 0xfdaa;
  }
  else {
    uVar5 = (undefined2)((ulong)param_4 >> 0x10);
    uVar3 = (undefined2)param_4;
    uVar6 = (undefined2)((ulong)param_2 >> 0x10);
    local_6 = DEHK06_17_FEB_84_0118(local_8,unaff_SS,(int)param_2,uVar6,uVar3,uVar5);
    bVar7 = 0;
    if (-1 < (int)local_6) {
      DEPRMP_09_MAY_84_043f(1,uVar3,uVar5);
      if ((((uint)bVar7 << 7 | (uint)*(byte *)((int)puVar2 + 0x11) << 8) & 0x100) != 0) {
        DEPRMP_09_MAY_84_043f((uint)extraout_AH << 8,uVar3,uVar5);
      }
      if (*(int *)((int)puVar2 + 0x36) != 0) {
        DEDR05_06_JAN_84_0002(0xff,(int)*param_3,(int)((ulong)*param_3 >> 0x10),0,0,uVar3,uVar5);
      }
      local_6 = DEWRU1_15_FEB_84_0757
                          ((int)param_1,(int)((ulong)param_1 >> 0x10),(int)param_2,uVar6,puVar2,
                           uVar4,uVar3,uVar5);
      bVar7 = 0;
      if (local_6 < 0x8000) {
        DEWRU1_15_FEB_84_0359(puVar2,uVar4,uVar3,uVar5);
        bVar1 = extraout_AH_00;
        if ((((uint)bVar7 << 7 | (uint)*(byte *)((int)puVar2 + 0x11) << 8) & 0x100) != 0) {
          DEPRMP_09_MAY_84_03e0(CONCAT11(extraout_AH_00,1),(uint)extraout_AH_00 << 8,uVar3,uVar5);
          bVar1 = extraout_AH_01;
        }
        DEPRMP_09_MAY_84_03e0(CONCAT11(bVar1,1),CONCAT11(bVar1,1),uVar3,uVar5);
        *(undefined1 *)(puVar2 + 10) = 0xff;
        local_6 = 2;
      }
      else {
        DEWRU1_15_FEB_84_06ba((int)*param_3,(int)((ulong)*param_3 >> 0x10),puVar2,uVar4,uVar3,uVar5)
        ;
      }
    }
  }
  return local_6;
}


