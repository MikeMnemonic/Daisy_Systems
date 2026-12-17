// ---- DEFR12_12_JUL_83_0002 @ 016e:0002

int __stdcall16far DEFR12_12_JUL_83_0002(int *param_1,char *param_2,undefined4 param_3)

{
  char cVar1;
  char *pcVar2;
  char *pcVar3;
  int *piVar4;
  int iVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  int local_1c;
  int local_1a;
  int local_18;
  int local_16;
  int local_14;
  int local_12;
  int local_10;
  int local_e;
  undefined4 local_8;
  
  local_8 = (char *)0x0;
  iVar5 = (int)((ulong)param_2 >> 0x10);
  pcVar3 = (char *)param_2;
  pcVar2 = pcVar3;
  DEFI07_31_OCT_83_0002(0xff,0xff,0,0,pcVar3,iVar5);
  local_8 = (char *)CONCAT22(iVar5,pcVar2);
  if (iVar5 == 0 && pcVar2 == (char *)0x0) {
LAB_016e_0061:
    iVar5 = -0x164;
  }
  else {
    local_1c = *(int *)(pcVar2 + 10);
    local_1a = *(int *)(pcVar2 + 0xc);
    local_18 = local_1c;
    local_16 = local_1a;
    while( true ) {
      iVar6 = (int)((ulong)local_8 >> 0x10);
      pcVar2 = (char *)local_8;
      if (iVar6 == 0 && pcVar2 == (char *)0x0) break;
      if (10 < (byte)pcVar2[3]) goto LAB_016e_0061;
      if (((*local_8 == '\x01') &&
          (((cVar1 = pcVar2[3], cVar1 == '\x01' || (cVar1 == '\x02')) || (cVar1 == '\a')))) ||
         ((pcVar2[3] == '\x03' && (pcVar2[4] != '\x01')))) {
        iVar6 = DEOB10_03_APR_84_0364
                          (&local_14,unaff_SS,&local_10,unaff_SS,pcVar2,iVar6,(int)param_3,
                           (int)((ulong)param_3 >> 0x10));
        if (iVar6 < 0) {
          return iVar6;
        }
        if (local_10 < local_18) {
          local_18 = local_10;
        }
        if (local_e < local_16) {
          local_16 = local_e;
        }
        if (local_1c < local_14) {
          local_1c = local_14;
        }
        if (local_1a < local_12) {
          local_1a = local_12;
        }
      }
      uVar7 = (undefined2)((ulong)local_8 >> 0x10);
      pcVar2 = (char *)local_8;
      DEFI07_31_OCT_83_0002(0xff,0xff,pcVar2,uVar7,pcVar3,iVar5);
      local_8 = (char *)CONCAT22(uVar7,pcVar2);
    }
    uVar7 = (undefined2)((ulong)param_1 >> 0x10);
    piVar4 = (int *)param_1;
    *param_1 = local_18;
    piVar4[1] = local_16;
    piVar4[3] = (local_1c - local_18) + 1;
    piVar4[2] = (local_1a - local_16) + 1;
    iVar5 = 2;
  }
  return iVar5;
}


