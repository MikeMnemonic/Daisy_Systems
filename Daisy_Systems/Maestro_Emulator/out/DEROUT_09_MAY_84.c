// ---- caseD_85 @ 0081:0002

int switchD_0081:0758::caseD_85(int *param_1,int *param_2)

{
  int iVar1;
  int iVar2;
  
  iVar1 = *param_2 - *param_1;
  if (iVar1 < 0) {
    iVar1 = -iVar1;
  }
  iVar2 = ((int *)param_2)[1] - ((int *)param_1)[1];
  if (iVar2 < 0) {
    iVar2 = -iVar2;
  }
  return iVar1 + iVar2;
}


// ---- FUN_0081_0030 @ 0081:0030

void FUN_0081_0030(undefined1 param_1,uint *param_2,uint *param_3,uint *param_4,uint *param_5)

{
  uint uVar1;
  undefined2 uVar2;
  undefined1 in_CF;
  undefined2 uVar3;
  
  uVar2 = (undefined2)((ulong)param_5 >> 0x10);
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  if (((CONCAT11(in_CF,param_1) >> 1 | CONCAT11(in_CF,param_1) << 8) & 0x100) == 0) {
    ((uint *)param_2)[1] = ((uint *)param_5)[1];
  }
  else {
    *param_2 = *param_5;
    param_5 = (uint *)CONCAT22(uVar2,(uint *)param_5 + 1);
    param_4 = (uint *)CONCAT22((int)((ulong)param_4 >> 0x10),(uint *)param_4 + 1);
    param_3 = (uint *)CONCAT22((int)((ulong)param_3 >> 0x10),(uint *)param_3 + 1);
    param_2 = (uint *)CONCAT22(uVar3,(uint *)param_2 + 1);
  }
  uVar1 = *param_5;
  if ((uVar1 <= *param_3) && (uVar1 = *param_3, *param_4 < uVar1)) {
    uVar1 = *param_4;
  }
  *param_2 = uVar1;
  return;
}


// ---- FUN_0081_00b2 @ 0081:00b2

uint FUN_0081_00b2(byte param_1,byte param_2,undefined4 param_3,undefined4 param_4,int *param_5,
                  undefined1 *param_6)

{
  uint uVar1;
  int *piVar2;
  undefined2 uVar3;
  undefined1 auStack_100 [228];
  undefined2 local_1c;
  undefined1 *local_1a;
  undefined2 local_18;
  undefined2 local_16;
  undefined2 local_14;
  undefined2 local_12;
  int *local_10;
  int iStack_8;
  int local_6;
  uint uStack_4;
  
  uVar1 = *(uint *)((undefined1 *)param_6 + 1);
  piVar2 = (int *)param_5;
  uVar3 = (undefined2)((ulong)param_5 >> 0x10);
  uStack_4 = uVar1;
  if ((param_2 & 1) != 0) {
                    /* WARNING: Switch is manually overridden */
    switch(*param_6) {
    case 0:
      *param_5 = *param_5 + 1;
      break;
    case 1:
      *param_5 = *param_5 + -1;
      break;
    case 2:
      piVar2[1] = piVar2[1] + 1;
      break;
    case 3:
      piVar2[1] = piVar2[1] + -1;
    }
    uStack_4 = uVar1 - 1;
  }
  if ((param_1 & 1) != 0) {
    uStack_4 = uStack_4 - 1;
  }
  if (uStack_4 == 0) {
    return uVar1 & 0xff00;
  }
  uStack_4 = uStack_4 - 1;
  iStack_8 = *param_5;
  local_6 = piVar2[1];
  local_14 = (undefined2)param_4;
  local_12 = (undefined2)((ulong)param_4 >> 0x10);
  local_18 = (undefined2)param_3;
  local_16 = (undefined2)((ulong)param_3 >> 0x10);
  local_10 = piVar2;
                    /* WARNING: Switch is manually overridden */
  switch(*param_6) {
  case 0:
    iStack_8 = uStack_4 + *param_5;
    local_10 = &iStack_8;
    local_1a = auStack_100;
    local_1c = 0x160;
    FUN_0081_0030();
    local_6 = iStack_8 + 1;
    break;
  case 1:
    iStack_8 = *param_5 - uStack_4;
    local_1a = auStack_100;
    local_1c = 0x189;
    FUN_0081_0030();
    local_6 = iStack_8 + -1;
    break;
  case 2:
    local_6 = uStack_4 + piVar2[1];
    local_10 = &iStack_8;
    local_1a = (undefined1 *)CONCAT11((char)((uint)local_10 >> 8),0xff);
    local_1c = 0x1b9;
    FUN_0081_0030();
    local_6 = local_6 + 1;
    goto LAB_0081_01e7;
  case 3:
    local_6 = piVar2[1] - uStack_4;
    local_1a = (undefined1 *)CONCAT11((char)((uint)&iStack_8 >> 8),0xff);
    local_1c = 0x1e3;
    FUN_0081_0030();
    local_6 = local_6 + -1;
LAB_0081_01e7:
    piVar2[1] = local_6;
    goto LAB_0081_01ee;
  }
  *param_5 = local_6;
LAB_0081_01ee:
  return CONCAT11((char)((uint)local_6 >> 8),0xff);
}


// ---- FUN_0081_01fa @ 0081:01fa

undefined2
FUN_0081_01fa(byte *param_1,undefined4 param_2,int *param_3,undefined4 param_4,undefined4 param_5)

{
  byte *pbVar1;
  byte bVar2;
  undefined4 uVar3;
  byte *pbVar4;
  undefined1 uVar6;
  int iVar5;
  byte bVar7;
  int iVar8;
  int iVar9;
  int *piVar10;
  byte *pbVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  undefined2 unaff_SS;
  byte bVar15;
  bool bVar16;
  undefined4 uStack_26;
  byte *pbStack_22;
  int iStack_20;
  byte *pbStack_1e;
  int iStack_1c;
  byte *pbStack_1a;
  uint uStack_18;
  uint uStack_16;
  uint uStack_14;
  int iStack_12;
  int iStack_10;
  undefined4 uStack_e;
  undefined4 uStack_a;
  byte *pbStack_6;
  int iStack_4;
  
  uVar12 = (undefined2)((ulong)param_4 >> 0x10);
  uVar3 = *(undefined4 *)((int)param_4 + 4);
  uVar13 = (undefined2)((ulong)param_3 >> 0x10);
  piVar10 = (int *)param_3;
  piVar10[2] = (int)uVar3;
  piVar10[3] = (int)((ulong)uVar3 >> 0x10);
  uVar3 = *(undefined4 *)((int)param_4 + 8);
  piVar10[4] = (int)uVar3;
  piVar10[5] = (int)((ulong)uVar3 >> 0x10);
  uStack_16 = 0x7fff;
  pbStack_6 = (byte *)0x0;
  iStack_4 = 0;
  iStack_10 = 0;
  pbVar4 = (byte *)param_1;
  bVar7 = 0xff;
  if ((int)((ulong)param_1 >> 0x10) == 0 && pbVar4 == (byte *)0x0) {
    bVar7 = 0;
  }
  bVar2 = *param_1;
  do {
    iVar5 = iStack_4;
    uVar6 = (undefined1)((uint)pbVar4 >> 8);
    DEFI07_31_OCT_83_0002
              (CONCAT11(uVar6,0xff),CONCAT11(uVar6,1),pbStack_6,iStack_4,
               (int)*(undefined4 *)(piVar10 + 2),(int)((ulong)*(undefined4 *)(piVar10 + 2) >> 0x10))
    ;
    if (iVar5 == 0 && pbStack_6 == (byte *)0x0) {
      if (uStack_16 == 0x7fff) {
        uVar12 = 0xfdd6;
      }
      else {
        uVar12 = 2;
      }
      return uVar12;
    }
    pbVar4 = pbStack_6;
    iStack_4 = iVar5;
    UTARI2_0002(0x19,pbStack_6,iVar5);
    uStack_a = (byte *)CONCAT22(iVar5,pbVar4);
    iStack_12 = 0;
    iStack_1c = *(int *)(pbStack_6 + 10);
    pbVar4 = *(byte **)(pbStack_6 + 0xc);
    pbStack_1a = pbVar4;
    while( true ) {
      uVar12 = (undefined2)((ulong)uStack_a >> 0x10);
      pbVar11 = (byte *)uStack_a;
      pbVar4 = (byte *)CONCAT11((char)((uint)pbVar4 >> 8),4);
      if (3 < *uStack_a) break;
      UTARI2_0002(4,pbVar11,uVar12);
      uStack_e = (byte *)CONCAT22(uVar12,pbVar11);
      if (iStack_12 == 0) {
        iVar5 = 0xff;
      }
      else {
        iVar5 = 0;
      }
      uStack_26 = CONCAT22(uStack_26._2_2_,iVar5 << 8);
      bVar15 = 0;
      if (*uStack_e == 4) {
        uStack_26 = CONCAT31(uStack_26._1_3_,0xff);
      }
      else {
        uStack_26 = (ulong)uStack_26._1_3_ << 8;
      }
      iStack_20 = iStack_1c;
      pbStack_1e = pbStack_1a;
      uVar14 = (undefined2)((ulong)param_2 >> 0x10);
      uVar12 = uStack_26._1_2_;
      iVar5 = FUN_0081_00b2((undefined2)uStack_26,uVar12,(int)&uStack_26 + 2,unaff_SS,(int)param_2,
                            uVar14,&iStack_1c,unaff_SS,(byte *)uStack_a,
                            (int)((ulong)uStack_a >> 0x10));
      bVar16 = (((uint)bVar15 << 7 | iVar5 << 8) & 0x100) != 0;
      if (bVar16) {
        uStack_14 = switchD_0081:0758::caseD_85((int)&uStack_26 + 2,unaff_SS,(int)param_2,uVar14);
        bVar16 = uStack_14 < uStack_16;
        if (!bVar16) goto LAB_0081_032b;
        if (uStack_14 == 0) {
          bVar16 = (bVar7 & bVar2 & 1) != 0;
          goto LAB_0081_032b;
        }
LAB_0081_0330:
        uStack_16 = uStack_14;
        *param_3 = uStack_26._2_2_;
        piVar10[1] = (int)pbStack_22;
        piVar10[6] = (int)pbStack_6;
        piVar10[7] = iStack_4;
        piVar10[8] = iStack_10 + 1;
        piVar10[9] = iStack_12 + 1;
        iVar5 = (int)param_5;
        uVar12 = (undefined2)((ulong)param_5 >> 0x10);
        if (((iStack_12 == 0) || (iStack_20 != uStack_26._2_2_)) ||
           (bVar16 = pbStack_1e == pbStack_22, !bVar16)) {
          *(undefined1 *)((int)piVar10 + 0x19) = 3;
          uVar6 = *(undefined1 *)(iVar5 + (uint)*uStack_a + 0x34);
        }
        else {
          *(undefined1 *)((int)piVar10 + 0x19) = 2;
          pbVar4 = (byte *)(iVar5 + 0x28);
          iVar8 = 4;
          do {
            iVar9 = iVar8;
            iVar8 = iVar9;
            if (iVar9 == 0) goto LAB_0081_03a8;
            do {
              if (iVar8 == 0) break;
              iVar8 = iVar8 + -1;
              pbVar1 = pbVar4;
              pbVar4 = pbVar4 + 1;
              bVar16 = ((byte *)uStack_a)[3] == *pbVar1;
            } while (!bVar16);
          } while (!bVar16);
          iVar9 = iVar9 - iVar8;
LAB_0081_03a8:
          uStack_18 = iVar9 - 1;
          if (3 < uStack_18) {
            return 0xfeda;
          }
          uVar6 = *(undefined1 *)(iVar5 + uStack_18 + 0x30);
        }
        *(undefined1 *)(piVar10 + 0xd) = uVar6;
      }
      else {
LAB_0081_032b:
        if (bVar16) goto LAB_0081_0330;
      }
      iStack_12 = iStack_12 + 1;
      pbVar4 = (byte *)uStack_e;
      uStack_a = uStack_e;
    }
    iStack_10 = iStack_10 + 1;
  } while( true );
}


// ---- FUN_0081_0412 @ 0081:0412

undefined2
FUN_0081_0412(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
             undefined4 param_5)

{
  undefined4 uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  
  uVar3 = (undefined2)((ulong)param_4 >> 0x10);
  uVar1 = *(undefined4 *)((int)param_4 + 4);
  uVar4 = (undefined2)((ulong)uVar1 >> 0x10);
  iVar2 = (int)uVar1;
  if (*(byte *)(iVar2 + 5) < 9) {
    if (*(byte *)(iVar2 + 5) < 8) {
                    /* WARNING: Switch is manually overridden */
      switch(*(undefined1 *)(iVar2 + 5)) {
      default:
        uVar3 = 0xfdd6;
        break;
      case 3:
        uVar3 = FUN_0081_01fa((int)param_1,(int)((ulong)param_1 >> 0x10),(int)param_2,
                              (int)((ulong)param_2 >> 0x10),(int)param_3,
                              (int)((ulong)param_3 >> 0x10),(int)param_4,uVar3,(int)param_5,
                              (int)((ulong)param_5 >> 0x10));
      }
    }
    else {
      uVar3 = 0xfe6e;
    }
  }
  else {
    uVar3 = 0xfe9c;
  }
  return uVar3;
}


// ---- FUN_0081_0486 @ 0081:0486

void FUN_0081_0486(byte param_1,int *param_2,int *param_3)

{
  int *piVar1;
  undefined2 uVar2;
  
  *param_2 = *param_3;
  uVar2 = (undefined2)((ulong)param_2 >> 0x10);
  piVar1 = (int *)param_2;
  piVar1[1] = ((int *)param_3)[1];
  if (param_1 < 4) {
                    /* WARNING: Switch is manually overridden */
    switch(param_1) {
    case 0:
      *param_2 = *param_2 + -1;
      break;
    case 1:
      *param_2 = *param_2 + 1;
      break;
    case 2:
      piVar1[1] = piVar1[1] + -1;
      break;
    case 3:
      piVar1[1] = piVar1[1] + 1;
    }
  }
  return;
}


// ---- FUN_0081_04e1 @ 0081:04e1

void FUN_0081_04e1(uint *param_1,undefined2 *param_2,uint *param_3)

{
  uint uVar1;
  uint uVar2;
  int iVar3;
  int iVar4;
  uint *puVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  
  uVar1 = *param_3;
  if (*param_1 <= uVar1) {
    uVar1 = *param_1;
  }
  uVar6 = (undefined2)((ulong)param_3 >> 0x10);
  uVar2 = ((uint *)param_3)[1];
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  puVar5 = (uint *)param_1;
  if (puVar5[1] <= uVar2) {
    uVar2 = puVar5[1];
  }
  iVar3 = *param_1 - *param_3;
  if (iVar3 < 0) {
    iVar3 = -iVar3;
  }
  iVar4 = puVar5[1] - ((uint *)param_3)[1];
  if (iVar4 < 0) {
    iVar4 = -iVar4;
  }
  DEFI20_14_JUL_83_0002(((undefined2 *)param_2)[1],*param_2,iVar3 + 1,iVar4 + 1,uVar2,uVar1);
  return;
}


// ---- FUN_0081_0562 @ 0081:0562

undefined2 FUN_0081_0562(byte *param_1,undefined4 param_2)

{
  byte bVar1;
  byte bVar2;
  int iVar3;
  int *piVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  byte local_1b;
  int local_1a;
  int local_18;
  int local_16;
  int local_14;
  uint local_12;
  uint local_10;
  uint local_e;
  uint local_c;
  int *local_a;
  int *local_6;
  
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  iVar3 = (int)param_2;
  local_6 = (int *)*(undefined4 *)(iVar3 + 0xc);
  local_a = (int *)*(undefined4 *)(iVar3 + 0x10);
  local_c = 0x7fff;
  *param_1 = 0xff;
  local_12 = 0;
  do {
    if (3 < local_12) break;
    uVar6 = (undefined2)((ulong)local_6 >> 0x10);
    if ((*(byte *)((int *)local_6 + 0xd) & *(byte *)(iVar3 + local_12 + 0x24)) != 0) {
      FUN_0081_0486(local_12,&local_16,unaff_SS,(int *)local_6,uVar6);
      local_10 = 0;
      do {
        if (3 < local_10) break;
        uVar6 = (undefined2)((ulong)local_a >> 0x10);
        if ((*(byte *)((int *)local_a + 0xd) & *(byte *)(iVar3 + local_10 + 0x24)) != 0) {
          FUN_0081_0486(local_10,&local_1a,unaff_SS,(int *)local_a,uVar6);
          local_e = switchD_0081:0758::caseD_85(&local_1a,unaff_SS,&local_16,unaff_SS);
          local_1b = 2;
          if ((local_16 == local_1a) || (local_14 == local_18)) {
            local_1b = 1;
            uVar6 = (undefined2)((ulong)local_6 >> 0x10);
            if ((*local_a == local_16) &&
               (((((int *)local_a)[1] == local_14 && (*local_6 == local_1a)) &&
                (((int *)local_6)[1] == local_18)))) {
              local_1b = 0;
              local_e = 0;
            }
            else {
              bVar1 = FUN_0081_04e1(&local_1a,unaff_SS,(int *)local_6,uVar6,&local_16,unaff_SS);
              bVar2 = FUN_0081_04e1(&local_1a,unaff_SS,(int *)local_a,(int)((ulong)local_a >> 0x10),
                                    &local_16,unaff_SS);
              if (((bVar2 | bVar1) & 1) != 0) {
                local_1b = 3;
                local_e = local_e + 3;
              }
            }
          }
          if ((local_e < local_c) || (local_1b < *param_1)) {
            local_c = local_e;
            *param_1 = local_1b;
            uVar6 = (undefined2)((ulong)local_6 >> 0x10);
            piVar4 = (int *)local_6;
            piVar4[10] = local_16;
            piVar4[0xb] = local_14;
            *(undefined1 *)(piVar4 + 0xc) = (undefined1)local_12;
            uVar6 = (undefined2)((ulong)local_a >> 0x10);
            piVar4 = (int *)local_a;
            piVar4[10] = local_1a;
            piVar4[0xb] = local_18;
            *(undefined1 *)(piVar4 + 0xc) = (undefined1)local_10;
          }
        }
        local_10 = local_10 + 1;
      } while (local_10 != 0);
    }
    local_12 = local_12 + 1;
  } while (local_12 != 0);
  if (local_c == 0x7fff) {
    uVar5 = 0xfdd5;
  }
  else {
    uVar5 = 2;
  }
  return uVar5;
}


// ---- caseD_d5 @ 0081:06fe

uint switchD_0081:0758::caseD_d5(int *param_1,undefined4 param_2,undefined4 param_3)

{
  uint *puVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  uint uVar5;
  uint uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  byte bVar10;
  bool bVar11;
  int iStack_10;
  undefined4 uStack_e;
  
  uVar7 = (undefined2)((ulong)param_3 >> 0x10);
  uVar2 = *(undefined4 *)((int)param_3 + 0xc);
  uVar8 = (undefined2)((ulong)uVar2 >> 0x10);
  iVar3 = (int)uVar2;
  uVar2 = *(undefined4 *)((int)param_3 + 0x10);
  uVar7 = (undefined2)((ulong)uVar2 >> 0x10);
  iVar4 = (int)uVar2;
  uVar9 = (undefined2)((ulong)param_2 >> 0x10);
  puVar1 = (uint *)((int)param_2 + *param_1 * 4);
  uStack_e = (uint *)CONCAT22(uVar9,puVar1);
  *puVar1 = *(uint *)(iVar3 + 0x14);
  puVar1[1] = *(uint *)(iVar3 + 0x16);
                    /* WARNING: Switch is manually overridden */
  switch(*(undefined1 *)(iVar3 + 0x18)) {
  case 0:
    uVar6 = *(uint *)(iVar4 + 0x14);
    bVar10 = *(uint *)(iVar3 + 0x14) < uVar6;
    if (*(uint *)(iVar3 + 0x14) <= uVar6) {
LAB_0081_0787:
      uVar6 = *(uint *)(iVar4 + 0x16);
      goto LAB_0081_07b2;
    }
    break;
  case 1:
    uVar6 = *(uint *)(iVar4 + 0x14);
    bVar10 = *(uint *)(iVar3 + 0x14) < uVar6;
    if (!(bool)bVar10) goto LAB_0081_0787;
    break;
  case 2:
    uVar6 = *(uint *)(iVar4 + 0x16);
    bVar10 = *(uint *)(iVar3 + 0x16) < uVar6;
    if (uVar6 < *(uint *)(iVar3 + 0x16)) goto LAB_0081_07b2;
LAB_0081_07bb:
    uVar6 = *(uint *)(iVar4 + 0x14);
    break;
  case 3:
    uVar6 = *(uint *)(iVar4 + 0x16);
    bVar10 = *(uint *)(iVar3 + 0x16) < uVar6;
    if (!(bool)bVar10) goto LAB_0081_07bb;
LAB_0081_07b2:
    puVar1[1] = uVar6;
    goto LAB_0081_07c8;
  }
  *uStack_e = uVar6;
LAB_0081_07c8:
  uVar5 = FUN_0081_04e1(puVar1,uVar9,iVar4,uVar7,iVar4 + 0x14,uVar7);
  uVar6 = ((uint)bVar10 << 8 | uVar5 & 0xff) >> 1;
  bVar11 = false;
  if (((uVar6 | uVar5 << 8) & 0x100) != 0) {
    bVar10 = *(uint *)(iVar3 + 0x14) < *uStack_e;
    if (*(uint *)(iVar3 + 0x14) == *uStack_e) {
      *puVar1 = *(uint *)(iVar4 + 0x14);
      uVar6 = *(uint *)(iVar3 + 0x16);
    }
    else {
      *uStack_e = *(uint *)(iVar3 + 0x14);
      uVar6 = *(uint *)(iVar4 + 0x16);
    }
    puVar1[1] = uVar6;
    uVar5 = FUN_0081_04e1(puVar1,uVar9,iVar3,uVar8,iVar3 + 0x14,uVar8);
    uVar6 = ((uint)bVar10 << 8 | uVar5 & 0xff) >> 1;
    bVar11 = ((uVar6 | uVar5 << 8) & 0x100) != 0;
  }
  uVar6 = uVar6 & 0xff;
  if (bVar11) {
    if ((*(char *)(iVar3 + 0x18) == '\x02') || (*(char *)(iVar3 + 0x18) == '\x03')) {
      iStack_10 = *(int *)(iVar4 + 0x14) - *(int *)(iVar3 + 0x14);
      if ((iStack_10 < -1) || (1 < iStack_10)) {
        iStack_10 = iStack_10 / 2;
      }
      else {
        iStack_10 = -iStack_10;
      }
      *uStack_e = iStack_10 + *(int *)(iVar3 + 0x14);
      uVar6 = *(uint *)(iVar3 + 0x16);
      puVar1[1] = uVar6;
    }
    else {
      iStack_10 = *(int *)(iVar4 + 0x16) - *(int *)(iVar3 + 0x16);
      if ((iStack_10 < -1) || (1 < iStack_10)) {
        iStack_10 = iStack_10 / 2;
      }
      else {
        iStack_10 = -iStack_10;
      }
      puVar1[1] = iStack_10 + *(int *)(iVar3 + 0x16);
      uVar6 = *(uint *)(iVar3 + 0x14);
      *uStack_e = uVar6;
    }
  }
  *param_1 = *param_1 + 1;
  return uVar6;
}


// ---- FUN_0081_08ea @ 0081:08ea

void FUN_0081_08ea(undefined4 *param_1)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  int iVar3;
  undefined1 *puVar4;
  undefined1 *puVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  
  uVar6 = (undefined2)((ulong)((undefined4 *)param_1)[3] >> 0x10);
  puVar4 = (undefined1 *)(undefined1 *)((undefined4 *)param_1)[3];
  UTARI2_0002(0x11,puVar4,uVar6);
  UTARI2_0002(*(undefined2 *)(puVar4 + 5),puVar4,uVar6);
  uVar7 = (undefined2)((ulong)*param_1 >> 0x10);
  puVar5 = (undefined1 *)(undefined1 *)*param_1;
  UTARI2_0002(*(int *)(puVar5 + 1) + 7,(int)*param_1,(int)((ulong)*param_1 >> 0x10));
  for (iVar3 = 0x1c; iVar3 != 0; iVar3 = iVar3 + -1) {
    puVar2 = puVar5;
    puVar5 = puVar5 + 1;
    puVar1 = puVar4;
    puVar4 = puVar4 + 1;
    *puVar2 = *puVar1;
  }
  return;
}


// ---- FUN_0081_0960 @ 0081:0960

uint FUN_0081_0960(undefined4 param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  int *piVar2;
  int *piVar3;
  undefined4 *puVar4;
  undefined4 uVar5;
  int *piVar6;
  undefined4 *puVar7;
  undefined1 uVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  int iVar12;
  int *piVar13;
  undefined1 *puVar14;
  undefined2 uVar15;
  undefined2 uVar16;
  undefined2 uVar17;
  undefined2 uVar18;
  undefined2 unaff_SS;
  byte bVar19;
  byte bStack_49;
  undefined2 uStack_48;
  undefined1 uStack_46;
  char local_45;
  uint local_44;
  int local_40;
  int local_3e [16];
  int *piStack_1e;
  undefined4 uStack_6;
  
  uVar15 = (undefined2)((ulong)param_1 >> 0x10);
  iVar11 = (int)param_1;
  piVar2 = (int *)*(undefined4 *)(iVar11 + 0xc);
  uVar16 = (undefined2)((ulong)piVar2 >> 0x10);
  piVar13 = (int *)piVar2;
  piVar3 = (int *)*(undefined4 *)(iVar11 + 0x10);
  uVar17 = (undefined2)((ulong)piVar3 >> 0x10);
  piVar6 = (int *)piVar3;
  uVar18 = (undefined2)((ulong)param_2 >> 0x10);
  iVar12 = (int)param_2;
  local_44 = FUN_0081_0562(&local_45,unaff_SS,iVar11,uVar15,iVar12,uVar18);
  if (local_44 < 0x8000) {
    local_3e[0] = *piVar2;
    local_3e[1] = piVar13[1];
    local_3e[2] = piVar13[10];
    local_3e[3] = piVar13[0xb];
    local_40 = 2;
    bVar19 = 0;
                    /* WARNING: Switch is manually overridden */
    switch(local_45) {
    case '\x02':
      switchD_0081:0758::caseD_d5(&local_40);
      break;
    case '\x03':
      iVar9 = FUN_0081_04e1(piVar6 + 10,uVar17,piVar13,uVar16,piVar13 + 10,uVar16);
      if ((((uint)bVar19 << 7 | iVar9 << 8) & 0x100) == 0) {
        uStack_46 = (undefined1)piVar6[0xc];
        bVar19 = *(byte *)(piVar13 + 0xc);
      }
      else {
        uStack_46 = (undefined1)piVar13[0xc];
        bVar19 = *(byte *)(piVar6 + 0xc);
      }
                    /* WARNING: Switch is manually overridden */
      switch(uStack_46) {
      case 0:
        uStack_48 = CONCAT11(bVar19,2);
        break;
      case 1:
        uStack_48 = CONCAT11(bVar19,3);
        break;
      case 2:
        uStack_48 = CONCAT11(bVar19,1);
        break;
      case 3:
        uStack_48 = (uint)bVar19 << 8;
      }
      if (uStack_48._1_1_ != (char)uStack_48) {
        uVar8 = DEWR04_14_JUN_84_0002(uStack_48 & 0xff);
        uStack_48 = CONCAT11(uStack_48._1_1_,uVar8);
      }
      FUN_0081_0486(uStack_48,local_3e + local_40 * 2,unaff_SS,piVar13 + 10,uVar16);
      local_40 = local_40 + 1;
    }
    if (local_45 != '\0') {
      if ((local_3e[(local_40 + -1) * 2] != piVar6[10]) ||
         (local_3e[(local_40 + -1) * 2 + 1] != piVar6[0xb])) {
        local_3e[local_40 * 2] = piVar6[10];
        local_3e[local_40 * 2 + 1] = piVar6[0xb];
        local_40 = local_40 + 1;
      }
      local_3e[local_40 * 2] = *piVar3;
      local_3e[local_40 * 2 + 1] = piVar6[1];
      local_40 = local_40 + 1;
    }
    puVar4 = (undefined4 *)*(undefined4 *)(iVar11 + 8);
    uVar16 = (undefined2)((ulong)puVar4 >> 0x10);
    puVar7 = (undefined4 *)puVar4;
    uVar5 = *puVar4;
    uVar17 = (undefined2)((ulong)uVar5 >> 0x10);
    iVar9 = (int)uVar5;
    iVar10 = CONCAT11((char)((ulong)uVar5 >> 8),0xff);
    if (*(char *)(iVar11 + 0x3b) != '\x03') {
      iVar10 = iVar10 + 1;
    }
    local_44 = DEWRU1_15_FEB_84_0002(iVar10,local_3e,unaff_SS,iVar9,uVar17,iVar12,uVar18);
    if ((int)local_44 < 0) goto LAB_0081_0b93;
    uStack_6 = *(undefined4 *)(iVar12 + 2);
    puVar14 = (undefined1 *)((int)uStack_6 + 0x1c);
    piVar13 = local_3e;
    for (iVar11 = 4; iVar11 != 0; iVar11 = iVar11 + -1) {
      puVar1 = puVar14;
      puVar14 = puVar14 + 1;
      piVar2 = piVar13;
      piVar13 = (int *)((int)piVar13 + 1);
      *puVar1 = (char)*piVar2;
    }
    *(undefined1 *)((int)puVar7 + 0x11) = 0;
    bStack_49 = 1;
    do {
      if (local_40 - 1U < (uint)bStack_49) break;
      _piStack_1e = (int *)CONCAT22(unaff_SS,local_3e + (uint)bStack_49 * 2);
      local_44 = DEWRU1_15_FEB_84_0757
                           (local_3e,unaff_SS,local_3e + (uint)bStack_49 * 2,unaff_SS,puVar7,uVar16,
                            iVar12,uVar18);
LAB_0081_0b93:
      if ((int)local_44 < 0) {
        return local_44;
      }
      puVar14 = (undefined1 *)((int)uStack_6 + 0x18);
      piVar13 = (int *)_piStack_1e;
      for (iVar11 = 4; iVar11 != 0; iVar11 = iVar11 + -1) {
        puVar1 = puVar14;
        puVar14 = puVar14 + 1;
        piVar2 = piVar13;
        piVar13 = (int *)((int)piVar13 + 1);
        *puVar1 = (char)*piVar2;
      }
      bStack_49 = bStack_49 + 1;
    } while (bStack_49 != 0);
    uVar15 = DEOB04_12_JUL_83_0002(0,iVar9,uVar17);
    *(undefined2 *)(iVar9 + 7) = uVar15;
    if (*(int *)((int)puVar7 + 0xe) != 0 || *(int *)(puVar7 + 3) != 0) {
      FUN_0081_08ea(puVar7,uVar16);
    }
    local_44 = 2;
  }
  return local_44;
}


// ---- DEROUT_09_MAY_84_0be2 @ 0081:0be2

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int __stdcall16far DEROUT_09_MAY_84_0be2(undefined4 param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined1 uVar3;
  undefined2 uVar4;
  int iVar5;
  int iVar6;
  undefined1 *puVar7;
  undefined1 *puVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 unaff_SS;
  undefined1 local_1a [4];
  undefined1 local_16 [4];
  int local_12;
  int local_10;
  undefined2 uStack_e;
  int local_c;
  undefined2 uStack_a;
  int local_8;
  undefined2 uStack_6;
  
  uVar9 = (undefined2)((ulong)param_2 >> 0x10);
  iVar6 = (int)param_2;
  uVar10 = (undefined2)((ulong)*(undefined4 *)(iVar6 + 2) >> 0x10);
  local_10 = (int)*(undefined4 *)(iVar6 + 2);
  uVar3 = *(undefined1 *)(local_10 + 3);
  puVar7 = (undefined1 *)(local_10 + 0x1c);
  puVar8 = local_16;
  uStack_e = uVar10;
  for (iVar5 = 4; uVar4 = uStack_e, iVar5 != 0; iVar5 = iVar5 + -1) {
    puVar2 = puVar8;
    puVar8 = puVar8 + 1;
    puVar1 = puVar7;
    puVar7 = puVar7 + 1;
    *puVar2 = *puVar1;
  }
  puVar7 = (undefined1 *)(local_10 + 0x18);
  puVar8 = local_1a;
  for (iVar5 = 4; iVar5 != 0; iVar5 = iVar5 + -1) {
    puVar2 = puVar8;
    puVar8 = puVar8 + 1;
    puVar1 = puVar7;
    puVar7 = puVar7 + 1;
    *puVar2 = *puVar1;
  }
  uVar10 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  if (*(char *)(iVar5 + 0x3b) == '\x03') {
    *(undefined1 *)(local_10 + 3) = 0;
  }
  else {
    *(undefined1 *)(local_10 + 3) = 1;
  }
  uStack_6 = (undefined2)((ulong)*(undefined4 *)(iVar5 + 0xc) >> 0x10);
  local_8 = (int)*(undefined4 *)(iVar5 + 0xc);
  uStack_a = (undefined2)((ulong)*(undefined4 *)(iVar5 + 0x10) >> 0x10);
  local_c = (int)*(undefined4 *)(iVar5 + 0x10);
  local_12 = FUN_0081_0960(iVar5,uVar10,iVar6,uVar9);
  if (-1 < local_12) {
    local_12 = DECNCT_28_FEB_85_2e09
                         (*(undefined2 *)(iVar5 + 0x3b),iVar5 + 0x38,uVar10,iVar5 + 0x18,uVar10,
                          iVar5 + 0x14,uVar10,(int)*(undefined4 *)(local_c + 8),
                          (int)((ulong)*(undefined4 *)(local_c + 8) >> 0x10),
                          (int)*(undefined4 *)(local_c + 4),
                          (int)((ulong)*(undefined4 *)(local_c + 4) >> 0x10),
                          (int)*(undefined4 *)(local_8 + 8),
                          (int)((ulong)*(undefined4 *)(local_8 + 8) >> 0x10),
                          (int)*(undefined4 *)(local_8 + 4),
                          (int)((ulong)*(undefined4 *)(local_8 + 4) >> 0x10),
                          (int)*(undefined4 *)(iVar5 + 8),
                          (int)((ulong)*(undefined4 *)(iVar5 + 8) >> 0x10),iVar6,uVar9);
  }
  puVar7 = (undefined1 *)(local_10 + 0x1c);
  puVar8 = local_16;
  for (iVar5 = 4; iVar5 != 0; iVar5 = iVar5 + -1) {
    puVar2 = puVar7;
    puVar7 = puVar7 + 1;
    puVar1 = puVar8;
    puVar8 = puVar8 + 1;
    *puVar2 = *puVar1;
  }
  puVar7 = (undefined1 *)(local_10 + 0x18);
  puVar8 = local_1a;
  for (iVar5 = 4; iVar5 != 0; iVar5 = iVar5 + -1) {
    puVar2 = puVar7;
    puVar7 = puVar7 + 1;
    puVar1 = puVar8;
    puVar8 = puVar8 + 1;
    *puVar2 = *puVar1;
  }
  *(undefined1 *)(local_10 + 3) = uVar3;
  if (-1 < local_12) {
    local_12 = 2;
  }
  return local_12;
}


// ---- DEROUT_09_MAY_84_0d0f @ 0081:0d0f

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int __stdcall16far DEROUT_09_MAY_84_0d0f(undefined4 param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  undefined2 *puVar2;
  undefined1 *puVar3;
  int iVar4;
  int iVar5;
  undefined1 *puVar6;
  undefined2 *puVar7;
  undefined1 *puVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 unaff_SS;
  undefined1 local_4e [2];
  undefined1 local_4c [28];
  undefined2 local_30;
  undefined2 local_2e;
  int local_14;
  uint local_12;
  uint local_10;
  uint local_e;
  undefined1 *local_c;
  undefined4 local_8;
  
  uVar9 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  local_8 = *(undefined4 *)(iVar5 + 0xc);
  local_c = (undefined1 *)*(undefined4 *)(iVar5 + 0x10);
  local_4e[0] = 0xff;
  local_e = 0x7fff;
  *(undefined1 *)((int)local_8 + 0x18) = 0xff;
  puVar7 = &local_30;
  for (iVar4 = 0x1c; iVar4 != 0; iVar4 = iVar4 + -1) {
    puVar2 = puVar7;
    puVar7 = (undefined2 *)((int)puVar7 + 1);
    *(undefined1 *)puVar2 = 0;
  }
  local_12 = 0;
  do {
    if (3 < local_12) break;
    uVar10 = (undefined2)((ulong)local_8 >> 0x10);
    if ((*(byte *)((int)local_8 + 0x1a) & *(byte *)(iVar5 + local_12 + 0x24)) != 0) {
      FUN_0081_0486(local_12,&local_30,unaff_SS,(int)local_8,uVar10);
      local_14 = FUN_0081_0412(local_4e,unaff_SS,&local_30,unaff_SS,local_4c,unaff_SS,
                               (undefined1 *)local_c,(int)((ulong)local_c >> 0x10),iVar5,uVar9);
      if (local_14 < 0) {
        return local_14;
      }
      local_10 = switchD_0081:0758::caseD_85(&local_30,unaff_SS,local_4c,unaff_SS);
      if (local_10 < local_e) {
        uVar10 = (undefined2)((ulong)local_8 >> 0x10);
        iVar4 = (int)local_8;
        *(undefined1 *)(iVar4 + 0x18) = (undefined1)local_12;
        *(undefined2 *)(iVar4 + 0x14) = local_30;
        *(undefined2 *)(iVar4 + 0x16) = local_2e;
        puVar6 = local_4c;
        puVar8 = (undefined1 *)local_c;
        for (iVar4 = 0x1c; local_e = local_10, iVar4 != 0; iVar4 = iVar4 + -1) {
          puVar3 = puVar8;
          puVar8 = puVar8 + 1;
          puVar1 = puVar6;
          puVar6 = puVar6 + 1;
          *puVar3 = *puVar1;
        }
      }
    }
    local_12 = local_12 + 1;
  } while (local_12 != 0);
  uVar10 = (undefined2)((ulong)local_8 >> 0x10);
  iVar4 = (int)local_8;
  if (*(byte *)(iVar4 + 0x18) < 4) {
    LOCK();
    UNLOCK();
    *(undefined1 *)(iVar4 + 0x1a) = *(undefined1 *)(iVar5 + (uint)*(byte *)(iVar4 + 0x18) + 0x24);
    iVar4 = DEROUT_09_MAY_84_0be2(iVar5,uVar9,(int)param_2,(int)((ulong)param_2 >> 0x10));
  }
  else {
    iVar4 = -0x228;
  }
  return iVar4;
}


// ---- DEROUT_09_MAY_84_0e41 @ 0081:0e41

int __stdcall16far DEROUT_09_MAY_84_0e41(undefined4 *param_1,undefined4 param_2)

{
  undefined2 *puVar1;
  undefined1 *puVar2;
  byte bVar3;
  int iVar4;
  undefined4 *puVar5;
  undefined2 uVar6;
  undefined2 *puVar7;
  undefined1 *puVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 unaff_SS;
  bool bVar11;
  bool bVar12;
  bool bVar13;
  byte local_5d;
  undefined1 local_5c [28];
  undefined2 local_40;
  undefined2 local_3e;
  int local_24;
  int local_22;
  int local_20;
  int local_1e;
  undefined1 local_1c [4];
  undefined4 local_18;
  undefined1 local_14 [4];
  undefined4 local_10;
  undefined4 local_c;
  undefined2 local_8;
  undefined2 uStack_6;
  
  uVar9 = (undefined2)((ulong)param_1 >> 0x10);
  puVar5 = (undefined4 *)param_1;
  uStack_6 = (undefined2)((ulong)puVar5[1] >> 0x10);
  local_8 = (undefined2)puVar5[1];
  local_c = *param_1;
  DETB14_12_JUL_83_0002(&local_1e,unaff_SS,local_8,uStack_6);
  if (local_1e != 0) {
    local_1e = local_1e + -1;
  }
  local_5d = 0xff;
  local_10 = (undefined2 *)0x0;
  iVar4 = DETB06_12_JUL_83_0002(local_1e,&local_10,unaff_SS,local_8,uStack_6);
  uVar6 = (undefined2)param_2;
  uVar10 = (undefined2)((ulong)param_2 >> 0x10);
  if (iVar4 == 2) {
    while( true ) {
      local_20 = local_1e + -1;
      iVar4 = DETB06_12_JUL_83_0002(local_20,local_14,unaff_SS,local_8,uStack_6);
      bVar3 = 0xff;
      if (iVar4 != 2) {
        bVar3 = 0;
      }
      if ((bVar3 & local_5d & 1) == 0) goto LAB_0081_0fe6;
      puVar7 = &local_40;
      for (iVar4 = 0x1c; iVar4 != 0; iVar4 = iVar4 + -1) {
        puVar1 = puVar7;
        puVar7 = (undefined2 *)((int)puVar7 + 1);
        *(undefined1 *)puVar1 = 0;
      }
      puVar8 = local_5c;
      for (iVar4 = 0x1c; iVar4 != 0; iVar4 = iVar4 + -1) {
        puVar2 = puVar8;
        puVar8 = puVar8 + 1;
        *puVar2 = 0;
      }
      local_40 = *local_10;
      local_3e = ((undefined2 *)local_10)[1];
      local_24 = FUN_0081_0412(0,0,&local_40,unaff_SS,local_5c,unaff_SS,local_14._0_2_,
                               local_14._2_2_,puVar5,uVar9);
      bVar13 = SBORROW2(local_24,-1);
      bVar12 = local_24 + 1 < 0;
      bVar11 = local_24 == -1;
      if (-1 < local_24) {
        *(undefined1 **)(puVar5 + 3) = local_5c;
        *(undefined2 *)((int)puVar5 + 0xe) = unaff_SS;
        *(undefined2 **)(puVar5 + 4) = (undefined2 *)local_10;
        *(undefined2 *)((int)puVar5 + 0x12) = (int)((ulong)local_10 >> 0x10);
        local_24 = DEROUT_09_MAY_84_0d0f(puVar5,uVar9,uVar6,uVar10);
        bVar13 = SBORROW2(local_24,-1);
        bVar12 = local_24 + 1 < 0;
        bVar11 = local_24 == -1;
        if (-1 < local_24) {
          local_24 = DEROUC_11_MAY_84_0bf6(local_1e,puVar5,uVar9,uVar6,uVar10);
          bVar13 = SBORROW2(local_24,-1);
          bVar12 = local_24 + 1 < 0;
          bVar11 = local_24 == -1;
          if (-1 < local_24) {
            local_24 = DEROUC_11_MAY_84_0bf6(local_20,puVar5,uVar9,uVar6,uVar10);
            bVar13 = SBORROW2(local_24,-1);
            bVar12 = local_24 + 1 < 0;
            bVar11 = local_24 == -1;
            if (-1 < local_24) {
              local_24 = DEROUC_11_MAY_84_0b28(puVar5,uVar9,uVar6,uVar10);
              bVar13 = SBORROW2(local_24,-1);
              bVar12 = local_24 + 1 < 0;
              bVar11 = local_24 == -1;
            }
          }
        }
      }
      if (bVar11 || bVar13 != bVar12) break;
      DETB14_12_JUL_83_0002(&local_1e,unaff_SS,local_8,uStack_6);
      local_1e = local_1e + -1;
      local_24 = DETB06_12_JUL_83_0002(local_1e,&local_10,unaff_SS,local_8,uStack_6);
      iVar4 = EXECL_002d();
      local_5d = 0xff;
      if (iVar4 == 2) {
        local_5d = 0;
      }
      local_5d = local_5d & *(byte *)((int)puVar5 + 0x3a);
    }
  }
  else {
LAB_0081_0fe6:
    DETB14_12_JUL_83_0002(&local_22,unaff_SS,(int)local_c,(int)((ulong)local_c >> 0x10));
    if (local_22 != 0) {
      local_22 = local_22 + -1;
    }
    local_18 = 0;
    while( true ) {
      iVar4 = DETB06_12_JUL_83_0002
                        (local_22,&local_18,unaff_SS,(int)local_c,(int)((ulong)local_c >> 0x10));
      bVar3 = 0xff;
      if (iVar4 != 2) {
        bVar3 = 0;
      }
      if ((bVar3 & local_5d & 1) == 0) break;
      if (local_10._2_2_ == 0 && (undefined2 *)local_10 == (undefined2 *)0x0) {
        local_20 = local_22 + -1;
        iVar4 = DETB06_12_JUL_83_0002
                          (local_20,local_1c,unaff_SS,(int)local_c,(int)((ulong)local_c >> 0x10));
        if (iVar4 != 2) {
          return 2;
        }
        *(int *)(puVar5 + 3) = (int)local_18;
        *(undefined2 *)((int)puVar5 + 0xe) = (int)((ulong)local_18 >> 0x10);
        *(int *)(puVar5 + 4) = local_1c._0_2_;
        *(undefined2 *)((int)puVar5 + 0x12) = local_1c._2_2_;
        local_24 = DEROUT_09_MAY_84_0be2(puVar5,uVar9,uVar6,uVar10);
        if (local_24 < 0) {
          return local_24;
        }
        local_24 = DEROUC_11_MAY_84_0d01(local_22,puVar5,uVar9,uVar6,uVar10);
        if (local_24 < 0) {
          return local_24;
        }
        local_24 = DEROUC_11_MAY_84_0d01(local_20,puVar5,uVar9,uVar6,uVar10);
      }
      else {
        *(int *)(puVar5 + 3) = (int)local_18;
        *(undefined2 *)((int)puVar5 + 0xe) = (int)((ulong)local_18 >> 0x10);
        *(undefined2 **)(puVar5 + 4) = (undefined2 *)local_10;
        *(int *)((int)puVar5 + 0x12) = local_10._2_2_;
        local_24 = DEROUT_09_MAY_84_0d0f(puVar5,uVar9,uVar6,uVar10);
        if (local_24 < 0) {
          return local_24;
        }
        local_24 = DEROUC_11_MAY_84_0d01(local_22,puVar5,uVar9,uVar6,uVar10);
        if (local_24 < 0) {
          return local_24;
        }
        local_24 = DEROUC_11_MAY_84_0bf6(local_1e,puVar5,uVar9,uVar6,uVar10);
      }
      if (local_24 < 0) {
        return local_24;
      }
      local_24 = DEROUC_11_MAY_84_0b28(puVar5,uVar9,uVar6,uVar10);
      if (local_24 < 0) {
        return local_24;
      }
      DETB14_12_JUL_83_0002(&local_22,unaff_SS,(int)local_c,(int)((ulong)local_c >> 0x10));
      local_22 = local_22 + -1;
      DETB14_12_JUL_83_0002(&local_1e,unaff_SS,local_8,uStack_6);
      local_1e = local_1e + -1;
      local_24 = DETB06_12_JUL_83_0002(local_1e,&local_10,unaff_SS,local_8,uStack_6);
      iVar4 = EXECL_002d();
      local_5d = 0xff;
      if (iVar4 == 2) {
        local_5d = 0;
      }
      local_5d = local_5d & *(byte *)((int)puVar5 + 0x3a);
    }
    if ((local_5d & 1) == 0) {
      local_24 = 1;
    }
    else {
      local_24 = 2;
    }
  }
  return local_24;
}


