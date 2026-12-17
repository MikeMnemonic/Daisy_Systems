// ---- FUN_00a1_0002 @ 00a1:0002

undefined2
FUN_00a1_0002(undefined2 *param_1,undefined2 *param_2,undefined4 param_3,undefined4 param_4)

{
  char cVar1;
  byte bVar2;
  int iVar3;
  undefined2 *puVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  int iVar7;
  undefined2 unaff_DS;
  uint local_6;
  
  uVar5 = (undefined2)((ulong)param_3 >> 0x10);
  iVar3 = (int)param_3;
  cVar1 = *(char *)(iVar3 + 3);
  puVar4 = (undefined2 *)param_2;
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  if ((((cVar1 == '\x01') || (cVar1 == '\x02')) || (cVar1 == '\x03')) || (cVar1 == '\x04')) {
    if (*(int *)(iVar3 + 4) * *(int *)(iVar3 + 6) * 2 + 8U <= *(uint *)(iVar3 + 1)) {
      if ((*(char *)(iVar3 + 3) == '\x01') || (*(char *)(iVar3 + 3) == '\x02')) {
        local_6 = 0;
        do {
          if (*(int *)(iVar3 + 4) * *(int *)(iVar3 + 6) - 1U < local_6) break;
          bVar2 = (byte)*(undefined2 *)(iVar3 + local_6 * 2 + 8);
          if ((bVar2 < 0x20) || (0x7e < bVar2)) {
            *param_2 = 0x75;
            puVar4[1] = unaff_DS;
            *param_1 = 0x31;
            return 0xffff;
          }
          local_6 = local_6 + 1;
        } while (local_6 != 0);
      }
      iVar7 = (int)((ulong)param_4 >> 0x10);
      if ((iVar7 == 0 && (int)param_4 == 0) ||
         (((cVar1 = *(char *)((int)param_4 + 3), cVar1 != '\a' && (cVar1 != '\x02')) ||
          (*(int *)(iVar3 + 4) * *(int *)(iVar3 + 6) * 2 + 10 == *(int *)(iVar3 + 1))))) {
        return 2;
      }
    }
    *param_2 = 0;
    puVar4[1] = unaff_DS;
    *param_1 = 0x3a;
  }
  else {
    *param_2 = 0x3a;
    puVar4[1] = unaff_DS;
    *param_1 = 0x3b;
  }
  return 0xfffe;
}


// ---- FUN_00a1_010f @ 00a1:010f

undefined2 FUN_00a1_010f(undefined2 *param_1,undefined2 *param_2,char *param_3)

{
  char cVar1;
  char *pcVar2;
  undefined2 *puVar3;
  char *pcVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_DS;
  char local_d;
  undefined4 local_6;
  
  uVar5 = (undefined2)((ulong)param_3 >> 0x10);
  pcVar2 = (char *)param_3;
  cVar1 = pcVar2[3];
  puVar3 = (undefined2 *)param_2;
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  if (((cVar1 == '\0') || (cVar1 == '\x01')) || (cVar1 == '\x02')) {
    pcVar4 = pcVar2;
    UTARI2_0002(4,pcVar2,uVar5);
    local_6 = (char *)CONCAT22(uVar5,pcVar4);
    UTARI2_0002(*(int *)(pcVar2 + 1) + -1,pcVar2,uVar5);
    while ((char *)local_6 < pcVar2) {
      cVar1 = *local_6;
      if (((cVar1 != '\0') && (cVar1 != '\x01')) &&
         ((cVar1 != '\x02' && ((cVar1 != '\x03' && (cVar1 != '\x04')))))) {
        *param_2 = 0xcd;
        puVar3[1] = unaff_DS;
        *param_1 = 0x2d;
        goto LAB_00a1_01a2;
      }
      uVar5 = (undefined2)((ulong)local_6 >> 0x10);
      local_d = *local_6;
      UTARI2_0002(4,(char *)local_6,uVar5);
      local_6 = (char *)CONCAT22(uVar5,(char *)local_6);
    }
    if (local_d == '\x04') {
      uVar5 = 2;
    }
    else {
      *param_2 = 0xfa;
      puVar3[1] = unaff_DS;
      *param_1 = 0x3a;
      uVar5 = 0xffff;
    }
  }
  else {
    *param_2 = 0xa6;
    puVar3[1] = unaff_DS;
    *param_1 = 0x27;
LAB_00a1_01a2:
    uVar5 = 0xfffe;
  }
  return uVar5;
}


// ---- FUN_00a1_01ec @ 00a1:01ec

undefined2 FUN_00a1_01ec(undefined2 *param_1,undefined2 *param_2,undefined4 param_3)

{
  char cVar1;
  undefined2 uVar2;
  undefined2 unaff_DS;
  
  uVar2 = (undefined2)((ulong)param_3 >> 0x10);
  if ((((*(char *)((int)param_3 + 7) == '\x10') ||
       (cVar1 = *(char *)((int)param_3 + 7), cVar1 == '\0')) || (cVar1 == '\x01')) ||
     (cVar1 == '\x02')) {
    uVar2 = 2;
  }
  else {
    *param_2 = 0x134;
    ((undefined2 *)param_2)[1] = unaff_DS;
    *param_1 = 0x27;
    uVar2 = 0xfffe;
  }
  return uVar2;
}


// ---- FUN_00a1_0230 @ 00a1:0230

uint FUN_00a1_0230(undefined2 *param_1,undefined2 *param_2,byte *param_3,undefined4 param_4)

{
  byte bVar1;
  int iVar2;
  uint uVar3;
  byte *pbVar4;
  undefined2 *puVar5;
  byte *pbVar6;
  byte *pbVar7;
  undefined2 *puVar8;
  int iVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 unaff_DS;
  int local_c;
  undefined4 local_a;
  byte *local_6;
  int iStack_4;
  
  local_c = 0;
  iVar9 = (int)((ulong)param_3 >> 0x10);
  pbVar4 = (byte *)param_3;
  local_6 = pbVar4;
  DEFI17_01_APR_84_0002(0xff,0,0,pbVar4,iVar9);
  puVar5 = (undefined2 *)param_2;
  uVar10 = (undefined2)((ulong)param_2 >> 0x10);
  pbVar7 = local_6;
  iStack_4 = iVar9;
  if (iVar9 == 0 && local_6 == (byte *)0x0) {
    *param_2 = 0x15b;
    puVar5[1] = unaff_DS;
    *param_1 = 0x3a;
  }
  else {
    do {
      do {
        iVar2 = iStack_4;
        pbVar6 = local_6;
        if (iStack_4 == 0 && local_6 == (byte *)0x0) {
          return 2;
        }
        UTARI2_0002(4,local_6,iStack_4);
        local_a = (byte *)CONCAT22(iStack_4,pbVar7);
        local_c = local_c + *(int *)(pbVar7 + 1);
        if (2 < *pbVar7) {
          *param_2 = 0x195;
          puVar5[1] = unaff_DS;
          *param_1 = 0x38;
          return 0xfffd;
        }
        puVar8 = (undefined2 *)param_1;
        uVar11 = (undefined2)((ulong)param_1 >> 0x10);
                    /* WARNING: Switch is manually overridden */
        switch(*local_a) {
        case 0:
          uVar3 = FUN_00a1_0002(puVar8,uVar11,puVar5,uVar10,pbVar7,iStack_4,(int)param_4,
                                (int)((ulong)param_4 >> 0x10));
          break;
        case 1:
          uVar3 = FUN_00a1_010f(puVar8,uVar11,puVar5,uVar10,pbVar7,iStack_4);
          break;
        case 2:
          uVar3 = FUN_00a1_01ec(puVar8,uVar11,puVar5,uVar10,pbVar7,iStack_4);
        }
        if (0x7fff < uVar3) {
          return uVar3;
        }
        DEFI17_01_APR_84_0002(0xff,local_6,iStack_4,pbVar4,iVar9);
        pbVar7 = local_6;
      } while (iStack_4 != 0 || local_6 != (byte *)0x0);
      local_6 = (byte *)0x0;
      iStack_4 = 0;
      UTARI2_0002(*(undefined2 *)(pbVar6 + 5),pbVar6,iVar2);
      bVar1 = pbVar6[4];
      if (local_c + 8 != *(int *)(pbVar4 + 1)) {
        if (bVar1 == 5) {
          *param_2 = 0x23d;
          puVar5[1] = unaff_DS;
          *param_1 = 0x3c;
          return 0xfffd;
        }
        if (((bVar1 != 0) && (bVar1 != 1)) && (bVar1 != 2)) {
          *param_2 = 0x204;
          puVar5[1] = unaff_DS;
          *param_1 = 0x39;
          return 0xfffd;
        }
        *param_2 = 0x279;
        puVar5[1] = unaff_DS;
        *param_1 = 0x32;
        return 0xfffd;
      }
      pbVar7 = pbVar4;
    } while (bVar1 == 5);
    *param_2 = 0x1cd;
    puVar5[1] = unaff_DS;
    *param_1 = 0x37;
  }
  return 0xfffd;
}


// ---- DEVAL4_02_APR_84_040c @ 00a1:040c

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far
DEVAL4_02_APR_84_040c(undefined2 *param_1,undefined2 *param_2,byte *param_3,undefined4 param_4)

{
  undefined2 uVar1;
  undefined2 *puVar2;
  undefined2 *puVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  
  uVar1 = _caseD_3f;
  puVar2 = (undefined2 *)param_2;
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  if (param_3._2_2_ == 0 && (byte *)param_3 == (byte *)0x0) {
    *param_2 = 0x2ab;
    puVar2[1] = uVar1;
    *param_1 = 0xe;
  }
  else {
    if (*param_3 < 4) {
      uVar1 = (undefined2)((ulong)param_4 >> 0x10);
      puVar3 = (undefined2 *)param_1;
      uVar5 = (undefined2)((ulong)param_1 >> 0x10);
                    /* WARNING: Switch is manually overridden */
      switch(*param_3) {
      case 0:
        uVar1 = FUN_00a1_0002(puVar3,uVar5,puVar2,uVar4,(byte *)param_3,param_3._2_2_,(int)param_4,
                              uVar1);
        return uVar1;
      case 1:
        uVar1 = FUN_00a1_010f(puVar3,uVar5,puVar2,uVar4,(byte *)param_3,param_3._2_2_);
        return uVar1;
      case 2:
        uVar1 = FUN_00a1_01ec(puVar3,uVar5,puVar2,uVar4,(byte *)param_3,param_3._2_2_);
        return uVar1;
      case 3:
        uVar1 = FUN_00a1_0230(puVar3,uVar5,puVar2,uVar4,(byte *)param_3,param_3._2_2_,(int)param_4,
                              uVar1);
        return uVar1;
      }
    }
    *param_2 = 0x2b9;
    puVar2[1] = uVar1;
    *param_1 = 0x1a;
  }
  return 0xfffd;
}


