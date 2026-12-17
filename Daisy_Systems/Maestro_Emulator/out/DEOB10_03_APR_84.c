// ---- caseD_99 @ 019e:0002

undefined2 switchD_019e:008e::caseD_99(int *param_1,undefined2 *param_2,undefined4 param_3)

{
  undefined2 uVar1;
  
  *param_2 = 0;
  ((undefined2 *)param_2)[1] = 0;
  uVar1 = (undefined2)((ulong)param_3 >> 0x10);
  *param_1 = *(int *)((int)param_3 + 4) + -1;
  ((int *)param_1)[1] = *(int *)((int)param_3 + 6) + -1;
  return 2;
}


// ---- FUN_019e_0036 @ 019e:0036

undefined2 FUN_019e_0036(int *param_1,int *param_2,undefined4 param_3)

{
  char cVar1;
  int *piVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  int local_e;
  int local_c;
  undefined4 local_6;
  
  local_6 = (char *)CONCAT22(param_3._2_2_,(char *)((int)param_3 + 4));
  local_c = 0;
  local_e = 0;
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  piVar2 = (int *)param_2;
  *param_2 = 0;
  piVar2[1] = 0;
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  *param_1 = 0;
  do {
    ((int *)param_1)[1] = local_e;
    do {
      while( true ) {
        if (*local_6 == '\x04') {
          return 2;
        }
                    /* WARNING: Switch is manually overridden */
        switch(*local_6) {
        case '\0':
          local_c = local_c + *(int *)((char *)local_6 + 1);
          break;
        case '\x01':
          local_c = local_c - *(int *)((char *)local_6 + 1);
          break;
        case '\x02':
          local_e = local_e + *(int *)((char *)local_6 + 1);
          break;
        case '\x03':
          local_e = local_e - *(int *)((char *)local_6 + 1);
        }
        cVar1 = *local_6;
        local_6._0_2_ = (char *)local_6 + 4;
        if (*(char *)local_6 == '\x04') {
                    /* WARNING: Switch is manually overridden */
          switch(cVar1) {
          case '\0':
            local_c = local_c + -1;
            break;
          case '\x01':
            local_c = local_c + 1;
            break;
          case '\x02':
            local_e = local_e + -1;
            break;
          case '\x03':
            local_e = local_e + 1;
          }
        }
        if (local_c < *param_2) {
          *param_2 = local_c;
        }
        else if (*param_1 < local_c) {
          *param_1 = local_c;
        }
        if (piVar2[1] <= local_e) break;
        piVar2[1] = local_e;
      }
    } while (local_e <= ((int *)param_1)[1]);
  } while( true );
}


// ---- FUN_019e_0158 @ 019e:0158

undefined2 FUN_019e_0158(int *param_1,undefined2 *param_2,undefined4 param_3)

{
  undefined2 uVar1;
  
  *param_2 = 0;
  ((undefined2 *)param_2)[1] = 0;
  uVar1 = (undefined2)((ulong)param_3 >> 0x10);
  *param_1 = *(int *)((int)param_3 + 3) + -1;
  ((int *)param_1)[1] = *(int *)((int)param_3 + 5) + -1;
  return 2;
}


// ---- FUN_019e_018c @ 019e:018c

int FUN_019e_018c(int *param_1,int *param_2,undefined4 param_3)

{
  int iVar1;
  byte *pbVar2;
  int *piVar3;
  int *piVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  int iVar7;
  undefined2 unaff_SS;
  int iStack_12;
  int iStack_10;
  int iStack_e;
  int iStack_c;
  undefined4 local_a;
  undefined4 local_6;
  
  local_6 = (int *)0x0;
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  piVar3 = (int *)param_2;
  *param_2 = 0x7fff;
  piVar3[1] = 0x7fff;
  iVar1 = -0x7fff;
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  *param_1 = -0x7fff;
  do {
    ((int *)param_1)[1] = iVar1;
    do {
      iVar7 = (int)((ulong)local_6 >> 0x10);
      piVar4 = (int *)local_6;
      DEFI17_01_APR_84_0002
                (CONCAT11((char)((uint)iVar1 >> 8),0xff),piVar4,iVar7,(int)param_3,
                 (int)((ulong)param_3 >> 0x10));
      local_6 = (int *)CONCAT22(iVar7,piVar4);
      if (iVar7 == 0 && piVar4 == (int *)0x0) {
        return 2;
      }
      pbVar2 = (byte *)(piVar4 + 2);
      local_a = (byte *)CONCAT22(iVar7,pbVar2);
      if (2 < *pbVar2) {
        return -0x164;
      }
                    /* WARNING: Switch is manually overridden */
      switch(*local_a) {
      case 0:
        iVar1 = switchD_019e:008e::caseD_99(&iStack_12,unaff_SS,&iStack_e,unaff_SS,pbVar2,iVar7);
        break;
      case 1:
        iVar1 = FUN_019e_0036(&iStack_12,unaff_SS,&iStack_e,unaff_SS,pbVar2,iVar7);
        break;
      case 2:
        iVar1 = FUN_019e_0158(&iStack_12,unaff_SS,&iStack_e,unaff_SS,pbVar2,iVar7);
      }
      if (iVar1 < 0) {
        return iVar1;
      }
      iStack_e = *local_6 + iStack_e;
      iStack_c = iStack_c + ((int *)local_6)[1];
      iStack_12 = iStack_12 + *local_6;
      iVar1 = iStack_10 + ((int *)local_6)[1];
      if (iStack_e < *param_2) {
        *param_2 = iStack_e;
      }
      if (iStack_c < piVar3[1]) {
        piVar3[1] = iStack_c;
      }
      if (*param_1 < iStack_12) {
        *param_1 = iStack_12;
      }
      iStack_10 = iVar1;
    } while (iVar1 <= ((int *)param_1)[1]);
  } while( true );
}


// ---- DEOB10_03_APR_84_02ac @ 019e:02ac

undefined2 __stdcall16far
DEOB10_03_APR_84_02ac(int *param_1,int *param_2,byte *param_3,undefined4 param_4)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  int *piVar4;
  undefined2 uVar6;
  undefined2 uVar7;
  int *piVar5;
  
  if ((param_3._2_2_ == 0 && (byte *)param_3 == (byte *)0x0) || (3 < *param_3)) {
    uVar3 = 0xfe9c;
  }
  else {
    piVar4 = (int *)param_2;
    uVar3 = (undefined2)((ulong)param_2 >> 0x10);
    piVar5 = (int *)param_1;
    uVar6 = (undefined2)((ulong)param_1 >> 0x10);
                    /* WARNING: Switch is manually overridden */
    switch(*param_3) {
    case 0:
      switchD_019e:008e::caseD_99(piVar5,uVar6,piVar4,uVar3,(byte *)param_3,param_3._2_2_);
      break;
    case 1:
      FUN_019e_0036(piVar5,uVar6,piVar4,uVar3,(byte *)param_3,param_3._2_2_);
      break;
    case 2:
      FUN_019e_0158(piVar5,uVar6,piVar4,uVar3,(byte *)param_3,param_3._2_2_);
      break;
    case 3:
      FUN_019e_018c(piVar5,uVar6,piVar4,uVar3,(byte *)param_3,param_3._2_2_);
    }
    uVar7 = (undefined2)((ulong)param_4 >> 0x10);
    iVar1 = *(int *)((int)param_4 + 10);
    *param_2 = *param_2 + iVar1;
    iVar2 = *(int *)((int)param_4 + 0xc);
    piVar4[1] = piVar4[1] + iVar2;
    *param_1 = *param_1 + iVar1;
    piVar5[1] = piVar5[1] + iVar2;
    uVar3 = 2;
  }
  return uVar3;
}


// ---- DEOB10_03_APR_84_0364 @ 019e:0364

void __stdcall16far
DEOB10_03_APR_84_0364(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  undefined2 uVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  
  uVar2 = (undefined2)((ulong)param_3 >> 0x10);
  uVar3 = (undefined2)((ulong)param_4 >> 0x10);
  uVar1 = (undefined2)param_4;
  DEFI05_31_OCT_83_0002(uVar1,uVar3,(int)param_3,uVar2);
  DEOB10_03_APR_84_02ac
            ((int)param_1,(int)((ulong)param_1 >> 0x10),(int)param_2,(int)((ulong)param_2 >> 0x10),
             uVar1,uVar3,(int)param_3,uVar2);
  return;
}


