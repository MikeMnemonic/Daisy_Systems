// ---- DEGRPA_20_MAY_84_0002 @ 0035:0002

uint __stdcall16far
DEGRPA_20_MAY_84_0002(undefined4 param_1,undefined2 param_2,undefined4 param_3,undefined4 param_4)

{
  uint uVar1;
  int iVar2;
  undefined4 *puVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  undefined1 local_15;
  uint uStack_14;
  undefined2 local_12;
  undefined2 local_10;
  undefined2 local_e;
  int local_c;
  undefined2 uStack_a;
  undefined4 *local_8;
  
  uVar4 = (undefined2)((ulong)param_4 >> 0x10);
  iVar2 = (int)param_4;
  uStack_a = (undefined2)((ulong)*(undefined4 *)(iVar2 + 2) >> 0x10);
  local_c = (int)*(undefined4 *)(iVar2 + 2);
  local_8 = (undefined4 *)*(undefined4 *)(iVar2 + 0x1a);
  uVar5 = (undefined2)((ulong)local_8 >> 0x10);
  local_10 = *(undefined2 *)((undefined4 *)local_8 + 1);
  local_e = *(undefined2 *)((int)(undefined4 *)local_8 + 6);
  uStack_14 = DECNFG_21_JUN_84_0239(&local_15,unaff_SS,0x42,0,DAT_0035_0000,iVar2,uVar4);
  if (-1 < (int)uStack_14) {
    uVar5 = (undefined2)((ulong)param_3 >> 0x10);
    uVar1 = DBXL_0075(param_2,(int)param_3,uVar5,(int)*(undefined4 *)(local_c + 0x6e),
                      (int)((ulong)*(undefined4 *)(local_c + 0x6e) >> 0x10));
    _local_15 = CONCAT21(uVar1,local_15);
    if (uVar1 < 0x8000) {
      uVar1 = DBXL_003f((undefined4 *)local_8 + 1,(int)((ulong)local_8 >> 0x10),0xeff,0xeee,
                        _local_15,0xffff,1,1,uVar1 & 0xff00,(int)*(undefined4 *)(local_c + 0x6e),
                        (int)((ulong)*(undefined4 *)(local_c + 0x6e) >> 0x10));
      uStack_14 = uVar1;
      if (0x7fff < uVar1) {
        uStack_14 = 0xfee0;
      }
      if (-1 < (int)uStack_14) {
        uStack_14 = DEHK12_24_JAN_84_0eb8((int)param_1,(int)((ulong)param_1 >> 0x10),iVar2,uVar4);
        local_8 = (undefined4 *)*(undefined4 *)(iVar2 + 0x1a);
      }
      if (-1 < (int)uStack_14) {
        local_12 = DETRAN_14_MAY_84_008c(param_2,(int)param_3,uVar5);
      }
      uVar4 = (undefined2)((ulong)local_8 >> 0x10);
      puVar3 = (undefined4 *)local_8;
      if (((*(int *)((int)puVar3 + 6) != 0 || *(int *)(puVar3 + 1) != 0) &&
          (uVar1 = FILEL_002d(*(undefined2 *)(puVar3 + 1),*(undefined2 *)((int)puVar3 + 6),
                              (int)*local_8,(int)((ulong)*local_8 >> 0x10)), 0x7fff < uVar1)) &&
         (-1 < (int)uStack_14)) {
        uStack_14 = 0xfee3;
      }
      uVar4 = (undefined2)((ulong)local_8 >> 0x10);
      *(undefined2 *)((undefined4 *)local_8 + 1) = local_10;
      *(undefined2 *)((int)(undefined4 *)local_8 + 6) = local_e;
      iVar2 = DBXL_007e(1,(int)*(undefined4 *)(local_c + 0x6e),
                        (int)((ulong)*(undefined4 *)(local_c + 0x6e) >> 0x10));
      if (iVar2 < 2) {
        if (-1 < (int)uStack_14) {
          uStack_14 = 0xfdeb;
        }
      }
      else {
        DEDBX1_11_MAY_84_00ed
                  ((int)*(undefined4 *)(local_c + 0x6e),
                   (int)((ulong)*(undefined4 *)(local_c + 0x6e) >> 0x10));
      }
    }
    else {
      uStack_14 = 0xfdeb;
    }
  }
  return uStack_14;
}


