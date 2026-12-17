
caseD_85:
  0081:0002  PUSH BP
  0081:0003  MOV BP,SP
  0081:0005  LES BX,[BP + 0x8]
  0081:0008  MOV AX,word ptr ES:[BX]
  0081:000b  LES SI,[BP + 0x4]
  0081:000e  SUB AX,word ptr ES:[SI]
  0081:0011  OR AX,AX
  0081:0013  JNS 0x0081:0017
  0081:0015  NEG AX
  0081:0017  PUSH ES
  0081:0018  LES BX,[BP + 0x8]
  0081:001b  MOV CX,word ptr ES:[BX + 0x2]
  0081:001f  POP ES
  0081:0020  SUB CX,word ptr ES:[SI + 0x2]
  0081:0024  OR CX,CX
  0081:0026  JNS 0x0081:002a
  0081:0028  NEG CX
  0081:002a  ADD AX,CX
  0081:002c  POP BP
  0081:002d  RET 0x8

FUN_0081_0030:
  0081:0030  PUSH BP
  0081:0031  MOV BP,SP
  0081:0033  MOV AL,byte ptr [BP + 0x4]
  0081:0036  RCR AL,0x1
  0081:0038  JNC 0x0081:0078
  0081:003a  LES BX,[BP + 0x12]
  0081:003d  MOV AX,word ptr ES:[BX]
  0081:0040  LES BX,[BP + 0x6]
  0081:0043  MOV word ptr ES:[BX],AX
  0081:0046  LES BX,[BP + 0x12]
  0081:0049  LEA AX,[BX + 0x2]
  0081:004c  MOV word ptr [BP + 0x12],AX
  0081:004f  MOV word ptr [BP + 0x14],ES
  0081:0052  LES BX,[BP + 0xe]
  0081:0055  LEA AX,[BX + 0x2]
  0081:0058  MOV word ptr [BP + 0xe],AX
  0081:005b  MOV word ptr [BP + 0x10],ES
  0081:005e  LES BX,[BP + 0xa]
  0081:0061  LEA AX,[BX + 0x2]
  0081:0064  MOV word ptr [BP + 0xa],AX
  0081:0067  MOV word ptr [BP + 0xc],ES
  0081:006a  LES BX,[BP + 0x6]
  0081:006d  LEA AX,[BX + 0x2]
  0081:0070  MOV word ptr [BP + 0x6],AX
  0081:0073  MOV word ptr [BP + 0x8],ES
  0081:0076  JMP 0x0081:0086
  0081:0078  LES BX,[BP + 0x12]
  0081:007b  MOV AX,word ptr ES:[BX + 0x2]
  0081:007f  LES BX,[BP + 0x6]
  0081:0082  MOV word ptr ES:[BX + 0x2],AX
  0081:0086  LES BX,[BP + 0x12]
  0081:0089  MOV AX,word ptr ES:[BX]
  0081:008c  LES SI,[BP + 0xa]
  0081:008f  CMP AX,word ptr ES:[SI]
  0081:0092  JA 0x0081:00a8
  0081:0094  LES BX,[BP + 0xa]
  0081:0097  MOV AX,word ptr ES:[BX]
  0081:009a  LES SI,[BP + 0xe]
  0081:009d  CMP word ptr ES:[SI],AX
  0081:00a0  JNC 0x0081:00a8
  0081:00a2  LES BX,[BP + 0xe]
  0081:00a5  MOV AX,word ptr ES:[BX]
  0081:00a8  LES BX,[BP + 0x6]
  0081:00ab  MOV word ptr ES:[BX],AX
  0081:00ae  POP BP
  0081:00af  RET 0x12

FUN_0081_00b2:
  0081:00b2  PUSH BP
  0081:00b3  MOV BP,SP
  0081:00b5  SUB SP,0x6
  0081:00b8  LES BX,[BP + 0x14]
  0081:00bb  MOV AX,word ptr ES:[BX + 0x1]
  0081:00bf  MOV word ptr [BP + -0x2],AX
  0081:00c2  MOV AL,byte ptr [BP + 0x6]
  0081:00c5  RCR AL,0x1
  0081:00c7  JNC 0x0081:0100
  0081:00c9  MOV BL,byte ptr ES:[BX]
  0081:00cc  MOV BH,0x0
  0081:00ce  SHL BX,0x1
  0081:00d0  JMP word ptr CS:[BX + 0xd5]
  0081:00dd  LES BX,[BP + 0x10]
  0081:00e0  INC word ptr ES:[BX]
  0081:00e3  JMP 0x0081:00fd
  0081:00e5  LES BX,[BP + 0x10]
  0081:00e8  DEC word ptr ES:[BX]
  0081:00eb  JMP 0x0081:00fd
  0081:00ed  LES BX,[BP + 0x10]
  0081:00f0  INC word ptr ES:[BX + 0x2]
  0081:00f4  JMP 0x0081:00fd
  0081:00f6  LES BX,[BP + 0x10]
  0081:00f9  DEC word ptr ES:[BX + 0x2]
  0081:00fd  DEC word ptr [BP + -0x2]
  0081:0100  MOV AL,byte ptr [BP + 0x4]
  0081:0103  RCR AL,0x1
  0081:0105  JNC 0x0081:010a
  0081:0107  DEC word ptr [BP + -0x2]
  0081:010a  CMP word ptr [BP + -0x2],0x0
  0081:010e  JNZ 0x0081:0113
  0081:0110  JMP 0x0081:01f2
  0081:0113  DEC word ptr [BP + -0x2]
  0081:0116  LES BX,[BP + 0x10]
  0081:0119  MOV AX,word ptr ES:[BX]
  0081:011c  MOV word ptr [BP + -0x6],AX
  0081:011f  MOV AX,word ptr ES:[BX + 0x2]
  0081:0123  MOV word ptr [BP + -0x4],AX
  0081:0126  LES BX,[BP + 0x14]
  0081:0129  MOV BL,byte ptr ES:[BX]
  0081:012c  MOV BH,0x0
  0081:012e  SHL BX,0x1
  0081:0130  JMP word ptr CS:[BX + 0x135]
  0081:013d  MOV AX,word ptr [BP + -0x2]
  0081:0140  LES BX,[BP + 0x10]
  0081:0143  ADD AX,word ptr ES:[BX]
  0081:0146  MOV word ptr [BP + -0x6],AX
  0081:0149  PUSH ES
  0081:014a  PUSH BX
  0081:014b  LEA AX,[BP + -0x6]
  0081:014e  PUSH SS
  0081:014f  PUSH AX
  0081:0150  LES BX,[BP + 0xc]
  0081:0153  PUSH ES
  0081:0154  PUSH BX
  0081:0155  LES BX,[BP + 0x8]
  0081:0158  PUSH ES
  0081:0159  PUSH BX
  0081:015a  MOV AL,0x0
  0081:015c  PUSH AX
  0081:015d  CALL 0x0081:0030
  0081:0160  MOV AX,word ptr [BP + -0x6]
  0081:0163  INC AX
  0081:0164  JMP 0x0081:018d
  0081:0166  LES BX,[BP + 0x10]
  0081:0169  MOV AX,word ptr ES:[BX]
  0081:016c  SUB AX,word ptr [BP + -0x2]
  0081:016f  MOV word ptr [BP + -0x6],AX
  0081:0172  LEA AX,[BP + -0x6]
  0081:0175  PUSH SS
  0081:0176  PUSH AX
  0081:0177  PUSH ES
  0081:0178  PUSH BX
  0081:0179  LES BX,[BP + 0xc]
  0081:017c  PUSH ES
  0081:017d  PUSH BX
  0081:017e  LES BX,[BP + 0x8]
  0081:0181  PUSH ES
  0081:0182  PUSH BX
  0081:0183  MOV AL,0x0
  0081:0185  PUSH AX
  0081:0186  CALL 0x0081:0030
  0081:0189  MOV AX,word ptr [BP + -0x6]
  0081:018c  DEC AX
  0081:018d  LES BX,[BP + 0x10]
  0081:0190  MOV word ptr ES:[BX],AX
  0081:0193  JMP 0x0081:01ee
  0081:0195  MOV AX,word ptr [BP + -0x2]
  0081:0198  LES BX,[BP + 0x10]
  0081:019b  ADD AX,word ptr ES:[BX + 0x2]
  0081:019f  MOV word ptr [BP + -0x4],AX
  0081:01a2  PUSH ES
  0081:01a3  PUSH BX
  0081:01a4  LEA AX,[BP + -0x6]
  0081:01a7  PUSH SS
  0081:01a8  PUSH AX
  0081:01a9  LES BX,[BP + 0xc]
  0081:01ac  PUSH ES
  0081:01ad  PUSH BX
  0081:01ae  LES BX,[BP + 0x8]
  0081:01b1  PUSH ES
  0081:01b2  PUSH BX
  0081:01b3  MOV AL,0xff
  0081:01b5  PUSH AX
  0081:01b6  CALL 0x0081:0030
  0081:01b9  MOV AX,word ptr [BP + -0x4]
  0081:01bc  INC AX
  0081:01bd  JMP 0x0081:01e7
  0081:01bf  LES BX,[BP + 0x10]
  0081:01c2  MOV AX,word ptr ES:[BX + 0x2]
  0081:01c6  SUB AX,word ptr [BP + -0x2]
  0081:01c9  MOV word ptr [BP + -0x4],AX
  0081:01cc  LEA AX,[BP + -0x6]
  0081:01cf  PUSH SS
  0081:01d0  PUSH AX
  0081:01d1  PUSH ES
  0081:01d2  PUSH BX
  0081:01d3  LES BX,[BP + 0xc]
  0081:01d6  PUSH ES
  0081:01d7  PUSH BX
  0081:01d8  LES BX,[BP + 0x8]
  0081:01db  PUSH ES
  0081:01dc  PUSH BX
  0081:01dd  MOV AL,0xff
  0081:01df  PUSH AX
  0081:01e0  CALL 0x0081:0030
  0081:01e3  MOV AX,word ptr [BP + -0x4]
  0081:01e6  DEC AX
  0081:01e7  LES BX,[BP + 0x10]
  0081:01ea  MOV word ptr ES:[BX + 0x2],AX
  0081:01ee  MOV AL,0xff
  0081:01f0  JMP 0x0081:01f4
  0081:01f2  MOV AL,0x0
  0081:01f4  MOV SP,BP
  0081:01f6  POP BP
  0081:01f7  RET 0x14

FUN_0081_01fa:
  0081:01fa  PUSH BP
  0081:01fb  MOV BP,SP
  0081:01fd  SUB SP,0x26
  0081:0200  LES BX,[BP + 0x10]
  0081:0203  LES AX,ES:[BX + 0x4]
  0081:0207  PUSH ES
  0081:0208  LES BX,[BP + 0xc]
  0081:020b  MOV word ptr ES:[BX + 0x4],AX
  0081:020f  POP DX
  0081:0210  MOV word ptr ES:[BX + 0x6],DX
  0081:0214  LES BX,[BP + 0x10]
  0081:0217  LES AX,ES:[BX + 0x8]
  0081:021b  PUSH ES
  0081:021c  LES BX,[BP + 0xc]
  0081:021f  MOV word ptr ES:[BX + 0x8],AX
  0081:0223  POP DX
  0081:0224  MOV word ptr ES:[BX + 0xa],DX
  0081:0228  MOV word ptr [BP + -0x14],0x7fff
  0081:022d  MOV AX,0x0
  0081:0230  MOV DX,AX
  0081:0232  MOV word ptr [BP + -0x4],AX
  0081:0235  MOV word ptr [BP + -0x2],DX
  0081:0238  MOV word ptr [BP + -0xe],0x0
  0081:023d  LES AX,[BP + 0x4]
  0081:0240  MOV DI,ES
  0081:0242  OR DI,AX
  0081:0244  MOV CL,0xff
  0081:0246  JNZ 0x0081:0249
  0081:0248  INC CX
  0081:0249  MOV BX,AX
  0081:024b  AND CL,byte ptr ES:[BX]
  0081:024e  MOV byte ptr [BP + -0x25],CL
  0081:0251  LES BX,[BP + 0xc]
  0081:0254  LES BX,ES:[BX + 0x4]
  0081:0258  PUSH ES
  0081:0259  PUSH BX
  0081:025a  LES BX,[BP + -0x4]
  0081:025d  PUSH ES
  0081:025e  PUSH BX
  0081:025f  MOV AL,0x1
  0081:0261  PUSH AX
  0081:0262  MOV AL,0xff
  0081:0264  PUSH AX
  0081:0265  CALLF 0x0130:0002
  0081:026a  MOV word ptr [BP + -0x4],BX
  0081:026d  MOV word ptr [BP + -0x2],ES
  0081:0270  MOV AX,ES
  0081:0272  OR AX,BX
  0081:0274  JNZ 0x0081:0279
  0081:0276  JMP 0x0081:03fd
  0081:0279  PUSH ES
  0081:027a  PUSH BX
  0081:027b  MOV AX,0x19
  0081:027e  PUSH AX
  0081:027f  CALLF 0x01e2:0002
  0081:0284  MOV word ptr [BP + -0x8],BX
  0081:0287  MOV word ptr [BP + -0x6],ES
  0081:028a  MOV word ptr [BP + -0x10],0x0
  0081:028f  LES BX,[BP + -0x4]
  0081:0292  MOV AX,word ptr ES:[BX + 0xa]
  0081:0296  MOV word ptr [BP + -0x1a],AX
  0081:0299  MOV AX,word ptr ES:[BX + 0xc]
  0081:029d  MOV word ptr [BP + -0x18],AX
  0081:02a0  LES BX,[BP + -0x8]
  0081:02a3  MOV AL,0x4
  0081:02a5  CMP byte ptr ES:[BX],AL
  0081:02a8  JC 0x0081:02ad
  0081:02aa  JMP 0x0081:03f7
  0081:02ad  PUSH ES
  0081:02ae  PUSH BX
  0081:02af  MOV AH,0x0
  0081:02b1  PUSH AX
  0081:02b2  CALLF 0x01e2:0002
  0081:02b7  MOV word ptr [BP + -0xc],BX
  0081:02ba  MOV word ptr [BP + -0xa],ES
  0081:02bd  CMP word ptr [BP + -0x10],0x0
  0081:02c1  JNZ 0x0081:02c9
  0081:02c3  MOV byte ptr [BP + -0x23],0xff
  0081:02c7  JMP 0x0081:02cd
  0081:02c9  MOV byte ptr [BP + -0x23],0x0
  0081:02cd  LES BX,[BP + -0xc]
  0081:02d0  CMP byte ptr ES:[BX],0x4
  0081:02d4  JNZ 0x0081:02dc
  0081:02d6  MOV byte ptr [BP + -0x24],0xff
  0081:02da  JMP 0x0081:02e0
  0081:02dc  MOV byte ptr [BP + -0x24],0x0
  0081:02e0  MOV AX,word ptr [BP + -0x1a]
  0081:02e3  MOV word ptr [BP + -0x1e],AX
  0081:02e6  MOV AX,word ptr [BP + -0x18]
  0081:02e9  MOV word ptr [BP + -0x1c],AX
  0081:02ec  LES BX,[BP + -0x8]
  0081:02ef  PUSH ES
  0081:02f0  PUSH BX
  0081:02f1  LEA AX,[BP + -0x1a]
  0081:02f4  PUSH SS
  0081:02f5  PUSH AX
  0081:02f6  LES BX,[BP + 0x8]
  0081:02f9  PUSH ES
  0081:02fa  PUSH BX
  0081:02fb  LEA AX,[BP + -0x22]
  0081:02fe  PUSH SS
  0081:02ff  PUSH AX
  0081:0300  PUSH word ptr [BP + -0x23]
  0081:0303  PUSH word ptr [BP + -0x24]
  0081:0306  CALL 0x0081:00b2
  0081:0309  RCR AL,0x1
  0081:030b  JNC 0x0081:032b
  0081:030d  LES BX,[BP + 0x8]
  0081:0310  PUSH ES
  0081:0311  PUSH BX
  0081:0312  LEA AX,[BP + -0x22]
  0081:0315  PUSH SS
  0081:0316  PUSH AX
  0081:0317  CALL 0x0081:0002
  0081:031a  MOV word ptr [BP + -0x12],AX
  0081:031d  CMP AX,word ptr [BP + -0x14]
  0081:0320  JNC 0x0081:032b
  0081:0322  OR AX,AX
  0081:0324  JNZ 0x0081:0330
  0081:0326  MOV AL,byte ptr [BP + -0x25]
  0081:0329  RCR AL,0x1
  0081:032b  JC 0x0081:0330
  0081:032d  JMP 0x0081:03e8
  0081:0330  MOV AX,word ptr [BP + -0x12]
  0081:0333  MOV word ptr [BP + -0x14],AX
  0081:0336  MOV AX,word ptr [BP + -0x22]
  0081:0339  LES BX,[BP + 0xc]
  0081:033c  MOV word ptr ES:[BX],AX
  0081:033f  MOV AX,word ptr [BP + -0x20]
  0081:0342  LES BX,[BP + 0xc]
  0081:0345  MOV word ptr ES:[BX + 0x2],AX
  0081:0349  LES AX,[BP + -0x4]
  0081:034c  PUSH ES
  0081:034d  LES BX,[BP + 0xc]
  0081:0350  MOV word ptr ES:[BX + 0xc],AX
  0081:0354  POP DX
  0081:0355  MOV word ptr ES:[BX + 0xe],DX
  0081:0359  MOV AX,word ptr [BP + -0xe]
  0081:035c  INC AX
  0081:035d  LES BX,[BP + 0xc]
  0081:0360  MOV word ptr ES:[BX + 0x10],AX
  0081:0364  MOV AX,word ptr [BP + -0x10]
  0081:0367  INC AX
  0081:0368  LES BX,[BP + 0xc]
  0081:036b  MOV word ptr ES:[BX + 0x12],AX
  0081:036f  CMP word ptr [BP + -0x10],0x0
  0081:0373  JZ 0x0081:03c2
  0081:0375  MOV AX,word ptr [BP + -0x1e]
  0081:0378  CMP AX,word ptr [BP + -0x22]
  0081:037b  JNZ 0x0081:03c2
  0081:037d  MOV AX,word ptr [BP + -0x1c]
  0081:0380  CMP AX,word ptr [BP + -0x20]
  0081:0383  JNZ 0x0081:03c2
  0081:0385  LES BX,[BP + 0xc]
  0081:0388  MOV byte ptr ES:[BX + 0x19],0x2
  0081:038d  LES BX,[BP + -0x8]
  0081:0390  MOV AL,byte ptr ES:[BX + 0x3]
  0081:0394  LES BX,[BP + 0x14]
  0081:0397  LEA DI,[BX + 0x28]
  0081:039a  MOV CX,0x4
  0081:039d  CLD
  0081:039e  MOV DX,CX
  0081:03a0  JCXZ 0x0081:03a8
  0081:03a2  SCASB.REPNE ES:DI
  0081:03a4  JNZ 0x0081:039e
  0081:03a6  SUB DX,CX
  0081:03a8  DEC DX
  0081:03a9  MOV word ptr [BP + -0x16],DX
  0081:03ac  CMP DX,0x4
  0081:03af  JC 0x0081:03b6
  0081:03b1  MOV AX,0xfeda
  0081:03b4  JMP 0x0081:040c
  0081:03b6  LES BX,[BP + 0x14]
  0081:03b9  MOV SI,word ptr [BP + -0x16]
  0081:03bc  MOV AL,byte ptr ES:[BX + SI + 0x30]
  0081:03c0  JMP 0x0081:03e1
  0081:03c2  LES BX,[BP + 0xc]
  0081:03c5  MOV byte ptr ES:[BX + 0x19],0x3
  0081:03ca  LES BX,[BP + 0x14]
  0081:03cd  PUSH BX
  0081:03ce  PUSH ES
  0081:03cf  LES BX,[BP + -0x8]
  0081:03d2  MOV AL,byte ptr ES:[BX]
  0081:03d5  MOV AH,0x0
  0081:03d7  MOV SI,AX
  0081:03d9  POP DI
  0081:03da  POP BX
  0081:03db  MOV DI,ES
  0081:03dd  MOV AL,byte ptr ES:[BX + SI + 0x34]
  0081:03e1  LES BX,[BP + 0xc]
  0081:03e4  MOV byte ptr ES:[BX + 0x1a],AL
  0081:03e8  INC word ptr [BP + -0x10]
  0081:03eb  LES AX,[BP + -0xc]
  0081:03ee  MOV word ptr [BP + -0x8],AX
  0081:03f1  MOV word ptr [BP + -0x6],ES
  0081:03f4  JMP 0x0081:02a0
  0081:03f7  INC word ptr [BP + -0xe]
  0081:03fa  JMP 0x0081:0251
  0081:03fd  CMP word ptr [BP + -0x14],0x7fff
  0081:0402  JNZ 0x0081:0409
  0081:0404  MOV AX,0xfdd6
  0081:0407  JMP 0x0081:040c
  0081:0409  MOV AX,0x2
  0081:040c  MOV SP,BP
  0081:040e  POP BP
  0081:040f  RET 0x14

FUN_0081_0412:
  0081:0412  PUSH BP
  0081:0413  MOV BP,SP
  0081:0415  PUSH CX
  0081:0416  PUSH CX
  0081:0417  LES BX,[BP + 0x10]
  0081:041a  LES BX,ES:[BX + 0x4]
  0081:041e  MOV word ptr [BP + -0x4],BX
  0081:0421  MOV word ptr [BP + -0x2],ES
  0081:0424  CMP byte ptr ES:[BX + 0x5],0x8
  0081:0429  JBE 0x0081:0430
  0081:042b  MOV AX,0xfe9c
  0081:042e  JMP 0x0081:0480
  0081:0430  LES BX,[BP + -0x4]
  0081:0433  CMP byte ptr ES:[BX + 0x5],0x7
  0081:0438  JBE 0x0081:043f
  0081:043a  MOV AX,0xfe6e
  0081:043d  JMP 0x0081:0480
  0081:043f  LES BX,[BP + -0x4]
  0081:0442  MOV BL,byte ptr ES:[BX + 0x5]
  0081:0446  MOV BH,0x0
  0081:0448  SHL BX,0x1
  0081:044a  JMP word ptr CS:[BX + 0x44f]
  0081:045f  LES BX,[BP + 0x14]
  0081:0462  PUSH ES
  0081:0463  PUSH BX
  0081:0464  LES BX,[BP + 0x10]
  0081:0467  PUSH ES
  0081:0468  PUSH BX
  0081:0469  LES BX,[BP + 0xc]
  0081:046c  PUSH ES
  0081:046d  PUSH BX
  0081:046e  LES BX,[BP + 0x8]
  0081:0471  PUSH ES
  0081:0472  PUSH BX
  0081:0473  LES BX,[BP + 0x4]
  0081:0476  PUSH ES
  0081:0477  PUSH BX
  0081:0478  CALL 0x0081:01fa
  0081:047b  JMP 0x0081:0480
  0081:047d  MOV AX,0xfdd6
  0081:0480  MOV SP,BP
  0081:0482  POP BP
  0081:0483  RET 0x14

FUN_0081_0486:
  0081:0486  PUSH BP
  0081:0487  MOV BP,SP
  0081:0489  LES BX,[BP + 0xa]
  0081:048c  MOV AX,word ptr ES:[BX]
  0081:048f  LES BX,[BP + 0x6]
  0081:0492  MOV word ptr ES:[BX],AX
  0081:0495  LES BX,[BP + 0xa]
  0081:0498  MOV AX,word ptr ES:[BX + 0x2]
  0081:049c  LES BX,[BP + 0x6]
  0081:049f  MOV word ptr ES:[BX + 0x2],AX
  0081:04a3  MOV AL,byte ptr [BP + 0x4]
  0081:04a6  CMP AL,0x4
  0081:04a8  JNC 0x0081:04dd
  0081:04aa  MOV AH,0x0
  0081:04ac  SHL AX,0x1
  0081:04ae  MOV BX,AX
  0081:04b0  JMP word ptr CS:[BX + 0x4b5]
  0081:04bd  LES BX,[BP + 0x6]
  0081:04c0  DEC word ptr ES:[BX]
  0081:04c3  JMP 0x0081:04dd
  0081:04c5  LES BX,[BP + 0x6]
  0081:04c8  INC word ptr ES:[BX]
  0081:04cb  JMP 0x0081:04dd
  0081:04cd  LES BX,[BP + 0x6]
  0081:04d0  DEC word ptr ES:[BX + 0x2]
  0081:04d4  JMP 0x0081:04dd
  0081:04d6  LES BX,[BP + 0x6]
  0081:04d9  INC word ptr ES:[BX + 0x2]
  0081:04dd  POP BP
  0081:04de  RET 0xa

FUN_0081_04e1:
  0081:04e1  PUSH BP
  0081:04e2  MOV BP,SP
  0081:04e4  SUB SP,0x8
  0081:04e7  LES BX,[BP + 0xc]
  0081:04ea  MOV AX,word ptr ES:[BX]
  0081:04ed  LES SI,[BP + 0x4]
  0081:04f0  CMP AX,word ptr ES:[SI]
  0081:04f3  JC 0x0081:04fb
  0081:04f5  LES BX,[BP + 0x4]
  0081:04f8  MOV AX,word ptr ES:[BX]
  0081:04fb  MOV word ptr [BP + -0x2],AX
  0081:04fe  LES BX,[BP + 0xc]
  0081:0501  MOV AX,word ptr ES:[BX + 0x2]
  0081:0505  LES SI,[BP + 0x4]
  0081:0508  CMP AX,word ptr ES:[SI + 0x2]
  0081:050c  JC 0x0081:0515
  0081:050e  LES BX,[BP + 0x4]
  0081:0511  MOV AX,word ptr ES:[BX + 0x2]
  0081:0515  MOV word ptr [BP + -0x4],AX
  0081:0518  LES BX,[BP + 0x4]
  0081:051b  MOV AX,word ptr ES:[BX]
  0081:051e  LES SI,[BP + 0xc]
  0081:0521  SUB AX,word ptr ES:[SI]
  0081:0524  OR AX,AX
  0081:0526  JNS 0x0081:052a
  0081:0528  NEG AX
  0081:052a  INC AX
  0081:052b  MOV word ptr [BP + -0x6],AX
  0081:052e  PUSH ES
  0081:052f  LES BX,[BP + 0x4]
  0081:0532  MOV CX,word ptr ES:[BX + 0x2]
  0081:0536  POP ES
  0081:0537  SUB CX,word ptr ES:[SI + 0x2]
  0081:053b  OR CX,CX
  0081:053d  JNS 0x0081:0541
  0081:053f  NEG CX
  0081:0541  INC CX
  0081:0542  MOV word ptr [BP + -0x8],CX
  0081:0545  PUSH word ptr [BP + -0x2]
  0081:0548  PUSH word ptr [BP + -0x4]
  0081:054b  PUSH CX
  0081:054c  PUSH AX
  0081:054d  LES BX,[BP + 0x8]
  0081:0550  PUSH word ptr ES:[BX]
  0081:0553  PUSH word ptr ES:[BX + 0x2]
  0081:0557  CALLF 0x0146:0002
  0081:055c  MOV SP,BP
  0081:055e  POP BP
  0081:055f  RET 0xc

FUN_0081_0562:
  0081:0562  PUSH BP
  0081:0563  MOV BP,SP
  0081:0565  SUB SP,0x1a
  0081:0568  LES BX,[BP + 0x8]
  0081:056b  LES AX,ES:[BX + 0xc]
  0081:056f  MOV word ptr [BP + -0x4],AX
  0081:0572  MOV word ptr [BP + -0x2],ES
  0081:0575  LES BX,[BP + 0x8]
  0081:0578  LES AX,ES:[BX + 0x10]
  0081:057c  MOV word ptr [BP + -0x8],AX
  0081:057f  MOV word ptr [BP + -0x6],ES
  0081:0582  MOV word ptr [BP + -0xa],0x7fff
  0081:0587  LES BX,[BP + 0x4]
  0081:058a  MOV byte ptr ES:[BX],0xff
  0081:058e  MOV word ptr [BP + -0x10],0x0
  0081:0593  MOV AX,word ptr [BP + -0x10]
  0081:0596  CMP AX,0x3
  0081:0599  JBE 0x0081:059e
  0081:059b  JMP 0x0081:06e9
  0081:059e  LES BX,[BP + 0x8]
  0081:05a1  MOV SI,AX
  0081:05a3  MOV CL,byte ptr ES:[BX + SI + 0x24]
  0081:05a7  LES BX,[BP + -0x4]
  0081:05aa  TEST byte ptr ES:[BX + 0x1a],CL
  0081:05ae  JNZ 0x0081:05b3
  0081:05b0  JMP 0x0081:06e1
  0081:05b3  PUSH ES
  0081:05b4  PUSH BX
  0081:05b5  LEA CX,[BP + -0x14]
  0081:05b8  PUSH SS
  0081:05b9  PUSH CX
  0081:05ba  PUSH AX
  0081:05bb  CALL 0x0081:0486
  0081:05be  MOV word ptr [BP + -0xe],0x0
  0081:05c3  MOV AX,word ptr [BP + -0xe]
  0081:05c6  CMP AX,0x3
  0081:05c9  JBE 0x0081:05ce
  0081:05cb  JMP 0x0081:06e1
  0081:05ce  LES BX,[BP + 0x8]
  0081:05d1  MOV SI,AX
  0081:05d3  MOV CL,byte ptr ES:[BX + SI + 0x24]
  0081:05d7  LES BX,[BP + -0x8]
  0081:05da  TEST byte ptr ES:[BX + 0x1a],CL
  0081:05de  JNZ 0x0081:05e3
  0081:05e0  JMP 0x0081:06d9
  0081:05e3  PUSH ES
  0081:05e4  PUSH BX
  0081:05e5  LEA CX,[BP + -0x18]
  0081:05e8  PUSH SS
  0081:05e9  PUSH CX
  0081:05ea  PUSH AX
  0081:05eb  CALL 0x0081:0486
  0081:05ee  LEA AX,[BP + -0x14]
  0081:05f1  PUSH SS
  0081:05f2  PUSH AX
  0081:05f3  LEA AX,[BP + -0x18]
  0081:05f6  PUSH SS
  0081:05f7  PUSH AX
  0081:05f8  CALL 0x0081:0002
  0081:05fb  MOV word ptr [BP + -0xc],AX
  0081:05fe  MOV byte ptr [BP + -0x19],0x2
  0081:0602  MOV AX,word ptr [BP + -0x14]
  0081:0605  CMP AX,word ptr [BP + -0x18]
  0081:0608  JZ 0x0081:0612
  0081:060a  MOV AX,word ptr [BP + -0x12]
  0081:060d  CMP AX,word ptr [BP + -0x16]
  0081:0610  JNZ 0x0081:067b
  0081:0612  MOV byte ptr [BP + -0x19],0x1
  0081:0616  LES BX,[BP + -0x8]
  0081:0619  MOV AX,word ptr ES:[BX]
  0081:061c  CMP AX,word ptr [BP + -0x14]
  0081:061f  JNZ 0x0081:0646
  0081:0621  MOV AX,word ptr ES:[BX + 0x2]
  0081:0625  CMP AX,word ptr [BP + -0x12]
  0081:0628  JNZ 0x0081:0646
  0081:062a  LES BX,[BP + -0x4]
  0081:062d  MOV AX,word ptr ES:[BX]
  0081:0630  CMP AX,word ptr [BP + -0x18]
  0081:0633  JNZ 0x0081:0646
  0081:0635  MOV AX,word ptr ES:[BX + 0x2]
  0081:0639  CMP AX,word ptr [BP + -0x16]
  0081:063c  JNZ 0x0081:0646
  0081:063e  MOV AX,0x0
  0081:0641  MOV word ptr [BP + -0xc],AX
  0081:0644  JMP 0x0081:0678
  0081:0646  LEA AX,[BP + -0x14]
  0081:0649  PUSH SS
  0081:064a  PUSH AX
  0081:064b  LES BX,[BP + -0x4]
  0081:064e  PUSH ES
  0081:064f  PUSH BX
  0081:0650  LEA AX,[BP + -0x18]
  0081:0653  PUSH SS
  0081:0654  PUSH AX
  0081:0655  CALL 0x0081:04e1
  0081:0658  PUSH AX
  0081:0659  LEA CX,[BP + -0x14]
  0081:065c  PUSH SS
  0081:065d  PUSH CX
  0081:065e  LES BX,[BP + -0x8]
  0081:0661  PUSH ES
  0081:0662  PUSH BX
  0081:0663  LEA CX,[BP + -0x18]
  0081:0666  PUSH SS
  0081:0667  PUSH CX
  0081:0668  CALL 0x0081:04e1
  0081:066b  POP CX
  0081:066c  OR AL,CL
  0081:066e  RCR AL,0x1
  0081:0670  JNC 0x0081:067b
  0081:0672  MOV AX,0x3
  0081:0675  ADD word ptr [BP + -0xc],AX
  0081:0678  MOV byte ptr [BP + -0x19],AL
  0081:067b  MOV AX,word ptr [BP + -0xa]
  0081:067e  CMP AX,word ptr [BP + -0xc]
  0081:0681  JA 0x0081:068e
  0081:0683  LES BX,[BP + 0x4]
  0081:0686  MOV AL,byte ptr ES:[BX]
  0081:0689  CMP AL,byte ptr [BP + -0x19]
  0081:068c  JBE 0x0081:06d9
  0081:068e  MOV AX,word ptr [BP + -0xc]
  0081:0691  MOV word ptr [BP + -0xa],AX
  0081:0694  MOV AL,byte ptr [BP + -0x19]
  0081:0697  LES BX,[BP + 0x4]
  0081:069a  MOV byte ptr ES:[BX],AL
  0081:069d  MOV AX,word ptr [BP + -0x14]
  0081:06a0  LES BX,[BP + -0x4]
  0081:06a3  MOV word ptr ES:[BX + 0x14],AX
  0081:06a7  MOV AX,word ptr [BP + -0x12]
  0081:06aa  LES BX,[BP + -0x4]
  0081:06ad  MOV word ptr ES:[BX + 0x16],AX
  0081:06b1  MOV AL,byte ptr [BP + -0x10]
  0081:06b4  LES BX,[BP + -0x4]
  0081:06b7  MOV byte ptr ES:[BX + 0x18],AL
  0081:06bb  MOV AX,word ptr [BP + -0x18]
  0081:06be  LES BX,[BP + -0x8]
  0081:06c1  MOV word ptr ES:[BX + 0x14],AX
  0081:06c5  MOV AX,word ptr [BP + -0x16]
  0081:06c8  LES BX,[BP + -0x8]
  0081:06cb  MOV word ptr ES:[BX + 0x16],AX
  0081:06cf  MOV AL,byte ptr [BP + -0xe]
  0081:06d2  LES BX,[BP + -0x8]
  0081:06d5  MOV byte ptr ES:[BX + 0x18],AL
  0081:06d9  INC word ptr [BP + -0xe]
  0081:06dc  JZ 0x0081:06e1
  0081:06de  JMP 0x0081:05c3
  0081:06e1  INC word ptr [BP + -0x10]
  0081:06e4  JZ 0x0081:06e9
  0081:06e6  JMP 0x0081:0593
  0081:06e9  CMP word ptr [BP + -0xa],0x7fff
  0081:06ee  JNZ 0x0081:06f5
  0081:06f0  MOV AX,0xfdd5
  0081:06f3  JMP 0x0081:06f8
  0081:06f5  MOV AX,0x2
  0081:06f8  MOV SP,BP
  0081:06fa  POP BP
  0081:06fb  RET 0xc

caseD_d5:
  0081:06fe  PUSH BP
  0081:06ff  MOV BP,SP
  0081:0701  SUB SP,0xe
  0081:0704  LES BX,[BP + 0xc]
  0081:0707  LES AX,ES:[BX + 0xc]
  0081:070b  MOV word ptr [BP + -0x4],AX
  0081:070e  MOV word ptr [BP + -0x2],ES
  0081:0711  LES BX,[BP + 0xc]
  0081:0714  LES AX,ES:[BX + 0x10]
  0081:0718  MOV word ptr [BP + -0x8],AX
  0081:071b  MOV word ptr [BP + -0x6],ES
  0081:071e  LES BX,[BP + 0x4]
  0081:0721  MOV SI,word ptr ES:[BX]
  0081:0724  SHL SI,0x1
  0081:0726  SHL SI,0x1
  0081:0728  LES BX,[BP + 0x8]
  0081:072b  LEA BX,[BX + SI]
  0081:072d  MOV word ptr [BP + -0xc],BX
  0081:0730  MOV word ptr [BP + -0xa],ES
  0081:0733  PUSH ES
  0081:0734  LES SI,[BP + -0x4]
  0081:0737  MOV AX,word ptr ES:[SI + 0x14]
  0081:073b  POP ES
  0081:073c  MOV word ptr ES:[BX],AX
  0081:073f  LES BX,[BP + -0x4]
  0081:0742  MOV AX,word ptr ES:[BX + 0x16]
  0081:0746  LES BX,[BP + -0xc]
  0081:0749  MOV word ptr ES:[BX + 0x2],AX
  0081:074d  LES BX,[BP + -0x4]
  0081:0750  MOV BL,byte ptr ES:[BX + 0x18]
  0081:0754  MOV BH,0x0
  0081:0756  SHL BX,0x1
  0081:0758  JMP word ptr CS:[BX + 0x75d]
  0081:0765  LES BX,[BP + -0x8]
  0081:0768  MOV AX,word ptr ES:[BX + 0x14]
  0081:076c  LES SI,[BP + -0x4]
  0081:076f  CMP word ptr ES:[SI + 0x14],AX
  0081:0773  JBE 0x0081:0787
  0081:0775  JMP 0x0081:07c2
  0081:0777  LES BX,[BP + -0x8]
  0081:077a  MOV AX,word ptr ES:[BX + 0x14]
  0081:077e  LES SI,[BP + -0x4]
  0081:0781  CMP word ptr ES:[SI + 0x14],AX
  0081:0785  JC 0x0081:07c2
  0081:0787  LES BX,[BP + -0x8]
  0081:078a  MOV AX,word ptr ES:[BX + 0x16]
  0081:078e  JMP 0x0081:07b2
  0081:0790  LES BX,[BP + -0x8]
  0081:0793  MOV AX,word ptr ES:[BX + 0x16]
  0081:0797  LES SI,[BP + -0x4]
  0081:079a  CMP word ptr ES:[SI + 0x16],AX
  0081:079e  JBE 0x0081:07bb
  0081:07a0  JMP 0x0081:07b2
  0081:07a2  LES BX,[BP + -0x8]
  0081:07a5  MOV AX,word ptr ES:[BX + 0x16]
  0081:07a9  LES SI,[BP + -0x4]
  0081:07ac  CMP word ptr ES:[SI + 0x16],AX
  0081:07b0  JNC 0x0081:07bb
  0081:07b2  LES BX,[BP + -0xc]
  0081:07b5  MOV word ptr ES:[BX + 0x2],AX
  0081:07b9  JMP 0x0081:07c8
  0081:07bb  LES BX,[BP + -0x8]
  0081:07be  MOV AX,word ptr ES:[BX + 0x14]
  0081:07c2  LES BX,[BP + -0xc]
  0081:07c5  MOV word ptr ES:[BX],AX
  0081:07c8  LES BX,[BP + -0x8]
  0081:07cb  LEA AX,[BX + 0x14]
  0081:07ce  PUSH ES
  0081:07cf  PUSH AX
  0081:07d0  LES BX,[BP + -0x8]
  0081:07d3  PUSH ES
  0081:07d4  PUSH BX
  0081:07d5  LES BX,[BP + -0xc]
  0081:07d8  PUSH ES
  0081:07d9  PUSH BX
  0081:07da  CALL 0x0081:04e1
  0081:07dd  RCR AL,0x1
  0081:07df  JNC 0x0081:0837
  0081:07e1  LES BX,[BP + -0x4]
  0081:07e4  MOV AX,word ptr ES:[BX + 0x14]
  0081:07e8  LES BX,[BP + -0xc]
  0081:07eb  CMP AX,word ptr ES:[BX]
  0081:07ee  JNZ 0x0081:0805
  0081:07f0  PUSH ES
  0081:07f1  LES SI,[BP + -0x8]
  0081:07f4  MOV AX,word ptr ES:[SI + 0x14]
  0081:07f8  POP ES
  0081:07f9  MOV word ptr ES:[BX],AX
  0081:07fc  LES BX,[BP + -0x4]
  0081:07ff  MOV AX,word ptr ES:[BX + 0x16]
  0081:0803  JMP 0x0081:0819
  0081:0805  LES BX,[BP + -0x4]
  0081:0808  MOV AX,word ptr ES:[BX + 0x14]
  0081:080c  LES BX,[BP + -0xc]
  0081:080f  MOV word ptr ES:[BX],AX
  0081:0812  LES BX,[BP + -0x8]
  0081:0815  MOV AX,word ptr ES:[BX + 0x16]
  0081:0819  LES BX,[BP + -0xc]
  0081:081c  MOV word ptr ES:[BX + 0x2],AX
  0081:0820  LES BX,[BP + -0x4]
  0081:0823  LEA AX,[BX + 0x14]
  0081:0826  PUSH ES
  0081:0827  PUSH AX
  0081:0828  LES BX,[BP + -0x4]
  0081:082b  PUSH ES
  0081:082c  PUSH BX
  0081:082d  LES BX,[BP + -0xc]
  0081:0830  PUSH ES
  0081:0831  PUSH BX
  0081:0832  CALL 0x0081:04e1
  0081:0835  RCR AL,0x1
  0081:0837  JNC 0x0081:0892
  0081:0839  LES BX,[BP + -0x4]
  0081:083c  MOV AL,byte ptr ES:[BX + 0x18]
  0081:0840  CMP AL,0x2
  0081:0842  JZ 0x0081:0848
  0081:0844  CMP AL,0x3
  0081:0846  JNZ 0x0081:0894
  0081:0848  LES BX,[BP + -0x8]
  0081:084b  MOV AX,word ptr ES:[BX + 0x14]
  0081:084f  LES BX,[BP + -0x4]
  0081:0852  SUB AX,word ptr ES:[BX + 0x14]
  0081:0856  MOV word ptr [BP + -0xe],AX
  0081:0859  CMP AX,-0x1
  0081:085c  JL 0x0081:0863
  0081:085e  CMP AX,0x1
  0081:0861  JLE 0x0081:0871
  0081:0863  MOV AX,word ptr [BP + -0xe]
  0081:0866  MOV CX,0x2
  0081:0869  CWD
  0081:086a  IDIV CX
  0081:086c  MOV word ptr [BP + -0xe],AX
  0081:086f  JMP 0x0081:0874
  0081:0871  NEG word ptr [BP + -0xe]
  0081:0874  MOV AX,word ptr [BP + -0xe]
  0081:0877  LES BX,[BP + -0x4]
  0081:087a  ADD AX,word ptr ES:[BX + 0x14]
  0081:087e  LES BX,[BP + -0xc]
  0081:0881  MOV word ptr ES:[BX],AX
  0081:0884  LES BX,[BP + -0x4]
  0081:0887  MOV AX,word ptr ES:[BX + 0x16]
  0081:088b  LES BX,[BP + -0xc]
  0081:088e  MOV word ptr ES:[BX + 0x2],AX
  0081:0892  JMP 0x0081:08de
  0081:0894  LES BX,[BP + -0x8]
  0081:0897  MOV AX,word ptr ES:[BX + 0x16]
  0081:089b  LES BX,[BP + -0x4]
  0081:089e  SUB AX,word ptr ES:[BX + 0x16]
  0081:08a2  MOV word ptr [BP + -0xe],AX
  0081:08a5  CMP AX,-0x1
  0081:08a8  JL 0x0081:08af
  0081:08aa  CMP AX,0x1
  0081:08ad  JLE 0x0081:08bd
  0081:08af  MOV AX,word ptr [BP + -0xe]
  0081:08b2  MOV CX,0x2
  0081:08b5  CWD
  0081:08b6  IDIV CX
  0081:08b8  MOV word ptr [BP + -0xe],AX
  0081:08bb  JMP 0x0081:08c0
  0081:08bd  NEG word ptr [BP + -0xe]
  0081:08c0  MOV AX,word ptr [BP + -0xe]
  0081:08c3  LES BX,[BP + -0x4]
  0081:08c6  ADD AX,word ptr ES:[BX + 0x16]
  0081:08ca  LES BX,[BP + -0xc]
  0081:08cd  MOV word ptr ES:[BX + 0x2],AX
  0081:08d1  LES BX,[BP + -0x4]
  0081:08d4  MOV AX,word ptr ES:[BX + 0x14]
  0081:08d8  LES BX,[BP + -0xc]
  0081:08db  MOV word ptr ES:[BX],AX
  0081:08de  LES BX,[BP + 0x4]
  0081:08e1  INC word ptr ES:[BX]
  0081:08e4  MOV SP,BP
  0081:08e6  POP BP
  0081:08e7  RET 0x10

FUN_0081_08ea:
  0081:08ea  PUSH BP
  0081:08eb  MOV BP,SP
  0081:08ed  SUB SP,0xa
  0081:08f0  LES BX,[BP + 0x4]
  0081:08f3  LES BX,ES:[BX + 0xc]
  0081:08f7  PUSH ES
  0081:08f8  PUSH BX
  0081:08f9  MOV AX,0x11
  0081:08fc  PUSH AX
  0081:08fd  CALLF 0x01e2:0002
  0081:0902  MOV word ptr [BP + -0x4],BX
  0081:0905  MOV word ptr [BP + -0x2],ES
  0081:0908  PUSH ES
  0081:0909  PUSH BX
  0081:090a  PUSH word ptr ES:[BX + 0x5]
  0081:090e  CALLF 0x01e2:0002
  0081:0913  MOV word ptr [BP + -0x4],BX
  0081:0916  MOV word ptr [BP + -0x2],ES
  0081:0919  MOV AX,0x7
  0081:091c  MOV word ptr [BP + -0xa],AX
  0081:091f  LES BX,[BP + 0x4]
  0081:0922  LES CX,ES:[BX]
  0081:0925  MOV word ptr [BP + -0x8],CX
  0081:0928  MOV word ptr [BP + -0x6],ES
  0081:092b  LES BX,[BP + 0x4]
  0081:092e  LES BX,ES:[BX]
  0081:0931  PUSH ES
  0081:0932  PUSH BX
  0081:0933  LES BX,[BP + -0x8]
  0081:0936  ADD AX,word ptr ES:[BX + 0x1]
  0081:093a  PUSH AX
  0081:093b  CALLF 0x01e2:0002
  0081:0940  MOV word ptr [BP + -0x8],BX
  0081:0943  MOV word ptr [BP + -0x6],ES
  0081:0946  MOV DI,BX
  0081:0948  PUSH ES
  0081:0949  LES SI,[BP + -0x4]
  0081:094c  MOV CX,0x1c
  0081:094f  PUSH DS
  0081:0950  PUSH ES
  0081:0951  MOV ES,word ptr [BP + -0xc]
  0081:0954  POP DS
  0081:0955  CLD
  0081:0956  MOVSB.REP ES:DI,SI
  0081:0958  POP DS
  0081:0959  POP CX
  0081:095a  MOV SP,BP
  0081:095c  POP BP
  0081:095d  RET 0x4

FUN_0081_0960:
  0081:0960  PUSH BP
  0081:0961  MOV BP,SP
  0081:0963  SUB SP,0x48
  0081:0966  LES BX,[BP + 0x4]
  0081:0969  LES AX,ES:[BX + 0xc]
  0081:096d  MOV word ptr [BP + -0x8],AX
  0081:0970  MOV word ptr [BP + -0x6],ES
  0081:0973  LES BX,[BP + 0x4]
  0081:0976  LES AX,ES:[BX + 0x10]
  0081:097a  MOV word ptr [BP + -0xc],AX
  0081:097d  MOV word ptr [BP + -0xa],ES
  0081:0980  LES BX,[BP + 0x8]
  0081:0983  PUSH ES
  0081:0984  PUSH BX
  0081:0985  LES BX,[BP + 0x4]
  0081:0988  PUSH ES
  0081:0989  PUSH BX
  0081:098a  LEA AX,[BP + -0x43]
  0081:098d  PUSH SS
  0081:098e  PUSH AX
  0081:098f  CALL 0x0081:0562
  0081:0992  MOV word ptr [BP + -0x42],AX
  0081:0995  CMP AX,-0x1
  0081:0998  JG 0x0081:099d
  0081:099a  JMP 0x0081:0bdc
  0081:099d  LES BX,[BP + -0x8]
  0081:09a0  MOV AX,word ptr ES:[BX]
  0081:09a3  MOV word ptr [BP + -0x3c],AX
  0081:09a6  MOV AX,word ptr ES:[BX + 0x2]
  0081:09aa  MOV word ptr [BP + -0x3a],AX
  0081:09ad  MOV AX,word ptr ES:[BX + 0x14]
  0081:09b1  MOV word ptr [BP + -0x38],AX
  0081:09b4  MOV AX,word ptr ES:[BX + 0x16]
  0081:09b8  MOV word ptr [BP + -0x36],AX
  0081:09bb  MOV word ptr [BP + -0x3e],0x2
  0081:09c0  MOV BL,byte ptr [BP + -0x43]
  0081:09c3  MOV BH,0x0
  0081:09c5  SHL BX,0x1
  0081:09c7  JMP word ptr CS:[BX + 0x9cc]
  0081:09d4  LES BX,[BP + 0x8]
  0081:09d7  PUSH ES
  0081:09d8  PUSH BX
  0081:09d9  LES BX,[BP + 0x4]
  0081:09dc  PUSH ES
  0081:09dd  PUSH BX
  0081:09de  LEA AX,[BP + -0x3c]
  0081:09e1  PUSH SS
  0081:09e2  PUSH AX
  0081:09e3  LEA AX,[BP + -0x3e]
  0081:09e6  PUSH SS
  0081:09e7  PUSH AX
  0081:09e8  CALL 0x0081:06fe
  0081:09eb  JMP 0x0081:0a89
  0081:09ee  LES BX,[BP + -0x8]
  0081:09f1  LEA AX,[BX + 0x14]
  0081:09f4  PUSH ES
  0081:09f5  PUSH AX
  0081:09f6  LES BX,[BP + -0x8]
  0081:09f9  PUSH ES
  0081:09fa  PUSH BX
  0081:09fb  LES BX,[BP + -0xc]
  0081:09fe  LEA AX,[BX + 0x14]
  0081:0a01  PUSH ES
  0081:0a02  PUSH AX
  0081:0a03  CALL 0x0081:04e1
  0081:0a06  RCR AL,0x1
  0081:0a08  JNC 0x0081:0a1d
  0081:0a0a  LES BX,[BP + -0x8]
  0081:0a0d  MOV AL,byte ptr ES:[BX + 0x18]
  0081:0a11  MOV byte ptr [BP + -0x44],AL
  0081:0a14  LES BX,[BP + -0xc]
  0081:0a17  MOV AL,byte ptr ES:[BX + 0x18]
  0081:0a1b  JMP 0x0081:0a2e
  0081:0a1d  LES BX,[BP + -0xc]
  0081:0a20  MOV AL,byte ptr ES:[BX + 0x18]
  0081:0a24  MOV byte ptr [BP + -0x44],AL
  0081:0a27  LES BX,[BP + -0x8]
  0081:0a2a  MOV AL,byte ptr ES:[BX + 0x18]
  0081:0a2e  MOV byte ptr [BP + -0x45],AL
  0081:0a31  MOV BL,byte ptr [BP + -0x44]
  0081:0a34  MOV BH,0x0
  0081:0a36  SHL BX,0x1
  0081:0a38  JMP word ptr CS:[BX + 0xa3d]
  0081:0a45  MOV byte ptr [BP + -0x46],0x2
  0081:0a49  JMP 0x0081:0a5b
  0081:0a4b  MOV byte ptr [BP + -0x46],0x3
  0081:0a4f  JMP 0x0081:0a5b
  0081:0a51  MOV byte ptr [BP + -0x46],0x1
  0081:0a55  JMP 0x0081:0a5b
  0081:0a57  MOV byte ptr [BP + -0x46],0x0
  0081:0a5b  MOV AL,byte ptr [BP + -0x46]
  0081:0a5e  CMP byte ptr [BP + -0x45],AL
  0081:0a61  JZ 0x0081:0a6c
  0081:0a63  PUSH AX
  0081:0a64  CALLF 0x01d4:0002
  0081:0a69  MOV byte ptr [BP + -0x46],AL
  0081:0a6c  LES BX,[BP + -0x8]
  0081:0a6f  LEA AX,[BX + 0x14]
  0081:0a72  PUSH ES
  0081:0a73  PUSH AX
  0081:0a74  MOV SI,word ptr [BP + -0x3e]
  0081:0a77  SHL SI,0x1
  0081:0a79  SHL SI,0x1
  0081:0a7b  LEA AX,[BP + SI + -0x3c]
  0081:0a7e  PUSH SS
  0081:0a7f  PUSH AX
  0081:0a80  PUSH word ptr [BP + -0x46]
  0081:0a83  CALL 0x0081:0486
  0081:0a86  INC word ptr [BP + -0x3e]
  0081:0a89  CMP byte ptr [BP + -0x43],0x0
  0081:0a8d  JZ 0x0081:0ae5
  0081:0a8f  MOV SI,word ptr [BP + -0x3e]
  0081:0a92  DEC SI
  0081:0a93  SHL SI,0x1
  0081:0a95  SHL SI,0x1
  0081:0a97  MOV AX,word ptr [BP + SI + -0x3c]
  0081:0a9a  LES BX,[BP + -0xc]
  0081:0a9d  CMP AX,word ptr ES:[BX + 0x14]
  0081:0aa1  JNZ 0x0081:0ab0
  0081:0aa3  MOV DI,word ptr [BP + -0x3e]
  0081:0aa6  DEC DI
  0081:0aa7  MOV AX,word ptr [BP + SI + -0x3a]
  0081:0aaa  CMP AX,word ptr ES:[BX + 0x16]
  0081:0aae  JZ 0x0081:0acb
  0081:0ab0  MOV SI,word ptr [BP + -0x3e]
  0081:0ab3  SHL SI,0x1
  0081:0ab5  SHL SI,0x1
  0081:0ab7  LES BX,[BP + -0xc]
  0081:0aba  MOV AX,word ptr ES:[BX + 0x14]
  0081:0abe  MOV word ptr [BP + SI + -0x3c],AX
  0081:0ac1  MOV AX,word ptr ES:[BX + 0x16]
  0081:0ac5  MOV word ptr [BP + SI + -0x3a],AX
  0081:0ac8  INC word ptr [BP + -0x3e]
  0081:0acb  MOV SI,word ptr [BP + -0x3e]
  0081:0ace  SHL SI,0x1
  0081:0ad0  SHL SI,0x1
  0081:0ad2  LES BX,[BP + -0xc]
  0081:0ad5  MOV AX,word ptr ES:[BX]
  0081:0ad8  MOV word ptr [BP + SI + -0x3c],AX
  0081:0adb  MOV AX,word ptr ES:[BX + 0x2]
  0081:0adf  MOV word ptr [BP + SI + -0x3a],AX
  0081:0ae2  INC word ptr [BP + -0x3e]
  0081:0ae5  LES BX,[BP + 0x4]
  0081:0ae8  LES AX,ES:[BX + 0x8]
  0081:0aec  MOV word ptr [BP + -0x10],AX
  0081:0aef  MOV word ptr [BP + -0xe],ES
  0081:0af2  MOV BX,AX
  0081:0af4  LES AX,ES:[BX]
  0081:0af7  MOV word ptr [BP + -0x14],AX
  0081:0afa  MOV word ptr [BP + -0x12],ES
  0081:0afd  LEA CX,[BP + -0x3c]
  0081:0b00  MOV word ptr [BP + -0x18],CX
  0081:0b03  MOV word ptr [BP + -0x16],SS
  0081:0b06  LES BX,[BP + 0x8]
  0081:0b09  PUSH ES
  0081:0b0a  PUSH BX
  0081:0b0b  LES BX,[BP + -0x14]
  0081:0b0e  PUSH ES
  0081:0b0f  PUSH BX
  0081:0b10  PUSH SS
  0081:0b11  PUSH CX
  0081:0b12  LES BX,[BP + 0x4]
  0081:0b15  CMP byte ptr ES:[BX + 0x3b],0x3
  0081:0b1a  MOV AL,0xff
  0081:0b1c  JZ 0x0081:0b1f
  0081:0b1e  INC AX
  0081:0b1f  PUSH AX
  0081:0b20  CALLF 0x00af:0002
  0081:0b25  MOV word ptr [BP + -0x42],AX
  0081:0b28  CMP AX,-0x1
  0081:0b2b  JLE 0x0081:0b93
  0081:0b2d  LES BX,[BP + 0x8]
  0081:0b30  LES BX,ES:[BX + 0x2]
  0081:0b34  MOV word ptr [BP + -0x4],BX
  0081:0b37  MOV word ptr [BP + -0x2],ES
  0081:0b3a  LEA DI,[BX + 0x1c]
  0081:0b3d  PUSH ES
  0081:0b3e  LES SI,[BP + -0x18]
  0081:0b41  MOV CX,0x4
  0081:0b44  PUSH DS
  0081:0b45  PUSH ES
  0081:0b46  MOV ES,word ptr [BP + -0x4a]
  0081:0b49  POP DS
  0081:0b4a  CLD
  0081:0b4b  MOVSB.REP ES:DI,SI
  0081:0b4d  POP DS
  0081:0b4e  POP CX
  0081:0b4f  LES BX,[BP + -0x10]
  0081:0b52  MOV byte ptr ES:[BX + 0x11],0x0
  0081:0b57  MOV byte ptr [BP + -0x47],0x1
  0081:0b5b  MOV AX,word ptr [BP + -0x3e]
  0081:0b5e  DEC AX
  0081:0b5f  MOV CL,byte ptr [BP + -0x47]
  0081:0b62  MOV CH,0x0
  0081:0b64  CMP AX,CX
  0081:0b66  JC 0x0081:0bb2
  0081:0b68  LES BX,[BP + 0x8]
  0081:0b6b  PUSH ES
  0081:0b6c  PUSH BX
  0081:0b6d  LES BX,[BP + -0x10]
  0081:0b70  PUSH ES
  0081:0b71  PUSH BX
  0081:0b72  SHL CX,0x1
  0081:0b74  SHL CX,0x1
  0081:0b76  MOV SI,CX
  0081:0b78  LEA AX,[BP + SI + -0x3c]
  0081:0b7b  MOV word ptr [BP + -0x1c],AX
  0081:0b7e  MOV word ptr [BP + -0x1a],SS
  0081:0b81  PUSH SS
  0081:0b82  PUSH AX
  0081:0b83  LES BX,[BP + -0x18]
  0081:0b86  PUSH ES
  0081:0b87  PUSH BX
  0081:0b88  CALLF 0x00af:0757
  0081:0b8d  MOV word ptr [BP + -0x42],AX
  0081:0b90  CMP AX,-0x1
  0081:0b93  JLE 0x0081:0bdc
  0081:0b95  LES BX,[BP + -0x4]
  0081:0b98  LEA DI,[BX + 0x18]
  0081:0b9b  PUSH ES
  0081:0b9c  LES SI,[BP + -0x1c]
  0081:0b9f  MOV CX,0x4
  0081:0ba2  PUSH DS
  0081:0ba3  PUSH ES
  0081:0ba4  MOV ES,word ptr [BP + -0x4a]
  0081:0ba7  POP DS
  0081:0ba8  CLD
  0081:0ba9  MOVSB.REP ES:DI,SI
  0081:0bab  POP DS
  0081:0bac  POP CX
  0081:0bad  INC byte ptr [BP + -0x47]
  0081:0bb0  JNZ 0x0081:0b5b
  0081:0bb2  LES BX,[BP + -0x14]
  0081:0bb5  PUSH ES
  0081:0bb6  PUSH BX
  0081:0bb7  MOV AX,0x0
  0081:0bba  PUSH AX
  0081:0bbb  CALLF 0x0192:0002
  0081:0bc0  LES BX,[BP + -0x14]
  0081:0bc3  MOV word ptr ES:[BX + 0x7],AX
  0081:0bc7  LES BX,[BP + -0x10]
  0081:0bca  MOV AX,word ptr ES:[BX + 0xe]
  0081:0bce  OR AX,word ptr ES:[BX + 0xc]
  0081:0bd2  JZ 0x0081:0bd9
  0081:0bd4  PUSH ES
  0081:0bd5  PUSH BX
  0081:0bd6  CALL 0x0081:08ea
  0081:0bd9  MOV AX,0x2
  0081:0bdc  MOV SP,BP
  0081:0bde  POP BP
  0081:0bdf  RET 0x8

DEROUT_09_MAY_84_0be2:
  0081:0be2  PUSH DS
  0081:0be3  MOV DS,word ptr CS:[0x0]
  0081:0be8  PUSH BP
  0081:0be9  MOV BP,SP
  0081:0beb  SUB SP,0x18
  0081:0bee  LES BX,[BP + 0xc]
  0081:0bf1  LES BX,ES:[BX + 0x2]
  0081:0bf5  MOV word ptr [BP + -0xc],BX
  0081:0bf8  MOV word ptr [BP + -0xa],ES
  0081:0bfb  MOV AL,byte ptr ES:[BX + 0x3]
  0081:0bff  MOV byte ptr [BP + -0x17],AL
  0081:0c02  LEA SI,[BX + 0x1c]
  0081:0c05  LEA DI,[BP + -0x12]
  0081:0c08  MOV CX,0x4
  0081:0c0b  PUSH DS
  0081:0c0c  PUSH ES
  0081:0c0d  PUSH SS
  0081:0c0e  POP ES
  0081:0c0f  POP DS
  0081:0c10  CLD
  0081:0c11  MOVSB.REP ES:DI,SI
  0081:0c13  POP DS
  0081:0c14  LES BX,[BP + -0xc]
  0081:0c17  LEA SI,[BX + 0x18]
  0081:0c1a  LEA DI,[BP + -0x16]
  0081:0c1d  MOV CX,0x4
  0081:0c20  PUSH DS
  0081:0c21  PUSH ES
  0081:0c22  PUSH SS
  0081:0c23  POP ES
  0081:0c24  POP DS
  0081:0c25  CLD
  0081:0c26  MOVSB.REP ES:DI,SI
  0081:0c28  POP DS
  0081:0c29  LES BX,[BP + 0x8]
  0081:0c2c  CMP byte ptr ES:[BX + 0x3b],0x3
  0081:0c31  JNZ 0x0081:0c3d
  0081:0c33  LES BX,[BP + -0xc]
  0081:0c36  MOV byte ptr ES:[BX + 0x3],0x0
  0081:0c3b  JMP 0x0081:0c45
  0081:0c3d  LES BX,[BP + -0xc]
  0081:0c40  MOV byte ptr ES:[BX + 0x3],0x1
  0081:0c45  LES BX,[BP + 0x8]
  0081:0c48  LES AX,ES:[BX + 0xc]
  0081:0c4c  MOV word ptr [BP + -0x4],AX
  0081:0c4f  MOV word ptr [BP + -0x2],ES
  0081:0c52  LES BX,[BP + 0x8]
  0081:0c55  LES AX,ES:[BX + 0x10]
  0081:0c59  MOV word ptr [BP + -0x8],AX
  0081:0c5c  MOV word ptr [BP + -0x6],ES
  0081:0c5f  LES BX,[BP + 0xc]
  0081:0c62  PUSH ES
  0081:0c63  PUSH BX
  0081:0c64  LES BX,[BP + 0x8]
  0081:0c67  PUSH ES
  0081:0c68  PUSH BX
  0081:0c69  CALL 0x0081:0960
  0081:0c6c  MOV word ptr [BP + -0xe],AX
  0081:0c6f  CMP AX,-0x1
  0081:0c72  JLE 0x0081:0ccd
  0081:0c74  LES BX,[BP + 0xc]
  0081:0c77  PUSH ES
  0081:0c78  PUSH BX
  0081:0c79  LES BX,[BP + 0x8]
  0081:0c7c  LES BX,ES:[BX + 0x8]
  0081:0c80  PUSH ES
  0081:0c81  PUSH BX
  0081:0c82  LES BX,[BP + -0x4]
  0081:0c85  LES BX,ES:[BX + 0x4]
  0081:0c89  PUSH ES
  0081:0c8a  PUSH BX
  0081:0c8b  LES BX,[BP + -0x4]
  0081:0c8e  LES BX,ES:[BX + 0x8]
  0081:0c92  PUSH ES
  0081:0c93  PUSH BX
  0081:0c94  LES BX,[BP + -0x8]
  0081:0c97  LES BX,ES:[BX + 0x4]
  0081:0c9b  PUSH ES
  0081:0c9c  PUSH BX
  0081:0c9d  LES BX,[BP + -0x8]
  0081:0ca0  LES BX,ES:[BX + 0x8]
  0081:0ca4  PUSH ES
  0081:0ca5  PUSH BX
  0081:0ca6  LES BX,[BP + 0x8]
  0081:0ca9  LEA AX,[BX + 0x14]
  0081:0cac  PUSH ES
  0081:0cad  PUSH AX
  0081:0cae  LES BX,[BP + 0x8]
  0081:0cb1  LEA AX,[BX + 0x18]
  0081:0cb4  PUSH ES
  0081:0cb5  PUSH AX
  0081:0cb6  LES BX,[BP + 0x8]
  0081:0cb9  LEA AX,[BX + 0x38]
  0081:0cbc  PUSH ES
  0081:0cbd  PUSH AX
  0081:0cbe  LES BX,[BP + 0x8]
  0081:0cc1  PUSH word ptr ES:[BX + 0x3b]
  0081:0cc5  CALLF 0x0017:2e09
  0081:0cca  MOV word ptr [BP + -0xe],AX
  0081:0ccd  LES BX,[BP + -0xc]
  0081:0cd0  LEA DI,[BX + 0x1c]
  0081:0cd3  LEA SI,[BP + -0x12]
  0081:0cd6  MOV CX,0x4
  0081:0cd9  PUSH DS
  0081:0cda  PUSH SS
  0081:0cdb  POP DS
  0081:0cdc  CLD
  0081:0cdd  MOVSB.REP ES:DI,SI
  0081:0cdf  POP DS
  0081:0ce0  LES BX,[BP + -0xc]
  0081:0ce3  LEA DI,[BX + 0x18]
  0081:0ce6  LEA SI,[BP + -0x16]
  0081:0ce9  MOV CX,0x4
  0081:0cec  PUSH DS
  0081:0ced  PUSH SS
  0081:0cee  POP DS
  0081:0cef  CLD
  0081:0cf0  MOVSB.REP ES:DI,SI
  0081:0cf2  POP DS
  0081:0cf3  MOV AL,byte ptr [BP + -0x17]
  0081:0cf6  LES BX,[BP + -0xc]
  0081:0cf9  MOV byte ptr ES:[BX + 0x3],AL
  0081:0cfd  MOV AX,word ptr [BP + -0xe]
  0081:0d00  CMP AX,-0x1
  0081:0d03  JLE 0x0081:0d08
  0081:0d05  MOV AX,0x2
  0081:0d08  MOV SP,BP
  0081:0d0a  POP BP
  0081:0d0b  POP DS
  0081:0d0c  RETF 0x8

DEROUT_09_MAY_84_0d0f:
  0081:0d0f  PUSH DS
  0081:0d10  MOV DS,word ptr CS:[0x0]
  0081:0d15  PUSH BP
  0081:0d16  MOV BP,SP
  0081:0d18  SUB SP,0x4a
  0081:0d1b  LES BX,[BP + 0x8]
  0081:0d1e  LES AX,ES:[BX + 0xc]
  0081:0d22  MOV word ptr [BP + -0x4],AX
  0081:0d25  MOV word ptr [BP + -0x2],ES
  0081:0d28  LES BX,[BP + 0x8]
  0081:0d2b  LES AX,ES:[BX + 0x10]
  0081:0d2f  MOV word ptr [BP + -0x8],AX
  0081:0d32  MOV word ptr [BP + -0x6],ES
  0081:0d35  MOV AL,0xff
  0081:0d37  MOV byte ptr [BP + -0x4a],AL
  0081:0d3a  MOV word ptr [BP + -0xa],0x7fff
  0081:0d3f  LES BX,[BP + -0x4]
  0081:0d42  MOV byte ptr ES:[BX + 0x18],AL
  0081:0d46  MOV AL,0x0
  0081:0d48  LEA DI,[BP + -0x2c]
  0081:0d4b  MOV CX,0x1c
  0081:0d4e  PUSH SS
  0081:0d4f  POP ES
  0081:0d50  CLD
  0081:0d51  STOSB.REP ES:DI
  0081:0d53  MOV word ptr [BP + -0xe],0x0
  0081:0d58  MOV AX,word ptr [BP + -0xe]
  0081:0d5b  CMP AX,0x3
  0081:0d5e  JBE 0x0081:0d63
  0081:0d60  JMP 0x0081:0df5
  0081:0d63  LES BX,[BP + 0x8]
  0081:0d66  MOV SI,AX
  0081:0d68  MOV CL,byte ptr ES:[BX + SI + 0x24]
  0081:0d6c  LES BX,[BP + -0x4]
  0081:0d6f  TEST byte ptr ES:[BX + 0x1a],CL
  0081:0d73  JZ 0x0081:0ded
  0081:0d75  PUSH ES
  0081:0d76  PUSH BX
  0081:0d77  LEA CX,[BP + -0x2c]
  0081:0d7a  PUSH SS
  0081:0d7b  PUSH CX
  0081:0d7c  PUSH AX
  0081:0d7d  CALL 0x0081:0486
  0081:0d80  LES BX,[BP + 0x8]
  0081:0d83  PUSH ES
  0081:0d84  PUSH BX
  0081:0d85  LES BX,[BP + -0x8]
  0081:0d88  PUSH ES
  0081:0d89  PUSH BX
  0081:0d8a  LEA AX,[BP + -0x48]
  0081:0d8d  PUSH SS
  0081:0d8e  PUSH AX
  0081:0d8f  LEA AX,[BP + -0x2c]
  0081:0d92  PUSH SS
  0081:0d93  PUSH AX
  0081:0d94  LEA AX,[BP + -0x4a]
  0081:0d97  PUSH SS
  0081:0d98  PUSH AX
  0081:0d99  CALL 0x0081:0412
  0081:0d9c  MOV word ptr [BP + -0x10],AX
  0081:0d9f  CMP AX,-0x1
  0081:0da2  JLE 0x0081:0e06
  0081:0da4  LEA AX,[BP + -0x48]
  0081:0da7  PUSH SS
  0081:0da8  PUSH AX
  0081:0da9  LEA AX,[BP + -0x2c]
  0081:0dac  PUSH SS
  0081:0dad  PUSH AX
  0081:0dae  CALL 0x0081:0002
  0081:0db1  MOV word ptr [BP + -0xc],AX
  0081:0db4  CMP AX,word ptr [BP + -0xa]
  0081:0db7  JNC 0x0081:0ded
  0081:0db9  MOV AL,byte ptr [BP + -0xe]
  0081:0dbc  LES BX,[BP + -0x4]
  0081:0dbf  MOV byte ptr ES:[BX + 0x18],AL
  0081:0dc3  MOV AX,word ptr [BP + -0x2c]
  0081:0dc6  LES BX,[BP + -0x4]
  0081:0dc9  MOV word ptr ES:[BX + 0x14],AX
  0081:0dcd  MOV AX,word ptr [BP + -0x2a]
  0081:0dd0  LES BX,[BP + -0x4]
  0081:0dd3  MOV word ptr ES:[BX + 0x16],AX
  0081:0dd7  LEA SI,[BP + -0x48]
  0081:0dda  LES DI,[BP + -0x8]
  0081:0ddd  MOV CX,0x1c
  0081:0de0  PUSH DS
  0081:0de1  PUSH SS
  0081:0de2  POP DS
  0081:0de3  CLD
  0081:0de4  MOVSB.REP ES:DI,SI
  0081:0de6  POP DS
  0081:0de7  MOV AX,word ptr [BP + -0xc]
  0081:0dea  MOV word ptr [BP + -0xa],AX
  0081:0ded  INC word ptr [BP + -0xe]
  0081:0df0  JZ 0x0081:0df5
  0081:0df2  JMP 0x0081:0d58
  0081:0df5  LES BX,[BP + -0x4]
  0081:0df8  MOV AL,byte ptr ES:[BX + 0x18]
  0081:0dfc  MOV AH,0x0
  0081:0dfe  CMP AX,0x4
  0081:0e01  JC 0x0081:0e08
  0081:0e03  MOV AX,0xfdd8
  0081:0e06  JMP 0x0081:0e3a
  0081:0e08  LES BX,[BP + 0x8]
  0081:0e0b  PUSH BX
  0081:0e0c  PUSH ES
  0081:0e0d  LES BX,[BP + -0x4]
  0081:0e10  MOV AL,byte ptr ES:[BX + 0x18]
  0081:0e14  MOV AH,0x0
  0081:0e16  MOV SI,AX
  0081:0e18  POP DI
  0081:0e19  XCHG word ptr [BP + -0x4c],BX
  0081:0e1c  PUSH ES
  0081:0e1d  MOV DI,ES
  0081:0e1f  MOV AL,byte ptr ES:[BX + SI + 0x24]
  0081:0e23  POP DI
  0081:0e24  POP BX
  0081:0e25  MOV DI,ES
  0081:0e27  MOV byte ptr ES:[BX + 0x1a],AL
  0081:0e2b  LES BX,[BP + 0xc]
  0081:0e2e  PUSH ES
  0081:0e2f  PUSH BX
  0081:0e30  LES BX,[BP + 0x8]
  0081:0e33  PUSH ES
  0081:0e34  PUSH BX
  0081:0e35  CALLF 0x0081:0be2
  0081:0e3a  MOV SP,BP
  0081:0e3c  POP BP
  0081:0e3d  POP DS
  0081:0e3e  RETF 0x8

DEROUT_09_MAY_84_0e41:
  0081:0e41  PUSH DS
  0081:0e42  MOV DS,word ptr CS:[0x0]
  0081:0e47  PUSH BP
  0081:0e48  MOV BP,SP
  0081:0e4a  SUB SP,0x5a
  0081:0e4d  LES BX,[BP + 0x8]
  0081:0e50  LES AX,ES:[BX + 0x4]
  0081:0e54  MOV word ptr [BP + -0x4],AX
  0081:0e57  MOV word ptr [BP + -0x2],ES
  0081:0e5a  LES BX,[BP + 0x8]
  0081:0e5d  LES AX,ES:[BX]
  0081:0e60  MOV word ptr [BP + -0x8],AX
  0081:0e63  MOV word ptr [BP + -0x6],ES
  0081:0e66  LES BX,[BP + -0x4]
  0081:0e69  PUSH ES
  0081:0e6a  PUSH BX
  0081:0e6b  LEA AX,[BP + -0x1a]
  0081:0e6e  PUSH SS
  0081:0e6f  PUSH AX
  0081:0e70  CALLF 0x01ca:0002
  0081:0e75  CMP word ptr [BP + -0x1a],0x0
  0081:0e79  JZ 0x0081:0e7e
  0081:0e7b  DEC word ptr [BP + -0x1a]
  0081:0e7e  MOV byte ptr [BP + -0x59],0xff
  0081:0e82  MOV AX,0x0
  0081:0e85  MOV DX,AX
  0081:0e87  MOV word ptr [BP + -0xc],AX
  0081:0e8a  MOV word ptr [BP + -0xa],DX
  0081:0e8d  LES BX,[BP + -0x4]
  0081:0e90  PUSH ES
  0081:0e91  PUSH BX
  0081:0e92  LEA AX,[BP + -0xc]
  0081:0e95  PUSH SS
  0081:0e96  PUSH AX
  0081:0e97  PUSH word ptr [BP + -0x1a]
  0081:0e9a  CALLF 0x01ba:0002
  0081:0e9f  CMP AX,0x2
  0081:0ea2  JZ 0x0081:0ea7
  0081:0ea4  JMP 0x0081:0fe6
  0081:0ea7  LES BX,[BP + -0x4]
  0081:0eaa  PUSH ES
  0081:0eab  PUSH BX
  0081:0eac  LEA AX,[BP + -0x10]
  0081:0eaf  PUSH SS
  0081:0eb0  PUSH AX
  0081:0eb1  MOV AX,word ptr [BP + -0x1a]
  0081:0eb4  DEC AX
  0081:0eb5  MOV word ptr [BP + -0x1c],AX
  0081:0eb8  PUSH AX
  0081:0eb9  CALLF 0x01ba:0002
  0081:0ebe  CMP AX,0x2
  0081:0ec1  MOV AL,0xff
  0081:0ec3  JZ 0x0081:0ec6
  0081:0ec5  INC AX
  0081:0ec6  AND AL,byte ptr [BP + -0x59]
  0081:0ec9  RCR AL,0x1
  0081:0ecb  JC 0x0081:0ed0
  0081:0ecd  JMP 0x0081:0fe6
  0081:0ed0  MOV AL,0x0
  0081:0ed2  LEA DI,[BP + -0x3c]
  0081:0ed5  MOV CX,0x1c
  0081:0ed8  PUSH SS
  0081:0ed9  POP ES
  0081:0eda  CLD
  0081:0edb  STOSB.REP ES:DI
  0081:0edd  MOV AL,0x0
  0081:0edf  LEA DI,[BP + -0x58]
  0081:0ee2  MOV CX,0x1c
  0081:0ee5  PUSH SS
  0081:0ee6  POP ES
  0081:0ee7  CLD
  0081:0ee8  STOSB.REP ES:DI
  0081:0eea  LES BX,[BP + -0xc]
  0081:0eed  MOV AX,word ptr ES:[BX]
  0081:0ef0  MOV word ptr [BP + -0x3c],AX
  0081:0ef3  MOV AX,word ptr ES:[BX + 0x2]
  0081:0ef7  MOV word ptr [BP + -0x3a],AX
  0081:0efa  LES BX,[BP + 0x8]
  0081:0efd  PUSH ES
  0081:0efe  PUSH BX
  0081:0eff  LES BX,[BP + -0x10]
  0081:0f02  PUSH ES
  0081:0f03  PUSH BX
  0081:0f04  LEA AX,[BP + -0x58]
  0081:0f07  PUSH SS
  0081:0f08  PUSH AX
  0081:0f09  LEA AX,[BP + -0x3c]
  0081:0f0c  PUSH SS
  0081:0f0d  PUSH AX
  0081:0f0e  MOV AX,0x0
  0081:0f11  MOV DX,AX
  0081:0f13  PUSH DX
  0081:0f14  PUSH AX
  0081:0f15  CALL 0x0081:0412
  0081:0f18  MOV word ptr [BP + -0x20],AX
  0081:0f1b  CMP AX,-0x1
  0081:0f1e  JLE 0x0081:0f9e
  0081:0f20  LEA AX,[BP + -0x58]
  0081:0f23  LES BX,[BP + 0x8]
  0081:0f26  MOV word ptr ES:[BX + 0xc],AX
  0081:0f2a  MOV word ptr ES:[BX + 0xe],SS
  0081:0f2e  LES AX,[BP + -0xc]
  0081:0f31  PUSH ES
  0081:0f32  LES BX,[BP + 0x8]
  0081:0f35  MOV word ptr ES:[BX + 0x10],AX
  0081:0f39  POP DX
  0081:0f3a  MOV word ptr ES:[BX + 0x12],DX
  0081:0f3e  LES BX,[BP + 0xc]
  0081:0f41  PUSH ES
  0081:0f42  PUSH BX
  0081:0f43  LES BX,[BP + 0x8]
  0081:0f46  PUSH ES
  0081:0f47  PUSH BX
  0081:0f48  CALLF 0x0081:0d0f
  0081:0f4d  MOV word ptr [BP + -0x20],AX
  0081:0f50  CMP AX,-0x1
  0081:0f53  JLE 0x0081:0f9e
  0081:0f55  LES BX,[BP + 0xc]
  0081:0f58  PUSH ES
  0081:0f59  PUSH BX
  0081:0f5a  LES BX,[BP + 0x8]
  0081:0f5d  PUSH ES
  0081:0f5e  PUSH BX
  0081:0f5f  PUSH word ptr [BP + -0x1a]
  0081:0f62  CALLF 0x007f:0bf6
  0081:0f67  MOV word ptr [BP + -0x20],AX
  0081:0f6a  CMP AX,-0x1
  0081:0f6d  JLE 0x0081:0f9e
  0081:0f6f  LES BX,[BP + 0xc]
  0081:0f72  PUSH ES
  0081:0f73  PUSH BX
  0081:0f74  LES BX,[BP + 0x8]
  0081:0f77  PUSH ES
  0081:0f78  PUSH BX
  0081:0f79  PUSH word ptr [BP + -0x1c]
  0081:0f7c  CALLF 0x007f:0bf6
  0081:0f81  MOV word ptr [BP + -0x20],AX
  0081:0f84  CMP AX,-0x1
  0081:0f87  JLE 0x0081:0f9e
  0081:0f89  LES BX,[BP + 0xc]
  0081:0f8c  PUSH ES
  0081:0f8d  PUSH BX
  0081:0f8e  LES BX,[BP + 0x8]
  0081:0f91  PUSH ES
  0081:0f92  PUSH BX
  0081:0f93  CALLF 0x007f:0b28
  0081:0f98  MOV word ptr [BP + -0x20],AX
  0081:0f9b  CMP AX,-0x1
  0081:0f9e  JG 0x0081:0fa3
  0081:0fa0  JMP 0x0081:11ac
  0081:0fa3  LES BX,[BP + -0x4]
  0081:0fa6  PUSH ES
  0081:0fa7  PUSH BX
  0081:0fa8  LEA AX,[BP + -0x1a]
  0081:0fab  PUSH SS
  0081:0fac  PUSH AX
  0081:0fad  CALLF 0x01ca:0002
  0081:0fb2  MOV AX,word ptr [BP + -0x1a]
  0081:0fb5  DEC AX
  0081:0fb6  MOV word ptr [BP + -0x1a],AX
  0081:0fb9  LES BX,[BP + -0x4]
  0081:0fbc  PUSH ES
  0081:0fbd  PUSH BX
  0081:0fbe  LEA CX,[BP + -0xc]
  0081:0fc1  PUSH SS
  0081:0fc2  PUSH CX
  0081:0fc3  PUSH AX
  0081:0fc4  CALLF 0x01ba:0002
  0081:0fc9  MOV word ptr [BP + -0x20],AX
  0081:0fcc  CALLF 0x01f2:002d
  0081:0fd1  CMP AX,0x2
  0081:0fd4  MOV AL,0xff
  0081:0fd6  JNZ 0x0081:0fd9
  0081:0fd8  INC AX
  0081:0fd9  LES BX,[BP + 0x8]
  0081:0fdc  AND AL,byte ptr ES:[BX + 0x3a]
  0081:0fe0  MOV byte ptr [BP + -0x59],AL
  0081:0fe3  JMP 0x0081:0ea7
  0081:0fe6  LES BX,[BP + -0x8]
  0081:0fe9  PUSH ES
  0081:0fea  PUSH BX
  0081:0feb  LEA AX,[BP + -0x1e]
  0081:0fee  PUSH SS
  0081:0fef  PUSH AX
  0081:0ff0  CALLF 0x01ca:0002
  0081:0ff5  CMP word ptr [BP + -0x1e],0x0
  0081:0ff9  JZ 0x0081:0ffe
  0081:0ffb  DEC word ptr [BP + -0x1e]
  0081:0ffe  MOV AX,0x0
  0081:1001  MOV DX,AX
  0081:1003  MOV word ptr [BP + -0x14],AX
  0081:1006  MOV word ptr [BP + -0x12],DX
  0081:1009  LES BX,[BP + -0x8]
  0081:100c  PUSH ES
  0081:100d  PUSH BX
  0081:100e  LEA AX,[BP + -0x14]
  0081:1011  PUSH SS
  0081:1012  PUSH AX
  0081:1013  PUSH word ptr [BP + -0x1e]
  0081:1016  CALLF 0x01ba:0002
  0081:101b  CMP AX,0x2
  0081:101e  MOV AL,0xff
  0081:1020  JZ 0x0081:1023
  0081:1022  INC AX
  0081:1023  AND AL,byte ptr [BP + -0x59]
  0081:1026  RCR AL,0x1
  0081:1028  JC 0x0081:102d
  0081:102a  JMP 0x0081:1196
  0081:102d  MOV AX,word ptr [BP + -0xa]
  0081:1030  OR AX,word ptr [BP + -0xc]
  0081:1033  JZ 0x0081:1038
  0081:1035  JMP 0x0081:10bf
  0081:1038  LES BX,[BP + -0x8]
  0081:103b  PUSH ES
  0081:103c  PUSH BX
  0081:103d  LEA AX,[BP + -0x18]
  0081:1040  PUSH SS
  0081:1041  PUSH AX
  0081:1042  MOV AX,word ptr [BP + -0x1e]
  0081:1045  DEC AX
  0081:1046  MOV word ptr [BP + -0x1c],AX
  0081:1049  PUSH AX
  0081:104a  CALLF 0x01ba:0002
  0081:104f  CMP AX,0x2
  0081:1052  JNZ 0x0081:10b9
  0081:1054  LES AX,[BP + -0x14]
  0081:1057  PUSH ES
  0081:1058  LES BX,[BP + 0x8]
  0081:105b  MOV word ptr ES:[BX + 0xc],AX
  0081:105f  POP DX
  0081:1060  MOV word ptr ES:[BX + 0xe],DX
  0081:1064  LES AX,[BP + -0x18]
  0081:1067  PUSH ES
  0081:1068  LES BX,[BP + 0x8]
  0081:106b  MOV word ptr ES:[BX + 0x10],AX
  0081:106f  POP DX
  0081:1070  MOV word ptr ES:[BX + 0x12],DX
  0081:1074  LES BX,[BP + 0xc]
  0081:1077  PUSH ES
  0081:1078  PUSH BX
  0081:1079  LES BX,[BP + 0x8]
  0081:107c  PUSH ES
  0081:107d  PUSH BX
  0081:107e  CALLF 0x0081:0be2
  0081:1083  MOV word ptr [BP + -0x20],AX
  0081:1086  CMP AX,-0x1
  0081:1089  JLE 0x0081:10bc
  0081:108b  LES BX,[BP + 0xc]
  0081:108e  PUSH ES
  0081:108f  PUSH BX
  0081:1090  LES BX,[BP + 0x8]
  0081:1093  PUSH ES
  0081:1094  PUSH BX
  0081:1095  PUSH word ptr [BP + -0x1e]
  0081:1098  CALLF 0x007f:0d01
  0081:109d  MOV word ptr [BP + -0x20],AX
  0081:10a0  CMP AX,-0x1
  0081:10a3  JLE 0x0081:10bc
  0081:10a5  LES BX,[BP + 0xc]
  0081:10a8  PUSH ES
  0081:10a9  PUSH BX
  0081:10aa  LES BX,[BP + 0x8]
  0081:10ad  PUSH ES
  0081:10ae  PUSH BX
  0081:10af  PUSH word ptr [BP + -0x1c]
  0081:10b2  CALLF 0x007f:0d01
  0081:10b7  JMP 0x0081:1122
  0081:10b9  MOV AX,0x2
  0081:10bc  JMP 0x0081:11ac
  0081:10bf  LES AX,[BP + -0x14]
  0081:10c2  PUSH ES
  0081:10c3  LES BX,[BP + 0x8]
  0081:10c6  MOV word ptr ES:[BX + 0xc],AX
  0081:10ca  POP DX
  0081:10cb  MOV word ptr ES:[BX + 0xe],DX
  0081:10cf  LES AX,[BP + -0xc]
  0081:10d2  PUSH ES
  0081:10d3  LES BX,[BP + 0x8]
  0081:10d6  MOV word ptr ES:[BX + 0x10],AX
  0081:10da  POP DX
  0081:10db  MOV word ptr ES:[BX + 0x12],DX
  0081:10df  LES BX,[BP + 0xc]
  0081:10e2  PUSH ES
  0081:10e3  PUSH BX
  0081:10e4  LES BX,[BP + 0x8]
  0081:10e7  PUSH ES
  0081:10e8  PUSH BX
  0081:10e9  CALLF 0x0081:0d0f
  0081:10ee  MOV word ptr [BP + -0x20],AX
  0081:10f1  CMP AX,-0x1
  0081:10f4  JLE 0x0081:10bc
  0081:10f6  LES BX,[BP + 0xc]
  0081:10f9  PUSH ES
  0081:10fa  PUSH BX
  0081:10fb  LES BX,[BP + 0x8]
  0081:10fe  PUSH ES
  0081:10ff  PUSH BX
  0081:1100  PUSH word ptr [BP + -0x1e]
  0081:1103  CALLF 0x007f:0d01
  0081:1108  MOV word ptr [BP + -0x20],AX
  0081:110b  CMP AX,-0x1
  0081:110e  JLE 0x0081:10bc
  0081:1110  LES BX,[BP + 0xc]
  0081:1113  PUSH ES
  0081:1114  PUSH BX
  0081:1115  LES BX,[BP + 0x8]
  0081:1118  PUSH ES
  0081:1119  PUSH BX
  0081:111a  PUSH word ptr [BP + -0x1a]
  0081:111d  CALLF 0x007f:0bf6
  0081:1122  MOV word ptr [BP + -0x20],AX
  0081:1125  CMP AX,-0x1
  0081:1128  JLE 0x0081:10bc
  0081:112a  LES BX,[BP + 0xc]
  0081:112d  PUSH ES
  0081:112e  PUSH BX
  0081:112f  LES BX,[BP + 0x8]
  0081:1132  PUSH ES
  0081:1133  PUSH BX
  0081:1134  CALLF 0x007f:0b28
  0081:1139  MOV word ptr [BP + -0x20],AX
  0081:113c  CMP AX,-0x1
  0081:113f  JLE 0x0081:11ac
  0081:1141  LES BX,[BP + -0x8]
  0081:1144  PUSH ES
  0081:1145  PUSH BX
  0081:1146  LEA AX,[BP + -0x1e]
  0081:1149  PUSH SS
  0081:114a  PUSH AX
  0081:114b  CALLF 0x01ca:0002
  0081:1150  DEC word ptr [BP + -0x1e]
  0081:1153  LES BX,[BP + -0x4]
  0081:1156  PUSH ES
  0081:1157  PUSH BX
  0081:1158  LEA AX,[BP + -0x1a]
  0081:115b  PUSH SS
  0081:115c  PUSH AX
  0081:115d  CALLF 0x01ca:0002
  0081:1162  MOV AX,word ptr [BP + -0x1a]
  0081:1165  DEC AX
  0081:1166  MOV word ptr [BP + -0x1a],AX
  0081:1169  LES BX,[BP + -0x4]
  0081:116c  PUSH ES
  0081:116d  PUSH BX
  0081:116e  LEA CX,[BP + -0xc]
  0081:1171  PUSH SS
  0081:1172  PUSH CX
  0081:1173  PUSH AX
  0081:1174  CALLF 0x01ba:0002
  0081:1179  MOV word ptr [BP + -0x20],AX
  0081:117c  CALLF 0x01f2:002d
  0081:1181  CMP AX,0x2
  0081:1184  MOV AL,0xff
  0081:1186  JNZ 0x0081:1189
  0081:1188  INC AX
  0081:1189  LES BX,[BP + 0x8]
  0081:118c  AND AL,byte ptr ES:[BX + 0x3a]
  0081:1190  MOV byte ptr [BP + -0x59],AL
  0081:1193  JMP 0x0081:1009
  0081:1196  MOV AL,byte ptr [BP + -0x59]
  0081:1199  RCR AL,0x1
  0081:119b  JNC 0x0081:11a4
  0081:119d  MOV word ptr [BP + -0x20],0x2
  0081:11a2  JMP 0x0081:11a9
  0081:11a4  MOV word ptr [BP + -0x20],0x1
  0081:11a9  MOV AX,word ptr [BP + -0x20]
  0081:11ac  MOV SP,BP
  0081:11ae  POP BP
  0081:11af  POP DS
  0081:11b0  RETF 0x8
