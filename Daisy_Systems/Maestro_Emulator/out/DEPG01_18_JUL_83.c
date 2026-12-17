// ---- DEPG01_18_JUL_83_0002 @ 01a4:0002

undefined2 __stdcall16far
DEPG01_18_JUL_83_0002
          (byte param_1,byte param_2,int param_3,int param_4,uint *param_5,undefined4 param_6)

{
  undefined4 *puVar1;
  uint uVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  bool bVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  bool bVar8;
  undefined1 local_15;
  
  uVar6 = (undefined2)((ulong)param_6 >> 0x10);
  uVar3 = *(undefined4 *)((int)param_6 + 0x9c);
  uVar7 = (undefined2)((ulong)uVar3 >> 0x10);
  local_15 = 0;
  bVar5 = false;
  while( true ) {
    uVar2 = *param_5;
    bVar8 = uVar2 < *(uint *)((int)param_6 + 0xa4);
    if ((!bVar8) || (bVar8 = true, bVar5)) break;
    puVar1 = (undefined4 *)((int)uVar3 + uVar2 * 0x10);
    if (((param_2 & 1) != 0) &&
       (uVar4 = *puVar1, (int)((ulong)uVar4 >> 0x10) == param_4 && (int)uVar4 == param_3)) {
      local_15 = 0xff;
      bVar5 = true;
    }
    if (((param_1 & 1) != 0) &&
       (uVar4 = puVar1[2], (int)((ulong)uVar4 >> 0x10) == param_4 && (int)uVar4 == param_3)) {
      local_15 = 0xff;
      bVar5 = true;
    }
    *param_5 = *param_5 + 1;
  }
  uVar6 = CONCAT11((char)(uVar2 >> 8),(char)(CONCAT11(bVar8,local_15) >> 1));
  if (!bVar5) {
    uVar6 = 0;
  }
  return uVar6;
}


