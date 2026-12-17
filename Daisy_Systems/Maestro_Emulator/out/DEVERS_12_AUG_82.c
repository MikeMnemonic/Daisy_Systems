// ---- FUN_00a5_0002 @ 00a5:0002

int FUN_00a5_0002(undefined2 param_1,undefined1 *param_2)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  undefined1 *puVar4;
  int iVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  undefined1 *puVar8;
  int iVar9;
  undefined1 *puVar10;
  int iVar11;
  undefined2 local_22;
  undefined1 local_20;
  undefined2 local_1f;
  undefined2 local_18;
  undefined4 local_16;
  undefined4 local_12;
  undefined1 *local_e;
  int local_c;
  undefined1 *local_a;
  int iStack_8;
  undefined1 local_6 [4];
  
  iVar11 = 0;
  puVar10 = (undefined1 *)0x0;
LAB_00a5_000f:
  iVar5 = (int)((ulong)param_2 >> 0x10);
  puVar4 = (undefined1 *)param_2;
  puVar3 = puVar4;
  DEFI10_14_MAY_84_0002
            (CONCAT11((char)((uint)&local_22 >> 8),6),puVar4,iVar5,&local_22,unaff_SS,puVar10,iVar11
            );
  local_12 = (undefined1 *)CONCAT22(iVar5,puVar3);
  if (iVar5 == 0 && puVar3 == (undefined1 *)0x0) {
    return 2;
  }
  iVar6 = iVar5;
  puVar8 = (undefined1 *)0x0;
  iVar9 = 0;
  puVar10 = puVar3;
  iVar11 = iVar5;
  do {
    DEFI07_31_OCT_83_0002
              (CONCAT11((char)((uint)puVar8 >> 8),0xff),param_1,puVar8,iVar9,puVar10,iVar11);
    local_16 = (undefined1 *)CONCAT22(iVar6,puVar3);
    while( true ) {
      iVar6 = (int)((ulong)local_16 >> 0x10);
      puVar3 = (undefined1 *)local_16;
      puVar10 = (undefined1 *)local_12;
      iVar11 = (int)((ulong)local_12 >> 0x10);
      if (iVar6 == 0 && puVar3 == (undefined1 *)0x0) goto LAB_00a5_000f;
      puVar8 = puVar3;
      iVar9 = iVar6;
      if (*(int *)(puVar3 + 1) == 10) break;
      puVar10 = puVar4;
      DEFI08_31_OCT_83_0002(puVar4,iVar5,local_22);
      _local_a = (undefined1 *)CONCAT22(iVar5,puVar10);
      uVar7 = (undefined2)((ulong)local_16 >> 0x10);
      puVar3 = (undefined1 *)local_16;
      puVar10 = &local_20;
      for (iVar11 = *(int *)(puVar3 + 1); iVar11 != 0; iVar11 = iVar11 + -1) {
        puVar2 = puVar10;
        puVar10 = puVar10 + 1;
        puVar1 = puVar3;
        puVar3 = puVar3 + 1;
        *puVar2 = *puVar1;
      }
      local_1f = 10;
      local_18 = 0xffff;
      iVar11 = (int)((ulong)local_16 >> 0x10);
      puVar10 = (undefined1 *)local_16;
      DEFR08_16_DEC_83_000f
                (local_6,unaff_SS,&local_20,unaff_SS,puVar10,iVar11,(undefined1 *)local_12,
                 (int)((ulong)local_12 >> 0x10),(undefined1 *)_local_a,
                 (int)((ulong)_local_a >> 0x10),puVar4,iVar5);
      if (iVar11 == 0 && puVar10 == (undefined1 *)0x0) {
        return -0x179;
      }
      local_e = puVar10;
      local_c = iVar11;
      iVar11 = DEFR05_27_MAR_84_00cb
                         ((undefined1 *)local_12,(int)((ulong)local_12 >> 0x10),
                          (undefined1 *)_local_a,(int)((ulong)_local_a >> 0x10),puVar4,iVar5);
      if (iVar11 < 0) {
        return iVar11;
      }
      local_12 = (undefined1 *)0x0;
      local_16 = (undefined1 *)0x0;
    }
  } while( true );
}


// ---- FUN_00a5_0117 @ 00a5:0117

int FUN_00a5_0117(int *param_1,undefined4 *param_2,undefined4 *param_3,undefined4 *param_4,
                 undefined4 param_5)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  int iVar3;
  undefined4 uVar4;
  undefined1 *puVar5;
  int iVar6;
  uint uVar7;
  int iVar8;
  int iVar9;
  undefined1 *puVar10;
  undefined1 *puVar11;
  undefined1 *puVar12;
  undefined2 uVar13;
  int iVar14;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined1 local_18 [2];
  undefined4 local_16;
  int local_12;
  undefined2 uStack_10;
  undefined1 local_e [4];
  undefined1 local_a [4];
  undefined1 *local_6;
  int iStack_4;
  
  uVar13 = (undefined2)((ulong)param_5 >> 0x10);
  iVar9 = (int)param_5;
  local_16 = *(undefined4 *)(iVar9 + 2);
  uStack_10 = (undefined2)((ulong)*param_2 >> 0x10);
  local_12 = (int)*param_2;
  if (*(uint *)(local_12 + 1) < *(int *)(local_12 + 0x12) * 2 * *(int *)(local_12 + 0x14) + 0x16U) {
    uVar4 = *(undefined4 *)((int)local_16 + 0x6a);
    uVar7 = GIOL_002d(0x297,unaff_DS,local_18,unaff_SS,0x36,(int)uVar4,(int)((ulong)uVar4 >> 0x10));
    if (0x7fff < uVar7) {
      return -0x14e;
    }
    return -0x1af;
  }
  if (*(int *)(local_12 + 0x12) * 2 * *(int *)(local_12 + 0x14) + 0x16U < *(uint *)(local_12 + 1)) {
    *param_1 = *param_1 + 1;
  }
  uVar7 = SYSL_0087(0,*(int *)(local_12 + 1) + 2,0,local_e,unaff_SS);
  if (uVar7 < 0x8000) {
    puVar5 = (undefined1 *)*param_2;
    puVar10 = (undefined1 *)puVar5;
    iVar14 = local_e._2_2_;
    puVar11 = local_e._0_2_;
    puVar12 = puVar11;
    for (iVar8 = *(int *)(local_12 + 1); iVar8 != 0; iVar8 = iVar8 + -1) {
      puVar2 = puVar12;
      puVar12 = puVar12 + 1;
      puVar1 = puVar10;
      puVar10 = puVar10 + 1;
      *puVar2 = *puVar1;
    }
    iVar8 = *(int *)(puVar11 + 0x12);
    iVar3 = *(int *)(puVar11 + 0x14);
    iVar6 = iVar8 * 2 * iVar3;
    *(int *)(puVar11 + 1) = iVar6 + 0x18;
    *(int *)(puVar11 + 0xf) = iVar6 + 10;
    *(undefined2 *)(puVar11 + iVar8 * iVar3 * 2 + 0x16) = 0xffff;
    DEFR08_16_DEC_83_000f
              (local_a,unaff_SS,puVar11,iVar14,(int)*param_2,(int)((ulong)*param_2 >> 0x10),
               (int)*param_3,(int)((ulong)*param_3 >> 0x10),(int)*param_4,
               (int)((ulong)*param_4 >> 0x10),iVar9,uVar13);
    local_6 = puVar11;
    iStack_4 = iVar14;
    uVar7 = SYSL_0090(local_e._0_2_,local_e._2_2_);
    if (0x7fff < uVar7) {
      return -0x136;
    }
    if (iStack_4 != 0 || local_6 != (undefined1 *)0x0) {
      iVar9 = DEFR05_27_MAR_84_00cb
                        ((int)*param_3,(int)((ulong)*param_3 >> 0x10),(int)*param_4,
                         (int)((ulong)*param_4 >> 0x10),iVar9,uVar13);
      if (iVar9 < 0) {
        return iVar9;
      }
      *(int *)param_4 = local_a._0_2_;
      *(undefined2 *)((int)(undefined4 *)param_4 + 2) = local_a._2_2_;
      *(undefined1 **)param_3 = local_6;
      *(int *)((int)(undefined4 *)param_3 + 2) = iStack_4;
      *(undefined2 *)param_2 = 0;
      *(undefined2 *)((int)(undefined4 *)param_2 + 2) = 0;
      return 2;
    }
  }
  return -0x179;
}


// ---- FUN_00a5_02bf @ 00a5:02bf

int FUN_00a5_02bf(undefined4 param_1,undefined1 *param_2,undefined4 param_3,undefined2 param_4,
                 undefined2 param_5,undefined4 param_6)

{
  char cVar1;
  int iVar2;
  undefined2 unaff_SS;
  uint local_6;
  int iStack_4;
  
  local_6 = 0;
  iStack_4 = 0;
  *param_2 = 0;
  while( true ) {
    while( true ) {
      do {
        iVar2 = iStack_4;
        DEFI07_31_OCT_83_0002(0xff,0xff,local_6,iStack_4,(int)param_3,(int)((ulong)param_3 >> 0x10))
        ;
        if (iVar2 == 0 && local_6 == 0) {
          return 2;
        }
        cVar1 = *(char *)(local_6 + 3);
        iStack_4 = iVar2;
      } while (((cVar1 != '\x03') && (cVar1 != '\a')) && (cVar1 != '\x02'));
      if (*(int *)(local_6 + 0x12) * 2 * *(int *)(local_6 + 0x14) + 0x18 != *(int *)(local_6 + 1))
      break;
      *(undefined2 *)(local_6 + *(int *)(local_6 + 0x14) * *(int *)(local_6 + 0x12) * 2 + 0x16) =
           0xffff;
    }
    iVar2 = FUN_00a5_0117((int)param_1,(int)((ulong)param_1 >> 0x10),&local_6,unaff_SS,&param_3,
                          unaff_SS,&param_4,unaff_SS,(int)param_6,(int)((ulong)param_6 >> 0x10));
    if (iVar2 < 0) break;
    *param_2 = 0xff;
  }
  return iVar2;
}


// ---- FUN_00a5_036e @ 00a5:036e

int FUN_00a5_036e(undefined4 param_1)

{
  int iVar1;
  int iVar2;
  int iVar3;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  char local_17;
  int local_16;
  int local_12;
  undefined2 uStack_10;
  int local_e;
  undefined2 local_c;
  int local_a;
  int iStack_8;
  int local_6;
  int iStack_4;
  
  iVar3 = (int)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  uStack_10 = (undefined2)((ulong)*(undefined4 *)(iVar1 + 2) >> 0x10);
  local_12 = (int)*(undefined4 *)(iVar1 + 2);
  local_e = 0;
  local_6 = 0;
  iStack_4 = 0;
  local_c = 0;
  while( true ) {
    iVar2 = iVar1;
    DEFI10_14_MAY_84_0002
              (CONCAT11((char)((uint)&local_c >> 8),0xff),iVar1,iVar3,&local_c,unaff_SS,local_6,
               iStack_4);
    local_6 = iVar2;
    iStack_4 = iVar3;
    if (iVar3 == 0 && iVar2 == 0) {
      if (local_e != 0) {
        *(undefined1 *)0x0 = 2;
        *(int *)0x1 = (int)&local_e;
        *(undefined2 *)0x3 = unaff_SS;
        OFORMT_0922(0,unaff_DS,1,0x1f,10,unaff_DS,(int)*(undefined4 *)(local_12 + 0x6a),
                    (int)((ulong)*(undefined4 *)(local_12 + 0x6a) >> 0x10));
      }
      return 2;
    }
    iVar2 = iVar1;
    DEFI08_31_OCT_83_0002(iVar1,iVar3,local_c);
    _local_a = CONCAT22(iVar3,iVar2);
    local_16 = FUN_00a5_02bf(&local_e,unaff_SS,&local_17,unaff_SS,local_6,iStack_4,iVar2,iVar3,iVar1
                             ,iVar3);
    if (local_16 < 0) break;
    if (local_17 == -1) {
      local_6 = 0;
      iStack_4 = 0;
    }
  }
  return local_16;
}


// ---- FUN_00a5_0444 @ 00a5:0444

int FUN_00a5_0444(undefined4 param_1)

{
  int iVar1;
  int iVar2;
  int iVar3;
  undefined2 unaff_SS;
  undefined2 local_10;
  int local_e;
  int local_c;
  int local_a;
  int local_8;
  int local_6;
  int iStack_4;
  
  local_6 = 0;
  iStack_4 = 0;
  local_10 = 0;
  while( true ) {
    iVar3 = (int)((ulong)param_1 >> 0x10);
    iVar2 = (int)param_1;
    iVar1 = iVar2;
    DEFI10_14_MAY_84_0002
              (CONCAT11((char)((uint)&local_10 >> 8),0xff),iVar2,iVar3,&local_10,unaff_SS,local_6,
               iStack_4);
    if (iVar3 == 0 && iVar1 == 0) {
      return 2;
    }
    local_6 = iVar1;
    iStack_4 = iVar3;
    iVar1 = DEFR12_12_JUL_83_0002(&local_e,unaff_SS,iVar1,iVar3,iVar2,iVar3);
    if (iVar1 < 0) break;
    if ((((*(int *)(local_6 + 8) != local_e) || (*(int *)(local_6 + 10) != local_c)) ||
        (*(int *)(local_6 + 0xe) != local_8)) || (*(int *)(local_6 + 0xc) != local_a)) {
      *(int *)(local_6 + 8) = local_e;
      *(int *)(local_6 + 10) = local_c;
      *(int *)(local_6 + 0xc) = local_a;
      *(int *)(local_6 + 0xe) = local_8;
    }
  }
  return iVar1;
}


// ---- FUN_00a5_04f2 @ 00a5:04f2

uint FUN_00a5_04f2(undefined4 param_1)

{
  uint uVar1;
  int iVar2;
  int iVar3;
  undefined2 unaff_SS;
  undefined2 local_a;
  undefined1 local_8 [2];
  int local_6;
  int iStack_4;
  
  local_6 = 0;
  iStack_4 = 0;
  local_a = 0;
  do {
    iVar3 = (int)((ulong)param_1 >> 0x10);
    iVar2 = (int)param_1;
    DEFI10_14_MAY_84_0002
              (CONCAT11((char)((uint)local_8 >> 8),0xff),iVar2,iVar3,local_8,unaff_SS,local_6,
               iStack_4);
    if (iVar3 == 0 && iVar2 == 0) {
      return 2;
    }
    local_6 = iVar2;
    iStack_4 = iVar3;
  } while (((*(char *)(iVar2 + 5) != '\x04') && (*(char *)(iVar2 + 5) != '\x03')) ||
          (uVar1 = FUN_00a5_055a(&local_a,unaff_SS,iVar2,iVar3), uVar1 < 0x8000));
  return uVar1;
}


// ---- FUN_00a5_055a @ 00a5:055a

int FUN_00a5_055a(int *param_1,undefined4 param_2)

{
  int iVar1;
  int *piVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  uint local_a;
  uint local_8;
  int *local_6;
  
  local_a = 0;
  local_8 = 2;
  while( true ) {
    if (local_8 <= local_a) {
      return 2;
    }
    uVar3 = (undefined2)((ulong)param_2 >> 0x10);
    iVar1 = DEFI09_01_NOV_83_0002
                      (&local_8,unaff_SS,&local_6,unaff_SS,&local_a,unaff_SS,(int)param_2,uVar3);
    if (iVar1 < 0) break;
    uVar4 = (undefined2)((ulong)local_6 >> 0x10);
    piVar2 = (int *)local_6;
    if ((char)piVar2[2] == '\x01') {
      piVar2[1] = -1;
      *param_1 = *param_1 + 1;
    }
    if (((char)piVar2[2] == '\x03') && (iVar1 = *(int *)((int)param_2 + 3), iVar1 != *local_6)) {
      *local_6 = iVar1;
      *param_1 = *param_1 + 1;
    }
  }
  return iVar1;
}


// ---- DEVERS_12_AUG_82_05d5 @ 00a5:05d5

uint __stdcall16far DEVERS_12_AUG_82_05d5(uint param_1,uint *param_2,undefined4 param_3)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  char local_11;
  uint local_10;
  undefined2 local_c;
  undefined2 local_a;
  int local_8;
  undefined2 uStack_6;
  
  uVar1 = DAT_00a5_0000;
  uVar3 = (undefined2)((ulong)param_3 >> 0x10);
  iVar2 = (int)param_3;
  local_a = (undefined2)((ulong)*(undefined4 *)(iVar2 + 0x1a) >> 0x10);
  local_c = (undefined2)*(undefined4 *)(iVar2 + 0x1a);
  uStack_6 = (undefined2)((ulong)*(undefined4 *)(iVar2 + 2) >> 0x10);
  local_8 = (int)*(undefined4 *)(iVar2 + 2);
  if (*param_2 != param_1) {
    *(undefined1 *)0x0 = 2;
    *(undefined2 *)0x1 = (uint *)param_2;
    *(undefined2 *)0x3 = (int)((ulong)param_2 >> 0x10);
    *(undefined1 *)0x5 = 2;
    *(int *)0x6 = (int)&param_1;
    *(undefined2 *)0x8 = unaff_SS;
    if ((*param_2 == 0) || (param_1 < *param_2)) {
      local_10 = OFORMT_08ca(0,uVar1,2,0x58,0x29,uVar1,(int)*(undefined4 *)(local_8 + 0x6a),
                             (int)((ulong)*(undefined4 *)(local_8 + 0x6a) >> 0x10));
      local_10 = OFORMT_015b(0x4a,0x81,uVar1,(int)*(undefined4 *)(local_8 + 0x6a),
                             (int)((ulong)*(undefined4 *)(local_8 + 0x6a) >> 0x10));
      local_10 = DEHK09_30_MAR_84_0002
                           (&local_11,unaff_SS,0x55,0xcb,uVar1,(int)param_3,
                            (int)((ulong)param_3 >> 0x10));
      if (0x7fff < local_10) {
        return local_10;
      }
      if (local_11 != -1) goto LAB_00a5_071f;
      *param_2 = 0;
    }
    else {
      local_11 = -1;
      local_10 = DECNFG_21_JUN_84_0239(&local_11,unaff_SS,0x242,0x2cd,uVar1,iVar2,uVar3);
      if ((int)local_10 < 3) {
        DEHK07_31_OCT_83_0002(local_10,(int)param_3,(int)((ulong)param_3 >> 0x10));
      }
      if (local_11 != -1) {
        local_10 = OFORMT_08ca(0,uVar1,2,0x57,0x161,uVar1,(int)*(undefined4 *)(local_8 + 0x6a),
                               (int)((ulong)*(undefined4 *)(local_8 + 0x6a) >> 0x10));
        local_10 = DEHK09_30_MAR_84_0002
                             (&local_11,unaff_SS,0x38,0x1b8,uVar1,(int)param_3,
                              (int)((ulong)param_3 >> 0x10));
      }
      if (local_11 != -1) {
LAB_00a5_071f:
        OFORMT_017f(0x41,0x120,uVar1,(int)*(undefined4 *)(local_8 + 0x6a),
                    (int)((ulong)*(undefined4 *)(local_8 + 0x6a) >> 0x10));
        return 0xfe2a;
      }
    }
  }
  return 2;
}


// ---- FUN_00a5_0748 @ 00a5:0748

int FUN_00a5_0748(int param_1,int *param_2,undefined4 param_3)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)param_3 >> 0x10);
  uVar2 = (undefined2)param_3;
  if (param_1 != 3) {
    return -0x1d7;
  }
  if (*param_2 == 0) {
    iVar1 = FUN_00a5_036e(uVar2,uVar3);
    if (iVar1 < 0) {
      return iVar1;
    }
    *param_2 = 1;
  }
  if (*param_2 == 1) {
    iVar1 = FUN_00a5_0444(uVar2,uVar3);
    if (iVar1 < 0) {
      return iVar1;
    }
    iVar1 = FUN_00a5_04f2(uVar2,uVar3);
    if (iVar1 < 0) {
      return iVar1;
    }
    *param_2 = 2;
  }
  if (*param_2 == 2) {
    iVar1 = DECLIB_27_DEC_84_099a(uVar2,uVar3);
    if (iVar1 < 0) {
      return iVar1;
    }
    *param_2 = 3;
  }
  return 2;
}


// ---- FUN_00a5_07f1 @ 00a5:07f1

int FUN_00a5_07f1(int param_1,int *param_2,undefined4 param_3)

{
  int iVar1;
  undefined2 uVar2;
  
  if (param_1 == 3) {
    uVar2 = (undefined2)((ulong)param_3 >> 0x10);
    if (*param_2 != 3) {
      iVar1 = FUN_00a5_0002(CONCAT11((char)((uint)*param_2 >> 8),9),(int)param_3,uVar2);
      if (iVar1 < 0) {
        return iVar1;
      }
      *param_2 = 3;
    }
    iVar1 = FUN_00a5_0002(10,(int)param_3,uVar2);
  }
  else {
    iVar1 = -0x1d7;
  }
  return iVar1;
}


// ---- DEVERS_12_AUG_82_0854 @ 00a5:0854

void __stdcall16far DEVERS_12_AUG_82_0854(undefined4 param_1)

{
  DEVERS_12_AUG_82_086c((int)param_1,(int)((ulong)param_1 >> 0x10));
  return;
}


// ---- DEVERS_12_AUG_82_086c @ 00a5:086c

uint __stdcall16far DEVERS_12_AUG_82_086c(undefined4 param_1)

{
  undefined4 uVar1;
  undefined2 uVar2;
  uint uVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  int local_10;
  int local_e;
  undefined4 local_c;
  char *local_8;
  
  uVar2 = DAT_00a5_0000;
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  local_c = *(undefined4 *)(iVar4 + 0x1a);
  local_8 = (char *)*(undefined4 *)(iVar4 + 2);
  local_e = *(int *)((int)local_c + 0x21);
  local_10 = 3;
  uVar3 = DEVERS_12_AUG_82_05d5(3,&local_e,unaff_SS,iVar4,uVar5);
  if (uVar3 < 0x8000) {
    *(undefined1 *)0x0 = 2;
    *(int *)0x1 = (int)&local_e;
    *(undefined2 *)0x3 = unaff_SS;
    *(undefined1 *)0x5 = 2;
    *(int *)0x6 = (int)&local_10;
    *(undefined2 *)0x8 = unaff_SS;
    if (local_e != local_10) {
      OFORMT_0922(0,uVar2,2,0x57,0x1f0,uVar2,(int)*(undefined4 *)((char *)local_8 + 0x6a),
                  (int)((ulong)*(undefined4 *)((char *)local_8 + 0x6a) >> 0x10));
    }
    if (*local_8 == -1) {
      uVar3 = FUN_00a5_0748(3,&local_e,unaff_SS,iVar4,uVar5);
    }
    else {
      uVar3 = FUN_00a5_07f1(3,&local_e,unaff_SS,iVar4,uVar5);
    }
    uVar5 = (undefined2)((ulong)local_8 >> 0x10);
    if (*(int *)((int)local_c + 0x21) != local_e) {
      ((char *)local_8)[5] = -1;
    }
    if (local_e != local_10) {
      uVar1 = *(undefined4 *)((char *)local_8 + 0x6a);
      OFORMT_0922(0,uVar2,1,0x50,0x247,uVar2,(int)uVar1,(int)((ulong)uVar1 >> 0x10));
    }
    *(int *)((int)local_c + 0x21) = local_e;
  }
  return uVar3;
}


