// ---- DEWR09_20_JAN_84_0002 @ 01de:0002

undefined4 __stdcall16far DEWR09_20_JAN_84_0002(uint param_1,undefined4 param_2,undefined4 param_3)

{
  char cVar1;
  int iVar2;
  uint uVar3;
  undefined2 uVar4;
  int iVar5;
  undefined2 uVar6;
  
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  iVar5 = (int)param_2;
  iVar2 = iVar5;
  DEFI07_31_OCT_83_0002(0xff,6,0,0,iVar5,uVar6);
  iVar2 = iVar2 + 0x12;
  uVar3 = (param_1 - 1) / 2;
  cVar1 = -1;
  if ((param_1 & 1) == 0) {
    cVar1 = '\0';
  }
  DEWR07_20_JUL_83_0002(cVar1,uVar3,iVar5,uVar6,(int)param_3,(int)((ulong)param_3 >> 0x10));
  if (cVar1 == -1) {
    uVar4 = (undefined2)((ulong)uVar3 * 0xe >> 0x10);
    iVar5 = (int)((ulong)uVar3 * 0xe);
    *(undefined2 *)(iVar2 + iVar5) = 0;
    *(undefined2 *)(iVar2 + iVar5 + 5) = 0;
    *(undefined2 *)(iVar2 + iVar5 + 2) = 0;
    *(undefined1 *)(iVar2 + iVar5 + 4) = 5;
  }
  else {
    uVar4 = (undefined2)((ulong)uVar3 * 0xe >> 0x10);
    iVar5 = (int)((ulong)uVar3 * 0xe);
    *(undefined2 *)(iVar2 + iVar5 + 7) = 0;
    *(undefined2 *)(iVar2 + iVar5 + 0xc) = 0;
    *(undefined2 *)(iVar2 + iVar5 + 9) = 0;
    *(undefined1 *)(iVar2 + iVar5 + 0xb) = 5;
  }
  return CONCAT22(uVar4,2);
}


