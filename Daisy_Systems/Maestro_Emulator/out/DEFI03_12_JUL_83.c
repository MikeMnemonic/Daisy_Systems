// ---- DEFI03_12_JUL_83_0002 @ 0128:0002

undefined2 __stdcall16far
DEFI03_12_JUL_83_0002(uint *param_1,int param_2,int param_3,undefined4 param_4)

{
  undefined4 uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  
  uVar3 = (undefined2)((ulong)param_4 >> 0x10);
  uVar1 = *(undefined4 *)((int)param_4 + 0x60);
  uVar4 = (undefined2)((ulong)uVar1 >> 0x10);
  iVar2 = (int)uVar1;
  *param_1 = 0;
  do {
    if (*(int *)((int)param_4 + 0x68) - 1U < *param_1) {
      return 0xfe94;
    }
    if (*(char *)(iVar2 + *param_1 * 5) == '\x03') {
      return 0xfe9b;
    }
    uVar1 = *(undefined4 *)(iVar2 + *param_1 * 5 + 1);
    if ((int)((ulong)uVar1 >> 0x10) == param_3 && (int)uVar1 == param_2) {
      return 2;
    }
    *param_1 = *param_1 + 1;
  } while (*param_1 != 0);
  return 0xfe94;
}


