// ---- DEINPT_08_MAY_84_0002 @ 004b:0002

void __stdcall16far DEINPT_08_MAY_84_0002(undefined4 param_1)

{
  uint uVar1;
  int iVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  if (*(char *)(iVar2 + 0x118) != -1) {
    uVar1 = DESCR1_06_MAR_84_0002
                      ((int)*(undefined4 *)(iVar2 + 2) + 0x14,
                       (int)((ulong)*(undefined4 *)(iVar2 + 2) >> 0x10),iVar2,uVar3);
    if (0x7fff < uVar1) {
      DEHK07_31_OCT_83_0002(uVar1,iVar2,uVar3);
    }
  }
  return;
}


// ---- DEINPT_08_MAY_84_005f @ 004b:005f

void __stdcall16far DEINPT_08_MAY_84_005f(undefined2 *param_1,undefined2 *param_2)

{
  *param_1 = *param_2;
  ((undefined2 *)param_1)[1] = ((undefined2 *)param_2)[1];
  return;
}


// ---- FUN_004b_0086 @ 004b:0086

undefined2
FUN_004b_0086(undefined4 param_1,byte *param_2,uint *param_3,undefined4 param_4,undefined4 param_5)

{
  byte bVar1;
  char cVar2;
  uint uVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  byte local_7;
  uint local_4;
  
  *param_3 = 0;
  *param_2 = 0xff;
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  local_4 = *(uint *)((int)param_1 + 6);
  do {
    uVar6 = (undefined2)((ulong)param_5 >> 0x10);
    iVar4 = (int)param_5;
    if (*(uint *)(iVar4 + 4) < local_4) {
      return 0xfef8;
    }
    bVar1 = *(byte *)(iVar4 + local_4 + 8);
    uVar7 = (undefined2)((ulong)param_4 >> 0x10);
    cVar2 = *(char *)((int)param_4 + (uint)bVar1 * 3 + 1);
    if (cVar2 == '\x05') {
      *param_2 = bVar1;
    }
    if (cVar2 == '\x02') {
      local_7 = (byte)local_4;
      do {
        if (*(uint *)(iVar4 + 4) < (uint)local_7) break;
        bVar1 = *(byte *)(iVar4 + (uint)local_7 + 8);
        if (*(char *)((int)param_4 + (uint)bVar1 * 3 + 1) != '\x02') {
          *(uint *)((int)param_1 + 6) = (uint)local_7;
          return 2;
        }
        uVar3 = (uint)(byte)(bVar1 - 0x30);
        if ((0x1999 < *param_3) || ((*param_3 == 0x1999 && (5 < uVar3)))) {
          return 0xfef7;
        }
        *param_3 = *param_3 * 10 + uVar3;
        local_7 = local_7 + 1;
      } while (local_7 != 0);
    }
    local_4 = local_4 + 1;
    if (local_4 == 0) {
      return 0xfef8;
    }
  } while( true );
}


// ---- FUN_004b_0177 @ 004b:0177

undefined2 FUN_004b_0177(int param_1,char param_2,uint *param_3,uint param_4)

{
  undefined2 uVar1;
  
  if ((param_2 == -1) && (*param_3 < param_4)) {
LAB_004b_01bc:
    uVar1 = 2;
  }
  else {
    if (param_2 == '+') {
      if (*param_3 + param_1 < param_4) {
        *param_3 = *param_3 + param_1;
        goto LAB_004b_01bc;
      }
    }
    if (param_2 == '-') {
      if (param_1 - *param_3 != 0) {
        *param_3 = param_1 - *param_3;
        goto LAB_004b_01bc;
      }
    }
    uVar1 = 0xfef6;
  }
  return uVar1;
}


// ---- DEINPT_08_MAY_84_01c8 @ 004b:01c8

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far DEINPT_08_MAY_84_01c8(undefined2 *param_1,undefined4 param_2)

{
  char *pcVar1;
  uint uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined2 *puVar6;
  char *pcVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 unaff_SS;
  bool bVar10;
  undefined1 local_1c [2];
  undefined1 local_1a [2];
  undefined1 local_18 [2];
  uint local_16;
  undefined1 local_14 [2];
  int local_12;
  int local_e;
  int local_c;
  undefined2 uStack_a;
  int local_8;
  undefined2 uStack_6;
  
  uVar8 = (undefined2)((ulong)param_2 >> 0x10);
  iVar5 = (int)param_2;
  uStack_6 = (undefined2)((ulong)*(undefined4 *)(iVar5 + 0x24) >> 0x10);
  local_8 = (int)*(undefined4 *)(iVar5 + 0x24);
  uStack_a = (undefined2)((ulong)*(undefined4 *)(iVar5 + 2) >> 0x10);
  local_c = (int)*(undefined4 *)(iVar5 + 2);
  local_12 = *(int *)(local_8 + 2);
  local_e = *(int *)(local_8 + 6);
  iVar3 = (*(int *)(local_8 + 4) + 1) - local_e;
  bVar10 = iVar3 == 0;
  pcVar7 = (char *)(local_8 + local_e + 8);
  do {
    iVar4 = iVar3;
    iVar3 = iVar4;
    if (iVar4 == 0) goto LAB_004b_021d;
    do {
      if (iVar3 == 0) break;
      iVar3 = iVar3 + -1;
      pcVar1 = pcVar7;
      pcVar7 = pcVar7 + 1;
      bVar10 = *pcVar1 == ' ';
    } while (bVar10);
  } while (bVar10);
  iVar4 = iVar4 - iVar3;
LAB_004b_021d:
  puVar6 = (undefined2 *)param_1;
  uVar9 = (undefined2)((ulong)param_1 >> 0x10);
  if (iVar4 + -1 == local_12 + -1) {
    DEINPT_08_MAY_84_005f(puVar6,uVar9,local_c + 0x14,uStack_a);
LAB_004b_0349:
    uVar8 = 2;
  }
  else {
    uVar2 = *(uint *)(local_8 + 6);
    if (*(int *)(local_8 + 4) - 1U != *(uint *)(local_8 + 6)) {
      do {
        local_16 = uVar2;
        uVar2 = *(int *)(local_8 + 4) - 1;
        bVar10 = uVar2 == local_16;
        if (uVar2 < local_16) break;
        pcVar7 = (char *)0x227;
        iVar3 = 0xe;
        do {
          iVar4 = iVar3;
          iVar3 = iVar4;
          if (iVar4 == 0) goto LAB_004b_0274;
          do {
            if (iVar3 == 0) break;
            iVar3 = iVar3 + -1;
            pcVar1 = pcVar7;
            pcVar7 = pcVar7 + 1;
            bVar10 = *(char *)(local_8 + local_16 + 8) == *pcVar1;
          } while (!bVar10);
        } while (!bVar10);
        iVar4 = iVar4 - iVar3;
LAB_004b_0274:
        if (iVar4 == 0) goto LAB_004b_0313;
        local_16 = local_16 + 1;
        uVar2 = local_16;
      } while (local_16 != 0);
    }
    iVar3 = FUN_004b_0086(local_14,unaff_SS,local_1c,unaff_SS,local_1a,unaff_SS,
                          (int)*(undefined4 *)(iVar5 + 0x16),
                          (int)((ulong)*(undefined4 *)(iVar5 + 0x16) >> 0x10),local_8,uStack_6);
    if (-1 < iVar3) {
      iVar3 = FUN_004b_0177(*param_1,local_1c,local_1a,unaff_SS,*(undefined2 *)(local_c + 0x5c));
      if ((-1 < iVar3) &&
         (iVar3 = FUN_004b_0086(local_14,unaff_SS,local_1c + 1,unaff_SS,local_18,unaff_SS,
                                (int)*(undefined4 *)(iVar5 + 0x16),
                                (int)((ulong)*(undefined4 *)(iVar5 + 0x16) >> 0x10),local_8,uStack_6
                               ), -1 < iVar3)) {
        uVar2 = FUN_004b_0177(puVar6[1],stack0xffe5,local_18,unaff_SS,
                              *(undefined2 *)(local_c + 0x5a));
        if (uVar2 < 0x8000) {
          if (((local_1c[0] != -1) || (local_1c[1] != -1)) &&
             ((local_1c[0] == -1 || (local_1c[1] == -1)))) {
            return 0xfef5;
          }
          DEINPT_08_MAY_84_005f(puVar6,uVar9,local_1a,unaff_SS);
          *(int *)(local_8 + 6) = local_e;
          goto LAB_004b_0349;
        }
      }
    }
LAB_004b_0313:
    uVar8 = 0xfef6;
  }
  return uVar8;
}


// ---- DEINPT_08_MAY_84_0358 @ 004b:0358

void __stdcall16far DEINPT_08_MAY_84_0358(int *param_1,uint param_2,undefined4 param_3)

{
  undefined1 *puVar1;
  bool bVar2;
  int iVar3;
  undefined1 *puVar4;
  undefined2 uVar5;
  int local_8;
  uint local_6;
  
  bVar2 = false;
  local_8 = 0;
  local_6 = 0;
  do {
    iVar3 = (int)param_3;
    uVar5 = (undefined2)((ulong)param_3 >> 0x10);
    if (param_2 <= local_6) {
      *param_1 = local_8;
      puVar4 = (undefined1 *)(iVar3 + local_8);
      for (local_8 = param_2 - local_8; local_8 != 0; local_8 = local_8 + -1) {
        puVar1 = puVar4;
        puVar4 = puVar4 + 1;
        *puVar1 = 0x20;
      }
      return;
    }
    if (bVar2) {
      if (*(char *)(iVar3 + local_6) == '\'') {
        if ((local_6 + 1 < param_2) && (*(char *)(iVar3 + local_6 + 1) == '\'')) {
          *(undefined1 *)(iVar3 + local_8) = *(undefined1 *)(iVar3 + local_6);
          local_8 = local_8 + 1;
          local_6 = local_6 + 1;
        }
        else {
          bVar2 = false;
        }
      }
      else {
        *(char *)(iVar3 + local_8) = *(char *)(iVar3 + local_6);
LAB_004b_03da:
        local_8 = local_8 + 1;
      }
    }
    else {
      if (*(char *)(iVar3 + local_6) != '\'') {
        *(char *)(iVar3 + local_8) = *(char *)(iVar3 + local_6);
        goto LAB_004b_03da;
      }
      bVar2 = true;
    }
    local_6 = local_6 + 1;
  } while( true );
}


// ---- FUN_004b_0409 @ 004b:0409

undefined2
FUN_004b_0409(char *param_1,uint *param_2,undefined4 param_3,uint param_4,uint *param_5,
             undefined4 param_6)

{
  byte bVar1;
  char cVar2;
  byte bVar3;
  uint uVar4;
  uint *puVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 unaff_DS;
  char local_d;
  byte local_a;
  byte local_9;
  uint local_4;
  
  local_d = '\0';
  uVar7 = (undefined2)((ulong)param_2 >> 0x10);
  puVar5 = (uint *)param_2;
  puVar5[2] = 0xff;
  puVar5[1] = 0;
  local_a = 0;
  local_9 = 0;
  local_4 = *param_5;
  do {
    iVar6 = (int)param_6;
    uVar8 = (undefined2)((ulong)param_6 >> 0x10);
    if ((param_4 < local_4) || (*(char *)((uint)local_a * 0xd + 0x1ca) == -1 || local_9 == 5)) {
      *param_1 = local_d;
      if (puVar5[1] == 0) {
        uVar7 = 0xfef3;
      }
      else {
        uVar4 = puVar5[1];
        *param_5 = puVar5[3] + uVar4;
        if (local_d == -1) {
          DEINPT_08_MAY_84_0358(puVar5 + 1,uVar7,uVar4,iVar6 + puVar5[3],uVar8);
        }
        if (*param_2 < puVar5[1]) {
          uVar7 = 0xfef4;
        }
        else {
          uVar7 = 2;
        }
      }
      return uVar7;
    }
    bVar1 = *(byte *)(iVar6 + local_4);
    cVar2 = *(char *)((int)param_3 + (uint)bVar1 * 3 + 1);
    if ((cVar2 == -0x7f) || (bVar1 < 0xb)) {
      local_9 = 5;
    }
    else if (cVar2 == '\x03') {
      local_9 = 1;
    }
    else if (bVar1 == 0x20) {
      local_9 = 0;
    }
    else if (bVar1 == 0x27) {
      if ((local_4 < param_4) && (*(char *)(iVar6 + local_4 + 1) == '\'')) {
        local_9 = 3;
      }
      else {
        local_9 = 2;
      }
    }
    else {
      local_9 = 4;
    }
    uVar4 = (uint)local_a;
    local_a = *(byte *)(uVar4 * 0xd + (uint)local_9 + 0x1be);
    bVar3 = *(byte *)(uVar4 * 0xd + (uint)local_9 + 0x1c4);
    if (7 < bVar3) goto switchD_004b_04f3_caseD_0;
                    /* WARNING: Switch is manually overridden */
    switch(bVar3) {
    case 1:
      puVar5[2] = (uint)bVar1;
      break;
    case 2:
      puVar5[1] = puVar5[1] + 1;
      break;
    case 3:
      puVar5[1] = puVar5[1] + 1;
      local_4 = local_4 + 1;
      break;
    case 4:
      puVar5[1] = puVar5[1] + 1;
      local_d = -1;
      break;
    case 5:
      puVar5[1] = puVar5[1] + 1;
      goto LAB_004b_055a;
    case 6:
      puVar5[2] = (uint)bVar1;
      goto LAB_004b_055a;
    case 7:
      puVar5[1] = puVar5[1] + 1;
      local_d = -1;
LAB_004b_055a:
      puVar5[3] = local_4;
    }
switchD_004b_04f3_caseD_0:
    local_4 = local_4 + 1;
  } while( true );
}


// ---- DEINPT_08_MAY_84_05ce @ 004b:05ce

void __stdcall16far DEINPT_08_MAY_84_05ce(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 unaff_SS;
  undefined1 local_5;
  
  uVar2 = (undefined2)((ulong)param_3 >> 0x10);
  iVar1 = (int)param_3;
  FUN_004b_0409(&local_5,unaff_SS,(int)param_1,(int)((ulong)param_1 >> 0x10),(int)param_2,
                (int)((ulong)param_2 >> 0x10),*(undefined2 *)(iVar1 + 4),iVar1 + 6,uVar2,iVar1 + 8,
                uVar2);
  return;
}


// ---- DEINPT_08_MAY_84_0608 @ 004b:0608

int __stdcall16far
DEINPT_08_MAY_84_0608
          (char *param_1,undefined4 param_2,undefined2 param_3,undefined4 param_4,undefined4 param_5
          ,undefined4 param_6)

{
  undefined4 uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  char local_a;
  char local_9;
  int local_8;
  undefined1 local_6 [2];
  
  uVar3 = (undefined2)((ulong)param_5 >> 0x10);
  uVar1 = *(undefined4 *)((int)param_6 + 0x16);
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  local_8 = FUN_004b_0409(&local_a,unaff_SS,iVar2,uVar4,(int)uVar1,(int)((ulong)uVar1 >> 0x10),
                          param_3,(int)param_4,(int)((ulong)param_4 >> 0x10),(int)param_5,uVar3);
  if (local_8 != -0x10c) {
    if ((*(int *)(iVar2 + 4) == 0xff) && (*(int *)(iVar2 + 2) == 0)) {
      local_8 = -0x10d;
    }
    else {
      local_9 = -1;
      if (*(int *)(iVar2 + 4) == 0x5e) {
        local_9 = '\x02';
      }
      else if (*(int *)(iVar2 + 4) == 0x2f) {
        local_9 = '\x01';
      }
      else if (*(int *)(iVar2 + 4) == 0x3a) {
        local_9 = '\x03';
      }
      else if (*(int *)(iVar2 + 4) == 0x5b) {
        local_9 = '\x04';
      }
      else if (*(int *)(iVar2 + 4) == 0x21) {
        local_9 = '\x05';
      }
      if (local_9 == -1) {
        if ((local_a == -1) ||
           (iVar2 = UTNTX2_04ed(local_6,unaff_SS,(int)param_5 + *(int *)(iVar2 + 6),uVar3,
                                *(undefined2 *)(iVar2 + 2)), iVar2 < 2)) {
          local_9 = '\x03';
        }
        else {
          local_9 = '\x05';
        }
      }
      *param_1 = local_9;
      local_8 = 2;
    }
  }
  return local_8;
}


// ---- FUN_004b_06f3 @ 004b:06f3

int FUN_004b_06f3(undefined4 param_1,byte param_2,undefined4 param_3)

{
  uint *puVar1;
  undefined4 uVar2;
  int iVar3;
  uint *puVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  uint uStack_e;
  undefined2 uStack_c;
  undefined2 uStack_8;
  int iStack_6;
  undefined2 uStack_4;
  
  uVar5 = (undefined2)((ulong)param_3 >> 0x10);
  uVar2 = *(undefined4 *)((int)param_3 + 0x24);
  uStack_4 = (undefined2)((ulong)uVar2 >> 0x10);
  iStack_6 = (int)uVar2;
  puVar4 = &uStack_e;
  for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
    puVar1 = puVar4;
    puVar4 = (uint *)((int)puVar4 + 1);
    *(undefined1 *)puVar1 = 0;
  }
  uStack_e = (uint)param_2;
  iVar3 = DEINPT_08_MAY_84_0608
                    ((int)param_1,(int)((ulong)param_1 >> 0x10),&uStack_e,unaff_SS,
                     *(undefined2 *)(iStack_6 + 4),iStack_6 + 6,uStack_4,iStack_6 + 8,uStack_4,
                     (int)param_3,uVar5);
  if (-1 < iVar3) {
    *(undefined2 *)(iStack_6 + 6) = uStack_8;
    *(undefined2 *)(iStack_6 + 2) = uStack_c;
    DEHK08_12_JUL_83_0002(iStack_6,uStack_4);
    iVar3 = 2;
  }
  return iVar3;
}


// ---- FUN_004b_076f @ 004b:076f

undefined2
FUN_004b_076f(undefined1 *param_1,undefined4 param_2,undefined2 param_3,undefined4 param_4)

{
  undefined2 uVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  
  uVar4 = (undefined2)((ulong)param_4 >> 0x10);
  iVar3 = (int)param_4;
  uVar5 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 2) >> 0x10);
  uVar1 = (undefined2)*(undefined4 *)(iVar3 + 2);
  iVar2 = DEINPT_08_MAY_84_01c8((int)param_2,(int)((ulong)param_2 >> 0x10),iVar3,uVar4);
  if (iVar2 == 2) {
    *param_1 = 0;
    uVar1 = 2;
  }
  else {
    uVar1 = FUN_004b_06f3((undefined1 *)param_1,(int)((ulong)param_1 >> 0x10),param_3,iVar3,uVar4,
                          iVar2,uVar1,uVar5);
  }
  return uVar1;
}


// ---- FUN_004b_07bf @ 004b:07bf

undefined2 FUN_004b_07bf(char param_1,undefined4 param_2,undefined4 param_3)

{
  byte bVar1;
  byte bVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 unaff_DS;
  byte local_f;
  byte local_c;
  uint local_8;
  uint local_6;
  uint local_4;
  
  local_c = 0;
  uVar6 = (undefined2)((ulong)param_3 >> 0x10);
  iVar5 = (int)param_3;
  local_6 = *(uint *)(iVar5 + 6);
  local_8 = 0xffff;
  for (local_4 = local_6; local_4 < *(uint *)(iVar5 + 4); local_4 = local_4 + 1) {
    bVar1 = *(byte *)(iVar5 + local_4 + 8);
    uVar7 = (undefined2)((ulong)param_2 >> 0x10);
    if (bVar1 == 0x20) {
      local_f = 0;
    }
    else if (*(char *)((int)param_2 + (uint)bVar1 * 3 + 1) == '\a') {
      if ((local_4 + 1 < *(uint *)(iVar5 + 4)) &&
         (*(char *)((int)param_2 + (uint)*(byte *)(iVar5 + local_4 + 9) * 3 + 1) == '\a')) {
        local_f = 3;
      }
      else {
        local_f = 2;
      }
    }
    else {
      local_f = 1;
    }
    uVar3 = (uint)local_c;
    local_c = *(byte *)(uVar3 * 8 + (uint)local_f + 0xfe);
    bVar2 = *(byte *)(uVar3 * 8 + (uint)local_f + 0x102);
    if (bVar2 < 5) {
                    /* WARNING: Switch is manually overridden */
      switch(bVar2) {
      case 1:
        local_8 = local_6;
        break;
      case 2:
        *(byte *)(iVar5 + local_6 + 8) = bVar1;
        local_6 = local_6 + 1;
        break;
      case 3:
        *(byte *)(iVar5 + local_6 + 8) = bVar1;
        local_8 = local_6 + 1;
        local_4 = local_4 + 1;
        local_6 = local_8;
        break;
      case 4:
        *(byte *)(iVar5 + local_6 + 8) = bVar1;
        local_8 = local_6 + 1;
        local_6 = local_8;
      }
    }
  }
  if (local_8 == 0xffff) {
    if (param_1 != -1) {
      if (*(uint *)(iVar5 + 4) < *(uint *)(iVar5 + 6)) {
        return 2;
      }
      *(int *)(iVar5 + 2) = *(uint *)(iVar5 + 4) - *(uint *)(iVar5 + 6);
      return 2;
    }
    *(undefined2 *)(iVar5 + 2) = 0;
    iVar4 = *(int *)(iVar5 + 6);
  }
  else {
    *(int *)(iVar5 + 2) = local_8 - *(int *)(iVar5 + 6);
    iVar4 = local_8 - 1;
  }
  *(int *)(iVar5 + 4) = iVar4;
  return 2;
}


// ---- FUN_004b_0924 @ 004b:0924

int FUN_004b_0924(undefined2 param_1,undefined4 param_2)

{
  byte bVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined1 auStack_f [5];
  undefined4 local_a;
  undefined4 local_6;
  
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  iVar3 = (int)param_2;
  auStack_f._1_2_ = DECNFG_21_JUN_84_0239(auStack_f,unaff_SS,0x242,0x235,unaff_DS,iVar3,uVar5);
  if ((int)auStack_f._1_2_ < 0) {
    return auStack_f._1_2_;
  }
  local_6 = *(undefined4 *)(iVar3 + 2);
  uVar6 = (undefined2)((ulong)local_6 >> 0x10);
  iVar2 = (int)local_6;
  local_a = *(undefined4 *)(iVar3 + 0x24);
  uVar7 = (undefined2)((ulong)local_a >> 0x10);
  iVar4 = (int)local_a;
  bVar1 = *(byte *)(iVar4 + *(int *)(iVar4 + 4) + 8);
  if (9 < bVar1) {
    return -0x106;
  }
  *(byte *)(iVar2 + 2) = bVar1;
                    /* WARNING: Switch is manually overridden */
  switch(*(undefined1 *)(bVar1 + 0xf4)) {
  case 0:
    iVar2 = iVar2 + 0x18;
    break;
  case 1:
    iVar2 = iVar2 + 0x1c;
    break;
  case 2:
    iVar4 = iVar2 + 0x20;
    iVar2 = iVar2 + 0x28;
    goto LAB_004b_09ee;
  case 3:
    iVar4 = iVar2 + 0x24;
    iVar2 = iVar2 + 0x29;
LAB_004b_09ee:
    iVar3 = FUN_004b_076f(iVar2,uVar6,iVar4,uVar6,auStack_f._0_2_,iVar3,uVar5);
    return iVar3;
  case 4:
    iVar3 = FUN_004b_07bf(param_1,(int)*(undefined4 *)(iVar3 + 0x16),
                          (int)((ulong)*(undefined4 *)(iVar3 + 0x16) >> 0x10),iVar4,uVar7);
    return iVar3;
  case 5:
    return 2;
  }
  iVar3 = DEINPT_08_MAY_84_01c8(iVar2,uVar6,iVar3,uVar5);
  return iVar3;
}


// ---- DEINPT_08_MAY_84_0a1c @ 004b:0a1c

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far DEINPT_08_MAY_84_0a1c(undefined4 param_1)

{
  undefined2 uVar1;
  bool bVar2;
  undefined4 uVar3;
  uint uVar4;
  int iVar5;
  int iVar6;
  uint uVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined1 auStack_100 [210];
  undefined2 uStack_2e;
  undefined2 uStack_2c;
  undefined2 uStack_2a;
  undefined2 uStack_28;
  undefined1 *puStack_26;
  undefined2 local_1c;
  uint local_1a;
  undefined1 local_e [2];
  undefined4 local_c;
  undefined4 local_8;
  
  uVar1 = _caseD_76;
  uVar11 = 0x4b;
  uVar7 = (uint)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  local_8 = *(undefined4 *)(iVar5 + 2);
  local_c = *(undefined4 *)(iVar5 + 0x24);
  do {
    local_1a = 0xffff;
LAB_004b_0a47:
    if ((0x7fff < local_1a) && (local_1a != 0xfd9d)) break;
    iVar6 = (int)local_c;
    uVar8 = (undefined2)((ulong)local_c >> 0x10);
    if (local_1a == 0xfd9d) {
      *(undefined2 *)(iVar6 + 6) = 0;
      *(undefined2 *)(iVar6 + 2) = 1;
      *(undefined2 *)(iVar6 + 4) = 0;
      *(undefined1 *)(iVar6 + 8) = 7;
    }
    else if ((*(char *)(iVar6 + *(int *)(iVar6 + 4) + 8) == '\x06') && (1 < *(uint *)(iVar6 + 2))) {
      puStack_26 = (undefined1 *)0x1;
      uStack_2a = 0xac0;
      uStack_28 = uVar11;
      DEKBDR_07_JUN_84_0a10();
      uVar11 = (undefined2)((ulong)local_c >> 0x10);
      *(undefined1 *)((int)local_c + *(int *)((int)local_c + 4) + 8) = 4;
    }
    DEINPT_08_MAY_84_0002();
    DEKSTR_09_APR_84_0002();
    uVar11 = (undefined2)((ulong)local_c >> 0x10);
    iVar6 = (int)local_c;
    if (*(char *)(iVar6 + *(int *)(iVar6 + 4) + 8) != -0x27) {
      uVar8 = *(undefined2 *)(iVar6 + 6);
      uVar11 = *(undefined2 *)(iVar6 + 2);
      local_1a = FUN_004b_0924();
      if ((local_1a != 0xfefa) && (local_1c._1_1_ == '\0')) {
        uVar9 = (undefined2)((ulong)local_8 >> 0x10);
        uVar3 = *(undefined4 *)((int)local_8 + 0x6a);
        puStack_26 = (undefined1 *)((uint)*(byte *)((int)local_8 + 2) * 0x10 + 0x30);
        uStack_28 = 0x4f;
        uStack_2a = 0xb9f;
        uVar4 = GIOL_002d();
        local_1a = (uint)((ulong)uVar3 >> 0x10);
        if (0x7fff < uVar4) {
          DEHK07_31_OCT_83_0002();
          local_1a = uVar7;
        }
      }
      bVar2 = 1 < (int)local_1a;
      local_1c = iVar5;
      local_1a = uVar7;
      if (bVar2) {
        uVar10 = (undefined2)((ulong)local_c >> 0x10);
        iVar5 = (int)local_c;
        uVar1 = *(undefined2 *)(iVar5 + 6);
        uVar9 = *(undefined2 *)(iVar5 + 2);
        *(undefined2 *)(iVar5 + 6) = uVar8;
        *(undefined2 *)(iVar5 + 2) = uVar11;
        DEMACR_21_FEB_84_0808();
        uVar11 = (undefined2)((ulong)local_c >> 0x10);
        *(undefined2 *)((int)local_c + 6) = uVar1;
        *(undefined2 *)((int)local_c + 2) = uVar9;
        return CONCAT11((char)((uint)uVar9 >> 8),*(undefined1 *)((int)local_8 + 2));
      }
      goto LAB_004b_0c0e;
    }
    puStack_26 = local_e;
    uStack_28 = uVar1;
    uStack_2a = 0xd0;
    uStack_2c = 0x4f;
    uStack_2e = 0xb0c;
    uVar4 = GIOL_002d();
    if (0x7fff < uVar4) {
      puStack_26 = (undefined1 *)0xb1f;
      DEHK07_31_OCT_83_0002();
    }
    uVar11 = 0xb7;
    puStack_26 = (undefined1 *)0xb2c;
    DEZOOM_21_MAR_84_012a();
  } while( true );
  puStack_26 = auStack_100;
  uStack_2a = 0xa66;
  uStack_28 = uVar11;
  local_1a = DEKBDR_07_JUN_84_0002();
  uVar11 = 0x4d;
  if (0x7fff < local_1a) {
LAB_004b_0c0e:
    uVar11 = 0x182;
    DEHK07_31_OCT_83_0002();
  }
  goto LAB_004b_0a47;
}


// ---- DEINPT_08_MAY_84_0c16 @ 004b:0c16

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

char __stdcall16far DEINPT_08_MAY_84_0c16(undefined4 param_1)

{
  undefined4 uVar1;
  undefined1 *puVar2;
  undefined1 extraout_AH;
  uint uVar3;
  undefined1 extraout_AH_00;
  undefined1 uVar4;
  int iVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 unaff_SS;
  bool bVar12;
  undefined1 in_stack_0000ffd0;
  byte local_2f;
  char cVar13;
  char local_2d;
  undefined1 uStack_2c;
  undefined1 local_2b;
  undefined1 local_2a;
  char local_29;
  uint local_28;
  undefined2 local_26;
  undefined2 local_24;
  undefined2 local_22;
  undefined2 local_20;
  undefined1 local_1e [2];
  int local_1c;
  undefined2 uStack_1a;
  undefined1 *local_18;
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_c;
  char *local_8;
  
  uVar11 = _caseD_76;
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  local_28 = DEDR07_13_DEC_83_0002(iVar5,uVar8);
  if (0x7fff < local_28) {
    DEHK07_31_OCT_83_0002(local_28,iVar5,uVar8);
  }
  local_8 = (char *)*(undefined4 *)(iVar5 + 2);
  local_c = *(undefined4 *)(iVar5 + 0x24);
  local_14 = *(undefined4 *)(iVar5 + 0x16);
  uVar9 = (undefined2)((ulong)local_14 >> 0x10);
  iVar6 = (int)local_14;
  local_18 = (undefined1 *)*(undefined4 *)(iVar5 + 0xf1);
  if (*local_8 == -1) {
    puVar2 = (undefined1 *)0x0;
  }
  else {
    puVar2 = (undefined1 *)0x18;
  }
  local_10 = (undefined1 *)CONCAT22(uVar11,puVar2);
  local_2a = *(undefined1 *)(iVar6 + 0x61);
  local_2b = *(undefined1 *)(iVar6 + 0x62);
  *(undefined1 *)(iVar6 + 0x61) = 0x81;
  *(undefined1 *)(iVar6 + 0x62) = 1;
  local_28 = DECNFG_21_JUN_84_0239(&local_2d,unaff_SS,0x242,0x245,uVar11,iVar5,uVar8);
  if (0x7fff < local_28) {
    local_2d = '\0';
  }
  if (local_2d == -1) {
    DEMACR_21_FEB_84_030c(iVar5,uVar8);
  }
  local_28 = DEMENU_27_MAR_84_07e3(iVar5,uVar8);
  if (0x7fff < local_28) {
    DEHK07_31_OCT_83_0002(local_28,iVar5,uVar8);
  }
  *(undefined1 *)(iVar5 + 0x119) = 0;
  do {
    *(undefined1 *)((int)local_c + 8) = 6;
    cVar13 = '\0';
    while( true ) {
      uVar9 = (undefined2)((ulong)local_c >> 0x10);
      iVar6 = (int)local_c;
      if (((((*(char *)(iVar6 + 8) != ' ') && (*(char *)(iVar6 + 8) != '\x06')) && (cVar13 != -1))
          && (-1 < (int)local_28)) || (local_28 == 0xfd9d)) break;
      cVar13 = '\0';
      local_28 = 2;
      uVar7 = (undefined2)((ulong)local_8 >> 0x10);
      if ((*(char *)(iVar6 + 8) == '\x06') || (*(char *)(iVar6 + 8) == '\a')) {
        uVar1 = *(undefined4 *)((char *)local_8 + 0x6a);
        uVar10 = (undefined2)((ulong)uVar1 >> 0x10);
        uVar7 = (undefined2)uVar1;
        uVar4 = *local_10;
        puVar2 = (undefined1 *)local_10 + 1;
        uVar9 = (int)((ulong)local_10 >> 0x10);
LAB_004b_0d88:
        local_28 = GIOL_002d(puVar2,uVar9,local_1e,unaff_SS,uVar4,uVar7,uVar10);
      }
      else if (*(char *)(iVar6 + 8) == ' ') {
        uVar1 = *(undefined4 *)((char *)local_8 + 0x6a);
        uVar10 = (undefined2)((ulong)uVar1 >> 0x10);
        uVar7 = (undefined2)uVar1;
        uVar4 = 1;
        puVar2 = (undefined1 *)0x254;
        uVar9 = uVar11;
        goto LAB_004b_0d88;
      }
      if (0x7fff < local_28) {
        DEHK07_31_OCT_83_0002(0xfeb2,iVar5,uVar8);
      }
      local_28 = DEKBDR_07_JUN_84_0002(CONCAT11(uStack_2c,local_2d),&uStack_2c,unaff_SS,iVar5,uVar8)
      ;
      if (1 < (int)local_28) {
        bVar12 = false;
        if (*local_8 == -1) {
          cVar13 = -1;
          uVar9 = (undefined2)((ulong)local_c >> 0x10);
          iVar6 = (int)local_c;
          local_2f = *(byte *)(iVar6 + *(int *)(iVar6 + 4) + 8);
          if ((local_2f == 6) && (1 < *(uint *)(iVar6 + 2))) {
            if ((*(byte *)(iVar5 + 0x119) & 1) == 0) {
LAB_004b_0e27:
              cVar13 = '\0';
            }
            else {
              DEKBDR_07_JUN_84_0a10(1,0x255,uVar11,iVar5,uVar8);
              uVar9 = (undefined2)((ulong)local_c >> 0x10);
              *(undefined1 *)((int)local_c + *(int *)((int)local_c + 4) + 8) = 4;
              local_2f = 4;
            }
          }
          else if (local_2f == 0xd9) {
            cVar13 = -1;
          }
          else if (9 < local_2f) goto LAB_004b_0e27;
          bVar12 = cVar13 == -1;
        }
        if (bVar12) {
          DEINPT_08_MAY_84_0002(iVar5,uVar8);
          DEKSTR_09_APR_84_0002(iVar5,uVar8);
          if (local_2f == 0xd9) {
            uVar3 = GIOL_002d(0x256,uVar11,local_1e,unaff_SS,10,
                              (int)*(undefined4 *)((char *)local_8 + 0x6a),
                              (int)((ulong)*(undefined4 *)((char *)local_8 + 0x6a) >> 0x10));
            if (uVar3 < 0x8000) {
              local_28 = 2;
            }
            else {
              local_28 = 0xfeb2;
            }
            DEZOOM_21_MAR_84_012a(0xff,iVar5,uVar8);
            DEMACR_21_FEB_84_0669(CONCAT11(extraout_AH,0xff),iVar5,uVar8);
            *(undefined1 *)((int)local_c + 8) = 6;
          }
          else {
            uVar9 = (undefined2)((ulong)local_c >> 0x10);
            local_20 = *(undefined2 *)((int)local_c + 6);
            local_22 = *(undefined2 *)((int)local_c + 2);
            local_28 = FUN_004b_0924(CONCAT11((char)((uint)local_22 >> 8),0xff),iVar5,uVar8,
                                     in_stack_0000ffd0,cVar13);
            if (1 < (int)local_28) {
              cVar13 = (char)((ulong)param_1 >> 0x10);
              local_2d = (char)((ulong)param_1 >> 0x18);
              in_stack_0000ffd0 = (undefined1)param_1;
              local_2f = (byte)((ulong)param_1 >> 8);
              local_28 = FUN_004b_119d(local_22,local_20,CONCAT11(local_2b,uStack_2c),
                                       (int)((ulong)param_1 >> 8),in_stack_0000ffd0,cVar13);
            }
          }
        }
      }
      if (0x7fff < local_28) {
        DEHK07_31_OCT_83_0002(local_28,iVar5,uVar8);
      }
    }
    DEINPT_08_MAY_84_0002(iVar5,uVar8);
    DEKSTR_09_APR_84_04a8(&local_26,unaff_SS,iVar5,uVar8);
    DEKSTR_09_APR_84_0002(iVar5,uVar8);
    uVar3 = DEHK08_12_JUL_83_0002((int)local_c,(int)((ulong)local_c >> 0x10));
    if ((int)local_28 < 2) {
      if (local_28 == 0xfd9d) {
        local_29 = -1;
        local_28 = 2;
      }
    }
    else {
      uVar3 = DEMAIN_28_JAN_84_0611(&local_29,unaff_SS,iVar5,uVar8);
      local_28 = uVar3;
    }
    uVar4 = (undefined1)(uVar3 >> 8);
    if ((1 < (int)local_28) && (local_29 == '+')) {
      uVar9 = DEKSTR_09_APR_84_04ff(local_26,local_24,iVar5,uVar8);
      uVar4 = (undefined1)((uint)uVar9 >> 8);
    }
    if ((1 < (int)local_28) && (*(char *)(iVar5 + 0x119) == -1)) {
      if (local_2d == -1) {
        DEMACR_21_FEB_84_0735(CONCAT11(uVar4,6),iVar5,uVar8);
        uVar4 = extraout_AH_00;
      }
      local_28 = DEBGLD_15_FEB_83_0002(CONCAT11(uVar4,4));
      if (1 < (int)local_28) {
        local_28 = DEACC1_11_MAY_84_1470(iVar5,uVar8);
      }
      if (1 < (int)local_28) {
        *(undefined1 *)(iVar5 + 0x119) = 0;
        if (local_2d == -1) {
          DEMACR_21_FEB_84_030c(iVar5,uVar8);
        }
        local_28 = DEDR07_13_DEC_83_0002(iVar5,uVar8);
      }
    }
    if (local_29 == -1) {
      return -1;
    }
    if (local_28 < 0x8000) {
      uVar11 = (undefined2)((ulong)local_14 >> 0x10);
      *(undefined1 *)((int)local_14 + 0x61) = local_2a;
      *(undefined1 *)((int)local_14 + 0x62) = local_2b;
      if (((local_29 != '\x06') && (local_29 != '\v')) && (local_29 != '\0')) {
        uStack_1a = (undefined2)((ulong)*(undefined4 *)((char *)local_8 + 7) >> 0x10);
        local_1c = (int)*(undefined4 *)((char *)local_8 + 7);
        if (local_2d == -1) {
          if (*(char *)(local_1c + 0x13) == -1) {
            DEMACR_21_FEB_84_045b(iVar5,uVar8);
          }
          else {
            *local_18 = 0xff;
          }
        }
        if ((*(char *)(local_1c + 0x12) == -1) &&
           (local_28 = DEMENU_27_MAR_84_0960(iVar5,uVar8), 0x7fff < local_28)) {
          DEHK07_31_OCT_83_0002(local_28,iVar5,uVar8);
        }
      }
      return local_29;
    }
    DEHK07_31_OCT_83_0002(local_28,iVar5,uVar8);
  } while( true );
}


// ---- DEINPT_08_MAY_84_1065 @ 004b:1065

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __stdcall16far DEINPT_08_MAY_84_1065(byte param_1,undefined4 param_2)

{
  undefined2 uVar1;
  uint uVar2;
  undefined1 *puVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  undefined1 local_12 [2];
  int local_10;
  undefined2 local_e;
  undefined4 local_c;
  char *local_8;
  
  uVar1 = _caseD_76;
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  iVar4 = (int)param_2;
  local_8 = (char *)*(undefined4 *)(iVar4 + 2);
  local_10 = (uint)param_1 * 0x10 + 0x30;
  local_e = _caseD_76;
  uVar2 = GIOL_002d(local_10,_caseD_76,local_12,unaff_SS,
                    *(undefined1 *)((uint)param_1 * 0x10 + 0x3e),
                    (int)*(undefined4 *)((char *)local_8 + 0x6a),
                    (int)((ulong)*(undefined4 *)((char *)local_8 + 0x6a) >> 0x10));
  if (0x7fff < uVar2) {
    DEHK07_31_OCT_83_0002(0xfeb2,iVar4,uVar5);
  }
  if (*local_8 == -1) {
    puVar3 = (undefined1 *)0x0;
  }
  else {
    puVar3 = (undefined1 *)0x18;
  }
  local_c = (undefined1 *)CONCAT22(uVar1,puVar3);
  uVar2 = GIOL_002d(puVar3 + 1,uVar1,local_12,unaff_SS,*local_c,
                    (int)*(undefined4 *)((char *)local_8 + 0x6a),
                    (int)((ulong)*(undefined4 *)((char *)local_8 + 0x6a) >> 0x10));
  if (0x7fff < uVar2) {
    DEHK07_31_OCT_83_0002(0xfeb2,iVar4,uVar5);
  }
  return;
}


// ---- DEINPT_08_MAY_84_1115 @ 004b:1115

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __stdcall16far DEINPT_08_MAY_84_1115(byte param_1,char *param_2,undefined4 param_3)

{
  char *pcVar1;
  char *pcVar2;
  undefined2 uVar3;
  char *pcVar4;
  uint uVar5;
  char *pcVar6;
  char *pcVar7;
  byte local_d;
  undefined4 local_c;
  
  uVar3 = _caseD_76;
  if (*(char *)*(undefined4 *)((int)param_3 + 2) == -1) {
    pcVar4 = (char *)0x0;
  }
  else {
    pcVar4 = (char *)0x18;
  }
  local_c = (char *)CONCAT22(_caseD_76,pcVar4);
  if (param_1 == 0) {
    *local_c = '\x06';
  }
  else {
    if (param_1 < 0x10) {
      local_d = param_1;
    }
    else {
      local_d = 0xf;
    }
    pcVar7 = pcVar4 + 7;
    pcVar6 = (char *)param_2;
    for (uVar5 = (uint)local_d; uVar5 != 0; uVar5 = uVar5 - 1) {
      pcVar2 = pcVar7;
      pcVar7 = pcVar7 + 1;
      pcVar1 = pcVar6;
      pcVar6 = pcVar6 + 1;
      *pcVar2 = *pcVar1;
    }
    pcVar4[local_d + 7] = '>';
    pcVar4[local_d + 8] = '>';
    *local_c = local_d + 8;
  }
  return;
}


// ---- FUN_004b_119d @ 004b:119d

int FUN_004b_119d(undefined2 param_1,undefined2 param_2,char param_3,byte param_4,undefined4 param_5
                 )

{
  int iVar1;
  int iVar2;
  undefined1 uVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined1 local_19;
  undefined2 local_18;
  int local_12;
  
  uVar5 = (undefined2)((ulong)param_5 >> 0x10);
  iVar4 = (int)param_5;
  uVar6 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 2) >> 0x10);
  iVar2 = (int)*(undefined4 *)(iVar4 + 2);
  uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0x24) >> 0x10);
  iVar1 = (int)*(undefined4 *)(iVar4 + 0x24);
  if (9 < param_4) {
    return -0x10e;
  }
  *(byte *)(iVar2 + 2) = param_4;
  if (param_3 == '\0') {
    UTIO_0002(*(undefined1 *)((uint)param_4 * 0x10 + 300),(uint)param_4 * 0x10 + 0x11e,unaff_DS,
              (int)*(undefined4 *)(iVar2 + 0x6a),(int)((ulong)*(undefined4 *)(iVar2 + 0x6a) >> 0x10)
             );
  }
  if (*(char *)((uint)param_4 * 0x10 + 0x12d) == '\x03') {
    return -0x10e;
  }
  if (*(char *)(iVar4 + 0x119) == '\0') {
    if (*(char *)((uint)param_4 * 0x10 + 0x12d) == '\0') {
      return -0x22f;
    }
    if (param_4 == 6) {
      return 2;
    }
  }
  if ((*(char *)(iVar2 + 2) == '\a') || (*(char *)(iVar2 + 2) == '\x06')) {
    local_18 = 0x219;
    local_19 = 0xe;
    DEHK11_26_JUN_84_0286(&local_19,unaff_SS,iVar4,uVar5);
  }
  iVar2 = DEBGLD_15_FEB_83_0002(*(undefined2 *)((uint)param_4 * 2 + 0xe0));
  if (iVar2 < 0) {
    return iVar2;
  }
  iVar2 = (uint)param_4 * 0x10;
  if ((*(char *)(iVar2 + 0x12d) == '\0') || (*(char *)(iVar2 + 0x12d) == '\x02')) {
    uVar6 = *(undefined2 *)(iVar1 + 6);
    iVar2 = *(int *)(iVar1 + 2);
    *(undefined2 *)(iVar1 + 6) = param_2;
    *(undefined2 *)(iVar1 + 2) = param_1;
    DEMACR_21_FEB_84_0669(0xff,iVar4,uVar5);
    *(undefined2 *)(iVar1 + 6) = uVar6;
    *(int *)(iVar1 + 2) = iVar2;
  }
  uVar3 = (undefined1)((uint)iVar2 >> 8);
                    /* WARNING: Switch is manually overridden */
  switch(param_4) {
  case 0:
    local_12 = DEACC1_11_MAY_84_05e5(iVar4,uVar5);
    break;
  case 1:
    local_12 = DEACC1_11_MAY_84_0a16(iVar4,uVar5);
    break;
  case 2:
    local_12 = DEACC1_11_MAY_84_1295(iVar4,uVar5);
    goto LAB_004b_1332;
  case 3:
    local_12 = DEACC1_11_MAY_84_0ff7(iVar4,uVar5);
    break;
  case 4:
    local_12 = DEACC1_11_MAY_84_07f1(iVar4,uVar5);
    break;
  case 5:
    local_12 = DEACC1_11_MAY_84_0c03(iVar4,uVar5);
LAB_004b_1332:
    if (local_12 < 2) {
LAB_004b_1362:
      if (1 < local_12) {
        *(undefined1 *)(iVar4 + 0x119) = 0;
        DEMACR_21_FEB_84_030c(iVar4,uVar5);
        local_12 = DEDR07_13_DEC_83_0002(iVar4,uVar5);
      }
    }
    else {
      *(undefined1 *)(iVar4 + 0x119) = 0xff;
    }
    break;
  case 6:
    DEMACR_21_FEB_84_0735(CONCAT11(uVar3,6),iVar4,uVar5);
    local_12 = DEACC1_11_MAY_84_1470(iVar4,uVar5);
    goto LAB_004b_1362;
  case 7:
    DEMACR_21_FEB_84_0735(CONCAT11(uVar3,7),iVar4,uVar5);
    DEMACR_21_FEB_84_030c(iVar4,uVar5);
    local_12 = DEACC1_11_MAY_84_141d(iVar4,uVar5);
    *(undefined1 *)(iVar4 + 0x119) = 0;
    DEDR07_13_DEC_83_0002(iVar4,uVar5);
    break;
  case 8:
    local_12 = DEACC1_11_MAY_84_0db2(iVar4,uVar5);
    break;
  case 9:
    local_12 = -0x10e;
  }
  return local_12;
}


