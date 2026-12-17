// ---- DEEX04_12_JUL_83_0002 @ 011e:0002

undefined2 __stdcall16far DEEX04_12_JUL_83_0002(uint param_1,undefined4 param_2,undefined4 param_3)

{
  int iVar1;
  int iVar2;
  
  iVar2 = (int)((ulong)param_2 >> 0x10);
  iVar1 = (int)param_2;
  if ((*(char *)(iVar1 + 5) == '\x02') || (*(char *)(iVar1 + 5) == '\x05')) {
    iVar1 = iVar1 + *(int *)(iVar1 + 1);
    DECT01_14_JUL_83_0002(*(undefined2 *)(iVar1 + 0xe),(int)param_3,(int)((ulong)param_3 >> 0x10));
    if ((iVar2 != 0 || iVar1 != 0) && (param_1 < *(uint *)(iVar1 + 4))) {
      return *(undefined2 *)(iVar1 + param_1 * 0x13 + 0x1b);
    }
  }
  return 0x7fff;
}


