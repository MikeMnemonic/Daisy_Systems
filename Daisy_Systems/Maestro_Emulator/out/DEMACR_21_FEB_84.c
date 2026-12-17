// ---- FUN_0057_0002 @ 0057:0002

void FUN_0057_0002(undefined2 param_1,undefined1 *param_2,undefined4 param_3)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined1 *puVar6;
  undefined1 *puVar7;
  undefined2 uVar8;
  
  uVar8 = (undefined2)((ulong)param_3 >> 0x10);
  iVar5 = (int)param_3;
  iVar3 = UTARI2_0240(param_1,*(int *)(iVar5 + 6) - *(int *)(iVar5 + 8));
  if (iVar3 != 0) {
    puVar7 = (undefined1 *)(iVar5 + *(int *)(iVar5 + 10) + 0xe);
    puVar6 = (undefined1 *)param_2;
    for (iVar4 = iVar3; iVar4 != 0; iVar4 = iVar4 + -1) {
      puVar2 = puVar7;
      puVar7 = puVar7 + 1;
      puVar1 = puVar6;
      puVar6 = puVar6 + 1;
      *puVar2 = *puVar1;
    }
    *(int *)(iVar5 + 10) = *(int *)(iVar5 + 10) + iVar3;
    *(int *)(iVar5 + 8) = *(int *)(iVar5 + 8) + iVar3;
  }
  return;
}


// ---- DEMACR_21_FEB_84_0051 @ 0057:0051

void __stdcall16far DEMACR_21_FEB_84_0051(undefined2 *param_1)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  *param_1 = 0xffff;
  puVar1[1] = 0xffff;
  puVar1[2] = 0;
  puVar1[4] = 0;
  puVar1[5] = 0;
  puVar1[6] = 0;
  return;
}


// ---- DEMACR_21_FEB_84_007f @ 0057:007f

void __stdcall16far DEMACR_21_FEB_84_007f(undefined2 *param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  undefined2 *puVar6;
  undefined1 *puVar7;
  undefined1 *puVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  
  uVar3 = *(undefined4 *)((int)param_2 + 4);
  uVar9 = (undefined2)((ulong)uVar3 >> 0x10);
  iVar5 = (int)uVar3;
  iVar4 = UTARI2_0240(*(undefined2 *)(iVar5 + 8),*param_1);
  if (iVar4 != 0) {
    puVar7 = (undefined1 *)(iVar5 + *(int *)(iVar5 + 0xc) + 0xe);
    uVar10 = (undefined2)((ulong)param_1 >> 0x10);
    puVar6 = (undefined2 *)param_1;
    puVar8 = (undefined1 *)((int)puVar6 + puVar6[3] + 8);
    for (iVar5 = iVar4; iVar5 != 0; iVar5 = iVar5 + -1) {
      puVar2 = puVar8;
      puVar8 = puVar8 + 1;
      puVar1 = puVar7;
      puVar7 = puVar7 + 1;
      *puVar2 = *puVar1;
    }
    puVar6[1] = iVar4;
    puVar6[2] = iVar4 + puVar6[3] + -1;
  }
  return;
}


// ---- DEMACR_21_FEB_84_00eb @ 0057:00eb

void __stdcall16far DEMACR_21_FEB_84_00eb(int param_1,undefined4 param_2,undefined4 param_3)

{
  undefined4 uVar1;
  uint uVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  uint local_a;
  int local_8;
  undefined2 uStack_6;
  
  uVar3 = (undefined2)((ulong)param_3 >> 0x10);
  uVar1 = *(undefined4 *)((int)param_3 + 0xf1);
  uStack_6 = (undefined2)((ulong)uVar1 >> 0x10);
  local_8 = (int)uVar1;
  if (param_1 == 0) {
    local_a = 1;
  }
  else {
    uVar2 = UTNTX2_04ed(&local_a,unaff_SS,(int)param_2,(int)((ulong)param_2 >> 0x10),param_1);
    if (0x7fff < uVar2) {
      DEHK07_31_OCT_83_0002(0xfdce,(int)param_3,uVar3);
      return;
    }
  }
  if (*(char *)(local_8 + 1) != -1) {
    if ((byte)(-*(char *)(local_8 + 1) - 2) < local_a) {
      *(undefined1 *)(local_8 + 1) = 0xfe;
    }
    else {
      *(char *)(local_8 + 1) = *(char *)(local_8 + 1) + (char)local_a;
    }
  }
  return;
}


// ---- DEMACR_21_FEB_84_016b @ 0057:016b

void __stdcall16far DEMACR_21_FEB_84_016b(int param_1,undefined4 param_2,undefined4 param_3)

{
  undefined4 uVar1;
  uint uVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  uint local_a;
  int local_8;
  undefined2 uStack_6;
  
  uVar3 = (undefined2)((ulong)param_3 >> 0x10);
  uVar1 = *(undefined4 *)((int)param_3 + 0xf1);
  uStack_6 = (undefined2)((ulong)uVar1 >> 0x10);
  local_8 = (int)uVar1;
  if (param_1 == 0) {
    local_a = 1;
  }
  else {
    uVar2 = UTNTX2_04ed(&local_a,unaff_SS,(int)param_2,(int)((ulong)param_2 >> 0x10),param_1);
    if (0x7fff < uVar2) {
      DEHK07_31_OCT_83_0002(0xfdce,(int)param_3,uVar3);
      return;
    }
  }
  if ((*(char *)(local_8 + 1) != -1) || (0xfe < local_a)) {
    if (local_a < *(byte *)(local_8 + 1)) {
      *(char *)(local_8 + 1) = *(char *)(local_8 + 1) - (char)local_a;
    }
    else {
      *(undefined1 *)(local_8 + 1) = 0;
    }
  }
  return;
}


// ---- DEMACR_21_FEB_84_01f0 @ 0057:01f0

void __stdcall16far DEMACR_21_FEB_84_01f0(char *param_1)

{
  undefined4 uVar1;
  undefined4 uVar2;
  int iVar3;
  undefined2 uVar4;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  uVar1 = *(undefined4 *)((char *)param_1 + 8);
  uVar2 = *(undefined4 *)((char *)param_1 + 0xc);
  uVar4 = (undefined2)((ulong)uVar2 >> 0x10);
  iVar3 = (int)uVar2;
  if ((*param_1 == '\0') && (*(int *)(iVar3 + 8) != 0)) {
    FUN_0057_0002(*(int *)(iVar3 + 8),iVar3 + *(int *)(iVar3 + 0xc) + 0xe,uVar4,(int)uVar1,
                  (int)((ulong)uVar1 >> 0x10));
  }
  DEMACR_21_FEB_84_0051(iVar3,uVar4);
  return;
}


// ---- FUN_0057_0252 @ 0057:0252

undefined2 FUN_0057_0252(undefined1 *param_1,undefined4 param_2,undefined4 param_3)

{
  char cVar1;
  uint uVar2;
  char cVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  char local_b [2];
  char local_9;
  uint local_8;
  
  *param_1 = 0;
  local_8 = DECNFG_21_JUN_84_0239
                      (local_b,unaff_SS,0x42,0x29,unaff_DS,(int)param_3,
                       (int)((ulong)param_3 >> 0x10));
  if (local_8 < 0x8000) {
    local_9 = DEMACR_21_FEB_84_12e5(6);
    cVar3 = DEMACR_21_FEB_84_12e5(7);
    uVar6 = (undefined2)((ulong)param_2 >> 0x10);
    iVar5 = (int)param_2;
    uVar2 = *(uint *)(iVar5 + 8);
    if (uVar2 == 0) {
      return 0;
    }
    if (((2 < uVar2) &&
        (iVar4 = uVar2 + *(int *)(iVar5 + 0xc) + -1, *(char *)(iVar5 + iVar4 + 0xe) == ' ')) &&
       (*(char *)(iVar5 + iVar4 + 0xc) == local_b[0])) {
      cVar1 = *(char *)(iVar5 + iVar4 + 0xd);
      if (uVar2 < 4) {
        if (local_9 == cVar1) {
          return 0;
        }
        if (cVar3 == cVar1) {
          *param_1 = 0xff;
        }
      }
      else if (cVar3 == cVar1) {
        return 0;
      }
    }
  }
  return 0xff;
}


// ---- DEMACR_21_FEB_84_030c @ 0057:030c

void __stdcall16far DEMACR_21_FEB_84_030c(undefined4 param_1)

{
  undefined4 uVar1;
  char cVar2;
  int iVar3;
  undefined1 *puVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  char local_18;
  char local_17;
  uint local_16;
  int local_14;
  undefined2 local_12;
  int local_10;
  undefined2 uStack_e;
  undefined1 *local_c;
  undefined2 local_8;
  undefined2 local_6;
  
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  local_16 = DECNFG_21_JUN_84_0239(&local_17,unaff_SS,0x42,0x38,DAT_0057_0000,iVar3,uVar5);
  if (local_16 < 0x8000) {
    if (local_17 != '\0') {
      local_6 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 2) >> 0x10);
      local_8 = (undefined2)*(undefined4 *)(iVar3 + 2);
      local_c = (undefined1 *)*(undefined4 *)(iVar3 + 0xf1);
      uVar6 = (undefined2)((ulong)local_c >> 0x10);
      uVar1 = *(undefined4 *)((undefined1 *)local_c + 8);
      uStack_e = (undefined2)((ulong)uVar1 >> 0x10);
      local_10 = (int)uVar1;
      DEMACR_21_FEB_84_01f0((undefined1 *)local_c,uVar6);
      cVar2 = FUN_0057_0252(&local_18,unaff_SS,local_10,uStack_e,iVar3,uVar5);
      if (cVar2 == -1) {
        if (local_18 == '\0') {
          uVar6 = (undefined2)((ulong)local_c >> 0x10);
          puVar4 = (undefined1 *)local_c;
          uStack_e = (undefined2)((ulong)*(undefined4 *)(puVar4 + 4) >> 0x10);
          local_10 = (int)*(undefined4 *)(puVar4 + 4);
          local_12 = (undefined2)((ulong)*(undefined4 *)(puVar4 + 8) >> 0x10);
          local_14 = (int)*(undefined4 *)(puVar4 + 8);
          *(int *)(puVar4 + 4) = local_14;
          *(undefined2 *)(puVar4 + 6) = local_12;
          *(int *)(puVar4 + 8) = local_10;
          *(undefined2 *)(puVar4 + 10) = uStack_e;
          local_16 = DEMACR_21_FEB_84_0e7e
                               (*(undefined2 *)(local_14 + 8),
                                local_14 + *(int *)(local_14 + 0xc) + 0xe,local_12,iVar3,uVar5);
        }
        else {
          local_16 = DEMACR_21_FEB_84_0e7e
                               (*(undefined2 *)(local_10 + 8),
                                local_10 + *(int *)(local_10 + 0xc) + 0xe,uStack_e,iVar3,uVar5);
        }
        if (0x7fff < local_16) {
          DEHK07_31_OCT_83_0002(local_16,iVar3,uVar5);
        }
      }
      DEMACR_21_FEB_84_0051(local_10,uStack_e);
      DEMACR_21_FEB_84_0051
                ((int)*(undefined4 *)((undefined1 *)local_c + 0xc),
                 (int)((ulong)*(undefined4 *)((undefined1 *)local_c + 0xc) >> 0x10));
      uVar5 = (undefined2)((ulong)local_c >> 0x10);
      *local_c = 0;
      ((undefined1 *)local_c)[2] = 0;
      ((undefined1 *)local_c)[3] = 0xff;
    }
  }
  else {
    DEHK07_31_OCT_83_0002(local_16,iVar3,uVar5);
  }
  return;
}


// ---- DEMACR_21_FEB_84_045b @ 0057:045b

void __stdcall16far DEMACR_21_FEB_84_045b(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  char local_1f;
  uint local_1e;
  undefined4 local_1c;
  undefined4 local_18;
  undefined4 local_14;
  char *local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  uVar2 = DAT_0057_0000;
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  local_1e = DECNFG_21_JUN_84_0239(&local_1f,unaff_SS,0x42,0x47,DAT_0057_0000,iVar3,uVar4);
  if ((local_1e < 0x8000) && (local_1f != '\0')) {
    local_8 = *(undefined4 *)(iVar3 + 2);
    local_14 = *(undefined4 *)(iVar3 + 0xf5);
    local_10 = (char *)*(undefined4 *)(iVar3 + 0xf1);
    uVar5 = (undefined2)((ulong)local_10 >> 0x10);
    local_18 = *(undefined4 *)((char *)local_10 + 8);
    local_1c = *(undefined4 *)((char *)local_10 + 0xc);
    uVar5 = (undefined2)((ulong)local_1c >> 0x10);
    iVar1 = (int)local_1c;
    local_1e = FUN_0057_0e37(*(undefined2 *)(iVar1 + 8),iVar1 + *(int *)(iVar1 + 0xc) + 0xe,uVar5,
                             iVar3,uVar4);
    if (0x7fff < local_1e) {
      DEHK07_31_OCT_83_0002(local_1e,iVar3,uVar4);
    }
    DEMACR_21_FEB_84_0051((int)local_1c,(int)((ulong)local_1c >> 0x10));
    if ((*local_10 != -1) && (((char *)local_10)[1] == '\0')) {
      DEMACR_21_FEB_84_0051((int)local_18,(int)((ulong)local_18 >> 0x10));
      local_c = *(undefined4 *)((int)local_8 + 7);
      uVar4 = (undefined2)((ulong)local_c >> 0x10);
      FUN_0057_0002(*(undefined1 *)((int)local_c + 0xe),(int)local_c,uVar4,
                    (int)*(undefined4 *)((char *)local_10 + 8),
                    (int)((ulong)*(undefined4 *)((char *)local_10 + 8) >> 0x10));
      FUN_0057_0002(1,0x56,uVar2,(int)*(undefined4 *)((char *)local_10 + 8),
                    (int)((ulong)*(undefined4 *)((char *)local_10 + 8) >> 0x10));
      DEINPT_08_MAY_84_005f
                ((int)local_14 + 2,(int)((ulong)local_14 >> 0x10),(int)local_8 + 0x14,
                 (int)((ulong)local_8 >> 0x10));
      DEINPT_08_MAY_84_005f
                ((int)local_14 + 0x4a,(int)((ulong)local_14 >> 0x10),(int)local_8 + 0x14,
                 (int)((ulong)local_8 >> 0x10));
      ((char *)local_10)[3] = '\0';
    }
  }
  return;
}


// ---- FUN_0057_05a3 @ 0057:05a3

void FUN_0057_05a3(int *param_1,undefined1 *param_2,int param_3)

{
  undefined2 uVar1;
  undefined2 uVar2;
  
  *param_1 = 0;
  if (param_3 != 0) {
    uVar1 = (undefined2)((ulong)param_1 >> 0x10);
    uVar2 = (undefined2)((ulong)param_2 >> 0x10);
    if (param_3 < 1) {
      UTNTX1_0069((undefined1 *)param_2,uVar2,(int *)param_1,uVar1,param_3);
    }
    else {
      *param_2 = 0x2b;
      UTNTX1_0069((undefined1 *)param_2 + 1,uVar2,(int *)param_1,uVar1,param_3);
      *param_1 = *param_1 + 1;
    }
  }
  return;
}


// ---- DEMACR_21_FEB_84_05f3 @ 0057:05f3

void __stdcall16far DEMACR_21_FEB_84_05f3(char param_1,undefined4 param_2)

{
  undefined4 uVar1;
  char *pcVar2;
  char *pcVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  uVar1 = *(undefined4 *)((int)param_2 + 0x24);
  uVar6 = (undefined2)((ulong)uVar1 >> 0x10);
  iVar4 = (int)uVar1;
  if (*(int *)(iVar4 + 2) != 0) {
    pcVar2 = (char *)*(undefined4 *)((int)param_2 + 0xf1);
    uVar5 = (undefined2)((ulong)pcVar2 >> 0x10);
    pcVar3 = (char *)pcVar2;
    if (((*pcVar2 != -1) && (pcVar3[1] == '\0')) && ((pcVar3[3] == '\0' || (param_1 == -1)))) {
      FUN_0057_0002(*(undefined2 *)(iVar4 + 2),iVar4 + *(int *)(iVar4 + 6) + 8,uVar6,
                    (int)*(undefined4 *)(pcVar3 + 0xc),
                    (int)((ulong)*(undefined4 *)(pcVar3 + 0xc) >> 0x10));
    }
  }
  return;
}


// ---- DEMACR_21_FEB_84_0669 @ 0057:0669

void __stdcall16far DEMACR_21_FEB_84_0669(undefined2 param_1,undefined4 param_2)

{
  char *pcVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  bool bVar4;
  char local_17;
  int local_16;
  int local_14;
  undefined2 local_12;
  undefined4 local_10;
  char *local_c;
  undefined2 uStack_a;
  undefined4 local_8;
  
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  pcVar1 = (char *)*(undefined4 *)(iVar2 + 0xf1);
  uStack_a = (undefined2)((ulong)pcVar1 >> 0x10);
  local_c = (char *)pcVar1;
  bVar4 = *pcVar1 == -1;
  if (!bVar4) {
    if (local_c[1] != '\0') {
      return;
    }
    local_16 = DECNFG_21_JUN_84_0239(&local_17,unaff_SS,0x42,0x57,DAT_0057_0000,iVar2,uVar3);
    if (local_16 < 0) {
      return;
    }
    bVar4 = local_17 == '\0';
  }
  if (!bVar4) {
    local_12 = (undefined2)((ulong)*(undefined4 *)(local_c + 8) >> 0x10);
    local_14 = (int)*(undefined4 *)(local_c + 8);
    if (*(int *)(local_14 + 8) == 0) {
      local_8 = *(undefined4 *)(iVar2 + 2);
      local_10 = *(undefined4 *)(iVar2 + 0xf5);
      DEINPT_08_MAY_84_005f
                ((int)local_10 + 2,(int)((ulong)local_10 >> 0x10),(int)local_8 + 0x14,
                 (int)((ulong)local_8 >> 0x10));
      DEINPT_08_MAY_84_005f
                ((int)local_10 + 0x4a,(int)((ulong)local_10 >> 0x10),(int)local_8 + 0x14,
                 (int)((ulong)local_8 >> 0x10));
    }
    DEMACR_21_FEB_84_01f0(local_c,uStack_a);
    FUN_0057_0885(param_1,(int)*(undefined4 *)(iVar2 + 0x24),
                  (int)((ulong)*(undefined4 *)(iVar2 + 0x24) >> 0x10),iVar2,uVar3);
  }
  return;
}


// ---- DEMACR_21_FEB_84_0735 @ 0057:0735

void __stdcall16far DEMACR_21_FEB_84_0735(undefined2 param_1,char *param_2)

{
  char *pcVar1;
  undefined2 uVar2;
  byte extraout_AH;
  int iVar3;
  char *pcVar4;
  char *pcVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  bool bVar8;
  undefined1 local_15;
  undefined1 local_14;
  undefined1 local_13;
  undefined1 local_12;
  char local_11;
  uint local_10;
  int local_c;
  undefined2 local_a;
  char *local_8;
  undefined2 uStack_6;
  
  uVar2 = DAT_0057_0000;
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  pcVar4 = (char *)param_2;
  pcVar1 = *(char **)(pcVar4 + 0xf1);
  uStack_6 = (undefined2)((ulong)pcVar1 >> 0x10);
  pcVar5 = (char *)pcVar1;
  bVar8 = *pcVar1 == -1;
  uVar7 = uStack_6;
  local_8 = pcVar5;
  do {
    if (bVar8) {
      return;
    }
    if (pcVar5[1] != '\0') {
      return;
    }
    pcVar5 = pcVar4;
    local_10 = DECNFG_21_JUN_84_0239(&local_11,unaff_SS,0x42,0x66,uVar2,pcVar4,uVar6);
    if ((int)local_10 < 0) goto LAB_0057_07a0;
    bVar8 = true;
    uVar7 = uVar6;
  } while (local_11 == '\0');
  local_10 = DECNFG_21_JUN_84_0239(&local_12,unaff_SS,0x42,0x75,uVar2,pcVar4,uVar6);
  if (local_10 < 0x8000) {
    local_15 = local_12;
    local_13 = 0x20;
    local_14 = DEMACR_21_FEB_84_12e5(param_1);
    FUN_0057_0002(3,&local_15,unaff_SS,(int)*(undefined4 *)(local_8 + 0xc),
                  (int)((ulong)*(undefined4 *)(local_8 + 0xc) >> 0x10));
    local_a = (undefined2)((ulong)*(undefined4 *)(local_8 + 8) >> 0x10);
    local_c = (int)*(undefined4 *)(local_8 + 8);
    if (*(int *)(local_c + 8) == 0) {
      iVar3 = (uint)extraout_AH << 8;
    }
    else {
      iVar3 = CONCAT11(extraout_AH,0xff);
    }
    DEMACR_21_FEB_84_0808(iVar3,pcVar4,uVar6);
  }
  else {
LAB_0057_07a0:
    DEHK07_31_OCT_83_0002(local_10,pcVar4,uVar6);
  }
  return;
}


// ---- DEMACR_21_FEB_84_0808 @ 0057:0808

void __stdcall16far DEMACR_21_FEB_84_0808(undefined2 param_1,undefined4 param_2)

{
  char *pcVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  char local_f;
  int local_e;
  int local_c;
  undefined2 uStack_a;
  char *local_8;
  undefined2 uStack_6;
  
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  pcVar1 = (char *)*(undefined4 *)(iVar2 + 0xf1);
  uStack_6 = (undefined2)((ulong)pcVar1 >> 0x10);
  local_8 = (char *)pcVar1;
  if ((*pcVar1 != -1) && (local_8[1] == '\0')) {
    local_e = DECNFG_21_JUN_84_0239(&local_f,unaff_SS,0x42,0x84,DAT_0057_0000,iVar2,uVar3);
    if ((-1 < local_e) && (local_f != '\0')) {
      uStack_a = (undefined2)((ulong)*(undefined4 *)(local_8 + 0xc) >> 0x10);
      local_c = (int)*(undefined4 *)(local_8 + 0xc);
      FUN_0057_0885(param_1,local_c + 6,uStack_a,iVar2,uVar3);
      DEMACR_21_FEB_84_0051(local_c,uStack_a);
    }
  }
  return;
}


// ---- FUN_0057_0885 @ 0057:0885

void FUN_0057_0885(char param_1,undefined4 param_2,undefined4 param_3)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  byte bVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  undefined1 *puVar7;
  undefined1 *puVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined2 local_39;
  undefined1 local_37;
  undefined1 local_36;
  undefined1 local_35 [3];
  undefined1 local_32;
  undefined1 local_31 [11];
  uint local_26;
  undefined1 local_24 [2];
  int local_22;
  int local_20;
  int local_1e;
  int local_1c;
  int *local_1a;
  undefined2 local_18;
  undefined4 local_16;
  undefined4 local_12;
  int local_e;
  undefined2 uStack_c;
  int local_a;
  undefined2 uStack_8;
  int local_6;
  undefined2 uStack_4;
  
  uVar9 = (undefined2)((ulong)param_3 >> 0x10);
  iVar4 = (int)param_3;
  uStack_4 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 2) >> 0x10);
  local_6 = (int)*(undefined4 *)(iVar4 + 2);
  uStack_8 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0xf1) >> 0x10);
  local_a = (int)*(undefined4 *)(iVar4 + 0xf1);
  uStack_c = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0xf5) >> 0x10);
  local_e = (int)*(undefined4 *)(iVar4 + 0xf5);
  local_26 = DECNFG_21_JUN_84_0239((int)&local_39 + 1,unaff_SS,0x42,0x93,unaff_DS,iVar4,uVar9);
  if (local_26 < 0x8000) {
    local_36 = 0x28;
    local_12 = (int *)CONCAT22(uStack_4,(int *)(local_6 + 0x14));
    local_16 = (int *)CONCAT22(uStack_c,(int *)(local_e + 2));
    if ((param_1 == -1) &&
       (((*(char *)(local_a + 2) == -1 || (*local_12 != *local_16)) ||
        (*(int *)(local_6 + 0x16) != *(int *)(local_e + 4))))) {
      DEINPT_08_MAY_84_005f((int *)(local_e + 2),uStack_c,(int *)(local_6 + 0x14),uStack_4);
      local_1a = (int *)(local_e + 0x4a);
      local_18 = uStack_c;
      local_1c = *local_12 - *local_1a;
      local_1e = ((int *)local_12)[1] - *(int *)(local_e + 0x4c);
      DEPFNC_19_JUN_84_0002
                (local_24,unaff_SS,1,&local_37,unaff_SS,(uint)local_1a & 0xff00,
                 CONCAT11((char)((uint)local_1e >> 8),1));
      FUN_0057_0002(3,(int)&local_39 + 1,unaff_SS,(int)*(undefined4 *)(local_a + 8),
                    (int)((ulong)*(undefined4 *)(local_a + 8) >> 0x10));
      puVar8 = local_35;
      puVar7 = (undefined1 *)0x0;
      for (iVar4 = 3; iVar4 != 0; iVar4 = iVar4 + -1) {
        puVar2 = puVar8;
        puVar8 = puVar8 + 1;
        puVar1 = puVar7;
        puVar7 = puVar7 + 1;
        *puVar2 = *puVar1;
      }
      FUN_0057_05a3(&local_20,unaff_SS,&local_32,unaff_SS,local_1c);
      FUN_0057_0002(local_20 + 3,local_35,unaff_SS,(int)*(undefined4 *)(local_a + 8),
                    (int)((ulong)*(undefined4 *)(local_a + 8) >> 0x10));
      puVar8 = local_35;
      puVar7 = (undefined1 *)0x3;
      for (iVar4 = 4; iVar4 != 0; iVar4 = iVar4 + -1) {
        puVar2 = puVar8;
        puVar8 = puVar8 + 1;
        puVar1 = puVar7;
        puVar7 = puVar7 + 1;
        *puVar2 = *puVar1;
      }
      FUN_0057_05a3(&local_20,unaff_SS,local_31,unaff_SS,local_1e);
      FUN_0057_0002(local_20 + 4,local_35,unaff_SS,(int)*(undefined4 *)(local_a + 8),
                    (int)((ulong)*(undefined4 *)(local_a + 8) >> 0x10));
      FUN_0057_0002(1,0xa2,unaff_DS,(int)*(undefined4 *)(local_a + 8),
                    (int)((ulong)*(undefined4 *)(local_a + 8) >> 0x10));
    }
    *(undefined1 *)(local_a + 2) = 0;
    uVar9 = (undefined2)((ulong)param_2 >> 0x10);
    iVar5 = (int)param_2;
    iVar4 = *(int *)(iVar5 + 2);
    bVar3 = *(byte *)(iVar5 + *(int *)(iVar5 + 6) + iVar4 + 7);
    local_39 = CONCAT11(local_39._1_1_,bVar3);
    if ((iVar4 == 0) || (9 < bVar3)) {
      uVar10 = (undefined2)((ulong)*(undefined4 *)(local_a + 8) >> 0x10);
      uVar6 = (undefined2)*(undefined4 *)(local_a + 8);
      iVar5 = iVar5 + *(int *)(iVar5 + 6) + 8;
      local_22 = iVar4;
    }
    else {
      local_22 = iVar4 + -1;
      FUN_0057_0002(local_22,iVar5 + *(int *)(iVar5 + 6) + 8,uVar9,(int)*(undefined4 *)(local_a + 8)
                    ,(int)((ulong)*(undefined4 *)(local_a + 8) >> 0x10));
      local_37 = DEMACR_21_FEB_84_12e5(local_39);
      local_36 = 0x20;
      uVar10 = (undefined2)((ulong)*(undefined4 *)(local_a + 8) >> 0x10);
      uVar6 = (undefined2)*(undefined4 *)(local_a + 8);
      iVar5 = (int)&local_39 + 1;
      iVar4 = 3;
      uVar9 = unaff_SS;
    }
    FUN_0057_0002(iVar4,iVar5,uVar9,uVar6,uVar10);
  }
  return;
}


// ---- FUN_0057_0a9a @ 0057:0a9a

undefined2 FUN_0057_0a9a(uint *param_1,uint param_2,undefined4 param_3)

{
  byte bVar1;
  
  *param_1 = 0;
  while (((*param_1 < param_2 && (bVar1 = *(byte *)((int)param_3 + *param_1), 0x40 < bVar1)) &&
         (bVar1 < 0x5b))) {
    *param_1 = *param_1 + 1;
  }
  return 2;
}


// ---- FUN_0057_0ad1 @ 0057:0ad1

undefined2 FUN_0057_0ad1(undefined4 param_1,uint *param_2,uint param_3,byte *param_4)

{
  byte bVar1;
  uint uVar2;
  undefined2 uVar3;
  
  *param_2 = 0;
  bVar1 = *param_4;
  while ((((uVar3 = (undefined2)((ulong)param_4 >> 0x10), *param_2 < param_3 && (0x2f < bVar1)) &&
          (bVar1 < 0x3a)) || (((0x40 < bVar1 && (bVar1 < 0x47)) || (bVar1 == 0x48))))) {
    uVar2 = *param_2;
    *param_2 = uVar2 + 1;
    bVar1 = ((byte *)param_4)[uVar2 + 1];
  }
  uVar2 = UTNTX2_04ed((int)param_1,(int)((ulong)param_1 >> 0x10),(byte *)param_4,uVar3,*param_2);
  if (uVar2 < 0x8000) {
    uVar3 = 2;
  }
  else {
    uVar3 = 0xfef6;
  }
  return uVar3;
}


// ---- FUN_0057_0b49 @ 0057:0b49

undefined2 FUN_0057_0b49(undefined2 *param_1,undefined2 param_2,byte *param_3,undefined4 param_4)

{
  int iVar1;
  byte bVar2;
  undefined2 uVar3;
  undefined4 local_6;
  
  bVar2 = *param_3;
  if ((bVar2 < 0x41) || (0x5a < bVar2)) {
    uVar3 = 0xfde5;
  }
  else {
    uVar3 = (undefined2)((ulong)param_4 >> 0x10);
    iVar1 = (int)param_4 + (uint)(byte)(bVar2 + 0xbf) * 4;
    local_6 = (undefined2 *)CONCAT22(uVar3,(undefined2 *)(iVar1 + 2));
    if (((byte *)param_3)[1] == 0x58) {
      uVar3 = *local_6;
    }
    else {
      if (((byte *)param_3)[1] != 0x59) {
        return 0xfde4;
      }
      uVar3 = *(undefined2 *)(iVar1 + 4);
    }
    *param_1 = uVar3;
    uVar3 = 2;
  }
  return uVar3;
}


// ---- FUN_0057_0bb7 @ 0057:0bb7

int FUN_0057_0bb7(uint *param_1,uint param_2,uint param_3,undefined4 param_4,undefined4 param_5)

{
  char cVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  bool bVar4;
  char local_f;
  int local_e;
  uint local_c;
  uint local_a;
  int local_8;
  int local_6;
  uint local_4;
  
  local_a = *param_1;
  local_8 = 0;
  local_f = '\0';
  local_4 = 0;
  do {
    while( true ) {
      if (param_3 <= local_4) {
        if (local_f == '\x03') {
          bVar4 = local_8 != 0;
          if (local_8 == 0) {
            bVar4 = param_2 < local_a;
          }
          if (bVar4) {
            return -0x10a;
          }
          *param_1 = local_a;
        }
        return 2;
      }
      uVar3 = (undefined2)((ulong)param_4 >> 0x10);
      iVar2 = (int)param_4;
      cVar1 = *(char *)(iVar2 + local_4);
      if (cVar1 != '+') break;
      local_f = '\x01';
LAB_0057_0c08:
      local_4 = local_4 + 1;
    }
    if (cVar1 == '-') {
      local_f = '\x02';
      goto LAB_0057_0c08;
    }
    if (cVar1 == ' ') goto LAB_0057_0c08;
    if ((cVar1 == '.') && (local_f != '\x03')) {
      local_e = FUN_0057_0a9a(&local_6,unaff_SS,param_3 - local_4,iVar2 + local_4 + 1,uVar3);
      do {
        if (local_e < 0) goto LAB_0057_0c92;
        local_e = FUN_0057_0b49(&local_c,unaff_SS,local_6,iVar2 + local_4 + 1,uVar3,(int)param_5,
                                (int)((ulong)param_5 >> 0x10));
      } while (local_e < 0);
      local_4 = local_4 + local_6 + 1;
    }
    else {
      if (local_f == '\x03') {
        return -0x10a;
      }
      local_e = FUN_0057_0ad1(&local_c,unaff_SS,&local_6,unaff_SS,param_3 - local_4,iVar2 + local_4,
                              uVar3);
LAB_0057_0c92:
      if (local_e < 0) {
        return local_e;
      }
      local_4 = local_4 + local_6;
    }
    if (local_f == '\0') {
      local_a = local_c;
      local_8 = 0;
    }
    else if (local_f == '\x01') {
      bVar4 = CARRY2(local_a,local_c);
      local_a = local_a + local_c;
      local_8 = local_8 + (uint)bVar4;
    }
    else {
      bVar4 = local_a < local_c;
      local_a = local_a - local_c;
      local_8 = local_8 - (uint)bVar4;
    }
    local_f = '\x03';
  } while( true );
}


// ---- DEMACR_21_FEB_84_0d05 @ 0057:0d05

void __stdcall16far DEMACR_21_FEB_84_0d05(undefined4 param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined1 *puVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  undefined2 local_22;
  undefined2 local_20 [5];
  undefined1 local_16 [6];
  undefined2 local_10;
  undefined2 local_e;
  int local_8;
  undefined2 uStack_6;
  
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  iVar3 = (int)param_2;
  uStack_6 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 2) >> 0x10);
  local_8 = (int)*(undefined4 *)(iVar3 + 2);
  iVar2 = DESCR1_06_MAR_84_0002(&local_22,unaff_SS,iVar3,uVar6);
  iVar4 = (int)param_1;
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  if (-1 < iVar2) {
    iVar2 = FUN_0057_0bb7(&local_22,unaff_SS,*(undefined2 *)(local_8 + 0x5c),
                          *(undefined2 *)(iVar4 + 5),(int)*(undefined4 *)(iVar4 + 1),
                          (int)((ulong)*(undefined4 *)(iVar4 + 1) >> 0x10),
                          (int)*(undefined4 *)(iVar3 + 0xf5),
                          (int)((ulong)*(undefined4 *)(iVar3 + 0xf5) >> 0x10));
  }
  if (-1 < iVar2) {
    iVar2 = FUN_0057_0bb7(local_20,unaff_SS,*(undefined2 *)(local_8 + 0x5a),
                          *(undefined2 *)(iVar4 + 0xc),(int)*(undefined4 *)(iVar4 + 8),
                          (int)((ulong)*(undefined4 *)(iVar4 + 8) >> 0x10),
                          (int)*(undefined4 *)(iVar3 + 0xf5),
                          (int)((ulong)*(undefined4 *)(iVar3 + 0xf5) >> 0x10));
    if (-1 < iVar2) {
      puVar5 = local_16;
      for (iVar2 = 10; iVar2 != 0; iVar2 = iVar2 + -1) {
        puVar1 = puVar5;
        puVar5 = puVar5 + 1;
        *puVar1 = 0;
      }
      local_10 = local_22;
      local_e = local_20[0];
      DESCR1_06_MAR_84_0739(local_16,unaff_SS,iVar3,uVar6);
    }
  }
  return;
}


// ---- FUN_0057_0dc9 @ 0057:0dc9

void FUN_0057_0dc9(undefined2 param_1,undefined1 *param_2,undefined4 param_3)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  int iVar3;
  undefined1 *puVar4;
  int iVar5;
  int iVar6;
  undefined1 *puVar7;
  undefined2 uVar8;
  int iVar9;
  
  uVar8 = (undefined2)((ulong)param_3 >> 0x10);
  iVar6 = (int)param_3;
  iVar3 = UTARI2_0240(*(int *)(iVar6 + 0x12) - *(int *)(iVar6 + 0x14),param_1);
  if (*(int *)(iVar6 + 0x14) == 0) {
    *(undefined2 *)(iVar6 + 0x18) = 0;
    *(undefined2 *)(iVar6 + 0x16) = 0;
  }
  iVar9 = (int)((ulong)param_2 >> 0x10);
  puVar4 = (undefined1 *)param_2;
  if (iVar9 != 0 || puVar4 != (undefined1 *)0x0) {
    puVar7 = (undefined1 *)(iVar6 + *(int *)(iVar6 + 0x16) + 0x1a);
    for (iVar5 = iVar3; iVar5 != 0; iVar5 = iVar5 + -1) {
      puVar2 = puVar7;
      puVar7 = puVar7 + 1;
      puVar1 = puVar4;
      puVar4 = puVar4 + 1;
      *puVar2 = *puVar1;
    }
  }
  iVar3 = iVar3 + *(int *)(iVar6 + 0x14);
  *(int *)(iVar6 + 0x14) = iVar3;
  *(int *)(iVar6 + 0x16) = iVar3 + *(int *)(iVar6 + 0x18);
  return;
}


// ---- FUN_0057_0e37 @ 0057:0e37

undefined2 FUN_0057_0e37(int param_1,undefined4 param_2,undefined4 param_3)

{
  char *pcVar1;
  int iVar2;
  
  pcVar1 = (char *)*(undefined4 *)((int)param_3 + 0xf9);
  iVar2 = (int)((ulong)pcVar1 >> 0x10);
  if (iVar2 != 0 || (char *)pcVar1 != (char *)0x0) {
    if (*pcVar1 == -1) {
      *pcVar1 = '\0';
    }
    else if (param_1 != 0) {
      FUN_0057_0dc9(param_1,(int)param_2,(int)((ulong)param_2 >> 0x10),(char *)pcVar1,iVar2);
    }
  }
  return 2;
}


// ---- DEMACR_21_FEB_84_0e7e @ 0057:0e7e

uint __stdcall16far DEMACR_21_FEB_84_0e7e(int param_1,undefined4 param_2,undefined4 param_3)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined2 uVar3;
  int iVar4;
  uint uVar5;
  undefined1 *puVar6;
  undefined1 *puVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 unaff_SS;
  bool bVar10;
  undefined1 local_39;
  undefined1 local_38;
  undefined1 local_37 [3];
  undefined1 local_34;
  undefined1 local_33 [15];
  uint local_24;
  undefined1 local_22 [2];
  int local_20;
  int local_1e;
  int local_1c;
  undefined4 local_1a;
  undefined4 local_16;
  int local_12;
  undefined2 uStack_10;
  undefined4 local_c;
  char *local_8;
  
  uVar3 = DAT_0057_0000;
  uVar8 = (undefined2)((ulong)param_3 >> 0x10);
  uVar5 = (uint)param_3;
  local_8 = (char *)*(undefined4 *)(uVar5 + 0xf9);
  if ((int)((ulong)local_8 >> 0x10) == 0 && (char *)local_8 == (char *)0x0) {
    return 2;
  }
  if (*local_8 == -1) {
    *local_8 = '\0';
    return 2;
  }
  local_c = *(undefined4 *)(uVar5 + 0xf5);
  uVar9 = (undefined2)((ulong)local_c >> 0x10);
  iVar4 = (int)local_c;
  _local_12 = CONCAT22(uVar9,iVar4 + 2);
  local_16 = (int *)CONCAT22(uVar9,(int *)(iVar4 + 0x4a));
  local_1a = (int *)CONCAT22(uVar9,(int *)(iVar4 + 0x3e));
  local_24 = DECNFG_21_JUN_84_0239(&local_39,unaff_SS,0x42,0xa3,DAT_0057_0000,uVar5,uVar8);
  if (0x7fff < local_24) {
    return local_24;
  }
  DEPFNC_19_JUN_84_0002(local_22,unaff_SS,1,&local_38,unaff_SS,uVar5 & 0xff00,1);
  local_37[0] = 0x28;
  uVar8 = (undefined2)((ulong)local_8 >> 0x10);
  bVar10 = true;
  if (*(int *)((char *)local_8 + 0x14) == 0) {
LAB_0057_0f48:
    if (bVar10) goto LAB_0057_0ff2;
  }
  else {
    bVar10 = true;
    if (*local_1a == -1) goto LAB_0057_0f48;
    bVar10 = true;
    if (((int *)local_1a)[1] == -1) goto LAB_0057_0f48;
    if (*local_16 == *local_1a) {
      bVar10 = ((int *)local_16)[1] == ((int *)local_1a)[1];
      goto LAB_0057_0f48;
    }
  }
  FUN_0057_0dc9(3,&local_39,unaff_SS,(char *)local_8,uVar8);
  local_1c = *local_16 - *local_1a;
  local_1e = ((int *)local_16)[1] - ((int *)local_1a)[1];
  puVar7 = local_37;
  puVar6 = (undefined1 *)0x7;
  for (iVar4 = 3; iVar4 != 0; iVar4 = iVar4 + -1) {
    puVar2 = puVar7;
    puVar7 = puVar7 + 1;
    puVar1 = puVar6;
    puVar6 = puVar6 + 1;
    *puVar2 = *puVar1;
  }
  FUN_0057_05a3(&local_20,unaff_SS,&local_34,unaff_SS,local_1c);
  FUN_0057_0dc9(local_20 + 3,local_37,unaff_SS,(char *)local_8,(int)((ulong)local_8 >> 0x10));
  puVar7 = local_37;
  puVar6 = (undefined1 *)0xa;
  for (iVar4 = 4; iVar4 != 0; iVar4 = iVar4 + -1) {
    puVar2 = puVar7;
    puVar7 = puVar7 + 1;
    puVar1 = puVar6;
    puVar6 = puVar6 + 1;
    *puVar2 = *puVar1;
  }
  FUN_0057_05a3(&local_20,unaff_SS,local_33,unaff_SS,local_1e);
  FUN_0057_0dc9(local_20 + 4,local_37,unaff_SS,(char *)local_8,(int)((ulong)local_8 >> 0x10));
  FUN_0057_0dc9(1,0xb2,uVar3,(char *)local_8,(int)((ulong)local_8 >> 0x10));
LAB_0057_0ff2:
  DEINPT_08_MAY_84_005f
            ((int *)local_1a,(int)((ulong)local_1a >> 0x10),(int)_local_12,
             (int)((ulong)_local_12 >> 0x10));
  if (param_1 != 0) {
    FUN_0057_0dc9(param_1,(int)param_2,(int)((ulong)param_2 >> 0x10),(char *)local_8,
                  (int)((ulong)local_8 >> 0x10));
  }
  FUN_0057_0dc9(1,0xb3,uVar3,(char *)local_8,(int)((ulong)local_8 >> 0x10));
  return 2;
}


// ---- FUN_0057_1031 @ 0057:1031

int FUN_0057_1031(undefined4 param_1)

{
  char *pcVar1;
  undefined1 *puVar2;
  char *pcVar3;
  undefined1 *puVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  char *pcVar9;
  undefined1 *puVar10;
  char *pcVar11;
  undefined1 *puVar12;
  undefined2 uVar13;
  int iVar14;
  undefined2 uVar15;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  bool bVar16;
  undefined2 local_1b;
  undefined2 local_19;
  undefined2 local_17;
  undefined2 local_15;
  undefined1 local_13 [7];
  int local_c;
  undefined4 local_a;
  undefined4 local_6;
  
  uVar13 = (undefined2)((ulong)param_1 >> 0x10);
  iVar7 = (int)param_1;
  local_6 = *(undefined4 *)(iVar7 + 0xf9);
  iVar14 = (int)((ulong)local_6 >> 0x10);
  iVar5 = (int)local_6;
  if (iVar14 != 0 || iVar5 != 0) {
    local_a = *(undefined4 *)(iVar7 + 0x24);
    uVar15 = (undefined2)((ulong)local_a >> 0x10);
    iVar8 = (int)local_a;
    if (*(int *)(iVar5 + 1) == *(int *)(iVar8 + 2)) {
      pcVar9 = (char *)(iVar8 + *(int *)(iVar8 + 6) + 8);
      pcVar11 = (char *)(iVar5 + 3);
      bVar16 = true;
      iVar8 = *(int *)(iVar8 + 2);
      do {
        iVar6 = iVar8;
        iVar8 = iVar6;
        if (iVar6 == 0) goto LAB_0057_108b;
        do {
          if (iVar8 == 0) break;
          iVar8 = iVar8 + -1;
          pcVar3 = pcVar11;
          pcVar11 = pcVar11 + 1;
          pcVar1 = pcVar9;
          pcVar9 = pcVar9 + 1;
          bVar16 = *pcVar1 == *pcVar3;
        } while (bVar16);
      } while (bVar16);
      iVar6 = iVar6 - iVar8;
LAB_0057_108b:
      if (iVar6 == 0) {
        local_c = DEBGLD_15_FEB_83_0002(CONCAT11((char)((uint)*(int *)(iVar5 + 1) >> 8),2));
        if (local_c < 2) {
          return local_c;
        }
        local_1b = 7;
        local_19 = 7;
        local_15 = 0;
        local_17 = 6;
        puVar12 = local_13;
        puVar10 = (undefined1 *)0xe;
        for (iVar5 = 7; iVar5 != 0; iVar5 = iVar5 + -1) {
          puVar4 = puVar12;
          puVar12 = puVar12 + 1;
          puVar2 = puVar10;
          puVar10 = puVar10 + 1;
          *puVar4 = *puVar2;
        }
        *(int *)(iVar7 + 0x24) = (int)&local_1b;
        *(undefined2 *)(iVar7 + 0x26) = unaff_SS;
        DEINPT_08_MAY_84_0002(iVar7,uVar13);
        DEKSTR_09_APR_84_0002(iVar7,uVar13);
        *(undefined2 *)(iVar7 + 0x24) = (int)local_a;
        *(undefined2 *)(iVar7 + 0x26) = (int)((ulong)local_a >> 0x10);
        iVar5 = DEDEFM_03_NOV_83_029b(iVar7,uVar13);
        return iVar5;
      }
    }
  }
  return 2;
}


// ---- DEMACR_21_FEB_84_110a @ 0057:110a

undefined2 __stdcall16far DEMACR_21_FEB_84_110a(undefined4 param_1)

{
  undefined2 *puVar1;
  undefined4 *puVar2;
  undefined4 uVar3;
  uint uVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  undefined4 *puVar8;
  undefined2 *puVar9;
  undefined2 *puVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined2 uVar13;
  undefined2 unaff_SS;
  undefined2 *local_16;
  uint local_12;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  uVar11 = (undefined2)((ulong)param_1 >> 0x10);
  iVar7 = (int)param_1;
  uVar4 = FUN_0057_1031(iVar7,uVar11);
  if (uVar4 < 0x8000) {
    local_10 = (undefined4 *)*(undefined4 *)(iVar7 + 0xed);
    local_c = *(undefined4 *)(iVar7 + 0x24);
    uVar12 = (undefined2)((ulong)local_c >> 0x10);
    iVar6 = (int)local_c;
    local_8 = *(undefined4 *)(iVar7 + 2);
    uVar13 = (undefined2)((ulong)local_8 >> 0x10);
    iVar5 = (int)local_8;
    if (*(int *)(iVar5 + 0x98) == 0 && *(int *)(iVar5 + 0x96) == 0) {
      uVar4 = 0xfde2;
    }
    else {
      iVar6 = LBUFND_034e(&local_12,unaff_SS,*(undefined2 *)(iVar6 + 2),
                          iVar6 + *(int *)(iVar6 + 6) + 8,uVar12,(int)*(undefined4 *)(iVar5 + 0x96),
                          (int)((ulong)*(undefined4 *)(iVar5 + 0x96) >> 0x10));
      if (iVar6 == 2) {
        puVar2 = local_10;
        if (local_12 == 0) {
          return 2;
        }
        while( true ) {
          local_10 = puVar2;
          uVar12 = (undefined2)((ulong)local_10 >> 0x10);
          puVar8 = (undefined4 *)local_10;
          if ((*(int *)((int)puVar8 + 6) != 0) ||
             (puVar2 = (undefined4 *)*local_10,
             (int)((ulong)puVar2 >> 0x10) == 0 && (int)puVar2 == 0)) break;
          uVar4 = SYSL_0090(puVar8,uVar12);
          if (0x7fff < uVar4) {
            DEHK07_31_OCT_83_0002(0xfeca,iVar7,uVar11);
          }
        }
        *(undefined2 *)(iVar7 + 0xed) = puVar8;
        *(undefined2 *)(iVar7 + 0xef) = uVar12;
        if ((uint)(*(int *)(puVar8 + 1) - *(int *)((int)puVar8 + 6)) < local_12) {
          iVar6 = local_12 + 0xc;
          uVar4 = SYSL_0087(0,iVar6,0,&local_16,unaff_SS);
          if (0x7fff < uVar4) {
            return 0xfddd;
          }
          uVar12 = (undefined2)((ulong)local_16 >> 0x10);
          puVar9 = (undefined2 *)local_16;
          puVar10 = puVar9;
          for (; iVar6 != 0; iVar6 = iVar6 + -1) {
            puVar1 = puVar10;
            puVar10 = (undefined2 *)((int)puVar10 + 1);
            *(undefined1 *)puVar1 = 0;
          }
          puVar9[2] = local_12;
          uVar3 = *(undefined4 *)(iVar7 + 0xed);
          *local_16 = (int)uVar3;
          puVar9[1] = (int)((ulong)uVar3 >> 0x10);
          *(undefined2 *)(iVar7 + 0xed) = puVar9;
          *(undefined2 *)(iVar7 + 0xef) = uVar12;
        }
        else {
          local_16 = (undefined2 *)0x0;
        }
        local_10._2_2_ = (undefined2)((ulong)*(undefined4 *)(iVar7 + 0xed) >> 0x10);
        local_10._0_2_ = (int)*(undefined4 *)(iVar7 + 0xed);
        DEKBDR_07_JUN_84_0a10
                  (local_12,(undefined2 *)local_16,(int)((ulong)local_16 >> 0x10),iVar7,uVar11);
        uVar3 = *(undefined4 *)((int)local_8 + 0x96);
        uVar4 = LBUUT0_087a((int)local_10 + *(int *)((int)local_10 + 10) + 0xc,local_10._2_2_,
                            (int)uVar3,(int)((ulong)uVar3 >> 0x10));
        if (uVar4 < 0x8000) {
          return 2;
        }
        return 0xfe92;
      }
      uVar4 = 0xfdde;
    }
  }
  DEHK07_31_OCT_83_0002(uVar4,iVar7,uVar11);
  return 2;
}


// ---- DEMACR_21_FEB_84_12e5 @ 0057:12e5

undefined1 __stdcall16far DEMACR_21_FEB_84_12e5(char param_1)

{
  char *pcVar1;
  uint in_AX;
  int iVar2;
  int iVar3;
  char *pcVar4;
  undefined2 unaff_SS;
  bool bVar5;
  undefined1 local_9;
  int local_8;
  int local_6;
  
  bVar5 = &stack0x0000 == (undefined1 *)0xa;
  pcVar4 = (char *)0x1f;
  iVar2 = 10;
  do {
    iVar3 = iVar2;
    iVar2 = iVar3;
    if (iVar3 == 0) goto LAB_0057_1307;
    do {
      if (iVar2 == 0) break;
      iVar2 = iVar2 + -1;
      pcVar1 = pcVar4;
      pcVar4 = pcVar4 + 1;
      bVar5 = param_1 == *pcVar1;
    } while (!bVar5);
  } while (!bVar5);
  iVar3 = iVar3 - iVar2;
LAB_0057_1307:
  local_8 = iVar3 + -1;
  if ((local_8 == -1) ||
     (DEPFNC_19_JUN_84_0002
                (&local_6,unaff_SS,1,&local_9,unaff_SS,*(undefined2 *)(iVar3 + 0x14),in_AX & 0xff00)
     , local_6 == 0)) {
    local_9 = 0x3f;
  }
  return local_9;
}


// ---- DEMACR_21_FEB_84_1341 @ 0057:1341

void __stdcall16far DEMACR_21_FEB_84_1341(uint param_1,char param_2,undefined4 param_3)

{
  undefined4 uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  
  uVar1 = *(undefined4 *)((int)param_3 + 0xf1);
  uVar1 = *(undefined4 *)((int)uVar1 + 0xc);
  uVar3 = (undefined2)((ulong)uVar1 >> 0x10);
  iVar2 = (int)uVar1;
  if (*(uint *)(iVar2 + 8) < param_1) {
    *(undefined2 *)(iVar2 + 8) = 0;
  }
  else {
    *(int *)(iVar2 + 8) = *(int *)(iVar2 + 8) - param_1;
  }
  if (*(int *)(iVar2 + 8) == 0) {
    *(undefined2 *)(iVar2 + 10) = 0;
  }
  else {
    *(int *)(iVar2 + 10) = *(int *)(iVar2 + 8) + *(int *)(iVar2 + 0xc) + -1;
  }
  if (param_2 != -1) {
    FUN_0057_0002(1,&param_2,unaff_SS,iVar2,uVar3);
  }
  return;
}


