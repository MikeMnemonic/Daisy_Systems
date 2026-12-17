// ---- caseD_25 @ 000d:0002

int switchD_000d:0311::caseD_25(int *param_1,int *param_2,undefined4 param_3,undefined4 param_4)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  uint uStack_a;
  uint uStack_8;
  int iStack_6;
  int iStack_4;
  
  uVar4 = (undefined2)((ulong)param_3 >> 0x10);
  iVar2 = (int)param_3;
  DEHK05_12_JUL_83_0002(&uStack_a,unaff_SS,&iStack_4,unaff_SS,*param_2,*(undefined2 *)(iVar2 + 10));
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  DEHK05_12_JUL_83_0002
            (&uStack_8,unaff_SS,&iStack_6,unaff_SS,((int *)param_2)[1],*(undefined2 *)(iVar2 + 0xc))
  ;
  if ((uStack_a < 2) || (uStack_8 < 2)) {
    iVar1 = -0x132;
  }
  else {
    uVar6 = (undefined2)((ulong)param_4 >> 0x10);
    uVar3 = (undefined2)param_4;
    iVar1 = DEHK06_17_FEB_84_004e(uStack_a,uStack_8,iStack_6,iStack_4,uVar3,uVar6);
    if (-1 < iVar1) {
      DEDR05_06_JAN_84_0002(0,iVar2,uVar4,0,0,uVar3,uVar6);
      *(int *)(iVar2 + 10) = iStack_4;
      *(int *)(iVar2 + 0xc) = iStack_6;
      *param_1 = iStack_4;
      ((int *)param_1)[1] = iStack_6;
      *param_2 = iStack_4 + uStack_a + -1;
      ((int *)param_2)[1] = iStack_6 + uStack_8 + -1;
      *(uint *)(iVar2 + 0x13) = uStack_8;
      *(uint *)(iVar2 + 0x11) = uStack_a;
      DEDR06_13_DEC_83_0002(0,iVar2,uVar4,0,0,uVar3,uVar6);
      iVar1 = 2;
    }
  }
  return iVar1;
}


// ---- FUN_000d_00e9 @ 000d:00e9

undefined2 FUN_000d_00e9(int *param_1,int *param_2,undefined4 param_3,undefined4 param_4)

{
  int iVar1;
  int iVar2;
  uint uVar3;
  undefined2 uVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  
  uVar6 = (undefined2)((ulong)param_4 >> 0x10);
  uVar4 = (undefined2)param_4;
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  uVar8 = (undefined2)((ulong)param_3 >> 0x10);
  iVar5 = (int)param_3;
  uVar3 = DEHK06_17_FEB_84_004e
                    (*(undefined2 *)(iVar5 + 0x11),*(undefined2 *)(iVar5 + 0x13),((int *)param_1)[1]
                     ,*param_1,uVar4,uVar6);
  if (uVar3 < 0x8000) {
    DEDR05_06_JAN_84_0002(0,iVar5,uVar8,0,0,uVar4,uVar6);
    iVar1 = *param_1;
    *(int *)(iVar5 + 10) = iVar1;
    iVar2 = ((int *)param_1)[1];
    *(int *)(iVar5 + 0xc) = iVar2;
    *param_2 = iVar1 + *(int *)(iVar5 + 0x11);
    ((int *)param_2)[1] = iVar2 + *(int *)(iVar5 + 0x13);
    DEDR06_13_DEC_83_0002(0,iVar5,uVar8,0,0,uVar4,uVar6);
    uVar4 = 2;
  }
  else {
    uVar4 = 0xfece;
  }
  return uVar4;
}


// ---- FUN_000d_0184 @ 000d:0184

undefined2 FUN_000d_0184(undefined1 *param_1,undefined4 param_2,undefined4 param_3)

{
  char *pcVar1;
  char *pcVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  char *pcVar7;
  char *pcVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 unaff_DS;
  bool bVar12;
  byte bStack_13;
  int iStack_10;
  
  uVar9 = (undefined2)((ulong)param_3 >> 0x10);
  iVar5 = (int)param_3;
  uVar10 = (undefined2)((ulong)*(undefined4 *)(iVar5 + 0x24) >> 0x10);
  iVar6 = (int)*(undefined4 *)(iVar5 + 0x24);
  uVar11 = (undefined2)((ulong)*(undefined4 *)(iVar5 + 2) >> 0x10);
  iVar3 = (int)*(undefined4 *)(iVar5 + 2);
  DEHK08_12_JUL_83_0002(iVar6,uVar10);
  bStack_13 = 0;
  iStack_10 = 0;
  do {
    if ((iStack_10 == -1) || (bVar12 = bStack_13 == 0xf, 0xe < bStack_13)) {
      if ((iStack_10 == -1) &&
         (*param_1 = *(undefined1 *)((uint)bStack_13 * 8),
         (byte)((undefined1 *)((uint)bStack_13 * 8))[3] < 3)) {
        uVar10 = (undefined2)((ulong)param_2 >> 0x10);
        iVar6 = (int)param_2;
        DEDR05_06_JAN_84_0002(0,iVar6,uVar10,0,0,iVar5,uVar9);
                    /* WARNING: Switch is manually overridden */
        switch(*(undefined1 *)((uint)bStack_13 * 8 + 3)) {
        case 0:
          *(undefined2 *)(iVar6 + 0x13) = *(undefined2 *)((uint)bStack_13 * 8 + 6);
          uVar11 = *(undefined2 *)((uint)bStack_13 * 8 + 4);
          break;
        case 1:
          *(undefined2 *)(iVar6 + 0x13) = *(undefined2 *)(iVar3 + 0x5e);
          uVar11 = *(undefined2 *)(iVar3 + 0x60);
          break;
        case 2:
          *(undefined2 *)(iVar6 + 0x13) = *(undefined2 *)(iVar3 + 0x5a);
          uVar11 = *(undefined2 *)(iVar3 + 0x5c);
        }
        *(undefined2 *)(iVar6 + 0x11) = uVar11;
        *(undefined2 *)(iVar6 + 10) = 0;
        *(undefined2 *)(iVar6 + 0xc) = 0;
        DEDR06_13_DEC_83_0002(0,iVar6,uVar10,0,0,iVar5,uVar9);
        uVar9 = 2;
      }
      else {
        uVar9 = 0xfef9;
      }
      return uVar9;
    }
    pcVar8 = (char *)((uint)bStack_13 * 8 + 1);
    pcVar7 = (char *)(iVar6 + *(int *)(iVar6 + 6) + 8);
    iVar4 = *(int *)(iVar6 + 2);
    do {
      iStack_10 = iVar4;
      iVar4 = iStack_10;
      if (iStack_10 == 0) goto LAB_000d_01f7;
      do {
        if (iVar4 == 0) break;
        iVar4 = iVar4 + -1;
        pcVar2 = pcVar8;
        pcVar8 = pcVar8 + 1;
        pcVar1 = pcVar7;
        pcVar7 = pcVar7 + 1;
        bVar12 = *pcVar1 == *pcVar2;
      } while (bVar12);
    } while (bVar12);
    iStack_10 = iStack_10 - iVar4;
LAB_000d_01f7:
    iStack_10 = iStack_10 + -1;
    if (iStack_10 != -1) {
      bStack_13 = bStack_13 + 1;
    }
  } while( true );
}


// ---- DEBORD_12_APR_84_02d7 @ 000d:02d7

undefined2 DEBORD_12_APR_84_02d7(undefined2 param_1,undefined4 param_2)

{
  undefined1 uVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  uVar5 = (undefined2)((ulong)*(undefined4 *)(iVar2 + 6) >> 0x10);
  iVar3 = iVar2;
  UTARI2_0002(0x12,(int)*(undefined4 *)(iVar2 + 6),uVar5);
  do {
    uVar1 = DEINPT_08_MAY_84_0a1c(iVar2,uVar4);
                    /* WARNING: Switch is manually overridden */
    switch(uVar1) {
    default:
      DEHK07_31_OCT_83_0002(0xfef9,iVar2,uVar4);
      break;
    case 6:
      *(undefined2 *)(iVar3 + 5) = 0;
      uVar4 = DESING_18_JAN_85_04c0(iVar2,uVar4);
      return uVar4;
    case 7:
      return 2;
    }
  } while( true );
}


// ---- FUN_000d_0366 @ 000d:0366

void FUN_000d_0366(undefined1 param_1,undefined1 *param_2,undefined1 *param_3,undefined4 param_4)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined2 uVar3;
  int iVar4;
  int iVar5;
  undefined1 *puVar6;
  undefined1 *puVar7;
  undefined1 *puVar8;
  undefined1 *puVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  
  uVar10 = (undefined2)((ulong)param_4 >> 0x10);
  iVar5 = (int)param_4;
  uVar11 = (undefined2)((ulong)param_3 >> 0x10);
  puVar6 = (undefined1 *)param_3;
  DEDR05_06_JAN_84_0002(0,puVar6,uVar11,0,0,iVar5,uVar10);
  uVar12 = (undefined2)((ulong)param_2 >> 0x10);
  puVar7 = (undefined1 *)param_2;
  puVar8 = puVar7;
  UTARI2_0002(0x12,puVar7,uVar12);
  uVar3 = DEOB04_12_JUL_83_0002(0,puVar8,uVar12);
  *(undefined2 *)(puVar6 + 7) = uVar3;
  puVar9 = puVar6;
  for (iVar4 = 0x16; iVar4 != 0; iVar4 = iVar4 + -1) {
    puVar2 = puVar8;
    puVar8 = puVar8 + 1;
    puVar1 = puVar9;
    puVar9 = puVar9 + 1;
    *puVar2 = *puVar1;
  }
  *(undefined2 *)(puVar7 + 8) = *(undefined2 *)(puVar6 + 10);
  *(undefined2 *)(puVar7 + 10) = *(undefined2 *)(puVar6 + 0xc);
  *(undefined2 *)(puVar7 + 0xc) = *(undefined2 *)(puVar6 + 0x13);
  *(undefined2 *)(puVar7 + 0xe) = *(undefined2 *)(puVar6 + 0x11);
  DEDR12_21_DEC_83_0002(0xfffe,puVar7,uVar12,iVar5,uVar10);
  *(undefined1 *)((int)*(undefined4 *)(iVar5 + 0x1a) + 0x27) = param_1;
  return;
}


// ---- DEBORD_12_APR_84_041f @ 000d:041f

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int __stdcall16far DEBORD_12_APR_84_041f(undefined1 *param_1)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined1 uVar3;
  int iVar4;
  uint uVar5;
  undefined1 *puVar6;
  undefined1 *puVar7;
  undefined1 *puVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 unaff_SS;
  undefined1 auStack_100 [190];
  undefined2 uStack_42;
  int iStack_40;
  undefined1 *puStack_3e;
  undefined1 *puStack_3c;
  undefined1 local_2f [3];
  undefined2 local_2c;
  undefined1 local_2a [5];
  undefined2 local_25;
  uint local_23;
  undefined1 *local_14;
  undefined2 uStack_12;
  undefined2 local_10;
  undefined2 local_e;
  int local_c;
  undefined2 local_a;
  int local_8;
  undefined1 *puStack_6;
  
  uVar9 = (undefined2)((ulong)param_1 >> 0x10);
  puVar6 = (undefined1 *)param_1;
  puStack_6 = (undefined1 *)((ulong)*(undefined4 *)(puVar6 + 2) >> 0x10);
  local_8 = (int)*(undefined4 *)(puVar6 + 2);
  uVar10 = (undefined2)((ulong)*(undefined4 *)(puVar6 + 6) >> 0x10);
  local_10 = (undefined2)*(undefined4 *)(puVar6 + 6);
  puVar7 = puVar6;
  local_e = uVar10;
  UTARI2_0002();
  local_a = (undefined2)((ulong)*(undefined4 *)(puVar6 + 0x1a) >> 0x10);
  local_c = (int)*(undefined4 *)(puVar6 + 0x1a);
  local_2f[0] = *(undefined1 *)(local_c + 0x27);
  if (*(byte *)(local_8 + 3) < 2) {
    local_14 = puVar7;
    uStack_12 = uVar10;
    if (*(char *)(local_8 + 3) == '\x01') {
      iVar4 = DEBORD_12_APR_84_02d7();
    }
    else {
      local_2c = *(undefined2 *)(puVar7 + 5);
      *(undefined2 *)(puVar7 + 5) = 0;
      iVar4 = DESING_18_JAN_85_04c0();
      uVar10 = uStack_12;
      local_2f._1_2_ = iVar4;
      if (-1 < iVar4) {
        puVar7 = local_2a;
        puVar8 = local_14;
        for (iVar4 = 0x16; iVar4 != 0; iVar4 = iVar4 + -1) {
          puVar2 = puVar7;
          puVar7 = puVar7 + 1;
          puVar1 = puVar8;
          puVar8 = puVar8 + 1;
          *puVar2 = *puVar1;
        }
        local_23 = DEOB04_12_JUL_83_0002();
        local_25 = 0x7ffe;
        puStack_3c = local_2a;
        puStack_3e = auStack_100;
        iStack_40 = 0x192;
        uStack_42 = 0x4f4;
        DEDR06_13_DEC_83_0002();
        do {
          uVar3 = DEINPT_08_MAY_84_0a1c();
                    /* WARNING: Switch is manually overridden */
          switch(uVar3) {
          case 0:
            puStack_3c = (undefined1 *)(local_8 + 0x18);
            iStack_40 = local_8 + 0x1c;
            puStack_3e = puStack_6;
            uStack_42 = 0x53a;
            uVar5 = switchD_000d:0311::caseD_25();
            goto LAB_000d_0559;
          case 1:
            puStack_3c = (undefined1 *)(local_8 + 0x18);
            iStack_40 = local_8 + 0x1c;
            puStack_3e = puStack_6;
            uStack_42 = 0x559;
            uVar5 = FUN_000d_00e9();
LAB_000d_0559:
            local_2f._1_2_ = uVar5;
            if (1 < (int)uVar5) {
              local_2f = (undefined1  [3])((uint3)uVar5 << 8);
            }
            break;
          default:
            local_2f._1_2_ = 0xfef9;
            break;
          case 6:
            puStack_3c = (undefined1 *)*(undefined4 *)(puVar6 + 6);
            puStack_3e = (undefined1 *)local_2f._0_2_;
            iStack_40 = 0x57f;
            FUN_000d_0366();
            return 2;
          case 7:
            *(undefined2 *)(local_14 + 5) = local_2c;
            local_23 = local_23 & 0xbfff;
            iVar4 = DESING_18_JAN_85_04c0();
            return iVar4;
          case 9:
            puStack_3c = local_2f;
            puStack_3e = (undefined1 *)0x5c0;
            uVar10 = FUN_000d_0184();
            local_2f._1_2_ = uVar10;
          }
          if (0x7fff < (uint)local_2f._1_2_) {
            DEHK07_31_OCT_83_0002();
          }
        } while( true );
      }
    }
  }
  else {
    iVar4 = -0x101;
  }
  return iVar4;
}


