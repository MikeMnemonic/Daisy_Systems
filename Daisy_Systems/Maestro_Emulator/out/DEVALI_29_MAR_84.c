// ---- FUN_00a3_0002 @ 00a3:0002

undefined2 FUN_00a3_0002(undefined2 param_1,undefined4 param_2,undefined4 param_3)

{
  uint uVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_DS;
  
  uVar5 = (undefined2)((ulong)param_3 >> 0x10);
  uVar3 = (undefined2)param_3;
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  iVar4 = (int)param_2;
  uVar1 = DEVAL3__30_APR_84_011b
                    ((int)*(undefined4 *)(iVar4 + 0xe),
                     (int)((ulong)*(undefined4 *)(iVar4 + 0xe) >> 0x10),
                     (int)*(undefined4 *)(iVar4 + 10),
                     (int)((ulong)*(undefined4 *)(iVar4 + 10) >> 0x10),uVar3,uVar5);
  *(uint *)0x6 = uVar1;
  if (0x7fff < uVar1) {
    DEHK07_31_OCT_83_0002(uVar1,uVar3,uVar5);
  }
  uVar2 = FUN_00a3_135b(iVar4,uVar6,uVar3,uVar5);
  *(undefined2 *)0x6 = uVar2;
  if (*(char *)(iVar4 + 0x1a) == -1) {
    DEDR01_06_JAN_84_0002
              (0,(int)*(undefined4 *)(iVar4 + 2),(int)((ulong)*(undefined4 *)(iVar4 + 2) >> 0x10),
               uVar3,uVar5);
  }
  return *(undefined2 *)0x6;
}


// ---- FUN_00a3_006c @ 00a3:006c

uint FUN_00a3_006c(uint *param_1,undefined4 param_2)

{
  undefined4 uVar1;
  uint uVar2;
  int iVar3;
  int iVar4;
  uint *puVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 unaff_DS;
  undefined2 uVar9;
  
  uVar7 = (undefined2)((ulong)param_2 >> 0x10);
  iVar4 = (int)param_2;
  uVar1 = *(undefined4 *)(iVar4 + 2);
  *(undefined2 *)0x8 = (int)uVar1;
  *(undefined2 *)0xa = (int)((ulong)uVar1 >> 0x10);
  puVar5 = (uint *)param_1;
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  if (((*param_1 & 8) == 0) && ((*param_1 & 0x10) == 0)) {
    puVar5[9] = 0;
    puVar5[10] = 0;
  }
  else {
    uVar2 = FUN_00a3_122e(puVar5,uVar6,iVar4,uVar7);
    *(uint *)0x90 = uVar2;
    if (0x7fff < uVar2) {
      return uVar2;
    }
  }
  *(undefined2 *)0x8e = 2;
  *(undefined2 *)0xc = 0x28;
  if ((*param_1 & 1) != 0) {
    iVar3 = DEVAL2_02_APR_84_0242
                      (0xe,unaff_DS,0xc,unaff_DS,iVar4,uVar7,(int)*(undefined4 *)(puVar5 + 9),
                       (int)((ulong)*(undefined4 *)(puVar5 + 9) >> 0x10));
    *(int *)0x90 = iVar3;
    if (iVar3 < *(int *)0x8e) {
      *(int *)0x8e = iVar3;
    }
    iVar3 = DEVAL1_02_APR_84_0179
                      (0xc,unaff_DS,iVar4,uVar7,(int)*(undefined4 *)(puVar5 + 9),
                       (int)((ulong)*(undefined4 *)(puVar5 + 9) >> 0x10));
    *(int *)0x90 = iVar3;
    if (iVar3 < *(int *)0x8e) {
      *(int *)0x8e = iVar3;
    }
    iVar3 = DEVAL1_02_APR_84_027d
                      (0xc,unaff_DS,iVar4,uVar7,(int)*(undefined4 *)(puVar5 + 9),
                       (int)((ulong)*(undefined4 *)(puVar5 + 9) >> 0x10));
    *(int *)0x90 = iVar3;
    if (iVar3 < *(int *)0x8e) {
      *(int *)0x8e = iVar3;
    }
    iVar3 = DEVAL1_02_APR_84_05b1
                      (0,0,0xc,unaff_DS,iVar4,uVar7,(int)*(undefined4 *)(puVar5 + 9),
                       (int)((ulong)*(undefined4 *)(puVar5 + 9) >> 0x10));
    *(int *)0x90 = iVar3;
    if (iVar3 < *(int *)0x8e) {
      *(int *)0x8e = iVar3;
    }
  }
  if (((*param_1 & 4) != 0) && (-3 < *(int *)0x8e)) {
    uVar2 = DEVAL3__30_APR_84_0002(puVar5 + 7,uVar6,puVar5 + 5,uVar6,iVar4,uVar7);
    *(uint *)0x90 = uVar2;
    if (0x7fff < uVar2) {
      return uVar2;
    }
    iVar3 = DEVAL3__30_APR_84_0166
                      (0xc,unaff_DS,(int)*(undefined4 *)(puVar5 + 7),
                       (int)((ulong)*(undefined4 *)(puVar5 + 7) >> 0x10),iVar4,uVar7,
                       (int)*(undefined4 *)(puVar5 + 9),
                       (int)((ulong)*(undefined4 *)(puVar5 + 9) >> 0x10));
    *(int *)0x90 = iVar3;
    if (iVar3 < *(int *)0x8e) {
      *(int *)0x8e = iVar3;
    }
    uVar8 = DEVAL3__30_APR_84_0226
                      (0xc,unaff_DS,(int)*(undefined4 *)(puVar5 + 7),
                       (int)((ulong)*(undefined4 *)(puVar5 + 7) >> 0x10),
                       (int)*(undefined4 *)(puVar5 + 5),
                       (int)((ulong)*(undefined4 *)(puVar5 + 5) >> 0x10),iVar4,uVar7,
                       (int)*(undefined4 *)(puVar5 + 9),
                       (int)((ulong)*(undefined4 *)(puVar5 + 9) >> 0x10));
    *(undefined2 *)0x90 = uVar8;
    uVar7 = DEVAL3__30_APR_84_011b
                      ((int)*(undefined4 *)(puVar5 + 7),
                       (int)((ulong)*(undefined4 *)(puVar5 + 7) >> 0x10),
                       (int)*(undefined4 *)(puVar5 + 5),
                       (int)((ulong)*(undefined4 *)(puVar5 + 5) >> 0x10),iVar4,uVar7);
    *(undefined2 *)0x90 = uVar7;
  }
  iVar4 = *(int *)0xc;
  *(int *)0xc = 0x28 - iVar4;
  if (0x28 - iVar4 == 0) {
    uVar1 = *(undefined4 *)((int)*(undefined4 *)0x8 + 0x6a);
    uVar7 = OFORMT_015b(0x16,0x1ef,unaff_DS,(int)uVar1,(int)((ulong)uVar1 >> 0x10));
  }
  else {
    if (*(int *)0xc == 0x28) {
      *(undefined1 *)0x1ae = 2;
      *(undefined2 *)0x1af = 0xc;
      *(undefined2 *)0x1b1 = unaff_DS;
      uVar1 = *(undefined4 *)((int)*(undefined4 *)0x8 + 0x6a);
      uVar8 = (undefined2)((ulong)uVar1 >> 0x10);
      uVar6 = (undefined2)uVar1;
      uVar9 = 0x205;
      uVar7 = 0x23;
    }
    else {
      *(undefined1 *)0x1ae = 2;
      *(undefined2 *)0x1af = 0xc;
      *(undefined2 *)0x1b1 = unaff_DS;
      uVar1 = *(undefined4 *)((int)*(undefined4 *)0x8 + 0x6a);
      uVar8 = (undefined2)((ulong)uVar1 >> 0x10);
      uVar6 = (undefined2)uVar1;
      uVar9 = 0x228;
      uVar7 = 0x21;
    }
    uVar7 = OFORMT_08ca(0x1ae,unaff_DS,1,uVar7,uVar9,unaff_DS,uVar6,uVar8);
  }
  *(undefined2 *)0x90 = uVar7;
  if ((*param_1 & 0x10) != 0) {
    uVar7 = FUN_00a3_02ce(0xe);
    *(undefined2 *)0x90 = uVar7;
  }
  if (0x7fff < *(uint *)0x8e) {
    *(undefined2 *)0x8e = 0xfe4c;
  }
  return *(uint *)0x8e;
}


// ---- FUN_00a3_02ce @ 00a3:02ce

undefined2 __cdecl16near
FUN_00a3_02ce(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  uint *puVar1;
  char *pcVar2;
  undefined4 uVar3;
  uint uVar4;
  uint uVar5;
  undefined2 uVar6;
  int iVar7;
  uint *puVar8;
  int iVar9;
  undefined2 uVar10;
  undefined2 unaff_DS;
  bool bVar11;
  
  *(undefined2 *)0x92 = param_1;
  *(undefined2 *)0x94 = param_2;
  *(undefined2 *)0x96 = param_3;
  *(undefined2 *)0x98 = param_4;
  *(undefined2 *)0xa4 = 0;
  *(undefined2 *)0x9e = 0;
  *(undefined2 *)0xa0 = 0;
  *(undefined1 *)0x1e1 = 1;
  do {
    if (8 < *(byte *)0x1e1) break;
    uVar10 = (undefined2)((ulong)*(undefined4 *)0x92 >> 0x10);
    iVar7 = (int)*(undefined4 *)0x92;
    *(int *)0xa4 = *(int *)0xa4 + *(int *)(iVar7 + (uint)*(byte *)0x1e1 * 2 + 8);
    uVar5 = *(uint *)(iVar7 + (uint)*(byte *)0x1e1 * 4 + 0x1a);
    iVar7 = *(int *)(iVar7 + (uint)*(byte *)0x1e1 * 4 + 0x1c);
    puVar1 = (uint *)0x9e;
    uVar4 = *puVar1;
    *puVar1 = *puVar1 + uVar5;
    *(int *)0xa0 = *(int *)0xa0 + iVar7 + (uint)CARRY2(uVar4,uVar5);
    pcVar2 = (char *)0x1e1;
    *pcVar2 = *pcVar2 + '\x01';
  } while (*pcVar2 != '\0');
  *(undefined2 *)0xa2 = 0;
  *(undefined2 *)0x9a = 0;
  *(undefined2 *)0x9c = 0;
  *(undefined1 *)0x1e1 = 1;
  do {
    if (10 < *(byte *)0x1e1) break;
    uVar10 = (undefined2)((ulong)*(undefined4 *)0x92 >> 0x10);
    iVar7 = (int)*(undefined4 *)0x92;
    *(int *)0xa2 = *(int *)0xa2 + *(int *)(iVar7 + (uint)*(byte *)0x1e1 * 2 + 0x3e);
    uVar5 = *(uint *)(iVar7 + (uint)*(byte *)0x1e1 * 4 + 0x54);
    iVar7 = *(int *)(iVar7 + (uint)*(byte *)0x1e1 * 4 + 0x56);
    puVar1 = (uint *)0x9a;
    uVar4 = *puVar1;
    *puVar1 = *puVar1 + uVar5;
    *(int *)0x9c = *(int *)0x9c + iVar7 + (uint)CARRY2(uVar4,uVar5);
    pcVar2 = (char *)0x1e1;
    *pcVar2 = *pcVar2 + '\x01';
  } while (*pcVar2 != '\0');
  *(undefined1 *)0x1b3 = 2;
  uVar3 = *(undefined4 *)0x92;
  *(int *)0x1b4 = (int)uVar3 + 2;
  *(undefined2 *)0x1b6 = (int)((ulong)uVar3 >> 0x10);
  uVar10 = OFORMT_0922(0x1b3,unaff_DS,1,0x30,0x26b);
  *(undefined2 *)0xd2 = uVar10;
  if (*(int *)((int)*(undefined4 *)0x92 + 2) == 0) {
    return 2;
  }
  puVar1 = (uint *)*(undefined4 *)0x92;
  uVar10 = (undefined2)((ulong)puVar1 >> 0x10);
  puVar8 = (uint *)puVar1;
  uVar4 = puVar8[0xe];
  *(uint *)0xb2 = puVar8[0xd];
  *(uint *)0xb4 = uVar4;
  uVar4 = puVar8[1] * 0xe + *(uint *)0x9e;
  iVar7 = *(int *)0xa0 + (uint)CARRY2(puVar8[1] * 0xe,*(uint *)0x9e);
  *(uint *)0xb6 = uVar4;
  *(int *)0xb8 = iVar7;
  uVar5 = *puVar1 + puVar8[0x2a];
  iVar9 = puVar8[0x2b] + (uint)CARRY2(*puVar1,puVar8[0x2a]);
  *(uint *)0xba = uVar5;
  *(int *)0xbc = iVar9;
  *(int *)0xc2 = uVar4 - uVar5;
  *(int *)0xc4 = (iVar7 - iVar9) - (uint)(uVar4 < uVar5);
  uVar4 = *(uint *)0xb2;
  iVar7 = *(int *)0xb4;
  *(int *)0xbe = uVar5 + *(uint *)0xb2;
  *(int *)0xc0 = iVar9 + iVar7 + (uint)CARRY2(uVar5,uVar4);
  LQ_DWORD_DIVIDE_0050();
  uVar10 = LQ_DWORD_DIVIDE_0000();
  *(undefined2 *)0xd0 = uVar10;
  LQ_DWORD_DIVIDE_0050();
  uVar10 = LQ_DWORD_DIVIDE_0000();
  *(undefined2 *)0xce = uVar10;
  *(undefined1 *)0x1b3 = 4;
  uVar3 = *(undefined4 *)0x92;
  *(int *)0x1b4 = (int)uVar3 + 4;
  *(undefined2 *)0x1b6 = (int)((ulong)uVar3 >> 0x10);
  *(undefined1 *)0x1b8 = 2;
  *(undefined2 *)0x1b9 = 0xd0;
  *(undefined2 *)0x1bb = unaff_DS;
  *(undefined1 *)0x1bd = 2;
  *(undefined2 *)0x1be = 0xce;
  *(undefined2 *)0x1c0 = unaff_DS;
  uVar10 = OFORMT_0922(0x1b3,unaff_DS,3,0x45,0x29b);
  *(undefined2 *)0xd2 = uVar10;
  uVar5 = *(int *)((int)*(undefined4 *)0x92 + 2) * 0xe + *(int *)0xa4 * 0x12 + *(int *)0xa2 * 0xe;
  uVar6 = 0;
  *(uint *)0xc6 = uVar5;
  *(undefined2 *)0xc8 = 0;
  uVar4 = *(uint *)0xc2;
  iVar7 = *(int *)0xc4;
  *(int *)0xca = uVar4 - uVar5;
  *(int *)0xcc = iVar7 - (uint)(uVar4 < uVar5);
  LQ_DWORD_DIVIDE_0050();
  uVar10 = LQ_DWORD_DIVIDE_0000();
  *(undefined2 *)0xc6 = uVar10;
  *(undefined2 *)0xc8 = uVar6;
  uVar10 = *(undefined2 *)0xcc;
  LQ_DWORD_DIVIDE_0050();
  uVar6 = LQ_DWORD_DIVIDE_0000();
  *(undefined2 *)0xca = uVar6;
  *(undefined2 *)0xcc = uVar10;
  *(undefined1 *)0x1b3 = 4;
  *(undefined2 *)0x1b4 = 0xc2;
  *(undefined2 *)0x1b6 = unaff_DS;
  *(undefined1 *)0x1b8 = 4;
  *(undefined2 *)0x1b9 = 0xc6;
  *(undefined2 *)0x1bb = unaff_DS;
  *(undefined1 *)0x1bd = 4;
  *(undefined2 *)0x1be = 0xca;
  *(undefined2 *)0x1c0 = unaff_DS;
  *(undefined1 *)0x1c2 = 4;
  *(undefined2 *)0x1c3 = 0xbe;
  *(undefined2 *)0x1c5 = unaff_DS;
  uVar10 = OFORMT_0922(0x1b3,unaff_DS,4,0x5e,0x2e0);
  *(undefined2 *)0xd2 = uVar10;
  uVar10 = (undefined2)((ulong)*(undefined4 *)0x92 >> 0x10);
  iVar7 = (int)*(undefined4 *)0x92;
  bVar11 = false;
  if (*(int *)0xb4 + *(int *)0xb8 + (uint)CARRY2(*(uint *)0xb2,*(uint *)0xb6) == *(int *)(iVar7 + 6)
     ) {
    bVar11 = *(uint *)0xb2 + *(uint *)0xb6 == *(int *)(iVar7 + 4);
  }
  if (bVar11) {
    uVar4 = *(uint *)0x9e - *(uint *)0x9a;
    bVar11 = false;
    if (((*(int *)0xa0 - *(int *)0x9c) - (uint)(*(uint *)0x9e < *(uint *)0x9a)) -
        (uint)(uVar4 < (uint)(*(int *)0xa4 * 0x12)) == *(int *)0xbc) {
      bVar11 = uVar4 + *(int *)0xa4 * -0x12 == *(int *)0xba;
    }
    if (bVar11) goto LAB_00a3_05f3;
  }
  uVar10 = OFORMT_017f(0x22,0x249);
  *(undefined2 *)0xd2 = uVar10;
LAB_00a3_05f3:
  if (*(int *)((int)*(undefined4 *)0x92 + 0x14) == 0) {
    uVar10 = FUN_00a3_0632();
  }
  else {
    uVar10 = (undefined2)((ulong)*(undefined4 *)0x92 >> 0x10);
    iVar7 = (int)*(undefined4 *)0x92;
    if (((*(int *)(iVar7 + 0xc) == 0) && (*(int *)(iVar7 + 0x10) == 0)) &&
       (*(int *)(iVar7 + 0x12) == 0)) {
      uVar10 = FUN_00a3_0941();
    }
    else {
      uVar10 = FUN_00a3_0632();
      *(undefined2 *)0xd2 = uVar10;
      uVar10 = FUN_00a3_0bbd();
    }
  }
  *(undefined2 *)0xd2 = uVar10;
  return 2;
}


// ---- FUN_00a3_0632 @ 00a3:0632

undefined2 __cdecl16near FUN_00a3_0632(void)

{
  char *pcVar1;
  uint *puVar2;
  uint uVar3;
  byte bVar4;
  uint uVar5;
  undefined4 uVar6;
  undefined2 uVar7;
  int iVar8;
  int iVar9;
  undefined2 unaff_DS;
  
  *(undefined2 *)0xa8 = 0;
  uVar6 = *(undefined4 *)0x92;
  *(int *)0x1b9 = (int)uVar6 + 8;
  *(undefined2 *)0x1bb = (int)((ulong)uVar6 >> 0x10);
  uVar6 = *(undefined4 *)0x92;
  *(int *)0x1be = (int)uVar6 + 10;
  *(undefined2 *)0x1c0 = (int)((ulong)uVar6 >> 0x10);
  uVar6 = *(undefined4 *)0x92;
  *(int *)0x1c3 = (int)uVar6 + 0xc;
  *(undefined2 *)0x1c5 = (int)((ulong)uVar6 >> 0x10);
  uVar6 = *(undefined4 *)0x92;
  *(int *)0x1c8 = (int)uVar6 + 0xe;
  *(undefined2 *)0x1ca = (int)((ulong)uVar6 >> 0x10);
  uVar6 = *(undefined4 *)0x92;
  *(int *)0x1cd = (int)uVar6 + 0x10;
  *(undefined2 *)0x1cf = (int)((ulong)uVar6 >> 0x10);
  uVar6 = *(undefined4 *)0x92;
  *(int *)0x1d2 = (int)uVar6 + 0x12;
  *(undefined2 *)0x1d4 = (int)((ulong)uVar6 >> 0x10);
  uVar6 = *(undefined4 *)0x92;
  *(int *)0x1d7 = (int)uVar6 + 0x16;
  *(undefined2 *)0x1d9 = (int)((ulong)uVar6 >> 0x10);
  uVar6 = *(undefined4 *)0x92;
  *(undefined2 *)0x1dc = (int)uVar6;
  *(undefined2 *)0x1de = (int)((ulong)uVar6 >> 0x10);
  uVar7 = OFORMT_017f(0x6a,0x42a,unaff_DS,(int)*(undefined4 *)0x96,
                      (int)((ulong)*(undefined4 *)0x96 >> 0x10));
  *(undefined2 *)0xd2 = uVar7;
  *(undefined1 *)0x1e1 = 0;
  do {
    if (7 < *(byte *)0x1e1) break;
    *(undefined1 *)((uint)*(byte *)0x1e1 * 5 + 0x1b8) = 2;
    *(int *)0xa8 = *(int *)0xa8 + *(int *)((int)*(undefined4 *)0x92 + (uint)*(byte *)0x1e1 * 2 + 8);
    pcVar1 = (char *)0x1e1;
    *pcVar1 = *pcVar1 + '\x01';
  } while (*pcVar1 != '\0');
  *(undefined2 *)0x1b4 = 0xa8;
  *(undefined2 *)0x1b6 = unaff_DS;
  *(undefined1 *)0x1b3 = 2;
  *(undefined1 *)0x1db = 2;
  uVar7 = OFORMT_0922(0x1b3,unaff_DS,8,0x41,0x3a8,unaff_DS,(int)*(undefined4 *)0x96,
                      (int)((ulong)*(undefined4 *)0x96 >> 0x10));
  *(undefined2 *)0xd2 = uVar7;
  *(undefined2 *)0xae = 0;
  *(undefined2 *)0xb0 = 0;
  uVar6 = *(undefined4 *)0x92;
  *(int *)0x1b9 = (int)uVar6 + 0x1a;
  *(undefined2 *)0x1bb = (int)((ulong)uVar6 >> 0x10);
  uVar6 = *(undefined4 *)0x92;
  *(int *)0x1be = (int)uVar6 + 0x1e;
  *(undefined2 *)0x1c0 = (int)((ulong)uVar6 >> 0x10);
  uVar6 = *(undefined4 *)0x92;
  *(int *)0x1c3 = (int)uVar6 + 0x22;
  *(undefined2 *)0x1c5 = (int)((ulong)uVar6 >> 0x10);
  uVar6 = *(undefined4 *)0x92;
  *(int *)0x1c8 = (int)uVar6 + 0x26;
  *(undefined2 *)0x1ca = (int)((ulong)uVar6 >> 0x10);
  uVar6 = *(undefined4 *)0x92;
  *(int *)0x1cd = (int)uVar6 + 0x2a;
  *(undefined2 *)0x1cf = (int)((ulong)uVar6 >> 0x10);
  uVar6 = *(undefined4 *)0x92;
  *(int *)0x1d2 = (int)uVar6 + 0x2e;
  *(undefined2 *)0x1d4 = (int)((ulong)uVar6 >> 0x10);
  uVar6 = *(undefined4 *)0x92;
  *(int *)0x1d7 = (int)uVar6 + 0x36;
  *(undefined2 *)0x1d9 = (int)((ulong)uVar6 >> 0x10);
  uVar6 = *(undefined4 *)0x92;
  *(undefined2 *)0x1dc = (int)uVar6;
  *(undefined2 *)0x1de = (int)((ulong)uVar6 >> 0x10);
  *(undefined1 *)0x1e1 = 0;
  do {
    if (7 < *(byte *)0x1e1) break;
    *(undefined1 *)((uint)*(byte *)0x1e1 * 5 + 0x1b8) = 4;
    uVar7 = (undefined2)((ulong)*(undefined4 *)0x92 >> 0x10);
    iVar9 = (int)*(undefined4 *)0x92;
    uVar5 = *(uint *)(iVar9 + (uint)*(byte *)0x1e1 * 4 + 0x1a);
    iVar9 = *(int *)(iVar9 + (uint)*(byte *)0x1e1 * 4 + 0x1c);
    puVar2 = (uint *)0xae;
    uVar3 = *puVar2;
    *puVar2 = *puVar2 + uVar5;
    *(int *)0xb0 = *(int *)0xb0 + iVar9 + (uint)CARRY2(uVar3,uVar5);
    pcVar1 = (char *)0x1e1;
    *pcVar1 = *pcVar1 + '\x01';
  } while (*pcVar1 != '\0');
  *(undefined2 *)0x1b4 = 0xae;
  *(undefined2 *)0x1b6 = unaff_DS;
  *(undefined1 *)0x1b3 = 4;
  *(undefined1 *)0x1db = 2;
  uVar7 = OFORMT_0922(0x1b3,unaff_DS,8,0x41,0x3e9,unaff_DS,(int)*(undefined4 *)0x96,
                      (int)((ulong)*(undefined4 *)0x96 >> 0x10));
  *(undefined2 *)0xd2 = uVar7;
  *(undefined2 *)0xa6 = 0;
  uVar7 = OFORMT_017f(99,0x345,unaff_DS,(int)*(undefined4 *)0x96,
                      (int)((ulong)*(undefined4 *)0x96 >> 0x10));
  *(undefined2 *)0xd2 = uVar7;
  *(undefined1 *)0x1e0 = 1;
  do {
    if (7 < *(byte *)0x1e0) break;
    bVar4 = *(byte *)((byte)(*(byte *)0x1e0 - 1) + 0x33e);
    *(byte *)0x1e1 = bVar4;
    iVar9 = (uint)bVar4 * 2;
    iVar8 = (uint)*(byte *)0x1e0 * 5;
    uVar6 = *(undefined4 *)0x92;
    *(int *)(iVar8 + 0x1b4) = (int)uVar6 + iVar9 + 0x3e;
    *(undefined2 *)(iVar8 + 0x1b6) = (int)((ulong)uVar6 >> 0x10);
    *(undefined1 *)(iVar8 + 0x1b3) = 2;
    *(int *)0xa6 = *(int *)0xa6 + *(int *)((int)*(undefined4 *)0x92 + iVar9 + 0x3e);
    pcVar1 = (char *)0x1e0;
    *pcVar1 = *pcVar1 + '\x01';
  } while (*pcVar1 != '\0');
  *(undefined2 *)0x1b4 = 0xa6;
  *(undefined2 *)0x1b6 = unaff_DS;
  *(undefined1 *)0x1b3 = 2;
  uVar7 = OFORMT_0922(0x1b3,unaff_DS,8,0x41,0x3a8,unaff_DS,(int)*(undefined4 *)0x96,
                      (int)((ulong)*(undefined4 *)0x96 >> 0x10));
  *(undefined2 *)0xd2 = uVar7;
  *(undefined2 *)0xaa = 0;
  *(undefined2 *)0xac = 0;
  *(undefined1 *)0x1e0 = 1;
  do {
    if (7 < *(byte *)0x1e0) break;
    bVar4 = *(byte *)((byte)(*(byte *)0x1e0 - 1) + 0x33e);
    *(byte *)0x1e1 = bVar4;
    iVar9 = (uint)bVar4 * 4;
    iVar8 = (uint)*(byte *)0x1e0 * 5;
    uVar6 = *(undefined4 *)0x92;
    *(int *)(iVar8 + 0x1b4) = (int)uVar6 + iVar9 + 0x54;
    *(undefined2 *)(iVar8 + 0x1b6) = (int)((ulong)uVar6 >> 0x10);
    *(undefined1 *)(iVar8 + 0x1b3) = 4;
    uVar7 = (undefined2)((ulong)*(undefined4 *)0x92 >> 0x10);
    iVar8 = (int)*(undefined4 *)0x92;
    uVar5 = *(uint *)(iVar8 + iVar9 + 0x54);
    iVar9 = *(int *)(iVar8 + iVar9 + 0x56);
    puVar2 = (uint *)0xaa;
    uVar3 = *puVar2;
    *puVar2 = *puVar2 + uVar5;
    *(int *)0xac = *(int *)0xac + iVar9 + (uint)CARRY2(uVar3,uVar5);
    pcVar1 = (char *)0x1e0;
    *pcVar1 = *pcVar1 + '\x01';
  } while (*pcVar1 != '\0');
  *(undefined2 *)0x1b4 = 0xaa;
  *(undefined2 *)0x1b6 = unaff_DS;
  *(undefined1 *)0x1b3 = 4;
  uVar7 = OFORMT_0922(0x1b3,unaff_DS,8,0x41,0x3e9,unaff_DS,(int)*(undefined4 *)0x96,
                      (int)((ulong)*(undefined4 *)0x96 >> 0x10));
  *(undefined2 *)0xd2 = uVar7;
  return 2;
}


// ---- FUN_00a3_0941 @ 00a3:0941

undefined2 __cdecl16near FUN_00a3_0941(void)

{
  char *pcVar1;
  uint *puVar2;
  uint uVar3;
  byte bVar4;
  uint uVar5;
  undefined4 uVar6;
  undefined2 uVar7;
  int iVar8;
  int iVar9;
  undefined2 unaff_DS;
  
  *(undefined2 *)0xa8 = 0;
  uVar7 = OFORMT_017f(0x4c,0x549,unaff_DS,(int)*(undefined4 *)0x96,
                      (int)((ulong)*(undefined4 *)0x96 >> 0x10));
  *(undefined2 *)0xd2 = uVar7;
  *(undefined1 *)0x1e1 = 1;
  do {
    if (4 < *(byte *)0x1e1) break;
    bVar4 = *(byte *)((byte)(*(byte *)0x1e1 - 1) + 0x499);
    *(byte *)0x1e0 = bVar4;
    iVar8 = (uint)bVar4 * 2;
    iVar9 = (uint)*(byte *)0x1e1 * 5;
    uVar6 = *(undefined4 *)0x92;
    *(int *)(iVar9 + 0x1b4) = (int)uVar6 + iVar8 + 8;
    *(undefined2 *)(iVar9 + 0x1b6) = (int)((ulong)uVar6 >> 0x10);
    *(undefined1 *)(iVar9 + 0x1b3) = 2;
    *(int *)0xa8 = *(int *)0xa8 + *(int *)((int)*(undefined4 *)0x92 + iVar8 + 8);
    pcVar1 = (char *)0x1e1;
    *pcVar1 = *pcVar1 + '\x01';
  } while (*pcVar1 != '\0');
  *(undefined2 *)0x1b4 = 0xa8;
  *(undefined2 *)0x1b6 = unaff_DS;
  *(undefined1 *)0x1b3 = 2;
  uVar6 = *(undefined4 *)0x92;
  *(undefined2 *)0x1cd = (int)uVar6;
  *(undefined2 *)0x1cf = (int)((ulong)uVar6 >> 0x10);
  *(undefined1 *)0x1cc = 2;
  uVar7 = OFORMT_0922(0x1b3,unaff_DS,6,0x30,0x4e9,unaff_DS,(int)*(undefined4 *)0x96,
                      (int)((ulong)*(undefined4 *)0x96 >> 0x10));
  *(undefined2 *)0xd2 = uVar7;
  *(undefined2 *)0xae = 0;
  *(undefined2 *)0xb0 = 0;
  *(undefined1 *)0x1e1 = 1;
  do {
    if (4 < *(byte *)0x1e1) break;
    bVar4 = *(byte *)((byte)(*(byte *)0x1e1 - 1) + 0x499);
    *(byte *)0x1e0 = bVar4;
    iVar8 = (uint)bVar4 * 4;
    iVar9 = (uint)*(byte *)0x1e1 * 5;
    uVar6 = *(undefined4 *)0x92;
    *(int *)(iVar9 + 0x1b4) = (int)uVar6 + iVar8 + 0x1a;
    *(undefined2 *)(iVar9 + 0x1b6) = (int)((ulong)uVar6 >> 0x10);
    *(undefined1 *)(iVar9 + 0x1b3) = 4;
    uVar7 = (undefined2)((ulong)*(undefined4 *)0x92 >> 0x10);
    iVar9 = (int)*(undefined4 *)0x92;
    uVar5 = *(uint *)(iVar9 + iVar8 + 0x1a);
    iVar8 = *(int *)(iVar9 + iVar8 + 0x1c);
    puVar2 = (uint *)0xae;
    uVar3 = *puVar2;
    *puVar2 = *puVar2 + uVar5;
    *(int *)0xb0 = *(int *)0xb0 + iVar8 + (uint)CARRY2(uVar3,uVar5);
    pcVar1 = (char *)0x1e1;
    *pcVar1 = *pcVar1 + '\x01';
  } while (*pcVar1 != '\0');
  *(undefined2 *)0x1b4 = 0xae;
  *(undefined2 *)0x1b6 = unaff_DS;
  *(undefined1 *)0x1b3 = 4;
  uVar6 = *(undefined4 *)0x92;
  *(undefined2 *)0x1cd = (int)uVar6;
  *(undefined2 *)0x1cf = (int)((ulong)uVar6 >> 0x10);
  *(undefined1 *)0x1cc = 2;
  uVar7 = OFORMT_0922(0x1b3,unaff_DS,6,0x30,0x519,unaff_DS,(int)*(undefined4 *)0x96,
                      (int)((ulong)*(undefined4 *)0x96 >> 0x10));
  *(undefined2 *)0xd2 = uVar7;
  *(undefined2 *)0xa6 = 0;
  uVar7 = OFORMT_017f(0x4c,0x49d,unaff_DS,(int)*(undefined4 *)0x96,
                      (int)((ulong)*(undefined4 *)0x96 >> 0x10));
  *(undefined2 *)0xd2 = uVar7;
  *(undefined1 *)0x1e0 = 1;
  do {
    if (5 < *(byte *)0x1e0) break;
    bVar4 = *(byte *)((byte)(*(byte *)0x1e0 - 1) + 0x494);
    *(byte *)0x1e1 = bVar4;
    iVar8 = (uint)bVar4 * 2;
    iVar9 = (uint)*(byte *)0x1e0 * 5;
    uVar6 = *(undefined4 *)0x92;
    *(int *)(iVar9 + 0x1b4) = (int)uVar6 + iVar8 + 0x3e;
    *(undefined2 *)(iVar9 + 0x1b6) = (int)((ulong)uVar6 >> 0x10);
    *(undefined1 *)(iVar9 + 0x1b3) = 2;
    *(int *)0xa6 = *(int *)0xa6 + *(int *)((int)*(undefined4 *)0x92 + iVar8 + 0x3e);
    pcVar1 = (char *)0x1e0;
    *pcVar1 = *pcVar1 + '\x01';
  } while (*pcVar1 != '\0');
  *(undefined2 *)0x1b4 = 0xa6;
  *(undefined2 *)0x1b6 = unaff_DS;
  *(undefined1 *)0x1b3 = 2;
  uVar7 = OFORMT_0922(0x1b3,unaff_DS,6,0x30,0x4e9,unaff_DS,(int)*(undefined4 *)0x96,
                      (int)((ulong)*(undefined4 *)0x96 >> 0x10));
  *(undefined2 *)0xd2 = uVar7;
  *(undefined2 *)0xaa = 0;
  *(undefined2 *)0xac = 0;
  *(undefined1 *)0x1e0 = 1;
  do {
    if (5 < *(byte *)0x1e0) break;
    bVar4 = *(byte *)((byte)(*(byte *)0x1e0 - 1) + 0x494);
    *(byte *)0x1e1 = bVar4;
    iVar8 = (uint)bVar4 * 4;
    iVar9 = (uint)*(byte *)0x1e0 * 5;
    uVar6 = *(undefined4 *)0x92;
    *(int *)(iVar9 + 0x1b4) = (int)uVar6 + iVar8 + 0x54;
    *(undefined2 *)(iVar9 + 0x1b6) = (int)((ulong)uVar6 >> 0x10);
    *(undefined1 *)(iVar9 + 0x1b3) = 4;
    uVar7 = (undefined2)((ulong)*(undefined4 *)0x92 >> 0x10);
    iVar9 = (int)*(undefined4 *)0x92;
    uVar5 = *(uint *)(iVar9 + iVar8 + 0x54);
    iVar8 = *(int *)(iVar9 + iVar8 + 0x56);
    puVar2 = (uint *)0xaa;
    uVar3 = *puVar2;
    *puVar2 = *puVar2 + uVar5;
    *(int *)0xac = *(int *)0xac + iVar8 + (uint)CARRY2(uVar3,uVar5);
    pcVar1 = (char *)0x1e0;
    *pcVar1 = *pcVar1 + '\x01';
  } while (*pcVar1 != '\0');
  *(undefined2 *)0x1b4 = 0xaa;
  *(undefined2 *)0x1b6 = unaff_DS;
  *(undefined1 *)0x1b3 = 4;
  uVar7 = OFORMT_0922(0x1b3,unaff_DS,6,0x30,0x519,unaff_DS,(int)*(undefined4 *)0x96,
                      (int)((ulong)*(undefined4 *)0x96 >> 0x10));
  *(undefined2 *)0xd2 = uVar7;
  return 2;
}


// ---- FUN_00a3_0bbd @ 00a3:0bbd

undefined2 __cdecl16near FUN_00a3_0bbd(void)

{
  uint uVar1;
  uint uVar2;
  int iVar3;
  undefined4 uVar4;
  undefined2 uVar5;
  int iVar6;
  int iVar7;
  undefined2 unaff_DS;
  
  uVar5 = OFORMT_017f(0x26,0x642,unaff_DS,(int)*(undefined4 *)0x96,
                      (int)((ulong)*(undefined4 *)0x96 >> 0x10));
  *(undefined2 *)0xd2 = uVar5;
  uVar5 = (undefined2)((ulong)*(undefined4 *)0x92 >> 0x10);
  iVar6 = (int)*(undefined4 *)0x92 + 0x14;
  *(int *)0x1b9 = iVar6;
  *(undefined2 *)0x1bb = uVar5;
  *(undefined1 *)0x1b8 = 2;
  *(int *)0x1b4 = iVar6;
  *(undefined2 *)0x1b6 = uVar5;
  *(undefined1 *)0x1b3 = 2;
  uVar5 = OFORMT_0922(0x1b3,unaff_DS,2,0x1c,0x60a,unaff_DS,(int)*(undefined4 *)0x96,
                      (int)((ulong)*(undefined4 *)0x96 >> 0x10));
  *(undefined2 *)0xd2 = uVar5;
  uVar5 = (undefined2)((ulong)*(undefined4 *)0x92 >> 0x10);
  iVar6 = (int)*(undefined4 *)0x92 + 0x32;
  *(int *)0x1b9 = iVar6;
  *(undefined2 *)0x1bb = uVar5;
  *(undefined1 *)0x1b8 = 4;
  *(int *)0x1b4 = iVar6;
  *(undefined2 *)0x1b6 = uVar5;
  *(undefined1 *)0x1b3 = 4;
  uVar5 = OFORMT_0922(0x1b3,unaff_DS,2,0x1c,0x626,unaff_DS,(int)*(undefined4 *)0x96,
                      (int)((ulong)*(undefined4 *)0x96 >> 0x10));
  *(undefined2 *)0xd2 = uVar5;
  uVar5 = OFORMT_017f(0x31,0x597,unaff_DS,(int)*(undefined4 *)0x96,
                      (int)((ulong)*(undefined4 *)0x96 >> 0x10));
  *(undefined2 *)0xd2 = uVar5;
  uVar4 = *(undefined4 *)0x92;
  *(int *)0x1b9 = (int)uVar4 + 0x52;
  *(undefined2 *)0x1bb = (int)((ulong)uVar4 >> 0x10);
  *(undefined1 *)0x1b8 = 2;
  uVar4 = *(undefined4 *)0x92;
  *(int *)0x1be = (int)uVar4 + 0x50;
  *(undefined2 *)0x1c0 = (int)((ulong)uVar4 >> 0x10);
  *(undefined1 *)0x1bd = 2;
  uVar5 = (undefined2)((ulong)*(undefined4 *)0x92 >> 0x10);
  iVar6 = (int)*(undefined4 *)0x92;
  *(int *)0xa6 = *(int *)(iVar6 + 0x52) + *(int *)(iVar6 + 0x50);
  *(undefined2 *)0x1b4 = 0xa6;
  *(undefined2 *)0x1b6 = unaff_DS;
  *(undefined1 *)0x1b3 = 2;
  uVar5 = OFORMT_0922(0x1b3,unaff_DS,3,0x21,0x5c8,unaff_DS,(int)*(undefined4 *)0x96,
                      (int)((ulong)*(undefined4 *)0x96 >> 0x10));
  *(undefined2 *)0xd2 = uVar5;
  uVar4 = *(undefined4 *)0x92;
  *(int *)0x1b9 = (int)uVar4 + 0x7c;
  *(undefined2 *)0x1bb = (int)((ulong)uVar4 >> 0x10);
  *(undefined1 *)0x1b8 = 4;
  uVar4 = *(undefined4 *)0x92;
  *(int *)0x1b9 = (int)uVar4 + 0x78;
  *(undefined2 *)0x1bb = (int)((ulong)uVar4 >> 0x10);
  *(undefined1 *)0x1b8 = 4;
  uVar5 = (undefined2)((ulong)*(undefined4 *)0x92 >> 0x10);
  iVar7 = (int)*(undefined4 *)0x92;
  uVar1 = *(uint *)(iVar7 + 0x7c);
  iVar6 = *(int *)(iVar7 + 0x7e);
  uVar2 = *(uint *)(iVar7 + 0x78);
  iVar3 = *(int *)(iVar7 + 0x7a);
  *(int *)0xaa = uVar1 + *(uint *)(iVar7 + 0x78);
  *(int *)0xac = iVar6 + iVar3 + (uint)CARRY2(uVar1,uVar2);
  *(undefined2 *)0x1b4 = 0xaa;
  *(undefined2 *)0x1b6 = unaff_DS;
  *(undefined1 *)0x1b3 = 4;
  uVar5 = OFORMT_0922(0x1b3,unaff_DS,3,0x21,0x5e9,unaff_DS,(int)*(undefined4 *)0x96,
                      (int)((ulong)*(undefined4 *)0x96 >> 0x10));
  *(undefined2 *)0xd2 = uVar5;
  uVar5 = OFORMT_017f(0x39,0x668,unaff_DS,(int)*(undefined4 *)0x96,
                      (int)((ulong)*(undefined4 *)0x96 >> 0x10));
  *(undefined2 *)0xd2 = uVar5;
  return 2;
}


// ---- FUN_00a3_0d59 @ 00a3:0d59

undefined2 FUN_00a3_0d59(uint *param_1,undefined4 param_2)

{
  undefined2 uVar1;
  uint uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 unaff_DS;
  undefined2 uVar5;
  
  *param_1 = *param_1 & 7;
  uVar3 = (undefined2)param_2;
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  if (*param_1 != 0) {
    uVar1 = FUN_00a3_006c((uint *)param_1,uVar5,uVar3,uVar4);
    *(undefined2 *)0xda = uVar1;
  }
  uVar2 = FUN_00a3_0002(*(undefined2 *)0xd8,(uint *)param_1,uVar5,uVar3,uVar4);
  *(uint *)0xda = uVar2;
  if (0x7fff < uVar2) {
    DEHK07_31_OCT_83_0002(uVar2,uVar3,uVar4);
  }
  return *(undefined2 *)0xda;
}


// ---- FUN_00a3_0da1 @ 00a3:0da1

undefined2 FUN_00a3_0da1(uint *param_1,undefined4 param_2)

{
  undefined4 uVar1;
  undefined2 uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_DS;
  
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  iVar3 = (int)param_2;
  uVar1 = *(undefined4 *)(iVar3 + 2);
  *(undefined2 *)0xdc = (int)uVar1;
  *(undefined2 *)0xde = (int)((ulong)uVar1 >> 0x10);
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  if ((*param_1 & 7) == 0) {
    uVar1 = *(undefined4 *)((int)*(undefined4 *)0xdc + 0x6a);
    uVar2 = OFORMT_017f(0x28,0x6a1,unaff_DS,(int)uVar1,(int)((ulong)uVar1 >> 0x10));
    *(undefined2 *)0xe0 = uVar2;
    uVar4 = FUN_00a3_135b((uint *)param_1,uVar5,iVar3,uVar4);
    *(undefined2 *)0xe0 = uVar4;
  }
  else {
    uVar4 = FUN_00a3_006c((uint *)param_1,uVar5,iVar3,uVar4);
    *(undefined2 *)0xe0 = uVar4;
    *param_1 = 0x18;
  }
  return 2;
}


// ---- FUN_00a3_0e08 @ 00a3:0e08

void FUN_00a3_0e08(undefined4 param_1,undefined4 param_2)

{
  undefined2 uVar1;
  undefined2 unaff_DS;
  
  uVar1 = FUN_00a3_0002(*(undefined2 *)0xe2,(int)param_1,(int)((ulong)param_1 >> 0x10),(int)param_2,
                        (int)((ulong)param_2 >> 0x10));
  *(undefined2 *)0xe4 = uVar1;
  return;
}


// ---- FUN_00a3_0e23 @ 00a3:0e23

undefined2 FUN_00a3_0e23(void)

{
  SYSL_0000();
  return 0xfe70;
}


// ---- FUN_00a3_0e32 @ 00a3:0e32

int FUN_00a3_0e32(undefined4 param_1,undefined4 param_2)

{
  undefined4 uVar1;
  uint uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  int iVar7;
  undefined2 uVar8;
  undefined2 unaff_DS;
  
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  iVar3 = (int)param_2;
  iVar7 = (int)((ulong)*(undefined4 *)(iVar3 + 0x24) >> 0x10);
  iVar4 = (int)*(undefined4 *)(iVar3 + 0x24);
  *(int *)0xe6 = iVar4;
  *(int *)0xe8 = iVar7;
  iVar5 = *(int *)(iVar4 + 2);
  *(int *)0xea = iVar5;
  if (iVar5 == 0) {
    SYSL_0000();
    uVar8 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 2) >> 0x10);
    iVar5 = (int)*(undefined4 *)(iVar3 + 2);
    *(int *)0xf0 = iVar5;
    *(undefined2 *)0xf2 = uVar8;
    uVar1 = *(undefined4 *)(iVar5 + 0x6a);
    uVar6 = OFORMT_017f(0x24,0x6c9,unaff_DS,(int)uVar1,(int)((ulong)uVar1 >> 0x10));
    *(undefined2 *)0xf4 = uVar6;
    iVar5 = 2;
  }
  else {
    CMDL_0000();
    *(int *)0xf0 = iVar4;
    *(int *)0xf2 = iVar7;
    if (iVar7 == 0 && iVar4 == 0) {
      iVar5 = -0x1eb;
    }
    else {
      uVar8 = (undefined2)((ulong)param_1 >> 0x10);
      iVar5 = FUN_00a3_135b((int)param_1,uVar8,iVar3,uVar6);
      *(int *)0xf4 = iVar5;
      if (-1 < iVar5) {
        DEHK08_12_JUL_83_0002((int)*(undefined4 *)0xe6,(int)((ulong)*(undefined4 *)0xe6 >> 0x10));
        uVar6 = (undefined2)((ulong)*(undefined4 *)0xe6 >> 0x10);
        iVar5 = (int)*(undefined4 *)0xe6;
        uVar2 = UTPORT_0177((int)param_1 + 0x16,uVar8,2,(int)*(undefined4 *)0xf0,
                            (int)((ulong)*(undefined4 *)0xf0 >> 0x10),*(undefined2 *)0xea,
                            iVar5 + *(int *)(iVar5 + 6) + 8,uVar6);
        *(uint *)0xf4 = uVar2;
        if (uVar2 < 0x8000) {
          iVar5 = *(int *)0xf4;
        }
        else {
          iVar5 = -0x1ea;
        }
      }
    }
  }
  return iVar5;
}


// ---- FUN_00a3_0ef5 @ 00a3:0ef5

undefined2 FUN_00a3_0ef5(undefined4 param_1,undefined4 param_2)

{
  char cVar1;
  undefined4 uVar2;
  uint uVar3;
  undefined2 uVar4;
  int iVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 unaff_DS;
  
  uVar7 = (undefined2)((ulong)param_2 >> 0x10);
  iVar5 = (int)param_2;
  uVar2 = *(undefined4 *)(iVar5 + 2);
  *(undefined2 *)0xf6 = (int)uVar2;
  *(undefined2 *)0xf8 = (int)((ulong)uVar2 >> 0x10);
  uVar2 = *(undefined4 *)(iVar5 + 0x24);
  *(undefined2 *)0xfa = (int)uVar2;
  *(undefined2 *)0xfc = (int)((ulong)uVar2 >> 0x10);
  cVar1 = *(char *)((int)*(undefined4 *)0xf6 + 0x28);
  *(char *)0x1e2 = cVar1;
  if (cVar1 == '\x05') {
    uVar8 = (undefined2)((ulong)*(undefined4 *)0xfa >> 0x10);
    iVar6 = (int)*(undefined4 *)0xfa;
    iVar6 = UTNTX1_0002(0x106,unaff_DS,iVar6 + *(int *)(iVar6 + 6) + 8,uVar8,
                        *(undefined2 *)(iVar6 + 2));
    if (-1 < iVar6) goto LAB_00a3_0f44;
LAB_00a3_0f7e:
    uVar7 = 0xfedb;
  }
  else {
LAB_00a3_0f44:
    uVar3 = DEFI22_08_MAY_84_0267
                      (0x1ff,0x102,unaff_DS,0xfe,unaff_DS,0,0,*(undefined2 *)0x1e2,
                       (int)*(undefined4 *)0xf6 + 0x20,(int)((ulong)*(undefined4 *)0xf6 >> 0x10),
                       iVar5,uVar7);
    *(uint *)0x110 = uVar3;
    iVar6 = (int)param_1;
    uVar8 = (undefined2)((ulong)param_1 >> 0x10);
    if (uVar3 < 0x8000) {
      uVar4 = FUN_00a3_135b(iVar6,uVar8,iVar5,uVar7);
      *(undefined2 *)0x110 = uVar4;
      if (*(char *)(iVar6 + 0x1a) == -1) {
        DEDR01_06_JAN_84_0002
                  (0,(int)*(undefined4 *)(iVar6 + 2),
                   (int)((ulong)*(undefined4 *)(iVar6 + 2) >> 0x10),iVar5,uVar7);
      }
      uVar2 = *(undefined4 *)0x102;
      *(undefined2 *)(iVar6 + 6) = (int)uVar2;
      *(undefined2 *)(iVar6 + 8) = (int)((ulong)uVar2 >> 0x10);
      uVar9 = (undefined2)((ulong)*(undefined4 *)0xfe >> 0x10);
      uVar4 = (undefined2)*(undefined4 *)0xfe;
      *(undefined2 *)(iVar6 + 2) = uVar4;
      *(undefined2 *)(iVar6 + 4) = uVar9;
      DEDR01_06_JAN_84_0002(0x4000,uVar4,uVar9,iVar5,uVar7);
      *(undefined1 *)(iVar6 + 0x1a) = 0xff;
      *(undefined1 *)(iVar6 + 0x1b) = 0xff;
      *(undefined1 *)0x1e3 = 4;
      *(undefined1 *)0x1e8 = 4;
      *(int *)0x1e4 = iVar6 + 6;
      *(undefined2 *)0x1e6 = uVar8;
      *(int *)0x1e9 = iVar6 + 2;
      *(undefined2 *)0x1eb = uVar8;
    }
    else {
      if (*(char *)0x1e2 != '\0') goto LAB_00a3_0f7e;
      *(undefined2 *)(iVar6 + 2) = 0;
      *(undefined2 *)(iVar6 + 4) = 0;
      *(undefined2 *)(iVar6 + 6) = 0;
      *(undefined2 *)(iVar6 + 8) = 0;
      *(undefined1 *)(iVar6 + 0x1a) = 0;
    }
    uVar7 = 2;
  }
  return uVar7;
}


// ---- FUN_00a3_103c @ 00a3:103c

undefined2 FUN_00a3_103c(uint *param_1,undefined4 param_2)

{
  char *pcVar1;
  char *pcVar2;
  undefined4 uVar3;
  uint uVar4;
  int iVar5;
  int iVar6;
  char *pcVar7;
  char *pcVar8;
  undefined2 uVar9;
  undefined2 unaff_DS;
  undefined1 in_ZF;
  bool bVar10;
  
  uVar9 = (undefined2)((ulong)param_2 >> 0x10);
  uVar3 = *(undefined4 *)((int)param_2 + 0x24);
  *(undefined2 *)0x11c = (int)uVar3;
  *(undefined2 *)0x11e = (int)((ulong)uVar3 >> 0x10);
  uVar3 = *(undefined4 *)((int)param_2 + 2);
  *(undefined2 *)0x120 = (int)uVar3;
  *(undefined2 *)0x122 = (int)((ulong)uVar3 >> 0x10);
  DEHK08_12_JUL_83_0002((int)*(undefined4 *)0x11c,(int)((ulong)*(undefined4 *)0x11c >> 0x10));
  uVar9 = (undefined2)((ulong)*(undefined4 *)0x11c >> 0x10);
  iVar6 = (int)*(undefined4 *)0x11c;
  pcVar7 = (char *)(iVar6 + *(int *)(iVar6 + 6) + 8);
  pcVar8 = (char *)0x7a9;
  iVar6 = 1;
  do {
    iVar5 = iVar6;
    iVar6 = iVar5;
    if (iVar5 == 0) goto LAB_00a3_1088;
    do {
      if (iVar6 == 0) break;
      iVar6 = iVar6 + -1;
      pcVar2 = pcVar8;
      pcVar8 = pcVar8 + 1;
      pcVar1 = pcVar7;
      pcVar7 = pcVar7 + 1;
      in_ZF = *pcVar1 == *pcVar2;
    } while ((bool)in_ZF);
  } while ((bool)in_ZF);
  iVar5 = iVar5 - iVar6;
LAB_00a3_1088:
  bVar10 = iVar5 == 0;
  if (bVar10) {
    *param_1 = *param_1 | 4;
  }
  else {
    uVar9 = (undefined2)((ulong)*(undefined4 *)0x11c >> 0x10);
    iVar6 = (int)*(undefined4 *)0x11c;
    pcVar7 = (char *)(iVar6 + *(int *)(iVar6 + 6) + 8);
    pcVar8 = (char *)0x7aa;
    iVar6 = 1;
    do {
      iVar5 = iVar6;
      iVar6 = iVar5;
      if (iVar5 == 0) goto LAB_00a3_10bb;
      do {
        if (iVar6 == 0) break;
        iVar6 = iVar6 + -1;
        pcVar2 = pcVar8;
        pcVar8 = pcVar8 + 1;
        pcVar1 = pcVar7;
        pcVar7 = pcVar7 + 1;
        bVar10 = *pcVar1 == *pcVar2;
      } while (bVar10);
    } while (bVar10);
    iVar5 = iVar5 - iVar6;
LAB_00a3_10bb:
    if (iVar5 == 0) {
      *param_1 = *param_1 | 2;
    }
    else {
      uVar9 = (undefined2)((ulong)*(undefined4 *)0x11c >> 0x10);
      iVar6 = (int)*(undefined4 *)0x11c;
      pcVar7 = (char *)(iVar6 + *(int *)(iVar6 + 6) + 8);
      pcVar8 = (char *)0x7ab;
      bVar10 = false;
      iVar6 = 1;
      do {
        iVar5 = iVar6;
        iVar6 = iVar5;
        if (iVar5 == 0) goto LAB_00a3_10ee;
        do {
          if (iVar6 == 0) break;
          iVar6 = iVar6 + -1;
          pcVar2 = pcVar8;
          pcVar8 = pcVar8 + 1;
          pcVar1 = pcVar7;
          pcVar7 = pcVar7 + 1;
          bVar10 = *pcVar1 == *pcVar2;
        } while (bVar10);
      } while (bVar10);
      iVar5 = iVar5 - iVar6;
LAB_00a3_10ee:
      if (iVar5 == 0) {
        *param_1 = *param_1 | 1;
      }
      else {
        uVar9 = (undefined2)((ulong)*(undefined4 *)0x11c >> 0x10);
        iVar6 = (int)*(undefined4 *)0x11c;
        pcVar7 = (char *)(iVar6 + *(int *)(iVar6 + 6) + 8);
        pcVar8 = (char *)0x7ac;
        bVar10 = false;
        iVar6 = 1;
        do {
          iVar5 = iVar6;
          iVar6 = iVar5;
          if (iVar5 == 0) goto LAB_00a3_1121;
          do {
            if (iVar6 == 0) break;
            iVar6 = iVar6 + -1;
            pcVar2 = pcVar8;
            pcVar8 = pcVar8 + 1;
            pcVar1 = pcVar7;
            pcVar7 = pcVar7 + 1;
            bVar10 = *pcVar1 == *pcVar2;
          } while (bVar10);
        } while (bVar10);
        iVar5 = iVar5 - iVar6;
LAB_00a3_1121:
        if (iVar5 == 0) {
          *param_1 = 0x1f;
        }
        else {
          uVar9 = (undefined2)((ulong)*(undefined4 *)0x11c >> 0x10);
          iVar6 = (int)*(undefined4 *)0x11c;
          pcVar7 = (char *)(iVar6 + *(int *)(iVar6 + 6) + 8);
          pcVar8 = (char *)0x7ad;
          bVar10 = false;
          iVar6 = 1;
          do {
            iVar5 = iVar6;
            iVar6 = iVar5;
            if (iVar5 == 0) goto LAB_00a3_1154;
            do {
              if (iVar6 == 0) break;
              iVar6 = iVar6 + -1;
              pcVar2 = pcVar8;
              pcVar8 = pcVar8 + 1;
              pcVar1 = pcVar7;
              pcVar7 = pcVar7 + 1;
              bVar10 = *pcVar1 == *pcVar2;
            } while (bVar10);
          } while (bVar10);
          iVar5 = iVar5 - iVar6;
LAB_00a3_1154:
          if (iVar5 != 0) {
            SYSL_0000();
            uVar3 = *(undefined4 *)((int)*(undefined4 *)0x120 + 0x6a);
            uVar4 = GIOL_002d(0x748,unaff_DS,0x124,unaff_DS,0x61,(int)uVar3,
                              (int)((ulong)uVar3 >> 0x10));
            *(uint *)0x11a = uVar4;
            if (0x7fff < uVar4) {
              return 0xfeb2;
            }
          }
          *param_1 = 0x18;
        }
      }
    }
  }
  bVar10 = (*param_1 & 7) == 0;
  if (!bVar10) {
    uVar3 = *(undefined4 *)((int)*(undefined4 *)0x120 + 0x6a);
    uVar9 = OFORMT_015b(0x13,0x6ed,unaff_DS,(int)uVar3,(int)((ulong)uVar3 >> 0x10));
    *(undefined2 *)0x11a = uVar9;
    if ((*param_1 & 1) != 0) {
      uVar3 = *(undefined4 *)((int)*(undefined4 *)0x120 + 0x6a);
      uVar9 = OFORMT_015b(0x13,0x700,unaff_DS,(int)uVar3,(int)((ulong)uVar3 >> 0x10));
      *(undefined2 *)0x11a = uVar9;
    }
    if ((*param_1 & 2) != 0) {
      uVar3 = *(undefined4 *)((int)*(undefined4 *)0x120 + 0x6a);
      uVar9 = OFORMT_015b(0x17,0x713,unaff_DS,(int)uVar3,(int)((ulong)uVar3 >> 0x10));
      *(undefined2 *)0x11a = uVar9;
    }
    bVar10 = (*param_1 & 4) == 0;
  }
  if (!bVar10) {
    uVar3 = *(undefined4 *)((int)*(undefined4 *)0x120 + 0x6a);
    uVar9 = OFORMT_015b(0x1e,0x72a,unaff_DS,(int)uVar3,(int)((ulong)uVar3 >> 0x10));
    *(undefined2 *)0x11a = uVar9;
  }
  return 2;
}


// ---- FUN_00a3_122e @ 00a3:122e

int FUN_00a3_122e(undefined4 param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  undefined1 *puVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 unaff_DS;
  
  uVar8 = (undefined2)((ulong)param_2 >> 0x10);
  iVar5 = (int)param_2;
  uVar2 = *(undefined4 *)(iVar5 + 2);
  *(undefined2 *)0x12a = (int)uVar2;
  *(undefined2 *)0x12c = (int)((ulong)uVar2 >> 0x10);
  uVar9 = (undefined2)((ulong)param_1 >> 0x10);
  iVar6 = (int)param_1;
  if (*(int *)(iVar6 + 0x18) == 0 && *(int *)(iVar6 + 0x16) == 0) {
    uVar3 = CMDL_0012(iVar6 + 0x16,uVar9,3);
    *(uint *)0x12e = uVar3;
    if (0x7fff < uVar3) {
      return -0x1eb;
    }
  }
  if (*(int *)(iVar6 + 0x14) == 0 && *(int *)(iVar6 + 0x12) == 0) {
    uVar3 = DESCR1_06_MAR_84_00e2
                      ((int)*(undefined4 *)0x12a + 0xa2,(int)((ulong)*(undefined4 *)0x12a >> 0x10),
                       iVar5,uVar8);
    *(uint *)0x12e = uVar3;
    if (0x7fff < uVar3) {
      DEHK07_31_OCT_83_0002(uVar3,iVar5,uVar8);
    }
    iVar4 = DESCR2_12_JAN_84_028a
                      (0x1ed,unaff_DS,(int)*(undefined4 *)(iVar6 + 0x16),
                       (int)((ulong)*(undefined4 *)(iVar6 + 0x16) >> 0x10),iVar5,uVar8);
    *(int *)0x12e = iVar4;
    if (iVar4 < 0) {
      return iVar4;
    }
    if (*(char *)0x1ed == -1) {
      iVar4 = DESCR1_06_MAR_84_040b(0,unaff_DS,iVar5,uVar8);
      *(int *)0x12e = iVar4;
      if (iVar4 < 0) {
        return iVar4;
      }
      iVar4 = DESCR2_12_JAN_84_0002(iVar6 + 0x12,uVar9,iVar5,uVar8);
      *(int *)0x12e = iVar4;
      if (iVar4 < 0) {
        return -0x14c;
      }
      *(undefined1 *)(iVar6 + 0x1b) = 0;
    }
    else {
      puVar7 = (undefined1 *)0x0;
      for (iVar4 = 6; iVar4 != 0; iVar4 = iVar4 + -1) {
        puVar1 = puVar7;
        puVar7 = puVar7 + 1;
        *puVar1 = 0;
      }
      uVar3 = GIOL_0063(iVar6 + 0x12,uVar9,(int)*(undefined4 *)(iVar6 + 0x16),
                        (int)((ulong)*(undefined4 *)(iVar6 + 0x16) >> 0x10));
      *(uint *)0x12e = uVar3;
      if (0x7fff < uVar3) {
        return -0x14c;
      }
      *(undefined1 *)(iVar6 + 0x1b) = 0xff;
    }
  }
  if (*(char *)(iVar6 + 0x1b) == '\0') {
    iVar5 = DESCR2_12_JAN_84_0319(iVar5,uVar8);
    *(int *)0x12e = iVar5;
    if (iVar5 < 0) {
      return iVar5;
    }
  }
  return 2;
}


// ---- FUN_00a3_135b @ 00a3:135b

undefined2 FUN_00a3_135b(undefined4 param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  undefined2 uVar4;
  uint uVar5;
  int iVar6;
  int iVar7;
  undefined1 *puVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  int iVar11;
  undefined2 unaff_DS;
  
  uVar9 = (undefined2)((ulong)param_2 >> 0x10);
  iVar6 = (int)param_2;
  uVar2 = *(undefined4 *)(iVar6 + 2);
  *(undefined2 *)0x130 = (int)uVar2;
  *(undefined2 *)0x132 = (int)((ulong)uVar2 >> 0x10);
  uVar10 = (undefined2)((ulong)param_1 >> 0x10);
  iVar7 = (int)param_1;
  iVar11 = (int)((ulong)*(undefined4 *)(iVar7 + 0x12) >> 0x10);
  iVar3 = (int)*(undefined4 *)(iVar7 + 0x12);
  if (iVar11 != 0 || iVar3 != 0) {
    uVar4 = GIOL_006c(iVar3,iVar11);
    *(undefined2 *)0x134 = uVar4;
    *(undefined2 *)(iVar7 + 0x12) = 0;
    *(undefined2 *)(iVar7 + 0x14) = 0;
  }
  if (*(char *)(iVar7 + 0x1b) == '\0') {
    uVar5 = DESING_18_JAN_85_0002(iVar6,uVar9);
    *(uint *)0x134 = uVar5;
    if (0x7fff < uVar5) {
      DEHK07_31_OCT_83_0002(uVar5,iVar6,uVar9);
    }
    uVar5 = DESCR1_06_MAR_84_022b
                      ((int)*(undefined4 *)0x130 + 0xa2,(int)((ulong)*(undefined4 *)0x130 >> 0x10),
                       iVar6,uVar9);
    *(uint *)0x134 = uVar5;
    if (0x7fff < uVar5) {
      DEHK07_31_OCT_83_0002(uVar5,iVar6,uVar9);
    }
    uVar5 = DESCR1_06_MAR_84_050b(0x1ee,unaff_DS,0,unaff_DS,iVar6,uVar9);
    *(uint *)0x134 = uVar5;
    if (0x7fff < uVar5) {
      DEHK07_31_OCT_83_0002(uVar5,iVar6,uVar9);
    }
    puVar8 = (undefined1 *)0x0;
    for (iVar3 = 6; iVar3 != 0; iVar3 = iVar3 + -1) {
      puVar1 = puVar8;
      puVar8 = puVar8 + 1;
      *puVar1 = 0;
    }
    uVar5 = DESING_18_JAN_85_04c0(iVar6,uVar9);
    *(uint *)0x134 = uVar5;
    if (0x7fff < uVar5) {
      DEHK07_31_OCT_83_0002(uVar5,iVar6,uVar9);
    }
  }
  *(undefined1 *)(iVar7 + 0x1b) = 0xff;
  return 2;
}


// ---- DEVALI_29_MAR_84_1444 @ 00a3:1444

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int __stdcall16far DEVALI_29_MAR_84_1444(undefined4 param_1)

{
  undefined2 uVar1;
  undefined2 uVar2;
  int iVar3;
  undefined2 uVar4;
  
  uVar1 = _UNK_00a3_0000;
  *(undefined2 *)0x136 = 7;
  *(undefined2 *)0x138 = 0;
  *(undefined2 *)0x13a = 0;
  *(undefined2 *)0x13c = 0;
  *(undefined2 *)0x13e = 0;
  *(undefined2 *)0x148 = 0;
  *(undefined2 *)0x14a = 0;
  *(undefined1 *)0x150 = 0;
  *(undefined1 *)0x151 = 0xff;
  *(undefined2 *)0x14c = 0;
  *(undefined2 *)0x14e = 0;
  *(undefined2 *)0x140 = 0;
  *(undefined2 *)0x142 = 0;
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  uVar2 = FUN_00a3_006c(0x136,uVar1,(int)param_1,uVar4);
  *(undefined2 *)0x152 = uVar2;
  uVar2 = FUN_00a3_0002(*(undefined2 *)0x154,0x136,uVar1,(int)param_1,uVar4);
  *(undefined2 *)0x156 = uVar2;
  iVar3 = *(int *)0x152;
  if (-1 < iVar3) {
    iVar3 = *(int *)0x156;
  }
  return iVar3;
}


// ---- DEVALI_29_MAR_84_14b9 @ 00a3:14b9

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void DEVALI_29_MAR_84_14b9(undefined2 param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  undefined2 uVar3;
  undefined1 uVar4;
  undefined2 uVar5;
  int iVar6;
  int iVar7;
  undefined1 *puVar8;
  undefined2 uVar9;
  
  uVar3 = _UNK_00a3_0000;
  uVar9 = (undefined2)((ulong)param_2 >> 0x10);
  iVar7 = (int)param_2;
  uVar2 = *(undefined4 *)(iVar7 + 2);
  *(undefined2 *)0x158 = (int)uVar2;
  *(undefined2 *)0x15a = (int)((ulong)uVar2 >> 0x10);
  puVar8 = (undefined1 *)0x160;
  for (iVar6 = 0x1c; iVar6 != 0; iVar6 = iVar6 + -1) {
    puVar1 = puVar8;
    puVar8 = puVar8 + 1;
    *puVar1 = 0;
  }
  *(undefined2 *)0x160 = 0x1f;
  *(undefined2 *)0x162 = 0;
  *(undefined2 *)0x164 = 0;
  *(undefined2 *)0x166 = 0;
  *(undefined2 *)0x168 = 0;
  *(undefined2 *)0x172 = 0;
  *(undefined2 *)0x174 = 0;
  *(undefined1 *)0x17a = 0;
  *(undefined1 *)0x17b = 0xff;
  *(undefined2 *)0x176 = 0;
  *(undefined2 *)0x178 = 0;
  *(undefined2 *)0x16a = 0;
  *(undefined2 *)0x16c = 0;
  do {
    uVar4 = DEINPT_08_MAY_84_0a1c(iVar7,uVar9);
                    /* WARNING: Switch is manually overridden */
    switch(uVar4) {
    default:
      uVar5 = FUN_00a3_0e23(iVar7,uVar9);
      break;
    case 2:
      uVar5 = FUN_00a3_0ef5(0x160,uVar3,iVar7,uVar9);
      break;
    case 4:
      uVar5 = FUN_00a3_0e32(0x160,uVar3,iVar7,uVar9);
      break;
    case 5:
      uVar5 = FUN_00a3_0da1(0x160,uVar3,iVar7,uVar9);
      break;
    case 6:
      uVar9 = FUN_00a3_0d59(0x160,uVar3,iVar7,uVar9);
LAB_00a3_1587:
      *(undefined2 *)0x1ac = uVar9;
      return;
    case 7:
      uVar9 = FUN_00a3_0e08(0x160,uVar3,iVar7,uVar9);
      goto LAB_00a3_1587;
    case 9:
      uVar5 = FUN_00a3_103c(0x160,uVar3,iVar7,uVar9);
    }
    *(undefined2 *)0x1ac = uVar5;
    if (0x7fff < *(uint *)0x1ac) {
      DEHK07_31_OCT_83_0002(*(uint *)0x1ac,iVar7,uVar9);
    }
  } while( true );
}


