// ---- FUN_008b_0002 @ 008b:0002

undefined2 FUN_008b_0002(uint *param_1,int *param_2)

{
  int iVar1;
  undefined2 uVar2;
  char local_c;
  char local_b;
  uint local_8;
  
  uVar2 = (undefined2)((ulong)*(undefined4 *)param_2 >> 0x10);
  iVar1 = (int)*(undefined4 *)param_2;
  local_b = '\0';
  local_c = -1;
  local_8 = 0;
  while ((local_c == -1 && (local_8 < *param_1))) {
    if (local_b == '\0') {
      if (((*(char *)(iVar1 + local_8) == '/') && (*(char *)(iVar1 + local_8 + 1) == '*')) &&
         (1 < *param_1 - local_8)) {
        local_8 = local_8 + 2;
        local_b = -1;
      }
      else if ((*(char *)(iVar1 + local_8) == ' ') || (*(char *)(iVar1 + local_8) == '\r')) {
        local_8 = local_8 + 1;
      }
      else {
        local_c = '\0';
      }
    }
    if (local_b == -1) {
      if (((*(char *)(iVar1 + local_8) == '*') && (*(char *)(iVar1 + local_8 + 1) == '/')) &&
         (1 < *param_1 - local_8)) {
        local_8 = local_8 + 2;
        local_b = '\0';
      }
      else {
        local_8 = local_8 + 1;
      }
    }
  }
  if (local_b == -1) {
    uVar2 = 0xfd8f;
  }
  else {
    uVar2 = (undefined2)((ulong)param_2 >> 0x10);
    iVar1 = ((int *)param_2)[1];
    *param_2 = *param_2 + local_8;
    ((int *)param_2)[1] = iVar1;
    *param_1 = *param_1 - local_8;
    uVar2 = 2;
  }
  return uVar2;
}


// ---- FUN_008b_00e3 @ 008b:00e3

undefined2 FUN_008b_00e3(int *param_1,int param_2,char *param_3)

{
  char *pcVar1;
  char *pcVar2;
  undefined2 uVar3;
  bool bVar4;
  int local_4;
  
  *param_1 = 0;
  if (*param_3 == '$') {
    uVar3 = (undefined2)((ulong)param_3 >> 0x10);
    pcVar2 = (char *)param_3 + 1;
    bVar4 = true;
    do {
      local_4 = param_2;
      param_2 = local_4;
      if (local_4 == 0) goto LAB_008b_010f;
      do {
        if (param_2 == 0) break;
        param_2 = param_2 + -1;
        pcVar1 = pcVar2;
        pcVar2 = pcVar2 + 1;
        bVar4 = *pcVar1 == '$';
      } while (!bVar4);
    } while (!bVar4);
    local_4 = local_4 - param_2;
LAB_008b_010f:
    local_4 = local_4 + -1;
    if (local_4 != -1) {
      if (local_4 == 0) {
        if (((char *)param_3)[2] != '$') {
          return 0xfd8f;
        }
        local_4 = 1;
      }
      *param_1 = local_4 + 2;
      return 2;
    }
  }
  return 0xfd8f;
}


// ---- FUN_008b_014a @ 008b:014a

undefined2 FUN_008b_014a(int *param_1,uint param_2,char *param_3)

{
  char *pcVar1;
  undefined2 uVar2;
  char local_7;
  uint local_4;
  
  if (*param_3 == '\'') {
    *param_1 = 0;
    local_7 = '\0';
    local_4 = 1;
    while ((local_4 < param_2 && (local_7 == '\0'))) {
      uVar2 = (undefined2)((ulong)param_3 >> 0x10);
      pcVar1 = (char *)param_3;
      if (((pcVar1[local_4] == '\'') && (pcVar1[local_4 + 1] == '\'')) && (1 < param_2 - local_4)) {
        local_4 = local_4 + 2;
      }
      else if (pcVar1[local_4] == '\'') {
        local_7 = -1;
      }
      else {
        local_4 = local_4 + 1;
      }
    }
    if (local_7 != '\0') {
      *param_1 = local_4 + 1;
      return 2;
    }
  }
  return 0xfd8f;
}


// ---- FUN_008b_01cf @ 008b:01cf

undefined2 FUN_008b_01cf(undefined2 *param_1,int param_2,char *param_3)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined1 local_6 [4];
  
  if ((*param_3 == '$') &&
     (uVar2 = (undefined2)((ulong)param_3 >> 0x10), ((char *)param_3)[param_2 + -1] == '$')) {
    *(undefined2 *)0xc = 0xffff;
    iVar1 = SYML_007e(local_6,unaff_SS,0xf,param_2 + -2,(char *)param_3 + 1,uVar2,0,unaff_DS);
    if (iVar1 == 2) {
      *param_1 = *(undefined2 *)0xc;
      uVar2 = 2;
    }
    else {
      uVar2 = 0xfd8d;
    }
  }
  else {
    uVar2 = 0xfd8e;
  }
  return uVar2;
}


// ---- FUN_008b_0237 @ 008b:0237

undefined2 FUN_008b_0237(uint *param_1,uint param_2,undefined4 param_3,int param_4,char *param_5)

{
  char cVar1;
  char *pcVar2;
  undefined2 uVar3;
  uint local_6;
  uint local_4;
  
  if ((*param_5 == '\'') &&
     (uVar3 = (undefined2)((ulong)param_5 >> 0x10), pcVar2 = (char *)param_5,
     pcVar2[param_4 + -1] == '\'')) {
    local_4 = 1;
    for (local_6 = 0; (local_4 < param_4 - 1U && (local_6 < param_2)); local_6 = local_6 + 1) {
      cVar1 = pcVar2[local_4];
      *(char *)((int)param_3 + local_6) = cVar1;
      if ((cVar1 == '\'') && (pcVar2[local_4 + 1] == '\'')) {
        local_4 = local_4 + 2;
      }
      else {
        local_4 = local_4 + 1;
      }
    }
    *param_1 = local_6;
    if (param_4 - 1U == local_4) {
      uVar3 = 2;
    }
    else {
      uVar3 = 0xfd8c;
    }
  }
  else {
    uVar3 = 0xfd8e;
  }
  return uVar3;
}


// ---- FUN_008b_02c2 @ 008b:02c2

undefined2 FUN_008b_02c2(int param_1,char *param_2,uint *param_3)

{
  undefined2 local_4;
  
  local_4 = 2;
  if (3 < *param_3) {
    return 0xfd8e;
  }
  if (param_1 == 0) {
    *param_3 = 3;
    return 2;
  }
                    /* WARNING: Switch is manually overridden */
  switch(*param_3) {
  case 0:
    if (*param_2 == '$') {
LAB_008b_0308:
      *param_3 = 1;
      return 2;
    }
    goto LAB_008b_0325;
  case 2:
    if (*param_2 == '$') goto LAB_008b_0308;
    break;
  case 3:
    goto switchD_008b_02e7_caseD_3;
  }
  if (*param_2 == '\'') {
    *param_3 = 2;
  }
  else {
LAB_008b_0325:
    local_4 = 0xfd8f;
  }
switchD_008b_02e7_caseD_3:
  return local_4;
}


// ---- FUN_008b_033d @ 008b:033d

uint FUN_008b_033d(undefined4 param_1)

{
  int *piVar1;
  int iVar2;
  uint uVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  bool bVar5;
  bool bVar6;
  bool bVar7;
  int local_16;
  int local_14;
  int local_12;
  int local_10;
  int local_e;
  undefined4 local_c;
  int local_8;
  int local_6;
  undefined2 uStack_4;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  local_c = *(undefined4 *)((int)param_1 + 0x1c);
  uStack_4 = (undefined2)((ulong)local_c >> 0x10);
  local_6 = (int)local_c;
  local_e = *(int *)((int)param_1 + 0x20);
  local_8 = local_e;
  uVar3 = FUN_008b_0002(&local_8,unaff_SS,&local_6,unaff_SS);
  bVar7 = SBORROW2(uVar3,-1);
  bVar6 = (int)(uVar3 + 1) < 0;
  bVar5 = uVar3 == 0xffff;
  if ((int)uVar3 < 0) goto LAB_008b_03f0;
  local_16 = 0;
  uVar3 = FUN_008b_02c2(local_8,local_6,uStack_4,&local_16,unaff_SS);
  bVar7 = SBORROW2(uVar3,-1);
  bVar6 = (int)(uVar3 + 1) < 0;
  bVar5 = uVar3 == 0xffff;
  if ((int)uVar3 < 0) goto LAB_008b_03f0;
  if (local_16 == 1) {
    while (local_16 != 3 && local_8 != 0) {
                    /* WARNING: Switch is manually overridden */
      switch(local_16) {
      case 0:
        goto override_jmp_008b_03b5_case_0;
      case 1:
        uVar3 = FUN_008b_00e3(&local_10,unaff_SS,local_8,local_6,uStack_4);
        bVar7 = SBORROW2(uVar3,-1);
        bVar6 = (int)(uVar3 + 1) < 0;
        bVar5 = uVar3 == 0xffff;
LAB_008b_03d8:
        do {
          if (bVar5 || bVar7 != bVar6) goto LAB_008b_0446;
          uVar3 = FUN_008b_01cf(&local_12,unaff_SS,local_10,local_6,uStack_4);
          bVar7 = SBORROW2(uVar3,-1);
          bVar6 = (int)(uVar3 + 1) < 0;
          bVar5 = uVar3 == 0xffff;
LAB_008b_03f0:
        } while (bVar5 || bVar7 != bVar6);
        iVar2 = local_12 * 0x16;
        *(undefined2 *)(iVar2 + 0x2d) = 0;
        *(undefined2 *)(iVar2 + 0x29) = (int)local_c;
        *(undefined2 *)(iVar2 + 0x2b) = (int)((ulong)local_c >> 0x10);
        local_14 = 0;
        break;
      case 2:
        uVar3 = FUN_008b_014a(&local_10,unaff_SS,local_8,local_6,uStack_4);
        bVar7 = SBORROW2(uVar3,-1);
        bVar6 = (int)(uVar3 + 1) < 0;
        bVar5 = uVar3 == 0xffff;
        if ((int)uVar3 < 0) goto LAB_008b_03d8;
        uVar3 = FUN_008b_0237(&local_14,unaff_SS,local_e,(int)local_c,(int)((ulong)local_c >> 0x10),
                              local_10,local_6,uStack_4);
        bVar7 = SBORROW2(uVar3,-1);
        bVar6 = (int)(uVar3 + 1) < 0;
        bVar5 = uVar3 == 0xffff;
LAB_008b_0446:
        if (bVar5 || bVar7 != bVar6) {
          return uVar3;
        }
        piVar1 = (int *)(local_12 * 0x16 + 0x2d);
        *piVar1 = *piVar1 + local_14;
      }
      local_6 = local_6 + local_10;
      local_8 = local_8 - local_10;
      local_c = CONCAT22(local_c._2_2_,(int)local_c + local_14);
      local_e = local_e - local_14;
      uVar3 = FUN_008b_0002(&local_8,unaff_SS,&local_6,unaff_SS);
      if (0x7fff < uVar3) {
        return uVar3;
      }
      uVar3 = FUN_008b_02c2(local_8,local_6,uStack_4,&local_16,unaff_SS);
      if ((int)uVar3 < 0) {
        return uVar3;
      }
    }
    uVar3 = 2;
  }
  else {
override_jmp_008b_03b5_case_0:
    uVar3 = 0xfd8e;
  }
  return uVar3;
}


// ---- FUN_008b_04c2 @ 008b:04c2

undefined2 FUN_008b_04c2(undefined4 param_1)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  int *piVar3;
  undefined4 uVar4;
  int iVar5;
  int *piVar6;
  undefined2 uVar7;
  uint uVar8;
  int iVar9;
  int iVar10;
  undefined1 *puVar11;
  int *piVar12;
  undefined2 uVar13;
  undefined2 unaff_DS;
  int local_1c;
  uint local_1a;
  int local_c;
  int local_8;
  undefined4 local_6;
  
  local_8 = 0;
  local_c = 0;
  local_1a = 0;
  do {
    if (*(int *)0x8 - 1U < local_1a) break;
    iVar10 = *(int *)(local_1a * 0x16 + 0x2d);
    if (iVar10 != 0) {
      local_8 = local_8 + iVar10;
      local_c = local_c + 1;
    }
    local_1a = local_1a + 1;
  } while (local_1a != 0);
  if (local_c == 0) {
    uVar7 = 0xfd90;
  }
  else {
    local_8 = local_c * 5 + 2 + local_8;
    uVar7 = (undefined2)((ulong)param_1 >> 0x10);
    iVar10 = (int)param_1;
    uVar8 = SYSL_0087(0,local_8,0,iVar10 + 0x26,uVar7);
    if (uVar8 < 0x8000) {
      puVar2 = (undefined1 *)*(undefined4 *)(iVar10 + 0x26);
      puVar11 = (undefined1 *)puVar2;
      for (iVar9 = local_8; iVar9 != 0; iVar9 = iVar9 + -1) {
        puVar1 = puVar11;
        puVar11 = puVar11 + 1;
        *puVar1 = 0;
      }
      piVar3 = (int *)*(undefined4 *)(iVar10 + 0x26);
      uVar13 = (undefined2)((ulong)piVar3 >> 0x10);
      piVar6 = (int *)piVar3;
      local_6 = (int *)CONCAT22(uVar13,(int *)((int)piVar6 + local_c * 3 + 2));
      *piVar3 = local_c;
      local_1c = 0;
      local_1a = 0;
      do {
        if (*(int *)0x8 - 1U < local_1a) break;
        iVar5 = local_1a * 0x16;
        iVar9 = *(int *)(iVar5 + 0x2d);
        if (iVar9 != 0) {
          *(undefined1 *)((int)piVar6 + local_1c + 2) = *(undefined1 *)(iVar5 + 0x2f);
          *(undefined2 *)((int)piVar6 + local_1c * 2 + local_c + 2) = (int *)local_6;
          *local_6 = iVar9;
          puVar2 = (undefined1 *)*(undefined4 *)(iVar5 + 0x29);
          puVar11 = (undefined1 *)puVar2;
          piVar12 = (int *)local_6 + 1;
          for (; iVar9 != 0; iVar9 = iVar9 + -1) {
            piVar3 = piVar12;
            piVar12 = (int *)((int)piVar12 + 1);
            puVar1 = puVar11;
            puVar11 = puVar11 + 1;
            *(undefined1 *)piVar3 = *puVar1;
          }
          local_6 = (int *)CONCAT22(local_6._2_2_,
                                    (int *)((int)((int *)local_6 + 1) +
                                           *(int *)(local_1a * 0x16 + 0x2d)));
          local_1c = local_1c + 1;
        }
        local_1a = local_1a + 1;
      } while (local_1a != 0);
      *(int *)0xe = local_8;
      uVar4 = *(undefined4 *)(iVar10 + 0x26);
      *(undefined2 *)0x10 = (int)uVar4;
      *(undefined2 *)0x12 = (int)((ulong)uVar4 >> 0x10);
      uVar7 = 2;
    }
    else {
      uVar7 = 0xfe87;
    }
  }
  return uVar7;
}


// ---- FUN_008b_0624 @ 008b:0624

undefined2 FUN_008b_0624(undefined4 *param_1)

{
  int iVar1;
  undefined2 uVar2;
  
  iVar1 = SYSL_0090((int)*param_1,(int)((ulong)*param_1 >> 0x10));
  if (iVar1 == 2) {
    *(undefined2 *)param_1 = 0;
    *(undefined2 *)((int)(undefined4 *)param_1 + 2) = 0;
    uVar2 = 2;
  }
  else {
    uVar2 = 0xfeca;
  }
  return uVar2;
}


// ---- FUN_008b_0662 @ 008b:0662

undefined4 __cdecl16near FUN_008b_0662(void)

{
  undefined4 uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  int iVar5;
  undefined2 unaff_DS;
  undefined2 local_4;
  
  if (*(int *)0x14 != 0) {
    *(undefined2 *)0x14 = 0;
    iVar5 = (int)((ulong)*(undefined4 *)0x16 >> 0x10);
    iVar2 = (int)*(undefined4 *)0x16;
    if (iVar5 != 0 || iVar2 != 0) {
      iVar2 = SYSL_0090(iVar2,iVar5);
      uVar4 = 0;
      *(undefined2 *)0x16 = 0;
      *(undefined2 *)0x18 = 0;
      if (iVar2 != 2) {
        uVar3 = 0xfeca;
        goto LAB_008b_06e6;
      }
    }
  }
  uVar1 = *(undefined4 *)0x10;
  *(undefined2 *)0x16 = (int)uVar1;
  *(undefined2 *)0x18 = (int)((ulong)uVar1 >> 0x10);
  *(undefined2 *)0x14 = *(undefined2 *)0xe;
  uVar4 = 0;
  *(undefined2 *)0x10 = 0;
  *(undefined2 *)0x12 = 0;
  *(undefined2 *)0xe = 0;
  local_4 = 0;
  do {
    if (*(int *)0x8 - 1U < local_4) break;
    uVar4 = (undefined2)((ulong)local_4 * 0x16 >> 0x10);
    *(undefined2 *)((int)((ulong)local_4 * 0x16) + 0x2d) = 0;
    local_4 = local_4 + 1;
  } while (local_4 != 0);
  uVar3 = 2;
LAB_008b_06e6:
  return CONCAT22(uVar4,uVar3);
}


// ---- DESOFT_15_JUN_84_06ea @ 008b:06ea

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int __stdcall16far DESOFT_15_JUN_84_06ea(undefined2 param_1,undefined4 param_2,undefined4 param_3)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  undefined2 uVar3;
  int iVar4;
  undefined1 *puVar5;
  undefined1 *puVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  undefined1 *local_c;
  int local_8;
  undefined2 uStack_6;
  
  uVar3 = _UNK_008b_0000;
  uVar2 = *(undefined4 *)((int)param_3 + 2);
  uStack_6 = (undefined2)((ulong)uVar2 >> 0x10);
  local_8 = (int)uVar2;
  iVar4 = FUN_008b_0662();
  if (-1 < iVar4) {
    local_c = (undefined1 *)0x0;
    iVar4 = SYSL_0087(0,0x2c,0,&local_c,unaff_SS);
    if (iVar4 == 2) {
      uVar7 = (undefined2)((ulong)local_c >> 0x10);
      puVar5 = (undefined1 *)local_c;
      puVar6 = puVar5;
      for (iVar4 = 0x2c; iVar4 != 0; iVar4 = iVar4 + -1) {
        puVar1 = puVar6;
        puVar6 = puVar6 + 1;
        *puVar1 = 0;
      }
      *(int *)(puVar5 + 0x1c) = (int)param_2;
      *(int *)(puVar5 + 0x1e) = (int)((ulong)param_2 >> 0x10);
      *(undefined2 *)(puVar5 + 0x20) = param_1;
      iVar4 = FUN_008b_033d(puVar5,uVar7);
      if ((iVar4 == 2) &&
         (iVar4 = FUN_008b_04c2((undefined1 *)local_c,(int)((ulong)local_c >> 0x10)), iVar4 == 2)) {
        GIOL_007e(*(undefined2 *)0xe,(int)*(undefined4 *)0x10,
                  (int)((ulong)*(undefined4 *)0x10 >> 0x10),(int)*(undefined4 *)(local_8 + 0x66),
                  (int)((ulong)*(undefined4 *)(local_8 + 0x66) >> 0x10));
        iVar4 = FUN_008b_0624(&local_c,unaff_SS);
      }
    }
    else {
      iVar4 = -0x179;
    }
  }
  return iVar4;
}


