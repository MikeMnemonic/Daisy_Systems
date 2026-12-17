// ---- DEWR10_20_JAN_84_0002 @ 01e0:0002

undefined1 DEWR10_20_JAN_84_0002(undefined2 param_1,undefined1 param_2,undefined1 param_3)

{
                    /* WARNING: Switch is manually overridden */
  switch(param_3) {
  case 0:
                    /* WARNING: Switch is manually overridden */
    switch(param_2) {
    case 2:
      goto LAB_01e0_0085;
    case 3:
      goto LAB_01e0_0085;
    }
    break;
  case 1:
                    /* WARNING: Switch is manually overridden */
    switch(param_2) {
    case 2:
LAB_01e0_0085:
      return 0xc;
    case 3:
LAB_01e0_0085:
      return 9;
    }
    break;
  case 2:
                    /* WARNING: Switch is manually overridden */
    switch(param_2) {
    case 0:
      goto LAB_01e0_0085;
    case 2:
LAB_01e0_0085:
      return 6;
    }
LAB_01e0_0085:
    return 0xf;
  case 3:
                    /* WARNING: Switch is manually overridden */
    switch(param_2) {
    case 0:
      goto LAB_01e0_0085;
    case 2:
      goto LAB_01e0_0085;
    }
LAB_01e0_0085:
    return 0x15;
  }
  return 3;
}


