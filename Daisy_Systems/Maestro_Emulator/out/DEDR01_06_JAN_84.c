// ---- DEDR01_06_JAN_84_0002 @ 0100:0002

void __stdcall16far DEDR01_06_JAN_84_0002(int param_1,undefined4 param_2,undefined4 param_3)

{
  uint uVar1;
  undefined2 uVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  int iVar6;
  int iVar7;
  undefined2 unaff_SS;
  byte bVar8;
  int iVar9;
  int iVar10;
  char local_b;
  uint local_a;
  
  if ((param_2._2_2_ | (uint)param_2) == 0) {
    return;
  }
  bVar8 = 0;
  uVar2 = (undefined2)param_3;
  uVar5 = (undefined2)((ulong)param_3 >> 0x10);
  if (param_1 == 0) {
    uVar1 = CONCAT11((char)((param_2._2_2_ | (uint)param_2) >> 8),1);
  }
  else {
    uVar1 = DEFRTB_30_MAY_84_0334((uint)param_2,param_2._2_2_,uVar2,uVar5);
    if ((((uint)bVar8 << 7 | uVar1 << 8) & 0x100) == 0) goto LAB_0100_005f;
    uVar5 = (undefined2)((ulong)param_3 >> 0x10);
    uVar2 = (undefined2)param_3;
    uVar1 = uVar1 & 0xff00;
  }
  local_a = DEIDSH_17_JAN_84_05c3(&param_2,unaff_SS,1,0x7ffe,uVar1,uVar2,uVar5);
LAB_0100_005f:
  if (local_a < 0x8000) {
    local_b = '\0';
    iVar6 = (int)((ulong)param_2 >> 0x10);
    iVar3 = (int)param_2;
    iVar9 = 0;
    iVar10 = 0;
    iVar4 = iVar3;
    iVar7 = iVar6;
    while( true ) {
      DEFI07_31_OCT_83_0002(0xff,0xff,iVar9,iVar10,iVar4,iVar7);
      bVar8 = (byte)((uint)iVar3 >> 8);
      if (iVar6 == 0 && iVar3 == 0) break;
      if ((*(char *)(iVar3 + 3) == '\x01') ||
         ((*(char *)(iVar3 + 3) == '\x03' && (local_b == '\0')))) {
        uVar2 = DEOB04_12_JUL_83_0002(param_1,iVar3,iVar6);
        *(undefined2 *)(iVar3 + 7) = uVar2;
        uVar2 = DEOB11_06_JAN_84_0002(0xff,iVar3,iVar6);
        *(undefined2 *)(iVar3 + 5) = uVar2;
        if (*(char *)(iVar3 + 3) == '\x03') {
          local_b = -1;
        }
      }
      else {
        uVar2 = DEOB11_06_JAN_84_0002((uint)bVar8 << 8,iVar3,iVar6);
        *(undefined2 *)(iVar3 + 5) = uVar2;
      }
      iVar7 = (int)((ulong)param_2 >> 0x10);
      iVar4 = (int)param_2;
      iVar9 = iVar3;
      iVar10 = iVar6;
    }
    uVar2 = (undefined2)((ulong)param_3 >> 0x10);
    if (param_1 == 0) {
      local_a = DEIDSH_17_JAN_84_04af
                          (&param_2,unaff_SS,1,0x7ffe,(uint)bVar8 << 8,(int)param_3,uVar2);
      DEFR13_24_APR_84_0002((int)param_2,(int)((ulong)param_2 >> 0x10));
      DEFR14_24_APR_84_0002((int)param_2,(int)((ulong)param_2 >> 0x10));
    }
    else {
      local_a = DEIDSH_17_JAN_84_04af
                          (&param_2,unaff_SS,1,0x7ffe,CONCAT11(bVar8,1),(int)param_3,uVar2);
    }
    if (local_a < 0x8000) {
      return;
    }
  }
  DEHK07_31_OCT_83_0002(local_a,(int)param_3,(int)((ulong)param_3 >> 0x10));
  return;
}


