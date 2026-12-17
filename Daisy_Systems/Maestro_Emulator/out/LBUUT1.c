// ---- LBUUT1_0034 @ 00d8:0034

undefined2 __stdcall16far LBUUT1_0034(undefined4 param_1)

{
  uint *puVar1;
  uint uVar2;
  int iVar3;
  undefined2 uVar4;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  uVar2 = *(uint *)(iVar3 + 0x20 + (uint)*(byte *)(iVar3 + 0x18) * 0x26 + 4);
  if ((uVar2 & 2) == 0) {
    if ((uVar2 & 4) != 0) {
      return 0xfee1;
    }
    puVar1 = (uint *)(iVar3 + 0x20 + (uint)*(byte *)(iVar3 + 0x18) * 0x26 + 4);
    *puVar1 = *puVar1 | 2;
  }
  return 2;
}


// ---- LBUUT1_0091 @ 00d8:0091

undefined2 __stdcall16far LBUUT1_0091(char param_1,int param_2,undefined4 *param_3)

{
  uint *puVar1;
  uint uVar2;
  int iVar3;
  uint uVar4;
  undefined4 *puVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  undefined1 local_16;
  char local_15;
  int local_14;
  uint local_12;
  undefined2 local_10;
  undefined2 local_e;
  int local_c;
  undefined2 uStack_a;
  undefined4 local_8;
  
  uVar6 = (undefined2)((ulong)param_3 >> 0x10);
  puVar5 = (undefined4 *)param_3;
  local_8 = (undefined4 *)CONCAT22(uVar6,puVar5 + 8);
  uStack_a = (undefined2)((ulong)*(undefined4 *)((int)puVar5 + 0x12) >> 0x10);
  local_c = (int)*(undefined4 *)((int)puVar5 + 0x12);
  local_10 = *(undefined2 *)(local_c + param_2 * 0x20 + 0x10);
  local_e = *(undefined2 *)(local_c + param_2 * 0x20 + 0x12);
  local_12 = (uint)*(byte *)((int)puVar5 + 0x27);
  local_14 = FILEL_003f(&local_16,unaff_SS,&local_12,unaff_SS,&local_15,unaff_SS,&local_10,unaff_SS,
                        *(undefined2 *)local_8,*(undefined2 *)((int)puVar5 + 0x22),(int)*param_3,
                        (int)((ulong)*param_3 >> 0x10));
  if (local_14 == 2) {
    puVar5 = (undefined4 *)local_8;
    uVar6 = (undefined2)((ulong)local_8 >> 0x10);
    if (param_1 == '\x01') {
      local_15 = local_15 + -1;
      if (local_15 == '\0') {
        uVar4 = (uint)*(byte *)((int)puVar5 + 7) + *(int *)(local_c + param_2 * 0x20 + 0x14);
        puVar1 = (uint *)((int)puVar5 + 0x17);
        uVar2 = *puVar1;
        *puVar1 = *puVar1 + uVar4;
        *(int *)((int)puVar5 + 0x19) = *(int *)((int)puVar5 + 0x19) + (uint)CARRY2(uVar2,uVar4);
      }
    }
    if ((param_1 == '\x02') && (local_15 = local_15 + '\x01', local_15 == '\x01')) {
      uVar4 = (uint)*(byte *)((int)puVar5 + 7) + *(int *)(local_c + param_2 * 0x20 + 0x14);
      puVar1 = (uint *)((int)puVar5 + 0x17);
      uVar2 = *puVar1;
      *puVar1 = *puVar1 - uVar4;
      *(int *)((int)puVar5 + 0x19) = *(int *)((int)puVar5 + 0x19) - (uint)(uVar2 < uVar4);
    }
    local_10 = *(undefined2 *)(local_c + param_2 * 0x20 + 0x10);
    local_e = *(undefined2 *)(local_c + param_2 * 0x20 + 0x12);
    local_12 = (uint)*(byte *)((int)puVar5 + 7);
    iVar3 = FILEL_0048(&local_12,unaff_SS,&local_15,unaff_SS,&local_10,unaff_SS,
                       *(undefined2 *)local_8,*(undefined2 *)((int)puVar5 + 2),(int)*param_3,
                       (int)((ulong)*param_3 >> 0x10));
    if (iVar3 == 2) {
      uVar6 = 2;
    }
    else {
      uVar6 = 0xfefd;
    }
  }
  else {
    uVar6 = 0xfefe;
  }
  return uVar6;
}


// ---- LBUUT1_01e7 @ 00d8:01e7

/* WARNING: Type propagation algorithm not settling */

int __stdcall16far
LBUUT1_01e7(undefined2 param_1,undefined4 param_2,undefined4 *param_3,char param_4)

{
  byte *pbVar1;
  int iVar2;
  uint uVar3;
  undefined4 *puVar4;
  undefined1 *puVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  bool bVar8;
  undefined1 local_20 [2];
  int local_1e;
  undefined2 local_1c;
  uint local_1a;
  uint local_18;
  int local_16;
  int local_14;
  uint local_12;
  uint local_10;
  uint local_e;
  undefined1 *local_c;
  undefined4 local_8;
  
  if ((char)param_1 == '\0') {
    iVar2 = -0x115;
  }
  else {
    uVar6 = (undefined2)((ulong)param_3 >> 0x10);
    puVar4 = (undefined4 *)param_3;
    local_8 = (undefined4 *)CONCAT22(uVar6,puVar4 + 8);
    local_c = (undefined1 *)*(undefined4 *)((int)puVar4 + 0x12);
    local_10 = 0;
    local_e = 0;
    iVar2 = LBUFND_0002(puVar4,uVar6);
    bVar8 = iVar2 == 2;
    local_1e = iVar2;
LAB_00d8_0231:
    if (bVar8) {
      uVar7 = (undefined2)((ulong)param_2 >> 0x10);
      iVar2 = LBUFND_0170(param_1,(int)param_2,uVar7,puVar4,uVar6);
      bVar8 = iVar2 == 2;
      local_14 = iVar2;
      do {
        if (!bVar8) {
          return iVar2;
        }
        if (local_14 == 2) {
          local_10 = *(uint *)(puVar4 + 7);
          local_e = *(uint *)((int)puVar4 + 0x1e);
          local_12 = (uint)(byte)((undefined1 *)local_c)[*(int *)((int)puVar4 + 0x1a) * 0x20 + 0x1a]
          ;
          iVar2 = LBUFND_009a(puVar4,uVar6);
          bVar8 = iVar2 == 2;
          local_1e = iVar2;
          if (!bVar8) goto LAB_00d8_0231;
        }
        iVar2 = LBUFND_0170(param_1,(int)param_2,uVar7,puVar4,uVar6);
        local_14 = iVar2;
        if ((iVar2 != 2) && (bVar8 = iVar2 == -0x115, !bVar8)) goto LAB_00d8_0231;
        iVar2 = LBUUT1_0034(puVar4,uVar6);
        bVar8 = false;
        local_1e = iVar2;
        if (iVar2 == 2) {
          local_16 = *(int *)((int)puVar4 + 0x1a);
          uVar3 = local_e | local_10;
          local_1e = 2;
          if (uVar3 != 0) {
            if (local_14 == -0x115) {
              uVar3 = 1;
            }
            if (local_14 == -0x115 && (local_12 & 1) == 0) {
              if (param_4 != (char)uVar3) {
                return -0x116;
              }
              local_1a = local_10;
              local_18 = local_e;
              local_1c = 0x20;
              local_1e = iVar2;
              local_1e = FILEL_003f(local_20,unaff_SS,&local_1c,unaff_SS,
                                    (int)*(undefined4 *)((int)puVar4 + 0x12),
                                    (int)((ulong)*(undefined4 *)((int)puVar4 + 0x12) >> 0x10),
                                    &local_1a,unaff_SS,*(undefined2 *)local_8,
                                    *(undefined2 *)((int)(undefined4 *)local_8 + 2),(int)*param_3,
                                    (int)((ulong)*param_3 >> 0x10));
              if (local_1e != 2) {
                return -0x102;
              }
              ((undefined1 *)local_c)[0x1a] = ((undefined1 *)local_c)[0x1a] | 1;
              local_1e = LBUUT1_0091(1,0,puVar4,uVar6);
              if (local_1e != 2) {
                return local_1e;
              }
              local_1e = FILEL_0048(&local_1c,unaff_SS,(int)*(undefined4 *)((int)puVar4 + 0x12),
                                    (int)((ulong)*(undefined4 *)((int)puVar4 + 0x12) >> 0x10),
                                    &local_10,unaff_SS,*(undefined2 *)local_8,
                                    *(undefined2 *)((int)(undefined4 *)local_8 + 2),(int)*param_3,
                                    (int)((ulong)*param_3 >> 0x10));
              if (local_1e != 2) {
                return -0x103;
              }
            }
          }
          if ((local_e == 0 && local_10 == 0) || (local_14 != 2)) {
            return 2;
          }
          if (param_4 != '\x01') {
            return -0x116;
          }
          iVar2 = local_16 * 0x20;
          uVar7 = (undefined2)((ulong)local_c >> 0x10);
          puVar5 = (undefined1 *)local_c;
          if ((puVar5[iVar2 + 0x1a] & 1) == 0) {
            puVar5[iVar2 + 0x1a] = puVar5[iVar2 + 0x1a] | 1;
            local_1e = LBUUT1_0091(CONCAT11((char)((uint)iVar2 >> 8),1),local_16,puVar4,uVar6);
            if (local_1e != 2) {
              return local_1e;
            }
          }
          else {
            puVar5[local_16 * 0x20] = 0;
          }
          local_1c = 0x20;
          local_1e = FILEL_0048(&local_1c,unaff_SS,(undefined1 *)local_c + local_16 * 0x20,
                                (int)((ulong)local_c >> 0x10),puVar4 + 7,uVar6,
                                *(undefined2 *)local_8,
                                *(undefined2 *)((int)(undefined4 *)local_8 + 2),(int)*param_3,
                                (int)((ulong)*param_3 >> 0x10));
          if (local_1e == 2) {
            local_1a = local_10;
            local_18 = local_e;
            local_1c = 0x20;
            local_1e = FILEL_003f(local_20,unaff_SS,&local_1c,unaff_SS,
                                  (int)*(undefined4 *)((int)puVar4 + 0x12),
                                  (int)((ulong)*(undefined4 *)((int)puVar4 + 0x12) >> 0x10),
                                  &local_1a,unaff_SS,*(undefined2 *)local_8,
                                  *(undefined2 *)((int)(undefined4 *)local_8 + 2),(int)*param_3,
                                  (int)((ulong)*param_3 >> 0x10));
            if (local_1e != 2) {
              return -0x102;
            }
            uVar7 = (undefined2)((ulong)local_c >> 0x10);
            if ((((undefined1 *)local_c)[0x1a] & 1) == 0) {
              pbVar1 = (undefined1 *)local_c + 0x1a;
              *pbVar1 = *pbVar1 | 1;
              local_1e = LBUUT1_0091(1,0,puVar4,uVar6);
              if (local_1e != 2) {
                return local_1e;
              }
            }
            else {
              *local_c = 0;
              local_1e = 2;
            }
            iVar2 = FILEL_0048(&local_1c,unaff_SS,(int)*(undefined4 *)((int)puVar4 + 0x12),
                               (int)((ulong)*(undefined4 *)((int)puVar4 + 0x12) >> 0x10),&local_10,
                               unaff_SS,*(undefined2 *)local_8,
                               *(undefined2 *)((int)(undefined4 *)local_8 + 2),(int)*param_3,
                               (int)((ulong)*param_3 >> 0x10));
            if (iVar2 == 2) {
              return 2;
            }
          }
          return -0x103;
        }
      } while( true );
    }
  }
  return iVar2;
}


// ---- FUN_00d8_0816 @ 00d8:0816

int FUN_00d8_0816(int param_1,int param_2,undefined4 param_3)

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
    if (!bVar9 && !bVar10) {
      return -0x115;
    }
    iVar4 = *(int *)(iVar6 + 0x1a) * 0x20;
    if (*(int *)(iVar2 + iVar4 + 0x12) == param_2 && *(int *)(iVar2 + iVar4 + 0x10) == param_1) {
      return 2;
    }
    iVar4 = LBUFND_009a(iVar6,uVar7);
  } while (iVar4 == 2);
  return iVar4;
}


// ---- FUN_00d8_08aa @ 00d8:08aa

int FUN_00d8_08aa(undefined4 *param_1)

{
  uint uVar1;
  int iVar2;
  uint uVar3;
  undefined4 *puVar4;
  int iVar5;
  undefined4 *puVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 unaff_SS;
  bool bVar11;
  bool bVar12;
  undefined1 local_17;
  int local_16;
  int local_14;
  int local_12;
  int local_10;
  undefined2 local_e;
  undefined2 local_c;
  undefined4 local_a;
  undefined4 local_6;
  
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  puVar4 = (undefined4 *)param_1;
  local_12 = LBUUT1_0034(puVar4,uVar7);
  if (local_12 == 2) {
    local_6 = (undefined4 *)CONCAT22(uVar7,puVar4 + 8);
    local_a = *(undefined4 *)((int)puVar4 + 0x12);
    local_12 = LBUFND_0002(puVar4,uVar7);
    while (local_12 == 2) {
      uVar1 = *(uint *)(puVar4 + 7) + 0x20;
      uVar3 = *(int *)((int)puVar4 + 0x1e) + (uint)(0xffdf < *(uint *)(puVar4 + 7));
      uVar8 = (undefined2)((ulong)local_6 >> 0x10);
      puVar6 = (undefined4 *)local_6;
      bVar11 = uVar3 < *(uint *)((int)puVar6 + 0xd);
      bVar12 = false;
      if (uVar3 == *(uint *)((int)puVar6 + 0xd)) {
        bVar11 = uVar1 < *(uint *)((int)puVar6 + 0xb);
        bVar12 = uVar1 == *(uint *)((int)puVar6 + 0xb);
      }
      if (!bVar11 && !bVar12) {
        local_12 = SYSL_0087(0,local_10,0,(int)puVar4 + 0xe,uVar7);
        if (local_12 != 2) {
          return -0x117;
        }
        local_16 = local_10;
        uVar8 = (undefined2)((ulong)local_6 >> 0x10);
        local_12 = FILEL_003f(&local_17,unaff_SS,&local_16,unaff_SS,
                              (int)*(undefined4 *)((int)puVar4 + 0xe),
                              (int)((ulong)*(undefined4 *)((int)puVar4 + 0xe) >> 0x10),
                              (int)(undefined4 *)local_6 + 0xf,uVar8,*(undefined2 *)local_6,
                              *(undefined2 *)((int)(undefined4 *)local_6 + 2),(int)*param_1,
                              (int)((ulong)*param_1 >> 0x10));
        if (local_12 != 2) {
          return -0x102;
        }
        uVar8 = (undefined2)((ulong)local_6 >> 0x10);
        local_12 = FILEL_0048(&local_16,unaff_SS,(int)*(undefined4 *)((int)puVar4 + 0xe),
                              (int)((ulong)*(undefined4 *)((int)puVar4 + 0xe) >> 0x10),
                              (int)(undefined4 *)local_6 + 0x13,uVar8,*(undefined2 *)local_6,
                              *(undefined2 *)((int)(undefined4 *)local_6 + 2),(int)*param_1,
                              (int)((ulong)*param_1 >> 0x10));
        if (local_12 != 2) {
          return -0x103;
        }
        iVar2 = SYSL_0090((int)*(undefined4 *)((int)puVar4 + 0xe),
                          (int)((ulong)*(undefined4 *)((int)puVar4 + 0xe) >> 0x10));
        if (iVar2 == 2) {
          *(undefined2 *)((int)puVar4 + 0xe) = 0;
          *(undefined2 *)(puVar4 + 4) = 0;
          return 2;
        }
        return -0x118;
      }
      local_14 = FUN_00d8_0816(*(undefined2 *)((int)puVar6 + 0xf),
                               *(undefined2 *)((int)puVar6 + 0x11),puVar4,uVar7);
      if (local_14 == 2) {
        local_10 = 0x20;
        iVar2 = *(int *)((int)puVar4 + 0x1a) * 0x20;
        uVar9 = (undefined2)((ulong)local_6 >> 0x10);
        puVar6 = (undefined4 *)local_6;
        uVar8 = *(undefined2 *)((int)puVar6 + 0x15);
        uVar10 = (undefined2)((ulong)local_a >> 0x10);
        iVar5 = (int)local_a;
        *(undefined2 *)(iVar5 + iVar2 + 0x10) = *(undefined2 *)((int)puVar6 + 0x13);
        *(undefined2 *)(iVar5 + iVar2 + 0x12) = uVar8;
        local_e = *(undefined2 *)(puVar4 + 7);
        local_c = *(undefined2 *)((int)puVar4 + 0x1e);
        iVar2 = FILEL_0048(&local_10,unaff_SS,iVar5 + *(int *)((int)puVar4 + 0x1a) * 0x20,uVar10,
                           &local_e,unaff_SS,*(undefined2 *)local_6,*(undefined2 *)((int)puVar6 + 2)
                           ,(int)*param_1,(int)((ulong)*param_1 >> 0x10));
        if (iVar2 != 2) {
          return -0x103;
        }
        local_10 = *(int *)((int)local_a + *(int *)((int)puVar4 + 0x1a) * 0x20 + 0x14) + 1;
        local_12 = 2;
      }
      else if (local_14 != -0x115) {
        return local_14;
      }
      local_12 = LBUFND_009a(puVar4,uVar7);
    }
  }
  return local_12;
}


// ---- LBUUT1_0aac @ 00d8:0aac

int __stdcall16far
LBUUT1_0aac(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
           undefined4 param_5,undefined4 *param_6)

{
  uint uVar1;
  undefined4 uVar2;
  undefined2 *puVar3;
  undefined2 uVar4;
  int iVar5;
  uint uVar6;
  int iVar7;
  uint uVar8;
  undefined4 *puVar9;
  int iVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  bool bVar14;
  bool bVar15;
  
  uVar4 = DAT_00d8_0000;
  if ((char)param_4 == '\0') {
    iVar5 = -0x115;
  }
  else {
    uVar11 = (undefined2)((ulong)param_6 >> 0x10);
    puVar9 = (undefined4 *)param_6;
    *(int *)0x0 = (int)(puVar9 + 8);
    *(undefined2 *)0x2 = uVar11;
    uVar2 = *(undefined4 *)((int)puVar9 + 0x12);
    *(undefined2 *)0x4 = (int)uVar2;
    *(undefined2 *)0x6 = (int)((ulong)uVar2 >> 0x10);
    *(undefined1 *)(puVar9 + 6) = 0;
    iVar5 = LBUUT1_0034(puVar9,uVar11);
    *(int *)0x14 = iVar5;
    if (iVar5 == 2) {
      iVar5 = LBUFND_0002(puVar9,uVar11);
      *(int *)0x14 = iVar5;
      if (iVar5 == 2) {
        iVar5 = LBUFND_0170(param_4,(int)param_5,(int)((ulong)param_5 >> 0x10),puVar9,uVar11);
        *(int *)0x14 = iVar5;
        if (iVar5 == 2) {
          if ((*(byte *)((int)*(undefined4 *)0x4 + *(int *)((int)puVar9 + 0x1a) * 0x20 + 0x1a) & 1)
              == 0) {
LAB_00d8_0c72:
            iVar5 = 2;
          }
          else {
            iVar7 = 0x20;
            iVar5 = *(int *)((int)puVar9 + 0x1a) * 0x20;
            uVar12 = (undefined2)((ulong)*(undefined4 *)0x4 >> 0x10);
            iVar10 = (int)*(undefined4 *)0x4;
            uVar13 = *(undefined2 *)(iVar10 + iVar5 + 0x12);
            *(undefined2 *)0x8 = *(undefined2 *)(iVar10 + iVar5 + 0x10);
            *(undefined2 *)0xa = uVar13;
            iVar5 = LBUFND_0002(puVar9,uVar11);
            while (*(int *)0x14 = iVar5, iVar5 == 2) {
              uVar6 = *(uint *)(puVar9 + 7) + 0x20;
              uVar8 = *(int *)((int)puVar9 + 0x1e) + (uint)(0xffdf < *(uint *)(puVar9 + 7));
              uVar13 = (undefined2)((ulong)*(undefined4 *)0x0 >> 0x10);
              iVar5 = (int)*(undefined4 *)0x0;
              uVar1 = *(uint *)(iVar5 + 0xd);
              bVar14 = uVar8 < uVar1;
              bVar15 = false;
              if (uVar8 == uVar1) {
                uVar1 = *(uint *)(iVar5 + 0xb);
                bVar14 = uVar6 < uVar1;
                bVar15 = uVar6 == uVar1;
              }
              if (!bVar14 && !bVar15) goto LAB_00d8_0c72;
              iVar5 = FUN_00d8_0816(*(undefined2 *)0x8,*(undefined2 *)0xa,puVar9,uVar11);
              *(int *)0x14 = iVar5;
              if ((iVar5 != -0x115) && (iVar5 != 2)) {
                return iVar5;
              }
              bVar15 = false;
              if (*(int *)0x14 == 2) {
                iVar7 = 0x20;
                bVar15 = (*(byte *)((int)*(undefined4 *)0x4 + *(int *)((int)puVar9 + 0x1a) * 0x20 +
                                   0x1a) & 1) == 0;
              }
              if (bVar15) {
                *(int *)0x10 = iVar7;
                iVar5 = *(int *)((int)puVar9 + 0x1a) * iVar7;
                uVar13 = (undefined2)((ulong)*(undefined4 *)0x4 >> 0x10);
                iVar10 = (int)*(undefined4 *)0x4;
                *(undefined2 *)(iVar10 + iVar5 + 0x10) = param_2;
                *(undefined2 *)(iVar10 + iVar5 + 0x12) = param_3;
                *(undefined2 *)
                 ((int)*(undefined4 *)0x4 + *(int *)((int)puVar9 + 0x1a) * iVar7 + 0x14) = param_1;
                uVar13 = *(undefined2 *)((int)puVar9 + 0x1e);
                *(undefined2 *)0xc = *(undefined2 *)(puVar9 + 7);
                *(undefined2 *)0xe = uVar13;
                puVar3 = (undefined2 *)*(undefined4 *)0x0;
                iVar5 = FILEL_0048(0x10,uVar4,
                                   (int)*(undefined4 *)0x4 + iVar7 * *(int *)((int)puVar9 + 0x1a),
                                   (int)((ulong)*(undefined4 *)0x4 >> 0x10),0xc,uVar4,*puVar3,
                                   ((undefined2 *)puVar3)[1],(int)*param_6,
                                   (int)((ulong)*param_6 >> 0x10));
                *(int *)0x14 = iVar5;
                if (iVar5 != 2) {
                  return -0x103;
                }
              }
              iVar5 = LBUFND_009a(puVar9,uVar11);
            }
          }
        }
      }
    }
  }
  return iVar5;
}


// ---- LBUUT1_0c7a @ 00d8:0c7a

int __stdcall16far
LBUUT1_0c7a(char param_1,undefined2 param_2,undefined4 param_3,uint param_4,undefined1 *param_5,
           undefined4 *param_6,undefined2 param_7)

{
  int *piVar1;
  undefined1 *puVar2;
  undefined2 uVar3;
  undefined4 uVar4;
  uint uVar5;
  int iVar6;
  uint uVar7;
  undefined4 *puVar8;
  undefined1 *puVar9;
  undefined1 *puVar10;
  undefined1 *puVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  undefined2 unaff_SS;
  bool bVar15;
  bool bVar16;
  undefined1 local_17;
  int local_16;
  int local_14;
  undefined2 local_12 [3];
  undefined1 *local_c;
  undefined4 local_8;
  
  if ((char)param_4 == '\0') {
    local_14 = -0x115;
  }
  else {
    uVar12 = (undefined2)((ulong)param_6 >> 0x10);
    puVar8 = (undefined4 *)param_6;
    local_8 = (undefined4 *)CONCAT22(uVar12,puVar8 + 8);
    local_c = (undefined1 *)*(undefined4 *)((int)puVar8 + 0x12);
    *(undefined1 *)(puVar8 + 6) = 0;
    local_14 = LBUUT1_0034(puVar8,uVar12);
    if (local_14 == 2) {
      local_14 = LBUUT1_01e7(param_4,(undefined1 *)param_5,(int)((ulong)param_5 >> 0x10),
                             (undefined4 *)param_6,(int)((ulong)param_6 >> 0x10),param_7);
      if (local_14 == 2) goto LAB_00d8_0ce7;
      bVar16 = local_14 == -0x115;
      while (bVar16) {
LAB_00d8_0ce7:
        uVar12 = (undefined2)((ulong)local_8 >> 0x10);
        puVar8 = (undefined4 *)local_8;
        uVar5 = (uint)*(byte *)(puVar8 + 2) + *(uint *)((int)puVar8 + 0xb);
        uVar7 = *(int *)((int)puVar8 + 0xd) +
                (uint)CARRY2((uint)*(byte *)(puVar8 + 2),*(uint *)((int)puVar8 + 0xb));
        bVar15 = uVar7 < *(uint *)((int)puVar8 + 0x11);
        bVar16 = false;
        if (uVar7 == *(uint *)((int)puVar8 + 0x11)) {
          bVar15 = uVar5 < *(uint *)((int)puVar8 + 0xf);
          bVar16 = uVar5 == *(uint *)((int)puVar8 + 0xf);
        }
        uVar13 = (undefined2)((ulong)param_6 >> 0x10);
        if (bVar15 || bVar16) {
          local_16 = 0;
          uVar14 = (undefined2)((ulong)local_c >> 0x10);
          puVar9 = (undefined1 *)local_c;
          puVar10 = puVar9;
          for (iVar6 = 0x20; iVar6 != 0; iVar6 = iVar6 + -1) {
            puVar2 = puVar10;
            puVar10 = puVar10 + 1;
            *puVar2 = 0;
          }
          uVar3 = *(undefined2 *)((int)puVar8 + 0x15);
          *(undefined2 *)(puVar9 + 0x10) = *(undefined2 *)((int)puVar8 + 0x13);
          *(undefined2 *)(puVar9 + 0x12) = uVar3;
          *local_c = (char)param_4;
          puVar10 = (undefined1 *)param_5;
          puVar11 = puVar9;
          for (uVar5 = param_4 & 0xff; puVar11 = puVar11 + 1, uVar5 != 0; uVar5 = uVar5 - 1) {
            puVar2 = puVar10;
            puVar10 = puVar10 + 1;
            *puVar11 = *puVar2;
          }
          *(undefined2 *)(puVar9 + 0x16) = 0;
          *(undefined2 *)(puVar9 + 0x18) = 0;
          puVar9[0x1a] = 0;
          *(undefined2 *)(puVar9 + 0x14) = param_2;
          local_12[0] = 0x20;
          uVar4 = *(undefined4 *)((int)(undefined4 *)param_6 + 0x12);
          local_14 = FILEL_0048(local_12,unaff_SS,(int)uVar4,(int)((ulong)uVar4 >> 0x10),
                                (int)puVar8 + 0xb,uVar12,*(undefined2 *)local_8,
                                *(undefined2 *)((int)puVar8 + 2),(int)*param_6,
                                (int)((ulong)*param_6 >> 0x10));
          if (local_14 == 2) {
            local_17 = 1;
            local_12[0] = 1;
            uVar12 = (undefined2)((ulong)local_8 >> 0x10);
            local_14 = FILEL_0048(local_12,unaff_SS,&local_17,unaff_SS,
                                  (int)(undefined4 *)local_8 + 0x13,uVar12,*(undefined2 *)local_8,
                                  *(undefined2 *)((int)(undefined4 *)local_8 + 2),(int)*param_6,
                                  (int)((ulong)*param_6 >> 0x10));
            if ((local_14 == 2) &&
               (uVar12 = (undefined2)((ulong)local_8 >> 0x10),
               local_14 = FILEL_0048(&param_2,unaff_SS,(int)param_3,(int)((ulong)param_3 >> 0x10),
                                     (int)(undefined4 *)local_8 + 0x13,uVar12,*(undefined2 *)local_8
                                     ,*(undefined2 *)((int)(undefined4 *)local_8 + 2),(int)*param_6,
                                     (int)((ulong)*param_6 >> 0x10)), local_14 == 2)) {
              piVar1 = (int *)((int)(undefined4 *)local_8 + 9);
              *piVar1 = *piVar1 + 1;
              if ((char)param_7 != '\x01') {
                return 2;
              }
              if (param_1 != -1) {
                return 2;
              }
              iVar6 = local_16 * 0x20;
              uVar12 = (undefined2)((ulong)local_c >> 0x10);
              puVar10 = (undefined1 *)local_c;
              iVar6 = LBUUT1_0aac(*(undefined2 *)(puVar10 + iVar6 + 0x14),
                                  *(undefined2 *)(puVar10 + iVar6 + 0x10),
                                  *(undefined2 *)(puVar10 + iVar6 + 0x12),param_4,
                                  (undefined1 *)param_5,(int)((ulong)param_5 >> 0x10),
                                  (undefined4 *)param_6,(int)((ulong)param_6 >> 0x10));
              return iVar6;
            }
          }
          return -0x103;
        }
        local_14 = FUN_00d8_08aa((undefined4 *)param_6,uVar13);
        bVar16 = local_14 == 2;
      }
    }
  }
  return local_14;
}


