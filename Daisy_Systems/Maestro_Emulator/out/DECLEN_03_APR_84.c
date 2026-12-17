// ---- FUN_0013_0002 @ 0013:0002

int FUN_0013_0002(undefined4 param_1)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  undefined1 local_26 [24];
  uint local_e;
  undefined1 local_c;
  undefined1 local_b;
  undefined1 *local_a;
  
  uVar1 = *(undefined4 *)((int)param_1 + 2);
  uVar4 = (undefined2)((ulong)uVar1 >> 0x10);
  iVar3 = (int)uVar1;
  if (*(int *)(iVar3 + 0x4a) != 0) {
    local_a = local_26;
    iVar2 = SYSL_0009(*(undefined2 *)(iVar3 + 0x4a),1,0x20,0,&local_a,unaff_SS);
    if (iVar2 < 0) {
      return iVar2;
    }
    local_c = *(undefined1 *)(iVar3 + 0x58);
    local_b = *(undefined1 *)(iVar3 + 0x59);
    iVar3 = SYSL_0012(local_26,unaff_SS,*(undefined2 *)(iVar3 + 0x52));
    if ((iVar3 < 0) || (0x7fff < local_e)) {
      return -0x197;
    }
  }
  return 2;
}


// ---- FUN_0013_0085 @ 0013:0085

void FUN_0013_0085(undefined4 param_1)

{
  undefined4 uVar1;
  int iVar2;
  undefined2 uVar3;
  
  uVar1 = *(undefined4 *)((int)param_1 + 2);
  uVar3 = (undefined2)((ulong)uVar1 >> 0x10);
  iVar2 = (int)uVar1;
  if (*(int *)(iVar2 + 0x50) != 0) {
    SYSL_007e(*(int *)(iVar2 + 0x50));
  }
  *(undefined2 *)(iVar2 + 0x50) = 0;
  if (*(int *)(iVar2 + 0x4e) != 0) {
    SYSL_007e(*(int *)(iVar2 + 0x4e));
  }
  *(undefined2 *)(iVar2 + 0x4e) = 0;
  if (*(int *)(iVar2 + 0x4a) != 0) {
    SYSL_007e(*(int *)(iVar2 + 0x4a));
  }
  *(undefined2 *)(iVar2 + 0x4a) = 0;
  return;
}


// ---- FUN_0013_00ec @ 0013:00ec

undefined2 FUN_0013_00ec(undefined4 param_1)

{
  undefined4 *puVar1;
  uint uVar2;
  int iVar3;
  undefined2 uVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  bool bVar7;
  undefined2 local_c;
  int local_a;
  int iStack_8;
  undefined4 *local_6;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  local_6 = (undefined4 *)*(undefined4 *)(iVar3 + 0x1a);
  iVar5 = (int)((ulong)local_6 >> 0x10);
  puVar1 = (undefined4 *)local_6;
  iStack_8 = (int)((ulong)*(undefined4 *)(iVar3 + 2) >> 0x10);
  local_a = (int)*(undefined4 *)(iVar3 + 2);
  bVar7 = iVar5 == 0 && puVar1 == (undefined4 *)0x0;
  if ((iVar5 != 0 || puVar1 != (undefined4 *)0x0) &&
     (bVar7 = iStack_8 == 0 && local_a == 0, iStack_8 != 0 || local_a != 0)) {
    bVar7 = (int)((ulong)*local_6 >> 0x10) == 0 && (int)*local_6 == 0;
  }
  if (!bVar7) {
    if (*(int *)((int)puVar1 + 6) != 0 || *(int *)(puVar1 + 1) != 0) {
      uVar2 = FILEL_002d(*(undefined2 *)(puVar1 + 1),*(undefined2 *)((int)puVar1 + 6),(int)*local_6,
                         (int)((ulong)*local_6 >> 0x10));
      if (0x7fff < uVar2) {
        DEHK07_31_OCT_83_0002(0xfe28,iVar3,uVar4);
      }
      uVar6 = (undefined2)((ulong)local_6 >> 0x10);
      *(undefined2 *)((undefined4 *)local_6 + 1) = 0;
      *(undefined2 *)((int)(undefined4 *)local_6 + 6) = 0;
    }
    if (*(int *)(local_a + 0x9c) != 0 || *(int *)(local_a + 0x9a) != 0) {
      local_c = 1;
      uVar2 = FILEL_0048(&local_c,unaff_SS,0,unaff_DS,local_a + 0x9e,iStack_8,
                         *(undefined2 *)(local_a + 0x9a),*(undefined2 *)(local_a + 0x9c),
                         (int)*local_6,(int)((ulong)*local_6 >> 0x10));
      if (0x7fff < uVar2) {
        DEHK07_31_OCT_83_0002(0xfe20,iVar3,uVar4);
      }
      uVar2 = FILEL_002d(*(undefined2 *)(local_a + 0x9a),*(undefined2 *)(local_a + 0x9c),
                         (int)*local_6,(int)((ulong)*local_6 >> 0x10));
      if (0x7fff < uVar2) {
        DEHK07_31_OCT_83_0002(0xfe1f,iVar3,uVar4);
      }
      *(undefined2 *)(local_a + 0x9a) = 0;
      *(undefined2 *)(local_a + 0x9c) = 0;
    }
    if (*(int *)(local_a + 0x90) != 0 || *(int *)(local_a + 0x8e) != 0) {
      uVar2 = FILEL_002d(*(undefined2 *)(local_a + 0x8e),*(undefined2 *)(local_a + 0x90),
                         (int)*local_6,(int)((ulong)*local_6 >> 0x10));
      if (0x7fff < uVar2) {
        DEHK07_31_OCT_83_0002(0xfe2f,iVar3,uVar4);
      }
      *(undefined2 *)(local_a + 0x8e) = 0;
      *(undefined2 *)(local_a + 0x90) = 0;
    }
    uVar2 = FILEL_0009((int)*local_6,(int)((ulong)*local_6 >> 0x10));
    if (0x7fff < uVar2) {
      DEHK07_31_OCT_83_0002(0xfec3,iVar3,uVar4);
    }
    *(undefined2 *)local_6 = 0;
    *(undefined2 *)((int)(undefined4 *)local_6 + 2) = 0;
  }
  return 2;
}


// ---- FUN_0013_0298 @ 0013:0298

void FUN_0013_0298(undefined4 param_1)

{
  int iVar1;
  undefined4 *puVar2;
  int iVar3;
  undefined2 uVar4;
  int iVar5;
  undefined4 local_e;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  iVar5 = (int)((ulong)*(undefined4 *)(iVar3 + 0x1a) >> 0x10);
  iVar1 = (int)*(undefined4 *)(iVar3 + 0x1a);
  if (iVar5 != 0 || iVar1 != 0) {
    SYSL_0090(iVar1,iVar5);
  }
  *(undefined2 *)(iVar3 + 0x1a) = 0;
  *(undefined2 *)(iVar3 + 0x1c) = 0;
  iVar5 = (int)((ulong)*(undefined4 *)(iVar3 + 0x114) >> 0x10);
  iVar1 = (int)*(undefined4 *)(iVar3 + 0x114);
  if (iVar5 != 0 || iVar1 != 0) {
    SYSL_0090(iVar1,iVar5);
  }
  *(undefined2 *)(iVar3 + 0x114) = 0;
  *(undefined2 *)(iVar3 + 0x116) = 0;
  iVar5 = (int)((ulong)*(undefined4 *)(iVar3 + 0x24) >> 0x10);
  iVar1 = (int)*(undefined4 *)(iVar3 + 0x24);
  if (iVar5 != 0 || iVar1 != 0) {
    SYSL_0090(iVar1,iVar5);
  }
  *(undefined2 *)(iVar3 + 0x24) = 0;
  *(undefined2 *)(iVar3 + 0x26) = 0;
  iVar5 = (int)((ulong)*(undefined4 *)(iVar3 + 0x2e) >> 0x10);
  iVar1 = (int)*(undefined4 *)(iVar3 + 0x2e);
  if (iVar5 != 0 || iVar1 != 0) {
    SYSL_0090(iVar1,iVar5);
  }
  *(undefined2 *)(iVar3 + 0x2e) = 0;
  *(undefined2 *)(iVar3 + 0x30) = 0;
  iVar5 = (int)((ulong)*(undefined4 *)(iVar3 + 0x38) >> 0x10);
  iVar1 = (int)*(undefined4 *)(iVar3 + 0x38);
  if (iVar5 != 0 || iVar1 != 0) {
    SYSL_0090(iVar1,iVar5);
  }
  *(undefined2 *)(iVar3 + 0x38) = 0;
  *(undefined2 *)(iVar3 + 0x3a) = 0;
  iVar5 = (int)((ulong)*(undefined4 *)(iVar3 + 0x4c) >> 0x10);
  iVar1 = (int)*(undefined4 *)(iVar3 + 0x4c);
  if (iVar5 != 0 || iVar1 != 0) {
    SYSL_0090(iVar1,iVar5);
  }
  *(undefined2 *)(iVar3 + 0x4c) = 0;
  *(undefined2 *)(iVar3 + 0x4e) = 0;
  iVar5 = (int)((ulong)*(undefined4 *)(iVar3 + 0x42) >> 0x10);
  iVar1 = (int)*(undefined4 *)(iVar3 + 0x42);
  if (iVar5 != 0 || iVar1 != 0) {
    SYSL_0090(iVar1,iVar5);
  }
  *(undefined2 *)(iVar3 + 0x42) = 0;
  *(undefined2 *)(iVar3 + 0x44) = 0;
  iVar5 = (int)((ulong)*(undefined4 *)(iVar3 + 0x56) >> 0x10);
  iVar1 = (int)*(undefined4 *)(iVar3 + 0x56);
  if (iVar5 != 0 || iVar1 != 0) {
    SYSL_0090(iVar1,iVar5);
  }
  *(undefined2 *)(iVar3 + 0x56) = 0;
  *(undefined2 *)(iVar3 + 0x58) = 0;
  iVar5 = (int)((ulong)*(undefined4 *)(iVar3 + 0x9c) >> 0x10);
  iVar1 = (int)*(undefined4 *)(iVar3 + 0x9c);
  if (iVar5 != 0 || iVar1 != 0) {
    SYSL_0090(iVar1,iVar5);
  }
  *(undefined2 *)(iVar3 + 0x9c) = 0;
  *(undefined2 *)(iVar3 + 0x9e) = 0;
  iVar5 = (int)((ulong)*(undefined4 *)(iVar3 + 0xb0) >> 0x10);
  iVar1 = (int)*(undefined4 *)(iVar3 + 0xb0);
  if (iVar5 != 0 || iVar1 != 0) {
    SYSL_0090(iVar1,iVar5);
  }
  *(undefined2 *)(iVar3 + 0xb0) = 0;
  *(undefined2 *)(iVar3 + 0xb2) = 0;
  iVar5 = (int)((ulong)*(undefined4 *)(iVar3 + 0x74) >> 0x10);
  iVar1 = (int)*(undefined4 *)(iVar3 + 0x74);
  if (iVar5 != 0 || iVar1 != 0) {
    SYSL_0090(iVar1,iVar5);
  }
  *(undefined2 *)(iVar3 + 0x74) = 0;
  *(undefined2 *)(iVar3 + 0x76) = 0;
  iVar5 = (int)((ulong)*(undefined4 *)(iVar3 + 0x88) >> 0x10);
  iVar1 = (int)*(undefined4 *)(iVar3 + 0x88);
  if (iVar5 != 0 || iVar1 != 0) {
    SYSL_0090(iVar1,iVar5);
  }
  *(undefined2 *)(iVar3 + 0x88) = 0;
  *(undefined2 *)(iVar3 + 0x8a) = 0;
  iVar5 = (int)((ulong)*(undefined4 *)(iVar3 + 0xc4) >> 0x10);
  iVar1 = (int)*(undefined4 *)(iVar3 + 0xc4);
  if (iVar5 != 0 || iVar1 != 0) {
    SYSL_0090(iVar1,iVar5);
  }
  *(undefined2 *)(iVar3 + 0xc4) = 0;
  *(undefined2 *)(iVar3 + 0xc6) = 0;
  puVar2 = (undefined4 *)(undefined4 *)*(undefined4 *)(iVar3 + 0xed);
  iVar1 = (int)((ulong)*(undefined4 *)(iVar3 + 0xed) >> 0x10);
  while( true ) {
    local_e = (undefined4 *)CONCAT22(iVar1,puVar2);
    if (iVar1 == 0 && puVar2 == (undefined4 *)0x0) break;
    local_e = (undefined4 *)*local_e;
    SYSL_0090(puVar2,iVar1);
    puVar2 = (undefined4 *)local_e;
    iVar1 = (int)((ulong)local_e >> 0x10);
  }
  *(undefined2 *)(iVar3 + 0xed) = 0;
  *(undefined2 *)(iVar3 + 0xef) = 0;
  iVar5 = (int)((ulong)*(undefined4 *)(iVar3 + 0xf1) >> 0x10);
  iVar1 = (int)*(undefined4 *)(iVar3 + 0xf1);
  if (iVar5 != 0 || iVar1 != 0) {
    SYSL_0090(iVar1,iVar5);
  }
  *(undefined2 *)(iVar3 + 0xf1) = 0;
  *(undefined2 *)(iVar3 + 0xf3) = 0;
  iVar5 = (int)((ulong)*(undefined4 *)(iVar3 + 0xf5) >> 0x10);
  iVar1 = (int)*(undefined4 *)(iVar3 + 0xf5);
  if (iVar5 != 0 || iVar1 != 0) {
    SYSL_0090(iVar1,iVar5);
  }
  *(undefined2 *)(iVar3 + 0xf5) = 0;
  *(undefined2 *)(iVar3 + 0xf7) = 0;
  iVar5 = (int)((ulong)*(undefined4 *)(iVar3 + 0xf9) >> 0x10);
  iVar1 = (int)*(undefined4 *)(iVar3 + 0xf9);
  if (iVar5 != 0 || iVar1 != 0) {
    SYSL_0090(iVar1,iVar5);
  }
  *(undefined2 *)(iVar3 + 0xf9) = 0;
  *(undefined2 *)(iVar3 + 0xfb) = 0;
  iVar5 = (int)((ulong)*(undefined4 *)(iVar3 + 0x126) >> 0x10);
  iVar1 = (int)*(undefined4 *)(iVar3 + 0x126);
  if (iVar5 != 0 || iVar1 != 0) {
    SYSL_0090(iVar1,iVar5);
    *(undefined2 *)(iVar3 + 0x126) = 0;
    *(undefined2 *)(iVar3 + 0x128) = 0;
  }
  return;
}


// ---- FUN_0013_056f @ 0013:056f

void FUN_0013_056f(undefined4 param_1)

{
  int *piVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  int iVar6;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  uVar5 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 2) >> 0x10);
  iVar2 = (int)*(undefined4 *)(iVar3 + 2);
  piVar1 = (int *)*(undefined4 *)(iVar3 + 0xe9);
  iVar6 = (int)((ulong)piVar1 >> 0x10);
  if ((iVar6 != 0 || (int *)piVar1 != (int *)0x0) && (((int *)piVar1)[1] != 0 || *piVar1 != 0)) {
    DEMENI_20_APR_84_02c3(iVar3,uVar4);
  }
  CMDL_00f3(0,0,0,0,(int)*(undefined4 *)(iVar2 + 0x6a),
            (int)((ulong)*(undefined4 *)(iVar2 + 0x6a) >> 0x10),(int)*(undefined4 *)(iVar2 + 0x66),
            (int)((ulong)*(undefined4 *)(iVar2 + 0x66) >> 0x10));
  iVar6 = (int)((ulong)*(undefined4 *)(iVar2 + 0x6e) >> 0x10);
  iVar3 = (int)*(undefined4 *)(iVar2 + 0x6e);
  if (iVar6 != 0 || iVar3 != 0) {
    DBXL_002d(iVar3,iVar6);
  }
  iVar6 = (int)((ulong)*(undefined4 *)(iVar2 + 0x72) >> 0x10);
  iVar3 = (int)*(undefined4 *)(iVar2 + 0x72);
  if (iVar6 != 0 || iVar3 != 0) {
    LBUUT0_05e8(iVar3,iVar6);
  }
  iVar6 = (int)((ulong)*(undefined4 *)(iVar2 + 0x7a) >> 0x10);
  iVar3 = (int)*(undefined4 *)(iVar2 + 0x7a);
  if (iVar6 != 0 || iVar3 != 0) {
    SYML_0012(iVar3,iVar6);
  }
  iVar6 = (int)((ulong)*(undefined4 *)(iVar2 + 0x76) >> 0x10);
  iVar3 = (int)*(undefined4 *)(iVar2 + 0x76);
  if (iVar6 != 0 || iVar3 != 0) {
    SYML_0012(iVar3,iVar6);
  }
  iVar3 = (int)((ulong)*(undefined4 *)(iVar2 + 0x96) >> 0x10);
  iVar2 = (int)*(undefined4 *)(iVar2 + 0x96);
  if (iVar3 != 0 || iVar2 != 0) {
    LBUUT0_05e8(iVar2,iVar3);
  }
  return;
}


// ---- DECLEN_03_APR_84_0658 @ 0013:0658

void __stdcall16far DECLEN_03_APR_84_0658(int *param_1)

{
  undefined4 uVar1;
  uint uVar2;
  undefined2 uVar3;
  uint uVar4;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  if (((int *)param_1)[1] != 0 || *param_1 != 0) {
    uVar1 = *(undefined4 *)((int)*(undefined4 *)param_1 + 2);
    uVar4 = (uint)((ulong)uVar1 >> 0x10);
    uVar2 = (uint)uVar1;
    if (((uVar4 | uVar2) != 0) && (*(int *)(uVar2 + 0x5c) != 0)) {
      DEIDSH_17_JAN_84_021e
                (CONCAT11((char)((uVar4 | uVar2) >> 8),0xff),(int)*(undefined4 *)param_1,
                 (int)((ulong)*(undefined4 *)param_1 >> 0x10));
      DELOAD_03_FEB_85_0333
                ((int)*(undefined4 *)param_1,(int)((ulong)*(undefined4 *)param_1 >> 0x10));
    }
    FUN_0013_0002((int)*(undefined4 *)param_1,(int)((ulong)*(undefined4 *)param_1 >> 0x10));
    FUN_0013_00ec((int)*(undefined4 *)param_1,(int)((ulong)*(undefined4 *)param_1 >> 0x10));
    FUN_0013_0298((int)*(undefined4 *)param_1,(int)((ulong)*(undefined4 *)param_1 >> 0x10));
    FUN_0013_0085((int)*(undefined4 *)param_1,(int)((ulong)*(undefined4 *)param_1 >> 0x10));
    FUN_0013_056f((int)*(undefined4 *)param_1,(int)((ulong)*(undefined4 *)param_1 >> 0x10));
    DECNFG_21_JUN_84_0688((int)*(undefined4 *)param_1,(int)((ulong)*(undefined4 *)param_1 >> 0x10));
    GIOL_006c((int)*(undefined4 *)(uVar2 + 0x82),(int)((ulong)*(undefined4 *)(uVar2 + 0x82) >> 0x10)
             );
    SYSL_0090((int)*(undefined4 *)param_1,(int)((ulong)*(undefined4 *)param_1 >> 0x10));
    *param_1 = 0;
    ((int *)param_1)[1] = 0;
  }
  return;
}


