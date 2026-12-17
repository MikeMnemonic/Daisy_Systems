// ---- DEFI25_17_FEB_84_0002 @ 0152:0002

undefined2 __stdcall16far
DEFI25_17_FEB_84_0002
          (undefined2 *param_1,int *param_2,undefined2 param_3,undefined4 param_4,undefined4 param_5
          )

{
  int iVar1;
  int iVar2;
  char cVar3;
  int in_BX;
  int iVar4;
  int unaff_ES;
  undefined2 uVar5;
  bool bVar6;
  undefined4 local_8;
  
  bVar6 = true;
  if (param_5._2_2_ == 0 && (int)param_5 == 0) goto LAB_0152_0040;
  local_8 = 0;
  while( true ) {
    unaff_ES = (int)((ulong)local_8 >> 0x10);
    in_BX = (int)local_8;
    DEFI07_31_OCT_83_0002(0xff,3,in_BX,unaff_ES,(int)param_5,param_5._2_2_);
    local_8 = CONCAT22(unaff_ES,in_BX);
    bVar6 = unaff_ES == 0 && in_BX == 0;
LAB_0152_0040:
    if (bVar6) break;
    iVar2 = *(int *)(in_BX + 0x12) * *(int *)(in_BX + 0x14);
    iVar1 = *(int *)(in_BX + iVar2 * 2 + 0x16);
    if (iVar1 != -1) {
      uVar5 = (undefined2)((ulong)local_8 >> 0x10);
      iVar4 = (int)local_8;
      cVar3 = DEFI15_07_DEC_83_0002(iVar4,uVar5,iVar2,(int)param_4,(int)((ulong)param_4 >> 0x10));
      if (cVar3 == -1) {
        *param_2 = iVar1;
        *param_1 = *(undefined2 *)(iVar4 + 10);
        ((undefined2 *)param_1)[1] = *(undefined2 *)(iVar4 + 0xc);
        return 2;
      }
    }
  }
  return 0xfdd2;
}


// ---- DEFI25_17_FEB_84_00a5 @ 0152:00a5

undefined2 __stdcall16far
DEFI25_17_FEB_84_00a5
          (undefined2 *param_1,int *param_2,undefined2 param_3,undefined4 param_4,undefined4 param_5
          )

{
  undefined2 uVar1;
  int iVar2;
  undefined2 unaff_SS;
  int local_c;
  int local_a;
  int local_8;
  undefined2 uStack_6;
  
  iVar2 = UTNTX2_04ed(&local_a,unaff_SS,(int)param_4,(int)((ulong)param_4 >> 0x10),param_3);
  if (-1 < iVar2) {
    if (param_5._2_2_ != 0 || (int)param_5 != 0) {
      local_c = 0;
      local_8 = 0;
      uStack_6 = 0;
      uVar1 = uStack_6;
      while (uStack_6 = uVar1, DEFI07_31_OCT_83_0002(0xff,1,local_8,0,(int)param_5,param_5._2_2_),
            local_8 != 0) {
        if (local_a == local_c) {
          *param_2 = local_a;
          *param_1 = *(undefined2 *)(local_8 + 10);
          ((undefined2 *)param_1)[1] = *(undefined2 *)(local_8 + 0xc);
          return 2;
        }
        local_c = local_c + 1;
      }
    }
  }
  return 0xfdd3;
}


