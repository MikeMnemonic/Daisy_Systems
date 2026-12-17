// ---- DEFR09_13_JAN_84_0002 @ 0168:0002

int __stdcall16far
DEFR09_13_JAN_84_0002(int *param_1,undefined1 *param_2,byte param_3,undefined4 param_4)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined2 uVar3;
  uint uVar4;
  int iVar5;
  undefined1 *puVar6;
  undefined1 *puVar7;
  undefined1 *puVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 unaff_SS;
  byte local_13;
  int local_12;
  int local_10;
  undefined2 uStack_e;
  int local_c;
  undefined1 local_a [4];
  int local_6;
  
  uVar3 = DAT_0168_0000;
  uVar9 = (undefined2)((ulong)param_4 >> 0x10);
  iVar5 = (int)param_4;
  local_c = DECNFG_21_JUN_84_0239(&local_13,unaff_SS,0x42,0,DAT_0168_0000,iVar5,uVar9);
  if (-1 < local_c) {
    uStack_e = (undefined2)((ulong)*(undefined4 *)(iVar5 + 0x1a) >> 0x10);
    local_10 = (int)*(undefined4 *)(iVar5 + 0x1a);
    if ((param_3 < 9) && (param_3 != 0)) {
      puVar7 = (undefined1 *)param_2;
      uVar10 = (undefined2)((ulong)param_2 >> 0x10);
      if (param_3 == 1) {
        local_c = DECNFG_21_JUN_84_0239(local_a,unaff_SS,0x44,0xf,uVar3,iVar5,uVar9);
        if (local_c < 0) {
          return local_c;
        }
        puVar6 = local_a;
        puVar8 = puVar7;
        for (uVar4 = (uint)local_13; uVar4 != 0; uVar4 = uVar4 - 1) {
          puVar2 = puVar8;
          puVar8 = puVar8 + 1;
          puVar1 = puVar6;
          puVar6 = puVar6 + 1;
          *puVar2 = *puVar1;
        }
        local_12 = *(int *)(local_10 + 0x35) + 1;
        *(int *)(local_10 + 0x35) = local_12;
      }
      if (param_3 != 2) goto LAB_0168_00df;
      local_c = DECNFG_21_JUN_84_0239(local_a,unaff_SS,0x44,0x1e,uVar3,iVar5,uVar9);
      while (-1 < local_c) {
        puVar6 = local_a;
        puVar8 = puVar7;
        for (uVar4 = (uint)local_13; uVar4 != 0; uVar4 = uVar4 - 1) {
          puVar2 = puVar8;
          puVar8 = puVar8 + 1;
          puVar1 = puVar6;
          puVar6 = puVar6 + 1;
          *puVar2 = *puVar1;
        }
        local_12 = *(int *)(local_10 + 0x37) + 1;
        *(int *)(local_10 + 0x37) = local_12;
LAB_0168_00df:
        if (param_3 != 3) goto LAB_0168_0125;
        local_c = DECNFG_21_JUN_84_0239(local_a,unaff_SS,0x44,0x2d,uVar3,iVar5,uVar9);
        while (-1 < local_c) {
          puVar6 = local_a;
          puVar8 = puVar7;
          for (uVar4 = (uint)local_13; uVar4 != 0; uVar4 = uVar4 - 1) {
            puVar2 = puVar8;
            puVar8 = puVar8 + 1;
            puVar1 = puVar6;
            puVar6 = puVar6 + 1;
            *puVar2 = *puVar1;
          }
          local_12 = *(int *)(local_10 + 0x39) + 1;
          *(int *)(local_10 + 0x39) = local_12;
LAB_0168_0125:
          if (param_3 != 4) goto LAB_0168_016b;
          local_c = DECNFG_21_JUN_84_0239(local_a,unaff_SS,0x44,0x3c,uVar3,iVar5,uVar9);
          while (-1 < local_c) {
            puVar6 = local_a;
            puVar8 = puVar7;
            for (uVar4 = (uint)local_13; uVar4 != 0; uVar4 = uVar4 - 1) {
              puVar2 = puVar8;
              puVar8 = puVar8 + 1;
              puVar1 = puVar6;
              puVar6 = puVar6 + 1;
              *puVar2 = *puVar1;
            }
            local_12 = *(int *)(local_10 + 0x3b) + 1;
            *(int *)(local_10 + 0x3b) = local_12;
LAB_0168_016b:
            if (param_3 != 5) goto LAB_0168_01b1;
            local_c = DECNFG_21_JUN_84_0239(local_a,unaff_SS,0x44,0x4b,uVar3,iVar5,uVar9);
            while (-1 < local_c) {
              puVar6 = local_a;
              puVar8 = puVar7;
              for (uVar4 = (uint)local_13; uVar4 != 0; uVar4 = uVar4 - 1) {
                puVar2 = puVar8;
                puVar8 = puVar8 + 1;
                puVar1 = puVar6;
                puVar6 = puVar6 + 1;
                *puVar2 = *puVar1;
              }
              local_12 = *(int *)(local_10 + 0x37) + 1;
              *(int *)(local_10 + 0x37) = local_12;
LAB_0168_01b1:
              if (param_3 != 7) goto LAB_0168_01f7;
              local_c = DECNFG_21_JUN_84_0239(local_a,unaff_SS,0x44,0x5a,uVar3,iVar5,uVar9);
              if (-1 < local_c) {
                puVar6 = local_a;
                puVar8 = puVar7;
                for (uVar4 = (uint)local_13; uVar4 != 0; uVar4 = uVar4 - 1) {
                  puVar2 = puVar8;
                  puVar8 = puVar8 + 1;
                  puVar1 = puVar6;
                  puVar6 = puVar6 + 1;
                  *puVar2 = *puVar1;
                }
                local_12 = *(int *)(local_10 + 0x35) + 1;
                *(int *)(local_10 + 0x35) = local_12;
LAB_0168_01f7:
                if (param_3 == 8) {
                  local_c = DECNFG_21_JUN_84_0239(local_a,unaff_SS,0x44,0x69,uVar3,iVar5,uVar9);
                  if (local_c < 0) {
                    return local_c;
                  }
                  puVar6 = local_a;
                  puVar8 = puVar7;
                  for (uVar4 = (uint)local_13; uVar4 != 0; uVar4 = uVar4 - 1) {
                    puVar2 = puVar8;
                    puVar8 = puVar8 + 1;
                    puVar1 = puVar6;
                    puVar6 = puVar6 + 1;
                    *puVar2 = *puVar1;
                  }
                  local_12 = *(int *)(local_10 + 0x35) + 1;
                  *(int *)(local_10 + 0x35) = local_12;
                }
                local_6 = 0;
                UTNTX1_0069(puVar7 + local_13,uVar10,&local_6,unaff_SS,local_12);
                *param_1 = (uint)local_13 + local_6;
                return 2;
              }
            }
          }
        }
      }
    }
    else {
      *param_1 = 0;
      local_c = -0x1b6;
    }
  }
  return local_c;
}


