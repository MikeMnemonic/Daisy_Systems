// ---- DEWR03_20_JUL_83_0002 @ 01d2:0002

undefined2 __stdcall16far DEWR03_20_JUL_83_0002(int *param_1,undefined4 param_2)

{
  undefined1 *puVar1;
  
  puVar1 = (undefined1 *)((int)param_2 + 0x19);
  if ((*(int *)((int)param_2 + 10) != *param_1) ||
     (*(int *)((int)param_2 + 0xc) != ((int *)param_1)[1])) {
    puVar1 = (undefined1 *)((int)param_2 + *(int *)((int)param_2 + 0x16) + 0xc);
  }
  return CONCAT11((char)((uint)puVar1 >> 8),*puVar1);
}


