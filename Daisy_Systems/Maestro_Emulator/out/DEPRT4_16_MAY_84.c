// ---- DEPRT4_16_MAY_84_0002 @ 0077:0002

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far DEPRT4_16_MAY_84_0002(void)

{
  undefined2 uVar1;
  undefined2 unaff_SS;
  undefined4 in_stack_0000000a;
  
  uVar1 = _caseD_7c;
  OFORMT_017f(3,0x1c8,_caseD_7c,(int)in_stack_0000000a,(int)((ulong)in_stack_0000000a >> 0x10));
  *(undefined1 *)0x0 = 2;
  *(undefined1 *)0x5 = 4;
  *(int *)0x1 = (int)&stack0x0008;
  *(undefined2 *)0x3 = unaff_SS;
  *(int *)0x6 = (int)&stack0x0004;
  *(undefined2 *)0x8 = unaff_SS;
  OFORMT_0922(0,uVar1,2,0x3a,0x550,uVar1,(int)in_stack_0000000a,
              (int)((ulong)in_stack_0000000a >> 0x10));
  OFORMT_017f(0x6d,0x58a,uVar1,(int)in_stack_0000000a,(int)((ulong)in_stack_0000000a >> 0x10));
  OFORMT_017f(0x6d,0x5f7,uVar1,(int)in_stack_0000000a,(int)((ulong)in_stack_0000000a >> 0x10));
  OFORMT_017f(0x6d,0x664,uVar1,(int)in_stack_0000000a,(int)((ulong)in_stack_0000000a >> 0x10));
  return 2;
}


// ---- DEPRT4_16_MAY_84_00ac @ 0077:00ac

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far
DEPRT4_16_MAY_84_00ac
          (undefined2 *param_1,undefined4 param_2,undefined4 param_3,uint param_4,undefined4 param_5
          )

{
  undefined2 uVar1;
  undefined2 *puVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  undefined2 local_6;
  
  uVar1 = _caseD_7c;
  *(undefined1 *)0x0 = 2;
  uVar4 = (undefined2)((ulong)param_5 >> 0x10);
  if (param_4 < 2) {
    *(int *)0x1 = (int)param_2 + 3;
    *(undefined2 *)0x3 = (int)((ulong)param_2 >> 0x10);
    OFORMT_08ca(0,uVar1,1,5,0x6d1,uVar1,(int)param_5,uVar4);
  }
  else {
    OFORMT_015b(6,0x6d6,uVar1,(int)param_5,uVar4);
  }
  *(int *)0x1 = (int)&param_4;
  *(undefined2 *)0x3 = unaff_SS;
  OFORMT_08ca(0,uVar1,1,5,0x6d1,uVar1,(int)param_5,(int)((ulong)param_5 >> 0x10));
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  puVar2 = (undefined2 *)param_1;
  local_6 = UTARI2_0026((int)param_3,(int)((ulong)param_3 >> 0x10),puVar2,uVar4);
  *(undefined1 *)0x0 = 2;
  *(int *)0x1 = (int)&local_6;
  *(undefined2 *)0x3 = unaff_SS;
  OFORMT_08ca(0,uVar1,1,6,0x6dc,uVar1,(int)param_5,(int)((ulong)param_5 >> 0x10));
  DEPRT3_31_OCT_83_0002
            (0xe4,uVar1,5,0xeb4,uVar1,*param_1,7,(int)param_5,(int)((ulong)param_5 >> 0x10));
  *(undefined1 *)0x0 = 2;
  *(int *)0x1 = (int)puVar2 + 1;
  *(undefined2 *)0x3 = uVar4;
  OFORMT_08ca(0,uVar1,1,6,0x6e2,uVar1,(int)param_5,(int)((ulong)param_5 >> 0x10));
  DEPRT3_31_OCT_83_0002
            (0x120,uVar1,0xb,0xeb7,uVar1,*(undefined2 *)((int)puVar2 + 3),10,(int)param_5,
             (int)((ulong)param_5 >> 0x10));
  uVar3 = (undefined2)((ulong)param_5 >> 0x10);
  if (*(char *)((int)puVar2 + 3) == '\n' || *(char *)((int)puVar2 + 3) == '\t') {
    *(undefined1 *)0x0 = 2;
    *(undefined1 *)0x5 = 2;
    *(undefined1 *)0xa = 2;
    *(int *)0x1 = (int)(puVar2 + 2);
    *(undefined2 *)0x3 = uVar4;
    *(int *)0x6 = (int)(puVar2 + 3);
    *(undefined2 *)0x8 = uVar4;
    *(int *)0xb = (int)(puVar2 + 4);
    *(undefined2 *)0xd = uVar4;
    OFORMT_015b(0x2b,0x715,uVar1,(int)param_5,uVar3);
    uVar5 = (undefined2)((ulong)param_5 >> 0x10);
    uVar3 = (undefined2)param_5;
    uVar4 = 0x706;
  }
  else {
    *(undefined1 *)0x0 = 1;
    *(undefined1 *)0x5 = 2;
    *(undefined1 *)0xa = 2;
    *(int *)0x1 = (int)(puVar2 + 2);
    *(undefined2 *)0x3 = uVar4;
    *(int *)0x6 = (int)puVar2 + 5;
    *(undefined2 *)0x8 = uVar4;
    *(int *)0xb = (int)puVar2 + 7;
    *(undefined2 *)0xd = uVar4;
    OFORMT_08ca(0,uVar1,3,0xf,0x6e8,uVar1,(int)param_5,uVar3);
    DEPRT3_31_OCT_83_0002
              (0x110,uVar1,4,0xec1,uVar1,*(undefined2 *)((int)puVar2 + 9),7,(int)param_5,
               (int)((ulong)param_5 >> 0x10));
    *(undefined1 *)0x0 = 2;
    *(undefined1 *)0x5 = 2;
    *(undefined1 *)0xa = 2;
    *(int *)0x1 = (int)(puVar2 + 5);
    *(undefined2 *)0x3 = uVar4;
    *(int *)0x6 = (int)(puVar2 + 6);
    *(undefined2 *)0x8 = uVar4;
    *(int *)0xb = (int)(puVar2 + 7);
    *(undefined2 *)0xd = uVar4;
    uVar5 = (undefined2)((ulong)param_5 >> 0x10);
    uVar3 = (undefined2)param_5;
    uVar4 = 0x6f7;
  }
  OFORMT_0922(0,uVar1,3,0xf,uVar4,uVar1,uVar3,uVar5);
  return 2;
}


// ---- DEPRT4_16_MAY_84_031d @ 0077:031d

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far
DEPRT4_16_MAY_84_031d(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  byte bVar1;
  undefined2 uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  undefined2 uVar5;
  undefined2 uVar6;
  int local_c;
  undefined2 local_a;
  uint local_8;
  uint local_6;
  
  uVar2 = _caseD_7c;
  *(undefined1 *)0x0 = 4;
  *(undefined1 *)0x5 = 10;
  *(undefined1 *)0xa = 2;
  *(int *)0x1 = (int)&param_2;
  *(undefined2 *)0x3 = unaff_SS;
  *(undefined2 *)0x6 = (int)param_1;
  *(undefined2 *)0x8 = (int)((ulong)param_1 >> 0x10);
  *(int *)0xb = (int)param_2 + 1;
  *(undefined2 *)0xd = (int)((ulong)param_2 >> 0x10);
  OFORMT_08ca(0,uVar2,3,0x2b,0x740,uVar2,(int)param_3,(int)((ulong)param_3 >> 0x10));
  DEPRT3_31_OCT_83_0002
            (0x178,uVar2,5,0xec5,uVar2,*(undefined2 *)((int)param_2 + 3),9,(int)param_3,
             (int)((ulong)param_3 >> 0x10));
  *(undefined1 *)0x0 = 2;
  *(undefined1 *)0x5 = 2;
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  *(int *)0x1 = (int)param_2 + 4;
  *(undefined2 *)0x3 = uVar4;
  *(int *)0x6 = (int)param_2 + 6;
  *(undefined2 *)0x8 = uVar4;
  OFORMT_0922(0,uVar2,2,0x23,0x76b,uVar2,(int)param_3,(int)((ulong)param_3 >> 0x10));
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  iVar3 = (int)param_2;
  if ((*(char *)(iVar3 + 3) == '\x01') || (*(char *)(iVar3 + 3) == '\x02')) {
    local_6 = *(int *)(iVar3 + 4) * *(int *)(iVar3 + 6);
    if (0x50 < local_6) {
      local_6 = 0x50;
    }
    local_8 = 0;
    do {
      if (local_6 - 1 < local_8) break;
      bVar1 = *(byte *)(iVar3 + local_8 * 2 + 8);
      *(byte *)(local_8 + 0x28) = bVar1;
      if ((bVar1 < 0x20) || (0x7e < bVar1)) {
        *(undefined1 *)(local_8 + 0x28) = 0x7e;
      }
      local_8 = local_8 + 1;
    } while (local_8 != 0);
    *(undefined1 *)0x0 = 4;
    *(undefined1 *)0x5 = (undefined1)local_6;
    local_c = iVar3 + 8;
    *(int *)0x1 = (int)&local_c;
    *(undefined2 *)0x3 = unaff_SS;
    *(undefined2 *)0x6 = 0x28;
    *(undefined2 *)0x8 = uVar2;
    uVar6 = 0x78e;
    uVar5 = 0x17;
    local_a = uVar4;
  }
  else {
    *(undefined1 *)0x0 = 4;
    *(undefined1 *)0x5 = 2;
    *(undefined2 *)0x1 = 6;
    *(undefined2 *)0x3 = uVar2;
    *(int *)0x6 = iVar3 + 8;
    *(undefined2 *)0x8 = uVar4;
    uVar6 = 0x7a5;
    uVar5 = 0x41;
  }
  OFORMT_0922(0,uVar2,2,uVar5,uVar6,uVar2,(int)param_3,(int)((ulong)param_3 >> 0x10));
  return 2;
}


// ---- FUN_0077_04c8 @ 0077:04c8

undefined2
FUN_0077_04c8(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  char cVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 unaff_DS;
  
  uVar3 = (undefined2)((ulong)param_4 >> 0x10);
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  DEPRT4_16_MAY_84_031d((int)param_1,(int)((ulong)param_1 >> 0x10),iVar2,uVar4,(int)param_4,uVar3);
  if ((param_3._2_2_ != 0 || (int)param_3 != 0) &&
     (((cVar1 = *(char *)((int)param_3 + 3), cVar1 == '\x02' || (cVar1 == '\a')) ||
      (cVar1 == '\x03')))) {
    *(undefined1 *)0x0 = 4;
    *(undefined1 *)0x5 = 2;
    *(undefined2 *)0x1 = 6;
    *(undefined2 *)0x3 = unaff_DS;
    *(int *)0x6 = iVar2 + *(int *)(iVar2 + 4) * *(int *)(iVar2 + 6) * 2 + 8;
    *(undefined2 *)0x8 = uVar4;
    OFORMT_0922(0,unaff_DS,2,0x38,0x7e6,unaff_DS,(int)param_4,uVar3);
  }
  return 2;
}


// ---- FUN_0077_0554 @ 0077:0554

undefined2
FUN_0077_0554(undefined4 param_1,undefined2 *param_2,undefined2 param_3,undefined2 param_4,
             undefined4 param_5)

{
  int iVar1;
  undefined2 *puVar2;
  undefined2 *puVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined4 local_6;
  
  *(undefined1 *)0x0 = 4;
  *(undefined1 *)0x5 = 10;
  *(undefined1 *)0xa = 2;
  *(int *)0x1 = (int)&param_2;
  *(undefined2 *)0x3 = unaff_SS;
  *(undefined2 *)0x6 = (int)param_1;
  *(undefined2 *)0x8 = (int)((ulong)param_1 >> 0x10);
  *(int *)0xb = (int)(undefined2 *)param_2 + 1;
  *(undefined2 *)0xd = (int)((ulong)param_2 >> 0x10);
  OFORMT_08ca(0,unaff_DS,3,0x2a,0x81e,unaff_DS,(int)param_5,(int)((ulong)param_5 >> 0x10));
  DEPRT3_31_OCT_83_0002
            (0x18c,unaff_DS,3,0xecb,unaff_DS,*(undefined2 *)((int)(undefined2 *)param_2 + 3),6,
             (int)param_5,(int)((ulong)param_5 >> 0x10));
  OFORMT_017f(1,0x848,unaff_DS,(int)param_5,(int)((ulong)param_5 >> 0x10));
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  puVar2 = (undefined2 *)param_2;
  UTARI2_0002(4,puVar2,uVar4);
  local_6 = (undefined2 *)CONCAT22(uVar4,puVar2);
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  puVar2 = (undefined2 *)param_2;
  UTARI2_0002(*(int *)((int)puVar2 + 1) + -1,puVar2,uVar4);
  while (((undefined2 *)local_6 < puVar2 && (iVar1 = EXECL_0024(), iVar1 != 2))) {
    *(undefined1 *)0x0 = 4;
    *(int *)0x1 = (int)&local_6;
    *(undefined2 *)0x3 = unaff_SS;
    OFORMT_08ca(0,unaff_DS,1,0x32,0x849,unaff_DS,(int)param_5,(int)((ulong)param_5 >> 0x10));
    DEPRT3_31_OCT_83_0002
              (0x198,unaff_DS,5,0xecf,unaff_DS,*local_6,5,(int)param_5,(int)((ulong)param_5 >> 0x10)
              );
    *(undefined1 *)0x0 = 2;
    *(undefined1 *)0x5 = 1;
    uVar4 = (undefined2)((ulong)local_6 >> 0x10);
    *(int *)0x1 = (int)(undefined2 *)local_6 + 1;
    *(undefined2 *)0x3 = uVar4;
    *(int *)0x6 = (int)(undefined2 *)local_6 + 3;
    *(undefined2 *)0x8 = uVar4;
    OFORMT_0922(0,unaff_DS,2,0x27,0x87b,unaff_DS,(int)param_5,(int)((ulong)param_5 >> 0x10));
    uVar4 = (undefined2)((ulong)local_6 >> 0x10);
    puVar3 = (undefined2 *)local_6;
    UTARI2_0002(4,puVar3,uVar4);
    local_6 = (undefined2 *)CONCAT22(uVar4,puVar3);
  }
  return 2;
}


// ---- FUN_0077_06e1 @ 0077:06e1

undefined2
FUN_0077_06e1(undefined4 param_1,undefined4 param_2,undefined2 param_3,undefined2 param_4,
             undefined4 param_5)

{
  undefined1 extraout_AH;
  undefined2 uVar1;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  
  *(undefined1 *)0x0 = 4;
  *(undefined1 *)0x5 = 10;
  *(undefined1 *)0xa = 2;
  *(int *)0x1 = (int)&param_2;
  *(undefined2 *)0x3 = unaff_SS;
  *(undefined2 *)0x6 = (int)param_1;
  *(undefined2 *)0x8 = (int)((ulong)param_1 >> 0x10);
  *(int *)0xb = (int)param_2 + 1;
  *(undefined2 *)0xd = (int)((ulong)param_2 >> 0x10);
  OFORMT_08ca(0,unaff_DS,3,0x2a,0x8a2,unaff_DS,(int)param_5,(int)((ulong)param_5 >> 0x10));
  DEPRT3_31_OCT_83_0002
            (0x18c,unaff_DS,3,0xed5,unaff_DS,
             CONCAT11(extraout_AH,*(undefined1 *)((int)param_2 + 7)) & 0xffef,6,(int)param_5,
             (int)((ulong)param_5 >> 0x10));
  *(undefined1 *)0x0 = 2;
  *(undefined1 *)0x5 = 2;
  uVar1 = (undefined2)((ulong)param_2 >> 0x10);
  *(int *)0x1 = (int)param_2 + 3;
  *(undefined2 *)0x3 = uVar1;
  *(int *)0x6 = (int)param_2 + 5;
  *(undefined2 *)0x8 = uVar1;
  OFORMT_0922(0,unaff_DS,2,0x21,0x8cc,unaff_DS,(int)param_5,(int)((ulong)param_5 >> 0x10));
  return 2;
}


// ---- DEPRT4_16_MAY_84_07ac @ 0077:07ac

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far DEPRT4_16_MAY_84_07ac(undefined4 param_1,undefined4 param_2)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  
  uVar1 = _caseD_7c;
  *(undefined1 *)0x0 = 4;
  *(undefined1 *)0x5 = 2;
  *(undefined1 *)0xa = 2;
  *(int *)0x1 = (int)&param_1;
  *(undefined2 *)0x3 = unaff_SS;
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  *(int *)0x6 = (int)param_1;
  *(undefined2 *)0x8 = uVar3;
  *(int *)0xb = (int)param_1 + 2;
  *(undefined2 *)0xd = uVar3;
  OFORMT_0922(0,uVar1,3,0x45,0x8ed,uVar1,(int)param_2,(int)((ulong)param_2 >> 0x10));
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  UTARI2_0002(4,iVar2,uVar3);
  DEPRT4_16_MAY_84_031d(0xed9,uVar1,iVar2,uVar3,(int)param_2,(int)((ulong)param_2 >> 0x10));
  *(undefined1 *)0x0 = 4;
  *(undefined1 *)0x5 = 2;
  *(undefined2 *)0x1 = 6;
  *(undefined2 *)0x3 = uVar1;
  *(int *)0x6 = iVar2 + *(int *)(iVar2 + 4) * *(int *)(iVar2 + 6) * 2 + 8;
  *(undefined2 *)0x8 = uVar3;
  OFORMT_0922(0,uVar1,2,0x38,0x932,uVar1,(int)param_2,(int)((ulong)param_2 >> 0x10));
  return 2;
}


// ---- FUN_0077_0886 @ 0077:0886

int FUN_0077_0886(undefined4 param_1,byte *param_2,undefined4 param_3,undefined4 param_4)

{
  undefined2 uVar1;
  int iVar2;
  byte *pbVar3;
  undefined2 uVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined2 uVar7;
  undefined2 uVar8;
  byte bStack_11;
  int local_10;
  byte *pbStack_e;
  int iStack_c;
  undefined4 local_a;
  undefined4 local_6;
  
  local_6 = 0;
  iVar5 = (int)((ulong)param_2 >> 0x10);
  pbVar3 = (byte *)param_2;
  DEFI17_01_APR_84_0002(0xff,0,0,pbVar3,iVar5);
  uVar4 = (undefined2)param_4;
  uVar6 = (undefined2)((ulong)param_4 >> 0x10);
  local_6._0_2_ = pbVar3;
  local_6._2_2_ = iVar5;
  if (iVar5 == 0 && pbVar3 == (byte *)0x0) {
    OFORMT_017f(0x26,0xa84,unaff_DS,uVar4,uVar6);
LAB_0077_0adb:
    iVar5 = 2;
  }
  else {
    *(undefined1 *)0x0 = 4;
    *(undefined1 *)0x5 = 10;
    *(undefined1 *)0xa = 2;
    *(undefined1 *)0xf = 2;
    *(undefined1 *)0x14 = 2;
    *(int *)0x1 = (int)&param_2;
    *(undefined2 *)0x3 = unaff_SS;
    *(undefined2 *)0x6 = (int)param_1;
    *(undefined2 *)0x8 = (int)((ulong)param_1 >> 0x10);
    *(int *)0xb = (int)((byte *)param_2 + 1);
    *(undefined2 *)0xd = (int)((ulong)param_2 >> 0x10);
    *(undefined2 *)0x10 = pbVar3;
    *(int *)0x12 = iVar5;
    *(int *)0x15 = (int)(pbVar3 + 2);
    *(int *)0x17 = iVar5;
    uVar8 = 0x96a;
    uVar7 = 0x3e;
    uVar1 = 5;
    while( true ) {
      local_10 = OFORMT_0922(0,unaff_DS,uVar1,uVar7,uVar8,unaff_DS,uVar4,uVar6);
      iVar5 = 0;
      if (local_6._2_2_ == 0 && (byte *)local_6 == (byte *)0x0) break;
      iVar2 = EXECL_0024();
      iVar5 = local_6._2_2_;
      if (iVar2 == 2) {
        return 2;
      }
      pbVar3 = (byte *)local_6;
      UTARI2_0002(4,(byte *)local_6,local_6._2_2_);
      local_a = (byte *)CONCAT22(iVar5,pbVar3);
      if (2 < *pbVar3) {
        return -0x164;
      }
      uVar4 = (undefined2)param_4;
      uVar1 = (undefined2)((ulong)param_4 >> 0x10);
      uVar6 = (undefined2)param_3;
      uVar7 = (undefined2)((ulong)param_3 >> 0x10);
                    /* WARNING: Switch is manually overridden */
      switch(*local_a) {
      case 0:
        local_10 = FUN_0077_04c8(0xee3,unaff_DS,pbVar3,iVar5,uVar6,uVar7,uVar4,uVar1);
        break;
      case 1:
        local_10 = FUN_0077_0554(0xeed,unaff_DS,pbVar3,iVar5,uVar6,uVar7,uVar4,uVar1);
        break;
      case 2:
        local_10 = FUN_0077_06e1(0xef7,unaff_DS,pbVar3,iVar5,uVar6,uVar7,uVar4,uVar1);
      }
      iVar5 = local_6._2_2_;
      if (local_10 < 0) {
        return local_10;
      }
      pbVar3 = (byte *)local_6;
      DEFI17_01_APR_84_0002
                (0xff,(byte *)local_6,local_6._2_2_,(byte *)param_2,(int)((ulong)param_2 >> 0x10));
      iVar2 = local_6._2_2_;
      _pbStack_e = (byte *)CONCAT22(iVar5,pbVar3);
      if (iVar5 == 0 && pbVar3 == (byte *)0x0) {
        _pbStack_e = (byte *)CONCAT22(local_6._2_2_,(byte *)local_6);
        pbVar3 = (byte *)local_6;
        UTARI2_0002(*(undefined2 *)((byte *)local_6 + 5),(byte *)local_6,local_6._2_2_);
        iStack_c = iVar2;
        *(undefined1 *)0x0 = 4;
        *(undefined1 *)0x5 = 2;
        *(undefined1 *)0xa = 2;
        *(int *)0x1 = (int)&pbStack_e;
        *(undefined2 *)0x3 = unaff_SS;
        *(undefined2 *)0x6 = pbVar3;
        *(int *)0x8 = iVar2;
        *(int *)0xb = (int)(pbVar3 + 2);
        *(int *)0xd = iVar2;
        pbStack_e = pbVar3;
        local_10 = OFORMT_0922(0,unaff_DS,3,0x45,0x9a8,unaff_DS,(int)param_4,
                               (int)((ulong)param_4 >> 0x10));
        bStack_11 = pbStack_e[4];
        _pbStack_e = (byte *)CONCAT22(iStack_c,pbStack_e + 4);
        if (bStack_11 == 5) {
          *(undefined1 *)0x0 = 4;
          *(undefined1 *)0x5 = 10;
          *(int *)0x1 = (int)&pbStack_e;
          *(undefined2 *)0x3 = unaff_SS;
          *(undefined2 *)0x6 = 0xf01;
          *(undefined2 *)0x8 = unaff_DS;
          uVar6 = 0xa2d;
          uVar4 = 0x17;
        }
        else {
          *(undefined1 *)0x0 = 4;
          *(int *)0x1 = (int)&pbStack_e;
          *(undefined2 *)0x3 = unaff_SS;
          *(undefined1 *)0x5 = 2;
          *(int *)0x6 = (int)&bStack_11;
          *(undefined2 *)0x8 = unaff_SS;
          uVar6 = 0xa44;
          uVar4 = 0x40;
        }
        OFORMT_0922(0,unaff_DS,2,uVar4,uVar6,unaff_DS,(int)param_4,(int)((ulong)param_4 >> 0x10));
        goto LAB_0077_0adb;
      }
      *(undefined1 *)0x0 = 4;
      *(undefined1 *)0x5 = 2;
      *(undefined1 *)0xa = 2;
      *(int *)0x1 = (int)&local_6;
      *(undefined2 *)0x3 = unaff_SS;
      *(undefined2 *)0x6 = pbVar3;
      *(int *)0x8 = iVar5;
      *(int *)0xb = (int)(pbVar3 + 2);
      *(int *)0xd = iVar5;
      uVar6 = (undefined2)((ulong)param_4 >> 0x10);
      uVar4 = (undefined2)param_4;
      uVar8 = 0x9a8;
      uVar7 = 0x45;
      uVar1 = 3;
      local_6._0_2_ = pbVar3;
      local_6._2_2_ = iVar5;
    }
  }
  return iVar5;
}


// ---- FUN_0077_0b31 @ 0077:0b31

undefined2
FUN_0077_0b31(undefined2 param_1,undefined2 param_2,uint *param_3,uint *param_4,undefined4 param_5)

{
  undefined2 uVar1;
  uint *puVar2;
  int iVar3;
  uint *puVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  uint *local_10;
  undefined2 uStack_e;
  uint local_c;
  uint local_a;
  uint local_8;
  uint *local_6;
  undefined2 local_4;
  
  if (param_4._2_2_ == 0 && (uint *)param_4 == (uint *)0x0) {
    uVar1 = 0xfe51;
  }
  else {
    *(undefined1 *)0x0 = 4;
    *(undefined1 *)0x5 = 2;
    *(undefined1 *)0xa = 2;
    *(int *)0x1 = (int)&param_3;
    *(undefined2 *)0x3 = unaff_SS;
    uVar1 = (undefined2)((ulong)param_3 >> 0x10);
    *(undefined2 *)0x6 = (uint *)param_3;
    *(undefined2 *)0x8 = uVar1;
    *(int *)0xb = (int)((uint *)param_3 + 1);
    *(undefined2 *)0xd = uVar1;
    uVar1 = OFORMT_0922(0,unaff_DS,3,0x1b,0xaaa,unaff_DS,(int)param_5,(int)((ulong)param_5 >> 0x10))
    ;
    local_a = ((uint *)param_3)[1];
    local_c = *param_3;
    uVar5 = (undefined2)((ulong)param_4 >> 0x10);
    puVar2 = (uint *)param_4;
    UTARI2_0002(*(undefined2 *)((int)puVar2 + 1),puVar2,uVar5);
    uVar6 = (undefined2)((ulong)param_3 >> 0x10);
    puVar4 = (uint *)param_3;
    local_6 = puVar2;
    local_4 = uVar5;
    UTARI2_0002(4,puVar4,uVar6);
    local_10 = puVar4;
    uStack_e = uVar6;
    if (local_a == 0) {
      OFORMT_017f(0x1e,0xb6e,unaff_DS,(int)param_5,(int)((ulong)param_5 >> 0x10));
    }
    else {
      if (500 < local_a) {
        local_a = 500;
      }
      local_8 = 1;
      while ((local_8 <= local_a && (local_10 < local_6))) {
        iVar3 = EXECL_0024(uVar1);
        if (iVar3 == 2) {
          return 2;
        }
        *(undefined1 *)0x0 = 2;
        *(int *)0x1 = (int)&local_8;
        *(undefined2 *)0x3 = unaff_SS;
        *(undefined1 *)0x5 = 4;
        *(int *)0x6 = (int)&local_10;
        *(undefined2 *)0x8 = unaff_SS;
        OFORMT_08ca(0,unaff_DS,2,0x2a,0xac5,unaff_DS,(int)param_5,(int)((ulong)param_5 >> 0x10));
        FUN_0077_0dad(local_8,local_10,uStack_e,(int)param_5,(int)((ulong)param_5 >> 0x10));
        uVar1 = uStack_e;
        UTARI2_0002(7,local_10,uStack_e);
        *(undefined1 *)0x0 = 4;
        *(int *)0x1 = (int)&local_10;
        *(undefined2 *)0x3 = unaff_SS;
        uStack_e = uVar1;
        OFORMT_08ca(0,unaff_DS,1,0x28,0xaef,unaff_DS,(int)param_5,(int)((ulong)param_5 >> 0x10));
        uVar1 = FUN_0077_0dad(local_8,local_10,uStack_e,(int)param_5,(int)((ulong)param_5 >> 0x10));
        uVar5 = uStack_e;
        UTARI2_0002(7,local_10,uStack_e);
        local_8 = local_8 + 1;
        uStack_e = uVar5;
      }
      if (local_c != 0) {
        if (0xfa < local_c) {
          local_c = 0xfa;
        }
        local_8 = 1;
        while ((local_8 <= local_c && (local_10 < local_6))) {
          *(undefined1 *)0x0 = 2;
          *(undefined1 *)0x5 = 4;
          *(undefined1 *)0xa = 2;
          *(undefined1 *)0xf = 2;
          *(undefined1 *)0x14 = 2;
          *(undefined1 *)0x19 = 2;
          *(int *)0x1 = (int)&local_8;
          *(undefined2 *)0x3 = unaff_SS;
          *(int *)0x6 = (int)&local_10;
          *(undefined2 *)0x8 = unaff_SS;
          *(undefined2 *)0xb = local_10;
          *(undefined2 *)0xd = uStack_e;
          *(int *)0x10 = (int)(local_10 + 1);
          *(undefined2 *)0x12 = uStack_e;
          *(int *)0x15 = (int)(local_10 + 2);
          *(undefined2 *)0x17 = uStack_e;
          *(int *)0x1a = (int)(local_10 + 3);
          *(undefined2 *)0x1c = uStack_e;
          OFORMT_0922(0,unaff_DS,6,0x57,0xb17,unaff_DS,(int)param_5,(int)((ulong)param_5 >> 0x10));
          uVar1 = uStack_e;
          UTARI2_0002(8,local_10,uStack_e);
          local_8 = local_8 + 1;
          uStack_e = uVar1;
        }
      }
    }
    uVar1 = 2;
  }
  return uVar1;
}


// ---- FUN_0077_0dad @ 0077:0dad

undefined2 FUN_0077_0dad(undefined2 param_1,undefined4 param_2,undefined4 param_3)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 unaff_DS;
  
  *(undefined1 *)0x0 = 2;
  *(undefined1 *)0x5 = 2;
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  iVar1 = (int)param_2;
  *(int *)0x1 = iVar1;
  *(undefined2 *)0x3 = uVar3;
  *(int *)0x6 = iVar1 + 2;
  *(undefined2 *)0x8 = uVar3;
  uVar4 = (undefined2)((ulong)param_3 >> 0x10);
  uVar2 = (undefined2)param_3;
  OFORMT_08ca(0,unaff_DS,2,0xc,0xbaa,unaff_DS,uVar2,uVar4);
  DEPRT3_31_OCT_83_0002(0x1ac,unaff_DS,7,0xf0b,unaff_DS,*(undefined2 *)(iVar1 + 4),0xd,uVar2,uVar4);
  DEPRT3_31_OCT_83_0002
            (0x78,unaff_DS,0xf,0xf13,unaff_DS,*(undefined2 *)(iVar1 + 5),0x10,uVar2,uVar4);
  *(undefined1 *)0x0 = 2;
  *(int *)0x1 = iVar1 + 5;
  *(undefined2 *)0x3 = uVar3;
  OFORMT_0922(0,unaff_DS,1,5,0xbb6,unaff_DS,uVar2,uVar4);
  return 2;
}


// ---- FUN_0077_0e73 @ 0077:0e73

undefined2 FUN_0077_0e73(byte param_1,undefined4 param_2,undefined4 param_3)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined1 uVar5;
  undefined2 uVar6;
  
  uVar5 = (param_1 & 1) != 0;
  uVar1 = (undefined2)((ulong)param_3 >> 0x10);
  if ((bool)uVar5) {
    OFORMT_017f(0x2b,0xd59,unaff_DS,(int)param_3,uVar1);
    OFORMT_017f(0x6c,0xbbb,unaff_DS,(int)param_3,(int)((ulong)param_3 >> 0x10));
    uVar4 = (undefined2)((ulong)param_3 >> 0x10);
    uVar3 = (undefined2)param_3;
    uVar6 = 0xc27;
    uVar1 = 0x6b;
  }
  else {
    OFORMT_017f(0x2b,0xd84,unaff_DS,(int)param_3,uVar1);
    OFORMT_017f(100,0xc92,unaff_DS,(int)param_3,(int)((ulong)param_3 >> 0x10));
    uVar4 = (undefined2)((ulong)param_3 >> 0x10);
    uVar3 = (undefined2)param_3;
    uVar6 = 0xcf6;
    uVar1 = 99;
  }
  OFORMT_017f(uVar1,uVar6,unaff_DS,uVar3,uVar4);
  *(undefined1 *)0x0 = 9;
  *(undefined2 *)0x1 = 0xf23;
  *(undefined2 *)0x3 = unaff_DS;
  *(undefined1 *)0x5 = 4;
  *(int *)0x6 = (int)&param_2;
  *(undefined2 *)0x8 = unaff_SS;
  *(undefined1 *)0xa = 2;
  *(undefined1 *)0xf = 2;
  uVar1 = (undefined2)((ulong)param_2 >> 0x10);
  *(int *)0xb = (int)param_2;
  *(undefined2 *)0xd = uVar1;
  *(int *)0x10 = (int)param_2 + 2;
  *(undefined2 *)0x12 = uVar1;
  OFORMT_08ca(0,unaff_DS,4,0x15,0xdaf,unaff_DS,(int)param_3,(int)((ulong)param_3 >> 0x10));
  DEPRT3_31_OCT_83_0002
            (0x198,unaff_DS,5,0xf2c,unaff_DS,*(undefined2 *)((int)param_2 + 4),5,(int)param_3,
             (int)((ulong)param_3 >> 0x10));
  *(undefined1 *)0x0 = 1;
  uVar1 = (undefined2)((ulong)param_2 >> 0x10);
  *(int *)0x1 = (int)param_2 + 5;
  *(undefined2 *)0x3 = uVar1;
  *(int *)0x6 = (int)param_2 + 6;
  *(undefined2 *)0x8 = uVar1;
  uVar1 = (undefined2)((ulong)param_3 >> 0x10);
  if (((CONCAT11(uVar5,param_1) >> 1 | CONCAT11(uVar5,param_1) << 8) & 0x100) == 0) {
    *(undefined1 *)0x5 = 8;
    OFORMT_08ca(0,unaff_DS,2,0xc,0xdd1,unaff_DS,(int)param_3,uVar1);
    DEPRT3_31_OCT_83_0002
              (0xd4,unaff_DS,4,0xf40,unaff_DS,*(undefined2 *)((int)param_2 + 0xe),0xd,(int)param_3,
               (int)((ulong)param_3 >> 0x10));
    DEPRT3_31_OCT_83_0002
              (0xb4,unaff_DS,8,0xf45,unaff_DS,*(undefined2 *)((int)param_2 + 0xf),0x10,(int)param_3,
               (int)((ulong)param_3 >> 0x10));
    *(undefined1 *)0x0 = 2;
    uVar1 = (undefined2)((ulong)param_2 >> 0x10);
    iVar2 = (int)param_2 + 0x11;
  }
  else {
    *(undefined1 *)0x5 = 0x10;
    OFORMT_08ca(0,unaff_DS,2,0xd,0xdc4,unaff_DS,(int)param_3,uVar1);
    DEPRT3_31_OCT_83_0002
              (0xd4,unaff_DS,4,0xf32,unaff_DS,*(undefined2 *)((int)param_2 + 0x16),0xd,(int)param_3,
               (int)((ulong)param_3 >> 0x10));
    DEPRT3_31_OCT_83_0002
              (0xb4,unaff_DS,8,0xf37,unaff_DS,*(undefined2 *)((int)param_2 + 0x17),0x10,(int)param_3
               ,(int)((ulong)param_3 >> 0x10));
    *(undefined1 *)0x0 = 2;
    uVar1 = (undefined2)((ulong)param_2 >> 0x10);
    iVar2 = (int)param_2 + 0x19;
  }
  *(int *)0x1 = iVar2;
  *(undefined2 *)0x3 = uVar1;
  OFORMT_0922(0,unaff_DS,1,4,0xddd,unaff_DS,(int)param_3,(int)((ulong)param_3 >> 0x10));
  return 2;
}


// ---- DEPRT4_16_MAY_84_10ca @ 0077:10ca

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far DEPRT4_16_MAY_84_10ca(void)

{
  undefined2 uVar1;
  undefined2 unaff_SS;
  undefined4 in_stack_0000000a;
  
  uVar1 = _caseD_7c;
  OFORMT_017f(3,0x1c8,_caseD_7c,(int)in_stack_0000000a,(int)((ulong)in_stack_0000000a >> 0x10));
  *(undefined1 *)0x0 = 2;
  *(undefined1 *)0x5 = 4;
  *(int *)0x1 = (int)&stack0x0008;
  *(undefined2 *)0x3 = unaff_SS;
  *(int *)0x6 = (int)&stack0x0004;
  *(undefined2 *)0x8 = unaff_SS;
  OFORMT_0922(0,uVar1,2,0x3a,0xde1,uVar1,(int)in_stack_0000000a,
              (int)((ulong)in_stack_0000000a >> 0x10));
  return 2;
}


// ---- DEPRT4_16_MAY_84_1132 @ 0077:1132

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far
DEPRT4_16_MAY_84_1132
          (undefined4 param_1,undefined2 param_2,byte *param_3,byte *param_4,undefined2 param_5,
          undefined4 param_6,undefined4 param_7)

{
  int iVar1;
  byte extraout_AH;
  undefined2 uVar2;
  undefined1 extraout_AH_00;
  byte *pbVar3;
  undefined2 uVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  undefined1 local_25 [20];
  byte local_11;
  undefined2 local_10;
  undefined1 local_e [2];
  byte *local_c;
  int iStack_a;
  
  uVar4 = _caseD_7c;
  iVar1 = EXECL_0024();
  if (iVar1 == 2) {
    return 2;
  }
  if (10 < (byte)param_2) {
    return 0xfe9c;
  }
  local_10 = OFORMT_015b(2,0xeb2,uVar4,(int)param_6,(int)((ulong)param_6 >> 0x10));
  local_10 = DEPRT3_31_OCT_83_0002
                       (0x14c,uVar4,0xb,0xf4e,uVar4,param_2,0xc,(int)param_6,
                        (int)((ulong)param_6 >> 0x10));
  *(undefined1 *)0x0 = 2;
  *(int *)0x1 = (int)&param_5;
  *(undefined2 *)0x3 = unaff_SS;
  uVar6 = (undefined2)((ulong)param_6 >> 0x10);
  if (param_3._2_2_ == 0 && (byte *)param_3 == (byte *)0x0) {
    OFORMT_017f(0x1b,0xe1b,uVar4,(int)param_6,uVar6);
    return 2;
  }
  pbVar3 = (byte *)param_4;
  iVar1 = (int)((ulong)param_4 >> 0x10);
  if ((byte)param_2 == 6) {
    local_10 = OFORMT_0922(0,uVar4,1,0x55,0xe5d,uVar4,(int)param_6,uVar6);
    FUN_0077_0b31(0xf58,uVar4,(byte *)param_3,param_3._2_2_,pbVar3,iVar1,(int)param_6,
                  (int)((ulong)param_6 >> 0x10));
    return 2;
  }
  *(undefined1 *)0x5 = 1;
  *(undefined2 *)0x6 = 0xf62;
  *(undefined2 *)0x8 = uVar4;
  if ((byte)param_2 == 2) {
    local_10 = DEEX24_23_SEP_83_0002
                         (local_e,unaff_SS,local_25,unaff_SS,*(undefined2 *)(pbVar3 + 4),
                          (int)param_7,(int)((ulong)param_7 >> 0x10));
    *(undefined1 *)0x5 = local_e[0];
    *(int *)0x6 = (int)local_25;
    *(undefined2 *)0x8 = unaff_SS;
  }
  local_10 = OFORMT_0922(0,uVar4,2,0x27,0xe36,uVar4,(int)param_6,(int)((ulong)param_6 >> 0x10));
  if ((iVar1 != 0 || pbVar3 != (byte *)0x0) && (pbVar3[3] == 8)) {
    iVar5 = (int)((ulong)param_1 >> 0x10);
    if ((iVar5 != 0 || (int)param_1 != 0) && (*(char *)((int)param_1 + 5) == '\x06')) {
      UTARI2_0002(0xe,pbVar3,iVar1);
      _local_c = (byte *)CONCAT22(iVar1,pbVar3);
      uVar6 = (undefined2)((ulong)param_6 >> 0x10);
      uVar4 = (undefined2)param_6;
      iVar5 = (uint)extraout_AH << 8;
      param_3._0_2_ = pbVar3;
      param_3._2_2_ = iVar1;
      goto LAB_0077_13a6;
    }
  }
  local_11 = *param_3;
  uVar6 = (undefined2)param_6;
  uVar7 = (undefined2)((ulong)param_6 >> 0x10);
  if (local_11 < 4) {
                    /* WARNING: Switch is manually overridden */
    switch(local_11) {
    case 0:
      local_10 = FUN_0077_04c8(0xf81,uVar4,(byte *)param_3,param_3._2_2_,pbVar3,iVar1,uVar6,uVar7);
      break;
    case 1:
      local_10 = FUN_0077_0554(0xf8b,uVar4,(byte *)param_3,param_3._2_2_,pbVar3,iVar1,uVar6,uVar7);
      break;
    case 2:
      uVar2 = 0xf95;
      goto LAB_0077_1353;
    case 3:
      local_10 = FUN_0077_0886(3999,uVar4,(byte *)param_3,param_3._2_2_,pbVar3,iVar1,uVar6,uVar7);
    }
  }
  else {
    local_10 = FUN_0077_04c8(0xf63,uVar4,(byte *)param_3,param_3._2_2_,pbVar3,iVar1,uVar6,uVar7);
    local_10 = FUN_0077_0554(0xf6d,uVar4,(byte *)param_3,param_3._2_2_,pbVar3,iVar1,(int)param_6,
                             (int)((ulong)param_6 >> 0x10));
    uVar7 = (undefined2)((ulong)param_6 >> 0x10);
    uVar6 = (undefined2)param_6;
    uVar2 = 0xf77;
LAB_0077_1353:
    local_10 = FUN_0077_06e1(uVar2,uVar4,(byte *)param_3,param_3._2_2_,pbVar3,iVar1,uVar6,uVar7);
  }
  if (iVar1 == 0 && pbVar3 == (byte *)0x0) {
    return 2;
  }
  if (pbVar3[3] != 8) {
    return 2;
  }
  UTARI2_0002(10,(byte *)param_3,param_3._2_2_);
  _local_c = (byte *)CONCAT22(param_3._2_2_,(byte *)param_3);
  uVar6 = (undefined2)((ulong)param_6 >> 0x10);
  uVar4 = (undefined2)param_6;
  iVar5 = CONCAT11(extraout_AH_00,0xff);
LAB_0077_13a6:
  FUN_0077_0e73(iVar5,(byte *)param_3,param_3._2_2_,uVar4,uVar6);
  return 2;
}


