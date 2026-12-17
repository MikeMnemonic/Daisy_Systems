// ---- DEKSTR_09_APR_84_0002 @ 004f:0002

void __stdcall16far DEKSTR_09_APR_84_0002(undefined4 param_1)

{
  uint uVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  uVar1 = FUN_004f_020f((int)param_1,uVar2);
  if (0x7fff < uVar1) {
    DEHK07_31_OCT_83_0002(uVar1,(int)param_1,uVar2);
  }
  return;
}


// ---- FUN_004f_002e @ 004f:002e

int FUN_004f_002e(undefined1 *param_1,uint *param_2,undefined4 param_3)

{
  char *pcVar1;
  uint *puVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  uint *puVar6;
  char *pcVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  bool bVar10;
  
  *param_1 = 0;
  uVar8 = (undefined2)((ulong)param_3 >> 0x10);
  uVar3 = *(undefined4 *)((int)param_3 + 2);
  uVar9 = (undefined2)((ulong)param_2 >> 0x10);
  puVar6 = (uint *)param_2;
  iVar4 = DESCR1_06_MAR_84_00e2(puVar6,uVar9,(int)param_3,uVar8);
  if (-1 < iVar4) {
    if ((*param_2 & 4) == 0) {
      pcVar7 = (char *)((int)uVar3 + 0xa2);
      bVar10 = true;
      iVar4 = 10;
      do {
        iVar5 = iVar4;
        iVar4 = iVar5;
        if (iVar5 == 0) goto LAB_004f_0086;
        do {
          if (iVar4 == 0) break;
          iVar4 = iVar4 + -1;
          puVar2 = puVar6;
          puVar6 = (uint *)((int)puVar6 + 1);
          pcVar1 = pcVar7;
          pcVar7 = pcVar7 + 1;
          bVar10 = *pcVar1 == (char)*puVar2;
        } while (bVar10);
      } while (bVar10);
      iVar5 = iVar5 - iVar4;
LAB_004f_0086:
      if (iVar5 != 0) {
        *param_1 = 0xff;
      }
    }
    iVar4 = 2;
  }
  return iVar4;
}


// ---- FUN_004f_009e @ 004f:009e

int FUN_004f_009e(undefined2 *param_1,undefined1 *param_2,uint *param_3,undefined4 param_4)

{
  undefined1 *puVar1;
  uint *puVar2;
  undefined1 *puVar3;
  undefined4 uVar4;
  uint uVar5;
  undefined1 uVar6;
  int iVar7;
  int iVar8;
  uint *puVar9;
  undefined1 *puVar10;
  undefined1 *puVar11;
  undefined1 *puVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  undefined2 uVar15;
  undefined2 unaff_DS;
  
  uVar4 = *(undefined4 *)((int)param_4 + 2);
  uVar13 = (undefined2)((ulong)uVar4 >> 0x10);
  iVar8 = (int)uVar4;
  puVar10 = (undefined1 *)0xa;
  uVar14 = (undefined2)((ulong)param_2 >> 0x10);
  puVar11 = (undefined1 *)param_2;
  puVar12 = puVar11;
  for (iVar7 = 5; iVar7 != 0; iVar7 = iVar7 + -1) {
    puVar3 = puVar12;
    puVar12 = puVar12 + 1;
    puVar1 = puVar10;
    puVar10 = puVar10 + 1;
    *puVar3 = *puVar1;
  }
  puVar11[6] = 0x2c;
  puVar11[8] = 0x2c;
  puVar11[10] = 0x2c;
  puVar11[0x11] = 0x2c;
  puVar11[0x18] = 0x2c;
  puVar11[0x1f] = 0x2c;
  puVar11[0x26] = 0x97;
  *param_1 = 0x27;
  uVar5 = *param_3 ^ *(uint *)(iVar8 + 0xa2);
  if ((uVar5 & 8) == 0) {
    puVar11[5] = 0x2d;
  }
  else {
    puVar11[5] = 0x5a;
  }
  if ((uVar5 & 0x10) == 0) {
    puVar11[7] = 0x2d;
  }
  else {
    puVar11[7] = 0x47;
  }
  if ((uVar5 & 1) == 0) {
    puVar11[9] = 0x2d;
  }
  else {
    puVar11[9] = 0x56;
  }
  uVar15 = (undefined2)((ulong)param_3 >> 0x10);
  puVar9 = (uint *)param_3;
  uVar6 = (undefined1)(puVar9[1] >> 8);
  iVar7 = UTNTX1_011f(puVar11 + 0xb,uVar14,6,CONCAT11(uVar6,0x30),CONCAT11(uVar6,10),puVar9[1],0);
  if (-1 < iVar7) {
    uVar6 = (undefined1)(puVar9[2] >> 8);
    iVar7 = UTNTX1_011f(puVar11 + 0x12,uVar14,6,CONCAT11(uVar6,0x30),CONCAT11(uVar6,10),puVar9[2],0)
    ;
  }
  if (-1 < iVar7) {
    uVar6 = (undefined1)(puVar9[3] >> 8);
    iVar7 = UTNTX1_011f(puVar11 + 0x19,uVar14,6,CONCAT11(uVar6,0x30),CONCAT11(uVar6,10),puVar9[3],0)
    ;
    if (-1 < iVar7) {
      uVar6 = (undefined1)(puVar9[4] >> 8);
      iVar7 = UTNTX1_011f(puVar11 + 0x20,uVar14,6,CONCAT11(uVar6,0x30),CONCAT11(uVar6,10),puVar9[4],
                          0);
      if (-1 < iVar7) {
        puVar10 = (undefined1 *)(iVar8 + 0xa2);
        for (iVar8 = 10; iVar8 != 0; iVar8 = iVar8 + -1) {
          puVar1 = puVar10;
          puVar10 = puVar10 + 1;
          puVar2 = puVar9;
          puVar9 = (uint *)((int)puVar9 + 1);
          *puVar1 = (char)*puVar2;
        }
        iVar7 = 2;
      }
    }
  }
  return iVar7;
}


// ---- FUN_004f_020f @ 004f:020f

uint FUN_004f_020f(undefined4 param_1)

{
  uint uVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  char local_4d;
  byte local_4c;
  char local_4b;
  char local_4a;
  undefined1 local_49 [39];
  uint local_22;
  int local_20;
  undefined1 local_1e [2];
  undefined1 local_1c [14];
  int local_e;
  undefined2 uStack_c;
  undefined4 local_a;
  undefined4 *local_6;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  local_6 = (undefined4 *)*(undefined4 *)(iVar2 + 0x1a);
  local_a = *(undefined4 *)(iVar2 + 2);
  uVar5 = (undefined2)((ulong)local_a >> 0x10);
  if (*(int *)((int)local_a + 0x9c) == 0 && *(int *)((int)local_a + 0x9a) == 0) {
LAB_004f_038b:
    uVar1 = 2;
  }
  else {
    local_22 = FUN_004f_002e(&local_4a,unaff_SS,local_1c,unaff_SS,iVar2,uVar4);
    if ((int)local_22 < 0) {
LAB_004f_027b:
      if (0x7fff < local_22) {
        return local_22;
      }
      uVar5 = (undefined2)((ulong)local_a >> 0x10);
      iVar3 = (int)local_a;
      local_22 = FILEL_0048(local_1e,unaff_SS,local_49,unaff_SS,iVar3 + 0x9e,uVar5,
                            *(undefined2 *)(iVar3 + 0x9a),*(undefined2 *)(iVar3 + 0x9c),
                            (int)*local_6,(int)((ulong)*local_6 >> 0x10));
      if (-1 < (int)local_22) goto LAB_004f_02b2;
    }
    else {
      if (local_4a == -1) {
        local_22 = FUN_004f_009e(local_1e,unaff_SS,local_49,unaff_SS,local_1c,unaff_SS,iVar2,uVar4);
        goto LAB_004f_027b;
      }
LAB_004f_02b2:
      uStack_c = (undefined2)((ulong)*(undefined4 *)(iVar2 + 0x24) >> 0x10);
      local_e = (int)*(undefined4 *)(iVar2 + 0x24);
      local_20 = *(int *)(local_e + 2);
      local_4c = *(byte *)(local_e + *(int *)(local_e + 4) + 8);
      local_4b = '\0';
      if ((local_20 != 0) && (local_4c < 10)) {
        *(undefined1 *)(local_e + *(int *)(local_e + 4) + 8) = *(undefined1 *)(uint)local_4c;
        local_4b = -1;
      }
      uVar5 = (undefined2)((ulong)local_a >> 0x10);
      iVar3 = (int)local_a;
      local_22 = FILEL_0048(&local_20,unaff_SS,local_e + *(int *)(local_e + 6) + 8,uStack_c,
                            iVar3 + 0x9e,uVar5,*(undefined2 *)(iVar3 + 0x9a),
                            *(undefined2 *)(iVar3 + 0x9c),(int)*local_6,
                            (int)((ulong)*local_6 >> 0x10));
      if (local_22 < 0x8000) {
        if (local_4b == -1) {
          *(byte *)(local_e + *(int *)(local_e + 4) + 8) = local_4c;
        }
        if (((local_4c != 6) &&
            (iVar2 = DECNFG_21_JUN_84_0239(&local_4d,unaff_SS,0x42,0xf,unaff_DS,iVar2,uVar4),
            1 < iVar2)) && (local_4d == -1)) {
          return 2;
        }
        uVar1 = FILEL_0012((int)*local_6,(int)((ulong)*local_6 >> 0x10));
        if (0x7fff < uVar1) {
          return 0xfe17;
        }
        goto LAB_004f_038b;
      }
    }
    uVar1 = 0xfe20;
  }
  return uVar1;
}


// ---- DEKSTR_09_APR_84_0394 @ 004f:0394

int __stdcall16far DEKSTR_09_APR_84_0394(undefined4 param_1)

{
  int iVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  uint local_2a;
  undefined1 local_28 [4];
  undefined1 local_24 [4];
  undefined2 local_20;
  undefined2 local_1e;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  local_1e = (undefined2)((ulong)*(undefined4 *)(iVar2 + 2) >> 0x10);
  local_20 = (undefined2)*(undefined4 *)(iVar2 + 2);
  uVar5 = (undefined2)((ulong)*(undefined4 *)(iVar2 + 0x24) >> 0x10);
  iVar3 = (int)*(undefined4 *)(iVar2 + 0x24);
  local_2a = 0;
  if (*(char *)(iVar3 + 0xd) == 'Z') {
    local_2a = 8;
  }
  if (*(char *)(iVar3 + 0xf) == 'G') {
    local_2a = local_2a | 0x10;
  }
  if (*(char *)(iVar3 + 0x11) == 'V') {
    local_2a = local_2a | 1;
  }
  iVar1 = UTARI2_0026(iVar3 + 8,uVar5,iVar3 + 0x13,uVar5);
  *(int *)(iVar3 + 6) = iVar1;
  *(int *)(iVar3 + 2) = (*(int *)(iVar3 + 4) - iVar1) + 1;
  iVar1 = DEINPT_08_MAY_84_01c8(local_28,unaff_SS,iVar2,uVar4);
  if (-1 < iVar1) {
    iVar1 = UTARI2_0026(iVar3 + 8,uVar5,iVar3 + 0x21,uVar5);
    *(int *)(iVar3 + 6) = iVar1;
    *(int *)(iVar3 + 2) = (*(int *)(iVar3 + 4) - iVar1) + 1;
    iVar1 = DEINPT_08_MAY_84_01c8(local_24,unaff_SS,iVar2,uVar4);
    if (-1 < iVar1) {
      iVar1 = DESCR1_06_MAR_84_022b(&local_2a,unaff_SS,iVar2,uVar4);
      if (iVar1 < 2) {
        if ((iVar1 == -0x213) || (iVar1 == -0x214)) {
          iVar1 = DESCR1_06_MAR_84_0739(&local_2a,unaff_SS,iVar2,uVar4);
        }
      }
      else {
        iVar1 = 2;
      }
    }
  }
  return iVar1;
}


// ---- DEKSTR_09_APR_84_04a8 @ 004f:04a8

void __stdcall16far DEKSTR_09_APR_84_04a8(undefined2 *param_1,undefined4 param_2)

{
  undefined2 uVar1;
  undefined4 uVar2;
  int iVar3;
  undefined2 uVar4;
  
  if (param_1._2_2_ != 0 || (undefined2 *)param_1 != (undefined2 *)0x0) {
    *param_1 = 0;
    ((undefined2 *)param_1)[1] = 0;
    uVar2 = *(undefined4 *)((int)param_2 + 2);
    uVar4 = (undefined2)((ulong)uVar2 >> 0x10);
    iVar3 = (int)uVar2;
    if (*(int *)(iVar3 + 0x9c) != 0 || *(int *)(iVar3 + 0x9a) != 0) {
      uVar1 = *(undefined2 *)(iVar3 + 0xa0);
      *param_1 = *(undefined2 *)(iVar3 + 0x9e);
      ((undefined2 *)param_1)[1] = uVar1;
    }
  }
  return;
}


// ---- DEKSTR_09_APR_84_04ff @ 004f:04ff

void __stdcall16far DEKSTR_09_APR_84_04ff(undefined2 param_1,undefined2 param_2,undefined4 param_3)

{
  uint uVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  
  uVar4 = (undefined2)((ulong)param_3 >> 0x10);
  iVar2 = (int)param_3;
  uVar5 = (undefined2)((ulong)*(undefined4 *)(iVar2 + 2) >> 0x10);
  iVar3 = (int)*(undefined4 *)(iVar2 + 2);
  if (*(int *)(iVar3 + 0x9c) != 0 || *(int *)(iVar3 + 0x9a) != 0) {
    uVar1 = FILEL_005a(param_1,param_2,*(undefined2 *)(iVar3 + 0x9a),*(undefined2 *)(iVar3 + 0x9c),
                       (int)*(undefined4 *)*(undefined4 *)(iVar2 + 0x1a),
                       (int)((ulong)*(undefined4 *)*(undefined4 *)(iVar2 + 0x1a) >> 0x10));
    if (uVar1 < 0x8000) {
      *(undefined2 *)(iVar3 + 0x9e) = param_1;
      *(undefined2 *)(iVar3 + 0xa0) = param_2;
    }
    else {
      DEHK07_31_OCT_83_0002(0xfed4,iVar2,uVar4);
    }
  }
  return;
}


