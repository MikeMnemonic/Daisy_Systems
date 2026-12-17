
FUN_00e8_0083:
  00e8:0083  PUSH BP
  00e8:0084  MOV BP,SP
  00e8:0086  MOV AX,word ptr [BP + 0xe]
  00e8:0089  OR AX,word ptr [BP + 0xc]
  00e8:008c  JNZ 0x00e8:0091
  00e8:008e  JMP 0x00e8:0154
  00e8:0091  MOV AL,byte ptr [BP + 0x4]
  00e8:0094  RCR AL,0x1
  00e8:0096  JNC 0x00e8:00ef
  00e8:0098  MOV AX,word ptr [BP + 0x6]
  00e8:009b  INC AX
  00e8:009c  CMP AX,0x200
  00e8:009f  JBE 0x00e8:00c1
  00e8:00a1  MOV CX,0xc
  00e8:00a4  PUSH DS
  00e8:00a5  PUSH CX
  00e8:00a6  MOV DX,0x0
  00e8:00a9  PUSH DX
  00e8:00aa  PUSH AX
  00e8:00ab  MOV AX,0x0
  00e8:00ae  PUSH AX
  00e8:00af  CALLF 0x01fa:0087
  00e8:00b4  MOV [0x1a],AX
  00e8:00b7  CMP AX,-0x1
  00e8:00ba  JG 0x00e8:00cb
  00e8:00bc  MOV word ptr [BP + 0x6],0x200
  00e8:00c1  MOV AX,0x60
  00e8:00c4  MOV [0xc],AX
  00e8:00c7  MOV word ptr [0xe],DS
  00e8:00cb  LES SI,[BP + 0x8]
  00e8:00ce  PUSH ES
  00e8:00cf  LES DI,[0xc]
  00e8:00d3  MOV CX,word ptr [BP + 0x6]
  00e8:00d6  PUSH DS
  00e8:00d7  MOV DS,word ptr [BP + -0x2]
  00e8:00da  CLD
  00e8:00db  MOVSB.REP ES:DI,SI
  00e8:00dd  POP DS
  00e8:00de  POP CX
  00e8:00df  LES BX,[0xc]
  00e8:00e3  MOV SI,word ptr [BP + 0x6]
  00e8:00e6  MOV byte ptr ES:[BX + SI],0xd
  00e8:00ea  INC word ptr [BP + 0x6]
  00e8:00ed  JMP 0x00e8:00f9
  00e8:00ef  LES AX,[BP + 0x8]
  00e8:00f2  MOV [0xc],AX
  00e8:00f5  MOV word ptr [0xe],ES
  00e8:00f9  LES BX,[BP + 0xc]
  00e8:00fc  PUSH ES
  00e8:00fd  PUSH BX
  00e8:00fe  PUSH word ptr [BP + 0x6]
  00e8:0101  MOV AX,0x16
  00e8:0104  PUSH DS
  00e8:0105  PUSH AX
  00e8:0106  LES BX,[0xc]
  00e8:010a  PUSH ES
  00e8:010b  PUSH BX
  00e8:010c  CALLF 0x01f4:002d
  00e8:0111  MOV [0x1a],AX
  00e8:0114  MOV AL,byte ptr [BP + 0x4]
  00e8:0117  RCR AL,0x1
  00e8:0119  JNC 0x00e8:014f
  00e8:011b  MOV AX,0x60
  00e8:011e  LES DX,[0xc]
  00e8:0122  MOV DI,ES
  00e8:0124  MOV SI,DS
  00e8:0126  MOV CL,0x4
  00e8:0128  MOV BX,AX
  00e8:012a  SHR BX,CL
  00e8:012c  ADD SI,BX
  00e8:012e  MOV BX,DX
  00e8:0130  SHR BX,CL
  00e8:0132  ADD DI,BX
  00e8:0134  CMP SI,DI
  00e8:0136  JNZ 0x00e8:013f
  00e8:0138  AND AL,0xf
  00e8:013a  AND DL,0xf
  00e8:013d  CMP AL,DL
  00e8:013f  JZ 0x00e8:014f
  00e8:0141  LES BX,[0xc]
  00e8:0145  PUSH ES
  00e8:0146  PUSH BX
  00e8:0147  CALLF 0x01fa:0090
  00e8:014c  MOV [0x18],AX
  00e8:014f  MOV AX,[0x1a]
  00e8:0152  JMP 0x00e8:0157
  00e8:0154  MOV AX,0x2
  00e8:0157  POP BP
  00e8:0158  RET 0xc

OFORMT_015b:
  00e8:015b  PUSH DS
  00e8:015c  MOV DS,word ptr CS:[0x0]
  00e8:0161  PUSH BP
  00e8:0162  MOV BP,SP
  00e8:0164  LES BX,[BP + 0xe]
  00e8:0167  PUSH ES
  00e8:0168  PUSH BX
  00e8:0169  LES BX,[BP + 0xa]
  00e8:016c  PUSH ES
  00e8:016d  PUSH BX
  00e8:016e  PUSH word ptr [BP + 0x8]
  00e8:0171  MOV AL,0x0
  00e8:0173  PUSH AX
  00e8:0174  CALL 0x00e8:0083
  00e8:0177  MOV [0x1c],AX
  00e8:017a  POP BP
  00e8:017b  POP DS
  00e8:017c  RETF 0xa

OFORMT_017f:
  00e8:017f  PUSH DS
  00e8:0180  MOV DS,word ptr CS:[0x0]
  00e8:0185  PUSH BP
  00e8:0186  MOV BP,SP
  00e8:0188  LES BX,[BP + 0xe]
  00e8:018b  PUSH ES
  00e8:018c  PUSH BX
  00e8:018d  LES BX,[BP + 0xa]
  00e8:0190  PUSH ES
  00e8:0191  PUSH BX
  00e8:0192  PUSH word ptr [BP + 0x8]
  00e8:0195  MOV AL,0xff
  00e8:0197  PUSH AX
  00e8:0198  CALL 0x00e8:0083
  00e8:019b  MOV [0x1e],AX
  00e8:019e  POP BP
  00e8:019f  POP DS
  00e8:01a0  RETF 0xa

FUN_00e8_01a3:
  00e8:01a3  PUSH BP
  00e8:01a4  MOV BP,SP
  00e8:01a6  CMP byte ptr [BP + 0xc],0x2
  00e8:01aa  JA 0x00e8:01c6
  00e8:01ac  LES BX,[BP + 0xe]
  00e8:01af  PUSH word ptr ES:[BX]
  00e8:01b2  MOV AX,0x20
  00e8:01b5  PUSH DS
  00e8:01b6  PUSH AX
  00e8:01b7  LES BX,[BP + 0x8]
  00e8:01ba  PUSH ES
  00e8:01bb  PUSH BX
  00e8:01bc  CALLF 0x01e8:0246
  00e8:01c1  MOV [0x22],AX
  00e8:01c4  JMP 0x00e8:01e8
  00e8:01c6  LES BX,[BP + 0xe]
  00e8:01c9  PUSH word ptr ES:[BX + 0x2]
  00e8:01cd  PUSH word ptr ES:[BX]
  00e8:01d0  LES BX,[BP + 0x8]
  00e8:01d3  PUSH ES
  00e8:01d4  PUSH BX
  00e8:01d5  MOV AL,0x2
  00e8:01d7  PUSH AX
  00e8:01d8  CALLF 0x01e8:01a4
  00e8:01dd  MOV AH,0x0
  00e8:01df  MOV [0x20],AX
  00e8:01e2  MOV word ptr [0x22],0x2
  00e8:01e8  LES BX,[BP + 0x4]
  00e8:01eb  MOV AX,[0x20]
  00e8:01ee  CMP word ptr ES:[BX],AX
  00e8:01f1  JNC 0x00e8:01f8
  00e8:01f3  MOV word ptr ES:[BX],AX
  00e8:01f6  JMP 0x00e8:0234
  00e8:01f8  LES BX,[BP + 0x4]
  00e8:01fb  MOV AX,word ptr ES:[BX]
  00e8:01fe  MOV CX,word ptr [0x20]
  00e8:0202  CMP AX,CX
  00e8:0204  JBE 0x00e8:0234
  00e8:0206  SUB AX,CX
  00e8:0208  LES SI,[BP + 0x8]
  00e8:020b  MOV BX,SI
  00e8:020d  XCHG AX,SI
  00e8:020e  PUSH ES
  00e8:020f  LEA DI,[BX + SI]
  00e8:0211  MOV SI,AX
  00e8:0213  PUSH DS
  00e8:0214  MOV DS,word ptr [BP + -0x2]
  00e8:0217  ADD SI,CX
  00e8:0219  DEC SI
  00e8:021a  ADD DI,CX
  00e8:021c  DEC DI
  00e8:021d  STD
  00e8:021e  MOVSB.REP ES:DI,SI
  00e8:0220  POP DS
  00e8:0221  POP CX
  00e8:0222  LES BX,[BP + 0x4]
  00e8:0225  MOV CX,word ptr ES:[BX]
  00e8:0228  SUB CX,word ptr [0x20]
  00e8:022c  MOV AL,0x20
  00e8:022e  LES DI,[BP + 0x8]
  00e8:0231  CLD
  00e8:0232  STOSB.REP ES:DI
  00e8:0234  MOV AX,[0x22]
  00e8:0237  POP BP
  00e8:0238  RET 0xe

FUN_00e8_023b:
  00e8:023b  PUSH BP
  00e8:023c  MOV BP,SP
  00e8:023e  LES BX,[BP + 0x8]
  00e8:0241  MOV byte ptr ES:[BX],0x2b
  00e8:0245  MOV BL,byte ptr [BP + 0xc]
  00e8:0248  MOV BH,0x0
  00e8:024a  SHL BX,0x1
  00e8:024c  JMP word ptr CS:[BX + 0x251]
  00e8:025b  LES BX,[BP + 0xe]
  00e8:025e  TEST byte ptr ES:[BX],0x80
  00e8:0262  JZ 0x00e8:02ad
  00e8:0264  LES BX,[BP + 0x8]
  00e8:0267  MOV byte ptr ES:[BX],0x2d
  00e8:026b  LES BX,[BP + 0xe]
  00e8:026e  NEG byte ptr ES:[BX]
  00e8:0271  JMP 0x00e8:02ad
  00e8:0273  LES BX,[BP + 0xe]
  00e8:0276  CMP word ptr ES:[BX],0x0
  00e8:027a  JGE 0x00e8:02ad
  00e8:027c  LES BX,[BP + 0x8]
  00e8:027f  MOV byte ptr ES:[BX],0x2d
  00e8:0283  LES BX,[BP + 0xe]
  00e8:0286  NEG word ptr ES:[BX]
  00e8:0289  JMP 0x00e8:02ad
  00e8:028b  LES BX,[BP + 0xe]
  00e8:028e  MOV AX,word ptr ES:[BX + 0x2]
  00e8:0292  TEST AX,0x8000
  00e8:0295  JZ 0x00e8:02ad
  00e8:0297  LES BX,[BP + 0x8]
  00e8:029a  MOV byte ptr ES:[BX],0x2d
  00e8:029e  LES BX,[BP + 0xe]
  00e8:02a1  NOT word ptr ES:[BX + 0x2]
  00e8:02a5  NEG word ptr ES:[BX]
  00e8:02a8  SBB word ptr ES:[BX + 0x2],-0x1
  00e8:02ad  LES BX,[BP + 0x4]
  00e8:02b0  CMP word ptr ES:[BX],0x0
  00e8:02b4  JZ 0x00e8:02b9
  00e8:02b6  DEC word ptr ES:[BX]
  00e8:02b9  LES BX,[BP + 0xe]
  00e8:02bc  PUSH ES
  00e8:02bd  PUSH BX
  00e8:02be  PUSH word ptr [BP + 0xc]
  00e8:02c1  LES BX,[BP + 0x8]
  00e8:02c4  LEA AX,[BX + 0x1]
  00e8:02c7  PUSH ES
  00e8:02c8  PUSH AX
  00e8:02c9  LES BX,[BP + 0x4]
  00e8:02cc  PUSH ES
  00e8:02cd  PUSH BX
  00e8:02ce  CALL 0x00e8:01a3
  00e8:02d1  MOV [0x28],AX
  00e8:02d4  LES BX,[BP + 0x4]
  00e8:02d7  MOV AX,word ptr ES:[BX]
  00e8:02da  MOV [0x24],AX
  00e8:02dd  INC word ptr ES:[BX]
  00e8:02e0  LES BX,[BP + 0x8]
  00e8:02e3  LEA DI,[BX + 0x1]
  00e8:02e6  MOV AL,0x20
  00e8:02e8  MOV CX,word ptr [0x24]
  00e8:02ec  CLD
  00e8:02ed  MOV DX,CX
  00e8:02ef  JCXZ 0x00e8:02f7
  00e8:02f1  SCASB.REPE ES:DI
  00e8:02f3  JZ 0x00e8:02ed
  00e8:02f5  SUB DX,CX
  00e8:02f7  DEC DX
  00e8:02f8  MOV word ptr [0x26],DX
  00e8:02fc  MOV AX,[0x24]
  00e8:02ff  CMP AX,DX
  00e8:0301  JNC 0x00e8:0306
  00e8:0303  MOV [0x26],AX
  00e8:0306  MOV AX,[0x26]
  00e8:0309  OR AX,AX
  00e8:030b  JZ 0x00e8:031f
  00e8:030d  LES BX,[BP + 0x8]
  00e8:0310  MOV CL,byte ptr ES:[BX]
  00e8:0313  MOV SI,AX
  00e8:0315  MOV byte ptr ES:[BX + SI],CL
  00e8:0318  LES BX,[BP + 0x8]
  00e8:031b  MOV byte ptr ES:[BX],0x20
  00e8:031f  MOV AX,0x2
  00e8:0322  POP BP
  00e8:0323  RET 0xe

FUN_00e8_0326:
  00e8:0326  PUSH BP
  00e8:0327  MOV BP,SP
  00e8:0329  CMP byte ptr [BP + 0xc],0x2
  00e8:032d  JA 0x00e8:0346
  00e8:032f  LES BX,[BP + 0xe]
  00e8:0332  PUSH word ptr ES:[BX]
  00e8:0335  MOV AX,0x2a
  00e8:0338  PUSH DS
  00e8:0339  PUSH AX
  00e8:033a  LES BX,[BP + 0x8]
  00e8:033d  PUSH ES
  00e8:033e  PUSH BX
  00e8:033f  CALLF 0x01e8:02de
  00e8:0344  JMP 0x00e8:035f
  00e8:0346  LES BX,[BP + 0xe]
  00e8:0349  PUSH word ptr ES:[BX + 0x2]
  00e8:034d  PUSH word ptr ES:[BX]
  00e8:0350  MOV AX,0x2a
  00e8:0353  PUSH DS
  00e8:0354  PUSH AX
  00e8:0355  LES BX,[BP + 0x8]
  00e8:0358  PUSH ES
  00e8:0359  PUSH BX
  00e8:035a  CALLF 0x01e8:0436
  00e8:035f  MOV [0x2c],AX
  00e8:0362  LES BX,[BP + 0x4]
  00e8:0365  MOV AX,[0x2a]
  00e8:0368  CMP word ptr ES:[BX],AX
  00e8:036b  JNC 0x00e8:0372
  00e8:036d  MOV word ptr ES:[BX],AX
  00e8:0370  JMP 0x00e8:03ae
  00e8:0372  LES BX,[BP + 0x4]
  00e8:0375  MOV AX,word ptr ES:[BX]
  00e8:0378  MOV CX,word ptr [0x2a]
  00e8:037c  CMP AX,CX
  00e8:037e  JBE 0x00e8:03ae
  00e8:0380  SUB AX,CX
  00e8:0382  LES SI,[BP + 0x8]
  00e8:0385  MOV BX,SI
  00e8:0387  XCHG AX,SI
  00e8:0388  PUSH ES
  00e8:0389  LEA DI,[BX + SI]
  00e8:038b  MOV SI,AX
  00e8:038d  PUSH DS
  00e8:038e  MOV DS,word ptr [BP + -0x2]
  00e8:0391  ADD SI,CX
  00e8:0393  DEC SI
  00e8:0394  ADD DI,CX
  00e8:0396  DEC DI
  00e8:0397  STD
  00e8:0398  MOVSB.REP ES:DI,SI
  00e8:039a  POP DS
  00e8:039b  POP CX
  00e8:039c  LES BX,[BP + 0x4]
  00e8:039f  MOV CX,word ptr ES:[BX]
  00e8:03a2  SUB CX,word ptr [0x2a]
  00e8:03a6  MOV AL,0x20
  00e8:03a8  LES DI,[BP + 0x8]
  00e8:03ab  CLD
  00e8:03ac  STOSB.REP ES:DI
  00e8:03ae  MOV AX,[0x2c]
  00e8:03b1  POP BP
  00e8:03b2  RET 0xe

FUN_00e8_03b5:
  00e8:03b5  PUSH BP
  00e8:03b6  MOV BP,SP
  00e8:03b8  LES BX,[BP + 0xc]
  00e8:03bb  MOV AL,byte ptr ES:[BX]
  00e8:03be  MOV [0x260],AL
  00e8:03c1  MOV CL,0x80
  00e8:03c3  CMP AL,CL
  00e8:03c5  JBE 0x00e8:03cb
  00e8:03c7  MOV byte ptr [0x260],CL
  00e8:03cb  MOV word ptr [0x2e],0x0
  00e8:03d1  LES BX,[BP + 0x4]
  00e8:03d4  MOV AX,word ptr ES:[BX]
  00e8:03d7  MOV CL,byte ptr [0x260]
  00e8:03db  MOV CH,0x0
  00e8:03dd  CMP AX,CX
  00e8:03df  JBE 0x00e8:03e8
  00e8:03e1  SUB AX,CX
  00e8:03e3  MOV [0x2e],AX
  00e8:03e6  JMP 0x00e8:03f3
  00e8:03e8  MOV AL,[0x260]
  00e8:03eb  MOV AH,0x0
  00e8:03ed  LES BX,[BP + 0x4]
  00e8:03f0  MOV word ptr ES:[BX],AX
  00e8:03f3  LES BX,[BP + 0xc]
  00e8:03f6  LES SI,ES:[BX + 0x1]
  00e8:03fa  PUSH ES
  00e8:03fb  LES DI,[BP + 0x8]
  00e8:03fe  MOV CL,byte ptr [0x260]
  00e8:0402  MOV CH,0x0
  00e8:0404  PUSH DS
  00e8:0405  MOV DS,word ptr [BP + -0x2]
  00e8:0408  CLD
  00e8:0409  MOVSB.REP ES:DI,SI
  00e8:040b  POP DS
  00e8:040c  POP CX
  00e8:040d  MOV AX,[0x2e]
  00e8:0410  OR AX,AX
  00e8:0412  JZ 0x00e8:0428
  00e8:0414  LES BX,[BP + 0x8]
  00e8:0417  MOV CL,byte ptr [0x260]
  00e8:041b  MOV CH,0x0
  00e8:041d  MOV SI,CX
  00e8:041f  LEA DI,[BX + SI]
  00e8:0421  MOV CX,AX
  00e8:0423  MOV AL,0x20
  00e8:0425  CLD
  00e8:0426  STOSB.REP ES:DI
  00e8:0428  MOV AX,0x2
  00e8:042b  POP BP
  00e8:042c  RET 0xc

FUN_00e8_042f:
  00e8:042f  PUSH BP
  00e8:0430  MOV BP,SP
  00e8:0432  MOV word ptr [0x30],0x80
  00e8:0438  LES BX,[BP + 0xc]
  00e8:043b  LES BX,ES:[BX + 0x1]
  00e8:043f  PUSH ES
  00e8:0440  PUSH BX
  00e8:0441  LES BX,[BP + 0x8]
  00e8:0444  PUSH ES
  00e8:0445  PUSH BX
  00e8:0446  MOV AX,0x30
  00e8:0449  PUSH DS
  00e8:044a  PUSH AX
  00e8:044b  CALLF 0x01ea:0002
  00e8:0450  LES BX,[BP + 0x4]
  00e8:0453  MOV AX,[0x30]
  00e8:0456  CMP word ptr ES:[BX],AX
  00e8:0459  JNC 0x00e8:0460
  00e8:045b  MOV word ptr ES:[BX],AX
  00e8:045e  JMP 0x00e8:047b
  00e8:0460  LES BX,[BP + 0x4]
  00e8:0463  MOV CX,word ptr ES:[BX]
  00e8:0466  MOV AX,[0x30]
  00e8:0469  CMP CX,AX
  00e8:046b  JBE 0x00e8:047b
  00e8:046d  SUB CX,AX
  00e8:046f  LES BX,[BP + 0x8]
  00e8:0472  MOV SI,AX
  00e8:0474  LEA DI,[BX + SI]
  00e8:0476  MOV AL,0x20
  00e8:0478  CLD
  00e8:0479  STOSB.REP ES:DI
  00e8:047b  MOV AX,0x2
  00e8:047e  POP BP
  00e8:047f  RET 0xc

FUN_00e8_0482:
  00e8:0482  PUSH BP
  00e8:0483  MOV BP,SP
  00e8:0485  LES BX,[BP + 0xe]
  00e8:0488  LES BX,ES:[BX]
  00e8:048b  PUSH ES
  00e8:048c  PUSH BX
  00e8:048d  MOV AX,0x32
  00e8:0490  PUSH DS
  00e8:0491  PUSH AX
  00e8:0492  LES BX,[BP + 0x8]
  00e8:0495  PUSH ES
  00e8:0496  PUSH BX
  00e8:0497  CALLF 0x01e8:03dc
  00e8:049c  MOV [0x34],AX
  00e8:049f  LES BX,[BP + 0x4]
  00e8:04a2  MOV AX,[0x32]
  00e8:04a5  CMP word ptr ES:[BX],AX
  00e8:04a8  JNC 0x00e8:04af
  00e8:04aa  MOV word ptr ES:[BX],AX
  00e8:04ad  JMP 0x00e8:04eb
  00e8:04af  LES BX,[BP + 0x4]
  00e8:04b2  MOV AX,word ptr ES:[BX]
  00e8:04b5  MOV CX,word ptr [0x32]
  00e8:04b9  CMP AX,CX
  00e8:04bb  JBE 0x00e8:04eb
  00e8:04bd  SUB AX,CX
  00e8:04bf  LES SI,[BP + 0x8]
  00e8:04c2  MOV BX,SI
  00e8:04c4  XCHG AX,SI
  00e8:04c5  PUSH ES
  00e8:04c6  LEA DI,[BX + SI]
  00e8:04c8  MOV SI,AX
  00e8:04ca  PUSH DS
  00e8:04cb  MOV DS,word ptr [BP + -0x2]
  00e8:04ce  ADD SI,CX
  00e8:04d0  DEC SI
  00e8:04d1  ADD DI,CX
  00e8:04d3  DEC DI
  00e8:04d4  STD
  00e8:04d5  MOVSB.REP ES:DI,SI
  00e8:04d7  POP DS
  00e8:04d8  POP CX
  00e8:04d9  LES BX,[BP + 0x4]
  00e8:04dc  MOV CX,word ptr ES:[BX]
  00e8:04df  SUB CX,word ptr [0x32]
  00e8:04e3  MOV AL,0x20
  00e8:04e5  LES DI,[BP + 0x8]
  00e8:04e8  CLD
  00e8:04e9  STOSB.REP ES:DI
  00e8:04eb  MOV AX,[0x34]
  00e8:04ee  POP BP
  00e8:04ef  RET 0xe

FUN_00e8_04f2:
  00e8:04f2  PUSH BP
  00e8:04f3  MOV BP,SP
  00e8:04f5  LES BX,[BP + 0xe]
  00e8:04f8  MOV AL,byte ptr ES:[BX]
  00e8:04fb  RCR AL,0x1
  00e8:04fd  JNC 0x00e8:0506
  00e8:04ff  MOV byte ptr [0x261],0x1
  00e8:0504  JMP 0x00e8:050b
  00e8:0506  MOV byte ptr [0x261],0x0
  00e8:050b  MOV word ptr [0x36],0x0
  00e8:0511  MOV AL,[0x261]
  00e8:0514  MOV CL,0x6
  00e8:0516  MUL CL
  00e8:0518  MOV BX,AX
  00e8:051a  MOV DL,byte ptr [BX + 0x2e8]
  00e8:051e  MOV DH,0x0
  00e8:0520  LES SI,[BP + 0x4]
  00e8:0523  MOV DI,word ptr ES:[SI]
  00e8:0526  CMP DX,DI
  00e8:0528  JNC 0x00e8:0532
  00e8:052a  SUB DI,DX
  00e8:052c  MOV word ptr [0x36],DI
  00e8:0530  JMP 0x00e8:0547
  00e8:0532  MOV AL,[0x261]
  00e8:0535  MOV CL,0x6
  00e8:0537  MUL CL
  00e8:0539  MOV BX,AX
  00e8:053b  MOV AL,byte ptr [BX + 0x2e8]
  00e8:053f  MOV AH,0x0
  00e8:0541  LES BX,[BP + 0x4]
  00e8:0544  MOV word ptr ES:[BX],AX
  00e8:0547  MOV AL,[0x261]
  00e8:054a  MOV CL,0x6
  00e8:054c  MUL CL
  00e8:054e  MOV BX,AX
  00e8:0550  MOV CL,byte ptr [BX + 0x2e8]
  00e8:0554  MOV CH,0x0
  00e8:0556  LEA SI,[BX + 0x2e9]
  00e8:055a  LES BX,[BP + 0x8]
  00e8:055d  MOV DI,word ptr [0x36]
  00e8:0561  LEA DI,[BX + DI]
  00e8:0563  CLD
  00e8:0564  MOVSB.REP ES:DI,SI
  00e8:0566  MOV AX,[0x36]
  00e8:0569  OR AX,AX
  00e8:056b  JZ 0x00e8:0577
  00e8:056d  MOV CX,AX
  00e8:056f  MOV AL,0x20
  00e8:0571  LES DI,[BP + 0x8]
  00e8:0574  CLD
  00e8:0575  STOSB.REP ES:DI
  00e8:0577  MOV AX,0x2
  00e8:057a  POP BP
  00e8:057b  RET 0xe

FUN_00e8_057e:
  00e8:057e  PUSH BP
  00e8:057f  MOV BP,SP
  00e8:0581  MOV DI,0x2f4
  00e8:0584  MOV AL,byte ptr [BP + 0xc]
  00e8:0587  MOV CX,0x7
  00e8:058a  PUSH DS
  00e8:058b  POP ES
  00e8:058c  CLD
  00e8:058d  MOV DX,CX
  00e8:058f  JCXZ 0x00e8:0597
  00e8:0591  SCASB.REPNE ES:DI
  00e8:0593  JNZ 0x00e8:058d
  00e8:0595  SUB DX,CX
  00e8:0597  DEC DX
  00e8:0598  MOV word ptr [0x38],DX
  00e8:059c  CMP DX,0x7
  00e8:059f  JNC 0x00e8:05bc
  00e8:05a1  LES BX,[BP + 0xe]
  00e8:05a4  CMP byte ptr ES:[BX],0x4
  00e8:05a8  JBE 0x00e8:05af
  00e8:05aa  CMP DX,0x5
  00e8:05ad  JC 0x00e8:05bc
  00e8:05af  LES BX,[BP + 0xe]
  00e8:05b2  MOV AX,word ptr ES:[BX + 0x3]
  00e8:05b6  OR AX,word ptr ES:[BX + 0x1]
  00e8:05ba  JNZ 0x00e8:05d6
  00e8:05bc  MOV SI,0x2fb
  00e8:05bf  LES DI,[BP + 0x8]
  00e8:05c2  MOV CX,0x2
  00e8:05c5  CLD
  00e8:05c6  MOVSB.REP ES:DI,SI
  00e8:05c8  LES BX,[BP + 0x4]
  00e8:05cb  MOV word ptr ES:[BX],0x2
  00e8:05d0  MOV AX,0xffff
  00e8:05d3  JMP 0x00e8:06ce
  00e8:05d6  MOV AL,0x0
  00e8:05d8  MOV DI,0x262
  00e8:05db  MOV CX,0x4
  00e8:05de  PUSH DS
  00e8:05df  POP ES
  00e8:05e0  CLD
  00e8:05e1  STOSB.REP ES:DI
  00e8:05e3  LES BX,[BP + 0xe]
  00e8:05e6  MOV CL,byte ptr ES:[BX]
  00e8:05e9  CMP CL,0x4
  00e8:05ec  JA 0x00e8:0601
  00e8:05ee  LES SI,ES:[BX + 0x1]
  00e8:05f2  MOV CH,0x0
  00e8:05f4  MOV DI,0x262
  00e8:05f7  PUSH DS
  00e8:05f8  PUSH ES
  00e8:05f9  MOV ES,word ptr [BP + -0x2]
  00e8:05fc  POP DS
  00e8:05fd  CLD
  00e8:05fe  MOVSB.REP ES:DI,SI
  00e8:0600  POP DS
  00e8:0601  MOV word ptr [0x3a],0x2
  00e8:0607  MOV BX,word ptr [0x38]
  00e8:060b  SHL BX,0x1
  00e8:060d  JMP word ptr CS:[BX + 0x612]
  00e8:0620  MOV AX,0x262
  00e8:0623  PUSH DS
  00e8:0624  PUSH AX
  00e8:0625  LES BX,[BP + 0xe]
  00e8:0628  PUSH word ptr ES:[BX]
  00e8:062b  LES BX,[BP + 0x8]
  00e8:062e  PUSH ES
  00e8:062f  PUSH BX
  00e8:0630  LES BX,[BP + 0x4]
  00e8:0633  PUSH ES
  00e8:0634  PUSH BX
  00e8:0635  CALL 0x00e8:01a3
  00e8:0638  JMP 0x00e8:0652
  00e8:063a  MOV AX,0x262
  00e8:063d  PUSH DS
  00e8:063e  PUSH AX
  00e8:063f  LES BX,[BP + 0xe]
  00e8:0642  PUSH word ptr ES:[BX]
  00e8:0645  LES BX,[BP + 0x8]
  00e8:0648  PUSH ES
  00e8:0649  PUSH BX
  00e8:064a  LES BX,[BP + 0x4]
  00e8:064d  PUSH ES
  00e8:064e  PUSH BX
  00e8:064f  CALL 0x00e8:023b
  00e8:0652  JMP 0x00e8:06c8
  00e8:0654  MOV AX,0x262
  00e8:0657  PUSH DS
  00e8:0658  PUSH AX
  00e8:0659  LES BX,[BP + 0xe]
  00e8:065c  PUSH word ptr ES:[BX]
  00e8:065f  LES BX,[BP + 0x8]
  00e8:0662  PUSH ES
  00e8:0663  PUSH BX
  00e8:0664  LES BX,[BP + 0x4]
  00e8:0667  PUSH ES
  00e8:0668  PUSH BX
  00e8:0669  CALL 0x00e8:0326
  00e8:066c  JMP 0x00e8:06c8
  00e8:066e  MOV AX,0x262
  00e8:0671  PUSH DS
  00e8:0672  PUSH AX
  00e8:0673  LES BX,[BP + 0xe]
  00e8:0676  PUSH word ptr ES:[BX]
  00e8:0679  LES BX,[BP + 0x8]
  00e8:067c  PUSH ES
  00e8:067d  PUSH BX
  00e8:067e  LES BX,[BP + 0x4]
  00e8:0681  PUSH ES
  00e8:0682  PUSH BX
  00e8:0683  CALL 0x00e8:0482
  00e8:0686  JMP 0x00e8:06c8
  00e8:0688  MOV AX,0x262
  00e8:068b  PUSH DS
  00e8:068c  PUSH AX
  00e8:068d  LES BX,[BP + 0xe]
  00e8:0690  PUSH word ptr ES:[BX]
  00e8:0693  LES BX,[BP + 0x8]
  00e8:0696  PUSH ES
  00e8:0697  PUSH BX
  00e8:0698  LES BX,[BP + 0x4]
  00e8:069b  PUSH ES
  00e8:069c  PUSH BX
  00e8:069d  CALL 0x00e8:04f2
  00e8:06a0  JMP 0x00e8:06c8
  00e8:06a2  LES BX,[BP + 0xe]
  00e8:06a5  PUSH ES
  00e8:06a6  PUSH BX
  00e8:06a7  LES BX,[BP + 0x8]
  00e8:06aa  PUSH ES
  00e8:06ab  PUSH BX
  00e8:06ac  LES BX,[BP + 0x4]
  00e8:06af  PUSH ES
  00e8:06b0  PUSH BX
  00e8:06b1  CALL 0x00e8:03b5
  00e8:06b4  JMP 0x00e8:06c8
  00e8:06b6  LES BX,[BP + 0xe]
  00e8:06b9  PUSH ES
  00e8:06ba  PUSH BX
  00e8:06bb  LES BX,[BP + 0x8]
  00e8:06be  PUSH ES
  00e8:06bf  PUSH BX
  00e8:06c0  LES BX,[BP + 0x4]
  00e8:06c3  PUSH ES
  00e8:06c4  PUSH BX
  00e8:06c5  CALL 0x00e8:042f
  00e8:06c8  MOV [0x3a],AX
  00e8:06cb  MOV AX,[0x3a]
  00e8:06ce  POP BP
  00e8:06cf  RET 0xe

FUN_00e8_06d2:
  00e8:06d2  PUSH BP
  00e8:06d3  MOV BP,SP
  00e8:06d5  LES BX,[BP + 0x12]
  00e8:06d8  PUSH ES
  00e8:06d9  LES SI,[BP + 0xe]
  00e8:06dc  MOV SI,word ptr ES:[SI]
  00e8:06df  POP ES
  00e8:06e0  MOV AL,byte ptr ES:[BX + SI]
  00e8:06e3  AND AL,0xdf
  00e8:06e5  LES BX,[BP + 0x8]
  00e8:06e8  MOV byte ptr ES:[BX],AL
  00e8:06eb  LES BX,[BP + 0x4]
  00e8:06ee  MOV word ptr ES:[BX],0x0
  00e8:06f3  LES BX,[BP + 0xe]
  00e8:06f6  MOV AX,word ptr ES:[BX]
  00e8:06f9  MOV CX,0x2
  00e8:06fc  ADD AX,CX
  00e8:06fe  CMP AX,word ptr [BP + 0xc]
  00e8:0701  JC 0x00e8:0707
  00e8:0703  MOV AX,CX
  00e8:0705  JMP 0x00e8:077a
  00e8:0707  LES BX,[BP + 0xe]
  00e8:070a  MOV SI,word ptr ES:[BX]
  00e8:070d  LES BX,[BP + 0x12]
  00e8:0710  CMP byte ptr ES:[BX + SI + 0x1],0x3a
  00e8:0715  JNZ 0x00e8:0777
  00e8:0717  LES BX,[BP + 0xe]
  00e8:071a  MOV AX,word ptr ES:[BX]
  00e8:071d  ADD AX,0x2
  00e8:0720  MOV [0x3c],AX
  00e8:0723  LES BX,[BP + 0x12]
  00e8:0726  MOV SI,AX
  00e8:0728  MOV AL,byte ptr ES:[BX + SI]
  00e8:072b  MOV [0x266],AL
  00e8:072e  MOV AX,word ptr [BP + 0xc]
  00e8:0731  CMP AX,word ptr [0x3c]
  00e8:0735  JBE 0x00e8:0762
  00e8:0737  MOV AL,[0x266]
  00e8:073a  MOV CL,0x30
  00e8:073c  CMP AL,CL
  00e8:073e  JC 0x00e8:0762
  00e8:0740  CMP AL,0x39
  00e8:0742  JA 0x00e8:0762
  00e8:0744  LES BX,[BP + 0x4]
  00e8:0747  MOV AX,word ptr ES:[BX]
  00e8:074a  MOV DX,0xa
  00e8:074d  MUL DX
  00e8:074f  MOV DL,byte ptr [0x266]
  00e8:0753  SUB DL,CL
  00e8:0755  MOV DH,0x0
  00e8:0757  ADD AX,DX
  00e8:0759  MOV word ptr ES:[BX],AX
  00e8:075c  MOV AX,[0x3c]
  00e8:075f  INC AX
  00e8:0760  JMP 0x00e8:0720
  00e8:0762  LES BX,[BP + 0xe]
  00e8:0765  MOV AX,word ptr ES:[BX]
  00e8:0768  ADD AX,0x2
  00e8:076b  MOV CX,word ptr [0x3c]
  00e8:076f  CMP AX,CX
  00e8:0771  JZ 0x00e8:0777
  00e8:0773  DEC CX
  00e8:0774  MOV word ptr ES:[BX],CX
  00e8:0777  MOV AX,0x2
  00e8:077a  POP BP
  00e8:077b  RET 0x12

OFORMT_077e:
  00e8:077e  PUSH DS
  00e8:077f  MOV DS,word ptr CS:[0x0]
  00e8:0784  PUSH BP
  00e8:0785  MOV BP,SP
  00e8:0787  MOV AX,word ptr [BP + 0x12]
  00e8:078a  MOV [0x40],AX
  00e8:078d  LES AX,[BP + 0x14]
  00e8:0790  MOV [0x42],AX
  00e8:0793  MOV word ptr [0x44],ES
  00e8:0797  MOV AX,0x0
  00e8:079a  MOV [0x4a],AX
  00e8:079d  LES BX,[BP + 0xe]
  00e8:07a0  MOV word ptr ES:[BX],AX
  00e8:07a3  MOV [0x46],AX
  00e8:07a6  MOV AX,word ptr [BP + 0x18]
  00e8:07a9  CMP AX,word ptr [0x46]
  00e8:07ad  JA 0x00e8:07b2
  00e8:07af  JMP 0x00e8:08c2
  00e8:07b2  LES BX,[BP + 0xe]
  00e8:07b5  MOV AX,word ptr ES:[BX]
  00e8:07b8  CMP AX,word ptr [0x40]
  00e8:07bc  JC 0x00e8:07c4
  00e8:07be  MOV AX,0xffff
  00e8:07c1  JMP 0x00e8:08c5
  00e8:07c4  LES BX,[BP + 0x1a]
  00e8:07c7  MOV SI,word ptr [0x46]
  00e8:07cb  MOV AL,byte ptr ES:[BX + SI]
  00e8:07ce  CMP AL,0x25
  00e8:07d0  JZ 0x00e8:0802
  00e8:07d2  CMP AL,0x5c
  00e8:07d4  JNZ 0x00e8:07e2
  00e8:07d6  MOV AX,word ptr [BP + 0x18]
  00e8:07d9  DEC AX
  00e8:07da  CMP AX,SI
  00e8:07dc  JBE 0x00e8:07e2
  00e8:07de  INC word ptr [0x46]
  00e8:07e2  LES BX,[BP + 0x1a]
  00e8:07e5  MOV SI,word ptr [0x46]
  00e8:07e9  MOV AL,byte ptr ES:[BX + SI]
  00e8:07ec  LES BX,[BP + 0xe]
  00e8:07ef  MOV SI,word ptr ES:[BX]
  00e8:07f2  LES BX,[0x42]
  00e8:07f6  MOV byte ptr ES:[BX + SI],AL
  00e8:07f9  LES BX,[BP + 0xe]
  00e8:07fc  INC word ptr ES:[BX]
  00e8:07ff  JMP 0x00e8:08bb
  00e8:0802  MOV AX,[0x4a]
  00e8:0805  CMP word ptr [BP + 0xc],AX
  00e8:0808  JBE 0x00e8:081f
  00e8:080a  MOV CX,0x5
  00e8:080d  MUL CX
  00e8:080f  LES BX,[BP + 0x8]
  00e8:0812  MOV SI,AX
  00e8:0814  LEA AX,[BX + SI]
  00e8:0816  MOV [0x4c],AX
  00e8:0819  MOV word ptr [0x4e],ES
  00e8:081d  JMP 0x00e8:082b
  00e8:081f  MOV AX,0x0
  00e8:0822  MOV DX,AX
  00e8:0824  MOV [0x4c],AX
  00e8:0827  MOV word ptr [0x4e],DX
  00e8:082b  MOV AX,word ptr [BP + 0xc]
  00e8:082e  DEC AX
  00e8:082f  CMP AX,word ptr [0x4a]
  00e8:0833  JBE 0x00e8:0839
  00e8:0835  INC word ptr [0x4a]
  00e8:0839  INC word ptr [0x46]
  00e8:083d  LES BX,[BP + 0x1a]
  00e8:0840  PUSH ES
  00e8:0841  PUSH BX
  00e8:0842  MOV AX,0x46
  00e8:0845  PUSH DS
  00e8:0846  PUSH AX
  00e8:0847  PUSH word ptr [BP + 0x18]
  00e8:084a  MOV AX,0x2e7
  00e8:084d  PUSH DS
  00e8:084e  PUSH AX
  00e8:084f  MOV AX,0x50
  00e8:0852  PUSH DS
  00e8:0853  PUSH AX
  00e8:0854  CALL 0x00e8:06d2
  00e8:0857  MOV [0x52],AX
  00e8:085a  MOV AX,0x80
  00e8:085d  CMP word ptr [0x50],AX
  00e8:0861  JBE 0x00e8:0866
  00e8:0863  MOV [0x50],AX
  00e8:0866  LES BX,[0x4c]
  00e8:086a  PUSH ES
  00e8:086b  PUSH BX
  00e8:086c  PUSH word ptr [0x2e7]
  00e8:0870  MOV AX,0x267
  00e8:0873  PUSH DS
  00e8:0874  PUSH AX
  00e8:0875  MOV AX,0x50
  00e8:0878  PUSH DS
  00e8:0879  PUSH AX
  00e8:087a  CALL 0x00e8:057e
  00e8:087d  MOV [0x52],AX
  00e8:0880  LES BX,[BP + 0xe]
  00e8:0883  MOV AX,word ptr ES:[BX]
  00e8:0886  MOV CX,word ptr [0x50]
  00e8:088a  ADD CX,AX
  00e8:088c  MOV DX,word ptr [0x40]
  00e8:0890  CMP CX,DX
  00e8:0892  JBE 0x00e8:089a
  00e8:0894  SUB DX,AX
  00e8:0896  MOV word ptr [0x50],DX
  00e8:089a  LES BX,[0x42]
  00e8:089e  PUSH ES
  00e8:089f  LES SI,[BP + 0xe]
  00e8:08a2  MOV SI,word ptr ES:[SI]
  00e8:08a5  POP ES
  00e8:08a6  LEA DI,[BX + SI]
  00e8:08a8  MOV SI,0x267
  00e8:08ab  MOV CX,word ptr [0x50]
  00e8:08af  CLD
  00e8:08b0  MOVSB.REP ES:DI,SI
  00e8:08b2  LES BX,[BP + 0xe]
  00e8:08b5  MOV AX,[0x50]
  00e8:08b8  ADD word ptr ES:[BX],AX
  00e8:08bb  INC word ptr [0x46]
  00e8:08bf  JMP 0x00e8:07a6
  00e8:08c2  MOV AX,0x2
  00e8:08c5  POP BP
  00e8:08c6  POP DS
  00e8:08c7  RETF 0x16

OFORMT_08ca:
  00e8:08ca  PUSH DS
  00e8:08cb  MOV DS,word ptr CS:[0x0]
  00e8:08d0  PUSH BP
  00e8:08d1  MOV BP,SP
  00e8:08d3  LES BX,[BP + 0x10]
  00e8:08d6  PUSH ES
  00e8:08d7  PUSH BX
  00e8:08d8  PUSH word ptr [BP + 0xe]
  00e8:08db  MOV AX,0x60
  00e8:08de  PUSH DS
  00e8:08df  PUSH AX
  00e8:08e0  MOV AX,0x1fe
  00e8:08e3  PUSH AX
  00e8:08e4  MOV AX,0x54
  00e8:08e7  PUSH DS
  00e8:08e8  PUSH AX
  00e8:08e9  PUSH word ptr [BP + 0xc]
  00e8:08ec  LES BX,[BP + 0x8]
  00e8:08ef  PUSH ES
  00e8:08f0  PUSH BX
  00e8:08f1  CALLF 0x00e8:077e
  00e8:08f6  MOV [0x58],AX
  00e8:08f9  LES BX,[BP + 0x14]
  00e8:08fc  PUSH ES
  00e8:08fd  PUSH BX
  00e8:08fe  MOV AX,0x60
  00e8:0901  PUSH DS
  00e8:0902  PUSH AX
  00e8:0903  PUSH word ptr [0x54]
  00e8:0907  MOV AL,0x0
  00e8:0909  PUSH AX
  00e8:090a  CALL 0x00e8:0083
  00e8:090d  MOV [0x56],AX
  00e8:0910  CMP word ptr [0x58],-0x1
  00e8:0915  JLE 0x00e8:091a
  00e8:0917  MOV [0x58],AX
  00e8:091a  MOV AX,[0x58]
  00e8:091d  POP BP
  00e8:091e  POP DS
  00e8:091f  RETF 0x10

OFORMT_0922:
  00e8:0922  PUSH DS
  00e8:0923  MOV DS,word ptr CS:[0x0]
  00e8:0928  PUSH BP
  00e8:0929  MOV BP,SP
  00e8:092b  LES BX,[BP + 0x10]
  00e8:092e  PUSH ES
  00e8:092f  PUSH BX
  00e8:0930  PUSH word ptr [BP + 0xe]
  00e8:0933  MOV AX,0x60
  00e8:0936  PUSH DS
  00e8:0937  PUSH AX
  00e8:0938  MOV AX,0x1fe
  00e8:093b  PUSH AX
  00e8:093c  MOV AX,0x5a
  00e8:093f  PUSH DS
  00e8:0940  PUSH AX
  00e8:0941  PUSH word ptr [BP + 0xc]
  00e8:0944  LES BX,[BP + 0x8]
  00e8:0947  PUSH ES
  00e8:0948  PUSH BX
  00e8:0949  CALLF 0x00e8:077e
  00e8:094e  MOV [0x5e],AX
  00e8:0951  LES BX,[BP + 0x14]
  00e8:0954  PUSH ES
  00e8:0955  PUSH BX
  00e8:0956  MOV AX,0x60
  00e8:0959  PUSH DS
  00e8:095a  PUSH AX
  00e8:095b  PUSH word ptr [0x5a]
  00e8:095f  MOV AL,0xff
  00e8:0961  PUSH AX
  00e8:0962  CALL 0x00e8:0083
  00e8:0965  MOV [0x5c],AX
  00e8:0968  CMP word ptr [0x5e],-0x1
  00e8:096d  JLE 0x00e8:0972
  00e8:096f  MOV [0x5e],AX
  00e8:0972  MOV AX,[0x5e]
  00e8:0975  POP BP
  00e8:0976  POP DS
  00e8:0977  RETF 0x10
