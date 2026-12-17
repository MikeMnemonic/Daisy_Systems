// ---- FUN_015c_0002 @ 015c:0002

uint FUN_015c_0002(undefined4 param_1,undefined4 param_2,uint param_3)

{
  char cVar1;
  uint uVar2;
  int iVar3;
  undefined2 uVar4;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  uVar2 = param_3 >> (*(char *)(iVar3 + 3) - 1U & 0x1f) & 1;
  if (uVar2 != 1) {
    if (*(char *)(iVar3 + 3) != '\x03') {
LAB_015c_0064:
      return uVar2 & 0xff00;
    }
    if ((*(char *)(iVar3 + 4) != '\x02') &&
       (uVar2 = *(int *)(iVar3 + 0x14) * *(int *)(iVar3 + 0x12) * 2,
       *(int *)(iVar3 + uVar2 + 0x16) == -1)) {
      cVar1 = *(char *)((int)param_2 + 5);
      uVar2 = CONCAT11((char)(uVar2 >> 8),cVar1);
      if (((cVar1 != '\x03') && (cVar1 != '\x04')) ||
         (((param_3 & 0x4000) == 0 || (*(char *)(iVar3 + 4) != '\0')))) goto LAB_015c_0064;
    }
  }
  return CONCAT11((char)(uVar2 >> 8),0xff);
}


// ---- FUN_015c_006a @ 015c:006a

undefined2 FUN_015c_006a(int *param_1,int *param_2,undefined2 param_3,undefined4 param_4)

{
  char cVar1;
  int iVar2;
  int iVar3;
  int local_6;
  
  *param_1 = 0;
  iVar3 = (int)((ulong)param_4 >> 0x10);
  iVar2 = (int)param_4;
  local_6 = iVar2;
  DEFI07_31_OCT_83_0002(0xff,0xff,0,0,iVar2,iVar3);
  *param_2 = 0;
  while (iVar3 != 0 || local_6 != 0) {
    cVar1 = FUN_015c_0002(local_6,iVar3,iVar2,iVar3,param_3);
    if (cVar1 == -1) {
      *param_1 = *param_1 + *(int *)(local_6 + 1);
    }
    else if (*(char *)(local_6 + 3) == '\x03') {
      *param_2 = *param_2 + 1;
    }
    DEFI07_31_OCT_83_0002(0xff,0xff,local_6,iVar3,iVar2,iVar3);
  }
  return 2;
}


// ---- FUN_015c_00fb @ 015c:00fb

undefined2
FUN_015c_00fb(char param_1,undefined1 *param_2,undefined1 *param_3,int param_4,undefined4 param_5)

{
  int iVar1;
  undefined1 *puVar2;
  undefined1 *puVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  
  uVar4 = (undefined2)((ulong)param_3 >> 0x10);
  puVar2 = (undefined1 *)param_3;
  if (puVar2[3] == '\x03') {
    uVar5 = (undefined2)((ulong)param_2 >> 0x10);
    puVar3 = (undefined1 *)param_2;
    *param_2 = *param_3;
    *(undefined2 *)(puVar3 + 7) = 0;
    if (puVar2[3] != '\x01') {
      *(undefined2 *)(puVar3 + 7) = *(undefined2 *)(puVar2 + 7);
    }
    puVar3[3] = puVar2[3];
    puVar3[0x11] = puVar2[0x11];
    *(undefined2 *)(puVar3 + 10) = *(undefined2 *)(puVar2 + 10);
    *(undefined2 *)(puVar3 + 0xc) = *(undefined2 *)(puVar2 + 0xc);
    puVar3[4] = param_1;
    *(undefined2 *)(puVar3 + 5) = *(undefined2 *)(puVar2 + 5);
    if (param_1 == '\0') {
      *(undefined2 *)(puVar3 + 5) = 0x20;
    }
    if (puVar3[4] == '\x01') {
      *(undefined2 *)(puVar3 + 5) = 0;
    }
    iVar1 = DEOB08_12_JUL_83_0002(param_4);
    *(int *)(puVar3 + 1) = iVar1;
    *(int *)(puVar3 + 0xf) = iVar1 + -0xe;
    *(undefined2 *)(puVar3 + param_4 * 2 + 0x16) =
         *(undefined2 *)(puVar2 + *(int *)(puVar2 + 0x12) * *(int *)(puVar2 + 0x14) * 2 + 0x16);
    *(undefined2 *)(puVar3 + 0x12) = 1;
    *(undefined2 *)(puVar3 + 0x14) = 1;
    if (puVar3[0x11] == '\x01') {
      *(int *)(puVar3 + 0x12) = param_4;
    }
    else {
      *(int *)(puVar3 + 0x14) = param_4;
    }
    puVar3[9] = 0;
    puVar3[0xe] = 0;
    DEOB05_12_JUL_83_0002(param_4,puVar3 + 0x16,uVar5,(int)param_5,(int)((ulong)param_5 >> 0x10));
    uVar4 = 2;
  }
  else {
    uVar4 = 0xfe9c;
  }
  return uVar4;
}


// ---- FUN_015c_021a @ 015c:021a

int FUN_015c_021a(undefined4 *param_1,undefined1 *param_2,undefined4 param_3)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined1 *puVar6;
  undefined1 *puVar7;
  undefined1 *puVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 unaff_SS;
  undefined2 local_6;
  undefined2 local_4;
  
  local_6 = 0;
  local_4 = 0;
  uVar9 = (undefined2)((ulong)param_1 >> 0x10);
  *(undefined2 *)param_1 = 0;
  *(undefined2 *)((int)(undefined4 *)param_1 + 2) = 0;
  uVar10 = (undefined2)((ulong)param_2 >> 0x10);
  puVar6 = (undefined1 *)param_2;
  iVar5 = *(int *)(puVar6 + 6) - *(int *)(puVar6 + 1);
  iVar3 = DEFR07_31_OCT_83_0002(puVar6,uVar10);
  iVar4 = DEFR04_16_APR_84_06cf
                    (*(undefined2 *)(puVar6 + 3),(undefined4 *)param_1,uVar9,&local_6,unaff_SS,
                     iVar5 - iVar3,(int)param_3,(int)((ulong)param_3 >> 0x10));
  if (-1 < iVar4) {
    uVar11 = (undefined2)((ulong)*param_1 >> 0x10);
    puVar7 = (undefined1 *)(undefined1 *)*param_1;
    uVar9 = *(undefined2 *)(puVar7 + 6);
    puVar8 = puVar7;
    for (iVar3 = (iVar5 - iVar3) + *(int *)(puVar6 + 1); iVar3 != 0; iVar3 = iVar3 + -1) {
      puVar2 = puVar8;
      puVar8 = puVar8 + 1;
      puVar1 = puVar6;
      puVar6 = puVar6 + 1;
      *puVar2 = *puVar1;
    }
    *(undefined2 *)(puVar7 + 6) = uVar9;
  }
  return iVar4;
}


// ---- DEFR03_22_MAR_84_02b0 @ 015c:02b0

int __stdcall16far
DEFR03_22_MAR_84_02b0(uint param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  undefined1 local_1c [20];
  int local_8;
  undefined2 local_6;
  undefined2 uVar4;
  undefined2 uVar5;
  
  local_6 = 0;
  uVar2 = (undefined2)param_4;
  uVar3 = (undefined2)((ulong)param_4 >> 0x10);
  iVar1 = (int)param_3;
  uVar4 = (undefined2)((ulong)param_3 >> 0x10);
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  if (param_1 == 0xff) {
    iVar1 = FUN_015c_021a((int)param_2,uVar5,iVar1,uVar4,uVar2,uVar3);
  }
  else {
    if (((param_1 & 0x8000) != 0) &&
       (local_8 = DEFR09_13_JAN_84_0002
                            (&local_6,unaff_SS,local_1c,unaff_SS,*(undefined2 *)(iVar1 + 5),uVar2,
                             uVar3), local_8 < 0)) {
      return local_8;
    }
    iVar1 = DEFR03_22_MAR_84_033b
                      (1,local_6,local_1c,unaff_SS,param_1,(int)param_2,uVar5,iVar1,uVar4,uVar2,
                       uVar3);
    if (-1 < iVar1) {
      iVar1 = 2;
    }
  }
  return iVar1;
}


// ---- DEFR03_22_MAR_84_033b @ 015c:033b

/* WARNING: Type propagation algorithm not settling */

int __stdcall16far
DEFR03_22_MAR_84_033b
          (undefined2 param_1,undefined2 param_2,undefined4 param_3,uint param_4,int *param_5,
          undefined4 param_6,undefined4 param_7)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  char cVar3;
  int iVar4;
  undefined2 uVar5;
  int iVar6;
  undefined1 *puVar7;
  undefined1 *puVar8;
  undefined2 uVar9;
  int iVar10;
  undefined2 unaff_SS;
  int local_1c;
  int local_1a;
  int local_18;
  int local_16 [3];
  undefined1 *local_10;
  undefined2 uStack_e;
  undefined1 *local_c;
  int iStack_a;
  undefined4 local_8;
  
  local_16[1] = 0;
  local_16[2] = 0;
  local_8 = 0;
  uVar9 = (undefined2)((ulong)param_7 >> 0x10);
  uVar5 = (undefined2)param_7;
  iVar10 = (int)((ulong)param_6 >> 0x10);
  iVar6 = (int)param_6;
  iVar4 = FUN_015c_006a(local_16,unaff_SS,&local_1c,unaff_SS,param_4,iVar6,iVar10,uVar5,uVar9);
  if (-1 < iVar4) {
    if (local_1c != 0) {
      local_18 = DEOB08_12_JUL_83_0002(param_2);
      local_16[0] = local_16[0] + local_18 * local_1c;
    }
    local_1a = *(int *)(iVar6 + 3);
    if ((param_4 & 0x8000) != 0) {
      local_1a = DEFR06_12_JUL_83_0002(*(undefined2 *)(iVar6 + 5),uVar5,uVar9);
    }
    if (local_1a == 0) {
      iVar4 = -0x144;
    }
    else {
      iVar4 = DEFR04_16_APR_84_06cf
                        (local_1a,&local_8,unaff_SS,local_16 + 1,unaff_SS,local_16[0],uVar5,uVar9);
      if (-1 < iVar4) {
        uStack_e = (undefined2)((ulong)local_8 >> 0x10);
        iVar4 = (int)local_8;
        *(undefined1 *)(iVar4 + 5) = *(undefined1 *)(iVar6 + 5);
        *(undefined2 *)(iVar4 + 8) = *(undefined2 *)(iVar6 + 8);
        *(undefined2 *)(iVar4 + 10) = *(undefined2 *)(iVar6 + 10);
        *(undefined2 *)(iVar4 + 0xc) = *(undefined2 *)(iVar6 + 0xc);
        *(undefined2 *)(iVar4 + 0xe) = *(undefined2 *)(iVar6 + 0xe);
        *(undefined2 *)(iVar4 + 0x10) = 0;
        local_c = (undefined1 *)(iVar6 + *(int *)(iVar6 + 1));
        local_10 = (undefined1 *)(iVar4 + *(int *)(iVar4 + 1));
        iStack_a = iVar10;
        while (iStack_a != 0 || local_c != (undefined1 *)0x0) {
          cVar3 = FUN_015c_0002(local_c,iStack_a,iVar6,iVar10,param_4);
          if (cVar3 == -1) {
            puVar7 = local_c;
            puVar8 = local_10;
            for (iVar4 = *(int *)(local_c + 1); iVar4 != 0; iVar4 = iVar4 + -1) {
              puVar2 = puVar8;
              puVar8 = puVar8 + 1;
              puVar1 = puVar7;
              puVar7 = puVar7 + 1;
              *puVar2 = *puVar1;
            }
LAB_015c_04bb:
            local_10 = local_10 + *(int *)(local_10 + 1);
          }
          else if ((local_c[3] == '\x03') && (local_1c != 0)) {
            local_1c = local_1c + -1;
            iVar4 = FUN_015c_00fb(param_1,local_10,uStack_e,local_c,iStack_a,param_2,(int)param_3,
                                  (int)((ulong)param_3 >> 0x10));
            if (iVar4 < 0) {
              return iVar4;
            }
            goto LAB_015c_04bb;
          }
          iVar4 = iStack_a;
          DEFI07_31_OCT_83_0002(0xff,0xff,local_c,iStack_a,iVar6,iVar10);
          iStack_a = iVar4;
        }
        iVar6 = (int)((ulong)local_8 >> 0x10);
        iVar4 = (int)local_8;
        *param_5 = iVar4;
        ((int *)param_5)[1] = iVar6;
        if ((undefined1 *)(iVar4 + *(int *)(iVar4 + 6)) < local_10) {
          iVar4 = -0x1a1;
        }
        else {
          iVar4 = 2;
        }
      }
    }
  }
  return iVar4;
}


