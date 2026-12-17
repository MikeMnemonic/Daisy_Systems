
DEIDSH_17_JAN_84_0002:
  0045:0002  PUSH DS
  0045:0003  MOV DS,word ptr CS:[0x0]
  0045:0008  PUSH BP
  0045:0009  MOV BP,SP
  0045:000b  SUB SP,0x30
  0045:000e  LES BX,[BP + 0x8]
  0045:0011  CMP byte ptr ES:[BX + 0x118],0xff
  0045:0017  JNZ 0x0045:001c
  0045:0019  JMP 0x0045:00a2
  0045:001c  LES BX,[BP + 0x8]
  0045:001f  LES BX,ES:[BX + 0x2]
  0045:0023  MOV word ptr [BP + -0x2e],BX
  0045:0026  MOV word ptr [BP + -0x2c],ES
  0045:0029  LEA AX,[BP + -0x2a]
  0045:002c  MOV word ptr [BP + -0x4],AX
  0045:002f  MOV word ptr [BP + -0x2],SS
  0045:0032  LEA AX,[BP + -0x4]
  0045:0035  PUSH SS
  0045:0036  PUSH AX
  0045:0037  MOV AX,0x0
  0045:003a  PUSH AX
  0045:003b  MOV AX,0x1f
  0045:003e  PUSH AX
  0045:003f  MOV AX,0x1
  0045:0042  PUSH AX
  0045:0043  PUSH word ptr ES:[BX + 0x4a]
  0045:0047  CALLF 0x01fa:0009
  0045:004c  MOV word ptr [BP + -0x30],AX
  0045:004f  CMP AX,-0x1
  0045:0052  JG 0x0045:0059
  0045:0054  MOV AX,0xfe73
  0045:0057  JMP 0x0045:00a5
  0045:0059  LES BX,[BP + -0x2e]
  0045:005c  MOV AL,byte ptr ES:[BX + 0x58]
  0045:0060  MOV byte ptr [BP + -0x10],AL
  0045:0063  MOV AL,byte ptr ES:[BX + 0x59]
  0045:0067  MOV byte ptr [BP + -0xf],AL
  0045:006a  MOV word ptr [BP + -0xe],0xd
  0045:006f  MOV AX,0x0
  0045:0072  MOV word ptr [BP + -0xc],AX
  0045:0075  MOV word ptr [BP + -0xa],DS
  0045:0078  MOV AX,0x1a
  0045:007b  MOV word ptr [BP + -0x8],AX
  0045:007e  MOV word ptr [BP + -0x6],DS
  0045:0081  PUSH word ptr ES:[BX + 0x52]
  0045:0085  LEA AX,[BP + -0x2a]
  0045:0088  PUSH SS
  0045:0089  PUSH AX
  0045:008a  CALLF 0x01fa:0012
  0045:008f  MOV word ptr [BP + -0x30],AX
  0045:0092  CMP AX,-0x1
  0045:0095  JLE 0x0045:009d
  0045:0097  CMP word ptr [BP + -0x12],-0x1
  0045:009b  JG 0x0045:00a2
  0045:009d  MOV AX,0xfe69
  0045:00a0  JMP 0x0045:00a5
  0045:00a2  MOV AX,0x2
  0045:00a5  MOV SP,BP
  0045:00a7  POP BP
  0045:00a8  POP DS
  0045:00a9  RETF 0x4

FUN_0045_00ac:
  0045:00ac  PUSH BP
  0045:00ad  MOV BP,SP
  0045:00af  PUSH CX
  0045:00b0  PUSH CX
  0045:00b1  LES BX,[BP + 0xc]
  0045:00b4  LES AX,ES:[BX]
  0045:00b7  MOV word ptr [BP + -0x4],AX
  0045:00ba  MOV word ptr [BP + -0x2],ES
  0045:00bd  MOV DI,AX
  0045:00bf  MOV AL,0x0
  0045:00c1  MOV CX,word ptr [BP + 0xa]
  0045:00c4  CLD
  0045:00c5  STOSB.REP ES:DI
  0045:00c7  LES BX,[BP + 0xc]
  0045:00ca  PUSH ES
  0045:00cb  PUSH BX
  0045:00cc  MOV AX,0x0
  0045:00cf  PUSH AX
  0045:00d0  MOV AL,byte ptr [BP + 0x8]
  0045:00d3  MOV AH,0x0
  0045:00d5  PUSH AX
  0045:00d6  MOV AX,0x1
  0045:00d9  PUSH AX
  0045:00da  LES BX,[BP + 0x4]
  0045:00dd  PUSH word ptr ES:[BX + 0x4a]
  0045:00e1  CALLF 0x01fa:0009
  0045:00e6  CMP AX,-0x1
  0045:00e9  JG 0x0045:00f0
  0045:00eb  MOV AX,0xfe73
  0045:00ee  JMP 0x0045:010e
  0045:00f0  LES BX,[BP + 0x4]
  0045:00f3  MOV AL,byte ptr ES:[BX + 0x58]
  0045:00f7  LES SI,[BP + -0x4]
  0045:00fa  MOV byte ptr ES:[SI + 0x1a],AL
  0045:00fe  PUSH ES
  0045:00ff  LES BX,[BP + 0x4]
  0045:0102  MOV AL,byte ptr ES:[BX + 0x59]
  0045:0106  POP ES
  0045:0107  MOV byte ptr ES:[SI + 0x1b],AL
  0045:010b  MOV AX,0x2
  0045:010e  MOV SP,BP
  0045:0110  POP BP
  0045:0111  RET 0xc

DEIDSH_17_JAN_84_0114:
  0045:0114  PUSH DS
  0045:0115  MOV DS,word ptr CS:[0x0]
  0045:011a  PUSH BP
  0045:011b  MOV BP,SP
  0045:011d  SUB SP,0x4a
  0045:0120  LES BX,[BP + 0xc]
  0045:0123  CMP byte ptr ES:[BX + 0x118],0xff
  0045:0129  JNZ 0x0045:012e
  0045:012b  JMP 0x0045:0214
  0045:012e  LES BX,[BP + 0xc]
  0045:0131  LES AX,ES:[BX + 0x2]
  0045:0135  MOV word ptr [BP + -0x4],AX
  0045:0138  MOV word ptr [BP + -0x2],ES
  0045:013b  LEA CX,[BP + -0x49]
  0045:013e  MOV word ptr [BP + -0x8],CX
  0045:0141  MOV word ptr [BP + -0x6],SS
  0045:0144  LEA CX,[BP + -0x8]
  0045:0147  PUSH SS
  0045:0148  PUSH CX
  0045:0149  MOV DI,0x3f
  0045:014c  PUSH DI
  0045:014d  MOV BL,0x26
  0045:014f  PUSH BX
  0045:0150  PUSH ES
  0045:0151  PUSH AX
  0045:0152  CALL 0x0045:00ac
  0045:0155  MOV word ptr [BP + -0xa],AX
  0045:0158  CMP AX,-0x1
  0045:015b  JG 0x0045:0160
  0045:015d  JMP 0x0045:0217
  0045:0160  LEA DI,[BP + -0x2d]
  0045:0163  LES SI,[BP + 0x8]
  0045:0166  MOV CX,0x23
  0045:0169  PUSH DS
  0045:016a  PUSH ES
  0045:016b  PUSH SS
  0045:016c  POP ES
  0045:016d  POP DS
  0045:016e  CLD
  0045:016f  MOVSB.REP ES:DI,SI
  0045:0171  POP DS
  0045:0172  LES BX,[BP + -0x4]
  0045:0175  LES AX,ES:[BX + 0x82]
  0045:017a  MOV word ptr [BP + -0x1d],AX
  0045:017d  MOV word ptr [BP + -0x1b],ES
  0045:0180  LES BX,[BP + 0xc]
  0045:0183  MOV AL,byte ptr ES:[BX + 0xe8]
  0045:0188  MOV byte ptr [BP + -0x19],AL
  0045:018b  LES BX,[BP + -0x4]
  0045:018e  MOV AL,byte ptr ES:[BX]
  0045:0191  RCR AL,0x1
  0045:0193  JNC 0x0045:01c6
  0045:0195  MOV word ptr [BP + -0x18],0xffff
  0045:019a  MOV AL,0x1
  0045:019c  MOV CL,0x4
  0045:019e  SHL AL,CL
  0045:01a0  MOV AH,0x0
  0045:01a2  MOV word ptr [BP + -0x16],AX
  0045:01a5  MOV AL,0x1
  0045:01a7  MOV CL,0x3
  0045:01a9  SHL AL,CL
  0045:01ab  MOV AH,0x0
  0045:01ad  MOV word ptr [BP + -0x14],AX
  0045:01b0  MOV word ptr [BP + -0x12],0x0
  0045:01b5  MOV word ptr [BP + -0x10],0x7fe6
  0045:01ba  MOV word ptr [BP + -0xe],0x10
  0045:01bf  MOV word ptr [BP + -0xc],0x8
  0045:01c4  JMP 0x0045:01ee
  0045:01c6  MOV AX,0xffff
  0045:01c9  MOV word ptr [BP + -0x18],AX
  0045:01cc  MOV DL,0x1
  0045:01ce  MOV CL,0x3
  0045:01d0  SHL DL,CL
  0045:01d2  MOV DH,0x0
  0045:01d4  MOV word ptr [BP + -0x16],DX
  0045:01d7  MOV word ptr [BP + -0x14],AX
  0045:01da  MOV word ptr [BP + -0x12],0x0
  0045:01df  MOV word ptr [BP + -0x10],0x7f86
  0045:01e4  MOV word ptr [BP + -0xe],0x8
  0045:01e9  MOV word ptr [BP + -0xc],0x60
  0045:01ee  LES BX,[BP + -0x4]
  0045:01f1  PUSH word ptr ES:[BX + 0x52]
  0045:01f5  LES BX,[BP + -0x8]
  0045:01f8  PUSH ES
  0045:01f9  PUSH BX
  0045:01fa  CALLF 0x01fa:0012
  0045:01ff  CMP AX,-0x1
  0045:0202  JG 0x0045:0209
  0045:0204  MOV AX,0xfe69
  0045:0207  JMP 0x0045:0217
  0045:0209  CMP word ptr [BP + -0x31],-0x1
  0045:020d  JG 0x0045:0214
  0045:020f  MOV AX,0xfe68
  0045:0212  JMP 0x0045:0217
  0045:0214  MOV AX,0x2
  0045:0217  MOV SP,BP
  0045:0219  POP BP
  0045:021a  POP DS
  0045:021b  RETF 0x8

DEIDSH_17_JAN_84_021e:
  0045:021e  PUSH DS
  0045:021f  MOV DS,word ptr CS:[0x0]
  0045:0224  PUSH BP
  0045:0225  MOV BP,SP
  0045:0227  SUB SP,0x34
  0045:022a  LES BX,[BP + 0xa]
  0045:022d  CMP byte ptr ES:[BX + 0x118],0xff
  0045:0233  JNZ 0x0045:0238
  0045:0235  JMP 0x0045:02dd
  0045:0238  LES BX,[BP + 0xa]
  0045:023b  LES AX,ES:[BX + 0x2]
  0045:023f  MOV word ptr [BP + -0x2e],AX
  0045:0242  MOV word ptr [BP + -0x2c],ES
  0045:0245  LEA CX,[BP + -0x2a]
  0045:0248  MOV word ptr [BP + -0x32],CX
  0045:024b  MOV word ptr [BP + -0x30],SS
  0045:024e  LEA CX,[BP + -0x32]
  0045:0251  PUSH SS
  0045:0252  PUSH CX
  0045:0253  MOV DI,0x2a
  0045:0256  PUSH DI
  0045:0257  MOV BL,0x27
  0045:0259  PUSH BX
  0045:025a  PUSH ES
  0045:025b  PUSH AX
  0045:025c  CALL 0x0045:00ac
  0045:025f  MOV word ptr [BP + -0x34],AX
  0045:0262  CMP AX,-0x1
  0045:0265  JLE 0x0045:02e0
  0045:0267  LES BX,[BP + 0xa]
  0045:026a  LES AX,ES:[BX + 0x74]
  0045:026e  MOV word ptr [BP + -0x8],AX
  0045:0271  MOV word ptr [BP + -0x6],ES
  0045:0274  LES BX,[BP + 0xa]
  0045:0277  LES AX,ES:[BX + 0x88]
  0045:027c  MOV word ptr [BP + -0x4],AX
  0045:027f  MOV word ptr [BP + -0x2],ES
  0045:0282  CMP byte ptr [BP + 0x8],0xff
  0045:0286  JNZ 0x0045:029a
  0045:0288  MOV word ptr [BP + -0xe],0x0
  0045:028d  MOV AX,0x0
  0045:0290  MOV DX,AX
  0045:0292  MOV word ptr [BP + -0xc],AX
  0045:0295  MOV word ptr [BP + -0xa],DX
  0045:0298  JMP 0x0045:02b7
  0045:029a  LES BX,[BP + 0xa]
  0045:029d  PUSH ES
  0045:029e  PUSH BX
  0045:029f  CALLF 0x0031:035e
  0045:02a4  MOV word ptr [BP + -0xe],AX
  0045:02a7  LES BX,[BP + 0xa]
  0045:02aa  PUSH ES
  0045:02ab  PUSH BX
  0045:02ac  CALLF 0x0031:0381
  0045:02b1  MOV word ptr [BP + -0xc],BX
  0045:02b4  MOV word ptr [BP + -0xa],ES
  0045:02b7  LES BX,[BP + -0x2e]
  0045:02ba  PUSH word ptr ES:[BX + 0x52]
  0045:02be  LES BX,[BP + -0x32]
  0045:02c1  PUSH ES
  0045:02c2  PUSH BX
  0045:02c3  CALLF 0x01fa:0012
  0045:02c8  CMP AX,-0x1
  0045:02cb  JG 0x0045:02d2
  0045:02cd  MOV AX,0xfe69
  0045:02d0  JMP 0x0045:02e0
  0045:02d2  CMP word ptr [BP + -0x12],-0x1
  0045:02d6  JG 0x0045:02dd
  0045:02d8  MOV AX,0xfe68
  0045:02db  JMP 0x0045:02e0
  0045:02dd  MOV AX,0x2
  0045:02e0  MOV SP,BP
  0045:02e2  POP BP
  0045:02e3  POP DS
  0045:02e4  RETF 0x6

DEIDSH_17_JAN_84_02e7:
  0045:02e7  PUSH DS
  0045:02e8  MOV DS,word ptr CS:[0x0]
  0045:02ed  PUSH BP
  0045:02ee  MOV BP,SP
  0045:02f0  SUB SP,0x26
  0045:02f3  LES BX,[BP + 0x8]
  0045:02f6  CMP byte ptr ES:[BX + 0x118],0xff
  0045:02fc  JZ 0x0045:0375
  0045:02fe  LES BX,[BP + 0x8]
  0045:0301  MOV AX,word ptr ES:[BX + 0x11a]
  0045:0306  MOV word ptr [BP + -0x25],AX
  0045:0309  MOV AX,word ptr ES:[BX + 0x11c]
  0045:030e  MOV word ptr [BP + -0x23],AX
  0045:0311  MOV AX,word ptr ES:[BX + 0x11e]
  0045:0316  MOV word ptr [BP + -0x21],AX
  0045:0319  MOV AX,word ptr ES:[BX + 0x120]
  0045:031e  MOV word ptr [BP + -0x1f],AX
  0045:0321  MOV AX,0x0
  0045:0324  MOV word ptr [BP + -0x1d],AX
  0045:0327  MOV word ptr [BP + -0x1b],AX
  0045:032a  MOV AX,word ptr ES:[BX + 0x122]
  0045:032f  MOV word ptr [BP + -0x19],AX
  0045:0332  MOV AX,word ptr ES:[BX + 0x124]
  0045:0337  MOV word ptr [BP + -0x17],AX
  0045:033a  PUSH ES
  0045:033b  PUSH BX
  0045:033c  CALLF 0x0045:0002
  0045:0341  MOV word ptr [BP + -0x2],AX
  0045:0344  CMP AX,-0x1
  0045:0347  JLE 0x0045:0378
  0045:0349  LES BX,[BP + 0x8]
  0045:034c  PUSH ES
  0045:034d  PUSH BX
  0045:034e  LEA AX,[BP + -0x25]
  0045:0351  PUSH SS
  0045:0352  PUSH AX
  0045:0353  CALLF 0x0045:0114
  0045:0358  MOV word ptr [BP + -0x2],AX
  0045:035b  CMP AX,-0x1
  0045:035e  JLE 0x0045:0378
  0045:0360  LES BX,[BP + 0x8]
  0045:0363  PUSH ES
  0045:0364  PUSH BX
  0045:0365  MOV AL,0xff
  0045:0367  PUSH AX
  0045:0368  CALLF 0x0045:021e
  0045:036d  MOV word ptr [BP + -0x2],AX
  0045:0370  CMP AX,-0x1
  0045:0373  JLE 0x0045:0378
  0045:0375  MOV AX,0x2
  0045:0378  MOV SP,BP
  0045:037a  POP BP
  0045:037b  POP DS
  0045:037c  RETF 0x4

DEIDSH_17_JAN_84_037f:
  0045:037f  PUSH DS
  0045:0380  MOV DS,word ptr CS:[0x0]
  0045:0385  PUSH BP
  0045:0386  MOV BP,SP
  0045:0388  SUB SP,0x34
  0045:038b  LES BX,[BP + 0x8]
  0045:038e  CMP byte ptr ES:[BX + 0x118],0xff
  0045:0394  JNZ 0x0045:0399
  0045:0396  JMP 0x0045:0426
  0045:0399  LES BX,[BP + 0x8]
  0045:039c  LES AX,ES:[BX + 0x2]
  0045:03a0  MOV word ptr [BP + -0x4],AX
  0045:03a3  MOV word ptr [BP + -0x2],ES
  0045:03a6  LEA CX,[BP + -0x2e]
  0045:03a9  MOV word ptr [BP + -0x32],CX
  0045:03ac  MOV word ptr [BP + -0x30],SS
  0045:03af  LEA CX,[BP + -0x32]
  0045:03b2  PUSH SS
  0045:03b3  PUSH CX
  0045:03b4  MOV DI,0x2a
  0045:03b7  PUSH DI
  0045:03b8  MOV BL,0x28
  0045:03ba  PUSH BX
  0045:03bb  PUSH ES
  0045:03bc  PUSH AX
  0045:03bd  CALL 0x0045:00ac
  0045:03c0  MOV word ptr [BP + -0x34],AX
  0045:03c3  CMP AX,-0x1
  0045:03c6  JLE 0x0045:0429
  0045:03c8  LES BX,[BP + 0x8]
  0045:03cb  PUSH ES
  0045:03cc  PUSH BX
  0045:03cd  CALLF 0x0031:035e
  0045:03d2  MOV word ptr [BP + -0x12],AX
  0045:03d5  LES BX,[BP + 0x8]
  0045:03d8  PUSH ES
  0045:03d9  PUSH BX
  0045:03da  CALLF 0x0031:0381
  0045:03df  MOV word ptr [BP + -0x10],BX
  0045:03e2  MOV word ptr [BP + -0xe],ES
  0045:03e5  LES BX,[BP + 0x8]
  0045:03e8  LES AX,ES:[BX + 0x74]
  0045:03ec  MOV word ptr [BP + -0xc],AX
  0045:03ef  MOV word ptr [BP + -0xa],ES
  0045:03f2  LES BX,[BP + 0x8]
  0045:03f5  LES AX,ES:[BX + 0x88]
  0045:03fa  MOV word ptr [BP + -0x8],AX
  0045:03fd  MOV word ptr [BP + -0x6],ES
  0045:0400  LES BX,[BP + -0x4]
  0045:0403  PUSH word ptr ES:[BX + 0x52]
  0045:0407  LES BX,[BP + -0x32]
  0045:040a  PUSH ES
  0045:040b  PUSH BX
  0045:040c  CALLF 0x01fa:0012
  0045:0411  CMP AX,-0x1
  0045:0414  JG 0x0045:041b
  0045:0416  MOV AX,0xfe69
  0045:0419  JMP 0x0045:0429
  0045:041b  CMP word ptr [BP + -0x16],-0x1
  0045:041f  JG 0x0045:0426
  0045:0421  MOV AX,0xfe68
  0045:0424  JMP 0x0045:0429
  0045:0426  MOV AX,0x2
  0045:0429  MOV SP,BP
  0045:042b  POP BP
  0045:042c  POP DS
  0045:042d  RETF 0x4

DEIDSH_17_JAN_84_0430:
  0045:0430  PUSH DS
  0045:0431  MOV DS,word ptr CS:[0x0]
  0045:0436  PUSH BP
  0045:0437  MOV BP,SP
  0045:0439  SUB SP,0x2a
  0045:043c  LES BX,[BP + 0xc]
  0045:043f  CMP byte ptr ES:[BX + 0x118],0xff
  0045:0445  JZ 0x0045:04a5
  0045:0447  LES BX,[BP + 0xc]
  0045:044a  LES AX,ES:[BX + 0x2]
  0045:044e  MOV word ptr [BP + -0x4],AX
  0045:0451  MOV word ptr [BP + -0x2],ES
  0045:0454  LEA CX,[BP + -0x24]
  0045:0457  MOV word ptr [BP + -0x28],CX
  0045:045a  MOV word ptr [BP + -0x26],SS
  0045:045d  LEA CX,[BP + -0x28]
  0045:0460  PUSH SS
  0045:0461  PUSH CX
  0045:0462  MOV DI,0x20
  0045:0465  PUSH DI
  0045:0466  MOV BL,0x2b
  0045:0468  PUSH BX
  0045:0469  PUSH ES
  0045:046a  PUSH AX
  0045:046b  CALL 0x0045:00ac
  0045:046e  MOV word ptr [BP + -0x2a],AX
  0045:0471  CMP AX,-0x1
  0045:0474  JLE 0x0045:04a8
  0045:0476  LES AX,[BP + 0x8]
  0045:0479  MOV word ptr [BP + -0x8],AX
  0045:047c  MOV word ptr [BP + -0x6],ES
  0045:047f  LES BX,[BP + -0x4]
  0045:0482  PUSH word ptr ES:[BX + 0x52]
  0045:0486  LES BX,[BP + -0x28]
  0045:0489  PUSH ES
  0045:048a  PUSH BX
  0045:048b  CALLF 0x01fa:0012
  0045:0490  CMP AX,-0x1
  0045:0493  JG 0x0045:049a
  0045:0495  MOV AX,0xfe69
  0045:0498  JMP 0x0045:04a8
  0045:049a  CMP word ptr [BP + -0xc],-0x1
  0045:049e  JG 0x0045:04a5
  0045:04a0  MOV AX,0xfe68
  0045:04a3  JMP 0x0045:04a8
  0045:04a5  MOV AX,0x2
  0045:04a8  MOV SP,BP
  0045:04aa  POP BP
  0045:04ab  POP DS
  0045:04ac  RETF 0x8

DEIDSH_17_JAN_84_04af:
  0045:04af  PUSH DS
  0045:04b0  MOV DS,word ptr CS:[0x0]
  0045:04b5  PUSH BP
  0045:04b6  MOV BP,SP
  0045:04b8  SUB SP,0x36
  0045:04bb  LES BX,[BP + 0x12]
  0045:04be  CMP byte ptr ES:[BX + 0x118],0xff
  0045:04c4  JZ 0x0045:04cc
  0045:04c6  CMP word ptr [BP + 0xc],0x0
  0045:04ca  JNZ 0x0045:04d1
  0045:04cc  MOV AX,0x2
  0045:04cf  JMP 0x0045:0526
  0045:04d1  LES BX,[BP + 0x12]
  0045:04d4  LES AX,ES:[BX + 0x2]
  0045:04d8  MOV word ptr [BP + -0x4],AX
  0045:04db  MOV word ptr [BP + -0x2],ES
  0045:04de  LEA CX,[BP + -0x35]
  0045:04e1  MOV word ptr [BP + -0x8],CX
  0045:04e4  MOV word ptr [BP + -0x6],SS
  0045:04e7  LEA CX,[BP + -0x8]
  0045:04ea  PUSH SS
  0045:04eb  PUSH CX
  0045:04ec  MOV DI,0x25
  0045:04ef  PUSH DI
  0045:04f0  MOV BL,0x29
  0045:04f2  PUSH BX
  0045:04f3  PUSH ES
  0045:04f4  PUSH AX
  0045:04f5  CALL 0x0045:00ac
  0045:04f8  MOV word ptr [BP + -0x10],AX
  0045:04fb  CMP AX,-0x1
  0045:04fe  JLE 0x0045:0526
  0045:0500  CMP byte ptr [BP + 0x10],0x0
  0045:0504  JNZ 0x0045:0546
  0045:0506  LEA AX,[BP + -0xc]
  0045:0509  PUSH SS
  0045:050a  PUSH AX
  0045:050b  MOV AX,word ptr [BP + 0xc]
  0045:050e  SHL AX,0x1
  0045:0510  MOV DX,0x0
  0045:0513  PUSH DX
  0045:0514  PUSH AX
  0045:0515  MOV AX,0x0
  0045:0518  PUSH AX
  0045:0519  CALLF 0x01fa:0087
  0045:051e  CMP AX,-0x1
  0045:0521  JG 0x0045:0529
  0045:0523  MOV AX,0xfe87
  0045:0526  JMP 0x0045:05bc
  0045:0529  LES BX,[BP + 0x12]
  0045:052c  PUSH ES
  0045:052d  PUSH BX
  0045:052e  LES BX,[BP + 0x8]
  0045:0531  PUSH ES
  0045:0532  PUSH BX
  0045:0533  PUSH word ptr [BP + 0xc]
  0045:0536  LES BX,[BP + -0xc]
  0045:0539  PUSH ES
  0045:053a  PUSH BX
  0045:053b  CALLF 0x0031:058f
  0045:0540  MOV byte ptr [BP + -0x19],0x0
  0045:0544  JMP 0x0045:0553
  0045:0546  LES AX,[BP + 0x8]
  0045:0549  MOV word ptr [BP + -0xc],AX
  0045:054c  MOV word ptr [BP + -0xa],ES
  0045:054f  MOV byte ptr [BP + -0x19],0x80
  0045:0553  MOV AX,word ptr [BP + 0xe]
  0045:0556  MOV word ptr [BP + -0x18],AX
  0045:0559  MOV AX,word ptr [BP + 0xc]
  0045:055c  MOV word ptr [BP + -0x16],AX
  0045:055f  LES AX,[BP + -0xc]
  0045:0562  MOV word ptr [BP + -0x14],AX
  0045:0565  MOV word ptr [BP + -0x12],ES
  0045:0568  MOV word ptr [BP + -0x10],0x2
  0045:056d  LES BX,[BP + -0x4]
  0045:0570  PUSH word ptr ES:[BX + 0x52]
  0045:0574  LES BX,[BP + -0x8]
  0045:0577  PUSH ES
  0045:0578  PUSH BX
  0045:0579  CALLF 0x01fa:0012
  0045:057e  CMP AX,-0x1
  0045:0581  JG 0x0045:0588
  0045:0583  MOV word ptr [BP + -0x10],0xfe69
  0045:0588  CMP word ptr [BP + -0x1d],-0x1
  0045:058c  JG 0x0045:0599
  0045:058e  CMP word ptr [BP + -0x10],0x2
  0045:0592  JL 0x0045:0599
  0045:0594  MOV word ptr [BP + -0x10],0xfe68
  0045:0599  CMP byte ptr [BP + 0x10],0x0
  0045:059d  JNZ 0x0045:05b9
  0045:059f  LES BX,[BP + -0xc]
  0045:05a2  PUSH ES
  0045:05a3  PUSH BX
  0045:05a4  CALLF 0x01fa:0090
  0045:05a9  CMP AX,-0x1
  0045:05ac  JG 0x0045:05b9
  0045:05ae  CMP word ptr [BP + -0x10],0x2
  0045:05b2  JL 0x0045:05b9
  0045:05b4  MOV word ptr [BP + -0x10],0xfeca
  0045:05b9  MOV AX,word ptr [BP + -0x10]
  0045:05bc  MOV SP,BP
  0045:05be  POP BP
  0045:05bf  POP DS
  0045:05c0  RETF 0xe

DEIDSH_17_JAN_84_05c3:
  0045:05c3  PUSH DS
  0045:05c4  MOV DS,word ptr CS:[0x0]
  0045:05c9  PUSH BP
  0045:05ca  MOV BP,SP
  0045:05cc  SUB SP,0x36
  0045:05cf  LES BX,[BP + 0x12]
  0045:05d2  CMP byte ptr ES:[BX + 0x118],0xff
  0045:05d8  JZ 0x0045:05e0
  0045:05da  CMP word ptr [BP + 0xc],0x0
  0045:05de  JNZ 0x0045:05e5
  0045:05e0  MOV AX,0x2
  0045:05e3  JMP 0x0045:063a
  0045:05e5  LES BX,[BP + 0x12]
  0045:05e8  LES AX,ES:[BX + 0x2]
  0045:05ec  MOV word ptr [BP + -0x4],AX
  0045:05ef  MOV word ptr [BP + -0x2],ES
  0045:05f2  LEA CX,[BP + -0x35]
  0045:05f5  MOV word ptr [BP + -0x8],CX
  0045:05f8  MOV word ptr [BP + -0x6],SS
  0045:05fb  LEA CX,[BP + -0x8]
  0045:05fe  PUSH SS
  0045:05ff  PUSH CX
  0045:0600  MOV DI,0x25
  0045:0603  PUSH DI
  0045:0604  MOV BL,0x2a
  0045:0606  PUSH BX
  0045:0607  PUSH ES
  0045:0608  PUSH AX
  0045:0609  CALL 0x0045:00ac
  0045:060c  MOV word ptr [BP + -0x10],AX
  0045:060f  CMP AX,-0x1
  0045:0612  JLE 0x0045:063a
  0045:0614  CMP byte ptr [BP + 0x10],0x0
  0045:0618  JNZ 0x0045:065a
  0045:061a  LEA AX,[BP + -0xc]
  0045:061d  PUSH SS
  0045:061e  PUSH AX
  0045:061f  MOV AX,word ptr [BP + 0xc]
  0045:0622  SHL AX,0x1
  0045:0624  MOV DX,0x0
  0045:0627  PUSH DX
  0045:0628  PUSH AX
  0045:0629  MOV AX,0x0
  0045:062c  PUSH AX
  0045:062d  CALLF 0x01fa:0087
  0045:0632  CMP AX,-0x1
  0045:0635  JG 0x0045:063d
  0045:0637  MOV AX,0xfe87
  0045:063a  JMP 0x0045:06d0
  0045:063d  LES BX,[BP + 0x12]
  0045:0640  PUSH ES
  0045:0641  PUSH BX
  0045:0642  LES BX,[BP + 0x8]
  0045:0645  PUSH ES
  0045:0646  PUSH BX
  0045:0647  PUSH word ptr [BP + 0xc]
  0045:064a  LES BX,[BP + -0xc]
  0045:064d  PUSH ES
  0045:064e  PUSH BX
  0045:064f  CALLF 0x0031:058f
  0045:0654  MOV byte ptr [BP + -0x19],0x0
  0045:0658  JMP 0x0045:0667
  0045:065a  LES AX,[BP + 0x8]
  0045:065d  MOV word ptr [BP + -0xc],AX
  0045:0660  MOV word ptr [BP + -0xa],ES
  0045:0663  MOV byte ptr [BP + -0x19],0x80
  0045:0667  MOV AX,word ptr [BP + 0xe]
  0045:066a  MOV word ptr [BP + -0x18],AX
  0045:066d  MOV AX,word ptr [BP + 0xc]
  0045:0670  MOV word ptr [BP + -0x16],AX
  0045:0673  LES AX,[BP + -0xc]
  0045:0676  MOV word ptr [BP + -0x14],AX
  0045:0679  MOV word ptr [BP + -0x12],ES
  0045:067c  MOV word ptr [BP + -0x10],0x2
  0045:0681  LES BX,[BP + -0x4]
  0045:0684  PUSH word ptr ES:[BX + 0x52]
  0045:0688  LES BX,[BP + -0x8]
  0045:068b  PUSH ES
  0045:068c  PUSH BX
  0045:068d  CALLF 0x01fa:0012
  0045:0692  CMP AX,-0x1
  0045:0695  JG 0x0045:069c
  0045:0697  MOV word ptr [BP + -0x10],0xfe69
  0045:069c  CMP word ptr [BP + -0x1d],-0x1
  0045:06a0  JG 0x0045:06ad
  0045:06a2  CMP word ptr [BP + -0x10],0x2
  0045:06a6  JL 0x0045:06ad
  0045:06a8  MOV word ptr [BP + -0x10],0xfe68
  0045:06ad  CMP byte ptr [BP + 0x10],0x0
  0045:06b1  JNZ 0x0045:06cd
  0045:06b3  LES BX,[BP + -0xc]
  0045:06b6  PUSH ES
  0045:06b7  PUSH BX
  0045:06b8  CALLF 0x01fa:0090
  0045:06bd  CMP AX,-0x1
  0045:06c0  JG 0x0045:06cd
  0045:06c2  CMP word ptr [BP + -0x10],0x2
  0045:06c6  JL 0x0045:06cd
  0045:06c8  MOV word ptr [BP + -0x10],0xfeca
  0045:06cd  MOV AX,word ptr [BP + -0x10]
  0045:06d0  MOV SP,BP
  0045:06d2  POP BP
  0045:06d3  POP DS
  0045:06d4  RETF 0xe

DEIDSH_17_JAN_84_06d7:
  0045:06d7  PUSH DS
  0045:06d8  MOV DS,word ptr CS:[0x0]
  0045:06dd  PUSH BP
  0045:06de  MOV BP,SP
  0045:06e0  LES BX,[BP + 0x8]
  0045:06e3  CMP byte ptr ES:[BX + 0x118],0xff
  0045:06e9  JNZ 0x0045:06f0
  0045:06eb  MOV AX,0x2
  0045:06ee  JMP 0x0045:070c
  0045:06f0  LES BX,[BP + 0x8]
  0045:06f3  PUSH ES
  0045:06f4  PUSH BX
  0045:06f5  MOV AL,0x1
  0045:06f7  PUSH AX
  0045:06f8  MOV AX,0x7ffe
  0045:06fb  PUSH AX
  0045:06fc  MOV AX,0xffff
  0045:06ff  PUSH AX
  0045:0700  MOV AX,0x0
  0045:0703  MOV DX,AX
  0045:0705  PUSH DX
  0045:0706  PUSH AX
  0045:0707  CALLF 0x0045:05c3
  0045:070c  POP BP
  0045:070d  POP DS
  0045:070e  RETF 0x4

DEIDSH_17_JAN_84_0711:
  0045:0711  PUSH DS
  0045:0712  MOV DS,word ptr CS:[0x0]
  0045:0717  PUSH BP
  0045:0718  MOV BP,SP
  0045:071a  SUB SP,0x2e
  0045:071d  LES BX,[BP + 0x10]
  0045:0720  CMP byte ptr ES:[BX + 0x118],0xff
  0045:0726  JZ 0x0045:0795
  0045:0728  LES BX,[BP + 0x10]
  0045:072b  LES AX,ES:[BX + 0x2]
  0045:072f  MOV word ptr [BP + -0x4],AX
  0045:0732  MOV word ptr [BP + -0x2],ES
  0045:0735  LEA CX,[BP + -0x28]
  0045:0738  MOV word ptr [BP + -0x2c],CX
  0045:073b  MOV word ptr [BP + -0x2a],SS
  0045:073e  LEA CX,[BP + -0x2c]
  0045:0741  PUSH SS
  0045:0742  PUSH CX
  0045:0743  MOV DI,0x24
  0045:0746  PUSH DI
  0045:0747  MOV BL,0x2d
  0045:0749  PUSH BX
  0045:074a  PUSH ES
  0045:074b  PUSH AX
  0045:074c  CALL 0x0045:00ac
  0045:074f  MOV word ptr [BP + -0x2e],AX
  0045:0752  CMP AX,-0x1
  0045:0755  JLE 0x0045:0798
  0045:0757  MOV AX,word ptr [BP + 0xe]
  0045:075a  MOV word ptr [BP + -0xc],AX
  0045:075d  MOV AX,word ptr [BP + 0xc]
  0045:0760  MOV word ptr [BP + -0xa],AX
  0045:0763  MOV AX,word ptr [BP + 0x8]
  0045:0766  MOV word ptr [BP + -0x8],AX
  0045:0769  MOV AX,word ptr [BP + 0xa]
  0045:076c  MOV word ptr [BP + -0x6],AX
  0045:076f  LES BX,[BP + -0x4]
  0045:0772  PUSH word ptr ES:[BX + 0x52]
  0045:0776  LES BX,[BP + -0x2c]
  0045:0779  PUSH ES
  0045:077a  PUSH BX
  0045:077b  CALLF 0x01fa:0012
  0045:0780  CMP AX,-0x1
  0045:0783  JG 0x0045:078a
  0045:0785  MOV AX,0xfe69
  0045:0788  JMP 0x0045:0798
  0045:078a  CMP word ptr [BP + -0x10],-0x1
  0045:078e  JG 0x0045:0795
  0045:0790  MOV AX,0xfe68
  0045:0793  JMP 0x0045:0798
  0045:0795  MOV AX,0x2
  0045:0798  MOV SP,BP
  0045:079a  POP BP
  0045:079b  POP DS
  0045:079c  RETF 0xc

DEIDSH_17_JAN_84_079f:
  0045:079f  PUSH DS
  0045:07a0  MOV DS,word ptr CS:[0x0]
  0045:07a5  PUSH BP
  0045:07a6  MOV BP,SP
  0045:07a8  SUB SP,0x28
  0045:07ab  LES BX,[BP + 0xa]
  0045:07ae  CMP byte ptr ES:[BX + 0x118],0xff
  0045:07b4  JZ 0x0045:0811
  0045:07b6  LES BX,[BP + 0xa]
  0045:07b9  LES AX,ES:[BX + 0x2]
  0045:07bd  MOV word ptr [BP + -0x8],AX
  0045:07c0  MOV word ptr [BP + -0x6],ES
  0045:07c3  LEA CX,[BP + -0x26]
  0045:07c6  MOV word ptr [BP + -0x4],CX
  0045:07c9  MOV word ptr [BP + -0x2],SS
  0045:07cc  LEA CX,[BP + -0x4]
  0045:07cf  PUSH SS
  0045:07d0  PUSH CX
  0045:07d1  MOV DI,0x1e
  0045:07d4  PUSH DI
  0045:07d5  MOV BL,0x2e
  0045:07d7  PUSH BX
  0045:07d8  PUSH ES
  0045:07d9  PUSH AX
  0045:07da  CALL 0x0045:00ac
  0045:07dd  MOV word ptr [BP + -0x28],AX
  0045:07e0  CMP AX,-0x1
  0045:07e3  JLE 0x0045:0814
  0045:07e5  MOV AX,word ptr [BP + 0x8]
  0045:07e8  MOV word ptr [BP + -0xa],AX
  0045:07eb  LES BX,[BP + -0x8]
  0045:07ee  PUSH word ptr ES:[BX + 0x52]
  0045:07f2  LES BX,[BP + -0x4]
  0045:07f5  PUSH ES
  0045:07f6  PUSH BX
  0045:07f7  CALLF 0x01fa:0012
  0045:07fc  CMP AX,-0x1
  0045:07ff  JG 0x0045:0806
  0045:0801  MOV AX,0xfe69
  0045:0804  JMP 0x0045:0814
  0045:0806  CMP word ptr [BP + -0xe],-0x1
  0045:080a  JG 0x0045:0811
  0045:080c  MOV AX,0xfe68
  0045:080f  JMP 0x0045:0814
  0045:0811  MOV AX,0x2
  0045:0814  MOV SP,BP
  0045:0816  POP BP
  0045:0817  POP DS
  0045:0818  RETF 0x6

DEIDSH_17_JAN_84_081b:
  0045:081b  PUSH DS
  0045:081c  MOV DS,word ptr CS:[0x0]
  0045:0821  PUSH BP
  0045:0822  MOV BP,SP
  0045:0824  SUB SP,0x2c
  0045:0827  LES BX,[BP + 0xe]
  0045:082a  CMP byte ptr ES:[BX + 0x118],0xff
  0045:0830  JZ 0x0045:0896
  0045:0832  LES BX,[BP + 0xe]
  0045:0835  LES AX,ES:[BX + 0x2]
  0045:0839  MOV word ptr [BP + -0x8],AX
  0045:083c  MOV word ptr [BP + -0x6],ES
  0045:083f  LEA CX,[BP + -0x2a]
  0045:0842  MOV word ptr [BP + -0x4],CX
  0045:0845  MOV word ptr [BP + -0x2],SS
  0045:0848  LEA CX,[BP + -0x4]
  0045:084b  PUSH SS
  0045:084c  PUSH CX
  0045:084d  MOV DI,0x22
  0045:0850  PUSH DI
  0045:0851  MOV BL,0x2f
  0045:0853  PUSH BX
  0045:0854  PUSH ES
  0045:0855  PUSH AX
  0045:0856  CALL 0x0045:00ac
  0045:0859  MOV word ptr [BP + -0x2c],AX
  0045:085c  CMP AX,-0x1
  0045:085f  JLE 0x0045:0899
  0045:0861  MOV AX,word ptr [BP + 0xc]
  0045:0864  MOV word ptr [BP + -0xe],AX
  0045:0867  LES AX,[BP + 0x8]
  0045:086a  MOV word ptr [BP + -0xc],AX
  0045:086d  MOV word ptr [BP + -0xa],ES
  0045:0870  LES BX,[BP + -0x8]
  0045:0873  PUSH word ptr ES:[BX + 0x52]
  0045:0877  LES BX,[BP + -0x4]
  0045:087a  PUSH ES
  0045:087b  PUSH BX
  0045:087c  CALLF 0x01fa:0012
  0045:0881  CMP AX,-0x1
  0045:0884  JG 0x0045:088b
  0045:0886  MOV AX,0xfe69
  0045:0889  JMP 0x0045:0899
  0045:088b  CMP word ptr [BP + -0x12],-0x1
  0045:088f  JG 0x0045:0896
  0045:0891  MOV AX,0xfe68
  0045:0894  JMP 0x0045:0899
  0045:0896  MOV AX,0x2
  0045:0899  MOV SP,BP
  0045:089b  POP BP
  0045:089c  POP DS
  0045:089d  RETF 0xa

DEIDSH_17_JAN_84_08a0:
  0045:08a0  PUSH DS
  0045:08a1  MOV DS,word ptr CS:[0x0]
  0045:08a6  PUSH BP
  0045:08a7  MOV BP,SP
  0045:08a9  SUB SP,0x38
  0045:08ac  LES BX,[BP + 0x14]
  0045:08af  CMP byte ptr ES:[BX + 0x118],0xff
  0045:08b5  JZ 0x0045:08bd
  0045:08b7  CMP word ptr [BP + 0xe],0x0
  0045:08bb  JNZ 0x0045:08c2
  0045:08bd  MOV AX,0x2
  0045:08c0  JMP 0x0045:0917
  0045:08c2  LES BX,[BP + 0x14]
  0045:08c5  LES AX,ES:[BX + 0x2]
  0045:08c9  MOV word ptr [BP + -0x4],AX
  0045:08cc  MOV word ptr [BP + -0x2],ES
  0045:08cf  LEA CX,[BP + -0x37]
  0045:08d2  MOV word ptr [BP + -0x8],CX
  0045:08d5  MOV word ptr [BP + -0x6],SS
  0045:08d8  LEA CX,[BP + -0x8]
  0045:08db  PUSH SS
  0045:08dc  PUSH CX
  0045:08dd  MOV DI,0x27
  0045:08e0  PUSH DI
  0045:08e1  MOV BL,0x30
  0045:08e3  PUSH BX
  0045:08e4  PUSH ES
  0045:08e5  PUSH AX
  0045:08e6  CALL 0x0045:00ac
  0045:08e9  MOV word ptr [BP + -0x10],AX
  0045:08ec  CMP AX,-0x1
  0045:08ef  JLE 0x0045:0917
  0045:08f1  CMP byte ptr [BP + 0x12],0x0
  0045:08f5  JNZ 0x0045:0937
  0045:08f7  LEA AX,[BP + -0xc]
  0045:08fa  PUSH SS
  0045:08fb  PUSH AX
  0045:08fc  MOV AX,word ptr [BP + 0xe]
  0045:08ff  SHL AX,0x1
  0045:0901  MOV DX,0x0
  0045:0904  PUSH DX
  0045:0905  PUSH AX
  0045:0906  MOV AX,0x0
  0045:0909  PUSH AX
  0045:090a  CALLF 0x01fa:0087
  0045:090f  CMP AX,-0x1
  0045:0912  JG 0x0045:091a
  0045:0914  MOV AX,0xfe87
  0045:0917  JMP 0x0045:09b3
  0045:091a  LES BX,[BP + 0x14]
  0045:091d  PUSH ES
  0045:091e  PUSH BX
  0045:091f  LES BX,[BP + 0xa]
  0045:0922  PUSH ES
  0045:0923  PUSH BX
  0045:0924  PUSH word ptr [BP + 0xe]
  0045:0927  LES BX,[BP + -0xc]
  0045:092a  PUSH ES
  0045:092b  PUSH BX
  0045:092c  CALLF 0x0031:058f
  0045:0931  MOV byte ptr [BP + -0x1b],0x0
  0045:0935  JMP 0x0045:0944
  0045:0937  MOV byte ptr [BP + -0x1b],0x80
  0045:093b  LES AX,[BP + 0xa]
  0045:093e  MOV word ptr [BP + -0xc],AX
  0045:0941  MOV word ptr [BP + -0xa],ES
  0045:0944  MOV AX,word ptr [BP + 0x10]
  0045:0947  MOV word ptr [BP + -0x1a],AX
  0045:094a  MOV AX,word ptr [BP + 0xe]
  0045:094d  MOV word ptr [BP + -0x18],AX
  0045:0950  LES AX,[BP + -0xc]
  0045:0953  MOV word ptr [BP + -0x16],AX
  0045:0956  MOV word ptr [BP + -0x14],ES
  0045:0959  MOV AX,word ptr [BP + 0x8]
  0045:095c  MOV word ptr [BP + -0x12],AX
  0045:095f  MOV word ptr [BP + -0x10],0x2
  0045:0964  LES BX,[BP + -0x4]
  0045:0967  PUSH word ptr ES:[BX + 0x52]
  0045:096b  LES BX,[BP + -0x8]
  0045:096e  PUSH ES
  0045:096f  PUSH BX
  0045:0970  CALLF 0x01fa:0012
  0045:0975  CMP AX,-0x1
  0045:0978  JG 0x0045:097f
  0045:097a  MOV word ptr [BP + -0x10],0xfe69
  0045:097f  CMP word ptr [BP + -0x1f],-0x1
  0045:0983  JG 0x0045:0990
  0045:0985  CMP word ptr [BP + -0x10],0x2
  0045:0989  JL 0x0045:0990
  0045:098b  MOV word ptr [BP + -0x10],0xfe68
  0045:0990  CMP byte ptr [BP + 0x12],0x0
  0045:0994  JNZ 0x0045:09b0
  0045:0996  LES BX,[BP + -0xc]
  0045:0999  PUSH ES
  0045:099a  PUSH BX
  0045:099b  CALLF 0x01fa:0090
  0045:09a0  CMP AX,-0x1
  0045:09a3  JG 0x0045:09b0
  0045:09a5  CMP word ptr [BP + -0x10],0x2
  0045:09a9  JL 0x0045:09b0
  0045:09ab  MOV word ptr [BP + -0x10],0xfeca
  0045:09b0  MOV AX,word ptr [BP + -0x10]
  0045:09b3  MOV SP,BP
  0045:09b5  POP BP
  0045:09b6  POP DS
  0045:09b7  RETF 0x10

DEIDSH_17_JAN_84_09ba:
  0045:09ba  PUSH DS
  0045:09bb  MOV DS,word ptr CS:[0x0]
  0045:09c0  PUSH BP
  0045:09c1  MOV BP,SP
  0045:09c3  SUB SP,0x36
  0045:09c6  LES BX,[BP + 0x14]
  0045:09c9  CMP byte ptr ES:[BX + 0x118],0xff
  0045:09cf  JZ 0x0045:09d7
  0045:09d1  CMP word ptr [BP + 0xe],0x0
  0045:09d5  JNZ 0x0045:09dc
  0045:09d7  MOV AX,0x2
  0045:09da  JMP 0x0045:0a31
  0045:09dc  LES BX,[BP + 0x14]
  0045:09df  LES AX,ES:[BX + 0x2]
  0045:09e3  MOV word ptr [BP + -0x4],AX
  0045:09e6  MOV word ptr [BP + -0x2],ES
  0045:09e9  LEA CX,[BP + -0x35]
  0045:09ec  MOV word ptr [BP + -0x8],CX
  0045:09ef  MOV word ptr [BP + -0x6],SS
  0045:09f2  LEA CX,[BP + -0x8]
  0045:09f5  PUSH SS
  0045:09f6  PUSH CX
  0045:09f7  MOV DI,0x27
  0045:09fa  PUSH DI
  0045:09fb  MOV BL,0x31
  0045:09fd  PUSH BX
  0045:09fe  PUSH ES
  0045:09ff  PUSH AX
  0045:0a00  CALL 0x0045:00ac
  0045:0a03  MOV word ptr [BP + -0xe],AX
  0045:0a06  CMP AX,-0x1
  0045:0a09  JLE 0x0045:0a31
  0045:0a0b  CMP byte ptr [BP + 0x12],0x0
  0045:0a0f  JNZ 0x0045:0a51
  0045:0a11  LEA AX,[BP + -0xc]
  0045:0a14  PUSH SS
  0045:0a15  PUSH AX
  0045:0a16  MOV AX,word ptr [BP + 0xe]
  0045:0a19  SHL AX,0x1
  0045:0a1b  MOV DX,0x0
  0045:0a1e  PUSH DX
  0045:0a1f  PUSH AX
  0045:0a20  MOV AX,0x0
  0045:0a23  PUSH AX
  0045:0a24  CALLF 0x01fa:0087
  0045:0a29  CMP AX,-0x1
  0045:0a2c  JG 0x0045:0a34
  0045:0a2e  MOV AX,0xfe87
  0045:0a31  JMP 0x0045:0acd
  0045:0a34  LES BX,[BP + 0x14]
  0045:0a37  PUSH ES
  0045:0a38  PUSH BX
  0045:0a39  LES BX,[BP + 0xa]
  0045:0a3c  PUSH ES
  0045:0a3d  PUSH BX
  0045:0a3e  PUSH word ptr [BP + 0xe]
  0045:0a41  LES BX,[BP + -0xc]
  0045:0a44  PUSH ES
  0045:0a45  PUSH BX
  0045:0a46  CALLF 0x0031:058f
  0045:0a4b  MOV byte ptr [BP + -0x19],0x0
  0045:0a4f  JMP 0x0045:0a5e
  0045:0a51  MOV byte ptr [BP + -0x19],0x80
  0045:0a55  LES AX,[BP + 0xa]
  0045:0a58  MOV word ptr [BP + -0xc],AX
  0045:0a5b  MOV word ptr [BP + -0xa],ES
  0045:0a5e  MOV AX,word ptr [BP + 0x10]
  0045:0a61  MOV word ptr [BP + -0x18],AX
  0045:0a64  MOV AX,word ptr [BP + 0xe]
  0045:0a67  MOV word ptr [BP + -0x16],AX
  0045:0a6a  LES AX,[BP + -0xc]
  0045:0a6d  MOV word ptr [BP + -0x14],AX
  0045:0a70  MOV word ptr [BP + -0x12],ES
  0045:0a73  MOV AX,word ptr [BP + 0x8]
  0045:0a76  MOV word ptr [BP + -0x10],AX
  0045:0a79  MOV word ptr [BP + -0xe],0x2
  0045:0a7e  LES BX,[BP + -0x4]
  0045:0a81  PUSH word ptr ES:[BX + 0x52]
  0045:0a85  LES BX,[BP + -0x8]
  0045:0a88  PUSH ES
  0045:0a89  PUSH BX
  0045:0a8a  CALLF 0x01fa:0012
  0045:0a8f  CMP AX,-0x1
  0045:0a92  JG 0x0045:0a99
  0045:0a94  MOV word ptr [BP + -0xe],0xfe69
  0045:0a99  CMP word ptr [BP + -0x1d],-0x1
  0045:0a9d  JG 0x0045:0aaa
  0045:0a9f  CMP word ptr [BP + -0xe],0x2
  0045:0aa3  JL 0x0045:0aaa
  0045:0aa5  MOV word ptr [BP + -0xe],0xfe68
  0045:0aaa  CMP byte ptr [BP + 0x12],0x0
  0045:0aae  JNZ 0x0045:0aca
  0045:0ab0  LES BX,[BP + -0xc]
  0045:0ab3  PUSH ES
  0045:0ab4  PUSH BX
  0045:0ab5  CALLF 0x01fa:0090
  0045:0aba  CMP AX,-0x1
  0045:0abd  JG 0x0045:0aca
  0045:0abf  CMP word ptr [BP + -0xe],0x2
  0045:0ac3  JL 0x0045:0aca
  0045:0ac5  MOV word ptr [BP + -0xe],0xfeca
  0045:0aca  MOV AX,word ptr [BP + -0xe]
  0045:0acd  MOV SP,BP
  0045:0acf  POP BP
  0045:0ad0  POP DS
  0045:0ad1  RETF 0x10
