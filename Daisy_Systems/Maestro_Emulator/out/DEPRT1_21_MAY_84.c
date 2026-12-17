// ---- FUN_0071_02bf @ 0071:02bf

undefined2 FUN_0071_02bf(undefined4 param_1,undefined4 param_2)

{
  int *piVar1;
  undefined4 uVar2;
  int iVar3;
  undefined2 uVar4;
  uint uVar5;
  int iVar6;
  undefined2 uVar7;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  
  iVar3 = EXECL_0024();
  if (iVar3 != 2) {
    uVar4 = OFORMT_017f(2,0x115,unaff_DS,(int)param_2,(int)((ulong)param_2 >> 0x10));
    *(undefined2 *)0x26 = uVar4;
    *(undefined1 *)0x6a = 4;
    *(int *)0x6b = (int)&param_1;
    *(undefined2 *)0x6d = unaff_SS;
    uVar4 = OFORMT_0922(0x6a,unaff_DS,1,0x2c,0x2b1,unaff_DS,(int)param_2,
                        (int)((ulong)param_2 >> 0x10));
    *(undefined2 *)0x26 = uVar4;
    uVar4 = OFORMT_017f(0x34,0x2dd,unaff_DS,(int)param_2,(int)((ulong)param_2 >> 0x10));
    *(undefined2 *)0x26 = uVar4;
    *(undefined1 *)0x6a = 2;
    *(undefined2 *)0x6b = 0x1c;
    *(undefined2 *)0x6d = unaff_DS;
    *(undefined1 *)0x6f = 4;
    uVar7 = (undefined2)((ulong)param_1 >> 0x10);
    uVar4 = (undefined2)param_1;
    *(undefined2 *)0x70 = uVar4;
    *(undefined2 *)0x72 = uVar7;
    uVar4 = UTARI2_0026(uVar4,uVar7,uVar4,uVar7);
    *(undefined2 *)0x1c = uVar4;
    uVar4 = OFORMT_0922(0x6a,unaff_DS,2,0x24,0x311,unaff_DS,(int)param_2,
                        (int)((ulong)param_2 >> 0x10));
    *(undefined2 *)0x26 = uVar4;
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    iVar3 = (int)param_1 + 4;
    *(int *)0x70 = iVar3;
    *(undefined2 *)0x72 = uVar4;
    *(undefined1 *)0x6f = 4;
    uVar4 = UTARI2_0026((int)param_1,uVar4,iVar3,uVar4);
    *(undefined2 *)0x1c = uVar4;
    uVar4 = OFORMT_0922(0x6a,unaff_DS,2,0x29,0x335,unaff_DS,(int)param_2,
                        (int)((ulong)param_2 >> 0x10));
    *(undefined2 *)0x26 = uVar4;
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    iVar3 = (int)param_1 + 8;
    *(int *)0x70 = iVar3;
    *(undefined2 *)0x72 = uVar4;
    uVar4 = UTARI2_0026((int)param_1,uVar4,iVar3,uVar4);
    *(undefined2 *)0x1c = uVar4;
    uVar4 = OFORMT_0922(0x6a,unaff_DS,2,0x46,0x35e,unaff_DS,(int)param_2,
                        (int)((ulong)param_2 >> 0x10));
    *(undefined2 *)0x26 = uVar4;
    *(undefined1 *)0x6f = 2;
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    iVar3 = (int)param_1 + 0xc;
    *(int *)0x70 = iVar3;
    *(undefined2 *)0x72 = uVar4;
    uVar4 = UTARI2_0026((int)param_1,uVar4,iVar3,uVar4);
    *(undefined2 *)0x1c = uVar4;
    uVar4 = OFORMT_0922(0x6a,unaff_DS,2,0x2e,0x3a4,unaff_DS,(int)param_2,
                        (int)((ulong)param_2 >> 0x10));
    *(undefined2 *)0x26 = uVar4;
    *(undefined1 *)0x6f = 1;
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    iVar3 = (int)param_1 + 0xe;
    *(int *)0x70 = iVar3;
    *(undefined2 *)0x72 = uVar4;
    uVar4 = UTARI2_0026((int)param_1,uVar4,iVar3,uVar4);
    *(undefined2 *)0x1c = uVar4;
    uVar4 = OFORMT_0922(0x6a,unaff_DS,2,0x2e,0x3d2,unaff_DS,(int)param_2,
                        (int)((ulong)param_2 >> 0x10));
    *(undefined2 *)0x26 = uVar4;
    uVar4 = OFORMT_017f(99,0x400,unaff_DS,(int)param_2,(int)((ulong)param_2 >> 0x10));
    *(undefined2 *)0x26 = uVar4;
    uVar4 = OFORMT_017f(0x68,0x463,unaff_DS,(int)param_2,(int)((ulong)param_2 >> 0x10));
    *(undefined2 *)0x26 = uVar4;
    *(undefined1 *)0x6f = 2;
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    iVar3 = (int)param_1 + 0xf;
    *(int *)0x70 = iVar3;
    *(undefined2 *)0x72 = uVar4;
    uVar4 = UTARI2_0026((int)param_1,uVar4,iVar3,uVar4);
    *(undefined2 *)0x1c = uVar4;
    uVar4 = OFORMT_0922(0x6a,unaff_DS,2,0x42,0x4cb,unaff_DS,(int)param_2,
                        (int)((ulong)param_2 >> 0x10));
    *(undefined2 *)0x26 = uVar4;
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    iVar3 = (int)param_1 + 0x11;
    *(int *)0x70 = iVar3;
    *(undefined2 *)0x72 = uVar4;
    uVar4 = UTARI2_0026((int)param_1,uVar4,iVar3,uVar4);
    *(undefined2 *)0x1c = uVar4;
    uVar4 = OFORMT_0922(0x6a,unaff_DS,2,0x4d,0x50d,unaff_DS,(int)param_2,
                        (int)((ulong)param_2 >> 0x10));
    *(undefined2 *)0x26 = uVar4;
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    iVar3 = (int)param_1 + 0x13;
    *(int *)0x70 = iVar3;
    *(undefined2 *)0x72 = uVar4;
    uVar4 = UTARI2_0026((int)param_1,uVar4,iVar3,uVar4);
    *(undefined2 *)0x1c = uVar4;
    uVar4 = OFORMT_0922(0x6a,unaff_DS,2,0x4d,0x55a,unaff_DS,(int)param_2,
                        (int)((ulong)param_2 >> 0x10));
    *(undefined2 *)0x26 = uVar4;
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    iVar3 = (int)param_1 + 0x15;
    *(int *)0x70 = iVar3;
    *(undefined2 *)0x72 = uVar4;
    uVar4 = UTARI2_0026((int)param_1,uVar4,iVar3,uVar4);
    *(undefined2 *)0x1c = uVar4;
    uVar4 = OFORMT_0922(0x6a,unaff_DS,2,0x50,0x5a7,unaff_DS,(int)param_2,
                        (int)((ulong)param_2 >> 0x10));
    *(undefined2 *)0x26 = uVar4;
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    iVar3 = (int)param_1 + 0x17;
    *(int *)0x70 = iVar3;
    *(undefined2 *)0x72 = uVar4;
    uVar4 = UTARI2_0026((int)param_1,uVar4,iVar3,uVar4);
    *(undefined2 *)0x1c = uVar4;
    uVar4 = OFORMT_0922(0x6a,unaff_DS,2,0x48,0x5f7,unaff_DS,(int)param_2,
                        (int)((ulong)param_2 >> 0x10));
    *(undefined2 *)0x26 = uVar4;
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    iVar3 = (int)param_1 + 0x19;
    *(int *)0x70 = iVar3;
    *(undefined2 *)0x72 = uVar4;
    uVar4 = UTARI2_0026((int)param_1,uVar4,iVar3,uVar4);
    *(undefined2 *)0x1c = uVar4;
    uVar4 = OFORMT_0922(0x6a,unaff_DS,2,0x58,0x63f,unaff_DS,(int)param_2,
                        (int)((ulong)param_2 >> 0x10));
    *(undefined2 *)0x26 = uVar4;
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    iVar3 = (int)param_1 + 0x1b;
    *(int *)0x70 = iVar3;
    *(undefined2 *)0x72 = uVar4;
    uVar4 = UTARI2_0026((int)param_1,uVar4,iVar3,uVar4);
    *(undefined2 *)0x1c = uVar4;
    uVar4 = OFORMT_0922(0x6a,unaff_DS,2,0x50,0x697,unaff_DS,(int)param_2,
                        (int)((ulong)param_2 >> 0x10));
    *(undefined2 *)0x26 = uVar4;
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    iVar3 = (int)param_1 + 0x1d;
    *(int *)0x70 = iVar3;
    *(undefined2 *)0x72 = uVar4;
    uVar4 = UTARI2_0026((int)param_1,uVar4,iVar3,uVar4);
    *(undefined2 *)0x1c = uVar4;
    uVar4 = OFORMT_0922(0x6a,unaff_DS,2,0x58,0x6e7,unaff_DS,(int)param_2,
                        (int)((ulong)param_2 >> 0x10));
    *(undefined2 *)0x26 = uVar4;
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    iVar3 = (int)param_1 + 0x1f;
    *(int *)0x70 = iVar3;
    *(undefined2 *)0x72 = uVar4;
    uVar4 = UTARI2_0026((int)param_1,uVar4,iVar3,uVar4);
    *(undefined2 *)0x1c = uVar4;
    uVar4 = OFORMT_0922(0x6a,unaff_DS,2,0x48,0x73f,unaff_DS,(int)param_2,
                        (int)((ulong)param_2 >> 0x10));
    *(undefined2 *)0x26 = uVar4;
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    iVar3 = (int)param_1 + 0x21;
    *(int *)0x70 = iVar3;
    *(undefined2 *)0x72 = uVar4;
    uVar4 = UTARI2_0026((int)param_1,uVar4,iVar3,uVar4);
    *(undefined2 *)0x1c = uVar4;
    uVar4 = OFORMT_0922(0x6a,unaff_DS,2,0x29,0x787,unaff_DS,(int)param_2,
                        (int)((ulong)param_2 >> 0x10));
    *(undefined2 *)0x26 = uVar4;
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    iVar3 = (int)param_1 + 0x23;
    *(int *)0x70 = iVar3;
    *(undefined2 *)0x72 = uVar4;
    uVar4 = UTARI2_0026((int)param_1,uVar4,iVar3,uVar4);
    *(undefined2 *)0x1c = uVar4;
    uVar4 = OFORMT_0922(0x6a,unaff_DS,2,0x29,0x7b0,unaff_DS,(int)param_2,
                        (int)((ulong)param_2 >> 0x10));
    *(undefined2 *)0x26 = uVar4;
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    iVar3 = (int)param_1 + 0x25;
    *(int *)0x70 = iVar3;
    *(undefined2 *)0x72 = uVar4;
    uVar4 = UTARI2_0026((int)param_1,uVar4,iVar3,uVar4);
    *(undefined2 *)0x1c = uVar4;
    uVar4 = OFORMT_0922(0x6a,unaff_DS,2,0x29,0x7d9,unaff_DS,(int)param_2,
                        (int)((ulong)param_2 >> 0x10));
    *(undefined2 *)0x26 = uVar4;
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    iVar3 = (int)param_1 + 0x27;
    *(int *)0x70 = iVar3;
    *(undefined2 *)0x72 = uVar4;
    *(undefined1 *)0x6f = 1;
    uVar4 = UTARI2_0026((int)param_1,uVar4,iVar3,uVar4);
    *(undefined2 *)0x1c = uVar4;
    uVar4 = OFORMT_0922(0x6a,unaff_DS,2,0x29,0x802,unaff_DS,(int)param_2,
                        (int)((ulong)param_2 >> 0x10));
    *(undefined2 *)0x26 = uVar4;
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    iVar3 = (int)param_1 + 0x28;
    *(int *)0x70 = iVar3;
    *(undefined2 *)0x72 = uVar4;
    *(undefined1 *)0x6f = 1;
    uVar4 = UTARI2_0026((int)param_1,uVar4,iVar3,uVar4);
    *(undefined2 *)0x1c = uVar4;
    uVar4 = OFORMT_0922(0x6a,unaff_DS,2,0x29,0x82b,unaff_DS,(int)param_2,
                        (int)((ulong)param_2 >> 0x10));
    *(undefined2 *)0x26 = uVar4;
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    iVar3 = (int)param_1 + 0x29;
    *(int *)0x70 = iVar3;
    *(undefined2 *)0x72 = uVar4;
    *(undefined1 *)0x6f = 2;
    uVar4 = UTARI2_0026((int)param_1,uVar4,iVar3,uVar4);
    *(undefined2 *)0x1c = uVar4;
    uVar4 = OFORMT_0922(0x6a,unaff_DS,2,0x48,0x854,unaff_DS,(int)param_2,
                        (int)((ulong)param_2 >> 0x10));
    *(undefined2 *)0x26 = uVar4;
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    iVar3 = (int)param_1 + 0x2b;
    *(int *)0x70 = iVar3;
    *(undefined2 *)0x72 = uVar4;
    uVar4 = UTARI2_0026((int)param_1,uVar4,iVar3,uVar4);
    *(undefined2 *)0x1c = uVar4;
    uVar4 = OFORMT_0922(0x6a,unaff_DS,2,0x60,0x89c,unaff_DS,(int)param_2,
                        (int)((ulong)param_2 >> 0x10));
    *(undefined2 *)0x26 = uVar4;
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    iVar3 = (int)param_1 + 0x2d;
    *(int *)0x70 = iVar3;
    *(undefined2 *)0x72 = uVar4;
    uVar4 = UTARI2_0026((int)param_1,uVar4,iVar3,uVar4);
    *(undefined2 *)0x1c = uVar4;
    uVar4 = OFORMT_0922(0x6a,unaff_DS,2,0x61,0x8fc,unaff_DS,(int)param_2,
                        (int)((ulong)param_2 >> 0x10));
    *(undefined2 *)0x26 = uVar4;
    *(undefined1 *)0x6f = 4;
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    iVar3 = (int)param_1 + 0x2f;
    *(int *)0x70 = iVar3;
    *(undefined2 *)0x72 = uVar4;
    uVar4 = UTARI2_0026((int)param_1,uVar4,iVar3,uVar4);
    *(undefined2 *)0x1c = uVar4;
    uVar4 = OFORMT_0922(0x6a,unaff_DS,2,0x48,0x95d,unaff_DS,(int)param_2,
                        (int)((ulong)param_2 >> 0x10));
    *(undefined2 *)0x26 = uVar4;
    *(undefined1 *)0x6f = 2;
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    iVar3 = (int)param_1 + 0x33;
    *(int *)0x70 = iVar3;
    *(undefined2 *)0x72 = uVar4;
    uVar4 = UTARI2_0026((int)param_1,uVar4,iVar3,uVar4);
    *(undefined2 *)0x1c = uVar4;
    uVar4 = OFORMT_0922(0x6a,unaff_DS,2,0x51,0x9a5,unaff_DS,(int)param_2,
                        (int)((ulong)param_2 >> 0x10));
    *(undefined2 *)0x26 = uVar4;
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    iVar3 = (int)param_1 + 0x35;
    *(int *)0x70 = iVar3;
    *(undefined2 *)0x72 = uVar4;
    uVar4 = UTARI2_0026((int)param_1,uVar4,iVar3,uVar4);
    *(undefined2 *)0x1c = uVar4;
    uVar4 = OFORMT_0922(0x6a,unaff_DS,2,0x29,0x9f6,unaff_DS,(int)param_2,
                        (int)((ulong)param_2 >> 0x10));
    *(undefined2 *)0x26 = uVar4;
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    iVar3 = (int)param_1 + 0x37;
    *(int *)0x70 = iVar3;
    *(undefined2 *)0x72 = uVar4;
    uVar4 = UTARI2_0026((int)param_1,uVar4,iVar3,uVar4);
    *(undefined2 *)0x1c = uVar4;
    uVar4 = OFORMT_0922(0x6a,unaff_DS,2,0x29,0xa1f,unaff_DS,(int)param_2,
                        (int)((ulong)param_2 >> 0x10));
    *(undefined2 *)0x26 = uVar4;
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    iVar3 = (int)param_1 + 0x39;
    *(int *)0x70 = iVar3;
    *(undefined2 *)0x72 = uVar4;
    uVar4 = UTARI2_0026((int)param_1,uVar4,iVar3,uVar4);
    *(undefined2 *)0x1c = uVar4;
    uVar4 = OFORMT_0922(0x6a,unaff_DS,2,0x29,0xa48,unaff_DS,(int)param_2,
                        (int)((ulong)param_2 >> 0x10));
    *(undefined2 *)0x26 = uVar4;
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    iVar3 = (int)param_1 + 0x3b;
    *(int *)0x70 = iVar3;
    *(undefined2 *)0x72 = uVar4;
    uVar4 = UTARI2_0026((int)param_1,uVar4,iVar3,uVar4);
    *(undefined2 *)0x1c = uVar4;
    uVar4 = OFORMT_0922(0x6a,unaff_DS,2,0x29,0xa71,unaff_DS,(int)param_2,
                        (int)((ulong)param_2 >> 0x10));
    *(undefined2 *)0x26 = uVar4;
    *(undefined1 *)0x6f = 1;
    *(undefined1 *)0x74 = 1;
    *(undefined1 *)0x79 = 2;
    *(undefined1 *)0x7e = 1;
    *(undefined1 *)0x83 = 1;
    *(undefined1 *)0x88 = 0xf;
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    iVar3 = (int)param_1;
    *(int *)0x70 = iVar3 + 0x3d;
    *(undefined2 *)0x72 = uVar4;
    *(int *)0x75 = iVar3 + 0x3e;
    *(undefined2 *)0x77 = uVar4;
    *(int *)0x7a = iVar3 + 0x3f;
    *(undefined2 *)0x7c = uVar4;
    *(int *)0x7f = iVar3 + 0x41;
    *(undefined2 *)0x81 = uVar4;
    *(int *)0x84 = iVar3 + 0x42;
    *(undefined2 *)0x86 = uVar4;
    *(undefined2 *)0x89 = 0x8d;
    *(undefined2 *)0x8b = unaff_DS;
    UTTIME_00e9(0x8d,unaff_DS,iVar3 + 0x3d,uVar4);
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    uVar4 = UTARI2_0026((int)param_1,uVar4,(int)param_1 + 0x3d,uVar4);
    *(undefined2 *)0x1c = uVar4;
    uVar4 = OFORMT_0922(0x6a,unaff_DS,7,0x56,0xa9a,unaff_DS,(int)param_2,
                        (int)((ulong)param_2 >> 0x10));
    *(undefined2 *)0x26 = uVar4;
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    iVar3 = (int)param_1;
    UTARI2_0002(*(undefined2 *)(iVar3 + 0x11),iVar3 + 0xf,uVar4);
    *(int *)0x22 = iVar3;
    *(undefined2 *)0x24 = uVar4;
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    iVar6 = (int)param_1;
    iVar3 = *(int *)(iVar6 + 0x1f);
    *(int *)0x1e = iVar3;
    if (*(uint *)(iVar6 + 0xf) < (uint)(iVar3 * *(int *)(iVar6 + 0x2d) + *(int *)(iVar6 + 0x11))) {
      *(uint *)0x1e = (*(uint *)(iVar6 + 0xf) - *(int *)(iVar6 + 0x11)) / *(uint *)(iVar6 + 0x2d);
    }
    if (*(int *)0x1e != 0) {
      *(undefined2 *)0x20 = 0;
      do {
        if (*(int *)0x1e - 1U < *(uint *)0x20) break;
        iVar3 = EXECL_0024();
        if (iVar3 == 2) {
          return 2;
        }
        uVar5 = UTARI2_0026((int)param_1,(int)((ulong)param_1 >> 0x10),(int)*(undefined4 *)0x22,
                            (int)((ulong)*(undefined4 *)0x22 >> 0x10));
        *(uint *)0x1c = uVar5;
        if (uVar5 < *(uint *)((int)param_1 + 0xf)) {
          uVar2 = *(undefined4 *)0x22;
          *(undefined2 *)0x70 = (int)uVar2;
          *(undefined2 *)0x72 = (int)((ulong)uVar2 >> 0x10);
          *(undefined1 *)0x6f = 2;
          uVar4 = OFORMT_0922(0x6a,unaff_DS,2,0x4e,0xaf0,unaff_DS,(int)param_2,
                              (int)((ulong)param_2 >> 0x10));
          *(undefined2 *)0x26 = uVar4;
          *(int *)0x1c = *(int *)0x1c + 2;
          uVar2 = *(undefined4 *)0x22;
          *(int *)0x70 = (int)uVar2 + 2;
          *(undefined2 *)0x72 = (int)((ulong)uVar2 >> 0x10);
          *(undefined1 *)0x6f = 4;
          uVar4 = OFORMT_0922(0x6a,unaff_DS,2,0x48,0xb3e,unaff_DS,(int)param_2,
                              (int)((ulong)param_2 >> 0x10));
          *(undefined2 *)0x26 = uVar4;
          *(int *)0x1c = *(int *)0x1c + 4;
          uVar2 = *(undefined4 *)0x22;
          *(int *)0x70 = (int)uVar2 + 6;
          *(undefined2 *)0x72 = (int)((ulong)uVar2 >> 0x10);
          *(undefined1 *)0x6f = 2;
          uVar4 = OFORMT_0922(0x6a,unaff_DS,2,0x4f,0xb86,unaff_DS,(int)param_2,
                              (int)((ulong)param_2 >> 0x10));
          *(undefined2 *)0x26 = uVar4;
          uVar7 = (undefined2)((ulong)*(undefined4 *)0x22 >> 0x10);
          uVar4 = (undefined2)*(undefined4 *)0x22;
          UTARI2_0002(8,uVar4,uVar7);
          *(undefined2 *)0x22 = uVar4;
          *(undefined2 *)0x24 = uVar7;
        }
        piVar1 = (int *)0x20;
        *piVar1 = *piVar1 + 1;
      } while (*piVar1 != 0);
    }
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    iVar3 = (int)param_1;
    UTARI2_0002(*(undefined2 *)(iVar3 + 0x13),iVar3 + 0xf,uVar4);
    *(int *)0x22 = iVar3;
    *(undefined2 *)0x24 = uVar4;
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    iVar3 = (int)param_1;
    uVar5 = *(uint *)(iVar3 + 0x17);
    *(uint *)0x1e = uVar5;
    if (*(uint *)(iVar3 + 0xf) < *(int *)(iVar3 + 0x2b) * uVar5 + *(int *)(iVar3 + 0x13)) {
      *(uint *)0x1e = (*(uint *)(iVar3 + 0xf) - *(int *)(iVar3 + 0x13)) / uVar5;
    }
    if (*(int *)0x1e != 0) {
      *(undefined2 *)0x20 = 0;
      do {
        if (*(int *)0x1e - 1U < *(uint *)0x20) {
          return 2;
        }
        iVar3 = EXECL_0024();
        if (iVar3 == 2) {
          return 2;
        }
        uVar5 = UTARI2_0026((int)param_1,(int)((ulong)param_1 >> 0x10),(int)*(undefined4 *)0x22,
                            (int)((ulong)*(undefined4 *)0x22 >> 0x10));
        *(uint *)0x1c = uVar5;
        if (uVar5 < *(uint *)((int)param_1 + 0xf)) {
          uVar2 = *(undefined4 *)0x22;
          *(undefined2 *)0x70 = (int)uVar2;
          *(undefined2 *)0x72 = (int)((ulong)uVar2 >> 0x10);
          *(undefined1 *)0x6f = 2;
          uVar4 = OFORMT_0922(0x6a,unaff_DS,2,0x4d,0xbd5,unaff_DS,(int)param_2,
                              (int)((ulong)param_2 >> 0x10));
          *(undefined2 *)0x26 = uVar4;
          *(int *)0x1c = *(int *)0x1c + 2;
          uVar2 = *(undefined4 *)0x22;
          *(int *)0x70 = (int)uVar2 + 2;
          *(undefined2 *)0x72 = (int)((ulong)uVar2 >> 0x10);
          *(undefined1 *)0x6f = 4;
          uVar4 = OFORMT_0922(0x6a,unaff_DS,2,0x48,0xc22,unaff_DS,(int)param_2,
                              (int)((ulong)param_2 >> 0x10));
          *(undefined2 *)0x26 = uVar4;
          uVar7 = (undefined2)((ulong)*(undefined4 *)0x22 >> 0x10);
          uVar4 = (undefined2)*(undefined4 *)0x22;
          UTARI2_0002(6,uVar4,uVar7);
          *(undefined2 *)0x22 = uVar4;
          *(undefined2 *)0x24 = uVar7;
        }
        piVar1 = (int *)0x20;
        *piVar1 = *piVar1 + 1;
      } while (*piVar1 != 0);
    }
  }
  return 2;
}


// ---- FUN_0071_0d18 @ 0071:0d18

undefined2 FUN_0071_0d18(int param_1,undefined4 param_2,undefined4 param_3)

{
  int *piVar1;
  byte bVar2;
  uint uVar3;
  int iVar4;
  undefined2 uVar5;
  int iVar6;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  
  iVar4 = EXECL_0024();
  if (iVar4 != 2) {
    uVar5 = OFORMT_017f(2,0x115,unaff_DS,(int)param_3,(int)((ulong)param_3 >> 0x10));
    *(undefined2 *)0x32 = uVar5;
    *(undefined1 *)0x9d = 4;
    *(int *)0x9e = (int)&param_2;
    *(undefined2 *)0xa0 = unaff_SS;
    uVar5 = OFORMT_0922(0x9d,unaff_DS,1,0x2a,0xc6a,unaff_DS,(int)param_3,
                        (int)((ulong)param_3 >> 0x10));
    *(undefined2 *)0x32 = uVar5;
    uVar5 = OFORMT_017f(0x57,0xc94,unaff_DS,(int)param_3,(int)((ulong)param_3 >> 0x10));
    *(undefined2 *)0x32 = uVar5;
    uVar5 = OFORMT_017f(0x59,0xceb,unaff_DS,(int)param_3,(int)((ulong)param_3 >> 0x10));
    *(undefined2 *)0x32 = uVar5;
    uVar5 = OFORMT_017f(0x5b,0xd44,unaff_DS,(int)param_3,(int)((ulong)param_3 >> 0x10));
    *(undefined2 *)0x32 = uVar5;
    *(undefined1 *)0x9d = 2;
    *(undefined1 *)0xa2 = 2;
    *(undefined1 *)0xa7 = 2;
    *(undefined1 *)0xac = 2;
    *(undefined1 *)0xb1 = 1;
    *(undefined1 *)0xb6 = 0xf;
    *(undefined1 *)0xbb = 2;
    *(undefined1 *)0xc0 = 2;
    *(undefined1 *)0xc5 = 2;
    *(undefined2 *)0x9e = 0x2c;
    *(undefined2 *)0xa0 = unaff_DS;
    *(undefined2 *)0xa3 = 0x30;
    *(undefined2 *)0xa5 = unaff_DS;
    if (param_1 == 0) {
      uVar5 = OFORMT_017f(0x12,0xddd,unaff_DS,(int)param_3,(int)((ulong)param_3 >> 0x10));
      *(undefined2 *)0x32 = uVar5;
    }
    else {
      *(undefined2 *)0x2c = 0;
      do {
        if (param_1 - 1U < *(uint *)0x2c) {
          return 2;
        }
        iVar4 = EXECL_0024();
        if (iVar4 == 2) {
          return 2;
        }
        uVar5 = (undefined2)((ulong)param_2 >> 0x10);
        uVar5 = UTARI2_0026((int)param_2,uVar5,(int)param_2 + *(int *)0x2c * 0x1a,uVar5);
        *(undefined2 *)0x30 = uVar5;
        iVar4 = *(int *)0x2c * 0x1a;
        uVar5 = (undefined2)((ulong)param_2 >> 0x10);
        iVar6 = (int)param_2;
        *(int *)0xa8 = iVar6 + iVar4;
        *(undefined2 *)0xaa = uVar5;
        *(int *)0xad = iVar6 + iVar4 + 2;
        *(undefined2 *)0xaf = uVar5;
        *(int *)0xb2 = iVar6 + iVar4 + 4;
        *(undefined2 *)0xb4 = uVar5;
        *(undefined2 *)0xb7 = 0xca;
        *(undefined2 *)0xb9 = unaff_DS;
        *(int *)0xbc = iVar6 + iVar4 + 0x15;
        *(undefined2 *)0xbe = uVar5;
        *(int *)0xc1 = iVar6 + iVar4 + 0x16;
        *(undefined2 *)0xc3 = uVar5;
        *(int *)0xc6 = iVar6 + iVar4 + 0x18;
        *(undefined2 *)0xc8 = uVar5;
        bVar2 = *(byte *)(iVar6 + iVar4 + 4);
        *(byte *)0x9c = bVar2;
        if (0xf < bVar2) {
          *(undefined1 *)0x9c = 0xf;
        }
        *(int *)0x28 = iVar6 + *(int *)0x2c * 0x1a + 5;
        *(undefined2 *)0x2a = uVar5;
        *(undefined2 *)0x2e = 0;
        do {
          if (0xe < *(uint *)0x2e) break;
          *(undefined1 *)(*(uint *)0x2e + 0xca) = 0x20;
          piVar1 = (int *)0x2e;
          *piVar1 = *piVar1 + 1;
        } while (*piVar1 != 0);
        *(undefined2 *)0x2e = 0;
        do {
          uVar3 = *(uint *)0x2e;
          if ((byte)(*(char *)0x9c - 1) < uVar3) break;
          bVar2 = *(byte *)((int)*(undefined4 *)0x28 + uVar3);
          *(byte *)(uVar3 + 0xca) = bVar2;
          if ((bVar2 < 0x20) || (0x7e < bVar2)) {
            *(undefined1 *)(*(int *)0x2e + 0xca) = 0x40;
          }
          piVar1 = (int *)0x2e;
          *piVar1 = *piVar1 + 1;
        } while (*piVar1 != 0);
        uVar5 = OFORMT_0922(0x9d,unaff_DS,9,0x3e,0xd9f,unaff_DS,(int)param_3,
                            (int)((ulong)param_3 >> 0x10));
        *(undefined2 *)0x32 = uVar5;
        piVar1 = (int *)0x2c;
        *piVar1 = *piVar1 + 1;
      } while (*piVar1 != 0);
    }
  }
  return 2;
}


// ---- FUN_0071_0f59 @ 0071:0f59

undefined2 FUN_0071_0f59(int param_1,undefined4 param_2,undefined4 param_3)

{
  int *piVar1;
  int iVar2;
  undefined2 uVar3;
  int iVar4;
  undefined2 unaff_SS;
  undefined2 unaff_DS;
  
  iVar2 = EXECL_0024();
  if (iVar2 != 2) {
    uVar3 = OFORMT_017f(2,0x115,unaff_DS,(int)param_3,(int)((ulong)param_3 >> 0x10));
    *(undefined2 *)0x38 = uVar3;
    *(undefined1 *)0xd9 = 4;
    *(int *)0xda = (int)&param_2;
    *(undefined2 *)0xdc = unaff_SS;
    uVar3 = OFORMT_0922(0xd9,unaff_DS,1,0x29,0xdef,unaff_DS,(int)param_3,
                        (int)((ulong)param_3 >> 0x10));
    *(undefined2 *)0x38 = uVar3;
    uVar3 = OFORMT_017f(0x42,0xe18,unaff_DS,(int)param_3,(int)((ulong)param_3 >> 0x10));
    *(undefined2 *)0x38 = uVar3;
    uVar3 = OFORMT_017f(0x3f,0xe5a,unaff_DS,(int)param_3,(int)((ulong)param_3 >> 0x10));
    *(undefined2 *)0x38 = uVar3;
    uVar3 = OFORMT_017f(0x48,0xe99,unaff_DS,(int)param_3,(int)((ulong)param_3 >> 0x10));
    *(undefined2 *)0x38 = uVar3;
    *(undefined1 *)0xd9 = 2;
    *(undefined1 *)0xde = 2;
    *(undefined1 *)0xe3 = 4;
    *(undefined1 *)0xe8 = 2;
    *(undefined1 *)0xed = 2;
    *(undefined2 *)0xda = 0x34;
    *(undefined2 *)0xdc = unaff_DS;
    *(undefined2 *)0xdf = 0x36;
    *(undefined2 *)0xe1 = unaff_DS;
    if (param_1 == 0) {
      uVar3 = OFORMT_017f(0x12,0xf0e,unaff_DS,(int)param_3,(int)((ulong)param_3 >> 0x10));
      *(undefined2 *)0x38 = uVar3;
    }
    else {
      *(undefined2 *)0x34 = 0;
      do {
        if (param_1 - 1U < *(uint *)0x34) {
          return 2;
        }
        iVar2 = EXECL_0024();
        if (iVar2 == 2) {
          return 2;
        }
        uVar3 = (undefined2)((ulong)param_2 >> 0x10);
        uVar3 = UTARI2_0026((int)param_2,uVar3,(int)param_2 + *(int *)0x34 * 8,uVar3);
        *(undefined2 *)0x36 = uVar3;
        iVar2 = *(int *)0x34 * 8;
        uVar3 = (undefined2)((ulong)param_2 >> 0x10);
        iVar4 = (int)param_2;
        *(int *)0xe4 = iVar4 + iVar2;
        *(undefined2 *)0xe6 = uVar3;
        *(int *)0xe9 = iVar4 + iVar2 + 4;
        *(undefined2 *)0xeb = uVar3;
        *(int *)0xee = iVar4 + iVar2 + 6;
        *(undefined2 *)0xf0 = uVar3;
        uVar3 = OFORMT_0922(0xd9,unaff_DS,5,0x2d,0xee1,unaff_DS,(int)param_3,
                            (int)((ulong)param_3 >> 0x10));
        *(undefined2 *)0x38 = uVar3;
        piVar1 = (int *)0x34;
        *piVar1 = *piVar1 + 1;
      } while (*piVar1 != 0);
    }
  }
  return 2;
}


// ---- FUN_0071_1e32 @ 0071:1e32

undefined2 FUN_0071_1e32(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 unaff_DS;
  
  *(undefined1 *)0xf2 = 2;
  *(undefined2 *)0xf3 = 0x42;
  *(undefined2 *)0xf5 = unaff_DS;
  *(undefined1 *)0xf7 = 4;
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  *(int *)0xf8 = iVar1;
  *(undefined2 *)0xfa = uVar3;
  uVar2 = UTARI2_0026((int)*(undefined4 *)0x3a,(int)((ulong)*(undefined4 *)0x3a >> 0x10),iVar1,uVar3
                     );
  *(undefined2 *)0x42 = uVar2;
  uVar2 = OFORMT_0922(0xf2,unaff_DS,2,0x24,0x17a8,unaff_DS,(int)*(undefined4 *)0x3e,
                      (int)((ulong)*(undefined4 *)0x3e >> 0x10));
  *(undefined2 *)0x48 = uVar2;
  *(undefined1 *)0xf7 = 2;
  *(int *)0xf8 = iVar1 + 4;
  *(undefined2 *)0xfa = uVar3;
  uVar2 = UTARI2_0026((int)*(undefined4 *)0x3a,(int)((ulong)*(undefined4 *)0x3a >> 0x10),iVar1 + 4,
                      uVar3);
  *(undefined2 *)0x42 = uVar2;
  uVar2 = OFORMT_0922(0xf2,unaff_DS,2,0x29,0x17cc,unaff_DS,(int)*(undefined4 *)0x3e,
                      (int)((ulong)*(undefined4 *)0x3e >> 0x10));
  *(undefined2 *)0x48 = uVar2;
  *(int *)0xf8 = iVar1 + 6;
  *(undefined2 *)0xfa = uVar3;
  uVar2 = UTARI2_0026((int)*(undefined4 *)0x3a,(int)((ulong)*(undefined4 *)0x3a >> 0x10),iVar1 + 6,
                      uVar3);
  *(undefined2 *)0x42 = uVar2;
  uVar2 = OFORMT_0922(0xf2,unaff_DS,2,0x29,0x17f5,unaff_DS,(int)*(undefined4 *)0x3e,
                      (int)((ulong)*(undefined4 *)0x3e >> 0x10));
  *(undefined2 *)0x48 = uVar2;
  *(int *)0xf8 = iVar1 + 8;
  *(undefined2 *)0xfa = uVar3;
  uVar2 = UTARI2_0026((int)*(undefined4 *)0x3a,(int)((ulong)*(undefined4 *)0x3a >> 0x10),iVar1 + 8,
                      uVar3);
  *(undefined2 *)0x42 = uVar2;
  uVar2 = OFORMT_0922(0xf2,unaff_DS,2,0x29,0x181e,unaff_DS,(int)*(undefined4 *)0x3e,
                      (int)((ulong)*(undefined4 *)0x3e >> 0x10));
  *(undefined2 *)0x48 = uVar2;
  *(int *)0xf8 = iVar1 + 10;
  *(undefined2 *)0xfa = uVar3;
  uVar2 = UTARI2_0026((int)*(undefined4 *)0x3a,(int)((ulong)*(undefined4 *)0x3a >> 0x10),iVar1 + 10,
                      uVar3);
  *(undefined2 *)0x42 = uVar2;
  uVar2 = OFORMT_0922(0xf2,unaff_DS,2,0x29,0x1847,unaff_DS,(int)*(undefined4 *)0x3e,
                      (int)((ulong)*(undefined4 *)0x3e >> 0x10));
  *(undefined2 *)0x48 = uVar2;
  *(int *)0xf8 = iVar1 + 0xc;
  *(undefined2 *)0xfa = uVar3;
  uVar2 = UTARI2_0026((int)*(undefined4 *)0x3a,(int)((ulong)*(undefined4 *)0x3a >> 0x10),iVar1 + 0xc
                      ,uVar3);
  *(undefined2 *)0x42 = uVar2;
  uVar2 = OFORMT_0922(0xf2,unaff_DS,2,0x29,0x1870,unaff_DS,(int)*(undefined4 *)0x3e,
                      (int)((ulong)*(undefined4 *)0x3e >> 0x10));
  *(undefined2 *)0x48 = uVar2;
  uVar2 = FUN_0071_1fce(iVar1 + 0xe,uVar3);
  *(undefined2 *)0x48 = uVar2;
  return 2;
}


// ---- FUN_0071_1fce @ 0071:1fce

undefined2 FUN_0071_1fce(undefined4 param_1)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 unaff_DS;
  
  *(undefined1 *)0xf2 = 2;
  *(undefined2 *)0xf3 = 0x42;
  *(undefined2 *)0xf5 = unaff_DS;
  *(undefined1 *)0xf7 = 2;
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  *(int *)0xf8 = iVar1;
  *(undefined2 *)0xfa = uVar3;
  uVar2 = UTARI2_0026((int)*(undefined4 *)0x3a,(int)((ulong)*(undefined4 *)0x3a >> 0x10),iVar1,uVar3
                     );
  *(undefined2 *)0x42 = uVar2;
  uVar2 = OFORMT_0922(0xf2,unaff_DS,2,0x29,0x1899,unaff_DS,(int)*(undefined4 *)0x3e,
                      (int)((ulong)*(undefined4 *)0x3e >> 0x10));
  *(undefined2 *)0x48 = uVar2;
  *(int *)0xf8 = iVar1 + 2;
  *(undefined2 *)0xfa = uVar3;
  uVar2 = UTARI2_0026((int)*(undefined4 *)0x3a,(int)((ulong)*(undefined4 *)0x3a >> 0x10),iVar1 + 2,
                      uVar3);
  *(undefined2 *)0x42 = uVar2;
  uVar2 = OFORMT_0922(0xf2,unaff_DS,2,0x29,0x18c2,unaff_DS,(int)*(undefined4 *)0x3e,
                      (int)((ulong)*(undefined4 *)0x3e >> 0x10));
  *(undefined2 *)0x48 = uVar2;
  *(int *)0xf8 = iVar1 + 4;
  *(undefined2 *)0xfa = uVar3;
  uVar2 = UTARI2_0026((int)*(undefined4 *)0x3a,(int)((ulong)*(undefined4 *)0x3a >> 0x10),iVar1 + 4,
                      uVar3);
  *(undefined2 *)0x42 = uVar2;
  uVar2 = OFORMT_0922(0xf2,unaff_DS,2,0x29,0x18eb,unaff_DS,(int)*(undefined4 *)0x3e,
                      (int)((ulong)*(undefined4 *)0x3e >> 0x10));
  *(undefined2 *)0x48 = uVar2;
  return 2;
}


