// ---- FUN_0144_0002 @ 0144:0002

uint FUN_0144_0002(int param_1,int param_2,undefined4 param_3)

{
  undefined4 uVar1;
  undefined4 uVar2;
  undefined2 uVar3;
  uint local_c;
  
  uVar3 = (undefined2)((ulong)param_3 >> 0x10);
  uVar1 = *(undefined4 *)((int)param_3 + 0x9c);
  local_c = 0;
  while( true ) {
    if (*(uint *)((int)param_3 + 0xa4) <= local_c) {
      return local_c & 0xff00;
    }
    uVar2 = *(undefined4 *)((int)uVar1 + local_c * 0x10);
    if ((int)((ulong)uVar2 >> 0x10) == param_2 && (int)uVar2 == param_1) break;
    local_c = local_c + 1;
  }
  return CONCAT11((char)((ulong)uVar2 >> 8),0xff);
}


// ---- DEFI18_31_OCT_83_005e @ 0144:005e

void __stdcall16far
DEFI18_31_OCT_83_005e
          (char param_1,undefined2 *param_2,int *param_3,int param_4,int param_5,undefined4 param_6)

{
  char cVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  bool bVar7;
  undefined2 local_12 [5];
  int local_8;
  int iStack_6;
  
  local_8 = 0;
  iStack_6 = 0;
  do {
    iVar5 = (int)((ulong)param_6 >> 0x10);
    iVar2 = (int)param_6;
    iVar3 = iVar2;
    DEFI10_14_MAY_84_0002
              (CONCAT11((char)((uint)local_12 >> 8),0xff),iVar2,iVar5,local_12,unaff_SS,local_8,
               iStack_6);
    iVar4 = iVar2;
    local_8 = iVar3;
    iStack_6 = iVar5;
    DEFI08_31_OCT_83_0002(iVar2,iVar5,local_12[0]);
    *param_3 = iVar4;
    ((int *)param_3)[1] = iVar5;
    if ((iStack_6 == 0 && local_8 == 0) || (iVar5 == 0 && iVar4 == 0)) {
      return;
    }
    uVar6 = (undefined2)((ulong)param_2 >> 0x10);
    cVar1 = DEFI20_14_JUL_83_0002
                      (((undefined2 *)param_2)[1],*param_2,*(undefined2 *)(local_8 + 0xe),
                       *(undefined2 *)(local_8 + 0xc),*(undefined2 *)(local_8 + 10),
                       *(undefined2 *)(local_8 + 8));
    bVar7 = cVar1 == -1;
    while (bVar7) {
      cVar1 = DEFI06_01_MAY_84_0315
                        (((undefined2 *)param_2)[1],*param_2,iVar2,iVar5,local_8,iStack_6);
      bVar7 = false;
      if (cVar1 == -1) {
        bVar7 = param_5 == iStack_6 && param_4 == local_8;
        if (param_5 != iStack_6 || param_4 != local_8) {
          bVar7 = *(char *)(local_8 + 5) == param_1;
        }
        if (bVar7) break;
        cVar1 = FUN_0144_0002(local_8,iStack_6,iVar2,iVar5);
        bVar7 = false;
        if (cVar1 == '\0') {
          return;
        }
      }
    }
  } while( true );
}


