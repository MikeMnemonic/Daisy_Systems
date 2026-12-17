
GIOSTR_0002:
  00ea:0002  PUSH DS
  00ea:0003  MOV DS,word ptr CS:[0x0]
  00ea:0008  PUSH BP
  00ea:0009  MOV BP,SP
  00ea:000b  SUB SP,0x8
  00ea:000e  LES BX,[BP + 0xc]
  00ea:0011  CMP byte ptr ES:[BX],0x1
  00ea:0015  JZ 0x00ea:002d
  00ea:0017  MOV AL,byte ptr ES:[BX + 0x3]
  00ea:001b  RCR AL,0x1
  00ea:001d  JC 0x00ea:002d
  00ea:001f  PUSH ES
  00ea:0020  PUSH BX
  00ea:0021  LES BX,[BP + 0x8]
  00ea:0024  PUSH ES
  00ea:0025  PUSH BX
  00ea:0026  CALLF 0x01f4:0063
  00ea:002b  JMP 0x00ea:0046
  00ea:002d  LES BX,[BP + 0xc]
  00ea:0030  MOV AL,byte ptr ES:[BX + 0x1]
  00ea:0034  MOV byte ptr [BP + -0x7],AL
  00ea:0037  CMP AL,0x1
  00ea:0039  JZ 0x00ea:0049
  00ea:003b  CMP AL,0x2
  00ea:003d  JZ 0x00ea:0049
  00ea:003f  CMP AL,0x3
  00ea:0041  JZ 0x00ea:0049
  00ea:0043  MOV AX,0xfee4
  00ea:0046  JMP 0x00ea:00cf
  00ea:0049  LES BX,[BP + 0xc]
  00ea:004c  PUSH ES
  00ea:004d  PUSH BX
  00ea:004e  PUSH word ptr [BP + -0x7]
  00ea:0051  LEA AX,[BP + -0x6]
  00ea:0054  PUSH SS
  00ea:0055  PUSH AX
  00ea:0056  CALLF 0x00ea:028b
  00ea:005b  MOV word ptr [BP + -0x2],AX
  00ea:005e  CMP AX,0x2
  00ea:0061  JZ 0x00ea:006f
  00ea:0063  LES BX,[BP + -0x6]
  00ea:0066  PUSH ES
  00ea:0067  PUSH BX
  00ea:0068  CALLF 0x00ea:05ea
  00ea:006d  JMP 0x00ea:00cc
  00ea:006f  LES AX,[BP + -0x6]
  00ea:0072  PUSH ES
  00ea:0073  LES BX,[BP + 0x8]
  00ea:0076  MOV word ptr ES:[BX],AX
  00ea:0079  POP DX
  00ea:007a  MOV word ptr ES:[BX + 0x2],DX
  00ea:007e  CMP byte ptr [BP + -0x7],0x1
  00ea:0082  JNZ 0x00ea:00cc
  00ea:0084  MOV BX,AX
  00ea:0086  MOV DX,ES
  00ea:0088  LES DI,ES:[BX + 0x1a]
  00ea:008c  PUSH ES
  00ea:008d  PUSH DI
  00ea:008e  MOV DX,ES
  00ea:0090  PUSH word ptr ES:[BX + 0x5]
  00ea:0094  PUSH word ptr ES:[BX + 0x3]
  00ea:0098  MOV SI,AX
  00ea:009a  PUSH word ptr ES:[SI + 0x20]
  00ea:009e  PUSH word ptr ES:[SI + 0x1e]
  00ea:00a2  MOV DI,AX
  00ea:00a4  LES CX,ES:[DI + 0xe]
  00ea:00a8  PUSH ES
  00ea:00a9  PUSH CX
  00ea:00aa  MOV DX,ES
  00ea:00ac  PUSH word ptr ES:[BX + 0x12]
  00ea:00b0  CALLF 0x01f3:015f
  00ea:00b5  CMP AX,0x2
  00ea:00b8  JZ 0x00ea:00cc
  00ea:00ba  LES BX,[BP + -0x6]
  00ea:00bd  PUSH ES
  00ea:00be  PUSH BX
  00ea:00bf  CALLF 0x00ea:00d6
  00ea:00c4  MOV word ptr [BP + -0x2],AX
  00ea:00c7  MOV word ptr [BP + -0x2],0xfef8
  00ea:00cc  MOV AX,word ptr [BP + -0x2]
  00ea:00cf  MOV SP,BP
  00ea:00d1  POP BP
  00ea:00d2  POP DS
  00ea:00d3  RETF 0x8

GIOSTR_00d6:
  00ea:00d6  PUSH DS
  00ea:00d7  MOV DS,word ptr CS:[0x0]
  00ea:00dc  PUSH BP
  00ea:00dd  MOV BP,SP
  00ea:00df  SUB SP,0x8
  00ea:00e2  LES BX,[BP + 0x8]
  00ea:00e5  CMP byte ptr ES:[BX],0x1
  00ea:00e9  JZ 0x00ea:00f5
  00ea:00eb  PUSH ES
  00ea:00ec  PUSH BX
  00ea:00ed  CALLF 0x01f4:006c
  00ea:00f2  JMP 0x00ea:0284
  00ea:00f5  MOV word ptr [BP + -0x2],0x2
  00ea:00fa  LES BX,[BP + 0x8]
  00ea:00fd  CMP byte ptr ES:[BX + 0x24],0x1
  00ea:0102  JNZ 0x00ea:0142
  00ea:0104  LES BX,ES:[BX + 0x1a]
  00ea:0108  PUSH ES
  00ea:0109  PUSH BX
  00ea:010a  MOV AX,0xffff
  00ea:010d  PUSH AX
  00ea:010e  LES BX,[BP + 0x8]
  00ea:0111  LEA AX,[BX + 0x1e]
  00ea:0114  PUSH ES
  00ea:0115  PUSH AX
  00ea:0116  LES BX,[BP + 0x8]
  00ea:0119  LEA AX,[BX + 0x8]
  00ea:011c  PUSH ES
  00ea:011d  PUSH AX
  00ea:011e  LES BX,[BP + 0x8]
  00ea:0121  LEA AX,[BX + 0x25]
  00ea:0124  PUSH ES
  00ea:0125  PUSH AX
  00ea:0126  CALLF 0x01f3:0168
  00ea:012b  CMP AX,0x2
  00ea:012e  JZ 0x00ea:013f
  00ea:0130  LES BX,[BP + 0x8]
  00ea:0133  CMP byte ptr ES:[BX + 0x25],0x0
  00ea:0138  JNZ 0x00ea:013f
  00ea:013a  MOV word ptr [BP + -0x2],0xfef8
  00ea:013f  JMP 0x00ea:0265
  00ea:0142  LES BX,[BP + 0x8]
  00ea:0145  CMP byte ptr ES:[BX + 0x24],0x2
  00ea:014a  JZ 0x00ea:014f
  00ea:014c  JMP 0x00ea:01d4
  00ea:014f  LES BX,ES:[BX + 0x1a]
  00ea:0153  PUSH ES
  00ea:0154  PUSH BX
  00ea:0155  MOV AX,0xffff
  00ea:0158  PUSH AX
  00ea:0159  LES BX,[BP + 0x8]
  00ea:015c  LEA AX,[BX + 0x1e]
  00ea:015f  PUSH ES
  00ea:0160  PUSH AX
  00ea:0161  LES BX,[BP + 0x8]
  00ea:0164  LEA AX,[BX + 0x8]
  00ea:0167  PUSH ES
  00ea:0168  PUSH AX
  00ea:0169  CALLF 0x01f3:017a
  00ea:016e  MOV word ptr [BP + -0x4],AX
  00ea:0171  LES BX,[BP + 0x8]
  00ea:0174  MOV AX,word ptr ES:[BX + 0x16]
  00ea:0178  OR AX,AX
  00ea:017a  JZ 0x00ea:01d0
  00ea:017c  LES BX,ES:[BX + 0x1a]
  00ea:0180  PUSH ES
  00ea:0181  PUSH BX
  00ea:0182  LES BX,[BP + 0x8]
  00ea:0185  PUSH word ptr ES:[BX + 0x5]
  00ea:0189  PUSH word ptr ES:[BX + 0x3]
  00ea:018d  PUSH word ptr ES:[BX + 0x20]
  00ea:0191  PUSH word ptr ES:[BX + 0x1e]
  00ea:0195  LES BX,ES:[BX + 0xa]
  00ea:0199  PUSH ES
  00ea:019a  PUSH BX
  00ea:019b  PUSH AX
  00ea:019c  CALLF 0x01f3:0171
  00ea:01a1  CMP AX,0x2
  00ea:01a4  JNZ 0x00ea:0216
  00ea:01a6  LES BX,[BP + 0x8]
  00ea:01a9  MOV byte ptr ES:[BX + 0x25],0x0
  00ea:01ae  LES BX,ES:[BX + 0x1a]
  00ea:01b2  PUSH ES
  00ea:01b3  PUSH BX
  00ea:01b4  MOV AX,0xffff
  00ea:01b7  PUSH AX
  00ea:01b8  LES BX,[BP + 0x8]
  00ea:01bb  LEA AX,[BX + 0x1e]
  00ea:01be  PUSH ES
  00ea:01bf  PUSH AX
  00ea:01c0  LES BX,[BP + 0x8]
  00ea:01c3  LEA AX,[BX + 0x8]
  00ea:01c6  PUSH ES
  00ea:01c7  PUSH AX
  00ea:01c8  CALLF 0x01f3:017a
  00ea:01cd  CMP AX,0x2
  00ea:01d0  JZ 0x00ea:022c
  00ea:01d2  JMP 0x00ea:0216
  00ea:01d4  LES BX,[BP + 0x8]
  00ea:01d7  CMP byte ptr ES:[BX + 0x24],0x3
  00ea:01dc  JNZ 0x00ea:0227
  00ea:01de  CMP word ptr ES:[BX + 0x16],0x0
  00ea:01e3  JZ 0x00ea:022c
  00ea:01e5  LES BX,ES:[BX + 0x1a]
  00ea:01e9  PUSH ES
  00ea:01ea  PUSH BX
  00ea:01eb  LES BX,[BP + 0x8]
  00ea:01ee  PUSH word ptr ES:[BX + 0x5]
  00ea:01f2  PUSH word ptr ES:[BX + 0x3]
  00ea:01f6  LEA AX,[BX + 0x1e]
  00ea:01f9  PUSH ES
  00ea:01fa  PUSH AX
  00ea:01fb  LES BX,[BP + 0x8]
  00ea:01fe  LES BX,ES:[BX + 0xa]
  00ea:0202  PUSH ES
  00ea:0203  PUSH BX
  00ea:0204  LES BX,[BP + 0x8]
  00ea:0207  LEA AX,[BX + 0x16]
  00ea:020a  PUSH ES
  00ea:020b  PUSH AX
  00ea:020c  CALLF 0x01f3:0051
  00ea:0211  CMP AX,0x2
  00ea:0214  JZ 0x00ea:021d
  00ea:0216  MOV word ptr [BP + -0x2],0xfedf
  00ea:021b  JMP 0x00ea:022c
  00ea:021d  LES BX,[BP + 0x8]
  00ea:0220  MOV byte ptr ES:[BX + 0x25],0x0
  00ea:0225  JMP 0x00ea:022c
  00ea:0227  MOV AX,0xfee4
  00ea:022a  JMP 0x00ea:0284
  00ea:022c  LES BX,[BP + 0x8]
  00ea:022f  MOV AX,word ptr ES:[BX + 0x3]
  00ea:0233  MOV DX,word ptr ES:[BX + 0x5]
  00ea:0237  MOV word ptr [BP + -0x8],AX
  00ea:023a  MOV word ptr [BP + -0x6],DX
  00ea:023d  TEST byte ptr [BP + -0x7],0x80
  00ea:0241  JNZ 0x00ea:0265
  00ea:0243  LES BX,ES:[BX + 0x1a]
  00ea:0247  PUSH ES
  00ea:0248  PUSH BX
  00ea:0249  PUSH DX
  00ea:024a  PUSH AX
  00ea:024b  LES BX,[BP + 0x8]
  00ea:024e  PUSH word ptr ES:[BX + 0x20]
  00ea:0252  PUSH word ptr ES:[BX + 0x1e]
  00ea:0256  CALLF 0x01f3:005a
  00ea:025b  CMP AX,-0x1
  00ea:025e  JG 0x00ea:0265
  00ea:0260  MOV word ptr [BP + -0x2],0xfeff
  00ea:0265  LES BX,[BP + 0x8]
  00ea:0268  PUSH ES
  00ea:0269  PUSH BX
  00ea:026a  CALLF 0x00ea:05ea
  00ea:026f  MOV word ptr [BP + -0x4],AX
  00ea:0272  MOV CX,0x2
  00ea:0275  CMP AX,CX
  00ea:0277  JZ 0x00ea:0281
  00ea:0279  CMP word ptr [BP + -0x2],CX
  00ea:027c  JNZ 0x00ea:0281
  00ea:027e  MOV word ptr [BP + -0x2],AX
  00ea:0281  MOV AX,word ptr [BP + -0x2]
  00ea:0284  MOV SP,BP
  00ea:0286  POP BP
  00ea:0287  POP DS
  00ea:0288  RETF 0x4

GIOSTR_028b:
  00ea:028b  PUSH DS
  00ea:028c  MOV DS,word ptr CS:[0x0]
  00ea:0291  PUSH BP
  00ea:0292  MOV BP,SP
  00ea:0294  SUB SP,0x14
  00ea:0297  MOV AX,0x0
  00ea:029a  MOV DX,AX
  00ea:029c  LES BX,[BP + 0x8]
  00ea:029f  MOV word ptr ES:[BX],AX
  00ea:02a2  MOV word ptr ES:[BX + 0x2],DX
  00ea:02a6  LEA AX,[BP + -0x6]
  00ea:02a9  PUSH SS
  00ea:02aa  PUSH AX
  00ea:02ab  MOV AX,0x0
  00ea:02ae  PUSH AX
  00ea:02af  MOV AX,0x26
  00ea:02b2  PUSH AX
  00ea:02b3  MOV AX,0x0
  00ea:02b6  PUSH AX
  00ea:02b7  CALLF 0x01fa:0087
  00ea:02bc  CMP AX,0x2
  00ea:02bf  JZ 0x00ea:02c4
  00ea:02c1  JMP 0x00ea:054a
  00ea:02c4  MOV AL,0x0
  00ea:02c6  LES DI,[BP + -0x6]
  00ea:02c9  MOV CX,0x26
  00ea:02cc  CLD
  00ea:02cd  STOSB.REP ES:DI
  00ea:02cf  LES BX,[BP + -0x6]
  00ea:02d2  MOV byte ptr ES:[BX],0x1
  00ea:02d6  LEA AX,[BX + 0x1a]
  00ea:02d9  PUSH ES
  00ea:02da  PUSH AX
  00ea:02db  CALLF 0x01f3:0000
  00ea:02e0  CMP AX,0x2
  00ea:02e3  JZ 0x00ea:02ea
  00ea:02e5  MOV AX,0xfeeb
  00ea:02e8  JMP 0x00ea:031f
  00ea:02ea  MOV AL,byte ptr [BP + 0xc]
  00ea:02ed  LES BX,[BP + -0x6]
  00ea:02f0  MOV byte ptr ES:[BX + 0x24],AL
  00ea:02f4  CMP AL,0x1
  00ea:02f6  JNZ 0x00ea:0321
  00ea:02f8  LES BX,ES:[BX + 0x1a]
  00ea:02fc  PUSH ES
  00ea:02fd  PUSH BX
  00ea:02fe  LES BX,[BP + 0xe]
  00ea:0301  LEA AX,[BX + 0x4]
  00ea:0304  PUSH ES
  00ea:0305  PUSH AX
  00ea:0306  MOV AX,0x0
  00ea:0309  PUSH AX
  00ea:030a  LES BX,[BP + -0x6]
  00ea:030d  LEA AX,[BX + 0x3]
  00ea:0310  PUSH ES
  00ea:0311  PUSH AX
  00ea:0312  CALLF 0x01f3:00bd
  00ea:0317  CMP AX,0x2
  00ea:031a  JZ 0x00ea:0349
  00ea:031c  MOV AX,0xfef2
  00ea:031f  JMP 0x00ea:037e
  00ea:0321  LES BX,[BP + -0x6]
  00ea:0324  LES BX,ES:[BX + 0x1a]
  00ea:0328  PUSH ES
  00ea:0329  PUSH BX
  00ea:032a  LES BX,[BP + 0xe]
  00ea:032d  LEA AX,[BX + 0x4]
  00ea:0330  PUSH ES
  00ea:0331  PUSH AX
  00ea:0332  MOV AX,0x1
  00ea:0335  PUSH AX
  00ea:0336  LES BX,[BP + -0x6]
  00ea:0339  LEA AX,[BX + 0x3]
  00ea:033c  PUSH ES
  00ea:033d  PUSH AX
  00ea:033e  CALLF 0x01f3:00bd
  00ea:0343  MOV word ptr [BP + -0x2],AX
  00ea:0346  CMP AX,0x2
  00ea:0349  JZ 0x00ea:03b2
  00ea:034b  CMP AX,0xfed6
  00ea:034e  JZ 0x00ea:0355
  00ea:0350  CMP AX,0xfed5
  00ea:0353  JNZ 0x00ea:03ac
  00ea:0355  LES BX,[BP + -0x6]
  00ea:0358  LES BX,ES:[BX + 0x1a]
  00ea:035c  PUSH ES
  00ea:035d  PUSH BX
  00ea:035e  LES BX,[BP + 0xe]
  00ea:0361  LEA AX,[BX + 0x4]
  00ea:0364  PUSH ES
  00ea:0365  PUSH AX
  00ea:0366  MOV AX,0xffff
  00ea:0369  PUSH AX
  00ea:036a  MOV AL,0xf
  00ea:036c  PUSH AX
  00ea:036d  MOV AX,0xeee
  00ea:0370  PUSH AX
  00ea:0371  CALLF 0x01f3:00ab
  00ea:0376  CMP AX,0x2
  00ea:0379  JZ 0x00ea:0380
  00ea:037b  MOV AX,0xfefe
  00ea:037e  JMP 0x00ea:03af
  00ea:0380  LES BX,[BP + -0x6]
  00ea:0383  LES BX,ES:[BX + 0x1a]
  00ea:0387  PUSH ES
  00ea:0388  PUSH BX
  00ea:0389  LES BX,[BP + 0xe]
  00ea:038c  LEA AX,[BX + 0x4]
  00ea:038f  PUSH ES
  00ea:0390  PUSH AX
  00ea:0391  MOV AX,0x1
  00ea:0394  PUSH AX
  00ea:0395  LES BX,[BP + -0x6]
  00ea:0398  LEA AX,[BX + 0x3]
  00ea:039b  PUSH ES
  00ea:039c  PUSH AX
  00ea:039d  CALLF 0x01f3:00bd
  00ea:03a2  CMP AX,0x2
  00ea:03a5  JZ 0x00ea:03b2
  00ea:03a7  MOV AX,0xfefd
  00ea:03aa  JMP 0x00ea:03af
  00ea:03ac  MOV AX,0xfefc
  00ea:03af  JMP 0x00ea:05e3
  00ea:03b2  LES BX,[BP + 0xe]
  00ea:03b5  CMP byte ptr ES:[BX],0x1
  00ea:03b9  JZ 0x00ea:03cb
  00ea:03bb  MOV AX,0x0
  00ea:03be  MOV word ptr [BP + -0xc],AX
  00ea:03c1  MOV word ptr [BP + -0xa],AX
  00ea:03c4  MOV word ptr [BP + -0xe],0xf
  00ea:03c9  JMP 0x00ea:03e5
  00ea:03cb  LES BX,[BP + -0x6]
  00ea:03ce  PUSH ES
  00ea:03cf  PUSH BX
  00ea:03d0  LEA AX,[BP + -0xc]
  00ea:03d3  PUSH SS
  00ea:03d4  PUSH AX
  00ea:03d5  LEA AX,[BP + -0xe]
  00ea:03d8  PUSH SS
  00ea:03d9  PUSH AX
  00ea:03da  CALL 0x00ea:06d1
  00ea:03dd  MOV word ptr [BP + -0x2],AX
  00ea:03e0  CMP AX,0x2
  00ea:03e3  JNZ 0x00ea:03af
  00ea:03e5  MOV AX,word ptr [BP + -0xe]
  00ea:03e8  INC AX
  00ea:03e9  MOV word ptr [BP + -0x12],AX
  00ea:03ec  MOV CX,0x10
  00ea:03ef  CMP AX,CX
  00ea:03f1  JNC 0x00ea:03f6
  00ea:03f3  MOV word ptr [BP + -0x12],CX
  00ea:03f6  MOV AL,0x1
  00ea:03f8  CMP byte ptr [BP + 0xc],AL
  00ea:03fb  JNZ 0x00ea:0476
  00ea:03fd  MOV AX,word ptr [BP + -0xc]
  00ea:0400  MOV DX,word ptr [BP + -0xa]
  00ea:0403  MOV CX,0x200
  00ea:0406  MOV DI,0x0
  00ea:0409  CALLF 0x01fc:0000
  00ea:040e  SHR DX,0x1
  00ea:0410  RCR AX,0x1
  00ea:0412  ADD AX,0x1
  00ea:0415  ADC DX,0x0
  00ea:0418  MOV word ptr [BP + -0x10],AX
  00ea:041b  CMP AX,word ptr [BP + -0x12]
  00ea:041e  JNC 0x00ea:0423
  00ea:0420  MOV word ptr [BP + -0x12],AX
  00ea:0423  MOV AX,word ptr [BP + -0x12]
  00ea:0426  MOV CX,0x200
  00ea:0429  MUL CX
  00ea:042b  LES BX,[BP + -0x6]
  00ea:042e  MOV word ptr ES:[BX + 0x22],AX
  00ea:0432  MOV word ptr ES:[BX + 0x12],AX
  00ea:0436  MOV DI,word ptr [BP + -0xa]
  00ea:0439  OR DI,DI
  00ea:043b  JZ 0x00ea:0489
  00ea:043d  TEST AX,0x8000
  00ea:0440  JNZ 0x00ea:0446
  00ea:0442  SHL word ptr ES:[BX + 0x12],0x1
  00ea:0446  MOV AX,word ptr [BP + -0xa]
  00ea:0449  CMP AX,0x2
  00ea:044c  JC 0x00ea:045d
  00ea:044e  LES BX,[BP + -0x6]
  00ea:0451  TEST word ptr ES:[BX + 0x12],0x8000
  00ea:0457  JNZ 0x00ea:045d
  00ea:0459  SHL word ptr ES:[BX + 0x12],0x1
  00ea:045d  MOV AX,word ptr [BP + -0xa]
  00ea:0460  CMP AX,0x4
  00ea:0463  JC 0x00ea:0489
  00ea:0465  LES BX,[BP + -0x6]
  00ea:0468  TEST word ptr ES:[BX + 0x12],0x8000
  00ea:046e  JNZ 0x00ea:0489
  00ea:0470  SHL word ptr ES:[BX + 0x12],0x1
  00ea:0474  JMP 0x00ea:0489
  00ea:0476  MOV AX,word ptr [BP + -0x12]
  00ea:0479  MOV CX,0x200
  00ea:047c  MUL CX
  00ea:047e  LES BX,[BP + -0x6]
  00ea:0481  MOV word ptr ES:[BX + 0x22],AX
  00ea:0485  MOV word ptr ES:[BX + 0x12],AX
  00ea:0489  MOV AX,0x0
  00ea:048c  LES BX,[BP + -0x6]
  00ea:048f  MOV word ptr ES:[BX + 0x8],AX
  00ea:0493  MOV byte ptr [BP + -0x13],AL
  00ea:0496  CMP byte ptr [BP + -0x13],0x0
  00ea:049a  JZ 0x00ea:049f
  00ea:049c  JMP 0x00ea:0550
  00ea:049f  CMP byte ptr [BP + -0x13],0x0
  00ea:04a3  JNZ 0x00ea:04d8
  00ea:04a5  LES BX,[BP + -0x6]
  00ea:04a8  LEA AX,[BX + 0xa]
  00ea:04ab  PUSH ES
  00ea:04ac  PUSH AX
  00ea:04ad  LES BX,[BP + -0x6]
  00ea:04b0  MOV AX,word ptr ES:[BX + 0x12]
  00ea:04b4  MOV DX,0x0
  00ea:04b7  PUSH DX
  00ea:04b8  PUSH AX
  00ea:04b9  MOV AX,0x0
  00ea:04bc  PUSH AX
  00ea:04bd  CALLF 0x01fa:0087
  00ea:04c2  CMP AX,0x2
  00ea:04c5  JNZ 0x00ea:04cd
  00ea:04c7  MOV byte ptr [BP + -0x13],0xff
  00ea:04cb  JMP 0x00ea:049f
  00ea:04cd  LES BX,[BP + -0x6]
  00ea:04d0  SHR word ptr ES:[BX + 0x12],0x1
  00ea:04d4  JNZ 0x00ea:049f
  00ea:04d6  JMP 0x00ea:054a
  00ea:04d8  CMP byte ptr [BP + 0xc],0x3
  00ea:04dc  JNZ 0x00ea:04f6
  00ea:04de  LES BX,[BP + -0x6]
  00ea:04e1  PUSH ES
  00ea:04e2  LES AX,ES:[BX + 0xa]
  00ea:04e6  PUSH ES
  00ea:04e7  MOV ES,word ptr [BP + -0x16]
  00ea:04ea  MOV word ptr ES:[BX + 0xe],AX
  00ea:04ee  POP DX
  00ea:04ef  MOV word ptr ES:[BX + 0x10],DX
  00ea:04f3  POP CX
  00ea:04f4  JMP 0x00ea:0496
  00ea:04f6  LES BX,[BP + -0x6]
  00ea:04f9  LEA AX,[BX + 0xe]
  00ea:04fc  PUSH ES
  00ea:04fd  PUSH AX
  00ea:04fe  LES BX,[BP + -0x6]
  00ea:0501  MOV AX,word ptr ES:[BX + 0x12]
  00ea:0505  MOV DX,0x0
  00ea:0508  PUSH DX
  00ea:0509  PUSH AX
  00ea:050a  MOV AX,0x0
  00ea:050d  PUSH AX
  00ea:050e  CALLF 0x01fa:0087
  00ea:0513  CMP AX,0x2
  00ea:0516  JZ 0x00ea:04f4
  00ea:0518  LES BX,[BP + -0x6]
  00ea:051b  LES BX,ES:[BX + 0xa]
  00ea:051f  PUSH ES
  00ea:0520  PUSH BX
  00ea:0521  CALLF 0x01fa:0090
  00ea:0526  CMP AX,0x2
  00ea:0529  JZ 0x00ea:0530
  00ea:052b  MOV AX,0xfeed
  00ea:052e  JMP 0x00ea:054d
  00ea:0530  MOV AX,0x0
  00ea:0533  MOV DX,AX
  00ea:0535  LES BX,[BP + -0x6]
  00ea:0538  MOV word ptr ES:[BX + 0xa],AX
  00ea:053c  MOV word ptr ES:[BX + 0xc],DX
  00ea:0540  MOV byte ptr [BP + -0x13],0x0
  00ea:0544  SHR word ptr ES:[BX + 0x12],0x1
  00ea:0548  JNZ 0x00ea:04f4
  00ea:054a  MOV AX,0xfeec
  00ea:054d  JMP 0x00ea:05e3
  00ea:0550  LES BX,[BP + -0x6]
  00ea:0553  MOV AX,word ptr ES:[BX + 0x12]
  00ea:0557  CMP word ptr ES:[BX + 0x22],AX
  00ea:055b  JBE 0x00ea:0561
  00ea:055d  MOV word ptr ES:[BX + 0x22],AX
  00ea:0561  MOV AL,0x1
  00ea:0563  CMP byte ptr [BP + 0xc],AL
  00ea:0566  JNZ 0x00ea:0588
  00ea:0568  MOV CX,0x0
  00ea:056b  MOV DX,CX
  00ea:056d  LES BX,[BP + -0x6]
  00ea:0570  MOV word ptr ES:[BX + 0x1e],CX
  00ea:0574  MOV word ptr ES:[BX + 0x20],DX
  00ea:0578  MOV byte ptr ES:[BX + 0x25],CL
  00ea:057c  MOV word ptr ES:[BX + 0x14],CX
  00ea:0580  MOV AH,0x0
  00ea:0582  MOV word ptr ES:[BX + 0x16],AX
  00ea:0586  JMP 0x00ea:05c6
  00ea:0588  CMP byte ptr [BP + 0xc],0x2
  00ea:058c  JNZ 0x00ea:059e
  00ea:058e  LES BX,[BP + -0x6]
  00ea:0591  MOV AX,0x0
  00ea:0594  MOV word ptr ES:[BX + 0x1e],AX
  00ea:0598  MOV word ptr ES:[BX + 0x20],AX
  00ea:059c  JMP 0x00ea:05af
  00ea:059e  MOV AX,word ptr [BP + -0xc]
  00ea:05a1  MOV DX,word ptr [BP + -0xa]
  00ea:05a4  LES BX,[BP + -0x6]
  00ea:05a7  MOV word ptr ES:[BX + 0x1e],AX
  00ea:05ab  MOV word ptr ES:[BX + 0x20],DX
  00ea:05af  LES BX,[BP + -0x6]
  00ea:05b2  MOV byte ptr ES:[BX + 0x25],0xff
  00ea:05b7  MOV AX,word ptr ES:[BX + 0x12]
  00ea:05bb  DEC AX
  00ea:05bc  MOV word ptr ES:[BX + 0x14],AX
  00ea:05c0  MOV word ptr ES:[BX + 0x16],0x0
  00ea:05c6  MOV AX,0x0
  00ea:05c9  LES BX,[BP + -0x6]
  00ea:05cc  MOV word ptr ES:[BX + 0x18],AX
  00ea:05d0  MOV word ptr ES:[BX + 0x8],AX
  00ea:05d4  PUSH ES
  00ea:05d5  LES SI,[BP + 0x8]
  00ea:05d8  MOV word ptr ES:[SI],BX
  00ea:05db  POP DX
  00ea:05dc  MOV word ptr ES:[SI + 0x2],DX
  00ea:05e0  MOV AX,0x2
  00ea:05e3  MOV SP,BP
  00ea:05e5  POP BP
  00ea:05e6  POP DS
  00ea:05e7  RETF 0xa

GIOSTR_05ea:
  00ea:05ea  PUSH DS
  00ea:05eb  MOV DS,word ptr CS:[0x0]
  00ea:05f0  PUSH BP
  00ea:05f1  MOV BP,SP
  00ea:05f3  PUSH CX
  00ea:05f4  MOV AX,0x2
  00ea:05f7  MOV word ptr [BP + -0x2],AX
  00ea:05fa  MOV DI,word ptr [BP + 0xa]
  00ea:05fd  OR DI,word ptr [BP + 0x8]
  00ea:0600  JNZ 0x00ea:0605
  00ea:0602  JMP 0x00ea:06ca
  00ea:0605  LES BX,[BP + 0x8]
  00ea:0608  LES AX,ES:[BX + 0xe]
  00ea:060c  MOV DI,ES
  00ea:060e  OR DI,AX
  00ea:0610  JZ 0x00ea:0648
  00ea:0612  PUSH ES
  00ea:0613  LES BX,[BP + 0x8]
  00ea:0616  POP DI
  00ea:0617  CMP word ptr ES:[BX + 0xc],DI
  00ea:061b  JNZ 0x00ea:0621
  00ea:061d  CMP word ptr ES:[BX + 0xa],AX
  00ea:0621  JNZ 0x00ea:0630
  00ea:0623  MOV AX,0x0
  00ea:0626  MOV DX,AX
  00ea:0628  MOV word ptr ES:[BX + 0xa],AX
  00ea:062c  MOV word ptr ES:[BX + 0xc],DX
  00ea:0630  LES BX,[BP + 0x8]
  00ea:0633  LES BX,ES:[BX + 0xe]
  00ea:0637  PUSH ES
  00ea:0638  PUSH BX
  00ea:0639  CALLF 0x01fa:0090
  00ea:063e  CMP AX,0x2
  00ea:0641  JZ 0x00ea:0648
  00ea:0643  MOV word ptr [BP + -0x2],0xfeed
  00ea:0648  LES BX,[BP + 0x8]
  00ea:064b  LES AX,ES:[BX + 0xa]
  00ea:064f  MOV DI,ES
  00ea:0651  OR DI,AX
  00ea:0653  JZ 0x00ea:0666
  00ea:0655  PUSH ES
  00ea:0656  PUSH AX
  00ea:0657  CALLF 0x01fa:0090
  00ea:065c  CMP AX,0x2
  00ea:065f  JZ 0x00ea:0666
  00ea:0661  MOV word ptr [BP + -0x2],0xfeed
  00ea:0666  LES BX,[BP + 0x8]
  00ea:0669  MOV AX,word ptr ES:[BX + 0x3]
  00ea:066d  MOV DX,word ptr ES:[BX + 0x5]
  00ea:0671  OR DX,AX
  00ea:0673  JZ 0x00ea:0695
  00ea:0675  LES BX,ES:[BX + 0x1a]
  00ea:0679  PUSH ES
  00ea:067a  PUSH BX
  00ea:067b  LES BX,[BP + 0x8]
  00ea:067e  PUSH word ptr ES:[BX + 0x5]
  00ea:0682  PUSH word ptr ES:[BX + 0x3]
  00ea:0686  CALLF 0x01f3:002d
  00ea:068b  CMP AX,0x2
  00ea:068e  JZ 0x00ea:0695
  00ea:0690  MOV word ptr [BP + -0x2],0xfee0
  00ea:0695  LES BX,[BP + 0x8]
  00ea:0698  LES AX,ES:[BX + 0x1a]
  00ea:069c  MOV DI,ES
  00ea:069e  OR DI,AX
  00ea:06a0  JZ 0x00ea:06b3
  00ea:06a2  PUSH ES
  00ea:06a3  PUSH AX
  00ea:06a4  CALLF 0x01f3:0009
  00ea:06a9  CMP AX,0x2
  00ea:06ac  JZ 0x00ea:06b3
  00ea:06ae  MOV word ptr [BP + -0x2],0xfeea
  00ea:06b3  LES BX,[BP + 0x8]
  00ea:06b6  PUSH ES
  00ea:06b7  PUSH BX
  00ea:06b8  CALLF 0x01fa:0090
  00ea:06bd  CMP AX,0x2
  00ea:06c0  JZ 0x00ea:06c7
  00ea:06c2  MOV word ptr [BP + -0x2],0xfeed
  00ea:06c7  MOV AX,word ptr [BP + -0x2]
  00ea:06ca  MOV SP,BP
  00ea:06cc  POP BP
  00ea:06cd  POP DS
  00ea:06ce  RETF 0x4

FUN_00ea_06d1:
  00ea:06d1  PUSH BP
  00ea:06d2  MOV BP,SP
  00ea:06d4  SUB SP,0x16
  00ea:06d7  LEA AX,[BP + -0x6]
  00ea:06da  PUSH SS
  00ea:06db  PUSH AX
  00ea:06dc  CALLF 0x01f3:0000
  00ea:06e1  CMP AX,0x2
  00ea:06e4  JZ 0x00ea:06eb
  00ea:06e6  MOV AX,0xfeeb
  00ea:06e9  JMP 0x00ea:074f
  00ea:06eb  LES BX,[BP + -0x6]
  00ea:06ee  PUSH ES
  00ea:06ef  PUSH BX
  00ea:06f0  LES BX,[BP + 0xc]
  00ea:06f3  PUSH word ptr ES:[BX + 0x5]
  00ea:06f7  PUSH word ptr ES:[BX + 0x3]
  00ea:06fb  LEA AX,[BP + -0x16]
  00ea:06fe  PUSH SS
  00ea:06ff  PUSH AX
  00ea:0700  CALLF 0x01f3:0075
  00ea:0705  CMP AX,0x2
  00ea:0708  JZ 0x00ea:0711
  00ea:070a  MOV word ptr [BP + -0x2],0xfee2
  00ea:070f  JMP 0x00ea:0731
  00ea:0711  MOV word ptr [BP + -0x2],0x2
  00ea:0716  MOV AX,word ptr [BP + -0xa]
  00ea:0719  MOV DX,word ptr [BP + -0x8]
  00ea:071c  LES BX,[BP + 0x8]
  00ea:071f  MOV word ptr ES:[BX],AX
  00ea:0722  MOV word ptr ES:[BX + 0x2],DX
  00ea:0726  MOV AL,byte ptr [BP + -0x15]
  00ea:0729  MOV AH,0x0
  00ea:072b  LES BX,[BP + 0x4]
  00ea:072e  MOV word ptr ES:[BX],AX
  00ea:0731  LES BX,[BP + -0x6]
  00ea:0734  PUSH ES
  00ea:0735  PUSH BX
  00ea:0736  CALLF 0x01f3:0009
  00ea:073b  MOV CX,0x2
  00ea:073e  CMP AX,CX
  00ea:0740  JZ 0x00ea:074c
  00ea:0742  CMP word ptr [BP + -0x2],CX
  00ea:0745  JNZ 0x00ea:074c
  00ea:0747  MOV word ptr [BP + -0x2],0xfeea
  00ea:074c  MOV AX,word ptr [BP + -0x2]
  00ea:074f  MOV SP,BP
  00ea:0751  POP BP
  00ea:0752  RET 0xc

GIOSTR_0793:
  00ea:0793  PUSH DS
  00ea:0794  MOV DS,word ptr CS:[0x0]
  00ea:0799  PUSH BP
  00ea:079a  MOV BP,SP
  00ea:079c  SUB SP,0x6
  00ea:079f  LES BX,[BP + 0xc]
  00ea:07a2  CMP byte ptr ES:[BX],0x1
  00ea:07a6  JZ 0x00ea:07b7
  00ea:07a8  LES BX,[BP + 0x8]
  00ea:07ab  MOV AX,0x0
  00ea:07ae  MOV word ptr ES:[BX],AX
  00ea:07b1  MOV word ptr ES:[BX + 0x2],AX
  00ea:07b5  JMP 0x00ea:081b
  00ea:07b7  LES BX,[BP + 0xc]
  00ea:07ba  MOV AX,word ptr ES:[BX + 0x16]
  00ea:07be  CMP AX,word ptr ES:[BX + 0x14]
  00ea:07c2  JBE 0x00ea:07d1
  00ea:07c4  PUSH ES
  00ea:07c5  PUSH BX
  00ea:07c6  CALL 0x00ea:0988
  00ea:07c9  MOV word ptr [BP + -0x6],AX
  00ea:07cc  CMP AX,0x2
  00ea:07cf  JNZ 0x00ea:081e
  00ea:07d1  LES BX,[BP + 0xc]
  00ea:07d4  MOV AX,word ptr ES:[BX + 0x1e]
  00ea:07d8  MOV DX,word ptr ES:[BX + 0x20]
  00ea:07dc  MOV word ptr [BP + -0x4],AX
  00ea:07df  MOV word ptr [BP + -0x2],DX
  00ea:07e2  CMP byte ptr ES:[BX + 0x24],0x1
  00ea:07e7  JNZ 0x00ea:07f6
  00ea:07e9  MOV CX,word ptr ES:[BX + 0x8]
  00ea:07ed  MOV DI,0x0
  00ea:07f0  SUB AX,CX
  00ea:07f2  SBB DX,DI
  00ea:07f4  JMP 0x00ea:0806
  00ea:07f6  LES BX,[BP + 0xc]
  00ea:07f9  MOV AX,word ptr ES:[BX + 0x8]
  00ea:07fd  MOV DX,0x0
  00ea:0800  ADD AX,word ptr [BP + -0x4]
  00ea:0803  ADC DX,word ptr [BP + -0x2]
  00ea:0806  MOV CX,word ptr ES:[BX + 0x16]
  00ea:080a  MOV DI,0x0
  00ea:080d  ADD AX,CX
  00ea:080f  ADC DX,DI
  00ea:0811  LES BX,[BP + 0x8]
  00ea:0814  MOV word ptr ES:[BX],AX
  00ea:0817  MOV word ptr ES:[BX + 0x2],DX
  00ea:081b  MOV AX,0x2
  00ea:081e  MOV SP,BP
  00ea:0820  POP BP
  00ea:0821  POP DS
  00ea:0822  RETF 0x8

GIOSTR_0825:
  00ea:0825  PUSH DS
  00ea:0826  MOV DS,word ptr CS:[0x0]
  00ea:082b  PUSH BP
  00ea:082c  MOV BP,SP
  00ea:082e  SUB SP,0xe
  00ea:0831  LES BX,[BP + 0xc]
  00ea:0834  CMP byte ptr ES:[BX],0x1
  00ea:0838  JNZ 0x00ea:0844
  00ea:083a  LES BX,[BP + 0xc]
  00ea:083d  CMP byte ptr ES:[BX + 0x24],0x1
  00ea:0842  JZ 0x00ea:084a
  00ea:0844  MOV AX,0xfed9
  00ea:0847  JMP 0x00ea:0981
  00ea:084a  LES BX,[BP + 0xc]
  00ea:084d  MOV AX,word ptr ES:[BX + 0x1e]
  00ea:0851  MOV DX,word ptr ES:[BX + 0x20]
  00ea:0855  MOV word ptr [BP + -0x6],AX
  00ea:0858  MOV word ptr [BP + -0x4],DX
  00ea:085b  MOV CX,word ptr ES:[BX + 0x8]
  00ea:085f  MOV DI,0x0
  00ea:0862  SUB AX,CX
  00ea:0864  SBB DX,DI
  00ea:0866  MOV word ptr [BP + -0xa],AX
  00ea:0869  MOV word ptr [BP + -0x8],DX
  00ea:086c  MOV CX,word ptr [BP + 0x8]
  00ea:086f  MOV DI,word ptr [BP + 0xa]
  00ea:0872  CMP DI,word ptr [BP + -0x4]
  00ea:0875  JNZ 0x00ea:087a
  00ea:0877  CMP CX,word ptr [BP + -0x6]
  00ea:087a  JNC 0x00ea:088f
  00ea:087c  CMP DI,DX
  00ea:087e  JNZ 0x00ea:0882
  00ea:0880  CMP CX,AX
  00ea:0882  JC 0x00ea:088f
  00ea:0884  SUB CX,AX
  00ea:0886  SBB DI,DX
  00ea:0888  MOV word ptr ES:[BX + 0x16],CX
  00ea:088c  JMP 0x00ea:097e
  00ea:088f  LES BX,[BP + 0xc]
  00ea:0892  MOV CX,word ptr ES:[BX + 0x22]
  00ea:0896  MOV DX,0x0
  00ea:0899  MOV AX,word ptr [BP + 0x8]
  00ea:089c  MOV DI,word ptr [BP + 0xa]
  00ea:089f  XCHG DI,DX
  00ea:08a1  PUSH CX
  00ea:08a2  PUSH DI
  00ea:08a3  CALLF 0x01fc:0000
  00ea:08a8  MOV word ptr [BP + -0xa],AX
  00ea:08ab  MOV word ptr [BP + -0x8],DX
  00ea:08ae  POP DI
  00ea:08af  POP CX
  00ea:08b0  CALLF 0x01fc:0050
  00ea:08b5  MOV word ptr [BP + -0x6],AX
  00ea:08b8  MOV word ptr [BP + -0x4],DX
  00ea:08bb  MOV CX,word ptr [BP + 0x8]
  00ea:08be  MOV DI,word ptr [BP + 0xa]
  00ea:08c1  SUB CX,AX
  00ea:08c3  SBB DI,DX
  00ea:08c5  LES BX,[BP + 0xc]
  00ea:08c8  MOV word ptr ES:[BX + 0x18],CX
  00ea:08cc  MOV word ptr ES:[BX + 0x1e],AX
  00ea:08d0  MOV word ptr ES:[BX + 0x20],DX
  00ea:08d4  LES BX,ES:[BX + 0x1a]
  00ea:08d8  PUSH ES
  00ea:08d9  PUSH BX
  00ea:08da  LES BX,[BP + 0xc]
  00ea:08dd  PUSH word ptr ES:[BX + 0x5]
  00ea:08e1  PUSH word ptr ES:[BX + 0x3]
  00ea:08e5  PUSH DX
  00ea:08e6  PUSH AX
  00ea:08e7  LES BX,ES:[BX + 0xe]
  00ea:08eb  PUSH ES
  00ea:08ec  PUSH BX
  00ea:08ed  LES BX,[BP + 0xc]
  00ea:08f0  PUSH word ptr ES:[BX + 0x12]
  00ea:08f4  CALLF 0x01f3:015f
  00ea:08f9  MOV word ptr [BP + -0x2],AX
  00ea:08fc  CMP AX,0x2
  00ea:08ff  JZ 0x00ea:096a
  00ea:0901  CMP AX,0xfecd
  00ea:0904  JNZ 0x00ea:0965
  00ea:0906  LES BX,[BP + 0xc]
  00ea:0909  LES BX,ES:[BX + 0x1a]
  00ea:090d  PUSH ES
  00ea:090e  PUSH BX
  00ea:090f  MOV AX,0xffff
  00ea:0912  PUSH AX
  00ea:0913  LEA AX,[BP + -0xe]
  00ea:0916  PUSH SS
  00ea:0917  PUSH AX
  00ea:0918  LES BX,[BP + 0xc]
  00ea:091b  LEA AX,[BX + 0x8]
  00ea:091e  PUSH ES
  00ea:091f  PUSH AX
  00ea:0920  LES BX,[BP + 0xc]
  00ea:0923  LEA AX,[BX + 0x25]
  00ea:0926  PUSH ES
  00ea:0927  PUSH AX
  00ea:0928  CALLF 0x01f3:0168
  00ea:092d  CMP AX,0x2
  00ea:0930  JNZ 0x00ea:0965
  00ea:0932  LES BX,[BP + 0xc]
  00ea:0935  LES BX,ES:[BX + 0x1a]
  00ea:0939  PUSH ES
  00ea:093a  PUSH BX
  00ea:093b  LES BX,[BP + 0xc]
  00ea:093e  PUSH word ptr ES:[BX + 0x5]
  00ea:0942  PUSH word ptr ES:[BX + 0x3]
  00ea:0946  PUSH word ptr ES:[BX + 0x20]
  00ea:094a  PUSH word ptr ES:[BX + 0x1e]
  00ea:094e  LES BX,ES:[BX + 0xe]
  00ea:0952  PUSH ES
  00ea:0953  PUSH BX
  00ea:0954  LES BX,[BP + 0xc]
  00ea:0957  PUSH word ptr ES:[BX + 0x12]
  00ea:095b  CALLF 0x01f3:015f
  00ea:0960  CMP AX,0x2
  00ea:0963  JZ 0x00ea:096a
  00ea:0965  MOV AX,0xfef8
  00ea:0968  JMP 0x00ea:0981
  00ea:096a  MOV AX,0x0
  00ea:096d  LES BX,[BP + 0xc]
  00ea:0970  MOV word ptr ES:[BX + 0x14],AX
  00ea:0974  MOV word ptr ES:[BX + 0x16],0x1
  00ea:097a  MOV byte ptr ES:[BX + 0x25],AL
  00ea:097e  MOV AX,0x2
  00ea:0981  MOV SP,BP
  00ea:0983  POP BP
  00ea:0984  POP DS
  00ea:0985  RETF 0x8

FUN_00ea_0988:
  00ea:0988  PUSH BP
  00ea:0989  MOV BP,SP
  00ea:098b  SUB SP,0x6
  00ea:098e  LES BX,[BP + 0x4]
  00ea:0991  CMP byte ptr ES:[BX + 0x25],0xff
  00ea:0996  JZ 0x00ea:09e0
  00ea:0998  LES BX,[BP + 0x4]
  00ea:099b  LES BX,ES:[BX + 0x1a]
  00ea:099f  PUSH ES
  00ea:09a0  PUSH BX
  00ea:09a1  MOV AX,0xffff
  00ea:09a4  PUSH AX
  00ea:09a5  LES BX,[BP + 0x4]
  00ea:09a8  LEA AX,[BX + 0x1e]
  00ea:09ab  PUSH ES
  00ea:09ac  PUSH AX
  00ea:09ad  LES BX,[BP + 0x4]
  00ea:09b0  LEA AX,[BX + 0x8]
  00ea:09b3  PUSH ES
  00ea:09b4  PUSH AX
  00ea:09b5  LES BX,[BP + 0x4]
  00ea:09b8  LEA AX,[BX + 0x25]
  00ea:09bb  PUSH ES
  00ea:09bc  PUSH AX
  00ea:09bd  CALLF 0x01f3:0168
  00ea:09c2  CMP AX,0x2
  00ea:09c5  JZ 0x00ea:09d6
  00ea:09c7  LES BX,[BP + 0x4]
  00ea:09ca  CMP byte ptr ES:[BX + 0x25],0x0
  00ea:09cf  JNZ 0x00ea:09d6
  00ea:09d1  MOV AX,0xfee1
  00ea:09d4  JMP 0x00ea:0a4e
  00ea:09d6  LES BX,[BP + 0x4]
  00ea:09d9  CMP word ptr ES:[BX + 0x8],0x0
  00ea:09de  JNZ 0x00ea:09e5
  00ea:09e0  MOV AX,0x101
  00ea:09e3  JMP 0x00ea:09d4
  00ea:09e5  LES BX,[BP + 0x4]
  00ea:09e8  LES AX,ES:[BX + 0xa]
  00ea:09ec  MOV word ptr [BP + -0x6],AX
  00ea:09ef  MOV word ptr [BP + -0x4],ES
  00ea:09f2  LES BX,[BP + 0x4]
  00ea:09f5  PUSH ES
  00ea:09f6  LES AX,ES:[BX + 0xe]
  00ea:09fa  PUSH ES
  00ea:09fb  MOV ES,word ptr [BP + -0x8]
  00ea:09fe  MOV word ptr ES:[BX + 0xa],AX
  00ea:0a02  POP DX
  00ea:0a03  MOV word ptr ES:[BX + 0xc],DX
  00ea:0a07  LES AX,[BP + -0x6]
  00ea:0a0a  PUSH ES
  00ea:0a0b  MOV ES,word ptr [BP + -0x8]
  00ea:0a0e  MOV word ptr ES:[BX + 0xe],AX
  00ea:0a12  POP DX
  00ea:0a13  MOV word ptr ES:[BX + 0x10],DX
  00ea:0a17  CMP byte ptr ES:[BX + 0x25],0x0
  00ea:0a1c  POP CX
  00ea:0a1d  JNZ 0x00ea:0a50
  00ea:0a1f  MOV SI,BX
  00ea:0a21  LES DI,ES:[SI + 0x1a]
  00ea:0a25  PUSH ES
  00ea:0a26  PUSH DI
  00ea:0a27  MOV CX,ES
  00ea:0a29  PUSH word ptr ES:[BX + 0x5]
  00ea:0a2d  PUSH word ptr ES:[BX + 0x3]
  00ea:0a31  MOV DI,BX
  00ea:0a33  PUSH word ptr ES:[DI + 0x20]
  00ea:0a37  PUSH word ptr ES:[DI + 0x1e]
  00ea:0a3b  PUSH DX
  00ea:0a3c  PUSH AX
  00ea:0a3d  PUSH word ptr ES:[BX + 0x12]
  00ea:0a41  CALLF 0x01f3:015f
  00ea:0a46  CMP AX,0x2
  00ea:0a49  JZ 0x00ea:0a50
  00ea:0a4b  MOV AX,0xfef8
  00ea:0a4e  JMP 0x00ea:0a6d
  00ea:0a50  LES BX,[BP + 0x4]
  00ea:0a53  MOV AX,word ptr ES:[BX + 0x18]
  00ea:0a57  MOV word ptr ES:[BX + 0x16],AX
  00ea:0a5b  MOV word ptr ES:[BX + 0x18],0x0
  00ea:0a61  MOV AX,word ptr ES:[BX + 0x8]
  00ea:0a65  DEC AX
  00ea:0a66  MOV word ptr ES:[BX + 0x14],AX
  00ea:0a6a  MOV AX,0x2
  00ea:0a6d  MOV SP,BP
  00ea:0a6f  POP BP
  00ea:0a70  RET 0x4

GIOSTR_0da0:
  00ea:0da0  PUSH DS
  00ea:0da1  MOV DS,word ptr CS:[0x0]
  00ea:0da6  PUSH BP
  00ea:0da7  MOV BP,SP
  00ea:0da9  SUB SP,0x8
  00ea:0dac  LES BX,[BP + 0x8]
  00ea:0daf  MOV word ptr ES:[BX],0x0
  00ea:0db4  LES BX,[BP + 0x12]
  00ea:0db7  CMP byte ptr ES:[BX],0x1
  00ea:0dbb  JZ 0x00ea:0e0e
  00ea:0dbd  LES BX,[BP + 0x12]
  00ea:0dc0  PUSH ES
  00ea:0dc1  PUSH BX
  00ea:0dc2  LES BX,[BP + 0x8]
  00ea:0dc5  MOV AX,word ptr ES:[BX]
  00ea:0dc8  MOV CX,word ptr [BP + 0xc]
  00ea:0dcb  SUB CX,AX
  00ea:0dcd  PUSH CX
  00ea:0dce  LEA CX,[BP + -0x6]
  00ea:0dd1  PUSH SS
  00ea:0dd2  PUSH CX
  00ea:0dd3  MOV SI,AX
  00ea:0dd5  LES BX,[BP + 0xe]
  00ea:0dd8  LEA AX,[BX + SI]
  00ea:0dda  PUSH ES
  00ea:0ddb  PUSH AX
  00ea:0ddc  CALLF 0x01f4:0024
  00ea:0de1  MOV word ptr [BP + -0x8],AX
  00ea:0de4  MOV CX,0x2
  00ea:0de7  CMP AX,CX
  00ea:0de9  JNZ 0x00ea:0e00
  00ea:0deb  MOV AX,word ptr [BP + -0x6]
  00ea:0dee  LES BX,[BP + 0x8]
  00ea:0df1  ADD AX,word ptr ES:[BX]
  00ea:0df4  MOV word ptr ES:[BX],AX
  00ea:0df7  CMP AX,word ptr [BP + 0xc]
  00ea:0dfa  JC 0x00ea:0dbd
  00ea:0dfc  MOV AX,CX
  00ea:0dfe  JMP 0x00ea:0e1b
  00ea:0e00  LES BX,[BP + 0x8]
  00ea:0e03  MOV AX,word ptr [BP + -0x6]
  00ea:0e06  ADD word ptr ES:[BX],AX
  00ea:0e09  MOV AX,word ptr [BP + -0x8]
  00ea:0e0c  JMP 0x00ea:0e1b
  00ea:0e0e  LES BX,[BP + 0x12]
  00ea:0e11  CMP byte ptr ES:[BX + 0x24],0x1
  00ea:0e16  JZ 0x00ea:0e1e
  00ea:0e18  MOV AX,0xfee4
  00ea:0e1b  JMP 0x00ea:0ebf
  00ea:0e1e  LES BX,[BP + 0x12]
  00ea:0e21  LES AX,ES:[BX + 0xa]
  00ea:0e25  MOV word ptr [BP + -0x4],AX
  00ea:0e28  MOV word ptr [BP + -0x2],ES
  00ea:0e2b  LES BX,[BP + 0x8]
  00ea:0e2e  MOV AX,word ptr ES:[BX]
  00ea:0e31  CMP AX,word ptr [BP + 0xc]
  00ea:0e34  JC 0x00ea:0e39
  00ea:0e36  JMP 0x00ea:0ebc
  00ea:0e39  LES BX,[BP + 0x12]
  00ea:0e3c  MOV AX,word ptr ES:[BX + 0x16]
  00ea:0e40  CMP AX,word ptr ES:[BX + 0x14]
  00ea:0e44  JBE 0x00ea:0e60
  00ea:0e46  PUSH ES
  00ea:0e47  PUSH BX
  00ea:0e48  CALL 0x00ea:0988
  00ea:0e4b  MOV word ptr [BP + -0x8],AX
  00ea:0e4e  CMP AX,0x2
  00ea:0e51  JNZ 0x00ea:0ebf
  00ea:0e53  LES BX,[BP + 0x12]
  00ea:0e56  LES AX,ES:[BX + 0xa]
  00ea:0e5a  MOV word ptr [BP + -0x4],AX
  00ea:0e5d  MOV word ptr [BP + -0x2],ES
  00ea:0e60  LES BX,[BP + 0x12]
  00ea:0e63  MOV AX,word ptr ES:[BX + 0x14]
  00ea:0e67  INC AX
  00ea:0e68  SUB AX,word ptr ES:[BX + 0x16]
  00ea:0e6c  MOV word ptr [BP + -0x6],AX
  00ea:0e6f  LES BX,[BP + 0x8]
  00ea:0e72  MOV CX,word ptr ES:[BX]
  00ea:0e75  MOV DX,word ptr [BP + 0xc]
  00ea:0e78  SUB DX,CX
  00ea:0e7a  CMP AX,DX
  00ea:0e7c  JBE 0x00ea:0e81
  00ea:0e7e  MOV word ptr [BP + -0x6],DX
  00ea:0e81  LES BX,[BP + -0x4]
  00ea:0e84  PUSH ES
  00ea:0e85  LES SI,[BP + 0x12]
  00ea:0e88  MOV SI,word ptr ES:[SI + 0x16]
  00ea:0e8c  POP ES
  00ea:0e8d  LEA SI,[BX + SI]
  00ea:0e8f  PUSH ES
  00ea:0e90  LES BX,[BP + 0xe]
  00ea:0e93  PUSH ES
  00ea:0e94  LES DI,[BP + 0x8]
  00ea:0e97  MOV DI,word ptr ES:[DI]
  00ea:0e9a  POP ES
  00ea:0e9b  LEA DI,[BX + DI]
  00ea:0e9d  MOV CX,word ptr [BP + -0x6]
  00ea:0ea0  PUSH DS
  00ea:0ea1  MOV DS,word ptr [BP + -0xa]
  00ea:0ea4  CLD
  00ea:0ea5  MOVSB.REP ES:DI,SI
  00ea:0ea7  POP DS
  00ea:0ea8  POP CX
  00ea:0ea9  LES BX,[BP + 0x12]
  00ea:0eac  MOV AX,word ptr [BP + -0x6]
  00ea:0eaf  ADD word ptr ES:[BX + 0x16],AX
  00ea:0eb3  LES BX,[BP + 0x8]
  00ea:0eb6  ADD word ptr ES:[BX],AX
  00ea:0eb9  JMP 0x00ea:0e2b
  00ea:0ebc  MOV AX,0x2
  00ea:0ebf  MOV SP,BP
  00ea:0ec1  POP BP
  00ea:0ec2  POP DS
  00ea:0ec3  RETF 0xe

GIOSTR_0ec6:
  00ea:0ec6  PUSH DS
  00ea:0ec7  MOV DS,word ptr CS:[0x0]
  00ea:0ecc  PUSH BP
  00ea:0ecd  MOV BP,SP
  00ea:0ecf  SUB SP,0xc
  00ea:0ed2  LES BX,[BP + 0x12]
  00ea:0ed5  CMP byte ptr ES:[BX],0x1
  00ea:0ed9  JZ 0x00ea:0ef1
  00ea:0edb  PUSH ES
  00ea:0edc  PUSH BX
  00ea:0edd  PUSH word ptr [BP + 0xc]
  00ea:0ee0  LES BX,[BP + 0x8]
  00ea:0ee3  PUSH ES
  00ea:0ee4  PUSH BX
  00ea:0ee5  LES BX,[BP + 0xe]
  00ea:0ee8  PUSH ES
  00ea:0ee9  PUSH BX
  00ea:0eea  CALLF 0x01f4:0024
  00ea:0eef  JMP 0x00ea:0efe
  00ea:0ef1  LES BX,[BP + 0x12]
  00ea:0ef4  CMP byte ptr ES:[BX + 0x24],0x1
  00ea:0ef9  JZ 0x00ea:0f01
  00ea:0efb  MOV AX,0xfee4
  00ea:0efe  JMP 0x00ea:1000
  00ea:0f01  LES BX,[BP + 0x12]
  00ea:0f04  LES AX,ES:[BX + 0xa]
  00ea:0f08  MOV word ptr [BP + -0x8],AX
  00ea:0f0b  MOV word ptr [BP + -0x6],ES
  00ea:0f0e  MOV AL,0x0
  00ea:0f10  MOV byte ptr [BP + -0xb],AL
  00ea:0f13  MOV AH,0x0
  00ea:0f15  LES BX,[BP + 0x8]
  00ea:0f18  MOV word ptr ES:[BX],AX
  00ea:0f1b  CMP AX,word ptr [BP + 0xc]
  00ea:0f1e  JC 0x00ea:0f24
  00ea:0f20  MOV byte ptr [BP + -0xb],0xff
  00ea:0f24  LES BX,[BP + 0x8]
  00ea:0f27  MOV AX,word ptr ES:[BX]
  00ea:0f2a  CMP AX,word ptr [BP + 0xc]
  00ea:0f2d  JC 0x00ea:0f32
  00ea:0f2f  JMP 0x00ea:0ffd
  00ea:0f32  CMP byte ptr [BP + -0xb],0x0
  00ea:0f36  JZ 0x00ea:0f3b
  00ea:0f38  JMP 0x00ea:0ffd
  00ea:0f3b  LES BX,[BP + 0x12]
  00ea:0f3e  MOV AX,word ptr ES:[BX + 0x16]
  00ea:0f42  CMP AX,word ptr ES:[BX + 0x14]
  00ea:0f46  JBE 0x00ea:0f62
  00ea:0f48  PUSH ES
  00ea:0f49  PUSH BX
  00ea:0f4a  CALL 0x00ea:0988
  00ea:0f4d  MOV word ptr [BP + -0xa],AX
  00ea:0f50  CMP AX,0x2
  00ea:0f53  JNZ 0x00ea:0efe
  00ea:0f55  LES BX,[BP + 0x12]
  00ea:0f58  LES AX,ES:[BX + 0xa]
  00ea:0f5c  MOV word ptr [BP + -0x8],AX
  00ea:0f5f  MOV word ptr [BP + -0x6],ES
  00ea:0f62  LES BX,[BP + 0x12]
  00ea:0f65  MOV AX,word ptr ES:[BX + 0x14]
  00ea:0f69  INC AX
  00ea:0f6a  SUB AX,word ptr ES:[BX + 0x16]
  00ea:0f6e  MOV word ptr [BP + -0x2],AX
  00ea:0f71  LES BX,[BP + 0x8]
  00ea:0f74  MOV CX,word ptr ES:[BX]
  00ea:0f77  MOV DX,word ptr [BP + 0xc]
  00ea:0f7a  SUB DX,CX
  00ea:0f7c  CMP AX,DX
  00ea:0f7e  JBE 0x00ea:0f83
  00ea:0f80  MOV word ptr [BP + -0x2],DX
  00ea:0f83  LES BX,[BP + -0x8]
  00ea:0f86  PUSH ES
  00ea:0f87  LES SI,[BP + 0x12]
  00ea:0f8a  MOV SI,word ptr ES:[SI + 0x16]
  00ea:0f8e  POP ES
  00ea:0f8f  LEA DI,[BX + SI]
  00ea:0f91  MOV AL,0xd
  00ea:0f93  MOV CX,word ptr [BP + -0x2]
  00ea:0f96  CLD
  00ea:0f97  MOV DX,CX
  00ea:0f99  JCXZ 0x00ea:0fa1
  00ea:0f9b  SCASB.REPNE ES:DI
  00ea:0f9d  JNZ 0x00ea:0f97
  00ea:0f9f  SUB DX,CX
  00ea:0fa1  DEC DX
  00ea:0fa2  MOV word ptr [BP + -0x4],DX
  00ea:0fa5  CMP DX,-0x1
  00ea:0fa8  JZ 0x00ea:0fb4
  00ea:0faa  INC DX
  00ea:0fab  MOV word ptr [BP + -0x2],DX
  00ea:0fae  MOV byte ptr [BP + -0xb],0xff
  00ea:0fb2  JMP 0x00ea:0fc2
  00ea:0fb4  LES BX,[BP + 0x12]
  00ea:0fb7  MOV AL,0xff
  00ea:0fb9  CMP byte ptr ES:[BX + 0x25],AL
  00ea:0fbd  JNZ 0x00ea:0fc2
  00ea:0fbf  MOV byte ptr [BP + -0xb],AL
  00ea:0fc2  LES BX,[BP + -0x8]
  00ea:0fc5  PUSH ES
  00ea:0fc6  LES SI,[BP + 0x12]
  00ea:0fc9  MOV SI,word ptr ES:[SI + 0x16]
  00ea:0fcd  POP ES
  00ea:0fce  LEA SI,[BX + SI]
  00ea:0fd0  PUSH ES
  00ea:0fd1  LES BX,[BP + 0xe]
  00ea:0fd4  PUSH ES
  00ea:0fd5  LES DI,[BP + 0x8]
  00ea:0fd8  MOV DI,word ptr ES:[DI]
  00ea:0fdb  POP ES
  00ea:0fdc  LEA DI,[BX + DI]
  00ea:0fde  MOV CX,word ptr [BP + -0x2]
  00ea:0fe1  PUSH DS
  00ea:0fe2  MOV DS,word ptr [BP + -0xe]
  00ea:0fe5  CLD
  00ea:0fe6  MOVSB.REP ES:DI,SI
  00ea:0fe8  POP DS
  00ea:0fe9  POP CX
  00ea:0fea  LES BX,[BP + 0x12]
  00ea:0fed  MOV AX,word ptr [BP + -0x2]
  00ea:0ff0  ADD word ptr ES:[BX + 0x16],AX
  00ea:0ff4  LES BX,[BP + 0x8]
  00ea:0ff7  ADD word ptr ES:[BX],AX
  00ea:0ffa  JMP 0x00ea:0f24
  00ea:0ffd  MOV AX,0x2
  00ea:1000  MOV SP,BP
  00ea:1002  POP BP
  00ea:1003  POP DS
  00ea:1004  RETF 0xe

FUN_00ea_10be:
  00ea:10be  PUSH BP
  00ea:10bf  MOV BP,SP
  00ea:10c1  SUB SP,0x8
  00ea:10c4  LES BX,[BP + 0x4]
  00ea:10c7  CMP byte ptr ES:[BX + 0x24],0x2
  00ea:10cc  JZ 0x00ea:10d1
  00ea:10ce  JMP 0x00ea:117b
  00ea:10d1  CMP byte ptr ES:[BX + 0x25],0x0
  00ea:10d6  JNZ 0x00ea:110a
  00ea:10d8  LES BX,ES:[BX + 0x1a]
  00ea:10dc  PUSH ES
  00ea:10dd  PUSH BX
  00ea:10de  MOV AX,0xffff
  00ea:10e1  PUSH AX
  00ea:10e2  LES BX,[BP + 0x4]
  00ea:10e5  LEA AX,[BX + 0x1e]
  00ea:10e8  PUSH ES
  00ea:10e9  PUSH AX
  00ea:10ea  LES BX,[BP + 0x4]
  00ea:10ed  LEA AX,[BX + 0x8]
  00ea:10f0  PUSH ES
  00ea:10f1  PUSH AX
  00ea:10f2  CALLF 0x01f3:017a
  00ea:10f7  MOV word ptr [BP + -0x2],AX
  00ea:10fa  CMP AX,0x2
  00ea:10fd  JZ 0x00ea:110a
  00ea:10ff  CMP AX,0xfecb
  00ea:1102  JNZ 0x00ea:116b
  00ea:1104  MOV AX,0xfee1
  00ea:1107  JMP 0x00ea:11d9
  00ea:110a  LES BX,[BP + 0x4]
  00ea:110d  LES AX,ES:[BX + 0xa]
  00ea:1111  MOV word ptr [BP + -0x8],AX
  00ea:1114  MOV word ptr [BP + -0x6],ES
  00ea:1117  LES BX,[BP + 0x4]
  00ea:111a  PUSH ES
  00ea:111b  LES AX,ES:[BX + 0xe]
  00ea:111f  PUSH ES
  00ea:1120  MOV ES,word ptr [BP + -0xa]
  00ea:1123  MOV word ptr ES:[BX + 0xa],AX
  00ea:1127  POP DX
  00ea:1128  MOV word ptr ES:[BX + 0xc],DX
  00ea:112c  LES AX,[BP + -0x8]
  00ea:112f  PUSH ES
  00ea:1130  MOV ES,word ptr [BP + -0xa]
  00ea:1133  MOV word ptr ES:[BX + 0xe],AX
  00ea:1137  POP DX
  00ea:1138  MOV word ptr ES:[BX + 0x10],DX
  00ea:113c  MOV CX,word ptr ES:[BX + 0x16]
  00ea:1140  OR CX,CX
  00ea:1142  POP DI
  00ea:1143  JNZ 0x00ea:1148
  00ea:1145  JMP 0x00ea:11cd
  00ea:1148  LES SI,ES:[BX + 0x1a]
  00ea:114c  PUSH ES
  00ea:114d  PUSH SI
  00ea:114e  MOV DI,ES
  00ea:1150  PUSH word ptr ES:[BX + 0x5]
  00ea:1154  PUSH word ptr ES:[BX + 0x3]
  00ea:1158  PUSH word ptr ES:[BX + 0x20]
  00ea:115c  PUSH word ptr ES:[BX + 0x1e]
  00ea:1160  PUSH DX
  00ea:1161  PUSH AX
  00ea:1162  PUSH CX
  00ea:1163  CALLF 0x01f3:0171
  00ea:1168  CMP AX,0x2
  00ea:116b  JNZ 0x00ea:11b9
  00ea:116d  LES BX,[BP + 0x4]
  00ea:1170  MOV byte ptr ES:[BX + 0x25],0x0
  00ea:1175  MOV AX,word ptr ES:[BX + 0x16]
  00ea:1179  JMP 0x00ea:11c9
  00ea:117b  LES BX,[BP + 0x4]
  00ea:117e  MOV AX,word ptr ES:[BX + 0x16]
  00ea:1182  MOV word ptr ES:[BX + 0x8],AX
  00ea:1186  LES BX,ES:[BX + 0x1a]
  00ea:118a  PUSH ES
  00ea:118b  PUSH BX
  00ea:118c  LES BX,[BP + 0x4]
  00ea:118f  PUSH word ptr ES:[BX + 0x5]
  00ea:1193  PUSH word ptr ES:[BX + 0x3]
  00ea:1197  MOV AX,0x0
  00ea:119a  MOV DX,AX
  00ea:119c  PUSH DX
  00ea:119d  PUSH AX
  00ea:119e  LES BX,ES:[BX + 0xe]
  00ea:11a2  PUSH ES
  00ea:11a3  PUSH BX
  00ea:11a4  LES BX,[BP + 0x4]
  00ea:11a7  LEA AX,[BX + 0x8]
  00ea:11aa  PUSH ES
  00ea:11ab  PUSH AX
  00ea:11ac  CALLF 0x01f3:0051
  00ea:11b1  MOV word ptr [BP + -0x2],AX
  00ea:11b4  CMP AX,0x2
  00ea:11b7  JZ 0x00ea:11be
  00ea:11b9  MOV AX,0xfedf
  00ea:11bc  JMP 0x00ea:11d9
  00ea:11be  MOV AL,0x0
  00ea:11c0  LES BX,[BP + 0x4]
  00ea:11c3  MOV byte ptr ES:[BX + 0x25],AL
  00ea:11c7  MOV AH,0x0
  00ea:11c9  MOV word ptr ES:[BX + 0x8],AX
  00ea:11cd  LES BX,[BP + 0x4]
  00ea:11d0  MOV word ptr ES:[BX + 0x16],0x0
  00ea:11d6  MOV AX,0x2
  00ea:11d9  MOV SP,BP
  00ea:11db  POP BP
  00ea:11dc  RET 0x4

GIOSTR_1446:
  00ea:1446  PUSH DS
  00ea:1447  MOV DS,word ptr CS:[0x0]
  00ea:144c  PUSH BP
  00ea:144d  MOV BP,SP
  00ea:144f  SUB SP,0xc
  00ea:1452  LES BX,[BP + 0xe]
  00ea:1455  CMP byte ptr ES:[BX],0x1
  00ea:1459  JZ 0x00ea:1471
  00ea:145b  PUSH ES
  00ea:145c  PUSH BX
  00ea:145d  PUSH word ptr [BP + 0x8]
  00ea:1460  LEA AX,[BP + -0xc]
  00ea:1463  PUSH SS
  00ea:1464  PUSH AX
  00ea:1465  LES BX,[BP + 0xa]
  00ea:1468  PUSH ES
  00ea:1469  PUSH BX
  00ea:146a  CALLF 0x01f4:002d
  00ea:146f  JMP 0x00ea:1483
  00ea:1471  LES BX,[BP + 0xe]
  00ea:1474  MOV AL,byte ptr ES:[BX + 0x24]
  00ea:1478  CMP AL,0x2
  00ea:147a  JZ 0x00ea:1486
  00ea:147c  CMP AL,0x3
  00ea:147e  JZ 0x00ea:1486
  00ea:1480  MOV AX,0xfee4
  00ea:1483  JMP 0x00ea:1513
  00ea:1486  LES BX,[BP + 0xe]
  00ea:1489  LES AX,ES:[BX + 0xa]
  00ea:148d  MOV word ptr [BP + -0x4],AX
  00ea:1490  MOV word ptr [BP + -0x2],ES
  00ea:1493  MOV word ptr [BP + -0x6],0x0
  00ea:1498  MOV CX,word ptr [BP + 0x8]
  00ea:149b  MOV AX,word ptr [BP + -0x6]
  00ea:149e  CMP CX,AX
  00ea:14a0  JBE 0x00ea:1510
  00ea:14a2  LES BX,[BP + 0xe]
  00ea:14a5  MOV DX,word ptr ES:[BX + 0x14]
  00ea:14a9  INC DX
  00ea:14aa  SUB DX,word ptr ES:[BX + 0x16]
  00ea:14ae  MOV word ptr [BP + -0x8],DX
  00ea:14b1  SUB CX,AX
  00ea:14b3  CMP DX,CX
  00ea:14b5  JBE 0x00ea:14ba
  00ea:14b7  MOV word ptr [BP + -0x8],CX
  00ea:14ba  LES BX,[BP + 0xa]
  00ea:14bd  MOV SI,word ptr [BP + -0x6]
  00ea:14c0  LEA SI,[BX + SI]
  00ea:14c2  PUSH ES
  00ea:14c3  LES BX,[BP + -0x4]
  00ea:14c6  PUSH ES
  00ea:14c7  LES DI,[BP + 0xe]
  00ea:14ca  MOV DI,word ptr ES:[DI + 0x16]
  00ea:14ce  POP ES
  00ea:14cf  LEA DI,[BX + DI]
  00ea:14d1  MOV CX,word ptr [BP + -0x8]
  00ea:14d4  PUSH DS
  00ea:14d5  MOV DS,word ptr [BP + -0xe]
  00ea:14d8  CLD
  00ea:14d9  MOVSB.REP ES:DI,SI
  00ea:14db  POP DS
  00ea:14dc  POP CX
  00ea:14dd  MOV AX,word ptr [BP + -0x8]
  00ea:14e0  ADD word ptr [BP + -0x6],AX
  00ea:14e3  LES BX,[BP + 0xe]
  00ea:14e6  ADD AX,word ptr ES:[BX + 0x16]
  00ea:14ea  MOV word ptr ES:[BX + 0x16],AX
  00ea:14ee  CMP AX,word ptr ES:[BX + 0x14]
  00ea:14f2  JBE 0x00ea:1498
  00ea:14f4  PUSH ES
  00ea:14f5  PUSH BX
  00ea:14f6  CALL 0x00ea:10be
  00ea:14f9  MOV word ptr [BP + -0xa],AX
  00ea:14fc  CMP AX,0x2
  00ea:14ff  JNZ 0x00ea:1513
  00ea:1501  LES BX,[BP + 0xe]
  00ea:1504  LES AX,ES:[BX + 0xa]
  00ea:1508  MOV word ptr [BP + -0x4],AX
  00ea:150b  MOV word ptr [BP + -0x2],ES
  00ea:150e  JMP 0x00ea:1498
  00ea:1510  MOV AX,0x2
  00ea:1513  MOV SP,BP
  00ea:1515  POP BP
  00ea:1516  POP DS
  00ea:1517  RETF 0xa

GIOSTR_15de:
  00ea:15de  PUSH DS
  00ea:15df  MOV DS,word ptr CS:[0x0]
  00ea:15e4  PUSH BP
  00ea:15e5  MOV BP,SP
  00ea:15e7  SUB SP,0x44
  00ea:15ea  LES BX,[BP + 0x8]
  00ea:15ed  MOV word ptr ES:[BX],0x0
  00ea:15f2  LES BX,[BP + 0x8]
  00ea:15f5  MOV AX,word ptr ES:[BX]
  00ea:15f8  MOV CX,word ptr [BP + 0xc]
  00ea:15fb  CMP AX,CX
  00ea:15fd  JC 0x00ea:1602
  00ea:15ff  JMP 0x00ea:1683
  00ea:1602  SUB CX,AX
  00ea:1604  MOV word ptr [BP + -0x4],CX
  00ea:1607  MOV AX,0x40
  00ea:160a  CMP CX,AX
  00ea:160c  JBE 0x00ea:1611
  00ea:160e  MOV word ptr [BP + -0x4],AX
  00ea:1611  LES BX,[BP + 0x12]
  00ea:1614  PUSH ES
  00ea:1615  PUSH BX
  00ea:1616  LEA AX,[BP + -0x44]
  00ea:1619  PUSH SS
  00ea:161a  PUSH AX
  00ea:161b  PUSH word ptr [BP + -0x4]
  00ea:161e  LEA AX,[BP + -0x4]
  00ea:1621  PUSH SS
  00ea:1622  PUSH AX
  00ea:1623  CALLF 0x00ea:0da0
  00ea:1628  MOV word ptr [BP + -0x2],AX
  00ea:162b  CMP AX,0x2
  00ea:162e  JZ 0x00ea:165d
  00ea:1630  CMP AX,0x101
  00ea:1633  JNZ 0x00ea:1686
  00ea:1635  LES BX,[BP + 0xe]
  00ea:1638  PUSH ES
  00ea:1639  PUSH BX
  00ea:163a  LEA AX,[BP + -0x44]
  00ea:163d  PUSH SS
  00ea:163e  PUSH AX
  00ea:163f  PUSH word ptr [BP + -0x4]
  00ea:1642  CALLF 0x00ea:1446
  00ea:1647  MOV word ptr [BP + -0x2],AX
  00ea:164a  CMP AX,0x2
  00ea:164d  JNZ 0x00ea:1686
  00ea:164f  LES BX,[BP + 0x8]
  00ea:1652  MOV AX,word ptr [BP + -0x4]
  00ea:1655  ADD word ptr ES:[BX],AX
  00ea:1658  MOV AX,0x101
  00ea:165b  JMP 0x00ea:1686
  00ea:165d  LES BX,[BP + 0xe]
  00ea:1660  PUSH ES
  00ea:1661  PUSH BX
  00ea:1662  LEA AX,[BP + -0x44]
  00ea:1665  PUSH SS
  00ea:1666  PUSH AX
  00ea:1667  PUSH word ptr [BP + -0x4]
  00ea:166a  CALLF 0x00ea:1446
  00ea:166f  MOV word ptr [BP + -0x2],AX
  00ea:1672  CMP AX,0x2
  00ea:1675  JNZ 0x00ea:1686
  00ea:1677  LES BX,[BP + 0x8]
  00ea:167a  MOV AX,word ptr [BP + -0x4]
  00ea:167d  ADD word ptr ES:[BX],AX
  00ea:1680  JMP 0x00ea:15f2
  00ea:1683  MOV AX,0x2
  00ea:1686  MOV SP,BP
  00ea:1688  POP BP
  00ea:1689  POP DS
  00ea:168a  RETF 0xe
