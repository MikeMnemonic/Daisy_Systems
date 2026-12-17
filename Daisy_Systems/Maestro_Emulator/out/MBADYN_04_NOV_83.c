// ---- FUN_00e0_0002 @ 00e0:0002

undefined2 FUN_00e0_0002(undefined4 *param_1)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  undefined1 *puVar4;
  undefined4 uVar5;
  uint uVar6;
  int iVar7;
  undefined4 *puVar8;
  undefined1 *puVar9;
  undefined1 *puVar10;
  undefined2 uVar11;
  undefined2 unaff_DS;
  
  uVar11 = (undefined2)((ulong)param_1 >> 0x10);
  puVar8 = (undefined4 *)param_1;
  uVar6 = *(int *)((int)puVar8 + 10) + *(int *)(puVar8 + 2);
  *(uint *)0x6 = uVar6;
  if (*(uint *)((int)puVar8 + 6) < uVar6) {
    uVar11 = 0xfdf1;
  }
  else {
    iVar7 = *(int *)0x6 * *(int *)((int)puVar8 + 0xe);
    *(int *)0x0 = iVar7;
    uVar6 = SYSL_0087(0,iVar7,0,2,unaff_DS);
    *(uint *)0x8 = uVar6;
    if (uVar6 < 0x8000) {
      puVar3 = (undefined1 *)*param_1;
      puVar9 = (undefined1 *)puVar3;
      puVar4 = (undefined1 *)*(undefined4 *)0x2;
      puVar10 = (undefined1 *)puVar4;
      for (iVar7 = *(int *)((int)puVar8 + 10) * *(int *)((int)puVar8 + 0xe); iVar7 != 0;
          iVar7 = iVar7 + -1) {
        puVar2 = puVar10;
        puVar10 = puVar10 + 1;
        puVar1 = puVar9;
        puVar9 = puVar9 + 1;
        *puVar2 = *puVar1;
      }
      uVar6 = SYSL_0090((int)*param_1,(int)((ulong)*param_1 >> 0x10));
      *(uint *)0x8 = uVar6;
      if (uVar6 < 0x8000) {
        uVar5 = *(undefined4 *)0x2;
        *(int *)param_1 = (int)uVar5;
        *(undefined2 *)((int)puVar8 + 2) = (int)((ulong)uVar5 >> 0x10);
        *(undefined2 *)((int)puVar8 + 10) = *(undefined2 *)0x6;
        uVar11 = 2;
      }
      else {
        uVar11 = 0xfdef;
      }
    }
    else {
      uVar11 = 0xfdf0;
    }
  }
  return uVar11;
}


// ---- MBADYN_04_NOV_83_00a1 @ 00e0:00a1

int __stdcall16far
MBADYN_04_NOV_83_00a1
          (undefined2 *param_1,byte param_2,undefined4 param_3,char param_4,undefined4 *param_5)

{
  byte bVar1;
  undefined4 uVar2;
  char *pcVar3;
  undefined2 uVar4;
  uint uVar5;
  int iVar6;
  undefined4 *puVar7;
  undefined4 *puVar8;
  char *pcVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  int iVar13;
  undefined2 uVar14;
  
  uVar4 = DAT_00e0_0000;
  uVar10 = (undefined2)((ulong)param_1 >> 0x10);
  *param_1 = 0;
  ((undefined2 *)param_1)[1] = 0;
  *(undefined1 *)0xcb = 0;
  uVar2 = *param_5;
  *(undefined2 *)0xa = (int)uVar2;
  *(undefined2 *)0xc = (int)((ulong)uVar2 >> 0x10);
  *(undefined2 *)0xe = 0;
  while( true ) {
    uVar11 = (undefined2)((ulong)param_5 >> 0x10);
    puVar7 = (undefined4 *)param_5;
    if (*(uint *)(puVar7 + 3) <= *(uint *)0xe) break;
    pcVar3 = (char *)*(undefined4 *)0xa;
    if (*pcVar3 == param_4) break;
    *(int *)0xe = *(int *)0xe + 1;
    UTARI2_0002(*(undefined2 *)((int)puVar7 + 0xe),(char *)pcVar3,(int)((ulong)pcVar3 >> 0x10));
    *(undefined2 *)0xa = puVar7;
    *(undefined2 *)0xc = uVar11;
  }
  *(undefined1 *)0xcb = 0;
  uVar12 = (undefined2)((ulong)param_3 >> 0x10);
  if (*(uint *)0xe < *(uint *)(puVar7 + 3)) {
    if ((param_2 & 1) == 0) goto LAB_00e0_020c;
    uVar11 = (undefined2)((ulong)*(undefined4 *)0xa >> 0x10);
    iVar6 = (int)*(undefined4 *)0xa;
    bVar1 = *(byte *)(iVar6 + 1);
    if ((bVar1 & 2) != 0) {
      uVar2 = *(undefined4 *)(iVar6 + 3);
      iVar13 = (int)((ulong)uVar2 >> 0x10);
      iVar6 = (int)uVar2;
      if (iVar13 != 0 || iVar6 != 0) {
        if ((bVar1 & 4) == 0) {
          uVar5 = SYSL_0090(iVar6,iVar13);
          if (0x7fff < uVar5) {
            return -0x21b;
          }
        }
        else {
          uVar2 = *(undefined4 *)((int)*(undefined4 *)0xa + 3);
          uVar5 = GIOL_006c((int)uVar2,(int)((ulong)uVar2 >> 0x10));
          if (0x7fff < uVar5) {
            return -0x22b;
          }
        }
        uVar11 = (undefined2)((ulong)*(undefined4 *)0xa >> 0x10);
        iVar6 = (int)*(undefined4 *)0xa;
        *(undefined2 *)(iVar6 + 3) = 0;
        *(undefined2 *)(iVar6 + 5) = 0;
      }
    }
    uVar11 = (undefined2)((ulong)*(undefined4 *)0xa >> 0x10);
    iVar6 = (int)*(undefined4 *)0xa;
    *(byte *)(iVar6 + 1) = param_2;
    *(undefined1 *)(iVar6 + 2) = 0xff;
    *(undefined2 *)(iVar6 + 3) = (int)param_3;
    *(undefined2 *)(iVar6 + 5) = uVar12;
  }
  else {
    if (*(uint *)((int)puVar7 + 10) <= *(uint *)(puVar7 + 3)) {
      iVar6 = FUN_00e0_0002(puVar7,uVar11);
      *(int *)0x10 = iVar6;
      if (iVar6 < 0) {
        return iVar6;
      }
      puVar8 = puVar7;
      UTARI2_0002(*(int *)((int)puVar7 + 0xe) * *(int *)(puVar7 + 3),(int)*param_5,
                  (int)((ulong)*param_5 >> 0x10));
      *(undefined2 *)0xa = puVar8;
      *(undefined2 *)0xc = uVar11;
    }
    pcVar3 = (char *)*(undefined4 *)0xa;
    uVar14 = (undefined2)((ulong)pcVar3 >> 0x10);
    pcVar9 = (char *)pcVar3;
    *pcVar3 = param_4;
    pcVar9[1] = param_2;
    pcVar9[2] = -1;
    *(int *)(pcVar9 + 3) = (int)param_3;
    *(undefined2 *)(pcVar9 + 5) = uVar12;
    *(int *)(puVar7 + 3) = *(int *)(puVar7 + 3) + 1;
  }
  *(undefined1 *)0xcb = 0xff;
LAB_00e0_020c:
  if (*(char *)0xcb == -1) {
    uVar2 = *(undefined4 *)0xa;
    *param_1 = (int)uVar2;
    ((undefined2 *)param_1)[1] = (int)((ulong)uVar2 >> 0x10);
  }
  return 2;
}


// ---- FUN_00e0_022b @ 00e0:022b

undefined2 FUN_00e0_022b(int *param_1,char param_2,undefined4 *param_3)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 *puVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  int iVar7;
  undefined2 unaff_DS;
  
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  *param_1 = 0;
  ((int *)param_1)[1] = 0;
  uVar6 = (undefined2)((ulong)param_3 >> 0x10);
  puVar3 = (undefined4 *)param_3;
  if (*(uint *)((int)puVar3 + 10) < *(uint *)(puVar3 + 3)) {
    uVar5 = 0xfde9;
  }
  else {
    uVar1 = *param_3;
    *(undefined2 *)0x12 = (int)uVar1;
    *(undefined2 *)0x14 = (int)((ulong)uVar1 >> 0x10);
    *(undefined2 *)0x16 = 0;
    while (*(uint *)0x16 < *(uint *)(puVar3 + 3)) {
      iVar2 = *(uint *)0x16 * 7;
      iVar7 = (int)((ulong)*(undefined4 *)0x12 >> 0x10);
      iVar4 = (int)*(undefined4 *)0x12;
      if (*(char *)(iVar4 + iVar2) == param_2) {
        *param_1 = iVar4 + iVar2;
        ((int *)param_1)[1] = iVar7;
        break;
      }
      *(int *)0x16 = *(int *)0x16 + 1;
    }
    uVar5 = 2;
  }
  return uVar5;
}


// ---- MBADYN_04_NOV_83_029e @ 00e0:029e

int __stdcall16far
MBADYN_04_NOV_83_029e(undefined1 *param_1,undefined2 *param_2,undefined2 param_3,undefined4 param_4)

{
  undefined4 uVar1;
  undefined2 uVar2;
  int iVar3;
  undefined2 uVar4;
  int iVar5;
  
  uVar2 = DAT_00e0_0000;
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  *param_2 = 0;
  ((undefined2 *)param_2)[1] = 0;
  *param_1 = 0;
  iVar3 = FUN_00e0_022b(0x1a,uVar2,param_3,(int)param_4,(int)((ulong)param_4 >> 0x10));
  *(int *)0x1e = iVar3;
  if (-1 < iVar3) {
    iVar5 = (int)((ulong)*(undefined4 *)0x1a >> 0x10);
    iVar3 = (int)*(undefined4 *)0x1a;
    if (iVar5 != 0 || iVar3 != 0) {
      uVar1 = *(undefined4 *)(iVar3 + 3);
      *param_2 = (int)uVar1;
      ((undefined2 *)param_2)[1] = (int)((ulong)uVar1 >> 0x10);
      *param_1 = *(undefined1 *)((int)*(undefined4 *)0x1a + 1);
    }
    iVar3 = 2;
  }
  return iVar3;
}


// ---- MBADYN_04_NOV_83_0307 @ 00e0:0307

undefined2 __stdcall16far
MBADYN_04_NOV_83_0307(undefined4 param_1,undefined4 param_2,undefined2 param_3,undefined4 param_4)

{
  undefined2 uVar1;
  undefined2 uVar2;
  
  uVar1 = DAT_00e0_0000;
  if (param_4._2_2_ == 0 && (int)param_4 == 0) {
    uVar2 = 0x105;
  }
  else {
    uVar2 = MBADYN_04_NOV_83_029e
                      ((int)param_1,(int)((ulong)param_1 >> 0x10),(int)param_2,
                       (int)((ulong)param_2 >> 0x10),param_3,
                       (int)*(undefined4 *)((int)param_4 + 0x20),
                       (int)((ulong)*(undefined4 *)((int)param_4 + 0x20) >> 0x10));
    *(undefined2 *)0x20 = uVar2;
  }
  return uVar2;
}


// ---- MBADYN_04_NOV_83_0340 @ 00e0:0340

undefined2 __stdcall16far
MBADYN_04_NOV_83_0340(undefined4 param_1,undefined4 param_2,undefined2 param_3,undefined4 param_4)

{
  undefined2 uVar1;
  undefined2 uVar2;
  
  uVar1 = DAT_00e0_0000;
  if (param_4._2_2_ == 0 && (int)param_4 == 0) {
    uVar2 = 0x105;
  }
  else {
    uVar2 = MBADYN_04_NOV_83_029e
                      ((int)param_1,(int)((ulong)param_1 >> 0x10),(int)param_2,
                       (int)((ulong)param_2 >> 0x10),param_3,
                       (int)*(undefined4 *)((int)param_4 + 0x24),
                       (int)((ulong)*(undefined4 *)((int)param_4 + 0x24) >> 0x10));
    *(undefined2 *)0x22 = uVar2;
  }
  return uVar2;
}


// ---- MBADYN_04_NOV_83_0379 @ 00e0:0379

int __stdcall16far MBADYN_04_NOV_83_0379(undefined1 param_1,undefined2 param_2,undefined4 param_3)

{
  undefined2 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = DAT_00e0_0000;
  if (param_3._2_2_ == 0 && (int)param_3 == 0) {
    iVar2 = 0x105;
  }
  else {
    iVar2 = FUN_00e0_022b(0x24,DAT_00e0_0000,param_2,(int)*(undefined4 *)((int)param_3 + 0x20),
                          (int)((ulong)*(undefined4 *)((int)param_3 + 0x20) >> 0x10));
    *(int *)0x28 = iVar2;
    if (-1 < iVar2) {
      iVar3 = (int)((ulong)*(undefined4 *)0x24 >> 0x10);
      iVar2 = (int)*(undefined4 *)0x24;
      if (iVar3 != 0 || iVar2 != 0) {
        *(undefined1 *)(iVar2 + 1) = param_1;
      }
      iVar2 = 2;
    }
  }
  return iVar2;
}


// ---- MBADYN_04_NOV_83_03c6 @ 00e0:03c6

int __stdcall16far MBADYN_04_NOV_83_03c6(undefined1 param_1,undefined2 param_2,undefined4 param_3)

{
  undefined2 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = DAT_00e0_0000;
  if (param_3._2_2_ == 0 && (int)param_3 == 0) {
    iVar2 = 0x105;
  }
  else {
    iVar2 = FUN_00e0_022b(0x2a,DAT_00e0_0000,param_2,(int)*(undefined4 *)((int)param_3 + 0x24),
                          (int)((ulong)*(undefined4 *)((int)param_3 + 0x24) >> 0x10));
    *(int *)0x2e = iVar2;
    if (-1 < iVar2) {
      iVar3 = (int)((ulong)*(undefined4 *)0x2a >> 0x10);
      iVar2 = (int)*(undefined4 *)0x2a;
      if (iVar3 != 0 || iVar2 != 0) {
        *(undefined1 *)(iVar2 + 1) = param_1;
      }
      iVar2 = 2;
    }
  }
  return iVar2;
}


// ---- MBADYN_04_NOV_83_0413 @ 00e0:0413

undefined2 __stdcall16far MBADYN_04_NOV_83_0413(undefined4 param_1)

{
  int *piVar1;
  undefined4 uVar2;
  undefined2 uVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  
  uVar3 = DAT_00e0_0000;
  uVar2 = *(undefined4 *)((int)param_1 + 0x20);
  iVar5 = (int)((ulong)uVar2 >> 0x10);
  iVar4 = (int)uVar2;
  *(int *)0x34 = iVar4;
  *(int *)0x36 = iVar5;
  if ((iVar5 != 0 || iVar4 != 0) && (*(int *)((int)*(undefined4 *)0x34 + 0xc) != 0)) {
    uVar2 = *(undefined4 *)*(undefined4 *)0x34;
    *(undefined2 *)0x30 = (int)uVar2;
    *(undefined2 *)0x32 = (int)((ulong)uVar2 >> 0x10);
    *(undefined2 *)0x38 = 0;
    do {
      if (*(int *)((int)*(undefined4 *)0x34 + 0xc) - 1U < *(uint *)0x38) {
        return 2;
      }
      uVar6 = (undefined2)((ulong)*(undefined4 *)0x30 >> 0x10);
      iVar5 = (int)*(undefined4 *)0x30;
      *(undefined1 *)(iVar5 + 2) = 0;
      uVar7 = (undefined2)((ulong)*(undefined4 *)0x34 >> 0x10);
      iVar4 = (int)*(undefined4 *)0x34;
      UTARI2_0002(*(undefined2 *)(iVar4 + 0xe),iVar5,uVar6);
      *(int *)0x30 = iVar4;
      *(undefined2 *)0x32 = uVar7;
      piVar1 = (int *)0x38;
      *piVar1 = *piVar1 + 1;
    } while (*piVar1 != 0);
  }
  return 2;
}


// ---- FUN_00e0_048c @ 00e0:048c

void FUN_00e0_048c(int param_1,undefined4 param_2,byte param_3,undefined4 param_4)

{
  uint *puVar1;
  int *piVar2;
  uint uVar3;
  undefined4 uVar4;
  int iVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 unaff_DS;
  
  uVar7 = (undefined2)((ulong)param_4 >> 0x10);
  iVar5 = (int)param_4;
  uVar4 = *(undefined4 *)(iVar5 + 0x18);
  *(undefined2 *)0x44 = (int)uVar4;
  *(undefined2 *)0x46 = (int)((ulong)uVar4 >> 0x10);
  uVar4 = *(undefined4 *)(iVar5 + 0x10);
  *(undefined2 *)0x3c = (int)uVar4;
  *(undefined2 *)0x3e = (int)((ulong)uVar4 >> 0x10);
  *(undefined1 *)0xcc = 0;
  do {
    if (param_3 <= *(byte *)0xcc) {
      return;
    }
    uVar8 = (undefined2)((ulong)param_2 >> 0x10);
    puVar1 = (uint *)((int)param_2 + (uint)*(byte *)0xcc * 4);
    *(int *)0x48 = (int)puVar1;
    *(undefined2 *)0x4a = uVar8;
    uVar3 = *puVar1;
    if (uVar3 < *(uint *)(iVar5 + 0xe)) {
      uVar8 = (undefined2)((ulong)*(undefined4 *)0x3c >> 0x10);
      iVar6 = (int)*(undefined4 *)0x3c + uVar3 * 0x12;
      *(int *)0x40 = iVar6;
      *(undefined2 *)0x42 = uVar8;
      if (*(uint *)((int)*(undefined4 *)0x48 + 2) <= *(uint *)(iVar6 + 2)) {
        if (param_1 == -1) {
          uVar8 = (undefined2)((ulong)*(undefined4 *)0x40 >> 0x10);
          iVar6 = (int)*(undefined4 *)0x40;
          if (*(int *)(iVar6 + 0xc) != 0) {
            piVar2 = (int *)(iVar6 + 0xc);
            *piVar2 = *piVar2 + -1;
            goto LAB_00e0_0528;
          }
        }
        if (param_1 == 1) {
          uVar8 = (undefined2)((ulong)*(undefined4 *)0x40 >> 0x10);
          iVar6 = (int)*(undefined4 *)0x40;
          if (*(int *)(iVar6 + 0xc) != -1) {
            piVar2 = (int *)(iVar6 + 0xc);
            *piVar2 = *piVar2 + 1;
          }
        }
      }
    }
LAB_00e0_0528:
    *(char *)0xcc = *(char *)0xcc + '\x01';
  } while( true );
}


// ---- MBADYN_04_NOV_83_0532 @ 00e0:0532

void __stdcall16far MBADYN_04_NOV_83_0532(undefined4 param_1,undefined2 param_2,undefined4 param_3)

{
  undefined4 uVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  
  uVar2 = DAT_00e0_0000;
  uVar3 = (undefined2)((ulong)param_3 >> 0x10);
  uVar1 = *(undefined4 *)((int)param_3 + 0x2c);
  *(undefined2 *)0x4c = (int)uVar1;
  *(undefined2 *)0x4e = (int)((ulong)uVar1 >> 0x10);
  FUN_00e0_048c(0xffff,(int)param_1,(int)((ulong)param_1 >> 0x10),param_2,(int)param_3,uVar3);
  return;
}


// ---- MBADYN_04_NOV_83_0562 @ 00e0:0562

void __stdcall16far MBADYN_04_NOV_83_0562(undefined4 param_1,undefined2 param_2,undefined4 param_3)

{
  undefined4 uVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  
  uVar2 = DAT_00e0_0000;
  uVar3 = (undefined2)((ulong)param_3 >> 0x10);
  uVar1 = *(undefined4 *)((int)param_3 + 0x2c);
  *(undefined2 *)0x50 = (int)uVar1;
  *(undefined2 *)0x52 = (int)((ulong)uVar1 >> 0x10);
  FUN_00e0_048c(1,(int)param_1,(int)((ulong)param_1 >> 0x10),param_2,(int)param_3,uVar3);
  return;
}


// ---- MBADYN_04_NOV_83_0592 @ 00e0:0592

undefined2 __stdcall16far MBADYN_04_NOV_83_0592(undefined4 param_1)

{
  undefined4 uVar1;
  undefined2 uVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  
  uVar2 = DAT_00e0_0000;
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  uVar8 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0x2c) >> 0x10);
  iVar5 = (int)*(undefined4 *)(iVar4 + 0x2c);
  *(int *)0x5e = iVar5;
  *(undefined2 *)0x60 = uVar8;
  if (*(char *)(iVar5 + 5) != -1) {
    uVar1 = *(undefined4 *)(iVar4 + 0x18);
    *(undefined2 *)0x58 = (int)uVar1;
    *(undefined2 *)0x5a = (int)((ulong)uVar1 >> 0x10);
    uVar1 = *(undefined4 *)(iVar4 + 0x10);
    *(undefined2 *)0x54 = (int)uVar1;
    *(undefined2 *)0x56 = (int)((ulong)uVar1 >> 0x10);
    *(undefined2 *)0x5c = 0;
    while (*(uint *)0x5c < *(uint *)(iVar4 + 0xe)) {
      iVar5 = *(uint *)0x5c * 0x12;
      uVar1 = *(undefined4 *)((int)*(undefined4 *)0x54 + iVar5 + 8);
      if ((int)((ulong)uVar1 >> 0x10) != 0 || (int)uVar1 != 0) {
        uVar8 = (undefined2)((ulong)*(undefined4 *)0x54 >> 0x10);
        iVar6 = (int)*(undefined4 *)0x54;
        if ((*(int *)(iVar6 + iVar5 + 0xc) == 0) &&
           (*(int *)(iVar6 + iVar5 + 0x10) != 0 || *(int *)(iVar6 + iVar5 + 0xe) != 0)) {
          uVar1 = *(undefined4 *)(iVar6 + iVar5 + 8);
          uVar3 = SYSL_0090((int)uVar1,(int)((ulong)uVar1 >> 0x10));
          if (0x7fff < uVar3) {
            return 0xfdd7;
          }
          iVar5 = *(int *)0x5c;
          uVar8 = (undefined2)((ulong)*(undefined4 *)0x54 >> 0x10);
          iVar6 = (int)*(undefined4 *)0x54;
          *(undefined2 *)(iVar6 + iVar5 * 0x12 + 8) = 0;
          *(undefined2 *)(iVar6 + iVar5 * 0x12 + 10) = 0;
        }
      }
      *(int *)0x5c = *(int *)0x5c + 1;
    }
  }
  return 2;
}


// ---- MBADYN_04_NOV_83_064a @ 00e0:064a

undefined2 __stdcall16far MBADYN_04_NOV_83_064a(int param_1,undefined4 param_2)

{
  undefined4 uVar1;
  undefined2 uVar2;
  uint uVar3;
  undefined2 uVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  
  uVar2 = DAT_00e0_0000;
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  uVar1 = *(undefined4 *)((int)param_2 + 0x18);
  *(undefined2 *)0x6c = (int)uVar1;
  *(undefined2 *)0x6e = (int)((ulong)uVar1 >> 0x10);
  uVar1 = *(undefined4 *)((int)param_2 + 0x10);
  uVar6 = (undefined2)((ulong)uVar1 >> 0x10);
  iVar5 = (int)uVar1;
  *(int *)0x64 = iVar5;
  *(undefined2 *)0x66 = uVar6;
  iVar5 = iVar5 + param_1 * 0x12;
  *(int *)0x68 = iVar5;
  *(undefined2 *)0x6a = uVar6;
  if (*(int *)(iVar5 + 10) == 0 && *(int *)(iVar5 + 8) == 0) {
    uVar6 = *(undefined2 *)(iVar5 + 2);
    *(undefined2 *)0x78 = uVar6;
    uVar3 = SYSL_0087(0,uVar6,0,0x74,uVar2);
    if (0x7fff < uVar3) {
      return 0xfdd8;
    }
    uVar7 = (undefined2)((ulong)*(undefined4 *)0x74 >> 0x10);
    uVar4 = (undefined2)*(undefined4 *)0x74;
    uVar8 = (undefined2)((ulong)*(undefined4 *)0x68 >> 0x10);
    iVar5 = (int)*(undefined4 *)0x68;
    *(undefined2 *)(iVar5 + 8) = uVar4;
    *(undefined2 *)(iVar5 + 10) = uVar7;
    uVar6 = *(undefined2 *)(iVar5 + 0x10);
    *(undefined2 *)0x70 = *(undefined2 *)(iVar5 + 0xe);
    *(undefined2 *)0x72 = uVar6;
    uVar1 = *(undefined4 *)((int)*(undefined4 *)0x6c + 0x10);
    uVar6 = (undefined2)((ulong)*(undefined4 *)0x6c >> 0x10);
    iVar5 = (int)*(undefined4 *)0x6c;
    iVar5 = FILEL_003f(0xcd,uVar2,0x78,uVar2,uVar4,uVar7,0x70,uVar2,*(undefined2 *)(iVar5 + 0x14),
                       *(undefined2 *)(iVar5 + 0x16),(int)uVar1,(int)((ulong)uVar1 >> 0x10));
    *(int *)0x7a = iVar5;
    if ((iVar5 < 0) || (*(int *)((int)*(undefined4 *)0x68 + 2) != *(int *)0x78)) {
      return 0xfdf9;
    }
  }
  return 2;
}


// ---- FUN_00e0_0726 @ 00e0:0726

undefined2 FUN_00e0_0726(int *param_1,undefined4 *param_2)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  undefined4 uVar4;
  undefined1 *puVar5;
  int iVar6;
  uint uVar7;
  undefined2 uVar8;
  undefined1 *puVar9;
  undefined1 *puVar10;
  undefined2 unaff_DS;
  
  iVar6 = *param_1;
  *(int *)0x80 = iVar6 + 1;
  iVar6 = (iVar6 + 1) * 0x12;
  *(int *)0x82 = iVar6;
  iVar6 = SYSL_0087(0,iVar6,0,0x7c,unaff_DS);
  if (iVar6 < 0) {
LAB_00e0_07b8:
    uVar8 = 0xfdd2;
  }
  else {
    uVar4 = *(undefined4 *)0x7c;
    puVar9 = (undefined1 *)((int)uVar4 + *param_1 * 0x12);
    for (iVar6 = 0x12; iVar6 != 0; iVar6 = iVar6 + -1) {
      puVar2 = puVar9;
      puVar9 = puVar9 + 1;
      *puVar2 = 0;
    }
    if ((int)((ulong)*param_2 >> 0x10) != 0 || (int)*param_2 != 0) {
      puVar2 = (undefined1 *)*param_2;
      puVar9 = (undefined1 *)puVar2;
      puVar5 = (undefined1 *)*(undefined4 *)0x7c;
      puVar10 = (undefined1 *)puVar5;
      for (iVar6 = *param_1 * 0x12; iVar6 != 0; iVar6 = iVar6 + -1) {
        puVar3 = puVar10;
        puVar10 = puVar10 + 1;
        puVar1 = puVar9;
        puVar9 = puVar9 + 1;
        *puVar3 = *puVar1;
      }
      uVar7 = SYSL_0090((int)*param_2,(int)((ulong)*param_2 >> 0x10));
      if (0x7fff < uVar7) {
        uVar8 = SYSL_0090((int)*(undefined4 *)0x7c,(int)((ulong)*(undefined4 *)0x7c >> 0x10));
        *(undefined2 *)0x84 = uVar8;
        goto LAB_00e0_07b8;
      }
    }
    *param_1 = *(int *)0x80;
    uVar4 = *(undefined4 *)0x7c;
    *(int *)param_2 = (int)uVar4;
    *(undefined2 *)((int)(undefined4 *)param_2 + 2) = (int)((ulong)uVar4 >> 0x10);
    uVar8 = 2;
  }
  return uVar8;
}


// ---- MBADYN_04_NOV_83_07dd @ 00e0:07dd

int __stdcall16far
MBADYN_04_NOV_83_07dd(undefined2 *param_1,byte param_2,undefined4 param_3,undefined4 param_4)

{
  char *pcVar1;
  undefined1 *puVar2;
  char *pcVar3;
  byte bVar4;
  undefined1 *puVar5;
  undefined2 *puVar6;
  char *pcVar7;
  char *pcVar8;
  byte *pbVar9;
  undefined4 uVar10;
  undefined2 uVar11;
  int iVar12;
  uint uVar13;
  int iVar14;
  undefined2 *puVar15;
  int iVar16;
  char *pcVar17;
  undefined1 *puVar18;
  char *pcVar19;
  byte *pbVar20;
  undefined2 uVar21;
  undefined2 uVar22;
  undefined2 uVar23;
  undefined2 uVar24;
  undefined2 uVar25;
  
  uVar11 = DAT_00e0_0000;
  uVar21 = (undefined2)((ulong)param_4 >> 0x10);
  iVar14 = (int)param_4;
  *(undefined2 *)0x86 = *(undefined2 *)(iVar14 + 4);
  iVar12 = FUN_00e0_0726(iVar14 + 4,uVar21,iVar14 + 6,uVar21);
  *(int *)0x9e = iVar12;
  if (-1 < iVar12) {
    uVar22 = (undefined2)((ulong)param_3 >> 0x10);
    MBACCS_21_JUN_84_0783(0x8a,uVar11,0xce,uVar11,(int)param_3,uVar22);
    if (*(int *)0x8c == 0 && *(int *)0x8a == 0) {
      *(undefined2 *)0x8a = 0xd0;
      *(undefined2 *)0x8c = uVar11;
    }
    *(int *)0x90 = (uint)param_2 * 4;
    iVar12 = (uint)param_2 * 4 + *(byte *)*(undefined4 *)0x8a + 0x1a;
    *(int *)0x8e = iVar12;
    uVar13 = SYSL_0087(0,iVar12,0,0x92,uVar11);
    if (uVar13 < 0x8000) {
      puVar5 = (undefined1 *)*(undefined4 *)0x92;
      puVar18 = (undefined1 *)puVar5;
      for (iVar12 = *(int *)0x8e; iVar12 != 0; iVar12 = iVar12 + -1) {
        puVar2 = puVar18;
        puVar18 = puVar18 + 1;
        *puVar2 = 0;
      }
      puVar6 = (undefined2 *)*(undefined4 *)0x92;
      uVar23 = (undefined2)((ulong)puVar6 >> 0x10);
      puVar15 = (undefined2 *)puVar6;
      *puVar6 = *(undefined2 *)0x8e;
      puVar15[1] = (uint)*(byte *)0xce;
      *(byte *)((int)puVar15 + 5) = param_2;
      *(undefined2 *)0x96 = puVar15 + 6;
      *(undefined2 *)0x98 = uVar23;
      puVar15[6] = 0xffff;
      puVar15[7] = 0xffff;
      uVar23 = (undefined2)((ulong)*(undefined4 *)0x92 >> 0x10);
      iVar12 = (int)*(undefined4 *)0x92;
      puVar15 = (undefined2 *)(iVar12 + 0x10);
      *(undefined2 *)0x96 = puVar15;
      *(undefined2 *)0x98 = uVar23;
      *puVar15 = 0xffff;
      *(undefined2 *)(iVar12 + 0x12) = 0xffff;
      uVar23 = (undefined2)((ulong)*(undefined4 *)0x92 >> 0x10);
      iVar12 = (int)*(undefined4 *)0x92;
      puVar15 = (undefined2 *)(iVar12 + 0x14);
      *(undefined2 *)0x96 = puVar15;
      *(undefined2 *)0x98 = uVar23;
      *puVar15 = 0xffff;
      *(undefined2 *)(iVar12 + 0x16) = 0xffff;
      uVar24 = (undefined2)((ulong)*(undefined4 *)0x92 >> 0x10);
      uVar23 = (undefined2)*(undefined4 *)0x92;
      UTARI2_0002(0x18,uVar23,uVar24);
      *(undefined2 *)0x96 = uVar23;
      *(undefined2 *)0x98 = uVar24;
      pcVar7 = (char *)*(undefined4 *)0x8a;
      pcVar17 = (char *)pcVar7;
      pcVar8 = (char *)*(undefined4 *)0x96;
      pcVar19 = (char *)pcVar8;
      for (uVar13 = (uint)(byte)(*pcVar7 + 1); uVar13 != 0; uVar13 = uVar13 - 1) {
        pcVar3 = pcVar19;
        pcVar19 = pcVar19 + 1;
        pcVar1 = pcVar17;
        pcVar17 = pcVar17 + 1;
        *pcVar3 = *pcVar1;
      }
      pbVar9 = (byte *)*(undefined4 *)0x96;
      uVar23 = (undefined2)((ulong)pbVar9 >> 0x10);
      bVar4 = *pbVar9;
      pbVar20 = (byte *)pbVar9 + bVar4 + 1;
      *(int *)0x96 = (int)pbVar20;
      *(undefined2 *)0x98 = uVar23;
      *pbVar20 = param_2;
      pbVar20 = (byte *)pbVar9 + bVar4 + 2;
      for (iVar12 = *(int *)0x90; iVar12 != 0; iVar12 = iVar12 + -1) {
        pbVar9 = pbVar20;
        pbVar20 = pbVar20 + 1;
        *pbVar9 = 0xff;
      }
      uVar23 = (undefined2)((ulong)*(undefined4 *)(iVar14 + 6) >> 0x10);
      iVar12 = (int)*(undefined4 *)(iVar14 + 6);
      *(int *)0x9a = iVar12;
      *(undefined2 *)0x9c = uVar23;
      puVar18 = (undefined1 *)(iVar12 + *(int *)0x86 * 0x12);
      for (iVar12 = 0x12; iVar12 != 0; iVar12 = iVar12 + -1) {
        puVar5 = puVar18;
        puVar18 = puVar18 + 1;
        *puVar5 = 0;
      }
      iVar12 = *(int *)0x86 * 0x12;
      uVar23 = *(undefined2 *)0x8e;
      uVar24 = (undefined2)((ulong)*(undefined4 *)0x9a >> 0x10);
      iVar16 = (int)*(undefined4 *)0x9a;
      *(undefined2 *)(iVar16 + iVar12) = uVar23;
      *(undefined2 *)(iVar16 + iVar12 + 2) = uVar23;
      uVar25 = (undefined2)((ulong)*(undefined4 *)0x92 >> 0x10);
      uVar23 = (undefined2)*(undefined4 *)0x92;
      *(undefined2 *)(iVar16 + iVar12 + 8) = uVar23;
      *(undefined2 *)(iVar16 + iVar12 + 10) = uVar25;
      *(undefined2 *)0x88 = 0;
      iVar12 = MBACCS_21_JUN_84_066c(0x86,uVar11,uVar23,uVar25,(int)param_3,uVar22,iVar14,uVar21);
      *(int *)0x9e = iVar12;
      if (-1 < iVar12) {
        uVar10 = *(undefined4 *)0x92;
        *param_1 = (int)uVar10;
        ((undefined2 *)param_1)[1] = (int)((ulong)uVar10 >> 0x10);
        iVar12 = 2;
      }
    }
    else {
      iVar12 = -0x22f;
    }
  }
  return iVar12;
}


// ---- MBADYN_04_NOV_83_09b7 @ 00e0:09b7

int __stdcall16far
MBADYN_04_NOV_83_09b7(undefined4 param_1,byte param_2,byte *param_3,undefined4 param_4)

{
  byte bVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  undefined4 uVar4;
  undefined2 *puVar5;
  undefined2 uVar6;
  int iVar7;
  uint uVar8;
  int iVar9;
  byte *pbVar10;
  undefined2 *puVar11;
  undefined1 *puVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  
  uVar6 = DAT_00e0_0000;
  uVar13 = (undefined2)((ulong)param_4 >> 0x10);
  iVar9 = (int)param_4;
  *(undefined2 *)0xac = *(undefined2 *)(iVar9 + 0xe);
  iVar7 = FUN_00e0_0726(iVar9 + 0xe,uVar13,iVar9 + 0x10,uVar13);
  *(int *)0xc8 = iVar7;
  if (-1 < iVar7) {
    *(undefined2 *)0xa8 = 0x27;
    *(int *)0xaa = (uint)param_2 * 0x27;
    uVar8 = SYSL_0087(0,(uint)param_2 * 0x27,0,0xa4,uVar6);
    if (uVar8 < 0x8000) {
      puVar3 = (undefined1 *)*(undefined4 *)0xa4;
      puVar12 = (undefined1 *)puVar3;
      for (iVar7 = *(int *)0xaa; iVar7 != 0; iVar7 = iVar7 + -1) {
        puVar2 = puVar12;
        puVar12 = puVar12 + 1;
        *puVar2 = 0;
      }
      uVar14 = (undefined2)((ulong)*(undefined4 *)(iVar9 + 0x10) >> 0x10);
      iVar7 = (int)*(undefined4 *)(iVar9 + 0x10);
      *(int *)0xb4 = iVar7;
      *(undefined2 *)0xb6 = uVar14;
      puVar12 = (undefined1 *)(iVar7 + *(int *)0xac * 0x12);
      for (iVar7 = 0x12; iVar7 != 0; iVar7 = iVar7 + -1) {
        puVar3 = puVar12;
        puVar12 = puVar12 + 1;
        *puVar3 = 0;
      }
      iVar7 = *(int *)0xac * 0x12;
      uVar13 = *(undefined2 *)0xaa;
      uVar14 = (undefined2)((ulong)*(undefined4 *)0xb4 >> 0x10);
      iVar9 = (int)*(undefined4 *)0xb4;
      *(undefined2 *)(iVar9 + iVar7) = uVar13;
      *(undefined2 *)(iVar9 + iVar7 + 2) = uVar13;
      uVar4 = *(undefined4 *)0xa4;
      *(undefined2 *)(iVar9 + iVar7 + 8) = (int)uVar4;
      *(undefined2 *)(iVar9 + iVar7 + 10) = (int)((ulong)uVar4 >> 0x10);
      *(undefined2 *)(iVar9 + iVar7 + 0xe) = 0;
      *(undefined2 *)(iVar9 + iVar7 + 0x10) = 0;
      uVar13 = (undefined2)((ulong)param_3 >> 0x10);
      pbVar10 = (byte *)param_3;
      UTARI2_0002(0x18,pbVar10,uVar13);
      *(undefined2 *)0xbc = pbVar10;
      *(undefined2 *)0xbe = uVar13;
      *(int *)0xc0 = (int)(pbVar10 + *pbVar10 + 1);
      *(undefined2 *)0xc2 = uVar13;
      *(undefined1 *)0xcf = 0;
      *(undefined2 *)0xae = 0;
      uVar4 = *(undefined4 *)0xa4;
      *(undefined2 *)0xa0 = (int)uVar4;
      *(undefined2 *)0xa2 = (int)((ulong)uVar4 >> 0x10);
      while (*(byte *)0xcf < param_2) {
        puVar5 = (undefined2 *)*(undefined4 *)0xa0;
        uVar13 = (undefined2)((ulong)puVar5 >> 0x10);
        puVar11 = (undefined2 *)puVar5;
        *puVar5 = *(undefined2 *)0xa8;
        *(undefined1 *)(puVar11 + 1) = 1;
        UTARI2_0002(0x17,puVar11,uVar13);
        *(undefined2 *)0xb8 = puVar11;
        *(undefined2 *)0xba = uVar13;
        *(undefined1 *)puVar11 = 1;
        bVar1 = *(byte *)0xcf;
        *(undefined1 *)((int)puVar11 + 1) = *(undefined1 *)((int)param_1 + (uint)bVar1);
        uVar13 = (undefined2)((ulong)*(undefined4 *)0xc0 >> 0x10);
        iVar7 = (int)*(undefined4 *)0xc0 + (uint)bVar1 * 4;
        puVar11 = (undefined2 *)(iVar7 + 1);
        *(int *)0xc4 = (int)puVar11;
        *(undefined2 *)0xc6 = uVar13;
        *puVar11 = *(undefined2 *)0xac;
        iVar9 = *(int *)0xae;
        *(int *)(iVar7 + 3) = iVar9;
        iVar9 = iVar9 + *(int *)0xa8;
        *(int *)0xae = iVar9;
        uVar4 = *(undefined4 *)0xa4;
        *(int *)0xa0 = (int)uVar4 + iVar9;
        *(undefined2 *)0xa2 = (int)((ulong)uVar4 >> 0x10);
        *(char *)0xcf = *(char *)0xcf + '\x01';
      }
      iVar7 = 2;
    }
    else {
      iVar7 = -0x22f;
    }
  }
  return iVar7;
}


