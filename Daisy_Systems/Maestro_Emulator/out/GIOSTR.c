// ---- GIOSTR_0002 @ 00ea:0002

int __stdcall16far GIOSTR_0002(int *param_1,char *param_2)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  int iVar6;
  undefined2 unaff_SS;
  undefined1 auStack_a [4];
  int local_6;
  
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  pcVar3 = (char *)param_2;
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  if ((*param_2 == '\x01') || ((pcVar3[3] & 1U) != 0)) {
    cVar1 = pcVar3[1];
    if ((cVar1 == '\x01') || ((cVar1 == '\x02' || (cVar1 == '\x03')))) {
      local_6 = GIOSTR_028b(auStack_a,unaff_SS,CONCAT11(auStack_a[0],cVar1),pcVar3,uVar4);
      iVar2 = auStack_a._0_2_;
      iVar6 = auStack_a._2_2_;
      if (local_6 == 2) {
        *param_1 = iVar2;
        ((int *)param_1)[1] = iVar6;
        if ((cVar1 == '\x01') &&
           (iVar2 = FILEL_015f(*(undefined2 *)(iVar2 + 0x12),(int)*(undefined4 *)(iVar2 + 0xe),
                               (int)((ulong)*(undefined4 *)(iVar2 + 0xe) >> 0x10),
                               *(undefined2 *)(iVar2 + 0x1e),*(undefined2 *)(iVar2 + 0x20),
                               *(undefined2 *)(iVar2 + 3),*(undefined2 *)(iVar2 + 5),
                               (int)*(undefined4 *)(iVar2 + 0x1a),
                               (int)((ulong)*(undefined4 *)(iVar2 + 0x1a) >> 0x10)), iVar2 != 2)) {
          GIOSTR_00d6(auStack_a._0_2_,auStack_a._2_2_);
          local_6 = -0x108;
        }
      }
      else {
        GIOSTR_05ea(iVar2,iVar6);
      }
    }
    else {
      local_6 = -0x11c;
    }
  }
  else {
    local_6 = GIOL_0063((int *)param_1,uVar5,pcVar3,uVar4);
  }
  return local_6;
}


// ---- GIOSTR_00d6 @ 00ea:00d6

int __stdcall16far GIOSTR_00d6(char *param_1)

{
  int iVar1;
  uint uVar2;
  char *pcVar3;
  undefined2 uVar4;
  bool bVar5;
  int local_6;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  pcVar3 = (char *)param_1;
  if (*param_1 != '\x01') {
    iVar1 = GIOL_006c(pcVar3,uVar4);
    return iVar1;
  }
  local_6 = 2;
  if (pcVar3[0x24] == '\x01') {
    iVar1 = FILEL_0168(pcVar3 + 0x25,uVar4,pcVar3 + 8,uVar4,pcVar3 + 0x1e,uVar4,0xffff,
                       (int)*(undefined4 *)(pcVar3 + 0x1a),
                       (int)((ulong)*(undefined4 *)(pcVar3 + 0x1a) >> 0x10));
    if ((iVar1 != 2) && (pcVar3[0x25] == '\0')) {
      local_6 = -0x108;
    }
    goto LAB_00ea_0265;
  }
  if (pcVar3[0x24] == '\x02') {
    FILEL_017a(pcVar3 + 8,uVar4,pcVar3 + 0x1e,uVar4,0xffff,(int)*(undefined4 *)(pcVar3 + 0x1a),
               (int)((ulong)*(undefined4 *)(pcVar3 + 0x1a) >> 0x10));
    bVar5 = true;
    if (*(int *)(pcVar3 + 0x16) != 0) {
      iVar1 = FILEL_0171(*(int *)(pcVar3 + 0x16),(int)*(undefined4 *)(pcVar3 + 10),
                         (int)((ulong)*(undefined4 *)(pcVar3 + 10) >> 0x10),
                         *(undefined2 *)(pcVar3 + 0x1e),*(undefined2 *)(pcVar3 + 0x20),
                         *(undefined2 *)(pcVar3 + 3),*(undefined2 *)(pcVar3 + 5),
                         (int)*(undefined4 *)(pcVar3 + 0x1a),
                         (int)((ulong)*(undefined4 *)(pcVar3 + 0x1a) >> 0x10));
      if (iVar1 != 2) goto LAB_00ea_0216;
      pcVar3[0x25] = '\0';
      iVar1 = FILEL_017a(pcVar3 + 8,uVar4,pcVar3 + 0x1e,uVar4,0xffff,
                         (int)*(undefined4 *)(pcVar3 + 0x1a),
                         (int)((ulong)*(undefined4 *)(pcVar3 + 0x1a) >> 0x10));
      bVar5 = iVar1 == 2;
    }
    if (!bVar5) {
LAB_00ea_0216:
      local_6 = -0x121;
    }
  }
  else {
    if (pcVar3[0x24] != '\x03') {
      return -0x11c;
    }
    if (*(int *)(pcVar3 + 0x16) != 0) {
      iVar1 = FILEL_0051(pcVar3 + 0x16,uVar4,(int)*(undefined4 *)(pcVar3 + 10),
                         (int)((ulong)*(undefined4 *)(pcVar3 + 10) >> 0x10),pcVar3 + 0x1e,uVar4,
                         *(undefined2 *)(pcVar3 + 3),*(undefined2 *)(pcVar3 + 5),
                         (int)*(undefined4 *)(pcVar3 + 0x1a),
                         (int)((ulong)*(undefined4 *)(pcVar3 + 0x1a) >> 0x10));
      if (iVar1 != 2) goto LAB_00ea_0216;
      pcVar3[0x25] = '\0';
    }
  }
  if (((*(uint *)(pcVar3 + 3) & 0x8000) == 0) &&
     (uVar2 = FILEL_005a(*(undefined2 *)(pcVar3 + 0x1e),*(undefined2 *)(pcVar3 + 0x20),
                         *(uint *)(pcVar3 + 3),*(undefined2 *)(pcVar3 + 5),
                         (int)*(undefined4 *)(pcVar3 + 0x1a),
                         (int)((ulong)*(undefined4 *)(pcVar3 + 0x1a) >> 0x10)), 0x7fff < uVar2)) {
    local_6 = -0x101;
  }
LAB_00ea_0265:
  iVar1 = GIOSTR_05ea(pcVar3,uVar4);
  if ((iVar1 != 2) && (local_6 == 2)) {
    local_6 = iVar1;
  }
  return local_6;
}


// ---- GIOSTR_028b @ 00ea:028b

int __stdcall16far GIOSTR_028b(undefined2 *param_1,char param_2,char *param_3)

{
  uint *puVar1;
  undefined1 *puVar2;
  undefined4 uVar3;
  int iVar4;
  uint uVar5;
  undefined1 *puVar6;
  char *pcVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 unaff_SS;
  bool bVar11;
  char local_17;
  uint local_16;
  int local_12;
  undefined2 local_10;
  uint local_e;
  undefined1 *local_a;
  int local_6;
  
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  *param_1 = 0;
  ((undefined2 *)param_1)[1] = 0;
  iVar4 = SYSL_0087(0,0x26,0,&local_a,unaff_SS);
  if (iVar4 == 2) {
    uVar9 = (undefined2)((ulong)local_a >> 0x10);
    puVar6 = (undefined1 *)local_a;
    for (iVar4 = 0x26; iVar4 != 0; iVar4 = iVar4 + -1) {
      puVar2 = puVar6;
      puVar6 = puVar6 + 1;
      *puVar2 = 0;
    }
    *local_a = 1;
    iVar4 = FILEL_0000((undefined1 *)local_a + 0x1a,uVar9);
    if (iVar4 != 2) {
      return -0x115;
    }
    uVar9 = (undefined2)((ulong)local_a >> 0x10);
    puVar6 = (undefined1 *)local_a;
    puVar6[0x24] = param_2;
    pcVar7 = (char *)param_3;
    uVar10 = (undefined2)((ulong)param_3 >> 0x10);
    if (param_2 == '\x01') {
      iVar4 = FILEL_00bd(puVar6 + 3,uVar9,0,pcVar7 + 4,uVar10,(int)*(undefined4 *)(puVar6 + 0x1a),
                         (int)((ulong)*(undefined4 *)(puVar6 + 0x1a) >> 0x10));
      bVar11 = iVar4 == 2;
      if (!bVar11) {
        return -0x10e;
      }
    }
    else {
      iVar4 = FILEL_00bd(puVar6 + 3,uVar9,1,pcVar7 + 4,uVar10,(int)*(undefined4 *)(puVar6 + 0x1a),
                         (int)((ulong)*(undefined4 *)(puVar6 + 0x1a) >> 0x10));
      bVar11 = iVar4 == 2;
      local_6 = iVar4;
    }
    if (!bVar11) {
      if ((iVar4 != -0x12a) && (iVar4 != -299)) {
        return -0x104;
      }
      iVar4 = FILEL_00ab(0xeee,0xff0f,0xffff,pcVar7 + 4,uVar10,
                         (int)*(undefined4 *)((undefined1 *)local_a + 0x1a),
                         (int)((ulong)*(undefined4 *)((undefined1 *)local_a + 0x1a) >> 0x10));
      if (iVar4 != 2) {
        return -0x102;
      }
      uVar9 = (undefined2)((ulong)local_a >> 0x10);
      uVar3 = *(undefined4 *)((undefined1 *)local_a + 0x1a);
      iVar4 = FILEL_00bd((undefined1 *)local_a + 3,uVar9,1,pcVar7 + 4,uVar10,(int)uVar3,
                         (int)((ulong)uVar3 >> 0x10));
      if (iVar4 != 2) {
        return -0x103;
      }
    }
    if (*param_3 == '\x01') {
      local_6 = FUN_00ea_06d1(&local_12,unaff_SS,&local_10,unaff_SS,(undefined1 *)local_a,
                              (int)((ulong)local_a >> 0x10));
      if (local_6 != 2) {
        return local_6;
      }
    }
    else {
      local_10 = 0;
      local_e = 0;
      local_12 = 0xf;
    }
    local_16 = local_12 + 1;
    if (local_16 < 0x10) {
      local_16 = 0x10;
    }
    if (param_2 == '\x01') {
      uVar5 = local_e;
      uVar9 = LQ_DWORD_DIVIDE_0000();
      uVar5 = (int)(CONCAT12((uVar5 & 1) != 0,uVar9) >> 1) + 1;
      if (uVar5 < local_16) {
        local_16 = uVar5;
      }
      local_16 = local_16 * 0x200;
      uVar9 = (undefined2)((ulong)local_a >> 0x10);
      puVar6 = (undefined1 *)local_a;
      *(uint *)(puVar6 + 0x22) = local_16;
      *(uint *)(puVar6 + 0x12) = local_16;
      if (local_e != 0) {
        if ((local_16 & 0x8000) == 0) {
          *(int *)(puVar6 + 0x12) = *(int *)(puVar6 + 0x12) << 1;
        }
        if ((1 < local_e) && ((*(uint *)(puVar6 + 0x12) & 0x8000) == 0)) {
          *(int *)(puVar6 + 0x12) = *(int *)(puVar6 + 0x12) << 1;
        }
        if ((3 < local_e) && ((*(uint *)(puVar6 + 0x12) & 0x8000) == 0)) {
          *(int *)(puVar6 + 0x12) = *(int *)(puVar6 + 0x12) << 1;
        }
      }
    }
    else {
      uVar9 = (undefined2)((ulong)local_a >> 0x10);
      *(uint *)((undefined1 *)local_a + 0x22) = local_16 * 0x200;
      *(uint *)((undefined1 *)local_a + 0x12) = local_16 * 0x200;
    }
    *(undefined2 *)((undefined1 *)local_a + 8) = 0;
    local_17 = '\0';
    do {
      do {
        while( true ) {
          if (local_17 != '\0') {
            uVar9 = (undefined2)((ulong)local_a >> 0x10);
            puVar6 = (undefined1 *)local_a;
            if (*(uint *)(puVar6 + 0x12) < *(uint *)(puVar6 + 0x22)) {
              *(uint *)(puVar6 + 0x22) = *(uint *)(puVar6 + 0x12);
            }
            if (param_2 == '\x01') {
              *(undefined2 *)(puVar6 + 0x1e) = 0;
              *(undefined2 *)(puVar6 + 0x20) = 0;
              puVar6[0x25] = 0;
              *(undefined2 *)(puVar6 + 0x14) = 0;
              *(undefined2 *)(puVar6 + 0x16) = 1;
            }
            else {
              if (param_2 == '\x02') {
                *(undefined2 *)(puVar6 + 0x1e) = 0;
                *(undefined2 *)(puVar6 + 0x20) = 0;
              }
              else {
                *(undefined2 *)(puVar6 + 0x1e) = local_10;
                *(uint *)(puVar6 + 0x20) = local_e;
              }
              puVar6[0x25] = 0xff;
              *(int *)(puVar6 + 0x14) = *(int *)(puVar6 + 0x12) + -1;
              *(undefined2 *)(puVar6 + 0x16) = 0;
            }
            *(undefined2 *)(puVar6 + 0x18) = 0;
            *(undefined2 *)(puVar6 + 8) = 0;
            *param_1 = puVar6;
            ((undefined2 *)param_1)[1] = uVar9;
            return 2;
          }
          while( true ) {
            puVar6 = (undefined1 *)local_a;
            uVar9 = (undefined2)((ulong)local_a >> 0x10);
            if (local_17 != '\0') break;
            iVar4 = SYSL_0087(0,*(undefined2 *)(puVar6 + 0x12),0,puVar6 + 10,uVar9);
            if (iVar4 == 2) {
              local_17 = -1;
            }
            else {
              puVar1 = (uint *)((undefined1 *)local_a + 0x12);
              *puVar1 = *puVar1 >> 1;
              if (*puVar1 == 0) {
                return -0x114;
              }
            }
          }
          if (param_2 != '\x03') break;
          uVar3 = *(undefined4 *)(puVar6 + 10);
          *(int *)(puVar6 + 0xe) = (int)uVar3;
          *(int *)(puVar6 + 0x10) = (int)((ulong)uVar3 >> 0x10);
        }
        iVar4 = SYSL_0087(0,*(undefined2 *)(puVar6 + 0x12),0,puVar6 + 0xe,uVar9);
      } while (iVar4 == 2);
      iVar4 = SYSL_0090((int)*(undefined4 *)((undefined1 *)local_a + 10),
                        (int)((ulong)*(undefined4 *)((undefined1 *)local_a + 10) >> 0x10));
      if (iVar4 != 2) {
        return -0x113;
      }
      uVar9 = (undefined2)((ulong)local_a >> 0x10);
      puVar6 = (undefined1 *)local_a;
      *(undefined2 *)(puVar6 + 10) = 0;
      *(undefined2 *)(puVar6 + 0xc) = 0;
      local_17 = '\0';
      puVar1 = (uint *)(puVar6 + 0x12);
      *puVar1 = *puVar1 >> 1;
    } while (*puVar1 != 0);
  }
  return -0x114;
}


// ---- GIOSTR_05ea @ 00ea:05ea

undefined2 __stdcall16far GIOSTR_05ea(undefined4 param_1)

{
  undefined2 uVar1;
  int iVar2;
  int iVar3;
  bool bVar4;
  undefined2 local_6;
  
  uVar1 = 2;
  local_6 = 2;
  if (param_1._2_2_ != 0 || (int)param_1 != 0) {
    iVar3 = (int)((ulong)*(undefined4 *)((int)param_1 + 0xe) >> 0x10);
    iVar2 = (int)*(undefined4 *)((int)param_1 + 0xe);
    if (iVar3 != 0 || iVar2 != 0) {
      bVar4 = false;
      if (*(int *)((int)param_1 + 0xc) == iVar3) {
        bVar4 = *(int *)((int)param_1 + 10) == iVar2;
      }
      if (bVar4) {
        *(undefined2 *)((int)param_1 + 10) = 0;
        *(undefined2 *)((int)param_1 + 0xc) = 0;
      }
      iVar2 = SYSL_0090((int)*(undefined4 *)((int)param_1 + 0xe),
                        (int)((ulong)*(undefined4 *)((int)param_1 + 0xe) >> 0x10));
      if (iVar2 != 2) {
        local_6 = 0xfeed;
      }
    }
    iVar3 = (int)((ulong)*(undefined4 *)((int)param_1 + 10) >> 0x10);
    iVar2 = (int)*(undefined4 *)((int)param_1 + 10);
    if ((iVar3 != 0 || iVar2 != 0) && (iVar2 = SYSL_0090(iVar2,iVar3), iVar2 != 2)) {
      local_6 = 0xfeed;
    }
    if ((*(int *)((int)param_1 + 5) != 0 || *(int *)((int)param_1 + 3) != 0) &&
       (iVar2 = FILEL_002d(*(undefined2 *)((int)param_1 + 3),*(undefined2 *)((int)param_1 + 5),
                           (int)*(undefined4 *)((int)param_1 + 0x1a),
                           (int)((ulong)*(undefined4 *)((int)param_1 + 0x1a) >> 0x10)), iVar2 != 2))
    {
      local_6 = 0xfee0;
    }
    iVar3 = (int)((ulong)*(undefined4 *)((int)param_1 + 0x1a) >> 0x10);
    iVar2 = (int)*(undefined4 *)((int)param_1 + 0x1a);
    if ((iVar3 != 0 || iVar2 != 0) && (iVar2 = FILEL_0009(iVar2,iVar3), iVar2 != 2)) {
      local_6 = 0xfeea;
    }
    iVar2 = SYSL_0090((int)param_1,param_1._2_2_);
    uVar1 = local_6;
    if (iVar2 != 2) {
      local_6 = 0xfeed;
      uVar1 = local_6;
    }
  }
  return uVar1;
}


// ---- FUN_00ea_06d1 @ 00ea:06d1

int FUN_00ea_06d1(uint *param_1,undefined2 *param_2,undefined4 param_3)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 unaff_SS;
  undefined1 local_18;
  byte local_17;
  undefined2 local_c;
  undefined2 local_a;
  undefined1 local_8 [4];
  int local_4;
  
  iVar1 = FILEL_0000(local_8,unaff_SS);
  if (iVar1 == 2) {
    uVar2 = (undefined2)((ulong)param_3 >> 0x10);
    iVar1 = FILEL_0075(&local_18,unaff_SS,*(undefined2 *)((int)param_3 + 3),
                       *(undefined2 *)((int)param_3 + 5),local_8._0_2_,local_8._2_2_);
    if (iVar1 == 2) {
      local_4 = 2;
      *param_2 = local_c;
      ((undefined2 *)param_2)[1] = local_a;
      *param_1 = (uint)local_17;
    }
    else {
      local_4 = -0x11e;
    }
    iVar1 = FILEL_0009(local_8._0_2_,local_8._2_2_);
    if ((iVar1 != 2) && (local_4 == 2)) {
      local_4 = -0x116;
    }
  }
  else {
    local_4 = -0x115;
  }
  return local_4;
}


// ---- GIOSTR_0793 @ 00ea:0793

int __stdcall16far GIOSTR_0793(int *param_1,char *param_2)

{
  uint uVar1;
  uint uVar2;
  uint uVar3;
  uint uVar4;
  int iVar5;
  char *pcVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  if (*param_2 == '\x01') {
    uVar8 = (undefined2)((ulong)param_2 >> 0x10);
    pcVar6 = (char *)param_2;
    if ((*(uint *)(pcVar6 + 0x14) < *(uint *)(pcVar6 + 0x16)) &&
       (iVar5 = FUN_00ea_0988(pcVar6,uVar8), iVar5 != 2)) {
      return iVar5;
    }
    uVar1 = *(uint *)(pcVar6 + 0x1e);
    iVar5 = *(int *)(pcVar6 + 0x20);
    if (pcVar6[0x24] == '\x01') {
      uVar2 = -*(uint *)(pcVar6 + 8);
      uVar4 = -(uint)(uVar1 < *(uint *)(pcVar6 + 8));
    }
    else {
      uVar2 = *(uint *)(pcVar6 + 8);
      uVar4 = (uint)CARRY2(uVar2,uVar1);
    }
    uVar3 = *(uint *)(pcVar6 + 0x16);
    *param_1 = uVar1 + uVar2 + uVar3;
    ((int *)param_1)[1] = iVar5 + uVar4 + (uint)CARRY2(uVar1 + uVar2,uVar3);
  }
  else {
    *param_1 = 0;
    ((int *)param_1)[1] = 0;
  }
  return 2;
}


// ---- GIOSTR_0825 @ 00ea:0825

undefined2 __stdcall16far GIOSTR_0825(uint param_1,uint param_2,char *param_3)

{
  int iVar1;
  char *pcVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  bool bVar4;
  undefined1 local_12 [4];
  uint local_e;
  uint local_c;
  uint local_a;
  uint local_8;
  int local_6;
  
  if (*param_3 != '\x01') {
    return 0xfed9;
  }
  uVar3 = (undefined2)((ulong)param_3 >> 0x10);
  pcVar2 = (char *)param_3;
  if (pcVar2[0x24] == '\x01') {
    local_a = *(uint *)(pcVar2 + 0x1e);
    local_8 = *(uint *)(pcVar2 + 0x20);
    local_e = local_a - *(uint *)(pcVar2 + 8);
    local_c = local_8 - (local_a < *(uint *)(pcVar2 + 8));
    bVar4 = param_2 < local_8;
    if (param_2 == local_8) {
      bVar4 = param_1 < local_a;
    }
    if (bVar4) {
      bVar4 = param_2 < local_c;
      if (param_2 == local_c) {
        bVar4 = param_1 < local_e;
      }
      if (!bVar4) {
        *(uint *)(pcVar2 + 0x16) = param_1 - local_e;
        return 2;
      }
    }
    local_e = LQ_DWORD_DIVIDE_0000(0,*(undefined2 *)(pcVar2 + 0x22));
    local_c = param_2;
    local_a = LQ_DWORD_DIVIDE_0050();
    *(uint *)(pcVar2 + 0x18) = param_1 - local_a;
    *(uint *)(pcVar2 + 0x1e) = local_a;
    *(uint *)(pcVar2 + 0x20) = param_2;
    local_8 = param_2;
    local_6 = FILEL_015f(*(undefined2 *)(pcVar2 + 0x12),(int)*(undefined4 *)(pcVar2 + 0xe),
                         (int)((ulong)*(undefined4 *)(pcVar2 + 0xe) >> 0x10),local_a,param_2,
                         *(undefined2 *)(pcVar2 + 3),*(undefined2 *)(pcVar2 + 5),
                         (int)*(undefined4 *)(pcVar2 + 0x1a),
                         (int)((ulong)*(undefined4 *)(pcVar2 + 0x1a) >> 0x10));
    if ((local_6 != 2) &&
       (((local_6 != -0x133 ||
         (iVar1 = FILEL_0168(pcVar2 + 0x25,uVar3,pcVar2 + 8,uVar3,local_12,unaff_SS,0xffff,
                             (int)*(undefined4 *)(pcVar2 + 0x1a),
                             (int)((ulong)*(undefined4 *)(pcVar2 + 0x1a) >> 0x10)), iVar1 != 2)) ||
        (iVar1 = FILEL_015f(*(undefined2 *)(pcVar2 + 0x12),(int)*(undefined4 *)(pcVar2 + 0xe),
                            (int)((ulong)*(undefined4 *)(pcVar2 + 0xe) >> 0x10),
                            *(undefined2 *)(pcVar2 + 0x1e),*(undefined2 *)(pcVar2 + 0x20),
                            *(undefined2 *)(pcVar2 + 3),*(undefined2 *)(pcVar2 + 5),
                            (int)*(undefined4 *)(pcVar2 + 0x1a),
                            (int)((ulong)*(undefined4 *)(pcVar2 + 0x1a) >> 0x10)), iVar1 != 2)))) {
      return 0xfef8;
    }
    (pcVar2 + 0x14)[0] = '\0';
    (pcVar2 + 0x14)[1] = '\0';
    (pcVar2 + 0x16)[0] = '\x01';
    (pcVar2 + 0x16)[1] = '\0';
    pcVar2[0x25] = '\0';
    return 2;
  }
  return 0xfed9;
}


// ---- FUN_00ea_0988 @ 00ea:0988

undefined2 FUN_00ea_0988(undefined4 param_1)

{
  undefined4 uVar1;
  undefined2 uVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  if (*(char *)(iVar4 + 0x25) != -1) {
    iVar3 = FILEL_0168(iVar4 + 0x25,uVar5,iVar4 + 8,uVar5,iVar4 + 0x1e,uVar5,0xffff,
                       (int)*(undefined4 *)(iVar4 + 0x1a),
                       (int)((ulong)*(undefined4 *)(iVar4 + 0x1a) >> 0x10));
    if ((iVar3 != 2) && (*(char *)(iVar4 + 0x25) == '\0')) {
      return 0xfee1;
    }
    if (*(int *)(iVar4 + 8) != 0) {
      uVar6 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 10) >> 0x10);
      uVar2 = (undefined2)*(undefined4 *)(iVar4 + 10);
      uVar1 = *(undefined4 *)(iVar4 + 0xe);
      *(undefined2 *)(iVar4 + 10) = (int)uVar1;
      *(undefined2 *)(iVar4 + 0xc) = (int)((ulong)uVar1 >> 0x10);
      *(undefined2 *)(iVar4 + 0xe) = uVar2;
      *(undefined2 *)(iVar4 + 0x10) = uVar6;
      if ((*(char *)(iVar4 + 0x25) == '\0') &&
         (iVar3 = FILEL_015f(*(undefined2 *)(iVar4 + 0x12),uVar2,uVar6,*(undefined2 *)(iVar4 + 0x1e)
                             ,*(undefined2 *)(iVar4 + 0x20),*(undefined2 *)(iVar4 + 3),
                             *(undefined2 *)(iVar4 + 5),(int)*(undefined4 *)(iVar4 + 0x1a),
                             (int)((ulong)*(undefined4 *)(iVar4 + 0x1a) >> 0x10)), iVar3 != 2)) {
        return 0xfef8;
      }
      *(undefined2 *)(iVar4 + 0x16) = *(undefined2 *)(iVar4 + 0x18);
      *(undefined2 *)(iVar4 + 0x18) = 0;
      *(int *)(iVar4 + 0x14) = *(int *)(iVar4 + 8) + -1;
      return 2;
    }
  }
  return 0x101;
}


// ---- GIOSTR_0da0 @ 00ea:0da0

int __stdcall16far GIOSTR_0da0(uint *param_1,uint param_2,undefined4 param_3,char *param_4)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  int iVar3;
  uint uVar4;
  char *pcVar5;
  undefined1 *puVar6;
  undefined1 *puVar7;
  undefined2 uVar8;
  undefined2 unaff_SS;
  uint local_a;
  int local_8;
  undefined2 uStack_6;
  undefined2 uVar9;
  
  *param_1 = 0;
  pcVar5 = (char *)param_4;
  uVar8 = (undefined2)((ulong)param_4 >> 0x10);
  uVar9 = (undefined2)((ulong)param_3 >> 0x10);
  if (*param_4 == '\x01') {
    if (pcVar5[0x24] == '\x01') {
      uStack_6 = (undefined2)((ulong)*(undefined4 *)(pcVar5 + 10) >> 0x10);
      local_8 = (int)*(undefined4 *)(pcVar5 + 10);
      while (*param_1 < param_2) {
        if (*(uint *)(pcVar5 + 0x14) < *(uint *)(pcVar5 + 0x16)) {
          iVar3 = FUN_00ea_0988(pcVar5,uVar8);
          if (iVar3 != 2) {
            return iVar3;
          }
          uStack_6 = (undefined2)((ulong)*(undefined4 *)(pcVar5 + 10) >> 0x10);
          local_8 = (int)*(undefined4 *)(pcVar5 + 10);
        }
        local_a = (*(int *)(pcVar5 + 0x14) + 1) - *(int *)(pcVar5 + 0x16);
        if (param_2 - *param_1 < local_a) {
          local_a = param_2 - *param_1;
        }
        puVar6 = (undefined1 *)(local_8 + *(int *)(pcVar5 + 0x16));
        puVar7 = (undefined1 *)((int)param_3 + *param_1);
        for (uVar4 = local_a; uVar4 != 0; uVar4 = uVar4 - 1) {
          puVar2 = puVar7;
          puVar7 = puVar7 + 1;
          puVar1 = puVar6;
          puVar6 = puVar6 + 1;
          *puVar2 = *puVar1;
        }
        *(uint *)(pcVar5 + 0x16) = *(int *)(pcVar5 + 0x16) + local_a;
        *param_1 = *param_1 + local_a;
      }
      iVar3 = 2;
    }
    else {
      iVar3 = -0x11c;
    }
  }
  else {
    do {
      iVar3 = GIOL_0024((int)param_3 + *param_1,uVar9,&local_a,unaff_SS,param_2 - *param_1,pcVar5,
                        uVar8);
      if (iVar3 != 2) {
        *param_1 = *param_1 + local_a;
        return iVar3;
      }
      uVar4 = *param_1;
      *param_1 = local_a + uVar4;
    } while (local_a + uVar4 < param_2);
    iVar3 = 2;
  }
  return iVar3;
}


// ---- GIOSTR_0ec6 @ 00ea:0ec6

int __stdcall16far GIOSTR_0ec6(uint *param_1,uint param_2,undefined4 param_3,char *param_4)

{
  undefined1 *puVar1;
  char *pcVar2;
  undefined1 *puVar3;
  int iVar4;
  uint uVar5;
  uint uVar6;
  char *pcVar7;
  undefined1 *puVar8;
  char *pcVar9;
  undefined1 *puVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  bool bVar13;
  char local_f;
  int local_c;
  undefined2 uStack_a;
  uint local_6;
  
  uVar11 = (undefined2)((ulong)param_4 >> 0x10);
  pcVar7 = (char *)param_4;
  uVar12 = (undefined2)((ulong)param_3 >> 0x10);
  if (*param_4 == '\x01') {
    if (pcVar7[0x24] == '\x01') {
      uStack_a = (undefined2)((ulong)*(undefined4 *)(pcVar7 + 10) >> 0x10);
      local_c = (int)*(undefined4 *)(pcVar7 + 10);
      local_f = '\0';
      *param_1 = 0;
      if (param_2 == 0) {
        local_f = -1;
      }
      while ((*param_1 < param_2 && (local_f == '\0'))) {
        if (*(uint *)(pcVar7 + 0x14) < *(uint *)(pcVar7 + 0x16)) {
          iVar4 = FUN_00ea_0988(pcVar7,uVar11);
          if (iVar4 != 2) {
            return iVar4;
          }
          uStack_a = (undefined2)((ulong)*(undefined4 *)(pcVar7 + 10) >> 0x10);
          local_c = (int)*(undefined4 *)(pcVar7 + 10);
        }
        local_6 = (*(int *)(pcVar7 + 0x14) + 1) - *(int *)(pcVar7 + 0x16);
        uVar5 = param_2 - *param_1;
        bVar13 = local_6 == uVar5;
        if (uVar5 < local_6) {
          local_6 = uVar5;
        }
        pcVar9 = (char *)(local_c + *(int *)(pcVar7 + 0x16));
        uVar5 = local_6;
        do {
          uVar6 = uVar5;
          uVar5 = uVar6;
          if (uVar6 == 0) goto LAB_00ea_0fa1;
          do {
            if (uVar5 == 0) break;
            uVar5 = uVar5 - 1;
            pcVar2 = pcVar9;
            pcVar9 = pcVar9 + 1;
            bVar13 = *pcVar2 == '\r';
          } while (!bVar13);
        } while (!bVar13);
        uVar6 = uVar6 - uVar5;
LAB_00ea_0fa1:
        if (uVar6 == 0) {
          if (pcVar7[0x25] == -1) {
            local_f = -1;
          }
        }
        else {
          local_f = -1;
          local_6 = uVar6;
        }
        puVar8 = (undefined1 *)(local_c + *(int *)(pcVar7 + 0x16));
        puVar10 = (undefined1 *)((int)param_3 + *param_1);
        for (uVar5 = local_6; uVar5 != 0; uVar5 = uVar5 - 1) {
          puVar3 = puVar10;
          puVar10 = puVar10 + 1;
          puVar1 = puVar8;
          puVar8 = puVar8 + 1;
          *puVar3 = *puVar1;
        }
        *(uint *)(pcVar7 + 0x16) = *(int *)(pcVar7 + 0x16) + local_6;
        *param_1 = *param_1 + local_6;
      }
      iVar4 = 2;
    }
    else {
      iVar4 = -0x11c;
    }
  }
  else {
    iVar4 = GIOL_0024((int)param_3,uVar12,(uint *)param_1,(int)((ulong)param_1 >> 0x10),param_2,
                      pcVar7,uVar11);
  }
  return iVar4;
}


// ---- FUN_00ea_10be @ 00ea:10be

undefined2 FUN_00ea_10be(undefined4 param_1)

{
  undefined4 uVar1;
  int iVar2;
  undefined2 uVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  bool bVar7;
  
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  if (*(char *)(iVar4 + 0x24) == '\x02') {
    if ((*(char *)(iVar4 + 0x25) == '\0') &&
       (iVar2 = FILEL_017a(iVar4 + 8,uVar5,iVar4 + 0x1e,uVar5,0xffff,
                           (int)*(undefined4 *)(iVar4 + 0x1a),
                           (int)((ulong)*(undefined4 *)(iVar4 + 0x1a) >> 0x10)), iVar2 != 2)) {
      bVar7 = false;
      if (iVar2 == -0x135) {
        return 0xfee1;
      }
    }
    else {
      uVar6 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 10) >> 0x10);
      uVar3 = (undefined2)*(undefined4 *)(iVar4 + 10);
      uVar1 = *(undefined4 *)(iVar4 + 0xe);
      *(undefined2 *)(iVar4 + 10) = (int)uVar1;
      *(undefined2 *)(iVar4 + 0xc) = (int)((ulong)uVar1 >> 0x10);
      *(undefined2 *)(iVar4 + 0xe) = uVar3;
      *(undefined2 *)(iVar4 + 0x10) = uVar6;
      if (*(int *)(iVar4 + 0x16) == 0) goto LAB_00ea_11cd;
      iVar2 = FILEL_0171(*(int *)(iVar4 + 0x16),uVar3,uVar6,*(undefined2 *)(iVar4 + 0x1e),
                         *(undefined2 *)(iVar4 + 0x20),*(undefined2 *)(iVar4 + 3),
                         *(undefined2 *)(iVar4 + 5),(int)*(undefined4 *)(iVar4 + 0x1a),
                         (int)((ulong)*(undefined4 *)(iVar4 + 0x1a) >> 0x10));
      bVar7 = iVar2 == 2;
    }
    if (!bVar7) {
      return 0xfedf;
    }
    *(undefined1 *)(iVar4 + 0x25) = 0;
    uVar3 = *(undefined2 *)(iVar4 + 0x16);
  }
  else {
    *(undefined2 *)(iVar4 + 8) = *(undefined2 *)(iVar4 + 0x16);
    iVar2 = FILEL_0051(iVar4 + 8,uVar5,(int)*(undefined4 *)(iVar4 + 0xe),
                       (int)((ulong)*(undefined4 *)(iVar4 + 0xe) >> 0x10),0,0,
                       *(undefined2 *)(iVar4 + 3),*(undefined2 *)(iVar4 + 5),
                       (int)*(undefined4 *)(iVar4 + 0x1a),
                       (int)((ulong)*(undefined4 *)(iVar4 + 0x1a) >> 0x10));
    if (iVar2 != 2) {
      return 0xfedf;
    }
    *(undefined1 *)(iVar4 + 0x25) = 0;
    uVar3 = 0;
  }
  *(undefined2 *)(iVar4 + 8) = uVar3;
LAB_00ea_11cd:
  *(undefined2 *)(iVar4 + 0x16) = 0;
  return 2;
}


// ---- GIOSTR_1446 @ 00ea:1446

int __stdcall16far GIOSTR_1446(uint param_1,undefined4 param_2,char *param_3)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  int iVar3;
  uint uVar4;
  char *pcVar5;
  undefined1 *puVar6;
  undefined1 *puVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 unaff_SS;
  undefined1 local_10 [2];
  undefined2 local_e;
  uint local_c;
  uint local_a;
  int local_8;
  undefined2 uStack_6;
  
  uVar8 = (undefined2)((ulong)param_3 >> 0x10);
  pcVar5 = (char *)param_3;
  uVar9 = (undefined2)((ulong)param_2 >> 0x10);
  if (*param_3 == '\x01') {
    if ((pcVar5[0x24] == '\x02') || (pcVar5[0x24] == '\x03')) {
      uStack_6 = (undefined2)((ulong)*(undefined4 *)(pcVar5 + 10) >> 0x10);
      local_8 = (int)*(undefined4 *)(pcVar5 + 10);
      local_a = 0;
      while (local_a < param_1) {
        local_c = (*(int *)(pcVar5 + 0x14) + 1) - *(int *)(pcVar5 + 0x16);
        if (param_1 - local_a < local_c) {
          local_c = param_1 - local_a;
        }
        puVar6 = (undefined1 *)((int)param_2 + local_a);
        puVar7 = (undefined1 *)(local_8 + *(int *)(pcVar5 + 0x16));
        for (uVar4 = local_c; uVar4 != 0; uVar4 = uVar4 - 1) {
          puVar2 = puVar7;
          puVar7 = puVar7 + 1;
          puVar1 = puVar6;
          puVar6 = puVar6 + 1;
          *puVar2 = *puVar1;
        }
        local_a = local_a + local_c;
        iVar3 = *(int *)(pcVar5 + 0x16);
        *(uint *)(pcVar5 + 0x16) = local_c + iVar3;
        if (*(uint *)(pcVar5 + 0x14) < local_c + iVar3) {
          iVar3 = FUN_00ea_10be(pcVar5,uVar8);
          if (iVar3 != 2) {
            return iVar3;
          }
          uStack_6 = (undefined2)((ulong)*(undefined4 *)(pcVar5 + 10) >> 0x10);
          local_8 = (int)*(undefined4 *)(pcVar5 + 10);
          local_e = 2;
        }
      }
      iVar3 = 2;
    }
    else {
      iVar3 = -0x11c;
    }
  }
  else {
    iVar3 = GIOL_002d((int)param_2,uVar9,local_10,unaff_SS,param_1,pcVar5,uVar8);
  }
  return iVar3;
}


// ---- GIOSTR_15de @ 00ea:15de

int __stdcall16far GIOSTR_15de(uint *param_1,uint param_2,undefined4 param_3,undefined4 param_4)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 unaff_SS;
  undefined1 local_48 [64];
  uint local_8;
  int local_6;
  
  *param_1 = 0;
  while( true ) {
    if (param_2 <= *param_1) {
      return 2;
    }
    local_8 = param_2 - *param_1;
    if (0x40 < local_8) {
      local_8 = 0x40;
    }
    local_6 = GIOSTR_0da0(&local_8,unaff_SS,local_8,local_48,unaff_SS,(int)param_4,
                          (int)((ulong)param_4 >> 0x10));
    uVar2 = (undefined2)((ulong)param_3 >> 0x10);
    if (local_6 != 2) break;
    iVar1 = GIOSTR_1446(local_8,local_48,unaff_SS,(int)param_3,uVar2);
    if (iVar1 != 2) {
      return iVar1;
    }
    *param_1 = *param_1 + local_8;
    local_6 = 2;
  }
  if (local_6 != 0x101) {
    return local_6;
  }
  iVar1 = GIOSTR_1446(local_8,local_48,unaff_SS,(int)param_3,uVar2);
  if (iVar1 != 2) {
    return iVar1;
  }
  *param_1 = *param_1 + local_8;
  return 0x101;
}


