// ---- FUN_0069_0002 @ 0069:0002

undefined2
FUN_0069_0002(undefined1 *param_1,undefined2 param_2,undefined4 param_3,undefined4 param_4)

{
  undefined4 uVar1;
  undefined1 *puVar2;
  uint uVar3;
  undefined1 *puVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  undefined1 local_6 [4];
  
  uVar1 = *(undefined4 *)((int)param_4 + 2);
  puVar2 = (undefined1 *)*(undefined4 *)((int)uVar1 + 0x7a);
  uVar5 = (undefined2)((ulong)puVar2 >> 0x10);
  puVar4 = (undefined1 *)puVar2;
  *(undefined2 *)(puVar4 + 0xc) = 0xffff;
  uVar3 = SYML_0090(local_6,unaff_SS,param_2,param_2,(int)param_3,(int)((ulong)param_3 >> 0x10),
                    puVar4,uVar5);
  if (uVar3 < 0x8000) {
    UTARI2_0002(*(undefined2 *)(puVar4 + 4),local_6._0_2_,local_6._2_2_);
    *param_1 = *puVar4;
    uVar5 = 2;
  }
  else {
    uVar5 = 0xfe8c;
  }
  return uVar5;
}


// ---- FUN_0069_0071 @ 0069:0071

undefined2 FUN_0069_0071(uint param_1)

{
  undefined2 uVar1;
  
  if ((param_1 < 0x30) || (0x39 < param_1)) {
    uVar1 = 0;
  }
  else {
    uVar1 = 0xff;
  }
  return uVar1;
}


// ---- FUN_0069_008b @ 0069:008b

undefined2 FUN_0069_008b(int *param_1,undefined4 param_2)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined2 unaff_DS;
  uint local_c;
  
  *param_1 = 0;
  iVar4 = (int)((ulong)param_2 >> 0x10);
  iVar3 = CONCAT11((char)((ulong)param_2 >> 8),2);
  DEFNDT_03_APR_84_07be(0,0xffff,*(undefined2 *)0x0,iVar3,0,0,(int)param_2,iVar4);
  if (iVar4 == 0 && iVar3 == 0) {
    DEFNDT_03_APR_84_07be(0xff00,0xffff,*(undefined2 *)0x1,2,0,0,(int)param_2,iVar4);
  }
  else {
    iVar1 = *(int *)(iVar3 + 0x14);
    iVar2 = *(int *)(iVar3 + 0x12);
    local_c = 0;
    do {
      if (iVar1 * iVar2 - 1U < local_c) {
        return 2;
      }
      *param_1 = *param_1 * 10 + *(int *)(iVar3 + local_c * 2 + 0x16) + -0x30;
      local_c = local_c + 1;
    } while (local_c != 0);
  }
  return 2;
}


// ---- FUN_0069_0134 @ 0069:0134

undefined2
FUN_0069_0134(undefined2 *param_1,int *param_2,undefined4 param_3,undefined2 param_4,
             undefined4 param_5)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  int iVar5;
  undefined2 unaff_SS;
  undefined1 local_e [4];
  int local_a;
  int iStack_8;
  int local_6;
  undefined2 local_4;
  
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  *param_2 = 0;
  ((int *)param_2)[1] = 0;
  iVar5 = (int)((ulong)param_5 >> 0x10);
  iVar2 = (int)param_5;
  iVar3 = iVar2;
  DEFI12_31_OCT_83_0002(param_4,local_e,unaff_SS,iVar2,iVar5);
  if (iVar5 == 0 && iVar3 == 0) {
    uVar4 = 0xfe9c;
  }
  else {
    DEFI07_31_OCT_83_0002(0xff,1,0,0,iVar3,iVar5);
    if (iVar5 == 0 && iVar3 == 0) {
      uVar4 = 0xfe6a;
    }
    else {
      uVar1 = *(undefined4 *)((int)param_3 + 0xd);
      local_4 = (undefined2)((ulong)uVar1 >> 0x10);
      local_6 = (int)uVar1;
      if (*(char *)(local_6 + *(int *)(iVar3 + 0xe)) != '\0') {
        local_a = iVar3;
        iStack_8 = iVar5;
        DECT01_14_JUL_83_0002(*(undefined2 *)(iVar3 + 0xe),iVar2,iVar5);
        *param_2 = iVar3;
        ((int *)param_2)[1] = iVar5;
        *param_1 = *(undefined2 *)(local_a + 10);
        ((undefined2 *)param_1)[1] = *(undefined2 *)(local_a + 0xc);
      }
      uVar4 = 2;
    }
  }
  return uVar4;
}


// ---- FUN_0069_01f0 @ 0069:01f0

void FUN_0069_01f0(uint param_1,undefined4 param_2)

{
  if ((param_2._2_2_ != 0 || (int)param_2 != 0) && (param_1 < *(uint *)((int)param_2 + 4))) {
    UTARI2_0002(param_1 * 0x13 + 0xc,(int)param_2,param_2._2_2_);
  }
  return;
}


// ---- FUN_0069_0232 @ 0069:0232

undefined2
FUN_0069_0232(int *param_1,int *param_2,undefined2 param_3,undefined2 param_4,undefined4 param_5,
             uint param_6)

{
  undefined2 uVar1;
  int iVar2;
  int iVar3;
  int local_c;
  int local_a;
  int local_8;
  int iStack_6;
  
  iVar3 = (int)((ulong)param_5 >> 0x10);
  iVar2 = (int)param_5;
  DEWR05_31_OCT_83_0002((param_6 - 1) / 2,iVar2,iVar3);
  _local_8 = CONCAT22(iVar3,iVar2);
  if (iVar3 == 0 && iVar2 == 0) {
    uVar1 = 0xfeda;
  }
  else {
    if ((param_6 & 1) == 0) {
      DEWR08_20_JUL_83_0002(0x1d6,&local_c);
    }
    else {
      local_c = *(int *)(iVar2 + 10);
      local_a = *(int *)(iVar2 + 0xc);
    }
    if ((*param_2 + *param_1 == local_c) && (((int *)param_2)[1] + ((int *)param_1)[1] == local_a))
    {
      uVar1 = 2;
    }
    else {
      uVar1 = 5;
    }
  }
  return uVar1;
}


// ---- FUN_0069_02b9 @ 0069:02b9

uint FUN_0069_02b9(undefined2 param_1,undefined4 param_2,undefined2 *param_3,undefined4 param_4,
                  undefined4 param_5)

{
  char cVar1;
  uint uVar2;
  undefined2 *puVar3;
  undefined2 *puVar4;
  int iVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  int local_12;
  uint local_10;
  undefined1 local_e [4];
  int local_a;
  int iStack_8;
  undefined2 *local_6;
  int iStack_4;
  
  local_10 = FUN_0069_0134(local_e,unaff_SS,&local_a,unaff_SS,(int)param_2,
                           (int)((ulong)param_2 >> 0x10),*param_3,(int)param_5,
                           (int)((ulong)param_5 >> 0x10));
  if ((int)local_10 < 2) {
    return local_10;
  }
  if (iStack_8 == 0 && local_a == 0) {
    return local_10;
  }
  iVar6 = (int)((ulong)param_3 >> 0x10);
  puVar3 = (undefined2 *)param_3;
  puVar4 = puVar3;
  FUN_0069_01f0(puVar3[1],local_a,iStack_8);
  if (iVar6 == 0 && puVar4 == (undefined2 *)0x0) {
    return 3;
  }
  *(undefined2 *)((int)puVar3 + 5) = *(undefined2 *)((int)puVar4 + 0xf);
  uVar7 = (undefined2)((ulong)param_4 >> 0x10);
  iVar5 = (int)param_4;
  cVar1 = *(char *)(puVar4 + 7);
  local_6 = puVar4;
  iStack_4 = iVar6;
  if (cVar1 != '\x03') {
    if (*(char *)(iVar5 + 5) == '\x03') {
      if (cVar1 != '\x01') {
        return 4;
      }
      local_12 = 1;
    }
    else {
      if (cVar1 != '\x02') {
        return 4;
      }
      local_10 = FUN_0069_008b(&local_12,unaff_SS,iVar5,uVar7);
      if (0x7fff < local_10) {
        return local_10;
      }
    }
    if (((local_12 != 0) && (*(int *)((int)local_6 + 0x11) != 0)) &&
       (*(int *)((int)local_6 + 0x11) != local_12)) {
      return 6;
    }
  }
  uVar2 = FUN_0069_0232(local_e,unaff_SS,local_6,iStack_4,(int)_local_a,
                        (int)((ulong)_local_a >> 0x10),iVar5,uVar7,param_1);
  return uVar2;
}


// ---- DEPINU_02_NOV_83_03a4 @ 0069:03a4

int __stdcall16far DEPINU_02_NOV_83_03a4(undefined4 param_1,undefined4 param_2)

{
  char cVar1;
  undefined4 uVar2;
  undefined2 uVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  undefined2 unaff_SS;
  bool bVar7;
  bool bVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined1 local_27;
  int *local_26;
  int local_22;
  undefined1 local_20 [2];
  uint local_1e;
  uint local_1c;
  int local_1a;
  undefined4 local_18;
  int local_14;
  int iStack_12;
  undefined1 local_8 [4];
  
  uVar3 = DAT_0069_0000;
  iVar6 = (int)((ulong)param_2 >> 0x10);
  iVar4 = (int)param_2;
  local_1a = FUN_0069_0002(0,DAT_0069_0000,5,0x53,DAT_0069_0000,iVar4,iVar6);
  if (1 < local_1a) {
    local_1a = FUN_0069_0002(1,uVar3,5,0x58,uVar3,iVar4,iVar6);
  }
  bVar8 = SBORROW2(local_1a,2);
  bVar7 = local_1a + -2 < 0;
  if (local_1a < 2) goto LAB_0069_0460;
  local_22 = 0;
  uVar10 = 0;
  uVar9 = 0;
  do {
    iVar5 = iVar4;
    DEFI10_14_MAY_84_0002
              (CONCAT11((char)((uint)local_20 >> 8),0xff),iVar4,iVar6,local_20,unaff_SS,uVar9,uVar10
              );
    _local_14 = CONCAT22(iVar6,iVar5);
    if (iVar6 == 0 && iVar5 == 0) {
      local_18 = *(undefined4 *)(iVar4 + 2);
      uVar9 = (undefined2)((ulong)local_18 >> 0x10);
      if (local_22 == 0) {
        uVar2 = *(undefined4 *)((int)local_18 + 0x6a);
        iVar4 = OFORMT_017f(0x29,2,uVar3,(int)uVar2,(int)((ulong)uVar2 >> 0x10));
      }
      else {
        local_26 = &local_22;
        local_27 = 2;
        uVar2 = *(undefined4 *)((int)local_18 + 0x6a);
        iVar4 = OFORMT_0922(&local_27,unaff_SS,1,0x28,0x2b,uVar3,(int)uVar2,
                            (int)((ulong)uVar2 >> 0x10));
      }
      return iVar4;
    }
    if ((*(char *)(iVar5 + 5) == '\x03') || (*(char *)(iVar5 + 5) == '\x04')) {
      local_1e = 0;
      local_1c = 1;
LAB_0069_0439:
      if (local_1e < local_1c) {
        local_1a = DEFI09_01_NOV_83_0002
                             (&local_1c,unaff_SS,local_8,unaff_SS,&local_1e,unaff_SS,(int)_local_14,
                              (int)((ulong)_local_14 >> 0x10));
        bVar8 = SBORROW2(local_1a,2);
        bVar7 = local_1a + -2 < 0;
LAB_0069_0460:
        do {
          if (bVar8 != bVar7) goto LAB_0069_04b1;
          cVar1 = *(char *)(local_8._0_2_ + 4);
          if ((cVar1 != '\0') && (cVar1 != '\x04')) goto LAB_0069_0439;
          local_1a = FUN_0069_02b9(local_1e,(int)param_1,(int)((ulong)param_1 >> 0x10),local_8._0_2_
                                   ,local_8._2_2_,(int)_local_14,(int)((ulong)_local_14 >> 0x10),
                                   iVar4,iVar6);
          bVar8 = SBORROW2(local_1a,2);
          bVar7 = local_1a + -2 < 0;
        } while (local_1a < 2);
        if (local_1a != 2) {
          local_1a = DEWR09_20_JAN_84_0002
                               (local_1e,(int)_local_14,(int)((ulong)_local_14 >> 0x10),iVar4,iVar6)
          ;
          bVar8 = SBORROW2(local_1a,2);
          bVar7 = local_1a + -2 < 0;
LAB_0069_04b1:
          if (bVar8 != bVar7) {
            return local_1a;
          }
          local_22 = local_22 + 1;
        }
        goto LAB_0069_0439;
      }
    }
    uVar10 = (undefined2)((ulong)_local_14 >> 0x10);
    uVar9 = (undefined2)_local_14;
  } while( true );
}


