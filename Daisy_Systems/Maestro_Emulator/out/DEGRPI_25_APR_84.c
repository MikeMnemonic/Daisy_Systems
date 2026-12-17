// ---- FUN_0039_0002 @ 0039:0002

undefined2 FUN_0039_0002(undefined4 param_1,undefined4 param_2)

{
  undefined4 uVar1;
  uint in_AX;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_2 >> 0x10);
  DEPRMP_09_MAY_84_043f(in_AX & 0xff00,(int)param_2,uVar2);
  uVar1 = *(undefined4 *)((int)param_1 + 0x56);
  DEDR05_06_JAN_84_0002(0,(int)uVar1,(int)((ulong)uVar1 >> 0x10),0,0,(int)param_2,uVar2);
  return 2;
}


// ---- FUN_0039_0036 @ 0039:0036

int FUN_0039_0036(undefined4 param_1,undefined1 *param_2,undefined2 *param_3,undefined4 param_4)

{
  undefined4 uVar1;
  char cVar2;
  int iVar3;
  undefined2 *puVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  undefined1 local_a [4];
  int local_6;
  undefined2 uStack_4;
  
  uVar5 = (undefined2)((ulong)param_4 >> 0x10);
  uVar1 = *(undefined4 *)((int)param_4 + 2);
  uStack_4 = (undefined2)((ulong)uVar1 >> 0x10);
  local_6 = (int)uVar1;
  *param_2 = 1;
  iVar3 = DEFI22_08_MAY_84_0267
                    (CONCAT11((char)((uint)local_a >> 8),0xff),local_a,unaff_SS,(int)param_1,
                     (int)((ulong)param_1 >> 0x10),0,0,*(undefined2 *)(local_6 + 0x28),
                     local_6 + 0x20,uStack_4,(int)param_4,uVar5);
  if ((iVar3 < 2) && (*param_2 = 2, *(char *)(local_6 + 0x28) == '\0')) {
    uVar5 = (undefined2)((ulong)param_3 >> 0x10);
    puVar4 = (undefined2 *)param_3;
    cVar2 = DEFI20_14_JUL_83_0002
                      (*(undefined2 *)(local_6 + 0x22),*(undefined2 *)(local_6 + 0x20),puVar4[3],
                       puVar4[2],puVar4[1],*param_3);
    if (cVar2 == -1) {
      *param_2 = 3;
    }
    else {
      *param_2 = 4;
    }
    iVar3 = 2;
  }
  return iVar3;
}


// ---- FUN_0039_00da @ 0039:00da

undefined2 FUN_0039_00da(void)

{
  return 2;
}


// ---- FUN_0039_00e7 @ 0039:00e7

int FUN_0039_00e7(undefined1 *param_1,undefined2 param_2,undefined4 param_3,undefined4 param_4)

{
  char cVar1;
  int iVar2;
  undefined2 uVar3;
  int local_6;
  
  *param_1 = 0;
  local_6 = 2;
  uVar3 = (undefined2)((ulong)param_3 >> 0x10);
  iVar2 = (int)param_3;
  if (*(char *)(iVar2 + 5) == '\0') {
    local_6 = -0x1a1;
  }
  else {
    cVar1 = *(char *)(iVar2 + 6);
    if (((cVar1 == '\x02') || (cVar1 == '\x01')) || (cVar1 == '\x03')) {
      local_6 = FUN_0039_042e(param_2,iVar2,uVar3);
    }
    else {
      if (((char)param_2 == '\x02') || ((char)param_2 == '\x04')) {
        *(undefined1 *)(iVar2 + 4) = 1;
      }
      else if (((char)param_2 == '\x03') || ((char)param_2 == '\x01')) {
        *(undefined1 *)(iVar2 + 4) = 0xfe;
      }
      *(undefined1 *)(iVar2 + 5) = 0;
      if (*(char *)(iVar2 + 4) != '\x01') {
        *param_1 = 0xff;
        local_6 = DETB10_12_JUL_83_0002((int)param_4,(int)((ulong)param_4 >> 0x10));
        if (local_6 < 0) {
          return local_6;
        }
      }
      if ((char)param_2 == '\x04') {
        local_6 = 2;
      }
    }
  }
  return local_6;
}


// ---- FUN_0039_0191 @ 0039:0191

uint FUN_0039_0191(char *param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4)

{
  char cVar1;
  undefined1 extraout_AH;
  undefined1 extraout_AH_00;
  undefined1 extraout_AH_01;
  byte bVar2;
  undefined2 *puVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  undefined1 local_9;
  uint local_8;
  undefined2 *local_6;
  undefined2 uVar6;
  
  local_8 = DETB04_12_MAR_84_0002
                      (&param_2,unaff_SS,&local_6,unaff_SS,(int)param_3,
                       (int)((ulong)param_3 >> 0x10));
  if (local_8 < 0x8000) {
    puVar3 = (undefined2 *)local_6;
    uVar4 = (undefined2)((ulong)local_6 >> 0x10);
    if (local_8 == 5) {
      *local_6 = (int)param_2;
      puVar3[1] = (int)((ulong)param_2 >> 0x10);
      *(undefined1 *)(puVar3 + 2) = 0xfe;
      *(undefined1 *)(puVar3 + 3) = 0;
    }
    *(undefined1 *)((int)puVar3 + 5) = 1;
    cVar1 = *(char *)(puVar3 + 3);
    if (((cVar1 == '\x02') || (cVar1 == '\x01')) || (cVar1 == '\x03')) {
      local_8 = FUN_0039_00da((int)param_4,(int)((ulong)param_4 >> 0x10));
    }
    else {
      DEFR14_24_APR_84_0060(0,1,&param_2,unaff_SS);
      if (*param_1 == '\x01') {
        uVar4 = (undefined2)((ulong)local_6 >> 0x10);
        puVar3 = (undefined2 *)local_6;
        bVar2 = ~*(byte *)(puVar3 + 2);
        *(byte *)(puVar3 + 2) = bVar2;
        *(byte *)((int)puVar3 + 5) = bVar2;
        uVar5 = (undefined2)((ulong)param_4 >> 0x10);
        uVar6 = (undefined2)((ulong)param_3 >> 0x10);
        if (bVar2 == 1) {
          local_8 = FUN_0039_00e7(&local_9,unaff_SS,CONCAT11(extraout_AH,2),puVar3,uVar4,
                                  (int)param_3,uVar6,(int)param_4,uVar5);
          DEFR14_24_APR_84_0060(0x2000,1,&param_2,unaff_SS);
          local_8 = DEIDSH_17_JAN_84_04af
                              (&param_2,unaff_SS,1,0x7ffe,CONCAT11(extraout_AH_00,1),(int)param_4,
                               (int)((ulong)param_4 >> 0x10));
        }
        else {
          local_8 = FUN_0039_00e7(&local_9,unaff_SS,CONCAT11(extraout_AH,3),puVar3,uVar4,
                                  (int)param_3,uVar6,(int)param_4,uVar5);
          local_8 = DEIDSH_17_JAN_84_05c3
                              (&param_2,unaff_SS,1,0x7ffe,1,(int)param_4,
                               (int)((ulong)param_4 >> 0x10));
        }
        *param_1 = '\0';
      }
      else {
        DEFR14_24_APR_84_0060(0x6000,1,&param_2,unaff_SS);
        local_8 = DEIDSH_17_JAN_84_04af
                            (&param_2,unaff_SS,1,0x7ffe,CONCAT11(extraout_AH_01,1),(int)param_4,
                             (int)((ulong)param_4 >> 0x10));
      }
    }
  }
  return local_8;
}


// ---- FUN_0039_02f2 @ 0039:02f2

void FUN_0039_02f2(char param_1,undefined4 param_2,undefined4 param_3)

{
  undefined2 uVar1;
  uint uVar2;
  undefined1 extraout_AH;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined2 *puVar6;
  undefined2 uVar7;
  int iVar8;
  undefined2 unaff_SS;
  bool bVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  uint local_16;
  undefined2 *local_10;
  int local_c;
  undefined2 local_a;
  undefined1 local_8 [2];
  int local_6;
  int iStack_4;
  
  uVar7 = (undefined2)((ulong)param_2 >> 0x10);
  iVar3 = (int)param_2;
  local_a = (undefined2)((ulong)*(undefined4 *)(iVar3 + 0x46) >> 0x10);
  local_c = (int)*(undefined4 *)(iVar3 + 0x46);
  uVar1 = *(undefined2 *)(local_c + 8);
  uVar11 = 0;
  uVar10 = 0;
  do {
    iVar8 = (int)((ulong)param_3 >> 0x10);
    iVar4 = (int)param_3;
    iVar5 = iVar4;
    DEFI10_14_MAY_84_0002
              (CONCAT11((char)((uint)local_8 >> 8),0xff),iVar4,iVar8,local_8,unaff_SS,uVar10,uVar11)
    ;
    _local_6 = CONCAT22(iVar8,iVar5);
    if (iVar8 == 0 && iVar5 == 0) {
      DEGRPU_11_APR_84_0511(uVar1,1,0x6000,iVar3,uVar7,iVar4,iVar8);
      return;
    }
    uVar2 = DEFI26_18_FEB_84_069e
                      (CONCAT11((char)((uint)(iVar3 + 0x1e) >> 8),1),iVar3 + 0x1e,uVar7,iVar5,iVar8,
                       iVar4,iVar8);
    if (-1 < (int)uVar2) {
      if ((uVar2 != 1) || (param_1 != '\x03')) {
        bVar9 = uVar2 == 2;
        do {
          if (!bVar9) goto LAB_0039_03c6;
          bVar9 = param_1 == '\x04';
        } while (!bVar9);
      }
      uVar2 = DETB04_12_MAR_84_00a6
                        (uVar1,&local_6,unaff_SS,&local_10,unaff_SS,
                         (int)*(undefined4 *)(iVar3 + 0x46),
                         (int)((ulong)*(undefined4 *)(iVar3 + 0x46) >> 0x10));
      local_16 = uVar2;
    }
    if (0x7fff < uVar2) {
      return;
    }
    if ((local_16 == 5) || (local_16 == 2)) {
      uVar10 = (undefined2)((ulong)local_10 >> 0x10);
      puVar6 = (undefined2 *)local_10;
      *local_10 = (int)_local_6;
      puVar6[1] = (int)((ulong)_local_6 >> 0x10);
      *(undefined1 *)(puVar6 + 2) = 0xfe;
      *(undefined1 *)((int)puVar6 + 5) = 1;
      *(undefined1 *)(puVar6 + 3) = 0;
    }
    bVar9 = local_16 == 2;
LAB_0039_03c6:
    if (bVar9) {
      DEFR14_24_APR_84_0060(0x6000,1,&local_6,unaff_SS);
      local_16 = DEIDSH_17_JAN_84_04af
                           (&local_6,unaff_SS,1,0x7ffe,CONCAT11(extraout_AH,1),iVar4,iVar8);
    }
    uVar11 = (undefined2)((ulong)_local_6 >> 0x10);
    uVar10 = (undefined2)_local_6;
  } while( true );
}


// ---- FUN_0039_0421 @ 0039:0421

undefined2 FUN_0039_0421(void)

{
  return 2;
}


// ---- FUN_0039_042e @ 0039:042e

undefined2 FUN_0039_042e(void)

{
  return 2;
}


// ---- FUN_0039_043b @ 0039:043b

uint FUN_0039_043b(undefined2 param_1,undefined4 param_2,undefined4 param_3)

{
  undefined1 extraout_AH;
  undefined2 uVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  undefined1 uVar4;
  undefined1 local_27;
  uint local_26;
  uint local_24;
  undefined4 local_22;
  undefined1 local_1e [8];
  undefined2 local_16;
  undefined4 *local_a;
  undefined4 local_6;
  
  local_26 = DETB02_12_JUL_83_0002(2000,100,100,4,4,local_1e,unaff_SS);
  if (0x7fff < local_26) {
    return local_26;
  }
  uVar1 = (undefined2)((ulong)param_2 >> 0x10);
  *(undefined1 *)((int)param_2 + 1) = 0;
  local_6 = *(undefined4 *)((int)param_2 + 0x46);
  DETB08_12_JUL_83_0002((int)local_6,(int)((ulong)local_6 >> 0x10));
  do {
    local_26 = DETB07_12_JUL_83_0002(&local_a,unaff_SS,(int)local_6,(int)((ulong)local_6 >> 0x10));
    do {
      uVar1 = (undefined2)param_3;
      uVar2 = (undefined2)((ulong)param_3 >> 0x10);
      if (((int)local_26 < 0) || (local_26 == 3)) {
        if (-1 < (int)local_26) {
          DEFR14_24_APR_84_0060(0,local_16,(int)local_1e._0_4_,SUB42(local_1e._0_4_,2));
          local_26 = DEIDSH_17_JAN_84_05c3
                               ((int)local_1e._0_4_,SUB42(local_1e._0_4_,2),local_16,0x7ffe,
                                CONCAT11(extraout_AH,1),uVar1,uVar2);
        }
        local_24 = DETB03_12_JUL_83_0002(local_1e,unaff_SS);
        if (local_24 < 0x8000) {
          return local_26;
        }
        DEHK07_31_OCT_83_0002(local_24,uVar1,uVar2);
        return local_26;
      }
      local_22 = *local_a;
      uVar3 = (undefined2)((ulong)local_a >> 0x10);
      uVar4 = 0;
      if (*(char *)((int)(undefined4 *)local_a + 5) != '\0') {
        local_26 = FUN_0039_00e7(&local_27,unaff_SS,param_1,(undefined4 *)local_a,uVar3,(int)local_6
                                 ,(int)((ulong)local_6 >> 0x10),uVar1,uVar2);
      }
      if ((((CONCAT11(uVar4,local_27) >> 1 | CONCAT11(uVar4,local_27) << 8) & 0x100) != 0) &&
         (local_26 = DETB12_12_JUL_83_0002(&local_a,unaff_SS,local_1e,unaff_SS), local_26 == 5)) {
        *(int *)local_a = (int)local_22;
        *(undefined2 *)((int)(undefined4 *)local_a + 2) = (int)((ulong)local_22 >> 0x10);
      }
    } while ((int)local_26 < 0);
  } while( true );
}


// ---- FUN_0039_055e @ 0039:055e

undefined2 FUN_0039_055e(undefined4 param_1,undefined4 param_2)

{
  char *pcVar1;
  char *pcVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  char *pcVar8;
  char *pcVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined2 unaff_DS;
  undefined1 uVar13;
  bool bVar14;
  undefined2 local_10;
  
  uVar13 = &stack0x0000 == (undefined1 *)0x10;
  local_10 = 2;
  uVar10 = (undefined2)((ulong)param_2 >> 0x10);
  uVar3 = *(undefined4 *)((int)param_2 + 0x24);
  uVar11 = (undefined2)((ulong)uVar3 >> 0x10);
  iVar4 = (int)uVar3;
  DEHK08_12_JUL_83_0002(iVar4,uVar11);
  pcVar8 = (char *)(iVar4 + *(int *)(iVar4 + 6) + 8);
  pcVar9 = (char *)0x0;
  iVar5 = 1;
  do {
    iVar6 = iVar5;
    iVar5 = iVar6;
    if (iVar6 == 0) goto LAB_0039_059e;
    do {
      if (iVar5 == 0) break;
      iVar5 = iVar5 + -1;
      pcVar2 = pcVar9;
      pcVar9 = pcVar9 + 1;
      pcVar1 = pcVar8;
      pcVar8 = pcVar8 + 1;
      uVar13 = *pcVar1 == *pcVar2;
    } while ((bool)uVar13);
  } while ((bool)uVar13);
  iVar6 = iVar6 - iVar5;
LAB_0039_059e:
  bVar14 = iVar6 == 0;
  if (bVar14) {
    local_10 = 0xfdc1;
  }
  else {
    pcVar8 = (char *)(iVar4 + *(int *)(iVar4 + 6) + 8);
    pcVar9 = (char *)0x1;
    iVar5 = 1;
    do {
      iVar6 = iVar5;
      iVar5 = iVar6;
      if (iVar6 == 0) goto LAB_0039_05cc;
      do {
        if (iVar5 == 0) break;
        iVar5 = iVar5 + -1;
        pcVar2 = pcVar9;
        pcVar9 = pcVar9 + 1;
        pcVar1 = pcVar8;
        pcVar8 = pcVar8 + 1;
        bVar14 = *pcVar1 == *pcVar2;
      } while (bVar14);
    } while (bVar14);
    iVar6 = iVar6 - iVar5;
LAB_0039_05cc:
    bVar14 = iVar6 == 0;
    iVar5 = (int)param_1;
    uVar12 = (undefined2)((ulong)param_1 >> 0x10);
    if (bVar14) {
      local_10 = FUN_0039_06d7(iVar5,uVar12,(int)param_2,uVar10);
    }
    else {
      pcVar8 = (char *)(iVar4 + *(int *)(iVar4 + 6) + 8);
      pcVar9 = (char *)0x2;
      iVar6 = 1;
      do {
        iVar7 = iVar6;
        iVar6 = iVar7;
        if (iVar7 == 0) goto LAB_0039_0606;
        do {
          if (iVar6 == 0) break;
          iVar6 = iVar6 + -1;
          pcVar2 = pcVar9;
          pcVar9 = pcVar9 + 1;
          pcVar1 = pcVar8;
          pcVar8 = pcVar8 + 1;
          bVar14 = *pcVar1 == *pcVar2;
        } while (bVar14);
      } while (bVar14);
      iVar7 = iVar7 - iVar6;
LAB_0039_0606:
      bVar14 = iVar7 == 0;
      if (bVar14) {
        *(uint *)(iVar5 + 0x14) = *(uint *)(iVar5 + 0x14) & 0xbfff;
      }
      else {
        pcVar8 = (char *)(iVar4 + *(int *)(iVar4 + 6) + 8);
        pcVar9 = (char *)0x3;
        iVar6 = 1;
        do {
          iVar7 = iVar6;
          iVar6 = iVar7;
          if (iVar7 == 0) goto LAB_0039_0639;
          do {
            if (iVar6 == 0) break;
            iVar6 = iVar6 + -1;
            pcVar2 = pcVar9;
            pcVar9 = pcVar9 + 1;
            pcVar1 = pcVar8;
            pcVar8 = pcVar8 + 1;
            bVar14 = *pcVar1 == *pcVar2;
          } while (bVar14);
        } while (bVar14);
        iVar7 = iVar7 - iVar6;
LAB_0039_0639:
        bVar14 = iVar7 == 0;
        if (bVar14) {
          *(uint *)(iVar5 + 0x14) = *(uint *)(iVar5 + 0x14) | 0x4000;
        }
        else {
          pcVar8 = (char *)(iVar4 + *(int *)(iVar4 + 6) + 8);
          pcVar9 = (char *)0x4;
          iVar5 = 1;
          do {
            iVar6 = iVar5;
            iVar5 = iVar6;
            if (iVar6 == 0) goto LAB_0039_066d;
            do {
              if (iVar5 == 0) break;
              iVar5 = iVar5 + -1;
              pcVar2 = pcVar9;
              pcVar9 = pcVar9 + 1;
              pcVar1 = pcVar8;
              pcVar8 = pcVar8 + 1;
              bVar14 = *pcVar1 == *pcVar2;
            } while (bVar14);
          } while (bVar14);
          iVar6 = iVar6 - iVar5;
LAB_0039_066d:
          bVar14 = iVar6 == 0;
          if (!bVar14) {
            pcVar8 = (char *)(iVar4 + *(int *)(iVar4 + 6) + 8);
            pcVar9 = (char *)0x5;
            iVar5 = 1;
            do {
              iVar6 = iVar5;
              iVar5 = iVar6;
              if (iVar6 == 0) goto LAB_0039_0695;
              do {
                if (iVar5 == 0) break;
                iVar5 = iVar5 + -1;
                pcVar2 = pcVar9;
                pcVar9 = pcVar9 + 1;
                pcVar1 = pcVar8;
                pcVar8 = pcVar8 + 1;
                bVar14 = *pcVar1 == *pcVar2;
              } while (bVar14);
            } while (bVar14);
            iVar6 = iVar6 - iVar5;
LAB_0039_0695:
            bVar14 = iVar6 == 0;
            if (!bVar14) {
              pcVar8 = (char *)(iVar4 + *(int *)(iVar4 + 6) + 8);
              pcVar9 = (char *)0x6;
              iVar5 = 1;
              do {
                iVar4 = iVar5;
                iVar5 = iVar4;
                if (iVar4 == 0) goto LAB_0039_06bd;
                do {
                  if (iVar5 == 0) break;
                  iVar5 = iVar5 + -1;
                  pcVar2 = pcVar9;
                  pcVar9 = pcVar9 + 1;
                  pcVar1 = pcVar8;
                  pcVar8 = pcVar8 + 1;
                  bVar14 = *pcVar1 == *pcVar2;
                } while (bVar14);
              } while (bVar14);
              iVar4 = iVar4 - iVar5;
LAB_0039_06bd:
              if (iVar4 != 0) {
                return 0xfebe;
              }
            }
          }
          local_10 = 0xfeba;
        }
      }
    }
  }
  return local_10;
}


// ---- FUN_0039_06d7 @ 0039:06d7

undefined2 FUN_0039_06d7(char *param_1,undefined4 param_2)

{
  undefined4 uVar1;
  uint uVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined1 local_a [2];
  undefined4 local_8;
  
  local_8 = *(undefined4 *)((int)param_2 + 2);
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  if ((*param_1 == '\x01') && (((char *)param_1)[1] != '\0')) {
    ((char *)param_1)[3] = '\x03';
    uVar1 = *(undefined4 *)((int)local_8 + 0x6a);
    uVar2 = GIOL_002d(7,unaff_DS,local_a,unaff_SS,0xe,(int)uVar1,(int)((ulong)uVar1 >> 0x10));
    if (uVar2 < 0x8000) {
      uVar3 = 2;
    }
    else {
      uVar3 = 0xfeb2;
    }
  }
  else {
    uVar3 = 0xfe70;
  }
  return uVar3;
}


// ---- FUN_0039_0736 @ 0039:0736

int FUN_0039_0736(undefined4 param_1,undefined4 param_2)

{
  int iVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined4 local_e;
  undefined4 local_a;
  undefined4 local_6;
  
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  iVar1 = (int)param_2;
  uVar5 = (undefined2)((ulong)*(undefined4 *)(iVar1 + 2) >> 0x10);
  iVar2 = (int)*(undefined4 *)(iVar1 + 2);
  local_e = (undefined2 *)CONCAT22(uVar5,(undefined2 *)(iVar2 + 0x18));
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  local_6 = (undefined2 *)CONCAT22(uVar6,(undefined2 *)(iVar3 + 0x1e));
  local_a = (undefined2 *)CONCAT22(uVar6,(undefined2 *)(iVar3 + 0x3a));
  DEHK05_12_JUL_83_0002(iVar3 + 0x40,uVar6,(undefined2 *)(iVar3 + 0x3a),uVar6,*local_e,*local_6);
  DEHK05_12_JUL_83_0002
            (iVar3 + 0x3e,uVar6,iVar3 + 0x3c,uVar6,*(undefined2 *)(iVar2 + 0x1a),
             *(undefined2 *)(iVar3 + 0x20));
  iVar2 = DEHK06_17_FEB_84_004e
                    (*(undefined2 *)(iVar3 + 0x40),*(undefined2 *)(iVar3 + 0x3e),
                     *(undefined2 *)(iVar3 + 0x3c),*local_a,iVar1,uVar4);
  if (-1 < iVar2) {
    if ((*(uint *)(iVar3 + 0x40) < 2) || (*(uint *)(iVar3 + 0x3e) < 2)) {
      iVar2 = -0x132;
    }
    else {
      *local_6 = *local_a;
      *(undefined2 *)(iVar3 + 0x20) = *(undefined2 *)(iVar3 + 0x3c);
      *(undefined2 *)(iVar3 + 0x24) = *(undefined2 *)(iVar3 + 0x40);
      *(undefined2 *)(iVar3 + 0x22) = *(undefined2 *)(iVar3 + 0x3e);
      iVar2 = FUN_0039_0002(iVar3,uVar6,iVar1,uVar4);
      if (-1 < iVar2) {
        DEOB03_12_JUL_83_0002
                  ((int)*(undefined4 *)(iVar3 + 0x56),
                   (int)((ulong)*(undefined4 *)(iVar3 + 0x56) >> 0x10),0x6000,0,
                   (undefined2 *)(iVar3 + 0x1e),uVar6);
        iVar2 = DEDR10_06_JAN_84_00b5(1,iVar3 + 0x56,uVar6,iVar1,uVar4);
      }
    }
  }
  return iVar2;
}


// ---- FUN_0039_0867 @ 0039:0867

void FUN_0039_0867(undefined4 param_1,undefined4 param_2)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined4 local_e;
  undefined4 local_6;
  
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  iVar3 = (int)param_2;
  uVar6 = (undefined2)((ulong)*(undefined4 *)(iVar3 + 2) >> 0x10);
  iVar1 = (int)*(undefined4 *)(iVar3 + 2);
  local_e = (undefined2 *)CONCAT22(uVar6,(undefined2 *)(iVar1 + 0x1c));
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  local_6 = (undefined2 *)CONCAT22(uVar7,(undefined2 *)(iVar4 + 0x1e));
  iVar2 = DEHK06_17_FEB_84_004e
                    (*(undefined2 *)(iVar4 + 0x24),*(undefined2 *)(iVar4 + 0x22),
                     *(undefined2 *)(iVar1 + 0x1e),*local_e,iVar3,uVar5);
  if (-1 < iVar2) {
    *local_6 = *local_e;
    *(undefined2 *)(iVar4 + 0x20) = *(undefined2 *)(iVar1 + 0x1e);
    iVar1 = FUN_0039_0002(iVar4,uVar7,iVar3,uVar5);
    if (-1 < iVar1) {
      DEOB03_12_JUL_83_0002
                ((int)*(undefined4 *)(iVar4 + 0x56),
                 (int)((ulong)*(undefined4 *)(iVar4 + 0x56) >> 0x10),0x6000,0,
                 (undefined2 *)(iVar4 + 0x1e),uVar7);
      DEDR10_06_JAN_84_00b5(1,iVar4 + 0x56,uVar7,iVar3,uVar5);
    }
  }
  return;
}


// ---- FUN_0039_092c @ 0039:092c

int FUN_0039_092c(undefined4 param_1,undefined4 param_2)

{
  int iVar1;
  int in_CX;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  int local_4;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  local_4 = in_CX;
  DETB14_12_JUL_83_0002
            (&local_4,unaff_SS,(int)*(undefined4 *)(iVar2 + 0x46),
             (int)((ulong)*(undefined4 *)(iVar2 + 0x46) >> 0x10));
  if ((local_4 != 0) || ((*(byte *)(iVar2 + 5) & 1) != 0)) {
    if ((local_4 != 0) && ((*(byte *)(iVar2 + 5) & 1) != 0)) {
      return -0x267;
    }
    uVar4 = (undefined2)((ulong)param_2 >> 0x10);
    iVar1 = FUN_0039_0002(iVar2,uVar3,(int)param_2,uVar4);
    if (iVar1 < 0) {
      return iVar1;
    }
    if ((*(char *)(iVar2 + 1) != '\0') &&
       (iVar1 = FUN_0039_043b(4,iVar2,uVar3,(int)param_2,uVar4), iVar1 < 0)) {
      return iVar1;
    }
    DETB14_12_JUL_83_0002
              (&local_4,unaff_SS,(int)*(undefined4 *)(iVar2 + 0x46),
               (int)((ulong)*(undefined4 *)(iVar2 + 0x46) >> 0x10));
    if ((local_4 != 0) || ((*(byte *)(iVar2 + 5) & 1) != 0)) {
      return 2;
    }
  }
  return -0x24e;
}


// ---- FUN_0039_09d4 @ 0039:09d4

undefined2 FUN_0039_09d4(undefined4 param_1,undefined4 param_2)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  if (*(char *)(iVar2 + 1) == '\0') {
    SYSL_0000();
    uVar1 = 0xfe70;
  }
  else {
    uVar4 = (undefined2)((ulong)param_2 >> 0x10);
    uVar1 = FUN_0039_043b(*(undefined2 *)(iVar2 + 3),iVar2,uVar3,(int)param_2,uVar4);
    DEGRPU_11_APR_84_060e(1,0x2000,iVar2,uVar3,(int)param_2,uVar4);
  }
  return uVar1;
}


// ---- FUN_0039_0a26 @ 0039:0a26

uint FUN_0039_0a26(undefined4 param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  undefined1 *puVar7;
  undefined1 *puVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 uVar11;
  undefined2 unaff_SS;
  undefined1 local_13 [5];
  undefined1 local_e [4];
  undefined4 local_a;
  undefined4 local_6;
  
  uVar9 = (undefined2)((ulong)param_2 >> 0x10);
  iVar5 = (int)param_2;
  uVar10 = (undefined2)((ulong)param_1 >> 0x10);
  iVar6 = (int)param_1;
  uVar3 = FUN_0039_0036(local_e,unaff_SS,local_13,unaff_SS,iVar6 + 0x1e,uVar10,iVar5,uVar9);
  local_13._1_2_ = uVar3;
  if (-1 < (int)uVar3) {
    uVar3 = FUN_0039_0002(iVar6,uVar10,iVar5,uVar9);
    local_13._1_2_ = uVar3;
  }
  if (0x7fff < uVar3) {
    return uVar3;
  }
  if (*(char *)(iVar6 + 1) != '\0') {
    iVar4 = FUN_0039_043b(1,iVar6,uVar10,iVar5,uVar9);
    local_13._1_2_ = iVar4;
    if (iVar4 < 0) goto LAB_0039_0aee;
  }
  if (local_13[0] == '\x01') {
    iVar4 = FUN_0039_0191(local_13,unaff_SS,local_e._0_2_,local_e._2_2_,
                          (int)*(undefined4 *)(iVar6 + 0x46),
                          (int)((ulong)*(undefined4 *)(iVar6 + 0x46) >> 0x10),iVar5,uVar9);
  }
  else if (local_13[0] == '\x02') {
    iVar4 = FUN_0039_0421((int)*(undefined4 *)(iVar6 + 0x46),
                          (int)((ulong)*(undefined4 *)(iVar6 + 0x46) >> 0x10),iVar5,uVar9);
  }
  else {
    if ((local_13[0] != '\x03') && (local_13[0] != '\x04')) {
      local_13._1_2_ = 0xfe6e;
      goto LAB_0039_0aee;
    }
    iVar4 = FUN_0039_02f2(local_13._0_2_,iVar6,uVar10,iVar5,uVar9);
  }
  local_13._1_2_ = iVar4;
  if (-1 < iVar4) {
    local_a = *(undefined4 *)(iVar5 + 2);
    uVar11 = (undefined2)((ulong)local_a >> 0x10);
    iVar4 = (int)local_a;
    *(undefined1 *)(iVar6 + 1) = local_13[0];
    *(undefined1 *)(iVar6 + 3) = 2;
    *(undefined2 *)(iVar6 + 0x1a) = *(undefined2 *)(iVar4 + 0x20);
    *(undefined2 *)(iVar6 + 0x1c) = *(undefined2 *)(iVar4 + 0x22);
    *(undefined1 *)(iVar6 + 2) = *(undefined1 *)(iVar4 + 0x28);
    *(undefined2 *)(iVar6 + 0x10) = 0x50;
    local_6 = *(undefined4 *)(iVar5 + 0x24);
    uVar11 = (undefined2)((ulong)local_6 >> 0x10);
    iVar4 = (int)local_6;
    if (*(uint *)(iVar4 + 2) < 0x50) {
      *(uint *)(iVar6 + 0x10) = *(uint *)(iVar4 + 2);
    }
    puVar7 = (undefined1 *)(iVar4 + *(int *)(iVar4 + 6) + 8);
    puVar8 = (undefined1 *)(iVar6 + 0x5a);
    for (iVar4 = *(int *)(iVar6 + 0x10); iVar4 != 0; iVar4 = iVar4 + -1) {
      puVar2 = puVar8;
      puVar8 = puVar8 + 1;
      puVar1 = puVar7;
      puVar7 = puVar7 + 1;
      *puVar2 = *puVar1;
    }
    if ((*(char *)(iVar6 + 2) == '\x05') &&
       (uVar3 = UTNTX1_0002(iVar6 + 0xe,uVar10,iVar6 + 0x5a,uVar10,*(undefined2 *)(iVar6 + 0x10)),
       0x7fff < uVar3)) {
      return 0xfe64;
    }
    uVar3 = DEDR10_06_JAN_84_00b5(1,iVar6 + 0x56,uVar10,iVar5,uVar9);
    return uVar3;
  }
LAB_0039_0aee:
  DEDR10_06_JAN_84_00b5(1,iVar6 + 0x56,uVar10,iVar5,uVar9);
  return local_13._1_2_;
}


// ---- DEGRPI_25_APR_84_0be7 @ 0039:0be7

uint __stdcall16far DEGRPI_25_APR_84_0be7(byte *param_1,undefined4 param_2,undefined4 param_3)

{
  byte bVar1;
  undefined1 uVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  uint local_c;
  int iStack_a;
  undefined2 local_8;
  undefined2 local_6;
  
  uVar6 = (undefined2)((ulong)param_3 >> 0x10);
  iVar4 = (int)param_3;
  local_6 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 0x24) >> 0x10);
  local_8 = (undefined2)*(undefined4 *)(iVar4 + 0x24);
  uVar7 = (undefined2)((ulong)param_2 >> 0x10);
  iVar5 = (int)param_2;
  uVar3 = FUN_0039_0d17(iVar5,uVar7,iVar4,uVar6);
  if (0x7fff < uVar3) {
    *param_1 = 7;
    return uVar3;
  }
  if (*param_1 < 10) goto LAB_0039_0c38;
  do {
    bVar1 = DEINPT_08_MAY_84_0a1c(iVar4,uVar6);
    *param_1 = bVar1;
LAB_0039_0c38:
                    /* WARNING: Switch is manually overridden */
    switch(*param_1) {
    case 0:
      local_c = FUN_0039_0736(iVar5,uVar7,iVar4,uVar6);
      break;
    case 1:
      local_c = FUN_0039_0867(iVar5,uVar7,iVar4,uVar6);
      break;
    case 3:
      DETB14_12_JUL_83_0002
                (&iStack_a,unaff_SS,(int)*(undefined4 *)(iVar5 + 0x46),
                 (int)((ulong)*(undefined4 *)(iVar5 + 0x46) >> 0x10));
      uVar2 = 0xff;
      if (iStack_a != 0) {
        uVar2 = 0;
      }
      *(undefined1 *)(iVar5 + 5) = uVar2;
    case 2:
      local_c = FUN_0039_092c(iVar5,uVar7,iVar4,uVar6);
      if (-1 < (int)local_c) {
        return local_c;
      }
      break;
    case 4:
      local_c = DEGRPU_11_APR_84_0002(iVar5,uVar7,iVar4,uVar6);
      break;
    case 5:
      local_c = FUN_0039_09d4(iVar5,uVar7,iVar4,uVar6);
      break;
    default:
      return 2;
    case 8:
      local_c = FUN_0039_0a26(iVar5,uVar7,iVar4,uVar6);
      break;
    case 9:
      local_c = FUN_0039_055e(iVar5,uVar7,iVar4,uVar6);
    }
    if (0x7fff < local_c) {
      DEHK07_31_OCT_83_0002(local_c,iVar4,uVar6);
    }
  } while( true );
}


// ---- FUN_0039_0d17 @ 0039:0d17

int FUN_0039_0d17(undefined1 *param_1,undefined4 param_2)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  undefined1 *puVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  
  *param_1 = 1;
  uVar5 = (undefined2)((ulong)param_2 >> 0x10);
  uVar3 = (undefined2)param_2;
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  puVar4 = (undefined1 *)param_1;
  iVar2 = DEGRPU_11_APR_84_060e(1,0x2000,puVar4,uVar6,uVar3,uVar5);
  if (-1 < iVar2) {
    puVar4[1] = 0;
    iVar1 = *(int *)(puVar4 + 8);
    iVar2 = FUN_0039_0dbb(puVar4 + 8,uVar6,uVar3,uVar5);
    if (-1 < iVar2) {
      if ((iVar1 == 0) || (*(int *)(puVar4 + 8) == iVar1)) {
        DEOB03_12_JUL_83_0002
                  ((int)*(undefined4 *)(puVar4 + 0x56),
                   (int)((ulong)*(undefined4 *)(puVar4 + 0x56) >> 0x10),0x6000,0,puVar4 + 0x1e,uVar6
                  );
        iVar2 = DEDR10_06_JAN_84_00b5(1,puVar4 + 0x56,uVar6,uVar3,uVar5);
      }
      else {
        iVar2 = -0x19f;
      }
    }
  }
  return iVar2;
}


// ---- FUN_0039_0dbb @ 0039:0dbb

undefined2 FUN_0039_0dbb(int *param_1,undefined4 param_2)

{
  int iVar1;
  int iVar2;
  undefined2 unaff_SS;
  int iVar3;
  int iVar4;
  undefined1 local_8 [2];
  undefined4 local_6;
  
  local_6 = 0;
  *param_1 = 0;
  iVar3 = 0;
  iVar4 = 0;
  while( true ) {
    iVar2 = (int)((ulong)param_2 >> 0x10);
    iVar1 = (int)param_2;
    DEFI10_14_MAY_84_0002
              (CONCAT11((char)((uint)local_8 >> 8),0xff),iVar1,iVar2,local_8,unaff_SS,iVar3,iVar4);
    local_6 = CONCAT22(iVar2,iVar1);
    if (iVar2 == 0 && iVar1 == 0) break;
    *param_1 = *param_1 + 1;
    iVar3 = iVar1;
    iVar4 = iVar2;
  }
  return 2;
}


