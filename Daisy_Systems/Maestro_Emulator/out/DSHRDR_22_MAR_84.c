// ---- DSHRDR_22_MAR_84_0002 @ 00c1:0002

undefined2 __stdcall16far
DSHRDR_22_MAR_84_0002(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  undefined4 uVar1;
  int iVar2;
  uint uVar3;
  undefined2 in_CX;
  undefined2 uVar4;
  
  uVar4 = (undefined2)((ulong)param_4 >> 0x10);
  uVar1 = *(undefined4 *)((int)param_4 + 0x35);
  iVar2 = DSHDSP_28_APR_84_00c8
                    (0xc1,(int)uVar1,(int)((ulong)uVar1 >> 0x10),
                     (int)*(undefined4 *)((int)param_4 + 0x39));
  if ((-1 < iVar2) &&
     (uVar3 = DEOB10_03_APR_84_02ac
                        ((int)param_1,(int)((ulong)param_1 >> 0x10),(int)param_2,
                         (int)((ulong)param_2 >> 0x10),in_CX,in_CX,(int)param_3,
                         (int)((ulong)param_3 >> 0x10)), uVar3 < 0x8000)) {
    return 0xff;
  }
  return 0;
}


// ---- DSHRDR_22_MAR_84_005e @ 00c1:005e

void __stdcall16far
DSHRDR_22_MAR_84_005e(uint *param_1,uint param_2,char *param_3,undefined4 param_4)

{
  char cVar1;
  uint *puVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  bool bVar4;
  uint local_1a;
  uint local_18;
  uint local_16;
  uint local_14;
  int local_e;
  int local_c;
  uint local_a;
  uint local_8;
  uint local_6;
  
  bVar4 = true;
  if (param_3._2_2_ != 0 || (char *)param_3 != (char *)0x0) {
    uVar3 = (undefined2)((ulong)param_4 >> 0x10);
    local_6 = *(uint *)((int)param_4 + 0x90);
    if (*param_3 == '\x04') {
      local_16 = *(uint *)((char *)param_3 + 8);
      local_18 = *(uint *)((char *)param_3 + 0xe);
      local_14 = *(uint *)((char *)param_3 + 10);
      local_1a = *(uint *)((char *)param_3 + 0xc);
      goto LAB_00c1_00dc;
    }
    cVar1 = DSHRDR_22_MAR_84_0002
                      (&local_e,unaff_SS,&local_a,unaff_SS,(char *)param_3,param_3._2_2_,
                       (int)param_4,uVar3);
    bVar4 = cVar1 == '\0';
  }
  if (bVar4) {
    return;
  }
  local_16 = local_a;
  local_14 = local_8;
  local_18 = (local_e - local_a) + 1;
  local_1a = (local_c - local_8) + 1;
LAB_00c1_00dc:
  if (local_6 != 1) {
    local_18 = local_6 * local_18;
    local_1a = local_1a * local_6;
    if ((param_2 & 1) == 0) {
      local_18 = local_18 / local_6;
      local_1a = local_1a / local_6;
    }
  }
  local_18 = local_16 + local_18;
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  puVar2 = (uint *)param_1;
  if ((puVar2[2] == *param_1) || (puVar2[3] == puVar2[1])) {
    *param_1 = local_16;
    puVar2[1] = local_14;
    puVar2[2] = local_18;
  }
  else {
    if (local_16 < *param_1) {
      *param_1 = local_16;
    }
    if (local_14 < puVar2[1]) {
      puVar2[1] = local_14;
    }
    if (puVar2[2] < local_18) {
      puVar2[2] = local_18;
    }
    if (local_14 + local_1a <= puVar2[3]) {
      return;
    }
  }
  puVar2[3] = local_14 + local_1a;
  return;
}


// ---- DSHRDR_22_MAR_84_019c @ 00c1:019c

void __stdcall16far DSHRDR_22_MAR_84_019c(undefined4 param_1,undefined4 param_2)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  undefined1 local_c [8];
  
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  iVar1 = DSHUTL_08_MAR_84_04f7
                    (local_c,unaff_SS,(int)param_1,(int)((ulong)param_1 >> 0x10),iVar2,uVar3);
  if (-1 < iVar1) {
    DSHUTL_08_MAR_84_0144(1,local_c,unaff_SS,iVar2 + 0x22,uVar3,iVar2,uVar3);
    DSHMOD_18_JAN_85_0d27(1,local_c,unaff_SS,iVar2,uVar3);
    DSHMOD_18_JAN_85_0768(1,local_c,unaff_SS,iVar2,uVar3);
  }
  return;
}


