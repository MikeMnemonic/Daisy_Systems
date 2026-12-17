
FUN_006f_0002:
  006f:0002  PUSH BP
  006f:0003  MOV BP,SP
  006f:0005  SUB SP,0xa
  006f:0008  LEA AX,[BP + -0x4]
  006f:000b  PUSH SS
  006f:000c  PUSH AX
  006f:000d  MOV AX,0x0
  006f:0010  PUSH AX
  006f:0011  MOV AX,0x16
  006f:0014  PUSH AX
  006f:0015  MOV AX,0x0
  006f:0018  PUSH AX
  006f:0019  CALLF 0x01fa:0087
  006f:001e  MOV word ptr [BP + -0x8],AX
  006f:0021  CMP AX,-0x1
  006f:0024  JLE 0x006f:0083
  006f:0026  MOV AL,0x0
  006f:0028  LES DI,[BP + -0x4]
  006f:002b  MOV CX,0x16
  006f:002e  CLD
  006f:002f  STOSB.REP ES:DI
  006f:0031  LES AX,[BP + -0x4]
  006f:0034  PUSH ES
  006f:0035  LES BX,[BP + 0x4]
  006f:0038  MOV word ptr ES:[BX + 0x9],AX
  006f:003c  POP DX
  006f:003d  MOV word ptr ES:[BX + 0xb],DX
  006f:0041  MOV word ptr ES:[BX + 0x11],0x16
  006f:0047  PUSH ES
  006f:0048  PUSH BX
  006f:0049  MOV AX,0xff
  006f:004c  PUSH AX
  006f:004d  CALL 0x006f:0113
  006f:0050  MOV word ptr [BP + -0x8],AX
  006f:0053  CMP AX,-0x1
  006f:0056  JG 0x006f:0080
  006f:0058  LES BX,[BP + -0x4]
  006f:005b  PUSH ES
  006f:005c  PUSH BX
  006f:005d  CALLF 0x01fa:0090
  006f:0062  MOV word ptr [BP + -0xa],AX
  006f:0065  MOV AX,0x0
  006f:0068  MOV DX,AX
  006f:006a  LES BX,[BP + 0x4]
  006f:006d  MOV word ptr ES:[BX + 0x9],AX
  006f:0071  MOV word ptr ES:[BX + 0xb],DX
  006f:0075  MOV word ptr ES:[BX + 0x11],0x0
  006f:007b  MOV AX,word ptr [BP + -0x8]
  006f:007e  JMP 0x006f:0083
  006f:0080  MOV AX,0x2
  006f:0083  MOV SP,BP
  006f:0085  POP BP
  006f:0086  RET 0x4

FUN_006f_0089:
  006f:0089  PUSH BP
  006f:008a  MOV BP,SP
  006f:008c  SUB SP,0x6
  006f:008f  LES BX,[BP + 0x4]
  006f:0092  LES AX,ES:[BX + 0x9]
  006f:0096  MOV word ptr [BP + -0x4],AX
  006f:0099  MOV word ptr [BP + -0x2],ES
  006f:009c  MOV DI,ES
  006f:009e  OR DI,AX
  006f:00a0  JZ 0x006f:00da
  006f:00a2  LES BX,[BP + 0x4]
  006f:00a5  PUSH ES
  006f:00a6  PUSH BX
  006f:00a7  CALL 0x006f:0234
  006f:00aa  MOV word ptr [BP + -0x6],AX
  006f:00ad  CMP AX,-0x1
  006f:00b0  JLE 0x006f:00dd
  006f:00b2  LES BX,[BP + -0x4]
  006f:00b5  PUSH ES
  006f:00b6  PUSH BX
  006f:00b7  CALLF 0x01fa:0090
  006f:00bc  MOV word ptr [BP + -0x6],AX
  006f:00bf  CMP AX,-0x1
  006f:00c2  JLE 0x006f:00dd
  006f:00c4  MOV AX,0x0
  006f:00c7  MOV DX,AX
  006f:00c9  LES BX,[BP + 0x4]
  006f:00cc  MOV word ptr ES:[BX + 0x9],AX
  006f:00d0  MOV word ptr ES:[BX + 0xb],DX
  006f:00d4  MOV word ptr ES:[BX + 0x11],0x0
  006f:00da  MOV AX,0x2
  006f:00dd  MOV SP,BP
  006f:00df  POP BP
  006f:00e0  RET 0x4

FUN_006f_00e3:
  006f:00e3  PUSH BP
  006f:00e4  MOV BP,SP
  006f:00e6  SUB SP,0x6
  006f:00e9  LES BX,[BP + 0x4]
  006f:00ec  LES AX,ES:[BX + 0x9]
  006f:00f0  MOV word ptr [BP + -0x4],AX
  006f:00f3  MOV word ptr [BP + -0x2],ES
  006f:00f6  MOV DI,ES
  006f:00f8  OR DI,AX
  006f:00fa  JZ 0x006f:010a
  006f:00fc  MOV AX,0x0
  006f:00ff  LES BX,[BP + -0x4]
  006f:0102  MOV word ptr ES:[BX + 0x12],AX
  006f:0106  MOV word ptr ES:[BX + 0x14],AX
  006f:010a  MOV AX,0x2
  006f:010d  MOV SP,BP
  006f:010f  POP BP
  006f:0110  RET 0x4

FUN_006f_0113:
  006f:0113  PUSH BP
  006f:0114  MOV BP,SP
  006f:0116  SUB SP,0x6
  006f:0119  LES BX,[BP + 0x6]
  006f:011c  LES AX,ES:[BX + 0x9]
  006f:0120  MOV word ptr [BP + -0x4],AX
  006f:0123  MOV word ptr [BP + -0x2],ES
  006f:0126  MOV DI,ES
  006f:0128  OR DI,AX
  006f:012a  JNZ 0x006f:012f
  006f:012c  JMP 0x006f:022b
  006f:012f  LES BX,[BP + -0x4]
  006f:0132  MOV AX,word ptr ES:[BX + 0x10]
  006f:0136  CMP AX,word ptr [BP + 0x4]
  006f:0139  JC 0x006f:013e
  006f:013b  JMP 0x006f:022b
  006f:013e  LES BX,[BP + 0x6]
  006f:0141  PUSH ES
  006f:0142  PUSH BX
  006f:0143  CALL 0x006f:0234
  006f:0146  MOV word ptr [BP + -0x6],AX
  006f:0149  CMP AX,-0x1
  006f:014c  JLE 0x006f:01cd
  006f:014e  LES BX,[BP + -0x4]
  006f:0151  PUSH ES
  006f:0152  PUSH BX
  006f:0153  MOV AX,word ptr [BP + 0x4]
  006f:0156  MOV DX,0x0
  006f:0159  PUSH DX
  006f:015a  PUSH AX
  006f:015b  MOV AX,0x0
  006f:015e  PUSH AX
  006f:015f  CALLF 0x01fa:0087
  006f:0164  MOV word ptr [BP + -0x6],AX
  006f:0167  CMP AX,-0x1
  006f:016a  JLE 0x006f:014c
  006f:016c  LES BX,[BP + -0x4]
  006f:016f  LES DI,ES:[BX]
  006f:0172  MOV AL,0x0
  006f:0174  MOV CX,word ptr [BP + 0x4]
  006f:0177  CLD
  006f:0178  STOSB.REP ES:DI
  006f:017a  LES BX,[BP + -0x4]
  006f:017d  LEA AX,[BX + 0x4]
  006f:0180  PUSH ES
  006f:0181  PUSH AX
  006f:0182  MOV AX,word ptr [BP + 0x4]
  006f:0185  SHL AX,0x1
  006f:0187  MOV DX,0x0
  006f:018a  PUSH DX
  006f:018b  PUSH AX
  006f:018c  MOV AX,0x0
  006f:018f  PUSH AX
  006f:0190  CALLF 0x01fa:0087
  006f:0195  MOV word ptr [BP + -0x6],AX
  006f:0198  CMP AX,-0x1
  006f:019b  JLE 0x006f:014c
  006f:019d  MOV CX,word ptr [BP + 0x4]
  006f:01a0  SHL CX,0x1
  006f:01a2  LES BX,[BP + -0x4]
  006f:01a5  LES DI,ES:[BX + 0x4]
  006f:01a9  MOV AL,0x0
  006f:01ab  CLD
  006f:01ac  STOSB.REP ES:DI
  006f:01ae  LES BX,[BP + -0x4]
  006f:01b1  LEA AX,[BX + 0x8]
  006f:01b4  PUSH ES
  006f:01b5  PUSH AX
  006f:01b6  MOV AX,word ptr [BP + 0x4]
  006f:01b9  MOV DX,0x0
  006f:01bc  PUSH DX
  006f:01bd  PUSH AX
  006f:01be  MOV AX,0x0
  006f:01c1  PUSH AX
  006f:01c2  CALLF 0x01fa:0087
  006f:01c7  MOV word ptr [BP + -0x6],AX
  006f:01ca  CMP AX,-0x1
  006f:01cd  JLE 0x006f:022e
  006f:01cf  LES BX,[BP + -0x4]
  006f:01d2  LES DI,ES:[BX + 0x8]
  006f:01d6  MOV AL,0x0
  006f:01d8  MOV CX,word ptr [BP + 0x4]
  006f:01db  CLD
  006f:01dc  STOSB.REP ES:DI
  006f:01de  LES BX,[BP + -0x4]
  006f:01e1  LEA AX,[BX + 0xc]
  006f:01e4  PUSH ES
  006f:01e5  PUSH AX
  006f:01e6  MOV AX,word ptr [BP + 0x4]
  006f:01e9  SHL AX,0x1
  006f:01eb  SHL AX,0x1
  006f:01ed  MOV DX,0x0
  006f:01f0  PUSH DX
  006f:01f1  PUSH AX
  006f:01f2  MOV AX,0x0
  006f:01f5  PUSH AX
  006f:01f6  CALLF 0x01fa:0087
  006f:01fb  MOV word ptr [BP + -0x6],AX
  006f:01fe  CMP AX,-0x1
  006f:0201  JLE 0x006f:022e
  006f:0203  MOV CX,word ptr [BP + 0x4]
  006f:0206  SHL CX,0x1
  006f:0208  SHL CX,0x1
  006f:020a  LES BX,[BP + -0x4]
  006f:020d  LES DI,ES:[BX + 0xc]
  006f:0211  MOV AL,0x0
  006f:0213  CLD
  006f:0214  STOSB.REP ES:DI
  006f:0216  MOV AX,word ptr [BP + 0x4]
  006f:0219  LES BX,[BP + -0x4]
  006f:021c  MOV word ptr ES:[BX + 0x10],AX
  006f:0220  MOV AX,0x0
  006f:0223  MOV word ptr ES:[BX + 0x12],AX
  006f:0227  MOV word ptr ES:[BX + 0x14],AX
  006f:022b  MOV AX,0x2
  006f:022e  MOV SP,BP
  006f:0230  POP BP
  006f:0231  RET 0x6

FUN_006f_0234:
  006f:0234  PUSH BP
  006f:0235  MOV BP,SP
  006f:0237  SUB SP,0x6
  006f:023a  LES BX,[BP + 0x4]
  006f:023d  LES AX,ES:[BX + 0x9]
  006f:0241  MOV word ptr [BP + -0x4],AX
  006f:0244  MOV word ptr [BP + -0x2],ES
  006f:0247  MOV DI,ES
  006f:0249  OR DI,AX
  006f:024b  JZ 0x006f:02b6
  006f:024d  LES BX,[BP + -0x4]
  006f:0250  CMP word ptr ES:[BX + 0x10],0x0
  006f:0255  JZ 0x006f:02ab
  006f:0257  LES BX,ES:[BX]
  006f:025a  PUSH ES
  006f:025b  PUSH BX
  006f:025c  CALLF 0x01fa:0090
  006f:0261  MOV word ptr [BP + -0x6],AX
  006f:0264  CMP AX,-0x1
  006f:0267  JLE 0x006f:02b9
  006f:0269  LES BX,[BP + -0x4]
  006f:026c  LES BX,ES:[BX + 0x4]
  006f:0270  PUSH ES
  006f:0271  PUSH BX
  006f:0272  CALLF 0x01fa:0090
  006f:0277  MOV word ptr [BP + -0x6],AX
  006f:027a  CMP AX,-0x1
  006f:027d  JLE 0x006f:02b9
  006f:027f  LES BX,[BP + -0x4]
  006f:0282  LES BX,ES:[BX + 0x8]
  006f:0286  PUSH ES
  006f:0287  PUSH BX
  006f:0288  CALLF 0x01fa:0090
  006f:028d  MOV word ptr [BP + -0x6],AX
  006f:0290  CMP AX,-0x1
  006f:0293  JLE 0x006f:02b9
  006f:0295  LES BX,[BP + -0x4]
  006f:0298  LES BX,ES:[BX + 0xc]
  006f:029c  PUSH ES
  006f:029d  PUSH BX
  006f:029e  CALLF 0x01fa:0090
  006f:02a3  MOV word ptr [BP + -0x6],AX
  006f:02a6  CMP AX,-0x1
  006f:02a9  JLE 0x006f:02b9
  006f:02ab  MOV AL,0x0
  006f:02ad  LES DI,[BP + -0x4]
  006f:02b0  MOV CX,0x16
  006f:02b3  CLD
  006f:02b4  STOSB.REP ES:DI
  006f:02b6  MOV AX,0x2
  006f:02b9  MOV SP,BP
  006f:02bb  POP BP
  006f:02bc  RET 0x4

FUN_006f_02bf:
  006f:02bf  PUSH BP
  006f:02c0  MOV BP,SP
  006f:02c2  SUB SP,0x6
  006f:02c5  LES BX,[BP + 0x8]
  006f:02c8  LES AX,ES:[BX + 0x9]
  006f:02cc  MOV word ptr [BP + -0x4],AX
  006f:02cf  MOV word ptr [BP + -0x2],ES
  006f:02d2  MOV DI,ES
  006f:02d4  OR DI,AX
  006f:02d6  JZ 0x006f:02e5
  006f:02d8  LES BX,[BP + -0x4]
  006f:02db  MOV AX,word ptr ES:[BX + 0x10]
  006f:02df  CMP AX,word ptr ES:[BX + 0x12]
  006f:02e3  JA 0x006f:02ea
  006f:02e5  MOV AX,0xfe71
  006f:02e8  JMP 0x006f:030e
  006f:02ea  LES BX,[BP + -0x4]
  006f:02ed  MOV AX,word ptr ES:[BX + 0x12]
  006f:02f1  LES SI,[BP + 0x4]
  006f:02f4  MOV word ptr ES:[SI],AX
  006f:02f7  LES BX,[BP + -0x4]
  006f:02fa  INC word ptr ES:[BX + 0x12]
  006f:02fe  LES BX,[BP + 0x8]
  006f:0301  PUSH ES
  006f:0302  PUSH BX
  006f:0303  LES BX,[BP + 0x4]
  006f:0306  PUSH ES
  006f:0307  PUSH BX
  006f:0308  CALL 0x006f:0314
  006f:030b  MOV word ptr [BP + -0x6],AX
  006f:030e  MOV SP,BP
  006f:0310  POP BP
  006f:0311  RET 0x8

FUN_006f_0314:
  006f:0314  PUSH BP
  006f:0315  MOV BP,SP
  006f:0317  SUB SP,0x18
  006f:031a  LES BX,[BP + 0x8]
  006f:031d  LES AX,ES:[BX + 0x9]
  006f:0321  MOV word ptr [BP + -0x4],AX
  006f:0324  MOV word ptr [BP + -0x2],ES
  006f:0327  MOV DI,ES
  006f:0329  OR DI,AX
  006f:032b  JZ 0x006f:033f
  006f:032d  LES BX,[BP + 0x4]
  006f:0330  MOV AX,word ptr ES:[BX]
  006f:0333  MOV word ptr [BP + -0x16],AX
  006f:0336  LES BX,[BP + -0x4]
  006f:0339  CMP word ptr ES:[BX + 0x12],AX
  006f:033d  JA 0x006f:0344
  006f:033f  MOV AX,0xfe93
  006f:0342  JMP 0x006f:03c1
  006f:0344  LES BX,[BP + -0x4]
  006f:0347  LES AX,ES:[BX]
  006f:034a  MOV word ptr [BP + -0x8],AX
  006f:034d  MOV word ptr [BP + -0x6],ES
  006f:0350  PUSH ES
  006f:0351  LES BX,[BP + 0x4]
  006f:0354  MOV CL,byte ptr ES:[BX + 0x2]
  006f:0358  XCHG AX,BX
  006f:0359  MOV SI,word ptr [BP + -0x16]
  006f:035c  POP ES
  006f:035d  MOV byte ptr ES:[BX + SI],CL
  006f:0360  LES BX,[BP + -0x4]
  006f:0363  LES AX,ES:[BX + 0x4]
  006f:0367  MOV word ptr [BP + -0xc],AX
  006f:036a  MOV word ptr [BP + -0xa],ES
  006f:036d  SHL SI,0x1
  006f:036f  PUSH ES
  006f:0370  LES BX,[BP + 0x4]
  006f:0373  MOV CX,word ptr ES:[BX + 0x3]
  006f:0377  XCHG AX,BX
  006f:0378  POP ES
  006f:0379  MOV word ptr ES:[BX + SI],CX
  006f:037c  LES BX,[BP + -0x4]
  006f:037f  LES AX,ES:[BX + 0x8]
  006f:0383  MOV word ptr [BP + -0x10],AX
  006f:0386  MOV word ptr [BP + -0xe],ES
  006f:0389  PUSH ES
  006f:038a  LES BX,[BP + 0x4]
  006f:038d  MOV CL,byte ptr ES:[BX + 0x9]
  006f:0391  XCHG AX,BX
  006f:0392  MOV SI,word ptr [BP + -0x16]
  006f:0395  POP ES
  006f:0396  MOV byte ptr ES:[BX + SI],CL
  006f:0399  LES BX,[BP + -0x4]
  006f:039c  LES BX,ES:[BX + 0xc]
  006f:03a0  MOV word ptr [BP + -0x14],BX
  006f:03a3  MOV word ptr [BP + -0x12],ES
  006f:03a6  SHL SI,0x1
  006f:03a8  SHL SI,0x1
  006f:03aa  PUSH ES
  006f:03ab  LES DI,[BP + 0x4]
  006f:03ae  LES AX,ES:[DI + 0x5]
  006f:03b2  PUSH ES
  006f:03b3  MOV ES,word ptr [BP + -0x1a]
  006f:03b6  MOV word ptr ES:[BX + SI],AX
  006f:03b9  POP DX
  006f:03ba  MOV word ptr ES:[BX + SI + 0x2],DX
  006f:03be  MOV AX,0x2
  006f:03c1  MOV SP,BP
  006f:03c3  POP BP
  006f:03c4  RET 0x8

FUN_006f_03c7:
  006f:03c7  PUSH BP
  006f:03c8  MOV BP,SP
  006f:03ca  SUB SP,0x18
  006f:03cd  LES BX,[BP + 0x8]
  006f:03d0  LES AX,ES:[BX + 0x9]
  006f:03d4  MOV word ptr [BP + -0x4],AX
  006f:03d7  MOV word ptr [BP + -0x2],ES
  006f:03da  MOV DI,ES
  006f:03dc  OR DI,AX
  006f:03de  JZ 0x006f:03f2
  006f:03e0  LES BX,[BP + 0x4]
  006f:03e3  MOV AX,word ptr ES:[BX]
  006f:03e6  MOV word ptr [BP + -0x16],AX
  006f:03e9  LES BX,[BP + -0x4]
  006f:03ec  CMP word ptr ES:[BX + 0x12],AX
  006f:03f0  JA 0x006f:03f7
  006f:03f2  MOV AX,0xfe93
  006f:03f5  JMP 0x006f:0469
  006f:03f7  LES BX,[BP + -0x4]
  006f:03fa  LES AX,ES:[BX]
  006f:03fd  MOV word ptr [BP + -0x8],AX
  006f:0400  MOV word ptr [BP + -0x6],ES
  006f:0403  MOV SI,word ptr [BP + -0x16]
  006f:0406  MOV BX,AX
  006f:0408  MOV AL,byte ptr ES:[BX + SI]
  006f:040b  LES BX,[BP + 0x4]
  006f:040e  MOV byte ptr ES:[BX + 0x2],AL
  006f:0412  LES DI,[BP + -0x4]
  006f:0415  LES BX,ES:[DI + 0x4]
  006f:0419  MOV word ptr [BP + -0xc],BX
  006f:041c  MOV word ptr [BP + -0xa],ES
  006f:041f  SHL SI,0x1
  006f:0421  MOV AX,word ptr ES:[BX + SI]
  006f:0424  LES BX,[BP + 0x4]
  006f:0427  MOV word ptr ES:[BX + 0x3],AX
  006f:042b  LES SI,[BP + -0x4]
  006f:042e  LES BX,ES:[SI + 0x8]
  006f:0432  MOV word ptr [BP + -0x10],BX
  006f:0435  MOV word ptr [BP + -0xe],ES
  006f:0438  MOV SI,word ptr [BP + -0x16]
  006f:043b  MOV AL,byte ptr ES:[BX + SI]
  006f:043e  LES BX,[BP + 0x4]
  006f:0441  MOV byte ptr ES:[BX + 0x9],AL
  006f:0445  LES DI,[BP + -0x4]
  006f:0448  LES BX,ES:[DI + 0xc]
  006f:044c  MOV word ptr [BP + -0x14],BX
  006f:044f  MOV word ptr [BP + -0x12],ES
  006f:0452  SHL SI,0x1
  006f:0454  SHL SI,0x1
  006f:0456  LES AX,ES:[BX + SI]
  006f:0459  PUSH ES
  006f:045a  LES BX,[BP + 0x4]
  006f:045d  MOV word ptr ES:[BX + 0x5],AX
  006f:0461  POP DX
  006f:0462  MOV word ptr ES:[BX + 0x7],DX
  006f:0466  MOV AX,0x2
  006f:0469  MOV SP,BP
  006f:046b  POP BP
  006f:046c  RET 0x8

FUN_006f_046f:
  006f:046f  PUSH BP
  006f:0470  MOV BP,SP
  006f:0472  SUB SP,0x1e
  006f:0475  LES BX,[BP + 0x8]
  006f:0478  LES AX,ES:[BX + 0x9]
  006f:047c  MOV word ptr [BP + -0x4],AX
  006f:047f  MOV word ptr [BP + -0x2],ES
  006f:0482  MOV DI,ES
  006f:0484  OR DI,AX
  006f:0486  JZ 0x006f:0490
  006f:0488  LES BX,[BP + -0x4]
  006f:048b  CMP word ptr ES:[BX + 0x12],0x0
  006f:0490  JNZ 0x006f:0495
  006f:0492  JMP 0x006f:0568
  006f:0495  LES BX,[BP + -0x4]
  006f:0498  LES AX,ES:[BX]
  006f:049b  MOV word ptr [BP + -0x8],AX
  006f:049e  MOV word ptr [BP + -0x6],ES
  006f:04a1  LES BX,[BP + -0x4]
  006f:04a4  LES AX,ES:[BX + 0x4]
  006f:04a8  MOV word ptr [BP + -0xc],AX
  006f:04ab  MOV word ptr [BP + -0xa],ES
  006f:04ae  LES BX,[BP + -0x4]
  006f:04b1  LES AX,ES:[BX + 0x8]
  006f:04b5  MOV word ptr [BP + -0x10],AX
  006f:04b8  MOV word ptr [BP + -0xe],ES
  006f:04bb  LES BX,[BP + -0x4]
  006f:04be  LES AX,ES:[BX + 0xc]
  006f:04c2  MOV word ptr [BP + -0x14],AX
  006f:04c5  MOV word ptr [BP + -0x12],ES
  006f:04c8  LES BX,[BP + 0x4]
  006f:04cb  MOV AX,word ptr ES:[BX]
  006f:04ce  INC AX
  006f:04cf  MOV word ptr [BP + -0x16],AX
  006f:04d2  LES BX,[BP + -0x4]
  006f:04d5  CMP word ptr ES:[BX + 0x12],AX
  006f:04d9  JA 0x006f:04de
  006f:04db  JMP 0x006f:0568
  006f:04de  MOV AL,0x0
  006f:04e0  MOV byte ptr [BP + -0x1d],AL
  006f:04e3  MOV byte ptr [BP + -0x1e],AL
  006f:04e6  CMP byte ptr [BP + -0x1e],0x0
  006f:04ea  JNZ 0x006f:0562
  006f:04ec  CMP byte ptr [BP + -0x1d],0x0
  006f:04f0  JNZ 0x006f:0562
  006f:04f2  LES BX,[BP + -0x4]
  006f:04f5  MOV AX,word ptr ES:[BX + 0x12]
  006f:04f9  MOV CX,word ptr [BP + -0x16]
  006f:04fc  SUB AX,CX
  006f:04fe  MOV word ptr [BP + -0x1a],AX
  006f:0501  LES BX,[BP + 0x4]
  006f:0504  PUSH AX
  006f:0505  MOV AL,byte ptr ES:[BX + 0x2]
  006f:0509  LES BX,[BP + -0x8]
  006f:050c  MOV SI,CX
  006f:050e  LEA DI,[BX + SI]
  006f:0510  POP CX
  006f:0511  CLD
  006f:0512  MOV DX,CX
  006f:0514  JCXZ 0x006f:051c
  006f:0516  SCASB.REPNE ES:DI
  006f:0518  JNZ 0x006f:0512
  006f:051a  SUB DX,CX
  006f:051c  DEC DX
  006f:051d  MOV word ptr [BP + -0x18],DX
  006f:0520  CMP DX,-0x1
  006f:0523  JNZ 0x006f:052b
  006f:0525  MOV byte ptr [BP + -0x1e],0xff
  006f:0529  JMP 0x006f:0550
  006f:052b  MOV AX,word ptr [BP + -0x16]
  006f:052e  ADD AX,word ptr [BP + -0x18]
  006f:0531  MOV word ptr [BP + -0x16],AX
  006f:0534  SHL AX,0x1
  006f:0536  LES BX,[BP + 0x4]
  006f:0539  MOV CX,word ptr ES:[BX + 0x3]
  006f:053d  MOV SI,AX
  006f:053f  LES BX,[BP + -0xc]
  006f:0542  CMP CX,word ptr ES:[BX + SI]
  006f:0545  JNZ 0x006f:054d
  006f:0547  MOV byte ptr [BP + -0x1d],0xff
  006f:054b  JMP 0x006f:0550
  006f:054d  INC word ptr [BP + -0x16]
  006f:0550  LES BX,[BP + -0x4]
  006f:0553  MOV AX,word ptr ES:[BX + 0x12]
  006f:0557  CMP AX,word ptr [BP + -0x16]
  006f:055a  JA 0x006f:04e6
  006f:055c  MOV byte ptr [BP + -0x1e],0xff
  006f:0560  JMP 0x006f:04e6
  006f:0562  CMP byte ptr [BP + -0x1d],0x0
  006f:0566  JNZ 0x006f:056d
  006f:0568  MOV AX,0xfe93
  006f:056b  JMP 0x006f:05a3
  006f:056d  MOV AX,word ptr [BP + -0x16]
  006f:0570  LES BX,[BP + 0x4]
  006f:0573  MOV word ptr ES:[BX],AX
  006f:0576  PUSH BX
  006f:0577  PUSH ES
  006f:0578  LES BX,[BP + -0x10]
  006f:057b  MOV SI,AX
  006f:057d  MOV CL,byte ptr ES:[BX + SI]
  006f:0580  POP DI
  006f:0581  POP BX
  006f:0582  MOV DI,ES
  006f:0584  MOV byte ptr ES:[BX + 0x9],CL
  006f:0588  SHL SI,0x1
  006f:058a  SHL SI,0x1
  006f:058c  PUSH BX
  006f:058d  LES BX,[BP + -0x14]
  006f:0590  LES AX,ES:[BX + SI]
  006f:0593  POP BX
  006f:0594  PUSH ES
  006f:0595  MOV DI,ES
  006f:0597  MOV word ptr ES:[BX + 0x5],AX
  006f:059b  POP DX
  006f:059c  MOV word ptr ES:[BX + 0x7],DX
  006f:05a0  MOV AX,0x2
  006f:05a3  MOV SP,BP
  006f:05a5  POP BP
  006f:05a6  RET 0x8

FUN_006f_05a9:
  006f:05a9  PUSH BP
  006f:05aa  MOV BP,SP
  006f:05ac  LES BX,[BP + 0x4]
  006f:05af  TEST word ptr ES:[BX + 0x7],0x8
  006f:05b5  JZ 0x006f:05bb
  006f:05b7  MOV AL,0xff
  006f:05b9  JMP 0x006f:05bd
  006f:05bb  MOV AL,0x0
  006f:05bd  POP BP
  006f:05be  RET 0x4

FUN_006f_05c1:
  006f:05c1  PUSH BP
  006f:05c2  MOV BP,SP
  006f:05c4  CMP byte ptr [BP + 0x8],0x0
  006f:05c8  JNZ 0x006f:05d5
  006f:05ca  LES BX,[BP + 0xa]
  006f:05cd  MOV AL,0xff
  006f:05cf  CMP byte ptr ES:[BX + 0x1],AL
  006f:05d3  JMP 0x006f:05e5
  006f:05d5  LES BX,[BP + 0xa]
  006f:05d8  CMP byte ptr ES:[BX + 0x4],0x0
  006f:05dd  JNZ 0x006f:05e9
  006f:05df  MOV AL,0xff
  006f:05e1  CMP byte ptr ES:[BX + 0x2],AL
  006f:05e5  JNZ 0x006f:0620
  006f:05e7  JMP 0x006f:0622
  006f:05e9  LES BX,[BP + 0xa]
  006f:05ec  MOV AL,0xff
  006f:05ee  CMP byte ptr ES:[BX + 0x4],AL
  006f:05f2  JNZ 0x006f:0620
  006f:05f4  CMP byte ptr ES:[BX + 0x2],AL
  006f:05f8  JNZ 0x006f:0606
  006f:05fa  LES BX,[BP + 0x4]
  006f:05fd  PUSH ES
  006f:05fe  PUSH BX
  006f:05ff  CALL 0x006f:05a9
  006f:0602  CMP AL,0xff
  006f:0604  JZ 0x006f:061c
  006f:0606  LES BX,[BP + 0xa]
  006f:0609  CMP byte ptr ES:[BX + 0x2],0x0
  006f:060e  JNZ 0x006f:0620
  006f:0610  LES BX,[BP + 0x4]
  006f:0613  PUSH ES
  006f:0614  PUSH BX
  006f:0615  CALL 0x006f:05a9
  006f:0618  OR AL,AL
  006f:061a  JNZ 0x006f:0620
  006f:061c  MOV AL,0xff
  006f:061e  JMP 0x006f:0622
  006f:0620  MOV AL,0x0
  006f:0622  POP BP
  006f:0623  RET 0xa

FUN_006f_0626:
  006f:0626  PUSH BP
  006f:0627  MOV BP,SP
  006f:0629  SUB SP,0x6
  006f:062c  LES AX,[BP + 0xc]
  006f:062f  MOV DI,ES
  006f:0631  OR DI,AX
  006f:0633  JZ 0x006f:0643
  006f:0635  MOV BX,AX
  006f:0637  MOV AX,word ptr ES:[BX + 0x6]
  006f:063b  LES BX,[BP + 0x4]
  006f:063e  MOV word ptr ES:[BX],AX
  006f:0641  JMP 0x006f:064b
  006f:0643  LES BX,[BP + 0x4]
  006f:0646  MOV word ptr ES:[BX],0x0
  006f:064b  LES BX,[BP + 0x8]
  006f:064e  PUSH ES
  006f:064f  PUSH BX
  006f:0650  MOV AX,0x0
  006f:0653  MOV DX,AX
  006f:0655  PUSH DX
  006f:0656  PUSH AX
  006f:0657  MOV AL,0x2
  006f:0659  PUSH AX
  006f:065a  MOV AL,0xff
  006f:065c  PUSH AX
  006f:065d  CALLF 0x0130:0002
  006f:0662  MOV word ptr [BP + -0x4],BX
  006f:0665  MOV word ptr [BP + -0x2],ES
  006f:0668  LES AX,[BP + -0x4]
  006f:066b  MOV DI,ES
  006f:066d  OR DI,AX
  006f:066f  JZ 0x006f:0683
  006f:0671  LES BX,[BP + 0x4]
  006f:0674  INC word ptr ES:[BX]
  006f:0677  LES BX,[BP + 0x8]
  006f:067a  PUSH ES
  006f:067b  PUSH BX
  006f:067c  LES BX,[BP + -0x4]
  006f:067f  PUSH ES
  006f:0680  PUSH BX
  006f:0681  JMP 0x006f:0657
  006f:0683  MOV AX,0x2
  006f:0686  MOV SP,BP
  006f:0688  POP BP
  006f:0689  RET 0xc

FUN_006f_068c:
  006f:068c  PUSH BP
  006f:068d  MOV BP,SP
  006f:068f  SUB SP,0x36
  006f:0692  LES BX,[BP + 0xc]
  006f:0695  LES BX,ES:[BX + 0x74]
  006f:0699  PUSH ES
  006f:069a  PUSH BX
  006f:069b  LES BX,[BP + 0xc]
  006f:069e  LES BX,ES:[BX + 0x88]
  006f:06a3  PUSH ES
  006f:06a4  PUSH BX
  006f:06a5  LES BX,[BP + 0x8]
  006f:06a8  PUSH word ptr ES:[BX + 0x15]
  006f:06ac  CALLF 0x00cb:0002
  006f:06b1  PUSH ES
  006f:06b2  LES SI,[BP + 0x8]
  006f:06b5  MOV word ptr ES:[SI + 0x22],BX
  006f:06b9  POP DX
  006f:06ba  MOV word ptr ES:[SI + 0x24],DX
  006f:06be  LES BX,[BP + 0xc]
  006f:06c1  PUSH ES
  006f:06c2  PUSH BX
  006f:06c3  LES BX,[BP + 0x8]
  006f:06c6  PUSH word ptr ES:[BX + 0x15]
  006f:06ca  CALLF 0x00fa:0002
  006f:06cf  MOV word ptr [BP + -0xe],BX
  006f:06d2  MOV word ptr [BP + -0xc],ES
  006f:06d5  PUSH ES
  006f:06d6  PUSH BX
  006f:06d7  MOV AX,word ptr ES:[BX + 0x4]
  006f:06db  MOV CX,0x13
  006f:06de  MUL CX
  006f:06e0  ADD AX,0xc
  006f:06e3  PUSH AX
  006f:06e4  CALLF 0x01e2:0002
  006f:06e9  MOV word ptr [BP + -0x12],BX
  006f:06ec  MOV word ptr [BP + -0x10],ES
  006f:06ef  LES BX,[BP + 0x8]
  006f:06f2  LES AX,ES:[BX + 0x18]
  006f:06f6  MOV word ptr [BP + -0x28],AX
  006f:06f9  MOV word ptr [BP + -0x26],ES
  006f:06fc  LES BX,[BP + 0x8]
  006f:06ff  LES AX,ES:[BX + 0x2c]
  006f:0703  MOV word ptr [BP + -0x1e],AX
  006f:0706  MOV word ptr [BP + -0x1c],ES
  006f:0709  LES BX,[BP + -0xe]
  006f:070c  PUSH ES
  006f:070d  PUSH BX
  006f:070e  LES BX,[BP + -0x28]
  006f:0711  PUSH ES
  006f:0712  PUSH BX
  006f:0713  LEA AX,[BP + -0x2c]
  006f:0716  PUSH SS
  006f:0717  PUSH AX
  006f:0718  CALL 0x006f:0626
  006f:071b  MOV word ptr [BP + -0x34],AX
  006f:071e  CMP AX,-0x1
  006f:0721  JLE 0x006f:0734
  006f:0723  LES BX,[BP + 0x8]
  006f:0726  PUSH ES
  006f:0727  PUSH BX
  006f:0728  PUSH word ptr [BP + -0x2c]
  006f:072b  CALL 0x006f:0113
  006f:072e  MOV word ptr [BP + -0x34],AX
  006f:0731  CMP AX,-0x1
  006f:0734  JG 0x006f:0739
  006f:0736  JMP 0x006f:0978
  006f:0739  LES BX,[BP + 0x8]
  006f:073c  PUSH ES
  006f:073d  PUSH BX
  006f:073e  CALL 0x006f:00e3
  006f:0741  MOV word ptr [BP + -0x34],AX
  006f:0744  LES BX,[BP + 0x4]
  006f:0747  MOV word ptr ES:[BX],0x0
  006f:074c  LES BX,[BP + -0x28]
  006f:074f  PUSH ES
  006f:0750  PUSH BX
  006f:0751  MOV AX,0x0
  006f:0754  MOV DX,AX
  006f:0756  PUSH DX
  006f:0757  PUSH AX
  006f:0758  MOV AL,0x2
  006f:075a  PUSH AX
  006f:075b  MOV AL,0xff
  006f:075d  PUSH AX
  006f:075e  CALLF 0x0130:0002
  006f:0763  MOV word ptr [BP + -0x24],BX
  006f:0766  MOV word ptr [BP + -0x22],ES
  006f:0769  LES AX,[BP + -0x24]
  006f:076c  MOV DI,ES
  006f:076e  OR DI,AX
  006f:0770  JNZ 0x006f:0775
  006f:0772  JMP 0x006f:0835
  006f:0775  MOV BX,AX
  006f:0777  MOV CX,word ptr ES:[BX + 0x1]
  006f:077b  LES SI,[BP + 0x4]
  006f:077e  ADD word ptr ES:[SI],CX
  006f:0781  LES BX,[BP + -0x24]
  006f:0784  PUSH ES
  006f:0785  PUSH BX
  006f:0786  MOV AX,0xe
  006f:0789  PUSH AX
  006f:078a  CALLF 0x01e2:0002
  006f:078f  MOV word ptr [BP + -0x30],BX
  006f:0792  MOV word ptr [BP + -0x2e],ES
  006f:0795  MOV AX,0xffff
  006f:0798  MOV word ptr [BP + -0xa],AX
  006f:079b  LES SI,[BP + -0x24]
  006f:079e  MOV CL,byte ptr ES:[SI + 0x4]
  006f:07a2  MOV byte ptr [BP + -0x8],CL
  006f:07a5  MOV byte ptr [BP + -0x1],0x1
  006f:07a9  MOV word ptr [BP + -0x5],SI
  006f:07ac  MOV word ptr [BP + -0x3],ES
  006f:07af  MOV byte ptr [BP + -0x36],0x0
  006f:07b3  LES BX,[BP + -0x30]
  006f:07b6  MOV AX,word ptr ES:[BX + 0x4]
  006f:07ba  MOV CX,word ptr ES:[BX + 0x6]
  006f:07be  MUL CX
  006f:07c0  SHL AX,0x1
  006f:07c2  MOV SI,AX
  006f:07c4  MOV DX,word ptr ES:[BX + SI + 0x8]
  006f:07c8  MOV word ptr [BP + -0x20],DX
  006f:07cb  MOV DI,0xffff
  006f:07ce  CMP DX,DI
  006f:07d0  JZ 0x006f:0803
  006f:07d2  LES AX,[BP + -0x1e]
  006f:07d5  MOV BX,ES
  006f:07d7  OR BX,AX
  006f:07d9  JZ 0x006f:0803
  006f:07db  SHL DX,0x1
  006f:07dd  MOV BX,AX
  006f:07df  XCHG DX,SI
  006f:07e1  MOV AX,word ptr ES:[BX + SI]
  006f:07e4  CMP AX,DI
  006f:07e6  MOV BL,0xff
  006f:07e8  JZ 0x006f:07eb
  006f:07ea  INC BX
  006f:07eb  MOV byte ptr [BP + -0x36],BL
  006f:07ee  XCHG AX,CX
  006f:07ef  LES BX,[BP + -0x30]
  006f:07f2  MUL word ptr ES:[BX + 0x4]
  006f:07f6  SHL AX,0x1
  006f:07f8  MOV SI,AX
  006f:07fa  MOV word ptr ES:[BX + SI + 0x8],CX
  006f:07fe  MOV word ptr [BP + -0x7],CX
  006f:0801  JMP 0x006f:0809
  006f:0803  MOV AX,word ptr [BP + -0x20]
  006f:0806  MOV word ptr [BP + -0x7],AX
  006f:0809  MOV AL,byte ptr [BP + -0x36]
  006f:080c  RCR AL,0x1
  006f:080e  JC 0x006f:0828
  006f:0810  LES BX,[BP + 0x8]
  006f:0813  PUSH ES
  006f:0814  PUSH BX
  006f:0815  LEA AX,[BP + -0xa]
  006f:0818  PUSH SS
  006f:0819  PUSH AX
  006f:081a  CALL 0x006f:02bf
  006f:081d  MOV word ptr [BP + -0x34],AX
  006f:0820  CMP AX,-0x1
  006f:0823  JG 0x006f:0828
  006f:0825  JMP 0x006f:0978
  006f:0828  LES BX,[BP + -0x28]
  006f:082b  PUSH ES
  006f:082c  PUSH BX
  006f:082d  LES BX,[BP + -0x24]
  006f:0830  PUSH ES
  006f:0831  PUSH BX
  006f:0832  JMP 0x006f:0758
  006f:0835  MOV word ptr [BP + -0x2a],0x0
  006f:083a  LES BX,[BP + -0xe]
  006f:083d  MOV AX,word ptr [BP + -0x2a]
  006f:0840  CMP word ptr ES:[BX + 0x6],AX
  006f:0844  JNZ 0x006f:0849
  006f:0846  JMP 0x006f:0975
  006f:0849  LES BX,[BP + 0x8]
  006f:084c  LES BX,ES:[BX + 0x22]
  006f:0850  PUSH ES
  006f:0851  PUSH BX
  006f:0852  MOV CX,0x3
  006f:0855  MUL CX
  006f:0857  MOV SI,AX
  006f:0859  LES BX,[BP + -0x12]
  006f:085c  PUSH word ptr ES:[BX + SI]
  006f:085f  CALLF 0x01e2:0002
  006f:0864  MOV word ptr [BP + -0x16],BX
  006f:0867  MOV word ptr [BP + -0x14],ES
  006f:086a  MOV word ptr [BP + -0xa],0xffff
  006f:086f  MOV AX,word ptr [BP + -0x2a]
  006f:0872  MOV CX,0x3
  006f:0875  MUL CX
  006f:0877  LES BX,[BP + -0x12]
  006f:087a  MOV SI,AX
  006f:087c  MOV AL,byte ptr ES:[BX + SI + 0x2]
  006f:0880  MOV byte ptr [BP + -0x8],AL
  006f:0883  LES BX,[BP + -0x16]
  006f:0886  MOV AX,word ptr ES:[BX + 0x8]
  006f:088a  MUL word ptr ES:[BX + 0xa]
  006f:088e  SHL AX,0x1
  006f:0890  MOV SI,AX
  006f:0892  MOV AX,word ptr ES:[BX + SI + 0xc]
  006f:0896  MOV word ptr [BP + -0x7],AX
  006f:0899  LES BX,[BP + 0x8]
  006f:089c  PUSH ES
  006f:089d  PUSH BX
  006f:089e  LEA AX,[BP + -0xa]
  006f:08a1  PUSH SS
  006f:08a2  PUSH AX
  006f:08a3  CALL 0x006f:046f
  006f:08a6  MOV word ptr [BP + -0x32],AX
  006f:08a9  CMP AX,-0x1
  006f:08ac  JG 0x006f:08e2
  006f:08ae  MOV byte ptr [BP + -0x1],0x4
  006f:08b2  MOV AX,word ptr [BP + -0x2a]
  006f:08b5  MOV CX,0x3
  006f:08b8  MUL CX
  006f:08ba  LES BX,[BP + -0x12]
  006f:08bd  MOV SI,AX
  006f:08bf  LEA AX,[BX + SI]
  006f:08c1  MOV word ptr [BP + -0x5],AX
  006f:08c4  MOV word ptr [BP + -0x3],ES
  006f:08c7  LES BX,[BP + 0x8]
  006f:08ca  PUSH ES
  006f:08cb  PUSH BX
  006f:08cc  LEA AX,[BP + -0xa]
  006f:08cf  PUSH SS
  006f:08d0  PUSH AX
  006f:08d1  CALL 0x006f:02bf
  006f:08d4  MOV word ptr [BP + -0x34],AX
  006f:08d7  CMP AX,-0x1
  006f:08da  JLE 0x006f:08df
  006f:08dc  JMP 0x006f:096f
  006f:08df  JMP 0x006f:0978
  006f:08e2  LES BX,[BP + 0x8]
  006f:08e5  PUSH ES
  006f:08e6  PUSH BX
  006f:08e7  PUSH word ptr [BP + -0x1]
  006f:08ea  LES BX,[BP + -0x5]
  006f:08ed  PUSH ES
  006f:08ee  PUSH BX
  006f:08ef  CALL 0x006f:05c1
  006f:08f2  MOV byte ptr [BP + -0x35],AL
  006f:08f5  CMP AL,0xff
  006f:08f7  JNZ 0x006f:08ff
  006f:08f9  MOV byte ptr [BP + -0x1],0x2
  006f:08fd  JMP 0x006f:0918
  006f:08ff  MOV CL,0x3
  006f:0901  MOV byte ptr [BP + -0x1],CL
  006f:0904  MOV CH,0x0
  006f:0906  MOV AX,word ptr [BP + -0x2a]
  006f:0909  MUL CX
  006f:090b  LES BX,[BP + -0x12]
  006f:090e  MOV SI,AX
  006f:0910  LEA AX,[BX + SI]
  006f:0912  MOV word ptr [BP + -0x5],AX
  006f:0915  MOV word ptr [BP + -0x3],ES
  006f:0918  LES BX,[BP + 0x8]
  006f:091b  PUSH ES
  006f:091c  PUSH BX
  006f:091d  LEA AX,[BP + -0xa]
  006f:0920  PUSH SS
  006f:0921  PUSH AX
  006f:0922  CALL 0x006f:0314
  006f:0925  MOV word ptr [BP + -0x34],AX
  006f:0928  CMP AX,-0x1
  006f:092b  JLE 0x006f:0978
  006f:092d  CMP byte ptr [BP + -0x35],0x0
  006f:0931  JNZ 0x006f:096f
  006f:0933  LES BX,[BP + 0x8]
  006f:0936  PUSH ES
  006f:0937  PUSH BX
  006f:0938  LEA AX,[BP + -0xa]
  006f:093b  PUSH SS
  006f:093c  PUSH AX
  006f:093d  CALL 0x006f:046f
  006f:0940  MOV word ptr [BP + -0x32],AX
  006f:0943  CMP word ptr [BP + -0x32],0x2
  006f:0947  JL 0x006f:096f
  006f:0949  MOV byte ptr [BP + -0x1],0x0
  006f:094d  MOV AX,0x0
  006f:0950  MOV DX,AX
  006f:0952  MOV word ptr [BP + -0x5],AX
  006f:0955  MOV word ptr [BP + -0x3],DX
  006f:0958  LES BX,[BP + 0x8]
  006f:095b  PUSH ES
  006f:095c  PUSH BX
  006f:095d  LEA AX,[BP + -0xa]
  006f:0960  PUSH SS
  006f:0961  PUSH AX
  006f:0962  CALL 0x006f:0314
  006f:0965  MOV word ptr [BP + -0x34],AX
  006f:0968  CMP AX,-0x1
  006f:096b  JG 0x006f:0933
  006f:096d  JMP 0x006f:0978
  006f:096f  INC word ptr [BP + -0x2a]
  006f:0972  JMP 0x006f:083a
  006f:0975  MOV AX,0x2
  006f:0978  MOV SP,BP
  006f:097a  POP BP
  006f:097b  RET 0xc

FUN_006f_097e:
  006f:097e  PUSH BP
  006f:097f  MOV BP,SP
  006f:0981  SUB SP,0x26
  006f:0984  LES BX,[BP + 0x4]
  006f:0987  LES AX,ES:[BX + 0x18]
  006f:098b  MOV word ptr [BP + -0x1c],AX
  006f:098e  MOV word ptr [BP + -0x1a],ES
  006f:0991  LES BX,[BP + 0x8]
  006f:0994  PUSH ES
  006f:0995  PUSH BX
  006f:0996  LES BX,[BP + 0x4]
  006f:0999  PUSH ES
  006f:099a  PUSH BX
  006f:099b  LEA AX,[BP + -0x1e]
  006f:099e  PUSH SS
  006f:099f  PUSH AX
  006f:09a0  CALL 0x006f:068c
  006f:09a3  MOV word ptr [BP + -0x26],AX
  006f:09a6  CMP AX,-0x1
  006f:09a9  JLE 0x006f:09d9
  006f:09ab  MOV AX,0x0
  006f:09ae  MOV word ptr [BP + -0x2],AX
  006f:09b1  MOV word ptr [BP + -0x24],AX
  006f:09b4  MOV word ptr [BP + -0xc],AX
  006f:09b7  LES BX,[BP + 0x4]
  006f:09ba  PUSH ES
  006f:09bb  PUSH BX
  006f:09bc  LEA AX,[BP + -0xc]
  006f:09bf  PUSH SS
  006f:09c0  PUSH AX
  006f:09c1  CALL 0x006f:03c7
  006f:09c4  MOV word ptr [BP + -0x26],AX
  006f:09c7  CMP word ptr [BP + -0x26],0x2
  006f:09cb  JGE 0x006f:09d0
  006f:09cd  JMP 0x006f:0a5a
  006f:09d0  CMP byte ptr [BP + -0x3],0x4
  006f:09d4  JBE 0x006f:09dc
  006f:09d6  MOV AX,0xfe6e
  006f:09d9  JMP 0x006f:0a96
  006f:09dc  LES AX,[BP + -0x7]
  006f:09df  MOV word ptr [BP + -0x10],AX
  006f:09e2  MOV word ptr [BP + -0xe],ES
  006f:09e5  MOV word ptr [BP + -0x14],AX
  006f:09e8  MOV word ptr [BP + -0x12],ES
  006f:09eb  LES BX,[BP + 0x4]
  006f:09ee  LES BX,ES:[BX + 0x22]
  006f:09f2  PUSH ES
  006f:09f3  PUSH BX
  006f:09f4  LES BX,[BP + -0x14]
  006f:09f7  PUSH word ptr ES:[BX]
  006f:09fa  CALLF 0x01e2:0002
  006f:09ff  MOV word ptr [BP + -0x18],BX
  006f:0a02  MOV word ptr [BP + -0x16],ES
  006f:0a05  MOV BL,byte ptr [BP + -0x3]
  006f:0a08  MOV BH,0x0
  006f:0a0a  SHL BX,0x1
  006f:0a0c  JMP word ptr CS:[BX + 0xa11]
  006f:0a1b  MOV AX,word ptr [BP + -0x2]
  006f:0a1e  JMP 0x006f:0a50
  006f:0a20  LES BX,[BP + 0x4]
  006f:0a23  CMP byte ptr ES:[BX + 0x1],0xff
  006f:0a28  JNZ 0x006f:0a53
  006f:0a2a  LES BX,[BP + -0x10]
  006f:0a2d  MOV AX,word ptr ES:[BX + 0x1]
  006f:0a31  ADD word ptr [BP + -0x2],AX
  006f:0a34  JMP 0x006f:0a53
  006f:0a36  LES BX,[BP + 0x4]
  006f:0a39  CMP byte ptr ES:[BX + 0x3],0xff
  006f:0a3e  JNZ 0x006f:0a53
  006f:0a40  MOV AX,word ptr [BP + -0x2]
  006f:0a43  ADD AX,0xe
  006f:0a46  LES BX,[BP + -0x18]
  006f:0a49  ADD AX,word ptr ES:[BX + 0x5]
  006f:0a4d  SUB AX,0x4
  006f:0a50  MOV word ptr [BP + -0x2],AX
  006f:0a53  MOV AX,word ptr [BP + -0x24]
  006f:0a56  INC AX
  006f:0a57  JMP 0x006f:09b1
  006f:0a5a  MOV AX,word ptr [BP + -0x2]
  006f:0a5d  LES BX,[BP + -0x1c]
  006f:0a60  ADD AX,word ptr ES:[BX + 0x6]
  006f:0a64  MOV word ptr [BP + -0x20],AX
  006f:0a67  MOV CX,word ptr [BP + -0x1e]
  006f:0a6a  ADD CX,word ptr ES:[BX + 0x1]
  006f:0a6e  PUSH CX
  006f:0a6f  PUSH ES
  006f:0a70  PUSH BX
  006f:0a71  CALLF 0x0164:0002
  006f:0a76  POP CX
  006f:0a77  ADD AX,CX
  006f:0a79  MOV word ptr [BP + -0x22],AX
  006f:0a7c  CMP word ptr [BP + -0x20],AX
  006f:0a7f  JNC 0x006f:0a86
  006f:0a81  MOV AX,0xfe9c
  006f:0a84  JMP 0x006f:0a96
  006f:0a86  MOV AX,word ptr [BP + -0x20]
  006f:0a89  SUB AX,word ptr [BP + -0x22]
  006f:0a8c  LES BX,[BP + 0x4]
  006f:0a8f  MOV word ptr ES:[BX + 0x20],AX
  006f:0a93  MOV AX,0x2
  006f:0a96  MOV SP,BP
  006f:0a98  POP BP
  006f:0a99  RET 0x8

FUN_006f_0a9c:
  006f:0a9c  PUSH BP
  006f:0a9d  MOV BP,SP
  006f:0a9f  SUB SP,0x12
  006f:0aa2  LES BX,[BP + 0xc]
  006f:0aa5  LES AX,ES:[BX + 0x1c]
  006f:0aa9  MOV word ptr [BP + -0x8],AX
  006f:0aac  MOV word ptr [BP + -0x6],ES
  006f:0aaf  LES BX,[BP + 0xc]
  006f:0ab2  LES BX,ES:[BX + 0x22]
  006f:0ab6  PUSH ES
  006f:0ab7  PUSH BX
  006f:0ab8  LES BX,[BP + 0x4]
  006f:0abb  PUSH word ptr ES:[BX]
  006f:0abe  CALLF 0x01e2:0002
  006f:0ac3  MOV word ptr [BP + -0x10],BX
  006f:0ac6  MOV word ptr [BP + -0xe],ES
  006f:0ac9  LES BX,[BP + -0x8]
  006f:0acc  PUSH ES
  006f:0acd  PUSH BX
  006f:0ace  MOV AX,0x0
  006f:0ad1  MOV DX,AX
  006f:0ad3  PUSH DX
  006f:0ad4  PUSH AX
  006f:0ad5  MOV AL,0x1
  006f:0ad7  PUSH AX
  006f:0ad8  MOV AL,0xff
  006f:0ada  PUSH AX
  006f:0adb  CALLF 0x0130:0002
  006f:0ae0  MOV word ptr [BP + -0xc],BX
  006f:0ae3  MOV word ptr [BP + -0xa],ES
  006f:0ae6  LES BX,[BP + -0x10]
  006f:0ae9  PUSH ES
  006f:0aea  PUSH BX
  006f:0aeb  MOV AX,0x4
  006f:0aee  PUSH AX
  006f:0aef  CALLF 0x01e2:0002
  006f:0af4  PUSH BX
  006f:0af5  PUSH ES
  006f:0af6  LES DI,[BP + 0x8]
  006f:0af9  PUSH ES
  006f:0afa  PUSH DI
  006f:0afb  MOV AX,0xe
  006f:0afe  PUSH AX
  006f:0aff  CALLF 0x01e2:0002
  006f:0b04  PUSH ES
  006f:0b05  LES SI,[BP + -0x10]
  006f:0b08  MOV CX,word ptr ES:[SI + 0x5]
  006f:0b0c  SUB CX,0x4
  006f:0b0f  MOV DI,BX
  006f:0b11  MOV SI,word ptr [BP + -0x14]
  006f:0b14  POP ES
  006f:0b15  PUSH DS
  006f:0b16  MOV DS,word ptr [BP + -0x16]
  006f:0b19  CLD
  006f:0b1a  MOVSB.REP ES:DI,SI
  006f:0b1c  POP DS
  006f:0b1d  POP CX
  006f:0b1e  POP CX
  006f:0b1f  LES BX,[BP + 0x8]
  006f:0b22  MOV byte ptr ES:[BX],0x1
  006f:0b26  LES SI,[BP + -0x10]
  006f:0b29  MOV AX,word ptr ES:[SI + 0x5]
  006f:0b2d  MOV CX,0xe
  006f:0b30  ADD AX,CX
  006f:0b32  MOV DX,0x4
  006f:0b35  SUB AX,DX
  006f:0b37  LES BX,[BP + 0x8]
  006f:0b3a  MOV word ptr ES:[BX + 0x1],AX
  006f:0b3e  MOV byte ptr ES:[BX + 0x3],0x2
  006f:0b43  PUSH ES
  006f:0b44  LES SI,[BP + 0x4]
  006f:0b47  MOV AL,byte ptr ES:[SI + 0x2]
  006f:0b4b  POP ES
  006f:0b4c  MOV byte ptr ES:[BX + 0x4],AL
  006f:0b50  MOV word ptr ES:[BX + 0x5],DX
  006f:0b54  MOV AX,0x0
  006f:0b57  MOV word ptr ES:[BX + 0x7],AX
  006f:0b5b  MOV byte ptr ES:[BX + 0x9],AL
  006f:0b5f  LES SI,[BP + -0xc]
  006f:0b62  MOV AX,word ptr ES:[SI + 0xa]
  006f:0b66  LES BX,[BP + -0x10]
  006f:0b69  ADD AX,word ptr ES:[BX]
  006f:0b6c  LES SI,[BP + 0x8]
  006f:0b6f  MOV word ptr ES:[SI + 0xa],AX
  006f:0b73  LES BX,[BP + -0xc]
  006f:0b76  MOV AX,word ptr ES:[BX + 0xc]
  006f:0b7a  LES BX,[BP + -0x10]
  006f:0b7d  ADD AX,word ptr ES:[BX + 0x2]
  006f:0b81  LES BX,[BP + 0x8]
  006f:0b84  MOV word ptr ES:[BX + 0xc],AX
  006f:0b88  PUSH ES
  006f:0b89  PUSH BX
  006f:0b8a  PUSH CX
  006f:0b8b  CALLF 0x01e2:0002
  006f:0b90  MOV word ptr [BP + -0x4],BX
  006f:0b93  MOV word ptr [BP + -0x2],ES
  006f:0b96  SUB word ptr ES:[BX + 0x1],0x4
  006f:0b9b  MOV AX,0x2
  006f:0b9e  MOV SP,BP
  006f:0ba0  POP BP
  006f:0ba1  RET 0x10

FUN_006f_0ba4:
  006f:0ba4  PUSH BP
  006f:0ba5  MOV BP,SP
  006f:0ba7  SUB SP,0x16
  006f:0baa  LES BX,[BP + 0x4]
  006f:0bad  LES AX,ES:[BX + 0x1c]
  006f:0bb1  MOV word ptr [BP + -0x10],AX
  006f:0bb4  MOV word ptr [BP + -0xe],ES
  006f:0bb7  LES BX,[BP + 0x4]
  006f:0bba  LES AX,ES:[BX + 0x26]
  006f:0bbe  MOV word ptr [BP + -0x8],AX
  006f:0bc1  MOV word ptr [BP + -0x6],ES
  006f:0bc4  LES BX,[BP + 0x4]
  006f:0bc7  MOV AX,word ptr ES:[BX + 0x15]
  006f:0bcb  MOV word ptr [BP + -0x16],AX
  006f:0bce  LES BX,[BP + -0x10]
  006f:0bd1  PUSH ES
  006f:0bd2  PUSH BX
  006f:0bd3  MOV AX,0x0
  006f:0bd6  MOV DX,AX
  006f:0bd8  PUSH DX
  006f:0bd9  PUSH AX
  006f:0bda  MOV AL,0x1
  006f:0bdc  PUSH AX
  006f:0bdd  MOV AL,0xff
  006f:0bdf  PUSH AX
  006f:0be0  CALLF 0x0130:0002
  006f:0be5  MOV word ptr [BP + -0x14],BX
  006f:0be8  MOV word ptr [BP + -0x12],ES
  006f:0beb  MOV AX,ES
  006f:0bed  OR AX,BX
  006f:0bef  JZ 0x006f:0c47
  006f:0bf1  LES BX,[BP + 0x8]
  006f:0bf4  PUSH ES
  006f:0bf5  PUSH BX
  006f:0bf6  PUSH word ptr [BP + -0x16]
  006f:0bf9  CALLF 0x00fa:0002
  006f:0bfe  MOV word ptr [BP + -0xc],BX
  006f:0c01  MOV word ptr [BP + -0xa],ES
  006f:0c04  MOV SI,word ptr [BP + -0x16]
  006f:0c07  SHL SI,0x1
  006f:0c09  SHL SI,0x1
  006f:0c0b  LES BX,[BP + -0x8]
  006f:0c0e  MOV AX,word ptr ES:[BX + SI]
  006f:0c11  LES DI,[BP + -0x14]
  006f:0c14  ADD AX,word ptr ES:[DI + 0xa]
  006f:0c18  MOV word ptr [BP + -0x2],AX
  006f:0c1b  PUSH ES
  006f:0c1c  LES BX,[BP + -0x8]
  006f:0c1f  MOV CX,word ptr ES:[BX + SI + 0x2]
  006f:0c23  POP ES
  006f:0c24  ADD CX,word ptr ES:[DI + 0xc]
  006f:0c28  MOV word ptr [BP + -0x4],CX
  006f:0c2b  LES BX,[BP + -0xc]
  006f:0c2e  SUB AX,word ptr ES:[BX + 0x8]
  006f:0c32  LES SI,[BP + -0x14]
  006f:0c35  MOV word ptr ES:[SI + 0xa],AX
  006f:0c39  LES BX,[BP + -0xc]
  006f:0c3c  SUB CX,word ptr ES:[BX + 0xa]
  006f:0c40  LES BX,[BP + -0x14]
  006f:0c43  MOV word ptr ES:[BX + 0xc],CX
  006f:0c47  MOV SP,BP
  006f:0c49  POP BP
  006f:0c4a  RET 0x8

FUN_006f_0c4d:
  006f:0c4d  PUSH BP
  006f:0c4e  MOV BP,SP
  006f:0c50  SUB SP,0x32
  006f:0c53  LES BX,[BP + 0x8]
  006f:0c56  LES AX,ES:[BX + 0x2]
  006f:0c5a  MOV word ptr [BP + -0x26],AX
  006f:0c5d  MOV word ptr [BP + -0x24],ES
  006f:0c60  LES BX,[BP + 0x4]
  006f:0c63  LES AX,ES:[BX + 0x18]
  006f:0c67  MOV word ptr [BP + -0x10],AX
  006f:0c6a  MOV word ptr [BP + -0xe],ES
  006f:0c6d  LES BX,[BP + 0x4]
  006f:0c70  LES BX,ES:[BX + 0x1c]
  006f:0c74  MOV word ptr [BP + -0x14],BX
  006f:0c77  MOV word ptr [BP + -0x12],ES
  006f:0c7a  MOV AX,word ptr ES:[BX + 0x6]
  006f:0c7e  MOV word ptr [BP + -0x20],AX
  006f:0c81  MOV DI,BX
  006f:0c83  PUSH ES
  006f:0c84  LES SI,[BP + -0x10]
  006f:0c87  MOV CX,0x12
  006f:0c8a  PUSH DS
  006f:0c8b  PUSH ES
  006f:0c8c  MOV ES,word ptr [BP + -0x34]
  006f:0c8f  POP DS
  006f:0c90  CLD
  006f:0c91  MOVSB.REP ES:DI,SI
  006f:0c93  POP DS
  006f:0c94  POP CX
  006f:0c95  MOV AX,word ptr [BP + -0x20]
  006f:0c98  LES BX,[BP + -0x14]
  006f:0c9b  MOV word ptr ES:[BX + 0x6],AX
  006f:0c9f  LES BX,[BP + -0x10]
  006f:0ca2  PUSH ES
  006f:0ca3  PUSH BX
  006f:0ca4  MOV AX,0x0
  006f:0ca7  MOV DX,AX
  006f:0ca9  PUSH DX
  006f:0caa  PUSH AX
  006f:0cab  MOV AL,0xff
  006f:0cad  PUSH AX
  006f:0cae  PUSH AX
  006f:0caf  CALLF 0x0130:0002
  006f:0cb4  MOV word ptr [BP + -0x8],BX
  006f:0cb7  MOV word ptr [BP + -0x6],ES
  006f:0cba  LES AX,[BP + -0x14]
  006f:0cbd  PUSH ES
  006f:0cbe  PUSH AX
  006f:0cbf  MOV BX,AX
  006f:0cc1  PUSH word ptr ES:[BX + 0x1]
  006f:0cc5  CALLF 0x01e2:0002
  006f:0cca  MOV word ptr [BP + -0xc],BX
  006f:0ccd  MOV word ptr [BP + -0xa],ES
  006f:0cd0  LES AX,[BP + -0x8]
  006f:0cd3  MOV DI,ES
  006f:0cd5  OR DI,AX
  006f:0cd7  JZ 0x006f:0d26
  006f:0cd9  MOV BX,AX
  006f:0cdb  CMP byte ptr ES:[BX + 0x3],0x2
  006f:0ce0  JZ 0x006f:0d0b
  006f:0ce2  MOV CX,word ptr ES:[BX + 0x1]
  006f:0ce6  MOV SI,AX
  006f:0ce8  PUSH ES
  006f:0ce9  LES DI,[BP + -0xc]
  006f:0cec  PUSH DS
  006f:0ced  MOV DS,word ptr [BP + -0x34]
  006f:0cf0  CLD
  006f:0cf1  MOVSB.REP ES:DI,SI
  006f:0cf3  POP DS
  006f:0cf4  POP CX
  006f:0cf5  LES AX,[BP + -0xc]
  006f:0cf8  PUSH ES
  006f:0cf9  PUSH AX
  006f:0cfa  MOV BX,AX
  006f:0cfc  PUSH word ptr ES:[BX + 0x1]
  006f:0d00  CALLF 0x01e2:0002
  006f:0d05  MOV word ptr [BP + -0xc],BX
  006f:0d08  MOV word ptr [BP + -0xa],ES
  006f:0d0b  LES BX,[BP + -0x10]
  006f:0d0e  PUSH ES
  006f:0d0f  PUSH BX
  006f:0d10  LES BX,[BP + -0x8]
  006f:0d13  PUSH ES
  006f:0d14  PUSH BX
  006f:0d15  MOV AL,0xff
  006f:0d17  PUSH AX
  006f:0d18  PUSH AX
  006f:0d19  CALLF 0x0130:0002
  006f:0d1e  MOV word ptr [BP + -0x8],BX
  006f:0d21  MOV word ptr [BP + -0x6],ES
  006f:0d24  JMP 0x006f:0cd0
  006f:0d26  LES BX,[BP + 0x8]
  006f:0d29  PUSH ES
  006f:0d2a  PUSH BX
  006f:0d2b  LES BX,[BP + 0x4]
  006f:0d2e  PUSH ES
  006f:0d2f  PUSH BX
  006f:0d30  CALL 0x006f:0ba4
  006f:0d33  MOV AX,0x0
  006f:0d36  MOV word ptr [BP + -0x22],AX
  006f:0d39  MOV word ptr [BP + -0x1e],AX
  006f:0d3c  LES BX,[BP + 0x4]
  006f:0d3f  PUSH ES
  006f:0d40  PUSH BX
  006f:0d41  LEA AX,[BP + -0x1e]
  006f:0d44  PUSH SS
  006f:0d45  PUSH AX
  006f:0d46  CALL 0x006f:03c7
  006f:0d49  MOV word ptr [BP + -0x2a],AX
  006f:0d4c  CMP word ptr [BP + -0x2a],0x2
  006f:0d50  JGE 0x006f:0d55
  006f:0d52  JMP 0x006f:0df3
  006f:0d55  MOV AL,byte ptr [BP + -0x15]
  006f:0d58  OR AL,AL
  006f:0d5a  JZ 0x006f:0d63
  006f:0d5c  LES CX,[BP + -0x19]
  006f:0d5f  MOV DI,ES
  006f:0d61  OR DI,CX
  006f:0d63  JNZ 0x006f:0d68
  006f:0d65  JMP 0x006f:0dec
  006f:0d68  MOV word ptr [BP + -0x8],CX
  006f:0d6b  MOV word ptr [BP + -0x6],ES
  006f:0d6e  MOV byte ptr [BP + -0x2b],AL
  006f:0d71  CMP AL,0x1
  006f:0d73  JNZ 0x006f:0d7f
  006f:0d75  LES BX,[BP + 0x4]
  006f:0d78  CMP byte ptr ES:[BX + 0x1],0xff
  006f:0d7d  JZ 0x006f:0d85
  006f:0d7f  CMP byte ptr [BP + -0x2b],0x2
  006f:0d83  JNZ 0x006f:0da6
  006f:0d85  LES SI,[BP + -0x8]
  006f:0d88  MOV CX,word ptr ES:[SI + 0x1]
  006f:0d8c  PUSH ES
  006f:0d8d  LES DI,[BP + -0xc]
  006f:0d90  PUSH DS
  006f:0d91  MOV DS,word ptr [BP + -0x34]
  006f:0d94  CLD
  006f:0d95  MOVSB.REP ES:DI,SI
  006f:0d97  POP DS
  006f:0d98  POP CX
  006f:0d99  LES BX,[BP + -0xc]
  006f:0d9c  MOV word ptr ES:[BX + 0x7],0x0
  006f:0da2  PUSH ES
  006f:0da3  PUSH BX
  006f:0da4  JMP 0x006f:0ddd
  006f:0da6  CMP byte ptr [BP + -0x2b],0x4
  006f:0daa  JNZ 0x006f:0db6
  006f:0dac  LES BX,[BP + 0x4]
  006f:0daf  CMP byte ptr ES:[BX + 0x3],0xff
  006f:0db4  JZ 0x006f:0dbc
  006f:0db6  CMP byte ptr [BP + -0x2b],0x3
  006f:0dba  JNZ 0x006f:0dec
  006f:0dbc  LES BX,[BP + 0x8]
  006f:0dbf  PUSH ES
  006f:0dc0  PUSH BX
  006f:0dc1  LES BX,[BP + 0x4]
  006f:0dc4  PUSH ES
  006f:0dc5  PUSH BX
  006f:0dc6  LES BX,[BP + -0xc]
  006f:0dc9  PUSH ES
  006f:0dca  PUSH BX
  006f:0dcb  LES BX,[BP + -0x8]
  006f:0dce  PUSH ES
  006f:0dcf  PUSH BX
  006f:0dd0  CALL 0x006f:0a9c
  006f:0dd3  MOV word ptr [BP + -0x2a],AX
  006f:0dd6  LES AX,[BP + -0xc]
  006f:0dd9  PUSH ES
  006f:0dda  PUSH AX
  006f:0ddb  MOV BX,AX
  006f:0ddd  PUSH word ptr ES:[BX + 0x1]
  006f:0de1  CALLF 0x01e2:0002
  006f:0de6  MOV word ptr [BP + -0xc],BX
  006f:0de9  MOV word ptr [BP + -0xa],ES
  006f:0dec  MOV AX,word ptr [BP + -0x22]
  006f:0def  INC AX
  006f:0df0  JMP 0x006f:0d36
  006f:0df3  LES BX,[BP + -0x14]
  006f:0df6  PUSH ES
  006f:0df7  PUSH BX
  006f:0df8  MOV AX,0x0
  006f:0dfb  MOV DX,AX
  006f:0dfd  PUSH DX
  006f:0dfe  PUSH AX
  006f:0dff  MOV AL,0x3
  006f:0e01  PUSH AX
  006f:0e02  MOV AL,0xff
  006f:0e04  PUSH AX
  006f:0e05  CALLF 0x0130:0002
  006f:0e0a  MOV word ptr [BP + -0xc],BX
  006f:0e0d  MOV word ptr [BP + -0xa],ES
  006f:0e10  MOV AL,byte ptr ES:[BX + 0x4]
  006f:0e14  MOV byte ptr [BP + -0x2c],AL
  006f:0e17  MOV byte ptr ES:[BX + 0x4],0x0
  006f:0e1c  LES BX,[BP + 0x8]
  006f:0e1f  PUSH ES
  006f:0e20  PUSH BX
  006f:0e21  LES AX,[BP + -0x14]
  006f:0e24  PUSH ES
  006f:0e25  PUSH AX
  006f:0e26  MOV BX,AX
  006f:0e28  LEA AX,[BX + 0x8]
  006f:0e2b  PUSH ES
  006f:0e2c  PUSH AX
  006f:0e2d  CALLF 0x016e:0002
  006f:0e32  MOV word ptr [BP + -0x2a],AX
  006f:0e35  MOV AL,byte ptr [BP + -0x2c]
  006f:0e38  LES BX,[BP + -0xc]
  006f:0e3b  MOV byte ptr ES:[BX + 0x4],AL
  006f:0e3f  LES BX,[BP + 0x8]
  006f:0e42  PUSH ES
  006f:0e43  PUSH BX
  006f:0e44  LES BX,[BP + -0x14]
  006f:0e47  PUSH word ptr ES:[BX + 0x8]
  006f:0e4b  PUSH word ptr ES:[BX + 0xa]
  006f:0e4f  PUSH word ptr ES:[BX + 0xc]
  006f:0e53  PUSH word ptr ES:[BX + 0xe]
  006f:0e57  CALLF 0x0180:004e
  006f:0e5c  MOV word ptr [BP + -0x2a],AX
  006f:0e5f  CMP AX,-0x1
  006f:0e62  JG 0x006f:0ed3
  006f:0e64  LES BX,[BP + -0x26]
  006f:0e67  LES BX,ES:[BX + 0x6a]
  006f:0e6b  PUSH ES
  006f:0e6c  PUSH BX
  006f:0e6d  CALLF 0x01e4:002e
  006f:0e72  LES BX,[BP + -0x26]
  006f:0e75  LES BX,ES:[BX + 0x6a]
  006f:0e79  PUSH ES
  006f:0e7a  PUSH BX
  006f:0e7b  MOV AX,0x48
  006f:0e7e  PUSH DS
  006f:0e7f  PUSH AX
  006f:0e80  MOV AX,0x31
  006f:0e83  PUSH AX
  006f:0e84  CALLF 0x01e4:0002
  006f:0e89  LES BX,[BP + -0x10]
  006f:0e8c  MOV AX,word ptr ES:[BX + 0x3]
  006f:0e90  MOV DX,0x0
  006f:0e93  PUSH DX
  006f:0e94  PUSH AX
  006f:0e95  MOV AL,0xa
  006f:0e97  PUSH AX
  006f:0e98  MOV AL,0x20
  006f:0e9a  PUSH AX
  006f:0e9b  MOV AL,0x5
  006f:0e9d  PUSH AX
  006f:0e9e  LEA AX,[BP + -0x31]
  006f:0ea1  PUSH SS
  006f:0ea2  PUSH AX
  006f:0ea3  CALLF 0x01e6:011f
  006f:0ea8  MOV word ptr [BP + -0x28],AX
  006f:0eab  MOV byte ptr [BP + -0x32],0x21
  006f:0eaf  LES BX,[BP + -0x26]
  006f:0eb2  LES BX,ES:[BX + 0x6a]
  006f:0eb6  PUSH ES
  006f:0eb7  PUSH BX
  006f:0eb8  LEA AX,[BP + -0x32]
  006f:0ebb  PUSH SS
  006f:0ebc  PUSH AX
  006f:0ebd  MOV AX,0x6
  006f:0ec0  PUSH AX
  006f:0ec1  CALLF 0x01e4:0002
  006f:0ec6  LES BX,[BP + 0x8]
  006f:0ec9  PUSH ES
  006f:0eca  PUSH BX
  006f:0ecb  LES BX,[BP + -0x14]
  006f:0ece  PUSH ES
  006f:0ecf  PUSH BX
  006f:0ed0  CALL 0x006f:0edc
  006f:0ed3  MOV AX,word ptr [BP + -0x2a]
  006f:0ed6  MOV SP,BP
  006f:0ed8  POP BP
  006f:0ed9  RET 0x8

FUN_006f_0edc:
  006f:0edc  PUSH BP
  006f:0edd  MOV BP,SP
  006f:0edf  SUB SP,0x8
  006f:0ee2  LES BX,[BP + 0x8]
  006f:0ee5  LES AX,ES:[BX + 0x2]
  006f:0ee9  MOV word ptr [BP + -0x4],AX
  006f:0eec  MOV word ptr [BP + -0x2],ES
  006f:0eef  LES BX,[BP + 0x4]
  006f:0ef2  CMP word ptr ES:[BX + 0x8],0x0
  006f:0ef7  JGE 0x006f:0f00
  006f:0ef9  MOV word ptr [BP + -0x6],0x0
  006f:0efe  JMP 0x006f:0f1a
  006f:0f00  LES BX,[BP + -0x4]
  006f:0f03  MOV AX,word ptr ES:[BX + 0x5c]
  006f:0f07  LES SI,[BP + 0x4]
  006f:0f0a  CMP word ptr ES:[SI + 0x8],AX
  006f:0f0e  JG 0x006f:0f17
  006f:0f10  LES BX,[BP + 0x4]
  006f:0f13  MOV AX,word ptr ES:[BX + 0x8]
  006f:0f17  MOV word ptr [BP + -0x6],AX
  006f:0f1a  LES BX,[BP + 0x4]
  006f:0f1d  CMP word ptr ES:[BX + 0xa],0x0
  006f:0f22  JGE 0x006f:0f2b
  006f:0f24  MOV word ptr [BP + -0x8],0x0
  006f:0f29  JMP 0x006f:0f45
  006f:0f2b  LES BX,[BP + -0x4]
  006f:0f2e  MOV AX,word ptr ES:[BX + 0x5a]
  006f:0f32  LES SI,[BP + 0x4]
  006f:0f35  CMP word ptr ES:[SI + 0xa],AX
  006f:0f39  JG 0x006f:0f42
  006f:0f3b  LES BX,[BP + 0x4]
  006f:0f3e  MOV AX,word ptr ES:[BX + 0xa]
  006f:0f42  MOV word ptr [BP + -0x8],AX
  006f:0f45  LES BX,[BP + 0x4]
  006f:0f48  MOV AX,word ptr ES:[BX + 0x8]
  006f:0f4c  ADD AX,word ptr ES:[BX + 0xe]
  006f:0f50  MOV CX,word ptr [BP + -0x6]
  006f:0f53  SUB AX,CX
  006f:0f55  MOV word ptr ES:[BX + 0xe],AX
  006f:0f59  MOV AX,word ptr ES:[BX + 0xa]
  006f:0f5d  ADD AX,word ptr ES:[BX + 0xc]
  006f:0f61  MOV DX,word ptr [BP + -0x8]
  006f:0f64  SUB AX,DX
  006f:0f66  MOV word ptr ES:[BX + 0xc],AX
  006f:0f6a  MOV word ptr ES:[BX + 0x8],CX
  006f:0f6e  MOV word ptr ES:[BX + 0xa],DX
  006f:0f72  MOV SP,BP
  006f:0f74  POP BP
  006f:0f75  RET 0x8

FUN_006f_0f78:
  006f:0f78  PUSH BP
  006f:0f79  MOV BP,SP
  006f:0f7b  SUB SP,0xc
  006f:0f7e  LES BX,[BP + 0x4]
  006f:0f81  MOV AX,word ptr ES:[BX + 0x6]
  006f:0f85  MOV word ptr [BP + -0x2],AX
  006f:0f88  MOV AX,word ptr ES:[BX + 0x4]
  006f:0f8c  MOV word ptr [BP + -0x4],AX
  006f:0f8f  MOV AX,word ptr ES:[BX + 0xe]
  006f:0f93  MOV word ptr [BP + -0x6],AX
  006f:0f96  MOV AX,word ptr ES:[BX + 0x10]
  006f:0f9a  MOV word ptr [BP + -0x8],AX
  006f:0f9d  MOV AX,word ptr ES:[BX + 0x12]
  006f:0fa1  MOV word ptr [BP + -0xa],AX
  006f:0fa4  PUSH ES
  006f:0fa5  PUSH BX
  006f:0fa6  CALLF 0x01b4:0002
  006f:0fab  MOV word ptr [BP + -0xc],AX
  006f:0fae  CMP AX,-0x1
  006f:0fb1  JLE 0x006f:0fcf
  006f:0fb3  LES BX,[BP + 0x4]
  006f:0fb6  PUSH ES
  006f:0fb7  PUSH BX
  006f:0fb8  PUSH word ptr [BP + -0x2]
  006f:0fbb  PUSH word ptr [BP + -0x4]
  006f:0fbe  PUSH word ptr [BP + -0x6]
  006f:0fc1  PUSH word ptr [BP + -0x8]
  006f:0fc4  PUSH word ptr [BP + -0xa]
  006f:0fc7  CALLF 0x01b2:0002
  006f:0fcc  MOV word ptr [BP + -0xc],AX
  006f:0fcf  MOV SP,BP
  006f:0fd1  POP BP
  006f:0fd2  RET 0x4

DEPRMU_27_FEB_84_0fd5:
  006f:0fd5  PUSH DS
  006f:0fd6  MOV DS,word ptr CS:[0x0]
  006f:0fdb  PUSH BP
  006f:0fdc  MOV BP,SP
  006f:0fde  SUB SP,0x10
  006f:0fe1  LES BX,[BP + 0x8]
  006f:0fe4  CMP word ptr ES:[BX + 0x13],0x0
  006f:0fe9  JNZ 0x006f:0ff1
  006f:0feb  MOV AX,0x2
  006f:0fee  JMP 0x006f:10e9
  006f:0ff1  LES BX,[BP + 0xc]
  006f:0ff4  LEA AX,[BX + 0x9c]
  006f:0ff8  MOV word ptr [BP + -0x4],AX
  006f:0ffb  MOV word ptr [BP + -0x2],ES
  006f:0ffe  PUSH ES
  006f:0fff  PUSH AX
  006f:1000  CALL 0x006f:0f78
  006f:1003  MOV word ptr [BP + -0xe],AX
  006f:1006  CMP AX,-0x1
  006f:1009  JLE 0x006f:0fee
  006f:100b  LES BX,[BP + -0x4]
  006f:100e  PUSH ES
  006f:100f  PUSH BX
  006f:1010  LEA AX,[BP + -0x8]
  006f:1013  PUSH SS
  006f:1014  PUSH AX
  006f:1015  CALLF 0x01c6:0002
  006f:101a  MOV word ptr [BP + -0xe],AX
  006f:101d  CMP AX,-0x1
  006f:1020  JLE 0x006f:0fee
  006f:1022  MOV AX,0x0
  006f:1025  MOV DX,AX
  006f:1027  LES BX,[BP + -0x8]
  006f:102a  MOV word ptr ES:[BX],AX
  006f:102d  MOV word ptr ES:[BX + 0x2],DX
  006f:1031  MOV word ptr ES:[BX + 0x4],AX
  006f:1035  MOV word ptr ES:[BX + 0x6],DX
  006f:1039  MOV word ptr ES:[BX + 0x8],AX
  006f:103d  MOV word ptr ES:[BX + 0xa],DX
  006f:1041  MOV word ptr ES:[BX + 0xc],AX
  006f:1045  MOV word ptr ES:[BX + 0xe],DX
  006f:1049  LES BX,[BP + 0x8]
  006f:104c  PUSH ES
  006f:104d  PUSH BX
  006f:104e  CALL 0x006f:0002
  006f:1051  MOV word ptr [BP + -0xe],AX
  006f:1054  CMP AX,-0x1
  006f:1057  JLE 0x006f:0fee
  006f:1059  LES BX,[BP + 0xc]
  006f:105c  PUSH ES
  006f:105d  PUSH BX
  006f:105e  LES BX,[BP + 0x8]
  006f:1061  PUSH ES
  006f:1062  PUSH BX
  006f:1063  MOV AL,0x2
  006f:1065  PUSH AX
  006f:1066  CALL 0x006f:10f0
  006f:1069  MOV word ptr [BP + -0xe],AX
  006f:106c  CMP AX,0x2
  006f:106f  JL 0x006f:1084
  006f:1071  LES BX,[BP + 0xc]
  006f:1074  PUSH ES
  006f:1075  PUSH BX
  006f:1076  LES BX,[BP + 0x8]
  006f:1079  PUSH ES
  006f:107a  PUSH BX
  006f:107b  MOV AL,0x5
  006f:107d  PUSH AX
  006f:107e  CALL 0x006f:10f0
  006f:1081  MOV word ptr [BP + -0xe],AX
  006f:1084  LES BX,[BP + 0xc]
  006f:1087  LES BX,ES:[BX + 0x2]
  006f:108b  MOV word ptr [BP + -0xc],BX
  006f:108e  MOV word ptr [BP + -0xa],ES
  006f:1091  CMP word ptr [BP + -0xe],-0x1
  006f:1095  JG 0x006f:10a7
  006f:1097  LES BX,ES:[BX + 0x6a]
  006f:109b  PUSH ES
  006f:109c  PUSH BX
  006f:109d  MOV AX,0x0
  006f:10a0  PUSH DS
  006f:10a1  PUSH AX
  006f:10a2  MOV AX,0x35
  006f:10a5  JMP 0x006f:10b8
  006f:10a7  LES BX,[BP + -0xc]
  006f:10aa  LES BX,ES:[BX + 0x6a]
  006f:10ae  PUSH ES
  006f:10af  PUSH BX
  006f:10b0  MOV AX,0x35
  006f:10b3  PUSH DS
  006f:10b4  PUSH AX
  006f:10b5  MOV AX,0x13
  006f:10b8  PUSH AX
  006f:10b9  CALLF 0x01e4:0002
  006f:10be  LES BX,[BP + -0x4]
  006f:10c1  PUSH ES
  006f:10c2  PUSH BX
  006f:10c3  CALL 0x006f:0f78
  006f:10c6  MOV word ptr [BP + -0x10],AX
  006f:10c9  CMP word ptr [BP + -0xe],0x2
  006f:10cd  JL 0x006f:10d2
  006f:10cf  MOV word ptr [BP + -0xe],AX
  006f:10d2  LES BX,[BP + 0x8]
  006f:10d5  PUSH ES
  006f:10d6  PUSH BX
  006f:10d7  CALL 0x006f:0089
  006f:10da  MOV word ptr [BP + -0x10],AX
  006f:10dd  CMP word ptr [BP + -0xe],0x2
  006f:10e1  JL 0x006f:10e6
  006f:10e3  MOV word ptr [BP + -0xe],AX
  006f:10e6  MOV AX,word ptr [BP + -0xe]
  006f:10e9  MOV SP,BP
  006f:10eb  POP BP
  006f:10ec  POP DS
  006f:10ed  RETF 0x8

FUN_006f_10f0:
  006f:10f0  PUSH BP
  006f:10f1  MOV BP,SP
  006f:10f3  SUB SP,0x26
  006f:10f6  LES BX,[BP + 0x6]
  006f:10f9  CMP word ptr ES:[BX + 0x13],0x0
  006f:10fe  JNZ 0x006f:1106
  006f:1100  MOV AX,0x2
  006f:1103  JMP 0x006f:12f7
  006f:1106  LES BX,[BP + 0x6]
  006f:1109  LES AX,ES:[BX + 0xd]
  006f:110d  MOV word ptr [BP + -0x1a],AX
  006f:1110  MOV word ptr [BP + -0x18],ES
  006f:1113  LES BX,[BP + 0xa]
  006f:1116  LEA AX,[BX + 0x9c]
  006f:111a  MOV word ptr [BP + -0x1e],AX
  006f:111d  MOV word ptr [BP + -0x1c],ES
  006f:1120  MOV AX,0x0
  006f:1123  MOV DX,AX
  006f:1125  PUSH DX
  006f:1126  PUSH AX
  006f:1127  LEA AX,[BP + -0xa]
  006f:112a  PUSH SS
  006f:112b  PUSH AX
  006f:112c  LES BX,[BP + 0xa]
  006f:112f  PUSH ES
  006f:1130  PUSH BX
  006f:1131  PUSH word ptr [BP + 0x4]
  006f:1134  CALLF 0x0136:0002
  006f:1139  MOV word ptr [BP + -0x4],BX
  006f:113c  MOV word ptr [BP + -0x2],ES
  006f:113f  MOV word ptr [BP + -0x24],0x2
  006f:1144  LES AX,[BP + -0x4]
  006f:1147  MOV DI,ES
  006f:1149  OR DI,AX
  006f:114b  JNZ 0x006f:1150
  006f:114d  JMP 0x006f:12c6
  006f:1150  CMP word ptr [BP + -0x24],0x2
  006f:1154  JGE 0x006f:1159
  006f:1156  JMP 0x006f:12c6
  006f:1159  MOV CX,0x0
  006f:115c  MOV DX,CX
  006f:115e  LES BX,[BP + 0x6]
  006f:1161  MOV word ptr ES:[BX + 0x1c],CX
  006f:1165  MOV word ptr ES:[BX + 0x1e],DX
  006f:1169  LES BX,[BP + -0x4]
  006f:116c  PUSH ES
  006f:116d  PUSH BX
  006f:116e  MOV AX,0x12
  006f:1171  PUSH AX
  006f:1172  CALLF 0x01e2:0002
  006f:1177  MOV word ptr [BP + -0xe],BX
  006f:117a  MOV word ptr [BP + -0xc],ES
  006f:117d  MOV AX,word ptr ES:[BX + 0xe]
  006f:1181  LES SI,[BP + 0x6]
  006f:1184  CMP word ptr ES:[SI + 0x13],AX
  006f:1188  JA 0x006f:118d
  006f:118a  JMP 0x006f:12a0
  006f:118d  CMP word ptr ES:[SI + 0x30],AX
  006f:1191  JNZ 0x006f:11a4
  006f:1193  LES BX,[BP + 0xa]
  006f:1196  PUSH ES
  006f:1197  PUSH BX
  006f:1198  LES BX,[BP + -0x4]
  006f:119b  PUSH ES
  006f:119c  PUSH BX
  006f:119d  CALLF 0x01a8:0002
  006f:11a2  OR AL,AL
  006f:11a4  JZ 0x006f:11a9
  006f:11a6  JMP 0x006f:12a0
  006f:11a9  LES BX,[BP + -0xe]
  006f:11ac  MOV AX,word ptr ES:[BX + 0xe]
  006f:11b0  LES BX,[BP + 0x6]
  006f:11b3  MOV word ptr ES:[BX + 0x15],AX
  006f:11b7  PUSH word ptr [BP + -0xa]
  006f:11ba  LES BX,[BP + 0xa]
  006f:11bd  PUSH ES
  006f:11be  PUSH BX
  006f:11bf  CALLF 0x0132:0002
  006f:11c4  MOV word ptr [BP + -0x16],BX
  006f:11c7  MOV word ptr [BP + -0x14],ES
  006f:11ca  LES AX,[BP + -0x4]
  006f:11cd  PUSH ES
  006f:11ce  LES BX,[BP + 0x6]
  006f:11d1  MOV word ptr ES:[BX + 0x18],AX
  006f:11d5  POP DX
  006f:11d6  MOV word ptr ES:[BX + 0x1a],DX
  006f:11da  LES BX,[BP + 0xa]
  006f:11dd  PUSH ES
  006f:11de  PUSH BX
  006f:11df  LES BX,[BP + 0x6]
  006f:11e2  PUSH ES
  006f:11e3  PUSH BX
  006f:11e4  CALL 0x006f:097e
  006f:11e7  MOV word ptr [BP + -0x24],AX
  006f:11ea  CMP AX,0x2
  006f:11ed  JL 0x006f:1214
  006f:11ef  LES BX,[BP + 0xa]
  006f:11f2  PUSH ES
  006f:11f3  PUSH BX
  006f:11f4  LES BX,[BP + 0x6]
  006f:11f7  PUSH word ptr ES:[BX + 0x20]
  006f:11fb  LEA AX,[BP + -0x12]
  006f:11fe  PUSH SS
  006f:11ff  PUSH AX
  006f:1200  LEA AX,[BX + 0x1c]
  006f:1203  PUSH ES
  006f:1204  PUSH AX
  006f:1205  LES BX,[BP + -0x4]
  006f:1208  PUSH word ptr ES:[BX + 0x3]
  006f:120c  CALLF 0x015e:06cf
  006f:1211  MOV word ptr [BP + -0x24],AX
  006f:1214  CMP word ptr [BP + -0x24],0x2
  006f:1218  JL 0x006f:122a
  006f:121a  LES BX,[BP + 0xa]
  006f:121d  PUSH ES
  006f:121e  PUSH BX
  006f:121f  LES BX,[BP + 0x6]
  006f:1222  PUSH ES
  006f:1223  PUSH BX
  006f:1224  CALL 0x006f:0c4d
  006f:1227  MOV word ptr [BP + -0x24],AX
  006f:122a  CMP word ptr [BP + -0x24],0x2
  006f:122e  JL 0x006f:1242
  006f:1230  LES BX,[BP + -0x1e]
  006f:1233  PUSH ES
  006f:1234  PUSH BX
  006f:1235  LEA AX,[BP + -0x22]
  006f:1238  PUSH SS
  006f:1239  PUSH AX
  006f:123a  CALLF 0x01c6:0002
  006f:123f  MOV word ptr [BP + -0x24],AX
  006f:1242  CMP word ptr [BP + -0x24],0x2
  006f:1246  JL 0x006f:12a0
  006f:1248  MOV AX,0x0
  006f:124b  MOV DX,AX
  006f:124d  LES BX,[BP + -0x22]
  006f:1250  MOV word ptr ES:[BX],AX
  006f:1253  MOV word ptr ES:[BX + 0x2],DX
  006f:1257  MOV word ptr ES:[BX + 0x4],AX
  006f:125b  MOV word ptr ES:[BX + 0x6],DX
  006f:125f  PUSH ES
  006f:1260  LES SI,[BP + 0x6]
  006f:1263  LES AX,ES:[SI + 0x1c]
  006f:1267  PUSH ES
  006f:1268  MOV ES,word ptr [BP + -0x28]
  006f:126b  MOV word ptr ES:[BX + 0x8],AX
  006f:126f  POP DX
  006f:1270  MOV word ptr ES:[BX + 0xa],DX
  006f:1274  LES AX,[BP + -0x12]
  006f:1277  PUSH ES
  006f:1278  MOV ES,word ptr [BP + -0x28]
  006f:127b  MOV word ptr ES:[BX + 0xc],AX
  006f:127f  POP DX
  006f:1280  MOV word ptr ES:[BX + 0xe],DX
  006f:1284  LES BX,[BP + 0xa]
  006f:1287  PUSH ES
  006f:1288  PUSH BX
  006f:1289  LES BX,[BP + -0x16]
  006f:128c  PUSH ES
  006f:128d  PUSH BX
  006f:128e  LES BX,[BP + 0x6]
  006f:1291  LES BX,ES:[BX + 0x18]
  006f:1295  PUSH ES
  006f:1296  PUSH BX
  006f:1297  CALLF 0x0160:00cb
  006f:129c  MOV word ptr [BP + -0x24],AX
  006f:129f  POP CX
  006f:12a0  CMP word ptr [BP + -0x24],0x2
  006f:12a4  JL 0x006f:12c3
  006f:12a6  LES BX,[BP + -0x4]
  006f:12a9  PUSH ES
  006f:12aa  PUSH BX
  006f:12ab  LEA AX,[BP + -0xa]
  006f:12ae  PUSH SS
  006f:12af  PUSH AX
  006f:12b0  LES BX,[BP + 0xa]
  006f:12b3  PUSH ES
  006f:12b4  PUSH BX
  006f:12b5  PUSH word ptr [BP + 0x4]
  006f:12b8  CALLF 0x0136:0002
  006f:12bd  MOV word ptr [BP + -0x4],BX
  006f:12c0  MOV word ptr [BP + -0x2],ES
  006f:12c3  JMP 0x006f:1144
  006f:12c6  LES BX,[BP + 0x6]
  006f:12c9  LES AX,ES:[BX + 0x1c]
  006f:12cd  MOV DI,ES
  006f:12cf  OR DI,AX
  006f:12d1  JZ 0x006f:12f4
  006f:12d3  CMP word ptr [BP + -0x24],-0x1
  006f:12d7  JG 0x006f:12f4
  006f:12d9  LES BX,[BP + 0xa]
  006f:12dc  PUSH ES
  006f:12dd  PUSH BX
  006f:12de  LES BX,[BP + -0x12]
  006f:12e1  PUSH ES
  006f:12e2  PUSH BX
  006f:12e3  LES BX,[BP + 0x6]
  006f:12e6  LES BX,ES:[BX + 0x1c]
  006f:12ea  PUSH ES
  006f:12eb  PUSH BX
  006f:12ec  CALLF 0x0160:00cb
  006f:12f1  MOV word ptr [BP + -0x26],AX
  006f:12f4  MOV AX,word ptr [BP + -0x24]
  006f:12f7  MOV SP,BP
  006f:12f9  POP BP
  006f:12fa  RET 0xa

FUN_006f_12fd:
  006f:12fd  PUSH BP
  006f:12fe  MOV BP,SP
  006f:1300  SUB SP,0x6
  006f:1303  LES BX,[BP + 0xa]
  006f:1306  PUSH ES
  006f:1307  PUSH BX
  006f:1308  LEA AX,[BP + -0x2]
  006f:130b  PUSH SS
  006f:130c  PUSH AX
  006f:130d  LES BX,[BP + 0x6]
  006f:1310  PUSH ES
  006f:1311  PUSH BX
  006f:1312  MOV AL,0x2
  006f:1314  PUSH AX
  006f:1315  CALLF 0x0136:0002
  006f:131a  MOV word ptr [BP + 0xa],BX
  006f:131d  MOV word ptr [BP + 0xc],ES
  006f:1320  MOV AX,ES
  006f:1322  OR AX,BX
  006f:1324  JNZ 0x006f:132d
  006f:1326  MOV BX,0x0
  006f:1329  MOV BX,ES
  006f:132b  JMP 0x006f:1352
  006f:132d  LES BX,[BP + 0xa]
  006f:1330  PUSH ES
  006f:1331  PUSH BX
  006f:1332  MOV AX,0x12
  006f:1335  PUSH AX
  006f:1336  CALLF 0x01e2:0002
  006f:133b  MOV word ptr [BP + -0x6],BX
  006f:133e  MOV word ptr [BP + -0x4],ES
  006f:1341  MOV AX,word ptr [BP + 0x4]
  006f:1344  CMP AX,-0x1
  006f:1347  JZ 0x006f:134f
  006f:1349  CMP word ptr ES:[BX + 0xe],AX
  006f:134d  JNZ 0x006f:1303
  006f:134f  LES BX,[BP + 0xa]
  006f:1352  MOV SP,BP
  006f:1354  POP BP
  006f:1355  RET 0xa

DEPRMU_27_FEB_84_1358:
  006f:1358  PUSH DS
  006f:1359  MOV DS,word ptr CS:[0x0]
  006f:135e  PUSH BP
  006f:135f  MOV BP,SP
  006f:1361  SUB SP,0xa
  006f:1364  MOV AX,0x0
  006f:1367  MOV DX,AX
  006f:1369  PUSH DX
  006f:136a  PUSH AX
  006f:136b  LEA AX,[BP + -0xa]
  006f:136e  PUSH SS
  006f:136f  PUSH AX
  006f:1370  LES BX,[BP + 0x8]
  006f:1373  PUSH ES
  006f:1374  PUSH BX
  006f:1375  MOV AL,0x2
  006f:1377  PUSH AX
  006f:1378  CALLF 0x0136:0002
  006f:137d  MOV word ptr [BP + -0x4],BX
  006f:1380  MOV word ptr [BP + -0x2],ES
  006f:1383  LES AX,[BP + -0x4]
  006f:1386  MOV DI,ES
  006f:1388  OR DI,AX
  006f:138a  JZ 0x006f:13ca
  006f:138c  PUSH ES
  006f:138d  PUSH AX
  006f:138e  MOV AX,0x0
  006f:1391  MOV DX,AX
  006f:1393  PUSH DX
  006f:1394  PUSH AX
  006f:1395  MOV AL,0x2
  006f:1397  PUSH AX
  006f:1398  MOV AL,0xff
  006f:139a  PUSH AX
  006f:139b  CALLF 0x0130:0002
  006f:13a0  MOV word ptr [BP + -0x8],BX
  006f:13a3  MOV word ptr [BP + -0x6],ES
  006f:13a6  LES AX,[BP + -0x8]
  006f:13a9  MOV DI,ES
  006f:13ab  OR DI,AX
  006f:13ad  JZ 0x006f:13c3
  006f:13af  MOV BX,AX
  006f:13b1  AND word ptr ES:[BX + 0x7],0xf7
  006f:13b7  LES BX,[BP + -0x4]
  006f:13ba  PUSH ES
  006f:13bb  PUSH BX
  006f:13bc  LES BX,[BP + -0x8]
  006f:13bf  PUSH ES
  006f:13c0  PUSH BX
  006f:13c1  JMP 0x006f:1395
  006f:13c3  LES BX,[BP + -0x4]
  006f:13c6  PUSH ES
  006f:13c7  PUSH BX
  006f:13c8  JMP 0x006f:136b
  006f:13ca  MOV SP,BP
  006f:13cc  POP BP
  006f:13cd  POP DS
  006f:13ce  RETF 0x4

DEPRMU_27_FEB_84_13d1:
  006f:13d1  PUSH DS
  006f:13d2  MOV DS,word ptr CS:[0x0]
  006f:13d7  PUSH BP
  006f:13d8  MOV BP,SP
  006f:13da  SUB SP,0x28
  006f:13dd  MOV AX,0x0
  006f:13e0  MOV DX,AX
  006f:13e2  PUSH DX
  006f:13e3  PUSH AX
  006f:13e4  LES BX,[BP + 0xa]
  006f:13e7  PUSH ES
  006f:13e8  PUSH BX
  006f:13e9  PUSH word ptr [BP + 0x8]
  006f:13ec  CALL 0x006f:12fd
  006f:13ef  MOV word ptr [BP + -0x18],BX
  006f:13f2  MOV word ptr [BP + -0x16],ES
  006f:13f5  LES AX,[BP + -0x18]
  006f:13f8  MOV DI,ES
  006f:13fa  OR DI,AX
  006f:13fc  JNZ 0x006f:1401
  006f:13fe  JMP 0x006f:156a
  006f:1401  PUSH ES
  006f:1402  PUSH AX
  006f:1403  MOV AX,0x0
  006f:1406  MOV DX,AX
  006f:1408  PUSH DX
  006f:1409  PUSH AX
  006f:140a  MOV AL,0x1
  006f:140c  PUSH AX
  006f:140d  MOV AL,0xff
  006f:140f  PUSH AX
  006f:1410  CALLF 0x0130:0002
  006f:1415  MOV word ptr [BP + -0x24],BX
  006f:1418  MOV word ptr [BP + -0x22],ES
  006f:141b  LES SI,[BP + 0xa]
  006f:141e  LES BX,ES:[SI + 0x74]
  006f:1422  PUSH ES
  006f:1423  PUSH BX
  006f:1424  LES BX,[BP + 0xa]
  006f:1427  LES BX,ES:[BX + 0x88]
  006f:142c  PUSH ES
  006f:142d  PUSH BX
  006f:142e  LES BX,[BP + -0x24]
  006f:1431  PUSH word ptr ES:[BX + 0xe]
  006f:1435  CALLF 0x00cb:0002
  006f:143a  MOV word ptr [BP + -0x4],BX
  006f:143d  MOV word ptr [BP + -0x2],ES
  006f:1440  LES BX,[BP + 0xa]
  006f:1443  PUSH ES
  006f:1444  PUSH BX
  006f:1445  LES BX,[BP + -0x24]
  006f:1448  PUSH word ptr ES:[BX + 0xe]
  006f:144c  CALLF 0x00fa:0002
  006f:1451  MOV word ptr [BP + -0x8],BX
  006f:1454  MOV word ptr [BP + -0x6],ES
  006f:1457  PUSH ES
  006f:1458  PUSH BX
  006f:1459  MOV AX,word ptr ES:[BX + 0x4]
  006f:145d  MOV CX,0x13
  006f:1460  MUL CX
  006f:1462  ADD AX,0xc
  006f:1465  PUSH AX
  006f:1466  CALLF 0x01e2:0002
  006f:146b  MOV word ptr [BP + -0x10],BX
  006f:146e  MOV word ptr [BP + -0xe],ES
  006f:1471  MOV word ptr [BP + -0x26],0x0
  006f:1476  LES BX,[BP + -0x8]
  006f:1479  MOV AX,word ptr [BP + -0x26]
  006f:147c  CMP word ptr ES:[BX + 0x6],AX
  006f:1480  JNZ 0x006f:1485
  006f:1482  JMP 0x006f:1562
  006f:1485  MOV CX,0x3
  006f:1488  MUL CX
  006f:148a  LES BX,[BP + -0x10]
  006f:148d  MOV SI,AX
  006f:148f  MOV DL,byte ptr ES:[BX + SI + 0x2]
  006f:1493  MOV DH,0x0
  006f:1495  MOV word ptr [BP + -0x28],DX
  006f:1498  LES BX,[BP + -0x4]
  006f:149b  PUSH ES
  006f:149c  PUSH BX
  006f:149d  LES BX,[BP + -0x10]
  006f:14a0  PUSH word ptr ES:[BX + SI]
  006f:14a3  CALLF 0x01e2:0002
  006f:14a8  MOV word ptr [BP + -0x14],BX
  006f:14ab  MOV word ptr [BP + -0x12],ES
  006f:14ae  LES BX,[BP + -0x18]
  006f:14b1  PUSH ES
  006f:14b2  PUSH BX
  006f:14b3  MOV AX,0x0
  006f:14b6  MOV DX,AX
  006f:14b8  PUSH DX
  006f:14b9  PUSH AX
  006f:14ba  MOV AL,0x2
  006f:14bc  PUSH AX
  006f:14bd  PUSH word ptr [BP + -0x28]
  006f:14c0  CALLF 0x0130:0002
  006f:14c5  MOV word ptr [BP + -0x1c],BX
  006f:14c8  MOV word ptr [BP + -0x1a],ES
  006f:14cb  LES AX,[BP + -0x1c]
  006f:14ce  MOV DI,ES
  006f:14d0  OR DI,AX
  006f:14d2  JNZ 0x006f:14d7
  006f:14d4  JMP 0x006f:155c
  006f:14d7  PUSH ES
  006f:14d8  PUSH AX
  006f:14d9  MOV AX,0xe
  006f:14dc  PUSH AX
  006f:14dd  CALLF 0x01e2:0002
  006f:14e2  MOV word ptr [BP + -0x20],BX
  006f:14e5  MOV word ptr [BP + -0x1e],ES
  006f:14e8  PUSH ES
  006f:14e9  LES SI,[BP + -0x14]
  006f:14ec  MOV AL,byte ptr ES:[SI + 0x7]
  006f:14f0  POP ES
  006f:14f1  CMP AL,byte ptr ES:[BX + 0x3]
  006f:14f5  JNZ 0x006f:1546
  006f:14f7  PUSH ES
  006f:14f8  LES SI,[BP + -0x14]
  006f:14fb  MOV AX,word ptr ES:[SI + 0xa]
  006f:14ff  POP ES
  006f:1500  CMP AX,word ptr ES:[BX + 0x6]
  006f:1504  JNZ 0x006f:1546
  006f:1506  PUSH ES
  006f:1507  LES SI,[BP + -0x14]
  006f:150a  MOV CX,word ptr ES:[SI + 0x8]
  006f:150e  POP ES
  006f:150f  CMP CX,word ptr ES:[BX + 0x4]
  006f:1513  JNZ 0x006f:1546
  006f:1515  MUL CX
  006f:1517  INC AX
  006f:1518  LEA SI,[BX + 0x8]
  006f:151b  PUSH ES
  006f:151c  LES DI,[BP + -0x14]
  006f:151f  LEA DI,[DI + 0xc]
  006f:1522  MOV CX,AX
  006f:1524  PUSH DS
  006f:1525  MOV DS,word ptr [BP + -0x2a]
  006f:1528  CLD
  006f:1529  MOV DX,CX
  006f:152b  JCXZ 0x006f:1533
  006f:152d  CMPSW.REPE ES:DI,SI
  006f:152f  JZ 0x006f:1529
  006f:1531  SUB DX,CX
  006f:1533  DEC DX
  006f:1534  POP DS
  006f:1535  CMP DX,-0x1
  006f:1538  POP CX
  006f:1539  JNZ 0x006f:1546
  006f:153b  LES BX,[BP + -0x1c]
  006f:153e  OR word ptr ES:[BX + 0x7],0x8
  006f:1544  JMP 0x006f:154f
  006f:1546  LES BX,[BP + -0x1c]
  006f:1549  AND word ptr ES:[BX + 0x7],0xf7
  006f:154f  LES BX,[BP + -0x18]
  006f:1552  PUSH ES
  006f:1553  PUSH BX
  006f:1554  LES BX,[BP + -0x1c]
  006f:1557  PUSH ES
  006f:1558  PUSH BX
  006f:1559  JMP 0x006f:14ba
  006f:155c  INC word ptr [BP + -0x26]
  006f:155f  JMP 0x006f:1476
  006f:1562  LES BX,[BP + -0x18]
  006f:1565  PUSH ES
  006f:1566  PUSH BX
  006f:1567  JMP 0x006f:13e4
  006f:156a  MOV SP,BP
  006f:156c  POP BP
  006f:156d  POP DS
  006f:156e  RETF 0x6
