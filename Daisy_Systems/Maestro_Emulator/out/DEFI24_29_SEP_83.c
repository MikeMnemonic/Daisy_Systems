// ---- DEFI24_29_SEP_83_0002 @ 0150:0002

uint __stdcall16far
DEFI24_29_SEP_83_0002
          (int *param_1,uint *param_2,undefined2 param_3,undefined4 param_4,undefined4 param_5,
          undefined4 param_6)

{
  int iVar1;
  uint uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined2 unaff_SS;
  uint local_1e;
  uint local_6;
  
  uVar2 = UTNTX2_04ed(&local_6,unaff_SS,(int)param_4,(int)((ulong)param_4 >> 0x10),param_3);
  if (uVar2 < 0x8000) {
    iVar5 = (int)((ulong)param_5 >> 0x10);
    param_5._0_2_ = (int)param_5 + *(int *)((int)param_5 + 1);
    iVar4 = (int)param_5;
    DECT01_14_JUL_83_0002
              (*(undefined2 *)((int)param_5 + 0xe),(int)param_6,(int)((ulong)param_6 >> 0x10));
    if (iVar5 != 0 || iVar4 != 0) {
      iVar3 = iVar4 + 0xc;
      for (local_1e = 0; local_1e < *(uint *)(iVar4 + 4); local_1e = local_1e + 1) {
        iVar1 = local_1e * 0x13;
        if (*(byte *)(iVar3 + iVar1 + 5) == local_6) {
          *param_2 = local_1e;
          *param_1 = *(int *)((int)param_5 + 10) + *(int *)(iVar3 + iVar1);
          ((int *)param_1)[1] = *(int *)((int)param_5 + 0xc) + *(int *)(iVar3 + iVar1 + 2);
          return 2;
        }
      }
    }
    uVar2 = 0xfdb8;
  }
  return uVar2;
}


// ---- DEFI24_29_SEP_83_00d6 @ 0150:00d6

int __stdcall16far
DEFI24_29_SEP_83_00d6
          (undefined2 *param_1,uint *param_2,undefined2 param_3,undefined4 param_4,
          undefined4 param_5)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 unaff_SS;
  uint local_a;
  int local_8;
  undefined2 uStack_6;
  
  iVar2 = UTNTX2_04ed(&local_a,unaff_SS,(int)param_4,(int)((ulong)param_4 >> 0x10),param_3);
  if (-1 < iVar2) {
    local_8 = 0;
    uStack_6 = 0;
    uVar1 = uStack_6;
    do {
      uStack_6 = uVar1;
      DEFI07_31_OCT_83_0002(0xff,8,local_8,0,(int)param_5,(int)((ulong)param_5 >> 0x10));
      if (local_8 == 0) {
        return -0x248;
      }
    } while (*(byte *)(local_8 + 0x1d) != local_a);
    *param_2 = (uint)*(byte *)(local_8 + 4);
    *param_1 = *(undefined2 *)(local_8 + 10);
    ((undefined2 *)param_1)[1] = *(undefined2 *)(local_8 + 0xc);
    iVar2 = 2;
  }
  return iVar2;
}


// ---- DEFI24_29_SEP_83_016b @ 0150:016b

undefined2 __stdcall16far
DEFI24_29_SEP_83_016b
          (undefined2 *param_1,uint *param_2,int param_3,char *param_4,undefined4 param_5)

{
  char *pcVar1;
  char *pcVar2;
  int iVar3;
  int iVar4;
  char *pcVar5;
  char *pcVar6;
  bool bVar7;
  int local_8;
  
  local_8 = 0;
  do {
    DEFI07_31_OCT_83_0002(0xff,8,local_8,0,(int)param_5,(int)((ulong)param_5 >> 0x10));
    if (local_8 == 0) {
      return 0xfdba;
    }
    pcVar5 = (char *)(local_8 + 0x1e);
    pcVar6 = (char *)param_4;
    bVar7 = false;
    iVar3 = param_3;
    do {
      iVar4 = iVar3;
      iVar3 = iVar4;
      if (iVar4 == 0) goto LAB_0150_01c3;
      do {
        if (iVar3 == 0) break;
        iVar3 = iVar3 + -1;
        pcVar2 = pcVar6;
        pcVar6 = pcVar6 + 1;
        pcVar1 = pcVar5;
        pcVar5 = pcVar5 + 1;
        bVar7 = *pcVar1 == *pcVar2;
      } while (bVar7);
    } while (bVar7);
    iVar4 = iVar4 - iVar3;
LAB_0150_01c3:
    if (iVar4 == 0) {
      *param_2 = (uint)*(byte *)(local_8 + 4);
      *param_1 = *(undefined2 *)(local_8 + 10);
      ((undefined2 *)param_1)[1] = *(undefined2 *)(local_8 + 0xc);
      return 2;
    }
  } while( true );
}


// ---- DEFI24_29_SEP_83_01fe @ 0150:01fe

undefined2 __stdcall16far
DEFI24_29_SEP_83_01fe
          (int *param_1,uint *param_2,int param_3,char *param_4,undefined4 param_5,
          undefined4 param_6)

{
  char *pcVar1;
  char *pcVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  char *pcVar7;
  char *pcVar8;
  int iVar9;
  bool bVar10;
  uint local_1e;
  
  iVar9 = (int)((ulong)param_5 >> 0x10);
  param_5._0_2_ = (int)param_5 + *(int *)((int)param_5 + 1);
  iVar6 = (int)param_5;
  DECT01_14_JUL_83_0002
            (*(undefined2 *)((int)param_5 + 0xe),(int)param_6,(int)((ulong)param_6 >> 0x10));
  if (iVar9 != 0 || iVar6 != 0) {
    iVar3 = iVar6 + 0xc;
    for (local_1e = 0; bVar10 = *(uint *)(iVar6 + 4) == local_1e, local_1e < *(uint *)(iVar6 + 4);
        local_1e = local_1e + 1) {
      pcVar7 = (char *)(iVar3 + local_1e * 0x13 + 6);
      pcVar8 = (char *)param_4;
      iVar4 = param_3;
      do {
        iVar5 = iVar4;
        iVar4 = iVar5;
        if (iVar5 == 0) goto LAB_0150_0281;
        do {
          if (iVar4 == 0) break;
          iVar4 = iVar4 + -1;
          pcVar2 = pcVar8;
          pcVar8 = pcVar8 + 1;
          pcVar1 = pcVar7;
          pcVar7 = pcVar7 + 1;
          bVar10 = *pcVar1 == *pcVar2;
        } while (bVar10);
      } while (bVar10);
      iVar5 = iVar5 - iVar4;
LAB_0150_0281:
      if (iVar5 == 0) {
        *param_2 = local_1e;
        *param_1 = *(int *)((int)param_5 + 10) + *(int *)(iVar3 + local_1e * 0x13);
        ((int *)param_1)[1] = *(int *)((int)param_5 + 0xc) + *(int *)(iVar3 + local_1e * 0x13 + 2);
        return 2;
      }
    }
  }
  return 0xfdba;
}


