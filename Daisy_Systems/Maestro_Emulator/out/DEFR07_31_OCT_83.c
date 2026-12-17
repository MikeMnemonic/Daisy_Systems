// ---- DEFR07_31_OCT_83_0002 @ 0164:0002

undefined2 __stdcall16far DEFR07_31_OCT_83_0002(undefined4 param_1)

{
  undefined2 uVar1;
  uint local_c;
  int iStack_a;
  uint local_8;
  
  if (param_1._2_2_ != 0 || (int)param_1 != 0) {
    for (local_8 = (int)param_1 + *(int *)((int)param_1 + 1);
        local_8 < (uint)((int)param_1 + *(int *)((int)param_1 + 6));
        local_8 = local_8 + *(int *)(local_8 + 1)) {
      _local_c = CONCAT22(param_1._2_2_,local_8);
    }
    uVar1 = (undefined2)((ulong)_local_c >> 0x10);
    if (*(char *)((int)_local_c + 3) == '\0') {
      return *(undefined2 *)((int)_local_c + 1);
    }
  }
  return 0;
}


