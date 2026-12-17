// ---- DEGRPE_02_MAR_84_0002 @ 0037:0002

undefined4 __stdcall16far DEGRPE_02_MAR_84_0002(uint param_1,undefined4 param_2,undefined4 param_3)

{
  char cVar1;
  uint uVar2;
  undefined2 uVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  iVar4 = (int)param_2;
  iVar5 = iVar4;
  DEFI07_31_OCT_83_0002(0xff,6,0,0,iVar4,uVar6);
  UTARI2_0002(0x12,iVar5,uVar6);
  uVar2 = (param_1 - 1) / 2;
  cVar1 = -1;
  if ((param_1 & 1) == 0) {
    cVar1 = '\0';
  }
  DEWR07_20_JUL_83_0002(cVar1,uVar2,iVar4,uVar6,(int)param_3,(int)((ulong)param_3 >> 0x10));
  if (cVar1 == -1) {
    uVar3 = (undefined2)((ulong)uVar2 * 0xe >> 0x10);
    iVar4 = (int)((ulong)uVar2 * 0xe);
    *(undefined2 *)(iVar5 + iVar4) = 0;
    *(undefined2 *)(iVar5 + iVar4 + 5) = 0;
    *(undefined2 *)(iVar5 + iVar4 + 2) = 0;
    *(undefined1 *)(iVar5 + iVar4 + 4) = 5;
  }
  else {
    uVar3 = (undefined2)((ulong)uVar2 * 0xe >> 0x10);
    iVar4 = (int)((ulong)uVar2 * 0xe);
    *(undefined2 *)(iVar5 + iVar4 + 7) = 0;
    *(undefined2 *)(iVar5 + iVar4 + 0xc) = 0;
    *(undefined2 *)(iVar5 + iVar4 + 9) = 0;
    *(undefined1 *)(iVar5 + iVar4 + 0xb) = 5;
  }
  return CONCAT22(uVar3,2);
}


// ---- DEGRPE_02_MAR_84_00c1 @ 0037:00c1

int __stdcall16far
DEGRPE_02_MAR_84_00c1(undefined2 *param_1,int *param_2,int param_3,undefined4 param_4)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  undefined4 uVar4;
  int iVar5;
  int iVar6;
  int *piVar7;
  undefined4 *puVar8;
  undefined1 *puVar9;
  undefined1 *puVar10;
  undefined1 *puVar11;
  undefined2 uVar12;
  int iVar13;
  undefined2 uVar14;
  undefined2 uVar15;
  undefined2 uVar16;
  undefined2 unaff_SS;
  bool bVar17;
  int local_16;
  int local_12;
  undefined4 *local_c;
  int local_8;
  undefined2 uStack_6;
  
  uVar12 = (undefined2)((ulong)param_4 >> 0x10);
  iVar6 = (int)param_4;
  local_8 = iVar6 + 0x9c;
  uStack_6 = uVar12;
  DETB08_12_JUL_83_0002(local_8,uVar12);
  local_16 = DETB07_12_JUL_83_0002(&local_c,unaff_SS,local_8,uStack_6);
  if (-1 < local_16) {
    while( true ) {
      piVar7 = (int *)param_2;
      uVar14 = (undefined2)((ulong)param_2 >> 0x10);
      if (local_16 != 2) break;
      iVar13 = (int)((ulong)*local_c >> 0x10);
      iVar5 = (int)*local_c;
      if (param_3 == 0) {
        bVar17 = false;
        if (piVar7[1] == iVar13) {
          bVar17 = *param_2 == iVar5;
        }
        if (!bVar17) goto LAB_0037_0120;
LAB_0037_012c:
        *param_2 = iVar5;
        piVar7[1] = iVar13;
        goto LAB_0037_0236;
      }
LAB_0037_0120:
      if (*(int *)(iVar5 + 3) == param_3) goto LAB_0037_012c;
      local_16 = DETB07_12_JUL_83_0002(&local_c,unaff_SS,local_8,uStack_6);
    }
    do {
      if (local_16 < 0) goto LAB_0037_01d1;
      if (piVar7[1] == 0 && *param_2 == 0) {
        return -0x1a0;
      }
      local_16 = DETB12_12_JUL_83_0002(&local_c,unaff_SS,local_8,uStack_6);
    } while (local_16 < 0);
    uVar14 = (undefined2)((ulong)*(undefined4 *)param_2 >> 0x10);
    iVar13 = (int)*(undefined4 *)param_2;
    iVar5 = DEFR07_31_OCT_83_0002(iVar13,uVar14);
    local_12 = *(int *)(iVar13 + 6) - iVar5;
    uVar15 = (undefined2)((ulong)local_c >> 0x10);
    local_16 = DEFR04_16_APR_84_06cf
                         (*(undefined2 *)(iVar13 + 3),(undefined4 *)local_c + 2,uVar15,
                          (undefined4 *)local_c + 3,uVar15,local_12 - *(int *)(iVar13 + 1),iVar6,
                          uVar12);
LAB_0037_01d1:
    if (-1 < local_16) {
      uVar15 = (undefined2)((ulong)local_c >> 0x10);
      puVar8 = (undefined4 *)local_c;
      uVar16 = (undefined2)((ulong)puVar8[2] >> 0x10);
      puVar9 = (undefined1 *)(undefined1 *)puVar8[2];
      uVar14 = *(undefined2 *)(puVar9 + 6);
      puVar3 = *(undefined1 **)param_2;
      puVar10 = (undefined1 *)puVar3;
      puVar11 = puVar9;
      for (; local_12 != 0; local_12 = local_12 + -1) {
        puVar2 = puVar11;
        puVar11 = puVar11 + 1;
        puVar1 = puVar10;
        puVar10 = puVar10 + 1;
        *puVar2 = *puVar1;
      }
      *(undefined2 *)(puVar9 + 6) = uVar14;
      uVar16 = (undefined2)((ulong)*(undefined4 *)param_2 >> 0x10);
      uVar14 = (undefined2)*(undefined4 *)param_2;
      *(undefined2 *)local_c = uVar14;
      *(undefined2 *)((int)puVar8 + 2) = uVar16;
      local_16 = DEFI04_10_MAY_84_0002(puVar8 + 1,uVar15,uVar14,uVar16,iVar6,uVar12);
      if (-1 < local_16) {
LAB_0037_0236:
        uVar4 = ((undefined4 *)local_c)[2];
        *param_1 = (int)uVar4;
        ((undefined2 *)param_1)[1] = (int)((ulong)uVar4 >> 0x10);
        local_16 = 2;
      }
    }
  }
  return local_16;
}


// ---- FUN_0037_0253 @ 0037:0253

undefined2
FUN_0037_0253(undefined2 *param_1,undefined2 *param_2,uint *param_3,int param_4,undefined4 param_5)

{
  int *piVar1;
  undefined4 uVar2;
  undefined2 uVar3;
  int iVar4;
  int iVar5;
  uint uVar6;
  int iVar7;
  int *piVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 unaff_SS;
  bool bVar12;
  undefined4 *local_10;
  undefined4 *local_c;
  uint local_8;
  undefined4 local_6;
  
  bVar12 = &stack0x0000 == (undefined1 *)0x1a;
  uVar9 = (undefined2)((ulong)param_5 >> 0x10);
  iVar7 = (int)param_5;
  local_8 = *(uint *)(iVar7 + 0xc);
  local_6 = *(undefined4 *)(iVar7 + 0x46);
  local_c = (undefined4 *)*(undefined4 *)(iVar7 + 0x4e);
  piVar8 = (int *)(int *)*local_c;
  iVar4 = *(int *)((undefined4 *)local_c + 2);
  do {
    iVar5 = iVar4;
    iVar4 = iVar5;
    if (iVar5 == 0) goto LAB_0037_029e;
    do {
      if (iVar4 == 0) break;
      iVar4 = iVar4 + -1;
      piVar1 = piVar8;
      piVar8 = piVar8 + 1;
      bVar12 = param_4 == *piVar1;
    } while (!bVar12);
  } while (!bVar12);
  iVar5 = iVar5 - iVar4;
LAB_0037_029e:
  uVar6 = iVar5 - 1;
  if (uVar6 == 0xffff) {
    return 0xfe67;
  }
  *param_3 = uVar6;
  iVar4 = DETB06_12_JUL_83_0002(uVar6,&local_10,unaff_SS,(int)local_6,(int)((ulong)local_6 >> 0x10))
  ;
  if (iVar4 == 3) {
LAB_0037_0341:
    uVar9 = 0xfe5f;
  }
  else {
    uVar10 = (undefined2)((ulong)*local_10 >> 0x10);
    uVar3 = (undefined2)*local_10;
    *param_2 = uVar3;
    ((undefined2 *)param_2)[1] = uVar10;
    uVar11 = (undefined2)((ulong)param_1 >> 0x10);
    *param_1 = uVar3;
    ((undefined2 *)param_1)[1] = uVar10;
    if (local_8 <= uVar6) {
      return 3;
    }
    iVar4 = DETB06_12_JUL_83_0002
                      (uVar6,&local_10,unaff_SS,(int)*(undefined4 *)(iVar7 + 0x4a),
                       (int)((ulong)*(undefined4 *)(iVar7 + 0x4a) >> 0x10));
    if (iVar4 == 2) {
      uVar2 = *local_10;
      *param_1 = (int)uVar2;
      ((undefined2 *)param_1)[1] = (int)((ulong)uVar2 >> 0x10);
    }
    else {
      DETB14_12_JUL_83_0002
                (&local_8,unaff_SS,(int)*(undefined4 *)(iVar7 + 0x4a),
                 (int)((ulong)*(undefined4 *)(iVar7 + 0x4a) >> 0x10));
      if (local_8 != 0) goto LAB_0037_0341;
    }
    uVar9 = 2;
  }
  return uVar9;
}


// ---- FUN_0037_034f @ 0037:034f

int FUN_0037_034f(undefined2 *param_1,int *param_2,int *param_3,undefined4 param_4)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int *piVar5;
  int *piVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 unaff_SS;
  int local_a;
  uint local_8;
  undefined4 *local_6;
  
  uVar7 = (undefined2)((ulong)param_4 >> 0x10);
  iVar4 = (int)param_4;
  uVar8 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0x46) >> 0x10);
  iVar3 = (int)*(undefined4 *)(iVar4 + 0x46);
  uVar9 = (undefined2)((ulong)param_3 >> 0x10);
  piVar5 = (int *)param_3;
  if (piVar5[1] == 0 && *param_3 == 0) {
    *(undefined2 *)(iVar3 + 8) = *(undefined2 *)(iVar4 + 8);
    DETB08_12_JUL_83_0002(iVar3,uVar8);
  }
  iVar2 = DETB07_12_JUL_83_0002
                    (&local_6,unaff_SS,(int)*(undefined4 *)(iVar4 + 0x46),
                     (int)((ulong)*(undefined4 *)(iVar4 + 0x46) >> 0x10));
  if (-1 < iVar2) {
    piVar6 = (int *)param_2;
    uVar10 = (undefined2)((ulong)param_2 >> 0x10);
    if (iVar2 == 3) {
      *param_3 = 0;
      piVar5[1] = 0;
      *param_2 = 0;
      piVar6[1] = 0;
      *(undefined2 *)(iVar3 + 8) = *(undefined2 *)(iVar4 + 0xc);
    }
    else {
      iVar2 = (int)((ulong)*local_6 >> 0x10);
      iVar3 = (int)*local_6;
      *param_3 = iVar3;
      piVar5[1] = iVar2;
      *param_2 = iVar3;
      piVar6[1] = iVar2;
      *param_1 = 3;
      DETB13_12_JUL_83_0002
                (&local_8,unaff_SS,(int)*(undefined4 *)(iVar4 + 0x46),
                 (int)((ulong)*(undefined4 *)(iVar4 + 0x46) >> 0x10));
      local_8 = local_8 - 1;
      if (local_8 < *(uint *)(iVar4 + 0xc)) {
        iVar3 = DETB06_12_JUL_83_0002
                          (local_8,&local_6,unaff_SS,(int)*(undefined4 *)(iVar4 + 0x4a),
                           (int)((ulong)*(undefined4 *)(iVar4 + 0x4a) >> 0x10));
        if (iVar3 == 2) {
          uVar1 = *local_6;
          *param_2 = (int)uVar1;
          piVar6[1] = (int)((ulong)uVar1 >> 0x10);
        }
        else {
          DETB14_12_JUL_83_0002
                    (&local_a,unaff_SS,(int)*(undefined4 *)(iVar4 + 0x4a),
                     (int)((ulong)*(undefined4 *)(iVar4 + 0x4a) >> 0x10));
          if (local_a != 0) {
            return -0x1a1;
          }
        }
        *param_1 = 2;
        return 2;
      }
    }
    iVar2 = 2;
  }
  return iVar2;
}


// ---- FUN_0037_0478 @ 0037:0478

undefined2
FUN_0037_0478(undefined4 param_1,undefined2 *param_2,undefined4 param_3,int *param_4,uint *param_5,
             uint *param_6,undefined4 param_7,undefined4 param_8)

{
  undefined2 uVar1;
  int iVar2;
  int *piVar3;
  int iVar4;
  undefined2 uVar5;
  int iVar6;
  undefined4 local_6;
  
  uVar1 = (undefined2)((ulong)param_4 >> 0x10);
  iVar2 = (int)param_7;
  iVar4 = (int)((ulong)param_7 >> 0x10);
  if (*param_6 == 0) {
    iVar6 = iVar2;
    DEFI07_31_OCT_83_0002(0xff,6,0,0,iVar2,iVar4);
    *param_5 = *(int *)(iVar6 + 0x10) << 1;
    UTARI2_0002(0xb,iVar6,iVar4);
    *param_4 = iVar6;
    ((int *)param_4)[1] = iVar4;
  }
  do {
    while( true ) {
      uVar5 = (undefined2)((ulong)param_2 >> 0x10);
      if (*param_5 <= *param_6) {
        *param_2 = 0;
        ((undefined2 *)param_2)[1] = 0;
        return 2;
      }
      iVar6 = (int)((ulong)*(int **)param_4 >> 0x10);
      piVar3 = (int *)*(int **)param_4;
      UTARI2_0002(7,piVar3,iVar6);
      *param_4 = (int)piVar3;
      ((int *)param_4)[1] = iVar6;
      local_6 = (int *)CONCAT22(iVar6,piVar3);
      *param_6 = *param_6 + 1;
      if ((char)piVar3[2] != '\x03') break;
      *piVar3 = *(int *)(iVar2 + 3);
    }
  } while (((char)piVar3[2] == '\x05') || ((char)piVar3[2] == '\x06'));
  if (*local_6 == 0) {
    uVar1 = 0xfe5e;
  }
  else {
    uVar1 = FUN_0037_0253((int)param_1,(int)((ulong)param_1 >> 0x10),(undefined2 *)param_2,uVar5,
                          (int)param_3,(int)((ulong)param_3 >> 0x10),*local_6,(int)param_8,
                          (int)((ulong)param_8 >> 0x10));
  }
  return uVar1;
}


// ---- FUN_0037_056c @ 0037:056c

int FUN_0037_056c(int param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  undefined1 local_18 [2];
  undefined1 local_16 [2];
  undefined2 local_14;
  undefined1 local_12 [4];
  undefined1 local_e [4];
  int local_a;
  int local_8;
  undefined1 local_6 [4];
  
  local_14 = 0;
LAB_0037_0577:
  do {
    iVar1 = FUN_0037_0478(local_e,unaff_SS,&local_a,unaff_SS,local_18,unaff_SS,local_12,unaff_SS,
                          local_16,unaff_SS,&local_14,unaff_SS,(int)param_2,
                          (int)((ulong)param_2 >> 0x10),(int)param_3,(int)((ulong)param_3 >> 0x10));
    if (iVar1 < 0) {
      return iVar1;
    }
    if (local_8 == 0 && local_a == 0) {
      return 2;
    }
    uVar2 = (undefined2)param_4;
    uVar4 = (undefined2)((ulong)param_4 >> 0x10);
    if ((param_1 == 3) && (iVar1 != 3)) {
      iVar1 = DEGRPE_02_MAR_84_00c1(local_6,unaff_SS,&param_2,unaff_SS,0,uVar2,uVar4);
      if (iVar1 < 0) {
        return iVar1;
      }
      uVar4 = (undefined2)((ulong)param_4 >> 0x10);
      uVar2 = (undefined2)param_4;
      uVar5 = local_6._2_2_;
      uVar3 = local_6._0_2_;
    }
    else {
      if ((param_1 == 3) || (iVar1 != 3)) goto LAB_0037_0577;
      uVar5 = (undefined2)((ulong)param_2 >> 0x10);
      uVar3 = (undefined2)param_2;
    }
    iVar1 = DEGRPE_02_MAR_84_0002(local_14,uVar3,uVar5,uVar2,uVar4);
    if (iVar1 < 0) {
      return iVar1;
    }
  } while( true );
}


// ---- DEGRPE_02_MAR_84_0621 @ 0037:0621

uint __stdcall16far DEGRPE_02_MAR_84_0621(undefined4 param_1,undefined4 param_2)

{
  char cVar1;
  uint uVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  undefined2 local_e;
  int local_c;
  int local_a;
  undefined1 local_8 [4];
  
  local_c = 0;
  local_a = 0;
  while( true ) {
    uVar3 = (undefined2)((ulong)param_1 >> 0x10);
    uVar2 = FUN_0037_034f(&local_e,unaff_SS,local_8,unaff_SS,&local_c,unaff_SS,(int)param_1,uVar3);
    if ((int)uVar2 < 0) {
      return uVar2;
    }
    if (local_a == 0 && local_c == 0) break;
    cVar1 = *(char *)(local_8._0_2_ + 5);
    if (((cVar1 == '\x03') || (cVar1 == '\x04')) &&
       (uVar2 = FUN_0037_056c(local_e,local_8._0_2_,local_8._2_2_,(int)param_1,uVar3,(int)param_2,
                              (int)((ulong)param_2 >> 0x10)), 0x7fff < uVar2)) {
      return uVar2;
    }
  }
  return 2;
}


// ---- FUN_0037_0697 @ 0037:0697

uint FUN_0037_0697(int param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  uint uVar1;
  undefined2 uVar2;
  undefined2 unaff_SS;
  undefined1 local_18 [2];
  undefined1 local_16 [2];
  undefined2 local_14;
  undefined2 *local_12;
  undefined1 local_e [4];
  int local_a;
  int local_8;
  
  local_14 = 0;
  while( true ) {
    uVar2 = (undefined2)((ulong)param_2 >> 0x10);
    uVar1 = FUN_0037_0478(local_e,unaff_SS,&local_a,unaff_SS,local_18,unaff_SS,&local_12,unaff_SS,
                          local_16,unaff_SS,&local_14,unaff_SS,(int)param_2,uVar2,(int)param_3,
                          (int)((ulong)param_3 >> 0x10));
    if ((int)uVar1 < 0) {
      return uVar1;
    }
    if (local_8 == 0 && local_a == 0) break;
    if ((param_1 != 3) || (uVar1 == 3)) {
      if ((param_1 == 3) || (uVar1 != 3)) {
        if ((param_1 != 3) && (uVar1 != 3)) {
          *local_12 = *(undefined2 *)(local_e._0_2_ + 3);
        }
      }
      else {
        uVar1 = DEGRPE_02_MAR_84_0002
                          (local_14,(int)param_2,uVar2,(int)param_4,(int)((ulong)param_4 >> 0x10));
        if (0x7fff < uVar1) {
          return uVar1;
        }
      }
    }
  }
  return 2;
}


// ---- DEGRPE_02_MAR_84_0739 @ 0037:0739

uint __stdcall16far DEGRPE_02_MAR_84_0739(undefined4 param_1,undefined4 param_2)

{
  char cVar1;
  uint uVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  undefined2 local_e;
  int local_c;
  int local_a;
  undefined1 local_8 [4];
  
  local_c = 0;
  local_a = 0;
  while( true ) {
    uVar3 = (undefined2)((ulong)param_1 >> 0x10);
    uVar2 = FUN_0037_034f(&local_e,unaff_SS,local_8,unaff_SS,&local_c,unaff_SS,(int)param_1,uVar3);
    if ((int)uVar2 < 0) {
      return uVar2;
    }
    if (local_a == 0 && local_c == 0) break;
    cVar1 = *(char *)(local_8._0_2_ + 5);
    if (((cVar1 == '\x03') || (cVar1 == '\x04')) &&
       (uVar2 = FUN_0037_0697(local_e,local_8._0_2_,local_8._2_2_,(int)param_1,uVar3,(int)param_2,
                              (int)((ulong)param_2 >> 0x10)), 0x7fff < uVar2)) {
      return uVar2;
    }
  }
  return 2;
}


// ---- FUN_0037_07af @ 0037:07af

int FUN_0037_07af(int param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  int iVar1;
  undefined2 unaff_SS;
  undefined1 local_18 [2];
  undefined1 local_16 [2];
  undefined2 local_14;
  undefined1 local_12 [4];
  undefined1 local_e [4];
  int local_a;
  int local_8;
  undefined1 local_6 [4];
  
  local_14 = 0;
  do {
    do {
      iVar1 = FUN_0037_0478(local_e,unaff_SS,&local_a,unaff_SS,local_18,unaff_SS,local_12,unaff_SS,
                            local_16,unaff_SS,&local_14,unaff_SS,(int)param_2,
                            (int)((ulong)param_2 >> 0x10),(int)param_3,(int)((ulong)param_3 >> 0x10)
                           );
      if (iVar1 < 0) {
        return iVar1;
      }
      if (local_8 == 0 && local_a == 0) {
        return 2;
      }
    } while ((param_1 != 3) || (iVar1 == 3));
    iVar1 = DEGRPE_02_MAR_84_00c1
                      (local_6,unaff_SS,&param_2,unaff_SS,0,(int)param_4,
                       (int)((ulong)param_4 >> 0x10));
    if (iVar1 < 0) {
      return iVar1;
    }
    iVar1 = DEGRPE_02_MAR_84_0002
                      (local_14,local_6._0_2_,local_6._2_2_,(int)param_4,
                       (int)((ulong)param_4 >> 0x10));
  } while (-1 < iVar1);
  return iVar1;
}


// ---- DEGRPE_02_MAR_84_084a @ 0037:084a

uint __stdcall16far DEGRPE_02_MAR_84_084a(undefined4 param_1,undefined4 param_2)

{
  uint uVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  int local_e;
  undefined1 local_c [4];
  undefined4 local_8;
  
  local_8 = 0;
  while( true ) {
    uVar2 = (undefined2)((ulong)param_1 >> 0x10);
    uVar1 = FUN_0037_034f(&local_e,unaff_SS,local_c,unaff_SS,&local_8,unaff_SS,(int)param_1,uVar2);
    if ((int)uVar1 < 0) {
      return uVar1;
    }
    if (local_8._2_2_ == 0 && (int)local_8 == 0) break;
    uVar3 = (undefined2)((ulong)param_2 >> 0x10);
    if ((*(char *)((int)local_8 + 5) == '\x03') || (*(char *)((int)local_8 + 5) == '\x04')) {
      uVar1 = FUN_0037_07af(local_e,(int)local_8,local_8._2_2_,(int)param_1,uVar2,(int)param_2,uVar3
                           );
      if (0x7fff < uVar1) {
        return uVar1;
      }
    }
    else if ((*(char *)((int)local_8 + 5) == '\x01') && (local_e != 3)) {
      DEBLKU_16_FEB_83_0551((int)local_8,local_8._2_2_,(int)param_2,uVar3);
    }
  }
  return 2;
}


