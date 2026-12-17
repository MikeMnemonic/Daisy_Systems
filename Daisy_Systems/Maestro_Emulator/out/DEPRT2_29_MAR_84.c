// ---- FUN_0073_0002 @ 0073:0002

uint FUN_0073_0002(uint param_1,uint param_2,uint param_3,undefined4 param_4)

{
  uint uVar1;
  uint uVar2;
  uint uVar3;
  
  uVar3 = (uint)((ulong)param_4 >> 0x10);
  uVar1 = (uint)param_4;
  uVar2 = uVar1;
  if (uVar3 == param_3 && uVar1 == param_2) {
LAB_0073_0059:
    uVar2 = CONCAT11((char)(uVar2 >> 8),0xff);
  }
  else {
    uVar2 = param_3 | param_2;
    if (uVar2 == 0) {
      uVar2 = 0;
      if (param_1 == 0xffff) goto LAB_0073_0059;
      uVar2 = 0;
      if ((*(char *)(uVar1 + 5) == '\x02') || (*(char *)(uVar1 + 5) == '\x05')) {
        DEFI07_31_OCT_83_0002(0xff,1,0,0,uVar1,uVar3);
        uVar2 = *(uint *)(uVar1 + 0xe);
        if (uVar2 == param_1) goto LAB_0073_0059;
      }
    }
    uVar2 = uVar2 & 0xff00;
  }
  return uVar2;
}


// ---- FUN_0073_017a @ 0073:017a

int FUN_0073_017a(void)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined4 in_stack_00000008;
  int in_stack_0000000c;
  undefined4 in_stack_0000000e;
  undefined4 in_stack_00000012;
  int local_8;
  int iStack_6;
  uint local_4;
  
  uVar3 = (undefined2)((ulong)in_stack_00000012 >> 0x10);
  uVar2 = (undefined2)in_stack_00000012;
  uVar4 = (undefined2)((ulong)in_stack_0000000e >> 0x10);
  iVar1 = DEPRT2_29_MAR_84_08e9((int)in_stack_0000000e,uVar4,uVar2,uVar3);
  if (iVar1 < 0) goto LAB_0073_01de;
  if (in_stack_0000000c == 0) {
    OFORMT_017f(10,0x80,unaff_DS,uVar2,uVar3);
  }
  else {
    local_4 = 0;
    do {
      if (in_stack_0000000c - 1U < local_4) {
        return 2;
      }
      iVar1 = DEFND1_31_OCT_83_003a
                        (&local_8,unaff_SS,local_4,in_stack_0000000c,(int)in_stack_0000000e,uVar4);
LAB_0073_01de:
      if (iVar1 < 0) {
        return iVar1;
      }
      if (iStack_6 == 0 && local_8 == 0) {
        return iVar1;
      }
      iVar1 = (int)((ulong)in_stack_00000008 >> 0x10);
      if ((iVar1 == 0 && (int)in_stack_00000008 == 0) ||
         (iVar1 == iStack_6 && (int)in_stack_00000008 == local_8)) {
        iVar1 = EXECL_0024();
        if (iVar1 == 2) {
          return 2;
        }
        iVar1 = DEPRT2_29_MAR_84_0983
                          ((int)_local_8,(int)((ulong)_local_8 >> 0x10),local_4,uVar2,uVar3);
        if (iVar1 < 0) {
          return iVar1;
        }
      }
      local_4 = local_4 + 1;
    } while (local_4 != 0);
  }
  return 2;
}


// ---- FUN_0073_023a @ 0073:023a

int FUN_0073_023a(undefined2 param_1,uint param_2,undefined4 param_3,undefined4 param_4,int param_5,
                 undefined4 param_6,undefined4 param_7)

{
  char cVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  int iVar4;
  undefined2 uVar5;
  int iVar6;
  int iVar7;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  bool bVar8;
  undefined2 uVar9;
  int local_10;
  undefined4 local_e;
  int local_a;
  int iStack_8;
  uint local_6;
  int local_4;
  
  uVar3 = (undefined2)param_7;
  uVar5 = (undefined2)((ulong)param_7 >> 0x10);
  if (param_5 == 0) {
    uVar9 = 0x80;
    uVar2 = 10;
LAB_0073_035a:
    OFORMT_017f(uVar2,uVar9,unaff_DS,uVar3,uVar5);
  }
  else {
    local_6 = 0;
    do {
      if (param_5 - 1U < local_6) {
        return 2;
      }
      local_10 = DEFND1_31_OCT_83_003a
                           (&local_a,unaff_SS,local_6,param_5,(int)param_6,
                            (int)((ulong)param_6 >> 0x10));
      if (local_10 < 0) {
        return local_10;
      }
      if (iStack_8 == 0 && local_a == 0) {
        return local_10;
      }
      iVar6 = (int)((ulong)param_4 >> 0x10);
      if (((iVar6 == 0 && (int)param_4 == 0) || (iVar6 == iStack_8 && (int)param_4 == local_a)) ||
         ((param_2 & 0x8000) != 0)) {
        iVar6 = EXECL_0024();
        iVar4 = (int)param_3;
        iVar7 = (int)((ulong)param_3 >> 0x10);
        bVar8 = true;
        if (iVar6 == 2) goto LAB_0073_030a;
        local_10 = DEPRT2_29_MAR_84_0a72
                             ((int)_local_a,(int)((ulong)_local_a >> 0x10),local_6,uVar3,uVar5);
        if (local_10 < 0) goto LAB_0073_033e;
        local_e = 0;
        local_4 = 1;
        while (iVar6 = DEFND1_31_OCT_83_00d2
                                 (&local_e,unaff_SS,(int)local_e,(int)((ulong)local_e >> 0x10),
                                  (int)_local_a,(int)((ulong)_local_a >> 0x10)), 1 < iVar6) {
          iVar6 = EXECL_0024();
          bVar8 = iVar6 == 2;
LAB_0073_030a:
          if (bVar8) {
            return 2;
          }
          cVar1 = FUN_0073_0002(param_1,iVar4,iVar7,(int)local_e,(int)((ulong)local_e >> 0x10));
          if (cVar1 == -1) {
            local_10 = DEPRT2_29_MAR_84_0b19
                                 ((int)local_e,(int)((ulong)local_e >> 0x10),(int)_local_a,
                                  (int)((ulong)_local_a >> 0x10),local_4,uVar3,uVar5);
          }
LAB_0073_033e:
          if (local_10 < 0) {
            return 2;
          }
          local_4 = local_4 + 1;
        }
        if (local_e._2_2_ != 0 || (int)local_e != 0) {
          uVar9 = 0x8d;
          uVar2 = 0x2b;
          goto LAB_0073_035a;
        }
        if ((iVar7 == 0 && iVar4 == 0) || (iVar7 == local_e._2_2_ && iVar4 == (int)local_e)) {
          iVar6 = EXECL_0024();
          if (iVar6 == 2) {
            return 2;
          }
          uVar2 = (undefined2)((ulong)_local_a >> 0x10);
          iVar6 = (int)_local_a;
          UTARI2_0002(*(int *)(iVar6 + 5) + *(int *)(iVar6 + 1),iVar6,uVar2);
          local_e = CONCAT22(uVar2,iVar6);
          iVar6 = DEPRT2_29_MAR_84_0b19
                            (iVar6,uVar2,(int)_local_a,(int)((ulong)_local_a >> 0x10),local_4,uVar3,
                             uVar5);
          if (iVar6 < 0) {
            return 2;
          }
        }
      }
      local_6 = local_6 + 1;
    } while (local_6 != 0);
  }
  return 2;
}


// ---- FUN_0073_03d5 @ 0073:03d5

int FUN_0073_03d5(undefined2 param_1,uint param_2,undefined4 param_3,undefined4 param_4,int param_5,
                 undefined4 param_6,undefined4 param_7)

{
  char cVar1;
  int iVar2;
  uint uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined2 local_14;
  undefined4 local_12;
  undefined4 local_e;
  int local_a;
  int iStack_8;
  uint local_6;
  int local_4;
  
  iVar2 = EXECL_0024();
  if (iVar2 != 2) {
    uVar4 = (undefined2)param_7;
    uVar5 = (undefined2)((ulong)param_7 >> 0x10);
    if (param_5 == 0) {
      OFORMT_017f(10,0x80,unaff_DS,uVar4,uVar5);
    }
    else {
      local_6 = 0;
      while (local_6 <= param_5 - 1U) {
        iVar2 = DEFND1_31_OCT_83_003a
                          (&local_a,unaff_SS,local_6,param_5,(int)param_6,
                           (int)((ulong)param_6 >> 0x10));
        if (iVar2 < 0) {
          return iVar2;
        }
        if (iStack_8 == 0 && local_a == 0) {
          return iVar2;
        }
        iVar2 = (int)((ulong)param_4 >> 0x10);
        if (((iVar2 == 0 && (int)param_4 == 0) || (iVar2 == iStack_8 && (int)param_4 == local_a)) ||
           ((param_2 & 0x8000) != 0)) {
          iVar2 = EXECL_0024();
          if (iVar2 == 2) {
            return 2;
          }
          uVar3 = DEPRT4_16_MAY_84_0002
                            ((int)_local_a,(int)((ulong)_local_a >> 0x10),local_6,uVar4,uVar5);
          if (0x7fff < uVar3) {
            return 2;
          }
          local_e = 0;
          while (iVar2 = DEFND1_31_OCT_83_00d2
                                   (&local_e,unaff_SS,(int)local_e,(int)((ulong)local_e >> 0x10),
                                    (int)_local_a,(int)((ulong)_local_a >> 0x10)), 1 < iVar2) {
            iVar2 = EXECL_0024(uVar3);
            if (iVar2 == 2) {
              return 2;
            }
            cVar1 = FUN_0073_0002(param_1,(int)param_3,(int)((ulong)param_3 >> 0x10),(int)local_e,
                                  (int)((ulong)local_e >> 0x10));
            if (cVar1 == -1) {
              local_12 = 0;
              local_4 = 0;
              local_14 = 0;
              while( true ) {
                iVar2 = DEFND1_31_OCT_83_0199
                                  (&local_14,unaff_SS,&local_12,unaff_SS,(int)local_12,
                                   (int)((ulong)local_12 >> 0x10),(int)local_e,
                                   (int)((ulong)local_e >> 0x10));
                if (iVar2 < 2) break;
                local_4 = local_4 + 1;
                uVar3 = DEPRT4_16_MAY_84_00ac
                                  ((int)local_12,local_12._2_2_,(int)local_e,
                                   (int)((ulong)local_e >> 0x10),(int)_local_a,
                                   (int)((ulong)_local_a >> 0x10),local_4,uVar4,uVar5);
                if (0x7fff < uVar3) {
                  return 2;
                }
              }
              if (local_12._2_2_ != 0 || (int)local_12 != 0) {
                uVar3 = OFORMT_017f(0x3f,500,unaff_DS,uVar4,uVar5);
              }
            }
          }
          if (local_e._2_2_ != 0 || (int)local_e != 0) {
            OFORMT_017f(0x2b,0x8d,unaff_DS,uVar4,uVar5);
          }
        }
        local_6 = local_6 + 1;
        if (local_6 == 0) {
          return 2;
        }
      }
    }
  }
  return 2;
}


// ---- FUN_0073_0582 @ 0073:0582

int FUN_0073_0582(undefined2 param_1,uint param_2,undefined4 param_3,undefined4 param_4,int param_5,
                 undefined4 param_6,undefined4 param_7,undefined4 param_8)

{
  char cVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  undefined4 local_e;
  int local_a;
  int iStack_8;
  uint local_6;
  
  iVar2 = EXECL_0024();
  if (iVar2 != 2) {
    uVar4 = (undefined2)param_7;
    uVar5 = (undefined2)((ulong)param_7 >> 0x10);
    if (param_5 == 0) {
      OFORMT_017f(10,0x80,unaff_DS,uVar4,uVar5);
    }
    else {
      local_6 = 0;
      do {
        if (param_5 - 1U < local_6) {
          return 2;
        }
        iVar2 = DEFND1_31_OCT_83_003a
                          (&local_a,unaff_SS,local_6,param_5,(int)param_6,
                           (int)((ulong)param_6 >> 0x10));
        if (iVar2 < 0) {
          return iVar2;
        }
        if (iStack_8 == 0 && local_a == 0) {
          return iVar2;
        }
        iVar2 = (int)((ulong)param_4 >> 0x10);
        if (((iVar2 == 0 && (int)param_4 == 0) || (iVar2 == iStack_8 && (int)param_4 == local_a)) ||
           ((param_2 & 0x8000) != 0)) {
          iVar2 = DEPRT4_16_MAY_84_10ca(local_a,iStack_8,local_6,uVar4,uVar5);
          if (iVar2 < 0) {
            return 2;
          }
          local_e = 0;
          while (iVar3 = DEFND1_31_OCT_83_00d2
                                   (&local_e,unaff_SS,(int)local_e,(int)((ulong)local_e >> 0x10),
                                    (int)_local_a,(int)((ulong)_local_a >> 0x10)), 1 < iVar3) {
            iVar3 = EXECL_0024(iVar2);
            if (iVar3 == 2) {
              return 2;
            }
            cVar1 = FUN_0073_0002(param_1,(int)param_3,(int)((ulong)param_3 >> 0x10),(int)local_e,
                                  (int)((ulong)local_e >> 0x10));
            if (cVar1 == -1) {
              iVar2 = DEPRT2_29_MAR_84_06bd
                                (param_2,(int)local_e,(int)((ulong)local_e >> 0x10),local_6,uVar4,
                                 uVar5,(int)param_8,(int)((ulong)param_8 >> 0x10));
            }
          }
          if (local_e._2_2_ != 0 || (int)local_e != 0) {
            OFORMT_017f(0x2b,0x8d,unaff_DS,uVar4,uVar5);
          }
        }
        local_6 = local_6 + 1;
      } while (local_6 != 0);
    }
  }
  return 2;
}


// ---- DEPRT2_29_MAR_84_06bd @ 0073:06bd

uint __stdcall16far
DEPRT2_29_MAR_84_06bd
          (uint param_1,undefined4 param_2,undefined2 param_3,undefined4 param_4,undefined4 param_5)

{
  byte bVar1;
  undefined2 uVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  int iVar6;
  int iVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 unaff_SS;
  undefined1 local_3c;
  int *local_3b;
  byte local_2d [15];
  uint local_1e;
  int local_1c;
  undefined2 uStack_1a;
  uint local_18;
  undefined4 local_16;
  uint local_12;
  int local_10;
  int local_e;
  undefined2 local_c;
  undefined2 uStack_a;
  int local_8;
  int iStack_6;
  undefined2 uVar10;
  
  uVar2 = DAT_0073_0000;
  iVar6 = (int)((ulong)param_2 >> 0x10);
  iVar4 = (int)param_2;
  if (*(char *)(iVar4 + 5) == '\0') {
LAB_0073_08df:
    local_1e = 2;
  }
  else {
    iVar3 = EXECL_0024();
    if (iVar3 == 2) {
      local_1e = 2;
    }
    else {
      local_3c = 2;
      local_3b = (int *)(iVar4 + 3);
      local_1e = OFORMT_08ca(&local_3c,unaff_SS,1,0x18,0x233,uVar2,(int)param_4,
                             (int)((ulong)param_4 >> 0x10));
      local_1e = DEPRT3_31_OCT_83_0002
                           (0x34,uVar2,8,0x5f9,uVar2,*(undefined2 *)(iVar4 + 5),0xb,(int)param_4,
                            (int)((ulong)param_4 >> 0x10));
      local_3c = 2;
      local_3b = &param_3;
      local_1e = OFORMT_0922(&local_3c,unaff_SS,2,0x36,0x24b,uVar2,(int)param_4,
                             (int)((ulong)param_4 >> 0x10));
      local_e = 0;
      local_8 = 0;
      iStack_6 = 0;
      iVar3 = iVar4;
      iVar7 = iVar6;
      do {
        while( true ) {
          do {
            DEFI07_31_OCT_83_0002(0xff,0xff,local_8,iStack_6,iVar4,iVar6);
            if (iVar7 == 0 && iVar3 == 0) goto LAB_0073_08df;
            local_8 = iVar3;
            iStack_6 = iVar7;
          } while (*(char *)(iVar3 + 3) == '\n' || *(char *)(iVar3 + 3) == '\t');
          uVar8 = (undefined2)((ulong)param_5 >> 0x10);
          uVar5 = (undefined2)param_5;
          DEFI05_31_OCT_83_0002(uVar5,uVar8,iVar3,iVar7);
          _local_c = CONCAT22(uVar8,uVar5);
          local_e = local_e + 1;
          uVar9 = (undefined2)((ulong)param_5 >> 0x10);
          uVar10 = (undefined2)((ulong)param_4 >> 0x10);
          if (*(char *)(local_8 + 9) != '\x03' || (param_1 & 0x100) != 0) break;
          local_10 = *(int *)(local_8 + 0xe);
          local_16 = *(undefined4 *)((int)param_5 + 0x74);
          uVar5 = (undefined2)((ulong)local_16 >> 0x10);
          local_18 = (uint)*(byte *)((int)local_16 + local_10 * 0x1a + 4);
          if (0xf < local_18) {
            local_18 = 0xf;
          }
          _local_1c = CONCAT22(uVar5,(int)local_16 + local_10 * 0x1a + 5);
          local_12 = 0;
          do {
            if (local_18 - 1 < local_12) break;
            bVar1 = *(byte *)((int)_local_1c + local_12);
            local_2d[local_12] = bVar1;
            if ((bVar1 < 0x20) || (0x7e < bVar1)) {
              local_2d[local_12] = 0x7e;
            }
            local_12 = local_12 + 1;
          } while (local_12 != 0);
          local_3c = 2;
          local_3b = &local_e;
          local_1e = OFORMT_0922(&local_3c,unaff_SS,3,0x52,0x281,uVar2,(int)param_4,uVar10);
          iVar3 = local_8;
          iVar7 = iStack_6;
        }
        local_1e = DEPRT4_16_MAY_84_1132
                             (iVar4,iVar6,*(undefined2 *)(local_8 + 3),uVar5,uVar8,local_8,iStack_6,
                              local_e,(int)param_4,uVar10,(int)param_5,uVar9);
        iVar3 = local_8;
        iVar7 = iStack_6;
      } while (local_1e < 0x8000);
    }
  }
  return local_1e;
}


// ---- DEPRT2_29_MAR_84_08e9 @ 0073:08e9

undefined2 __stdcall16far
DEPRT2_29_MAR_84_08e9(undefined2 param_1,undefined2 param_2,undefined4 param_3)

{
  undefined2 uVar1;
  undefined2 unaff_SS;
  undefined1 local_b;
  undefined1 *local_a;
  
  uVar1 = DAT_0073_0000;
  OFORMT_017f(3,0x8a,DAT_0073_0000,(int)param_3,(int)((ulong)param_3 >> 0x10));
  local_b = 4;
  local_a = (undefined1 *)&param_1;
  OFORMT_0922(&local_b,unaff_SS,1,0x3e,0x2d3,uVar1,(int)param_3,(int)((ulong)param_3 >> 0x10));
  OFORMT_017f(0x52,0x311,uVar1,(int)param_3,(int)((ulong)param_3 >> 0x10));
  OFORMT_017f(0x56,0x363,uVar1,(int)param_3,(int)((ulong)param_3 >> 0x10));
  OFORMT_017f(0x55,0x3b9,uVar1,(int)param_3,(int)((ulong)param_3 >> 0x10));
  return 2;
}


// ---- DEPRT2_29_MAR_84_0983 @ 0073:0983

undefined2 __stdcall16far
DEPRT2_29_MAR_84_0983(undefined2 *param_1,undefined2 param_2,undefined4 param_3)

{
  undefined2 uVar1;
  undefined2 unaff_SS;
  undefined1 local_24;
  undefined1 *local_23;
  
  uVar1 = DAT_0073_0000;
  local_24 = 2;
  local_23 = (undefined1 *)&param_2;
  OFORMT_08ca(&local_24,unaff_SS,2,0x11,0x40e,DAT_0073_0000,(int)param_3,
              (int)((ulong)param_3 >> 0x10));
  DEPRT3_31_OCT_83_0002(0,uVar1,5,0x600,uVar1,*param_1,8,(int)param_3,(int)((ulong)param_3 >> 0x10))
  ;
  local_24 = 2;
  local_23 = (undefined1 *)((int)(undefined2 *)param_1 + 1);
  OFORMT_0922(&local_24,unaff_SS,6,0x23,0x41f,uVar1,(int)param_3,(int)((ulong)param_3 >> 0x10));
  return 2;
}


// ---- DEPRT2_29_MAR_84_0a72 @ 0073:0a72

undefined2 __stdcall16far DEPRT2_29_MAR_84_0a72(void)

{
  undefined2 uVar1;
  undefined2 unaff_SS;
  undefined4 in_stack_0000000a;
  undefined1 local_b;
  undefined1 *local_a;
  
  uVar1 = DAT_0073_0000;
  OFORMT_017f(3,0x8a,DAT_0073_0000,(int)in_stack_0000000a,(int)((ulong)in_stack_0000000a >> 0x10));
  local_b = 2;
  local_a = &stack0x0008;
  OFORMT_0922(&local_b,unaff_SS,2,0x38,0x442,uVar1,(int)in_stack_0000000a,
              (int)((ulong)in_stack_0000000a >> 0x10));
  OFORMT_017f(0x6a,0x47a,uVar1,(int)in_stack_0000000a,(int)((ulong)in_stack_0000000a >> 0x10));
  OFORMT_017f(0x6d,0x4e4,uVar1,(int)in_stack_0000000a,(int)((ulong)in_stack_0000000a >> 0x10));
  OFORMT_017f(0x6d,0x551,uVar1,(int)in_stack_0000000a,(int)((ulong)in_stack_0000000a >> 0x10));
  return 2;
}


// ---- DEPRT2_29_MAR_84_0b19 @ 0073:0b19

undefined2 __stdcall16far
DEPRT2_29_MAR_84_0b19(char *param_1,undefined4 param_2,undefined2 param_3,undefined4 param_4)

{
  undefined2 uVar1;
  char *pcVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  undefined1 local_26;
  char *local_25;
  
  uVar1 = DAT_0073_0000;
  local_26 = 2;
  local_25 = (char *)&param_3;
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  pcVar2 = (char *)param_1;
  UTARI2_0026((int)param_2,(int)((ulong)param_2 >> 0x10),pcVar2,uVar3);
  OFORMT_08ca(&local_26,unaff_SS,2,0xc,0x5be,uVar1,(int)param_4,(int)((ulong)param_4 >> 0x10));
  DEPRT3_31_OCT_83_0002
            (0,uVar1,5,0x602,uVar1,*(undefined2 *)param_1,8,(int)param_4,
             (int)((ulong)param_4 >> 0x10));
  uVar4 = (undefined2)((ulong)param_4 >> 0x10);
  if (*param_1 == '\x03') {
    OFORMT_017f(0,0x605,uVar1,(int)param_4,uVar4);
  }
  else {
    local_26 = 2;
    local_25 = pcVar2 + 1;
    OFORMT_08ca(&local_26,unaff_SS,2,0xc,0x5ca,uVar1,(int)param_4,uVar4);
    DEPRT3_31_OCT_83_0002
              (0x14,uVar1,8,0x606,uVar1,*(undefined2 *)(pcVar2 + 5),9,(int)param_4,
               (int)((ulong)param_4 >> 0x10));
    local_26 = 2;
    local_25 = pcVar2 + 6;
    OFORMT_0922(&local_26,unaff_SS,7,0x23,0x5d6,uVar1,(int)param_4,(int)((ulong)param_4 >> 0x10));
  }
  return 2;
}


