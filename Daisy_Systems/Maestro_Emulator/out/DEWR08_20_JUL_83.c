// ---- DEWR08_20_JUL_83_0002 @ 01dc:0002

void DEWR08_20_JUL_83_0002(undefined2 param_1,int *param_2,undefined4 param_3)

{
  char cVar1;
  int iVar2;
  int *piVar3;
  undefined2 uVar4;
  int local_6;
  
  iVar2 = (int)param_3 + 0x19;
  local_6 = 0;
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  piVar3 = (int *)param_2;
  *param_2 = *(int *)((int)param_3 + 10);
  piVar3[1] = *(int *)((int)param_3 + 0xc);
  while (cVar1 = *(char *)(iVar2 + local_6 * 4), cVar1 != '\x04') {
                    /* WARNING: Switch is manually overridden */
    switch(cVar1) {
    case '\0':
      *param_2 = *param_2 + *(int *)(iVar2 + local_6 * 4 + 1);
      break;
    case '\x01':
      *param_2 = *param_2 - *(int *)(iVar2 + local_6 * 4 + 1);
      break;
    case '\x02':
      piVar3[1] = piVar3[1] + *(int *)(iVar2 + local_6 * 4 + 1);
      break;
    case '\x03':
      piVar3[1] = piVar3[1] - *(int *)(iVar2 + local_6 * 4 + 1);
    }
    local_6 = local_6 + 1;
  }
                    /* WARNING: Switch is manually overridden */
  switch(*(undefined1 *)(iVar2 + (local_6 + -1) * 4)) {
  case 0:
    *param_2 = *param_2 + -1;
    break;
  case 1:
    *param_2 = *param_2 + 1;
    break;
  case 2:
    piVar3[1] = piVar3[1] + -1;
    break;
  case 3:
    piVar3[1] = piVar3[1] + 1;
  }
  return;
}


