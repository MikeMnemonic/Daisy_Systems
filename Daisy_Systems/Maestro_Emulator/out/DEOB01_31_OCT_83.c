// ---- FUN_018e_0002 @ 018e:0002

void FUN_018e_0002(undefined4 param_1,undefined4 param_2,int param_3,undefined2 param_4,int param_5,
                  undefined2 param_6)

{
  int iVar1;
  int iVar2;
  int iVar3;
  
  if ((param_2._2_2_ != 0 || (int)param_2 != 0) && (param_1._2_2_ != 0 || (int)param_1 != 0)) {
    iVar1 = (*(int *)(param_3 + 0x1c) - *(int *)(param_5 + 0x1c)) + *(int *)((int)param_1 + 10);
    iVar2 = *(int *)(param_3 + 0x1e) - *(int *)(param_5 + 0x1e);
    iVar3 = iVar2 + *(int *)((int)param_1 + 0xc);
    if ((SCARRY2(iVar2,*(int *)((int)param_1 + 0xc)) == iVar3 < 0) && (-1 < iVar1)) {
      *(int *)((int)param_2 + 10) = iVar1;
      *(int *)((int)param_2 + 0xc) = iVar3;
    }
  }
  return;
}


// ---- FUN_018e_007c @ 018e:007c

void FUN_018e_007c(undefined2 param_1,undefined4 param_2,undefined4 param_3)

{
  undefined1 extraout_AH;
  int iVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  int local_6;
  
  iVar4 = (int)((ulong)param_2 >> 0x10);
  iVar1 = (int)param_2;
  local_6 = iVar1;
  DEFI07_31_OCT_83_0002(0xff,param_1,0,0,iVar1,iVar4);
  uVar5 = (undefined2)((ulong)param_3 >> 0x10);
  uVar2 = (undefined2)param_3;
  uVar3 = uVar2;
  uVar6 = 0;
  uVar7 = 0;
  while( true ) {
    DEFI07_31_OCT_83_0002(0xff,param_1,uVar6,uVar7,uVar2,uVar5);
    if (iVar4 == 0 && local_6 == 0) break;
    FUN_018e_0002(uVar3,uVar5,local_6,iVar4,iVar1,iVar4,uVar2,uVar5);
    DEFR11_12_JUL_83_0002(local_6,iVar4,iVar1,iVar4);
    DEFI07_31_OCT_83_0002(CONCAT11(extraout_AH,0xff),param_1,local_6,iVar4,iVar1,iVar4);
    uVar6 = uVar3;
    uVar7 = uVar5;
  }
  return;
}


// ---- DEOB01_31_OCT_83_0118 @ 018e:0118

void __stdcall16far DEOB01_31_OCT_83_0118(undefined4 param_1,undefined4 param_2)

{
  undefined1 extraout_AH;
  undefined1 extraout_AH_00;
  undefined1 extraout_AH_01;
  undefined2 uVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  uVar1 = (undefined2)param_2;
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  uVar2 = (undefined2)param_1;
  FUN_018e_007c(3,uVar2,uVar4,uVar1,uVar3);
  FUN_018e_007c(CONCAT11(extraout_AH,7),uVar2,uVar4,uVar1,uVar3);
  FUN_018e_007c(CONCAT11(extraout_AH_00,2),uVar2,uVar4,uVar1,uVar3);
  FUN_018e_007c(CONCAT11(extraout_AH_01,8),uVar2,uVar4,uVar1,uVar3);
  return;
}


