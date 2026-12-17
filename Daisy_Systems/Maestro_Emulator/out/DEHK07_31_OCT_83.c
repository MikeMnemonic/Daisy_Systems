// ---- DEHK07_31_OCT_83_0002 @ 0182:0002

void __stdcall16far DEHK07_31_OCT_83_0002(int param_1,undefined4 param_2)

{
  undefined4 uVar1;
  int iVar2;
  undefined2 uVar3;
  
  uVar1 = *(undefined4 *)((int)param_2 + 2);
  uVar3 = (undefined2)((ulong)uVar1 >> 0x10);
  iVar2 = (int)uVar1;
  UTIO_002e((int)*(undefined4 *)(iVar2 + 0x82),(int)((ulong)*(undefined4 *)(iVar2 + 0x82) >> 0x10));
  SYSL_0132(0x10,2,(int)*(undefined4 *)(iVar2 + 0x82),
            (int)((ulong)*(undefined4 *)(iVar2 + 0x82) >> 0x10),0,0,-0x100 - param_1,param_1);
  SYSL_0000();
  if (*(char *)(iVar2 + 0xac) == -1) {
    UTIO_002e((int)*(undefined4 *)(iVar2 + 0x6a),(int)((ulong)*(undefined4 *)(iVar2 + 0x6a) >> 0x10)
             );
    SYSL_0132(0x10,2,(int)*(undefined4 *)(iVar2 + 0x6a),
              (int)((ulong)*(undefined4 *)(iVar2 + 0x6a) >> 0x10),0,0,-0x100 - param_1,param_1);
  }
  return;
}


