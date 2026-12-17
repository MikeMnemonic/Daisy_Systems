// ---- DERASE_08_NOV_83_0002 @ 007d:0002

void __stdcall16far DERASE_08_NOV_83_0002(undefined2 *param_1)

{
  undefined4 uVar1;
  
  uVar1 = *(undefined4 *)0x6;
  *param_1 = (int)uVar1;
  ((undefined2 *)param_1)[1] = (int)((ulong)uVar1 >> 0x10);
  return;
}


// ---- DERASE_08_NOV_83_0025 @ 007d:0025

void __stdcall16far DERASE_08_NOV_83_0025(undefined4 param_1)

{
  undefined2 uVar1;
  
  uVar1 = DAT_007d_0000;
  *(undefined2 *)0x6 = (int)param_1;
  *(undefined2 *)0x8 = (int)((ulong)param_1 >> 0x10);
  return;
}


// ---- DERASE_08_NOV_83_003d @ 007d:003d

undefined2 __stdcall16far DERASE_08_NOV_83_003d(undefined4 param_1)

{
  undefined2 uVar1;
  undefined2 uVar2;
  int in_CX;
  undefined2 unaff_SS;
  int local_8;
  int iStack_6;
  
  uVar1 = DAT_007d_0000;
  local_8 = in_CX;
  iStack_6 = in_CX;
  DERASE_08_NOV_83_0002(&local_8,unaff_SS,(int)param_1,(int)((ulong)param_1 >> 0x10));
  if (iStack_6 == 0 && local_8 == 0) {
    uVar2 = 2;
  }
  else {
    uVar2 = SYSL_0090(local_8,iStack_6);
    *(undefined2 *)0x0 = uVar2;
    *(undefined2 *)0x6 = 0;
    *(undefined2 *)0x8 = 0;
  }
  return uVar2;
}


// ---- DERASE_08_NOV_83_0085 @ 007d:0085

uint __stdcall16far
DERASE_08_NOV_83_0085
          (undefined2 param_1,undefined4 *param_2,int *param_3,undefined4 param_4,undefined4 param_5
          )

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  undefined2 uVar4;
  uint uVar5;
  undefined2 uVar6;
  undefined1 *puVar7;
  undefined1 *puVar8;
  undefined1 *puVar9;
  undefined2 uVar10;
  int iVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  undefined2 unaff_SS;
  undefined1 local_c [4];
  undefined1 local_8 [4];
  
  uVar4 = DAT_007d_0000;
  *(undefined2 *)0x0 = 2;
  *(undefined2 *)0x2 = 2;
  *(undefined2 *)0x4 = 2;
  uVar10 = (undefined2)((ulong)param_5 >> 0x10);
  uVar6 = (undefined2)param_5;
  uVar5 = DEFR03_22_MAR_84_02b0
                    (param_1,local_8,unaff_SS,(int)param_4,(int)((ulong)param_4 >> 0x10),uVar6,
                     uVar10);
  *(uint *)0x0 = uVar5;
  if (uVar5 < 0x8000) {
    iVar11 = (int)((ulong)param_3 >> 0x10);
    if (iVar11 != 0 || (int *)param_3 != (int *)0x0) {
      DEFR02_11_MAR_84_0002(-((int *)param_3)[1],-*param_3,local_8._0_2_,local_8._2_2_);
    }
    uVar12 = (undefined2)((ulong)param_2 >> 0x10);
    uVar5 = SYSL_0087(0,*(undefined2 *)(local_8._0_2_ + 6),0,(undefined4 *)param_2,uVar12);
    *(uint *)0x0 = uVar5;
    puVar7 = local_8._0_2_;
    uVar13 = local_8._2_2_;
    if (uVar5 < 0x8000) {
      puVar3 = (undefined1 *)*param_2;
      puVar9 = (undefined1 *)puVar3;
      puVar8 = puVar7;
      for (iVar11 = *(int *)(puVar7 + 6); iVar11 != 0; iVar11 = iVar11 + -1) {
        puVar2 = puVar9;
        puVar9 = puVar9 + 1;
        puVar1 = puVar8;
        puVar8 = puVar8 + 1;
        *puVar2 = *puVar1;
      }
    }
    else {
      *(undefined2 *)param_2 = 0;
      *(undefined2 *)((int)(undefined4 *)param_2 + 2) = 0;
    }
    iVar11 = DEFI04_10_MAY_84_0002(local_c,unaff_SS,puVar7,uVar13,uVar6,uVar10);
    *(int *)0x2 = iVar11;
    if (1 < iVar11) {
      uVar6 = DEFR05_27_MAR_84_00cb
                        (local_8._0_2_,local_8._2_2_,local_c._0_2_,local_c._2_2_,uVar6,uVar10);
      *(undefined2 *)0x4 = uVar6;
    }
    uVar5 = *(uint *)0x0;
    if ((-1 < (int)uVar5) && (uVar5 = *(uint *)0x2, -1 < (int)uVar5)) {
      uVar5 = *(uint *)0x2;
    }
  }
  return uVar5;
}


