// ---- DEKBDR_07_JUN_84_0002 @ 004d:0002

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

uint __stdcall16far DEKBDR_07_JUN_84_0002(undefined2 param_1,byte *param_2,undefined4 param_3)

{
  char *pcVar1;
  char *pcVar2;
  int iVar3;
  byte bVar4;
  int iVar5;
  undefined1 extraout_AH;
  uint uVar6;
  int iVar7;
  byte *pbVar8;
  int iVar9;
  int iVar10;
  char *pcVar11;
  char *pcVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  undefined2 uVar15;
  undefined2 uVar16;
  undefined2 unaff_SS;
  bool bVar17;
  bool bVar18;
  bool bVar19;
  undefined2 uVar20;
  char local_25;
  undefined1 local_24 [2];
  byte bStack_22;
  char local_21;
  uint local_20;
  undefined4 local_1e;
  undefined2 local_1a;
  undefined4 local_10;
  int *local_c;
  int local_8;
  undefined2 uStack_6;
  
  uVar15 = _caseD_45;
  uVar13 = (undefined2)((ulong)param_3 >> 0x10);
  iVar7 = (int)param_3;
  uStack_6 = (undefined2)((ulong)*(undefined4 *)(iVar7 + 2) >> 0x10);
  local_8 = (int)*(undefined4 *)(iVar7 + 2);
  local_10 = *(undefined4 *)(iVar7 + 0x24);
  local_c = (int *)*(undefined4 *)(iVar7 + 0xe9);
  *param_2 = 0;
  local_20 = DECNFG_21_JUN_84_0239(local_24 + 1,unaff_SS,0x142,0x184,uVar15,iVar7,uVar13);
  bVar19 = SBORROW2(local_20,-1);
  bVar18 = (int)(local_20 + 1) < 0;
  bVar17 = local_20 == 0xffff;
  if ((int)local_20 < 0) goto LAB_004d_00cf;
  local_20 = DECNFG_21_JUN_84_0239(local_24,unaff_SS,0x142,0x193,uVar15,iVar7,uVar13);
  bVar19 = SBORROW2(local_20,-1);
  bVar18 = (int)(local_20 + 1) < 0;
  bVar17 = local_20 == 0xffff;
  if ((int)local_20 < 0) goto LAB_004d_00cf;
  if (*(char *)(local_8 + 0xad) != '\0') {
    *(undefined1 *)(local_8 + 0xad) = 0;
    goto LAB_004d_0092;
  }
  do {
    uVar16 = (undefined2)((ulong)local_10 >> 0x10);
    iVar10 = (int)local_10;
    *(undefined2 *)(iVar10 + 6) = 0;
    *(undefined2 *)(iVar10 + 2) = 0;
    *(undefined2 *)(iVar10 + 4) = 0;
LAB_004d_0092:
    local_25 = '\0';
    iVar10 = EXECL_0024();
    if (iVar10 == 2) {
      FUN_004d_0278(iVar7,uVar13);
    }
    uVar14 = (undefined2)((ulong)param_2 >> 0x10);
    pbVar8 = (byte *)param_2;
    uVar16 = stack0xffdd;
    iVar10 = iVar7;
    uVar20 = uVar13;
    local_20 = FUN_004d_0474(local_24,uVar16,param_1);
    local_1a = EXECL_002d(pbVar8,uVar14,iVar10,uVar20);
    bVar19 = SBORROW2(local_20,-1);
    bVar18 = (int)(local_20 + 1) < 0;
    bVar17 = local_20 == 0xffff;
LAB_004d_00cf:
    if (bVar17 || bVar19 != bVar18) {
      return local_20;
    }
    uVar16 = (undefined2)((ulong)local_10 >> 0x10);
    iVar9 = (int)local_10;
    iVar10 = *(int *)(iVar9 + 2);
    if (iVar10 != 0) {
      iVar3 = *(int *)(iVar9 + 6);
      iVar5 = iVar10 + iVar3 + -1;
      *(int *)(iVar9 + 4) = iVar5;
      local_21 = *(char *)(iVar9 + iVar5 + 8);
      if (iVar10 == 0x27) {
        pcVar11 = (char *)(iVar9 + iVar3 + 8);
        pcVar12 = (char *)0x1a2;
        bVar17 = true;
        iVar10 = 5;
        do {
          iVar9 = iVar10;
          iVar10 = iVar9;
          if (iVar9 == 0) goto LAB_004d_0119;
          do {
            if (iVar10 == 0) break;
            iVar10 = iVar10 + -1;
            pcVar2 = pcVar12;
            pcVar12 = pcVar12 + 1;
            pcVar1 = pcVar11;
            pcVar11 = pcVar11 + 1;
            bVar17 = *pcVar1 == *pcVar2;
          } while (bVar17);
        } while (bVar17);
        iVar9 = iVar9 - iVar10;
LAB_004d_0119:
        if (iVar9 == 0) {
          UTIO_0002(4,0x1a7,uVar15,(int)*(undefined4 *)(local_8 + 0x6a),
                    (int)((ulong)*(undefined4 *)(local_8 + 0x6a) >> 0x10));
          DEMACR_21_FEB_84_1341(0x27,CONCAT11(extraout_AH,0xff),iVar7,uVar13);
          local_20 = DEKSTR_09_APR_84_0394(iVar7,uVar13);
          if (0x7fff < local_20) {
            DEHK07_31_OCT_83_0002(local_20,iVar7,uVar13);
          }
          goto LAB_004d_021c;
        }
      }
      uVar16 = (undefined2)((ulong)local_c >> 0x10);
      if (((char)((int *)local_c)[2] == local_21) && (((int *)local_c)[1] != 0 || *local_c != 0)) {
        bVar4 = DEMENU_27_MAR_84_0b33(iVar7,uVar13);
        _local_24 = CONCAT12(bVar4,local_24);
        *param_2 = *param_2 | bVar4;
        if (*(int *)((int)local_10 + 2) == 0) goto LAB_004d_021c;
      }
      else if (local_21 == -0x27) {
        DEINPT_08_MAY_84_0002(iVar7,uVar13);
        DEKSTR_09_APR_84_0002(iVar7,uVar13);
        if (*(int *)((int)local_10 + 2) == 1) {
          local_1e = *(undefined4 *)(iVar7 + 10);
          uVar16 = (undefined2)((ulong)local_1e >> 0x10);
          iVar10 = (int)local_1e;
          *(undefined2 *)(iVar10 + 0x10) = 6;
          *(undefined1 *)(iVar10 + 0x1a) = *(undefined1 *)(local_8 + 0x58);
          *(undefined1 *)(iVar10 + 0x1b) = *(undefined1 *)(local_8 + 0x59);
          uVar6 = SYSL_0012(iVar10,uVar16,*(undefined2 *)(local_8 + 0x52));
          if (0x7fff < uVar6) {
            return 0xfe69;
          }
          if (0x7fff < *(uint *)((int)local_1e + 0x18)) {
            return 0xfdf0;
          }
          goto LAB_004d_021c;
        }
      }
      local_25 = -1;
    }
LAB_004d_021c:
    if (local_25 == -1) {
      if (*(char *)(iVar7 + 0xfd) == -1) {
        uVar15 = (undefined2)((ulong)local_10 >> 0x10);
        iVar7 = (int)local_10;
        UTIO_0002(*(int *)(iVar7 + 2) + -1,iVar7 + *(int *)(iVar7 + 6) + 8,uVar15,
                  (int)*(undefined4 *)(local_8 + 0x6a),
                  (int)((ulong)*(undefined4 *)(local_8 + 0x6a) >> 0x10));
        *param_2 = 0;
      }
      return 2;
    }
  } while( true );
}


// ---- FUN_004d_0278 @ 004d:0278

void FUN_004d_0278(undefined4 param_1)

{
  undefined2 uVar1;
  undefined4 *puVar2;
  undefined4 uVar3;
  undefined4 *puVar4;
  int iVar5;
  uint uVar6;
  int iVar7;
  undefined4 *puVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  int iVar11;
  
  while( true ) {
    uVar9 = (undefined2)((ulong)param_1 >> 0x10);
    iVar7 = (int)param_1;
    puVar2 = (undefined4 *)*(undefined4 *)(iVar7 + 0xed);
    uVar10 = (undefined2)((ulong)puVar2 >> 0x10);
    puVar4 = (undefined4 *)puVar2;
    iVar11 = (int)((ulong)*puVar2 >> 0x10);
    iVar5 = (int)*puVar2;
    if (iVar11 == 0 && iVar5 == 0) break;
    *(int *)(iVar7 + 0xed) = iVar5;
    *(int *)(iVar7 + 0xef) = iVar11;
    uVar6 = SYSL_0090(puVar4,uVar10);
    if (0x7fff < uVar6) {
      DEHK07_31_OCT_83_0002(0xfeca,iVar7,uVar9);
    }
  }
  uVar1 = *(undefined2 *)(puVar4 + 1);
  puVar8 = puVar4;
  for (iVar5 = 0xd; iVar5 != 0; iVar5 = iVar5 + -1) {
    puVar2 = puVar8;
    puVar8 = (undefined4 *)((int)puVar8 + 1);
    *(undefined1 *)puVar2 = 0;
  }
  *(undefined2 *)(puVar4 + 1) = uVar1;
  uVar10 = (undefined2)((ulong)*(undefined4 *)(iVar7 + 0x24) >> 0x10);
  iVar5 = (int)*(undefined4 *)(iVar7 + 0x24);
  *(undefined2 *)(iVar5 + 6) = 0;
  *(undefined2 *)(iVar5 + 2) = 0;
  *(undefined2 *)(iVar5 + 4) = 0;
  uVar10 = (undefined2)((ulong)*(undefined4 *)(iVar7 + 0x114) >> 0x10);
  iVar5 = (int)*(undefined4 *)(iVar7 + 0x114);
  *(undefined2 *)(iVar5 + 6) = 0;
  *(undefined2 *)(iVar5 + 2) = 0;
  *(undefined2 *)(iVar5 + 4) = 0;
  uVar3 = *(undefined4 *)((int)*(undefined4 *)(iVar7 + 2) + 0x66);
  DEGIOR_14_FEB_84_0002((int)uVar3,(int)((ulong)uVar3 >> 0x10));
  EXECL_002d();
  return;
}


// ---- FUN_004d_0344 @ 004d:0344

uint FUN_004d_0344(undefined2 param_1,undefined4 param_2)

{
  byte extraout_AH;
  uint uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  char local_15;
  uint local_14;
  undefined2 uStack_12;
  int iStack_10;
  undefined2 uStack_c;
  int local_a;
  undefined2 local_8;
  int local_6;
  undefined2 local_4;
  
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  local_8 = (undefined2)((ulong)*(undefined4 *)(iVar2 + 0xed) >> 0x10);
  local_a = (int)*(undefined4 *)(iVar2 + 0xed);
  local_4 = (undefined2)((ulong)*(undefined4 *)(iVar2 + 0x24) >> 0x10);
  local_6 = (int)*(undefined4 *)(iVar2 + 0x24);
  local_15 = -1;
  local_14 = 2;
  if (1 < *(uint *)(local_6 + 2)) {
    uStack_12 = 0xf;
    local_14 = DEINPT_08_MAY_84_05ce
                         (&uStack_12,unaff_SS,(int)*(undefined4 *)(iVar2 + 0x16),
                          (int)((ulong)*(undefined4 *)(iVar2 + 0x16) >> 0x10),local_6,local_4);
    if ((local_14 < 0x8000) || (local_14 == 0xfef3)) {
      if (iStack_10 == 0) goto LAB_004d_03d9;
      *(undefined2 *)(local_6 + 6) = uStack_c;
      *(int *)(local_6 + 2) = iStack_10;
      local_14 = DEMACR_21_FEB_84_110a(iVar2,uVar3);
    }
    else {
      DEHK07_31_OCT_83_0002(0xfdde,iVar2,uVar3);
      local_14 = 2;
    }
    local_15 = '\0';
  }
LAB_004d_03d9:
  *(undefined2 *)(local_6 + 6) = 0;
  *(undefined2 *)(local_6 + 2) = 0;
  *(undefined2 *)(local_6 + 4) = 0;
  if (-1 < (int)local_14) {
    if (local_15 != '\0') {
      DEMACR_21_FEB_84_007f
                ((int)*(undefined4 *)(iVar2 + 0x24),
                 (int)((ulong)*(undefined4 *)(iVar2 + 0x24) >> 0x10),
                 (int)*(undefined4 *)(iVar2 + 0xf1),
                 (int)((ulong)*(undefined4 *)(iVar2 + 0xf1) >> 0x10));
      if (*(int *)(local_a + 6) == 0) {
        uVar1 = DEKBDR_07_JUN_84_0766((uint)extraout_AH << 8,param_1,local_6,local_4,iVar2,uVar3);
        if (0x7fff < uVar1) {
          return uVar1;
        }
      }
      else {
        DEKBDR_07_JUN_84_0a10
                  (*(undefined2 *)(local_6 + 2),local_6 + *(int *)(local_6 + 6) + 8,local_4,iVar2,
                   uVar3);
        *(undefined2 *)(local_6 + 6) = 0;
        *(undefined2 *)(local_6 + 2) = 0;
        *(undefined2 *)(local_6 + 4) = 0;
      }
    }
    local_14 = 2;
  }
  return local_14;
}


// ---- FUN_004d_0474 @ 004d:0474

uint FUN_004d_0474(undefined2 param_1,undefined2 param_2,undefined2 param_3,byte *param_4,
                  undefined4 param_5)

{
  uint uVar1;
  undefined4 uVar2;
  bool bVar3;
  byte bVar4;
  undefined4 *puVar5;
  undefined4 *puVar6;
  uint uVar7;
  int iVar8;
  uint *puVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  int iVar12;
  undefined2 uVar13;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined2 local_14;
  int local_12;
  undefined2 local_10;
  undefined4 *local_e;
  uint *local_a;
  undefined4 local_6;
  
  uVar10 = (undefined2)((ulong)param_5 >> 0x10);
  iVar8 = (int)param_5;
  local_6 = *(undefined4 *)(iVar8 + 2);
  local_a = (uint *)*(undefined4 *)(iVar8 + 0x24);
  while( true ) {
    local_e = (undefined4 *)*(undefined4 *)(iVar8 + 0xed);
    uVar11 = (undefined2)((ulong)local_e >> 0x10);
    puVar5 = (undefined4 *)local_e;
    puVar6 = puVar5;
    if (*(int *)((int)puVar5 + 6) != 0) break;
    iVar12 = (int)((ulong)*local_e >> 0x10);
    puVar6 = (undefined4 *)(undefined4 *)*local_e;
    if (iVar12 == 0 && puVar6 == (undefined4 *)0x0) break;
    *(undefined2 *)(iVar8 + 0xed) = puVar6;
    *(int *)(iVar8 + 0xef) = iVar12;
    uVar7 = SYSL_0090(puVar5,uVar11);
    if (0x7fff < uVar7) {
      DEHK07_31_OCT_83_0002(0xfeca,iVar8,uVar10);
    }
  }
  uVar13 = (undefined2)((ulong)local_a >> 0x10);
  puVar9 = (uint *)local_a;
  if (puVar9[1] != 0) {
    if (*(int *)((int)puVar5 + 6) == 0) {
      uVar7 = DEKBDR_07_JUN_84_0766((uint)puVar6 & 0xff00,param_3,puVar9,uVar13,iVar8,uVar10);
      if (0x7fff < uVar7) {
        return uVar7;
      }
    }
    else {
      DEKBDR_07_JUN_84_0a10(puVar9[1],(int)puVar9 + puVar9[3] + 8,uVar13,iVar8,uVar10);
    }
  }
  uVar11 = (undefined2)((ulong)local_a >> 0x10);
  puVar9 = (uint *)local_a;
  puVar9[3] = 0;
  puVar9[1] = 0;
  puVar9[2] = 0;
  do {
    uVar11 = (undefined2)((ulong)local_a >> 0x10);
    puVar9 = (uint *)local_a;
    uVar7 = *local_a;
    if (uVar7 <= puVar9[3]) {
      puVar9[1] = uVar7;
      puVar9[2] = uVar7 - 1;
LAB_004d_061d:
      puVar9[3] = 0;
      return 2;
    }
    bVar4 = FUN_004d_0b6e(&local_14,unaff_SS,param_1,param_2,puVar9,uVar11,
                          (int)*(undefined4 *)(iVar8 + 0xed),
                          (int)((ulong)*(undefined4 *)(iVar8 + 0xed) >> 0x10),
                          (int)*(undefined4 *)(iVar8 + 0x16),
                          (int)((ulong)*(undefined4 *)(iVar8 + 0x16) >> 0x10));
    puVar9 = (uint *)local_a;
    uVar11 = (undefined2)((ulong)local_a >> 0x10);
                    /* WARNING: Switch is manually overridden */
    switch(bVar4) {
    case 0:
      local_e = (undefined4 *)*(undefined4 *)(iVar8 + 0xed);
      uVar7 = puVar9[1];
      if ((*(char *)((int)puVar9 + puVar9[3] + uVar7 + 7) == ' ') &&
         (*(int *)((int)local_e + 6) == 0)) {
        local_10 = (undefined2)((ulong)*(undefined4 *)(iVar8 + 0x16) >> 0x10);
        local_12 = (int)*(undefined4 *)(iVar8 + 0x16);
        uVar7 = CONCAT11((char)(uVar7 >> 8),1);
        if (*(char *)(local_12 + 0x62) == '\x01') {
          uVar2 = *(undefined4 *)((int)local_6 + 0x6a);
          uVar7 = UTIO_0002(1,0x1ab,unaff_DS,(int)uVar2,(int)((ulong)uVar2 >> 0x10));
        }
      }
      DEMACR_21_FEB_84_05f3(uVar7 & 0xff00,iVar8,uVar10);
      uVar11 = (undefined2)((ulong)local_a >> 0x10);
      puVar9 = (uint *)local_a;
      uVar7 = *local_a;
      if (uVar7 <= puVar9[3] + puVar9[1]) {
        puVar9[1] = uVar7;
        puVar9[2] = uVar7 - 1;
        goto LAB_004d_061d;
      }
      puVar9[3] = puVar9[3] + puVar9[1];
      puVar9[1] = 0;
      local_e = (undefined4 *)*(undefined4 *)(iVar8 + 0xed);
      if ((*(int *)((int)(undefined4 *)local_e + 6) == 0) &&
         (uVar7 = DEKBDR_07_JUN_84_0766(0,param_3,puVar9,uVar11,iVar8,uVar10), (int)uVar7 < 0)) {
        return uVar7;
      }
      break;
    case 1:
      if (((char)param_3 == -1) && (*(char *)((int)puVar9 + puVar9[2] + 8) == '\t')) {
        bVar3 = true;
      }
      else {
        DEMACR_21_FEB_84_05f3((uint)(bVar4 >> 7) << 8,iVar8,uVar10);
        bVar3 = false;
      }
      uVar11 = (undefined2)((ulong)local_a >> 0x10);
      puVar9 = (uint *)local_a;
      uVar7 = puVar9[1];
      uVar1 = puVar9[3];
      puVar9[1] = uVar7 + uVar1;
      puVar9[3] = 0;
      DEPFNC_19_JUN_84_0074(param_2,puVar9 + 1,uVar11,uVar7 + uVar1,puVar9 + 4,uVar11);
      uVar11 = (undefined2)((ulong)local_a >> 0x10);
      puVar9 = (uint *)local_a;
      uVar7 = (puVar9[1] + puVar9[3]) - 1;
      puVar9[2] = uVar7;
      if (!bVar3) {
        return 2;
      }
      if (((*param_4 & 1) == 0) || ((*(byte *)(iVar8 + 0xfd) & 1) != 0)) {
        DEINPT_08_MAY_84_1065(CONCAT11((char)(uVar7 >> 8),9),iVar8,uVar10);
      }
      uVar7 = FUN_004d_0344(param_3,iVar8,uVar10);
      if (0x7fff < uVar7) {
        DEHK07_31_OCT_83_0002(uVar7,iVar8,uVar10);
      }
      break;
    case 2:
      uVar7 = DEPFNC_19_JUN_84_08f9
                        (local_14,(byte *)param_4,(int)((ulong)param_4 >> 0x10),param_1,param_2,
                         param_3,iVar8,uVar10);
      if (0x7fff < uVar7) {
        DEHK07_31_OCT_83_0002(uVar7,iVar8,uVar10);
      }
      ((uint *)local_a)[1] = 0;
    }
  } while( true );
}


// ---- DEKBDR_07_JUN_84_0766 @ 004d:0766

uint __stdcall16far
DEKBDR_07_JUN_84_0766(undefined2 param_1,char param_2,uint *param_3,undefined4 param_4)

{
  uint uVar1;
  int iVar2;
  uint *puVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  undefined1 local_16 [2];
  uint local_14;
  uint local_12;
  uint local_10;
  uint local_e;
  int local_c;
  undefined2 uStack_a;
  int local_8;
  undefined2 uStack_6;
  
  uVar4 = (undefined2)((ulong)param_4 >> 0x10);
  iVar2 = (int)param_4;
  uStack_6 = (undefined2)((ulong)*(undefined4 *)(iVar2 + 2) >> 0x10);
  local_8 = (int)*(undefined4 *)(iVar2 + 2);
  uStack_a = (undefined2)((ulong)*(undefined4 *)(iVar2 + 0x16) >> 0x10);
  local_c = (int)*(undefined4 *)(iVar2 + 0x16);
  uVar5 = (undefined2)((ulong)param_3 >> 0x10);
  puVar3 = (uint *)param_3;
  local_e = puVar3[3];
  local_12 = puVar3[1];
  puVar3[1] = 0;
  local_10 = local_12;
  while ((puVar3[1] == 0 && (local_e < *param_3))) {
    uVar1 = FUN_004d_08fb(&local_12,unaff_SS,&local_10,unaff_SS,&local_e,unaff_SS,puVar3,uVar5,iVar2
                          ,uVar4);
    if (0x7fff < uVar1) {
      return uVar1;
    }
    local_e = 0;
    local_10 = 0;
    local_12 = 0;
    uVar1 = puVar3[1] + puVar3[3];
    puVar3[1] = uVar1;
    puVar3[3] = 0;
    puVar3[2] = uVar1 - 1;
    if (((*(char *)((int)puVar3 + uVar1 + 7) == -0x4e) && (param_2 == -1)) && (1 < puVar3[1])) {
      DEINPT_08_MAY_84_1065(7,iVar2,uVar4);
      puVar3[1] = 0;
      puVar3[3] = 0;
      puVar3[2] = 0;
    }
  }
  if ((puVar3[1] != 0) && (*(char *)((int)puVar3 + puVar3[2] + 8) == '\n')) {
    puVar3[1] = puVar3[1] - 1;
    puVar3[2] = puVar3[2] - 1;
  }
  if (((*(byte *)(local_8 + 0xac) & 1) != 0) && (puVar3[1] != 0)) {
    if (*(char *)(local_c + (uint)*(byte *)((int)puVar3 + puVar3[2] + 8) * 3 + 2) == '\x01') {
      local_14 = puVar3[1] - 1;
    }
    else {
      local_14 = puVar3[1];
    }
    GIOL_002d(puVar3 + 4,uVar5,local_16,unaff_SS,local_14,(int)*(undefined4 *)(local_8 + 0x6a),
              (int)((ulong)*(undefined4 *)(local_8 + 0x6a) >> 0x10));
  }
  DEKBDR_07_JUN_84_0a10(puVar3[1],puVar3 + 4,uVar5,iVar2,uVar4);
  puVar3[1] = 0;
  puVar3[3] = 0;
  puVar3[2] = 0;
  return 2;
}


// ---- FUN_004d_08fb @ 004d:08fb

undefined2
FUN_004d_08fb(undefined2 *param_1,undefined2 *param_2,uint *param_3,uint *param_4,undefined4 param_5
             )

{
  uint uVar1;
  int iVar2;
  uint *puVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  char local_11;
  int local_8;
  int local_6;
  undefined2 uStack_4;
  
  uVar4 = (undefined2)((ulong)param_5 >> 0x10);
  iVar2 = (int)param_5;
  uStack_4 = (undefined2)((ulong)*(undefined4 *)(iVar2 + 2) >> 0x10);
  local_6 = (int)*(undefined4 *)(iVar2 + 2);
  if (*param_3 < *param_4) {
    local_11 = '\0';
    while (local_11 == '\0') {
      local_8 = 0;
      uVar5 = (undefined2)((ulong)param_4 >> 0x10);
      puVar3 = (uint *)param_4;
      uVar1 = GIOL_0051((int)puVar3 + *param_3 + 8,uVar5,&local_8,unaff_SS,*param_4 - *param_3,
                        *param_1,*param_2,0xfffe,(int)*(undefined4 *)(iVar2 + 0x16),
                        (int)((ulong)*(undefined4 *)(iVar2 + 0x16) >> 0x10),
                        (int)*(undefined4 *)(local_6 + 0x66),
                        (int)((ulong)*(undefined4 *)(local_6 + 0x66) >> 0x10));
      if ((uVar1 == 0x101) || (local_8 == 0)) {
        return 0xfd9d;
      }
      if (0x7fff < uVar1) {
        return 0xfeb3;
      }
      *param_2 = 0;
      *param_1 = 0;
      if (*(char *)((int)puVar3 + local_8 + *param_3 + 7) == -0x6d) {
        local_8 = local_8 + -1;
        uVar1 = DEMENU_27_MAR_84_0dcd(iVar2,uVar4);
        if (0x7fff < uVar1) {
          DEHK07_31_OCT_83_0002(uVar1,iVar2,uVar4);
        }
      }
      else {
        local_11 = -1;
      }
      uVar1 = *param_3;
      *param_3 = uVar1 + local_8;
      puVar3[2] = (uVar1 + local_8 + local_8) - 1;
      puVar3[1] = puVar3[1] + local_8;
    }
  }
  return 2;
}


// ---- DEKBDR_07_JUN_84_0a10 @ 004d:0a10

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __stdcall16far DEKBDR_07_JUN_84_0a10(uint param_1,undefined1 *param_2,undefined4 param_3)

{
  undefined1 *puVar1;
  undefined2 *puVar2;
  undefined1 *puVar3;
  undefined4 uVar4;
  uint uVar5;
  uint uVar6;
  undefined1 *puVar7;
  int iVar8;
  int iVar9;
  undefined2 *puVar10;
  undefined2 *puVar11;
  undefined1 *puVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  undefined2 unaff_SS;
  undefined2 local_c;
  int local_a;
  undefined2 *local_8;
  
  uVar13 = (undefined2)((ulong)param_3 >> 0x10);
  iVar9 = (int)param_3;
  local_8 = (undefined2 *)*(undefined4 *)(iVar9 + 0xed);
  uVar14 = (undefined2)((ulong)local_8 >> 0x10);
  if (param_1 != 0) {
    if ((uint)(((undefined2 *)local_8)[2] - ((undefined2 *)local_8)[3]) < param_1) {
      uVar5 = DECNFG_21_JUN_84_0239(&local_c,unaff_SS,0x157,0x1ac,_caseD_45,iVar9,uVar13);
      uVar6 = param_1;
      if (uVar5 < 0x8000) {
        uVar6 = UTARI2_0259(local_c,param_1);
      }
      local_a = uVar6 + 0xc;
      uVar6 = SYSL_0087(0,local_a,0,&local_8,unaff_SS);
      if (0x7fff < uVar6) {
        DEHK07_31_OCT_83_0002(0xfde6,iVar9,uVar13);
        return;
      }
      uVar14 = (undefined2)((ulong)local_8 >> 0x10);
      puVar11 = (undefined2 *)local_8;
      puVar10 = puVar11;
      for (iVar8 = local_a; iVar8 != 0; iVar8 = iVar8 + -1) {
        puVar2 = puVar10;
        puVar10 = (undefined2 *)((int)puVar10 + 1);
        *(undefined1 *)puVar2 = 0;
      }
      puVar11[2] = local_a;
      uVar4 = *(undefined4 *)(iVar9 + 0xed);
      *local_8 = (int)uVar4;
      puVar11[1] = (int)((ulong)uVar4 >> 0x10);
      *(undefined2 *)(iVar9 + 0xed) = puVar11;
      *(undefined2 *)(iVar9 + 0xef) = uVar14;
    }
    uVar13 = (undefined2)((ulong)local_8 >> 0x10);
    puVar10 = (undefined2 *)local_8;
    if (puVar10[3] == 0) {
      iVar9 = puVar10[2];
      puVar10[4] = iVar9 + -1;
      puVar10[5] = ((iVar9 + -1) - param_1) + 1;
      puVar10[3] = param_1;
    }
    else {
      puVar10[3] = puVar10[3] + param_1;
      puVar10[5] = puVar10[5] - param_1;
    }
    iVar9 = (int)((ulong)param_2 >> 0x10);
    puVar7 = (undefined1 *)param_2;
    if (iVar9 != 0 || puVar7 != (undefined1 *)0x0) {
      puVar12 = (undefined1 *)((int)puVar10 + puVar10[5] + 0xc);
      for (; param_1 != 0; param_1 = param_1 - 1) {
        puVar3 = puVar12;
        puVar12 = puVar12 + 1;
        puVar1 = puVar7;
        puVar7 = puVar7 + 1;
        *puVar3 = *puVar1;
      }
    }
  }
  return;
}


// ---- FUN_004d_0b37 @ 004d:0b37

undefined2 FUN_004d_0b37(undefined1 param_1,uint *param_2)

{
  uint *puVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_2 >> 0x10);
  puVar1 = (uint *)param_2;
  if (puVar1[3] + puVar1[1] < *param_2) {
    *(undefined1 *)((int)puVar1 + puVar1[1] + puVar1[3] + 8) = param_1;
    puVar1[1] = puVar1[1] + 1;
    uVar2 = 2;
  }
  else {
    uVar2 = 0xfde6;
  }
  return uVar2;
}


// ---- FUN_004d_0b6e @ 004d:0b6e

undefined2
FUN_004d_0b6e(int *param_1,byte param_2,byte param_3,uint *param_4,undefined4 param_5,
             undefined4 param_6)

{
  byte *pbVar1;
  byte bVar2;
  byte bVar3;
  uint uVar4;
  undefined1 uVar7;
  undefined1 extraout_AH;
  uint uVar5;
  int iVar6;
  int iVar8;
  int iVar9;
  int iVar10;
  uint *puVar11;
  byte *pbVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  undefined2 uVar15;
  undefined2 unaff_DS;
  bool bVar16;
  undefined2 local_19;
  byte local_16;
  byte local_15;
  byte local_13;
  undefined4 local_12;
  uint local_c;
  
  uVar13 = (undefined2)((ulong)param_5 >> 0x10);
  iVar10 = (int)param_5;
  uVar4 = *(uint *)(iVar10 + 6);
  if (uVar4 == 0) {
    uVar13 = 0;
  }
  else {
    iVar6 = iVar10 + *(int *)(iVar10 + 10) + 0xc;
    local_15 = 0;
    local_c = 0;
    local_19 = (uint)(byte)local_19;
    *param_1 = -1;
    while( true ) {
      puVar11 = (uint *)param_4;
      uVar14 = (undefined2)((ulong)param_4 >> 0x10);
      if (((uVar4 <= local_c) || (local_19._1_1_ != '\0')) ||
         (bVar16 = puVar11[3] + puVar11[1] == *param_4, *param_4 <= puVar11[3] + puVar11[1])) break;
      bVar2 = *(byte *)(iVar6 + local_c);
      pbVar12 = (byte *)0x0;
      iVar8 = 10;
      do {
        iVar9 = iVar8;
        iVar8 = iVar9;
        if (iVar9 == 0) goto LAB_004d_0bfa;
        do {
          if (iVar8 == 0) break;
          iVar8 = iVar8 + -1;
          pbVar1 = pbVar12;
          pbVar12 = pbVar12 + 1;
          bVar16 = bVar2 == *pbVar1;
        } while (!bVar16);
      } while (!bVar16);
      iVar9 = iVar9 - iVar8;
LAB_004d_0bfa:
      uVar15 = (undefined2)((ulong)param_6 >> 0x10);
      if (iVar9 == 0) {
        local_13 = *(byte *)((int)param_6 + (uint)bVar2 * 3 + 1);
        bVar3 = bVar2;
      }
      else {
        local_13 = 0x81;
        bVar3 = *(byte *)(iVar9 + 9);
      }
      local_12 = CONCAT31(CONCAT21(local_12._2_2_,bVar2),bVar3);
      if (param_3 == bVar2) {
        local_16 = 1;
      }
      else if (param_2 == bVar2) {
        local_16 = 3;
      }
      else if ((local_13 == 0x81) || (bVar2 == 0x20)) {
        if ((*(byte *)((uint)local_15 * 0x17 + 0x29) & 1) == 0) {
          if (local_13 != 0x81) goto LAB_004d_0c75;
        }
        else if (bVar2 == 0x20) {
LAB_004d_0c75:
          local_16 = 4;
          goto LAB_004d_0cdc;
        }
        local_16 = 2;
      }
      else if (local_13 == 8) {
        local_16 = 5;
      }
      else if (local_13 == 9) {
        local_16 = 6;
      }
      else if (local_13 == 7) {
        if ((local_c + 1 < uVar4) &&
           (bVar3 = *(byte *)(iVar6 + local_c + 1), local_19 = (uint)bVar3,
           *(char *)((int)param_6 + (uint)bVar3 * 3 + 1) == '\a')) {
          local_16 = 8;
        }
        else {
          local_16 = 7;
        }
      }
      else if (local_13 < 10) {
        local_16 = 0;
      }
      else {
        local_16 = 9;
      }
LAB_004d_0cdc:
      bVar3 = *(byte *)((uint)local_15 * 0x17 + (uint)local_16 + 0x1e);
      local_15 = *(byte *)((uint)local_15 * 0x17 + (uint)local_16 + 0x14);
      uVar7 = (undefined1)((uint)local_15 * 0x17 >> 8);
      local_19 = CONCAT11(*(undefined1 *)((uint)local_15 * 0x17 + 0x28),(byte)local_19);
      if (8 < bVar3) goto switchD_004d_0d11_caseD_0;
                    /* WARNING: Switch is manually overridden */
      switch(bVar3) {
      case 1:
        local_12._1_2_ = (undefined2)CONCAT21(local_12._2_2_,bVar2);
        local_12._0_2_ = local_12._1_2_;
        goto LAB_004d_0d59;
      case 2:
        goto LAB_004d_0d59;
      case 3:
        SYSL_0000();
        break;
      case 5:
        FUN_004d_0b37(CONCAT11(uVar7,0x27),puVar11,uVar14);
        local_12._0_2_ = CONCAT11(extraout_AH,0x29);
LAB_004d_0d59:
        uVar5 = FUN_004d_0b37((undefined2)local_12,puVar11,uVar14);
        local_12 = (ulong)uVar5 << 0x10;
        break;
      case 6:
        uVar5 = FUN_004d_0b37(CONCAT11(uVar7,0x29),puVar11,uVar14);
        local_12 = (ulong)uVar5 << 0x10;
      case 4:
        local_c = local_c - 1;
        break;
      case 7:
        FUN_004d_0b37((undefined2)local_12,puVar11,uVar14);
        uVar5 = FUN_004d_0b37(local_19,puVar11,uVar14);
        local_12 = (ulong)uVar5 << 0x10;
        local_c = local_c + 1;
        break;
      case 8:
        iVar8 = FUN_004d_0b37((undefined2)local_12,puVar11,uVar14);
        if (1 < iVar8) {
          *param_1 = puVar11[1] - 1;
        }
      }
switchD_004d_0d11_caseD_0:
      local_c = local_c + 1;
    }
    if (puVar11[1] != 0) {
      puVar11[2] = (puVar11[1] + puVar11[3]) - 1;
    }
    if (local_c < *(uint *)(iVar10 + 6)) {
      *(int *)(iVar10 + 10) = *(int *)(iVar10 + 10) + local_c;
      *(int *)(iVar10 + 6) = *(int *)(iVar10 + 6) - local_c;
    }
    else {
      iVar6 = *(int *)(iVar10 + 4) + -1;
      *(int *)(iVar10 + 10) = iVar6;
      *(int *)(iVar10 + 8) = iVar6;
      *(undefined2 *)(iVar10 + 6) = 0;
    }
    uVar13 = CONCAT11((char)((uint)local_15 * 0x17 >> 8),
                      *(undefined1 *)((uint)local_15 * 0x17 + 0x2a));
  }
  return uVar13;
}


