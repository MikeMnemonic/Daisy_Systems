// ---- MBAPIT_14_MAR_84_0002 @ 00e6:0002

undefined2 __stdcall16far
MBAPIT_14_MAR_84_0002
          (undefined2 param_1,undefined2 param_2,undefined4 param_3,int param_4,undefined4 param_5,
          undefined2 *param_6)

{
  undefined2 uVar1;
  undefined2 uVar2;
  
  uVar1 = DAT_00e6_0000;
  uVar2 = (undefined2)((ulong)param_6 >> 0x10);
  *param_6 = 0;
  ((undefined2 *)param_6)[1] = 0;
  if (param_5._2_2_ == 0 && (int)param_5 == 0) {
    uVar2 = 0xfdde;
  }
  else if (param_4 == 0) {
    uVar2 = FUN_00e6_0bbb(param_1,param_2,(int)param_3,(int)((ulong)param_3 >> 0x10),(int)param_5,
                          param_5._2_2_,(undefined2 *)param_6,uVar2);
    *(undefined2 *)0x0 = uVar2;
  }
  else if (param_4 == 1) {
    uVar2 = 0x104;
  }
  else {
    uVar2 = 2;
  }
  return uVar2;
}


// ---- MBAPIT_14_MAR_84_005d @ 00e6:005d

undefined2 __stdcall16far MBAPIT_14_MAR_84_005d(undefined4 param_1)

{
  undefined4 uVar1;
  undefined2 *puVar2;
  undefined2 uVar3;
  uint uVar4;
  int iVar5;
  undefined2 *puVar6;
  undefined2 uVar7;
  
  uVar3 = DAT_00e6_0000;
  if (param_1._2_2_ == 0 && (int)param_1 == 0) {
    uVar3 = 0x105;
  }
  else {
    uVar1 = *(undefined4 *)((int)param_1 + 0x28);
    *(undefined2 *)0xa = (int)uVar1;
    *(undefined2 *)0xc = (int)((ulong)uVar1 >> 0x10);
    uVar7 = (undefined2)((ulong)*(undefined4 *)((int)param_1 + 0x18) >> 0x10);
    iVar5 = (int)*(undefined4 *)((int)param_1 + 0x18);
    *(int *)0x2 = iVar5;
    *(undefined2 *)0x4 = uVar7;
    uVar1 = *(undefined4 *)(iVar5 + 4);
    *(undefined2 *)0x6 = (int)uVar1;
    *(undefined2 *)0x8 = (int)((ulong)uVar1 >> 0x10);
    uVar4 = MENUL_0012(0,0,(uint)(byte)((ulong)uVar1 >> 8) << 8,
                       (int)*(undefined4 *)*(undefined4 *)0x2,
                       (int)((ulong)*(undefined4 *)*(undefined4 *)0x2 >> 0x10));
    *(uint *)0xe = uVar4;
    if (0x7fff < uVar4) {
      *(undefined2 *)0xe = 64999;
    }
    puVar2 = (undefined2 *)*(undefined4 *)0xa;
    uVar7 = (undefined2)((ulong)puVar2 >> 0x10);
    puVar6 = (undefined2 *)puVar2;
    *puVar2 = 0xffff;
    puVar6[1] = 0xffff;
    *(undefined1 *)(puVar6 + 4) = 0xff;
    *(undefined1 *)(puVar6 + 7) = 0;
    *(undefined1 *)((int)*(undefined4 *)0x6 + 8) = 0;
    uVar4 = MENUL_0009((int)*(undefined4 *)*(undefined4 *)0x2,
                       (int)((ulong)*(undefined4 *)*(undefined4 *)0x2 >> 0x10));
    *(uint *)0x10 = uVar4;
    puVar2 = (undefined2 *)*(undefined4 *)0x2;
    *puVar2 = 0;
    ((undefined2 *)puVar2)[1] = 0;
    if ((1 < *(int *)0xe) && (0x7fff < uVar4)) {
      *(undefined2 *)0xe = 0xfdf4;
    }
    uVar7 = FUN_00e6_09b3((int)param_1,param_1._2_2_);
    *(undefined2 *)0x10 = uVar7;
    if (1 < *(int *)0xe) {
      *(undefined2 *)0xe = uVar7;
    }
    uVar3 = *(undefined2 *)0xe;
  }
  return uVar3;
}


// ---- FUN_00e6_0133 @ 00e6:0133

undefined2 FUN_00e6_0133(int param_1,undefined4 param_2,undefined4 *param_3)

{
  int iVar1;
  undefined4 *puVar2;
  undefined2 uVar3;
  undefined2 unaff_DS;
  
  uVar3 = (undefined2)((ulong)param_3 >> 0x10);
  puVar2 = (undefined4 *)param_3;
  if (*(char *)(puVar2 + 4) == -1) {
    uVar3 = 0xfdf7;
  }
  else {
    if (param_1 != 0) {
      *(int *)0x12 = param_1;
      iVar1 = FILEL_003f(puVar2 + 4,uVar3,0x12,unaff_DS,(int)param_2,(int)((ulong)param_2 >> 0x10),
                         puVar2 + 3,uVar3,*(undefined2 *)(puVar2 + 2),
                         *(undefined2 *)((int)puVar2 + 10),(int)*param_3,
                         (int)((ulong)*param_3 >> 0x10));
      *(int *)0x14 = iVar1;
      if ((iVar1 < 0) || (param_1 != *(int *)0x12)) {
        return 0xfdf9;
      }
    }
    uVar3 = 2;
  }
  return uVar3;
}


// ---- FUN_00e6_019d @ 00e6:019d

undefined2 FUN_00e6_019d(undefined4 param_1,undefined2 *param_2)

{
  uint *puVar1;
  uint uVar2;
  int iVar3;
  undefined2 *puVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_DS;
  
  uVar2 = SYSL_0087(0,10,0,0x16,unaff_DS);
  *(uint *)0x5e = uVar2;
  if (0x7fff < uVar2) {
    return 0xfdfe;
  }
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  uVar2 = FUN_00e6_0133(10,(int)*(undefined4 *)0x16,(int)((ulong)*(undefined4 *)0x16 >> 0x10),iVar3,
                        uVar5);
  *(uint *)0x5e = uVar2;
  if (uVar2 < 0x8000) {
    puVar1 = (uint *)*(undefined4 *)0x16;
    if ((1 < *puVar1) || (((uint *)puVar1)[1] != 0)) {
      uVar5 = SYSL_0090((int)*(undefined4 *)0x16,(int)((ulong)*(undefined4 *)0x16 >> 0x10));
      *(undefined2 *)0x60 = uVar5;
      return 0xfdf8;
    }
    uVar2 = SYSL_0090((int)*(undefined4 *)0x16,(int)((ulong)*(undefined4 *)0x16 >> 0x10));
    *(uint *)0x5e = uVar2;
    if (0x7fff < uVar2) {
      return 0xfdfa;
    }
    if (*(char *)(iVar3 + 0x10) == -1) {
      return 0xfdf7;
    }
    uVar2 = FUN_00e6_0133(0x42,0x1a,unaff_DS,iVar3,uVar5);
    *(uint *)0x5e = uVar2;
    if (uVar2 < 0x8000) {
      uVar5 = *(undefined2 *)0x1c;
      uVar6 = (undefined2)((ulong)param_2 >> 0x10);
      puVar4 = (undefined2 *)param_2;
      *param_2 = *(undefined2 *)0x1a;
      puVar4[1] = uVar5;
      puVar4[2] = *(undefined2 *)0x1e;
      uVar5 = *(undefined2 *)0x26;
      puVar4[5] = *(undefined2 *)0x24;
      puVar4[6] = uVar5;
      puVar4[7] = *(undefined2 *)0x28;
      return 2;
    }
  }
  else {
    uVar5 = SYSL_0090((int)*(undefined4 *)0x16,(int)((ulong)*(undefined4 *)0x16 >> 0x10));
    *(undefined2 *)0x60 = uVar5;
  }
  return 0xfdf9;
}


// ---- FUN_00e6_028b @ 00e6:028b

int FUN_00e6_028b(undefined4 param_1,uint param_2,undefined4 param_3)

{
  undefined2 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_DS;
  
  *(undefined2 *)0x66 = 0;
  while( true ) {
    if (param_2 <= *(uint *)0x66) {
      return 2;
    }
    iVar2 = *(uint *)0x66 * 0x12;
    uVar5 = (undefined2)((ulong)param_3 >> 0x10);
    iVar3 = (int)param_3;
    uVar1 = *(undefined2 *)(iVar3 + 0xe);
    uVar6 = (undefined2)((ulong)param_1 >> 0x10);
    iVar4 = (int)param_1;
    *(undefined2 *)(iVar4 + iVar2 + 0xe) = *(undefined2 *)(iVar3 + 0xc);
    *(undefined2 *)(iVar4 + iVar2 + 0x10) = uVar1;
    iVar2 = FUN_00e6_0133(0xc,iVar4 + iVar2,uVar6,iVar3,uVar5);
    *(int *)0x68 = iVar2;
    if (iVar2 < 0) break;
    *(int *)0x66 = *(int *)0x66 + 1;
  }
  return iVar2;
}


// ---- FUN_00e6_02e1 @ 00e6:02e1

int FUN_00e6_02e1(undefined4 param_1,uint param_2,undefined4 param_3)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 unaff_DS;
  
  *(undefined2 *)0x6a = 0;
  while( true ) {
    if (param_2 <= *(uint *)0x6a) {
      return 2;
    }
    iVar2 = *(uint *)0x6a * 0x12;
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    iVar3 = (int)param_1;
    iVar2 = SYSL_0087(0,*(undefined2 *)(iVar3 + iVar2),0,iVar3 + iVar2 + 8,uVar4);
    *(int *)0x6c = iVar2;
    if (iVar2 < 0) break;
    uVar1 = *(undefined4 *)(iVar3 + *(int *)0x6a * 0x12 + 8);
    iVar2 = FUN_00e6_0133(*(undefined2 *)(iVar3 + *(int *)0x6a * 0x12 + 2),(int)uVar1,
                          (int)((ulong)uVar1 >> 0x10),(int)param_3,(int)((ulong)param_3 >> 0x10));
    *(int *)0x6c = iVar2;
    if (iVar2 < 0) {
      return iVar2;
    }
    *(int *)0x6a = *(int *)0x6a + 1;
  }
  return iVar2;
}


// ---- FUN_00e6_0354 @ 00e6:0354

undefined2 FUN_00e6_0354(undefined4 param_1,uint param_2,undefined4 param_3)

{
  uint *puVar1;
  uint uVar2;
  undefined2 uVar3;
  uint uVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 unaff_DS;
  
  *(undefined2 *)0x6e = 0;
  while (*(uint *)0x6e < param_2) {
    iVar5 = *(uint *)0x6e * 0x12;
    uVar8 = (undefined2)((ulong)param_1 >> 0x10);
    iVar6 = (int)param_1;
    *(undefined2 *)(iVar6 + iVar5 + 8) = 0;
    *(undefined2 *)(iVar6 + iVar5 + 10) = 0;
    uVar9 = (undefined2)((ulong)param_3 >> 0x10);
    iVar7 = (int)param_3;
    uVar3 = *(undefined2 *)(iVar7 + 0xe);
    *(undefined2 *)(iVar6 + iVar5 + 0xe) = *(undefined2 *)(iVar7 + 0xc);
    *(undefined2 *)(iVar6 + iVar5 + 0x10) = uVar3;
    uVar4 = *(uint *)(iVar6 + iVar5 + 2);
    puVar1 = (uint *)(iVar7 + 0xc);
    uVar2 = *puVar1;
    *puVar1 = *puVar1 + uVar4;
    *(int *)(iVar7 + 0xe) = *(int *)(iVar7 + 0xe) + (uint)CARRY2(uVar2,uVar4);
    *(int *)0x6e = *(int *)0x6e + 1;
  }
  return 2;
}


// ---- FUN_00e6_03b0 @ 00e6:03b0

undefined2 FUN_00e6_03b0(int *param_1)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  int iVar3;
  uint uVar4;
  undefined1 *puVar5;
  int iVar6;
  undefined2 unaff_DS;
  
  iVar3 = SYSL_0087(0,0x10,0,0x72,unaff_DS);
  if (-1 < iVar3) {
    puVar2 = (undefined1 *)*(undefined4 *)0x72;
    puVar5 = (undefined1 *)puVar2;
    for (iVar3 = 0x10; iVar3 != 0; iVar3 = iVar3 + -1) {
      puVar1 = puVar5;
      puVar5 = puVar5 + 1;
      *puVar1 = 0;
    }
    iVar6 = (int)((ulong)*(undefined4 *)0x72 >> 0x10);
    iVar3 = (int)*(undefined4 *)0x72;
    *param_1 = iVar3;
    ((int *)param_1)[1] = iVar6;
    *(undefined2 *)(iVar3 + 4) = 0x10;
    *(undefined2 *)(iVar3 + 6) = 0xffff;
    *(undefined2 *)(iVar3 + 8) = 0x10;
    *(undefined2 *)(iVar3 + 0xc) = 0;
    *(undefined2 *)(iVar3 + 0xe) = 7;
    *(undefined2 *)0x7a = 0x70;
    uVar4 = SYSL_0087(0,0x70,0,iVar3,iVar6);
    if (uVar4 < 0x8000) {
      puVar2 = *(undefined1 **)*(undefined4 *)0x72;
      puVar5 = (undefined1 *)puVar2;
      for (iVar3 = *(int *)0x7a; iVar3 != 0; iVar3 = iVar3 + -1) {
        puVar1 = puVar5;
        puVar5 = puVar5 + 1;
        *puVar1 = 0;
      }
      *(undefined2 *)((int)*(undefined4 *)0x72 + 10) = 0x10;
      return 2;
    }
  }
  return 0xfdfe;
}


// ---- FUN_00e6_0454 @ 00e6:0454

undefined2 FUN_00e6_0454(undefined2 *param_1)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  uint uVar3;
  undefined2 uVar4;
  int iVar5;
  undefined2 *puVar6;
  undefined1 *puVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 unaff_DS;
  
  *(undefined2 *)0x86 = 0x7d;
  uVar3 = SYSL_0087(0,0x7d,0,0x7e,unaff_DS);
  *(uint *)0x8c = uVar3;
  if (uVar3 < 0x8000) {
    puVar2 = (undefined1 *)*(undefined4 *)0x7e;
    puVar7 = (undefined1 *)puVar2;
    for (iVar5 = *(int *)0x86; iVar5 != 0; iVar5 = iVar5 + -1) {
      puVar1 = puVar7;
      puVar7 = puVar7 + 1;
      *puVar1 = 0;
    }
    uVar8 = (undefined2)((ulong)*(undefined4 *)0x7e >> 0x10);
    uVar4 = (undefined2)*(undefined4 *)0x7e;
    uVar9 = (undefined2)((ulong)param_1 >> 0x10);
    puVar6 = (undefined2 *)param_1;
    *param_1 = uVar4;
    puVar6[1] = uVar8;
    UTARI2_0002(0x42,uVar4,uVar8);
    uVar4 = (undefined2)((ulong)*(undefined4 *)0x7e >> 0x10);
    iVar5 = (int)*(undefined4 *)0x7e;
    *(undefined2 *)(iVar5 + 0x28) = puVar6;
    *(undefined2 *)(iVar5 + 0x2a) = uVar9;
    UTARI2_0002(0x10,puVar6,uVar9);
    uVar8 = (undefined2)((ulong)*(undefined4 *)0x7e >> 0x10);
    iVar5 = (int)*(undefined4 *)0x7e;
    *(undefined2 *)(iVar5 + 0x2c) = puVar6;
    *(undefined2 *)(iVar5 + 0x2e) = uVar4;
    UTARI2_0002(7,puVar6,uVar4);
    uVar4 = (undefined2)((ulong)*(undefined4 *)0x7e >> 0x10);
    iVar5 = (int)*(undefined4 *)0x7e;
    *(undefined2 *)(iVar5 + 0x18) = puVar6;
    *(undefined2 *)(iVar5 + 0x1a) = uVar8;
    *(undefined2 *)0x82 = puVar6;
    *(undefined2 *)0x84 = uVar8;
    UTARI2_0002(0x19,puVar6,uVar8);
    uVar8 = (undefined2)((ulong)*(undefined4 *)0x82 >> 0x10);
    iVar5 = (int)*(undefined4 *)0x82;
    *(undefined2 *)(iVar5 + 4) = puVar6;
    *(undefined2 *)(iVar5 + 6) = uVar4;
    iVar5 = FUN_00e6_03b0((int)*(undefined4 *)0x7e + 0x20,(int)((ulong)*(undefined4 *)0x7e >> 0x10))
    ;
    *(int *)0x8c = iVar5;
    if (-1 < iVar5) {
      uVar3 = FUN_00e6_03b0((int)*(undefined4 *)0x7e + 0x24,
                            (int)((ulong)*(undefined4 *)0x7e >> 0x10));
      *(uint *)0x8c = uVar3;
      if (uVar3 < 0x8000) {
        return 2;
      }
    }
    uVar4 = 0xfdfe;
  }
  else {
    uVar4 = 0xfdf6;
  }
  return uVar4;
}


// ---- FUN_00e6_053b @ 00e6:053b

undefined2 FUN_00e6_053b(undefined4 param_1)

{
  undefined4 uVar1;
  undefined1 *puVar2;
  undefined2 *puVar3;
  int iVar4;
  undefined2 *puVar5;
  undefined1 *puVar6;
  undefined2 uVar7;
  undefined2 unaff_DS;
  
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  uVar1 = *(undefined4 *)(iVar4 + 0x2c);
  *(undefined2 *)0x9a = (int)uVar1;
  *(undefined2 *)0x9c = (int)((ulong)uVar1 >> 0x10);
  uVar1 = *(undefined4 *)(iVar4 + 0x28);
  *(undefined2 *)0x96 = (int)uVar1;
  *(undefined2 *)0x98 = (int)((ulong)uVar1 >> 0x10);
  uVar1 = *(undefined4 *)(iVar4 + 0x18);
  *(undefined2 *)0x8e = (int)uVar1;
  *(undefined2 *)0x90 = (int)((ulong)uVar1 >> 0x10);
  puVar2 = (undefined1 *)*(undefined4 *)0x9a;
  uVar7 = (undefined2)((ulong)puVar2 >> 0x10);
  *puVar2 = 0xff;
  ((undefined1 *)puVar2)[1] = 0xff;
  ((undefined1 *)puVar2)[5] = 0xff;
  puVar3 = (undefined2 *)*(undefined4 *)0x96;
  uVar7 = (undefined2)((ulong)puVar3 >> 0x10);
  puVar5 = (undefined2 *)puVar3;
  puVar5[5] = 0;
  *(undefined1 *)(puVar5 + 6) = 0;
  puVar5[2] = 0xffff;
  puVar5[3] = 0xffff;
  *puVar3 = 0xffff;
  puVar5[1] = 0xffff;
  *(undefined1 *)((int)puVar5 + 9) = 0xff;
  *(undefined1 *)(puVar5 + 4) = 0xff;
  uVar7 = (undefined2)((ulong)*(undefined4 *)0x8e >> 0x10);
  iVar4 = (int)*(undefined4 *)0x8e;
  *(undefined1 *)(iVar4 + 8) = 1;
  *(undefined1 *)(iVar4 + 0xf) = 1;
  *(undefined1 *)(iVar4 + 0x18) = 0;
  puVar2 = (undefined1 *)*(undefined4 *)(iVar4 + 4);
  uVar7 = (undefined2)((ulong)puVar2 >> 0x10);
  puVar6 = (undefined1 *)puVar2;
  *(undefined2 *)0x92 = puVar6;
  *(undefined2 *)0x94 = uVar7;
  *puVar2 = 0;
  puVar6[1] = 0xff;
  puVar6[2] = 0;
  *(undefined2 *)(puVar6 + 3) = 0;
  *(undefined2 *)(puVar6 + 5) = 0;
  puVar6[7] = 0;
  puVar6[8] = 0;
  puVar6[9] = 8;
  puVar6[10] = 0;
  return 2;
}


// ---- FUN_00e6_05f1 @ 00e6:05f1

int FUN_00e6_05f1(undefined4 *param_1)

{
  int iVar1;
  undefined2 unaff_DS;
  
  iVar1 = FUN_00e6_0454((undefined4 *)param_1,(int)((ulong)param_1 >> 0x10));
  *(int *)0xa0 = iVar1;
  if (-1 < iVar1) {
    iVar1 = FUN_00e6_053b((int)*param_1,(int)((ulong)*param_1 >> 0x10));
    *(int *)0xa0 = iVar1;
    if (-1 < iVar1) {
      iVar1 = 2;
    }
  }
  return iVar1;
}


// ---- FUN_00e6_061e @ 00e6:061e

int FUN_00e6_061e(undefined4 param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  uint uVar3;
  undefined2 uVar4;
  int iVar5;
  int iVar6;
  undefined2 uVar7;
  undefined1 *puVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 unaff_DS;
  
  uVar9 = (undefined2)((ulong)param_2 >> 0x10);
  iVar6 = (int)param_2;
  iVar5 = *(int *)(iVar6 + 4) * 0x12;
  *(int *)0xa6 = iVar5;
  uVar3 = SYSL_0087(0,iVar5,0,0xa2,unaff_DS);
  *(uint *)0xb0 = uVar3;
  if (uVar3 < 0x8000) {
    puVar2 = (undefined1 *)*(undefined4 *)0xa2;
    puVar8 = (undefined1 *)puVar2;
    for (iVar5 = *(int *)0xa6; iVar5 != 0; iVar5 = iVar5 + -1) {
      puVar1 = puVar8;
      puVar8 = puVar8 + 1;
      *puVar1 = 0;
    }
    uVar10 = (undefined2)((ulong)param_1 >> 0x10);
    uVar7 = (undefined2)param_1;
    uVar3 = FUN_00e6_028b((int)*(undefined4 *)0xa2,(int)((ulong)*(undefined4 *)0xa2 >> 0x10),
                          *(undefined2 *)(iVar6 + 4),uVar7,uVar10);
    *(uint *)0xb0 = uVar3;
    if (uVar3 < 0x8000) {
      uVar11 = (undefined2)((ulong)*(undefined4 *)0xa2 >> 0x10);
      uVar4 = (undefined2)*(undefined4 *)0xa2;
      *(undefined2 *)(iVar6 + 6) = uVar4;
      *(undefined2 *)(iVar6 + 8) = uVar11;
      *(undefined2 *)0xa2 = 0;
      *(undefined2 *)0xa4 = 0;
      iVar5 = FUN_00e6_02e1(uVar4,uVar11,*(undefined2 *)(iVar6 + 4),uVar7,uVar10);
      *(int *)0xb0 = iVar5;
      if (iVar5 < 0) {
        return iVar5;
      }
      iVar5 = *(int *)(iVar6 + 0xe) * 0x12;
      *(int *)0xa6 = iVar5;
      uVar3 = SYSL_0087(0,iVar5,0,0xa2,unaff_DS);
      *(uint *)0xb0 = uVar3;
      if (0x7fff < uVar3) goto LAB_00e6_06dc;
      puVar2 = (undefined1 *)*(undefined4 *)0xa2;
      puVar8 = (undefined1 *)puVar2;
      for (iVar5 = *(int *)0xa6; iVar5 != 0; iVar5 = iVar5 + -1) {
        puVar1 = puVar8;
        puVar8 = puVar8 + 1;
        *puVar1 = 0;
      }
      uVar3 = FUN_00e6_028b((int)*(undefined4 *)0xa2,(int)((ulong)*(undefined4 *)0xa2 >> 0x10),
                            *(undefined2 *)(iVar6 + 0xe),uVar7,uVar10);
      *(uint *)0xb0 = uVar3;
      if (uVar3 < 0x8000) {
        uVar11 = (undefined2)((ulong)*(undefined4 *)0xa2 >> 0x10);
        uVar4 = (undefined2)*(undefined4 *)0xa2;
        *(undefined2 *)(iVar6 + 0x10) = uVar4;
        *(undefined2 *)(iVar6 + 0x12) = uVar11;
        *(undefined2 *)0xa2 = 0;
        *(undefined2 *)0xa4 = 0;
        iVar5 = FUN_00e6_0354(uVar4,uVar11,*(undefined2 *)(iVar6 + 0xe),uVar7,uVar10);
        *(int *)0xb0 = iVar5;
        if (iVar5 < 0) {
          return iVar5;
        }
        return 2;
      }
    }
    uVar9 = SYSL_0090((int)*(undefined4 *)0xa2,(int)((ulong)*(undefined4 *)0xa2 >> 0x10));
    *(undefined2 *)0xb2 = uVar9;
    iVar5 = -0x207;
  }
  else {
LAB_00e6_06dc:
    iVar5 = -0x20a;
  }
  return iVar5;
}


// ---- FUN_00e6_075c @ 00e6:075c

undefined2 FUN_00e6_075c(undefined4 *param_1)

{
  undefined4 *puVar1;
  undefined2 uVar2;
  int iVar3;
  undefined4 *puVar4;
  undefined2 uVar5;
  undefined2 unaff_DS;
  
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  puVar4 = (undefined4 *)param_1;
  if (*(int *)((int)puVar4 + 10) == 0 && *(int *)(puVar4 + 2) == 0) {
    *(undefined2 *)0xb4 = 2;
  }
  else {
    uVar2 = FILEL_002d(*(undefined2 *)(puVar4 + 2),*(undefined2 *)((int)puVar4 + 10),(int)*param_1,
                       (int)((ulong)*param_1 >> 0x10));
    *(undefined2 *)0xb4 = uVar2;
  }
  uVar2 = FILEL_0009((int)*param_1,(int)((ulong)*param_1 >> 0x10));
  *(undefined2 *)0xb6 = uVar2;
  for (iVar3 = 0x11; iVar3 != 0; iVar3 = iVar3 + -1) {
    puVar1 = puVar4;
    puVar4 = (undefined4 *)((int)puVar4 + 1);
    *(undefined1 *)puVar1 = 0;
  }
  if (*(uint *)0xb4 < 0x8000) {
    if (*(uint *)0xb6 < 0x8000) {
      uVar5 = 2;
    }
    else {
      uVar5 = 0xfdfb;
    }
  }
  else {
    uVar5 = 0xfdf9;
  }
  return uVar5;
}


// ---- FUN_00e6_07c8 @ 00e6:07c8

undefined2 FUN_00e6_07c8(undefined4 *param_1,undefined4 param_2)

{
  uint uVar1;
  int iVar2;
  undefined4 *puVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_DS;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  puVar3 = (undefined4 *)param_1;
  uVar1 = FILEL_00bd(puVar3 + 2,uVar4,0,(int)puVar3[1],(int)((ulong)puVar3[1] >> 0x10),(int)*param_1
                     ,(int)((ulong)*param_1 >> 0x10));
  *(uint *)0xb8 = uVar1;
  if (uVar1 < 0x8000) {
    *(undefined2 *)(puVar3 + 3) = 0;
    *(undefined2 *)((int)puVar3 + 0xe) = 0;
    uVar5 = (undefined2)((ulong)param_2 >> 0x10);
    iVar2 = FUN_00e6_019d(puVar3,uVar4,(int)param_2,uVar5);
    *(int *)0xb8 = iVar2;
    if (-1 < iVar2) {
      uVar1 = FUN_00e6_061e(puVar3,uVar4,(int)param_2,uVar5);
      *(uint *)0xb8 = uVar1;
      if (uVar1 < 0x8000) {
        return 2;
      }
    }
    uVar4 = FUN_00e6_075c(puVar3,uVar4);
    *(undefined2 *)0xba = uVar4;
    uVar4 = *(undefined2 *)0xb8;
  }
  else {
    uVar4 = FUN_00e6_075c(puVar3,uVar4);
    *(undefined2 *)0xba = uVar4;
    uVar4 = 0xfdf9;
  }
  return uVar4;
}


// ---- FUN_00e6_0854 @ 00e6:0854

undefined2 FUN_00e6_0854(undefined4 param_1,uint param_2)

{
  undefined4 uVar1;
  uint uVar2;
  int iVar3;
  int iVar4;
  undefined2 unaff_DS;
  
  *(undefined2 *)0xbe = 2;
  *(undefined2 *)0xbc = 0;
  while (*(uint *)0xbc < param_2) {
    uVar1 = *(undefined4 *)((int)param_1 + *(uint *)0xbc * 0x12 + 8);
    iVar4 = (int)((ulong)uVar1 >> 0x10);
    iVar3 = (int)uVar1;
    if (iVar4 != 0 || iVar3 != 0) {
      uVar2 = SYSL_0090(iVar3,iVar4);
      if (0x7fff < uVar2) {
        *(undefined2 *)0xbe = 0xfdf3;
      }
    }
    *(int *)0xbc = *(int *)0xbc + 1;
  }
  return *(undefined2 *)0xbe;
}


// ---- FUN_00e6_089e @ 00e6:089e

undefined2 FUN_00e6_089e(undefined4 *param_1)

{
  byte bVar1;
  undefined4 uVar2;
  undefined2 uVar3;
  int iVar4;
  uint uVar5;
  int iVar6;
  undefined2 unaff_DS;
  
  if (param_1._2_2_ == 0 && (undefined4 *)param_1 == (undefined4 *)0x0) {
    uVar3 = 2;
  }
  else {
    *(undefined2 *)0xc8 = 2;
    iVar6 = (int)((ulong)*param_1 >> 0x10);
    iVar4 = (int)*param_1;
    if (iVar6 != 0 || iVar4 != 0) {
      *(undefined2 *)0xc2 = 0;
      *(int *)0xc4 = iVar4;
      *(int *)0xc6 = iVar6;
      while (*(uint *)0xc2 < *(uint *)((undefined4 *)param_1 + 3)) {
        uVar2 = *(undefined4 *)((int)*(undefined4 *)0xc4 + 3);
        if ((int)((ulong)uVar2 >> 0x10) != 0 || (int)uVar2 != 0) {
          uVar3 = (undefined2)((ulong)*(undefined4 *)0xc4 >> 0x10);
          iVar4 = (int)*(undefined4 *)0xc4;
          bVar1 = *(byte *)(iVar4 + 1);
          if ((bVar1 & 2) != 0) {
            if ((bVar1 & 4) == 0) {
              uVar2 = *(undefined4 *)(iVar4 + 3);
              uVar5 = SYSL_0090((int)uVar2,(int)((ulong)uVar2 >> 0x10));
              *(uint *)0xca = uVar5;
              if ((1 < *(int *)0xc8) && (0x7fff < uVar5)) {
                *(undefined2 *)0xc8 = 0xfde5;
              }
            }
            else {
              uVar2 = *(undefined4 *)((int)*(undefined4 *)0xc4 + 3);
              uVar5 = GIOL_006c((int)uVar2,(int)((ulong)uVar2 >> 0x10));
              *(uint *)0xca = uVar5;
              if ((1 < *(int *)0xc8) && (0x7fff < uVar5)) {
                *(undefined2 *)0xc8 = 0xfdd5;
              }
            }
          }
        }
        uVar3 = (undefined2)((ulong)*(undefined4 *)0xc4 >> 0x10);
        iVar4 = (int)*(undefined4 *)0xc4;
        *(undefined2 *)(iVar4 + 3) = 0;
        *(undefined2 *)(iVar4 + 5) = 0;
        UTARI2_0002(7,iVar4,uVar3);
        *(int *)0xc4 = iVar4;
        *(undefined2 *)0xc6 = uVar3;
        *(int *)0xc2 = *(int *)0xc2 + 1;
      }
      uVar5 = SYSL_0090((int)*param_1,(int)((ulong)*param_1 >> 0x10));
      *(uint *)0xca = uVar5;
      if ((1 < *(int *)0xc8) && (0x7fff < uVar5)) {
        *(undefined2 *)0xc8 = 0xfdf2;
      }
    }
    *(undefined2 *)((int)(undefined4 *)param_1 + 10) = 0;
    *(undefined2 *)((undefined4 *)param_1 + 3) = 0;
    *(undefined2 *)param_1 = 0;
    *(undefined2 *)((int)(undefined4 *)param_1 + 2) = 0;
    uVar3 = *(undefined2 *)0xc8;
  }
  return uVar3;
}


// ---- FUN_00e6_09b3 @ 00e6:09b3

undefined2 FUN_00e6_09b3(undefined1 *param_1)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  undefined2 uVar3;
  uint uVar4;
  int iVar5;
  undefined1 *puVar6;
  int iVar7;
  int iVar8;
  undefined2 uVar9;
  undefined2 unaff_DS;
  bool bVar10;
  
  if (param_1._2_2_ == 0 && (undefined1 *)param_1 == (undefined1 *)0x0) {
    uVar3 = 2;
  }
  else {
    *(undefined2 *)0xd0 = 2;
    if ((int)((ulong)*(undefined4 *)((undefined1 *)param_1 + 6) >> 0x10) != 0 ||
        (int)*(undefined4 *)((undefined1 *)param_1 + 6) != 0) {
      uVar3 = FUN_00e6_0854((int)*(undefined4 *)((undefined1 *)param_1 + 6),
                            (int)((ulong)*(undefined4 *)((undefined1 *)param_1 + 6) >> 0x10),
                            *(undefined2 *)((undefined1 *)param_1 + 4));
      *(undefined2 *)0xd2 = uVar3;
      if (1 < *(int *)0xd0) {
        *(undefined2 *)0xd0 = uVar3;
      }
      uVar4 = SYSL_0090((int)*(undefined4 *)((undefined1 *)param_1 + 6),
                        (int)((ulong)*(undefined4 *)((undefined1 *)param_1 + 6) >> 0x10));
      *(uint *)0xd2 = uVar4;
      if ((1 < *(int *)0xd0) && (0x7fff < uVar4)) {
        *(undefined2 *)0xd0 = 0xfdf3;
      }
    }
    if ((int)((ulong)*(undefined4 *)((undefined1 *)param_1 + 0x10) >> 0x10) != 0 ||
        (int)*(undefined4 *)((undefined1 *)param_1 + 0x10) != 0) {
      uVar3 = FUN_00e6_0854((int)*(undefined4 *)((undefined1 *)param_1 + 0x10),
                            (int)((ulong)*(undefined4 *)((undefined1 *)param_1 + 0x10) >> 0x10),
                            *(undefined2 *)((undefined1 *)param_1 + 0xe));
      *(undefined2 *)0xd2 = uVar3;
      if (1 < *(int *)0xd0) {
        *(undefined2 *)0xd0 = uVar3;
      }
      uVar4 = SYSL_0090((int)*(undefined4 *)((undefined1 *)param_1 + 0x10),
                        (int)((ulong)*(undefined4 *)((undefined1 *)param_1 + 0x10) >> 0x10));
      *(uint *)0xd2 = uVar4;
      if ((1 < *(int *)0xd0) && (0x7fff < uVar4)) {
        *(undefined2 *)0xd0 = 0xfdf3;
      }
    }
    iVar7 = (int)((ulong)*(undefined4 *)((undefined1 *)param_1 + 0x20) >> 0x10);
    iVar5 = (int)*(undefined4 *)((undefined1 *)param_1 + 0x20);
    if (iVar7 != 0 || iVar5 != 0) {
      uVar3 = FUN_00e6_089e(iVar5,iVar7);
      *(undefined2 *)0xd2 = uVar3;
      if (1 < *(int *)0xd0) {
        *(undefined2 *)0xd0 = uVar3;
      }
      uVar4 = SYSL_0090((int)*(undefined4 *)((undefined1 *)param_1 + 0x20),
                        (int)((ulong)*(undefined4 *)((undefined1 *)param_1 + 0x20) >> 0x10));
      *(uint *)0xd2 = uVar4;
      if ((1 < *(int *)0xd0) && (0x7fff < uVar4)) {
        *(undefined2 *)0xd0 = 0xfdf3;
      }
    }
    iVar7 = (int)((ulong)*(undefined4 *)((undefined1 *)param_1 + 0x24) >> 0x10);
    iVar5 = (int)*(undefined4 *)((undefined1 *)param_1 + 0x24);
    if (iVar7 != 0 || iVar5 != 0) {
      uVar3 = FUN_00e6_089e(iVar5,iVar7);
      *(undefined2 *)0xd2 = uVar3;
      if (1 < *(int *)0xd0) {
        *(undefined2 *)0xd0 = uVar3;
      }
      uVar4 = SYSL_0090((int)*(undefined4 *)((undefined1 *)param_1 + 0x24),
                        (int)((ulong)*(undefined4 *)((undefined1 *)param_1 + 0x24) >> 0x10));
      *(uint *)0xd2 = uVar4;
      if ((1 < *(int *)0xd0) && (0x7fff < uVar4)) {
        *(undefined2 *)0xd0 = 0xfdf3;
      }
    }
    iVar7 = (int)((ulong)*(undefined4 *)((undefined1 *)param_1 + 0x18) >> 0x10);
    iVar5 = (int)*(undefined4 *)((undefined1 *)param_1 + 0x18);
    bVar10 = iVar7 == 0 && iVar5 == 0;
    if (iVar7 != 0 || iVar5 != 0) {
      *(int *)0xcc = iVar5;
      *(int *)0xce = iVar7;
      iVar8 = (int)((ulong)*(undefined4 *)(iVar5 + 10) >> 0x10);
      iVar5 = (int)*(undefined4 *)(iVar5 + 10);
      if (iVar8 != 0 || iVar5 != 0) {
        uVar4 = SYSL_0090(iVar5,iVar8);
        *(uint *)0xd2 = uVar4;
        if ((1 < *(int *)0xd0) && (0x7fff < uVar4)) {
          *(undefined2 *)0xd0 = 0xfdf3;
        }
      }
      uVar3 = (undefined2)((ulong)*(undefined4 *)0xcc >> 0x10);
      iVar5 = (int)*(undefined4 *)0xcc;
      if (*(int *)(iVar5 + 0x16) != 0 || *(int *)(iVar5 + 0x14) != 0) {
        uVar9 = (undefined2)((ulong)*(undefined4 *)0xcc >> 0x10);
        iVar7 = (int)*(undefined4 *)0xcc;
        uVar4 = FILEL_002d(*(undefined2 *)(iVar7 + 0x14),*(undefined2 *)(iVar7 + 0x16),
                           (int)*(undefined4 *)(iVar5 + 0x10),
                           (int)((ulong)*(undefined4 *)(iVar5 + 0x10) >> 0x10));
        *(uint *)0xd2 = uVar4;
        if ((1 < *(int *)0xd0) && (0x7fff < uVar4)) {
          *(undefined2 *)0xd2 = 0xfdd9;
        }
      }
      uVar2 = *(undefined4 *)((int)*(undefined4 *)0xcc + 0x10);
      iVar7 = (int)((ulong)uVar2 >> 0x10);
      iVar5 = (int)uVar2;
      bVar10 = iVar7 == 0 && iVar5 == 0;
    }
    if (!bVar10) {
      uVar4 = FILEL_0009(iVar5,iVar7);
      *(uint *)0xd2 = uVar4;
      if ((1 < *(int *)0xd0) && (0x7fff < uVar4)) {
        *(undefined2 *)0xd0 = 0xfdfb;
      }
    }
    puVar6 = (undefined1 *)param_1;
    for (iVar5 = 0x42; iVar5 != 0; iVar5 = iVar5 + -1) {
      puVar1 = puVar6;
      puVar6 = puVar6 + 1;
      *puVar1 = 0;
    }
    uVar4 = SYSL_0090((undefined1 *)param_1,param_1._2_2_);
    *(uint *)0xd2 = uVar4;
    if ((1 < *(int *)0xd0) && (0x7fff < uVar4)) {
      *(undefined2 *)0xd0 = 0xfdf3;
    }
    uVar3 = *(undefined2 *)0xd0;
  }
  return uVar3;
}


// ---- FUN_00e6_0bbb @ 00e6:0bbb

undefined2
FUN_00e6_0bbb(undefined1 param_1,uint param_2,undefined4 param_3,undefined4 param_4,
             undefined4 *param_5)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined4 uVar3;
  undefined2 *puVar4;
  undefined2 uVar5;
  uint uVar6;
  undefined2 uVar7;
  int iVar8;
  undefined4 *puVar9;
  int iVar10;
  undefined1 *puVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  undefined2 unaff_DS;
  
  if ((param_2 == 0) || (param_3._2_2_ != 0 || (int)param_3 != 0)) {
    if (param_2 < 2) {
      *(undefined2 *)0xd4 = 0;
      *(undefined2 *)0xd6 = 0;
      uVar6 = SYSL_0087(0,0x11,0,0xd4,unaff_DS);
      *(uint *)0xe6 = uVar6;
      if (uVar6 < 0x8000) {
        puVar2 = (undefined1 *)*(undefined4 *)0xd4;
        puVar11 = (undefined1 *)puVar2;
        for (iVar8 = 0x11; iVar8 != 0; iVar8 = iVar8 + -1) {
          puVar1 = puVar11;
          puVar11 = puVar11 + 1;
          *puVar1 = 0;
        }
        uVar6 = FILEL_0000((int)*(undefined4 *)0xd4,(int)((ulong)*(undefined4 *)0xd4 >> 0x10));
        *(uint *)0xe6 = uVar6;
        if (uVar6 < 0x8000) {
          uVar5 = (undefined2)((ulong)param_5 >> 0x10);
          puVar9 = (undefined4 *)param_5;
          uVar6 = FUN_00e6_05f1(puVar9,uVar5);
          *(uint *)0xe6 = uVar6;
          if (uVar6 < 0x8000) {
            *(undefined2 *)0xe6 = 2;
            *(undefined2 *)0xe4 = 0;
            while ((*(uint *)0xe4 < param_2 && (1 < *(int *)0xe6))) {
              uVar3 = *(undefined4 *)((int)param_3 + *(uint *)0xe4 * 4);
              uVar7 = (undefined2)((ulong)*(undefined4 *)0xd4 >> 0x10);
              iVar8 = (int)*(undefined4 *)0xd4;
              *(undefined2 *)(iVar8 + 4) = (int)uVar3;
              *(undefined2 *)(iVar8 + 6) = (int)((ulong)uVar3 >> 0x10);
              uVar7 = FUN_00e6_07c8((int)*(undefined4 *)0xd4,
                                    (int)((ulong)*(undefined4 *)0xd4 >> 0x10),(int)*param_5,
                                    (int)((ulong)*param_5 >> 0x10));
              *(undefined2 *)0xe6 = uVar7;
              *(int *)0xe4 = *(int *)0xe4 + 1;
            }
            if (1 < *(int *)0xe6) {
              uVar7 = (undefined2)((ulong)*param_5 >> 0x10);
              iVar8 = (int)*param_5;
              *(int *)0xd8 = iVar8;
              *(undefined2 *)0xda = uVar7;
              uVar3 = *(undefined4 *)(iVar8 + 0x18);
              uVar12 = (undefined2)((ulong)uVar3 >> 0x10);
              iVar8 = (int)uVar3;
              *(int *)0xdc = iVar8;
              *(undefined2 *)0xde = uVar12;
              uVar3 = *(undefined4 *)*(undefined4 *)0xd4;
              *(undefined2 *)(iVar8 + 0x10) = (int)uVar3;
              *(undefined2 *)(iVar8 + 0x12) = (int)((ulong)uVar3 >> 0x10);
              uVar13 = (undefined2)((ulong)*(undefined4 *)0xd4 >> 0x10);
              iVar10 = (int)*(undefined4 *)0xd4;
              uVar7 = *(undefined2 *)(iVar10 + 10);
              *(undefined2 *)(iVar8 + 0x14) = *(undefined2 *)(iVar10 + 8);
              *(undefined2 *)(iVar8 + 0x16) = uVar7;
              uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar8 + 4) >> 0x10);
              iVar8 = (int)*(undefined4 *)(iVar8 + 4);
              *(int *)0xe0 = iVar8;
              *(undefined2 *)0xe2 = uVar7;
              *(undefined1 *)(iVar8 + 9) = param_1;
            }
            uVar6 = SYSL_0090((int)*(undefined4 *)0xd4,(int)((ulong)*(undefined4 *)0xd4 >> 0x10));
            *(uint *)0xe8 = uVar6;
            if ((1 < *(int *)0xe6) && (0x7fff < uVar6)) {
              *(undefined2 *)0xe6 = 0xfdfa;
            }
            if (*(uint *)0xe6 < 0x8000) {
              uVar7 = (undefined2)((ulong)param_4 >> 0x10);
              uVar6 = MENUL_0000((int)param_4,uVar7);
              *(uint *)0xe6 = uVar6;
              if (0x7fff < uVar6) {
                uVar7 = FUN_00e6_09b3((int)*param_5,(int)((ulong)*param_5 >> 0x10));
                *(undefined2 *)0xe8 = uVar7;
                *(undefined2 *)param_5 = 0;
                *(undefined2 *)((int)puVar9 + 2) = 0;
                return 0xfdf5;
              }
              puVar4 = (undefined2 *)*(undefined4 *)0xdc;
              *puVar4 = (int)param_4;
              ((undefined2 *)puVar4)[1] = uVar7;
              return 2;
            }
          }
          uVar7 = FUN_00e6_09b3((int)*param_5,(int)((ulong)*param_5 >> 0x10));
          *(undefined2 *)0xe8 = uVar7;
          *(undefined2 *)param_5 = 0;
          *(undefined2 *)((int)puVar9 + 2) = 0;
          uVar5 = *(undefined2 *)0xe6;
        }
        else {
          uVar5 = 0xfdfc;
        }
      }
      else {
        uVar5 = 0xfdfe;
      }
    }
    else {
      uVar5 = 0xfdfd;
    }
  }
  else {
    uVar5 = 0x106;
  }
  return uVar5;
}


