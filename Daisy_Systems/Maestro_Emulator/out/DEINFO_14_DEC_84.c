// ---- FUN_0047_0002 @ 0047:0002

void FUN_0047_0002(undefined2 *param_1,undefined2 *param_2,char param_3,char *param_4)

{
  undefined4 uVar1;
  char *pcVar2;
  undefined2 uVar3;
  
  while( true ) {
    uVar3 = (undefined2)((ulong)param_4 >> 0x10);
    pcVar2 = (char *)param_4;
    if ((*param_4 == param_3) || (*param_4 == '\0')) break;
    UTARI2_0002(7,pcVar2,uVar3);
    param_4 = (char *)CONCAT22(uVar3,pcVar2);
  }
  uVar1 = *(undefined4 *)(pcVar2 + 3);
  *param_2 = (int)uVar1;
  ((undefined2 *)param_2)[1] = (int)((ulong)uVar1 >> 0x10);
  *param_1 = *(undefined2 *)(pcVar2 + 1);
  return;
}


// ---- FUN_0047_004b @ 0047:004b

void FUN_0047_004b(undefined4 param_1)

{
  UTARI2_0002(4,(int)param_1,(int)((ulong)param_1 >> 0x10));
  return;
}


// ---- FUN_0047_0060 @ 0047:0060

void FUN_0047_0060(char *param_1)

{
  UTARI2_0002((uint)(byte)(*param_1 - 1) * 0x14 + 5,(char *)param_1,(int)((ulong)param_1 >> 0x10));
  return;
}


// ---- FUN_0047_0080 @ 0047:0080

undefined2
FUN_0047_0080(undefined2 *param_1,undefined2 param_2,undefined4 param_3,undefined4 param_4)

{
  undefined2 uVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  int iVar6;
  undefined2 unaff_SS;
  uint local_a;
  undefined4 local_6;
  
  local_6 = 0;
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  *param_1 = 0;
  ((undefined2 *)param_1)[1] = 0;
  local_a = CMDL_007e(&local_6,unaff_SS,param_2,(int)param_3,(int)((ulong)param_3 >> 0x10),3);
  if (-1 < (int)local_a) {
    uVar4 = (undefined2)((ulong)param_4 >> 0x10);
    uVar1 = (undefined2)param_4;
    uVar5 = (undefined2)((ulong)local_6 >> 0x10);
    uVar2 = (undefined2)local_6;
    FUN_0047_004b(uVar2,uVar5);
    FILEL_00ab(0xeee,0xff00,0xffff,uVar2,uVar5,uVar1,uVar4);
    local_a = GIOL_0063((undefined2 *)param_1,uVar3,(int)local_6,(int)((ulong)local_6 >> 0x10));
  }
  iVar6 = (int)((ulong)local_6 >> 0x10);
  if (iVar6 != 0 || (int)local_6 != 0) {
    SYSL_0090((int)local_6,iVar6);
  }
  if (local_a < 0x8000) {
    uVar3 = 2;
  }
  else {
    uVar3 = 0xfeb4;
  }
  return uVar3;
}


// ---- FUN_0047_0119 @ 0047:0119

undefined2 FUN_0047_0119(undefined2 *param_1,undefined2 param_2,undefined4 param_3)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 unaff_SS;
  uint local_a;
  undefined4 local_6;
  
  local_6 = 0;
  uVar1 = (undefined2)((ulong)param_1 >> 0x10);
  *param_1 = 0;
  ((undefined2 *)param_1)[1] = 0;
  local_a = CMDL_007e(&local_6,unaff_SS,param_2,(int)param_3,(int)((ulong)param_3 >> 0x10),1);
  if (-1 < (int)local_a) {
    local_a = GIOL_0063((undefined2 *)param_1,uVar1,(int)local_6,(int)((ulong)local_6 >> 0x10));
  }
  iVar2 = (int)((ulong)local_6 >> 0x10);
  if (iVar2 != 0 || (int)local_6 != 0) {
    SYSL_0090((int)local_6,iVar2);
  }
  if (local_a < 0x8000) {
    uVar1 = 2;
  }
  else {
    uVar1 = 0xfeb4;
  }
  return uVar1;
}


// ---- FUN_0047_018a @ 0047:018a

undefined4 FUN_0047_018a(undefined4 param_1)

{
  long lVar1;
  int iVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  UTARI2_0002(0xe,iVar2,uVar3);
  lVar1 = (ulong)*(uint *)(iVar2 + 4) * (ulong)*(uint *)(iVar2 + 6);
  return CONCAT22((int)((ulong)lVar1 >> 0x10),*(undefined2 *)(iVar2 + (int)lVar1 * 2 + 8));
}


// ---- FUN_0047_01c2 @ 0047:01c2

void FUN_0047_01c2(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined2 uVar9;
  int iVar10;
  int iVar11;
  undefined1 local_26 [20];
  undefined2 local_12;
  uint local_10;
  int local_e;
  undefined1 local_c [2];
  int local_a;
  int iStack_8;
  int local_6;
  int iStack_4;
  
  iVar6 = (int)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  iVar5 = iVar2;
  DEFI07_31_OCT_83_0002(0xff,2,0,0,iVar2,iVar6);
  uVar3 = (undefined2)param_2;
  uVar7 = (undefined2)((ulong)param_2 >> 0x10);
  iStack_4 = iVar6;
  local_6 = iVar5;
  if (iVar6 == 0 && iVar5 == 0) {
    uVar9 = 0x13a;
    uVar1 = 0x1a;
  }
  else {
    local_12 = OFORMT_017f(0x2c,0xc6,unaff_DS,uVar3,uVar7);
    local_12 = OFORMT_017f(0x18,0xf2,unaff_DS,uVar3,uVar7);
    uVar9 = 0x10a;
    uVar1 = 0x30;
  }
  local_12 = OFORMT_017f(uVar1,uVar9,unaff_DS,uVar3,uVar7);
  do {
    uVar1 = (undefined2)param_3;
    uVar9 = (undefined2)((ulong)param_3 >> 0x10);
    if (iStack_4 == 0 && local_6 == 0) {
      iVar5 = iVar2;
      iVar4 = iVar6;
      iVar10 = 0;
      iVar11 = 0;
      do {
        do {
          DEFI07_31_OCT_83_0002(0xff,2,iVar10,iVar11,iVar2,iVar6);
          iStack_4 = iVar4;
          local_6 = iVar5;
          if (iVar4 == 0 && iVar5 == 0) {
            OFORMT_017f(0,0x745,unaff_DS,uVar3,uVar7);
            return;
          }
          local_e = FUN_0047_018a(iVar5,iVar4);
          iVar5 = local_6;
          iVar4 = iStack_4;
          iVar10 = local_6;
          iVar11 = iStack_4;
        } while (local_e != -1);
        local_12 = DEEX24_23_SEP_83_0002
                             (local_c,unaff_SS,local_26,unaff_SS,*(undefined2 *)(local_6 + 4),uVar1,
                              uVar9);
        *(undefined1 *)0xad = local_c[0];
        *(int *)0xae = (int)local_26;
        *(undefined2 *)0xb0 = unaff_SS;
        local_12 = OFORMT_08ca(0xad,unaff_DS,1,6,0x170,unaff_DS,uVar3,uVar7);
        local_12 = OFORMT_015b(0x1c,0x154,unaff_DS,uVar3,uVar7);
        iVar5 = iStack_4;
        iVar4 = local_6;
        UTARI2_0002(0xe,local_6,iStack_4);
        _local_a = CONCAT22(iVar5,iVar4);
        local_10 = 0;
        do {
          uVar8 = (undefined2)((ulong)_local_a >> 0x10);
          iVar5 = (int)_local_a;
          if (*(int *)(iVar5 + 4) * *(int *)(iVar5 + 6) - 1U < local_10) break;
          local_12 = OFORMT_015b(1,iVar5 + local_10 * 2 + 8,uVar8,uVar3,uVar7);
          local_10 = local_10 + 1;
        } while (local_10 != 0);
        local_12 = OFORMT_017f(0,0x744,unaff_DS,uVar3,uVar7);
        iVar5 = local_6;
        iVar4 = iStack_4;
        iVar10 = local_6;
        iVar11 = iStack_4;
      } while( true );
    }
    local_e = FUN_0047_018a(local_6,iStack_4);
    if (local_e != -1) {
      local_12 = DEEX24_23_SEP_83_0002
                           (local_c,unaff_SS,local_26,unaff_SS,*(undefined2 *)(local_6 + 4),uVar1,
                            uVar9);
      *(undefined1 *)0xad = local_c[0];
      *(int *)0xae = (int)local_26;
      *(undefined2 *)0xb0 = unaff_SS;
      local_12 = OFORMT_08ca(0xad,unaff_DS,1,6,0x170,unaff_DS,uVar3,uVar7);
      FUN_0047_0974(local_e,iVar2,iVar6,uVar3,uVar7,uVar1,uVar9);
      iVar5 = iStack_4;
      iVar4 = local_6;
      UTARI2_0002(0xe,local_6,iStack_4);
      _local_a = CONCAT22(iVar5,iVar4);
      local_10 = 0;
      do {
        uVar1 = (undefined2)((ulong)_local_a >> 0x10);
        iVar5 = (int)_local_a;
        if (*(int *)(iVar5 + 4) * *(int *)(iVar5 + 6) - 1U < local_10) break;
        local_12 = OFORMT_015b(1,iVar5 + local_10 * 2 + 8,uVar1,uVar3,uVar7);
        local_10 = local_10 + 1;
      } while (local_10 != 0);
      local_12 = OFORMT_017f(0,0x743,unaff_DS,uVar3,uVar7);
    }
    iVar5 = iStack_4;
    DEFI07_31_OCT_83_0002(0xff,2,local_6,iStack_4,iVar2,iVar6);
    iStack_4 = iVar5;
  } while( true );
}


// ---- FUN_0047_0465 @ 0047:0465

void FUN_0047_0465(undefined1 param_1,undefined2 param_2,undefined4 param_3,undefined4 param_4)

{
  undefined2 uVar1;
  undefined2 uVar2;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined1 uVar3;
  undefined2 local_8;
  undefined1 local_6 [4];
  
  uVar3 = 0;
  *(int *)0xae = (int)&param_2;
  *(undefined2 *)0xb0 = unaff_SS;
  *(undefined1 *)0xad = 2;
  OFORMT_08ca(0xad,unaff_DS,1,8,0x176,unaff_DS,(int)param_4,(int)((ulong)param_4 >> 0x10));
  FUN_0047_0002(&local_8,unaff_SS,local_6,unaff_SS,*(undefined2 *)((int)param_3 + 4),0x28f,unaff_DS)
  ;
  OFORMT_015b(local_8,local_6._0_2_,local_6._2_2_,(int)param_4,(int)((ulong)param_4 >> 0x10));
  *(undefined1 *)0xad = 1;
  *(int *)0xae = (int)param_3 + 5;
  *(undefined2 *)0xb0 = (int)((ulong)param_3 >> 0x10);
  OFORMT_08ca(0xad,unaff_DS,1,8,0x176,unaff_DS,(int)param_4,(int)((ulong)param_4 >> 0x10));
  uVar1 = (undefined2)((ulong)param_3 >> 0x10);
  if (((CONCAT11(uVar3,param_1) >> 1 | CONCAT11(uVar3,param_1) << 8) & 0x100) == 0) {
    FUN_0047_0002(&local_8,unaff_SS,local_6,unaff_SS,*(undefined2 *)((int)param_3 + 0xe),0x2b9,
                  unaff_DS);
    OFORMT_015b(local_8,local_6._0_2_,local_6._2_2_,(int)param_4,(int)((ulong)param_4 >> 0x10));
    FUN_0047_0002(&local_8,unaff_SS,local_6,unaff_SS,*(undefined2 *)((int)param_3 + 0xf),0x31b,
                  unaff_DS);
    OFORMT_015b(local_8,local_6._0_2_,local_6._2_2_,(int)param_4,(int)((ulong)param_4 >> 0x10));
    *(undefined1 *)0xad = 2;
    *(int *)0xae = (int)param_3 + 0x11;
    *(undefined2 *)0xb0 = (int)((ulong)param_3 >> 0x10);
    OFORMT_08ca(0xad,unaff_DS,1,7,0x186,unaff_DS,(int)param_4,(int)((ulong)param_4 >> 0x10));
    *(undefined1 *)0xad = 8;
    *(int *)0xae = (int)param_3 + 6;
    *(undefined2 *)0xb0 = (int)((ulong)param_3 >> 0x10);
    uVar2 = (undefined2)((ulong)param_4 >> 0x10);
    uVar1 = (undefined2)param_4;
  }
  else {
    FUN_0047_0002(&local_8,unaff_SS,local_6,unaff_SS,*(undefined2 *)((int)param_3 + 0x16),0x2b9,
                  unaff_DS);
    OFORMT_015b(local_8,local_6._0_2_,local_6._2_2_,(int)param_4,(int)((ulong)param_4 >> 0x10));
    FUN_0047_0002(&local_8,unaff_SS,local_6,unaff_SS,*(undefined2 *)((int)param_3 + 0x17),0x2dc,
                  unaff_DS);
    OFORMT_015b(local_8,local_6._0_2_,local_6._2_2_,(int)param_4,(int)((ulong)param_4 >> 0x10));
    *(undefined1 *)0xad = 2;
    *(int *)0xae = (int)param_3 + 0x19;
    *(undefined2 *)0xb0 = (int)((ulong)param_3 >> 0x10);
    OFORMT_08ca(0xad,unaff_DS,1,7,0x186,unaff_DS,(int)param_4,(int)((ulong)param_4 >> 0x10));
    *(undefined1 *)0xad = 0x10;
    *(int *)0xae = (int)param_3 + 6;
    *(undefined2 *)0xb0 = (int)((ulong)param_3 >> 0x10);
    uVar2 = (undefined2)((ulong)param_4 >> 0x10);
    uVar1 = (undefined2)param_4;
  }
  OFORMT_0922(0xad,unaff_DS,1,8,0x17e,unaff_DS,uVar1,uVar2);
  return;
}


// ---- FUN_0047_0675 @ 0047:0675

undefined2 FUN_0047_0675(undefined2 *param_1,undefined4 param_2,undefined4 param_3)

{
  char cVar1;
  int iVar2;
  undefined2 *puVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 *puVar6;
  int iVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  bool bVar11;
  char local_35;
  int local_30;
  uint local_2e;
  undefined1 local_2c [2];
  uint local_2a;
  int local_28;
  undefined2 local_26;
  undefined2 local_24;
  undefined1 local_22 [8];
  undefined4 local_1a;
  undefined2 *local_16;
  int iStack_14;
  undefined2 local_a;
  undefined2 uStack_8;
  undefined1 local_6 [4];
  
  local_30 = 0;
  iVar7 = (int)((ulong)param_1 >> 0x10);
  puVar3 = (undefined2 *)param_1;
  FUN_0047_0002(&local_24,unaff_SS,local_22,unaff_SS,*(undefined2 *)((int)puVar3 + 5),0x4d8,unaff_DS
               );
  *(undefined1 *)0xad = (char)local_24;
  *(undefined2 *)0xae = (int)local_22._0_4_;
  *(undefined2 *)0xb0 = SUB42(local_22._0_4_,2);
  *(undefined1 *)0xc1 = (char)local_24;
  *(undefined2 *)0xc2 = (int)local_22._0_4_;
  *(undefined2 *)0xc4 = SUB42(local_22._0_4_,2);
  *(undefined2 *)0x0 = 0x14;
  uVar8 = (undefined2)((ulong)param_3 >> 0x10);
  uVar4 = (undefined2)param_3;
  DEEX05_09_MAY_84_0002(local_2c,unaff_SS,0,unaff_DS,0x8e,unaff_DS,puVar3,iVar7,uVar4,uVar8);
  *(undefined1 *)0xb2 = *(undefined1 *)0x0;
  *(undefined2 *)0xb3 = 0x8e;
  *(undefined2 *)0xb5 = unaff_DS;
  puVar6 = puVar3;
  DEFI07_31_OCT_83_0002(0xff,6,0,0,puVar3,iVar7);
  uVar5 = (undefined2)param_2;
  uVar9 = (undefined2)((ulong)param_2 >> 0x10);
  local_16 = puVar6;
  iStack_14 = iVar7;
  if (iVar7 != 0 || puVar6 != (undefined2 *)0x0) {
    *(undefined1 *)0xb7 = 2;
    *(int *)0xb8 = (int)(puVar6 + 7);
    *(int *)0xba = iVar7;
    *(undefined1 *)0xbc = 2;
    *(int *)0xbd = (int)(puVar6 + 8);
    *(int *)0xbf = iVar7;
    OFORMT_0922(0xad,unaff_DS,5,0x50,0x38b,unaff_DS,uVar5,uVar9);
    if (local_16[8] != 0) {
      OFORMT_017f(0x21,0x3db,unaff_DS,uVar5,uVar9);
      OFORMT_017f(0x22,0x3fc,unaff_DS,uVar5,uVar9);
      OFORMT_017f(0x24,0x41e,unaff_DS,uVar5,uVar9);
    }
    iVar2 = iStack_14;
    puVar6 = local_16;
    UTARI2_0002(0x12,local_16,iStack_14);
    local_1a = (undefined2 *)CONCAT22(iVar2,puVar6);
    local_2e = 1;
    do {
      if ((uint)local_16[8] < local_2e) break;
      local_2a = 1;
      do {
        if (2 < local_2a) break;
        puVar6 = (undefined2 *)local_1a;
        uVar10 = (undefined2)((ulong)local_1a >> 0x10);
        if (local_2a == 1) {
          local_35 = *(char *)(puVar6 + 2);
          local_26 = *local_1a;
          local_28 = puVar6[1];
        }
        else {
          local_35 = *(char *)((int)puVar6 + 0xb);
          local_26 = *(undefined2 *)((int)puVar6 + 7);
          local_28 = *(int *)((int)puVar6 + 9);
        }
        bVar11 = local_35 == '\x03';
        if ((!bVar11) && (bVar11 = local_35 == '\x05', !bVar11)) {
          bVar11 = local_35 == '\x06';
        }
        if (!bVar11) {
          uVar10 = uVar4;
          DEFI13_31_OCT_83_0072
                    (local_26,local_6,unaff_SS,CONCAT11((char)((uint)local_28 >> 8),0xff),uVar4,
                     uVar8);
          _local_a = CONCAT22(uVar8,uVar10);
          *(undefined2 *)0x0 = 0x14;
          DEEX05_09_MAY_84_0002(local_2c,unaff_SS,0,unaff_DS,0x8e,unaff_DS,uVar10,uVar8,uVar4,uVar8)
          ;
          *(undefined1 *)0xad = *(undefined1 *)0x0;
          *(undefined2 *)0xae = 0x8e;
          *(undefined2 *)0xb0 = unaff_DS;
          FUN_0047_0002(&local_24,unaff_SS,local_22,unaff_SS,*(undefined2 *)((int)_local_a + 5),
                        0x4fb,unaff_DS);
          OFORMT_08ca(0xad,unaff_DS,1,local_24,(int)local_22._0_4_,SUB42(local_22._0_4_,2),uVar5,
                      uVar9);
          if (local_28 != -1) {
            uVar10 = (undefined2)((ulong)_local_a >> 0x10);
            cVar1 = *(char *)((int)_local_a + 5);
            if (((cVar1 == '\x02') || (cVar1 == '\x01')) || (cVar1 == '\x05')) {
              FUN_0047_0974(local_28,(int)_local_a,uVar10,uVar5,uVar9,uVar4,uVar8);
            }
          }
          OFORMT_017f(1,0x746,unaff_DS,uVar5,uVar9);
        }
        if (local_35 == '\x05') {
          local_30 = local_30 + 1;
        }
        local_2a = local_2a + 1;
      } while (local_2a != 0);
      uVar10 = (undefined2)((ulong)local_1a >> 0x10);
      puVar6 = (undefined2 *)local_1a;
      UTARI2_0002(0xe,puVar6,uVar10);
      local_1a = (undefined2 *)CONCAT22(uVar10,puVar6);
      local_2e = local_2e + 1;
    } while (local_2e != 0);
    if (local_30 != 0) {
      *(undefined1 *)0xad = 2;
      *(int *)0xae = (int)&local_30;
      *(undefined2 *)0xb0 = unaff_SS;
      OFORMT_0922(0xad,unaff_DS,1,0x1a,0x442,unaff_DS,uVar5,uVar9);
    }
  }
  OFORMT_017f(0,0x747,unaff_DS,uVar5,uVar9);
  FUN_0047_01c2(puVar3,iVar7,uVar5,uVar9,uVar4,uVar8);
  return 2;
}


// ---- FUN_0047_0974 @ 0047:0974

void FUN_0047_0974(uint param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  int iVar1;
  undefined1 uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined2 unaff_DS;
  int local_12;
  uint local_10;
  int local_6;
  int iStack_4;
  
  *(undefined1 *)0xad = 1;
  *(undefined2 *)0xae = 0x537;
  *(undefined2 *)0xb0 = unaff_DS;
  *(undefined1 *)0xb2 = 0;
  *(undefined2 *)0xb3 = 0x748;
  *(undefined2 *)0xb5 = unaff_DS;
  iVar4 = (int)((ulong)param_2 >> 0x10);
  iVar3 = (int)param_2;
  if (*(char *)(iVar3 + 5) == '\x01') {
    iVar1 = iVar3;
    DEFI07_31_OCT_83_0002(0xff,8,0,0,iVar3,iVar4);
    _local_6 = CONCAT22(iVar4,iVar1);
    local_10 = 0;
    while( true ) {
      iVar5 = (int)((ulong)_local_6 >> 0x10);
      iVar1 = (int)_local_6;
      if ((iVar5 == 0 && iVar1 == 0) || (param_1 <= local_10)) break;
      uVar2 = (undefined1)((ulong)_local_6 >> 8);
      DEFI07_31_OCT_83_0002(CONCAT11(uVar2,0xff),CONCAT11(uVar2,8),iVar1,iVar5,iVar3,iVar4);
      _local_6 = CONCAT22(iVar5,iVar1);
      local_10 = local_10 + 1;
    }
    if (iVar5 != 0 || iVar1 != 0) {
      *(undefined1 *)0xad = 1;
      *(int *)0xae = iVar1 + 0x1d;
      *(int *)0xb0 = iVar5;
      *(undefined1 *)0xb2 = 0x10;
      *(int *)0xb3 = iVar1 + 0x1e;
      *(int *)0xb5 = iVar5;
    }
  }
  if (*(char *)(iVar3 + 5) == '\x02') {
    DEFI07_31_OCT_83_0002(0xff,1,0,0,iVar3,iVar4);
    if (iVar4 == 0 && iVar3 == 0) {
      local_12 = -0x164;
    }
    if ((-1 < local_12) &&
       (DECT01_14_JUL_83_0002
                  (*(undefined2 *)(iVar3 + 0xe),(int)param_4,(int)((ulong)param_4 >> 0x10)),
       *(int *)(iVar3 + 4) != 0)) {
      UTARI2_0002(param_1 * 0x13 + 0xc,iVar3,iVar4);
      *(undefined1 *)0xad = 1;
      *(int *)0xae = iVar3 + 5;
      *(int *)0xb0 = iVar4;
      *(undefined1 *)0xb2 = 8;
      *(int *)0xb3 = iVar3 + 6;
      *(int *)0xb5 = iVar4;
    }
  }
  OFORMT_08ca(0xad,unaff_DS,2,0x12,0x525,unaff_DS,(int)param_3,(int)((ulong)param_3 >> 0x10));
  return;
}


// ---- FUN_0047_0ad5 @ 0047:0ad5

undefined2 FUN_0047_0ad5(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  undefined1 extraout_AH;
  undefined2 uVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  int iVar6;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  int local_a;
  undefined1 local_8 [2];
  int local_6;
  int iStack_4;
  
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  uVar1 = (undefined2)param_2;
  OFORMT_015b(0x32,0x538,unaff_DS,uVar1,uVar4);
  *(undefined2 *)0x0 = 0x14;
  uVar5 = (undefined2)((ulong)param_3 >> 0x10);
  iVar6 = (int)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  DEEX05_09_MAY_84_0002(local_8,unaff_SS,0,unaff_DS,0x8e,unaff_DS,iVar2,iVar6,(int)param_3,uVar5);
  OFORMT_015b(*(undefined2 *)0x0,0x8e,unaff_DS,uVar1,uVar4);
  OFORMT_017f(2,0x749,unaff_DS,uVar1,uVar4);
  iVar3 = iVar2;
  DEFI07_31_OCT_83_0002(0xff,8,0,0,iVar2,iVar6);
  local_6 = iVar3;
  iStack_4 = iVar6;
  if (iVar6 != 0 || iVar3 != 0) {
    OFORMT_017f(0x33,0x56a,unaff_DS,uVar1,uVar4);
    OFORMT_017f(0x34,0x59d,unaff_DS,uVar1,uVar4);
    OFORMT_017f(0x35,0x5d1,unaff_DS,uVar1,uVar4);
  }
  local_a = 0;
  while (iStack_4 != 0 || local_6 != 0) {
    FUN_0047_0465(CONCAT11((char)((uint)(local_6 + 0x18) >> 8),0xff),local_a,local_6 + 0x18,iStack_4
                  ,uVar1,uVar4);
    iVar3 = iStack_4;
    DEFI07_31_OCT_83_0002
              (CONCAT11(extraout_AH,0xff),CONCAT11(extraout_AH,8),local_6,iStack_4,iVar2,iVar6);
    local_a = local_a + 1;
    iStack_4 = iVar3;
  }
  OFORMT_017f(0,0x74b,unaff_DS,uVar1,uVar4);
  FUN_0047_01c2(iVar2,iVar6,uVar1,uVar4,(int)param_3,uVar5);
  return 2;
}


// ---- FUN_0047_0c1b @ 0047:0c1b

uint FUN_0047_0c1b(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  uint uVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  int iVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  uint local_1e;
  undefined1 local_1a [2];
  undefined1 local_18 [2];
  undefined1 local_16 [2];
  int local_14;
  int iStack_12;
  uint local_10;
  undefined2 local_e;
  undefined2 uStack_c;
  int local_a;
  int iStack_8;
  int local_6;
  int iStack_4;
  
  local_1e = 2;
  iVar7 = (int)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  iVar3 = iVar2;
  DEFI07_31_OCT_83_0002(0xff,1,0,0,iVar2,iVar7);
  _local_6 = CONCAT22(iVar7,iVar3);
  if (iVar7 == 0 && iVar3 == 0) {
    local_1e = 0xfe9c;
  }
  uVar4 = (undefined2)param_3;
  uVar8 = (undefined2)((ulong)param_3 >> 0x10);
  if (-1 < (int)local_1e) {
    DECT01_14_JUL_83_0002(*(undefined2 *)(iVar3 + 0xe),uVar4,uVar8);
    _local_a = CONCAT22(iVar7,iVar3);
  }
  if (local_1e < 0x8000) {
    iVar3 = iVar2;
    DEFI07_31_OCT_83_0002(0xff,1,0,0,iVar2,iVar7);
    _local_6 = CONCAT22(iVar7,iVar3);
    DEEX06_31_OCT_83_0002
              (local_18,unaff_SS,local_16,unaff_SS,*(undefined2 *)(iVar3 + 0xe),uVar4,uVar8);
    *(undefined2 *)0x0 = 0x14;
    local_14 = iVar3;
    iStack_12 = iVar7;
    DEEX05_09_MAY_84_0002(local_1a,unaff_SS,0,unaff_DS,0x8e,unaff_DS,iVar2,iVar7,uVar4,uVar8);
    *(undefined1 *)0xad = local_16[0];
    *(int *)0xae = local_14;
    *(int *)0xb0 = iStack_12;
    *(undefined1 *)0xb2 = *(undefined1 *)0x0;
    *(undefined2 *)0xb3 = 0x8e;
    *(undefined2 *)0xb5 = unaff_DS;
    uVar9 = (undefined2)((ulong)param_2 >> 0x10);
    uVar5 = (undefined2)param_2;
    OFORMT_0922(0xad,unaff_DS,2,0x33,0x606,unaff_DS,uVar5,uVar9);
    if (*(int *)((int)_local_a + 4) != 0) {
      OFORMT_017f(0x33,0x639,unaff_DS,uVar5,uVar9);
      OFORMT_017f(0x34,0x66c,unaff_DS,uVar5,uVar9);
      local_1e = OFORMT_017f(0x35,0x6a0,unaff_DS,uVar5,uVar9);
      uVar10 = (undefined2)((ulong)_local_a >> 0x10);
      uVar6 = (undefined2)_local_a;
      UTARI2_0002(0xc,uVar6,uVar10);
      _local_e = CONCAT22(uVar10,uVar6);
      local_10 = 0;
      do {
        uVar1 = *(int *)((int)_local_a + 4) - 1;
        if (uVar1 < local_10) break;
        FUN_0047_0465(uVar1 & 0xff00,local_10,(int)_local_e,(int)((ulong)_local_e >> 0x10),uVar5,
                      uVar9);
        uVar10 = (undefined2)((ulong)_local_e >> 0x10);
        uVar6 = (undefined2)_local_e;
        UTARI2_0002(0x13,uVar6,uVar10);
        _local_e = CONCAT22(uVar10,uVar6);
        local_10 = local_10 + 1;
      } while (local_10 != 0);
    }
    OFORMT_017f(0,0x74c,unaff_DS,uVar5,uVar9);
    FUN_0047_01c2(iVar2,iVar7,uVar5,uVar9,uVar4,uVar8);
  }
  return local_1e;
}


// ---- FUN_0047_0de7 @ 0047:0de7

void FUN_0047_0de7(undefined4 param_1)

{
  undefined1 *puVar1;
  char *pcVar2;
  char *pcVar3;
  undefined1 *puVar4;
  undefined4 uVar5;
  int iVar6;
  uint uVar7;
  uint uVar8;
  undefined1 uVar11;
  undefined1 *puVar9;
  undefined2 uVar10;
  char *pcVar12;
  undefined1 *puVar13;
  char *pcVar14;
  undefined2 uVar15;
  int iVar16;
  undefined2 uVar17;
  undefined2 uVar18;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  bool bVar19;
  byte local_3e;
  char local_3d [19];
  int local_2a;
  undefined1 local_28 [4];
  uint local_24;
  undefined2 *local_22;
  undefined1 local_1e;
  undefined1 local_1d [19];
  undefined4 local_a;
  undefined4 *local_6;
  
  uVar15 = (undefined2)((ulong)param_1 >> 0x10);
  local_a = *(undefined4 *)((int)param_1 + 2);
  local_6 = (undefined4 *)*(undefined4 *)((int)param_1 + 0x1a);
  local_3e = 0x13;
  uVar5 = *(undefined4 *)((int)local_a + 0x6e);
  uVar8 = (uint)uVar5;
  iVar6 = DBXL_0036(&local_3e,unaff_SS,local_3d,unaff_SS,uVar8,(int)((ulong)uVar5 >> 0x10));
  bVar19 = iVar6 == -1;
  if (iVar6 < 0) {
    *(undefined2 *)0x86 = 9;
    puVar13 = (undefined1 *)0x22;
    puVar9 = (undefined1 *)0x6da;
    for (iVar6 = 9; iVar6 != 0; iVar6 = iVar6 + -1) {
      puVar4 = puVar13;
      puVar13 = puVar13 + 1;
      puVar1 = puVar9;
      puVar9 = puVar9 + 1;
      *puVar4 = *puVar1;
    }
  }
  else {
    pcVar12 = local_3d;
    uVar8 = (uint)local_3e;
    do {
      uVar7 = uVar8;
      uVar8 = uVar7;
      if (uVar7 == 0) goto LAB_0047_0e41;
      do {
        if (uVar8 == 0) break;
        uVar8 = uVar8 - 1;
        pcVar2 = pcVar12;
        pcVar12 = pcVar12 + 1;
        bVar19 = *pcVar2 == '.';
      } while (!bVar19);
    } while (!bVar19);
    uVar7 = uVar7 - uVar8;
LAB_0047_0e41:
    local_24 = uVar7 - 1;
    if (uVar7 - 1 == 0xffff) {
      local_24 = (uint)local_3e;
    }
    if (0xe < local_24) {
      local_24 = 0xe;
    }
    pcVar14 = (char *)0x22;
    pcVar12 = local_3d;
    for (uVar8 = local_24; uVar8 != 0; uVar8 = uVar8 - 1) {
      pcVar3 = pcVar14;
      pcVar14 = pcVar14 + 1;
      pcVar2 = pcVar12;
      pcVar12 = pcVar12 + 1;
      *pcVar3 = *pcVar2;
    }
    puVar9 = (undefined1 *)(local_24 + 0x22);
    puVar13 = (undefined1 *)0x6d5;
    for (iVar6 = 5; iVar6 != 0; iVar6 = iVar6 + -1) {
      puVar4 = puVar9;
      puVar9 = puVar9 + 1;
      puVar1 = puVar13;
      puVar13 = puVar13 + 1;
      *puVar4 = *puVar1;
    }
    *(int *)0x86 = local_24 + 5;
    uVar8 = local_24;
  }
  uVar11 = (undefined1)(uVar8 >> 8);
  iVar16 = (int)((ulong)*(undefined4 *)0xa3 >> 0x10);
  iVar6 = (int)*(undefined4 *)0xa3;
  if (iVar16 != 0 || iVar6 != 0) {
    local_2a = GIOL_006c(iVar6,iVar16);
    *(undefined2 *)0xa3 = 0;
    *(undefined2 *)0xa5 = 0;
    local_22 = (undefined2 *)*(undefined4 *)0xa8;
    local_2a = CMDL_007e(0x88,unaff_DS,*local_22,(int)(undefined2 *)local_22 + 1,
                         (int)((ulong)local_22 >> 0x10),CONCAT11(uVar11,1));
    if (-1 < local_2a) {
      CMDL_015f(local_1d,unaff_SS);
      local_1e = 0xf;
      uVar17 = (undefined2)((ulong)*local_6 >> 0x10);
      uVar15 = (undefined2)*local_6;
      uVar18 = (undefined2)((ulong)*(undefined4 *)0x88 >> 0x10);
      uVar10 = (undefined2)*(undefined4 *)0x88;
      FUN_0047_004b(uVar10,uVar18);
      local_2a = FILEL_00ea(&local_1e,unaff_SS,uVar10,uVar18,uVar15,uVar17);
      uVar15 = (undefined2)((ulong)*(undefined4 *)0x88 >> 0x10);
      puVar9 = (undefined1 *)(undefined1 *)*(undefined4 *)0x88;
      FUN_0047_004b(puVar9,uVar15);
      FUN_0047_0060(puVar9,uVar15);
      puVar13 = (undefined1 *)0x2;
      for (iVar6 = 0x14; iVar6 != 0; iVar6 = iVar6 + -1) {
        puVar4 = puVar13;
        puVar13 = puVar13 + 1;
        puVar1 = puVar9;
        puVar9 = puVar9 + 1;
        *puVar4 = *puVar1;
      }
      uVar15 = (undefined2)((ulong)*(undefined4 *)0x88 >> 0x10);
      puVar13 = (undefined1 *)(undefined1 *)*(undefined4 *)0x88;
      FUN_0047_004b(puVar13,uVar15);
      FUN_0047_0060(puVar13,uVar15);
      puVar9 = &local_1e;
      for (iVar6 = 0x14; iVar6 != 0; iVar6 = iVar6 + -1) {
        puVar4 = puVar13;
        puVar13 = puVar13 + 1;
        puVar1 = puVar9;
        puVar9 = puVar9 + 1;
        *puVar4 = *puVar1;
      }
    }
  }
  local_2a = CMDL_007e(local_28,unaff_SS,*(undefined2 *)0x86,0x22,unaff_DS,2);
  if (-1 < local_2a) {
    uVar17 = (undefined2)((ulong)*local_6 >> 0x10);
    uVar15 = (undefined2)*local_6;
    uVar18 = local_28._2_2_;
    uVar10 = local_28._0_2_;
    FUN_0047_004b(uVar10,uVar18);
    local_2a = FILEL_00d8(uVar10,uVar18,uVar15,uVar17);
  }
  if (local_28._2_2_ != 0 || local_28._0_2_ != 0) {
    SYSL_0090(local_28._0_2_,local_28._2_2_);
  }
  return;
}


// ---- FUN_0047_0fa8 @ 0047:0fa8

int FUN_0047_0fa8(undefined2 param_1,undefined2 param_2,undefined4 param_3)

{
  uint uVar1;
  undefined2 uVar2;
  undefined2 unaff_DS;
  undefined2 local_6;
  
  local_6 = FUN_0047_0119(0x1e,unaff_DS,*(undefined2 *)0x86,0x22,unaff_DS);
  uVar2 = (undefined2)((ulong)param_3 >> 0x10);
  if (-1 < local_6) {
    uVar1 = DEMENW_09_NOV_83_05a7(0x22,unaff_DS,*(undefined2 *)0x86,(int)param_3,uVar2);
    local_6 = DEMENW_09_NOV_83_0542
                        (uVar1 & 0xff00,(int)*(undefined4 *)0x1e,
                         (int)((ulong)*(undefined4 *)0x1e >> 0x10),(int)param_3,uVar2);
  }
  return local_6;
}


// ---- FUN_0047_1001 @ 0047:1001

int FUN_0047_1001(undefined4 param_1)

{
  undefined4 uVar1;
  uint uVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined4 local_16;
  undefined4 local_12;
  undefined2 local_e;
  undefined2 local_c;
  undefined4 *local_a;
  undefined4 local_6;
  
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  local_6 = *(undefined4 *)(iVar4 + 2);
  uVar6 = (undefined2)((ulong)local_6 >> 0x10);
  local_a = (undefined4 *)*(undefined4 *)(iVar4 + 0x1a);
  uVar1 = *(undefined4 *)(iVar4 + 0x24);
  local_c = (undefined2)((ulong)uVar1 >> 0x10);
  local_e = (undefined2)uVar1;
  local_16 = 0;
  local_12 = 0;
  uVar2 = DEFI22_08_MAY_84_0267
                    (CONCAT11((char)((uint)&local_16 >> 8),0xff),&local_16,unaff_SS,&local_12,
                     unaff_SS,0,0,
                     CONCAT11((char)((ulong)uVar1 >> 8),*(undefined1 *)((int)local_6 + 0x28)),
                     (int)local_6 + 0x20,uVar6,iVar4,uVar5);
  if (uVar2 < 0x8000) {
    if (*(char *)0x8d == -1) {
      DEDR01_06_JAN_84_0002
                (0,(int)*(undefined4 *)0x16,(int)((ulong)*(undefined4 *)0x16 >> 0x10),iVar4,uVar5);
    }
    *(undefined2 *)0x1a = (int)local_16;
    *(undefined2 *)0x1c = (int)((ulong)local_16 >> 0x10);
    uVar6 = (undefined2)((ulong)local_12 >> 0x10);
    *(undefined2 *)0x16 = (int)local_12;
    *(undefined2 *)0x18 = uVar6;
    DEDR01_06_JAN_84_0002(0x4000,(int)local_12,uVar6,iVar4,uVar5);
    *(undefined1 *)0x8d = 0xff;
    iVar3 = FUN_0047_1231(iVar4,uVar5);
    if (-1 < iVar3) {
      iVar3 = FUN_0047_0fa8((int)*local_a,(int)((ulong)*local_a >> 0x10),iVar4,uVar5);
    }
  }
  else {
    iVar3 = -0x125;
  }
  return iVar3;
}


// ---- FUN_0047_10eb @ 0047:10eb

undefined2 FUN_0047_10eb(undefined4 param_1)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined4 uVar3;
  int iVar4;
  undefined2 uVar5;
  undefined1 *puVar6;
  undefined1 *puVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined1 local_16 [4];
  undefined4 local_12;
  undefined4 local_e;
  int local_a;
  undefined2 uStack_8;
  undefined4 *local_6;
  
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  uStack_8 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0x24) >> 0x10);
  local_a = (int)*(undefined4 *)(iVar4 + 0x24);
  local_6 = (undefined4 *)*(undefined4 *)(iVar4 + 0x1a);
  local_e._2_2_ = (undefined2)((ulong)*(undefined4 *)(iVar4 + 2) >> 0x10);
  local_e._0_2_ = (int)*(undefined4 *)(iVar4 + 2);
  if (*(int *)(local_a + 2) == 0) {
    local_e = *(undefined4 *)(iVar4 + 2);
    uVar3 = *(undefined4 *)((int)local_e + 0x6a);
    OFORMT_017f(0x34,0x6e3,unaff_DS,(int)uVar3,(int)((ulong)uVar3 >> 0x10));
  }
  else {
    if (100 < *(uint *)(local_a + 2)) {
      *(undefined2 *)(local_a + 2) = 100;
    }
    local_12 = 0;
    CMDL_007e(&local_12,unaff_SS,*(undefined2 *)(local_a + 2),local_a + *(int *)(local_a + 6) + 8,
              uStack_8,2);
    iVar4 = FUN_0047_0080(local_16,unaff_SS,*(undefined2 *)(local_a + 2),
                          local_a + *(int *)(local_a + 6) + 8,uStack_8,(int)*local_6,
                          (int)((ulong)*local_6 >> 0x10));
    if (iVar4 < 0) {
      OFORMT_017f(0x2c,0x717,unaff_DS,(int)*(undefined4 *)((int)local_e + 0x6a),
                  (int)((ulong)*(undefined4 *)((int)local_e + 0x6a) >> 0x10));
    }
    else {
      GIOL_006c(local_16._0_2_,local_16._2_2_);
      uVar9 = (undefined2)((ulong)*local_6 >> 0x10);
      uVar8 = (undefined2)*local_6;
      uVar10 = (undefined2)((ulong)local_12 >> 0x10);
      uVar5 = (undefined2)local_12;
      FUN_0047_004b(uVar5,uVar10);
      FILEL_00d8(uVar5,uVar10,uVar8,uVar9);
      iVar4 = *(int *)(local_a + 2);
      *(int *)0x86 = iVar4;
      puVar6 = (undefined1 *)(local_a + *(int *)(local_a + 6) + 8);
      puVar7 = (undefined1 *)0x22;
      for (; iVar4 != 0; iVar4 = iVar4 + -1) {
        puVar2 = puVar7;
        puVar7 = puVar7 + 1;
        puVar1 = puVar6;
        puVar6 = puVar6 + 1;
        *puVar2 = *puVar1;
      }
    }
    iVar4 = (int)((ulong)local_12 >> 0x10);
    if (iVar4 != 0 || (int)local_12 != 0) {
      SYSL_0090((int)local_12,iVar4);
    }
  }
  return 2;
}


// ---- FUN_0047_1231 @ 0047:1231

uint FUN_0047_1231(undefined4 param_1)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  byte bVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  undefined1 *puVar7;
  undefined1 *puVar8;
  undefined2 uVar9;
  int iVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined1 uVar13;
  undefined1 local_98 [100];
  uint local_34;
  int local_32;
  undefined2 local_30;
  undefined1 local_2e [2];
  undefined2 local_2c;
  undefined1 local_2a;
  undefined1 local_29 [19];
  undefined4 local_16;
  undefined1 *local_12;
  undefined1 local_e [4];
  undefined4 *local_a;
  undefined4 local_6;
  
  uVar9 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  local_a = (undefined4 *)*(undefined4 *)(iVar5 + 0x1a);
  local_6 = *(undefined4 *)0x16;
  local_34 = 2;
  iVar10 = (int)((ulong)*(undefined4 *)0x1e >> 0x10);
  iVar4 = (int)*(undefined4 *)0x1e;
  uVar13 = 0;
  if (iVar10 != 0 || iVar4 != 0) {
    local_32 = GIOL_006c(iVar4,iVar10);
  }
  *(undefined2 *)0x1e = 0;
  *(undefined2 *)0x20 = 0;
  local_12 = (undefined1 *)0x0;
  if ((((CONCAT11(uVar13,*(undefined1 *)0x8c) >> 1 | CONCAT11(uVar13,*(undefined1 *)0x8c) << 8) &
       0x100) != 0) &&
     (local_32 = CMDL_007e(&local_12,unaff_SS,*(undefined2 *)0x86,0x22,unaff_DS,1), -1 < local_32))
  {
    CMDL_015f(local_29,unaff_SS);
    local_2a = 0xf;
    uVar11 = (undefined2)((ulong)*local_a >> 0x10);
    uVar6 = (undefined2)*local_a;
    uVar12 = (undefined2)((ulong)local_12 >> 0x10);
    puVar7 = (undefined1 *)local_12;
    FUN_0047_004b(puVar7,uVar12);
    local_32 = FILEL_00ea(&local_2a,unaff_SS,puVar7,uVar12,uVar6,uVar11);
    uVar6 = (undefined2)((ulong)local_12 >> 0x10);
    puVar8 = (undefined1 *)local_12;
    FUN_0047_004b(puVar8,uVar6);
    FUN_0047_0060(puVar8,uVar6);
    puVar7 = &local_2a;
    for (iVar4 = 0x14; iVar4 != 0; iVar4 = iVar4 + -1) {
      puVar2 = puVar8;
      puVar8 = puVar8 + 1;
      puVar1 = puVar7;
      puVar7 = puVar7 + 1;
      *puVar2 = *puVar1;
    }
  }
  local_34 = FUN_0047_0080(local_e,unaff_SS,*(undefined2 *)0x86,0x22,unaff_DS,(int)*local_a,
                           (int)((ulong)*local_a >> 0x10));
  if (local_34 < 0x8000) {
    uVar11 = (undefined2)((ulong)local_6 >> 0x10);
    iVar4 = (int)local_6;
    uVar6 = local_e._0_2_;
    uVar12 = local_e._2_2_;
    if ((*(char *)(iVar4 + 5) == '\x02') || (*(char *)(iVar4 + 5) == '\x05')) {
      uVar13 = 0;
      local_34 = FUN_0047_0c1b(iVar4,uVar11,uVar6,uVar12,iVar5,uVar9);
    }
    else {
      uVar13 = 0;
      if (*(char *)(iVar4 + 5) == '\x01') {
        local_34 = FUN_0047_0ad5(iVar4,uVar11,uVar6,uVar12,iVar5,uVar9);
      }
      else if ((*(char *)(iVar4 + 5) == '\x03') || (uVar13 = 0, *(char *)(iVar4 + 5) == '\x04')) {
        uVar13 = 0;
        local_34 = FUN_0047_0675(iVar4,uVar11,uVar6,uVar12,iVar5,uVar9);
      }
      else {
        DEDR01_06_JAN_84_0002
                  (0,(int)*(undefined4 *)0x16,(int)((ulong)*(undefined4 *)0x16 >> 0x10),iVar5,uVar9)
        ;
        *(undefined1 *)0x8d = 0;
        local_34 = 0xfedb;
      }
    }
    if (((CONCAT11(uVar13,*(undefined1 *)0x8c) >> 1 | CONCAT11(uVar13,*(undefined1 *)0x8c) << 8) &
        0x100) != 0) {
      local_16 = 0;
      if (-1 < local_32) {
        local_32 = GIOL_0063(&local_16,unaff_SS,(undefined1 *)local_12,
                             (int)((ulong)local_12 >> 0x10));
      }
      if (local_32 < 0) goto LAB_0047_13ea;
      while( true ) {
        local_32 = GIOL_0024(local_98,unaff_SS,&local_2c,unaff_SS,100,(int)local_16,
                             (int)((ulong)local_16 >> 0x10));
LAB_0047_13ea:
        if ((local_32 < 0) || (local_32 == 0x101)) break;
        local_30 = GIOL_002d(local_98,unaff_SS,local_2e,unaff_SS,local_2c,local_e._0_2_,
                             local_e._2_2_);
      }
      iVar4 = (int)((ulong)local_16 >> 0x10);
      if (iVar4 != 0 || (int)local_16 != 0) {
        local_32 = GIOL_006c((int)local_16,iVar4);
      }
      iVar4 = (int)((ulong)local_12 >> 0x10);
      puVar7 = (undefined1 *)local_12;
      if (iVar4 != 0 || puVar7 != (undefined1 *)0x0) {
        uVar6 = (undefined2)((ulong)*local_a >> 0x10);
        uVar9 = (undefined2)*local_a;
        FUN_0047_004b(puVar7,iVar4);
        local_32 = FILEL_00d8(puVar7,iVar4,uVar9,uVar6);
        local_30 = SYSL_0090((undefined1 *)local_12,(int)((ulong)local_12 >> 0x10));
      }
    }
    bVar3 = 0xff;
    if (0x7fff < local_34) {
      bVar3 = 0;
    }
    *(byte *)0x8c = *(byte *)0x8c | bVar3;
    if (local_e._2_2_ != 0 || local_e._0_2_ != 0) {
      GIOL_006c(local_e._0_2_,local_e._2_2_);
    }
  }
  return local_34;
}


// ---- FUN_0047_1480 @ 0047:1480

void FUN_0047_1480(undefined4 param_1)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  int iVar3;
  uint uVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined1 *puVar8;
  undefined1 *puVar9;
  undefined2 uVar10;
  int iVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined1 local_a [4];
  undefined4 *local_6;
  
  uVar10 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  local_6 = (undefined4 *)*(undefined4 *)(iVar5 + 0x1a);
  iVar11 = (int)((ulong)*(undefined4 *)0x1e >> 0x10);
  iVar3 = (int)*(undefined4 *)0x1e;
  if (iVar11 != 0 || iVar3 != 0) {
    GIOL_006c(iVar3,iVar11);
  }
  *(undefined2 *)0x1e = 0;
  *(undefined2 *)0x20 = 0;
  iVar3 = CMDL_006c(local_a,unaff_SS,*(undefined2 *)0x86,0x22,unaff_DS);
  if (-1 < iVar3) {
    FILEL_00d8(local_a._0_2_,local_a._2_2_,(int)*local_6,(int)((ulong)*local_6 >> 0x10));
  }
  if (local_a._2_2_ != 0 || local_a._0_2_ != 0) {
    SYSL_0090(local_a._0_2_,local_a._2_2_);
  }
  if (*(char *)0x8d == -1) {
    DEDR01_06_JAN_84_0002
              (0,(int)*(undefined4 *)0x16,(int)((ulong)*(undefined4 *)0x16 >> 0x10),iVar5,uVar10);
  }
  if ((int)((ulong)*(undefined4 *)0x88 >> 0x10) != 0 || (int)*(undefined4 *)0x88 != 0) {
    uVar12 = (undefined2)((ulong)*local_6 >> 0x10);
    uVar6 = (undefined2)*local_6;
    uVar13 = (undefined2)((ulong)*(undefined4 *)0x88 >> 0x10);
    uVar7 = (undefined2)*(undefined4 *)0x88;
    FUN_0047_004b(uVar7,uVar13);
    FILEL_00ea(2,unaff_DS,uVar7,uVar13,uVar6,uVar12);
    uVar6 = (undefined2)((ulong)*(undefined4 *)0x88 >> 0x10);
    puVar8 = (undefined1 *)(undefined1 *)*(undefined4 *)0x88;
    FUN_0047_004b(puVar8,uVar6);
    FUN_0047_0060(puVar8,uVar6);
    puVar9 = (undefined1 *)0x2;
    for (iVar3 = 0x14; iVar3 != 0; iVar3 = iVar3 + -1) {
      puVar2 = puVar8;
      puVar8 = puVar8 + 1;
      puVar1 = puVar9;
      puVar9 = puVar9 + 1;
      *puVar2 = *puVar1;
    }
    uVar4 = GIOL_0063(0xa3,unaff_DS,(int)*(undefined4 *)0x88,
                      (int)((ulong)*(undefined4 *)0x88 >> 0x10));
    if (0x7fff < uVar4) {
      DEMENW_09_NOV_83_043c(0xa2,unaff_DS,iVar5,uVar10);
      puVar9 = (undefined1 *)0xa2;
      for (iVar3 = 0xb; iVar3 != 0; iVar3 = iVar3 + -1) {
        puVar1 = puVar9;
        puVar9 = puVar9 + 1;
        *puVar1 = 0;
      }
    }
    SYSL_0090((int)*(undefined4 *)0x88,(int)((ulong)*(undefined4 *)0x88 >> 0x10));
  }
  DEMENW_09_NOV_83_0341(0xa2,unaff_DS,iVar5,uVar10);
  return;
}


// ---- FUN_0047_15b1 @ 0047:15b1

undefined2 FUN_0047_15b1(undefined4 param_1)

{
  undefined1 *puVar1;
  undefined4 *puVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  undefined1 *puVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 unaff_DS;
  undefined1 uVar11;
  
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  puVar2 = (undefined4 *)*(undefined4 *)(iVar5 + 0x1a);
  uVar11 = 0;
  if (*(char *)0x8d == -1) {
    DEDR01_06_JAN_84_0002
              (0,(int)*(undefined4 *)0x16,(int)((ulong)*(undefined4 *)0x16 >> 0x10),iVar5,uVar8);
  }
  DEMENW_09_NOV_83_043c(0xa2,unaff_DS,iVar5,uVar8);
  if (((CONCAT11(uVar11,*(undefined1 *)0x8c) >> 1 | CONCAT11(uVar11,*(undefined1 *)0x8c) << 8) &
      0x100) == 0) {
    puVar7 = (undefined1 *)0xa2;
    for (iVar4 = 0xb; iVar4 != 0; iVar4 = iVar4 + -1) {
      puVar1 = puVar7;
      puVar7 = puVar7 + 1;
      *puVar1 = 0;
    }
    DEMENW_09_NOV_83_0341(0xa2,unaff_DS,iVar5,uVar8);
  }
  else {
    DEMENW_09_NOV_83_05ff(iVar5,uVar8);
  }
  if ((int)((ulong)*(undefined4 *)0x88 >> 0x10) != 0 || (int)*(undefined4 *)0x88 != 0) {
    uVar3 = *puVar2;
    uVar9 = (undefined2)((ulong)uVar3 >> 0x10);
    uVar8 = (undefined2)uVar3;
    uVar10 = (undefined2)((ulong)*(undefined4 *)0x88 >> 0x10);
    uVar6 = (undefined2)*(undefined4 *)0x88;
    FUN_0047_004b(uVar6,uVar10);
    FILEL_00ea(2,unaff_DS,uVar6,uVar10,uVar8,uVar9);
    uVar3 = *puVar2;
    uVar9 = (undefined2)((ulong)uVar3 >> 0x10);
    uVar8 = (undefined2)uVar3;
    uVar10 = (undefined2)((ulong)*(undefined4 *)0x88 >> 0x10);
    uVar6 = (undefined2)*(undefined4 *)0x88;
    FUN_0047_004b(uVar6,uVar10);
    FILEL_00d8(uVar6,uVar10,uVar8,uVar9);
    SYSL_0090((int)*(undefined4 *)0x88,(int)((ulong)*(undefined4 *)0x88 >> 0x10));
  }
  return 2;
}


// ---- DEINFO_14_DEC_84_167f @ 0047:167f

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

uint __stdcall16far DEINFO_14_DEC_84_167f(undefined4 param_1)

{
  undefined1 *puVar1;
  undefined2 uVar2;
  undefined1 uVar3;
  int iVar4;
  int iVar5;
  undefined1 *puVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  byte local_b;
  uint local_a;
  undefined2 local_8;
  undefined2 local_6;
  
  uVar2 = _UNK_0047_0000;
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  local_6 = (undefined2)((ulong)*(undefined4 *)(iVar5 + 0x1a) >> 0x10);
  local_8 = (undefined2)*(undefined4 *)(iVar5 + 0x1a);
  puVar6 = (undefined1 *)0x16;
  for (iVar4 = 0x78; iVar4 != 0; iVar4 = iVar4 + -1) {
    puVar1 = puVar6;
    puVar6 = puVar6 + 1;
    *puVar1 = 0;
  }
  local_a = DECNFG_21_JUN_84_0239(&local_b,unaff_SS,0x742,0x74d,uVar2,iVar5,uVar7);
  if (0x7fff < local_a) {
    return local_a;
  }
  if (local_b < 2) {
    DEHK07_31_OCT_83_0002(0xfdc6,iVar5,uVar7);
  }
  else {
    puVar6 = (undefined1 *)0xa2;
    for (iVar4 = 0xb; iVar4 != 0; iVar4 = iVar4 + -1) {
      puVar1 = puVar6;
      puVar6 = puVar6 + 1;
      *puVar1 = 0;
    }
    local_a = DEMENW_09_NOV_83_00cd(0xff,0xa2,uVar2,iVar5,uVar7);
    if (local_a < 0x8000) {
      FUN_0047_0de7(iVar5,uVar7);
      do {
        uVar3 = DEINPT_08_MAY_84_0a1c(iVar5,uVar7);
                    /* WARNING: Switch is manually overridden */
        switch(uVar3) {
        default:
          local_a = 0xfef9;
          break;
        case 2:
          local_a = FUN_0047_1001(iVar5,uVar7);
          break;
        case 4:
          local_a = FUN_0047_10eb(iVar5,uVar7);
          break;
        case 6:
          local_a = FUN_0047_15b1(iVar5,uVar7);
          if (local_a == 2) {
            return 2;
          }
          break;
        case 7:
          FUN_0047_1480(iVar5,uVar7);
          return 2;
        }
        if ((int)local_a < 2) {
          DEHK07_31_OCT_83_0002(local_a,iVar5,uVar7);
        }
      } while( true );
    }
    DEHK07_31_OCT_83_0002(local_a,iVar5,uVar7);
    DEMENW_09_NOV_83_043c(0xa2,uVar2,iVar5,uVar7);
  }
  return 2;
}


