// ---- FUN_015e_0002 @ 015e:0002

undefined4 FUN_015e_0002(undefined2 param_1,int param_2,undefined4 param_3)

{
  undefined4 uVar1;
  ulong uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 local_8;
  
  uVar1 = *(undefined4 *)((int)param_3 + 0x60);
  uVar4 = (undefined2)((ulong)uVar1 >> 0x10);
  iVar3 = (int)uVar1;
  local_8 = 0;
  while( true ) {
    if ((*(char *)(iVar3 + local_8 * 5) == '\x03') || (*(int *)(iVar3 + local_8 * 5 + 3) == param_2)
       ) break;
    local_8 = local_8 + 1;
  }
  uVar2 = (ulong)local_8;
  if (*(char *)(iVar3 + (int)(uVar2 * 5)) == '\x03') {
    local_8 = 0xffff;
  }
  return CONCAT22((int)(uVar2 * 5 >> 0x10),local_8);
}


// ---- FUN_015e_005c @ 015e:005c

void FUN_015e_005c(int param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  undefined4 uVar1;
  uint uVar2;
  undefined1 *puVar3;
  uint uVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  bool bVar10;
  uint local_a;
  uint local_8;
  undefined4 local_6;
  
  iVar7 = (int)((ulong)param_2 >> 0x10);
  uVar4 = (uint)param_2;
  *(undefined2 *)(uVar4 + 1) = 0x12;
  local_8 = *(int *)(uVar4 + 6) - param_1;
  uVar8 = (undefined2)((ulong)param_4 >> 0x10);
  iVar5 = (int)param_4;
  uVar2 = DECNFG_21_JUN_84_0239(&local_a,unaff_SS,0x57,0,unaff_DS,iVar5,uVar8);
  if (uVar2 < 0x8000) {
    uVar9 = (undefined2)((ulong)param_3 >> 0x10);
    iVar6 = (int)param_3;
    *(int *)(iVar6 + 0xb) = *(int *)(iVar6 + 0xb) + 1;
    if (local_a < local_8) {
      *(int *)(iVar6 + 9) = *(int *)(iVar6 + 9) - param_1;
      *(int *)(uVar4 + 6) = param_1;
    }
    else {
      *(int *)(iVar6 + 9) = *(int *)(iVar6 + 9) - *(int *)(uVar4 + 6);
    }
    *(undefined1 *)(uVar4 + 5) = 0xff;
    puVar3 = (undefined1 *)(uVar4 + param_1);
    local_6 = (undefined1 *)CONCAT22(iVar7,puVar3);
    if (local_8 != 0) {
      if (local_a < local_8) {
        uVar1 = *(undefined4 *)(iVar5 + 0x140);
        bVar10 = false;
        if ((int)((ulong)uVar1 >> 0x10) + ((uint)uVar1 >> 4) == iVar7 + (uVar4 >> 4)) {
          bVar10 = ((byte)uVar1 & 0xf) == ((byte)param_2 & 0xf);
        }
        if (bVar10) {
          *(int *)(iVar5 + 0x140) = uVar4 + param_1;
          *(int *)(iVar5 + 0x142) = iVar7;
        }
        puVar3 = (undefined1 *)(uVar4 + param_1);
        *puVar3 = 4;
        *(uint *)(puVar3 + 6) = local_8;
        *(uint *)(puVar3 + 1) = local_8;
        puVar3[5] = 0;
      }
      else {
        *local_6 = 4;
        *(uint *)(puVar3 + 1) = local_8;
        puVar3[3] = 0;
      }
    }
  }
  else {
    DEHK07_31_OCT_83_0002(uVar2,iVar5,uVar8);
  }
  return;
}


// ---- FUN_015e_0190 @ 015e:0190

void FUN_015e_0190(undefined2 param_1,undefined1 *param_2,undefined4 param_3)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  
  *param_2 = 4;
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  puVar2 = (undefined1 *)param_2;
  *(undefined2 *)(puVar2 + 1) = 0xd;
  *(undefined2 *)(puVar2 + 3) = param_1;
  *(int *)(puVar2 + 5) = *(int *)(puVar2 + 3) + -0xe;
  *(undefined2 *)(puVar2 + 9) = *(undefined2 *)(puVar2 + 5);
  *(undefined2 *)(puVar2 + 0xb) = 0;
  *(undefined2 *)(puVar2 + 7) = 0;
  puVar1 = puVar2 + *(int *)(puVar2 + 1);
  *puVar1 = 4;
  *(undefined2 *)(puVar1 + 6) = *(undefined2 *)(puVar2 + 5);
  *(undefined2 *)(puVar1 + 1) = *(undefined2 *)(puVar2 + 5);
  puVar1[5] = 0;
  uVar5 = (undefined2)((ulong)param_3 >> 0x10);
  iVar3 = (int)param_3;
  if (*(int *)(iVar3 + 0x142) == 0 && *(int *)(iVar3 + 0x140) == 0) {
    *(undefined2 *)(iVar3 + 0x140) = puVar1;
    *(undefined2 *)(iVar3 + 0x142) = uVar4;
  }
  puVar1[*(int *)(puVar1 + 6)] = 3;
  return;
}


// ---- FUN_015e_025c @ 015e:025c

uint FUN_015e_025c(uint param_1,undefined4 param_2)

{
  uint uVar1;
  int iVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  uVar1 = *(uint *)(iVar2 + 6);
  if (((param_1 <= uVar1) && (uVar1 = *(int *)(iVar2 + 6) - param_1, *(char *)(iVar2 + 5) == '\0'))
     && ((uVar1 == 0 || (3 < uVar1)))) {
    return CONCAT11((char)(uVar1 >> 8),0xff);
  }
  return uVar1 & 0xff00;
}


// ---- FUN_015e_0295 @ 015e:0295

int FUN_015e_0295(uint *param_1,int *param_2,uint param_3,undefined4 param_4)

{
  undefined4 uVar1;
  char cVar2;
  undefined2 uVar3;
  int iVar4;
  uint uVar5;
  uint *puVar6;
  int *piVar7;
  uint uVar8;
  uint uVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  int iVar12;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  int local_1c;
  uint local_1a;
  uint local_18;
  undefined4 local_16;
  char *local_12;
  int local_e;
  undefined2 local_c;
  uint local_a;
  int local_8;
  undefined4 local_6;
  
  uVar9 = (uint)((ulong)param_4 >> 0x10);
  uVar5 = (uint)param_4;
  local_12 = (char *)*(undefined4 *)(uVar5 + 2);
  local_16 = *(undefined4 *)(uVar5 + 0x60);
  uVar1 = *(undefined4 *)(uVar5 + 0x140);
  uVar10 = (undefined2)((ulong)param_1 >> 0x10);
  puVar6 = (uint *)param_1;
  *param_1 = (uint)uVar1;
  puVar6[1] = (uint)((ulong)uVar1 >> 0x10);
  uVar11 = (undefined2)((ulong)param_2 >> 0x10);
  piVar7 = (int *)param_2;
  *param_2 = 0;
  piVar7[1] = 0;
  local_1c = 0;
  iVar12 = (int)((ulong)*(undefined4 *)param_1 >> 0x10);
  iVar4 = (int)*(undefined4 *)param_1;
  if (iVar12 == 0 && iVar4 == 0) {
    uVar8 = uVar5;
    DEFI10_14_MAY_84_0002(0,uVar5,uVar9,&local_1c,unaff_SS,iVar4,iVar12);
    *param_1 = uVar8;
    puVar6[1] = uVar9;
    uVar1 = *(undefined4 *)param_1;
    *(undefined2 *)(uVar5 + 0x140) = (int)uVar1;
    *(undefined2 *)(uVar5 + 0x142) = (int)((ulong)uVar1 >> 0x10);
  }
  if ((int)((ulong)*(undefined4 *)param_1 >> 0x10) != 0 || (int)*(undefined4 *)param_1 != 0) {
    local_1c = FUN_015e_0002((int)*(undefined4 *)param_1,
                             (int)((ulong)*(undefined4 *)param_1 >> 0x10),uVar5,uVar9);
    if (local_1c == -1) {
      local_1c = 0;
      *param_1 = 0;
      puVar6[1] = 0;
      uVar8 = uVar5;
      DEFI10_14_MAY_84_0002
                (0,uVar5,uVar9,&local_1c,unaff_SS,(int)*(undefined4 *)param_1,
                 (int)((ulong)*(undefined4 *)param_1 >> 0x10));
      *param_1 = uVar8;
      puVar6[1] = uVar9;
      uVar1 = *(undefined4 *)param_1;
      *(undefined2 *)(uVar5 + 0x140) = (int)uVar1;
      *(undefined2 *)(uVar5 + 0x142) = (int)((ulong)uVar1 >> 0x10);
    }
    uVar1 = *(undefined4 *)((int)local_16 + local_1c * 5 + 1);
    *param_2 = (int)uVar1;
    piVar7[1] = (int)((ulong)uVar1 >> 0x10);
  }
  while (puVar6[1] != 0 || *param_1 != 0) {
    local_6 = *(undefined4 *)param_2;
    uVar3 = (undefined2)((ulong)local_6 >> 0x10);
    iVar4 = (int)local_6;
    local_a = *param_2 + *(int *)(iVar4 + 1) + *(int *)(iVar4 + 5);
    local_8 = piVar7[1];
    if (param_3 <= *(uint *)(iVar4 + 9)) {
      while (*param_1 < local_a) {
        cVar2 = FUN_015e_025c(param_3,(int)*(undefined4 *)param_1,
                              (int)((ulong)*(undefined4 *)param_1 >> 0x10));
        if (cVar2 == -1) goto LAB_015e_0555;
        local_c = (undefined2)((ulong)*(undefined4 *)param_1 >> 0x10);
        local_e = (int)*(undefined4 *)param_1;
        uVar8 = puVar6[1];
        *param_1 = *param_1 + *(int *)(local_e + 6);
        puVar6[1] = uVar8;
      }
    }
    local_1c = local_1c + 1;
    uVar3 = (undefined2)((ulong)local_16 >> 0x10);
    if (*(char *)((int)local_16 + local_1c * 5) == '\x03') {
      *param_1 = 0;
      puVar6[1] = 0;
    }
    else {
      uVar1 = *(undefined4 *)((int)local_16 + local_1c * 5 + 1);
      *param_2 = (int)uVar1;
      piVar7[1] = (int)((ulong)uVar1 >> 0x10);
      local_6 = *(undefined4 *)param_2;
      uVar8 = piVar7[1];
      *param_1 = *param_2 + *(int *)((int)local_6 + 1);
      puVar6[1] = uVar8;
    }
  }
  if (*local_12 == -1) {
    uVar3 = 0xf;
  }
  else {
    uVar3 = 0x1e;
  }
  iVar4 = DECNFG_21_JUN_84_0239(&local_18,unaff_SS,0x57,uVar3,unaff_DS,uVar5,uVar9);
  if (-1 < iVar4) {
    local_1a = param_3 + 0x12;
    if (local_18 < local_1a) {
      local_18 = (local_1a / 0x200 + 1) * 0x200;
    }
    iVar4 = FUN_015e_0563(piVar7,uVar11,local_18,uVar5,uVar9);
    if (-1 < iVar4) {
      local_6 = *(undefined4 *)param_2;
      uVar5 = piVar7[1];
      *param_1 = *param_2 + *(int *)((int)local_6 + 1);
      puVar6[1] = uVar5;
      cVar2 = FUN_015e_025c(param_3,(int)*(undefined4 *)param_1,
                            (int)((ulong)*(undefined4 *)param_1 >> 0x10));
      if (cVar2 == -1) {
LAB_015e_0555:
        iVar4 = 2;
      }
      else {
        iVar4 = -0x166;
      }
    }
  }
  return iVar4;
}


// ---- FUN_015e_0563 @ 015e:0563

uint FUN_015e_0563(undefined4 *param_1,uint param_2,undefined4 param_3)

{
  uint *puVar1;
  int *piVar2;
  undefined4 uVar3;
  int iVar4;
  uint uVar5;
  int iVar6;
  int iVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  
  uVar8 = (undefined2)((ulong)param_3 >> 0x10);
  iVar6 = (int)param_3;
  *(int *)(iVar6 + 0x6c) = *(int *)(iVar6 + 0x68) + 1;
  uVar5 = DETB01_12_JUL_83_0002(iVar6 + 0x60,uVar8);
  if (uVar5 < 0x8000) {
    uVar5 = SYSL_0087(0,param_2,0,(undefined4 *)param_1,(int)((ulong)param_1 >> 0x10));
    if (uVar5 < 0x8000) {
      uVar9 = (undefined2)((ulong)*(undefined4 *)(iVar6 + 0x1a) >> 0x10);
      iVar7 = (int)*(undefined4 *)(iVar6 + 0x1a);
      puVar1 = (uint *)(iVar7 + 8);
      uVar5 = *puVar1;
      *puVar1 = *puVar1 + param_2;
      piVar2 = (int *)(iVar7 + 10);
      *piVar2 = *piVar2 + (uint)CARRY2(uVar5,param_2);
      uVar5 = DEHK04_31_DEC_84_0002(iVar6,uVar8);
      if (uVar5 < 0x8000) {
        uVar9 = (undefined2)((ulong)*(undefined4 *)(iVar6 + 0x60) >> 0x10);
        iVar4 = (int)*(undefined4 *)(iVar6 + 0x60);
        *(undefined1 *)(iVar4 + *(int *)(iVar6 + 0x68) * 5) = 2;
        iVar7 = *(int *)(iVar6 + 0x68) * 5;
        uVar3 = *param_1;
        *(undefined2 *)(iVar4 + iVar7 + 1) = (int)uVar3;
        *(undefined2 *)(iVar4 + iVar7 + 3) = (int)((ulong)uVar3 >> 0x10);
        *(int *)(iVar6 + 0x68) = *(int *)(iVar6 + 0x68) + 1;
        *(undefined1 *)(iVar4 + *(int *)(iVar6 + 0x68) * 5) = 3;
        FUN_015e_0190(param_2,(int)*param_1,(int)((ulong)*param_1 >> 0x10),iVar6,uVar8);
        uVar5 = 2;
      }
      else {
        SYSL_0090((int)*param_1,(int)((ulong)*param_1 >> 0x10));
      }
    }
    else {
      uVar5 = 0xfeef;
    }
  }
  else {
    uVar5 = 0xfefd;
  }
  return uVar5;
}


// ---- FUN_015e_066f @ 015e:066f

int FUN_015e_066f(undefined4 *param_1,undefined4 *param_2,int param_3,undefined4 param_4)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)param_4 >> 0x10);
  iVar2 = (int)param_4;
  *(undefined1 *)((int)*(undefined4 *)(iVar2 + 2) + 5) = 0xff;
  iVar1 = FUN_015e_0295((undefined4 *)param_1,(int)((ulong)param_1 >> 0x10),(undefined4 *)param_2,
                        (int)((ulong)param_2 >> 0x10),param_3 + 0x12,iVar2,uVar3);
  if (1 < iVar1) {
    FUN_015e_005c(param_3 + 0x12,(int)*param_1,(int)((ulong)*param_1 >> 0x10),(int)*param_2,
                  (int)((ulong)*param_2 >> 0x10),iVar2,uVar3);
  }
  return iVar1;
}


// ---- DEFR04_16_APR_84_06cf @ 015e:06cf

uint __stdcall16far
DEFR04_16_APR_84_06cf
          (int param_1,undefined4 *param_2,undefined4 *param_3,undefined2 param_4,undefined4 param_5
          )

{
  undefined4 uVar1;
  undefined2 uVar2;
  uint uVar3;
  undefined4 *puVar4;
  undefined4 *puVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  
  uVar6 = (undefined2)((ulong)param_5 >> 0x10);
  uVar2 = (undefined2)param_5;
  uVar7 = (undefined2)((ulong)param_2 >> 0x10);
  puVar4 = (undefined4 *)param_2;
  *(undefined2 *)param_2 = 0;
  *(undefined2 *)((int)puVar4 + 2) = 0;
  uVar8 = (undefined2)((ulong)param_3 >> 0x10);
  puVar5 = (undefined4 *)param_3;
  *(undefined2 *)param_3 = 0;
  *(undefined2 *)((int)puVar5 + 2) = 0;
  uVar3 = FUN_015e_066f(puVar4,uVar7,puVar5,uVar8,param_4,uVar2,uVar6);
  if (-1 < (int)uVar3) {
    uVar1 = *param_2;
    if (param_1 == -1) {
      param_1 = DEFR06_12_JUL_83_0002(0xff00,uVar2,uVar6);
    }
    *(int *)((int)uVar1 + 3) = param_1;
    uVar3 = DEFRTB_30_MAY_84_04b5((int)*param_2,(int)((ulong)*param_2 >> 0x10),uVar2,uVar6);
    if (uVar3 < 0x8000) {
      uVar3 = 2;
    }
    else {
      DEFR05_27_MAR_84_00cb
                ((int)*param_2,(int)((ulong)*param_2 >> 0x10),(int)*param_3,
                 (int)((ulong)*param_3 >> 0x10),uVar2,uVar6);
      *(undefined2 *)param_2 = 0;
      *(undefined2 *)((int)puVar4 + 2) = 0;
      *(undefined2 *)param_3 = 0;
      *(undefined2 *)((int)puVar5 + 2) = 0;
    }
  }
  return uVar3;
}


