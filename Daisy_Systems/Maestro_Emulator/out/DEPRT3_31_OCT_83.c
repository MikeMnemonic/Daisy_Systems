// ---- DEPRT3_31_OCT_83_0002 @ 0075:0002

undefined2 __stdcall16far
DEPRT3_31_OCT_83_0002
          (undefined4 param_1,int param_2,byte *param_3,byte param_4,uint param_5,undefined4 param_6
          )

{
  int *piVar1;
  byte bVar2;
  undefined4 uVar3;
  undefined2 uVar4;
  char cVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  
  uVar4 = DAT_0075_0000;
  *(undefined1 *)0x60 = 0x20;
  *(undefined1 *)0x5f = 1;
  *(undefined2 *)0x2 = 1;
  do {
    if ((uint)*param_3 < *(uint *)0x2) break;
    bVar2 = ((byte *)param_3)[*(uint *)0x2];
    if (bVar2 == param_4) {
      *(uint *)0x2 = (uint)bVar2;
      if (param_2 - 1U < (uint)bVar2) {
        return 0xfe61;
      }
      *(undefined1 *)0x61 = 0x25;
      *(undefined1 *)0x62 = 0x53;
      *(undefined1 *)0x63 = 0x3a;
      if (9 < param_5) {
        *(undefined1 *)0x5f = 2;
      }
      UTNTX1_0069(100,uVar4,0x5f,uVar4,param_5);
      uVar3 = *(undefined4 *)((int)param_1 + *(int *)0x2 * 4);
      *(undefined2 *)0x5b = (int)uVar3;
      *(undefined2 *)0x5d = (int)((ulong)uVar3 >> 0x10);
      *(undefined1 *)0x5a = (undefined1)param_5;
      uVar7 = (undefined2)((ulong)param_6 >> 0x10);
      uVar6 = (undefined2)param_6;
      cVar5 = *(char *)0x5f + '\x04';
      goto LAB_0075_010e;
    }
    piVar1 = (int *)0x2;
    *piVar1 = *piVar1 + 1;
  } while (*piVar1 != 0);
  *(undefined1 *)0x61 = 0x21;
  *(undefined1 *)0x62 = 0x25;
  *(undefined1 *)0x63 = 0x48;
  *(undefined1 *)0x64 = 0x3a;
  param_5 = param_5 - 1;
  if (9 < param_5) {
    *(undefined1 *)0x5f = 2;
  }
  UTNTX1_0069(0x65,uVar4,0x5f,uVar4,param_5);
  *(undefined1 *)0x5a = 1;
  *(int *)0x5b = (int)&param_4;
  *(undefined2 *)0x5d = unaff_SS;
  uVar7 = (undefined2)((ulong)param_6 >> 0x10);
  uVar6 = (undefined2)param_6;
  cVar5 = *(char *)0x5f + '\x05';
LAB_0075_010e:
  uVar6 = OFORMT_08ca(0x5a,uVar4,1,cVar5,0x60,uVar4,uVar6,uVar7);
  *(undefined2 *)0x8 = uVar6;
  return 2;
}


// ---- DEPRT3_31_OCT_83_0124 @ 0075:0124

undefined2 __stdcall16far DEPRT3_31_OCT_83_0124(undefined4 param_1,undefined4 param_2)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  
  uVar1 = DAT_0075_0000;
  iVar2 = EXECL_0024();
  if (iVar2 != 2) {
    uVar5 = (undefined2)((ulong)param_2 >> 0x10);
    uVar4 = (undefined2)param_2;
    uVar3 = OFORMT_017f(1,0x705,uVar1,uVar4,uVar5);
    *(undefined2 *)0xa = uVar3;
    uVar3 = OFORMT_017f(1,0x706,uVar1,uVar4,uVar5);
    *(undefined2 *)0xa = uVar3;
    uVar3 = OFORMT_017f(0xf,0x2b3,uVar1,uVar4,uVar5);
    *(undefined2 *)0xa = uVar3;
    uVar3 = DEPRT4_16_MAY_84_1132
                      (0,0,1,(int)param_1,(int)((ulong)param_1 >> 0x10),0,0,1,uVar4,uVar5,0,0);
    *(undefined2 *)0xa = uVar3;
  }
  return 2;
}


// ---- DEPRT3_31_OCT_83_01a9 @ 0075:01a9

undefined2 __stdcall16far DEPRT3_31_OCT_83_01a9(undefined4 param_1,undefined4 param_2)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  
  uVar1 = DAT_0075_0000;
  iVar2 = EXECL_0024();
  if (iVar2 != 2) {
    uVar3 = OFORMT_017f(1,0x707,uVar1,(int)param_2,(int)((ulong)param_2 >> 0x10));
    *(undefined2 *)0xc = uVar3;
    uVar3 = OFORMT_017f(1,0x708,uVar1,(int)param_2,(int)((ulong)param_2 >> 0x10));
    *(undefined2 *)0xc = uVar3;
    uVar3 = OFORMT_017f(0x13,0x2c2,uVar1,(int)param_2,(int)((ulong)param_2 >> 0x10));
    *(undefined2 *)0xc = uVar3;
    uVar3 = OFORMT_017f(0x52,0x2d5,uVar1,(int)param_2,(int)((ulong)param_2 >> 0x10));
    *(undefined2 *)0xc = uVar3;
    uVar3 = OFORMT_017f(0x55,0x327,uVar1,(int)param_2,(int)((ulong)param_2 >> 0x10));
    *(undefined2 *)0xc = uVar3;
    uVar3 = OFORMT_017f(0x55,0x37c,uVar1,(int)param_2,(int)((ulong)param_2 >> 0x10));
    *(undefined2 *)0xc = uVar3;
    *(undefined1 *)0x68 = 4;
    *(undefined1 *)0x6d = 2;
    *(undefined1 *)0x72 = 2;
    *(undefined1 *)0x77 = 2;
    *(undefined1 *)0x7c = 2;
    *(undefined1 *)0x81 = 2;
    *(undefined1 *)0x86 = 2;
    *(int *)0x69 = (int)&param_1;
    *(undefined2 *)0x6b = unaff_SS;
    uVar3 = (undefined2)((ulong)param_1 >> 0x10);
    iVar2 = (int)param_1;
    *(int *)0x6e = iVar2;
    *(undefined2 *)0x70 = uVar3;
    *(int *)0x73 = iVar2 + 2;
    *(undefined2 *)0x75 = uVar3;
    *(int *)0x78 = iVar2 + 4;
    *(undefined2 *)0x7a = uVar3;
    *(int *)0x7d = iVar2 + 6;
    *(undefined2 *)0x7f = uVar3;
    *(int *)0x82 = iVar2 + 8;
    *(undefined2 *)0x84 = uVar3;
    *(int *)0x87 = iVar2 + 10;
    *(undefined2 *)0x89 = uVar3;
    uVar3 = OFORMT_0922(0x68,uVar1,7,0x24,0x3d1,uVar1,(int)param_2,(int)((ulong)param_2 >> 0x10));
    *(undefined2 *)0xc = uVar3;
  }
  return 2;
}


// ---- DEPRT3_31_OCT_83_02dc @ 0075:02dc

undefined2 __stdcall16far DEPRT3_31_OCT_83_02dc(int param_1,undefined4 param_2,undefined4 param_3)

{
  int *piVar1;
  undefined2 uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  
  uVar2 = DAT_0075_0000;
  iVar3 = EXECL_0024();
  if (iVar3 != 2) {
    uVar4 = OFORMT_017f(1,0x709,uVar2,(int)param_3,(int)((ulong)param_3 >> 0x10));
    *(undefined2 *)0xe = uVar4;
    uVar4 = OFORMT_017f(1,0x70a,uVar2,(int)param_3,(int)((ulong)param_3 >> 0x10));
    *(undefined2 *)0xe = uVar4;
    uVar4 = OFORMT_017f(0xf,0x3f5,uVar2,(int)param_3,(int)((ulong)param_3 >> 0x10));
    *(undefined2 *)0xe = uVar4;
    uVar4 = OFORMT_017f(100,0x404,uVar2,(int)param_3,(int)((ulong)param_3 >> 0x10));
    *(undefined2 *)0xe = uVar4;
    uVar4 = OFORMT_017f(99,0x468,uVar2,(int)param_3,(int)((ulong)param_3 >> 0x10));
    *(undefined2 *)0xe = uVar4;
    uVar4 = OFORMT_017f(0x65,0x4cb,uVar2,(int)param_3,(int)((ulong)param_3 >> 0x10));
    *(undefined2 *)0xe = uVar4;
    if (param_1 == 0) {
      uVar4 = OFORMT_017f(0x17,0x559,uVar2,(int)param_3,(int)((ulong)param_3 >> 0x10));
      *(undefined2 *)0xe = uVar4;
    }
    else {
      *(undefined1 *)0x8b = 2;
      *(undefined1 *)0x95 = 2;
      *(undefined1 *)0x9a = 2;
      *(undefined2 *)0x10 = 0;
      do {
        if (param_1 - 1U < *(uint *)0x10) {
          return 2;
        }
        iVar3 = EXECL_0024();
        if (iVar3 == 2) {
          return 2;
        }
        *(undefined2 *)0x8c = 0x10;
        *(undefined2 *)0x8e = uVar2;
        *(undefined1 *)0x90 = 4;
        *(int *)0x91 = (int)&param_2;
        *(undefined2 *)0x93 = unaff_SS;
        uVar4 = (undefined2)((ulong)param_2 >> 0x10);
        *(int *)0x96 = (int)param_2;
        *(undefined2 *)0x98 = uVar4;
        *(int *)0x9b = (int)param_2 + 2;
        *(undefined2 *)0x9d = uVar4;
        uVar4 = OFORMT_08ca(0x8b,uVar2,4,0x16,0x530,uVar2,(int)param_3,(int)((ulong)param_3 >> 0x10)
                           );
        *(undefined2 *)0xe = uVar4;
        uVar4 = DEPRT3_31_OCT_83_0002
                          (0xec,uVar2,5,0x70b,uVar2,*(undefined2 *)((int)param_2 + 4),5,(int)param_3
                           ,(int)((ulong)param_3 >> 0x10));
        *(undefined2 *)0xe = uVar4;
        *(undefined1 *)0x8b = 1;
        *(undefined1 *)0x90 = 8;
        uVar4 = (undefined2)((ulong)param_2 >> 0x10);
        *(int *)0x8c = (int)param_2 + 5;
        *(undefined2 *)0x8e = uVar4;
        *(int *)0x91 = (int)param_2 + 6;
        *(undefined2 *)0x93 = uVar4;
        uVar4 = OFORMT_08ca(0x8b,uVar2,2,0xe,0x546,uVar2,(int)param_3,(int)((ulong)param_3 >> 0x10))
        ;
        *(undefined2 *)0xe = uVar4;
        uVar4 = DEPRT3_31_OCT_83_0002
                          (0xdc,uVar2,4,0x711,uVar2,*(undefined2 *)((int)param_2 + 0xe),0xd,
                           (int)param_3,(int)((ulong)param_3 >> 0x10));
        *(undefined2 *)0xe = uVar4;
        uVar4 = DEPRT3_31_OCT_83_0002
                          (0x100,uVar2,0xf,0x716,uVar2,*(undefined2 *)((int)param_2 + 0xf),0xe,
                           (int)param_3,(int)((ulong)param_3 >> 0x10));
        *(undefined2 *)0xe = uVar4;
        *(undefined1 *)0x8b = 2;
        *(int *)0x8c = (int)param_2 + 0x11;
        *(undefined2 *)0x8e = (int)((ulong)param_2 >> 0x10);
        uVar4 = OFORMT_0922(0x8b,uVar2,1,5,0x554,uVar2,(int)param_3,(int)((ulong)param_3 >> 0x10));
        *(undefined2 *)0xe = uVar4;
        uVar5 = (undefined2)((ulong)param_2 >> 0x10);
        uVar4 = (undefined2)param_2;
        UTARI2_0002(0x13,uVar4,uVar5);
        param_2 = CONCAT22(uVar5,uVar4);
        piVar1 = (int *)0x10;
        *piVar1 = *piVar1 + 1;
      } while (*piVar1 != 0);
    }
  }
  return 2;
}


// ---- DEPRT3_31_OCT_83_0519 @ 0075:0519

undefined2 __stdcall16far DEPRT3_31_OCT_83_0519(int param_1,undefined4 param_2,undefined4 param_3)

{
  int *piVar1;
  undefined2 uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  
  uVar2 = DAT_0075_0000;
  iVar3 = EXECL_0024();
  if (iVar3 != 2) {
    uVar4 = OFORMT_017f(1,0x726,uVar2,(int)param_3,(int)((ulong)param_3 >> 0x10));
    *(undefined2 *)0x14 = uVar4;
    uVar4 = OFORMT_017f(1,0x727,uVar2,(int)param_3,(int)((ulong)param_3 >> 0x10));
    *(undefined2 *)0x14 = uVar4;
    uVar4 = OFORMT_017f(0x16,0x570,uVar2,(int)param_3,(int)((ulong)param_3 >> 0x10));
    *(undefined2 *)0x14 = uVar4;
    uVar4 = OFORMT_017f(0x29,0x586,uVar2,(int)param_3,(int)((ulong)param_3 >> 0x10));
    *(undefined2 *)0x14 = uVar4;
    uVar4 = OFORMT_017f(0x29,0x5af,uVar2,(int)param_3,(int)((ulong)param_3 >> 0x10));
    *(undefined2 *)0x14 = uVar4;
    uVar4 = OFORMT_017f(0x2b,0x5d8,uVar2,(int)param_3,(int)((ulong)param_3 >> 0x10));
    *(undefined2 *)0x14 = uVar4;
    if (param_1 == 0) {
      uVar4 = OFORMT_017f(0x16,0x617,uVar2,(int)param_3,(int)((ulong)param_3 >> 0x10));
      *(undefined2 *)0x14 = uVar4;
    }
    else {
      *(undefined1 *)0x9f = 2;
      *(undefined1 *)0xa4 = 4;
      *(undefined1 *)0xa9 = 2;
      *(undefined1 *)0xae = 1;
      *(undefined2 *)0xa0 = 0x12;
      *(undefined2 *)0xa2 = uVar2;
      *(undefined2 *)0x12 = 0;
      do {
        if (param_1 - 1U < *(uint *)0x12) {
          return 2;
        }
        iVar3 = EXECL_0024();
        if (iVar3 == 2) {
          return 2;
        }
        *(int *)0xa5 = (int)&param_2;
        *(undefined2 *)0xa7 = unaff_SS;
        uVar4 = (undefined2)((ulong)param_2 >> 0x10);
        *(int *)0xaa = (int)param_2;
        *(undefined2 *)0xac = uVar4;
        *(int *)0xaf = (int)param_2 + 2;
        *(undefined2 *)0xb1 = uVar4;
        uVar4 = OFORMT_0922(0x9f,uVar2,4,0x14,0x603,uVar2,(int)param_3,(int)((ulong)param_3 >> 0x10)
                           );
        *(undefined2 *)0x14 = uVar4;
        uVar5 = (undefined2)((ulong)param_2 >> 0x10);
        uVar4 = (undefined2)param_2;
        UTARI2_0002(3,uVar4,uVar5);
        param_2 = CONCAT22(uVar5,uVar4);
        piVar1 = (int *)0x12;
        *piVar1 = *piVar1 + 1;
      } while (*piVar1 != 0);
    }
  }
  return 2;
}


// ---- DEPRT3_31_OCT_83_0671 @ 0075:0671

undefined2 __stdcall16far
DEPRT3_31_OCT_83_0671(int param_1,undefined2 *param_2,undefined4 param_3,undefined4 param_4)

{
  int *piVar1;
  undefined2 uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 *puVar6;
  undefined2 *puVar7;
  undefined2 uVar8;
  
  uVar2 = DAT_0075_0000;
  iVar3 = EXECL_0024();
  if (iVar3 != 2) {
    uVar8 = (undefined2)((ulong)param_4 >> 0x10);
    uVar5 = (undefined2)param_4;
    uVar4 = OFORMT_017f(1,0x728,uVar2,uVar5,uVar8);
    *(undefined2 *)0x1a = uVar4;
    uVar4 = OFORMT_017f(1,0x729,uVar2,uVar5,uVar8);
    *(undefined2 *)0x1a = uVar4;
    uVar4 = OFORMT_017f(0x16,0x62d,uVar2,uVar5,uVar8);
    *(undefined2 *)0x1a = uVar4;
    *(undefined2 *)0x1c = 0;
    do {
      if (param_1 - 1U < *(uint *)0x1c) {
        return 2;
      }
      iVar3 = EXECL_0024();
      if (iVar3 == 2) {
        return 2;
      }
      uVar4 = (undefined2)((ulong)param_2 >> 0x10);
      puVar6 = (undefined2 *)param_2;
      puVar7 = puVar6;
      UTARI2_0002(*param_2,(int)param_3,(int)((ulong)param_3 >> 0x10));
      *(undefined2 *)0x16 = puVar7;
      *(undefined2 *)0x18 = uVar4;
      UTARI2_0002(3,puVar6,uVar4);
      param_2 = (undefined2 *)CONCAT22(uVar4,puVar6);
      uVar4 = DEPRT4_16_MAY_84_07ac
                        ((int)*(undefined4 *)0x16,(int)((ulong)*(undefined4 *)0x16 >> 0x10),uVar5,
                         uVar8);
      *(undefined2 *)0x1a = uVar4;
      piVar1 = (int *)0x1c;
      *piVar1 = *piVar1 + 1;
    } while (*piVar1 != 0);
  }
  return 2;
}


// ---- FUN_0075_0944 @ 0075:0944

undefined2 __cdecl16near FUN_0075_0944(void)

{
  int *piVar1;
  byte bVar2;
  uint uVar3;
  undefined4 uVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 unaff_DS;
  
  uVar6 = (undefined2)((ulong)*(undefined4 *)0x2a >> 0x10);
  iVar5 = (int)*(undefined4 *)0x2a;
  UTARI2_0002(*(undefined2 *)(iVar5 + 2),(int)*(undefined4 *)0x3c,
              (int)((ulong)*(undefined4 *)0x3c >> 0x10));
  *(int *)0x34 = iVar5;
  *(undefined2 *)0x36 = uVar6;
  UTARI2_0002(*(undefined2 *)(iVar5 + 1),iVar5,uVar6);
  *(int *)0x38 = iVar5;
  *(undefined2 *)0x3a = uVar6;
  bVar2 = *(byte *)((int)*(undefined4 *)0x2a + 4);
  *(byte *)0xdb = bVar2;
  if (0xf < bVar2) {
    *(undefined1 *)0xdb = 0xf;
  }
  *(undefined2 *)0x58 = 0;
  do {
    uVar3 = *(uint *)0x58;
    if ((byte)(*(char *)0xdb - 1) < uVar3) break;
    bVar2 = *(byte *)((int)*(undefined4 *)0x2a + uVar3 + 5);
    *(byte *)(uVar3 + 0xbd) = bVar2;
    if ((bVar2 < 0x20) || (0x7e < bVar2)) {
      *(undefined1 *)(*(int *)0x58 + 0xbd) = 0x7e;
    }
    piVar1 = (int *)0x58;
    *piVar1 = *piVar1 + 1;
  } while (*piVar1 != 0);
  if (*(byte *)0xdb < 0xf) {
    *(uint *)0x58 = (uint)*(byte *)0xdb;
    do {
      if (0xe < *(uint *)0x58) break;
      *(undefined1 *)(*(uint *)0x58 + 0xbd) = 0x20;
      piVar1 = (int *)0x58;
      *piVar1 = *piVar1 + 1;
    } while (*piVar1 != 0);
  }
  uVar4 = *(undefined4 *)0x2a;
  *(int *)0x48 = (int)uVar4 + 2;
  *(undefined2 *)0x4a = (int)((ulong)uVar4 >> 0x10);
  *(undefined1 *)0xcc = *(undefined1 *)0xdb;
  *(undefined1 *)0xd1 = 2;
  *(undefined1 *)0xd6 = 4;
  *(undefined2 *)0xcd = 0xbd;
  *(undefined2 *)0xcf = unaff_DS;
  *(undefined2 *)0xd2 = 0x2e;
  *(undefined2 *)0xd4 = unaff_DS;
  *(undefined2 *)0xd7 = 0x3c;
  *(undefined2 *)0xd9 = unaff_DS;
  uVar6 = OFORMT_017f(3,0x164,unaff_DS,(int)*(undefined4 *)0x22,
                      (int)((ulong)*(undefined4 *)0x22 >> 0x10));
  *(undefined2 *)0x54 = uVar6;
  uVar6 = OFORMT_0922(0xcc,unaff_DS,3,0x3f,0x643,unaff_DS,(int)*(undefined4 *)0x22,
                      (int)((ulong)*(undefined4 *)0x22 >> 0x10));
  *(undefined2 *)0x54 = uVar6;
  uVar7 = (undefined2)((ulong)*(undefined4 *)0x38 >> 0x10);
  uVar6 = (undefined2)*(undefined4 *)0x38;
  UTARI2_0002(0xc,uVar6,uVar7);
  *(undefined2 *)0x4c = uVar6;
  *(undefined2 *)0x4e = uVar7;
  uVar8 = (undefined2)((ulong)*(undefined4 *)0x38 >> 0x10);
  iVar5 = (int)*(undefined4 *)0x38;
  UTARI2_0002(*(int *)(iVar5 + 4) * 0x13,uVar6,uVar7);
  *(int *)0x50 = iVar5;
  *(undefined2 *)0x52 = uVar8;
  uVar6 = DEPRT3_31_OCT_83_0124
                    ((int)*(undefined4 *)0x34,(int)((ulong)*(undefined4 *)0x34 >> 0x10),
                     (int)*(undefined4 *)0x22,(int)((ulong)*(undefined4 *)0x22 >> 0x10));
  *(undefined2 *)0x54 = uVar6;
  uVar6 = DEPRT3_31_OCT_83_01a9
                    ((int)*(undefined4 *)0x38,(int)((ulong)*(undefined4 *)0x38 >> 0x10),
                     (int)*(undefined4 *)0x22,(int)((ulong)*(undefined4 *)0x22 >> 0x10));
  *(undefined2 *)0x54 = uVar6;
  uVar6 = DEPRT3_31_OCT_83_02dc
                    (*(undefined2 *)((int)*(undefined4 *)0x38 + 4),(int)*(undefined4 *)0x4c,
                     (int)((ulong)*(undefined4 *)0x4c >> 0x10),(int)*(undefined4 *)0x22,
                     (int)((ulong)*(undefined4 *)0x22 >> 0x10));
  *(undefined2 *)0x54 = uVar6;
  uVar6 = DEPRT3_31_OCT_83_0519
                    (*(undefined2 *)((int)*(undefined4 *)0x38 + 6),(int)*(undefined4 *)0x50,
                     (int)((ulong)*(undefined4 *)0x50 >> 0x10),(int)*(undefined4 *)0x22,
                     (int)((ulong)*(undefined4 *)0x22 >> 0x10));
  *(undefined2 *)0x54 = uVar6;
  iVar5 = *(int *)((int)*(undefined4 *)0x38 + 6);
  if (iVar5 != 0) {
    uVar6 = DEPRT3_31_OCT_83_0671
                      (iVar5,(int)*(undefined4 *)0x50,(int)((ulong)*(undefined4 *)0x50 >> 0x10),
                       (int)*(undefined4 *)0x34,(int)((ulong)*(undefined4 *)0x34 >> 0x10),
                       (int)*(undefined4 *)0x22,(int)((ulong)*(undefined4 *)0x22 >> 0x10));
    *(undefined2 *)0x54 = uVar6;
  }
  return 2;
}


