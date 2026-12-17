// ---- FUN_01ae_0002 @ 01ae:0002

void FUN_01ae_0002(undefined1 param_1,undefined4 param_2,undefined1 param_3,undefined4 param_4,
                  undefined1 param_5,undefined4 param_6,undefined4 param_7)

{
  undefined4 uVar1;
  int iVar2;
  undefined2 uVar3;
  
  uVar1 = *(undefined4 *)((int)param_7 + 2);
  uVar3 = (undefined2)((ulong)uVar1 >> 0x10);
  iVar2 = (int)uVar1;
  if (*(int *)(iVar2 + 0x6c) != 0 || *(int *)(iVar2 + 0x6a) != 0) {
    UTIO_0002(param_5,(int)param_6,(int)((ulong)param_6 >> 0x10),(int)*(undefined4 *)(iVar2 + 0x6a),
              (int)((ulong)*(undefined4 *)(iVar2 + 0x6a) >> 0x10));
    UTIO_0002(param_3,(int)param_4,(int)((ulong)param_4 >> 0x10),(int)*(undefined4 *)(iVar2 + 0x6a),
              (int)((ulong)*(undefined4 *)(iVar2 + 0x6a) >> 0x10));
    UTIO_0002(param_1,(int)param_2,(int)((ulong)param_2 >> 0x10),(int)*(undefined4 *)(iVar2 + 0x6a),
              (int)((ulong)*(undefined4 *)(iVar2 + 0x6a) >> 0x10));
    UTIO_002e((int)*(undefined4 *)(iVar2 + 0x6a),(int)((ulong)*(undefined4 *)(iVar2 + 0x6a) >> 0x10)
             );
    SYSL_0000();
  }
  return;
}


// ---- DEPR01_08_JAN_85_0082 @ 01ae:0082

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far
DEPR01_08_JAN_85_0082
          (undefined2 param_1,undefined4 param_2,undefined1 param_3,byte *param_4,undefined4 param_5
          ,undefined4 param_6)

{
  undefined4 uVar1;
  undefined4 uVar2;
  bool bVar3;
  undefined2 uVar4;
  uint uVar5;
  int iVar6;
  undefined2 uVar7;
  int iVar8;
  int iVar9;
  undefined2 uVar10;
  undefined2 unaff_SS;
  undefined2 uVar12;
  undefined2 uVar13;
  byte local_2a;
  byte local_29;
  undefined2 local_28;
  uint local_24;
  uint local_22;
  uint local_20;
  undefined1 local_18 [4];
  undefined1 local_14 [12];
  int local_8;
  int local_6;
  undefined2 uVar11;
  
  uVar4 = _UNK_01ae_0000;
  bVar3 = false;
  local_29 = 0;
  local_2a = 0;
  local_22 = 0;
  local_20 = 0;
  uVar5 = FILEL_0000(local_18,unaff_SS);
  if (0x7fff < uVar5) {
    return 0xffff;
  }
  uVar10 = (undefined2)((ulong)param_6 >> 0x10);
  uVar11 = (undefined2)((ulong)param_2 >> 0x10);
  if (*param_4 == 0) {
    local_28 = 0x5b;
    uVar13 = 0x2f;
    uVar12 = 0xf5;
    uVar7 = 0x10;
  }
  else {
    local_24 = 0;
    do {
      if ((byte)(*param_4 - 1) < local_24) break;
      uVar13 = (undefined2)((ulong)param_5 >> 0x10);
      iVar9 = (int)param_5;
      uVar1 = *(undefined4 *)(iVar9 + local_24 * 4);
      iVar6 = FILEL_00f3(local_14,unaff_SS,(int)uVar1,(int)((ulong)uVar1 >> 0x10),local_18._0_2_,
                         local_18._2_2_);
      if (iVar6 == 2) {
        if (local_22 < local_24) {
          iVar8 = local_22 * 4;
          uVar1 = *(undefined4 *)(iVar9 + iVar8);
          iVar6 = local_24 * 4;
          uVar2 = *(undefined4 *)(iVar9 + iVar6);
          *(undefined2 *)(iVar9 + iVar8) = (int)uVar2;
          *(undefined2 *)(iVar9 + iVar8 + 2) = (int)((ulong)uVar2 >> 0x10);
          *(undefined2 *)(iVar9 + iVar6) = (int)uVar1;
          *(undefined2 *)(iVar9 + iVar6 + 2) = (int)((ulong)uVar1 >> 0x10);
        }
        if (local_6 == 0 && local_8 == 0) {
          local_2a = local_2a + 1;
        }
        else {
          if (local_20 < local_22) {
            iVar8 = local_20 * 4;
            uVar1 = *(undefined4 *)(iVar9 + iVar8);
            iVar6 = local_22 * 4;
            uVar2 = *(undefined4 *)(iVar9 + iVar6);
            *(undefined2 *)(iVar9 + iVar8) = (int)uVar2;
            *(undefined2 *)(iVar9 + iVar8 + 2) = (int)((ulong)uVar2 >> 0x10);
            *(undefined2 *)(iVar9 + iVar6) = (int)uVar1;
            *(undefined2 *)(iVar9 + iVar6 + 2) = (int)((ulong)uVar1 >> 0x10);
          }
          local_20 = local_20 + 1;
          bVar3 = true;
        }
        local_22 = local_22 + 1;
      }
      else {
        local_29 = local_29 + 1;
      }
      local_24 = local_24 + 1;
    } while (local_24 != 0);
    uVar5 = FILEL_0009(local_18._0_2_,local_18._2_2_);
    if (0x7fff < uVar5) {
      return 0xffff;
    }
    if (local_2a != 0) {
      if (local_2a < *param_4) {
        local_28 = 0x2b;
        if (local_2a < 10) {
          *(undefined1 *)0x34 = 0x20;
          *(char *)0x35 = local_2a + 0x30;
        }
        else {
          *(undefined1 *)0x34 = 0x31;
          *(char *)0x35 = local_2a + 0x26;
        }
        if (1 < local_2a) {
          uVar13 = 0x30;
          goto LAB_01ae_0247;
        }
        uVar13 = 0x30;
        uVar12 = 0xa3;
        uVar7 = 0x18;
      }
      else {
        local_28 = 0;
        uVar13 = 0x2b;
LAB_01ae_0247:
        uVar12 = 0x8a;
        uVar7 = 0x19;
      }
      FUN_01ae_0002(uVar7,uVar12,uVar4,param_1,(int)param_2,uVar11,uVar13,local_28,uVar4,
                    (int)param_6,uVar10);
    }
    if (local_29 == 0) goto LAB_01ae_0310;
    if (local_29 < *param_4) {
      local_28 = 0x2b;
      if (local_29 < 10) {
        *(undefined1 *)0x34 = 0x20;
        *(char *)0x35 = local_29 + 0x30;
      }
      else {
        *(undefined1 *)0x34 = 0x31;
        *(char *)0x35 = local_29 + 0x26;
      }
      if (local_29 < 2) {
        uVar13 = 0x30;
        uVar12 = 0xd7;
        uVar7 = 0x1e;
        goto LAB_01ae_030c;
      }
      uVar13 = 0x30;
    }
    else {
      local_28 = 0;
      uVar13 = 0x2b;
    }
    uVar12 = 0xbb;
    uVar7 = 0x1c;
  }
LAB_01ae_030c:
  FUN_01ae_0002(uVar7,uVar12,uVar4,param_1,(int)param_2,uVar11,uVar13,local_28,uVar4,(int)param_6,
                uVar10);
LAB_01ae_0310:
                    /* WARNING: Switch is manually overridden */
  switch(param_3) {
  case 0:
    if (local_22 == 0) {
      return 0xffff;
    }
    *param_4 = 1;
    break;
  case 1:
    if (!bVar3) {
      return 0xffff;
    }
    *param_4 = 1;
    break;
  case 2:
    if (local_22 - local_2a == 0) {
      return 0xffff;
    }
    *param_4 = (byte)(local_22 - local_2a);
  }
  return 2;
}


