// ---- FUN_0154_0002 @ 0154:0002

int FUN_0154_0002(int param_1,int param_2)

{
  if (param_2 == 0) {
    param_2 = param_1;
  }
  else {
    if (param_1 == 3) {
      param_2 = param_1;
    }
    if ((param_1 == 2) && (param_2 != 2)) {
      param_2 = 3;
    }
    if ((param_1 == 1) && (param_2 != 1)) {
      param_2 = 3;
    }
  }
  return param_2;
}


// ---- FUN_0154_0049 @ 0154:0049

void FUN_0154_0049(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
                  undefined2 *param_5)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_5 >> 0x10);
  puVar1 = (undefined2 *)param_5;
  *param_5 = param_4;
  puVar1[1] = param_3;
  puVar1[2] = param_2;
  puVar1[3] = param_1;
  return;
}


// ---- FUN_0154_006e @ 0154:006e

int FUN_0154_006e(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  int iVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  undefined1 local_22 [8];
  int local_1a;
  int local_18;
  byte *local_16;
  int local_12;
  int local_10;
  byte *local_e;
  int local_c;
  int local_a;
  int iStack_8;
  undefined4 local_6;
  undefined2 uVar7;
  
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  iVar5 = (int)((ulong)param_3 >> 0x10);
  iVar3 = (int)param_3;
  DEFI05_31_OCT_83_0002(iVar3,iVar5,iVar2,uVar4);
  _local_a = CONCAT22(iVar5,iVar3);
  if (iVar5 == 0 && iVar3 == 0) {
switchD_0154_00eb_default:
    local_12 = -0x164;
  }
  else {
    local_6 = (byte *)CONCAT22(iVar5,(byte *)(iVar3 + 4));
    local_18 = *(int *)(iVar2 + 10);
    local_1a = *(int *)(iVar2 + 0xc);
    local_e = (byte *)(iVar3 + *(int *)(iVar3 + 1) + -1);
    local_12 = 0;
    local_c = iVar5;
    for (; (byte *)local_6 < local_e;
        local_6 = (byte *)CONCAT22((int)((ulong)local_6 >> 0x10),(byte *)local_6 + 4)) {
      if (4 < *local_6) goto switchD_0154_00eb_default;
      uVar6 = (undefined2)((ulong)local_6 >> 0x10);
      uVar4 = (undefined2)param_1;
      uVar7 = (undefined2)((ulong)param_1 >> 0x10);
                    /* WARNING: Switch is manually overridden */
      switch(*local_6) {
      case 0:
        FUN_0154_0049(*(undefined2 *)((byte *)local_6 + 1),1,local_1a,local_18,local_22,unaff_SS);
        local_10 = DEHK06_17_FEB_84_03b5(local_22,unaff_SS,uVar4,uVar7);
        local_18 = local_18 + *(int *)((byte *)local_6 + 1);
        break;
      case 1:
        iVar2 = *(int *)((byte *)local_6 + 1);
        local_18 = local_18 - iVar2;
        iVar1 = local_18 + 1;
        iVar3 = 1;
        iVar5 = local_1a;
        goto LAB_0154_01a2;
      case 2:
        FUN_0154_0049(1,*(undefined2 *)((byte *)local_6 + 1),local_1a,local_18,local_22,unaff_SS);
        local_10 = DEHK06_17_FEB_84_03b5(local_22,unaff_SS,uVar4,uVar7);
        local_1a = local_1a + *(int *)((byte *)local_6 + 1);
        break;
      case 3:
        iVar3 = *(int *)((byte *)local_6 + 1);
        local_1a = local_1a - iVar3;
        iVar2 = 1;
        iVar5 = local_1a + 1;
        iVar1 = local_18;
LAB_0154_01a2:
        FUN_0154_0049(iVar2,iVar3,iVar5,iVar1,local_22,unaff_SS);
        local_10 = DEHK06_17_FEB_84_03b5(local_22,unaff_SS,uVar4,uVar7);
      }
      if (local_10 < 0) {
        return local_10;
      }
      local_12 = FUN_0154_0002(local_10,local_12);
      local_16 = local_6;
    }
  }
  return local_12;
}


// ---- FUN_0154_01f9 @ 0154:01f9

undefined2 FUN_0154_01f9(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  int iVar4;
  undefined2 unaff_SS;
  undefined1 local_e [8];
  int local_6;
  int iStack_4;
  
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  iVar1 = (int)param_2;
  iVar4 = (int)((ulong)param_3 >> 0x10);
  iVar2 = (int)param_3;
  DEFI05_31_OCT_83_0002(iVar2,iVar4,iVar1,uVar3);
  _local_6 = CONCAT22(iVar4,iVar2);
  if (iVar4 == 0 && iVar2 == 0) {
    uVar3 = 0;
  }
  else {
    FUN_0154_0049(*(undefined2 *)(iVar2 + 3),*(undefined2 *)(iVar2 + 5),*(undefined2 *)(iVar1 + 0xc)
                  ,*(undefined2 *)(iVar1 + 10),local_e,unaff_SS);
    uVar3 = DEHK06_17_FEB_84_03b5(local_e,unaff_SS,(int)param_1,(int)((ulong)param_1 >> 0x10));
  }
  return uVar3;
}


// ---- FUN_0154_0252 @ 0154:0252

undefined2 FUN_0154_0252(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  int iVar4;
  undefined2 unaff_SS;
  undefined1 local_e [8];
  int local_6;
  int iStack_4;
  
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  iVar1 = (int)param_2;
  iVar4 = (int)((ulong)param_3 >> 0x10);
  iVar2 = (int)param_3;
  DEFI05_31_OCT_83_0002(iVar2,iVar4,iVar1,uVar3);
  _local_6 = CONCAT22(iVar4,iVar2);
  if (iVar4 == 0 && iVar2 == 0) {
    uVar3 = 0xfe9c;
  }
  else {
    FUN_0154_0049(*(undefined2 *)(iVar2 + 4),*(undefined2 *)(iVar2 + 6),*(undefined2 *)(iVar1 + 0xc)
                  ,*(undefined2 *)(iVar1 + 10),local_e,unaff_SS);
    uVar3 = DEHK06_17_FEB_84_03b5(local_e,unaff_SS,(int)param_1,(int)((ulong)param_1 >> 0x10));
  }
  return uVar3;
}


// ---- FUN_0154_02ab @ 0154:02ab

int FUN_0154_02ab(undefined4 param_1,int param_2,int param_3,int *param_4)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  int iVar6;
  int iVar7;
  undefined1 local_1a [8];
  int local_12;
  int local_10;
  byte *local_e;
  undefined2 local_c;
  byte *local_a;
  undefined4 local_6;
  undefined2 uVar5;
  
  local_6 = (byte *)CONCAT22(param_4._2_2_,(int *)param_4 + 4);
  local_e = (byte *)((int)(int *)param_4 + *(int *)((int)(int *)param_4 + 5) + -1);
  local_c = param_4._2_2_;
  param_3 = param_3 + *param_4;
  param_2 = param_2 + ((int *)param_4)[1];
  local_12 = 0;
  do {
    if (local_e <= (byte *)local_6) {
      return local_12;
    }
    if (4 < *local_6) {
      return -0x164;
    }
    uVar4 = (undefined2)((ulong)local_6 >> 0x10);
    uVar3 = (undefined2)param_1;
    uVar5 = (undefined2)((ulong)param_1 >> 0x10);
                    /* WARNING: Switch is manually overridden */
    switch(*local_6) {
    case 0:
      FUN_0154_0049(*(undefined2 *)((byte *)local_6 + 1),1,param_2,param_3,local_1a,unaff_SS);
      local_10 = DEHK06_17_FEB_84_03b5(local_1a,unaff_SS,uVar3,uVar5);
      param_3 = param_3 + *(int *)((byte *)local_6 + 1);
      break;
    case 1:
      iVar1 = *(int *)((byte *)local_6 + 1);
      param_3 = param_3 - iVar1;
      iVar2 = param_3 + 1;
      iVar6 = 1;
      iVar7 = param_2;
      goto LAB_0154_03c0;
    case 2:
      FUN_0154_0049(1,*(undefined2 *)((byte *)local_6 + 1),param_2,param_3,local_1a,unaff_SS);
      local_10 = DEHK06_17_FEB_84_03b5(local_1a,unaff_SS,uVar3,uVar5);
      param_2 = param_2 + *(int *)((byte *)local_6 + 1);
      break;
    case 3:
      iVar6 = *(int *)((byte *)local_6 + 1);
      param_2 = param_2 - iVar6;
      iVar1 = 1;
      iVar7 = param_2 + 1;
      iVar2 = param_3;
LAB_0154_03c0:
      FUN_0154_0049(iVar1,iVar6,iVar7,iVar2,local_1a,unaff_SS);
      local_10 = DEHK06_17_FEB_84_03b5(local_1a,unaff_SS,uVar3,uVar5);
    }
    if (local_10 < 0) {
      return local_10;
    }
    local_12 = FUN_0154_0002(local_10,local_12);
    local_a = local_6;
    local_6 = (byte *)CONCAT22((int)((ulong)local_6 >> 0x10),(byte *)local_6 + 4);
  } while( true );
}


// ---- FUN_0154_0417 @ 0154:0417

void FUN_0154_0417(undefined4 param_1,int param_2,int param_3,int *param_4)

{
  int *piVar1;
  undefined2 uVar2;
  undefined2 unaff_SS;
  undefined1 local_a [8];
  
  uVar2 = (undefined2)((ulong)param_4 >> 0x10);
  piVar1 = (int *)param_4;
  FUN_0154_0049(*(undefined2 *)((int)piVar1 + 7),*(undefined2 *)((int)piVar1 + 9),
                param_2 + piVar1[1],param_3 + *param_4,local_a,unaff_SS);
  DEHK06_17_FEB_84_03b5(local_a,unaff_SS,(int)param_1,(int)((ulong)param_1 >> 0x10));
  return;
}


// ---- FUN_0154_0454 @ 0154:0454

void FUN_0154_0454(undefined4 param_1,int param_2,int param_3,int *param_4)

{
  int *piVar1;
  undefined2 uVar2;
  undefined2 unaff_SS;
  undefined1 local_a [8];
  
  uVar2 = (undefined2)((ulong)param_4 >> 0x10);
  piVar1 = (int *)param_4;
  FUN_0154_0049(piVar1[4],piVar1[5],param_2 + piVar1[1],param_3 + *param_4,local_a,unaff_SS);
  DEHK06_17_FEB_84_03b5(local_a,unaff_SS,(int)param_1,(int)((ulong)param_1 >> 0x10));
  return;
}


// ---- FUN_0154_0491 @ 0154:0491

int FUN_0154_0491(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  int iVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  int iVar6;
  undefined2 uVar7;
  int local_c;
  int local_6;
  
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  iVar6 = (int)((ulong)param_3 >> 0x10);
  iVar3 = (int)param_3;
  DEFI05_31_OCT_83_0002(iVar3,iVar6,iVar2,uVar5);
  if (iVar6 == 0 && iVar3 == 0) {
    local_c = -0x164;
  }
  else {
    local_6 = 0;
    local_c = 0;
    while (DEFI17_01_APR_84_0002(0xff,local_6,0,iVar3,iVar6), local_6 != 0) {
      if (2 < *(byte *)(local_6 + 4)) {
        if (local_c != 0) {
          return local_c;
        }
        return 2;
      }
      uVar4 = (undefined2)param_1;
      uVar7 = (undefined2)((ulong)param_1 >> 0x10);
                    /* WARNING: Switch is manually overridden */
      switch(*(undefined1 *)(local_6 + 4)) {
      case 0:
        iVar1 = FUN_0154_0454(uVar4,uVar7,*(undefined2 *)(iVar2 + 0xc),*(undefined2 *)(iVar2 + 10),
                              local_6,0);
        break;
      case 1:
        iVar1 = FUN_0154_02ab(uVar4,uVar7,*(undefined2 *)(iVar2 + 0xc),*(undefined2 *)(iVar2 + 10),
                              local_6,0);
        break;
      case 2:
        iVar1 = FUN_0154_0417(uVar4,uVar7,*(undefined2 *)(iVar2 + 0xc),*(undefined2 *)(iVar2 + 10),
                              local_6,0);
      }
      if (iVar1 < 0) {
        return iVar1;
      }
      local_c = FUN_0154_0002(iVar1,local_c);
    }
    if (local_c == 0) {
      local_c = 2;
    }
  }
  return local_c;
}


// ---- FUN_0154_058a @ 0154:058a

uint FUN_0154_058a(undefined2 param_1,undefined4 param_2,undefined4 param_3,undefined1 *param_4)

{
  uint uVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  uint local_e;
  int local_6;
  
  local_6 = 0;
  local_e = 0;
  while( true ) {
    DEFI07_31_OCT_83_0002(0xff,param_1,local_6,0,(int)param_3,(int)((ulong)param_3 >> 0x10));
    if (local_6 == 0) {
      if (local_e == 0) {
        local_e = 2;
      }
      return local_e;
    }
    if (10 < *(byte *)(local_6 + 3)) break;
    if (((*(char *)(local_6 + 3) == '\x01') ||
        (((*(char *)(local_6 + 3) == '\x03' && (*(char *)(local_6 + 4) != '\x01')) ||
         (*(char *)(local_6 + 3) == '\x02')))) || (*(char *)(local_6 + 3) == '\a')) {
      uVar5 = (undefined2)((ulong)param_4 >> 0x10);
      puVar2 = (undefined1 *)param_4;
      puVar3 = puVar2;
      DEFI05_31_OCT_83_0002(puVar2,uVar5,local_6,0);
      uVar4 = (undefined2)param_2;
      uVar6 = (undefined2)((ulong)param_2 >> 0x10);
                    /* WARNING: Switch is manually overridden */
      switch(*puVar3) {
      case 0:
        uVar1 = FUN_0154_0252(uVar4,uVar6,local_6,0,puVar2,uVar5);
        break;
      case 1:
        uVar1 = FUN_0154_006e(uVar4,uVar6,local_6,0,puVar2,uVar5);
        break;
      case 2:
        uVar1 = FUN_0154_01f9(uVar4,uVar6,local_6,0,puVar2,uVar5);
        break;
      case 3:
        uVar1 = FUN_0154_0491(uVar4,uVar6,local_6,0,puVar2,uVar5);
      }
      if (0x7fff < uVar1) {
        return uVar1;
      }
      local_e = FUN_0154_0002(uVar1,local_e);
    }
  }
  return 0xfe9c;
}


// ---- DEFI26_18_FEB_84_069e @ 0154:069e

void __stdcall16far
DEFI26_18_FEB_84_069e(undefined2 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  int iVar1;
  undefined2 uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  uVar2 = (undefined2)param_2;
  uVar5 = (undefined2)((ulong)param_3 >> 0x10);
  iVar3 = (int)param_3;
  iVar1 = DEHK06_17_FEB_84_03b5(iVar3 + 8,uVar5,uVar2,uVar4);
  if (iVar1 != 1) {
    if ((iVar1 == 2) && (iVar1 = DEHK06_17_FEB_84_03b5(uVar2,uVar4,iVar3 + 8,uVar5), iVar1 == 2)) {
      return;
    }
    FUN_0154_058a(param_1,uVar2,uVar4,iVar3,uVar5,(int)param_4,(int)((ulong)param_4 >> 0x10));
  }
  return;
}


