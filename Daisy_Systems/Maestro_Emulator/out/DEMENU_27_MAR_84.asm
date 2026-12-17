
FUN_005f_0002:
  005f:0002  PUSH BP
  005f:0003  MOV BP,SP
  005f:0005  SUB SP,0x8
  005f:0008  MOV AX,0xe
  005f:000b  MOV word ptr [BP + -0x6],AX
  005f:000e  LEA CX,[BP + -0x4]
  005f:0011  PUSH SS
  005f:0012  PUSH CX
  005f:0013  MOV DX,0x0
  005f:0016  PUSH DX
  005f:0017  PUSH AX
  005f:0018  MOV AX,0x0
  005f:001b  PUSH AX
  005f:001c  CALLF 0x01fa:0087
  005f:0021  MOV word ptr [BP + -0x8],AX
  005f:0024  CMP AX,-0x1
  005f:0027  JG 0x005f:002e
  005f:0029  MOV AX,0xfe05
  005f:002c  JMP 0x005f:004b
  005f:002e  MOV AL,0x0
  005f:0030  LES DI,[BP + -0x4]
  005f:0033  MOV CX,word ptr [BP + -0x6]
  005f:0036  CLD
  005f:0037  STOSB.REP ES:DI
  005f:0039  LES AX,[BP + -0x4]
  005f:003c  PUSH ES
  005f:003d  LES BX,[BP + 0x4]
  005f:0040  MOV word ptr ES:[BX],AX
  005f:0043  POP DX
  005f:0044  MOV word ptr ES:[BX + 0x2],DX
  005f:0048  MOV AX,0x2
  005f:004b  MOV SP,BP
  005f:004d  POP BP
  005f:004e  RET 0x8

DEMENU_27_MAR_84_0051:
  005f:0051  PUSH DS
  005f:0052  MOV DS,word ptr CS:[0x0]
  005f:0057  PUSH BP
  005f:0058  MOV BP,SP
  005f:005a  SUB SP,0x1c
  005f:005d  MOV AX,0x0
  005f:0060  MOV DX,AX
  005f:0062  LES BX,[BP + 0xc]
  005f:0065  MOV word ptr ES:[BX],AX
  005f:0068  MOV word ptr ES:[BX + 0x2],DX
  005f:006c  LES AX,[BP + 0x10]
  005f:006f  MOV DI,ES
  005f:0071  OR DI,AX
  005f:0073  JNZ 0x005f:0081
  005f:0075  PUSH ES
  005f:0076  PUSH AX
  005f:0077  LES BX,[BP + 0xc]
  005f:007a  PUSH ES
  005f:007b  PUSH BX
  005f:007c  CALL 0x005f:0002
  005f:007f  JMP 0x005f:00de
  005f:0081  LES BX,[BP + 0x10]
  005f:0084  MOV AX,word ptr ES:[BX + 0x6]
  005f:0088  MOV word ptr [BP + -0xc],AX
  005f:008b  MOV AX,word ptr ES:[BX + 0x4]
  005f:008f  MOV word ptr [BP + -0x8],AX
  005f:0092  CMP byte ptr [BP + 0xa],0x0
  005f:0096  JZ 0x005f:009b
  005f:0098  INC AX
  005f:0099  JMP 0x005f:009e
  005f:009b  MOV AX,word ptr [BP + -0x8]
  005f:009e  MOV word ptr [BP + -0xa],AX
  005f:00a1  CMP byte ptr [BP + 0x8],0x0
  005f:00a5  JZ 0x005f:00aa
  005f:00a7  INC word ptr [BP + -0xa]
  005f:00aa  MOV AX,word ptr [BP + -0xa]
  005f:00ad  ADD AX,0x2
  005f:00b0  MOV word ptr [BP + -0xe],AX
  005f:00b3  LES BX,[BP + 0x10]
  005f:00b6  MUL word ptr ES:[BX + 0x8]
  005f:00ba  ADD AX,0xe
  005f:00bd  MOV word ptr [BP + -0x2],AX
  005f:00c0  LEA CX,[BP + -0x6]
  005f:00c3  PUSH SS
  005f:00c4  PUSH CX
  005f:00c5  MOV DX,0x0
  005f:00c8  PUSH DX
  005f:00c9  PUSH AX
  005f:00ca  MOV AX,0x0
  005f:00cd  PUSH AX
  005f:00ce  CALLF 0x01fa:0087
  005f:00d3  MOV word ptr [BP + -0x1c],AX
  005f:00d6  CMP AX,-0x1
  005f:00d9  JG 0x005f:00e1
  005f:00db  MOV AX,0xfe05
  005f:00de  JMP 0x005f:020d
  005f:00e1  MOV AL,0x0
  005f:00e3  LES DI,[BP + -0x6]
  005f:00e6  MOV CX,word ptr [BP + -0x2]
  005f:00e9  CLD
  005f:00ea  STOSB.REP ES:DI
  005f:00ec  LES AX,[BP + -0x6]
  005f:00ef  PUSH ES
  005f:00f0  LES BX,[BP + 0xc]
  005f:00f3  MOV word ptr ES:[BX],AX
  005f:00f6  POP DX
  005f:00f7  MOV word ptr ES:[BX + 0x2],DX
  005f:00fb  MOV BX,AX
  005f:00fd  MOV AX,word ptr [BP + -0xa]
  005f:0100  MOV DX,ES
  005f:0102  MOV word ptr ES:[BX + 0x4],AX
  005f:0106  MOV SI,BX
  005f:0108  MOV AX,word ptr [BP + -0xe]
  005f:010b  MOV word ptr ES:[SI + 0x6],AX
  005f:010f  LES DI,[BP + 0x10]
  005f:0112  MOV AX,word ptr ES:[DI + 0x8]
  005f:0116  MOV DX,ES
  005f:0118  MOV word ptr ES:[BX + 0x8],AX
  005f:011c  MOV DI,BX
  005f:011e  MOV word ptr ES:[DI + 0xa],AX
  005f:0122  MOV word ptr ES:[BX + 0xc],0x0
  005f:0128  OR AX,AX
  005f:012a  JNZ 0x005f:013b
  005f:012c  MOV AX,0x0
  005f:012f  MOV CX,AX
  005f:0131  MOV word ptr ES:[BX],AX
  005f:0134  MOV word ptr ES:[BX + 0x2],CX
  005f:0138  JMP 0x005f:020a
  005f:013b  LES BX,[BP + -0x6]
  005f:013e  PUSH ES
  005f:013f  PUSH BX
  005f:0140  MOV AX,0xe
  005f:0143  PUSH AX
  005f:0144  CALLF 0x01e2:0002
  005f:0149  PUSH ES
  005f:014a  LES SI,[BP + -0x6]
  005f:014d  MOV word ptr ES:[SI],BX
  005f:0150  POP DX
  005f:0151  MOV word ptr ES:[SI + 0x2],DX
  005f:0155  LES BX,[BP + 0x10]
  005f:0158  LES AX,ES:[BX]
  005f:015b  MOV word ptr [BP + -0x12],AX
  005f:015e  MOV word ptr [BP + -0x10],ES
  005f:0161  LES BX,[BP + -0x6]
  005f:0164  LES AX,ES:[BX]
  005f:0167  MOV word ptr [BP + -0x16],AX
  005f:016a  MOV word ptr [BP + -0x14],ES
  005f:016d  MOV word ptr [BP + -0x18],0x0
  005f:0172  LES BX,[BP + 0x10]
  005f:0175  MOV AX,word ptr ES:[BX + 0x8]
  005f:0179  CMP AX,word ptr [BP + -0x18]
  005f:017c  JBE 0x005f:0138
  005f:017e  MOV AL,byte ptr [BP + 0xa]
  005f:0181  OR AL,AL
  005f:0183  JZ 0x005f:019d
  005f:0185  LES BX,[BP + -0x16]
  005f:0188  MOV byte ptr ES:[BX],AL
  005f:018b  LEA DI,[BX + 0x1]
  005f:018e  PUSH ES
  005f:018f  LES SI,[BP + -0x12]
  005f:0192  MOV CX,word ptr [BP + -0x8]
  005f:0195  PUSH DS
  005f:0196  PUSH ES
  005f:0197  MOV ES,word ptr [BP + -0x1e]
  005f:019a  POP DS
  005f:019b  JMP 0x005f:01ab
  005f:019d  LES SI,[BP + -0x12]
  005f:01a0  PUSH ES
  005f:01a1  LES DI,[BP + -0x16]
  005f:01a4  MOV CX,word ptr [BP + -0x8]
  005f:01a7  PUSH DS
  005f:01a8  MOV DS,word ptr [BP + -0x1e]
  005f:01ab  CLD
  005f:01ac  MOVSB.REP ES:DI,SI
  005f:01ae  POP DS
  005f:01af  POP CX
  005f:01b0  MOV AL,byte ptr [BP + 0x8]
  005f:01b3  OR AL,AL
  005f:01b5  JZ 0x005f:01de
  005f:01b7  LES DI,[BP + -0x16]
  005f:01ba  MOV AL,0x0
  005f:01bc  MOV CX,word ptr [BP + -0xa]
  005f:01bf  CLD
  005f:01c0  MOV DX,CX
  005f:01c2  JCXZ 0x005f:01ca
  005f:01c4  SCASB.REPNE ES:DI
  005f:01c6  JNZ 0x005f:01c0
  005f:01c8  SUB DX,CX
  005f:01ca  DEC DX
  005f:01cb  MOV word ptr [BP + -0x1a],DX
  005f:01ce  CMP DX,-0x1
  005f:01d1  JZ 0x005f:01de
  005f:01d3  MOV SI,DX
  005f:01d5  MOV AL,byte ptr [BP + 0x8]
  005f:01d8  LES BX,[BP + -0x16]
  005f:01db  MOV byte ptr ES:[BX + SI],AL
  005f:01de  INC word ptr [BP + -0x18]
  005f:01e1  LES BX,[BP + -0x12]
  005f:01e4  PUSH ES
  005f:01e5  PUSH BX
  005f:01e6  PUSH word ptr [BP + -0xc]
  005f:01e9  CALLF 0x01e2:0002
  005f:01ee  MOV word ptr [BP + -0x12],BX
  005f:01f1  MOV word ptr [BP + -0x10],ES
  005f:01f4  LES BX,[BP + -0x16]
  005f:01f7  PUSH ES
  005f:01f8  PUSH BX
  005f:01f9  PUSH word ptr [BP + -0xe]
  005f:01fc  CALLF 0x01e2:0002
  005f:0201  MOV word ptr [BP + -0x16],BX
  005f:0204  MOV word ptr [BP + -0x14],ES
  005f:0207  JMP 0x005f:0172
  005f:020a  MOV AX,0x2
  005f:020d  MOV SP,BP
  005f:020f  POP BP
  005f:0210  POP DS
  005f:0211  RETF 0xc

FUN_005f_0214:
  005f:0214  PUSH BP
  005f:0215  MOV BP,SP
  005f:0217  PUSH CX
  005f:0218  PUSH CX
  005f:0219  LES BX,[BP + 0x8]
  005f:021c  LES BX,ES:[BX + 0x2]
  005f:0220  MOV word ptr [BP + -0x4],BX
  005f:0223  MOV word ptr [BP + -0x2],ES
  005f:0226  LES BX,ES:[BX + 0x76]
  005f:022a  PUSH ES
  005f:022b  PUSH BX
  005f:022c  LES BX,[BP + 0x4]
  005f:022f  PUSH ES
  005f:0230  PUSH BX
  005f:0231  MOV AL,0x0
  005f:0233  PUSH AX
  005f:0234  MOV AL,0x1b
  005f:0236  PUSH AX
  005f:0237  CALLF 0x005f:0051
  005f:023c  MOV SP,BP
  005f:023e  POP BP
  005f:023f  RET 0x8

FUN_005f_0242:
  005f:0242  PUSH BP
  005f:0243  MOV BP,SP
  005f:0245  SUB SP,0xe
  005f:0248  MOV AX,0x0
  005f:024b  MOV DX,AX
  005f:024d  PUSH DX
  005f:024e  PUSH AX
  005f:024f  LES BX,[BP + 0x4]
  005f:0252  PUSH ES
  005f:0253  PUSH BX
  005f:0254  MOV AL,0x0
  005f:0256  PUSH AX
  005f:0257  PUSH AX
  005f:0258  CALLF 0x005f:0051
  005f:025d  MOV SP,BP
  005f:025f  POP BP
  005f:0260  RET 0x8

FUN_005f_0263:
  005f:0263  PUSH BP
  005f:0264  MOV BP,SP
  005f:0266  SUB SP,0xc
  005f:0269  LES BX,[BP + 0x8]
  005f:026c  LES BX,ES:[BX + 0x2]
  005f:0270  MOV word ptr [BP + -0x4],BX
  005f:0273  MOV word ptr [BP + -0x2],ES
  005f:0276  MOV AX,word ptr ES:[BX + 0x74]
  005f:027a  OR AX,word ptr ES:[BX + 0x72]
  005f:027e  JNZ 0x005f:0285
  005f:0280  MOV AX,0x2
  005f:0283  JMP 0x005f:02cd
  005f:0285  LES BX,[BP + -0x4]
  005f:0288  LES BX,ES:[BX + 0x72]
  005f:028c  PUSH ES
  005f:028d  PUSH BX
  005f:028e  LEA AX,[BP + -0x8]
  005f:0291  PUSH SS
  005f:0292  PUSH AX
  005f:0293  CALLF 0x00da:00f9
  005f:0298  MOV word ptr [BP + -0xa],AX
  005f:029b  CMP AX,-0x1
  005f:029e  JG 0x005f:02a5
  005f:02a0  MOV AX,0xfe01
  005f:02a3  JMP 0x005f:02cd
  005f:02a5  LES BX,[BP + -0x8]
  005f:02a8  PUSH ES
  005f:02a9  PUSH BX
  005f:02aa  LES BX,[BP + 0x4]
  005f:02ad  PUSH ES
  005f:02ae  PUSH BX
  005f:02af  MOV AL,0x2f
  005f:02b1  PUSH AX
  005f:02b2  MOV AL,0x94
  005f:02b4  PUSH AX
  005f:02b5  CALLF 0x005f:0051
  005f:02ba  MOV word ptr [BP + -0xa],AX
  005f:02bd  LES BX,[BP + -0x8]
  005f:02c0  PUSH ES
  005f:02c1  PUSH BX
  005f:02c2  CALLF 0x01fa:0090
  005f:02c7  MOV word ptr [BP + -0xc],AX
  005f:02ca  MOV AX,word ptr [BP + -0xa]
  005f:02cd  MOV SP,BP
  005f:02cf  POP BP
  005f:02d0  RET 0x8

FUN_005f_02d3:
  005f:02d3  PUSH BP
  005f:02d4  MOV BP,SP
  005f:02d6  SUB SP,0x18
  005f:02d9  LES BX,[BP + 0x8]
  005f:02dc  LES AX,ES:[BX + 0x74]
  005f:02e0  MOV word ptr [BP + -0x16],AX
  005f:02e3  MOV word ptr [BP + -0x14],ES
  005f:02e6  LES BX,[BP + 0x8]
  005f:02e9  LEA BX,[BX + 0x74]
  005f:02ec  MOV word ptr [BP + -0x12],BX
  005f:02ef  MOV word ptr [BP + -0x10],ES
  005f:02f2  LES SI,[BP + -0x16]
  005f:02f5  LEA AX,[SI + 0x5]
  005f:02f8  MOV word ptr [BP + -0xe],AX
  005f:02fb  MOV word ptr [BP + -0xc],ES
  005f:02fe  MOV word ptr [BP + -0xa],0xf
  005f:0303  MOV word ptr [BP + -0x8],0x1a
  005f:0308  LES BX,[BP + -0x12]
  005f:030b  MOV AX,word ptr ES:[BX + 0x8]
  005f:030f  MOV word ptr [BP + -0x6],AX
  005f:0312  MOV AX,word ptr ES:[BX + 0xa]
  005f:0316  MOV word ptr [BP + -0x4],AX
  005f:0319  MOV word ptr [BP + -0x2],0x0
  005f:031e  LEA AX,[BP + -0xe]
  005f:0321  PUSH SS
  005f:0322  PUSH AX
  005f:0323  LES BX,[BP + 0x4]
  005f:0326  PUSH ES
  005f:0327  PUSH BX
  005f:0328  MOV AL,0x2f
  005f:032a  PUSH AX
  005f:032b  MOV AL,0x94
  005f:032d  PUSH AX
  005f:032e  CALLF 0x005f:0051
  005f:0333  MOV SP,BP
  005f:0335  POP BP
  005f:0336  RET 0x8

FUN_005f_0339:
  005f:0339  PUSH BP
  005f:033a  MOV BP,SP
  005f:033c  SUB SP,0x1c
  005f:033f  MOV AX,0x0
  005f:0342  MOV DX,AX
  005f:0344  LES BX,[BP + 0x4]
  005f:0347  MOV word ptr ES:[BX],AX
  005f:034a  MOV word ptr ES:[BX + 0x2],DX
  005f:034e  LES BX,[BP + 0x8]
  005f:0351  LES AX,ES:[BX + 0xe0]
  005f:0356  MOV word ptr [BP + -0xe],AX
  005f:0359  MOV word ptr [BP + -0xc],ES
  005f:035c  MOV DI,ES
  005f:035e  OR DI,AX
  005f:0360  JZ 0x005f:0382
  005f:0362  MOV BX,AX
  005f:0364  MOV CX,word ptr ES:[BX + 0x8]
  005f:0368  MOV DX,0x3
  005f:036b  SUB CX,DX
  005f:036d  MOV word ptr [BP + -0x1a],CX
  005f:0370  MOV AX,word ptr ES:[BX + 0x4]
  005f:0374  PUSH AX
  005f:0375  ADD AX,DX
  005f:0377  MUL CX
  005f:0379  ADD AX,0xe
  005f:037c  MOV word ptr [BP + -0x6],AX
  005f:037f  POP AX
  005f:0380  JMP 0x005f:038d
  005f:0382  MOV AX,0x0
  005f:0385  MOV word ptr [BP + -0x1a],AX
  005f:0388  MOV word ptr [BP + -0x6],0xe
  005f:038d  MOV word ptr [BP + -0x14],AX
  005f:0390  LEA AX,[BP + -0x4]
  005f:0393  PUSH SS
  005f:0394  PUSH AX
  005f:0395  MOV AX,word ptr [BP + -0x6]
  005f:0398  MOV DX,0x0
  005f:039b  PUSH DX
  005f:039c  PUSH AX
  005f:039d  MOV AX,0x0
  005f:03a0  PUSH AX
  005f:03a1  CALLF 0x01fa:0087
  005f:03a6  MOV word ptr [BP + -0x1c],AX
  005f:03a9  CMP AX,-0x1
  005f:03ac  JG 0x005f:03b4
  005f:03ae  MOV AX,0xfe05
  005f:03b1  JMP 0x005f:04d7
  005f:03b4  MOV AL,0x0
  005f:03b6  LES DI,[BP + -0x4]
  005f:03b9  MOV CX,word ptr [BP + -0x6]
  005f:03bc  CLD
  005f:03bd  STOSB.REP ES:DI
  005f:03bf  LES BX,[BP + -0x4]
  005f:03c2  PUSH ES
  005f:03c3  PUSH BX
  005f:03c4  MOV AX,0xe
  005f:03c7  PUSH AX
  005f:03c8  CALLF 0x01e2:0002
  005f:03cd  PUSH ES
  005f:03ce  LES SI,[BP + -0x4]
  005f:03d1  MOV word ptr ES:[SI],BX
  005f:03d4  POP DX
  005f:03d5  MOV word ptr ES:[SI + 0x2],DX
  005f:03d9  MOV AX,word ptr [BP + -0x14]
  005f:03dc  INC AX
  005f:03dd  MOV word ptr ES:[SI + 0x4],AX
  005f:03e1  MOV AX,word ptr [BP + -0x14]
  005f:03e4  ADD AX,0x3
  005f:03e7  MOV word ptr ES:[SI + 0x6],AX
  005f:03eb  MOV AX,word ptr [BP + -0x1a]
  005f:03ee  MOV word ptr ES:[SI + 0x8],AX
  005f:03f2  MOV word ptr ES:[SI + 0xa],AX
  005f:03f6  MOV word ptr ES:[SI + 0xc],0x0
  005f:03fc  MOV AX,word ptr [BP + -0xc]
  005f:03ff  OR AX,word ptr [BP + -0xe]
  005f:0402  JNZ 0x005f:040e
  005f:0404  PUSH ES
  005f:0405  LES BX,[BP + 0x4]
  005f:0408  MOV word ptr ES:[BX],SI
  005f:040b  JMP 0x005f:04cf
  005f:040e  LES BX,[BP + -0x4]
  005f:0411  LES AX,ES:[BX]
  005f:0414  MOV word ptr [BP + -0xa],AX
  005f:0417  MOV word ptr [BP + -0x8],ES
  005f:041a  LES BX,[BP + -0xe]
  005f:041d  LES AX,ES:[BX]
  005f:0420  MOV word ptr [BP + -0x12],AX
  005f:0423  MOV word ptr [BP + -0x10],ES
  005f:0426  MOV word ptr [BP + -0x16],0x0
  005f:042b  LES BX,[BP + -0xe]
  005f:042e  MOV AX,word ptr [BP + -0x16]
  005f:0431  CMP word ptr ES:[BX + 0x8],AX
  005f:0435  JA 0x005f:043a
  005f:0437  JMP 0x005f:04c5
  005f:043a  CMP word ptr [BP + -0x1a],0x0
  005f:043e  JNZ 0x005f:0443
  005f:0440  JMP 0x005f:04c5
  005f:0443  CMP AX,0x1
  005f:0446  JZ 0x005f:04a8
  005f:0448  CMP AX,0x5
  005f:044b  JZ 0x005f:04a8
  005f:044d  CMP AX,0x9
  005f:0450  JZ 0x005f:04a8
  005f:0452  LES DI,[BP + -0x12]
  005f:0455  MOV AL,0x20
  005f:0457  MOV CX,word ptr [BP + -0x14]
  005f:045a  CLD
  005f:045b  MOV DX,CX
  005f:045d  JCXZ 0x005f:0465
  005f:045f  SCASB.REPNE ES:DI
  005f:0461  JNZ 0x005f:045b
  005f:0463  SUB DX,CX
  005f:0465  DEC DX
  005f:0466  MOV word ptr [BP + -0x18],DX
  005f:0469  CMP DX,-0x1
  005f:046c  JNZ 0x005f:0474
  005f:046e  MOV AX,word ptr [BP + -0x14]
  005f:0471  MOV word ptr [BP + -0x18],AX
  005f:0474  LES SI,[BP + -0x12]
  005f:0477  PUSH ES
  005f:0478  LES DI,[BP + -0xa]
  005f:047b  MOV CX,word ptr [BP + -0x18]
  005f:047e  PUSH DS
  005f:047f  MOV DS,word ptr [BP + -0x1e]
  005f:0482  CLD
  005f:0483  MOVSB.REP ES:DI,SI
  005f:0485  POP DS
  005f:0486  POP CX
  005f:0487  LES BX,[BP + -0xa]
  005f:048a  MOV SI,word ptr [BP + -0x18]
  005f:048d  MOV byte ptr ES:[BX + SI],0xb3
  005f:0491  PUSH ES
  005f:0492  PUSH BX
  005f:0493  LES BX,[BP + -0x4]
  005f:0496  PUSH word ptr ES:[BX + 0x6]
  005f:049a  CALLF 0x01e2:0002
  005f:049f  MOV word ptr [BP + -0xa],BX
  005f:04a2  MOV word ptr [BP + -0x8],ES
  005f:04a5  DEC word ptr [BP + -0x1a]
  005f:04a8  LES BX,[BP + -0x12]
  005f:04ab  PUSH ES
  005f:04ac  PUSH BX
  005f:04ad  LES BX,[BP + -0xe]
  005f:04b0  PUSH word ptr ES:[BX + 0x6]
  005f:04b4  CALLF 0x01e2:0002
  005f:04b9  MOV word ptr [BP + -0x12],BX
  005f:04bc  MOV word ptr [BP + -0x10],ES
  005f:04bf  INC word ptr [BP + -0x16]
  005f:04c2  JMP 0x005f:042b
  005f:04c5  LES AX,[BP + -0x4]
  005f:04c8  PUSH ES
  005f:04c9  LES BX,[BP + 0x4]
  005f:04cc  MOV word ptr ES:[BX],AX
  005f:04cf  POP DX
  005f:04d0  MOV word ptr ES:[BX + 0x2],DX
  005f:04d4  MOV AX,0x2
  005f:04d7  MOV SP,BP
  005f:04d9  POP BP
  005f:04da  RET 0x8

FUN_005f_04dd:
  005f:04dd  PUSH BP
  005f:04de  MOV BP,SP
  005f:04e0  PUSH CX
  005f:04e1  PUSH CX
  005f:04e2  LES BX,[BP + 0x8]
  005f:04e5  LES BX,ES:[BX + 0x2]
  005f:04e9  MOV word ptr [BP + -0x4],BX
  005f:04ec  MOV word ptr [BP + -0x2],ES
  005f:04ef  LES BX,ES:[BX + 0x7a]
  005f:04f3  PUSH ES
  005f:04f4  PUSH BX
  005f:04f5  LES BX,[BP + 0x4]
  005f:04f8  PUSH ES
  005f:04f9  PUSH BX
  005f:04fa  MOV AL,0x2f
  005f:04fc  PUSH AX
  005f:04fd  MOV AL,0x94
  005f:04ff  PUSH AX
  005f:0500  CALLF 0x005f:0051
  005f:0505  MOV SP,BP
  005f:0507  POP BP
  005f:0508  RET 0x8

FUN_005f_050b:
  005f:050b  PUSH BP
  005f:050c  MOV BP,SP
  005f:050e  SUB SP,0xc
  005f:0511  LES BX,[BP + 0x8]
  005f:0514  LES BX,ES:[BX + 0x2]
  005f:0518  MOV word ptr [BP + -0x4],BX
  005f:051b  MOV word ptr [BP + -0x2],ES
  005f:051e  MOV AX,word ptr ES:[BX + 0x98]
  005f:0523  OR AX,word ptr ES:[BX + 0x96]
  005f:0528  JNZ 0x005f:052f
  005f:052a  MOV AX,0x2
  005f:052d  JMP 0x005f:0578
  005f:052f  LES BX,[BP + -0x4]
  005f:0532  LES BX,ES:[BX + 0x96]
  005f:0537  PUSH ES
  005f:0538  PUSH BX
  005f:0539  LEA AX,[BP + -0x8]
  005f:053c  PUSH SS
  005f:053d  PUSH AX
  005f:053e  CALLF 0x00da:00f9
  005f:0543  MOV word ptr [BP + -0xa],AX
  005f:0546  CMP AX,-0x1
  005f:0549  JG 0x005f:0550
  005f:054b  MOV AX,0xfe01
  005f:054e  JMP 0x005f:0578
  005f:0550  LES BX,[BP + -0x8]
  005f:0553  PUSH ES
  005f:0554  PUSH BX
  005f:0555  LES BX,[BP + 0x4]
  005f:0558  PUSH ES
  005f:0559  PUSH BX
  005f:055a  MOV AL,0x0
  005f:055c  PUSH AX
  005f:055d  MOV AL,0xb3
  005f:055f  PUSH AX
  005f:0560  CALLF 0x005f:0051
  005f:0565  MOV word ptr [BP + -0xa],AX
  005f:0568  LES BX,[BP + -0x8]
  005f:056b  PUSH ES
  005f:056c  PUSH BX
  005f:056d  CALLF 0x01fa:0090
  005f:0572  MOV word ptr [BP + -0xc],AX
  005f:0575  MOV AX,word ptr [BP + -0xa]
  005f:0578  MOV SP,BP
  005f:057a  POP BP
  005f:057b  RET 0x8

FUN_005f_057e:
  005f:057e  PUSH BP
  005f:057f  MOV BP,SP
  005f:0581  SUB SP,0x10
  005f:0584  CMP byte ptr [BP + 0x4],0xe
  005f:0588  JC 0x005f:058d
  005f:058a  JMP 0x005f:06bf
  005f:058d  MOV AX,0x0
  005f:0590  MOV DX,AX
  005f:0592  MOV word ptr [BP + -0x8],AX
  005f:0595  MOV word ptr [BP + -0x6],DX
  005f:0598  LES BX,[BP + 0x6]
  005f:059b  LES AX,ES:[BX + 0xe9]
  005f:05a0  MOV word ptr [BP + -0xc],AX
  005f:05a3  MOV word ptr [BP + -0xa],ES
  005f:05a6  LES BX,[BP + 0x6]
  005f:05a9  LES BX,ES:[BX + 0x2]
  005f:05ad  MOV word ptr [BP + -0x4],BX
  005f:05b0  MOV word ptr [BP + -0x2],ES
  005f:05b3  CMP byte ptr ES:[BX],0xff
  005f:05b7  JNZ 0x005f:061a
  005f:05b9  MOV BL,byte ptr [BP + 0x4]
  005f:05bc  MOV BH,0x0
  005f:05be  SHL BX,0x1
  005f:05c0  JMP word ptr CS:[BX + 0x5c5]
  005f:05e1  MOV byte ptr [BP + -0xf],0x6
  005f:05e5  LES BX,[BP + 0x6]
  005f:05e8  PUSH ES
  005f:05e9  PUSH BX
  005f:05ea  LEA AX,[BP + -0x8]
  005f:05ed  PUSH SS
  005f:05ee  PUSH AX
  005f:05ef  CALL 0x005f:0214
  005f:05f2  JMP 0x005f:0618
  005f:05f4  MOV byte ptr [BP + -0xf],0x7
  005f:05f8  LES BX,[BP + 0x6]
  005f:05fb  PUSH ES
  005f:05fc  PUSH BX
  005f:05fd  LEA AX,[BP + -0x8]
  005f:0600  PUSH SS
  005f:0601  PUSH AX
  005f:0602  CALL 0x005f:0242
  005f:0605  JMP 0x005f:05f2
  005f:0607  MOV byte ptr [BP + -0xf],0xc
  005f:060b  LES BX,[BP + 0x6]
  005f:060e  PUSH ES
  005f:060f  PUSH BX
  005f:0610  LEA AX,[BP + -0x8]
  005f:0613  PUSH SS
  005f:0614  PUSH AX
  005f:0615  CALL 0x005f:0339
  005f:0618  JMP 0x005f:068c
  005f:061a  MOV BL,byte ptr [BP + 0x4]
  005f:061d  MOV BH,0x0
  005f:061f  SHL BX,0x1
  005f:0621  JMP word ptr CS:[BX + 0x626]
  005f:0642  MOV byte ptr [BP + -0xf],0x8
  005f:0646  LES BX,[BP + 0x6]
  005f:0649  PUSH ES
  005f:064a  PUSH BX
  005f:064b  LEA AX,[BP + -0x8]
  005f:064e  PUSH SS
  005f:064f  PUSH AX
  005f:0650  CALL 0x005f:0263
  005f:0653  JMP 0x005f:068c
  005f:0655  MOV byte ptr [BP + -0xf],0x9
  005f:0659  LES BX,[BP + 0x6]
  005f:065c  PUSH ES
  005f:065d  PUSH BX
  005f:065e  LEA AX,[BP + -0x8]
  005f:0661  PUSH SS
  005f:0662  PUSH AX
  005f:0663  CALL 0x005f:050b
  005f:0666  JMP 0x005f:068c
  005f:0668  MOV byte ptr [BP + -0xf],0xb
  005f:066c  LES BX,[BP + 0x6]
  005f:066f  PUSH ES
  005f:0670  PUSH BX
  005f:0671  LEA AX,[BP + -0x8]
  005f:0674  PUSH SS
  005f:0675  PUSH AX
  005f:0676  CALL 0x005f:02d3
  005f:0679  JMP 0x005f:068c
  005f:067b  MOV byte ptr [BP + -0xf],0xd
  005f:067f  LES BX,[BP + 0x6]
  005f:0682  PUSH ES
  005f:0683  PUSH BX
  005f:0684  LEA AX,[BP + -0x8]
  005f:0687  PUSH SS
  005f:0688  PUSH AX
  005f:0689  CALL 0x005f:04dd
  005f:068c  MOV word ptr [BP + -0xe],AX
  005f:068f  MOV AX,word ptr [BP + -0xe]
  005f:0692  CMP AX,-0x1
  005f:0695  JLE 0x005f:06c2
  005f:0697  MOV AL,0x3
  005f:0699  MOV byte ptr [BP + -0x10],AL
  005f:069c  LES BX,[BP + -0xc]
  005f:069f  LES BX,ES:[BX]
  005f:06a2  PUSH ES
  005f:06a3  PUSH BX
  005f:06a4  PUSH AX
  005f:06a5  PUSH word ptr [BP + -0xf]
  005f:06a8  LES BX,[BP + -0x8]
  005f:06ab  PUSH ES
  005f:06ac  PUSH BX
  005f:06ad  CALLF 0x00e4:092c
  005f:06b2  MOV word ptr [BP + -0xe],AX
  005f:06b5  CMP AX,-0x1
  005f:06b8  JG 0x005f:06bf
  005f:06ba  MOV AX,0xfe06
  005f:06bd  JMP 0x005f:06c2
  005f:06bf  MOV AX,0x2
  005f:06c2  MOV SP,BP
  005f:06c4  POP BP
  005f:06c5  RET 0x6

DEMENU_27_MAR_84_06c8:
  005f:06c8  PUSH DS
  005f:06c9  MOV DS,word ptr CS:[0x0]
  005f:06ce  PUSH BP
  005f:06cf  MOV BP,SP
  005f:06d1  SUB SP,0xe
  005f:06d4  LES BX,[BP + 0xa]
  005f:06d7  LES BX,ES:[BX + 0xe9]
  005f:06dc  MOV word ptr [BP + -0x4],BX
  005f:06df  MOV word ptr [BP + -0x2],ES
  005f:06e2  MOV AX,word ptr ES:[BX + 0x2]
  005f:06e6  OR AX,word ptr ES:[BX]
  005f:06e9  JZ 0x005f:0763
  005f:06eb  CMP byte ptr ES:[BX + 0x18],0xff
  005f:06f0  JZ 0x005f:0763
  005f:06f2  CMP byte ptr [BP + 0x8],0xe
  005f:06f6  JNC 0x005f:0763
  005f:06f8  LES BX,[BP + 0xa]
  005f:06fb  PUSH ES
  005f:06fc  PUSH BX
  005f:06fd  LEA AX,[BP + -0xa]
  005f:0700  PUSH SS
  005f:0701  PUSH AX
  005f:0702  CALLF 0x0085:040b
  005f:0707  MOV word ptr [BP + -0xc],AX
  005f:070a  CMP AX,-0x1
  005f:070d  JG 0x005f:071a
  005f:070f  LES BX,[BP + 0xa]
  005f:0712  PUSH ES
  005f:0713  PUSH BX
  005f:0714  PUSH AX
  005f:0715  CALLF 0x0182:0002
  005f:071a  LES BX,[BP + 0xa]
  005f:071d  PUSH ES
  005f:071e  PUSH BX
  005f:071f  PUSH word ptr [BP + 0x8]
  005f:0722  CALL 0x005f:057e
  005f:0725  MOV word ptr [BP + -0xc],AX
  005f:0728  CMP AX,-0x1
  005f:072b  JLE 0x005f:0766
  005f:072d  MOV AL,byte ptr [BP + 0x8]
  005f:0730  MOV AH,0x0
  005f:0732  MOV SI,AX
  005f:0734  LES BX,[BP + -0x4]
  005f:0737  MOV byte ptr ES:[BX + SI + 0x5],0x0
  005f:073c  LES BX,[BP + 0xa]
  005f:073f  PUSH ES
  005f:0740  PUSH BX
  005f:0741  LEA AX,[BP + -0xa]
  005f:0744  PUSH SS
  005f:0745  PUSH AX
  005f:0746  LEA AX,[BP + -0xd]
  005f:0749  PUSH SS
  005f:074a  PUSH AX
  005f:074b  CALLF 0x0085:05b1
  005f:0750  MOV word ptr [BP + -0xc],AX
  005f:0753  CMP AX,-0x1
  005f:0756  JG 0x005f:0763
  005f:0758  LES BX,[BP + 0xa]
  005f:075b  PUSH ES
  005f:075c  PUSH BX
  005f:075d  PUSH AX
  005f:075e  CALLF 0x0182:0002
  005f:0763  MOV AX,0x2
  005f:0766  MOV SP,BP
  005f:0768  POP BP
  005f:0769  POP DS
  005f:076a  RETF 0x6

DEMENU_27_MAR_84_076d:
  005f:076d  PUSH DS
  005f:076e  MOV DS,word ptr CS:[0x0]
  005f:0773  PUSH BP
  005f:0774  MOV BP,SP
  005f:0776  SUB SP,0xa
  005f:0779  LES BX,[BP + 0x8]
  005f:077c  LES BX,ES:[BX + 0xe9]
  005f:0781  MOV word ptr [BP + -0x4],BX
  005f:0784  MOV word ptr [BP + -0x2],ES
  005f:0787  MOV AX,word ptr ES:[BX + 0x2]
  005f:078b  OR AX,word ptr ES:[BX]
  005f:078e  JZ 0x005f:0797
  005f:0790  CMP byte ptr ES:[BX + 0x18],0xff
  005f:0795  JNZ 0x005f:079c
  005f:0797  MOV AX,0x2
  005f:079a  JMP 0x005f:07dc
  005f:079c  MOV word ptr [BP + -0x8],0x2
  005f:07a1  MOV word ptr [BP + -0x6],0x0
  005f:07a6  MOV AX,word ptr [BP + -0x6]
  005f:07a9  CMP AX,0xd
  005f:07ac  JA 0x005f:07d9
  005f:07ae  MOV SI,AX
  005f:07b0  LES BX,[BP + -0x4]
  005f:07b3  CMP byte ptr ES:[BX + SI + 0x5],0xff
  005f:07b8  JNZ 0x005f:07d4
  005f:07ba  MOV byte ptr ES:[BX + SI + 0x5],0x0
  005f:07bf  LES BX,[BP + 0x8]
  005f:07c2  PUSH ES
  005f:07c3  PUSH BX
  005f:07c4  PUSH AX
  005f:07c5  CALL 0x005f:057e
  005f:07c8  MOV word ptr [BP + -0xa],AX
  005f:07cb  CMP word ptr [BP + -0x8],0x2
  005f:07cf  JL 0x005f:07d4
  005f:07d1  MOV word ptr [BP + -0x8],AX
  005f:07d4  INC word ptr [BP + -0x6]
  005f:07d7  JNZ 0x005f:07a6
  005f:07d9  MOV AX,word ptr [BP + -0x8]
  005f:07dc  MOV SP,BP
  005f:07de  POP BP
  005f:07df  POP DS
  005f:07e0  RETF 0x4

DEMENU_27_MAR_84_07e3:
  005f:07e3  PUSH DS
  005f:07e4  MOV DS,word ptr CS:[0x0]
  005f:07e9  PUSH BP
  005f:07ea  MOV BP,SP
  005f:07ec  SUB SP,0x20
  005f:07ef  LES BX,[BP + 0x8]
  005f:07f2  PUSH ES
  005f:07f3  PUSH BX
  005f:07f4  MOV AX,0x75
  005f:07f7  PUSH DS
  005f:07f8  PUSH AX
  005f:07f9  MOV AL,0x42
  005f:07fb  PUSH AX
  005f:07fc  LEA AX,[BP + -0x1e]
  005f:07ff  PUSH SS
  005f:0800  PUSH AX
  005f:0801  CALLF 0x0019:0239
  005f:0806  MOV word ptr [BP + -0x1a],AX
  005f:0809  CMP AX,-0x1
  005f:080c  JLE 0x005f:0817
  005f:080e  MOV AL,0x2
  005f:0810  CMP byte ptr [BP + -0x1e],AL
  005f:0813  JNC 0x005f:081a
  005f:0815  MOV AH,0x0
  005f:0817  JMP 0x005f:0959
  005f:081a  LES BX,[BP + 0x8]
  005f:081d  LES BX,ES:[BX + 0xe9]
  005f:0822  MOV word ptr [BP + -0x4],BX
  005f:0825  MOV word ptr [BP + -0x2],ES
  005f:0828  MOV AX,word ptr ES:[BX + 0x2]
  005f:082c  OR AX,word ptr ES:[BX]
  005f:082f  JZ 0x005f:0836
  005f:0831  CMP byte ptr ES:[BX + 0x18],0xff
  005f:0836  JNZ 0x005f:083b
  005f:0838  JMP 0x005f:0956
  005f:083b  LES BX,[BP + -0x4]
  005f:083e  MOV byte ptr ES:[BX + 0x17],0xff
  005f:0843  LES BX,[BP + 0x8]
  005f:0846  LES AX,ES:[BX + 0x2]
  005f:084a  MOV word ptr [BP + -0x8],AX
  005f:084d  MOV word ptr [BP + -0x6],ES
  005f:0850  MOV byte ptr [BP + -0x1d],0x0
  005f:0854  LES BX,[BP + 0x8]
  005f:0857  PUSH ES
  005f:0858  PUSH BX
  005f:0859  LEA AX,[BP + -0xe]
  005f:085c  PUSH SS
  005f:085d  PUSH AX
  005f:085e  CALLF 0x0085:040b
  005f:0863  MOV word ptr [BP + -0x1a],AX
  005f:0866  CMP AX,-0x1
  005f:0869  JG 0x005f:086e
  005f:086b  JMP 0x005f:08fa
  005f:086e  LES BX,[BP + -0x8]
  005f:0871  MOV AL,byte ptr ES:[BX + 0x58]
  005f:0875  CMP AL,byte ptr [BP + -0xe]
  005f:0878  JNZ 0x005f:0883
  005f:087a  MOV AL,byte ptr ES:[BX + 0x59]
  005f:087e  CMP AL,byte ptr [BP + -0xd]
  005f:0881  JZ 0x005f:08a5
  005f:0883  MOV AL,0xff
  005f:0885  MOV byte ptr [BP + -0x1d],AL
  005f:0888  LES BX,[BP + -0x4]
  005f:088b  LES BX,ES:[BX]
  005f:088e  PUSH ES
  005f:088f  PUSH BX
  005f:0890  MOV DI,0x5
  005f:0893  PUSH DI
  005f:0894  PUSH AX
  005f:0895  CALLF 0x00e4:1432
  005f:089a  MOV word ptr [BP + -0x1a],AX
  005f:089d  CMP AX,-0x1
  005f:08a0  JG 0x005f:08a5
  005f:08a2  JMP 0x005f:0951
  005f:08a5  MOV AL,0x0
  005f:08a7  LEA DI,[BP + -0x18]
  005f:08aa  MOV CX,0xa
  005f:08ad  PUSH SS
  005f:08ae  POP ES
  005f:08af  CLD
  005f:08b0  STOSB.REP ES:DI
  005f:08b2  LES BX,[BP + 0x8]
  005f:08b5  PUSH ES
  005f:08b6  PUSH BX
  005f:08b7  LEA AX,[BP + -0x18]
  005f:08ba  PUSH SS
  005f:08bb  PUSH AX
  005f:08bc  CALLF 0x0085:00e2
  005f:08c1  MOV word ptr [BP + -0x1c],AX
  005f:08c4  MOV word ptr [BP + -0x18],0x0
  005f:08c9  LES BX,[BP + 0x8]
  005f:08cc  PUSH ES
  005f:08cd  PUSH BX
  005f:08ce  CALLF 0x005f:076d
  005f:08d3  MOV word ptr [BP + -0x1a],AX
  005f:08d6  LES BX,[BP + -0x4]
  005f:08d9  LES BX,ES:[BX]
  005f:08dc  PUSH ES
  005f:08dd  PUSH BX
  005f:08de  MOV AL,0x3
  005f:08e0  PUSH AX
  005f:08e1  MOV AX,0x84
  005f:08e4  PUSH DS
  005f:08e5  PUSH AX
  005f:08e6  CALLF 0x00e4:04b7
  005f:08eb  MOV word ptr [BP + -0x1c],AX
  005f:08ee  MOV CX,0xffff
  005f:08f1  CMP word ptr [BP + -0x1a],CX
  005f:08f4  JLE 0x005f:08fa
  005f:08f6  CMP AX,CX
  005f:08f8  JG 0x005f:08ff
  005f:08fa  MOV AX,0xfe0c
  005f:08fd  JMP 0x005f:0959
  005f:08ff  LES BX,[BP + 0x8]
  005f:0902  PUSH ES
  005f:0903  PUSH BX
  005f:0904  LEA AX,[BP + -0x18]
  005f:0907  PUSH SS
  005f:0908  PUSH AX
  005f:0909  CALLF 0x0085:022b
  005f:090e  MOV word ptr [BP + -0x1c],AX
  005f:0911  CMP byte ptr [BP + -0x1d],0x0
  005f:0915  JNZ 0x005f:0935
  005f:0917  LES BX,[BP + 0x8]
  005f:091a  PUSH ES
  005f:091b  PUSH BX
  005f:091c  LEA AX,[BP + -0xe]
  005f:091f  PUSH SS
  005f:0920  PUSH AX
  005f:0921  LEA AX,[BP + -0x1f]
  005f:0924  PUSH SS
  005f:0925  PUSH AX
  005f:0926  CALLF 0x0085:05b1
  005f:092b  MOV word ptr [BP + -0x1a],AX
  005f:092e  CMP AX,-0x1
  005f:0931  JG 0x005f:0956
  005f:0933  JMP 0x005f:0959
  005f:0935  LES BX,[BP + -0x4]
  005f:0938  LES BX,ES:[BX]
  005f:093b  PUSH ES
  005f:093c  PUSH BX
  005f:093d  MOV AX,0x5
  005f:0940  PUSH AX
  005f:0941  MOV AL,0x0
  005f:0943  PUSH AX
  005f:0944  CALLF 0x00e4:1432
  005f:0949  MOV word ptr [BP + -0x1a],AX
  005f:094c  CMP AX,-0x1
  005f:094f  JG 0x005f:0956
  005f:0951  MOV AX,0xfdfe
  005f:0954  JMP 0x005f:0959
  005f:0956  MOV AX,0x2
  005f:0959  MOV SP,BP
  005f:095b  POP BP
  005f:095c  POP DS
  005f:095d  RETF 0x4

DEMENU_27_MAR_84_0960:
  005f:0960  PUSH DS
  005f:0961  MOV DS,word ptr CS:[0x0]
  005f:0966  PUSH BP
  005f:0967  MOV BP,SP
  005f:0969  SUB SP,0x34
  005f:096c  LES BX,[BP + 0x8]
  005f:096f  PUSH ES
  005f:0970  PUSH BX
  005f:0971  MOV AX,0x85
  005f:0974  PUSH DS
  005f:0975  PUSH AX
  005f:0976  MOV AL,0x42
  005f:0978  PUSH AX
  005f:0979  LEA AX,[BP + -0x32]
  005f:097c  PUSH SS
  005f:097d  PUSH AX
  005f:097e  CALLF 0x0019:0239
  005f:0983  MOV word ptr [BP + -0x1e],AX
  005f:0986  CMP AX,-0x1
  005f:0989  JLE 0x005f:0994
  005f:098b  MOV AL,0x2
  005f:098d  CMP byte ptr [BP + -0x32],AL
  005f:0990  JNC 0x005f:0997
  005f:0992  MOV AH,0x0
  005f:0994  JMP 0x005f:0b2c
  005f:0997  LES BX,[BP + 0x8]
  005f:099a  LES AX,ES:[BX + 0x2]
  005f:099e  MOV word ptr [BP + -0x8],AX
  005f:09a1  MOV word ptr [BP + -0x6],ES
  005f:09a4  LES BX,[BP + 0x8]
  005f:09a7  LES BX,ES:[BX + 0xe9]
  005f:09ac  MOV word ptr [BP + -0xc],BX
  005f:09af  MOV word ptr [BP + -0xa],ES
  005f:09b2  MOV AX,word ptr ES:[BX + 0x2]
  005f:09b6  OR AX,word ptr ES:[BX]
  005f:09b9  JZ 0x005f:09c0
  005f:09bb  CMP byte ptr ES:[BX + 0x18],0xff
  005f:09c0  JNZ 0x005f:09c5
  005f:09c2  JMP 0x005f:0b29
  005f:09c5  LES BX,[BP + -0xc]
  005f:09c8  MOV byte ptr ES:[BX + 0x17],0xff
  005f:09cd  MOV byte ptr [BP + -0x31],0x0
  005f:09d1  LES BX,[BP + 0x8]
  005f:09d4  PUSH ES
  005f:09d5  PUSH BX
  005f:09d6  LEA AX,[BP + -0x12]
  005f:09d9  PUSH SS
  005f:09da  PUSH AX
  005f:09db  CALLF 0x0085:040b
  005f:09e0  MOV word ptr [BP + -0x1e],AX
  005f:09e3  CMP AX,-0x1
  005f:09e6  JLE 0x005f:0994
  005f:09e8  LES BX,[BP + -0x8]
  005f:09eb  MOV AL,byte ptr ES:[BX + 0x58]
  005f:09ef  CMP AL,byte ptr [BP + -0x12]
  005f:09f2  JNZ 0x005f:09fd
  005f:09f4  MOV AL,byte ptr ES:[BX + 0x59]
  005f:09f8  CMP AL,byte ptr [BP + -0x11]
  005f:09fb  JZ 0x005f:0a1f
  005f:09fd  MOV AL,0xff
  005f:09ff  MOV byte ptr [BP + -0x31],AL
  005f:0a02  LES BX,[BP + -0xc]
  005f:0a05  LES BX,ES:[BX]
  005f:0a08  PUSH ES
  005f:0a09  PUSH BX
  005f:0a0a  MOV DI,0x5
  005f:0a0d  PUSH DI
  005f:0a0e  PUSH AX
  005f:0a0f  CALLF 0x00e4:1432
  005f:0a14  MOV word ptr [BP + -0x1e],AX
  005f:0a17  CMP AX,-0x1
  005f:0a1a  JG 0x005f:0a1f
  005f:0a1c  JMP 0x005f:0ad1
  005f:0a1f  MOV AL,0x0
  005f:0a21  LEA DI,[BP + -0x1c]
  005f:0a24  MOV CX,0xa
  005f:0a27  PUSH SS
  005f:0a28  POP ES
  005f:0a29  CLD
  005f:0a2a  STOSB.REP ES:DI
  005f:0a2c  LES BX,[BP + 0x8]
  005f:0a2f  PUSH ES
  005f:0a30  PUSH BX
  005f:0a31  LEA AX,[BP + -0x1c]
  005f:0a34  PUSH SS
  005f:0a35  PUSH AX
  005f:0a36  CALLF 0x0085:00e2
  005f:0a3b  MOV word ptr [BP + -0x20],AX
  005f:0a3e  MOV word ptr [BP + -0x1c],0x0
  005f:0a43  LES BX,[BP + -0x8]
  005f:0a46  LES BX,ES:[BX + 0x7]
  005f:0a4a  MOV word ptr [BP + -0x4],BX
  005f:0a4d  MOV word ptr [BP + -0x2],ES
  005f:0a50  MOV CL,byte ptr ES:[BX + 0xe]
  005f:0a54  MOV CH,0x0
  005f:0a56  MOV byte ptr [BP + -0x2f],CL
  005f:0a59  LEA DI,[BP + -0x2e]
  005f:0a5c  MOV SI,BX
  005f:0a5e  PUSH DS
  005f:0a5f  PUSH ES
  005f:0a60  PUSH SS
  005f:0a61  POP ES
  005f:0a62  POP DS
  005f:0a63  CLD
  005f:0a64  MOVSB.REP ES:DI,SI
  005f:0a66  POP DS
  005f:0a67  LES BX,[BP + 0x8]
  005f:0a6a  PUSH ES
  005f:0a6b  PUSH BX
  005f:0a6c  CALLF 0x005f:076d
  005f:0a71  MOV word ptr [BP + -0x1e],AX
  005f:0a74  LES BX,[BP + -0xc]
  005f:0a77  LES BX,ES:[BX]
  005f:0a7a  PUSH ES
  005f:0a7b  PUSH BX
  005f:0a7c  MOV AL,0x1
  005f:0a7e  PUSH AX
  005f:0a7f  LEA AX,[BP + -0x2f]
  005f:0a82  PUSH SS
  005f:0a83  PUSH AX
  005f:0a84  CALLF 0x00e4:04b7
  005f:0a89  MOV word ptr [BP + -0x20],AX
  005f:0a8c  MOV CX,0xffff
  005f:0a8f  CMP word ptr [BP + -0x1e],CX
  005f:0a92  JLE 0x005f:0a98
  005f:0a94  CMP AX,CX
  005f:0a96  JG 0x005f:0a9d
  005f:0a98  MOV AX,0xfe0c
  005f:0a9b  JMP 0x005f:0ad4
  005f:0a9d  LES BX,[BP + 0x8]
  005f:0aa0  PUSH ES
  005f:0aa1  PUSH BX
  005f:0aa2  LEA AX,[BP + -0x1c]
  005f:0aa5  PUSH SS
  005f:0aa6  PUSH AX
  005f:0aa7  CALLF 0x0085:022b
  005f:0aac  MOV word ptr [BP + -0x20],AX
  005f:0aaf  CMP byte ptr [BP + -0x31],0xff
  005f:0ab3  JNZ 0x005f:0ad6
  005f:0ab5  LES BX,[BP + -0xc]
  005f:0ab8  LES BX,ES:[BX]
  005f:0abb  PUSH ES
  005f:0abc  PUSH BX
  005f:0abd  MOV AX,0x5
  005f:0ac0  PUSH AX
  005f:0ac1  MOV AL,0x0
  005f:0ac3  PUSH AX
  005f:0ac4  CALLF 0x00e4:1432
  005f:0ac9  MOV word ptr [BP + -0x1e],AX
  005f:0acc  CMP AX,-0x1
  005f:0acf  JG 0x005f:0ad6
  005f:0ad1  MOV AX,0xfdfe
  005f:0ad4  JMP 0x005f:0b2c
  005f:0ad6  LES BX,[BP + -0xc]
  005f:0ad9  LES BX,ES:[BX]
  005f:0adc  PUSH ES
  005f:0add  PUSH BX
  005f:0ade  MOV AX,0x0
  005f:0ae1  PUSH DS
  005f:0ae2  PUSH AX
  005f:0ae3  MOV AX,0x7
  005f:0ae6  PUSH AX
  005f:0ae7  LEA AX,[BP + -0x30]
  005f:0aea  PUSH SS
  005f:0aeb  PUSH AX
  005f:0aec  CALLF 0x00e4:078c
  005f:0af1  MOV word ptr [BP + -0x1e],AX
  005f:0af4  CMP AX,-0x1
  005f:0af7  JG 0x005f:0b07
  005f:0af9  LES BX,[BP + 0x8]
  005f:0afc  PUSH ES
  005f:0afd  PUSH BX
  005f:0afe  MOV AX,0xfdfb
  005f:0b01  PUSH AX
  005f:0b02  CALLF 0x0182:0002
  005f:0b07  CMP byte ptr [BP + -0x31],0x0
  005f:0b0b  JNZ 0x005f:0b29
  005f:0b0d  LES BX,[BP + 0x8]
  005f:0b10  PUSH ES
  005f:0b11  PUSH BX
  005f:0b12  LEA AX,[BP + -0x12]
  005f:0b15  PUSH SS
  005f:0b16  PUSH AX
  005f:0b17  LEA AX,[BP + -0x33]
  005f:0b1a  PUSH SS
  005f:0b1b  PUSH AX
  005f:0b1c  CALLF 0x0085:05b1
  005f:0b21  MOV word ptr [BP + -0x1e],AX
  005f:0b24  CMP AX,-0x1
  005f:0b27  JLE 0x005f:0b2c
  005f:0b29  MOV AX,0x2
  005f:0b2c  MOV SP,BP
  005f:0b2e  POP BP
  005f:0b2f  POP DS
  005f:0b30  RETF 0x4

DEMENU_27_MAR_84_0b33:
  005f:0b33  PUSH DS
  005f:0b34  MOV DS,word ptr CS:[0x0]
  005f:0b39  PUSH BP
  005f:0b3a  MOV BP,SP
  005f:0b3c  SUB SP,0x1a
  005f:0b3f  LES BX,[BP + 0x8]
  005f:0b42  LES AX,ES:[BX + 0x2]
  005f:0b46  MOV word ptr [BP + -0x8],AX
  005f:0b49  MOV word ptr [BP + -0x6],ES
  005f:0b4c  LES BX,[BP + 0x8]
  005f:0b4f  LES BX,ES:[BX + 0xe9]
  005f:0b54  MOV word ptr [BP + -0x4],BX
  005f:0b57  MOV word ptr [BP + -0x2],ES
  005f:0b5a  MOV AX,word ptr ES:[BX + 0x2]
  005f:0b5e  OR AX,word ptr ES:[BX]
  005f:0b61  JNZ 0x005f:0b66
  005f:0b63  JMP 0x005f:0ccb
  005f:0b66  LES BX,[BP + 0x8]
  005f:0b69  LES BX,ES:[BX + 0x24]
  005f:0b6d  MOV word ptr [BP + -0xc],BX
  005f:0b70  MOV word ptr [BP + -0xa],ES
  005f:0b73  CMP word ptr ES:[BX + 0x2],0x1
  005f:0b78  JA 0x005f:0b7d
  005f:0b7a  JMP 0x005f:0ccb
  005f:0b7d  LES BX,[BP + -0xc]
  005f:0b80  MOV AX,word ptr ES:[BX + 0x6]
  005f:0b84  ADD AX,word ptr ES:[BX + 0x2]
  005f:0b88  DEC AX
  005f:0b89  MOV word ptr ES:[BX + 0x4],AX
  005f:0b8d  PUSH ES
  005f:0b8e  LES SI,[BP + -0x4]
  005f:0b91  MOV CL,byte ptr ES:[SI + 0x4]
  005f:0b95  MOV SI,AX
  005f:0b97  POP ES
  005f:0b98  CMP CL,byte ptr ES:[BX + SI + 0x8]
  005f:0b9c  JZ 0x005f:0ba1
  005f:0b9e  JMP 0x005f:0ccb
  005f:0ba1  MOV byte ptr [BP + -0x13],0x0
  005f:0ba5  MOV AL,byte ptr [BP + -0x13]
  005f:0ba8  CMP AL,0x9
  005f:0baa  JBE 0x005f:0baf
  005f:0bac  JMP 0x005f:0c61
  005f:0baf  MOV CL,0xb
  005f:0bb1  MUL CL
  005f:0bb3  MOV BX,AX
  005f:0bb5  MOV DL,byte ptr [BX + 0x10]
  005f:0bb9  MOV byte ptr [BP + -0x14],DL
  005f:0bbc  MOV DH,0x0
  005f:0bbe  LES BX,[BP + -0xc]
  005f:0bc1  CMP DX,word ptr ES:[BX + 0x2]
  005f:0bc5  JC 0x005f:0bca
  005f:0bc7  JMP 0x005f:0c59
  005f:0bca  MOV SI,word ptr ES:[BX + 0x4]
  005f:0bce  SUB SI,DX
  005f:0bd0  MOV DI,AX
  005f:0bd2  PUSH SI
  005f:0bd3  LEA SI,[DI + 0x7]
  005f:0bd7  POP DI
  005f:0bd8  LEA DI,[BX + DI + 0x8]
  005f:0bdb  XCHG DX,CX
  005f:0bdd  CLD
  005f:0bde  MOV DX,CX
  005f:0be0  JCXZ 0x005f:0be8
  005f:0be2  CMPSB.REPE ES:DI,SI
  005f:0be4  JZ 0x005f:0bde
  005f:0be6  SUB DX,CX
  005f:0be8  DEC DX
  005f:0be9  CMP DX,-0x1
  005f:0bec  JNZ 0x005f:0c59
  005f:0bee  LES BX,[BP + -0xc]
  005f:0bf1  MOV CL,byte ptr [BP + -0x14]
  005f:0bf4  MOV CH,0x0
  005f:0bf6  SUB word ptr ES:[BX + 0x2],CX
  005f:0bfa  MOV DX,word ptr ES:[BX + 0x4]
  005f:0bfe  SUB DX,CX
  005f:0c00  MOV word ptr ES:[BX + 0x4],DX
  005f:0c04  MOV SI,AX
  005f:0c06  MOV AL,byte ptr [SI + 0x11]
  005f:0c0a  MOV byte ptr [BP + -0x15],AL
  005f:0c0d  MOV SI,DX
  005f:0c0f  MOV byte ptr ES:[BX + SI + 0x8],AL
  005f:0c13  CMP AL,0x6
  005f:0c15  JZ 0x005f:0c29
  005f:0c17  CMP AL,0x7
  005f:0c19  JZ 0x005f:0c29
  005f:0c1b  LES BX,[BP + -0x8]
  005f:0c1e  LES BX,ES:[BX + 0x6a]
  005f:0c22  PUSH ES
  005f:0c23  PUSH BX
  005f:0c24  MOV AX,0x94
  005f:0c27  JMP 0x005f:0c35
  005f:0c29  LES BX,[BP + -0x8]
  005f:0c2c  LES BX,ES:[BX + 0x6a]
  005f:0c30  PUSH ES
  005f:0c31  PUSH BX
  005f:0c32  MOV AX,0x98
  005f:0c35  PUSH DS
  005f:0c36  PUSH AX
  005f:0c37  MOV AX,0x4
  005f:0c3a  PUSH AX
  005f:0c3b  CALLF 0x01e4:0002
  005f:0c40  LES BX,[BP + 0x8]
  005f:0c43  PUSH ES
  005f:0c44  PUSH BX
  005f:0c45  PUSH word ptr [BP + -0x15]
  005f:0c48  MOV AL,byte ptr [BP + -0x14]
  005f:0c4b  INC AL
  005f:0c4d  MOV AH,0x0
  005f:0c4f  PUSH AX
  005f:0c50  CALLF 0x0057:1341
  005f:0c55  MOV AL,0xff
  005f:0c57  JMP 0x005f:0ccd
  005f:0c59  INC byte ptr [BP + -0x13]
  005f:0c5c  JZ 0x005f:0c61
  005f:0c5e  JMP 0x005f:0ba5
  005f:0c61  LES BX,[BP + 0x8]
  005f:0c64  PUSH ES
  005f:0c65  PUSH BX
  005f:0c66  MOV AL,0xff
  005f:0c68  PUSH AX
  005f:0c69  LES BX,[BP + -0xc]
  005f:0c6c  PUSH word ptr ES:[BX + 0x2]
  005f:0c70  CALLF 0x0057:1341
  005f:0c75  LES BX,[BP + -0x8]
  005f:0c78  LES BX,ES:[BX + 0x6a]
  005f:0c7c  PUSH ES
  005f:0c7d  PUSH BX
  005f:0c7e  MOV AX,0x9c
  005f:0c81  PUSH DS
  005f:0c82  PUSH AX
  005f:0c83  MOV AX,0x4
  005f:0c86  PUSH AX
  005f:0c87  CALLF 0x01e4:0002
  005f:0c8c  LES BX,[BP + -0x4]
  005f:0c8f  LES BX,ES:[BX]
  005f:0c92  PUSH ES
  005f:0c93  PUSH BX
  005f:0c94  LES SI,[BP + -0xc]
  005f:0c97  MOV DI,word ptr ES:[SI + 0x6]
  005f:0c9b  MOV BX,SI
  005f:0c9d  LEA AX,[BX + DI + 0x8]
  005f:0ca0  PUSH ES
  005f:0ca1  PUSH AX
  005f:0ca2  LES BX,[BP + -0xc]
  005f:0ca5  MOV AX,word ptr ES:[BX + 0x2]
  005f:0ca9  DEC AX
  005f:0caa  PUSH AX
  005f:0cab  LEA AX,[BP + -0x17]
  005f:0cae  PUSH SS
  005f:0caf  PUSH AX
  005f:0cb0  CALLF 0x00e4:078c
  005f:0cb5  MOV word ptr [BP + -0x12],AX
  005f:0cb8  CMP AX,-0x1
  005f:0cbb  JG 0x005f:0cd0
  005f:0cbd  LES BX,[BP + 0x8]
  005f:0cc0  PUSH ES
  005f:0cc1  PUSH BX
  005f:0cc2  MOV AX,0xfdfb
  005f:0cc5  PUSH AX
  005f:0cc6  CALLF 0x0182:0002
  005f:0ccb  MOV AL,0x0
  005f:0ccd  JMP 0x005f:0d67
  005f:0cd0  CMP byte ptr [BP + -0x17],0xff
  005f:0cd4  JNZ 0x005f:0d04
  005f:0cd6  LES BX,[BP + -0x4]
  005f:0cd9  LES BX,ES:[BX]
  005f:0cdc  PUSH ES
  005f:0cdd  PUSH BX
  005f:0cde  MOV AL,0x1
  005f:0ce0  PUSH AX
  005f:0ce1  MOV AL,0x0
  005f:0ce3  PUSH AX
  005f:0ce4  MOV CX,0x0
  005f:0ce7  MOV DX,CX
  005f:0ce9  PUSH DX
  005f:0cea  PUSH CX
  005f:0ceb  MOV AH,0x0
  005f:0ced  PUSH AX
  005f:0cee  MOV AX,0xffff
  005f:0cf1  PUSH AX
  005f:0cf2  CALLF 0x00e4:109a
  005f:0cf7  MOV word ptr [BP + -0x12],AX
  005f:0cfa  MOV byte ptr [BP + -0x18],0x2
  005f:0cfe  MOV byte ptr [BP + -0x19],0x0
  005f:0d02  JMP 0x005f:0d0c
  005f:0d04  MOV byte ptr [BP + -0x18],0x0
  005f:0d08  MOV byte ptr [BP + -0x19],0xff
  005f:0d0c  CMP word ptr [BP + -0x12],0x2
  005f:0d10  JL 0x005f:0d41
  005f:0d12  LES BX,[BP + -0x4]
  005f:0d15  LES BX,ES:[BX]
  005f:0d18  PUSH ES
  005f:0d19  PUSH BX
  005f:0d1a  PUSH word ptr [BP + -0x18]
  005f:0d1d  PUSH word ptr [BP + -0x19]
  005f:0d20  LES SI,[BP + -0xc]
  005f:0d23  MOV DI,word ptr ES:[SI + 0x6]
  005f:0d27  MOV BX,SI
  005f:0d29  LEA AX,[BX + DI + 0x8]
  005f:0d2c  PUSH ES
  005f:0d2d  PUSH AX
  005f:0d2e  LES BX,[BP + -0xc]
  005f:0d31  PUSH word ptr ES:[BX + 0x2]
  005f:0d35  MOV AX,0xffff
  005f:0d38  PUSH AX
  005f:0d39  CALLF 0x00e4:109a
  005f:0d3e  MOV word ptr [BP + -0x12],AX
  005f:0d41  CMP word ptr [BP + -0x12],-0x1
  005f:0d45  JG 0x005f:0d55
  005f:0d47  LES BX,[BP + 0x8]
  005f:0d4a  PUSH ES
  005f:0d4b  PUSH BX
  005f:0d4c  MOV AX,0xfdfa
  005f:0d4f  PUSH AX
  005f:0d50  CALLF 0x0182:0002
  005f:0d55  LES BX,[BP + -0xc]
  005f:0d58  MOV AX,word ptr ES:[BX + 0x6]
  005f:0d5c  MOV word ptr ES:[BX + 0x4],AX
  005f:0d60  MOV AX,0x0
  005f:0d63  MOV word ptr ES:[BX + 0x2],AX
  005f:0d67  MOV SP,BP
  005f:0d69  POP BP
  005f:0d6a  POP DS
  005f:0d6b  RETF 0x4

DEMENU_27_MAR_84_0d6e:
  005f:0d6e  PUSH DS
  005f:0d6f  MOV DS,word ptr CS:[0x0]
  005f:0d74  PUSH BP
  005f:0d75  MOV BP,SP
  005f:0d77  SUB SP,0x8
  005f:0d7a  LES BX,[BP + 0xc]
  005f:0d7d  LES BX,ES:[BX + 0xe9]
  005f:0d82  MOV word ptr [BP + -0x4],BX
  005f:0d85  MOV word ptr [BP + -0x2],ES
  005f:0d88  LES SI,[BP + 0x8]
  005f:0d8b  MOV byte ptr ES:[SI],0x0
  005f:0d8f  LES BX,[BP + -0x4]
  005f:0d92  MOV AX,word ptr ES:[BX + 0x2]
  005f:0d96  OR AX,word ptr ES:[BX]
  005f:0d99  JZ 0x005f:0dc3
  005f:0d9b  LES BX,[BP + -0x4]
  005f:0d9e  LES BX,ES:[BX]
  005f:0da1  PUSH ES
  005f:0da2  PUSH BX
  005f:0da3  LEA AX,[BP + -0x7]
  005f:0da6  PUSH SS
  005f:0da7  PUSH AX
  005f:0da8  CALLF 0x00e4:1016
  005f:0dad  MOV word ptr [BP + -0x6],AX
  005f:0db0  CMP AX,-0x1
  005f:0db3  JG 0x005f:0dba
  005f:0db5  MOV AX,0xfdf9
  005f:0db8  JMP 0x005f:0dc6
  005f:0dba  MOV AL,byte ptr [BP + -0x7]
  005f:0dbd  LES BX,[BP + 0x8]
  005f:0dc0  MOV byte ptr ES:[BX],AL
  005f:0dc3  MOV AX,0x2
  005f:0dc6  MOV SP,BP
  005f:0dc8  POP BP
  005f:0dc9  POP DS
  005f:0dca  RETF 0x8

DEMENU_27_MAR_84_0dcd:
  005f:0dcd  PUSH DS
  005f:0dce  MOV DS,word ptr CS:[0x0]
  005f:0dd3  PUSH BP
  005f:0dd4  MOV BP,SP
  005f:0dd6  SUB SP,0x6
  005f:0dd9  LES BX,[BP + 0x8]
  005f:0ddc  LES BX,ES:[BX + 0xe9]
  005f:0de1  MOV word ptr [BP + -0x4],BX
  005f:0de4  MOV word ptr [BP + -0x2],ES
  005f:0de7  MOV AX,word ptr ES:[BX + 0x2]
  005f:0deb  OR AX,word ptr ES:[BX]
  005f:0dee  JZ 0x005f:0e0a
  005f:0df0  LES BX,[BP + -0x4]
  005f:0df3  LES BX,ES:[BX]
  005f:0df6  PUSH ES
  005f:0df7  PUSH BX
  005f:0df8  MOV AL,0x0
  005f:0dfa  PUSH AX
  005f:0dfb  CALLF 0x00e4:0f6a
  005f:0e00  CMP AX,-0x1
  005f:0e03  JG 0x005f:0e0a
  005f:0e05  MOV AX,0xfdcd
  005f:0e08  JMP 0x005f:0e0d
  005f:0e0a  MOV AX,0x2
  005f:0e0d  MOV SP,BP
  005f:0e0f  POP BP
  005f:0e10  POP DS
  005f:0e11  RETF 0x4
