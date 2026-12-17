// ---- FUN_0065_0002 @ 0065:0002

undefined2 FUN_0065_0002(uint param_1,char *param_2)

{
  undefined2 uVar1;
  char *pcVar2;
  char local_4;
  
  if (param_1 % 4 == 1) {
    uVar1 = 0xfebe;
  }
  else {
    pcVar2 = (char *)param_2;
    uVar1 = (undefined2)((ulong)param_2 >> 0x10);
    local_4 = (char)(param_1 % 4);
    if (param_1 < 4) {
      if (*param_2 == '\0') {
        pcVar2[3] = local_4;
      }
      *param_2 = *param_2 + '\x01';
    }
    else if (param_1 < 8) {
      if (pcVar2[1] == '\0') {
        pcVar2[4] = local_4;
      }
      pcVar2[1] = pcVar2[1] + '\x01';
    }
    else {
      if (pcVar2[2] == '\0') {
        pcVar2[5] = local_4;
      }
      pcVar2[2] = pcVar2[2] + '\x01';
    }
    uVar1 = 2;
  }
  return uVar1;
}


// ---- FUN_0065_007c @ 0065:007c

int FUN_0065_007c(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  undefined2 uVar1;
  undefined4 uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  char local_d;
  undefined1 local_a [4];
  int local_6;
  int iStack_4;
  
  uVar2 = *(undefined4 *)((int)param_4 + 0xe0);
  iStack_4 = (int)((ulong)uVar2 >> 0x10);
  local_6 = (int)uVar2;
  if (iStack_4 != 0 || local_6 != 0) {
    *(undefined2 *)(local_6 + 0xc) = 0xffff;
    local_d = '\0';
    while (uVar4 = (undefined2)((ulong)param_2 >> 0x10), uVar1 = *(undefined2 *)((int)param_2 + 2),
          iVar3 = SYML_0090(local_a,unaff_SS,uVar1,uVar1,
                            (int)param_3 + *(int *)((int)param_2 + 6) + 8,
                            (int)((ulong)param_3 >> 0x10),local_6,iStack_4), 1 < iVar3) {
      iVar3 = FUN_0065_0002(*(undefined2 *)(local_6 + 0xc),(int)param_1,
                            (int)((ulong)param_1 >> 0x10));
      if (iVar3 < 0) {
        return iVar3;
      }
      local_d = -1;
    }
    if (local_d != '\0') {
      return 2;
    }
  }
  return -0x142;
}


// ---- FUN_0065_0103 @ 0065:0103

undefined2 FUN_0065_0103(char *param_1,undefined4 param_2,undefined4 param_3)

{
  int iVar1;
  char cVar2;
  uint uVar3;
  int iVar4;
  char *pcVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 unaff_SS;
  int local_4;
  
  uVar7 = (undefined2)((ulong)param_3 >> 0x10);
  iVar4 = (int)param_3;
  uVar8 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0x24) >> 0x10);
  iVar1 = (int)*(undefined4 *)(iVar4 + 0x24);
  uVar9 = (undefined2)((ulong)param_2 >> 0x10);
  iVar6 = (int)param_2;
  uVar3 = UTNTX1_0002(&local_4,unaff_SS,iVar1 + *(int *)(iVar6 + 6) + 8,uVar8,
                      *(undefined2 *)(iVar6 + 2));
  pcVar5 = (char *)param_1;
  uVar10 = (undefined2)((ulong)param_1 >> 0x10);
  if (uVar3 < 0x8000) {
    if (((local_4 < 0) || (3 < local_4)) || ((*(char *)(iVar4 + 0xe8) == '\0' && (local_4 == 0)))) {
      uVar7 = 0xfebe;
    }
    else {
      if (local_4 == 0) {
        local_4 = 4;
      }
      else if (local_4 == 1) {
        local_4 = 0;
      }
      *param_1 = *param_1 + '\x01';
      pcVar5[1] = pcVar5[1] + '\x01';
      pcVar5[2] = pcVar5[2] + '\x01';
      cVar2 = (char)local_4;
      pcVar5[3] = cVar2;
      pcVar5[4] = cVar2;
      pcVar5[5] = cVar2;
      uVar7 = 2;
    }
  }
  else {
    uVar7 = FUN_0065_007c(pcVar5,uVar10,iVar6,uVar9,iVar1,uVar8,iVar4,uVar7);
  }
  return uVar7;
}


// ---- FUN_0065_01b4 @ 0065:01b4

undefined2 FUN_0065_01b4(undefined4 param_1)

{
  undefined4 uVar1;
  uint uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined2 uVar6;
  undefined1 local_8 [2];
  undefined4 local_6;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  local_6 = *(undefined4 *)((int)param_1 + 2);
  uVar4 = (undefined2)((ulong)local_6 >> 0x10);
  if (*(char *)((int)param_1 + 0xe8) == '\0') {
    uVar1 = *(undefined4 *)((int)local_6 + 0x6a);
    uVar5 = (undefined2)((ulong)uVar1 >> 0x10);
    uVar4 = (undefined2)uVar1;
    uVar6 = 0x1f;
    uVar3 = 0x35;
  }
  else {
    uVar1 = *(undefined4 *)((int)local_6 + 0x6a);
    uVar5 = (undefined2)((ulong)uVar1 >> 0x10);
    uVar4 = (undefined2)uVar1;
    uVar6 = 0x35;
    uVar3 = 0;
  }
  uVar2 = GIOL_002d(uVar3,unaff_DS,local_8,unaff_SS,uVar6,uVar4,uVar5);
  if (uVar2 < 0x8000) {
    uVar3 = 2;
  }
  else {
    uVar3 = 0xfeb2;
  }
  return uVar3;
}


// ---- FUN_0065_021c @ 0065:021c

undefined2 FUN_0065_021c(uint param_1)

{
  undefined2 uVar1;
  
  param_1 = param_1 & 0xa000;
  if (param_1 == 0) {
    uVar1 = 0;
  }
  else if (param_1 == 0x2000) {
    uVar1 = 1;
  }
  else if (param_1 == 0x8000) {
    uVar1 = 2;
  }
  else {
    uVar1 = 3;
  }
  return uVar1;
}


// ---- FUN_0065_0251 @ 0065:0251

void FUN_0065_0251(char *param_1,undefined4 param_2,undefined4 param_3)

{
  undefined1 uVar1;
  char cVar2;
  int iVar3;
  undefined2 in_CX;
  char *pcVar4;
  int iVar5;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined2 local_4;
  undefined2 uVar6;
  undefined2 uVar9;
  
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  pcVar4 = (char *)param_1;
  iVar5 = (int)param_2;
  uVar8 = (undefined2)((ulong)param_2 >> 0x10);
  uVar6 = (undefined2)param_3;
  uVar9 = (undefined2)((ulong)param_3 >> 0x10);
  local_4 = in_CX;
  if (*param_1 == '\x01') {
    cVar2 = pcVar4[3];
    if (cVar2 == '\x04') {
      iVar3 = DECNFG_21_JUN_84_0239(&local_4,unaff_SS,0x57,0x54,unaff_DS,uVar6,uVar9);
      if (iVar3 < 2) goto LAB_0065_02ac;
      uVar1 = FUN_0065_021c(local_4,iVar3);
      *(undefined1 *)(iVar5 + 0x8b) = uVar1;
      cVar2 = FUN_0065_021c(local_4);
    }
    else {
      *(char *)(iVar5 + 0x8b) = cVar2;
    }
    *(char *)(iVar5 + 0x8e) = cVar2;
  }
LAB_0065_02ac:
  if (pcVar4[1] == '\x01') {
    cVar2 = pcVar4[4];
    if (cVar2 == '\x04') {
      iVar3 = DECNFG_21_JUN_84_0239(&local_4,unaff_SS,0x57,99,unaff_DS,uVar6,uVar9);
      if (1 < iVar3) {
        uVar1 = FUN_0065_021c(local_4,iVar3);
        *(undefined1 *)(iVar5 + 0x8a) = uVar1;
      }
      iVar3 = DECNFG_21_JUN_84_0239(&local_4,unaff_SS,0x57,0x72,unaff_DS,uVar6,uVar9);
      if (1 < iVar3) {
        uVar1 = FUN_0065_021c(local_4,iVar3);
        *(undefined1 *)(iVar5 + 0x8c) = uVar1;
      }
      iVar3 = DECNFG_21_JUN_84_0239(&local_4,unaff_SS,0x57,0x81,unaff_DS,uVar6,uVar9);
      if (1 < iVar3) {
        uVar1 = FUN_0065_021c(local_4,iVar3);
        *(undefined1 *)(iVar5 + 0x8d) = uVar1;
      }
      iVar3 = DECNFG_21_JUN_84_0239(&local_4,unaff_SS,0x57,0x90,unaff_DS,uVar6,uVar9);
      if (1 < iVar3) {
        uVar1 = FUN_0065_021c(local_4,iVar3);
        *(undefined1 *)(iVar5 + 0x91) = uVar1;
      }
      iVar3 = DECNFG_21_JUN_84_0239(&local_4,unaff_SS,0x57,0x9f,unaff_DS,uVar6,uVar9);
      if (iVar3 < 2) goto LAB_0065_03bc;
      cVar2 = FUN_0065_021c(local_4,iVar3);
    }
    else {
      *(char *)(iVar5 + 0x8a) = cVar2;
      *(char *)(iVar5 + 0x8d) = cVar2;
      *(char *)(iVar5 + 0x8c) = cVar2;
      *(char *)(iVar5 + 0x9a) = cVar2;
    }
    *(char *)(iVar5 + 0x90) = cVar2;
  }
LAB_0065_03bc:
  if (pcVar4[2] == '\x01') {
    cVar2 = pcVar4[5];
    if (cVar2 == '\x04') {
      iVar3 = DECNFG_21_JUN_84_0239(&local_4,unaff_SS,0x57,0xae,unaff_DS,uVar6,uVar9);
      if (1 < iVar3) {
        uVar1 = FUN_0065_021c(local_4,iVar3);
        *(undefined1 *)(iVar5 + 0x95) = uVar1;
      }
      iVar3 = DECNFG_21_JUN_84_0239(&local_4,unaff_SS,0x57,0xbd,unaff_DS,uVar6,uVar9);
      if (1 < iVar3) {
        uVar1 = FUN_0065_021c(local_4,iVar3);
        *(undefined1 *)(iVar5 + 0x99) = uVar1;
      }
      iVar3 = DECNFG_21_JUN_84_0239(&local_4,unaff_SS,0x57,0xcc,unaff_DS,uVar6,uVar9);
      if (iVar3 < 2) {
        return;
      }
      cVar2 = FUN_0065_021c(local_4,iVar3);
    }
    else {
      *(char *)(iVar5 + 0x95) = cVar2;
      *(char *)(iVar5 + 0x99) = cVar2;
    }
    *(char *)(iVar5 + 0x94) = cVar2;
  }
  return;
}


// ---- FUN_0065_046e @ 0065:046e

uint FUN_0065_046e(undefined4 param_1,undefined4 param_2)

{
  byte *pbVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  uint uVar6;
  int iVar7;
  int iVar8;
  byte *pbVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 unaff_SS;
  uint local_24;
  uint local_22;
  byte local_10;
  byte local_f;
  byte local_e;
  undefined2 local_a [4];
  
  pbVar9 = &local_10;
  for (iVar7 = 6; iVar7 != 0; iVar7 = iVar7 + -1) {
    pbVar1 = pbVar9;
    pbVar9 = pbVar9 + 1;
    *pbVar1 = 0;
  }
  uVar10 = (undefined2)((ulong)param_2 >> 0x10);
  iVar7 = (int)param_2;
  DEHK08_12_JUL_83_0002
            ((int)*(undefined4 *)(iVar7 + 0x24),(int)((ulong)*(undefined4 *)(iVar7 + 0x24) >> 0x10))
  ;
  local_22 = 2;
  local_a[0] = 0x50;
  local_24 = DEINPT_08_MAY_84_05ce
                       (local_a,unaff_SS,(int)*(undefined4 *)(iVar7 + 0x16),
                        (int)((ulong)*(undefined4 *)(iVar7 + 0x16) >> 0x10),
                        (int)*(undefined4 *)(iVar7 + 0x24),
                        (int)((ulong)*(undefined4 *)(iVar7 + 0x24) >> 0x10));
  if (local_24 == 0xfef3) {
    local_22 = FUN_0065_01b4(iVar7,uVar10);
  }
  else if (-1 < (int)local_24) {
    while (local_24 != 0xfef3) {
      if (0x7fff < local_24) {
        return local_22;
      }
      uVar6 = FUN_0065_0103(&local_10,unaff_SS,local_a,unaff_SS,iVar7,uVar10);
      if (1 < (int)local_22) {
        local_22 = uVar6;
      }
      local_24 = DEINPT_08_MAY_84_05ce
                           (local_a,unaff_SS,(int)*(undefined4 *)(iVar7 + 0x16),
                            (int)((ulong)*(undefined4 *)(iVar7 + 0x16) >> 0x10),
                            (int)*(undefined4 *)(iVar7 + 0x24),
                            (int)((ulong)*(undefined4 *)(iVar7 + 0x24) >> 0x10));
    }
    if (((local_10 < 2) && (local_f < 2)) && (local_e < 2)) {
      if (local_22 < 0x8000) {
        if (((local_10 == 1) || (local_f == 1)) || (local_e == 1)) {
          uVar11 = (undefined2)((ulong)param_1 >> 0x10);
          iVar8 = (int)param_1;
          *(undefined1 *)(iVar8 + 0x88) = 0xff;
          FUN_0065_0251(&local_10,unaff_SS,iVar8,uVar11,iVar7,uVar10);
          uVar2 = *(undefined4 *)(iVar8 + 0x78);
          uVar3 = *(undefined4 *)(iVar8 + 0x7c);
          uVar4 = *(undefined4 *)(iVar8 + 0x80);
          uVar5 = *(undefined4 *)(iVar8 + 0x84);
          uVar6 = DEVFLT_02_APR_84_08ef(2,iVar8,uVar11,iVar7,uVar10);
          if ((int)uVar6 < 0) {
            return uVar6;
          }
          if (*(int *)(iVar8 + 0x1a) != 6) {
            *(undefined2 *)(iVar8 + 0x78) = (int)uVar2;
            *(undefined2 *)(iVar8 + 0x7a) = (int)((ulong)uVar2 >> 0x10);
            *(undefined2 *)(iVar8 + 0x7c) = (int)uVar3;
            *(undefined2 *)(iVar8 + 0x7e) = (int)((ulong)uVar3 >> 0x10);
            *(undefined2 *)(iVar8 + 0x80) = (int)uVar4;
            *(undefined2 *)(iVar8 + 0x82) = (int)((ulong)uVar4 >> 0x10);
            *(undefined2 *)(iVar8 + 0x84) = (int)uVar5;
            *(undefined2 *)(iVar8 + 0x86) = (int)((ulong)uVar5 >> 0x10);
          }
          uVar6 = FUN_0065_0660(iVar8,uVar11,iVar7,uVar10);
          if ((int)uVar6 < 0) {
            return uVar6;
          }
          uVar6 = DEVISB_02_APR_84_0470(iVar8,uVar11,iVar7,uVar10);
          return uVar6;
        }
      }
      else {
        DEHK07_31_OCT_83_0002(local_22,iVar7,uVar10);
        FUN_0065_01b4(iVar7,uVar10);
      }
    }
    else {
      DEHK07_31_OCT_83_0002(0xfdfd,iVar7,uVar10);
    }
    local_22 = 2;
  }
  return local_22;
}


// ---- FUN_0065_0660 @ 0065:0660

void FUN_0065_0660(undefined4 param_1,undefined4 param_2)

{
  undefined2 uVar1;
  
  uVar1 = (undefined2)((ulong)param_1 >> 0x10);
  DEVISB_02_APR_84_03f1((int)param_1,uVar1);
  DEVFLT_02_APR_84_07fb(2,0x4000,(int)param_1,uVar1,(int)param_2,(int)((ulong)param_2 >> 0x10));
  return;
}


// ---- FUN_0065_068e @ 0065:068e

void FUN_0065_068e(undefined4 param_1,undefined4 param_2)

{
  int iVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  *(undefined1 *)((int)*(undefined4 *)(iVar2 + 2) + 5) = 0xff;
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  *(undefined2 *)(iVar3 + 0x20) = 0;
  iVar1 = DEIDSH_17_JAN_84_079f(0,iVar2,uVar4);
  if (-1 < iVar1) {
    if (*(int *)(iVar3 + 0x18) == 0xff) {
      DEVFLT_02_APR_84_08ef(3,iVar3,uVar5,iVar2,uVar4);
    }
    else {
      DEVISB_02_APR_84_03f1(iVar3,uVar5);
      iVar1 = DEVFLT_02_APR_84_07fb(3,0,iVar3,uVar5,iVar2,uVar4);
      if (-1 < iVar1) {
        DEVISB_02_APR_84_0470(iVar3,uVar5,iVar2,uVar4);
      }
    }
  }
  return;
}


// ---- FUN_0065_0723 @ 0065:0723

void FUN_0065_0723(undefined4 param_1,undefined4 param_2)

{
  uint uVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  *(undefined2 *)((int)param_1 + 0x20) = 0;
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  uVar2 = (undefined2)param_2;
  uVar1 = DEIDSH_17_JAN_84_079f(0,uVar2,uVar4);
  if (0x7fff < uVar1) {
    DEHK07_31_OCT_83_0002(uVar1,uVar2,uVar4);
  }
  DEVFLT_02_APR_84_08ef(2,(int)param_1,uVar3,uVar2,uVar4);
  return;
}


// ---- DEPCOL_02_APR_84_0768 @ 0065:0768

void __stdcall16far DEPCOL_02_APR_84_0768(undefined4 param_1)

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
  undefined2 local_83;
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
  local_a3 = 2;
  local_a1 = 0xff;
  local_9f = 0xff;
  local_9d = 0xff;
  local_9b = 0xff;
  local_99 = 0;
  local_8b = 0;
  local_89 = 6;
  local_83 = 0;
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
    return;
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
        FUN_0065_068e(&local_a3,unaff_SS,uVar5,uVar8);
        return;
      case 7:
        FUN_0065_0723(&local_a3,unaff_SS,uVar5,uVar8);
        return;
      case 9:
        local_6 = FUN_0065_046e(&local_a3,unaff_SS,uVar5,uVar8);
      }
    } while (local_6 < 0x8000);
    DEHK07_31_OCT_83_0002(local_6,uVar5,uVar8);
  } while( true );
}


