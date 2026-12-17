// ---- FUN_0166_0002 @ 0166:0002

int FUN_0166_0002(int param_1,undefined2 param_2,int param_3)

{
  return param_3 - param_1;
}


// ---- DEFR08_16_DEC_83_000f @ 0166:000f

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __stdcall16far
DEFR08_16_DEC_83_000f
          (undefined4 param_1,undefined1 *param_2,undefined4 param_3,undefined1 *param_4,
          undefined2 param_5,undefined2 param_6,undefined4 param_7)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  int iVar3;
  undefined1 *puVar4;
  int iVar5;
  undefined1 *puVar6;
  undefined1 *puVar7;
  undefined2 uVar8;
  undefined2 unaff_SS;
  bool bVar9;
  undefined1 local_12 [2];
  undefined2 uStack_10;
  int iStack_e;
  undefined2 local_c;
  undefined2 local_a;
  int local_8;
  int local_6;
  
  bVar9 = true;
  if (param_4._2_2_ != 0 || (undefined1 *)param_4 != (undefined1 *)0x0) {
    if (param_3._2_2_ != 0 || (int)param_3 != 0) goto LAB_0166_0036;
    bVar9 = param_2._2_2_ == 0 && (undefined1 *)param_2 == (undefined1 *)0x0;
  }
  if (bVar9) {
    return;
  }
LAB_0166_0036:
  iVar5 = *(int *)((undefined1 *)param_4 + 6) - *(int *)((undefined1 *)param_4 + 1);
  local_8 = DEFR07_31_OCT_83_0002((undefined1 *)param_4,param_4._2_2_);
  local_8 = iVar5 - local_8;
  if (param_3._2_2_ == 0 && (int)param_3 == 0) {
    local_c = 0;
    local_6 = local_8 + *(int *)((undefined1 *)param_2 + 1);
  }
  if (param_2._2_2_ == 0 && (undefined1 *)param_2 == (undefined1 *)0x0) {
    local_c = 1;
    local_6 = local_8 - *(int *)((int)param_3 + 1);
  }
  else if (param_3._2_2_ != 0 || (int)param_3 != 0) {
    local_c = 2;
    local_6 = (local_8 + *(int *)((undefined1 *)param_2 + 1)) - *(int *)((int)param_3 + 1);
  }
  iVar5 = DEFR04_16_APR_84_06cf
                    (*(undefined2 *)((undefined1 *)param_4 + 3),local_12,unaff_SS,(int)param_1,
                     (int)((ulong)param_1 >> 0x10),local_6,(int)param_7,
                     (int)((ulong)param_7 >> 0x10));
  if (1 < iVar5) {
    uVar8 = (undefined2)((ulong)_local_12 >> 0x10);
    puVar6 = (undefined1 *)_local_12;
    local_a = *(undefined2 *)(puVar6 + 6);
    local_8 = local_8 + *(int *)((undefined1 *)param_4 + 1);
                    /* WARNING: Switch is manually overridden */
    switch(local_c) {
    case 0:
      puVar4 = puVar6;
      for (iVar5 = local_8; iVar5 != 0; iVar5 = iVar5 + -1) {
        puVar2 = puVar4;
        puVar4 = puVar4 + 1;
        puVar1 = (undefined1 *)param_4;
        param_4._0_2_ = (undefined1 *)param_4 + 1;
        *puVar2 = *puVar1;
      }
      *(undefined2 *)(puVar6 + 6) = local_a;
      puVar6 = puVar6 + local_8;
      for (iVar5 = *(int *)((undefined1 *)param_2 + 1); iVar5 != 0; iVar5 = iVar5 + -1) {
        puVar2 = puVar6;
        puVar6 = puVar6 + 1;
        puVar1 = (undefined1 *)param_2;
        param_2._0_2_ = (undefined1 *)param_2 + 1;
        *puVar2 = *puVar1;
      }
      return;
    case 1:
      iStack_e = FUN_0166_0002((undefined1 *)param_4,param_4._2_2_,(int)param_3,param_3._2_2_);
      uVar8 = (undefined2)((ulong)_local_12 >> 0x10);
      puVar7 = (undefined1 *)_local_12;
      puVar6 = (undefined1 *)param_4;
      puVar4 = puVar7;
      for (iVar5 = iStack_e; iVar5 != 0; iVar5 = iVar5 + -1) {
        puVar2 = puVar4;
        puVar4 = puVar4 + 1;
        puVar1 = puVar6;
        puVar6 = puVar6 + 1;
        *puVar2 = *puVar1;
      }
      *(undefined2 *)(puVar7 + 6) = local_a;
      iVar5 = *(int *)((int)param_3 + 1);
      iVar3 = iVar5 + iStack_e;
      puVar7 = puVar7 + iStack_e;
      break;
    case 2:
      iStack_e = FUN_0166_0002((undefined1 *)param_4,param_4._2_2_,(int)param_3,param_3._2_2_);
      uVar8 = (undefined2)((ulong)_local_12 >> 0x10);
      puVar7 = (undefined1 *)_local_12;
      puVar6 = (undefined1 *)param_4;
      puVar4 = puVar7;
      for (iVar5 = iStack_e; iVar5 != 0; iVar5 = iVar5 + -1) {
        puVar2 = puVar4;
        puVar4 = puVar4 + 1;
        puVar1 = puVar6;
        puVar6 = puVar6 + 1;
        *puVar2 = *puVar1;
      }
      *(undefined2 *)(puVar7 + 6) = local_a;
      puVar4 = puVar7 + iStack_e;
      puVar6 = (undefined1 *)param_2;
      for (iVar5 = *(int *)((undefined1 *)param_2 + 1); iVar5 != 0; iVar5 = iVar5 + -1) {
        puVar2 = puVar4;
        puVar4 = puVar4 + 1;
        puVar1 = puVar6;
        puVar6 = puVar6 + 1;
        *puVar2 = *puVar1;
      }
      iVar5 = *(int *)((int)param_3 + 1);
      iVar3 = iVar5 + iStack_e;
      puVar7 = puVar7 + *(int *)((undefined1 *)param_2 + 1) + iStack_e;
    }
    param_4._0_2_ = (undefined1 *)param_4 + iVar3;
    iVar5 = (local_8 - iStack_e) - iVar5;
    LOCK();
    UNLOCK();
    for (; iVar5 != 0; iVar5 = iVar5 + -1) {
      puVar2 = puVar7;
      puVar7 = puVar7 + 1;
      puVar1 = (undefined1 *)param_4;
      param_4._0_2_ = (undefined1 *)param_4 + 1;
      *puVar2 = *puVar1;
    }
  }
  return;
}


