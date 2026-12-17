// ---- DEOB03_12_JUL_83_0002 @ 0190:0002

void __stdcall16far
DEOB03_12_JUL_83_0002(undefined1 *param_1,undefined2 param_2,undefined1 param_3,undefined2 *param_4)

{
  undefined2 uVar1;
  undefined1 *puVar2;
  undefined2 *puVar3;
  undefined2 uVar4;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  puVar2 = (undefined1 *)param_1;
  *param_1 = 1;
  *(undefined2 *)(puVar2 + 1) = 0x16;
  puVar2[3] = 1;
  puVar2[4] = 0;
  *(undefined2 *)(puVar2 + 5) = 2;
  uVar1 = DEOB04_12_JUL_83_0002(param_2,puVar2,uVar4);
  *(undefined2 *)(puVar2 + 7) = uVar1;
  puVar2[9] = 0;
  puVar2[0xe] = 2;
  *(undefined2 *)(puVar2 + 0xf) = 8;
  puVar2[0x15] = param_3;
  *(undefined2 *)(puVar2 + 10) = *param_4;
  uVar1 = (undefined2)((ulong)param_4 >> 0x10);
  puVar3 = (undefined2 *)param_4;
  *(undefined2 *)(puVar2 + 0xc) = puVar3[1];
  *(undefined2 *)(puVar2 + 0x13) = puVar3[2];
  *(undefined2 *)(puVar2 + 0x11) = puVar3[3];
  return;
}


