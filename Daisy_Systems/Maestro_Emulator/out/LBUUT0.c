// ---- LBUUT0_0002 @ 00d6:0002

void __stdcall16far LBUUT0_0002(int *param_1)

{
  char *pcVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 *puVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  int iVar7;
  undefined2 unaff_SS;
  undefined2 local_32;
  undefined2 local_30;
  uint local_2e [17];
  undefined4 *local_c;
  undefined2 uStack_a;
  undefined4 *local_8;
  
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  if (((int *)param_1)[1] != 0 || *param_1 != 0) {
    local_8 = *(undefined4 **)param_1;
    uStack_a = (undefined2)((ulong)local_8 >> 0x10);
    puVar4 = (undefined4 *)local_8;
    local_c = puVar4 + 8;
    if (*(char *)((int)puVar4 + 0x19) != '\0') {
      *(undefined1 *)(puVar4 + 6) = 0;
      do {
        uVar6 = (undefined2)((ulong)local_8 >> 0x10);
        puVar4 = (undefined4 *)local_8;
        if ((byte)(*(char *)((int)puVar4 + 0x19) - 1U) < *(byte *)(puVar4 + 6)) break;
        iVar3 = (uint)*(byte *)(puVar4 + 6) * 0x26;
        if (*(int *)((int)local_c + iVar3 + 2) != 0 || *(int *)((int)local_c + iVar3) != 0) {
          local_32 = 0;
          local_30 = 0;
          local_2e[0] = (uint)*(byte *)((int)local_c + (uint)*(byte *)(puVar4 + 6) * 0x26 + 6);
          iVar3 = (uint)*(byte *)(puVar4 + 6) * 0x26;
          if ((*(uint *)((int)local_c + iVar3 + 4) & 2) != 0) {
            FILEL_0048(local_2e,unaff_SS,(int)local_c + iVar3 + 6,uStack_a,&local_32,unaff_SS,
                       *(undefined2 *)((int)local_c + iVar3),
                       *(undefined2 *)((int)local_c + iVar3 + 2),(int)*local_8,
                       (int)((ulong)*local_8 >> 0x10));
          }
          iVar3 = (uint)*(byte *)((undefined4 *)local_8 + 6) * 0x26;
          FILEL_002d(*(undefined2 *)((int)local_c + iVar3),*(undefined2 *)((int)local_c + iVar3 + 2)
                     ,(int)*local_8,(int)((ulong)*local_8 >> 0x10));
          iVar3 = (uint)*(byte *)((undefined4 *)local_8 + 6) * 0x26;
          *(undefined2 *)((int)local_c + iVar3) = 0;
          *(undefined2 *)((int)local_c + iVar3 + 2) = 0;
        }
        pcVar1 = (char *)((undefined4 *)local_8 + 6);
        *pcVar1 = *pcVar1 + '\x01';
      } while (*pcVar1 != '\0');
    }
    uVar6 = (undefined2)((ulong)local_8 >> 0x10);
    puVar4 = (undefined4 *)local_8;
    if (*(int *)((int)puVar4 + 6) != 0 || *(int *)(puVar4 + 1) != 0) {
      FILEL_002d(*(undefined2 *)(puVar4 + 1),*(undefined2 *)((int)puVar4 + 6),(int)*local_8,
                 (int)((ulong)*local_8 >> 0x10));
    }
    uVar6 = (undefined2)((ulong)local_8 >> 0x10);
    *(undefined2 *)((undefined4 *)local_8 + 1) = 0;
    *(undefined2 *)((int)(undefined4 *)local_8 + 6) = 0;
    iVar7 = (int)((ulong)*local_8 >> 0x10);
    iVar3 = (int)*local_8;
    if (iVar7 != 0 || iVar3 != 0) {
      FILEL_0009(iVar3,iVar7);
    }
    uVar6 = (undefined2)((ulong)local_8 >> 0x10);
    *(undefined2 *)local_8 = 0;
    *(undefined2 *)((int)(undefined4 *)local_8 + 2) = 0;
    uVar2 = ((undefined4 *)local_8)[2];
    iVar7 = (int)((ulong)uVar2 >> 0x10);
    iVar3 = (int)uVar2;
    if (iVar7 != 0 || iVar3 != 0) {
      SYSL_0090(iVar3,iVar7);
    }
    uVar6 = (undefined2)((ulong)local_8 >> 0x10);
    puVar4 = (undefined4 *)local_8;
    *(undefined2 *)(puVar4 + 2) = 0;
    *(undefined2 *)((int)puVar4 + 10) = 0;
    iVar7 = (int)((ulong)*(undefined4 *)((int)puVar4 + 0xe) >> 0x10);
    iVar3 = (int)*(undefined4 *)((int)puVar4 + 0xe);
    if (iVar7 != 0 || iVar3 != 0) {
      SYSL_0090(iVar3,iVar7);
    }
    uVar6 = (undefined2)((ulong)local_8 >> 0x10);
    *(undefined2 *)((int)(undefined4 *)local_8 + 0xe) = 0;
    *(undefined2 *)((undefined4 *)local_8 + 4) = 0;
    SYSL_0090((int)*(undefined4 *)param_1,(int)((ulong)*(undefined4 *)param_1 >> 0x10));
    *param_1 = 0;
    ((int *)param_1)[1] = 0;
  }
  return;
}


// ---- FUN_00d6_01e9 @ 00d6:01e9

undefined2
FUN_00d6_01e9(undefined4 *param_1,uint param_2,uint param_3,byte param_4,undefined4 param_5)

{
  uint *puVar1;
  char *pcVar2;
  undefined1 *puVar3;
  byte bVar4;
  undefined1 *puVar5;
  undefined4 uVar6;
  undefined2 uVar7;
  int iVar8;
  undefined4 *puVar9;
  undefined4 *puVar10;
  undefined1 *puVar11;
  undefined2 uVar12;
  undefined2 unaff_SS;
  undefined1 local_33;
  int local_32;
  undefined2 local_30;
  undefined2 local_2e;
  undefined2 local_2c;
  undefined4 *local_2a;
  undefined2 uStack_28;
  undefined4 *local_26;
  
  local_32 = SYSL_0087(0,(uint)param_4 * 0x26 + param_3 + 0x21,0,(undefined4 *)param_1,
                       (int)((ulong)param_1 >> 0x10));
  if (local_32 == 2) {
    puVar5 = (undefined1 *)*param_1;
    puVar11 = (undefined1 *)puVar5;
    for (iVar8 = param_3 + 0x21 + (uint)param_4 * 0x26; iVar8 != 0; iVar8 = iVar8 + -1) {
      puVar3 = puVar11;
      puVar11 = puVar11 + 1;
      *puVar3 = 0;
    }
    local_26 = (undefined4 *)*param_1;
    uVar7 = (undefined2)((ulong)local_26 >> 0x10);
    puVar9 = (undefined4 *)local_26;
    _local_2a = (undefined4 *)CONCAT22(uVar7,puVar9 + 8);
    *(byte *)((int)puVar9 + 0x19) = param_4;
    *(uint *)((int)puVar9 + 0x16) = param_3;
    UTARI2_0002((uint)param_4 * 0x26 + 0x21,puVar9,uVar7);
    uVar12 = (undefined2)((ulong)local_26 >> 0x10);
    puVar10 = (undefined4 *)local_26;
    *(undefined2 *)((int)puVar10 + 0x12) = puVar9;
    *(undefined2 *)(puVar10 + 5) = uVar7;
    iVar8 = FILEL_0000(puVar10,uVar12);
    if (iVar8 == 2) {
      *(undefined1 *)((undefined4 *)local_26 + 6) = 0;
      do {
        local_32 = 2;
        uVar7 = (undefined2)((ulong)local_26 >> 0x10);
        bVar4 = *(byte *)((undefined4 *)local_26 + 6);
        if ((byte)(param_4 - 1) < bVar4) break;
        uVar6 = *(undefined4 *)((int)param_5 + (uint)bVar4 * 4);
        local_32 = FILEL_00bd((int)(undefined4 *)_local_2a +
                              (uint)*(byte *)((undefined4 *)local_26 + 6) * 0x26,
                              (int)((ulong)_local_2a >> 0x10),1,(int)uVar6,
                              (int)((ulong)uVar6 >> 0x10),(int)*local_26,
                              (int)((ulong)*local_26 >> 0x10));
        if (local_32 != 2) {
          return 0xfeff;
        }
        local_2e = 0;
        local_2c = 0;
        local_30 = 0x20;
        iVar8 = (uint)*(byte *)((undefined4 *)local_26 + 6) * 0x26;
        uVar7 = (undefined2)((ulong)_local_2a >> 0x10);
        puVar9 = (undefined4 *)_local_2a;
        iVar8 = FILEL_003f(&local_33,unaff_SS,&local_30,unaff_SS,(int)puVar9 + iVar8 + 6,uVar7,
                           &local_2e,unaff_SS,*(undefined2 *)((int)puVar9 + iVar8),
                           *(undefined2 *)((int)puVar9 + iVar8 + 2),(int)*local_26,
                           (int)((ulong)*local_26 >> 0x10));
        if (iVar8 != 2) {
          return 0xfefe;
        }
        uVar7 = (undefined2)((ulong)local_26 >> 0x10);
        puVar9 = (undefined4 *)local_26;
        uVar12 = (undefined2)((ulong)_local_2a >> 0x10);
        if (param_3 < *(byte *)((int)(undefined4 *)_local_2a +
                               (uint)*(byte *)(puVar9 + 6) * 0x26 + 8)) {
          return 0xfef3;
        }
        puVar1 = (uint *)((int)(undefined4 *)_local_2a + (uint)*(byte *)(puVar9 + 6) * 0x26 + 4);
        *puVar1 = *puVar1 | param_2;
        pcVar2 = (char *)(puVar9 + 6);
        *pcVar2 = *pcVar2 + '\x01';
      } while (*pcVar2 != '\0');
      *(undefined1 *)((undefined4 *)local_26 + 6) = 0;
      uVar7 = 2;
    }
    else {
      uVar7 = 0xfee7;
    }
  }
  else {
    uVar7 = 0xfee9;
  }
  return uVar7;
}


// ---- LBUUT0_03a5 @ 00d6:03a5

int __stdcall16far
LBUUT0_03a5(undefined4 param_1,undefined2 param_2,undefined2 param_3,undefined4 param_4)

{
  int iVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = FUN_00d6_01e9((int)param_1,uVar2,0,param_2,param_3,(int)param_4,
                        (int)((ulong)param_4 >> 0x10));
  if (iVar1 != 2) {
    LBUUT0_0002((int)param_1,uVar2);
  }
  return iVar1;
}


// ---- LBUUT0_03e2 @ 00d6:03e2

/* WARNING: Type propagation algorithm not settling */

undefined2 __stdcall16far LBUUT0_03e2(undefined4 *param_1)

{
  char *pcVar1;
  int iVar2;
  undefined4 *puVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  uint local_2e [19];
  undefined4 *local_8;
  undefined2 uStack_6;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  puVar3 = (undefined4 *)param_1;
  local_8 = puVar3 + 8;
  *(undefined1 *)(puVar3 + 6) = 0;
  uStack_6 = uVar4;
  do {
    if ((byte)(*(char *)((int)puVar3 + 0x19) - 1U) < *(byte *)(puVar3 + 6)) break;
    local_2e[1] = 0;
    local_2e[2] = 0;
    local_2e[0] = (uint)*(byte *)((int)local_8 + (uint)*(byte *)(puVar3 + 6) * 0x26 + 6);
    iVar2 = (uint)*(byte *)(puVar3 + 6) * 0x26;
    iVar2 = FILEL_0048(local_2e,unaff_SS,(int)local_8 + iVar2 + 6,uStack_6,local_2e + 1,unaff_SS,
                       *(undefined2 *)((int)local_8 + iVar2),
                       *(undefined2 *)((int)local_8 + iVar2 + 2),(int)*param_1,
                       (int)((ulong)*param_1 >> 0x10));
    if (iVar2 != 2) goto LAB_00d6_048c;
    pcVar1 = (char *)(puVar3 + 6);
    *pcVar1 = *pcVar1 + '\x01';
  } while (*pcVar1 != '\0');
  iVar2 = FILEL_0012((int)*param_1,(int)((ulong)*param_1 >> 0x10));
  if (iVar2 == 2) {
    *(undefined1 *)(puVar3 + 6) = 0;
    uVar4 = 2;
  }
  else {
LAB_00d6_048c:
    uVar4 = 0xfefd;
  }
  return uVar4;
}


// ---- FUN_00d6_04a3 @ 00d6:04a3

/* WARNING: Type propagation algorithm not settling */

undefined2 FUN_00d6_04a3(undefined4 *param_1)

{
  char *pcVar1;
  byte bVar2;
  int iVar3;
  undefined4 *puVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  int local_2e;
  uint local_2c [19];
  undefined4 *local_6;
  undefined2 uStack_4;
  
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  puVar4 = (undefined4 *)param_1;
  local_6 = puVar4 + 8;
  *(undefined1 *)(puVar4 + 6) = 0;
  uStack_4 = uVar5;
  do {
    local_2e = 2;
    if ((byte)(*(char *)((int)puVar4 + 0x19) - 1U) < *(byte *)(puVar4 + 6)) break;
    local_2c[1] = 0;
    local_2c[2] = 0;
    local_2c[0] = (uint)*(byte *)((int)local_6 + (uint)*(byte *)(puVar4 + 6) * 0x26 + 6);
    iVar3 = (uint)*(byte *)(puVar4 + 6) * 0x26;
    if ((*(uint *)((int)local_6 + iVar3 + 4) & 2) != 0) {
      local_2e = FILEL_0048(local_2c,unaff_SS,(int)local_6 + iVar3 + 6,uStack_4,local_2c + 1,
                            unaff_SS,*(undefined2 *)((int)local_6 + iVar3),
                            *(undefined2 *)((int)local_6 + iVar3 + 2),(int)*param_1,
                            (int)((ulong)*param_1 >> 0x10));
    }
    if (local_2e != 2) {
      return 0xfefd;
    }
    iVar3 = FILEL_002d(*(undefined2 *)((int)local_6 + (uint)*(byte *)(puVar4 + 6) * 0x26),
                       *(undefined2 *)((int)local_6 + (uint)*(byte *)(puVar4 + 6) * 0x26 + 2),
                       (int)*param_1,(int)((ulong)*param_1 >> 0x10));
    if (iVar3 != 2) {
      return 0xfefc;
    }
    bVar2 = *(byte *)(puVar4 + 6);
    *(undefined2 *)((int)local_6 + (uint)bVar2 * 0x26) = 0;
    *(undefined2 *)((int)local_6 + (uint)bVar2 * 0x26 + 2) = 0;
    pcVar1 = (char *)(puVar4 + 6);
    *pcVar1 = *pcVar1 + '\x01';
  } while (*pcVar1 != '\0');
  iVar3 = FILEL_0009((int)*param_1,(int)((ulong)*param_1 >> 0x10));
  if (iVar3 == 2) {
    *(undefined2 *)param_1 = 0;
    *(undefined2 *)((int)puVar4 + 2) = 0;
    iVar3 = SYSL_0090(puVar4,uVar5);
    if (iVar3 == 2) {
      uVar5 = 2;
    }
    else {
      uVar5 = 0xfee8;
    }
  }
  else {
    uVar5 = 0xfee6;
  }
  return uVar5;
}


// ---- LBUUT0_05e8 @ 00d6:05e8

int __stdcall16far LBUUT0_05e8(undefined4 param_1)

{
  int iVar1;
  undefined2 unaff_SS;
  
  iVar1 = FUN_00d6_04a3((int)param_1,(int)((ulong)param_1 >> 0x10));
  if (iVar1 != 2) {
    LBUUT0_0002(&param_1,unaff_SS);
  }
  return iVar1;
}


// ---- LBUUT0_087a @ 00d6:087a

undefined2 __stdcall16far LBUUT0_087a(undefined4 param_1,undefined4 *param_2)

{
  undefined4 *puVar1;
  uint uVar2;
  int iVar3;
  int iVar4;
  undefined4 *puVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  undefined1 local_14 [2];
  int local_12;
  int local_10;
  undefined4 local_c;
  undefined4 *local_8;
  undefined2 uStack_6;
  
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  puVar5 = (undefined4 *)param_2;
  puVar1 = puVar5 + 8;
  _local_8 = (undefined4 *)CONCAT22(uVar6,puVar1);
  local_c = *(undefined4 *)((int)puVar5 + 0x12);
  uVar7 = (undefined2)((ulong)local_c >> 0x10);
  iVar4 = (int)local_c;
  if (*(int *)(iVar4 + *(int *)((int)puVar5 + 0x1a) * 0x20 + 0x14) != 0) {
    iVar3 = *(int *)((int)puVar5 + 0x1a) * 0x20;
    uVar2 = *(uint *)(iVar4 + iVar3 + 0x10);
    local_12 = uVar2 + 1;
    local_10 = *(int *)(iVar4 + iVar3 + 0x12) + (uint)(0xfffe < uVar2);
    iVar4 = FILEL_003f(local_14,unaff_SS,iVar4 + *(int *)((int)puVar5 + 0x1a) * 0x20 + 0x14,uVar7,
                       (int)param_1,(int)((ulong)param_1 >> 0x10),&local_12,unaff_SS,
                       *(undefined2 *)((int)puVar1 + (uint)*(byte *)(puVar5 + 6) * 0x26),
                       *(undefined2 *)((int)puVar1 + (uint)*(byte *)(puVar5 + 6) * 0x26 + 2),
                       (int)*param_2,(int)((ulong)*param_2 >> 0x10));
    if (iVar4 != 2) {
      return 0xfefe;
    }
  }
  return 2;
}


// ---- LBUUT0_0939 @ 00d6:0939

undefined4 __stdcall16far LBUUT0_0939(byte *param_1,undefined1 *param_2,undefined4 param_3)

{
  undefined1 *puVar1;
  long lVar2;
  int iVar3;
  uint uVar4;
  int iVar5;
  undefined1 *puVar6;
  undefined1 *puVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  
  uVar8 = (undefined2)((ulong)param_3 >> 0x10);
  iVar5 = (int)param_3;
  uVar9 = (undefined2)((ulong)*(undefined4 *)(iVar5 + 0x12) >> 0x10);
  iVar3 = (int)*(undefined4 *)(iVar5 + 0x12);
  *param_1 = *(byte *)(iVar3 + *(int *)(iVar5 + 0x1a) * 0x20);
  lVar2 = (ulong)*(uint *)(iVar5 + 0x1a) * 0x20;
  puVar6 = (undefined1 *)(iVar3 + (int)lVar2);
  puVar7 = (undefined1 *)param_2;
  for (uVar4 = (uint)*param_1; puVar6 = puVar6 + 1, uVar4 != 0; uVar4 = uVar4 - 1) {
    puVar1 = puVar7;
    puVar7 = puVar7 + 1;
    *puVar1 = *puVar6;
  }
  return CONCAT22((int)((ulong)lVar2 >> 0x10),2);
}


