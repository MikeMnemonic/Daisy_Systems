// ---- FUN_00c7_0002 @ 00c7:0002

uint FUN_00c7_0002(uint *param_1,int param_2,int param_3,uint param_4,uint param_5,uint *param_6,
                  undefined4 param_7)

{
  uint uVar1;
  uint uVar2;
  int iVar3;
  uint *puVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_DS;
  
  uVar5 = (undefined2)((ulong)param_7 >> 0x10);
  iVar3 = (int)param_7;
  if (*(int *)(iVar3 + 0x18) != 1) {
    *(undefined2 *)0x8 =
         (int)(((ulong)((param_5 + param_3) - 1) / (ulong)*(uint *)(iVar3 + 0x18)) *
              (ulong)*(uint *)(iVar3 + 0x18));
    param_5 = (uint)(((ulong)param_5 / (ulong)*(uint *)(iVar3 + 0x18)) *
                    (ulong)*(uint *)(iVar3 + 0x18));
    param_3 = (*(int *)0x8 - param_5) + 1;
    *(undefined2 *)0x8 =
         (int)(((ulong)((param_4 + param_2) - 1) / (ulong)*(uint *)(iVar3 + 0x18)) *
              (ulong)*(uint *)(iVar3 + 0x18));
    param_4 = (uint)(((ulong)param_4 / (ulong)*(uint *)(iVar3 + 0x18)) *
                    (ulong)*(uint *)(iVar3 + 0x18));
    param_2 = (*(int *)0x8 - param_4) + 1;
  }
  uVar6 = (undefined2)((ulong)param_6 >> 0x10);
  puVar4 = (uint *)param_6;
  uVar2 = puVar4[2];
  uVar1 = CONCAT11((char)(uVar2 >> 8),0xff);
  if (param_5 < uVar2) {
    uVar1 = uVar1 + 1;
  }
  if (((param_5 >= uVar2 || param_5 + param_3 <= *param_6) || puVar4[3] <= param_4) ||
      param_4 + param_2 <= puVar4[1]) {
    return uVar1 & 0xff00;
  }
  if (param_5 < *param_6) {
    *(uint *)0x0 = *param_6;
    *(undefined1 *)0x60 = 0;
  }
  else {
    *(uint *)0x0 = param_5;
    *(undefined1 *)0x60 = 1;
  }
  if (param_3 == 0) {
    *(undefined2 *)0x4 = *(undefined2 *)0x0;
  }
  else if (puVar4[2] < param_5 + param_3) {
    *(int *)0x4 = puVar4[2] - 1;
  }
  else {
    *(int *)0x4 = param_5 + param_3 + -1;
    *(byte *)0x60 = *(byte *)0x60 | 2;
  }
  if (param_4 < puVar4[1]) {
    *(uint *)0x2 = puVar4[1];
  }
  else {
    *(uint *)0x2 = param_4;
    *(byte *)0x60 = *(byte *)0x60 | 8;
  }
  if (param_2 == 0) {
    *(undefined2 *)0x6 = *(undefined2 *)0x2;
  }
  else if (puVar4[3] < param_4 + param_2) {
    *(int *)0x6 = puVar4[3] - 1;
  }
  else {
    *(int *)0x6 = param_4 + param_2 + -1;
    *(byte *)0x60 = *(byte *)0x60 | 4;
  }
  *param_1 = (uint)(*(int *)0x0 - *(int *)(iVar3 + 0x22)) / *(uint *)(iVar3 + 0x18) +
             *(int *)(iVar3 + 0x2a);
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  puVar4 = (uint *)param_1;
  puVar4[2] = (uint)(*(int *)0x4 - *(int *)(iVar3 + 0x22)) / *(uint *)(iVar3 + 0x18) +
              *(int *)(iVar3 + 0x2a);
  puVar4[1] = (uint)(*(int *)0x2 - *(int *)(iVar3 + 0x24)) / *(uint *)(iVar3 + 0x18) +
              *(int *)(iVar3 + 0x2c);
  uVar2 = (uint)(*(int *)0x6 - *(int *)(iVar3 + 0x24)) / *(uint *)(iVar3 + 0x18) +
          *(int *)(iVar3 + 0x2c);
  puVar4[3] = uVar2;
  if (*(char *)0x60 != '\0') {
    if ((puVar4[1] == puVar4[3]) && ((*(byte *)0x60 & 8) != 0)) {
      *(byte *)0x60 = *(byte *)0x60 & 0xfb;
    }
    uVar2 = *param_1;
    if ((uVar2 == puVar4[2]) && ((*(byte *)0x60 & 2) != 0)) {
      uVar2 = CONCAT11((char)(uVar2 >> 8),*(undefined1 *)0x60) & 0xfffe;
      *(undefined1 *)0x60 = (char)uVar2;
    }
    return CONCAT11((char)(uVar2 >> 8),*(undefined1 *)0x60);
  }
  return uVar2 & 0xff00;
}


// ---- FUN_00c7_02be @ 00c7:02be

void FUN_00c7_02be(byte param_1,int *param_2)

{
  undefined2 uVar1;
  int *piVar2;
  undefined2 uVar3;
  undefined2 unaff_DS;
  
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  piVar2 = (int *)param_2;
  *(int *)0x10 = (piVar2[2] - *param_2) + 1;
  *(int *)0x12 = (piVar2[3] - piVar2[1]) + 1;
  if ((param_1 & 4) != 0) {
    *(int *)0x12 = *(int *)0x12 + -1;
  }
  if ((param_1 & 8) == 0) {
    *(int *)0xa = piVar2[1];
  }
  else {
    *(int *)0x12 = *(int *)0x12 + -1;
    *(int *)0xa = piVar2[1] + 1;
  }
  if ((param_1 & 8) != 0) {
    uVar1 = *(undefined2 *)0x10;
    *(undefined2 *)0xc = uVar1;
    *(undefined2 *)0xe = 1;
    SCRL_0009(0xc,unaff_DS,0,CONCAT11((char)((uint)uVar1 >> 8),4),piVar2[1],*param_2);
  }
  if ((param_1 & 2) != 0) {
    *(undefined2 *)0xc = 1;
    uVar1 = *(undefined2 *)0x12;
    *(undefined2 *)0xe = uVar1;
    SCRL_0009(0xc,unaff_DS,0,CONCAT11((char)((uint)uVar1 >> 8),4),*(undefined2 *)0xa,piVar2[2]);
  }
  if ((param_1 & 1) != 0) {
    *(undefined2 *)0xc = 1;
    uVar1 = *(undefined2 *)0x12;
    *(undefined2 *)0xe = uVar1;
    SCRL_0009(0xc,unaff_DS,0,CONCAT11((char)((uint)uVar1 >> 8),4),*(undefined2 *)0xa,*param_2);
  }
  if ((param_1 & 4) != 0) {
    uVar1 = *(undefined2 *)0x10;
    *(undefined2 *)0xc = uVar1;
    *(undefined2 *)0xe = 1;
    SCRL_0009(0xc,unaff_DS,0,CONCAT11((char)((uint)uVar1 >> 8),4),piVar2[3],*param_2);
  }
  return;
}


// ---- FUN_00c7_03f7 @ 00c7:03f7

undefined2 FUN_00c7_03f7(byte param_1,int *param_2,undefined2 param_3,undefined4 param_4)

{
  int iVar1;
  int *piVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_DS;
  
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  piVar2 = (int *)param_2;
  *(int *)0x16 = (piVar2[2] - *param_2) + 1;
  *(int *)0x18 = (piVar2[3] - piVar2[1]) + 1;
  if ((param_1 & 4) != 0) {
    *(int *)0x18 = *(int *)0x18 + -1;
  }
  if ((param_1 & 8) == 0) {
    *(int *)0x14 = piVar2[1];
  }
  else {
    *(int *)0x18 = *(int *)0x18 + -1;
    *(int *)0x14 = piVar2[1] + 1;
  }
  uVar3 = (undefined2)param_4;
  uVar5 = (undefined2)((ulong)param_4 >> 0x10);
  if ((param_1 & 8) != 0) {
    iVar1 = DSHOVR_18_DEC_84_0387(param_3,1,*(undefined2 *)0x16,piVar2[1],*param_2,uVar3,uVar5);
    *(int *)0x1a = iVar1;
    if (iVar1 < 0) {
      return *(undefined2 *)0x1a;
    }
  }
  if ((param_1 & 2) != 0) {
    iVar1 = DSHOVR_18_DEC_84_0387
                      (param_3,*(undefined2 *)0x18,1,*(undefined2 *)0x14,piVar2[2],uVar3,uVar5);
    *(int *)0x1a = iVar1;
    if (iVar1 < 0) {
      return *(undefined2 *)0x1a;
    }
  }
  if ((param_1 & 1) != 0) {
    iVar1 = DSHOVR_18_DEC_84_0387
                      (param_3,*(undefined2 *)0x18,1,*(undefined2 *)0x14,*param_2,uVar3,uVar5);
    *(int *)0x1a = iVar1;
    if (iVar1 < 0) {
      return *(undefined2 *)0x1a;
    }
  }
  if ((param_1 & 4) != 0) {
    iVar1 = DSHOVR_18_DEC_84_0387(param_3,1,*(undefined2 *)0x16,piVar2[3],*param_2,uVar3,uVar5);
    *(int *)0x1a = iVar1;
    if (iVar1 < 0) {
      return *(undefined2 *)0x1a;
    }
  }
  return 2;
}


// ---- DSHPRM_14_MAY_84_055f @ 00c7:055f

undefined2 __stdcall16far
DSHPRM_14_MAY_84_055f
          (undefined2 param_1,uint *param_2,undefined2 param_3,undefined2 param_4,undefined2 param_5
          ,undefined4 param_6,int param_7,undefined4 param_8)

{
  undefined2 uVar1;
  char cVar2;
  int iVar3;
  uint *puVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  
  uVar1 = DAT_00c7_0000;
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  puVar4 = (uint *)param_2;
  if (*param_2 < 2 || puVar4[1] < 2) {
    return 2;
  }
  uVar6 = (undefined2)((ulong)param_8 >> 0x10);
  cVar2 = FUN_00c7_0002(0x1c,DAT_00c7_0000,puVar4[1],*param_2,param_4,param_5,(int)param_6,
                        (int)((ulong)param_6 >> 0x10),(int)param_8,uVar6);
  *(char *)0x61 = cVar2;
  if (cVar2 == '\0') {
    return 2;
  }
  if (param_7 != -1) {
    iVar3 = FUN_00c7_03f7(*(undefined2 *)0x61,0x1c,uVar1,param_7,(int)param_8,uVar6);
    *(int *)0x24 = iVar3;
    if (iVar3 < 0) {
      return *(undefined2 *)0x24;
    }
  }
  DRAW_RECT_0000(param_1,*(undefined2 *)0x22,*(undefined2 *)0x20,*(undefined2 *)0x1e,
                 *(undefined2 *)0x1c,*(undefined2 *)0x61,param_3,puVar4[2]);
  return 2;
}


// ---- DSHPRM_14_MAY_84_0628 @ 00c7:0628

byte __stdcall16far
DSHPRM_14_MAY_84_0628
          (uint *param_1,undefined2 param_2,undefined2 param_3,undefined4 param_4,undefined4 param_5
          )

{
  undefined2 uVar1;
  char cVar2;
  byte bVar3;
  undefined2 uVar4;
  bool bVar5;
  
  uVar1 = DAT_00c7_0000;
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  bVar5 = ((uint *)param_1)[1] < 2;
  if (*param_1 < 2 || bVar5) {
    return (byte)(-(*param_1 < 2) | -bVar5) >> 1;
  }
  cVar2 = FUN_00c7_0002(0x26,DAT_00c7_0000,((uint *)param_1)[1],*param_1,param_2,param_3,
                        (int)param_4,(int)((ulong)param_4 >> 0x10),(int)param_5,
                        (int)((ulong)param_5 >> 0x10));
  *(char *)0x62 = cVar2;
  if (cVar2 != '\0') {
    bVar3 = FUN_00c7_02be(*(undefined2 *)0x62,0x26,uVar1);
    return bVar3;
  }
  return 0;
}


// ---- FUN_00c7_069a @ 00c7:069a

undefined2
FUN_00c7_069a(int *param_1,int *param_2,int *param_3,int *param_4,undefined4 param_5,uint *param_6,
             uint *param_7,uint *param_8)

{
  uint *puVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  
  uVar3 = (undefined2)((ulong)param_8 >> 0x10);
  puVar1 = (uint *)param_8;
  uVar4 = (undefined2)((ulong)param_5 >> 0x10);
  iVar2 = (int)param_5;
  if (((*param_7 < puVar1[2] && *param_8 <= (*(int *)(iVar2 + 1) + *param_7) - 1) &&
      *param_6 < puVar1[3]) && puVar1[1] <= (*(int *)(iVar2 + 3) + *param_6) - 1) {
    *param_1 = 0;
    *param_2 = 0;
    *param_3 = 0;
    *param_4 = 0;
    if (*param_7 < *param_8) {
      *param_4 = *param_8 - *param_7;
      *param_7 = *param_8;
    }
    if (puVar1[2] <= (*(int *)(iVar2 + 1) - *param_4) + -1 + *param_7) {
      *param_3 = ((*(int *)(iVar2 + 1) + *param_7) - *param_4) - puVar1[2];
    }
    if (*param_6 < puVar1[1]) {
      *param_1 = puVar1[1] - *param_6;
      *param_6 = puVar1[1];
    }
    if (puVar1[3] <= (*(int *)(iVar2 + 3) - *param_1) + -1 + *param_6) {
      *param_2 = ((*(int *)(iVar2 + 3) + *param_6) - *param_1) - puVar1[3];
    }
    return 2;
  }
  return 0xffff;
}


// ---- FUN_00c7_0805 @ 00c7:0805

void FUN_00c7_0805(int param_1,int param_2,int param_3,int param_4,undefined2 *param_5)

{
  undefined2 *puVar1;
  undefined2 *puVar2;
  undefined2 *puVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 *puVar6;
  undefined2 *puVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 unaff_DS;
  
  uVar8 = (undefined2)((ulong)param_5 >> 0x10);
  *(undefined2 *)0x36 = *(undefined2 *)((int)(undefined2 *)param_5 + 1);
  *(undefined2 *)0x38 = *(undefined2 *)((int)(undefined2 *)param_5 + 3);
  if (*(uint *)0x36 <= (uint)(param_4 + param_3)) {
    return;
  }
  *(int *)0x32 = (*(int *)0x36 - param_4) - param_3;
  if ((uint)(param_2 + param_1) < *(uint *)0x38) {
    *(int *)0x34 = (*(int *)0x38 - param_2) - param_1;
    iVar4 = SYSL_0087(0,*(int *)0x32 * 2 * *(int *)0x34 + 5,0,0x2e,unaff_DS);
    if (iVar4 < 0) {
      return;
    }
    *(undefined1 *)*(undefined4 *)0x2e = *(undefined1 *)param_5;
    *(undefined2 *)((int)*(undefined4 *)0x2e + 1) = *(undefined2 *)0x32;
    *(undefined2 *)((int)*(undefined4 *)0x2e + 3) = *(undefined2 *)0x34;
    UTARI2_0002(param_1 * *(int *)0x36 * 2 + 5,(undefined2 *)param_5,uVar8);
    uVar9 = (undefined2)((ulong)*(undefined4 *)0x2e >> 0x10);
    uVar5 = (undefined2)*(undefined4 *)0x2e;
    UTARI2_0002(5,uVar5,uVar9);
    *(undefined2 *)0x3a = uVar5;
    *(undefined2 *)0x3c = uVar9;
    *(undefined2 *)0x3e = 0;
    do {
      if (((*(int *)0x38 - param_1) - param_2) - 1U < *(uint *)0x3e) {
        return;
      }
      puVar6 = (undefined2 *)param_5;
      UTARI2_0002(param_4 << 1,(undefined2 *)param_5,uVar8);
      puVar3 = (undefined2 *)*(undefined4 *)0x3a;
      puVar7 = (undefined2 *)puVar3;
      for (iVar4 = *(int *)0x32; iVar4 != 0; iVar4 = iVar4 + -1) {
        puVar2 = puVar7;
        puVar7 = puVar7 + 1;
        puVar1 = puVar6;
        puVar6 = puVar6 + 1;
        *puVar2 = *puVar1;
      }
      uVar9 = (undefined2)((ulong)*(undefined4 *)0x3a >> 0x10);
      uVar5 = (undefined2)*(undefined4 *)0x3a;
      UTARI2_0002(*(int *)0x32 << 1,uVar5,uVar9);
      *(undefined2 *)0x3a = uVar5;
      *(undefined2 *)0x3c = uVar9;
      UTARI2_0002(*(int *)0x36 << 1,(undefined2 *)param_5,uVar8);
      iVar4 = *(int *)0x3e;
      *(int *)0x3e = iVar4 + 1;
    } while (iVar4 + 1 != 0);
    return;
  }
  return;
}


// ---- FUN_00c7_0982 @ 00c7:0982

undefined2 FUN_00c7_0982(undefined1 *param_1,undefined2 *param_2,char *param_3,undefined4 param_4)

{
  char *pcVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 unaff_DS;
  
  uVar2 = (undefined2)((ulong)param_2 >> 0x10);
  *param_2 = 0;
  ((undefined2 *)param_2)[1] = 0;
  uVar3 = (undefined2)((ulong)param_3 >> 0x10);
  pcVar1 = (char *)param_3;
  if (*(int *)(pcVar1 + 1) == 0 || *(int *)(pcVar1 + 3) == 0) {
    return 0xffff;
  }
  uVar4 = (undefined2)((ulong)param_4 >> 0x10);
  if (*(int *)((int)param_4 + 0x18) != 1) {
    if (*param_3 == '\x01' || *param_3 == '\x02') {
      return 0xffff;
    }
    if (*(int *)(pcVar1 + 1) != 1 || *(int *)(pcVar1 + 3) != 1) {
      *(undefined2 *)0x63 = *(undefined2 *)(pcVar1 + 1);
      *(undefined2 *)0x65 = *(undefined2 *)(pcVar1 + 3);
      if ((~*(byte *)((int)param_4 + 0x8d) & 1) == 0) {
        *param_1 = 3;
        *(undefined1 *)0x67 = 0;
      }
      else {
        *param_1 = 4;
        *(undefined1 *)0x67 = 0x10;
      }
      *param_2 = 99;
      ((undefined2 *)param_2)[1] = unaff_DS;
    }
  }
  return 2;
}


// ---- DSHPRM_14_MAY_84_0a6f @ 00c7:0a6f

undefined2 __stdcall16far
DSHPRM_14_MAY_84_0a6f
          (undefined4 param_1,undefined2 param_2,uint param_3,uint param_4,undefined4 param_5,
          int param_6,undefined4 param_7)

{
  undefined4 uVar1;
  int iVar2;
  undefined2 uVar3;
  int iVar4;
  uint uVar5;
  uint uVar6;
  undefined2 uVar7;
  int iVar8;
  undefined2 uVar9;
  bool bVar10;
  
  uVar3 = DAT_00c7_0000;
  uVar7 = (undefined2)((ulong)param_7 >> 0x10);
  iVar4 = (int)param_7;
  iVar8 = (int)((ulong)param_1 >> 0x10);
  uVar5 = (uint)param_1;
  iVar2 = FUN_00c7_0982(0x68,DAT_00c7_0000,0x40,DAT_00c7_0000,uVar5,iVar8,iVar4,uVar7);
  if (iVar2 < 0) {
    return 2;
  }
  uVar9 = (undefined2)((ulong)param_5 >> 0x10);
  if (*(int *)0x42 == 0 && *(int *)0x40 == 0) {
    if (*(int *)(iVar4 + 0x18) == 1) {
      *(uint *)0x44 = param_4;
      *(uint *)0x46 = param_3;
    }
    else {
      *(undefined2 *)0x44 =
           (int)(((ulong)param_4 / (ulong)*(uint *)(iVar4 + 0x18)) * (ulong)*(uint *)(iVar4 + 0x18))
      ;
      *(int *)0x46 = (param_3 / *(uint *)(iVar4 + 0x18)) * *(int *)(iVar4 + 0x18);
    }
    iVar2 = FUN_00c7_069a(0x4e,uVar3,0x4c,uVar3,0x4a,uVar3,0x48,uVar3,uVar5,iVar8,0x46,uVar3,0x44,
                          uVar3,(int)param_5,uVar9,iVar4,uVar7);
    if (-1 < iVar2) {
      if ((*(int *)0x48 == 0 && *(int *)0x4a == 0) && *(int *)0x4e == 0) {
        *(undefined2 *)0x50 = *(undefined2 *)(uVar5 + 3);
        *(int *)(uVar5 + 3) = *(int *)(uVar5 + 3) - *(int *)0x4c;
        *(uint *)0x40 = uVar5;
        *(int *)0x42 = iVar8;
      }
      else {
        uVar6 = uVar5;
        FUN_00c7_0805(*(undefined2 *)0x4e,*(undefined2 *)0x4c,*(undefined2 *)0x4a,
                      *(undefined2 *)0x48,uVar5,iVar8);
        *(uint *)0x40 = uVar6;
        *(int *)0x42 = iVar8;
        if (iVar8 == 0 && uVar6 == 0) {
          return 2;
        }
      }
      *(int *)0x44 = (uint)(*(int *)0x44 - *(int *)(iVar4 + 0x22)) / *(uint *)(iVar4 + 0x18) +
                     *(int *)(iVar4 + 0x2a);
      *(int *)0x46 = (uint)(*(int *)0x46 - *(int *)(iVar4 + 0x24)) / *(uint *)(iVar4 + 0x18) +
                     *(int *)(iVar4 + 0x2c);
      if (param_6 != -1) {
        iVar2 = DSHOVR_18_DEC_84_0387
                          (param_6,*(undefined2 *)((int)*(undefined4 *)0x40 + 3),
                           *(undefined2 *)((int)*(undefined4 *)0x40 + 1),*(undefined2 *)0x46,
                           *(undefined2 *)0x44,iVar4,uVar7);
        *(int *)0x52 = iVar2;
        if (iVar2 < 0) {
          return *(undefined2 *)0x52;
        }
      }
      SCRL_0000((int)*(undefined4 *)0x40,(int)((ulong)*(undefined4 *)0x40 >> 0x10),param_2,
                *(undefined2 *)0x46,*(undefined2 *)0x44);
      uVar1 = *(undefined4 *)0x40;
      bVar10 = false;
      if (iVar8 + (uVar5 >> 4) == (int)((ulong)uVar1 >> 0x10) + ((uint)uVar1 >> 4)) {
        bVar10 = ((byte)param_1 & 0xf) == ((byte)uVar1 & 0xf);
      }
      if (bVar10) {
        *(undefined2 *)(uVar5 + 3) = *(undefined2 *)0x50;
      }
      else {
        iVar2 = SYSL_0090((int)*(undefined4 *)0x40,(int)((ulong)*(undefined4 *)0x40 >> 0x10));
        if (iVar2 < 0) {
          return 0xfef6;
        }
      }
      return 2;
    }
    return 2;
  }
  uVar3 = DSHPRM_14_MAY_84_055f
                    (*(undefined2 *)0x68,(int)*(undefined4 *)0x40,
                     (int)((ulong)*(undefined4 *)0x40 >> 0x10),param_2,param_3,param_4,(int)param_5,
                     uVar9,param_6,iVar4,uVar7);
  return uVar3;
}


// ---- DSHPRM_14_MAY_84_0cde @ 00c7:0cde

void __stdcall16far
DSHPRM_14_MAY_84_0cde
          (undefined4 param_1,int param_2,int param_3,undefined4 param_4,undefined4 param_5)

{
  undefined2 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  
  uVar1 = DAT_00c7_0000;
  uVar5 = (undefined2)((ulong)param_5 >> 0x10);
  iVar3 = (int)param_5;
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  iVar2 = FUN_00c7_0982(0x69,DAT_00c7_0000,0x5c,DAT_00c7_0000,iVar4,uVar6,iVar3,uVar5);
  if (-1 < iVar2) {
    if (*(int *)0x5e == 0 && *(int *)0x5c == 0) {
      *(int *)0x54 = param_3;
      *(int *)0x56 = param_2;
      *(int *)0x58 = param_3 + *(int *)(iVar4 + 1);
      *(int *)0x5a = param_2 + *(int *)(iVar4 + 3);
      DSHUTL_08_MAR_84_0144(1,0x54,uVar1,iVar3 + 0x22,uVar5,iVar3,uVar5);
    }
    else {
      DSHPRM_14_MAY_84_0628
                ((int)*(undefined4 *)0x5c,(int)((ulong)*(undefined4 *)0x5c >> 0x10),param_2,param_3,
                 (int)param_4,(int)((ulong)param_4 >> 0x10),iVar3,uVar5);
    }
    return;
  }
  return;
}


