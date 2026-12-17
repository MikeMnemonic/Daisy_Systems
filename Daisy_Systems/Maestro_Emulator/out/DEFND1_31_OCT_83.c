// ---- DEFND1_31_OCT_83_0002 @ 002d:0002

undefined2 __stdcall16far
DEFND1_31_OCT_83_0002(undefined2 param_1,undefined2 *param_2,undefined4 param_3,undefined4 param_4)

{
  undefined2 uVar1;
  undefined2 uVar2;
  undefined2 unaff_SS;
  undefined1 local_6 [2];
  
  uVar2 = (undefined2)((ulong)param_4 >> 0x10);
  uVar1 = (undefined2)param_4;
  DEFI10_14_MAY_84_0002
            (param_1,uVar1,uVar2,local_6,unaff_SS,(int)param_3,(int)((ulong)param_3 >> 0x10));
  *param_2 = uVar1;
  ((undefined2 *)param_2)[1] = uVar2;
  return 2;
}


// ---- DEFND1_31_OCT_83_003a @ 002d:003a

undefined4 __stdcall16far
DEFND1_31_OCT_83_003a(undefined2 *param_1,uint param_2,int param_3,undefined4 param_4)

{
  byte bVar1;
  undefined4 uVar2;
  uint uVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  
  uVar3 = 0;
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  *param_1 = 0;
  ((undefined2 *)param_1)[1] = 0;
  if (param_3 - 1U < param_2) {
    uVar5 = 3;
    goto LAB_002d_00cd;
  }
  uVar3 = (uint)((ulong)param_2 * 5 >> 0x10);
  uVar6 = (undefined2)((ulong)param_4 >> 0x10);
  iVar4 = (int)param_4;
  if (*(char *)(iVar4 + (int)((ulong)param_2 * 5)) == '\x03') {
    if (param_3 - 1U != param_2) {
LAB_002d_00a8:
      uVar5 = 0xfe4c;
      goto LAB_002d_00cd;
    }
  }
  else {
    bVar1 = *(byte *)(iVar4 + param_2 * 5);
    uVar3 = (uint)bVar1;
    if (bVar1 != 2) {
      if ((bVar1 == 3) && (param_3 - 1U == param_2)) {
        uVar5 = 3;
        goto LAB_002d_00cd;
      }
      goto LAB_002d_00a8;
    }
    uVar2 = *(undefined4 *)(iVar4 + param_2 * 5 + 1);
    uVar3 = (uint)((ulong)uVar2 >> 0x10);
    *param_1 = (int)uVar2;
    ((undefined2 *)param_1)[1] = uVar3;
  }
  uVar5 = 2;
LAB_002d_00cd:
  return CONCAT22(uVar3,uVar5);
}


// ---- DEFND1_31_OCT_83_00d2 @ 002d:00d2

undefined2 __stdcall16far DEFND1_31_OCT_83_00d2(uint *param_1,undefined4 param_2,undefined4 param_3)

{
  uint uVar1;
  uint uVar2;
  uint uVar3;
  undefined2 uVar4;
  
  uVar2 = (uint)param_3;
  uVar3 = (uint)((ulong)param_3 >> 0x10);
  if (param_2._2_2_ == 0 && (uint)param_2 == 0) {
    if (*(int *)(uVar2 + 1) != 0xd) {
      return 0xfe4b;
    }
    uVar4 = *(undefined2 *)(uVar2 + 1);
    param_2._0_2_ = uVar2;
    param_2._2_2_ = uVar3;
  }
  else {
    if (*(int *)((uint)param_2 + 6) == 0) {
      return 0xfe4a;
    }
    uVar4 = *(undefined2 *)((uint)param_2 + 6);
  }
  UTARI2_0002(uVar4,(uint)param_2,param_2._2_2_);
  uVar1 = uVar2;
  UTARI2_0002(*(undefined2 *)(uVar2 + 3),uVar2,uVar3);
  if (uVar1 < (uint)param_2) {
    return 0xfe4a;
  }
  UTARI2_0002(*(int *)(uVar2 + 5) + *(int *)(uVar2 + 1),uVar2,uVar3);
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  if (uVar3 != param_2._2_2_ || uVar2 != (uint)param_2) {
    *param_1 = (uint)param_2;
    ((uint *)param_1)[1] = param_2._2_2_;
    return 2;
  }
  *param_1 = 0;
  ((uint *)param_1)[1] = 0;
  return 0xffff;
}


// ---- DEFND1_31_OCT_83_0199 @ 002d:0199

undefined2 __stdcall16far
DEFND1_31_OCT_83_0199(int *param_1,undefined2 *param_2,char *param_3,char *param_4)

{
  char *pcVar1;
  undefined2 *puVar2;
  char *pcVar3;
  int iVar4;
  undefined2 uVar5;
  int iVar6;
  undefined2 uVar7;
  undefined4 local_8;
  
  *param_1 = 0;
  iVar4 = (int)((ulong)param_3 >> 0x10);
  pcVar1 = (char *)param_3;
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  puVar2 = (undefined2 *)param_2;
  *param_2 = pcVar1;
  puVar2[1] = iVar4;
  pcVar3 = (char *)param_4;
  iVar6 = (int)((ulong)param_4 >> 0x10);
  if (iVar4 == 0 && pcVar1 == (char *)0x0) {
    if (*(int *)(pcVar3 + 1) != 0x12) {
      return 0xfe4a;
    }
    uVar7 = *(undefined2 *)(pcVar3 + 1);
    pcVar1 = pcVar3;
    iVar4 = iVar6;
  }
  else {
    if (*(int *)(pcVar1 + 1) == 0) {
      return 0xfe51;
    }
    uVar7 = *(undefined2 *)(pcVar1 + 1);
  }
  UTARI2_0002(uVar7,pcVar1,iVar4);
  local_8 = (char *)CONCAT22(iVar4,pcVar1);
  UTARI2_0002(*(undefined2 *)(pcVar3 + 6),pcVar3,iVar6);
  if (pcVar3 < pcVar1) {
    return 0xfe51;
  }
  while( true ) {
    if (pcVar3 <= (char *)local_8) {
      *param_2 = 0;
      puVar2[1] = 0;
      return 0xffff;
    }
    uVar7 = (undefined2)((ulong)local_8 >> 0x10);
    if (*local_8 != '\0') break;
    *param_1 = *param_1 + 1;
    UTARI2_0002(1,(char *)local_8,uVar7);
    local_8 = (char *)CONCAT22(uVar7,(char *)local_8);
  }
  *param_2 = (char *)local_8;
  puVar2[1] = uVar7;
  return 2;
}


