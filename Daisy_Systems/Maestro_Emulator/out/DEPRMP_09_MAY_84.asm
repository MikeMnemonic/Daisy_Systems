
caseD_95:
  006d:0002  PUSH BP
  006d:0003  MOV BP,SP
  006d:0005  SUB SP,0xa
  006d:0008  MOV AX,0x0
  006d:000b  MOV DX,AX
  006d:000d  LES BX,[BP + 0x8]
  006d:0010  MOV word ptr ES:[BX],AX
  006d:0013  MOV word ptr ES:[BX + 0x2],DX
  006d:0017  LES BX,[BP + 0x4]
  006d:001a  MOV word ptr ES:[BX],AX
  006d:001d  MOV word ptr ES:[BX + 0x2],DX
  006d:0021  CMP byte ptr [BP + 0xc],0x2
  006d:0025  JBE 0x006d:002a
  006d:0027  JMP 0x006d:00ef
  006d:002a  MOV BL,byte ptr [BP + 0xc]
  006d:002d  MOV BH,0x0
  006d:002f  SHL BX,0x1
  006d:0031  JMP word ptr CS:[BX + 0x36]
  006d:003c  LES BX,[BP + 0xe]
  006d:003f  PUSH ES
  006d:0040  PUSH BX
  006d:0041  MOV AX,0x0
  006d:0044  PUSH DS
  006d:0045  PUSH AX
  006d:0046  MOV AL,0x50
  006d:0048  PUSH AX
  006d:0049  LES BX,[BP + 0x4]
  006d:004c  PUSH ES
  006d:004d  PUSH BX
  006d:004e  CALLF 0x0019:0239
  006d:0053  MOV word ptr [BP + -0xa],AX
  006d:0056  LES BX,[BP + 0xe]
  006d:0059  LES AX,ES:[BX + 0x4c]
  006d:005d  JMP 0x006d:0080
  006d:005f  LES BX,[BP + 0xe]
  006d:0062  PUSH ES
  006d:0063  PUSH BX
  006d:0064  MOV AX,0xf
  006d:0067  PUSH DS
  006d:0068  PUSH AX
  006d:0069  MOV AL,0x50
  006d:006b  PUSH AX
  006d:006c  LES BX,[BP + 0x4]
  006d:006f  PUSH ES
  006d:0070  PUSH BX
  006d:0071  CALLF 0x0019:0239
  006d:0076  MOV word ptr [BP + -0xa],AX
  006d:0079  LES BX,[BP + 0xe]
  006d:007c  LES AX,ES:[BX + 0x42]
  006d:0080  JMP 0x006d:00e3
  006d:0082  LES BX,[BP + 0xe]
  006d:0085  LES BX,ES:[BX + 0x2]
  006d:0089  MOV word ptr [BP + -0x4],BX
  006d:008c  MOV word ptr [BP + -0x2],ES
  006d:008f  MOV BL,byte ptr ES:[BX + 0x13]
  006d:0093  MOV BH,0x0
  006d:0095  SHL BX,0x1
  006d:0097  JMP word ptr CS:[BX + 0x9c]
  006d:00a4  LES BX,[BP + 0xe]
  006d:00a7  PUSH ES
  006d:00a8  PUSH BX
  006d:00a9  MOV AX,0x1e
  006d:00ac  JMP 0x006d:00ca
  006d:00ae  LES BX,[BP + 0xe]
  006d:00b1  PUSH ES
  006d:00b2  PUSH BX
  006d:00b3  MOV AX,0x2d
  006d:00b6  JMP 0x006d:00ca
  006d:00b8  LES BX,[BP + 0xe]
  006d:00bb  PUSH ES
  006d:00bc  PUSH BX
  006d:00bd  MOV AX,0x3c
  006d:00c0  JMP 0x006d:00ca
  006d:00c2  LES BX,[BP + 0xe]
  006d:00c5  PUSH ES
  006d:00c6  PUSH BX
  006d:00c7  MOV AX,0x4b
  006d:00ca  PUSH DS
  006d:00cb  PUSH AX
  006d:00cc  MOV AL,0x50
  006d:00ce  PUSH AX
  006d:00cf  LES BX,[BP + 0x4]
  006d:00d2  PUSH ES
  006d:00d3  PUSH BX
  006d:00d4  CALLF 0x0019:0239
  006d:00d9  MOV word ptr [BP + -0xa],AX
  006d:00dc  LES BX,[BP + 0xe]
  006d:00df  LES AX,ES:[BX + 0x56]
  006d:00e3  PUSH ES
  006d:00e4  LES BX,[BP + 0x8]
  006d:00e7  MOV word ptr ES:[BX],AX
  006d:00ea  POP DX
  006d:00eb  MOV word ptr ES:[BX + 0x2],DX
  006d:00ef  MOV SP,BP
  006d:00f1  POP BP
  006d:00f2  RET 0xe

FUN_006d_00f5:
  006d:00f5  PUSH BP
  006d:00f6  MOV BP,SP
  006d:00f8  SUB SP,0x12
  006d:00fb  LES BX,[BP + 0xe]
  006d:00fe  PUSH ES
  006d:00ff  PUSH BX
  006d:0100  PUSH word ptr [BP + 0xc]
  006d:0103  LES BX,[BP + 0x8]
  006d:0106  PUSH ES
  006d:0107  PUSH BX
  006d:0108  LES BX,[BP + 0x4]
  006d:010b  PUSH ES
  006d:010c  PUSH BX
  006d:010d  CALL 0x006d:0002
  006d:0110  LES BX,[BP + 0x4]
  006d:0113  MOV AX,word ptr ES:[BX + 0x2]
  006d:0117  OR AX,word ptr ES:[BX]
  006d:011a  JNZ 0x006d:011f
  006d:011c  JMP 0x006d:01ae
  006d:011f  LES BX,[BP + 0x4]
  006d:0122  LES BX,ES:[BX]
  006d:0125  MOV word ptr [BP + -0x8],BX
  006d:0128  MOV word ptr [BP + -0x6],ES
  006d:012b  LES SI,[BP + 0xe]
  006d:012e  LES BX,ES:[SI + 0x2]
  006d:0132  MOV word ptr [BP + -0x4],BX
  006d:0135  MOV word ptr [BP + -0x2],ES
  006d:0138  CMP byte ptr [BP + 0xc],0x0
  006d:013c  JNZ 0x006d:015b
  006d:013e  LEA BX,[BX + 0x18]
  006d:0141  MOV word ptr [BP + -0x10],BX
  006d:0144  MOV word ptr [BP + -0xe],ES
  006d:0147  MOV AX,word ptr ES:[BX]
  006d:014a  LES SI,[BP + -0x8]
  006d:014d  MOV word ptr ES:[SI + 0xa],AX
  006d:0151  PUSH ES
  006d:0152  LES BX,[BP + -0x10]
  006d:0155  MOV AX,word ptr ES:[BX + 0x2]
  006d:0159  JMP 0x006d:0179
  006d:015b  LES BX,[BP + -0x4]
  006d:015e  LEA BX,[BX + 0x1c]
  006d:0161  MOV word ptr [BP + -0xc],BX
  006d:0164  MOV word ptr [BP + -0xa],ES
  006d:0167  MOV AX,word ptr ES:[BX]
  006d:016a  LES SI,[BP + -0x8]
  006d:016d  MOV word ptr ES:[SI + 0xa],AX
  006d:0171  PUSH ES
  006d:0172  LES BX,[BP + -0xc]
  006d:0175  MOV AX,word ptr ES:[BX + 0x2]
  006d:0179  POP ES
  006d:017a  MOV word ptr ES:[SI + 0xc],AX
  006d:017e  LES BX,[BP + -0x4]
  006d:0181  MOV AX,word ptr ES:[BX + 0x5c]
  006d:0185  LES SI,[BP + -0x8]
  006d:0188  CMP AX,word ptr ES:[SI + 0xa]
  006d:018c  JA 0x006d:0196
  006d:018e  SUB AX,word ptr ES:[SI + 0x12]
  006d:0192  MOV word ptr ES:[SI + 0xa],AX
  006d:0196  LES BX,[BP + -0x4]
  006d:0199  MOV AX,word ptr ES:[BX + 0x5a]
  006d:019d  LES SI,[BP + -0x8]
  006d:01a0  CMP AX,word ptr ES:[SI + 0xc]
  006d:01a4  JA 0x006d:01ae
  006d:01a6  SUB AX,word ptr ES:[SI + 0x14]
  006d:01aa  MOV word ptr ES:[SI + 0xc],AX
  006d:01ae  MOV SP,BP
  006d:01b0  POP BP
  006d:01b1  RET 0xe

FUN_006d_01b4:
  006d:01b4  PUSH BP
  006d:01b5  MOV BP,SP
  006d:01b7  SUB SP,0x12
  006d:01ba  LES BX,[BP + 0x4]
  006d:01bd  LES BX,ES:[BX + 0x2]
  006d:01c1  MOV word ptr [BP + -0x4],BX
  006d:01c4  MOV word ptr [BP + -0x2],ES
  006d:01c7  LEA AX,[BX + 0x1c]
  006d:01ca  MOV word ptr [BP + -0xc],AX
  006d:01cd  MOV word ptr [BP + -0xa],ES
  006d:01d0  LES BX,[BP + -0x4]
  006d:01d3  LEA BX,[BX + 0x18]
  006d:01d6  MOV word ptr [BP + -0x10],BX
  006d:01d9  MOV word ptr [BP + -0xe],ES
  006d:01dc  LES SI,[BP + -0xc]
  006d:01df  PUSH word ptr ES:[SI]
  006d:01e2  PUSH word ptr ES:[SI + 0x2]
  006d:01e6  LES BX,[BP + -0x10]
  006d:01e9  PUSH word ptr ES:[BX]
  006d:01ec  PUSH word ptr ES:[BX + 0x2]
  006d:01f0  CALLF 0x0196:0002
  006d:01f5  MOV AH,0x0
  006d:01f7  SHL AX,0x1
  006d:01f9  MOV BX,AX
  006d:01fb  JMP word ptr CS:[BX + 0x200]
  006d:0208  LES BX,[BP + 0x4]
  006d:020b  PUSH ES
  006d:020c  PUSH BX
  006d:020d  MOV AX,0x5a
  006d:0210  PUSH DS
  006d:0211  PUSH AX
  006d:0212  MOV AL,0x50
  006d:0214  PUSH AX
  006d:0215  LEA AX,[BP + -0x8]
  006d:0218  PUSH SS
  006d:0219  PUSH AX
  006d:021a  CALLF 0x0019:0239
  006d:021f  MOV word ptr [BP + -0x12],AX
  006d:0222  LES BX,[BP + -0x4]
  006d:0225  MOV byte ptr ES:[BX + 0x13],0x0
  006d:022a  JMP 0x006d:0296
  006d:022c  LES BX,[BP + 0x4]
  006d:022f  PUSH ES
  006d:0230  PUSH BX
  006d:0231  MOV AX,0x69
  006d:0234  PUSH DS
  006d:0235  PUSH AX
  006d:0236  MOV AL,0x50
  006d:0238  PUSH AX
  006d:0239  LEA AX,[BP + -0x8]
  006d:023c  PUSH SS
  006d:023d  PUSH AX
  006d:023e  CALLF 0x0019:0239
  006d:0243  MOV word ptr [BP + -0x12],AX
  006d:0246  LES BX,[BP + -0x4]
  006d:0249  MOV byte ptr ES:[BX + 0x13],0x1
  006d:024e  JMP 0x006d:0296
  006d:0250  LES BX,[BP + 0x4]
  006d:0253  PUSH ES
  006d:0254  PUSH BX
  006d:0255  MOV AX,0x78
  006d:0258  PUSH DS
  006d:0259  PUSH AX
  006d:025a  MOV AL,0x50
  006d:025c  PUSH AX
  006d:025d  LEA AX,[BP + -0x8]
  006d:0260  PUSH SS
  006d:0261  PUSH AX
  006d:0262  CALLF 0x0019:0239
  006d:0267  MOV word ptr [BP + -0x12],AX
  006d:026a  LES BX,[BP + -0x4]
  006d:026d  MOV byte ptr ES:[BX + 0x13],0x2
  006d:0272  JMP 0x006d:0296
  006d:0274  LES BX,[BP + 0x4]
  006d:0277  PUSH ES
  006d:0278  PUSH BX
  006d:0279  MOV AX,0x87
  006d:027c  PUSH DS
  006d:027d  PUSH AX
  006d:027e  MOV AL,0x50
  006d:0280  PUSH AX
  006d:0281  LEA AX,[BP + -0x8]
  006d:0284  PUSH SS
  006d:0285  PUSH AX
  006d:0286  CALLF 0x0019:0239
  006d:028b  MOV word ptr [BP + -0x12],AX
  006d:028e  LES BX,[BP + -0x4]
  006d:0291  MOV byte ptr ES:[BX + 0x13],0x3
  006d:0296  LES BX,[BP + -0xc]
  006d:0299  MOV AX,word ptr ES:[BX]
  006d:029c  LES SI,[BP + -0x8]
  006d:029f  MOV word ptr ES:[SI + 0xa],AX
  006d:02a3  PUSH ES
  006d:02a4  LES BX,[BP + -0xc]
  006d:02a7  MOV CX,word ptr ES:[BX + 0x2]
  006d:02ab  POP ES
  006d:02ac  MOV word ptr ES:[SI + 0xc],CX
  006d:02b0  LES BX,[BP + -0x4]
  006d:02b3  MOV CX,word ptr ES:[BX + 0x5c]
  006d:02b7  CMP CX,AX
  006d:02b9  JA 0x006d:02c6
  006d:02bb  LES SI,[BP + -0x8]
  006d:02be  SUB CX,word ptr ES:[SI + 0x12]
  006d:02c2  MOV word ptr ES:[SI + 0xa],CX
  006d:02c6  LES BX,[BP + -0x4]
  006d:02c9  MOV AX,word ptr ES:[BX + 0x5a]
  006d:02cd  LES SI,[BP + -0x8]
  006d:02d0  CMP AX,word ptr ES:[SI + 0xc]
  006d:02d4  JA 0x006d:02de
  006d:02d6  SUB AX,word ptr ES:[SI + 0x14]
  006d:02da  MOV word ptr ES:[SI + 0xc],AX
  006d:02de  LES BX,[BP + -0x8]
  006d:02e1  MOV SP,BP
  006d:02e3  POP BP
  006d:02e4  RET 0x4

DEPRMP_09_MAY_84_02e7:
  006d:02e7  PUSH DS
  006d:02e8  MOV DS,word ptr CS:[0x0]
  006d:02ed  PUSH BP
  006d:02ee  MOV BP,SP
  006d:02f0  SUB SP,0xa
  006d:02f3  CMP byte ptr [BP + 0xa],0x2
  006d:02f7  JNZ 0x006d:035c
  006d:02f9  CMP byte ptr [BP + 0x8],0x1
  006d:02fd  JNZ 0x006d:032e
  006d:02ff  LES BX,[BP + 0xc]
  006d:0302  PUSH ES
  006d:0303  PUSH BX
  006d:0304  MOV AL,0x2
  006d:0306  PUSH AX
  006d:0307  LEA AX,[BP + -0x8]
  006d:030a  PUSH SS
  006d:030b  PUSH AX
  006d:030c  LEA AX,[BP + -0x4]
  006d:030f  PUSH SS
  006d:0310  PUSH AX
  006d:0311  CALL 0x006d:0002
  006d:0314  LES AX,[BP + 0xc]
  006d:0317  PUSH ES
  006d:0318  PUSH AX
  006d:0319  MOV BX,AX
  006d:031b  LES DI,ES:[BX + 0x56]
  006d:031f  PUSH ES
  006d:0320  PUSH DI
  006d:0321  LES BX,[BP + -0x4]
  006d:0324  PUSH ES
  006d:0325  PUSH BX
  006d:0326  MOV AL,0xff
  006d:0328  PUSH AX
  006d:0329  CALLF 0x0106:0002
  006d:032e  LES BX,[BP + 0xc]
  006d:0331  PUSH ES
  006d:0332  PUSH BX
  006d:0333  CALL 0x006d:01b4
  006d:0336  MOV word ptr [BP + -0x4],BX
  006d:0339  MOV word ptr [BP + -0x2],ES
  006d:033c  CMP byte ptr [BP + 0x8],0x1
  006d:0340  JNZ 0x006d:035c
  006d:0342  LES AX,[BP + 0xc]
  006d:0345  PUSH ES
  006d:0346  PUSH AX
  006d:0347  MOV BX,AX
  006d:0349  LES DI,ES:[BX + 0x56]
  006d:034d  PUSH ES
  006d:034e  PUSH DI
  006d:034f  LES BX,[BP + -0x4]
  006d:0352  PUSH ES
  006d:0353  PUSH BX
  006d:0354  MOV AL,0xff
  006d:0356  PUSH AX
  006d:0357  CALLF 0x0108:0002
  006d:035c  MOV SP,BP
  006d:035e  POP BP
  006d:035f  POP DS
  006d:0360  RETF 0x8

DEPRMP_09_MAY_84_0363:
  006d:0363  PUSH DS
  006d:0364  MOV DS,word ptr CS:[0x0]
  006d:0369  PUSH BP
  006d:036a  MOV BP,SP
  006d:036c  SUB SP,0x10
  006d:036f  CMP byte ptr [BP + 0xa],0x2
  006d:0373  JA 0x006d:03d9
  006d:0375  LES BX,[BP + 0xc]
  006d:0378  PUSH ES
  006d:0379  PUSH BX
  006d:037a  PUSH word ptr [BP + 0xa]
  006d:037d  LEA AX,[BP + -0xc]
  006d:0380  PUSH SS
  006d:0381  PUSH AX
  006d:0382  LEA AX,[BP + -0x8]
  006d:0385  PUSH SS
  006d:0386  PUSH AX
  006d:0387  CALL 0x006d:0002
  006d:038a  CMP byte ptr [BP + 0x8],0x1
  006d:038e  JNZ 0x006d:03a7
  006d:0390  LES BX,[BP + 0xc]
  006d:0393  PUSH ES
  006d:0394  PUSH BX
  006d:0395  LES BX,[BP + -0xc]
  006d:0398  PUSH ES
  006d:0399  PUSH BX
  006d:039a  LES BX,[BP + -0x8]
  006d:039d  PUSH ES
  006d:039e  PUSH BX
  006d:039f  MOV AL,0xff
  006d:03a1  PUSH AX
  006d:03a2  CALLF 0x0106:0002
  006d:03a7  LES BX,[BP + 0xc]
  006d:03aa  PUSH ES
  006d:03ab  PUSH BX
  006d:03ac  PUSH word ptr [BP + 0xa]
  006d:03af  LEA AX,[BP + -0xc]
  006d:03b2  PUSH SS
  006d:03b3  PUSH AX
  006d:03b4  LEA AX,[BP + -0x8]
  006d:03b7  PUSH SS
  006d:03b8  PUSH AX
  006d:03b9  CALL 0x006d:00f5
  006d:03bc  CMP byte ptr [BP + 0x8],0x1
  006d:03c0  JNZ 0x006d:03d9
  006d:03c2  LES BX,[BP + 0xc]
  006d:03c5  PUSH ES
  006d:03c6  PUSH BX
  006d:03c7  LES BX,[BP + -0xc]
  006d:03ca  PUSH ES
  006d:03cb  PUSH BX
  006d:03cc  LES BX,[BP + -0x8]
  006d:03cf  PUSH ES
  006d:03d0  PUSH BX
  006d:03d1  MOV AL,0xff
  006d:03d3  PUSH AX
  006d:03d4  CALLF 0x0108:0002
  006d:03d9  MOV SP,BP
  006d:03db  POP BP
  006d:03dc  POP DS
  006d:03dd  RETF 0x8

DEPRMP_09_MAY_84_03e0:
  006d:03e0  PUSH DS
  006d:03e1  MOV DS,word ptr CS:[0x0]
  006d:03e6  PUSH BP
  006d:03e7  MOV BP,SP
  006d:03e9  SUB SP,0x10
  006d:03ec  CMP byte ptr [BP + 0xa],0x2
  006d:03f0  JA 0x006d:0438
  006d:03f2  CMP byte ptr [BP + 0xa],0x2
  006d:03f6  JNZ 0x006d:0406
  006d:03f8  LES BX,[BP + 0xc]
  006d:03fb  PUSH ES
  006d:03fc  PUSH BX
  006d:03fd  CALL 0x006d:01b4
  006d:0400  MOV word ptr [BP + -0x8],BX
  006d:0403  MOV word ptr [BP + -0x6],ES
  006d:0406  LES BX,[BP + 0xc]
  006d:0409  PUSH ES
  006d:040a  PUSH BX
  006d:040b  PUSH word ptr [BP + 0xa]
  006d:040e  LEA AX,[BP + -0xc]
  006d:0411  PUSH SS
  006d:0412  PUSH AX
  006d:0413  LEA AX,[BP + -0x8]
  006d:0416  PUSH SS
  006d:0417  PUSH AX
  006d:0418  CALL 0x006d:00f5
  006d:041b  CMP byte ptr [BP + 0x8],0x1
  006d:041f  JNZ 0x006d:0438
  006d:0421  LES BX,[BP + 0xc]
  006d:0424  PUSH ES
  006d:0425  PUSH BX
  006d:0426  LES BX,[BP + -0xc]
  006d:0429  PUSH ES
  006d:042a  PUSH BX
  006d:042b  LES BX,[BP + -0x8]
  006d:042e  PUSH ES
  006d:042f  PUSH BX
  006d:0430  MOV AL,0xff
  006d:0432  PUSH AX
  006d:0433  CALLF 0x0108:0002
  006d:0438  MOV SP,BP
  006d:043a  POP BP
  006d:043b  POP DS
  006d:043c  RETF 0x8

DEPRMP_09_MAY_84_043f:
  006d:043f  PUSH DS
  006d:0440  MOV DS,word ptr CS:[0x0]
  006d:0445  PUSH BP
  006d:0446  MOV BP,SP
  006d:0448  SUB SP,0xe
  006d:044b  CMP byte ptr [BP + 0x8],0x2
  006d:044f  JA 0x006d:0494
  006d:0451  LES BX,[BP + 0xa]
  006d:0454  PUSH ES
  006d:0455  PUSH BX
  006d:0456  PUSH word ptr [BP + 0x8]
  006d:0459  LEA AX,[BP + -0xc]
  006d:045c  PUSH SS
  006d:045d  PUSH AX
  006d:045e  LEA AX,[BP + -0x8]
  006d:0461  PUSH SS
  006d:0462  PUSH AX
  006d:0463  CALL 0x006d:0002
  006d:0466  LES BX,[BP + 0xa]
  006d:0469  PUSH ES
  006d:046a  PUSH BX
  006d:046b  LEA AX,[BP + -0x8]
  006d:046e  PUSH SS
  006d:046f  PUSH AX
  006d:0470  MOV AX,0x1
  006d:0473  PUSH AX
  006d:0474  MOV AX,0xbfff
  006d:0477  PUSH AX
  006d:0478  MOV AX,0x0
  006d:047b  PUSH AX
  006d:047c  CALLF 0x0110:0002
  006d:0481  MOV word ptr [BP + -0xe],AX
  006d:0484  CMP AX,-0x1
  006d:0487  JG 0x006d:0494
  006d:0489  LES BX,[BP + 0xa]
  006d:048c  PUSH ES
  006d:048d  PUSH BX
  006d:048e  PUSH AX
  006d:048f  CALLF 0x0182:0002
  006d:0494  MOV SP,BP
  006d:0496  POP BP
  006d:0497  POP DS
  006d:0498  RETF 0x6
