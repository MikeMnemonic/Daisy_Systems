// ---- DEFI22_08_MAY_84_0002 @ 014c:0002

int __stdcall16far
DEFI22_08_MAY_84_0002
          (undefined2 param_1,undefined4 param_2,undefined2 param_3,undefined4 param_4,int *param_5,
          undefined2 *param_6,char param_7,undefined2 *param_8,undefined4 param_9)

{
  int iVar1;
  int iVar2;
  undefined2 *puVar3;
  int iVar4;
  int *piVar5;
  undefined2 uVar6;
  int iVar7;
  int iVar9;
  undefined2 unaff_SS;
  int local_2e;
  undefined1 local_2c [22];
  undefined2 local_16 [3];
  undefined4 local_10;
  undefined2 local_c;
  undefined2 local_a;
  undefined2 local_8;
  undefined2 local_6;
  undefined2 uVar8;
  
  uVar6 = (undefined2)((ulong)param_9 >> 0x10);
  iVar2 = (int)param_9;
  local_6 = (undefined2)((ulong)*(undefined4 *)(iVar2 + 2) >> 0x10);
  local_8 = (undefined2)*(undefined4 *)(iVar2 + 2);
  local_a = (undefined2)((ulong)*(undefined4 *)(iVar2 + 0x9c) >> 0x10);
  local_c = (undefined2)*(undefined4 *)(iVar2 + 0x9c);
  iVar4 = (int)param_4;
  iVar7 = (int)((ulong)param_4 >> 0x10);
  piVar5 = (int *)param_5;
  uVar8 = (undefined2)((ulong)param_5 >> 0x10);
  if (param_7 == '\0') {
    iVar1 = (int)((ulong)param_8 >> 0x10);
    puVar3 = (undefined2 *)param_8;
    DEFI01_31_OCT_83_0002
              (puVar3[1],*param_8,param_3,iVar4,iVar7,(int)*(undefined4 *)param_5,
               (int)((ulong)*(undefined4 *)param_5 >> 0x10),iVar2,uVar6);
    *param_5 = (int)puVar3;
    piVar5[1] = iVar1;
  }
  else {
    if (param_7 == '\x01') {
      return -0x243;
    }
    if (param_7 == '\x02') {
      return -0x19f;
    }
    iVar1 = (int)param_2;
    iVar9 = (int)((ulong)param_2 >> 0x10);
    if (param_7 == '\x03') {
      DEFI02_31_OCT_83_0002
                (param_3,param_1,iVar1,iVar9,iVar4,iVar7,(int)*(undefined4 *)param_5,
                 (int)((ulong)*(undefined4 *)param_5 >> 0x10),iVar2,uVar6);
      *param_5 = iVar1;
      piVar5[1] = iVar9;
    }
    else if (param_7 != '\x04') {
      if (param_7 != '\x05') {
        return -0x192;
      }
      iVar1 = UTNTX1_0002(local_16,unaff_SS,iVar1,iVar9,param_1);
      if (iVar1 < 0) {
        return -0x108;
      }
      DEFI13_31_OCT_83_0002
                (param_3,local_16[0],iVar4,iVar7,(int)*(undefined4 *)param_5,
                 (int)((ulong)*(undefined4 *)param_5 >> 0x10),iVar2,uVar6);
      *param_5 = iVar4;
      piVar5[1] = iVar7;
    }
  }
  if (piVar5[1] == 0 && *param_5 == 0) {
    if (param_7 == '\0') {
      return -0x22c;
    }
    if (param_7 == '\x02') {
      return -0x107;
    }
    if (param_7 == '\x03') {
      return -0x22e;
    }
    if (param_7 == '\x04') {
      return -0x107;
    }
    if (param_7 == '\x05') {
      return -0x22d;
    }
  }
  local_10 = *(undefined4 *)param_5;
  local_2e = DEHK06_17_FEB_84_00d0
                       (local_2c,unaff_SS,(int)local_10 + 8,(int)((ulong)local_10 >> 0x10),iVar2,
                        uVar6);
  if (local_2e == -600) {
    DEHK07_31_OCT_83_0002(0xfda8,iVar2,uVar6);
    local_2e = 2;
  }
  if (local_2e < 0) {
    return local_2e;
  }
  DEHK11_26_JUN_84_0232
            ((int)*(undefined4 *)param_5,(int)((ulong)*(undefined4 *)param_5 >> 0x10),iVar2,uVar6);
  if (param_6._2_2_ == 0 && (undefined2 *)param_6 == (undefined2 *)0x0) {
    return 2;
  }
  *param_6 = *(undefined2 *)(*param_5 + *(int *)((int)local_10 + 1) + 0xe);
  return 2;
}


// ---- DEFI22_08_MAY_84_0267 @ 014c:0267

int __stdcall16far
DEFI22_08_MAY_84_0267
          (undefined2 param_1,undefined2 *param_2,int *param_3,undefined4 param_4,undefined2 param_5
          ,undefined4 param_6,undefined4 param_7)

{
  undefined4 uVar1;
  int iVar2;
  int *piVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  int local_c;
  int local_a;
  
  uVar4 = (undefined2)((ulong)param_3 >> 0x10);
  piVar3 = (int *)param_3;
  *param_3 = 0;
  piVar3[1] = 0;
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  *param_2 = 0;
  ((undefined2 *)param_2)[1] = 0;
  uVar6 = (undefined2)((ulong)param_7 >> 0x10);
  uVar1 = *(undefined4 *)((int)param_7 + 0x24);
  uVar7 = (undefined2)((ulong)uVar1 >> 0x10);
  iVar2 = (int)uVar1;
  local_c = 2;
  while( true ) {
    local_a = DEFI22_08_MAY_84_0002
                        (*(undefined2 *)(iVar2 + 2),iVar2 + *(int *)(iVar2 + 6) + 8,uVar7,param_1,
                         (undefined2 *)param_2,uVar5,piVar3,uVar4,(int)param_4,
                         (int)((ulong)param_4 >> 0x10),param_5,(int)param_6,
                         (int)((ulong)param_6 >> 0x10),(int)param_7,uVar6);
    if (1 < local_a) {
      return local_a;
    }
    if (local_a != -0x250) break;
    local_c = local_a;
    if (piVar3[1] == 0 && *param_3 == 0) {
      return -0x250;
    }
  }
  if (local_c < 2) {
    local_a = local_c;
  }
  return local_a;
}


