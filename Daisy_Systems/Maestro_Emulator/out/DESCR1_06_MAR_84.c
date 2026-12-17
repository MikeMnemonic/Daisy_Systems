// ---- DESCR1_06_MAR_84_0002 @ 0085:0002

undefined2 __stdcall16far DESCR1_06_MAR_84_0002(undefined2 *param_1,undefined4 param_2)

{
  uint uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 unaff_SS;
  undefined1 local_c [4];
  undefined4 local_8;
  
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  if (*(char *)(iVar2 + 0x118) == '\0') {
    uVar1 = DEIDSH_17_JAN_84_0430(local_c,unaff_SS,iVar2,uVar5);
    if (0x7fff < uVar1) {
      return 0xfda5;
    }
    uVar7 = local_c._2_2_;
    iVar3 = local_c._0_2_;
    *param_1 = *(undefined2 *)(iVar3 + 8);
    ((undefined2 *)param_1)[1] = *(undefined2 *)(iVar3 + 10);
    uVar1 = SYSL_0090(iVar3,uVar7);
    if (0x7fff < uVar1) {
      DEHK07_31_OCT_83_0002(0xfeca,iVar2,uVar5);
    }
  }
  else {
    local_8 = *(undefined4 *)(iVar2 + 2);
    uVar7 = (undefined2)((ulong)local_8 >> 0x10);
    iVar3 = (int)local_8;
    uVar8 = (undefined2)((ulong)*(undefined4 *)(iVar2 + 10) >> 0x10);
    iVar4 = (int)*(undefined4 *)(iVar2 + 10);
    *(undefined2 *)(iVar4 + 0x10) = 0x12;
    *(undefined1 *)(iVar4 + 0x1a) = *(undefined1 *)(iVar3 + 0x58);
    *(undefined1 *)(iVar4 + 0x1b) = *(undefined1 *)(iVar3 + 0x59);
    *(undefined2 *)(iVar4 + 0x1c) = (undefined2 *)param_1;
    *(undefined2 *)(iVar4 + 0x1e) = uVar6;
    iVar2 = SYSL_0012(iVar4,uVar8,*(undefined2 *)(iVar3 + 0x52));
    if ((iVar2 < 0) || (0x7fff < *(uint *)(iVar4 + 0x18))) {
      return 0xfe69;
    }
  }
  return 2;
}


// ---- DESCR1_06_MAR_84_00e2 @ 0085:00e2

int __stdcall16far DESCR1_06_MAR_84_00e2(uint *param_1,undefined4 param_2)

{
  uint uVar1;
  int iVar2;
  int iVar3;
  uint *puVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  byte local_21;
  uint local_20;
  uint local_1e;
  uint local_14;
  uint local_12;
  int local_10;
  undefined2 uStack_e;
  undefined1 local_c [4];
  undefined4 local_8;
  
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  puVar4 = (uint *)param_1;
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  if (*(char *)(iVar2 + 0x118) == '\0') {
    uVar1 = DEIDSH_17_JAN_84_0430(local_c,unaff_SS,iVar2,uVar5);
    if (0x7fff < uVar1) {
      return -0x25b;
    }
    uVar7 = local_c._2_2_;
    iVar3 = local_c._0_2_;
    *param_1 = *(uint *)(iVar3 + 0x14) & 0x1d;
    puVar4[1] = *(uint *)(iVar3 + 0xc);
    puVar4[2] = *(uint *)(iVar3 + 0xe);
    puVar4[3] = *(uint *)(iVar3 + 8);
    puVar4[4] = *(uint *)(iVar3 + 10);
    uVar1 = SYSL_0090(iVar3,uVar7);
    if (0x7fff < uVar1) {
      DEHK07_31_OCT_83_0002(0xfeca,iVar2,uVar5);
    }
  }
  else {
    uStack_e = (undefined2)((ulong)*(undefined4 *)(iVar2 + 10) >> 0x10);
    local_10 = (int)*(undefined4 *)(iVar2 + 10);
    local_8 = *(undefined4 *)(iVar2 + 2);
    uVar7 = (undefined2)((ulong)local_8 >> 0x10);
    iVar3 = (int)local_8;
    *(undefined2 *)(local_10 + 0x10) = 0x1b;
    *(undefined1 *)(local_10 + 0x1a) = *(undefined1 *)(iVar3 + 0x58);
    *(undefined1 *)(local_10 + 0x1b) = *(undefined1 *)(iVar3 + 0x59);
    *(int *)(local_10 + 0x1c) = (int)&local_21;
    *(undefined2 *)(local_10 + 0x1e) = unaff_SS;
    iVar3 = SYSL_0012(local_10,uStack_e,*(undefined2 *)(iVar3 + 0x52));
    if ((iVar3 < 0) || (0x7fff < *(uint *)(local_10 + 0x18))) {
      return -0x197;
    }
    iVar2 = DESCR1_06_MAR_84_0002(&local_14,unaff_SS,iVar2,uVar5);
    if (iVar2 < 0) {
      return iVar2;
    }
    *param_1 = (uint)(local_21 & 0x1d);
    puVar4[1] = local_20;
    puVar4[2] = local_1e;
    puVar4[3] = local_14;
    puVar4[4] = local_12;
  }
  return 2;
}


// ---- DESCR1_06_MAR_84_022b @ 0085:022b

undefined2 __stdcall16far DESCR1_06_MAR_84_022b(uint *param_1,undefined4 param_2)

{
  int iVar1;
  int iVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  uint *puVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined4 local_10;
  undefined4 local_c;
  
  uVar7 = (undefined2)((ulong)param_2 >> 0x10);
  iVar4 = (int)param_2;
  uVar8 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 2) >> 0x10);
  iVar1 = (int)*(undefined4 *)(iVar4 + 2);
  if ((*param_1 & 8) == 0) {
LAB_0085_02a4:
    if ((*param_1 & 0x10) != 0) {
      local_c = *(undefined4 *)(iVar4 + 10);
      uVar9 = (undefined2)((ulong)local_c >> 0x10);
      iVar2 = (int)local_c;
      *(undefined2 *)(iVar2 + 0x10) = 0x17;
      *(undefined1 *)(iVar2 + 0x1a) = *(undefined1 *)(iVar1 + 0x58);
      *(undefined1 *)(iVar2 + 0x1b) = *(undefined1 *)(iVar1 + 0x59);
      iVar2 = SYSL_0012(iVar2,uVar9,*(undefined2 *)(iVar1 + 0x52));
      goto LAB_0085_02f3;
    }
LAB_0085_0304:
    if ((*param_1 & 1) == 0) goto LAB_0085_0369;
    local_10 = *(undefined4 *)(iVar4 + 10);
    uVar9 = (undefined2)((ulong)local_10 >> 0x10);
    iVar2 = (int)local_10;
    *(undefined2 *)(iVar2 + 0x10) = 7;
    *(undefined1 *)(iVar2 + 0x1a) = *(undefined1 *)(iVar1 + 0x58);
    *(undefined1 *)(iVar2 + 0x1b) = *(undefined1 *)(iVar1 + 0x59);
    *(undefined1 *)(iVar2 + 0x1c) = 5;
    iVar2 = SYSL_0012(iVar2,uVar9,*(undefined2 *)(iVar1 + 0x52));
  }
  else {
    uVar9 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 10) >> 0x10);
    iVar5 = (int)*(undefined4 *)(iVar4 + 10);
    *(undefined2 *)(iVar5 + 0x10) = 6;
    *(undefined1 *)(iVar5 + 0x1a) = *(undefined1 *)(iVar1 + 0x58);
    *(undefined1 *)(iVar5 + 0x1b) = *(undefined1 *)(iVar1 + 0x59);
    iVar2 = SYSL_0012(iVar5,uVar9,*(undefined2 *)(iVar1 + 0x52));
    if (-1 < iVar2) {
      if (0x7fff < *(uint *)(iVar5 + 0x18)) {
        return 0xfdf0;
      }
      goto LAB_0085_02a4;
    }
LAB_0085_02f3:
    if (-1 < iVar2) {
      if (0x7fff < *(uint *)((int)local_c + 0x18)) {
        return 0xfdef;
      }
      goto LAB_0085_0304;
    }
  }
  if (iVar2 < 0) {
    return 0xfe69;
  }
  if (0x7fff < *(uint *)((int)local_10 + 0x18)) {
    return 0xfdee;
  }
LAB_0085_0369:
  uVar9 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 10) >> 0x10);
  iVar2 = (int)*(undefined4 *)(iVar4 + 10);
  *(undefined2 *)(iVar2 + 0x10) = 0x13;
  *(undefined1 *)(iVar2 + 0x1a) = *(undefined1 *)(iVar1 + 0x58);
  *(undefined1 *)(iVar2 + 0x1b) = *(undefined1 *)(iVar1 + 0x59);
  *(undefined1 *)(iVar2 + 0x1c) = 1;
  uVar10 = (undefined2)((ulong)param_1 >> 0x10);
  puVar6 = (uint *)param_1;
  *(uint *)(iVar2 + 0x1d) = puVar6[1];
  *(uint *)(iVar2 + 0x1f) = puVar6[2];
  uVar3 = SYSL_0012(iVar2,uVar9,*(undefined2 *)(iVar1 + 0x52));
  if (0x7fff < uVar3) {
    return 0xfe69;
  }
  if (*(int *)(iVar2 + 0x18) == 2) {
    uVar7 = FUN_0085_063a(puVar6[4],puVar6[3],*(undefined2 *)(iVar1 + 0x59),
                          *(undefined2 *)(iVar1 + 0x58),iVar4,uVar7);
    return uVar7;
  }
  return 0xfded;
}


// ---- DESCR1_06_MAR_84_040b @ 0085:040b

undefined2 __stdcall16far DESCR1_06_MAR_84_040b(char *param_1,undefined4 param_2)

{
  char *pcVar1;
  char cVar2;
  char cVar3;
  uint uVar4;
  int iVar5;
  int iVar6;
  char *pcVar7;
  char *pcVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 unaff_SS;
  undefined1 local_10 [4];
  int local_c;
  undefined2 uStack_a;
  int local_8;
  undefined2 uStack_6;
  
  uVar9 = (undefined2)((ulong)param_2 >> 0x10);
  iVar6 = (int)param_2;
  uStack_a = (undefined2)((ulong)*(undefined4 *)(iVar6 + 2) >> 0x10);
  local_c = (int)*(undefined4 *)(iVar6 + 2);
  uVar10 = (undefined2)((ulong)param_1 >> 0x10);
  pcVar7 = (char *)param_1;
  pcVar8 = pcVar7;
  for (iVar5 = 6; iVar5 != 0; iVar5 = iVar5 + -1) {
    pcVar1 = pcVar8;
    pcVar8 = pcVar8 + 1;
    *pcVar1 = '\0';
  }
  uStack_6 = (undefined2)((ulong)*(undefined4 *)(iVar6 + 10) >> 0x10);
  local_8 = (int)*(undefined4 *)(iVar6 + 10);
  *(undefined2 *)(local_8 + 0x10) = 0x21;
  *(undefined2 *)(local_8 + 0x1c) = pcVar7 + 2;
  *(undefined2 *)(local_8 + 0x1e) = uVar10;
  iVar5 = SYSL_0012(local_8,uStack_6,*(undefined2 *)(local_c + 0x52));
  if ((iVar5 < 0) || (0x7fff < *(uint *)(local_8 + 0x18))) {
    uVar9 = 0xfe69;
  }
  else {
    cVar2 = *(char *)(local_8 + 0x1a);
    *param_1 = cVar2;
    cVar3 = *(char *)(local_8 + 0x1b);
    pcVar7[1] = cVar3;
    if (((cVar2 == *(char *)(local_c + 0x58)) && (cVar3 == *(char *)(local_c + 0x59))) &&
       (*(char *)(iVar6 + 0x118) == '\0')) {
      uVar4 = DEIDSH_17_JAN_84_0430(local_10,unaff_SS,iVar6,uVar9);
      if (0x7fff < uVar4) {
        return 0xfda5;
      }
      uVar11 = local_10._2_2_;
      iVar5 = local_10._0_2_;
      *(undefined2 *)(pcVar7 + 2) = *(undefined2 *)(iVar5 + 8);
      *(undefined2 *)(pcVar7 + 4) = *(undefined2 *)(iVar5 + 10);
      uVar4 = SYSL_0090(iVar5,uVar11);
      if (0x7fff < uVar4) {
        DEHK07_31_OCT_83_0002(0xfeca,iVar6,uVar9);
      }
    }
    uVar9 = 2;
  }
  return uVar9;
}


// ---- DESCR1_06_MAR_84_050b @ 0085:050b

undefined2 __stdcall16far
DESCR1_06_MAR_84_050b(undefined1 *param_1,char *param_2,undefined4 param_3)

{
  char *pcVar1;
  int iVar2;
  char *pcVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  char local_b;
  int local_a;
  int local_8;
  undefined2 local_6;
  
  uVar4 = (undefined2)((ulong)param_3 >> 0x10);
  iVar2 = (int)param_3;
  local_6 = (undefined2)((ulong)*(undefined4 *)(iVar2 + 2) >> 0x10);
  local_8 = (int)*(undefined4 *)(iVar2 + 2);
  pcVar3 = (char *)param_2;
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  if (((*param_2 == *(char *)(local_8 + 0x58)) && (pcVar3[1] == *(char *)(local_8 + 0x59))) ||
     ((local_a = DEMENU_27_MAR_84_0d6e(&local_b,unaff_SS,iVar2,uVar4), -1 < local_a &&
      (local_b != '\0')))) {
    *param_1 = 0xff;
    uVar4 = FUN_0085_063a(*(undefined2 *)(pcVar3 + 4),*(undefined2 *)(pcVar3 + 2),
                          *(undefined2 *)(pcVar3 + 1),*(undefined2 *)param_2,iVar2,uVar4);
    for (iVar2 = 6; iVar2 != 0; iVar2 = iVar2 + -1) {
      pcVar1 = pcVar3;
      pcVar3 = pcVar3 + 1;
      *pcVar1 = '\0';
    }
  }
  else {
    *param_1 = 0;
    for (iVar2 = 6; iVar2 != 0; iVar2 = iVar2 + -1) {
      pcVar1 = pcVar3;
      pcVar3 = pcVar3 + 1;
      *pcVar1 = '\0';
    }
    uVar4 = 2;
  }
  return uVar4;
}


// ---- DESCR1_06_MAR_84_05b1 @ 0085:05b1

undefined2 __stdcall16far
DESCR1_06_MAR_84_05b1(undefined1 *param_1,char *param_2,undefined4 param_3)

{
  char *pcVar1;
  undefined4 uVar2;
  int iVar3;
  char *pcVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  
  uVar5 = (undefined2)((ulong)param_3 >> 0x10);
  uVar2 = *(undefined4 *)((int)param_3 + 2);
  uVar6 = (undefined2)((ulong)uVar2 >> 0x10);
  iVar3 = (int)uVar2;
  pcVar4 = (char *)param_2;
  uVar7 = (undefined2)((ulong)param_2 >> 0x10);
  if ((*param_2 == *(char *)(iVar3 + 0x58)) && (pcVar4[1] == *(char *)(iVar3 + 0x59))) {
    *param_1 = 0xff;
    uVar5 = FUN_0085_063a(*(undefined2 *)(pcVar4 + 4),*(undefined2 *)(pcVar4 + 2),
                          *(undefined2 *)(pcVar4 + 1),*(undefined2 *)param_2,(int)param_3,uVar5);
    for (iVar3 = 6; iVar3 != 0; iVar3 = iVar3 + -1) {
      pcVar1 = pcVar4;
      pcVar4 = pcVar4 + 1;
      *pcVar1 = '\0';
    }
  }
  else {
    *param_1 = 0;
    for (iVar3 = 6; iVar3 != 0; iVar3 = iVar3 + -1) {
      pcVar1 = pcVar4;
      pcVar4 = pcVar4 + 1;
      *pcVar1 = '\0';
    }
    uVar5 = 2;
  }
  return uVar5;
}


// ---- FUN_0085_063a @ 0085:063a

undefined2 FUN_0085_063a(int param_1,int param_2,char param_3,char param_4,undefined4 param_5)

{
  uint uVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  undefined1 local_e [4];
  int local_a;
  undefined2 uStack_8;
  int local_6;
  undefined2 uStack_4;
  
  uVar4 = (undefined2)((ulong)param_5 >> 0x10);
  iVar2 = (int)param_5;
  uStack_8 = (undefined2)((ulong)*(undefined4 *)(iVar2 + 2) >> 0x10);
  local_a = (int)*(undefined4 *)(iVar2 + 2);
  uStack_4 = (undefined2)((ulong)*(undefined4 *)(iVar2 + 10) >> 0x10);
  local_6 = (int)*(undefined4 *)(iVar2 + 10);
  *(undefined2 *)(local_6 + 0x10) = 0x24;
  *(char *)(local_6 + 0x1a) = param_4;
  *(char *)(local_6 + 0x1b) = param_3;
  *(undefined1 *)(local_6 + 0x1c) = 1;
  if (((*(char *)(local_a + 0x58) == param_4) && (*(char *)(local_a + 0x59) == param_3)) &&
     (*(char *)(iVar2 + 0x118) == '\0')) {
    uVar1 = DEIDSH_17_JAN_84_0430(local_e,unaff_SS,iVar2,uVar4);
    if (0x7fff < uVar1) {
      return 0xfda5;
    }
    uVar5 = local_e._2_2_;
    iVar3 = local_e._0_2_;
    uVar1 = *(uint *)(iVar3 + 0x27);
    *(uint *)(local_6 + 0x1d) = (uint)(param_2 - *(int *)(iVar3 + 0x10)) / uVar1;
    *(uint *)(local_6 + 0x1f) = (uint)(param_1 - *(int *)(iVar3 + 0x12)) / uVar1;
    uVar1 = SYSL_0090(iVar3,uVar5);
    if (0x7fff < uVar1) {
      DEHK07_31_OCT_83_0002(0xfeca,iVar2,uVar4);
    }
  }
  else {
    *(int *)(local_6 + 0x1d) = param_2;
    *(int *)(local_6 + 0x1f) = param_1;
  }
  uVar1 = SYSL_0012(local_6,uStack_4,*(undefined2 *)(local_a + 0x52));
  if (uVar1 < 0x8000) {
    if (*(uint *)(local_6 + 0x18) < 0x8000) {
      uVar4 = 2;
    }
    else {
      uVar4 = 0xfdec;
    }
  }
  else {
    uVar4 = 0xfeb7;
  }
  return uVar4;
}


// ---- DESCR1_06_MAR_84_0739 @ 0085:0739

uint __stdcall16far DESCR1_06_MAR_84_0739(undefined4 param_1,undefined4 param_2)

{
  int *piVar1;
  int iVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  int *piVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 unaff_SS;
  bool bVar10;
  bool bVar11;
  bool bVar12;
  undefined1 local_48;
  int local_47;
  int local_45;
  undefined1 local_35;
  int local_34;
  int local_32;
  int local_30;
  int local_2e;
  uint local_2c;
  int *local_28;
  int local_24;
  int local_22;
  undefined2 local_20;
  undefined2 local_1e;
  int local_1c;
  undefined2 local_1a;
  int local_18;
  undefined2 local_16;
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_c;
  int local_8;
  undefined2 uStack_6;
  
  uVar7 = (undefined2)((ulong)param_2 >> 0x10);
  iVar4 = (int)param_2;
  uStack_6 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 2) >> 0x10);
  local_8 = (int)*(undefined4 *)(iVar4 + 2);
  if (*(char *)(iVar4 + 0x118) == '\0') {
    iVar2 = DEIDSH_17_JAN_84_0430(&local_28,unaff_SS,iVar4,uVar7);
    if (iVar2 < 0) {
      return 0xfda5;
    }
LAB_0085_086e:
    uVar8 = (undefined2)((ulong)param_1 >> 0x10);
    iVar2 = (int)param_1;
    uVar9 = (undefined2)((ulong)local_28 >> 0x10);
    piVar6 = (int *)local_28;
    if ((*(uint *)(iVar2 + 6) < (uint)piVar6[6]) ||
       ((piVar6[6] + piVar6[0xc]) - 1U < *(uint *)(iVar2 + 6))) {
LAB_0085_08aa:
      bVar10 = true;
    }
    else {
      if ((*(uint *)(iVar2 + 8) < (uint)piVar6[7]) ||
         ((piVar6[7] + piVar6[0xb]) - 1U < *(uint *)(iVar2 + 8))) goto LAB_0085_08aa;
      bVar10 = false;
    }
    if (bVar10) {
      local_16 = 0;
      local_18 = piVar6[1] - piVar6[0xc];
      local_1a = 0;
      local_1c = *local_28 - piVar6[0xb];
      local_22 = *(int *)(iVar2 + 6) - ((uint)piVar6[0xc] / 2) * *(int *)((int)piVar6 + 0x27);
      local_24 = *(int *)(iVar2 + 8) - ((uint)piVar6[0xb] / 2) * *(int *)((int)piVar6 + 0x27);
      if (local_22 < 0) {
        local_1e = 0;
      }
      else {
        uVar9 = UTARI2_0259(0,local_22);
        local_1e = UTARI2_0240(local_18,uVar9);
      }
      if (local_24 < 0) {
        local_20 = 0;
      }
      else {
        uVar9 = UTARI2_0259(local_1a,local_24);
        local_20 = UTARI2_0240(local_1c,uVar9);
      }
      local_c = *(undefined4 *)(iVar4 + 10);
      uVar9 = (undefined2)((ulong)local_c >> 0x10);
      iVar5 = (int)local_c;
      *(undefined2 *)(iVar5 + 0x10) = 0x13;
      *(undefined1 *)(iVar5 + 0x1a) = *(undefined1 *)(local_8 + 0x58);
      *(undefined1 *)(iVar5 + 0x1b) = *(undefined1 *)(local_8 + 0x59);
      *(undefined1 *)(iVar5 + 0x1c) = 1;
      *(undefined2 *)(iVar5 + 0x1d) = local_1e;
      *(undefined2 *)(iVar5 + 0x1f) = local_20;
      local_2c = SYSL_0012(iVar5,uVar9,*(undefined2 *)(local_8 + 0x52));
      if (0x7fff < local_2c) goto LAB_0085_09ac;
      if (*(int *)((int)local_c + 0x18) != 2) {
        SYSL_0090((int *)local_28,(int)((ulong)local_28 >> 0x10));
        return 0xfded;
      }
    }
    local_2c = FUN_0085_063a(*(undefined2 *)(iVar2 + 8),*(undefined2 *)(iVar2 + 6),
                             *(undefined2 *)(local_8 + 0x59),*(undefined2 *)(local_8 + 0x58),iVar4,
                             uVar7);
    uVar3 = SYSL_0090((int *)local_28,(int)((ulong)local_28 >> 0x10));
    if (0x7fff < uVar3) {
      DEHK07_31_OCT_83_0002(0xfeca,iVar4,uVar7);
    }
  }
  else {
    uVar3 = SYSL_0087(0,0x29,0,&local_28,unaff_SS);
    if (0x7fff < uVar3) {
      return 0xfe87;
    }
    piVar6 = (int *)local_28;
    for (iVar2 = 0x29; iVar2 != 0; iVar2 = iVar2 + -1) {
      piVar1 = piVar6;
      piVar6 = (int *)((int)piVar6 + 1);
      *(undefined1 *)piVar1 = 0;
    }
    local_10 = *(undefined4 *)(iVar4 + 10);
    uVar8 = (undefined2)((ulong)local_10 >> 0x10);
    iVar2 = (int)local_10;
    *(undefined2 *)(iVar2 + 0x10) = 0x1b;
    *(undefined1 *)(iVar2 + 0x1a) = *(undefined1 *)(local_8 + 0x58);
    *(undefined1 *)(iVar2 + 0x1b) = *(undefined1 *)(local_8 + 0x59);
    *(int *)(iVar2 + 0x1c) = (int)&local_35;
    *(undefined2 *)(iVar2 + 0x1e) = unaff_SS;
    iVar2 = SYSL_0012(iVar2,uVar8,*(undefined2 *)(local_8 + 0x52));
    bVar12 = SBORROW2(iVar2,-1);
    bVar11 = iVar2 + 1 < 0;
    bVar10 = iVar2 == -1;
    if (-1 < iVar2) {
      iVar2 = *(int *)((int)local_10 + 0x18);
      bVar12 = SBORROW2(iVar2,-1);
      bVar11 = iVar2 + 1 < 0;
      bVar10 = iVar2 == -1;
      if (-1 < iVar2) {
        local_14 = *(undefined4 *)(iVar4 + 10);
        uVar8 = (undefined2)((ulong)local_14 >> 0x10);
        iVar2 = (int)local_14;
        *(undefined2 *)(iVar2 + 0x10) = 0x11;
        *(int *)(iVar2 + 0x1c) = (int)&local_48;
        *(undefined2 *)(iVar2 + 0x1e) = unaff_SS;
        iVar2 = SYSL_0012(iVar2,uVar8,*(undefined2 *)(local_8 + 0x52));
        bVar12 = SBORROW2(iVar2,-1);
        bVar11 = iVar2 + 1 < 0;
        bVar10 = iVar2 == -1;
        if (-1 < iVar2) {
          iVar2 = *(int *)((int)local_14 + 0x18);
          bVar12 = SBORROW2(iVar2,-1);
          bVar11 = iVar2 + 1 < 0;
          bVar10 = iVar2 == -1;
        }
      }
    }
    if (!bVar10 && bVar12 == bVar11) {
      uVar8 = (undefined2)((ulong)local_28 >> 0x10);
      piVar6 = (int *)local_28;
      piVar6[6] = local_34;
      piVar6[7] = local_32;
      piVar6[0xc] = local_2e;
      piVar6[0xb] = local_30;
      piVar6[1] = local_47;
      *local_28 = local_45;
      *(undefined2 *)((int)piVar6 + 0x27) = 1;
      goto LAB_0085_086e;
    }
LAB_0085_09ac:
    SYSL_0090((int *)local_28,(int)((ulong)local_28 >> 0x10));
    local_2c = 0xfe69;
  }
  return local_2c;
}


// ---- DESCR1_06_MAR_84_0a22 @ 0085:0a22

undefined2 __stdcall16far
DESCR1_06_MAR_84_0a22(undefined2 param_1,undefined2 param_2,undefined4 param_3)

{
  undefined4 uVar1;
  int iVar2;
  uint uVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  
  uVar5 = (undefined2)((ulong)param_3 >> 0x10);
  uVar1 = *(undefined4 *)((int)param_3 + 2);
  uVar6 = (undefined2)((ulong)uVar1 >> 0x10);
  iVar2 = (int)uVar1;
  uVar1 = *(undefined4 *)((int)param_3 + 10);
  uVar5 = (undefined2)((ulong)uVar1 >> 0x10);
  iVar4 = (int)uVar1;
  *(undefined2 *)(iVar4 + 0x10) = 0x13;
  *(undefined1 *)(iVar4 + 0x1a) = *(undefined1 *)(iVar2 + 0x58);
  *(undefined1 *)(iVar4 + 0x1b) = *(undefined1 *)(iVar2 + 0x59);
  *(undefined1 *)(iVar4 + 0x1c) = 1;
  *(undefined2 *)(iVar4 + 0x1d) = param_2;
  *(undefined2 *)(iVar4 + 0x1f) = param_1;
  uVar3 = SYSL_0012(iVar4,uVar5,*(undefined2 *)(iVar2 + 0x52));
  if (uVar3 < 0x8000) {
    if (*(uint *)(iVar4 + 0x18) < 0x8000) {
      uVar5 = 2;
    }
    else {
      uVar5 = 0xfe68;
    }
  }
  else {
    uVar5 = 0xfe69;
  }
  return uVar5;
}


// ---- DESCR1_06_MAR_84_0ab0 @ 0085:0ab0

void __stdcall16far DESCR1_06_MAR_84_0ab0(undefined2 param_1,undefined2 param_2,undefined4 param_3)

{
  undefined4 uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  
  uVar3 = (undefined2)((ulong)param_3 >> 0x10);
  uVar1 = *(undefined4 *)((int)param_3 + 2);
  uVar4 = (undefined2)((ulong)uVar1 >> 0x10);
  iVar2 = (int)uVar1;
  FUN_0085_063a(param_1,param_2,*(undefined2 *)(iVar2 + 0x59),*(undefined2 *)(iVar2 + 0x58),
                (int)param_3,uVar3);
  return;
}


