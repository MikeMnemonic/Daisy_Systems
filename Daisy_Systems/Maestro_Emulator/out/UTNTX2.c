// ---- FUN_01e8_0002 @ 01e8:0002

void FUN_01e8_0002(int param_1,undefined4 param_2,undefined4 param_3)

{
  int *piVar1;
  uint uVar2;
  byte bVar3;
  undefined2 uVar4;
  undefined2 unaff_DS;
  
  *(undefined1 *)0x14 = 0;
  *(undefined2 *)0x0 = 0;
  do {
    uVar2 = *(uint *)0x0;
    if (param_1 - 1U < uVar2) {
      return;
    }
    uVar4 = (undefined2)((ulong)param_2 >> 0x10);
    bVar3 = *(char *)((int)param_3 + uVar2) + *(char *)((int)param_2 + uVar2) + *(char *)0x14;
    *(byte *)0x15 = bVar3;
    if (bVar3 < 10) {
      *(undefined1 *)0x14 = 0;
    }
    else {
      *(char *)0x15 = *(char *)0x15 + -10;
      *(undefined1 *)0x14 = 1;
    }
    *(undefined1 *)((int)param_2 + *(int *)0x0) = *(undefined1 *)0x15;
    piVar1 = (int *)0x0;
    *piVar1 = *piVar1 + 1;
  } while (*piVar1 != 0);
  return;
}


// ---- FUN_01e8_005d @ 01e8:005d

void FUN_01e8_005d(undefined4 param_1,uint param_2,uint param_3)

{
  char *pcVar1;
  byte bVar2;
  undefined1 uVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 unaff_DS;
  
  *(undefined1 *)0x20 = 0;
  while( true ) {
    iVar4 = (int)param_1;
    uVar5 = (undefined2)((ulong)param_1 >> 0x10);
    if (4 < *(byte *)0x20) break;
    bVar2 = *(byte *)0x20;
    *(undefined1 *)(iVar4 + (uint)bVar2) = (char)((ulong)param_3 % 10);
    *(undefined1 *)(bVar2 + 0x16) = (char)((ulong)param_2 % 10);
    param_3 = param_3 / 10;
    param_2 = param_2 / 10;
    *(char *)0x20 = *(char *)0x20 + '\x01';
  }
  *(undefined1 *)0x20 = 5;
  do {
    bVar2 = *(byte *)0x20;
    if (9 < bVar2) break;
    *(undefined1 *)(iVar4 + (uint)bVar2) = 0;
    *(undefined1 *)(bVar2 + 0x16) = 0;
    pcVar1 = (char *)0x20;
    *pcVar1 = *pcVar1 + '\x01';
  } while (*pcVar1 != '\0');
  *(undefined1 *)0x20 = 1;
  do {
    if (0x10 < *(byte *)0x20) break;
    FUN_01e8_0002(10,iVar4,uVar5,iVar4,uVar5);
    pcVar1 = (char *)0x20;
    *pcVar1 = *pcVar1 + '\x01';
  } while (*pcVar1 != '\0');
  FUN_01e8_0002(10,iVar4,uVar5,0x16,unaff_DS);
  *(undefined1 *)0x20 = 0;
  do {
    bVar2 = *(byte *)0x20;
    if (4 < bVar2) break;
    uVar3 = *(undefined1 *)(iVar4 + (uint)(byte)(9 - bVar2));
    *(undefined1 *)0x21 = uVar3;
    *(undefined1 *)(iVar4 + (uint)(byte)(9 - bVar2)) = *(undefined1 *)(iVar4 + (uint)bVar2);
    *(undefined1 *)(iVar4 + (uint)bVar2) = uVar3;
    pcVar1 = (char *)0x20;
    *pcVar1 = *pcVar1 + '\x01';
  } while (*pcVar1 != '\0');
  *(undefined1 *)0x20 = 0;
  do {
    if (9 < *(byte *)0x20) {
      return;
    }
    pcVar1 = (char *)(iVar4 + (uint)*(byte *)0x20);
    *pcVar1 = *pcVar1 + '0';
    pcVar1 = (char *)0x20;
    *pcVar1 = *pcVar1 + '\x01';
  } while (*pcVar1 != '\0');
  return;
}


// ---- FUN_01e8_014b @ 01e8:014b

void FUN_01e8_014b(byte *param_1,char param_2,undefined4 param_3)

{
  int iVar1;
  undefined2 uVar2;
  
  *param_1 = 0;
  do {
    iVar1 = (int)param_3;
    uVar2 = (undefined2)((ulong)param_3 >> 0x10);
    if ((byte)(param_2 - 1U) < *param_1) break;
    if (*(char *)(iVar1 + (uint)*param_1) != '0') {
      return;
    }
    *(undefined1 *)(iVar1 + (uint)*param_1) = 0x20;
    *param_1 = *param_1 + 1;
  } while (*param_1 != 0);
  *param_1 = param_2 - 1U;
  *(undefined1 *)(iVar1 + (uint)(byte)(param_2 - 1U)) = 0x30;
  return;
}


// ---- UTNTX2_01a4 @ 01e8:01a4

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

char __stdcall16far
UTNTX2_01a4(byte param_1,undefined1 *param_2,undefined2 param_3,undefined2 param_4)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined2 uVar3;
  undefined1 extraout_AH;
  int iVar4;
  undefined1 *puVar5;
  undefined1 *puVar6;
  undefined2 uVar7;
  
  uVar3 = _caseD_2c;
  uVar7 = (undefined2)((ulong)param_2 >> 0x10);
  puVar5 = (undefined1 *)param_2;
  FUN_01e8_005d(puVar5,uVar7,param_3,param_4);
  if (2 < param_1) {
    param_1 = 2;
  }
                    /* WARNING: Switch is manually overridden */
  switch(param_1) {
  case 0:
    return '\n';
  case 1:
    FUN_01e8_014b(0x22,uVar3,CONCAT11(extraout_AH,10),puVar5,uVar7);
    break;
  case 2:
    FUN_01e8_014b(0x22,uVar3,CONCAT11(extraout_AH,10),puVar5,uVar7);
    puVar6 = puVar5 + *(byte *)0x22;
    for (iVar4 = 10; iVar4 != 0; iVar4 = iVar4 + -1) {
      puVar2 = puVar5;
      puVar5 = puVar5 + 1;
      puVar1 = puVar6;
      puVar6 = puVar6 + 1;
      *puVar2 = *puVar1;
    }
  }
  return '\n' - *(char *)0x22;
}


// ---- UTNTX2_0246 @ 01e8:0246

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far UTNTX2_0246(char *param_1,int *param_2,uint param_3)

{
  char *pcVar1;
  char *pcVar2;
  int iVar3;
  char *pcVar4;
  char *pcVar5;
  undefined2 unaff_SS;
  char acStack_16 [16];
  int local_6;
  
  local_6 = 0xf;
  *param_2 = 0;
  while (9 < param_3) {
    acStack_16[local_6] = (char)((ulong)param_3 % 10) + '0';
    param_3 = param_3 / 10;
    local_6 = local_6 + -1;
    *param_2 = *param_2 + 1;
  }
  acStack_16[local_6] = (char)param_3 + '0';
  iVar3 = *param_2 + 1;
  *param_2 = iVar3;
  pcVar4 = acStack_16 + local_6;
  pcVar5 = (char *)param_1;
  for (; iVar3 != 0; iVar3 = iVar3 + -1) {
    pcVar2 = pcVar5;
    pcVar5 = pcVar5 + 1;
    pcVar1 = pcVar4;
    pcVar4 = pcVar4 + 1;
    *pcVar2 = *pcVar1;
  }
  return 2;
}


// ---- UTNTX2_02de @ 01e8:02de

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far UTNTX2_02de(byte *param_1,uint *param_2,uint param_3)

{
  byte *pbVar1;
  byte *pbVar2;
  undefined2 uVar3;
  byte *pbVar4;
  uint uVar5;
  byte *pbVar6;
  undefined2 unaff_SS;
  byte local_10;
  byte local_e [8];
  uint local_6;
  
  uVar3 = _caseD_2c;
  *param_2 = 1;
  local_e[0] = *(byte *)0x24;
  local_10 = 0;
  do {
    if (3 < local_10) break;
    local_e[*param_2] = *(byte *)(((byte)(param_3 >> ((3 - local_10 & 7) << 2)) & 0xf) + 0x24);
    *param_2 = *param_2 + 1;
    local_10 = local_10 + 1;
  } while (local_10 != 0);
  for (local_6 = 1; (local_6 < *param_2 && (local_e[local_6] == *(byte *)0x24));
      local_6 = local_6 + 1) {
  }
  if (*param_2 == local_6) {
    local_6 = *param_2 - 1;
  }
  if (*(byte *)0x2d < local_e[local_6]) {
    local_6 = local_6 - 1;
  }
  uVar5 = *param_2;
  local_e[uVar5] = 0x48;
  uVar5 = (uVar5 + 1) - local_6;
  *param_2 = uVar5;
  pbVar4 = local_e + local_6;
  pbVar6 = (byte *)param_1;
  for (; uVar5 != 0; uVar5 = uVar5 - 1) {
    pbVar2 = pbVar6;
    pbVar6 = pbVar6 + 1;
    pbVar1 = pbVar4;
    pbVar4 = pbVar4 + 1;
    *pbVar2 = *pbVar1;
  }
  return 2;
}


// ---- UTNTX2_03dc @ 01e8:03dc

undefined2 __stdcall16far
UTNTX2_03dc(undefined4 param_1,int *param_2,undefined2 param_3,undefined2 param_4)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 unaff_SS;
  int local_a;
  int local_8;
  undefined2 local_6;
  
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  local_6 = UTNTX2_02de(iVar1,uVar2,&local_8,unaff_SS,param_4);
  *(undefined1 *)(iVar1 + local_8 + -1) = 0x3a;
  UTNTX2_02de(iVar1 + local_8,uVar2,&local_a,unaff_SS,param_3);
  *param_2 = local_8 + local_a;
  return 2;
}


// ---- UTNTX2_0436 @ 01e8:0436

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far UTNTX2_0436(char *param_1,uint *param_2)

{
  char *pcVar1;
  char *pcVar2;
  byte bVar3;
  undefined2 uVar4;
  int iVar5;
  uint uVar6;
  int iVar7;
  char *pcVar8;
  char *pcVar9;
  undefined2 uVar10;
  undefined2 unaff_SS;
  bool bVar11;
  byte local_9;
  
  uVar4 = _caseD_2c;
  local_9 = 0;
  do {
    bVar11 = local_9 == 3;
    pcVar9 = (char *)param_1;
    uVar10 = (undefined2)((ulong)param_1 >> 0x10);
    if (3 < local_9) break;
    bVar3 = (&stack0x000c)[(byte)(3 - local_9)];
    uVar6 = (uint)(byte)(local_9 * '\x02' + 1);
    pcVar9[uVar6] = *(char *)((bVar3 >> 4) + 0x44);
    pcVar9[uVar6 + 1] = *(char *)((bVar3 & 0xf) + 0x44);
    local_9 = local_9 + 1;
    bVar11 = local_9 == 0;
  } while (!bVar11);
  *param_1 = '0';
  pcVar9[9] = 'H';
  iVar5 = 10;
  pcVar8 = pcVar9;
  do {
    iVar7 = iVar5;
    iVar5 = iVar7;
    if (iVar7 == 0) goto LAB_01e8_04ac;
    do {
      if (iVar5 == 0) break;
      iVar5 = iVar5 + -1;
      pcVar1 = pcVar8;
      pcVar8 = pcVar8 + 1;
      bVar11 = *pcVar1 == '0';
    } while (bVar11);
  } while (bVar11);
  iVar7 = iVar7 - iVar5;
LAB_01e8_04ac:
  local_9 = (char)iVar7 - 1;
  if (0x39 < (byte)pcVar9[local_9]) {
    local_9 = (char)iVar7 - 2;
  }
  uVar6 = (uint)(byte)(10 - local_9);
  *param_2 = uVar6;
  pcVar8 = pcVar9 + local_9;
  for (; uVar6 != 0; uVar6 = uVar6 - 1) {
    pcVar2 = pcVar9;
    pcVar9 = pcVar9 + 1;
    pcVar1 = pcVar8;
    pcVar8 = pcVar8 + 1;
    *pcVar2 = *pcVar1;
  }
  return 2;
}


// ---- UTNTX2_04ed @ 01e8:04ed

undefined2 __stdcall16far UTNTX2_04ed(int *param_1,undefined4 param_2,uint param_3)

{
  byte bVar1;
  undefined2 uVar2;
  undefined2 local_a;
  undefined2 local_8;
  undefined2 local_6;
  
  *param_1 = 0;
  if (param_3 == 0) {
LAB_01e8_057d:
    uVar2 = 0xffff;
  }
  else {
    local_6 = 10;
    uVar2 = (undefined2)((ulong)param_2 >> 0x10);
    if ((1 < param_3) && (*(char *)((int)param_2 + (param_3 - 1)) == 'H')) {
      local_6 = 0x10;
      param_3 = param_3 - 1;
    }
    local_a = 0;
    do {
      if (param_3 - 1 < local_a) break;
      bVar1 = *(byte *)((int)param_2 + local_a);
      local_8 = local_6;
      if ((bVar1 < 0x30) || (0x39 < bVar1)) {
        if ((0x40 < bVar1) && (bVar1 < 0x47)) {
          bVar1 = bVar1 - 0x37;
          goto LAB_01e8_0568;
        }
      }
      else {
        bVar1 = bVar1 - 0x30;
LAB_01e8_0568:
        local_8 = (uint)bVar1;
      }
      if (local_6 <= local_8) {
        *param_1 = 0;
        goto LAB_01e8_057d;
      }
      *param_1 = local_6 * *param_1 + local_8;
      local_a = local_a + 1;
    } while (local_a != 0);
    uVar2 = 2;
  }
  return uVar2;
}


// ---- UTNTX2_06fe @ 01e8:06fe

undefined2 __stdcall16far UTNTX2_06fe(int *param_1,undefined4 param_2,uint param_3)

{
  byte bVar1;
  uint uVar2;
  int iVar3;
  int *piVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  byte local_8;
  byte local_7;
  uint local_6;
  
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  piVar4 = (int *)param_1;
  *param_1 = 0;
  piVar4[1] = 0;
  local_7 = 10;
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  if ((1 < param_3) && (*(char *)((int)param_2 + (param_3 - 1)) == 'H')) {
    local_7 = 0x10;
    param_3 = param_3 - 1;
  }
  if (param_3 == 0) {
LAB_01e8_0797:
    uVar5 = 0xffff;
  }
  else {
    local_6 = 0;
    do {
      if (param_3 - 1 < local_6) break;
      bVar1 = *(byte *)((int)param_2 + local_6);
      local_8 = local_7;
      if ((bVar1 < 0x30) || (0x39 < bVar1)) {
        if ((0x40 < bVar1) && (bVar1 < 0x47)) {
          local_8 = bVar1 - 0x37;
        }
      }
      else {
        local_8 = bVar1 - 0x30;
      }
      if (local_7 <= local_8) {
        *param_1 = 0;
        piVar4[1] = 0;
        goto LAB_01e8_0797;
      }
      iVar3 = 0;
      uVar2 = LQ_DWORD_DIVIDE_0050();
      *param_1 = uVar2 + local_8;
      piVar4[1] = iVar3 + (uint)CARRY2(uVar2,(uint)local_8);
      local_6 = local_6 + 1;
    } while (local_6 != 0);
    uVar5 = 2;
  }
  return uVar5;
}


