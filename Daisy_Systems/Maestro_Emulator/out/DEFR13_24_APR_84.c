// ---- DEFR13_24_APR_84_0002 @ 0170:0002

void __stdcall16far DEFR13_24_APR_84_0002(undefined4 param_1)

{
  char *local_8;
  
  if (param_1._2_2_ != 0 || (int)param_1 != 0) {
    local_8 = (char *)0x0;
    while( true ) {
      DEFI07_31_OCT_83_0002(0xff,0xff,local_8,0,(int)param_1,param_1._2_2_);
      if (local_8 == (char *)0x0) break;
      if (*local_8 == '\x01') {
        *(uint *)(local_8 + 5) = *(uint *)(local_8 + 5) & 0xbfff;
      }
    }
  }
  return;
}


