// ---- FUN_005d_0002 @ 005d:0002

uint FUN_005d_0002(undefined4 param_1,undefined2 param_2,undefined4 param_3)

{
  undefined2 uVar1;
  uint uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 *puVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  int local_a;
  undefined2 *local_6;
  
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  uVar4 = (undefined2)param_1;
  uVar2 = DETB02_12_JUL_83_0002(0x1999,0x10,0x10,2,10,uVar4,uVar6);
  if (-1 < (int)uVar2) {
    iVar3 = 0;
    local_a = 0;
    while (DEFI07_31_OCT_83_0002
                     (CONCAT11((char)((uint)iVar3 >> 8),0xff),param_2,local_a,0,(int)param_3,
                      (int)((ulong)param_3 >> 0x10)), local_a != 0) {
      uVar2 = DETB12_12_JUL_83_0002(&local_6,unaff_SS,uVar4,uVar6);
      if (0x7fff < uVar2) {
        DETB03_12_JUL_83_0002(uVar4,uVar6);
        return uVar2;
      }
      iVar3 = *(int *)(local_a + 0x12) * *(int *)(local_a + 0x14);
      uVar7 = (undefined2)((ulong)local_6 >> 0x10);
      puVar5 = (undefined2 *)local_6;
      *(int *)((int)puVar5 + 3) = iVar3;
      uVar1 = *(undefined2 *)(local_a + iVar3 * 2 + 0x16);
      *local_6 = uVar1;
      if ((char)param_2 == '\x03') {
        *(char *)(puVar5 + 1) = (char)uVar1;
      }
      else {
        *(undefined1 *)(puVar5 + 1) = *(undefined1 *)(local_a + 4);
      }
      *(undefined1 *)((int)puVar5 + 5) = 2;
      iVar3 = local_a + 0x16;
      puVar5[3] = iVar3;
      puVar5[4] = 0;
    }
    uVar2 = 2;
  }
  return uVar2;
}


// ---- FUN_005d_00f8 @ 005d:00f8

uint FUN_005d_00f8(undefined4 param_1,undefined4 param_2)

{
  char *pcVar1;
  uint uVar2;
  int iVar3;
  undefined1 uVar4;
  undefined2 uVar5;
  int *piVar6;
  char *pcVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 unaff_SS;
  bool bVar10;
  int local_e;
  int local_c;
  int local_a;
  int *local_6;
  
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  uVar5 = (undefined2)param_1;
  uVar2 = DETB02_12_JUL_83_0002(0x1999,0x10,0x10,2,10,uVar5,uVar8);
  if (-1 < (int)uVar2) {
    local_e = 0;
    iVar3 = 0;
    local_a = 0;
    while (uVar4 = (undefined1)((uint)iVar3 >> 8),
          DEFI07_31_OCT_83_0002
                    (CONCAT11(uVar4,0xff),CONCAT11(uVar4,8),local_a,0,(int)param_2,
                     (int)((ulong)param_2 >> 0x10)), local_a != 0) {
      uVar2 = DETB12_12_JUL_83_0002(&local_6,unaff_SS,uVar5,uVar8);
      bVar10 = uVar2 == 0xffff;
      if (0x7fff < uVar2) {
        DETB03_12_JUL_83_0002(uVar5,uVar8);
        return uVar2;
      }
      pcVar7 = (char *)(local_a + 0x1e);
      iVar3 = 0x10;
      do {
        local_c = iVar3;
        iVar3 = local_c;
        if (local_c == 0) goto LAB_005d_01a4;
        do {
          if (iVar3 == 0) break;
          iVar3 = iVar3 + -1;
          pcVar1 = pcVar7;
          pcVar7 = pcVar7 + 1;
          bVar10 = *pcVar1 == ' ';
        } while (!bVar10);
      } while (!bVar10);
      local_c = local_c - iVar3;
LAB_005d_01a4:
      local_c = local_c + -1;
      if (local_c == -1) {
        local_c = 0x10;
      }
      uVar9 = (undefined2)((ulong)local_6 >> 0x10);
      piVar6 = (int *)local_6;
      *(int *)((int)piVar6 + 3) = local_c;
      *local_6 = local_e;
      *(undefined1 *)(piVar6 + 1) = *(undefined1 *)(local_a + 0x1d);
      *(undefined1 *)((int)piVar6 + 5) = 1;
      iVar3 = local_a + 0x1e;
      piVar6[3] = iVar3;
      piVar6[4] = 0;
      local_e = local_e + 1;
    }
    uVar2 = 2;
  }
  return uVar2;
}


// ---- FUN_005d_01f8 @ 005d:01f8

uint FUN_005d_01f8(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  int iVar1;
  char *pcVar2;
  uint uVar3;
  uint uVar4;
  int iVar5;
  undefined2 uVar6;
  int iVar7;
  uint *puVar8;
  char *pcVar9;
  undefined2 uVar10;
  int iVar11;
  undefined2 uVar12;
  undefined2 unaff_SS;
  bool bVar13;
  int local_1a;
  uint local_18;
  int local_e;
  int iStack_c;
  uint *local_6;
  
  uVar10 = (undefined2)((ulong)param_1 >> 0x10);
  uVar6 = (undefined2)param_1;
  uVar3 = DETB02_12_JUL_83_0002(0x1999,0x10,0x10,2,10,uVar6,uVar10);
  if (uVar3 < 0x8000) {
    iVar11 = (int)((ulong)param_2 >> 0x10);
    iVar7 = (int)param_2;
    DEFI07_31_OCT_83_0002(0xff,1,0,0,iVar7,iVar11);
    bVar13 = iVar11 == 0 && iVar7 == 0;
    if (iVar11 != 0 || iVar7 != 0) {
      DECT01_14_JUL_83_0002(*(undefined2 *)(iVar7 + 0xe),(int)param_3,(int)((ulong)param_3 >> 0x10))
      ;
      _local_e = CONCAT22(iVar11,iVar7);
      bVar13 = iVar11 == 0 && iVar7 == 0;
      if (iVar11 != 0 || iVar7 != 0) {
        bVar13 = *(int *)(iVar7 + 4) == 0;
      }
    }
    if (!bVar13) {
      uVar3 = (uint)((ulong)_local_e >> 0x10);
      iVar11 = (int)_local_e;
      iVar7 = iVar11;
      UTARI2_0002(0xc,iVar11,uVar3);
      for (local_18 = 0; local_18 < *(uint *)(iVar11 + 4); local_18 = local_18 + 1) {
        uVar4 = DETB12_12_JUL_83_0002(&local_6,unaff_SS,uVar6,uVar10);
        bVar13 = uVar4 == 0xffff;
        if (0x7fff < uVar4) {
          DETB03_12_JUL_83_0002(uVar6,uVar10);
          return uVar4;
        }
        iVar1 = iVar7 + local_18 * 0x13;
        pcVar9 = (char *)(iVar1 + 6);
        iVar5 = 8;
        do {
          local_1a = iVar5;
          iVar5 = local_1a;
          if (local_1a == 0) goto LAB_005d_02fa;
          do {
            if (iVar5 == 0) break;
            iVar5 = iVar5 + -1;
            pcVar2 = pcVar9;
            pcVar9 = pcVar9 + 1;
            bVar13 = *pcVar2 == ' ';
          } while (!bVar13);
        } while (!bVar13);
        local_1a = local_1a - iVar5;
LAB_005d_02fa:
        local_1a = local_1a + -1;
        if (local_1a == -1) {
          local_1a = 8;
        }
        uVar12 = (undefined2)((ulong)local_6 >> 0x10);
        puVar8 = (uint *)local_6;
        *(int *)((int)puVar8 + 3) = local_1a;
        *local_6 = local_18;
        *(char *)(puVar8 + 1) = (char)local_18;
        *(undefined1 *)((int)puVar8 + 5) = 1;
        puVar8[3] = iVar1 + 6;
        puVar8[4] = uVar3;
      }
    }
    uVar3 = 2;
  }
  return uVar3;
}


// ---- FUN_005d_0345 @ 005d:0345

undefined2
FUN_005d_0345(undefined2 *param_1,uint param_2,undefined4 param_3,uint param_4,undefined4 param_5,
             undefined4 param_6)

{
  uint *puVar1;
  int *piVar2;
  undefined1 *puVar3;
  undefined2 *puVar4;
  undefined4 uVar5;
  undefined1 *puVar6;
  uint uVar7;
  int iVar8;
  undefined2 *puVar9;
  int iVar10;
  undefined2 *puVar11;
  undefined1 *puVar12;
  undefined2 *puVar13;
  undefined2 uVar14;
  undefined2 uVar15;
  undefined2 uVar16;
  undefined2 uVar17;
  undefined2 unaff_SS;
  undefined4 local_2e;
  undefined4 local_2a;
  uint local_26;
  int local_24;
  int local_22;
  int local_20;
  undefined2 local_1e;
  undefined2 *local_1c;
  int local_18;
  int local_16;
  uint local_14;
  uint local_12;
  uint local_10;
  undefined4 local_e;
  undefined4 local_a;
  int local_6;
  undefined2 local_4;
  
  uVar14 = (undefined2)((ulong)param_1 >> 0x10);
  puVar9 = (undefined2 *)param_1;
  *param_1 = 0;
  puVar9[1] = 0;
  local_18 = param_4 + param_2;
  if (local_18 != 0) {
    uVar15 = (undefined2)((ulong)param_6 >> 0x10);
    uVar5 = *(undefined4 *)((int)param_6 + 2);
    local_4 = (undefined2)((ulong)uVar5 >> 0x10);
    local_6 = (int)uVar5;
    local_a = *(undefined4 *)(local_6 + 0x7a);
    local_10 = 5;
    local_14 = 0;
    while( true ) {
      iVar10 = (int)param_3;
      uVar16 = (undefined2)((ulong)param_3 >> 0x10);
      if (param_2 <= local_14) break;
      if ((*(int *)(iVar10 + local_14 * 10) != -1) &&
         (uVar7 = *(uint *)(iVar10 + local_14 * 10 + 3), local_10 < uVar7)) {
        local_10 = uVar7;
      }
      local_14 = local_14 + 1;
    }
    local_16 = local_10 + 5 + *(int *)((int)local_a + 4);
    local_20 = local_16 * local_18 + 0xe;
    local_1e = 0;
    uVar7 = SYSL_0087(0,local_20,0,&local_1c,unaff_SS);
    if (0x7fff < uVar7) {
      return 0xfe87;
    }
    uVar17 = (undefined2)((ulong)local_1c >> 0x10);
    puVar13 = (undefined2 *)local_1c;
    puVar11 = puVar13;
    for (iVar8 = local_20; iVar8 != 0; iVar8 = iVar8 + -1) {
      puVar4 = puVar11;
      puVar11 = (undefined2 *)((int)puVar11 + 1);
      *(undefined1 *)puVar4 = 0;
    }
    *param_1 = puVar13;
    puVar9[1] = uVar17;
    UTARI2_0002(0xe,puVar13,uVar17);
    uVar17 = (undefined2)((ulong)local_1c >> 0x10);
    puVar11 = (undefined2 *)local_1c;
    *local_1c = puVar9;
    puVar11[1] = uVar14;
    puVar11[2] = local_16 + -2;
    puVar11[3] = local_16;
    puVar11[4] = 0;
    puVar11[5] = local_18;
    puVar11[6] = 0;
    local_2a = (undefined2 *)CONCAT22(uVar14,puVar9);
    for (local_14 = 0; local_14 < param_4; local_14 = local_14 + 1) {
      uVar14 = (undefined2)((ulong)param_5 >> 0x10);
      puVar1 = (uint *)((int)param_5 + local_14 * 10);
      local_e = (uint *)CONCAT22(uVar14,puVar1);
      local_22 = 0;
      local_26 = *puVar1;
      puVar9 = (undefined2 *)local_2a;
      uVar14 = (undefined2)((ulong)local_2a >> 0x10);
      if (local_26 != 0xffff) {
        local_2e = 0;
        local_12 = 0;
        while( true ) {
          if ((param_2 <= local_12) || (local_2e._2_2_ != 0 || (int)local_2e != 0)) break;
          if (*(uint *)(iVar10 + local_12 * 10) == local_26) {
            local_2e = CONCAT22(uVar16,iVar10 + local_12 * 10);
          }
          local_12 = local_12 + 1;
        }
        if (local_2e._2_2_ != 0 || (int)local_2e != 0) {
          iVar8 = *(int *)((int)local_2e + 3);
          if (iVar8 == 0) {
            local_26 = (uint)*(byte *)((int)local_2e + 2);
          }
          else {
            *(undefined1 *)local_2a = 0x3a;
            local_22 = 1;
            local_24 = iVar8;
            if (*(char *)((int)local_2e + 5) == '\x01') {
              puVar6 = (undefined1 *)*(undefined4 *)((int)local_2e + 6);
              puVar12 = (undefined1 *)puVar6;
              puVar11 = puVar9;
              for (; puVar11 = (undefined2 *)((int)puVar11 + 1), iVar8 != 0; iVar8 = iVar8 + -1) {
                puVar3 = puVar12;
                puVar12 = puVar12 + 1;
                *(undefined1 *)puVar11 = *puVar3;
              }
            }
            else {
              DEEX01_12_JUL_83_0002
                        (iVar8,(int)puVar9 + 1,uVar14,(int)*(undefined4 *)((int)local_2e + 6),
                         (int)((ulong)*(undefined4 *)((int)local_2e + 6) >> 0x10));
            }
            local_22 = local_22 + local_24;
          }
        }
        if (local_22 == 0) {
          *(undefined1 *)local_2a = 0x21;
          local_22 = 1;
          local_24 = 0;
          UTNTX2_0246((int)puVar9 + 1,uVar14,&local_24,unaff_SS,local_26);
          local_22 = local_22 + local_24;
        }
        *(undefined1 *)((int)puVar9 + local_22) = 0xd3;
        local_22 = local_22 + 1;
      }
      *(undefined1 *)((int)puVar9 + local_22) = 0x2f;
      local_22 = local_22 + 1;
      iVar8 = DEEX24_23_SEP_83_0002
                        (&local_24,unaff_SS,(int)puVar9 + local_22,uVar14,((uint *)local_e)[1],
                         (int)param_6,uVar15);
      if (1 < iVar8) {
        if (*local_e == 0xffff) {
          *(undefined1 *)((int)puVar9 + local_22 + local_24) = 0x85;
        }
        else {
          *(undefined1 *)((int)puVar9 + local_22 + local_24) = 0xd3;
        }
      }
      local_2a = (undefined2 *)CONCAT22(uVar14,(undefined2 *)((int)puVar9 + local_16));
      ((undefined2 *)local_1c)[4] = ((undefined2 *)local_1c)[4] + 1;
    }
    for (local_14 = 0; local_14 < param_2; local_14 = local_14 + 1) {
      piVar2 = (int *)(iVar10 + local_14 * 10);
      local_e = (uint *)CONCAT22(uVar16,piVar2);
      local_24 = *(int *)((int)piVar2 + 3);
      if (*piVar2 != -1 && local_24 != 0) {
        *(undefined1 *)local_2a = 0x3a;
        local_22 = 1;
        puVar9 = (undefined2 *)local_2a;
        uVar14 = (undefined2)((ulong)local_2a >> 0x10);
        if (*(char *)((int)piVar2 + 5) == '\x01') {
          puVar6 = *(undefined1 **)(piVar2 + 3);
          puVar12 = (undefined1 *)puVar6;
          puVar11 = puVar9;
          for (iVar8 = local_24; puVar11 = (undefined2 *)((int)puVar11 + 1), iVar8 != 0;
              iVar8 = iVar8 + -1) {
            puVar3 = puVar12;
            puVar12 = puVar12 + 1;
            *(undefined1 *)puVar11 = *puVar3;
          }
        }
        else {
          DEEX01_12_JUL_83_0002
                    (local_24,(int)puVar9 + 1,uVar14,(int)*(undefined4 *)(piVar2 + 3),
                     (int)((ulong)*(undefined4 *)(piVar2 + 3) >> 0x10));
        }
        *(undefined1 *)((int)puVar9 + local_22 + local_24) = 0xd3;
        local_2a = (undefined2 *)CONCAT22(uVar14,(undefined2 *)((int)puVar9 + local_16));
        ((undefined2 *)local_1c)[4] = ((undefined2 *)local_1c)[4] + 1;
      }
    }
  }
  return 2;
}


// ---- FUN_005d_06aa @ 005d:06aa

undefined2
FUN_005d_06aa(undefined2 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  int iVar1;
  
  iVar1 = (int)((ulong)param_4 >> 0x10);
  if (iVar1 != 0 || (int)param_4 != 0) {
    SYSL_0090((int)param_4,iVar1);
  }
  iVar1 = (int)((ulong)param_3 >> 0x10);
  if (iVar1 != 0 || (int)param_3 != 0) {
    SYSL_0090((int)param_3,iVar1);
  }
  iVar1 = (int)((ulong)param_2 >> 0x10);
  if (iVar1 != 0 || (int)param_2 != 0) {
    SYSL_0090((int)param_2,iVar1);
  }
  return param_1;
}


// ---- FUN_005d_06f0 @ 005d:06f0

void FUN_005d_06f0(undefined2 *param_1,undefined4 param_2,undefined4 param_3)

{
  uint uVar1;
  undefined2 uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  undefined4 local_22;
  undefined2 local_1e;
  undefined2 uStack_1c;
  undefined4 local_1a;
  undefined4 local_16 [3];
  undefined2 local_a;
  
  local_1a = 0;
  local_1e = 0;
  uStack_1c = 0;
  local_22 = 0;
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  iVar3 = (int)param_2;
  uVar1 = FUN_005d_0002(local_16,unaff_SS,2,iVar3,uVar5);
  uVar4 = local_a;
  uVar6 = (undefined2)((ulong)local_16[0] >> 0x10);
  uVar2 = (undefined2)local_16[0];
  local_1a = local_16[0];
  if (uVar1 < 0x8000) {
    uVar7 = (undefined2)((ulong)param_3 >> 0x10);
    if (*(char *)(iVar3 + 5) == '\x01') {
      uVar1 = FUN_005d_00f8(local_16,unaff_SS,iVar3,uVar5);
    }
    else if ((*(char *)(iVar3 + 5) == '\x02') || (*(char *)(iVar3 + 5) == '\x05')) {
      uVar1 = FUN_005d_01f8(local_16,unaff_SS,iVar3,uVar5,(int)param_3,uVar7);
    }
    else {
      uVar1 = FUN_005d_0002(local_16,unaff_SS,3,iVar3,uVar5);
    }
    uStack_1c = (undefined2)((ulong)local_16[0] >> 0x10);
    local_1e = (undefined2)local_16[0];
    uVar2 = (undefined2)local_1a;
    uVar6 = (undefined2)((ulong)local_1a >> 0x10);
    if (0x7fff < uVar1) {
      uVar5 = (undefined2)((ulong)local_22 >> 0x10);
      uVar4 = (undefined2)local_22;
      goto LAB_005d_0815;
    }
    uVar1 = FUN_005d_0345(&local_22,unaff_SS,local_a,local_1e,uStack_1c,uVar4,uVar2,uVar6,
                          (int)param_3,uVar7);
    uVar2 = (undefined2)local_1a;
    uVar6 = (undefined2)((ulong)local_1a >> 0x10);
    if (uVar1 < 0x8000) {
      *param_1 = (int)local_22;
      ((undefined2 *)param_1)[1] = (int)((ulong)local_22 >> 0x10);
      local_22 = 0;
      uVar5 = 0;
      uVar4 = 0;
      uVar1 = 2;
      goto LAB_005d_0815;
    }
  }
  uVar5 = (undefined2)((ulong)local_22 >> 0x10);
  uVar4 = (undefined2)local_22;
LAB_005d_0815:
  FUN_005d_06aa(uVar1,uVar4,uVar5,local_1e,uStack_1c,uVar2,uVar6);
  return;
}


// ---- DEMENP_23_FEB_84_081e @ 005d:081e

void __stdcall16far DEMENP_23_FEB_84_081e(undefined4 param_1,undefined4 param_2)

{
  bool bVar1;
  int iVar2;
  uint uVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  int iVar7;
  undefined2 unaff_SS;
  bool bVar8;
  uint local_e;
  undefined4 local_c;
  int *local_8;
  
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  iVar4 = (int)param_2;
  local_8 = (int *)*(undefined4 *)(iVar4 + 0xe9);
  uVar6 = (undefined2)((ulong)local_8 >> 0x10);
  bVar1 = ((int *)local_8)[1] == 0;
  bVar8 = bVar1 && *local_8 == 0;
  if (!bVar1 || *local_8 != 0) {
    bVar8 = (char)((int *)local_8)[0xc] == -1;
  }
  if (!bVar8) {
    local_c = 0;
    local_e = 2;
    iVar7 = (int)((ulong)param_1 >> 0x10);
    iVar2 = (int)param_1;
    if ((iVar7 != 0 || iVar2 != 0) && (*(byte *)(iVar2 + 5) < 9)) {
                    /* WARNING: Switch is manually overridden */
      switch(*(byte *)(iVar2 + 5)) {
      case 1:
        local_e = FUN_005d_06f0(&local_c,unaff_SS,iVar2,iVar7,iVar4,uVar5);
      }
    }
    if (local_e < 0x8000) {
      uVar3 = MBASRV_17_APR_84_092c
                        ((int)local_c,(int)((ulong)local_c >> 0x10),5,3,(int)*(undefined4 *)local_8,
                         (int)((ulong)*(undefined4 *)local_8 >> 0x10));
      if (uVar3 < 0x8000) {
        return;
      }
      local_e = 0xfe06;
    }
    DEHK07_31_OCT_83_0002(local_e,iVar4,uVar5);
  }
  return;
}


