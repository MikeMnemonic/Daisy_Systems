
FUN_001d_0002:
  001d:0002  PUSH BP
  001d:0003  MOV BP,SP
  001d:0005  SUB SP,0xe
  001d:0008  LES BX,[BP + 0x4]
  001d:000b  MOV AL,0xff
  001d:000d  CMP byte ptr ES:[BX + 0x1],AL
  001d:0011  JZ 0x001d:001c
  001d:0013  CMP byte ptr ES:[BX + 0x2],AL
  001d:0017  JZ 0x001d:001c
  001d:0019  JMP 0x001d:00df
  001d:001c  LES BX,[BP + 0x4]
  001d:001f  MOV AX,word ptr ES:[BX + 0x2b]
  001d:0023  OR AX,word ptr ES:[BX + 0x29]
  001d:0027  JNZ 0x001d:004d
  001d:0029  LES BX,[BP + 0x8]
  001d:002c  PUSH ES
  001d:002d  PUSH BX
  001d:002e  MOV AX,0x0
  001d:0031  MOV DX,AX
  001d:0033  PUSH DX
  001d:0034  PUSH AX
  001d:0035  LES BX,[BP + 0x4]
  001d:0038  LES BX,ES:[BX + 0x3]
  001d:003c  PUSH ES
  001d:003d  PUSH BX
  001d:003e  MOV AL,0xff
  001d:0040  PUSH AX
  001d:0041  CALLF 0x0108:0002
  001d:0046  MOV word ptr [BP + -0x2],0x2
  001d:004b  JMP 0x001d:006b
  001d:004d  LES BX,[BP + 0x8]
  001d:0050  PUSH ES
  001d:0051  PUSH BX
  001d:0052  LES BX,[BP + 0x4]
  001d:0055  LES BX,ES:[BX + 0x29]
  001d:0059  PUSH ES
  001d:005a  PUSH BX
  001d:005b  MOV AX,0x4000
  001d:005e  PUSH AX
  001d:005f  MOV AX,0xfffe
  001d:0062  PUSH AX
  001d:0063  CALLF 0x0102:0002
  001d:0068  MOV word ptr [BP + -0x2],AX
  001d:006b  LES BX,[BP + 0x4]
  001d:006e  CMP byte ptr ES:[BX + 0x23],0xff
  001d:0073  JNZ 0x001d:00b0
  001d:0075  LES AX,ES:[BX + 0xf]
  001d:0079  MOV word ptr [BP + -0x6],AX
  001d:007c  MOV word ptr [BP + -0x4],ES
  001d:007f  LES BX,[BP + 0x4]
  001d:0082  LES AX,ES:[BX + 0x13]
  001d:0086  MOV word ptr [BP + -0xa],AX
  001d:0089  MOV word ptr [BP + -0x8],ES
  001d:008c  MOV SI,AX
  001d:008e  LEA DI,[BP + -0xe]
  001d:0091  MOV CX,0x4
  001d:0094  PUSH DS
  001d:0095  PUSH ES
  001d:0096  PUSH SS
  001d:0097  POP ES
  001d:0098  POP DS
  001d:0099  CLD
  001d:009a  MOVSB.REP ES:DI,SI
  001d:009c  POP DS
  001d:009d  LES SI,[BP + -0x6]
  001d:00a0  PUSH ES
  001d:00a1  LES DI,[BP + -0xa]
  001d:00a4  MOV CX,0x4
  001d:00a7  PUSH DS
  001d:00a8  MOV DS,word ptr [BP + -0x10]
  001d:00ab  CLD
  001d:00ac  MOVSB.REP ES:DI,SI
  001d:00ae  POP DS
  001d:00af  POP CX
  001d:00b0  LES BX,[BP + 0x8]
  001d:00b3  PUSH ES
  001d:00b4  PUSH BX
  001d:00b5  MOV AL,0x0
  001d:00b7  PUSH AX
  001d:00b8  MOV AL,0x1
  001d:00ba  PUSH AX
  001d:00bb  CALLF 0x006d:03e0
  001d:00c0  LES BX,[BP + 0x4]
  001d:00c3  CMP byte ptr ES:[BX + 0x23],0xff
  001d:00c8  JNZ 0x001d:00da
  001d:00ca  LEA SI,[BP + -0xe]
  001d:00cd  LES DI,[BP + -0xa]
  001d:00d0  MOV CX,0x4
  001d:00d3  PUSH DS
  001d:00d4  PUSH SS
  001d:00d5  POP DS
  001d:00d6  CLD
  001d:00d7  MOVSB.REP ES:DI,SI
  001d:00d9  POP DS
  001d:00da  MOV AX,word ptr [BP + -0x2]
  001d:00dd  JMP 0x001d:0109
  001d:00df  LES BX,[BP + 0x8]
  001d:00e2  PUSH ES
  001d:00e3  PUSH BX
  001d:00e4  MOV AL,0x1
  001d:00e6  PUSH AX
  001d:00e7  PUSH AX
  001d:00e8  CALLF 0x006d:03e0
  001d:00ed  LES BX,[BP + 0x4]
  001d:00f0  CMP byte ptr ES:[BX],0xff
  001d:00f4  JNZ 0x001d:0106
  001d:00f6  LES BX,[BP + 0x8]
  001d:00f9  PUSH ES
  001d:00fa  PUSH BX
  001d:00fb  MOV AL,0x0
  001d:00fd  PUSH AX
  001d:00fe  MOV AL,0x1
  001d:0100  PUSH AX
  001d:0101  CALLF 0x006d:03e0
  001d:0106  MOV AX,0x2
  001d:0109  MOV SP,BP
  001d:010b  POP BP
  001d:010c  RET 0x8

FUN_001d_010f:
  001d:010f  PUSH BP
  001d:0110  MOV BP,SP
  001d:0112  SUB SP,0xc
  001d:0115  LES BX,[BP + 0x4]
  001d:0118  MOV AL,0xff
  001d:011a  CMP byte ptr ES:[BX + 0x1],AL
  001d:011e  JZ 0x001d:0129
  001d:0120  CMP byte ptr ES:[BX + 0x2],AL
  001d:0124  JZ 0x001d:0129
  001d:0126  JMP 0x001d:01da
  001d:0129  LES BX,[BP + 0x4]
  001d:012c  CMP byte ptr ES:[BX + 0x23],0xff
  001d:0131  JNZ 0x001d:016e
  001d:0133  LES AX,ES:[BX + 0xf]
  001d:0137  MOV word ptr [BP + -0x4],AX
  001d:013a  MOV word ptr [BP + -0x2],ES
  001d:013d  LES BX,[BP + 0x4]
  001d:0140  LES AX,ES:[BX + 0x13]
  001d:0144  MOV word ptr [BP + -0x8],AX
  001d:0147  MOV word ptr [BP + -0x6],ES
  001d:014a  MOV SI,AX
  001d:014c  LEA DI,[BP + -0xc]
  001d:014f  MOV CX,0x4
  001d:0152  PUSH DS
  001d:0153  PUSH ES
  001d:0154  PUSH SS
  001d:0155  POP ES
  001d:0156  POP DS
  001d:0157  CLD
  001d:0158  MOVSB.REP ES:DI,SI
  001d:015a  POP DS
  001d:015b  LES SI,[BP + -0x4]
  001d:015e  PUSH ES
  001d:015f  LES DI,[BP + -0x8]
  001d:0162  MOV CX,0x4
  001d:0165  PUSH DS
  001d:0166  MOV DS,word ptr [BP + -0xe]
  001d:0169  CLD
  001d:016a  MOVSB.REP ES:DI,SI
  001d:016c  POP DS
  001d:016d  POP CX
  001d:016e  LES BX,[BP + 0x8]
  001d:0171  PUSH ES
  001d:0172  PUSH BX
  001d:0173  MOV AL,0x0
  001d:0175  PUSH AX
  001d:0176  CALLF 0x006d:043f
  001d:017b  LES BX,[BP + 0x4]
  001d:017e  CMP byte ptr ES:[BX + 0x23],0xff
  001d:0183  JNZ 0x001d:0195
  001d:0185  LEA SI,[BP + -0xc]
  001d:0188  LES DI,[BP + -0x8]
  001d:018b  MOV CX,0x4
  001d:018e  PUSH DS
  001d:018f  PUSH SS
  001d:0190  POP DS
  001d:0191  CLD
  001d:0192  MOVSB.REP ES:DI,SI
  001d:0194  POP DS
  001d:0195  LES BX,[BP + 0x4]
  001d:0198  MOV AX,word ptr ES:[BX + 0x2b]
  001d:019c  OR AX,word ptr ES:[BX + 0x29]
  001d:01a0  JNZ 0x001d:01c1
  001d:01a2  LES BX,[BP + 0x8]
  001d:01a5  PUSH ES
  001d:01a6  PUSH BX
  001d:01a7  MOV AX,0x0
  001d:01aa  MOV DX,AX
  001d:01ac  PUSH DX
  001d:01ad  PUSH AX
  001d:01ae  LES BX,[BP + 0x4]
  001d:01b1  LES BX,ES:[BX + 0x3]
  001d:01b5  PUSH ES
  001d:01b6  PUSH BX
  001d:01b7  MOV AL,0xff
  001d:01b9  PUSH AX
  001d:01ba  CALLF 0x0106:0002
  001d:01bf  JMP 0x001d:01fd
  001d:01c1  LES BX,[BP + 0x8]
  001d:01c4  PUSH ES
  001d:01c5  PUSH BX
  001d:01c6  LES BX,[BP + 0x4]
  001d:01c9  LES BX,ES:[BX + 0x29]
  001d:01cd  PUSH ES
  001d:01ce  PUSH BX
  001d:01cf  MOV AX,0x0
  001d:01d2  PUSH AX
  001d:01d3  CALLF 0x0112:0002
  001d:01d8  JMP 0x001d:01fd
  001d:01da  LES BX,[BP + 0x4]
  001d:01dd  CMP byte ptr ES:[BX],0xff
  001d:01e1  JNZ 0x001d:01f0
  001d:01e3  LES BX,[BP + 0x8]
  001d:01e6  PUSH ES
  001d:01e7  PUSH BX
  001d:01e8  MOV AL,0x0
  001d:01ea  PUSH AX
  001d:01eb  CALLF 0x006d:043f
  001d:01f0  LES BX,[BP + 0x8]
  001d:01f3  PUSH ES
  001d:01f4  PUSH BX
  001d:01f5  MOV AL,0x1
  001d:01f7  PUSH AX
  001d:01f8  CALLF 0x006d:043f
  001d:01fd  MOV SP,BP
  001d:01ff  POP BP
  001d:0200  RET 0x8

FUN_001d_0203:
  001d:0203  PUSH BP
  001d:0204  MOV BP,SP
  001d:0206  SUB SP,0x6
  001d:0209  LES BX,[BP + 0x6]
  001d:020c  MOV AX,word ptr [BP + 0x4]
  001d:020f  CMP word ptr ES:[BX + 0x4],AX
  001d:0213  JC 0x001d:0218
  001d:0215  JMP 0x001d:02a4
  001d:0218  CMP word ptr ES:[BX + 0x8],AX
  001d:021c  JNC 0x001d:0223
  001d:021e  MOV AX,0xfe71
  001d:0221  JMP 0x001d:0241
  001d:0223  LEA AX,[BP + -0x4]
  001d:0226  PUSH SS
  001d:0227  PUSH AX
  001d:0228  MOV AX,word ptr [BP + 0x4]
  001d:022b  MOV DX,0x0
  001d:022e  PUSH DX
  001d:022f  PUSH AX
  001d:0230  MOV AX,0x0
  001d:0233  PUSH AX
  001d:0234  CALLF 0x01fa:0087
  001d:0239  CMP AX,0x2
  001d:023c  JZ 0x001d:0243
  001d:023e  MOV AX,0xfe87
  001d:0241  JMP 0x001d:02a7
  001d:0243  LES BX,[BP + 0x6]
  001d:0246  LES AX,ES:[BX]
  001d:0249  MOV DI,ES
  001d:024b  OR DI,AX
  001d:024d  JZ 0x001d:0289
  001d:024f  PUSH ES
  001d:0250  LES BX,[BP + 0x6]
  001d:0253  MOV CX,word ptr ES:[BX + 0x4]
  001d:0257  MOV SI,AX
  001d:0259  LES DI,[BP + -0x4]
  001d:025c  PUSH DS
  001d:025d  MOV DS,word ptr [BP + -0x8]
  001d:0260  CLD
  001d:0261  MOVSB.REP ES:DI,SI
  001d:0263  POP DS
  001d:0264  POP CX
  001d:0265  LES BX,[BP + 0x6]
  001d:0268  LES BX,ES:[BX]
  001d:026b  PUSH ES
  001d:026c  PUSH BX
  001d:026d  CALLF 0x01fa:0090
  001d:0272  CMP AX,0x2
  001d:0275  JZ 0x001d:0289
  001d:0277  LES BX,[BP + -0x4]
  001d:027a  PUSH ES
  001d:027b  PUSH BX
  001d:027c  CALLF 0x01fa:0090
  001d:0281  MOV word ptr [BP + -0x6],AX
  001d:0284  MOV AX,0xfeca
  001d:0287  JMP 0x001d:02a7
  001d:0289  MOV AX,word ptr [BP + 0x4]
  001d:028c  LES BX,[BP + 0x6]
  001d:028f  MOV word ptr ES:[BX + 0x4],AX
  001d:0293  PUSH ES
  001d:0294  LES AX,[BP + -0x4]
  001d:0297  PUSH ES
  001d:0298  MOV ES,word ptr [BP + -0x8]
  001d:029b  MOV word ptr ES:[BX],AX
  001d:029e  POP DX
  001d:029f  MOV word ptr ES:[BX + 0x2],DX
  001d:02a3  POP CX
  001d:02a4  MOV AX,0x2
  001d:02a7  MOV SP,BP
  001d:02a9  POP BP
  001d:02aa  RET 0x6

FUN_001d_02ad:
  001d:02ad  PUSH BP
  001d:02ae  MOV BP,SP
  001d:02b0  SUB SP,0x8
  001d:02b3  LES BX,[BP + 0x8]
  001d:02b6  MOV AX,word ptr ES:[BX + 0x2b]
  001d:02ba  OR AX,word ptr ES:[BX + 0x29]
  001d:02be  JNZ 0x001d:02d3
  001d:02c0  LES BX,[BP + 0xc]
  001d:02c3  PUSH ES
  001d:02c4  PUSH BX
  001d:02c5  LES BX,[BP + 0x4]
  001d:02c8  PUSH word ptr ES:[BX + 0xe]
  001d:02cc  CALLF 0x00fa:0002
  001d:02d1  JMP 0x001d:02ed
  001d:02d3  LES BX,[BP + 0x8]
  001d:02d6  LES AX,ES:[BX + 0x2d]
  001d:02da  MOV word ptr [BP + -0x8],AX
  001d:02dd  MOV word ptr [BP + -0x6],ES
  001d:02e0  PUSH ES
  001d:02e1  PUSH AX
  001d:02e2  MOV BX,AX
  001d:02e4  PUSH word ptr ES:[BX + 0x1]
  001d:02e8  CALLF 0x01e2:0002
  001d:02ed  MOV word ptr [BP + -0x4],BX
  001d:02f0  MOV word ptr [BP + -0x2],ES
  001d:02f3  LES BX,[BP + -0x4]
  001d:02f6  MOV AX,word ptr ES:[BX + 0x8]
  001d:02fa  LES SI,[BP + 0x4]
  001d:02fd  SUB word ptr ES:[SI + 0xa],AX
  001d:0301  PUSH ES
  001d:0302  LES BX,[BP + -0x4]
  001d:0305  MOV AX,word ptr ES:[BX + 0xa]
  001d:0309  POP ES
  001d:030a  SUB word ptr ES:[SI + 0xc],AX
  001d:030e  MOV SP,BP
  001d:0310  POP BP
  001d:0311  RET 0xc

FUN_001d_0314:
  001d:0314  PUSH BP
  001d:0315  MOV BP,SP
  001d:0317  PUSH CX
  001d:0318  PUSH CX
  001d:0319  LES BX,[BP + 0xa]
  001d:031c  PUSH ES
  001d:031d  PUSH BX
  001d:031e  PUSH word ptr [BP + 0x4]
  001d:0321  CALLF 0x00fa:0002
  001d:0326  MOV word ptr [BP + -0x4],BX
  001d:0329  MOV word ptr [BP + -0x2],ES
  001d:032c  MOV AX,word ptr ES:[BX + 0x8]
  001d:0330  LES SI,[BP + 0x6]
  001d:0333  ADD word ptr ES:[SI],AX
  001d:0336  PUSH ES
  001d:0337  LES BX,[BP + -0x4]
  001d:033a  MOV AX,word ptr ES:[BX + 0xa]
  001d:033e  POP ES
  001d:033f  ADD word ptr ES:[SI + 0x2],AX
  001d:0343  MOV SP,BP
  001d:0345  POP BP
  001d:0346  RET 0xa

FUN_001d_0349:
  001d:0349  PUSH BP
  001d:034a  MOV BP,SP
  001d:034c  SUB SP,0x24
  001d:034f  LES BX,[BP + 0xc]
  001d:0352  LES AX,ES:[BX + 0x2]
  001d:0356  MOV word ptr [BP + -0x12],AX
  001d:0359  MOV word ptr [BP + -0x10],ES
  001d:035c  LES BX,[BP + 0x8]
  001d:035f  MOV AL,0xff
  001d:0361  CMP byte ptr ES:[BX + 0x2],AL
  001d:0365  JZ 0x001d:036d
  001d:0367  CMP byte ptr ES:[BX + 0x1],AL
  001d:036b  JNZ 0x001d:03df
  001d:036d  LES BX,[BP + 0x8]
  001d:0370  CMP byte ptr ES:[BX],0x0
  001d:0374  JNZ 0x001d:03df
  001d:0376  LES SI,[BP + -0x12]
  001d:0379  CMP byte ptr ES:[SI],0xff
  001d:037d  JNZ 0x001d:03df
  001d:037f  LES BX,[BP + 0x8]
  001d:0382  MOV AX,word ptr ES:[BX + 0x2b]
  001d:0386  OR AX,word ptr ES:[BX + 0x29]
  001d:038a  JNZ 0x001d:03a9
  001d:038c  LES BX,ES:[BX + 0x3]
  001d:0390  MOV word ptr [BP + -0x16],BX
  001d:0393  MOV word ptr [BP + -0x14],ES
  001d:0396  LES BX,[BP + 0xc]
  001d:0399  PUSH ES
  001d:039a  PUSH BX
  001d:039b  LES BX,[BP + -0x16]
  001d:039e  PUSH word ptr ES:[BX + 0xe]
  001d:03a2  CALLF 0x00fa:0002
  001d:03a7  JMP 0x001d:03c3
  001d:03a9  LES BX,[BP + 0x8]
  001d:03ac  LES AX,ES:[BX + 0x2d]
  001d:03b0  MOV word ptr [BP + -0xa],AX
  001d:03b3  MOV word ptr [BP + -0x8],ES
  001d:03b6  PUSH ES
  001d:03b7  PUSH AX
  001d:03b8  MOV BX,AX
  001d:03ba  PUSH word ptr ES:[BX + 0x1]
  001d:03be  CALLF 0x01e2:0002
  001d:03c3  MOV word ptr [BP + -0x6],BX
  001d:03c6  MOV word ptr [BP + -0x4],ES
  001d:03c9  MOV AX,word ptr [BP + 0x6]
  001d:03cc  LES BX,[BP + -0x6]
  001d:03cf  SUB AX,word ptr ES:[BX + 0x8]
  001d:03d3  MOV word ptr [BP + -0x18],AX
  001d:03d6  MOV AX,word ptr [BP + 0x4]
  001d:03d9  SUB AX,word ptr ES:[BX + 0xa]
  001d:03dd  JMP 0x001d:03e8
  001d:03df  MOV AX,word ptr [BP + 0x6]
  001d:03e2  MOV word ptr [BP + -0x18],AX
  001d:03e5  MOV AX,word ptr [BP + 0x4]
  001d:03e8  MOV word ptr [BP + -0x1a],AX
  001d:03eb  LES BX,[BP + 0x8]
  001d:03ee  MOV AX,word ptr ES:[BX + 0x2b]
  001d:03f2  OR AX,word ptr ES:[BX + 0x29]
  001d:03f6  JNZ 0x001d:0414
  001d:03f8  MOV AX,word ptr ES:[BX + 0x1d]
  001d:03fc  MOV word ptr [BP + -0x20],AX
  001d:03ff  MOV AX,word ptr ES:[BX + 0x1b]
  001d:0403  MOV word ptr [BP + -0x1e],AX
  001d:0406  MOV AX,word ptr [BP + -0x18]
  001d:0409  MOV word ptr [BP + -0x24],AX
  001d:040c  MOV AX,word ptr [BP + -0x1a]
  001d:040f  MOV word ptr [BP + -0x22],AX
  001d:0412  JMP 0x001d:0471
  001d:0414  LES BX,[BP + 0x8]
  001d:0417  LES AX,ES:[BX + 0x29]
  001d:041b  MOV word ptr [BP + -0xe],AX
  001d:041e  MOV word ptr [BP + -0xc],ES
  001d:0421  PUSH ES
  001d:0422  PUSH AX
  001d:0423  MOV BX,AX
  001d:0425  PUSH word ptr ES:[BX + 0x1]
  001d:0429  CALLF 0x01e2:0002
  001d:042e  MOV word ptr [BP + -0x16],BX
  001d:0431  MOV word ptr [BP + -0x14],ES
  001d:0434  LES SI,[BP + -0xe]
  001d:0437  MOV AX,word ptr ES:[SI + 0xc]
  001d:043b  MOV word ptr [BP + -0x20],AX
  001d:043e  MOV AX,word ptr ES:[SI + 0xe]
  001d:0442  MOV word ptr [BP + -0x1e],AX
  001d:0445  LES BX,[BP + -0x16]
  001d:0448  MOV AX,word ptr ES:[BX + 0xa]
  001d:044c  SUB AX,word ptr [BP + -0x18]
  001d:044f  LES SI,[BP + -0xe]
  001d:0452  MOV CX,word ptr ES:[SI + 0x8]
  001d:0456  SUB CX,AX
  001d:0458  MOV word ptr [BP + -0x24],CX
  001d:045b  LES BX,[BP + -0x16]
  001d:045e  MOV AX,word ptr ES:[BX + 0xc]
  001d:0462  SUB AX,word ptr [BP + -0x1a]
  001d:0465  LES BX,[BP + -0xe]
  001d:0468  MOV CX,word ptr ES:[BX + 0xa]
  001d:046c  SUB CX,AX
  001d:046e  MOV word ptr [BP + -0x22],CX
  001d:0471  LES BX,[BP + 0xc]
  001d:0474  PUSH ES
  001d:0475  PUSH BX
  001d:0476  LEA AX,[BP + -0x24]
  001d:0479  PUSH SS
  001d:047a  PUSH AX
  001d:047b  LEA AX,[BP + -0x1c]
  001d:047e  PUSH SS
  001d:047f  PUSH AX
  001d:0480  CALLF 0x0180:00d0
  001d:0485  MOV SP,BP
  001d:0487  POP BP
  001d:0488  RET 0xc

FUN_001d_048b:
  001d:048b  PUSH BP
  001d:048c  MOV BP,SP
  001d:048e  SUB SP,0xe
  001d:0491  LES BX,[BP + 0x8]
  001d:0494  PUSH ES
  001d:0495  PUSH BX
  001d:0496  LES BX,[BP + 0x4]
  001d:0499  PUSH ES
  001d:049a  PUSH BX
  001d:049b  CALL 0x001d:010f
  001d:049e  LES BX,[BP + 0x4]
  001d:04a1  MOV byte ptr ES:[BX],0xff
  001d:04a5  MOV byte ptr ES:[BX + 0x23],0x0
  001d:04aa  LES BX,[BP + 0x8]
  001d:04ad  PUSH ES
  001d:04ae  PUSH BX
  001d:04af  LES BX,[BP + 0x4]
  001d:04b2  PUSH ES
  001d:04b3  PUSH BX
  001d:04b4  CALL 0x001d:0002
  001d:04b7  MOV word ptr [BP + -0xe],AX
  001d:04ba  CMP AX,-0x1
  001d:04bd  JG 0x001d:04c2
  001d:04bf  JMP 0x001d:054a
  001d:04c2  LES BX,[BP + 0x4]
  001d:04c5  MOV AL,0xff
  001d:04c7  CMP byte ptr ES:[BX + 0x1],AL
  001d:04cb  JZ 0x001d:04d3
  001d:04cd  CMP byte ptr ES:[BX + 0x2],AL
  001d:04d1  JNZ 0x001d:0521
  001d:04d3  LES BX,[BP + 0x4]
  001d:04d6  MOV AX,word ptr ES:[BX + 0x2b]
  001d:04da  OR AX,word ptr ES:[BX + 0x29]
  001d:04de  JNZ 0x001d:04e9
  001d:04e0  LES AX,ES:[BX + 0x3]
  001d:04e4  MOV word ptr [BP + -0x4],AX
  001d:04e7  JMP 0x001d:0506
  001d:04e9  LES BX,[BP + 0x4]
  001d:04ec  LES AX,ES:[BX + 0x29]
  001d:04f0  MOV word ptr [BP + -0xc],AX
  001d:04f3  MOV word ptr [BP + -0xa],ES
  001d:04f6  PUSH ES
  001d:04f7  PUSH AX
  001d:04f8  MOV BX,AX
  001d:04fa  PUSH word ptr ES:[BX + 0x1]
  001d:04fe  CALLF 0x01e2:0002
  001d:0503  MOV word ptr [BP + -0x4],BX
  001d:0506  MOV word ptr [BP + -0x2],ES
  001d:0509  LES BX,[BP + -0x4]
  001d:050c  MOV AX,word ptr ES:[BX + 0xa]
  001d:0510  LES SI,[BP + 0x4]
  001d:0513  MOV word ptr ES:[SI + 0x17],AX
  001d:0517  PUSH ES
  001d:0518  LES BX,[BP + -0x4]
  001d:051b  MOV AX,word ptr ES:[BX + 0xc]
  001d:051f  JMP 0x001d:0542
  001d:0521  LES BX,[BP + 0x4]
  001d:0524  LES AX,ES:[BX + 0xf]
  001d:0528  MOV word ptr [BP + -0x8],AX
  001d:052b  MOV word ptr [BP + -0x6],ES
  001d:052e  MOV BX,AX
  001d:0530  MOV CX,word ptr ES:[BX]
  001d:0533  LES SI,[BP + 0x4]
  001d:0536  MOV word ptr ES:[SI + 0x17],CX
  001d:053a  PUSH ES
  001d:053b  LES BX,[BP + -0x8]
  001d:053e  MOV AX,word ptr ES:[BX + 0x2]
  001d:0542  POP ES
  001d:0543  MOV word ptr ES:[SI + 0x19],AX
  001d:0547  MOV AX,0x2
  001d:054a  MOV SP,BP
  001d:054c  POP BP
  001d:054d  RET 0x8

FUN_001d_0550:
  001d:0550  PUSH BP
  001d:0551  MOV BP,SP
  001d:0553  SUB SP,0x22
  001d:0556  LES BX,[BP + 0x4]
  001d:0559  MOV AX,word ptr ES:[BX + 0x2b]
  001d:055d  OR AX,word ptr ES:[BX + 0x29]
  001d:0561  JNZ 0x001d:0579
  001d:0563  LES AX,ES:[BX + 0x7]
  001d:0567  MOV word ptr [BP + -0x4],AX
  001d:056a  MOV word ptr [BP + -0x2],ES
  001d:056d  LES BX,[BP + 0x4]
  001d:0570  LES AX,ES:[BX + 0x3]
  001d:0574  MOV word ptr [BP + -0x8],AX
  001d:0577  JMP 0x001d:0596
  001d:0579  LES BX,[BP + 0x4]
  001d:057c  LES AX,ES:[BX + 0x29]
  001d:0580  MOV word ptr [BP + -0x4],AX
  001d:0583  MOV word ptr [BP + -0x2],ES
  001d:0586  PUSH ES
  001d:0587  PUSH AX
  001d:0588  MOV BX,AX
  001d:058a  PUSH word ptr ES:[BX + 0x1]
  001d:058e  CALLF 0x01e2:0002
  001d:0593  MOV word ptr [BP + -0x8],BX
  001d:0596  MOV word ptr [BP + -0x6],ES
  001d:0599  LES BX,[BP + 0x4]
  001d:059c  LES AX,ES:[BX + 0xf]
  001d:05a0  MOV word ptr [BP + -0xc],AX
  001d:05a3  MOV word ptr [BP + -0xa],ES
  001d:05a6  LES BX,[BP + 0x4]
  001d:05a9  LES AX,ES:[BX + 0x13]
  001d:05ad  MOV word ptr [BP + -0x14],AX
  001d:05b0  MOV word ptr [BP + -0x12],ES
  001d:05b3  LES BX,[BP + 0x8]
  001d:05b6  LES AX,ES:[BX + 0x2]
  001d:05ba  MOV word ptr [BP + -0x10],AX
  001d:05bd  MOV word ptr [BP + -0xe],ES
  001d:05c0  LES BX,[BP + 0x4]
  001d:05c3  CMP byte ptr ES:[BX],0xff
  001d:05c7  JNZ 0x001d:05f3
  001d:05c9  MOV AX,word ptr ES:[BX + 0x17]
  001d:05cd  LES SI,[BP + -0xc]
  001d:05d0  ADD AX,word ptr ES:[SI]
  001d:05d3  LES BX,[BP + -0x14]
  001d:05d6  SUB AX,word ptr ES:[BX]
  001d:05d9  MOV word ptr [BP + -0x1c],AX
  001d:05dc  LES SI,[BP + 0x4]
  001d:05df  MOV AX,word ptr ES:[SI + 0x19]
  001d:05e3  LES BX,[BP + -0xc]
  001d:05e6  ADD AX,word ptr ES:[BX + 0x2]
  001d:05ea  LES BX,[BP + -0x14]
  001d:05ed  SUB AX,word ptr ES:[BX + 0x2]
  001d:05f1  JMP 0x001d:0600
  001d:05f3  LES BX,[BP + -0xc]
  001d:05f6  MOV AX,word ptr ES:[BX]
  001d:05f9  MOV word ptr [BP + -0x1c],AX
  001d:05fc  MOV AX,word ptr ES:[BX + 0x2]
  001d:0600  MOV word ptr [BP + -0x1e],AX
  001d:0603  LES BX,[BP + 0x4]
  001d:0606  CMP byte ptr ES:[BX + 0x1],0x0
  001d:060b  JNZ 0x001d:064a
  001d:060d  CMP byte ptr ES:[BX + 0x2],0x0
  001d:0612  JNZ 0x001d:064a
  001d:0614  LES BX,[BP + 0x8]
  001d:0617  PUSH ES
  001d:0618  PUSH BX
  001d:0619  LES BX,[BP + 0x4]
  001d:061c  PUSH ES
  001d:061d  PUSH BX
  001d:061e  CALL 0x001d:010f
  001d:0621  LES BX,[BP + 0x8]
  001d:0624  PUSH ES
  001d:0625  PUSH BX
  001d:0626  LES BX,[BP + 0x4]
  001d:0629  PUSH ES
  001d:062a  PUSH BX
  001d:062b  CALL 0x001d:0002
  001d:062e  MOV word ptr [BP + -0x1a],AX
  001d:0631  CMP AX,-0x1
  001d:0634  JLE 0x001d:067f
  001d:0636  MOV AX,word ptr [BP + -0x1c]
  001d:0639  LES BX,[BP + -0x8]
  001d:063c  MOV word ptr ES:[BX + 0xa],AX
  001d:0640  MOV AX,word ptr [BP + -0x1e]
  001d:0643  MOV word ptr ES:[BX + 0xc],AX
  001d:0647  JMP 0x001d:07b0
  001d:064a  LES BX,[BP + 0x8]
  001d:064d  PUSH ES
  001d:064e  PUSH BX
  001d:064f  LES BX,[BP + 0x4]
  001d:0652  PUSH ES
  001d:0653  PUSH BX
  001d:0654  PUSH word ptr [BP + -0x1c]
  001d:0657  PUSH word ptr [BP + -0x1e]
  001d:065a  CALL 0x001d:0349
  001d:065d  MOV word ptr [BP + -0x1a],AX
  001d:0660  CMP AX,-0x1
  001d:0663  JG 0x001d:0681
  001d:0665  LES BX,[BP + -0x8]
  001d:0668  MOV CX,word ptr ES:[BX + 0xa]
  001d:066c  LES SI,[BP + -0xc]
  001d:066f  MOV word ptr ES:[SI],CX
  001d:0672  PUSH ES
  001d:0673  LES BX,[BP + -0x8]
  001d:0676  MOV CX,word ptr ES:[BX + 0xc]
  001d:067a  POP ES
  001d:067b  MOV word ptr ES:[SI + 0x2],CX
  001d:067f  JMP 0x001d:06c2
  001d:0681  LES BX,[BP + 0x8]
  001d:0684  PUSH ES
  001d:0685  PUSH BX
  001d:0686  LES BX,[BP + 0x4]
  001d:0689  PUSH ES
  001d:068a  PUSH BX
  001d:068b  CALL 0x001d:010f
  001d:068e  LES BX,[BP + 0x4]
  001d:0691  MOV byte ptr ES:[BX + 0x23],0xff
  001d:0696  MOV AX,word ptr ES:[BX + 0x2b]
  001d:069a  OR AX,word ptr ES:[BX + 0x29]
  001d:069e  JZ 0x001d:06fa
  001d:06a0  LEA AX,[BP + -0x18]
  001d:06a3  PUSH SS
  001d:06a4  PUSH AX
  001d:06a5  LES BX,[BP + -0x4]
  001d:06a8  MOV AX,word ptr ES:[BX + 0x6]
  001d:06ac  MOV DX,0x0
  001d:06af  PUSH DX
  001d:06b0  PUSH AX
  001d:06b1  MOV AX,0x0
  001d:06b4  PUSH AX
  001d:06b5  CALLF 0x01fa:0087
  001d:06ba  CMP AX,0x2
  001d:06bd  JZ 0x001d:06c5
  001d:06bf  MOV AX,0xfe87
  001d:06c2  JMP 0x001d:07b3
  001d:06c5  LES SI,[BP + -0x4]
  001d:06c8  MOV CX,word ptr ES:[SI + 0x6]
  001d:06cc  PUSH ES
  001d:06cd  LES DI,[BP + -0x18]
  001d:06d0  PUSH DS
  001d:06d1  MOV DS,word ptr [BP + -0x24]
  001d:06d4  CLD
  001d:06d5  MOVSB.REP ES:DI,SI
  001d:06d7  POP DS
  001d:06d8  POP CX
  001d:06d9  LES BX,[BP + -0x4]
  001d:06dc  MOV AX,word ptr ES:[BX + 0x8]
  001d:06e0  LES SI,[BP + -0x8]
  001d:06e3  SUB AX,word ptr ES:[SI + 0xa]
  001d:06e7  MOV word ptr [BP + -0x22],AX
  001d:06ea  PUSH ES
  001d:06eb  LES BX,[BP + -0x4]
  001d:06ee  MOV AX,word ptr ES:[BX + 0xa]
  001d:06f2  POP ES
  001d:06f3  SUB AX,word ptr ES:[SI + 0xc]
  001d:06f7  MOV word ptr [BP + -0x20],AX
  001d:06fa  MOV AX,word ptr [BP + -0x1c]
  001d:06fd  LES BX,[BP + -0x8]
  001d:0700  MOV word ptr ES:[BX + 0xa],AX
  001d:0704  MOV AX,word ptr [BP + -0x1e]
  001d:0707  MOV word ptr ES:[BX + 0xc],AX
  001d:070b  LES SI,[BP + -0x10]
  001d:070e  CMP byte ptr ES:[SI],0xff
  001d:0712  JNZ 0x001d:072f
  001d:0714  LES BX,[BP + 0x4]
  001d:0717  CMP byte ptr ES:[BX],0x0
  001d:071b  JNZ 0x001d:072f
  001d:071d  LES BX,[BP + 0x8]
  001d:0720  PUSH ES
  001d:0721  PUSH BX
  001d:0722  LES BX,[BP + 0x4]
  001d:0725  PUSH ES
  001d:0726  PUSH BX
  001d:0727  LES BX,[BP + -0x8]
  001d:072a  PUSH ES
  001d:072b  PUSH BX
  001d:072c  CALL 0x001d:02ad
  001d:072f  LES BX,[BP + 0x4]
  001d:0732  MOV AX,word ptr ES:[BX + 0x2b]
  001d:0736  OR AX,word ptr ES:[BX + 0x29]
  001d:073a  JZ 0x001d:079b
  001d:073c  LES BX,[BP + -0x8]
  001d:073f  MOV AX,word ptr ES:[BX + 0xa]
  001d:0743  ADD word ptr [BP + -0x22],AX
  001d:0746  MOV AX,word ptr ES:[BX + 0xc]
  001d:074a  ADD word ptr [BP + -0x20],AX
  001d:074d  LES BX,[BP + -0x18]
  001d:0750  PUSH ES
  001d:0751  PUSH BX
  001d:0752  LES BX,[BP + -0x4]
  001d:0755  PUSH ES
  001d:0756  PUSH BX
  001d:0757  CALLF 0x018e:0118
  001d:075c  MOV AX,word ptr [BP + -0x22]
  001d:075f  LES BX,[BP + -0x4]
  001d:0762  MOV word ptr ES:[BX + 0x8],AX
  001d:0766  MOV AX,word ptr [BP + -0x20]
  001d:0769  MOV word ptr ES:[BX + 0xa],AX
  001d:076d  PUSH ES
  001d:076e  LES SI,[BP + -0x18]
  001d:0771  MOV AX,word ptr ES:[SI + 0xc]
  001d:0775  POP ES
  001d:0776  MOV word ptr ES:[BX + 0xc],AX
  001d:077a  PUSH ES
  001d:077b  LES SI,[BP + -0x18]
  001d:077e  MOV AX,word ptr ES:[SI + 0xe]
  001d:0782  POP ES
  001d:0783  MOV word ptr ES:[BX + 0xe],AX
  001d:0787  LES BX,[BP + -0x18]
  001d:078a  PUSH ES
  001d:078b  PUSH BX
  001d:078c  CALLF 0x01fa:0090
  001d:0791  CMP AX,0x2
  001d:0794  JZ 0x001d:079b
  001d:0796  MOV AX,0xfeca
  001d:0799  JMP 0x001d:07b3
  001d:079b  LES BX,[BP + 0x8]
  001d:079e  PUSH ES
  001d:079f  PUSH BX
  001d:07a0  LES BX,[BP + 0x4]
  001d:07a3  PUSH ES
  001d:07a4  PUSH BX
  001d:07a5  CALL 0x001d:0002
  001d:07a8  MOV word ptr [BP + -0x1a],AX
  001d:07ab  CMP AX,-0x1
  001d:07ae  JLE 0x001d:07b3
  001d:07b0  MOV AX,0x2
  001d:07b3  MOV SP,BP
  001d:07b5  POP BP
  001d:07b6  RET 0x8

FUN_001d_07b9:
  001d:07b9  PUSH BP
  001d:07ba  MOV BP,SP
  001d:07bc  PUSH CX
  001d:07bd  PUSH CX
  001d:07be  LES BX,[BP + 0x18]
  001d:07c1  LES AX,ES:[BX + 0x24]
  001d:07c5  MOV word ptr [BP + -0x4],AX
  001d:07c8  MOV word ptr [BP + -0x2],ES
  001d:07cb  MOV AX,0x0
  001d:07ce  MOV DX,AX
  001d:07d0  LES BX,[BP + 0xa]
  001d:07d3  MOV word ptr ES:[BX],AX
  001d:07d6  MOV word ptr ES:[BX + 0x2],DX
  001d:07da  LES BX,[BP + 0x6]
  001d:07dd  MOV word ptr ES:[BX],AX
  001d:07e0  MOV word ptr ES:[BX + 0x2],DX
  001d:07e4  CMP byte ptr [BP + 0x12],0x1
  001d:07e8  JNZ 0x001d:081d
  001d:07ea  MOV AX,word ptr [BP + 0x10]
  001d:07ed  OR AX,word ptr [BP + 0xe]
  001d:07f0  JNZ 0x001d:07f7
  001d:07f2  MOV AX,0xffff
  001d:07f5  JMP 0x001d:0856
  001d:07f7  LES BX,[BP + 0x18]
  001d:07fa  PUSH ES
  001d:07fb  PUSH BX
  001d:07fc  LES SI,[BP + -0x4]
  001d:07ff  MOV DI,word ptr ES:[SI + 0x6]
  001d:0803  MOV BX,SI
  001d:0805  LEA AX,[BX + DI + 0x8]
  001d:0808  PUSH ES
  001d:0809  PUSH AX
  001d:080a  LES BX,[BP + -0x4]
  001d:080d  PUSH word ptr ES:[BX + 0x2]
  001d:0811  LES BX,[BP + 0xe]
  001d:0814  PUSH ES
  001d:0815  PUSH BX
  001d:0816  CALLF 0x0015:088a
  001d:081b  JMP 0x001d:0856
  001d:081d  LES BX,[BP + 0x18]
  001d:0820  PUSH ES
  001d:0821  PUSH BX
  001d:0822  LES BX,[BP + 0x14]
  001d:0825  PUSH ES
  001d:0826  PUSH BX
  001d:0827  PUSH word ptr [BP + 0x12]
  001d:082a  LES BX,[BP + 0xe]
  001d:082d  PUSH ES
  001d:082e  PUSH BX
  001d:082f  LES BX,[BP + 0xa]
  001d:0832  PUSH ES
  001d:0833  PUSH BX
  001d:0834  LES BX,[BP + 0x6]
  001d:0837  PUSH ES
  001d:0838  PUSH BX
  001d:0839  PUSH word ptr [BP + 0x4]
  001d:083c  LES SI,[BP + -0x4]
  001d:083f  MOV DI,word ptr ES:[SI + 0x6]
  001d:0843  MOV BX,SI
  001d:0845  LEA AX,[BX + DI + 0x8]
  001d:0848  PUSH ES
  001d:0849  PUSH AX
  001d:084a  LES BX,[BP + -0x4]
  001d:084d  PUSH word ptr ES:[BX + 0x2]
  001d:0851  CALLF 0x014c:0002
  001d:0856  MOV SP,BP
  001d:0858  POP BP
  001d:0859  RET 0x18

FUN_001d_085c:
  001d:085c  PUSH BP
  001d:085d  MOV BP,SP
  001d:085f  SUB SP,0xa
  001d:0862  LES BX,[BP + 0x8]
  001d:0865  LES AX,ES:[BX + 0x3]
  001d:0869  MOV word ptr [BP + -0x8],AX
  001d:086c  MOV word ptr [BP + -0x6],ES
  001d:086f  LES BX,[BP + 0x4]
  001d:0872  PUSH ES
  001d:0873  PUSH BX
  001d:0874  MOV AX,0xe
  001d:0877  PUSH AX
  001d:0878  CALLF 0x01e2:0002
  001d:087d  MOV word ptr [BP + -0x4],BX
  001d:0880  MOV word ptr [BP + -0x2],ES
  001d:0883  LES SI,[BP + 0xc]
  001d:0886  LEA AX,[SI + 0x38]
  001d:0889  PUSH ES
  001d:088a  PUSH AX
  001d:088b  LES BX,[BP + -0x4]
  001d:088e  MOV AX,word ptr ES:[BX + 0x1]
  001d:0892  ADD AX,0xe
  001d:0895  INC AX
  001d:0896  PUSH AX
  001d:0897  CALL 0x001d:0203
  001d:089a  MOV word ptr [BP + -0xa],AX
  001d:089d  CMP AX,-0x1
  001d:08a0  JLE 0x001d:08f8
  001d:08a2  LES BX,[BP + 0xc]
  001d:08a5  LES AX,ES:[BX + 0x38]
  001d:08a9  MOV word ptr [BP + -0x8],AX
  001d:08ac  MOV word ptr [BP + -0x6],ES
  001d:08af  PUSH ES
  001d:08b0  LES BX,[BP + 0x8]
  001d:08b3  MOV word ptr ES:[BX + 0x3],AX
  001d:08b7  POP DX
  001d:08b8  MOV word ptr ES:[BX + 0x5],DX
  001d:08bc  PUSH DX
  001d:08bd  PUSH AX
  001d:08be  MOV AX,0xe
  001d:08c1  PUSH AX
  001d:08c2  CALLF 0x01e2:0002
  001d:08c7  PUSH ES
  001d:08c8  LES SI,[BP + -0x4]
  001d:08cb  MOV CX,word ptr ES:[SI + 0x1]
  001d:08cf  MOV DI,BX
  001d:08d1  LES SI,[BP + -0x4]
  001d:08d4  PUSH DS
  001d:08d5  PUSH ES
  001d:08d6  MOV ES,word ptr [BP + -0xc]
  001d:08d9  POP DS
  001d:08da  CLD
  001d:08db  MOVSB.REP ES:DI,SI
  001d:08dd  POP DS
  001d:08de  POP CX
  001d:08df  LES BX,[BP + -0x4]
  001d:08e2  MOV AX,word ptr ES:[BX + 0x1]
  001d:08e6  ADD AX,0xe
  001d:08e9  LES BX,[BP + -0x8]
  001d:08ec  MOV word ptr ES:[BX + 0x1],AX
  001d:08f0  MOV byte ptr ES:[BX + 0x9],0x0
  001d:08f5  MOV AX,0x2
  001d:08f8  MOV SP,BP
  001d:08fa  POP BP
  001d:08fb  RET 0xc

FUN_001d_08fe:
  001d:08fe  PUSH BP
  001d:08ff  MOV BP,SP
  001d:0901  SUB SP,0x7c
  001d:0904  LES BX,[BP + 0x8]
  001d:0907  LES AX,ES:[BX + 0x2]
  001d:090b  MOV word ptr [BP + -0x4],AX
  001d:090e  MOV word ptr [BP + -0x2],ES
  001d:0911  LES BX,[BP + 0x8]
  001d:0914  LEA BX,[BX + 0x74]
  001d:0917  MOV word ptr [BP + -0x1c],BX
  001d:091a  MOV word ptr [BP + -0x1a],ES
  001d:091d  MOV AX,word ptr ES:[BX + 0x8]
  001d:0921  MOV word ptr [BP + -0x2c],AX
  001d:0924  LES BX,[BP + 0x4]
  001d:0927  LES AX,ES:[BX + 0x3]
  001d:092b  MOV word ptr [BP + -0x18],AX
  001d:092e  MOV word ptr [BP + -0x16],ES
  001d:0931  LES BX,[BP + 0x4]
  001d:0934  LES AX,ES:[BX + 0xf]
  001d:0938  MOV word ptr [BP + -0x14],AX
  001d:093b  MOV word ptr [BP + -0x12],ES
  001d:093e  LES SI,[BP + 0x4]
  001d:0941  LEA DI,[BP + -0x7c]
  001d:0944  MOV CX,0x4b
  001d:0947  PUSH DS
  001d:0948  PUSH ES
  001d:0949  PUSH SS
  001d:094a  POP ES
  001d:094b  POP DS
  001d:094c  CLD
  001d:094d  MOVSB.REP ES:DI,SI
  001d:094f  POP DS
  001d:0950  LES BX,[BP + 0x4]
  001d:0953  LES AX,ES:[BX + 0x7]
  001d:0957  MOV word ptr [BP + -0x24],AX
  001d:095a  MOV word ptr [BP + -0x22],ES
  001d:095d  LES BX,[BP + 0x4]
  001d:0960  LES AX,ES:[BX + 0xb]
  001d:0964  MOV word ptr [BP + -0x28],AX
  001d:0967  MOV word ptr [BP + -0x26],ES
  001d:096a  LES BX,[BP + -0x18]
  001d:096d  MOV AX,word ptr ES:[BX + 0xe]
  001d:0971  MOV word ptr [BP + -0x2a],AX
  001d:0974  LES BX,[BP + 0x8]
  001d:0977  PUSH ES
  001d:0978  PUSH BX
  001d:0979  LES BX,[BP + 0x4]
  001d:097c  PUSH ES
  001d:097d  PUSH BX
  001d:097e  CALL 0x001d:010f
  001d:0981  LES BX,[BP + -0x4]
  001d:0984  CMP byte ptr ES:[BX + 0x29],0x0
  001d:0989  JNZ 0x001d:09a2
  001d:098b  CMP byte ptr ES:[BX],0x0
  001d:098f  JNZ 0x001d:09a2
  001d:0991  MOV AX,0x0
  001d:0994  MOV DX,AX
  001d:0996  MOV word ptr [BP + -0x20],AX
  001d:0999  MOV word ptr [BP + -0x1e],DX
  001d:099c  MOV byte ptr [BP + -0x31],0x6
  001d:09a0  JMP 0x001d:09b2
  001d:09a2  LES BX,[BP + -0x18]
  001d:09a5  LEA AX,[BX + 0xe]
  001d:09a8  MOV word ptr [BP + -0x20],AX
  001d:09ab  MOV word ptr [BP + -0x1e],ES
  001d:09ae  MOV byte ptr [BP + -0x31],0x2
  001d:09b2  LES BX,[BP + 0x8]
  001d:09b5  PUSH ES
  001d:09b6  PUSH BX
  001d:09b7  LES BX,[BP + -0x4]
  001d:09ba  LEA AX,[BX + 0x24]
  001d:09bd  PUSH ES
  001d:09be  PUSH AX
  001d:09bf  LES BX,[BP + -0x4]
  001d:09c2  PUSH word ptr ES:[BX + 0x29]
  001d:09c6  LES BX,[BP + -0x20]
  001d:09c9  PUSH ES
  001d:09ca  PUSH BX
  001d:09cb  LES BX,[BP + 0x4]
  001d:09ce  LEA AX,[BX + 0x7]
  001d:09d1  PUSH ES
  001d:09d2  PUSH AX
  001d:09d3  LES BX,[BP + 0x4]
  001d:09d6  LEA AX,[BX + 0xb]
  001d:09d9  PUSH ES
  001d:09da  PUSH AX
  001d:09db  PUSH word ptr [BP + -0x31]
  001d:09de  CALL 0x001d:07b9
  001d:09e1  MOV word ptr [BP + -0x2e],AX
  001d:09e4  MOV CX,0x2
  001d:09e7  CMP AX,CX
  001d:09e9  JGE 0x001d:0a22
  001d:09eb  CMP byte ptr [BP + -0x31],CL
  001d:09ee  JNZ 0x001d:0a22
  001d:09f0  LES BX,[BP + 0x8]
  001d:09f3  PUSH ES
  001d:09f4  PUSH BX
  001d:09f5  LES BX,[BP + -0x4]
  001d:09f8  LEA AX,[BX + 0x24]
  001d:09fb  PUSH ES
  001d:09fc  PUSH AX
  001d:09fd  LES BX,[BP + -0x4]
  001d:0a00  PUSH word ptr ES:[BX + 0x29]
  001d:0a04  LES BX,[BP + -0x20]
  001d:0a07  PUSH ES
  001d:0a08  PUSH BX
  001d:0a09  LES BX,[BP + 0x4]
  001d:0a0c  LEA AX,[BX + 0x7]
  001d:0a0f  PUSH ES
  001d:0a10  PUSH AX
  001d:0a11  LES BX,[BP + 0x4]
  001d:0a14  LEA AX,[BX + 0xb]
  001d:0a17  PUSH ES
  001d:0a18  PUSH AX
  001d:0a19  MOV AL,0x5
  001d:0a1b  PUSH AX
  001d:0a1c  CALL 0x001d:07b9
  001d:0a1f  MOV word ptr [BP + -0x2e],AX
  001d:0a22  CMP word ptr [BP + -0x2e],0x2
  001d:0a26  JGE 0x001d:0a68
  001d:0a28  LES AX,[BP + -0x24]
  001d:0a2b  PUSH ES
  001d:0a2c  LES BX,[BP + 0x4]
  001d:0a2f  MOV word ptr ES:[BX + 0x7],AX
  001d:0a33  POP DX
  001d:0a34  MOV word ptr ES:[BX + 0x9],DX
  001d:0a38  PUSH ES
  001d:0a39  LES AX,[BP + -0x28]
  001d:0a3c  PUSH ES
  001d:0a3d  MOV ES,word ptr [BP + -0x7e]
  001d:0a40  MOV word ptr ES:[BX + 0xb],AX
  001d:0a44  POP DX
  001d:0a45  MOV word ptr ES:[BX + 0xd],DX
  001d:0a49  MOV AX,word ptr [BP + -0x2a]
  001d:0a4c  LES SI,[BP + -0x18]
  001d:0a4f  MOV word ptr ES:[SI + 0xe],AX
  001d:0a53  LES DI,[BP + 0x8]
  001d:0a56  PUSH ES
  001d:0a57  PUSH DI
  001d:0a58  MOV ES,word ptr [BP + -0x7e]
  001d:0a5b  PUSH ES
  001d:0a5c  PUSH BX
  001d:0a5d  CALL 0x001d:0002
  001d:0a60  MOV word ptr [BP + -0x30],AX
  001d:0a63  MOV AX,word ptr [BP + -0x2e]
  001d:0a66  JMP 0x001d:0ad9
  001d:0a68  LES BX,[BP + -0x1c]
  001d:0a6b  MOV AX,word ptr ES:[BX + 0x8]
  001d:0a6f  CMP AX,word ptr [BP + -0x2c]
  001d:0a72  JZ 0x001d:0a94
  001d:0a74  LES BX,[BP + 0x8]
  001d:0a77  PUSH ES
  001d:0a78  PUSH BX
  001d:0a79  MOV AL,0xb
  001d:0a7b  PUSH AX
  001d:0a7c  CALLF 0x005f:06c8
  001d:0a81  MOV word ptr [BP + -0x2e],AX
  001d:0a84  CMP AX,-0x1
  001d:0a87  JG 0x001d:0a94
  001d:0a89  LES BX,[BP + 0x8]
  001d:0a8c  PUSH ES
  001d:0a8d  PUSH BX
  001d:0a8e  PUSH AX
  001d:0a8f  CALLF 0x0182:0002
  001d:0a94  LES BX,[BP + 0x4]
  001d:0a97  LES AX,ES:[BX + 0x29]
  001d:0a9b  MOV DI,ES
  001d:0a9d  OR DI,AX
  001d:0a9f  JZ 0x001d:0abd
  001d:0aa1  PUSH ES
  001d:0aa2  PUSH AX
  001d:0aa3  CALLF 0x01fa:0090
  001d:0aa8  CMP AX,0x2
  001d:0aab  JNZ 0x001d:0ad6
  001d:0aad  MOV AX,0x0
  001d:0ab0  MOV DX,AX
  001d:0ab2  LES BX,[BP + 0x4]
  001d:0ab5  MOV word ptr ES:[BX + 0x29],AX
  001d:0ab9  MOV word ptr ES:[BX + 0x2b],DX
  001d:0abd  LES BX,[BP + 0x4]
  001d:0ac0  LES AX,ES:[BX + 0x2d]
  001d:0ac4  MOV DI,ES
  001d:0ac6  OR DI,AX
  001d:0ac8  JZ 0x001d:0aec
  001d:0aca  PUSH ES
  001d:0acb  PUSH AX
  001d:0acc  CALLF 0x01fa:0090
  001d:0ad1  CMP AX,0x2
  001d:0ad4  JZ 0x001d:0adc
  001d:0ad6  MOV AX,0xfeca
  001d:0ad9  JMP 0x001d:0ca4
  001d:0adc  MOV AX,0x0
  001d:0adf  MOV DX,AX
  001d:0ae1  LES BX,[BP + 0x4]
  001d:0ae4  MOV word ptr ES:[BX + 0x2d],AX
  001d:0ae8  MOV word ptr ES:[BX + 0x2f],DX
  001d:0aec  LES BX,[BP + -0x4]
  001d:0aef  CMP byte ptr ES:[BX],0x0
  001d:0af3  JNZ 0x001d:0b60
  001d:0af5  CMP byte ptr ES:[BX + 0x29],0x0
  001d:0afa  JNZ 0x001d:0b60
  001d:0afc  LES BX,[BP + 0x4]
  001d:0aff  LES AX,ES:[BX + 0x7]
  001d:0b03  MOV word ptr [BP + -0x8],AX
  001d:0b06  MOV word ptr [BP + -0x6],ES
  001d:0b09  PUSH ES
  001d:0b0a  PUSH AX
  001d:0b0b  MOV BX,AX
  001d:0b0d  PUSH word ptr ES:[BX + 0x1]
  001d:0b11  CALLF 0x01e2:0002
  001d:0b16  MOV word ptr [BP + -0x10],BX
  001d:0b19  MOV word ptr [BP + -0xe],ES
  001d:0b1c  LES BX,[BP + 0x8]
  001d:0b1f  PUSH ES
  001d:0b20  PUSH BX
  001d:0b21  LES BX,[BP + 0x4]
  001d:0b24  PUSH ES
  001d:0b25  PUSH BX
  001d:0b26  LES BX,[BP + -0x10]
  001d:0b29  PUSH ES
  001d:0b2a  PUSH BX
  001d:0b2b  CALL 0x001d:085c
  001d:0b2e  MOV word ptr [BP + -0x2e],AX
  001d:0b31  CMP AX,-0x1
  001d:0b34  JLE 0x001d:0ad9
  001d:0b36  LES BX,[BP + 0x4]
  001d:0b39  LES AX,ES:[BX + 0x3]
  001d:0b3d  MOV word ptr [BP + -0x18],AX
  001d:0b40  MOV word ptr [BP + -0x16],ES
  001d:0b43  LES BX,[BP + -0x8]
  001d:0b46  MOV AX,word ptr ES:[BX + 0xc]
  001d:0b4a  LES SI,[BP + 0x4]
  001d:0b4d  MOV word ptr ES:[SI + 0x1d],AX
  001d:0b51  PUSH ES
  001d:0b52  LES BX,[BP + -0x8]
  001d:0b55  MOV AX,word ptr ES:[BX + 0xe]
  001d:0b59  POP ES
  001d:0b5a  MOV word ptr ES:[SI + 0x1b],AX
  001d:0b5e  JMP 0x001d:0bd7
  001d:0b60  LES BX,[BP + -0x4]
  001d:0b63  CMP byte ptr ES:[BX],0x0
  001d:0b67  JNZ 0x001d:0b8b
  001d:0b69  MOV AL,0x1
  001d:0b6b  LES BX,[BP + -0x18]
  001d:0b6e  MOV byte ptr ES:[BX],AL
  001d:0b71  MOV word ptr ES:[BX + 0x1],0x10
  001d:0b77  MOV byte ptr ES:[BX + 0x3],AL
  001d:0b7b  MOV byte ptr ES:[BX + 0x4],0x0
  001d:0b80  MOV word ptr ES:[BX + 0x5],0x4
  001d:0b86  MOV byte ptr ES:[BX + 0x9],0x3
  001d:0b8b  LES BX,[BP + -0x14]
  001d:0b8e  MOV AX,word ptr ES:[BX]
  001d:0b91  LES SI,[BP + -0x18]
  001d:0b94  MOV word ptr ES:[SI + 0xa],AX
  001d:0b98  PUSH ES
  001d:0b99  LES BX,[BP + -0x14]
  001d:0b9c  MOV AX,word ptr ES:[BX + 0x2]
  001d:0ba0  POP ES
  001d:0ba1  MOV word ptr ES:[SI + 0xc],AX
  001d:0ba5  LES BX,[BP + 0x8]
  001d:0ba8  PUSH ES
  001d:0ba9  PUSH BX
  001d:0baa  LES BX,[BP + 0x4]
  001d:0bad  PUSH ES
  001d:0bae  PUSH BX
  001d:0baf  LES BX,[BP + -0x18]
  001d:0bb2  PUSH word ptr ES:[BX + 0xe]
  001d:0bb6  CALLF 0x0158:0002
  001d:0bbb  LES BX,[BP + -0x4]
  001d:0bbe  MOV AL,byte ptr ES:[BX]
  001d:0bc1  RCR AL,0x1
  001d:0bc3  JNC 0x001d:0bd7
  001d:0bc5  LES BX,[BP + 0x8]
  001d:0bc8  PUSH ES
  001d:0bc9  PUSH BX
  001d:0bca  LES BX,[BP + 0x4]
  001d:0bcd  PUSH ES
  001d:0bce  PUSH BX
  001d:0bcf  LES BX,[BP + -0x18]
  001d:0bd2  PUSH ES
  001d:0bd3  PUSH BX
  001d:0bd4  CALL 0x001d:02ad
  001d:0bd7  MOV AX,0x0
  001d:0bda  MOV DX,AX
  001d:0bdc  LES BX,[BP + 0x4]
  001d:0bdf  MOV word ptr ES:[BX + 0x7],AX
  001d:0be3  MOV word ptr ES:[BX + 0x9],DX
  001d:0be7  MOV byte ptr ES:[BX + 0x1],0xff
  001d:0bec  MOV byte ptr ES:[BX + 0x28],0x8
  001d:0bf1  CMP word ptr ES:[BX + 0x31],0x0
  001d:0bf6  JNZ 0x001d:0c2c
  001d:0bf8  LES BX,[BP + 0x8]
  001d:0bfb  PUSH ES
  001d:0bfc  PUSH BX
  001d:0bfd  MOV AL,0x2
  001d:0bff  PUSH AX
  001d:0c00  LES BX,[BP + 0x4]
  001d:0c03  LEA AX,[BX + 0x33]
  001d:0c06  PUSH ES
  001d:0c07  PUSH AX
  001d:0c08  LES BX,[BP + 0x4]
  001d:0c0b  LEA AX,[BX + 0x31]
  001d:0c0e  PUSH ES
  001d:0c0f  PUSH AX
  001d:0c10  CALLF 0x0168:0002
  001d:0c15  CMP AX,0x2
  001d:0c18  JGE 0x001d:0c2c
  001d:0c1a  LES BX,[BP + 0x8]
  001d:0c1d  PUSH ES
  001d:0c1e  PUSH BX
  001d:0c1f  LES BX,[BP + 0x4]
  001d:0c22  PUSH ES
  001d:0c23  PUSH BX
  001d:0c24  CALL 0x001d:0fd5
  001d:0c27  MOV AX,0xfecd
  001d:0c2a  JMP 0x001d:0ca4
  001d:0c2c  LES BX,[BP + 0x8]
  001d:0c2f  PUSH ES
  001d:0c30  PUSH BX
  001d:0c31  LES BX,[BP + 0x4]
  001d:0c34  PUSH ES
  001d:0c35  PUSH BX
  001d:0c36  LES BX,[BP + -0x14]
  001d:0c39  PUSH word ptr ES:[BX]
  001d:0c3c  PUSH word ptr ES:[BX + 0x2]
  001d:0c40  CALL 0x001d:0349
  001d:0c43  MOV word ptr [BP + -0x30],AX
  001d:0c46  CMP AX,-0x1
  001d:0c49  JG 0x001d:0c6a
  001d:0c4b  LEA SI,[BP + -0x7c]
  001d:0c4e  LES DI,[BP + 0x4]
  001d:0c51  MOV CX,0x4b
  001d:0c54  PUSH DS
  001d:0c55  PUSH SS
  001d:0c56  POP DS
  001d:0c57  CLD
  001d:0c58  MOVSB.REP ES:DI,SI
  001d:0c5a  POP DS
  001d:0c5b  MOV AX,word ptr [BP + -0x2a]
  001d:0c5e  LES BX,[BP + -0x18]
  001d:0c61  MOV word ptr ES:[BX + 0xe],AX
  001d:0c65  MOV AX,word ptr [BP + -0x30]
  001d:0c68  JMP 0x001d:0ca4
  001d:0c6a  LES BX,[BP + 0x4]
  001d:0c6d  CMP byte ptr ES:[BX + 0x2],0xff
  001d:0c72  JNZ 0x001d:0c8c
  001d:0c74  MOV byte ptr ES:[BX + 0x2],0x0
  001d:0c79  LES BX,[BP + 0x8]
  001d:0c7c  PUSH ES
  001d:0c7d  PUSH BX
  001d:0c7e  LES BX,[BP + -0x24]
  001d:0c81  PUSH ES
  001d:0c82  PUSH BX
  001d:0c83  MOV AX,0xfffe
  001d:0c86  PUSH AX
  001d:0c87  CALLF 0x0112:0002
  001d:0c8c  LES BX,[BP + 0x8]
  001d:0c8f  PUSH ES
  001d:0c90  PUSH BX
  001d:0c91  LES BX,[BP + 0x4]
  001d:0c94  PUSH ES
  001d:0c95  PUSH BX
  001d:0c96  CALL 0x001d:0002
  001d:0c99  MOV word ptr [BP + -0x30],AX
  001d:0c9c  CMP AX,-0x1
  001d:0c9f  JLE 0x001d:0ca4
  001d:0ca1  MOV AX,0x2
  001d:0ca4  MOV SP,BP
  001d:0ca6  POP BP
  001d:0ca7  RET 0x8

FUN_001d_0caa:
  001d:0caa  PUSH BP
  001d:0cab  MOV BP,SP
  001d:0cad  SUB SP,0x2c
  001d:0cb0  LES BX,[BP + 0x8]
  001d:0cb3  LES BX,ES:[BX + 0x2]
  001d:0cb7  MOV word ptr [BP + -0x4],BX
  001d:0cba  MOV word ptr [BP + -0x2],ES
  001d:0cbd  CMP byte ptr ES:[BX + 0x28],0x1
  001d:0cc2  JNZ 0x001d:0cca
  001d:0cc4  MOV AX,0xfdbd
  001d:0cc7  JMP 0x001d:0fcf
  001d:0cca  LES BX,[BP + 0x4]
  001d:0ccd  MOV byte ptr ES:[BX + 0x23],0xff
  001d:0cd2  LES AX,ES:[BX + 0xf]
  001d:0cd6  MOV word ptr [BP + -0xc],AX
  001d:0cd9  MOV word ptr [BP + -0xa],ES
  001d:0cdc  LES BX,[BP + 0x4]
  001d:0cdf  LES AX,ES:[BX + 0x3]
  001d:0ce3  MOV word ptr [BP + -0x18],AX
  001d:0ce6  MOV word ptr [BP + -0x16],ES
  001d:0ce9  LES BX,[BP + 0x4]
  001d:0cec  LES AX,ES:[BX + 0x7]
  001d:0cf0  MOV word ptr [BP + -0x20],AX
  001d:0cf3  MOV word ptr [BP + -0x1e],ES
  001d:0cf6  LES BX,[BP + 0x4]
  001d:0cf9  LES AX,ES:[BX + 0xb]
  001d:0cfd  MOV word ptr [BP + -0x24],AX
  001d:0d00  MOV word ptr [BP + -0x22],ES
  001d:0d03  LES BX,[BP + -0x18]
  001d:0d06  MOV AX,word ptr ES:[BX + 0xe]
  001d:0d0a  MOV word ptr [BP + -0x26],AX
  001d:0d0d  LES BX,[BP + 0x8]
  001d:0d10  PUSH ES
  001d:0d11  PUSH BX
  001d:0d12  LES BX,[BP + 0x4]
  001d:0d15  PUSH ES
  001d:0d16  PUSH BX
  001d:0d17  CALL 0x001d:010f
  001d:0d1a  LES BX,[BP + -0x4]
  001d:0d1d  CMP byte ptr ES:[BX],0xff
  001d:0d21  JNZ 0x001d:0d35
  001d:0d23  LES BX,[BP + -0x18]
  001d:0d26  LEA AX,[BX + 0xe]
  001d:0d29  MOV word ptr [BP + -0x1c],AX
  001d:0d2c  MOV word ptr [BP + -0x1a],ES
  001d:0d2f  MOV byte ptr [BP + -0x2b],0x2
  001d:0d33  JMP 0x001d:0d44
  001d:0d35  MOV AX,0x0
  001d:0d38  MOV DX,AX
  001d:0d3a  MOV word ptr [BP + -0x1c],AX
  001d:0d3d  MOV word ptr [BP + -0x1a],DX
  001d:0d40  MOV byte ptr [BP + -0x2b],0x6
  001d:0d44  LES BX,[BP + 0x8]
  001d:0d47  PUSH ES
  001d:0d48  PUSH BX
  001d:0d49  LES BX,[BP + -0x4]
  001d:0d4c  LEA AX,[BX + 0x20]
  001d:0d4f  PUSH ES
  001d:0d50  PUSH AX
  001d:0d51  LES BX,[BP + -0x4]
  001d:0d54  PUSH word ptr ES:[BX + 0x28]
  001d:0d58  LES BX,[BP + -0x1c]
  001d:0d5b  PUSH ES
  001d:0d5c  PUSH BX
  001d:0d5d  LES BX,[BP + 0x4]
  001d:0d60  LEA AX,[BX + 0x7]
  001d:0d63  PUSH ES
  001d:0d64  PUSH AX
  001d:0d65  LES BX,[BP + 0x4]
  001d:0d68  LEA AX,[BX + 0xb]
  001d:0d6b  PUSH ES
  001d:0d6c  PUSH AX
  001d:0d6d  PUSH word ptr [BP + -0x2b]
  001d:0d70  CALL 0x001d:07b9
  001d:0d73  MOV word ptr [BP + -0x28],AX
  001d:0d76  MOV CX,0x2
  001d:0d79  CMP AX,CX
  001d:0d7b  JGE 0x001d:0db4
  001d:0d7d  CMP byte ptr [BP + -0x2b],CL
  001d:0d80  JNZ 0x001d:0db4
  001d:0d82  LES BX,[BP + 0x8]
  001d:0d85  PUSH ES
  001d:0d86  PUSH BX
  001d:0d87  LES BX,[BP + -0x4]
  001d:0d8a  LEA AX,[BX + 0x20]
  001d:0d8d  PUSH ES
  001d:0d8e  PUSH AX
  001d:0d8f  LES BX,[BP + -0x4]
  001d:0d92  PUSH word ptr ES:[BX + 0x28]
  001d:0d96  LES BX,[BP + -0x1c]
  001d:0d99  PUSH ES
  001d:0d9a  PUSH BX
  001d:0d9b  LES BX,[BP + 0x4]
  001d:0d9e  LEA AX,[BX + 0x7]
  001d:0da1  PUSH ES
  001d:0da2  PUSH AX
  001d:0da3  LES BX,[BP + 0x4]
  001d:0da6  LEA AX,[BX + 0xb]
  001d:0da9  PUSH ES
  001d:0daa  PUSH AX
  001d:0dab  MOV AL,0x5
  001d:0dad  PUSH AX
  001d:0dae  CALL 0x001d:07b9
  001d:0db1  MOV word ptr [BP + -0x28],AX
  001d:0db4  LES BX,[BP + -0x4]
  001d:0db7  CMP byte ptr ES:[BX],0x0
  001d:0dbb  JNZ 0x001d:0df7
  001d:0dbd  CMP word ptr [BP + -0x28],0x2
  001d:0dc1  JL 0x001d:0df7
  001d:0dc3  LES BX,[BP + 0x4]
  001d:0dc6  LES BX,ES:[BX + 0x7]
  001d:0dca  MOV word ptr [BP + -0x8],BX
  001d:0dcd  MOV word ptr [BP + -0x6],ES
  001d:0dd0  MOV AX,word ptr [BP + -0x8]
  001d:0dd3  ADD AX,word ptr ES:[BX + 0x1]
  001d:0dd7  MOV CX,word ptr [BP + -0x6]
  001d:0dda  MOV word ptr [BP + -0x10],AX
  001d:0ddd  MOV word ptr [BP + -0xe],CX
  001d:0de0  MOV BX,AX
  001d:0de2  MOV CX,ES
  001d:0de4  MOV DL,byte ptr ES:[BX + 0x4]
  001d:0de8  CMP DL,0x3
  001d:0deb  JZ 0x001d:0df2
  001d:0ded  CMP DL,0x4
  001d:0df0  JNZ 0x001d:0df7
  001d:0df2  MOV word ptr [BP + -0x28],0xfd85
  001d:0df7  CMP word ptr [BP + -0x28],0x2
  001d:0dfb  JGE 0x001d:0e3d
  001d:0dfd  LES AX,[BP + -0x20]
  001d:0e00  PUSH ES
  001d:0e01  LES BX,[BP + 0x4]
  001d:0e04  MOV word ptr ES:[BX + 0x7],AX
  001d:0e08  POP DX
  001d:0e09  MOV word ptr ES:[BX + 0x9],DX
  001d:0e0d  PUSH ES
  001d:0e0e  LES AX,[BP + -0x24]
  001d:0e11  PUSH ES
  001d:0e12  MOV ES,word ptr [BP + -0x2e]
  001d:0e15  MOV word ptr ES:[BX + 0xb],AX
  001d:0e19  POP DX
  001d:0e1a  MOV word ptr ES:[BX + 0xd],DX
  001d:0e1e  MOV AX,word ptr [BP + -0x26]
  001d:0e21  LES SI,[BP + -0x18]
  001d:0e24  MOV word ptr ES:[SI + 0xe],AX
  001d:0e28  LES DI,[BP + 0x8]
  001d:0e2b  PUSH ES
  001d:0e2c  PUSH DI
  001d:0e2d  MOV ES,word ptr [BP + -0x2e]
  001d:0e30  PUSH ES
  001d:0e31  PUSH BX
  001d:0e32  CALL 0x001d:0002
  001d:0e35  MOV word ptr [BP + -0x2a],AX
  001d:0e38  MOV AX,word ptr [BP + -0x28]
  001d:0e3b  JMP 0x001d:0eb6
  001d:0e3d  LES BX,[BP + 0x4]
  001d:0e40  CMP byte ptr ES:[BX + 0x2],0xff
  001d:0e45  JNZ 0x001d:0e5a
  001d:0e47  LES BX,[BP + 0x8]
  001d:0e4a  PUSH ES
  001d:0e4b  PUSH BX
  001d:0e4c  LES BX,[BP + -0x20]
  001d:0e4f  PUSH ES
  001d:0e50  PUSH BX
  001d:0e51  MOV AX,0xfffe
  001d:0e54  PUSH AX
  001d:0e55  CALLF 0x0112:0002
  001d:0e5a  LES BX,[BP + 0x8]
  001d:0e5d  PUSH ES
  001d:0e5e  PUSH BX
  001d:0e5f  LES BX,[BP + 0x4]
  001d:0e62  LES BX,ES:[BX + 0x7]
  001d:0e66  PUSH ES
  001d:0e67  PUSH BX
  001d:0e68  MOV AX,0x0
  001d:0e6b  PUSH AX
  001d:0e6c  CALLF 0x0112:0002
  001d:0e71  LES BX,[BP + 0x4]
  001d:0e74  LES AX,ES:[BX + 0x29]
  001d:0e78  MOV DI,ES
  001d:0e7a  OR DI,AX
  001d:0e7c  JZ 0x001d:0e9a
  001d:0e7e  PUSH ES
  001d:0e7f  PUSH AX
  001d:0e80  CALLF 0x01fa:0090
  001d:0e85  CMP AX,0x2
  001d:0e88  JNZ 0x001d:0eb3
  001d:0e8a  MOV AX,0x0
  001d:0e8d  MOV DX,AX
  001d:0e8f  LES BX,[BP + 0x4]
  001d:0e92  MOV word ptr ES:[BX + 0x29],AX
  001d:0e96  MOV word ptr ES:[BX + 0x2b],DX
  001d:0e9a  LES BX,[BP + 0x4]
  001d:0e9d  LES AX,ES:[BX + 0x2d]
  001d:0ea1  MOV DI,ES
  001d:0ea3  OR DI,AX
  001d:0ea5  JZ 0x001d:0ec9
  001d:0ea7  PUSH ES
  001d:0ea8  PUSH AX
  001d:0ea9  CALLF 0x01fa:0090
  001d:0eae  CMP AX,0x2
  001d:0eb1  JZ 0x001d:0eb9
  001d:0eb3  MOV AX,0xfeca
  001d:0eb6  JMP 0x001d:0fcf
  001d:0eb9  MOV AX,0x0
  001d:0ebc  MOV DX,AX
  001d:0ebe  LES BX,[BP + 0x4]
  001d:0ec1  MOV word ptr ES:[BX + 0x2d],AX
  001d:0ec5  MOV word ptr ES:[BX + 0x2f],DX
  001d:0ec9  LES BX,[BP + 0x4]
  001d:0ecc  LES AX,ES:[BX + 0x7]
  001d:0ed0  MOV word ptr [BP + -0x8],AX
  001d:0ed3  MOV word ptr [BP + -0x6],ES
  001d:0ed6  PUSH ES
  001d:0ed7  PUSH AX
  001d:0ed8  MOV BX,AX
  001d:0eda  PUSH word ptr ES:[BX + 0x1]
  001d:0ede  CALLF 0x01e2:0002
  001d:0ee3  MOV word ptr [BP + -0x10],BX
  001d:0ee6  MOV word ptr [BP + -0xe],ES
  001d:0ee9  MOV AX,word ptr ES:[BX + 0xa]
  001d:0eed  LES SI,[BP + -0xc]
  001d:0ef0  MOV word ptr ES:[SI],AX
  001d:0ef3  LES BX,[BP + -0x10]
  001d:0ef6  MOV CX,word ptr ES:[BX + 0xc]
  001d:0efa  LES SI,[BP + -0xc]
  001d:0efd  MOV word ptr ES:[SI + 0x2],CX
  001d:0f01  LES BX,[BP + -0x18]
  001d:0f04  MOV word ptr ES:[BX + 0xa],AX
  001d:0f08  MOV word ptr ES:[BX + 0xc],CX
  001d:0f0c  MOV word ptr ES:[BX + 0x5],0x4
  001d:0f12  LES BX,[BP + -0x10]
  001d:0f15  PUSH ES
  001d:0f16  PUSH BX
  001d:0f17  MOV AX,0x4000
  001d:0f1a  PUSH AX
  001d:0f1b  CALLF 0x0192:0002
  001d:0f20  LES BX,[BP + -0x18]
  001d:0f23  MOV word ptr ES:[BX + 0x7],AX
  001d:0f27  LES BX,[BP + 0x4]
  001d:0f2a  MOV byte ptr ES:[BX],0x0
  001d:0f2e  MOV byte ptr ES:[BX + 0x28],0x8
  001d:0f33  LES SI,[BP + -0x4]
  001d:0f36  CMP byte ptr ES:[SI],0x0
  001d:0f3a  JNZ 0x001d:0f80
  001d:0f3c  LES BX,[BP + 0x8]
  001d:0f3f  PUSH ES
  001d:0f40  PUSH BX
  001d:0f41  LES BX,[BP + 0x4]
  001d:0f44  PUSH ES
  001d:0f45  PUSH BX
  001d:0f46  LES BX,[BP + -0x10]
  001d:0f49  PUSH ES
  001d:0f4a  PUSH BX
  001d:0f4b  CALL 0x001d:085c
  001d:0f4e  MOV word ptr [BP + -0x28],AX
  001d:0f51  CMP AX,-0x1
  001d:0f54  JLE 0x001d:0fcf
  001d:0f56  LES BX,[BP + 0x4]
  001d:0f59  LES AX,ES:[BX + 0x3]
  001d:0f5d  MOV word ptr [BP + -0x18],AX
  001d:0f60  MOV word ptr [BP + -0x16],ES
  001d:0f63  LES BX,[BP + -0x8]
  001d:0f66  MOV AX,word ptr ES:[BX + 0xc]
  001d:0f6a  LES SI,[BP + 0x4]
  001d:0f6d  MOV word ptr ES:[SI + 0x1d],AX
  001d:0f71  PUSH ES
  001d:0f72  LES BX,[BP + -0x8]
  001d:0f75  MOV AX,word ptr ES:[BX + 0xe]
  001d:0f79  POP ES
  001d:0f7a  MOV word ptr ES:[SI + 0x1b],AX
  001d:0f7e  JMP 0x001d:0faa
  001d:0f80  LES BX,[BP + 0x8]
  001d:0f83  PUSH ES
  001d:0f84  PUSH BX
  001d:0f85  LES BX,[BP + 0x4]
  001d:0f88  PUSH ES
  001d:0f89  PUSH BX
  001d:0f8a  LES BX,[BP + -0x18]
  001d:0f8d  PUSH word ptr ES:[BX + 0xe]
  001d:0f91  CALLF 0x0158:0002
  001d:0f96  LES BX,[BP + 0x8]
  001d:0f99  PUSH ES
  001d:0f9a  PUSH BX
  001d:0f9b  LES BX,[BP + -0xc]
  001d:0f9e  PUSH ES
  001d:0f9f  PUSH BX
  001d:0fa0  LES BX,[BP + -0x18]
  001d:0fa3  PUSH word ptr ES:[BX + 0xe]
  001d:0fa7  CALL 0x001d:0314
  001d:0faa  LES BX,[BP + 0x4]
  001d:0fad  MOV byte ptr ES:[BX + 0x2],0xff
  001d:0fb2  MOV byte ptr ES:[BX + 0x1],0x0
  001d:0fb7  LES BX,[BP + 0x8]
  001d:0fba  PUSH ES
  001d:0fbb  PUSH BX
  001d:0fbc  LES BX,[BP + 0x4]
  001d:0fbf  PUSH ES
  001d:0fc0  PUSH BX
  001d:0fc1  CALL 0x001d:0002
  001d:0fc4  MOV word ptr [BP + -0x2a],AX
  001d:0fc7  CMP AX,-0x1
  001d:0fca  JLE 0x001d:0fcf
  001d:0fcc  MOV AX,0x2
  001d:0fcf  MOV SP,BP
  001d:0fd1  POP BP
  001d:0fd2  RET 0x8

FUN_001d_0fd5:
  001d:0fd5  PUSH BP
  001d:0fd6  MOV BP,SP
  001d:0fd8  SUB SP,0x6
  001d:0fdb  LES BX,[BP + 0x8]
  001d:0fde  LEA AX,[BX + 0x9c]
  001d:0fe2  MOV word ptr [BP + -0x6],AX
  001d:0fe5  MOV word ptr [BP + -0x4],ES
  001d:0fe8  LES BX,[BP + 0x8]
  001d:0feb  PUSH ES
  001d:0fec  PUSH BX
  001d:0fed  LES BX,[BP + 0x4]
  001d:0ff0  PUSH ES
  001d:0ff1  PUSH BX
  001d:0ff2  CALL 0x001d:010f
  001d:0ff5  LES BX,[BP + 0x4]
  001d:0ff8  CMP byte ptr ES:[BX + 0x2],0xff
  001d:0ffd  JNZ 0x001d:1016
  001d:0fff  LES BX,[BP + 0x8]
  001d:1002  PUSH ES
  001d:1003  PUSH BX
  001d:1004  LES BX,[BP + 0x4]
  001d:1007  LES BX,ES:[BX + 0x7]
  001d:100b  PUSH ES
  001d:100c  PUSH BX
  001d:100d  MOV AX,0xfffe
  001d:1010  PUSH AX
  001d:1011  CALLF 0x0112:0002
  001d:1016  LES BX,[BP + -0x6]
  001d:1019  MOV word ptr ES:[BX + 0x8],0x0
  001d:101f  MOV SP,BP
  001d:1021  POP BP
  001d:1022  RET 0x8

FUN_001d_1025:
  001d:1025  PUSH BP
  001d:1026  MOV BP,SP
  001d:1028  SUB SP,0x20
  001d:102b  LES BX,[BP + 0xe]
  001d:102e  LES BX,ES:[BX + 0x74]
  001d:1032  PUSH ES
  001d:1033  PUSH BX
  001d:1034  LES BX,[BP + 0xe]
  001d:1037  LES BX,ES:[BX + 0x88]
  001d:103c  PUSH ES
  001d:103d  PUSH BX
  001d:103e  PUSH word ptr [BP + 0xc]
  001d:1041  CALLF 0x00cb:0002
  001d:1046  MOV word ptr [BP + -0x10],BX
  001d:1049  MOV word ptr [BP + -0xe],ES
  001d:104c  LES BX,[BP + 0xe]
  001d:104f  PUSH ES
  001d:1050  PUSH BX
  001d:1051  PUSH word ptr [BP + 0xc]
  001d:1054  CALLF 0x00fa:0002
  001d:1059  MOV word ptr [BP + -0x1c],BX
  001d:105c  MOV word ptr [BP + -0x1a],ES
  001d:105f  PUSH ES
  001d:1060  PUSH BX
  001d:1061  MOV AX,word ptr ES:[BX + 0x4]
  001d:1065  MOV CX,0x13
  001d:1068  MUL CX
  001d:106a  ADD AX,0xc
  001d:106d  PUSH AX
  001d:106e  CALLF 0x01e2:0002
  001d:1073  MOV word ptr [BP + -0x14],BX
  001d:1076  MOV word ptr [BP + -0x12],ES
  001d:1079  MOV AX,0x0
  001d:107c  MOV word ptr [BP + -0x4],AX
  001d:107f  MOV word ptr [BP + -0x2],AX
  001d:1082  LES BX,[BP + 0xe]
  001d:1085  PUSH ES
  001d:1086  PUSH BX
  001d:1087  MOV AX,0xa1
  001d:108a  PUSH DS
  001d:108b  PUSH AX
  001d:108c  MOV AL,0x57
  001d:108e  PUSH AX
  001d:108f  LEA AX,[BP + -0x1e]
  001d:1092  PUSH SS
  001d:1093  PUSH AX
  001d:1094  CALLF 0x0019:0239
  001d:1099  MOV word ptr [BP + -0x20],AX
  001d:109c  CMP AX,-0x1
  001d:109f  JG 0x001d:10b5
  001d:10a1  LES BX,[BP + 0xe]
  001d:10a4  PUSH ES
  001d:10a5  PUSH BX
  001d:10a6  PUSH AX
  001d:10a7  CALLF 0x0182:0002
  001d:10ac  MOV AX,word ptr [BP + -0x4]
  001d:10af  MOV SP,BP
  001d:10b1  POP BP
  001d:10b2  RET 0xe
  001d:10b5  AND word ptr [BP + -0x1e],0xbfff
  001d:10ba  LES BX,[BP + -0x1c]
  001d:10bd  MOV AX,word ptr [BP + -0x2]
  001d:10c0  CMP word ptr ES:[BX + 0x6],AX
  001d:10c4  JBE 0x001d:10ac
  001d:10c6  LES BX,[BP + -0x10]
  001d:10c9  PUSH ES
  001d:10ca  PUSH BX
  001d:10cb  MOV CX,0x3
  001d:10ce  MUL CX
  001d:10d0  MOV SI,AX
  001d:10d2  LES BX,[BP + -0x14]
  001d:10d5  PUSH word ptr ES:[BX + SI]
  001d:10d8  CALLF 0x01e2:0002
  001d:10dd  MOV word ptr [BP + -0x18],BX
  001d:10e0  MOV word ptr [BP + -0x16],ES
  001d:10e3  MOV AX,word ptr [BP + -0x4]
  001d:10e6  ADD AX,word ptr ES:[BX + 0x5]
  001d:10ea  ADD AX,0xe
  001d:10ed  MOV CX,0x4
  001d:10f0  SUB AX,CX
  001d:10f2  MOV word ptr [BP + -0x4],AX
  001d:10f5  MOV AX,word ptr [BP + 0xa]
  001d:10f8  OR AX,word ptr [BP + 0x8]
  001d:10fb  JNZ 0x001d:1100
  001d:10fd  JMP 0x001d:11d5
  001d:1100  PUSH ES
  001d:1101  PUSH BX
  001d:1102  PUSH CX
  001d:1103  CALLF 0x01e2:0002
  001d:1108  PUSH BX
  001d:1109  PUSH ES
  001d:110a  LES DI,[BP + 0x8]
  001d:110d  PUSH ES
  001d:110e  PUSH DI
  001d:110f  MOV AX,0xe
  001d:1112  PUSH AX
  001d:1113  CALLF 0x01e2:0002
  001d:1118  PUSH ES
  001d:1119  LES SI,[BP + -0x18]
  001d:111c  MOV CX,word ptr ES:[SI + 0x5]
  001d:1120  SUB CX,0x4
  001d:1123  MOV DI,BX
  001d:1125  MOV SI,word ptr [BP + -0x22]
  001d:1128  POP ES
  001d:1129  PUSH DS
  001d:112a  MOV DS,word ptr [BP + -0x24]
  001d:112d  CLD
  001d:112e  MOVSB.REP ES:DI,SI
  001d:1130  POP DS
  001d:1131  POP CX
  001d:1132  POP CX
  001d:1133  LES BX,[BP + 0x8]
  001d:1136  MOV byte ptr ES:[BX],0x1
  001d:113a  LES SI,[BP + -0x18]
  001d:113d  MOV AX,word ptr ES:[SI + 0x5]
  001d:1141  MOV CX,0xe
  001d:1144  ADD AX,CX
  001d:1146  MOV DX,0x4
  001d:1149  SUB AX,DX
  001d:114b  LES BX,[BP + 0x8]
  001d:114e  MOV word ptr ES:[BX + 0x1],AX
  001d:1152  MOV byte ptr ES:[BX + 0x3],0x2
  001d:1157  MOV AX,word ptr [BP + -0x2]
  001d:115a  MOV SI,0x3
  001d:115d  MUL SI
  001d:115f  PUSH BX
  001d:1160  PUSH ES
  001d:1161  LES BX,[BP + -0x14]
  001d:1164  MOV SI,AX
  001d:1166  MOV AL,byte ptr ES:[BX + SI + 0x2]
  001d:116a  POP DI
  001d:116b  POP BX
  001d:116c  MOV DI,ES
  001d:116e  MOV byte ptr ES:[BX + 0x4],AL
  001d:1172  MOV word ptr ES:[BX + 0x5],0x4
  001d:1178  MOV AX,word ptr [BP + -0x1e]
  001d:117b  MOV word ptr ES:[BX + 0x7],AX
  001d:117f  MOV byte ptr ES:[BX + 0x9],0x0
  001d:1184  MOV AX,word ptr [BP + 0x6]
  001d:1187  LES SI,[BP + -0x18]
  001d:118a  ADD AX,word ptr ES:[SI]
  001d:118d  MOV DI,ES
  001d:118f  MOV word ptr ES:[BX + 0xa],AX
  001d:1193  MOV AX,word ptr [BP + 0x4]
  001d:1196  LES SI,[BP + -0x18]
  001d:1199  ADD AX,word ptr ES:[SI + 0x2]
  001d:119d  MOV DI,ES
  001d:119f  MOV word ptr ES:[BX + 0xc],AX
  001d:11a3  PUSH ES
  001d:11a4  PUSH BX
  001d:11a5  PUSH CX
  001d:11a6  CALLF 0x01e2:0002
  001d:11ab  MOV word ptr [BP + -0xc],BX
  001d:11ae  MOV word ptr [BP + -0xa],ES
  001d:11b1  MOV AX,0x4
  001d:11b4  SUB word ptr ES:[BX + 0x1],AX
  001d:11b8  LES BX,[BP + 0x8]
  001d:11bb  PUSH ES
  001d:11bc  PUSH BX
  001d:11bd  LES BX,[BP + -0x18]
  001d:11c0  MOV CX,word ptr ES:[BX + 0x5]
  001d:11c4  ADD CX,0xe
  001d:11c7  SUB CX,AX
  001d:11c9  PUSH CX
  001d:11ca  CALLF 0x01e2:0002
  001d:11cf  MOV word ptr [BP + 0x8],BX
  001d:11d2  MOV word ptr [BP + 0xa],ES
  001d:11d5  INC word ptr [BP + -0x2]
  001d:11d8  JMP 0x001d:10ba

FUN_001d_11db:
  001d:11db  PUSH BP
  001d:11dc  MOV BP,SP
  001d:11de  SUB SP,0xc
  001d:11e1  LES BX,[BP + 0xa]
  001d:11e4  MOV AX,word ptr ES:[BX + 0xc]
  001d:11e8  MOV word ptr [BP + -0x8],AX
  001d:11eb  MOV CX,word ptr ES:[BX + 0xe]
  001d:11ef  MOV word ptr [BP + -0x6],CX
  001d:11f2  MOV DX,word ptr ES:[BX + 0x8]
  001d:11f6  MOV word ptr [BP + -0xc],DX
  001d:11f9  MOV DX,word ptr ES:[BX + 0xa]
  001d:11fd  MOV word ptr [BP + -0xa],DX
  001d:1200  LEA DX,[BP + -0xc]
  001d:1203  PUSH SS
  001d:1204  PUSH DX
  001d:1205  PUSH word ptr [BP + 0x8]
  001d:1208  PUSH AX
  001d:1209  PUSH CX
  001d:120a  LES BX,[BP + 0x4]
  001d:120d  PUSH ES
  001d:120e  PUSH BX
  001d:120f  CALLF 0x01a2:0be4
  001d:1214  MOV word ptr [BP + -0x4],AX
  001d:1217  CMP AX,-0x1
  001d:121a  JLE 0x001d:124c
  001d:121c  MOV AL,byte ptr [BP + 0x8]
  001d:121f  CMP AL,0x1
  001d:1221  JZ 0x001d:1227
  001d:1223  OR AL,AL
  001d:1225  JNZ 0x001d:1238
  001d:1227  LES BX,[BP + 0xa]
  001d:122a  MOV AX,word ptr ES:[BX + 0xe]
  001d:122e  MOV word ptr [BP + -0x8],AX
  001d:1231  MOV AX,word ptr ES:[BX + 0xc]
  001d:1235  MOV word ptr [BP + -0x6],AX
  001d:1238  LES BX,[BP + 0xe]
  001d:123b  PUSH ES
  001d:123c  PUSH BX
  001d:123d  LEA AX,[BP + -0xc]
  001d:1240  PUSH SS
  001d:1241  PUSH AX
  001d:1242  LEA AX,[BP + -0x2]
  001d:1245  PUSH SS
  001d:1246  PUSH AX
  001d:1247  CALLF 0x0180:00d0
  001d:124c  MOV SP,BP
  001d:124e  POP BP
  001d:124f  RET 0xe

FUN_001d_1252:
  001d:1252  PUSH BP
  001d:1253  MOV BP,SP
  001d:1255  SUB SP,0x5a
  001d:1258  LES BX,[BP + 0x8]
  001d:125b  LES AX,ES:[BX + 0x24]
  001d:125f  MOV word ptr [BP + -0x4],AX
  001d:1262  MOV word ptr [BP + -0x2],ES
  001d:1265  PUSH ES
  001d:1266  PUSH AX
  001d:1267  CALLF 0x0184:0002
  001d:126c  LES BX,[BP + -0x4]
  001d:126f  MOV SI,word ptr ES:[BX + 0x6]
  001d:1273  CMP byte ptr ES:[BX + SI + 0x8],0x44
  001d:1278  JNZ 0x001d:1284
  001d:127a  LES BX,[BP + 0x4]
  001d:127d  MOV byte ptr ES:[BX + 0x24],0xff
  001d:1282  JMP 0x001d:12f5
  001d:1284  LES BX,[BP + 0x8]
  001d:1287  LES BX,ES:[BX + 0x2]
  001d:128b  MOV word ptr [BP + -0x8],BX
  001d:128e  MOV word ptr [BP + -0x6],ES
  001d:1291  MOV AL,byte ptr ES:[BX]
  001d:1294  RCR AL,0x1
  001d:1296  JC 0x001d:129b
  001d:1298  JMP 0x001d:1439
  001d:129b  LES BX,[BP + -0x4]
  001d:129e  MOV SI,word ptr ES:[BX + 0x6]
  001d:12a2  CMP byte ptr ES:[BX + SI + 0x8],0x53
  001d:12a7  JNZ 0x001d:12c5
  001d:12a9  LES BX,[BP + -0x8]
  001d:12ac  LES BX,ES:[BX + 0x6a]
  001d:12b0  PUSH ES
  001d:12b1  PUSH BX
  001d:12b2  MOV AX,0x38
  001d:12b5  PUSH DS
  001d:12b6  PUSH AX
  001d:12b7  MOV AX,0x39
  001d:12ba  PUSH AX
  001d:12bb  CALLF 0x00e8:015b
  001d:12c0  MOV word ptr [BP + -0x56],AX
  001d:12c3  JMP 0x001d:12f5
  001d:12c5  LES BX,[BP + -0x4]
  001d:12c8  MOV SI,word ptr ES:[BX + 0x6]
  001d:12cc  CMP byte ptr ES:[BX + SI + 0x8],0x4e
  001d:12d1  JNZ 0x001d:12f8
  001d:12d3  LES BX,[BP + -0x8]
  001d:12d6  LES BX,ES:[BX + 0x6a]
  001d:12da  PUSH ES
  001d:12db  PUSH BX
  001d:12dc  MOV AX,0x71
  001d:12df  PUSH DS
  001d:12e0  PUSH AX
  001d:12e1  MOV AX,0x30
  001d:12e4  PUSH AX
  001d:12e5  CALLF 0x00e8:015b
  001d:12ea  MOV word ptr [BP + -0x58],AX
  001d:12ed  LES BX,[BP + 0x4]
  001d:12f0  MOV byte ptr ES:[BX + 0x25],0x0
  001d:12f5  JMP 0x001d:18cf
  001d:12f8  LES BX,[BP + 0x4]
  001d:12fb  CMP byte ptr ES:[BX + 0x2],0x0
  001d:1300  JNZ 0x001d:130f
  001d:1302  CMP byte ptr ES:[BX + 0x1],0x0
  001d:1307  JNZ 0x001d:130f
  001d:1309  MOV AX,0xfed6
  001d:130c  JMP 0x001d:18d2
  001d:130f  LES BX,[BP + -0x4]
  001d:1312  CMP word ptr ES:[BX + 0x2],0x2
  001d:1317  JBE 0x001d:131c
  001d:1319  JMP 0x001d:1439
  001d:131c  LES BX,[BP + -0x4]
  001d:131f  CMP word ptr ES:[BX + 0x2],0x1
  001d:1324  JNZ 0x001d:135b
  001d:1326  MOV SI,word ptr ES:[BX + 0x6]
  001d:132a  CMP byte ptr ES:[BX + SI + 0x8],0x4c
  001d:132f  JZ 0x001d:1370
  001d:1331  LES BX,[BP + -0x4]
  001d:1334  MOV SI,word ptr ES:[BX + 0x6]
  001d:1338  CMP byte ptr ES:[BX + SI + 0x8],0x52
  001d:133d  JZ 0x001d:1384
  001d:133f  LES BX,[BP + -0x4]
  001d:1342  MOV SI,word ptr ES:[BX + 0x6]
  001d:1346  CMP byte ptr ES:[BX + SI + 0x8],0x48
  001d:134b  JZ 0x001d:139f
  001d:134d  LES BX,[BP + -0x4]
  001d:1350  MOV SI,word ptr ES:[BX + 0x6]
  001d:1354  CMP byte ptr ES:[BX + SI + 0x8],0x56
  001d:1359  JMP 0x001d:13b1
  001d:135b  LES BX,[BP + -0x4]
  001d:135e  MOV SI,word ptr ES:[BX + 0x6]
  001d:1362  CMP byte ptr ES:[BX + SI + 0x8],0x52
  001d:1367  JNZ 0x001d:138a
  001d:1369  CMP byte ptr ES:[BX + SI + 0x9],0x4c
  001d:136e  JNZ 0x001d:1376
  001d:1370  MOV byte ptr [BP + -0x59],0x0
  001d:1374  JMP 0x001d:13ba
  001d:1376  LES BX,[BP + -0x4]
  001d:1379  MOV SI,word ptr ES:[BX + 0x6]
  001d:137d  CMP byte ptr ES:[BX + SI + 0x9],0x52
  001d:1382  JNZ 0x001d:13b1
  001d:1384  MOV byte ptr [BP + -0x59],0x1
  001d:1388  JMP 0x001d:13ba
  001d:138a  LES BX,[BP + -0x4]
  001d:138d  MOV SI,word ptr ES:[BX + 0x6]
  001d:1391  CMP byte ptr ES:[BX + SI + 0x8],0x46
  001d:1396  JNZ 0x001d:13b1
  001d:1398  CMP byte ptr ES:[BX + SI + 0x9],0x48
  001d:139d  JNZ 0x001d:13a5
  001d:139f  MOV byte ptr [BP + -0x59],0x2
  001d:13a3  JMP 0x001d:13ba
  001d:13a5  LES BX,[BP + -0x4]
  001d:13a8  MOV SI,word ptr ES:[BX + 0x6]
  001d:13ac  CMP byte ptr ES:[BX + SI + 0x9],0x56
  001d:13b1  JZ 0x001d:13b6
  001d:13b3  JMP 0x001d:1439
  001d:13b6  MOV byte ptr [BP + -0x59],0x3
  001d:13ba  LES BX,[BP + 0x8]
  001d:13bd  LES AX,ES:[BX + 0x74]
  001d:13c1  MOV word ptr [BP + -0x3c],AX
  001d:13c4  MOV word ptr [BP + -0x3a],ES
  001d:13c7  LES BX,[BP + 0x4]
  001d:13ca  LES AX,ES:[BX + 0xf]
  001d:13ce  MOV word ptr [BP + -0x40],AX
  001d:13d1  MOV word ptr [BP + -0x3e],ES
  001d:13d4  LES BX,[BP + 0x4]
  001d:13d7  LES AX,ES:[BX + 0x13]
  001d:13db  MOV word ptr [BP + -0x44],AX
  001d:13de  MOV word ptr [BP + -0x42],ES
  001d:13e1  LES BX,[BP + 0x4]
  001d:13e4  LES AX,ES:[BX + 0x29]
  001d:13e8  MOV word ptr [BP + -0x24],AX
  001d:13eb  MOV word ptr [BP + -0x22],ES
  001d:13ee  LES BX,[BP + 0x4]
  001d:13f1  CMP byte ptr ES:[BX + 0x28],0x8
  001d:13f6  JZ 0x001d:13fb
  001d:13f8  JMP 0x001d:16c1
  001d:13fb  LES AX,ES:[BX + 0x3]
  001d:13ff  MOV word ptr [BP + -0x18],AX
  001d:1402  MOV word ptr [BP + -0x16],ES
  001d:1405  LES BX,[BP + 0x4]
  001d:1408  CMP byte ptr ES:[BX + 0x2],0xff
  001d:140d  JNZ 0x001d:146b
  001d:140f  LES AX,ES:[BX + 0x7]
  001d:1413  MOV word ptr [BP + -0x20],AX
  001d:1416  MOV word ptr [BP + -0x1e],ES
  001d:1419  PUSH ES
  001d:141a  PUSH AX
  001d:141b  MOV BX,AX
  001d:141d  PUSH word ptr ES:[BX + 0x1]
  001d:1421  CALLF 0x01e2:0002
  001d:1426  MOV word ptr [BP + -0x38],BX
  001d:1429  MOV word ptr [BP + -0x36],ES
  001d:142c  MOV AX,word ptr [BP + -0x1e]
  001d:142f  OR AX,word ptr [BP + -0x20]
  001d:1432  JNZ 0x001d:143f
  001d:1434  MOV AX,0xfe5f
  001d:1437  JMP 0x001d:143c
  001d:1439  MOV AX,0xfebe
  001d:143c  JMP 0x001d:18d2
  001d:143f  LES BX,[BP + -0x20]
  001d:1442  MOV CX,word ptr ES:[BX + 0x6]
  001d:1446  SUB CX,word ptr ES:[BX + 0x1]
  001d:144a  LES SI,[BP + -0x38]
  001d:144d  SUB CX,word ptr ES:[SI + 0x1]
  001d:1451  MOV AX,0x12
  001d:1454  ADD CX,AX
  001d:1456  ADD CX,AX
  001d:1458  PUSH CX
  001d:1459  LES BX,[BP + -0x20]
  001d:145c  PUSH ES
  001d:145d  PUSH BX
  001d:145e  CALLF 0x0164:0002
  001d:1463  POP CX
  001d:1464  SUB CX,AX
  001d:1466  MOV word ptr [BP + -0x4a],CX
  001d:1469  JMP 0x001d:149e
  001d:146b  LES BX,[BP + 0x8]
  001d:146e  PUSH ES
  001d:146f  PUSH BX
  001d:1470  LES BX,[BP + -0x18]
  001d:1473  PUSH word ptr ES:[BX + 0xe]
  001d:1477  MOV AX,0x0
  001d:147a  MOV DX,AX
  001d:147c  PUSH DX
  001d:147d  PUSH AX
  001d:147e  MOV AX,0x0
  001d:1481  PUSH AX
  001d:1482  PUSH AX
  001d:1483  CALL 0x001d:1025
  001d:1486  MOV word ptr [BP + -0x4c],AX
  001d:1489  LES BX,[BP + 0x4]
  001d:148c  PUSH word ptr ES:[BX + 0x31]
  001d:1490  CALLF 0x019a:0002
  001d:1495  ADD AX,0x24
  001d:1498  ADD AX,word ptr [BP + -0x4c]
  001d:149b  MOV word ptr [BP + -0x4a],AX
  001d:149e  LEA AX,[BP + -0x24]
  001d:14a1  PUSH SS
  001d:14a2  PUSH AX
  001d:14a3  MOV AX,word ptr [BP + -0x4a]
  001d:14a6  MOV DX,0x0
  001d:14a9  PUSH DX
  001d:14aa  PUSH AX
  001d:14ab  MOV AX,0x0
  001d:14ae  PUSH AX
  001d:14af  CALLF 0x01fa:0087
  001d:14b4  CMP AX,0x2
  001d:14b7  JZ 0x001d:14bc
  001d:14b9  JMP 0x001d:17f2
  001d:14bc  LES BX,[BP + -0x24]
  001d:14bf  PUSH ES
  001d:14c0  PUSH BX
  001d:14c1  MOV AX,0x12
  001d:14c4  PUSH AX
  001d:14c5  CALLF 0x01e2:0002
  001d:14ca  MOV word ptr [BP + -0x34],BX
  001d:14cd  MOV word ptr [BP + -0x32],ES
  001d:14d0  LES BX,[BP + 0x8]
  001d:14d3  PUSH ES
  001d:14d4  PUSH BX
  001d:14d5  LES BX,[BP + -0x18]
  001d:14d8  PUSH word ptr ES:[BX + 0xe]
  001d:14dc  CALLF 0x00fa:0002
  001d:14e1  MOV word ptr [BP + -0x2c],BX
  001d:14e4  MOV word ptr [BP + -0x2a],ES
  001d:14e7  PUSH ES
  001d:14e8  PUSH BX
  001d:14e9  MOV AX,0xc
  001d:14ec  PUSH AX
  001d:14ed  CALLF 0x01e2:0002
  001d:14f2  MOV word ptr [BP + -0x30],BX
  001d:14f5  MOV word ptr [BP + -0x2e],ES
  001d:14f8  LES SI,[BP + -0x24]
  001d:14fb  MOV byte ptr ES:[SI],0x4
  001d:14ff  MOV word ptr ES:[SI + 0x1],0x12
  001d:1505  MOV word ptr ES:[SI + 0x3],0x1
  001d:150b  MOV AX,word ptr [BP + -0x4a]
  001d:150e  MOV word ptr ES:[SI + 0x6],AX
  001d:1512  PUSH ES
  001d:1513  LES BX,[BP + -0x18]
  001d:1516  MOV AX,word ptr ES:[BX + 0xa]
  001d:151a  POP ES
  001d:151b  MOV word ptr ES:[SI + 0x8],AX
  001d:151f  PUSH ES
  001d:1520  LES BX,[BP + -0x18]
  001d:1523  MOV AX,word ptr ES:[BX + 0xc]
  001d:1527  POP ES
  001d:1528  MOV word ptr ES:[SI + 0xa],AX
  001d:152c  PUSH ES
  001d:152d  LES BX,[BP + -0x2c]
  001d:1530  MOV AX,word ptr ES:[BX]
  001d:1533  POP ES
  001d:1534  MOV word ptr ES:[SI + 0xc],AX
  001d:1538  PUSH ES
  001d:1539  LES BX,[BP + -0x2c]
  001d:153c  MOV AX,word ptr ES:[BX + 0x2]
  001d:1540  POP ES
  001d:1541  MOV word ptr ES:[SI + 0xe],AX
  001d:1545  MOV word ptr ES:[SI + 0x10],0x0
  001d:154b  LES BX,[BP + -0x30]
  001d:154e  CMP byte ptr ES:[BX + 0xe],0x3
  001d:1553  JNZ 0x001d:155f
  001d:1555  LES BX,[BP + -0x24]
  001d:1558  MOV byte ptr ES:[BX + 0x5],0x5
  001d:155d  JMP 0x001d:1567
  001d:155f  LES BX,[BP + -0x24]
  001d:1562  MOV byte ptr ES:[BX + 0x5],0x2
  001d:1567  LES SI,[BP + -0x18]
  001d:156a  MOV CX,word ptr ES:[SI + 0x1]
  001d:156e  PUSH ES
  001d:156f  LES DI,[BP + -0x34]
  001d:1572  PUSH DS
  001d:1573  MOV DS,word ptr [BP + -0x5c]
  001d:1576  CLD
  001d:1577  MOVSB.REP ES:DI,SI
  001d:1579  POP DS
  001d:157a  POP CX
  001d:157b  MOV AX,0x12
  001d:157e  LES BX,[BP + -0x34]
  001d:1581  MOV word ptr ES:[BX + 0x1],AX
  001d:1585  LES SI,[BP + 0x4]
  001d:1588  CMP byte ptr ES:[SI + 0x1],0xff
  001d:158d  JZ 0x001d:1592
  001d:158f  JMP 0x001d:1623
  001d:1592  LES BX,[BP + -0x24]
  001d:1595  PUSH ES
  001d:1596  PUSH BX
  001d:1597  ADD AX,word ptr ES:[BX + 0x1]
  001d:159b  PUSH AX
  001d:159c  CALLF 0x01e2:0002
  001d:15a1  MOV word ptr [BP + -0x28],BX
  001d:15a4  MOV word ptr [BP + -0x26],ES
  001d:15a7  LES SI,[BP + 0x4]
  001d:15aa  LEA AX,[SI + 0x33]
  001d:15ad  PUSH ES
  001d:15ae  PUSH AX
  001d:15af  LES BX,[BP + 0x4]
  001d:15b2  PUSH word ptr ES:[BX + 0x31]
  001d:15b6  LES BX,[BP + -0x24]
  001d:15b9  PUSH ES
  001d:15ba  PUSH BX
  001d:15bb  LES BX,[BP + -0x28]
  001d:15be  PUSH ES
  001d:15bf  PUSH BX
  001d:15c0  CALLF 0x016a:0002
  001d:15c5  LES BX,[BP + 0x8]
  001d:15c8  PUSH ES
  001d:15c9  PUSH BX
  001d:15ca  MOV AX,0xb0
  001d:15cd  PUSH DS
  001d:15ce  PUSH AX
  001d:15cf  MOV AL,0x57
  001d:15d1  PUSH AX
  001d:15d2  LEA AX,[BP + -0x50]
  001d:15d5  PUSH SS
  001d:15d6  PUSH AX
  001d:15d7  CALLF 0x0019:0239
  001d:15dc  MOV word ptr [BP + -0x48],AX
  001d:15df  CMP AX,-0x1
  001d:15e2  JG 0x001d:15e7
  001d:15e4  JMP 0x001d:18d2
  001d:15e7  MOV AX,word ptr [BP + -0x50]
  001d:15ea  LES BX,[BP + -0x28]
  001d:15ed  MOV word ptr ES:[BX + 0x7],AX
  001d:15f1  LES BX,[BP + 0x8]
  001d:15f4  PUSH ES
  001d:15f5  PUSH BX
  001d:15f6  LES BX,[BP + -0x18]
  001d:15f9  PUSH word ptr ES:[BX + 0xe]
  001d:15fd  LES AX,[BP + -0x28]
  001d:1600  PUSH ES
  001d:1601  PUSH AX
  001d:1602  MOV BX,AX
  001d:1604  PUSH word ptr ES:[BX + 0x1]
  001d:1608  CALLF 0x01e2:0002
  001d:160d  PUSH ES
  001d:160e  PUSH BX
  001d:160f  LES BX,[BP + -0x34]
  001d:1612  PUSH word ptr ES:[BX + 0xa]
  001d:1616  PUSH word ptr ES:[BX + 0xc]
  001d:161a  CALL 0x001d:1025
  001d:161d  MOV word ptr [BP + -0x4c],AX
  001d:1620  JMP 0x001d:16a3
  001d:1623  LES BX,[BP + -0x20]
  001d:1626  MOV AX,word ptr ES:[BX + 0x3]
  001d:162a  LES SI,[BP + -0x24]
  001d:162d  MOV word ptr ES:[SI + 0x3],AX
  001d:1631  CMP word ptr [BP + -0x4a],0x24
  001d:1635  JA 0x001d:163a
  001d:1637  JMP 0x001d:16c1
  001d:163a  LES AX,[BP + -0x20]
  001d:163d  PUSH ES
  001d:163e  PUSH AX
  001d:163f  LES BX,[BP + -0x38]
  001d:1642  MOV CX,word ptr ES:[BX + 0x1]
  001d:1646  MOV BX,AX
  001d:1648  MOV ES,word ptr [BP + -0x5c]
  001d:164b  ADD CX,word ptr ES:[BX + 0x1]
  001d:164f  PUSH CX
  001d:1650  CALLF 0x01e2:0002
  001d:1655  PUSH BX
  001d:1656  PUSH ES
  001d:1657  LES AX,[BP + -0x24]
  001d:165a  PUSH ES
  001d:165b  PUSH AX
  001d:165c  LES SI,[BP + -0x34]
  001d:165f  MOV CX,word ptr ES:[SI + 0x1]
  001d:1663  MOV SI,AX
  001d:1665  MOV ES,word ptr [BP + -0x60]
  001d:1668  ADD CX,word ptr ES:[SI + 0x1]
  001d:166c  PUSH CX
  001d:166d  CALLF 0x01e2:0002
  001d:1672  MOV CX,word ptr [BP + -0x4a]
  001d:1675  PUSH ES
  001d:1676  LES SI,[BP + -0x24]
  001d:1679  SUB CX,word ptr ES:[SI + 0x1]
  001d:167d  LES SI,[BP + -0x34]
  001d:1680  SUB CX,word ptr ES:[SI + 0x1]
  001d:1684  MOV DI,BX
  001d:1686  MOV SI,word ptr [BP + -0x5c]
  001d:1689  POP ES
  001d:168a  PUSH DS
  001d:168b  MOV DS,word ptr [BP + -0x5e]
  001d:168e  CLD
  001d:168f  MOVSB.REP ES:DI,SI
  001d:1691  POP DS
  001d:1692  POP CX
  001d:1693  POP CX
  001d:1694  LES BX,[BP + -0x20]
  001d:1697  PUSH ES
  001d:1698  PUSH BX
  001d:1699  LES BX,[BP + -0x24]
  001d:169c  PUSH ES
  001d:169d  PUSH BX
  001d:169e  CALLF 0x018e:0118
  001d:16a3  LES BX,[BP + 0x8]
  001d:16a6  PUSH ES
  001d:16a7  PUSH BX
  001d:16a8  LES AX,[BP + -0x24]
  001d:16ab  PUSH ES
  001d:16ac  PUSH AX
  001d:16ad  MOV BX,AX
  001d:16af  LEA AX,[BX + 0x8]
  001d:16b2  PUSH ES
  001d:16b3  PUSH AX
  001d:16b4  CALLF 0x016e:0002
  001d:16b9  MOV word ptr [BP + -0x48],AX
  001d:16bc  CMP AX,-0x1
  001d:16bf  JLE 0x001d:1715
  001d:16c1  LES BX,[BP + 0x4]
  001d:16c4  CMP byte ptr ES:[BX + 0x23],0xff
  001d:16c9  JNZ 0x001d:16d1
  001d:16cb  LES AX,ES:[BX + 0xf]
  001d:16cf  JMP 0x001d:16d8
  001d:16d1  LES BX,[BP + 0x4]
  001d:16d4  LES AX,ES:[BX + 0x13]
  001d:16d8  MOV word ptr [BP + -0x14],AX
  001d:16db  MOV word ptr [BP + -0x12],ES
  001d:16de  LES BX,[BP + 0x8]
  001d:16e1  PUSH ES
  001d:16e2  PUSH BX
  001d:16e3  LES BX,[BP + -0x24]
  001d:16e6  PUSH ES
  001d:16e7  PUSH BX
  001d:16e8  PUSH word ptr [BP + -0x59]
  001d:16eb  LES BX,[BP + -0x14]
  001d:16ee  PUSH ES
  001d:16ef  PUSH BX
  001d:16f0  CALL 0x001d:11db
  001d:16f3  MOV word ptr [BP + -0x48],AX
  001d:16f6  CMP AX,-0x1
  001d:16f9  JG 0x001d:1718
  001d:16fb  LES BX,[BP + 0x4]
  001d:16fe  CMP byte ptr ES:[BX + 0x28],0x8
  001d:1703  JNZ 0x001d:1712
  001d:1705  LES BX,[BP + -0x24]
  001d:1708  PUSH ES
  001d:1709  PUSH BX
  001d:170a  CALLF 0x01fa:0090
  001d:170f  MOV word ptr [BP + -0x46],AX
  001d:1712  MOV AX,word ptr [BP + -0x48]
  001d:1715  JMP 0x001d:18d2
  001d:1718  LES BX,[BP + 0x8]
  001d:171b  PUSH ES
  001d:171c  PUSH BX
  001d:171d  LES BX,[BP + 0x4]
  001d:1720  PUSH ES
  001d:1721  PUSH BX
  001d:1722  CALL 0x001d:010f
  001d:1725  LES BX,[BP + 0x4]
  001d:1728  CMP byte ptr ES:[BX + 0x28],0x8
  001d:172d  JNZ 0x001d:177a
  001d:172f  LES SI,[BP + -0x18]
  001d:1732  MOV AX,word ptr ES:[SI + 0xe]
  001d:1736  MOV CX,0x1a
  001d:1739  MUL CX
  001d:173b  LES BX,[BP + -0x3c]
  001d:173e  MOV SI,AX
  001d:1740  MOV AL,byte ptr ES:[BX + SI + 0x14]
  001d:1744  LES BX,[BP + 0x4]
  001d:1747  MOV byte ptr ES:[BX + 0x28],AL
  001d:174b  LES BX,[BP + -0x18]
  001d:174e  PUSH ES
  001d:174f  PUSH BX
  001d:1750  LES BX,[BP + 0x8]
  001d:1753  PUSH ES
  001d:1754  PUSH BX
  001d:1755  CALLF 0x012c:0002
  001d:175a  MOV word ptr [BP + -0xc],BX
  001d:175d  MOV word ptr [BP + -0xa],ES
  001d:1760  LES BX,[BP + -0x34]
  001d:1763  MOV byte ptr ES:[BX + 0x9],0x1
  001d:1768  LES AX,[BP + -0x24]
  001d:176b  PUSH ES
  001d:176c  LES BX,[BP + 0x4]
  001d:176f  MOV word ptr ES:[BX + 0x29],AX
  001d:1773  POP DX
  001d:1774  MOV word ptr ES:[BX + 0x2b],DX
  001d:1778  JMP 0x001d:1787
  001d:177a  LES BX,[BP + 0x4]
  001d:177d  LES AX,ES:[BX + 0x2d]
  001d:1781  MOV word ptr [BP + -0xc],AX
  001d:1784  MOV word ptr [BP + -0xa],ES
  001d:1787  LES AX,[BP + -0x24]
  001d:178a  PUSH ES
  001d:178b  PUSH AX
  001d:178c  MOV BX,AX
  001d:178e  PUSH word ptr ES:[BX + 0x1]
  001d:1792  CALLF 0x01e2:0002
  001d:1797  MOV word ptr [BP + -0x18],BX
  001d:179a  MOV word ptr [BP + -0x16],ES
  001d:179d  LES AX,[BP + -0x24]
  001d:17a0  PUSH ES
  001d:17a1  PUSH AX
  001d:17a2  MOV BX,AX
  001d:17a4  PUSH word ptr ES:[BX + 0x1]
  001d:17a8  CALLF 0x01e2:0002
  001d:17ad  MOV word ptr [BP + -0x34],BX
  001d:17b0  MOV word ptr [BP + -0x32],ES
  001d:17b3  MOV AL,byte ptr [BP + -0x59]
  001d:17b6  MOV CL,0x8
  001d:17b8  MUL CL
  001d:17ba  LES BX,[BP + 0x4]
  001d:17bd  MOV BL,byte ptr ES:[BX + 0x28]
  001d:17c1  MOV BH,0x0
  001d:17c3  ADD BX,AX
  001d:17c5  MOV AL,byte ptr [BX + 0x18]
  001d:17c9  LES BX,[BP + 0x4]
  001d:17cc  MOV byte ptr ES:[BX + 0x28],AL
  001d:17d0  LEA AX,[BP + -0x1c]
  001d:17d3  PUSH SS
  001d:17d4  PUSH AX
  001d:17d5  LES BX,[BP + -0xc]
  001d:17d8  MOV AX,word ptr ES:[BX + 0x1]
  001d:17dc  ADD AX,0xc
  001d:17df  MOV DX,0x0
  001d:17e2  PUSH DX
  001d:17e3  PUSH AX
  001d:17e4  MOV AX,0x0
  001d:17e7  PUSH AX
  001d:17e8  CALLF 0x01fa:0087
  001d:17ed  CMP AX,0x2
  001d:17f0  JZ 0x001d:17f7
  001d:17f2  MOV AX,0xfe87
  001d:17f5  JMP 0x001d:185f
  001d:17f7  LES AX,[BP + -0x1c]
  001d:17fa  MOV word ptr [BP + -0x10],AX
  001d:17fd  MOV word ptr [BP + -0xe],ES
  001d:1800  PUSH ES
  001d:1801  LES BX,[BP + -0x34]
  001d:1804  MOV word ptr ES:[BX + 0xe],AX
  001d:1808  POP DX
  001d:1809  MOV word ptr ES:[BX + 0x10],DX
  001d:180d  LES BX,[BP + -0x24]
  001d:1810  PUSH ES
  001d:1811  PUSH BX
  001d:1812  LES BX,[BP + -0xc]
  001d:1815  PUSH ES
  001d:1816  PUSH BX
  001d:1817  PUSH DX
  001d:1818  PUSH AX
  001d:1819  PUSH word ptr [BP + -0x59]
  001d:181c  LES BX,[BP + -0x14]
  001d:181f  PUSH ES
  001d:1820  PUSH BX
  001d:1821  CALLF 0x01a2:0e3e
  001d:1826  MOV word ptr [BP + -0x48],AX
  001d:1829  CMP AX,-0x1
  001d:182c  JLE 0x001d:17f5
  001d:182e  LES BX,[BP + 0x8]
  001d:1831  PUSH ES
  001d:1832  PUSH BX
  001d:1833  LES BX,[BP + 0x4]
  001d:1836  PUSH ES
  001d:1837  PUSH BX
  001d:1838  CALL 0x001d:0002
  001d:183b  MOV word ptr [BP + -0x48],AX
  001d:183e  CMP AX,-0x1
  001d:1841  JLE 0x001d:17f5
  001d:1843  LES BX,[BP + 0x4]
  001d:1846  LES AX,ES:[BX + 0x2d]
  001d:184a  MOV DI,ES
  001d:184c  OR DI,AX
  001d:184e  JZ 0x001d:1861
  001d:1850  PUSH ES
  001d:1851  PUSH AX
  001d:1852  CALLF 0x01fa:0090
  001d:1857  CMP AX,0x2
  001d:185a  JZ 0x001d:1861
  001d:185c  MOV AX,0xfeca
  001d:185f  JMP 0x001d:18d2
  001d:1861  LES AX,[BP + -0x10]
  001d:1864  PUSH ES
  001d:1865  LES BX,[BP + 0x4]
  001d:1868  MOV word ptr ES:[BX + 0x2d],AX
  001d:186c  POP DX
  001d:186d  MOV word ptr ES:[BX + 0x2f],DX
  001d:1871  CMP byte ptr ES:[BX + 0x23],0x0
  001d:1876  JNZ 0x001d:1890
  001d:1878  PUSH ES
  001d:1879  LES SI,[BP + -0x18]
  001d:187c  MOV AX,word ptr ES:[SI + 0xa]
  001d:1880  POP ES
  001d:1881  MOV word ptr ES:[BX + 0x17],AX
  001d:1885  PUSH ES
  001d:1886  LES SI,[BP + -0x18]
  001d:1889  MOV AX,word ptr ES:[SI + 0xc]
  001d:188d  POP ES
  001d:188e  JMP 0x001d:18cb
  001d:1890  LES BX,[BP + 0x4]
  001d:1893  CMP byte ptr ES:[BX],0xff
  001d:1897  JNZ 0x001d:18cf
  001d:1899  LES SI,[BP + -0x18]
  001d:189c  MOV AX,word ptr ES:[SI + 0xa]
  001d:18a0  LES BX,[BP + -0x40]
  001d:18a3  SUB AX,word ptr ES:[BX]
  001d:18a6  LES SI,[BP + -0x44]
  001d:18a9  ADD AX,word ptr ES:[SI]
  001d:18ac  LES BX,[BP + 0x4]
  001d:18af  MOV word ptr ES:[BX + 0x17],AX
  001d:18b3  LES SI,[BP + -0x18]
  001d:18b6  MOV AX,word ptr ES:[SI + 0xc]
  001d:18ba  LES BX,[BP + -0x40]
  001d:18bd  SUB AX,word ptr ES:[BX + 0x2]
  001d:18c1  LES BX,[BP + -0x44]
  001d:18c4  ADD AX,word ptr ES:[BX + 0x2]
  001d:18c8  LES BX,[BP + 0x4]
  001d:18cb  MOV word ptr ES:[BX + 0x19],AX
  001d:18cf  MOV AX,0x2
  001d:18d2  MOV SP,BP
  001d:18d4  POP BP
  001d:18d5  RET 0x8

FUN_001d_18d8:
  001d:18d8  PUSH BP
  001d:18d9  MOV BP,SP
  001d:18db  SUB SP,0x64
  001d:18de  LES BX,[BP + 0x4]
  001d:18e1  CMP byte ptr ES:[BX + 0x1],0x0
  001d:18e6  JNZ 0x001d:18f4
  001d:18e8  CMP byte ptr ES:[BX + 0x2],0x0
  001d:18ed  JNZ 0x001d:18f4
  001d:18ef  MOV AX,0xfed6
  001d:18f2  JMP 0x001d:196a
  001d:18f4  LES BX,[BP + 0x8]
  001d:18f7  LEA AX,[BX + 0x9c]
  001d:18fb  MOV word ptr [BP + -0x34],AX
  001d:18fe  MOV word ptr [BP + -0x32],ES
  001d:1901  LES BX,[BP + 0x8]
  001d:1904  LES AX,ES:[BX + 0x74]
  001d:1908  MOV word ptr [BP + -0xc],AX
  001d:190b  MOV word ptr [BP + -0xa],ES
  001d:190e  LES BX,[BP + 0x8]
  001d:1911  PUSH ES
  001d:1912  PUSH BX
  001d:1913  LES BX,[BP + 0x4]
  001d:1916  PUSH ES
  001d:1917  PUSH BX
  001d:1918  CALL 0x001d:010f
  001d:191b  LES BX,[BP + 0x4]
  001d:191e  CMP byte ptr ES:[BX + 0x24],0xff
  001d:1923  JNZ 0x001d:1943
  001d:1925  LES BX,[BP + 0x8]
  001d:1928  PUSH ES
  001d:1929  PUSH BX
  001d:192a  LES BX,[BP + 0x4]
  001d:192d  LES BX,ES:[BX + 0x7]
  001d:1931  PUSH ES
  001d:1932  PUSH BX
  001d:1933  LES BX,[BP + 0x4]
  001d:1936  LES BX,ES:[BX + 0xb]
  001d:193a  PUSH ES
  001d:193b  PUSH BX
  001d:193c  CALLF 0x0027:16a1
  001d:1941  JMP 0x001d:196a
  001d:1943  LES BX,[BP + 0x4]
  001d:1946  LES AX,ES:[BX + 0x3]
  001d:194a  MOV word ptr [BP + -0x1c],AX
  001d:194d  MOV word ptr [BP + -0x1a],ES
  001d:1950  LES BX,[BP + 0x8]
  001d:1953  LES AX,ES:[BX + 0x2]
  001d:1957  MOV word ptr [BP + -0x4],AX
  001d:195a  MOV word ptr [BP + -0x2],ES
  001d:195d  LES BX,[BP + 0x4]
  001d:1960  CMP byte ptr ES:[BX + 0x28],0x8
  001d:1965  JBE 0x001d:196d
  001d:1967  MOV AX,0xfe61
  001d:196a  JMP 0x001d:2259
  001d:196d  LES BX,[BP + 0x4]
  001d:1970  CMP byte ptr ES:[BX + 0x28],0x8
  001d:1975  JNC 0x001d:1992
  001d:1977  LES BX,ES:[BX + 0x29]
  001d:197b  MOV word ptr [BP + -0x10],BX
  001d:197e  MOV word ptr [BP + -0xe],ES
  001d:1981  MOV AX,word ptr ES:[BX + 0x6]
  001d:1985  SUB AX,word ptr ES:[BX + 0x1]
  001d:1989  SUB AX,0x12
  001d:198c  ADD AX,0x10
  001d:198f  JMP 0x001d:1a8f
  001d:1992  LES BX,[BP + 0x4]
  001d:1995  LES AX,ES:[BX + 0x7]
  001d:1999  MOV word ptr [BP + -0x10],AX
  001d:199c  MOV word ptr [BP + -0xe],ES
  001d:199f  LES BX,[BP + 0x4]
  001d:19a2  CMP byte ptr ES:[BX + 0x2],0xff
  001d:19a7  JNZ 0x001d:19c4
  001d:19a9  LES BX,[BP + -0x10]
  001d:19ac  MOV CX,word ptr ES:[BX + 0x6]
  001d:19b0  SUB CX,word ptr ES:[BX + 0x1]
  001d:19b4  PUSH CX
  001d:19b5  PUSH ES
  001d:19b6  PUSH BX
  001d:19b7  CALLF 0x0164:0002
  001d:19bc  POP CX
  001d:19bd  SUB CX,AX
  001d:19bf  MOV word ptr [BP + -0x42],CX
  001d:19c2  JMP 0x001d:19c9
  001d:19c4  MOV word ptr [BP + -0x42],0x10
  001d:19c9  LES BX,[BP + -0x4]
  001d:19cc  CMP byte ptr ES:[BX],0xff
  001d:19d0  JNZ 0x001d:1a32
  001d:19d2  LES BX,[BP + 0x4]
  001d:19d5  CMP byte ptr ES:[BX + 0x2],0x0
  001d:19da  JNZ 0x001d:1a30
  001d:19dc  PUSH word ptr ES:[BX + 0x31]
  001d:19e0  CALLF 0x019a:0002
  001d:19e5  ADD word ptr [BP + -0x42],AX
  001d:19e8  LES BX,[BP + 0x8]
  001d:19eb  PUSH ES
  001d:19ec  PUSH BX
  001d:19ed  MOV AX,0xbf
  001d:19f0  PUSH DS
  001d:19f1  PUSH AX
  001d:19f2  MOV AL,0x57
  001d:19f4  PUSH AX
  001d:19f5  LEA AX,[BP + -0x48]
  001d:19f8  PUSH SS
  001d:19f9  PUSH AX
  001d:19fa  CALLF 0x0019:0239
  001d:19ff  MOV word ptr [BP + -0x52],AX
  001d:1a02  CMP AX,-0x1
  001d:1a05  JG 0x001d:1a0a
  001d:1a07  JMP 0x001d:2259
  001d:1a0a  AND word ptr [BP + -0x48],0xbfff
  001d:1a0f  LES BX,[BP + 0x8]
  001d:1a12  PUSH ES
  001d:1a13  PUSH BX
  001d:1a14  LES BX,[BP + -0x1c]
  001d:1a17  PUSH word ptr ES:[BX + 0xe]
  001d:1a1b  MOV AX,0x0
  001d:1a1e  MOV DX,AX
  001d:1a20  PUSH DX
  001d:1a21  PUSH AX
  001d:1a22  MOV AX,0x0
  001d:1a25  PUSH AX
  001d:1a26  PUSH AX
  001d:1a27  CALL 0x001d:1025
  001d:1a2a  MOV word ptr [BP + -0x44],AX
  001d:1a2d  ADD word ptr [BP + -0x42],AX
  001d:1a30  JMP 0x001d:1a92
  001d:1a32  LES BX,[BP + 0x4]
  001d:1a35  CMP byte ptr ES:[BX + 0x1],0xff
  001d:1a3a  JNZ 0x001d:1a67
  001d:1a3c  LES BX,[BP + -0x4]
  001d:1a3f  CMP byte ptr ES:[BX + 0x29],0x0
  001d:1a44  JZ 0x001d:1a67
  001d:1a46  LES BX,[BP + 0x8]
  001d:1a49  LES BX,ES:[BX + 0x74]
  001d:1a4d  PUSH ES
  001d:1a4e  PUSH BX
  001d:1a4f  LES BX,[BP + 0x8]
  001d:1a52  LES BX,ES:[BX + 0x88]
  001d:1a57  PUSH ES
  001d:1a58  PUSH BX
  001d:1a59  LES BX,[BP + -0x1c]
  001d:1a5c  PUSH word ptr ES:[BX + 0xe]
  001d:1a60  CALLF 0x00cb:0002
  001d:1a65  JMP 0x001d:1a75
  001d:1a67  LES BX,[BP + -0x1c]
  001d:1a6a  PUSH ES
  001d:1a6b  PUSH BX
  001d:1a6c  MOV AX,0xe
  001d:1a6f  PUSH AX
  001d:1a70  CALLF 0x01e2:0002
  001d:1a75  MOV word ptr [BP + -0x24],BX
  001d:1a78  MOV word ptr [BP + -0x22],ES
  001d:1a7b  LES BX,[BP + 0x4]
  001d:1a7e  CMP byte ptr ES:[BX + 0x2],0x0
  001d:1a83  JNZ 0x001d:1a92
  001d:1a85  LES BX,[BP + -0x24]
  001d:1a88  MOV AX,word ptr ES:[BX + 0x1]
  001d:1a8c  ADD AX,0xe
  001d:1a8f  MOV word ptr [BP + -0x42],AX
  001d:1a92  MOV AX,word ptr [BP + -0xe]
  001d:1a95  OR AX,word ptr [BP + -0x10]
  001d:1a98  JZ 0x001d:1aa4
  001d:1a9a  LES BX,[BP + 0x4]
  001d:1a9d  CMP byte ptr ES:[BX + 0x1],0xff
  001d:1aa2  JNZ 0x001d:1abd
  001d:1aa4  LES BX,[BP + 0x8]
  001d:1aa7  PUSH ES
  001d:1aa8  PUSH BX
  001d:1aa9  MOV AL,0x2
  001d:1aab  PUSH AX
  001d:1aac  CALLF 0x0162:0002
  001d:1ab1  MOV word ptr [BP + -0x4a],AX
  001d:1ab4  OR AX,AX
  001d:1ab6  JNZ 0x001d:1ac7
  001d:1ab8  MOV AX,0xfebc
  001d:1abb  JMP 0x001d:1af9
  001d:1abd  LES BX,[BP + -0x10]
  001d:1ac0  MOV AX,word ptr ES:[BX + 0x3]
  001d:1ac4  MOV word ptr [BP + -0x4a],AX
  001d:1ac7  LES BX,[BP + 0x8]
  001d:1aca  PUSH ES
  001d:1acb  PUSH BX
  001d:1acc  PUSH word ptr [BP + -0x42]
  001d:1acf  LEA AX,[BP + -0x18]
  001d:1ad2  PUSH SS
  001d:1ad3  PUSH AX
  001d:1ad4  LEA AX,[BP + -0x14]
  001d:1ad7  PUSH SS
  001d:1ad8  PUSH AX
  001d:1ad9  PUSH word ptr [BP + -0x4a]
  001d:1adc  CALLF 0x015e:06cf
  001d:1ae1  MOV word ptr [BP + -0x52],AX
  001d:1ae4  CMP AX,0x2
  001d:1ae7  JGE 0x001d:1afc
  001d:1ae9  LES BX,[BP + 0x8]
  001d:1aec  PUSH ES
  001d:1aed  PUSH BX
  001d:1aee  LES BX,[BP + 0x4]
  001d:1af1  PUSH ES
  001d:1af2  PUSH BX
  001d:1af3  CALL 0x001d:0fd5
  001d:1af6  MOV AX,word ptr [BP + -0x52]
  001d:1af9  JMP 0x001d:2259
  001d:1afc  LES BX,[BP + 0x4]
  001d:1aff  CMP byte ptr ES:[BX + 0x28],0x8
  001d:1b04  JC 0x001d:1b09
  001d:1b06  JMP 0x001d:1d64
  001d:1b09  LES BX,[BP + -0x1c]
  001d:1b0c  MOV AX,word ptr ES:[BX + 0xe]
  001d:1b10  MOV word ptr [BP + -0x4e],AX
  001d:1b13  LES BX,[BP + -0x10]
  001d:1b16  MOV AL,byte ptr ES:[BX]
  001d:1b19  LES SI,[BP + -0x14]
  001d:1b1c  MOV byte ptr ES:[SI],AL
  001d:1b1f  PUSH ES
  001d:1b20  LES BX,[BP + -0x10]
  001d:1b23  MOV AL,byte ptr ES:[BX + 0x5]
  001d:1b27  POP ES
  001d:1b28  MOV byte ptr ES:[SI + 0x5],AL
  001d:1b2c  PUSH ES
  001d:1b2d  LES BX,[BP + -0x10]
  001d:1b30  MOV AX,word ptr ES:[BX + 0x8]
  001d:1b34  POP ES
  001d:1b35  MOV word ptr ES:[SI + 0x8],AX
  001d:1b39  PUSH ES
  001d:1b3a  LES BX,[BP + -0x10]
  001d:1b3d  MOV AX,word ptr ES:[BX + 0xa]
  001d:1b41  POP ES
  001d:1b42  MOV word ptr ES:[SI + 0xa],AX
  001d:1b46  PUSH ES
  001d:1b47  LES BX,[BP + -0x10]
  001d:1b4a  MOV AX,word ptr ES:[BX + 0xc]
  001d:1b4e  POP ES
  001d:1b4f  MOV word ptr ES:[SI + 0xc],AX
  001d:1b53  PUSH ES
  001d:1b54  LES BX,[BP + -0x10]
  001d:1b57  MOV AX,word ptr ES:[BX + 0xe]
  001d:1b5b  POP ES
  001d:1b5c  MOV word ptr ES:[SI + 0xe],AX
  001d:1b60  PUSH ES
  001d:1b61  LES BX,[BP + -0x10]
  001d:1b64  MOV AX,word ptr ES:[BX + 0x10]
  001d:1b68  POP ES
  001d:1b69  MOV word ptr ES:[SI + 0x10],AX
  001d:1b6d  PUSH ES
  001d:1b6e  PUSH SI
  001d:1b6f  PUSH word ptr ES:[SI + 0x1]
  001d:1b73  CALLF 0x01e2:0002
  001d:1b78  MOV word ptr [BP + -0x1c],BX
  001d:1b7b  MOV word ptr [BP + -0x1a],ES
  001d:1b7e  LES AX,[BP + -0x10]
  001d:1b81  PUSH ES
  001d:1b82  PUSH AX
  001d:1b83  MOV BX,AX
  001d:1b85  PUSH word ptr ES:[BX + 0x1]
  001d:1b89  CALLF 0x01e2:0002
  001d:1b8e  MOV SI,BX
  001d:1b90  PUSH ES
  001d:1b91  LES DI,[BP + -0x1c]
  001d:1b94  MOV CX,0x10
  001d:1b97  PUSH DS
  001d:1b98  MOV DS,word ptr [BP + -0x66]
  001d:1b9b  CLD
  001d:1b9c  MOVSB.REP ES:DI,SI
  001d:1b9e  POP DS
  001d:1b9f  POP CX
  001d:1ba0  LES BX,[BP + -0x1c]
  001d:1ba3  MOV word ptr ES:[BX + 0x1],0x10
  001d:1ba9  MOV byte ptr ES:[BX + 0x9],0x3
  001d:1bae  LES BX,[BP + -0x10]
  001d:1bb1  MOV AX,word ptr ES:[BX + 0x1]
  001d:1bb5  MOV CX,0x12
  001d:1bb8  ADD AX,CX
  001d:1bba  CMP AX,word ptr ES:[BX + 0x6]
  001d:1bbe  JNC 0x001d:1bfe
  001d:1bc0  PUSH ES
  001d:1bc1  PUSH BX
  001d:1bc2  PUSH AX
  001d:1bc3  CALLF 0x01e2:0002
  001d:1bc8  PUSH BX
  001d:1bc9  PUSH ES
  001d:1bca  LES DI,[BP + -0x14]
  001d:1bcd  PUSH ES
  001d:1bce  PUSH DI
  001d:1bcf  LES SI,[BP + -0x10]
  001d:1bd2  MOV AX,word ptr ES:[SI + 0x1]
  001d:1bd6  ADD AX,0x10
  001d:1bd9  PUSH AX
  001d:1bda  CALLF 0x01e2:0002
  001d:1bdf  PUSH ES
  001d:1be0  LES SI,[BP + -0x10]
  001d:1be3  MOV CX,word ptr ES:[SI + 0x6]
  001d:1be7  SUB CX,word ptr ES:[SI + 0x1]
  001d:1beb  SUB CX,0x12
  001d:1bee  MOV DI,BX
  001d:1bf0  MOV SI,word ptr [BP + -0x66]
  001d:1bf3  POP ES
  001d:1bf4  PUSH DS
  001d:1bf5  MOV DS,word ptr [BP + -0x68]
  001d:1bf8  CLD
  001d:1bf9  MOVSB.REP ES:DI,SI
  001d:1bfb  POP DS
  001d:1bfc  POP CX
  001d:1bfd  POP CX
  001d:1bfe  LES BX,[BP + 0x8]
  001d:1c01  PUSH ES
  001d:1c02  PUSH BX
  001d:1c03  MOV AX,word ptr [BP + -0x4e]
  001d:1c06  MOV CX,0x1a
  001d:1c09  MUL CX
  001d:1c0b  MOV SI,AX
  001d:1c0d  LES BX,[BP + -0xc]
  001d:1c10  LEA DX,[BX + SI + 0x5]
  001d:1c13  PUSH ES
  001d:1c14  PUSH DX
  001d:1c15  LES BX,[BP + -0xc]
  001d:1c18  MOV AL,byte ptr ES:[BX + SI + 0x4]
  001d:1c1c  MOV AH,0x0
  001d:1c1e  PUSH AX
  001d:1c1f  LES BX,[BP + -0x1c]
  001d:1c22  LEA AX,[BX + 0xe]
  001d:1c25  PUSH ES
  001d:1c26  PUSH AX
  001d:1c27  LES BX,[BP + 0x4]
  001d:1c2a  PUSH word ptr ES:[BX + 0x28]
  001d:1c2e  CALLF 0x01a2:105a
  001d:1c33  MOV word ptr [BP + -0x50],AX
  001d:1c36  CMP AX,0xfefe
  001d:1c39  JZ 0x001d:1c3e
  001d:1c3b  JMP 0x001d:1d3d
  001d:1c3e  MOV AX,word ptr [BP + -0x4e]
  001d:1c41  MOV CX,0x1a
  001d:1c44  MUL CX
  001d:1c46  LES BX,[BP + -0xc]
  001d:1c49  MOV SI,AX
  001d:1c4b  MOV DX,word ptr ES:[BX + SI + 0x18]
  001d:1c4f  MOV word ptr [BP + -0x4c],DX
  001d:1c52  LES BX,[BP + 0x8]
  001d:1c55  PUSH ES
  001d:1c56  PUSH BX
  001d:1c57  LES BX,[BP + -0xc]
  001d:1c5a  LEA DI,[BX + SI + 0x5]
  001d:1c5d  PUSH ES
  001d:1c5e  PUSH DI
  001d:1c5f  LES BX,[BP + -0xc]
  001d:1c62  PUSH word ptr ES:[BX + SI + 0x4]
  001d:1c66  LES BX,[BP + -0x1c]
  001d:1c69  LEA AX,[BX + 0xe]
  001d:1c6c  PUSH ES
  001d:1c6d  PUSH AX
  001d:1c6e  PUSH DX
  001d:1c6f  LEA AX,[BP + -0x38]
  001d:1c72  PUSH SS
  001d:1c73  PUSH AX
  001d:1c74  CALLF 0x0015:021c
  001d:1c79  MOV word ptr [BP + -0x50],AX
  001d:1c7c  CMP AX,-0x1
  001d:1c7f  JG 0x001d:1c84
  001d:1c81  JMP 0x001d:2259
  001d:1c84  LES BX,[BP + -0x1c]
  001d:1c87  MOV AX,word ptr ES:[BX + 0xe]
  001d:1c8b  MOV CX,0x1a
  001d:1c8e  MUL CX
  001d:1c90  LES BX,[BP + 0x4]
  001d:1c93  MOV CL,byte ptr ES:[BX + 0x28]
  001d:1c97  MOV SI,AX
  001d:1c99  LES BX,[BP + -0xc]
  001d:1c9c  MOV byte ptr ES:[BX + SI + 0x14],CL
  001d:1ca0  LES BX,[BP + 0x4]
  001d:1ca3  LES AX,ES:[BX + 0x2d]
  001d:1ca7  MOV word ptr [BP + -0x3c],AX
  001d:1caa  MOV word ptr [BP + -0x3a],ES
  001d:1cad  MOV BX,AX
  001d:1caf  MOV CX,word ptr ES:[BX + 0x1]
  001d:1cb3  MOV SI,AX
  001d:1cb5  PUSH ES
  001d:1cb6  LES DI,[BP + -0x38]
  001d:1cb9  PUSH DS
  001d:1cba  MOV DS,word ptr [BP + -0x66]
  001d:1cbd  CLD
  001d:1cbe  MOVSB.REP ES:DI,SI
  001d:1cc0  POP DS
  001d:1cc1  POP CX
  001d:1cc2  LES BX,[BP + 0x8]
  001d:1cc5  PUSH ES
  001d:1cc6  PUSH BX
  001d:1cc7  PUSH word ptr [BP + -0x4e]
  001d:1cca  CALLF 0x00fa:0002
  001d:1ccf  MOV word ptr [BP + -0x40],BX
  001d:1cd2  MOV word ptr [BP + -0x3e],ES
  001d:1cd5  LES BX,[BP + -0x38]
  001d:1cd8  PUSH ES
  001d:1cd9  PUSH BX
  001d:1cda  LES BX,[BP + -0x3c]
  001d:1cdd  PUSH word ptr ES:[BX + 0x1]
  001d:1ce1  CALLF 0x01e2:0002
  001d:1ce6  MOV word ptr [BP + -0x30],BX
  001d:1ce9  MOV word ptr [BP + -0x2e],ES
  001d:1cec  MOV CX,word ptr [BP + -0x4c]
  001d:1cef  LES SI,[BP + -0x3c]
  001d:1cf2  SUB CX,word ptr ES:[SI + 0x1]
  001d:1cf6  LES SI,[BP + -0x40]
  001d:1cf9  PUSH ES
  001d:1cfa  LES DI,[BP + -0x30]
  001d:1cfd  PUSH DS
  001d:1cfe  MOV DS,word ptr [BP + -0x66]
  001d:1d01  CLD
  001d:1d02  MOVSB.REP ES:DI,SI
  001d:1d04  POP DS
  001d:1d05  POP CX
  001d:1d06  LES BX,[BP + 0x8]
  001d:1d09  PUSH ES
  001d:1d0a  PUSH BX
  001d:1d0b  LES BX,[BP + -0x1c]
  001d:1d0e  PUSH word ptr ES:[BX + 0xe]
  001d:1d12  MOV AL,0x0
  001d:1d14  PUSH AX
  001d:1d15  MOV AX,word ptr [BP + -0x4e]
  001d:1d18  MOV CX,0x1a
  001d:1d1b  MUL CX
  001d:1d1d  MOV SI,AX
  001d:1d1f  LES BX,[BP + -0xc]
  001d:1d22  PUSH word ptr ES:[BX + SI + 0x14]
  001d:1d26  LES BX,[BP + 0x4]
  001d:1d29  PUSH word ptr ES:[BX + 0x28]
  001d:1d2d  CALLF 0x01a2:1111
  001d:1d32  MOV word ptr [BP + -0x50],AX
  001d:1d35  CMP AX,-0x1
  001d:1d38  JG 0x001d:1d3d
  001d:1d3a  JMP 0x001d:2259
  001d:1d3d  LES BX,[BP + 0x4]
  001d:1d40  CMP byte ptr ES:[BX + 0x2],0xff
  001d:1d45  JNZ 0x001d:1d61
  001d:1d47  LES BX,[BP + -0x1c]
  001d:1d4a  MOV AX,word ptr [BP + -0x4e]
  001d:1d4d  CMP word ptr ES:[BX + 0xe],AX
  001d:1d51  JZ 0x001d:1d61
  001d:1d53  MOV CX,0x1a
  001d:1d56  MUL CX
  001d:1d58  MOV SI,AX
  001d:1d5a  LES BX,[BP + -0xc]
  001d:1d5d  DEC word ptr ES:[BX + SI + 0x16]
  001d:1d61  JMP 0x001d:200e
  001d:1d64  LES BX,[BP + -0x14]
  001d:1d67  MOV byte ptr ES:[BX],0x4
  001d:1d6b  MOV byte ptr ES:[BX + 0x5],0x2
  001d:1d70  PUSH ES
  001d:1d71  LES SI,[BP + -0x1c]
  001d:1d74  MOV AX,word ptr ES:[SI + 0xa]
  001d:1d78  POP ES
  001d:1d79  MOV word ptr ES:[BX + 0x8],AX
  001d:1d7d  PUSH ES
  001d:1d7e  LES SI,[BP + -0x1c]
  001d:1d81  MOV AX,word ptr ES:[SI + 0xc]
  001d:1d85  POP ES
  001d:1d86  MOV word ptr ES:[BX + 0xa],AX
  001d:1d8a  MOV AX,0x0
  001d:1d8d  MOV word ptr ES:[BX + 0x10],AX
  001d:1d91  LES BX,[BP + -0x1c]
  001d:1d94  PUSH ES
  001d:1d95  PUSH BX
  001d:1d96  PUSH AX
  001d:1d97  CALLF 0x0192:0002
  001d:1d9c  LES BX,[BP + -0x1c]
  001d:1d9f  MOV word ptr ES:[BX + 0x7],AX
  001d:1da3  LES BX,[BP + -0x4]
  001d:1da6  MOV AL,0xff
  001d:1da8  CMP byte ptr ES:[BX],AL
  001d:1dab  JZ 0x001d:1dc0
  001d:1dad  LES SI,[BP + 0x4]
  001d:1db0  CMP byte ptr ES:[SI + 0x1],AL
  001d:1db4  JNZ 0x001d:1e1a
  001d:1db6  LES BX,[BP + -0x4]
  001d:1db9  CMP byte ptr ES:[BX + 0x29],0x0
  001d:1dbe  JZ 0x001d:1e1a
  001d:1dc0  LES BX,[BP + 0x8]
  001d:1dc3  PUSH ES
  001d:1dc4  PUSH BX
  001d:1dc5  LES BX,[BP + -0x1c]
  001d:1dc8  PUSH word ptr ES:[BX + 0xe]
  001d:1dcc  CALLF 0x00fa:0002
  001d:1dd1  MOV word ptr [BP + -0x30],BX
  001d:1dd4  MOV word ptr [BP + -0x2e],ES
  001d:1dd7  MOV AX,word ptr ES:[BX]
  001d:1dda  LES SI,[BP + -0x14]
  001d:1ddd  MOV word ptr ES:[SI + 0xc],AX
  001d:1de1  PUSH ES
  001d:1de2  LES BX,[BP + -0x30]
  001d:1de5  MOV AX,word ptr ES:[BX + 0x2]
  001d:1de9  POP ES
  001d:1dea  MOV word ptr ES:[SI + 0xe],AX
  001d:1dee  LES BX,[BP + -0x30]
  001d:1df1  CMP word ptr ES:[BX + 0x4],0x0
  001d:1df6  JZ 0x001d:1e35
  001d:1df8  PUSH ES
  001d:1df9  PUSH BX
  001d:1dfa  MOV AX,0xc
  001d:1dfd  PUSH AX
  001d:1dfe  CALLF 0x01e2:0002
  001d:1e03  MOV word ptr [BP + -0x2c],BX
  001d:1e06  MOV word ptr [BP + -0x2a],ES
  001d:1e09  CMP byte ptr ES:[BX + 0xe],0x3
  001d:1e0e  JNZ 0x001d:1e35
  001d:1e10  LES BX,[BP + -0x14]
  001d:1e13  MOV byte ptr ES:[BX + 0x5],0x5
  001d:1e18  JMP 0x001d:1e35
  001d:1e1a  LES BX,[BP + 0x4]
  001d:1e1d  MOV AX,word ptr ES:[BX + 0x1d]
  001d:1e21  LES SI,[BP + -0x14]
  001d:1e24  MOV word ptr ES:[SI + 0xc],AX
  001d:1e28  PUSH ES
  001d:1e29  LES BX,[BP + 0x4]
  001d:1e2c  MOV AX,word ptr ES:[BX + 0x1b]
  001d:1e30  POP ES
  001d:1e31  MOV word ptr ES:[SI + 0xe],AX
  001d:1e35  LES AX,[BP + -0x14]
  001d:1e38  PUSH ES
  001d:1e39  PUSH AX
  001d:1e3a  MOV BX,AX
  001d:1e3c  PUSH word ptr ES:[BX + 0x1]
  001d:1e40  CALLF 0x01e2:0002
  001d:1e45  PUSH ES
  001d:1e46  LES SI,[BP + -0x1c]
  001d:1e49  MOV CX,word ptr ES:[SI + 0x1]
  001d:1e4d  MOV DI,BX
  001d:1e4f  LES SI,[BP + -0x1c]
  001d:1e52  PUSH DS
  001d:1e53  PUSH ES
  001d:1e54  MOV ES,word ptr [BP + -0x66]
  001d:1e57  POP DS
  001d:1e58  CLD
  001d:1e59  MOVSB.REP ES:DI,SI
  001d:1e5b  POP DS
  001d:1e5c  POP CX
  001d:1e5d  LES BX,[BP + -0x4]
  001d:1e60  CMP byte ptr ES:[BX],0xff
  001d:1e64  JZ 0x001d:1e69
  001d:1e66  JMP 0x001d:1f35
  001d:1e69  MOV AX,word ptr [BP + -0xe]
  001d:1e6c  OR AX,word ptr [BP + -0x10]
  001d:1e6f  JNZ 0x001d:1ee2
  001d:1e71  LES AX,[BP + -0x14]
  001d:1e74  PUSH ES
  001d:1e75  PUSH AX
  001d:1e76  MOV BX,AX
  001d:1e78  MOV AX,word ptr ES:[BX + 0x1]
  001d:1e7c  ADD AX,0x10
  001d:1e7f  PUSH AX
  001d:1e80  CALLF 0x01e2:0002
  001d:1e85  MOV word ptr [BP + -0x20],BX
  001d:1e88  MOV word ptr [BP + -0x1e],ES
  001d:1e8b  LES SI,[BP + 0x4]
  001d:1e8e  LEA AX,[SI + 0x33]
  001d:1e91  PUSH ES
  001d:1e92  PUSH AX
  001d:1e93  LES BX,[BP + 0x4]
  001d:1e96  PUSH word ptr ES:[BX + 0x31]
  001d:1e9a  LES BX,[BP + -0x14]
  001d:1e9d  PUSH ES
  001d:1e9e  PUSH BX
  001d:1e9f  LES BX,[BP + -0x20]
  001d:1ea2  PUSH ES
  001d:1ea3  PUSH BX
  001d:1ea4  CALLF 0x016a:0002
  001d:1ea9  MOV AX,word ptr [BP + -0x48]
  001d:1eac  LES BX,[BP + -0x20]
  001d:1eaf  MOV word ptr ES:[BX + 0x7],AX
  001d:1eb3  LES BX,[BP + 0x8]
  001d:1eb6  PUSH ES
  001d:1eb7  PUSH BX
  001d:1eb8  LES BX,[BP + -0x1c]
  001d:1ebb  PUSH word ptr ES:[BX + 0xe]
  001d:1ebf  LES AX,[BP + -0x20]
  001d:1ec2  PUSH ES
  001d:1ec3  PUSH AX
  001d:1ec4  MOV BX,AX
  001d:1ec6  PUSH word ptr ES:[BX + 0x1]
  001d:1eca  CALLF 0x01e2:0002
  001d:1ecf  PUSH ES
  001d:1ed0  PUSH BX
  001d:1ed1  LES BX,[BP + -0x1c]
  001d:1ed4  PUSH word ptr ES:[BX + 0xa]
  001d:1ed8  PUSH word ptr ES:[BX + 0xc]
  001d:1edc  CALL 0x001d:1025
  001d:1edf  MOV word ptr [BP + -0x44],AX
  001d:1ee2  LES BX,[BP + 0x4]
  001d:1ee5  CMP byte ptr ES:[BX + 0x2],0xff
  001d:1eea  JZ 0x001d:1eef
  001d:1eec  JMP 0x001d:200e
  001d:1eef  MOV AX,0x10
  001d:1ef2  CMP word ptr [BP + -0x42],AX
  001d:1ef5  JA 0x001d:1efa
  001d:1ef7  JMP 0x001d:200e
  001d:1efa  LES BX,ES:[BX + 0x7]
  001d:1efe  PUSH ES
  001d:1eff  PUSH BX
  001d:1f00  LES BX,[BP + -0x14]
  001d:1f03  ADD AX,word ptr ES:[BX + 0x1]
  001d:1f07  PUSH AX
  001d:1f08  CALLF 0x01e2:0002
  001d:1f0d  PUSH BX
  001d:1f0e  PUSH ES
  001d:1f0f  LES AX,[BP + -0x14]
  001d:1f12  PUSH ES
  001d:1f13  PUSH AX
  001d:1f14  MOV SI,AX
  001d:1f16  MOV AX,word ptr ES:[SI + 0x1]
  001d:1f1a  LES SI,[BP + -0x1c]
  001d:1f1d  ADD AX,word ptr ES:[SI + 0x1]
  001d:1f21  PUSH AX
  001d:1f22  CALLF 0x01e2:0002
  001d:1f27  MOV CX,word ptr [BP + -0x42]
  001d:1f2a  PUSH ES
  001d:1f2b  LES SI,[BP + -0x1c]
  001d:1f2e  SUB CX,word ptr ES:[SI + 0x1]
  001d:1f32  JMP 0x001d:1ffe
  001d:1f35  LES BX,[BP + -0x14]
  001d:1f38  MOV byte ptr ES:[BX + 0x5],0x6
  001d:1f3d  LES SI,[BP + 0x4]
  001d:1f40  CMP byte ptr ES:[SI + 0x2],0xff
  001d:1f45  JNZ 0x001d:1f62
  001d:1f47  LES BX,[BP + -0x10]
  001d:1f4a  MOV AX,word ptr ES:[BX + 0xc]
  001d:1f4e  LES SI,[BP + -0x14]
  001d:1f51  MOV word ptr ES:[SI + 0xc],AX
  001d:1f55  PUSH ES
  001d:1f56  LES BX,[BP + -0x10]
  001d:1f59  MOV AX,word ptr ES:[BX + 0xe]
  001d:1f5d  POP ES
  001d:1f5e  MOV word ptr ES:[SI + 0xe],AX
  001d:1f62  LES AX,[BP + -0x14]
  001d:1f65  PUSH ES
  001d:1f66  PUSH AX
  001d:1f67  MOV BX,AX
  001d:1f69  PUSH word ptr ES:[BX + 0x1]
  001d:1f6d  CALLF 0x01e2:0002
  001d:1f72  MOV word ptr [BP + -0x28],BX
  001d:1f75  MOV word ptr [BP + -0x26],ES
  001d:1f78  PUSH ES
  001d:1f79  PUSH BX
  001d:1f7a  MOV AX,0xe
  001d:1f7d  PUSH AX
  001d:1f7e  CALLF 0x01e2:0002
  001d:1f83  PUSH ES
  001d:1f84  LES SI,[BP + -0x24]
  001d:1f87  MOV CX,word ptr ES:[SI + 0x1]
  001d:1f8b  MOV DI,BX
  001d:1f8d  LES SI,[BP + -0x24]
  001d:1f90  PUSH DS
  001d:1f91  PUSH ES
  001d:1f92  MOV ES,word ptr [BP + -0x66]
  001d:1f95  POP DS
  001d:1f96  CLD
  001d:1f97  MOVSB.REP ES:DI,SI
  001d:1f99  POP DS
  001d:1f9a  POP CX
  001d:1f9b  LES BX,[BP + -0x28]
  001d:1f9e  MOV byte ptr ES:[BX + 0x9],0x0
  001d:1fa3  LES SI,[BP + -0x24]
  001d:1fa6  MOV AX,word ptr ES:[SI + 0x1]
  001d:1faa  ADD AX,0xe
  001d:1fad  LES BX,[BP + -0x28]
  001d:1fb0  MOV word ptr ES:[BX + 0x1],AX
  001d:1fb4  LES SI,[BP + 0x4]
  001d:1fb7  CMP byte ptr ES:[SI + 0x2],0xff
  001d:1fbc  JNZ 0x001d:200e
  001d:1fbe  CMP AX,word ptr [BP + -0x42]
  001d:1fc1  JNC 0x001d:200e
  001d:1fc3  LES BX,ES:[SI + 0x7]
  001d:1fc7  PUSH ES
  001d:1fc8  PUSH BX
  001d:1fc9  LES BX,[BP + -0x14]
  001d:1fcc  ADD AX,word ptr ES:[BX + 0x1]
  001d:1fd0  PUSH AX
  001d:1fd1  CALLF 0x01e2:0002
  001d:1fd6  PUSH BX
  001d:1fd7  PUSH ES
  001d:1fd8  LES AX,[BP + -0x14]
  001d:1fdb  PUSH ES
  001d:1fdc  PUSH AX
  001d:1fdd  LES SI,[BP + -0x28]
  001d:1fe0  MOV CX,word ptr ES:[SI + 0x1]
  001d:1fe4  MOV SI,AX
  001d:1fe6  MOV ES,word ptr [BP + -0x6a]
  001d:1fe9  ADD CX,word ptr ES:[SI + 0x1]
  001d:1fed  PUSH CX
  001d:1fee  CALLF 0x01e2:0002
  001d:1ff3  MOV CX,word ptr [BP + -0x42]
  001d:1ff6  PUSH ES
  001d:1ff7  LES SI,[BP + -0x28]
  001d:1ffa  SUB CX,word ptr ES:[SI + 0x1]
  001d:1ffe  MOV DI,BX
  001d:2000  MOV SI,word ptr [BP + -0x66]
  001d:2003  POP ES
  001d:2004  PUSH DS
  001d:2005  MOV DS,word ptr [BP + -0x68]
  001d:2008  CLD
  001d:2009  MOVSB.REP ES:DI,SI
  001d:200b  POP DS
  001d:200c  POP CX
  001d:200d  POP CX
  001d:200e  LES BX,[BP + -0x4]
  001d:2011  CMP byte ptr ES:[BX],0xff
  001d:2015  JNZ 0x001d:207c
  001d:2017  LES BX,[BP + 0x4]
  001d:201a  CMP byte ptr ES:[BX + 0x25],0x0
  001d:201f  JNZ 0x001d:207c
  001d:2021  LES BX,[BP + 0x8]
  001d:2024  PUSH ES
  001d:2025  PUSH BX
  001d:2026  LES BX,[BP + 0x4]
  001d:2029  LES BX,ES:[BX + 0x7]
  001d:202d  PUSH ES
  001d:202e  PUSH BX
  001d:202f  LES BX,[BP + 0x4]
  001d:2032  LES BX,ES:[BX + 0xb]
  001d:2036  PUSH ES
  001d:2037  PUSH BX
  001d:2038  LES BX,[BP + -0x14]
  001d:203b  PUSH ES
  001d:203c  PUSH BX
  001d:203d  MOV AL,0x0
  001d:203f  PUSH AX
  001d:2040  CALLF 0x0027:138c
  001d:2045  CMP AX,0x2
  001d:2048  JGE 0x001d:207c
  001d:204a  LES BX,[BP + -0x34]
  001d:204d  MOV word ptr ES:[BX + 0x8],0x0
  001d:2053  LES BX,[BP + 0x8]
  001d:2056  PUSH ES
  001d:2057  PUSH BX
  001d:2058  LES BX,[BP + 0x4]
  001d:205b  PUSH ES
  001d:205c  PUSH BX
  001d:205d  CALL 0x001d:0fd5
  001d:2060  LES BX,[BP + 0x8]
  001d:2063  PUSH ES
  001d:2064  PUSH BX
  001d:2065  LES BX,[BP + -0x18]
  001d:2068  PUSH ES
  001d:2069  PUSH BX
  001d:206a  LES BX,[BP + -0x14]
  001d:206d  PUSH ES
  001d:206e  PUSH BX
  001d:206f  CALLF 0x0160:00cb
  001d:2074  MOV word ptr [BP + -0x52],AX
  001d:2077  MOV AX,0xfed5
  001d:207a  JMP 0x001d:20f7
  001d:207c  LES BX,[BP + 0x8]
  001d:207f  LES BX,ES:[BX + 0x9c]
  001d:2084  MOV word ptr [BP + -0x8],BX
  001d:2087  MOV word ptr [BP + -0x6],ES
  001d:208a  LES SI,[BP + 0x4]
  001d:208d  MOV AL,0xff
  001d:208f  CMP byte ptr ES:[SI + 0x2],AL
  001d:2093  JNZ 0x001d:20f9
  001d:2095  LES CX,ES:[SI + 0x7]
  001d:2099  PUSH ES
  001d:209a  LES BX,[BP + -0x8]
  001d:209d  MOV word ptr ES:[BX],CX
  001d:20a0  POP DX
  001d:20a1  MOV word ptr ES:[BX + 0x2],DX
  001d:20a5  PUSH ES
  001d:20a6  LES SI,[BP + 0x4]
  001d:20a9  LES DI,ES:[SI + 0xb]
  001d:20ad  PUSH ES
  001d:20ae  MOV ES,word ptr [BP + -0x66]
  001d:20b1  MOV word ptr ES:[BX + 0x4],DI
  001d:20b5  POP SI
  001d:20b6  MOV word ptr ES:[BX + 0x6],SI
  001d:20ba  LES BX,[BP + -0x4]
  001d:20bd  CMP byte ptr ES:[BX],AL
  001d:20c0  POP DI
  001d:20c1  JNZ 0x001d:2110
  001d:20c3  LES BX,[BP + 0x4]
  001d:20c6  CMP byte ptr ES:[BX + 0x28],0x8
  001d:20cb  JNZ 0x001d:2110
  001d:20cd  PUSH DX
  001d:20ce  PUSH CX
  001d:20cf  LES BX,[BP + -0x14]
  001d:20d2  PUSH ES
  001d:20d3  PUSH BX
  001d:20d4  CALLF 0x018e:0118
  001d:20d9  LES BX,[BP + 0x8]
  001d:20dc  PUSH ES
  001d:20dd  PUSH BX
  001d:20de  LES AX,[BP + -0x14]
  001d:20e1  PUSH ES
  001d:20e2  PUSH AX
  001d:20e3  MOV BX,AX
  001d:20e5  LEA AX,[BX + 0x8]
  001d:20e8  PUSH ES
  001d:20e9  PUSH AX
  001d:20ea  CALLF 0x016e:0002
  001d:20ef  MOV word ptr [BP + -0x52],AX
  001d:20f2  CMP AX,-0x1
  001d:20f5  JG 0x001d:2110
  001d:20f7  JMP 0x001d:214f
  001d:20f9  MOV AX,0x0
  001d:20fc  MOV DX,AX
  001d:20fe  LES BX,[BP + -0x8]
  001d:2101  MOV word ptr ES:[BX],AX
  001d:2104  MOV word ptr ES:[BX + 0x2],DX
  001d:2108  MOV word ptr ES:[BX + 0x4],AX
  001d:210c  MOV word ptr ES:[BX + 0x6],DX
  001d:2110  LES BX,[BP + 0x8]
  001d:2113  PUSH ES
  001d:2114  PUSH BX
  001d:2115  LES BX,[BP + -0x14]
  001d:2118  PUSH word ptr ES:[BX + 0x8]
  001d:211c  PUSH word ptr ES:[BX + 0xa]
  001d:2120  PUSH word ptr ES:[BX + 0xc]
  001d:2124  PUSH word ptr ES:[BX + 0xe]
  001d:2128  CALLF 0x0180:004e
  001d:212d  MOV word ptr [BP + -0x50],AX
  001d:2130  CMP AX,-0x1
  001d:2133  JG 0x001d:2151
  001d:2135  LES BX,[BP + 0x8]
  001d:2138  PUSH ES
  001d:2139  PUSH BX
  001d:213a  LES BX,[BP + -0x18]
  001d:213d  PUSH ES
  001d:213e  PUSH BX
  001d:213f  LES BX,[BP + -0x14]
  001d:2142  PUSH ES
  001d:2143  PUSH BX
  001d:2144  CALLF 0x0160:00cb
  001d:2149  MOV word ptr [BP + -0x52],AX
  001d:214c  MOV AX,word ptr [BP + -0x50]
  001d:214f  JMP 0x001d:21cd
  001d:2151  LES AX,[BP + -0x14]
  001d:2154  PUSH ES
  001d:2155  LES BX,[BP + -0x8]
  001d:2158  MOV word ptr ES:[BX + 0x8],AX
  001d:215c  POP DX
  001d:215d  MOV word ptr ES:[BX + 0xa],DX
  001d:2161  PUSH ES
  001d:2162  LES CX,[BP + -0x18]
  001d:2165  PUSH ES
  001d:2166  MOV ES,word ptr [BP + -0x66]
  001d:2169  MOV word ptr ES:[BX + 0xc],CX
  001d:216d  POP DI
  001d:216e  MOV word ptr ES:[BX + 0xe],DI
  001d:2172  LES BX,[BP + -0x4]
  001d:2175  MOV word ptr ES:[BX + 0x32],AX
  001d:2179  MOV word ptr ES:[BX + 0x34],DX
  001d:217d  MOV word ptr ES:[BX + 0x36],CX
  001d:2181  MOV word ptr ES:[BX + 0x38],DI
  001d:2185  LES SI,[BP + 0x8]
  001d:2188  LES CX,ES:[SI + 0x74]
  001d:218c  MOV word ptr [BP + -0xc],CX
  001d:218f  MOV word ptr [BP + -0xa],ES
  001d:2192  LES BX,[BP + -0x4]
  001d:2195  CMP byte ptr ES:[BX],0xff
  001d:2199  POP CX
  001d:219a  JNZ 0x001d:21d0
  001d:219c  LES BX,[BP + 0x8]
  001d:219f  PUSH ES
  001d:21a0  PUSH BX
  001d:21a1  PUSH DX
  001d:21a2  PUSH AX
  001d:21a3  MOV AL,0x3
  001d:21a5  PUSH AX
  001d:21a6  CALLF 0x0027:0e00
  001d:21ab  MOV word ptr [BP + -0x52],AX
  001d:21ae  CMP AX,-0x1
  001d:21b1  JLE 0x001d:21cd
  001d:21b3  LES BX,[BP + 0x8]
  001d:21b6  PUSH ES
  001d:21b7  PUSH BX
  001d:21b8  LES BX,[BP + -0x14]
  001d:21bb  PUSH ES
  001d:21bc  PUSH BX
  001d:21bd  MOV AL,0x4
  001d:21bf  PUSH AX
  001d:21c0  CALLF 0x0027:0e00
  001d:21c5  MOV word ptr [BP + -0x52],AX
  001d:21c8  CMP AX,-0x1
  001d:21cb  JG 0x001d:21f6
  001d:21cd  JMP 0x001d:2259
  001d:21d0  LES BX,[BP + 0x8]
  001d:21d3  PUSH ES
  001d:21d4  PUSH BX
  001d:21d5  LES BX,[BP + -0x14]
  001d:21d8  PUSH ES
  001d:21d9  PUSH BX
  001d:21da  MOV AX,0x0
  001d:21dd  PUSH AX
  001d:21de  CALLF 0x0112:0002
  001d:21e3  LES BX,[BP + 0x8]
  001d:21e6  PUSH ES
  001d:21e7  PUSH BX
  001d:21e8  LES BX,[BP + -0x14]
  001d:21eb  PUSH ES
  001d:21ec  PUSH BX
  001d:21ed  MOV AX,0xfffe
  001d:21f0  PUSH AX
  001d:21f1  CALLF 0x0112:0002
  001d:21f6  LES BX,[BP + -0x1c]
  001d:21f9  CMP byte ptr ES:[BX + 0x9],0x3
  001d:21fe  JNZ 0x001d:221f
  001d:2200  LES SI,[BP + 0x4]
  001d:2203  CMP byte ptr ES:[SI + 0x1],0xff
  001d:2208  JNZ 0x001d:221f
  001d:220a  LES BX,[BP + -0x1c]
  001d:220d  MOV AX,word ptr ES:[BX + 0xe]
  001d:2211  MOV CX,0x1a
  001d:2214  MUL CX
  001d:2216  MOV SI,AX
  001d:2218  LES BX,[BP + -0xc]
  001d:221b  INC word ptr ES:[BX + SI + 0x16]
  001d:221f  LES BX,[BP + 0x4]
  001d:2222  LES AX,ES:[BX + 0x29]
  001d:2226  MOV DI,ES
  001d:2228  OR DI,AX
  001d:222a  JZ 0x001d:2238
  001d:222c  PUSH ES
  001d:222d  PUSH AX
  001d:222e  CALLF 0x01fa:0090
  001d:2233  CMP AX,0x2
  001d:2236  JNZ 0x001d:2251
  001d:2238  LES BX,[BP + 0x4]
  001d:223b  LES AX,ES:[BX + 0x2d]
  001d:223f  MOV DI,ES
  001d:2241  OR DI,AX
  001d:2243  JZ 0x001d:2256
  001d:2245  PUSH ES
  001d:2246  PUSH AX
  001d:2247  CALLF 0x01fa:0090
  001d:224c  CMP AX,0x2
  001d:224f  JZ 0x001d:2256
  001d:2251  MOV AX,0xfeca
  001d:2254  JMP 0x001d:2259
  001d:2256  MOV AX,0x2
  001d:2259  MOV SP,BP
  001d:225b  POP BP
  001d:225c  RET 0x8

DECOMP_06_FEB_85_225f:
  001d:225f  PUSH DS
  001d:2260  MOV DS,word ptr CS:[0x0]
  001d:2265  PUSH BP
  001d:2266  MOV BP,SP
  001d:2268  SUB SP,0x6a
  001d:226b  MOV AL,0x0
  001d:226d  LEA DI,[BP + -0x69]
  001d:2270  MOV CX,0x4b
  001d:2273  PUSH SS
  001d:2274  POP ES
  001d:2275  CLD
  001d:2276  STOSB.REP ES:DI
  001d:2278  LES BX,[BP + 0x8]
  001d:227b  LES AX,ES:[BX + 0x38]
  001d:227f  MOV word ptr [BP + -0x8],AX
  001d:2282  MOV word ptr [BP + -0x6],ES
  001d:2285  LES BX,[BP + 0x8]
  001d:2288  PUSH ES
  001d:2289  PUSH BX
  001d:228a  MOV AX,0xce
  001d:228d  PUSH DS
  001d:228e  PUSH AX
  001d:228f  MOV AL,0x57
  001d:2291  PUSH AX
  001d:2292  LES BX,[BP + -0x8]
  001d:2295  LEA AX,[BX + 0x7]
  001d:2298  PUSH ES
  001d:2299  PUSH AX
  001d:229a  CALLF 0x0019:0239
  001d:229f  MOV word ptr [BP + -0x1e],AX
  001d:22a2  CMP AX,-0x1
  001d:22a5  JG 0x001d:22b5
  001d:22a7  LES BX,[BP + 0x8]
  001d:22aa  PUSH ES
  001d:22ab  PUSH BX
  001d:22ac  PUSH AX
  001d:22ad  CALLF 0x0182:0002
  001d:22b2  JMP 0x001d:245e
  001d:22b5  LES BX,[BP + 0x8]
  001d:22b8  LES AX,ES:[BX + 0x2]
  001d:22bc  MOV word ptr [BP + -0x4],AX
  001d:22bf  MOV word ptr [BP + -0x2],ES
  001d:22c2  MOV BX,AX
  001d:22c4  LEA CX,[BX + 0x14]
  001d:22c7  MOV word ptr [BP + -0x14],CX
  001d:22ca  MOV word ptr [BP + -0x12],ES
  001d:22cd  LES BX,[BP + -0x4]
  001d:22d0  LEA AX,[BX + 0x1c]
  001d:22d3  MOV word ptr [BP + -0x10],AX
  001d:22d6  MOV word ptr [BP + -0xe],ES
  001d:22d9  LES BX,[BP + -0x4]
  001d:22dc  LEA AX,[BX + 0x18]
  001d:22df  MOV word ptr [BP + -0xc],AX
  001d:22e2  MOV word ptr [BP + -0xa],ES
  001d:22e5  LES BX,[BP + 0x8]
  001d:22e8  LEA AX,[BX + 0x9c]
  001d:22ec  MOV word ptr [BP + -0x18],AX
  001d:22ef  MOV word ptr [BP + -0x16],ES
  001d:22f2  LES BX,[BP + 0x8]
  001d:22f5  LES AX,ES:[BX + 0x9c]
  001d:22fa  MOV word ptr [BP + -0x1c],AX
  001d:22fd  MOV word ptr [BP + -0x1a],ES
  001d:2300  MOV DI,AX
  001d:2302  MOV AL,0x0
  001d:2304  MOV CX,0x10
  001d:2307  CLD
  001d:2308  STOSB.REP ES:DI
  001d:230a  MOV AX,0x1
  001d:230d  LES BX,[BP + -0x18]
  001d:2310  MOV word ptr ES:[BX + 0x8],AX
  001d:2314  LES BX,[BP + -0x14]
  001d:2317  MOV CX,word ptr ES:[BX]
  001d:231a  LES SI,[BP + -0x10]
  001d:231d  MOV word ptr ES:[SI],CX
  001d:2320  LES BX,[BP + -0x14]
  001d:2323  MOV DX,word ptr ES:[BX + 0x2]
  001d:2327  LES BX,[BP + -0x10]
  001d:232a  MOV word ptr ES:[BX + 0x2],DX
  001d:232e  MOV AL,0x0
  001d:2330  MOV byte ptr [BP + -0x69],AL
  001d:2333  MOV byte ptr [BP + -0x68],AL
  001d:2336  MOV byte ptr [BP + -0x67],AL
  001d:2339  LES SI,[BP + -0x8]
  001d:233c  MOV word ptr [BP + -0x66],SI
  001d:233f  MOV word ptr [BP + -0x64],ES
  001d:2342  MOV BX,0x0
  001d:2345  MOV DI,BX
  001d:2347  MOV word ptr [BP + -0x62],BX
  001d:234a  MOV word ptr [BP + -0x60],DI
  001d:234d  MOV word ptr [BP + -0x5e],BX
  001d:2350  MOV word ptr [BP + -0x5c],DI
  001d:2353  LES AX,[BP + -0x10]
  001d:2356  MOV word ptr [BP + -0x5a],AX
  001d:2359  MOV word ptr [BP + -0x58],ES
  001d:235c  LES SI,[BP + -0xc]
  001d:235f  MOV word ptr [BP + -0x56],SI
  001d:2362  MOV word ptr [BP + -0x54],ES
  001d:2365  MOV AL,0x0
  001d:2367  MOV byte ptr [BP + -0x45],AL
  001d:236a  MOV byte ptr [BP + -0x44],AL
  001d:236d  MOV AH,0x0
  001d:236f  MOV word ptr [BP + -0x38],AX
  001d:2372  MOV word ptr [BP + -0x40],BX
  001d:2375  MOV word ptr [BP + -0x3e],DI
  001d:2378  MOV word ptr [BP + -0x3c],BX
  001d:237b  MOV word ptr [BP + -0x3a],DI
  001d:237e  MOV byte ptr [BP + -0x46],0xff
  001d:2382  MOV BL,0x1
  001d:2384  LES DI,[BP + -0x8]
  001d:2387  MOV byte ptr ES:[DI],BL
  001d:238a  MOV word ptr ES:[DI + 0x1],0x10
  001d:2390  MOV byte ptr ES:[DI + 0x3],BL
  001d:2394  MOV byte ptr ES:[DI + 0x4],AL
  001d:2398  MOV word ptr ES:[DI + 0x5],0x4
  001d:239e  MOV byte ptr ES:[DI + 0x9],0x3
  001d:23a3  MOV word ptr ES:[DI + 0xa],CX
  001d:23a7  MOV word ptr ES:[DI + 0xc],DX
  001d:23ab  LES SI,[BP + -0x10]
  001d:23ae  MOV word ptr ES:[SI],CX
  001d:23b1  LES DI,[BP + -0xc]
  001d:23b4  MOV word ptr ES:[DI],CX
  001d:23b7  LES SI,[BP + -0x10]
  001d:23ba  MOV word ptr ES:[SI + 0x2],DX
  001d:23be  LES SI,[BP + -0xc]
  001d:23c1  MOV word ptr ES:[SI + 0x2],DX
  001d:23c5  LES DI,[BP + 0x8]
  001d:23c8  PUSH ES
  001d:23c9  PUSH DI
  001d:23ca  PUSH BX
  001d:23cb  PUSH BX
  001d:23cc  CALLF 0x006d:03e0
  001d:23d1  LES BX,[BP + 0x8]
  001d:23d4  PUSH ES
  001d:23d5  PUSH BX
  001d:23d6  CALLF 0x004b:0a1c
  001d:23db  MOV AH,0x0
  001d:23dd  SHL AX,0x1
  001d:23df  MOV BX,AX
  001d:23e1  JMP word ptr CS:[BX + 0x23e6]
  001d:23fe  LES BX,[BP + 0x8]
  001d:2401  PUSH ES
  001d:2402  PUSH BX
  001d:2403  LEA AX,[BP + -0x69]
  001d:2406  PUSH SS
  001d:2407  PUSH AX
  001d:2408  CALL 0x001d:048b
  001d:240b  JMP 0x001d:2472
  001d:240d  LES BX,[BP + 0x8]
  001d:2410  PUSH ES
  001d:2411  PUSH BX
  001d:2412  LEA AX,[BP + -0x69]
  001d:2415  PUSH SS
  001d:2416  PUSH AX
  001d:2417  CALL 0x001d:0550
  001d:241a  JMP 0x001d:2472
  001d:241c  LES BX,[BP + 0x8]
  001d:241f  PUSH ES
  001d:2420  PUSH BX
  001d:2421  LEA AX,[BP + -0x69]
  001d:2424  PUSH SS
  001d:2425  PUSH AX
  001d:2426  CALL 0x001d:0caa
  001d:2429  JMP 0x001d:2472
  001d:242b  LES BX,[BP + 0x8]
  001d:242e  PUSH ES
  001d:242f  PUSH BX
  001d:2430  LEA AX,[BP + -0x69]
  001d:2433  PUSH SS
  001d:2434  PUSH AX
  001d:2435  CALL 0x001d:08fe
  001d:2438  JMP 0x001d:2472
  001d:243a  LES BX,[BP + 0x8]
  001d:243d  PUSH ES
  001d:243e  PUSH BX
  001d:243f  LEA AX,[BP + -0x69]
  001d:2442  PUSH SS
  001d:2443  PUSH AX
  001d:2444  CALL 0x001d:18d8
  001d:2447  MOV word ptr [BP + -0x1e],AX
  001d:244a  CMP AX,0x2
  001d:244d  JNZ 0x001d:247c
  001d:244f  JMP 0x001d:245e
  001d:2451  LES BX,[BP + 0x8]
  001d:2454  PUSH ES
  001d:2455  PUSH BX
  001d:2456  LEA AX,[BP + -0x69]
  001d:2459  PUSH SS
  001d:245a  PUSH AX
  001d:245b  CALL 0x001d:0fd5
  001d:245e  MOV SP,BP
  001d:2460  POP BP
  001d:2461  POP DS
  001d:2462  RETF 0x4
  001d:2465  LES BX,[BP + 0x8]
  001d:2468  PUSH ES
  001d:2469  PUSH BX
  001d:246a  LEA AX,[BP + -0x69]
  001d:246d  PUSH SS
  001d:246e  PUSH AX
  001d:246f  CALL 0x001d:1252
  001d:2472  MOV word ptr [BP + -0x1e],AX
  001d:2475  JMP 0x001d:247c
  001d:2477  MOV word ptr [BP + -0x1e],0xfef9
  001d:247c  MOV AX,word ptr [BP + -0x1e]
  001d:247f  CMP AX,0x2
  001d:2482  JGE 0x001d:248f
  001d:2484  LES BX,[BP + 0x8]
  001d:2487  PUSH ES
  001d:2488  PUSH BX
  001d:2489  PUSH AX
  001d:248a  CALLF 0x0182:0002
  001d:248f  JMP 0x001d:23d1
