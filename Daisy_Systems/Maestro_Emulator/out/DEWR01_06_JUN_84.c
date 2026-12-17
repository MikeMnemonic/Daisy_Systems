// ---- DEWR01_06_JUN_84_0002 @ 01ce:0002

void __stdcall16far DEWR01_06_JUN_84_0002(undefined1 *param_1)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  int iVar3;
  undefined1 *puVar4;
  undefined1 *puVar5;
  undefined1 *puVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  undefined1 local_1d [3];
  undefined1 local_1a;
  int local_7;
  undefined1 local_5;
  
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  puVar6 = (undefined1 *)param_1;
  puVar4 = local_1d;
  puVar5 = puVar6;
  for (iVar3 = 0x19; iVar3 != 0; iVar3 = iVar3 + -1) {
    puVar2 = puVar4;
    puVar4 = puVar4 + 1;
    puVar1 = puVar5;
    puVar5 = puVar5 + 1;
    *puVar2 = *puVar1;
  }
  puVar4 = puVar6 + 0x19;
  puVar5 = puVar6 + 0x12;
  iVar3 = *(int *)(puVar6 + 1) + -0x27;
  LOCK();
  UNLOCK();
  for (; iVar3 != 0; iVar3 = iVar3 + -1) {
    puVar2 = puVar5;
    puVar5 = puVar5 + 1;
    puVar1 = puVar4;
    puVar4 = puVar4 + 1;
    *puVar2 = *puVar1;
  }
  puVar6[0x11] = local_5;
  puVar6[3] = local_1a;
  *(int *)(puVar6 + 0xf) = local_7 + -4;
  *(int *)(puVar6 + 1) = local_7 + 10;
  puVar6[0xe] = 1;
  return;
}


