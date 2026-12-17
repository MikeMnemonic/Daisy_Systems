// ---- FUN_008d_0002 @ 008d:0002

void FUN_008d_0002(char *param_1)

{
  UTARI2_0002((uint)(byte)(*param_1 - 1) * 0x14 + 5,(char *)param_1,(int)((ulong)param_1 >> 0x10));
  return;
}


// ---- FUN_008d_0022 @ 008d:0022

void FUN_008d_0022(int param_1,byte *param_2,byte *param_3)

{
  byte *pbVar1;
  uint uVar2;
  int iVar3;
  char cVar4;
  uint uVar5;
  byte *pbVar6;
  byte *pbVar7;
  undefined2 uVar8;
  undefined2 unaff_DS;
  undefined1 in_ZF;
  
  uVar8 = (undefined2)((ulong)param_3 >> 0x10);
  pbVar7 = (byte *)param_3 + 1;
  uVar2 = (uint)*param_3;
  do {
    uVar5 = uVar2;
    uVar2 = uVar5;
    if (uVar5 == 0) goto LAB_008d_003d;
    do {
      if (uVar2 == 0) break;
      uVar2 = uVar2 - 1;
      pbVar1 = pbVar7;
      pbVar7 = pbVar7 + 1;
      in_ZF = *pbVar1 == 0x2e;
    } while (!(bool)in_ZF);
  } while (!(bool)in_ZF);
  uVar5 = uVar5 - uVar2;
LAB_008d_003d:
  cVar4 = (char)uVar5 + -1;
  *(char *)0x0 = cVar4;
  if (cVar4 == -1) {
    *(byte *)0x0 = *param_3;
  }
  if (0x13U - param_1 < (uint)*(byte *)0x0) {
    *(undefined1 *)0x0 = (char)(0x13U - param_1);
  }
  pbVar7 = (byte *)param_3 + *(byte *)0x0;
  pbVar6 = (byte *)param_2;
  for (iVar3 = param_1; pbVar7 = pbVar7 + 1, iVar3 != 0; iVar3 = iVar3 + -1) {
    pbVar1 = pbVar6;
    pbVar6 = pbVar6 + 1;
    *pbVar7 = *pbVar1;
  }
  *param_3 = *(char *)0x0 + (char)param_1;
  return;
}


// ---- FUN_008d_0097 @ 008d:0097

uint FUN_008d_0097(undefined4 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
                  undefined2 param_5,undefined2 param_6,undefined4 param_7,undefined1 *param_8,
                  undefined4 param_9)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined4 *puVar3;
  int iVar4;
  undefined1 *puVar5;
  undefined1 *puVar6;
  undefined1 *puVar7;
  undefined2 uVar8;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  uint local_34;
  undefined1 local_32 [20];
  undefined1 local_1e [16];
  undefined4 local_e;
  undefined2 local_a;
  undefined2 local_8;
  undefined4 *local_6;
  undefined2 local_4;
  
  puVar3 = (undefined4 *)*(undefined4 *)((int)param_9 + 0x1a);
  local_4 = (undefined2)((ulong)puVar3 >> 0x10);
  local_6 = (undefined4 *)puVar3;
  local_e = *puVar3;
  uVar8 = (undefined2)((ulong)param_8 >> 0x10);
  puVar5 = (undefined1 *)param_8;
  puVar6 = puVar5;
  FUN_008d_0002(puVar5,uVar8);
  puVar7 = local_32;
  for (iVar4 = 0x14; iVar4 != 0; iVar4 = iVar4 + -1) {
    puVar2 = puVar7;
    puVar7 = puVar7 + 1;
    puVar1 = puVar6;
    puVar6 = puVar6 + 1;
    *puVar2 = *puVar1;
  }
  puVar7 = puVar5;
  FUN_008d_0002(puVar5,uVar8);
  FUN_008d_0022(4,1,unaff_DS,puVar7,uVar8);
  iVar4 = FILEL_00f3(local_1e,unaff_SS,puVar5,uVar8,(int)local_e,(int)((ulong)local_e >> 0x10));
  if (iVar4 < 0) {
    local_34 = 2;
  }
  else {
    iVar4 = FILEL_00bd(&local_a,unaff_SS,1,puVar5,uVar8,(int)local_e,(int)((ulong)local_e >> 0x10));
    if (iVar4 < 0) {
      local_34 = 0xfdb3;
    }
    else {
      local_34 = FILEL_002d(local_a,local_8,(int)local_e,(int)((ulong)local_e >> 0x10));
    }
  }
  FUN_008d_0002(puVar5,uVar8);
  puVar7 = local_32;
  for (iVar4 = 0x14; iVar4 != 0; iVar4 = iVar4 + -1) {
    puVar2 = puVar5;
    puVar5 = puVar5 + 1;
    puVar1 = puVar7;
    puVar7 = puVar7 + 1;
    *puVar2 = *puVar1;
  }
  if (-1 < (int)local_34) {
    local_34 = DBXL_00ab((int)param_1,(int)((ulong)param_1 >> 0x10),param_2,param_3,param_4,param_5,
                         param_6,(int)param_7,(int)((ulong)param_7 >> 0x10));
  }
  if ((0x7fff < local_34) && (local_34 != 0xfdb3)) {
    local_34 = 0xfee0;
  }
  return local_34;
}


// ---- DESTOR_20_MAY_84_0198 @ 008d:0198

uint __stdcall16far DESTOR_20_MAY_84_0198(undefined2 param_1,undefined2 param_2,undefined4 param_3)

{
  undefined4 *puVar1;
  undefined4 uVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 unaff_SS;
  uint local_2a;
  undefined1 local_28 [2];
  undefined2 local_26;
  uint local_1c;
  uint local_1a;
  undefined2 local_18;
  undefined2 uStack_16;
  undefined4 local_14;
  int local_10;
  undefined2 uStack_e;
  undefined4 local_c;
  undefined4 *local_8;
  undefined2 uStack_6;
  
  uVar7 = (undefined2)((ulong)param_3 >> 0x10);
  iVar5 = (int)param_3;
  local_c = *(undefined4 *)(iVar5 + 2);
  puVar1 = (undefined4 *)*(undefined4 *)(iVar5 + 0x1a);
  uStack_6 = (undefined2)((ulong)puVar1 >> 0x10);
  local_8 = (undefined4 *)puVar1;
  uStack_16 = (undefined2)((ulong)*puVar1 >> 0x10);
  local_18 = (undefined2)*puVar1;
  uVar2 = *(undefined4 *)((int)local_c + 0x6e);
  uStack_e = (undefined2)((ulong)uVar2 >> 0x10);
  local_10 = (int)uVar2;
  if (*(int *)((int)local_8 + 6) != 0 || *(int *)(local_8 + 1) != 0) {
    FILEL_002d(*(undefined2 *)(local_8 + 1),*(undefined2 *)((int)local_8 + 6),local_18,uStack_16);
  }
  *(undefined2 *)(local_8 + 1) = 0;
  *(undefined2 *)((int)local_8 + 6) = 0;
  uVar3 = DEBLKU_16_FEB_83_060e(iVar5,uVar7);
  if ((int)uVar3 < 0) {
    return uVar3;
  }
  local_14 = 0;
  uVar3 = DBXL_0009(&local_14,unaff_SS,1,param_1,(int)*(undefined4 *)(local_10 + 0x10),
                    (int)((ulong)*(undefined4 *)(local_10 + 0x10) >> 0x10));
  if (0x7fff < uVar3) {
    return 0xfedf;
  }
  iVar4 = FILEL_00f3(local_28,unaff_SS,(int)local_14,(int)((ulong)local_14 >> 0x10),local_18,
                     uStack_16);
  uVar6 = (undefined2)local_14;
  uVar8 = (undefined2)((ulong)local_14 >> 0x10);
  if (iVar4 < 0) {
    local_2a = FILEL_00ab(0xeee,param_2,0xffff,uVar6,uVar8,local_18,uStack_16);
    if (-1 < (int)local_2a) {
      local_2a = FILEL_00bd(local_8 + 1,uStack_6,1,(int)local_14,(int)((ulong)local_14 >> 0x10),
                            local_18,uStack_16);
    }
  }
  else {
    if ((local_1a | local_1c) != 0) {
      local_2a = FUN_008d_0097(local_8 + 1,uStack_6,local_26,param_2,0xffff,
                               CONCAT11((char)((local_1a | local_1c) >> 8),1),param_1,local_10,
                               uStack_e,uVar6,uVar8,iVar5,uVar7);
      goto LAB_008d_030a;
    }
    local_2a = FILEL_00bd(local_8 + 1,uStack_6,1,uVar6,uVar8,local_18,uStack_16);
  }
  if (0x7fff < local_2a) {
    local_2a = 0xfee0;
  }
LAB_008d_030a:
  iVar4 = (int)((ulong)local_14 >> 0x10);
  if ((iVar4 != 0 || (int)local_14 != 0) && (uVar3 = SYSL_0090((int)local_14,iVar4), 0x7fff < uVar3)
     ) {
    local_2a = 0xfeca;
  }
  if (-1 < (int)local_2a) {
    local_2a = DEHK12_24_JAN_84_1007(iVar5,uVar7);
  }
  uStack_6 = (undefined2)((ulong)*(undefined4 *)(iVar5 + 0x1a) >> 0x10);
  local_8 = (undefined4 *)*(undefined4 *)(iVar5 + 0x1a);
  if (((*(int *)((int)local_8 + 6) != 0 || *(int *)((int)local_8 + 4) != 0) &&
      (uVar3 = FILEL_002d(*(undefined2 *)((int)local_8 + 4),*(undefined2 *)((int)local_8 + 6),
                          local_18,uStack_16), 0x7fff < uVar3)) && (-1 < (int)local_2a)) {
    local_2a = 0xfee3;
  }
  *(undefined2 *)((int)local_8 + 4) = 0;
  *(undefined2 *)((int)local_8 + 6) = 0;
  return local_2a;
}


