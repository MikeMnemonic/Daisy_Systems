// ---- DSHPTR_22_MAY_84_0002 @ 00cb:0002

void __stdcall16far DSHPTR_22_MAY_84_0002(int param_1,undefined4 param_2,undefined4 param_3)

{
  undefined4 uVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_3 >> 0x10);
  uVar1 = *(undefined4 *)((int)param_2 + *(int *)((int)param_3 + param_1 * 0x1a) * 8);
  UTARI2_0002(*(undefined2 *)((int)param_3 + param_1 * 0x1a + 2),(int)uVar1,
              (int)((ulong)uVar1 >> 0x10));
  return;
}


