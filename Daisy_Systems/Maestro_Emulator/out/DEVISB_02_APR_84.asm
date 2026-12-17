
FUN_00a9_0002:
  00a9:0002  PUSH BP
  00a9:0003  MOV BP,SP
  00a9:0005  SUB SP,0xe
  00a9:0008  LES BX,[BP + 0x8]
  00a9:000b  CMP word ptr ES:[BX + 0x4],0xff
  00a9:0011  JZ 0x00a9:0016
  00a9:0013  JMP 0x00a9:00ac
  00a9:0016  LES BX,[BP + 0xc]
  00a9:0019  LES BX,ES:[BX + 0x24]
  00a9:001d  MOV word ptr [BP + -0x4],BX
  00a9:0020  MOV word ptr [BP + -0x2],ES
  00a9:0023  MOV word ptr [0xc],0xffff
  00a9:0029  MOV AX,0x0
  00a9:002c  PUSH DS
  00a9:002d  PUSH AX
  00a9:002e  PUSH ES
  00a9:002f  LES SI,[BP + 0x8]
  00a9:0032  MOV DI,word ptr ES:[SI + 0x6]
  00a9:0036  POP ES
  00a9:0037  LEA AX,[BX + DI + 0x8]
  00a9:003a  PUSH ES
  00a9:003b  PUSH AX
  00a9:003c  LES BX,[BP + 0x8]
  00a9:003f  MOV AX,word ptr ES:[BX + 0x2]
  00a9:0043  PUSH AX
  00a9:0044  PUSH AX
  00a9:0045  LEA AX,[BP + -0x8]
  00a9:0048  PUSH SS
  00a9:0049  PUSH AX
  00a9:004a  CALLF 0x01f9:007e
  00a9:004f  MOV word ptr [BP + -0xe],AX
  00a9:0052  CMP AX,0x2
  00a9:0055  JL 0x00a9:00ac
  00a9:0057  MOV AX,0x0
  00a9:005a  PUSH DS
  00a9:005b  PUSH AX
  00a9:005c  LES SI,[BP + 0x8]
  00a9:005f  MOV DI,word ptr ES:[SI + 0x6]
  00a9:0063  LES BX,[BP + -0x4]
  00a9:0066  LEA AX,[BX + DI + 0x8]
  00a9:0069  PUSH ES
  00a9:006a  PUSH AX
  00a9:006b  LES BX,[BP + 0x8]
  00a9:006e  MOV AX,word ptr ES:[BX + 0x2]
  00a9:0072  PUSH AX
  00a9:0073  PUSH AX
  00a9:0074  LEA AX,[BP + -0xc]
  00a9:0077  PUSH SS
  00a9:0078  PUSH AX
  00a9:0079  CALLF 0x01f9:007e
  00a9:007e  MOV word ptr [BP + -0xe],AX
  00a9:0081  CMP AX,0x2
  00a9:0084  JL 0x00a9:008b
  00a9:0086  MOV AX,0xfe1e
  00a9:0089  JMP 0x00a9:00af
  00a9:008b  LES BX,[BP + 0x4]
  00a9:008e  CMP byte ptr ES:[BX],0x0
  00a9:0092  JNZ 0x00a9:00a1
  00a9:0094  PUSH ES
  00a9:0095  LES SI,[BP + -0x8]
  00a9:0098  MOV AL,byte ptr ES:[SI + 0x7]
  00a9:009c  POP ES
  00a9:009d  MOV byte ptr ES:[BX + 0x1],AL
  00a9:00a1  LES BX,[BP + 0x4]
  00a9:00a4  INC byte ptr ES:[BX]
  00a9:00a7  MOV AX,0x2
  00a9:00aa  JMP 0x00a9:00af
  00a9:00ac  MOV AX,0xfebe
  00a9:00af  MOV SP,BP
  00a9:00b1  POP BP
  00a9:00b2  RET 0xc

FUN_00a9_00b5:
  00a9:00b5  PUSH BP
  00a9:00b6  MOV BP,SP
  00a9:00b8  SUB SP,0x16
  00a9:00bb  LES BX,[BP + 0x4]
  00a9:00be  LES AX,ES:[BX + 0xe0]
  00a9:00c3  MOV word ptr [BP + -0x10],AX
  00a9:00c6  MOV word ptr [BP + -0xe],ES
  00a9:00c9  LES BX,[BP + 0x4]
  00a9:00cc  LES BX,ES:[BX + 0x2]
  00a9:00d0  MOV word ptr [BP + -0x4],BX
  00a9:00d3  MOV word ptr [BP + -0x2],ES
  00a9:00d6  LES BX,ES:[BX + 0x6a]
  00a9:00da  PUSH ES
  00a9:00db  PUSH BX
  00a9:00dc  CALLF 0x01e4:002e
  00a9:00e1  LES BX,[BP + -0x4]
  00a9:00e4  LES BX,ES:[BX + 0x6a]
  00a9:00e8  PUSH ES
  00a9:00e9  PUSH BX
  00a9:00ea  MOV AX,0x14
  00a9:00ed  PUSH AX
  00a9:00ee  LEA AX,[BP + -0xc]
  00a9:00f1  PUSH SS
  00a9:00f2  PUSH AX
  00a9:00f3  MOV AX,0x134
  00a9:00f6  PUSH DS
  00a9:00f7  PUSH AX
  00a9:00f8  CALLF 0x01f4:002d
  00a9:00fd  MOV word ptr [BP + -0x16],AX
  00a9:0100  CMP AX,-0x1
  00a9:0103  JLE 0x00a9:014c
  00a9:0105  LES AX,[0x0]
  00a9:0109  MOV word ptr [BP + -0xa],AX
  00a9:010c  MOV word ptr [BP + -0x8],ES
  00a9:010f  MOV word ptr [BP + -0x6],0x0
  00a9:0114  MOV AX,word ptr [BP + -0x6]
  00a9:0117  CMP AX,word ptr [0x8]
  00a9:011b  JNC 0x00a9:0156
  00a9:011d  LES BX,[BP + -0x4]
  00a9:0120  LES BX,ES:[BX + 0x6a]
  00a9:0124  PUSH ES
  00a9:0125  PUSH BX
  00a9:0126  MOV CX,0x8
  00a9:0129  MUL CX
  00a9:012b  MOV SI,AX
  00a9:012d  LES BX,[BP + -0xa]
  00a9:0130  MOV DX,word ptr ES:[BX + SI + 0x5]
  00a9:0134  INC DX
  00a9:0135  PUSH DX
  00a9:0136  LEA DX,[BP + -0xc]
  00a9:0139  PUSH SS
  00a9:013a  PUSH DX
  00a9:013b  LEA AX,[BX + SI]
  00a9:013d  PUSH ES
  00a9:013e  PUSH AX
  00a9:013f  CALLF 0x01f4:002d
  00a9:0144  MOV word ptr [BP + -0x16],AX
  00a9:0147  CMP AX,-0x1
  00a9:014a  JG 0x00a9:0151
  00a9:014c  MOV AX,0xfeb2
  00a9:014f  JMP 0x00a9:0167
  00a9:0151  INC word ptr [BP + -0x6]
  00a9:0154  JMP 0x00a9:0114
  00a9:0156  LES BX,[BP + -0x4]
  00a9:0159  LES BX,ES:[BX + 0x6a]
  00a9:015d  PUSH ES
  00a9:015e  PUSH BX
  00a9:015f  CALLF 0x01e4:002e
  00a9:0164  MOV AX,0x2
  00a9:0167  MOV SP,BP
  00a9:0169  POP BP
  00a9:016a  RET 0x4

FUN_00a9_016d:
  00a9:016d  PUSH BP
  00a9:016e  MOV BP,SP
  00a9:0170  SUB SP,0xe
  00a9:0173  MOV AL,0x0
  00a9:0175  LEA DI,[BP + -0xa]
  00a9:0178  MOV CX,0x2
  00a9:017b  PUSH SS
  00a9:017c  POP ES
  00a9:017d  CLD
  00a9:017e  STOSB.REP ES:DI
  00a9:0180  LES BX,[BP + 0x8]
  00a9:0183  LES BX,ES:[BX + 0x24]
  00a9:0187  PUSH ES
  00a9:0188  PUSH BX
  00a9:0189  CALLF 0x0184:0002
  00a9:018e  MOV word ptr [BP + -0xc],0x2
  00a9:0193  MOV word ptr [BP + -0x8],0x50
  00a9:0198  LES BX,[BP + 0x8]
  00a9:019b  LES BX,ES:[BX + 0x24]
  00a9:019f  PUSH ES
  00a9:01a0  PUSH BX
  00a9:01a1  LES BX,[BP + 0x8]
  00a9:01a4  LES BX,ES:[BX + 0x16]
  00a9:01a8  PUSH ES
  00a9:01a9  PUSH BX
  00a9:01aa  LEA AX,[BP + -0x8]
  00a9:01ad  PUSH SS
  00a9:01ae  PUSH AX
  00a9:01af  CALLF 0x004b:05ce
  00a9:01b4  MOV word ptr [BP + -0xe],AX
  00a9:01b7  CMP AX,0xfef3
  00a9:01ba  JNZ 0x00a9:01da
  00a9:01bc  MOV byte ptr [BP + -0x9],0x0
  00a9:01c0  MOV byte ptr [BP + -0xa],0x1
  00a9:01c4  CMP byte ptr [BP + -0xa],0x1
  00a9:01c8  JBE 0x00a9:0231
  00a9:01ca  LES BX,[BP + 0x8]
  00a9:01cd  PUSH ES
  00a9:01ce  PUSH BX
  00a9:01cf  MOV AX,0xfdfd
  00a9:01d2  PUSH AX
  00a9:01d3  CALLF 0x0182:0002
  00a9:01d8  JMP 0x00a9:024f
  00a9:01da  CMP word ptr [BP + -0xe],-0x1
  00a9:01de  JLE 0x00a9:01ed
  00a9:01e0  MOV AX,word ptr [BP + -0xe]
  00a9:01e3  CMP AX,0xfef3
  00a9:01e6  JZ 0x00a9:01c4
  00a9:01e8  CMP AX,-0x1
  00a9:01eb  JG 0x00a9:01f2
  00a9:01ed  MOV AX,word ptr [BP + -0xc]
  00a9:01f0  JMP 0x00a9:025f
  00a9:01f2  LES BX,[BP + 0x8]
  00a9:01f5  PUSH ES
  00a9:01f6  PUSH BX
  00a9:01f7  LEA AX,[BP + -0x8]
  00a9:01fa  PUSH SS
  00a9:01fb  PUSH AX
  00a9:01fc  LEA AX,[BP + -0xa]
  00a9:01ff  PUSH SS
  00a9:0200  PUSH AX
  00a9:0201  CALL 0x00a9:0002
  00a9:0204  MOV word ptr [BP + -0xe],AX
  00a9:0207  CMP word ptr [BP + -0xc],0x2
  00a9:020b  JL 0x00a9:0210
  00a9:020d  MOV word ptr [BP + -0xc],AX
  00a9:0210  LES BX,[BP + 0x8]
  00a9:0213  LES BX,ES:[BX + 0x24]
  00a9:0217  PUSH ES
  00a9:0218  PUSH BX
  00a9:0219  LES BX,[BP + 0x8]
  00a9:021c  LES BX,ES:[BX + 0x16]
  00a9:0220  PUSH ES
  00a9:0221  PUSH BX
  00a9:0222  LEA AX,[BP + -0x8]
  00a9:0225  PUSH SS
  00a9:0226  PUSH AX
  00a9:0227  CALLF 0x004b:05ce
  00a9:022c  MOV word ptr [BP + -0xe],AX
  00a9:022f  JMP 0x00a9:01e0
  00a9:0231  MOV AX,word ptr [BP + -0xc]
  00a9:0234  CMP AX,-0x1
  00a9:0237  JG 0x00a9:0251
  00a9:0239  LES BX,[BP + 0x8]
  00a9:023c  PUSH ES
  00a9:023d  PUSH BX
  00a9:023e  PUSH AX
  00a9:023f  CALLF 0x0182:0002
  00a9:0244  LES BX,[BP + 0x8]
  00a9:0247  PUSH ES
  00a9:0248  PUSH BX
  00a9:0249  CALL 0x00a9:00b5
  00a9:024c  MOV word ptr [BP + -0xc],AX
  00a9:024f  JMP 0x00a9:025c
  00a9:0251  MOV AL,byte ptr [BP + -0x9]
  00a9:0254  MOV AH,0x0
  00a9:0256  LES BX,[BP + 0x4]
  00a9:0259  MOV word ptr ES:[BX],AX
  00a9:025c  MOV AX,0x2
  00a9:025f  MOV SP,BP
  00a9:0261  POP BP
  00a9:0262  RET 0x8

DEVISB_02_APR_84_0265:
  00a9:0265  PUSH DS
  00a9:0266  MOV DS,word ptr CS:[0x0]
  00a9:026b  PUSH BP
  00a9:026c  MOV BP,SP
  00a9:026e  SUB SP,0x1a
  00a9:0271  LES BX,[BP + 0x14]
  00a9:0274  LES AX,ES:[BX + 0x24]
  00a9:0278  MOV word ptr [BP + -0xa],AX
  00a9:027b  MOV word ptr [BP + -0x8],ES
  00a9:027e  LES BX,[BP + 0x14]
  00a9:0281  LES AX,ES:[BX + 0x2]
  00a9:0285  MOV word ptr [BP + -0x6],AX
  00a9:0288  MOV word ptr [BP + -0x4],ES
  00a9:028b  LES BX,[BP + 0x10]
  00a9:028e  CMP word ptr ES:[BX + 0x4],0xff
  00a9:0294  JZ 0x00a9:0299
  00a9:0296  JMP 0x00a9:0373
  00a9:0299  LES SI,[BP + 0x8]
  00a9:029c  MOV word ptr ES:[SI + 0xc],0xffff
  00a9:02a2  PUSH ES
  00a9:02a3  PUSH SI
  00a9:02a4  LES SI,[BP + 0x10]
  00a9:02a7  MOV DI,word ptr ES:[SI + 0x6]
  00a9:02ab  LES BX,[BP + -0xa]
  00a9:02ae  LEA AX,[BX + DI + 0x8]
  00a9:02b1  PUSH ES
  00a9:02b2  PUSH AX
  00a9:02b3  LES BX,[BP + 0x10]
  00a9:02b6  MOV AX,word ptr ES:[BX + 0x2]
  00a9:02ba  PUSH AX
  00a9:02bb  PUSH AX
  00a9:02bc  LEA AX,[BP + -0x12]
  00a9:02bf  PUSH SS
  00a9:02c0  PUSH AX
  00a9:02c1  CALLF 0x01f9:007e
  00a9:02c6  MOV word ptr [BP + -0x18],AX
  00a9:02c9  CMP AX,-0x1
  00a9:02cc  JG 0x00a9:02d3
  00a9:02ce  MOV AX,0xfef2
  00a9:02d1  JMP 0x00a9:0305
  00a9:02d3  LES BX,[BP + 0x8]
  00a9:02d6  PUSH ES
  00a9:02d7  PUSH BX
  00a9:02d8  LES SI,[BP + 0x10]
  00a9:02db  MOV DI,word ptr ES:[SI + 0x6]
  00a9:02df  LES BX,[BP + -0xa]
  00a9:02e2  LEA AX,[BX + DI + 0x8]
  00a9:02e5  PUSH ES
  00a9:02e6  PUSH AX
  00a9:02e7  LES BX,[BP + 0x10]
  00a9:02ea  MOV AX,word ptr ES:[BX + 0x2]
  00a9:02ee  PUSH AX
  00a9:02ef  PUSH AX
  00a9:02f0  LEA AX,[BP + -0x16]
  00a9:02f3  PUSH SS
  00a9:02f4  PUSH AX
  00a9:02f5  CALLF 0x01f9:007e
  00a9:02fa  MOV word ptr [BP + -0x18],AX
  00a9:02fd  CMP AX,0x2
  00a9:0300  JL 0x00a9:0308
  00a9:0302  MOV AX,0xfef1
  00a9:0305  JMP 0x00a9:03ea
  00a9:0308  LES BX,[BP + -0x12]
  00a9:030b  CMP word ptr ES:[BX + 0xe],0x0
  00a9:0310  JNZ 0x00a9:0322
  00a9:0312  MOV AX,word ptr ES:[BX + 0xc]
  00a9:0316  LES BX,[BP + 0xc]
  00a9:0319  MOV word ptr ES:[BX],AX
  00a9:031c  INC word ptr ES:[BX + 0xa]
  00a9:0320  JMP 0x00a9:0371
  00a9:0322  LES BX,[BP + -0x12]
  00a9:0325  CMP word ptr ES:[BX + 0xe],0x1
  00a9:032a  JNZ 0x00a9:033d
  00a9:032c  MOV AX,word ptr ES:[BX + 0xc]
  00a9:0330  LES BX,[BP + 0xc]
  00a9:0333  MOV word ptr ES:[BX + 0x2],AX
  00a9:0337  INC word ptr ES:[BX + 0xc]
  00a9:033b  JMP 0x00a9:0320
  00a9:033d  LES BX,[BP + -0x12]
  00a9:0340  CMP word ptr ES:[BX + 0xe],0x2
  00a9:0345  JNZ 0x00a9:0358
  00a9:0347  MOV AX,word ptr ES:[BX + 0xc]
  00a9:034b  LES BX,[BP + 0xc]
  00a9:034e  MOV word ptr ES:[BX + 0x6],AX
  00a9:0352  INC word ptr ES:[BX + 0x10]
  00a9:0356  JMP 0x00a9:0320
  00a9:0358  LES BX,[BP + -0x12]
  00a9:035b  CMP word ptr ES:[BX + 0xe],0x3
  00a9:0360  JNZ 0x00a9:0320
  00a9:0362  MOV AX,word ptr ES:[BX + 0xc]
  00a9:0366  LES BX,[BP + 0xc]
  00a9:0369  MOV word ptr ES:[BX + 0x8],AX
  00a9:036d  INC word ptr ES:[BX + 0x12]
  00a9:0371  JMP 0x00a9:03e7
  00a9:0373  LES BX,[BP + 0x10]
  00a9:0376  CMP word ptr ES:[BX + 0x4],0x2f
  00a9:037b  JNZ 0x00a9:03e2
  00a9:037d  LES SI,[BP + -0xa]
  00a9:0380  MOV AX,word ptr ES:[SI + 0x6]
  00a9:0384  MOV word ptr [BP + -0xc],AX
  00a9:0387  MOV AX,word ptr ES:[SI + 0x2]
  00a9:038b  MOV word ptr [BP + -0xe],AX
  00a9:038e  PUSH ES
  00a9:038f  LES BX,[BP + 0x10]
  00a9:0392  MOV AX,word ptr ES:[BX + 0x6]
  00a9:0396  POP ES
  00a9:0397  MOV word ptr ES:[SI + 0x6],AX
  00a9:039b  PUSH ES
  00a9:039c  LES BX,[BP + 0x10]
  00a9:039f  MOV AX,word ptr ES:[BX + 0x2]
  00a9:03a3  POP ES
  00a9:03a4  MOV word ptr ES:[SI + 0x2],AX
  00a9:03a8  LES BX,[BP + 0x14]
  00a9:03ab  PUSH ES
  00a9:03ac  PUSH BX
  00a9:03ad  LEA AX,[BP + -0x19]
  00a9:03b0  PUSH SS
  00a9:03b1  PUSH AX
  00a9:03b2  CALLF 0x002f:0653
  00a9:03b7  MOV word ptr [BP + -0x18],AX
  00a9:03ba  CMP AX,-0x1
  00a9:03bd  JLE 0x00a9:03ea
  00a9:03bf  MOV AX,word ptr [BP + -0xc]
  00a9:03c2  LES BX,[BP + -0xa]
  00a9:03c5  MOV word ptr ES:[BX + 0x6],AX
  00a9:03c9  MOV AX,word ptr [BP + -0xe]
  00a9:03cc  MOV word ptr ES:[BX + 0x2],AX
  00a9:03d0  MOV AL,byte ptr [BP + -0x19]
  00a9:03d3  MOV AH,0x0
  00a9:03d5  LES BX,[BP + 0xc]
  00a9:03d8  MOV word ptr ES:[BX + 0x4],AX
  00a9:03dc  INC word ptr ES:[BX + 0xe]
  00a9:03e0  JMP 0x00a9:03e7
  00a9:03e2  MOV AX,0xfe49
  00a9:03e5  JMP 0x00a9:03ea
  00a9:03e7  MOV AX,0x2
  00a9:03ea  MOV SP,BP
  00a9:03ec  POP BP
  00a9:03ed  POP DS
  00a9:03ee  RETF 0x10

DEVISB_02_APR_84_03f1:
  00a9:03f1  PUSH DS
  00a9:03f2  MOV DS,word ptr CS:[0x0]
  00a9:03f7  PUSH BP
  00a9:03f8  MOV BP,SP
  00a9:03fa  PUSH CX
  00a9:03fb  MOV word ptr [BP + -0x2],0x0
  00a9:0400  MOV AX,word ptr [BP + -0x2]
  00a9:0403  CMP AX,0xa
  00a9:0406  JG 0x00a9:0417
  00a9:0408  MOV SI,AX
  00a9:040a  LES BX,[BP + 0x8]
  00a9:040d  MOV byte ptr ES:[BX + SI + 0xc],0x0
  00a9:0412  INC word ptr [BP + -0x2]
  00a9:0415  JMP 0x00a9:0400
  00a9:0417  LES BX,[BP + 0x8]
  00a9:041a  MOV AX,0xff
  00a9:041d  CMP word ptr ES:[BX + 0x4],AX
  00a9:0421  JNZ 0x00a9:042d
  00a9:0423  MOV byte ptr ES:[BX + 0xd],AL
  00a9:0427  MOV byte ptr ES:[BX + 0x14],AL
  00a9:042b  JMP 0x00a9:0439
  00a9:042d  LES BX,[BP + 0x8]
  00a9:0430  CMP word ptr ES:[BX + 0x4],0xb
  00a9:0435  JNZ 0x00a9:0447
  00a9:0437  MOV AL,0xff
  00a9:0439  MOV byte ptr ES:[BX + 0xf],AL
  00a9:043d  MOV byte ptr ES:[BX + 0x13],AL
  00a9:0441  MOV byte ptr ES:[BX + 0xe],AL
  00a9:0445  JMP 0x00a9:0469
  00a9:0447  LES BX,[BP + 0x8]
  00a9:044a  CMP word ptr ES:[BX + 0x4],0x1
  00a9:044f  JNZ 0x00a9:045d
  00a9:0451  MOV AL,0xff
  00a9:0453  MOV byte ptr ES:[BX + 0xd],AL
  00a9:0457  MOV byte ptr ES:[BX + 0x14],AL
  00a9:045b  JMP 0x00a9:0469
  00a9:045d  LES BX,[BP + 0x8]
  00a9:0460  MOV SI,word ptr ES:[BX + 0x4]
  00a9:0464  MOV byte ptr ES:[BX + SI + 0xc],0xff
  00a9:0469  MOV SP,BP
  00a9:046b  POP BP
  00a9:046c  POP DS
  00a9:046d  RETF 0x4

DEVISB_02_APR_84_0470:
  00a9:0470  PUSH DS
  00a9:0471  MOV DS,word ptr CS:[0x0]
  00a9:0476  PUSH BP
  00a9:0477  MOV BP,SP
  00a9:0479  SUB SP,0x62
  00a9:047c  LES BX,[BP + 0xc]
  00a9:047f  LES BX,ES:[BX + 0x2]
  00a9:0483  MOV word ptr [BP + -0x8],BX
  00a9:0486  MOV word ptr [BP + -0x6],ES
  00a9:0489  LES BX,ES:[BX + 0x6a]
  00a9:048d  PUSH ES
  00a9:048e  PUSH BX
  00a9:048f  CALLF 0x01e4:002e
  00a9:0494  LES BX,[BP + -0x8]
  00a9:0497  LES BX,ES:[BX + 0x6a]
  00a9:049b  PUSH ES
  00a9:049c  PUSH BX
  00a9:049d  MOV AX,0xd
  00a9:04a0  PUSH AX
  00a9:04a1  LEA AX,[BP + -0x2]
  00a9:04a4  PUSH SS
  00a9:04a5  PUSH AX
  00a9:04a6  MOV AX,0x184
  00a9:04a9  PUSH DS
  00a9:04aa  PUSH AX
  00a9:04ab  CALLF 0x01f4:002d
  00a9:04b0  MOV word ptr [BP + -0x10],AX
  00a9:04b3  CMP AX,-0x1
  00a9:04b6  JG 0x00a9:04bb
  00a9:04b8  JMP 0x00a9:08b8
  00a9:04bb  MOV word ptr [BP + -0xe],0x0
  00a9:04c0  MOV AX,0x0
  00a9:04c3  MOV DX,AX
  00a9:04c5  MOV word ptr [BP + -0xc],AX
  00a9:04c8  MOV word ptr [BP + -0xa],DX
  00a9:04cb  LES BX,[BP + 0x8]
  00a9:04ce  CMP word ptr ES:[BX + 0x2],0xff
  00a9:04d4  JNZ 0x00a9:04e0
  00a9:04d6  MOV word ptr [BP + -0xe],0x11
  00a9:04db  MOV AX,0x191
  00a9:04de  JMP 0x00a9:054a
  00a9:04e0  LES BX,[BP + 0x8]
  00a9:04e3  MOV BX,word ptr ES:[BX + 0x2]
  00a9:04e7  SHL BX,0x1
  00a9:04e9  JMP word ptr CS:[BX + 0x4ee]
  00a9:04fe  MOV word ptr [BP + -0xe],0x0
  00a9:0503  MOV AX,0x0
  00a9:0506  MOV DX,AX
  00a9:0508  MOV word ptr [BP + -0xc],AX
  00a9:050b  MOV word ptr [BP + -0xa],DX
  00a9:050e  JMP 0x00a9:0550
  00a9:0510  MOV word ptr [BP + -0xe],0x7
  00a9:0515  MOV AX,0x1a2
  00a9:0518  JMP 0x00a9:054a
  00a9:051a  MOV word ptr [BP + -0xe],0xb
  00a9:051f  MOV AX,0x1a9
  00a9:0522  JMP 0x00a9:054a
  00a9:0524  MOV word ptr [BP + -0xe],0x6
  00a9:0529  MOV AX,0x1b4
  00a9:052c  JMP 0x00a9:054a
  00a9:052e  MOV word ptr [BP + -0xe],0x8
  00a9:0533  MOV AX,0x1ba
  00a9:0536  JMP 0x00a9:054a
  00a9:0538  MOV word ptr [BP + -0xe],0xa
  00a9:053d  MOV AX,0x1c2
  00a9:0540  JMP 0x00a9:054a
  00a9:0542  MOV word ptr [BP + -0xe],0x6
  00a9:0547  MOV AX,0x1cc
  00a9:054a  MOV word ptr [BP + -0xc],AX
  00a9:054d  MOV word ptr [BP + -0xa],DS
  00a9:0550  LES BX,[BP + -0x8]
  00a9:0553  LES BX,ES:[BX + 0x6a]
  00a9:0557  PUSH ES
  00a9:0558  PUSH BX
  00a9:0559  PUSH word ptr [BP + -0xe]
  00a9:055c  LEA AX,[BP + -0x2]
  00a9:055f  PUSH SS
  00a9:0560  PUSH AX
  00a9:0561  LES BX,[BP + -0xc]
  00a9:0564  PUSH ES
  00a9:0565  PUSH BX
  00a9:0566  CALLF 0x01f4:002d
  00a9:056b  MOV word ptr [BP + -0x10],AX
  00a9:056e  CMP AX,-0x1
  00a9:0571  JG 0x00a9:0576
  00a9:0573  JMP 0x00a9:08b8
  00a9:0576  MOV word ptr [BP + -0xe],0x0
  00a9:057b  MOV AX,0x0
  00a9:057e  MOV DX,AX
  00a9:0580  MOV word ptr [BP + -0xc],AX
  00a9:0583  MOV word ptr [BP + -0xa],DX
  00a9:0586  LES BX,[BP + 0x8]
  00a9:0589  CMP word ptr ES:[BX + 0x4],0xff
  00a9:058f  JNZ 0x00a9:059b
  00a9:0591  MOV word ptr [BP + -0xe],0x1c
  00a9:0596  MOV AX,0x1d2
  00a9:0599  JMP 0x00a9:05d5
  00a9:059b  LES BX,[BP + 0x8]
  00a9:059e  CMP word ptr ES:[BX + 0x4],0xb
  00a9:05a3  JNZ 0x00a9:05af
  00a9:05a5  MOV word ptr [BP + -0xe],0x13
  00a9:05aa  MOV AX,0x1ee
  00a9:05ad  JMP 0x00a9:05d5
  00a9:05af  LES BX,[BP + 0x8]
  00a9:05b2  CMP word ptr ES:[BX + 0x4],0x1
  00a9:05b7  JNZ 0x00a9:05c3
  00a9:05b9  MOV word ptr [BP + -0xe],0x9
  00a9:05be  MOV AX,0x201
  00a9:05c1  JMP 0x00a9:05d5
  00a9:05c3  LES BX,[BP + 0x8]
  00a9:05c6  CMP word ptr ES:[BX + 0x4],0x7
  00a9:05cb  JNZ 0x00a9:05db
  00a9:05cd  MOV word ptr [BP + -0xe],0x6
  00a9:05d2  MOV AX,0x20a
  00a9:05d5  MOV word ptr [BP + -0xc],AX
  00a9:05d8  MOV word ptr [BP + -0xa],DS
  00a9:05db  LES BX,[BP + -0x8]
  00a9:05de  LES BX,ES:[BX + 0x6a]
  00a9:05e2  PUSH ES
  00a9:05e3  PUSH BX
  00a9:05e4  PUSH word ptr [BP + -0xe]
  00a9:05e7  LEA AX,[BP + -0x2]
  00a9:05ea  PUSH SS
  00a9:05eb  PUSH AX
  00a9:05ec  LES BX,[BP + -0xc]
  00a9:05ef  PUSH ES
  00a9:05f0  PUSH BX
  00a9:05f1  CALLF 0x01f4:002d
  00a9:05f6  MOV word ptr [BP + -0x10],AX
  00a9:05f9  CMP AX,-0x1
  00a9:05fc  JG 0x00a9:0601
  00a9:05fe  JMP 0x00a9:08b8
  00a9:0601  LES BX,[BP + 0x8]
  00a9:0604  MOV AX,word ptr ES:[BX + 0x4]
  00a9:0608  CMP AX,0x3
  00a9:060b  JZ 0x00a9:0617
  00a9:060d  CMP AX,0xff
  00a9:0610  JZ 0x00a9:0617
  00a9:0612  CMP AX,0xb
  00a9:0615  JNZ 0x00a9:067c
  00a9:0617  LES BX,[BP + 0x8]
  00a9:061a  CMP word ptr ES:[BX + 0xa],0x0
  00a9:061f  JNZ 0x00a9:0638
  00a9:0621  LES BX,[BP + -0x8]
  00a9:0624  LES BX,ES:[BX + 0x6a]
  00a9:0628  PUSH ES
  00a9:0629  PUSH BX
  00a9:062a  MOV AX,0x13
  00a9:062d  PUSH AX
  00a9:062e  LEA AX,[BP + -0x2]
  00a9:0631  PUSH SS
  00a9:0632  PUSH AX
  00a9:0633  MOV AX,0x210
  00a9:0636  JMP 0x00a9:0678
  00a9:0638  LES BX,[BP + 0x8]
  00a9:063b  CMP word ptr ES:[BX + 0xa],0x1
  00a9:0640  JNZ 0x00a9:0659
  00a9:0642  LES BX,[BP + -0x8]
  00a9:0645  LES BX,ES:[BX + 0x6a]
  00a9:0649  PUSH ES
  00a9:064a  PUSH BX
  00a9:064b  MOV AX,0xe
  00a9:064e  PUSH AX
  00a9:064f  LEA AX,[BP + -0x2]
  00a9:0652  PUSH SS
  00a9:0653  PUSH AX
  00a9:0654  MOV AX,0x223
  00a9:0657  JMP 0x00a9:0678
  00a9:0659  LES BX,[BP + 0x8]
  00a9:065c  CMP word ptr ES:[BX + 0xa],0x2
  00a9:0661  JNZ 0x00a9:0684
  00a9:0663  LES BX,[BP + -0x8]
  00a9:0666  LES BX,ES:[BX + 0x6a]
  00a9:066a  PUSH ES
  00a9:066b  PUSH BX
  00a9:066c  MOV AX,0x16
  00a9:066f  PUSH AX
  00a9:0670  LEA AX,[BP + -0x2]
  00a9:0673  PUSH SS
  00a9:0674  PUSH AX
  00a9:0675  MOV AX,0x231
  00a9:0678  PUSH DS
  00a9:0679  JMP 0x00a9:0726
  00a9:067c  LES BX,[BP + 0x8]
  00a9:067f  CMP word ptr ES:[BX + 0x4],0x2
  00a9:0684  JZ 0x00a9:0689
  00a9:0686  JMP 0x00a9:072f
  00a9:0689  LES BX,[BP + -0x8]
  00a9:068c  LES BX,ES:[BX + 0x6a]
  00a9:0690  PUSH ES
  00a9:0691  PUSH BX
  00a9:0692  MOV AX,0xb
  00a9:0695  PUSH AX
  00a9:0696  LEA AX,[BP + -0x2]
  00a9:0699  PUSH SS
  00a9:069a  PUSH AX
  00a9:069b  MOV AX,0x247
  00a9:069e  PUSH DS
  00a9:069f  PUSH AX
  00a9:06a0  CALLF 0x01f4:002d
  00a9:06a5  MOV word ptr [BP + -0x10],AX
  00a9:06a8  CMP AX,-0x1
  00a9:06ab  JG 0x00a9:06b0
  00a9:06ad  JMP 0x00a9:08ce
  00a9:06b0  LES BX,[BP + 0x8]
  00a9:06b3  MOV AX,word ptr ES:[BX + 0x6]
  00a9:06b7  CMP AX,0xff
  00a9:06ba  JZ 0x00a9:072f
  00a9:06bc  MOV word ptr [BP + -0x2],0x0
  00a9:06c1  MOV byte ptr [BP + -0x61],AL
  00a9:06c4  LES BX,[BP + 0xc]
  00a9:06c7  PUSH ES
  00a9:06c8  PUSH BX
  00a9:06c9  PUSH AX
  00a9:06ca  LEA AX,[BP + -0x5f]
  00a9:06cd  PUSH SS
  00a9:06ce  PUSH AX
  00a9:06cf  LEA AX,[BP + -0x2]
  00a9:06d2  PUSH SS
  00a9:06d3  PUSH AX
  00a9:06d4  CALLF 0x0124:0002
  00a9:06d9  MOV word ptr [BP + -0x10],AX
  00a9:06dc  CMP AX,-0x1
  00a9:06df  JG 0x00a9:0702
  00a9:06e1  MOV word ptr [BP + -0x2],0x0
  00a9:06e6  LES BX,[BP + 0x8]
  00a9:06e9  PUSH word ptr ES:[BX + 0x6]
  00a9:06ed  LEA AX,[BP + -0x2]
  00a9:06f0  PUSH SS
  00a9:06f1  PUSH AX
  00a9:06f2  LEA AX,[BP + -0x5f]
  00a9:06f5  PUSH SS
  00a9:06f6  PUSH AX
  00a9:06f7  CALLF 0x01e6:0069
  00a9:06fc  MOV byte ptr [BP + -0x60],0x21
  00a9:0700  JMP 0x00a9:0706
  00a9:0702  MOV byte ptr [BP + -0x60],0x2f
  00a9:0706  MOV SI,word ptr [BP + -0x2]
  00a9:0709  MOV byte ptr [BP + SI + -0x5f],0x20
  00a9:070d  ADD SI,0x2
  00a9:0710  MOV word ptr [BP + -0x2],SI
  00a9:0713  LES BX,[BP + -0x8]
  00a9:0716  LES BX,ES:[BX + 0x6a]
  00a9:071a  PUSH ES
  00a9:071b  PUSH BX
  00a9:071c  PUSH SI
  00a9:071d  LEA AX,[BP + -0x2]
  00a9:0720  PUSH SS
  00a9:0721  PUSH AX
  00a9:0722  LEA AX,[BP + -0x60]
  00a9:0725  PUSH SS
  00a9:0726  PUSH AX
  00a9:0727  CALLF 0x01f4:002d
  00a9:072c  MOV word ptr [BP + -0x10],AX
  00a9:072f  MOV word ptr [BP + -0xe],0x0
  00a9:0734  MOV AX,0x0
  00a9:0737  MOV DX,AX
  00a9:0739  MOV word ptr [BP + -0xc],AX
  00a9:073c  MOV word ptr [BP + -0xa],DX
  00a9:073f  LES BX,[BP + 0x8]
  00a9:0742  CMP word ptr ES:[BX + 0x8],0xff
  00a9:0748  JNZ 0x00a9:0754
  00a9:074a  MOV word ptr [BP + -0xe],0x11
  00a9:074f  MOV AX,0x252
  00a9:0752  JMP 0x00a9:0770
  00a9:0754  LES BX,[BP + 0x8]
  00a9:0757  CMP word ptr ES:[BX + 0x8],-0x1
  00a9:075c  JNZ 0x00a9:0768
  00a9:075e  MOV word ptr [BP + -0xe],0x9
  00a9:0763  MOV AX,0x263
  00a9:0766  JMP 0x00a9:0770
  00a9:0768  MOV word ptr [BP + -0xe],0x8
  00a9:076d  MOV AX,0x26c
  00a9:0770  MOV word ptr [BP + -0xc],AX
  00a9:0773  MOV word ptr [BP + -0xa],DS
  00a9:0776  LES BX,[BP + -0x8]
  00a9:0779  LES BX,ES:[BX + 0x6a]
  00a9:077d  PUSH ES
  00a9:077e  PUSH BX
  00a9:077f  PUSH word ptr [BP + -0xe]
  00a9:0782  LEA AX,[BP + -0x2]
  00a9:0785  PUSH SS
  00a9:0786  PUSH AX
  00a9:0787  LES BX,[BP + -0xc]
  00a9:078a  PUSH ES
  00a9:078b  PUSH BX
  00a9:078c  CALLF 0x01f4:002d
  00a9:0791  MOV word ptr [BP + -0x10],AX
  00a9:0794  CMP AX,-0x1
  00a9:0797  JG 0x00a9:079c
  00a9:0799  JMP 0x00a9:08ce
  00a9:079c  MOV word ptr [BP + -0xe],0x0
  00a9:07a1  MOV AX,0x0
  00a9:07a4  MOV DX,AX
  00a9:07a6  MOV word ptr [BP + -0xc],AX
  00a9:07a9  MOV word ptr [BP + -0xa],DX
  00a9:07ac  LES BX,[BP + 0x8]
  00a9:07af  CMP word ptr ES:[BX + 0x1a],0x0
  00a9:07b4  JNZ 0x00a9:07c0
  00a9:07b6  MOV word ptr [BP + -0xe],0xd
  00a9:07bb  MOV AX,0x274
  00a9:07be  JMP 0x00a9:0804
  00a9:07c0  LES BX,[BP + 0x8]
  00a9:07c3  CMP word ptr ES:[BX + 0x1a],0x5
  00a9:07c8  JNZ 0x00a9:07d4
  00a9:07ca  MOV word ptr [BP + -0xe],0xd
  00a9:07cf  MOV AX,0x281
  00a9:07d2  JMP 0x00a9:0804
  00a9:07d4  LES BX,[BP + 0x8]
  00a9:07d7  CMP word ptr ES:[BX + 0x1a],0x3
  00a9:07dc  JNZ 0x00a9:07e8
  00a9:07de  MOV word ptr [BP + -0xe],0x9
  00a9:07e3  MOV AX,0x28e
  00a9:07e6  JMP 0x00a9:0804
  00a9:07e8  LES BX,[BP + 0x8]
  00a9:07eb  CMP word ptr ES:[BX + 0x1a],0x6
  00a9:07f0  JNZ 0x00a9:07fc
  00a9:07f2  MOV word ptr [BP + -0xe],0x9
  00a9:07f7  MOV AX,0x297
  00a9:07fa  JMP 0x00a9:0804
  00a9:07fc  MOV word ptr [BP + -0xe],0x4
  00a9:0801  MOV AX,0x2a0
  00a9:0804  MOV word ptr [BP + -0xc],AX
  00a9:0807  MOV word ptr [BP + -0xa],DS
  00a9:080a  LES BX,[BP + -0x8]
  00a9:080d  LES BX,ES:[BX + 0x6a]
  00a9:0811  PUSH ES
  00a9:0812  PUSH BX
  00a9:0813  PUSH word ptr [BP + -0xe]
  00a9:0816  LEA AX,[BP + -0x2]
  00a9:0819  PUSH SS
  00a9:081a  PUSH AX
  00a9:081b  LES BX,[BP + -0xc]
  00a9:081e  PUSH ES
  00a9:081f  PUSH BX
  00a9:0820  CALLF 0x01f4:002d
  00a9:0825  MOV word ptr [BP + -0x10],AX
  00a9:0828  CMP AX,-0x1
  00a9:082b  JLE 0x00a9:0892
  00a9:082d  LES BX,[BP + 0x8]
  00a9:0830  CMP word ptr ES:[BX + 0x1a],0x0
  00a9:0835  JNZ 0x00a9:0856
  00a9:0837  CMP word ptr ES:[BX + 0x74],0x1
  00a9:083c  JNZ 0x00a9:0856
  00a9:083e  LES BX,[BP + -0x8]
  00a9:0841  LES BX,ES:[BX + 0x6a]
  00a9:0845  PUSH ES
  00a9:0846  PUSH BX
  00a9:0847  MOV AX,0x6
  00a9:084a  PUSH AX
  00a9:084b  LEA AX,[BP + -0x2]
  00a9:084e  PUSH SS
  00a9:084f  PUSH AX
  00a9:0850  MOV AX,0x2a4
  00a9:0853  PUSH DS
  00a9:0854  JMP 0x00a9:0886
  00a9:0856  MOV word ptr [BP + -0x4],0x0
  00a9:085b  LES BX,[BP + 0x8]
  00a9:085e  PUSH word ptr ES:[BX + 0x74]
  00a9:0862  LEA AX,[BP + -0x4]
  00a9:0865  PUSH SS
  00a9:0866  PUSH AX
  00a9:0867  LEA AX,[BP + -0x60]
  00a9:086a  PUSH SS
  00a9:086b  PUSH AX
  00a9:086c  CALLF 0x01e6:0069
  00a9:0871  LES BX,[BP + -0x8]
  00a9:0874  LES BX,ES:[BX + 0x6a]
  00a9:0878  PUSH ES
  00a9:0879  PUSH BX
  00a9:087a  PUSH word ptr [BP + -0x4]
  00a9:087d  LEA AX,[BP + -0x2]
  00a9:0880  PUSH SS
  00a9:0881  PUSH AX
  00a9:0882  LEA AX,[BP + -0x60]
  00a9:0885  PUSH SS
  00a9:0886  PUSH AX
  00a9:0887  CALLF 0x01f4:002d
  00a9:088c  MOV word ptr [BP + -0x10],AX
  00a9:088f  CMP AX,-0x1
  00a9:0892  JLE 0x00a9:08b8
  00a9:0894  LES BX,[BP + -0x8]
  00a9:0897  LES BX,ES:[BX + 0x6a]
  00a9:089b  PUSH ES
  00a9:089c  PUSH BX
  00a9:089d  MOV AX,0x14
  00a9:08a0  PUSH AX
  00a9:08a1  LEA AX,[BP + -0x2]
  00a9:08a4  PUSH SS
  00a9:08a5  PUSH AX
  00a9:08a6  MOV AX,0x2aa
  00a9:08a9  PUSH DS
  00a9:08aa  PUSH AX
  00a9:08ab  CALLF 0x01f4:002d
  00a9:08b0  MOV word ptr [BP + -0x10],AX
  00a9:08b3  CMP AX,-0x1
  00a9:08b6  JG 0x00a9:08bd
  00a9:08b8  MOV AX,0xfeb2
  00a9:08bb  JMP 0x00a9:08ce
  00a9:08bd  LES BX,[BP + -0x8]
  00a9:08c0  LES BX,ES:[BX + 0x6a]
  00a9:08c4  PUSH ES
  00a9:08c5  PUSH BX
  00a9:08c6  CALLF 0x01e4:002e
  00a9:08cb  MOV AX,0x2
  00a9:08ce  MOV SP,BP
  00a9:08d0  POP BP
  00a9:08d1  POP DS
  00a9:08d2  RETF 0x8

DEVISB_02_APR_84_08d5:
  00a9:08d5  PUSH DS
  00a9:08d6  MOV DS,word ptr CS:[0x0]
  00a9:08db  PUSH BP
  00a9:08dc  MOV BP,SP
  00a9:08de  SUB SP,0x10
  00a9:08e1  LES BX,[BP + 0xc]
  00a9:08e4  LES BX,ES:[BX + 0x2]
  00a9:08e8  MOV word ptr [BP + -0x4],BX
  00a9:08eb  MOV word ptr [BP + -0x2],ES
  00a9:08ee  LES BX,ES:[BX + 0x6a]
  00a9:08f2  PUSH ES
  00a9:08f3  PUSH BX
  00a9:08f4  CALLF 0x01e4:002e
  00a9:08f9  LES BX,[BP + -0x4]
  00a9:08fc  LES BX,ES:[BX + 0x6a]
  00a9:0900  PUSH ES
  00a9:0901  PUSH BX
  00a9:0902  MOV AX,0x19
  00a9:0905  PUSH AX
  00a9:0906  LEA AX,[BP + -0xe]
  00a9:0909  PUSH SS
  00a9:090a  PUSH AX
  00a9:090b  MOV AX,0x2be
  00a9:090e  PUSH DS
  00a9:090f  PUSH AX
  00a9:0910  CALLF 0x01f4:002d
  00a9:0915  MOV word ptr [BP + -0x10],AX
  00a9:0918  CMP AX,-0x1
  00a9:091b  JLE 0x00a9:0970
  00a9:091d  LES BX,[BP + 0x8]
  00a9:0920  LES AX,ES:[BX]
  00a9:0923  MOV word ptr [BP + -0xc],AX
  00a9:0926  MOV word ptr [BP + -0xa],ES
  00a9:0929  LES BX,[BP + 0x8]
  00a9:092c  MOV AX,word ptr ES:[BX + 0x8]
  00a9:0930  DEC AX
  00a9:0931  MOV word ptr [BP + -0x8],AX
  00a9:0934  MOV word ptr [BP + -0x6],0x0
  00a9:0939  MOV AX,word ptr [BP + -0x6]
  00a9:093c  CMP AX,word ptr [BP + -0x8]
  00a9:093f  JA 0x00a9:097a
  00a9:0941  LES BX,[BP + -0x4]
  00a9:0944  LES BX,ES:[BX + 0x6a]
  00a9:0948  PUSH ES
  00a9:0949  PUSH BX
  00a9:094a  MOV CX,0x10
  00a9:094d  MUL CX
  00a9:094f  MOV SI,AX
  00a9:0951  LES BX,[BP + -0xc]
  00a9:0954  MOV DX,word ptr ES:[BX + SI + 0xa]
  00a9:0958  INC DX
  00a9:0959  PUSH DX
  00a9:095a  LEA DX,[BP + -0xe]
  00a9:095d  PUSH SS
  00a9:095e  PUSH DX
  00a9:095f  LEA AX,[BX + SI]
  00a9:0961  PUSH ES
  00a9:0962  PUSH AX
  00a9:0963  CALLF 0x01f4:002d
  00a9:0968  MOV word ptr [BP + -0x10],AX
  00a9:096b  CMP AX,-0x1
  00a9:096e  JG 0x00a9:0975
  00a9:0970  MOV AX,0xfeb2
  00a9:0973  JMP 0x00a9:098b
  00a9:0975  INC word ptr [BP + -0x6]
  00a9:0978  JNZ 0x00a9:0939
  00a9:097a  LES BX,[BP + -0x4]
  00a9:097d  LES BX,ES:[BX + 0x6a]
  00a9:0981  PUSH ES
  00a9:0982  PUSH BX
  00a9:0983  CALLF 0x01e4:002e
  00a9:0988  MOV AX,0x2
  00a9:098b  MOV SP,BP
  00a9:098d  POP BP
  00a9:098e  POP DS
  00a9:098f  RETF 0x8

FUN_00a9_0992:
  00a9:0992  PUSH BP
  00a9:0993  MOV BP,SP
  00a9:0995  PUSH CX
  00a9:0996  LES BX,[BP + 0x4]
  00a9:0999  PUSH ES
  00a9:099a  PUSH BX
  00a9:099b  CALLF 0x00a9:03f1
  00a9:09a0  LES BX,[BP + 0x8]
  00a9:09a3  PUSH ES
  00a9:09a4  PUSH BX
  00a9:09a5  LES BX,[BP + 0x4]
  00a9:09a8  PUSH ES
  00a9:09a9  PUSH BX
  00a9:09aa  MOV AX,0x4000
  00a9:09ad  PUSH AX
  00a9:09ae  MOV AX,0x2
  00a9:09b1  PUSH AX
  00a9:09b2  CALLF 0x00a7:07fb
  00a9:09b7  MOV word ptr [BP + -0x2],AX
  00a9:09ba  MOV SP,BP
  00a9:09bc  POP BP
  00a9:09bd  RET 0x8

DEVISB_02_APR_84_09c0:
  00a9:09c0  PUSH DS
  00a9:09c1  MOV DS,word ptr CS:[0x0]
  00a9:09c6  PUSH BP
  00a9:09c7  MOV BP,SP
  00a9:09c9  SUB SP,0x34
  00a9:09cc  LES BX,[BP + 0xc]
  00a9:09cf  LES AX,ES:[BX + 0x24]
  00a9:09d3  MOV word ptr [BP + -0x4],AX
  00a9:09d6  MOV word ptr [BP + -0x2],ES
  00a9:09d9  PUSH ES
  00a9:09da  PUSH AX
  00a9:09db  CALLF 0x0184:0002
  00a9:09e0  MOV word ptr [BP + -0xc],0x50
  00a9:09e5  MOV AX,0xff
  00a9:09e8  MOV word ptr [BP + -0x22],AX
  00a9:09eb  MOV word ptr [BP + -0x20],AX
  00a9:09ee  MOV word ptr [BP + -0x1e],AX
  00a9:09f1  MOV word ptr [BP + -0x1c],0xffff
  00a9:09f6  MOV AX,0x0
  00a9:09f9  MOV word ptr [BP + -0x1a],AX
  00a9:09fc  MOV word ptr [BP + -0x18],AX
  00a9:09ff  MOV word ptr [BP + -0x16],AX
  00a9:0a02  MOV word ptr [BP + -0x14],AX
  00a9:0a05  MOV word ptr [BP + -0x12],AX
  00a9:0a08  MOV word ptr [BP + -0x10],AX
  00a9:0a0b  LES BX,[BP + -0x4]
  00a9:0a0e  PUSH ES
  00a9:0a0f  PUSH BX
  00a9:0a10  LES BX,[BP + 0xc]
  00a9:0a13  LES BX,ES:[BX + 0x16]
  00a9:0a17  PUSH ES
  00a9:0a18  PUSH BX
  00a9:0a19  LEA AX,[BP + -0xc]
  00a9:0a1c  PUSH SS
  00a9:0a1d  PUSH AX
  00a9:0a1e  CALLF 0x004b:05ce
  00a9:0a23  MOV word ptr [BP + -0x34],AX
  00a9:0a26  MOV AX,word ptr [BP + -0x34]
  00a9:0a29  CMP AX,0xfef3
  00a9:0a2c  JZ 0x00a9:0a7f
  00a9:0a2e  CMP AX,-0x1
  00a9:0a31  JLE 0x00a9:0a7d
  00a9:0a33  LES BX,[BP + 0xc]
  00a9:0a36  PUSH ES
  00a9:0a37  PUSH BX
  00a9:0a38  LEA AX,[BP + -0xc]
  00a9:0a3b  PUSH SS
  00a9:0a3c  PUSH AX
  00a9:0a3d  LEA AX,[BP + -0x22]
  00a9:0a40  PUSH SS
  00a9:0a41  PUSH AX
  00a9:0a42  MOV AX,0x26
  00a9:0a45  PUSH DS
  00a9:0a46  PUSH AX
  00a9:0a47  CALLF 0x00a9:0265
  00a9:0a4c  MOV word ptr [BP + -0x34],AX
  00a9:0a4f  CMP AX,-0x1
  00a9:0a52  JG 0x00a9:0a0b
  00a9:0a54  CMP AX,0xfef2
  00a9:0a57  JZ 0x00a9:0a5e
  00a9:0a59  CMP AX,0xfef1
  00a9:0a5c  JNZ 0x00a9:0a7a
  00a9:0a5e  LES BX,[BP + 0xc]
  00a9:0a61  PUSH ES
  00a9:0a62  PUSH BX
  00a9:0a63  MOV AX,0x26
  00a9:0a66  PUSH DS
  00a9:0a67  PUSH AX
  00a9:0a68  CALLF 0x00a9:08d5
  00a9:0a6d  MOV word ptr [BP + -0x34],AX
  00a9:0a70  CMP AX,-0x1
  00a9:0a73  JLE 0x00a9:0abb
  00a9:0a75  MOV AX,0x2
  00a9:0a78  JMP 0x00a9:0abb
  00a9:0a7a  MOV AX,word ptr [BP + -0x34]
  00a9:0a7d  JMP 0x00a9:0abb
  00a9:0a7f  MOV AX,0x1
  00a9:0a82  CMP word ptr [BP + -0x18],AX
  00a9:0a85  JG 0x00a9:0ab8
  00a9:0a87  CMP word ptr [BP + -0x16],AX
  00a9:0a8a  JG 0x00a9:0ab8
  00a9:0a8c  CMP word ptr [BP + -0x14],AX
  00a9:0a8f  JG 0x00a9:0ab8
  00a9:0a91  CMP word ptr [BP + -0x12],AX
  00a9:0a94  JG 0x00a9:0ab8
  00a9:0a96  CMP word ptr [BP + -0x10],AX
  00a9:0a99  JG 0x00a9:0ab8
  00a9:0a9b  CMP word ptr [BP + -0x14],0x1
  00a9:0a9f  JNZ 0x00a9:0abe
  00a9:0aa1  MOV AX,0x2
  00a9:0aa4  CMP word ptr [BP + -0x20],AX
  00a9:0aa7  JZ 0x00a9:0abe
  00a9:0aa9  LES BX,[BP + 0x8]
  00a9:0aac  CMP word ptr ES:[BX + 0x4],AX
  00a9:0ab0  JNZ 0x00a9:0ab8
  00a9:0ab2  CMP word ptr [BP + -0x16],0x0
  00a9:0ab6  JZ 0x00a9:0abe
  00a9:0ab8  MOV AX,0xfe49
  00a9:0abb  JMP 0x00a9:0c34
  00a9:0abe  LES BX,[BP + 0x8]
  00a9:0ac1  MOV AX,word ptr ES:[BX + 0x1a]
  00a9:0ac5  MOV word ptr [BP + -0xe],AX
  00a9:0ac8  LES AX,ES:[BX + 0x78]
  00a9:0acc  MOV word ptr [BP + -0x26],AX
  00a9:0acf  MOV word ptr [BP + -0x24],ES
  00a9:0ad2  LES BX,[BP + 0x8]
  00a9:0ad5  LES AX,ES:[BX + 0x7c]
  00a9:0ad9  MOV word ptr [BP + -0x2a],AX
  00a9:0adc  MOV word ptr [BP + -0x28],ES
  00a9:0adf  LES BX,[BP + 0x8]
  00a9:0ae2  LES AX,ES:[BX + 0x80]
  00a9:0ae7  MOV word ptr [BP + -0x2e],AX
  00a9:0aea  MOV word ptr [BP + -0x2c],ES
  00a9:0aed  LES BX,[BP + 0x8]
  00a9:0af0  LES AX,ES:[BX + 0x84]
  00a9:0af5  MOV word ptr [BP + -0x32],AX
  00a9:0af8  MOV word ptr [BP + -0x30],ES
  00a9:0afb  LES BX,[BP + 0xc]
  00a9:0afe  PUSH ES
  00a9:0aff  PUSH BX
  00a9:0b00  LES BX,[BP + 0x8]
  00a9:0b03  PUSH ES
  00a9:0b04  PUSH BX
  00a9:0b05  MOV AX,0x2
  00a9:0b08  PUSH AX
  00a9:0b09  CALLF 0x00a7:08ef
  00a9:0b0e  MOV word ptr [BP + -0x34],AX
  00a9:0b11  CMP AX,-0x1
  00a9:0b14  JLE 0x00a9:0abb
  00a9:0b16  CMP word ptr [BP + -0x18],0x1
  00a9:0b1a  JNZ 0x00a9:0b26
  00a9:0b1c  MOV AX,word ptr [BP + -0x22]
  00a9:0b1f  LES BX,[BP + 0x8]
  00a9:0b22  MOV word ptr ES:[BX + 0x2],AX
  00a9:0b26  CMP word ptr [BP + -0x16],0x1
  00a9:0b2a  JNZ 0x00a9:0b36
  00a9:0b2c  MOV AX,word ptr [BP + -0x20]
  00a9:0b2f  LES BX,[BP + 0x8]
  00a9:0b32  MOV word ptr ES:[BX + 0x4],AX
  00a9:0b36  CMP word ptr [BP + -0x14],0x1
  00a9:0b3a  JNZ 0x00a9:0b46
  00a9:0b3c  MOV AX,word ptr [BP + -0x1e]
  00a9:0b3f  LES BX,[BP + 0x8]
  00a9:0b42  MOV word ptr ES:[BX + 0x6],AX
  00a9:0b46  CMP word ptr [BP + -0x12],0x1
  00a9:0b4a  JNZ 0x00a9:0b56
  00a9:0b4c  MOV AX,word ptr [BP + -0x1c]
  00a9:0b4f  LES BX,[BP + 0x8]
  00a9:0b52  MOV word ptr ES:[BX + 0x8],AX
  00a9:0b56  CMP word ptr [BP + -0x10],0x1
  00a9:0b5a  JNZ 0x00a9:0b76
  00a9:0b5c  LES BX,[BP + 0x8]
  00a9:0b5f  CMP word ptr ES:[BX + 0x4],0xb
  00a9:0b64  JZ 0x00a9:0b6c
  00a9:0b66  MOV word ptr ES:[BX + 0x4],0x3
  00a9:0b6c  MOV AX,word ptr [BP + -0x1a]
  00a9:0b6f  LES BX,[BP + 0x8]
  00a9:0b72  MOV word ptr ES:[BX + 0xa],AX
  00a9:0b76  LES BX,[BP + 0x8]
  00a9:0b79  MOV AX,word ptr ES:[BX + 0x1a]
  00a9:0b7d  CMP AX,0x6
  00a9:0b80  JZ 0x00a9:0ba6
  00a9:0b82  OR AX,AX
  00a9:0b84  JNZ 0x00a9:0b9f
  00a9:0b86  PUSH ES
  00a9:0b87  PUSH BX
  00a9:0b88  CALLF 0x00a9:03f1
  00a9:0b8d  LES BX,[BP + 0xc]
  00a9:0b90  PUSH ES
  00a9:0b91  PUSH BX
  00a9:0b92  LES BX,[BP + 0x8]
  00a9:0b95  PUSH ES
  00a9:0b96  PUSH BX
  00a9:0b97  CALLF 0x00a9:0c3b
  00a9:0b9c  JMP 0x00a9:0c31
  00a9:0b9f  LES AX,[BP + -0x26]
  00a9:0ba2  MOV DI,ES
  00a9:0ba4  OR DI,AX
  00a9:0ba6  JZ 0x00a9:0c04
  00a9:0ba8  PUSH ES
  00a9:0ba9  LES BX,[BP + 0x8]
  00a9:0bac  MOV word ptr ES:[BX + 0x78],AX
  00a9:0bb0  POP DX
  00a9:0bb1  MOV word ptr ES:[BX + 0x7a],DX
  00a9:0bb5  PUSH ES
  00a9:0bb6  LES CX,[BP + -0x2a]
  00a9:0bb9  PUSH ES
  00a9:0bba  MOV ES,word ptr [BP + -0x36]
  00a9:0bbd  MOV word ptr ES:[BX + 0x7c],CX
  00a9:0bc1  POP DI
  00a9:0bc2  MOV word ptr ES:[BX + 0x7e],DI
  00a9:0bc6  LES CX,[BP + -0x2e]
  00a9:0bc9  PUSH ES
  00a9:0bca  MOV ES,word ptr [BP + -0x36]
  00a9:0bcd  MOV word ptr ES:[BX + 0x80],CX
  00a9:0bd2  POP DI
  00a9:0bd3  MOV word ptr ES:[BX + 0x82],DI
  00a9:0bd8  LES CX,[BP + -0x32]
  00a9:0bdb  PUSH ES
  00a9:0bdc  MOV ES,word ptr [BP + -0x36]
  00a9:0bdf  MOV word ptr ES:[BX + 0x84],CX
  00a9:0be4  POP DI
  00a9:0be5  MOV word ptr ES:[BX + 0x86],DI
  00a9:0bea  XCHG AX,BX
  00a9:0beb  MOV DX,ES
  00a9:0bed  MOV CL,byte ptr ES:[BX + 0x5]
  00a9:0bf1  MOV CH,0x0
  00a9:0bf3  MOV BX,AX
  00a9:0bf5  POP ES
  00a9:0bf6  MOV DX,word ptr ES:[BX + 0x2]
  00a9:0bfa  CMP CX,DX
  00a9:0bfc  JZ 0x00a9:0c04
  00a9:0bfe  CMP DX,0xff
  00a9:0c02  JNZ 0x00a9:0c22
  00a9:0c04  LES BX,[BP + 0x8]
  00a9:0c07  MOV word ptr ES:[BX + 0x18],0xff
  00a9:0c0d  LES BX,[BP + 0xc]
  00a9:0c10  PUSH ES
  00a9:0c11  PUSH BX
  00a9:0c12  LES BX,[BP + 0x8]
  00a9:0c15  PUSH ES
  00a9:0c16  PUSH BX
  00a9:0c17  CALL 0x00a9:0992
  00a9:0c1a  MOV word ptr [BP + -0x34],AX
  00a9:0c1d  CMP AX,-0x1
  00a9:0c20  JLE 0x00a9:0c34
  00a9:0c22  LES BX,[BP + 0xc]
  00a9:0c25  PUSH ES
  00a9:0c26  PUSH BX
  00a9:0c27  LES BX,[BP + 0x8]
  00a9:0c2a  PUSH ES
  00a9:0c2b  PUSH BX
  00a9:0c2c  CALLF 0x00a9:0470
  00a9:0c31  MOV word ptr [BP + -0x34],AX
  00a9:0c34  MOV SP,BP
  00a9:0c36  POP BP
  00a9:0c37  POP DS
  00a9:0c38  RETF 0x8

DEVISB_02_APR_84_0c3b:
  00a9:0c3b  PUSH DS
  00a9:0c3c  MOV DS,word ptr CS:[0x0]
  00a9:0c41  PUSH BP
  00a9:0c42  MOV BP,SP
  00a9:0c44  SUB SP,0x16
  00a9:0c47  LES BX,[BP + 0xc]
  00a9:0c4a  LES AX,ES:[BX + 0x2]
  00a9:0c4e  MOV word ptr [BP + -0x4],AX
  00a9:0c51  MOV word ptr [BP + -0x2],ES
  00a9:0c54  LES BX,[BP + 0xc]
  00a9:0c57  LES AX,ES:[BX + 0x24]
  00a9:0c5b  MOV word ptr [BP + -0x8],AX
  00a9:0c5e  MOV word ptr [BP + -0x6],ES
  00a9:0c61  MOV AX,0x0
  00a9:0c64  MOV DX,AX
  00a9:0c66  MOV word ptr [BP + -0xc],AX
  00a9:0c69  MOV word ptr [BP + -0xa],DX
  00a9:0c6c  LES BX,[BP + 0xc]
  00a9:0c6f  PUSH ES
  00a9:0c70  PUSH BX
  00a9:0c71  LES BX,[BP + -0x4]
  00a9:0c74  LEA CX,[BX + 0x20]
  00a9:0c77  PUSH ES
  00a9:0c78  PUSH CX
  00a9:0c79  LES BX,[BP + -0x4]
  00a9:0c7c  PUSH word ptr ES:[BX + 0x28]
  00a9:0c80  PUSH DX
  00a9:0c81  PUSH AX
  00a9:0c82  LEA AX,[BP + -0xc]
  00a9:0c85  PUSH SS
  00a9:0c86  PUSH AX
  00a9:0c87  LEA AX,[BP + -0x10]
  00a9:0c8a  PUSH SS
  00a9:0c8b  PUSH AX
  00a9:0c8c  LES BX,[BP + 0x8]
  00a9:0c8f  PUSH word ptr ES:[BX + 0x2]
  00a9:0c93  CALLF 0x014c:0267
  00a9:0c98  MOV word ptr [BP + -0x16],AX
  00a9:0c9b  CMP AX,-0x1
  00a9:0c9e  JLE 0x00a9:0cba
  00a9:0ca0  LES BX,[BP + -0xc]
  00a9:0ca3  MOV AL,byte ptr ES:[BX + 0x5]
  00a9:0ca7  MOV AH,0x0
  00a9:0ca9  LES BX,[BP + 0x8]
  00a9:0cac  MOV CX,word ptr ES:[BX + 0x2]
  00a9:0cb0  CMP AX,CX
  00a9:0cb2  JZ 0x00a9:0cbf
  00a9:0cb4  CMP CX,0xff
  00a9:0cb8  JZ 0x00a9:0cbf
  00a9:0cba  MOV AX,0xfedb
  00a9:0cbd  JMP 0x00a9:0d01
  00a9:0cbf  LES BX,[BP + -0xc]
  00a9:0cc2  PUSH ES
  00a9:0cc3  PUSH BX
  00a9:0cc4  MOV AX,0x0
  00a9:0cc7  MOV DX,AX
  00a9:0cc9  PUSH DX
  00a9:0cca  PUSH AX
  00a9:0ccb  LES BX,[BP + 0x8]
  00a9:0cce  PUSH ES
  00a9:0ccf  PUSH BX
  00a9:0cd0  MOV AX,0xff
  00a9:0cd3  PUSH AX
  00a9:0cd4  CALLF 0x00a7:00cb
  00a9:0cd9  MOV AX,ES
  00a9:0cdb  OR AX,BX
  00a9:0cdd  JNZ 0x00a9:0d04
  00a9:0cdf  LES BX,[BP + -0x4]
  00a9:0ce2  LES BX,ES:[BX + 0x6a]
  00a9:0ce6  PUSH ES
  00a9:0ce7  PUSH BX
  00a9:0ce8  MOV AX,0x3c
  00a9:0ceb  PUSH AX
  00a9:0cec  LEA AX,[BP + -0x14]
  00a9:0cef  PUSH SS
  00a9:0cf0  PUSH AX
  00a9:0cf1  MOV AX,0x148
  00a9:0cf4  PUSH DS
  00a9:0cf5  PUSH AX
  00a9:0cf6  CALLF 0x01f4:002d
  00a9:0cfb  MOV word ptr [BP + -0x16],AX
  00a9:0cfe  MOV AX,0xfec5
  00a9:0d01  JMP 0x00a9:0deb
  00a9:0d04  LES BX,[BP + 0xc]
  00a9:0d07  PUSH ES
  00a9:0d08  PUSH BX
  00a9:0d09  LES BX,[BP + 0x8]
  00a9:0d0c  PUSH ES
  00a9:0d0d  PUSH BX
  00a9:0d0e  MOV AX,0x2
  00a9:0d11  PUSH AX
  00a9:0d12  CALLF 0x00a7:08ef
  00a9:0d17  MOV word ptr [BP + -0x16],AX
  00a9:0d1a  CMP AX,-0x1
  00a9:0d1d  JLE 0x00a9:0d01
  00a9:0d1f  LES BX,[BP + 0x8]
  00a9:0d22  MOV word ptr ES:[BX + 0x18],0xff
  00a9:0d28  PUSH ES
  00a9:0d29  LES SI,[BP + -0x4]
  00a9:0d2c  MOV AL,byte ptr ES:[SI + 0x28]
  00a9:0d30  MOV AH,0x0
  00a9:0d32  POP ES
  00a9:0d33  MOV word ptr ES:[BX + 0x1a],AX
  00a9:0d37  PUSH ES
  00a9:0d38  LES SI,[BP + -0x4]
  00a9:0d3b  MOV AX,word ptr ES:[SI + 0x20]
  00a9:0d3f  POP ES
  00a9:0d40  MOV word ptr ES:[BX + 0x1c],AX
  00a9:0d44  PUSH ES
  00a9:0d45  LES SI,[BP + -0x4]
  00a9:0d48  MOV AX,word ptr ES:[SI + 0x22]
  00a9:0d4c  POP ES
  00a9:0d4d  MOV word ptr ES:[BX + 0x1e],AX
  00a9:0d51  MOV AX,0x50
  00a9:0d54  MOV word ptr ES:[BX + 0x72],AX
  00a9:0d58  LES SI,[BP + -0x8]
  00a9:0d5b  MOV CX,word ptr ES:[SI + 0x2]
  00a9:0d5f  CMP CX,AX
  00a9:0d61  JNC 0x00a9:0d6a
  00a9:0d63  LES BX,[BP + 0x8]
  00a9:0d66  MOV word ptr ES:[BX + 0x72],CX
  00a9:0d6a  LES BX,[BP + 0x8]
  00a9:0d6d  MOV CX,word ptr ES:[BX + 0x72]
  00a9:0d71  PUSH BX
  00a9:0d72  PUSH ES
  00a9:0d73  LES BX,[BP + -0x8]
  00a9:0d76  MOV SI,word ptr ES:[BX + 0x6]
  00a9:0d7a  LEA SI,[BX + SI + 0x8]
  00a9:0d7d  POP DI
  00a9:0d7e  POP BX
  00a9:0d7f  PUSH ES
  00a9:0d80  MOV DI,ES
  00a9:0d82  LEA DI,[BX + 0x22]
  00a9:0d85  PUSH DS
  00a9:0d86  MOV DS,word ptr [BP + -0x18]
  00a9:0d89  CLD
  00a9:0d8a  MOVSB.REP ES:DI,SI
  00a9:0d8c  POP DS
  00a9:0d8d  POP CX
  00a9:0d8e  LES AX,[BP + -0xc]
  00a9:0d91  PUSH ES
  00a9:0d92  LES BX,[BP + 0x8]
  00a9:0d95  MOV word ptr ES:[BX + 0x78],AX
  00a9:0d99  POP DX
  00a9:0d9a  MOV word ptr ES:[BX + 0x7a],DX
  00a9:0d9e  PUSH ES
  00a9:0d9f  LES CX,[BP + -0x10]
  00a9:0da2  PUSH ES
  00a9:0da3  MOV ES,word ptr [BP + -0x18]
  00a9:0da6  MOV word ptr ES:[BX + 0x7c],CX
  00a9:0daa  POP DI
  00a9:0dab  MOV word ptr ES:[BX + 0x7e],DI
  00a9:0daf  MOV word ptr ES:[BX + 0x80],AX
  00a9:0db4  MOV word ptr ES:[BX + 0x82],DX
  00a9:0db9  MOV word ptr ES:[BX + 0x84],CX
  00a9:0dbe  MOV word ptr ES:[BX + 0x86],DI
  00a9:0dc3  LES DI,[BP + 0xc]
  00a9:0dc6  PUSH ES
  00a9:0dc7  PUSH DI
  00a9:0dc8  MOV ES,word ptr [BP + -0x18]
  00a9:0dcb  PUSH ES
  00a9:0dcc  PUSH BX
  00a9:0dcd  CALL 0x00a9:0992
  00a9:0dd0  MOV word ptr [BP + -0x16],AX
  00a9:0dd3  CMP AX,-0x1
  00a9:0dd6  POP CX
  00a9:0dd7  JLE 0x00a9:0deb
  00a9:0dd9  LES BX,[BP + 0xc]
  00a9:0ddc  PUSH ES
  00a9:0ddd  PUSH BX
  00a9:0dde  LES BX,[BP + 0x8]
  00a9:0de1  PUSH ES
  00a9:0de2  PUSH BX
  00a9:0de3  CALLF 0x00a9:0470
  00a9:0de8  MOV word ptr [BP + -0x16],AX
  00a9:0deb  MOV SP,BP
  00a9:0ded  POP BP
  00a9:0dee  POP DS
  00a9:0def  RETF 0x8

FUN_00a9_0df2:
  00a9:0df2  PUSH BP
  00a9:0df3  MOV BP,SP
  00a9:0df5  SUB SP,0x1c
  00a9:0df8  LES BX,[BP + 0x4]
  00a9:0dfb  CMP word ptr ES:[BX + 0x4],0x2
  00a9:0e00  JZ 0x00a9:0e05
  00a9:0e02  JMP 0x00a9:0f88
  00a9:0e05  LES BX,[BP + 0x8]
  00a9:0e08  LES AX,ES:[BX + 0x2]
  00a9:0e0c  MOV word ptr [BP + -0x4],AX
  00a9:0e0f  MOV word ptr [BP + -0x2],ES
  00a9:0e12  MOV BX,AX
  00a9:0e14  LEA AX,[BX + 0x14]
  00a9:0e17  MOV word ptr [BP + -0x8],AX
  00a9:0e1a  MOV word ptr [BP + -0x6],ES
  00a9:0e1d  MOV AX,0x0
  00a9:0e20  MOV DX,AX
  00a9:0e22  PUSH DX
  00a9:0e23  PUSH AX
  00a9:0e24  LEA AX,[BP + -0x12]
  00a9:0e27  PUSH SS
  00a9:0e28  PUSH AX
  00a9:0e29  LES BX,[BP + 0x8]
  00a9:0e2c  PUSH ES
  00a9:0e2d  PUSH BX
  00a9:0e2e  LES BX,[BP + 0x4]
  00a9:0e31  PUSH word ptr ES:[BX + 0x2]
  00a9:0e35  CALLF 0x0136:0002
  00a9:0e3a  MOV word ptr [BP + -0xc],BX
  00a9:0e3d  MOV word ptr [BP + -0xa],ES
  00a9:0e40  LES AX,[BP + -0xc]
  00a9:0e43  MOV DI,ES
  00a9:0e45  OR DI,AX
  00a9:0e47  JNZ 0x00a9:0e4c
  00a9:0e49  JMP 0x00a9:0f88
  00a9:0e4c  MOV BX,AX
  00a9:0e4e  PUSH word ptr ES:[BX + 0x8]
  00a9:0e52  PUSH word ptr ES:[BX + 0xa]
  00a9:0e56  PUSH word ptr ES:[BX + 0xc]
  00a9:0e5a  PUSH word ptr ES:[BX + 0xe]
  00a9:0e5e  LES BX,[BP + -0x8]
  00a9:0e61  PUSH word ptr ES:[BX]
  00a9:0e64  PUSH word ptr ES:[BX + 0x2]
  00a9:0e68  CALLF 0x0146:0002
  00a9:0e6d  RCR AL,0x1
  00a9:0e6f  JC 0x00a9:0e74
  00a9:0e71  JMP 0x00a9:0f80
  00a9:0e74  LES BX,[BP + -0xc]
  00a9:0e77  PUSH ES
  00a9:0e78  PUSH BX
  00a9:0e79  MOV AX,0x0
  00a9:0e7c  MOV DX,AX
  00a9:0e7e  PUSH DX
  00a9:0e7f  PUSH AX
  00a9:0e80  MOV AL,0x2
  00a9:0e82  PUSH AX
  00a9:0e83  MOV AL,0xff
  00a9:0e85  PUSH AX
  00a9:0e86  CALLF 0x0130:0002
  00a9:0e8b  MOV word ptr [BP + -0x10],BX
  00a9:0e8e  MOV word ptr [BP + -0xe],ES
  00a9:0e91  LES AX,[BP + -0x10]
  00a9:0e94  MOV DI,ES
  00a9:0e96  OR DI,AX
  00a9:0e98  JNZ 0x00a9:0e9d
  00a9:0e9a  JMP 0x00a9:0f80
  00a9:0e9d  MOV BX,AX
  00a9:0e9f  PUSH word ptr ES:[BX + 0xa]
  00a9:0ea3  PUSH word ptr ES:[BX + 0xc]
  00a9:0ea7  PUSH word ptr ES:[BX + 0x14]
  00a9:0eab  PUSH word ptr ES:[BX + 0x12]
  00a9:0eaf  LES BX,[BP + -0x8]
  00a9:0eb2  PUSH word ptr ES:[BX]
  00a9:0eb5  PUSH word ptr ES:[BX + 0x2]
  00a9:0eb9  CALLF 0x0146:0002
  00a9:0ebe  RCR AL,0x1
  00a9:0ec0  JC 0x00a9:0ec5
  00a9:0ec2  JMP 0x00a9:0f73
  00a9:0ec5  LES BX,[BP + 0x8]
  00a9:0ec8  PUSH ES
  00a9:0ec9  PUSH BX
  00a9:0eca  LES BX,[BP + -0xc]
  00a9:0ecd  PUSH ES
  00a9:0ece  PUSH BX
  00a9:0ecf  LEA AX,[BP + -0x16]
  00a9:0ed2  PUSH SS
  00a9:0ed3  PUSH AX
  00a9:0ed4  CALLF 0x012a:0002
  00a9:0ed9  MOV word ptr [BP + -0x1c],AX
  00a9:0edc  CMP AX,-0x1
  00a9:0edf  JLE 0x00a9:0f5d
  00a9:0ee1  LES BX,[BP + 0x8]
  00a9:0ee4  PUSH ES
  00a9:0ee5  PUSH BX
  00a9:0ee6  LES BX,[BP + 0x4]
  00a9:0ee9  PUSH ES
  00a9:0eea  PUSH BX
  00a9:0eeb  MOV AX,0x2
  00a9:0eee  PUSH AX
  00a9:0eef  CALLF 0x00a7:08ef
  00a9:0ef4  MOV word ptr [BP + -0x1c],AX
  00a9:0ef7  CMP AX,-0x1
  00a9:0efa  JLE 0x00a9:0edf
  00a9:0efc  LES BX,[BP + 0x4]
  00a9:0eff  MOV word ptr ES:[BX + 0x18],0xff
  00a9:0f05  PUSH ES
  00a9:0f06  LES SI,[BP + -0x10]
  00a9:0f09  MOV AL,byte ptr ES:[SI + 0x4]
  00a9:0f0d  MOV AH,0x0
  00a9:0f0f  POP ES
  00a9:0f10  MOV word ptr ES:[BX + 0x6],AX
  00a9:0f14  PUSH ES
  00a9:0f15  LES AX,[BP + -0xc]
  00a9:0f18  PUSH ES
  00a9:0f19  MOV ES,word ptr [BP + -0x1e]
  00a9:0f1c  MOV word ptr ES:[BX + 0x78],AX
  00a9:0f20  POP DX
  00a9:0f21  MOV word ptr ES:[BX + 0x7a],DX
  00a9:0f25  LES CX,[BP + -0x16]
  00a9:0f28  PUSH ES
  00a9:0f29  MOV ES,word ptr [BP + -0x1e]
  00a9:0f2c  MOV word ptr ES:[BX + 0x7c],CX
  00a9:0f30  POP DI
  00a9:0f31  MOV word ptr ES:[BX + 0x7e],DI
  00a9:0f35  MOV word ptr ES:[BX + 0x80],AX
  00a9:0f3a  MOV word ptr ES:[BX + 0x82],DX
  00a9:0f3f  MOV word ptr ES:[BX + 0x84],CX
  00a9:0f44  MOV word ptr ES:[BX + 0x86],DI
  00a9:0f49  LES DI,[BP + 0x8]
  00a9:0f4c  PUSH ES
  00a9:0f4d  PUSH DI
  00a9:0f4e  MOV ES,word ptr [BP + -0x1e]
  00a9:0f51  PUSH ES
  00a9:0f52  PUSH BX
  00a9:0f53  CALL 0x00a9:0992
  00a9:0f56  MOV word ptr [BP + -0x1c],AX
  00a9:0f59  CMP AX,-0x1
  00a9:0f5c  POP CX
  00a9:0f5d  JLE 0x00a9:0f8b
  00a9:0f5f  LES BX,[BP + 0x8]
  00a9:0f62  PUSH ES
  00a9:0f63  PUSH BX
  00a9:0f64  LES BX,[BP + 0x4]
  00a9:0f67  PUSH ES
  00a9:0f68  PUSH BX
  00a9:0f69  CALLF 0x00a9:0470
  00a9:0f6e  MOV word ptr [BP + -0x1c],AX
  00a9:0f71  JMP 0x00a9:0f8b
  00a9:0f73  LES BX,[BP + -0xc]
  00a9:0f76  PUSH ES
  00a9:0f77  PUSH BX
  00a9:0f78  LES BX,[BP + -0x10]
  00a9:0f7b  PUSH ES
  00a9:0f7c  PUSH BX
  00a9:0f7d  JMP 0x00a9:0e80
  00a9:0f80  LES BX,[BP + -0xc]
  00a9:0f83  PUSH ES
  00a9:0f84  PUSH BX
  00a9:0f85  JMP 0x00a9:0e24
  00a9:0f88  MOV AX,0xfedb
  00a9:0f8b  MOV SP,BP
  00a9:0f8d  POP BP
  00a9:0f8e  RET 0x8

FUN_00a9_0f91:
  00a9:0f91  PUSH BP
  00a9:0f92  MOV BP,SP
  00a9:0f94  SUB SP,0x6
  00a9:0f97  LES BX,[BP + 0x8]
  00a9:0f9a  LES AX,ES:[BX + 0x2]
  00a9:0f9e  MOV word ptr [BP + -0x4],AX
  00a9:0fa1  MOV word ptr [BP + -0x2],ES
  00a9:0fa4  MOV BX,AX
  00a9:0fa6  MOV AL,0xff
  00a9:0fa8  MOV byte ptr ES:[BX + 0x5],AL
  00a9:0fac  MOV AH,0x0
  00a9:0fae  LES BX,[BP + 0x4]
  00a9:0fb1  CMP word ptr ES:[BX + 0x18],AX
  00a9:0fb5  JNZ 0x00a9:0fcd
  00a9:0fb7  LES BX,[BP + 0x8]
  00a9:0fba  PUSH ES
  00a9:0fbb  PUSH BX
  00a9:0fbc  LES AX,[BP + 0x4]
  00a9:0fbf  PUSH ES
  00a9:0fc0  PUSH AX
  00a9:0fc1  MOV BX,AX
  00a9:0fc3  PUSH word ptr ES:[BX]
  00a9:0fc6  CALLF 0x00a7:08ef
  00a9:0fcb  JMP 0x00a9:1006
  00a9:0fcd  LES BX,[BP + 0x4]
  00a9:0fd0  PUSH ES
  00a9:0fd1  PUSH BX
  00a9:0fd2  CALLF 0x00a9:03f1
  00a9:0fd7  LES BX,[BP + 0x8]
  00a9:0fda  PUSH ES
  00a9:0fdb  PUSH BX
  00a9:0fdc  LES AX,[BP + 0x4]
  00a9:0fdf  PUSH ES
  00a9:0fe0  PUSH AX
  00a9:0fe1  MOV DI,0xff
  00a9:0fe4  PUSH DI
  00a9:0fe5  MOV BX,AX
  00a9:0fe7  PUSH word ptr ES:[BX]
  00a9:0fea  CALLF 0x00a7:07fb
  00a9:0fef  MOV word ptr [BP + -0x6],AX
  00a9:0ff2  CMP AX,-0x1
  00a9:0ff5  JLE 0x00a9:1006
  00a9:0ff7  LES BX,[BP + 0x8]
  00a9:0ffa  PUSH ES
  00a9:0ffb  PUSH BX
  00a9:0ffc  LES BX,[BP + 0x4]
  00a9:0fff  PUSH ES
  00a9:1000  PUSH BX
  00a9:1001  CALLF 0x00a9:0470
  00a9:1006  MOV SP,BP
  00a9:1008  POP BP
  00a9:1009  RET 0x8

FUN_00a9_100c:
  00a9:100c  PUSH BP
  00a9:100d  MOV BP,SP
  00a9:100f  PUSH CX
  00a9:1010  LES BX,[BP + 0x8]
  00a9:1013  PUSH ES
  00a9:1014  PUSH BX
  00a9:1015  LES BX,[BP + 0x4]
  00a9:1018  PUSH ES
  00a9:1019  PUSH BX
  00a9:101a  MOV AX,0x2
  00a9:101d  PUSH AX
  00a9:101e  CALLF 0x00a7:08ef
  00a9:1023  MOV word ptr [BP + -0x2],AX
  00a9:1026  CMP AX,-0x1
  00a9:1029  JG 0x00a9:1036
  00a9:102b  LES BX,[BP + 0x8]
  00a9:102e  PUSH ES
  00a9:102f  PUSH BX
  00a9:1030  PUSH AX
  00a9:1031  CALLF 0x0182:0002
  00a9:1036  MOV SP,BP
  00a9:1038  POP BP
  00a9:1039  RET 0x8

DEVISB_02_APR_84_103c:
  00a9:103c  PUSH DS
  00a9:103d  MOV DS,word ptr CS:[0x0]
  00a9:1042  PUSH BP
  00a9:1043  MOV BP,SP
  00a9:1045  SUB SP,0xa0
  00a9:1049  MOV AL,0x0
  00a9:104b  LEA DI,[BP + 0xff61]
  00a9:104f  MOV CX,0x9d
  00a9:1052  PUSH SS
  00a9:1053  POP ES
  00a9:1054  CLD
  00a9:1055  STOSB.REP ES:DI
  00a9:1057  MOV AX,0x0
  00a9:105a  MOV word ptr [BP + 0xff61],AX
  00a9:105e  MOV CX,0xff
  00a9:1061  MOV word ptr [BP + 0xff63],CX
  00a9:1065  MOV word ptr [BP + 0xff65],CX
  00a9:1069  MOV word ptr [BP + 0xff67],CX
  00a9:106d  MOV word ptr [BP + 0xff69],CX
  00a9:1071  MOV word ptr [BP + 0xff6b],AX
  00a9:1075  MOV word ptr [BP + 0xff79],AX
  00a9:1079  MOV word ptr [BP + 0xff7b],0x6
  00a9:107f  MOV byte ptr [BP + -0x17],AL
  00a9:1082  LEA DI,[BP + -0x16]
  00a9:1085  MOV AX,CX
  00a9:1087  MOV CX,0x9
  00a9:108a  PUSH SS
  00a9:108b  POP ES
  00a9:108c  CLD
  00a9:108d  STOSB.REP ES:DI
  00a9:108f  LEA DI,[BP + -0xd]
  00a9:1092  MOV AL,0xff
  00a9:1094  MOV CX,0xb
  00a9:1097  PUSH SS
  00a9:1098  POP ES
  00a9:1099  CLD
  00a9:109a  STOSB.REP ES:DI
  00a9:109c  LEA AX,[BP + 0xff61]
  00a9:10a0  PUSH SS
  00a9:10a1  PUSH AX
  00a9:10a2  CALLF 0x00a9:03f1
  00a9:10a7  LES BX,[BP + 0x8]
  00a9:10aa  PUSH ES
  00a9:10ab  PUSH BX
  00a9:10ac  MOV AX,0x2000
  00a9:10af  PUSH AX
  00a9:10b0  CALLF 0x0045:079f
  00a9:10b5  MOV word ptr [BP + -0x2],AX
  00a9:10b8  CMP AX,-0x1
  00a9:10bb  JLE 0x00a9:1131
  00a9:10bd  LES BX,[BP + 0x8]
  00a9:10c0  PUSH ES
  00a9:10c1  PUSH BX
  00a9:10c2  CALLF 0x0188:0002
  00a9:10c7  MOV word ptr [BP + -0x2],0x2
  00a9:10cc  LES BX,[BP + 0x8]
  00a9:10cf  PUSH ES
  00a9:10d0  PUSH BX
  00a9:10d1  CALLF 0x004b:0a1c
  00a9:10d6  MOV AH,0x0
  00a9:10d8  SHL AX,0x1
  00a9:10da  MOV BX,AX
  00a9:10dc  JMP word ptr CS:[BX + 0x10e1]
  00a9:10f5  LES BX,[BP + 0x8]
  00a9:10f8  PUSH ES
  00a9:10f9  PUSH BX
  00a9:10fa  LEA AX,[BP + 0xff61]
  00a9:10fe  PUSH SS
  00a9:10ff  PUSH AX
  00a9:1100  CALLF 0x00a9:0c3b
  00a9:1105  JMP 0x00a9:1169
  00a9:1107  LES BX,[BP + 0x8]
  00a9:110a  PUSH ES
  00a9:110b  PUSH BX
  00a9:110c  LEA AX,[BP + 0xff61]
  00a9:1110  PUSH SS
  00a9:1111  PUSH AX
  00a9:1112  CALLF 0x00a9:09c0
  00a9:1117  JMP 0x00a9:1169
  00a9:1119  MOV word ptr [BP + -0x2],0xfef9
  00a9:111e  JMP 0x00a9:116c
  00a9:1120  LES BX,[BP + 0x8]
  00a9:1123  PUSH ES
  00a9:1124  PUSH BX
  00a9:1125  LEA AX,[BP + 0xff61]
  00a9:1129  PUSH SS
  00a9:112a  PUSH AX
  00a9:112b  CALL 0x00a9:0f91
  00a9:112e  MOV word ptr [BP + -0x2],AX
  00a9:1131  JMP 0x00a9:1144
  00a9:1133  LES BX,[BP + 0x8]
  00a9:1136  PUSH ES
  00a9:1137  PUSH BX
  00a9:1138  LEA AX,[BP + 0xff61]
  00a9:113c  PUSH SS
  00a9:113d  PUSH AX
  00a9:113e  CALL 0x00a9:100c
  00a9:1141  MOV AX,0x2
  00a9:1144  MOV SP,BP
  00a9:1146  POP BP
  00a9:1147  POP DS
  00a9:1148  RETF 0x4
  00a9:114b  LES BX,[BP + 0x8]
  00a9:114e  PUSH ES
  00a9:114f  PUSH BX
  00a9:1150  LEA AX,[BP + 0xff61]
  00a9:1154  PUSH SS
  00a9:1155  PUSH AX
  00a9:1156  CALL 0x00a9:0df2
  00a9:1159  JMP 0x00a9:1169
  00a9:115b  LES BX,[BP + 0x8]
  00a9:115e  PUSH ES
  00a9:115f  PUSH BX
  00a9:1160  LEA AX,[BP + 0xff61]
  00a9:1164  PUSH SS
  00a9:1165  PUSH AX
  00a9:1166  CALL 0x00a9:016d
  00a9:1169  MOV word ptr [BP + -0x2],AX
  00a9:116c  MOV AX,word ptr [BP + -0x2]
  00a9:116f  CMP AX,-0x1
  00a9:1172  JG 0x00a9:117f
  00a9:1174  LES BX,[BP + 0x8]
  00a9:1177  PUSH ES
  00a9:1178  PUSH BX
  00a9:1179  PUSH AX
  00a9:117a  CALLF 0x0182:0002
  00a9:117f  JMP 0x00a9:10c7
