// ---- FUN_0001_0002 @ 0001:0002

int FUN_0001_0002(undefined4 param_1)

{
  uint uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 unaff_DS;
  
  uVar1 = FUN_0001_0087();
  if (uVar1 != 2) {
    *(undefined2 *)0x8 = 0;
  }
  if ((uVar1 == 0) || (6 < uVar1)) {
    if (uVar1 == 8) {
      uVar4 = (undefined2)((ulong)param_1 >> 0x10);
      uVar3 = (undefined2)param_1;
      iVar2 = DEDR08_13_DEC_83_0002(uVar3,uVar4);
      *(int *)0x0 = iVar2;
      if (-1 < iVar2) {
        iVar2 = DEDR07_13_DEC_83_0002(uVar3,uVar4);
        *(int *)0x0 = iVar2;
        if (-1 < iVar2) {
          iVar2 = DESING_18_JAN_85_030e(uVar3,uVar4);
          *(int *)0x0 = iVar2;
          if (-1 < iVar2) {
            FUN_0001_007a(1);
            iVar2 = *(int *)0x0;
          }
        }
      }
    }
    else {
      iVar2 = -0x1a1;
    }
  }
  else {
    iVar2 = 2;
  }
  return iVar2;
}


// ---- FUN_0001_007a @ 0001:007a

void FUN_0001_007a(undefined2 param_1)

{
  undefined2 unaff_DS;
  
  *(undefined2 *)0x6 = param_1;
  return;
}


// ---- FUN_0001_0087 @ 0001:0087

undefined2 __cdecl16near FUN_0001_0087(void)

{
  undefined2 unaff_DS;
  
  return *(undefined2 *)0x6;
}


// ---- FUN_0001_008f @ 0001:008f

int FUN_0001_008f(undefined2 *param_1,undefined4 param_2,undefined4 param_3)

{
  int iVar1;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined1 local_6 [4];
  
  *param_1 = 0;
  ((undefined2 *)param_1)[1] = 0;
  iVar1 = DEACC2_15_FEB_84_0081
                    (local_6,unaff_SS,(int)param_2,(int)((ulong)param_2 >> 0x10),0,(int)param_3,
                     (int)((ulong)param_3 >> 0x10));
  *(int *)0x0 = iVar1;
  if (-1 < iVar1) {
    iVar1 = 2;
  }
  return iVar1;
}


// ---- FUN_0001_00cc @ 0001:00cc

int FUN_0001_00cc(undefined2 *param_1,undefined4 param_2,undefined4 param_3)

{
  int iVar1;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined1 local_6 [4];
  
  *param_1 = 0;
  ((undefined2 *)param_1)[1] = 0;
  iVar1 = DEACC2_15_FEB_84_0081
                    ((int)param_2,(int)((ulong)param_2 >> 0x10),local_6,unaff_SS,0,(int)param_3,
                     (int)((ulong)param_3 >> 0x10));
  *(int *)0x0 = iVar1;
  if (-1 < iVar1) {
    iVar1 = 2;
  }
  return iVar1;
}


// ---- FUN_0001_0109 @ 0001:0109

undefined2 FUN_0001_0109(undefined4 param_1)

{
  uint uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined1 local_f;
  undefined2 local_e;
  int local_a;
  int iStack_8;
  undefined1 local_6 [4];
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  uVar3 = (undefined2)param_1;
  uVar1 = DEACC2_15_FEB_84_030c(0,uVar3,uVar4);
  *(uint *)0x0 = uVar1;
  if (0x7fff < uVar1) {
    DEHK07_31_OCT_83_0002(uVar1,uVar3,uVar4);
  }
  uVar1 = DEACC2_15_FEB_84_0446(uVar3,uVar4);
  *(uint *)0x0 = uVar1;
  if (0x7fff < uVar1) {
    uVar1 = DEHK07_31_OCT_83_0002(uVar1,uVar3,uVar4);
  }
  DEPRMP_09_MAY_84_03e0(1,uVar1 & 0xff00,uVar3,uVar4);
  iVar2 = DEACC2_15_FEB_84_0081(&local_a,unaff_SS,local_6,unaff_SS,0,uVar3,uVar4);
  *(int *)0x0 = iVar2;
  if (-1 < iVar2) {
    if (iStack_8 == 0 && local_a == 0) {
      local_e = 10;
      local_f = 0xe;
      DEHK11_26_JUN_84_0286(&local_f,unaff_SS,uVar3,uVar4);
    }
    else {
      DEHK11_26_JUN_84_0232(local_a,iStack_8,uVar3,uVar4);
    }
  }
  return 2;
}


// ---- FUN_0001_01bb @ 0001:01bb

int FUN_0001_01bb(undefined4 param_1)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  int local_20;
  int local_1e;
  undefined2 local_1c;
  undefined2 local_1a;
  int local_18;
  int local_16;
  int local_14;
  int local_12;
  undefined1 local_c [4];
  undefined1 local_8 [6];
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  local_1a = (undefined2)((ulong)*(undefined4 *)(iVar2 + 2) >> 0x10);
  local_1c = (undefined2)*(undefined4 *)(iVar2 + 2);
  iVar1 = DEACC2_15_FEB_84_0081(local_c,unaff_SS,local_8,unaff_SS,0,iVar2,uVar3);
  *(int *)0x0 = iVar1;
  if (-1 < iVar1) {
    iVar1 = DEOB09_12_JUL_83_0002(&local_14,unaff_SS,local_c._0_2_,local_c._2_2_,iVar2,uVar3);
    *(int *)0x0 = iVar1;
  }
  if (-1 < iVar1) {
    local_18 = local_14;
    local_16 = local_12;
    iVar1 = DEOB09_12_JUL_83_0002
                      (&local_14,unaff_SS,(int)local_8._0_4_,SUB42(local_8._0_4_,2),iVar2,uVar3);
    *(int *)0x0 = iVar1;
    if (-1 < iVar1) {
      local_20 = local_18 - local_14;
      local_1e = local_16 - local_12;
      iVar1 = DEWSTR_09_MAY_84_0199(iVar2,uVar3);
      *(int *)0x0 = iVar1;
      if (-1 < iVar1) {
        iVar1 = DEWSTR_09_MAY_84_0cca
                          (&local_20,unaff_SS,(int)local_8._0_4_,SUB42(local_8._0_4_,2),iVar2,uVar3)
        ;
        *(int *)0x0 = iVar1;
        if (-1 < iVar1) {
          iVar1 = 2;
        }
      }
    }
  }
  return iVar1;
}


// ---- FUN_0001_027b @ 0001:027b

undefined2 FUN_0001_027b(int *param_1,undefined4 param_2)

{
  undefined2 uVar1;
  int iVar2;
  int iVar3;
  
  iVar3 = (int)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  DEFI07_31_OCT_83_0002(0xff,3,0,0,iVar2,iVar3);
  *param_1 = iVar2;
  ((int *)param_1)[1] = iVar3;
  if (iVar3 == 0 && iVar2 == 0) {
    uVar1 = 0xfe4a;
  }
  else {
    uVar1 = 2;
  }
  return uVar1;
}


// ---- FUN_0001_02b1 @ 0001:02b1

int FUN_0001_02b1(undefined4 param_1)

{
  byte bVar2;
  int iVar1;
  
  bVar2 = (byte)((param_1._2_2_ | (uint)param_1) >> 8);
  if (((param_1._2_2_ | (uint)param_1) == 0) || (*(char *)((uint)param_1 + 4) == '\x01')) {
    iVar1 = CONCAT11(bVar2,0xff);
  }
  else {
    iVar1 = (uint)bVar2 << 8;
  }
  return iVar1;
}


// ---- FUN_0001_02d0 @ 0001:02d0

int FUN_0001_02d0(int param_1,undefined4 param_2)

{
  undefined1 uVar1;
  undefined4 uVar2;
  char cVar3;
  int iVar4;
  undefined2 uVar5;
  uint uVar6;
  undefined2 uVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  undefined2 unaff_DS;
  bool bVar11;
  undefined1 auStack_100 [178];
  undefined2 uStack_4e;
  undefined2 uStack_4c;
  undefined2 uStack_4a;
  int iStack_48;
  int iStack_46;
  int iStack_44;
  int iStack_42;
  undefined1 *puStack_40;
  undefined4 local_2c;
  int iStack_2a;
  undefined4 local_1e;
  int local_16;
  int iStack_14;
  undefined4 local_a;
  
  iVar4 = 2;
  *(undefined2 *)0x0 = 2;
  *(undefined2 *)0x2 = 2;
  *(undefined2 *)0x4 = 2;
  iVar10 = (int)((ulong)param_2 >> 0x10);
  iVar9 = (int)param_2;
  uVar2 = *(undefined4 *)(iVar9 + 2);
  if (param_1 != 1) {
    if (param_1 == 2) {
      uVar5 = DEACC2_15_FEB_84_01d5();
      *(undefined2 *)0x0 = uVar5;
      FUN_0001_007a();
      iVar4 = *(int *)0x0;
    }
    else {
      uVar5 = 5;
      puStack_40 = (undefined1 *)0x331;
      iVar4 = DEACC2_15_FEB_84_0081();
      *(int *)0x0 = iVar4;
      if (-1 < iVar4) {
        iVar4 = iVar10;
        if (param_1 == 6) {
          uVar5 = DEFI04_10_MAY_84_0002();
          *(undefined2 *)0x0 = uVar5;
          uVar5 = 0x27;
          uVar6 = DEDLTE_01_JUN_84_16a1();
          *(uint *)0x2 = uVar6;
          if ((*(int *)0x0 < 0) || (iVar4 = iStack_2a, 0x7fff < uVar6)) {
            uVar5 = 5;
            uVar7 = DEACC2_15_FEB_84_01d5();
            *(undefined2 *)0x4 = uVar7;
            FUN_0001_007a();
            iVar4 = iVar10;
          }
        }
        bVar11 = iStack_14 == 0 && local_16 == 0;
        iVar8 = 0;
        if (iStack_14 != 0 || local_16 != 0) {
          uVar5 = 0x7d;
          DERASE_08_NOV_83_0002();
          iVar4 = (int)((ulong)local_1e >> 0x10);
          iVar8 = (int)local_1e;
          bVar11 = iVar4 == 0 && iVar8 == 0;
        }
        if ((!bVar11) && (*(int *)(local_16 + 3) == *(int *)(iVar8 + 3))) {
          uVar7 = FUN_0001_027b();
          *(undefined2 *)0x0 = uVar7;
          cVar3 = FUN_0001_02b1();
          if ((cVar3 == -1) || (*(char *)(local_16 + 5) == '\x01')) {
            puStack_40 = (undefined1 *)0x80fb;
          }
          else {
            puStack_40 = (undefined1 *)0x80ff;
          }
          iStack_44 = 0x430;
          iStack_42 = uVar5;
          uVar5 = DERASE_08_NOV_83_0085();
          *(undefined2 *)0x4 = uVar5;
          uVar5 = DERASE_08_NOV_83_003d();
          *(undefined2 *)0x2 = uVar5;
          uVar5 = 0x7d;
          DERASE_08_NOV_83_0025();
        }
        if (((param_1 == 5) || (param_1 == 3)) && (*(char *)((int)local_a + 5) == '\x01')) {
          uVar7 = FUN_0001_027b();
          *(undefined2 *)0x0 = uVar7;
          uVar7 = FUN_0001_027b();
          *(undefined2 *)0x0 = uVar7;
          cVar3 = FUN_0001_02b1();
          if (cVar3 == '\0') {
            cVar3 = FUN_0001_02b1();
            if (cVar3 == -1) {
              uVar7 = DEBLKU_16_FEB_83_0323();
            }
            else {
              uVar7 = DEBLKU_16_FEB_83_03d5();
            }
            uVar5 = 0xb;
            *(undefined2 *)0x0 = uVar7;
            iVar4 = *(int *)0x0;
            if (iVar4 < 0) goto LAB_0001_0544;
          }
        }
        uVar7 = uVar5;
        if (param_1 != 4) goto LAB_0001_050b;
        if (*(char *)(local_16 + 5) != '\x01') goto LAB_0001_050b;
        uVar5 = FUN_0001_027b();
        *(undefined2 *)0x0 = uVar5;
        cVar3 = FUN_0001_02b1();
        if (cVar3 != '\0') goto LAB_0001_050b;
        uVar5 = 0xb;
        iVar4 = DEBLKU_16_FEB_83_0323();
        *(int *)0x0 = iVar4;
        do {
          uVar7 = uVar5;
          if (iVar4 < 0) goto LAB_0001_057e;
LAB_0001_050b:
          if ((param_1 != 4) && (param_1 != 3)) goto LAB_0001_05cc;
          cVar3 = *(char *)(local_16 + 5);
          iVar4 = CONCAT11((char)((uint)param_1 >> 8),cVar3);
          if ((cVar3 != '\x03') && (cVar3 != '\x04')) goto LAB_0001_0580;
          uVar5 = 0x12a;
          iVar4 = DEFI04_10_MAY_84_0002();
          *(int *)0x0 = iVar4;
LAB_0001_0544:
        } while (iVar4 < 0);
        puStack_40 = auStack_100;
        uVar7 = 0x27;
        iStack_44 = 0x578;
        iStack_42 = uVar5;
        iVar4 = DEDLTE_01_JUN_84_0754();
        *(int *)0x0 = iVar4;
LAB_0001_057e:
        if (-1 < iVar4) {
LAB_0001_0580:
          uStack_4a = CONCAT11((char)((uint)iVar4 >> 8),3);
          uVar5 = uVar7;
          if (*(char *)(local_16 + 5) != '\x03') {
            uVar5 = 0x27;
            uStack_4e = 0x59b;
            uStack_4c = uVar7;
            iStack_48 = local_16;
            iStack_46 = iStack_14;
            iStack_44 = iVar9;
            iStack_42 = iVar10;
            uStack_4a = DEDLTE_01_JUN_84_0e00();
            *(undefined2 *)0x0 = uStack_4a;
          }
          uVar7 = (undefined2)((ulong)uVar2 >> 0x10);
          iVar4 = (int)uVar2;
          uVar1 = *(undefined1 *)(iVar4 + 3);
          *(undefined1 *)(iVar4 + 3) = 1;
          uStack_4a = CONCAT11((char)((uint)uStack_4a >> 8),4);
          uStack_4e = 0x5bf;
          uStack_4c = uVar5;
          iStack_48 = local_16;
          iStack_46 = iStack_14;
          iStack_44 = iVar9;
          iStack_42 = iVar10;
          uVar5 = DEDLTE_01_JUN_84_0e00();
          *(undefined2 *)0x0 = uVar5;
          *(undefined1 *)(iVar4 + 3) = uVar1;
LAB_0001_05cc:
          iVar4 = *(int *)0x0;
          if ((-1 < iVar4) && (iVar4 = *(int *)0x2, -1 < iVar4)) {
            iVar4 = *(int *)0x4;
          }
        }
      }
    }
  }
  return iVar4;
}


// ---- DEACC1_11_MAY_84_05e5 @ 0001:05e5

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int __stdcall16far DEACC1_11_MAY_84_05e5(undefined4 param_1)

{
  undefined2 uVar1;
  int iVar2;
  uint uVar3;
  byte extraout_AH;
  undefined2 uVar4;
  undefined2 uVar5;
  
  uVar1 = _UNK_0001_0000;
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  uVar4 = (undefined2)param_1;
  iVar2 = FUN_0001_0002(uVar4,uVar5);
  *(int *)0x0 = iVar2;
  if (-1 < iVar2) {
    uVar3 = FUN_0001_0087();
    if ((uVar3 == 1) || (uVar3 == 6)) {
      iVar2 = -0x22f;
    }
    else {
      DEPRMP_09_MAY_84_043f(uVar3 & 0xff00,uVar4,uVar5);
      DEPRMP_09_MAY_84_03e0(CONCAT11(extraout_AH,1),(uint)extraout_AH << 8,uVar4,uVar5);
      iVar2 = 2;
    }
  }
  return iVar2;
}


// ---- FUN_0001_064a @ 0001:064a

void FUN_0001_064a(undefined1 param_1,uint *param_2)

{
  uint *puVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_2 >> 0x10);
  puVar1 = (uint *)param_2;
  if (puVar1[1] < *param_2) {
    *(undefined1 *)((int)puVar1 + puVar1[1] + 8) = param_1;
    puVar1[1] = puVar1[1] + 1;
  }
  return;
}


// ---- FUN_0001_066a @ 0001:066a

void FUN_0001_066a(char param_1,undefined4 param_2,undefined4 param_3)

{
  char cVar1;
  undefined1 uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  uint local_4;
  
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  iVar3 = (int)param_2;
  *(undefined2 *)(iVar3 + 6) = 0;
  *(undefined2 *)(iVar3 + 2) = 0;
  *(undefined2 *)(iVar3 + 4) = 0;
  local_4 = 0;
  FUN_0001_064a(0x27,iVar3,uVar4);
  while( true ) {
    uVar5 = (undefined2)((ulong)param_3 >> 0x10);
    uVar2 = (undefined1)(local_4 >> 8);
    if (*(uint *)((int)param_3 + 4) < local_4) break;
    cVar1 = *(char *)((int)param_3 + local_4 + 8);
    uVar5 = 0x27;
    if ((cVar1 == '\'') || (uVar5 = CONCAT11(uVar2,param_1), param_1 == cVar1)) {
      FUN_0001_064a(uVar5,iVar3,uVar4);
    }
    FUN_0001_064a(cVar1,iVar3,uVar4);
    local_4 = local_4 + 1;
  }
  FUN_0001_064a(CONCAT11(uVar2,0x27),iVar3,uVar4);
  if (*(int *)(iVar3 + 2) != 0) {
    *(int *)(iVar3 + 4) = *(int *)(iVar3 + 6) + *(int *)(iVar3 + 4) + -1;
  }
  return;
}


// ---- FUN_0001_06fc @ 0001:06fc

undefined2 FUN_0001_06fc(undefined4 param_1,undefined4 param_2)

{
  undefined4 uVar1;
  int iVar2;
  undefined1 uVar4;
  uint uVar3;
  int iVar5;
  int iVar6;
  undefined2 uVar7;
  int iVar8;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  int iVar9;
  int iVar10;
  undefined1 local_13;
  undefined1 uStack_12;
  undefined1 uStack_11;
  undefined2 uStack_10;
  int local_e;
  undefined2 uStack_c;
  undefined2 local_a;
  undefined2 uStack_8;
  int local_6;
  int iStack_4;
  
  uVar7 = (undefined2)((ulong)param_2 >> 0x10);
  iVar5 = (int)param_2;
  uVar1 = *(undefined4 *)(iVar5 + 2);
  uStack_10 = (undefined2)((ulong)uVar1 >> 0x10);
  uStack_12 = (undefined1)uVar1;
  uStack_11 = (undefined1)((ulong)uVar1 >> 8);
  uStack_8 = (undefined2)((ulong)*(undefined4 *)(iVar5 + 0x24) >> 0x10);
  local_a = (undefined2)*(undefined4 *)(iVar5 + 0x24);
  uStack_c = (undefined2)((ulong)*(undefined4 *)(iVar5 + 0x114) >> 0x10);
  local_e = (int)*(undefined4 *)(iVar5 + 0x114);
  iVar8 = (int)((ulong)param_1 >> 0x10);
  iVar2 = 0;
  iVar6 = (int)param_1;
  iVar9 = 0;
  iVar10 = 0;
  do {
    uVar4 = (undefined1)((uint)iVar2 >> 8);
    DEFI07_31_OCT_83_0002(CONCAT11(uVar4,0xff),CONCAT11(uVar4,3),iVar9,iVar10,(int)param_1,iVar8);
    _local_6 = CONCAT22(iVar8,iVar6);
    if (iVar8 == 0 && iVar6 == 0) {
      return 0xfe4a;
    }
    iVar2 = *(int *)(iVar6 + 0x12) * *(int *)(iVar6 + 0x14);
    *(int *)(local_e + 2) = iVar2;
    iVar2 = iVar2 * 2;
    iVar9 = iVar6;
    iVar10 = iVar8;
  } while (*(int *)(iVar6 + iVar2 + 0x16) != -1);
  DEEX01_12_JUL_83_0002(*(undefined2 *)(local_e + 2),local_e + 8,uStack_c,iVar6 + 0x16,iVar8);
  *(undefined2 *)(local_e + 6) = 0;
  *(int *)(local_e + 4) = *(int *)(local_e + 2) + -1;
  uVar3 = DECNFG_21_JUN_84_0239(&local_13,unaff_SS,0x42,0x18,unaff_DS,iVar5,uVar7);
  if (0x7fff < uVar3) {
    local_13 = 0x5c;
  }
  FUN_0001_066a(CONCAT11(uStack_12,local_13),local_a,uStack_8,local_e,uStack_c);
  *(undefined1 *)(CONCAT11(uStack_11,uStack_12) + 0xad) = 0xff;
  return 2;
}


// ---- DEACC1_11_MAY_84_07f1 @ 0001:07f1

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int __stdcall16far DEACC1_11_MAY_84_07f1(undefined4 param_1)

{
  undefined2 uVar1;
  int iVar2;
  int iVar3;
  uint uVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  undefined1 local_10 [4];
  undefined1 local_c [4];
  undefined1 local_8 [4];
  
  uVar1 = _UNK_0001_0000;
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  iVar2 = FUN_0001_0002(iVar5,uVar6);
  *(int *)0x0 = iVar2;
  if (-1 < iVar2) {
    iVar3 = FUN_0001_0087();
    if ((iVar3 == 1) || (iVar3 == 6)) {
      iVar2 = -0x22f;
    }
    else {
      iVar2 = DEACC2_15_FEB_84_0081(local_8,unaff_SS,local_c,unaff_SS,0,iVar5,uVar6);
      *(int *)0x0 = iVar2;
      if (-1 < iVar2) {
        uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar5 + 0x24) >> 0x10);
        iVar2 = (int)*(undefined4 *)(iVar5 + 0x24);
        if (*(int *)(iVar2 + 2) == 0) {
          iVar2 = FUN_0001_06fc(local_8._0_2_,local_8._2_2_,iVar5,uVar6);
          *(int *)0x0 = iVar2;
          return iVar2;
        }
        iVar2 = DEFR03_22_MAR_84_033b
                          (0,*(undefined2 *)(iVar2 + 2),iVar2 + *(int *)(iVar2 + 6) + 8,uVar7,0x20fb
                           ,local_10,unaff_SS,local_8._0_2_,local_8._2_2_,iVar5,uVar6);
        *(int *)0x0 = iVar2;
      }
      if (-1 < iVar2) {
        iVar2 = DEACC2_15_FEB_84_0002(local_8._0_2_,local_8._2_2_,iVar5,uVar6);
        *(int *)0x0 = iVar2;
        if (-1 < iVar2) {
          iVar2 = DEACC2_15_FEB_84_00ef
                            (local_10._0_2_,local_10._2_2_,local_c._0_2_,local_c._2_2_,0,iVar5,uVar6
                            );
          *(int *)0x0 = iVar2;
          if (-1 < iVar2) {
            if (iVar3 == 2) {
              FUN_0001_007a(5);
            }
            uVar4 = DEACC2_15_FEB_84_04f5(iVar5,uVar6);
            *(uint *)0x0 = uVar4;
            if (0x7fff < uVar4) {
              DEHK07_31_OCT_83_0002(uVar4,iVar5,uVar6);
            }
            uVar6 = FUN_0001_0109(iVar5,uVar6);
            *(undefined2 *)0x0 = uVar6;
            iVar2 = 2;
          }
        }
      }
    }
  }
  return iVar2;
}


// ---- FUN_0001_091a @ 0001:091a

int FUN_0001_091a(char param_1,undefined2 param_2,undefined2 param_3,int param_4,int param_5,
                 undefined4 param_6,undefined4 param_7)

{
  int iVar1;
  uint uVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined1 local_24 [2];
  int local_22;
  int local_20;
  undefined2 local_1e;
  undefined2 local_1c;
  int local_1a;
  int local_18;
  int local_16;
  undefined2 local_14;
  undefined4 local_12;
  undefined4 local_e;
  undefined4 local_a;
  
  uVar5 = (undefined2)((ulong)param_7 >> 0x10);
  iVar3 = (int)param_7;
  local_a = *(undefined4 *)(iVar3 + 2);
  local_14 = (undefined2)((ulong)local_a >> 0x10);
  iVar1 = (int)local_a;
  if (param_5 == 0 && param_4 == 0) {
    local_16 = iVar1 + 0x14;
    local_12 = (int *)CONCAT22(local_14,(int *)(iVar1 + 0x1c));
    local_e = (int *)CONCAT22(local_14,(int *)(iVar1 + 0x18));
    local_1a = *local_12 - *(int *)(iVar1 + 0x18);
    local_18 = *(int *)(iVar1 + 0x1e) - *(int *)(iVar1 + 0x1a);
    uVar6 = (undefined2)((ulong)param_6 >> 0x10);
    iVar4 = (int)param_6;
    local_22 = local_1a + *(int *)(iVar4 + 8);
    local_20 = local_18 + *(int *)(iVar4 + 10);
    local_1c = *(undefined2 *)(iVar4 + 0xe);
    local_1e = *(undefined2 *)(iVar4 + 0xc);
    iVar1 = DEHK06_17_FEB_84_0261(local_24,unaff_SS,&local_22,unaff_SS,iVar3,uVar5);
    *(int *)0x0 = iVar1;
    if (-1 < iVar1) {
      DEFR02_11_MAR_84_0002(local_18,local_1a,iVar4,uVar6);
      *local_e = *local_12;
      ((int *)local_e)[1] = ((int *)local_12)[1];
      if (param_1 == -1) {
        uVar2 = FUN_0001_01bb(iVar3,uVar5);
        *(uint *)0x0 = uVar2;
        if (0x7fff < uVar2) {
          DEHK07_31_OCT_83_0002(uVar2,iVar3,uVar5);
        }
      }
      uVar5 = FUN_0001_0109(iVar3,uVar5);
      *(undefined2 *)0x0 = uVar5;
      iVar1 = 2;
    }
  }
  else {
    iVar1 = -0x146;
  }
  return iVar1;
}


// ---- DEACC1_11_MAY_84_0a16 @ 0001:0a16

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int __stdcall16far DEACC1_11_MAY_84_0a16(undefined4 param_1)

{
  undefined2 uVar1;
  int iVar2;
  int iVar3;
  uint uVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  undefined1 local_17 [7];
  undefined1 local_10 [4];
  undefined1 local_c [4];
  undefined1 local_8 [4];
  
  uVar1 = _UNK_0001_0000;
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  iVar2 = (int)*(undefined4 *)(iVar5 + 2);
  local_17._1_2_ = iVar2;
  iVar3 = FUN_0001_0002(iVar5,uVar6);
  *(int *)0x0 = iVar3;
  if (-1 < iVar3) {
    iVar3 = FUN_0001_0087();
    if ((iVar3 == 1) || (iVar3 == 6)) {
      return -0x22f;
    }
    if ((iVar3 == 2) || (iVar3 == 5)) {
      local_17[0] = 0xff;
      FUN_0001_007a(3);
    }
    else if (iVar3 == 4) {
      local_17._0_2_ = iVar2 << 8;
    }
    else if (iVar3 == 3) {
      local_17[0] = 0xff;
    }
    iVar3 = DEACC2_15_FEB_84_04f5(iVar5,uVar6);
    *(int *)0x0 = iVar3;
  }
  if (-1 < iVar3) {
    iVar3 = FUN_0001_00cc(local_c,unaff_SS,local_8,unaff_SS,iVar5,uVar6);
    *(int *)0x0 = iVar3;
    if (-1 < iVar3) {
      uVar4 = FUN_0001_091a(local_17._0_2_,local_10,unaff_SS,0,0,local_8._0_2_,local_8._2_2_,iVar5,
                            uVar6);
      *(uint *)0x0 = uVar4;
      if (0x7fff < uVar4) {
        DEHK07_31_OCT_83_0002(uVar4,iVar5,uVar6);
        uVar6 = FUN_0001_0109(iVar5,uVar6);
        *(undefined2 *)0x0 = uVar6;
      }
      iVar3 = *(int *)0x0;
    }
  }
  return iVar3;
}


// ---- FUN_0001_0af5 @ 0001:0af5

int FUN_0001_0af5(undefined2 param_1,undefined2 param_2,int param_3,int param_4,undefined4 param_5,
                 undefined4 param_6)

{
  int iVar1;
  uint uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined1 local_26 [20];
  undefined4 local_12;
  undefined4 local_e;
  undefined4 local_a;
  undefined4 local_6;
  
  uVar4 = (undefined2)((ulong)param_6 >> 0x10);
  iVar3 = (int)param_6;
  local_6 = *(undefined4 *)(iVar3 + 2);
  uVar5 = (undefined2)((ulong)local_6 >> 0x10);
  iVar1 = (int)local_6;
  if (param_4 == 0 && param_3 == 0) {
    local_12 = (undefined2 *)CONCAT22(uVar5,(undefined2 *)(iVar1 + 0x14));
    local_e = (undefined2 *)CONCAT22(uVar5,(undefined2 *)(iVar1 + 0x1c));
    local_a = (undefined2 *)CONCAT22(uVar5,(undefined2 *)(iVar1 + 0x18));
    uVar6 = (undefined2)((ulong)param_5 >> 0x10);
    iVar1 = DEACC2_15_FEB_84_004e
                      (*(undefined2 *)(iVar1 + 0x16),*local_12,(int)param_5,uVar6,iVar3,uVar4);
    *(int *)0x0 = iVar1;
    if (-1 < iVar1) {
      iVar1 = DEFR03_22_MAR_84_02b0(0xff,local_26,unaff_SS,(int)param_5,uVar6,iVar3,uVar4);
      *(int *)0x0 = iVar1;
      if (-1 < iVar1) {
        DEFR02_11_MAR_84_0002
                  (((undefined2 *)local_12)[1],*local_12,(int)local_26._0_4_,SUB42(local_26._0_4_,2)
                  );
        uVar2 = DEACC2_15_FEB_84_00ef((int)local_26._0_4_,SUB42(local_26._0_4_,2),0,0,0,iVar3,uVar4)
        ;
        *(uint *)0x0 = uVar2;
        if (uVar2 < 0x8000) {
          uVar5 = *local_12;
          *local_a = uVar5;
          *local_e = uVar5;
          uVar5 = ((undefined2 *)local_12)[1];
          ((undefined2 *)local_a)[1] = uVar5;
          ((undefined2 *)local_e)[1] = uVar5;
          uVar4 = FUN_0001_0109(iVar3,uVar4);
          *(undefined2 *)0x0 = uVar4;
          iVar1 = 2;
        }
        else {
          uVar4 = DEACC2_15_FEB_84_0002((int)local_26._0_4_,SUB42(local_26._0_4_,2),iVar3,uVar4);
          *(undefined2 *)0x2 = uVar4;
          iVar1 = *(int *)0x0;
        }
      }
    }
  }
  else {
    iVar1 = -0x146;
  }
  return iVar1;
}


// ---- DEACC1_11_MAY_84_0c03 @ 0001:0c03

/* WARNING: Type propagation algorithm not settling */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

uint __stdcall16far DEACC1_11_MAY_84_0c03(undefined4 param_1)

{
  undefined2 uVar1;
  uint uVar2;
  undefined2 uVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  undefined1 local_1a [4];
  int local_16;
  int iStack_14;
  int local_e;
  undefined2 local_8;
  undefined2 local_6;
  
  uVar1 = _UNK_0001_0000;
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  local_6 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 2) >> 0x10);
  local_8 = (undefined2)*(undefined4 *)(iVar4 + 2);
  uVar2 = FUN_0001_0002(iVar4,uVar5);
  *(uint *)0x0 = uVar2;
  if (-1 < (int)uVar2) {
    DERASE_08_NOV_83_0002(&local_16,unaff_SS,iVar4,uVar5);
    if (iStack_14 == 0 && local_16 == 0) {
      return 0xfdd0;
    }
    local_e = FUN_0001_0087();
    if (local_e == 1) goto LAB_0001_0caa;
    if (local_e == 2) {
      return 0xfdcf;
    }
    if ((((local_e != 6) && (local_e != 3)) && (local_e != 4)) && (local_e != 5)) {
      return 0xfe6e;
    }
    uVar2 = FUN_0001_02d0(local_e,iVar4,uVar5);
    *(uint *)0x0 = uVar2;
  }
  if ((int)uVar2 < 0) {
    return uVar2;
  }
  uVar3 = DEACC2_15_FEB_84_01d5(2,iVar4,uVar5);
  *(undefined2 *)0x2 = uVar3;
  FUN_0001_007a(1);
  if (0x7fff < *(uint *)0x2) {
    return *(uint *)0x2;
  }
LAB_0001_0caa:
  DERASE_08_NOV_83_0002(&local_16,unaff_SS,iVar4,uVar5);
  if (iStack_14 == 0 && local_16 == 0) {
    return 0xfdd0;
  }
  iVar4 = FUN_0001_0af5(local_1a,unaff_SS,0,0,local_16,iStack_14,iVar4,uVar5);
  *(int *)0x0 = iVar4;
  if (1 < iVar4) {
    FUN_0001_007a(4);
  }
  return *(uint *)0x0;
}


// ---- FUN_0001_0cf8 @ 0001:0cf8

int FUN_0001_0cf8(undefined2 param_1,undefined2 param_2,int param_3,int param_4,undefined4 param_5,
                 undefined4 param_6)

{
  int iVar1;
  undefined2 uVar2;
  uint uVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined1 local_e [8];
  int local_6;
  undefined2 uStack_4;
  
  uVar6 = (undefined2)((ulong)param_6 >> 0x10);
  iVar4 = (int)param_6;
  uStack_4 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 2) >> 0x10);
  local_6 = (int)*(undefined4 *)(iVar4 + 2);
  if (param_4 == 0 && param_3 == 0) {
    iVar1 = DERASE_08_NOV_83_003d(iVar4,uVar6);
    *(int *)0x0 = iVar1;
    if (-1 < iVar1) {
      uVar7 = (undefined2)((ulong)param_5 >> 0x10);
      uVar5 = (undefined2)param_5;
      uVar2 = DERASE_08_NOV_83_0085
                        (0xff,local_e,unaff_SS,local_6 + 0x18,uStack_4,uVar5,uVar7,iVar4,uVar6);
      *(undefined2 *)0x0 = uVar2;
      DERASE_08_NOV_83_0025((int)local_e._0_4_,SUB42(local_e._0_4_,2),iVar4,uVar6);
      iVar1 = *(int *)0x0;
      if (-1 < iVar1) {
        uVar3 = DEACC2_15_FEB_84_00ef(0,0,uVar5,uVar7,0,iVar4,uVar6);
        *(uint *)0x0 = uVar3;
        if (uVar3 < 0x8000) {
          uVar6 = FUN_0001_0109(iVar4,uVar6);
          *(undefined2 *)0x0 = uVar6;
          iVar1 = 2;
        }
        else {
          uVar6 = DEACC2_15_FEB_84_0002(uVar5,uVar7,iVar4,uVar6);
          *(undefined2 *)0x2 = uVar6;
          iVar1 = *(int *)0x0;
        }
      }
    }
  }
  else {
    iVar1 = -0x146;
  }
  return iVar1;
}


// ---- DEACC1_11_MAY_84_0db2 @ 0001:0db2

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int __stdcall16far DEACC1_11_MAY_84_0db2(undefined4 param_1)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  undefined1 local_16 [4];
  undefined1 local_12 [4];
  int local_e;
  undefined1 local_c [4];
  undefined2 local_8;
  undefined2 local_6;
  
  uVar1 = _UNK_0001_0000;
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  local_6 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 2) >> 0x10);
  local_8 = (undefined2)*(undefined4 *)(iVar4 + 2);
  iVar2 = FUN_0001_0002(iVar4,uVar5);
  *(int *)0x0 = iVar2;
  if (iVar2 < 0) {
LAB_0001_0e4e:
    if (iVar2 < 0) {
      return iVar2;
    }
    uVar3 = 2;
  }
  else {
    local_e = FUN_0001_0087();
    if ((local_e == 1) || (local_e == 6)) {
      return -0x22f;
    }
    if (local_e != 2) {
      if (((local_e != 4) && (local_e != 5)) && (local_e != 3)) goto LAB_0001_0e70;
      uVar3 = FUN_0001_00cc(local_12,unaff_SS,local_c,unaff_SS,iVar4,uVar5);
      *(undefined2 *)0x0 = uVar3;
      iVar2 = FUN_0001_02d0(local_e,iVar4,uVar5);
      *(int *)0x0 = iVar2;
      goto LAB_0001_0e4e;
    }
    uVar3 = FUN_0001_008f(local_12,unaff_SS,local_c,unaff_SS,iVar4,uVar5);
    *(undefined2 *)0x0 = uVar3;
    uVar3 = 1;
  }
  uVar3 = DEACC2_15_FEB_84_01d5(uVar3,iVar4,uVar5);
  *(undefined2 *)0x0 = uVar3;
  FUN_0001_007a(1);
  if (*(int *)0x0 < 0) {
    return *(int *)0x0;
  }
LAB_0001_0e70:
  iVar2 = FUN_0001_0cf8(local_16,unaff_SS,0,0,local_c._0_2_,local_c._2_2_,iVar4,uVar5);
  *(int *)0x0 = iVar2;
  if (1 < iVar2) {
    FUN_0001_007a(6);
  }
  return *(int *)0x0;
}


// ---- FUN_0001_0ea2 @ 0001:0ea2

int FUN_0001_0ea2(undefined2 param_1,undefined2 param_2,int param_3,int param_4,undefined4 param_5,
                 undefined4 param_6)

{
  int iVar1;
  uint uVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined1 local_28 [8];
  undefined1 local_20 [2];
  int local_1e;
  int local_1c;
  undefined2 local_1a;
  undefined2 local_18;
  int local_16;
  int local_14;
  undefined4 local_12;
  undefined4 local_e;
  undefined4 local_a;
  undefined4 local_6;
  
  uVar5 = (undefined2)((ulong)param_6 >> 0x10);
  iVar3 = (int)param_6;
  local_6 = *(undefined4 *)(iVar3 + 2);
  uVar6 = (undefined2)((ulong)local_6 >> 0x10);
  iVar1 = (int)local_6;
  if (param_4 == 0 && param_3 == 0) {
    local_12 = (int *)CONCAT22(uVar6,(int *)(iVar1 + 0x14));
    local_e = (int *)CONCAT22(uVar6,(int *)(iVar1 + 0x1c));
    local_a = (int *)CONCAT22(uVar6,(int *)(iVar1 + 0x18));
    local_16 = *local_12 - *(int *)(iVar1 + 0x18);
    local_14 = *(int *)(iVar1 + 0x16) - *(int *)(iVar1 + 0x1a);
    if ((local_16 == 0) && (local_14 == 0)) {
      iVar1 = -0x23e;
    }
    else {
      uVar6 = (undefined2)((ulong)param_5 >> 0x10);
      iVar4 = (int)param_5;
      local_1e = local_16 + *(int *)(iVar4 + 8);
      local_1c = local_14 + *(int *)(iVar4 + 10);
      local_18 = *(undefined2 *)(iVar4 + 0xe);
      local_1a = *(undefined2 *)(iVar4 + 0xc);
      iVar1 = DEHK06_17_FEB_84_00d0(local_20,unaff_SS,&local_1e,unaff_SS,iVar3,uVar5);
      *(int *)0x0 = iVar1;
      if (-1 < iVar1) {
        iVar1 = DEFR03_22_MAR_84_02b0(0x80fb,local_28,unaff_SS,iVar4,uVar6,iVar3,uVar5);
        *(int *)0x0 = iVar1;
        if (-1 < iVar1) {
          DEFR02_11_MAR_84_0002(local_14,local_16,(int)local_28._0_4_,SUB42(local_28._0_4_,2));
          uVar2 = DEACC2_15_FEB_84_00ef
                            ((int)local_28._0_4_,SUB42(local_28._0_4_,2),0,0,0,iVar3,uVar5);
          *(uint *)0x0 = uVar2;
          if (uVar2 < 0x8000) {
            iVar1 = *local_12;
            *local_a = iVar1;
            *local_e = iVar1;
            iVar1 = ((int *)local_12)[1];
            ((int *)local_a)[1] = iVar1;
            ((int *)local_e)[1] = iVar1;
            uVar5 = FUN_0001_0109(iVar3,uVar5);
            *(undefined2 *)0x0 = uVar5;
            iVar1 = 2;
          }
          else {
            uVar5 = DEACC2_15_FEB_84_0002((int)local_28._0_4_,SUB42(local_28._0_4_,2),iVar3,uVar5);
            *(undefined2 *)0x2 = uVar5;
            iVar1 = *(int *)0x0;
          }
        }
      }
    }
  }
  else {
    iVar1 = -0x146;
  }
  return iVar1;
}


// ---- DEACC1_11_MAY_84_0ff7 @ 0001:0ff7

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int __stdcall16far DEACC1_11_MAY_84_0ff7(undefined4 param_1)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  undefined1 local_16 [4];
  undefined1 local_12 [4];
  int local_e;
  undefined1 local_c [4];
  undefined2 local_8;
  undefined2 local_6;
  
  uVar1 = _UNK_0001_0000;
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  local_6 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 2) >> 0x10);
  local_8 = (undefined2)*(undefined4 *)(iVar4 + 2);
  iVar2 = FUN_0001_0002(iVar4,uVar5);
  *(int *)0x0 = iVar2;
  if (iVar2 < 0) {
LAB_0001_1093:
    if (iVar2 < 0) {
      return iVar2;
    }
    uVar3 = 2;
LAB_0001_109d:
    uVar3 = DEACC2_15_FEB_84_01d5(uVar3,iVar4,uVar5);
    *(undefined2 *)0x0 = uVar3;
    FUN_0001_007a(1);
    if (*(int *)0x0 < 0) {
      return *(int *)0x0;
    }
  }
  else {
    local_e = FUN_0001_0087();
    if ((local_e == 1) || (local_e == 6)) {
      return -0x22f;
    }
    if (local_e == 2) {
      uVar3 = FUN_0001_008f(local_12,unaff_SS,local_c,unaff_SS,iVar4,uVar5);
      *(undefined2 *)0x0 = uVar3;
      uVar3 = 1;
      goto LAB_0001_109d;
    }
    if (((local_e == 4) || (local_e == 5)) || (local_e == 3)) {
      uVar3 = FUN_0001_00cc(local_12,unaff_SS,local_c,unaff_SS,iVar4,uVar5);
      *(undefined2 *)0x0 = uVar3;
      iVar2 = FUN_0001_02d0(local_e,iVar4,uVar5);
      *(int *)0x0 = iVar2;
      goto LAB_0001_1093;
    }
  }
  iVar2 = FUN_0001_0ea2(local_16,unaff_SS,0,0,local_c._0_2_,local_c._2_2_,iVar4,uVar5);
  *(int *)0x0 = iVar2;
  if (iVar2 < 2) {
    DEHK07_31_OCT_83_0002(*(undefined2 *)0x0,iVar4,uVar5);
    iVar2 = FUN_0001_111b(local_16,unaff_SS,0,0,local_c._0_2_,local_c._2_2_,iVar4,uVar5);
    *(int *)0x0 = iVar2;
    if (iVar2 < 2) goto LAB_0001_1111;
    uVar5 = 2;
  }
  else {
    uVar5 = 4;
  }
  FUN_0001_007a(uVar5);
LAB_0001_1111:
  return *(int *)0x0;
}


// ---- FUN_0001_111b @ 0001:111b

int FUN_0001_111b(undefined2 param_1,undefined2 param_2,int param_3,int param_4,undefined4 param_5,
                 undefined4 param_6)

{
  int iVar1;
  uint uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined1 local_e [8];
  undefined2 local_6;
  undefined2 local_4;
  
  uVar4 = (undefined2)((ulong)param_6 >> 0x10);
  iVar3 = (int)param_6;
  local_4 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 2) >> 0x10);
  local_6 = (undefined2)*(undefined4 *)(iVar3 + 2);
  if (param_4 == 0 && param_3 == 0) {
    uVar5 = (undefined2)((ulong)param_5 >> 0x10);
    iVar1 = DEFR03_22_MAR_84_02b0(0xff,local_e,unaff_SS,(int)param_5,uVar5,iVar3,uVar4);
    *(int *)0x0 = iVar1;
    if (-1 < iVar1) {
      uVar2 = DEACC2_15_FEB_84_00ef
                        ((int)local_e._0_4_,SUB42(local_e._0_4_,2),(int)param_5,uVar5,0,iVar3,uVar4)
      ;
      *(uint *)0x0 = uVar2;
      if (uVar2 < 0x8000) {
        uVar4 = FUN_0001_0109(iVar3,uVar4);
        *(undefined2 *)0x0 = uVar4;
        iVar1 = 2;
      }
      else {
        uVar4 = DEACC2_15_FEB_84_0002((int)local_e._0_4_,SUB42(local_e._0_4_,2),iVar3,uVar4);
        *(undefined2 *)0x2 = uVar4;
        iVar1 = *(int *)0x0;
      }
    }
  }
  else {
    iVar1 = -0x146;
  }
  return iVar1;
}


// ---- FUN_0001_11a6 @ 0001:11a6

void FUN_0001_11a6(undefined4 param_1,int *param_2,undefined4 param_3)

{
  int iVar1;
  uint uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int *piVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  int iVar11;
  undefined2 unaff_DS;
  undefined2 uVar12;
  
  uVar8 = (undefined2)((ulong)param_3 >> 0x10);
  iVar4 = (int)param_3;
  uVar9 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 2) >> 0x10);
  iVar3 = (int)*(undefined4 *)(iVar4 + 2);
  uVar10 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0x24) >> 0x10);
  iVar1 = (int)*(undefined4 *)(iVar4 + 0x24);
  iVar5 = (int)param_1;
  iVar11 = (int)((ulong)param_1 >> 0x10);
  piVar7 = (int *)param_2;
  uVar12 = (undefined2)((ulong)param_2 >> 0x10);
  if (*(int *)0x8 != 0) {
    iVar6 = iVar5;
    DEFI13_31_OCT_83_0072(*(int *)0x8,iVar5,iVar11,0xff,iVar4,uVar8);
    *param_2 = iVar6;
    piVar7[1] = iVar11;
    if (iVar11 != 0 || iVar6 != 0) {
      uVar2 = DEFI22_08_MAY_84_0002
                        (*(undefined2 *)(iVar1 + 2),iVar1 + *(int *)(iVar1 + 6) + 8,uVar10,0xff,
                         iVar5,iVar11,piVar7,uVar12,0,0,*(undefined2 *)(iVar3 + 0x28),iVar3 + 0x20,
                         uVar9,iVar4,uVar8);
      *(uint *)0x0 = uVar2;
      if (0x7fff < uVar2) {
        *(undefined2 *)0x8 = 0;
      }
    }
  }
  if (*(int *)0x8 == 0) {
    iVar3 = DEFI22_08_MAY_84_0267
                      (0xff,iVar5,iVar11,piVar7,uVar12,0,0,*(undefined2 *)(iVar3 + 0x28),
                       iVar3 + 0x20,uVar9,iVar4,uVar8);
    *(int *)0x0 = iVar3;
    if (iVar3 < 0) {
      return;
    }
  }
  *(undefined2 *)0x8 = *(undefined2 *)((int)*(undefined4 *)param_2 + 3);
  return;
}


// ---- DEACC1_11_MAY_84_1295 @ 0001:1295

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int __stdcall16far DEACC1_11_MAY_84_1295(undefined4 param_1)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  bool bVar6;
  bool bVar7;
  bool bVar8;
  undefined1 local_2e [4];
  undefined1 local_2a [4];
  undefined1 local_26 [4];
  int local_22;
  undefined4 local_20;
  undefined4 local_1c;
  undefined4 local_18;
  undefined2 local_14;
  undefined2 local_12;
  undefined2 local_c;
  undefined2 local_a;
  int local_8;
  undefined2 uStack_6;
  
  uVar1 = _UNK_0001_0000;
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  uStack_6 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 2) >> 0x10);
  local_8 = (int)*(undefined4 *)(iVar4 + 2);
  local_a = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0x24) >> 0x10);
  local_c = (undefined2)*(undefined4 *)(iVar4 + 0x24);
  iVar2 = FUN_0001_0002(iVar4,uVar5);
  *(int *)0x0 = iVar2;
  if (-1 < iVar2) {
    iVar2 = DEFI22_08_MAY_84_0267
                      (CONCAT11((char)((uint)local_2e >> 8),0xff),local_2e,unaff_SS,local_2a,
                       unaff_SS,0,0,*(undefined2 *)(local_8 + 0x28),local_8 + 0x20,uStack_6,iVar4,
                       uVar5);
    *(int *)0x0 = iVar2;
    bVar8 = SBORROW2(iVar2,-1);
    bVar7 = iVar2 + 1 < 0;
    bVar6 = iVar2 == -1;
    if (iVar2 < 0) goto LAB_0001_1366;
    local_22 = FUN_0001_0087();
    iVar2 = FUN_0001_02d0(local_22,iVar4,uVar5);
    *(int *)0x0 = iVar2;
  }
  bVar8 = SBORROW2(iVar2,-1);
  bVar7 = iVar2 + 1 < 0;
  bVar6 = iVar2 == -1;
  if (-1 < iVar2) {
    if ((((local_22 == 3) || (local_22 == 4)) || (local_22 == 5)) || (local_22 == 6)) {
      uVar3 = DEACC2_15_FEB_84_01d5(2,iVar4,uVar5);
      *(undefined2 *)0x0 = uVar3;
      FUN_0001_007a(1);
      iVar2 = *(int *)0x0;
      bVar8 = SBORROW2(iVar2,-1);
      bVar7 = iVar2 + 1 < 0;
      bVar6 = iVar2 == -1;
      if (iVar2 < 0) goto LAB_0001_1366;
    }
    iVar2 = FUN_0001_11a6(local_2e,unaff_SS,local_2a,unaff_SS,iVar4,uVar5);
    *(int *)0x0 = iVar2;
    bVar8 = SBORROW2(iVar2,-1);
    bVar7 = iVar2 + 1 < 0;
    bVar6 = iVar2 == -1;
  }
LAB_0001_1366:
  if (!bVar6 && bVar8 == bVar7) {
    local_20 = (undefined2 *)CONCAT22(uStack_6,(undefined2 *)(local_8 + 0x14));
    local_1c = (undefined2 *)CONCAT22(uStack_6,(undefined2 *)(local_8 + 0x1c));
    local_18 = (undefined2 *)CONCAT22(uStack_6,(undefined2 *)(local_8 + 0x18));
    if (*(char *)(local_8 + 0x28) == '\0') {
      uVar3 = *local_20;
      *local_18 = uVar3;
      *local_1c = uVar3;
      local_12 = *(undefined2 *)(local_8 + 0x16);
    }
    else {
      uVar3 = DEOB09_12_JUL_83_0002(&local_14,unaff_SS,local_2a._0_2_,local_2a._2_2_,iVar4,uVar5);
      *(undefined2 *)0x0 = uVar3;
      *local_18 = local_14;
      *local_1c = local_14;
    }
    ((undefined2 *)local_18)[1] = local_12;
    ((undefined2 *)local_1c)[1] = local_12;
    iVar2 = FUN_0001_111b(local_26,unaff_SS,0,0,local_2a._0_2_,local_2a._2_2_,iVar4,uVar5);
    *(int *)0x0 = iVar2;
    if (-1 < iVar2) {
      FUN_0001_007a(2);
      iVar2 = *(int *)0x0;
    }
  }
  return iVar2;
}


// ---- DEACC1_11_MAY_84_141d @ 0001:141d

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int __stdcall16far DEACC1_11_MAY_84_141d(undefined4 param_1)

{
  undefined2 uVar1;
  uint uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  int iVar5;
  
  uVar1 = _UNK_0001_0000;
  uVar2 = FUN_0001_0087();
  *(undefined2 *)0x2 = 2;
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  if ((1 < uVar2) && (uVar2 < 7)) {
    uVar3 = DEACC2_15_FEB_84_04f5((int)param_1,uVar4);
    *(undefined2 *)0x2 = uVar3;
  }
  uVar4 = DESING_18_JAN_85_0899((int)param_1,uVar4);
  *(undefined2 *)0x0 = uVar4;
  FUN_0001_007a(8,uVar2);
  iVar5 = *(int *)0x0;
  if (-1 < iVar5) {
    iVar5 = *(int *)0x2;
  }
  return iVar5;
}


// ---- DEACC1_11_MAY_84_1470 @ 0001:1470

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int __stdcall16far DEACC1_11_MAY_84_1470(undefined4 param_1)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  int iVar4;
  undefined2 uVar5;
  
  uVar1 = _UNK_0001_0000;
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  iVar2 = FUN_0001_0087((int)*(undefined4 *)(iVar4 + 2),
                        (int)((ulong)*(undefined4 *)(iVar4 + 2) >> 0x10));
  if ((iVar2 == 8) || (iVar2 == 1)) {
    iVar2 = 2;
  }
  else {
    iVar2 = FUN_0001_02d0(iVar2,iVar4,uVar5);
    *(int *)0x2 = iVar2;
    if (-1 < iVar2) {
      uVar3 = DEACC2_15_FEB_84_04f5(iVar4,uVar5);
      *(undefined2 *)0x0 = uVar3;
      uVar5 = DEACC2_15_FEB_84_03a8(0xfffe,iVar4,uVar5);
      *(undefined2 *)0x0 = uVar5;
      FUN_0001_007a(8);
      iVar2 = *(int *)0x0;
    }
  }
  return iVar2;
}


// ---- DEACC1_11_MAY_84_14e0 @ 0001:14e0

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 DEACC1_11_MAY_84_14e0(undefined2 param_1,undefined4 param_2)

{
  undefined2 uVar1;
  undefined1 uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  
  uVar1 = _UNK_0001_0000;
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  uVar4 = (undefined2)param_2;
  do {
    uVar2 = DEINPT_08_MAY_84_0a1c(uVar4,uVar5);
                    /* WARNING: Switch is manually overridden */
    switch(uVar2) {
    case 0:
      uVar3 = DEACC1_11_MAY_84_05e5(uVar4,uVar5);
      break;
    case 1:
      uVar3 = DEACC1_11_MAY_84_0a16(uVar4,uVar5);
      break;
    case 2:
      uVar3 = DEACC1_11_MAY_84_1295(uVar4,uVar5);
      break;
    case 3:
      uVar3 = DEACC1_11_MAY_84_0ff7(uVar4,uVar5);
      break;
    case 4:
      uVar3 = DEACC1_11_MAY_84_07f1(uVar4,uVar5);
      break;
    case 5:
      uVar3 = DEACC1_11_MAY_84_0c03(uVar4,uVar5);
      break;
    case 6:
      uVar4 = DEACC1_11_MAY_84_1470(uVar4,uVar5);
      *(undefined2 *)0x0 = uVar4;
      return uVar4;
    case 7:
      uVar4 = DEACC1_11_MAY_84_141d(uVar4,uVar5);
      *(undefined2 *)0x0 = uVar4;
      return 2;
    case 8:
      uVar3 = DEACC1_11_MAY_84_0db2(uVar4,uVar5);
      break;
    case 9:
      *(undefined2 *)0x0 = 0xfef9;
      goto LAB_0001_15a5;
    }
    *(undefined2 *)0x0 = uVar3;
LAB_0001_15a5:
    if (*(int *)0x0 < 2) {
      DEHK07_31_OCT_83_0002(*(int *)0x0,uVar4,uVar5);
    }
  } while( true );
}


