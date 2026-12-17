// ---- DEFI01_31_OCT_83_0002 @ 0172:0002

uint __stdcall16far
DEFI01_31_OCT_83_0002
          (undefined2 param_1,undefined2 param_2,char param_3,uint *param_4,undefined4 param_5,
          undefined4 param_6)

{
  int iVar1;
  uint uVar2;
  undefined2 in_CX;
  uint uVar3;
  uint uVar4;
  uint uVar5;
  uint uVar6;
  undefined2 unaff_SS;
  byte bVar7;
  undefined2 local_6;
  
  local_6 = in_CX;
  while( true ) {
    uVar6 = (uint)((ulong)param_6 >> 0x10);
    uVar3 = (uint)param_6;
    uVar4 = uVar3;
    DEFI10_14_MAY_84_0002
              (CONCAT11((char)((uint)&local_6 >> 8),0xff),uVar3,uVar6,&local_6,unaff_SS,(int)param_5
               ,(int)((ulong)param_5 >> 0x10));
    param_5 = CONCAT22(uVar6,uVar4);
    uVar5 = uVar3;
    DEFI08_31_OCT_83_0002(uVar3,uVar6,local_6);
    *param_4 = uVar5;
    ((uint *)param_4)[1] = uVar6;
    if (((uVar6 | uVar4) == 0) || (uVar6 == 0 && uVar5 == 0)) break;
    if ((*(char *)(uVar4 + 5) == param_3) || (param_3 == -1)) {
      bVar7 = 0;
      iVar1 = DEFI20_14_JUL_83_0002
                        (param_1,param_2,*(undefined2 *)(uVar4 + 0xe),*(undefined2 *)(uVar4 + 0xc),
                         *(undefined2 *)(uVar4 + 10),*(undefined2 *)(uVar4 + 8));
      bVar7 = (((uint)bVar7 << 7 | iVar1 << 8) & 0x100) != 0;
      while ((bool)bVar7) {
        uVar2 = DEFI06_01_MAY_84_0315(param_1,param_2,uVar3,uVar6,uVar4,uVar6);
        uVar5 = ((uint)bVar7 << 8 | uVar2 & 0xff) >> 1;
        bVar7 = false;
        if (((uVar5 | uVar2 << 8) & 0x100) != 0) {
          return uVar5 & 0xff;
        }
      }
    }
  }
  return uVar6 | uVar4;
}


