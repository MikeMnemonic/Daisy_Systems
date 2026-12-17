// ---- FUN_009d_0002 @ 009d:0002

int FUN_009d_0002(void)

{
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  int in_stack_00000008;
  undefined4 in_stack_0000000a;
  undefined2 in_stack_00000012;
  undefined4 in_stack_00000014;
  undefined1 local_13;
  undefined2 *local_12;
  int local_4;
  
  local_13 = 2;
  local_12 = &stack0x0012;
  OFORMT_0922(&local_13,unaff_SS,3,0x33,0,unaff_DS,(int)in_stack_00000014,
              (int)((ulong)in_stack_00000014 >> 0x10));
  local_4 = DEVAL1_02_APR_84_0002((int)in_stack_0000000a,(int)((ulong)in_stack_0000000a >> 0x10));
  if (in_stack_00000008 < local_4) {
    local_4 = in_stack_00000008;
  }
  return local_4;
}


// ---- FUN_009d_007c @ 009d:007c

int FUN_009d_007c(void)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  int in_stack_00000008;
  undefined4 in_stack_0000000a;
  undefined4 in_stack_00000014;
  undefined1 local_e;
  undefined1 *local_d;
  
  local_e = 2;
  local_d = &stack0x0012;
  if (in_stack_00000008 == -1) {
    uVar1 = 0x81;
  }
  else if (in_stack_00000008 == -2) {
    uVar1 = 0x5a;
  }
  else {
    uVar1 = 0x33;
  }
  OFORMT_0922(&local_e,unaff_SS,3,0x27,uVar1,unaff_DS,(int)in_stack_00000014,
              (int)((ulong)in_stack_00000014 >> 0x10));
  iVar2 = DEVAL1_02_APR_84_0002((int)in_stack_0000000a,(int)((ulong)in_stack_0000000a >> 0x10));
  if (in_stack_00000008 < iVar2) {
    iVar2 = in_stack_00000008;
  }
  return iVar2;
}


// ---- FUN_009d_010a @ 009d:010a

int FUN_009d_010a(void)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  int in_stack_00000008;
  undefined4 in_stack_0000000a;
  undefined4 in_stack_0000000e;
  undefined4 in_stack_00000012;
  undefined1 local_e;
  int local_d;
  undefined2 local_b;
  undefined1 local_9;
  undefined4 *local_8;
  
  local_e = 2;
  local_b = (undefined2)((ulong)in_stack_0000000e >> 0x10);
  local_d = (int)in_stack_0000000e + 3;
  local_9 = 4;
  local_8 = &stack0x000e;
  if (in_stack_00000008 == -1) {
    uVar1 = 0xf6;
  }
  else if (in_stack_00000008 == -2) {
    uVar1 = 0xcf;
  }
  else {
    uVar1 = 0xa8;
  }
  OFORMT_0922(&local_e,unaff_SS,3,0x27,uVar1,unaff_DS,(int)in_stack_00000012,
              (int)((ulong)in_stack_00000012 >> 0x10));
  iVar2 = DEVAL1_02_APR_84_0002((int)in_stack_0000000a,(int)((ulong)in_stack_0000000a >> 0x10));
  if (in_stack_00000008 < iVar2) {
    iVar2 = in_stack_00000008;
  }
  return iVar2;
}


// ---- FUN_009d_019b @ 009d:019b

int FUN_009d_019b(void)

{
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  int in_stack_00000008;
  undefined4 in_stack_0000000a;
  undefined4 in_stack_00000014;
  undefined4 in_stack_00000018;
  undefined2 uVar1;
  undefined1 local_18;
  int local_17;
  undefined2 local_15;
  undefined1 local_13;
  undefined1 *local_12;
  int local_4;
  
  local_18 = 2;
  local_15 = (undefined2)((ulong)in_stack_00000014 >> 0x10);
  local_17 = (int)in_stack_00000014 + 3;
  local_13 = 2;
  local_12 = &stack0x0012;
  if (in_stack_00000008 == -1) {
    uVar1 = 0x17f;
  }
  else if (in_stack_00000008 == -2) {
    uVar1 = 0x14e;
  }
  else {
    uVar1 = 0x11d;
  }
  OFORMT_0922(&local_18,unaff_SS,4,0x31,uVar1,unaff_DS,(int)in_stack_00000018,
              (int)((ulong)in_stack_00000018 >> 0x10));
  local_4 = DEVAL1_02_APR_84_0002((int)in_stack_0000000a,(int)((ulong)in_stack_0000000a >> 0x10));
  if (in_stack_00000008 < local_4) {
    local_4 = in_stack_00000008;
  }
  return local_4;
}


// ---- DEVAL2_02_APR_84_0242 @ 009d:0242

int __stdcall16far
DEVAL2_02_APR_84_0242(undefined1 *param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  uint *puVar1;
  undefined1 *puVar2;
  uint uVar3;
  undefined4 uVar4;
  int iVar5;
  undefined2 uVar6;
  int iVar7;
  uint uVar8;
  int iVar9;
  int iVar10;
  undefined2 uVar11;
  undefined1 *puVar12;
  undefined1 *puVar13;
  undefined2 uVar14;
  undefined2 uVar15;
  undefined2 uVar16;
  undefined2 uVar17;
  undefined2 uVar19;
  int local_14;
  uint local_12;
  undefined2 uVar18;
  
  uVar6 = DAT_009d_0000;
  local_14 = 2;
  uVar14 = (undefined2)((ulong)param_1 >> 0x10);
  puVar12 = (undefined1 *)param_1;
  puVar13 = puVar12;
  for (iVar10 = 0x80; iVar10 != 0; iVar10 = iVar10 + -1) {
    puVar2 = puVar13;
    puVar13 = puVar13 + 1;
    *puVar2 = 0;
  }
  uVar15 = (undefined2)((ulong)param_3 >> 0x10);
  iVar10 = (int)param_3;
  if (*(int *)(iVar10 + 0x68) == 0) {
    local_14 = 2;
  }
  else {
    uVar16 = (undefined2)((ulong)*(undefined4 *)(iVar10 + 0x60) >> 0x10);
    iVar5 = (int)*(undefined4 *)(iVar10 + 0x60);
    local_12 = 0;
    while (local_12 <= *(int *)(iVar10 + 0x68) - 1U) {
      uVar11 = (undefined2)param_4;
      uVar17 = (undefined2)((ulong)param_4 >> 0x10);
      uVar18 = (undefined2)((ulong)param_2 >> 0x10);
      if (*(char *)(iVar5 + local_12 * 5) != '\x02') {
        iVar10 = FUN_009d_0002(0xe,0x1b0,uVar6,0xfffd,(int)param_2,uVar18,iVar5,uVar16,local_12,
                               uVar11,uVar17);
        return iVar10;
      }
      uVar4 = *(undefined4 *)(iVar5 + local_12 * 5 + 1);
      uVar19 = (undefined2)((ulong)uVar4 >> 0x10);
      iVar7 = (int)uVar4;
      uVar8 = DEVAL1_02_APR_84_0037(6,0x629,uVar6,uVar11,uVar17,iVar7,uVar19);
      if (uVar8 < 0x8000) {
        iVar9 = FUN_009d_036b(puVar12,uVar14,(int)param_2,uVar18,iVar7,uVar19,local_12,iVar10,uVar15
                              ,uVar11,uVar17);
        if (iVar9 < local_14) {
          local_14 = iVar9;
        }
        *(int *)(puVar12 + 2) = *(int *)(puVar12 + 2) + 1;
        uVar3 = *(uint *)(iVar7 + 3);
        puVar1 = (uint *)(puVar12 + 4);
        uVar8 = *puVar1;
        *puVar1 = *puVar1 + uVar3;
        *(uint *)(puVar12 + 6) = *(int *)(puVar12 + 6) + (uint)CARRY2(uVar8,uVar3);
      }
      else {
        local_14 = -3;
      }
      if (local_14 < -4) {
        return local_14;
      }
      local_12 = local_12 + 1;
      if (local_12 == 0) {
        return local_14;
      }
    }
  }
  return local_14;
}


// ---- FUN_009d_036b @ 009d:036b

/* WARNING: Removing unreachable block (ram,0x009d0413) */

int FUN_009d_036b(undefined4 param_1,undefined4 param_2,char *param_3,undefined2 param_4,
                 undefined4 param_5,undefined4 param_6)

{
  char cVar1;
  undefined2 uVar2;
  int iVar3;
  char *pcVar4;
  undefined2 uVar5;
  char *pcVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined2 uVar11;
  int local_c;
  int local_8;
  undefined4 local_6;
  undefined2 uVar6;
  undefined2 uVar10;
  
  local_c = 2;
  uVar8 = (undefined2)((ulong)param_3 >> 0x10);
  pcVar4 = (char *)param_3;
  cVar1 = FUN_009d_04fc(pcVar4,uVar8);
  uVar5 = (undefined2)param_6;
  uVar9 = (undefined2)((ulong)param_6 >> 0x10);
  uVar6 = (undefined2)param_2;
  uVar10 = (undefined2)((ulong)param_2 >> 0x10);
  if (cVar1 == -1) {
    local_8 = 0;
    local_6 = (char *)0x0;
    while( true ) {
      iVar3 = DEFND1_31_OCT_83_00d2
                        (&local_6,unaff_SS,(int)local_6,(int)((ulong)local_6 >> 0x10),pcVar4,uVar8);
      if (iVar3 < 2) break;
      iVar3 = FUN_009d_0528((int)param_1,(int)((ulong)param_1 >> 0x10),uVar6,uVar10,(int)local_6,
                            local_6._2_2_,(int)param_5,(int)((ulong)param_5 >> 0x10),uVar5,uVar9);
      if (iVar3 < local_c) {
        local_c = iVar3;
      }
      if (local_c < -4) {
        return local_c;
      }
      if (*(char *)((int)local_6 + 5) != '\0') {
        local_8 = local_8 + 1;
      }
    }
    if (local_6._2_2_ == 0 && (int)local_6 == 0) {
      pcVar7 = pcVar4;
      UTARI2_0002(*(int *)(pcVar4 + 3) + -1,pcVar4,uVar8);
      local_6 = (char *)CONCAT22(uVar8,pcVar7);
      if ((*pcVar7 != '\x03') &&
         (local_c = FUN_009d_007c(0x19,0x23e,unaff_DS,0xfffd,uVar6,uVar10,pcVar4,uVar8,param_4,uVar5
                                  ,uVar9), local_c < -4)) {
        return local_c;
      }
      if (*(int *)(pcVar4 + 0xb) == local_8) {
        return local_c;
      }
      iVar3 = FUN_009d_007c(0x31,599,unaff_DS,0xffff,uVar6,uVar10,pcVar4,uVar8,param_4,uVar5,uVar9);
      return iVar3;
    }
    uVar11 = 0x220;
    uVar2 = 0x1e;
  }
  else {
    uVar11 = 0x1d0;
    uVar2 = 0x19;
  }
  iVar3 = FUN_009d_007c(uVar2,uVar11,unaff_DS,0xfffd,uVar6,uVar10,pcVar4,uVar8,param_4,uVar5,uVar9);
  return iVar3;
}


// ---- FUN_009d_04fc @ 009d:04fc

uint FUN_009d_04fc(char *param_1)

{
  uint uVar1;
  char *pcVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  pcVar2 = (char *)param_1;
  if (((*(uint *)(pcVar2 + 1) == 0xd) && (*param_1 == '\x04')) &&
     (*(int *)(pcVar2 + 3) + -0xe == *(int *)(pcVar2 + 5))) {
    uVar1 = 0xff;
  }
  else {
    uVar1 = *(uint *)(pcVar2 + 1) & 0xff00;
  }
  return uVar1;
}


// ---- FUN_009d_0528 @ 009d:0528

/* WARNING: Removing unreachable block (ram,0x009d0681) */

int FUN_009d_0528(int *param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
                 undefined4 param_5)

{
  uint *puVar1;
  uint uVar2;
  byte bVar3;
  uint uVar4;
  char cVar5;
  undefined2 uVar6;
  uint uVar7;
  int iVar8;
  int iVar9;
  undefined2 uVar10;
  int *piVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined2 uVar16;
  undefined2 uVar17;
  int local_12;
  int local_e;
  int local_c;
  undefined4 local_a;
  undefined4 local_6;
  undefined2 uVar11;
  undefined2 uVar15;
  
  local_12 = 2;
  uVar13 = (undefined2)((ulong)param_3 >> 0x10);
  iVar9 = (int)param_3;
  cVar5 = FUN_009d_06db(iVar9,uVar13);
  uVar10 = (undefined2)param_5;
  uVar14 = (undefined2)((ulong)param_5 >> 0x10);
  uVar11 = (undefined2)param_2;
  uVar15 = (undefined2)((ulong)param_2 >> 0x10);
  if (cVar5 == -1) {
    bVar3 = *(byte *)(iVar9 + 5);
    uVar7 = (uint)bVar3;
    uVar6 = (undefined2)((ulong)param_1 >> 0x10);
    piVar12 = (int *)param_1;
    piVar12[uVar7 + 4] = piVar12[uVar7 + 4] + 1;
    uVar4 = *(uint *)(iVar9 + 6);
    puVar1 = (uint *)(piVar12 + uVar7 * 2 + 0xd);
    uVar2 = *puVar1;
    *puVar1 = *puVar1 + uVar4;
    piVar12[uVar7 * 2 + 0xe] = piVar12[uVar7 * 2 + 0xe] + (uint)CARRY2(uVar2,uVar4);
    if (bVar3 == 0) {
      return 2;
    }
    local_6 = *(undefined4 *)((int)param_4 + 2);
    uVar16 = (undefined2)((ulong)local_6 >> 0x10);
    if (((*(uint *)((int)local_6 + 0x5c) < (uint)(*(int *)(iVar9 + 8) + *(int *)(iVar9 + 0xe))) ||
        (*(uint *)((int)local_6 + 0x5a) < (uint)(*(int *)(iVar9 + 10) + *(int *)(iVar9 + 0xc)))) &&
       (local_12 = FUN_009d_010a(0x3c,0x306,unaff_DS,0xffff,uVar11,uVar15,iVar9,uVar13,uVar10,uVar14
                                ), local_12 < -4)) {
      return local_12;
    }
    local_a = 0;
    local_c = 0;
    while( true ) {
      iVar8 = DEFND1_31_OCT_83_0199
                        (&local_e,unaff_SS,&local_a,unaff_SS,(int)local_a,
                         (int)((ulong)local_a >> 0x10),iVar9,uVar13);
      if (iVar8 < 2) break;
      *param_1 = *param_1 + local_e;
      local_c = local_c + 1;
      iVar8 = FUN_009d_074a(piVar12,uVar6,uVar11,uVar15,(int)local_a,local_a._2_2_,local_c,iVar9,
                            uVar13,uVar10,uVar14);
      if (iVar8 < local_12) {
        local_12 = iVar8;
      }
      if (local_12 < -4) {
        return local_12;
      }
      if (iVar8 == -4) {
        local_12 = -3;
      }
    }
    if (local_a._2_2_ == 0 && (int)local_a == 0) {
      return local_12;
    }
    uVar17 = 0xfffd;
    uVar16 = 0x2d7;
    uVar6 = 0x1e;
  }
  else {
    uVar17 = 0xfffc;
    uVar16 = 0x288;
    uVar6 = 0x18;
  }
  iVar9 = FUN_009d_010a(uVar6,uVar16,unaff_DS,uVar17,uVar11,uVar15,iVar9,uVar13,uVar10,uVar14);
  return iVar9;
}


// ---- FUN_009d_06db @ 009d:06db

uint FUN_009d_06db(char *param_1)

{
  char cVar1;
  uint in_AX;
  uint uVar2;
  char *pcVar3;
  undefined2 uVar4;
  
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  pcVar3 = (char *)param_1;
  if (((byte)pcVar3[5] < 9) && (*param_1 == '\x04')) {
    if (pcVar3[5] == '\0') {
      in_AX = *(uint *)(pcVar3 + 1);
      uVar2 = in_AX;
      if (in_AX == *(uint *)(pcVar3 + 6)) {
LAB_009d_0744:
        return CONCAT11((char)(uVar2 >> 8),0xff);
      }
    }
    else {
      cVar1 = pcVar3[5];
      in_AX = CONCAT11((char)(in_AX >> 8),cVar1);
      if ((((((cVar1 == '\x01') || (cVar1 == '\x02')) || (cVar1 == '\x03')) ||
           ((cVar1 == '\x04' || (cVar1 == '\x05')))) ||
          ((cVar1 == '\x06' || ((cVar1 == '\a' || (cVar1 == '\b')))))) &&
         ((in_AX = *(uint *)(pcVar3 + 1), in_AX == 0x12 && (uVar2 = 0, 0x12 < *(uint *)(pcVar3 + 6))
          ))) goto LAB_009d_0744;
    }
  }
  return in_AX & 0xff00;
}


// ---- FUN_009d_074a @ 009d:074a

int FUN_009d_074a(undefined4 param_1,undefined4 param_2,char *param_3,undefined2 param_4,
                 undefined4 param_5,undefined4 param_6)

{
  int *piVar1;
  uint *puVar2;
  uint uVar3;
  byte bVar4;
  uint uVar5;
  char cVar6;
  int iVar7;
  char *pcVar8;
  undefined2 uVar9;
  int iVar11;
  int iVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  undefined2 uVar17;
  undefined2 unaff_DS;
  int local_c;
  int local_a;
  undefined2 uVar10;
  undefined2 uVar15;
  undefined2 uVar16;
  
  local_a = 2;
  uVar13 = (undefined2)((ulong)param_3 >> 0x10);
  pcVar8 = (char *)param_3;
  cVar6 = FUN_009d_0935(pcVar8,uVar13);
  uVar9 = (undefined2)param_6;
  uVar14 = (undefined2)((ulong)param_6 >> 0x10);
  iVar7 = (int)param_5;
  uVar15 = (undefined2)((ulong)param_5 >> 0x10);
  uVar10 = (undefined2)param_2;
  uVar16 = (undefined2)((ulong)param_2 >> 0x10);
  if (cVar6 != -1) {
    iVar7 = FUN_009d_019b(0x19,0x342,unaff_DS,0xfffc,uVar10,uVar16,pcVar8,uVar13,param_4,iVar7,
                          uVar15,uVar9,uVar14);
    return iVar7;
  }
  bVar4 = pcVar8[3];
  uVar17 = (undefined2)((ulong)param_1 >> 0x10);
  iVar11 = (int)param_1;
  piVar1 = (int *)(iVar11 + (uint)bVar4 * 2 + 0x3e);
  *piVar1 = *piVar1 + 1;
  iVar12 = (uint)bVar4 * 4;
  uVar5 = *(uint *)(pcVar8 + 1);
  puVar2 = (uint *)(iVar11 + iVar12 + 0x54);
  uVar3 = *puVar2;
  *puVar2 = *puVar2 + uVar5;
  piVar1 = (int *)(iVar11 + iVar12 + 0x56);
  *piVar1 = *piVar1 + (uint)CARRY2(uVar3,uVar5);
  if (bVar4 == 0) {
    return 2;
  }
  if ((*param_3 == '\x01') && ((*(uint *)(pcVar8 + 5) & 0xfffe) != 0)) {
    if (*(uint *)(iVar7 + 8) <= *(uint *)(pcVar8 + 10)) {
      if (((*(uint *)(iVar7 + 10) <= *(uint *)(pcVar8 + 0xc)) &&
          (*(uint *)(pcVar8 + 10) <= *(uint *)(iVar7 + 8) + *(int *)(iVar7 + 0xe))) &&
         (*(uint *)(pcVar8 + 0xc) <= *(uint *)(iVar7 + 10) + *(int *)(iVar7 + 0xc)))
      goto LAB_009d_0844;
    }
    local_c = -1;
    local_a = FUN_009d_019b(0x2b,0x35b,unaff_DS,0xffff,uVar10,uVar16,pcVar8,uVar13,param_4,iVar7,
                            uVar15,uVar9,uVar14);
    if (local_a < -4) {
      return local_a;
    }
  }
LAB_009d_0844:
  if (pcVar8[3] == '\x01') {
    local_c = FUN_009d_09a2(uVar10,uVar16,pcVar8,uVar13,param_4,iVar7,uVar15,uVar9,uVar14);
    goto LAB_009d_0921;
  }
  if ((pcVar8[3] != '\x02') && (pcVar8[3] != '\x03')) {
    if (pcVar8[3] == '\x06') {
      local_c = FUN_009d_0d21(uVar10,uVar16,pcVar8,uVar13,param_4,iVar7,uVar15,uVar9,uVar14);
      goto LAB_009d_0921;
    }
    if (pcVar8[3] != '\a') {
      if (pcVar8[3] == '\b') {
        local_c = FUN_009d_0de1(uVar10,uVar16,pcVar8,uVar13,param_4,iVar7,uVar15,uVar9,uVar14);
      }
      else if ((pcVar8[3] == '\n') || (pcVar8[3] == '\t')) {
        local_c = FUN_009d_0fbc(uVar10,uVar16,pcVar8,uVar13,param_4,iVar7,uVar15,uVar9,uVar14);
      }
      goto LAB_009d_0921;
    }
  }
  local_c = FUN_009d_0ba7(uVar10,uVar16,pcVar8,uVar13,param_4,iVar7,uVar15,uVar9,uVar14);
LAB_009d_0921:
  if (local_c < local_a) {
    local_a = local_c;
  }
  return local_a;
}


// ---- FUN_009d_0935 @ 009d:0935

undefined1 FUN_009d_0935(char *param_1)

{
  char cVar1;
  char *pcVar2;
  undefined2 uVar3;
  bool bVar4;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  pcVar2 = (char *)param_1;
  if ((byte)pcVar2[3] < 0xb) {
    if (*param_1 == '\x01') {
      cVar1 = pcVar2[3];
      if ((((cVar1 != '\x01') && (cVar1 != '\x02')) && (cVar1 != '\x03')) &&
         ((cVar1 != '\a' && (cVar1 != '\b')))) {
        return 0;
      }
      if (pcVar2[9] == '\0') {
        return 0xff;
      }
      bVar4 = pcVar2[9] == '\x03';
    }
    else {
      if (*param_1 != '\x04') {
        return 0;
      }
      cVar1 = pcVar2[3];
      if (cVar1 == '\0') {
        return 0xff;
      }
      if (cVar1 == '\x06') {
        return 0xff;
      }
      if (cVar1 == '\t') {
        return 0xff;
      }
      if (cVar1 == '\b') {
        return 0xff;
      }
      bVar4 = cVar1 == '\n';
    }
    if (bVar4) {
      return 0xff;
    }
  }
  return 0;
}


// ---- FUN_009d_09a2 @ 009d:09a2

int FUN_009d_09a2(undefined4 param_1,undefined4 param_2,undefined2 param_3,undefined4 param_4,
                 undefined4 param_5)

{
  uint uVar1;
  int iVar2;
  int iVar3;
  int iVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined2 uVar11;
  int local_e;
  undefined2 local_c;
  undefined1 local_a [4];
  int local_6;
  undefined2 uStack_4;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar9;
  undefined2 uVar10;
  
  local_e = 2;
  uVar7 = (undefined2)((ulong)param_4 >> 0x10);
  iVar2 = (int)param_4;
  iVar3 = (int)param_2;
  uVar8 = (undefined2)((ulong)param_2 >> 0x10);
  uVar4 = (undefined2)param_5;
  uVar9 = (undefined2)((ulong)param_5 >> 0x10);
  uVar5 = (undefined2)param_1;
  uVar10 = (undefined2)((ulong)param_1 >> 0x10);
  if (((((*(char *)(iVar2 + 5) == '\x02') || (*(char *)(iVar2 + 5) == '\x05')) &&
       (*(char *)(iVar3 + 9) != '\x03')) ||
      (((*(char *)(iVar2 + 5) != '\x02' && (*(char *)(iVar2 + 5) != '\x05')) &&
       (*(char *)(iVar3 + 9) != '\0')))) &&
     (local_e = FUN_009d_019b(0x16,0x386,unaff_DS,0xfffd,uVar5,uVar10,iVar3,uVar8,param_3,iVar2,
                              uVar7,uVar4,uVar9), local_e < -4)) {
    return local_e;
  }
  if ((((*(uint *)(iVar3 + 5) & 0xfffe) != 0) &&
      ((((*(char *)(iVar2 + 5) == '\x02' && ((*(uint *)(iVar3 + 5) & 4) == 0)) ||
        ((*(char *)(iVar2 + 5) == '\x05' && ((*(uint *)(iVar3 + 5) & 4) == 0)))) ||
       (((*(char *)(iVar2 + 5) == '\x01' && ((*(uint *)(iVar3 + 5) & 2) == 0)) ||
        (((*(char *)(iVar2 + 5) == '\x03' && ((*(uint *)(iVar3 + 5) & 8) == 0)) ||
         ((*(char *)(iVar2 + 5) == '\x04' && ((*(uint *)(iVar3 + 5) & 0x10) == 0)))))))))) &&
     (local_e = FUN_009d_019b(0x1a,0x3b5,unaff_DS,0xffff,uVar5,uVar10,iVar3,uVar8,param_3,iVar2,
                              uVar7,uVar4,uVar9), local_e < -4)) {
    return local_e;
  }
  iVar6 = iVar3;
  UTARI2_0002(0xe,iVar3,uVar8);
  _local_6 = CONCAT22(uVar8,iVar6);
  if (*(char *)(iVar3 + 9) == '\x03') {
    if (*(int *)(iVar3 + 1) == 0x10) {
LAB_009d_0b46:
      if (*(char *)(iVar3 + 9) == '\x03') {
        return 2;
      }
      uVar1 = DEVAL4_02_APR_84_040c(&local_c,unaff_SS,local_a,unaff_SS,iVar6,uVar8,iVar3,uVar8);
      if (uVar1 < 0x8000) {
        return local_e;
      }
      unaff_DS = local_a._2_2_;
      uVar11 = local_a._0_2_;
      goto LAB_009d_0b96;
    }
    uVar11 = 0x39c;
    local_c = 0x19;
  }
  else {
    if (*(int *)(iVar6 + 1) + 0xe == *(int *)(iVar3 + 1)) goto LAB_009d_0b46;
    uVar11 = 0x3cf;
    local_c = 0x18;
  }
  uVar1 = 0xfffd;
LAB_009d_0b96:
  iVar2 = FUN_009d_019b(local_c,uVar11,unaff_DS,uVar1,uVar5,uVar10,iVar3,uVar8,param_3,iVar2,uVar7,
                        uVar4,uVar9);
  return iVar2;
}


// ---- FUN_009d_0ba7 @ 009d:0ba7

int FUN_009d_0ba7(undefined4 param_1,char *param_2,undefined2 param_3,undefined4 param_4,
                 undefined4 param_5)

{
  uint uVar1;
  int iVar2;
  char *pcVar3;
  char *pcVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined2 uVar9;
  int local_e;
  undefined2 local_c;
  undefined1 local_a [4];
  undefined4 local_6;
  undefined2 uVar7;
  undefined2 uVar8;
  
  local_e = 2;
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  pcVar3 = (char *)param_2;
  uVar6 = (undefined2)((ulong)param_5 >> 0x10);
  uVar7 = (undefined2)((ulong)param_4 >> 0x10);
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  if (pcVar3[9] == '\0') {
    if ((((*(uint *)(pcVar3 + 5) & 0xfffe) != 0) &&
        ((((pcVar3[3] == '\x02' && ((*(uint *)(pcVar3 + 5) & 0x204) == 0)) ||
          ((pcVar3[3] == '\x03' && ((*(uint *)(pcVar3 + 5) & 0x20) == 0)))) ||
         ((pcVar3[3] == '\a' && ((*(uint *)(pcVar3 + 5) & 0x40) == 0)))))) &&
       (local_e = FUN_009d_019b(0x1a,0x42e,unaff_DS,0xffff,(int)param_1,uVar8,pcVar3,uVar5,param_3,
                                (int)param_4,uVar7,(int)param_5,uVar6), local_e < -4)) {
      return local_e;
    }
    pcVar4 = pcVar3;
    UTARI2_0002(0xe,pcVar3,uVar5);
    local_6 = (char *)CONCAT22(uVar5,pcVar4);
    if (*(int *)(pcVar4 + 1) + 0xe == *(int *)(pcVar3 + 1)) {
      if (*local_6 == '\0') {
        uVar1 = DEVAL4_02_APR_84_040c(&local_c,unaff_SS,local_a,unaff_SS,pcVar4,uVar5,pcVar3,uVar5);
        if (uVar1 < 0x8000) {
          return local_e;
        }
        unaff_DS = local_a._2_2_;
        uVar9 = local_a._0_2_;
        goto LAB_009d_0d10;
      }
      uVar9 = 0x460;
    }
    else {
      uVar9 = 0x448;
    }
    local_c = 0x18;
  }
  else {
    uVar9 = 0x3ff;
    local_c = 0x16;
  }
  uVar1 = 0xfffd;
LAB_009d_0d10:
  iVar2 = FUN_009d_019b(local_c,uVar9,unaff_DS,uVar1,(int)param_1,uVar8,pcVar3,uVar5,param_3,
                        (int)param_4,uVar7,(int)param_5,uVar6);
  return iVar2;
}


// ---- FUN_009d_0d21 @ 009d:0d21

int FUN_009d_0d21(undefined4 param_1,uint *param_2,undefined2 param_3,undefined4 param_4,
                 undefined4 param_5)

{
  uint *puVar1;
  uint *puVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 unaff_DS;
  int local_e;
  undefined4 local_6;
  undefined2 uVar5;
  undefined2 uVar6;
  
  local_e = 2;
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  puVar1 = (uint *)param_2;
  puVar2 = puVar1;
  UTARI2_0002(0xe,puVar1,uVar3);
  local_6 = (uint *)CONCAT22(uVar3,puVar2);
  uVar4 = (undefined2)((ulong)param_5 >> 0x10);
  uVar5 = (undefined2)((ulong)param_4 >> 0x10);
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  if ((((puVar2[1] - 1) / 2 == *puVar2) ||
      (local_e = FUN_009d_019b(0x20,0x491,unaff_DS,0xfffd,(int)param_1,uVar6,puVar1,uVar3,param_3,
                               (int)param_4,uVar5,(int)param_5,uVar4), -5 < local_e)) &&
     (puVar2[1] * 0xe + *local_6 * 8 + 0x12 != *(int *)((int)puVar1 + 1))) {
    local_e = FUN_009d_019b(0x18,0x4b1,unaff_DS,0xfffd,(int)param_1,uVar6,puVar1,uVar3,param_3,
                            (int)param_4,uVar5,(int)param_5,uVar4);
  }
  return local_e;
}


// ---- FUN_009d_0de1 @ 009d:0de1

int FUN_009d_0de1(undefined4 param_1,char *param_2,undefined2 param_3,undefined4 param_4,
                 undefined4 param_5)

{
  undefined2 uVar1;
  uint uVar2;
  int iVar3;
  char *pcVar4;
  char *pcVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  int local_e;
  undefined2 local_c;
  undefined1 local_a [4];
  undefined4 local_6;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar10;
  undefined2 uVar11;
  
  local_e = 2;
  uVar8 = (undefined2)((ulong)param_4 >> 0x10);
  iVar3 = (int)param_4;
  pcVar4 = (char *)param_2;
  uVar9 = (undefined2)((ulong)param_2 >> 0x10);
  uVar5 = (undefined2)param_5;
  uVar10 = (undefined2)((ulong)param_5 >> 0x10);
  uVar6 = (undefined2)param_1;
  uVar11 = (undefined2)((ulong)param_1 >> 0x10);
  if (*(char *)(iVar3 + 5) == '\x06') {
    if ((*param_2 == '\x04') ||
       (local_e = FUN_009d_019b(0x10,0x56f,unaff_DS,0xfffe,uVar6,uVar11,pcVar4,uVar9,param_3,iVar3,
                                uVar8,uVar5,uVar10), -5 < local_e)) {
      if (pcVar4[9] != '\0') {
        local_e = FUN_009d_019b(0x15,0x55a,unaff_DS,0xfffe,uVar6,uVar11,pcVar4,uVar9,param_3,iVar3,
                                uVar8,uVar5,uVar10);
        goto LAB_009d_0f25;
      }
    }
    else {
LAB_009d_0f25:
      if (local_e < -4) {
        return local_e;
      }
    }
    pcVar7 = pcVar4;
    UTARI2_0002(0xe,pcVar4,uVar9);
    local_6 = (char *)CONCAT22(uVar9,pcVar7);
    if (*(int *)(pcVar4 + 1) == 0x21) {
      uVar2 = FUN_009d_1044(&local_c,unaff_SS,local_a,unaff_SS,pcVar7,uVar9);
LAB_009d_0f83:
      if (uVar2 < 0x8000) {
        return local_e;
      }
      unaff_DS = local_a._2_2_;
      uVar1 = local_a._0_2_;
      goto LAB_009d_0fab;
    }
LAB_009d_0f48:
    uVar1 = 0x52a;
  }
  else {
    if ((((*(uint *)(pcVar4 + 5) & 0xfffe) != 0) && ((*(uint *)(pcVar4 + 5) & 2) == 0)) &&
       (local_e = FUN_009d_019b(0x1a,0x510,unaff_DS,0xffff,uVar6,uVar11,pcVar4,uVar9,param_3,iVar3,
                                uVar8,uVar5,uVar10), local_e < -4)) {
      return local_e;
    }
    pcVar7 = pcVar4;
    UTARI2_0002(0xe,pcVar4,uVar9);
    local_6 = (char *)CONCAT22(uVar9,pcVar7);
    if (*(int *)(pcVar7 + 1) + 0xe != *(int *)(pcVar4 + 1)) goto LAB_009d_0f48;
    if (*local_6 == '\0') {
      uVar2 = DEVAL4_02_APR_84_040c(&local_c,unaff_SS,local_a,unaff_SS,pcVar7,uVar9,pcVar4,uVar9);
      goto LAB_009d_0f83;
    }
    uVar1 = 0x542;
  }
  uVar2 = 0xfffd;
  local_c = 0x18;
LAB_009d_0fab:
  iVar3 = FUN_009d_019b(local_c,uVar1,unaff_DS,uVar2,uVar6,uVar11,pcVar4,uVar9,param_3,iVar3,uVar8,
                        uVar5,uVar10);
  return iVar3;
}


// ---- FUN_009d_0fbc @ 009d:0fbc

int FUN_009d_0fbc(undefined4 param_1,char *param_2,undefined2 param_3,undefined4 param_4,
                 undefined4 param_5)

{
  char *pcVar1;
  undefined2 uVar2;
  undefined2 unaff_DS;
  int local_a;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  
  local_a = 2;
  uVar2 = (undefined2)((ulong)param_5 >> 0x10);
  uVar3 = (undefined2)((ulong)param_4 >> 0x10);
  pcVar1 = (char *)param_2;
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  if (((*param_2 == '\x04') ||
      (local_a = FUN_009d_019b(0x10,0x57f,unaff_DS,0xfffe,(int)param_1,uVar5,pcVar1,uVar4,param_3,
                               (int)param_4,uVar3,(int)param_5,uVar2), -5 < local_a)) &&
     (*(int *)(pcVar1 + 1) != 10)) {
    local_a = FUN_009d_019b(0x1d,0x58f,unaff_DS,0xfffd,(int)param_1,uVar5,pcVar1,uVar4,param_3,
                            (int)param_4,uVar3,(int)param_5,uVar2);
  }
  return local_a;
}


// ---- FUN_009d_1044 @ 009d:1044

undefined2 FUN_009d_1044(undefined2 *param_1,undefined2 *param_2,undefined4 param_3)

{
  char cVar1;
  int iVar2;
  undefined2 *puVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_DS;
  
  uVar4 = (undefined2)((ulong)param_3 >> 0x10);
  iVar2 = (int)param_3;
  cVar1 = *(char *)(iVar2 + 4);
  puVar3 = (undefined2 *)param_2;
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  if ((((cVar1 == '\0') || (cVar1 == '\x01')) || (cVar1 == '\x02')) || (cVar1 == '\x03')) {
    if (*(byte *)(iVar2 + 0xe) < 4) {
      if (*(uint *)(iVar2 + 0xf) < 0xf) {
        return 2;
      }
      *param_2 = 0x5ff;
      puVar3[1] = unaff_DS;
      *param_1 = 0x2a;
    }
    else {
      *param_2 = 0x5da;
      puVar3[1] = unaff_DS;
      *param_1 = 0x25;
    }
  }
  else {
    *param_2 = 0x5ac;
    puVar3[1] = unaff_DS;
    *param_1 = 0x2e;
  }
  return 0xffff;
}


