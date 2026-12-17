// ---- caseD_4a @ 012e:0002

undefined2
switchD_012e:0394::caseD_4a
          (undefined2 param_1,undefined2 param_2,undefined4 param_3,undefined4 param_4)

{
  int iVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  char cStack_17;
  int iStack_16;
  int iStack_14;
  undefined4 uStack_6;
  
  uVar4 = (undefined2)((ulong)param_4 >> 0x10);
  iVar2 = (int)param_4;
  iVar5 = (int)((ulong)param_3 >> 0x10);
  iVar3 = (int)param_3;
  DEFI05_31_OCT_83_0002(iVar3,iVar5,iVar2,uVar4);
  if (iVar5 != 0 || iVar3 != 0) {
    uStack_6 = (byte *)CONCAT22(iVar5,(byte *)(iVar3 + 4));
    iStack_14 = *(int *)(iVar2 + 10);
    iStack_16 = *(int *)(iVar2 + 0xc);
    iVar2 = *(int *)(iVar3 + 1);
    while (((byte *)uStack_6 < (byte *)(iVar3 + iVar2 + -1) && (*uStack_6 < 5))) {
      uVar4 = (undefined2)((ulong)uStack_6 >> 0x10);
                    /* WARNING: Switch is manually overridden */
      switch(*uStack_6) {
      case 0:
        cStack_17 = DEFI20_14_JUL_83_0002
                              (param_1,param_2,*(undefined2 *)((byte *)uStack_6 + 1),1,iStack_16,
                               iStack_14);
        iStack_14 = iStack_14 + *(int *)((byte *)uStack_6 + 1);
        break;
      case 1:
        iVar5 = *(int *)((byte *)uStack_6 + 1);
        iStack_14 = iStack_14 - iVar5;
        iVar1 = iStack_14 + 1;
        iVar6 = 1;
        iVar7 = iStack_16;
        goto LAB_012e_010f;
      case 2:
        cStack_17 = DEFI20_14_JUL_83_0002
                              (param_1,param_2,1,*(undefined2 *)((byte *)uStack_6 + 1),iStack_16,
                               iStack_14);
        iStack_16 = iStack_16 + *(int *)((byte *)uStack_6 + 1);
        break;
      case 3:
        iVar6 = *(int *)((byte *)uStack_6 + 1);
        iStack_16 = iStack_16 - iVar6;
        iVar5 = 1;
        iVar7 = iStack_16 + 1;
        iVar1 = iStack_14;
LAB_012e_010f:
        cStack_17 = DEFI20_14_JUL_83_0002(param_1,param_2,iVar5,iVar6,iVar7,iVar1);
      }
      if (cStack_17 == -1) {
        return 0xff;
      }
      uStack_6 = (byte *)CONCAT22(uVar4,(byte *)uStack_6 + 4);
    }
  }
  return 0;
}


// ---- FUN_012e_0151 @ 012e:0151

undefined2
FUN_012e_0151(undefined2 param_1,undefined2 param_2,undefined4 param_3,undefined4 param_4)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  int iVar4;
  
  uVar3 = (undefined2)((ulong)param_4 >> 0x10);
  iVar1 = (int)param_4;
  iVar4 = (int)((ulong)param_3 >> 0x10);
  iVar2 = (int)param_3;
  DEFI05_31_OCT_83_0002(iVar2,iVar4,iVar1,uVar3);
  if (iVar4 == 0 && iVar2 == 0) {
    uVar3 = 0;
  }
  else {
    uVar3 = DEFI20_14_JUL_83_0002
                      (param_1,param_2,*(undefined2 *)(iVar2 + 3),*(undefined2 *)(iVar2 + 5),
                       *(undefined2 *)(iVar1 + 0xc),*(undefined2 *)(iVar1 + 10));
  }
  return uVar3;
}


// ---- DEFI06_01_MAY_84_019c @ 012e:019c

undefined2 __stdcall16far
DEFI06_01_MAY_84_019c(undefined2 param_1,undefined2 param_2,undefined4 param_3,undefined4 param_4)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  int iVar4;
  
  uVar3 = (undefined2)((ulong)param_4 >> 0x10);
  iVar1 = (int)param_4;
  iVar4 = (int)((ulong)param_3 >> 0x10);
  iVar2 = (int)param_3;
  DEFI05_31_OCT_83_0002(iVar2,iVar4,iVar1,uVar3);
  if (iVar4 == 0 && iVar2 == 0) {
    uVar3 = 0;
  }
  else {
    uVar3 = DEFI20_14_JUL_83_0002
                      (param_1,param_2,*(undefined2 *)(iVar2 + 4),*(undefined2 *)(iVar2 + 6),
                       *(undefined2 *)(iVar1 + 0xc),*(undefined2 *)(iVar1 + 10));
  }
  return uVar3;
}


// ---- FUN_012e_01ee @ 012e:01ee

void FUN_012e_01ee(undefined2 param_1,undefined2 param_2,int param_3,int param_4,int *param_5)

{
  int *piVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_5 >> 0x10);
  piVar1 = (int *)param_5;
  DEFI20_14_JUL_83_0002
            (param_1,param_2,*(undefined2 *)((int)piVar1 + 7),*(undefined2 *)((int)piVar1 + 9),
             param_3 + piVar1[1],param_4 + *param_5);
  return;
}


// ---- FUN_012e_021a @ 012e:021a

void FUN_012e_021a(undefined2 param_1,undefined2 param_2,int param_3,int param_4,int *param_5)

{
  int *piVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_5 >> 0x10);
  piVar1 = (int *)param_5;
  DEFI20_14_JUL_83_0002(param_1,param_2,piVar1[4],piVar1[5],param_3 + piVar1[1],param_4 + *param_5);
  return;
}


// ---- FUN_012e_0246 @ 012e:0246

undefined2
FUN_012e_0246(undefined2 param_1,undefined2 param_2,undefined4 param_3,undefined4 param_4)

{
  undefined2 uVar1;
  undefined2 uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  int iVar7;
  int iVar8;
  bool bVar9;
  undefined4 local_6;
  
  uVar6 = (undefined2)((ulong)param_4 >> 0x10);
  iVar3 = (int)param_4;
  iVar7 = (int)((ulong)param_3 >> 0x10);
  iVar4 = (int)param_3;
  DEFI05_31_OCT_83_0002(iVar4,iVar7,iVar3,uVar6);
  bVar9 = true;
  iVar5 = iVar4;
  iVar8 = iVar7;
  if (iVar7 == 0 && iVar4 == 0) goto LAB_012e_028e;
  uVar1 = 0;
  local_6 = 0;
  do {
    iVar8 = (int)((ulong)local_6 >> 0x10);
    iVar5 = (int)local_6;
    DEFI17_01_APR_84_0002(CONCAT11((char)((uint)uVar1 >> 8),0xff),iVar5,iVar8,iVar4,iVar7);
    local_6 = CONCAT22(iVar8,iVar5);
    bVar9 = iVar8 == 0 && iVar5 == 0;
LAB_012e_028e:
    if ((bVar9) || (2 < *(byte *)(iVar5 + 4))) {
      return 0;
    }
    uVar1 = (undefined2)((ulong)local_6 >> 0x10);
    iVar5 = (int)local_6;
                    /* WARNING: Switch is manually overridden */
    switch(*(undefined1 *)(iVar5 + 4)) {
    case 0:
      uVar2 = FUN_012e_021a(param_1,param_2,*(undefined2 *)(iVar3 + 0xc),*(undefined2 *)(iVar3 + 10)
                            ,iVar5,uVar1);
      break;
    case 1:
      uVar2 = DEFI19_31_OCT_83_0002
                        (param_1,param_2,*(undefined2 *)(iVar3 + 0xc),*(undefined2 *)(iVar3 + 10),
                         iVar5,uVar1);
      break;
    case 2:
      uVar2 = FUN_012e_01ee(param_1,param_2,*(undefined2 *)(iVar3 + 0xc),*(undefined2 *)(iVar3 + 10)
                            ,iVar5,uVar1);
    }
    uVar1 = CONCAT11((char)((uint)uVar2 >> 8),0xff);
  } while ((char)uVar2 != -1);
  return uVar1;
}


// ---- DEFI06_01_MAY_84_0315 @ 012e:0315

undefined2 __stdcall16far
DEFI06_01_MAY_84_0315(undefined2 param_1,undefined2 param_2,undefined1 *param_3,undefined4 param_4)

{
  char cVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  undefined2 uVar4;
  int local_8;
  
  local_8 = 0;
  do {
    do {
      DEFI07_31_OCT_83_0002(0xff,0xff,local_8,0,(int)param_4,(int)((ulong)param_4 >> 0x10));
      if ((local_8 == 0) || (10 < *(byte *)(local_8 + 3))) {
        return 0;
      }
    } while ((*(int *)(local_8 + 5) == 0) ||
            ((((cVar1 = *(char *)(local_8 + 3), cVar1 != '\x01' && (cVar1 != '\x03')) &&
              (cVar1 != '\x02')) && (cVar1 != '\a'))));
    uVar4 = (undefined2)((ulong)param_3 >> 0x10);
    puVar2 = (undefined1 *)param_3;
    puVar3 = puVar2;
    DEFI05_31_OCT_83_0002(puVar2,uVar4,local_8,0);
                    /* WARNING: Switch is manually overridden */
    switch(*puVar3) {
    case 0:
      cVar1 = DEFI06_01_MAY_84_019c(param_1,param_2,puVar2,uVar4,local_8,0);
      break;
    case 1:
      cVar1 = switchD_012e:0394::caseD_4a(param_1,param_2,puVar2,uVar4,local_8,0);
      break;
    case 2:
      cVar1 = FUN_012e_0151(param_1,param_2,puVar2,uVar4,local_8,0);
      break;
    case 3:
      cVar1 = FUN_012e_0246(param_1,param_2,puVar2,uVar4,local_8,0);
    }
  } while (cVar1 != -1);
  return 0xff;
}


// ---- FUN_012e_0409 @ 012e:0409

void FUN_012e_0409(undefined2 param_1,undefined2 *param_2,undefined2 *param_3,undefined1 *param_4,
                  undefined1 *param_5,int param_6,undefined1 *param_7)

{
  char cVar1;
  undefined1 *puVar2;
  undefined1 uVar3;
  undefined1 *puVar4;
  undefined1 *puVar5;
  undefined1 *puVar6;
  undefined2 *puVar7;
  int iVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  int iVar11;
  undefined2 unaff_SS;
  bool bVar12;
  int iVar13;
  undefined2 local_14;
  undefined1 *local_12;
  int local_10;
  undefined1 *local_e;
  int iStack_c;
  undefined1 *local_a;
  int iStack_8;
  undefined1 *local_6;
  int iStack_4;
  
  local_6 = (undefined1 *)0x0;
  iStack_4 = 0;
LAB_012e_041a:
  do {
    iVar8 = (int)((ulong)param_7 >> 0x10);
    puVar4 = (undefined1 *)param_7;
    puVar5 = puVar4;
    DEFI10_14_MAY_84_0002(param_1,puVar4,iVar8,&local_14,unaff_SS,local_6,iStack_4);
    puVar6 = puVar4;
    local_6 = puVar5;
    iStack_4 = iVar8;
    DEFI08_31_OCT_83_0002(puVar4,iVar8,local_14);
    *param_3 = puVar6;
    ((undefined2 *)param_3)[1] = iVar8;
    if (iStack_4 == 0 && local_6 == (undefined1 *)0x0 || iVar8 == 0 && puVar6 == (undefined1 *)0x0)
    {
      return;
    }
    uVar9 = (undefined2)((ulong)param_2 >> 0x10);
    puVar7 = (undefined2 *)param_2;
    cVar1 = DEFI20_14_JUL_83_0002
                      (puVar7[1],*param_2,*(undefined2 *)(local_6 + 0xe),
                       *(undefined2 *)(local_6 + 0xc),*(undefined2 *)(local_6 + 10),
                       *(undefined2 *)(local_6 + 8));
    bVar12 = cVar1 == -1;
    do {
      if (!bVar12) goto LAB_012e_041a;
      cVar1 = DEFI06_01_MAY_84_0315(puVar7[1],*param_2,puVar4,iVar8,local_6,iStack_4);
      iVar11 = iStack_4;
      bVar12 = cVar1 == -1;
    } while (!bVar12);
    if (((param_6 != iStack_4 || param_5 != local_6) && (local_6[5] != '\a')) &&
       (local_6[5] != '\x01')) {
      return;
    }
    if ((local_6[5] == '\a') || (local_6[5] == '\x01')) {
      puVar5 = local_6;
      DEFI07_31_OCT_83_0002(0xff,1,0,0,local_6,iStack_4);
      _local_a = (undefined1 *)CONCAT22(iVar11,puVar5);
      DEFI05_31_OCT_83_0002(puVar4,iVar8,puVar5,iVar11);
      _local_e = (undefined1 *)CONCAT22(iVar8,puVar4);
      if (iVar8 == 0 && puVar4 == (undefined1 *)0x0) {
        return;
      }
      uVar10 = (undefined2)((ulong)_local_a >> 0x10);
      cVar1 = DEFI20_14_JUL_83_0002
                        (puVar7[1],*param_2,*(int *)(puVar4 + 3) + -2,*(int *)(puVar4 + 5) + -2,
                         *(int *)((undefined1 *)_local_a + 0xc) + 1,
                         *(int *)((undefined1 *)_local_a + 10) + 1);
      if (cVar1 == '\0') {
        return;
      }
    }
    else {
      puVar2 = (undefined1 *)0x0;
      puVar5 = local_6;
      puVar6 = (undefined1 *)0x0;
      iVar13 = 0;
      while( true ) {
        uVar3 = (undefined1)((uint)puVar2 >> 8);
        DEFI07_31_OCT_83_0002(CONCAT11(uVar3,0xff),CONCAT11(uVar3,1),puVar6,iVar13,local_6,iStack_4)
        ;
        _local_a = (undefined1 *)CONCAT22(iVar11,puVar5);
        if (iVar11 == 0 && puVar5 == (undefined1 *)0x0) break;
        puVar6 = puVar4;
        DEFI05_31_OCT_83_0002(puVar4,iVar8,puVar5,iVar11);
        puVar5 = (undefined1 *)_local_a;
        uVar10 = (undefined2)((ulong)_local_a >> 0x10);
        local_12 = puVar6;
        local_10 = iVar8;
                    /* WARNING: Switch is manually overridden */
        switch(*puVar6) {
        case 0:
          cVar1 = DEFI06_01_MAY_84_019c(puVar7[1],*param_2,puVar4,iVar8,puVar5,uVar10);
          break;
        case 1:
          cVar1 = switchD_012e:0394::caseD_4a(puVar7[1],*param_2,puVar4,iVar8,puVar5,uVar10);
          break;
        case 2:
          cVar1 = FUN_012e_0151(puVar7[1],*param_2,puVar4,iVar8,puVar5,uVar10);
          break;
        case 3:
          cVar1 = FUN_012e_0246(puVar7[1],*param_2,puVar4,iVar8,puVar5,uVar10);
        }
        puVar2 = (undefined1 *)param_4;
        puVar5 = local_a;
        iVar11 = iStack_8;
        puVar6 = local_a;
        iVar13 = iStack_8;
        if (((int)((ulong)param_4 >> 0x10) != iStack_8 || puVar2 != local_a) && (cVar1 == -1)) {
          return;
        }
      }
    }
  } while( true );
}


// ---- DEFI06_01_MAY_84_063e @ 012e:063e

void __stdcall16far
DEFI06_01_MAY_84_063e
          (undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
          undefined4 param_5)

{
  undefined2 uVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  int iVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  int iVar11;
  
  uVar7 = (undefined2)((ulong)param_5 >> 0x10);
  uVar1 = (undefined2)param_5;
  uVar8 = (undefined2)((ulong)param_4 >> 0x10);
  uVar2 = (undefined2)param_4;
  uVar9 = (undefined2)((ulong)param_3 >> 0x10);
  uVar3 = (undefined2)param_3;
  uVar10 = (undefined2)((ulong)param_2 >> 0x10);
  uVar4 = (undefined2)param_2;
  iVar11 = (int)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  iVar6 = iVar5;
  FUN_012e_0409(3,iVar5,iVar11,uVar4,uVar10,uVar3,uVar9,uVar2,uVar8,uVar1,uVar7);
  if (iVar11 == 0 && iVar6 == 0) {
    iVar6 = iVar5;
    FUN_012e_0409(4,iVar5,iVar11,uVar4,uVar10,uVar3,uVar9,uVar2,uVar8,uVar1,uVar7);
    if (iVar11 == 0 && iVar6 == 0) {
      FUN_012e_0409(0xff,iVar5,iVar11,uVar4,uVar10,uVar3,uVar9,uVar2,uVar8,uVar1,uVar7);
    }
  }
  return;
}


