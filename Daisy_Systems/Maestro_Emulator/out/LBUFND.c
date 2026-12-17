// ---- LBUFND_0002 @ 00dc:0002

undefined2 __stdcall16far LBUFND_0002(undefined4 *param_1)

{
  undefined4 *puVar1;
  int iVar2;
  undefined4 *puVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  undefined1 local_31 [3];
  undefined2 local_2e;
  undefined2 local_2c;
  undefined2 local_2a;
  undefined4 *local_8;
  undefined2 uStack_6;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  puVar3 = (undefined4 *)param_1;
  puVar1 = puVar3 + 8;
  _local_8 = (undefined4 *)CONCAT22(uVar4,puVar1);
  *(undefined2 *)(puVar3 + 7) = 0x20;
  *(undefined2 *)((int)puVar3 + 0x1e) = 0;
  *(undefined2 *)((int)puVar3 + 0x1a) = 0;
  local_2e = *(undefined2 *)((int)puVar3 + 0x16);
  local_2c = *(undefined2 *)(puVar3 + 7);
  local_2a = *(undefined2 *)((int)puVar3 + 0x1e);
  iVar2 = FILEL_003f(local_31,unaff_SS,&local_2e,unaff_SS,(int)*(undefined4 *)((int)puVar3 + 0x12),
                     (int)((ulong)*(undefined4 *)((int)puVar3 + 0x12) >> 0x10),&local_2c,unaff_SS,
                     *(undefined2 *)((int)puVar1 + (uint)*(byte *)(puVar3 + 6) * 0x26),
                     *(undefined2 *)((int)puVar1 + (uint)*(byte *)(puVar3 + 6) * 0x26 + 2),
                     (int)*param_1,(int)((ulong)*param_1 >> 0x10));
  if (iVar2 == 2) {
    uVar4 = 2;
  }
  else {
    uVar4 = 0xfefe;
  }
  return uVar4;
}


// ---- LBUFND_009a @ 00dc:009a

undefined2 __stdcall16far LBUFND_009a(undefined4 *param_1)

{
  undefined4 *puVar1;
  uint *puVar2;
  uint uVar3;
  uint uVar4;
  int iVar5;
  undefined4 *puVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  undefined1 local_11 [3];
  undefined2 local_e;
  undefined2 local_c;
  undefined2 local_a;
  undefined4 *local_8;
  undefined2 uStack_6;
  
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  puVar6 = (undefined4 *)param_1;
  puVar1 = puVar6 + 8;
  _local_8 = (undefined4 *)CONCAT22(uVar7,puVar1);
  *(int *)((int)puVar6 + 0x1a) = *(int *)((int)puVar6 + 0x1a) + 1;
  uVar4 = (uint)*(byte *)((int)puVar1 + (uint)*(byte *)(puVar6 + 6) * 0x26 + 8);
  puVar2 = (uint *)(puVar6 + 7);
  uVar3 = *puVar2;
  *puVar2 = *puVar2 + uVar4;
  *(int *)((int)puVar6 + 0x1e) = *(int *)((int)puVar6 + 0x1e) + (uint)CARRY2(uVar3,uVar4);
  uVar3 = (uint)*(byte *)((int)puVar1 + (uint)*(byte *)(puVar6 + 6) * 0x26 + 8) *
          (*(int *)((int)puVar6 + 0x1a) + 1);
  if (*(uint *)((int)puVar6 + 0x16) <= uVar3 && uVar3 - *(uint *)((int)puVar6 + 0x16) != 0) {
    *(undefined2 *)((int)puVar6 + 0x1a) = 0;
    local_c = *(undefined2 *)(puVar6 + 7);
    local_a = *(undefined2 *)((int)puVar6 + 0x1e);
    local_e = *(undefined2 *)((int)puVar6 + 0x16);
    iVar5 = FILEL_003f(local_11,unaff_SS,&local_e,unaff_SS,(int)*(undefined4 *)((int)puVar6 + 0x12),
                       (int)((ulong)*(undefined4 *)((int)puVar6 + 0x12) >> 0x10),&local_c,unaff_SS,
                       *(undefined2 *)((int)puVar1 + (uint)*(byte *)(puVar6 + 6) * 0x26),
                       *(undefined2 *)((int)puVar1 + (uint)*(byte *)(puVar6 + 6) * 0x26 + 2),
                       (int)*param_1,(int)((ulong)*param_1 >> 0x10));
    if (iVar5 != 2) {
      return 0xfefe;
    }
  }
  return 2;
}


// ---- LBUFND_0170 @ 00dc:0170

int __stdcall16far LBUFND_0170(byte param_1,char *param_2,undefined4 param_3)

{
  char *pcVar1;
  char *pcVar2;
  int iVar3;
  uint uVar4;
  int iVar5;
  uint uVar6;
  uint uVar7;
  int iVar8;
  char *pcVar9;
  char *pcVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  bool bVar13;
  bool bVar14;
  
  if (param_1 == 0) {
LAB_00dc_023b:
    iVar5 = -0x115;
  }
  else {
    uVar11 = (undefined2)((ulong)param_3 >> 0x10);
    iVar8 = (int)param_3;
    uVar12 = (undefined2)((ulong)*(undefined4 *)(iVar8 + 0x12) >> 0x10);
    iVar3 = (int)*(undefined4 *)(iVar8 + 0x12);
    do {
      uVar4 = *(uint *)(iVar8 + 0x1c) + 0x20;
      uVar7 = *(int *)(iVar8 + 0x1e) + (uint)(0xffdf < *(uint *)(iVar8 + 0x1c));
      iVar5 = (uint)*(byte *)(iVar8 + 0x18) * 0x26;
      uVar6 = *(uint *)(iVar8 + 0x20 + iVar5 + 0xd);
      bVar13 = uVar7 < uVar6;
      bVar14 = false;
      if (uVar7 == uVar6) {
        uVar6 = *(uint *)(iVar8 + 0x20 + iVar5 + 0xb);
        bVar13 = uVar4 < uVar6;
        bVar14 = uVar4 == uVar6;
      }
      if (!bVar13 && !bVar14) goto LAB_00dc_023b;
      pcVar9 = (char *)(iVar3 + *(int *)(iVar8 + 0x1a) * 0x20 + 1);
      pcVar10 = (char *)param_2;
      uVar6 = (uint)param_1;
      do {
        uVar4 = uVar6;
        uVar6 = uVar4;
        if (uVar4 == 0) goto LAB_00dc_01fa;
        do {
          if (uVar6 == 0) break;
          uVar6 = uVar6 - 1;
          pcVar2 = pcVar10;
          pcVar10 = pcVar10 + 1;
          pcVar1 = pcVar9;
          pcVar9 = pcVar9 + 1;
          bVar14 = *pcVar1 == *pcVar2;
        } while (bVar14);
      } while (bVar14);
      uVar4 = uVar4 - uVar6;
LAB_00dc_01fa:
      if ((*(byte *)(iVar3 + *(int *)(iVar8 + 0x1a) * 0x20) == param_1) && (uVar4 == 0)) {
        return 2;
      }
      iVar5 = LBUFND_009a(iVar8,uVar11);
    } while (iVar5 == 2);
  }
  return iVar5;
}


// ---- LBUFND_0245 @ 00dc:0245

int __stdcall16far LBUFND_0245(byte param_1,undefined4 param_2,undefined4 param_3)

{
  uint uVar1;
  int iVar2;
  uint uVar3;
  int iVar4;
  uint uVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  bool bVar9;
  bool bVar10;
  
  if (param_1 == 0) {
LAB_00dc_0344:
    iVar4 = -0x115;
  }
  else {
    uVar7 = (undefined2)((ulong)param_3 >> 0x10);
    iVar6 = (int)param_3;
    uVar8 = (undefined2)((ulong)*(undefined4 *)(iVar6 + 0x12) >> 0x10);
    iVar2 = (int)*(undefined4 *)(iVar6 + 0x12);
    do {
      uVar3 = *(uint *)(iVar6 + 0x1c) + 0x20;
      uVar5 = *(int *)(iVar6 + 0x1e) + (uint)(0xffdf < *(uint *)(iVar6 + 0x1c));
      iVar4 = (uint)*(byte *)(iVar6 + 0x18) * 0x26;
      uVar1 = *(uint *)(iVar6 + 0x20 + iVar4 + 0xd);
      bVar9 = uVar5 < uVar1;
      bVar10 = false;
      if (uVar5 == uVar1) {
        uVar1 = *(uint *)(iVar6 + 0x20 + iVar4 + 0xb);
        bVar9 = uVar3 < uVar1;
        bVar10 = uVar3 == uVar1;
      }
      if (!bVar9 && !bVar10) goto LAB_00dc_0344;
      iVar4 = *(int *)(iVar6 + 0x1a) * 0x20;
      if ((*(byte *)(iVar2 + iVar4 + 0x1a) & 1) == 0) {
        iVar4 = SYML_0087(param_1,iVar2 + iVar4 + 1,uVar8,param_1,(int)param_2,
                          (int)((ulong)param_2 >> 0x10));
        if (iVar4 == 0x100) {
          return 0x100;
        }
        if ((*(byte *)(iVar2 + *(int *)(iVar6 + 0x1a) * 0x20) == param_1) && (iVar4 == 2)) {
          return 2;
        }
        if ((param_1 < *(byte *)(iVar2 + *(int *)(iVar6 + 0x1a) * 0x20)) && (iVar4 == 2)) {
          return 0x102;
        }
      }
      iVar4 = LBUFND_009a(iVar6,uVar7);
    } while (iVar4 == 2);
  }
  return iVar4;
}


// ---- LBUFND_034e @ 00dc:034e

uint __stdcall16far
LBUFND_034e(undefined2 *param_1,undefined2 param_2,undefined4 param_3,undefined4 *param_4)

{
  uint uVar1;
  int iVar2;
  undefined4 *puVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  undefined1 local_1f;
  byte local_1e;
  undefined1 local_1d;
  undefined2 local_1c;
  undefined2 local_1a [3];
  uint local_14;
  uint local_12;
  undefined2 local_10;
  undefined2 local_e;
  undefined4 local_c;
  undefined4 *local_8;
  undefined2 uStack_6;
  
  if ((char)param_2 == '\0') {
    local_14 = 0xfeeb;
  }
  else {
    uVar4 = (undefined2)((ulong)param_4 >> 0x10);
    puVar3 = (undefined4 *)param_4;
    local_8 = puVar3 + 8;
    local_c = *(undefined4 *)((int)puVar3 + 0x12);
    *(undefined1 *)(puVar3 + 6) = 0;
    local_1e = 0xff;
    local_14 = 0xfeeb;
    uStack_6 = uVar4;
    while ((local_14 != 2 && local_14 != 0x100 &&
           (*(byte *)(puVar3 + 6) < *(byte *)((int)puVar3 + 0x19)))) {
      uVar1 = LBUFND_0002(puVar3,uVar4);
      if (uVar1 != 2) {
        return uVar1;
      }
      local_12 = 0x102;
      local_1c = 2;
      while (local_12 == 0x102) {
        local_12 = LBUFND_0245(param_2,(int)param_3,(int)((ulong)param_3 >> 0x10),puVar3,uVar4);
        if ((local_12 != 0xfeeb) && (0x7fff < local_12)) {
          return local_12;
        }
        if (local_12 == 0x100) {
          local_14 = 0x100;
        }
        if (local_12 == 2) {
          local_14 = 2;
        }
        if ((local_12 == 0x102) && (local_14 == 0x102)) {
          local_14 = 0x103;
        }
        if (local_12 == 0x102) {
          uVar5 = (undefined2)((ulong)local_c >> 0x10);
          if (*(byte *)((int)local_c + *(int *)((int)puVar3 + 0x1a) * 0x20) < local_1e) {
            local_10 = *(undefined2 *)(puVar3 + 7);
            local_e = *(undefined2 *)((int)puVar3 + 0x1e);
            local_1d = *(undefined1 *)(puVar3 + 6);
            local_1e = *(byte *)((int)local_c + *(int *)((int)puVar3 + 0x1a) * 0x20);
            local_14 = 0x102;
          }
        }
        if (local_12 == 0x102) {
          uVar1 = LBUFND_009a(puVar3,uVar4);
          if (uVar1 != 2) {
            return uVar1;
          }
          local_1c = 2;
        }
      }
      if ((local_14 != 2) && (local_14 != 0x100)) {
        *(char *)(puVar3 + 6) = *(char *)(puVar3 + 6) + '\x01';
      }
    }
    if ((local_14 == 0x102) || (local_14 == 0x103)) {
      *(undefined1 *)(puVar3 + 6) = local_1d;
      *(undefined2 *)(puVar3 + 7) = local_10;
      *(undefined2 *)((int)puVar3 + 0x1e) = local_e;
      *(undefined2 *)((int)puVar3 + 0x1a) = 0;
      local_1a[0] = *(undefined2 *)((int)puVar3 + 0x16);
      iVar2 = FILEL_003f(&local_1f,unaff_SS,local_1a,unaff_SS,
                         (int)*(undefined4 *)((int)puVar3 + 0x12),
                         (int)((ulong)*(undefined4 *)((int)puVar3 + 0x12) >> 0x10),&local_10,
                         unaff_SS,*(undefined2 *)((int)local_8 + (uint)*(byte *)(puVar3 + 6) * 0x26)
                         ,*(undefined2 *)((int)local_8 + (uint)*(byte *)(puVar3 + 6) * 0x26 + 2),
                         (int)*param_4,(int)((ulong)*param_4 >> 0x10));
      if (iVar2 != 2) {
        return 0xfefe;
      }
    }
    if (1 < (int)local_14) {
      *param_1 = *(undefined2 *)((int)local_c + *(int *)((int)puVar3 + 0x1a) * 0x20 + 0x14);
    }
  }
  return local_14;
}


