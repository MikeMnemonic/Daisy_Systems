// ---- DEFR10_12_JUL_83_0002 @ 016a:0002

void __stdcall16far
DEFR10_12_JUL_83_0002(undefined1 *param_1,undefined4 param_2,int param_3,undefined4 param_4)

{
  int iVar1;
  undefined1 *puVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  param_2._0_2_ = (int)param_2 + *(int *)((int)param_2 + 1);
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  puVar2 = (undefined1 *)param_1;
  *param_1 = 1;
  puVar2[3] = 3;
  puVar2[4] = 1;
  *(undefined2 *)(puVar2 + 5) = 0;
  *(undefined2 *)(puVar2 + 7) = 0;
  puVar2[0x11] = 1;
  puVar2[9] = 0;
  *(undefined2 *)(puVar2 + 0x14) = 1;
  *(int *)(puVar2 + 0x12) = param_3;
  *(undefined2 *)(puVar2 + 10) = *(undefined2 *)((int)param_2 + 10);
  *(undefined2 *)(puVar2 + 0xc) = *(undefined2 *)((int)param_2 + 0xc);
  iVar1 = DEOB08_12_JUL_83_0002(param_3);
  *(int *)(puVar2 + 1) = iVar1;
  puVar2[0xe] = 0;
  *(int *)(puVar2 + 0xf) = iVar1 + -0xe;
  *(undefined2 *)(puVar2 + param_3 * 2 + 0x16) = 0xffff;
  DEOB05_12_JUL_83_0002(param_3,puVar2 + 0x16,uVar4,(int)param_4,(int)((ulong)param_4 >> 0x10));
  return;
}


