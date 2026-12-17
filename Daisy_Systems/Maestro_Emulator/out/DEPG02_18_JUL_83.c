// ---- DEPG02_18_JUL_83_0002 @ 01a6:0002

int __stdcall16far
DEPG02_18_JUL_83_0002
          (int *param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,undefined4 param_5,
          undefined4 param_6)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  
  uVar3 = (undefined2)((ulong)param_6 >> 0x10);
  iVar2 = (int)param_6;
  *(int *)(iVar2 + 0xa4) = *param_1 + 1;
  iVar1 = DEBLKU_16_FEB_83_0143(iVar2 + 0x9c,uVar3,iVar2,uVar3);
  if (-1 < iVar1) {
    uVar4 = (undefined2)((ulong)*(undefined4 *)(iVar2 + 0x9c) >> 0x10);
    iVar2 = (int)*(undefined4 *)(iVar2 + 0x9c);
    iVar1 = *param_1 * 0x10;
    *(undefined2 *)(iVar2 + iVar1) = (int)param_4;
    *(undefined2 *)(iVar2 + iVar1 + 2) = (int)((ulong)param_4 >> 0x10);
    *(undefined2 *)(iVar2 + iVar1 + 4) = (int)param_2;
    *(undefined2 *)(iVar2 + iVar1 + 6) = (int)((ulong)param_2 >> 0x10);
    *(undefined2 *)(iVar2 + iVar1 + 8) = (int)param_5;
    *(undefined2 *)(iVar2 + iVar1 + 10) = (int)((ulong)param_5 >> 0x10);
    *(undefined2 *)(iVar2 + iVar1 + 0xc) = (int)param_3;
    *(undefined2 *)(iVar2 + iVar1 + 0xe) = (int)((ulong)param_3 >> 0x10);
    *param_1 = *param_1 + 1;
    iVar1 = 2;
  }
  return iVar1;
}


