// ---- DEFI15_07_DEC_83_0002 @ 0140:0002

uint __stdcall16far DEFI15_07_DEC_83_0002(undefined4 param_1,uint param_2,undefined4 param_3)

{
  char cVar1;
  uint uVar2;
  uint local_6;
  
  uVar2 = 0;
  if (param_1._2_2_ != 0 || (int)param_1 != 0) {
    local_6 = 0;
    uVar2 = *(int *)((int)param_1 + 0x12) * *(int *)((int)param_1 + 0x14);
    if (uVar2 - param_2 == 0) {
      while( true ) {
        if (param_2 <= local_6) {
          return CONCAT11((char)(local_6 >> 8),0xff);
        }
        cVar1 = *(char *)((int)param_1 + local_6 * 2 + 0x16);
        uVar2 = CONCAT11((char)(local_6 * 2 >> 8),cVar1);
        if (cVar1 != *(char *)((int)param_3 + local_6)) break;
        local_6 = local_6 + 1;
      }
    }
  }
  return uVar2 & 0xff00;
}


