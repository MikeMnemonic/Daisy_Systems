// ---- DSHMOD_18_JAN_85_0002 @ 00bd:0002

undefined2 __stdcall16far DSHMOD_18_JAN_85_0002(void)

{
  return 2;
}


// ---- DSHMOD_18_JAN_85_0013 @ 00bd:0013

undefined2 __stdcall16far DSHMOD_18_JAN_85_0013(void)

{
  return 2;
}


// ---- FUN_00bd_0024 @ 00bd:0024

uint FUN_00bd_0024(byte param_1,undefined4 param_2)

{
  char cVar1;
  uint uVar2;
  byte bVar3;
  char in_DL;
  int iVar4;
  undefined2 uVar5;
  undefined2 unaff_DS;
  bool bVar6;
  bool bVar7;
  
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  iVar4 = (int)param_2;
  bVar6 = *(int *)(iVar4 + 1) == 0;
  do {
    bVar7 = true;
    if (bVar6) goto LAB_00bd_007d;
    bVar3 = *(byte *)(iVar4 + 5);
    bVar6 = true;
  } while (bVar3 == 0);
  bVar6 = bVar3 < 7;
  bVar7 = bVar3 == 7;
  if (bVar3 < 8) {
    if (param_1 == 0) {
      return 0xff;
    }
    bVar6 = param_1 < 3;
    bVar7 = param_1 == 3;
  }
  if (!bVar6 && !bVar7) {
    return 0;
  }
  if (param_1 != 1) {
    if (param_1 == 2) {
      uVar2 = *(uint *)((int)*(undefined4 *)0x4 + 2);
      bVar3 = *(byte *)(iVar4 + 5);
    }
    else {
      bVar3 = *(byte *)(iVar4 + 5);
      if (bVar3 == 6) {
        cVar1 = *(char *)(iVar4 + *(int *)(iVar4 + 1) + 4);
        if (cVar1 == '\x03') {
          return 0xff;
        }
        if (cVar1 == '\x04') {
          return 0xff;
        }
        return 0;
      }
      uVar2 = *(uint *)((int)*(undefined4 *)0x4 + (uint)(byte)(param_1 - 1) * 2);
    }
    return uVar2 >> (bVar3 & 0x1f);
  }
  if (*(char *)(iVar4 + 5) == '\x06') {
    in_DL = *(char *)(iVar4 + *(int *)(iVar4 + 1) + 4);
    bVar7 = in_DL == '\x03';
LAB_00bd_007d:
    if (bVar7) {
      return 0;
    }
    if (in_DL == '\x04') {
      return 0;
    }
  }
  return 0xff;
}


// ---- FUN_00bd_00f8 @ 00bd:00f8

uint FUN_00bd_00f8(uint param_1,undefined4 param_2,undefined4 param_3)

{
  int iVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  uint local_4;
  
  local_4 = 0;
  while( true ) {
    if (param_1 <= local_4) {
      return local_4 & 0xff00;
    }
    iVar1 = local_4 * 8;
    uVar4 = (undefined2)((ulong)param_3 >> 0x10);
    iVar2 = (int)param_3;
    uVar5 = (undefined2)((ulong)param_2 >> 0x10);
    iVar3 = (int)param_2;
    if ((((*(uint *)(iVar2 + 8) < *(uint *)(iVar3 + iVar1 + 4)) &&
         (*(uint *)(iVar3 + iVar1) <= *(uint *)(iVar2 + 8) + *(int *)(iVar2 + 0xe))) &&
        (*(uint *)(iVar2 + 10) < *(uint *)(iVar3 + iVar1 + 6))) &&
       (*(uint *)(iVar3 + iVar1 + 2) <= *(uint *)(iVar2 + 10) + *(int *)(iVar2 + 0xc))) break;
    local_4 = local_4 + 1;
  }
  return CONCAT11((char)((uint)iVar1 >> 8),0xff);
}


// ---- FUN_00bd_015f @ 00bd:015f

undefined2 FUN_00bd_015f(uint param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  int iVar1;
  char cVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  uint local_c;
  int local_a;
  int local_8;
  uint local_6;
  uint local_4;
  
  cVar2 = DSHRDR_22_MAR_84_0002
                    (&local_a,unaff_SS,&local_6,unaff_SS,(int)param_3,(int)((ulong)param_3 >> 0x10),
                     (int)param_4,(int)((ulong)param_4 >> 0x10));
  if (cVar2 == '\0') {
LAB_00bd_01c2:
    uVar4 = 0xff;
  }
  else {
    for (local_c = 0; local_c < param_1; local_c = local_c + 1) {
      iVar1 = local_c * 8;
      uVar4 = (undefined2)((ulong)param_2 >> 0x10);
      iVar3 = (int)param_2;
      if ((((local_6 < *(uint *)(iVar3 + iVar1 + 4)) && (*(uint *)(iVar3 + iVar1) <= local_a + 1U))
          && (local_4 < *(uint *)(iVar3 + iVar1 + 6))) &&
         (*(uint *)(iVar3 + iVar1 + 2) <= local_8 + 1U)) goto LAB_00bd_01c2;
    }
    uVar4 = 0;
  }
  return uVar4;
}


// ---- FUN_00bd_01d3 @ 00bd:01d3

uint FUN_00bd_01d3(uint *param_1,undefined2 param_2,undefined4 param_3,undefined2 param_4,
                  undefined4 param_5,undefined2 param_6,uint param_7,undefined4 param_8,
                  undefined4 param_9,undefined4 param_10)

{
  undefined2 *puVar1;
  uint uVar2;
  bool bVar3;
  undefined2 *puVar4;
  uint uVar5;
  int iVar6;
  undefined2 uVar7;
  int iVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 unaff_SS;
  undefined1 uVar11;
  undefined1 local_16;
  uint local_12;
  char *local_10;
  uint local_c;
  undefined2 *local_a;
  undefined4 local_6;
  
  uVar7 = (undefined2)((ulong)param_10 >> 0x10);
  iVar6 = (int)param_10;
  local_6 = *(undefined4 *)(iVar6 + 0x7d);
  local_a = (undefined2 *)*(undefined4 *)(iVar6 + 0x81);
  puVar4 = (undefined2 *)local_a;
  uVar2 = *(uint *)(iVar6 + 0x7b);
  for (uVar5 = uVar2; uVar5 != 0; uVar5 = uVar5 - 1) {
    puVar1 = puVar4;
    puVar4 = puVar4 + 1;
    *puVar1 = 0xffff;
  }
  local_12 = 0;
  local_c = 0;
  do {
    if ((param_7 <= local_c) || (uVar2 <= local_12)) goto LAB_00bd_034e;
    bVar3 = true;
    iVar8 = (int)((ulong)param_5 >> 0x10);
    if ((iVar8 != 0 || (int)param_5 != 0) && (*(char *)((int)param_5 + local_c) != (char)param_4)) {
      bVar3 = false;
    }
    if ((bVar3) &&
       (local_10 = (char *)*(undefined4 *)((int)param_9 + local_c * 4),
       (int)((ulong)local_10 >> 0x10) != 0 || (char *)local_10 != (char *)0x0)) {
      uVar5 = DSHMOD_18_JAN_85_0002(1,&local_10,unaff_SS,param_4,iVar6,uVar7);
      if (0x7fff < uVar5) goto LAB_00bd_034e;
      uVar9 = (undefined2)((ulong)local_10 >> 0x10);
      uVar11 = 0;
      uVar10 = (undefined2)((ulong)param_3 >> 0x10);
      if (*local_10 == '\x04') {
        local_16 = FUN_00bd_0024(param_6,(char *)local_10,uVar9);
        uVar11 = ((CONCAT11(uVar11,local_16) >> 1 | CONCAT11(uVar11,local_16) << 8) & 0x100) != 0;
        if ((bool)uVar11) {
          local_16 = FUN_00bd_00f8(param_2,(int)param_3,uVar10,(char *)local_10,
                                   (int)((ulong)local_10 >> 0x10));
        }
      }
      else {
        uVar11 = 0;
        if (*local_10 == '\x01') {
          local_16 = FUN_00bd_015f(param_2,(int)param_3,uVar10,(char *)local_10,uVar9,iVar6,uVar7);
        }
        else if ((*local_10 == '\x05') || (uVar11 = 0, *local_10 == '\x06')) {
          uVar11 = 0;
          local_16 = 0xff;
        }
        else {
          local_16 = 0;
        }
      }
      if (((CONCAT11(uVar11,local_16) >> 1 | CONCAT11(uVar11,local_16) << 8) & 0x100) == 0) {
        uVar5 = DSHMOD_18_JAN_85_0013(1,&local_10,unaff_SS,param_4,iVar6,uVar7);
        if (0x7fff < uVar5) {
          local_c = local_c + 1;
LAB_00bd_034e:
          *param_1 = local_c;
          return local_12;
        }
      }
      else {
        uVar9 = (undefined2)((ulong)local_6 >> 0x10);
        *(undefined2 *)((int)local_6 + local_12 * 4) = (char *)local_10;
        *(undefined2 *)((int)local_6 + local_12 * 4 + 2) = (int)((ulong)local_10 >> 0x10);
        iVar8 = (int)((ulong)param_8 >> 0x10);
        if (iVar8 != 0 || (int)param_8 != 0) {
          ((undefined2 *)local_a)[local_12] = *(undefined2 *)((int)param_8 + local_c * 2);
        }
        local_12 = local_12 + 1;
      }
    }
    local_c = local_c + 1;
  } while( true );
}


// ---- FUN_00bd_035d @ 00bd:035d

uint FUN_00bd_035d(char param_1,undefined2 param_2,undefined4 param_3,undefined2 param_4,
                  undefined4 param_5,undefined2 param_6,int param_7,undefined4 param_8,
                  undefined4 param_9,undefined4 param_10)

{
  int iVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  int iVar7;
  int iVar8;
  undefined2 uVar9;
  undefined2 unaff_SS;
  uint local_16;
  int local_14;
  int iStack_12;
  undefined2 local_10;
  undefined2 uStack_e;
  int local_c;
  int iStack_a;
  int local_8;
  int local_6;
  int local_4;
  
  local_8 = 0;
  uVar5 = (undefined2)((ulong)param_10 >> 0x10);
  iVar1 = (int)param_10;
  uVar6 = (undefined2)((ulong)param_9 >> 0x10);
  iVar7 = (int)((ulong)param_8 >> 0x10);
  iVar2 = (int)param_8;
  iVar8 = (int)((ulong)param_5 >> 0x10);
  iVar3 = (int)param_5;
  uVar9 = (undefined2)((ulong)param_3 >> 0x10);
  uVar4 = (undefined2)param_3;
  local_6 = FUN_00bd_01d3(&local_4,unaff_SS,param_2,uVar4,uVar9,param_4,iVar3,iVar8,param_6,param_7,
                          iVar2,iVar7,(int)param_9,uVar6,iVar1,uVar5);
  local_c = 0;
  iStack_a = 0;
  if (iVar7 == 0 && iVar2 == 0) {
    local_10 = 0;
    uStack_e = 0;
  }
  else {
    uStack_e = (undefined2)((ulong)*(undefined4 *)(iVar1 + 0x81) >> 0x10);
    local_10 = (undefined2)*(undefined4 *)(iVar1 + 0x81);
  }
  while( true ) {
    if (local_6 == 0) {
      return 2;
    }
    if (param_1 == '\0') {
      local_16 = DSHDSP_28_APR_84_0afa
                           ((int)*(undefined4 *)(iVar1 + 0x85),
                            (int)((ulong)*(undefined4 *)(iVar1 + 0x85) >> 0x10),param_2,uVar4,uVar9,
                            local_6,local_10,uStack_e,(int)*(undefined4 *)(iVar1 + 0x7d),
                            (int)((ulong)*(undefined4 *)(iVar1 + 0x7d) >> 0x10));
    }
    else {
      local_16 = DSHDSP_28_APR_84_094c
                           ((int)*(undefined4 *)(iVar1 + 0x85),
                            (int)((ulong)*(undefined4 *)(iVar1 + 0x85) >> 0x10),param_2,uVar4,uVar9,
                            local_6,local_10,uStack_e,(int)*(undefined4 *)(iVar1 + 0x7d),
                            (int)((ulong)*(undefined4 *)(iVar1 + 0x7d) >> 0x10));
    }
    if (1 < (int)local_16) {
      local_16 = DSHMOD_18_JAN_85_0013
                           (local_4,(int)*(undefined4 *)(iVar1 + 0x7d),
                            (int)((ulong)*(undefined4 *)(iVar1 + 0x7d) >> 0x10),param_4,iVar1,uVar5)
      ;
    }
    if (0x7fff < local_16) break;
    local_8 = local_4 + local_8;
    if (iVar7 != 0 || iVar2 != 0) {
      local_c = iVar2 + local_8 * 2;
      iStack_a = iVar7;
    }
    if (iVar8 == 0 && iVar3 == 0) {
      local_14 = 0;
      iStack_12 = 0;
    }
    else {
      local_14 = iVar3 + local_8;
      iStack_12 = iVar8;
    }
    local_6 = FUN_00bd_01d3(&local_4,unaff_SS,param_2,uVar4,uVar9,param_4,local_14,iStack_12,param_6
                            ,param_7 - local_8,local_c,iStack_a,(int)param_9 + local_8 * 4,uVar6,
                            iVar1,uVar5);
  }
  return local_16;
}


// ---- DSHMOD_18_JAN_85_04df @ 00bd:04df

int __stdcall16far
DSHMOD_18_JAN_85_04df(uint param_1,uint param_2,undefined4 param_3,uint param_4,undefined4 param_5)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  undefined1 *puVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 unaff_SS;
  int local_18;
  uint local_16;
  undefined1 local_14 [8];
  int local_c;
  undefined2 local_a;
  undefined1 local_8 [4];
  
  uVar3 = SYSL_0087(0,param_4 << 1,0,local_8,unaff_SS);
  if (uVar3 < 0x8000) {
    uVar8 = (undefined2)((ulong)param_5 >> 0x10);
    iVar5 = (int)param_5;
    uVar9 = (undefined2)((ulong)param_3 >> 0x10);
    iVar6 = (int)param_3;
    local_18 = DSHTAB_28_MAR_84_07ee
                         (param_1,local_8._0_2_,local_8._2_2_,iVar6,uVar9,param_4,iVar5,uVar8);
    if (1 < local_18) {
      if (*(char *)(iVar5 + 0x32) == -1) {
        local_a = (undefined2)((ulong)*(undefined4 *)(iVar5 + 0x85) >> 0x10);
        local_c = (int)*(undefined4 *)(iVar5 + 0x85);
        *(undefined1 *)(local_c + 3) = 0xff;
        *(uint *)(local_c + 8) = param_2;
        *(undefined1 *)(local_c + 0x24) = (undefined1)param_1;
        local_18 = FUN_00bd_035d(param_2 & 0xff00,1,iVar5 + 0x22,uVar8,0x80,0,0,param_2 & 0xff00,
                                 param_4,local_8._0_2_,local_8._2_2_,iVar6,uVar9,iVar5,uVar8);
      }
      else {
        puVar7 = local_14;
        for (iVar4 = 8; iVar4 != 0; iVar4 = iVar4 + -1) {
          puVar1 = puVar7;
          puVar7 = puVar7 + 1;
          *puVar1 = 0;
        }
        for (local_16 = 0; local_16 < param_4; local_16 = local_16 + 1) {
          if (*(int *)(local_8._0_2_ + local_16 * 2) != -1) {
            uVar2 = *(undefined4 *)(iVar6 + local_16 * 4);
            DSHRDR_22_MAR_84_005e
                      (local_14,unaff_SS,param_1 & 0xff,(int)uVar2,(int)((ulong)uVar2 >> 0x10),iVar5
                       ,uVar8);
          }
        }
        DSHRDR_22_MAR_84_019c(local_14,unaff_SS,iVar5,uVar8);
      }
    }
    uVar3 = SYSL_0090(local_8._0_2_,local_8._2_2_);
    if ((0x7fff < uVar3) && (1 < local_18)) {
      local_18 = -0x10a;
    }
    if ((*(int *)(iVar5 + 0x75) == 0) && (iVar5 = DSHGLB_17_JAN_84_0002(iVar5,uVar8), 1 < local_18))
    {
      local_18 = iVar5;
    }
  }
  else {
    local_18 = -0x109;
  }
  return local_18;
}


// ---- DSHMOD_18_JAN_85_0630 @ 00bd:0630

int __stdcall16far
DSHMOD_18_JAN_85_0630
          (undefined1 param_1,uint param_2,undefined4 param_3,int param_4,undefined4 param_5)

{
  uint uVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  int local_e;
  undefined1 local_8 [4];
  
  uVar1 = SYSL_0087(0,param_4 << 1,0,local_8,unaff_SS);
  if (uVar1 < 0x8000) {
    uVar5 = (undefined2)((ulong)param_5 >> 0x10);
    iVar3 = (int)param_5;
    uVar6 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 0x85) >> 0x10);
    iVar2 = (int)*(undefined4 *)(iVar3 + 0x85);
    *(undefined1 *)(iVar2 + 3) = *(undefined1 *)(iVar3 + 0x32);
    param_2 = ~*(uint *)(iVar3 + 0x16) & param_2;
    *(uint *)(iVar2 + 8) = param_2;
    *(undefined1 *)(iVar2 + 0x24) = param_1;
    uVar7 = (undefined2)((ulong)param_3 >> 0x10);
    uVar4 = (undefined2)param_3;
    local_e = DSHTAB_28_MAR_84_0710
                        (CONCAT11((char)(param_2 >> 8),param_1),local_8._0_2_,local_8._2_2_,uVar4,
                         uVar7,param_4,iVar3,uVar5);
    if ((1 < local_e) && (*(int *)(iVar2 + 8) != 0)) {
      local_e = FUN_00bd_035d(0xff,1,iVar3 + 0x22,uVar5,CONCAT11(local_8[1],0x80),0,0,
                              (uint)local_8[1] << 8,param_4,local_8._0_2_,local_8._2_2_,uVar4,uVar7,
                              iVar3,uVar5);
    }
    if ((1 < local_e) && (*(int *)(iVar3 + 0x16) != 0)) {
      *(int *)(iVar2 + 8) = *(int *)(iVar3 + 0x16);
      local_e = FUN_00bd_035d(0xff,1,iVar3 + 0x22,uVar5,CONCAT11(local_8[1],0x80),0,0,
                              (uint)local_8[1] << 8,param_4,local_8._0_2_,local_8._2_2_,uVar4,uVar7,
                              iVar3,uVar5);
    }
    uVar1 = SYSL_0090(local_8._0_2_,local_8._2_2_);
    if ((0x7fff < uVar1) && (1 < local_e)) {
      local_e = -0x10a;
    }
  }
  else {
    local_e = -0x109;
  }
  return local_e;
}


// ---- DSHMOD_18_JAN_85_0768 @ 00bd:0768

int __stdcall16far DSHMOD_18_JAN_85_0768(undefined2 param_1,undefined4 param_2,undefined4 param_3)

{
  uint uVar1;
  int iVar2;
  undefined1 uVar3;
  byte extraout_DH;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 unaff_SS;
  int local_16;
  uint local_14;
  undefined1 local_e [4];
  undefined2 local_a;
  undefined2 uStack_8;
  int local_6;
  
  uVar6 = (undefined2)((ulong)param_3 >> 0x10);
  iVar4 = (int)param_3;
  local_6 = *(int *)(iVar4 + 0x75);
  if (local_6 == 0) {
    local_16 = 2;
  }
  else {
    uStack_8 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0x65) >> 0x10);
    local_a = (undefined2)*(undefined4 *)(iVar4 + 0x65);
    uVar1 = SYSL_0087(0,local_6 << 1,0,local_e,unaff_SS);
    if (uVar1 < 0x8000) {
      local_14 = 0;
      do {
        if (local_6 - 1U < local_14) break;
        *(uint *)(local_e._0_2_ + local_14 * 2) = local_14;
        local_14 = local_14 + 1;
      } while (local_14 != 0);
      uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0x85) >> 0x10);
      iVar2 = (int)*(undefined4 *)(iVar4 + 0x85);
      *(undefined1 *)(iVar2 + 3) = *(undefined1 *)(iVar4 + 0x32);
      uVar1 = ~*(uint *)(iVar4 + 0x16) & 0x7ffe;
      *(uint *)(iVar2 + 8) = uVar1;
      uVar3 = (undefined1)(uVar1 >> 8);
      *(undefined1 *)(iVar2 + 0x24) = 0x80;
      uVar5 = (undefined2)param_2;
      uVar8 = (undefined2)((ulong)param_2 >> 0x10);
      if (uVar1 != 0) {
        local_16 = FUN_00bd_035d(CONCAT11(uVar3,0xff),param_1,uVar5,uVar8,CONCAT11(uVar3,0x80),
                                 (int)*(undefined4 *)(iVar4 + 0x69),
                                 (int)((ulong)*(undefined4 *)(iVar4 + 0x69) >> 0x10),
                                 (uint)extraout_DH << 8,local_6,local_e._0_2_,local_e._2_2_,local_a,
                                 uStack_8,iVar4,uVar6);
      }
      if (1 < local_16) {
        if (*(int *)(iVar4 + 0x16) != 0) {
          *(int *)(iVar2 + 8) = *(int *)(iVar4 + 0x16);
          local_16 = FUN_00bd_035d(0xff,param_1,uVar5,uVar8,*(undefined2 *)(iVar2 + 0x24),
                                   (int)*(undefined4 *)(iVar4 + 0x69),
                                   (int)((ulong)*(undefined4 *)(iVar4 + 0x69) >> 0x10),
                                   (uint)local_e[1] << 8,local_6,local_e._0_2_,local_e._2_2_,local_a
                                   ,uStack_8,iVar4,uVar6);
        }
      }
      *(undefined1 *)(iVar2 + 0x24) = 0x81;
      if ((1 < local_16) && (*(int *)(iVar2 + 8) != 0)) {
        local_16 = FUN_00bd_035d(0xff,param_1,uVar5,uVar8,0x81,(int)*(undefined4 *)(iVar4 + 0x69),
                                 (int)((ulong)*(undefined4 *)(iVar4 + 0x69) >> 0x10),
                                 (uint)local_e[1] << 8,local_6,local_e._0_2_,local_e._2_2_,local_a,
                                 uStack_8,iVar4,uVar6);
      }
      if ((1 < local_16) && (*(int *)(iVar4 + 0x16) != 0)) {
        *(int *)(iVar2 + 8) = *(int *)(iVar4 + 0x16);
        local_16 = FUN_00bd_035d(0xff,param_1,uVar5,uVar8,*(undefined2 *)(iVar2 + 0x24),
                                 (int)*(undefined4 *)(iVar4 + 0x69),
                                 (int)((ulong)*(undefined4 *)(iVar4 + 0x69) >> 0x10),
                                 (uint)local_e[1] << 8,local_6,local_e._0_2_,local_e._2_2_,local_a,
                                 uStack_8,iVar4,uVar6);
      }
      uVar1 = SYSL_0090(local_e._0_2_,local_e._2_2_);
      if ((0x7fff < uVar1) && (1 < local_16)) {
        local_16 = -0x10a;
      }
    }
    else {
      local_16 = -0x109;
    }
  }
  return local_16;
}


// ---- DSHMOD_18_JAN_85_094d @ 00bd:094d

uint __stdcall16far DSHMOD_18_JAN_85_094d(undefined4 param_1)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  uint uVar3;
  int iVar4;
  byte extraout_DH;
  int iVar5;
  undefined1 *puVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 unaff_SS;
  uint local_22;
  undefined1 local_20 [8];
  int local_18;
  undefined2 uStack_16;
  uint local_14;
  undefined4 local_12;
  undefined1 local_e [4];
  int local_a;
  undefined2 uStack_8;
  uint local_6;
  
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  local_6 = *(uint *)(iVar5 + 0x75);
  if (local_6 == 0) {
    uVar3 = DSHGLB_17_JAN_84_0002(iVar5,uVar7);
    return uVar3;
  }
  uStack_8 = (undefined2)((ulong)*(undefined4 *)(iVar5 + 0x65) >> 0x10);
  local_a = (int)*(undefined4 *)(iVar5 + 0x65);
  uStack_16 = (undefined2)((ulong)*(undefined4 *)(iVar5 + 0x69) >> 0x10);
  local_18 = (int)*(undefined4 *)(iVar5 + 0x69);
  if ((*(byte *)(iVar5 + 0x32) & 1) == 0) {
    puVar6 = local_20;
    for (iVar4 = 8; iVar4 != 0; iVar4 = iVar4 + -1) {
      puVar1 = puVar6;
      puVar6 = puVar6 + 1;
      *puVar1 = 0;
    }
    for (local_14 = 0; local_14 < local_6; local_14 = local_14 + 1) {
      if (*(char *)(local_18 + local_14) != -1) {
        uVar2 = *(undefined4 *)(local_a + local_14 * 4);
        DSHRDR_22_MAR_84_005e
                  (local_20,unaff_SS,*(char *)(local_18 + local_14),(int)uVar2,
                   (int)((ulong)uVar2 >> 0x10),iVar5,uVar7);
      }
    }
  }
  else {
    uVar3 = SYSL_0087(0,local_6 << 1,0,local_e,unaff_SS);
    if (0x7fff < uVar3) {
      return 0xfef7;
    }
    local_14 = 0;
    do {
      uVar3 = local_14;
      if (local_6 - 1 < local_14) break;
      uVar3 = local_14 * 2;
      *(uint *)(local_e._0_2_ + uVar3) = local_14;
      local_14 = local_14 + 1;
    } while (local_14 != 0);
    local_12 = *(undefined4 *)(iVar5 + 0x85);
    uVar8 = (undefined2)((ulong)local_12 >> 0x10);
    iVar4 = (int)local_12;
    *(undefined1 *)(iVar4 + 3) = *(undefined1 *)(iVar5 + 0x32);
    *(undefined2 *)(iVar4 + 8) = 0x7ffe;
    *(undefined1 *)(iVar4 + 0x24) = 0x81;
    local_22 = FUN_00bd_035d(uVar3 & 0xff00,1,iVar5 + 0x22,uVar7,
                             CONCAT11((char)((ulong)local_12 >> 8),0x81),local_18,uStack_16,
                             uVar3 & 0xff00,local_6,local_e._0_2_,local_e._2_2_,local_a,uStack_8,
                             iVar5,uVar7);
    *(undefined1 *)((int)local_12 + 0x24) = 0x80;
    if (1 < (int)local_22) {
      local_22 = FUN_00bd_035d((uint)extraout_DH << 8,1,iVar5 + 0x22,uVar7,0x80,local_18,uStack_16,
                               (uint)extraout_DH << 8,local_6,local_e._0_2_,local_e._2_2_,local_a,
                               uStack_8,iVar5,uVar7);
    }
    uVar3 = SYSL_0090(local_e._0_2_,local_e._2_2_);
    if ((0x7fff < uVar3) && (1 < (int)local_22)) {
      local_22 = 0xfef6;
    }
    if (0x7fff < local_22) {
      return local_22;
    }
  }
  uVar3 = DSHTAB_28_MAR_84_0277(0x80,0,iVar5,uVar7);
  if (-1 < (int)uVar3) {
    if (*(char *)(iVar5 + 0x32) == '\0') {
      DSHRDR_22_MAR_84_019c(local_20,unaff_SS,iVar5,uVar7);
    }
    uVar3 = DSHGLB_17_JAN_84_0002(iVar5,uVar7);
    if (-1 < (int)uVar3) {
      uVar3 = 2;
    }
  }
  return uVar3;
}


// ---- DSHMOD_18_JAN_85_0b2c @ 00bd:0b2c

int __stdcall16far
DSHMOD_18_JAN_85_0b2c
          (undefined1 param_1,undefined2 param_2,undefined4 param_3,uint param_4,undefined4 param_5)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  undefined1 *puVar7;
  undefined2 uVar8;
  undefined2 unaff_SS;
  uint local_16;
  undefined1 local_14 [12];
  undefined1 local_8 [4];
  
  uVar3 = SYSL_0087(0,param_4 << 2,0,local_8,unaff_SS);
  if (uVar3 < 0x8000) {
    uVar8 = (undefined2)((ulong)param_5 >> 0x10);
    uVar6 = (undefined2)param_5;
    iVar4 = DSHTAB_28_MAR_84_09bf
                      ((int)param_3,(int)((ulong)param_3 >> 0x10),local_8._0_2_,local_8._2_2_,
                       param_4,uVar6,uVar8);
    if (1 < iVar4) {
      puVar7 = local_14;
      for (iVar5 = 8; iVar5 != 0; iVar5 = iVar5 + -1) {
        puVar1 = puVar7;
        puVar7 = puVar7 + 1;
        *puVar1 = 0;
      }
      for (local_16 = 0; local_16 < param_4; local_16 = local_16 + 1) {
        uVar2 = *(undefined4 *)(local_8._0_2_ + local_16 * 4);
        if ((int)((ulong)uVar2 >> 0x10) != 0 || (int)uVar2 != 0) {
          uVar2 = *(undefined4 *)(local_8._0_2_ + local_16 * 4);
          DSHRDR_22_MAR_84_005e
                    (local_14,unaff_SS,param_1,(int)uVar2,(int)((ulong)uVar2 >> 0x10),uVar6,uVar8);
        }
      }
      DSHRDR_22_MAR_84_019c(local_14,unaff_SS,uVar6,uVar8);
    }
    uVar3 = SYSL_0090(local_8._0_2_,local_8._2_2_);
    if ((0x7fff < uVar3) && (1 < iVar4)) {
      iVar4 = -0x10a;
    }
  }
  else {
    iVar4 = -0x109;
  }
  return iVar4;
}


// ---- DSHMOD_18_JAN_85_0bfd @ 00bd:0bfd

int __stdcall16far
DSHMOD_18_JAN_85_0bfd(uint param_1,uint param_2,undefined4 param_3,int param_4,undefined4 param_5)

{
  undefined4 uVar1;
  uint uVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  int local_e;
  undefined1 local_8 [4];
  
  uVar2 = SYSL_0087(0,param_4 << 2,0,local_8,unaff_SS);
  if (uVar2 < 0x8000) {
    uVar5 = (undefined2)((ulong)param_5 >> 0x10);
    iVar4 = (int)param_5;
    local_e = DSHTAB_28_MAR_84_08b5
                        (param_1,(int)param_3,(int)((ulong)param_3 >> 0x10),local_8._0_2_,
                         local_8._2_2_,param_4,iVar4,uVar5);
    uVar1 = *(undefined4 *)(iVar4 + 0x85);
    uVar6 = (undefined2)((ulong)uVar1 >> 0x10);
    iVar3 = (int)uVar1;
    *(undefined1 *)(iVar3 + 3) = 0;
    param_2 = ~*(uint *)(iVar4 + 0x16) & param_2;
    *(uint *)(iVar3 + 8) = param_2;
    *(undefined1 *)(iVar3 + 0x24) = (undefined1)param_1;
    if ((1 < local_e) && (param_2 != 0)) {
      local_e = FUN_00bd_035d(0xff,1,iVar4 + 0x22,uVar5,param_1 & 0xff,0,0,
                              (uint)(byte)((ulong)uVar1 >> 8) << 8,param_4,0,0,local_8._0_2_,
                              local_8._2_2_,iVar4,uVar5);
    }
    if ((1 < local_e) && (*(int *)(iVar4 + 0x16) != 0)) {
      *(int *)(iVar3 + 8) = *(int *)(iVar4 + 0x16);
      local_e = FUN_00bd_035d(0xff,1,iVar4 + 0x22,uVar5,*(undefined2 *)(iVar3 + 0x24),0,0,
                              (uint)local_8[1] << 8,param_4,0,0,local_8._0_2_,local_8._2_2_,iVar4,
                              uVar5);
    }
    uVar2 = SYSL_0090(local_8._0_2_,local_8._2_2_);
    if ((0x7fff < uVar2) && (1 < local_e)) {
      local_e = -0x10a;
    }
  }
  else {
    local_e = -0x109;
  }
  return local_e;
}


// ---- DSHMOD_18_JAN_85_0d27 @ 00bd:0d27

int __stdcall16far DSHMOD_18_JAN_85_0d27(undefined2 param_1,undefined4 param_2,undefined4 param_3)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  byte bVar5;
  int iVar6;
  uint uVar7;
  int iVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  undefined1 local_1d [3];
  int local_1a;
  undefined2 uStack_18;
  int local_16;
  
  uVar4 = DAT_00bd_0000;
  uVar9 = (undefined2)((ulong)param_3 >> 0x10);
  iVar8 = (int)param_3;
  iVar1 = *(int *)(iVar8 + 0x5f);
  if (iVar1 == 0) {
    local_16 = 2;
  }
  else {
    uVar10 = (undefined2)((ulong)*(undefined4 *)(iVar8 + 0x4f) >> 0x10);
    uVar2 = (undefined2)*(undefined4 *)(iVar8 + 0x4f);
    uVar11 = (undefined2)((ulong)*(undefined4 *)(iVar8 + 0x53) >> 0x10);
    uVar3 = (undefined2)*(undefined4 *)(iVar8 + 0x53);
    uVar12 = (undefined2)((ulong)*(undefined4 *)(iVar8 + 0x85) >> 0x10);
    iVar6 = (int)*(undefined4 *)(iVar8 + 0x85);
    *(undefined1 *)(iVar6 + 3) = 0;
    *(undefined1 *)(iVar6 + 0x24) = 0;
    local_16 = 2;
    if (*(int *)(iVar8 + 0x18) == 1) {
      uStack_18 = (undefined2)((ulong)*(undefined4 *)0x8 >> 0x10);
      local_1a = (int)*(undefined4 *)0x8;
      local_1d = (undefined1  [3])0x301;
    }
    else {
      local_1a = 0;
      uStack_18 = uVar4;
      local_1d = (undefined1  [3])0x100;
    }
    while( true ) {
      bVar5 = local_1d[0];
      uVar4 = local_1d._1_2_;
      uVar13 = (undefined2)((ulong)param_2 >> 0x10);
      if (((uint)local_1d._1_2_ < (uint)local_1d[0]) || (local_16 < 2)) break;
      uVar7 = ~*(uint *)(iVar8 + 0x16) & *(uint *)(local_1a + (uint)local_1d[0] * 2);
      *(uint *)(iVar6 + 8) = uVar7;
      if (uVar7 != 0) {
        local_16 = FUN_00bd_035d(0xff,param_1,(int)param_2,uVar13,0,uVar3,uVar11,local_1d._0_2_,
                                 iVar1,0,0,uVar2,uVar10,iVar8,uVar9);
      }
      local_1d[0] = bVar5 + 1;
      local_1d = (undefined1  [3])CONCAT21(uVar4,local_1d[0]);
    }
    if ((1 < local_16) && (*(int *)(iVar8 + 0x16) != 0)) {
      *(int *)(iVar6 + 8) = *(int *)(iVar8 + 0x16);
      local_16 = FUN_00bd_035d(0xff,param_1,(int)param_2,uVar13,0,uVar3,uVar11,0,iVar1,0,0,uVar2,
                               uVar10,iVar8,uVar9);
    }
  }
  return local_16;
}


