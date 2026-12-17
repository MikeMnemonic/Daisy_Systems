// ---- DEFI05_31_OCT_83_0002 @ 012c:0002

char * __stdcall16far DEFI05_31_OCT_83_0002(undefined4 param_1,char *param_2)

{
  char *pcVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  
  if (*param_2 == '\x01') {
    uVar3 = (undefined2)((ulong)param_1 >> 0x10);
    iVar2 = (int)param_1;
    pcVar1 = (char *)(char *)*(undefined4 *)(iVar2 + 0x88);
    uVar4 = (undefined2)((ulong)param_2 >> 0x10);
    if ((byte)((char *)param_2)[9] < 4) {
                    /* WARNING: Switch is manually overridden */
      switch(((char *)param_2)[9]) {
      case '\0':
        break;
      case '\x01':
        break;
      case '\x02':
        pcVar1 = (char *)(*(int *)((char *)param_2 + 0xe) * 8);
        break;
      case '\x03':
        pcVar1 = (char *)DSHPTR_22_MAY_84_0002
                                   (*(undefined2 *)((char *)param_2 + 0xe),
                                    (int)*(undefined4 *)(iVar2 + 0x88),
                                    (int)((ulong)*(undefined4 *)(iVar2 + 0x88) >> 0x10),
                                    (int)*(undefined4 *)(iVar2 + 0x74),
                                    (int)((ulong)*(undefined4 *)(iVar2 + 0x74) >> 0x10));
      }
    }
  }
  else {
    pcVar1 = (char *)param_2 + 0xe;
  }
  return pcVar1;
}


