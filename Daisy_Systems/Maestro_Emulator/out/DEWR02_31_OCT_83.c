// ---- DEWR02_31_OCT_83_0002 @ 01d0:0002

undefined2 __stdcall16far DEWR02_31_OCT_83_0002(undefined2 *param_1,undefined4 param_2)

{
  uint uVar1;
  undefined2 uVar2;
  int iVar3;
  undefined1 uVar4;
  byte local_9;
  int local_8;
  
  uVar2 = 0;
  local_8 = 0;
  do {
    uVar4 = (undefined1)((uint)uVar2 >> 8);
    DEFI07_31_OCT_83_0002
              (CONCAT11(uVar4,0xff),CONCAT11(uVar4,1),local_8,0,(int)param_2,
               (int)((ulong)param_2 >> 0x10));
    if (local_8 == 0) {
      return 0;
    }
    uVar4 = *(byte *)(local_8 + 0xe) < 3;
    iVar3 = local_8;
    if (*(byte *)(local_8 + 0xe) == 3) {
      iVar3 = DEFI19_31_OCT_83_0002
                        (((undefined2 *)param_1)[1],*param_1,*(undefined2 *)(local_8 + 0xc),
                         *(undefined2 *)(local_8 + 10),local_8 + 0x11,0);
      local_9 = (byte)iVar3;
    }
    uVar1 = CONCAT11(uVar4,local_9) >> 1;
    uVar2 = CONCAT11((char)((uint)iVar3 >> 8),(char)uVar1);
  } while (((uVar1 | (uint)local_9 << 8) & 0x100) == 0);
  return uVar2;
}


