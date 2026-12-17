// ---- DEHK03_29_MAY_84_0002 @ 017a:0002

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far DEHK03_29_MAY_84_0002(undefined4 param_1)

{
  char cVar1;
  byte bVar2;
  undefined4 uVar3;
  undefined1 *puVar4;
  int iVar5;
  undefined1 *puVar6;
  undefined2 uVar7;
  int iVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  char local_18;
  byte local_17;
  
  uVar7 = _UNK_017a_0000;
  uVar9 = (undefined2)((ulong)param_1 >> 0x10);
  iVar8 = (int)param_1;
  uVar10 = (undefined2)((ulong)*(undefined4 *)(iVar8 + 2) >> 0x10);
  iVar5 = (int)*(undefined4 *)(iVar8 + 2);
  uVar3 = *(undefined4 *)(iVar8 + 0x1a);
  puVar4 = (undefined1 *)*(undefined4 *)(iVar8 + 6);
  uVar9 = (undefined2)((ulong)puVar4 >> 0x10);
  puVar6 = (undefined1 *)puVar4;
  puVar6[0x12] = 1;
  *(undefined2 *)(puVar6 + 0x13) = 0x16;
  puVar6[0x15] = 1;
  puVar6[0x16] = 0;
  puVar6[0x1b] = 0;
  puVar6[0x20] = 2;
  *(undefined2 *)(puVar6 + 0x21) = 8;
  *(undefined2 *)(puVar6 + 0x1c) = 0;
  *(undefined2 *)(puVar6 + 0x1e) = 0;
  *(undefined2 *)(puVar6 + 0x25) = 0x96;
  *(undefined2 *)(puVar6 + 0x23) = 0xe7;
  *puVar4 = 4;
  *(undefined2 *)(puVar6 + 1) = 0x12;
  *(undefined2 *)(puVar6 + 3) = 0;
  puVar6[5] = 3;
  *(undefined2 *)(puVar6 + 6) = 0x28;
  *(undefined2 *)(puVar6 + 8) = 0;
  *(undefined2 *)(puVar6 + 10) = 0;
  *(undefined2 *)(puVar6 + 0xc) = 0x96;
  *(undefined2 *)(puVar6 + 0xe) = 0xe7;
  *(undefined2 *)(puVar6 + 0x10) = 0;
  cVar1 = *(char *)((int)uVar3 + 0x27);
  *(undefined2 *)(puVar6 + 0x17) = 0x3ffe;
  if (cVar1 == '\0') {
    *(undefined2 *)(puVar6 + 0x17) = 0x4000;
  }
  else {
    local_17 = 0;
    local_18 = '\0';
    while ((local_18 == '\0' && (local_17 < 0xf))) {
      if (*(char *)((uint)local_17 * 8) == cVar1) {
        local_18 = -1;
      }
      else {
        local_17 = local_17 + 1;
      }
    }
    if ((local_18 == -1) && (bVar2 = *(byte *)((uint)local_17 * 8 + 3), bVar2 < 3)) {
                    /* WARNING: Switch is manually overridden */
      switch(bVar2) {
      case 0:
        *(undefined2 *)(puVar6 + 0x25) = *(undefined2 *)((uint)local_17 * 8 + 6);
        uVar7 = *(undefined2 *)((uint)local_17 * 8 + 4);
        break;
      case 1:
        *(undefined2 *)(puVar6 + 0x25) = *(undefined2 *)(iVar5 + 0x5e);
        uVar7 = *(undefined2 *)(iVar5 + 0x60);
        break;
      case 2:
        *(undefined2 *)(puVar6 + 0x25) = *(undefined2 *)(iVar5 + 0x5a);
        uVar7 = *(undefined2 *)(iVar5 + 0x5c);
      }
      *(undefined2 *)(puVar6 + 0x23) = uVar7;
      *(undefined2 *)(puVar6 + 0xc) = *(undefined2 *)(puVar6 + 0x25);
      *(undefined2 *)(puVar6 + 0xe) = *(undefined2 *)(puVar6 + 0x23);
    }
  }
  return 2;
}


// ---- DEHK03_29_MAY_84_0335 @ 017a:0335

int __stdcall16far DEHK03_29_MAY_84_0335(undefined4 param_1)

{
  int iVar1;
  uint uVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  int iVar8;
  undefined2 local_1e;
  
  local_1e = 2;
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  uVar6 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 2) >> 0x10);
  iVar8 = (int)*(undefined4 *)(iVar4 + 2);
  uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0x1a) >> 0x10);
  iVar1 = (int)*(undefined4 *)(iVar4 + 0x1a);
  *(undefined2 *)(iVar1 + 0x21) = 3;
  *(undefined2 *)(iVar1 + 0xf) = 0x200;
  *(undefined2 *)(iVar1 + 0x1b) = 0;
  *(undefined2 *)(iVar1 + 0x1f) = 0;
  *(undefined2 *)(iVar1 + 0x17) = 0;
  *(undefined2 *)(iVar1 + 0x29) = 0x1a;
  *(undefined2 *)(iVar1 + 0x2b) = 6;
  *(undefined2 *)(iVar1 + 0x2d) = 8;
  *(undefined2 *)(iVar1 + 0x33) = 0;
  *(undefined2 *)(iVar1 + 0x35) = 0;
  *(undefined2 *)(iVar1 + 0x37) = 0;
  *(undefined2 *)(iVar1 + 0x39) = 0;
  *(undefined2 *)(iVar1 + 0x3b) = 0;
  *(undefined2 *)(iVar1 + 0x23) = *(undefined2 *)(iVar8 + 0x5a);
  *(undefined2 *)(iVar1 + 0x25) = *(undefined2 *)(iVar8 + 0x5c);
  iVar3 = *(int *)(iVar1 + 0x19);
  *(undefined2 *)(iVar1 + 8) = 0;
  *(undefined2 *)(iVar1 + 10) = 0;
  iVar3 = ((uint)(iVar3 * 0x1a) / 0x200 + 1) * 0x200;
  *(int *)(iVar1 + 8) = iVar3 + 0x1600;
  *(uint *)(iVar1 + 10) = (uint)(0xebff < iVar3 + 0x200U);
  *(undefined2 *)(iVar4 + 0x140) = 0;
  *(undefined2 *)(iVar4 + 0x142) = 0;
  iVar3 = *(int *)(iVar1 + 0x15);
  *(undefined2 *)(iVar4 + 0x60) = 0;
  *(undefined2 *)(iVar4 + 0x62) = 0;
  uVar2 = SYSL_0087(0,iVar3 * 5,0,iVar4 + 0x60,uVar5);
  if (uVar2 < 0x8000) {
    *(undefined1 *)*(undefined4 *)(iVar4 + 0x60) = 3;
  }
  else {
    local_1e = -0x179;
  }
  *(undefined2 *)(iVar4 + 0x74) = 0;
  *(undefined2 *)(iVar4 + 0x76) = 0;
  if (-1 < local_1e) {
    uVar2 = SYSL_0087(0,*(int *)(iVar1 + 0x19) * 0x1a,0,iVar4 + 0x74,uVar5);
    if (0x7fff < uVar2) {
      local_1e = -0x114;
    }
  }
  *(undefined2 *)(iVar4 + 0x88) = 0;
  *(undefined2 *)(iVar4 + 0x8a) = 0;
  if (-1 < local_1e) {
    uVar2 = SYSL_0087(0,*(int *)(iVar1 + 0x1d) * 8,0,iVar4 + 0x88,uVar5);
    if (0x7fff < uVar2) {
      local_1e = -0x179;
    }
  }
  if (local_1e < 0) {
    iVar8 = (int)((ulong)*(undefined4 *)(iVar4 + 0x74) >> 0x10);
    iVar3 = (int)*(undefined4 *)(iVar4 + 0x74);
    if (iVar8 != 0 || iVar3 != 0) {
      SYSL_0090(iVar3,iVar8);
    }
    iVar8 = (int)((ulong)*(undefined4 *)(iVar4 + 0x60) >> 0x10);
    iVar3 = (int)*(undefined4 *)(iVar4 + 0x60);
    if (iVar8 != 0 || iVar3 != 0) {
      SYSL_0090(iVar3,iVar8);
    }
  }
  else {
    DEHK03_29_MAY_84_0536(iVar4,uVar5);
    *(undefined1 *)(iVar8 + 4) = 0xff;
  }
  return local_1e;
}


// ---- DEHK03_29_MAY_84_0536 @ 017a:0536

void __stdcall16far DEHK03_29_MAY_84_0536(undefined4 param_1)

{
  undefined2 uVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  uVar5 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 0x1a) >> 0x10);
  iVar2 = (int)*(undefined4 *)(iVar3 + 0x1a);
  *(undefined2 *)(iVar3 + 0x78) = 0xf;
  *(undefined2 *)(iVar3 + 0x7a) = 0x1a;
  *(undefined2 *)(iVar3 + 0x7c) = *(undefined2 *)(iVar2 + 0x1b);
  uVar1 = *(undefined2 *)(iVar2 + 0x19);
  *(undefined2 *)(iVar3 + 0x7e) = uVar1;
  *(undefined2 *)(iVar3 + 0x82) = uVar1;
  *(undefined2 *)(iVar3 + 0x84) = 0x40;
  *(undefined2 *)(iVar3 + 0x86) = 0x9d8;
  *(undefined2 *)(iVar3 + 0x8e) = 8;
  *(undefined2 *)(iVar3 + 0x90) = *(undefined2 *)(iVar2 + 0x1f);
  uVar1 = *(undefined2 *)(iVar2 + 0x1d);
  *(undefined2 *)(iVar3 + 0x92) = uVar1;
  *(undefined2 *)(iVar3 + 0x96) = uVar1;
  *(undefined2 *)(iVar3 + 0x98) = 1;
  *(undefined2 *)(iVar3 + 0x9a) = 0x1fff;
  *(undefined2 *)(iVar3 + 0x66) = 5;
  *(undefined2 *)(iVar3 + 0x68) = *(undefined2 *)(iVar2 + 0x17);
  uVar1 = *(undefined2 *)(iVar2 + 0x15);
  *(undefined2 *)(iVar3 + 0x6a) = uVar1;
  *(undefined2 *)(iVar3 + 0x6e) = uVar1;
  *(undefined2 *)(iVar3 + 0x70) = 1;
  *(undefined2 *)(iVar3 + 0x72) = 0x3333;
  return;
}


// ---- DEHK03_29_MAY_84_062b @ 017a:062b

undefined2 __stdcall16far DEHK03_29_MAY_84_062b(undefined4 param_1)

{
  int iVar1;
  uint uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 local_a;
  
  local_a = 2;
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  uVar5 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 2) >> 0x10);
  iVar1 = (int)*(undefined4 *)(iVar3 + 2);
  uVar2 = DEHK03_29_MAY_84_0dc7(iVar3,uVar4);
  if (0x7fff < uVar2) {
    local_a = 0xfeca;
  }
  uVar2 = DEHK03_29_MAY_84_0ec0(iVar3,uVar4);
  if (0x7fff < uVar2) {
    local_a = 0xfeca;
  }
  *(undefined1 *)(iVar1 + 5) = 0;
  *(undefined1 *)(iVar1 + 6) = 0;
  *(undefined1 *)(iVar1 + 4) = 0;
  return local_a;
}


// ---- DEHK03_29_MAY_84_068c @ 017a:068c

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far DEHK03_29_MAY_84_068c(undefined4 param_1)

{
  undefined4 *puVar1;
  int iVar2;
  undefined4 *puVar3;
  uint uVar4;
  int iVar5;
  int iVar6;
  undefined4 *puVar7;
  undefined4 *puVar8;
  undefined2 uVar9;
  undefined2 unaff_SS;
  undefined4 *local_c;
  undefined4 *local_8;
  undefined2 uStack_6;
  
  uVar9 = (undefined2)((ulong)param_1 >> 0x10);
  iVar6 = (int)param_1;
  puVar3 = (undefined4 *)*(undefined4 *)(iVar6 + 0x1a);
  uStack_6 = (undefined2)((ulong)puVar3 >> 0x10);
  local_8 = (undefined4 *)puVar3;
  *(undefined2 *)(local_8 + 2) = 0;
  *(undefined2 *)((int)local_8 + 10) = 0;
  *(undefined2 *)(local_8 + 3) = 0x200;
  *(undefined1 *)((int)local_8 + 0xe) = 0;
  uVar4 = FILEL_003f((undefined1 *)((int)local_8 + 0xe),uStack_6,local_8 + 3,uStack_6,
                     (undefined1 *)((int)local_8 + 0xf),uStack_6,local_8 + 2,uStack_6,
                     *(undefined2 *)(local_8 + 1),*(undefined2 *)((int)local_8 + 6),(int)*puVar3,
                     (int)((ulong)*puVar3 >> 0x10));
  if (uVar4 < 0x8000) {
    if (*(char *)((int)local_8 + 0xe) == -1) {
      return 0xfee4;
    }
    if (0x200 < *(uint *)((int)local_8 + 0xf)) {
      iVar2 = *(int *)((int)local_8 + 0xf);
      uVar4 = SYSL_0087(0,iVar2 + 0xf,0,&local_c,unaff_SS);
      if (0x7fff < uVar4) {
        return 0xfe87;
      }
      puVar8 = (undefined4 *)local_c;
      puVar7 = local_8;
      for (iVar5 = 0xf; iVar5 != 0; iVar5 = iVar5 + -1) {
        puVar1 = puVar8;
        puVar8 = (undefined4 *)((int)puVar8 + 1);
        puVar3 = puVar7;
        puVar7 = (undefined4 *)((int)puVar7 + 1);
        *(undefined1 *)puVar1 = *(undefined1 *)puVar3;
      }
      uVar4 = SYSL_0090(local_8,uStack_6);
      if (0x7fff < uVar4) {
        DEHK07_31_OCT_83_0002(0xfeca,iVar6,uVar9);
      }
      uStack_6 = (undefined2)((ulong)local_c >> 0x10);
      local_8 = (undefined4 *)local_c;
      *(undefined2 *)(iVar6 + 0x1a) = local_8;
      *(undefined2 *)(iVar6 + 0x1c) = uStack_6;
      *(undefined2 *)(local_8 + 2) = 0;
      *(undefined2 *)((int)local_8 + 10) = 0;
      *(int *)(local_8 + 3) = iVar2;
      *(undefined1 *)((int)local_8 + 0xe) = 0;
      uVar4 = FILEL_003f((undefined1 *)((int)local_8 + 0xe),uStack_6,local_8 + 3,uStack_6,
                         (undefined1 *)((int)local_8 + 0xf),uStack_6,local_8 + 2,uStack_6,
                         *(undefined2 *)(local_8 + 1),*(undefined2 *)((int)local_8 + 6),
                         (int)*local_c,(int)((ulong)*local_c >> 0x10));
      if (0x7fff < uVar4) goto LAB_017a_07e1;
      if (*(char *)((int)local_8 + 0xe) == -1) {
        return 0xfee4;
      }
    }
    uVar9 = 2;
  }
  else {
LAB_017a_07e1:
    uVar9 = 0xfee6;
  }
  return uVar9;
}


// ---- DEHK03_29_MAY_84_07ff @ 017a:07ff

int __stdcall16far
DEHK03_29_MAY_84_07ff(undefined2 *param_1,undefined2 param_2,undefined2 param_3,undefined4 param_4)

{
  undefined2 *puVar1;
  int iVar2;
  uint uVar3;
  undefined2 *puVar4;
  undefined2 *puVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  undefined2 *local_8;
  
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  *param_1 = 0;
  ((undefined2 *)param_1)[1] = 0;
  iVar2 = SYSL_0087(0,0x21a,0,&local_8,unaff_SS);
  if ((iVar2 < 0) ||
     (uVar3 = SYSL_0087(0,0x20f,0,(undefined2 *)local_8 + 0xd,(int)((ulong)local_8 >> 0x10)),
     0x7fff < uVar3)) {
    return -0x112;
  }
  uVar7 = (undefined2)((ulong)local_8 >> 0x10);
  puVar5 = (undefined2 *)local_8;
  *local_8 = 0x21a;
  *param_1 = puVar5;
  ((undefined2 *)param_1)[1] = uVar7;
  puVar5[1] = puVar5 + 0xa2;
  puVar5[2] = uVar7;
  puVar1 = *(undefined2 **)(puVar5 + 0xd);
  uVar6 = (undefined2)((ulong)puVar1 >> 0x10);
  puVar4 = (undefined2 *)puVar1;
  *puVar1 = (int)param_4;
  puVar4[1] = (int)((ulong)param_4 >> 0x10);
  puVar4[2] = param_2;
  puVar4[3] = param_3;
  iVar2 = DEHK03_29_MAY_84_068c(puVar5,uVar7);
  if (iVar2 < 0) {
    return iVar2;
  }
  iVar2 = DEHK03_29_MAY_84_0ac4((undefined2 *)local_8,(int)((ulong)local_8 >> 0x10));
  if (iVar2 < 0) {
    return iVar2;
  }
  iVar2 = DEHK03_29_MAY_84_090b((undefined2 *)local_8,(int)((ulong)local_8 >> 0x10));
  if (iVar2 < 0) {
    return iVar2;
  }
  DEHK03_29_MAY_84_0536((undefined2 *)local_8,(int)((ulong)local_8 >> 0x10));
  return iVar2;
}


// ---- DEHK03_29_MAY_84_090b @ 017a:090b

undefined2 __stdcall16far DEHK03_29_MAY_84_090b(undefined4 param_1)

{
  undefined2 uVar1;
  undefined4 *puVar2;
  undefined1 *puVar3;
  int iVar4;
  undefined4 *puVar5;
  uint uVar6;
  int iVar7;
  undefined1 *puVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  uint local_12;
  
  uVar9 = (undefined2)((ulong)param_1 >> 0x10);
  iVar7 = (int)param_1;
  puVar2 = (undefined4 *)*(undefined4 *)(iVar7 + 0x1a);
  uVar10 = (undefined2)((ulong)puVar2 >> 0x10);
  puVar5 = (undefined4 *)puVar2;
  uVar6 = SYSL_0087(0,*(int *)((int)puVar5 + 0x15) * 5,0,iVar7 + 0x60,uVar9);
  if (uVar6 < 0x8000) {
    puVar3 = (undefined1 *)*(undefined4 *)(iVar7 + 0x60);
    if (*(int *)((int)puVar5 + 0x17) == 0) {
      *puVar3 = 3;
    }
    else {
      iVar7 = *(int *)((int)puVar5 + 0x13) + 0xf;
      local_12 = 0;
      do {
        puVar8 = (undefined1 *)puVar3;
        uVar9 = (undefined2)((ulong)puVar3 >> 0x10);
        if (*(int *)((int)puVar5 + 0x17) - 1U < local_12) break;
        uVar6 = SYSL_0087(0,*(undefined2 *)((int)puVar5 + local_12 * 6 + iVar7),0,
                          puVar8 + local_12 * 5 + 1,uVar9);
        if (0x7fff < uVar6) {
          *(undefined2 *)(puVar8 + local_12 * 5 + 1) = 0;
          *(undefined2 *)(puVar8 + local_12 * 5 + 3) = 0;
          return 0xfeef;
        }
        puVar8[local_12 * 5] = 2;
        iVar4 = local_12 * 6;
        *(undefined2 *)(puVar5 + 3) = *(undefined2 *)((int)puVar5 + iVar4 + iVar7);
        uVar1 = *(undefined2 *)((int)puVar5 + iVar4 + iVar7 + 4);
        *(undefined2 *)(puVar5 + 2) = *(undefined2 *)((int)puVar5 + iVar4 + iVar7 + 2);
        *(undefined2 *)((int)puVar5 + 10) = uVar1;
        *(undefined1 *)((int)puVar5 + 0xe) = 0;
        uVar6 = FILEL_003f((int)puVar5 + 0xe,uVar10,puVar5 + 3,uVar10,
                           (int)*(undefined4 *)(puVar8 + local_12 * 5 + 1),
                           (int)((ulong)*(undefined4 *)(puVar8 + local_12 * 5 + 1) >> 0x10),
                           puVar5 + 2,uVar10,*(undefined2 *)(puVar5 + 1),
                           *(undefined2 *)((int)puVar5 + 6),(int)*puVar2,
                           (int)((ulong)*puVar2 >> 0x10));
        if (0x7fff < uVar6) {
          return 0xfee6;
        }
        if (*(char *)((int)puVar5 + 0xe) == -1) {
          return 0xfee4;
        }
        local_12 = local_12 + 1;
      } while (local_12 != 0);
      puVar8[*(int *)((int)puVar5 + 0x17) * 5] = 3;
    }
    uVar9 = 2;
  }
  else {
    *(undefined2 *)(iVar7 + 0x60) = 0;
    *(undefined2 *)(iVar7 + 0x62) = 0;
    uVar9 = 0xfe87;
  }
  return uVar9;
}


// ---- DEHK03_29_MAY_84_0ac4 @ 017a:0ac4

undefined2 __stdcall16far DEHK03_29_MAY_84_0ac4(undefined4 param_1)

{
  undefined2 uVar1;
  undefined4 *puVar2;
  undefined4 *puVar3;
  uint uVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  puVar2 = (undefined4 *)*(undefined4 *)(iVar5 + 0x1a);
  uVar7 = (undefined2)((ulong)puVar2 >> 0x10);
  puVar3 = (undefined4 *)puVar2;
  uVar4 = SYSL_0087(0,*(int *)((int)puVar3 + 0x19) * 0x1a,0,iVar5 + 0x74,uVar6);
  if (0x7fff < uVar4) {
    *(undefined2 *)(iVar5 + 0x74) = 0;
    *(undefined2 *)(iVar5 + 0x76) = 0;
    return 0xfe87;
  }
  if (*(int *)((int)puVar3 + 0x1b) == 0) {
    *(undefined2 *)((int)puVar3 + 0x1f) = 0;
  }
  else {
    if (*(int *)((int)puVar3 + 0x1f) == 0) {
      return 0xfed3;
    }
    *(int *)(puVar3 + 3) = *(int *)((int)puVar3 + 0x1b) * 0x1a;
    uVar1 = *(undefined2 *)((int)puVar3 + 0x31);
    *(undefined2 *)(puVar3 + 2) = *(undefined2 *)((int)puVar3 + 0x2f);
    *(undefined2 *)((int)puVar3 + 10) = uVar1;
    *(undefined1 *)((int)puVar3 + 0xe) = 0;
    uVar4 = FILEL_003f((int)puVar3 + 0xe,uVar7,puVar3 + 3,uVar7,(int)*(undefined4 *)(iVar5 + 0x74),
                       (int)((ulong)*(undefined4 *)(iVar5 + 0x74) >> 0x10),puVar3 + 2,uVar7,
                       *(undefined2 *)(puVar3 + 1),*(undefined2 *)((int)puVar3 + 6),(int)*puVar2,
                       (int)((ulong)*puVar2 >> 0x10));
    if (0x7fff < uVar4) {
      return 0xfee6;
    }
    if (*(char *)((int)puVar3 + 0xe) == -1) {
      return 0xfee4;
    }
  }
  return 2;
}


// ---- DEHK03_29_MAY_84_0bbc @ 017a:0bbc

uint __stdcall16far DEHK03_29_MAY_84_0bbc(undefined4 param_1)

{
  undefined4 *puVar1;
  int iVar2;
  undefined4 *puVar3;
  int iVar4;
  uint uVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  uint local_12;
  
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  iVar6 = (int)param_1;
  puVar1 = (undefined4 *)*(undefined4 *)(iVar6 + 0x1a);
  uVar8 = (undefined2)((ulong)puVar1 >> 0x10);
  puVar3 = (undefined4 *)puVar1;
  uVar5 = SYSL_0087(0,*(int *)((int)puVar3 + 0x1d) * 8,0,iVar6 + 0x88,uVar7);
  if (uVar5 < 0x8000) {
    uVar5 = DEHK03_29_MAY_84_0ac4(iVar6,uVar7);
    if (uVar5 < 0x8000) {
      uVar9 = (undefined2)((ulong)*(undefined4 *)(iVar6 + 0x88) >> 0x10);
      iVar6 = (int)*(undefined4 *)(iVar6 + 0x88);
      iVar4 = *(int *)((int)puVar3 + 0x11) + 0xf;
      if (*(int *)((int)puVar3 + 0x1f) != 0) {
        local_12 = 0;
        do {
          if (*(int *)((int)puVar3 + 0x1f) - 1U < local_12) break;
          uVar5 = SYSL_0087(0,*(undefined2 *)((int)puVar3 + local_12 * 8 + iVar4),0,
                            iVar6 + local_12 * 8,uVar9);
          if (0x7fff < uVar5) {
            *(undefined2 *)(iVar6 + local_12 * 8) = 0;
            *(undefined2 *)(iVar6 + local_12 * 8 + 2) = 0;
            goto LAB_017a_0ca3;
          }
          iVar2 = local_12 * 8;
          *(undefined2 *)(iVar6 + iVar2 + 4) = *(undefined2 *)((int)puVar3 + iVar2 + iVar4);
          *(undefined2 *)(iVar6 + iVar2 + 6) = *(undefined2 *)((int)puVar3 + iVar2 + iVar4 + 6);
          uVar7 = *(undefined2 *)((int)puVar3 + iVar2 + iVar4 + 4);
          *(undefined2 *)(puVar3 + 2) = *(undefined2 *)((int)puVar3 + iVar2 + iVar4 + 2);
          *(undefined2 *)((int)puVar3 + 10) = uVar7;
          *(undefined1 *)((int)puVar3 + 0xe) = 0;
          uVar5 = FILEL_003f((int)puVar3 + 0xe,uVar8,iVar6 + iVar2 + 4,uVar9,
                             (int)*(undefined4 *)(iVar6 + iVar2),
                             (int)((ulong)*(undefined4 *)(iVar6 + iVar2) >> 0x10),puVar3 + 2,uVar8,
                             *(undefined2 *)(puVar3 + 1),*(undefined2 *)((int)puVar3 + 6),
                             (int)*puVar1,(int)((ulong)*puVar1 >> 0x10));
          if (0x7fff < uVar5) {
            return 0xfee6;
          }
          if (*(char *)((int)puVar3 + 0xe) == -1) {
            return 0xfee4;
          }
          local_12 = local_12 + 1;
        } while (local_12 != 0);
      }
      uVar5 = 2;
    }
  }
  else {
LAB_017a_0ca3:
    uVar5 = 0xfe87;
  }
  return uVar5;
}


// ---- DEHK03_29_MAY_84_0d4a @ 017a:0d4a

int __stdcall16far DEHK03_29_MAY_84_0d4a(undefined4 param_1)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  uVar1 = *(undefined4 *)(iVar3 + 2);
  iVar2 = DEHK03_29_MAY_84_068c(iVar3,uVar4);
  if (-1 < iVar2) {
    *(undefined1 *)((int)uVar1 + 4) = 0xff;
    DEHK03_29_MAY_84_0536(iVar3,uVar4);
    iVar2 = DEHK03_29_MAY_84_0bbc(iVar3,uVar4);
    if (-1 < iVar2) {
      iVar2 = DEHK03_29_MAY_84_090b(iVar3,uVar4);
      if (-1 < iVar2) {
        *(undefined2 *)(iVar3 + 0x140) = 0;
        *(undefined2 *)(iVar3 + 0x142) = 0;
      }
    }
  }
  return iVar2;
}


// ---- DEHK03_29_MAY_84_0dc7 @ 017a:0dc7

undefined2 __stdcall16far DEHK03_29_MAY_84_0dc7(undefined4 param_1)

{
  undefined4 uVar1;
  uint uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  int iVar7;
  int iVar8;
  undefined2 local_10;
  undefined2 local_e;
  
  local_10 = 2;
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  iVar7 = (int)((ulong)*(undefined4 *)(iVar5 + 0x88) >> 0x10);
  iVar3 = (int)*(undefined4 *)(iVar5 + 0x88);
  if ((iVar7 != 0 || iVar3 != 0) && (*(int *)(iVar5 + 0x90) != 0)) {
    local_e = 0;
    do {
      if (*(int *)(iVar5 + 0x90) - 1U < local_e) break;
      uVar1 = *(undefined4 *)(iVar3 + local_e * 8);
      iVar8 = (int)((ulong)uVar1 >> 0x10);
      iVar4 = (int)uVar1;
      if (iVar8 != 0 || iVar4 != 0) {
        uVar2 = SYSL_0090(iVar4,iVar8);
        if (0x7fff < uVar2) {
          local_10 = 0xfeca;
        }
      }
      *(undefined2 *)(iVar3 + local_e * 8) = 0;
      *(undefined2 *)(iVar3 + local_e * 8 + 2) = 0;
      local_e = local_e + 1;
    } while (local_e != 0);
  }
  iVar7 = (int)((ulong)*(undefined4 *)(iVar5 + 0x74) >> 0x10);
  iVar3 = (int)*(undefined4 *)(iVar5 + 0x74);
  if (iVar7 != 0 || iVar3 != 0) {
    uVar2 = SYSL_0090(iVar3,iVar7);
    if (0x7fff < uVar2) {
      local_10 = 0xfeca;
    }
  }
  *(undefined2 *)(iVar5 + 0x74) = 0;
  *(undefined2 *)(iVar5 + 0x76) = 0;
  iVar7 = (int)((ulong)*(undefined4 *)(iVar5 + 0x88) >> 0x10);
  iVar3 = (int)*(undefined4 *)(iVar5 + 0x88);
  if (iVar7 != 0 || iVar3 != 0) {
    uVar2 = SYSL_0090(iVar3,iVar7);
    if (0x7fff < uVar2) {
      local_10 = 0xfeca;
    }
  }
  *(undefined2 *)(iVar5 + 0x88) = 0;
  *(undefined2 *)(iVar5 + 0x8a) = 0;
  return local_10;
}


// ---- DEHK03_29_MAY_84_0ec0 @ 017a:0ec0

undefined2 __stdcall16far DEHK03_29_MAY_84_0ec0(undefined4 param_1)

{
  undefined4 uVar1;
  uint uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  int iVar8;
  undefined2 local_10;
  undefined2 local_e;
  
  local_10 = 2;
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar5 + 0x60) >> 0x10);
  iVar3 = (int)*(undefined4 *)(iVar5 + 0x60);
  *(undefined2 *)(iVar5 + 0x140) = 0;
  *(undefined2 *)(iVar5 + 0x142) = 0;
  if (*(int *)(iVar5 + 0x68) != 0) {
    local_e = 0;
    do {
      if (*(int *)(iVar5 + 0x68) - 1U < local_e) break;
      uVar1 = *(undefined4 *)(iVar3 + local_e * 5 + 1);
      iVar8 = (int)((ulong)uVar1 >> 0x10);
      iVar4 = (int)uVar1;
      if (iVar8 != 0 || iVar4 != 0) {
        uVar2 = SYSL_0090(iVar4,iVar8);
        if (0x7fff < uVar2) {
          local_10 = 0xfeca;
        }
      }
      *(undefined2 *)(iVar3 + local_e * 5 + 1) = 0;
      *(undefined2 *)(iVar3 + local_e * 5 + 3) = 0;
      local_e = local_e + 1;
    } while (local_e != 0);
  }
  iVar4 = (int)((ulong)*(undefined4 *)(iVar5 + 0x60) >> 0x10);
  iVar3 = (int)*(undefined4 *)(iVar5 + 0x60);
  if (iVar4 != 0 || iVar3 != 0) {
    uVar2 = SYSL_0090(iVar3,iVar4);
    if (0x7fff < uVar2) {
      local_10 = 0xfeca;
    }
  }
  *(undefined2 *)(iVar5 + 0x60) = 0;
  *(undefined2 *)(iVar5 + 0x62) = 0;
  return local_10;
}


