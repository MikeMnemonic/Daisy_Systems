
FUN_00c3_0002:
  00c3:0002  PUSH BP
  00c3:0003  MOV BP,SP
  00c3:0005  SUB SP,0x20
  00c3:0008  CMP word ptr [BP + 0x6],0x3fff
  00c3:000d  JBE 0x00c3:0014
  00c3:000f  MOV AX,0xfefe
  00c3:0012  JMP 0x00c3:008b
  00c3:0014  LES BX,[BP + 0x8]
  00c3:0017  PUSH word ptr ES:[BX + 0x10]
  00c3:001b  PUSH word ptr [BP + 0x6]
  00c3:001e  CALLF 0x01e2:0240
  00c3:0023  MOV word ptr [BP + -0x18],AX
  00c3:0026  MOV CX,word ptr [BP + 0x6]
  00c3:0029  SUB CX,AX
  00c3:002b  MOV word ptr [BP + -0x16],CX
  00c3:002e  MOV AX,word ptr [BP + 0x6]
  00c3:0031  OR AX,AX
  00c3:0033  JNZ 0x00c3:0038
  00c3:0035  JMP 0x00c3:00c4
  00c3:0038  LEA CX,[BP + -0x4]
  00c3:003b  PUSH SS
  00c3:003c  PUSH CX
  00c3:003d  MOV DX,0x0
  00c3:0040  PUSH DX
  00c3:0041  PUSH AX
  00c3:0042  MOV AX,0x0
  00c3:0045  PUSH AX
  00c3:0046  CALLF 0x01fa:0087
  00c3:004b  CMP AX,-0x1
  00c3:004e  JLE 0x00c3:0088
  00c3:0050  LEA AX,[BP + -0x8]
  00c3:0053  PUSH SS
  00c3:0054  PUSH AX
  00c3:0055  MOV AX,word ptr [BP + 0x6]
  00c3:0058  MOV DX,0x0
  00c3:005b  PUSH DX
  00c3:005c  PUSH AX
  00c3:005d  MOV AX,0x0
  00c3:0060  PUSH AX
  00c3:0061  CALLF 0x01fa:0087
  00c3:0066  CMP AX,-0x1
  00c3:0069  JLE 0x00c3:0088
  00c3:006b  LEA AX,[BP + -0xc]
  00c3:006e  PUSH SS
  00c3:006f  PUSH AX
  00c3:0070  MOV AX,word ptr [BP + 0x6]
  00c3:0073  SHL AX,0x1
  00c3:0075  MOV DX,0x0
  00c3:0078  PUSH DX
  00c3:0079  PUSH AX
  00c3:007a  MOV AX,0x0
  00c3:007d  PUSH AX
  00c3:007e  CALLF 0x01fa:0087
  00c3:0083  CMP AX,-0x1
  00c3:0086  JG 0x00c3:008e
  00c3:0088  MOV AX,0xfef7
  00c3:008b  JMP 0x00c3:024c
  00c3:008e  LES BX,[BP + -0x4]
  00c3:0091  MOV SI,word ptr [BP + -0x18]
  00c3:0094  LEA DI,[BX + SI]
  00c3:0096  MOV AL,0xff
  00c3:0098  MOV CX,word ptr [BP + -0x16]
  00c3:009b  CLD
  00c3:009c  STOSB.REP ES:DI
  00c3:009e  LES BX,[BP + -0x8]
  00c3:00a1  MOV SI,word ptr [BP + -0x18]
  00c3:00a4  LEA DI,[BX + SI]
  00c3:00a6  MOV AL,0x0
  00c3:00a8  MOV CX,word ptr [BP + -0x16]
  00c3:00ab  CLD
  00c3:00ac  STOSB.REP ES:DI
  00c3:00ae  MOV SI,word ptr [BP + -0x18]
  00c3:00b1  SHL SI,0x1
  00c3:00b3  MOV CX,word ptr [BP + -0x16]
  00c3:00b6  SHL CX,0x1
  00c3:00b8  LES BX,[BP + -0xc]
  00c3:00bb  LEA DI,[BX + SI]
  00c3:00bd  MOV AL,0x0
  00c3:00bf  CLD
  00c3:00c0  STOSB.REP ES:DI
  00c3:00c2  JMP 0x00c3:00db
  00c3:00c4  MOV AX,0x0
  00c3:00c7  MOV DX,AX
  00c3:00c9  MOV word ptr [BP + -0x4],AX
  00c3:00cc  MOV word ptr [BP + -0x2],DX
  00c3:00cf  MOV word ptr [BP + -0x8],AX
  00c3:00d2  MOV word ptr [BP + -0x6],DX
  00c3:00d5  MOV word ptr [BP + -0xc],AX
  00c3:00d8  MOV word ptr [BP + -0xa],DX
  00c3:00db  CMP word ptr [BP + 0x6],0x0
  00c3:00df  JNZ 0x00c3:00e8
  00c3:00e1  MOV word ptr [BP + -0x1e],0x0
  00c3:00e6  JMP 0x00c3:012c
  00c3:00e8  LES BX,[BP + 0x8]
  00c3:00eb  MOV AX,word ptr ES:[BX + 0x14]
  00c3:00ef  MOV word ptr [BP + -0x1e],AX
  00c3:00f2  MOV AX,word ptr ES:[BX + 0x10]
  00c3:00f6  CMP AX,word ptr [BP + 0x6]
  00c3:00f9  JBE 0x00c3:012c
  00c3:00fb  LES AX,ES:[BX + 0x4]
  00c3:00ff  MOV word ptr [BP + -0x14],AX
  00c3:0102  MOV word ptr [BP + -0x12],ES
  00c3:0105  MOV AX,word ptr [BP + -0x18]
  00c3:0108  MOV word ptr [BP + -0x1c],AX
  00c3:010b  LES BX,[BP + 0x8]
  00c3:010e  MOV AX,word ptr [BP + -0x1c]
  00c3:0111  CMP word ptr ES:[BX + 0x10],AX
  00c3:0115  JC 0x00c3:012c
  00c3:0117  LES BX,[BP + -0x14]
  00c3:011a  MOV SI,AX
  00c3:011c  MOV AL,byte ptr ES:[BX + SI]
  00c3:011f  CMP AL,byte ptr [BP + 0x4]
  00c3:0122  JNZ 0x00c3:0127
  00c3:0124  DEC word ptr [BP + -0x1e]
  00c3:0127  INC word ptr [BP + -0x1c]
  00c3:012a  JNZ 0x00c3:010b
  00c3:012c  LES BX,[BP + 0x8]
  00c3:012f  CMP word ptr ES:[BX + 0x10],0x0
  00c3:0134  JZ 0x00c3:0180
  00c3:0136  CMP word ptr [BP + 0x6],0x0
  00c3:013a  JZ 0x00c3:0180
  00c3:013c  LES SI,ES:[BX + 0x4]
  00c3:0140  PUSH ES
  00c3:0141  LES DI,[BP + -0x4]
  00c3:0144  MOV CX,word ptr [BP + -0x18]
  00c3:0147  PUSH DS
  00c3:0148  MOV DS,word ptr [BP + -0x22]
  00c3:014b  CLD
  00c3:014c  MOVSB.REP ES:DI,SI
  00c3:014e  POP DS
  00c3:014f  POP CX
  00c3:0150  LES BX,[BP + 0x8]
  00c3:0153  LES SI,ES:[BX + 0x8]
  00c3:0157  PUSH ES
  00c3:0158  LES DI,[BP + -0x8]
  00c3:015b  MOV CX,word ptr [BP + -0x18]
  00c3:015e  PUSH DS
  00c3:015f  MOV DS,word ptr [BP + -0x22]
  00c3:0162  CLD
  00c3:0163  MOVSB.REP ES:DI,SI
  00c3:0165  POP DS
  00c3:0166  POP CX
  00c3:0167  MOV CX,word ptr [BP + -0x18]
  00c3:016a  SHL CX,0x1
  00c3:016c  LES BX,[BP + 0x8]
  00c3:016f  LES SI,ES:[BX + 0xc]
  00c3:0173  PUSH ES
  00c3:0174  LES DI,[BP + -0xc]
  00c3:0177  PUSH DS
  00c3:0178  MOV DS,word ptr [BP + -0x22]
  00c3:017b  CLD
  00c3:017c  MOVSB.REP ES:DI,SI
  00c3:017e  POP DS
  00c3:017f  POP CX
  00c3:0180  LES BX,[BP + 0x8]
  00c3:0183  LES AX,ES:[BX + 0x4]
  00c3:0187  MOV DI,ES
  00c3:0189  OR DI,AX
  00c3:018b  JZ 0x00c3:01a9
  00c3:018d  PUSH ES
  00c3:018e  PUSH AX
  00c3:018f  CALLF 0x01fa:0090
  00c3:0194  CMP AX,-0x1
  00c3:0197  JLE 0x00c3:01eb
  00c3:0199  MOV AX,0x0
  00c3:019c  MOV DX,AX
  00c3:019e  LES BX,[BP + 0x8]
  00c3:01a1  MOV word ptr ES:[BX + 0x4],AX
  00c3:01a5  MOV word ptr ES:[BX + 0x6],DX
  00c3:01a9  LES BX,[BP + 0x8]
  00c3:01ac  LES AX,ES:[BX + 0x8]
  00c3:01b0  MOV DI,ES
  00c3:01b2  OR DI,AX
  00c3:01b4  JZ 0x00c3:01d2
  00c3:01b6  PUSH ES
  00c3:01b7  PUSH AX
  00c3:01b8  CALLF 0x01fa:0090
  00c3:01bd  CMP AX,-0x1
  00c3:01c0  JLE 0x00c3:01eb
  00c3:01c2  MOV AX,0x0
  00c3:01c5  MOV DX,AX
  00c3:01c7  LES BX,[BP + 0x8]
  00c3:01ca  MOV word ptr ES:[BX + 0x8],AX
  00c3:01ce  MOV word ptr ES:[BX + 0xa],DX
  00c3:01d2  LES BX,[BP + 0x8]
  00c3:01d5  LES AX,ES:[BX + 0xc]
  00c3:01d9  MOV DI,ES
  00c3:01db  OR DI,AX
  00c3:01dd  JZ 0x00c3:0200
  00c3:01df  PUSH ES
  00c3:01e0  PUSH AX
  00c3:01e1  CALLF 0x01fa:0090
  00c3:01e6  CMP AX,-0x1
  00c3:01e9  JG 0x00c3:01f0
  00c3:01eb  MOV AX,0xfef6
  00c3:01ee  JMP 0x00c3:024c
  00c3:01f0  MOV AX,0x0
  00c3:01f3  MOV DX,AX
  00c3:01f5  LES BX,[BP + 0x8]
  00c3:01f8  MOV word ptr ES:[BX + 0xc],AX
  00c3:01fc  MOV word ptr ES:[BX + 0xe],DX
  00c3:0200  MOV AX,word ptr [BP + -0x18]
  00c3:0203  LES BX,[BP + 0x8]
  00c3:0206  MOV word ptr ES:[BX + 0x10],AX
  00c3:020a  MOV AX,word ptr [BP + 0x6]
  00c3:020d  MOV word ptr ES:[BX + 0x12],AX
  00c3:0211  PUSH ES
  00c3:0212  LES AX,[BP + -0x4]
  00c3:0215  PUSH ES
  00c3:0216  MOV ES,word ptr [BP + -0x22]
  00c3:0219  MOV word ptr ES:[BX + 0x4],AX
  00c3:021d  POP DX
  00c3:021e  MOV word ptr ES:[BX + 0x6],DX
  00c3:0222  LES AX,[BP + -0x8]
  00c3:0225  PUSH ES
  00c3:0226  MOV ES,word ptr [BP + -0x22]
  00c3:0229  MOV word ptr ES:[BX + 0x8],AX
  00c3:022d  POP DX
  00c3:022e  MOV word ptr ES:[BX + 0xa],DX
  00c3:0232  LES AX,[BP + -0xc]
  00c3:0235  PUSH ES
  00c3:0236  MOV ES,word ptr [BP + -0x22]
  00c3:0239  MOV word ptr ES:[BX + 0xc],AX
  00c3:023d  POP DX
  00c3:023e  MOV word ptr ES:[BX + 0xe],DX
  00c3:0242  MOV AX,word ptr [BP + -0x1e]
  00c3:0245  MOV word ptr ES:[BX + 0x14],AX
  00c3:0249  MOV AX,0x2
  00c3:024c  MOV SP,BP
  00c3:024e  POP BP
  00c3:024f  RET 0x8

DSHTAB_28_MAR_84_0252:
  00c3:0252  PUSH DS
  00c3:0253  MOV DS,word ptr CS:[0x0]
  00c3:0258  PUSH BP
  00c3:0259  MOV BP,SP
  00c3:025b  PUSH CX
  00c3:025c  LES BX,[BP + 0xc]
  00c3:025f  LEA AX,[BX + 0x4f]
  00c3:0262  PUSH ES
  00c3:0263  PUSH AX
  00c3:0264  PUSH word ptr [BP + 0xa]
  00c3:0267  PUSH word ptr [BP + 0x8]
  00c3:026a  CALL 0x00c3:0002
  00c3:026d  MOV word ptr [BP + -0x2],AX
  00c3:0270  MOV SP,BP
  00c3:0272  POP BP
  00c3:0273  POP DS
  00c3:0274  RETF 0x8

DSHTAB_28_MAR_84_0277:
  00c3:0277  PUSH DS
  00c3:0278  MOV DS,word ptr CS:[0x0]
  00c3:027d  PUSH BP
  00c3:027e  MOV BP,SP
  00c3:0280  SUB SP,0xa
  00c3:0283  LES BX,[BP + 0xc]
  00c3:0286  PUSH word ptr ES:[BX + 0x75]
  00c3:028a  PUSH word ptr [BP + 0xa]
  00c3:028d  CALLF 0x01e2:0240
  00c3:0292  MOV word ptr [BP + -0x6],AX
  00c3:0295  MOV CX,word ptr [BP + 0xa]
  00c3:0298  SUB CX,AX
  00c3:029a  MOV word ptr [BP + -0x8],CX
  00c3:029d  MOV AX,word ptr [BP + 0xa]
  00c3:02a0  OR AX,AX
  00c3:02a2  JZ 0x00c3:02df
  00c3:02a4  LEA CX,[BP + -0x4]
  00c3:02a7  PUSH SS
  00c3:02a8  PUSH CX
  00c3:02a9  SHL AX,0x1
  00c3:02ab  SHL AX,0x1
  00c3:02ad  MOV DX,0x0
  00c3:02b0  PUSH DX
  00c3:02b1  PUSH AX
  00c3:02b2  MOV AX,0x0
  00c3:02b5  PUSH AX
  00c3:02b6  CALLF 0x01fa:0087
  00c3:02bb  CMP AX,-0x1
  00c3:02be  JG 0x00c3:02c5
  00c3:02c0  MOV AX,0xfef7
  00c3:02c3  JMP 0x00c3:032e
  00c3:02c5  MOV SI,word ptr [BP + -0x6]
  00c3:02c8  SHL SI,0x1
  00c3:02ca  SHL SI,0x1
  00c3:02cc  MOV CX,word ptr [BP + -0x8]
  00c3:02cf  SHL CX,0x1
  00c3:02d1  SHL CX,0x1
  00c3:02d3  LES BX,[BP + -0x4]
  00c3:02d6  LEA DI,[BX + SI]
  00c3:02d8  MOV AL,0x0
  00c3:02da  CLD
  00c3:02db  STOSB.REP ES:DI
  00c3:02dd  JMP 0x00c3:02ea
  00c3:02df  MOV AX,0x0
  00c3:02e2  MOV DX,AX
  00c3:02e4  MOV word ptr [BP + -0x4],AX
  00c3:02e7  MOV word ptr [BP + -0x2],DX
  00c3:02ea  LES BX,[BP + 0xc]
  00c3:02ed  CMP word ptr ES:[BX + 0x75],0x0
  00c3:02f2  JZ 0x00c3:0312
  00c3:02f4  CMP word ptr [BP + 0xa],0x0
  00c3:02f8  JZ 0x00c3:0312
  00c3:02fa  MOV CX,word ptr [BP + -0x6]
  00c3:02fd  SHL CX,0x1
  00c3:02ff  SHL CX,0x1
  00c3:0301  LES SI,ES:[BX + 0x65]
  00c3:0305  PUSH ES
  00c3:0306  LES DI,[BP + -0x4]
  00c3:0309  PUSH DS
  00c3:030a  MOV DS,word ptr [BP + -0xc]
  00c3:030d  CLD
  00c3:030e  MOVSB.REP ES:DI,SI
  00c3:0310  POP DS
  00c3:0311  POP CX
  00c3:0312  LES BX,[BP + 0xc]
  00c3:0315  LES AX,ES:[BX + 0x65]
  00c3:0319  MOV DI,ES
  00c3:031b  OR DI,AX
  00c3:031d  JZ 0x00c3:0330
  00c3:031f  PUSH ES
  00c3:0320  PUSH AX
  00c3:0321  CALLF 0x01fa:0090
  00c3:0326  CMP AX,-0x1
  00c3:0329  JG 0x00c3:0330
  00c3:032b  MOV AX,0xfef6
  00c3:032e  JMP 0x00c3:0351
  00c3:0330  LES AX,[BP + -0x4]
  00c3:0333  PUSH ES
  00c3:0334  LES BX,[BP + 0xc]
  00c3:0337  MOV word ptr ES:[BX + 0x65],AX
  00c3:033b  POP DX
  00c3:033c  MOV word ptr ES:[BX + 0x67],DX
  00c3:0340  LEA AX,[BX + 0x65]
  00c3:0343  PUSH ES
  00c3:0344  PUSH AX
  00c3:0345  PUSH word ptr [BP + 0xa]
  00c3:0348  PUSH word ptr [BP + 0x8]
  00c3:034b  CALL 0x00c3:0002
  00c3:034e  MOV word ptr [BP + -0xa],AX
  00c3:0351  MOV SP,BP
  00c3:0353  POP BP
  00c3:0354  POP DS
  00c3:0355  RETF 0x8

DSHTAB_28_MAR_84_0358:
  00c3:0358  PUSH DS
  00c3:0359  MOV DS,word ptr CS:[0x0]
  00c3:035e  PUSH BP
  00c3:035f  MOV BP,SP
  00c3:0361  SUB SP,0x12
  00c3:0364  LES AX,[BP + 0xa]
  00c3:0367  PUSH ES
  00c3:0368  LES BX,[BP + 0x10]
  00c3:036b  MOV word ptr ES:[BX + 0x4f],AX
  00c3:036f  POP DX
  00c3:0370  MOV word ptr ES:[BX + 0x51],DX
  00c3:0374  LEA AX,[BX + 0x4f]
  00c3:0377  PUSH ES
  00c3:0378  PUSH AX
  00c3:0379  PUSH word ptr [BP + 0xe]
  00c3:037c  PUSH word ptr [BP + 0x8]
  00c3:037f  CALL 0x00c3:0002
  00c3:0382  MOV word ptr [BP + -0x12],AX
  00c3:0385  CMP AX,-0x1
  00c3:0388  JG 0x00c3:038d
  00c3:038a  JMP 0x00c3:0444
  00c3:038d  LES BX,[BP + 0x10]
  00c3:0390  MOV AX,word ptr ES:[BX + 0x5f]
  00c3:0394  MOV word ptr [BP + -0x4],AX
  00c3:0397  MOV CX,word ptr [BP + 0xe]
  00c3:039a  MOV word ptr ES:[BX + 0x5f],CX
  00c3:039e  CMP CX,AX
  00c3:03a0  JA 0x00c3:03a5
  00c3:03a2  JMP 0x00c3:0441
  00c3:03a5  MOV CX,word ptr [BP + 0xe]
  00c3:03a8  MOV AX,word ptr [BP + -0x4]
  00c3:03ab  SUB CX,AX
  00c3:03ad  MOV word ptr [BP + -0x6],CX
  00c3:03b0  LES BX,[BP + 0x10]
  00c3:03b3  LES DX,ES:[BX + 0x5b]
  00c3:03b7  MOV word ptr [BP + -0x10],DX
  00c3:03ba  MOV word ptr [BP + -0xe],ES
  00c3:03bd  LES BX,[BP + 0x10]
  00c3:03c0  PUSH ES
  00c3:03c1  PUSH BX
  00c3:03c2  SHL AX,0x1
  00c3:03c4  SHL AX,0x1
  00c3:03c6  MOV SI,AX
  00c3:03c8  LES BX,[BP + 0xa]
  00c3:03cb  LEA AX,[BX + SI]
  00c3:03cd  PUSH ES
  00c3:03ce  PUSH AX
  00c3:03cf  PUSH CX
  00c3:03d0  MOV SI,word ptr [BP + -0x4]
  00c3:03d3  SHL SI,0x1
  00c3:03d5  LES BX,[BP + -0x10]
  00c3:03d8  LEA AX,[BX + SI]
  00c3:03da  PUSH ES
  00c3:03db  PUSH AX
  00c3:03dc  CALLF 0x00c5:0435
  00c3:03e1  LES BX,[BP + 0x10]
  00c3:03e4  LES BX,ES:[BX + 0x53]
  00c3:03e8  MOV word ptr [BP + -0xc],BX
  00c3:03eb  MOV word ptr [BP + -0xa],ES
  00c3:03ee  MOV SI,word ptr [BP + -0x4]
  00c3:03f1  LEA DI,[BX + SI]
  00c3:03f3  MOV AL,byte ptr [BP + 0x8]
  00c3:03f6  MOV CX,word ptr [BP + -0x6]
  00c3:03f9  CLD
  00c3:03fa  STOSB.REP ES:DI
  00c3:03fc  MOV AX,word ptr [BP + -0x6]
  00c3:03ff  MOV word ptr [BP + -0x2],AX
  00c3:0402  MOV AX,word ptr [BP + -0x4]
  00c3:0405  MOV word ptr [BP + -0x8],AX
  00c3:0408  MOV AX,word ptr [BP + 0xe]
  00c3:040b  DEC AX
  00c3:040c  MOV CX,word ptr [BP + -0x8]
  00c3:040f  CMP AX,CX
  00c3:0411  JC 0x00c3:0437
  00c3:0413  SHL CX,0x1
  00c3:0415  SHL CX,0x1
  00c3:0417  MOV SI,CX
  00c3:0419  LES BX,[BP + 0xa]
  00c3:041c  MOV AX,word ptr ES:[BX + SI + 0x2]
  00c3:0420  OR AX,word ptr ES:[BX + SI]
  00c3:0423  JNZ 0x00c3:0432
  00c3:0425  LES BX,[BP + -0xc]
  00c3:0428  MOV SI,word ptr [BP + -0x8]
  00c3:042b  MOV byte ptr ES:[BX + SI],0xff
  00c3:042f  DEC word ptr [BP + -0x2]
  00c3:0432  INC word ptr [BP + -0x8]
  00c3:0435  JNZ 0x00c3:0408
  00c3:0437  LES BX,[BP + 0x10]
  00c3:043a  MOV AX,word ptr [BP + -0x2]
  00c3:043d  ADD word ptr ES:[BX + 0x63],AX
  00c3:0441  MOV AX,0x2
  00c3:0444  MOV SP,BP
  00c3:0446  POP BP
  00c3:0447  POP DS
  00c3:0448  RETF 0xc

FUN_00c3_044b:
  00c3:044b  PUSH BP
  00c3:044c  MOV BP,SP
  00c3:044e  SUB SP,0xe
  00c3:0451  MOV AX,word ptr [BP + 0xa]
  00c3:0454  OR AX,AX
  00c3:0456  JZ 0x00c3:0481
  00c3:0458  CMP AX,0x3fff
  00c3:045b  JBE 0x00c3:0460
  00c3:045d  JMP 0x00c3:04fa
  00c3:0460  MOV AX,word ptr [BP + 0xa]
  00c3:0463  SHL AX,0x1
  00c3:0465  MOV word ptr [BP + -0x8],AX
  00c3:0468  MOV word ptr [BP + -0xe],AX
  00c3:046b  MOV AX,word ptr [BP + 0xe]
  00c3:046e  MOV word ptr [BP + -0x2],AX
  00c3:0471  MOV AX,word ptr [BP + 0xc]
  00c3:0474  MOV word ptr [BP + -0x4],AX
  00c3:0477  MOV word ptr [BP + -0xa],0x0
  00c3:047c  MOV AX,word ptr [BP + -0xe]
  00c3:047f  OR AX,AX
  00c3:0481  JZ 0x00c3:04fa
  00c3:0483  MOV SI,word ptr [BP + -0xa]
  00c3:0486  SHL SI,0x1
  00c3:0488  LES BX,[BP + 0x10]
  00c3:048b  LEA DI,[BX + SI]
  00c3:048d  MOV CX,AX
  00c3:048f  MOV AX,word ptr [BP + -0x4]
  00c3:0492  CLD
  00c3:0493  MOV DX,CX
  00c3:0495  JCXZ 0x00c3:049d
  00c3:0497  SCASW.REPNE ES:DI
  00c3:0499  JNZ 0x00c3:0493
  00c3:049b  SUB DX,CX
  00c3:049d  DEC DX
  00c3:049e  MOV word ptr [BP + -0xc],DX
  00c3:04a1  MOV AX,0xffff
  00c3:04a4  CMP DX,AX
  00c3:04a6  JZ 0x00c3:04fd
  00c3:04a8  MOV AX,word ptr [BP + -0xc]
  00c3:04ab  TEST AX,0x1
  00c3:04ae  JNZ 0x00c3:04e5
  00c3:04b0  ADD AX,word ptr [BP + -0xa]
  00c3:04b3  MOV word ptr [BP + -0x6],AX
  00c3:04b6  SHL AX,0x1
  00c3:04b8  LES BX,[BP + 0x10]
  00c3:04bb  MOV SI,AX
  00c3:04bd  MOV AX,word ptr ES:[BX + SI + 0x2]
  00c3:04c1  CMP AX,word ptr [BP + -0x2]
  00c3:04c4  JNZ 0x00c3:04dd
  00c3:04c6  MOV AX,word ptr [BP + -0x6]
  00c3:04c9  MOV CX,0x2
  00c3:04cc  XOR DX,DX
  00c3:04ce  DIV CX
  00c3:04d0  LES BX,[BP + 0x6]
  00c3:04d3  MOV SI,AX
  00c3:04d5  MOV DL,byte ptr ES:[BX + SI]
  00c3:04d8  CMP DL,byte ptr [BP + 0x4]
  00c3:04db  JZ 0x00c3:04fd
  00c3:04dd  MOV AX,word ptr [BP + -0x6]
  00c3:04e0  ADD AX,0x2
  00c3:04e3  JMP 0x00c3:04ec
  00c3:04e5  MOV AX,word ptr [BP + -0xa]
  00c3:04e8  ADD AX,word ptr [BP + -0xc]
  00c3:04eb  INC AX
  00c3:04ec  MOV word ptr [BP + -0xa],AX
  00c3:04ef  MOV AX,word ptr [BP + -0x8]
  00c3:04f2  SUB AX,word ptr [BP + -0xa]
  00c3:04f5  MOV word ptr [BP + -0xe],AX
  00c3:04f8  JMP 0x00c3:047c
  00c3:04fa  MOV AX,0xffff
  00c3:04fd  MOV SP,BP
  00c3:04ff  POP BP
  00c3:0500  RET 0x10

FUN_00c3_0503:
  00c3:0503  PUSH BP
  00c3:0504  MOV BP,SP
  00c3:0506  SUB SP,0xa
  00c3:0509  LES BX,[BP + 0xe]
  00c3:050c  LES AX,ES:[BX]
  00c3:050f  MOV word ptr [BP + -0x4],AX
  00c3:0512  MOV word ptr [BP + -0x2],ES
  00c3:0515  LES BX,[BP + 0xe]
  00c3:0518  LES AX,ES:[BX + 0x4]
  00c3:051c  MOV word ptr [BP + -0x8],AX
  00c3:051f  MOV word ptr [BP + -0x6],ES
  00c3:0522  LES BX,[BP + 0xe]
  00c3:0525  CMP word ptr ES:[BX + 0x10],0x0
  00c3:052a  JZ 0x00c3:053a
  00c3:052c  MOV AX,word ptr [BP + -0x2]
  00c3:052f  OR AX,word ptr [BP + -0x4]
  00c3:0532  JZ 0x00c3:053a
  00c3:0534  MOV AX,word ptr [BP + -0x6]
  00c3:0537  OR AX,word ptr [BP + -0x8]
  00c3:053a  JZ 0x00c3:05bb
  00c3:053c  LES BX,[BP + 0xe]
  00c3:053f  MOV AX,word ptr ES:[BX + 0x10]
  00c3:0543  LES BX,[BP + 0x6]
  00c3:0546  CMP AX,word ptr ES:[BX]
  00c3:0549  JA 0x00c3:0550
  00c3:054b  MOV word ptr ES:[BX],0x0
  00c3:0550  LES SI,[BP + 0x6]
  00c3:0553  MOV DI,word ptr ES:[SI]
  00c3:0556  SHL DI,0x1
  00c3:0558  SHL DI,0x1
  00c3:055a  LES BX,[BP + -0x4]
  00c3:055d  LEA AX,[BX + DI]
  00c3:055f  PUSH ES
  00c3:0560  PUSH AX
  00c3:0561  LES BX,[BP + 0xa]
  00c3:0564  PUSH ES
  00c3:0565  PUSH BX
  00c3:0566  LES BX,[BP + 0xe]
  00c3:0569  MOV AX,word ptr ES:[BX + 0x10]
  00c3:056d  LES BX,[BP + 0x6]
  00c3:0570  MOV CX,word ptr ES:[BX]
  00c3:0573  SUB AX,CX
  00c3:0575  PUSH AX
  00c3:0576  MOV SI,CX
  00c3:0578  LES BX,[BP + -0x8]
  00c3:057b  LEA AX,[BX + SI]
  00c3:057d  PUSH ES
  00c3:057e  PUSH AX
  00c3:057f  PUSH word ptr [BP + 0x4]
  00c3:0582  CALL 0x00c3:044b
  00c3:0585  MOV word ptr [BP + -0xa],AX
  00c3:0588  CMP AX,-0x1
  00c3:058b  JZ 0x00c3:0595
  00c3:058d  LES BX,[BP + 0x6]
  00c3:0590  ADD AX,word ptr ES:[BX]
  00c3:0593  JMP 0x00c3:05c0
  00c3:0595  LES BX,[BP + -0x4]
  00c3:0598  PUSH ES
  00c3:0599  PUSH BX
  00c3:059a  LES BX,[BP + 0xa]
  00c3:059d  PUSH ES
  00c3:059e  PUSH BX
  00c3:059f  LES BX,[BP + 0x6]
  00c3:05a2  MOV AX,word ptr ES:[BX]
  00c3:05a5  PUSH AX
  00c3:05a6  MOV SI,AX
  00c3:05a8  LES BX,[BP + -0x8]
  00c3:05ab  LEA AX,[BX + SI]
  00c3:05ad  PUSH ES
  00c3:05ae  PUSH AX
  00c3:05af  PUSH word ptr [BP + 0x4]
  00c3:05b2  CALL 0x00c3:044b
  00c3:05b5  MOV word ptr [BP + -0xa],AX
  00c3:05b8  CMP AX,-0x1
  00c3:05bb  JZ 0x00c3:05c5
  00c3:05bd  LES BX,[BP + 0x6]
  00c3:05c0  MOV word ptr ES:[BX],AX
  00c3:05c3  JMP 0x00c3:05c8
  00c3:05c5  MOV AX,0xffff
  00c3:05c8  MOV SP,BP
  00c3:05ca  POP BP
  00c3:05cb  RET 0xe

FUN_00c3_05ce:
  00c3:05ce  PUSH BP
  00c3:05cf  MOV BP,SP
  00c3:05d1  SUB SP,0x10
  00c3:05d4  MOV AX,word ptr [BP + 0xc]
  00c3:05d7  OR AX,word ptr [BP + 0xa]
  00c3:05da  JNZ 0x00c3:05df
  00c3:05dc  JMP 0x00c3:0707
  00c3:05df  LES BX,[BP + 0xe]
  00c3:05e2  MOV AX,word ptr ES:[BX + 0x75]
  00c3:05e6  CMP word ptr ES:[BX + 0x79],AX
  00c3:05ea  JNC 0x00c3:060c
  00c3:05ec  OR AX,AX
  00c3:05ee  JZ 0x00c3:060c
  00c3:05f0  LES DI,ES:[BX + 0x69]
  00c3:05f4  MOV CX,AX
  00c3:05f6  MOV AL,0xff
  00c3:05f8  CLD
  00c3:05f9  MOV DX,CX
  00c3:05fb  JCXZ 0x00c3:0603
  00c3:05fd  SCASB.REPNE ES:DI
  00c3:05ff  JNZ 0x00c3:05f9
  00c3:0601  SUB DX,CX
  00c3:0603  DEC DX
  00c3:0604  LES BX,[BP + 0x6]
  00c3:0607  MOV word ptr ES:[BX],DX
  00c3:060a  JMP 0x00c3:0614
  00c3:060c  LES BX,[BP + 0x6]
  00c3:060f  MOV word ptr ES:[BX],0xffff
  00c3:0614  LES BX,[BP + 0x6]
  00c3:0617  CMP word ptr ES:[BX],-0x1
  00c3:061b  JNZ 0x00c3:065a
  00c3:061d  LES BX,[BP + 0xe]
  00c3:0620  MOV AX,word ptr ES:[BX + 0x75]
  00c3:0624  CMP AX,word ptr ES:[BX + 0x77]
  00c3:0628  JNZ 0x00c3:0646
  00c3:062a  ADD AX,0x5
  00c3:062d  MOV word ptr [BP + -0x2],AX
  00c3:0630  PUSH ES
  00c3:0631  PUSH BX
  00c3:0632  PUSH AX
  00c3:0633  PUSH word ptr [BP + 0x4]
  00c3:0636  CALLF 0x00c3:0277
  00c3:063b  MOV word ptr [BP + -0x10],AX
  00c3:063e  CMP AX,-0x1
  00c3:0641  JG 0x00c3:0646
  00c3:0643  JMP 0x00c3:070a
  00c3:0646  LES BX,[BP + 0xe]
  00c3:0649  MOV AX,word ptr ES:[BX + 0x75]
  00c3:064d  LES SI,[BP + 0x6]
  00c3:0650  MOV word ptr ES:[SI],AX
  00c3:0653  LES BX,[BP + 0xe]
  00c3:0656  INC word ptr ES:[BX + 0x75]
  00c3:065a  LES BX,[BP + 0xe]
  00c3:065d  LES AX,ES:[BX + 0x65]
  00c3:0661  MOV word ptr [BP + -0x6],AX
  00c3:0664  MOV word ptr [BP + -0x4],ES
  00c3:0667  LES SI,[BP + 0x6]
  00c3:066a  MOV DI,word ptr ES:[SI]
  00c3:066d  PUSH DI
  00c3:066e  SHL DI,0x1
  00c3:0670  SHL DI,0x1
  00c3:0672  LES AX,[BP + 0xa]
  00c3:0675  PUSH ES
  00c3:0676  LES BX,[BP + -0x6]
  00c3:0679  MOV word ptr ES:[BX + DI],AX
  00c3:067c  POP DX
  00c3:067d  MOV word ptr ES:[BX + DI + 0x2],DX
  00c3:0681  LES BX,[BP + 0xe]
  00c3:0684  INC word ptr ES:[BX + 0x79]
  00c3:0688  LES CX,ES:[BX + 0x69]
  00c3:068c  MOV word ptr [BP + -0xa],CX
  00c3:068f  MOV word ptr [BP + -0x8],ES
  00c3:0692  MOV BX,CX
  00c3:0694  POP SI
  00c3:0695  MOV CL,byte ptr [BP + 0x4]
  00c3:0698  MOV byte ptr ES:[BX + SI],CL
  00c3:069b  LES BX,[BP + 0xe]
  00c3:069e  LES CX,ES:[BX + 0x71]
  00c3:06a2  MOV word ptr [BP + -0xe],CX
  00c3:06a5  MOV word ptr [BP + -0xc],ES
  00c3:06a8  MOV BX,AX
  00c3:06aa  MOV DX,ES
  00c3:06ac  CMP byte ptr ES:[BX],0x4
  00c3:06b0  JNZ 0x00c3:06de
  00c3:06b2  LES DI,[BP + 0xe]
  00c3:06b5  PUSH ES
  00c3:06b6  PUSH DI
  00c3:06b7  MOV DX,ES
  00c3:06b9  PUSH word ptr ES:[BX + 0x8]
  00c3:06bd  MOV DI,AX
  00c3:06bf  PUSH word ptr ES:[DI + 0xa]
  00c3:06c3  PUSH word ptr ES:[BX + 0xe]
  00c3:06c7  PUSH word ptr ES:[BX + 0xc]
  00c3:06cb  MOV AL,0x0
  00c3:06cd  PUSH AX
  00c3:06ce  SHL SI,0x1
  00c3:06d0  LES BX,[BP + -0xe]
  00c3:06d3  LEA AX,[BX + SI]
  00c3:06d5  PUSH ES
  00c3:06d6  PUSH AX
  00c3:06d7  CALLF 0x00c5:0365
  00c3:06dc  JMP 0x00c3:0707
  00c3:06de  LES BX,[BP + 0xa]
  00c3:06e1  CMP byte ptr ES:[BX],0x1
  00c3:06e5  JNZ 0x00c3:06f3
  00c3:06e7  LES SI,[BP + 0x6]
  00c3:06ea  MOV SI,word ptr ES:[SI]
  00c3:06ed  SHL SI,0x1
  00c3:06ef  MOV AL,0xff
  00c3:06f1  JMP 0x00c3:06fd
  00c3:06f3  LES SI,[BP + 0x6]
  00c3:06f6  MOV SI,word ptr ES:[SI]
  00c3:06f9  SHL SI,0x1
  00c3:06fb  MOV AL,0x0
  00c3:06fd  LES BX,[BP + -0xe]
  00c3:0700  MOV byte ptr ES:[BX + SI],AL
  00c3:0703  MOV byte ptr ES:[BX + SI + 0x1],AL
  00c3:0707  MOV AX,0x2
  00c3:070a  MOV SP,BP
  00c3:070c  POP BP
  00c3:070d  RET 0xe

DSHTAB_28_MAR_84_0710:
  00c3:0710  PUSH DS
  00c3:0711  MOV DS,word ptr CS:[0x0]
  00c3:0716  PUSH BP
  00c3:0717  MOV BP,SP
  00c3:0719  SUB SP,0x12
  00c3:071c  LES AX,[BP + 0xa]
  00c3:071f  MOV DI,ES
  00c3:0721  OR DI,AX
  00c3:0723  JZ 0x00c3:0732
  00c3:0725  MOV DI,AX
  00c3:0727  MOV AX,0xffff
  00c3:072a  MOV CX,word ptr [BP + 0x12]
  00c3:072d  CLD
  00c3:072e  STOSW.REP ES:DI
  00c3:0730  JMP 0x00c3:073b
  00c3:0732  LEA AX,[BP + -0x10]
  00c3:0735  MOV word ptr [BP + -0xe],AX
  00c3:0738  MOV word ptr [BP + -0xc],SS
  00c3:073b  LES BX,[BP + 0x14]
  00c3:073e  LEA AX,[BX + 0x65]
  00c3:0741  MOV word ptr [BP + -0x4],AX
  00c3:0744  MOV word ptr [BP + -0x2],ES
  00c3:0747  MOV AX,0x0
  00c3:074a  MOV word ptr [BP + -0x6],AX
  00c3:074d  MOV word ptr [BP + -0xa],AX
  00c3:0750  MOV AX,word ptr [BP + -0xa]
  00c3:0753  CMP word ptr [BP + 0x12],AX
  00c3:0756  JA 0x00c3:075b
  00c3:0758  JMP 0x00c3:07e4
  00c3:075b  SHL AX,0x1
  00c3:075d  SHL AX,0x1
  00c3:075f  LES BX,[BP + 0xe]
  00c3:0762  MOV SI,AX
  00c3:0764  LES CX,ES:[BX + SI]
  00c3:0767  MOV DI,ES
  00c3:0769  OR DI,CX
  00c3:076b  JZ 0x00c3:079e
  00c3:076d  LES BX,[BP + -0x4]
  00c3:0770  PUSH ES
  00c3:0771  PUSH BX
  00c3:0772  LES BX,[BP + 0xe]
  00c3:0775  LES BX,ES:[BX + SI]
  00c3:0778  PUSH ES
  00c3:0779  PUSH BX
  00c3:077a  LEA AX,[BP + -0x6]
  00c3:077d  PUSH SS
  00c3:077e  PUSH AX
  00c3:077f  PUSH word ptr [BP + 0x8]
  00c3:0782  CALL 0x00c3:0503
  00c3:0785  MOV word ptr [BP + -0x8],AX
  00c3:0788  CMP AX,-0x1
  00c3:078b  JZ 0x00c3:07a3
  00c3:078d  LES BX,[BP + 0xa]
  00c3:0790  MOV DI,ES
  00c3:0792  OR DI,BX
  00c3:0794  JZ 0x00c3:079e
  00c3:0796  MOV SI,word ptr [BP + -0xa]
  00c3:0799  SHL SI,0x1
  00c3:079b  MOV word ptr ES:[BX + SI],AX
  00c3:079e  INC word ptr [BP + -0xa]
  00c3:07a1  JMP 0x00c3:0750
  00c3:07a3  LES AX,[BP + 0xa]
  00c3:07a6  MOV DI,ES
  00c3:07a8  OR DI,AX
  00c3:07aa  JZ 0x00c3:07bb
  00c3:07ac  MOV SI,word ptr [BP + -0xa]
  00c3:07af  SHL SI,0x1
  00c3:07b1  MOV BX,AX
  00c3:07b3  LEA AX,[BX + SI]
  00c3:07b5  MOV word ptr [BP + -0xe],AX
  00c3:07b8  MOV word ptr [BP + -0xc],ES
  00c3:07bb  LES BX,[BP + 0x14]
  00c3:07be  PUSH ES
  00c3:07bf  PUSH BX
  00c3:07c0  MOV SI,word ptr [BP + -0xa]
  00c3:07c3  SHL SI,0x1
  00c3:07c5  SHL SI,0x1
  00c3:07c7  LES BX,[BP + 0xe]
  00c3:07ca  LES BX,ES:[BX + SI]
  00c3:07cd  PUSH ES
  00c3:07ce  PUSH BX
  00c3:07cf  LES BX,[BP + -0xe]
  00c3:07d2  PUSH ES
  00c3:07d3  PUSH BX
  00c3:07d4  PUSH word ptr [BP + 0x8]
  00c3:07d7  CALL 0x00c3:05ce
  00c3:07da  MOV word ptr [BP + -0x12],AX
  00c3:07dd  CMP AX,-0x1
  00c3:07e0  JG 0x00c3:079e
  00c3:07e2  JMP 0x00c3:07e7
  00c3:07e4  MOV AX,0x2
  00c3:07e7  MOV SP,BP
  00c3:07e9  POP BP
  00c3:07ea  POP DS
  00c3:07eb  RETF 0x10

DSHTAB_28_MAR_84_07ee:
  00c3:07ee  PUSH DS
  00c3:07ef  MOV DS,word ptr CS:[0x0]
  00c3:07f4  PUSH BP
  00c3:07f5  MOV BP,SP
  00c3:07f7  SUB SP,0x10
  00c3:07fa  LES AX,[BP + 0xa]
  00c3:07fd  MOV DI,ES
  00c3:07ff  OR DI,AX
  00c3:0801  JZ 0x00c3:080e
  00c3:0803  MOV DI,AX
  00c3:0805  MOV AX,0xffff
  00c3:0808  MOV CX,word ptr [BP + 0x12]
  00c3:080b  CLD
  00c3:080c  STOSW.REP ES:DI
  00c3:080e  LES BX,[BP + 0x14]
  00c3:0811  LEA AX,[BX + 0x65]
  00c3:0814  MOV word ptr [BP + -0x4],AX
  00c3:0817  MOV word ptr [BP + -0x2],ES
  00c3:081a  LES BX,[BP + 0x14]
  00c3:081d  LES AX,ES:[BX + 0x69]
  00c3:0821  MOV word ptr [BP + -0x8],AX
  00c3:0824  MOV word ptr [BP + -0x6],ES
  00c3:0827  MOV AX,0x0
  00c3:082a  MOV word ptr [BP + -0xa],AX
  00c3:082d  MOV word ptr [BP + -0xe],AX
  00c3:0830  MOV AX,word ptr [BP + -0xe]
  00c3:0833  CMP word ptr [BP + 0x12],AX
  00c3:0836  JBE 0x00c3:089b
  00c3:0838  LES BX,[BP + -0x4]
  00c3:083b  PUSH ES
  00c3:083c  PUSH BX
  00c3:083d  SHL AX,0x1
  00c3:083f  SHL AX,0x1
  00c3:0841  MOV SI,AX
  00c3:0843  LES BX,[BP + 0xe]
  00c3:0846  LES BX,ES:[BX + SI]
  00c3:0849  PUSH ES
  00c3:084a  PUSH BX
  00c3:084b  LEA AX,[BP + -0xa]
  00c3:084e  PUSH SS
  00c3:084f  PUSH AX
  00c3:0850  PUSH word ptr [BP + 0x8]
  00c3:0853  CALL 0x00c3:0503
  00c3:0856  MOV word ptr [BP + -0xc],AX
  00c3:0859  LES BX,[BP + -0x4]
  00c3:085c  CMP word ptr ES:[BX + 0x10],AX
  00c3:0860  JBE 0x00c3:0896
  00c3:0862  MOV SI,AX
  00c3:0864  LES BX,[BP + -0x8]
  00c3:0867  CMP byte ptr ES:[BX + SI],0xff
  00c3:086b  JZ 0x00c3:0896
  00c3:086d  LES BX,[BP + 0xa]
  00c3:0870  MOV DI,ES
  00c3:0872  OR DI,BX
  00c3:0874  JZ 0x00c3:087e
  00c3:0876  MOV DI,word ptr [BP + -0xe]
  00c3:0879  SHL DI,0x1
  00c3:087b  MOV word ptr ES:[BX + DI],AX
  00c3:087e  LES BX,[BP + -0x8]
  00c3:0881  MOV SI,word ptr [BP + -0xc]
  00c3:0884  MOV byte ptr ES:[BX + SI],0xff
  00c3:0888  LES BX,[BP + 0x14]
  00c3:088b  CMP word ptr ES:[BX + 0x79],0x0
  00c3:0890  JZ 0x00c3:0896
  00c3:0892  DEC word ptr ES:[BX + 0x79]
  00c3:0896  INC word ptr [BP + -0xe]
  00c3:0899  JMP 0x00c3:0830
  00c3:089b  LES BX,[BP + 0x14]
  00c3:089e  CMP word ptr ES:[BX + 0x79],0x0
  00c3:08a3  JNZ 0x00c3:08ab
  00c3:08a5  MOV word ptr ES:[BX + 0x75],0x0
  00c3:08ab  MOV AX,0x2
  00c3:08ae  MOV SP,BP
  00c3:08b0  POP BP
  00c3:08b1  POP DS
  00c3:08b2  RETF 0x10

DSHTAB_28_MAR_84_08b5:
  00c3:08b5  PUSH DS
  00c3:08b6  MOV DS,word ptr CS:[0x0]
  00c3:08bb  PUSH BP
  00c3:08bc  MOV BP,SP
  00c3:08be  SUB SP,0x1e
  00c3:08c1  LES AX,[BP + 0xe]
  00c3:08c4  MOV DI,ES
  00c3:08c6  OR DI,AX
  00c3:08c8  JZ 0x00c3:08d7
  00c3:08ca  MOV CX,word ptr [BP + 0x12]
  00c3:08cd  SHL CX,0x1
  00c3:08cf  MOV DI,AX
  00c3:08d1  MOV AX,0x0
  00c3:08d4  CLD
  00c3:08d5  STOSW.REP ES:DI
  00c3:08d7  LES BX,[BP + 0x14]
  00c3:08da  LES AX,ES:[BX + 0x4f]
  00c3:08de  MOV word ptr [BP + -0x4],AX
  00c3:08e1  MOV word ptr [BP + -0x2],ES
  00c3:08e4  LES BX,[BP + 0x14]
  00c3:08e7  LES AX,ES:[BX + 0x53]
  00c3:08eb  MOV word ptr [BP + -0x8],AX
  00c3:08ee  MOV word ptr [BP + -0x6],ES
  00c3:08f1  LES BX,[BP + 0x14]
  00c3:08f4  LES AX,ES:[BX + 0x5b]
  00c3:08f8  MOV word ptr [BP + -0xc],AX
  00c3:08fb  MOV word ptr [BP + -0xa],ES
  00c3:08fe  MOV AX,0x0
  00c3:0901  MOV word ptr [BP + -0x12],AX
  00c3:0904  MOV word ptr [BP + -0x16],AX
  00c3:0907  MOV AX,word ptr [BP + -0x16]
  00c3:090a  CMP word ptr [BP + 0x12],AX
  00c3:090d  JA 0x00c3:0912
  00c3:090f  JMP 0x00c3:09b5
  00c3:0912  SHL AX,0x1
  00c3:0914  LES BX,[BP + 0xa]
  00c3:0917  MOV SI,AX
  00c3:0919  MOV AX,word ptr ES:[BX + SI]
  00c3:091c  MOV word ptr [BP + -0x14],AX
  00c3:091f  LES BX,[BP + 0x14]
  00c3:0922  CMP word ptr ES:[BX + 0x61],AX
  00c3:0926  JA 0x00c3:092b
  00c3:0928  JMP 0x00c3:09af
  00c3:092b  PUSH word ptr ES:[BX + 0x5f]
  00c3:092f  INC AX
  00c3:0930  PUSH AX
  00c3:0931  CALLF 0x01e2:0259
  00c3:0936  LES BX,[BP + 0x14]
  00c3:0939  MOV word ptr ES:[BX + 0x5f],AX
  00c3:093d  MOV SI,word ptr [BP + -0x14]
  00c3:0940  SHL SI,0x1
  00c3:0942  SHL SI,0x1
  00c3:0944  LES BX,[BP + -0x4]
  00c3:0947  LES AX,ES:[BX + SI]
  00c3:094a  MOV word ptr [BP + -0x10],AX
  00c3:094d  MOV word ptr [BP + -0xe],ES
  00c3:0950  LES BX,[BP + 0xe]
  00c3:0953  MOV AX,ES
  00c3:0955  OR AX,BX
  00c3:0957  JZ 0x00c3:0971
  00c3:0959  MOV SI,word ptr [BP + -0x16]
  00c3:095c  SHL SI,0x1
  00c3:095e  SHL SI,0x1
  00c3:0960  PUSH ES
  00c3:0961  LES AX,[BP + -0x10]
  00c3:0964  PUSH ES
  00c3:0965  MOV ES,word ptr [BP + -0x20]
  00c3:0968  MOV word ptr ES:[BX + SI],AX
  00c3:096b  POP DX
  00c3:096c  MOV word ptr ES:[BX + SI + 0x2],DX
  00c3:0970  POP CX
  00c3:0971  LES BX,[BP + -0x8]
  00c3:0974  MOV SI,word ptr [BP + -0x14]
  00c3:0977  MOV AL,byte ptr [BP + 0x8]
  00c3:097a  CMP byte ptr ES:[BX + SI],AL
  00c3:097d  JZ 0x00c3:09af
  00c3:097f  MOV byte ptr ES:[BX + SI],AL
  00c3:0982  LES BX,[BP + 0x14]
  00c3:0985  INC word ptr ES:[BX + 0x63]
  00c3:0989  PUSH ES
  00c3:098a  PUSH BX
  00c3:098b  LES BX,[BP + -0x10]
  00c3:098e  PUSH word ptr ES:[BX + 0x8]
  00c3:0992  PUSH word ptr ES:[BX + 0xa]
  00c3:0996  PUSH word ptr ES:[BX + 0xe]
  00c3:099a  PUSH word ptr ES:[BX + 0xc]
  00c3:099e  MOV AL,0x0
  00c3:09a0  PUSH AX
  00c3:09a1  SHL SI,0x1
  00c3:09a3  LES BX,[BP + -0xc]
  00c3:09a6  LEA AX,[BX + SI]
  00c3:09a8  PUSH ES
  00c3:09a9  PUSH AX
  00c3:09aa  CALLF 0x00c5:0365
  00c3:09af  INC word ptr [BP + -0x16]
  00c3:09b2  JMP 0x00c3:0907
  00c3:09b5  MOV AX,0x2
  00c3:09b8  MOV SP,BP
  00c3:09ba  POP BP
  00c3:09bb  POP DS
  00c3:09bc  RETF 0x10

DSHTAB_28_MAR_84_09bf:
  00c3:09bf  PUSH DS
  00c3:09c0  MOV DS,word ptr CS:[0x0]
  00c3:09c5  PUSH BP
  00c3:09c6  MOV BP,SP
  00c3:09c8  SUB SP,0xc
  00c3:09cb  LES AX,[BP + 0xc]
  00c3:09ce  MOV DI,ES
  00c3:09d0  OR DI,AX
  00c3:09d2  JZ 0x00c3:09e1
  00c3:09d4  MOV CX,word ptr [BP + 0x10]
  00c3:09d7  SHL CX,0x1
  00c3:09d9  MOV DI,AX
  00c3:09db  MOV AX,0x0
  00c3:09de  CLD
  00c3:09df  STOSW.REP ES:DI
  00c3:09e1  LES BX,[BP + 0x12]
  00c3:09e4  LES AX,ES:[BX + 0x4f]
  00c3:09e8  MOV word ptr [BP + -0x4],AX
  00c3:09eb  MOV word ptr [BP + -0x2],ES
  00c3:09ee  LES BX,[BP + 0x12]
  00c3:09f1  LES AX,ES:[BX + 0x53]
  00c3:09f5  MOV word ptr [BP + -0x8],AX
  00c3:09f8  MOV word ptr [BP + -0x6],ES
  00c3:09fb  MOV word ptr [BP + -0xa],0x0
  00c3:0a00  MOV AX,word ptr [BP + -0xa]
  00c3:0a03  CMP word ptr [BP + 0x10],AX
  00c3:0a06  JBE 0x00c3:0a6f
  00c3:0a08  SHL AX,0x1
  00c3:0a0a  LES BX,[BP + 0x8]
  00c3:0a0d  MOV SI,AX
  00c3:0a0f  MOV AX,word ptr ES:[BX + SI]
  00c3:0a12  MOV word ptr [BP + -0xc],AX
  00c3:0a15  LES BX,[BP + 0x12]
  00c3:0a18  CMP word ptr ES:[BX + 0x5f],AX
  00c3:0a1c  JBE 0x00c3:0a6a
  00c3:0a1e  MOV SI,AX
  00c3:0a20  LES BX,[BP + -0x8]
  00c3:0a23  CMP byte ptr ES:[BX + SI],0xff
  00c3:0a27  JZ 0x00c3:0a6a
  00c3:0a29  LES BX,[BP + 0xc]
  00c3:0a2c  MOV DI,ES
  00c3:0a2e  OR DI,BX
  00c3:0a30  JZ 0x00c3:0a52
  00c3:0a32  SHL SI,0x1
  00c3:0a34  SHL SI,0x1
  00c3:0a36  MOV DI,word ptr [BP + -0xa]
  00c3:0a39  SHL DI,0x1
  00c3:0a3b  SHL DI,0x1
  00c3:0a3d  PUSH BX
  00c3:0a3e  PUSH ES
  00c3:0a3f  LES BX,[BP + -0x4]
  00c3:0a42  LES AX,ES:[BX + SI]
  00c3:0a45  POP SI
  00c3:0a46  POP BX
  00c3:0a47  PUSH ES
  00c3:0a48  MOV SI,ES
  00c3:0a4a  MOV word ptr ES:[BX + DI],AX
  00c3:0a4d  POP DX
  00c3:0a4e  MOV word ptr ES:[BX + DI + 0x2],DX
  00c3:0a52  LES BX,[BP + -0x8]
  00c3:0a55  MOV SI,word ptr [BP + -0xc]
  00c3:0a58  MOV byte ptr ES:[BX + SI],0xff
  00c3:0a5c  LES BX,[BP + 0x12]
  00c3:0a5f  CMP word ptr ES:[BX + 0x63],0x0
  00c3:0a64  JZ 0x00c3:0a6a
  00c3:0a66  DEC word ptr ES:[BX + 0x63]
  00c3:0a6a  INC word ptr [BP + -0xa]
  00c3:0a6d  JMP 0x00c3:0a00
  00c3:0a6f  MOV AX,0x2
  00c3:0a72  MOV SP,BP
  00c3:0a74  POP BP
  00c3:0a75  POP DS
  00c3:0a76  RETF 0xe
