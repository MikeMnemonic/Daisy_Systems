// ---- DEWR04_14_JUN_84_0002 @ 01d4:0002

undefined1 __stdcall16far DEWR04_14_JUN_84_0002(byte param_1)

{
  undefined1 uVar1;
  
  if (param_1 < 4) {
                    /* WARNING: Switch is manually overridden */
    switch(param_1) {
    case 0:
      uVar1 = 1;
      break;
    case 1:
      goto switchD_01d4_0018_caseD_1;
    case 2:
      uVar1 = 3;
      break;
    case 3:
      uVar1 = 2;
    }
  }
  else {
switchD_01d4_0018_caseD_1:
    uVar1 = 0;
  }
  return uVar1;
}


