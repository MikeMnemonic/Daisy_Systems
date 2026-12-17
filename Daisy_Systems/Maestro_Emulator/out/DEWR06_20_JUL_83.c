// ---- DEWR06_20_JUL_83_0002 @ 01d8:0002

char __stdcall16far DEWR06_20_JUL_83_0002(byte param_1,undefined4 param_2)

{
  undefined4 uVar1;
  char cVar2;
  bool bVar3;
  
  uVar1 = *(undefined4 *)((int)param_2 + 2);
  bVar3 = *(char *)((int)uVar1 + 3) == '\x01';
  if (param_1 < 4) {
                    /* WARNING: Switch is manually overridden */
    switch(param_1) {
    case 0:
      cVar2 = bVar3 + '\'';
      break;
    case 1:
      cVar2 = bVar3 + '$';
      break;
    case 2:
      cVar2 = bVar3 + '*';
      break;
    case 3:
      cVar2 = bVar3 + '-';
    }
  }
  else {
    cVar2 = '\'';
  }
  return cVar2;
}


