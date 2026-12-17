// ---- DETB01_12_JUL_83_0002 @ 01b0:0002

undefined2 __stdcall16far DETB01_12_JUL_83_0002(undefined4 *param_1)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  uint uVar4;
  int iVar5;
  undefined4 *puVar6;
  undefined1 *puVar7;
  undefined1 *puVar8;
  undefined2 uVar9;
  undefined2 unaff_SS;
  uint local_a;
  undefined1 local_8 [4];
  
  uVar9 = (undefined2)((ulong)param_1 >> 0x10);
  puVar6 = (undefined4 *)param_1;
  if (*(uint *)((int)puVar6 + 10) <= *(uint *)(puVar6 + 3)) {
    local_a = *(uint *)((int)puVar6 + 0xe);
    if (local_a <= *(uint *)((int)puVar6 + 10)) {
      local_a = *(uint *)((int)puVar6 + 10) + *(int *)(puVar6 + 4);
    }
    uVar4 = *(uint *)((int)puVar6 + 0x12);
    if ((uVar4 < local_a) && (local_a = uVar4, uVar4 <= *(uint *)(puVar6 + 3))) {
      return 0xfe71;
    }
    uVar4 = SYSL_0087(0,local_a * *(int *)((int)puVar6 + 6),0,local_8,unaff_SS);
    if (0x7fff < uVar4) {
      return 0xfe87;
    }
    if ((int)((ulong)*param_1 >> 0x10) != 0 || (int)*param_1 != 0) {
      puVar3 = (undefined1 *)*param_1;
      puVar7 = (undefined1 *)puVar3;
      puVar8 = local_8._0_2_;
      for (iVar5 = *(int *)((int)puVar6 + 10) * *(int *)((int)puVar6 + 6); iVar5 != 0;
          iVar5 = iVar5 + -1) {
        puVar2 = puVar8;
        puVar8 = puVar8 + 1;
        puVar1 = puVar7;
        puVar7 = puVar7 + 1;
        *puVar2 = *puVar1;
      }
      uVar4 = SYSL_0090((int)*param_1,(int)((ulong)*param_1 >> 0x10));
      if (0x7fff < uVar4) {
        SYSL_0090(local_8._0_2_,local_8._2_2_);
        return 0xfeca;
      }
    }
    *(uint *)((int)puVar6 + 10) = local_a;
    *(undefined1 **)param_1 = local_8._0_2_;
    *(undefined2 *)((int)puVar6 + 2) = local_8._2_2_;
  }
  return 2;
}


