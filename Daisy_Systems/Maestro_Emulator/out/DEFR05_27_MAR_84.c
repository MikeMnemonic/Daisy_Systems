// ---- FUN_0160_0002 @ 0160:0002

undefined4 FUN_0160_0002(undefined2 param_1,int param_2,undefined4 param_3)

{
  undefined4 uVar1;
  ulong uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 local_8;
  
  uVar1 = *(undefined4 *)((int)param_3 + 0x60);
  uVar4 = (undefined2)((ulong)uVar1 >> 0x10);
  iVar3 = (int)uVar1;
  local_8 = 0;
  while( true ) {
    if ((*(char *)(iVar3 + local_8 * 5) == '\x03') || (*(int *)(iVar3 + local_8 * 5 + 3) == param_2)
       ) break;
    local_8 = local_8 + 1;
  }
  uVar2 = (ulong)local_8;
  if (*(char *)(iVar3 + (int)(uVar2 * 5)) == '\x03') {
    local_8 = 0xffff;
  }
  return CONCAT22((int)(uVar2 * 5 >> 0x10),local_8);
}


// ---- FUN_0160_005c @ 0160:005c

void FUN_0160_005c(undefined4 param_1,undefined4 param_2)

{
  uint uVar1;
  uint uVar2;
  int iVar3;
  uint uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  iVar3 = (int)param_2;
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  uVar4 = (uint)param_1;
  uVar1 = FUN_0160_0002(uVar4,uVar6,iVar3,uVar5);
  uVar2 = FUN_0160_0002((int)*(undefined4 *)(iVar3 + 0x140),
                        (int)((ulong)*(undefined4 *)(iVar3 + 0x140) >> 0x10),iVar3,uVar5);
  if (uVar1 < uVar2) {
    *(uint *)(iVar3 + 0x140) = uVar4;
    *(undefined2 *)(iVar3 + 0x142) = uVar6;
  }
  if (uVar1 == uVar2) {
    if (uVar4 < *(uint *)(iVar3 + 0x140)) {
      *(uint *)(iVar3 + 0x140) = uVar4;
      *(undefined2 *)(iVar3 + 0x142) = uVar6;
    }
  }
  return;
}


// ---- DEFR05_27_MAR_84_00cb @ 0160:00cb

undefined2 __stdcall16far
DEFR05_27_MAR_84_00cb(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  int iVar1;
  undefined4 uVar2;
  uint uVar3;
  uint uVar4;
  uint uVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  int iVar9;
  bool bVar10;
  int local_1e;
  undefined4 local_14;
  undefined4 local_10;
  
  uVar7 = (undefined2)((ulong)param_3 >> 0x10);
  iVar6 = (int)param_3;
  *(undefined1 *)((int)*(undefined4 *)(iVar6 + 2) + 5) = 0xff;
  uVar8 = (undefined2)((ulong)*(undefined4 *)(iVar6 + 0x60) >> 0x10);
  iVar1 = (int)*(undefined4 *)(iVar6 + 0x60);
  local_1e = 0;
  while( true ) {
    if (*(char *)(iVar1 + local_1e * 5) == '\x03') break;
    uVar2 = *(undefined4 *)(iVar1 + local_1e * 5 + 1);
    bVar10 = false;
    if ((int)((ulong)uVar2 >> 0x10) + ((uint)uVar2 >> 4) == param_2._2_2_ + ((uint)param_2 >> 4)) {
      bVar10 = ((byte)uVar2 & 0xf) == ((byte)param_2 & 0xf);
    }
    if (bVar10) break;
    local_1e = local_1e + 1;
  }
  if ((*(char *)(iVar1 + local_1e * 5) == '\x03') || (param_2._2_2_ != param_1._2_2_)) {
    return 0xfe9b;
  }
  uVar3 = (uint)param_2 + *(int *)((uint)param_2 + 1);
  uVar4 = *(int *)((uint)param_2 + 5) + uVar3;
  if (((uint)param_1 < uVar4) && (uVar3 <= (uint)param_1)) {
    *(undefined2 *)((uint)param_2 + 7) = 0;
    iVar1 = *(int *)((uint)param_1 + 6);
    uVar5 = (uint)param_1 + *(int *)((uint)param_1 + 6);
    if ((uVar5 < uVar4) && (*(char *)(uVar5 + 5) == '\0')) {
      *(int *)((uint)param_1 + 6) = *(int *)((uint)param_1 + 6) + *(int *)(uVar5 + 6);
    }
    FUN_0160_005c((uint)param_1,param_1._2_2_,iVar6,uVar7);
    *(undefined1 *)((uint)param_1 + 5) = 0;
    *(undefined2 *)((uint)param_1 + 1) = *(undefined2 *)((uint)param_1 + 6);
    if (param_1._2_2_ + ((uint)param_1 >> 4) != param_2._2_2_ + (uVar3 >> 4) ||
        ((byte)param_1 & 0xf) != ((byte)uVar3 & 0xf)) {
      local_10 = CONCAT22(param_2._2_2_,uVar3);
      while( true ) {
        iVar9 = (int)((ulong)local_10 >> 0x10);
        uVar3 = (uint)local_10;
        if ((param_1._2_2_ + ((uint)param_1 >> 4) == iVar9 + (uVar3 >> 4) &&
             ((byte)param_1 & 0xf) == ((byte)local_10 & 0xf)) || (uVar4 <= uVar3)) break;
        local_14 = local_10;
        if (*(int *)(uVar3 + 6) == 0) goto LAB_0160_0281;
        local_10 = CONCAT22(iVar9,uVar3 + *(int *)(uVar3 + 6));
      }
      if (uVar4 <= uVar3) goto LAB_0160_0281;
      uVar8 = (undefined2)((ulong)local_14 >> 0x10);
      iVar9 = (int)local_14;
      if (*(char *)(iVar9 + 5) == '\0') {
        *(int *)(iVar9 + 6) = *(int *)(iVar9 + 6) + *(int *)((uint)param_1 + 6);
        *(undefined2 *)(iVar9 + 1) = *(undefined2 *)(iVar9 + 6);
        FUN_0160_005c(iVar9,uVar8,iVar6,uVar7);
      }
    }
    *(int *)((uint)param_2 + 9) = *(int *)((uint)param_2 + 9) + iVar1;
    *(int *)((uint)param_2 + 0xb) = *(int *)((uint)param_2 + 0xb) + -1;
    uVar7 = DEFRTB_30_MAY_84_051c((uint)param_1,param_1._2_2_,iVar6,uVar7);
  }
  else {
LAB_0160_0281:
    uVar7 = 0xfe9c;
  }
  return uVar7;
}


