// ---- LQ_DWORD_DIVIDE_0000 @ 01fc:0000

uint __cdecl16far LQ_DWORD_DIVIDE_0000(void)

{
  uint uVar1;
  ulong uVar2;
  uint in_AX;
  uint uVar3;
  uint in_CX;
  int iVar4;
  uint in_DX;
  int iVar5;
  uint uVar6;
  uint unaff_DI;
  uint uVar7;
  uint uVar8;
  bool bVar9;
  
  if (unaff_DI != 0) {
    iVar5 = 0;
    uVar7 = 0;
    iVar4 = 0x20;
    do {
      uVar6 = iVar5 << 1 | (uint)((int)uVar7 < 0);
      uVar3 = in_AX * 2;
      uVar2 = (ulong)CONCAT12((int)in_AX < 0,in_DX) << 1;
      in_DX = (uint)uVar2 | (uint)((int)in_AX < 0);
      uVar8 = uVar7 * 2 + (uint)((uVar2 & 0x10000) != 0);
      uVar7 = uVar8 - in_CX;
      uVar8 = (uint)(uVar8 < in_CX);
      uVar1 = uVar6 - unaff_DI;
      iVar5 = uVar1 - uVar8;
      in_AX = uVar3 + 1;
      if (uVar6 < unaff_DI || uVar1 < uVar8) {
        bVar9 = CARRY2(uVar7,in_CX);
        uVar7 = uVar7 + in_CX;
        iVar5 = iVar5 + unaff_DI + (uint)bVar9;
        in_AX = uVar3;
      }
      iVar4 = iVar4 + -1;
    } while (iVar4 != 0);
    return in_AX;
  }
  if (in_DX < in_CX) {
    return (uint)(CONCAT22(in_DX,in_AX) / (ulong)in_CX);
  }
  return (uint)(((ulong)in_DX % (ulong)in_CX << 0x10 | (ulong)in_AX) / (ulong)in_CX);
}


// ---- LQ_DWORD_DIVIDE_0050 @ 01fc:0050

int __cdecl16far LQ_DWORD_DIVIDE_0050(void)

{
  int in_AX;
  int in_CX;
  
  return in_CX * in_AX;
}


