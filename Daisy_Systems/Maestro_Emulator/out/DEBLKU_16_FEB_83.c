// ---- caseD_d8 @ 000b:0002

undefined2 switchD_000b:0703::caseD_d8(int param_1,undefined4 param_2)

{
  char *pcVar1;
  int iVar2;
  int iVar3;
  char *pcVar4;
  undefined2 unaff_DS;
  bool bVar5;
  
  do {
    if (param_1 == 0) {
      return 0;
    }
    param_1 = param_1 + -1;
    bVar5 = param_1 == 0;
    pcVar4 = (char *)0x0;
    iVar2 = 0x1a;
    do {
      iVar3 = iVar2;
      iVar2 = iVar3;
      if (iVar3 == 0) goto LAB_000b_002b;
      do {
        if (iVar2 == 0) break;
        iVar2 = iVar2 + -1;
        pcVar1 = pcVar4;
        pcVar4 = pcVar4 + 1;
        bVar5 = *(char *)((int)param_2 + param_1) == *pcVar1;
      } while (!bVar5);
    } while (!bVar5);
    iVar3 = iVar3 - iVar2;
LAB_000b_002b:
    if (iVar3 != 0) {
      return CONCAT11((char)((uint)param_1 >> 8),0xff);
    }
  } while( true );
}


// ---- DEBLKU_16_FEB_83_003b @ 000b:003b

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far
DEBLKU_16_FEB_83_003b(undefined1 *param_1,uint param_2,undefined1 *param_3,undefined4 param_4)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined2 uVar3;
  undefined4 uVar4;
  int iVar5;
  char cVar6;
  undefined1 *puVar7;
  undefined1 *puVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  
  uVar4 = *(undefined4 *)((int)param_4 + 2);
  uVar4 = *(undefined4 *)((int)uVar4 + 0x6e);
  uVar4 = *(undefined4 *)((int)uVar4 + 0x10);
  uVar9 = (undefined2)((ulong)uVar4 >> 0x10);
  iVar5 = (int)uVar4;
  if ((byte)param_2 < 0x14) {
    uVar10 = (undefined2)((ulong)param_3 >> 0x10);
    puVar7 = (undefined1 *)param_3;
    cVar6 = SYML_0036(0,0,0,param_2,puVar7,uVar10);
    if (cVar6 == -1) {
      uVar11 = (undefined2)((ulong)param_1 >> 0x10);
      puVar8 = (undefined1 *)param_1;
      *param_1 = 1;
      uVar3 = *(undefined2 *)(iVar5 + 0x43);
      *(undefined2 *)(puVar8 + 1) = *(undefined2 *)(iVar5 + 0x41);
      *(undefined2 *)(puVar8 + 3) = uVar3;
      puVar8[5] = (byte)param_2;
      puVar8 = puVar8 + 6;
      for (param_2 = param_2 & 0xff; param_2 != 0; param_2 = param_2 - 1) {
        puVar2 = puVar8;
        puVar8 = puVar8 + 1;
        puVar1 = puVar7;
        puVar7 = puVar7 + 1;
        *puVar2 = *puVar1;
      }
      return 2;
    }
  }
  return 0xfec8;
}


// ---- DEBLKU_16_FEB_83_00d1 @ 000b:00d1

undefined2 __stdcall16far DEBLKU_16_FEB_83_00d1(undefined4 param_1,undefined4 param_2)

{
  undefined4 *puVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  undefined1 local_18 [2];
  uint local_16;
  int local_c;
  int local_a;
  undefined4 *local_8;
  undefined2 local_6;
  
  puVar1 = (undefined4 *)*(undefined4 *)((int)param_2 + 0x1a);
  local_6 = (undefined2)((ulong)puVar1 >> 0x10);
  local_8 = (undefined4 *)puVar1;
  iVar2 = FILEL_00f3(local_18,unaff_SS,(int)param_1,(int)((ulong)param_1 >> 0x10),(int)*puVar1,
                     (int)((ulong)*puVar1 >> 0x10));
  if (((iVar2 == -0x12a) || (iVar2 == -299)) || (iVar2 == -0x125)) {
    uVar3 = 0xfe86;
  }
  else if (iVar2 == 2) {
    if ((local_16 & 0x8000) == 0) {
      uVar3 = 0xfe85;
    }
    else if (local_a == 0 && local_c == 0) {
      uVar3 = 0xfe84;
    }
    else {
      uVar3 = 0xfe83;
    }
  }
  else {
    uVar3 = 0xfe8a;
  }
  return uVar3;
}


// ---- DEBLKU_16_FEB_83_0143 @ 000b:0143

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far DEBLKU_16_FEB_83_0143(undefined4 *param_1)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  int iVar4;
  undefined4 *puVar5;
  undefined1 *puVar6;
  undefined1 *puVar7;
  undefined2 uVar8;
  undefined2 unaff_SS;
  undefined1 local_8 [4];
  
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  puVar5 = (undefined4 *)param_1;
  if (*(uint *)((int)puVar5 + 10) <= *(uint *)(puVar5 + 2)) {
    if (*(uint *)((int)puVar5 + 0x12) < *(uint *)(puVar5 + 2) + *(int *)(puVar5 + 4)) {
      return 0xfe71;
    }
    iVar4 = SYSL_0087(0,(*(int *)(puVar5 + 2) + *(int *)(puVar5 + 4)) * *(int *)((int)puVar5 + 6),0,
                      local_8,unaff_SS);
    if (iVar4 != 2) {
      return 0xfe87;
    }
    if ((int)((ulong)*param_1 >> 0x10) != 0 || (int)*param_1 != 0) {
      puVar3 = (undefined1 *)*param_1;
      puVar6 = (undefined1 *)puVar3;
      puVar7 = local_8._0_2_;
      for (iVar4 = *(int *)((int)puVar5 + 10) * *(int *)((int)puVar5 + 6); iVar4 != 0;
          iVar4 = iVar4 + -1) {
        puVar2 = puVar7;
        puVar7 = puVar7 + 1;
        puVar1 = puVar6;
        puVar6 = puVar6 + 1;
        *puVar2 = *puVar1;
      }
      iVar4 = SYSL_0090((int)*param_1,(int)((ulong)*param_1 >> 0x10));
      if (iVar4 != 2) {
        SYSL_0090(local_8._0_2_,local_8._2_2_);
        return 0xfeca;
      }
    }
    *(int *)((int)puVar5 + 10) = *(int *)(puVar5 + 2) + *(int *)(puVar5 + 4);
    *(undefined1 **)param_1 = local_8._0_2_;
    *(undefined2 *)((int)puVar5 + 2) = local_8._2_2_;
  }
  return 2;
}


// ---- DEBLKU_16_FEB_83_0217 @ 000b:0217

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int __stdcall16far
DEBLKU_16_FEB_83_0217(undefined1 param_1,byte param_2,undefined1 *param_3,undefined4 param_4)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  int iVar3;
  int iVar4;
  uint uVar5;
  int iVar6;
  undefined1 *puVar7;
  undefined1 *puVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  
  if (param_2 == 0) {
    iVar4 = -0x178;
  }
  else {
    uVar9 = (undefined2)((ulong)param_4 >> 0x10);
    iVar6 = (int)param_4;
    iVar4 = DEBLKU_16_FEB_83_0143(iVar6 + 0xb0,uVar9,iVar6,uVar9);
    if (iVar4 == 2) {
      uVar10 = (undefined2)((ulong)*(undefined4 *)(iVar6 + 0xb0) >> 0x10);
      iVar3 = (int)*(undefined4 *)(iVar6 + 0xb0);
      iVar4 = *(int *)(iVar6 + 0xb8) * 0x15;
      *(undefined1 *)(iVar3 + iVar4) = param_1;
      *(byte *)(iVar3 + iVar4 + 1) = param_2;
      puVar8 = (undefined1 *)(iVar3 + iVar4 + 2);
      puVar7 = (undefined1 *)param_3;
      for (uVar5 = (uint)param_2; uVar5 != 0; uVar5 = uVar5 - 1) {
        puVar2 = puVar8;
        puVar8 = puVar8 + 1;
        puVar1 = puVar7;
        puVar7 = puVar7 + 1;
        *puVar2 = *puVar1;
      }
      *(int *)(iVar6 + 0xb8) = *(int *)(iVar6 + 0xb8) + 1;
      iVar4 = 2;
    }
  }
  return iVar4;
}


// ---- DEBLKU_16_FEB_83_0323 @ 000b:0323

int __stdcall16far DEBLKU_16_FEB_83_0323(undefined4 param_1,undefined4 param_2)

{
  char cVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  undefined1 local_39 [25];
  undefined1 local_20 [20];
  int local_c;
  undefined2 local_a;
  undefined4 *local_8;
  
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  local_8 = (undefined4 *)*(undefined4 *)(iVar2 + 0x1a);
  local_a = 0x14;
  DEEX02_12_JUL_83_0002
            (&local_a,unaff_SS,local_20,unaff_SS,(int)param_1,(int)((ulong)param_1 >> 0x10));
  cVar1 = switchD_000b:0703::caseD_d8(local_a,local_20,unaff_SS);
  if (cVar1 == -1) {
    local_c = -0x1d5;
  }
  else {
    local_c = DEBLKU_16_FEB_83_003b(local_39,unaff_SS,local_a,local_20,unaff_SS,iVar2,uVar3);
    if (local_c == 2) {
      local_c = FILEL_00b4(0xeee,local_39,unaff_SS,(int)*local_8,(int)((ulong)*local_8 >> 0x10));
      if (local_c == -300) {
        local_c = -0x17b;
      }
      else if (local_c == 2) {
        local_c = DEBLKU_16_FEB_83_0217
                            (CONCAT11((char)((uint)local_20 >> 8),1),local_a,local_20,unaff_SS,iVar2
                             ,uVar3);
      }
      else {
        local_c = -0x134;
      }
    }
  }
  return local_c;
}


// ---- DEBLKU_16_FEB_83_03d5 @ 000b:03d5

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int __stdcall16far DEBLKU_16_FEB_83_03d5(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  char *pcVar1;
  char *pcVar2;
  char cVar3;
  undefined2 uVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  char *pcVar8;
  char *pcVar9;
  undefined2 uVar10;
  undefined2 unaff_SS;
  bool bVar11;
  undefined1 local_68 [5];
  undefined1 local_63 [20];
  undefined1 local_4f [25];
  char local_36 [20];
  char local_22 [20];
  int local_e;
  int local_c;
  int local_a;
  undefined4 *local_8;
  
  uVar10 = (undefined2)((ulong)param_3 >> 0x10);
  iVar7 = (int)param_3;
  local_8 = (undefined4 *)*(undefined4 *)(iVar7 + 0x1a);
  local_a = 0x14;
  DEEX02_12_JUL_83_0002
            (&local_a,unaff_SS,local_22,unaff_SS,(int)param_2,(int)((ulong)param_2 >> 0x10));
  local_e = DEBLKU_16_FEB_83_003b(local_4f,unaff_SS,local_a,local_22,unaff_SS,iVar7,uVar10);
  if (local_e == 2) {
    local_c = 0x14;
    DEEX02_12_JUL_83_0002
              (&local_c,unaff_SS,local_36,unaff_SS,(int)param_1,(int)((ulong)param_1 >> 0x10));
    cVar3 = switchD_000b:0703::caseD_d8(local_c,local_36,unaff_SS);
    if (cVar3 == -1) {
      local_e = -0x1d5;
    }
    else {
      local_e = DEBLKU_16_FEB_83_003b(local_68,unaff_SS,local_c,local_36,unaff_SS,iVar7,uVar10);
      if (local_e == 2) {
        if (local_a == local_c) {
          pcVar8 = local_22;
          pcVar9 = local_36;
          bVar11 = true;
          iVar5 = local_a;
          do {
            iVar6 = iVar5;
            iVar5 = iVar6;
            if (iVar6 == 0) goto LAB_000b_0492;
            do {
              if (iVar5 == 0) break;
              iVar5 = iVar5 + -1;
              pcVar2 = pcVar9;
              pcVar9 = pcVar9 + 1;
              pcVar1 = pcVar8;
              pcVar8 = pcVar8 + 1;
              bVar11 = *pcVar1 == *pcVar2;
            } while (bVar11);
          } while (bVar11);
          iVar6 = iVar6 - iVar5;
LAB_000b_0492:
          if (iVar6 == 0) {
            return 2;
          }
        }
        local_e = DEBLKU_16_FEB_83_00d1(local_4f,unaff_SS,iVar7,uVar10);
        if (local_e == -0x17a) {
          iVar5 = FILEL_00b4(0xeee,local_4f,unaff_SS,(int)*local_8,(int)((ulong)*local_8 >> 0x10));
          if (iVar5 != 2) {
            return -0x134;
          }
          pcVar8 = local_22;
          uVar4 = CONCAT11((char)((uint)pcVar8 >> 8),1);
          iVar5 = local_a;
        }
        else {
          if (local_e == -0x17b) {
            return -0x17b;
          }
          local_e = FILEL_00ea(local_63,unaff_SS,local_4f,unaff_SS,(int)*local_8,
                               (int)((ulong)*local_8 >> 0x10));
          if (local_e != 2) {
            return -0x17b;
          }
          iVar5 = DEBLKU_16_FEB_83_0217
                            (CONCAT11((char)((uint)local_22 >> 8),2),local_a,local_22,unaff_SS,iVar7
                             ,uVar10);
          if (iVar5 != 2) {
            return iVar5;
          }
          pcVar8 = local_36;
          uVar4 = CONCAT11((char)((uint)pcVar8 >> 8),2);
          iVar5 = local_c;
        }
        local_e = 2;
        local_e = DEBLKU_16_FEB_83_0217(uVar4,iVar5,pcVar8,unaff_SS,iVar7,uVar10);
      }
    }
  }
  return local_e;
}


// ---- DEBLKU_16_FEB_83_0551 @ 000b:0551

int __stdcall16far DEBLKU_16_FEB_83_0551(void)

{
  int iVar1;
  
  DEEX05_09_MAY_84_0002();
  iVar1 = DEBLKU_16_FEB_83_003b();
  if (iVar1 == 2) {
    iVar1 = DEBLKU_16_FEB_83_00d1();
    if (iVar1 == -0x17a) {
      iVar1 = 2;
    }
    else if (iVar1 == -0x17c) {
      iVar1 = FILEL_00d8();
      if (iVar1 == 2) {
        iVar1 = DEBLKU_16_FEB_83_0217();
      }
      else {
        iVar1 = -0x177;
      }
    }
  }
  return iVar1;
}


// ---- DEBLKU_16_FEB_83_060e @ 000b:060e

undefined2 __stdcall16far DEBLKU_16_FEB_83_060e(undefined4 param_1)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  int iVar4;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  *(undefined2 *)(iVar2 + 0xb8) = 0;
  *(undefined2 *)(iVar2 + 0xba) = 0;
  iVar4 = (int)((ulong)*(undefined4 *)(iVar2 + 0xb0) >> 0x10);
  iVar1 = (int)*(undefined4 *)(iVar2 + 0xb0);
  if (iVar4 != 0 || iVar1 != 0) {
    iVar1 = SYSL_0090(iVar1,iVar4);
    if (iVar1 != 2) {
      return 0xfeca;
    }
    *(undefined2 *)(iVar2 + 0xb0) = 0;
    *(undefined2 *)(iVar2 + 0xb2) = 0;
  }
  return 2;
}


// ---- DEBLKU_16_FEB_83_0672 @ 000b:0672

int __stdcall16far DEBLKU_16_FEB_83_0672(undefined4 param_1)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  undefined1 local_31 [25];
  int local_18;
  int local_16;
  undefined4 *local_14;
  int local_10;
  undefined2 uStack_e;
  int local_8;
  undefined2 uStack_6;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  local_14 = (undefined4 *)*(undefined4 *)(iVar2 + 0x1a);
  _local_8 = CONCAT22(uVar3,iVar2 + 0xb0);
  uStack_e = (undefined2)((ulong)*(undefined4 *)(iVar2 + 0xb0) >> 0x10);
  local_10 = (int)*(undefined4 *)(iVar2 + 0xb0);
  iVar1 = *(int *)(iVar2 + 0xb8);
  if (*(int *)(iVar2 + 0xb8) == 0) {
LAB_000b_0781:
    iVar1 = DEBLKU_16_FEB_83_060e(iVar2,uVar3);
    return iVar1;
  }
LAB_000b_06b8:
  while (local_16 = iVar1 + -1, -1 < local_16) {
    local_18 = DEBLKU_16_FEB_83_003b
                         (local_31,unaff_SS,*(undefined2 *)(local_10 + local_16 * 0x15 + 1),
                          local_10 + local_16 * 0x15 + 2,uStack_e,iVar2,uVar3);
    if (local_18 != 2) {
      return local_18;
    }
                    /* WARNING: Switch is manually overridden */
    switch(*(undefined1 *)(local_10 + local_16 * 0x15)) {
    case 0:
      local_18 = FILEL_00b4(0xeee,local_31,unaff_SS,(int)*local_14,(int)((ulong)*local_14 >> 0x10));
      break;
    case 1:
      goto switchD_000b_0703_caseD_1;
    case 2:
      local_16 = local_16 + -1;
      local_18 = FILEL_00ea(local_10 + local_16 * 0x15 + 1,uStack_e,local_31,unaff_SS,(int)*local_14
                            ,(int)((ulong)*local_14 >> 0x10));
    }
    iVar1 = local_16;
    if (local_18 != 2) {
      return -0x134;
    }
  }
  goto LAB_000b_0781;
switchD_000b_0703_caseD_1:
  local_18 = FILEL_00d8(local_31,unaff_SS,(int)*local_14,(int)((ulong)*local_14 >> 0x10));
  iVar1 = local_16;
  if (local_18 != 2) {
    return -0x177;
  }
  goto LAB_000b_06b8;
}


// ---- DEBLKU_16_FEB_83_0795 @ 000b:0795

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int __stdcall16far DEBLKU_16_FEB_83_0795(undefined4 param_1)

{
  char *pcVar1;
  char *pcVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  char *pcVar7;
  char *pcVar8;
  undefined2 uVar9;
  int iVar10;
  undefined2 uVar11;
  undefined2 unaff_SS;
  bool bVar12;
  byte local_4b;
  char local_4a [20];
  char local_36 [20];
  int local_22;
  undefined2 local_20;
  undefined2 uStack_1e;
  int local_1c;
  int iStack_1a;
  int local_18;
  int local_16;
  undefined4 local_14;
  undefined4 local_10;
  int local_c;
  undefined2 uStack_a;
  int local_8;
  undefined2 uStack_6;
  
  uVar9 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  local_8 = iVar5 + 0x9c;
  uStack_a = (undefined2)((ulong)*(undefined4 *)(iVar5 + 0x9c) >> 0x10);
  local_c = (int)*(undefined4 *)(iVar5 + 0x9c);
  bVar12 = true;
  uStack_6 = uVar9;
  if (*(int *)(iVar5 + 0xa4) == 0) goto LAB_000b_0836;
  local_4b = 0;
  do {
    if (*(int *)(local_8 + 8) - 1U < (uint)local_4b) {
      return 2;
    }
    iVar3 = (uint)local_4b * 0x10;
    local_10 = *(undefined4 *)(local_c + iVar3);
    iVar10 = (int)((ulong)local_10 >> 0x10);
    iVar4 = (int)local_10;
    local_14 = *(undefined4 *)(local_c + iVar3 + 8);
    iVar3 = (int)((ulong)local_14 >> 0x10);
    if (((iVar3 == 0 && (int)local_14 == 0) && (iVar3 = iVar10, iVar10 != 0 || iVar4 != 0)) &&
       (*(char *)(iVar4 + 5) == '\x01')) {
      DEFI07_31_OCT_83_0002(0xff,3,0,0,iVar4,iVar10);
      _local_1c = CONCAT22(iVar10,iVar4);
      bVar12 = *(char *)(iVar4 + 4) == '\x01';
LAB_000b_0836:
      if (bVar12) {
        return 2;
      }
      iVar3 = (int)((ulong)_local_1c >> 0x10);
      local_22 = DEBLKU_16_FEB_83_0323((int)_local_1c,iVar3,iVar5,uVar9);
      if (local_22 != 2) {
        return local_22;
      }
    }
    bVar12 = local_14._2_2_ == 0 && (int)local_14 == 0;
    iVar4 = 0;
    if (local_14._2_2_ != 0 || (int)local_14 != 0) {
      iVar3 = (int)((ulong)local_10 >> 0x10);
      iVar4 = (int)local_10;
      bVar12 = iVar3 == 0 && iVar4 == 0;
    }
    if ((!bVar12) && (*(char *)(iVar4 + 5) == '\x01')) {
      DEFI07_31_OCT_83_0002(0xff,3,0,0,iVar4,iVar3);
      _local_1c = CONCAT22(iVar3,iVar4);
      local_16 = 0x14;
      DEEX02_12_JUL_83_0002(&local_16,unaff_SS,local_36,unaff_SS,iVar4,iVar3);
      uVar11 = (undefined2)((ulong)local_14 >> 0x10);
      uVar6 = (undefined2)local_14;
      DEFI07_31_OCT_83_0002(0xff,3,0,0,uVar6,uVar11);
      _local_20 = CONCAT22(uVar11,uVar6);
      local_18 = 0x14;
      DEEX02_12_JUL_83_0002(&local_18,unaff_SS,local_4a,unaff_SS,uVar6,uVar11);
      if (local_16 == local_18) {
        pcVar7 = local_4a;
        pcVar8 = local_36;
        bVar12 = true;
        iVar4 = local_18;
        do {
          iVar3 = iVar4;
          iVar4 = iVar3;
          if (iVar3 == 0) goto LAB_000b_08f8;
          do {
            if (iVar4 == 0) break;
            iVar4 = iVar4 + -1;
            pcVar2 = pcVar8;
            pcVar8 = pcVar8 + 1;
            pcVar1 = pcVar7;
            pcVar7 = pcVar7 + 1;
            bVar12 = *pcVar1 == *pcVar2;
          } while (bVar12);
        } while (bVar12);
        iVar3 = iVar3 - iVar4;
LAB_000b_08f8:
        if (iVar3 == 0) goto LAB_000b_0939;
      }
      uVar6 = (undefined2)((ulong)_local_1c >> 0x10);
      if (*(char *)((int)_local_1c + 4) == '\x01') {
        local_22 = DEBLKU_16_FEB_83_0551((int)local_14,(int)((ulong)local_14 >> 0x10),iVar5,uVar9);
      }
      else {
        local_22 = DEBLKU_16_FEB_83_03d5
                             ((int)_local_1c,uVar6,(int)_local_20,(int)((ulong)_local_20 >> 0x10),
                              iVar5,uVar9);
      }
      if (local_22 != 2) {
        return local_22;
      }
    }
LAB_000b_0939:
    local_4b = local_4b + 1;
    if (local_4b == 0) {
      return 2;
    }
  } while( true );
}


