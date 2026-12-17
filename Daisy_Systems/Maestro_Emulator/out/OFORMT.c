// ---- FUN_00e8_0083 @ 00e8:0083

undefined2 FUN_00e8_0083(byte param_1,int param_2,undefined1 *param_3,undefined4 param_4)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  ulong uVar4;
  uint uVar5;
  undefined2 uVar6;
  int iVar7;
  undefined1 *puVar8;
  undefined1 *puVar9;
  int unaff_DS;
  undefined1 uVar10;
  
  if (param_4._2_2_ == 0 && (int)param_4 == 0) {
    return 2;
  }
  puVar8 = (undefined1 *)param_3;
  uVar6 = (undefined2)((ulong)param_3 >> 0x10);
  if ((param_1 & 1) == 0) {
    *(undefined2 *)0xc = puVar8;
    *(undefined2 *)0xe = uVar6;
    goto LAB_00e8_00f9;
  }
  if (param_2 + 1U < 0x201) {
LAB_00e8_00c1:
    *(undefined2 *)0xc = 0x60;
    *(int *)0xe = unaff_DS;
  }
  else {
    uVar5 = SYSL_0087(0,param_2 + 1U,0,0xc,unaff_DS);
    *(uint *)0x1a = uVar5;
    if (0x7fff < uVar5) {
      param_2 = 0x200;
      goto LAB_00e8_00c1;
    }
  }
  puVar3 = (undefined1 *)*(undefined4 *)0xc;
  puVar9 = (undefined1 *)puVar3;
  for (iVar7 = param_2; iVar7 != 0; iVar7 = iVar7 + -1) {
    puVar2 = puVar9;
    puVar9 = puVar9 + 1;
    puVar1 = puVar8;
    puVar8 = puVar8 + 1;
    *puVar2 = *puVar1;
  }
  *(undefined1 *)((int)*(undefined4 *)0xc + param_2) = 0xd;
  param_2 = param_2 + 1;
LAB_00e8_00f9:
  uVar10 = 0;
  uVar6 = GIOL_002d((int)*(undefined4 *)0xc,(int)((ulong)*(undefined4 *)0xc >> 0x10),0x16,unaff_DS,
                    param_2,(int)param_4,param_4._2_2_);
  *(undefined2 *)0x1a = uVar6;
  if ((((CONCAT11(uVar10,param_1) >> 1 | CONCAT11(uVar10,param_1) << 8) & 0x100) != 0) &&
     (uVar4 = *(ulong *)0xc,
     unaff_DS + 6 != (int)(uVar4 >> 0x10) + ((uint)uVar4 >> 4) || (uVar4 & 0xf) != 0)) {
    uVar6 = SYSL_0090((int)*(undefined4 *)0xc,(int)((ulong)*(undefined4 *)0xc >> 0x10));
    *(undefined2 *)0x18 = uVar6;
  }
  return *(undefined2 *)0x1a;
}


// ---- OFORMT_015b @ 00e8:015b

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __stdcall16far OFORMT_015b(undefined2 param_1,undefined4 param_2,undefined4 param_3)

{
  undefined2 uVar1;
  uint in_AX;
  undefined2 uVar2;
  
  uVar1 = _caseD_bf;
  uVar2 = FUN_00e8_0083(in_AX & 0xff00,param_1,(int)param_2,(int)((ulong)param_2 >> 0x10),
                        (int)param_3,(int)((ulong)param_3 >> 0x10));
  *(undefined2 *)0x1c = uVar2;
  return;
}


// ---- OFORMT_017f @ 00e8:017f

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __stdcall16far OFORMT_017f(undefined2 param_1,undefined4 param_2,undefined4 param_3)

{
  undefined2 uVar1;
  undefined2 uVar2;
  
  uVar1 = _caseD_bf;
  uVar2 = FUN_00e8_0083(0xff,param_1,(int)param_2,(int)((ulong)param_2 >> 0x10),(int)param_3,
                        (int)((ulong)param_3 >> 0x10));
  *(undefined2 *)0x1e = uVar2;
  return;
}


// ---- FUN_00e8_01a3 @ 00e8:01a3

undefined2 FUN_00e8_01a3(uint *param_1,undefined1 *param_2,byte param_3,undefined2 *param_4)

{
  undefined1 *puVar1;
  byte bVar2;
  undefined2 uVar3;
  uint uVar4;
  int iVar5;
  undefined1 *puVar6;
  undefined1 *puVar7;
  undefined1 *puVar8;
  undefined2 uVar9;
  undefined2 unaff_DS;
  
  puVar8 = (undefined1 *)param_2;
  uVar9 = (undefined2)((ulong)param_2 >> 0x10);
  if (param_3 < 3) {
    uVar3 = UTNTX2_0246(puVar8,uVar9,0x20,unaff_DS,*param_4);
    *(undefined2 *)0x22 = uVar3;
  }
  else {
    bVar2 = UTNTX2_01a4(2,puVar8,uVar9,*param_4,((undefined2 *)param_4)[1]);
    *(uint *)0x20 = (uint)bVar2;
    *(undefined2 *)0x22 = 2;
  }
  if (*param_1 < *(uint *)0x20) {
    *param_1 = *(uint *)0x20;
  }
  else {
    uVar4 = *(uint *)0x20;
    if (uVar4 < *param_1) {
      puVar6 = puVar8 + uVar4;
      puVar7 = puVar8 + uVar4 + (*param_1 - uVar4);
      while( true ) {
        puVar7 = puVar7 + -1;
        puVar6 = puVar6 + -1;
        if (uVar4 == 0) break;
        uVar4 = uVar4 - 1;
        *puVar7 = *puVar6;
      }
      for (iVar5 = *param_1 - *(int *)0x20; iVar5 != 0; iVar5 = iVar5 + -1) {
        puVar1 = puVar8;
        puVar8 = puVar8 + 1;
        *puVar1 = 0x20;
      }
    }
  }
  return *(undefined2 *)0x22;
}


// ---- FUN_00e8_023b @ 00e8:023b

undefined2 __stdcall16far FUN_00e8_023b(undefined1 *param_1,uint param_2,byte *param_3)

{
  char *pcVar1;
  undefined2 uVar2;
  int iVar3;
  int iVar4;
  byte *pbVar5;
  undefined1 *puVar6;
  char *pcVar7;
  undefined2 uVar8;
  undefined2 unaff_DS;
  bool bVar9;
  int *in_stack_00000002;
  
  *param_1 = 0x2b;
  pbVar5 = (byte *)param_3;
  uVar2 = (undefined2)((ulong)param_3 >> 0x10);
                    /* WARNING: Switch is manually overridden */
  switch(param_2 & 0xff) {
  case 1:
    if ((*param_3 & 0x80) != 0) {
      *param_1 = 0x2d;
      *param_3 = -*param_3;
    }
    break;
  case 2:
    if (*(int *)param_3 < 0) {
      *param_1 = 0x2d;
      *(int *)param_3 = -*(int *)param_3;
    }
    break;
  case 4:
    if ((*(uint *)(pbVar5 + 2) & 0x8000) != 0) {
      *param_1 = 0x2d;
      *(uint *)(pbVar5 + 2) = ~*(uint *)(pbVar5 + 2);
      iVar3 = *(int *)param_3;
      *(int *)param_3 = -*(int *)param_3;
      *(uint *)(pbVar5 + 2) = (*(int *)(pbVar5 + 2) + 1) - (uint)(iVar3 != 0);
    }
  }
  if (*in_stack_00000002 != 0) {
    *in_stack_00000002 = *in_stack_00000002 + -1;
  }
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  puVar6 = (undefined1 *)param_1;
  uVar2 = FUN_00e8_01a3((int *)in_stack_00000002,(int)((ulong)in_stack_00000002 >> 0x10),puVar6 + 1,
                        uVar8,param_2,pbVar5,uVar2);
  *(undefined2 *)0x28 = uVar2;
  *(int *)0x24 = *in_stack_00000002;
  *in_stack_00000002 = *in_stack_00000002 + 1;
  bVar9 = *in_stack_00000002 == 0;
  pcVar7 = puVar6 + 1;
  iVar3 = *(int *)0x24;
  do {
    iVar4 = iVar3;
    iVar3 = iVar4;
    if (iVar4 == 0) goto LAB_00e8_02f7;
    do {
      if (iVar3 == 0) break;
      iVar3 = iVar3 + -1;
      pcVar1 = pcVar7;
      pcVar7 = pcVar7 + 1;
      bVar9 = *pcVar1 == ' ';
    } while (bVar9);
  } while (bVar9);
  iVar4 = iVar4 - iVar3;
LAB_00e8_02f7:
  *(uint *)0x26 = iVar4 - 1U;
  if (*(uint *)0x24 < iVar4 - 1U) {
    *(uint *)0x26 = *(uint *)0x24;
  }
  if (*(int *)0x26 != 0) {
    puVar6[*(int *)0x26] = *param_1;
    *param_1 = 0x20;
  }
  return 2;
}


// ---- FUN_00e8_0326 @ 00e8:0326

undefined2 FUN_00e8_0326(uint *param_1,undefined1 *param_2,byte param_3,undefined2 *param_4)

{
  undefined1 *puVar1;
  undefined2 uVar2;
  uint uVar3;
  int iVar4;
  undefined1 *puVar5;
  undefined1 *puVar6;
  undefined1 *puVar7;
  undefined2 uVar8;
  undefined2 unaff_DS;
  
  puVar7 = (undefined1 *)param_2;
  uVar8 = (undefined2)((ulong)param_2 >> 0x10);
  if (param_3 < 3) {
    uVar2 = UTNTX2_02de(puVar7,uVar8,0x2a,unaff_DS,*param_4);
  }
  else {
    uVar2 = UTNTX2_0436(puVar7,uVar8,0x2a,unaff_DS,*param_4,((undefined2 *)param_4)[1]);
  }
  *(undefined2 *)0x2c = uVar2;
  if (*param_1 < *(uint *)0x2a) {
    *param_1 = *(uint *)0x2a;
  }
  else {
    uVar3 = *(uint *)0x2a;
    if (uVar3 < *param_1) {
      puVar5 = puVar7 + uVar3;
      puVar6 = puVar7 + uVar3 + (*param_1 - uVar3);
      while( true ) {
        puVar6 = puVar6 + -1;
        puVar5 = puVar5 + -1;
        if (uVar3 == 0) break;
        uVar3 = uVar3 - 1;
        *puVar6 = *puVar5;
      }
      for (iVar4 = *param_1 - *(int *)0x2a; iVar4 != 0; iVar4 = iVar4 + -1) {
        puVar1 = puVar7;
        puVar7 = puVar7 + 1;
        *puVar1 = 0x20;
      }
    }
  }
  return *(undefined2 *)0x2c;
}


// ---- FUN_00e8_03b5 @ 00e8:03b5

undefined2 FUN_00e8_03b5(uint *param_1,undefined1 *param_2,byte *param_3)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  byte bVar3;
  undefined1 *puVar4;
  uint uVar5;
  int iVar6;
  undefined1 *puVar7;
  undefined1 *puVar8;
  undefined2 uVar9;
  undefined2 unaff_DS;
  
  bVar3 = *param_3;
  *(byte *)0x260 = bVar3;
  if (0x80 < bVar3) {
    *(undefined1 *)0x260 = 0x80;
  }
  *(undefined2 *)0x2e = 0;
  if ((uint)*(byte *)0x260 < *param_1) {
    *(int *)0x2e = *param_1 - (uint)*(byte *)0x260;
  }
  else {
    *param_1 = (uint)*(byte *)0x260;
  }
  puVar4 = *(undefined1 **)((byte *)param_3 + 1);
  puVar7 = (undefined1 *)puVar4;
  uVar9 = (undefined2)((ulong)param_2 >> 0x10);
  puVar8 = (undefined1 *)param_2;
  for (uVar5 = (uint)*(byte *)0x260; uVar5 != 0; uVar5 = uVar5 - 1) {
    puVar2 = puVar8;
    puVar8 = puVar8 + 1;
    puVar1 = puVar7;
    puVar7 = puVar7 + 1;
    *puVar2 = *puVar1;
  }
  iVar6 = *(int *)0x2e;
  if (iVar6 != 0) {
    puVar7 = (undefined1 *)param_2 + *(byte *)0x260;
    for (; iVar6 != 0; iVar6 = iVar6 + -1) {
      puVar4 = puVar7;
      puVar7 = puVar7 + 1;
      *puVar4 = 0x20;
    }
  }
  return 2;
}


// ---- FUN_00e8_042f @ 00e8:042f

undefined2 FUN_00e8_042f(uint *param_1,undefined4 param_2,undefined4 param_3)

{
  uint uVar1;
  undefined1 *puVar2;
  undefined4 uVar3;
  int iVar4;
  undefined1 *puVar5;
  undefined2 uVar6;
  undefined2 unaff_DS;
  
  *(undefined2 *)0x30 = 0x80;
  uVar3 = *(undefined4 *)((int)param_3 + 1);
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  UTPORT_0002(0x30,unaff_DS,(int)param_2,uVar6,(int)uVar3,(int)((ulong)uVar3 >> 0x10));
  if (*param_1 < *(uint *)0x30) {
    *param_1 = *(uint *)0x30;
  }
  else {
    uVar1 = *(uint *)0x30;
    if (uVar1 < *param_1) {
      puVar5 = (undefined1 *)((int)param_2 + uVar1);
      for (iVar4 = *param_1 - uVar1; iVar4 != 0; iVar4 = iVar4 + -1) {
        puVar2 = puVar5;
        puVar5 = puVar5 + 1;
        *puVar2 = 0x20;
      }
    }
  }
  return 2;
}


// ---- FUN_00e8_0482 @ 00e8:0482

undefined2 FUN_00e8_0482(uint *param_1,undefined1 *param_2,undefined2 param_3,undefined4 *param_4)

{
  undefined1 *puVar1;
  undefined2 uVar2;
  uint uVar3;
  int iVar4;
  undefined1 *puVar5;
  undefined1 *puVar6;
  undefined1 *puVar7;
  undefined2 uVar8;
  undefined2 unaff_DS;
  
  uVar8 = (undefined2)((ulong)param_2 >> 0x10);
  puVar5 = (undefined1 *)param_2;
  uVar2 = UTNTX2_03dc(puVar5,uVar8,0x32,unaff_DS,(int)*param_4,(int)((ulong)*param_4 >> 0x10));
  *(undefined2 *)0x34 = uVar2;
  if (*param_1 < *(uint *)0x32) {
    *param_1 = *(uint *)0x32;
  }
  else {
    uVar3 = *(uint *)0x32;
    if (uVar3 < *param_1) {
      puVar6 = puVar5 + uVar3;
      puVar7 = puVar5 + uVar3 + (*param_1 - uVar3);
      while( true ) {
        puVar7 = puVar7 + -1;
        puVar6 = puVar6 + -1;
        if (uVar3 == 0) break;
        uVar3 = uVar3 - 1;
        *puVar7 = *puVar6;
      }
      for (iVar4 = *param_1 - *(int *)0x32; iVar4 != 0; iVar4 = iVar4 + -1) {
        puVar1 = puVar5;
        puVar5 = puVar5 + 1;
        *puVar1 = 0x20;
      }
    }
  }
  return *(undefined2 *)0x34;
}


// ---- FUN_00e8_04f2 @ 00e8:04f2

undefined2 FUN_00e8_04f2(uint *param_1,undefined1 *param_2,undefined2 param_3,undefined1 *param_4)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  uint uVar3;
  int iVar4;
  undefined1 *puVar5;
  undefined1 *puVar6;
  undefined1 *puVar7;
  undefined2 uVar8;
  undefined2 unaff_DS;
  undefined1 in_CF;
  
  if (((CONCAT11(in_CF,*param_4) >> 1 | CONCAT11(in_CF,*param_4) << 8) & 0x100) == 0) {
    *(undefined1 *)0x261 = 0;
  }
  else {
    *(undefined1 *)0x261 = 1;
  }
  *(undefined2 *)0x36 = 0;
  uVar3 = (uint)*(byte *)((uint)*(byte *)0x261 * 6 + 0x2e8);
  if (uVar3 < *param_1) {
    *(int *)0x36 = *param_1 - uVar3;
  }
  else {
    *param_1 = (uint)*(byte *)((uint)*(byte *)0x261 * 6 + 0x2e8);
  }
  puVar6 = (undefined1 *)((uint)*(byte *)0x261 * 6 + 0x2e9);
  uVar8 = (undefined2)((ulong)param_2 >> 0x10);
  puVar5 = (undefined1 *)param_2;
  puVar7 = puVar5 + *(int *)0x36;
  for (uVar3 = (uint)*(byte *)((uint)*(byte *)0x261 * 6 + 0x2e8); uVar3 != 0; uVar3 = uVar3 - 1) {
    puVar2 = puVar7;
    puVar7 = puVar7 + 1;
    puVar1 = puVar6;
    puVar6 = puVar6 + 1;
    *puVar2 = *puVar1;
  }
  iVar4 = *(int *)0x36;
  if (iVar4 != 0) {
    for (; iVar4 != 0; iVar4 = iVar4 + -1) {
      puVar1 = puVar5;
      puVar5 = puVar5 + 1;
      *puVar1 = 0x20;
    }
  }
  return 2;
}


// ---- FUN_00e8_057e @ 00e8:057e

undefined2 FUN_00e8_057e(undefined2 *param_1,undefined1 *param_2,char param_3,byte *param_4)

{
  undefined1 *puVar1;
  char *pcVar2;
  undefined1 *puVar3;
  undefined1 *puVar4;
  undefined2 uVar5;
  int iVar6;
  int iVar7;
  uint uVar8;
  byte *pbVar9;
  undefined2 *puVar10;
  undefined1 *puVar11;
  char *pcVar12;
  undefined1 *puVar13;
  undefined1 *puVar14;
  undefined2 uVar15;
  undefined2 uVar16;
  undefined2 unaff_DS;
  undefined1 in_ZF;
  
  pcVar12 = (char *)0x2f4;
  iVar6 = 7;
  do {
    iVar7 = iVar6;
    iVar6 = iVar7;
    if (iVar7 == 0) goto LAB_00e8_0597;
    do {
      if (iVar6 == 0) break;
      iVar6 = iVar6 + -1;
      pcVar2 = pcVar12;
      pcVar12 = pcVar12 + 1;
      in_ZF = param_3 == *pcVar2;
    } while (!(bool)in_ZF);
  } while (!(bool)in_ZF);
  iVar7 = iVar7 - iVar6;
LAB_00e8_0597:
  uVar8 = iVar7 - 1;
  *(uint *)0x38 = uVar8;
  puVar13 = (undefined1 *)param_2;
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  if ((uVar8 < 7) && ((*param_4 < 5 || (4 < uVar8)))) {
    uVar15 = (undefined2)((ulong)param_4 >> 0x10);
    pbVar9 = (byte *)param_4;
    if (*(int *)(pbVar9 + 3) != 0 || *(int *)(pbVar9 + 1) != 0) {
      puVar11 = (undefined1 *)0x262;
      for (iVar6 = 4; iVar6 != 0; iVar6 = iVar6 + -1) {
        puVar1 = puVar11;
        puVar11 = puVar11 + 1;
        *puVar1 = 0;
      }
      if (*param_4 < 5) {
        puVar1 = *(undefined1 **)(pbVar9 + 1);
        puVar11 = (undefined1 *)puVar1;
        puVar14 = (undefined1 *)0x262;
        for (uVar8 = (uint)*param_4; uVar8 != 0; uVar8 = uVar8 - 1) {
          puVar4 = puVar14;
          puVar14 = puVar14 + 1;
          puVar3 = puVar11;
          puVar11 = puVar11 + 1;
          *puVar4 = *puVar3;
        }
      }
      *(undefined2 *)0x3a = 2;
      puVar10 = (undefined2 *)param_1;
      uVar16 = (undefined2)((ulong)param_1 >> 0x10);
                    /* WARNING: Switch is manually overridden */
      switch(*(undefined2 *)0x38) {
      case 0:
        uVar5 = FUN_00e8_01a3(puVar10,uVar16,puVar13,uVar5,*(undefined2 *)param_4,0x262,unaff_DS);
        break;
      case 1:
        uVar5 = FUN_00e8_023b(uVar16,puVar13);
        break;
      case 2:
        uVar5 = FUN_00e8_0326(puVar10,uVar16,puVar13,uVar5,*(undefined2 *)param_4,0x262,unaff_DS);
        break;
      case 3:
        uVar5 = FUN_00e8_0482(puVar10,uVar16,puVar13,uVar5,*(undefined2 *)param_4,0x262,unaff_DS);
        break;
      case 4:
        uVar5 = FUN_00e8_04f2(puVar10,uVar16,puVar13,uVar5,*(undefined2 *)param_4,0x262,unaff_DS);
        break;
      case 5:
        uVar5 = FUN_00e8_03b5(puVar10,uVar16,puVar13,uVar5,pbVar9,uVar15);
        break;
      case 6:
        uVar5 = FUN_00e8_042f(puVar10,uVar16,puVar13,uVar5,pbVar9,uVar15);
      }
      *(undefined2 *)0x3a = uVar5;
      return *(undefined2 *)0x3a;
    }
  }
  puVar11 = (undefined1 *)0x2fb;
  for (iVar6 = 2; iVar6 != 0; iVar6 = iVar6 + -1) {
    puVar3 = puVar13;
    puVar13 = puVar13 + 1;
    puVar1 = puVar11;
    puVar11 = puVar11 + 1;
    *puVar3 = *puVar1;
  }
  *param_1 = 2;
  return 0xffff;
}


// ---- FUN_00e8_06d2 @ 00e8:06d2

undefined2 FUN_00e8_06d2(int *param_1,byte *param_2,uint param_3,int *param_4,undefined4 param_5)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 unaff_DS;
  
  uVar3 = (undefined2)((ulong)param_5 >> 0x10);
  iVar2 = (int)param_5;
  *param_2 = *(byte *)(iVar2 + *param_4) & 0xdf;
  *param_1 = 0;
  if ((*param_4 + 2U < param_3) && (*(char *)(iVar2 + *param_4 + 1) == ':')) {
    iVar1 = *param_4 + 2;
    while( true ) {
      *(int *)0x3c = iVar1;
      *(undefined1 *)0x266 = *(undefined1 *)(iVar2 + iVar1);
      if (((param_3 <= *(uint *)0x3c) || (*(byte *)0x266 < 0x30)) || (0x39 < *(byte *)0x266)) break;
      *param_1 = *param_1 * 10 + (uint)(byte)(*(char *)0x266 - 0x30);
      iVar1 = *(int *)0x3c + 1;
    }
    if (*param_4 + 2 != *(int *)0x3c) {
      *param_4 = *(int *)0x3c + -1;
    }
  }
  return 2;
}


// ---- OFORMT_077e @ 00e8:077e

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far
OFORMT_077e(undefined4 param_1,uint param_2,uint *param_3,undefined2 param_4,undefined4 param_5,
           uint param_6,undefined4 param_7)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  char cVar3;
  undefined4 uVar4;
  undefined2 uVar5;
  int iVar6;
  undefined1 *puVar7;
  undefined1 *puVar8;
  undefined2 uVar9;
  
  uVar5 = _caseD_bf;
  *(undefined2 *)0x40 = param_4;
  *(undefined2 *)0x42 = (int)param_5;
  *(undefined2 *)0x44 = (int)((ulong)param_5 >> 0x10);
  *(undefined2 *)0x4a = 0;
  *param_3 = 0;
  *(undefined2 *)0x46 = 0;
  while( true ) {
    if (param_6 <= *(uint *)0x46) {
      return 2;
    }
    if (*(uint *)0x40 <= *param_3) break;
    uVar9 = (undefined2)((ulong)param_7 >> 0x10);
    iVar6 = (int)param_7;
    cVar3 = *(char *)(iVar6 + *(uint *)0x46);
    if (cVar3 == '%') {
      if (*(uint *)0x4a < param_2) {
        *(int *)0x4c = (int)param_1 + *(uint *)0x4a * 5;
        *(undefined2 *)0x4e = (int)((ulong)param_1 >> 0x10);
      }
      else {
        *(undefined2 *)0x4c = 0;
        *(undefined2 *)0x4e = 0;
      }
      if (*(uint *)0x4a < param_2 - 1) {
        *(int *)0x4a = *(int *)0x4a + 1;
      }
      *(int *)0x46 = *(int *)0x46 + 1;
      uVar9 = FUN_00e8_06d2(0x50,uVar5,0x2e7,uVar5,param_6,0x46,uVar5,iVar6,uVar9);
      *(undefined2 *)0x52 = uVar9;
      if (0x80 < *(uint *)0x50) {
        *(undefined2 *)0x50 = 0x80;
      }
      uVar9 = FUN_00e8_057e(0x50,uVar5,0x267,uVar5,*(undefined2 *)0x2e7,(int)*(undefined4 *)0x4c,
                            (int)((ulong)*(undefined4 *)0x4c >> 0x10));
      *(undefined2 *)0x52 = uVar9;
      if (*(uint *)0x40 < *(int *)0x50 + *param_3) {
        *(int *)0x50 = *(uint *)0x40 - *param_3;
      }
      uVar4 = *(undefined4 *)0x42;
      puVar8 = (undefined1 *)((int)uVar4 + *param_3);
      puVar7 = (undefined1 *)0x267;
      for (iVar6 = *(int *)0x50; iVar6 != 0; iVar6 = iVar6 + -1) {
        puVar2 = puVar8;
        puVar8 = puVar8 + 1;
        puVar1 = puVar7;
        puVar7 = puVar7 + 1;
        *puVar2 = *puVar1;
      }
      *param_3 = *param_3 + *(int *)0x50;
    }
    else {
      if ((cVar3 == '\\') && (*(uint *)0x46 < param_6 - 1)) {
        *(int *)0x46 = *(int *)0x46 + 1;
      }
      *(undefined1 *)((int)*(undefined4 *)0x42 + *param_3) = *(undefined1 *)(iVar6 + *(int *)0x46);
      *param_3 = *param_3 + 1;
    }
    *(int *)0x46 = *(int *)0x46 + 1;
  }
  return 0xffff;
}


// ---- OFORMT_08ca @ 00e8:08ca

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far
OFORMT_08ca(undefined4 param_1,undefined2 param_2,undefined2 param_3,undefined4 param_4,
           undefined4 param_5)

{
  undefined2 uVar1;
  undefined2 uVar2;
  
  uVar1 = _caseD_bf;
  uVar2 = OFORMT_077e((int)param_1,(int)((ulong)param_1 >> 0x10),param_2,0x54,_caseD_bf,0x1fe,0x60,
                      _caseD_bf,param_3,(int)param_4,(int)((ulong)param_4 >> 0x10));
  *(undefined2 *)0x58 = uVar2;
  uVar2 = FUN_00e8_0083(0,*(undefined2 *)0x54,0x60,uVar1,(int)param_5,(int)((ulong)param_5 >> 0x10))
  ;
  *(undefined2 *)0x56 = uVar2;
  if (-1 < *(int *)0x58) {
    *(undefined2 *)0x58 = uVar2;
  }
  return *(undefined2 *)0x58;
}


// ---- OFORMT_0922 @ 00e8:0922

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far
OFORMT_0922(undefined4 param_1,undefined2 param_2,undefined2 param_3,undefined4 param_4,
           undefined4 param_5)

{
  undefined2 uVar1;
  undefined2 uVar2;
  
  uVar1 = _caseD_bf;
  uVar2 = OFORMT_077e((int)param_1,(int)((ulong)param_1 >> 0x10),param_2,0x5a,_caseD_bf,0x1fe,0x60,
                      _caseD_bf,param_3,(int)param_4,(int)((ulong)param_4 >> 0x10));
  *(undefined2 *)0x5e = uVar2;
  uVar2 = FUN_00e8_0083(0xff,*(undefined2 *)0x5a,0x60,uVar1,(int)param_5,
                        (int)((ulong)param_5 >> 0x10));
  *(undefined2 *)0x5c = uVar2;
  if (-1 < *(int *)0x5e) {
    *(undefined2 *)0x5e = uVar2;
  }
  return *(undefined2 *)0x5e;
}


