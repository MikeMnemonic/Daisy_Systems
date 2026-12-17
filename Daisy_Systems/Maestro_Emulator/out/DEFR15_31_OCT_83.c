// ---- DEFR15_31_OCT_83_0002 @ 0176:0002

void __stdcall16far
DEFR15_31_OCT_83_0002(int param_1,int param_2,undefined4 param_3,undefined4 param_4)

{
  char cVar1;
  uint uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined2 unaff_SS;
  int iVar6;
  int iVar7;
  int local_c;
  int local_a;
  undefined2 local_8;
  undefined2 local_6;
  
  iVar5 = (int)((ulong)param_3 >> 0x10);
  iVar3 = (int)param_3;
  *(int *)(iVar3 + 8) = *(int *)(iVar3 + 8) + param_2;
  *(int *)(iVar3 + 10) = *(int *)(iVar3 + 10) + param_1;
  iVar4 = iVar3;
  iVar6 = 0;
  iVar7 = 0;
  do {
    while( true ) {
      DEFI07_31_OCT_83_0002(0xff,0xff,iVar6,iVar7,iVar3,iVar5);
      if (iVar5 == 0 && iVar4 == 0) {
        return;
      }
      cVar1 = *(char *)(iVar4 + 3);
      iVar6 = iVar4;
      iVar7 = iVar5;
      if (((cVar1 == '\x03') || (cVar1 == '\x02')) || (cVar1 == '\a')) break;
LAB_0176_00a5:
      *(int *)(iVar4 + 10) = *(int *)(iVar4 + 10) + param_2;
      *(int *)(iVar4 + 0xc) = *(int *)(iVar4 + 0xc) + param_1;
    }
    local_c = param_2 + *(int *)(iVar4 + 10);
    local_a = param_1 + *(int *)(iVar4 + 0xc);
    local_8 = *(undefined2 *)(iVar4 + 0x14);
    local_6 = *(undefined2 *)(iVar4 + 0x12);
    uVar2 = DEHK06_17_FEB_84_0002(&local_c,unaff_SS,(int)param_4,(int)((ulong)param_4 >> 0x10));
    if (uVar2 < 0x8000) goto LAB_0176_00a5;
    DEFR11_12_JUL_83_0002(iVar4,iVar5,iVar3,iVar5);
  } while( true );
}


