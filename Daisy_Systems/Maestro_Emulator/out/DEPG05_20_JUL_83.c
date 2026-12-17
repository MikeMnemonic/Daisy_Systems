// ---- DEPG05_20_JUL_83_0002 @ 01aa:0002

void __stdcall16far DEPG05_20_JUL_83_0002(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  undefined4 uVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  int iVar7;
  undefined2 local_8;
  
  uVar5 = (undefined2)((ulong)param_3 >> 0x10);
  iVar4 = (int)param_3;
  uVar6 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0x9c) >> 0x10);
  iVar3 = (int)*(undefined4 *)(iVar4 + 0x9c);
  iVar7 = (int)((ulong)param_1 >> 0x10);
  if (iVar7 != 0 || (int)param_1 != 0) {
    DEFR05_27_MAR_84_00cb((int)param_1,iVar7,(int)param_2,(int)((ulong)param_2 >> 0x10),iVar4,uVar5)
    ;
  }
  for (local_8 = 0; local_8 < *(uint *)(iVar4 + 0xa4); local_8 = local_8 + 1) {
    iVar7 = local_8 * 0x10;
    uVar1 = *(undefined4 *)(iVar3 + iVar7 + 8);
    if ((int)((ulong)uVar1 >> 0x10) != 0 || (int)uVar1 != 0) {
      uVar1 = *(undefined4 *)(iVar3 + iVar7 + 0xc);
      uVar2 = *(undefined4 *)(iVar3 + iVar7 + 8);
      DEFR05_27_MAR_84_00cb
                ((int)uVar2,(int)((ulong)uVar2 >> 0x10),(int)uVar1,(int)((ulong)uVar1 >> 0x10),iVar4
                 ,uVar5);
    }
  }
  *(undefined2 *)(iVar4 + 0xa4) = 0;
  return;
}


