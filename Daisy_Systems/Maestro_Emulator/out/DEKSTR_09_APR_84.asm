
DEKSTR_09_APR_84_0002:
  004f:0002  PUSH DS
  004f:0003  MOV DS,word ptr CS:[0x0]
  004f:0008  PUSH BP
  004f:0009  MOV BP,SP
  004f:000b  PUSH CX
  004f:000c  LES BX,[BP + 0x8]
  004f:000f  PUSH ES
  004f:0010  PUSH BX
  004f:0011  CALL 0x004f:020f
  004f:0014  MOV word ptr [BP + -0x2],AX
  004f:0017  CMP AX,-0x1
  004f:001a  JG 0x004f:0027
  004f:001c  LES BX,[BP + 0x8]
  004f:001f  PUSH ES
  004f:0020  PUSH BX
  004f:0021  PUSH AX
  004f:0022  CALLF 0x0182:0002
  004f:0027  MOV SP,BP
  004f:0029  POP BP
  004f:002a  POP DS
  004f:002b  RETF 0x4

FUN_004f_002e:
  004f:002e  PUSH BP
  004f:002f  MOV BP,SP
  004f:0031  SUB SP,0x18
  004f:0034  LES BX,[BP + 0x4]
  004f:0037  MOV byte ptr ES:[BX],0x0
  004f:003b  LES BX,[BP + 0xc]
  004f:003e  LES AX,ES:[BX + 0x2]
  004f:0042  MOV word ptr [BP + -0x8],AX
  004f:0045  MOV word ptr [BP + -0x6],ES
  004f:0048  LES BX,[BP + 0xc]
  004f:004b  PUSH ES
  004f:004c  PUSH BX
  004f:004d  LES BX,[BP + 0x8]
  004f:0050  PUSH ES
  004f:0051  PUSH BX
  004f:0052  CALLF 0x0085:00e2
  004f:0057  MOV word ptr [BP + -0xe],AX
  004f:005a  CMP AX,-0x1
  004f:005d  JLE 0x004f:0098
  004f:005f  LES BX,[BP + 0x8]
  004f:0062  TEST word ptr ES:[BX],0x4
  004f:0067  JNZ 0x004f:0095
  004f:0069  LES BX,[BP + -0x8]
  004f:006c  LEA SI,[BX + 0xa2]
  004f:0070  PUSH ES
  004f:0071  LES DI,[BP + 0x8]
  004f:0074  MOV CX,0xa
  004f:0077  PUSH DS
  004f:0078  MOV DS,word ptr [BP + -0x1a]
  004f:007b  CLD
  004f:007c  MOV DX,CX
  004f:007e  JCXZ 0x004f:0086
  004f:0080  CMPSB.REPE ES:DI,SI
  004f:0082  JZ 0x004f:007c
  004f:0084  SUB DX,CX
  004f:0086  DEC DX
  004f:0087  POP DS
  004f:0088  CMP DX,-0x1
  004f:008b  POP CX
  004f:008c  JZ 0x004f:0095
  004f:008e  LES BX,[BP + 0x4]
  004f:0091  MOV byte ptr ES:[BX],0xff
  004f:0095  MOV AX,0x2
  004f:0098  MOV SP,BP
  004f:009a  POP BP
  004f:009b  RET 0xc

FUN_004f_009e:
  004f:009e  PUSH BP
  004f:009f  MOV BP,SP
  004f:00a1  SUB SP,0x8
  004f:00a4  LES BX,[BP + 0x10]
  004f:00a7  LES AX,ES:[BX + 0x2]
  004f:00ab  MOV word ptr [BP + -0x4],AX
  004f:00ae  MOV word ptr [BP + -0x2],ES
  004f:00b1  MOV SI,0xa
  004f:00b4  LES DI,[BP + 0x8]
  004f:00b7  MOV CX,0x5
  004f:00ba  CLD
  004f:00bb  MOVSB.REP ES:DI,SI
  004f:00bd  MOV AL,0x2c
  004f:00bf  LES BX,[BP + 0x8]
  004f:00c2  MOV byte ptr ES:[BX + 0x6],AL
  004f:00c6  MOV byte ptr ES:[BX + 0x8],AL
  004f:00ca  MOV byte ptr ES:[BX + 0xa],AL
  004f:00ce  MOV byte ptr ES:[BX + 0x11],AL
  004f:00d2  MOV byte ptr ES:[BX + 0x18],AL
  004f:00d6  MOV byte ptr ES:[BX + 0x1f],AL
  004f:00da  MOV byte ptr ES:[BX + 0x26],0x97
  004f:00df  LES SI,[BP + 0x4]
  004f:00e2  MOV word ptr ES:[SI],0x27
  004f:00e7  LES BX,[BP + 0xc]
  004f:00ea  MOV AX,word ptr ES:[BX]
  004f:00ed  LES BX,[BP + -0x4]
  004f:00f0  XOR AX,word ptr ES:[BX + 0xa2]
  004f:00f5  MOV word ptr [BP + -0x6],AX
  004f:00f8  TEST AX,0x8
  004f:00fb  JZ 0x004f:0107
  004f:00fd  LES BX,[BP + 0x8]
  004f:0100  MOV byte ptr ES:[BX + 0x5],0x5a
  004f:0105  JMP 0x004f:010f
  004f:0107  LES BX,[BP + 0x8]
  004f:010a  MOV byte ptr ES:[BX + 0x5],0x2d
  004f:010f  TEST word ptr [BP + -0x6],0x10
  004f:0114  JZ 0x004f:0120
  004f:0116  LES BX,[BP + 0x8]
  004f:0119  MOV byte ptr ES:[BX + 0x7],0x47
  004f:011e  JMP 0x004f:0128
  004f:0120  LES BX,[BP + 0x8]
  004f:0123  MOV byte ptr ES:[BX + 0x7],0x2d
  004f:0128  TEST word ptr [BP + -0x6],0x1
  004f:012d  JZ 0x004f:0139
  004f:012f  LES BX,[BP + 0x8]
  004f:0132  MOV byte ptr ES:[BX + 0x9],0x56
  004f:0137  JMP 0x004f:0141
  004f:0139  LES BX,[BP + 0x8]
  004f:013c  MOV byte ptr ES:[BX + 0x9],0x2d
  004f:0141  LES BX,[BP + 0xc]
  004f:0144  MOV AX,word ptr ES:[BX + 0x2]
  004f:0148  MOV DX,0x0
  004f:014b  PUSH DX
  004f:014c  PUSH AX
  004f:014d  MOV AL,0xa
  004f:014f  PUSH AX
  004f:0150  MOV AL,0x30
  004f:0152  PUSH AX
  004f:0153  MOV AX,0x6
  004f:0156  PUSH AX
  004f:0157  LES BX,[BP + 0x8]
  004f:015a  LEA AX,[BX + 0xb]
  004f:015d  PUSH ES
  004f:015e  PUSH AX
  004f:015f  CALLF 0x01e6:011f
  004f:0164  MOV word ptr [BP + -0x8],AX
  004f:0167  CMP AX,-0x1
  004f:016a  JLE 0x004f:0195
  004f:016c  LES BX,[BP + 0xc]
  004f:016f  MOV AX,word ptr ES:[BX + 0x4]
  004f:0173  MOV DX,0x0
  004f:0176  PUSH DX
  004f:0177  PUSH AX
  004f:0178  MOV AL,0xa
  004f:017a  PUSH AX
  004f:017b  MOV AL,0x30
  004f:017d  PUSH AX
  004f:017e  MOV AX,0x6
  004f:0181  PUSH AX
  004f:0182  LES BX,[BP + 0x8]
  004f:0185  LEA AX,[BX + 0x12]
  004f:0188  PUSH ES
  004f:0189  PUSH AX
  004f:018a  CALLF 0x01e6:011f
  004f:018f  MOV word ptr [BP + -0x8],AX
  004f:0192  CMP AX,-0x1
  004f:0195  JLE 0x004f:0209
  004f:0197  LES BX,[BP + 0xc]
  004f:019a  MOV AX,word ptr ES:[BX + 0x6]
  004f:019e  MOV DX,0x0
  004f:01a1  PUSH DX
  004f:01a2  PUSH AX
  004f:01a3  MOV AL,0xa
  004f:01a5  PUSH AX
  004f:01a6  MOV AL,0x30
  004f:01a8  PUSH AX
  004f:01a9  MOV AX,0x6
  004f:01ac  PUSH AX
  004f:01ad  LES BX,[BP + 0x8]
  004f:01b0  LEA AX,[BX + 0x19]
  004f:01b3  PUSH ES
  004f:01b4  PUSH AX
  004f:01b5  CALLF 0x01e6:011f
  004f:01ba  MOV word ptr [BP + -0x8],AX
  004f:01bd  CMP AX,-0x1
  004f:01c0  JLE 0x004f:0209
  004f:01c2  LES BX,[BP + 0xc]
  004f:01c5  MOV AX,word ptr ES:[BX + 0x8]
  004f:01c9  MOV DX,0x0
  004f:01cc  PUSH DX
  004f:01cd  PUSH AX
  004f:01ce  MOV AL,0xa
  004f:01d0  PUSH AX
  004f:01d1  MOV AL,0x30
  004f:01d3  PUSH AX
  004f:01d4  MOV AX,0x6
  004f:01d7  PUSH AX
  004f:01d8  LES BX,[BP + 0x8]
  004f:01db  LEA AX,[BX + 0x20]
  004f:01de  PUSH ES
  004f:01df  PUSH AX
  004f:01e0  CALLF 0x01e6:011f
  004f:01e5  MOV word ptr [BP + -0x8],AX
  004f:01e8  CMP AX,-0x1
  004f:01eb  JLE 0x004f:0209
  004f:01ed  LES BX,[BP + -0x4]
  004f:01f0  LEA DI,[BX + 0xa2]
  004f:01f4  PUSH ES
  004f:01f5  LES SI,[BP + 0xc]
  004f:01f8  MOV CX,0xa
  004f:01fb  PUSH DS
  004f:01fc  PUSH ES
  004f:01fd  MOV ES,word ptr [BP + -0xa]
  004f:0200  POP DS
  004f:0201  CLD
  004f:0202  MOVSB.REP ES:DI,SI
  004f:0204  POP DS
  004f:0205  POP CX
  004f:0206  MOV AX,0x2
  004f:0209  MOV SP,BP
  004f:020b  POP BP
  004f:020c  RET 0x10

FUN_004f_020f:
  004f:020f  PUSH BP
  004f:0210  MOV BP,SP
  004f:0212  SUB SP,0x4c
  004f:0215  LES BX,[BP + 0x4]
  004f:0218  LES AX,ES:[BX + 0x1a]
  004f:021c  MOV word ptr [BP + -0x4],AX
  004f:021f  MOV word ptr [BP + -0x2],ES
  004f:0222  LES BX,[BP + 0x4]
  004f:0225  LES BX,ES:[BX + 0x2]
  004f:0229  MOV word ptr [BP + -0x8],BX
  004f:022c  MOV word ptr [BP + -0x6],ES
  004f:022f  MOV AX,word ptr ES:[BX + 0x9c]
  004f:0234  OR AX,word ptr ES:[BX + 0x9a]
  004f:0239  JNZ 0x004f:023e
  004f:023b  JMP 0x004f:038b
  004f:023e  LES BX,[BP + 0x4]
  004f:0241  PUSH ES
  004f:0242  PUSH BX
  004f:0243  LEA AX,[BP + -0x1a]
  004f:0246  PUSH SS
  004f:0247  PUSH AX
  004f:0248  LEA AX,[BP + -0x48]
  004f:024b  PUSH SS
  004f:024c  PUSH AX
  004f:024d  CALL 0x004f:002e
  004f:0250  MOV word ptr [BP + -0x20],AX
  004f:0253  CMP AX,-0x1
  004f:0256  JLE 0x004f:027b
  004f:0258  CMP byte ptr [BP + -0x48],0xff
  004f:025c  JNZ 0x004f:02b2
  004f:025e  LES BX,[BP + 0x4]
  004f:0261  PUSH ES
  004f:0262  PUSH BX
  004f:0263  LEA AX,[BP + -0x1a]
  004f:0266  PUSH SS
  004f:0267  PUSH AX
  004f:0268  LEA AX,[BP + -0x47]
  004f:026b  PUSH SS
  004f:026c  PUSH AX
  004f:026d  LEA AX,[BP + -0x1c]
  004f:0270  PUSH SS
  004f:0271  PUSH AX
  004f:0272  CALL 0x004f:009e
  004f:0275  MOV word ptr [BP + -0x20],AX
  004f:0278  CMP AX,-0x1
  004f:027b  JG 0x004f:0280
  004f:027d  JMP 0x004f:038e
  004f:0280  LES BX,[BP + -0x4]
  004f:0283  LES BX,ES:[BX]
  004f:0286  PUSH ES
  004f:0287  PUSH BX
  004f:0288  LES BX,[BP + -0x8]
  004f:028b  PUSH word ptr ES:[BX + 0x9c]
  004f:0290  PUSH word ptr ES:[BX + 0x9a]
  004f:0295  LEA AX,[BX + 0x9e]
  004f:0299  PUSH ES
  004f:029a  PUSH AX
  004f:029b  LEA AX,[BP + -0x47]
  004f:029e  PUSH SS
  004f:029f  PUSH AX
  004f:02a0  LEA AX,[BP + -0x1c]
  004f:02a3  PUSH SS
  004f:02a4  PUSH AX
  004f:02a5  CALLF 0x01f3:0048
  004f:02aa  MOV word ptr [BP + -0x20],AX
  004f:02ad  CMP AX,-0x1
  004f:02b0  JLE 0x004f:032a
  004f:02b2  LES BX,[BP + 0x4]
  004f:02b5  LES BX,ES:[BX + 0x24]
  004f:02b9  MOV word ptr [BP + -0xc],BX
  004f:02bc  MOV word ptr [BP + -0xa],ES
  004f:02bf  MOV AX,word ptr ES:[BX + 0x2]
  004f:02c3  MOV word ptr [BP + -0x1e],AX
  004f:02c6  MOV SI,word ptr ES:[BX + 0x4]
  004f:02ca  MOV CL,byte ptr ES:[BX + SI + 0x8]
  004f:02ce  MOV byte ptr [BP + -0x4a],CL
  004f:02d1  MOV byte ptr [BP + -0x49],0x0
  004f:02d5  OR AX,AX
  004f:02d7  JZ 0x004f:02ef
  004f:02d9  CMP CL,0xa
  004f:02dc  JNC 0x004f:02ef
  004f:02de  MOV CH,0x0
  004f:02e0  XCHG CX,BX
  004f:02e2  MOV AL,byte ptr [BX + 0x0]
  004f:02e5  MOV BX,CX
  004f:02e7  MOV byte ptr ES:[BX + SI + 0x8],AL
  004f:02eb  MOV byte ptr [BP + -0x49],0xff
  004f:02ef  LES BX,[BP + -0x4]
  004f:02f2  LES BX,ES:[BX]
  004f:02f5  PUSH ES
  004f:02f6  PUSH BX
  004f:02f7  LES BX,[BP + -0x8]
  004f:02fa  PUSH word ptr ES:[BX + 0x9c]
  004f:02ff  PUSH word ptr ES:[BX + 0x9a]
  004f:0304  LEA AX,[BX + 0x9e]
  004f:0308  PUSH ES
  004f:0309  PUSH AX
  004f:030a  LES SI,[BP + -0xc]
  004f:030d  MOV DI,word ptr ES:[SI + 0x6]
  004f:0311  MOV BX,SI
  004f:0313  LEA AX,[BX + DI + 0x8]
  004f:0316  PUSH ES
  004f:0317  PUSH AX
  004f:0318  LEA AX,[BP + -0x1e]
  004f:031b  PUSH SS
  004f:031c  PUSH AX
  004f:031d  CALLF 0x01f3:0048
  004f:0322  MOV word ptr [BP + -0x20],AX
  004f:0325  CMP AX,-0x1
  004f:0328  JG 0x004f:032f
  004f:032a  MOV AX,0xfe20
  004f:032d  JMP 0x004f:038e
  004f:032f  CMP byte ptr [BP + -0x49],0xff
  004f:0333  JNZ 0x004f:0343
  004f:0335  LES BX,[BP + -0xc]
  004f:0338  MOV SI,word ptr ES:[BX + 0x4]
  004f:033c  MOV AL,byte ptr [BP + -0x4a]
  004f:033f  MOV byte ptr ES:[BX + SI + 0x8],AL
  004f:0343  CMP byte ptr [BP + -0x4a],0x6
  004f:0347  JZ 0x004f:0371
  004f:0349  LES BX,[BP + 0x4]
  004f:034c  PUSH ES
  004f:034d  PUSH BX
  004f:034e  MOV AX,0xf
  004f:0351  PUSH DS
  004f:0352  PUSH AX
  004f:0353  MOV AL,0x42
  004f:0355  PUSH AX
  004f:0356  LEA AX,[BP + -0x4b]
  004f:0359  PUSH SS
  004f:035a  PUSH AX
  004f:035b  CALLF 0x0019:0239
  004f:0360  MOV CX,0x2
  004f:0363  CMP AX,CX
  004f:0365  JL 0x004f:0371
  004f:0367  CMP byte ptr [BP + -0x4b],0xff
  004f:036b  JNZ 0x004f:0371
  004f:036d  MOV AX,CX
  004f:036f  JMP 0x004f:038e
  004f:0371  LES BX,[BP + -0x4]
  004f:0374  LES BX,ES:[BX]
  004f:0377  PUSH ES
  004f:0378  PUSH BX
  004f:0379  CALLF 0x01f3:0012
  004f:037e  MOV word ptr [BP + -0x20],AX
  004f:0381  CMP AX,-0x1
  004f:0384  JG 0x004f:038b
  004f:0386  MOV AX,0xfe17
  004f:0389  JMP 0x004f:038e
  004f:038b  MOV AX,0x2
  004f:038e  MOV SP,BP
  004f:0390  POP BP
  004f:0391  RET 0x4

DEKSTR_09_APR_84_0394:
  004f:0394  PUSH DS
  004f:0395  MOV DS,word ptr CS:[0x0]
  004f:039a  PUSH BP
  004f:039b  MOV BP,SP
  004f:039d  SUB SP,0x30
  004f:03a0  LES BX,[BP + 0x8]
  004f:03a3  LES AX,ES:[BX + 0x2]
  004f:03a7  MOV word ptr [BP + -0x1c],AX
  004f:03aa  MOV word ptr [BP + -0x1a],ES
  004f:03ad  LES BX,[BP + 0x8]
  004f:03b0  LES BX,ES:[BX + 0x24]
  004f:03b4  MOV word ptr [BP + -0x2a],BX
  004f:03b7  MOV word ptr [BP + -0x28],ES
  004f:03ba  LEA BX,[BX + 0x8]
  004f:03bd  MOV word ptr [BP + -0x2e],BX
  004f:03c0  MOV word ptr [BP + -0x2c],ES
  004f:03c3  MOV word ptr [BP + -0x26],0x0
  004f:03c8  CMP byte ptr ES:[BX + 0x5],0x5a
  004f:03cd  JNZ 0x004f:03d4
  004f:03cf  OR word ptr [BP + -0x26],0x8
  004f:03d4  LES BX,[BP + -0x2e]
  004f:03d7  CMP byte ptr ES:[BX + 0x7],0x47
  004f:03dc  JNZ 0x004f:03e3
  004f:03de  OR word ptr [BP + -0x26],0x10
  004f:03e3  LES BX,[BP + -0x2e]
  004f:03e6  CMP byte ptr ES:[BX + 0x9],0x56
  004f:03eb  JNZ 0x004f:03f2
  004f:03ed  OR word ptr [BP + -0x26],0x1
  004f:03f2  LES BX,[BP + -0x2e]
  004f:03f5  LEA AX,[BX + 0xb]
  004f:03f8  PUSH ES
  004f:03f9  PUSH AX
  004f:03fa  LES BX,[BP + -0x2e]
  004f:03fd  PUSH ES
  004f:03fe  PUSH BX
  004f:03ff  CALLF 0x01e2:0026
  004f:0404  LES BX,[BP + -0x2a]
  004f:0407  MOV word ptr ES:[BX + 0x6],AX
  004f:040b  MOV CX,word ptr ES:[BX + 0x4]
  004f:040f  SUB CX,AX
  004f:0411  INC CX
  004f:0412  MOV word ptr ES:[BX + 0x2],CX
  004f:0416  LES BX,[BP + 0x8]
  004f:0419  PUSH ES
  004f:041a  PUSH BX
  004f:041b  LEA AX,[BP + -0x24]
  004f:041e  PUSH SS
  004f:041f  PUSH AX
  004f:0420  CALLF 0x004b:01c8
  004f:0425  MOV word ptr [BP + -0x30],AX
  004f:0428  CMP AX,-0x1
  004f:042b  JLE 0x004f:04a1
  004f:042d  LES BX,[BP + -0x2e]
  004f:0430  LEA AX,[BX + 0x19]
  004f:0433  PUSH ES
  004f:0434  PUSH AX
  004f:0435  LES BX,[BP + -0x2e]
  004f:0438  PUSH ES
  004f:0439  PUSH BX
  004f:043a  CALLF 0x01e2:0026
  004f:043f  LES BX,[BP + -0x2a]
  004f:0442  MOV word ptr ES:[BX + 0x6],AX
  004f:0446  MOV CX,word ptr ES:[BX + 0x4]
  004f:044a  SUB CX,AX
  004f:044c  INC CX
  004f:044d  MOV word ptr ES:[BX + 0x2],CX
  004f:0451  LES BX,[BP + 0x8]
  004f:0454  PUSH ES
  004f:0455  PUSH BX
  004f:0456  LEA AX,[BP + -0x20]
  004f:0459  PUSH SS
  004f:045a  PUSH AX
  004f:045b  CALLF 0x004b:01c8
  004f:0460  MOV word ptr [BP + -0x30],AX
  004f:0463  CMP AX,-0x1
  004f:0466  JLE 0x004f:04a1
  004f:0468  LES BX,[BP + 0x8]
  004f:046b  PUSH ES
  004f:046c  PUSH BX
  004f:046d  LEA AX,[BP + -0x26]
  004f:0470  PUSH SS
  004f:0471  PUSH AX
  004f:0472  CALLF 0x0085:022b
  004f:0477  MOV word ptr [BP + -0x30],AX
  004f:047a  MOV CX,0x2
  004f:047d  CMP AX,CX
  004f:047f  JL 0x004f:0485
  004f:0481  MOV AX,CX
  004f:0483  JMP 0x004f:04a1
  004f:0485  MOV AX,word ptr [BP + -0x30]
  004f:0488  CMP AX,0xfded
  004f:048b  JZ 0x004f:0492
  004f:048d  CMP AX,0xfdec
  004f:0490  JNZ 0x004f:04a1
  004f:0492  LES BX,[BP + 0x8]
  004f:0495  PUSH ES
  004f:0496  PUSH BX
  004f:0497  LEA AX,[BP + -0x26]
  004f:049a  PUSH SS
  004f:049b  PUSH AX
  004f:049c  CALLF 0x0085:0739
  004f:04a1  MOV SP,BP
  004f:04a3  POP BP
  004f:04a4  POP DS
  004f:04a5  RETF 0x4

DEKSTR_09_APR_84_04a8:
  004f:04a8  PUSH DS
  004f:04a9  MOV DS,word ptr CS:[0x0]
  004f:04ae  PUSH BP
  004f:04af  MOV BP,SP
  004f:04b1  PUSH CX
  004f:04b2  PUSH CX
  004f:04b3  MOV AX,word ptr [BP + 0xa]
  004f:04b6  OR AX,word ptr [BP + 0x8]
  004f:04b9  JZ 0x004f:04f8
  004f:04bb  LES BX,[BP + 0x8]
  004f:04be  MOV AX,0x0
  004f:04c1  MOV word ptr ES:[BX],AX
  004f:04c4  MOV word ptr ES:[BX + 0x2],AX
  004f:04c8  LES BX,[BP + 0xc]
  004f:04cb  LES BX,ES:[BX + 0x2]
  004f:04cf  MOV word ptr [BP + -0x4],BX
  004f:04d2  MOV word ptr [BP + -0x2],ES
  004f:04d5  MOV AX,word ptr ES:[BX + 0x9c]
  004f:04da  OR AX,word ptr ES:[BX + 0x9a]
  004f:04df  JZ 0x004f:04f8
  004f:04e1  LES BX,[BP + -0x4]
  004f:04e4  MOV AX,word ptr ES:[BX + 0x9e]
  004f:04e9  MOV DX,word ptr ES:[BX + 0xa0]
  004f:04ee  LES BX,[BP + 0x8]
  004f:04f1  MOV word ptr ES:[BX],AX
  004f:04f4  MOV word ptr ES:[BX + 0x2],DX
  004f:04f8  MOV SP,BP
  004f:04fa  POP BP
  004f:04fb  POP DS
  004f:04fc  RETF 0x8

DEKSTR_09_APR_84_04ff:
  004f:04ff  PUSH DS
  004f:0500  MOV DS,word ptr CS:[0x0]
  004f:0505  PUSH BP
  004f:0506  MOV BP,SP
  004f:0508  SUB SP,0xa
  004f:050b  LES BX,[BP + 0xc]
  004f:050e  LES BX,ES:[BX + 0x2]
  004f:0512  MOV word ptr [BP + -0x4],BX
  004f:0515  MOV word ptr [BP + -0x2],ES
  004f:0518  MOV AX,word ptr ES:[BX + 0x9c]
  004f:051d  OR AX,word ptr ES:[BX + 0x9a]
  004f:0522  JZ 0x004f:0579
  004f:0524  LES BX,[BP + 0xc]
  004f:0527  LES BX,ES:[BX + 0x1a]
  004f:052b  MOV word ptr [BP + -0x8],BX
  004f:052e  MOV word ptr [BP + -0x6],ES
  004f:0531  LES BX,ES:[BX]
  004f:0534  PUSH ES
  004f:0535  PUSH BX
  004f:0536  LES BX,[BP + -0x4]
  004f:0539  PUSH word ptr ES:[BX + 0x9c]
  004f:053e  PUSH word ptr ES:[BX + 0x9a]
  004f:0543  PUSH word ptr [BP + 0xa]
  004f:0546  PUSH word ptr [BP + 0x8]
  004f:0549  CALLF 0x01f3:005a
  004f:054e  MOV word ptr [BP + -0xa],AX
  004f:0551  CMP AX,-0x1
  004f:0554  JG 0x004f:0566
  004f:0556  LES BX,[BP + 0xc]
  004f:0559  PUSH ES
  004f:055a  PUSH BX
  004f:055b  MOV AX,0xfed4
  004f:055e  PUSH AX
  004f:055f  CALLF 0x0182:0002
  004f:0564  JMP 0x004f:0579
  004f:0566  MOV AX,word ptr [BP + 0x8]
  004f:0569  MOV DX,word ptr [BP + 0xa]
  004f:056c  LES BX,[BP + -0x4]
  004f:056f  MOV word ptr ES:[BX + 0x9e],AX
  004f:0574  MOV word ptr ES:[BX + 0xa0],DX
  004f:0579  MOV SP,BP
  004f:057b  POP BP
  004f:057c  POP DS
  004f:057d  RETF 0x8
