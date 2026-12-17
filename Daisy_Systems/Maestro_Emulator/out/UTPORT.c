// ---- UTPORT_0002 @ 01ea:0002

void __stdcall16far UTPORT_0002(uint *param_1,undefined1 *param_2,byte *param_3)

{
  byte *pbVar1;
  byte bVar2;
  uint uVar3;
  int iVar4;
  uint uVar5;
  byte *pbVar6;
  byte *pbVar7;
  undefined1 *puVar8;
  byte *pbVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  uint local_a;
  uint local_6;
  
  uVar5 = *param_1;
  if (uVar5 != 0) {
    *param_1 = 0;
    uVar10 = (undefined2)((ulong)param_3 >> 0x10);
    pbVar6 = (byte *)param_3;
    pbVar7 = pbVar6;
    UTARI2_0002(5,pbVar6,uVar10);
    if (*(int *)(pbVar6 + 3) == 0 && *(int *)(pbVar6 + 1) == 0) {
      *param_2 = 0x2f;
    }
    else {
      *param_2 = 0x2d;
    }
    local_6 = 1;
    if (*param_3 != 0) {
      local_a = 1;
      do {
        puVar8 = (undefined1 *)param_2;
        uVar11 = (undefined2)((ulong)param_2 >> 0x10);
        if ((byte)(*param_3 - 1) < local_a) break;
        uVar3 = pbVar7[(local_a - 1) * 0x14] + local_6 + 1;
        if (uVar5 < uVar3) goto LAB_01ea_0113;
        iVar4 = (local_a - 1) * 0x14;
        pbVar9 = pbVar7 + iVar4;
        pbVar6 = puVar8 + local_6;
        for (uVar3 = (uint)pbVar7[iVar4]; pbVar9 = pbVar9 + 1, uVar3 != 0; uVar3 = uVar3 - 1) {
          pbVar1 = pbVar6;
          pbVar6 = pbVar6 + 1;
          *pbVar1 = *pbVar9;
        }
        bVar2 = pbVar7[(local_a - 1) * 0x14];
        puVar8[bVar2 + local_6] = 0x2f;
        local_6 = bVar2 + local_6 + 1;
        local_a = local_a + 1;
      } while (local_a != 0);
      if (1 < *param_3) {
        local_6 = local_6 - 1;
      }
      uVar3 = pbVar7[(uint)(byte)(*param_3 - 1) * 0x14] + local_6 + 1;
LAB_01ea_0113:
      if (uVar5 < uVar3) {
        return;
      }
      puVar8[local_6] = 0x20;
      iVar4 = (uint)(byte)(*param_3 - 1) * 0x14;
      pbVar9 = pbVar7 + iVar4;
      pbVar6 = puVar8 + local_6 + 1;
      for (uVar5 = (uint)pbVar7[iVar4]; pbVar9 = pbVar9 + 1, uVar5 != 0; uVar5 = uVar5 - 1) {
        pbVar1 = pbVar6;
        pbVar6 = pbVar6 + 1;
        *pbVar1 = *pbVar9;
      }
      local_6 = local_6 + 1 + (uint)pbVar7[(uint)(byte)(*param_3 - 1) * 0x14];
    }
    *param_1 = local_6;
  }
  return;
}


// ---- UTPORT_0177 @ 01ea:0177

undefined2 __stdcall16far
UTPORT_0177(undefined2 *param_1,undefined1 param_2,undefined4 param_3,undefined2 param_4,
           undefined4 param_5)

{
  byte **ppbVar1;
  uint uVar2;
  undefined2 uVar3;
  int iVar4;
  undefined1 *puVar5;
  byte *pbVar6;
  byte **ppbVar7;
  undefined2 uVar8;
  undefined2 unaff_SS;
  byte *local_22;
  undefined1 *local_1e;
  byte *local_1a;
  undefined2 local_18;
  undefined1 *local_16;
  undefined2 local_14;
  
  ppbVar7 = &local_1a;
  for (iVar4 = 0x16; iVar4 != 0; iVar4 = iVar4 + -1) {
    ppbVar1 = ppbVar7;
    ppbVar7 = (byte **)((int)ppbVar7 + 1);
    *(undefined1 *)ppbVar1 = 0;
  }
  uVar2 = CMDL_0168(&local_22,unaff_SS,(int)param_3,(int)((ulong)param_3 >> 0x10),param_4,
                    (int)param_5,(int)((ulong)param_5 >> 0x10));
  if (uVar2 < 0x8000) {
    local_18 = (undefined2)((ulong)local_22 >> 0x10);
    local_1a = (byte *)local_22;
    uVar2 = SYSL_0087(0,(uint)*local_22 * 0x14 + 9,0,&local_1e,unaff_SS);
    if (uVar2 < 0x8000) {
      local_14 = (undefined2)((ulong)local_1e >> 0x10);
      local_16 = (undefined1 *)local_1e;
      *local_1e = 1;
      local_16[1] = param_2;
      uVar8 = (undefined2)((ulong)local_22 >> 0x10);
      pbVar6 = (byte *)local_22;
      uVar3 = *(undefined2 *)(pbVar6 + 3);
      *(undefined2 *)(local_16 + 5) = *(undefined2 *)(pbVar6 + 1);
      *(undefined2 *)(local_16 + 7) = uVar3;
      local_16[4] = *local_22;
      UTARI2_0002(5,pbVar6,uVar8);
      uVar3 = (undefined2)((ulong)local_1e >> 0x10);
      puVar5 = (undefined1 *)local_1e;
      UTARI2_0002(9,puVar5,uVar3);
      CMDL_0129(*(undefined2 *)local_22,puVar5,uVar3,pbVar6,uVar8);
      uVar2 = SYSL_0090((byte *)local_22,(int)((ulong)local_22 >> 0x10));
      if (uVar2 < 0x8000) {
        *param_1 = (undefined1 *)local_1e;
        ((undefined2 *)param_1)[1] = (int)((ulong)local_1e >> 0x10);
        return 2;
      }
      uVar3 = 0xfefd;
    }
    else {
      uVar3 = 0xfefe;
    }
    uVar3 = UTPORT_0287(uVar3,&local_1a,unaff_SS);
  }
  else {
    uVar3 = 0xfeff;
  }
  return uVar3;
}


// ---- UTPORT_0287 @ 01ea:0287

undefined2 __stdcall16far UTPORT_0287(undefined2 param_1,undefined4 param_2)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  int iVar5;
  undefined2 local_6;
  
  local_6 = 0;
  do {
    iVar3 = (int)param_2;
    uVar4 = (undefined2)((ulong)param_2 >> 0x10);
    if (4 < local_6) break;
    uVar1 = *(undefined4 *)(iVar3 + local_6 * 4);
    iVar5 = (int)((ulong)uVar1 >> 0x10);
    iVar2 = (int)uVar1;
    if (iVar5 != 0 || iVar2 != 0) {
      SYSL_0090(iVar2,iVar5);
      *(undefined2 *)(iVar3 + local_6 * 4) = 0;
      *(undefined2 *)(iVar3 + local_6 * 4 + 2) = 0;
    }
    local_6 = local_6 + 1;
  } while (local_6 != 0);
  if (*(int *)(iVar3 + 0x14) != 0) {
    SYSL_007e(*(int *)(iVar3 + 0x14));
    *(undefined2 *)(iVar3 + 0x14) = 0;
  }
  return param_1;
}


