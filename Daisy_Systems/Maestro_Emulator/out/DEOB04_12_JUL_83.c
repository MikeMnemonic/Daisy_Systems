// ---- DEOB04_12_JUL_83_0002 @ 0192:0002

uint __stdcall16far DEOB04_12_JUL_83_0002(uint param_1,undefined4 param_2)

{
  char local_9;
  uint local_8;
  
  local_8 = *(uint *)((int)param_2 + 7);
  if (((local_8 & 0x2000) == 0) || ((local_8 & 0x8000) != 0)) {
    local_9 = '\0';
  }
  else {
    local_9 = -1;
  }
  if (param_1 == 0) {
    if (local_9 == -1) {
      local_8 = (local_8 & 5) << 0xd;
    }
    else {
      local_8 = local_8 & 0xbfff;
    }
  }
  else {
    if (((param_1 & 0x2000) != 0) && (local_9 != -1)) {
      local_8 = local_8 >> 0xd | 0x2000;
    }
    if ((param_1 & 0x4000) == 0) {
      local_8 = local_8 & 0xbfff;
    }
    else {
      local_8 = local_8 | 0x4000;
    }
  }
  return local_8;
}


