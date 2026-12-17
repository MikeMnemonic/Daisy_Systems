// ---- DSHWIR_15_MAY_84_0000 @ 00d3:0000

uint __stdcall16far DSHWIR_15_MAY_84_0000(byte *param_1,undefined2 param_2,undefined2 param_3)

{
  undefined2 uVar1;
  int iVar2;
  byte *pbVar3;
  uint unaff_DI;
  undefined2 uVar4;
  byte in_stack_00000014;
  uint in_stack_00000016;
  int in_stack_00000018;
  
  FUN_00d3_05a8();
  FUN_00d3_05e0();
  if ((in_stack_00000014 & 0xf) < 3) {
    UNK_00d2_0021 = in_stack_00000016 & 0xe000;
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    UNK_00d2_0000 = param_3;
    UNK_00d2_0002 = param_2;
    for (pbVar3 = (byte *)param_1; (*pbVar3 & 0x7f) != 4; pbVar3 = pbVar3 + 4) {
      iVar2 = *(int *)(pbVar3 + 1);
      if (iVar2 != 0) {
        if (3 < (*pbVar3 & 0x7f)) {
          return 2;
        }
        if ((((in_stack_00000018 != -1) || ((*pbVar3 & 0x80) == 0)) &&
            (uVar1 = FUN_00d3_0296(iVar2), iVar2 != 0)) && (UNK_00d2_0005 == -1)) {
          if ((in_stack_00000018 != -1) && (FUN_00d3_00fc(uVar1), 0x7fff < unaff_DI)) {
            return unaff_DI;
          }
          if (((*pbVar3 & 0x80) == 0) && (iVar2 != 0)) {
            FUN_00d3_00a1();
          }
        }
        FUN_00d3_0261();
      }
    }
  }
  return 2;
}


// ---- FUN_00d3_00a1 @ 00d3:00a1

void __cdecl16near FUN_00d3_00a1(void)

{
  char cVar1;
  uint uVar2;
  int in_CX;
  undefined2 in_BX;
  int unaff_BP;
  byte unaff_SI;
  undefined2 unaff_ES;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  
  FUN_00d3_0601();
  if (*(char *)0x4 == -1) {
    FUN_00d3_0658(unaff_ES,in_BX);
    in_CX = in_CX + -1;
    if (in_CX == 0) {
      return;
    }
  }
  if (unaff_SI < 2) {
    cVar1 = '\x03';
  }
  else {
    cVar1 = '\x06';
  }
  uVar2 = (uint)(byte)(cVar1 + *(char *)(unaff_BP + 0x18));
  do {
    FUN_00d3_0658(uVar2,unaff_ES,in_BX);
    in_CX = in_CX + -1;
  } while (in_CX != 0);
  return;
}


// ---- FUN_00d3_00fc @ 00d3:00fc

undefined4 FUN_00d3_00fc(void)

{
  int in_AX;
  int in_CX;
  int in_DX;
  int unaff_BP;
  uint unaff_SI;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  int iVar1;
  int iVar2;
  int iVar3;
  
                    /* WARNING: Switch is manually overridden */
  iVar2 = in_DX;
  iVar3 = in_AX;
  switch((undefined4)*(undefined2 *)((unaff_SI & 0xff) * 2 + 0x35)) {
  case 0xd30110:
    break;
  case 0xd30115:
    iVar3 = (in_AX - in_CX) + 1;
    break;
  case 0xd30124:
    goto LAB_00d3_012e;
  case 0xd30129:
    iVar2 = (in_DX - in_CX) + 1;
LAB_00d3_012e:
    iVar1 = in_CX;
    in_CX = 1;
    goto LAB_00d3_0133;
  }
  iVar1 = 1;
LAB_00d3_0133:
  DSHOVR_18_DEC_84_0387
            (*(undefined2 *)(unaff_BP + 0x1c),iVar1,in_CX,iVar2,iVar3,
             (int)*(undefined4 *)(unaff_BP + 0x14),
             (int)((ulong)*(undefined4 *)(unaff_BP + 0x14) >> 0x10));
  return CONCAT22(in_DX,in_AX);
}


// ---- DSHWIR_15_MAY_84_0144 @ 00d3:0144

void __stdcall16far DSHWIR_15_MAY_84_0144(byte *param_1,undefined2 param_2,undefined2 param_3)

{
  int iVar1;
  byte *pbVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  pbVar2 = (byte *)param_1;
  UNK_00d2_0000 = param_3;
  UNK_00d2_0002 = param_2;
  do {
    if ((*pbVar2 & 0x7f) == 4) {
      return;
    }
    iVar1 = *(int *)(pbVar2 + 1);
    if (iVar1 != 0) {
      if (3 < (*pbVar2 & 0x7f)) {
        return;
      }
      if ((((*pbVar2 & 0x80) == 0) && (FUN_00d3_0296(iVar1), iVar1 != 0)) && (UNK_00d2_0005 == -1))
      {
        FUN_00d3_019a();
      }
      FUN_00d3_0261();
    }
    pbVar2 = pbVar2 + 4;
  } while( true );
}


// ---- FUN_00d3_019a @ 00d3:019a

void __cdecl16near FUN_00d3_019a(void)

{
  int *piVar1;
  uint uVar2;
  uint in_AX;
  uint uVar3;
  int iVar4;
  int in_CX;
  int iVar5;
  int in_DX;
  int extraout_DX;
  int *piVar6;
  undefined2 unaff_ES;
  undefined2 unaff_DS;
  bool bVar7;
  
  if (*(int *)0x17 == 0) {
    FUN_00d3_05a8();
    FUN_00d3_05e0();
    in_DX = extraout_DX;
  }
  FUN_00d3_0601();
  do {
    uVar2 = *(uint *)((in_DX << 8 | in_AX) << 1);
    uVar3 = uVar2 & 0x1fff;
    *(uint *)0xc = uVar3;
    if ((uVar3 < *(uint *)0x13) || (*(uint *)0x1f <= (uVar2 & 0x7ff))) {
LAB_00d3_020a:
      *(undefined2 *)0x21 = 0;
    }
    else {
      iVar4 = *(int *)0xc - *(int *)0x13;
      bVar7 = iVar4 == 0;
      *(int *)0xc = iVar4;
      piVar6 = (int *)*(undefined2 *)0x1d;
      iVar5 = *(int *)0x15;
      do {
        if (iVar5 == 0) break;
        iVar5 = iVar5 + -1;
        piVar1 = piVar6;
        piVar6 = piVar6 + 1;
        bVar7 = iVar4 == *piVar1;
      } while (!bVar7);
      if ((!bVar7) || (*(int *)0x15 - iVar5 == 1)) goto LAB_00d3_020a;
      FUN_00d3_021d();
    }
    FUN_00d3_0736();
    in_CX = in_CX + -1;
    if (in_CX == 0) {
      return;
    }
  } while( true );
}


// ---- FUN_00d3_021d @ 00d3:021d

void __cdecl16near FUN_00d3_021d(void)

{
  uint in_CX;
  byte unaff_SI;
  undefined2 unaff_DS;
  
  *(undefined2 *)0x21 = 0;
  if (unaff_SI < 2) {
    if ((in_CX < 0x4c) && ((unaff_SI & 1) != 0)) {
      *(undefined2 *)0x21 = 0x800;
    }
  }
  else if ((in_CX < 0x4c) && ((unaff_SI & 1) != 0)) {
    *(undefined2 *)0x21 = 0x1000;
  }
  return;
}


// ---- FUN_00d3_0261 @ 00d3:0261

void FUN_00d3_0261(void)

{
  int in_CX;
  byte unaff_SI;
  undefined2 unaff_DS;
  
                    /* WARNING: Switch is manually overridden */
  switch((undefined4)*(undefined2 *)((uint)unaff_SI * 2 + 0x25)) {
  case 0xd3026b:
    *(int *)0x0 = *(int *)0x0 + in_CX;
    break;
  case 0xd30276:
    *(int *)0x0 = *(int *)0x0 - in_CX;
    break;
  case 0xd30281:
    *(int *)0x2 = *(int *)0x2 + in_CX;
    break;
  case 0xd3028c:
    *(int *)0x2 = *(int *)0x2 - in_CX;
  }
  return;
}


// ---- FUN_00d3_0296 @ 00d3:0296

void __cdecl16near FUN_00d3_0296(void)

{
  int iVar1;
  int in_CX;
  int unaff_BP;
  undefined2 unaff_SI;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  
  iVar1 = *(int *)((int)*(undefined4 *)(unaff_BP + 0x14) + 0x18);
  *(int *)0x23 = iVar1;
  if (((iVar1 == 1) || (FUN_00d3_02f4(), in_CX != 0)) && (FUN_00d3_03de(), *(char *)0x5 != '\0')) {
    if ((char)((uint)unaff_SI >> 8) == '\0') {
      *(undefined1 *)0x4 = 0xff;
    }
    else {
      FUN_00d3_042b();
      if (*(char *)0x5 == '\0') {
        return;
      }
      *(undefined1 *)0x4 = 0;
    }
    FUN_00d3_04c4();
    if ((in_CX != 0) && (FUN_00d3_0542(), in_CX != 0)) {
      FUN_00d3_03c0();
    }
  }
  return;
}


// ---- FUN_00d3_02f4 @ 00d3:02f4

undefined4 __cdecl16near FUN_00d3_02f4(void)

{
  long lVar1;
  undefined2 in_AX;
  uint uVar2;
  int iVar3;
  uint uVar4;
  uint uVar5;
  uint uVar6;
  uint in_CX;
  uint uVar7;
  undefined2 in_DX;
  uint unaff_SI;
  undefined2 unaff_DS;
  uint in_stack_00000000;
  
  if (in_CX < *(uint *)0x23) {
    return CONCAT22(in_DX,in_AX);
  }
  uVar2 = 0;
  if (*(uint *)0x0 / *(uint *)0x23 != 0) {
    uVar2 = (*(uint *)0x0 / *(uint *)0x23) * *(int *)0x23;
  }
  iVar3 = 0;
  if (*(uint *)0x2 / *(uint *)0x23 != 0) {
    iVar3 = (*(uint *)0x2 / *(uint *)0x23) * *(int *)0x23;
  }
  uVar4 = FUN_00d3_0381(iVar3);
  uVar5 = uVar4 / *(uint *)0x23;
  lVar1 = CONCAT22(uVar4 % *(uint *)0x23,uVar5);
  if (uVar5 != 0) {
    lVar1 = (ulong)uVar5 * (ulong)*(uint *)0x23;
  }
  uVar5 = (uint)lVar1;
  uVar4 = in_stack_00000000;
  if (1 < unaff_SI) {
    uVar4 = uVar2;
    uVar2 = in_stack_00000000;
  }
  uVar6 = uVar5;
  uVar7 = uVar4;
  if (uVar5 < uVar4) {
    uVar6 = uVar4;
    uVar7 = uVar5;
  }
  if (*(uint *)0x23 <= uVar6 - uVar7) {
    if (unaff_SI < 2) {
      return CONCAT22(uVar2,uVar4);
    }
    return CONCAT22(uVar4,uVar2);
  }
  return CONCAT22((int)((ulong)lVar1 >> 0x10),uVar4);
}


// ---- FUN_00d3_0381 @ 00d3:0381

int FUN_00d3_0381(void)

{
  int in_AX;
  int iVar1;
  int in_CX;
  byte unaff_SI;
  undefined2 unaff_DS;
  
                    /* WARNING: Switch is manually overridden */
  switch((undefined4)*(undefined2 *)((uint)unaff_SI * 2 + 0x3d)) {
  case 0xd3038b:
    iVar1 = in_AX + in_CX;
    break;
  case 0xd30390:
    iVar1 = in_AX - in_CX;
    break;
  case 0xd30395:
    iVar1 = in_AX + in_CX;
    break;
  case 0xd3039a:
    iVar1 = in_AX - in_CX;
  }
  return iVar1;
}


// ---- FUN_00d3_039e @ 00d3:039e

undefined4 __cdecl16near FUN_00d3_039e(void)

{
  uint in_AX;
  uint in_DX;
  undefined2 unaff_DS;
  
  return CONCAT22(in_DX / *(uint *)0x23,in_AX / *(uint *)0x23);
}


// ---- FUN_00d3_03c0 @ 00d3:03c0

undefined4 __cdecl16near FUN_00d3_03c0(void)

{
  int in_AX;
  int in_DX;
  int iVar1;
  int unaff_BP;
  undefined2 uVar2;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined4 uVar3;
  
  uVar2 = (undefined2)((ulong)*(undefined4 *)(unaff_BP + 0x14) >> 0x10);
  iVar1 = (int)*(undefined4 *)(unaff_BP + 0x14);
  uVar3 = CONCAT22(in_DX - *(int *)(iVar1 + 0x24),in_AX - *(int *)(iVar1 + 0x22));
  if (*(int *)0x23 != 1) {
    uVar3 = FUN_00d3_039e();
  }
  return CONCAT22((int)((ulong)uVar3 >> 0x10) + *(int *)(iVar1 + 0x2c),
                  (int)uVar3 + *(int *)(iVar1 + 0x2a));
}


// ---- FUN_00d3_03de @ 00d3:03de

uint __cdecl16near FUN_00d3_03de(void)

{
  uint in_AX;
  byte bVar1;
  uint in_DX;
  uint *in_BX;
  undefined2 unaff_ES;
  undefined2 unaff_DS;
  
  *(undefined1 *)0x5 = 0xff;
  if (in_AX < *in_BX) {
    bVar1 = 1;
  }
  else if (in_AX < in_BX[2]) {
    bVar1 = 0;
  }
  else {
    bVar1 = 2;
  }
  if (in_DX < in_BX[1]) {
    bVar1 = bVar1 | 4;
  }
  else if (in_BX[3] <= in_DX) {
    bVar1 = bVar1 | 8;
  }
  if (((bVar1 & 0xc) != 0) && ((bVar1 & 3) != 0)) {
    *(undefined1 *)0x5 = 0;
  }
  return in_AX;
}


// ---- FUN_00d3_042b @ 00d3:042b

undefined4 __cdecl16near FUN_00d3_042b(void)

{
  int in_AX;
  byte bVar1;
  int in_CX;
  int in_DX;
  uint *in_BX;
  uint unaff_SI;
  undefined2 unaff_ES;
  undefined2 unaff_DS;
  
  if ((char)(unaff_SI >> 8) == '\0') {
    return CONCAT22(in_DX,in_AX);
  }
  bVar1 = (byte)unaff_SI;
  if (bVar1 < 2) {
    if (((unaff_SI & 0x800) == 0) && ((unaff_SI & 0x400) == 0)) {
      if (bVar1 == 1) {
        if ((unaff_SI & 0x100) == 0) {
          if ((unaff_SI & 0x200) == 0) goto LAB_00d3_04bb;
          if ((uint)((in_AX + 1) - in_CX) < in_BX[2]) {
            return CONCAT22(in_DX,in_AX);
          }
        }
      }
      else if ((unaff_SI & 0x200) == 0) {
        if ((unaff_SI & 0x100) == 0) {
LAB_00d3_04bb:
          return CONCAT22(in_DX,in_AX);
        }
        if (*in_BX < (uint)(in_AX + in_CX)) {
          return CONCAT22(in_DX,in_AX);
        }
      }
    }
  }
  else if (((unaff_SI & 0x100) == 0) && ((unaff_SI & 0x200) == 0)) {
    if (bVar1 == 3) {
      if ((unaff_SI & 0x400) == 0) {
        if ((unaff_SI & 0x800) == 0) goto LAB_00d3_04bb;
        if ((uint)((in_DX + 1) - in_CX) < in_BX[3]) {
          return CONCAT22(in_DX,in_AX);
        }
      }
    }
    else if ((unaff_SI & 0x800) == 0) {
      if ((unaff_SI & 0x400) == 0) goto LAB_00d3_04bb;
      if (in_BX[1] < (uint)(in_DX + in_CX)) {
        return CONCAT22(in_DX,in_AX);
      }
    }
  }
  *(undefined1 *)0x5 = 0;
  return CONCAT22(in_DX,in_AX);
}


// ---- FUN_00d3_04c4 @ 00d3:04c4

undefined4 FUN_00d3_04c4(void)

{
  undefined2 in_AX;
  undefined2 in_DX;
  byte unaff_SI;
  undefined2 unaff_DS;
  
                    /* WARNING: Switch is manually overridden */
  switch((undefined4)*(undefined2 *)((uint)unaff_SI * 2 + 0x2d)) {
  case 0xd304ce:
    return CONCAT22(in_DX,in_AX);
  case 0xd304eb:
    return CONCAT22(in_DX,in_AX);
  case 0xd30507:
    return CONCAT22(in_DX,in_AX);
  case 0xd30524:
    return CONCAT22(in_DX,in_AX);
  }
}


// ---- FUN_00d3_0542 @ 00d3:0542

undefined4 __cdecl16near FUN_00d3_0542(void)

{
  int in_AX;
  int in_DX;
  int *in_BX;
  uint unaff_SI;
  undefined2 unaff_ES;
  
  if ((char)(unaff_SI >> 8) != '\0') {
    if ((unaff_SI & 0x800) == 0) {
      if ((unaff_SI & 0x400) == 0) {
        if ((unaff_SI & 0x200) == 0) {
          in_AX = *in_BX;
        }
        else {
          in_AX = in_BX[2] + -1;
        }
      }
      else {
        in_DX = in_BX[1];
      }
    }
    else {
      in_DX = in_BX[3] + -1;
    }
    return CONCAT22(in_DX,in_AX);
  }
  return CONCAT22(in_DX,in_AX);
}


// ---- FUN_00d3_05a8 @ 00d3:05a8

void __cdecl16near FUN_00d3_05a8(void)

{
  int iVar1;
  undefined4 uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 unaff_DS;
  
  uVar2 = *(undefined4 *)((int)DAT_007a_0010 + 0x1a);
  uVar4 = (undefined2)((ulong)uVar2 >> 0x10);
  iVar3 = (int)uVar2;
  iVar1 = *(int *)(iVar3 + 10);
  *(int *)0x13 = iVar1;
  *(int *)0x1f = iVar1 + *(int *)(iVar3 + 8);
  *(undefined2 *)0x15 = *(undefined2 *)(iVar3 + 0xc);
  *(undefined2 *)0x1b = uVar4;
  *(int *)0x1d = iVar3 + 0xf;
  return;
}


// ---- FUN_00d3_05e0 @ 00d3:05e0

void __cdecl16near FUN_00d3_05e0(void)

{
  undefined2 unaff_DS;
  
  *(undefined2 *)0x17 = (int)((ulong)DAT_007a_0008 >> 0x10);
  *(undefined2 *)0x19 = (int)((ulong)DAT_007a_000c >> 0x10);
  return;
}


// ---- FUN_00d3_0601 @ 00d3:0601

void __cdecl16near FUN_00d3_0601(void)

{
  int in_CX;
  int in_DX;
  byte unaff_SI;
  uint unaff_DI;
  undefined2 unaff_DS;
  
  *(undefined1 *)0xe = 0;
  if (unaff_DI < 0x80) {
    if ((unaff_SI == 2) && (0x7f < (in_DX + in_CX) - 1U)) {
      *(undefined1 *)0xe = 0xff;
    }
  }
  else if ((unaff_SI == 3) && ((in_DX - in_CX) + 1U < 0x80)) {
    *(undefined1 *)0xe = 0xff;
  }
  *(undefined2 *)0x11 = *(undefined2 *)((uint)unaff_SI * 2 + 0x493);
  return;
}


// ---- FUN_00d3_0658 @ 00d3:0658

void __cdecl16near FUN_00d3_0658(void)

{
  int *piVar1;
  char cVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  uint in_DX;
  uint extraout_DX;
  uint uVar6;
  int unaff_BP;
  uint *unaff_DI;
  int *piVar7;
  undefined2 unaff_ES;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  bool bVar8;
  
  if ((*(uint *)(unaff_BP + 0x1a) & 0x4000) == 0) {
    uVar6 = *unaff_DI;
    uVar3 = uVar6 & 0x1fff;
    *(uint *)0xc = uVar3;
    if ((*(uint *)0x13 <= uVar3) && ((uVar6 & 0x7ff) < *(uint *)0x1f)) {
      iVar4 = *(int *)0xc - *(int *)0x13;
      bVar8 = iVar4 == 0;
      *(int *)0xc = iVar4;
      piVar7 = (int *)*(undefined2 *)0x1d;
      iVar5 = *(int *)0x15;
      do {
        if (iVar5 == 0) break;
        iVar5 = iVar5 + -1;
        piVar1 = piVar7;
        piVar7 = piVar7 + 1;
        bVar8 = iVar4 == *piVar1;
      } while (!bVar8);
      if (((bVar8) && (uVar6 = (*(int *)0x15 - iVar5) - 1, uVar6 != 0)) && (uVar6 != in_DX)) {
        cVar2 = FUN_00d3_0721();
        *(char *)0xf = cVar2;
        if (((cVar2 != -1) && ((uVar6 & 0xff) / 3 != (extraout_DX & 0xff) / 3)) &&
           ((cVar2 = FUN_00d3_0721(), cVar2 != -1 && (cVar2 != -0x23)))) {
          *(char *)0x10 = cVar2;
        }
      }
      FUN_00d3_0736();
      return;
    }
  }
  FUN_00d3_0736();
  return;
}


// ---- FUN_00d3_0721 @ 00d3:0721

undefined2 __cdecl16near FUN_00d3_0721(void)

{
  byte in_AL;
  undefined2 unaff_DS;
  
  if (in_AL < 0x30) {
    return *(undefined2 *)(in_AL + 0x49);
  }
  return 0xff;
}


// ---- FUN_00d3_0736 @ 00d3:0736

undefined2 __cdecl16near FUN_00d3_0736(void)

{
  undefined2 in_AX;
  int iVar1;
  uint in_DX;
  undefined2 unaff_SI;
  uint *unaff_DI;
  int unaff_ES;
  undefined2 unaff_DS;
  bool bVar2;
  
  if ((char)((uint)in_AX >> 8) == -1) {
    if ((in_DX & 0xff) < *(uint *)0x15) {
      iVar1 = *(int *)(*(int *)0x1d + (in_DX & 0xff) * 2);
    }
    else {
      iVar1 = 0;
      *(undefined2 *)0x21 = 0;
    }
  }
  else {
    iVar1 = *(int *)0xc;
  }
  *unaff_DI = iVar1 + *(int *)0x13 | *(uint *)0x21;
  if ((char)unaff_SI == '\x03') {
    bVar2 = unaff_DI < (uint *)*(uint *)0x11;
  }
  else {
    bVar2 = CARRY2((uint)unaff_DI,*(uint *)0x11);
  }
  if ((bVar2) && (*(char *)0xe == -1)) {
    if (unaff_ES != *(int *)0x19) {
      return *(undefined2 *)0x19;
    }
    unaff_SI = *(undefined2 *)0x17;
  }
  return unaff_SI;
}


