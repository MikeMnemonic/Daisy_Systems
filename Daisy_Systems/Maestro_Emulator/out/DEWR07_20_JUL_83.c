// ---- DEWR07_20_JUL_83_0002 @ 01da:0002

void __stdcall16far
DEWR07_20_JUL_83_0002(byte param_1,int param_2,undefined4 param_3,undefined4 param_4)

{
  undefined1 uVar1;
  byte bVar2;
  undefined2 uVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  undefined2 local_16;
  int local_14;
  undefined2 local_12;
  int local_10;
  undefined2 uStack_e;
  int local_c;
  undefined2 uStack_a;
  int local_8;
  undefined2 uStack_6;
  
  uVar5 = (undefined2)((ulong)param_4 >> 0x10);
  iVar4 = (int)param_4;
  uStack_a = (undefined2)((ulong)*(undefined4 *)(iVar4 + 2) >> 0x10);
  local_c = (int)*(undefined4 *)(iVar4 + 2);
  param_2 = param_2 + 1;
  local_8 = 0;
  uStack_6 = 0;
  uVar3 = uStack_6;
  while( true ) {
    uVar6 = (undefined2)((ulong)param_3 >> 0x10);
    uStack_6 = uVar3;
    if (param_2 == 0) {
      local_10 = local_8 + 0x11 + *(int *)(local_8 + 0x16);
      uStack_e = 0;
      if ((param_1 & 1) == 0) {
        local_14 = *(int *)(local_8 + 10) + 1;
      }
      else {
        local_14 = *(int *)(local_8 + 10);
      }
      local_12 = *(undefined2 *)(local_8 + 0xc);
      bVar2 = DEWR03_20_JUL_83_0002(&local_14,unaff_SS,local_8,0);
      if ((param_1 == 0) && (local_10 = local_10 + 0xe, bVar2 < 4)) {
                    /* WARNING: Switch is manually overridden */
        switch(bVar2) {
        case 0:
          bVar2 = 1;
          break;
        case 1:
          bVar2 = 0;
          break;
        case 2:
          bVar2 = 3;
          break;
        case 3:
          bVar2 = 2;
        }
      }
      uVar1 = *(undefined1 *)(local_c + 3);
      local_16 = CONCAT11(uVar1,bVar2);
      if (*(char *)((int)param_3 + 5) == '\x03') {
        *(undefined1 *)(local_c + 3) = 0;
      }
      else {
        *(undefined1 *)(local_c + 3) = 1;
      }
      uVar3 = DEWR06_20_JUL_83_0002(local_16,iVar4,uVar5);
      *(undefined2 *)(local_10 + 0xc) = uVar3;
      *(undefined1 *)(local_c + 3) = uVar1;
      return;
    }
    DEFI07_31_OCT_83_0002(0xff,1,local_8,0,(int)param_3,uVar6);
    if (local_8 == 0) break;
    param_2 = param_2 + -1;
  }
  uStack_6 = uVar3;
  DEHK07_31_OCT_83_0002(0xfeda,iVar4,uVar5);
  return;
}


