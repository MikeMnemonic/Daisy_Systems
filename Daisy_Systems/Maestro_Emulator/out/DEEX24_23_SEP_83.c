// ---- DEEX24_23_SEP_83_0002 @ 0124:0002

undefined2 __stdcall16far
DEEX24_23_SEP_83_0002(uint *param_1,undefined4 param_2,undefined2 param_3,undefined4 param_4)

{
  char cVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined4 uVar5;
  uint uVar6;
  int *piVar7;
  undefined2 uVar8;
  undefined2 unaff_SS;
  undefined4 local_1e;
  int local_1a;
  int local_18;
  undefined2 local_16;
  int local_14;
  int local_12;
  int local_10;
  int local_e;
  int *local_c;
  int local_8;
  undefined2 local_6;
  
  uVar5 = *(undefined4 *)((int)param_4 + 2);
  local_6 = (undefined2)((ulong)uVar5 >> 0x10);
  local_8 = (int)uVar5;
  local_c = (int *)*(undefined4 *)(local_8 + 0x7a);
  uVar8 = (undefined2)((ulong)local_c >> 0x10);
  piVar7 = (int *)local_c;
  local_1a = *local_c + piVar7[2];
  local_18 = piVar7[1];
  local_16 = 1;
  local_14 = piVar7[3];
  local_12 = piVar7[4];
  local_10 = piVar7[5];
  local_e = -1;
  local_1e = 0;
  uVar6 = SYML_0090(&local_1e,unaff_SS,1,1,&param_3,unaff_SS,&local_1a,unaff_SS);
  if (uVar6 < 0x8000) {
    uVar8 = (undefined2)((ulong)local_c >> 0x10);
    piVar7 = (int *)local_c;
    iVar2 = piVar7[3];
    iVar3 = *local_c;
    iVar4 = piVar7[1];
    *param_1 = 0;
    while( true ) {
      uVar6 = *param_1;
      cVar1 = *(char *)(local_e * iVar2 + iVar3 + uVar6);
      if ((cVar1 == '\0') || ((uint)piVar7[2] <= uVar6)) break;
      *(char *)((int)param_2 + uVar6) = cVar1;
      *param_1 = *param_1 + 1;
    }
    uVar8 = 2;
  }
  else {
    uVar8 = 0xfe8c;
  }
  return uVar8;
}


