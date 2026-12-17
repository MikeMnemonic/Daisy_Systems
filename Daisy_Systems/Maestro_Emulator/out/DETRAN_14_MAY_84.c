// ---- DETRAN_14_MAY_84_0002 @ 0093:0002

void __stdcall16far DETRAN_14_MAY_84_0002(undefined2 *param_1,undefined2 *param_2)

{
  undefined2 uVar1;
  
  uVar1 = DAT_0093_0000;
  *param_2 = 0;
  ((undefined2 *)param_2)[1] = uVar1;
  *param_1 = 0x10e;
  ((undefined2 *)param_1)[1] = uVar1;
  return;
}


// ---- DETRAN_14_MAY_84_002a @ 0093:002a

void __cdecl16far DETRAN_14_MAY_84_002a(void)

{
  undefined2 uVar1;
  int iVar2;
  
  uVar1 = DAT_0093_0000;
  iVar2 = DETB02_12_JUL_83_0002(200,5,5,0xc,0xc,0x10e,DAT_0093_0000);
  if (-1 < iVar2) {
    iVar2 = DETB02_12_JUL_83_0002(200,5,5,6,6,0x122,uVar1);
    if (-1 < iVar2) {
      DETRAN_14_MAY_84_008c(0x10,0x136,uVar1);
    }
  }
  return;
}


// ---- DETRAN_14_MAY_84_008c @ 0093:008c

int __stdcall16far DETRAN_14_MAY_84_008c(int param_1,undefined1 *param_2)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  uint uVar3;
  int iVar4;
  undefined1 *puVar5;
  undefined1 *puVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  int local_e;
  undefined2 *local_c;
  undefined1 local_8 [4];
  
  uVar7 = DAT_0093_0000;
  local_e = DETB12_12_JUL_83_0002(&local_c,unaff_SS,0x122,DAT_0093_0000);
  if (local_e == 5) {
    uVar3 = SYSL_0087(0,param_1,0,local_8,unaff_SS);
    if (uVar3 < 0x8000) {
      puVar5 = (undefined1 *)param_2;
      puVar6 = local_8._0_2_;
      for (iVar4 = param_1; iVar4 != 0; iVar4 = iVar4 + -1) {
        puVar2 = puVar6;
        puVar6 = puVar6 + 1;
        puVar1 = puVar5;
        puVar5 = puVar5 + 1;
        *puVar2 = *puVar1;
      }
      uVar7 = (undefined2)((ulong)local_c >> 0x10);
      *local_c = local_8._0_2_;
      ((undefined2 *)local_c)[1] = local_8._2_2_;
      ((undefined2 *)local_c)[2] = param_1;
      local_e = 2;
    }
    else {
      DETB10_12_JUL_83_0002(0x122,uVar7);
      local_e = -0x179;
    }
  }
  return local_e;
}


// ---- DETRAN_14_MAY_84_0117 @ 0093:0117

void __stdcall16far DETRAN_14_MAY_84_0117(undefined4 param_1)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 unaff_SS;
  undefined4 local_10;
  undefined4 *local_c;
  undefined4 *local_8;
  
  uVar1 = DAT_0093_0000;
  local_8 = (undefined4 *)*(undefined4 *)((int)param_1 + 0x1a);
  DETB08_12_JUL_83_0002(0x122,DAT_0093_0000);
  while( true ) {
    iVar2 = DETB07_12_JUL_83_0002(&local_c,unaff_SS,0x122,uVar1);
    if (iVar2 != 2) break;
    local_10 = 0;
    iVar2 = CMDL_006c(&local_10,unaff_SS,*(undefined2 *)((undefined4 *)local_c + 1),(int)*local_c,
                      (int)((ulong)*local_c >> 0x10));
    if (-1 < iVar2) {
      FILEL_00d8((int)local_10,(int)((ulong)local_10 >> 0x10),(int)*local_8,
                 (int)((ulong)*local_8 >> 0x10));
    }
    iVar2 = (int)((ulong)local_10 >> 0x10);
    if (iVar2 != 0 || (int)local_10 != 0) {
      SYSL_0090((int)local_10,iVar2);
    }
  }
  return;
}


