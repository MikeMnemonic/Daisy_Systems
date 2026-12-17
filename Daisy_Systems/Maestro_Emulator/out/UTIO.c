// ---- UTIO_0002 @ 01e4:0002

void __stdcall16far UTIO_0002(undefined2 param_1,undefined4 param_2,undefined4 param_3)

{
  undefined2 unaff_SS;
  undefined1 local_6 [2];
  
  GIOL_002d((int)param_2,(int)((ulong)param_2 >> 0x10),local_6,unaff_SS,param_1,(int)param_3,
            (int)((ulong)param_3 >> 0x10));
  return;
}


// ---- UTIO_002e @ 01e4:002e

void __stdcall16far UTIO_002e(undefined4 param_1)

{
  undefined2 unaff_SS;
  undefined1 local_5;
  
  UTIO_0002(1,&local_5,unaff_SS,(int)param_1,(int)((ulong)param_1 >> 0x10));
  return;
}


// ---- FUN_01e4_0056 @ 01e4:0056

char FUN_01e4_0056(byte param_1)

{
  char cVar1;
  
  if (param_1 < 10) {
    cVar1 = param_1 + 0x30;
  }
  else {
    cVar1 = param_1 + 0x37;
  }
  return cVar1;
}


// ---- UTIO_006d @ 01e4:006d

void __stdcall16far UTIO_006d(undefined2 param_1,undefined2 param_2,undefined4 param_3)

{
  UTIO_008b(param_1,param_2,(int)param_3,(int)((ulong)param_3 >> 0x10));
  return;
}


// ---- UTIO_008b @ 01e4:008b

void __stdcall16far UTIO_008b(undefined2 param_1,undefined2 param_2,undefined4 param_3)

{
  undefined1 uVar1;
  undefined2 uVar2;
  undefined2 unaff_SS;
  undefined1 local_e [6];
  undefined1 auStack_8 [2];
  uint local_6;
  
  for (local_6 = 0; local_6 < 4; local_6 = local_6 + 1) {
    uVar2 = FUN_01e4_0056(CONCAT11((char)(local_6 >> 8),*(byte *)((int)&param_1 + local_6) >> 4));
    auStack_8[local_6 * -2] = (char)uVar2;
    uVar1 = FUN_01e4_0056(CONCAT11((char)((uint)uVar2 >> 8),*(undefined1 *)((int)&param_1 + local_6)
                                  ) & 0xff0f);
    auStack_8[local_6 * -2 + 1] = uVar1;
  }
  UTIO_0002(8,local_e,unaff_SS,(int)param_3,(int)((ulong)param_3 >> 0x10));
  return;
}


// ---- UTIO_019f @ 01e4:019f

void __stdcall16far UTIO_019f(undefined2 param_1,undefined4 param_2)

{
  undefined2 uVar1;
  
  uVar1 = DAT_01e4_0000;
  UTNTX1_0069(10,DAT_01e4_0000,0xf,DAT_01e4_0000,param_1);
  UTIO_0002(*(undefined1 *)0xf,10,uVar1,(int)param_2,(int)((ulong)param_2 >> 0x10));
  return;
}


// ---- UTIO_01d4 @ 01e4:01d4

void __stdcall16far UTIO_01d4(undefined2 param_1,undefined4 param_2,undefined2 param_3)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  
  uVar1 = DAT_01e4_0000;
  iVar2 = SYSL_0156(0,0,0xe,8,DAT_01e4_0000,0x10,DAT_01e4_0000);
  if (iVar2 == 2) {
    iVar2 = SYSL_005a(0,2,uVar1);
    if (-1 < iVar2) {
      iVar2 = SYSL_0009(*(undefined2 *)0x2,1,param_3,0x28,4,uVar1);
      if (-1 < iVar2) {
        uVar3 = (undefined2)((ulong)*(undefined4 *)0x4 >> 0x10);
        iVar2 = (int)*(undefined4 *)0x4;
        *(undefined2 *)(iVar2 + 0x1a) = (int)param_2;
        *(undefined2 *)(iVar2 + 0x1c) = (int)((ulong)param_2 >> 0x10);
        *(undefined2 *)(iVar2 + 0x1e) = param_1;
        *(undefined1 *)(iVar2 + 0x26) = 0;
        uVar3 = SYSL_0012(iVar2,uVar3,*(undefined2 *)0x8);
        *(undefined2 *)0x0 = uVar3;
        uVar3 = SYSL_0090((int)*(undefined4 *)0x4,(int)((ulong)*(undefined4 *)0x4 >> 0x10));
        *(undefined2 *)0x0 = uVar3;
      }
      uVar3 = SYSL_007e(*(undefined2 *)0x2);
      *(undefined2 *)0x0 = uVar3;
    }
  }
  return;
}


// ---- UTIO_0274 @ 01e4:0274

void __stdcall16far UTIO_0274(undefined2 param_1,undefined4 param_2)

{
  UTIO_01d4(param_1,(int)param_2,(int)((ulong)param_2 >> 0x10),9);
  return;
}


