// ---- FUN_00c3_0002 @ 00c3:0002

undefined2 FUN_00c3_0002(char param_1,uint param_2,undefined4 param_3)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  uint uVar4;
  int iVar5;
  uint uVar6;
  int iVar7;
  undefined1 *puVar8;
  undefined1 *puVar9;
  undefined2 uVar10;
  int iVar11;
  undefined2 unaff_SS;
  int local_20;
  uint local_1e;
  undefined1 *local_e;
  undefined1 *local_a;
  undefined1 *local_6;
  
  if (0x3fff < param_2) {
    return 0xfefe;
  }
  uVar10 = (undefined2)((ulong)param_3 >> 0x10);
  iVar7 = (int)param_3;
  uVar4 = UTARI2_0240(param_2,*(undefined2 *)(iVar7 + 0x10));
  iVar5 = param_2 - uVar4;
  if (param_2 == 0) {
    local_6 = (undefined1 *)0x0;
    local_a = (undefined1 *)0x0;
    local_e = (undefined1 *)0x0;
  }
  else {
    iVar11 = SYSL_0087(0,param_2,0,&local_6,unaff_SS);
    if (((iVar11 < 0) || (iVar11 = SYSL_0087(0,param_2,0,&local_a,unaff_SS), iVar11 < 0)) ||
       (uVar6 = SYSL_0087(0,param_2 << 1,0,&local_e,unaff_SS), 0x7fff < uVar6)) {
      return 0xfef7;
    }
    puVar8 = (undefined1 *)local_6 + uVar4;
    for (iVar11 = iVar5; iVar11 != 0; iVar11 = iVar11 + -1) {
      puVar3 = puVar8;
      puVar8 = puVar8 + 1;
      *puVar3 = 0xff;
    }
    puVar8 = (undefined1 *)local_a + uVar4;
    for (iVar11 = iVar5; iVar11 != 0; iVar11 = iVar11 + -1) {
      puVar3 = puVar8;
      puVar8 = puVar8 + 1;
      *puVar3 = 0;
    }
    puVar8 = (undefined1 *)local_e + uVar4 * 2;
    for (iVar5 = iVar5 * 2; iVar5 != 0; iVar5 = iVar5 + -1) {
      puVar3 = puVar8;
      puVar8 = puVar8 + 1;
      *puVar3 = 0;
    }
  }
  if (param_2 == 0) {
    local_20 = 0;
  }
  else {
    local_20 = *(int *)(iVar7 + 0x14);
    if (param_2 < *(uint *)(iVar7 + 0x10)) {
      local_1e = uVar4;
      do {
        if (*(uint *)(iVar7 + 0x10) < local_1e) break;
        if (*(char *)((int)*(undefined4 *)(iVar7 + 4) + local_1e) == param_1) {
          local_20 = local_20 + -1;
        }
        local_1e = local_1e + 1;
      } while (local_1e != 0);
    }
  }
  if ((*(int *)(iVar7 + 0x10) != 0) && (param_2 != 0)) {
    puVar3 = (undefined1 *)*(undefined4 *)(iVar7 + 4);
    puVar8 = (undefined1 *)puVar3;
    puVar9 = (undefined1 *)local_6;
    for (uVar6 = uVar4; uVar6 != 0; uVar6 = uVar6 - 1) {
      puVar2 = puVar9;
      puVar9 = puVar9 + 1;
      puVar1 = puVar8;
      puVar8 = puVar8 + 1;
      *puVar2 = *puVar1;
    }
    puVar3 = (undefined1 *)*(undefined4 *)(iVar7 + 8);
    puVar8 = (undefined1 *)puVar3;
    puVar9 = (undefined1 *)local_a;
    for (uVar6 = uVar4; uVar6 != 0; uVar6 = uVar6 - 1) {
      puVar2 = puVar9;
      puVar9 = puVar9 + 1;
      puVar1 = puVar8;
      puVar8 = puVar8 + 1;
      *puVar2 = *puVar1;
    }
    puVar3 = (undefined1 *)*(undefined4 *)(iVar7 + 0xc);
    puVar8 = (undefined1 *)puVar3;
    puVar9 = (undefined1 *)local_e;
    for (iVar5 = uVar4 << 1; iVar5 != 0; iVar5 = iVar5 + -1) {
      puVar2 = puVar9;
      puVar9 = puVar9 + 1;
      puVar1 = puVar8;
      puVar8 = puVar8 + 1;
      *puVar2 = *puVar1;
    }
  }
  iVar11 = (int)((ulong)*(undefined4 *)(iVar7 + 4) >> 0x10);
  iVar5 = (int)*(undefined4 *)(iVar7 + 4);
  if (iVar11 == 0 && iVar5 == 0) {
LAB_00c3_01a9:
    iVar11 = (int)((ulong)*(undefined4 *)(iVar7 + 8) >> 0x10);
    iVar5 = (int)*(undefined4 *)(iVar7 + 8);
    if (iVar11 != 0 || iVar5 != 0) {
      iVar5 = SYSL_0090(iVar5,iVar11);
      if (iVar5 < 0) goto LAB_00c3_01eb;
      *(undefined2 *)(iVar7 + 8) = 0;
      *(undefined2 *)(iVar7 + 10) = 0;
    }
    iVar11 = (int)((ulong)*(undefined4 *)(iVar7 + 0xc) >> 0x10);
    iVar5 = (int)*(undefined4 *)(iVar7 + 0xc);
    if (iVar11 != 0 || iVar5 != 0) {
      uVar6 = SYSL_0090(iVar5,iVar11);
      if (0x7fff < uVar6) goto LAB_00c3_01eb;
      *(undefined2 *)(iVar7 + 0xc) = 0;
      *(undefined2 *)(iVar7 + 0xe) = 0;
    }
    *(uint *)(iVar7 + 0x10) = uVar4;
    *(uint *)(iVar7 + 0x12) = param_2;
    *(undefined2 *)(iVar7 + 4) = (undefined1 *)local_6;
    *(undefined2 *)(iVar7 + 6) = (int)((ulong)local_6 >> 0x10);
    *(undefined2 *)(iVar7 + 8) = (undefined1 *)local_a;
    *(undefined2 *)(iVar7 + 10) = (int)((ulong)local_a >> 0x10);
    *(undefined2 *)(iVar7 + 0xc) = (undefined1 *)local_e;
    *(undefined2 *)(iVar7 + 0xe) = (int)((ulong)local_e >> 0x10);
    *(int *)(iVar7 + 0x14) = local_20;
    uVar10 = 2;
  }
  else {
    iVar5 = SYSL_0090(iVar5,iVar11);
    if (-1 < iVar5) {
      *(undefined2 *)(iVar7 + 4) = 0;
      *(undefined2 *)(iVar7 + 6) = 0;
      goto LAB_00c3_01a9;
    }
LAB_00c3_01eb:
    uVar10 = 0xfef6;
  }
  return uVar10;
}


// ---- DSHTAB_28_MAR_84_0252 @ 00c3:0252

void __stdcall16far DSHTAB_28_MAR_84_0252(undefined2 param_1,undefined2 param_2,undefined4 param_3)

{
  FUN_00c3_0002(param_1,param_2,(int)param_3 + 0x4f,(int)((ulong)param_3 >> 0x10));
  return;
}


// ---- DSHTAB_28_MAR_84_0277 @ 00c3:0277

undefined2 __stdcall16far DSHTAB_28_MAR_84_0277(undefined2 param_1,int param_2,undefined4 param_3)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  int iVar4;
  uint uVar5;
  int iVar6;
  int iVar7;
  undefined1 *puVar8;
  undefined1 *puVar9;
  undefined2 uVar10;
  undefined2 unaff_SS;
  undefined1 *local_8;
  
  uVar10 = (undefined2)((ulong)param_3 >> 0x10);
  iVar7 = (int)param_3;
  iVar4 = UTARI2_0240(param_2,*(undefined2 *)(iVar7 + 0x75));
  if (param_2 == 0) {
    local_8 = (undefined1 *)0x0;
  }
  else {
    uVar5 = SYSL_0087(0,param_2 << 2,0,&local_8,unaff_SS);
    if (0x7fff < uVar5) {
      return 0xfef7;
    }
    puVar8 = (undefined1 *)local_8 + iVar4 * 4;
    for (iVar6 = (param_2 - iVar4) * 4; iVar6 != 0; iVar6 = iVar6 + -1) {
      puVar2 = puVar8;
      puVar8 = puVar8 + 1;
      *puVar2 = 0;
    }
  }
  if ((*(int *)(iVar7 + 0x75) != 0) && (param_2 != 0)) {
    puVar2 = (undefined1 *)*(undefined4 *)(iVar7 + 0x65);
    puVar8 = (undefined1 *)puVar2;
    puVar9 = (undefined1 *)local_8;
    for (iVar4 = iVar4 << 2; iVar4 != 0; iVar4 = iVar4 + -1) {
      puVar3 = puVar9;
      puVar9 = puVar9 + 1;
      puVar1 = puVar8;
      puVar8 = puVar8 + 1;
      *puVar3 = *puVar1;
    }
  }
  iVar6 = (int)((ulong)*(undefined4 *)(iVar7 + 0x65) >> 0x10);
  iVar4 = (int)*(undefined4 *)(iVar7 + 0x65);
  if ((iVar6 == 0 && iVar4 == 0) || (uVar5 = SYSL_0090(iVar4,iVar6), uVar5 < 0x8000)) {
    *(undefined2 *)(iVar7 + 0x65) = (undefined1 *)local_8;
    *(undefined2 *)(iVar7 + 0x67) = (int)((ulong)local_8 >> 0x10);
    uVar10 = FUN_00c3_0002(param_1,param_2,iVar7 + 0x65,uVar10);
  }
  else {
    uVar10 = 0xfef6;
  }
  return uVar10;
}


// ---- DSHTAB_28_MAR_84_0358 @ 00c3:0358

uint __stdcall16far
DSHTAB_28_MAR_84_0358(undefined2 param_1,undefined4 param_2,uint param_3,undefined4 param_4)

{
  undefined1 *puVar1;
  int iVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  undefined1 *puVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  uint local_c;
  int local_6;
  
  uVar8 = (undefined2)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  uVar9 = (undefined2)((ulong)param_4 >> 0x10);
  iVar5 = (int)param_4;
  *(int *)(iVar5 + 0x4f) = iVar2;
  *(undefined2 *)(iVar5 + 0x51) = uVar8;
  uVar3 = FUN_00c3_0002(param_1,param_3,iVar5 + 0x4f,uVar9);
  if (uVar3 < 0x8000) {
    local_c = *(uint *)(iVar5 + 0x5f);
    *(uint *)(iVar5 + 0x5f) = param_3;
    if (local_c < param_3) {
      local_6 = param_3 - local_c;
      DSHUTL_08_MAR_84_0435
                ((int)*(undefined4 *)(iVar5 + 0x5b) + local_c * 2,
                 (int)((ulong)*(undefined4 *)(iVar5 + 0x5b) >> 0x10),local_6,iVar2 + local_c * 4,
                 uVar8,iVar5,uVar9);
      uVar10 = (undefined2)((ulong)*(undefined4 *)(iVar5 + 0x53) >> 0x10);
      iVar6 = (int)*(undefined4 *)(iVar5 + 0x53);
      puVar7 = (undefined1 *)(iVar6 + local_c);
      for (iVar4 = local_6; iVar4 != 0; iVar4 = iVar4 + -1) {
        puVar1 = puVar7;
        puVar7 = puVar7 + 1;
        *puVar1 = (undefined1)param_1;
      }
      do {
        if (param_3 - 1 < local_c) break;
        if (*(int *)(iVar2 + local_c * 4 + 2) == 0 && *(int *)(iVar2 + local_c * 4) == 0) {
          *(undefined1 *)(iVar6 + local_c) = 0xff;
          local_6 = local_6 + -1;
        }
        local_c = local_c + 1;
      } while (local_c != 0);
      *(int *)(iVar5 + 99) = *(int *)(iVar5 + 99) + local_6;
    }
    uVar3 = 2;
  }
  return uVar3;
}


// ---- FUN_00c3_044b @ 00c3:044b

uint FUN_00c3_044b(char param_1,undefined4 param_2,uint param_3,int param_4,int param_5,
                  undefined4 param_6)

{
  int *piVar1;
  int iVar2;
  uint uVar3;
  int *piVar4;
  undefined2 uVar5;
  bool bVar6;
  int local_10;
  int local_c;
  int local_a;
  int local_6;
  int local_4;
  
  bVar6 = true;
  local_10 = 0;
  if (param_3 == 0) goto LAB_00c3_0481;
  if (param_3 < 0x4000) {
    local_10 = param_3 << 1;
    local_4 = param_5;
    local_6 = param_4;
    local_c = 0;
    local_a = local_10;
    while( true ) {
      bVar6 = local_10 == 0;
LAB_00c3_0481:
      if (bVar6) break;
      bVar6 = local_c * 2 == 0;
      uVar5 = (undefined2)((ulong)param_6 >> 0x10);
      piVar4 = (int *)((int)param_6 + local_c * 2);
      do {
        iVar2 = local_10;
        local_10 = iVar2;
        if (iVar2 == 0) goto LAB_00c3_049d;
        do {
          if (local_10 == 0) break;
          local_10 = local_10 + -1;
          piVar1 = piVar4;
          piVar4 = piVar4 + 1;
          bVar6 = local_6 == *piVar1;
        } while (!bVar6);
      } while (!bVar6);
      iVar2 = iVar2 - local_10;
LAB_00c3_049d:
      uVar3 = iVar2 - 1;
      if (uVar3 == 0xffff) {
        return 0xffff;
      }
      if ((uVar3 & 1) == 0) {
        uVar3 = uVar3 + local_c;
        if ((*(int *)((int)param_6 + uVar3 * 2 + 2) == local_4) &&
           (*(char *)((int)param_2 + uVar3 / 2) == param_1)) {
          return uVar3 / 2;
        }
        local_c = uVar3 + 2;
      }
      else {
        local_c = local_c + uVar3 + 1;
      }
      local_10 = local_a - local_c;
    }
  }
  return 0xffff;
}


// ---- FUN_00c3_0503 @ 00c3:0503

uint FUN_00c3_0503(undefined2 param_1,uint *param_2,undefined4 param_3,undefined4 *param_4)

{
  int iVar1;
  uint uVar2;
  uint uVar3;
  int iVar4;
  undefined4 *puVar5;
  int iVar6;
  undefined2 uVar7;
  uint uVar8;
  undefined2 uVar9;
  bool bVar10;
  bool bVar11;
  
  iVar6 = (int)((ulong)*param_4 >> 0x10);
  iVar1 = (int)*param_4;
  uVar7 = (undefined2)((ulong)param_4 >> 0x10);
  puVar5 = (undefined4 *)param_4;
  uVar8 = (uint)((ulong)puVar5[1] >> 0x10);
  uVar2 = (uint)puVar5[1];
  bVar10 = *(int *)(puVar5 + 4) == 0;
  uVar3 = uVar2;
  if (!bVar10) {
    bVar10 = iVar6 == 0 && iVar1 == 0;
    uVar3 = 0;
    if (iVar6 != 0 || iVar1 != 0) {
      uVar3 = uVar8 | uVar2;
      bVar10 = uVar3 == 0;
    }
  }
  bVar11 = true;
  if (!bVar10) {
    if (*(uint *)(puVar5 + 4) <= *param_2) {
      *param_2 = 0;
    }
    uVar9 = (undefined2)((ulong)param_3 >> 0x10);
    iVar4 = FUN_00c3_044b(param_1,uVar2 + *param_2,uVar8,*(int *)(puVar5 + 4) - *param_2,
                          (int)param_3,uVar9,iVar1 + *param_2 * 4,iVar6);
    if (iVar4 != -1) {
      uVar3 = iVar4 + *param_2;
      goto LAB_00c3_05c0;
    }
    uVar3 = FUN_00c3_044b(param_1,uVar2 + *param_2,uVar8,*param_2,(int)param_3,uVar9,iVar1,iVar6);
    bVar11 = uVar3 == 0xffff;
  }
  if (bVar11) {
    return 0xffff;
  }
LAB_00c3_05c0:
  *param_2 = uVar3;
  return uVar3;
}


// ---- FUN_00c3_05ce @ 00c3:05ce

uint FUN_00c3_05ce(undefined2 param_1,int *param_2,char *param_3,undefined4 param_4)

{
  char *pcVar1;
  int iVar2;
  int iVar3;
  undefined1 uVar4;
  uint uVar5;
  uint uVar6;
  int iVar7;
  char *pcVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  bool bVar11;
  
  if (param_3._2_2_ != 0 || (char *)param_3 != (char *)0x0) {
    uVar9 = (undefined2)((ulong)param_4 >> 0x10);
    iVar7 = (int)param_4;
    uVar5 = *(uint *)(iVar7 + 0x75);
    if ((*(uint *)(iVar7 + 0x79) < uVar5) && (uVar5 != 0)) {
      pcVar8 = (char *)(char *)*(undefined4 *)(iVar7 + 0x69);
      bVar11 = false;
      do {
        uVar6 = uVar5;
        uVar5 = uVar6;
        if (uVar6 == 0) goto LAB_00c3_0603;
        do {
          if (uVar5 == 0) break;
          uVar5 = uVar5 - 1;
          pcVar1 = pcVar8;
          pcVar8 = pcVar8 + 1;
          bVar11 = *pcVar1 == -1;
        } while (!bVar11);
      } while (!bVar11);
      uVar6 = uVar6 - uVar5;
LAB_00c3_0603:
      *param_2 = uVar6 - 1;
    }
    else {
      *param_2 = -1;
    }
    if (*param_2 == -1) {
      if ((*(int *)(iVar7 + 0x75) == *(int *)(iVar7 + 0x77)) &&
         (uVar5 = DSHTAB_28_MAR_84_0277(param_1,*(int *)(iVar7 + 0x75) + 5,iVar7,uVar9),
         0x7fff < uVar5)) {
        return uVar5;
      }
      *param_2 = *(int *)(iVar7 + 0x75);
      *(int *)(iVar7 + 0x75) = *(int *)(iVar7 + 0x75) + 1;
    }
    uVar10 = (undefined2)((ulong)*(undefined4 *)(iVar7 + 0x65) >> 0x10);
    iVar3 = (int)*(undefined4 *)(iVar7 + 0x65);
    iVar2 = *param_2;
    *(undefined2 *)(iVar3 + iVar2 * 4) = (char *)param_3;
    *(int *)(iVar3 + iVar2 * 4 + 2) = param_3._2_2_;
    *(int *)(iVar7 + 0x79) = *(int *)(iVar7 + 0x79) + 1;
    *(undefined1 *)((int)*(undefined4 *)(iVar7 + 0x69) + iVar2) = (undefined1)param_1;
    uVar10 = (undefined2)((ulong)*(undefined4 *)(iVar7 + 0x71) >> 0x10);
    iVar3 = (int)*(undefined4 *)(iVar7 + 0x71);
    if (*param_3 == '\x04') {
      DSHUTL_08_MAR_84_0365
                (iVar3 + iVar2 * 2,uVar10,(uint)(byte)((ulong)param_3 >> 8) << 8,
                 *(undefined2 *)((char *)param_3 + 0xc),*(undefined2 *)((char *)param_3 + 0xe),
                 *(undefined2 *)((char *)param_3 + 10),*(undefined2 *)((char *)param_3 + 8),iVar7,
                 uVar9);
    }
    else {
      if (*param_3 == '\x01') {
        iVar7 = *param_2;
        uVar4 = 0xff;
      }
      else {
        iVar7 = *param_2;
        uVar4 = 0;
      }
      *(undefined1 *)(iVar3 + iVar7 * 2) = uVar4;
      *(undefined1 *)(iVar3 + iVar7 * 2 + 1) = uVar4;
    }
  }
  return 2;
}


// ---- DSHTAB_28_MAR_84_0710 @ 00c3:0710

uint __stdcall16far
DSHTAB_28_MAR_84_0710
          (undefined2 param_1,undefined2 *param_2,undefined4 param_3,uint param_4,undefined4 param_5
          )

{
  undefined4 uVar1;
  undefined2 *puVar2;
  int iVar3;
  uint uVar4;
  int iVar5;
  undefined2 *puVar6;
  int iVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 unaff_SS;
  undefined2 local_14;
  undefined2 *local_12;
  uint local_e;
  undefined2 local_a;
  int local_8;
  undefined2 uStack_6;
  
  iVar7 = (int)((ulong)param_2 >> 0x10);
  puVar2 = (undefined2 *)param_2;
  uVar4 = param_4;
  puVar6 = puVar2;
  if (iVar7 == 0 && puVar2 == (undefined2 *)0x0) {
    _local_12 = (undefined2 *)CONCAT22(unaff_SS,&local_14);
  }
  else {
    for (; uVar4 != 0; uVar4 = uVar4 - 1) {
      *puVar6 = 0xffff;
      puVar6 = puVar6 + 1;
    }
  }
  uVar8 = (undefined2)((ulong)param_5 >> 0x10);
  local_8 = (int)param_5 + 0x65;
  local_a = 0;
  local_e = 0;
  uStack_6 = uVar8;
  do {
    if (param_4 <= local_e) {
      return 2;
    }
    uVar9 = (undefined2)((ulong)param_3 >> 0x10);
    iVar5 = (int)param_3;
    uVar1 = *(undefined4 *)(iVar5 + local_e * 4);
    if ((int)((ulong)uVar1 >> 0x10) != 0 || (int)uVar1 != 0) {
      uVar1 = *(undefined4 *)(iVar5 + local_e * 4);
      iVar3 = FUN_00c3_0503(param_1,&local_a,unaff_SS,(int)uVar1,(int)((ulong)uVar1 >> 0x10),local_8
                            ,uStack_6);
      if (iVar3 == -1) {
        if (iVar7 != 0 || puVar2 != (undefined2 *)0x0) {
          _local_12 = (undefined2 *)CONCAT22(iVar7,puVar2 + local_e);
        }
        uVar1 = *(undefined4 *)(iVar5 + local_e * 4);
        uVar4 = FUN_00c3_05ce(param_1,(undefined2 *)_local_12,(int)((ulong)_local_12 >> 0x10),
                              (int)uVar1,(int)((ulong)uVar1 >> 0x10),(int)param_5,uVar8);
        if (0x7fff < uVar4) {
          return uVar4;
        }
      }
      else if (iVar7 != 0 || puVar2 != (undefined2 *)0x0) {
        puVar2[local_e] = iVar3;
      }
    }
    local_e = local_e + 1;
  } while( true );
}


// ---- DSHTAB_28_MAR_84_07ee @ 00c3:07ee

undefined2 __stdcall16far
DSHTAB_28_MAR_84_07ee
          (undefined2 param_1,undefined2 *param_2,undefined4 param_3,uint param_4,undefined4 param_5
          )

{
  undefined4 uVar1;
  undefined2 *puVar2;
  uint uVar3;
  int iVar4;
  undefined2 *puVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  uint local_12;
  undefined2 local_e;
  int local_c;
  undefined2 uStack_a;
  int local_8;
  undefined2 uStack_6;
  
  iVar6 = (int)((ulong)param_2 >> 0x10);
  puVar2 = (undefined2 *)param_2;
  uVar3 = param_4;
  puVar5 = puVar2;
  if (iVar6 != 0 || puVar2 != (undefined2 *)0x0) {
    for (; uVar3 != 0; uVar3 = uVar3 - 1) {
      *puVar5 = 0xffff;
      puVar5 = puVar5 + 1;
    }
  }
  uVar7 = (undefined2)((ulong)param_5 >> 0x10);
  iVar4 = (int)param_5;
  local_8 = iVar4 + 0x65;
  uStack_a = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0x69) >> 0x10);
  local_c = (int)*(undefined4 *)(iVar4 + 0x69);
  local_e = 0;
  uStack_6 = uVar7;
  for (local_12 = 0; local_12 < param_4; local_12 = local_12 + 1) {
    uVar1 = *(undefined4 *)((int)param_3 + local_12 * 4);
    uVar3 = FUN_00c3_0503(param_1,&local_e,unaff_SS,(int)uVar1,(int)((ulong)uVar1 >> 0x10),local_8,
                          uStack_6);
    if ((uVar3 < *(uint *)(local_8 + 0x10)) && (*(char *)(local_c + uVar3) != -1)) {
      if (iVar6 != 0 || puVar2 != (undefined2 *)0x0) {
        puVar2[local_12] = uVar3;
      }
      *(undefined1 *)(local_c + uVar3) = 0xff;
      if (*(int *)(iVar4 + 0x79) != 0) {
        *(int *)(iVar4 + 0x79) = *(int *)(iVar4 + 0x79) + -1;
      }
    }
  }
  if (*(int *)(iVar4 + 0x79) == 0) {
    *(undefined2 *)(iVar4 + 0x75) = 0;
  }
  return 2;
}


// ---- DSHTAB_28_MAR_84_08b5 @ 00c3:08b5

undefined2 __stdcall16far
DSHTAB_28_MAR_84_08b5
          (char param_1,undefined4 param_2,undefined2 *param_3,uint param_4,undefined4 param_5)

{
  undefined2 *puVar1;
  uint uVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  uint uVar6;
  undefined2 *puVar7;
  undefined2 uVar8;
  uint uVar9;
  int iVar10;
  int iVar11;
  undefined2 *puVar12;
  int iVar13;
  undefined2 uVar14;
  undefined2 uVar15;
  uint local_1a;
  
  iVar13 = (int)((ulong)param_3 >> 0x10);
  puVar7 = (undefined2 *)param_3;
  if (iVar13 != 0 || puVar7 != (undefined2 *)0x0) {
    puVar12 = puVar7;
    for (iVar10 = param_4 << 1; iVar10 != 0; iVar10 = iVar10 + -1) {
      puVar1 = puVar12;
      puVar12 = puVar12 + 1;
      *puVar1 = 0;
    }
  }
  uVar14 = (undefined2)((ulong)param_5 >> 0x10);
  iVar11 = (int)param_5;
  uVar3 = *(undefined4 *)(iVar11 + 0x4f);
  uVar15 = (undefined2)((ulong)*(undefined4 *)(iVar11 + 0x53) >> 0x10);
  iVar10 = (int)*(undefined4 *)(iVar11 + 0x53);
  uVar4 = *(undefined4 *)(iVar11 + 0x5b);
  for (local_1a = 0; local_1a < param_4; local_1a = local_1a + 1) {
    uVar2 = *(uint *)((int)param_2 + local_1a * 2);
    if (uVar2 < *(uint *)(iVar11 + 0x61)) {
      uVar8 = UTARI2_0259(uVar2 + 1,*(undefined2 *)(iVar11 + 0x5f));
      *(undefined2 *)(iVar11 + 0x5f) = uVar8;
      uVar5 = *(undefined4 *)((int)uVar3 + uVar2 * 4);
      uVar8 = (undefined2)((ulong)uVar5 >> 0x10);
      uVar6 = (uint)uVar5;
      uVar9 = 0;
      if (iVar13 != 0 || puVar7 != (undefined2 *)0x0) {
        puVar7[local_1a * 2] = uVar6;
        puVar7[local_1a * 2 + 1] = uVar8;
        uVar9 = uVar6;
      }
      if (*(char *)(iVar10 + uVar2) != param_1) {
        *(char *)(iVar10 + uVar2) = param_1;
        *(int *)(iVar11 + 99) = *(int *)(iVar11 + 99) + 1;
        DSHUTL_08_MAR_84_0365
                  ((int)uVar4 + uVar2 * 2,(int)((ulong)uVar4 >> 0x10),uVar9 & 0xff00,
                   *(undefined2 *)(uVar6 + 0xc),*(undefined2 *)(uVar6 + 0xe),
                   *(undefined2 *)(uVar6 + 10),*(undefined2 *)(uVar6 + 8),iVar11,uVar14);
      }
    }
  }
  return 2;
}


// ---- DSHTAB_28_MAR_84_09bf @ 00c3:09bf

undefined2 __stdcall16far
DSHTAB_28_MAR_84_09bf(undefined4 param_1,undefined2 *param_2,uint param_3,undefined4 param_4)

{
  undefined2 *puVar1;
  uint uVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  undefined2 *puVar5;
  int iVar6;
  int iVar7;
  undefined2 *puVar8;
  int iVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  uint local_e;
  
  iVar9 = (int)((ulong)param_2 >> 0x10);
  puVar5 = (undefined2 *)param_2;
  if (iVar9 != 0 || puVar5 != (undefined2 *)0x0) {
    puVar8 = puVar5;
    for (iVar6 = param_3 << 1; iVar6 != 0; iVar6 = iVar6 + -1) {
      puVar1 = puVar8;
      puVar8 = puVar8 + 1;
      *puVar1 = 0;
    }
  }
  uVar10 = (undefined2)((ulong)param_4 >> 0x10);
  iVar7 = (int)param_4;
  uVar3 = *(undefined4 *)(iVar7 + 0x4f);
  uVar11 = (undefined2)((ulong)*(undefined4 *)(iVar7 + 0x53) >> 0x10);
  iVar6 = (int)*(undefined4 *)(iVar7 + 0x53);
  for (local_e = 0; local_e < param_3; local_e = local_e + 1) {
    uVar2 = *(uint *)((int)param_1 + local_e * 2);
    if ((uVar2 < *(uint *)(iVar7 + 0x5f)) && (*(char *)(iVar6 + uVar2) != -1)) {
      if (iVar9 != 0 || puVar5 != (undefined2 *)0x0) {
        uVar4 = *(undefined4 *)((int)uVar3 + uVar2 * 4);
        puVar5[local_e * 2] = (int)uVar4;
        puVar5[local_e * 2 + 1] = (int)((ulong)uVar4 >> 0x10);
      }
      *(undefined1 *)(iVar6 + uVar2) = 0xff;
      if (*(int *)(iVar7 + 99) != 0) {
        *(int *)(iVar7 + 99) = *(int *)(iVar7 + 99) + -1;
      }
    }
  }
  return 2;
}


