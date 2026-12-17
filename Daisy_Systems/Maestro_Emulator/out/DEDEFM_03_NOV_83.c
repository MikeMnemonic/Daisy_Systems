// ---- caseD_2c @ 0021:0002

int switchD_0021:022e::caseD_2c(undefined4 param_1)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  int iVar3;
  int iVar4;
  undefined1 *puVar5;
  undefined1 *puVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 unaff_SS;
  undefined2 uStack_12;
  int iStack_10;
  int iStack_c;
  int iStack_6;
  undefined2 uStack_4;
  
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  uStack_4 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0x24) >> 0x10);
  iStack_6 = (int)*(undefined4 *)(iVar4 + 0x24);
  uStack_12 = 0xf;
  iVar3 = DEINPT_08_MAY_84_05ce
                    (&uStack_12,unaff_SS,(int)*(undefined4 *)(iVar4 + 0x16),
                     (int)((ulong)*(undefined4 *)(iVar4 + 0x16) >> 0x10),iStack_6,uStack_4);
  if (-1 < iVar3) {
    uVar8 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0xf9) >> 0x10);
    iVar3 = (int)*(undefined4 *)(iVar4 + 0xf9);
    puVar5 = (undefined1 *)(iStack_6 + iStack_c + 8);
    puVar6 = (undefined1 *)(iVar3 + 3);
    for (iVar4 = iStack_10; iVar4 != 0; iVar4 = iVar4 + -1) {
      puVar2 = puVar6;
      puVar6 = puVar6 + 1;
      puVar1 = puVar5;
      puVar5 = puVar5 + 1;
      *puVar2 = *puVar1;
    }
    *(int *)(iVar3 + 1) = iStack_10;
    iVar3 = 2;
  }
  return iVar3;
}


// ---- FUN_0021_0074 @ 0021:0074

undefined2 FUN_0021_0074(undefined4 param_1)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 unaff_DS;
  
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  uVar6 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 2) >> 0x10);
  iVar2 = (int)*(undefined4 *)(iVar3 + 2);
  uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 0xf9) >> 0x10);
  iVar4 = (int)*(undefined4 *)(iVar3 + 0xf9);
  if (*(int *)(iVar4 + 1) == 0) {
    uVar5 = 0xfdde;
  }
  else {
    uVar1 = *(undefined4 *)(iVar2 + 0x6a);
    UTIO_0002(0x1c,0,unaff_DS,(int)uVar1,(int)((ulong)uVar1 >> 0x10));
    uVar1 = *(undefined4 *)(iVar2 + 0x6a);
    UTIO_0002(*(undefined2 *)(iVar4 + 1),iVar4 + 3,uVar7,(int)uVar1,(int)((ulong)uVar1 >> 0x10));
    uVar6 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 0xf5) >> 0x10);
    iVar2 = (int)*(undefined4 *)(iVar3 + 0xf5);
    *(undefined2 *)(iVar2 + 0x3e) = 0xffff;
    *(undefined2 *)(iVar2 + 0x40) = 0xffff;
    DEINPT_08_MAY_84_1115(*(undefined2 *)(iVar4 + 1),iVar4 + 3,uVar7,iVar3,uVar5);
    uVar5 = 2;
  }
  return uVar5;
}


// ---- FUN_0021_011a @ 0021:011a

undefined2 FUN_0021_011a(undefined4 param_1)

{
  uint uVar1;
  int iVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  uVar1 = SYSL_0090((int)*(undefined4 *)(iVar2 + 0xf9),
                    (int)((ulong)*(undefined4 *)(iVar2 + 0xf9) >> 0x10));
  if (uVar1 < 0x8000) {
    *(undefined2 *)(iVar2 + 0xf9) = 0;
    *(undefined2 *)(iVar2 + 0xfb) = 0;
    uVar3 = 2;
  }
  else {
    uVar3 = 0xfeca;
  }
  return uVar3;
}


// ---- DEDEFM_03_NOV_83_0155 @ 0021:0155

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int DEDEFM_03_NOV_83_0155(undefined2 param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  undefined1 uVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  undefined1 *puVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  undefined2 uVar8;
  undefined1 *local_10;
  int iStack_e;
  int local_c;
  int iStack_a;
  int local_8;
  undefined2 uStack_6;
  
  uVar7 = (undefined2)((ulong)param_2 >> 0x10);
  iVar5 = (int)param_2;
  iStack_e = (int)((ulong)*(undefined4 *)(iVar5 + 0xf9) >> 0x10);
  local_10 = (undefined1 *)(undefined1 *)*(undefined4 *)(iVar5 + 0xf9);
  uStack_6 = (undefined2)((ulong)*(undefined4 *)(iVar5 + 2) >> 0x10);
  local_8 = (int)*(undefined4 *)(iVar5 + 2);
  if (*(int *)(local_8 + 0x98) == 0 && *(int *)(local_8 + 0x96) == 0) {
    DEHK07_31_OCT_83_0002(0xfddf,iVar5,uVar7);
    iVar4 = 2;
  }
  else if (iStack_e == 0 && local_10 == (undefined1 *)0x0) {
    iVar4 = DECNFG_21_JUN_84_0239(&iStack_a,unaff_SS,0x57,0x72,_caseD_36,iVar5,uVar7);
    if (-1 < iVar4) {
      local_c = iStack_a + 0x1a;
      uVar3 = SYSL_0087(0,local_c,0,&local_10,unaff_SS);
      if (uVar3 < 0x8000) {
        *(undefined2 *)(iVar5 + 0xf9) = local_10;
        *(int *)(iVar5 + 0xfb) = iStack_e;
        puVar6 = local_10;
        for (iVar4 = local_c; iVar4 != 0; iVar4 = iVar4 + -1) {
          puVar1 = puVar6;
          puVar6 = puVar6 + 1;
          *puVar1 = 0;
        }
        *(int *)(local_10 + 0x12) = iStack_a;
        do {
          uVar8 = 2;
          uVar2 = DEINPT_08_MAY_84_0a1c(iVar5,uVar7);
                    /* WARNING: Switch is manually overridden */
          switch(uVar2) {
          default:
            uVar3 = 0xfef9;
            break;
          case 4:
            uVar3 = switchD_0021:022e::caseD_2c(iVar5,uVar7,uVar8);
            break;
          case 6:
            uVar3 = FUN_0021_0074(iVar5,uVar7);
            if (1 < (int)uVar3) {
              return 2;
            }
            break;
          case 7:
            iVar5 = FUN_0021_011a(iVar5,uVar7);
            return iVar5;
          }
          if (0x7fff < uVar3) {
            DEHK07_31_OCT_83_0002(uVar3,iVar5,uVar7);
          }
        } while( true );
      }
      iVar4 = -0x179;
    }
  }
  else {
    iVar4 = -0x21f;
  }
  return iVar4;
}


// ---- DEDEFM_03_NOV_83_029b @ 0021:029b

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int __stdcall16far DEDEFM_03_NOV_83_029b(undefined4 param_1)

{
  undefined4 uVar1;
  undefined4 uVar2;
  int iVar3;
  undefined2 uVar4;
  int iVar5;
  int iVar6;
  uint uVar7;
  int iVar8;
  undefined2 uVar9;
  int iVar10;
  undefined2 uVar11;
  
  uVar4 = _caseD_36;
  uVar9 = (undefined2)((ulong)param_1 >> 0x10);
  iVar8 = (int)param_1;
  uVar1 = *(undefined4 *)(iVar8 + 0xe9);
  uVar2 = *(undefined4 *)(iVar8 + 0xf5);
  iVar10 = (int)((ulong)*(undefined4 *)(iVar8 + 0xf9) >> 0x10);
  iVar3 = (int)*(undefined4 *)(iVar8 + 0xf9);
  uVar11 = (undefined2)((ulong)*(undefined4 *)(iVar8 + 2) >> 0x10);
  iVar5 = (int)*(undefined4 *)(iVar8 + 2);
  if (*(int *)(iVar5 + 0x98) == 0 && *(int *)(iVar5 + 0x96) == 0) {
    DEHK07_31_OCT_83_0002(0xfddf,iVar8,uVar9);
  }
  else {
    if (iVar10 == 0 && iVar3 == 0) {
      return -0x220;
    }
    DEINPT_08_MAY_84_0002(iVar8,uVar9);
    DEINPT_08_MAY_84_005f((int)uVar2 + 0x4a,(int)((ulong)uVar2 >> 0x10),iVar5 + 0x14,uVar11);
    iVar6 = DEMACR_21_FEB_84_0e7e(0,0x81,uVar4,iVar8,uVar9);
    if (iVar6 < 0) {
      return iVar6;
    }
    uVar7 = LBUUT1_0c7a(1,*(undefined2 *)(iVar3 + 0x14),iVar3 + *(int *)(iVar3 + 0x18) + 0x1a,iVar10
                        ,*(undefined2 *)(iVar3 + 1),iVar3 + 3,iVar10,
                        (int)*(undefined4 *)(iVar5 + 0x96),
                        (int)((ulong)*(undefined4 *)(iVar5 + 0x96) >> 0x10),1);
    if (0x7fff < uVar7) {
      return -0x225;
    }
    uVar7 = LBUUT0_03e2((int)*(undefined4 *)(iVar5 + 0x96),
                        (int)((ulong)*(undefined4 *)(iVar5 + 0x96) >> 0x10));
    if (0x7fff < uVar7) {
      return -0x226;
    }
    *(undefined1 *)((int)uVar1 + 0xe) = 0xff;
    UTIO_0002(0x18,0x1c,uVar4,(int)*(undefined4 *)(iVar5 + 0x6a),
              (int)((ulong)*(undefined4 *)(iVar5 + 0x6a) >> 0x10));
    UTIO_0002(*(undefined2 *)(iVar3 + 1),iVar3 + 3,iVar10,(int)*(undefined4 *)(iVar5 + 0x6a),
              (int)((ulong)*(undefined4 *)(iVar5 + 0x6a) >> 0x10));
    uVar7 = SYSL_0090(iVar3,iVar10);
    if (0x7fff < uVar7) {
      return -0x136;
    }
    *(undefined2 *)(iVar8 + 0xf9) = 0;
    *(undefined2 *)(iVar8 + 0xfb) = 0;
    DEINPT_08_MAY_84_1115(0,0,0,iVar8,uVar9);
  }
  return 2;
}


// ---- FUN_0021_041a @ 0021:041a

int FUN_0021_041a(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  undefined4 uVar1;
  uint uVar2;
  undefined2 uVar3;
  int iVar4;
  undefined2 unaff_SS;
  undefined4 local_a;
  int local_6;
  undefined2 local_4;
  
  uVar3 = (undefined2)((ulong)param_3 >> 0x10);
  uVar1 = *(undefined4 *)((int)param_3 + 2);
  local_4 = (undefined2)((ulong)uVar1 >> 0x10);
  local_6 = (int)uVar1;
  local_a = 0;
  uVar2 = LBUUT2_19_JAN_83_00f9
                    (&local_a,unaff_SS,(int)*(undefined4 *)(local_6 + 0x96),
                     (int)((ulong)*(undefined4 *)(local_6 + 0x96) >> 0x10));
  if (uVar2 < 0x8000) {
    DEMENU_27_MAR_84_0051
              (0xb3,uVar2 & 0xff00,(int)param_1,(int)((ulong)param_1 >> 0x10),(int)local_a,
               (int)((ulong)local_a >> 0x10));
  }
  iVar4 = (int)((ulong)local_a >> 0x10);
  if (iVar4 != 0 || (int)local_a != 0) {
    SYSL_0090((int)local_a,iVar4);
  }
  iVar4 = DEMENW_09_NOV_83_00cd(0xff,(int)param_2,(int)((ulong)param_2 >> 0x10),(int)param_3,uVar3);
  if (-1 < iVar4) {
    iVar4 = 2;
  }
  return iVar4;
}


// ---- FUN_0021_04b0 @ 0021:04b0

undefined2 FUN_0021_04b0(uint param_1,undefined2 *param_2,uint param_3,undefined4 param_4)

{
  undefined1 *puVar1;
  char *pcVar2;
  undefined2 *puVar3;
  uint uVar4;
  int iVar5;
  undefined2 uVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  undefined2 *puVar11;
  undefined1 *puVar12;
  char *pcVar13;
  undefined2 uVar14;
  undefined2 uVar15;
  undefined2 unaff_SS;
  bool bVar16;
  uint local_18;
  int local_16;
  undefined2 *local_10;
  int local_c;
  uint local_a;
  undefined2 *local_6;
  
  uVar4 = 0;
  local_a = 0;
  local_c = 0;
  do {
    iVar7 = (int)param_4;
    uVar6 = (undefined2)((ulong)param_4 >> 0x10);
    if ((param_3 <= uVar4) || (local_18 == 0xffff)) {
      if (uVar4 < param_3) {
        if (local_a < param_3 - uVar4) {
          local_a = param_3 - uVar4;
        }
        local_c = local_c + 1;
      }
      iVar9 = local_a + 3;
      iVar5 = iVar9 * local_c + 0xe;
      uVar4 = SYSL_0087(0,iVar5,0,&local_6,unaff_SS);
      if (uVar4 < 0x8000) {
        uVar14 = (undefined2)((ulong)local_6 >> 0x10);
        local_10 = (undefined2 *)local_6;
        puVar11 = local_10;
        for (; iVar5 != 0; iVar5 = iVar5 + -1) {
          puVar3 = puVar11;
          puVar11 = (undefined2 *)((int)puVar11 + 1);
          *(undefined1 *)puVar3 = 0;
        }
        UTARI2_0002(0xe,local_10,uVar14);
        uVar15 = (undefined2)((ulong)local_6 >> 0x10);
        puVar11 = (undefined2 *)local_6;
        *local_6 = local_10;
        puVar11[1] = uVar14;
        puVar11[2] = local_a + 1;
        puVar11[3] = iVar9;
        puVar11[4] = local_c;
        puVar11[5] = local_c;
        UTARI2_0002(1,local_10,uVar14);
        iVar5 = ((undefined2 *)local_6)[2];
        local_16 = 0;
        while (local_c != 0) {
          bVar16 = param_3 - local_16 == 0;
          pcVar13 = (char *)(iVar7 + local_16);
          iVar8 = param_3 - local_16;
          do {
            iVar10 = iVar8;
            iVar8 = iVar10;
            if (iVar10 == 0) goto LAB_0021_05ec;
            do {
              if (iVar8 == 0) break;
              iVar8 = iVar8 + -1;
              pcVar2 = pcVar13;
              pcVar13 = pcVar13 + 1;
              bVar16 = *pcVar2 == '\r';
            } while (!bVar16);
          } while (!bVar16);
          iVar10 = iVar10 - iVar8;
LAB_0021_05ec:
          local_18 = iVar10 + -1;
          if (local_18 == -1) {
            local_18 = param_3 - local_16;
          }
          iVar10 = UTARI2_0240(local_18,iVar5 + -1);
          puVar12 = (undefined1 *)(iVar7 + local_16);
          puVar11 = local_10;
          for (iVar8 = iVar10; iVar8 != 0; iVar8 = iVar8 + -1) {
            puVar3 = puVar11;
            puVar11 = (undefined2 *)((int)puVar11 + 1);
            puVar1 = puVar12;
            puVar12 = puVar12 + 1;
            *(undefined1 *)puVar3 = *puVar1;
          }
          local_16 = iVar10 + local_16 + 1;
          local_c = local_c + -1;
          UTARI2_0002(iVar9,local_10,uVar15);
        }
        *param_2 = (undefined2 *)local_6;
        ((undefined2 *)param_2)[1] = (int)((ulong)local_6 >> 0x10);
        uVar6 = 2;
      }
      else {
        uVar6 = 0xfe87;
      }
      return uVar6;
    }
    bVar16 = param_3 - uVar4 == 0;
    pcVar13 = (char *)(iVar7 + uVar4);
    iVar7 = param_3 - uVar4;
    do {
      iVar9 = iVar7;
      iVar7 = iVar9;
      if (iVar9 == 0) goto LAB_0021_04ea;
      do {
        if (iVar7 == 0) break;
        iVar7 = iVar7 + -1;
        pcVar2 = pcVar13;
        pcVar13 = pcVar13 + 1;
        bVar16 = *pcVar2 == '\r';
      } while (!bVar16);
    } while (!bVar16);
    iVar9 = iVar9 - iVar7;
LAB_0021_04ea:
    local_18 = iVar9 - 1;
    if (local_18 != 0xffff) {
      if (local_a < local_18) {
        local_a = local_18;
      }
      if (param_1 < local_a) {
        local_a = param_1;
        local_c = local_c + ((param_1 + local_18) - 1) / param_1;
      }
      else {
        local_c = local_c + 1;
      }
      uVar4 = uVar4 + local_18 + 1;
    }
  } while( true );
}


// ---- FUN_0021_065c @ 0021:065c

void FUN_0021_065c(undefined4 param_1,undefined4 param_2)

{
  int iVar1;
  uint uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 unaff_DS;
  undefined2 local_8;
  undefined2 local_6;
  
  iVar3 = (int)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  local_6 = 0x34;
  local_8 = 0x12;
  if ((iVar3 != 0 || iVar1 != 0) && (*(int *)(iVar1 + 8) != 0)) {
    local_6 = 0x46;
    local_8 = 0x2c;
  }
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  uVar2 = DEMENW_09_NOV_83_05a7(local_6,unaff_DS,local_8,(int)param_2,uVar4);
  DEMENW_09_NOV_83_04dd(uVar2 & 0xff00,iVar1,iVar3,(int)param_2,uVar4);
  return;
}


// ---- FUN_0021_06d3 @ 0021:06d3

uint FUN_0021_06d3(undefined4 param_1,undefined4 param_2)

{
  int iVar1;
  uint uVar2;
  undefined1 extraout_AH;
  int iVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  uint uStack_22;
  undefined4 uStack_20;
  undefined2 uStack_1c;
  undefined4 uStack_1a;
  undefined2 uStack_16;
  int iStack_14;
  int iStack_10;
  undefined2 uStack_e;
  undefined2 uStack_c;
  int local_a;
  undefined2 local_8;
  int local_6;
  undefined2 local_4;
  
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  iVar3 = (int)param_2;
  local_4 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 0x24) >> 0x10);
  local_6 = (int)*(undefined4 *)(iVar3 + 0x24);
  local_8 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 2) >> 0x10);
  local_a = (int)*(undefined4 *)(iVar3 + 2);
  uStack_c = (undefined2)((ulong)*(undefined4 *)(iVar3 + 0xe9) >> 0x10);
  uStack_e = (undefined2)*(undefined4 *)(iVar3 + 0xe9);
  uStack_20 = 0;
  uStack_16 = *(undefined2 *)(local_6 + 2);
  iStack_14 = 0;
  uStack_22 = DEINPT_08_MAY_84_05ce
                        (&uStack_16,unaff_SS,(int)*(undefined4 *)(iVar3 + 0x16),
                         (int)((ulong)*(undefined4 *)(iVar3 + 0x16) >> 0x10),local_6,local_4);
  if (((1 < (int)uStack_22) && (iStack_14 != 0)) &&
     (iVar1 = LBUFND_034e(&uStack_1c,unaff_SS,iStack_14,local_6 + iStack_10 + 8,local_4,
                          (int)*(undefined4 *)(local_a + 0x96),
                          (int)((ulong)*(undefined4 *)(local_a + 0x96) >> 0x10)), iVar1 != 2)) {
    uStack_22 = 0xfdde;
  }
  if (uStack_22 < 0x8000) {
    uStack_1a = 0;
    uStack_22 = SYSL_0087(0,uStack_1c,0,&uStack_1a,unaff_SS);
    if (uStack_22 < 0x8000) {
      uVar2 = LBUUT0_087a((int)uStack_1a,(int)((ulong)uStack_1a >> 0x10),
                          (int)*(undefined4 *)(local_a + 0x96),
                          (int)((ulong)*(undefined4 *)(local_a + 0x96) >> 0x10));
      if (0x7fff < uVar2) {
        uStack_22 = 0xfe92;
      }
      if (1 < (int)uStack_22) {
        uStack_22 = FUN_0021_04b0(100,&uStack_20,unaff_SS,uStack_1c,(int)uStack_1a,
                                  (int)((ulong)uStack_1a >> 0x10));
      }
      if (1 < (int)uStack_22) {
        DEMENW_09_NOV_83_05a7(local_6 + iStack_10 + 8,local_4,iStack_14,iVar3,uVar4);
        uStack_22 = DEMENW_09_NOV_83_04dd
                              (CONCAT11(extraout_AH,0xff),(int)uStack_20,
                               (int)((ulong)uStack_20 >> 0x10),iVar3,uVar4);
      }
      iVar3 = (int)((ulong)uStack_1a >> 0x10);
      if (((iVar3 != 0 || (int)uStack_1a != 0) &&
          (uVar2 = SYSL_0090((int)uStack_1a,iVar3), 1 < (int)uStack_22)) && (0x7fff < uVar2)) {
        uStack_22 = 0xfeca;
      }
    }
    else {
      uStack_22 = 0xfe87;
    }
  }
  else {
    FUN_0021_065c((int)param_1,(int)((ulong)param_1 >> 0x10),iVar3,uVar4);
    if (uStack_22 != 0xfdde) {
      uStack_22 = 2;
    }
  }
  return uStack_22;
}


// ---- FUN_0021_0858 @ 0021:0858

int FUN_0021_0858(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  uint uVar1;
  int iVar2;
  undefined2 local_10;
  
  local_10 = DEMENW_09_NOV_83_0341
                       ((int)param_2,(int)((ulong)param_2 >> 0x10),(int)param_3,
                        (int)((ulong)param_3 >> 0x10));
  iVar2 = (int)((ulong)param_1 >> 0x10);
  if (iVar2 != 0 || (int)param_1 != 0) {
    uVar1 = SYSL_0090((int)param_1,iVar2);
    if ((0x7fff < uVar1) && (1 < local_10)) {
      local_10 = -0x136;
    }
  }
  return local_10;
}


// ---- DEDEFM_03_NOV_83_08a9 @ 0021:08a9

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

uint __stdcall16far DEDEFM_03_NOV_83_08a9(undefined4 param_1)

{
  undefined1 *puVar1;
  undefined1 uVar2;
  undefined2 uVar3;
  uint uVar4;
  int iVar5;
  int iVar6;
  undefined1 *puVar7;
  undefined2 uVar8;
  undefined2 unaff_SS;
  byte local_1c;
  undefined1 local_1b [13];
  uint local_e;
  int local_c;
  undefined2 local_a;
  undefined4 local_8;
  
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  iVar6 = (int)param_1;
  local_e = DECNFG_21_JUN_84_0239(&local_1c,unaff_SS,0x42,0x82,_caseD_36,iVar6,uVar8);
  if (0x7fff < local_e) {
    return local_e;
  }
  if (local_1c < 2) {
    uVar3 = 0xfdc6;
  }
  else {
    local_a = (undefined2)((ulong)*(undefined4 *)(iVar6 + 2) >> 0x10);
    local_c = (int)*(undefined4 *)(iVar6 + 2);
    if (*(int *)(local_c + 0x98) != 0 || *(int *)(local_c + 0x96) != 0) {
      local_8 = 0;
      puVar7 = local_1b;
      for (iVar5 = 0xb; iVar5 != 0; iVar5 = iVar5 + -1) {
        puVar1 = puVar7;
        puVar7 = puVar7 + 1;
        *puVar1 = 0;
      }
      local_e = FUN_0021_041a(&local_8,unaff_SS,local_1b,unaff_SS,iVar6,uVar8);
      if (1 < (int)local_e) {
        local_e = FUN_0021_065c((int)local_8,(int)((ulong)local_8 >> 0x10),iVar6,uVar8);
      }
      if (0x7fff < local_e) {
        FUN_0021_0858((int)local_8,(int)((ulong)local_8 >> 0x10),local_1b,unaff_SS,iVar6,uVar8);
        return local_e;
      }
      do {
        do {
          local_e = 2;
          uVar2 = DEINPT_08_MAY_84_0a1c(iVar6,uVar8);
          uVar3 = (undefined2)((ulong)local_8 >> 0x10);
                    /* WARNING: Switch is manually overridden */
          switch(uVar2) {
          default:
            local_e = 0xfef9;
            break;
          case 6:
          case 7:
            uVar4 = FUN_0021_0858((int)local_8,uVar3,local_1b,unaff_SS,iVar6,uVar8);
            return uVar4;
          case 9:
            local_e = FUN_0021_06d3((int)local_8,uVar3,iVar6,uVar8);
          }
        } while (local_e < 0x8000);
        DEHK07_31_OCT_83_0002(local_e,iVar6,uVar8);
      } while( true );
    }
    uVar3 = 0xfddf;
  }
  DEHK07_31_OCT_83_0002(uVar3,iVar6,uVar8);
  return 2;
}


