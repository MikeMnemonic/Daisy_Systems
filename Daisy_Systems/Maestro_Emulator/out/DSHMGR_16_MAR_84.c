// ---- FUN_00bb_019a @ 00bb:019a

void FUN_00bb_019a(byte param_1,undefined4 param_2,undefined4 param_3)

{
  byte bVar1;
  undefined2 in_CX;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined1 local_5;
  undefined2 uStack_4;
  
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  iVar3 = (int)param_3;
  uVar5 = (undefined2)((ulong)param_3 >> 0x10);
  if (*(uint *)(iVar2 + 0x1f) < 0x4000) {
    if (*(int *)(iVar2 + 0x1f) == 0) {
      uStack_4 = 2;
    }
    else {
      if ((param_1 & 1) == 0) {
        bVar1 = *(byte *)(iVar2 + 0x1c);
      }
      else {
        bVar1 = *(byte *)(iVar2 + 0x1c) | 1;
      }
      DSHGLB_17_JAN_84_0878();
      _local_5 = (undefined2)CONCAT21(in_CX,bVar1);
      if (*(char *)(iVar2 + 0x1c) == '\0') {
        uStack_4 = DSHMOD_18_JAN_85_0bfd
                             (_local_5,*(undefined2 *)(iVar2 + 0x1d),
                              (int)*(undefined4 *)(iVar2 + 0x21),
                              (int)((ulong)*(undefined4 *)(iVar2 + 0x21) >> 0x10),
                              *(undefined2 *)(iVar2 + 0x1f),iVar3,uVar5);
      }
      else {
        uStack_4 = DSHMOD_18_JAN_85_0630
                             (_local_5,*(undefined2 *)(iVar2 + 0x1d),
                              (int)*(undefined4 *)(iVar2 + 0x21),
                              (int)((ulong)*(undefined4 *)(iVar2 + 0x21) >> 0x10),
                              *(undefined2 *)(iVar2 + 0x1f),iVar3,uVar5);
      }
      DSHGLB_17_JAN_84_088f();
    }
  }
  else {
    uStack_4 = 0xfefe;
  }
  if (0x7fff < uStack_4) {
    DSHUTL_08_MAR_84_0615
              (uStack_4,(int)*(undefined4 *)(iVar3 + 0x89),
               (int)((ulong)*(undefined4 *)(iVar3 + 0x89) >> 0x10));
  }
  *(uint *)(iVar2 + 0x18) = uStack_4;
  return;
}


// ---- FUN_00bb_02aa @ 00bb:02aa

void FUN_00bb_02aa(byte param_1,undefined4 param_2,undefined4 param_3)

{
  byte bVar1;
  undefined2 in_CX;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined1 local_5;
  undefined2 uStack_4;
  
  DSHGLB_17_JAN_84_0878();
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  iVar3 = (int)param_3;
  uVar5 = (undefined2)((ulong)param_3 >> 0x10);
  if (((*(int *)(iVar2 + 0x1f) == -1) &&
      (*(int *)(iVar2 + 0x23) == 0 && *(int *)(iVar2 + 0x21) == 0)) &&
     ((*(byte *)(iVar2 + 0x1c) & 0x80) != 0)) {
    uStack_4 = DSHMOD_18_JAN_85_094d(iVar3,uVar5);
  }
  else if (*(uint *)(iVar2 + 0x1f) < 0x4000) {
    if (*(int *)(iVar2 + 0x1f) == 0) {
      uStack_4 = 2;
    }
    else {
      if ((param_1 & 1) == 0) {
        bVar1 = *(byte *)(iVar2 + 0x1c);
      }
      else {
        bVar1 = *(byte *)(iVar2 + 0x1c) | 1;
      }
      _local_5 = (undefined2)CONCAT21(in_CX,bVar1);
      if (*(char *)(iVar2 + 0x1c) == '\0') {
        uStack_4 = DSHMOD_18_JAN_85_0b2c
                             (_local_5,*(undefined2 *)(iVar2 + 0x1d),
                              (int)*(undefined4 *)(iVar2 + 0x21),
                              (int)((ulong)*(undefined4 *)(iVar2 + 0x21) >> 0x10),
                              *(undefined2 *)(iVar2 + 0x1f),iVar3,uVar5);
      }
      else {
        uStack_4 = DSHMOD_18_JAN_85_04df
                             (_local_5,*(undefined2 *)(iVar2 + 0x1d),
                              (int)*(undefined4 *)(iVar2 + 0x21),
                              (int)((ulong)*(undefined4 *)(iVar2 + 0x21) >> 0x10),
                              *(undefined2 *)(iVar2 + 0x1f),iVar3,uVar5);
      }
    }
  }
  else {
    uStack_4 = 0xfefe;
  }
  DSHGLB_17_JAN_84_088f();
  if (0x7fff < uStack_4) {
    DSHUTL_08_MAR_84_0615
              (uStack_4,(int)*(undefined4 *)(iVar3 + 0x89),
               (int)((ulong)*(undefined4 *)(iVar3 + 0x89) >> 0x10));
  }
  *(uint *)(iVar2 + 0x18) = uStack_4;
  return;
}


