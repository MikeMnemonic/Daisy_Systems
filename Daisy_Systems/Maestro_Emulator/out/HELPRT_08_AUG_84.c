// ---- HELPRT_08_AUG_84_0002 @ 00f6:0002

undefined2 __stdcall16far
HELPRT_08_AUG_84_0002
          (undefined2 *param_1,char param_2,byte param_3,undefined1 param_4,undefined1 param_5)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  undefined2 uVar3;
  uint uVar4;
  int iVar5;
  undefined1 *puVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  bool bVar9;
  bool bVar10;
  bool bVar11;
  
  uVar3 = DAT_00f6_0000;
  uVar4 = SYSL_005a(0,0,DAT_00f6_0000);
  if (-1 < (int)uVar4) {
    uVar4 = SYSL_0156(0,0,0xe,0x32,uVar3,0x6f,uVar3);
  }
  if (0x7fff < uVar4) {
    return 0xfee6;
  }
  *(undefined1 *)0x53 = 1;
  *(undefined2 *)0x54 = 0;
  *(uint *)0x56 = (uint)(byte)(param_3 + 9);
  *(undefined2 *)0x58 = 0x6e;
  uVar4 = 0xf7 - param_3;
  *(uint *)0x5a = uVar4;
  *(undefined2 *)0x5c = 0x6e;
  *(undefined2 *)0x5e = 0x2e;
  *(undefined1 *)0x60 = 0x26;
  *(undefined1 *)0x61 = 1;
  *(undefined2 *)0x62 = 0x66;
  *(undefined2 *)0x64 = uVar3;
  *(undefined2 *)0x66 = 0;
  *(undefined2 *)0x68 = 0;
  *(uint *)0x6a = uVar4 / 2;
  *(undefined2 *)0x6c = 0x6e;
  *(undefined1 *)0x6e = 0x20;
  if (param_2 == -1) {
    *(int *)0x5e = *(int *)0x5e - (uint)param_3;
  }
  *(undefined2 *)0x2 = 6;
  *(undefined2 *)0x4 = uVar3;
  iVar5 = SYSL_0009(*(undefined2 *)0x0,1,0xc,0,2,uVar3);
  *(int *)0x34 = iVar5;
  if (-1 < iVar5) {
    *(undefined1 *)0x20 = param_5;
    *(undefined1 *)0x21 = param_4;
    *(undefined2 *)0x22 = 0x53;
    *(undefined2 *)0x24 = uVar3;
    iVar5 = SYSL_0012((int)*(undefined4 *)0x2,(int)((ulong)*(undefined4 *)0x2 >> 0x10),
                      *(undefined2 *)0x32);
    *(int *)0x34 = iVar5;
    bVar11 = SBORROW2(iVar5,-1);
    bVar10 = iVar5 + 1 < 0;
    bVar9 = iVar5 == -1;
    if (iVar5 < 0) goto LAB_00f6_016d;
    iVar5 = *(int *)0x1e;
    bVar11 = SBORROW2(iVar5,-1);
    bVar10 = iVar5 + 1 < 0;
    bVar9 = iVar5 == -1;
    if (iVar5 < 0) goto LAB_00f6_016d;
    iVar5 = SYSL_0009(*(undefined2 *)0x0,1,0xb,0x2a,0x26,uVar3);
    *(int *)0x34 = iVar5;
  }
  bVar11 = SBORROW2(iVar5,-1);
  bVar10 = iVar5 + 1 < 0;
  bVar9 = iVar5 == -1;
  if (-1 < iVar5) {
    uVar7 = (undefined2)((ulong)*(undefined4 *)0x26 >> 0x10);
    iVar5 = (int)*(undefined4 *)0x26;
    *(undefined1 *)(iVar5 + 0x1a) = param_5;
    *(undefined1 *)(iVar5 + 0x1b) = param_4;
    *(undefined1 *)(iVar5 + 0x1c) = 0;
    *(undefined2 *)(iVar5 + 0x1d) = 0;
    *(undefined2 *)(iVar5 + 0x22) = 0xffff;
    iVar5 = SYSL_0087(0,0xf,0,0x2a,uVar3);
    bVar11 = SBORROW2(iVar5,-1);
    bVar10 = iVar5 + 1 < 0;
    bVar9 = iVar5 == -1;
  }
LAB_00f6_016d:
  if (!bVar9 && bVar11 == bVar10) {
    puVar1 = (undefined1 *)*(undefined4 *)0x2a;
    uVar8 = (undefined2)((ulong)puVar1 >> 0x10);
    puVar6 = (undefined1 *)puVar1;
    *puVar1 = 3;
    uVar7 = *(undefined2 *)0x0;
    *(undefined2 *)(puVar6 + 7) = uVar7;
    uVar2 = *(undefined4 *)0x26;
    *(int *)(puVar6 + 0xb) = (int)uVar2;
    *(int *)(puVar6 + 0xd) = (int)((ulong)uVar2 >> 0x10);
    *(undefined2 *)(puVar6 + 9) = 0;
    *(undefined2 *)(puVar6 + 3) = 0;
    *(undefined2 *)(puVar6 + 5) = 0;
    *(undefined2 *)0x2e = puVar6 + 3;
    *(undefined2 *)0x30 = uVar8;
    puVar6[3] = 0xfd;
    *param_1 = puVar6;
    ((undefined2 *)param_1)[1] = uVar8;
    *(undefined2 *)0x2 = 0x36;
    *(undefined2 *)0x4 = uVar3;
    iVar5 = SYSL_0009(uVar7,1,1,0,2,uVar3);
    *(int *)0x34 = iVar5;
    bVar11 = SBORROW2(iVar5,-1);
    bVar10 = iVar5 + 1 < 0;
    bVar9 = iVar5 == -1;
  }
  if (!bVar9 && bVar11 == bVar10) {
    *(undefined1 *)0x50 = param_5;
    *(undefined1 *)0x51 = param_4;
    *(undefined1 *)0x52 = 1;
    iVar5 = SYSL_0012((int)*(undefined4 *)0x2,(int)((ulong)*(undefined4 *)0x2 >> 0x10),
                      *(undefined2 *)0x32);
    *(int *)0x34 = iVar5;
    if ((-1 < iVar5) && (*(uint *)0x4e < 0x8000)) {
      return 2;
    }
  }
  return 0xfee6;
}


