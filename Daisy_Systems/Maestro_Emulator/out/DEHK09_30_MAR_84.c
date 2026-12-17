// ---- DEHK09_30_MAR_84_0002 @ 0186:0002

uint __stdcall16far
DEHK09_30_MAR_84_0002(char *param_1,undefined2 param_2,undefined4 param_3,undefined4 param_4)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 unaff_SS;
  undefined1 local_11;
  uint local_10;
  undefined2 local_e;
  int local_c;
  undefined2 uStack_a;
  undefined4 *local_8;
  
  uVar2 = (undefined2)((ulong)param_4 >> 0x10);
  iVar1 = (int)param_4;
  local_8 = (undefined4 *)*(undefined4 *)(iVar1 + 0x1a);
  uStack_a = (undefined2)((ulong)*(undefined4 *)(iVar1 + 2) >> 0x10);
  local_c = (int)*(undefined4 *)(iVar1 + 2);
  local_10 = FUN_0186_00ee((char *)param_1,(int)((ulong)param_1 >> 0x10),param_2,(int)param_3,
                           (int)((ulong)param_3 >> 0x10),iVar1,uVar2);
  if (local_10 < 0x8000) {
    if (*(int *)(local_c + 0x9c) != 0 || *(int *)(local_c + 0x9a) != 0) {
      local_e = 1;
      if (*param_1 == -1) {
        local_11 = 0x59;
      }
      else if (*param_1 == '\0') {
        local_11 = 0x4e;
      }
      else {
        local_11 = 0xb2;
      }
      local_10 = FILEL_0048(&local_e,unaff_SS,&local_11,unaff_SS,local_c + 0x9e,uStack_a,
                            *(undefined2 *)(local_c + 0x9a),*(undefined2 *)(local_c + 0x9c),
                            (int)*local_8,(int)((ulong)*local_8 >> 0x10));
      if (0x7fff < local_10) {
        DEHK07_31_OCT_83_0002(0xfe20,iVar1,uVar2);
      }
      local_10 = FILEL_0012((int)*local_8,(int)((ulong)*local_8 >> 0x10));
      if (0x7fff < local_10) {
        DEHK07_31_OCT_83_0002(0xfe17,iVar1,uVar2);
      }
    }
    local_10 = 2;
  }
  return local_10;
}


// ---- FUN_0186_00ee @ 0186:00ee

int FUN_0186_00ee(undefined1 *param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
                 undefined4 param_5)

{
  undefined2 *puVar1;
  int iVar2;
  int iVar3;
  undefined2 *puVar4;
  undefined2 uVar5;
  undefined2 unaff_CS;
  undefined2 unaff_SS;
  undefined1 auStack_100 [218];
  undefined2 uStack_26;
  undefined2 uStack_24;
  undefined1 *puStack_22;
  undefined1 *puStack_20;
  undefined1 local_17 [2];
  undefined2 local_15 [4];
  char local_d;
  int local_c;
  undefined4 local_a;
  undefined2 local_6;
  undefined2 uStack_4;
  
  uVar5 = (undefined2)((ulong)param_5 >> 0x10);
  iVar3 = (int)param_5;
  uStack_4 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 2) >> 0x10);
  local_6 = (undefined2)*(undefined4 *)(iVar3 + 2);
  local_a = *(undefined4 *)(iVar3 + 0x24);
  while( true ) {
    puStack_20 = (undefined1 *)param_3;
    puStack_22 = (undefined1 *)param_2;
    uStack_26 = 0x124;
    uStack_24 = unaff_CS;
    UTIO_0002();
    puVar4 = local_15;
    for (iVar2 = 9; iVar2 != 0; iVar2 = iVar2 + -1) {
      puVar1 = puVar4;
      puVar4 = (undefined2 *)((int)puVar4 + 1);
      *(undefined1 *)puVar1 = 0;
    }
    local_15[0] = 1;
    *(int *)(iVar3 + 0x24) = (int)local_15;
    *(undefined2 *)(iVar3 + 0x26) = unaff_SS;
    puStack_20 = local_17;
    puStack_22 = auStack_100;
    uStack_24 = 0x1e4;
    unaff_CS = 0x4d;
    uStack_26 = 0x153;
    local_c = DEKBDR_07_JUN_84_0002();
    *(undefined2 *)(iVar3 + 0x24) = (int)local_a;
    *(undefined2 *)(iVar3 + 0x26) = (int)((ulong)local_a >> 0x10);
    if (local_c < 0) break;
    *param_1 = 0xff;
    if ((((local_d == 'Y') || (local_d == 'y')) || (*param_1 = 0, local_d == 'N')) ||
       ((local_d == 'n' || (*param_1 = 7, local_d == '\a')))) {
      return 2;
    }
  }
  return local_c;
}


