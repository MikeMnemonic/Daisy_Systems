// ---- caseD_4a @ 01a2:0002

uint switchD_01a2:0c16::caseD_4a(uint *param_1)

{
  uint uVar1;
  
  uVar1 = *param_1;
  if ((((uVar1 < 8) || (0x2f7 < uVar1)) && (uVar1 = *param_1, uVar1 != 0x3e0)) && (uVar1 != 0x3e1))
  {
    uVar1 = uVar1 & 0xff00;
  }
  else {
    uVar1 = CONCAT11((char)(uVar1 >> 8),0xff);
  }
  return uVar1;
}


// ---- DEOB12_31_DEC_84_002f @ 01a2:002f

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far DEOB12_31_DEC_84_002f(byte param_1,uint *param_2)

{
  undefined2 uVar1;
  
  if (param_1 < 4) {
    *param_2 = *param_2 & 0xfff8 | *(uint *)(((*param_2 & 7) + (uint)param_1 * 8) * 2 + 0x10);
    uVar1 = 2;
  }
  else {
    uVar1 = 0xfe61;
  }
  return uVar1;
}


// ---- FUN_01a2_006e @ 01a2:006e

undefined2
FUN_01a2_006e(undefined4 param_1,int param_2,uint param_3,int param_4,uint *param_5,uint *param_6,
             int *param_7,uint *param_8)

{
  char cVar1;
  uint uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  bool bVar7;
  uint local_4;
  
  iVar4 = (int)param_1;
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  if (param_2 == 0) {
    local_4 = param_3 * *param_6;
    while (*param_6 != 0) {
      while (*param_5 < local_4) {
        cVar1 = switchD_01a2:0c16::caseD_4a(iVar4 + *param_5 * 2,uVar6);
        if (((cVar1 == -1) && (uVar2 = *(uint *)(iVar4 + *param_5 * 2), (uVar2 & 7) == 0)) &&
           ((uVar2 & 0xfff8) != 0x3e0)) {
          *param_8 = *param_5;
          goto LAB_01a2_00da;
        }
        *param_5 = *param_5 + 1;
      }
      uVar2 = *param_6 - 1;
      *param_6 = uVar2;
      local_4 = uVar2 * param_3;
      if (uVar2 == 0) {
        *param_5 = 0;
      }
      else {
        *param_5 = local_4 - param_3;
      }
    }
  }
  else {
    local_4 = (param_4 + -1) * param_3 + *param_6;
    while (local_4 = local_4 + 1, *param_6 < param_3) {
      while (*param_5 < local_4) {
        iVar3 = *param_5 * 2;
        iVar5 = iVar4;
        cVar1 = switchD_01a2:0c16::caseD_4a(iVar4 + iVar3,uVar6);
        bVar7 = false;
        if (cVar1 == -1) {
          iVar3 = *param_5 * 2;
          bVar7 = (*(uint *)(iVar4 + iVar3) & 7) == 1;
          iVar5 = iVar4;
        }
        if ((bVar7) && ((*(uint *)(iVar5 + iVar3) & 0xfff8) != 0x3e0)) {
          *param_8 = *param_5;
          goto LAB_01a2_01c8;
        }
        *param_5 = *param_5 + param_3;
      }
      uVar2 = *param_6;
      *param_6 = uVar2 + 1;
      *param_5 = uVar2 + 1;
    }
  }
  return 1;
LAB_01a2_00da:
  *param_5 = *param_5 + 1;
  if ((local_4 <= *param_5) ||
     (cVar1 = switchD_01a2:0c16::caseD_4a(iVar4 + *param_5 * 2,uVar6), cVar1 != -1))
  goto LAB_01a2_011a;
  if (((*(uint *)(iVar4 + *param_5 * 2) & 0xfff8) == 0x3e0) ||
     ((*(uint *)(iVar4 + *param_5 * 2) & 7) != 0)) goto LAB_01a2_011a;
  goto LAB_01a2_00da;
LAB_01a2_011a:
  iVar4 = *param_5 - 1;
  goto LAB_01a2_0218;
  while ((*(uint *)(iVar4 + *param_5 * 2) & 7) == 1) {
LAB_01a2_01c8:
    *param_5 = *param_5 + param_3;
    if (((local_4 <= *param_5) ||
        (cVar1 = switchD_01a2:0c16::caseD_4a(iVar4 + *param_5 * 2,uVar6), cVar1 != -1)) ||
       ((*(uint *)(iVar4 + *param_5 * 2) & 0xfff8) == 0x3e0)) break;
  }
  iVar4 = *param_5 - param_3;
LAB_01a2_0218:
  *param_7 = iVar4;
  return 0;
}


// ---- FUN_01a2_024e @ 01a2:024e

undefined2
FUN_01a2_024e(int param_1,int param_2,uint param_3,int param_4,uint param_5,uint param_6,
             undefined4 param_7)

{
  uint uVar1;
  int iVar2;
  undefined2 uVar3;
  bool bVar4;
  int local_8;
  uint local_4;
  
  uVar3 = (undefined2)((ulong)param_7 >> 0x10);
  if (param_1 != 0) {
    if (param_2 == 1) {
      for (local_4 = param_3 - 1; local_4 <= param_4 * param_3 && param_4 * param_3 - local_4 != 0;
          local_4 = local_4 + param_3) {
        if (param_6 == local_4) {
          return 1;
        }
      }
    }
    else {
      for (local_4 = 0; local_4 <= (param_4 + -1) * param_3; local_4 = local_4 + param_3) {
        if (param_6 == local_4) {
          return 1;
        }
      }
    }
    local_4 = param_6;
    goto switchD_01a2_0c16_caseD_58;
  }
  if (param_2 == 1) {
    if (param_6 < param_3) {
      return 1;
    }
    local_8 = 0x3e2;
  }
  else {
    uVar1 = (param_4 + -1) * param_3;
    if (uVar1 < param_6 || uVar1 - param_6 == 0) {
      return 1;
    }
    local_8 = 0x3e0;
  }
  local_4 = param_6;
  while( true ) {
    bVar4 = true;
    if (param_5 < local_4) {
      while( true ) {
        if (bVar4) {
          return 1;
        }
        if (param_2 == 1) {
          iVar2 = local_4 + 1;
        }
        else {
          iVar2 = local_4 - 1;
        }
        if (*(int *)((int)param_7 + iVar2 * 2) == 0x3e1) break;
        local_4 = local_4 + param_3;
switchD_01a2_0c16_caseD_58:
        bVar4 = param_5 < local_4;
      }
      return 0;
    }
    uVar1 = param_3;
    if (param_2 == 1) {
      uVar1 = -param_3;
    }
    if (*(int *)((int)param_7 + (local_4 + uVar1) * 2) == local_8) break;
    local_4 = local_4 + 1;
  }
  return 0;
}


// ---- FUN_01a2_0349 @ 01a2:0349

void FUN_01a2_0349(int param_1,int param_2,undefined4 param_3)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)param_3 >> 0x10);
  iVar2 = (int)param_3;
  uVar1 = *(undefined2 *)(iVar2 + param_2 * 2);
  *(undefined2 *)(iVar2 + param_2 * 2) = *(undefined2 *)(iVar2 + param_1 * 2);
  *(undefined2 *)(iVar2 + param_1 * 2) = uVar1;
  return;
}


// ---- FUN_01a2_036f @ 01a2:036f

void FUN_01a2_036f(undefined4 param_1,int param_2,int param_3,int param_4,uint param_5,uint param_6)

{
  uint *puVar1;
  uint uVar2;
  int iVar3;
  undefined2 uVar4;
  int local_a;
  int local_8;
  uint local_4;
  
  local_8 = 0;
  local_a = 0xff;
  iVar3 = (int)param_1;
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  if (param_2 == 0) {
    if ((uint)((param_3 + -1) * param_4) < param_6) {
      local_8 = 0xff;
    }
    if (local_8 == 0) {
      for (local_4 = param_6; local_4 <= param_5; local_4 = local_4 + 1) {
        if ((*(uint *)(iVar3 + (param_4 + local_4) * 2) & 0xfff8) != 0) {
          local_a = 0;
        }
      }
    }
    for (local_4 = param_6; local_4 <= param_5; local_4 = local_4 + 1) {
      uVar2 = local_4;
      if ((local_8 == 0) && (local_a == 0xff)) {
        uVar2 = local_4 + param_4;
      }
      FUN_01a2_0349(local_4 - param_4,uVar2,iVar3,uVar4);
      puVar1 = (uint *)(iVar3 + uVar2 * 2);
      *puVar1 = *puVar1 & 0xfff8;
    }
  }
  else {
    local_4 = 0;
    while ((local_4 <= (uint)((param_3 + -1) * param_4) && (local_8 == 0))) {
      if (param_6 == local_4) {
        local_8 = 0xff;
      }
      local_4 = local_4 + param_4;
    }
    if (local_8 == 0) {
      for (local_4 = param_6; local_4 <= param_5; local_4 = local_4 + param_4) {
        if ((*(uint *)(iVar3 + (local_4 - 1) * 2) & 0xfff8) != 0) {
          local_a = 0;
        }
      }
    }
    for (local_4 = param_6; local_4 <= param_5; local_4 = local_4 + param_4) {
      uVar2 = local_4;
      if ((local_8 == 0) && (local_a == 0xff)) {
        uVar2 = local_4 - 1;
      }
      FUN_01a2_0349(local_4 + 1,uVar2,iVar3,uVar4);
    }
  }
  return;
}


// ---- FUN_01a2_04b3 @ 01a2:04b3

void FUN_01a2_04b3(char param_1,int param_2,int param_3,undefined4 param_4)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  undefined2 local_e;
  undefined2 local_c;
  int local_a;
  undefined2 local_8;
  undefined2 local_6;
  int local_4;
  
  if ((param_1 == '\0') || (param_1 == '\x03')) {
    local_c = 0;
    local_e = 0;
    local_a = param_2;
    local_4 = (param_2 + -1) * param_3;
  }
  else {
    local_c = 1;
    local_e = 1;
    local_4 = 0;
    local_a = 0;
  }
  while( true ) {
    uVar3 = (undefined2)((ulong)param_4 >> 0x10);
    uVar2 = (undefined2)param_4;
    iVar1 = FUN_01a2_006e(uVar2,uVar3,local_c,param_3,param_2,&local_4,unaff_SS,&local_a,unaff_SS,
                          &local_8,unaff_SS,&local_6,unaff_SS);
    if (iVar1 != 0) break;
    iVar1 = FUN_01a2_024e(local_c,1,param_3,param_2,local_8,local_6,uVar2,uVar3);
    if (iVar1 == 0) {
      FUN_01a2_036f(uVar2,uVar3,local_e,param_2,param_3,local_8,local_6);
    }
  }
  return;
}


// ---- FUN_01a2_055a @ 01a2:055a

void FUN_01a2_055a(undefined4 param_1,int param_2,int param_3,int param_4,uint param_5,uint param_6)

{
  undefined2 uVar1;
  undefined2 uVar2;
  undefined2 local_6;
  undefined2 local_4;
  
  local_4 = param_6;
  local_6 = param_5;
  uVar1 = (undefined2)param_1;
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  if (param_3 == 0) {
    while( true ) {
      if (local_6 <= local_4) break;
      FUN_01a2_0349(local_6,local_4,uVar1,uVar2);
      if (param_2 == 0) {
        FUN_01a2_0349(param_4 + local_6,local_4 + param_4,uVar1,uVar2);
      }
      local_4 = local_4 + 1;
      local_6 = local_6 - 1;
    }
  }
  else {
    while( true ) {
      if (local_6 <= local_4) break;
      FUN_01a2_0349(local_6,local_4,uVar1,uVar2);
      if (param_2 == 0) {
        FUN_01a2_0349(local_6 - 1,local_4 - 1,uVar1,uVar2);
      }
      local_4 = local_4 + param_4;
      local_6 = local_6 - param_4;
    }
  }
  return;
}


// ---- FUN_01a2_05e5 @ 01a2:05e5

void FUN_01a2_05e5(char param_1,int param_2,int param_3,undefined4 param_4)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  undefined2 local_e;
  undefined2 local_c;
  int local_a;
  undefined2 local_8;
  undefined2 local_6;
  int local_4;
  
  if ((param_1 == '\0') || (param_1 == '\x02')) {
    local_c = 0;
    local_e = 0;
    local_a = param_2;
    local_4 = (param_2 + -1) * param_3;
  }
  else {
    local_c = 1;
    local_e = 1;
    local_4 = 0;
    local_a = 0;
  }
  while( true ) {
    uVar4 = (undefined2)((ulong)param_4 >> 0x10);
    uVar3 = (undefined2)param_4;
    iVar1 = FUN_01a2_006e(uVar3,uVar4,local_c,param_3,param_2,&local_4,unaff_SS,&local_a,unaff_SS,
                          &local_8,unaff_SS,&local_6,unaff_SS);
    if (iVar1 != 0) break;
    uVar2 = FUN_01a2_024e(local_c,0,param_3,param_2,local_8,local_6,uVar3,uVar4);
    FUN_01a2_055a(uVar3,uVar4,uVar2,local_e,param_3,local_8,local_6);
  }
  return;
}


// ---- FUN_01a2_0686 @ 01a2:0686

uint FUN_01a2_0686(uint param_1,undefined4 param_2,undefined4 param_3)

{
  byte bVar1;
  char cVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  uint uVar8;
  int iVar9;
  uint local_16;
  int local_14;
  int local_12;
  int local_10;
  uint local_e;
  int local_c;
  uint local_a;
  int local_8;
  uint local_6;
  uint local_4;
  
  local_10 = 0;
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  iVar4 = (int)param_2;
  local_8 = *(int *)(iVar4 + 4);
  local_a = local_8 - 1;
  local_c = *(int *)(iVar4 + 6);
  local_e = local_c - 1;
  iVar5 = (int)param_3;
  uVar7 = (undefined2)((ulong)param_3 >> 0x10);
  if ((char)param_1 == '\0') {
    local_6 = 0;
    do {
      if (local_e < local_6) break;
      local_12 = local_e - local_6;
      local_4 = 0;
      do {
        if (local_a < local_4) break;
        local_16 = *(uint *)(iVar4 + local_10 * 2 + 8);
        bVar1 = (byte)local_16;
        *(uint *)(iVar5 + local_12 * 2 + 8) = local_16;
        cVar2 = switchD_01a2:0c16::caseD_4a(&local_16,unaff_SS);
        uVar3 = param_1;
        if ((cVar2 == -1) && ((bVar1 & 7) == 1)) {
          uVar3 = 1;
        }
        uVar3 = DEOB12_31_DEC_84_002f(uVar3,iVar5 + local_12 * 2 + 8,uVar7);
        if (0x7fff < uVar3) {
          return uVar3;
        }
        if ((*(int *)(iVar5 + local_12 * 2 + 8) == 0x3e0) && (local_16 != 0x3e3)) {
          *(undefined2 *)(iVar5 + local_12 * 2 + 8) = 0x3e2;
        }
        local_12 = local_12 + local_c;
        local_10 = local_10 + 1;
        local_4 = local_4 + 1;
      } while (local_4 != 0);
      local_6 = local_6 + 1;
    } while (local_6 != 0);
  }
  else {
    if ((char)param_1 != '\x01') {
      if ((char)param_1 == '\x02') {
        local_6 = 0;
        do {
          if (local_e < local_6) break;
          local_12 = local_a + local_10;
          local_4 = 0;
          do {
            if (local_a < local_4) break;
            local_16 = *(uint *)(iVar4 + local_10 * 2 + 8);
            bVar1 = (byte)local_16;
            uVar3 = local_16 & 7;
            *(uint *)(iVar5 + local_12 * 2 + 8) = local_16;
            cVar2 = switchD_01a2:0c16::caseD_4a(&local_16,unaff_SS);
            if (((cVar2 == '\0') || ((uVar3 != 0 && ((bVar1 & 7) != 1)))) &&
               (uVar3 = DEOB12_31_DEC_84_002f(param_1,iVar5 + local_12 * 2 + 8,uVar7),
               0x7fff < uVar3)) {
              return uVar3;
            }
            local_12 = local_12 + -1;
            local_10 = local_10 + 1;
            local_4 = local_4 + 1;
          } while (local_4 != 0);
          local_6 = local_6 + 1;
        } while (local_6 != 0);
      }
      else {
        if ((char)param_1 != '\x03') {
          return 0;
        }
        local_14 = local_8 * local_e;
        local_6 = 0;
        do {
          if (local_e < local_6) break;
          local_12 = local_14 - local_10;
          local_4 = 0;
          do {
            if (local_a < local_4) break;
            local_16 = *(uint *)(iVar4 + local_10 * 2 + 8);
            bVar1 = (byte)local_16;
            uVar3 = local_16 & 7;
            *(uint *)(iVar5 + local_12 * 2 + 8) = local_16;
            cVar2 = switchD_01a2:0c16::caseD_4a(&local_16,unaff_SS);
            if (((cVar2 == '\0') || ((uVar3 != 0 && ((bVar1 & 7) != 1)))) &&
               (uVar3 = DEOB12_31_DEC_84_002f(param_1,iVar5 + local_12 * 2 + 8,uVar7),
               (int)uVar3 < 0)) {
              return uVar3;
            }
            if ((*(int *)(iVar5 + local_12 * 2 + 8) == 0x3e0) && (local_16 != 0x3e3)) {
              *(undefined2 *)(iVar5 + local_12 * 2 + 8) = 0x3e2;
            }
            local_12 = local_12 + 1;
            local_10 = local_10 + 1;
            local_4 = local_4 + 1;
          } while (local_4 != 0);
          local_6 = local_6 + 1;
        } while (local_6 != 0);
      }
      FUN_01a2_04b3(param_1,local_c,local_8,iVar5 + 8,uVar7);
      iVar4 = local_c;
      iVar9 = local_8;
      goto LAB_01a2_09dc;
    }
    local_14 = local_a * local_c;
    local_6 = 0;
    do {
      if (local_e < local_6) break;
      local_12 = local_6 + local_14;
      local_4 = 0;
      do {
        if (local_a < local_4) break;
        local_16 = *(uint *)(iVar4 + local_10 * 2 + 8);
        uVar3 = local_16 & 7;
        *(uint *)(iVar5 + local_12 * 2 + 8) = local_16;
        cVar2 = switchD_01a2:0c16::caseD_4a(&local_16,unaff_SS);
        if ((cVar2 == -1) && (uVar3 == 0)) {
          uVar3 = iVar5 + local_12 * 2 + 8;
          uVar8 = uVar3 & 0xff00;
        }
        else {
          uVar3 = iVar5 + local_12 * 2 + 8;
          uVar8 = param_1;
        }
        uVar3 = DEOB12_31_DEC_84_002f(uVar8,uVar3,uVar7);
        if (0x7fff < uVar3) {
          return uVar3;
        }
        local_12 = local_12 - local_c;
        local_10 = local_10 + 1;
        local_4 = local_4 + 1;
      } while (local_4 != 0);
      local_6 = local_6 + 1;
    } while (local_6 != 0);
  }
  FUN_01a2_04b3(param_1,local_8,local_c,iVar5 + 8,uVar7);
  iVar4 = local_8;
  iVar9 = local_c;
LAB_01a2_09dc:
  FUN_01a2_05e5(param_1,iVar4,iVar9,iVar5 + 8,uVar7);
  return 2;
}


// ---- DEOB12_31_DEC_84_09eb @ 01a2:09eb

undefined2 __stdcall16far
DEOB12_31_DEC_84_09eb(undefined2 param_1,undefined4 param_2,undefined4 param_3)

{
  undefined2 uVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  
  iVar2 = (int)param_2;
  uVar1 = (undefined2)((ulong)param_2 >> 0x10);
  iVar3 = (int)param_3;
  uVar4 = (undefined2)((ulong)param_3 >> 0x10);
  if (((char)param_1 == '\x01') || ((char)param_1 == '\0')) {
    *(undefined2 *)(iVar3 + 4) = *(undefined2 *)(iVar2 + 6);
    *(undefined2 *)(iVar3 + 6) = *(undefined2 *)(iVar2 + 4);
  }
  if (*(byte *)(iVar3 + 3) < 5) {
    if ((*(char *)(iVar3 + 3) == '\x03') || (*(char *)(iVar3 + 3) == '\x04')) {
      uVar1 = FUN_01a2_0686(param_1,iVar2,uVar1,iVar3,uVar4);
    }
    else {
      if (((char)param_1 == '\x01') || ((char)param_1 == '\0')) {
        if (*(char *)(iVar3 + 3) == '\x01') {
          *(undefined1 *)(iVar3 + 3) = 2;
        }
        else if (*(char *)(iVar3 + 3) == '\x02') {
          *(undefined1 *)(iVar3 + 3) = 1;
        }
      }
      uVar1 = 2;
    }
  }
  else {
    uVar1 = 0xfe61;
  }
  return uVar1;
}


// ---- FUN_01a2_0a7d @ 01a2:0a7d

undefined1 FUN_01a2_0a7d(byte param_1,byte param_2)

{
  undefined2 unaff_DS;
  
  return *(undefined1 *)((uint)param_1 * 4 + (uint)param_2);
}


// ---- FUN_01a2_0a97 @ 01a2:0a97

undefined2 FUN_01a2_0a97(undefined2 param_1,int param_2,undefined2 param_3)

{
  byte bVar1;
  byte *pbVar2;
  undefined2 unaff_CS;
  byte local_7;
  undefined1 uStack_6;
  
  pbVar2 = (byte *)(param_2 + 4);
  if (((byte)param_1 < 4) && (*(byte *)CONCAT22(param_3,pbVar2) < 4)) {
    local_7 = FUN_01a2_0a7d(param_1,*(undefined2 *)CONCAT22(param_3,pbVar2));
    for (; uStack_6 = SUB21(pbVar2,0), *(byte *)CONCAT22(param_3,pbVar2) < 5; pbVar2 = pbVar2 + 4) {
      if (*(byte *)CONCAT22(param_3,pbVar2) == 4) {
        return 2;
      }
      bVar1 = FUN_01a2_0a7d(param_1,*(undefined2 *)CONCAT22(param_3,pbVar2));
      *(byte *)CONCAT22(param_3,pbVar2) = bVar1;
      if (3 < local_7) {
        return 0xfe60;
      }
      if (3 < *(byte *)CONCAT22(param_3,pbVar2)) {
        return 0xfe5f;
      }
      bVar1 = DEWR10_20_JAN_84_0002
                        (unaff_CS,*(undefined2 *)CONCAT22(param_3,pbVar2),CONCAT11(uStack_6,local_7)
                        );
      pbVar2[3] = bVar1;
      local_7 = *(byte *)CONCAT22(param_3,pbVar2);
      unaff_CS = 0x1e0;
    }
  }
  return 0xfe61;
}


// ---- FUN_01a2_0b41 @ 01a2:0b41

void FUN_01a2_0b41(char param_1,undefined4 param_2)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  
  if ((param_1 == '\x01') || (param_1 == '\0')) {
    uVar3 = (undefined2)((ulong)param_2 >> 0x10);
    iVar2 = (int)param_2;
    uVar1 = *(undefined2 *)(iVar2 + 3);
    *(undefined2 *)(iVar2 + 3) = *(undefined2 *)(iVar2 + 5);
    *(undefined2 *)(iVar2 + 5) = uVar1;
  }
  return;
}


// ---- DEOB12_31_DEC_84_0b6c @ 01a2:0b6c

void DEOB12_31_DEC_84_0b6c
               (undefined2 param_1,int param_2,int param_3,int param_4,int param_5,
               undefined1 param_6,int *param_7)

{
  int iVar1;
  int *piVar2;
  undefined2 uVar3;
  
  piVar2 = (int *)param_7;
  uVar3 = (undefined2)((ulong)param_7 >> 0x10);
                    /* WARNING: Switch is manually overridden */
  switch(param_6) {
  case 0:
    iVar1 = *param_7;
    *param_7 = (param_5 - piVar2[1]) - param_3;
    break;
  case 1:
    iVar1 = piVar2[1];
    piVar2[1] = (param_4 - *param_7) - param_2;
    goto switchD_01a2_0c16_caseD_5c;
  case 2:
    iVar1 = (param_4 - *param_7) - param_2;
switchD_01a2_0c16_caseD_5c:
    *param_7 = iVar1;
    return;
  case 3:
    iVar1 = (param_5 - piVar2[1]) - param_3;
  }
  piVar2[1] = iVar1;
  return;
}


// ---- DEOB12_31_DEC_84_0be4 @ 01a2:0be4

undefined2 __stdcall16far
DEOB12_31_DEC_84_0be4(int *param_1,int param_2,int param_3,undefined1 param_4,int *param_5)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int *piVar4;
  undefined2 uVar5;
  bool bVar6;
  bool bVar7;
  
  iVar1 = *param_5 - *param_1;
  uVar5 = (undefined2)((ulong)param_5 >> 0x10);
  piVar4 = (int *)param_5;
  iVar2 = piVar4[1] - ((int *)param_1)[1];
                    /* WARNING: Switch is manually overridden */
  switch(param_4) {
  case 0:
    iVar3 = (((*param_5 - iVar1) - iVar2) - param_3) + 1;
    iVar1 = (piVar4[1] - iVar2) + iVar1;
    goto LAB_01a2_0c63;
  case 1:
    iVar3 = (*param_5 - iVar1) + iVar2;
    iVar1 = (((piVar4[1] - iVar1) - iVar2) - param_2) + 1;
LAB_01a2_0c63:
    *param_5 = iVar3;
    piVar4[1] = iVar1;
    if (-1 < iVar3) {
      bVar7 = false;
      bVar6 = iVar1 < 0;
      break;
    }
    goto LAB_01a2_0ca9;
  case 2:
    param_2 = (*param_5 + iVar1 * -2) - param_2;
    bVar7 = SCARRY2(param_2,1);
    param_2 = param_2 + 1;
    bVar6 = param_2 < 0;
    *param_5 = param_2;
    break;
  case 3:
    param_3 = (piVar4[1] + iVar2 * -2) - param_3;
    bVar7 = SCARRY2(param_3,1);
    param_3 = param_3 + 1;
    bVar6 = param_3 < 0;
    piVar4[1] = param_3;
  }
  if (bVar7 == bVar6) {
    uVar5 = 2;
  }
  else {
LAB_01a2_0ca9:
    uVar5 = 0xfda8;
  }
  return uVar5;
}


// ---- DEOB12_31_DEC_84_0cb8 @ 01a2:0cb8

/* WARNING: Unable to track spacebase fully for stack */

int __stdcall16far
DEOB12_31_DEC_84_0cb8
          (undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined4 param_4,
          undefined4 param_5,int param_6,undefined2 param_7,int param_8,undefined2 param_9)

{
  undefined2 uVar1;
  int *piVar2;
  int iVar4;
  int iVar5;
  undefined2 unaff_SS;
  int local_24;
  int iStack_22;
  int local_20;
  undefined2 local_1e;
  int local_1c;
  undefined2 uStack_1a;
  int iStack_10;
  undefined2 uStack_e;
  int iStack_c;
  undefined2 uStack_a;
  int iStack_8;
  undefined2 uStack_6;
  int *piVar3;
  
  local_24 = 2;
  if ((byte)param_3 < 4) {
    iVar4 = (int)((ulong)param_5 >> 0x10);
    if (iVar4 != 0 || (int)param_5 != 0) {
      iVar5 = (int)((ulong)param_4 >> 0x10);
      if (iVar5 != 0 || (int)param_4 != 0) {
        local_24 = DEOB12_31_DEC_84_0be4
                             ((int)param_4,iVar5,param_2,param_1,param_3,(int)param_5 + 10,iVar4);
      }
    }
    piVar2 = &local_24;
    if (local_24 < 0) {
      return local_24;
    }
    uStack_1a = param_7;
    local_20 = param_8 + 3;
    local_1e = param_9;
    for (local_1c = param_6 + 3; uVar1 = uStack_1a, iVar4 = local_1c, *(byte *)(local_1c + 4) < 6;
        local_1c = local_1c + iStack_22) {
                    /* WARNING: Switch is manually overridden */
      switch(*(undefined1 *)(local_1c + 4)) {
      case 0:
        _iStack_8 = CONCAT22(uStack_1a,local_1c);
        piVar2[-1] = uStack_1a;
        piVar2[-2] = iVar4;
        piVar2[-3] = param_3;
        piVar2[-4] = param_1;
        piVar2[-5] = param_2;
        piVar2[-6] = *(undefined2 *)(iVar4 + 10);
        piVar2[-7] = *(undefined2 *)(iVar4 + 8);
        piVar2[-8] = 0x1a2;
        piVar2[-9] = 0xd73;
        DEOB12_31_DEC_84_0b6c();
        iVar4 = (int)_iStack_8;
        piVar2[-7] = (int)((ulong)_iStack_8 >> 0x10);
        piVar2[-8] = iVar4 + 4;
        iVar4 = local_20 + 4;
        piVar2[-9] = local_1e;
        piVar2[-10] = iVar4;
        piVar2[-0xb] = param_3;
        piVar2[-0xc] = 0x1a2;
        piVar2[-0xd] = 0xd8b;
        local_24 = DEOB12_31_DEC_84_09eb();
        piVar2 = piVar2 + -6;
        if (local_24 < 2) {
          return local_24;
        }
        iStack_22 = *(int *)((int)_iStack_8 + 5);
        break;
      case 1:
        _iStack_10 = CONCAT22(uStack_1a,local_1c);
        piVar2[-1] = uStack_1a;
        piVar2[-2] = iVar4;
        piVar2[-3] = param_3;
        piVar2[-4] = param_1;
        piVar2[-5] = param_2;
        piVar2[-6] = 1;
        piVar2[-7] = 1;
        piVar2[-8] = 0x1a2;
        piVar2[-9] = 0xdba;
        DEOB12_31_DEC_84_0b6c();
        iVar4 = (int)_iStack_10;
        piVar2[-7] = (int)((ulong)_iStack_10 >> 0x10);
        piVar2[-8] = iVar4 + 4;
        piVar2[-9] = param_3;
        piVar2[-10] = 0xdc8;
        local_24 = FUN_01a2_0a97();
        piVar2 = piVar2 + -6;
        if (local_24 < 2) {
          return local_24;
        }
        iStack_22 = *(int *)((int)_iStack_10 + 5);
        break;
      case 2:
        _iStack_c = CONCAT22(uStack_1a,local_1c);
        piVar2[-1] = uStack_1a;
        piVar2[-2] = iVar4;
        piVar2[-3] = param_3;
        piVar2[-4] = param_1;
        piVar2[-5] = param_2;
        piVar2[-6] = *(undefined2 *)(iVar4 + 9);
        piVar2[-7] = *(undefined2 *)(iVar4 + 7);
        piVar2[-8] = 0x1a2;
        piVar2[-9] = 0xdfc;
        DEOB12_31_DEC_84_0b6c();
        iVar4 = (int)_iStack_c;
        piVar2[-7] = (int)((ulong)_iStack_c >> 0x10);
        piVar2[-8] = iVar4 + 4;
        piVar2[-9] = param_3;
        piVar3 = piVar2 + -10;
        piVar2 = piVar2 + -10;
        *piVar3 = 0xe0a;
        FUN_01a2_0b41();
        iStack_22 = *(int *)((int)_iStack_c + 5);
        break;
      case 5:
        return 2;
      }
      local_20 = iStack_22 + local_20;
    }
  }
  return -0x19f;
}


// ---- DEOB12_31_DEC_84_0e3e @ 01a2:0e3e

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

uint __stdcall16far
DEOB12_31_DEC_84_0e3e
          (undefined4 param_1,undefined2 param_2,undefined1 *param_3,undefined1 *param_4,
          undefined4 param_5)

{
  int *piVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  char cVar4;
  uint uVar5;
  int iVar6;
  int iVar7;
  undefined1 *puVar8;
  undefined2 uVar9;
  undefined1 *puVar10;
  undefined1 *puVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  undefined2 uVar15;
  undefined2 uVar16;
  undefined2 unaff_SS;
  uint local_1c;
  undefined1 local_18 [4];
  undefined1 *local_14;
  undefined2 uStack_12;
  undefined1 *local_10;
  undefined2 uStack_e;
  int local_c;
  undefined2 uStack_a;
  undefined4 local_8;
  
  uVar12 = (undefined2)((ulong)param_5 >> 0x10);
  local_c = (int)param_5 + *(int *)((int)param_5 + 1);
  uVar13 = (undefined2)((ulong)param_4 >> 0x10);
  puVar8 = (undefined1 *)param_4;
  iVar6 = *(int *)(puVar8 + 1);
  local_8 = (undefined2 *)CONCAT22(param_3._2_2_,(undefined1 *)param_3 + iVar6);
  puVar10 = puVar8;
  puVar11 = (undefined1 *)param_3;
  for (iVar7 = iVar6 + 0xc; iVar7 != 0; iVar7 = iVar7 + -1) {
    puVar3 = puVar11;
    puVar11 = puVar11 + 1;
    puVar2 = puVar10;
    puVar10 = puVar10 + 1;
    *puVar3 = *puVar2;
  }
  uVar14 = (undefined2)((ulong)param_1 >> 0x10);
  uVar9 = (undefined2)param_1;
  uStack_a = uVar12;
  uVar5 = DEOB12_31_DEC_84_0cb8
                    (*local_8,*(undefined2 *)((int)((undefined1 *)param_3 + iVar6) + 2),param_2,
                     uVar9,uVar14,local_c,uVar12,(undefined1 *)param_3,param_3._2_2_,puVar8,uVar13);
  if (uVar5 < 0x8000) {
    uVar13 = (undefined2)((ulong)local_8 >> 0x10);
    DEOB12_31_DEC_84_0b6c(0x1a2,1);
    if (((char)param_2 == '\x01') || ((char)param_2 == '\0')) {
      uVar15 = (undefined2)((ulong)local_8 >> 0x10);
      uVar16 = *local_8;
      *local_8 = ((undefined2 *)local_8)[1];
      ((undefined2 *)local_8)[1] = uVar16;
    }
    local_10 = (undefined1 *)(local_c + 0x12);
    uStack_e = uStack_a;
    for (local_1c = (*(int *)((int)param_5 + 6) - *(int *)((int)param_5 + 1)) - 0x12; local_1c != 0;
        local_1c = local_1c - *piVar1) {
      cVar4 = local_10[3];
      if (((cVar4 != '\x02') && (cVar4 != '\x03')) && (cVar4 != '\a')) {
        return 0xfe60;
      }
      _local_14 = (undefined1 *)CONCAT22(uStack_e,local_10 + 0xe);
      uVar5 = DEOB12_31_DEC_84_0be4
                        (uVar9,uVar14,*(undefined2 *)(local_10 + 0x12),
                         *(undefined2 *)(local_10 + 0x14),param_2,local_10 + 10,uStack_e);
      do {
        if ((int)uVar5 < 0) {
          return uVar5;
        }
        iVar6 = SYSL_0087(0,*(undefined2 *)((undefined1 *)_local_14 + 1),0,local_18,unaff_SS);
        if (iVar6 != 2) {
          return 0xfe87;
        }
        uVar16 = (undefined2)((ulong)_local_14 >> 0x10);
        puVar8 = (undefined1 *)_local_14;
        puVar10 = puVar8;
        puVar11 = local_18._0_2_;
        for (iVar6 = *(int *)(puVar8 + 1); iVar6 != 0; iVar6 = iVar6 + -1) {
          puVar3 = puVar11;
          puVar11 = puVar11 + 1;
          puVar2 = puVar10;
          puVar10 = puVar10 + 1;
          *puVar3 = *puVar2;
        }
        uVar5 = DEOB12_31_DEC_84_09eb(param_2,local_18._0_2_,local_18._2_2_,puVar8,uVar16);
      } while ((int)uVar5 < 0);
      iVar6 = SYSL_0090(local_18._0_2_,local_18._2_2_);
      if (iVar6 != 2) {
        return 0xfeca;
      }
      if (local_1c < *(uint *)(local_10 + 1)) {
        return 0xfe61;
      }
      piVar1 = (int *)(local_10 + 1);
      uStack_e = (undefined2)((ulong)_local_14 >> 0x10);
      local_10 = local_14 + *(int *)(local_14 + 1);
    }
    uVar5 = DEOB12_31_DEC_84_0be4
                      (uVar9,uVar14,*(undefined2 *)((int)param_5 + 0xe),
                       *(undefined2 *)((int)param_5 + 0xc),param_2,(int)param_5 + 8,uVar12);
    if (-1 < (int)uVar5) {
      if (((char)param_2 == '\0') || ((char)param_2 == '\x01')) {
        uVar13 = *(undefined2 *)((int)param_5 + 0xc);
        *(undefined2 *)((int)param_5 + 0xc) = *(undefined2 *)((int)param_5 + 0xe);
        *(undefined2 *)((int)param_5 + 0xe) = uVar13;
      }
      uVar5 = 2;
    }
  }
  return uVar5;
}


// ---- DEOB12_31_DEC_84_105a @ 01a2:105a

undefined2 __stdcall16far
DEOB12_31_DEC_84_105a(char param_1,int *param_2,int param_3,undefined4 param_4,undefined4 param_5)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 unaff_SS;
  int local_20;
  undefined2 local_1e;
  undefined2 local_1c;
  undefined2 local_1a;
  undefined2 local_18;
  undefined2 local_16;
  int local_14;
  int local_12;
  undefined1 local_10 [4];
  int local_c;
  undefined2 uStack_a;
  int local_8;
  undefined2 uStack_6;
  
  if (param_3 == 0) {
    uVar1 = 0xfef9;
  }
  else {
    uVar1 = (undefined2)((ulong)param_5 >> 0x10);
    iVar2 = (int)param_5;
    local_1e = (undefined2)((ulong)*(undefined4 *)(iVar2 + 0x74) >> 0x10);
    local_8 = (int)*(undefined4 *)(iVar2 + 0x74);
    _local_c = CONCAT22(uVar1,iVar2 + 0x74);
    local_20 = local_8 + 5;
    local_1c = 0xf;
    local_1a = 0x1a;
    local_18 = *(undefined2 *)(iVar2 + 0x7c);
    local_16 = *(undefined2 *)(iVar2 + 0x7e);
    local_14 = -1;
    uStack_6 = local_1e;
    do {
      local_12 = SYML_0090(local_10,unaff_SS,param_3,param_3,(int)param_4,
                           (int)((ulong)param_4 >> 0x10),&local_20,unaff_SS);
      if ((local_12 != 2) && (local_12 != 0x104)) break;
      if (*(char *)(local_8 + local_14 * 0x1a + 0x14) == param_1) {
        *param_2 = local_14;
        return 2;
      }
    } while (local_12 != 2);
    uVar1 = 0xfefe;
  }
  return uVar1;
}


// ---- DEOB12_31_DEC_84_1111 @ 01a2:1111

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int __stdcall16far
DEOB12_31_DEC_84_1111(byte param_1,byte param_2,char param_3,int param_4,undefined2 *param_5)

{
  byte bVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  int iVar6;
  undefined2 *puVar7;
  undefined1 *puVar8;
  undefined1 *puVar9;
  undefined1 *puVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined2 unaff_SS;
  byte local_33;
  undefined2 local_32;
  byte local_30;
  uint local_2a;
  undefined1 local_28 [4];
  undefined1 *local_24;
  undefined2 uStack_22;
  int local_20;
  undefined2 local_1e;
  undefined2 *local_1c;
  undefined2 uStack_1a;
  undefined4 local_18;
  undefined1 local_14 [4];
  undefined1 *local_10;
  undefined2 uStack_e;
  undefined1 *local_c;
  undefined4 local_8;
  
  uVar5 = _caseD_33;
  uVar11 = (undefined2)((ulong)param_5 >> 0x10);
  puVar7 = (undefined2 *)param_5;
  local_8 = *(undefined4 *)(puVar7 + 0x3a);
  local_c = *(undefined1 **)(puVar7 + 0x44);
  uVar12 = (undefined2)((ulong)local_c >> 0x10);
  puVar8 = (undefined1 *)local_c;
  if (param_3 == -1) {
    DSHPTR_22_MAY_84_0002(param_4,puVar8,uVar12,(int)local_8,(int)((ulong)local_8 >> 0x10));
    _local_10 = (undefined1 *)CONCAT22(uVar12,puVar8);
    iVar6 = SYSL_0087(0,*(undefined2 *)(puVar8 + 1),0,local_14,unaff_SS);
    if (iVar6 != 2) {
      return -0x179;
    }
  }
  uVar12 = 0xfa;
  DECT01_14_JUL_83_0002(param_4,puVar7,uVar11);
  local_18 = (undefined2 *)CONCAT22(uVar11,puVar7);
  local_1c = puVar7 + 6;
  local_20 = puVar7[2] * 0x13 + (int)local_1c;
  local_24 = (undefined1 *)(puVar7[3] * 3 + local_20);
  local_30 = 0;
  bVar1 = 0;
  while ((bVar1 < 4 && (local_30 == 0))) {
    if ((uint)param_1 == *(uint *)(((uint)param_2 + (uint)bVar1 * 8) * 2 + 0x10)) {
      local_30 = 1;
    }
    else if ((uint)*(byte *)((param_1 + 0x18) * 2 + 0x10) ==
             *(uint *)(((uint)param_2 + (uint)bVar1 * 8) * 2 + 0x10)) {
      local_30 = 2;
    }
    bVar1 = bVar1 + 1;
  }
  if (local_30 == 0) {
    iVar6 = -0x19f;
  }
  else {
    local_32 = CONCAT11(bVar1,bVar1 - 1);
    local_33 = 0;
    local_1e = uVar11;
    uStack_1a = uVar11;
    uStack_22 = uVar11;
    while (local_33 < local_30) {
      if (param_3 == -1) {
        uVar11 = (undefined2)((ulong)_local_10 >> 0x10);
        puVar9 = (undefined1 *)_local_10;
        puVar8 = puVar9;
        puVar10 = local_14._0_2_;
        for (iVar6 = *(int *)(puVar9 + 1); iVar6 != 0; iVar6 = iVar6 + -1) {
          puVar3 = puVar10;
          puVar10 = puVar10 + 1;
          puVar2 = puVar8;
          puVar8 = puVar8 + 1;
          *puVar3 = *puVar2;
        }
        uVar12 = 0x1a2;
        iVar6 = DEOB12_31_DEC_84_0cb8
                          (*local_18,((undefined2 *)local_18)[1],local_32,0,0,0,0,puVar9,uVar11,
                           local_14._0_2_,local_14._2_2_);
        if (iVar6 < 0) {
          return iVar6;
        }
      }
      uVar11 = uVar12;
      for (local_2a = 0; local_2a < (uint)((undefined2 *)local_18)[2]; local_2a = local_2a + 1) {
        DEOB12_31_DEC_84_0b6c(uVar11,1);
        *(undefined1 *)(local_1c + 2) =
             *(undefined1 *)((uint)*(byte *)(local_1c + 2) + (local_32 & 0xff) * 4);
        local_1c = (undefined2 *)((int)local_1c + 0x13);
        uVar11 = 0x1a2;
      }
      for (local_2a = 0; local_2a < (uint)((undefined2 *)local_18)[3]; local_2a = local_2a + 1) {
        uVar12 = uStack_22;
        DEOB12_31_DEC_84_0b6c(uVar11,*(undefined2 *)(local_24 + 8));
        iVar6 = SYSL_0087(0,*(int *)(local_24 + 5) + -2,0,local_28,unaff_SS);
        if (iVar6 != 2) {
          return -0x179;
        }
        puVar8 = local_24;
        puVar10 = local_28._0_2_;
        for (iVar6 = *(int *)(local_24 + 5) + -2; iVar6 != 0; iVar6 = iVar6 + -1) {
          puVar3 = puVar10;
          puVar10 = puVar10 + 1;
          puVar2 = puVar8;
          puVar8 = puVar8 + 1;
          *puVar3 = *puVar2;
        }
        iVar6 = DEOB12_31_DEC_84_09eb
                          (local_32,local_28._0_2_ + 4,local_28._2_2_,local_24 + 4,uStack_22);
        if (iVar6 < 0) {
          return iVar6;
        }
        uVar11 = 0x1fa;
        iVar6 = SYSL_0090(local_28._0_2_,local_28._2_2_);
        if (iVar6 != 2) {
          return -0x136;
        }
        local_24 = local_24 + *(int *)(local_24 + 5);
      }
      uVar12 = 0x1a2;
      DEOB12_31_DEC_84_0b6c(uVar11,1);
      puVar7 = (undefined2 *)local_18;
      uVar11 = (undefined2)((ulong)local_18 >> 0x10);
      if (((char)local_32 == '\x01') || ((char)local_32 == '\0')) {
        uVar4 = *local_18;
        *local_18 = puVar7[1];
        puVar7[1] = uVar4;
      }
      local_33 = local_33 + 1;
      if (local_33 < local_30) {
        local_1c = puVar7 + 6;
        local_24 = (undefined1 *)(puVar7[3] * 3 + local_20);
        uStack_22 = local_1e;
        local_32 = CONCAT11(local_32._1_1_,3);
        uStack_1a = uVar11;
      }
    }
    *(byte *)((int)local_8 + param_4 * 0x1a + 0x14) = param_1;
    iVar6 = 2;
  }
  return iVar6;
}


