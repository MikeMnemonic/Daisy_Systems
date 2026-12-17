// ---- caseD_95 @ 006d:0002

void switchD_006d:01fb::caseD_95
               (undefined2 *param_1,undefined2 *param_2,byte param_3,undefined4 param_4)

{
  undefined2 *puVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_DS;
  
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  *param_2 = 0;
  ((undefined2 *)param_2)[1] = 0;
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  *param_1 = 0;
  puVar1[1] = 0;
  if (param_3 < 3) {
    iVar2 = (int)param_4;
    uVar5 = (undefined2)((ulong)param_4 >> 0x10);
                    /* WARNING: Switch is manually overridden */
    switch(param_3) {
    case 0:
      DECNFG_21_JUN_84_0239(puVar1,uVar4,0x50,0,unaff_DS,iVar2,uVar5);
      uVar6 = (undefined2)((ulong)*(undefined4 *)(iVar2 + 0x4c) >> 0x10);
      uVar4 = (undefined2)*(undefined4 *)(iVar2 + 0x4c);
      break;
    case 1:
      DECNFG_21_JUN_84_0239(puVar1,uVar4,0x50,0xf,unaff_DS,iVar2,uVar5);
      uVar6 = (undefined2)((ulong)*(undefined4 *)(iVar2 + 0x42) >> 0x10);
      uVar4 = (undefined2)*(undefined4 *)(iVar2 + 0x42);
      break;
    case 2:
                    /* WARNING: Switch is manually overridden */
      switch(*(undefined1 *)((int)*(undefined4 *)(iVar2 + 2) + 0x13)) {
      case 0:
        uVar6 = 0x1e;
        break;
      case 1:
        uVar6 = 0x2d;
        break;
      case 2:
        uVar6 = 0x3c;
        break;
      case 3:
        uVar6 = 0x4b;
      }
      DECNFG_21_JUN_84_0239(puVar1,uVar4,0x50,uVar6,unaff_DS,iVar2,uVar5);
      uVar6 = (undefined2)((ulong)*(undefined4 *)(iVar2 + 0x56) >> 0x10);
      uVar4 = (undefined2)*(undefined4 *)(iVar2 + 0x56);
    }
    *param_2 = uVar4;
    ((undefined2 *)param_2)[1] = uVar6;
  }
  return;
}


// ---- FUN_006d_00f5 @ 006d:00f5

void FUN_006d_00f5(int *param_1,undefined4 param_2,undefined2 param_3,undefined4 param_4)

{
  undefined4 uVar1;
  int iVar2;
  undefined2 uVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  
  uVar5 = (undefined2)((ulong)param_4 >> 0x10);
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  switchD_006d:01fb::caseD_95
            ((int *)param_1,uVar6,(int)param_2,(int)((ulong)param_2 >> 0x10),param_3,(int)param_4,
             uVar5);
  if (((int *)param_1)[1] != 0 || *param_1 != 0) {
    uVar6 = (undefined2)((ulong)*(undefined4 *)param_1 >> 0x10);
    iVar2 = (int)*(undefined4 *)param_1;
    uVar1 = *(undefined4 *)((int)param_4 + 2);
    uVar5 = (undefined2)((ulong)uVar1 >> 0x10);
    iVar4 = (int)uVar1;
    if ((char)param_3 == '\0') {
      *(undefined2 *)(iVar2 + 10) = *(undefined2 *)(iVar4 + 0x18);
      uVar3 = *(undefined2 *)(iVar4 + 0x1a);
    }
    else {
      *(undefined2 *)(iVar2 + 10) = *(undefined2 *)(iVar4 + 0x1c);
      uVar3 = *(undefined2 *)(iVar4 + 0x1e);
    }
    *(undefined2 *)(iVar2 + 0xc) = uVar3;
    if (*(uint *)(iVar4 + 0x5c) <= *(uint *)(iVar2 + 10)) {
      *(int *)(iVar2 + 10) = *(uint *)(iVar4 + 0x5c) - *(int *)(iVar2 + 0x12);
    }
    if (*(uint *)(iVar4 + 0x5a) <= *(uint *)(iVar2 + 0xc)) {
      *(int *)(iVar2 + 0xc) = *(uint *)(iVar4 + 0x5a) - *(int *)(iVar2 + 0x14);
    }
  }
  return;
}


// ---- FUN_006d_01b4 @ 006d:01b4

void FUN_006d_01b4(undefined4 param_1)

{
  uint uVar1;
  undefined1 uVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined4 local_12;
  undefined4 local_e;
  undefined1 auStack_a [4];
  int local_6;
  undefined2 uStack_4;
  
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  uVar6 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 2) >> 0x10);
  iVar4 = (int)*(undefined4 *)(iVar3 + 2);
  local_e = (uint *)CONCAT22(uVar6,(uint *)(iVar4 + 0x1c));
  local_12 = (undefined2 *)CONCAT22(uVar6,(undefined2 *)(iVar4 + 0x18));
  local_6 = iVar4;
  uStack_4 = uVar6;
  uVar2 = DEOB06_12_JUL_83_0002
                    (*(undefined2 *)(iVar4 + 0x1a),*local_12,*(undefined2 *)(iVar4 + 0x1e),*local_e)
  ;
                    /* WARNING: Switch is manually overridden */
  switch(uVar2) {
  case 0:
    DECNFG_21_JUN_84_0239(auStack_a,unaff_SS,0x50,0x5a,unaff_DS,iVar3,uVar5);
    *(undefined1 *)(local_6 + 0x13) = 0;
    break;
  case 1:
    DECNFG_21_JUN_84_0239(auStack_a,unaff_SS,0x50,0x69,unaff_DS,iVar3,uVar5);
    *(undefined1 *)(local_6 + 0x13) = 1;
    break;
  case 2:
    DECNFG_21_JUN_84_0239(auStack_a,unaff_SS,0x50,0x78,unaff_DS,iVar3,uVar5);
    *(undefined1 *)(local_6 + 0x13) = 2;
    break;
  case 3:
    DECNFG_21_JUN_84_0239(auStack_a,unaff_SS,0x50,0x87,unaff_DS,iVar3,uVar5);
    *(undefined1 *)(local_6 + 0x13) = 3;
  }
  uVar1 = *local_e;
  uVar5 = auStack_a._2_2_;
  iVar3 = auStack_a._0_2_;
  *(uint *)(iVar3 + 10) = uVar1;
  *(undefined2 *)(iVar3 + 0xc) = *(undefined2 *)(iVar4 + 0x1e);
  if (*(uint *)(local_6 + 0x5c) <= uVar1) {
    *(int *)(iVar3 + 10) = *(uint *)(local_6 + 0x5c) - *(int *)(iVar3 + 0x12);
  }
  if (*(uint *)(local_6 + 0x5a) <= *(uint *)(iVar3 + 0xc)) {
    *(int *)(iVar3 + 0xc) = *(uint *)(local_6 + 0x5a) - *(int *)(iVar3 + 0x14);
  }
  return;
}


// ---- DEPRMP_09_MAY_84_02e7 @ 006d:02e7

void __stdcall16far DEPRMP_09_MAY_84_02e7(char param_1,char param_2,undefined4 param_3)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 unaff_SS;
  undefined2 in_stack_0000fff2;
  undefined2 local_c;
  undefined2 uStack_a;
  undefined4 local_8;
  
  if (param_2 == '\x02') {
    iVar1 = (int)param_3;
    uVar2 = (undefined2)((ulong)param_3 >> 0x10);
    if (param_1 == '\x01') {
      switchD_006d:01fb::caseD_95(&local_8,unaff_SS,&local_c,unaff_SS,2,iVar1,uVar2);
      DEDR05_06_JAN_84_0002
                (0xff,(int)local_8,(int)((ulong)local_8 >> 0x10),(int)*(undefined4 *)(iVar1 + 0x56),
                 (int)((ulong)*(undefined4 *)(iVar1 + 0x56) >> 0x10),iVar1,uVar2);
    }
    FUN_006d_01b4(iVar1,uVar2,in_stack_0000fff2);
    if (param_1 == '\x01') {
      local_8 = param_3;
      uStack_a = (undefined2)((ulong)*(undefined4 *)(iVar1 + 0x56) >> 0x10);
      local_c = (undefined2)*(undefined4 *)(iVar1 + 0x56);
      DEDR06_13_DEC_83_0002(0xff,iVar1,uVar2);
    }
  }
  return;
}


// ---- DEPRMP_09_MAY_84_0363 @ 006d:0363

void __stdcall16far DEPRMP_09_MAY_84_0363(char param_1,undefined2 param_2,undefined4 param_3)

{
  undefined1 extraout_AH;
  undefined1 extraout_AH_00;
  undefined2 uVar1;
  undefined2 uVar2;
  undefined2 unaff_SS;
  undefined1 local_10 [4];
  undefined1 local_c [8];
  
  if ((byte)param_2 < 3) {
    uVar2 = (undefined2)((ulong)param_3 >> 0x10);
    uVar1 = (undefined2)param_3;
    switchD_006d:01fb::caseD_95(local_c,unaff_SS,local_10,unaff_SS,param_2,uVar1,uVar2);
    if (param_1 == '\x01') {
      DEDR05_06_JAN_84_0002
                (CONCAT11(extraout_AH,0xff),(int)local_c._0_4_,SUB42(local_c._0_4_,2),local_10._0_2_
                 ,local_10._2_2_,uVar1,uVar2);
    }
    FUN_006d_00f5(local_c,unaff_SS,local_10,unaff_SS,param_2,uVar1,uVar2);
    if (param_1 == '\x01') {
      DEDR06_13_DEC_83_0002
                (CONCAT11(extraout_AH_00,0xff),(int)local_c._0_4_,SUB42(local_c._0_4_,2),
                 local_10._0_2_,local_10._2_2_,uVar1,uVar2);
    }
  }
  return;
}


// ---- DEPRMP_09_MAY_84_03e0 @ 006d:03e0

void __stdcall16far DEPRMP_09_MAY_84_03e0(char param_1,undefined2 param_2,undefined4 param_3)

{
  undefined2 uVar1;
  undefined1 extraout_AH;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  undefined2 in_stack_0000ffec;
  undefined2 in_stack_0000ffee;
  undefined4 local_10;
  undefined2 local_c;
  undefined2 uStack_a;
  
  if ((byte)param_2 < 3) {
    uVar2 = (undefined2)param_3;
    uVar3 = (undefined2)((ulong)param_3 >> 0x10);
    if ((byte)param_2 == 2) {
      FUN_006d_01b4(uVar2,uVar3,in_stack_0000ffec,in_stack_0000ffee);
      uStack_a = uVar3;
    }
    local_10 = CONCAT22(uVar2,param_2);
    local_c = uVar3;
    FUN_006d_00f5(&local_c,unaff_SS,&local_10,unaff_SS);
    if (param_1 == '\x01') {
      _local_c = CONCAT22(uStack_a,uVar3);
      uVar1 = (undefined2)local_10;
      local_10 = CONCAT22(uVar2,uVar2);
      DEDR06_13_DEC_83_0002(CONCAT11(extraout_AH,0xff),uVar3,uStack_a,uVar1);
    }
  }
  return;
}


// ---- DEPRMP_09_MAY_84_043f @ 006d:043f

void __stdcall16far DEPRMP_09_MAY_84_043f(undefined2 param_1,undefined4 param_2)

{
  uint uVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  undefined1 local_10 [4];
  undefined1 local_c [8];
  
  if ((byte)param_1 < 3) {
    uVar3 = (undefined2)((ulong)param_2 >> 0x10);
    uVar2 = (undefined2)param_2;
    switchD_006d:01fb::caseD_95(local_c,unaff_SS,local_10,unaff_SS,param_1,uVar2,uVar3);
    uVar1 = DEDR10_06_JAN_84_0002(0,0xbfff,1,local_c,unaff_SS,uVar2,uVar3);
    if (0x7fff < uVar1) {
      DEHK07_31_OCT_83_0002(uVar1,uVar2,uVar3);
    }
  }
  return;
}


