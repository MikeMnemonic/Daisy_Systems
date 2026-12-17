// ---- FUN_0097_0002 @ 0097:0002

int FUN_0097_0002(undefined1 *param_1,undefined4 param_2)

{
  undefined2 uVar1;
  byte bVar3;
  undefined1 extraout_AH;
  int iVar2;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  uint uStack_22;
  undefined1 auStack_16 [4];
  undefined2 uStack_12;
  undefined2 uStack_10;
  undefined1 auStack_e [4];
  undefined1 auStack_a [4];
  undefined1 auStack_6 [4];
  
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  iVar4 = (int)param_2;
  uStack_10 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 2) >> 0x10);
  uStack_12 = (undefined2)*(undefined4 *)(iVar4 + 2);
  uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0x24) >> 0x10);
  iVar5 = (int)*(undefined4 *)(iVar4 + 0x24);
  iVar2 = iVar5 + *(int *)(iVar5 + 6) + 8;
  uVar1 = *(undefined2 *)(iVar5 + 2);
  DEHK08_12_JUL_83_0002(iVar5,uVar7);
  CMDL_0105(auStack_16,unaff_SS,(int)*(undefined4 *)(iVar4 + 0xe),
            (int)((ulong)*(undefined4 *)(iVar4 + 0xe) >> 0x10));
  uStack_22 = CMDL_0168(auStack_6,unaff_SS,auStack_16._0_2_,auStack_16._2_2_,uVar1,iVar2,uVar7);
  if (1 < (int)uStack_22) {
    bVar3 = (byte)(uStack_22 >> 8);
    uStack_22 = SYML_0000(auStack_e,unaff_SS,(uint)bVar3 << 8,CONCAT11(bVar3,1),auStack_6._0_2_,
                          auStack_6._2_2_);
  }
  if (1 < (int)uStack_22) {
    uStack_22 = GIOL_0063(auStack_a,unaff_SS,auStack_e._0_2_,auStack_e._2_2_);
  }
  if (uStack_22 < 0x8000) {
    DEMENW_09_NOV_83_05a7(iVar2,uVar7,uVar1,iVar4,uVar6);
    iVar2 = DEMENW_09_NOV_83_0542
                      (CONCAT11(extraout_AH,0xff),auStack_a._0_2_,auStack_a._2_2_,iVar4,uVar6);
    if (iVar2 < 0) {
      return iVar2;
    }
    *param_1 = 0xff;
  }
  else {
    DEHK07_31_OCT_83_0002(0xfeb4,iVar4,uVar6);
  }
  return 2;
}


// ---- FUN_0097_00f7 @ 0097:00f7

int FUN_0097_00f7(undefined1 *param_1,char param_2,undefined4 param_3)

{
  undefined1 *puVar1;
  int iVar2;
  uint uVar3;
  undefined2 uVar4;
  undefined1 *puVar5;
  undefined1 *puVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  
  uVar7 = (undefined2)((ulong)param_3 >> 0x10);
  uVar4 = (undefined2)param_3;
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  puVar5 = (undefined1 *)param_1;
  iVar2 = DEMENW_09_NOV_83_043c(puVar5,uVar8,uVar4,uVar7);
  if (-1 < iVar2) {
    if (param_2 != -1) {
      puVar6 = puVar5;
      for (iVar2 = 0xb; iVar2 != 0; iVar2 = iVar2 + -1) {
        puVar1 = puVar6;
        puVar6 = puVar6 + 1;
        *puVar1 = 0;
      }
      uVar3 = DEMENW_09_NOV_83_0341(puVar5,uVar8,uVar4,uVar7);
      if (0x7fff < uVar3) {
        DEHK07_31_OCT_83_0002(uVar3,uVar4,uVar7);
      }
    }
    iVar2 = 2;
  }
  return iVar2;
}


// ---- FUN_0097_014e @ 0097:014e

undefined2 FUN_0097_014e(undefined4 param_1,undefined4 param_2)

{
  uint uVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_2 >> 0x10);
  uVar1 = DEMENW_09_NOV_83_0341((int)param_1,(int)((ulong)param_1 >> 0x10),(int)param_2,uVar2);
  if (0x7fff < uVar1) {
    DEHK07_31_OCT_83_0002(uVar1,(int)param_2,uVar2);
  }
  return 2;
}


// ---- DETYPE_31_AUG_83_017d @ 0097:017d

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

uint __stdcall16far DETYPE_31_AUG_83_017d(void)

{
  undefined1 *puVar1;
  undefined1 uVar2;
  int iVar3;
  undefined1 *puVar4;
  undefined2 unaff_SS;
  byte local_13;
  undefined2 local_12;
  uint local_6;
  
  local_6 = DECNFG_21_JUN_84_0239();
  if (-1 < (int)local_6) {
    if (local_13 < 2) {
      DEHK07_31_OCT_83_0002();
    }
    else {
      local_12 = (uint)local_12._1_1_ << 8;
      puVar4 = (undefined1 *)((int)&local_12 + 1);
      for (iVar3 = 0xb; iVar3 != 0; iVar3 = iVar3 + -1) {
        puVar1 = puVar4;
        puVar4 = puVar4 + 1;
        *puVar1 = 0;
      }
      local_6 = DEMENW_09_NOV_83_00cd();
      if (-1 < (int)local_6) {
        do {
          uVar2 = DEINPT_08_MAY_84_0a1c();
                    /* WARNING: Switch is manually overridden */
          switch(uVar2) {
          default:
            local_6 = 0xfef9;
            break;
          case 4:
            local_6 = FUN_0097_0002();
            break;
          case 6:
            local_6 = FUN_0097_00f7();
            if (1 < (int)local_6) {
              return 2;
            }
            break;
          case 7:
            iVar3 = FUN_0097_014e();
            return iVar3;
          }
          if (0x7fff < local_6) {
            DEHK07_31_OCT_83_0002();
          }
        } while( true );
      }
      DEHK07_31_OCT_83_0002();
      DEMENW_09_NOV_83_043c();
    }
    local_6 = 2;
  }
  return local_6;
}


