// ---- DRAW_RECT_0000 @ 00d5:0000

uint __stdcall16far
DRAW_RECT_0000(undefined2 param_1,uint param_2,uint param_3,undefined2 param_4,uint param_5,
              byte param_6,undefined2 param_7,byte param_8)

{
  uint *puVar1;
  uint uVar2;
  byte bVar3;
  uint uVar4;
  int iVar5;
  uint *unaff_SI;
  uint *unaff_DI;
  uint *puVar6;
  undefined2 unaff_ES;
  undefined2 uVar7;
  
  uVar4 = param_8 & 0xff0f;
  if ((byte)uVar4 < 3) {
    bVar3 = param_8 >> 4;
    uVar4 = (uint)bVar3;
    if ((bVar3 < 2) && ((bVar3 != 1 || ((param_8 & 0xf) == 0)))) {
      uVar4 = FUN_00d5_0190();
      uVar2 = DAT_00d4_0077;
      if ((param_6 & 8) != 0) {
        if ((param_6 & 1) != 0) {
          uVar4 = unaff_SI[4];
          puVar1 = unaff_DI;
          unaff_DI = unaff_DI + 1;
          *puVar1 = uVar4;
        }
        if (DAT_00d4_0079 != 0) {
          uVar4 = unaff_SI[1];
          for (iVar5 = DAT_00d4_0079; iVar5 != 0; iVar5 = iVar5 + -1) {
            puVar1 = unaff_DI;
            unaff_DI = unaff_DI + 1;
            *puVar1 = uVar4;
          }
        }
        if ((param_6 & 2) != 0) {
          uVar4 = unaff_SI[7];
          *unaff_DI = uVar4;
        }
      }
      if (((param_6 & 2) != 0) && (DAT_00d4_007b != 0)) {
        puVar6 = (uint *)((DAT_00d4_0077 << 8 | param_3) << 1);
        uVar4 = unaff_SI[3];
        iVar5 = DAT_00d4_007b;
        uVar7 = unaff_ES;
        do {
          if ((DAT_00d4_0076 == -1) && (0x7f < DAT_00d4_0077)) {
            uVar7 = DAT_00d4_007f;
          }
          *puVar6 = uVar4;
          puVar6 = puVar6 + 0x100;
          DAT_00d4_0077 = DAT_00d4_0077 + 1;
          iVar5 = iVar5 + -1;
        } while (iVar5 != 0);
      }
      DAT_00d4_0077 = uVar2;
      if (((param_6 & 1) != 0) && (DAT_00d4_007b != 0)) {
        uVar4 = unaff_SI[2];
        puVar6 = (uint *)((uVar2 << 8 | param_5) << 1);
        iVar5 = DAT_00d4_007b;
        do {
          if ((DAT_00d4_0076 == -1) && (0x7f < DAT_00d4_0077)) {
            unaff_ES = DAT_00d4_007f;
          }
          *puVar6 = uVar4;
          puVar6 = puVar6 + 0x100;
          DAT_00d4_0077 = DAT_00d4_0077 + 1;
          iVar5 = iVar5 + -1;
        } while (iVar5 != 0);
      }
      if ((param_6 & 4) != 0) {
        puVar6 = (uint *)((param_2 << 8 | param_5) * 2);
        if ((DAT_00d4_0076 == -1) && (0x7f < param_2)) {
          unaff_ES = DAT_00d4_007f;
        }
        if ((param_6 & 1) != 0) {
          uVar4 = unaff_SI[5];
          puVar1 = puVar6;
          puVar6 = puVar6 + 1;
          *puVar1 = uVar4;
        }
        if (DAT_00d4_0079 != 0) {
          uVar4 = *unaff_SI;
          for (iVar5 = DAT_00d4_0079; iVar5 != 0; iVar5 = iVar5 + -1) {
            puVar1 = puVar6;
            puVar6 = puVar6 + 1;
            *puVar1 = uVar4;
          }
        }
        if ((param_6 & 2) != 0) {
          uVar4 = unaff_SI[6];
          *puVar6 = uVar4;
        }
      }
    }
  }
  return uVar4;
}


// ---- FUN_00d5_012d @ 00d5:012d

void __cdecl16near FUN_00d5_012d(void)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  int unaff_BP;
  int *unaff_SI;
  uint *puVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  
  uVar1 = *(undefined4 *)((int)DAT_007a_0010 + (uint)*(byte *)(unaff_BP + 8) * 6 + 2);
  uVar5 = (undefined2)((ulong)uVar1 >> 0x10);
  iVar3 = (int)uVar1;
  puVar4 = (uint *)0x60;
  iVar2 = 8;
  do {
    *puVar4 = *(int *)(iVar3 + *unaff_SI * 2 + 0xf) + *(int *)(iVar3 + 10) |
              *(uint *)(unaff_BP + 0x14) & 0xe000;
    puVar4 = puVar4 + 1;
    unaff_SI = unaff_SI + 1;
    iVar2 = iVar2 + -1;
  } while (iVar2 != 0);
  return;
}


// ---- FUN_00d5_016f @ 00d5:016f

void __cdecl16near FUN_00d5_016f(void)

{
  undefined2 unaff_DS;
  
  *(undefined2 *)0x7d = (int)((ulong)DAT_007a_0008 >> 0x10);
  *(undefined2 *)0x7f = (int)((ulong)DAT_007a_000c >> 0x10);
  return;
}


// ---- FUN_00d5_0190 @ 00d5:0190

undefined2 __cdecl16near FUN_00d5_0190(void)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  int unaff_BP;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  
  FUN_00d5_012d();
  FUN_00d5_016f();
  iVar1 = *(int *)(unaff_BP + 0xc) - *(int *)(unaff_BP + 0x10);
  iVar2 = iVar1 + 1;
  if ((*(byte *)(unaff_BP + 0x12) & 2) != 0) {
    iVar2 = iVar1;
  }
  if ((*(byte *)(unaff_BP + 0x12) & 1) != 0) {
    iVar2 = iVar2 + -1;
  }
  *(int *)0x79 = iVar2;
  *(undefined2 *)0x77 = *(undefined2 *)(unaff_BP + 0xe);
  iVar1 = *(int *)(unaff_BP + 10) - *(int *)(unaff_BP + 0xe);
  iVar2 = iVar1 + 1;
  if ((*(byte *)(unaff_BP + 0x12) & 4) != 0) {
    iVar2 = iVar1;
  }
  if ((*(byte *)(unaff_BP + 0x12) & 8) != 0) {
    iVar2 = iVar2 + -1;
    *(int *)0x77 = *(int *)0x77 + 1;
  }
  *(int *)0x7b = iVar2;
  *(undefined1 *)0x76 = 0;
  if (*(uint *)(unaff_BP + 0xe) < 0x80) {
    if (0x7f < *(uint *)(unaff_BP + 10)) {
      *(undefined1 *)0x76 = 0xff;
    }
    uVar3 = *(undefined2 *)0x7d;
  }
  else {
    uVar3 = *(undefined2 *)0x7f;
  }
  return uVar3;
}


