// ---- DECLIB_27_DEC_84_0002 @ 0015:0002

uint __stdcall16far
DECLIB_27_DEC_84_0002
          (undefined2 *param_1,uint *param_2,int *param_3,uint param_4,undefined4 param_5)

{
  uint *puVar1;
  int *piVar2;
  uint uVar3;
  undefined4 uVar4;
  uint uVar5;
  undefined2 uVar6;
  int iVar7;
  int iVar8;
  undefined2 uVar9;
  undefined2 unaff_SS;
  uint local_16;
  uint local_14;
  int local_12;
  int local_10;
  undefined2 uStack_e;
  int local_c;
  int iStack_a;
  int local_8;
  int local_6;
  
  uVar9 = (undefined2)((ulong)param_5 >> 0x10);
  iVar8 = (int)param_5;
  uVar5 = DECNFG_21_JUN_84_0239(&local_14,unaff_SS,0x57,0,DAT_0015_0000,iVar8,uVar9);
  if (0x7fff < uVar5) {
    return uVar5;
  }
  local_16 = 0;
  local_12 = 0xff;
  iStack_a = (int)((ulong)*(undefined4 *)(iVar8 + 0x88) >> 0x10);
  local_c = (int)*(undefined4 *)(iVar8 + 0x88);
  _local_10 = CONCAT22(uVar9,iVar8 + 0x88);
  if (param_4 < local_14) {
    while ((local_16 < *(uint *)(iVar8 + 0x90) && (local_12 != 2))) {
      if ((uint)(*(int *)(local_c + local_16 * 8 + 4) - *(int *)(local_c + local_16 * 8 + 6)) <
          param_4) {
        local_16 = local_16 + 1;
      }
      else {
        local_12 = 2;
      }
    }
  }
  else {
    local_16 = *(uint *)(iVar8 + 0x90);
  }
  if (local_12 == 0xff) {
    local_6 = (int)((ulong)*(undefined4 *)(iVar8 + 0x88) >> 0x10);
    local_8 = (int)*(undefined4 *)(iVar8 + 0x88);
    uVar5 = DEBLKU_16_FEB_83_0143(iVar8 + 0x88,uVar9,iVar8,uVar9);
    if (uVar5 != 2) {
      return uVar5;
    }
    iStack_a = (int)((ulong)*(undefined4 *)(iVar8 + 0x88) >> 0x10);
    local_c = (int)*(undefined4 *)(iVar8 + 0x88);
    if ((local_6 != iStack_a || local_8 != local_c) &&
       (uVar5 = DEIDSH_17_JAN_84_037f(iVar8,uVar9), 0x7fff < uVar5)) {
      DEHK07_31_OCT_83_0002(uVar5,iVar8,uVar9);
    }
    uVar6 = UTARI2_0259(((param_4 + 0x1ff) / 0x200) * 0x200,local_14);
    iVar7 = local_16 * 8;
    *(undefined2 *)(local_c + iVar7 + 4) = uVar6;
    *(undefined2 *)(local_c + iVar7 + 6) = 0;
    iVar7 = SYSL_0087(0,*(undefined2 *)(local_c + iVar7 + 4),0,local_c + iVar7,iStack_a);
    if (iVar7 != 2) {
      return 0xfeeb;
    }
    uVar6 = (undefined2)((ulong)*(undefined4 *)(iVar8 + 0x1a) >> 0x10);
    iVar7 = (int)*(undefined4 *)(iVar8 + 0x1a);
    uVar3 = *(uint *)(local_c + local_16 * 8 + 4);
    puVar1 = (uint *)(iVar7 + 8);
    uVar5 = *puVar1;
    *puVar1 = *puVar1 + uVar3;
    piVar2 = (int *)(iVar7 + 10);
    *piVar2 = *piVar2 + (uint)CARRY2(uVar5,uVar3);
    uVar5 = DEHK04_31_DEC_84_0002(iVar8,uVar9);
    if (0x7fff < uVar5) {
      uVar4 = *(undefined4 *)(local_c + local_16 * 8);
      SYSL_0090((int)uVar4,(int)((ulong)uVar4 >> 0x10));
      return uVar5;
    }
    piVar2 = (int *)((int)_local_10 + 8);
    *piVar2 = *piVar2 + 1;
  }
  iVar8 = iStack_a;
  uVar4 = *(undefined4 *)(local_c + local_16 * 8);
  iVar7 = local_c;
  UTARI2_0002(*(undefined2 *)(local_c + local_16 * 8 + 6),(int)uVar4,(int)((ulong)uVar4 >> 0x10));
  *param_3 = iVar7;
  ((int *)param_3)[1] = iVar8;
  *param_2 = local_16;
  *param_1 = *(undefined2 *)(local_c + local_16 * 8 + 6);
  piVar2 = (int *)(local_c + local_16 * 8 + 6);
  *piVar2 = *piVar2 + param_4;
  return 2;
}


// ---- DECLIB_27_DEC_84_021c @ 0015:021c

int __stdcall16far
DECLIB_27_DEC_84_021c
          (undefined4 param_1,undefined2 param_2,int *param_3,byte param_4,undefined1 *param_5,
          undefined4 param_6)

{
  uint *puVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  undefined4 uVar4;
  int iVar5;
  uint uVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  undefined1 *puVar10;
  undefined1 *puVar11;
  undefined2 uVar12;
  int iVar13;
  undefined2 uVar14;
  int local_12;
  
  uVar12 = (undefined2)((ulong)param_6 >> 0x10);
  iVar9 = (int)param_6;
  uVar4 = *(undefined4 *)(iVar9 + 0x74);
  iVar5 = DEBLKU_16_FEB_83_0143(iVar9 + 0x74,uVar12,iVar9,uVar12);
  if (iVar5 != 2) {
    return iVar5;
  }
  iVar13 = (int)((ulong)*(undefined4 *)(iVar9 + 0x74) >> 0x10);
  iVar5 = (int)*(undefined4 *)(iVar9 + 0x74);
  if ((iVar13 != (int)((ulong)uVar4 >> 0x10) || iVar5 != (int)uVar4) &&
     (uVar6 = DEIDSH_17_JAN_84_037f(iVar9,uVar12), 0x7fff < uVar6)) {
    DEHK07_31_OCT_83_0002(uVar6,iVar9,uVar12);
  }
  uVar14 = (undefined2)((ulong)*(undefined4 *)(iVar9 + 0x1a) >> 0x10);
  iVar8 = (int)*(undefined4 *)(iVar9 + 0x1a);
  local_12 = 0;
  if (*(uint *)(iVar8 + 0x19) < *(uint *)(iVar9 + 0x7e)) {
    local_12 = (int)(((ulong)*(uint *)(iVar9 + 0x7e) * 0x1a & 0xffff) / 0x200) -
               (int)(((ulong)*(uint *)(iVar8 + 0x19) * 0x1a & 0xffff) / 0x200);
  }
  if (local_12 != 0) {
    puVar1 = (uint *)(iVar8 + 8);
    uVar6 = *puVar1;
    *puVar1 = *puVar1 + local_12 * 0x200;
    *(int *)(iVar8 + 10) = *(int *)(iVar8 + 10) + (uint)CARRY2(uVar6,local_12 * 0x200);
    iVar7 = DEHK04_31_DEC_84_0002(iVar9,uVar12);
    if (iVar7 < 0) goto LAB_0015_0363;
    *(undefined2 *)(iVar8 + 0x19) = *(undefined2 *)(iVar9 + 0x7e);
  }
  iVar8 = *(int *)(iVar9 + 0x7c);
  *param_3 = iVar8;
  puVar11 = (undefined1 *)(iVar5 + iVar8 * 0x1a);
  for (iVar8 = 0x1a; iVar8 != 0; iVar8 = iVar8 + -1) {
    puVar2 = puVar11;
    puVar11 = puVar11 + 1;
    *puVar2 = 0;
  }
  iVar7 = DECLIB_27_DEC_84_0002
                    (iVar5 + *param_3 * 0x1a + 2,iVar13,iVar5 + *param_3 * 0x1a,iVar13,(int)param_1,
                     (int)((ulong)param_1 >> 0x10),param_2,iVar9,uVar12);
LAB_0015_0363:
  if (-1 < iVar7) {
    iVar8 = *param_3;
    *(byte *)(iVar5 + iVar8 * 0x1a + 4) = param_4;
    puVar11 = (undefined1 *)(iVar5 + iVar8 * 0x1a + 5);
    puVar10 = (undefined1 *)param_5;
    for (uVar6 = (uint)param_4; uVar6 != 0; uVar6 = uVar6 - 1) {
      puVar3 = puVar11;
      puVar11 = puVar11 + 1;
      puVar2 = puVar10;
      puVar10 = puVar10 + 1;
      *puVar3 = *puVar2;
    }
    *(undefined2 *)(iVar5 + *param_3 * 0x1a + 0x18) = param_2;
    *(int *)(iVar9 + 0x7c) = *(int *)(iVar9 + 0x7c) + 1;
    iVar7 = 2;
  }
  return iVar7;
}


// ---- DECLIB_27_DEC_84_03ba @ 0015:03ba

void __stdcall16far
DECLIB_27_DEC_84_03ba(int param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  undefined4 uVar1;
  undefined2 uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 local_8;
  undefined2 local_6;
  
  local_8 = 2;
  iVar3 = (int)((ulong)param_3 >> 0x10);
  if (iVar3 != 0 || (int)param_3 != 0) {
    local_8 = SYSL_0090((int)param_3,iVar3);
  }
  uVar2 = (undefined2)param_4;
  uVar4 = (undefined2)((ulong)param_4 >> 0x10);
  if (0x7fff < local_8) {
    DEHK07_31_OCT_83_0002(0xfeca,uVar2,uVar4);
  }
  if ((param_1 != 0) && (param_2._2_2_ != 0 || (int)param_2 != 0)) {
    local_6 = 0;
    do {
      if (param_1 - 1U < local_6) break;
      uVar1 = *(undefined4 *)((int)param_2 + local_6 * 8);
      local_8 = SYSL_0090((int)uVar1,(int)((ulong)uVar1 >> 0x10));
      if (0x7fff < local_8) {
        DEHK07_31_OCT_83_0002(0xfeca,uVar2,uVar4);
      }
      local_6 = local_6 + 1;
    } while (local_6 != 0);
  }
  if (param_2._2_2_ != 0 || (int)param_2 != 0) {
    local_8 = SYSL_0090((int)param_2,param_2._2_2_);
  }
  if (0x7fff < local_8) {
    DEHK07_31_OCT_83_0002(0xfeca,uVar2,uVar4);
  }
  return;
}


// ---- FUN_0015_046e @ 0015:046e

void FUN_0015_046e(undefined4 param_1)

{
  undefined2 uVar1;
  
  uVar1 = (undefined2)((ulong)param_1 >> 0x10);
  UTARI2_0002(*(undefined2 *)((int)param_1 + 1),(int)param_1,uVar1);
  return;
}


// ---- FUN_0015_0485 @ 0015:0485

uint FUN_0015_0485(undefined2 *param_1)

{
  undefined2 *puVar1;
  undefined2 *puVar2;
  undefined2 *puVar3;
  undefined4 local_a;
  
  puVar1 = (undefined2 *)0x0;
  if ((param_1._2_2_ != 0 || (undefined2 *)param_1 != (undefined2 *)0x0) &&
     (puVar2 = (undefined2 *)param_1,
     puVar1 = (undefined2 *)FUN_0015_046e((undefined2 *)param_1,param_1._2_2_), puVar2[3] != 0)) {
    UTARI2_0002(puVar2[2] * 0x13 + 0xc,puVar2,param_1._2_2_);
    local_a = (undefined2 *)CONCAT22(param_1._2_2_,puVar2);
    UTARI2_0002(*local_a,(undefined2 *)param_1,param_1._2_2_);
    puVar3 = puVar2;
    UTARI2_0002(*(undefined2 *)((int)puVar2 + 5),puVar2,param_1._2_2_);
    puVar1 = puVar2 + puVar2[4] * puVar2[5] + 6;
    if (puVar3 == puVar1) {
      return CONCAT11((char)((uint)puVar1 >> 8),0xff);
    }
  }
  return (uint)puVar1 & 0xff00;
}


// ---- FUN_0015_0514 @ 0015:0514

void FUN_0015_0514(undefined1 *param_1,undefined2 param_2,undefined1 *param_3)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  int iVar6;
  undefined1 *puVar7;
  undefined1 *puVar8;
  undefined1 *puVar9;
  undefined1 *puVar10;
  undefined1 *puVar11;
  undefined1 *puVar12;
  undefined1 *puVar13;
  undefined1 *puVar14;
  undefined2 uVar15;
  undefined2 uVar16;
  int local_1e;
  undefined1 *local_1c;
  undefined2 uStack_1a;
  
  uVar15 = (undefined2)((ulong)param_3 >> 0x10);
  puVar7 = (undefined1 *)param_3;
  puVar8 = puVar7;
  FUN_0015_046e(puVar7,uVar15);
  puVar9 = puVar8;
  UTARI2_0002(*(int *)(puVar8 + 4) * 0x13 + 0xc,puVar8,uVar15);
  puVar10 = puVar8;
  UTARI2_0002(*(int *)(puVar8 + 6) * 3,puVar9,uVar15);
  iVar3 = UTARI2_0026(puVar7,uVar15,puVar10,uVar15);
  uVar16 = (undefined2)((ulong)param_1 >> 0x10);
  puVar13 = (undefined1 *)param_1;
  puVar10 = puVar7;
  puVar12 = puVar13;
  for (iVar6 = iVar3; iVar6 != 0; iVar6 = iVar6 + -1) {
    puVar2 = puVar12;
    puVar12 = puVar12 + 1;
    puVar1 = puVar10;
    puVar10 = puVar10 + 1;
    *puVar2 = *puVar1;
  }
  puVar10 = puVar7;
  puVar12 = puVar13;
  uVar5 = uVar16;
  uVar4 = UTARI2_0026(puVar7,uVar15,puVar9,uVar15);
  UTARI2_0002(uVar4,puVar12,uVar5);
  local_1c = puVar13;
  UTARI2_0002(iVar3,puVar13,uVar16);
  uStack_1a = uVar16;
  for (local_1e = 0; *(int *)(puVar8 + 6) != local_1e; local_1e = local_1e + 1) {
    puVar11 = puVar9;
    UTARI2_0002(*(undefined2 *)(puVar9 + local_1e * 3),puVar7,uVar15);
    puVar12 = puVar11;
    puVar14 = local_1c;
    for (iVar6 = *(int *)(puVar11 + 5); iVar6 != 0; iVar6 = iVar6 + -1) {
      puVar2 = puVar14;
      puVar14 = puVar14 + 1;
      puVar1 = puVar12;
      puVar12 = puVar12 + 1;
      *puVar2 = *puVar1;
    }
    uVar5 = UTARI2_0026(puVar13,uVar16,local_1c,uStack_1a);
    *(undefined2 *)(puVar10 + local_1e * 3) = uVar5;
    *(int *)(local_1c + 5) = *(int *)(puVar11 + 5) + 2;
    *(undefined2 *)(local_1c + *(int *)(local_1c + 8) * *(int *)(local_1c + 10) * 2 + 0xc) = 0xffff;
    UTARI2_0002(*(int *)(puVar11 + 5) + 2,local_1c,uStack_1a);
    local_1c = puVar11;
    uStack_1a = uVar15;
  }
  return;
}


// ---- FUN_0015_065b @ 0015:065b

uint FUN_0015_065b(char param_1,int *param_2,undefined2 param_3,undefined4 param_4,
                  undefined4 param_5)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  int iVar3;
  uint uVar4;
  int iVar5;
  undefined1 *puVar6;
  int iVar7;
  undefined1 *puVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  char local_36;
  char local_35;
  uint local_34;
  undefined2 local_32;
  undefined2 local_30;
  undefined1 *local_2e;
  undefined2 uStack_2c;
  undefined2 local_2a;
  int local_16;
  undefined1 local_14 [4];
  undefined1 local_10 [4];
  int local_c;
  undefined4 local_a;
  int local_6;
  undefined2 uStack_4;
  
  uVar9 = (undefined2)((ulong)param_5 >> 0x10);
  iVar5 = (int)param_5;
  uStack_4 = (undefined2)((ulong)*(undefined4 *)(iVar5 + 2) >> 0x10);
  local_6 = (int)*(undefined4 *)(iVar5 + 2);
  local_a = *(undefined4 *)(iVar5 + 0x74);
  local_34 = DECNFG_21_JUN_84_0239(&local_36,unaff_SS,0x42,0xf,unaff_DS,iVar5,uVar9);
  if (0x7fff < local_34) {
    local_36 = '\0';
  }
  local_34 = LBUFND_034e(&local_c,unaff_SS,param_3,(int)param_4,(int)((ulong)param_4 >> 0x10),
                         (int)*(undefined4 *)(local_6 + 0x72),
                         (int)((ulong)*(undefined4 *)(local_6 + 0x72) >> 0x10));
  if (-1 < (int)local_34) {
    if ((local_36 == -1) && (local_34 != 2)) {
      return 0xfd97;
    }
    if ((param_1 != '\0') ||
       (local_34 = LBUUT0_0939(&local_2a,unaff_SS,(int)&local_2a + 1,unaff_SS,
                               (int)*(undefined4 *)(local_6 + 0x72),
                               (int)((ulong)*(undefined4 *)(local_6 + 0x72) >> 0x10)),
       local_34 < 0x8000)) {
      local_34 = SYSL_0087(0,local_c,0,local_14,unaff_SS);
      if (0x7fff < local_34) {
        return 0xfe87;
      }
      local_34 = LBUUT0_087a(local_14._0_2_,local_14._2_2_,(int)*(undefined4 *)(local_6 + 0x72),
                             (int)((ulong)*(undefined4 *)(local_6 + 0x72) >> 0x10));
      if (local_34 != 2) {
        return 0xfe92;
      }
      uVar10 = local_14._2_2_;
      puVar6 = local_14._0_2_;
      FUN_0015_046e(puVar6,uVar10);
      local_2e = puVar6;
      uStack_2c = uVar10;
      local_35 = FUN_0015_0485(local_14._0_2_,local_14._2_2_,iVar5,uVar9);
      local_16 = local_c;
      if (local_35 == -1) {
        local_16 = *(int *)(local_2e + 6) * 2 + local_c;
      }
      if (param_1 == '\0') {
        local_34 = DECLIB_27_DEC_84_021c
                             (local_10,unaff_SS,local_16,(int *)param_2,
                              (int)((ulong)param_2 >> 0x10),local_2a,(int)&local_2a + 1,unaff_SS,
                              iVar5,uVar9);
        if (0x7fff < local_34) {
          return local_34;
        }
      }
      else {
        local_34 = DECLIB_27_DEC_84_0002
                             (&local_32,unaff_SS,&local_30,unaff_SS,local_10,unaff_SS,local_16,iVar5
                              ,uVar9);
        if ((int)local_34 < 0) {
          return local_34;
        }
        iVar3 = *param_2 * 0x1a;
        uVar10 = (undefined2)((ulong)local_a >> 0x10);
        iVar7 = (int)local_a;
        *(undefined2 *)(iVar7 + iVar3) = local_30;
        *(undefined2 *)(iVar7 + iVar3 + 2) = local_32;
        *(int *)(iVar7 + iVar3 + 0x18) = local_16;
      }
      puVar6 = local_14._0_2_;
      puVar8 = local_10._0_2_;
      if (local_35 == -1) {
        FUN_0015_0514(puVar8,local_10._2_2_,local_16,puVar6,local_14._2_2_,local_c,iVar5,uVar9);
      }
      else {
        for (; local_c != 0; local_c = local_c + -1) {
          puVar2 = puVar8;
          puVar8 = puVar8 + 1;
          puVar1 = puVar6;
          puVar6 = puVar6 + 1;
          *puVar2 = *puVar1;
        }
      }
      uVar4 = SYSL_0090(local_14._0_2_,local_14._2_2_);
      if (0x7fff < uVar4) {
        return 0xfeca;
      }
      return 2;
    }
  }
  return 0xfe93;
}


// ---- DECLIB_27_DEC_84_083e @ 0015:083e

void __stdcall16far
DECLIB_27_DEC_84_083e(undefined4 param_1,undefined2 param_2,undefined4 param_3,undefined4 param_4)

{
  uint in_AX;
  
  FUN_0015_065b(in_AX & 0xff00,(int)param_1,(int)((ulong)param_1 >> 0x10),param_2,(int)param_3,
                (int)((ulong)param_3 >> 0x10),(int)param_4,(int)((ulong)param_4 >> 0x10));
  return;
}


// ---- DECLIB_27_DEC_84_0864 @ 0015:0864

void __stdcall16far
DECLIB_27_DEC_84_0864(undefined2 param_1,undefined2 param_2,undefined4 param_3,undefined4 param_4)

{
  undefined2 unaff_SS;
  
  FUN_0015_065b(CONCAT11((char)((uint)&param_1 >> 8),0xff),&param_1,unaff_SS,param_2,(int)param_3,
                (int)((ulong)param_3 >> 0x10),(int)param_4,(int)((ulong)param_4 >> 0x10));
  return;
}


// ---- DECLIB_27_DEC_84_088a @ 0015:088a

uint __stdcall16far
DECLIB_27_DEC_84_088a(undefined2 *param_1,uint param_2,undefined4 param_3,undefined4 param_4)

{
  int iVar1;
  uint uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  int iVar7;
  undefined2 unaff_SS;
  int local_26;
  undefined2 local_24;
  undefined2 local_22;
  undefined2 local_20;
  undefined2 local_1e;
  undefined2 local_1c;
  undefined2 local_1a;
  int local_18;
  undefined2 uStack_16;
  uint local_14;
  int local_12;
  undefined1 local_10 [4];
  int local_c;
  undefined2 uStack_a;
  undefined4 local_8;
  
  uVar5 = (undefined2)((ulong)param_4 >> 0x10);
  iVar3 = (int)param_4;
  local_8 = *(undefined4 *)(iVar3 + 0x74);
  local_24 = (undefined2)((ulong)local_8 >> 0x10);
  _local_18 = CONCAT22(uVar5,iVar3 + 0x74);
  *param_1 = 0;
  local_26 = (int)local_8 + 5;
  local_22 = 0xf;
  local_20 = 0x1a;
  local_1e = *(undefined2 *)(iVar3 + 0x7c);
  local_1c = *(undefined2 *)(iVar3 + 0x7e);
  local_1a = 0xffff;
  uStack_a = (undefined2)((ulong)*(undefined4 *)(iVar3 + 2) >> 0x10);
  local_c = (int)*(undefined4 *)(iVar3 + 2);
  uVar6 = (undefined2)((ulong)param_3 >> 0x10);
  uVar4 = (undefined2)param_3;
  local_14 = SYML_0090(local_10,unaff_SS,param_2 & 0xff,param_2 & 0xff,uVar4,uVar6,&local_26,
                       unaff_SS);
  *param_1 = local_1a;
  if ((local_14 == 0x102) || (local_14 == 0x103)) {
    iVar7 = (int)((ulong)*(undefined4 *)(local_c + 0x72) >> 0x10);
    iVar1 = (int)*(undefined4 *)(local_c + 0x72);
    if ((iVar7 != 0 || iVar1 != 0) &&
       (local_12 = LBUFND_034e(local_10,unaff_SS,param_2,uVar4,uVar6,iVar1,iVar7), local_12 == 2)) {
      local_14 = 0xffff;
    }
  }
  if (0x7fff < local_14) {
    if (*(int *)(local_c + 0x74) == 0 && *(int *)(local_c + 0x72) == 0) {
      return 0xfd89;
    }
    uVar2 = DECLIB_27_DEC_84_083e
                      ((undefined2 *)param_1,(int)((ulong)param_1 >> 0x10),param_2,uVar4,uVar6,iVar3
                       ,uVar5);
    if (0x7fff < uVar2) {
      return uVar2;
    }
  }
  *(undefined1 *)(local_c + 6) = 0xff;
  return 2;
}


// ---- DECLIB_27_DEC_84_099a @ 0015:099a

int __stdcall16far DECLIB_27_DEC_84_099a(undefined4 param_1)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  uint uVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  byte local_39;
  undefined1 local_34 [2];
  int local_32;
  undefined2 local_30;
  int local_2e;
  undefined1 local_2c [4];
  int local_28;
  undefined2 uStack_26;
  undefined2 local_24;
  undefined2 local_22;
  undefined2 local_20;
  int local_1e;
  int local_1c;
  undefined2 uStack_1a;
  int local_18;
  undefined2 uStack_16;
  undefined4 local_14;
  int local_10;
  undefined2 uStack_e;
  int local_8;
  undefined2 uStack_6;
  
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  _local_10 = CONCAT22(uVar6,iVar5 + 0x74);
  if (*(int *)(iVar5 + 0x7c) != 0) {
    uStack_1a = (undefined2)((ulong)*(undefined4 *)(iVar5 + 0x74) >> 0x10);
    local_1c = (int)*(undefined4 *)(iVar5 + 0x74);
    local_1e = *(int *)(iVar5 + 0x7c);
    local_20 = *(undefined2 *)(iVar5 + 0x7e);
    *(undefined2 *)(iVar5 + 0x74) = 0;
    *(undefined2 *)(iVar5 + 0x76) = 0;
    *(undefined2 *)(iVar5 + 0x7c) = 0;
    *(undefined2 *)(iVar5 + 0x7e) = 0;
    _local_8 = CONCAT22(uVar6,iVar5 + 0x88);
    uStack_16 = (undefined2)((ulong)*(undefined4 *)(iVar5 + 0x88) >> 0x10);
    local_18 = (int)*(undefined4 *)(iVar5 + 0x88);
    local_22 = *(undefined2 *)(iVar5 + 0x90);
    local_24 = *(undefined2 *)(iVar5 + 0x92);
    *(undefined2 *)(iVar5 + 0x88) = 0;
    *(undefined2 *)(iVar5 + 0x8a) = 0;
    *(undefined2 *)(iVar5 + 0x90) = 0;
    *(undefined2 *)(iVar5 + 0x92) = 0;
    local_39 = 0;
    do {
      uVar7 = uStack_1a;
      if (local_1e - 1U < (uint)local_39) break;
      iVar2 = (uint)local_39 * 0x1a;
      uVar1 = *(undefined4 *)(local_18 + *(int *)(local_1c + iVar2) * 8);
      iVar3 = local_1c;
      UTARI2_0002(*(undefined2 *)(local_1c + iVar2 + 2),(int)uVar1,(int)((ulong)uVar1 >> 0x10));
      _local_28 = CONCAT22(uVar7,iVar3);
      FUN_0015_046e(iVar3,uVar7);
      local_30 = uVar7;
      iVar2 = (uint)local_39 * 0x1a;
      local_2e = *(int *)(iVar3 + 6) * 2 + *(int *)(local_1c + iVar2 + 0x18);
      local_32 = iVar3;
      iVar3 = DECLIB_27_DEC_84_021c
                        (local_2c,unaff_SS,local_2e,local_34,unaff_SS,
                         *(undefined2 *)(local_1c + iVar2 + 4),local_1c + iVar2 + 5,uStack_1a,iVar5,
                         uVar6);
      if (iVar3 == 2) {
        FUN_0015_0514(local_2c._0_2_,local_2c._2_2_,local_2e,(int)_local_28,
                      (int)((ulong)_local_28 >> 0x10),
                      *(undefined2 *)(local_1c + (uint)local_39 * 0x1a + 0x18),iVar5,uVar6);
      }
      if ((iVar3 < 0) && (iVar3 != -0x16d)) {
        DECLIB_27_DEC_84_03ba
                  (*(undefined2 *)((int)_local_8 + 8),(int)*(undefined4 *)(iVar5 + 0x88),
                   (int)((ulong)*(undefined4 *)(iVar5 + 0x88) >> 0x10),
                   (int)*(undefined4 *)(iVar5 + 0x74),
                   (int)((ulong)*(undefined4 *)(iVar5 + 0x74) >> 0x10),iVar5,uVar6);
        *(int *)(iVar5 + 0x88) = local_18;
        *(undefined2 *)(iVar5 + 0x8a) = uStack_16;
        uVar7 = (undefined2)((ulong)_local_8 >> 0x10);
        *(undefined2 *)((int)_local_8 + 8) = local_22;
        *(undefined2 *)((int)_local_8 + 10) = local_24;
        *(int *)(iVar5 + 0x74) = local_1c;
        *(undefined2 *)(iVar5 + 0x76) = uStack_1a;
        uVar7 = (undefined2)((ulong)_local_10 >> 0x10);
        *(int *)((int)_local_10 + 8) = local_1e;
        *(undefined2 *)((int)_local_10 + 10) = local_20;
        uVar4 = DEIDSH_17_JAN_84_037f(iVar5,uVar6);
        if (uVar4 < 0x8000) {
          return iVar3;
        }
        DEHK07_31_OCT_83_0002(uVar4,iVar5,uVar6);
        return iVar3;
      }
      local_14 = *(undefined4 *)(iVar5 + 0x74);
      *(undefined2 *)((int)local_14 + (*(int *)((int)_local_10 + 8) + -1) * 0x1a + 0x16) =
           *(undefined2 *)(local_1c + (uint)local_39 * 0x1a + 0x16);
      local_39 = local_39 + 1;
    } while (local_39 != 0);
    DECLIB_27_DEC_84_03ba(local_22,local_18,uStack_16,local_1c,uStack_1a,iVar5,uVar6);
    uVar4 = DEIDSH_17_JAN_84_037f(iVar5,uVar6);
    if (0x7fff < uVar4) {
      DEHK07_31_OCT_83_0002(uVar4,iVar5,uVar6);
    }
  }
  return 2;
}


