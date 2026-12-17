// ---- FUN_005f_0002 @ 005f:0002

undefined2 FUN_005f_0002(undefined2 *param_1)

{
  undefined1 *puVar1;
  uint uVar2;
  undefined2 uVar3;
  int iVar4;
  undefined1 *puVar5;
  undefined2 unaff_SS;
  undefined1 local_6 [4];
  
  uVar2 = SYSL_0087(0,0xe,0,local_6,unaff_SS);
  if (uVar2 < 0x8000) {
    puVar5 = local_6._0_2_;
    for (iVar4 = 0xe; iVar4 != 0; iVar4 = iVar4 + -1) {
      puVar1 = puVar5;
      puVar5 = puVar5 + 1;
      *puVar1 = 0;
    }
    *param_1 = local_6._0_2_;
    ((undefined2 *)param_1)[1] = local_6._2_2_;
    uVar3 = 2;
  }
  else {
    uVar3 = 0xfe05;
  }
  return uVar3;
}


// ---- DEMENU_27_MAR_84_0051 @ 005f:0051

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far
DEMENU_27_MAR_84_0051(char param_1,char param_2,undefined2 *param_3,undefined4 *param_4)

{
  undefined4 *puVar1;
  char *pcVar2;
  undefined2 uVar3;
  int iVar4;
  undefined4 *puVar5;
  int iVar6;
  uint uVar7;
  int iVar8;
  int iVar9;
  undefined2 *puVar10;
  char *pcVar11;
  char *pcVar12;
  undefined4 *puVar13;
  undefined4 *puVar14;
  char *pcVar15;
  undefined2 uVar16;
  int iVar17;
  undefined2 uVar18;
  undefined2 unaff_SS;
  bool bVar19;
  uint local_1c;
  undefined4 local_1a;
  char *local_16;
  int local_e;
  undefined4 *local_a;
  int local_6;
  
  uVar16 = (undefined2)((ulong)param_3 >> 0x10);
  puVar10 = (undefined2 *)param_3;
  *param_3 = 0;
  puVar10[1] = 0;
  iVar17 = (int)((ulong)param_4 >> 0x10);
  puVar5 = (undefined4 *)param_4;
  if (iVar17 == 0 && puVar5 == (undefined4 *)0x0) {
    uVar16 = FUN_005f_0002(puVar10,uVar16,puVar5,iVar17);
  }
  else {
    uVar3 = *(undefined2 *)((int)puVar5 + 6);
    iVar4 = *(int *)(puVar5 + 1);
    local_e = iVar4;
    if (param_2 != '\0') {
      local_e = iVar4 + 1;
    }
    if (param_1 != '\0') {
      local_e = local_e + 1;
    }
    iVar6 = local_e + 2;
    local_6 = iVar6 * *(int *)(puVar5 + 2) + 0xe;
    uVar7 = SYSL_0087(0,local_6,0,&local_a,unaff_SS);
    if (uVar7 < 0x8000) {
      uVar18 = (undefined2)((ulong)local_a >> 0x10);
      puVar13 = (undefined4 *)local_a;
      puVar14 = puVar13;
      for (iVar8 = local_6; iVar8 != 0; iVar8 = iVar8 + -1) {
        puVar1 = puVar14;
        puVar14 = (undefined4 *)((int)puVar14 + 1);
        *(undefined1 *)puVar1 = 0;
      }
      *param_3 = puVar13;
      puVar10[1] = uVar18;
      *(int *)(puVar13 + 1) = local_e;
      *(int *)((int)puVar13 + 6) = iVar6;
      iVar8 = *(int *)(puVar5 + 2);
      *(int *)(puVar13 + 2) = iVar8;
      *(int *)((int)puVar13 + 10) = iVar8;
      *(undefined2 *)(puVar13 + 3) = 0;
      if (iVar8 == 0) {
        *(undefined2 *)local_a = 0;
        *(undefined2 *)((int)puVar13 + 2) = 0;
      }
      else {
        UTARI2_0002(0xe,puVar13,uVar18);
        *(undefined4 **)local_a = puVar13;
        *(undefined2 *)((int)(undefined4 *)local_a + 2) = uVar18;
        uVar16 = (undefined2)((ulong)*param_4 >> 0x10);
        local_16 = (char *)(char *)*param_4;
        local_1a = (char *)*local_a;
        local_1c = 0;
        while (local_1c < *(uint *)(puVar5 + 2)) {
          pcVar11 = (char *)local_1a;
          uVar18 = (undefined2)((ulong)local_1a >> 0x10);
          iVar8 = iVar4;
          pcVar12 = local_16;
          pcVar15 = pcVar11;
          if (param_2 != '\0') {
            *local_1a = param_2;
            pcVar15 = pcVar11 + 1;
          }
          for (; iVar8 != 0; iVar8 = iVar8 + -1) {
            *pcVar15 = *pcVar12;
            pcVar12 = pcVar12 + 1;
            pcVar15 = pcVar15 + 1;
          }
          bVar19 = param_1 == '\0';
          iVar8 = local_e;
          pcVar12 = pcVar11;
          if (!bVar19) {
            do {
              iVar9 = iVar8;
              iVar8 = iVar9;
              if (iVar9 == 0) goto LAB_005f_01ca;
              do {
                if (iVar8 == 0) break;
                iVar8 = iVar8 + -1;
                pcVar2 = pcVar12;
                pcVar12 = pcVar12 + 1;
                bVar19 = *pcVar2 == '\0';
              } while (!bVar19);
            } while (!bVar19);
            iVar9 = iVar9 - iVar8;
LAB_005f_01ca:
            if (iVar9 + -1 != -1) {
              pcVar11[iVar9 + -1] = param_1;
            }
          }
          local_1c = local_1c + 1;
          UTARI2_0002(uVar3,local_16,uVar16);
          UTARI2_0002(iVar6,pcVar11,uVar18);
          local_1a = (char *)CONCAT22(uVar18,pcVar11);
        }
      }
      uVar16 = 2;
    }
    else {
      uVar16 = 0xfe05;
    }
  }
  return uVar16;
}


// ---- FUN_005f_0214 @ 005f:0214

void FUN_005f_0214(undefined4 param_1,undefined4 param_2)

{
  undefined4 uVar1;
  uint in_AX;
  
  uVar1 = *(undefined4 *)((int)param_2 + 2);
  uVar1 = *(undefined4 *)((int)uVar1 + 0x76);
  DEMENU_27_MAR_84_0051
            (0x1b,in_AX & 0xff00,(int)param_1,(int)((ulong)param_1 >> 0x10),(int)uVar1,
             (int)((ulong)uVar1 >> 0x10));
  return;
}


// ---- FUN_005f_0242 @ 005f:0242

void FUN_005f_0242(undefined4 param_1)

{
  DEMENU_27_MAR_84_0051(0,0,(int)param_1,(int)((ulong)param_1 >> 0x10),0,0);
  return;
}


// ---- FUN_005f_0263 @ 005f:0263

undefined2 FUN_005f_0263(undefined4 param_1,undefined4 param_2)

{
  uint uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  undefined1 local_a [4];
  undefined4 local_6;
  
  local_6 = *(undefined4 *)((int)param_2 + 2);
  uVar3 = (undefined2)((ulong)local_6 >> 0x10);
  iVar2 = (int)local_6;
  if (*(int *)(iVar2 + 0x74) == 0 && *(int *)(iVar2 + 0x72) == 0) {
    uVar3 = 2;
  }
  else {
    uVar1 = LBUUT2_19_JAN_83_00f9
                      (local_a,unaff_SS,(int)*(undefined4 *)(iVar2 + 0x72),
                       (int)((ulong)*(undefined4 *)(iVar2 + 0x72) >> 0x10));
    if (uVar1 < 0x8000) {
      uVar3 = DEMENU_27_MAR_84_0051
                        (0x94,0x2f,(int)param_1,(int)((ulong)param_1 >> 0x10),local_a._0_2_,
                         local_a._2_2_);
      SYSL_0090(local_a._0_2_,local_a._2_2_);
    }
    else {
      uVar3 = 0xfe01;
    }
  }
  return uVar3;
}


// ---- FUN_005f_02d3 @ 005f:02d3

void FUN_005f_02d3(undefined4 param_1,undefined4 param_2)

{
  undefined1 uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  int local_10;
  undefined2 local_e;
  undefined2 local_c;
  undefined2 local_a;
  undefined2 local_8;
  undefined2 local_6;
  undefined2 local_4;
  
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  local_e = (undefined2)((ulong)*(undefined4 *)(iVar2 + 0x74) >> 0x10);
  local_10 = (int)*(undefined4 *)(iVar2 + 0x74) + 5;
  local_c = 0xf;
  local_a = 0x1a;
  local_8 = *(undefined2 *)(iVar2 + 0x7c);
  local_6 = *(undefined2 *)(iVar2 + 0x7e);
  local_4 = 0;
  uVar1 = (undefined1)((uint)&local_10 >> 8);
  DEMENU_27_MAR_84_0051
            (CONCAT11(uVar1,0x94),CONCAT11(uVar1,0x2f),(int)param_1,(int)((ulong)param_1 >> 0x10),
             &local_10,unaff_SS);
  return;
}


// ---- FUN_005f_0339 @ 005f:0339

undefined2 FUN_005f_0339(undefined2 *param_1,undefined4 param_2)

{
  char *pcVar1;
  char *pcVar2;
  char *pcVar3;
  int iVar4;
  uint uVar5;
  int iVar6;
  int iVar7;
  char *pcVar8;
  char *pcVar9;
  char *pcVar10;
  undefined2 uVar11;
  int iVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  undefined2 unaff_SS;
  bool bVar15;
  int local_1c;
  int local_1a;
  uint local_18;
  char *local_14;
  int iStack_12;
  char *local_c;
  undefined2 uStack_a;
  int local_8;
  char *local_6;
  
  uVar11 = (undefined2)((ulong)param_1 >> 0x10);
  *param_1 = 0;
  ((undefined2 *)param_1)[1] = 0;
  pcVar2 = (char *)*(undefined4 *)((int)param_2 + 0xe0);
  iVar12 = (int)((ulong)pcVar2 >> 0x10);
  pcVar3 = (char *)pcVar2;
  if (iVar12 == 0 && pcVar3 == (char *)0x0) {
    iVar4 = 0;
    local_1c = 0;
    local_8 = 0xe;
  }
  else {
    local_1c = *(int *)(pcVar3 + 8) + -3;
    iVar4 = *(int *)(pcVar3 + 4);
    local_8 = (iVar4 + 3) * local_1c + 0xe;
  }
  uVar5 = SYSL_0087(0,local_8,0,&local_6,unaff_SS);
  if (uVar5 < 0x8000) {
    uVar13 = (undefined2)((ulong)local_6 >> 0x10);
    pcVar9 = (char *)local_6;
    pcVar8 = pcVar9;
    for (; local_8 != 0; local_8 = local_8 + -1) {
      pcVar1 = pcVar8;
      pcVar8 = pcVar8 + 1;
      *pcVar1 = '\0';
    }
    UTARI2_0002(0xe,pcVar9,uVar13);
    uVar14 = (undefined2)((ulong)local_6 >> 0x10);
    pcVar8 = (char *)local_6;
    *(char **)local_6 = pcVar9;
    *(undefined2 *)(pcVar8 + 2) = uVar13;
    *(int *)(pcVar8 + 4) = iVar4 + 1;
    *(int *)(pcVar8 + 6) = iVar4 + 3;
    *(int *)(pcVar8 + 8) = local_1c;
    *(int *)(pcVar8 + 10) = local_1c;
    (pcVar8 + 0xc)[0] = '\0';
    (pcVar8 + 0xc)[1] = '\0';
    if (iVar12 == 0 && pcVar3 == (char *)0x0) {
      *param_1 = pcVar8;
    }
    else {
      uStack_a = (undefined2)((ulong)*(char **)local_6 >> 0x10);
      local_c = (char *)*(char **)local_6;
      local_18 = 0;
      local_14 = (char *)*(char **)pcVar2;
      iStack_12 = (int)((ulong)*(char **)pcVar2 >> 0x10);
      while( true ) {
        pcVar8 = (char *)local_6;
        uVar14 = (undefined2)((ulong)local_6 >> 0x10);
        if ((*(uint *)(pcVar3 + 8) <= local_18) || (local_1c == 0)) break;
        if ((local_18 != 1) &&
           ((local_18 != 5 && (bVar15 = local_18 == 9, iVar6 = iVar4, pcVar9 = local_14, !bVar15))))
        {
          do {
            iVar7 = iVar6;
            iVar6 = iVar7;
            if (iVar7 == 0) goto LAB_005f_0465;
            do {
              if (iVar6 == 0) break;
              iVar6 = iVar6 + -1;
              pcVar2 = pcVar9;
              pcVar9 = pcVar9 + 1;
              bVar15 = *pcVar2 == ' ';
            } while (!bVar15);
          } while (!bVar15);
          iVar7 = iVar7 - iVar6;
LAB_005f_0465:
          iVar7 = iVar7 + -1;
          pcVar9 = local_14;
          pcVar10 = local_c;
          local_1a = iVar7;
          if (iVar7 == -1) {
            iVar7 = iVar4;
            local_1a = iVar4;
          }
          for (; iVar7 != 0; iVar7 = iVar7 + -1) {
            *pcVar10 = *pcVar9;
            pcVar9 = pcVar9 + 1;
            pcVar10 = pcVar10 + 1;
          }
          local_c[local_1a] = -0x4d;
          UTARI2_0002(*(undefined2 *)(pcVar8 + 6),local_c,uStack_a);
          local_1c = local_1c + -1;
          local_c = pcVar8;
          uStack_a = uVar14;
        }
        pcVar8 = pcVar3;
        UTARI2_0002(*(undefined2 *)(pcVar3 + 6),local_14,iStack_12);
        local_18 = local_18 + 1;
        local_14 = pcVar8;
        iStack_12 = iVar12;
      }
      *param_1 = pcVar8;
    }
    ((undefined2 *)param_1)[1] = uVar14;
    uVar11 = 2;
  }
  else {
    uVar11 = 0xfe05;
  }
  return uVar11;
}


// ---- FUN_005f_04dd @ 005f:04dd

void FUN_005f_04dd(undefined4 param_1,undefined4 param_2)

{
  undefined4 uVar1;
  
  uVar1 = *(undefined4 *)((int)param_2 + 2);
  uVar1 = *(undefined4 *)((int)uVar1 + 0x7a);
  DEMENU_27_MAR_84_0051
            (0x94,0x2f,(int)param_1,(int)((ulong)param_1 >> 0x10),(int)uVar1,
             (int)((ulong)uVar1 >> 0x10));
  return;
}


// ---- FUN_005f_050b @ 005f:050b

undefined2 FUN_005f_050b(undefined4 param_1,undefined4 param_2)

{
  uint uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  undefined1 local_a [4];
  undefined4 local_6;
  
  local_6 = *(undefined4 *)((int)param_2 + 2);
  uVar3 = (undefined2)((ulong)local_6 >> 0x10);
  iVar2 = (int)local_6;
  if (*(int *)(iVar2 + 0x98) == 0 && *(int *)(iVar2 + 0x96) == 0) {
    uVar3 = 2;
  }
  else {
    uVar1 = LBUUT2_19_JAN_83_00f9
                      (local_a,unaff_SS,(int)*(undefined4 *)(iVar2 + 0x96),
                       (int)((ulong)*(undefined4 *)(iVar2 + 0x96) >> 0x10));
    if (uVar1 < 0x8000) {
      uVar3 = DEMENU_27_MAR_84_0051
                        (0xb3,uVar1 & 0xff00,(int)param_1,(int)((ulong)param_1 >> 0x10),
                         local_a._0_2_,local_a._2_2_);
      SYSL_0090(local_a._0_2_,local_a._2_2_);
    }
    else {
      uVar3 = 0xfe01;
    }
  }
  return uVar3;
}


// ---- FUN_005f_057e @ 005f:057e

int FUN_005f_057e(byte param_1,undefined4 param_2)

{
  undefined4 *puVar1;
  char *pcVar2;
  uint uVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  undefined1 local_11 [7];
  undefined4 local_a;
  char *local_6;
  undefined2 local_4;
  
  if (0xd < param_1) {
    return 2;
  }
  local_a = 0;
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  iVar4 = (int)param_2;
  puVar1 = (undefined4 *)*(undefined4 *)(iVar4 + 0xe9);
  pcVar2 = (char *)*(undefined4 *)(iVar4 + 2);
  local_4 = (undefined2)((ulong)pcVar2 >> 0x10);
  local_6 = (char *)pcVar2;
  if (*pcVar2 == -1) {
                    /* WARNING: Switch is manually overridden */
    switch(param_1) {
    default:
      goto LAB_005f_06c2;
    case 6:
      local_11[0] = 6;
      local_11._1_2_ = FUN_005f_0214(&local_a,unaff_SS,iVar4,uVar5);
      break;
    case 7:
      local_11[0] = 7;
      local_11._1_2_ = FUN_005f_0242(&local_a,unaff_SS,iVar4,uVar5);
      break;
    case 8:
      goto switchD_005f_05c0_caseD_8;
    case 9:
      goto switchD_005f_05c0_caseD_9;
    case 0xb:
      goto switchD_005f_05c0_caseD_b;
    case 0xc:
      local_11[0] = 0xc;
      local_11._1_2_ = FUN_005f_0339(&local_a,unaff_SS,iVar4,uVar5);
      break;
    case 0xd:
      goto switchD_005f_05c0_caseD_d;
    }
  }
  else {
                    /* WARNING: Switch is manually overridden */
    switch(param_1) {
    default:
      goto LAB_005f_06c2;
    case 8:
switchD_005f_05c0_caseD_8:
      local_11[0] = 8;
      local_11._1_2_ = FUN_005f_0263(&local_a,unaff_SS,iVar4,uVar5);
      break;
    case 9:
switchD_005f_05c0_caseD_9:
      local_11[0] = 9;
      local_11._1_2_ = FUN_005f_050b(&local_a,unaff_SS,iVar4,uVar5);
      break;
    case 0xb:
switchD_005f_05c0_caseD_b:
      local_11[0] = 0xb;
      local_11._1_2_ = FUN_005f_02d3(&local_a,unaff_SS,iVar4,uVar5);
      break;
    case 0xd:
switchD_005f_05c0_caseD_d:
      local_11[0] = 0xd;
      local_11._1_2_ = FUN_005f_04dd(&local_a,unaff_SS,iVar4,uVar5);
    }
  }
  if ((int)local_11._1_2_ < 0) {
    return local_11._1_2_;
  }
  uVar3 = MBASRV_17_APR_84_092c
                    ((int)local_a,(int)((ulong)local_a >> 0x10),local_11._0_2_,3,(int)*puVar1,
                     (int)((ulong)*puVar1 >> 0x10));
  if (0x7fff < uVar3) {
    return -0x1fa;
  }
LAB_005f_06c2:
  return 2;
}


// ---- DEMENU_27_MAR_84_06c8 @ 005f:06c8

int __stdcall16far DEMENU_27_MAR_84_06c8(uint param_1,undefined4 param_2)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  undefined1 local_11;
  uint local_10;
  undefined1 local_e [6];
  int *local_8;
  
  uVar2 = (undefined2)((ulong)param_2 >> 0x10);
  iVar1 = (int)param_2;
  local_8 = (int *)*(undefined4 *)(iVar1 + 0xe9);
  uVar3 = (undefined2)((ulong)local_8 >> 0x10);
  if (((((int *)local_8)[1] != 0 || *local_8 != 0) && ((char)((int *)local_8)[0xc] != -1)) &&
     ((byte)param_1 < 0xe)) {
    local_10 = DESCR1_06_MAR_84_040b(local_e,unaff_SS,iVar1,uVar2);
    if (0x7fff < local_10) {
      DEHK07_31_OCT_83_0002(local_10,iVar1,uVar2);
    }
    local_10 = FUN_005f_057e(param_1,iVar1,uVar2);
    if ((int)local_10 < 0) {
      return local_10;
    }
    *(undefined1 *)((int)(int *)local_8 + (param_1 & 0xff) + 5) = 0;
    local_10 = DESCR1_06_MAR_84_05b1(&local_11,unaff_SS,local_e,unaff_SS,iVar1,uVar2);
    if (0x7fff < local_10) {
      DEHK07_31_OCT_83_0002(local_10,iVar1,uVar2);
    }
  }
  return 2;
}


// ---- DEMENU_27_MAR_84_076d @ 005f:076d

int __stdcall16far DEMENU_27_MAR_84_076d(undefined4 param_1)

{
  int *piVar1;
  int iVar2;
  int *piVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  int local_c;
  uint local_a;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  piVar1 = (int *)*(undefined4 *)((int)param_1 + 0xe9);
  uVar5 = (undefined2)((ulong)piVar1 >> 0x10);
  piVar3 = (int *)piVar1;
  if ((piVar3[1] == 0 && *piVar1 == 0) || ((char)piVar3[0xc] == -1)) {
    local_c = 2;
  }
  else {
    local_c = 2;
    local_a = 0;
    do {
      if (0xd < local_a) {
        return local_c;
      }
      if (*(char *)((int)piVar3 + local_a + 5) == -1) {
        *(undefined1 *)((int)piVar3 + local_a + 5) = 0;
        iVar2 = FUN_005f_057e(local_a,(int)param_1,uVar4);
        if (1 < local_c) {
          local_c = iVar2;
        }
      }
      local_a = local_a + 1;
    } while (local_a != 0);
  }
  return local_c;
}


// ---- DEMENU_27_MAR_84_07e3 @ 005f:07e3

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

uint __stdcall16far DEMENU_27_MAR_84_07e3(undefined4 param_1)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  int *piVar6;
  undefined2 *puVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 unaff_SS;
  bool bVar10;
  undefined1 local_23;
  byte local_22;
  char local_21;
  uint local_20;
  uint local_1e;
  undefined2 local_1c [5];
  char local_12;
  char local_11;
  int local_c;
  undefined2 uStack_a;
  int *local_8;
  
  uVar2 = _UNK_005f_0000;
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  local_1e = DECNFG_21_JUN_84_0239(&local_22,unaff_SS,0x42,0x75,_UNK_005f_0000,iVar5,uVar8);
  if ((int)local_1e < 0) {
    return local_1e;
  }
  if (local_22 < 2) {
    return 2;
  }
  local_8 = (int *)*(undefined4 *)(iVar5 + 0xe9);
  uVar9 = (undefined2)((ulong)local_8 >> 0x10);
  piVar6 = (int *)local_8;
  bVar10 = piVar6[1] == 0 && *local_8 == 0;
  if (piVar6[1] != 0 || *local_8 != 0) {
    bVar10 = (char)piVar6[0xc] == -1;
  }
  if (bVar10) {
    return 2;
  }
  *(undefined1 *)((int)piVar6 + 0x17) = 0xff;
  uStack_a = (undefined2)((ulong)*(undefined4 *)(iVar5 + 2) >> 0x10);
  local_c = (int)*(undefined4 *)(iVar5 + 2);
  local_21 = '\0';
  local_1e = DESCR1_06_MAR_84_040b(&local_12,unaff_SS,iVar5,uVar8);
  if (local_1e < 0x8000) {
    if ((*(char *)(local_c + 0x58) != local_12) || (*(char *)(local_c + 0x59) != local_11)) {
      local_21 = -1;
      local_1e = MBASRV_17_APR_84_1432
                           (0xff,5,(int)*(undefined4 *)local_8,
                            (int)((ulong)*(undefined4 *)local_8 >> 0x10));
      if (0x7fff < local_1e) {
        return 0xfdfe;
      }
    }
    puVar7 = local_1c;
    for (iVar4 = 10; iVar4 != 0; iVar4 = iVar4 + -1) {
      puVar1 = puVar7;
      puVar7 = (undefined2 *)((int)puVar7 + 1);
      *(undefined1 *)puVar1 = 0;
    }
    local_20 = DESCR1_06_MAR_84_00e2(local_1c,unaff_SS,iVar5,uVar8);
    local_1c[0] = 0;
    local_1e = DEMENU_27_MAR_84_076d(iVar5,uVar8);
    local_20 = MBASRV_17_APR_84_04b7
                         (0x84,uVar2,3,(int)*(undefined4 *)local_8,
                          (int)((ulong)*(undefined4 *)local_8 >> 0x10));
    if ((-1 < (int)local_1e) && (local_20 < 0x8000)) {
      local_20 = DESCR1_06_MAR_84_022b(local_1c,unaff_SS,iVar5,uVar8);
      if (local_21 != '\0') {
        uVar3 = MBASRV_17_APR_84_1432
                          (0,5,(int)*(undefined4 *)local_8,
                           (int)((ulong)*(undefined4 *)local_8 >> 0x10));
        if (uVar3 < 0x8000) {
          return 2;
        }
        return 0xfdfe;
      }
      uVar3 = DESCR1_06_MAR_84_05b1(&local_23,unaff_SS,&local_12,unaff_SS,iVar5,uVar8);
      if (uVar3 < 0x8000) {
        return 2;
      }
      return uVar3;
    }
  }
  return 0xfe0c;
}


// ---- DEMENU_27_MAR_84_0960 @ 005f:0960

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

uint __stdcall16far DEMENU_27_MAR_84_0960(undefined4 param_1)

{
  undefined1 *puVar1;
  undefined2 *puVar2;
  undefined1 *puVar3;
  undefined2 uVar4;
  uint uVar5;
  int iVar6;
  int iVar7;
  int *piVar8;
  undefined1 *puVar9;
  undefined2 *puVar10;
  undefined1 *puVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  undefined2 unaff_SS;
  bool bVar14;
  undefined1 local_37;
  byte local_36;
  char local_35;
  undefined1 local_34;
  byte local_33;
  undefined1 local_32 [14];
  uint local_24;
  uint local_22;
  undefined2 local_20 [5];
  char local_16;
  char local_15;
  int *local_10;
  int local_c;
  undefined2 uStack_a;
  undefined1 *local_8;
  undefined2 local_6;
  
  uVar4 = _UNK_005f_0000;
  uVar12 = (undefined2)((ulong)param_1 >> 0x10);
  iVar7 = (int)param_1;
  local_22 = DECNFG_21_JUN_84_0239(&local_36,unaff_SS,0x42,0x85,_UNK_005f_0000,iVar7,uVar12);
  if ((int)local_22 < 0) {
    return local_22;
  }
  if (local_36 < 2) {
    return 2;
  }
  uStack_a = (undefined2)((ulong)*(undefined4 *)(iVar7 + 2) >> 0x10);
  local_c = (int)*(undefined4 *)(iVar7 + 2);
  local_10 = (int *)*(undefined4 *)(iVar7 + 0xe9);
  uVar13 = (undefined2)((ulong)local_10 >> 0x10);
  piVar8 = (int *)local_10;
  bVar14 = piVar8[1] == 0 && *local_10 == 0;
  if (piVar8[1] != 0 || *local_10 != 0) {
    bVar14 = (char)piVar8[0xc] == -1;
  }
  if (bVar14) {
LAB_005f_0b29:
    uVar5 = 2;
  }
  else {
    *(undefined1 *)((int)piVar8 + 0x17) = 0xff;
    local_35 = '\0';
    local_22 = DESCR1_06_MAR_84_040b(&local_16,unaff_SS,iVar7,uVar12);
    if ((int)local_22 < 0) {
      return local_22;
    }
    if ((*(char *)(local_c + 0x58) == local_16) && (*(char *)(local_c + 0x59) == local_15)) {
LAB_005f_0a1f:
      puVar10 = local_20;
      for (iVar6 = 10; iVar6 != 0; iVar6 = iVar6 + -1) {
        puVar2 = puVar10;
        puVar10 = (undefined2 *)((int)puVar10 + 1);
        *(undefined1 *)puVar2 = 0;
      }
      local_24 = DESCR1_06_MAR_84_00e2(local_20,unaff_SS,iVar7,uVar12);
      local_20[0] = 0;
      uVar13 = (undefined2)((ulong)*(undefined4 *)(local_c + 7) >> 0x10);
      puVar9 = (undefined1 *)(undefined1 *)*(undefined4 *)(local_c + 7);
      local_33 = puVar9[0xe];
      puVar11 = local_32;
      local_8 = puVar9;
      local_6 = uVar13;
      for (uVar5 = (uint)local_33; uVar5 != 0; uVar5 = uVar5 - 1) {
        puVar3 = puVar11;
        puVar11 = puVar11 + 1;
        puVar1 = puVar9;
        puVar9 = puVar9 + 1;
        *puVar3 = *puVar1;
      }
      local_22 = DEMENU_27_MAR_84_076d(iVar7,uVar12);
      local_24 = MBASRV_17_APR_84_04b7
                           (&local_33,unaff_SS,1,(int)*(undefined4 *)local_10,
                            (int)((ulong)*(undefined4 *)local_10 >> 0x10));
      if (((int)local_22 < 0) || (0x7fff < local_24)) {
        return 0xfe0c;
      }
      local_24 = DESCR1_06_MAR_84_022b(local_20,unaff_SS,iVar7,uVar12);
      if ((local_35 != -1) ||
         (local_22 = MBASRV_17_APR_84_1432
                               (0,5,(int)*(undefined4 *)local_10,
                                (int)((ulong)*(undefined4 *)local_10 >> 0x10)), local_22 < 0x8000))
      {
        local_22 = MBASRV_17_APR_84_078c
                             (&local_34,unaff_SS,7,0,uVar4,(int)*(undefined4 *)local_10,
                              (int)((ulong)*(undefined4 *)local_10 >> 0x10));
        if (0x7fff < local_22) {
          DEHK07_31_OCT_83_0002(0xfdfb,iVar7,uVar12);
        }
        if ((local_35 == '\0') &&
           (uVar5 = DESCR1_06_MAR_84_05b1(&local_37,unaff_SS,&local_16,unaff_SS,iVar7,uVar12),
           (int)uVar5 < 0)) {
          return uVar5;
        }
        goto LAB_005f_0b29;
      }
    }
    else {
      local_35 = -1;
      local_22 = MBASRV_17_APR_84_1432
                           (0xff,5,(int)*(undefined4 *)local_10,
                            (int)((ulong)*(undefined4 *)local_10 >> 0x10));
      if (local_22 < 0x8000) goto LAB_005f_0a1f;
    }
    uVar5 = 0xfdfe;
  }
  return uVar5;
}


// ---- DEMENU_27_MAR_84_0b33 @ 005f:0b33

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far DEMENU_27_MAR_84_0b33(undefined4 param_1)

{
  char *pcVar1;
  char *pcVar2;
  char cVar3;
  undefined2 uVar4;
  int iVar5;
  byte bVar6;
  uint uVar7;
  uint uVar8;
  int iVar9;
  undefined2 uVar10;
  int iVar11;
  char *pcVar12;
  char *pcVar13;
  undefined2 uVar14;
  undefined2 uVar15;
  undefined2 uVar16;
  undefined2 unaff_SS;
  bool bVar17;
  undefined1 local_1d [2];
  byte abStack_1b [2];
  undefined2 local_19;
  byte local_17;
  uint local_16;
  int local_10;
  undefined2 uStack_e;
  int local_c;
  undefined2 uStack_a;
  int *local_8;
  
  uVar4 = _UNK_005f_0000;
  uVar14 = (undefined2)((ulong)param_1 >> 0x10);
  iVar9 = (int)param_1;
  uStack_a = (undefined2)((ulong)*(undefined4 *)(iVar9 + 2) >> 0x10);
  local_c = (int)*(undefined4 *)(iVar9 + 2);
  local_8 = (int *)*(undefined4 *)(iVar9 + 0xe9);
  uVar15 = (undefined2)((ulong)local_8 >> 0x10);
  if (((int *)local_8)[1] != 0 || *local_8 != 0) {
    uStack_e = (undefined2)((ulong)*(undefined4 *)(iVar9 + 0x24) >> 0x10);
    local_10 = (int)*(undefined4 *)(iVar9 + 0x24);
    if (1 < *(uint *)(local_10 + 2)) {
      iVar5 = *(int *)(local_10 + 6) + *(int *)(local_10 + 2) + -1;
      *(int *)(local_10 + 4) = iVar5;
      if ((char)((int *)local_8)[2] == *(char *)(local_10 + iVar5 + 8)) {
        local_17 = 0;
        do {
          iVar5 = CONCAT11((char)((uint)iVar5 >> 8),local_17);
          if (9 < local_17) break;
          iVar5 = (uint)local_17 * 0xb;
          bVar6 = *(byte *)(iVar5 + 0x10);
          local_19 = CONCAT11(bVar6,(undefined1)local_19);
          uVar7 = (uint)bVar6;
          if (uVar7 < *(uint *)(local_10 + 2)) {
            iVar11 = *(int *)(local_10 + 4) - uVar7;
            bVar17 = iVar11 == 0;
            pcVar12 = (char *)(iVar5 + 7);
            pcVar13 = (char *)(local_10 + iVar11 + 8);
            do {
              uVar8 = uVar7;
              uVar7 = uVar8;
              if (uVar8 == 0) goto LAB_005f_0be8;
              do {
                if (uVar7 == 0) break;
                uVar7 = uVar7 - 1;
                pcVar2 = pcVar13;
                pcVar13 = pcVar13 + 1;
                pcVar1 = pcVar12;
                pcVar12 = pcVar12 + 1;
                bVar17 = *pcVar1 == *pcVar2;
              } while (bVar17);
            } while (bVar17);
            uVar8 = uVar8 - uVar7;
LAB_005f_0be8:
            if (uVar8 == 0) {
              *(int *)(local_10 + 2) = *(int *)(local_10 + 2) - (uint)bVar6;
              iVar11 = *(int *)(local_10 + 4) - (uint)bVar6;
              *(int *)(local_10 + 4) = iVar11;
              cVar3 = *(char *)(iVar5 + 0x11);
              local_19 = CONCAT11(bVar6,cVar3);
              *(char *)(local_10 + iVar11 + 8) = cVar3;
              if ((cVar3 == '\x06') || (cVar3 == '\a')) {
                uVar16 = (undefined2)((ulong)*(undefined4 *)(local_c + 0x6a) >> 0x10);
                uVar10 = (undefined2)*(undefined4 *)(local_c + 0x6a);
                uVar15 = 0x98;
              }
              else {
                uVar16 = (undefined2)((ulong)*(undefined4 *)(local_c + 0x6a) >> 0x10);
                uVar10 = (undefined2)*(undefined4 *)(local_c + 0x6a);
                uVar15 = 0x94;
              }
              UTIO_0002(4,uVar15,uVar4,uVar10,uVar16);
              DEMACR_21_FEB_84_1341(local_19._1_1_ + '\x01',local_19,iVar9,uVar14);
              return 0xff;
            }
          }
          local_17 = local_17 + 1;
        } while (local_17 != 0);
        DEMACR_21_FEB_84_1341
                  (*(undefined2 *)(local_10 + 2),CONCAT11((char)((uint)iVar5 >> 8),0xff),iVar9,
                   uVar14);
        UTIO_0002(4,0x9c,uVar4,(int)*(undefined4 *)(local_c + 0x6a),
                  (int)((ulong)*(undefined4 *)(local_c + 0x6a) >> 0x10));
        local_16 = MBASRV_17_APR_84_078c
                             (abStack_1b,unaff_SS,*(int *)(local_10 + 2) + -1,
                              local_10 + *(int *)(local_10 + 6) + 8,uStack_e,
                              (int)*(undefined4 *)local_8,
                              (int)((ulong)*(undefined4 *)local_8 >> 0x10));
        if (local_16 < 0x8000) {
          if (abStack_1b[0] == 0xff) {
            bVar6 = (byte)(local_16 >> 8);
            local_16 = MBASRV_17_APR_84_109a
                                 (0xffff,0,0,0,(uint)bVar6 << 8,CONCAT11(bVar6,1),
                                  (int)*(undefined4 *)local_8,
                                  (int)((ulong)*(undefined4 *)local_8 >> 0x10));
            _local_1d = 0xff0200;
          }
          else {
            _local_1d = (uint3)abStack_1b[0] << 0x10;
            _local_1d = CONCAT21(stack0xffe4,0xff);
          }
          if (1 < (int)local_16) {
            uVar4 = stack0xffe4;
            local_16 = MBASRV_17_APR_84_109a
                                 (0xffff,*(undefined2 *)(local_10 + 2),
                                  local_10 + *(int *)(local_10 + 6) + 8,uStack_e,local_1d,uVar4,
                                  (int)*(undefined4 *)local_8,
                                  (int)((ulong)*(undefined4 *)local_8 >> 0x10));
          }
          if (0x7fff < local_16) {
            DEHK07_31_OCT_83_0002(0xfdfa,iVar9,uVar14);
          }
          *(undefined2 *)(local_10 + 4) = *(undefined2 *)(local_10 + 6);
          *(undefined2 *)(local_10 + 2) = 0;
          return 0;
        }
        DEHK07_31_OCT_83_0002(0xfdfb,iVar9,uVar14);
      }
    }
  }
  return 0;
}


// ---- DEMENU_27_MAR_84_0d6e @ 005f:0d6e

undefined2 __stdcall16far DEMENU_27_MAR_84_0d6e(undefined1 *param_1,undefined4 param_2)

{
  uint uVar1;
  undefined2 unaff_SS;
  undefined1 local_b [3];
  int *local_8;
  
  local_8 = (int *)*(undefined4 *)((int)param_2 + 0xe9);
  *param_1 = 0;
  if (((int *)local_8)[1] != 0 || *local_8 != 0) {
    uVar1 = MBASRV_17_APR_84_1016
                      (local_b,unaff_SS,(int)*(undefined4 *)local_8,
                       (int)((ulong)*(undefined4 *)local_8 >> 0x10));
    if (0x7fff < uVar1) {
      return 0xfdf9;
    }
    *param_1 = local_b[0];
  }
  return 2;
}


// ---- DEMENU_27_MAR_84_0dcd @ 005f:0dcd

undefined2 __stdcall16far DEMENU_27_MAR_84_0dcd(undefined4 param_1)

{
  uint *puVar1;
  uint uVar2;
  
  puVar1 = (uint *)*(undefined4 *)((int)param_1 + 0xe9);
  uVar2 = ((uint *)puVar1)[1] | *puVar1;
  if ((uVar2 != 0) &&
     (uVar2 = MBASRV_17_APR_84_0f6a
                        (uVar2 & 0xff00,(int)*(undefined4 *)puVar1,
                         (int)((ulong)*(undefined4 *)puVar1 >> 0x10)), 0x7fff < uVar2)) {
    return 0xfdcd;
  }
  return 2;
}


