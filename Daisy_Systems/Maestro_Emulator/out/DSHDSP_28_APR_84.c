// ---- caseD_6d @ 00bf:0002

undefined2 switchD_00bf:00f7::caseD_6d(undefined2 param_1)

{
  return param_1;
}


// ---- FUN_00bf_000c @ 00bf:000c

undefined2 FUN_00bf_000c(char param_1,uint param_2,undefined4 param_3)

{
  uint uVar1;
  undefined2 unaff_DS;
  uint uStack_8;
  undefined4 uStack_6;
  
  uStack_6 = (uint *)CONCAT22((int)((ulong)param_3 >> 0x10),(uint *)((int)param_3 + 5));
  uVar1 = *uStack_6;
  *uStack_6 = *uStack_6 & 0x7fff;
  if ((*uStack_6 & 0x4000) == 0) {
    uStack_8 = *uStack_6 & 0x7ffe;
  }
  else {
    uStack_8 = 0;
  }
  if (*(int *)((int)*(undefined4 *)0x0 + 0x18) != 1) {
    param_2 = param_2 & 0x841e;
  }
  if ((uStack_8 & param_2) != 0) {
    if (param_1 == -1) {
      return 0;
    }
    return 1;
  }
  if ((uVar1 & 0x8000 & param_2) != 0) {
    return 1;
  }
  *uStack_6 = uVar1 & 0x8000 | *uStack_6;
  return 2;
}


// ---- DSHDSP_28_APR_84_00c8 @ 00bf:00c8

undefined2
DSHDSP_28_APR_84_00c8
          (undefined2 param_1,undefined4 param_2,undefined4 param_3,int *param_4,undefined4 param_5)

{
  undefined4 uVar1;
  int iVar2;
  int *piVar3;
  int iVar4;
  undefined2 uVar5;
  
  iVar4 = (int)((ulong)param_5 >> 0x10);
  iVar2 = (int)param_5;
  if (*(byte *)(iVar2 + 9) < 4) {
    piVar3 = (int *)param_4;
    uVar5 = (undefined2)((ulong)param_4 >> 0x10);
                    /* WARNING: Switch is manually overridden */
    switch(*(undefined1 *)(iVar2 + 9)) {
    case 0:
      *param_4 = iVar2 + 0xe;
      piVar3[1] = iVar4;
      break;
    case 1:
      uVar1 = *(undefined4 *)(iVar2 + 0xe);
      *param_4 = (int)uVar1;
      piVar3[1] = (int)((ulong)uVar1 >> 0x10);
      break;
    case 2:
      break;
    case 3:
      DSHPTR_22_MAY_84_0002
                (*(undefined2 *)(iVar2 + 0xe),(int)param_2,(int)((ulong)param_2 >> 0x10),
                 (int)param_3,(int)((ulong)param_3 >> 0x10));
      *param_4 = iVar2;
      piVar3[1] = iVar4;
    }
    return 2;
  }
  return 0xfefa;
}


// ---- FUN_00bf_0179 @ 00bf:0179

undefined2
FUN_00bf_0179(byte param_1,undefined4 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined4 param_6,undefined2 param_7)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 unaff_DS;
  undefined2 uStack_4;
  
  uStack_4 = 2;
  if (param_1 < 2) {
    iVar1 = (int)param_2;
    uVar2 = (undefined2)((ulong)param_2 >> 0x10);
                    /* WARNING: Switch is manually overridden */
    switch(param_1) {
    case 0:
      if ((~*(byte *)((int)*(undefined4 *)*(undefined4 *)0x9 + (uint)*(byte *)(iVar1 + 3) * 6 + 1) &
          1) != 0) {
        return 0xfefb;
      }
      uStack_4 = DSHPRM_14_MAY_84_0a6f
                           (iVar1 + 3,uVar2,param_3,param_4,param_5,(int)param_6,
                            (int)((ulong)param_6 >> 0x10),param_7,(int)*(undefined4 *)0x0,
                            (int)((ulong)*(undefined4 *)0x0 >> 0x10));
      break;
    case 1:
      if ((~*(byte *)((int)*(undefined4 *)*(undefined4 *)0x9 + 7) & 1) != 0) {
        return 0xfefb;
      }
      DSHPRM_14_MAY_84_0cde
                (iVar1 + 3,uVar2,param_4,param_5,(int)*(undefined4 *)0x0 + 0x22,
                 (int)((ulong)*(undefined4 *)0x0 >> 0x10),(int)*(undefined4 *)0x0,
                 (int)((ulong)*(undefined4 *)0x0 >> 0x10));
    }
  }
  return uStack_4;
}


// ---- FUN_00bf_023a @ 00bf:023a

undefined2
FUN_00bf_023a(byte param_1,undefined4 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined4 param_6,undefined2 param_7)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 unaff_DS;
  undefined2 uStack_4;
  undefined2 uVar3;
  
  uStack_4 = 2;
  if (param_1 < 2) {
    uVar2 = (undefined2)((ulong)param_6 >> 0x10);
    uVar3 = (undefined2)((ulong)param_2 >> 0x10);
                    /* WARNING: Switch is manually overridden */
    switch(param_1) {
    case 0:
      if ((~*(byte *)((int)*(undefined4 *)*(undefined4 *)0x9 + 0x19) & 1) != 0) {
        return 0xfefb;
      }
      iVar1 = (int)param_2 + 3;
      uStack_4 = DSHPRM_14_MAY_84_055f
                           (CONCAT11((char)((uint)iVar1 >> 8),4),iVar1,uVar3,param_3,param_4,param_5
                            ,(int)param_6,uVar2,param_7,(int)*(undefined4 *)0x0,
                            (int)((ulong)*(undefined4 *)0x0 >> 0x10));
      break;
    case 1:
      if ((~*(byte *)((int)*(undefined4 *)*(undefined4 *)0x9 + 7) & 1) != 0) {
        return 0xfefb;
      }
      DSHPRM_14_MAY_84_0628
                ((int)param_2 + 3,uVar3,param_4,param_5,(int)param_6,uVar2,(int)*(undefined4 *)0x0,
                 (int)((ulong)*(undefined4 *)0x0 >> 0x10));
    }
  }
  return uStack_4;
}


// ---- FUN_00bf_02ed @ 00bf:02ed

undefined2
FUN_00bf_02ed(byte param_1,undefined4 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined4 param_6,undefined2 param_7)

{
  uint uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 unaff_DS;
  undefined1 in_CF;
  undefined4 uStack_6;
  
  uVar1 = CONCAT11(in_CF,~*(byte *)((int)*(undefined4 *)*(undefined4 *)0x9 + 0x19));
  if (((uVar1 >> 1 | uVar1 << 8) & 0x100) != 0) {
    return 0xfefb;
  }
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  uStack_6 = CONCAT22(2,(uint)*(byte *)(iVar2 + 3) << 8);
  UTARI2_0002(4,iVar2,uVar3);
  if (param_1 < 2) {
    uVar4 = (undefined2)((ulong)param_6 >> 0x10);
                    /* WARNING: Switch is manually overridden */
    switch(param_1) {
    case 0:
      uVar1 = DSHWIR_15_MAY_84_0000
                        (iVar2,uVar3,param_4,param_5,(int)param_6,uVar4,(int)*(undefined4 *)0x0,
                         (int)((ulong)*(undefined4 *)0x0 >> 0x10),uStack_6._1_2_,param_3,param_7);
      uStack_6 = (ulong)uVar1 << 0x10;
      break;
    case 1:
      DSHWIR_15_MAY_84_0144
                (iVar2,uVar3,param_4,param_5,(int)param_6,uVar4,(int)*(undefined4 *)0x0,
                 (int)((ulong)*(undefined4 *)0x0 >> 0x10));
    }
  }
  return uStack_6._2_2_;
}


// ---- FUN_00bf_039c @ 00bf:039c

int FUN_00bf_039c(undefined2 param_1,int *param_2,undefined2 param_3,int param_4,int param_5,
                 undefined4 param_6,undefined2 param_7)

{
  int *piVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  int local_4;
  
  local_4 = 2;
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  piVar1 = (int *)param_2;
  UTARI2_0002(3,piVar1,uVar3);
  param_2 = (int *)CONCAT22(uVar3,piVar1);
  while( true ) {
    uVar3 = (undefined2)((ulong)param_2 >> 0x10);
    piVar1 = (int *)param_2;
    if ((char)piVar1[2] == '\x05' || local_4 != 2) break;
    if (*(byte *)(piVar1 + 2) < 3) {
      uVar2 = (undefined2)param_6;
      uVar4 = (undefined2)((ulong)param_6 >> 0x10);
                    /* WARNING: Switch is manually overridden */
      switch((char)piVar1[2]) {
      case '\0':
        local_4 = FUN_00bf_0179(param_1,piVar1 + 2,uVar3,param_3,param_4 + piVar1[1],
                                param_5 + *param_2,uVar2,uVar4,param_7);
        UTARI2_0002(*(undefined2 *)((int)piVar1 + 5),piVar1,uVar3);
        param_2 = (int *)CONCAT22(uVar3,piVar1);
        break;
      case '\x01':
        local_4 = FUN_00bf_02ed(param_1,piVar1 + 2,uVar3,param_3,param_4 + piVar1[1],
                                param_5 + *param_2,uVar2,uVar4,param_7);
        UTARI2_0002(*(undefined2 *)((int)piVar1 + 5),piVar1,uVar3);
        param_2 = (int *)CONCAT22(uVar3,piVar1);
        break;
      case '\x02':
        local_4 = FUN_00bf_023a(param_1,piVar1 + 2,uVar3,param_3,param_4 + piVar1[1],
                                param_5 + *param_2,uVar2,uVar4,param_7);
        UTARI2_0002(*(undefined2 *)((int)piVar1 + 5),piVar1,uVar3);
        param_2 = (int *)CONCAT22(uVar3,piVar1);
      }
    }
    else {
      local_4 = -0x107;
    }
  }
  return local_4;
}


// ---- FUN_00bf_04f1 @ 00bf:04f1

uint FUN_00bf_04f1(uint param_1,uint param_2)

{
  byte in_CF;
  
  if ((((uint)in_CF << 7 | ~param_1 << 8) & 0x100) == 0) {
    return param_1 & 0xe000;
  }
  return param_2;
}


// ---- FUN_00bf_0512 @ 00bf:0512

void FUN_00bf_0512(int param_1)

{
  undefined2 unaff_DS;
  
  if (param_1 != 0) {
    *(int *)((int)*(undefined4 *)0x0 + 0x1e) = param_1 * 0xc0;
    *(int *)((int)*(undefined4 *)0x0 + 0x20) = param_1 * 0x100;
    *(int *)((int)*(undefined4 *)0x0 + 0x26) =
         *(int *)((int)*(undefined4 *)0x0 + 0x22) + *(int *)((int)*(undefined4 *)0x0 + 0x20);
    *(int *)((int)*(undefined4 *)0x0 + 0x28) =
         *(int *)((int)*(undefined4 *)0x0 + 0x24) + *(int *)((int)*(undefined4 *)0x0 + 0x1e);
    *(int *)((int)*(undefined4 *)0x0 + 0x18) = param_1;
    return;
  }
  return;
}


// ---- FUN_00bf_0581 @ 00bf:0581

undefined2
FUN_00bf_0581(undefined2 param_1,undefined4 param_2,undefined4 param_3,undefined2 param_4,
             byte *param_5)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  char cVar4;
  byte *pbVar5;
  int iVar6;
  undefined2 uVar7;
  byte *pbVar8;
  int iVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  byte *unaff_SS;
  undefined2 unaff_DS;
  undefined1 auStack_20 [2];
  int local_1e;
  int iStack_14;
  int iStack_12;
  byte *local_e;
  int local_a;
  byte *local_8;
  undefined4 local_6;
  
  *(undefined2 *)0x6 = 0;
  *(undefined2 *)0x4 = 0;
  *(undefined1 *)0x8 = 0;
  iVar6 = *(int *)((int)*(undefined4 *)0x0 + 0x8e);
  iVar9 = *(int *)((int)*(undefined4 *)0x0 + 0x90);
  uVar7 = (undefined2)((ulong)param_5 >> 0x10);
  local_8 = (byte *)param_5;
  if (*param_5 == 4) {
    local_a = *(int *)(local_8 + 1);
    iVar1 = *(int *)(local_8 + 6);
    if (iVar6 != iVar9) {
      *(int *)0x4 = ((*(int *)(local_8 + 8) - *(int *)((int)*(undefined4 *)0x0 + 0x22)) / iVar9 -
                    (*(int *)(local_8 + 8) - *(int *)((int)*(undefined4 *)0x0 + 0x22)) / iVar6) *
                    iVar6;
      *(int *)0x6 = ((*(int *)(local_8 + 10) - *(int *)((int)*(undefined4 *)0x0 + 0x24)) / iVar9 -
                    (*(int *)(local_8 + 10) - *(int *)((int)*(undefined4 *)0x0 + 0x24)) / iVar6) *
                    iVar6;
      *(undefined1 *)0x8 = 0xff;
    }
  }
  else {
    local_a = 0;
    iVar1 = *(int *)(local_8 + 1);
  }
  local_8 = local_8 + iVar1;
  local_6 = param_5;
  iVar6 = 2;
  do {
    pbVar5 = (byte *)local_6 + local_a;
    pbVar8 = (byte *)local_e;
    uVar7 = (undefined2)((ulong)local_e >> 0x10);
    if (iVar6 < 2 || local_8 <= pbVar5) {
      if (iVar6 < 2) {
        uVar7 = switchD_00bf:00f7::caseD_6d(iVar6,pbVar8,uVar7,(byte *)local_6,local_6._2_2_);
        return uVar7;
      }
      return 2;
    }
    local_6 = (byte *)CONCAT22(local_6._2_2_,pbVar5);
    if (6 < *local_6) {
      uVar7 = switchD_00bf:00f7::caseD_6d(0xfef8,0,0,pbVar5,local_6._2_2_);
      return uVar7;
    }
                    /* WARNING: Switch is manually overridden */
    switch(*local_6) {
    case 0:
      local_a = 1;
      break;
    case 1:
      local_a = *(int *)(pbVar5 + 1);
      if (pbVar5[3] < 0xb) {
        uVar10 = (undefined2)((ulong)param_2 >> 0x10);
        iVar9 = (int)param_2;
        cVar4 = FUN_00bf_000c(param_1,*(undefined2 *)(iVar9 + 8),pbVar5,local_6._2_2_);
        if (cVar4 != '\x02') {
          FUN_00bf_04f1(*(undefined2 *)(iVar9 + (uint)pbVar5[3] * 2 + 10),
                        *(undefined2 *)(pbVar5 + 7));
          uVar2 = *(undefined4 *)((int)*(undefined4 *)0x0 + 0x39);
          uVar3 = *(undefined4 *)((int)*(undefined4 *)0x0 + 0x35);
          iVar6 = DSHDSP_28_APR_84_00c8(0xbf,(int)uVar3,(int)((ulong)uVar3 >> 0x10),(int)uVar2);
          _auStack_20 = CONCAT22(iVar6,(int)((ulong)uVar2 >> 0x10));
          if (iVar6 < 0) {
            uVar7 = switchD_00bf:00f7::caseD_6d(iVar6,0,0,pbVar5,local_6._2_2_);
            return uVar7;
          }
          if (3 < *local_e) {
            uVar7 = switchD_00bf:00f7::caseD_6d(0xfef9,pbVar8,uVar7,pbVar5,local_6._2_2_);
            return uVar7;
          }
          iStack_12 = *(int *)(iVar9 + 4) + *(int *)(pbVar5 + 10);
          iStack_14 = *(int *)(iVar9 + 6) + *(int *)(pbVar5 + 0xc);
          if (pbVar5 != unaff_SS) {
            if (*(char *)0x8 == '\0') {
              *(int *)0x4 = ((iStack_12 - *(int *)((int)*(undefined4 *)0x0 + 0x22)) / (int)unaff_SS
                            - (iStack_12 - *(int *)((int)*(undefined4 *)0x0 + 0x22)) / (int)pbVar5)
                            * (int)pbVar5;
              *(int *)0x6 = ((iStack_14 - *(int *)((int)*(undefined4 *)0x0 + 0x24)) / (int)unaff_SS
                            - (iStack_14 - *(int *)((int)*(undefined4 *)0x0 + 0x24)) / (int)pbVar5)
                            * (int)pbVar5;
              *(undefined1 *)0x8 = 0xff;
            }
            iStack_12 = iStack_12 + *(int *)0x4;
            iStack_14 = iStack_14 + *(int *)0x6;
          }
          uVar10 = (undefined2)param_3;
          uVar11 = (undefined2)((ulong)param_3 >> 0x10);
                    /* WARNING: Switch is manually overridden */
          switch(*local_e) {
          case 0:
            iVar6 = FUN_00bf_0179(stack0xffe1,pbVar8,uVar7,local_6._2_2_,iStack_14,iStack_12,uVar10,
                                  uVar11,param_4);
            break;
          case 1:
            iVar6 = FUN_00bf_02ed(stack0xffe1,pbVar8,uVar7,local_6._2_2_,iStack_14,iStack_12,uVar10,
                                  uVar11,param_4);
            break;
          case 2:
            iVar6 = FUN_00bf_023a(stack0xffe1,pbVar8,uVar7,local_6._2_2_,iStack_14,iStack_12,uVar10,
                                  uVar11,param_4);
            break;
          case 3:
            iVar6 = FUN_00bf_039c(stack0xffe1,pbVar8,uVar7,local_6._2_2_,iStack_14,iStack_12,uVar10,
                                  uVar11,param_4);
          }
        }
      }
      break;
    case 2:
      local_a = 5;
      break;
    case 3:
      local_a = 1;
      break;
    case 4:
      local_a = *(int *)(pbVar5 + 1);
      break;
    case 5:
      local_a = 0x25;
      break;
    case 6:
      local_a = 3;
    }
  } while( true );
}


// ---- DSHDSP_28_APR_84_094c @ 00bf:094c

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int __stdcall16far
DSHDSP_28_APR_84_094c
          (undefined4 param_1,int param_2,undefined4 param_3,uint param_4,undefined4 param_5,
          undefined4 param_6)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 in_BX;
  undefined2 unaff_ES;
  undefined2 uVar3;
  undefined2 unaff_SS;
  undefined1 local_16 [8];
  undefined4 local_e;
  undefined2 local_a;
  uint local_8;
  uint local_6;
  
  uVar1 = _caseD_2e;
  DSHGLB_17_JAN_84_0868();
  *(undefined2 *)0x0 = in_BX;
  *(undefined2 *)0x2 = unaff_ES;
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  if ((*(byte *)((int)param_1 + 0x24) & 1) == 0) {
    *(undefined2 *)((int)*(undefined4 *)0x0 + 0x8e) =
         *(undefined2 *)((int)*(undefined4 *)0x0 + 0x90);
  }
  else {
    *(undefined2 *)((int)*(undefined4 *)0x0 + 0x8e) = 1;
  }
  *(undefined2 *)((int)*(undefined4 *)0x0 + 0x18) = *(undefined2 *)((int)*(undefined4 *)0x0 + 0x90);
  if (*(int *)((int)*(undefined4 *)0x0 + 0x8e) != *(int *)((int)*(undefined4 *)0x0 + 0x90)) {
    FUN_00bf_0512(*(undefined2 *)((int)*(undefined4 *)0x0 + 0x8e),
                  *(undefined2 *)((int)*(undefined4 *)0x0 + 0x90));
  }
  local_8 = 0;
  do {
    if (param_4 <= local_8) {
      if (*(int *)((int)*(undefined4 *)0x0 + 0x18) != *(int *)((int)*(undefined4 *)0x0 + 0x90)) {
        FUN_00bf_0512(*(undefined2 *)((int)*(undefined4 *)0x0 + 0x90),
                      *(undefined2 *)((int)*(undefined4 *)0x0 + 0x18));
      }
      return 2;
    }
    if (param_5._2_2_ == 0 && (int)param_5 == 0) {
      local_a = 0xffff;
    }
    else {
      local_a = *(undefined2 *)((int)param_5 + local_8 * 2);
    }
    local_e = *(undefined4 *)((int)param_6 + local_8 * 4);
    if ((int)((ulong)local_e >> 0x10) != 0 || (int)local_e != 0) {
      local_6 = 0;
      do {
        if (param_2 - 1U < local_6) break;
        iVar2 = DSHUTL_08_MAR_84_04f7
                          (local_16,unaff_SS,(int)param_3 + local_6 * 8,
                           (int)((ulong)param_3 >> 0x10),(int)*(undefined4 *)0x0,
                           (int)((ulong)*(undefined4 *)0x0 >> 0x10));
        if ((1 < iVar2) &&
           (iVar2 = FUN_00bf_0581(CONCAT11((char)((uint)local_16 >> 8),0xff),(int)param_1,uVar3,
                                  local_16,unaff_SS,local_a,(int)local_e,
                                  (int)((ulong)local_e >> 0x10)), iVar2 < 0)) {
          if (*(int *)((int)*(undefined4 *)0x0 + 0x18) != *(int *)((int)*(undefined4 *)0x0 + 0x90))
          {
            FUN_00bf_0512(*(undefined2 *)((int)*(undefined4 *)0x0 + 0x90),
                          *(undefined2 *)((int)*(undefined4 *)0x0 + 0x18));
          }
          return iVar2;
        }
        local_6 = local_6 + 1;
      } while (local_6 != 0);
    }
    local_8 = local_8 + 1;
  } while( true );
}


// ---- DSHDSP_28_APR_84_0afa @ 00bf:0afa

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int __stdcall16far
DSHDSP_28_APR_84_0afa
          (undefined4 param_1,int param_2,undefined2 param_3,undefined2 param_4,uint param_5,
          undefined4 param_6,undefined4 param_7)

{
  undefined2 uVar1;
  undefined2 in_BX;
  int iVar2;
  undefined2 unaff_ES;
  undefined1 *puVar3;
  int iVar4;
  undefined1 auStack_100 [214];
  undefined2 uStack_2a;
  undefined1 *puStack_28;
  int iStack_26;
  undefined1 *puStack_24;
  undefined1 local_16 [8];
  undefined4 local_e;
  uint local_8;
  uint local_6;
  
  uVar1 = _caseD_2e;
  iVar4 = 0xcd;
  DSHGLB_17_JAN_84_0868();
  *(undefined2 *)0x0 = in_BX;
  *(undefined2 *)0x2 = unaff_ES;
  puVar3 = (undefined1 *)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  if ((*(byte *)(iVar2 + 0x24) & 1) == 0) {
    *(undefined2 *)((int)*(undefined4 *)0x0 + 0x8e) =
         *(undefined2 *)((int)*(undefined4 *)0x0 + 0x90);
  }
  else {
    *(undefined2 *)((int)*(undefined4 *)0x0 + 0x8e) = 1;
  }
  *(undefined2 *)((int)*(undefined4 *)0x0 + 0x18) = *(undefined2 *)((int)*(undefined4 *)0x0 + 0x90);
  if ((param_6._2_2_ != 0 || (int)param_6 != 0) && *(char *)(iVar2 + 3) == -1) {
    puStack_24 = (undefined1 *)0xcd;
    iStack_26 = 0xb86;
    iVar4 = DSHOVR_18_DEC_84_056b();
    return iVar4;
  }
  if (*(int *)((int)*(undefined4 *)0x0 + 0x8e) != *(int *)((int)*(undefined4 *)0x0 + 0x90)) {
    FUN_00bf_0512();
  }
  local_8 = 0;
  do {
    if (param_5 <= local_8) {
      if (*(int *)((int)*(undefined4 *)0x0 + 0x18) != *(int *)((int)*(undefined4 *)0x0 + 0x90)) {
        FUN_00bf_0512();
      }
      return 2;
    }
    local_e = *(undefined4 *)((int)param_7 + local_8 * 4);
    if ((int)((ulong)local_e >> 0x10) != 0 || (int)local_e != 0) {
      local_6 = 0;
      do {
        if (param_2 - 1U < local_6) break;
        puStack_24 = local_16;
        puStack_28 = (undefined1 *)0xc1d;
        iStack_26 = iVar4;
        iVar4 = DSHUTL_08_MAR_84_04f7();
        if (1 < iVar4) {
          puStack_28 = auStack_100;
          uStack_2a = 0xc3f;
          iStack_26 = iVar2;
          puStack_24 = puVar3;
          iVar4 = FUN_00bf_0581();
          if (iVar4 < 0) {
            if (*(int *)((int)*(undefined4 *)0x0 + 0x18) != *(int *)((int)*(undefined4 *)0x0 + 0x90)
               ) {
              FUN_00bf_0512();
            }
            return iVar4;
          }
        }
        local_6 = local_6 + 1;
        iVar4 = 0xc5;
      } while (local_6 != 0);
    }
    local_8 = local_8 + 1;
  } while( true );
}


