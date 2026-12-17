// ---- DEDLTE_01_JUN_84_0002 @ 0027:0002

undefined2 __stdcall16far DEDLTE_01_JUN_84_0002(char param_1,undefined2 param_2,undefined2 param_3)

{
  undefined2 uVar1;
  
  uVar1 = DAT_0027_0000;
  if (param_1 == -1) {
    param_2 = param_3;
  }
  *(undefined2 *)0x0 = param_2;
  if (*(int *)0x0 == 1) {
    uVar1 = 0;
  }
  else if (*(int *)0x0 == 2) {
    uVar1 = 1;
  }
  else if (*(int *)0x0 == 9) {
    uVar1 = 2;
  }
  else if (*(int *)0x0 == 0xd) {
    uVar1 = 3;
  }
  else {
    uVar1 = 4;
  }
  return uVar1;
}


// ---- DEDLTE_01_JUN_84_0054 @ 0027:0054

undefined2 __stdcall16far DEDLTE_01_JUN_84_0054(undefined1 param_1,undefined4 param_2)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined1 uVar4;
  
  uVar1 = DAT_0027_0000;
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  uVar4 = 0;
  UTARI2_0002(*(int *)(iVar2 + 1) + -0x21,iVar2,uVar3);
  *(int *)0x2 = iVar2;
  *(undefined2 *)0x4 = uVar3;
  if (((CONCAT11(uVar4,param_1) >> 1 | CONCAT11(uVar4,param_1) << 8) & 0x100) == 0) {
    UTARI2_0002(0xe,iVar2,uVar3);
    *(int *)0x2 = iVar2;
    *(undefined2 *)0x4 = uVar3;
  }
  return *(undefined2 *)((int)*(undefined4 *)0x2 + 0xc);
}


// ---- DEDLTE_01_JUN_84_00a3 @ 0027:00a3

undefined2 __stdcall16far
DEDLTE_01_JUN_84_00a3
          (undefined2 *param_1,undefined1 *param_2,undefined2 *param_3,undefined2 param_4,
          undefined2 param_5,undefined4 param_6)

{
  undefined1 uVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  int iVar4;
  int iVar5;
  undefined2 *puVar6;
  int iVar7;
  
  uVar2 = DAT_0027_0000;
  iVar7 = (int)((ulong)param_6 >> 0x10);
  iVar4 = (int)param_6;
  iVar5 = iVar4;
  DEWR05_31_OCT_83_0002(param_5,iVar4,iVar7);
  *(int *)0x14 = iVar5;
  *(int *)0x16 = iVar7;
  if (iVar7 == 0 && iVar4 == 0) {
    uVar2 = 0xfe9c;
  }
  else {
    puVar6 = (undefined2 *)param_3;
    uVar3 = (undefined2)((ulong)param_3 >> 0x10);
    if ((char)param_4 == -1) {
      *param_3 = *(undefined2 *)((int)*(undefined4 *)0x14 + 10);
      puVar6[1] = *(undefined2 *)((int)*(undefined4 *)0x14 + 0xc);
    }
    else {
      DEWR08_20_JUL_83_0002
                (0x1d6,puVar6,uVar3,(int)*(undefined4 *)0x14,
                 (int)((ulong)*(undefined4 *)0x14 >> 0x10));
    }
    uVar3 = DEWR03_20_JUL_83_0002
                      (puVar6,uVar3,(int)*(undefined4 *)0x14,
                       (int)((ulong)*(undefined4 *)0x14 >> 0x10));
    *param_2 = (char)uVar3;
    if ((char)param_4 == '\0') {
      uVar1 = DEWR04_14_JUN_84_0002(uVar3);
      *param_2 = uVar1;
    }
    uVar2 = DEDLTE_01_JUN_84_0054
                      (param_4,(int)*(undefined4 *)0x14,(int)((ulong)*(undefined4 *)0x14 >> 0x10));
    *param_1 = uVar2;
    uVar2 = 2;
  }
  return uVar2;
}


// ---- DEDLTE_01_JUN_84_0146 @ 0027:0146

undefined2 __stdcall16far
DEDLTE_01_JUN_84_0146
          (undefined2 param_1,undefined4 param_2,int param_3,undefined4 param_4,undefined4 param_5,
          undefined4 param_6)

{
  undefined4 uVar1;
  undefined2 uVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  bool bVar9;
  
  uVar2 = DAT_0027_0000;
  uVar6 = (undefined2)((ulong)param_6 >> 0x10);
  iVar5 = (int)param_6;
  uVar1 = *(undefined4 *)(iVar5 + 2);
  *(undefined2 *)0x1e = (int)uVar1;
  *(undefined2 *)0x20 = (int)((ulong)uVar1 >> 0x10);
  if (param_5._2_2_ != 0 || (int)param_5 != 0) {
    uVar7 = (undefined2)((ulong)param_4 >> 0x10);
    uVar3 = DEDLTE_01_JUN_84_00a3
                      (0x18,uVar2,0x1c6,uVar2,0x22,uVar2,param_1,param_3,(int)param_4,uVar7);
    if (0x7fff < uVar3) {
      return 0;
    }
    iVar4 = (int)param_2;
    uVar8 = (undefined2)((ulong)param_2 >> 0x10);
    if ((*(char *)((int)param_5 + 5) == '\x01') || (*(char *)((int)param_5 + 5) == '\a')) {
      uVar7 = DEDLTE_01_JUN_84_0002
                        (param_1,*(undefined2 *)(iVar4 + param_3 * 0xe + 0xc),
                         *(undefined2 *)(iVar4 + param_3 * 0xe + 5));
      *(undefined2 *)0x1c = uVar7;
      iVar4 = DELECT_09_MAY_84_0898
                        (uVar7,0x1a,uVar2,*(undefined2 *)0x1c6,0x22,uVar2,(int)param_5,param_5._2_2_
                         ,iVar5,uVar6);
      if (iVar4 == *(int *)0x18) {
        return 0xff;
      }
      iVar5 = DELECT_09_MAY_84_0898
                        (4,0x1a,uVar2,*(undefined2 *)0x1c6,0x22,uVar2,(int)param_5,param_5._2_2_,
                         iVar5,uVar6);
      bVar9 = iVar5 == *(int *)0x18;
    }
    else {
      if ((*(char *)((int)param_5 + 5) != '\x02') && (*(char *)((int)param_5 + 5) != '\x05')) {
        if (*(char *)((int)param_5 + 5) != '\x04') {
          return 0;
        }
        uVar6 = (undefined2)((ulong)*(undefined4 *)0x1e >> 0x10);
        iVar5 = (int)*(undefined4 *)0x1e;
        *(undefined1 *)0x1c5 = *(undefined1 *)(iVar5 + 3);
        *(undefined1 *)(iVar5 + 3) = 0;
        iVar5 = DELECT_09_MAY_84_115a(0x26,uVar2);
        if (iVar5 != *(int *)0x18) {
          *(undefined1 *)((int)*(undefined4 *)0x1e + 3) = *(undefined1 *)0x1c5;
          return 0;
        }
        *(undefined1 *)((int)*(undefined4 *)0x1e + 3) = *(undefined1 *)0x1c5;
        return 0xff;
      }
      if (*(char *)((int)param_5 + 5) == '\x02') {
        if (*(char *)((int)param_4 + 5) == '\x03') {
          *(undefined1 *)0x1c7 = 1;
        }
        else {
          *(undefined1 *)0x1c7 = 2;
        }
      }
      else {
        *(undefined1 *)0x1c7 = 3;
      }
      iVar5 = DELECT_09_MAY_84_0e0a
                        (*(undefined2 *)0x1c7,*(undefined2 *)0x1c6,0x22,uVar2,0x1a,uVar2,
                         (int)param_5,param_5._2_2_,iVar5,uVar6);
      if (iVar5 != *(int *)0x18) {
        return 0;
      }
      if ((char)param_1 == -1) {
        iVar5 = *(int *)(iVar4 + param_3 * 0xe + 2);
      }
      else {
        iVar5 = *(int *)(iVar4 + param_3 * 0xe + 9);
      }
      bVar9 = iVar5 == *(int *)0x1a;
    }
    if (bVar9) {
      return 0xff;
    }
  }
  return 0;
}


// ---- DEDLTE_01_JUN_84_02ff @ 0027:02ff

undefined2 __stdcall16far
DEDLTE_01_JUN_84_02ff(undefined2 param_1,char param_2,undefined2 param_3,undefined4 param_4)

{
  undefined2 uVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  
  uVar1 = DAT_0027_0000;
  iVar3 = (int)((ulong)param_4 >> 0x10);
  iVar2 = (int)param_4;
  DEWR05_31_OCT_83_0002(param_3,iVar2,iVar3);
  *(int *)0x34 = iVar2;
  *(int *)0x36 = iVar3;
  if (iVar3 == 0 && iVar2 == 0) {
    uVar1 = 0xfeda;
  }
  else {
    uVar4 = (undefined2)((ulong)*(undefined4 *)0x34 >> 0x10);
    iVar2 = (int)*(undefined4 *)0x34;
    UTARI2_0002(*(int *)(iVar2 + 0x16) + 0x11,iVar2,uVar4);
    *(int *)0x38 = iVar2;
    *(undefined2 *)0x3a = uVar4;
    if (param_2 == '\0') {
      UTARI2_0002(0xe,iVar2,uVar4);
      *(int *)0x38 = iVar2;
      *(undefined2 *)0x3a = uVar4;
    }
    *(undefined2 *)((int)*(undefined4 *)0x38 + 0xc) = param_1;
    uVar1 = 2;
  }
  return uVar1;
}


// ---- DEDLTE_01_JUN_84_0371 @ 0027:0371

undefined2 __stdcall16far DEDLTE_01_JUN_84_0371(undefined2 *param_1,undefined4 param_2)

{
  undefined2 uVar1;
  int iVar2;
  int iVar3;
  undefined2 uVar4;
  
  uVar1 = DAT_0027_0000;
  iVar3 = (int)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  DEFI07_31_OCT_83_0002(0xff,6,0,0,iVar2,iVar3);
  *(int *)0x3c = iVar2;
  *(int *)0x3e = iVar3;
  if (iVar3 == 0 && iVar2 == 0) {
    uVar1 = 0xfe9c;
  }
  else {
    uVar4 = (undefined2)((ulong)*(undefined4 *)0x3c >> 0x10);
    uVar1 = (undefined2)*(undefined4 *)0x3c;
    UTARI2_0002(0x12,uVar1,uVar4);
    *param_1 = uVar1;
    ((undefined2 *)param_1)[1] = uVar4;
    uVar1 = 2;
  }
  return uVar1;
}


// ---- DEDLTE_01_JUN_84_03c7 @ 0027:03c7

int __stdcall16far
DEDLTE_01_JUN_84_03c7
          (byte param_1,char param_2,uint param_3,int param_4,undefined4 param_5,undefined4 *param_6
          ,int *param_7,undefined4 param_8)

{
  char cVar1;
  undefined4 uVar2;
  undefined2 uVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  byte bVar9;
  bool bVar10;
  
  uVar3 = DAT_0027_0000;
  if (((int *)param_7)[1] == 0 && *param_7 == 0) {
    return -0x164;
  }
  uVar2 = *(undefined4 *)param_7;
  *(undefined2 *)0x60 = (int)uVar2;
  *(undefined2 *)0x62 = (int)((ulong)uVar2 >> 0x10);
  uVar2 = *param_6;
  *(undefined2 *)0x5c = (int)uVar2;
  *(undefined2 *)0x5e = (int)((ulong)uVar2 >> 0x10);
  uVar6 = (undefined2)((ulong)param_8 >> 0x10);
  iVar5 = (int)param_8;
  uVar2 = *(undefined4 *)(iVar5 + 2);
  *(undefined2 *)0x58 = (int)uVar2;
  *(undefined2 *)0x5a = (int)((ulong)uVar2 >> 0x10);
  *(int *)0x76 = iVar5 + 0x9c;
  *(undefined2 *)0x78 = uVar6;
  iVar4 = DEDLTE_01_JUN_84_0371
                    (0x4c,uVar3,(int)*(undefined4 *)0x5c,(int)((ulong)*(undefined4 *)0x5c >> 0x10));
  *(int *)0x4a = iVar4;
  do {
    if (iVar4 < 0) {
      return iVar4;
    }
    iVar4 = DEDLTE_01_JUN_84_00a3
                      (0x40,uVar3,0x1c9,uVar3,100,uVar3,param_3,param_4,(int)*(undefined4 *)0x5c,
                       (int)((ulong)*(undefined4 *)0x5c >> 0x10));
    *(int *)0x4a = iVar4;
    bVar9 = 0;
    if (iVar4 < 0) {
      return iVar4;
    }
    uVar7 = (undefined2)((ulong)*(undefined4 *)0x60 >> 0x10);
    iVar4 = (int)*(undefined4 *)0x60;
    iVar4 = DEFI20_14_JUL_83_0002
                      (*(undefined2 *)0x66,*(undefined2 *)0x64,*(undefined2 *)(iVar4 + 0xe),
                       *(undefined2 *)(iVar4 + 0xc),*(undefined2 *)(iVar4 + 10),
                       *(undefined2 *)(iVar4 + 8));
    bVar10 = (((uint)bVar9 << 7 | iVar4 << 8) & 0x100) != 0;
    if (!bVar10) goto LAB_0027_04cc;
    cVar1 = *(char *)((int)*(undefined4 *)0x60 + 5);
    if ((cVar1 != '\x01') && (cVar1 != '\a')) goto LAB_0027_0597;
    iVar4 = DEOB09_12_JUL_83_0002
                      (0x7a,uVar3,(int)*(undefined4 *)0x60,(int)((ulong)*(undefined4 *)0x60 >> 0x10)
                       ,iVar5,uVar6);
    *(int *)0x4a = iVar4;
    bVar9 = 0;
  } while (iVar4 < 0);
  iVar4 = DEFI20_14_JUL_83_0002
                    (*(undefined2 *)0x66,*(undefined2 *)0x64,*(undefined2 *)0x80,*(undefined2 *)0x7e
                     ,*(undefined2 *)0x7c,*(undefined2 *)0x7a);
  bVar10 = (((uint)bVar9 << 7 | iVar4 << 8) & 0x100) != 0;
LAB_0027_04cc:
  if (!bVar10) {
    return 2;
  }
  bVar9 = 0;
  iVar4 = DEFI20_14_JUL_83_0002
                    (*(undefined2 *)0x66,*(undefined2 *)0x64,*(int *)0x80 + -2,*(int *)0x7e + -2,
                     *(int *)0x7c + 1,*(int *)0x7a + 1);
  if ((((uint)bVar9 << 7 | iVar4 << 8) & 0x100) != 0) {
    return 2;
  }
  uVar7 = (undefined2)((ulong)*(undefined4 *)0x4c >> 0x10);
  iVar4 = (int)*(undefined4 *)0x4c;
  uVar7 = DEDLTE_01_JUN_84_0002
                    (param_3,*(undefined2 *)(iVar4 + param_4 * 0xe + 0xc),
                     *(undefined2 *)(iVar4 + param_4 * 0xe + 5));
  *(undefined2 *)0x46 = uVar7;
  iVar4 = DELECT_09_MAY_84_0898
                    (uVar7,0x44,uVar3,*(undefined2 *)0x1c9,100,uVar3,(int)*(undefined4 *)0x60,
                     (int)((ulong)*(undefined4 *)0x60 >> 0x10),iVar5,uVar6);
  *(int *)0x42 = iVar4;
  if (iVar4 == 0xff) {
    return -0x265;
  }
  if ((param_1 & 1) == 0) {
    if ((param_3 & 1) == 0) {
      bVar10 = *(int *)((int)*(undefined4 *)0x60 + 3) ==
               *(int *)((int)*(undefined4 *)0x4c + param_4 * 0xe + 7);
    }
    else {
      bVar10 = *(int *)((int)*(undefined4 *)0x60 + 3) ==
               *(int *)((int)*(undefined4 *)0x4c + param_4 * 0xe);
    }
    if (!bVar10) goto LAB_0027_0591;
  }
  else {
LAB_0027_0591:
    *(undefined2 *)0x40 = *(undefined2 *)0x42;
  }
LAB_0027_0597:
  cVar1 = *(char *)((int)*(undefined4 *)0x60 + 5);
  if ((cVar1 == '\x02') || (cVar1 == '\x05')) {
    if (*(char *)((int)*(undefined4 *)0x60 + 5) == '\x02') {
      if (*(char *)((int)*(undefined4 *)0x5c + 5) == '\x03') {
        *(undefined1 *)0x1c8 = 1;
      }
      else {
        *(undefined1 *)0x1c8 = 2;
      }
    }
    else {
      *(undefined1 *)0x1c8 = 3;
    }
    *(undefined1 *)0x1ca = *(undefined1 *)((int)*(undefined4 *)0x58 + 3);
    if (*(char *)((int)*(undefined4 *)0x5c + 5) == '\x03') {
      *(undefined1 *)((int)*(undefined4 *)0x58 + 3) = 0;
    }
    else {
      *(undefined1 *)((int)*(undefined4 *)0x58 + 3) = 1;
    }
    uVar7 = DELECT_09_MAY_84_0e0a
                      (*(undefined2 *)0x1c8,*(undefined2 *)0x1c9,100,uVar3,0x44,uVar3,
                       (int)*(undefined4 *)0x60,(int)((ulong)*(undefined4 *)0x60 >> 0x10),iVar5,
                       uVar6);
    *(undefined2 *)0x40 = uVar7;
    *(undefined1 *)((int)*(undefined4 *)0x58 + 3) = *(undefined1 *)0x1ca;
  }
  if (*(char *)((int)*(undefined4 *)0x60 + 5) == '\x04') {
    uVar7 = (undefined2)((ulong)*(undefined4 *)0x58 >> 0x10);
    iVar4 = (int)*(undefined4 *)0x58;
    *(undefined1 *)0x1ca = *(undefined1 *)(iVar4 + 3);
    *(undefined1 *)(iVar4 + 3) = 0;
    uVar7 = DELECT_09_MAY_84_115a(0x68,uVar3);
    *(undefined2 *)0x40 = uVar7;
    *(undefined1 *)((int)*(undefined4 *)0x58 + 3) = *(undefined1 *)0x1ca;
  }
  if (*(int *)0x40 == 0xff) {
    return 2;
  }
  *(undefined2 *)0x48 = *(undefined2 *)((int)*(undefined4 *)0x76 + 8);
  if (param_2 == -1) {
    iVar4 = DEPG06_31_MAY_84_0002
                      (0x48,uVar3,0,0x54,uVar3,(int)param_5,(int)((ulong)param_5 >> 0x10),0x50,uVar3
                       ,(undefined4 *)param_6,(int)((ulong)param_6 >> 0x10),iVar5,uVar6);
    *(int *)0x4a = iVar4;
    if (iVar4 < 0) goto LAB_0027_06e9;
    *(undefined2 *)((int)*(undefined4 *)0x76 + 8) = *(undefined2 *)0x48;
  }
  uVar8 = (undefined2)((ulong)*param_6 >> 0x10);
  uVar7 = (undefined2)*param_6;
  *(undefined2 *)0x5c = uVar7;
  *(undefined2 *)0x5e = uVar8;
  iVar4 = DEDLTE_01_JUN_84_0371(0x4c,uVar3,uVar7,uVar8);
  *(int *)0x4a = iVar4;
LAB_0027_06e9:
  if (iVar4 < 0) {
    return iVar4;
  }
  uVar7 = (undefined2)((ulong)*(undefined4 *)0x58 >> 0x10);
  iVar4 = (int)*(undefined4 *)0x58;
  *(undefined1 *)0x1ca = *(undefined1 *)(iVar4 + 3);
  *(undefined1 *)(iVar4 + 3) = 0;
  DELECT_09_MAY_84_0002
            (param_3,*(undefined2 *)0x44,(int)*(undefined4 *)0x60,
             (int)((ulong)*(undefined4 *)0x60 >> 0x10),(int)*(undefined4 *)0x4c + param_4 * 0xe,
             (int)((ulong)*(undefined4 *)0x4c >> 0x10),iVar5,uVar6);
  *(undefined1 *)((int)*(undefined4 *)0x58 + 3) = *(undefined1 *)0x1ca;
  iVar4 = DEDLTE_01_JUN_84_02ff
                    (*(undefined2 *)0x40,param_3,param_4,(int)*(undefined4 *)0x5c,
                     (int)((ulong)*(undefined4 *)0x5c >> 0x10));
  *(int *)0x4a = iVar4;
  if (-1 < iVar4) {
    return 2;
  }
  return iVar4;
}


// ---- DEDLTE_01_JUN_84_0754 @ 0027:0754

int __cdecl16far
DEDLTE_01_JUN_84_0754
          (undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
          undefined2 param_5,undefined2 param_6,undefined2 param_7,undefined2 param_8,
          undefined2 param_9)

{
  undefined4 uVar1;
  undefined2 uVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  bool bVar6;
  bool bVar7;
  
  uVar2 = DAT_0027_0000;
  *(undefined2 *)0x82 = param_1;
  *(undefined2 *)0x84 = param_2;
  *(undefined2 *)0x86 = param_3;
  *(undefined2 *)0x88 = param_4;
  *(undefined2 *)0x8a = param_5;
  *(undefined2 *)0x8c = param_6;
  *(undefined2 *)0x8e = param_7;
  *(undefined2 *)0x90 = param_8;
  *(undefined2 *)0x92 = param_9;
  iVar4 = (int)((ulong)*(undefined4 *)0x8c >> 0x10);
  iVar3 = (int)*(undefined4 *)0x8c;
  DEFI07_31_OCT_83_0002();
  *(int *)0x94 = iVar3;
  *(int *)0x96 = iVar4;
  bVar6 = iVar4 == 0 && iVar3 == 0;
  if (iVar4 != 0 || iVar3 != 0) {
    uVar5 = (undefined2)((ulong)*(undefined4 *)0x94 >> 0x10);
    iVar3 = (int)*(undefined4 *)0x94;
    *(undefined2 *)0xd6 = *(undefined2 *)(iVar3 + 0x10);
    UTARI2_0002();
    *(int *)0x94 = iVar3;
    *(undefined2 *)0x96 = uVar5;
    uVar1 = *(undefined4 *)((int)*(undefined4 *)0x90 + 2);
    uVar5 = (undefined2)((ulong)uVar1 >> 0x10);
    iVar3 = (int)uVar1;
    *(int *)0x98 = iVar3;
    *(undefined2 *)0x9a = uVar5;
    if (*(char *)(iVar3 + 3) == '\0') {
      *(undefined1 *)0x1cb = 3;
    }
    else {
      *(undefined1 *)0x1cb = 4;
    }
    *(undefined2 *)0xca = 0;
    *(undefined2 *)0xa0 = 0;
    *(undefined2 *)0xa2 = 0;
    bVar6 = *(int *)0xd6 == 0;
  }
  bVar7 = true;
  if (bVar6) goto LAB_0027_0836;
  while( true ) {
    if (*(uint *)0xd6 <= *(uint *)0xca) {
      return 2;
    }
    iVar4 = (int)((ulong)*(undefined4 *)0xa0 >> 0x10);
    iVar3 = (int)*(undefined4 *)0xa0;
    DEFI07_31_OCT_83_0002();
    *(int *)0xa0 = iVar3;
    *(int *)0xa2 = iVar4;
    bVar7 = iVar4 == 0 && iVar3 == 0;
LAB_0027_0836:
    if (bVar7) {
      return -0x126;
    }
    iVar4 = (int)((ulong)*(undefined4 *)0x90 >> 0x10);
    iVar3 = (int)*(undefined4 *)0x90;
    DEFI05_31_OCT_83_0002();
    *(int *)0xa4 = iVar3;
    *(int *)0xa6 = iVar4;
    if (iVar4 == 0 && iVar3 == 0) {
      return -0x126;
    }
    *(undefined2 *)0xd0 = 0;
    *(undefined2 *)0xd2 = 0;
    uVar1 = *(undefined4 *)0x8c;
    uVar5 = (undefined2)uVar1;
    DEWR05_31_OCT_83_0002();
    *(undefined2 *)0xb4 = uVar5;
    *(undefined2 *)0xb6 = (int)((ulong)uVar1 >> 0x10);
    *(int *)0xd4 = *(int *)0xca << 1;
    *(undefined1 *)0x1cc = 0xff;
    iVar3 = FUN_0027_08b8();
    *(int *)0xc8 = iVar3;
    if (iVar3 < 2) break;
    *(int *)0xd4 = *(int *)0xd4 + 1;
    *(undefined1 *)0x1cc = 0;
    iVar3 = FUN_0027_08b8();
    *(int *)0xc8 = iVar3;
    if (iVar3 < 2) {
      return iVar3;
    }
    *(int *)0xca = *(int *)0xca + 1;
  }
  return iVar3;
}


// ---- FUN_0027_08b8 @ 0027:08b8

int __cdecl16near FUN_0027_08b8(void)

{
  char cVar1;
  int *piVar2;
  uint in_AX;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 unaff_DS;
  byte bVar9;
  
  iVar6 = (int)((ulong)*(undefined4 *)0xd0 >> 0x10);
  iVar4 = (int)*(undefined4 *)0xd0;
  DEFI17_01_APR_84_0002
            (in_AX & 0xff00,iVar4,iVar6,(int)*(undefined4 *)0xa4,
             (int)((ulong)*(undefined4 *)0xa4 >> 0x10));
  *(int *)0xd0 = iVar4;
  *(int *)0xd2 = iVar6;
  if (iVar6 == 0 && iVar4 == 0) {
    return -0x126;
  }
  iVar4 = *(int *)0xd4;
  if (*(char *)((int)*(undefined4 *)0x94 + iVar4 * 7 + 4) == '\x03') {
    uVar7 = (undefined2)((ulong)*(undefined4 *)0x8c >> 0x10);
    iVar6 = (int)*(undefined4 *)0x8c;
    *(int *)0x9c = iVar6;
    *(undefined2 *)0x9e = uVar7;
    *(undefined2 *)((int)*(undefined4 *)0x94 + iVar4 * 7) = *(undefined2 *)(iVar6 + 3);
    return 2;
  }
  uVar7 = (undefined2)((ulong)*(undefined4 *)0x8c >> 0x10);
  iVar4 = (int)*(undefined4 *)0x8c;
  DEWR05_31_OCT_83_0002(*(undefined2 *)0xca,iVar4,uVar7);
  *(int *)0xb4 = iVar4;
  *(undefined2 *)0xb6 = uVar7;
  piVar2 = (int *)*(undefined4 *)0xd0;
  *(int *)0xd8 = *(int *)(iVar4 + 10) + *piVar2;
  *(int *)0xda = *(int *)((int)*(undefined4 *)0xb4 + 0xc) + ((int *)piVar2)[1];
  iVar6 = (int)((ulong)*(undefined4 *)0x8c >> 0x10);
  iVar4 = (int)*(undefined4 *)0x8c;
  DEFI18_31_OCT_83_005e
            (*(undefined2 *)0x1cb,0xd8,unaff_DS,0xac,unaff_DS,iVar4,iVar6,(int)*(undefined4 *)0x90,
             (int)((ulong)*(undefined4 *)0x90 >> 0x10));
  *(int *)0x9c = iVar4;
  *(int *)0x9e = iVar6;
  if (iVar6 == 0 && iVar4 == 0) {
    FUN_0027_0ac8();
    return 2;
  }
  cVar1 = *(char *)((int)*(undefined4 *)0x9c + 5);
  if ((cVar1 == '\x01') || (bVar9 = 0, cVar1 == '\a')) {
    if (*(int *)((int)*(undefined4 *)0x94 + *(int *)0xd4 * 7) ==
        *(int *)((int)*(undefined4 *)0x9c + 3)) {
      uVar8 = (undefined2)((ulong)*(undefined4 *)0x9c >> 0x10);
      uVar7 = (undefined2)*(undefined4 *)0x9c;
      DEFI07_31_OCT_83_0002(0xff,1,0,0,uVar7,uVar8);
      *(undefined2 *)0xb8 = uVar7;
      *(undefined2 *)0xba = uVar8;
      iVar6 = (int)((ulong)*(undefined4 *)0x90 >> 0x10);
      iVar4 = (int)*(undefined4 *)0x90;
      DEFI05_31_OCT_83_0002(iVar4,iVar6,uVar7,uVar8);
      *(int *)0xbc = iVar4;
      *(int *)0xbe = iVar6;
      if (iVar6 != 0 || iVar4 != 0) {
        uVar7 = (undefined2)((ulong)*(undefined4 *)0xb8 >> 0x10);
        iVar6 = (int)*(undefined4 *)0xb8;
        iVar4 = *(int *)(iVar6 + 10) + 1;
        *(int *)0xc0 = iVar4;
        iVar6 = *(int *)(iVar6 + 0xc) + 1;
        *(int *)0xc2 = iVar6;
        uVar7 = (undefined2)((ulong)*(undefined4 *)0xbc >> 0x10);
        iVar5 = (int)*(undefined4 *)0xbc;
        iVar3 = *(int *)(iVar5 + 3) + -2;
        *(int *)0xc6 = iVar3;
        bVar9 = 0;
        iVar5 = *(int *)(iVar5 + 5) + -2;
        *(int *)0xc4 = iVar5;
        iVar4 = DEFI20_14_JUL_83_0002
                          (*(undefined2 *)0xda,*(undefined2 *)0xd8,iVar3,iVar5,iVar6,iVar4);
        if ((((uint)bVar9 << 7 | iVar4 << 8) & 0x100) == 0) goto LAB_0027_0a5c;
      }
    }
  }
  else {
    iVar4 = DEDLTE_01_JUN_84_0146
                      (*(undefined2 *)0x1cc,(int)*(undefined4 *)0x94,
                       (int)((ulong)*(undefined4 *)0x94 >> 0x10),*(undefined2 *)0xca,
                       (int)*(undefined4 *)0x8c,(int)((ulong)*(undefined4 *)0x8c >> 0x10),
                       (int)*(undefined4 *)0x9c,(int)((ulong)*(undefined4 *)0x9c >> 0x10),
                       (int)*(undefined4 *)0x90,(int)((ulong)*(undefined4 *)0x90 >> 0x10));
    if ((((uint)bVar9 << 7 | iVar4 << 8) & 0x100) != 0) goto LAB_0027_0a5c;
  }
  FUN_0027_0ac8();
LAB_0027_0a5c:
  iVar4 = DEDLTE_01_JUN_84_03c7
                    (*(undefined2 *)0x82,0,*(undefined2 *)0x1cc,*(undefined2 *)0xca,0x88,unaff_DS,
                     0x8c,unaff_DS,0x9c,unaff_DS,(int)*(undefined4 *)0x90,
                     (int)((ulong)*(undefined4 *)0x90 >> 0x10));
  *(int *)0xc8 = iVar4;
  if (iVar4 != 2) {
    return *(int *)0xc8;
  }
  iVar4 = DEPG06_31_MAY_84_0002
                    ((int)*(undefined4 *)0x84,(int)((ulong)*(undefined4 *)0x84 >> 0x10),1,0xb0,
                     unaff_DS,0xac,unaff_DS,0xa8,unaff_DS,0x9c,unaff_DS,(int)*(undefined4 *)0x90,
                     (int)((ulong)*(undefined4 *)0x90 >> 0x10));
  *(int *)0xc8 = iVar4;
  if (-1 < iVar4) {
    return 2;
  }
  return iVar4;
}


// ---- FUN_0027_0ac8 @ 0027:0ac8

void __cdecl16near FUN_0027_0ac8(void)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 unaff_DS;
  
  iVar1 = *(int *)0xd4 * 7;
  uVar3 = (undefined2)((ulong)*(undefined4 *)0x94 >> 0x10);
  iVar2 = (int)*(undefined4 *)0x94;
  *(undefined1 *)(iVar2 + iVar1 + 4) = 5;
  *(undefined2 *)(iVar2 + iVar1) = 0;
  *(undefined2 *)(iVar2 + iVar1 + 2) = 0;
  *(undefined2 *)(iVar2 + iVar1 + 5) = 0;
  DEWR07_20_JUL_83_0002
            (*(undefined2 *)0x1cc,*(undefined2 *)0xca,(int)*(undefined4 *)0x8c,
             (int)((ulong)*(undefined4 *)0x8c >> 0x10),(int)*(undefined4 *)0x90,
             (int)((ulong)*(undefined4 *)0x90 >> 0x10));
  return;
}


// ---- FUN_0027_0b07 @ 0027:0b07

int FUN_0027_0b07(int param_1,uint param_2,undefined4 param_3,undefined4 param_4,undefined4 *param_5
                 ,undefined4 param_6)

{
  undefined4 uVar1;
  int iVar2;
  undefined2 uVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 unaff_DS;
  byte bVar8;
  
  uVar1 = *param_5;
  *(undefined2 *)0xdc = (int)uVar1;
  *(undefined2 *)0xde = (int)((ulong)uVar1 >> 0x10);
  uVar6 = (undefined2)((ulong)param_6 >> 0x10);
  iVar4 = (int)param_6;
  *(int *)0xe0 = iVar4 + 0x9c;
  *(undefined2 *)0xe2 = uVar6;
  iVar2 = DEDLTE_01_JUN_84_00a3
                    (0xf0,unaff_DS,0x1cd,unaff_DS,0xe4,unaff_DS,param_2,param_1,
                     (int)*(undefined4 *)0xdc,(int)((ulong)*(undefined4 *)0xdc >> 0x10));
  *(int *)0xfa = iVar2;
  bVar8 = 0;
  iVar5 = (int)param_3;
  uVar3 = (undefined2)((ulong)param_3 >> 0x10);
  if (iVar2 < 0) {
LAB_0027_0b87:
    bVar8 = 0;
    if (iVar2 < 0) goto LAB_0027_0be9;
    iVar2 = DEDLTE_01_JUN_84_0146
                      (param_2,(int)*(undefined4 *)0xf4,(int)((ulong)*(undefined4 *)0xf4 >> 0x10),
                       param_1,(int)*(undefined4 *)0xdc,(int)((ulong)*(undefined4 *)0xdc >> 0x10),
                       iVar5,uVar3,iVar4,uVar6);
    if ((((uint)bVar8 << 7 | iVar2 << 8) & 0x100) != 0) {
      return 2;
    }
  }
  else {
    iVar2 = DEFI20_14_JUL_83_0002
                      (*(undefined2 *)0xe6,*(undefined2 *)0xe4,*(undefined2 *)(iVar5 + 0xe),
                       *(undefined2 *)(iVar5 + 0xc),*(undefined2 *)(iVar5 + 10),
                       *(undefined2 *)(iVar5 + 8));
    if ((((uint)bVar8 << 7 | iVar2 << 8) & 0x100) != 0) {
      iVar2 = DEDLTE_01_JUN_84_0371
                        (0xf4,unaff_DS,(int)*(undefined4 *)0xdc,
                         (int)((ulong)*(undefined4 *)0xdc >> 0x10));
      *(int *)0xfa = iVar2;
      goto LAB_0027_0b87;
    }
  }
  *(undefined2 *)0xf2 = *(undefined2 *)((int)*(undefined4 *)0xe0 + 8);
  iVar2 = DEPG06_31_MAY_84_0002
                    (0xf2,unaff_DS,0,0xec,unaff_DS,(int)param_4,(int)((ulong)param_4 >> 0x10),0xe8,
                     unaff_DS,(undefined4 *)param_5,(int)((ulong)param_5 >> 0x10),iVar4,uVar6);
  *(int *)0xfa = iVar2;
LAB_0027_0be9:
  if (-1 < iVar2) {
    uVar7 = (undefined2)((ulong)*param_5 >> 0x10);
    uVar3 = (undefined2)*param_5;
    *(undefined2 *)0xdc = uVar3;
    *(undefined2 *)0xde = uVar7;
    iVar2 = DEDLTE_01_JUN_84_0371(0xf4,unaff_DS,uVar3,uVar7);
    *(int *)0xfa = iVar2;
  }
  if (iVar2 < 0) {
    return iVar2;
  }
  if ((param_2 & 1) == 0) {
    *(undefined2 *)0xf8 = 1;
  }
  else {
    *(undefined2 *)0xf8 = 0;
  }
  iVar2 = param_1 * 2 + *(int *)0xf8;
  *(int *)0xf8 = iVar2;
  iVar2 = iVar2 * 7;
  uVar3 = (undefined2)((ulong)*(undefined4 *)0xf4 >> 0x10);
  iVar5 = (int)*(undefined4 *)0xf4;
  *(undefined2 *)(iVar5 + iVar2) = 0;
  *(undefined2 *)(iVar5 + iVar2 + 2) = 0;
  *(undefined1 *)(iVar5 + iVar2 + 4) = 5;
  *(undefined2 *)(iVar5 + iVar2 + 5) = 0;
  uVar6 = DEWR06_20_JUL_83_0002(*(undefined2 *)0x1cd,iVar4,uVar6);
  *(undefined2 *)0xf0 = uVar6;
  iVar2 = DEDLTE_01_JUN_84_02ff
                    (uVar6,param_2,param_1,(int)*(undefined4 *)0xdc,
                     (int)((ulong)*(undefined4 *)0xdc >> 0x10));
  *(int *)0xfa = iVar2;
  if (-1 < iVar2) {
    return 2;
  }
  return iVar2;
}


// ---- FUN_0027_0c7d @ 0027:0c7d

uint FUN_0027_0c7d(undefined2 param_1,undefined2 param_2,undefined4 param_3,undefined4 *param_4,
                  undefined4 param_5)

{
  undefined4 uVar1;
  uint uVar2;
  byte bVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  bool bVar8;
  
  uVar1 = *param_4;
  *(undefined2 *)0x100 = (int)uVar1;
  *(undefined2 *)0x102 = (int)((ulong)uVar1 >> 0x10);
  iVar5 = (int)((ulong)param_3 >> 0x10);
  iVar4 = (int)param_3;
  DEFI07_31_OCT_83_0002(0xff,6,0,0,iVar4,iVar5);
  *(int *)0xfc = iVar4;
  *(int *)0xfe = iVar5;
  if (iVar5 == 0 && iVar4 == 0) {
    uVar2 = 0xfe9c;
  }
  else {
    uVar6 = (undefined2)((ulong)*(undefined4 *)0xfc >> 0x10);
    iVar4 = (int)*(undefined4 *)0xfc;
    *(undefined2 *)0x106 = *(undefined2 *)(iVar4 + 0x10);
    UTARI2_0002(0x12,iVar4,uVar6);
    *(int *)0xfc = iVar4;
    *(undefined2 *)0xfe = uVar6;
LAB_0027_0cd6:
    do {
      if (*(int *)0x106 == 0) {
        return 2;
      }
      iVar4 = *(int *)0x106 + -1;
      *(int *)0x106 = iVar4;
      uVar6 = (undefined2)((ulong)param_5 >> 0x10);
      if (*(char *)((int)*(undefined4 *)0xfc + iVar4 * 0xe + 4) == '\x05') {
        bVar3 = (byte)((uint)&param_1 >> 8);
        uVar7 = CONCAT11(bVar3,0xff);
        uVar2 = DEDLTE_01_JUN_84_03c7
                          ((uint)bVar3 << 8,uVar7,uVar7,*(undefined2 *)0x106,&param_1,unaff_SS,
                           &param_3,unaff_SS,(undefined4 *)param_4,(int)((ulong)param_4 >> 0x10),
                           (int)param_5,uVar6);
LAB_0027_0d5f:
        *(uint *)0x104 = uVar2;
        if (0x7fff < uVar2) {
          return uVar2;
        }
      }
      else {
        uVar7 = (undefined2)((ulong)*(undefined4 *)0xfc >> 0x10);
        iVar4 = (int)*(undefined4 *)0xfc;
        if ((*(char *)(iVar4 + *(int *)0x106 * 0xe + 4) == '\x01') &&
           (*(int *)((int)*(undefined4 *)0x100 + 3) == *(int *)(iVar4 + *(int *)0x106 * 0xe))) {
          uVar2 = FUN_0027_0b07(*(undefined2 *)0x106,CONCAT11((char)((uint)&param_1 >> 8),0xff),
                                (int)*(undefined4 *)0x100,(int)((ulong)*(undefined4 *)0x100 >> 0x10)
                                ,&param_1,unaff_SS,&param_3,unaff_SS,(int)param_5,uVar6);
          goto LAB_0027_0d5f;
        }
      }
      uVar6 = (undefined2)((ulong)param_5 >> 0x10);
      if (*(char *)((int)*(undefined4 *)0xfc + *(int *)0x106 * 0xe + 0xb) == '\x05') {
        uVar2 = DEDLTE_01_JUN_84_03c7
                          (&stack0x0000,0xff,&stack0x0000,*(undefined2 *)0x106,&param_1,unaff_SS,
                           &param_3,unaff_SS,(undefined4 *)param_4,(int)((ulong)param_4 >> 0x10),
                           (int)param_5,uVar6);
      }
      else {
        uVar7 = (undefined2)((ulong)*(undefined4 *)0xfc >> 0x10);
        iVar4 = (int)*(undefined4 *)0xfc;
        bVar8 = false;
        if (*(char *)(iVar4 + *(int *)0x106 * 0xe + 0xb) == '\x01') {
          bVar8 = *(int *)((int)*(undefined4 *)0x100 + 3) ==
                  *(int *)(iVar4 + *(int *)0x106 * 0xe + 7);
        }
        if (!bVar8) goto LAB_0027_0cd6;
        uVar2 = FUN_0027_0b07(*(undefined2 *)0x106,&stack0x0000,(int)*(undefined4 *)0x100,
                              (int)((ulong)*(undefined4 *)0x100 >> 0x10),&param_1,unaff_SS,&param_3,
                              unaff_SS,(int)param_5,uVar6);
      }
      *(uint *)0x104 = uVar2;
    } while (-1 < (int)uVar2);
  }
  return uVar2;
}


// ---- DEDLTE_01_JUN_84_0e00 @ 0027:0e00

undefined2 __stdcall16far
DEDLTE_01_JUN_84_0e00(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined4 param_4)

{
  undefined2 uVar1;
  int iVar2;
  uint uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  byte bVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  
  uVar1 = DAT_0027_0000;
  *(undefined2 *)0x10c = 0;
  *(undefined2 *)0x10e = 0;
  *(undefined2 *)0x110 = 0;
  *(undefined2 *)0x112 = 0;
  *(undefined2 *)0x10a = 0;
  uVar8 = 0;
  uVar7 = 0;
  while( true ) {
    uVar5 = (undefined2)((ulong)param_4 >> 0x10);
    uVar4 = (undefined2)param_4;
    DEFI10_14_MAY_84_0002(param_1,uVar4,uVar5,0x10a,uVar1,uVar7,uVar8);
    *(undefined2 *)0x10c = uVar4;
    *(undefined2 *)0x10e = uVar5;
    uVar8 = (undefined2)((ulong)param_4 >> 0x10);
    uVar7 = (undefined2)param_4;
    DEFI08_31_OCT_83_0002(uVar7,uVar8,*(undefined2 *)0x10a);
    *(undefined2 *)0x110 = uVar7;
    *(undefined2 *)0x112 = uVar8;
    if (((int)((ulong)*(undefined4 *)0x10c >> 0x10) == 0 && (int)*(undefined4 *)0x10c == 0) ||
       (bVar6 = 0, *(int *)0x112 == 0 && *(int *)0x110 == 0)) break;
    iVar2 = FUN_0027_1182((int)*(undefined4 *)0x10c,(int)((ulong)*(undefined4 *)0x10c >> 0x10),
                          (int)param_4,(int)((ulong)param_4 >> 0x10));
    if ((((uint)bVar6 << 7 | iVar2 << 8) & 0x100) == 0) {
      uVar3 = FUN_0027_0c7d((int)*(undefined4 *)0x110,(int)((ulong)*(undefined4 *)0x110 >> 0x10),
                            (int)*(undefined4 *)0x10c,(int)((ulong)*(undefined4 *)0x10c >> 0x10),
                            &param_2,unaff_SS,(int)param_4,(int)((ulong)param_4 >> 0x10));
      *(uint *)0x108 = uVar3;
      if (0x7fff < uVar3) {
        DEPG05_20_JUL_83_0002(0,0,0,0,(int)param_4,(int)((ulong)param_4 >> 0x10));
        return *(undefined2 *)0x108;
      }
    }
    uVar8 = (undefined2)((ulong)*(undefined4 *)0x10c >> 0x10);
    uVar7 = (undefined2)*(undefined4 *)0x10c;
  }
  return 2;
}


// ---- FUN_0027_0ec4 @ 0027:0ec4

uint FUN_0027_0ec4(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined4 param_4,
                  undefined4 param_5,undefined4 param_6,undefined4 param_7,int param_8,
                  undefined4 *param_9,undefined4 param_10)

{
  uint uVar1;
  undefined2 uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 unaff_DS;
  
  uVar4 = (undefined2)((ulong)param_10 >> 0x10);
  uVar1 = DEPG06_31_MAY_84_0002
                    ((int)param_4,(int)((ulong)param_4 >> 0x10),0xffff,(int)param_5,
                     (int)((ulong)param_5 >> 0x10),(int)param_6,(int)((ulong)param_6 >> 0x10),
                     (int)param_7,(int)((ulong)param_7 >> 0x10),(undefined4 *)param_9,
                     (int)((ulong)param_9 >> 0x10),(int)param_10,uVar4);
  *(uint *)0x118 = uVar1;
  if (uVar1 < 0x8000) {
    uVar5 = (undefined2)((ulong)*param_9 >> 0x10);
    uVar2 = (undefined2)*param_9;
    DEFI07_31_OCT_83_0002(0xff,6,0,0,uVar2,uVar5);
    *(undefined2 *)0x114 = uVar2;
    *(undefined2 *)0x116 = uVar5;
    UTARI2_0002(0x12,uVar2,uVar5);
    *(undefined2 *)0x114 = uVar2;
    *(undefined2 *)0x116 = uVar5;
    DEWR07_20_JUL_83_0002
              (param_1,param_8,(int)*param_9,(int)((ulong)*param_9 >> 0x10),(int)param_10,uVar4);
    if ((char)param_1 == -1) {
      param_8 = param_8 * 0xe;
      uVar4 = (undefined2)((ulong)*(undefined4 *)0x114 >> 0x10);
      iVar3 = (int)*(undefined4 *)0x114;
      *(undefined2 *)(iVar3 + param_8) = 0;
      *(undefined2 *)(iVar3 + param_8 + 5) = 0;
      *(undefined2 *)(iVar3 + param_8 + 2) = 0;
      *(undefined1 *)(iVar3 + param_8 + 4) = 5;
    }
    else {
      param_8 = param_8 * 0xe;
      uVar4 = (undefined2)((ulong)*(undefined4 *)0x114 >> 0x10);
      iVar3 = (int)*(undefined4 *)0x114;
      *(undefined2 *)(iVar3 + param_8 + 7) = 0;
      *(undefined2 *)(iVar3 + param_8 + 0xc) = 0;
      *(undefined2 *)(iVar3 + param_8 + 9) = 0;
      *(undefined1 *)(iVar3 + param_8 + 0xb) = 5;
    }
    uVar1 = 2;
  }
  return uVar1;
}


// ---- FUN_0027_0f98 @ 0027:0f98

undefined1 FUN_0027_0f98(void)

{
  return 0xff;
}


// ---- FUN_0027_0fe4 @ 0027:0fe4

int FUN_0027_0fe4(undefined2 param_1,undefined4 param_2,undefined4 param_3,int param_4,
                 undefined2 param_5,undefined2 param_6,undefined4 param_7,undefined4 param_8)

{
  char cVar1;
  uint uVar2;
  undefined2 uVar3;
  undefined1 uVar4;
  int iVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  bool bVar10;
  undefined2 uVar9;
  
  iVar5 = param_7._2_2_;
  bVar10 = true;
  iVar6 = 0;
  if (param_7._2_2_ == 0 && (int)param_7 == 0) goto LAB_0027_1047;
  *(undefined2 *)0x138 = 0;
  *(undefined2 *)0x13a = 0;
  *(undefined2 *)0x13c = 0;
  *(undefined2 *)0x13e = 0;
  *(undefined2 *)0x134 = 0;
  *(undefined2 *)0x136 = 2;
  iVar6 = (int)param_7;
  DEFI07_31_OCT_83_0002(0xff,6,0,0,(int)param_7,param_7._2_2_);
  *(int *)0x12e = iVar6;
  *(int *)0x130 = iVar5;
  *(undefined2 *)0x132 = *(undefined2 *)(iVar6 + 0x10);
  UTARI2_0002(0x12,iVar6,iVar5);
  *(int *)0x12e = iVar6;
  *(int *)0x130 = iVar5;
  do {
    iVar6 = *(int *)0x132;
    bVar10 = iVar6 == 0;
LAB_0027_1047:
    if (bVar10) {
      return 2;
    }
    *(int *)0x132 = iVar6 + -1;
    uVar4 = 0;
    iVar6 = (iVar6 + -1) * 0xe;
    uVar7 = (undefined2)((ulong)*(undefined4 *)0x12e >> 0x10);
    iVar5 = (int)*(undefined4 *)0x12e;
    uVar3 = (undefined2)param_2;
    uVar8 = (undefined2)((ulong)param_2 >> 0x10);
    uVar9 = (undefined2)((ulong)param_3 >> 0x10);
    if (((*(int *)(iVar5 + iVar6) == param_4) && (*(char *)(iVar5 + iVar6 + 4) != '\x05')) &&
       (cVar1 = DEDLTE_01_JUN_84_0146
                          (CONCAT11((char)((uint)iVar6 >> 8),0xff),(int)*(undefined4 *)0x12e,
                           (int)((ulong)*(undefined4 *)0x12e >> 0x10),*(undefined2 *)0x132,
                           (int)param_7,(int)((ulong)param_7 >> 0x10),uVar3,uVar8,(int)param_8,
                           (int)((ulong)param_8 >> 0x10)), cVar1 == '\0')) {
      cVar1 = FUN_0027_0f98(0xff,param_1,param_4,*(undefined2 *)0x132,(int)param_7,
                            (int)((ulong)param_7 >> 0x10),(int)param_8,(int)((ulong)param_8 >> 0x10)
                           );
      if (cVar1 == -1) {
        uVar7 = FUN_0027_0ec4(CONCAT11(uVar4,0xff),uVar3,uVar8,(int)param_3,uVar9,0x13c,unaff_DS,
                              &param_5,unaff_SS,0x138,unaff_DS,*(undefined2 *)0x132,&param_7,
                              unaff_SS,(int)param_8,(int)((ulong)param_8 >> 0x10));
        *(undefined2 *)0x136 = uVar7;
      }
    }
    uVar2 = *(int *)0x132 * 0xe;
    uVar7 = (undefined2)((ulong)*(undefined4 *)0x12e >> 0x10);
    iVar6 = (int)*(undefined4 *)0x12e;
    if (((*(int *)(iVar6 + uVar2 + 7) == param_4) && (*(char *)(iVar6 + uVar2 + 0xb) != '\x05')) &&
       ((uVar2 = DEDLTE_01_JUN_84_0146
                           (uVar2 & 0xff00,(int)*(undefined4 *)0x12e,
                            (int)((ulong)*(undefined4 *)0x12e >> 0x10),*(undefined2 *)0x132,
                            (int)param_7,(int)((ulong)param_7 >> 0x10),uVar3,uVar8,(int)param_8,
                            (int)((ulong)param_8 >> 0x10)), (char)uVar2 == '\0' &&
        (cVar1 = FUN_0027_0f98(uVar2 & 0xff00,param_1,param_4,*(undefined2 *)0x132,(int)param_7,
                               (int)((ulong)param_7 >> 0x10),(int)param_8,
                               (int)((ulong)param_8 >> 0x10)), cVar1 == -1)))) {
      uVar3 = FUN_0027_0ec4(0x100,uVar3,uVar8,(int)param_3,uVar9,0x13c,unaff_DS,&param_5,unaff_SS,
                            0x138,unaff_DS,*(undefined2 *)0x132,&param_7,unaff_SS,(int)param_8,
                            (int)((ulong)param_8 >> 0x10));
      *(undefined2 *)0x136 = uVar3;
    }
  } while (1 < *(int *)0x136);
  return *(int *)0x136;
}


// ---- FUN_0027_1182 @ 0027:1182

uint FUN_0027_1182(undefined2 param_1,undefined2 param_2,undefined4 param_3)

{
  uint uVar1;
  char *pcVar2;
  char *pcVar3;
  uint uVar4;
  undefined4 uVar5;
  int iVar6;
  int iVar7;
  char *pcVar8;
  char *pcVar9;
  undefined2 uVar10;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  bool bVar11;
  
  uVar10 = (undefined2)((ulong)param_3 >> 0x10);
  *(int *)0x14a = (int)param_3 + 0x9c;
  *(undefined2 *)0x14c = uVar10;
  uVar5 = *(undefined4 *)((int)param_3 + 0x9c);
  *(undefined2 *)0x140 = (int)uVar5;
  *(undefined2 *)0x142 = (int)((ulong)uVar5 >> 0x10);
  *(undefined2 *)0x148 = 0;
  do {
    uVar1 = *(uint *)0x148;
    uVar4 = *(uint *)((int)*(undefined4 *)0x14a + 8);
    bVar11 = uVar4 == uVar1;
    if (uVar4 <= uVar1) {
      return uVar1 & 0xff00;
    }
    pcVar8 = (char *)((int)*(undefined4 *)0x140 + uVar1 * 0x10);
    pcVar9 = (char *)&param_1;
    iVar6 = 4;
    do {
      iVar7 = iVar6;
      iVar6 = iVar7;
      if (iVar7 == 0) goto LAB_0027_11d8;
      do {
        if (iVar6 == 0) break;
        iVar6 = iVar6 + -1;
        pcVar3 = pcVar9;
        pcVar9 = pcVar9 + 1;
        pcVar2 = pcVar8;
        pcVar8 = pcVar8 + 1;
        bVar11 = *pcVar2 == *pcVar3;
      } while (bVar11);
    } while (bVar11);
    iVar7 = iVar7 - iVar6;
LAB_0027_11d8:
    if (iVar7 == 0) {
      return CONCAT11((char)(uVar1 * 0x10 >> 8),0xff);
    }
    *(int *)0x148 = *(int *)0x148 + 1;
  } while( true );
}


// ---- DEDLTE_01_JUN_84_11ef @ 0027:11ef

uint __stdcall16far DEDLTE_01_JUN_84_11ef(undefined2 param_1,undefined2 param_2,undefined4 param_3)

{
  uint uVar1;
  char *pcVar2;
  char *pcVar3;
  uint uVar4;
  undefined4 uVar5;
  undefined2 uVar6;
  int iVar7;
  int iVar8;
  char *pcVar9;
  char *pcVar10;
  undefined2 uVar11;
  undefined2 unaff_SS;
  bool bVar12;
  
  uVar6 = DAT_0027_0000;
  uVar11 = (undefined2)((ulong)param_3 >> 0x10);
  *(int *)0x15c = (int)param_3 + 0x9c;
  *(undefined2 *)0x15e = uVar11;
  uVar5 = *(undefined4 *)((int)param_3 + 0x9c);
  *(undefined2 *)0x14e = (int)uVar5;
  *(undefined2 *)0x150 = (int)((ulong)uVar5 >> 0x10);
  *(undefined2 *)0x15a = 0;
  do {
    uVar1 = *(uint *)0x15a;
    uVar4 = *(uint *)((int)*(undefined4 *)0x15c + 8);
    bVar12 = uVar4 == uVar1;
    if (uVar4 <= uVar1) {
      return uVar1 & 0xff00;
    }
    pcVar9 = (char *)((int)*(undefined4 *)0x14e + uVar1 * 0x10 + 8);
    pcVar10 = (char *)&param_1;
    iVar7 = 4;
    do {
      iVar8 = iVar7;
      iVar7 = iVar8;
      if (iVar8 == 0) goto LAB_0027_124c;
      do {
        if (iVar7 == 0) break;
        iVar7 = iVar7 + -1;
        pcVar3 = pcVar10;
        pcVar10 = pcVar10 + 1;
        pcVar2 = pcVar9;
        pcVar9 = pcVar9 + 1;
        bVar12 = *pcVar2 == *pcVar3;
      } while (bVar12);
    } while (bVar12);
    iVar8 = iVar8 - iVar7;
LAB_0027_124c:
    if (iVar8 == 0) {
LAB_0027_1279:
      uVar5 = *(undefined4 *)((int)*(undefined4 *)0x14e + *(int *)0x15a * 0x10 + 8);
      *(undefined2 *)0x156 = (int)uVar5;
      *(undefined2 *)0x158 = (int)((ulong)uVar5 >> 0x10);
      return CONCAT11((char)((ulong)uVar5 >> 8),0xff);
    }
    pcVar9 = (char *)((int)*(undefined4 *)0x14e + uVar1 * 0x10);
    pcVar10 = (char *)&param_1;
    bVar12 = false;
    iVar7 = 4;
    do {
      iVar8 = iVar7;
      iVar7 = iVar8;
      if (iVar8 == 0) goto LAB_0027_1272;
      do {
        if (iVar7 == 0) break;
        iVar7 = iVar7 + -1;
        pcVar3 = pcVar10;
        pcVar10 = pcVar10 + 1;
        pcVar2 = pcVar9;
        pcVar9 = pcVar9 + 1;
        bVar12 = *pcVar2 == *pcVar3;
      } while (bVar12);
    } while (bVar12);
    iVar8 = iVar8 - iVar7;
LAB_0027_1272:
    if (iVar8 == 0) goto LAB_0027_1279;
    *(int *)0x15a = *(int *)0x15a + 1;
  } while( true );
}


// ---- DEDLTE_01_JUN_84_12a4 @ 0027:12a4

int __stdcall16far
DEDLTE_01_JUN_84_12a4
          (undefined2 param_1,undefined4 param_2,undefined4 param_3,undefined2 param_4,
          undefined2 param_5,undefined4 param_6,undefined4 param_7)

{
  undefined4 uVar1;
  undefined2 uVar2;
  char cVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  bool bVar8;
  
  uVar2 = DAT_0027_0000;
  iVar4 = (int)param_7;
  uVar6 = (undefined2)((ulong)param_7 >> 0x10);
  bVar8 = true;
  if (param_6._2_2_ == 0 && (int)param_6 == 0) goto LAB_0027_131f;
  uVar1 = *(undefined4 *)(iVar4 + 2);
  *(undefined2 *)0x16c = (int)uVar1;
  *(undefined2 *)0x16e = (int)((ulong)uVar1 >> 0x10);
  *(undefined2 *)0x164 = 0;
  *(undefined2 *)0x166 = 0;
  *(undefined2 *)0x168 = 0;
  *(undefined2 *)0x16a = 0;
  *(undefined2 *)0x160 = 0;
  *(undefined2 *)0x162 = 2;
  while( true ) {
    iVar5 = iVar4;
    DEFI10_14_MAY_84_0002
              (0x103,iVar4,uVar6,0x160,uVar2,(int)*(undefined4 *)0x164,
               (int)((ulong)*(undefined4 *)0x164 >> 0x10));
    *(int *)0x164 = iVar5;
    *(undefined2 *)0x166 = uVar6;
    iVar5 = iVar4;
    DEFI08_31_OCT_83_0002(iVar4,uVar6,*(undefined2 *)0x160);
    *(int *)0x168 = iVar5;
    *(undefined2 *)0x16a = uVar6;
    bVar8 = *(int *)0x166 == 0 && *(int *)0x164 == 0;
LAB_0027_131f:
    if (bVar8) break;
    cVar3 = FUN_0027_1182((int)*(undefined4 *)0x164,(int)((ulong)*(undefined4 *)0x164 >> 0x10),iVar4
                          ,uVar6);
    if (cVar3 == '\0') {
      uVar7 = (undefined2)((ulong)*(undefined4 *)0x16c >> 0x10);
      iVar5 = (int)*(undefined4 *)0x16c;
      *(undefined1 *)0x1cf = *(undefined1 *)(iVar5 + 3);
      *(undefined1 *)(iVar5 + 3) = 0;
      iVar5 = FUN_0027_0fe4(param_1,(int)param_2,(int)((ulong)param_2 >> 0x10),(int)param_3,
                            (int)((ulong)param_3 >> 0x10),*(undefined2 *)((int)param_6 + 3),
                            (int)*(undefined4 *)0x168,(int)((ulong)*(undefined4 *)0x168 >> 0x10),
                            (int)*(undefined4 *)0x164,(int)((ulong)*(undefined4 *)0x164 >> 0x10),
                            iVar4,uVar6);
      *(int *)0x162 = iVar5;
      *(undefined1 *)((int)*(undefined4 *)0x16c + 3) = *(undefined1 *)0x1cf;
      if (iVar5 < 0) {
        return iVar5;
      }
    }
  }
  return 2;
}


// ---- DEDLTE_01_JUN_84_138c @ 0027:138c

uint __stdcall16far
DEDLTE_01_JUN_84_138c
          (undefined2 param_1,undefined4 param_2,undefined2 param_3,undefined2 param_4,
          undefined4 param_5,undefined4 param_6)

{
  undefined2 uVar1;
  char cVar2;
  uint uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  
  uVar1 = DAT_0027_0000;
  if (param_5._2_2_ != 0 || (int)param_5 != 0) {
    *(undefined2 *)0x170 = 1;
    *(undefined2 *)0x178 = 0;
    uVar8 = 0;
    uVar7 = 0;
    while( true ) {
      uVar6 = (undefined2)((ulong)param_6 >> 0x10);
      uVar4 = (undefined2)param_6;
      uVar9 = uVar4;
      DEFI10_14_MAY_84_0002(0x103,uVar4,uVar6,0x178,uVar1,uVar7,uVar8);
      *(undefined2 *)0x17c = uVar9;
      *(undefined2 *)0x17e = uVar6;
      uVar7 = uVar4;
      DEFI08_31_OCT_83_0002(uVar4,uVar6,*(undefined2 *)0x178);
      *(undefined2 *)0x180 = uVar7;
      *(undefined2 *)0x182 = uVar6;
      uVar7 = (undefined2)((ulong)param_2 >> 0x10);
      if (((int)((ulong)*(undefined4 *)0x17c >> 0x10) == 0 && (int)*(undefined4 *)0x17c == 0) ||
         (*(int *)0x182 == 0 && *(int *)0x180 == 0)) break;
      cVar2 = DEPG04_01_JUN_84_0002
                        ((int)*(undefined4 *)0x17c,(int)((ulong)*(undefined4 *)0x17c >> 0x10),uVar4,
                         uVar6);
      if (cVar2 == '\0') {
        uVar3 = FUN_0027_0fe4(param_1,(int)param_2,uVar7,0x170,uVar1,
                              *(undefined2 *)((int)param_5 + 3),(int)*(undefined4 *)0x180,
                              (int)((ulong)*(undefined4 *)0x180 >> 0x10),(int)*(undefined4 *)0x17c,
                              (int)((ulong)*(undefined4 *)0x17c >> 0x10),uVar4,uVar6);
        *(uint *)0x17a = uVar3;
        if (0x7fff < uVar3) {
          return uVar3;
        }
      }
      uVar8 = (undefined2)((ulong)*(undefined4 *)0x17c >> 0x10);
      uVar7 = (undefined2)*(undefined4 *)0x17c;
    }
    *(undefined2 *)0x178 = 0;
    uVar9 = 0;
    uVar8 = 0;
    while( true ) {
      uVar5 = uVar4;
      DEFI10_14_MAY_84_0002(0x104,uVar4,uVar6,0x178,uVar1,uVar8,uVar9);
      *(undefined2 *)0x17c = uVar5;
      *(undefined2 *)0x17e = uVar6;
      uVar8 = uVar4;
      DEFI08_31_OCT_83_0002(uVar4,uVar6,*(undefined2 *)0x178);
      *(undefined2 *)0x180 = uVar8;
      *(undefined2 *)0x182 = uVar6;
      if (((int)((ulong)*(undefined4 *)0x17c >> 0x10) == 0 && (int)*(undefined4 *)0x17c == 0) ||
         (*(int *)0x182 == 0 && *(int *)0x180 == 0)) break;
      cVar2 = DEPG04_01_JUN_84_0002
                        ((int)*(undefined4 *)0x17c,(int)((ulong)*(undefined4 *)0x17c >> 0x10),uVar4,
                         uVar6);
      if (cVar2 == '\0') {
        uVar3 = FUN_0027_0fe4(param_1,(int)param_2,uVar7,0x170,uVar1,
                              *(undefined2 *)((int)param_5 + 3),(int)*(undefined4 *)0x180,
                              (int)((ulong)*(undefined4 *)0x180 >> 0x10),(int)*(undefined4 *)0x17c,
                              (int)((ulong)*(undefined4 *)0x17c >> 0x10),uVar4,uVar6);
        *(uint *)0x17a = uVar3;
        if ((int)uVar3 < 0) {
          return uVar3;
        }
      }
      uVar9 = (undefined2)((ulong)*(undefined4 *)0x17c >> 0x10);
      uVar8 = (undefined2)*(undefined4 *)0x17c;
    }
  }
  return 2;
}


// ---- FUN_0027_14ed @ 0027:14ed

int FUN_0027_14ed(undefined2 param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
                 undefined4 param_5)

{
  int iVar1;
  undefined4 uVar2;
  char cVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  undefined2 unaff_DS;
  
  uVar7 = (undefined2)((ulong)param_5 >> 0x10);
  iVar5 = (int)param_5;
  uVar2 = *(undefined4 *)(iVar5 + 2);
  *(undefined2 *)0x18e = (int)uVar2;
  *(undefined2 *)0x190 = (int)((ulong)uVar2 >> 0x10);
  if (param_4._2_2_ == 0 && (int)param_4 == 0) {
LAB_0027_169a:
    iVar4 = 2;
  }
  else {
    iVar4 = (int)param_4;
    DEFI07_31_OCT_83_0002(0xff,6,0,0,(int)param_4,param_4._2_2_);
    *(int *)0x18a = iVar4;
    *(int *)0x18c = param_4._2_2_;
    if (param_4._2_2_ == 0 && iVar4 == 0) {
      iVar4 = -0x126;
    }
    else {
      uVar8 = (undefined2)((ulong)*(undefined4 *)0x18a >> 0x10);
      iVar4 = (int)*(undefined4 *)0x18a;
      *(undefined2 *)0x192 = *(undefined2 *)(iVar4 + 0x10);
      UTARI2_0002(0x12,iVar4,uVar8);
      *(int *)0x18a = iVar4;
      *(undefined2 *)0x18c = uVar8;
      *(undefined2 *)0x188 = 1;
      *(undefined2 *)0x194 = 2;
      if (*(char *)((int)param_4 + 5) != '\x04') goto LAB_0027_158f;
      iVar4 = DEDLTE_01_JUN_84_12a4
                        (param_1,(int)param_2,(int)((ulong)param_2 >> 0x10),0x188,unaff_DS,
                         (int)param_3,(int)((ulong)param_3 >> 0x10),(int)param_4,param_4._2_2_,iVar5
                         ,uVar7);
      *(int *)0x194 = iVar4;
      while (-1 < iVar4) {
LAB_0027_158f:
        if (*(int *)0x192 == 0) goto LAB_0027_169a;
        iVar4 = *(int *)0x192 + -1;
        *(int *)0x192 = iVar4;
        iVar4 = iVar4 * 0xe;
        cVar3 = *(char *)((int)*(undefined4 *)0x18a + iVar4 + 4);
        if ((cVar3 != '\x05') && (cVar3 != '\x03')) {
          uVar8 = (undefined2)((ulong)*(undefined4 *)0x18a >> 0x10);
          iVar6 = (int)*(undefined4 *)0x18a;
          DEFI12_31_OCT_83_0002(*(undefined2 *)(iVar6 + iVar4),0x19a,unaff_DS,iVar5,uVar7);
          *(int *)0x196 = iVar6;
          *(undefined2 *)0x198 = uVar8;
          cVar3 = DEDLTE_01_JUN_84_11ef
                            ((int)*(undefined4 *)0x196,(int)((ulong)*(undefined4 *)0x196 >> 0x10),
                             iVar5,uVar7);
          if (cVar3 == '\0') {
            uVar8 = DEPG06_31_MAY_84_0002
                              (0x188,unaff_DS,0xffff,0x1a2,unaff_DS,0x19a,unaff_DS,0x19e,unaff_DS,
                               0x196,unaff_DS,iVar5,uVar7);
            *(undefined2 *)0x194 = uVar8;
          }
        }
        iVar4 = *(int *)0x192 * 0xe;
        uVar8 = (undefined2)((ulong)*(undefined4 *)0x18a >> 0x10);
        iVar6 = (int)*(undefined4 *)0x18a;
        cVar3 = *(char *)(iVar6 + iVar4 + 0xb);
        if (((cVar3 != '\x05') && (cVar3 != '\x03')) &&
           (iVar1 = *(int *)(iVar6 + iVar4 + 7), *(int *)(iVar6 + iVar4) != iVar1)) {
          uVar8 = 0x19a;
          DEFI12_31_OCT_83_0002(iVar1,0x19a,unaff_DS,iVar5,uVar7);
          *(undefined2 *)0x196 = uVar8;
          *(undefined2 *)0x198 = uVar7;
          cVar3 = DEDLTE_01_JUN_84_11ef
                            ((int)*(undefined4 *)0x196,(int)((ulong)*(undefined4 *)0x196 >> 0x10),
                             iVar5,uVar7);
          if (cVar3 == '\0') {
            uVar8 = DEPG06_31_MAY_84_0002
                              (0x188,unaff_DS,0xffff,0x1a2,unaff_DS,0x19a,unaff_DS,0x19e,unaff_DS,
                               0x196,unaff_DS,iVar5,uVar7);
            *(undefined2 *)0x194 = uVar8;
          }
        }
        iVar4 = *(int *)0x194;
      }
    }
  }
  return iVar4;
}


// ---- DEDLTE_01_JUN_84_16a1 @ 0027:16a1

undefined2 __stdcall16far
DEDLTE_01_JUN_84_16a1(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  undefined4 uVar1;
  int *piVar2;
  undefined2 uVar3;
  uint uVar4;
  int iVar5;
  int iVar6;
  int *piVar7;
  int iVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  int iVar11;
  
  uVar3 = DAT_0027_0000;
  uVar9 = (undefined2)((ulong)param_3 >> 0x10);
  iVar6 = (int)param_3;
  *(int *)0x1b8 = iVar6 + 0x9c;
  *(undefined2 *)0x1ba = uVar9;
  uVar1 = *(undefined4 *)(iVar6 + 2);
  *(undefined2 *)0x1b4 = (int)uVar1;
  *(undefined2 *)0x1b6 = (int)((ulong)uVar1 >> 0x10);
  if (param_2._2_2_ == 0 && (int)param_2 == 0) {
    *(undefined2 *)((int)*(undefined4 *)0x1b8 + 8) = 0;
    return 0xfedb;
  }
  piVar2 = (int *)*(undefined4 *)(iVar6 + 0x9c);
  uVar10 = (undefined2)((ulong)piVar2 >> 0x10);
  piVar7 = (int *)piVar2;
  *(int *)0x1a8 = (int)piVar7;
  *(undefined2 *)0x1aa = uVar10;
  *piVar2 = (int)param_2;
  piVar7[1] = param_2._2_2_;
  iVar11 = (int)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  piVar7[2] = iVar5;
  piVar7[3] = iVar11;
  piVar7[4] = 0;
  piVar7[5] = 0;
  piVar7[6] = 0;
  piVar7[7] = 0;
  *(undefined2 *)((int)*(undefined4 *)0x1b8 + 8) = 1;
  if (*(char *)((int)param_2 + 5) == '\x02') {
    iVar8 = (int)param_2;
    UTARI2_0002(*(undefined2 *)((int)param_2 + 1),(int)param_2,param_2._2_2_);
    *(int *)0x1b0 = iVar8;
    *(int *)0x1b2 = param_2._2_2_;
    uVar1 = *(undefined4 *)(iVar6 + 0x74);
    *(undefined2 *)0x1ac = (int)uVar1;
    *(undefined2 *)0x1ae = (int)((ulong)uVar1 >> 0x10);
    piVar2 = (int *)((int)*(undefined4 *)0x1ac + *(int *)((int)*(undefined4 *)0x1b0 + 0xe) * 0x1a +
                    0x16);
    *piVar2 = *piVar2 + -1;
  }
  if ((*(byte *)*(undefined4 *)0x1b4 & 1) == 0) {
    uVar10 = DEDSTB_11_FEB_85_0076((int)param_2,param_2._2_2_,iVar5,iVar11,iVar6,uVar9);
  }
  else {
    if ((*(char *)((int)param_2 + 5) == '\x03') || (*(char *)((int)param_2 + 5) == '\x04')) {
      uVar10 = FUN_0027_14ed(0,0,0,iVar5,iVar11,(int)param_2,param_2._2_2_,iVar6,uVar9);
    }
    else {
      uVar10 = DEDLTE_01_JUN_84_138c(0,0,0,iVar5,iVar11,(int)param_2,param_2._2_2_,iVar6,uVar9);
    }
    *(undefined2 *)0x1bc = uVar10;
    if (*(char *)((int)param_2 + 5) != '\x01') goto LAB_0027_1825;
    iVar5 = (int)param_2;
    DEFI07_31_OCT_83_0002(0xff,3,0,0,(int)param_2,param_2._2_2_);
    *(int *)0x1b0 = iVar5;
    *(int *)0x1b2 = param_2._2_2_;
    if (*(char *)(iVar5 + 4) == '\x01') goto LAB_0027_1825;
    uVar10 = DEBLKU_16_FEB_83_0551((int)param_2,param_2._2_2_,iVar6,uVar9);
  }
  *(undefined2 *)0x1bc = uVar10;
LAB_0027_1825:
  uVar4 = DEDR02_13_MAY_84_0002(0,0,(int)param_2,param_2._2_2_,iVar6,uVar9);
  *(uint *)0x1be = uVar4;
  if (0x7fff < uVar4) {
    DEHK07_31_OCT_83_0002(uVar4,iVar6,uVar9);
  }
  return *(undefined2 *)0x1bc;
}


