
HELLEX_07_AUG_84_0002:
  00f0:0002  PUSH DS
  00f0:0003  MOV DS,word ptr CS:[0x0]
  00f0:0008  PUSH BP
  00f0:0009  MOV BP,SP
  00f0:000b  MOV AL,0x0
  00f0:000d  LES BX,[BP + 0xe]
  00f0:0010  MOV byte ptr ES:[BX],AL
  00f0:0013  LES BX,[BP + 0x12]
  00f0:0016  MOV CL,byte ptr ES:[BX + 0x1a4]
  00f0:001b  RCR CL,0x1
  00f0:001d  JNC 0x00f0:0078
  00f0:001f  MOV CX,word ptr ES:[BX + 0x1a2]
  00f0:0024  OR CX,CX
  00f0:0026  JZ 0x00f0:0078
  00f0:0028  MOV byte ptr ES:[BX + 0x1a4],AL
  00f0:002d  MOV word ptr [0x8],0x2
  00f0:0033  MOV AX,0x78
  00f0:0036  CMP CX,AX
  00f0:0038  JA 0x00f0:0042
  00f0:003a  LES BX,[BP + 0x12]
  00f0:003d  MOV AX,word ptr ES:[BX + 0x1a2]
  00f0:0042  MOV [0x4],AX
  00f0:0045  LES BX,[BP + 0x12]
  00f0:0048  LEA SI,[BX + 0x12a]
  00f0:004c  MOV DI,0x36
  00f0:004f  MOV CX,word ptr [0x4]
  00f0:0053  PUSH DS
  00f0:0054  PUSH ES
  00f0:0055  MOV ES,word ptr [BP + -0x2]
  00f0:0058  POP DS
  00f0:0059  CLD
  00f0:005a  MOVSB.REP ES:DI,SI
  00f0:005c  POP DS
  00f0:005d  MOV AX,[0x4]
  00f0:0060  OR AX,AX
  00f0:0062  JZ 0x00f0:0076
  00f0:0064  DEC AX
  00f0:0065  MOV BX,AX
  00f0:0067  MOV CL,byte ptr [BX + 0x36]
  00f0:006a  MOV byte ptr [0xae],CL
  00f0:006e  CMP CL,0xd
  00f0:0071  JNZ 0x00f0:00d0
  00f0:0073  MOV [0x4],AX
  00f0:0076  JMP 0x00f0:00f3
  00f0:0078  MOV AL,0x0
  00f0:007a  LES BX,[BP + 0x12]
  00f0:007d  MOV byte ptr ES:[BX + 0x1a4],AL
  00f0:0082  MOV AH,0x0
  00f0:0084  MOV word ptr ES:[BX + 0x1a2],AX
  00f0:0089  MOV byte ptr ES:[BX + 0x1a5],AL
  00f0:008e  MOV [0x4],AX
  00f0:0091  LES BX,ES:[BX + 0xa4]
  00f0:0096  PUSH ES
  00f0:0097  PUSH BX
  00f0:0098  LES BX,[BP + 0xa]
  00f0:009b  PUSH ES
  00f0:009c  PUSH BX
  00f0:009d  PUSH word ptr [BP + 0x8]
  00f0:00a0  CALLF 0x01e4:0002
  00f0:00a5  LES BX,[BP + 0x12]
  00f0:00a8  LES BX,ES:[BX + 0xa0]
  00f0:00ad  PUSH ES
  00f0:00ae  PUSH BX
  00f0:00af  MOV AX,0x78
  00f0:00b2  PUSH AX
  00f0:00b3  MOV AX,0x4
  00f0:00b6  PUSH DS
  00f0:00b7  PUSH AX
  00f0:00b8  MOV AX,0x36
  00f0:00bb  PUSH DS
  00f0:00bc  PUSH AX
  00f0:00bd  CALLF 0x00f8:0002
  00f0:00c2  MOV [0x8],AX
  00f0:00c5  CMP AX,-0x1
  00f0:00c8  JG 0x00f0:005d
  00f0:00ca  MOV AX,0xfef6
  00f0:00cd  JMP 0x00f0:018b
  00f0:00d0  CMP byte ptr [0xae],0x95
  00f0:00d5  JNZ 0x00f0:00e4
  00f0:00d7  DEC word ptr [0x4]
  00f0:00db  LES BX,[BP + 0x12]
  00f0:00de  MOV byte ptr ES:[BX + 0x1a5],0xff
  00f0:00e4  LES BX,[BP + 0x12]
  00f0:00e7  LES BX,ES:[BX + 0xa4]
  00f0:00ec  PUSH ES
  00f0:00ed  PUSH BX
  00f0:00ee  CALLF 0x01e4:002e
  00f0:00f3  CMP word ptr [0x8],0x101
  00f0:00f9  JNZ 0x00f0:0105
  00f0:00fb  LES BX,[BP + 0xe]
  00f0:00fe  MOV byte ptr ES:[BX],0xff
  00f0:0102  JMP 0x00f0:0188
  00f0:0105  MOV DI,0x36
  00f0:0108  MOV AL,0x20
  00f0:010a  MOV CX,word ptr [0x4]
  00f0:010e  PUSH DS
  00f0:010f  POP ES
  00f0:0110  CLD
  00f0:0111  MOV DX,CX
  00f0:0113  JCXZ 0x00f0:011b
  00f0:0115  SCASB.REPE ES:DI
  00f0:0117  JZ 0x00f0:0111
  00f0:0119  SUB DX,CX
  00f0:011b  DEC DX
  00f0:011c  MOV word ptr [0x6],DX
  00f0:0120  CMP DX,-0x1
  00f0:0123  JZ 0x00f0:0150
  00f0:0125  MOV BX,DX
  00f0:0127  LEA CX,[BX + 0x36]
  00f0:012a  MOV word ptr [0x0],CX
  00f0:012e  MOV word ptr [0x2],DS
  00f0:0132  MOV CX,word ptr [0x4]
  00f0:0136  SUB CX,DX
  00f0:0138  LES DI,[0x0]
  00f0:013c  PUSH DS
  00f0:013d  POP ES
  00f0:013e  ADD DI,CX
  00f0:0140  DEC DI
  00f0:0141  STD
  00f0:0142  JCXZ 0x00f0:0148
  00f0:0144  SCASB.REPE ES:DI
  00f0:0146  JNZ 0x00f0:0149
  00f0:0148  DEC CX
  00f0:0149  INC CX
  00f0:014a  MOV word ptr [0x4],CX
  00f0:014e  JMP 0x00f0:0160
  00f0:0150  MOV AX,0x36
  00f0:0153  MOV [0x0],AX
  00f0:0156  MOV word ptr [0x2],DS
  00f0:015a  MOV word ptr [0x4],0x0
  00f0:0160  CMP word ptr [0x4],0x0
  00f0:0165  JZ 0x00f0:0188
  00f0:0167  MOV AX,[0x4]
  00f0:016a  LES BX,[BP + 0x12]
  00f0:016d  MOV word ptr ES:[BX + 0x1a2],AX
  00f0:0172  LEA DI,[BX + 0x12a]
  00f0:0176  MOV CX,AX
  00f0:0178  PUSH ES
  00f0:0179  LES SI,[0x0]
  00f0:017d  PUSH DS
  00f0:017e  PUSH ES
  00f0:017f  MOV ES,word ptr [BP + -0x2]
  00f0:0182  POP DS
  00f0:0183  CLD
  00f0:0184  MOVSB.REP ES:DI,SI
  00f0:0186  POP DS
  00f0:0187  POP CX
  00f0:0188  MOV AX,0x2
  00f0:018b  POP BP
  00f0:018c  POP DS
  00f0:018d  RETF 0xe

HELLEX_07_AUG_84_0190:
  00f0:0190  PUSH DS
  00f0:0191  MOV DS,word ptr CS:[0x0]
  00f0:0196  PUSH BP
  00f0:0197  MOV BP,SP
  00f0:0199  LES BX,[BP + 0xc]
  00f0:019c  MOV word ptr ES:[BX],0xffff
  00f0:01a1  LES BX,[BP + 0x8]
  00f0:01a4  MOV word ptr ES:[BX],0x0
  00f0:01a9  LES BX,[BP + 0x10]
  00f0:01ac  LEA AX,[BX + 0x12a]
  00f0:01b0  MOV [0xa],AX
  00f0:01b3  MOV word ptr [0xc],ES
  00f0:01b7  LES BX,[BP + 0x10]
  00f0:01ba  MOV AX,word ptr ES:[BX + 0x1a2]
  00f0:01bf  MOV [0xe],AX
  00f0:01c2  PUSH ES
  00f0:01c3  PUSH BX
  00f0:01c4  LES BX,[0xa]
  00f0:01c8  PUSH ES
  00f0:01c9  PUSH BX
  00f0:01ca  PUSH AX
  00f0:01cb  MOV AX,0x12
  00f0:01ce  PUSH DS
  00f0:01cf  PUSH AX
  00f0:01d0  MOV AX,0x10
  00f0:01d3  PUSH DS
  00f0:01d4  PUSH AX
  00f0:01d5  CALLF 0x00f2:1120
  00f0:01da  CMP word ptr [0x12],-0x1
  00f0:01df  JZ 0x00f0:01f3
  00f0:01e1  MOV AX,[0x12]
  00f0:01e4  LES BX,[BP + 0xc]
  00f0:01e7  MOV word ptr ES:[BX],AX
  00f0:01ea  MOV AX,[0x10]
  00f0:01ed  LES BX,[BP + 0x8]
  00f0:01f0  MOV word ptr ES:[BX],AX
  00f0:01f3  MOV AX,0x2
  00f0:01f6  POP BP
  00f0:01f7  POP DS
  00f0:01f8  RETF 0xc

HELLEX_07_AUG_84_01fb:
  00f0:01fb  PUSH DS
  00f0:01fc  MOV DS,word ptr CS:[0x0]
  00f0:0201  PUSH BP
  00f0:0202  MOV BP,SP
  00f0:0204  MOV AX,word ptr [BP + 0x12]
  00f0:0207  LES BX,[BP + 0xc]
  00f0:020a  MOV word ptr ES:[BX],AX
  00f0:020d  LES BX,[BP + 0x8]
  00f0:0210  MOV word ptr ES:[BX],0x0
  00f0:0215  CMP word ptr [BP + 0x14],AX
  00f0:0218  JBE 0x00f0:0286
  00f0:021a  MOV CX,word ptr [BP + 0x14]
  00f0:021d  MOV AX,word ptr [BP + 0x12]
  00f0:0220  SUB CX,AX
  00f0:0222  CMP CX,word ptr [BP + 0x10]
  00f0:0225  JNC 0x00f0:022d
  00f0:0227  MOV word ptr [0x18],CX
  00f0:022b  JMP 0x00f0:0233
  00f0:022d  MOV AX,word ptr [BP + 0x10]
  00f0:0230  MOV [0x18],AX
  00f0:0233  LES BX,[BP + 0x16]
  00f0:0236  MOV SI,word ptr [BP + 0x12]
  00f0:0239  LEA DI,[BX + SI]
  00f0:023b  MOV AL,0x20
  00f0:023d  MOV CX,word ptr [0x18]
  00f0:0241  CLD
  00f0:0242  MOV DX,CX
  00f0:0244  JCXZ 0x00f0:024c
  00f0:0246  SCASB.REPE ES:DI
  00f0:0248  JZ 0x00f0:0242
  00f0:024a  SUB DX,CX
  00f0:024c  DEC DX
  00f0:024d  MOV word ptr [0x16],DX
  00f0:0251  CMP DX,word ptr [0x18]
  00f0:0255  JNC 0x00f0:0286
  00f0:0257  MOV CX,word ptr [BP + 0x12]
  00f0:025a  MOV AX,[0x16]
  00f0:025d  ADD CX,AX
  00f0:025f  LES BX,[BP + 0xc]
  00f0:0262  MOV word ptr ES:[BX],CX
  00f0:0265  PUSH CX
  00f0:0266  MOV CX,word ptr [0x18]
  00f0:026a  SUB CX,AX
  00f0:026c  LES BX,[BP + 0x16]
  00f0:026f  POP SI
  00f0:0270  LEA DI,[BX + SI]
  00f0:0272  MOV AL,0x20
  00f0:0274  ADD DI,CX
  00f0:0276  DEC DI
  00f0:0277  STD
  00f0:0278  JCXZ 0x00f0:027e
  00f0:027a  SCASB.REPE ES:DI
  00f0:027c  JNZ 0x00f0:027f
  00f0:027e  DEC CX
  00f0:027f  INC CX
  00f0:0280  LES BX,[BP + 0x8]
  00f0:0283  MOV word ptr ES:[BX],CX
  00f0:0286  POP BP
  00f0:0287  POP DS
  00f0:0288  RETF 0x12

HELLEX_07_AUG_84_028b:
  00f0:028b  PUSH DS
  00f0:028c  MOV DS,word ptr CS:[0x0]
  00f0:0291  PUSH BP
  00f0:0292  MOV BP,SP
  00f0:0294  MOV AX,0x0
  00f0:0297  LES BX,[BP + 0xc]
  00f0:029a  MOV word ptr ES:[BX],AX
  00f0:029d  LES BX,[BP + 0x8]
  00f0:02a0  MOV word ptr ES:[BX],AX
  00f0:02a3  MOV AX,word ptr [BP + 0x10]
  00f0:02a6  CMP AX,0x3c
  00f0:02a9  JNC 0x00f0:02b0
  00f0:02ab  MOV [0x1c],AX
  00f0:02ae  JMP 0x00f0:02b6
  00f0:02b0  MOV word ptr [0x1c],0x3c
  00f0:02b6  LES DI,[BP + 0x12]
  00f0:02b9  MOV AL,0x20
  00f0:02bb  MOV CX,word ptr [0x1c]
  00f0:02bf  CLD
  00f0:02c0  MOV DX,CX
  00f0:02c2  JCXZ 0x00f0:02ca
  00f0:02c4  SCASB.REPNE ES:DI
  00f0:02c6  JNZ 0x00f0:02c0
  00f0:02c8  SUB DX,CX
  00f0:02ca  DEC DX
  00f0:02cb  MOV word ptr [0x1a],DX
  00f0:02cf  CMP DX,-0x1
  00f0:02d2  JNZ 0x00f0:02da
  00f0:02d4  MOV AX,[0x1c]
  00f0:02d7  MOV [0x1a],AX
  00f0:02da  MOV AX,[0x1a]
  00f0:02dd  LES BX,[BP + 0x8]
  00f0:02e0  MOV word ptr ES:[BX],AX
  00f0:02e3  POP BP
  00f0:02e4  POP DS
  00f0:02e5  RETF 0xe

HELLEX_07_AUG_84_02e8:
  00f0:02e8  PUSH DS
  00f0:02e9  MOV DS,word ptr CS:[0x0]
  00f0:02ee  PUSH BP
  00f0:02ef  MOV BP,SP
  00f0:02f1  LES BX,[BP + 0x8]
  00f0:02f4  MOV word ptr ES:[BX],0x0
  00f0:02f9  LES BX,[BP + 0xe]
  00f0:02fc  PUSH ES
  00f0:02fd  PUSH BX
  00f0:02fe  PUSH word ptr [BP + 0xc]
  00f0:0301  MOV AX,0x2e
  00f0:0304  PUSH DS
  00f0:0305  PUSH AX
  00f0:0306  MOV AX,0x30
  00f0:0309  PUSH DS
  00f0:030a  PUSH AX
  00f0:030b  CALLF 0x00f0:028b
  00f0:0310  CMP word ptr [0x30],0x0
  00f0:0315  JNZ 0x00f0:031a
  00f0:0317  JMP 0x00f0:03ad
  00f0:031a  LES BX,[BP + 0xe]
  00f0:031d  MOV SI,word ptr [0x2e]
  00f0:0321  CMP byte ptr ES:[BX + SI],0x2f
  00f0:0325  JNZ 0x00f0:032b
  00f0:0327  INC word ptr [0x2e]
  00f0:032b  MOV AX,word ptr [BP + 0xc]
  00f0:032e  CMP AX,word ptr [0x2e]
  00f0:0332  JC 0x00f0:03ad
  00f0:0334  LES BX,[BP + 0xe]
  00f0:0337  MOV SI,word ptr [0x2e]
  00f0:033b  LEA AX,[BX + SI]
  00f0:033d  MOV [0x2a],AX
  00f0:0340  MOV word ptr [0x2c],ES
  00f0:0344  MOV DI,AX
  00f0:0346  MOV AL,0x2e
  00f0:0348  MOV CX,word ptr [0x30]
  00f0:034c  ADD DI,CX
  00f0:034e  DEC DI
  00f0:034f  STD
  00f0:0350  JCXZ 0x00f0:0356
  00f0:0352  SCASB.REPNE ES:DI
  00f0:0354  JZ 0x00f0:0357
  00f0:0356  DEC CX
  00f0:0357  MOV word ptr [0x1e],CX
  00f0:035b  CMP CX,-0x1
  00f0:035e  JNZ 0x00f0:0370
  00f0:0360  LES AX,[0x2a]
  00f0:0364  MOV [0x22],AX
  00f0:0367  MOV word ptr [0x24],ES
  00f0:036b  MOV AX,[0x30]
  00f0:036e  JMP 0x00f0:0388
  00f0:0370  LES BX,[0x2a]
  00f0:0374  MOV SI,word ptr [0x1e]
  00f0:0378  LEA AX,[BX + SI + 0x1]
  00f0:037b  MOV [0x22],AX
  00f0:037e  MOV word ptr [0x24],ES
  00f0:0382  MOV AX,[0x30]
  00f0:0385  SUB AX,SI
  00f0:0387  DEC AX
  00f0:0388  MOV [0x26],AX
  00f0:038b  PUSH word ptr [0x26]
  00f0:038f  LES BX,[0x22]
  00f0:0393  PUSH ES
  00f0:0394  PUSH BX
  00f0:0395  MOV AX,0x28
  00f0:0398  PUSH DS
  00f0:0399  PUSH AX
  00f0:039a  CALLF 0x01e8:04ed
  00f0:039f  CMP AX,-0x1
  00f0:03a2  JLE 0x00f0:03ad
  00f0:03a4  MOV AX,[0x28]
  00f0:03a7  LES BX,[BP + 0x8]
  00f0:03aa  MOV word ptr ES:[BX],AX
  00f0:03ad  POP BP
  00f0:03ae  POP DS
  00f0:03af  RETF 0xa

HELLEX_07_AUG_84_03b2:
  00f0:03b2  PUSH DS
  00f0:03b3  MOV DS,word ptr CS:[0x0]
  00f0:03b8  PUSH BP
  00f0:03b9  MOV BP,SP
  00f0:03bb  CMP word ptr [BP + 0x8],0x0
  00f0:03bf  JNZ 0x00f0:03c6
  00f0:03c1  MOV AX,0x0
  00f0:03c4  JMP 0x00f0:03f2
  00f0:03c6  MOV word ptr [0x34],0x1
  00f0:03cc  MOV word ptr [0x32],0x0
  00f0:03d2  MOV AX,[0x32]
  00f0:03d5  CMP word ptr [BP + 0x8],AX
  00f0:03d8  JBE 0x00f0:03ef
  00f0:03da  MOV SI,AX
  00f0:03dc  LES BX,[BP + 0xa]
  00f0:03df  CMP byte ptr ES:[BX + SI],0x2e
  00f0:03e3  JNZ 0x00f0:03e9
  00f0:03e5  INC word ptr [0x34]
  00f0:03e9  INC word ptr [0x32]
  00f0:03ed  JMP 0x00f0:03d2
  00f0:03ef  MOV AX,[0x34]
  00f0:03f2  POP BP
  00f0:03f3  POP DS
  00f0:03f4  RETF 0x6
