// ---- UTTIME_0002 @ 01ee:0002

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far UTTIME_0002(undefined1 *param_1)

{
  char *pcVar1;
  undefined1 *puVar2;
  char *pcVar3;
  undefined1 uVar4;
  char cVar5;
  char cVar6;
  undefined2 uVar7;
  int iVar8;
  int iVar9;
  char *pcVar10;
  undefined1 *puVar11;
  undefined1 *puVar12;
  char *pcVar13;
  undefined2 uVar14;
  undefined2 unaff_SS;
  bool bVar15;
  undefined1 local_1a [3];
  char local_17 [4];
  undefined1 local_13 [2];
  undefined1 local_11 [3];
  undefined1 local_e [3];
  undefined1 local_b [2];
  byte local_9;
  byte local_7;
  uint local_6;
  
  uVar7 = _caseD_96;
  uVar14 = (undefined2)((ulong)param_1 >> 0x10);
  puVar11 = (undefined1 *)param_1;
  puVar12 = puVar11;
  for (iVar8 = 6; iVar8 != 0; iVar8 = iVar8 + -1) {
    puVar2 = puVar12;
    puVar12 = puVar12 + 1;
    *puVar2 = 0;
  }
  MTOSL_001b(&local_6,unaff_SS,local_1a,unaff_SS,0);
  if ((local_6 & 0xc0) == 0) {
    local_7 = 3;
    local_9 = 0;
    bVar15 = true;
LAB_01ee_0041:
    if ((local_9 & 1) == 0) {
      pcVar10 = local_17;
      pcVar13 = (char *)(local_7 + 0x11);
      iVar8 = 3;
      do {
        iVar9 = iVar8;
        iVar8 = iVar9;
        if (iVar9 == 0) goto LAB_01ee_0066;
        do {
          if (iVar8 == 0) break;
          iVar8 = iVar8 + -1;
          pcVar3 = pcVar13;
          pcVar13 = pcVar13 + 1;
          pcVar1 = pcVar10;
          pcVar10 = pcVar10 + 1;
          bVar15 = *pcVar1 == *pcVar3;
        } while (bVar15);
      } while (bVar15);
      iVar9 = iVar9 - iVar8;
LAB_01ee_0066:
      if (iVar9 != 0) goto LAB_01ee_0080;
      bVar15 = true;
      puVar11[1] = (char)((ulong)(uint)local_7 / 3);
      goto LAB_01ee_008c;
    }
    uVar4 = FUN_01ee_061d(local_1a,unaff_SS);
    *param_1 = uVar4;
    FUN_01ee_061d(local_13,unaff_SS);
    cVar5 = '\0';
    cVar6 = FUN_01ee_061d(local_11,unaff_SS);
    *(uint *)(puVar11 + 2) = (uint)(byte)(cVar6 + cVar5);
    uVar4 = FUN_01ee_061d(local_e,unaff_SS);
    puVar11[4] = uVar4;
    uVar4 = FUN_01ee_061d(local_b,unaff_SS);
    puVar11[5] = uVar4;
    uVar7 = 2;
  }
  else {
    uVar7 = 0xff00;
  }
  return uVar7;
LAB_01ee_0080:
  local_7 = local_7 + 3;
  bVar15 = local_7 == 0x24;
  if (0x24 < local_7) {
LAB_01ee_008c:
    local_9 = 0xff;
  }
  goto LAB_01ee_0041;
}


// ---- UTTIME_00e9 @ 01ee:00e9

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __stdcall16far UTTIME_00e9(undefined1 *param_1,undefined2 *param_2)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined2 uVar3;
  int iVar4;
  undefined2 *puVar5;
  undefined1 *puVar6;
  undefined1 *puVar7;
  undefined1 *puVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  byte local_5;
  
  uVar3 = _caseD_96;
  uVar9 = (undefined2)((ulong)param_1 >> 0x10);
  puVar7 = (undefined1 *)param_1;
  puVar8 = puVar7;
  for (iVar4 = 0xf; iVar4 != 0; iVar4 = iVar4 + -1) {
    puVar1 = puVar8;
    puVar8 = puVar8 + 1;
    *puVar1 = 0x20;
  }
  puVar7[0xc] = 0x3a;
  FUN_01ee_05e5(puVar7,uVar9,*param_2);
  uVar10 = (undefined2)((ulong)param_2 >> 0x10);
  puVar5 = (undefined2 *)param_2;
  local_5 = *(char *)((int)puVar5 + 1) * '\x03';
  if (0x24 < local_5) {
    local_5 = 0;
  }
  puVar6 = (undefined1 *)(local_5 + 0x11);
  puVar8 = puVar7 + 3;
  for (iVar4 = 3; iVar4 != 0; iVar4 = iVar4 + -1) {
    puVar2 = puVar8;
    puVar8 = puVar8 + 1;
    puVar1 = puVar6;
    puVar6 = puVar6 + 1;
    *puVar2 = *puVar1;
  }
  FUN_01ee_05e5(puVar7 + 7,uVar9,(uint)puVar5[1] % 100);
  FUN_01ee_05e5(puVar7 + 10,uVar9,puVar5[2]);
  FUN_01ee_05e5(puVar7 + 0xd,uVar9,*(undefined2 *)((int)puVar5 + 5));
  return;
}


// ---- UTTIME_0184 @ 01ee:0184

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far UTTIME_0184(char *param_1)

{
  char *pcVar1;
  char *pcVar2;
  byte bVar3;
  int iVar4;
  undefined2 uVar5;
  int iVar6;
  char *pcVar7;
  char *pcVar8;
  undefined2 unaff_SS;
  bool bVar9;
  char local_177 [4];
  undefined1 local_173;
  byte local_172;
  undefined1 local_170 [2];
  undefined1 local_16e [3];
  undefined1 local_16b [3];
  undefined1 local_168 [2];
  byte local_166;
  byte local_165;
  undefined1 local_164 [5];
  byte local_15f;
  
  uVar5 = _caseD_96;
  iVar4 = SYSL_013b(0x160,local_164,unaff_SS);
  if (iVar4 == 2) {
    if ((local_15f & 1) != 0) {
      pcVar7 = (char *)param_1;
      pcVar8 = local_177;
      for (iVar4 = 0x11; iVar4 != 0; iVar4 = iVar4 + -1) {
        pcVar2 = pcVar8;
        pcVar8 = pcVar8 + 1;
        pcVar1 = pcVar7;
        pcVar7 = pcVar7 + 1;
        *pcVar2 = *pcVar1;
      }
      for (local_165 = 0; bVar9 = local_165 == 0xc, local_165 < 0xd; local_165 = local_165 + 1) {
        pcVar8 = local_177 + 3;
        pcVar7 = (char *)((uint)local_165 * 3 + 0x11);
        iVar4 = 3;
        do {
          iVar6 = iVar4;
          iVar4 = iVar6;
          if (iVar6 == 0) goto LAB_01ee_01f5;
          do {
            if (iVar4 == 0) break;
            iVar4 = iVar4 + -1;
            pcVar2 = pcVar7;
            pcVar7 = pcVar7 + 1;
            pcVar1 = pcVar8;
            pcVar8 = pcVar8 + 1;
            bVar9 = *pcVar1 == *pcVar2;
          } while (bVar9);
        } while (bVar9);
        iVar6 = iVar6 - iVar4;
LAB_01ee_01f5:
        if (iVar6 == 0) break;
      }
      local_166 = 0;
      do {
        if (0x10 < local_166) break;
        local_177[local_166] = local_177[local_166] + -0x30;
        local_166 = local_166 + 1;
      } while (local_166 != 0);
      pcVar8 = local_177 + 3;
      for (iVar4 = 3; iVar4 != 0; iVar4 = iVar4 + -1) {
        pcVar1 = pcVar8;
        pcVar8 = pcVar8 + 1;
        *pcVar1 = '\0';
      }
      local_172 = local_165;
      if (9 < local_165) {
        local_173 = 1;
        local_172 = local_165 - 10;
      }
      out(0x51,0xff);
      out(0x42,0xff);
      bVar3 = FUN_01ee_0706(local_170,unaff_SS);
      out(0x4a,~bVar3);
      bVar3 = FUN_01ee_0706(local_16e,unaff_SS);
      out(0x49,~bVar3);
      bVar3 = FUN_01ee_0706(&local_173,unaff_SS);
      out(0x47,~bVar3);
      bVar3 = FUN_01ee_0706(local_177,unaff_SS);
      out(0x46,~bVar3);
      bVar3 = FUN_01ee_0706(local_16b,unaff_SS);
      out(0x44,~bVar3);
      bVar3 = FUN_01ee_0706(local_168,unaff_SS);
      out(0x43,~bVar3);
      out(0x42,0xff);
    }
    uVar5 = 2;
  }
  else {
    uVar5 = 0xfff7;
  }
  return uVar5;
}


// ---- FUN_01ee_0438 @ 01ee:0438

undefined2 FUN_01ee_0438(undefined1 *local_res2,char *param_2,undefined2 param_3,char *param_4)

{
  undefined1 *puVar1;
  char *pcVar2;
  undefined1 *puVar3;
  char *pcVar4;
  undefined2 uVar5;
  char cVar6;
  int iVar7;
  uint uVar8;
  int iVar9;
  char *pcVar10;
  char *pcVar11;
  undefined1 *puVar12;
  undefined1 *puVar13;
  undefined1 *puVar14;
  char *pcVar15;
  undefined2 uVar16;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  bool bVar17;
  byte local_f;
  byte local_e;
  byte local_d;
  byte local_c;
  char local_b [5];
  char *local_6;
  undefined2 uStack_4;
  
  local_b[0] = '\0';
  *param_2 = '\0';
  if ((byte)param_3 < 0x29) {
    puVar12 = (undefined1 *)0x0;
    uVar5 = (undefined2)((ulong)local_res2 >> 0x10);
    puVar14 = (undefined1 *)local_res2;
    puVar13 = puVar14;
    for (iVar7 = 0x11; iVar7 != 0; iVar7 = iVar7 + -1) {
      puVar3 = puVar13;
      puVar13 = puVar13 + 1;
      puVar1 = puVar12;
      puVar12 = puVar12 + 1;
      *puVar3 = *puVar1;
    }
    local_e = 1;
    do {
      if (5 < local_e) break;
      uVar16 = (undefined2)((ulong)param_4 >> 0x10);
      pcVar10 = (char *)param_4;
      pcVar11 = pcVar10;
      FUN_01ee_0655(&local_c,unaff_SS,local_b,unaff_SS,param_3,pcVar10,uVar16,1);
      _local_6 = (char *)CONCAT22(uVar16,pcVar11);
      if ((local_e != 2) || (local_c != 3)) {
        if ((((local_c == 1) || (local_c == 2)) &&
            ((0x2f < (byte)pcVar10[(byte)(local_b[0] - 1)] &&
             ((byte)pcVar10[(byte)(local_b[0] - 1)] < 0x3a)))) &&
           ((local_c != 2 ||
            ((0x2f < (byte)pcVar10[(byte)(local_b[0] - 2)] &&
             ((byte)pcVar10[(byte)(local_b[0] - 2)] < 0x3a)))))) {
          local_d = FUN_01ee_061d(pcVar11,uVar16);
          goto LAB_01ee_052f;
        }
        goto LAB_01ee_05cc;
      }
      local_d = 0xd;
      local_f = 1;
      do {
        bVar17 = local_f == 0xc;
        if (0xc < local_f) break;
        pcVar10 = (char *)((uint)local_f * 3 + 0x11);
        iVar7 = 3;
        pcVar15 = pcVar11;
        do {
          iVar9 = iVar7;
          iVar7 = iVar9;
          if (iVar9 == 0) goto switchD_01ee_0536_caseD_f1;
          do {
            if (iVar7 == 0) break;
            iVar7 = iVar7 + -1;
            pcVar4 = pcVar15;
            pcVar15 = pcVar15 + 1;
            pcVar2 = pcVar10;
            pcVar10 = pcVar10 + 1;
            bVar17 = *pcVar2 == *pcVar4;
          } while (bVar17);
        } while (bVar17);
        iVar9 = iVar9 - iVar7;
switchD_01ee_0536_caseD_f1:
        if (iVar9 == 0) {
          local_d = local_f;
        }
        local_f = local_f + 1;
      } while (local_f != 0);
LAB_01ee_052f:
                    /* WARNING: Switch is manually overridden */
      switch((undefined4)*(undefined2 *)((uint)local_e * 2 + 0x53b)) {
      case 0x1ee0547:
        if ((local_d == 0) || (0x1f < local_d)) goto LAB_01ee_05b7;
        cVar6 = '\x02';
LAB_01ee_0594:
        pcVar11 = puVar14 + (byte)(cVar6 - local_c);
        pcVar10 = (char *)_local_6;
        for (uVar8 = (uint)local_c; uVar8 != 0; uVar8 = uVar8 - 1) {
          pcVar4 = pcVar11;
          pcVar11 = pcVar11 + 1;
          pcVar2 = pcVar10;
          pcVar10 = pcVar10 + 1;
          *pcVar4 = *pcVar2;
        }
        break;
      case 0x1ee0556:
        if ((local_d == 0) || (0xc < local_d)) goto LAB_01ee_05b7;
        puVar13 = (undefined1 *)((uint)local_d * 3 + 0x11);
        puVar12 = puVar14 + 3;
        for (iVar7 = 3; iVar7 != 0; iVar7 = iVar7 + -1) {
          puVar3 = puVar12;
          puVar12 = puVar12 + 1;
          puVar1 = puVar13;
          puVar13 = puVar13 + 1;
          *puVar3 = *puVar1;
        }
        break;
      case 0x1ee0578:
        if (local_d < 100) {
          cVar6 = '\v';
          goto LAB_01ee_0594;
        }
        goto LAB_01ee_05b7;
      case 0x1ee0582:
        if (local_d < 0x18) {
          cVar6 = '\x0e';
          goto LAB_01ee_0594;
        }
        goto LAB_01ee_05b7;
      case 0x1ee058c:
        if (local_d < 0x3c) {
          cVar6 = '\x11';
          goto LAB_01ee_0594;
        }
LAB_01ee_05b7:
        *param_2 = '\x01';
      }
      if (*param_2 == '\x01') {
LAB_01ee_05cc:
        *param_2 = local_e + 1;
        goto LAB_01ee_05cf;
      }
      local_e = local_e + 1;
    } while (local_e != 0);
    uVar5 = 2;
  }
  else {
    *param_2 = '\x01';
LAB_01ee_05cf:
    uVar5 = 0xfeff;
  }
  return uVar5;
}


// ---- FUN_01ee_05e5 @ 01ee:05e5

uint FUN_01ee_05e5(char *param_1,byte param_2)

{
  if (99 < param_2) {
    param_2 = 99;
  }
  *param_1 = param_2 / 10 + 0x30;
  ((char *)param_1)[1] = param_2 % 10 + 0x30;
  return param_2 / 10;
}


// ---- FUN_01ee_061d @ 01ee:061d

char FUN_01ee_061d(char *param_1)

{
  byte bVar1;
  char cVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  bVar1 = ((char *)param_1)[1];
  if ((bVar1 < 0x30) || (0x39 < bVar1)) {
    cVar2 = *param_1 + -0x30;
  }
  else {
    cVar2 = (*param_1 + -0x30) * '\n' + ((char *)param_1)[1] + -0x30;
  }
  return cVar2;
}


// ---- FUN_01ee_0655 @ 01ee:0655

void FUN_01ee_0655(char *param_1,byte *param_2,byte param_3,undefined4 param_4,char param_5)

{
  byte bVar1;
  undefined2 uVar2;
  char local_9;
  undefined4 local_6;
  
  local_9 = '\0';
  *param_1 = '\0';
  local_6 = 0;
  if (*param_2 < param_3) {
    *param_2 = *param_2;
    do {
      if (param_3 < *param_2) {
        return;
      }
      uVar2 = (undefined2)((ulong)param_4 >> 0x10);
      bVar1 = *(byte *)((int)param_4 + (uint)*param_2);
      if (((bVar1 < 0x30) || (0x39 < bVar1)) &&
         ((bVar1 < 0x41 || ((0x5a < bVar1 || (param_5 != '\x01')))))) {
        if (local_6._2_2_ != 0 || (int)local_6 != 0) {
          *param_1 = local_9;
          return;
        }
      }
      else {
        local_9 = local_9 + '\x01';
        if (local_6._2_2_ == 0 && (int)local_6 == 0) {
          local_6 = CONCAT22(uVar2,(int)param_4 + (uint)*param_2);
        }
      }
      *param_2 = *param_2 + 1;
    } while (*param_2 != 0);
  }
  return;
}


// ---- FUN_01ee_0706 @ 01ee:0706

byte FUN_01ee_0706(char *param_1)

{
  return *param_1 << 4 | ((char *)param_1)[1] & 0xfU;
}


// ---- FUN_01ee_0720 @ 01ee:0720

void FUN_01ee_0720(byte *param_1,byte param_2)

{
  *param_1 = param_2 >> 4;
  ((byte *)param_1)[1] = param_2 & 0xf;
  return;
}


