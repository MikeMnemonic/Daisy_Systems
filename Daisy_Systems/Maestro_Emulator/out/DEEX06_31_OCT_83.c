// ---- DEEX06_31_OCT_83_0002 @ 0122:0002

void __stdcall16far
DEEX06_31_OCT_83_0002(undefined2 *param_1,uint *param_2,uint param_3,undefined4 param_4)

{
  undefined4 uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  
  uVar3 = (undefined2)((ulong)param_4 >> 0x10);
  uVar1 = *(undefined4 *)((int)param_4 + 0x74);
  uVar4 = (undefined2)((ulong)uVar1 >> 0x10);
  iVar2 = (int)uVar1;
  if (param_3 < *(uint *)((int)param_4 + 0x7c)) {
    *param_2 = (uint)*(byte *)(iVar2 + param_3 * 0x1a + 4);
    *param_1 = *(undefined2 *)(iVar2 + param_3 * 0x1a + 0x16);
  }
  return;
}


