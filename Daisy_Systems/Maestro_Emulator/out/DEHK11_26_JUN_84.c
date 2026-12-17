// ---- FUN_018a_0002 @ 018a:0002

void FUN_018a_0002(undefined4 param_1)

{
  undefined2 local_4;
  
  local_4 = 0;
  do {
    if (0x1d < local_4) {
      return;
    }
    *(undefined1 *)((int)param_1 + local_4) = 0x20;
    local_4 = local_4 + 1;
  } while (local_4 != 0);
  return;
}


// ---- DEHK11_26_JUN_84_0027 @ 018a:0027

void __stdcall16far DEHK11_26_JUN_84_0027(byte *param_1)

{
  undefined4 uVar1;
  undefined2 uVar2;
  uint local_8;
  uint local_6;
  
  uVar2 = DAT_018a_0000;
  uVar1 = *(undefined4 *)((byte *)param_1 + 1);
  local_6 = (uint)*param_1;
  local_8 = 0;
  do {
    if (0xd < local_8) break;
    *(undefined1 *)(local_8 + 0x1e) = 0x20;
    local_8 = local_8 + 1;
  } while (local_8 != 0);
  if (0xe < local_6) {
    local_6 = 0xe;
  }
  if (local_6 != 0) {
    local_8 = 0;
    do {
      if (local_6 - 1 < local_8) break;
      *(undefined1 *)(local_8 + 0x1e) = *(undefined1 *)((int)uVar1 + local_8);
      local_8 = local_8 + 1;
    } while (local_8 != 0);
  }
  UTIO_0274(0x1e,0x1e,uVar2);
  return;
}


// ---- DEHK11_26_JUN_84_00a9 @ 018a:00a9

void __stdcall16far DEHK11_26_JUN_84_00a9(byte *param_1)

{
  undefined4 uVar1;
  undefined2 uVar2;
  uint local_8;
  uint local_6;
  
  uVar2 = DAT_018a_0000;
  uVar1 = *(undefined4 *)((byte *)param_1 + 1);
  local_6 = (uint)*param_1;
  local_8 = 0xe;
  do {
    if (0x1d < local_8) break;
    *(undefined1 *)(local_8 + 0x1e) = 0x20;
    local_8 = local_8 + 1;
  } while (local_8 != 0);
  if (0x10 < local_6) {
    local_6 = 0x10;
  }
  if (local_6 != 0) {
    local_8 = 0;
    do {
      if (local_6 - 1 < local_8) break;
      *(undefined1 *)(local_8 + 0x2c) = *(undefined1 *)((int)uVar1 + local_8);
      local_8 = local_8 + 1;
    } while (local_8 != 0);
  }
  UTIO_0274(0x1e,0x1e,uVar2);
  return;
}


// ---- DEHK11_26_JUN_84_012b @ 018a:012b

void __stdcall16far DEHK11_26_JUN_84_012b(byte *param_1)

{
  undefined4 uVar1;
  undefined2 uVar2;
  uint local_8;
  uint local_6;
  
  uVar2 = DAT_018a_0000;
  uVar1 = *(undefined4 *)((byte *)param_1 + 1);
  local_6 = (uint)*param_1;
  if (0x1e < local_6) {
    local_6 = 0x1e;
  }
  FUN_018a_0002(0x1e,DAT_018a_0000);
  if (local_6 != 0) {
    local_8 = 0;
    do {
      if (local_6 - 1 < local_8) break;
      *(undefined1 *)(local_8 + 0x1e) = *(undefined1 *)((int)uVar1 + local_8);
      local_8 = local_8 + 1;
    } while (local_8 != 0);
  }
  UTIO_0274(0x1e,0x1e,uVar2);
  return;
}


// ---- DEHK11_26_JUN_84_019c @ 018a:019c

void __stdcall16far DEHK11_26_JUN_84_019c(byte *param_1,undefined4 param_2)

{
  byte bVar1;
  undefined4 uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined1 *local_8;
  
  uVar3 = DAT_018a_0000;
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  DEHK11_26_JUN_84_012b((byte *)param_1,uVar4,(int)param_2,(int)((ulong)param_2 >> 0x10));
  FUN_018a_0002(0,uVar3);
  uVar2 = *(undefined4 *)((byte *)param_1 + 1);
  bVar1 = *param_1;
  if (bVar1 != 0) {
    local_8 = (undefined1 *)0x0;
    do {
      if ((undefined1 *)(bVar1 - 1) < local_8) {
        return;
      }
      *local_8 = local_8[(int)uVar2];
      local_8 = local_8 + 1;
    } while (local_8 != (undefined1 *)0x0);
  }
  return;
}


// ---- DEHK11_26_JUN_84_0202 @ 018a:0202

void __stdcall16far DEHK11_26_JUN_84_0202(void)

{
  DEHK11_26_JUN_84_0027(0x3c,DAT_018a_0000);
  return;
}


// ---- DEHK11_26_JUN_84_021a @ 018a:021a

void __stdcall16far DEHK11_26_JUN_84_021a(undefined4 param_1)

{
  DEHK11_26_JUN_84_0027((int)param_1,(int)((ulong)param_1 >> 0x10));
  return;
}


// ---- DEHK11_26_JUN_84_0232 @ 018a:0232

void __stdcall16far DEHK11_26_JUN_84_0232(undefined4 param_1,undefined4 param_2)

{
  undefined2 uVar1;
  undefined2 unaff_SS;
  undefined1 local_1c;
  undefined1 local_1b;
  undefined1 *local_1a;
  undefined1 local_16 [16];
  undefined2 local_6;
  
  local_6 = 0x10;
  uVar1 = (undefined2)((ulong)param_2 >> 0x10);
  DEEX05_09_MAY_84_0002
            (&local_1c,unaff_SS,&local_6,unaff_SS,local_16,unaff_SS,(int)param_1,
             (int)((ulong)param_1 >> 0x10),(int)param_2,uVar1);
  local_1b = (undefined1)local_6;
  local_1a = local_16;
  DEHK11_26_JUN_84_021a(&local_1b,unaff_SS,(int)param_2,uVar1);
  return;
}


// ---- DEHK11_26_JUN_84_0286 @ 018a:0286

void __stdcall16far DEHK11_26_JUN_84_0286(undefined4 param_1,undefined4 param_2)

{
  DEHK11_26_JUN_84_0202
            ((int)param_1,(int)((ulong)param_1 >> 0x10),(int)param_2,(int)((ulong)param_2 >> 0x10));
  return;
}


// ---- DEHK11_26_JUN_84_02a3 @ 018a:02a3

void __stdcall16far DEHK11_26_JUN_84_02a3(undefined4 param_1)

{
  DEHK11_26_JUN_84_00a9((int)param_1,(int)((ulong)param_1 >> 0x10));
  return;
}


