// ---- caseD_4a @ 00b3:0002

int switchD_00b3:0731::caseD_4a(int *param_1,undefined4 param_2,undefined4 param_3)

{
  byte bVar1;
  uint in_CX;
  int iVar2;
  int iVar3;
  int *piVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  byte local_22;
  char local_21;
  int local_20;
  int local_1e;
  int local_1c;
  int local_1a;
  int local_18;
  uint local_14;
  uint local_12;
  int local_10;
  undefined1 local_e [8];
  int local_6;
  undefined2 uStack_4;
  
  uVar5 = (undefined2)((ulong)param_3 >> 0x10);
  iVar2 = (int)param_3;
  local_18 = DEWRU1_15_FEB_84_0587
                       (local_e,unaff_SS,&local_10,unaff_SS,&local_1c,unaff_SS,iVar2,uVar5);
  if (-1 < local_18) {
    uVar6 = (undefined2)((ulong)param_2 >> 0x10);
    iVar3 = (int)param_2;
    local_18 = DEWRU1_15_FEB_84_0587
                         (local_e,unaff_SS,&local_12,unaff_SS,&local_20,unaff_SS,iVar3,uVar6);
    if (-1 < local_18) {
      if ((local_1c == local_20) && (local_1a == local_1e)) {
        UTARI2_0002(0x12,iVar2,uVar5);
        local_6 = iVar2;
        uStack_4 = uVar5;
        UTARI2_0002(0x12,iVar3,uVar6);
        *param_1 = local_1c;
        uVar5 = (undefined2)((ulong)param_1 >> 0x10);
        piVar4 = (int *)param_1;
        piVar4[1] = local_1a;
        local_21 = '\0';
        local_22 = 1;
        while( true ) {
          if (local_10 != 0) {
            in_CX = local_12;
          }
          if ((local_10 == 0 || local_12 == 0) || (local_21 != '\0')) break;
          local_10 = local_10 + -1;
          local_12 = in_CX - 1;
          bVar1 = *(byte *)(local_6 + local_10 * 4);
          in_CX = local_12 * 4;
          if (bVar1 == *(byte *)(iVar3 + in_CX)) {
            if (3 < bVar1) {
              return -0x126;
            }
            local_14 = *(uint *)(local_6 + local_10 * 4 + 1);
            in_CX = *(uint *)(iVar3 + local_12 * 4 + 1);
            if (local_14 != in_CX) {
              if (in_CX < local_14) {
                local_14 = in_CX;
              }
              local_21 = -1;
            }
            iVar2 = local_14 - local_22;
            local_22 = 0;
                    /* WARNING: Switch is manually overridden */
            switch(bVar1) {
            case 0:
              *param_1 = *param_1 - iVar2;
              break;
            case 1:
              *param_1 = *param_1 + iVar2;
              break;
            case 2:
              piVar4[1] = piVar4[1] - iVar2;
              break;
            case 3:
              piVar4[1] = piVar4[1] + iVar2;
            }
          }
          else {
            local_21 = -1;
          }
        }
        local_18 = 2;
      }
      else {
        local_18 = -0x1f7;
      }
    }
  }
  return local_18;
}


// ---- FUN_00b3_017e @ 00b3:017e

int FUN_00b3_017e(undefined4 *param_1,undefined4 param_2)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 unaff_SS;
  undefined2 local_10;
  undefined2 local_e;
  undefined2 local_c;
  undefined2 local_a;
  int local_6;
  undefined2 local_4;
  
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  if (*(char *)((int)(undefined4 *)param_1 + 0x11) == -1) {
    local_4 = (undefined2)((ulong)*param_1 >> 0x10);
    local_6 = (int)*param_1;
    local_10 = *(undefined2 *)(local_6 + 10);
    local_e = *(undefined2 *)(local_6 + 0xc);
    local_c = local_10;
    local_a = local_e;
    iVar1 = DEWRU1_15_FEB_84_0757
                      (&local_c,unaff_SS,&local_10,unaff_SS,(undefined4 *)param_1,uVar2,(int)param_2
                       ,(int)((ulong)param_2 >> 0x10));
    if (iVar1 < 0) {
      return iVar1;
    }
  }
  return 2;
}


// ---- FUN_00b3_01d7 @ 00b3:01d7

void FUN_00b3_01d7(undefined4 *param_1)

{
  int iVar1;
  undefined4 *puVar2;
  undefined4 *puVar3;
  undefined4 *puVar4;
  undefined2 uVar5;
  
  puVar2 = (undefined4 *)param_1;
  uVar5 = (undefined2)((ulong)*param_1 >> 0x10);
  iVar1 = (int)*param_1;
  puVar3 = puVar2;
  UTARI2_0002(0xe,iVar1,uVar5);
  puVar4 = puVar3;
  UTARI2_0002(4,puVar3,uVar5);
  *(undefined1 *)puVar4 = 4;
  *(undefined2 *)((int)puVar3 + 1) = 5;
  *(int *)(iVar1 + 1) = *(int *)((int)puVar3 + 1) + 0xe;
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  *(undefined1 *)((int)puVar2 + 0x11) = 0;
  *(undefined1 *)((int)puVar2 + 0x13) = 0;
  return;
}


// ---- FUN_00b3_023f @ 00b3:023f

void FUN_00b3_023f(char *param_1,undefined1 *param_2,undefined2 *param_3)

{
  undefined1 *puVar1;
  undefined2 *puVar2;
  char *pcVar3;
  int iVar4;
  undefined1 *puVar5;
  undefined2 *puVar6;
  undefined2 *puVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  
  puVar5 = (undefined1 *)param_2;
  uVar8 = (undefined2)((ulong)param_3 >> 0x10);
  puVar6 = (undefined2 *)param_3;
  puVar7 = puVar6;
  for (iVar4 = 0x48; iVar4 != 0; iVar4 = iVar4 + -1) {
    puVar2 = puVar7;
    puVar7 = (undefined2 *)((int)puVar7 + 1);
    puVar1 = puVar5;
    puVar5 = puVar5 + 1;
    *(undefined1 *)puVar2 = *puVar1;
  }
  uVar9 = (undefined2)((ulong)param_1 >> 0x10);
  pcVar3 = (char *)param_1;
  *param_3 = pcVar3;
  puVar6[1] = uVar9;
  *(undefined1 *)((int)puVar6 + 0x13) = 0;
  UTARI2_0002(0x12,pcVar3,uVar9);
  if (*pcVar3 == '\x04') {
    *(undefined1 *)((int)puVar6 + 0x11) = 0;
  }
  else {
    *(undefined1 *)((int)puVar6 + 0x11) = 0xff;
  }
  return;
}


// ---- FUN_00b3_029c @ 00b3:029c

uint FUN_00b3_029c(undefined4 *param_1,undefined4 *param_2,undefined4 param_3)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  bool bVar5;
  int local_22;
  int local_20;
  int local_1e;
  int local_1c;
  int local_1a;
  int local_18;
  int local_16;
  int local_14;
  undefined1 local_12 [4];
  undefined1 local_e [2];
  uint local_c;
  int local_a;
  undefined2 uStack_8;
  undefined4 local_6;
  
  local_6 = *param_2;
  uVar2 = (undefined2)((ulong)local_6 >> 0x10);
  iVar1 = (int)local_6;
  uStack_8 = (undefined2)((ulong)*param_1 >> 0x10);
  local_a = (int)*param_1;
  local_16 = *(int *)(iVar1 + 10);
  local_14 = *(int *)(iVar1 + 0xc);
  local_1a = *(int *)(local_a + 10);
  local_18 = *(int *)(local_a + 0xc);
  local_c = DEWRU1_15_FEB_84_0587(local_12,unaff_SS,local_e,unaff_SS,&local_1e,unaff_SS,iVar1,uVar2)
  ;
  if (-1 < (int)local_c) {
    local_c = DEWRU1_15_FEB_84_0587
                        (local_12,unaff_SS,local_e,unaff_SS,&local_22,unaff_SS,local_a,uStack_8);
  }
  if (0x7fff < local_c) {
    return local_c;
  }
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  uVar3 = (undefined2)((ulong)param_3 >> 0x10);
  if ((local_1e == local_22) && (local_1c == local_20)) goto LAB_00b3_03d6;
  local_22 = local_1e;
  local_20 = local_1c;
  if (local_1a != local_1e) goto LAB_00b3_03b5;
  bVar5 = local_18 == local_1c;
  do {
    if (!bVar5) goto LAB_00b3_03b5;
    FUN_00b3_01d7((undefined4 *)param_1,uVar2);
LAB_00b3_03d6:
    while( true ) {
      local_c = switchD_00b3:0731::caseD_4a
                          (&local_22,unaff_SS,local_a,uStack_8,(int)local_6,
                           (int)((ulong)local_6 >> 0x10));
      if ((int)local_c < 0) {
        return local_c;
      }
      if ((local_1e == local_22) && (local_1c == local_20)) {
        return 2;
      }
      local_1e = local_22;
      local_1c = local_20;
      uVar4 = (undefined2)((ulong)param_2 >> 0x10);
      if ((local_16 == local_22) && (local_14 == local_20)) {
        FUN_00b3_01d7((undefined4 *)param_2,uVar4);
      }
      else {
        local_c = DEWRU1_15_FEB_84_0757
                            (&local_16,unaff_SS,&local_1e,unaff_SS,(undefined4 *)param_2,uVar4,
                             (int)param_3,uVar3);
        if (0x7fff < local_c) {
          return local_c;
        }
      }
      if (local_1a == local_22) break;
LAB_00b3_03b5:
      local_c = DEWRU1_15_FEB_84_0757
                          (&local_1a,unaff_SS,&local_22,unaff_SS,(undefined4 *)param_1,uVar2,
                           (int)param_3,uVar3);
      if ((int)local_c < 0) {
        return local_c;
      }
    }
    bVar5 = local_18 == local_20;
  } while( true );
}


// ---- DEWSEG_13_DEC_84_03fe @ 00b3:03fe

int __stdcall16far DEWSEG_13_DEC_84_03fe(undefined4 param_1,undefined4 param_2)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  undefined1 local_52 [72];
  int local_a;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  uVar2 = (undefined2)param_2;
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  if (*(char *)(iVar1 + 0x2c) == -1) {
    FUN_00b3_023f((int)*(undefined4 *)(iVar1 + 0x38),
                  (int)((ulong)*(undefined4 *)(iVar1 + 0x38) >> 0x10),iVar1,uVar3,local_52,unaff_SS)
    ;
    local_a = FUN_00b3_017e(iVar1,uVar3,uVar2,uVar4);
    if (-1 < local_a) {
      local_a = FUN_00b3_029c(local_52,unaff_SS,iVar1,uVar3,uVar2,uVar4);
    }
    if (local_a < 0) {
      return local_a;
    }
    local_a = FUN_00b3_017e(iVar1,uVar3,uVar2,uVar4);
    if (local_a < 0) {
      return local_a;
    }
  }
  if (*(char *)(iVar1 + 0x2d) == -1) {
    FUN_00b3_023f((int)*(undefined4 *)(iVar1 + 0x3c),
                  (int)((ulong)*(undefined4 *)(iVar1 + 0x3c) >> 0x10),iVar1,uVar3,local_52,unaff_SS)
    ;
    local_a = FUN_00b3_017e(local_52,unaff_SS,uVar2,uVar4);
    if (local_a < 0) {
      return local_a;
    }
    local_a = FUN_00b3_029c(local_52,unaff_SS,iVar1,uVar3,uVar2,uVar4);
    if (local_a < 0) {
      return local_a;
    }
    iVar1 = FUN_00b3_017e(local_52,unaff_SS,uVar2,uVar4);
    if (iVar1 < 0) {
      return iVar1;
    }
  }
  return 2;
}


// ---- FUN_00b3_04d0 @ 00b3:04d0

undefined2
FUN_00b3_04d0(undefined2 param_1,undefined2 *param_2,undefined4 *param_3,undefined4 param_4)

{
  undefined1 *puVar1;
  undefined4 *puVar2;
  undefined1 *puVar3;
  uint uVar4;
  int iVar5;
  undefined4 *puVar6;
  undefined4 *puVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  
  uVar8 = (undefined2)((ulong)param_3 >> 0x10);
  puVar6 = (undefined4 *)param_3;
  uVar9 = (undefined2)((ulong)puVar6[8] >> 0x10);
  puVar3 = (undefined1 *)(undefined1 *)puVar6[8];
  UTARI2_0002(*(undefined2 *)(puVar3 + 1),puVar3,uVar9);
  puVar7 = puVar6;
  for (iVar5 = 0x48; iVar5 != 0; iVar5 = iVar5 + -1) {
    puVar2 = puVar7;
    puVar7 = (undefined4 *)((int)puVar7 + 1);
    puVar1 = puVar3;
    puVar3 = puVar3 + 1;
    *(undefined1 *)puVar2 = *puVar1;
  }
  uVar9 = (undefined2)((ulong)*param_3 >> 0x10);
  iVar5 = (int)*param_3;
  *param_2 = *(undefined2 *)(iVar5 + 10);
  ((undefined2 *)param_2)[1] = *(undefined2 *)(iVar5 + 0xc);
  uVar9 = (undefined2)((ulong)param_4 >> 0x10);
  uVar4 = DEFR05_27_MAR_84_00cb
                    ((int)puVar6[8],(int)((ulong)puVar6[8] >> 0x10),(int)puVar6[9],
                     (int)((ulong)puVar6[9] >> 0x10),(int)param_4,uVar9);
  if (0x7fff < uVar4) {
    DEHK07_31_OCT_83_0002(uVar4,(int)param_4,uVar9);
  }
  *(undefined2 *)(puVar6 + 8) = 0;
  *(undefined2 *)((int)puVar6 + 0x22) = 0;
  *(undefined2 *)(puVar6 + 9) = 0;
  *(undefined2 *)((int)puVar6 + 0x26) = 0;
  return param_1;
}


// ---- FUN_00b3_0579 @ 00b3:0579

undefined2 FUN_00b3_0579(uint param_1,uint param_2,byte *param_3,byte *param_4)

{
  byte *pbVar1;
  byte *pbVar2;
  byte *pbVar3;
  int iVar4;
  int iVar5;
  byte *pbVar6;
  byte *pbVar7;
  byte *pbVar8;
  byte *pbVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  int iVar12;
  bool bVar13;
  byte local_13;
  uint local_12;
  
  uVar10 = (undefined2)((ulong)param_3 >> 0x10);
  pbVar3 = (byte *)param_3;
  uVar11 = (undefined2)((ulong)param_4 >> 0x10);
  pbVar8 = (byte *)param_4;
  pbVar7 = pbVar8;
  pbVar9 = pbVar3;
  for (iVar4 = 0xe; iVar4 != 0; iVar4 = iVar4 + -1) {
    pbVar2 = pbVar9;
    pbVar9 = pbVar9 + 1;
    pbVar1 = pbVar7;
    pbVar7 = pbVar7 + 1;
    *pbVar2 = *pbVar1;
  }
  local_12 = 1;
  if (pbVar8[0xe] == 3) {
    *(int *)(pbVar3 + 10) = *(int *)(pbVar8 + 0x11) + *(int *)(pbVar8 + 10);
    *(int *)(pbVar3 + 0xc) = *(int *)(pbVar8 + 0x13) + *(int *)(pbVar8 + 0xc);
    UTARI2_0002(7,pbVar8,uVar11);
    param_4 = (byte *)CONCAT22(uVar11,pbVar8);
    local_12 = 5;
  }
  iVar12 = (int)((ulong)param_4 >> 0x10);
  pbVar6 = (byte *)param_4;
  UTARI2_0002(0xe,pbVar6,iVar12);
  param_3._0_2_ = pbVar3;
  UTARI2_0002(0xe,pbVar3,uVar10);
  pbVar8 = pbVar6;
  UTARI2_0002(*(int *)(pbVar6 + 1) - local_12,pbVar6,iVar12);
  pbVar7 = pbVar6;
  pbVar9 = (byte *)param_3;
  for (iVar4 = 4; iVar4 != 0; iVar4 = iVar4 + -1) {
    pbVar2 = pbVar9;
    pbVar9 = pbVar9 + 1;
    pbVar1 = pbVar7;
    pbVar7 = pbVar7 + 1;
    *pbVar2 = *pbVar1;
  }
  UTARI2_0002(4,pbVar6,iVar12);
  param_4 = (byte *)CONCAT22(iVar12,pbVar6);
  UTARI2_0002(4,(byte *)param_3,uVar10);
  local_12 = 0;
  while( true ) {
    iVar4 = (int)((ulong)param_4 >> 0x10);
    if ((param_2 <= local_12) || (pbVar8 <= (byte *)param_4)) break;
    local_13 = *param_4;
    if (3 < local_13) {
      return 0xfeda;
    }
                    /* WARNING: Switch is manually overridden */
    switch(local_13) {
    case 0:
      *(int *)(pbVar3 + 10) = *(int *)(pbVar3 + 10) + *(int *)((byte *)param_4 + 1);
      break;
    case 1:
      *(int *)(pbVar3 + 10) = *(int *)(pbVar3 + 10) - *(int *)((byte *)param_4 + 1);
      break;
    case 2:
      *(int *)(pbVar3 + 0xc) = *(int *)(pbVar3 + 0xc) + *(int *)((byte *)param_4 + 1);
      break;
    case 3:
      *(int *)(pbVar3 + 0xc) = *(int *)(pbVar3 + 0xc) - *(int *)((byte *)param_4 + 1);
    }
    UTARI2_0002(4,(byte *)param_4,iVar4);
    param_4 = (byte *)CONCAT22(iVar4,(byte *)param_4);
    local_12 = local_12 + 1;
  }
  if (param_2 == local_12) {
    bVar13 = false;
    if (iVar4 + ((uint)(byte *)param_4 >> 4) == iVar12 + ((uint)pbVar8 >> 4)) {
      bVar13 = ((byte)param_4 & 0xf) == ((byte)pbVar8 & 0xf);
    }
    if (bVar13) {
                    /* WARNING: Switch is manually overridden */
      switch(local_13) {
      case 0:
        *(int *)(pbVar3 + 10) = *(int *)(pbVar3 + 10) + -1;
        break;
      case 1:
        *(int *)(pbVar3 + 10) = *(int *)(pbVar3 + 10) + 1;
        break;
      case 2:
        *(int *)(pbVar3 + 0xc) = *(int *)(pbVar3 + 0xc) + -1;
        break;
      case 3:
        *(int *)(pbVar3 + 0xc) = *(int *)(pbVar3 + 0xc) + 1;
      }
    }
    if (param_1 < 0x7fff) {
      iVar12 = param_1 << 2;
    }
    else {
      iVar12 = UTARI2_0026((byte *)param_4,iVar4,pbVar8,iVar12);
    }
    pbVar7 = (byte *)param_4;
    UTARI2_0002(iVar12,(byte *)param_4,iVar4);
    iVar5 = iVar12;
    pbVar9 = (byte *)param_3;
    if (pbVar8 < pbVar7) {
      uVar10 = 0xfe07;
    }
    else {
      for (; iVar5 != 0; iVar5 = iVar5 + -1) {
        pbVar1 = (byte *)param_4;
        param_4._0_2_ = (byte *)param_4 + 1;
        *pbVar9 = *pbVar1;
        pbVar9 = pbVar9 + 1;
      }
      iVar4 = iVar12;
      if (pbVar7 < pbVar8) {
        UTARI2_0002((param_1 - 1) * 4,(byte *)param_3,uVar10);
        *(int *)((byte *)param_3 + 1) = *(int *)((byte *)param_3 + 1) + 1;
        iVar4 = 4;
      }
      UTARI2_0002(iVar4,(byte *)param_3,uVar10);
      param_3 = (byte *)CONCAT22(uVar10,(byte *)param_3);
      *param_3 = 4;
      *(int *)(pbVar3 + 0xf) = iVar12 + 5;
      *(int *)(pbVar3 + 1) = *(int *)(pbVar3 + 0xf) + 0xe;
      uVar10 = 2;
    }
  }
  else {
    uVar10 = 0xfe08;
  }
  return uVar10;
}


// ---- FUN_00b3_0828 @ 00b3:0828

uint FUN_00b3_0828(undefined4 *param_1,undefined4 param_2)

{
  uint uVar1;
  undefined4 *puVar2;
  undefined2 uVar4;
  undefined2 unaff_SS;
  bool bVar6;
  bool bVar7;
  bool bVar8;
  int local_12;
  int local_10;
  uint local_e;
  undefined1 local_c [2];
  undefined1 local_a [4];
  int local_6;
  undefined2 uStack_4;
  undefined2 uVar3;
  undefined2 uVar5;
  
  uStack_4 = (undefined2)((ulong)*param_1 >> 0x10);
  local_6 = (int)*param_1;
  local_e = DEWRU1_15_FEB_84_0587
                      (local_a,unaff_SS,local_c,unaff_SS,&local_12,unaff_SS,local_6,uStack_4);
  bVar8 = SBORROW2(local_e,-1);
  bVar7 = (int)(local_e + 1) < 0;
  bVar6 = local_e == 0xffff;
  puVar2 = (undefined4 *)param_1;
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  uVar3 = (undefined2)param_2;
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  if ((int)local_e < 0) {
LAB_00b3_08a2:
    if (bVar6 || bVar8 != bVar7) {
      return local_e;
    }
LAB_00b3_08a4:
    local_12 = *(int *)(local_6 + 10);
    local_10 = *(int *)(local_6 + 0xc);
  }
  else if (*(char *)(puVar2 + 0xb) == -1) {
    if (*(char *)((int)puVar2 + 0x13) == -1) {
      if ((*(int *)((int)puVar2 + 0x2e) != local_12) || (*(int *)(puVar2 + 0xc) != local_10)) {
        local_e = DEWRU1_15_FEB_84_0757
                            (local_6 + 10,uStack_4,(int)puVar2 + 0x2e,uVar4,puVar2,uVar4,uVar3,uVar5
                            );
        bVar8 = SBORROW2(local_e,-1);
        bVar7 = (int)(local_e + 1) < 0;
        bVar6 = local_e == 0xffff;
        goto LAB_00b3_08a2;
      }
      goto LAB_00b3_08a4;
    }
    if ((*(int *)((int)puVar2 + 0x2e) == *(int *)(local_6 + 10)) &&
       (*(int *)(puVar2 + 0xc) == *(int *)(local_6 + 0xc))) goto LAB_00b3_0932;
    local_e = FUN_00b3_017e(puVar2,uVar4,uVar3,uVar5);
    bVar8 = SBORROW2(local_e,-1);
    bVar7 = (int)(local_e + 1) < 0;
    bVar6 = local_e == 0xffff;
    if ((int)local_e < 0) goto LAB_00b3_08a2;
    local_e = DEWRU1_15_FEB_84_0757
                        (local_6 + 10,uStack_4,(int)puVar2 + 0x2e,uVar4,puVar2,uVar4,uVar3,uVar5);
    if (0x7fff < local_e) {
      return local_e;
    }
  }
  else if (*(char *)((int)puVar2 + 0x13) != -1) goto LAB_00b3_0932;
  local_e = FUN_00b3_017e(puVar2,uVar4,uVar3,uVar5);
  if ((int)local_e < 0) {
    return local_e;
  }
LAB_00b3_0932:
  if ((*(char *)((int)puVar2 + 0x2d) != -1) ||
     (((*(int *)((int)puVar2 + 0x32) == local_12 && (*(int *)(puVar2 + 0xd) == local_10)) ||
      (uVar1 = DEWRU1_15_FEB_84_0757
                         (local_6 + 10,uStack_4,(int)puVar2 + 0x32,uVar4,puVar2,uVar4,uVar3,uVar5),
      -1 < (int)uVar1)))) {
    uVar1 = 2;
  }
  return uVar1;
}


// ---- DEWSEG_13_DEC_84_097d @ 00b3:097d

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

uint __stdcall16far DEWSEG_13_DEC_84_097d(char *param_1,undefined4 param_2)

{
  char *pcVar1;
  char *pcVar2;
  char *pcVar3;
  undefined4 uVar4;
  int iVar5;
  uint uVar6;
  char *pcVar7;
  int iVar8;
  int iVar9;
  char *pcVar10;
  char *pcVar11;
  char *pcVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  undefined2 uVar15;
  undefined2 uVar16;
  char *local_10;
  undefined2 uStack_e;
  
  uVar13 = (undefined2)((ulong)param_2 >> 0x10);
  iVar9 = (int)param_2;
  uVar4 = *(undefined4 *)(iVar9 + 2);
  uVar14 = (undefined2)((ulong)param_1 >> 0x10);
  pcVar10 = (char *)param_1;
  uStack_e = (undefined2)((ulong)*(char **)(pcVar10 + 0x3c) >> 0x10);
  local_10 = (char *)*(char **)(pcVar10 + 0x3c);
  uVar15 = (undefined2)((ulong)*(undefined4 *)param_1 >> 0x10);
  iVar8 = (int)*(undefined4 *)param_1;
  if (pcVar10[0x28] == -1) {
    iVar5 = *(int *)(iVar8 + 1) + 0x10;
  }
  else {
    iVar5 = *(int *)((int)*(undefined4 *)(pcVar10 + 0x40) + 1);
  }
  uVar6 = DEFR04_16_APR_84_06cf
                    (0xffff,pcVar10 + 0x20,uVar14,pcVar10 + 0x24,uVar14,
                     *(int *)((int)*(undefined4 *)(pcVar10 + 0x38) + 1) + *(int *)(local_10 + 1) +
                     0x1d0 + iVar5 * 2,iVar9,uVar13);
  if (0x7fff < uVar6) {
    return uVar6;
  }
  uVar16 = (undefined2)((ulong)*(char **)(pcVar10 + 0x20) >> 0x10);
  pcVar7 = (char *)*(char **)(pcVar10 + 0x20);
  UTARI2_0002(*(undefined2 *)(pcVar7 + 1),pcVar7,uVar16);
  pcVar12 = pcVar10;
  pcVar11 = pcVar7;
  for (iVar5 = 0x48; iVar5 != 0; iVar5 = iVar5 + -1) {
    pcVar2 = pcVar11;
    pcVar11 = pcVar11 + 1;
    pcVar1 = pcVar12;
    pcVar12 = pcVar12 + 1;
    *pcVar2 = *pcVar1;
  }
  UTARI2_0002(0x48,pcVar7,uVar16);
  *(char **)(pcVar10 + 0x38) = pcVar7;
  *(undefined2 *)(pcVar10 + 0x3a) = uVar16;
  uVar6 = FUN_00b3_0579(*(undefined2 *)(pcVar10 + 0x2a),0,pcVar7,uVar16,
                        (int)*(undefined4 *)(pcVar10 + 0xc),
                        (int)((ulong)*(undefined4 *)(pcVar10 + 0xc) >> 0x10));
  if (-1 < (int)uVar6) {
    UTARI2_0002(*(int *)(pcVar7 + 1) + 0x30,pcVar7,uVar16);
    *(char **)(pcVar10 + 0x3c) = pcVar7;
    *(undefined2 *)(pcVar10 + 0x3e) = uVar16;
    uVar6 = FUN_00b3_0579(0x7fff,*(int *)(pcVar10 + 0x2a) + 1,pcVar7,uVar16,
                          (int)*(undefined4 *)(pcVar10 + 0xc),
                          (int)((ulong)*(undefined4 *)(pcVar10 + 0xc) >> 0x10));
    local_10 = pcVar7;
    uStack_e = uVar16;
  }
  if ((int)uVar6 < 0) {
LAB_00b3_0b7b:
    uVar6 = FUN_00b3_04d0(uVar6,(int)uVar4 + 0x1c,(int)((ulong)uVar4 >> 0x10),pcVar10,uVar14,iVar9,
                          uVar13);
  }
  else {
    UTARI2_0002(*(int *)(local_10 + 1) + 0x30,local_10,uStack_e);
    if (pcVar10[0x28] == -1) {
      pcVar1 = *(char **)param_1;
      pcVar12 = (char *)pcVar1;
      pcVar11 = local_10;
      for (iVar8 = *(int *)(iVar8 + 1); iVar8 != 0; iVar8 = iVar8 + -1) {
        pcVar3 = pcVar11;
        pcVar11 = pcVar11 + 1;
        pcVar2 = pcVar12;
        pcVar12 = pcVar12 + 1;
        *pcVar3 = *pcVar2;
      }
      *(char **)param_1 = local_10;
      *(undefined2 *)(pcVar10 + 2) = uStack_e;
      uVar6 = FUN_00b3_0828(pcVar10,uVar14,iVar9,uVar13);
      if (0x7fff < uVar6) goto LAB_00b3_0b7b;
    }
    else {
      pcVar1 = *(char **)(pcVar10 + 0x40);
      pcVar12 = (char *)pcVar1;
      pcVar11 = local_10;
      for (iVar8 = *(int *)((int)*(undefined4 *)(pcVar10 + 0x40) + 1); iVar8 != 0;
          iVar8 = iVar8 + -1) {
        pcVar3 = pcVar11;
        pcVar11 = pcVar11 + 1;
        pcVar2 = pcVar12;
        pcVar12 = pcVar12 + 1;
        *pcVar3 = *pcVar2;
      }
    }
    *(char **)(pcVar10 + 0x40) = local_10;
    *(undefined2 *)(pcVar10 + 0x42) = uStack_e;
    pcVar11 = local_10;
    UTARI2_0002(*(undefined2 *)(local_10 + 1),local_10,uStack_e);
    *(char **)param_1 = pcVar11;
    *(undefined2 *)(pcVar10 + 2) = uStack_e;
    pcVar12 = pcVar11;
    for (iVar8 = *(int *)(local_10 + 1); iVar8 != 0; iVar8 = iVar8 + -1) {
      pcVar2 = pcVar12;
      pcVar12 = pcVar12 + 1;
      pcVar1 = local_10;
      local_10 = local_10 + 1;
      *pcVar2 = *pcVar1;
    }
    UTARI2_0002(0x12,pcVar11,uStack_e);
    if (*pcVar11 == '\x04') {
      pcVar10[0x11] = '\0';
    }
    else {
      pcVar10[0x11] = -1;
    }
    uVar6 = 2;
  }
  return uVar6;
}


// ---- DEWSEG_13_DEC_84_0c34 @ 00b3:0c34

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __stdcall16far DEWSEG_13_DEC_84_0c34(undefined4 *param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined4 uVar3;
  undefined1 *puVar4;
  int iVar5;
  undefined4 *puVar6;
  undefined1 *puVar7;
  undefined1 *puVar8;
  undefined1 *puVar9;
  undefined1 *puVar10;
  undefined1 *puVar11;
  undefined1 *puVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  undefined2 uVar15;
  undefined2 uVar16;
  undefined2 uVar17;
  
  uVar13 = (undefined2)((ulong)param_1 >> 0x10);
  puVar6 = (undefined4 *)param_1;
  uVar14 = (undefined2)((ulong)puVar6[0xe] >> 0x10);
  puVar7 = (undefined1 *)(undefined1 *)puVar6[0xe];
  uVar15 = (undefined2)((ulong)puVar6[0xf] >> 0x10);
  puVar8 = (undefined1 *)(undefined1 *)puVar6[0xf];
  uVar16 = (undefined2)((ulong)puVar6[0x10] >> 0x10);
  puVar9 = (undefined1 *)(undefined1 *)puVar6[0x10];
  uVar17 = (undefined2)((ulong)*param_1 >> 0x10);
  puVar10 = (undefined1 *)(undefined1 *)*param_1;
  uVar3 = *(undefined4 *)((int)param_2 + 0x38);
  *(int *)(puVar6 + 0xe) = (int)uVar3;
  *(undefined2 *)((int)puVar6 + 0x3a) = (int)((ulong)uVar3 >> 0x10);
  puVar4 = (undefined1 *)puVar6[0xe];
  puVar11 = (undefined1 *)puVar4;
  puVar12 = puVar7;
  for (iVar5 = *(int *)(puVar7 + 1); iVar5 != 0; iVar5 = iVar5 + -1) {
    puVar2 = puVar11;
    puVar11 = puVar11 + 1;
    puVar1 = puVar12;
    puVar12 = puVar12 + 1;
    *puVar2 = *puVar1;
  }
  UTARI2_0002(*(undefined2 *)(puVar7 + 1),(int)puVar6[0xe],(int)((ulong)puVar6[0xe] >> 0x10));
  *(undefined1 **)(puVar6 + 0xf) = puVar7;
  *(undefined2 *)((int)puVar6 + 0x3e) = uVar14;
  puVar4 = (undefined1 *)puVar6[0xf];
  puVar11 = (undefined1 *)puVar4;
  puVar12 = puVar8;
  for (iVar5 = *(int *)(puVar8 + 1); iVar5 != 0; iVar5 = iVar5 + -1) {
    puVar2 = puVar11;
    puVar11 = puVar11 + 1;
    puVar1 = puVar12;
    puVar12 = puVar12 + 1;
    *puVar2 = *puVar1;
  }
  UTARI2_0002(*(undefined2 *)(puVar8 + 1),(int)puVar6[0xf],(int)((ulong)puVar6[0xf] >> 0x10));
  *(undefined1 **)(puVar6 + 0x10) = puVar8;
  *(undefined2 *)((int)puVar6 + 0x42) = uVar15;
  puVar4 = (undefined1 *)puVar6[0x10];
  puVar11 = (undefined1 *)puVar4;
  puVar12 = puVar9;
  for (iVar5 = *(int *)(puVar9 + 1); iVar5 != 0; iVar5 = iVar5 + -1) {
    puVar2 = puVar11;
    puVar11 = puVar11 + 1;
    puVar1 = puVar12;
    puVar12 = puVar12 + 1;
    *puVar2 = *puVar1;
  }
  UTARI2_0002(*(undefined2 *)(puVar9 + 1),(int)puVar6[0x10],(int)((ulong)puVar6[0x10] >> 0x10));
  *(undefined1 **)param_1 = puVar9;
  *(undefined2 *)((int)puVar6 + 2) = uVar16;
  puVar4 = (undefined1 *)*param_1;
  puVar12 = (undefined1 *)puVar4;
  for (iVar5 = *(int *)(puVar10 + 1); iVar5 != 0; iVar5 = iVar5 + -1) {
    puVar2 = puVar12;
    puVar12 = puVar12 + 1;
    puVar1 = puVar10;
    puVar10 = puVar10 + 1;
    *puVar2 = *puVar1;
  }
  return;
}


// ---- DEWSEG_13_DEC_84_0d52 @ 00b3:0d52

uint __stdcall16far
DEWSEG_13_DEC_84_0d52(undefined2 *param_1,int *param_2,undefined4 *param_3,undefined4 param_4)

{
  byte bVar1;
  char cVar2;
  uint uVar3;
  byte extraout_AH;
  undefined1 uVar4;
  undefined1 extraout_AH_00;
  int *piVar5;
  undefined4 *puVar6;
  int iVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  undefined2 unaff_SS;
  undefined2 local_3e;
  undefined2 local_3c;
  uint local_3a;
  uint local_38;
  int local_36;
  int local_34;
  undefined1 local_32 [6];
  undefined1 local_2c [8];
  int local_24;
  undefined2 uStack_22;
  undefined4 local_c;
  undefined4 local_8;
  
  local_c = *param_3;
  uVar8 = (undefined2)((ulong)local_c >> 0x10);
  local_34 = *param_2 - *(int *)((int)local_c + 10);
  uVar9 = (undefined2)((ulong)param_2 >> 0x10);
  piVar5 = (int *)param_2;
  local_36 = piVar5[1] - *(int *)((int)local_c + 0xc);
  uVar8 = (undefined2)((ulong)param_3 >> 0x10);
  puVar6 = (undefined4 *)param_3;
  uVar10 = (undefined2)((ulong)puVar6[3] >> 0x10);
  iVar7 = (int)puVar6[3];
  UTARI2_0002(0x19,iVar7,uVar10);
  _local_24 = CONCAT22(uVar10,iVar7);
  bVar1 = *(byte *)(iVar7 + *(int *)((int)puVar6 + 0x2a) * 4);
  if (bVar1 < 2) {
    local_34 = 0;
  }
  else if (bVar1 < 4) {
    local_36 = 0;
  }
  cVar2 = *(char *)((int)puVar6 + 0x11);
  uVar11 = (undefined2)((ulong)param_4 >> 0x10);
  uVar10 = (undefined2)param_4;
  local_38 = DEWSEG_13_DEC_84_097d(puVar6,uVar8,uVar10,uVar11);
  if (0x7fff < local_38) {
    return local_38;
  }
  local_c = *param_3;
  uVar12 = (undefined2)((ulong)local_c >> 0x10);
  iVar7 = (int)local_c;
  local_8 = puVar6[0x10];
  *param_2 = local_34 + *(int *)(iVar7 + 10);
  piVar5[1] = local_36 + *(int *)(iVar7 + 0xc);
  uVar3 = DEWRU1_15_FEB_84_0423(piVar5,uVar9,iVar7,uVar12,uVar10,uVar11);
  local_3a = uVar3;
  if ((int)uVar3 < 0) {
LAB_00b3_0e81:
    if ((int)uVar3 < 0) goto LAB_00b3_0eeb;
  }
  else {
    DEPRMP_09_MAY_84_043f(1,uVar10,uVar11);
    if (cVar2 == -1) {
      DEPRMP_09_MAY_84_043f((uint)extraout_AH << 8,uVar10,uVar11);
    }
    if (*(int *)((int)puVar6 + 0x36) != 0) {
      uVar3 = DEDR09_13_DEC_83_0002(uVar10,uVar11);
      local_38 = uVar3;
      goto LAB_00b3_0e81;
    }
  }
  *(int *)((int)puVar6 + 0x2e) = *(int *)((int)puVar6 + 0x2e) + local_34;
  *(int *)(puVar6 + 0xc) = *(int *)(puVar6 + 0xc) + local_36;
  *(int *)((int)puVar6 + 0x32) = *(int *)((int)puVar6 + 0x32) + local_34;
  *(int *)(puVar6 + 0xd) = *(int *)(puVar6 + 0xd) + local_36;
  iVar7 = *param_2;
  uVar12 = (undefined2)((ulong)local_8 >> 0x10);
  *(int *)((int)local_8 + 10) = iVar7;
  uVar13 = (undefined2)((ulong)local_c >> 0x10);
  *(int *)((int)local_c + 10) = iVar7;
  iVar7 = piVar5[1];
  *(int *)((int)local_8 + 0xc) = iVar7;
  *(int *)((int)local_c + 0xc) = iVar7;
  uVar3 = DEWSEG_13_DEC_84_03fe(puVar6,uVar8,uVar10,uVar11);
  local_38 = uVar3;
  if (uVar3 < 0x8000) {
    local_38 = DEWRU1_15_FEB_84_0587
                         (local_2c,unaff_SS,local_32,unaff_SS,&local_3e,unaff_SS,(int)*param_3,
                          (int)((ulong)*param_3 >> 0x10));
    DEWSEG_13_DEC_84_0c34(puVar6,uVar8,uVar10,uVar11);
    local_c = *param_3;
    local_38 = DEFR05_27_MAR_84_00cb
                         ((int)puVar6[8],(int)((ulong)puVar6[8] >> 0x10),(int)puVar6[9],
                          (int)((ulong)puVar6[9] >> 0x10),uVar10,uVar11);
    if (0x7fff < local_38) {
      DEHK07_31_OCT_83_0002(local_38,uVar10,uVar11);
    }
    *(undefined2 *)(puVar6 + 8) = 0;
    *(undefined2 *)((int)puVar6 + 0x22) = 0;
    *(undefined2 *)(puVar6 + 9) = 0;
    *(undefined2 *)((int)puVar6 + 0x26) = 0;
    *param_1 = local_3e;
    ((undefined2 *)param_1)[1] = local_3c;
    uVar12 = (undefined2)((ulong)local_c >> 0x10);
    *param_2 = *(int *)((int)local_c + 10);
    piVar5[1] = *(int *)((int)local_c + 0xc);
    uVar3 = DEWRU1_15_FEB_84_0359(puVar6,uVar8,uVar10,uVar11);
    uVar4 = (undefined1)(uVar3 >> 8);
    if (*(char *)((int)puVar6 + 0x11) == -1) {
      DEPRMP_09_MAY_84_03e0(CONCAT11(uVar4,1),uVar3 & 0xff00,uVar10,uVar11);
      uVar4 = extraout_AH_00;
    }
    DEPRMP_09_MAY_84_03e0(CONCAT11(uVar4,1),CONCAT11(uVar4,1),uVar10,uVar11);
    *(undefined1 *)(puVar6 + 10) = 0;
    return 2;
  }
LAB_00b3_0eeb:
  uVar3 = FUN_00b3_04d0(uVar3,piVar5,uVar9,puVar6,uVar8,uVar10,uVar11);
  return uVar3;
}


// ---- FUN_00b3_0ffc @ 00b3:0ffc

uint FUN_00b3_0ffc(undefined1 *param_1,undefined4 param_2,undefined4 param_3,undefined2 *param_4,
                  undefined1 *param_5,undefined4 param_6)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined1 uVar3;
  uint uVar4;
  int iVar5;
  undefined1 *puVar6;
  undefined2 uVar7;
  undefined1 *puVar8;
  undefined1 *puVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined2 unaff_SS;
  undefined1 *local_e;
  undefined2 uStack_c;
  undefined1 local_a [4];
  undefined1 local_6 [4];
  
  uVar10 = (undefined2)((ulong)param_5 >> 0x10);
  puVar6 = (undefined1 *)param_5;
  uVar7 = (undefined2)param_6;
  uVar11 = (undefined2)((ulong)param_6 >> 0x10);
  local_e = puVar6;
  uStack_c = uVar10;
  if (puVar6[0xe] == '\x03') {
    uVar4 = DEFR04_16_APR_84_06cf
                      (0xffff,local_a,unaff_SS,local_6,unaff_SS,*(undefined2 *)(puVar6 + 1),uVar7,
                       uVar11);
    if (0x7fff < uVar4) {
      return uVar4;
    }
    uStack_c = local_a._2_2_;
    local_e = local_a._0_2_;
    UTARI2_0002(*(undefined2 *)(local_e + 1),local_e,uStack_c);
    puVar8 = puVar6;
    puVar9 = local_e;
    for (iVar5 = *(int *)(puVar6 + 1); iVar5 != 0; iVar5 = iVar5 + -1) {
      puVar2 = puVar9;
      puVar9 = puVar9 + 1;
      puVar1 = puVar8;
      puVar8 = puVar8 + 1;
      *puVar2 = *puVar1;
    }
    DEWR01_06_JUN_84_0002(local_e,uStack_c);
  }
  uVar12 = (undefined2)((ulong)param_2 >> 0x10);
  uVar3 = DEWRUT_26_JUN_84_004d
                    ((int)param_2 + 2,uVar12,(int)param_2,uVar12,(int)param_3,
                     (int)((ulong)param_3 >> 0x10),((undefined2 *)param_4)[1],*param_4,uVar7,uVar11,
                     local_e,uStack_c);
  *param_1 = uVar3;
  if ((puVar6[0xe] != '\x03') ||
     (uVar4 = DEFR05_27_MAR_84_00cb
                        (local_a._0_2_,local_a._2_2_,local_6._0_2_,local_6._2_2_,uVar7,uVar11),
     -1 < (int)uVar4)) {
    uVar4 = 2;
  }
  return uVar4;
}


// ---- DEWSEG_13_DEC_84_10d5 @ 00b3:10d5

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

uint __stdcall16far
DEWSEG_13_DEC_84_10d5(undefined2 *param_1,int *param_2,undefined4 *param_3,undefined4 param_4)

{
  char *pcVar1;
  uint uVar2;
  byte *pbVar3;
  undefined2 uVar4;
  byte extraout_AH;
  undefined1 extraout_AH_00;
  int iVar5;
  undefined4 *puVar6;
  char *pcVar7;
  char *pcVar8;
  int iVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  int iVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  undefined2 unaff_SS;
  bool bVar15;
  bool bVar16;
  bool bVar17;
  char local_44;
  undefined1 local_43 [3];
  int local_40;
  int local_3e;
  uint local_3c;
  int local_3a;
  undefined4 local_38;
  int local_34;
  int iStack_32;
  char *local_30;
  int iStack_2e;
  undefined1 local_2c [4];
  undefined1 local_28 [4];
  int local_24;
  int iStack_22;
  char *local_20;
  byte *local_10;
  byte *local_c;
  undefined2 uStack_a;
  byte *local_8;
  undefined2 uStack_6;
  
  uVar4 = _UNK_00b3_0000;
  uVar10 = (undefined2)((ulong)param_4 >> 0x10);
  iVar5 = (int)param_4;
  local_20 = (char *)*(undefined4 *)(iVar5 + 2);
  if (((char *)local_20)[3] == '\0') {
    local_43[0] = 3;
  }
  else {
    local_43[0] = 4;
  }
  uVar11 = (undefined2)((ulong)param_3 >> 0x10);
  puVar6 = (undefined4 *)param_3;
  iStack_22 = (int)((ulong)puVar6[8] >> 0x10);
  local_24 = (int)puVar6[8];
  if (iStack_22 != 0 || local_24 != 0) {
    *(undefined1 *)(local_24 + 5) = 0;
  }
  DEINPT_08_MAY_84_0002(iVar5,uVar10);
  local_3c = DEFI22_08_MAY_84_0267
                       (local_43._0_2_,local_2c,unaff_SS,local_28,unaff_SS,0,0,
                        (uint)((char *)local_20 + 0x14) & 0xff00,(char *)local_20 + 0x14,
                        (int)((ulong)local_20 >> 0x10),iVar5,uVar10);
  if (iStack_22 != 0 || local_24 != 0) {
    *(undefined1 *)(local_24 + 5) = local_43[0];
  }
  if (local_3c < 0x8000) {
    pcVar8 = local_28._0_2_;
    iVar9 = local_28._2_2_;
    if (*local_20 == -1) {
      iVar12 = (int)((ulong)local_20 >> 0x10);
      pcVar7 = (char *)local_20;
      DEWR02_31_OCT_83_0002(pcVar7 + 0x14,iVar12,pcVar8,iVar9,iVar5,uVar10);
      pcVar8 = pcVar7;
      iVar9 = iVar12;
    }
    else {
      UTARI2_0002(*(undefined2 *)(pcVar8 + 1),pcVar8,iVar9);
    }
    _local_30 = (char *)CONCAT22(iVar9,pcVar8);
    if (iVar9 == 0 && pcVar8 == (char *)0x0) {
LAB_00b3_13e4:
      local_3c = 0xfeda;
    }
    else {
      local_3c = FUN_00b3_0ffc(&local_44,unaff_SS,&local_40,unaff_SS,&local_3a,unaff_SS,
                               (char *)local_20 + 0x14,(int)((ulong)local_20 >> 0x10),pcVar8,iVar9,
                               iVar5,uVar10);
      bVar17 = SBORROW2(local_3c,-1);
      bVar16 = (int)(local_3c + 1) < 0;
      bVar15 = local_3c == 0xffff;
LAB_00b3_11da:
      if (!bVar15 && bVar17 == bVar16) {
        if (local_44 != -1) goto LAB_00b3_13e4;
        local_3c = DEWRU1_15_FEB_84_021e(puVar6,uVar11,iVar5,uVar10);
        bVar17 = SBORROW2(local_3c,-1);
        bVar16 = (int)(local_3c + 1) < 0;
        bVar15 = local_3c == 0xffff;
        if (-1 < (int)local_3c) {
          local_10 = (byte *)*param_3;
          local_3c = FUN_00b3_0579(local_3a,0,(byte *)local_10,(int)((ulong)local_10 >> 0x10),
                                   (char *)_local_30,(int)((ulong)_local_30 >> 0x10));
          while( true ) {
            bVar17 = SBORROW2(local_3c,-1);
            bVar16 = (int)(local_3c + 1) < 0;
            bVar15 = local_3c == 0xffff;
            if ((int)local_3c < 0) break;
            uVar13 = (undefined2)((ulong)local_10 >> 0x10);
            pbVar3 = (byte *)local_10;
            UTARI2_0002(*(undefined2 *)(pbVar3 + 1),pbVar3,uVar13);
            _local_c = (byte *)CONCAT22(uVar13,pbVar3);
            local_3c = FUN_00b3_0579(0x7fff,local_3a + 1,pbVar3,uVar13,(char *)_local_30,
                                     (int)((ulong)_local_30 >> 0x10));
            bVar17 = SBORROW2(local_3c,-1);
            bVar16 = (int)(local_3c + 1) < 0;
            bVar15 = local_3c == 0xffff;
            if ((int)local_3c < 0) break;
            uVar13 = (undefined2)((ulong)_local_c >> 0x10);
            pbVar3 = (byte *)_local_c;
            UTARI2_0002(*(undefined2 *)(pbVar3 + 1),pbVar3,uVar13);
            _local_8 = (byte *)CONCAT22(uVar13,pbVar3);
            local_3c = FUN_00b3_0579(1,local_3a,pbVar3,uVar13,(char *)_local_30,
                                     (int)((ulong)_local_30 >> 0x10));
            if (-1 < (int)local_3c) {
              *(undefined1 *)((int)puVar6 + 0x29) = 0xff;
              *(undefined1 *)(puVar6 + 10) = 0xff;
              *(undefined1 *)((int)puVar6 + 0x11) = 0xff;
              *(int *)((int)puVar6 + 0x2a) = local_3a;
              *(char **)(puVar6 + 1) = local_28._0_2_;
              *(undefined2 *)((int)puVar6 + 6) = local_28._2_2_;
              *(int *)(puVar6 + 2) = local_2c._0_2_;
              *(undefined2 *)((int)puVar6 + 10) = local_2c._2_2_;
              *(char **)(puVar6 + 3) = (char *)_local_30;
              *(undefined2 *)((int)puVar6 + 0xe) = (int)((ulong)_local_30 >> 0x10);
              *(byte **)param_3 = (byte *)_local_8;
              *(undefined2 *)((int)puVar6 + 2) = (int)((ulong)_local_8 >> 0x10);
              *(byte **)(puVar6 + 0xe) = (byte *)local_10;
              *(undefined2 *)((int)puVar6 + 0x3a) = (int)((ulong)local_10 >> 0x10);
              *(byte **)(puVar6 + 0xf) = (byte *)_local_c;
              *(undefined2 *)((int)puVar6 + 0x3e) = (int)((ulong)_local_c >> 0x10);
              *(undefined2 *)(puVar6 + 0x10) = 0;
              *(undefined2 *)((int)puVar6 + 0x42) = 0;
              iVar12 = (int)((ulong)puVar6[3] >> 0x10);
              iVar9 = (int)puVar6[3];
              DEWRUT_26_JUN_84_0682(iVar9,iVar12,(int)puVar6[1],(int)((ulong)puVar6[1] >> 0x10));
              if (iVar12 == 0 && iVar9 == 0) goto LAB_00b3_13e4;
              if ((local_3a == 0) && (*(char *)(iVar9 + 4) == '\x05')) {
                *(undefined1 *)(puVar6 + 0xb) = 0;
              }
              else {
                *(undefined1 *)(puVar6 + 0xb) = 0xff;
              }
              uVar13 = (undefined2)((ulong)_local_c >> 0x10);
              pbVar3 = (byte *)_local_c;
              local_34 = iVar9;
              iStack_32 = iVar12;
              UTARI2_0002(0x12,pbVar3,uVar13);
              local_38 = (byte *)CONCAT22(uVar13,pbVar3);
              if ((*pbVar3 == 4) && (*(char *)(local_34 + 0xb) == '\x05')) {
                *(undefined1 *)((int)puVar6 + 0x2d) = 0;
              }
              else {
                *(undefined1 *)((int)puVar6 + 0x2d) = 0xff;
              }
              uVar14 = (undefined2)((ulong)_local_8 >> 0x10);
              pbVar3 = (byte *)_local_8;
              uVar13 = *(undefined2 *)(pbVar3 + 10);
              *param_1 = uVar13;
              *(undefined2 *)((int)puVar6 + 0x2e) = uVar13;
              uVar13 = *(undefined2 *)(pbVar3 + 0xc);
              ((undefined2 *)param_1)[1] = uVar13;
              *(undefined2 *)(puVar6 + 0xc) = uVar13;
              if (*local_38 == 4) {
                UTARI2_0002(0x12,pbVar3,uVar14);
                local_38 = (byte *)CONCAT22(uVar14,pbVar3);
                if (3 < *pbVar3) goto LAB_00b3_13e4;
                    /* WARNING: Switch is manually overridden */
                switch(*local_38) {
                case 0:
                  local_40 = local_40 + -1;
                  break;
                case 1:
                  local_40 = local_40 + 1;
                  break;
                case 2:
                  local_3e = local_3e + -1;
                  break;
                case 3:
                  local_3e = local_3e + 1;
                }
              }
              *param_2 = local_40;
              *(int *)((int)puVar6 + 0x32) = local_40;
              ((int *)param_2)[1] = local_3e;
              *(int *)(puVar6 + 0xd) = local_3e;
              uVar13 = (undefined2)((ulong)_local_8 >> 0x10);
              if (local_43[0] == '\x03') {
                local_3c = DECNFG_21_JUN_84_0239
                                     ((byte *)_local_8 + 7,uVar13,0x57,0,uVar4,iVar5,uVar10);
                ((char *)_local_30 + 5)[0] = '\t';
                ((char *)_local_30 + 5)[1] = '\0';
                uVar4 = 8;
              }
              else {
                local_3c = DECNFG_21_JUN_84_0239
                                     ((byte *)_local_8 + 7,uVar13,0x57,0xf,uVar4,iVar5,uVar10);
                ((char *)_local_30 + 5)[0] = '\x11';
                ((char *)_local_30 + 5)[1] = '\0';
                uVar4 = 0x10;
              }
              *(undefined2 *)((byte *)_local_8 + 5) = uVar4;
              *(undefined2 *)((byte *)local_10 + 5) = uVar4;
              *(undefined2 *)((byte *)_local_c + 5) = uVar4;
              if (0x7fff < local_3c) {
                return local_3c;
              }
              DEDR12_21_DEC_83_0002(0,(int)puVar6[1],(int)((ulong)puVar6[1] >> 0x10),iVar5,uVar10);
              uVar4 = (undefined2)((ulong)_local_30 >> 0x10);
              uVar2 = *(uint *)((char *)_local_30 + 5);
              pcVar1 = (char *)_local_30 + 5;
              pcVar1[0] = '\0';
              pcVar1[1] = '\0';
              local_43._1_2_ = uVar2;
              DEDR12_21_DEC_83_0002
                        (0x7ffe,(int)puVar6[1],(int)((ulong)puVar6[1] >> 0x10),iVar5,uVar10);
              uVar4 = (undefined2)((ulong)_local_30 >> 0x10);
              *(undefined2 *)((char *)_local_30 + 5) = local_43._1_2_;
              uVar4 = DEOB11_06_JAN_84_0002(local_43._1_2_ & 0xff00,(char *)_local_30,uVar4);
              *(undefined2 *)((char *)_local_30 + 5) = uVar4;
              DEWRU1_15_FEB_84_0359(puVar6,uVar11,iVar5,uVar10);
              DEPRMP_09_MAY_84_03e0(CONCAT11(extraout_AH,1),(uint)extraout_AH << 8,iVar5,uVar10);
              DEPRMP_09_MAY_84_03e0
                        (CONCAT11(extraout_AH_00,1),CONCAT11(extraout_AH_00,1),iVar5,uVar10);
              return 2;
            }
          }
        }
        goto LAB_00b3_11da;
      }
    }
  }
  else {
    local_3c = 0xfedb;
  }
  return local_3c;
}


