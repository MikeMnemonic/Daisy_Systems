// ---- caseD_de @ 00c9:0002

undefined2 switchD_00c9:01c2::caseD_de(uint *param_1)

{
  uint uVar1;
  uint uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 unaff_DS;
  
  *(undefined2 *)0xc = *(undefined2 *)*(undefined4 *)0x8;
  uVar4 = (undefined2)((ulong)*(undefined4 *)0x0 >> 0x10);
  iVar3 = (int)*(undefined4 *)0x0;
  uVar1 = (uint)(*(int *)(iVar3 + 0x26) - *(int *)(iVar3 + 0x22)) / *(uint *)(iVar3 + 0x18);
  *(uint *)0x10 = uVar1;
  uVar2 = *(uint *)((int)*(undefined4 *)0x8 + 4);
  if (uVar2 < uVar1) {
    *(uint *)0x10 = uVar2;
  }
  uVar2 = *(uint *)((int)*(undefined4 *)0x4 + 9);
  if (*(uint *)0x10 < uVar2) {
    iVar3 = uVar2 + *(int *)*(undefined4 *)0x8;
  }
  else {
    iVar3 = (*(int *)0x10 + *(int *)*(undefined4 *)0x8) - *(int *)((int)*(undefined4 *)0x4 + 9);
  }
  *(int *)0xe = iVar3;
  uVar2 = *(uint *)0xc;
  if (((int)uVar2 <= (int)*param_1) && (uVar2 = *(uint *)0xe, *param_1 <= uVar2)) {
    return 2;
  }
  *param_1 = uVar2;
  return 0xfef1;
}


// ---- FUN_00c9_0085 @ 00c9:0085

undefined2 FUN_00c9_0085(uint *param_1)

{
  uint uVar1;
  uint uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 unaff_DS;
  
  uVar4 = (undefined2)((ulong)*(undefined4 *)0x0 >> 0x10);
  iVar3 = (int)*(undefined4 *)0x0;
  uVar1 = (uint)(*(int *)(iVar3 + 0x28) - *(int *)(iVar3 + 0x24)) / *(uint *)(iVar3 + 0x18);
  *(uint *)0x16 = uVar1;
  uVar2 = *(uint *)((int)*(undefined4 *)0x8 + 6);
  if (uVar2 < uVar1) {
    *(uint *)0x16 = uVar2;
  }
  uVar2 = *(uint *)((int)*(undefined4 *)0x4 + 0xb);
  if (*(uint *)0x16 < uVar2) {
    iVar3 = uVar2 + *(int *)((int)*(undefined4 *)0x8 + 2);
  }
  else {
    iVar3 = *(int *)0x16 + *(int *)((int)*(undefined4 *)0x8 + 2);
  }
  *(int *)0x14 = iVar3 + -1;
  uVar2 = (*(int *)((int)*(undefined4 *)0x4 + 0xb) + *(int *)((int)*(undefined4 *)0x8 + 2)) - 1;
  *(uint *)0x12 = uVar2;
  if (((int)uVar2 <= (int)*param_1) && (uVar2 = *(uint *)0x14, *param_1 <= uVar2)) {
    return 2;
  }
  *param_1 = uVar2;
  return 0xfef1;
}


// ---- FUN_00c9_010a @ 00c9:010a

void FUN_00c9_010a(uint *param_1)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 unaff_DS;
  
  *param_1 = (uint)(*(byte *)((int)*(undefined4 *)0x4 + 0xd) & 0x1d);
  uVar3 = (undefined2)((ulong)*(undefined4 *)0x0 >> 0x10);
  iVar2 = (int)*(undefined4 *)0x0;
  iVar1 = *(int *)(iVar2 + 0x18);
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  ((uint *)param_1)[1] =
       (*(int *)((int)*(undefined4 *)0x4 + 0x21) - *(int *)*(undefined4 *)0x8) * iVar1 +
       *(int *)(iVar2 + 0x22);
  uVar3 = (undefined2)((ulong)*(undefined4 *)0x4 >> 0x10);
  iVar2 = (int)*(undefined4 *)0x4;
  ((uint *)param_1)[2] =
       (((*(int *)(iVar2 + 0x23) - *(int *)(iVar2 + 0xb)) + 1) -
       *(int *)((int)*(undefined4 *)0x8 + 2)) * iVar1 + *(int *)((int)*(undefined4 *)0x0 + 0x24);
  return;
}


// ---- FUN_00c9_016d @ 00c9:016d

undefined2 FUN_00c9_016d(undefined4 param_1,undefined4 param_2)

{
  char cVar1;
  uint uVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 unaff_DS;
  
  uVar7 = (undefined2)((ulong)param_2 >> 0x10);
  iVar4 = (int)param_2;
  cVar1 = *(char *)(iVar4 + 0x1c);
  if ((((cVar1 != '\0') && (cVar1 != '\x01')) && (cVar1 != '\x04')) && (cVar1 != '\x03')) {
    return 0xfef0;
  }
  iVar5 = (int)param_1;
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  if ((*(char *)(iVar4 + 0x1c) != '\0') && (*(char *)(iVar4 + 0x1c) != '\x03')) {
    if (*(char *)(iVar4 + 0x1c) == '\x01') {
      if ((*(uint *)((int)*(undefined4 *)0x0 + 0x1a) <= *(uint *)(iVar4 + 0x1d)) ||
         (*(uint *)((int)*(undefined4 *)0x0 + 0x1c) <= *(uint *)(iVar4 + 0x1f))) {
        return 0xfef3;
      }
      *(int *)(iVar5 + 6) = *(int *)(iVar4 + 0x1d) - *(int *)(iVar5 + 2);
      *(int *)(iVar5 + 8) = *(int *)(iVar4 + 0x1f) - *(int *)(iVar5 + 4);
      goto LAB_00c9_037a;
    }
    if (*(char *)(iVar4 + 0x1c) != '\x04') goto LAB_00c9_037a;
    uVar2 = *(uint *)(iVar4 + 0x1d);
    *(uint *)0x1c = uVar2;
    uVar3 = *(uint *)((int)*(undefined4 *)0x4 + 0x2b);
    if (uVar2 < uVar3) {
      *(uint *)0x1c = uVar3;
    }
    else {
      uVar9 = (undefined2)((ulong)*(undefined4 *)0x4 >> 0x10);
      iVar6 = (int)*(undefined4 *)0x4;
      uVar2 = (*(int *)(iVar6 + 9) * *(int *)(iVar6 + 0x29) + *(int *)(iVar6 + 0x2b)) - 1;
      *(uint *)0x20 = uVar2;
      if (uVar2 < *(uint *)0x1c) {
        *(uint *)0x1c = uVar2;
      }
    }
    uVar9 = (undefined2)((ulong)*(undefined4 *)0x4 >> 0x10);
    iVar6 = (int)*(undefined4 *)0x4;
    *(int *)(iVar5 + 6) =
         -(*(int *)(iVar6 + 0x21) -
          (*(int *)((int)*(undefined4 *)0x8 + 0xb) -
          (*(int *)0x1c - *(int *)(iVar6 + 0x2b)) / *(int *)(iVar6 + 0x29)));
    uVar2 = *(uint *)(iVar4 + 0x1f);
    *(uint *)0x1e = uVar2;
    uVar3 = *(uint *)((int)*(undefined4 *)0x4 + 0x27);
    if (uVar3 < uVar2) {
LAB_00c9_034c:
      *(uint *)0x1e = uVar3;
    }
    else {
      uVar7 = (undefined2)((ulong)*(undefined4 *)0x4 >> 0x10);
      iVar4 = (int)*(undefined4 *)0x4;
      uVar3 = (*(int *)(iVar4 + 0x27) - *(int *)(iVar4 + 0xb) * *(int *)(iVar4 + 0x25)) + 1;
      *(uint *)0x20 = uVar3;
      if (*(uint *)0x1e < uVar3) goto LAB_00c9_034c;
    }
    uVar7 = (undefined2)((ulong)*(undefined4 *)0x4 >> 0x10);
    iVar4 = (int)*(undefined4 *)0x4;
    *(int *)(iVar5 + 8) =
         -(*(int *)(iVar4 + 0x23) -
          ((*(int *)(iVar4 + 0x27) - *(int *)0x1e) / *(int *)(iVar4 + 0x25) +
          *(int *)((int)*(undefined4 *)0x8 + 0xd)));
    goto LAB_00c9_037a;
  }
  if (7 < *(byte *)(iVar4 + 0x1d)) {
    return 0xfef2;
  }
  *(undefined2 *)0x1a = 0;
  *(undefined2 *)0x18 = 0;
                    /* WARNING: Switch is manually overridden */
  switch(*(undefined1 *)(iVar4 + 0x1d)) {
  case 0:
    iVar4 = *(int *)(iVar4 + 0x1e);
    break;
  case 1:
    iVar4 = *(int *)(iVar4 + 0x1e);
    *(int *)0x1a = iVar4;
    goto LAB_00c9_0223;
  case 2:
    iVar4 = *(int *)(iVar4 + 0x1e);
    goto LAB_00c9_0223;
  case 3:
    iVar4 = *(int *)(iVar4 + 0x1e);
    *(int *)0x18 = iVar4;
    goto LAB_00c9_0208;
  case 4:
    iVar4 = *(int *)(iVar4 + 0x1e);
LAB_00c9_0208:
    iVar4 = -iVar4;
    break;
  case 5:
    iVar4 = -*(int *)(iVar4 + 0x1e);
    *(int *)0x18 = iVar4;
    break;
  case 6:
    iVar4 = -*(int *)(iVar4 + 0x1e);
LAB_00c9_0223:
    *(int *)0x18 = iVar4;
    goto LAB_00c9_0239;
  case 7:
    iVar4 = *(int *)(iVar4 + 0x1e);
    *(int *)0x18 = -iVar4;
  }
  *(int *)0x1a = iVar4;
LAB_00c9_0239:
  iVar4 = *(int *)((int)*(undefined4 *)0x0 + 0x18);
  *(int *)(iVar5 + 6) = iVar4 * *(int *)0x18;
  *(int *)(iVar5 + 8) = iVar4 * *(int *)0x1a;
LAB_00c9_037a:
  FUN_00c9_0389(iVar5,uVar8);
  return 2;
}


// ---- FUN_00c9_0389 @ 00c9:0389

void FUN_00c9_0389(undefined4 param_1)

{
  int iVar1;
  uint uVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 unaff_DS;
  
  iVar1 = *(int *)((int)*(undefined4 *)0x0 + 0x18);
  uVar5 = (undefined2)((ulong)*(undefined4 *)0x4 >> 0x10);
  iVar4 = (int)*(undefined4 *)0x4;
  *(int *)0x2a = iVar1 * *(int *)(iVar4 + 9);
  *(int *)0x2c = iVar1 * *(int *)(iVar4 + 0xb);
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  uVar2 = *(uint *)(iVar4 + 2);
  *(uint *)0x26 = uVar2;
  *(undefined2 *)0x28 = *(undefined2 *)(iVar4 + 4);
  iVar1 = *(int *)(iVar4 + 6);
  *(int *)0x22 = iVar1;
  *(undefined2 *)0x24 = *(undefined2 *)(iVar4 + 8);
  *(undefined1 *)(iVar4 + 0x16) = 0;
  if (iVar1 < 0) {
    if ((uint)-iVar1 < uVar2 || -uVar2 == iVar1) {
      *(int *)0x26 = *(int *)0x26 + *(int *)0x22;
    }
    else {
      *(undefined1 *)(iVar4 + 0x16) = 0xff;
      *(int *)(iVar4 + 6) = -uVar2;
      *(undefined2 *)0x26 = 0;
    }
  }
  else if (0 < *(int *)0x22) {
    if (*(uint *)((int)*(undefined4 *)0x0 + 0x1c) < (uint)(*(int *)0x26 + *(int *)0x2a)) {
      *(undefined1 *)(iVar4 + 0x16) = 0xff;
    }
    else {
      iVar1 = *(int *)0x26;
      iVar3 = *(int *)0x2a;
      if ((uint)((*(int *)((int)*(undefined4 *)0x0 + 0x1c) - iVar1) - iVar3) < *(uint *)0x22) {
        *(undefined1 *)(iVar4 + 0x16) = 0xff;
        iVar3 = *(int *)((int)*(undefined4 *)0x0 + 0x1c) - iVar3;
        *(int *)(iVar4 + 6) = iVar3 - iVar1;
        *(int *)0x26 = iVar3;
      }
      else {
        *(int *)0x26 = *(int *)0x26 + *(int *)0x22;
      }
    }
  }
  iVar1 = *(int *)0x24;
  if (iVar1 < 0) {
    uVar2 = *(uint *)0x28;
    if ((uint)-iVar1 < uVar2 || -uVar2 == iVar1) {
      *(int *)0x28 = *(int *)0x28 + *(int *)0x24;
    }
    else {
      *(undefined1 *)(iVar4 + 0x16) = 0xff;
      *(int *)(iVar4 + 8) = -uVar2;
      *(undefined2 *)0x28 = 0;
    }
  }
  else if (0 < *(int *)0x24) {
    if (*(uint *)((int)*(undefined4 *)0x0 + 0x1a) < (uint)(*(int *)0x28 + *(int *)0x2c)) {
      *(undefined1 *)(iVar4 + 0x16) = 0xff;
    }
    else {
      iVar1 = *(int *)0x28;
      iVar3 = *(int *)0x2c;
      if ((uint)((*(int *)((int)*(undefined4 *)0x0 + 0x1a) - iVar1) - iVar3) < *(uint *)0x24) {
        *(undefined1 *)(iVar4 + 0x16) = 0xff;
        iVar3 = *(int *)((int)*(undefined4 *)0x0 + 0x1a) - iVar3;
        *(int *)(iVar4 + 8) = iVar3 - iVar1;
        *(int *)0x28 = iVar3;
      }
      else {
        *(int *)0x28 = *(int *)0x28 + *(int *)0x24;
      }
    }
  }
  *(undefined2 *)(iVar4 + 10) = *(undefined2 *)0x26;
  *(undefined2 *)(iVar4 + 0xc) = *(undefined2 *)0x28;
  return;
}


// ---- FUN_00c9_0509 @ 00c9:0509

void FUN_00c9_0509(undefined4 param_1)

{
  int *piVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int *piVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 unaff_DS;
  
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  *(undefined2 *)(iVar2 + 0x17) = 0;
  *(undefined2 *)(iVar2 + 0x19) = 0;
  *(undefined2 *)(iVar2 + 0x1b) = 0;
  iVar3 = *(int *)(iVar2 + 0xe);
  *(int *)0x2e = iVar3;
  iVar5 = *(int *)(iVar2 + 0x10);
  *(int *)0x30 = iVar5;
  if ((iVar3 == 0) && (iVar5 == 0)) {
    return;
  }
  uVar8 = (undefined2)((ulong)*(undefined4 *)0x0 >> 0x10);
  iVar3 = (int)*(undefined4 *)0x0;
  *(int *)0x48 = *(int *)(iVar3 + 0x3d) * *(int *)(iVar3 + 0x18);
  *(undefined2 *)0x46 = 0;
  *(undefined2 *)(iVar2 + 0x17) = 0x32;
  *(undefined2 *)(iVar2 + 0x19) = unaff_DS;
  *(undefined2 *)0x42 = 0x32;
  *(undefined2 *)0x44 = unaff_DS;
  iVar3 = *(int *)0x2e;
  if (iVar3 == 0) {
    uVar8 = (undefined2)((ulong)*(undefined4 *)0x0 >> 0x10);
    iVar3 = (int)*(undefined4 *)0x0;
    *(undefined2 *)0x32 = *(undefined2 *)(iVar3 + 0x22);
    *(undefined2 *)0x36 = *(undefined2 *)(iVar3 + 0x26);
  }
  else {
    if (iVar3 < 0) {
      uVar8 = (undefined2)((ulong)*(undefined4 *)0x0 >> 0x10);
      iVar4 = (int)*(undefined4 *)0x0;
      iVar5 = *(int *)(iVar4 + 0x26);
      *(int *)0x32 = iVar5;
      *(int *)0x3e = iVar5;
      *(int *)0x3a = iVar5 - (*(int *)(iVar4 + 0x43) + iVar3) * *(int *)0x48;
    }
    else {
      iVar3 = *(int *)((int)*(undefined4 *)0x0 + 0x22);
      *(int *)*(undefined4 *)0x42 = iVar3 - *(int *)0x2e * *(int *)0x48;
      *(int *)0x3a = iVar3;
      *(int *)0x3e = (*(int *)((int)*(undefined4 *)0x0 + 0x43) - *(int *)0x2e) * *(int *)0x48 +
                     iVar3;
    }
    piVar1 = (int *)*(undefined4 *)0x42;
    uVar8 = (undefined2)((ulong)piVar1 >> 0x10);
    piVar6 = (int *)piVar1;
    piVar6[1] = *(int *)((int)*(undefined4 *)0x0 + 0x24);
    piVar6[3] = *(int *)((int)*(undefined4 *)0x0 + 0x28);
    iVar3 = *(int *)0x2e;
    if (iVar3 < 0) {
      iVar3 = -iVar3;
    }
    piVar6[2] = iVar3 * *(int *)0x48 + *piVar1;
    *(undefined2 *)0x42 = 0x3a;
    *(undefined2 *)0x44 = unaff_DS;
    *(undefined2 *)0x46 = 1;
  }
  if (*(int *)0x30 < 0) {
    if (*(int *)0x2e != 0) {
      iVar3 = -*(int *)0x30 * *(int *)0x48;
      *(int *)0x34 = *(int *)0x34 + iVar3;
      *(int *)0x38 = *(int *)0x38 + iVar3;
    }
    iVar3 = *(int *)((int)*(undefined4 *)0x0 + 0x28);
    uVar8 = (undefined2)((ulong)*(undefined4 *)0x42 >> 0x10);
    iVar5 = (int)*(undefined4 *)0x42;
    *(int *)(iVar5 + 2) = iVar3;
    *(int *)(iVar5 + 6) = -*(int *)0x30 * *(int *)0x48 + iVar3;
  }
  else {
    if (*(int *)0x30 < 1) goto LAB_00c9_069d;
    if (*(int *)0x2e != 0) {
      iVar3 = *(int *)0x30 * *(int *)0x48;
      *(int *)0x34 = *(int *)0x34 - iVar3;
      *(int *)0x38 = *(int *)0x38 - iVar3;
    }
    iVar3 = *(int *)((int)*(undefined4 *)0x0 + 0x24);
    uVar8 = (undefined2)((ulong)*(undefined4 *)0x42 >> 0x10);
    iVar5 = (int)*(undefined4 *)0x42;
    *(int *)(iVar5 + 6) = iVar3;
    *(int *)(iVar5 + 2) = iVar3 - *(int *)0x30 * *(int *)0x48;
  }
  *(int *)0x46 = *(int *)0x46 + 1;
LAB_00c9_069d:
  *(undefined2 *)(iVar2 + 0x1b) = *(undefined2 *)0x46;
  return;
}


// ---- FUN_00c9_06ab @ 00c9:06ab

void FUN_00c9_06ab(int *param_1)

{
  int *piVar1;
  undefined4 uVar2;
  undefined2 unaff_DS;
  
  uVar2 = *(undefined4 *)((int)*(undefined4 *)0x0 + 0x2e);
  *(undefined2 *)0x4a = (int)uVar2;
  *(undefined2 *)0x4c = (int)((ulong)uVar2 >> 0x10);
  ((int *)param_1)[1] = -1;
  piVar1 = (int *)((int)*(undefined4 *)0x4a + 10);
  *piVar1 = *piVar1 + *param_1;
  return;
}


// ---- FUN_00c9_06d6 @ 00c9:06d6

void FUN_00c9_06d6(uint param_1,uint param_2,uint param_3,uint param_4,int param_5,int param_6,
                  int *param_7)

{
  undefined2 *puVar1;
  undefined2 *puVar2;
  int iVar3;
  undefined4 uVar4;
  undefined2 *puVar5;
  int iVar6;
  uint uVar7;
  int *piVar8;
  int *piVar9;
  undefined2 uVar10;
  undefined2 *puVar11;
  undefined2 *puVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  undefined2 unaff_DS;
  
  *(undefined2 *)0x54 = 0;
  *(undefined2 *)0x52 = 0;
  *(undefined2 *)0x50 = 0;
  *(undefined2 *)0x4e = 0;
  iVar6 = *(int *)((int)*(undefined4 *)0x0 + 0x3d);
  *(int *)0x60 = iVar6;
  piVar8 = (int *)param_7;
  uVar13 = (undefined2)((ulong)param_7 >> 0x10);
  if ((param_6 < 1) || ((uint)piVar8[4] <= param_2)) {
    if ((param_6 < 0) && ((uint)piVar8[2] < param_4)) {
      *(int *)0x50 = param_4 * *(int *)0x60 - *(int *)((int)piVar8 + 0xd);
      piVar8[2] = param_4;
    }
  }
  else {
    *(int *)0x4e = (*(int *)((int)piVar8 + 0xd) + *(int *)((int)piVar8 + 0x11) + -1) -
                   param_2 * iVar6;
    piVar8[4] = param_2;
  }
  if ((param_5 < 1) || ((uint)piVar8[5] <= param_1)) {
    if ((param_5 < 0) && ((uint)piVar8[3] < param_3)) {
      *(int *)0x54 = param_3 * *(int *)0x60 - *(int *)((int)piVar8 + 0xf);
      piVar8[3] = param_3;
    }
  }
  else {
    *(int *)0x52 = (*(int *)((int)piVar8 + 0xf) + *(int *)((int)piVar8 + 0x13) + -1) -
                   param_1 * *(int *)0x60;
    piVar8[5] = param_1;
  }
  if ((((*(int *)0x50 != 0) || (*(int *)0x4e != 0)) || (*(int *)0x52 != 0)) || (*(int *)0x54 != 0))
  {
    iVar6 = *(int *)0x4e;
    iVar3 = *(int *)0x50;
    *(uint *)0x5c = iVar6 + iVar3;
    if ((uint)(iVar6 + iVar3) < *(uint *)((int)piVar8 + 0x11)) {
      *(int *)0x58 = *(int *)((int)piVar8 + 0x11) - *(int *)0x5c;
    }
    else {
      *(undefined2 *)0x58 = 0;
    }
    iVar6 = *(int *)0x52;
    iVar3 = *(int *)0x54;
    *(uint *)0x5e = iVar6 + iVar3;
    if ((uint)(iVar6 + iVar3) < *(uint *)((int)piVar8 + 0x13)) {
      *(int *)0x5a = *(int *)((int)piVar8 + 0x13) - *(int *)0x5e;
    }
    else {
      *(undefined2 *)0x5a = 0;
    }
    if ((*(int *)0x58 == 0) || (*(int *)0x5a == 0)) {
      FUN_00c9_06ab(piVar8,uVar13);
      return;
    }
    piVar9 = piVar8;
    UTARI2_0002(*(int *)0x54 * *(int *)((int)piVar8 + 0x11) + 0x15,piVar8,uVar13);
    *(undefined2 *)0x62 = piVar9;
    *(undefined2 *)0x64 = uVar13;
    piVar9 = piVar8;
    UTARI2_0002(0x15,piVar8,uVar13);
    *(undefined2 *)0x66 = piVar9;
    *(undefined2 *)0x68 = uVar13;
    *(undefined2 *)0x56 = 1;
    while (*(uint *)0x56 <= *(uint *)0x5a) {
      uVar4 = *(undefined4 *)0x62;
      puVar11 = (undefined2 *)((int)uVar4 + *(int *)0x50 * 2);
      puVar5 = (undefined2 *)*(undefined4 *)0x66;
      puVar12 = (undefined2 *)puVar5;
      for (iVar6 = *(int *)0x58; iVar6 != 0; iVar6 = iVar6 + -1) {
        puVar2 = puVar12;
        puVar12 = puVar12 + 1;
        puVar1 = puVar11;
        puVar11 = puVar11 + 1;
        *puVar2 = *puVar1;
      }
      uVar14 = (undefined2)((ulong)*(undefined4 *)0x66 >> 0x10);
      uVar10 = (undefined2)*(undefined4 *)0x66;
      UTARI2_0002(*(int *)0x58 << 1,uVar10,uVar14);
      *(undefined2 *)0x66 = uVar10;
      *(undefined2 *)0x68 = uVar14;
      piVar9 = piVar8;
      UTARI2_0002(*(int *)((int)piVar8 + 0x11) << 1,(int)*(undefined4 *)0x62,
                  (int)((ulong)*(undefined4 *)0x62 >> 0x10));
      *(undefined2 *)0x62 = piVar9;
      *(undefined2 *)0x64 = uVar13;
      *(int *)0x56 = *(int *)0x56 + 1;
    }
    iVar6 = *(int *)0x58;
    *(int *)((int)piVar8 + 0x11) = iVar6;
    iVar3 = *(int *)0x5a;
    *(int *)((int)piVar8 + 0x13) = iVar3;
    *(int *)((int)piVar8 + 0xd) = *(int *)((int)piVar8 + 0xd) + *(int *)0x50;
    *(int *)((int)piVar8 + 0xf) = *(int *)((int)piVar8 + 0xf) + *(int *)0x54;
    uVar7 = *param_7 + -0x15 + iVar6 * iVar3 * -2;
    *(uint *)*(undefined4 *)0x66 = uVar7;
    *param_7 = *param_7 - uVar7;
    if (0x15 < uVar7) {
      FUN_00c9_06ab((int)*(undefined4 *)0x66,(int)((ulong)*(undefined4 *)0x66 >> 0x10));
    }
  }
  if (param_6 < 1) {
    if (param_6 < 0) {
      *(int *)((int)piVar8 + 0xd) = *(int *)((int)piVar8 + 0xd) - -param_6 * *(int *)0x60;
      piVar8[2] = piVar8[2] + param_6;
      piVar8[4] = piVar8[4] + param_6;
    }
  }
  else {
    *(int *)((int)piVar8 + 0xd) = *(int *)((int)piVar8 + 0xd) + param_6 * *(int *)0x60;
    piVar8[2] = piVar8[2] + param_6;
    piVar8[4] = piVar8[4] + param_6;
  }
  if (param_5 < 1) {
    if (param_5 < 0) {
      *(int *)((int)piVar8 + 0xf) = *(int *)((int)piVar8 + 0xf) - -param_5 * *(int *)0x60;
      piVar8[3] = piVar8[3] + param_5;
      piVar8[5] = piVar8[5] + param_5;
    }
  }
  else {
    *(int *)((int)piVar8 + 0xf) = *(int *)((int)piVar8 + 0xf) + param_5 * *(int *)0x60;
    piVar8[3] = piVar8[3] + param_5;
    piVar8[5] = piVar8[5] + param_5;
  }
  return;
}


// ---- FUN_00c9_098a @ 00c9:098a

void FUN_00c9_098a(undefined2 param_1,undefined2 param_2,uint param_3,uint param_4,uint param_5,
                  uint param_6)

{
  uint uVar1;
  undefined4 *puVar2;
  uint *puVar3;
  int iVar4;
  uint *puVar5;
  int iVar6;
  undefined2 uVar7;
  uint uVar8;
  undefined2 uVar9;
  undefined2 unaff_DS;
  bool bVar10;
  
  uVar1 = param_6;
  uVar8 = param_5;
  puVar2 = (undefined4 *)*(undefined4 *)((int)*(undefined4 *)0x0 + 0x2e);
  *(undefined2 *)0x6a = (undefined4 *)puVar2;
  *(undefined2 *)0x6c = (int)((ulong)puVar2 >> 0x10);
  iVar6 = (int)((ulong)*puVar2 >> 0x10);
  iVar4 = (int)*puVar2;
  *(int *)0x6e = iVar4;
  *(int *)0x70 = iVar6;
  bVar10 = iVar6 == 0 && iVar4 == 0;
  if (iVar6 != 0 || iVar4 != 0) {
    uVar7 = (undefined2)((ulong)*(undefined4 *)0x6a >> 0x10);
    iVar6 = (int)*(undefined4 *)0x6a;
    iVar4 = *(int *)(iVar6 + 4);
    bVar10 = iVar4 == 0;
    if (!bVar10) {
      bVar10 = iVar4 == *(int *)(iVar6 + 10);
    }
  }
  if (!bVar10) {
    if (param_4 < param_6) {
      *(uint *)0x76 = param_6;
      param_6 = param_4;
      param_4 = uVar1;
    }
    if (param_3 < param_5) {
      *(uint *)0x76 = param_5;
      param_5 = param_3;
      param_3 = uVar8;
    }
    uVar7 = (undefined2)((ulong)*(undefined4 *)0x6a >> 0x10);
    iVar4 = (int)*(undefined4 *)0x6a;
    UTARI2_0002(*(undefined2 *)(iVar4 + 6),(int)*(undefined4 *)0x6e,
                (int)((ulong)*(undefined4 *)0x6e >> 0x10));
    *(int *)0x6e = iVar4;
    *(undefined2 *)0x70 = uVar7;
    uVar7 = (undefined2)((ulong)*(undefined4 *)0x6a >> 0x10);
    iVar4 = (int)*(undefined4 *)0x6a;
    UTARI2_0002(*(undefined2 *)(iVar4 + 4),(int)*(undefined4 *)*(undefined4 *)0x6a,
                (int)((ulong)*(undefined4 *)*(undefined4 *)0x6a >> 0x10));
    *(int *)0x72 = iVar4;
    *(undefined2 *)0x74 = uVar7;
    while( true ) {
      puVar3 = (uint *)*(undefined4 *)0x6e;
      uVar8 = (uint)((ulong)puVar3 >> 0x10);
      puVar5 = (uint *)puVar3;
      bVar10 = uVar8 < *(uint *)0x74;
      if (uVar8 == *(uint *)0x74) {
        bVar10 = puVar5 < (uint *)*(uint *)0x72;
      }
      if (!bVar10) break;
      uVar1 = *puVar3;
      *(uint *)0x78 = uVar1;
      if ((0x15 < uVar1) && (puVar5[1] != 0xffff)) {
        if ((puVar5[4] < param_6) ||
           (((param_4 < puVar5[2] || (puVar5[5] < param_5)) || (param_3 < puVar5[3])))) {
          FUN_00c9_06ab((int)*(undefined4 *)0x6e,(int)((ulong)*(undefined4 *)0x6e >> 0x10));
        }
        else {
          FUN_00c9_06d6(param_3,param_4,param_5,param_6,param_1,param_2,(int)*(undefined4 *)0x6e,
                        (int)((ulong)*(undefined4 *)0x6e >> 0x10));
        }
      }
      uVar9 = (undefined2)((ulong)*(undefined4 *)0x6e >> 0x10);
      uVar7 = (undefined2)*(undefined4 *)0x6e;
      UTARI2_0002(*(undefined2 *)0x78,uVar7,uVar9);
      *(undefined2 *)0x6e = uVar7;
      *(undefined2 *)0x70 = uVar9;
    }
  }
  return;
}


// ---- FUN_00c9_0ab2 @ 00c9:0ab2

undefined2 FUN_00c9_0ab2(int param_1,int param_2)

{
  int iVar1;
  uint uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 unaff_DS;
  
  *(undefined2 *)0x8c = 1;
  *(undefined2 *)0x8a = 1;
  if (param_2 == 0) {
    *(undefined2 *)0x7a = 0;
LAB_00c9_0af8:
    *(int *)0x7c = *(int *)((int)*(undefined4 *)0x0 + 0x43) + -1;
  }
  else {
    if (param_2 < 1) {
      *(int *)0x7a = -param_2;
      goto LAB_00c9_0af8;
    }
    *(undefined2 *)0x8a = 0xffff;
    *(undefined2 *)0x7c = 0;
    *(int *)0x7a = (*(int *)((int)*(undefined4 *)0x0 + 0x43) - param_2) + -1;
  }
  if (param_1 == 0) {
    *(undefined2 *)0x7e = 0;
  }
  else {
    if (0 < param_1) {
      *(undefined2 *)0x8c = 0xffff;
      *(undefined2 *)0x80 = 0;
      *(int *)0x7e = (*(int *)((int)*(undefined4 *)0x0 + 0x45) - param_1) + -1;
      goto LAB_00c9_0b4a;
    }
    *(int *)0x7e = -param_1;
  }
  *(int *)0x80 = *(int *)((int)*(undefined4 *)0x0 + 0x45) + -1;
LAB_00c9_0b4a:
  uVar4 = (undefined2)((ulong)*(undefined4 *)0x0 >> 0x10);
  iVar3 = (int)*(undefined4 *)0x0;
  *(undefined1 *)0x114 = *(undefined1 *)(iVar3 + 0x14);
  *(undefined1 *)0x115 = *(undefined1 *)(iVar3 + 0x15);
  uVar4 = *(undefined2 *)(iVar3 + 0x3d);
  *(undefined2 *)0x11e = uVar4;
  *(undefined2 *)0x120 = uVar4;
  *(undefined1 *)0x122 = 0;
  *(undefined2 *)0x84 = *(undefined2 *)0x7e;
LAB_00c9_0b71:
  uVar2 = *(uint *)0x8c;
  *(uint *)0xf4 = uVar2;
  iVar3 = *(int *)0x80;
  *(int *)0xf2 = iVar3;
  if ((uVar2 & 0x8000) == 0) {
    if (iVar3 < *(int *)0x84) goto LAB_00c9_0c23;
  }
  else if (*(int *)0x84 < *(int *)0xf2) {
LAB_00c9_0c23:
    FUN_00c9_098a(param_1,param_2,*(undefined2 *)0x80,*(undefined2 *)0x7c,*(undefined2 *)0x7e,
                  *(undefined2 *)0x7a);
    return 2;
  }
  *(int *)0x88 = param_1 + *(int *)0x84;
  *(undefined2 *)0x82 = *(undefined2 *)0x7a;
  do {
    uVar2 = *(uint *)0x8a;
    *(uint *)0xf8 = uVar2;
    iVar3 = *(int *)0x7c;
    *(int *)0xf6 = iVar3;
    if ((uVar2 & 0x8000) == 0) {
      if (iVar3 < *(int *)0x82) break;
    }
    else if (*(int *)0x82 < *(int *)0xf6) break;
    iVar3 = *(int *)0x82;
    *(int *)0x86 = param_2 + iVar3;
    iVar1 = *(int *)((int)*(undefined4 *)0x0 + 0x3d);
    *(int *)0x116 = iVar1 * iVar3;
    *(int *)0x118 = *(int *)0x84 * iVar1;
    *(int *)0x11a = *(int *)0x86 * iVar1;
    *(int *)0x11c = iVar1 * *(int *)0x88;
    uVar2 = SCRL_007e(0xfa,unaff_DS);
    if (0x7fff < uVar2) {
      return 0xfeee;
    }
    *(int *)0x82 = *(int *)0x82 + *(int *)0xf8;
  } while( true );
  *(int *)0x84 = *(int *)0x84 + *(int *)0xf4;
  goto LAB_00c9_0b71;
}


// ---- FUN_00c9_0c43 @ 00c9:0c43

void FUN_00c9_0c43(undefined4 param_1)

{
  uint uVar1;
  uint uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 unaff_DS;
  
  uVar6 = (undefined2)((ulong)*(undefined4 *)0x0 >> 0x10);
  iVar3 = (int)*(undefined4 *)0x0;
  uVar1 = *(int *)(iVar3 + 0x3d) * *(int *)(iVar3 + 0x18);
  *(uint *)0xa0 = uVar1;
  *(uint *)0x98 = *(uint *)(iVar3 + 0x22) / uVar1;
  *(uint *)0x9a = *(uint *)(iVar3 + 0x24) / uVar1;
  *(int *)0x9c = *(int *)(iVar3 + 0x43) + *(int *)0x98;
  iVar5 = *(int *)0x9a;
  *(int *)0x9e = *(int *)(iVar3 + 0x45) + iVar5;
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  *(uint *)0x94 = *(uint *)(iVar3 + 10) / uVar1;
  uVar1 = *(uint *)(iVar3 + 0xc) / uVar1;
  *(uint *)0x96 = uVar1;
  uVar2 = *(int *)0x98 - *(int *)0x94;
  *(uint *)0x90 = uVar2;
  *(int *)0x92 = iVar5 - uVar1;
  if (((int)uVar2 < 1) || (uVar2 <= *(uint *)0x98)) {
    iVar5 = *(int *)0x90;
    if (iVar5 < 0) {
      uVar7 = (undefined2)((ulong)*(undefined4 *)0x0 >> 0x10);
      iVar4 = (int)*(undefined4 *)0x0;
      uVar1 = *(int *)(iVar4 + 0x3f) - *(int *)0x9c;
      if (uVar1 <= (uint)-iVar5 && -uVar1 != iVar5) {
        iVar5 = *(int *)(iVar4 + 0x3f);
        *(int *)0x90 = -uVar1;
        *(int *)0x94 = iVar5 - *(int *)(iVar4 + 0x43);
      }
    }
  }
  else {
    *(uint *)0x90 = *(uint *)0x98;
    *(undefined2 *)0x94 = 0;
  }
  if (((int)*(uint *)0x92 < 1) || (*(uint *)0x92 <= *(uint *)0x9a)) {
    iVar5 = *(int *)0x92;
    if (iVar5 < 0) {
      uVar7 = (undefined2)((ulong)*(undefined4 *)0x0 >> 0x10);
      iVar4 = (int)*(undefined4 *)0x0;
      uVar1 = *(int *)(iVar4 + 0x41) - *(int *)0x9e;
      if (uVar1 <= (uint)-iVar5 && -uVar1 != iVar5) {
        iVar5 = *(int *)(iVar4 + 0x41);
        *(int *)0x92 = -uVar1;
        *(int *)0x96 = iVar5 - *(int *)(iVar4 + 0x45);
      }
    }
  }
  else {
    *(uint *)0x92 = *(uint *)0x9a;
    *(undefined2 *)0x96 = 0;
  }
  uVar1 = *(uint *)0x90;
  *(uint *)(iVar3 + 0xe) = uVar1;
  uVar2 = *(uint *)0x92;
  *(uint *)(iVar3 + 0x10) = uVar2;
  *(undefined2 *)(iVar3 + 0x12) = *(undefined2 *)0x94;
  *(undefined2 *)(iVar3 + 0x14) = *(undefined2 *)0x96;
  if ((int)uVar1 < 0) {
    uVar1 = -uVar1;
  }
  uVar7 = (undefined2)((ulong)*(undefined4 *)0x0 >> 0x10);
  iVar5 = (int)*(undefined4 *)0x0;
  if (uVar1 < *(uint *)(iVar5 + 0x43)) {
    if ((int)uVar2 < 0) {
      uVar2 = -uVar2;
    }
    if (uVar2 < *(uint *)(iVar5 + 0x45)) {
      FUN_00c9_0509(iVar3,uVar6);
      *(undefined1 *)(iVar3 + 0x1d) = 0xff;
      goto LAB_00c9_0d94;
    }
  }
  *(undefined1 *)(iVar3 + 0x1d) = 0;
LAB_00c9_0d94:
  iVar5 = *(int *)0xa0;
  iVar4 = *(int *)(iVar3 + 0x12) * iVar5;
  *(int *)((int)*(undefined4 *)0x0 + 0x22) = iVar4;
  iVar5 = iVar5 * *(int *)(iVar3 + 0x14);
  uVar6 = (undefined2)((ulong)*(undefined4 *)0x0 >> 0x10);
  iVar3 = (int)*(undefined4 *)0x0;
  *(int *)(iVar3 + 0x24) = iVar5;
  *(int *)(iVar3 + 0x26) = iVar4 + *(int *)(iVar3 + 0x20);
  *(int *)(iVar3 + 0x28) = iVar5 + *(int *)(iVar3 + 0x1e);
  return;
}


// ---- FUN_00c9_0dcd @ 00c9:0dcd

int FUN_00c9_0dcd(undefined4 param_1)

{
  undefined2 *puVar1;
  uint uVar2;
  int iVar3;
  byte extraout_AH;
  undefined1 extraout_AH_00;
  byte extraout_AH_01;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 unaff_DS;
  
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  if (*(char *)(iVar5 + 0x1d) == -1) {
    if (*(int *)(iVar5 + 0x1b) == 0) {
      return 2;
    }
    SCRL_0048(1,*(undefined2 *)((int)*(undefined4 *)0x0 + 0x14));
    uVar2 = FUN_00c9_0ab2(*(undefined2 *)(iVar5 + 0x10),*(undefined2 *)(iVar5 + 0xe));
    *(uint *)0xa4 = uVar2;
    if (0x7fff < uVar2) {
      SCRL_0048(uVar2 & 0xff00,*(undefined2 *)((int)*(undefined4 *)0x0 + 0x14));
      return *(int *)0xa4;
    }
    uVar7 = (undefined2)((ulong)*(undefined4 *)0x0 >> 0x10);
    iVar3 = (int)*(undefined4 *)0x0;
    DSHUTL_08_MAR_84_0144
              (*(undefined2 *)(iVar5 + 0x1b),(int)*(undefined4 *)(iVar5 + 0x17),
               (int)((ulong)*(undefined4 *)(iVar5 + 0x17) >> 0x10),iVar3 + 0x22,uVar7,iVar3,uVar7);
    SCRL_0048((uint)extraout_AH << 8,*(undefined2 *)((int)*(undefined4 *)0x0 + 0x14));
    iVar3 = DSHMOD_18_JAN_85_0d27
                      (*(undefined2 *)(iVar5 + 0x1b),(int)*(undefined4 *)(iVar5 + 0x17),
                       (int)((ulong)*(undefined4 *)(iVar5 + 0x17) >> 0x10),(int)*(undefined4 *)0x0,
                       (int)((ulong)*(undefined4 *)0x0 >> 0x10));
    *(int *)0xa4 = iVar3;
    if (iVar3 < 0) {
      return iVar3;
    }
    uVar7 = (undefined2)((ulong)*(undefined4 *)0x0 >> 0x10);
    iVar4 = (int)*(undefined4 *)0x0;
    uVar8 = (undefined2)((ulong)*(undefined4 *)(iVar5 + 0x17) >> 0x10);
    iVar3 = (int)*(undefined4 *)(iVar5 + 0x17);
    uVar6 = *(undefined2 *)(iVar5 + 0x1b);
  }
  else {
    SCRL_0048(1,*(undefined2 *)((int)*(undefined4 *)0x0 + 0x14));
    puVar1 = (undefined2 *)*(undefined4 *)0x8;
    uVar6 = (undefined2)((ulong)puVar1 >> 0x10);
    SCRL_0009((undefined2 *)puVar1 + 2,uVar6,0,CONCAT11(extraout_AH_00,1),((undefined2 *)puVar1)[1],
              *puVar1);
    DSHOVR_18_DEC_84_0766((int)*(undefined4 *)0x0,(int)((ulong)*(undefined4 *)0x0 >> 0x10));
    SCRL_0048((uint)extraout_AH_01 << 8,*(undefined2 *)((int)*(undefined4 *)0x0 + 0x14));
    uVar6 = (undefined2)((ulong)*(undefined4 *)0x0 >> 0x10);
    iVar5 = (int)*(undefined4 *)0x0;
    iVar5 = DSHMOD_18_JAN_85_0d27(1,iVar5 + 0x22,uVar6,iVar5,uVar6);
    *(int *)0xa4 = iVar5;
    if (iVar5 < 0) {
      return iVar5;
    }
    uVar8 = (undefined2)((ulong)*(undefined4 *)0x0 >> 0x10);
    iVar4 = (int)*(undefined4 *)0x0;
    iVar3 = iVar4 + 0x22;
    uVar6 = 1;
    uVar7 = uVar8;
  }
  iVar5 = DSHMOD_18_JAN_85_0768(uVar6,iVar3,uVar8,iVar4,uVar7);
  *(int *)0xa4 = iVar5;
  if (-1 < iVar5) {
    return 2;
  }
  return iVar5;
}


// ---- FUN_00c9_0f1a @ 00c9:0f1a

undefined2 FUN_00c9_0f1a(undefined4 param_1,undefined4 param_2)

{
  int iVar1;
  uint uVar2;
  int *piVar3;
  int iVar4;
  int iVar5;
  uint uVar6;
  uint uVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  undefined2 unaff_DS;
  
  uVar12 = (undefined2)((ulong)param_1 >> 0x10);
  iVar8 = (int)param_1;
  iVar9 = (int)param_2;
  uVar13 = (undefined2)((ulong)param_2 >> 0x10);
  if ((*(char *)(iVar8 + 0x16) == -1) && (*(char *)(iVar9 + 0x1c) != '\x04')) {
    SYSL_0000();
  }
  if ((*(int *)(iVar8 + 6) == 0) && (*(int *)(iVar8 + 8) == 0)) {
    return 2;
  }
  piVar3 = (int *)*(undefined4 *)0x8;
  iVar5 = *piVar3;
  uVar14 = (undefined2)((ulong)*(undefined4 *)0x0 >> 0x10);
  iVar10 = (int)*(undefined4 *)0x0;
  uVar7 = *(uint *)(iVar10 + 0x18);
  iVar10 = *(int *)(iVar10 + 0x22);
  iVar4 = (*(int *)((int)(int *)piVar3 + 0xb) - iVar5) * uVar7 + iVar10;
  *(int *)0xb2 = iVar4;
  *(int *)0xb6 = iVar4 + *(int *)(iVar8 + 6);
  uVar14 = (undefined2)((ulong)*(undefined4 *)0x8 >> 0x10);
  iVar11 = (int)*(undefined4 *)0x8;
  iVar4 = *(int *)(iVar11 + 2);
  iVar1 = *(int *)((int)*(undefined4 *)0x0 + 0x24);
  iVar11 = (*(int *)(iVar11 + 0xd) - iVar4) * uVar7 + iVar1;
  *(int *)0xb4 = iVar11;
  *(int *)0xb8 = iVar11 + *(int *)(iVar8 + 8);
  *(int *)0xa6 = (uint)(*(int *)(iVar8 + 10) - iVar10) / uVar7 + iVar5;
  *(int *)0xa8 = (uint)(*(int *)(iVar8 + 0xc) - iVar1) / uVar7 + iVar4 +
                 *(int *)((int)*(undefined4 *)0x4 + 0xb) + -1;
  uVar14 = switchD_00c9:01c2::caseD_de(0xa6,unaff_DS);
  *(undefined2 *)0xaa = uVar14;
  iVar5 = FUN_00c9_0085(0xa8,unaff_DS);
  *(int *)0xac = iVar5;
  if ((*(int *)0xaa == -0x10f) || (iVar5 == -0x10f)) {
    FUN_00c9_0c43(iVar8,uVar12);
    *(undefined1 *)0x123 = 0xff;
  }
  else {
    *(undefined1 *)0x123 = 0;
  }
  uVar14 = (undefined2)((ulong)*(undefined4 *)0x4 >> 0x10);
  iVar5 = (int)*(undefined4 *)0x4;
  *(undefined2 *)0xba = *(undefined2 *)(iVar5 + 0x21);
  uVar7 = *(uint *)(iVar5 + 0x23);
  *(uint *)0xbc = uVar7;
  uVar14 = (undefined2)((ulong)*(undefined4 *)0x0 >> 0x10);
  iVar5 = (int)*(undefined4 *)0x0;
  uVar6 = *(uint *)(iVar5 + 0x18);
  *(int *)((int)*(undefined4 *)0x4 + 0x21) =
       (uint)(*(int *)(iVar8 + 10) - *(int *)(iVar5 + 0x22)) / uVar6 + *(int *)*(undefined4 *)0x8;
  iVar5 = *(int *)((int)*(undefined4 *)0x4 + 0xb);
  *(int *)((int)*(undefined4 *)0x4 + 0x23) =
       (uint)(*(int *)(iVar8 + 0xc) - *(int *)((int)*(undefined4 *)0x0 + 0x24)) / uVar6 + iVar5 + -1
       + *(int *)((int)*(undefined4 *)0x8 + 2);
  uVar14 = (undefined2)((ulong)*(undefined4 *)0x8 >> 0x10);
  iVar10 = (int)*(undefined4 *)0x8;
  if ((*(byte *)(iVar10 + 0x15) & 2) == 0) goto LAB_00c9_11e0;
  uVar2 = *(uint *)(iVar10 + 0xb);
  if ((((uVar2 < *(uint *)0xba) || (*(uint *)0xba + *(int *)((int)*(undefined4 *)0x4 + 9) <= uVar2))
      || (uVar2 = *(uint *)((int)*(undefined4 *)0x8 + 0xd), uVar7 < uVar2)) ||
     (uVar2 <= uVar7 - iVar5)) goto LAB_00c9_11e0;
  *(undefined1 *)0x124 = 0;
  if (((*(byte *)0x123 & 1) == 0) || (*(char *)(iVar9 + 0x1c) != '\x03')) {
    if (((*(byte *)0x123 & 1) != 0) && (*(char *)(iVar9 + 0x1c) == '\x04')) {
      uVar14 = (undefined2)((ulong)*(undefined4 *)0x0 >> 0x10);
      iVar5 = (int)*(undefined4 *)0x0;
      uVar6 = (uint)(*(int *)0xb2 - *(int *)(iVar5 + 0x22)) / *(uint *)(iVar5 + 0x18);
      *(uint *)0xae = uVar6;
      uVar7 = *(uint *)((int)*(undefined4 *)0x8 + 4);
      if (uVar7 <= uVar6) {
        *(int *)0xae = uVar7 - 1;
      }
      *(int *)0xae = *(int *)0xae + *(int *)*(undefined4 *)0x8;
      uVar14 = (undefined2)((ulong)*(undefined4 *)0x0 >> 0x10);
      iVar5 = (int)*(undefined4 *)0x0;
      uVar6 = (uint)(*(int *)0xb4 - *(int *)(iVar5 + 0x24)) / *(uint *)(iVar5 + 0x18);
      *(uint *)0xb0 = uVar6;
      uVar7 = *(uint *)((int)*(undefined4 *)0x8 + 6);
      if (uVar7 <= uVar6) goto LAB_00c9_1176;
      goto LAB_00c9_117b;
    }
    if (*(char *)(iVar9 + 0x1c) != '\x04') {
      *(int *)0xae = (*(int *)((int)*(undefined4 *)0x4 + 0x21) - *(int *)0xba) +
                     *(int *)((int)*(undefined4 *)0x8 + 0xb);
      *(int *)0xb0 = (*(int *)((int)*(undefined4 *)0x4 + 0x23) - *(int *)0xbc) +
                     *(int *)((int)*(undefined4 *)0x8 + 0xd);
      goto LAB_00c9_11c1;
    }
  }
  else {
    uVar6 = (uint)(*(int *)0xb6 - *(int *)((int)*(undefined4 *)0x0 + 0x22)) / uVar6;
    *(uint *)0xae = uVar6;
    uVar7 = *(uint *)((int)*(undefined4 *)0x8 + 4);
    if (uVar7 <= uVar6) {
      *(int *)0xae = uVar7 - 1;
    }
    *(int *)0xae = *(int *)0xae + *(int *)*(undefined4 *)0x8;
    uVar14 = (undefined2)((ulong)*(undefined4 *)0x0 >> 0x10);
    iVar5 = (int)*(undefined4 *)0x0;
    uVar6 = (uint)(*(int *)0xb8 - *(int *)(iVar5 + 0x24)) / *(uint *)(iVar5 + 0x18);
    *(uint *)0xb0 = uVar6;
    uVar7 = *(uint *)((int)*(undefined4 *)0x8 + 6);
    if (uVar7 <= uVar6) {
LAB_00c9_1176:
      *(int *)0xb0 = uVar7 - 1;
    }
LAB_00c9_117b:
    *(int *)0xb0 = *(int *)0xb0 + *(int *)((int)*(undefined4 *)0x8 + 2);
LAB_00c9_11c1:
    *(undefined1 *)0x124 = 0xff;
  }
  if (*(char *)0x124 == -1) {
    SCRL_0051(*(undefined2 *)0xb0,*(undefined2 *)0xae,(int)*(undefined4 *)0x8,
              (int)((ulong)*(undefined4 *)0x8 >> 0x10));
  }
LAB_00c9_11e0:
  if (*(char *)0x123 != -1) {
    SCRL_005a(*(undefined2 *)(iVar9 + 0x1a));
    return 2;
  }
  SCRL_005a(*(undefined2 *)(iVar9 + 0x1a));
  SCRL_001b((int)*(undefined4 *)0x8,(int)((ulong)*(undefined4 *)0x8 >> 0x10));
  uVar12 = FUN_00c9_0dcd(iVar8,uVar12);
  *(undefined2 *)0xbe = uVar12;
  SCRL_0024((int)*(undefined4 *)0x8,(int)((ulong)*(undefined4 *)0x8 >> 0x10));
  return *(undefined2 *)0xbe;
}


// ---- DSHPAN_16_MAY_84_122c @ 00c9:122c

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far DSHPAN_16_MAY_84_122c(undefined4 param_1)

{
  undefined4 uVar1;
  undefined2 uVar2;
  int iVar3;
  uint uVar4;
  int in_BX;
  int iVar5;
  undefined2 unaff_ES;
  undefined2 uVar6;
  
  uVar2 = _caseD_3a;
  DSHGLB_17_JAN_84_0868();
  *(int *)0x0 = in_BX;
  *(undefined2 *)0x2 = unaff_ES;
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  if ((*(char *)(in_BX + 0x14) == *(char *)(iVar5 + 0x1a)) &&
     (*(char *)((int)*(undefined4 *)0x0 + 0x15) == *(char *)(iVar5 + 0x1b))) {
    uVar1 = *(undefined4 *)*(undefined4 *)0x0;
    *(undefined2 *)0x4 = (int)uVar1;
    *(undefined2 *)0x6 = (int)((ulong)uVar1 >> 0x10);
    uVar1 = *(undefined4 *)((int)*(undefined4 *)0x0 + 0x10);
    *(undefined2 *)0x8 = (int)uVar1;
    *(undefined2 *)0xa = (int)((ulong)uVar1 >> 0x10);
    if ((*(byte *)((int)*(undefined4 *)0x4 + 0xd) & 0x20) == 0) {
      uVar1 = *(undefined4 *)((int)*(undefined4 *)0x0 + 0x89);
      DSHUTL_08_MAR_84_0615(0xfeef,(int)uVar1,(int)((ulong)uVar1 >> 0x10));
      return 0xfeef;
    }
    FUN_00c9_010a(0xd0,uVar2);
    iVar3 = FUN_00c9_016d(0xd0,uVar2,iVar5,uVar6);
    *(int *)0xee = iVar3;
    if (iVar3 < 2) {
      if (*(int *)0xee == -0x10d) {
        SYSL_0000();
        *(undefined2 *)0xee = 2;
      }
    }
    else {
      uVar4 = FUN_00c9_0f1a(0xd0,uVar2,iVar5,uVar6);
      *(uint *)0xee = uVar4;
      if (0x7fff < uVar4) {
        uVar1 = *(undefined4 *)((int)*(undefined4 *)0x0 + 0x89);
        DSHUTL_08_MAR_84_0615(uVar4,(int)uVar1,(int)((ulong)uVar1 >> 0x10));
      }
    }
    uVar2 = *(undefined2 *)0xee;
  }
  else {
    uVar2 = SCRL_002d(iVar5,uVar6);
  }
  *(undefined2 *)(iVar5 + 0x18) = uVar2;
  return 2;
}


