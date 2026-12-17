// ---- FUN_0053_0002 @ 0053:0002

undefined2 FUN_0053_0002(undefined2 param_1,undefined4 *param_2,int *param_3,undefined4 param_4)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  int iVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  
  uVar5 = (undefined2)((ulong)param_4 >> 0x10);
  iVar4 = (int)param_4;
  uVar6 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 2) >> 0x10);
  iVar3 = (int)*(undefined4 *)(iVar4 + 2);
  iVar7 = (int)((ulong)*(undefined4 *)param_3 >> 0x10);
  iVar2 = (int)*(undefined4 *)param_3;
  uVar1 = *param_2;
  uVar8 = (undefined2)((ulong)param_3 >> 0x10);
  uVar9 = (undefined2)((ulong)param_2 >> 0x10);
  iVar3 = DEFI22_08_MAY_84_0267
                    (0xff,(undefined4 *)param_2,uVar9,(int *)param_3,uVar8,0,0,
                     *(undefined2 *)(iVar3 + 0x28),iVar3 + 0x20,uVar6,iVar4,uVar5);
  if (iVar3 < 2) {
    *param_3 = iVar2;
    ((int *)param_3)[1] = iVar7;
    *(int *)param_2 = (int)uVar1;
    *(undefined2 *)((int)(undefined4 *)param_2 + 2) = (int)((ulong)uVar1 >> 0x10);
    uVar5 = 0xfedb;
  }
  else {
    if (iVar7 != 0 || iVar2 != 0) {
      DEDR01_06_JAN_84_0002(0,iVar2,iVar7,iVar4,uVar5);
    }
    DEDR01_06_JAN_84_0002
              (param_1,(int)*(undefined4 *)param_3,(int)((ulong)*(undefined4 *)param_3 >> 0x10),
               iVar4,uVar5);
    uVar5 = 2;
  }
  return uVar5;
}


// ---- FUN_0053_00bc @ 0053:00bc

void FUN_0053_00bc(undefined2 param_1,undefined2 param_2,undefined4 param_3,undefined4 param_4)

{
  int iVar1;
  
  iVar1 = (int)((ulong)param_3 >> 0x10);
  if (iVar1 != 0 || (int)param_3 != 0) {
    DEDR01_06_JAN_84_0002(0,(int)param_3,iVar1,(int)param_4,(int)((ulong)param_4 >> 0x10));
  }
  return;
}


// ---- DELETC_13_DEC_84_00df @ 0053:00df

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __stdcall16far DELETC_13_DEC_84_00df(undefined4 param_1)

{
  undefined1 uVar1;
  uint uVar2;
  int iVar3;
  undefined2 *puVar4;
  undefined2 uVar5;
  int iVar6;
  undefined2 unaff_SS;
  uint local_18;
  undefined2 local_16;
  undefined1 local_14 [4];
  undefined2 *local_10;
  int iStack_e;
  undefined4 local_c;
  int local_8;
  undefined2 local_6;
  
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  local_6 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 2) >> 0x10);
  local_8 = (int)*(undefined4 *)(iVar3 + 2);
  local_c = (undefined2 *)CONCAT22(local_6,(undefined2 *)(local_8 + 0x14));
  uVar2 = DECNFG_21_JUN_84_0239(&local_16,unaff_SS,0x57,0,_UNK_0053_0000,iVar3,uVar5);
  if (0x7fff < uVar2) {
    DEHK07_31_OCT_83_0002(uVar2,iVar3,uVar5);
    return;
  }
  iVar6 = (int)((ulong)local_c >> 0x10);
  puVar4 = (undefined2 *)local_c;
  DEFI11_31_OCT_83_0002(puVar4[1],*local_c,local_14,unaff_SS,iVar3,uVar5);
  local_10 = puVar4;
  iStack_e = iVar6;
  if (iVar6 != 0 || puVar4 != (undefined2 *)0x0) {
    DEHK11_26_JUN_84_0232(puVar4,iVar6,iVar3,uVar5);
    DEDR01_06_JAN_84_0002(local_16,local_10,iStack_e,iVar3,uVar5);
  }
  do {
    local_18 = 2;
    uVar1 = DEINPT_08_MAY_84_0a1c(iVar3,uVar5);
                    /* WARNING: Switch is manually overridden */
    switch(uVar1) {
    default:
      local_18 = 0xfef9;
      break;
    case 2:
      local_18 = FUN_0053_0002(local_16,local_14);
      break;
    case 6:
      local_18 = DEDLTE_01_JUN_84_16a1(local_14._0_2_,local_14._2_2_,local_10,iStack_e,iVar3,uVar5);
      if (local_18 == 2) {
        return;
      }
      break;
    case 7:
      FUN_0053_00bc(local_14._0_2_,local_14._2_2_,local_10,iStack_e,iVar3,uVar5);
      return;
    case 8:
      break;
    }
    if (0x7fff < local_18) {
      DEHK07_31_OCT_83_0002(local_18,iVar3,uVar5);
    }
  } while( true );
}


