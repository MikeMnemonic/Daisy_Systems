
caseD_d8:
  000b:0002  PUSH BP
  000b:0003  MOV BP,SP
  000b:0005  MOV AX,word ptr [BP + 0x4]
  000b:0008  OR AX,AX
  000b:000a  JZ 0x000b:0035
  000b:000c  DEC AX
  000b:000d  MOV word ptr [BP + 0x4],AX
  000b:0010  LES BX,[BP + 0x6]
  000b:0013  MOV SI,AX
  000b:0015  MOV AL,byte ptr ES:[BX + SI]
  000b:0018  MOV DI,0x0
  000b:001b  MOV CX,0x1a
  000b:001e  PUSH DS
  000b:001f  POP ES
  000b:0020  CLD
  000b:0021  MOV DX,CX
  000b:0023  JCXZ 0x000b:002b
  000b:0025  SCASB.REPNE ES:DI
  000b:0027  JNZ 0x000b:0021
  000b:0029  SUB DX,CX
  000b:002b  DEC DX
  000b:002c  CMP DX,-0x1
  000b:002f  JZ 0x000b:0005
  000b:0031  MOV AL,0xff
  000b:0033  JMP 0x000b:0037
  000b:0035  MOV AL,0x0
  000b:0037  POP BP
  000b:0038  RET 0x6

DEBLKU_16_FEB_83_003b:
  000b:003b  PUSH DS
  000b:003c  MOV DS,word ptr CS:[0x0]
  000b:0041  PUSH BP
  000b:0042  MOV BP,SP
  000b:0044  SUB SP,0xe
  000b:0047  LES BX,[BP + 0x12]
  000b:004a  LES BX,ES:[BX + 0x2]
  000b:004e  MOV word ptr [BP + -0x4],BX
  000b:0051  MOV word ptr [BP + -0x2],ES
  000b:0054  LES BX,ES:[BX + 0x6e]
  000b:0058  MOV word ptr [BP + -0x8],BX
  000b:005b  MOV word ptr [BP + -0x6],ES
  000b:005e  LES AX,ES:[BX + 0x10]
  000b:0062  MOV word ptr [BP + -0xc],AX
  000b:0065  MOV word ptr [BP + -0xa],ES
  000b:0068  CMP byte ptr [BP + 0xc],0x13
  000b:006c  JA 0x000b:0089
  000b:006e  LES BX,[BP + 0xe]
  000b:0071  PUSH ES
  000b:0072  PUSH BX
  000b:0073  PUSH word ptr [BP + 0xc]
  000b:0076  MOV AX,0x0
  000b:0079  MOV DX,AX
  000b:007b  PUSH DX
  000b:007c  PUSH AX
  000b:007d  MOV AL,0x0
  000b:007f  PUSH AX
  000b:0080  CALLF 0x01f9:0036
  000b:0085  CMP AL,0xff
  000b:0087  JZ 0x000b:008e
  000b:0089  MOV AX,0xfec8
  000b:008c  JMP 0x000b:00ca
  000b:008e  LES BX,[BP + 0x8]
  000b:0091  MOV byte ptr ES:[BX],0x1
  000b:0095  PUSH ES
  000b:0096  LES SI,[BP + -0xc]
  000b:0099  MOV AX,word ptr ES:[SI + 0x41]
  000b:009d  MOV DX,word ptr ES:[SI + 0x43]
  000b:00a1  POP ES
  000b:00a2  MOV word ptr ES:[BX + 0x1],AX
  000b:00a6  MOV word ptr ES:[BX + 0x3],DX
  000b:00aa  MOV AL,byte ptr [BP + 0xc]
  000b:00ad  MOV byte ptr ES:[BX + 0x5],AL
  000b:00b1  LEA DI,[BX + 0x6]
  000b:00b4  MOV AH,0x0
  000b:00b6  MOV CX,AX
  000b:00b8  PUSH ES
  000b:00b9  LES SI,[BP + 0xe]
  000b:00bc  PUSH DS
  000b:00bd  PUSH ES
  000b:00be  MOV ES,word ptr [BP + -0x10]
  000b:00c1  POP DS
  000b:00c2  CLD
  000b:00c3  MOVSB.REP ES:DI,SI
  000b:00c5  POP DS
  000b:00c6  POP CX
  000b:00c7  MOV AX,0x2
  000b:00ca  MOV SP,BP
  000b:00cc  POP BP
  000b:00cd  POP DS
  000b:00ce  RETF 0xe

DEBLKU_16_FEB_83_00d1:
  000b:00d1  PUSH DS
  000b:00d2  MOV DS,word ptr CS:[0x0]
  000b:00d7  PUSH BP
  000b:00d8  MOV BP,SP
  000b:00da  SUB SP,0x16
  000b:00dd  LES BX,[BP + 0xc]
  000b:00e0  LES BX,ES:[BX + 0x1a]
  000b:00e4  MOV word ptr [BP + -0x4],BX
  000b:00e7  MOV word ptr [BP + -0x2],ES
  000b:00ea  LES BX,ES:[BX]
  000b:00ed  PUSH ES
  000b:00ee  PUSH BX
  000b:00ef  LES BX,[BP + 0x8]
  000b:00f2  PUSH ES
  000b:00f3  PUSH BX
  000b:00f4  LEA AX,[BP + -0x14]
  000b:00f7  PUSH SS
  000b:00f8  PUSH AX
  000b:00f9  CALLF 0x01f3:00f3
  000b:00fe  MOV word ptr [BP + -0x16],AX
  000b:0101  CMP AX,0xfed6
  000b:0104  JZ 0x000b:0110
  000b:0106  CMP AX,0xfed5
  000b:0109  JZ 0x000b:0110
  000b:010b  CMP AX,0xfedb
  000b:010e  JNZ 0x000b:0115
  000b:0110  MOV AX,0xfe86
  000b:0113  JMP 0x000b:013c
  000b:0115  CMP word ptr [BP + -0x16],0x2
  000b:0119  JZ 0x000b:0120
  000b:011b  MOV AX,0xfe8a
  000b:011e  JMP 0x000b:013c
  000b:0120  TEST word ptr [BP + -0x12],0x8000
  000b:0125  JNZ 0x000b:012c
  000b:0127  MOV AX,0xfe85
  000b:012a  JMP 0x000b:013c
  000b:012c  MOV AX,word ptr [BP + -0x6]
  000b:012f  OR AX,word ptr [BP + -0x8]
  000b:0132  JNZ 0x000b:0139
  000b:0134  MOV AX,0xfe84
  000b:0137  JMP 0x000b:013c
  000b:0139  MOV AX,0xfe83
  000b:013c  MOV SP,BP
  000b:013e  POP BP
  000b:013f  POP DS
  000b:0140  RETF 0x8

DEBLKU_16_FEB_83_0143:
  000b:0143  PUSH DS
  000b:0144  MOV DS,word ptr CS:[0x0]
  000b:0149  PUSH BP
  000b:014a  MOV BP,SP
  000b:014c  SUB SP,0x6
  000b:014f  LES BX,[BP + 0x8]
  000b:0152  MOV AX,word ptr ES:[BX + 0x8]
  000b:0156  CMP AX,word ptr ES:[BX + 0xa]
  000b:015a  JNC 0x000b:015f
  000b:015c  JMP 0x000b:020d
  000b:015f  ADD AX,word ptr ES:[BX + 0x10]
  000b:0163  CMP AX,word ptr ES:[BX + 0x12]
  000b:0167  JBE 0x000b:016e
  000b:0169  MOV AX,0xfe71
  000b:016c  JMP 0x000b:019b
  000b:016e  LEA AX,[BP + -0x4]
  000b:0171  PUSH SS
  000b:0172  PUSH AX
  000b:0173  LES BX,[BP + 0x8]
  000b:0176  MOV AX,word ptr ES:[BX + 0x8]
  000b:017a  ADD AX,word ptr ES:[BX + 0x10]
  000b:017e  MUL word ptr ES:[BX + 0x6]
  000b:0182  MOV DX,0x0
  000b:0185  PUSH DX
  000b:0186  PUSH AX
  000b:0187  MOV AX,0x0
  000b:018a  PUSH AX
  000b:018b  CALLF 0x01fa:0087
  000b:0190  MOV word ptr [BP + -0x6],AX
  000b:0193  CMP AX,0x2
  000b:0196  JZ 0x000b:019d
  000b:0198  MOV AX,0xfe87
  000b:019b  JMP 0x000b:0210
  000b:019d  LES BX,[BP + 0x8]
  000b:01a0  LES AX,ES:[BX]
  000b:01a3  MOV DI,ES
  000b:01a5  OR DI,AX
  000b:01a7  JZ 0x000b:01ed
  000b:01a9  LES BX,[BP + 0x8]
  000b:01ac  MOV AX,word ptr ES:[BX + 0xa]
  000b:01b0  MUL word ptr ES:[BX + 0x6]
  000b:01b4  LES SI,ES:[BX]
  000b:01b7  MOV CX,AX
  000b:01b9  PUSH ES
  000b:01ba  LES DI,[BP + -0x4]
  000b:01bd  PUSH DS
  000b:01be  MOV DS,word ptr [BP + -0x8]
  000b:01c1  CLD
  000b:01c2  MOVSB.REP ES:DI,SI
  000b:01c4  POP DS
  000b:01c5  POP CX
  000b:01c6  LES BX,[BP + 0x8]
  000b:01c9  LES BX,ES:[BX]
  000b:01cc  PUSH ES
  000b:01cd  PUSH BX
  000b:01ce  CALLF 0x01fa:0090
  000b:01d3  MOV word ptr [BP + -0x6],AX
  000b:01d6  CMP AX,0x2
  000b:01d9  JZ 0x000b:01ed
  000b:01db  LES BX,[BP + -0x4]
  000b:01de  PUSH ES
  000b:01df  PUSH BX
  000b:01e0  CALLF 0x01fa:0090
  000b:01e5  MOV word ptr [BP + -0x6],AX
  000b:01e8  MOV AX,0xfeca
  000b:01eb  JMP 0x000b:0210
  000b:01ed  LES BX,[BP + 0x8]
  000b:01f0  MOV AX,word ptr ES:[BX + 0x8]
  000b:01f4  ADD AX,word ptr ES:[BX + 0x10]
  000b:01f8  MOV word ptr ES:[BX + 0xa],AX
  000b:01fc  PUSH ES
  000b:01fd  LES AX,[BP + -0x4]
  000b:0200  PUSH ES
  000b:0201  MOV ES,word ptr [BP + -0x8]
  000b:0204  MOV word ptr ES:[BX],AX
  000b:0207  POP DX
  000b:0208  MOV word ptr ES:[BX + 0x2],DX
  000b:020c  POP CX
  000b:020d  MOV AX,0x2
  000b:0210  MOV SP,BP
  000b:0212  POP BP
  000b:0213  POP DS
  000b:0214  RETF 0x8

DEBLKU_16_FEB_83_0217:
  000b:0217  PUSH DS
  000b:0218  MOV DS,word ptr CS:[0x0]
  000b:021d  PUSH BP
  000b:021e  MOV BP,SP
  000b:0220  SUB SP,0xe
  000b:0223  CMP byte ptr [BP + 0xa],0x0
  000b:0227  JNZ 0x000b:022e
  000b:0229  MOV AX,0xfe88
  000b:022c  JMP 0x000b:029e
  000b:022e  LES BX,[BP + 0x10]
  000b:0231  LEA AX,[BX + 0xb0]
  000b:0235  MOV word ptr [BP + -0xc],AX
  000b:0238  MOV word ptr [BP + -0xa],ES
  000b:023b  LES BX,[BP + 0x10]
  000b:023e  PUSH ES
  000b:023f  PUSH BX
  000b:0240  LES BX,[BP + -0xc]
  000b:0243  PUSH ES
  000b:0244  PUSH BX
  000b:0245  CALLF 0x000b:0143
  000b:024a  MOV word ptr [BP + -0xe],AX
  000b:024d  CMP AX,0x2
  000b:0250  JNZ 0x000b:029e
  000b:0252  LES BX,[BP + 0x10]
  000b:0255  LES BX,ES:[BX + 0xb0]
  000b:025a  MOV word ptr [BP + -0x8],BX
  000b:025d  MOV word ptr [BP + -0x6],ES
  000b:0260  LES SI,[BP + -0xc]
  000b:0263  MOV AX,word ptr ES:[SI + 0x8]
  000b:0267  MOV CX,0x15
  000b:026a  MUL CX
  000b:026c  MOV SI,AX
  000b:026e  MOV AL,byte ptr [BP + 0x8]
  000b:0271  LES BX,[BP + -0x8]
  000b:0274  MOV byte ptr ES:[BX + SI],AL
  000b:0277  MOV AL,byte ptr [BP + 0xa]
  000b:027a  MOV byte ptr ES:[BX + SI + 0x1],AL
  000b:027e  LEA DI,[BX + SI + 0x2]
  000b:0281  MOV AH,0x0
  000b:0283  MOV CX,AX
  000b:0285  PUSH ES
  000b:0286  LES SI,[BP + 0xc]
  000b:0289  PUSH DS
  000b:028a  PUSH ES
  000b:028b  MOV ES,word ptr [BP + -0x10]
  000b:028e  POP DS
  000b:028f  CLD
  000b:0290  MOVSB.REP ES:DI,SI
  000b:0292  POP DS
  000b:0293  POP CX
  000b:0294  LES BX,[BP + -0xc]
  000b:0297  INC word ptr ES:[BX + 0x8]
  000b:029b  MOV AX,0x2
  000b:029e  MOV SP,BP
  000b:02a0  POP BP
  000b:02a1  POP DS
  000b:02a2  RETF 0xc

DEBLKU_16_FEB_83_0323:
  000b:0323  PUSH DS
  000b:0324  MOV DS,word ptr CS:[0x0]
  000b:0329  PUSH BP
  000b:032a  MOV BP,SP
  000b:032c  SUB SP,0x36
  000b:032f  LES BX,[BP + 0xc]
  000b:0332  LES AX,ES:[BX + 0x1a]
  000b:0336  MOV word ptr [BP + -0x4],AX
  000b:0339  MOV word ptr [BP + -0x2],ES
  000b:033c  MOV word ptr [BP + -0x6],0x14
  000b:0341  LES BX,[BP + 0x8]
  000b:0344  PUSH ES
  000b:0345  PUSH BX
  000b:0346  LEA AX,[BP + -0x1c]
  000b:0349  PUSH SS
  000b:034a  PUSH AX
  000b:034b  LEA AX,[BP + -0x6]
  000b:034e  PUSH SS
  000b:034f  PUSH AX
  000b:0350  CALLF 0x011a:0002
  000b:0355  LEA AX,[BP + -0x1c]
  000b:0358  PUSH SS
  000b:0359  PUSH AX
  000b:035a  PUSH word ptr [BP + -0x6]
  000b:035d  CALL 0x000b:0002
  000b:0360  CMP AL,0xff
  000b:0362  JNZ 0x000b:0369
  000b:0364  MOV AX,0xfe2b
  000b:0367  JMP 0x000b:03ce
  000b:0369  LES BX,[BP + 0xc]
  000b:036c  PUSH ES
  000b:036d  PUSH BX
  000b:036e  LEA AX,[BP + -0x1c]
  000b:0371  PUSH SS
  000b:0372  PUSH AX
  000b:0373  PUSH word ptr [BP + -0x6]
  000b:0376  LEA AX,[BP + -0x35]
  000b:0379  PUSH SS
  000b:037a  PUSH AX
  000b:037b  CALLF 0x000b:003b
  000b:0380  MOV word ptr [BP + -0x8],AX
  000b:0383  CMP AX,0x2
  000b:0386  JNZ 0x000b:03ce
  000b:0388  LES BX,[BP + -0x4]
  000b:038b  LES BX,ES:[BX]
  000b:038e  PUSH ES
  000b:038f  PUSH BX
  000b:0390  LEA AX,[BP + -0x35]
  000b:0393  PUSH SS
  000b:0394  PUSH AX
  000b:0395  MOV AX,0xeee
  000b:0398  PUSH AX
  000b:0399  CALLF 0x01f3:00b4
  000b:039e  MOV word ptr [BP + -0x8],AX
  000b:03a1  CMP AX,0xfed4
  000b:03a4  JNZ 0x000b:03ab
  000b:03a6  MOV AX,0xfe85
  000b:03a9  JMP 0x000b:03ce
  000b:03ab  CMP word ptr [BP + -0x8],0x2
  000b:03af  JZ 0x000b:03b6
  000b:03b1  MOV AX,0xfecc
  000b:03b4  JMP 0x000b:03ce
  000b:03b6  LES BX,[BP + 0xc]
  000b:03b9  PUSH ES
  000b:03ba  PUSH BX
  000b:03bb  LEA AX,[BP + -0x1c]
  000b:03be  PUSH SS
  000b:03bf  PUSH AX
  000b:03c0  PUSH word ptr [BP + -0x6]
  000b:03c3  MOV AL,0x1
  000b:03c5  PUSH AX
  000b:03c6  CALLF 0x000b:0217
  000b:03cb  MOV word ptr [BP + -0x8],AX
  000b:03ce  MOV SP,BP
  000b:03d0  POP BP
  000b:03d1  POP DS
  000b:03d2  RETF 0x8

DEBLKU_16_FEB_83_03d5:
  000b:03d5  PUSH DS
  000b:03d6  MOV DS,word ptr CS:[0x0]
  000b:03db  PUSH BP
  000b:03dc  MOV BP,SP
  000b:03de  SUB SP,0x64
  000b:03e1  LES BX,[BP + 0x10]
  000b:03e4  LES AX,ES:[BX + 0x1a]
  000b:03e8  MOV word ptr [BP + -0x4],AX
  000b:03eb  MOV word ptr [BP + -0x2],ES
  000b:03ee  MOV word ptr [BP + -0x6],0x14
  000b:03f3  LES BX,[BP + 0xc]
  000b:03f6  PUSH ES
  000b:03f7  PUSH BX
  000b:03f8  LEA AX,[BP + -0x1e]
  000b:03fb  PUSH SS
  000b:03fc  PUSH AX
  000b:03fd  LEA AX,[BP + -0x6]
  000b:0400  PUSH SS
  000b:0401  PUSH AX
  000b:0402  CALLF 0x011a:0002
  000b:0407  LES BX,[BP + 0x10]
  000b:040a  PUSH ES
  000b:040b  PUSH BX
  000b:040c  LEA AX,[BP + -0x1e]
  000b:040f  PUSH SS
  000b:0410  PUSH AX
  000b:0411  PUSH word ptr [BP + -0x6]
  000b:0414  LEA AX,[BP + -0x4b]
  000b:0417  PUSH SS
  000b:0418  PUSH AX
  000b:0419  CALLF 0x000b:003b
  000b:041e  MOV word ptr [BP + -0xa],AX
  000b:0421  CMP AX,0x2
  000b:0424  JNZ 0x000b:049c
  000b:0426  MOV word ptr [BP + -0x8],0x14
  000b:042b  LES BX,[BP + 0x8]
  000b:042e  PUSH ES
  000b:042f  PUSH BX
  000b:0430  LEA AX,[BP + -0x32]
  000b:0433  PUSH SS
  000b:0434  PUSH AX
  000b:0435  LEA AX,[BP + -0x8]
  000b:0438  PUSH SS
  000b:0439  PUSH AX
  000b:043a  CALLF 0x011a:0002
  000b:043f  LEA AX,[BP + -0x32]
  000b:0442  PUSH SS
  000b:0443  PUSH AX
  000b:0444  PUSH word ptr [BP + -0x8]
  000b:0447  CALL 0x000b:0002
  000b:044a  CMP AL,0xff
  000b:044c  JNZ 0x000b:0453
  000b:044e  MOV AX,0xfe2b
  000b:0451  JMP 0x000b:049c
  000b:0453  LES BX,[BP + 0x10]
  000b:0456  PUSH ES
  000b:0457  PUSH BX
  000b:0458  LEA AX,[BP + -0x32]
  000b:045b  PUSH SS
  000b:045c  PUSH AX
  000b:045d  PUSH word ptr [BP + -0x8]
  000b:0460  LEA AX,[BP + -0x64]
  000b:0463  PUSH SS
  000b:0464  PUSH AX
  000b:0465  CALLF 0x000b:003b
  000b:046a  MOV word ptr [BP + -0xa],AX
  000b:046d  CMP AX,0x2
  000b:0470  JNZ 0x000b:04d6
  000b:0472  MOV AX,word ptr [BP + -0x6]
  000b:0475  CMP AX,word ptr [BP + -0x8]
  000b:0478  JNZ 0x000b:049e
  000b:047a  MOV CX,AX
  000b:047c  LEA SI,[BP + -0x1e]
  000b:047f  LEA DI,[BP + -0x32]
  000b:0482  PUSH SS
  000b:0483  POP ES
  000b:0484  PUSH DS
  000b:0485  PUSH SS
  000b:0486  POP DS
  000b:0487  CLD
  000b:0488  MOV DX,CX
  000b:048a  JCXZ 0x000b:0492
  000b:048c  CMPSB.REPE ES:DI,SI
  000b:048e  JZ 0x000b:0488
  000b:0490  SUB DX,CX
  000b:0492  DEC DX
  000b:0493  POP DS
  000b:0494  CMP DX,-0x1
  000b:0497  JNZ 0x000b:049e
  000b:0499  MOV AX,0x2
  000b:049c  JMP 0x000b:04d6
  000b:049e  LES BX,[BP + 0x10]
  000b:04a1  PUSH ES
  000b:04a2  PUSH BX
  000b:04a3  LEA AX,[BP + -0x4b]
  000b:04a6  PUSH SS
  000b:04a7  PUSH AX
  000b:04a8  CALLF 0x000b:00d1
  000b:04ad  MOV word ptr [BP + -0xa],AX
  000b:04b0  CMP AX,0xfe86
  000b:04b3  JNZ 0x000b:04e9
  000b:04b5  LES BX,[BP + -0x4]
  000b:04b8  LES BX,ES:[BX]
  000b:04bb  PUSH ES
  000b:04bc  PUSH BX
  000b:04bd  LEA AX,[BP + -0x4b]
  000b:04c0  PUSH SS
  000b:04c1  PUSH AX
  000b:04c2  MOV AX,0xeee
  000b:04c5  PUSH AX
  000b:04c6  CALLF 0x01f3:00b4
  000b:04cb  MOV word ptr [BP + -0xa],AX
  000b:04ce  CMP AX,0x2
  000b:04d1  JZ 0x000b:04d8
  000b:04d3  MOV AX,0xfecc
  000b:04d6  JMP 0x000b:054a
  000b:04d8  LES BX,[BP + 0x10]
  000b:04db  PUSH ES
  000b:04dc  PUSH BX
  000b:04dd  LEA AX,[BP + -0x1e]
  000b:04e0  PUSH SS
  000b:04e1  PUSH AX
  000b:04e2  PUSH word ptr [BP + -0x6]
  000b:04e5  MOV AL,0x1
  000b:04e7  JMP 0x000b:0541
  000b:04e9  MOV AX,word ptr [BP + -0xa]
  000b:04ec  CMP AX,0xfe85
  000b:04ef  JZ 0x000b:054a
  000b:04f1  LES BX,[BP + -0x4]
  000b:04f4  LES BX,ES:[BX]
  000b:04f7  PUSH ES
  000b:04f8  PUSH BX
  000b:04f9  LEA AX,[BP + -0x4b]
  000b:04fc  PUSH SS
  000b:04fd  PUSH AX
  000b:04fe  LEA AX,[BP + -0x5f]
  000b:0501  PUSH SS
  000b:0502  PUSH AX
  000b:0503  CALLF 0x01f3:00ea
  000b:0508  MOV word ptr [BP + -0xa],AX
  000b:050b  CMP AX,0x2
  000b:050e  JZ 0x000b:0515
  000b:0510  MOV AX,0xfe85
  000b:0513  JMP 0x000b:054a
  000b:0515  LES BX,[BP + 0x10]
  000b:0518  PUSH ES
  000b:0519  PUSH BX
  000b:051a  LEA AX,[BP + -0x1e]
  000b:051d  PUSH SS
  000b:051e  PUSH AX
  000b:051f  PUSH word ptr [BP + -0x6]
  000b:0522  MOV AL,0x2
  000b:0524  PUSH AX
  000b:0525  CALLF 0x000b:0217
  000b:052a  MOV word ptr [BP + -0xa],AX
  000b:052d  CMP AX,0x2
  000b:0530  JNZ 0x000b:054a
  000b:0532  LES BX,[BP + 0x10]
  000b:0535  PUSH ES
  000b:0536  PUSH BX
  000b:0537  LEA AX,[BP + -0x32]
  000b:053a  PUSH SS
  000b:053b  PUSH AX
  000b:053c  PUSH word ptr [BP + -0x8]
  000b:053f  MOV AL,0x2
  000b:0541  PUSH AX
  000b:0542  CALLF 0x000b:0217
  000b:0547  MOV word ptr [BP + -0xa],AX
  000b:054a  MOV SP,BP
  000b:054c  POP BP
  000b:054d  POP DS
  000b:054e  RETF 0xc

DEBLKU_16_FEB_83_0551:
  000b:0551  PUSH DS
  000b:0552  MOV DS,word ptr CS:[0x0]
  000b:0557  PUSH BP
  000b:0558  MOV BP,SP
  000b:055a  SUB SP,0x38
  000b:055d  LES BX,[BP + 0xc]
  000b:0560  LES AX,ES:[BX + 0x1a]
  000b:0564  MOV word ptr [BP + -0x4],AX
  000b:0567  MOV word ptr [BP + -0x2],ES
  000b:056a  MOV word ptr [BP + -0x6],0x14
  000b:056f  LES BX,[BP + 0xc]
  000b:0572  PUSH ES
  000b:0573  PUSH BX
  000b:0574  LES BX,[BP + 0x8]
  000b:0577  PUSH ES
  000b:0578  PUSH BX
  000b:0579  LEA AX,[BP + -0x1c]
  000b:057c  PUSH SS
  000b:057d  PUSH AX
  000b:057e  LEA AX,[BP + -0x6]
  000b:0581  PUSH SS
  000b:0582  PUSH AX
  000b:0583  LEA AX,[BP + -0x37]
  000b:0586  PUSH SS
  000b:0587  PUSH AX
  000b:0588  CALLF 0x0120:0002
  000b:058d  LES BX,[BP + 0xc]
  000b:0590  PUSH ES
  000b:0591  PUSH BX
  000b:0592  LEA AX,[BP + -0x1c]
  000b:0595  PUSH SS
  000b:0596  PUSH AX
  000b:0597  PUSH word ptr [BP + -0x6]
  000b:059a  LEA AX,[BP + -0x35]
  000b:059d  PUSH SS
  000b:059e  PUSH AX
  000b:059f  CALLF 0x000b:003b
  000b:05a4  MOV word ptr [BP + -0x8],AX
  000b:05a7  CMP AX,0x2
  000b:05aa  JNZ 0x000b:0607
  000b:05ac  LES BX,[BP + 0xc]
  000b:05af  PUSH ES
  000b:05b0  PUSH BX
  000b:05b1  LEA AX,[BP + -0x35]
  000b:05b4  PUSH SS
  000b:05b5  PUSH AX
  000b:05b6  CALLF 0x000b:00d1
  000b:05bb  MOV word ptr [BP + -0x8],AX
  000b:05be  CMP AX,0xfe86
  000b:05c1  JNZ 0x000b:05c8
  000b:05c3  MOV AX,0x2
  000b:05c6  JMP 0x000b:0607
  000b:05c8  MOV AX,word ptr [BP + -0x8]
  000b:05cb  CMP AX,0xfe84
  000b:05ce  JNZ 0x000b:0607
  000b:05d0  LES BX,[BP + -0x4]
  000b:05d3  LES BX,ES:[BX]
  000b:05d6  PUSH ES
  000b:05d7  PUSH BX
  000b:05d8  LEA AX,[BP + -0x35]
  000b:05db  PUSH SS
  000b:05dc  PUSH AX
  000b:05dd  CALLF 0x01f3:00d8
  000b:05e2  MOV word ptr [BP + -0x8],AX
  000b:05e5  CMP AX,0x2
  000b:05e8  JZ 0x000b:05ef
  000b:05ea  MOV AX,0xfe89
  000b:05ed  JMP 0x000b:0607
  000b:05ef  LES BX,[BP + 0xc]
  000b:05f2  PUSH ES
  000b:05f3  PUSH BX
  000b:05f4  LEA AX,[BP + -0x1c]
  000b:05f7  PUSH SS
  000b:05f8  PUSH AX
  000b:05f9  PUSH word ptr [BP + -0x6]
  000b:05fc  MOV AL,0x0
  000b:05fe  PUSH AX
  000b:05ff  CALLF 0x000b:0217
  000b:0604  MOV word ptr [BP + -0x8],AX
  000b:0607  MOV SP,BP
  000b:0609  POP BP
  000b:060a  POP DS
  000b:060b  RETF 0x8

DEBLKU_16_FEB_83_060e:
  000b:060e  PUSH DS
  000b:060f  MOV DS,word ptr CS:[0x0]
  000b:0614  PUSH BP
  000b:0615  MOV BP,SP
  000b:0617  SUB SP,0x6
  000b:061a  LES BX,[BP + 0x8]
  000b:061d  LEA AX,[BX + 0xb0]
  000b:0621  MOV word ptr [BP + -0x4],AX
  000b:0624  MOV word ptr [BP + -0x2],ES
  000b:0627  MOV BX,AX
  000b:0629  MOV AX,0x0
  000b:062c  MOV word ptr ES:[BX + 0x8],AX
  000b:0630  MOV word ptr ES:[BX + 0xa],AX
  000b:0634  LES BX,[BP + 0x8]
  000b:0637  LES AX,ES:[BX + 0xb0]
  000b:063c  MOV DI,ES
  000b:063e  OR DI,AX
  000b:0640  JZ 0x000b:0668
  000b:0642  PUSH ES
  000b:0643  PUSH AX
  000b:0644  CALLF 0x01fa:0090
  000b:0649  MOV word ptr [BP + -0x6],AX
  000b:064c  CMP AX,0x2
  000b:064f  JZ 0x000b:0656
  000b:0651  MOV AX,0xfeca
  000b:0654  JMP 0x000b:066b
  000b:0656  MOV AX,0x0
  000b:0659  MOV DX,AX
  000b:065b  LES BX,[BP + 0x8]
  000b:065e  MOV word ptr ES:[BX + 0xb0],AX
  000b:0663  MOV word ptr ES:[BX + 0xb2],DX
  000b:0668  MOV AX,0x2
  000b:066b  MOV SP,BP
  000b:066d  POP BP
  000b:066e  POP DS
  000b:066f  RETF 0x4

DEBLKU_16_FEB_83_0672:
  000b:0672  PUSH DS
  000b:0673  MOV DS,word ptr CS:[0x0]
  000b:0678  PUSH BP
  000b:0679  MOV BP,SP
  000b:067b  SUB SP,0x46
  000b:067e  LES BX,[BP + 0x8]
  000b:0681  LES AX,ES:[BX + 0x1a]
  000b:0685  MOV word ptr [BP + -0x10],AX
  000b:0688  MOV word ptr [BP + -0xe],ES
  000b:068b  LES BX,[BP + 0x8]
  000b:068e  LEA AX,[BX + 0xb0]
  000b:0692  MOV word ptr [BP + -0x4],AX
  000b:0695  MOV word ptr [BP + -0x2],ES
  000b:0698  LES BX,[BP + 0x8]
  000b:069b  LES AX,ES:[BX + 0xb0]
  000b:06a0  MOV word ptr [BP + -0xc],AX
  000b:06a3  MOV word ptr [BP + -0xa],ES
  000b:06a6  LES BX,[BP + -0x4]
  000b:06a9  MOV AX,word ptr ES:[BX + 0x8]
  000b:06ad  OR AX,AX
  000b:06af  JNZ 0x000b:06b4
  000b:06b1  JMP 0x000b:0781
  000b:06b4  DEC AX
  000b:06b5  MOV word ptr [BP + -0x12],AX
  000b:06b8  MOV AX,word ptr [BP + -0x12]
  000b:06bb  OR AX,AX
  000b:06bd  JGE 0x000b:06c2
  000b:06bf  JMP 0x000b:0781
  000b:06c2  LES BX,[BP + 0x8]
  000b:06c5  PUSH ES
  000b:06c6  PUSH BX
  000b:06c7  MOV CX,0x15
  000b:06ca  IMUL CX
  000b:06cc  MOV SI,AX
  000b:06ce  LES BX,[BP + -0xc]
  000b:06d1  LEA DX,[BX + SI + 0x2]
  000b:06d4  PUSH ES
  000b:06d5  PUSH DX
  000b:06d6  LES BX,[BP + -0xc]
  000b:06d9  PUSH word ptr ES:[BX + SI + 0x1]
  000b:06dd  LEA AX,[BP + -0x2d]
  000b:06e0  PUSH SS
  000b:06e1  PUSH AX
  000b:06e2  CALLF 0x000b:003b
  000b:06e7  MOV word ptr [BP + -0x14],AX
  000b:06ea  CMP AX,0x2
  000b:06ed  JNZ 0x000b:0743
  000b:06ef  MOV AX,word ptr [BP + -0x12]
  000b:06f2  MOV CX,0x15
  000b:06f5  IMUL CX
  000b:06f7  LES BX,[BP + -0xc]
  000b:06fa  MOV SI,AX
  000b:06fc  MOV BL,byte ptr ES:[BX + SI]
  000b:06ff  MOV BH,0x0
  000b:0701  SHL BX,0x1
  000b:0703  JMP word ptr CS:[BX + 0x708]
  000b:070e  LES BX,[BP + -0x10]
  000b:0711  LES BX,ES:[BX]
  000b:0714  PUSH ES
  000b:0715  PUSH BX
  000b:0716  LEA AX,[BP + -0x2d]
  000b:0719  PUSH SS
  000b:071a  PUSH AX
  000b:071b  MOV AX,0xeee
  000b:071e  PUSH AX
  000b:071f  CALLF 0x01f3:00b4
  000b:0724  JMP 0x000b:076d
  000b:0726  LES BX,[BP + -0x10]
  000b:0729  LES BX,ES:[BX]
  000b:072c  PUSH ES
  000b:072d  PUSH BX
  000b:072e  LEA AX,[BP + -0x2d]
  000b:0731  PUSH SS
  000b:0732  PUSH AX
  000b:0733  CALLF 0x01f3:00d8
  000b:0738  MOV word ptr [BP + -0x14],AX
  000b:073b  CMP AX,0x2
  000b:073e  JZ 0x000b:077a
  000b:0740  MOV AX,0xfe89
  000b:0743  JMP 0x000b:078e
  000b:0745  MOV AX,word ptr [BP + -0x12]
  000b:0748  DEC AX
  000b:0749  MOV word ptr [BP + -0x12],AX
  000b:074c  LES BX,[BP + -0x10]
  000b:074f  LES BX,ES:[BX]
  000b:0752  PUSH ES
  000b:0753  PUSH BX
  000b:0754  LEA CX,[BP + -0x2d]
  000b:0757  PUSH SS
  000b:0758  PUSH CX
  000b:0759  MOV CX,0x15
  000b:075c  IMUL CX
  000b:075e  MOV SI,AX
  000b:0760  LES BX,[BP + -0xc]
  000b:0763  LEA AX,[BX + SI + 0x1]
  000b:0766  PUSH ES
  000b:0767  PUSH AX
  000b:0768  CALLF 0x01f3:00ea
  000b:076d  MOV word ptr [BP + -0x14],AX
  000b:0770  CMP AX,0x2
  000b:0773  JZ 0x000b:077a
  000b:0775  MOV AX,0xfecc
  000b:0778  JMP 0x000b:078e
  000b:077a  ADD word ptr [BP + -0x12],-0x1
  000b:077e  JMP 0x000b:06b8
  000b:0781  LES BX,[BP + 0x8]
  000b:0784  PUSH ES
  000b:0785  PUSH BX
  000b:0786  CALLF 0x000b:060e
  000b:078b  MOV word ptr [BP + -0x14],AX
  000b:078e  MOV SP,BP
  000b:0790  POP BP
  000b:0791  POP DS
  000b:0792  RETF 0x4

DEBLKU_16_FEB_83_0795:
  000b:0795  PUSH DS
  000b:0796  MOV DS,word ptr CS:[0x0]
  000b:079b  PUSH BP
  000b:079c  MOV BP,SP
  000b:079e  SUB SP,0x48
  000b:07a1  LES BX,[BP + 0x8]
  000b:07a4  LEA AX,[BX + 0x9c]
  000b:07a8  MOV word ptr [BP + -0x4],AX
  000b:07ab  MOV word ptr [BP + -0x2],ES
  000b:07ae  LES BX,[BP + 0x8]
  000b:07b1  LES AX,ES:[BX + 0x9c]
  000b:07b6  MOV word ptr [BP + -0x8],AX
  000b:07b9  MOV word ptr [BP + -0x6],ES
  000b:07bc  LES BX,[BP + -0x4]
  000b:07bf  CMP word ptr ES:[BX + 0x8],0x0
  000b:07c4  JZ 0x000b:0836
  000b:07c6  MOV byte ptr [BP + -0x47],0x0
  000b:07ca  LES BX,[BP + -0x4]
  000b:07cd  MOV AX,word ptr ES:[BX + 0x8]
  000b:07d1  DEC AX
  000b:07d2  MOV CL,byte ptr [BP + -0x47]
  000b:07d5  MOV CH,0x0
  000b:07d7  CMP AX,CX
  000b:07d9  JNC 0x000b:07de
  000b:07db  JMP 0x000b:0941
  000b:07de  MOV AX,CX
  000b:07e0  MOV CL,0x10
  000b:07e2  MUL CL
  000b:07e4  LES BX,[BP + -0x8]
  000b:07e7  MOV SI,AX
  000b:07e9  LES CX,ES:[BX + SI]
  000b:07ec  MOV word ptr [BP + -0xc],CX
  000b:07ef  MOV word ptr [BP + -0xa],ES
  000b:07f2  LES BX,[BP + -0x8]
  000b:07f5  LES AX,ES:[BX + SI + 0x8]
  000b:07f9  MOV word ptr [BP + -0x10],AX
  000b:07fc  MOV word ptr [BP + -0xe],ES
  000b:07ff  MOV DI,ES
  000b:0801  OR DI,AX
  000b:0803  JNZ 0x000b:0855
  000b:0805  LES AX,[BP + -0xc]
  000b:0808  MOV DI,ES
  000b:080a  OR DI,AX
  000b:080c  JZ 0x000b:0855
  000b:080e  MOV BX,AX
  000b:0810  CMP byte ptr ES:[BX + 0x5],0x1
  000b:0815  JNZ 0x000b:0855
  000b:0817  PUSH ES
  000b:0818  PUSH AX
  000b:0819  MOV AX,0x0
  000b:081c  MOV DX,AX
  000b:081e  PUSH DX
  000b:081f  PUSH AX
  000b:0820  MOV AL,0x3
  000b:0822  PUSH AX
  000b:0823  MOV AL,0xff
  000b:0825  PUSH AX
  000b:0826  CALLF 0x0130:0002
  000b:082b  MOV word ptr [BP + -0x18],BX
  000b:082e  MOV word ptr [BP + -0x16],ES
  000b:0831  CMP byte ptr ES:[BX + 0x4],0x1
  000b:0836  JNZ 0x000b:083b
  000b:0838  JMP 0x000b:0941
  000b:083b  LES BX,[BP + 0x8]
  000b:083e  PUSH ES
  000b:083f  PUSH BX
  000b:0840  LES BX,[BP + -0x18]
  000b:0843  PUSH ES
  000b:0844  PUSH BX
  000b:0845  CALLF 0x000b:0323
  000b:084a  MOV word ptr [BP + -0x1e],AX
  000b:084d  CMP AX,0x2
  000b:0850  JZ 0x000b:0855
  000b:0852  JMP 0x000b:0944
  000b:0855  MOV AX,word ptr [BP + -0xe]
  000b:0858  OR AX,word ptr [BP + -0x10]
  000b:085b  JZ 0x000b:0864
  000b:085d  LES AX,[BP + -0xc]
  000b:0860  MOV DI,ES
  000b:0862  OR DI,AX
  000b:0864  JNZ 0x000b:0869
  000b:0866  JMP 0x000b:0939
  000b:0869  MOV BX,AX
  000b:086b  CMP byte ptr ES:[BX + 0x5],0x1
  000b:0870  JZ 0x000b:0875
  000b:0872  JMP 0x000b:0939
  000b:0875  PUSH ES
  000b:0876  PUSH AX
  000b:0877  MOV AX,0x0
  000b:087a  MOV DX,AX
  000b:087c  PUSH DX
  000b:087d  PUSH AX
  000b:087e  MOV AL,0x3
  000b:0880  PUSH AX
  000b:0881  MOV AL,0xff
  000b:0883  PUSH AX
  000b:0884  CALLF 0x0130:0002
  000b:0889  MOV word ptr [BP + -0x18],BX
  000b:088c  MOV word ptr [BP + -0x16],ES
  000b:088f  MOV word ptr [BP + -0x12],0x14
  000b:0894  PUSH ES
  000b:0895  PUSH BX
  000b:0896  LEA AX,[BP + -0x32]
  000b:0899  PUSH SS
  000b:089a  PUSH AX
  000b:089b  LEA AX,[BP + -0x12]
  000b:089e  PUSH SS
  000b:089f  PUSH AX
  000b:08a0  CALLF 0x011a:0002
  000b:08a5  LES BX,[BP + -0x10]
  000b:08a8  PUSH ES
  000b:08a9  PUSH BX
  000b:08aa  MOV AX,0x0
  000b:08ad  MOV DX,AX
  000b:08af  PUSH DX
  000b:08b0  PUSH AX
  000b:08b1  MOV AL,0x3
  000b:08b3  PUSH AX
  000b:08b4  MOV AL,0xff
  000b:08b6  PUSH AX
  000b:08b7  CALLF 0x0130:0002
  000b:08bc  MOV word ptr [BP + -0x1c],BX
  000b:08bf  MOV word ptr [BP + -0x1a],ES
  000b:08c2  MOV word ptr [BP + -0x14],0x14
  000b:08c7  PUSH ES
  000b:08c8  PUSH BX
  000b:08c9  LEA AX,[BP + -0x46]
  000b:08cc  PUSH SS
  000b:08cd  PUSH AX
  000b:08ce  LEA AX,[BP + -0x14]
  000b:08d1  PUSH SS
  000b:08d2  PUSH AX
  000b:08d3  CALLF 0x011a:0002
  000b:08d8  MOV AX,word ptr [BP + -0x14]
  000b:08db  CMP word ptr [BP + -0x12],AX
  000b:08de  JNZ 0x000b:08ff
  000b:08e0  MOV CX,AX
  000b:08e2  LEA SI,[BP + -0x46]
  000b:08e5  LEA DI,[BP + -0x32]
  000b:08e8  PUSH SS
  000b:08e9  POP ES
  000b:08ea  PUSH DS
  000b:08eb  PUSH SS
  000b:08ec  POP DS
  000b:08ed  CLD
  000b:08ee  MOV DX,CX
  000b:08f0  JCXZ 0x000b:08f8
  000b:08f2  CMPSB.REPE ES:DI,SI
  000b:08f4  JZ 0x000b:08ee
  000b:08f6  SUB DX,CX
  000b:08f8  DEC DX
  000b:08f9  POP DS
  000b:08fa  CMP DX,-0x1
  000b:08fd  JZ 0x000b:0939
  000b:08ff  LES BX,[BP + -0x18]
  000b:0902  CMP byte ptr ES:[BX + 0x4],0x1
  000b:0907  JNZ 0x000b:091a
  000b:0909  LES BX,[BP + 0x8]
  000b:090c  PUSH ES
  000b:090d  PUSH BX
  000b:090e  LES BX,[BP + -0x10]
  000b:0911  PUSH ES
  000b:0912  PUSH BX
  000b:0913  CALLF 0x000b:0551
  000b:0918  JMP 0x000b:092e
  000b:091a  LES BX,[BP + 0x8]
  000b:091d  PUSH ES
  000b:091e  PUSH BX
  000b:091f  LES BX,[BP + -0x1c]
  000b:0922  PUSH ES
  000b:0923  PUSH BX
  000b:0924  LES BX,[BP + -0x18]
  000b:0927  PUSH ES
  000b:0928  PUSH BX
  000b:0929  CALLF 0x000b:03d5
  000b:092e  MOV word ptr [BP + -0x1e],AX
  000b:0931  MOV AX,word ptr [BP + -0x1e]
  000b:0934  CMP AX,0x2
  000b:0937  JNZ 0x000b:0944
  000b:0939  INC byte ptr [BP + -0x47]
  000b:093c  JZ 0x000b:0941
  000b:093e  JMP 0x000b:07ca
  000b:0941  MOV AX,0x2
  000b:0944  MOV SP,BP
  000b:0946  POP BP
  000b:0947  POP DS
  000b:0948  RETF 0x4
