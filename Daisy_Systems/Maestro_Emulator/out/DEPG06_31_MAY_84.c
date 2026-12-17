// ---- DEPG06_31_MAY_84_0002 @ 01ac:0002

uint __stdcall16far
DEPG06_31_MAY_84_0002
          (undefined4 param_1,undefined2 param_2,undefined4 *param_3,undefined4 *param_4,
          int *param_5,undefined4 *param_6,undefined4 param_7)

{
  undefined4 uVar1;
  int iVar2;
  uint uVar3;
  undefined2 uVar4;
  int iVar5;
  undefined2 uVar6;
  
  iVar5 = (int)((ulong)*param_6 >> 0x10);
  iVar2 = (int)*param_6;
  *param_5 = iVar2;
  ((int *)param_5)[1] = iVar5;
  uVar1 = *param_4;
  *(int *)param_3 = (int)uVar1;
  *(undefined2 *)((int)(undefined4 *)param_3 + 2) = (int)((ulong)uVar1 >> 0x10);
  if (iVar5 != 0 || iVar2 != 0) {
    uVar6 = (undefined2)((ulong)param_7 >> 0x10);
    uVar4 = (undefined2)param_7;
    uVar3 = DEFR03_22_MAR_84_02b0
                      (0xff,(undefined4 *)param_6,(int)((ulong)param_6 >> 0x10),
                       (int)*(undefined4 *)param_5,(int)((ulong)*(undefined4 *)param_5 >> 0x10),
                       uVar4,uVar6);
    if ((int)uVar3 < 0) {
      return uVar3;
    }
    uVar3 = DEFI04_10_MAY_84_0002
                      ((undefined4 *)param_4,(int)((ulong)param_4 >> 0x10),(int)*param_6,
                       (int)((ulong)*param_6 >> 0x10),uVar4,uVar6);
    if ((int)uVar3 < 0) {
      return uVar3;
    }
    uVar3 = DEPG02_18_JUL_83_0002
                      ((int)param_1,(int)((ulong)param_1 >> 0x10),(int)*param_3,
                       (int)((ulong)*param_3 >> 0x10),(int)*param_4,(int)((ulong)*param_4 >> 0x10),
                       (int)*(undefined4 *)param_5,(int)((ulong)*(undefined4 *)param_5 >> 0x10),
                       (int)*param_6,(int)((ulong)*param_6 >> 0x10),uVar4,uVar6);
    if (0x7fff < uVar3) {
      DEFR05_27_MAR_84_00cb
                ((int)*param_6,(int)((ulong)*param_6 >> 0x10),(int)*param_4,
                 (int)((ulong)*param_4 >> 0x10),uVar4,uVar6);
      return uVar3;
    }
  }
  return 2;
}


