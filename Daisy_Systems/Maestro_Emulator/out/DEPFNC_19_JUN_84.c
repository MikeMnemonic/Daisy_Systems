// ---- DEPFNC_19_JUN_84_0002 @ 0067:0002

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __stdcall16far
DEPFNC_19_JUN_84_0002(int *param_1,undefined2 param_2,undefined1 *param_3,char param_4,char param_5)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined2 uVar3;
  int iVar4;
  undefined1 *puVar5;
  undefined1 *puVar6;
  uint local_6;
  
  uVar3 = _caseD_670000;
  *param_1 = 0;
  local_6 = 0;
  while( true ) {
    if (*(int *)0x8 - 1U < local_6) {
      return;
    }
    iVar4 = local_6 * 0x14;
    if ((*(char *)(iVar4 + 0x1f) == param_5) && (*(char *)(iVar4 + 0x20) == param_4)) break;
    local_6 = local_6 + 1;
    if (local_6 == 0) {
      return;
    }
  }
  iVar4 = UTARI2_0240(param_2,*(undefined2 *)(iVar4 + 0x1d));
  *param_1 = iVar4;
  puVar5 = (undefined1 *)(local_6 * 0x14 + 0xe);
  puVar6 = (undefined1 *)param_3;
  for (; iVar4 != 0; iVar4 = iVar4 + -1) {
    puVar2 = puVar6;
    puVar6 = puVar6 + 1;
    puVar1 = puVar5;
    puVar5 = puVar5 + 1;
    *puVar2 = *puVar1;
  }
  return;
}


// ---- DEPFNC_19_JUN_84_0074 @ 0067:0074

void __stdcall16far DEPFNC_19_JUN_84_0074(char param_1,int *param_2,uint param_3,undefined4 param_4)

{
  char cVar1;
  bool bVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 local_8;
  undefined2 local_6;
  
  bVar2 = false;
  local_8 = 0;
  for (local_6 = 0; iVar3 = (int)param_4, uVar4 = (undefined2)((ulong)param_4 >> 0x10),
      local_6 < param_3; local_6 = local_6 + 1) {
    cVar1 = *(char *)(iVar3 + local_6);
    if (bVar2) {
      *(char *)(iVar3 + local_8) = cVar1;
      local_8 = local_8 + 1;
      bVar2 = false;
    }
    else if (param_1 == cVar1) {
      bVar2 = true;
    }
    else {
      *(char *)(iVar3 + local_8) = cVar1;
      local_8 = local_8 + 1;
    }
  }
  if (bVar2) {
    *(char *)(iVar3 + local_8) = param_1;
    local_8 = local_8 + 1;
  }
  *param_2 = local_8;
  return;
}


// ---- FUN_0067_00fc @ 0067:00fc

void FUN_0067_00fc(undefined1 param_1,undefined4 param_2)

{
  undefined2 in_AX;
  byte bVar1;
  undefined2 unaff_SS;
  undefined1 local_e;
  undefined1 local_d [9];
  int local_4;
  
  bVar1 = (byte)((uint)in_AX >> 8);
  local_e = param_1;
  DEPFNC_19_JUN_84_0002(&local_4,unaff_SS,6,local_d,unaff_SS,(uint)bVar1 << 8,CONCAT11(bVar1,7));
  local_d[local_4] = 0x28;
  local_d[local_4 + 1] = 0x31;
  local_d[local_4 + 2] = 0x29;
  DEKBDR_07_JUN_84_0a10(local_4 + 4,&local_e,unaff_SS,(int)param_2,(int)((ulong)param_2 >> 0x10));
  return;
}


// ---- caseD_670149 @ 0067:0149

void switchD_0067:0186::caseD_670149
               (undefined4 param_1,uint *param_2,char param_3,uint param_4,undefined4 param_5)

{
  char cVar1;
  int iVar2;
  uint uVar3;
  int iVar4;
  undefined2 uVar6;
  byte local_9;
  char local_7;
  int local_6;
  uint local_4;
  int iVar5;
  undefined2 uVar7;
  
  local_4 = 1;
  local_6 = 1;
  local_7 = '\0';
  local_9 = 0;
  do {
    iVar4 = (int)param_5;
    uVar6 = (undefined2)((ulong)param_5 >> 0x10);
    iVar5 = (int)param_1;
    uVar7 = (undefined2)((ulong)param_1 >> 0x10);
    if ((param_4 <= local_4) || (local_7 != '\0')) {
      if ((local_7 == '\0') && (*param_2 < 2)) {
        iVar2 = *param_2 * 7;
        *(int *)(iVar5 + iVar2 + 1) = iVar4 + local_6;
        *(undefined2 *)(iVar5 + iVar2 + 3) = uVar6;
        *(int *)(iVar5 + iVar2 + 5) = local_4 - local_6;
        *param_2 = *param_2 + 1;
      }
      return;
    }
    cVar1 = *(char *)(iVar4 + local_4);
                    /* WARNING: Switch is manually overridden */
    switch((undefined4)*(undefined2 *)((uint)local_9 * 2 + 0x18b)) {
    case 0x670191:
      if (cVar1 == '\'') {
        local_9 = 1;
      }
      else if (param_3 == cVar1) {
        local_9 = 2;
      }
      else if ((cVar1 == ',') || (cVar1 == ')')) {
        uVar3 = *param_2;
        iVar2 = uVar3 * 7;
        *(int *)(iVar5 + iVar2 + 1) = iVar4 + local_6;
        *(undefined2 *)(iVar5 + iVar2 + 3) = uVar6;
        *(int *)(iVar5 + iVar2 + 5) = local_4 - local_6;
        uVar3 = uVar3 + 1;
        *param_2 = uVar3;
        local_6 = local_4 + 1;
        if ((uVar3 == 2) || (cVar1 == ')')) {
          local_7 = -1;
        }
      }
      break;
    case 0x670202:
      if (cVar1 == '\'') {
        if ((param_4 <= local_4 + 1) || (*(char *)(iVar4 + local_4 + 1) != '\''))
        goto switchD_0067_0186_caseD_670223;
        local_4 = local_4 + 1;
      }
      break;
    case 0x670223:
switchD_0067_0186_caseD_670223:
      local_9 = 0;
    }
    local_4 = local_4 + 1;
  } while( true );
}


// ---- FUN_0067_026f @ 0067:026f

void FUN_0067_026f(undefined4 param_1,undefined2 *param_2,int *param_3,undefined2 param_4,
                  undefined2 param_5,uint param_6,undefined2 param_7,undefined2 param_8,
                  undefined4 param_9,undefined4 param_10)

{
  char *pcVar1;
  char *pcVar2;
  char *pcVar3;
  undefined2 uVar4;
  undefined4 uVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  char *pcVar10;
  char *pcVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  undefined2 unaff_DS;
  bool bVar14;
  uint local_12;
  int local_10;
  uint local_e;
  int local_c;
  
  uVar12 = (undefined2)((ulong)param_3 >> 0x10);
  *param_3 = 0;
  ((int *)param_3)[1] = 0;
  *param_2 = 0;
  uVar13 = (undefined2)((ulong)param_9 >> 0x10);
  iVar9 = (int)param_9;
  local_e = *(uint *)(iVar9 + 2);
  if (param_6 < local_e) {
    local_e = param_6;
    local_10 = *(int *)(iVar9 + 2) - param_6;
  }
  else {
    local_10 = 0;
  }
  if (local_e < 2) {
    return;
  }
  pcVar1 = (char *)(iVar9 + *(int *)(iVar9 + 6) + 9);
  iVar6 = local_e - 1;
  pcVar10 = pcVar1 + (local_e - 2);
  bVar14 = pcVar10 == (char *)0x0;
  if (iVar6 != 0) {
    do {
      if (iVar6 == 0) break;
      iVar6 = iVar6 + -1;
      pcVar2 = pcVar10;
      pcVar10 = pcVar10 + -1;
      bVar14 = *pcVar2 == ' ';
    } while (bVar14);
    if (!bVar14) goto LAB_0067_02df;
  }
  iVar6 = iVar6 + -1;
LAB_0067_02df:
  iVar7 = iVar6 + 1;
  if (iVar7 == 0) {
    return;
  }
  uVar4 = *(undefined2 *)(iVar9 + 2);
  *(int *)(iVar9 + 2) = iVar6 + 2;
  DEHK08_12_JUL_83_0002(iVar9,uVar13);
  *(undefined2 *)(iVar9 + 2) = uVar4;
  _local_c = 0;
  local_12 = 0;
  do {
    while( true ) {
      uVar5 = _local_c;
      iVar6 = (int)((ulong)_local_c >> 0x10);
      local_c = (int)uVar5;
      if ((iVar6 != 0 || local_c != 0) || (*(uint *)0x8 <= local_12)) {
        if (iVar6 == 0 && local_c == 0) {
          return;
        }
        *param_3 = local_c;
        ((int *)param_3)[1] = iVar6;
        if (*(char *)(local_c + 0x13) == -1) {
          DEMACR_21_FEB_84_05f3
                    (CONCAT11((char)((ulong)uVar5 >> 8),0xff),(int)param_10,
                     (int)((ulong)param_10 >> 0x10));
        }
        if (local_10 == 0) {
          return;
        }
        switchD_0067:0186::caseD_670149
                  ((int)param_1,(int)((ulong)param_1 >> 0x10),(undefined2 *)param_2,
                   (int)((ulong)param_2 >> 0x10),param_5,local_10,
                   iVar9 + local_e + *(int *)(iVar9 + 6) + 8,uVar13);
        return;
      }
      if (*(int *)(local_12 * 0x14 + 0x1d) == iVar7) break;
LAB_0067_0361:
      local_12 = local_12 + 1;
      _local_c = uVar5;
    }
    pcVar10 = (char *)(local_12 * 0x14 + 0xe);
    bVar14 = true;
    iVar6 = iVar7;
    pcVar11 = pcVar1;
    do {
      iVar8 = iVar6;
      iVar6 = iVar8;
      if (iVar8 == 0) goto LAB_0067_035b;
      do {
        if (iVar6 == 0) break;
        iVar6 = iVar6 + -1;
        pcVar3 = pcVar11;
        pcVar11 = pcVar11 + 1;
        pcVar2 = pcVar10;
        pcVar10 = pcVar10 + 1;
        bVar14 = *pcVar2 == *pcVar3;
      } while (bVar14);
    } while (bVar14);
    iVar8 = iVar8 - iVar6;
LAB_0067_035b:
    if (iVar8 != 0) goto LAB_0067_0361;
    _local_c = CONCAT22(unaff_DS,local_12 * 0x14 + 0xe);
  } while( true );
}


// ---- FUN_0067_03d9 @ 0067:03d9

int FUN_0067_03d9(undefined2 param_1,int param_2,undefined1 *param_3,undefined2 param_4,
                 undefined4 param_5)

{
  undefined1 *puVar1;
  undefined2 *puVar2;
  int iVar3;
  undefined1 extraout_AH;
  int iVar4;
  undefined2 *puVar5;
  undefined1 *puVar6;
  undefined2 *puVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 unaff_DS;
  
  uVar8 = (undefined2)((ulong)param_5 >> 0x10);
  iVar4 = (int)param_5;
  puVar2 = (undefined2 *)*(undefined4 *)(iVar4 + 0x114);
  uVar9 = (undefined2)((ulong)puVar2 >> 0x10);
  puVar5 = (undefined2 *)puVar2;
  puVar5[1] = 0;
  puVar5[3] = 0;
  puVar5[2] = 0;
  if (param_2 != 0) {
    iVar3 = UTARI2_0240(param_2,*puVar2);
    puVar7 = puVar5 + 4;
    puVar6 = (undefined1 *)param_3;
    for (; param_2 != 0; param_2 = param_2 + -1) {
      puVar2 = puVar7;
      puVar7 = (undefined2 *)((int)puVar7 + 1);
      puVar1 = puVar6;
      puVar6 = puVar6 + 1;
      *(undefined1 *)puVar2 = *puVar1;
    }
    puVar5[1] = iVar3;
    puVar5[2] = iVar3 + -1;
  }
  DEMACR_21_FEB_84_01f0
            ((int)*(undefined4 *)(iVar4 + 0xf1),(int)((ulong)*(undefined4 *)(iVar4 + 0xf1) >> 0x10))
  ;
  DEMACR_21_FEB_84_00eb(1,0x19e,unaff_DS,iVar4,uVar8);
  FUN_0067_00fc(param_1,iVar4,uVar8);
  iVar4 = DEKBDR_07_JUN_84_0766(CONCAT11(extraout_AH,0xff),param_4,puVar5,uVar9,iVar4,uVar8);
  if (-1 < iVar4) {
    iVar4 = 2;
  }
  return iVar4;
}


// ---- FUN_0067_048f @ 0067:048f

undefined2 FUN_0067_048f(int param_1,undefined4 param_2,undefined4 param_3)

{
  undefined4 uVar1;
  
  uVar1 = *(undefined4 *)((int)param_3 + 2);
  if (param_1 != 0) {
    uVar1 = *(undefined4 *)((int)uVar1 + 0x6a);
    UTIO_0002(param_1,(int)param_2,(int)((ulong)param_2 >> 0x10),(int)uVar1,
              (int)((ulong)uVar1 >> 0x10));
  }
  return 2;
}


// ---- FUN_0067_04c6 @ 0067:04c6

void FUN_0067_04c6(undefined2 param_1,undefined2 param_2,undefined4 param_3,undefined4 param_4)

{
  DESOFT_15_JUN_84_06ea
            (param_2,(int)param_3,(int)((ulong)param_3 >> 0x10),(int)param_4,
             (int)((ulong)param_4 >> 0x10));
  return;
}


// ---- FUN_0067_04f4 @ 0067:04f4

uint FUN_0067_04f4(undefined2 param_1,int param_2,undefined4 param_3,int param_4,undefined4 param_5,
                  undefined4 param_6)

{
  uint *puVar1;
  undefined1 *puVar2;
  char cVar3;
  int iVar4;
  uint uVar5;
  int iVar6;
  int iVar7;
  uint *puVar8;
  undefined1 *puVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined1 auStack_39 [11];
  undefined2 uStack_2e;
  uint local_2c;
  int iStack_2a;
  int iStack_28;
  undefined1 auStack_26 [2];
  undefined2 uStack_24;
  undefined2 uStack_22;
  undefined1 auStack_20 [4];
  uint local_1c;
  undefined2 uStack_1a;
  int iStack_16;
  undefined2 local_14;
  undefined2 uStack_12;
  undefined2 uStack_10;
  undefined4 auStack_e [2];
  undefined2 local_6;
  undefined2 local_4;
  
  uVar10 = (undefined2)((ulong)param_6 >> 0x10);
  iVar7 = (int)param_6;
  local_4 = (undefined2)((ulong)*(undefined4 *)(iVar7 + 2) >> 0x10);
  local_6 = (undefined2)*(undefined4 *)(iVar7 + 2);
  local_2c = DECNFG_21_JUN_84_0239((int)&uStack_2e + 1,unaff_SS,0x142,0x19f,unaff_DS,iVar7,uVar10);
  if ((int)local_2c < 0) {
    return local_2c;
  }
  puVar8 = &local_1c;
  for (iVar6 = 8; iVar6 != 0; iVar6 = iVar6 + -1) {
    puVar1 = puVar8;
    puVar8 = (uint *)((int)puVar8 + 1);
    *(undefined1 *)puVar1 = 0;
  }
  local_1c = (uint)uStack_2e._1_1_;
  local_14 = 0;
  uVar11 = (undefined2)((ulong)param_5 >> 0x10);
  if (param_4 == 0) {
    uStack_2e = (uint)uStack_2e._1_1_ << 8;
  }
  else {
    local_2c = DEINPT_08_MAY_84_0608
                         (&uStack_2e,unaff_SS,&local_1c,unaff_SS,param_4 + -1,&local_14,unaff_SS,
                          (int)param_5,uVar11,iVar7,uVar10);
    if (0x7fff < local_2c) {
      if (local_2c != 0xfef3) {
        return local_2c;
      }
      uStack_2e = uStack_2e & 0xff00;
    }
  }
  local_2c = DESCR1_06_MAR_84_0002(auStack_20,unaff_SS,iVar7,uVar10);
  if (0x7fff < local_2c) {
    return local_2c;
  }
  auStack_e[0] = 0;
  uStack_12 = 0;
  uStack_10 = 0;
  local_2c = DEFI22_08_MAY_84_0002
                       (uStack_1a,(int)param_5 + iStack_16,uVar11,
                        CONCAT11((char)((uint)&uStack_12 >> 8),0xff),&uStack_12,unaff_SS,auStack_e,
                        unaff_SS,0,0,uStack_2e,auStack_20,unaff_SS,iVar7,uVar10);
  if ((int)local_2c < 0) {
    return local_2c;
  }
  cVar3 = *(char *)((int)auStack_e[0] + 5);
  if (((cVar3 == '\x01') || (cVar3 == '\x02')) || (cVar3 == '\x05')) {
    puVar8 = &local_1c;
    for (iVar6 = 8; iVar6 != 0; iVar6 = iVar6 + -1) {
      puVar1 = puVar8;
      puVar8 = (uint *)((int)puVar8 + 1);
      *(undefined1 *)puVar1 = 0;
    }
    local_1c = (uint)uStack_2e._1_1_;
    local_14 = 0;
    iVar6 = (int)param_3;
    uVar11 = (undefined2)((ulong)param_3 >> 0x10);
    if (param_2 == 0) {
      uStack_2e = (uint)uStack_2e._1_1_ << 8;
    }
    else {
      local_2c = DEINPT_08_MAY_84_0608
                           (&uStack_2e,unaff_SS,&local_1c,unaff_SS,param_2 + -1,&local_14,unaff_SS,
                            iVar6,uVar11,iVar7,uVar10);
      if (0x7fff < local_2c) {
        return local_2c;
      }
    }
    iVar4 = (int)auStack_e[0];
    uVar12 = (undefined2)((ulong)auStack_e[0] >> 0x10);
    if ((char)uStack_2e == '\x05') {
      if (*(char *)(iVar4 + 5) == '\x01') {
        local_2c = DEFI24_29_SEP_83_00d6
                             (&uStack_24,unaff_SS,auStack_26,unaff_SS,uStack_1a,iVar6 + iStack_16,
                              uVar11,iVar4,uVar12,iVar7,uVar10);
      }
      else {
        local_2c = DEFI24_29_SEP_83_0002
                             (&uStack_24,unaff_SS,auStack_26,unaff_SS,uStack_1a,iVar6 + iStack_16,
                              uVar11,iVar4,uVar12,iVar7,uVar10);
      }
    }
    else {
      if ((char)uStack_2e != '\x03') goto LAB_0067_071c;
      if (*(char *)(iVar4 + 5) == '\x01') {
        local_2c = DEFI24_29_SEP_83_016b
                             (&uStack_24,unaff_SS,auStack_26,unaff_SS,uStack_1a,iVar6 + iStack_16,
                              uVar11,iVar4,uVar12,iVar7,uVar10);
      }
      else {
        local_2c = DEFI24_29_SEP_83_01fe
                             (&uStack_24,unaff_SS,auStack_26,unaff_SS,uStack_1a,iVar6 + iStack_16,
                              uVar11,iVar4,uVar12,iVar7,uVar10);
      }
    }
    if (local_2c < 0x8000) {
      DEMACR_21_FEB_84_00eb(1,0x1ae,unaff_DS,iVar7,uVar10);
      FUN_0067_00fc(param_1,iVar7,uVar10);
      iStack_2a = 0;
      puVar9 = auStack_39;
      for (iVar6 = 0xb; iVar6 != 0; iVar6 = iVar6 + -1) {
        puVar2 = puVar9;
        puVar9 = puVar9 + 1;
        *puVar2 = 0x20;
      }
      iStack_28 = 0;
      iVar4 = UTNTX2_0246(auStack_39,unaff_SS,&iStack_28,unaff_SS,uStack_24);
      iVar6 = iStack_28;
      if (-1 < iVar4) {
        iStack_2a = iStack_28;
        auStack_39[iStack_28] = 0x2c;
        iStack_28 = 0;
        uVar5 = UTNTX2_0246(auStack_39 + iVar6 + 1,unaff_SS,&iStack_28,unaff_SS,uStack_22);
        if (uVar5 < 0x8000) {
          iStack_2a = iStack_28 + iStack_2a + 1;
          DEKBDR_07_JUN_84_0a10(iStack_2a,auStack_39,unaff_SS,iVar7,uVar10);
          return 2;
        }
      }
      local_2c = 0xfef8;
    }
  }
  else {
LAB_0067_071c:
    local_2c = 0xfedb;
  }
  return local_2c;
}


// ---- FUN_0067_07bd @ 0067:07bd

int FUN_0067_07bd(undefined4 param_1,int param_2,undefined4 param_3)

{
  char *pcVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined1 local_20 [5];
  byte local_1b;
  int local_1a;
  undefined2 local_18;
  undefined2 local_16;
  undefined2 local_14;
  undefined2 *local_12;
  undefined2 local_10;
  int local_e;
  undefined2 local_c;
  char *local_a;
  undefined2 local_8;
  int local_6;
  undefined2 uStack_4;
  
  uVar3 = (undefined2)((ulong)param_3 >> 0x10);
  iVar2 = (int)param_3;
  uStack_4 = (undefined2)((ulong)*(undefined4 *)(iVar2 + 2) >> 0x10);
  local_6 = (int)*(undefined4 *)(iVar2 + 2);
  local_1b = 0x19;
  if (param_2 != 0) {
    pcVar1 = (char *)*(undefined4 *)((int)param_1 + 1);
    local_8 = (undefined2)((ulong)pcVar1 >> 0x10);
    local_a = (char *)pcVar1;
    local_1b = *pcVar1 + 0xbf;
  }
  if (local_1b < 0x1b) {
    if (((local_1b == 0) || (local_1b == 0x12)) || (local_1b == 0xf)) {
      local_1a = -0x260;
    }
    else {
      local_1a = DESCR1_06_MAR_84_0002(&local_16,unaff_SS,iVar2,uVar3);
      if (-1 < local_1a) {
        local_10 = (undefined2)((ulong)*(undefined4 *)(iVar2 + 0xf5) >> 0x10);
        local_e = (int)*(undefined4 *)(iVar2 + 0xf5);
        iVar2 = local_e + (uint)local_1b * 4;
        local_12 = (undefined2 *)(iVar2 + 2);
        *local_12 = local_16;
        *(undefined2 *)(iVar2 + 4) = local_14;
        local_c = local_10;
        UTIO_0002(1,0x1af,unaff_DS,(int)*(undefined4 *)(local_6 + 0x6a),
                  (int)((ulong)*(undefined4 *)(local_6 + 0x6a) >> 0x10));
        local_1a = UTNTX2_0246(local_20,unaff_SS,&local_18,unaff_SS,local_16);
        UTIO_0002(local_18,local_20,unaff_SS,(int)*(undefined4 *)(local_6 + 0x6a),
                  (int)((ulong)*(undefined4 *)(local_6 + 0x6a) >> 0x10));
        UTIO_0002(1,0x1b0,unaff_DS,(int)*(undefined4 *)(local_6 + 0x6a),
                  (int)((ulong)*(undefined4 *)(local_6 + 0x6a) >> 0x10));
        local_1a = UTNTX2_0246(local_20,unaff_SS,&local_18,unaff_SS,local_14);
        UTIO_0002(local_18,local_20,unaff_SS,(int)*(undefined4 *)(local_6 + 0x6a),
                  (int)((ulong)*(undefined4 *)(local_6 + 0x6a) >> 0x10));
        UTIO_0002(1,0x1b1,unaff_DS,(int)*(undefined4 *)(local_6 + 0x6a),
                  (int)((ulong)*(undefined4 *)(local_6 + 0x6a) >> 0x10));
        local_1a = 2;
      }
    }
  }
  else {
    local_1a = -0x21b;
  }
  return local_1a;
}


// ---- DEPFNC_19_JUN_84_08f9 @ 0067:08f9

int __stdcall16far
DEPFNC_19_JUN_84_08f9
          (undefined2 param_1,undefined1 *param_2,undefined2 param_3,undefined2 param_4,
          undefined2 param_5,undefined4 param_6)

{
  undefined1 *puVar1;
  undefined2 uVar2;
  int iVar3;
  int iVar4;
  undefined1 *puVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  undefined1 local_26 [5];
  undefined2 auStack_21 [3];
  undefined2 uStack_1a;
  undefined2 local_16;
  int local_14;
  int iStack_12;
  int local_10;
  undefined2 local_e;
  undefined2 local_c;
  undefined2 uStack_a;
  char *local_8;
  
  uVar6 = (undefined2)((ulong)param_6 >> 0x10);
  iVar4 = (int)param_6;
  local_8 = (char *)*(undefined4 *)(iVar4 + 2);
  local_e = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0xf1) >> 0x10);
  local_10 = (int)*(undefined4 *)(iVar4 + 0xf1);
  uStack_a = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0x24) >> 0x10);
  local_c = (undefined2)*(undefined4 *)(iVar4 + 0x24);
  puVar5 = local_26;
  for (iVar3 = 0xe; iVar3 != 0; iVar3 = iVar3 + -1) {
    puVar1 = puVar5;
    puVar5 = puVar5 + 1;
    *puVar1 = 0;
  }
  FUN_0067_026f(local_26,unaff_SS,&local_16,unaff_SS,&local_14,unaff_SS,param_3,param_4,param_1,
                (int)*(undefined4 *)(iVar4 + 0x16),
                (int)((ulong)*(undefined4 *)(iVar4 + 0x16) >> 0x10),local_c,uStack_a,iVar4,uVar6);
  if ((iStack_12 == 0 && local_14 == 0) || (10 < *(byte *)(local_14 + 0x11))) {
    uVar2 = 0xfdb7;
LAB_0067_0b24:
    DEHK07_31_OCT_83_0002(uVar2,iVar4,uVar6);
    goto LAB_0067_0b6e;
  }
  uVar2 = (undefined2)local_26._1_4_;
  uVar7 = SUB42(local_26._1_4_,2);
                    /* WARNING: Switch is manually overridden */
  switch(*(undefined1 *)(local_14 + 0x11)) {
  case 0:
    *param_2 = 0xff;
    DEKBDR_07_JUN_84_0a10(1,local_14 + 0x12,iStack_12,iVar4,uVar6);
    goto LAB_0067_0b6e;
  case 1:
    iVar3 = DEMACR_21_FEB_84_0d05(local_26,unaff_SS,iVar4,uVar6);
    break;
  case 2:
    if (((char *)local_8)[0xac] == '\0') {
      *(undefined1 *)(iVar4 + 0xfd) = 0xff;
    }
    goto LAB_0067_0b6e;
  case 3:
    *(undefined1 *)(iVar4 + 0xfd) = 0;
    goto LAB_0067_0b6e;
  case 4:
    *(undefined1 *)(local_10 + 2) = 0xff;
    DEPFNC_19_JUN_84_0074(param_4,auStack_21,unaff_SS,auStack_21[0],uVar2,uVar7);
    DEINPT_08_MAY_84_0358
              (auStack_21,unaff_SS,auStack_21[0],(int)local_26._1_4_,SUB42(local_26._1_4_,2));
    iVar3 = FUN_0067_03d9(param_3,auStack_21[0],(int)local_26._1_4_,SUB42(local_26._1_4_,2),param_5,
                          iVar4,uVar6);
    break;
  case 5:
    DEPFNC_19_JUN_84_0074(param_4,auStack_21,unaff_SS,auStack_21[0],uVar2,uVar7);
    DEINPT_08_MAY_84_0358
              (auStack_21,unaff_SS,auStack_21[0],(int)local_26._1_4_,SUB42(local_26._1_4_,2));
    iVar3 = FUN_0067_048f(auStack_21[0],(int)local_26._1_4_,SUB42(local_26._1_4_,2),iVar4,uVar6);
    break;
  case 6:
    DEPFNC_19_JUN_84_0074(param_4,auStack_21,unaff_SS,auStack_21[0],uVar2,uVar7);
    DEINPT_08_MAY_84_0358
              (auStack_21,unaff_SS,auStack_21[0],(int)local_26._1_4_,SUB42(local_26._1_4_,2));
    DEMACR_21_FEB_84_00eb(auStack_21[0],(int)local_26._1_4_,SUB42(local_26._1_4_,2),iVar4,uVar6);
    goto LAB_0067_0b6e;
  case 7:
    DEPFNC_19_JUN_84_0074(param_4,auStack_21,unaff_SS,auStack_21[0],uVar2,uVar7);
    DEINPT_08_MAY_84_0358
              (auStack_21,unaff_SS,auStack_21[0],(int)local_26._1_4_,SUB42(local_26._1_4_,2));
    DEMACR_21_FEB_84_016b(auStack_21[0],(int)local_26._1_4_,SUB42(local_26._1_4_,2),iVar4,uVar6);
    goto LAB_0067_0b6e;
  case 8:
    if (*local_8 != -1) {
      uVar2 = 0xfdb6;
      goto LAB_0067_0b24;
    }
    iVar3 = FUN_0067_04f4(param_3,uStack_1a,(int)stack0xffe2,(int)((ulong)stack0xffe2 >> 0x10),
                          auStack_21[0],uVar2,uVar7,iVar4,uVar6);
    break;
  case 9:
    iVar3 = FUN_0067_07bd(local_26,unaff_SS,local_16,iVar4,uVar6);
    break;
  case 10:
    DEPFNC_19_JUN_84_0074(param_4,auStack_21,unaff_SS,auStack_21[0],uVar2,uVar7);
    iVar3 = FUN_0067_04c6(param_3,auStack_21[0],(int)local_26._1_4_,SUB42(local_26._1_4_,2),iVar4,
                          uVar6);
  }
  if (-1 < iVar3) {
LAB_0067_0b6e:
    iVar3 = 2;
  }
  return iVar3;
}


