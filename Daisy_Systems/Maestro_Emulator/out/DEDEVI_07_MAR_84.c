// ---- FUN_0023_0002 @ 0023:0002

void FUN_0023_0002(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  byte local_b;
  char local_a;
  byte local_9;
  int local_8;
  int local_6;
  undefined2 uStack_4;
  
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  uStack_4 = (undefined2)((ulong)*(undefined4 *)(iVar1 + 0x16) >> 0x10);
  local_6 = (int)*(undefined4 *)(iVar1 + 0x16);
  local_a = '\0';
  local_8 = DECNFG_21_JUN_84_0239(&local_a,unaff_SS,0x42,0,unaff_DS,iVar1,uVar2);
  if ((1 < local_8) && (local_a == -1)) {
    local_8 = DECNFG_21_JUN_84_0239(&local_9,unaff_SS,0x42,0xf,unaff_DS,iVar1,uVar2);
    if (1 < local_8) {
      iVar1 = (uint)local_9 * 3;
      *(byte *)(local_6 + iVar1) = local_9;
      *(undefined1 *)(local_6 + iVar1 + 1) = 0x81;
      *(undefined1 *)(local_6 + iVar1 + 2) = 1;
    }
    *(undefined1 *)(local_6 + 399) = 0x95;
    *(undefined1 *)(local_6 + 400) = 0x81;
    *(undefined1 *)(local_6 + 0x191) = 1;
    *(undefined1 *)(local_6 + 0x1b9) = 0x93;
    *(undefined1 *)(local_6 + 0x1ba) = 0x81;
    *(undefined1 *)(local_6 + 0x1bb) = 1;
  }
  SYML_0024(1,local_6,uStack_4);
  local_b = 0x30;
  do {
    if (0x39 < local_b) break;
    *(undefined1 *)(local_6 + (uint)local_b * 3 + 1) = 2;
    local_b = local_b + 1;
  } while (local_b != 0);
  *(undefined1 *)(local_6 + 0x82) = 5;
  *(undefined1 *)(local_6 + 0x88) = 5;
  *(undefined1 *)(local_6 + 0x8e) = 3;
  *(undefined1 *)(local_6 + 0x11b) = 3;
  *(undefined1 *)(local_6 + 0xaf) = 3;
  *(undefined1 *)(local_6 + 0x112) = 3;
  *(undefined1 *)(local_6 + 100) = 3;
  *(undefined1 *)(local_6 + 0x85) = 6;
  *(undefined1 *)(local_6 + 0x76) = 7;
  *(undefined1 *)(local_6 + 0x79) = 8;
  *(undefined1 *)(local_6 + 0x7c) = 9;
  *(undefined1 *)(local_6 + 0x1ce) = 0x9a;
  *(undefined1 *)(local_6 + 0x276) = 0xd2;
  *(undefined1 *)(local_6 + 0x1d7) = 0x9d;
  *(undefined1 *)(local_6 + 0x1dd) = 0x9f;
  *(undefined1 *)(local_6 + 0x1d1) = 0x9b;
  *(undefined1 *)(local_6 + 0x1b3) = 0x91;
  *(undefined1 *)(local_6 + 0x28b) = 0xd9;
  *(undefined1 *)(local_6 + 0x1c2) = 0x96;
  *(undefined1 *)(local_6 + 0x1c5) = 0x97;
  *(undefined1 *)(local_6 + 0x1bf) = 0x95;
  *(undefined1 *)(local_6 + 0x1bc) = 0x94;
  *(undefined1 *)(local_6 + 0x51) = 0x1b;
  *(undefined1 *)(local_6 + 0x1d4) = 0x9c;
  *(undefined1 *)(local_6 + 0x216) = 0xb2;
  *(undefined1 *)(local_6 + 0x279) = 0xd3;
  *(undefined1 *)(local_6 + 0x219) = 0xb3;
  *(undefined1 *)(local_6 + 0x27) = 0xd;
  *(undefined1 *)(local_6 + 0xf) = 10;
  *(undefined1 *)(local_6 + 0x1c3) = 0x81;
  *(undefined1 *)(local_6 + 0x1c6) = 0x81;
  *(undefined1 *)(local_6 + 0x1c0) = 0x81;
  *(undefined1 *)(local_6 + 0x1bd) = 0x81;
  *(undefined1 *)(local_6 + 0x52) = 0x81;
  *(undefined1 *)(local_6 + 0x1d5) = 0x81;
  *(undefined1 *)(local_6 + 0x28) = 0x81;
  *(undefined1 *)(local_6 + 0x217) = 0x81;
  *(undefined1 *)(local_6 + 0x27a) = 0x81;
  *(undefined1 *)(local_6 + 0x21a) = 0x81;
  *(undefined1 *)(local_6 + 0x10) = 0x81;
  *(undefined1 *)(local_6 + 0x1cf) = 0x81;
  *(undefined1 *)(local_6 + 0x277) = 0x81;
  *(undefined1 *)(local_6 + 0x1d8) = 0x81;
  *(undefined1 *)(local_6 + 0x1de) = 0x81;
  *(undefined1 *)(local_6 + 0x1d2) = 0x81;
  *(undefined1 *)(local_6 + 0x1b4) = 0x81;
  *(undefined1 *)(local_6 + 0x28c) = 0x81;
  *(undefined1 *)(local_6 + 0x256) = 0x80;
  *(undefined1 *)(local_6 + 0x26e) = 0x80;
  *(undefined1 *)(local_6 + 0x1c4) = 1;
  *(undefined1 *)(local_6 + 0x1c7) = 1;
  *(undefined1 *)(local_6 + 0x1c1) = 1;
  *(undefined1 *)(local_6 + 0x1be) = 1;
  *(undefined1 *)(local_6 + 0x53) = 1;
  *(undefined1 *)(local_6 + 0x1d6) = 1;
  *(undefined1 *)(local_6 + 0x29) = 1;
  *(undefined1 *)(local_6 + 0x218) = 1;
  *(undefined1 *)(local_6 + 0x27b) = 1;
  *(undefined1 *)(local_6 + 0x21b) = 1;
  *(undefined1 *)(local_6 + 0x11) = 1;
  *(undefined1 *)(local_6 + 0x1d0) = 1;
  *(undefined1 *)(local_6 + 0x278) = 1;
  *(undefined1 *)(local_6 + 0x1d9) = 1;
  *(undefined1 *)(local_6 + 0x1df) = 1;
  *(undefined1 *)(local_6 + 0x1d3) = 1;
  *(undefined1 *)(local_6 + 0x1b5) = 1;
  *(undefined1 *)(local_6 + 0x28d) = 1;
  return;
}


// ---- DEDEVI_07_MAR_84_0235 @ 0023:0235

int __stdcall16far DEDEVI_07_MAR_84_0235(undefined4 param_1)

{
  undefined4 uVar1;
  undefined2 uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  int local_6;
  
  iVar3 = DECNFG_21_JUN_84_0002(&local_6,unaff_SS,0x1e,DAT_0023_0000);
  if (-1 < iVar3) {
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    iVar3 = (int)param_1;
    uVar1 = *(undefined4 *)(iVar3 + 2);
    uVar5 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 0x16) >> 0x10);
    uVar2 = (undefined2)*(undefined4 *)(iVar3 + 0x16);
    GIOL_0090(local_6 * 3,uVar2,uVar5);
    FUN_0023_0002(iVar3,uVar4);
    uVar1 = *(undefined4 *)((int)uVar1 + 0x66);
    GIOL_0087(local_6 * 3,uVar2,uVar5,(int)uVar1,(int)((ulong)uVar1 >> 0x10));
    iVar3 = 2;
  }
  return iVar3;
}


// ---- DEDEVI_07_MAR_84_02b0 @ 0023:02b0

undefined2 __stdcall16far DEDEVI_07_MAR_84_02b0(undefined4 *param_1,undefined4 param_2)

{
  undefined4 uVar1;
  undefined2 uVar2;
  undefined2 unaff_SS;
  undefined1 local_27;
  uint local_26;
  undefined2 local_24;
  undefined2 local_22;
  undefined2 local_20;
  int local_1e;
  undefined1 local_1c [12];
  undefined2 local_10;
  int local_e;
  undefined4 *local_c;
  int local_8;
  undefined2 uStack_6;
  
  uVar2 = (undefined2)((ulong)param_2 >> 0x10);
  uVar1 = *(undefined4 *)((int)param_2 + 2);
  uStack_6 = (undefined2)((ulong)uVar1 >> 0x10);
  local_8 = (int)uVar1;
  local_c = (undefined4 *)*(undefined4 *)((int)param_2 + 0x1a);
  local_26 = FILEL_00f3(local_1c,unaff_SS,(int)*param_1,(int)((ulong)*param_1 >> 0x10),(int)*local_c
                        ,(int)((ulong)*local_c >> 0x10));
  if (local_26 < 0x8000) {
    local_20 = local_10;
    local_1e = local_e;
    if ((local_e != 0) ||
       (local_26 = SYSL_0087(0,local_10,0,local_8 + 0x8a,uStack_6), 0x7fff < local_26)) {
      return 0xfe87;
    }
    local_26 = FILEL_00bd((undefined4 *)local_c + 1,(int)((ulong)local_c >> 0x10),0,(int)*param_1,
                          (int)((ulong)*param_1 >> 0x10),(int)*local_c,
                          (int)((ulong)*local_c >> 0x10));
    if (0x7fff < local_26) {
      return 0xfe7c;
    }
    local_24 = 0;
    local_22 = 0;
    uVar2 = (undefined2)((ulong)local_c >> 0x10);
    local_26 = FILEL_003f(&local_27,unaff_SS,&local_20,unaff_SS,(int)*(undefined4 *)(local_8 + 0x8a)
                          ,(int)((ulong)*(undefined4 *)(local_8 + 0x8a) >> 0x10),&local_24,unaff_SS,
                          *(undefined2 *)((undefined4 *)local_c + 1),
                          *(undefined2 *)((int)(undefined4 *)local_c + 6),(int)*local_c,
                          (int)((ulong)*local_c >> 0x10));
    if (local_26 < 0x8000) {
      uVar2 = (undefined2)((ulong)local_c >> 0x10);
      local_26 = FILEL_002d(*(undefined2 *)((undefined4 *)local_c + 1),
                            *(undefined2 *)((int)(undefined4 *)local_c + 6),(int)*local_c,
                            (int)((ulong)*local_c >> 0x10));
      if (0x7fff < local_26) {
        return 0xfee3;
      }
      uVar2 = (undefined2)((ulong)local_c >> 0x10);
      *(undefined2 *)((undefined4 *)local_c + 1) = 0;
      *(undefined2 *)((int)(undefined4 *)local_c + 6) = 0;
      GIOL_007e(local_20,(int)*(undefined4 *)(local_8 + 0x8a),
                (int)((ulong)*(undefined4 *)(local_8 + 0x8a) >> 0x10),
                (int)*(undefined4 *)(local_8 + 0x66),
                (int)((ulong)*(undefined4 *)(local_8 + 0x66) >> 0x10));
      return 2;
    }
  }
  return 0xfee6;
}


