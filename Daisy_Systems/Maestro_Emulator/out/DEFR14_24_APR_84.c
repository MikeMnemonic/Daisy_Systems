// ---- DEFR14_24_APR_84_0002 @ 0174:0002

void __stdcall16far DEFR14_24_APR_84_0002(undefined4 param_1)

{
  undefined2 uVar1;
  char *local_8;
  
  if (param_1._2_2_ != 0 || (int)param_1 != 0) {
    local_8 = (char *)0x0;
    while( true ) {
      DEFI07_31_OCT_83_0002(0xff,0xff,local_8,0,(int)param_1,param_1._2_2_);
      if (local_8 == (char *)0x0) break;
      if (*local_8 == '\x01') {
        uVar1 = DEOB04_12_JUL_83_0002(0,local_8,0);
        *(undefined2 *)(local_8 + 7) = uVar1;
      }
    }
  }
  return;
}


// ---- DEFR14_24_APR_84_0060 @ 0174:0060

void __stdcall16far DEFR14_24_APR_84_0060(int param_1,int param_2,undefined4 param_3)

{
  char cVar1;
  undefined4 uVar2;
  undefined2 uVar3;
  bool bVar4;
  char *local_a;
  uint local_6;
  
  bVar4 = param_3._2_2_ == 0 && (int)param_3 == 0;
  if (param_3._2_2_ != 0 || (int)param_3 != 0) {
    bVar4 = param_2 == 0;
  }
  if (!bVar4) {
    local_6 = 0;
    do {
      if (param_2 - 1U < local_6) {
        return;
      }
      local_a = (char *)0x0;
      while (uVar2 = *(undefined4 *)((int)param_3 + local_6 * 4),
            DEFI07_31_OCT_83_0002(0xff,0xff,local_a,0,(int)uVar2,(int)((ulong)uVar2 >> 0x10)),
            local_a != (char *)0x0) {
        if ((*local_a == '\x01') &&
           ((((cVar1 = local_a[3], cVar1 == '\x01' || (cVar1 == '\x03')) || (cVar1 == '\x02')) ||
            (cVar1 == '\a')))) {
          uVar3 = DEOB04_12_JUL_83_0002(0,local_a,0);
          *(undefined2 *)(local_a + 7) = uVar3;
          if (param_1 != 0) {
            uVar3 = DEOB04_12_JUL_83_0002(param_1,local_a,0);
            *(undefined2 *)(local_a + 7) = uVar3;
          }
        }
      }
      local_6 = local_6 + 1;
    } while (local_6 != 0);
  }
  return;
}


