
FUN_001b_0002:
  001b:0002  PUSH BP
  001b:0003  MOV BP,SP
  001b:0005  SUB SP,0xa
  001b:0008  LES DI,[BP + 0xa]
  001b:000b  MOV AL,0x0
  001b:000d  MOV CX,word ptr [BP + 0x8]
  001b:0010  CLD
  001b:0011  MOV DX,CX
  001b:0013  JCXZ 0x001b:001b
  001b:0015  SCASB.REPNE ES:DI
  001b:0017  JNZ 0x001b:0011
  001b:0019  SUB DX,CX
  001b:001b  DEC DX
  001b:001c  MOV word ptr [BP + -0x2],DX
  001b:001f  CMP DX,-0x1
  001b:0022  JNZ 0x001b:002a
  001b:0024  MOV AX,word ptr [BP + 0x8]
  001b:0027  MOV word ptr [BP + -0x2],AX
  001b:002a  MOV AX,0x14
  001b:002d  CMP word ptr [BP + -0x2],AX
  001b:0030  JBE 0x001b:0035
  001b:0032  MOV word ptr [BP + -0x2],AX
  001b:0035  MOV word ptr [BP + -0x6],0xfef2
  001b:003a  MOV AX,0x180
  001b:003d  MOV word ptr [BP + -0xa],AX
  001b:0040  MOV word ptr [BP + -0x8],DS
  001b:0043  LES BX,[BP + 0x4]
  001b:0046  MOV word ptr ES:[BX],0x0
  001b:004b  LES BX,[BP + 0x4]
  001b:004e  MOV AX,word ptr ES:[BX]
  001b:0051  CMP AX,0xc
  001b:0054  JNC 0x001b:00b0
  001b:0056  LES SI,[BP + -0xa]
  001b:0059  PUSH ES
  001b:005a  LES DI,[BP + 0xa]
  001b:005d  MOV CX,word ptr [BP + -0x2]
  001b:0060  PUSH DS
  001b:0061  MOV DS,word ptr [BP + -0xc]
  001b:0064  CLD
  001b:0065  MOV DX,CX
  001b:0067  JCXZ 0x001b:006f
  001b:0069  CMPSB.REPE ES:DI,SI
  001b:006b  JZ 0x001b:0065
  001b:006d  SUB DX,CX
  001b:006f  DEC DX
  001b:0070  POP DS
  001b:0071  CMP DX,-0x1
  001b:0074  POP CX
  001b:0075  JNZ 0x001b:0086
  001b:0077  CMP word ptr [BP + -0x6],0xfef2
  001b:007c  JNZ 0x001b:00a2
  001b:007e  MOV word ptr [BP + -0x4],AX
  001b:0081  MOV word ptr [BP + -0x6],0x2
  001b:0086  LES BX,[BP + -0xa]
  001b:0089  PUSH ES
  001b:008a  PUSH BX
  001b:008b  MOV AX,0x14
  001b:008e  PUSH AX
  001b:008f  CALLF 0x01e2:0002
  001b:0094  MOV word ptr [BP + -0xa],BX
  001b:0097  MOV word ptr [BP + -0x8],ES
  001b:009a  LES BX,[BP + 0x4]
  001b:009d  INC word ptr ES:[BX]
  001b:00a0  JMP 0x001b:004b
  001b:00a2  MOV AX,word ptr [BP + -0x4]
  001b:00a5  LES BX,[BP + 0x4]
  001b:00a8  MOV word ptr ES:[BX],AX
  001b:00ab  MOV AX,0xfdf7
  001b:00ae  JMP 0x001b:00cc
  001b:00b0  CMP word ptr [BP + -0x6],0x2
  001b:00b4  JNZ 0x001b:00c1
  001b:00b6  MOV AX,word ptr [BP + -0x4]
  001b:00b9  LES BX,[BP + 0x4]
  001b:00bc  MOV word ptr ES:[BX],AX
  001b:00bf  JMP 0x001b:00c9
  001b:00c1  LES BX,[BP + 0x4]
  001b:00c4  MOV word ptr ES:[BX],0xffff
  001b:00c9  MOV AX,word ptr [BP + -0x6]
  001b:00cc  MOV SP,BP
  001b:00ce  POP BP
  001b:00cf  RET 0xa

FUN_001b_00d2:
  001b:00d2  PUSH BP
  001b:00d3  MOV BP,SP
  001b:00d5  SUB SP,0x1c
  001b:00d8  LES BX,[BP + 0xc]
  001b:00db  LES AX,ES:[BX + 0xe0]
  001b:00e0  MOV word ptr [BP + -0x4],AX
  001b:00e3  MOV word ptr [BP + -0x2],ES
  001b:00e6  LES BX,[BP + 0xc]
  001b:00e9  LES AX,ES:[BX + 0xdc]
  001b:00ee  MOV word ptr [BP + -0x8],AX
  001b:00f1  MOV word ptr [BP + -0x6],ES
  001b:00f4  LES DI,[BP + 0x8]
  001b:00f7  MOV AL,0x0
  001b:00f9  MOV CX,word ptr [BP + 0x6]
  001b:00fc  CLD
  001b:00fd  MOV DX,CX
  001b:00ff  JCXZ 0x001b:0107
  001b:0101  SCASB.REPNE ES:DI
  001b:0103  JNZ 0x001b:00fd
  001b:0105  SUB DX,CX
  001b:0107  DEC DX
  001b:0108  MOV word ptr [BP + -0x16],DX
  001b:010b  CMP DX,-0x1
  001b:010e  JNZ 0x001b:0116
  001b:0110  MOV AX,word ptr [BP + 0x6]
  001b:0113  MOV word ptr [BP + -0x16],AX
  001b:0116  MOV AX,0x14
  001b:0119  CMP word ptr [BP + -0x16],AX
  001b:011c  JBE 0x001b:0121
  001b:011e  MOV word ptr [BP + -0x16],AX
  001b:0121  LES BX,[BP + -0x8]
  001b:0124  MOV word ptr ES:[BX + 0xc],0xffff
  001b:012a  PUSH ES
  001b:012b  PUSH BX
  001b:012c  LES BX,[BP + 0x8]
  001b:012f  PUSH ES
  001b:0130  PUSH BX
  001b:0131  MOV AX,word ptr [BP + -0x16]
  001b:0134  PUSH AX
  001b:0135  PUSH AX
  001b:0136  LEA AX,[BP + -0xc]
  001b:0139  PUSH SS
  001b:013a  PUSH AX
  001b:013b  CALLF 0x01f9:007e
  001b:0140  MOV word ptr [BP + -0x1c],AX
  001b:0143  CMP AX,-0x1
  001b:0146  JG 0x001b:014d
  001b:0148  MOV AX,0xfe0e
  001b:014b  JMP 0x001b:0171
  001b:014d  LES BX,[BP + -0x8]
  001b:0150  PUSH ES
  001b:0151  PUSH BX
  001b:0152  LES BX,[BP + 0x8]
  001b:0155  PUSH ES
  001b:0156  PUSH BX
  001b:0157  MOV AX,word ptr [BP + -0x16]
  001b:015a  PUSH AX
  001b:015b  PUSH AX
  001b:015c  LEA AX,[BP + -0x1a]
  001b:015f  PUSH SS
  001b:0160  PUSH AX
  001b:0161  CALLF 0x01f9:007e
  001b:0166  MOV word ptr [BP + -0x1c],AX
  001b:0169  CMP AX,0x2
  001b:016c  JL 0x001b:0173
  001b:016e  MOV AX,0xfdf6
  001b:0171  JMP 0x001b:01d3
  001b:0173  LES BX,[BP + -0xc]
  001b:0176  PUSH ES
  001b:0177  PUSH BX
  001b:0178  LES BX,[BP + -0x8]
  001b:017b  PUSH word ptr ES:[BX + 0x4]
  001b:017f  CALLF 0x01e2:0002
  001b:0184  MOV word ptr [BP + -0x10],BX
  001b:0187  MOV word ptr [BP + -0xe],ES
  001b:018a  LES BX,[BP + -0x4]
  001b:018d  LES BX,ES:[BX]
  001b:0190  PUSH ES
  001b:0191  PUSH BX
  001b:0192  MOV AX,word ptr [BP + 0x4]
  001b:0195  MOV CX,0x16
  001b:0198  MUL CX
  001b:019a  PUSH AX
  001b:019b  CALLF 0x01e2:0002
  001b:01a0  MOV word ptr [BP + -0x14],BX
  001b:01a3  MOV word ptr [BP + -0x12],ES
  001b:01a6  MOV DI,BX
  001b:01a8  MOV AL,0x20
  001b:01aa  MOV CX,0x14
  001b:01ad  CLD
  001b:01ae  STOSB.REP ES:DI
  001b:01b0  LES SI,[BP + 0x8]
  001b:01b3  PUSH ES
  001b:01b4  LES DI,[BP + -0x14]
  001b:01b7  MOV CX,word ptr [BP + -0x16]
  001b:01ba  PUSH DS
  001b:01bb  MOV DS,word ptr [BP + -0x1e]
  001b:01be  CLD
  001b:01bf  MOVSB.REP ES:DI,SI
  001b:01c1  POP DS
  001b:01c2  POP CX
  001b:01c3  LES BX,[BP + -0x10]
  001b:01c6  MOV AX,word ptr ES:[BX]
  001b:01c9  LES BX,[BP + -0x14]
  001b:01cc  MOV word ptr ES:[BX + 0x14],AX
  001b:01d0  MOV AX,0x2
  001b:01d3  MOV SP,BP
  001b:01d5  POP BP
  001b:01d6  RET 0xc

FUN_001b_01d9:
  001b:01d9  PUSH BP
  001b:01da  MOV BP,SP
  001b:01dc  SUB SP,0x14
  001b:01df  MOV AL,byte ptr [BP + 0x4]
  001b:01e2  RCR AL,0x1
  001b:01e4  JNC 0x001b:0204
  001b:01e6  MOV AX,0xa8
  001b:01e9  MOV word ptr [BP + -0x4],AX
  001b:01ec  MOV word ptr [BP + -0x2],DS
  001b:01ef  MOV word ptr [BP + -0xc],0x9
  001b:01f4  MOV AX,0x0
  001b:01f7  MOV word ptr [BP + -0x12],AX
  001b:01fa  MOV word ptr [BP + -0x10],DS
  001b:01fd  MOV word ptr [BP + -0x14],0x7
  001b:0202  JMP 0x001b:0220
  001b:0204  MOV AX,0x0
  001b:0207  MOV word ptr [BP + -0x4],AX
  001b:020a  MOV word ptr [BP + -0x2],DS
  001b:020d  MOV word ptr [BP + -0xc],0x7
  001b:0212  MOV AX,0xa8
  001b:0215  MOV word ptr [BP + -0x12],AX
  001b:0218  MOV word ptr [BP + -0x10],DS
  001b:021b  MOV word ptr [BP + -0x14],0x9
  001b:0220  LES DI,[BP + 0xc]
  001b:0223  MOV AL,0x0
  001b:0225  MOV CX,word ptr [BP + 0xa]
  001b:0228  CLD
  001b:0229  MOV DX,CX
  001b:022b  JCXZ 0x001b:0233
  001b:022d  SCASB.REPNE ES:DI
  001b:022f  JNZ 0x001b:0229
  001b:0231  SUB DX,CX
  001b:0233  DEC DX
  001b:0234  MOV word ptr [BP + -0x6],DX
  001b:0237  CMP DX,-0x1
  001b:023a  JNZ 0x001b:0242
  001b:023c  MOV AX,word ptr [BP + 0xa]
  001b:023f  MOV word ptr [BP + -0x6],AX
  001b:0242  MOV AX,0x9
  001b:0245  CMP word ptr [BP + -0x6],AX
  001b:0248  JBE 0x001b:024d
  001b:024a  MOV word ptr [BP + -0x6],AX
  001b:024d  MOV word ptr [BP + -0xe],0xfef2
  001b:0252  LES BX,[BP + 0x6]
  001b:0255  MOV word ptr ES:[BX],0x0
  001b:025a  MOV AX,word ptr [BP + -0xc]
  001b:025d  DEC AX
  001b:025e  LES BX,[BP + 0x6]
  001b:0261  MOV CX,word ptr ES:[BX]
  001b:0264  CMP AX,CX
  001b:0266  JC 0x001b:02c1
  001b:0268  LES SI,[BP + -0x4]
  001b:026b  PUSH ES
  001b:026c  LES DI,[BP + 0xc]
  001b:026f  MOV CX,word ptr [BP + -0x6]
  001b:0272  PUSH DS
  001b:0273  MOV DS,word ptr [BP + -0x16]
  001b:0276  CLD
  001b:0277  MOV DX,CX
  001b:0279  JCXZ 0x001b:0281
  001b:027b  CMPSB.REPE ES:DI,SI
  001b:027d  JZ 0x001b:0277
  001b:027f  SUB DX,CX
  001b:0281  DEC DX
  001b:0282  POP DS
  001b:0283  CMP DX,-0x1
  001b:0286  POP CX
  001b:0287  JNZ 0x001b:02a5
  001b:0289  CMP word ptr [BP + -0xe],0xfef2
  001b:028e  JNZ 0x001b:02a0
  001b:0290  LES BX,[BP + 0x6]
  001b:0293  MOV AX,word ptr ES:[BX]
  001b:0296  MOV word ptr [BP + -0xa],AX
  001b:0299  MOV word ptr [BP + -0xe],0x2
  001b:029e  JMP 0x001b:02a5
  001b:02a0  MOV AX,0xfdf7
  001b:02a3  JMP 0x001b:02d2
  001b:02a5  LES BX,[BP + -0x4]
  001b:02a8  PUSH ES
  001b:02a9  PUSH BX
  001b:02aa  MOV AX,0x18
  001b:02ad  PUSH AX
  001b:02ae  CALLF 0x01e2:0002
  001b:02b3  MOV word ptr [BP + -0x4],BX
  001b:02b6  MOV word ptr [BP + -0x2],ES
  001b:02b9  LES BX,[BP + 0x6]
  001b:02bc  INC word ptr ES:[BX]
  001b:02bf  JNZ 0x001b:025a
  001b:02c1  MOV AX,0x2
  001b:02c4  CMP word ptr [BP + -0xe],AX
  001b:02c7  JNZ 0x001b:02d4
  001b:02c9  MOV CX,word ptr [BP + -0xa]
  001b:02cc  LES BX,[BP + 0x6]
  001b:02cf  MOV word ptr ES:[BX],CX
  001b:02d2  JMP 0x001b:032d
  001b:02d4  LES BX,[BP + 0x6]
  001b:02d7  MOV word ptr ES:[BX],0x0
  001b:02dc  MOV AX,word ptr [BP + -0x14]
  001b:02df  DEC AX
  001b:02e0  LES BX,[BP + 0x6]
  001b:02e3  CMP AX,word ptr ES:[BX]
  001b:02e6  JC 0x001b:032a
  001b:02e8  LES SI,[BP + -0x12]
  001b:02eb  PUSH ES
  001b:02ec  LES DI,[BP + 0xc]
  001b:02ef  MOV CX,word ptr [BP + -0x6]
  001b:02f2  PUSH DS
  001b:02f3  MOV DS,word ptr [BP + -0x16]
  001b:02f6  CLD
  001b:02f7  MOV DX,CX
  001b:02f9  JCXZ 0x001b:0301
  001b:02fb  CMPSB.REPE ES:DI,SI
  001b:02fd  JZ 0x001b:02f7
  001b:02ff  SUB DX,CX
  001b:0301  DEC DX
  001b:0302  POP DS
  001b:0303  CMP DX,-0x1
  001b:0306  POP CX
  001b:0307  JNZ 0x001b:030e
  001b:0309  MOV AX,0xfe26
  001b:030c  JMP 0x001b:032d
  001b:030e  LES BX,[BP + -0x12]
  001b:0311  PUSH ES
  001b:0312  PUSH BX
  001b:0313  MOV AX,0x18
  001b:0316  PUSH AX
  001b:0317  CALLF 0x01e2:0002
  001b:031c  MOV word ptr [BP + -0x12],BX
  001b:031f  MOV word ptr [BP + -0x10],ES
  001b:0322  LES BX,[BP + 0x6]
  001b:0325  INC word ptr ES:[BX]
  001b:0328  JNZ 0x001b:02dc
  001b:032a  MOV AX,0xfe0f
  001b:032d  MOV SP,BP
  001b:032f  POP BP
  001b:0330  RET 0xc

FUN_001b_0333:
  001b:0333  PUSH BP
  001b:0334  MOV BP,SP
  001b:0336  SUB SP,0x10
  001b:0339  LES BX,[BP + 0xe]
  001b:033c  MOV word ptr ES:[BX + 0xc],0xffff
  001b:0342  LES BX,[BP + 0xa]
  001b:0345  PUSH ES
  001b:0346  PUSH BX
  001b:0347  PUSH word ptr [BP + 0x8]
  001b:034a  CALLF 0x01e2:0002
  001b:034f  MOV word ptr [BP + -0x8],BX
  001b:0352  MOV word ptr [BP + -0x6],ES
  001b:0355  LES DI,[BP + 0xa]
  001b:0358  MOV AL,0x0
  001b:035a  MOV CX,word ptr [BP + 0x8]
  001b:035d  CLD
  001b:035e  MOV DX,CX
  001b:0360  JCXZ 0x001b:0368
  001b:0362  SCASB.REPNE ES:DI
  001b:0364  JNZ 0x001b:035e
  001b:0366  SUB DX,CX
  001b:0368  DEC DX
  001b:0369  MOV word ptr [BP + -0xc],DX
  001b:036c  CMP DX,-0x1
  001b:036f  JNZ 0x001b:0377
  001b:0371  MOV AX,word ptr [BP + 0x8]
  001b:0374  MOV word ptr [BP + -0xc],AX
  001b:0377  MOV AX,0x9
  001b:037a  CMP word ptr [BP + -0xc],AX
  001b:037d  JBE 0x001b:0382
  001b:037f  MOV word ptr [BP + -0xc],AX
  001b:0382  LES BX,[BP + 0xe]
  001b:0385  PUSH ES
  001b:0386  PUSH BX
  001b:0387  LES BX,[BP + 0xa]
  001b:038a  PUSH ES
  001b:038b  PUSH BX
  001b:038c  MOV AX,word ptr [BP + -0xc]
  001b:038f  PUSH AX
  001b:0390  PUSH AX
  001b:0391  LEA AX,[BP + -0x4]
  001b:0394  PUSH SS
  001b:0395  PUSH AX
  001b:0396  CALLF 0x01f9:0090
  001b:039b  MOV word ptr [BP + -0xe],AX
  001b:039e  CMP AX,0xfefe
  001b:03a1  JNZ 0x001b:03f8
  001b:03a3  LES BX,[BP + 0xe]
  001b:03a6  LES BX,ES:[BX]
  001b:03a9  PUSH ES
  001b:03aa  PUSH BX
  001b:03ab  LES BX,[BP + 0xe]
  001b:03ae  MOV AX,word ptr ES:[BX + 0x8]
  001b:03b2  MOV CX,0xd
  001b:03b5  MUL CX
  001b:03b7  PUSH AX
  001b:03b8  CALLF 0x01e2:0002
  001b:03bd  MOV word ptr [BP + -0x4],BX
  001b:03c0  MOV word ptr [BP + -0x2],ES
  001b:03c3  LES SI,[BP + 0xe]
  001b:03c6  INC word ptr ES:[SI + 0x8]
  001b:03ca  MOV AL,0x20
  001b:03cc  LES DI,[BP + -0x4]
  001b:03cf  MOV CX,0x9
  001b:03d2  CLD
  001b:03d3  STOSB.REP ES:DI
  001b:03d5  LES SI,[BP + 0xa]
  001b:03d8  PUSH ES
  001b:03d9  LES DI,[BP + -0x4]
  001b:03dc  MOV CX,word ptr [BP + -0xc]
  001b:03df  PUSH DS
  001b:03e0  MOV DS,word ptr [BP + -0x12]
  001b:03e3  CLD
  001b:03e4  MOVSB.REP ES:DI,SI
  001b:03e6  POP DS
  001b:03e7  POP CX
  001b:03e8  MOV AX,word ptr [BP + 0x4]
  001b:03eb  LES BX,[BP + -0x4]
  001b:03ee  MOV word ptr ES:[BX + 0xb],AX
  001b:03f2  MOV word ptr ES:[BX + 0x9],0x0
  001b:03f8  LES DI,[BP + -0x8]
  001b:03fb  MOV AL,0x0
  001b:03fd  MOV CX,word ptr [BP + 0x6]
  001b:0400  CLD
  001b:0401  MOV DX,CX
  001b:0403  JCXZ 0x001b:040b
  001b:0405  SCASB.REPNE ES:DI
  001b:0407  JNZ 0x001b:0401
  001b:0409  SUB DX,CX
  001b:040b  DEC DX
  001b:040c  MOV word ptr [BP + -0xc],DX
  001b:040f  CMP DX,-0x1
  001b:0412  JZ 0x001b:0417
  001b:0414  MOV word ptr [BP + 0x6],DX
  001b:0417  LES DI,[BP + -0x8]
  001b:041a  MOV AL,0x20
  001b:041c  MOV CX,word ptr [BP + 0x6]
  001b:041f  CLD
  001b:0420  MOV DX,CX
  001b:0422  JCXZ 0x001b:042a
  001b:0424  SCASB.REPE ES:DI
  001b:0426  JZ 0x001b:0420
  001b:0428  SUB DX,CX
  001b:042a  DEC DX
  001b:042b  MOV word ptr [BP + -0xa],DX
  001b:042e  CMP DX,-0x1
  001b:0431  JNZ 0x001b:0438
  001b:0433  MOV word ptr [BP + -0xa],0x0
  001b:0438  MOV AX,word ptr [BP + 0x6]
  001b:043b  SUB AX,word ptr [BP + -0xa]
  001b:043e  CMP AX,0x1
  001b:0441  JNZ 0x001b:0465
  001b:0443  LES BX,[BP + -0x8]
  001b:0446  PUSH ES
  001b:0447  PUSH BX
  001b:0448  PUSH word ptr [BP + -0xa]
  001b:044b  CALLF 0x01e2:0002
  001b:0450  MOV word ptr [BP + -0x8],BX
  001b:0453  MOV word ptr [BP + -0x6],ES
  001b:0456  MOV AX,word ptr ES:[BX]
  001b:0459  SUB AX,0x30
  001b:045c  MOV byte ptr [BP + -0xf],AL
  001b:045f  JZ 0x001b:0465
  001b:0461  CMP AL,0x4
  001b:0463  JC 0x001b:046a
  001b:0465  MOV AX,0xfe04
  001b:0468  JMP 0x001b:048a
  001b:046a  CMP byte ptr [BP + -0xf],0x1
  001b:046e  JNZ 0x001b:047b
  001b:0470  LES BX,[BP + -0x4]
  001b:0473  MOV word ptr ES:[BX + 0x9],0x0
  001b:0479  JMP 0x001b:0487
  001b:047b  MOV AL,byte ptr [BP + -0xf]
  001b:047e  MOV AH,0x0
  001b:0480  LES BX,[BP + -0x4]
  001b:0483  MOV word ptr ES:[BX + 0x9],AX
  001b:0487  MOV AX,0x2
  001b:048a  MOV SP,BP
  001b:048c  POP BP
  001b:048d  RET 0xe

FUN_001b_0490:
  001b:0490  PUSH BP
  001b:0491  MOV BP,SP
  001b:0493  SUB SP,0x50
  001b:0496  LES BX,[BP + 0x4]
  001b:0499  LES AX,ES:[BX + 0x2]
  001b:049d  MOV word ptr [BP + -0xc],AX
  001b:04a0  MOV word ptr [BP + -0xa],ES
  001b:04a3  LEA AX,[BP + -0x10]
  001b:04a6  PUSH SS
  001b:04a7  PUSH AX
  001b:04a8  MOV AX,0x0
  001b:04ab  PUSH AX
  001b:04ac  MOV AX,0x40
  001b:04af  PUSH AX
  001b:04b0  MOV AX,0x0
  001b:04b3  PUSH AX
  001b:04b4  CALLF 0x01fa:0087
  001b:04b9  MOV word ptr [BP + -0x50],AX
  001b:04bc  CMP AX,-0x1
  001b:04bf  JG 0x001b:04c6
  001b:04c1  MOV AX,0xfeee
  001b:04c4  JMP 0x001b:04f7
  001b:04c6  LEA AX,[BP + -0x38]
  001b:04c9  MOV word ptr [BP + -0x3c],AX
  001b:04cc  MOV word ptr [BP + -0x3a],SS
  001b:04cf  LEA AX,[BP + -0x3c]
  001b:04d2  PUSH SS
  001b:04d3  PUSH AX
  001b:04d4  MOV AX,0x0
  001b:04d7  PUSH AX
  001b:04d8  MOV AX,0x73
  001b:04db  PUSH AX
  001b:04dc  MOV AX,0xf
  001b:04df  PUSH AX
  001b:04e0  LES BX,[BP + -0xc]
  001b:04e3  PUSH word ptr ES:[BX + 0x4a]
  001b:04e7  CALLF 0x01fa:0009
  001b:04ec  MOV word ptr [BP + -0x50],AX
  001b:04ef  CMP AX,-0x1
  001b:04f2  JG 0x001b:04fa
  001b:04f4  MOV AX,0xfeb7
  001b:04f7  JMP 0x001b:06b8
  001b:04fa  MOV byte ptr [BP + -0x1e],0x1
  001b:04fe  MOV word ptr [BP + -0x1c],0x10
  001b:0503  MOV byte ptr [BP + -0x1d],0x0
  001b:0507  LES AX,[BP + -0x10]
  001b:050a  MOV word ptr [BP + -0x1a],AX
  001b:050d  MOV word ptr [BP + -0x18],ES
  001b:0510  MOV word ptr [BP + -0x14],AX
  001b:0513  MOV word ptr [BP + -0x12],ES
  001b:0516  LES BX,[BP + 0x4]
  001b:0519  LES BX,ES:[BX + 0xe0]
  001b:051e  MOV word ptr [BP + -0x8],BX
  001b:0521  MOV word ptr [BP + -0x6],ES
  001b:0524  LES AX,ES:[BX]
  001b:0527  MOV word ptr [BP + -0x4],AX
  001b:052a  MOV word ptr [BP + -0x2],ES
  001b:052d  LES BX,[BP + -0x8]
  001b:0530  MOV AX,word ptr ES:[BX + 0x6]
  001b:0534  MOV word ptr [BP + -0x4c],AX
  001b:0537  MOV CX,word ptr ES:[BX + 0x4]
  001b:053b  MOV word ptr [BP + -0x4e],CX
  001b:053e  LES BX,[BP + -0x4]
  001b:0541  PUSH ES
  001b:0542  PUSH BX
  001b:0543  ADD AX,CX
  001b:0545  PUSH AX
  001b:0546  CALLF 0x01e2:0002
  001b:054b  MOV word ptr [BP + -0x46],BX
  001b:054e  MOV word ptr [BP + -0x44],ES
  001b:0551  MOV AX,word ptr ES:[BX]
  001b:0554  MOV word ptr [BP + -0x48],AX
  001b:0557  LES BX,[BP + -0x4]
  001b:055a  PUSH ES
  001b:055b  PUSH BX
  001b:055c  MOV AX,word ptr [BP + -0x4c]
  001b:055f  MOV CX,0x5
  001b:0562  MUL CX
  001b:0564  ADD AX,word ptr [BP + -0x4e]
  001b:0567  PUSH AX
  001b:0568  CALLF 0x01e2:0002
  001b:056d  MOV word ptr [BP + -0x46],BX
  001b:0570  MOV word ptr [BP + -0x44],ES
  001b:0573  MOV AX,word ptr ES:[BX]
  001b:0576  MOV word ptr [BP + -0x4a],AX
  001b:0579  CMP word ptr [BP + -0x48],AX
  001b:057c  JNZ 0x001b:0583
  001b:057e  MOV AX,0xfdf8
  001b:0581  JMP 0x001b:05d5
  001b:0583  MOV word ptr [BP + -0x3e],0x0
  001b:0588  MOV AX,word ptr [BP + -0x3e]
  001b:058b  CMP AX,0x3
  001b:058e  JC 0x001b:0593
  001b:0590  JMP 0x001b:0632
  001b:0593  SHL AX,0x1
  001b:0595  MOV BX,AX
  001b:0597  MOV AX,word ptr [BX + 0x270]
  001b:059b  MOV word ptr [BP + -0x42],AX
  001b:059e  MOV word ptr [BP + -0x40],0x0
  001b:05a3  CMP word ptr [BP + -0x40],0x3
  001b:05a7  JBE 0x001b:05ac
  001b:05a9  JMP 0x001b:062c
  001b:05ac  LES BX,[BP + -0x4]
  001b:05af  PUSH ES
  001b:05b0  PUSH BX
  001b:05b1  PUSH word ptr [BP + -0x4e]
  001b:05b4  CALLF 0x01e2:0002
  001b:05b9  MOV word ptr [BP + -0x46],BX
  001b:05bc  MOV word ptr [BP + -0x44],ES
  001b:05bf  CMP word ptr [BP + -0x40],0x1
  001b:05c3  JZ 0x001b:05d8
  001b:05c5  MOV AX,word ptr ES:[BX]
  001b:05c8  CMP AX,word ptr [BP + -0x48]
  001b:05cb  JZ 0x001b:05d2
  001b:05cd  CMP AX,word ptr [BP + -0x4a]
  001b:05d0  JNZ 0x001b:05d8
  001b:05d2  MOV AX,0xfe0d
  001b:05d5  JMP 0x001b:06b8
  001b:05d8  CMP word ptr [BP + -0x40],0x1
  001b:05dc  JNZ 0x001b:05e3
  001b:05de  MOV AX,word ptr [BP + -0x48]
  001b:05e1  JMP 0x001b:05e9
  001b:05e3  LES BX,[BP + -0x46]
  001b:05e6  MOV AX,word ptr ES:[BX]
  001b:05e9  LES BX,[BP + -0x14]
  001b:05ec  MOV word ptr ES:[BX + 0x2],AX
  001b:05f0  MOV AX,word ptr [BP + -0x42]
  001b:05f3  LES BX,[BP + -0x14]
  001b:05f6  MOV word ptr ES:[BX],AX
  001b:05f9  ADD word ptr [BP + -0x42],0x8
  001b:05fd  LES BX,[BP + -0x4]
  001b:0600  PUSH ES
  001b:0601  PUSH BX
  001b:0602  PUSH word ptr [BP + -0x4c]
  001b:0605  CALLF 0x01e2:0002
  001b:060a  MOV word ptr [BP + -0x4],BX
  001b:060d  MOV word ptr [BP + -0x2],ES
  001b:0610  LES BX,[BP + -0x14]
  001b:0613  PUSH ES
  001b:0614  PUSH BX
  001b:0615  MOV AX,0x4
  001b:0618  PUSH AX
  001b:0619  CALLF 0x01e2:0002
  001b:061e  MOV word ptr [BP + -0x14],BX
  001b:0621  MOV word ptr [BP + -0x12],ES
  001b:0624  INC word ptr [BP + -0x40]
  001b:0627  JZ 0x001b:062c
  001b:0629  JMP 0x001b:05a3
  001b:062c  INC word ptr [BP + -0x3e]
  001b:062f  JMP 0x001b:0588
  001b:0632  MOV AX,0x0
  001b:0635  MOV word ptr [BP + -0x42],AX
  001b:0638  MOV word ptr [BP + -0x40],AX
  001b:063b  MOV AX,word ptr [BP + -0x40]
  001b:063e  CMP AX,0x3
  001b:0641  JA 0x001b:0680
  001b:0643  CMP AX,0x1
  001b:0646  JNZ 0x001b:0654
  001b:0648  MOV AX,word ptr [BP + -0x4a]
  001b:064b  LES BX,[BP + -0x14]
  001b:064e  MOV word ptr ES:[BX + 0x2],AX
  001b:0652  JMP 0x001b:065d
  001b:0654  LES BX,[BP + -0x14]
  001b:0657  MOV word ptr ES:[BX + 0x2],0x0
  001b:065d  MOV AX,word ptr [BP + -0x42]
  001b:0660  LES BX,[BP + -0x14]
  001b:0663  MOV word ptr ES:[BX],AX
  001b:0666  PUSH ES
  001b:0667  PUSH BX
  001b:0668  MOV AX,0x4
  001b:066b  PUSH AX
  001b:066c  CALLF 0x01e2:0002
  001b:0671  MOV word ptr [BP + -0x14],BX
  001b:0674  MOV word ptr [BP + -0x12],ES
  001b:0677  ADD word ptr [BP + -0x42],0x8
  001b:067b  INC word ptr [BP + -0x40]
  001b:067e  JNZ 0x001b:063b
  001b:0680  LES BX,[0x37e]
  001b:0684  PUSH word ptr ES:[BX]
  001b:0687  LES BX,[BP + -0x3c]
  001b:068a  PUSH ES
  001b:068b  PUSH BX
  001b:068c  CALLF 0x01fa:0012
  001b:0691  MOV word ptr [BP + -0x50],AX
  001b:0694  CMP AX,-0x1
  001b:0697  JG 0x001b:069e
  001b:0699  MOV AX,0xfeb6
  001b:069c  JMP 0x001b:06b8
  001b:069e  LES BX,[BP + -0x10]
  001b:06a1  PUSH ES
  001b:06a2  PUSH BX
  001b:06a3  CALLF 0x01fa:0090
  001b:06a8  MOV word ptr [BP + -0x50],AX
  001b:06ab  CMP AX,-0x1
  001b:06ae  JG 0x001b:06b5
  001b:06b0  MOV AX,0xfeca
  001b:06b3  JMP 0x001b:06b8
  001b:06b5  MOV AX,word ptr [BP + -0x50]
  001b:06b8  MOV SP,BP
  001b:06ba  POP BP
  001b:06bb  RET 0x4

FUN_001b_06be:
  001b:06be  PUSH BP
  001b:06bf  MOV BP,SP
  001b:06c1  PUSH CX
  001b:06c2  PUSH CX
  001b:06c3  MOV AX,word ptr [BP + 0x4]
  001b:06c6  MOV word ptr [BP + -0x4],AX
  001b:06c9  SHL AX,0x1
  001b:06cb  MOV word ptr [BP + -0x2],AX
  001b:06ce  OR AX,word ptr [BP + -0x4]
  001b:06d1  MOV CL,0xd
  001b:06d3  SHL AX,CL
  001b:06d5  AND AX,0xa000
  001b:06d8  MOV word ptr [BP + -0x4],AX
  001b:06db  LES BX,[BP + 0x6]
  001b:06de  MOV CX,word ptr ES:[BX]
  001b:06e1  AND CX,0x5fff
  001b:06e5  OR AX,CX
  001b:06e7  MOV word ptr ES:[BX],AX
  001b:06ea  MOV SP,BP
  001b:06ec  POP BP
  001b:06ed  RET 0x6

FUN_001b_06f0:
  001b:06f0  PUSH BP
  001b:06f1  MOV BP,SP
  001b:06f3  SUB SP,0x18
  001b:06f6  LES BX,[BP + 0x6]
  001b:06f9  MOV AX,word ptr ES:[BX + 0x8]
  001b:06fd  MOV word ptr [BP + -0x2],AX
  001b:0700  OR AX,AX
  001b:0702  JNZ 0x001b:0707
  001b:0704  JMP 0x001b:07c2
  001b:0707  LES BX,[BP + 0x6]
  001b:070a  LES AX,ES:[BX]
  001b:070d  MOV word ptr [BP + -0x6],AX
  001b:0710  MOV word ptr [BP + -0x4],ES
  001b:0713  MOV AL,byte ptr [BP + 0x4]
  001b:0716  RCR AL,0x1
  001b:0718  JNC 0x001b:071f
  001b:071a  MOV AX,0xa8
  001b:071d  JMP 0x001b:0722
  001b:071f  MOV AX,0x0
  001b:0722  MOV word ptr [BP + -0x16],AX
  001b:0725  MOV word ptr [BP + -0x14],DS
  001b:0728  MOV word ptr [BP + -0xe],0x0
  001b:072d  MOV AX,word ptr [BP + -0x2]
  001b:0730  DEC AX
  001b:0731  CMP AX,word ptr [BP + -0xe]
  001b:0734  JNC 0x001b:0739
  001b:0736  JMP 0x001b:07c2
  001b:0739  LES BX,[BP + -0x16]
  001b:073c  PUSH ES
  001b:073d  PUSH BX
  001b:073e  LES BX,[BP + -0x6]
  001b:0741  MOV AX,word ptr ES:[BX + 0xb]
  001b:0745  MOV CX,0x18
  001b:0748  MUL CX
  001b:074a  ADD AX,0x9
  001b:074d  PUSH AX
  001b:074e  CALLF 0x01e2:0002
  001b:0753  MOV word ptr [BP + -0xa],BX
  001b:0756  MOV word ptr [BP + -0x8],ES
  001b:0759  LES BX,[BP + 0xa]
  001b:075c  PUSH ES
  001b:075d  PUSH BX
  001b:075e  LES BX,[BP + -0xa]
  001b:0761  PUSH ES
  001b:0762  PUSH BX
  001b:0763  MOV AL,0x57
  001b:0765  PUSH AX
  001b:0766  LEA AX,[BP + -0xc]
  001b:0769  PUSH SS
  001b:076a  PUSH AX
  001b:076b  CALLF 0x0019:0239
  001b:0770  MOV word ptr [BP + -0x18],AX
  001b:0773  CMP AX,-0x1
  001b:0776  JLE 0x001b:07c5
  001b:0778  LEA AX,[BP + -0xc]
  001b:077b  PUSH SS
  001b:077c  PUSH AX
  001b:077d  LES BX,[BP + -0x6]
  001b:0780  PUSH word ptr ES:[BX + 0x9]
  001b:0784  CALL 0x001b:06be
  001b:0787  LES BX,[BP + 0xa]
  001b:078a  PUSH ES
  001b:078b  PUSH BX
  001b:078c  LES BX,[BP + -0xa]
  001b:078f  PUSH ES
  001b:0790  PUSH BX
  001b:0791  MOV AL,0x57
  001b:0793  PUSH AX
  001b:0794  LEA AX,[BP + -0xc]
  001b:0797  PUSH SS
  001b:0798  PUSH AX
  001b:0799  CALLF 0x0019:00ea
  001b:079e  MOV word ptr [BP + -0x18],AX
  001b:07a1  CMP AX,-0x1
  001b:07a4  JLE 0x001b:07c5
  001b:07a6  LES BX,[BP + -0x6]
  001b:07a9  PUSH ES
  001b:07aa  PUSH BX
  001b:07ab  MOV AX,0xd
  001b:07ae  PUSH AX
  001b:07af  CALLF 0x01e2:0002
  001b:07b4  MOV word ptr [BP + -0x6],BX
  001b:07b7  MOV word ptr [BP + -0x4],ES
  001b:07ba  INC word ptr [BP + -0xe]
  001b:07bd  JZ 0x001b:07c2
  001b:07bf  JMP 0x001b:072d
  001b:07c2  MOV AX,0x2
  001b:07c5  MOV SP,BP
  001b:07c7  POP BP
  001b:07c8  RET 0xa

DECOLR_03_AUG_83_07cb:
  001b:07cb  PUSH DS
  001b:07cc  MOV DS,word ptr CS:[0x0]
  001b:07d1  PUSH BP
  001b:07d2  MOV BP,SP
  001b:07d4  SUB SP,0xa
  001b:07d7  LEA AX,[BP + -0x8]
  001b:07da  PUSH SS
  001b:07db  PUSH AX
  001b:07dc  MOV AX,0x0
  001b:07df  PUSH AX
  001b:07e0  MOV AX,0x116
  001b:07e3  PUSH AX
  001b:07e4  MOV AX,0x0
  001b:07e7  PUSH AX
  001b:07e8  CALLF 0x01fa:0087
  001b:07ed  MOV word ptr [BP + -0xa],AX
  001b:07f0  CMP AX,-0x1
  001b:07f3  JG 0x001b:07fa
  001b:07f5  MOV AX,0xfeee
  001b:07f8  JMP 0x001b:085b
  001b:07fa  LES AX,[BP + -0x8]
  001b:07fd  PUSH ES
  001b:07fe  LES BX,[BP + 0x8]
  001b:0801  MOV word ptr ES:[BX + 0xe0],AX
  001b:0806  POP DX
  001b:0807  MOV word ptr ES:[BX + 0xe2],DX
  001b:080c  PUSH DX
  001b:080d  PUSH AX
  001b:080e  MOV AX,0xe
  001b:0811  PUSH AX
  001b:0812  CALLF 0x01e2:0002
  001b:0817  MOV word ptr [BP + -0x4],BX
  001b:081a  MOV word ptr [BP + -0x2],ES
  001b:081d  PUSH ES
  001b:081e  LES SI,[BP + -0x8]
  001b:0821  MOV word ptr ES:[SI],BX
  001b:0824  POP DX
  001b:0825  MOV word ptr ES:[SI + 0x2],DX
  001b:0829  MOV word ptr ES:[SI + 0x4],0x14
  001b:082f  MOV word ptr ES:[SI + 0x6],0x16
  001b:0835  MOV AX,0xc
  001b:0838  MOV word ptr ES:[SI + 0x8],AX
  001b:083c  MOV word ptr ES:[SI + 0xa],AX
  001b:0840  MOV word ptr ES:[SI + 0xc],0xffff
  001b:0846  MOV DI,BX
  001b:0848  MOV SI,0x276
  001b:084b  MOV CX,0x108
  001b:084e  MOV DX,ES
  001b:0850  CLD
  001b:0851  MOVSB.REP ES:DI,SI
  001b:0853  LES BX,[BP + 0x8]
  001b:0856  PUSH ES
  001b:0857  PUSH BX
  001b:0858  CALL 0x001b:0490
  001b:085b  MOV SP,BP
  001b:085d  POP BP
  001b:085e  POP DS
  001b:085f  RETF 0x4

DECOLR_03_AUG_83_0862:
  001b:0862  PUSH DS
  001b:0863  MOV DS,word ptr CS:[0x0]
  001b:0868  PUSH BP
  001b:0869  MOV BP,SP
  001b:086b  SUB SP,0x2c
  001b:086e  LES BX,[BP + 0xc]
  001b:0871  LES AX,ES:[BX + 0x2]
  001b:0875  MOV word ptr [BP + -0x28],AX
  001b:0878  MOV word ptr [BP + -0x26],ES
  001b:087b  LES BX,[BP + 0x8]
  001b:087e  MOV AX,word ptr ES:[BX + 0x8]
  001b:0882  MOV word ptr [BP + -0x8],AX
  001b:0885  MOV AX,0x0
  001b:0888  MOV DX,AX
  001b:088a  MOV word ptr [BP + -0x10],AX
  001b:088d  MOV word ptr [BP + -0xe],DX
  001b:0890  LES AX,ES:[BX]
  001b:0893  MOV word ptr [BP + -0x4],AX
  001b:0896  MOV word ptr [BP + -0x2],ES
  001b:0899  LES BX,[BP + 0x8]
  001b:089c  MOV AX,word ptr ES:[BX + 0x4]
  001b:08a0  MOV word ptr [BP + -0x6],AX
  001b:08a3  MOV CX,word ptr ES:[BX + 0x6]
  001b:08a7  MOV word ptr [BP + -0xa],CX
  001b:08aa  SUB CX,AX
  001b:08ac  MOV word ptr [BP + -0x18],CX
  001b:08af  MOV AL,0x0
  001b:08b1  MOV byte ptr [BP + -0x2b],AL
  001b:08b4  LES BX,[BP + 0xc]
  001b:08b7  LES BX,ES:[BX + 0xe0]
  001b:08bc  MOV word ptr [BP + -0x24],BX
  001b:08bf  MOV word ptr [BP + -0x22],ES
  001b:08c2  MOV AX,word ptr ES:[BX + 0x6]
  001b:08c6  MUL word ptr ES:[BX + 0x8]
  001b:08ca  MOV word ptr [BP + -0x20],AX
  001b:08cd  LEA CX,[BP + -0x1e]
  001b:08d0  PUSH SS
  001b:08d1  PUSH CX
  001b:08d2  MOV DX,0x0
  001b:08d5  PUSH DX
  001b:08d6  PUSH AX
  001b:08d7  MOV AX,0x0
  001b:08da  PUSH AX
  001b:08db  CALLF 0x01fa:0087
  001b:08e0  MOV word ptr [BP + -0x16],AX
  001b:08e3  CMP AX,-0x1
  001b:08e6  JG 0x001b:08eb
  001b:08e8  JMP 0x001b:09ea
  001b:08eb  LES BX,[BP + -0x24]
  001b:08ee  LES SI,ES:[BX]
  001b:08f1  PUSH ES
  001b:08f2  LES DI,[BP + -0x1e]
  001b:08f5  MOV CX,word ptr [BP + -0x20]
  001b:08f8  PUSH DS
  001b:08f9  MOV DS,word ptr [BP + -0x2e]
  001b:08fc  CLD
  001b:08fd  MOVSB.REP ES:DI,SI
  001b:08ff  POP DS
  001b:0900  POP CX
  001b:0901  CMP word ptr [BP + -0x8],0x0
  001b:0905  JNZ 0x001b:090a
  001b:0907  JMP 0x001b:0a88
  001b:090a  LES BX,[BP + -0x4]
  001b:090d  PUSH ES
  001b:090e  PUSH BX
  001b:090f  PUSH word ptr [BP + -0x6]
  001b:0912  LEA AX,[BP + -0xc]
  001b:0915  PUSH SS
  001b:0916  PUSH AX
  001b:0917  CALL 0x001b:0002
  001b:091a  MOV word ptr [BP + -0x16],AX
  001b:091d  CMP AX,0x2
  001b:0920  JNZ 0x001b:094e
  001b:0922  LES BX,[BP + 0xc]
  001b:0925  PUSH ES
  001b:0926  PUSH BX
  001b:0927  LES BX,[BP + -0x4]
  001b:092a  PUSH ES
  001b:092b  PUSH BX
  001b:092c  PUSH word ptr [BP + -0x6]
  001b:092f  CALLF 0x01e2:0002
  001b:0934  PUSH ES
  001b:0935  PUSH BX
  001b:0936  PUSH word ptr [BP + -0x18]
  001b:0939  PUSH word ptr [BP + -0xc]
  001b:093c  CALL 0x001b:00d2
  001b:093f  MOV word ptr [BP + -0x16],AX
  001b:0942  CMP AX,0x2
  001b:0945  JNZ 0x001b:094b
  001b:0947  MOV byte ptr [BP + -0x2b],0xff
  001b:094b  JMP 0x001b:0a57
  001b:094e  CMP word ptr [BP + -0x16],0xfef2
  001b:0953  JZ 0x001b:0985
  001b:0955  LES BX,[BP + -0x28]
  001b:0958  MOV AL,byte ptr ES:[BX]
  001b:095b  RCR AL,0x1
  001b:095d  JC 0x001b:096c
  001b:095f  MOV AX,0x4
  001b:0962  CMP word ptr [BP + -0xc],AX
  001b:0965  JNZ 0x001b:096c
  001b:0967  CMP word ptr [BP + -0x6],AX
  001b:096a  JBE 0x001b:0985
  001b:096c  LES DI,[BP + -0x4]
  001b:096f  MOV AL,0x0
  001b:0971  MOV CX,word ptr [BP + -0x6]
  001b:0974  CLD
  001b:0975  MOV DX,CX
  001b:0977  JCXZ 0x001b:097f
  001b:0979  SCASB.REPNE ES:DI
  001b:097b  JNZ 0x001b:0975
  001b:097d  SUB DX,CX
  001b:097f  DEC DX
  001b:0980  CMP DX,0x4
  001b:0983  JA 0x001b:094b
  001b:0985  LES BX,[BP + -0x4]
  001b:0988  PUSH ES
  001b:0989  PUSH BX
  001b:098a  PUSH word ptr [BP + -0x6]
  001b:098d  LEA AX,[BP + -0x1a]
  001b:0990  PUSH SS
  001b:0991  PUSH AX
  001b:0992  LES BX,[BP + -0x28]
  001b:0995  PUSH word ptr ES:[BX]
  001b:0998  CALL 0x001b:01d9
  001b:099b  MOV word ptr [BP + -0x16],AX
  001b:099e  CMP AX,0x2
  001b:09a1  JNZ 0x001b:094b
  001b:09a3  MOV AX,word ptr [BP + -0xe]
  001b:09a6  OR AX,word ptr [BP + -0x10]
  001b:09a9  JZ 0x001b:09ae
  001b:09ab  JMP 0x001b:0a3e
  001b:09ae  LES BX,[BP + -0x28]
  001b:09b1  MOV AL,byte ptr ES:[BX]
  001b:09b4  RCR AL,0x1
  001b:09b6  JNC 0x001b:09bf
  001b:09b8  MOV word ptr [BP + -0x2a],0x9
  001b:09bd  JMP 0x001b:09c4
  001b:09bf  MOV word ptr [BP + -0x2a],0x7
  001b:09c4  LEA AX,[BP + -0x10]
  001b:09c7  PUSH SS
  001b:09c8  PUSH AX
  001b:09c9  MOV AX,word ptr [BP + -0x2a]
  001b:09cc  MOV CX,0xd
  001b:09cf  MUL CX
  001b:09d1  ADD AX,0xe
  001b:09d4  MOV DX,0x0
  001b:09d7  PUSH DX
  001b:09d8  PUSH AX
  001b:09d9  MOV AX,0x0
  001b:09dc  PUSH AX
  001b:09dd  CALLF 0x01fa:0087
  001b:09e2  MOV word ptr [BP + -0x16],AX
  001b:09e5  CMP AX,-0x1
  001b:09e8  JG 0x001b:09f0
  001b:09ea  MOV AX,0xfeee
  001b:09ed  JMP 0x001b:0b0d
  001b:09f0  LES BX,[BP + -0x10]
  001b:09f3  PUSH ES
  001b:09f4  PUSH BX
  001b:09f5  MOV AX,0xe
  001b:09f8  PUSH AX
  001b:09f9  CALLF 0x01e2:0002
  001b:09fe  MOV word ptr [BP + -0x14],BX
  001b:0a01  MOV word ptr [BP + -0x12],ES
  001b:0a04  PUSH ES
  001b:0a05  LES SI,[BP + -0x10]
  001b:0a08  MOV word ptr ES:[SI],BX
  001b:0a0b  POP DX
  001b:0a0c  MOV word ptr ES:[SI + 0x2],DX
  001b:0a10  MOV word ptr ES:[SI + 0x4],0x9
  001b:0a16  MOV word ptr ES:[SI + 0x6],0xd
  001b:0a1c  MOV word ptr ES:[SI + 0x8],0x0
  001b:0a22  MOV AX,word ptr [BP + -0x2a]
  001b:0a25  MOV word ptr ES:[SI + 0xa],AX
  001b:0a29  MOV word ptr ES:[SI + 0xc],0xffff
  001b:0a2f  PUSH ES
  001b:0a30  LES BX,[BP + 0xc]
  001b:0a33  MOV word ptr ES:[BX + 0xe4],SI
  001b:0a38  POP DX
  001b:0a39  MOV word ptr ES:[BX + 0xe6],DX
  001b:0a3e  LES BX,[BP + -0x10]
  001b:0a41  PUSH ES
  001b:0a42  PUSH BX
  001b:0a43  LES BX,[BP + -0x4]
  001b:0a46  PUSH ES
  001b:0a47  PUSH BX
  001b:0a48  PUSH word ptr [BP + -0x6]
  001b:0a4b  PUSH word ptr [BP + -0x18]
  001b:0a4e  PUSH word ptr [BP + -0x1a]
  001b:0a51  CALL 0x001b:0333
  001b:0a54  MOV word ptr [BP + -0x16],AX
  001b:0a57  MOV AX,word ptr [BP + -0x16]
  001b:0a5a  CMP AX,-0x1
  001b:0a5d  JG 0x001b:0a6f
  001b:0a5f  CMP AX,0xfe26
  001b:0a62  JZ 0x001b:0a6f
  001b:0a64  LES BX,[BP + 0xc]
  001b:0a67  PUSH ES
  001b:0a68  PUSH BX
  001b:0a69  PUSH AX
  001b:0a6a  CALLF 0x0182:0002
  001b:0a6f  LES BX,[BP + -0x4]
  001b:0a72  PUSH ES
  001b:0a73  PUSH BX
  001b:0a74  PUSH word ptr [BP + -0xa]
  001b:0a77  CALLF 0x01e2:0002
  001b:0a7c  MOV word ptr [BP + -0x4],BX
  001b:0a7f  MOV word ptr [BP + -0x2],ES
  001b:0a82  DEC word ptr [BP + -0x8]
  001b:0a85  JMP 0x001b:0901
  001b:0a88  CMP byte ptr [BP + -0x2b],0xff
  001b:0a8c  JNZ 0x001b:0ac8
  001b:0a8e  LES BX,[BP + 0xc]
  001b:0a91  PUSH ES
  001b:0a92  PUSH BX
  001b:0a93  CALL 0x001b:0490
  001b:0a96  MOV word ptr [BP + -0x16],AX
  001b:0a99  CMP AX,0xfe0d
  001b:0a9c  JZ 0x001b:0aa3
  001b:0a9e  CMP AX,0xfdf8
  001b:0aa1  JNZ 0x001b:0adc
  001b:0aa3  LES BX,[BP + -0x24]
  001b:0aa6  LES DI,ES:[BX]
  001b:0aa9  PUSH ES
  001b:0aaa  LES SI,[BP + -0x1e]
  001b:0aad  MOV CX,word ptr [BP + -0x20]
  001b:0ab0  PUSH DS
  001b:0ab1  PUSH ES
  001b:0ab2  MOV ES,word ptr [BP + -0x2e]
  001b:0ab5  POP DS
  001b:0ab6  CLD
  001b:0ab7  MOVSB.REP ES:DI,SI
  001b:0ab9  POP DS
  001b:0aba  POP CX
  001b:0abb  LES BX,[BP + 0xc]
  001b:0abe  PUSH ES
  001b:0abf  PUSH BX
  001b:0ac0  PUSH word ptr [BP + -0x16]
  001b:0ac3  CALLF 0x0182:0002
  001b:0ac8  LES BX,[BP + -0x1e]
  001b:0acb  PUSH ES
  001b:0acc  PUSH BX
  001b:0acd  CALLF 0x01fa:0090
  001b:0ad2  MOV word ptr [BP + -0x16],AX
  001b:0ad5  CMP AX,-0x1
  001b:0ad8  JG 0x001b:0ae6
  001b:0ada  JMP 0x001b:0b0d
  001b:0adc  MOV AX,word ptr [BP + -0x16]
  001b:0adf  CMP AX,-0x1
  001b:0ae2  JG 0x001b:0ac8
  001b:0ae4  JMP 0x001b:0b0d
  001b:0ae6  LES AX,[BP + -0x10]
  001b:0ae9  MOV DI,ES
  001b:0aeb  OR DI,AX
  001b:0aed  JZ 0x001b:0b0a
  001b:0aef  LES BX,[BP + 0xc]
  001b:0af2  PUSH ES
  001b:0af3  PUSH BX
  001b:0af4  LES BX,[BP + -0x10]
  001b:0af7  PUSH ES
  001b:0af8  PUSH BX
  001b:0af9  LES BX,[BP + -0x28]
  001b:0afc  PUSH word ptr ES:[BX]
  001b:0aff  CALL 0x001b:06f0
  001b:0b02  MOV word ptr [BP + -0x16],AX
  001b:0b05  CMP AX,-0x1
  001b:0b08  JLE 0x001b:0b0d
  001b:0b0a  MOV AX,0x2
  001b:0b0d  MOV SP,BP
  001b:0b0f  POP BP
  001b:0b10  POP DS
  001b:0b11  RETF 0x8

DECOLR_03_AUG_83_0b14:
  001b:0b14  PUSH DS
  001b:0b15  MOV DS,word ptr CS:[0x0]
  001b:0b1a  PUSH BP
  001b:0b1b  MOV BP,SP
  001b:0b1d  SUB SP,0x162
  001b:0b21  LEA AX,[BP + 0xfea0]
  001b:0b25  PUSH SS
  001b:0b26  PUSH AX
  001b:0b27  MOV AX,0x160
  001b:0b2a  PUSH AX
  001b:0b2b  CALLF 0x01fa:013b
  001b:0b30  MOV word ptr [BP + 0xfe9e],AX
  001b:0b34  CMP AX,-0x1
  001b:0b37  JLE 0x001b:0b57
  001b:0b39  CMP byte ptr [BP + 0xfeaf],0x1
  001b:0b3e  JNZ 0x001b:0b4b
  001b:0b40  LES BX,[BP + 0x8]
  001b:0b43  MOV byte ptr ES:[BX + 0xe8],0xff
  001b:0b49  JMP 0x001b:0b54
  001b:0b4b  LES BX,[BP + 0x8]
  001b:0b4e  MOV byte ptr ES:[BX + 0xe8],0x0
  001b:0b54  MOV AX,0x2
  001b:0b57  MOV SP,BP
  001b:0b59  POP BP
  001b:0b5a  POP DS
  001b:0b5b  RETF 0x4
