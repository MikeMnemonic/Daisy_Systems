// ---- DEWRUT_26_JUN_84_0002 @ 00b1:0002

undefined1 __stdcall16far DEWRUT_26_JUN_84_0002(undefined2 *param_1,undefined2 *param_2)

{
  byte bVar1;
  
  bVar1 = DEOB06_12_JUL_83_0002
                    (((undefined2 *)param_1)[1],*param_1,((undefined2 *)param_2)[1],*param_2);
  if (bVar1 < 4) {
                    /* WARNING: Switch is manually overridden */
    switch(bVar1) {
    case 2:
      return 0;
    }
  }
  return 2;
}


// ---- DEWRUT_26_JUN_84_004d @ 00b1:004d

byte __stdcall16far
DEWRUT_26_JUN_84_004d
          (int *param_1,int *param_2,int *param_3,undefined2 param_4,undefined2 param_5,
          undefined2 param_6,undefined2 param_7,byte *param_8)

{
  int iVar1;
  int iVar2;
  int iVar3;
  byte *pbVar4;
  byte *pbVar5;
  byte *pbVar6;
  undefined2 uVar7;
  byte bVar8;
  int iVar9;
  byte local_12;
  byte local_11;
  undefined4 local_8;
  
  uVar7 = (undefined2)((ulong)param_8 >> 0x10);
  pbVar4 = (byte *)param_8;
  pbVar5 = pbVar4;
  UTARI2_0002(0xe,pbVar4,uVar7);
  pbVar6 = pbVar5;
  UTARI2_0002(4,pbVar5,uVar7);
  local_8 = (byte *)CONCAT22(uVar7,pbVar6);
  *param_2 = *(int *)(pbVar4 + 10);
  *param_1 = *(int *)(pbVar4 + 0xc);
  UTARI2_0002(*(int *)(pbVar5 + 1) + -1,pbVar5,uVar7);
  *param_3 = 0;
  if (pbVar6 < pbVar5) {
    while ((byte *)local_8 < pbVar5) {
      if (3 < *local_8) {
        return 0;
      }
      local_11 = *local_8;
      uVar7 = (undefined2)((ulong)local_8 >> 0x10);
                    /* WARNING: Switch is manually overridden */
      switch(local_11) {
      case 0:
        local_12 = DEFI20_14_JUL_83_0002
                             (param_4,param_5,*(int *)((byte *)local_8 + 1) + 1,1,*param_1,*param_2)
        ;
        *param_2 = *param_2 + *(int *)((byte *)local_8 + 1);
        break;
      case 1:
        iVar9 = *(int *)((byte *)local_8 + 1);
        iVar1 = *param_2 - iVar9;
        *param_2 = iVar1;
        iVar2 = *param_1;
        iVar3 = 1;
        iVar9 = iVar9 + 1;
        goto LAB_00b1_0193;
      case 2:
        local_12 = DEFI20_14_JUL_83_0002
                             (param_4,param_5,1,*(int *)((byte *)local_8 + 1) + 1,*param_1,*param_2)
        ;
        *param_1 = *param_1 + *(int *)((byte *)local_8 + 1);
        break;
      case 3:
        iVar3 = *(int *)((byte *)local_8 + 1);
        iVar2 = *param_1 - iVar3;
        *param_1 = iVar2;
        iVar1 = *param_2;
        iVar3 = iVar3 + 1;
        iVar9 = 1;
LAB_00b1_0193:
        bVar8 = 0;
        local_12 = DEFI20_14_JUL_83_0002(param_4,param_5,iVar9,iVar3,iVar2,iVar1);
        goto LAB_00b1_01a1;
      }
      bVar8 = 0;
LAB_00b1_01a1:
      if ((((uint)bVar8 << 7 | (uint)local_12 << 8) & 0x100) != 0) {
        return local_12;
      }
      *param_3 = *param_3 + 1;
      UTARI2_0002(4,(byte *)local_8,uVar7);
      local_8 = (byte *)CONCAT22(uVar7,(byte *)local_8);
    }
                    /* WARNING: Switch is manually overridden */
    switch(local_11) {
    case 0:
      *param_2 = *param_2 + -1;
      break;
    case 1:
      *param_2 = *param_2 + 1;
      break;
    case 2:
      *param_1 = *param_1 + -1;
      break;
    case 3:
      *param_1 = *param_1 + 1;
    }
  }
  return 0;
}


// ---- DEWRUT_26_JUN_84_0218 @ 00b1:0218

undefined2 __stdcall16far
DEWRUT_26_JUN_84_0218
          (int param_1,int param_2,int param_3,int param_4,undefined4 param_5,byte param_6)

{
  int iVar1;
  undefined2 uVar2;
  int iVar3;
  
  if (3 < param_6) {
    return 0xfe51;
  }
                    /* WARNING: Switch is manually overridden */
  switch(param_6) {
  case 0:
    iVar3 = 1;
    iVar1 = param_4 - param_2;
    param_1 = param_3;
    param_2 = param_4;
    if (iVar1 < 0) {
      iVar1 = -iVar1;
    }
    goto LAB_00b1_02ae;
  case 1:
    iVar3 = 1;
    iVar1 = param_4 - param_2;
    if (iVar1 < 0) {
      iVar1 = -iVar1;
    }
    goto LAB_00b1_02ae;
  case 2:
    iVar3 = param_3 - param_1;
    param_1 = param_3;
    param_2 = param_4;
    if (iVar3 < 0) {
      iVar3 = -iVar3;
    }
    break;
  case 3:
    iVar3 = param_3 - param_1;
    if (iVar3 < 0) {
      iVar3 = -iVar3;
    }
  }
  iVar1 = 1;
LAB_00b1_02ae:
  uVar2 = DEHK06_17_FEB_84_004e
                    (iVar1,iVar3,param_1,param_2,(int)param_5,(int)((ulong)param_5 >> 0x10));
  return uVar2;
}


// ---- DEWRUT_26_JUN_84_02b8 @ 00b1:02b8

int __stdcall16far
DEWRUT_26_JUN_84_02b8
          (int param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,undefined2 param_5,
          undefined1 *param_6,undefined4 param_7)

{
  undefined2 uVar1;
  int iVar2;
  undefined1 *puVar3;
  undefined2 uVar4;
  
  uVar4 = (undefined2)((ulong)param_6 >> 0x10);
  puVar3 = (undefined1 *)param_6;
  UTARI2_0002(0x12,puVar3,uVar4);
  uVar1 = DEOB06_12_JUL_83_0002(param_2,param_3,param_4,param_5);
  iVar2 = DEWRUT_26_JUN_84_0218
                    (param_2,param_3,param_4,param_5,(int)param_7,(int)((ulong)param_7 >> 0x10),
                     uVar1);
  if (-1 < iVar2) {
    iVar2 = (param_1 + 1) * 4;
    *(int *)(puVar3 + 1) = iVar2 + 0x13;
    *(int *)(puVar3 + 0xf) = iVar2 + 5;
    UTARI2_0002(iVar2 + 0x12,puVar3,uVar4);
    *puVar3 = 4;
    iVar2 = 2;
  }
  return iVar2;
}


// ---- DEWRUT_26_JUN_84_0345 @ 00b1:0345

uint __stdcall16far
DEWRUT_26_JUN_84_0345
          (int param_1,int param_2,int param_3,int param_4,int param_5,byte *param_6,
          undefined4 param_7,undefined4 param_8)

{
  int *piVar1;
  byte bVar2;
  undefined1 uVar3;
  int iVar4;
  uint uVar5;
  int iVar6;
  int iVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined1 local_10;
  undefined1 local_f [11];
  
  uVar8 = (undefined2)((ulong)param_8 >> 0x10);
  iVar6 = (int)param_8;
  iVar7 = iVar6;
  UTARI2_0002(0x12,iVar6,uVar8);
  uVar9 = (undefined2)((ulong)param_7 >> 0x10);
  local_f._1_2_ =
       DEWRUT_26_JUN_84_02b8(param_5,param_1,param_2,param_3,param_4,iVar6,uVar8,(int)param_7,uVar9)
  ;
  if (0x7fff < (uint)local_f._1_2_) {
    return local_f._1_2_;
  }
  bVar2 = DEOB06_12_JUL_83_0002(param_1,param_2,param_3,param_4);
  local_f[0] = bVar2;
  if ((bVar2 < 4) && (*param_6 < 4)) {
    *(byte *)(iVar7 + param_5 * 4) = bVar2;
    if ((bVar2 == 1) || (bVar2 == 0)) {
      iVar4 = param_4 - param_2;
      if (iVar4 < 0) {
        iVar4 = -iVar4;
      }
      *(int *)(iVar7 + param_5 * 4 + 1) = iVar4 + 1;
      local_10 = 3;
    }
    else {
      local_10 = 6;
      iVar4 = param_3 - param_1;
      if (iVar4 < 0) {
        iVar4 = -iVar4;
      }
      *(int *)(iVar7 + param_5 * 4 + 1) = iVar4 + 1;
    }
    if (*(int *)(iVar7 + param_5 * 4 + 1) != 1) {
      if (param_5 == 0) {
        *(undefined1 *)(iVar7 + 3) = local_10;
      }
      else {
        uVar3 = DEWR10_20_JAN_84_0002(0x196,local_f._0_2_,*(undefined2 *)param_6);
        *(undefined1 *)(iVar7 + param_5 * 4 + 3) = uVar3;
        piVar1 = (int *)(iVar7 + (param_5 + -1) * 4 + 1);
        *piVar1 = *piVar1 + -1;
      }
      *param_6 = bVar2;
      return 2;
    }
    if (param_5 != 0) {
      uVar5 = DEWRUT_26_JUN_84_02b8
                        (param_5 + -1,param_1,param_2,param_3,param_4,iVar6,uVar8,(int)param_7,uVar9
                        );
      return uVar5;
    }
  }
  return 0xfe51;
}


// ---- DEWRUT_26_JUN_84_049d @ 00b1:049d

void __stdcall16far
DEWRUT_26_JUN_84_049d
          (int *param_1,int *param_2,int *param_3,int *param_4,int param_5,int param_6,char *param_7
          ,undefined4 param_8)

{
  char cVar1;
  int iVar2;
  int iVar3;
  char *pcVar4;
  undefined2 uVar5;
  int iVar6;
  
  *param_4 = param_6;
  *param_2 = param_6;
  *param_3 = param_5;
  *param_1 = param_5;
  while (*param_7 != '\x04') {
    pcVar4 = (char *)param_7;
    uVar5 = (undefined2)((ulong)param_7 >> 0x10);
                    /* WARNING: Switch is manually overridden */
    switch(*param_7) {
    case '\0':
      param_6 = param_6 + *(int *)(pcVar4 + 1);
      break;
    case '\x01':
      param_6 = param_6 - *(int *)(pcVar4 + 1);
      break;
    case '\x02':
      param_5 = param_5 + *(int *)(pcVar4 + 1);
      break;
    case '\x03':
      param_5 = param_5 - *(int *)(pcVar4 + 1);
    }
    cVar1 = *param_7;
    UTARI2_0002(4,pcVar4,uVar5);
    param_7 = (char *)CONCAT22(uVar5,pcVar4);
    if (*pcVar4 == '\x04') {
                    /* WARNING: Switch is manually overridden */
      switch(cVar1) {
      case '\0':
        param_6 = param_6 + -1;
        break;
      case '\x01':
        param_6 = param_6 + 1;
        break;
      case '\x02':
        param_5 = param_5 + -1;
        break;
      case '\x03':
        param_5 = param_5 + 1;
      }
    }
    iVar2 = UTARI2_0240(param_6,*param_4);
    *param_4 = iVar2;
    iVar2 = UTARI2_0259(param_6,*param_2);
    *param_2 = iVar2;
    iVar2 = UTARI2_0259(param_5,*param_1);
    *param_1 = iVar2;
    iVar2 = UTARI2_0240(param_5,*param_3);
    *param_3 = iVar2;
  }
  iVar6 = (int)((ulong)param_8 >> 0x10);
  iVar2 = (int)param_8;
  if (iVar6 != 0 || iVar2 != 0) {
    iVar3 = UTARI2_0240(*(undefined2 *)(iVar2 + 8),*param_4);
    *param_4 = iVar3;
    iVar3 = UTARI2_0259(*(int *)(iVar2 + 8) + *(int *)(iVar2 + 0xe),*param_2);
    *param_2 = iVar3;
    iVar3 = UTARI2_0240(*(undefined2 *)(iVar2 + 10),*param_3);
    *param_3 = iVar3;
    iVar2 = UTARI2_0259(*(int *)(iVar2 + 10) + *(int *)(iVar2 + 0xc),*param_1);
    *param_1 = iVar2;
  }
  return;
}


// ---- DEWRUT_26_JUN_84_0626 @ 00b1:0626

void __stdcall16far DEWRUT_26_JUN_84_0626(void)

{
  undefined4 uVar1;
  undefined1 *puVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined1 *in_stack_0000000c;
  undefined4 in_stack_00000010;
  
  uVar3 = (undefined2)((ulong)in_stack_00000010 >> 0x10);
  uVar1 = *(undefined4 *)((int)in_stack_00000010 + 2);
  *in_stack_0000000c = 4;
  puVar2 = (undefined1 *)in_stack_0000000c;
  uVar4 = (undefined2)((ulong)in_stack_0000000c >> 0x10);
  if (*(char *)((int)uVar1 + 3) == '\0') {
    puVar2[5] = 3;
  }
  else {
    puVar2[5] = 4;
  }
  DEFR12_12_JUL_83_0002(puVar2 + 8,uVar4,puVar2,uVar4,(int)in_stack_00000010,uVar3);
  return;
}


// ---- DEWRUT_26_JUN_84_0682 @ 00b1:0682

int __stdcall16far DEWRUT_26_JUN_84_0682(undefined4 param_1,undefined4 param_2)

{
  int iVar1;
  undefined1 uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  int local_a;
  int local_6;
  
  iVar1 = 0;
  local_a = 0;
  local_6 = 0;
  while( true ) {
    uVar4 = (undefined2)((ulong)param_2 >> 0x10);
    uVar3 = (undefined2)param_2;
    uVar2 = (undefined1)((uint)iVar1 >> 8);
    DEFI07_31_OCT_83_0002(CONCAT11(uVar2,0xff),CONCAT11(uVar2,1),local_a,0,uVar3,uVar4);
    if (local_a == 0) {
      return 0;
    }
    iVar1 = (int)param_1;
    if ((int)((ulong)param_1 >> 0x10) == 0 && iVar1 == local_a) break;
    local_6 = local_6 + 1;
  }
  DEFI07_31_OCT_83_0002(0xff,6,0,0,uVar3,uVar4);
  UTARI2_0002(0x12,uVar3,uVar4);
  return local_6 * 0xe;
}


// ---- FUN_00b1_071b @ 00b1:071b

uint FUN_00b1_071b(uint *param_1,undefined4 param_2)

{
  uint in_AX;
  uint uVar1;
  int iVar2;
  uint *puVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  puVar3 = (uint *)param_1;
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  if (*(char *)(iVar2 + 0x1d) == '\x01') {
    in_AX = puVar3[1];
    if (in_AX != *(uint *)(iVar2 + 0x1b)) goto LAB_00b1_0745;
    in_AX = *param_1;
    if (in_AX <= *(uint *)(iVar2 + 0x19)) goto LAB_00b1_0745;
LAB_00b1_07ba:
    uVar1 = CONCAT11((char)(in_AX >> 8),0xff);
  }
  else {
LAB_00b1_0745:
    if (*(char *)(iVar2 + 0x1d) == '\0') {
      in_AX = puVar3[1];
      if (in_AX == *(uint *)(iVar2 + 0x1b)) {
        in_AX = *param_1;
        if (in_AX < *(uint *)(iVar2 + 0x19)) goto LAB_00b1_07ba;
      }
    }
    if (*(char *)(iVar2 + 0x1d) == '\x02') {
      in_AX = *param_1;
      if (in_AX == *(uint *)(iVar2 + 0x19)) {
        in_AX = puVar3[1];
        if (in_AX < *(uint *)(iVar2 + 0x1b)) goto LAB_00b1_07ba;
      }
    }
    if (*(char *)(iVar2 + 0x1d) == '\x03') {
      in_AX = *param_1;
      if (in_AX == *(uint *)(iVar2 + 0x19)) {
        in_AX = puVar3[1];
        if (*(uint *)(iVar2 + 0x1b) < in_AX) goto LAB_00b1_07ba;
      }
    }
    uVar1 = in_AX & 0xff00;
  }
  return uVar1;
}


// ---- FUN_00b1_07c4 @ 00b1:07c4

undefined2
FUN_00b1_07c4(undefined2 *param_1,undefined2 *param_2,undefined4 *param_3,undefined4 param_4)

{
  int *piVar1;
  undefined2 uVar2;
  uint uVar3;
  undefined1 uVar4;
  undefined1 *puVar5;
  int iVar6;
  undefined4 *puVar7;
  undefined4 *puVar8;
  undefined2 *puVar9;
  undefined1 *puVar10;
  undefined2 *puVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  byte bVar15;
  undefined2 uVar16;
  undefined4 local_a;
  
  uVar4 = 0;
  puVar7 = (undefined4 *)param_3;
  uVar12 = (undefined2)((ulong)*param_3 >> 0x10);
  puVar5 = (undefined1 *)(undefined1 *)*param_3;
  puVar8 = puVar7;
  UTARI2_0002(0x12,puVar5,uVar12);
  uVar13 = (undefined2)((ulong)param_3 >> 0x10);
  uVar3 = CONCAT11(uVar4,*(undefined1 *)((int)puVar7 + 0x11));
  puVar11 = (undefined2 *)param_1;
  uVar16 = (undefined2)((ulong)param_1 >> 0x10);
  puVar9 = (undefined2 *)param_2;
  uVar14 = (undefined2)((ulong)param_2 >> 0x10);
  if (((uVar3 >> 1 | uVar3 << 8) & 0x100) == 0) {
    *(undefined2 *)((int)puVar7 + 0x19) = *param_1;
    *(undefined2 *)((int)puVar7 + 0x1b) = puVar11[1];
    uVar4 = DEWRUT_26_JUN_84_0002(puVar9,uVar14,puVar11,uVar16);
    *(undefined1 *)((int)puVar7 + 0x1d) = uVar4;
    *(undefined2 *)((int)puVar7 + 0x1e) = 0;
  }
  else {
    bVar15 = 0;
    *(undefined1 *)((int)puVar7 + 0x1d) =
         *(undefined1 *)(puVar8 + *(int *)((int)puVar7 + 0x1e) + -1);
    iVar6 = FUN_00b1_071b(puVar9,uVar14,puVar7,uVar13);
    if ((((uint)bVar15 << 7 | iVar6 << 8) & 0x100) != 0) {
      piVar1 = (int *)((int)puVar7 + 0x1e);
      *piVar1 = *piVar1 + -1;
      if (*piVar1 == 0) {
        *(undefined2 *)((int)puVar7 + 0x19) = *param_1;
        *(undefined2 *)((int)puVar7 + 0x1b) = puVar11[1];
        uVar4 = DEWRUT_26_JUN_84_0002(puVar9,uVar14,puVar11,uVar16);
      }
      else {
        uVar16 = 0xffff;
        puVar10 = puVar5;
        UTARI2_0002(*(undefined2 *)(puVar5 + 1),puVar5,uVar12);
        FUN_00b1_098d(puVar10,uVar12,uVar16);
        uVar16 = *(undefined2 *)(puVar5 + 1);
        uVar2 = *(undefined2 *)(puVar5 + 0xf);
        iVar6 = *(int *)((int)puVar7 + 0x1e) * 4;
        *(int *)(puVar5 + 1) = iVar6 + 0x13;
        *(int *)(puVar5 + 0xf) = iVar6 + 5;
        puVar10 = puVar5;
        UTARI2_0002(iVar6 + 0x12,puVar5,uVar12);
        local_a = (undefined1 *)CONCAT22(uVar12,puVar10);
        uVar4 = *puVar10;
        *puVar10 = 4;
        bVar15 = 0;
        piVar1 = (int *)((int)puVar8 + (*(int *)((int)puVar7 + 0x1e) + -1) * 4 + 1);
        *piVar1 = *piVar1 + 1;
        iVar6 = DEWRUT_26_JUN_84_004d
                          ((int)puVar7 + 0x1b,uVar13,(int)puVar7 + 0x19,uVar13,(int)puVar7 + 0x1e,
                           uVar13,puVar9[1],*param_2,(int)param_4,(int)((ulong)param_4 >> 0x10),
                           puVar5,uVar12);
        if ((((uint)bVar15 << 7 | iVar6 << 8) & 0x100) != 0) {
          *(undefined2 *)(puVar5 + 1) = uVar16;
          *(undefined2 *)(puVar5 + 0xf) = uVar2;
          *local_a = uVar4;
          piVar1 = (int *)((int)puVar8 + (*(int *)((int)puVar7 + 0x1e) + -1) * 4 + 1);
          *piVar1 = *piVar1 + -1;
          return 0xfed9;
        }
        uVar4 = *(undefined1 *)(puVar8 + *(int *)((int)puVar7 + 0x1e) + -1);
      }
      *(undefined1 *)((int)puVar7 + 0x1d) = uVar4;
    }
  }
  return 2;
}


// ---- FUN_00b1_098d @ 00b1:098d

void FUN_00b1_098d(undefined1 *param_1,int param_2)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  int iVar3;
  undefined1 *puVar4;
  undefined1 *puVar5;
  undefined1 *puVar6;
  undefined2 uVar7;
  
  puVar5 = (undefined1 *)param_1;
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  if (param_2 < 0) {
    puVar4 = puVar5;
    UTARI2_0002(param_2 << 2,puVar5,uVar7);
    puVar6 = puVar5;
    for (iVar3 = 0x1c; iVar3 != 0; iVar3 = iVar3 + -1) {
      puVar2 = puVar4;
      puVar4 = puVar4 + 1;
      puVar1 = puVar6;
      puVar6 = puVar6 + 1;
      *puVar2 = *puVar1;
    }
  }
  if (0 < param_2) {
    puVar6 = puVar5;
    UTARI2_0002(param_2 << 2,puVar5,uVar7);
    puVar5 = puVar5 + 0x1b;
    puVar6 = puVar6 + 0x1b;
    for (iVar3 = 0x1c; iVar3 != 0; iVar3 = iVar3 + -1) {
      puVar2 = puVar6;
      puVar6 = puVar6 + -1;
      puVar1 = puVar5;
      puVar5 = puVar5 + -1;
      *puVar2 = *puVar1;
    }
  }
  return;
}


// ---- DEWRUT_26_JUN_84_09ee @ 00b1:09ee

int __stdcall16far
DEWRUT_26_JUN_84_09ee(undefined4 param_1,int *param_2,undefined4 *param_3,undefined4 param_4)

{
  int *piVar1;
  int iVar2;
  int iVar3;
  uint uVar4;
  undefined4 *puVar5;
  undefined4 *puVar6;
  undefined2 uVar7;
  int *piVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  
  puVar5 = (undefined4 *)param_3;
  uVar9 = (undefined2)((ulong)*param_3 >> 0x10);
  iVar2 = (int)*param_3;
  puVar6 = puVar5;
  UTARI2_0002(0x12,iVar2,uVar9);
  uVar10 = (undefined2)((ulong)param_4 >> 0x10);
  uVar7 = (undefined2)param_4;
  uVar11 = (undefined2)((ulong)param_3 >> 0x10);
  uVar12 = (undefined2)((ulong)param_2 >> 0x10);
  piVar8 = (int *)param_2;
  iVar3 = FUN_00b1_07c4((int)param_1,(int)((ulong)param_1 >> 0x10),piVar8,uVar12,puVar5,uVar11,uVar7
                        ,uVar10);
  if (-1 < iVar3) {
    if (((*(int *)((int)puVar5 + 0x1b) == piVar8[1]) && (*(int *)((int)puVar5 + 0x19) == *param_2))
       && (*(int *)((int)puVar5 + 0x1e) == 0)) {
      iVar3 = -0x276;
    }
    else {
      if ((*(int *)((int)puVar5 + 0x1b) == piVar8[1]) || (*(int *)((int)puVar5 + 0x19) == *param_2))
      {
        if (((*(int *)((int)puVar5 + 0x1b) == piVar8[1]) && (*(int *)((int)puVar5 + 0x1e) != 0)) &&
           ((*(char *)((int)puVar5 + 0x1d) == '\x01' || (*(char *)((int)puVar5 + 0x1d) == '\0')))) {
          iVar2 = *(int *)((int)puVar5 + 0x19) - *param_2;
        }
        else {
          if ((*(int *)((int)puVar5 + 0x19) != *param_2) ||
             ((*(int *)((int)puVar5 + 0x1e) == 0 ||
              ((*(char *)((int)puVar5 + 0x1d) != '\x02' && (*(char *)((int)puVar5 + 0x1d) != '\x03')
               ))))) {
            uVar13 = 1;
            iVar3 = iVar2;
            UTARI2_0002(*(undefined2 *)(iVar2 + 1),iVar2,uVar9);
            FUN_00b1_098d(iVar3,uVar9,uVar13);
            iVar2 = DEWRUT_26_JUN_84_0345
                              (piVar8[1],*param_2,*(undefined2 *)((int)puVar5 + 0x1b),
                               *(undefined2 *)((int)puVar5 + 0x19),
                               *(undefined2 *)((int)puVar5 + 0x1e),(int)puVar5 + 0x1d,uVar11,uVar7,
                               uVar10,iVar2,uVar9);
            return iVar2;
          }
          iVar2 = *(int *)((int)puVar5 + 0x1b) - piVar8[1];
        }
        if (iVar2 < 0) {
          iVar2 = -iVar2;
        }
        piVar1 = (int *)((int)puVar6 + (*(int *)((int)puVar5 + 0x1e) + -1) * 4 + 1);
        *piVar1 = *piVar1 + iVar2;
      }
      else {
        uVar13 = 2;
        iVar3 = iVar2;
        UTARI2_0002(*(undefined2 *)(iVar2 + 1),iVar2,uVar9);
        FUN_00b1_098d(iVar3,uVar9,uVar13);
        if ((*(char *)((int)puVar5 + 0x1d) == '\x01') || (*(char *)((int)puVar5 + 0x1d) == '\0')) {
          iVar3 = DEWRUT_26_JUN_84_0345
                            (piVar8[1],*(undefined2 *)((int)puVar5 + 0x19),
                             *(undefined2 *)((int)puVar5 + 0x1b),*(undefined2 *)((int)puVar5 + 0x19)
                             ,*(undefined2 *)((int)puVar5 + 0x1e),(int)puVar5 + 0x1d,uVar11,uVar7,
                             uVar10,iVar2,uVar9);
          if (iVar3 < 0) {
            return iVar3;
          }
          uVar4 = DEWRUT_26_JUN_84_0345
                            (piVar8[1],*param_2,piVar8[1],*(undefined2 *)((int)puVar5 + 0x19),
                             *(int *)((int)puVar5 + 0x1e) + 1,(int)puVar5 + 0x1d,uVar11,uVar7,uVar10
                             ,iVar2,uVar9);
          if (0x7fff < uVar4) {
            DEHK07_31_OCT_83_0002(uVar4,uVar7,uVar10);
            *param_2 = *(int *)((int)puVar5 + 0x19);
          }
        }
        else {
          iVar3 = DEWRUT_26_JUN_84_0345
                            (*(undefined2 *)((int)puVar5 + 0x1b),*param_2,
                             *(undefined2 *)((int)puVar5 + 0x1b),*(undefined2 *)((int)puVar5 + 0x19)
                             ,*(undefined2 *)((int)puVar5 + 0x1e),(int)puVar5 + 0x1d,uVar11,uVar7,
                             uVar10,iVar2,uVar9);
          if (iVar3 < 0) {
            return iVar3;
          }
          uVar4 = DEWRUT_26_JUN_84_0345
                            (piVar8[1],*param_2,*(undefined2 *)((int)puVar5 + 0x1b),*param_2,
                             *(int *)((int)puVar5 + 0x1e) + 1,(int)puVar5 + 0x1d,uVar11,uVar7,uVar10
                             ,iVar2,uVar9);
          if (0x7fff < uVar4) {
            piVar8[1] = *(int *)((int)puVar5 + 0x1b);
            DEHK07_31_OCT_83_0002(uVar4,uVar7,uVar10);
          }
        }
      }
      iVar3 = 2;
    }
  }
  return iVar3;
}


// ---- FUN_00b1_0ca1 @ 00b1:0ca1

undefined2 FUN_00b1_0ca1(undefined4 param_1,uint *param_2,undefined4 *param_3,undefined4 param_4)

{
  uint uVar1;
  uint uVar2;
  undefined2 uVar3;
  uint uVar4;
  uint uVar5;
  int iVar6;
  undefined4 *puVar7;
  undefined4 *puVar8;
  undefined2 uVar9;
  uint *puVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  byte bVar16;
  uint local_a;
  undefined2 uVar15;
  
  puVar7 = (undefined4 *)param_3;
  uVar11 = (undefined2)((ulong)*param_3 >> 0x10);
  uVar3 = (undefined2)*param_3;
  puVar8 = puVar7;
  UTARI2_0002(0x12,uVar3,uVar11);
  uVar12 = (undefined2)((ulong)param_2 >> 0x10);
  puVar10 = (uint *)param_2;
  uVar1 = *param_2;
  uVar2 = puVar10[1];
  uVar13 = (undefined2)((ulong)param_3 >> 0x10);
  if (*(char *)(puVar8 + *(int *)((int)puVar7 + 0x1e)) == '\0') {
    iVar6 = *(int *)((int)puVar7 + 0x1e);
    uVar4 = (uVar1 - *(int *)((int)puVar8 + iVar6 * 4 + 1)) + 1 +
            *(int *)((int)puVar8 + (iVar6 + -2) * 4 + 1);
    if (*(char *)(puVar8 + iVar6 + -1) == '\x03') {
      local_a = uVar2 + *(int *)((int)puVar8 + (iVar6 + -1) * 4 + 1);
    }
    else {
      local_a = puVar10[1] - *(int *)((int)puVar8 + (*(int *)((int)puVar7 + 0x1e) + -1) * 4 + 1);
    }
    if (uVar4 < *param_2) {
      *param_2 = uVar4;
    }
    puVar10[1] = local_a;
  }
  if (*(char *)(puVar8 + *(int *)((int)puVar7 + 0x1e)) == '\x01') {
    iVar6 = *(int *)((int)puVar7 + 0x1e);
    uVar4 = (*param_2 + *(int *)((int)puVar8 + iVar6 * 4 + 1) + -1) -
            *(int *)((int)puVar8 + (iVar6 + -2) * 4 + 1);
    if (*(char *)(puVar8 + iVar6 + -1) == '\x03') {
      uVar5 = puVar10[1] + *(int *)((int)puVar8 + (iVar6 + -1) * 4 + 1);
    }
    else {
      uVar5 = puVar10[1] - *(int *)((int)puVar8 + (*(int *)((int)puVar7 + 0x1e) + -1) * 4 + 1);
    }
    if (*param_2 < uVar4) {
      *param_2 = uVar4;
    }
    puVar10[1] = uVar5;
  }
  if (*(char *)(puVar8 + *(int *)((int)puVar7 + 0x1e)) == '\x02') {
    iVar6 = *(int *)((int)puVar7 + 0x1e);
    uVar4 = (puVar10[1] - *(int *)((int)puVar8 + iVar6 * 4 + 1)) + 1 +
            *(int *)((int)puVar8 + (iVar6 + -2) * 4 + 1);
    if (*(char *)(puVar8 + iVar6 + -1) == '\x01') {
      uVar5 = *param_2 + *(int *)((int)puVar8 + (iVar6 + -1) * 4 + 1);
    }
    else {
      uVar5 = *param_2 - *(int *)((int)puVar8 + (*(int *)((int)puVar7 + 0x1e) + -1) * 4 + 1);
    }
    if (uVar4 < puVar10[1]) {
      puVar10[1] = uVar4;
    }
    *param_2 = uVar5;
  }
  if (*(char *)(puVar8 + *(int *)((int)puVar7 + 0x1e)) == '\x03') {
    iVar6 = *(int *)((int)puVar7 + 0x1e);
    uVar4 = (puVar10[1] + *(int *)((int)puVar8 + iVar6 * 4 + 1) + -1) -
            *(int *)((int)puVar8 + (iVar6 + -2) * 4 + 1);
    if (*(char *)(puVar8 + iVar6 + -1) == '\x01') {
      uVar5 = *param_2 + *(int *)((int)puVar8 + (iVar6 + -1) * 4 + 1);
    }
    else {
      uVar5 = *param_2 - *(int *)((int)puVar8 + (*(int *)((int)puVar7 + 0x1e) + -1) * 4 + 1);
    }
    if (puVar10[1] < uVar4) {
      puVar10[1] = uVar4;
    }
    *param_2 = uVar5;
  }
  bVar16 = 0;
  uVar9 = (undefined2)param_4;
  uVar14 = (undefined2)((ulong)param_4 >> 0x10);
  uVar15 = (undefined2)((ulong)param_1 >> 0x10);
  if (*(uint *)((int)puVar7 + 0x1e) < 3) {
    *(undefined1 *)((int)puVar7 + 0x11) = 0;
  }
  else {
    iVar6 = DEWRUT_26_JUN_84_004d
                      ((int)puVar7 + 0x1b,uVar13,(int)puVar7 + 0x19,uVar13,(int)puVar7 + 0x1e,uVar13
                       ,puVar10[1],*param_2,uVar9,uVar14,uVar3,uVar11);
    if ((((uint)bVar16 << 7 | iVar6 << 8) & 0x100) == 0) {
      return 0xfed9;
    }
    uVar4 = DEWRUT_26_JUN_84_1169((int)param_1,uVar15,puVar10,uVar12,puVar7,uVar13,uVar9,uVar14);
    if (0x7fff < uVar4) {
      return 0xfed9;
    }
  }
  bVar16 = 0;
  *param_2 = uVar1;
  puVar10[1] = uVar2;
  iVar6 = DEWRUT_26_JUN_84_004d
                    ((int)puVar7 + 0x1b,uVar13,(int)puVar7 + 0x19,uVar13,(int)puVar7 + 0x1e,uVar13,
                     uVar2,uVar1,uVar9,uVar14,uVar3,uVar11);
  if (((((uint)bVar16 << 7 | iVar6 << 8) & 0x100) != 0) &&
     ((*(byte *)((int)puVar7 + 0x11) & 1) != 0)) {
    return 0xfed9;
  }
  uVar3 = DEWRUT_26_JUN_84_09ee((int)param_1,uVar15,puVar10,uVar12,puVar7,uVar13,uVar9,uVar14);
  *(undefined1 *)((int)puVar7 + 0x11) = 0xff;
  return uVar3;
}


// ---- FUN_00b1_100f @ 00b1:100f

undefined2 FUN_00b1_100f(undefined4 param_1,undefined4 param_2,char *param_3,undefined4 param_4)

{
  undefined2 uVar1;
  char cVar2;
  char cVar3;
  int iVar4;
  undefined2 in_CX;
  undefined1 uVar5;
  char *pcVar6;
  char *pcVar7;
  int iVar8;
  int iVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined4 local_c;
  
  uVar5 = (undefined1)((uint)in_CX >> 8);
  pcVar6 = (char *)param_3;
  uVar10 = (undefined2)((ulong)*(undefined4 *)param_3 >> 0x10);
  iVar4 = (int)*(undefined4 *)param_3;
  pcVar7 = pcVar6;
  UTARI2_0002(0x12,iVar4,uVar10);
  local_c = (char *)CONCAT22(uVar10,pcVar7);
  uVar11 = (undefined2)((ulong)param_3 >> 0x10);
  iVar8 = *(int *)(pcVar6 + 0x1e) * 4;
  iVar9 = *(int *)(pcVar7 + iVar8 + 1);
  cVar3 = pcVar7[iVar8];
  if (*(int *)(pcVar6 + 0x1e) == 1) {
    *(int *)(pcVar7 + 5) = *(int *)(pcVar7 + 1) + 1;
    *(int *)(pcVar7 + 1) = iVar9 + -1;
    pcVar7[4] = *local_c;
    *local_c = cVar3;
    cVar2 = DEWR10_20_JAN_84_0002(0x1e2,*(undefined2 *)(pcVar7 + 4),CONCAT11(uVar5,cVar3));
    pcVar7[7] = cVar2;
    if ((cVar3 == '\0') || (cVar3 == '\x01')) {
      pcVar7[3] = '\x03';
    }
    else {
      pcVar7[3] = '\x06';
    }
    uVar11 = 2;
  }
  else {
    cVar3 = DEWR04_14_JUN_84_0002(*(undefined2 *)(pcVar7 + *(int *)(pcVar6 + 0x1e) * 4));
    uVar12 = (undefined2)((ulong)param_4 >> 0x10);
    if (cVar3 == pcVar7[(*(int *)(pcVar6 + 0x1e) + -2) * 4]) {
      uVar11 = FUN_00b1_0ca1((int)param_1,(int)((ulong)param_1 >> 0x10),(int)param_2,
                             (int)((ulong)param_2 >> 0x10),pcVar6,uVar11,(int)param_4,uVar12);
    }
    else {
      iVar9 = (*(int *)(pcVar6 + 0x1e) + -2) * 4;
      *(int *)(pcVar7 + iVar9 + 1) =
           *(int *)(pcVar7 + iVar9 + 1) + *(int *)(pcVar7 + *(int *)(pcVar6 + 0x1e) * 4 + 1) + -1;
      *(int *)(pcVar7 + (*(int *)(pcVar6 + 0x1e) + -1) * 4 + 1) =
           *(int *)(pcVar7 + (*(int *)(pcVar6 + 0x1e) + -1) * 4 + 1) + 1;
      uVar1 = *(undefined2 *)(iVar4 + 1);
      uVar11 = DEWRUT_26_JUN_84_02b8
                         (*(int *)(pcVar6 + 0x1e) + -1,1,1,0,0,iVar4,uVar10,(int)param_4,uVar12);
      uVar12 = 0xffff;
      UTARI2_0002(uVar1,iVar4,uVar10);
      FUN_00b1_098d(iVar4,uVar10,uVar12);
    }
  }
  return uVar11;
}


// ---- DEWRUT_26_JUN_84_1169 @ 00b1:1169

uint __stdcall16far
DEWRUT_26_JUN_84_1169(int *param_1,int *param_2,undefined4 *param_3,undefined4 param_4)

{
  int *piVar1;
  undefined2 uVar2;
  undefined1 uVar3;
  uint uVar4;
  int iVar5;
  undefined4 *puVar6;
  undefined4 *puVar7;
  int iVar8;
  int *piVar9;
  int *piVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  bool bVar16;
  int local_1c;
  int local_1a;
  int local_14;
  undefined4 *local_12;
  undefined2 uStack_10;
  int local_e;
  undefined2 uStack_c;
  int local_a;
  undefined2 local_8;
  uint local_6;
  undefined2 uVar14;
  undefined2 uVar15;
  
  puVar6 = (undefined4 *)param_3;
  uVar11 = (undefined2)((ulong)*param_3 >> 0x10);
  local_e = (int)*param_3;
  puVar7 = puVar6;
  uStack_c = uVar11;
  UTARI2_0002(0x12,local_e,uVar11);
  uVar2 = uStack_c;
  iVar8 = local_e;
  local_12 = puVar7;
  uStack_10 = uVar11;
  DELECT_09_MAY_84_06df(local_e,uStack_c);
  local_8 = uVar2;
  local_a = iVar8;
  DEWR08_20_JUL_83_0002(0x51,&local_1c);
  DEWR01_06_JUN_84_0002(local_e,uStack_c);
  uVar2 = uStack_c;
  uVar12 = (undefined2)((ulong)param_2 >> 0x10);
  piVar9 = (int *)param_2;
  uVar13 = (undefined2)((ulong)param_3 >> 0x10);
  uVar11 = (undefined2)param_4;
  uVar14 = (undefined2)((ulong)param_4 >> 0x10);
  piVar10 = (int *)param_1;
  uVar15 = (undefined2)((ulong)param_1 >> 0x10);
  if (((*param_2 == local_1c) && (piVar9[1] == local_1a)) && (*(int *)((int)puVar6 + 0x1e) != 0)) {
    uVar4 = FUN_00b1_100f(piVar10,uVar15,piVar9,uVar12,puVar6,uVar13,uVar11,uVar14);
    return uVar4;
  }
  local_1c = *param_1;
  local_1a = piVar10[1];
  bVar16 = false;
  if (local_1c == *param_2) {
    bVar16 = local_1a == piVar9[1];
  }
  if (bVar16) {
    local_14 = 0;
    *param_1 = *(int *)(local_e + 10);
    piVar10[1] = *(int *)(local_e + 0xc);
    for (; *(char *)(local_12 + local_14) != '\x04'; local_14 = local_14 + 1) {
                    /* WARNING: Switch is manually overridden */
      switch(*(char *)(local_12 + local_14)) {
      case '\0':
        *param_1 = *param_1 + *(int *)((int)local_12 + local_14 * 4 + 1);
        break;
      case '\x01':
        *param_1 = *param_1 - *(int *)((int)local_12 + local_14 * 4 + 1);
        break;
      case '\x02':
        piVar10[1] = piVar10[1] + *(int *)((int)local_12 + local_14 * 4 + 1);
        break;
      case '\x03':
        piVar10[1] = piVar10[1] - *(int *)((int)local_12 + local_14 * 4 + 1);
      }
    }
                    /* WARNING: Switch is manually overridden */
    switch(*(undefined1 *)(local_12 + local_14 + -1)) {
    case 0:
      *param_1 = *param_1 + -1;
      break;
    case 1:
      *param_1 = *param_1 + 1;
      break;
    case 2:
      piVar10[1] = piVar10[1] + -1;
      break;
    case 3:
      piVar10[1] = piVar10[1] + 1;
    }
    iVar8 = local_e;
    DELECT_09_MAY_84_06df(local_e,uStack_c);
    local_8 = uVar2;
    local_a = iVar8;
    local_6 = DELECT_09_MAY_84_0179(piVar10,uVar15,local_e,uStack_c,uVar11,uVar14);
    DEWR01_06_JUN_84_0002(local_e,uStack_c);
    if (local_6 < 0x8000) {
      *(byte *)((int)puVar6 + 0x13) = ~*(byte *)((int)puVar6 + 0x13);
      goto LAB_00b1_14c1;
    }
    goto LAB_00b1_149b;
  }
  for (local_14 = 0; *(char *)(local_12 + local_14) != '\x04'; local_14 = local_14 + 1) {
  }
  iVar8 = local_e;
  UTARI2_0002(*(undefined2 *)(local_e + 1),local_e,uStack_c);
  if (*(int *)((int)puVar6 + 0x1e) == 0) {
    *(int *)((int)puVar6 + 0x19) = *param_1;
    *(int *)((int)puVar6 + 0x1b) = piVar10[1];
    uVar3 = DEWRUT_26_JUN_84_0002(piVar9,uVar12,piVar10,uVar15);
    *(undefined1 *)((int)puVar6 + 0x1d) = uVar3;
    goto LAB_00b1_1463;
  }
  iVar5 = *(int *)((int)puVar6 + 0x1e);
  *(undefined1 *)((int)puVar6 + 0x1d) = *(undefined1 *)(local_12 + iVar5 + -1);
  if (3 < *(byte *)(local_12 + iVar5)) {
    return 0xfeda;
  }
                    /* WARNING: Switch is manually overridden */
  switch(*(byte *)(local_12 + iVar5)) {
  case 0:
    iVar5 = *(int *)((int)puVar6 + 0x19) -
            *(int *)((int)local_12 + *(int *)((int)puVar6 + 0x1e) * 4 + 1);
    break;
  case 1:
    iVar5 = *(int *)((int)puVar6 + 0x19) +
            *(int *)((int)local_12 + *(int *)((int)puVar6 + 0x1e) * 4 + 1);
    break;
  case 2:
    iVar5 = *(int *)((int)puVar6 + 0x1b) -
            *(int *)((int)local_12 + *(int *)((int)puVar6 + 0x1e) * 4 + 1);
    goto LAB_00b1_1456;
  case 3:
    iVar5 = *(int *)((int)puVar6 + 0x1b) +
            *(int *)((int)local_12 + *(int *)((int)puVar6 + 0x1e) * 4 + 1);
LAB_00b1_1456:
    if (iVar5 < 0) {
      iVar5 = -iVar5;
    }
    *(int *)((int)puVar6 + 0x1b) = iVar5;
    goto LAB_00b1_1463;
  }
  if (iVar5 < 0) {
    iVar5 = -iVar5;
  }
  *(int *)((int)puVar6 + 0x19) = iVar5;
LAB_00b1_1463:
  local_6 = DEWRUT_26_JUN_84_0345
                      (piVar9[1],*param_2,*(undefined2 *)((int)puVar6 + 0x1b),
                       *(undefined2 *)((int)puVar6 + 0x19),*(undefined2 *)((int)puVar6 + 0x1e),
                       (int)puVar6 + 0x1d,uVar13,uVar11,uVar14,local_e,uStack_c);
  if (local_6 < 0x8000) {
    FUN_00b1_098d(iVar8,uVar2,(*(int *)((int)puVar6 + 0x1e) - local_14) + 1);
LAB_00b1_14c1:
    if (*(int *)((int)puVar6 + 0x1e) != 0) {
      piVar1 = (int *)((int)local_12 + (*(int *)((int)puVar6 + 0x1e) + -1) * 4 + 1);
      *piVar1 = *piVar1 + 1;
    }
    local_6 = 2;
  }
  else {
LAB_00b1_149b:
    *param_1 = local_1c;
    piVar10[1] = local_1a;
  }
  return local_6;
}


