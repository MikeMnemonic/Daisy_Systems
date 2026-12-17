// ---- DEHK04_31_DEC_84_0002 @ 017c:0002

int __stdcall16far DEHK04_31_DEC_84_0002(undefined4 param_1)

{
  byte *pbVar1;
  int iVar2;
  byte bVar4;
  uint uVar3;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 unaff_SS;
  bool bVar9;
  undefined1 local_1d [3];
  uint local_1a;
  uint local_18;
  uint local_16;
  byte *local_c;
  undefined2 uStack_a;
  undefined4 *local_8;
  
  uVar8 = DAT_017c_0000;
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  local_8 = (undefined4 *)*(undefined4 *)(iVar5 + 0x1a);
  pbVar1 = (byte *)*(undefined4 *)(iVar5 + 2);
  uStack_a = (undefined2)((ulong)pbVar1 >> 0x10);
  local_c = (byte *)pbVar1;
  if ((*pbVar1 & 1) == 0) {
    (local_c + 0x8e)[0] = 0;
    (local_c + 0x8e)[1] = 0;
    (local_c + 0x90)[0] = 0;
    (local_c + 0x90)[1] = 0;
    iVar2 = 2;
  }
  else {
    iVar2 = DECNFG_21_JUN_84_0239(&local_18,unaff_SS,0x44,0,DAT_017c_0000,iVar5,uVar6);
    local_1d._1_2_ = iVar2;
    if (-1 < iVar2) {
      uVar7 = (undefined2)((ulong)local_8 >> 0x10);
      uVar3 = *(uint *)((int)(undefined4 *)local_8 + 10);
      bVar9 = uVar3 < local_16;
      if (uVar3 == local_16) {
        bVar9 = *(uint *)((undefined4 *)local_8 + 2) < local_18;
      }
      if (bVar9) {
        iVar2 = DECNFG_21_JUN_84_0239(local_1d,unaff_SS,0x42,0xf,uVar8,iVar5,uVar6);
        local_1d._1_2_ = iVar2;
        if (-1 < iVar2) {
          bVar4 = (byte)((uint)iVar2 >> 8);
          uVar3 = DBXL_003f(local_c + 0x8e,uStack_a,0xeff,0xeee,local_1d._0_2_,0xffff,
                            CONCAT11(bVar4,1),(uint)bVar4 << 8,CONCAT11(bVar4,0x26),
                            (int)*(undefined4 *)(local_c + 0x6e),
                            (int)((ulong)*(undefined4 *)(local_c + 0x6e) >> 0x10));
          local_1d._1_2_ = uVar3;
          if (uVar3 < 0x8000) {
            uVar8 = (undefined2)((ulong)local_8 >> 0x10);
            uVar3 = FILEL_0063(*(undefined2 *)((undefined4 *)local_8 + 2),
                               *(undefined2 *)((int)(undefined4 *)local_8 + 10),
                               *(undefined2 *)(local_c + 0x8e),*(undefined2 *)(local_c + 0x90),
                               (int)*local_8,(int)((ulong)*local_8 >> 0x10));
            local_1d._1_2_ = uVar3;
            if (0x7fff < uVar3) {
              local_1d._1_2_ = 0xfe30;
            }
            local_1a = FILEL_002d(*(undefined2 *)(local_c + 0x8e),*(undefined2 *)(local_c + 0x90),
                                  (int)*local_8,(int)((ulong)*local_8 >> 0x10));
            if (0x7fff < local_1a) {
              DEHK07_31_OCT_83_0002(0xfe2f,iVar5,uVar6);
            }
            (local_c + 0x8e)[0] = 0;
            (local_c + 0x8e)[1] = 0;
            (local_c + 0x90)[0] = 0;
            (local_c + 0x90)[1] = 0;
            iVar2 = local_1d._1_2_;
          }
          else {
            (local_c + 0x8e)[0] = 0;
            (local_c + 0x8e)[1] = 0;
            (local_c + 0x90)[0] = 0;
            (local_c + 0x90)[1] = 0;
            iVar2 = -0x1cf;
          }
        }
      }
      else {
        iVar2 = -0x1db;
      }
    }
  }
  return iVar2;
}


