// ---- FUN_001f_0002 @ 001f:0002

undefined2 FUN_001f_0002(void)

{
  return 2;
}


// ---- DEDCMD_18_JAN_85_000c @ 001f:000c

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __stdcall16far DEDCMD_18_JAN_85_000c(uint param_1,undefined4 param_2)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  undefined1 local_13;
  int local_12;
  int local_10;
  int local_e;
  int local_c;
  int local_a;
  char *local_8;
  
  uVar1 = _UNK_001f_0000;
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  local_8 = (char *)*(undefined4 *)(iVar2 + 2);
  local_e = 2;
  local_10 = (int)((ulong)*(undefined4 *)((char *)local_8 + 7) >> 0x10);
  local_12 = (int)*(undefined4 *)((char *)local_8 + 7);
  local_c = local_12;
  local_a = local_10;
  if (local_10 != 0 || local_12 != 0) {
    local_13 = *(undefined1 *)(local_12 + 0xe);
    DEHK11_26_JUN_84_02a3(&local_13,unaff_SS,iVar2,uVar3);
  }
  local_12 = 0;
  local_10 = uVar1;
  local_13 = 0xe;
  DEHK11_26_JUN_84_0286(&local_13,unaff_SS,iVar2,uVar3);
  if (0x2c < (byte)param_1) goto switchD_001f_0086_default;
                    /* WARNING: Switch is manually overridden */
  switch(param_1 & 0xff) {
  case 0:
    local_e = DESING_18_JAN_85_0899(iVar2,uVar3);
    break;
  case 1:
    local_e = DEBLOK_13_DEC_84_1025(iVar2,uVar3);
    break;
  case 2:
    DECOMP_06_FEB_85_225f(iVar2,uVar3);
    break;
  case 3:
    DEWIRE_13_DEC_84_0b99(iVar2,uVar3);
    break;
  case 4:
    DETEXT_18_DEC_84_1220(iVar2,uVar3);
    break;
  case 5:
    DELETC_13_DEC_84_00df(iVar2,uVar3);
    break;
  case 6:
    local_e = DESING_18_JAN_85_04c0(iVar2,uVar3);
    break;
  case 7:
    if (*local_8 == '\0') {
      local_e = DEDSTB_11_FEB_85_0162(iVar2,uVar3);
      break;
    }
    local_e = DEMAIN_28_JAN_84_00a0(param_1,iVar2,uVar3);
    if (1 < local_e) {
      local_e = DESAVE_07_JAN_85_0643(0x59,iVar2,uVar3);
      break;
    }
  case 0xb:
switchD_001f_0086_caseD_b:
    local_e = 2;
    break;
  case 8:
    local_e = DEMAIN_28_JAN_84_00a0(param_1,iVar2,uVar3);
    if (1 < local_e) {
      local_e = DESAVE_07_JAN_85_03da(0x59,iVar2,uVar3);
      break;
    }
    goto switchD_001f_0086_caseD_b;
  case 9:
    local_e = DEMAIN_28_JAN_84_00a0(param_1,iVar2,uVar3);
    if (1 < local_e) {
      local_e = DESAVE_07_JAN_85_02b4(0x59,iVar2,uVar3);
      break;
    }
    goto switchD_001f_0086_caseD_b;
  case 10:
    local_e = DEUPDT_28_JAN_84_1b51(0x1f,iVar2,uVar3);
    break;
  case 0xc:
    local_e = DEDSTB_11_FEB_85_0065(iVar2,uVar3);
    break;
  case 0xd:
    local_e = DEDSTB_11_FEB_85_0010(iVar2,uVar3);
    break;
  case 0xe:
    local_e = DEDSTB_11_FEB_85_0021(iVar2,uVar3);
    break;
  case 0xf:
    local_e = DEDSTB_11_FEB_85_0032(iVar2,uVar3);
    break;
  case 0x10:
    local_e = DEDSTB_11_FEB_85_012f(iVar2,uVar3);
    break;
  case 0x11:
    local_e = DEDSTB_11_FEB_85_0140(iVar2,uVar3);
    break;
  case 0x12:
    local_e = DEDSTB_11_FEB_85_00c4(iVar2,uVar3);
    break;
  case 0x13:
    local_e = DEDSTB_11_FEB_85_0054(iVar2,uVar3);
    break;
  case 0x14:
    local_e = DEDSTB_11_FEB_85_0151(iVar2,uVar3);
    break;
  case 0x15:
    local_e = DECHNG_01_JAN_85_11fc(0x1f,iVar2,uVar3);
    break;
  case 0x16:
    local_e = DEPLOT_16_JAN_84_30d6(iVar2,uVar3);
    break;
  case 0x17:
    local_e = DEBORD_12_APR_84_041f(iVar2,uVar3);
    break;
  case 0x18:
    local_e = DEFINC_11_MAY_84_124f(iVar2,uVar3);
    break;
  case 0x19:
    local_e = DEGRPT_07_JAN_85_0608(iVar2,uVar3);
    break;
  case 0x1a:
    local_e = DESING_18_JAN_85_0ad0(iVar2,uVar3);
    break;
  case 0x1b:
    local_e = DEVERS_12_AUG_82_086c(iVar2,uVar3);
    break;
  case 0x1c:
    local_e = DEVALI_29_MAR_84_14b9(0x1f,iVar2,uVar3);
    break;
  case 0x1d:
    local_e = DEDSTB_11_FEB_85_01a0(iVar2,uVar3);
    break;
  case 0x1e:
    local_e = DEACC1_11_MAY_84_14e0(0x1f,iVar2,uVar3);
    break;
  case 0x1f:
    local_e = DEVISB_02_APR_84_103c(iVar2,uVar3);
    break;
  case 0x20:
    local_e = DEBPIN_10_JAN_84_1de7(iVar2,uVar3);
    break;
  case 0x21:
    local_e = DETYPE_31_AUG_83_017d(iVar2,uVar3);
    break;
  case 0x22:
    local_e = DEPCOL_02_APR_84_0768(iVar2,uVar3);
    break;
  case 0x23:
    local_e = DEDEFM_03_NOV_83_0155(0x1f,iVar2);
    break;
  case 0x24:
    local_e = DEDEFM_03_NOV_83_029b(iVar2,uVar3);
    break;
  case 0x25:
    local_e = DEDEFM_03_NOV_83_08a9(iVar2,uVar3);
    break;
  case 0x26:
    DEROUC_11_MAY_84_1193(iVar2,uVar3);
    break;
  case 0x27:
    local_e = DEINFO_14_DEC_84_167f(iVar2,uVar3);
    break;
  case 0x28:
    local_e = DEBLOK_13_DEC_84_0fa5(iVar2,uVar3);
    break;
  case 0x29:
    local_e = DEZTOP_05_APR_84_0002(iVar2,uVar3);
    break;
  case 0x2a:
    local_e = DEREAD_11_JUN_84_0edc(0x1f,iVar2,uVar3);
    break;
  case 0x2b:
    local_e = DEHELP_14_MAY_84_0002(iVar2,uVar3);
    break;
  case 0x2c:
    local_e = FUN_001f_0002(iVar2,uVar3);
  }
switchD_001f_0086_default:
  local_12 = 0xe;
  local_10 = uVar1;
  local_13 = 0xd;
  DEHK11_26_JUN_84_02a3(&local_13,unaff_SS,iVar2,uVar3);
  local_12 = 0;
  local_10 = uVar1;
  local_13 = 0xe;
  DEHK11_26_JUN_84_0286(&local_13,unaff_SS,iVar2,uVar3);
  return local_e;
}


