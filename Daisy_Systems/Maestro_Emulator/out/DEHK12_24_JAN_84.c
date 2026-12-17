// ---- FUN_018c_0002 @ 018c:0002

uint FUN_018c_0002(undefined2 *param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  uint uVar3;
  int iVar4;
  uint uVar5;
  undefined1 *puVar6;
  int iVar7;
  undefined1 *puVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 unaff_SS;
  uint local_14;
  uint local_10;
  undefined1 local_e [4];
  int local_a;
  undefined2 uStack_8;
  undefined1 *local_6;
  undefined2 uStack_4;
  
  uVar9 = (undefined2)((ulong)param_2 >> 0x10);
  iVar7 = (int)param_2;
  uStack_4 = (undefined2)((ulong)*(undefined4 *)(iVar7 + 0x1a) >> 0x10);
  local_6 = (undefined1 *)(undefined1 *)*(undefined4 *)(iVar7 + 0x1a);
  *(undefined2 *)(local_6 + 0x1b) = *(undefined2 *)(iVar7 + 0x7c);
  *(undefined2 *)(local_6 + 0x19) = *(undefined2 *)(iVar7 + 0x7e);
  iVar4 = *(int *)(iVar7 + 0x90);
  *(int *)(local_6 + 0x1f) = iVar4;
  *(undefined2 *)(local_6 + 0x1d) = *(undefined2 *)(iVar7 + 0x92);
  _local_a = CONCAT22(uVar9,iVar7 + 0x60);
  *(undefined2 *)(local_6 + 0x17) = *(undefined2 *)(iVar7 + 0x68);
  *(undefined2 *)(local_6 + 0x15) = *(undefined2 *)(iVar7 + 0x6a);
  *(undefined2 *)(local_6 + 0x29) = 0x1a;
  *(undefined2 *)(local_6 + 0x2b) = 6;
  *(undefined2 *)(local_6 + 0x2d) = 8;
  *(undefined2 *)(local_6 + 0x11) = 0x34;
  *(int *)(local_6 + 0x13) = iVar4 * 8 + 0x34;
  *(undefined2 *)(local_6 + 0x2f) = *(undefined2 *)(local_6 + 0xf);
  *(undefined2 *)(local_6 + 0x31) = 0;
  UTTIME_0002(local_6 + 0x3d,uStack_4);
  uVar10 = (undefined2)((ulong)param_1 >> 0x10);
  *param_1 = local_6;
  ((undefined2 *)param_1)[1] = uStack_4;
  local_10 = *(int *)(local_6 + 0x2b) * *(int *)(local_6 + 0x17) + *(int *)(local_6 + 0x13);
  if (local_10 < 0x200) {
    local_10 = 0x200;
  }
  if (*(uint *)(local_6 + 0xf) == local_10) {
    uVar3 = 2;
  }
  else {
    iVar4 = ((local_10 + 0x1ff) / 0x200) * 0x200;
    uVar3 = iVar4 + 0xf;
    uVar5 = SYSL_0087(0,uVar3,0,local_e,unaff_SS);
    if (uVar5 < 0x8000) {
      local_14 = *(int *)(local_6 + 0xf) + 0xfU;
      if (uVar3 < *(int *)(local_6 + 0xf) + 0xfU) {
        local_14 = uVar3;
      }
      puVar8 = local_e._0_2_;
      puVar6 = local_6;
      for (; local_14 != 0; local_14 = local_14 - 1) {
        puVar2 = puVar8;
        puVar8 = puVar8 + 1;
        puVar1 = puVar6;
        puVar6 = puVar6 + 1;
        *puVar2 = *puVar1;
      }
      uVar3 = SYSL_0090(local_6,uStack_4);
      if (0x7fff < uVar3) {
        DEHK07_31_OCT_83_0002(0xfeca,iVar7,uVar9);
      }
      uVar11 = local_e._2_2_;
      puVar6 = local_e._0_2_;
      *(int *)(puVar6 + 0xf) = iVar4;
      *(int *)(puVar6 + 0x2f) = iVar4;
      *(undefined2 *)(puVar6 + 0x31) = 0;
      *param_1 = puVar6;
      ((undefined2 *)param_1)[1] = uVar11;
      *(undefined2 *)(iVar7 + 0x1a) = puVar6;
      *(undefined2 *)(iVar7 + 0x1c) = uVar11;
    }
    else {
      uVar3 = 0xfe87;
    }
  }
  return uVar3;
}


// ---- FUN_018c_01c4 @ 018c:01c4

undefined2 FUN_018c_01c4(undefined4 param_1)

{
  undefined2 uVar1;
  undefined4 *puVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  uint uVar8;
  undefined4 *puVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  byte local_16;
  byte local_15;
  
  uVar10 = (undefined2)((ulong)param_1 >> 0x10);
  puVar2 = (undefined4 *)*(undefined4 *)((int)param_1 + 0x1a);
  uVar11 = (undefined2)((ulong)puVar2 >> 0x10);
  puVar9 = (undefined4 *)puVar2;
  if (*(int *)((int)puVar9 + 0x17) != 0) {
    uVar3 = *(undefined4 *)((int)param_1 + 0x60);
    uVar10 = (undefined2)((ulong)uVar3 >> 0x10);
    iVar4 = (int)uVar3;
    iVar5 = *(int *)((int)puVar9 + 0x13) + 0xf;
    local_15 = 0;
    local_16 = 0;
    do {
      if (*(int *)((int)puVar9 + 0x17) - 1U < (uint)local_16) break;
      iVar6 = (uint)local_16 * 5;
      uVar3 = *(undefined4 *)(iVar4 + iVar6 + 1);
      iVar7 = (uint)local_15 * 6;
      *(undefined2 *)((int)puVar9 + iVar7 + iVar5) = *(undefined2 *)((int)uVar3 + 3);
      uVar1 = *(undefined2 *)((int)puVar9 + 10);
      *(undefined2 *)((int)puVar9 + iVar7 + iVar5 + 2) = *(undefined2 *)(puVar9 + 2);
      *(undefined2 *)((int)puVar9 + iVar7 + iVar5 + 4) = uVar1;
      uVar3 = *(undefined4 *)(iVar4 + iVar6 + 1);
      uVar8 = FILEL_0048((int)puVar9 + iVar7 + iVar5,uVar11,(int)uVar3,(int)((ulong)uVar3 >> 0x10),
                         puVar9 + 2,uVar11,*(undefined2 *)(puVar9 + 1),
                         *(undefined2 *)((int)puVar9 + 6),(int)*puVar2,(int)((ulong)*puVar2 >> 0x10)
                        );
      if (0x7fff < uVar8) {
        return 0xfee5;
      }
      local_15 = local_15 + 1;
      local_16 = local_16 + 1;
    } while (local_16 != 0);
    *(uint *)((int)puVar9 + 0x17) = (uint)local_15;
  }
  return 2;
}


// ---- FUN_018c_02bb @ 018c:02bb

undefined2 FUN_018c_02bb(undefined4 param_1)

{
  undefined4 *puVar1;
  int iVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  undefined4 *puVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  byte local_11;
  
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  puVar1 = (undefined4 *)*(undefined4 *)(iVar5 + 0x1a);
  uVar8 = (undefined2)((ulong)puVar1 >> 0x10);
  puVar6 = (undefined4 *)puVar1;
  if (*(int *)((int)puVar6 + 0x1b) != 0) {
    *(uint *)(puVar6 + 3) = ((*(int *)((int)puVar6 + 0x1b) * 0x1a + 0x1ffU) / 0x200) * 0x200;
    uVar3 = FILEL_0048(puVar6 + 3,uVar8,(int)*(undefined4 *)(iVar5 + 0x74),
                       (int)((ulong)*(undefined4 *)(iVar5 + 0x74) >> 0x10),puVar6 + 2,uVar8,
                       *(undefined2 *)(puVar6 + 1),*(undefined2 *)((int)puVar6 + 6),(int)*puVar1,
                       (int)((ulong)*puVar1 >> 0x10));
    if (0x7fff < uVar3) {
      return 0xfee5;
    }
    if (*(int *)((int)puVar6 + 0x1f) == 0) {
      return 0xfed3;
    }
    uVar9 = (undefined2)((ulong)*(undefined4 *)(iVar5 + 0x88) >> 0x10);
    iVar5 = (int)*(undefined4 *)(iVar5 + 0x88);
    iVar2 = *(int *)((int)puVar6 + 0x11) + 0xf;
    local_11 = 0;
    do {
      if (*(int *)((int)puVar6 + 0x1f) - 1U < (uint)local_11) {
        return 2;
      }
      iVar4 = (uint)local_11 * 8;
      uVar7 = *(undefined2 *)(iVar5 + iVar4 + 6);
      *(undefined2 *)((int)puVar6 + iVar4 + iVar2 + 6) = uVar7;
      *(undefined2 *)((int)puVar6 + iVar4 + iVar2) = uVar7;
      uVar7 = *(undefined2 *)((int)puVar6 + 10);
      *(undefined2 *)((int)puVar6 + iVar4 + iVar2 + 2) = *(undefined2 *)(puVar6 + 2);
      *(undefined2 *)((int)puVar6 + iVar4 + iVar2 + 4) = uVar7;
      uVar3 = FILEL_0048((int)puVar6 + iVar4 + iVar2,uVar8,(int)*(undefined4 *)(iVar5 + iVar4),
                         (int)((ulong)*(undefined4 *)(iVar5 + iVar4) >> 0x10),puVar6 + 2,uVar8,
                         *(undefined2 *)(puVar6 + 1),*(undefined2 *)((int)puVar6 + 6),(int)*puVar1,
                         (int)((ulong)*puVar1 >> 0x10));
      *(undefined2 *)((int)puVar6 + (uint)local_11 * 8 + iVar2) =
           *(undefined2 *)(iVar5 + (uint)local_11 * 8 + 4);
      if (0x7fff < uVar3) {
        return 0xfee5;
      }
      local_11 = local_11 + 1;
    } while (local_11 != 0);
  }
  return 2;
}


// ---- FUN_018c_0406 @ 018c:0406

undefined2 FUN_018c_0406(undefined4 param_1)

{
  undefined2 uVar1;
  undefined4 *puVar2;
  uint uVar3;
  undefined2 uVar4;
  undefined4 *puVar5;
  undefined2 uVar6;
  
  puVar2 = (undefined4 *)*(undefined4 *)((int)param_1 + 0x1a);
  uVar6 = (undefined2)((ulong)puVar2 >> 0x10);
  puVar5 = (undefined4 *)puVar2;
  uVar4 = *(undefined2 *)(puVar5 + 2);
  uVar1 = *(undefined2 *)((int)puVar5 + 10);
  *(undefined2 *)(puVar5 + 2) = 0;
  *(undefined2 *)((int)puVar5 + 10) = 0;
  *(undefined2 *)(puVar5 + 3) = *(undefined2 *)((int)puVar5 + 0xf);
  uVar3 = FILEL_0048(puVar5 + 3,uVar6,(int)puVar5 + 0xf,uVar6,puVar5 + 2,uVar6,
                     *(undefined2 *)(puVar5 + 1),*(undefined2 *)((int)puVar5 + 6),(int)*puVar2,
                     (int)((ulong)*puVar2 >> 0x10));
  *(undefined2 *)(puVar5 + 2) = uVar4;
  *(undefined2 *)((int)puVar5 + 10) = uVar1;
  if (uVar3 < 0x8000) {
    uVar4 = 2;
  }
  else {
    uVar4 = 0xfee5;
  }
  return uVar4;
}


// ---- FUN_018c_048b @ 018c:048b

uint FUN_018c_048b(uint *param_1,uint *param_2,int *param_3,undefined4 param_4,undefined4 param_5)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  int *piVar3;
  uint uVar4;
  int iVar5;
  undefined2 uVar6;
  undefined4 *puVar7;
  undefined1 *puVar8;
  undefined1 *puVar9;
  int *piVar10;
  int *piVar11;
  undefined1 *puVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  undefined2 uVar15;
  undefined2 uVar16;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined1 uVar17;
  uint local_3e;
  int local_36;
  uint local_34;
  int local_32;
  undefined2 uStack_30;
  int local_2e;
  undefined2 local_2c;
  int local_2a;
  undefined4 local_28;
  undefined4 *local_24;
  int local_20;
  uint local_1e;
  int local_1c;
  int local_1a;
  uint local_18;
  undefined4 *local_16;
  int local_12;
  undefined2 uStack_10;
  undefined1 local_e [4];
  undefined4 local_a;
  undefined1 local_6 [4];
  
  uVar13 = (undefined2)((ulong)param_5 >> 0x10);
  iVar5 = (int)param_5;
  local_16 = (undefined4 *)*(undefined4 *)(iVar5 + 0x1a);
  local_a = *(undefined4 *)(iVar5 + 0x74);
  uStack_10 = (undefined2)((ulong)*(undefined4 *)(iVar5 + 0x88) >> 0x10);
  local_12 = (int)*(undefined4 *)(iVar5 + 0x88);
  uVar14 = (undefined2)((ulong)param_4 >> 0x10);
  uVar6 = (undefined2)param_4;
  DETB14_12_JUL_83_0002(&local_2a,unaff_SS,uVar6,uVar14);
  uVar4 = DECNFG_21_JUN_84_0239(&local_34,unaff_SS,0x57,0,unaff_DS,iVar5,uVar13);
  if (uVar4 < 0x8000) {
    if (local_34 < *(uint *)(local_12 + 4)) {
      local_34 = *(uint *)(local_12 + 4);
    }
    local_32 = iVar5 + 0x88;
    uStack_30 = uVar13;
    iVar5 = SYSL_0087(0,*(int *)(iVar5 + 0x90) * 8,0,local_e,unaff_SS);
    if (-1 < iVar5) {
      puVar9 = local_e._0_2_;
      for (iVar5 = *(int *)(local_32 + 8) * 8; iVar5 != 0; iVar5 = iVar5 + -1) {
        puVar1 = puVar9;
        puVar9 = puVar9 + 1;
        *puVar1 = 0;
      }
      uVar4 = SYSL_0087(0,local_2a * 0x1a,0,local_6,unaff_SS);
      if (uVar4 < 0x8000) {
        puVar9 = local_6._0_2_;
        for (local_2a = local_2a * 0x1a; local_2a != 0; local_2a = local_2a + -1) {
          puVar1 = puVar9;
          puVar9 = puVar9 + 1;
          *puVar1 = 0;
        }
        *param_1 = 0;
        local_1c = 0;
        *param_2 = 0;
        DETB08_12_JUL_83_0002(uVar6,uVar14);
        do {
          do {
            iVar5 = DETB07_12_JUL_83_0002(&local_24,unaff_SS,uVar6,uVar14);
            piVar10 = (int *)param_3;
            uVar13 = (undefined2)((ulong)param_3 >> 0x10);
            if (iVar5 != 2) {
              *param_1 = *param_1 + 1;
              local_36 = *param_2 * 0x1a;
              uVar6 = (undefined2)((ulong)local_16 >> 0x10);
              puVar7 = (undefined4 *)local_16;
              local_3e = FILEL_0048(&local_36,unaff_SS,local_6._0_2_,local_6._2_2_,puVar7 + 2,uVar6,
                                    *(undefined2 *)(puVar7 + 1),*(undefined2 *)((int)puVar7 + 6),
                                    (int)*local_16,(int)((ulong)*local_16 >> 0x10));
              if (0x7fff < local_3e) {
                local_3e = 0xfee5;
              }
              iVar5 = *(int *)((int)(undefined4 *)local_16 + 10);
              uVar4 = LQ_DWORD_DIVIDE_0000();
              iVar5 = iVar5 + (uint)(0xfffe < uVar4);
              uVar6 = LQ_DWORD_DIVIDE_0050();
              uVar14 = (undefined2)((ulong)local_16 >> 0x10);
              puVar7 = (undefined4 *)local_16;
              *(undefined2 *)(puVar7 + 2) = uVar6;
              *(int *)((int)puVar7 + 10) = iVar5;
              if (-1 < (int)local_3e) {
                local_3e = FILEL_0063(uVar6,iVar5,*(undefined2 *)(puVar7 + 1),
                                      *(undefined2 *)((int)puVar7 + 6),(int)*local_16,
                                      (int)((ulong)*local_16 >> 0x10));
              }
              local_1e = 0;
              local_18 = 0;
              do {
                puVar7 = (undefined4 *)local_16;
                uVar6 = (undefined2)((ulong)local_16 >> 0x10);
                if ((*param_1 <= local_18) || (0x7fff < local_3e)) {
                  *(undefined2 *)((int)puVar7 + 0x11) = 0x34;
                  *(int *)((int)puVar7 + 0x13) = *param_1 * 8 + 0x34;
                  uVar13 = *(undefined2 *)(puVar7 + 2);
                  uVar14 = *(undefined2 *)((int)puVar7 + 10);
                  *(undefined2 *)(puVar7 + 2) = 0x34;
                  *(undefined2 *)((int)puVar7 + 10) = 0;
                  local_18 = 0;
                  while( true ) {
                    puVar7 = (undefined4 *)local_16;
                    uVar6 = (undefined2)((ulong)local_16 >> 0x10);
                    if ((*param_1 <= local_18) || ((int)local_3e < 0)) break;
                    local_36 = 8;
                    local_3e = FILEL_0048(&local_36,unaff_SS,local_e._0_2_ + local_18 * 8,
                                          local_e._2_2_,puVar7 + 2,uVar6,*(undefined2 *)(puVar7 + 1)
                                          ,*(undefined2 *)((int)puVar7 + 6),(int)*local_16,
                                          (int)((ulong)*local_16 >> 0x10));
                    local_18 = local_18 + 1;
                  }
                  *(undefined2 *)(puVar7 + 2) = uVar13;
                  *(undefined2 *)((int)puVar7 + 10) = uVar14;
                  SYSL_0090(local_e._0_2_,local_e._2_2_);
                  SYSL_0090(local_6._0_2_,local_6._2_2_);
                  if (local_3e < 0x8000) {
                    return local_3e;
                  }
                  return 0xfee5;
                }
                uVar14 = *(undefined2 *)((int)puVar7 + 10);
                *(undefined2 *)(local_e._0_2_ + local_18 * 8 + 2) = *(undefined2 *)(puVar7 + 2);
                *(undefined2 *)(local_e._0_2_ + local_18 * 8 + 4) = uVar14;
                for (; local_1e < *param_2; local_1e = local_1e + 1) {
                  if ((*(uint *)(local_6._0_2_ + local_1e * 0x1a) != local_18) ||
                     ((int)local_3e < 0)) break;
                  local_20 = piVar10[local_1e];
                  uVar6 = (undefined2)((ulong)local_a >> 0x10);
                  local_1a = *(int *)((int)local_a + local_20 * 0x1a);
                  local_36 = *(int *)(local_6._0_2_ + local_1e * 0x1a + 0x18);
                  uVar14 = (undefined2)((ulong)local_16 >> 0x10);
                  puVar7 = (undefined4 *)local_16;
                  local_3e = FILEL_0048(&local_36,unaff_SS,
                                        *(int *)((int)local_a + local_20 * 0x1a + 2) +
                                        *(int *)(local_12 + local_1a * 8),
                                        *(undefined2 *)(local_12 + local_1a * 8 + 2),puVar7 + 2,
                                        uVar14,*(undefined2 *)(puVar7 + 1),
                                        *(undefined2 *)((int)puVar7 + 6),(int)*local_16,
                                        (int)((ulong)*local_16 >> 0x10));
                  if (0x7fff < local_3e) {
                    local_3e = 0xfee5;
                  }
                }
                local_18 = local_18 + 1;
              } while( true );
            }
            local_28 = *local_24;
            uVar15 = (undefined2)((ulong)local_28 >> 0x10);
            iVar5 = (int)local_28;
          } while ((*(char *)(iVar5 + 5) != '\x02') && (*(char *)(iVar5 + 5) != '\x05'));
          uVar17 = 1;
          DEFI07_31_OCT_83_0002(0xff,1,0,0,iVar5,uVar15);
          local_20 = *(int *)(iVar5 + 0xe);
          uVar4 = *param_2;
          piVar11 = piVar10;
          do {
            local_1e = uVar4;
            uVar4 = local_1e;
            if (local_1e == 0) goto LAB_018c_0612;
            do {
              if (uVar4 == 0) break;
              uVar4 = uVar4 - 1;
              piVar3 = piVar11;
              piVar11 = piVar11 + 1;
              uVar17 = local_20 == *piVar3;
            } while (!(bool)uVar17);
          } while (!(bool)uVar17);
          local_1e = local_1e - uVar4;
LAB_018c_0612:
          local_1e = local_1e - 1;
          puVar9 = local_6._0_2_;
          uVar16 = local_6._2_2_;
          local_2e = iVar5;
          local_2c = uVar15;
          if (local_1e == 0xffff) {
            local_1e = *param_2;
            *param_2 = *param_2 + 1;
            piVar10[local_1e] = local_20;
            uVar13 = (undefined2)((ulong)local_a >> 0x10);
            if (local_34 - local_1c < *(uint *)((int)local_a + local_20 * 0x1a + 0x18)) {
              local_1c = 0;
              *param_1 = *param_1 + 1;
            }
            puVar8 = (undefined1 *)((int)local_a + local_20 * 0x1a);
            puVar12 = puVar9 + local_1e * 0x1a;
            for (iVar5 = 0x1a; iVar5 != 0; iVar5 = iVar5 + -1) {
              puVar2 = puVar12;
              puVar12 = puVar12 + 1;
              puVar1 = puVar8;
              puVar8 = puVar8 + 1;
              *puVar2 = *puVar1;
            }
            iVar5 = local_1e * 0x1a;
            *(undefined2 *)(puVar9 + iVar5 + 0x16) = 1;
            uVar4 = *param_1;
            *(uint *)(puVar9 + iVar5) = uVar4;
            *(int *)(puVar9 + iVar5 + 2) = local_1c;
            local_1c = local_1c + *(int *)(puVar9 + iVar5 + 0x18);
            iVar5 = uVar4 * 8;
            *(int *)(local_e._0_2_ + iVar5 + 6) = local_1c;
            *(int *)(local_e._0_2_ + iVar5) = local_1c;
          }
          else {
            *(int *)(puVar9 + local_1e * 0x1a + 0x16) =
                 *(int *)(puVar9 + local_1e * 0x1a + 0x16) + 1;
          }
        } while( true );
      }
      SYSL_0090(local_e._0_2_,local_e._2_2_);
    }
    uVar4 = 0xfe87;
  }
  return uVar4;
}


// ---- FUN_018c_0912 @ 018c:0912

uint FUN_018c_0912(uint *param_1,int param_2,int *param_3,undefined4 param_4,undefined4 param_5)

{
  undefined1 *puVar1;
  int *piVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined4 *puVar6;
  undefined1 *puVar7;
  int *piVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined1 uVar14;
  undefined1 local_3d;
  uint local_3c;
  undefined2 local_38;
  undefined2 local_36;
  uint local_34;
  int local_32;
  undefined2 local_30;
  int local_2e;
  uint local_2c;
  uint local_2a;
  uint local_26;
  uint local_24;
  int local_22;
  undefined2 uStack_20;
  undefined1 local_1e [4];
  undefined1 local_1a [4];
  int local_16;
  undefined2 uStack_14;
  int local_12;
  undefined2 uStack_10;
  undefined4 local_e;
  undefined4 *local_a;
  undefined4 *local_6;
  
  uVar9 = (undefined2)((ulong)param_5 >> 0x10);
  iVar5 = (int)param_5;
  local_a = (undefined4 *)*(undefined4 *)(iVar5 + 0x1a);
  uStack_14 = (undefined2)((ulong)*(undefined4 *)(iVar5 + 0x60) >> 0x10);
  local_16 = (int)*(undefined4 *)(iVar5 + 0x60);
  local_3d = 3;
  local_3c = DECNFG_21_JUN_84_0239(&local_34,unaff_SS,0x57,0xf,unaff_DS,iVar5,uVar9);
  if (-1 < (int)local_3c) {
    if (local_34 < *(uint *)(local_16 + 3)) {
      local_34 = *(uint *)(local_16 + 3);
    }
    local_22 = iVar5 + 0x60;
    uStack_20 = uVar9;
    local_3c = SYSL_0087(0,*(int *)(iVar5 + 0x68) * 0x1a,0,local_1a,unaff_SS);
    if (-1 < (int)local_3c) {
      puVar7 = local_1a._0_2_;
      for (iVar5 = *(int *)(local_22 + 8) * 0x1a; iVar5 != 0; iVar5 = iVar5 + -1) {
        puVar1 = puVar7;
        puVar7 = puVar7 + 1;
        *puVar1 = 0;
      }
      local_3c = SYSL_0087(0,*(int *)(local_22 + 8) * 0xc,0,local_1e,unaff_SS);
      if (local_3c < 0x8000) {
        puVar7 = local_1e._0_2_;
        for (iVar5 = *(int *)(local_22 + 8) * 0xc; iVar5 != 0; iVar5 = iVar5 + -1) {
          puVar1 = puVar7;
          puVar7 = puVar7 + 1;
          *puVar1 = 0;
        }
        local_2c = 0xffff;
        local_2a = 0xffff;
        local_2e = 0;
        *param_1 = 0;
        uVar10 = (undefined2)((ulong)param_4 >> 0x10);
        uVar9 = (undefined2)param_4;
        DETB08_12_JUL_83_0002(uVar9,uVar10);
        local_3c = DETB07_12_JUL_83_0002(&local_6,unaff_SS,uVar9,uVar10);
        while (local_3c == 2) {
          while( true ) {
            local_e = *local_6;
            uVar13 = (undefined2)((ulong)local_e >> 0x10);
            iVar5 = (int)local_e;
            puVar7 = local_1a._0_2_;
            uVar12 = local_1a._2_2_;
            if (((local_2e != 0) && (local_34 - local_2e <= *(uint *)(iVar5 + 6))) ||
               (local_3c != 2)) break;
            if (*(uint *)(iVar5 + 8) < local_2a) {
              local_2a = *(uint *)(iVar5 + 8);
            }
            if (*(uint *)(iVar5 + 10) < local_2c) {
              local_2c = *(uint *)(iVar5 + 10);
            }
            *(int *)(puVar7 + *param_1 * 0xd + 0xb) = *(int *)(puVar7 + *param_1 * 0xd + 0xb) + 1;
            local_2e = local_2e + *(int *)(iVar5 + 6);
            local_3c = DETB07_12_JUL_83_0002(&local_6,unaff_SS,uVar9,uVar10);
          }
          iVar5 = *param_1 * 0xd;
          puVar7[iVar5] = 4;
          *(undefined2 *)(puVar7 + iVar5 + 1) = 0xd;
          *(int *)(puVar7 + iVar5 + 5) = local_2e;
          *(int *)(puVar7 + iVar5 + 7) = local_2e;
          *(int *)(puVar7 + iVar5 + 3) = local_2e + 0xe;
          local_2e = 0;
          *param_1 = *param_1 + 1;
        }
        DETB08_12_JUL_83_0002(uVar9,uVar10);
        local_24 = 0;
        do {
          puVar6 = (undefined4 *)local_a;
          uVar13 = (undefined2)((ulong)local_a >> 0x10);
          if ((*param_1 <= local_24) || (0x7fff < local_3c)) {
            local_38 = *(undefined2 *)(puVar6 + 2);
            local_36 = *(undefined2 *)((int)puVar6 + 10);
            *(undefined2 *)(puVar6 + 2) = *(undefined2 *)((int)puVar6 + 0x13);
            *(undefined2 *)((int)puVar6 + 10) = 0;
            local_24 = 0;
            while( true ) {
              puVar6 = (undefined4 *)local_a;
              uVar9 = (undefined2)((ulong)local_a >> 0x10);
              if ((*param_1 <= local_24) || ((int)local_3c < 0)) break;
              local_30 = 6;
              local_3c = FILEL_0048(&local_30,unaff_SS,local_1e._0_2_ + local_24 * 6,local_1e._2_2_,
                                    puVar6 + 2,uVar9,*(undefined2 *)(puVar6 + 1),
                                    *(undefined2 *)((int)puVar6 + 6),(int)*local_a,
                                    (int)((ulong)*local_a >> 0x10));
              local_24 = local_24 + 1;
            }
            *(undefined2 *)(puVar6 + 2) = local_38;
            *(undefined2 *)((int)puVar6 + 10) = local_36;
            if (0x7fff < local_3c) {
              local_3c = 0xfee5;
            }
            SYSL_0090(local_1a._0_2_,local_1a._2_2_);
            return local_3c;
          }
          iVar5 = local_24 * 6;
          uVar11 = local_1e._2_2_;
          puVar7 = local_1e._0_2_;
          *(undefined2 *)(puVar7 + iVar5) = *(undefined2 *)(local_1a._0_2_ + local_24 * 0xd + 3);
          uVar12 = *(undefined2 *)((int)puVar6 + 10);
          *(undefined2 *)(puVar7 + iVar5 + 2) = *(undefined2 *)(puVar6 + 2);
          *(undefined2 *)(puVar7 + iVar5 + 4) = uVar12;
          local_30 = 0xd;
          local_3c = FILEL_0048(&local_30,unaff_SS,local_1a._0_2_ + local_24 * 0xd,local_1a._2_2_,
                                puVar6 + 2,uVar13,*(undefined2 *)(puVar6 + 1),
                                *(undefined2 *)((int)puVar6 + 6),(int)*local_a,
                                (int)((ulong)*local_a >> 0x10));
          local_26 = 0;
          while ((local_26 < *(uint *)(local_1a._0_2_ + local_24 * 0xd + 0xb) && (local_3c < 0x8000)
                 )) {
            local_3c = DETB07_12_JUL_83_0002(&local_6,unaff_SS,uVar9,uVar10);
            local_e = *local_6;
            DEFR02_11_MAR_84_0002(-local_2c,-local_2a,(int)local_e,(int)((ulong)local_e >> 0x10));
            uVar13 = (undefined2)((ulong)local_e >> 0x10);
            iVar5 = (int)local_e;
            local_30 = *(undefined2 *)(iVar5 + 6);
            if ((*(char *)(iVar5 + 5) == '\x02') || (*(char *)(iVar5 + 5) == '\x05')) {
              uVar14 = 1;
              DEFI07_31_OCT_83_0002(0xff,1,0,0,iVar5,uVar13);
              _local_12 = CONCAT22(uVar13,iVar5);
              local_32 = *(int *)(iVar5 + 0xe);
              piVar8 = (int *)param_3;
              iVar3 = param_2;
              do {
                iVar4 = iVar3;
                iVar3 = iVar4;
                if (iVar4 == 0) goto LAB_018c_0c08;
                do {
                  if (iVar3 == 0) break;
                  iVar3 = iVar3 + -1;
                  piVar2 = piVar8;
                  piVar8 = piVar8 + 1;
                  uVar14 = local_32 == *piVar2;
                } while (!(bool)uVar14);
              } while (!(bool)uVar14);
              iVar4 = iVar4 - iVar3;
LAB_018c_0c08:
              *(int *)(iVar5 + 0xe) = iVar4 + -1;
              uVar13 = (undefined2)((ulong)local_a >> 0x10);
              puVar6 = (undefined4 *)local_a;
              local_3c = FILEL_0048(&local_30,unaff_SS,(int)local_e,(int)((ulong)local_e >> 0x10),
                                    puVar6 + 2,uVar13,*(undefined2 *)(puVar6 + 1),
                                    *(undefined2 *)((int)puVar6 + 6),(int)*local_a,
                                    (int)((ulong)*local_a >> 0x10));
              *(int *)((int)_local_12 + 0xe) = local_32;
            }
            else {
              uVar12 = (undefined2)((ulong)local_a >> 0x10);
              puVar6 = (undefined4 *)local_a;
              local_3c = FILEL_0048(&local_30,unaff_SS,iVar5,uVar13,puVar6 + 2,uVar12,
                                    *(undefined2 *)(puVar6 + 1),*(undefined2 *)((int)puVar6 + 6),
                                    (int)*local_a,(int)((ulong)*local_a >> 0x10));
            }
            DEFR02_11_MAR_84_0002(local_2c,local_2a,(int)local_e,(int)((ulong)local_e >> 0x10));
            local_26 = local_26 + 1;
          }
          local_30 = 1;
          if (-1 < (int)local_3c) {
            uVar13 = (undefined2)((ulong)local_a >> 0x10);
            puVar6 = (undefined4 *)local_a;
            local_3c = FILEL_0048(&local_30,unaff_SS,&local_3d,unaff_SS,puVar6 + 2,uVar13,
                                  *(undefined2 *)(puVar6 + 1),*(undefined2 *)((int)puVar6 + 6),
                                  (int)*local_a,(int)((ulong)*local_a >> 0x10));
          }
          local_24 = local_24 + 1;
        } while( true );
      }
    }
    local_3c = 0xfe87;
  }
  return local_3c;
}


// ---- FUN_018c_0d64 @ 018c:0d64

uint FUN_018c_0d64(undefined2 param_1,int param_2,undefined2 param_3,undefined4 param_4)

{
  undefined1 *puVar1;
  undefined4 *puVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  undefined4 *puVar6;
  undefined1 *puVar7;
  undefined4 *puVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 unaff_SS;
  uint local_12;
  undefined4 *local_a;
  undefined1 *local_6;
  undefined2 uStack_4;
  
  uVar9 = (undefined2)((ulong)param_4 >> 0x10);
  iVar5 = (int)param_4;
  uStack_4 = (undefined2)((ulong)*(undefined4 *)(iVar5 + 0x1a) >> 0x10);
  local_6 = (undefined1 *)(undefined1 *)*(undefined4 *)(iVar5 + 0x1a);
  uVar3 = SYSL_0087(0,0x43,0,&local_a,unaff_SS);
  if (uVar3 < 0x8000) {
    uVar10 = (undefined2)((ulong)local_a >> 0x10);
    puVar8 = (undefined4 *)local_a;
    puVar7 = local_6;
    puVar6 = puVar8;
    for (iVar4 = 0x43; iVar4 != 0; iVar4 = iVar4 + -1) {
      puVar2 = puVar6;
      puVar6 = (undefined4 *)((int)puVar6 + 1);
      puVar1 = puVar7;
      puVar7 = puVar7 + 1;
      *(undefined1 *)puVar2 = *puVar1;
    }
    *(undefined2 *)((int)puVar8 + 0x2f) = *(undefined2 *)((int)puVar8 + 0xf);
    *(undefined2 *)((int)puVar8 + 0x31) = 0;
    *(undefined2 *)((int)puVar8 + 0x1b) = param_3;
    *(undefined2 *)((int)puVar8 + 0x19) = *(undefined2 *)(iVar5 + 0x7e);
    *(int *)((int)puVar8 + 0x1f) = param_2;
    *(undefined2 *)((int)puVar8 + 0x1d) = *(undefined2 *)(iVar5 + 0x92);
    *(undefined2 *)((int)puVar8 + 0x17) = param_1;
    *(undefined2 *)((int)puVar8 + 0x15) = *(undefined2 *)(iVar5 + 0x6a);
    *(undefined2 *)((int)puVar8 + 0x29) = 0x1a;
    *(undefined2 *)((int)puVar8 + 0x2b) = 6;
    *(undefined2 *)((int)puVar8 + 0x2d) = 8;
    *(undefined2 *)((int)puVar8 + 0x11) = 0x34;
    *(int *)((int)puVar8 + 0x13) = param_2 * 8 + 0x34;
    UTTIME_0002((undefined1 *)((int)puVar8 + 0x3d),uVar10);
    uVar9 = (undefined2)((ulong)local_a >> 0x10);
    puVar6 = (undefined4 *)local_a;
    *(undefined2 *)(puVar6 + 2) = 0;
    *(undefined2 *)((int)puVar6 + 10) = 0;
    *(undefined2 *)(puVar6 + 3) = 0x34;
    local_12 = FILEL_0048(puVar6 + 3,uVar9,(undefined1 *)((int)puVar6 + 0xf),uVar9,puVar6 + 2,uVar9,
                          *(undefined2 *)(puVar6 + 1),*(undefined2 *)((int)puVar6 + 6),(int)*local_a
                          ,(int)((ulong)*local_a >> 0x10));
    if (0x7fff < local_12) {
      local_12 = 0xfee5;
    }
    SYSL_0090((undefined4 *)local_a,(int)((ulong)local_a >> 0x10));
  }
  else {
    local_12 = 0xfe87;
  }
  return local_12;
}


// ---- DEHK12_24_JAN_84_0eb8 @ 018c:0eb8

uint __stdcall16far DEHK12_24_JAN_84_0eb8(undefined4 param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  uint uVar2;
  int iVar3;
  undefined4 *puVar4;
  undefined1 *puVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 unaff_SS;
  uint local_18;
  undefined1 local_14 [4];
  undefined2 local_10;
  undefined2 local_e;
  undefined2 local_c;
  int local_a;
  undefined4 *local_8;
  
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  iVar3 = (int)param_2;
  local_8 = (undefined4 *)*(undefined4 *)(iVar3 + 0x1a);
  uVar7 = (undefined2)((ulong)local_8 >> 0x10);
  FILEL_005a(0,0,*(undefined2 *)((undefined4 *)local_8 + 1),
             *(undefined2 *)((int)(undefined4 *)local_8 + 6),(int)*local_8,
             (int)((ulong)*local_8 >> 0x10));
  local_18 = FUN_018c_0002(&local_8,unaff_SS,iVar3,uVar6);
  if (-1 < (int)local_18) {
    uVar8 = (undefined2)((ulong)local_8 >> 0x10);
    puVar4 = (undefined4 *)local_8;
    uVar7 = *(undefined2 *)((int)puVar4 + 0xf);
    *(undefined2 *)(puVar4 + 2) = uVar7;
    *(undefined2 *)((int)puVar4 + 10) = 0;
    uVar2 = FILEL_0063(uVar7,0,*(undefined2 *)(puVar4 + 1),*(undefined2 *)((int)puVar4 + 6),
                       (int)*local_8,(int)((ulong)*local_8 >> 0x10));
    if (uVar2 < 0x8000) {
      uVar8 = (undefined2)((ulong)param_1 >> 0x10);
      uVar7 = (undefined2)param_1;
      DETB14_12_JUL_83_0002(&local_a,unaff_SS,uVar7,uVar8);
      uVar2 = SYSL_0087(0,local_a << 1,0,local_14,unaff_SS);
      if (uVar2 < 0x8000) {
        puVar5 = local_14._0_2_;
        for (local_a = local_a << 1; local_a != 0; local_a = local_a + -1) {
          puVar1 = puVar5;
          puVar5 = puVar5 + 1;
          *puVar1 = 0;
        }
        local_18 = FUN_018c_048b(&local_e,unaff_SS,&local_c,unaff_SS,local_14._0_2_,local_14._2_2_,
                                 uVar7,uVar8,iVar3,uVar6);
        if (-1 < (int)local_18) {
          local_18 = FUN_018c_0912(&local_10,unaff_SS,local_c,local_14._0_2_,local_14._2_2_,uVar7,
                                   uVar8,iVar3,uVar6);
        }
        if (-1 < (int)local_18) {
          local_18 = FUN_018c_0d64(local_10,local_e,local_c,iVar3,uVar6);
        }
        if (0x7fff < local_18) {
          DEHK07_31_OCT_83_0002(local_18,iVar3,uVar6);
        }
        SYSL_0090(local_14._0_2_,local_14._2_2_);
      }
      else {
        local_18 = 0xfe87;
      }
    }
    else {
      local_18 = 0xfee5;
    }
  }
  return local_18;
}


// ---- DEHK12_24_JAN_84_1007 @ 018c:1007

uint __stdcall16far DEHK12_24_JAN_84_1007(undefined4 param_1)

{
  uint uVar1;
  undefined2 uVar2;
  undefined4 *puVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  uint local_c;
  undefined4 *local_8;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  uVar2 = (undefined2)param_1;
  local_c = FUN_018c_0002(&local_8,unaff_SS,uVar2,uVar4);
  if (-1 < (int)local_c) {
    uVar5 = (undefined2)((ulong)local_8 >> 0x10);
    puVar3 = (undefined4 *)local_8;
    *(undefined2 *)(puVar3 + 2) = 0;
    *(undefined2 *)((int)puVar3 + 10) = 0;
    uVar6 = *(undefined2 *)((int)puVar3 + 0xf);
    *(undefined2 *)(puVar3 + 2) = uVar6;
    *(undefined2 *)((int)puVar3 + 10) = 0;
    uVar1 = FILEL_0063(uVar6,0,*(undefined2 *)(puVar3 + 1),*(undefined2 *)((int)puVar3 + 6),
                       (int)*local_8,(int)((ulong)*local_8 >> 0x10));
    if (uVar1 < 0x8000) {
      local_c = FUN_018c_02bb(uVar2,uVar4);
      if (-1 < (int)local_c) {
        local_c = FUN_018c_01c4(uVar2,uVar4);
      }
      if (-1 < (int)local_c) {
        uVar6 = (undefined2)((ulong)local_8 >> 0x10);
        puVar3 = (undefined4 *)local_8;
        uVar1 = FILEL_005a(*(undefined2 *)(puVar3 + 2),*(undefined2 *)((int)puVar3 + 10),
                           *(undefined2 *)(puVar3 + 1),*(undefined2 *)((int)puVar3 + 6),
                           (int)*local_8,(int)((ulong)*local_8 >> 0x10));
        if (0x7fff < uVar1) {
          local_c = 0xfed4;
        }
      }
      if (-1 < (int)local_c) {
        local_c = FUN_018c_0406(uVar2,uVar4);
      }
      if (0x7fff < local_c) {
        uVar2 = (undefined2)((ulong)local_8 >> 0x10);
        FILEL_005a(0,0,*(undefined2 *)((undefined4 *)local_8 + 1),
                   *(undefined2 *)((int)(undefined4 *)local_8 + 6),(int)*local_8,
                   (int)((ulong)*local_8 >> 0x10));
      }
    }
    else {
      local_c = 0xfee5;
    }
  }
  return local_c;
}


