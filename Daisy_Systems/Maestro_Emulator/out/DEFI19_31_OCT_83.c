// ---- DEFI19_31_OCT_83_0002 @ 014a:0002

uint __stdcall16far
DEFI19_31_OCT_83_0002(undefined2 param_1,undefined2 param_2,int param_3,int param_4,int *param_5)

{
  int iVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  int iVar5;
  int iVar6;
  char local_11;
  undefined4 local_8;
  
  local_8 = (byte *)CONCAT22(param_5._2_2_,(int *)param_5 + 4);
  iVar1 = *(int *)((int)(int *)param_5 + 5);
  param_4 = param_4 + *param_5;
  param_3 = param_3 + ((int *)param_5)[1];
  do {
    if (((byte *)((int)(int *)param_5 + iVar1 + -1) <= (byte *)local_8) || (4 < *local_8)) {
      return (uint)(byte *)local_8 & 0xff00;
    }
    uVar4 = (undefined2)((ulong)local_8 >> 0x10);
                    /* WARNING: Switch is manually overridden */
    switch(*local_8) {
    case 0:
      local_11 = DEFI20_14_JUL_83_0002
                           (param_1,param_2,*(undefined2 *)((byte *)local_8 + 1),1,param_3,param_4);
      param_4 = param_4 + *(int *)((byte *)local_8 + 1);
      break;
    case 1:
      iVar2 = *(int *)((byte *)local_8 + 1);
      param_4 = param_4 - iVar2;
      iVar3 = param_4 + 1;
      iVar5 = 1;
      iVar6 = param_3;
      goto LAB_014a_00f3;
    case 2:
      local_11 = DEFI20_14_JUL_83_0002
                           (param_1,param_2,1,*(undefined2 *)((byte *)local_8 + 1),param_3,param_4);
      param_3 = param_3 + *(int *)((byte *)local_8 + 1);
      break;
    case 3:
      iVar5 = *(int *)((byte *)local_8 + 1);
      param_3 = param_3 - iVar5;
      iVar2 = 1;
      iVar6 = param_3 + 1;
      iVar3 = param_4;
LAB_014a_00f3:
      local_11 = DEFI20_14_JUL_83_0002(param_1,param_2,iVar2,iVar5,iVar6,iVar3);
    }
    if (local_11 == -1) {
      return CONCAT11((char)((ulong)local_8 >> 8),0xff);
    }
    local_8 = (byte *)CONCAT22(uVar4,(byte *)local_8 + 4);
  } while( true );
}


