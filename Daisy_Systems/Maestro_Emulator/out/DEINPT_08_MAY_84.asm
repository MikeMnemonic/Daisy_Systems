
DEINPT_08_MAY_84_0002:
  004b:0002  PUSH DS
  004b:0003  MOV DS,word ptr CS:[0x0]
  004b:0008  PUSH BP
  004b:0009  MOV BP,SP
  004b:000b  SUB SP,0xa
  004b:000e  LES BX,[BP + 0x8]
  004b:0011  CMP byte ptr ES:[BX + 0x118],0xff
  004b:0017  JZ 0x004b:0058
  004b:0019  LES BX,[BP + 0x8]
  004b:001c  LES AX,ES:[BX + 0xa]
  004b:0020  MOV word ptr [BP + -0x4],AX
  004b:0023  MOV word ptr [BP + -0x2],ES
  004b:0026  LES BX,[BP + 0x8]
  004b:0029  LES AX,ES:[BX + 0x2]
  004b:002d  MOV word ptr [BP + -0x8],AX
  004b:0030  MOV word ptr [BP + -0x6],ES
  004b:0033  LES BX,[BP + 0x8]
  004b:0036  PUSH ES
  004b:0037  PUSH BX
  004b:0038  LES BX,[BP + -0x8]
  004b:003b  LEA AX,[BX + 0x14]
  004b:003e  PUSH ES
  004b:003f  PUSH AX
  004b:0040  CALLF 0x0085:0002
  004b:0045  MOV word ptr [BP + -0xa],AX
  004b:0048  CMP AX,-0x1
  004b:004b  JG 0x004b:0058
  004b:004d  LES BX,[BP + 0x8]
  004b:0050  PUSH ES
  004b:0051  PUSH BX
  004b:0052  PUSH AX
  004b:0053  CALLF 0x0182:0002
  004b:0058  MOV SP,BP
  004b:005a  POP BP
  004b:005b  POP DS
  004b:005c  RETF 0x4

DEINPT_08_MAY_84_005f:
  004b:005f  PUSH DS
  004b:0060  MOV DS,word ptr CS:[0x0]
  004b:0065  PUSH BP
  004b:0066  MOV BP,SP
  004b:0068  LES BX,[BP + 0xc]
  004b:006b  MOV AX,word ptr ES:[BX]
  004b:006e  LES SI,[BP + 0x8]
  004b:0071  MOV word ptr ES:[SI],AX
  004b:0074  PUSH ES
  004b:0075  LES BX,[BP + 0xc]
  004b:0078  MOV AX,word ptr ES:[BX + 0x2]
  004b:007c  POP ES
  004b:007d  MOV word ptr ES:[SI + 0x2],AX
  004b:0081  POP BP
  004b:0082  POP DS
  004b:0083  RETF 0x8

FUN_004b_0086:
  004b:0086  PUSH BP
  004b:0087  MOV BP,SP
  004b:0089  SUB SP,0x8
  004b:008c  LES BX,[BP + 0xc]
  004b:008f  MOV word ptr ES:[BX],0x0
  004b:0094  LES BX,[BP + 0x8]
  004b:0097  MOV byte ptr ES:[BX],0xff
  004b:009b  LES BX,[BP + 0x4]
  004b:009e  MOV AX,word ptr ES:[BX + 0x6]
  004b:00a2  MOV word ptr [BP + -0x2],AX
  004b:00a5  LES BX,[BP + 0x14]
  004b:00a8  MOV AX,word ptr [BP + -0x2]
  004b:00ab  CMP word ptr ES:[BX + 0x4],AX
  004b:00af  JNC 0x004b:00b4
  004b:00b1  JMP 0x004b:016e
  004b:00b4  MOV SI,AX
  004b:00b6  MOV AL,byte ptr ES:[BX + SI + 0x8]
  004b:00ba  MOV byte ptr [BP + -0x6],AL
  004b:00bd  MOV CL,0x3
  004b:00bf  MUL CL
  004b:00c1  LES BX,[BP + 0x10]
  004b:00c4  MOV SI,AX
  004b:00c6  MOV AL,byte ptr ES:[BX + SI + 0x1]
  004b:00ca  MOV byte ptr [BP + -0x7],AL
  004b:00cd  CMP AL,0x5
  004b:00cf  JNZ 0x004b:00da
  004b:00d1  MOV AL,byte ptr [BP + -0x6]
  004b:00d4  LES BX,[BP + 0x8]
  004b:00d7  MOV byte ptr ES:[BX],AL
  004b:00da  CMP byte ptr [BP + -0x7],0x2
  004b:00de  JZ 0x004b:00e3
  004b:00e0  JMP 0x004b:0166
  004b:00e3  MOV AL,byte ptr [BP + -0x2]
  004b:00e6  MOV byte ptr [BP + -0x5],AL
  004b:00e9  MOV AL,byte ptr [BP + -0x5]
  004b:00ec  MOV AH,0x0
  004b:00ee  LES BX,[BP + 0x14]
  004b:00f1  CMP AX,word ptr ES:[BX + 0x4]
  004b:00f5  JA 0x004b:0166
  004b:00f7  MOV SI,AX
  004b:00f9  MOV AL,byte ptr ES:[BX + SI + 0x8]
  004b:00fd  MOV byte ptr [BP + -0x6],AL
  004b:0100  MOV CL,0x3
  004b:0102  MUL CL
  004b:0104  LES BX,[BP + 0x10]
  004b:0107  MOV SI,AX
  004b:0109  MOV AL,byte ptr ES:[BX + SI + 0x1]
  004b:010d  MOV byte ptr [BP + -0x7],AL
  004b:0110  CMP AL,0x2
  004b:0112  JNZ 0x004b:0150
  004b:0114  MOV AL,byte ptr [BP + -0x6]
  004b:0117  SUB AL,0x30
  004b:0119  MOV AH,0x0
  004b:011b  MOV word ptr [BP + -0x4],AX
  004b:011e  LES BX,[BP + 0xc]
  004b:0121  CMP word ptr ES:[BX],0x199a
  004b:0126  JNC 0x004b:0138
  004b:0128  LES BX,[BP + 0xc]
  004b:012b  CMP word ptr ES:[BX],0x1999
  004b:0130  JNZ 0x004b:013d
  004b:0132  CMP word ptr [BP + -0x4],0x5
  004b:0136  JBE 0x004b:013d
  004b:0138  MOV AX,0xfef7
  004b:013b  JMP 0x004b:0171
  004b:013d  LES BX,[BP + 0xc]
  004b:0140  MOV AX,word ptr ES:[BX]
  004b:0143  MOV CX,0xa
  004b:0146  MUL CX
  004b:0148  ADD AX,word ptr [BP + -0x4]
  004b:014b  MOV word ptr ES:[BX],AX
  004b:014e  JMP 0x004b:0161
  004b:0150  MOV AL,byte ptr [BP + -0x5]
  004b:0153  MOV AH,0x0
  004b:0155  LES BX,[BP + 0x4]
  004b:0158  MOV word ptr ES:[BX + 0x6],AX
  004b:015c  MOV AX,0x2
  004b:015f  JMP 0x004b:0171
  004b:0161  INC byte ptr [BP + -0x5]
  004b:0164  JNZ 0x004b:00e9
  004b:0166  INC word ptr [BP + -0x2]
  004b:0169  JZ 0x004b:016e
  004b:016b  JMP 0x004b:00a5
  004b:016e  MOV AX,0xfef8
  004b:0171  MOV SP,BP
  004b:0173  POP BP
  004b:0174  RET 0x14

FUN_004b_0177:
  004b:0177  PUSH BP
  004b:0178  MOV BP,SP
  004b:017a  CMP byte ptr [BP + 0x6],0xff
  004b:017e  JNZ 0x004b:018b
  004b:0180  LES BX,[BP + 0x8]
  004b:0183  MOV AX,word ptr ES:[BX]
  004b:0186  CMP AX,word ptr [BP + 0xc]
  004b:0189  JC 0x004b:01bc
  004b:018b  CMP byte ptr [BP + 0x6],0x2b
  004b:018f  JNZ 0x004b:01a6
  004b:0191  LES BX,[BP + 0x8]
  004b:0194  MOV AX,word ptr ES:[BX]
  004b:0197  MOV CX,word ptr [BP + 0x4]
  004b:019a  ADD AX,CX
  004b:019c  CMP AX,word ptr [BP + 0xc]
  004b:019f  JNC 0x004b:01a6
  004b:01a1  MOV word ptr ES:[BX],AX
  004b:01a4  JMP 0x004b:01bc
  004b:01a6  CMP byte ptr [BP + 0x6],0x2d
  004b:01aa  JNZ 0x004b:01c1
  004b:01ac  LES BX,[BP + 0x8]
  004b:01af  MOV AX,word ptr ES:[BX]
  004b:01b2  MOV CX,word ptr [BP + 0x4]
  004b:01b5  SUB CX,AX
  004b:01b7  JZ 0x004b:01c1
  004b:01b9  MOV word ptr ES:[BX],CX
  004b:01bc  MOV AX,0x2
  004b:01bf  JMP 0x004b:01c4
  004b:01c1  MOV AX,0xfef6
  004b:01c4  POP BP
  004b:01c5  RET 0xa

DEINPT_08_MAY_84_01c8:
  004b:01c8  PUSH DS
  004b:01c9  MOV DS,word ptr CS:[0x0]
  004b:01ce  PUSH BP
  004b:01cf  MOV BP,SP
  004b:01d1  SUB SP,0x1a
  004b:01d4  LES BX,[BP + 0xc]
  004b:01d7  LES AX,ES:[BX + 0x24]
  004b:01db  MOV word ptr [BP + -0x4],AX
  004b:01de  MOV word ptr [BP + -0x2],ES
  004b:01e1  LES BX,[BP + 0xc]
  004b:01e4  LES BX,ES:[BX + 0x2]
  004b:01e8  MOV word ptr [BP + -0x8],BX
  004b:01eb  MOV word ptr [BP + -0x6],ES
  004b:01ee  LES SI,[BP + -0x4]
  004b:01f1  MOV AX,word ptr ES:[SI + 0x2]
  004b:01f5  MOV word ptr [BP + -0xe],AX
  004b:01f8  MOV CX,word ptr ES:[SI + 0x6]
  004b:01fc  MOV word ptr [BP + -0xa],CX
  004b:01ff  PUSH CX
  004b:0200  MOV CX,word ptr ES:[SI + 0x4]
  004b:0204  INC CX
  004b:0205  POP DX
  004b:0206  SUB CX,DX
  004b:0208  MOV BX,SI
  004b:020a  XCHG DX,SI
  004b:020c  LEA DI,[BX + SI + 0x8]
  004b:020f  PUSH AX
  004b:0210  MOV AL,0x20
  004b:0212  CLD
  004b:0213  MOV DX,CX
  004b:0215  JCXZ 0x004b:021d
  004b:0217  SCASB.REPE ES:DI
  004b:0219  JZ 0x004b:0213
  004b:021b  SUB DX,CX
  004b:021d  DEC DX
  004b:021e  POP AX
  004b:021f  DEC AX
  004b:0220  CMP DX,AX
  004b:0222  JNZ 0x004b:0239
  004b:0224  LES BX,[BP + -0x8]
  004b:0227  LEA AX,[BX + 0x14]
  004b:022a  PUSH ES
  004b:022b  PUSH AX
  004b:022c  LES BX,[BP + 0x8]
  004b:022f  PUSH ES
  004b:0230  PUSH BX
  004b:0231  CALLF 0x004b:005f
  004b:0236  JMP 0x004b:0349
  004b:0239  LES BX,[BP + -0x4]
  004b:023c  MOV AX,word ptr ES:[BX + 0x4]
  004b:0240  DEC AX
  004b:0241  MOV CX,word ptr ES:[BX + 0x6]
  004b:0245  CMP AX,CX
  004b:0247  JZ 0x004b:0282
  004b:0249  MOV word ptr [BP + -0x12],CX
  004b:024c  LES BX,[BP + -0x4]
  004b:024f  MOV AX,word ptr ES:[BX + 0x4]
  004b:0253  DEC AX
  004b:0254  MOV CX,word ptr [BP + -0x12]
  004b:0257  CMP AX,CX
  004b:0259  JC 0x004b:0282
  004b:025b  MOV SI,CX
  004b:025d  MOV AL,byte ptr ES:[BX + SI + 0x8]
  004b:0261  MOV DI,0x227
  004b:0264  MOV CX,0xe
  004b:0267  PUSH DS
  004b:0268  POP ES
  004b:0269  CLD
  004b:026a  MOV DX,CX
  004b:026c  JCXZ 0x004b:0274
  004b:026e  SCASB.REPNE ES:DI
  004b:0270  JNZ 0x004b:026a
  004b:0272  SUB DX,CX
  004b:0274  DEC DX
  004b:0275  CMP DX,-0x1
  004b:0278  JNZ 0x004b:027d
  004b:027a  JMP 0x004b:0313
  004b:027d  INC word ptr [BP + -0x12]
  004b:0280  JNZ 0x004b:024c
  004b:0282  LES BX,[BP + -0x4]
  004b:0285  PUSH ES
  004b:0286  PUSH BX
  004b:0287  LES BX,[BP + 0xc]
  004b:028a  LES BX,ES:[BX + 0x16]
  004b:028e  PUSH ES
  004b:028f  PUSH BX
  004b:0290  LEA AX,[BP + -0x16]
  004b:0293  PUSH SS
  004b:0294  PUSH AX
  004b:0295  LEA AX,[BP + -0x18]
  004b:0298  PUSH SS
  004b:0299  PUSH AX
  004b:029a  LEA AX,[BP + -0x10]
  004b:029d  PUSH SS
  004b:029e  PUSH AX
  004b:029f  CALL 0x004b:0086
  004b:02a2  MOV word ptr [BP + -0x1a],AX
  004b:02a5  CMP AX,-0x1
  004b:02a8  JLE 0x004b:0313
  004b:02aa  LES BX,[BP + -0x8]
  004b:02ad  PUSH word ptr ES:[BX + 0x5c]
  004b:02b1  LEA AX,[BP + -0x16]
  004b:02b4  PUSH SS
  004b:02b5  PUSH AX
  004b:02b6  PUSH word ptr [BP + -0x18]
  004b:02b9  LES BX,[BP + 0x8]
  004b:02bc  PUSH word ptr ES:[BX]
  004b:02bf  CALL 0x004b:0177
  004b:02c2  MOV word ptr [BP + -0x1a],AX
  004b:02c5  CMP AX,-0x1
  004b:02c8  JLE 0x004b:0313
  004b:02ca  LES BX,[BP + -0x4]
  004b:02cd  PUSH ES
  004b:02ce  PUSH BX
  004b:02cf  LES BX,[BP + 0xc]
  004b:02d2  LES BX,ES:[BX + 0x16]
  004b:02d6  PUSH ES
  004b:02d7  PUSH BX
  004b:02d8  LEA AX,[BP + -0x14]
  004b:02db  PUSH SS
  004b:02dc  PUSH AX
  004b:02dd  LEA AX,[BP + -0x17]
  004b:02e0  PUSH SS
  004b:02e1  PUSH AX
  004b:02e2  LEA AX,[BP + -0x10]
  004b:02e5  PUSH SS
  004b:02e6  PUSH AX
  004b:02e7  CALL 0x004b:0086
  004b:02ea  MOV word ptr [BP + -0x1a],AX
  004b:02ed  CMP AX,-0x1
  004b:02f0  JLE 0x004b:0313
  004b:02f2  LES BX,[BP + -0x8]
  004b:02f5  PUSH word ptr ES:[BX + 0x5a]
  004b:02f9  LEA AX,[BP + -0x14]
  004b:02fc  PUSH SS
  004b:02fd  PUSH AX
  004b:02fe  PUSH word ptr [BP + -0x17]
  004b:0301  LES BX,[BP + 0x8]
  004b:0304  PUSH word ptr ES:[BX + 0x2]
  004b:0308  CALL 0x004b:0177
  004b:030b  MOV word ptr [BP + -0x1a],AX
  004b:030e  CMP AX,-0x1
  004b:0311  JG 0x004b:0318
  004b:0313  MOV AX,0xfef6
  004b:0316  JMP 0x004b:0351
  004b:0318  MOV AL,0xff
  004b:031a  CMP byte ptr [BP + -0x18],AL
  004b:031d  JNZ 0x004b:0324
  004b:031f  CMP byte ptr [BP + -0x17],AL
  004b:0322  JZ 0x004b:0330
  004b:0324  MOV AL,0xff
  004b:0326  CMP byte ptr [BP + -0x18],AL
  004b:0329  JZ 0x004b:034e
  004b:032b  CMP byte ptr [BP + -0x17],AL
  004b:032e  JZ 0x004b:034e
  004b:0330  LEA AX,[BP + -0x16]
  004b:0333  PUSH SS
  004b:0334  PUSH AX
  004b:0335  LES BX,[BP + 0x8]
  004b:0338  PUSH ES
  004b:0339  PUSH BX
  004b:033a  CALLF 0x004b:005f
  004b:033f  MOV AX,word ptr [BP + -0xa]
  004b:0342  LES BX,[BP + -0x4]
  004b:0345  MOV word ptr ES:[BX + 0x6],AX
  004b:0349  MOV AX,0x2
  004b:034c  JMP 0x004b:0351
  004b:034e  MOV AX,0xfef5
  004b:0351  MOV SP,BP
  004b:0353  POP BP
  004b:0354  POP DS
  004b:0355  RETF 0x8

DEINPT_08_MAY_84_0358:
  004b:0358  PUSH DS
  004b:0359  MOV DS,word ptr CS:[0x0]
  004b:035e  PUSH BP
  004b:035f  MOV BP,SP
  004b:0361  SUB SP,0x6
  004b:0364  MOV AL,0x0
  004b:0366  MOV byte ptr [BP + -0x5],AL
  004b:0369  MOV AH,0x0
  004b:036b  MOV word ptr [BP + -0x4],AX
  004b:036e  MOV word ptr [BP + -0x2],AX
  004b:0371  MOV AX,word ptr [BP + -0x2]
  004b:0374  CMP word ptr [BP + 0xc],AX
  004b:0377  JBE 0x004b:03e8
  004b:0379  CMP byte ptr [BP + -0x5],0x1
  004b:037d  JNZ 0x004b:03c7
  004b:037f  LES BX,[BP + 0xe]
  004b:0382  MOV SI,AX
  004b:0384  MOV CL,byte ptr ES:[BX + SI]
  004b:0387  CMP CL,0x27
  004b:038a  JZ 0x004b:0394
  004b:038c  MOV DI,word ptr [BP + -0x4]
  004b:038f  MOV byte ptr ES:[BX + DI],CL
  004b:0392  JMP 0x004b:03da
  004b:0394  MOV AX,word ptr [BP + -0x2]
  004b:0397  INC AX
  004b:0398  CMP AX,word ptr [BP + 0xc]
  004b:039b  JNC 0x004b:03aa
  004b:039d  LES BX,[BP + 0xe]
  004b:03a0  MOV SI,word ptr [BP + -0x2]
  004b:03a3  CMP byte ptr ES:[BX + SI + 0x1],0x27
  004b:03a8  JZ 0x004b:03b0
  004b:03aa  MOV byte ptr [BP + -0x5],0x0
  004b:03ae  JMP 0x004b:03e3
  004b:03b0  LES BX,[BP + 0xe]
  004b:03b3  MOV SI,word ptr [BP + -0x2]
  004b:03b6  MOV AL,byte ptr ES:[BX + SI]
  004b:03b9  MOV SI,word ptr [BP + -0x4]
  004b:03bc  MOV byte ptr ES:[BX + SI],AL
  004b:03bf  INC word ptr [BP + -0x4]
  004b:03c2  INC word ptr [BP + -0x2]
  004b:03c5  JMP 0x004b:03e3
  004b:03c7  LES BX,[BP + 0xe]
  004b:03ca  MOV SI,word ptr [BP + -0x2]
  004b:03cd  MOV AL,byte ptr ES:[BX + SI]
  004b:03d0  CMP AL,0x27
  004b:03d2  JZ 0x004b:03df
  004b:03d4  MOV DI,word ptr [BP + -0x4]
  004b:03d7  MOV byte ptr ES:[BX + DI],AL
  004b:03da  INC word ptr [BP + -0x4]
  004b:03dd  JMP 0x004b:03e3
  004b:03df  MOV byte ptr [BP + -0x5],0x1
  004b:03e3  INC word ptr [BP + -0x2]
  004b:03e6  JMP 0x004b:0371
  004b:03e8  MOV AX,word ptr [BP + -0x4]
  004b:03eb  LES BX,[BP + 0x8]
  004b:03ee  MOV word ptr ES:[BX],AX
  004b:03f1  MOV CX,word ptr [BP + 0xc]
  004b:03f4  SUB CX,AX
  004b:03f6  LES BX,[BP + 0xe]
  004b:03f9  MOV SI,AX
  004b:03fb  LEA DI,[BX + SI]
  004b:03fd  MOV AL,0x20
  004b:03ff  CLD
  004b:0400  STOSB.REP ES:DI
  004b:0402  MOV SP,BP
  004b:0404  POP BP
  004b:0405  POP DS
  004b:0406  RETF 0xa

FUN_004b_0409:
  004b:0409  PUSH BP
  004b:040a  MOV BP,SP
  004b:040c  SUB SP,0xc
  004b:040f  MOV AL,0x0
  004b:0411  MOV byte ptr [BP + -0xb],AL
  004b:0414  LES BX,[BP + 0x8]
  004b:0417  MOV word ptr ES:[BX + 0x4],0xff
  004b:041d  MOV AH,0x0
  004b:041f  MOV word ptr ES:[BX + 0x2],AX
  004b:0423  MOV byte ptr [BP + -0x8],AL
  004b:0426  MOV byte ptr [BP + -0x9],AL
  004b:0429  MOV byte ptr [BP + -0x7],AL
  004b:042c  LES BX,[BP + 0x12]
  004b:042f  MOV AX,word ptr ES:[BX]
  004b:0432  MOV word ptr [BP + -0x2],AX
  004b:0435  MOV AX,word ptr [BP + -0x2]
  004b:0438  CMP word ptr [BP + 0x10],AX
  004b:043b  JNC 0x004b:0440
  004b:043d  JMP 0x004b:0567
  004b:0440  MOV AL,byte ptr [BP + -0x8]
  004b:0443  MOV CL,0xd
  004b:0445  MUL CL
  004b:0447  MOV BX,AX
  004b:0449  CMP byte ptr [BX + 0x1ca],0xff
  004b:044e  JZ 0x004b:0454
  004b:0450  CMP byte ptr [BP + -0x7],0x5
  004b:0454  JNZ 0x004b:0459
  004b:0456  JMP 0x004b:0567
  004b:0459  LES BX,[BP + 0x16]
  004b:045c  MOV SI,word ptr [BP + -0x2]
  004b:045f  MOV AL,byte ptr ES:[BX + SI]
  004b:0462  MOV byte ptr [BP + -0x5],AL
  004b:0465  MOV CL,0x3
  004b:0467  MUL CL
  004b:0469  LES BX,[BP + 0xc]
  004b:046c  MOV SI,AX
  004b:046e  MOV AL,byte ptr ES:[BX + SI + 0x1]
  004b:0472  MOV byte ptr [BP + -0x6],AL
  004b:0475  CMP AL,0x81
  004b:0477  JZ 0x004b:047f
  004b:0479  CMP byte ptr [BP + -0x5],0xa
  004b:047d  JA 0x004b:0485
  004b:047f  MOV byte ptr [BP + -0x7],0x5
  004b:0483  JMP 0x004b:04c8
  004b:0485  CMP byte ptr [BP + -0x6],0x3
  004b:0489  JNZ 0x004b:0491
  004b:048b  MOV byte ptr [BP + -0x7],0x1
  004b:048f  JMP 0x004b:04c8
  004b:0491  CMP byte ptr [BP + -0x5],0x20
  004b:0495  JNZ 0x004b:049d
  004b:0497  MOV byte ptr [BP + -0x7],0x0
  004b:049b  JMP 0x004b:04c8
  004b:049d  CMP byte ptr [BP + -0x5],0x27
  004b:04a1  JNZ 0x004b:04c4
  004b:04a3  MOV AX,word ptr [BP + 0x10]
  004b:04a6  CMP AX,word ptr [BP + -0x2]
  004b:04a9  JBE 0x004b:04b8
  004b:04ab  LES BX,[BP + 0x16]
  004b:04ae  MOV SI,word ptr [BP + -0x2]
  004b:04b1  CMP byte ptr ES:[BX + SI + 0x1],0x27
  004b:04b6  JZ 0x004b:04be
  004b:04b8  MOV byte ptr [BP + -0x7],0x2
  004b:04bc  JMP 0x004b:04c8
  004b:04be  MOV byte ptr [BP + -0x7],0x3
  004b:04c2  JMP 0x004b:04c8
  004b:04c4  MOV byte ptr [BP + -0x7],0x4
  004b:04c8  MOV AL,byte ptr [BP + -0x8]
  004b:04cb  MOV byte ptr [BP + -0x9],AL
  004b:04ce  MOV CL,0xd
  004b:04d0  MUL CL
  004b:04d2  MOV CL,byte ptr [BP + -0x7]
  004b:04d5  MOV CH,0x0
  004b:04d7  MOV BX,AX
  004b:04d9  MOV SI,CX
  004b:04db  MOV DL,byte ptr [BX + SI + 0x1be]
  004b:04df  MOV byte ptr [BP + -0x8],DL
  004b:04e2  MOV AL,byte ptr [BX + SI + 0x1c4]
  004b:04e6  MOV byte ptr [BP + -0xa],AL
  004b:04e9  CMP AL,0x8
  004b:04eb  JNC 0x004b:0561
  004b:04ed  MOV AH,0x0
  004b:04ef  SHL AX,0x1
  004b:04f1  MOV BX,AX
  004b:04f3  JMP word ptr CS:[BX + 0x4f8]
  004b:0508  MOV AL,byte ptr [BP + -0x5]
  004b:050b  MOV AH,0x0
  004b:050d  LES BX,[BP + 0x8]
  004b:0510  MOV word ptr ES:[BX + 0x4],AX
  004b:0514  JMP 0x004b:0561
  004b:0516  LES BX,[BP + 0x8]
  004b:0519  INC word ptr ES:[BX + 0x2]
  004b:051d  JMP 0x004b:0561
  004b:051f  LES BX,[BP + 0x8]
  004b:0522  INC word ptr ES:[BX + 0x2]
  004b:0526  INC word ptr [BP + -0x2]
  004b:0529  JMP 0x004b:0561
  004b:052b  LES BX,[BP + 0x8]
  004b:052e  INC word ptr ES:[BX + 0x2]
  004b:0532  MOV byte ptr [BP + -0xb],0xff
  004b:0536  JMP 0x004b:0561
  004b:0538  LES BX,[BP + 0x8]
  004b:053b  INC word ptr ES:[BX + 0x2]
  004b:053f  JMP 0x004b:055a
  004b:0541  MOV AL,byte ptr [BP + -0x5]
  004b:0544  MOV AH,0x0
  004b:0546  LES BX,[BP + 0x8]
  004b:0549  MOV word ptr ES:[BX + 0x4],AX
  004b:054d  JMP 0x004b:055a
  004b:054f  LES BX,[BP + 0x8]
  004b:0552  INC word ptr ES:[BX + 0x2]
  004b:0556  MOV byte ptr [BP + -0xb],0xff
  004b:055a  MOV AX,word ptr [BP + -0x2]
  004b:055d  MOV word ptr ES:[BX + 0x6],AX
  004b:0561  INC word ptr [BP + -0x2]
  004b:0564  JMP 0x004b:0435
  004b:0567  MOV AL,byte ptr [BP + -0xb]
  004b:056a  LES BX,[BP + 0x4]
  004b:056d  MOV byte ptr ES:[BX],AL
  004b:0570  LES BX,[BP + 0x8]
  004b:0573  CMP word ptr ES:[BX + 0x2],0x0
  004b:0578  JNZ 0x004b:057f
  004b:057a  MOV AX,0xfef3
  004b:057d  JMP 0x004b:05c8
  004b:057f  LES BX,[BP + 0x8]
  004b:0582  MOV AX,word ptr ES:[BX + 0x6]
  004b:0586  MOV CX,word ptr ES:[BX + 0x2]
  004b:058a  ADD AX,CX
  004b:058c  LES SI,[BP + 0x12]
  004b:058f  MOV word ptr ES:[SI],AX
  004b:0592  CMP byte ptr [BP + -0xb],0xff
  004b:0596  JNZ 0x004b:05b4
  004b:0598  LES SI,[BP + 0x8]
  004b:059b  MOV DI,word ptr ES:[SI + 0x6]
  004b:059f  LES BX,[BP + 0x16]
  004b:05a2  LEA AX,[BX + DI]
  004b:05a4  PUSH ES
  004b:05a5  PUSH AX
  004b:05a6  PUSH CX
  004b:05a7  LES BX,[BP + 0x8]
  004b:05aa  LEA AX,[BX + 0x2]
  004b:05ad  PUSH ES
  004b:05ae  PUSH AX
  004b:05af  CALLF 0x004b:0358
  004b:05b4  LES BX,[BP + 0x8]
  004b:05b7  MOV AX,word ptr ES:[BX + 0x2]
  004b:05bb  CMP AX,word ptr ES:[BX]
  004b:05be  JBE 0x004b:05c5
  004b:05c0  MOV AX,0xfef4
  004b:05c3  JMP 0x004b:05c8
  004b:05c5  MOV AX,0x2
  004b:05c8  MOV SP,BP
  004b:05ca  POP BP
  004b:05cb  RET 0x16

DEINPT_08_MAY_84_05ce:
  004b:05ce  PUSH DS
  004b:05cf  MOV DS,word ptr CS:[0x0]
  004b:05d4  PUSH BP
  004b:05d5  MOV BP,SP
  004b:05d7  PUSH CX
  004b:05d8  LES BX,[BP + 0x10]
  004b:05db  LEA AX,[BX + 0x8]
  004b:05de  PUSH ES
  004b:05df  PUSH AX
  004b:05e0  LES BX,[BP + 0x10]
  004b:05e3  LEA AX,[BX + 0x6]
  004b:05e6  PUSH ES
  004b:05e7  PUSH AX
  004b:05e8  LES BX,[BP + 0x10]
  004b:05eb  PUSH word ptr ES:[BX + 0x4]
  004b:05ef  LES BX,[BP + 0xc]
  004b:05f2  PUSH ES
  004b:05f3  PUSH BX
  004b:05f4  LES BX,[BP + 0x8]
  004b:05f7  PUSH ES
  004b:05f8  PUSH BX
  004b:05f9  LEA AX,[BP + -0x1]
  004b:05fc  PUSH SS
  004b:05fd  PUSH AX
  004b:05fe  CALL 0x004b:0409
  004b:0601  MOV SP,BP
  004b:0603  POP BP
  004b:0604  POP DS
  004b:0605  RETF 0xc

DEINPT_08_MAY_84_0608:
  004b:0608  PUSH DS
  004b:0609  MOV DS,word ptr CS:[0x0]
  004b:060e  PUSH BP
  004b:060f  MOV BP,SP
  004b:0611  SUB SP,0x6
  004b:0614  LES BX,[BP + 0x16]
  004b:0617  PUSH ES
  004b:0618  PUSH BX
  004b:0619  LES BX,[BP + 0x12]
  004b:061c  PUSH ES
  004b:061d  PUSH BX
  004b:061e  PUSH word ptr [BP + 0x10]
  004b:0621  LES BX,[BP + 0x1a]
  004b:0624  LES BX,ES:[BX + 0x16]
  004b:0628  PUSH ES
  004b:0629  PUSH BX
  004b:062a  LES BX,[BP + 0xc]
  004b:062d  PUSH ES
  004b:062e  PUSH BX
  004b:062f  LEA AX,[BP + -0x6]
  004b:0632  PUSH SS
  004b:0633  PUSH AX
  004b:0634  CALL 0x004b:0409
  004b:0637  MOV word ptr [BP + -0x4],AX
  004b:063a  CMP AX,0xfef4
  004b:063d  JZ 0x004b:0654
  004b:063f  LES BX,[BP + 0xc]
  004b:0642  CMP word ptr ES:[BX + 0x4],0xff
  004b:0648  JNZ 0x004b:0657
  004b:064a  CMP word ptr ES:[BX + 0x2],0x0
  004b:064f  JNZ 0x004b:0657
  004b:0651  MOV AX,0xfef3
  004b:0654  JMP 0x004b:06ec
  004b:0657  MOV byte ptr [BP + -0x5],0xff
  004b:065b  LES BX,[BP + 0xc]
  004b:065e  CMP word ptr ES:[BX + 0x4],0x5e
  004b:0663  JNZ 0x004b:066b
  004b:0665  MOV byte ptr [BP + -0x5],0x2
  004b:0669  JMP 0x004b:06a9
  004b:066b  LES BX,[BP + 0xc]
  004b:066e  CMP word ptr ES:[BX + 0x4],0x2f
  004b:0673  JNZ 0x004b:067b
  004b:0675  MOV byte ptr [BP + -0x5],0x1
  004b:0679  JMP 0x004b:06a9
  004b:067b  LES BX,[BP + 0xc]
  004b:067e  CMP word ptr ES:[BX + 0x4],0x3a
  004b:0683  JNZ 0x004b:068b
  004b:0685  MOV byte ptr [BP + -0x5],0x3
  004b:0689  JMP 0x004b:06a9
  004b:068b  LES BX,[BP + 0xc]
  004b:068e  CMP word ptr ES:[BX + 0x4],0x5b
  004b:0693  JNZ 0x004b:069b
  004b:0695  MOV byte ptr [BP + -0x5],0x4
  004b:0699  JMP 0x004b:06a9
  004b:069b  LES BX,[BP + 0xc]
  004b:069e  CMP word ptr ES:[BX + 0x4],0x21
  004b:06a3  JNZ 0x004b:06a9
  004b:06a5  MOV byte ptr [BP + -0x5],0x5
  004b:06a9  MOV AL,0xff
  004b:06ab  CMP byte ptr [BP + -0x5],AL
  004b:06ae  JNZ 0x004b:06e0
  004b:06b0  CMP byte ptr [BP + -0x6],AL
  004b:06b3  JZ 0x004b:06dc
  004b:06b5  LES BX,[BP + 0xc]
  004b:06b8  PUSH word ptr ES:[BX + 0x2]
  004b:06bc  MOV SI,word ptr ES:[BX + 0x6]
  004b:06c0  LES BX,[BP + 0x16]
  004b:06c3  LEA AX,[BX + SI]
  004b:06c5  PUSH ES
  004b:06c6  PUSH AX
  004b:06c7  LEA AX,[BP + -0x2]
  004b:06ca  PUSH SS
  004b:06cb  PUSH AX
  004b:06cc  CALLF 0x01e8:04ed
  004b:06d1  CMP AX,0x2
  004b:06d4  JL 0x004b:06dc
  004b:06d6  MOV byte ptr [BP + -0x5],0x5
  004b:06da  JMP 0x004b:06e0
  004b:06dc  MOV byte ptr [BP + -0x5],0x3
  004b:06e0  MOV AL,byte ptr [BP + -0x5]
  004b:06e3  LES BX,[BP + 0x8]
  004b:06e6  MOV byte ptr ES:[BX],AL
  004b:06e9  MOV AX,0x2
  004b:06ec  MOV SP,BP
  004b:06ee  POP BP
  004b:06ef  POP DS
  004b:06f0  RETF 0x16

FUN_004b_06f3:
  004b:06f3  PUSH BP
  004b:06f4  MOV BP,SP
  004b:06f6  SUB SP,0xe
  004b:06f9  LES BX,[BP + 0xa]
  004b:06fc  LES AX,ES:[BX + 0x24]
  004b:0700  MOV word ptr [BP + -0x4],AX
  004b:0703  MOV word ptr [BP + -0x2],ES
  004b:0706  MOV AL,0x0
  004b:0708  LEA DI,[BP + -0xc]
  004b:070b  MOV CX,0x8
  004b:070e  PUSH SS
  004b:070f  POP ES
  004b:0710  CLD
  004b:0711  STOSB.REP ES:DI
  004b:0713  MOV AL,byte ptr [BP + 0x8]
  004b:0716  MOV AH,0x0
  004b:0718  MOV word ptr [BP + -0xc],AX
  004b:071b  LES BX,[BP + 0xa]
  004b:071e  PUSH ES
  004b:071f  PUSH BX
  004b:0720  LES BX,[BP + -0x4]
  004b:0723  LEA AX,[BX + 0x8]
  004b:0726  PUSH ES
  004b:0727  PUSH AX
  004b:0728  LES BX,[BP + -0x4]
  004b:072b  LEA AX,[BX + 0x6]
  004b:072e  PUSH ES
  004b:072f  PUSH AX
  004b:0730  LES BX,[BP + -0x4]
  004b:0733  PUSH word ptr ES:[BX + 0x4]
  004b:0737  LEA AX,[BP + -0xc]
  004b:073a  PUSH SS
  004b:073b  PUSH AX
  004b:073c  LES BX,[BP + 0x4]
  004b:073f  PUSH ES
  004b:0740  PUSH BX
  004b:0741  CALLF 0x004b:0608
  004b:0746  MOV word ptr [BP + -0xe],AX
  004b:0749  CMP AX,-0x1
  004b:074c  JLE 0x004b:0769
  004b:074e  MOV AX,word ptr [BP + -0x6]
  004b:0751  LES BX,[BP + -0x4]
  004b:0754  MOV word ptr ES:[BX + 0x6],AX
  004b:0758  MOV AX,word ptr [BP + -0xa]
  004b:075b  MOV word ptr ES:[BX + 0x2],AX
  004b:075f  PUSH ES
  004b:0760  PUSH BX
  004b:0761  CALLF 0x0184:0002
  004b:0766  MOV AX,0x2
  004b:0769  MOV SP,BP
  004b:076b  POP BP
  004b:076c  RET 0xa

FUN_004b_076f:
  004b:076f  PUSH BP
  004b:0770  MOV BP,SP
  004b:0772  SUB SP,0x6
  004b:0775  LES BX,[BP + 0xe]
  004b:0778  LES AX,ES:[BX + 0x2]
  004b:077c  MOV word ptr [BP + -0x4],AX
  004b:077f  MOV word ptr [BP + -0x2],ES
  004b:0782  LES BX,[BP + 0xe]
  004b:0785  PUSH ES
  004b:0786  PUSH BX
  004b:0787  LES BX,[BP + 0x8]
  004b:078a  PUSH ES
  004b:078b  PUSH BX
  004b:078c  CALLF 0x004b:01c8
  004b:0791  MOV word ptr [BP + -0x6],AX
  004b:0794  MOV CX,0x2
  004b:0797  CMP AX,CX
  004b:0799  JNZ 0x004b:07a6
  004b:079b  LES BX,[BP + 0x4]
  004b:079e  MOV byte ptr ES:[BX],0x0
  004b:07a2  MOV AX,CX
  004b:07a4  JMP 0x004b:07b9
  004b:07a6  LES BX,[BP + 0xe]
  004b:07a9  PUSH ES
  004b:07aa  PUSH BX
  004b:07ab  PUSH word ptr [BP + 0xc]
  004b:07ae  LES BX,[BP + 0x4]
  004b:07b1  PUSH ES
  004b:07b2  PUSH BX
  004b:07b3  CALL 0x004b:06f3
  004b:07b6  MOV word ptr [BP + -0x6],AX
  004b:07b9  MOV SP,BP
  004b:07bb  POP BP
  004b:07bc  RET 0xe

FUN_004b_07bf:
  004b:07bf  PUSH BP
  004b:07c0  MOV BP,SP
  004b:07c2  SUB SP,0xe
  004b:07c5  MOV byte ptr [BP + -0xa],0x0
  004b:07c9  LES BX,[BP + 0xa]
  004b:07cc  MOV AX,word ptr ES:[BX + 0x6]
  004b:07d0  MOV word ptr [BP + -0x2],AX
  004b:07d3  MOV word ptr [BP + -0x4],AX
  004b:07d6  MOV word ptr [BP + -0x6],0xffff
  004b:07db  LES BX,[BP + 0xa]
  004b:07de  MOV AX,word ptr [BP + -0x2]
  004b:07e1  CMP word ptr ES:[BX + 0x4],AX
  004b:07e5  JA 0x004b:07ea
  004b:07e7  JMP 0x004b:08d3
  004b:07ea  MOV SI,AX
  004b:07ec  MOV AL,byte ptr ES:[BX + SI + 0x8]
  004b:07f0  MOV byte ptr [BP + -0xb],AL
  004b:07f3  MOV CL,0x3
  004b:07f5  MUL CL
  004b:07f7  LES BX,[BP + 0x6]
  004b:07fa  MOV SI,AX
  004b:07fc  MOV AL,byte ptr ES:[BX + SI + 0x1]
  004b:0800  MOV byte ptr [BP + -0xc],AL
  004b:0803  CMP byte ptr [BP + -0xb],0x20
  004b:0807  JNZ 0x004b:080f
  004b:0809  MOV byte ptr [BP + -0xd],0x0
  004b:080d  JMP 0x004b:084c
  004b:080f  CMP byte ptr [BP + -0xc],0x7
  004b:0813  JNZ 0x004b:0848
  004b:0815  MOV AX,word ptr [BP + -0x2]
  004b:0818  INC AX
  004b:0819  LES BX,[BP + 0xa]
  004b:081c  CMP AX,word ptr ES:[BX + 0x4]
  004b:0820  JNC 0x004b:083c
  004b:0822  LES BX,[BP + 0xa]
  004b:0825  MOV SI,word ptr [BP + -0x2]
  004b:0828  MOV AL,byte ptr ES:[BX + SI + 0x9]
  004b:082c  MOV CL,0x3
  004b:082e  MUL CL
  004b:0830  MOV SI,AX
  004b:0832  LES BX,[BP + 0x6]
  004b:0835  CMP byte ptr ES:[BX + SI + 0x1],0x7
  004b:083a  JZ 0x004b:0842
  004b:083c  MOV byte ptr [BP + -0xd],0x2
  004b:0840  JMP 0x004b:084c
  004b:0842  MOV byte ptr [BP + -0xd],0x3
  004b:0846  JMP 0x004b:084c
  004b:0848  MOV byte ptr [BP + -0xd],0x1
  004b:084c  MOV AL,byte ptr [BP + -0xa]
  004b:084f  MOV byte ptr [BP + -0x9],AL
  004b:0852  MOV CL,0x8
  004b:0854  MUL CL
  004b:0856  MOV CL,byte ptr [BP + -0xd]
  004b:0859  MOV CH,0x0
  004b:085b  MOV BX,AX
  004b:085d  MOV SI,CX
  004b:085f  MOV DL,byte ptr [BX + SI + 0xfe]
  004b:0863  MOV byte ptr [BP + -0xa],DL
  004b:0866  MOV AL,byte ptr [BX + SI + 0x102]
  004b:086a  MOV byte ptr [BP + -0xe],AL
  004b:086d  CMP AL,0x5
  004b:086f  JNC 0x004b:08cd
  004b:0871  MOV AH,0x0
  004b:0873  SHL AX,0x1
  004b:0875  MOV BX,AX
  004b:0877  JMP word ptr CS:[BX + 0x87c]
  004b:0886  MOV AX,word ptr [BP + -0x4]
  004b:0889  MOV word ptr [BP + -0x6],AX
  004b:088c  JMP 0x004b:08cd
  004b:088e  MOV AL,byte ptr [BP + -0xb]
  004b:0891  LES BX,[BP + 0xa]
  004b:0894  MOV SI,word ptr [BP + -0x4]
  004b:0897  MOV byte ptr ES:[BX + SI + 0x8],AL
  004b:089b  INC word ptr [BP + -0x4]
  004b:089e  JMP 0x004b:08cd
  004b:08a0  MOV AL,byte ptr [BP + -0xb]
  004b:08a3  LES BX,[BP + 0xa]
  004b:08a6  MOV SI,word ptr [BP + -0x4]
  004b:08a9  MOV byte ptr ES:[BX + SI + 0x8],AL
  004b:08ad  INC SI
  004b:08ae  MOV word ptr [BP + -0x4],SI
  004b:08b1  MOV word ptr [BP + -0x6],SI
  004b:08b4  INC word ptr [BP + -0x2]
  004b:08b7  JMP 0x004b:08cd
  004b:08b9  MOV AL,byte ptr [BP + -0xb]
  004b:08bc  LES BX,[BP + 0xa]
  004b:08bf  MOV SI,word ptr [BP + -0x4]
  004b:08c2  MOV byte ptr ES:[BX + SI + 0x8],AL
  004b:08c6  INC SI
  004b:08c7  MOV word ptr [BP + -0x4],SI
  004b:08ca  MOV word ptr [BP + -0x6],SI
  004b:08cd  INC word ptr [BP + -0x2]
  004b:08d0  JMP 0x004b:07db
  004b:08d3  CMP word ptr [BP + -0x6],-0x1
  004b:08d7  JNZ 0x004b:0905
  004b:08d9  CMP byte ptr [BP + 0x4],0xff
  004b:08dd  JNZ 0x004b:08ee
  004b:08df  LES BX,[BP + 0xa]
  004b:08e2  MOV word ptr ES:[BX + 0x2],0x0
  004b:08e8  MOV AX,word ptr ES:[BX + 0x6]
  004b:08ec  JMP 0x004b:0917
  004b:08ee  LES BX,[BP + 0xa]
  004b:08f1  MOV AX,word ptr ES:[BX + 0x4]
  004b:08f5  MOV CX,word ptr ES:[BX + 0x6]
  004b:08f9  CMP AX,CX
  004b:08fb  JC 0x004b:091b
  004b:08fd  SUB AX,CX
  004b:08ff  MOV word ptr ES:[BX + 0x2],AX
  004b:0903  JMP 0x004b:091b
  004b:0905  MOV AX,word ptr [BP + -0x6]
  004b:0908  LES BX,[BP + 0xa]
  004b:090b  SUB AX,word ptr ES:[BX + 0x6]
  004b:090f  MOV word ptr ES:[BX + 0x2],AX
  004b:0913  MOV AX,word ptr [BP + -0x6]
  004b:0916  DEC AX
  004b:0917  MOV word ptr ES:[BX + 0x4],AX
  004b:091b  MOV AX,0x2
  004b:091e  MOV SP,BP
  004b:0920  POP BP
  004b:0921  RET 0xa

FUN_004b_0924:
  004b:0924  PUSH BP
  004b:0925  MOV BP,SP
  004b:0927  SUB SP,0xe
  004b:092a  LES BX,[BP + 0x6]
  004b:092d  PUSH ES
  004b:092e  PUSH BX
  004b:092f  MOV AX,0x235
  004b:0932  PUSH DS
  004b:0933  PUSH AX
  004b:0934  MOV AL,0x42
  004b:0936  PUSH AX
  004b:0937  LEA AX,[BP + -0xd]
  004b:093a  PUSH SS
  004b:093b  PUSH AX
  004b:093c  CALLF 0x0019:0239
  004b:0941  MOV word ptr [BP + -0xc],AX
  004b:0944  CMP AX,-0x1
  004b:0947  JLE 0x004b:0975
  004b:0949  LES BX,[BP + 0x6]
  004b:094c  LES AX,ES:[BX + 0x2]
  004b:0950  MOV word ptr [BP + -0x4],AX
  004b:0953  MOV word ptr [BP + -0x2],ES
  004b:0956  LES BX,[BP + 0x6]
  004b:0959  LES BX,ES:[BX + 0x24]
  004b:095d  MOV word ptr [BP + -0x8],BX
  004b:0960  MOV word ptr [BP + -0x6],ES
  004b:0963  MOV SI,word ptr ES:[BX + 0x4]
  004b:0967  MOV AL,byte ptr ES:[BX + SI + 0x8]
  004b:096b  MOV byte ptr [BP + -0xe],AL
  004b:096e  CMP AL,0xa
  004b:0970  JC 0x004b:0978
  004b:0972  MOV AX,0xfefa
  004b:0975  JMP 0x004b:0a16
  004b:0978  MOV AL,byte ptr [BP + -0xe]
  004b:097b  LES BX,[BP + -0x4]
  004b:097e  MOV byte ptr ES:[BX + 0x2],AL
  004b:0982  MOV AH,0x0
  004b:0984  MOV BX,AX
  004b:0986  MOV BL,byte ptr [BX + 0xf4]
  004b:098a  MOV BH,0x0
  004b:098c  SHL BX,0x1
  004b:098e  JMP word ptr CS:[BX + 0x993]
  004b:099f  LES BX,[BP + 0x6]
  004b:09a2  PUSH ES
  004b:09a3  PUSH BX
  004b:09a4  LES BX,[BP + -0x4]
  004b:09a7  LEA AX,[BX + 0x18]
  004b:09aa  JMP 0x004b:09b7
  004b:09ac  LES BX,[BP + 0x6]
  004b:09af  PUSH ES
  004b:09b0  PUSH BX
  004b:09b1  LES BX,[BP + -0x4]
  004b:09b4  LEA AX,[BX + 0x1c]
  004b:09b7  PUSH ES
  004b:09b8  PUSH AX
  004b:09b9  CALLF 0x004b:01c8
  004b:09be  JMP 0x004b:0a09
  004b:09c0  LES BX,[BP + 0x6]
  004b:09c3  PUSH ES
  004b:09c4  PUSH BX
  004b:09c5  PUSH word ptr [BP + -0xd]
  004b:09c8  LES BX,[BP + -0x4]
  004b:09cb  LEA AX,[BX + 0x20]
  004b:09ce  PUSH ES
  004b:09cf  PUSH AX
  004b:09d0  LES BX,[BP + -0x4]
  004b:09d3  LEA AX,[BX + 0x28]
  004b:09d6  JMP 0x004b:09ee
  004b:09d8  LES BX,[BP + 0x6]
  004b:09db  PUSH ES
  004b:09dc  PUSH BX
  004b:09dd  PUSH word ptr [BP + -0xd]
  004b:09e0  LES BX,[BP + -0x4]
  004b:09e3  LEA AX,[BX + 0x24]
  004b:09e6  PUSH ES
  004b:09e7  PUSH AX
  004b:09e8  LES BX,[BP + -0x4]
  004b:09eb  LEA AX,[BX + 0x29]
  004b:09ee  PUSH ES
  004b:09ef  PUSH AX
  004b:09f0  CALL 0x004b:076f
  004b:09f3  JMP 0x004b:0a09
  004b:09f5  LES BX,[BP + -0x8]
  004b:09f8  PUSH ES
  004b:09f9  PUSH BX
  004b:09fa  LES BX,[BP + 0x6]
  004b:09fd  LES BX,ES:[BX + 0x16]
  004b:0a01  PUSH ES
  004b:0a02  PUSH BX
  004b:0a03  PUSH word ptr [BP + 0x4]
  004b:0a06  CALL 0x004b:07bf
  004b:0a09  MOV word ptr [BP + -0xc],AX
  004b:0a0c  JMP 0x004b:0a13
  004b:0a0e  MOV word ptr [BP + -0xc],0x2
  004b:0a13  MOV AX,word ptr [BP + -0xc]
  004b:0a16  MOV SP,BP
  004b:0a18  POP BP
  004b:0a19  RET 0x6

DEINPT_08_MAY_84_0a1c:
  004b:0a1c  PUSH DS
  004b:0a1d  MOV DS,word ptr CS:[0x0]
  004b:0a22  PUSH BP
  004b:0a23  MOV BP,SP
  004b:0a25  SUB SP,0x18
  004b:0a28  LES BX,[BP + 0x8]
  004b:0a2b  LES AX,ES:[BX + 0x2]
  004b:0a2f  MOV word ptr [BP + -0x4],AX
  004b:0a32  MOV word ptr [BP + -0x2],ES
  004b:0a35  LES BX,[BP + 0x8]
  004b:0a38  LES AX,ES:[BX + 0x24]
  004b:0a3c  MOV word ptr [BP + -0x8],AX
  004b:0a3f  MOV word ptr [BP + -0x6],ES
  004b:0a42  MOV word ptr [BP + -0x16],0xffff
  004b:0a47  MOV AX,word ptr [BP + -0x16]
  004b:0a4a  CMP AX,-0x1
  004b:0a4d  JG 0x004b:0a77
  004b:0a4f  CMP AX,0xfd9d
  004b:0a52  JZ 0x004b:0a77
  004b:0a54  LES BX,[BP + 0x8]
  004b:0a57  PUSH ES
  004b:0a58  PUSH BX
  004b:0a59  LEA AX,[BP + -0x17]
  004b:0a5c  PUSH SS
  004b:0a5d  PUSH AX
  004b:0a5e  MOV AL,0x0
  004b:0a60  PUSH AX
  004b:0a61  CALLF 0x004d:0002
  004b:0a66  MOV word ptr [BP + -0x16],AX
  004b:0a69  CMP AX,-0x1
  004b:0a6c  JG 0x004b:0a47
  004b:0a6e  LES BX,[BP + 0x8]
  004b:0a71  PUSH ES
  004b:0a72  PUSH BX
  004b:0a73  PUSH AX
  004b:0a74  JMP 0x004b:0c0e
  004b:0a77  CMP word ptr [BP + -0x16],0xfd9d
  004b:0a7c  JNZ 0x004b:0a99
  004b:0a7e  MOV AX,0x0
  004b:0a81  LES BX,[BP + -0x8]
  004b:0a84  MOV word ptr ES:[BX + 0x6],AX
  004b:0a88  MOV word ptr ES:[BX + 0x2],0x1
  004b:0a8e  MOV word ptr ES:[BX + 0x4],AX
  004b:0a92  MOV byte ptr ES:[BX + 0x8],0x7
  004b:0a97  JMP 0x004b:0acc
  004b:0a99  LES BX,[BP + -0x8]
  004b:0a9c  MOV SI,word ptr ES:[BX + 0x4]
  004b:0aa0  CMP byte ptr ES:[BX + SI + 0x8],0x6
  004b:0aa5  JNZ 0x004b:0acc
  004b:0aa7  MOV AX,0x1
  004b:0aaa  CMP word ptr ES:[BX + 0x2],AX
  004b:0aae  JBE 0x004b:0acc
  004b:0ab0  LES BX,[BP + 0x8]
  004b:0ab3  PUSH ES
  004b:0ab4  PUSH BX
  004b:0ab5  MOV CX,0x244
  004b:0ab8  PUSH DS
  004b:0ab9  PUSH CX
  004b:0aba  PUSH AX
  004b:0abb  CALLF 0x004d:0a10
  004b:0ac0  LES BX,[BP + -0x8]
  004b:0ac3  MOV SI,word ptr ES:[BX + 0x4]
  004b:0ac7  MOV byte ptr ES:[BX + SI + 0x8],0x4
  004b:0acc  LES BX,[BP + 0x8]
  004b:0acf  PUSH ES
  004b:0ad0  PUSH BX
  004b:0ad1  CALLF 0x004b:0002
  004b:0ad6  LES BX,[BP + 0x8]
  004b:0ad9  PUSH ES
  004b:0ada  PUSH BX
  004b:0adb  CALLF 0x004f:0002
  004b:0ae0  LES BX,[BP + -0x8]
  004b:0ae3  MOV SI,word ptr ES:[BX + 0x4]
  004b:0ae7  CMP byte ptr ES:[BX + SI + 0x8],0xd9
  004b:0aec  JNZ 0x004b:0b2f
  004b:0aee  LES BX,[BP + -0x4]
  004b:0af1  LES BX,ES:[BX + 0x6a]
  004b:0af5  PUSH ES
  004b:0af6  PUSH BX
  004b:0af7  MOV AL,[0xde]
  004b:0afa  MOV AH,0x0
  004b:0afc  PUSH AX
  004b:0afd  LEA AX,[BP + -0xa]
  004b:0b00  PUSH SS
  004b:0b01  PUSH AX
  004b:0b02  MOV AX,0xd0
  004b:0b05  PUSH DS
  004b:0b06  PUSH AX
  004b:0b07  CALLF 0x01f4:002d
  004b:0b0c  CMP AX,-0x1
  004b:0b0f  JG 0x004b:0b1f
  004b:0b11  LES BX,[BP + 0x8]
  004b:0b14  PUSH ES
  004b:0b15  PUSH BX
  004b:0b16  MOV AX,0xfeb2
  004b:0b19  PUSH AX
  004b:0b1a  CALLF 0x0182:0002
  004b:0b1f  LES BX,[BP + 0x8]
  004b:0b22  PUSH ES
  004b:0b23  PUSH BX
  004b:0b24  MOV AL,0x0
  004b:0b26  PUSH AX
  004b:0b27  CALLF 0x00b7:012a
  004b:0b2c  JMP 0x004b:0a42
  004b:0b2f  LES BX,[BP + -0x8]
  004b:0b32  MOV AX,word ptr ES:[BX + 0x6]
  004b:0b36  MOV word ptr [BP + -0xc],AX
  004b:0b39  MOV AX,word ptr ES:[BX + 0x2]
  004b:0b3d  MOV word ptr [BP + -0xe],AX
  004b:0b40  LES BX,[BP + -0x4]
  004b:0b43  CMP byte ptr ES:[BX + 0x1],0x4
  004b:0b48  JNZ 0x004b:0b57
  004b:0b4a  CMP byte ptr ES:[BX + 0x3],0x0
  004b:0b4f  JNZ 0x004b:0b57
  004b:0b51  MOV byte ptr [BP + -0x18],0xff
  004b:0b55  JMP 0x004b:0b5b
  004b:0b57  MOV byte ptr [BP + -0x18],0x0
  004b:0b5b  LES BX,[BP + 0x8]
  004b:0b5e  PUSH ES
  004b:0b5f  PUSH BX
  004b:0b60  PUSH word ptr [BP + -0x18]
  004b:0b63  CALL 0x004b:0924
  004b:0b66  MOV word ptr [BP + -0x16],AX
  004b:0b69  CMP AX,0xfefa
  004b:0b6c  JZ 0x004b:0bb5
  004b:0b6e  CMP byte ptr [BP + -0x17],0x0
  004b:0b72  JNZ 0x004b:0bb5
  004b:0b74  LES BX,[BP + -0x4]
  004b:0b77  LES BX,ES:[BX + 0x6a]
  004b:0b7b  PUSH ES
  004b:0b7c  PUSH BX
  004b:0b7d  LES BX,[BP + -0x4]
  004b:0b80  MOV AL,byte ptr ES:[BX + 0x2]
  004b:0b84  MOV CL,0x10
  004b:0b86  MUL CL
  004b:0b88  MOV SI,AX
  004b:0b8a  MOV DL,byte ptr [SI + 0x3e]
  004b:0b8d  MOV DH,0x0
  004b:0b8f  PUSH DX
  004b:0b90  LEA DX,[BP + -0xa]
  004b:0b93  PUSH SS
  004b:0b94  PUSH DX
  004b:0b95  LEA AX,[SI + 0x30]
  004b:0b98  PUSH DS
  004b:0b99  PUSH AX
  004b:0b9a  CALLF 0x01f4:002d
  004b:0b9f  MOV word ptr [BP + -0x14],AX
  004b:0ba2  CMP AX,-0x1
  004b:0ba5  JG 0x004b:0bb5
  004b:0ba7  LES BX,[BP + 0x8]
  004b:0baa  PUSH ES
  004b:0bab  PUSH BX
  004b:0bac  MOV AX,0xfeb2
  004b:0baf  PUSH AX
  004b:0bb0  CALLF 0x0182:0002
  004b:0bb5  CMP word ptr [BP + -0x16],0x2
  004b:0bb9  JL 0x004b:0c06
  004b:0bbb  LES BX,[BP + -0x8]
  004b:0bbe  MOV AX,word ptr ES:[BX + 0x6]
  004b:0bc2  MOV word ptr [BP + -0x10],AX
  004b:0bc5  MOV AX,word ptr ES:[BX + 0x2]
  004b:0bc9  MOV word ptr [BP + -0x12],AX
  004b:0bcc  MOV AX,word ptr [BP + -0xc]
  004b:0bcf  MOV word ptr ES:[BX + 0x6],AX
  004b:0bd3  MOV AX,word ptr [BP + -0xe]
  004b:0bd6  MOV word ptr ES:[BX + 0x2],AX
  004b:0bda  LES BX,[BP + 0x8]
  004b:0bdd  PUSH ES
  004b:0bde  PUSH BX
  004b:0bdf  MOV AL,0xff
  004b:0be1  PUSH AX
  004b:0be2  CALLF 0x0057:0808
  004b:0be7  MOV AX,word ptr [BP + -0x10]
  004b:0bea  LES BX,[BP + -0x8]
  004b:0bed  MOV word ptr ES:[BX + 0x6],AX
  004b:0bf1  MOV AX,word ptr [BP + -0x12]
  004b:0bf4  MOV word ptr ES:[BX + 0x2],AX
  004b:0bf8  LES BX,[BP + -0x4]
  004b:0bfb  MOV AL,byte ptr ES:[BX + 0x2]
  004b:0bff  MOV SP,BP
  004b:0c01  POP BP
  004b:0c02  POP DS
  004b:0c03  RETF 0x4
  004b:0c06  LES BX,[BP + 0x8]
  004b:0c09  PUSH ES
  004b:0c0a  PUSH BX
  004b:0c0b  PUSH word ptr [BP + -0x16]
  004b:0c0e  CALLF 0x0182:0002
  004b:0c13  JMP 0x004b:0a47

DEINPT_08_MAY_84_0c16:
  004b:0c16  PUSH DS
  004b:0c17  MOV DS,word ptr CS:[0x0]
  004b:0c1c  PUSH BP
  004b:0c1d  MOV BP,SP
  004b:0c1f  SUB SP,0x2c
  004b:0c22  LES BX,[BP + 0x8]
  004b:0c25  PUSH ES
  004b:0c26  PUSH BX
  004b:0c27  CALLF 0x010a:0002
  004b:0c2c  MOV word ptr [BP + -0x24],AX
  004b:0c2f  CMP AX,-0x1
  004b:0c32  JG 0x004b:0c3f
  004b:0c34  LES BX,[BP + 0x8]
  004b:0c37  PUSH ES
  004b:0c38  PUSH BX
  004b:0c39  PUSH AX
  004b:0c3a  CALLF 0x0182:0002
  004b:0c3f  LES BX,[BP + 0x8]
  004b:0c42  LES AX,ES:[BX + 0x2]
  004b:0c46  MOV word ptr [BP + -0x4],AX
  004b:0c49  MOV word ptr [BP + -0x2],ES
  004b:0c4c  LES BX,[BP + 0x8]
  004b:0c4f  LES AX,ES:[BX + 0x24]
  004b:0c53  MOV word ptr [BP + -0x8],AX
  004b:0c56  MOV word ptr [BP + -0x6],ES
  004b:0c59  LES BX,[BP + 0x8]
  004b:0c5c  LES AX,ES:[BX + 0x16]
  004b:0c60  MOV word ptr [BP + -0x10],AX
  004b:0c63  MOV word ptr [BP + -0xe],ES
  004b:0c66  LES BX,[BP + 0x8]
  004b:0c69  LES AX,ES:[BX + 0xf1]
  004b:0c6e  MOV word ptr [BP + -0x14],AX
  004b:0c71  MOV word ptr [BP + -0x12],ES
  004b:0c74  LES BX,[BP + -0x4]
  004b:0c77  CMP byte ptr ES:[BX],0xff
  004b:0c7b  JNZ 0x004b:0c82
  004b:0c7d  MOV AX,0x0
  004b:0c80  JMP 0x004b:0c85
  004b:0c82  MOV AX,0x18
  004b:0c85  MOV word ptr [BP + -0xc],AX
  004b:0c88  MOV word ptr [BP + -0xa],DS
  004b:0c8b  LES BX,[BP + -0x10]
  004b:0c8e  MOV AL,byte ptr ES:[BX + 0x61]
  004b:0c92  MOV byte ptr [BP + -0x26],AL
  004b:0c95  MOV AL,byte ptr ES:[BX + 0x62]
  004b:0c99  MOV byte ptr [BP + -0x27],AL
  004b:0c9c  MOV byte ptr ES:[BX + 0x61],0x81
  004b:0ca1  MOV byte ptr ES:[BX + 0x62],0x1
  004b:0ca6  LES BX,[BP + 0x8]
  004b:0ca9  PUSH ES
  004b:0caa  PUSH BX
  004b:0cab  MOV AX,0x245
  004b:0cae  PUSH DS
  004b:0caf  PUSH AX
  004b:0cb0  MOV AL,0x42
  004b:0cb2  PUSH AX
  004b:0cb3  LEA AX,[BP + -0x29]
  004b:0cb6  PUSH SS
  004b:0cb7  PUSH AX
  004b:0cb8  CALLF 0x0019:0239
  004b:0cbd  MOV word ptr [BP + -0x24],AX
  004b:0cc0  CMP AX,-0x1
  004b:0cc3  JG 0x004b:0cc9
  004b:0cc5  MOV byte ptr [BP + -0x29],0x0
  004b:0cc9  CMP byte ptr [BP + -0x29],0xff
  004b:0ccd  JNZ 0x004b:0cd9
  004b:0ccf  LES BX,[BP + 0x8]
  004b:0cd2  PUSH ES
  004b:0cd3  PUSH BX
  004b:0cd4  CALLF 0x0057:030c
  004b:0cd9  LES BX,[BP + 0x8]
  004b:0cdc  PUSH ES
  004b:0cdd  PUSH BX
  004b:0cde  CALLF 0x005f:07e3
  004b:0ce3  MOV word ptr [BP + -0x24],AX
  004b:0ce6  CMP AX,-0x1
  004b:0ce9  JG 0x004b:0cf6
  004b:0ceb  LES BX,[BP + 0x8]
  004b:0cee  PUSH ES
  004b:0cef  PUSH BX
  004b:0cf0  PUSH AX
  004b:0cf1  CALLF 0x0182:0002
  004b:0cf6  LES BX,[BP + 0x8]
  004b:0cf9  MOV byte ptr ES:[BX + 0x119],0x0
  004b:0cff  LES BX,[BP + -0x8]
  004b:0d02  MOV byte ptr ES:[BX + 0x8],0x6
  004b:0d07  MOV byte ptr [BP + -0x2a],0x0
  004b:0d0b  LES BX,[BP + -0x8]
  004b:0d0e  MOV AL,byte ptr ES:[BX + 0x8]
  004b:0d12  CMP AL,0x20
  004b:0d14  JZ 0x004b:0d29
  004b:0d16  CMP AL,0x6
  004b:0d18  JZ 0x004b:0d29
  004b:0d1a  CMP byte ptr [BP + -0x2a],0xff
  004b:0d1e  JZ 0x004b:0d29
  004b:0d20  CMP word ptr [BP + -0x24],-0x1
  004b:0d24  JLE 0x004b:0d29
  004b:0d26  JMP 0x004b:0eed
  004b:0d29  CMP word ptr [BP + -0x24],0xfd9d
  004b:0d2e  JNZ 0x004b:0d33
  004b:0d30  JMP 0x004b:0eed
  004b:0d33  MOV byte ptr [BP + -0x2a],0x0
  004b:0d37  MOV word ptr [BP + -0x24],0x2
  004b:0d3c  LES BX,[BP + -0x8]
  004b:0d3f  MOV AL,byte ptr ES:[BX + 0x8]
  004b:0d43  CMP AL,0x6
  004b:0d45  JZ 0x004b:0d4b
  004b:0d47  CMP AL,0x7
  004b:0d49  JNZ 0x004b:0d68
  004b:0d4b  LES BX,[BP + -0x4]
  004b:0d4e  LES BX,ES:[BX + 0x6a]
  004b:0d52  PUSH ES
  004b:0d53  PUSH BX
  004b:0d54  LES BX,[BP + -0xc]
  004b:0d57  MOV AL,byte ptr ES:[BX]
  004b:0d5a  MOV AH,0x0
  004b:0d5c  PUSH AX
  004b:0d5d  LEA AX,[BP + -0x1a]
  004b:0d60  PUSH SS
  004b:0d61  PUSH AX
  004b:0d62  LEA AX,[BX + 0x1]
  004b:0d65  PUSH ES
  004b:0d66  JMP 0x004b:0d88
  004b:0d68  LES BX,[BP + -0x8]
  004b:0d6b  CMP byte ptr ES:[BX + 0x8],0x20
  004b:0d70  JNZ 0x004b:0d91
  004b:0d72  LES BX,[BP + -0x4]
  004b:0d75  LES BX,ES:[BX + 0x6a]
  004b:0d79  PUSH ES
  004b:0d7a  PUSH BX
  004b:0d7b  MOV AX,0x1
  004b:0d7e  PUSH AX
  004b:0d7f  LEA AX,[BP + -0x1a]
  004b:0d82  PUSH SS
  004b:0d83  PUSH AX
  004b:0d84  MOV AX,0x254
  004b:0d87  PUSH DS
  004b:0d88  PUSH AX
  004b:0d89  CALLF 0x01f4:002d
  004b:0d8e  MOV word ptr [BP + -0x24],AX
  004b:0d91  CMP word ptr [BP + -0x24],-0x1
  004b:0d95  JG 0x004b:0da5
  004b:0d97  LES BX,[BP + 0x8]
  004b:0d9a  PUSH ES
  004b:0d9b  PUSH BX
  004b:0d9c  MOV AX,0xfeb2
  004b:0d9f  PUSH AX
  004b:0da0  CALLF 0x0182:0002
  004b:0da5  LES BX,[BP + 0x8]
  004b:0da8  PUSH ES
  004b:0da9  PUSH BX
  004b:0daa  LEA AX,[BP + -0x28]
  004b:0dad  PUSH SS
  004b:0dae  PUSH AX
  004b:0daf  PUSH word ptr [BP + -0x29]
  004b:0db2  CALLF 0x004d:0002
  004b:0db7  MOV word ptr [BP + -0x24],AX
  004b:0dba  CMP AX,0x2
  004b:0dbd  JGE 0x004b:0dc2
  004b:0dbf  JMP 0x004b:0ed7
  004b:0dc2  LES BX,[BP + -0x4]
  004b:0dc5  MOV AL,0xff
  004b:0dc7  CMP byte ptr ES:[BX],AL
  004b:0dca  JNZ 0x004b:0e2f
  004b:0dcc  MOV byte ptr [BP + -0x2a],AL
  004b:0dcf  LES BX,[BP + -0x8]
  004b:0dd2  MOV SI,word ptr ES:[BX + 0x4]
  004b:0dd6  MOV AL,byte ptr ES:[BX + SI + 0x8]
  004b:0dda  MOV byte ptr [BP + -0x2b],AL
  004b:0ddd  CMP AL,0x6
  004b:0ddf  JNZ 0x004b:0e15
  004b:0de1  MOV AX,0x1
  004b:0de4  CMP word ptr ES:[BX + 0x2],AX
  004b:0de8  JBE 0x004b:0e15
  004b:0dea  LES BX,[BP + 0x8]
  004b:0ded  MOV CL,byte ptr ES:[BX + 0x119]
  004b:0df2  RCR CL,0x1
  004b:0df4  JNC 0x004b:0e27
  004b:0df6  PUSH ES
  004b:0df7  PUSH BX
  004b:0df8  MOV CX,0x255
  004b:0dfb  PUSH DS
  004b:0dfc  PUSH CX
  004b:0dfd  PUSH AX
  004b:0dfe  CALLF 0x004d:0a10
  004b:0e03  LES BX,[BP + -0x8]
  004b:0e06  MOV SI,word ptr ES:[BX + 0x4]
  004b:0e0a  MOV AL,0x4
  004b:0e0c  MOV byte ptr ES:[BX + SI + 0x8],AL
  004b:0e10  MOV byte ptr [BP + -0x2b],AL
  004b:0e13  JMP 0x004b:0e2b
  004b:0e15  CMP byte ptr [BP + -0x2b],0xd9
  004b:0e19  JNZ 0x004b:0e21
  004b:0e1b  MOV byte ptr [BP + -0x2a],0xff
  004b:0e1f  JMP 0x004b:0e2b
  004b:0e21  CMP byte ptr [BP + -0x2b],0xa
  004b:0e25  JC 0x004b:0e2b
  004b:0e27  MOV byte ptr [BP + -0x2a],0x0
  004b:0e2b  CMP byte ptr [BP + -0x2a],0xff
  004b:0e2f  JNZ 0x004b:0e9a
  004b:0e31  LES BX,[BP + 0x8]
  004b:0e34  PUSH ES
  004b:0e35  PUSH BX
  004b:0e36  CALLF 0x004b:0002
  004b:0e3b  LES BX,[BP + 0x8]
  004b:0e3e  PUSH ES
  004b:0e3f  PUSH BX
  004b:0e40  CALLF 0x004f:0002
  004b:0e45  CMP byte ptr [BP + -0x2b],0xd9
  004b:0e49  JNZ 0x004b:0e9c
  004b:0e4b  LES BX,[BP + -0x4]
  004b:0e4e  LES BX,ES:[BX + 0x6a]
  004b:0e52  PUSH ES
  004b:0e53  PUSH BX
  004b:0e54  MOV AX,0xa
  004b:0e57  PUSH AX
  004b:0e58  LEA AX,[BP + -0x1a]
  004b:0e5b  PUSH SS
  004b:0e5c  PUSH AX
  004b:0e5d  MOV AX,0x256
  004b:0e60  PUSH DS
  004b:0e61  PUSH AX
  004b:0e62  CALLF 0x01f4:002d
  004b:0e67  CMP AX,-0x1
  004b:0e6a  JG 0x004b:0e73
  004b:0e6c  MOV word ptr [BP + -0x24],0xfeb2
  004b:0e71  JMP 0x004b:0e78
  004b:0e73  MOV word ptr [BP + -0x24],0x2
  004b:0e78  LES BX,[BP + 0x8]
  004b:0e7b  PUSH ES
  004b:0e7c  PUSH BX
  004b:0e7d  MOV AL,0xff
  004b:0e7f  PUSH AX
  004b:0e80  CALLF 0x00b7:012a
  004b:0e85  LES BX,[BP + 0x8]
  004b:0e88  PUSH ES
  004b:0e89  PUSH BX
  004b:0e8a  MOV AL,0xff
  004b:0e8c  PUSH AX
  004b:0e8d  CALLF 0x0057:0669
  004b:0e92  LES BX,[BP + -0x8]
  004b:0e95  MOV byte ptr ES:[BX + 0x8],0x6
  004b:0e9a  JMP 0x004b:0ed7
  004b:0e9c  LES BX,[BP + -0x8]
  004b:0e9f  MOV AX,word ptr ES:[BX + 0x6]
  004b:0ea3  MOV word ptr [BP + -0x1c],AX
  004b:0ea6  MOV AX,word ptr ES:[BX + 0x2]
  004b:0eaa  MOV word ptr [BP + -0x1e],AX
  004b:0ead  LES BX,[BP + 0x8]
  004b:0eb0  PUSH ES
  004b:0eb1  PUSH BX
  004b:0eb2  MOV AL,0xff
  004b:0eb4  PUSH AX
  004b:0eb5  CALL 0x004b:0924
  004b:0eb8  MOV word ptr [BP + -0x24],AX
  004b:0ebb  CMP AX,0x2
  004b:0ebe  JL 0x004b:0ed7
  004b:0ec0  LES BX,[BP + 0x8]
  004b:0ec3  PUSH ES
  004b:0ec4  PUSH BX
  004b:0ec5  PUSH word ptr [BP + -0x2b]
  004b:0ec8  PUSH word ptr [BP + -0x28]
  004b:0ecb  PUSH word ptr [BP + -0x1c]
  004b:0ece  PUSH word ptr [BP + -0x1e]
  004b:0ed1  CALL 0x004b:119d
  004b:0ed4  MOV word ptr [BP + -0x24],AX
  004b:0ed7  MOV AX,word ptr [BP + -0x24]
  004b:0eda  CMP AX,-0x1
  004b:0edd  JG 0x004b:0eea
  004b:0edf  LES BX,[BP + 0x8]
  004b:0ee2  PUSH ES
  004b:0ee3  PUSH BX
  004b:0ee4  PUSH AX
  004b:0ee5  CALLF 0x0182:0002
  004b:0eea  JMP 0x004b:0d0b
  004b:0eed  LES BX,[BP + 0x8]
  004b:0ef0  PUSH ES
  004b:0ef1  PUSH BX
  004b:0ef2  CALLF 0x004b:0002
  004b:0ef7  LES BX,[BP + 0x8]
  004b:0efa  PUSH ES
  004b:0efb  PUSH BX
  004b:0efc  LEA AX,[BP + -0x22]
  004b:0eff  PUSH SS
  004b:0f00  PUSH AX
  004b:0f01  CALLF 0x004f:04a8
  004b:0f06  LES BX,[BP + 0x8]
  004b:0f09  PUSH ES
  004b:0f0a  PUSH BX
  004b:0f0b  CALLF 0x004f:0002
  004b:0f10  LES BX,[BP + -0x8]
  004b:0f13  PUSH ES
  004b:0f14  PUSH BX
  004b:0f15  CALLF 0x0184:0002
  004b:0f1a  CMP word ptr [BP + -0x24],0x2
  004b:0f1e  JL 0x004b:0f34
  004b:0f20  LES BX,[BP + 0x8]
  004b:0f23  PUSH ES
  004b:0f24  PUSH BX
  004b:0f25  LEA AX,[BP + -0x25]
  004b:0f28  PUSH SS
  004b:0f29  PUSH AX
  004b:0f2a  CALLF 0x0059:0611
  004b:0f2f  MOV word ptr [BP + -0x24],AX
  004b:0f32  JMP 0x004b:0f44
  004b:0f34  CMP word ptr [BP + -0x24],0xfd9d
  004b:0f39  JNZ 0x004b:0f44
  004b:0f3b  MOV byte ptr [BP + -0x25],0xff
  004b:0f3f  MOV word ptr [BP + -0x24],0x2
  004b:0f44  CMP word ptr [BP + -0x24],0x2
  004b:0f48  JL 0x004b:0f60
  004b:0f4a  CMP byte ptr [BP + -0x25],0x2b
  004b:0f4e  JNZ 0x004b:0f60
  004b:0f50  LES BX,[BP + 0x8]
  004b:0f53  PUSH ES
  004b:0f54  PUSH BX
  004b:0f55  PUSH word ptr [BP + -0x20]
  004b:0f58  PUSH word ptr [BP + -0x22]
  004b:0f5b  CALLF 0x004f:04ff
  004b:0f60  CMP word ptr [BP + -0x24],0x2
  004b:0f64  JL 0x004b:0fc7
  004b:0f66  LES BX,[BP + 0x8]
  004b:0f69  MOV AL,0xff
  004b:0f6b  CMP byte ptr ES:[BX + 0x119],AL
  004b:0f70  JNZ 0x004b:0fc7
  004b:0f72  CMP byte ptr [BP + -0x29],AL
  004b:0f75  JNZ 0x004b:0f81
  004b:0f77  PUSH ES
  004b:0f78  PUSH BX
  004b:0f79  MOV AL,0x6
  004b:0f7b  PUSH AX
  004b:0f7c  CALLF 0x0057:0735
  004b:0f81  MOV AL,0x4
  004b:0f83  PUSH AX
  004b:0f84  CALLF 0x0007:0002
  004b:0f89  MOV word ptr [BP + -0x24],AX
  004b:0f8c  CMP AX,0x2
  004b:0f8f  JL 0x004b:0f9e
  004b:0f91  LES BX,[BP + 0x8]
  004b:0f94  PUSH ES
  004b:0f95  PUSH BX
  004b:0f96  CALLF 0x0001:1470
  004b:0f9b  MOV word ptr [BP + -0x24],AX
  004b:0f9e  CMP word ptr [BP + -0x24],0x2
  004b:0fa2  JL 0x004b:0fc7
  004b:0fa4  LES BX,[BP + 0x8]
  004b:0fa7  MOV byte ptr ES:[BX + 0x119],0x0
  004b:0fad  CMP byte ptr [BP + -0x29],0xff
  004b:0fb1  JNZ 0x004b:0fba
  004b:0fb3  PUSH ES
  004b:0fb4  PUSH BX
  004b:0fb5  CALLF 0x0057:030c
  004b:0fba  LES BX,[BP + 0x8]
  004b:0fbd  PUSH ES
  004b:0fbe  PUSH BX
  004b:0fbf  CALLF 0x010a:0002
  004b:0fc4  MOV word ptr [BP + -0x24],AX
  004b:0fc7  MOV AL,byte ptr [BP + -0x25]
  004b:0fca  CMP AL,0xff
  004b:0fcc  JNZ 0x004b:0fd1
  004b:0fce  JMP 0x004b:105e
  004b:0fd1  MOV AX,word ptr [BP + -0x24]
  004b:0fd4  CMP AX,-0x1
  004b:0fd7  JG 0x004b:0fe7
  004b:0fd9  LES BX,[BP + 0x8]
  004b:0fdc  PUSH ES
  004b:0fdd  PUSH BX
  004b:0fde  PUSH AX
  004b:0fdf  CALLF 0x0182:0002
  004b:0fe4  JMP 0x004b:0cff
  004b:0fe7  MOV AL,byte ptr [BP + -0x26]
  004b:0fea  LES BX,[BP + -0x10]
  004b:0fed  MOV byte ptr ES:[BX + 0x61],AL
  004b:0ff1  MOV AL,byte ptr [BP + -0x27]
  004b:0ff4  MOV byte ptr ES:[BX + 0x62],AL
  004b:0ff8  MOV AL,byte ptr [BP + -0x25]
  004b:0ffb  CMP AL,0x6
  004b:0ffd  JZ 0x004b:105b
  004b:0fff  CMP AL,0xb
  004b:1001  JZ 0x004b:105b
  004b:1003  OR AL,AL
  004b:1005  JZ 0x004b:105b
  004b:1007  LES BX,[BP + -0x4]
  004b:100a  LES BX,ES:[BX + 0x7]
  004b:100e  MOV word ptr [BP + -0x18],BX
  004b:1011  MOV word ptr [BP + -0x16],ES
  004b:1014  MOV AL,0xff
  004b:1016  CMP byte ptr [BP + -0x29],AL
  004b:1019  JNZ 0x004b:1034
  004b:101b  CMP byte ptr ES:[BX + 0x13],AL
  004b:101f  JNZ 0x004b:102d
  004b:1021  LES BX,[BP + 0x8]
  004b:1024  PUSH ES
  004b:1025  PUSH BX
  004b:1026  CALLF 0x0057:045b
  004b:102b  JMP 0x004b:1034
  004b:102d  LES BX,[BP + -0x14]
  004b:1030  MOV byte ptr ES:[BX],0xff
  004b:1034  LES BX,[BP + -0x18]
  004b:1037  CMP byte ptr ES:[BX + 0x12],0xff
  004b:103c  JNZ 0x004b:105b
  004b:103e  LES BX,[BP + 0x8]
  004b:1041  PUSH ES
  004b:1042  PUSH BX
  004b:1043  CALLF 0x005f:0960
  004b:1048  MOV word ptr [BP + -0x24],AX
  004b:104b  CMP AX,-0x1
  004b:104e  JG 0x004b:105b
  004b:1050  LES BX,[BP + 0x8]
  004b:1053  PUSH ES
  004b:1054  PUSH BX
  004b:1055  PUSH AX
  004b:1056  CALLF 0x0182:0002
  004b:105b  MOV AL,byte ptr [BP + -0x25]
  004b:105e  MOV SP,BP
  004b:1060  POP BP
  004b:1061  POP DS
  004b:1062  RETF 0x4

DEINPT_08_MAY_84_1065:
  004b:1065  PUSH DS
  004b:1066  MOV DS,word ptr CS:[0x0]
  004b:106b  PUSH BP
  004b:106c  MOV BP,SP
  004b:106e  SUB SP,0x10
  004b:1071  LES BX,[BP + 0xa]
  004b:1074  LES BX,ES:[BX + 0x2]
  004b:1078  MOV word ptr [BP + -0x4],BX
  004b:107b  MOV word ptr [BP + -0x2],ES
  004b:107e  MOV AL,byte ptr [BP + 0x8]
  004b:1081  MOV CL,0x10
  004b:1083  MUL CL
  004b:1085  MOV SI,AX
  004b:1087  LEA AX,[SI + 0x30]
  004b:108a  MOV word ptr [BP + -0xc],AX
  004b:108d  MOV word ptr [BP + -0xa],DS
  004b:1090  LES BX,ES:[BX + 0x6a]
  004b:1094  PUSH ES
  004b:1095  PUSH BX
  004b:1096  MOV BX,AX
  004b:1098  MOV CL,byte ptr [BX + 0xe]
  004b:109b  MOV CH,0x0
  004b:109d  PUSH CX
  004b:109e  LEA CX,[BP + -0xe]
  004b:10a1  PUSH SS
  004b:10a2  PUSH CX
  004b:10a3  PUSH DS
  004b:10a4  PUSH AX
  004b:10a5  CALLF 0x01f4:002d
  004b:10aa  MOV word ptr [BP + -0x10],AX
  004b:10ad  CMP AX,-0x1
  004b:10b0  JG 0x004b:10c0
  004b:10b2  LES BX,[BP + 0xa]
  004b:10b5  PUSH ES
  004b:10b6  PUSH BX
  004b:10b7  MOV AX,0xfeb2
  004b:10ba  PUSH AX
  004b:10bb  CALLF 0x0182:0002
  004b:10c0  LES BX,[BP + -0x4]
  004b:10c3  CMP byte ptr ES:[BX],0xff
  004b:10c7  JNZ 0x004b:10ce
  004b:10c9  MOV AX,0x0
  004b:10cc  JMP 0x004b:10d1
  004b:10ce  MOV AX,0x18
  004b:10d1  MOV word ptr [BP + -0x8],AX
  004b:10d4  MOV word ptr [BP + -0x6],DS
  004b:10d7  LES BX,[BP + -0x4]
  004b:10da  LES BX,ES:[BX + 0x6a]
  004b:10de  PUSH ES
  004b:10df  PUSH BX
  004b:10e0  LES BX,[BP + -0x8]
  004b:10e3  MOV AL,byte ptr ES:[BX]
  004b:10e6  MOV AH,0x0
  004b:10e8  PUSH AX
  004b:10e9  LEA AX,[BP + -0xe]
  004b:10ec  PUSH SS
  004b:10ed  PUSH AX
  004b:10ee  LEA AX,[BX + 0x1]
  004b:10f1  PUSH ES
  004b:10f2  PUSH AX
  004b:10f3  CALLF 0x01f4:002d
  004b:10f8  MOV word ptr [BP + -0x10],AX
  004b:10fb  CMP AX,-0x1
  004b:10fe  JG 0x004b:110e
  004b:1100  LES BX,[BP + 0xa]
  004b:1103  PUSH ES
  004b:1104  PUSH BX
  004b:1105  MOV AX,0xfeb2
  004b:1108  PUSH AX
  004b:1109  CALLF 0x0182:0002
  004b:110e  MOV SP,BP
  004b:1110  POP BP
  004b:1111  POP DS
  004b:1112  RETF 0x6

DEINPT_08_MAY_84_1115:
  004b:1115  PUSH DS
  004b:1116  MOV DS,word ptr CS:[0x0]
  004b:111b  PUSH BP
  004b:111c  MOV BP,SP
  004b:111e  SUB SP,0xa
  004b:1121  LES BX,[BP + 0xe]
  004b:1124  LES BX,ES:[BX + 0x2]
  004b:1128  MOV word ptr [BP + -0x4],BX
  004b:112b  MOV word ptr [BP + -0x2],ES
  004b:112e  CMP byte ptr ES:[BX],0xff
  004b:1132  JNZ 0x004b:1139
  004b:1134  MOV AX,0x0
  004b:1137  JMP 0x004b:113c
  004b:1139  MOV AX,0x18
  004b:113c  MOV word ptr [BP + -0x8],AX
  004b:113f  MOV word ptr [BP + -0x6],DS
  004b:1142  MOV AL,byte ptr [BP + 0x8]
  004b:1145  OR AL,AL
  004b:1147  JZ 0x004b:118f
  004b:1149  CMP AL,0xf
  004b:114b  JA 0x004b:1152
  004b:114d  MOV byte ptr [BP + -0x9],AL
  004b:1150  JMP 0x004b:1156
  004b:1152  MOV byte ptr [BP + -0x9],0xf
  004b:1156  LES BX,[BP + -0x8]
  004b:1159  LEA DI,[BX + 0x7]
  004b:115c  PUSH ES
  004b:115d  LES SI,[BP + 0xa]
  004b:1160  MOV CL,byte ptr [BP + -0x9]
  004b:1163  MOV CH,0x0
  004b:1165  PUSH DS
  004b:1166  PUSH ES
  004b:1167  MOV ES,word ptr [BP + -0xc]
  004b:116a  POP DS
  004b:116b  CLD
  004b:116c  MOVSB.REP ES:DI,SI
  004b:116e  POP DS
  004b:116f  POP CX
  004b:1170  MOV AL,byte ptr [BP + -0x9]
  004b:1173  MOV AH,0x0
  004b:1175  MOV SI,AX
  004b:1177  MOV AL,0x3e
  004b:1179  LES BX,[BP + -0x8]
  004b:117c  MOV byte ptr ES:[BX + SI + 0x7],AL
  004b:1180  MOV byte ptr ES:[BX + SI + 0x8],AL
  004b:1184  MOV AX,SI
  004b:1186  ADD AL,0x6
  004b:1188  ADD AL,0x2
  004b:118a  MOV byte ptr ES:[BX],AL
  004b:118d  JMP 0x004b:1196
  004b:118f  LES BX,[BP + -0x8]
  004b:1192  MOV byte ptr ES:[BX],0x6
  004b:1196  MOV SP,BP
  004b:1198  POP BP
  004b:1199  POP DS
  004b:119a  RETF 0xa

FUN_004b_119d:
  004b:119d  PUSH BP
  004b:119e  MOV BP,SP
  004b:11a0  SUB SP,0x18
  004b:11a3  LES BX,[BP + 0xc]
  004b:11a6  LES AX,ES:[BX + 0x2]
  004b:11aa  MOV word ptr [BP + -0x4],AX
  004b:11ad  MOV word ptr [BP + -0x2],ES
  004b:11b0  LES BX,[BP + 0xc]
  004b:11b3  LES AX,ES:[BX + 0x24]
  004b:11b7  MOV word ptr [BP + -0x8],AX
  004b:11ba  MOV word ptr [BP + -0x6],ES
  004b:11bd  CMP byte ptr [BP + 0xa],0xa
  004b:11c1  JNC 0x004b:1201
  004b:11c3  MOV AL,byte ptr [BP + 0xa]
  004b:11c6  LES BX,[BP + -0x4]
  004b:11c9  MOV byte ptr ES:[BX + 0x2],AL
  004b:11cd  CMP byte ptr [BP + 0x8],0x0
  004b:11d1  JNZ 0x004b:11f1
  004b:11d3  LES BX,ES:[BX + 0x6a]
  004b:11d7  PUSH ES
  004b:11d8  PUSH BX
  004b:11d9  MOV CL,0x10
  004b:11db  MUL CL
  004b:11dd  MOV BX,AX
  004b:11df  LEA DX,[BX + 0x11e]
  004b:11e3  PUSH DS
  004b:11e4  PUSH DX
  004b:11e5  MOV AL,byte ptr [BX + 0x12c]
  004b:11e9  MOV AH,0x0
  004b:11eb  PUSH AX
  004b:11ec  CALLF 0x01e4:0002
  004b:11f1  MOV AL,byte ptr [BP + 0xa]
  004b:11f4  MOV CL,0x10
  004b:11f6  MUL CL
  004b:11f8  MOV BX,AX
  004b:11fa  CMP byte ptr [BX + 0x12d],0x3
  004b:11ff  JNZ 0x004b:1206
  004b:1201  MOV AX,0xfef2
  004b:1204  JMP 0x004b:122f
  004b:1206  LES BX,[BP + 0xc]
  004b:1209  CMP byte ptr ES:[BX + 0x119],0x0
  004b:120f  JNZ 0x004b:1232
  004b:1211  MOV AL,byte ptr [BP + 0xa]
  004b:1214  MOV CL,0x10
  004b:1216  MUL CL
  004b:1218  MOV BX,AX
  004b:121a  CMP byte ptr [BX + 0x12d],0x0
  004b:121f  JNZ 0x004b:1226
  004b:1221  MOV AX,0xfdd1
  004b:1224  JMP 0x004b:122f
  004b:1226  CMP byte ptr [BP + 0xa],0x6
  004b:122a  JNZ 0x004b:1232
  004b:122c  MOV AX,0x2
  004b:122f  JMP 0x004b:13d0
  004b:1232  LES BX,[BP + -0x4]
  004b:1235  MOV AL,byte ptr ES:[BX + 0x2]
  004b:1239  CMP AL,0x7
  004b:123b  JZ 0x004b:1241
  004b:123d  CMP AL,0x6
  004b:123f  JNZ 0x004b:125d
  004b:1241  MOV AX,0x219
  004b:1244  MOV word ptr [BP + -0x16],AX
  004b:1247  MOV word ptr [BP + -0x14],DS
  004b:124a  MOV byte ptr [BP + -0x17],0xe
  004b:124e  LES BX,[BP + 0xc]
  004b:1251  PUSH ES
  004b:1252  PUSH BX
  004b:1253  LEA AX,[BP + -0x17]
  004b:1256  PUSH SS
  004b:1257  PUSH AX
  004b:1258  CALLF 0x018a:0286
  004b:125d  MOV BL,byte ptr [BP + 0xa]
  004b:1260  MOV BH,0x0
  004b:1262  SHL BX,0x1
  004b:1264  MOV AX,word ptr [BX + 0xe0]
  004b:1268  MOV word ptr [BP + -0xa],AX
  004b:126b  PUSH AX
  004b:126c  CALLF 0x0007:0002
  004b:1271  MOV word ptr [BP + -0x10],AX
  004b:1274  CMP AX,-0x1
  004b:1277  JLE 0x004b:122f
  004b:1279  MOV AL,byte ptr [BP + 0xa]
  004b:127c  MOV CL,0x10
  004b:127e  MUL CL
  004b:1280  MOV BX,AX
  004b:1282  MOV DL,byte ptr [BX + 0x12d]
  004b:1286  OR DL,DL
  004b:1288  JZ 0x004b:128f
  004b:128a  CMP DL,0x2
  004b:128d  JNZ 0x004b:12cc
  004b:128f  LES BX,[BP + -0x8]
  004b:1292  MOV AX,word ptr ES:[BX + 0x6]
  004b:1296  MOV word ptr [BP + -0xc],AX
  004b:1299  MOV AX,word ptr ES:[BX + 0x2]
  004b:129d  MOV word ptr [BP + -0xe],AX
  004b:12a0  MOV AX,word ptr [BP + 0x6]
  004b:12a3  MOV word ptr ES:[BX + 0x6],AX
  004b:12a7  MOV AX,word ptr [BP + 0x4]
  004b:12aa  MOV word ptr ES:[BX + 0x2],AX
  004b:12ae  LES BX,[BP + 0xc]
  004b:12b1  PUSH ES
  004b:12b2  PUSH BX
  004b:12b3  MOV AL,0xff
  004b:12b5  PUSH AX
  004b:12b6  CALLF 0x0057:0669
  004b:12bb  MOV AX,word ptr [BP + -0xc]
  004b:12be  LES BX,[BP + -0x8]
  004b:12c1  MOV word ptr ES:[BX + 0x6],AX
  004b:12c5  MOV AX,word ptr [BP + -0xe]
  004b:12c8  MOV word ptr ES:[BX + 0x2],AX
  004b:12cc  MOV BL,byte ptr [BP + 0xa]
  004b:12cf  MOV BH,0x0
  004b:12d1  SHL BX,0x1
  004b:12d3  JMP word ptr CS:[BX + 0x12d8]
  004b:12ec  LES BX,[BP + 0xc]
  004b:12ef  PUSH ES
  004b:12f0  PUSH BX
  004b:12f1  CALLF 0x0001:05e5
  004b:12f6  JMP 0x004b:1326
  004b:12f8  LES BX,[BP + 0xc]
  004b:12fb  PUSH ES
  004b:12fc  PUSH BX
  004b:12fd  CALLF 0x0001:0a16
  004b:1302  JMP 0x004b:137e
  004b:1304  LES BX,[BP + 0xc]
  004b:1307  PUSH ES
  004b:1308  PUSH BX
  004b:1309  CALLF 0x0001:1295
  004b:130e  JMP 0x004b:1332
  004b:1310  LES BX,[BP + 0xc]
  004b:1313  PUSH ES
  004b:1314  PUSH BX
  004b:1315  CALLF 0x0001:0ff7
  004b:131a  JMP 0x004b:1302
  004b:131c  LES BX,[BP + 0xc]
  004b:131f  PUSH ES
  004b:1320  PUSH BX
  004b:1321  CALLF 0x0001:07f1
  004b:1326  JMP 0x004b:1302
  004b:1328  LES BX,[BP + 0xc]
  004b:132b  PUSH ES
  004b:132c  PUSH BX
  004b:132d  CALLF 0x0001:0c03
  004b:1332  MOV word ptr [BP + -0x10],AX
  004b:1335  CMP AX,0x2
  004b:1338  JL 0x004b:1362
  004b:133a  LES BX,[BP + 0xc]
  004b:133d  MOV byte ptr ES:[BX + 0x119],0xff
  004b:1343  JMP 0x004b:13b7
  004b:1345  LES BX,[BP + 0xc]
  004b:1348  PUSH ES
  004b:1349  PUSH BX
  004b:134a  MOV AL,0x6
  004b:134c  PUSH AX
  004b:134d  CALLF 0x0057:0735
  004b:1352  LES BX,[BP + 0xc]
  004b:1355  PUSH ES
  004b:1356  PUSH BX
  004b:1357  CALLF 0x0001:1470
  004b:135c  MOV word ptr [BP + -0x10],AX
  004b:135f  CMP AX,0x2
  004b:1362  JL 0x004b:13cd
  004b:1364  LES BX,[BP + 0xc]
  004b:1367  MOV byte ptr ES:[BX + 0x119],0x0
  004b:136d  PUSH ES
  004b:136e  PUSH BX
  004b:136f  CALLF 0x0057:030c
  004b:1374  LES BX,[BP + 0xc]
  004b:1377  PUSH ES
  004b:1378  PUSH BX
  004b:1379  CALLF 0x010a:0002
  004b:137e  JMP 0x004b:13c3
  004b:1380  LES BX,[BP + 0xc]
  004b:1383  PUSH ES
  004b:1384  PUSH BX
  004b:1385  MOV AL,0x7
  004b:1387  PUSH AX
  004b:1388  CALLF 0x0057:0735
  004b:138d  LES BX,[BP + 0xc]
  004b:1390  PUSH ES
  004b:1391  PUSH BX
  004b:1392  CALLF 0x0057:030c
  004b:1397  LES BX,[BP + 0xc]
  004b:139a  PUSH ES
  004b:139b  PUSH BX
  004b:139c  CALLF 0x0001:141d
  004b:13a1  MOV word ptr [BP + -0x10],AX
  004b:13a4  LES BX,[BP + 0xc]
  004b:13a7  MOV byte ptr ES:[BX + 0x119],0x0
  004b:13ad  PUSH ES
  004b:13ae  PUSH BX
  004b:13af  CALLF 0x010a:0002
  004b:13b4  MOV word ptr [BP + -0x12],AX
  004b:13b7  JMP 0x004b:13cd
  004b:13b9  LES BX,[BP + 0xc]
  004b:13bc  PUSH ES
  004b:13bd  PUSH BX
  004b:13be  CALLF 0x0001:0db2
  004b:13c3  MOV word ptr [BP + -0x10],AX
  004b:13c6  JMP 0x004b:13cd
  004b:13c8  MOV word ptr [BP + -0x10],0xfef2
  004b:13cd  MOV AX,word ptr [BP + -0x10]
  004b:13d0  MOV SP,BP
  004b:13d2  POP BP
  004b:13d3  RET 0xc
