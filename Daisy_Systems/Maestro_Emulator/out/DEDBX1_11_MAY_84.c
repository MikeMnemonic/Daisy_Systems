// ---- DEDBX1_11_MAY_84_0002 @ 00fe:0002

uint __stdcall16far DEDBX1_11_MAY_84_0002(int *param_1,undefined4 param_2,undefined4 param_3)

{
  undefined1 *puVar1;
  char *pcVar2;
  undefined1 *puVar3;
  undefined2 uVar4;
  undefined1 *puVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  char *pcVar9;
  undefined1 *puVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined2 unaff_SS;
  byte bVar13;
  undefined1 uVar14;
  uint local_c;
  int local_6;
  
  uVar4 = DAT_00fe_0000;
  local_6 = *param_1;
  uVar11 = (undefined2)((ulong)param_3 >> 0x10);
  uVar12 = (undefined2)((ulong)param_2 >> 0x10);
  iVar8 = (int)param_2;
  local_c = DBXL_00b4((int *)param_1,(int)((ulong)param_1 >> 0x10),iVar8,uVar12,(int)param_3,uVar11)
  ;
  iVar6 = *param_1;
  local_6 = local_6 - iVar6;
  if (local_c < 0x8000) {
    *(undefined1 *)(iVar8 + iVar6) = 0x20;
    iVar6 = iVar6 + 1;
    uVar14 = iVar6 == 0;
    *param_1 = iVar6;
    local_c = DBXL_0036(&local_6,unaff_SS,iVar8 + iVar6,uVar12,(int)param_3,uVar11);
    pcVar9 = (char *)(iVar8 + *param_1);
    iVar6 = local_6;
    do {
      iVar7 = iVar6;
      iVar6 = iVar7;
      if (iVar7 == 0) goto LAB_00fe_0087;
      do {
        if (iVar6 == 0) break;
        iVar6 = iVar6 + -1;
        pcVar2 = pcVar9;
        pcVar9 = pcVar9 + 1;
        uVar14 = *pcVar2 == '.';
      } while (!(bool)uVar14);
    } while (!(bool)uVar14);
    iVar7 = iVar7 - iVar6;
LAB_00fe_0087:
    bVar13 = 0;
    if (iVar7 == 0) {
      iVar6 = DEDSTB_11_FEB_85_0192();
      if ((((uint)bVar13 << 7 | iVar6 << 8) & 0x100) == 0) {
        puVar5 = (undefined1 *)0x105;
      }
      else {
        puVar5 = (undefined1 *)0x100;
      }
      puVar10 = (undefined1 *)(iVar8 + local_6 + *param_1);
      for (iVar6 = 5; iVar6 != 0; iVar6 = iVar6 + -1) {
        puVar3 = puVar10;
        puVar10 = puVar10 + 1;
        puVar1 = puVar5;
        puVar5 = puVar5 + 1;
        *puVar3 = *puVar1;
      }
      local_6 = local_6 + 5;
    }
  }
  if ((int)local_c < 0) {
    *param_1 = 0;
  }
  else {
    *param_1 = *param_1 + local_6;
  }
  return local_c;
}


// ---- DEDBX1_11_MAY_84_00ed @ 00fe:00ed

void __stdcall16far DEDBX1_11_MAY_84_00ed(undefined4 param_1)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 unaff_SS;
  undefined2 local_6;
  
  uVar1 = DAT_00fe_0000;
  local_6 = 0x100;
  iVar2 = DEDBX1_11_MAY_84_0002
                    (&local_6,unaff_SS,0,DAT_00fe_0000,(int)param_1,(int)((ulong)param_1 >> 0x10));
  if (iVar2 < 2) {
    local_6 = 2;
    *(undefined1 *)0x0 = 0x3f;
    *(undefined1 *)0x1 = 0x21;
  }
  UTIO_01d4(local_6,0,uVar1,8);
  return;
}


// ---- DEDBX1_11_MAY_84_0140 @ 00fe:0140

void __stdcall16far DEDBX1_11_MAY_84_0140(undefined4 param_1)

{
  undefined2 uVar1;
  undefined2 unaff_SS;
  undefined2 local_6;
  
  uVar1 = DAT_00fe_0000;
  local_6 = 0x100;
  DBXL_00b4(&local_6,unaff_SS,0,DAT_00fe_0000,(int)param_1,(int)((ulong)param_1 >> 0x10));
  UTIO_01d4(local_6,0,uVar1,8);
  return;
}


