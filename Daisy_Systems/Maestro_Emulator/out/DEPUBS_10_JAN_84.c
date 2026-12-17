// ---- DEPUBS_10_JAN_84_0002 @ 0079:0002

undefined2 __cdecl16far DEPUBS_10_JAN_84_0002(void)

{
  undefined2 uVar1;
  int iVar2;
  uint uVar3;
  undefined2 *in_CX;
  undefined2 unaff_SS;
  undefined4 local_8;
  
  uVar1 = DAT_0079_0000;
  local_8 = (undefined2 *)CONCAT22(in_CX,in_CX);
  iVar2 = SCRL_0063(&local_8,unaff_SS,2);
  if (-1 < iVar2) {
    *(undefined2 *)0x14 = *local_8;
    iVar2 = SYSL_0156(0,0,0xe,4,uVar1,0xd8,uVar1);
  }
  if ((((-1 < iVar2) && (iVar2 = SYSL_0156(0,0,0xe,6,uVar1,0xe9,uVar1), -1 < iVar2)) &&
      (uVar3 = SCRL_0063(0x16,uVar1,1), -1 < (int)uVar3)) &&
     (((iVar2 = SCRL_0063(0x10,uVar1,uVar3 & 0xff00), -1 < iVar2 &&
       (iVar2 = SCRL_0063(8,uVar1,7), -1 < iVar2)) &&
      (uVar3 = SCRL_0063(0xc,uVar1,8), uVar3 < 0x8000)))) {
    return 2;
  }
  return 0xfdbf;
}


