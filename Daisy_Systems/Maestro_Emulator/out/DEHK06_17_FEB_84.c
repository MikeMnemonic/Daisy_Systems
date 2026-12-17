// ---- DEHK06_17_FEB_84_0002 @ 0180:0002

void __stdcall16far DEHK06_17_FEB_84_0002(undefined4 param_1,undefined4 param_2)

{
  undefined2 unaff_SS;
  undefined1 local_6 [2];
  
  DEHK06_17_FEB_84_0261
            (local_6,unaff_SS,(int)param_1,(int)((ulong)param_1 >> 0x10),(int)param_2,
             (int)((ulong)param_2 >> 0x10));
  return;
}


// ---- DEHK06_17_FEB_84_004e @ 0180:004e

void __stdcall16far
DEHK06_17_FEB_84_004e
          (undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
          undefined4 param_5)

{
  undefined2 unaff_SS;
  undefined2 local_e;
  undefined2 local_c;
  undefined2 local_a;
  undefined2 local_8;
  
  local_e = param_4;
  local_c = param_3;
  local_a = param_2;
  local_8 = param_1;
  DEHK06_17_FEB_84_0002(&local_e,unaff_SS,(int)param_5,(int)((ulong)param_5 >> 0x10));
  return;
}


// ---- DEHK06_17_FEB_84_00d0 @ 0180:00d0

int __stdcall16far DEHK06_17_FEB_84_00d0(undefined2 *param_1,undefined4 param_2,undefined4 param_3)

{
  int iVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_3 >> 0x10);
  iVar1 = DEHK06_17_FEB_84_0261
                    ((undefined2 *)param_1,(int)((ulong)param_1 >> 0x10),(int)param_2,
                     (int)((ulong)param_2 >> 0x10),(int)param_3,uVar2);
  if ((iVar1 == -0x259) || (iVar1 == 2)) {
    *(undefined2 *)((int)param_3 + 0x13e) = *param_1;
    iVar1 = 2;
  }
  return iVar1;
}


// ---- DEHK06_17_FEB_84_0118 @ 0180:0118

undefined2 __stdcall16far DEHK06_17_FEB_84_0118(int *param_1,undefined2 *param_2,undefined4 param_3)

{
  undefined2 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  byte bVar6;
  bool bVar7;
  undefined1 local_18 [2];
  int local_16;
  int iStack_14;
  int local_12;
  undefined2 local_10;
  undefined2 local_e;
  undefined2 local_c;
  undefined2 local_a;
  undefined4 local_8;
  
  uVar1 = DAT_0180_0000;
  bVar6 = 0;
  iVar4 = (int)((ulong)param_3 >> 0x10);
  iVar3 = (int)param_3;
  local_8 = *(undefined4 *)(iVar3 + 2);
  uVar5 = (undefined2)((ulong)local_8 >> 0x10);
  *param_1 = 0;
  local_12 = 0;
  local_10 = 0;
  local_e = 0;
  local_c = *(undefined2 *)((int)local_8 + 0x5a);
  local_a = *(undefined2 *)((int)local_8 + 0x5c);
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  iVar2 = DEFI20_14_JUL_83_0002(((undefined2 *)param_2)[1],*param_2,local_a,local_c,0,0);
  if ((((uint)bVar6 << 7 | iVar2 << 8) & 0x100) == 0) {
    return 0xfda8;
  }
  if (*(int *)0x0 != -2) {
    local_16 = 0;
    iStack_14 = 0;
    do {
      iVar2 = iVar3;
      DEFI10_14_MAY_84_0002
                (CONCAT11((char)((uint)local_18 >> 8),7),iVar3,iVar4,local_18,unaff_SS,local_16,
                 iStack_14);
      if (iVar4 == 0 && iVar2 == 0) {
        bVar7 = *(int *)(iVar3 + 0x13e) == *param_1;
        goto LAB_0180_0250;
      }
      local_16 = iVar2;
      iStack_14 = iVar4;
      DEFI07_31_OCT_83_0002(0xff,1,0,0,iVar2,iVar4);
      bVar6 = 0;
      if (iVar4 == 0 && iVar2 == 0) {
        return 0xfe5f;
      }
      local_10 = *(undefined2 *)(iVar2 + 10);
      local_e = *(undefined2 *)(iVar2 + 0xc);
      local_c = *(undefined2 *)(iVar2 + 0x13);
      local_a = *(undefined2 *)(iVar2 + 0x11);
      local_12 = local_12 + 1;
      iVar2 = DEFI20_14_JUL_83_0002
                        (((undefined2 *)param_2)[1],*param_2,local_a,local_c,local_e,local_10);
    } while ((((uint)bVar6 << 7 | iVar2 << 8) & 0x100) == 0);
    *param_1 = local_12;
    if (*(int *)0x0 == -1) {
      bVar7 = *(int *)(iVar3 + 0x13e) == local_12;
LAB_0180_0250:
      if (!bVar7) {
        return 0xfda7;
      }
    }
    else if (*(int *)0x0 != -2) {
      return 0xfdb0;
    }
  }
  return 2;
}


// ---- DEHK06_17_FEB_84_0261 @ 0180:0261

undefined2 __stdcall16far DEHK06_17_FEB_84_0261(int *param_1,undefined4 param_2,undefined4 param_3)

{
  undefined2 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  bool bVar6;
  int local_1c;
  undefined1 local_16 [2];
  int local_14;
  int iStack_12;
  undefined2 local_10;
  undefined2 local_e;
  undefined2 local_c;
  undefined2 local_a;
  undefined4 local_8;
  
  uVar1 = DAT_0180_0000;
  iVar4 = (int)((ulong)param_3 >> 0x10);
  iVar3 = (int)param_3;
  local_8 = *(undefined4 *)(iVar3 + 2);
  uVar5 = (undefined2)((ulong)local_8 >> 0x10);
  *param_1 = 0;
  local_1c = 0;
  local_10 = 0;
  local_e = 0;
  local_c = *(undefined2 *)((int)local_8 + 0x5a);
  local_a = *(undefined2 *)((int)local_8 + 0x5c);
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  iVar2 = DEHK06_17_FEB_84_03b5((int)param_2,uVar5,&local_10,unaff_SS);
  if (iVar2 != 1) {
    return 0xfda8;
  }
  if (*(int *)0x0 != -2) {
    local_14 = 0;
    iStack_12 = 0;
    do {
      iVar2 = iVar3;
      DEFI10_14_MAY_84_0002
                (CONCAT11((char)((uint)local_16 >> 8),7),iVar3,iVar4,local_16,unaff_SS,local_14,
                 iStack_12);
      if (iVar4 == 0 && iVar2 == 0) {
        bVar6 = *(int *)(iVar3 + 0x13e) == *param_1;
        goto LAB_0180_03a4;
      }
      local_14 = iVar2;
      iStack_12 = iVar4;
      DEFI07_31_OCT_83_0002(0xff,1,0,0,iVar2,iVar4);
      if (iVar4 == 0 && iVar2 == 0) {
        return 0xfe5f;
      }
      local_10 = *(undefined2 *)(iVar2 + 10);
      local_e = *(undefined2 *)(iVar2 + 0xc);
      local_c = *(undefined2 *)(iVar2 + 0x13);
      local_a = *(undefined2 *)(iVar2 + 0x11);
      local_1c = local_1c + 1;
      iVar2 = DEHK06_17_FEB_84_03b5((int)param_2,uVar5,&local_10,unaff_SS);
      if (iVar2 == 3) {
        return 0xfda9;
      }
    } while (iVar2 != 1);
    *param_1 = local_1c;
    if (*(int *)0x0 == -1) {
      bVar6 = *(int *)(iVar3 + 0x13e) == local_1c;
LAB_0180_03a4:
      if (!bVar6) {
        return 0xfda7;
      }
    }
    else if (*(int *)0x0 != -2) {
      return 0xfdb0;
    }
  }
  return 2;
}


// ---- DEHK06_17_FEB_84_03b5 @ 0180:03b5

undefined2 __stdcall16far DEHK06_17_FEB_84_03b5(int *param_1,undefined2 *param_2)

{
  char cVar1;
  int iVar2;
  undefined2 *puVar3;
  int *piVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  byte in_CF;
  byte bVar7;
  
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  puVar3 = (undefined2 *)param_2;
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  piVar4 = (int *)param_1;
  iVar2 = DEFI20_14_JUL_83_0002(piVar4[1],*param_1,puVar3[3],puVar3[2],puVar3[1],*param_2);
  cVar1 = (((uint)in_CF << 7 | iVar2 << 8) & 0x100) != 0;
  bVar7 = 0;
  iVar2 = DEFI20_14_JUL_83_0002
                    (piVar4[1],*param_1 + piVar4[3] + -1,puVar3[3],puVar3[2],puVar3[1],*param_2);
  if ((((uint)bVar7 << 7 | iVar2 << 8) & 0x100) != 0) {
    cVar1 = cVar1 + '\x01';
  }
  bVar7 = 0;
  iVar2 = DEFI20_14_JUL_83_0002
                    (piVar4[1] + piVar4[2] + -1,*param_1,puVar3[3],puVar3[2],puVar3[1],*param_2);
  if ((((uint)bVar7 << 7 | iVar2 << 8) & 0x100) != 0) {
    cVar1 = cVar1 + '\x01';
  }
  bVar7 = 0;
  iVar2 = DEFI20_14_JUL_83_0002
                    (piVar4[1] + piVar4[2] + -1,*param_1 + piVar4[3] + -1,puVar3[3],puVar3[2],
                     puVar3[1],*param_2);
  if ((((uint)bVar7 << 7 | iVar2 << 8) & 0x100) != 0) {
    cVar1 = cVar1 + '\x01';
  }
  if (cVar1 == '\x04') {
    uVar5 = 1;
  }
  else if (cVar1 == '\0') {
    uVar5 = 2;
  }
  else {
    uVar5 = 3;
  }
  return uVar5;
}


