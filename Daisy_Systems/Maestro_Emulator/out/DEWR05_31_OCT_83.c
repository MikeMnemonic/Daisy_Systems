// ---- DEWR05_31_OCT_83_0002 @ 01d6:0002

void __stdcall16far DEWR05_31_OCT_83_0002(int param_1,undefined4 param_2)

{
  int local_a;
  int local_8;
  
  local_8 = 0;
  for (local_a = 0;
      (DEFI07_31_OCT_83_0002(0xff,1,local_8,0,(int)param_2,(int)((ulong)param_2 >> 0x10)),
      local_8 != 0 && (param_1 != local_a)); local_a = local_a + 1) {
  }
  return;
}


