// ---- DEGIOR_14_FEB_84_0002 @ 0033:0002

void __stdcall16far DEGIOR_14_FEB_84_0002(undefined4 param_1)

{
  undefined4 *puVar1;
  undefined4 uVar2;
  bool bVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  undefined1 local_38 [12];
  undefined2 local_2c;
  undefined2 local_2a;
  int local_28;
  undefined2 uStack_26;
  int local_24;
  int local_22;
  int local_20;
  int *local_1e;
  undefined2 local_1c;
  int *local_1a;
  int local_16;
  undefined4 local_14;
  int local_10;
  undefined2 uStack_e;
  int local_c;
  undefined2 uStack_a;
  undefined4 local_8;
  
  local_8 = *(undefined4 *)((int)param_1 + 0xb);
  uVar5 = (undefined2)((ulong)local_8 >> 0x10);
  uVar2 = *(undefined4 *)((int)local_8 + 0x24);
  uStack_a = (undefined2)((ulong)uVar2 >> 0x10);
  local_c = (int)uVar2;
  local_10 = local_c + 4;
  local_1a = (int *)*(undefined4 *)((int)local_8 + 0x30);
  uVar5 = (undefined2)((ulong)local_1a >> 0x10);
  local_20 = *local_1a;
  if (local_20 < 0) {
    local_24 = 0;
  }
  else {
    local_1e = (int *)local_1a + 1;
    local_24 = local_1e[local_20 * 3 + 2];
    local_1c = uVar5;
  }
  bVar3 = false;
  uStack_e = uStack_a;
  do {
    while( true ) {
      if (bVar3) {
        if ((-1 < local_20) && (*(int *)(local_c + 2) < local_24)) {
          *local_1a = local_20 + -1;
        }
        return;
      }
      local_22 = *(int *)(local_c + 2);
      if (local_24 <= local_22) break;
LAB_0033_0121:
      bVar3 = true;
    }
    puVar1 = (undefined4 *)(local_10 + local_22 * 0x10);
    local_14 = (undefined4 *)CONCAT22(uStack_e,puVar1);
    local_16 = *(int *)((int)puVar1 + 10);
    if (((local_16 != 0x11) && (local_16 != 0x12)) && (local_16 != 0x14)) {
      if (local_16 == 0x10) {
        uStack_26 = (undefined2)((ulong)*local_14 >> 0x10);
        local_28 = (int)*local_14;
        *(undefined2 *)(local_28 + 0x13) = 0;
        *(undefined2 *)(local_28 + 0x15) = 0;
        *(undefined2 *)(local_28 + 0xd) = 0xffff;
        *(undefined2 *)(local_28 + 0xf) = 0xffff;
        iVar4 = FILEL_0075(local_38,unaff_SS,*(undefined2 *)(local_28 + 3),
                           *(undefined2 *)(local_28 + 5),(int)*(undefined4 *)(local_28 + 7),
                           (int)((ulong)*(undefined4 *)(local_28 + 7) >> 0x10));
        if (1 < iVar4) {
          *(undefined2 *)(local_28 + 0xd) = local_2c;
          *(undefined2 *)(local_28 + 0xf) = local_2a;
        }
      }
      uVar5 = (undefined2)((ulong)local_14 >> 0x10);
      *(undefined2 *)((undefined4 *)local_14 + 3) = 0;
      *(undefined2 *)((int)(undefined4 *)local_14 + 0xe) = 0;
      goto LAB_0033_0121;
    }
    *(int *)(local_c + 2) = local_22 + -1;
  } while( true );
}


