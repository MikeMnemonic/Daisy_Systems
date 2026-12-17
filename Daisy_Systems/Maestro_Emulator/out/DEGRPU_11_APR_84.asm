
DEGRPU_11_APR_84_0002:
  003f:0002  PUSH DS
  003f:0003  MOV DS,word ptr CS:[0x0]
  003f:0008  PUSH BP
  003f:0009  MOV BP,SP
  003f:000b  SUB SP,0x6
  003f:000e  LES BX,[BP + 0xc]
  003f:0011  LES AX,ES:[BX + 0x24]
  003f:0015  MOV word ptr [BP + -0x4],AX
  003f:0018  MOV word ptr [BP + -0x2],ES
  003f:001b  LES BX,[BP + -0x4]
  003f:001e  CMP word ptr ES:[BX + 0x2],0x0
  003f:0023  JZ 0x003f:003a
  003f:0025  MOV SI,word ptr ES:[BX + 0x6]
  003f:0029  CMP byte ptr ES:[BX + SI + 0x8],0x20
  003f:002e  JNZ 0x003f:003a
  003f:0030  DEC word ptr ES:[BX + 0x2]
  003f:0034  INC word ptr ES:[BX + 0x6]
  003f:0038  JMP 0x003f:001b
  003f:003a  LES BX,[BP + -0x4]
  003f:003d  MOV CX,word ptr ES:[BX + 0x2]
  003f:0041  MOV SI,word ptr ES:[BX + 0x6]
  003f:0045  LEA DI,[BX + SI + 0x8]
  003f:0048  MOV AL,0x2e
  003f:004a  CLD
  003f:004b  MOV DX,CX
  003f:004d  JCXZ 0x003f:0055
  003f:004f  SCASB.REPNE ES:DI
  003f:0051  JNZ 0x003f:004b
  003f:0053  SUB DX,CX
  003f:0055  DEC DX
  003f:0056  MOV word ptr [BP + -0x6],DX
  003f:0059  CMP DX,-0x1
  003f:005c  JZ 0x003f:0065
  003f:005e  LES BX,[BP + -0x4]
  003f:0061  MOV word ptr ES:[BX + 0x2],DX
  003f:0065  LES BX,[BP + -0x4]
  003f:0068  MOV AX,word ptr ES:[BX + 0x2]
  003f:006c  OR AX,AX
  003f:006e  JZ 0x003f:00d3
  003f:0070  MOV SI,word ptr ES:[BX + 0x6]
  003f:0074  MOV CL,byte ptr ES:[BX + SI + 0x8]
  003f:0078  CMP CL,0x41
  003f:007b  JC 0x003f:00d3
  003f:007d  CMP CL,0x7a
  003f:0080  JA 0x003f:00d3
  003f:0082  MOV CX,0x6
  003f:0085  ADD AX,CX
  003f:0087  LES SI,[BP + 0x8]
  003f:008a  MOV word ptr ES:[SI + 0x12],AX
  003f:008e  LEA DI,[SI + 0xaa]
  003f:0092  MOV SI,0x0
  003f:0095  CLD
  003f:0096  MOVSB.REP ES:DI,SI
  003f:0098  LES BX,[BP + -0x4]
  003f:009b  MOV CX,word ptr ES:[BX + 0x2]
  003f:009f  MOV SI,word ptr ES:[BX + 0x6]
  003f:00a3  LEA SI,[BX + SI + 0x8]
  003f:00a6  PUSH ES
  003f:00a7  LES BX,[BP + 0x8]
  003f:00aa  LEA DI,[BX + 0xb0]
  003f:00ae  PUSH DS
  003f:00af  MOV DS,word ptr [BP + -0x8]
  003f:00b2  CLD
  003f:00b3  MOVSB.REP ES:DI,SI
  003f:00b5  POP DS
  003f:00b6  POP CX
  003f:00b7  LES BX,[BP + 0x8]
  003f:00ba  MOV SI,word ptr ES:[BX + 0x12]
  003f:00be  LEA DI,[BX + SI + 0xaa]
  003f:00c2  MOV SI,0x6
  003f:00c5  MOV CX,0x5
  003f:00c8  CLD
  003f:00c9  MOVSB.REP ES:DI,SI
  003f:00cb  LES BX,[BP + 0x8]
  003f:00ce  ADD word ptr ES:[BX + 0x12],0x5
  003f:00d3  MOV AX,0x2
  003f:00d6  MOV SP,BP
  003f:00d8  POP BP
  003f:00d9  POP DS
  003f:00da  RETF 0x8

DEGRPU_11_APR_84_00dd:
  003f:00dd  PUSH DS
  003f:00de  MOV DS,word ptr CS:[0x0]
  003f:00e3  PUSH BP
  003f:00e4  MOV BP,SP
  003f:00e6  SUB SP,0xa
  003f:00e9  LES BX,[BP + 0xa]
  003f:00ec  PUSH ES
  003f:00ed  PUSH BX
  003f:00ee  CALLF 0x01be:0002
  003f:00f3  LES BX,[BP + 0xa]
  003f:00f6  PUSH ES
  003f:00f7  PUSH BX
  003f:00f8  LEA AX,[BP + -0x4]
  003f:00fb  PUSH SS
  003f:00fc  PUSH AX
  003f:00fd  CALLF 0x01bc:0002
  003f:0102  MOV word ptr [BP + -0xa],AX
  003f:0105  CMP word ptr [BP + -0xa],0x2
  003f:0109  JNZ 0x003f:0186
  003f:010b  LES BX,[BP + -0x4]
  003f:010e  LES BX,ES:[BX]
  003f:0111  PUSH ES
  003f:0112  PUSH BX
  003f:0113  MOV AX,0x0
  003f:0116  MOV DX,AX
  003f:0118  PUSH DX
  003f:0119  PUSH AX
  003f:011a  MOV AL,0xff
  003f:011c  PUSH AX
  003f:011d  PUSH AX
  003f:011e  CALLF 0x0130:0002
  003f:0123  MOV word ptr [BP + -0x8],BX
  003f:0126  MOV word ptr [BP + -0x6],ES
  003f:0129  LES AX,[BP + -0x8]
  003f:012c  MOV DI,ES
  003f:012e  OR DI,AX
  003f:0130  JZ 0x003f:00f3
  003f:0132  MOV BX,AX
  003f:0134  MOV CL,byte ptr ES:[BX + 0x3]
  003f:0138  CMP CL,0x1
  003f:013b  JZ 0x003f:014c
  003f:013d  CMP CL,0x3
  003f:0140  JZ 0x003f:014c
  003f:0142  CMP CL,0x2
  003f:0145  JZ 0x003f:014c
  003f:0147  CMP CL,0x7
  003f:014a  JNZ 0x003f:0177
  003f:014c  LES BX,[BP + -0x8]
  003f:014f  PUSH ES
  003f:0150  PUSH BX
  003f:0151  MOV AX,0x0
  003f:0154  PUSH AX
  003f:0155  CALLF 0x0192:0002
  003f:015a  LES BX,[BP + -0x8]
  003f:015d  MOV word ptr ES:[BX + 0x7],AX
  003f:0161  MOV AX,word ptr [BP + 0x8]
  003f:0164  OR AX,AX
  003f:0166  JZ 0x003f:0177
  003f:0168  PUSH ES
  003f:0169  PUSH BX
  003f:016a  PUSH AX
  003f:016b  CALLF 0x0192:0002
  003f:0170  LES BX,[BP + -0x8]
  003f:0173  MOV word ptr ES:[BX + 0x7],AX
  003f:0177  LES BX,[BP + -0x4]
  003f:017a  LES BX,ES:[BX]
  003f:017d  PUSH ES
  003f:017e  PUSH BX
  003f:017f  LES BX,[BP + -0x8]
  003f:0182  PUSH ES
  003f:0183  PUSH BX
  003f:0184  JMP 0x003f:011a
  003f:0186  MOV SP,BP
  003f:0188  POP BP
  003f:0189  POP DS
  003f:018a  RETF 0x6

DEGRPU_11_APR_84_034a:
  003f:034a  PUSH DS
  003f:034b  MOV DS,word ptr CS:[0x0]
  003f:0350  PUSH BP
  003f:0351  MOV BP,SP
  003f:0353  SUB SP,0x6
  003f:0356  LES BX,[BP + 0xc]
  003f:0359  PUSH ES
  003f:035a  PUSH BX
  003f:035b  MOV AL,0x0
  003f:035d  PUSH AX
  003f:035e  CALLF 0x006d:043f
  003f:0363  LES BX,[BP + 0xc]
  003f:0366  PUSH ES
  003f:0367  PUSH BX
  003f:0368  MOV AX,0x0
  003f:036b  MOV DX,AX
  003f:036d  PUSH DX
  003f:036e  PUSH AX
  003f:036f  LES BX,[BP + 0x8]
  003f:0372  LES BX,ES:[BX + 0x56]
  003f:0376  PUSH ES
  003f:0377  PUSH BX
  003f:0378  MOV AL,0x0
  003f:037a  PUSH AX
  003f:037b  CALLF 0x0106:0002
  003f:0380  LES BX,[BP + 0x8]
  003f:0383  LES BX,ES:[BX + 0x4a]
  003f:0387  MOV word ptr [BP + -0x4],BX
  003f:038a  MOV word ptr [BP + -0x2],ES
  003f:038d  LES BX,[BP + 0xc]
  003f:0390  PUSH ES
  003f:0391  PUSH BX
  003f:0392  MOV AL,0x1
  003f:0394  PUSH AX
  003f:0395  MOV AX,0x7ffe
  003f:0398  PUSH AX
  003f:0399  LES BX,[BP + -0x4]
  003f:039c  PUSH word ptr ES:[BX + 0x8]
  003f:03a0  LES BX,ES:[BX]
  003f:03a3  PUSH ES
  003f:03a4  PUSH BX
  003f:03a5  CALLF 0x0045:05c3
  003f:03aa  MOV SP,BP
  003f:03ac  POP BP
  003f:03ad  POP DS
  003f:03ae  RETF 0x8

DEGRPU_11_APR_84_03b1:
  003f:03b1  PUSH DS
  003f:03b2  MOV DS,word ptr CS:[0x0]
  003f:03b7  PUSH BP
  003f:03b8  MOV BP,SP
  003f:03ba  SUB SP,0x6
  003f:03bd  LES BX,[BP + 0x8]
  003f:03c0  LES BX,ES:[BX + 0x4a]
  003f:03c4  MOV word ptr [BP + -0x4],BX
  003f:03c7  MOV word ptr [BP + -0x2],ES
  003f:03ca  LES BX,[BP + 0xc]
  003f:03cd  PUSH ES
  003f:03ce  PUSH BX
  003f:03cf  MOV AL,0x1
  003f:03d1  PUSH AX
  003f:03d2  MOV AX,0x7ffe
  003f:03d5  PUSH AX
  003f:03d6  LES BX,[BP + -0x4]
  003f:03d9  PUSH word ptr ES:[BX + 0x8]
  003f:03dd  LES BX,ES:[BX]
  003f:03e0  PUSH ES
  003f:03e1  PUSH BX
  003f:03e2  CALLF 0x0045:04af
  003f:03e7  MOV word ptr [BP + -0x6],AX
  003f:03ea  CMP AX,0x2
  003f:03ed  JL 0x003f:0420
  003f:03ef  LES BX,[BP + 0xc]
  003f:03f2  PUSH ES
  003f:03f3  PUSH BX
  003f:03f4  LES BX,[BP + 0x8]
  003f:03f7  LEA AX,[BX + 0x56]
  003f:03fa  PUSH ES
  003f:03fb  PUSH AX
  003f:03fc  MOV AX,0x1
  003f:03ff  PUSH AX
  003f:0400  MOV AX,0x4000
  003f:0403  PUSH AX
  003f:0404  MOV AX,0x7ffe
  003f:0407  PUSH AX
  003f:0408  CALLF 0x0110:0002
  003f:040d  MOV word ptr [BP + -0x6],AX
  003f:0410  LES BX,[BP + 0xc]
  003f:0413  PUSH ES
  003f:0414  PUSH BX
  003f:0415  MOV AL,0x0
  003f:0417  PUSH AX
  003f:0418  MOV AL,0x1
  003f:041a  PUSH AX
  003f:041b  CALLF 0x006d:03e0
  003f:0420  MOV AX,word ptr [BP + -0x6]
  003f:0423  MOV SP,BP
  003f:0425  POP BP
  003f:0426  POP DS
  003f:0427  RETF 0x8

DEGRPU_11_APR_84_042a:
  003f:042a  PUSH DS
  003f:042b  MOV DS,word ptr CS:[0x0]
  003f:0430  PUSH BP
  003f:0431  MOV BP,SP
  003f:0433  SUB SP,0x12
  003f:0436  MOV word ptr [BP + -0x12],0x2
  003f:043b  LES BX,[BP + 0xa]
  003f:043e  LES AX,ES:[BX + 0x46]
  003f:0442  MOV word ptr [BP + -0x4],AX
  003f:0445  MOV word ptr [BP + -0x2],ES
  003f:0448  PUSH ES
  003f:0449  PUSH AX
  003f:044a  CALLF 0x01be:0002
  003f:044f  LES BX,[BP + -0x4]
  003f:0452  MOV AX,word ptr ES:[BX + 0x8]
  003f:0456  OR AX,AX
  003f:0458  JNZ 0x003f:045d
  003f:045a  JMP 0x003f:0507
  003f:045d  LEA CX,[BP + -0xc]
  003f:0460  PUSH SS
  003f:0461  PUSH CX
  003f:0462  SHL AX,0x1
  003f:0464  SHL AX,0x1
  003f:0466  MOV DX,0x0
  003f:0469  PUSH DX
  003f:046a  PUSH AX
  003f:046b  MOV AX,0x0
  003f:046e  PUSH AX
  003f:046f  CALLF 0x01fa:0087
  003f:0474  MOV word ptr [BP + -0x12],AX
  003f:0477  CMP AX,-0x1
  003f:047a  JG 0x003f:0482
  003f:047c  MOV AX,0xfe87
  003f:047f  JMP 0x003f:050a
  003f:0482  LES BX,[BP + -0x4]
  003f:0485  PUSH ES
  003f:0486  PUSH BX
  003f:0487  LEA AX,[BP + -0x8]
  003f:048a  PUSH SS
  003f:048b  PUSH AX
  003f:048c  CALLF 0x01bc:0002
  003f:0491  MOV word ptr [BP + -0x12],AX
  003f:0494  MOV word ptr [BP + -0xe],0x0
  003f:0499  CMP word ptr [BP + -0x12],0x2
  003f:049d  JNZ 0x003f:04da
  003f:049f  LES BX,[BP + -0x4]
  003f:04a2  MOV AX,word ptr [BP + -0xe]
  003f:04a5  CMP word ptr ES:[BX + 0x8],AX
  003f:04a9  JBE 0x003f:04da
  003f:04ab  SHL AX,0x1
  003f:04ad  SHL AX,0x1
  003f:04af  LES SI,[BP + -0x8]
  003f:04b2  LES CX,ES:[SI]
  003f:04b5  MOV SI,AX
  003f:04b7  PUSH ES
  003f:04b8  LES BX,[BP + -0xc]
  003f:04bb  MOV word ptr ES:[BX + SI],CX
  003f:04be  POP DX
  003f:04bf  MOV word ptr ES:[BX + SI + 0x2],DX
  003f:04c3  INC word ptr [BP + -0xe]
  003f:04c6  LES BX,[BP + -0x4]
  003f:04c9  PUSH ES
  003f:04ca  PUSH BX
  003f:04cb  LEA AX,[BP + -0x8]
  003f:04ce  PUSH SS
  003f:04cf  PUSH AX
  003f:04d0  CALLF 0x01bc:0002
  003f:04d5  MOV word ptr [BP + -0x12],AX
  003f:04d8  JMP 0x003f:0499
  003f:04da  LES BX,[BP + 0xe]
  003f:04dd  PUSH ES
  003f:04de  PUSH BX
  003f:04df  PUSH word ptr [BP + 0x8]
  003f:04e2  MOV AX,0x7ffe
  003f:04e5  PUSH AX
  003f:04e6  LES BX,[BP + -0x4]
  003f:04e9  PUSH word ptr ES:[BX + 0x8]
  003f:04ed  LES BX,[BP + -0xc]
  003f:04f0  PUSH ES
  003f:04f1  PUSH BX
  003f:04f2  CALLF 0x0045:05c3
  003f:04f7  MOV word ptr [BP + -0x12],AX
  003f:04fa  LES BX,[BP + -0xc]
  003f:04fd  PUSH ES
  003f:04fe  PUSH BX
  003f:04ff  CALLF 0x01fa:0090
  003f:0504  MOV word ptr [BP + -0x10],AX
  003f:0507  MOV AX,word ptr [BP + -0x12]
  003f:050a  MOV SP,BP
  003f:050c  POP BP
  003f:050d  POP DS
  003f:050e  RETF 0xa

DEGRPU_11_APR_84_0511:
  003f:0511  PUSH DS
  003f:0512  MOV DS,word ptr CS:[0x0]
  003f:0517  PUSH BP
  003f:0518  MOV BP,SP
  003f:051a  SUB SP,0x14
  003f:051d  MOV word ptr [BP + -0x14],0x2
  003f:0522  LES BX,[BP + 0xe]
  003f:0525  LES BX,ES:[BX + 0x46]
  003f:0529  MOV word ptr [BP + -0x6],BX
  003f:052c  MOV word ptr [BP + -0x4],ES
  003f:052f  MOV AX,word ptr ES:[BX + 0x8]
  003f:0533  MOV CX,word ptr [BP + 0x8]
  003f:0536  CMP AX,CX
  003f:0538  JA 0x003f:053d
  003f:053a  JMP 0x003f:0604
  003f:053d  SUB AX,CX
  003f:053f  MOV word ptr [BP + -0x2],AX
  003f:0542  LEA CX,[BP + -0xe]
  003f:0545  PUSH SS
  003f:0546  PUSH CX
  003f:0547  SHL AX,0x1
  003f:0549  SHL AX,0x1
  003f:054b  MOV DX,0x0
  003f:054e  PUSH DX
  003f:054f  PUSH AX
  003f:0550  MOV AX,0x0
  003f:0553  PUSH AX
  003f:0554  CALLF 0x01fa:0087
  003f:0559  MOV word ptr [BP + -0x14],AX
  003f:055c  CMP AX,-0x1
  003f:055f  JG 0x003f:0567
  003f:0561  MOV AX,0xfe87
  003f:0564  JMP 0x003f:0607
  003f:0567  LES BX,[BP + -0x6]
  003f:056a  PUSH ES
  003f:056b  PUSH BX
  003f:056c  PUSH word ptr [BP + 0x8]
  003f:056f  CALLF 0x01c0:0002
  003f:0574  MOV word ptr [BP + -0x14],AX
  003f:0577  LES BX,[BP + -0x6]
  003f:057a  PUSH ES
  003f:057b  PUSH BX
  003f:057c  LEA AX,[BP + -0xa]
  003f:057f  PUSH SS
  003f:0580  PUSH AX
  003f:0581  CALLF 0x01bc:0002
  003f:0586  MOV word ptr [BP + -0x14],AX
  003f:0589  MOV word ptr [BP + -0x10],0x0
  003f:058e  CMP word ptr [BP + -0x14],0x2
  003f:0592  JNZ 0x003f:05cb
  003f:0594  MOV AX,word ptr [BP + -0x10]
  003f:0597  CMP word ptr [BP + -0x2],AX
  003f:059a  JBE 0x003f:05cb
  003f:059c  SHL AX,0x1
  003f:059e  SHL AX,0x1
  003f:05a0  LES BX,[BP + -0xa]
  003f:05a3  LES CX,ES:[BX]
  003f:05a6  MOV SI,AX
  003f:05a8  PUSH ES
  003f:05a9  LES BX,[BP + -0xe]
  003f:05ac  MOV word ptr ES:[BX + SI],CX
  003f:05af  POP DX
  003f:05b0  MOV word ptr ES:[BX + SI + 0x2],DX
  003f:05b4  INC word ptr [BP + -0x10]
  003f:05b7  LES BX,[BP + -0x6]
  003f:05ba  PUSH ES
  003f:05bb  PUSH BX
  003f:05bc  LEA AX,[BP + -0xa]
  003f:05bf  PUSH SS
  003f:05c0  PUSH AX
  003f:05c1  CALLF 0x01bc:0002
  003f:05c6  MOV word ptr [BP + -0x14],AX
  003f:05c9  JMP 0x003f:058e
  003f:05cb  LES BX,[BP + -0xe]
  003f:05ce  PUSH ES
  003f:05cf  PUSH BX
  003f:05d0  PUSH word ptr [BP + -0x2]
  003f:05d3  PUSH word ptr [BP + 0xc]
  003f:05d6  CALLF 0x0174:0060
  003f:05db  LES BX,[BP + 0x12]
  003f:05de  PUSH ES
  003f:05df  PUSH BX
  003f:05e0  PUSH word ptr [BP + 0xa]
  003f:05e3  MOV AX,0x7ffe
  003f:05e6  PUSH AX
  003f:05e7  PUSH word ptr [BP + -0x2]
  003f:05ea  LES BX,[BP + -0xe]
  003f:05ed  PUSH ES
  003f:05ee  PUSH BX
  003f:05ef  CALLF 0x0045:04af
  003f:05f4  MOV word ptr [BP + -0x14],AX
  003f:05f7  LES BX,[BP + -0xe]
  003f:05fa  PUSH ES
  003f:05fb  PUSH BX
  003f:05fc  CALLF 0x01fa:0090
  003f:0601  MOV word ptr [BP + -0x12],AX
  003f:0604  MOV AX,word ptr [BP + -0x14]
  003f:0607  MOV SP,BP
  003f:0609  POP BP
  003f:060a  POP DS
  003f:060b  RETF 0xe

DEGRPU_11_APR_84_060e:
  003f:060e  PUSH DS
  003f:060f  MOV DS,word ptr CS:[0x0]
  003f:0614  PUSH BP
  003f:0615  MOV BP,SP
  003f:0617  LES BX,[BP + 0x10]
  003f:061a  PUSH ES
  003f:061b  PUSH BX
  003f:061c  LES BX,[BP + 0xc]
  003f:061f  PUSH ES
  003f:0620  PUSH BX
  003f:0621  PUSH word ptr [BP + 0xa]
  003f:0624  PUSH word ptr [BP + 0x8]
  003f:0627  MOV AX,0x0
  003f:062a  PUSH AX
  003f:062b  CALLF 0x003f:0511
  003f:0630  POP BP
  003f:0631  POP DS
  003f:0632  RETF 0xc

DEGRPU_11_APR_84_0635:
  003f:0635  PUSH DS
  003f:0636  MOV DS,word ptr CS:[0x0]
  003f:063b  PUSH BP
  003f:063c  MOV BP,SP
  003f:063e  SUB SP,0x16
  003f:0641  LES BX,[BP + 0x10]
  003f:0644  LES BX,ES:[BX + 0x2]
  003f:0648  MOV word ptr [BP + -0x8],BX
  003f:064b  MOV word ptr [BP + -0x6],ES
  003f:064e  MOV AX,word ptr ES:[BX + 0x5c]
  003f:0652  MOV word ptr [BP + -0x12],AX
  003f:0655  MOV AX,word ptr ES:[BX + 0x5a]
  003f:0659  MOV word ptr [BP + -0x14],AX
  003f:065c  LES BX,[BP + 0x8]
  003f:065f  MOV word ptr ES:[BX],0x7fff
  003f:0664  LES BX,[BP + 0xc]
  003f:0667  PUSH ES
  003f:0668  PUSH BX
  003f:0669  CALLF 0x01be:0002
  003f:066e  LES BX,[BP + 0xc]
  003f:0671  PUSH ES
  003f:0672  PUSH BX
  003f:0673  LEA AX,[BP + -0xc]
  003f:0676  PUSH SS
  003f:0677  PUSH AX
  003f:0678  CALLF 0x01bc:0002
  003f:067d  MOV word ptr [BP + -0x16],AX
  003f:0680  CMP AX,-0x1
  003f:0683  JLE 0x003f:068e
  003f:0685  CMP word ptr [BP + -0x16],0x3
  003f:0689  JNZ 0x003f:0691
  003f:068b  MOV AX,0x2
  003f:068e  JMP 0x003f:07cf
  003f:0691  LES BX,[BP + -0xc]
  003f:0694  LES BX,ES:[BX]
  003f:0697  MOV word ptr [BP + -0x4],BX
  003f:069a  MOV word ptr [BP + -0x2],ES
  003f:069d  MOV AX,word ptr ES:[BX + 0x8]
  003f:06a1  MOV CX,word ptr [BP + -0x12]
  003f:06a4  CMP AX,CX
  003f:06a6  JA 0x003f:06c7
  003f:06a8  MOV DX,word ptr ES:[BX + 0xa]
  003f:06ac  MOV AX,word ptr [BP + -0x14]
  003f:06af  CMP DX,AX
  003f:06b1  JA 0x003f:06c7
  003f:06b3  MOV SI,word ptr ES:[BX + 0x8]
  003f:06b7  MOV DI,word ptr ES:[BX + 0xe]
  003f:06bb  ADD SI,DI
  003f:06bd  CMP SI,CX
  003f:06bf  JA 0x003f:06c7
  003f:06c1  ADD DX,word ptr ES:[BX + 0xc]
  003f:06c5  CMP DX,AX
  003f:06c7  JBE 0x003f:06cc
  003f:06c9  JMP 0x003f:07cc
  003f:06cc  LES BX,[BP + 0x8]
  003f:06cf  CMP word ptr ES:[BX],0x7fff
  003f:06d4  JNZ 0x003f:0708
  003f:06d6  PUSH ES
  003f:06d7  LES SI,[BP + -0x4]
  003f:06da  MOV AX,word ptr ES:[SI + 0x8]
  003f:06de  POP ES
  003f:06df  MOV word ptr ES:[BX],AX
  003f:06e2  PUSH ES
  003f:06e3  LES SI,[BP + -0x4]
  003f:06e6  MOV AX,word ptr ES:[SI + 0xa]
  003f:06ea  POP ES
  003f:06eb  MOV word ptr ES:[BX + 0x2],AX
  003f:06ef  PUSH ES
  003f:06f0  LES SI,[BP + -0x4]
  003f:06f3  MOV AX,word ptr ES:[SI + 0xe]
  003f:06f7  POP ES
  003f:06f8  MOV word ptr ES:[BX + 0x6],AX
  003f:06fc  PUSH ES
  003f:06fd  LES SI,[BP + -0x4]
  003f:0700  MOV AX,word ptr ES:[SI + 0xc]
  003f:0704  POP ES
  003f:0705  JMP 0x003f:078a
  003f:0708  LES BX,[BP + 0x8]
  003f:070b  PUSH word ptr ES:[BX]
  003f:070e  LES BX,[BP + -0x4]
  003f:0711  PUSH word ptr ES:[BX + 0x8]
  003f:0715  CALLF 0x01e2:0240
  003f:071a  MOV word ptr [BP + -0xe],AX
  003f:071d  LES BX,[BP + 0x8]
  003f:0720  MOV AX,word ptr ES:[BX]
  003f:0723  ADD AX,word ptr ES:[BX + 0x6]
  003f:0727  PUSH AX
  003f:0728  LES BX,[BP + -0x4]
  003f:072b  MOV AX,word ptr ES:[BX + 0x8]
  003f:072f  ADD AX,word ptr ES:[BX + 0xe]
  003f:0733  PUSH AX
  003f:0734  CALLF 0x01e2:0259
  003f:0739  MOV word ptr [BP + -0x10],AX
  003f:073c  MOV CX,word ptr [BP + -0xe]
  003f:073f  LES BX,[BP + 0x8]
  003f:0742  MOV word ptr ES:[BX],CX
  003f:0745  SUB AX,CX
  003f:0747  MOV word ptr ES:[BX + 0x6],AX
  003f:074b  PUSH word ptr ES:[BX + 0x2]
  003f:074f  LES BX,[BP + -0x4]
  003f:0752  PUSH word ptr ES:[BX + 0xa]
  003f:0756  CALLF 0x01e2:0240
  003f:075b  MOV word ptr [BP + -0xe],AX
  003f:075e  LES BX,[BP + 0x8]
  003f:0761  MOV AX,word ptr ES:[BX + 0x2]
  003f:0765  ADD AX,word ptr ES:[BX + 0x4]
  003f:0769  PUSH AX
  003f:076a  LES BX,[BP + -0x4]
  003f:076d  MOV AX,word ptr ES:[BX + 0xa]
  003f:0771  ADD AX,word ptr ES:[BX + 0xc]
  003f:0775  PUSH AX
  003f:0776  CALLF 0x01e2:0259
  003f:077b  MOV word ptr [BP + -0x10],AX
  003f:077e  MOV CX,word ptr [BP + -0xe]
  003f:0781  LES BX,[BP + 0x8]
  003f:0784  MOV word ptr ES:[BX + 0x2],CX
  003f:0788  SUB AX,CX
  003f:078a  MOV word ptr ES:[BX + 0x4],AX
  003f:078e  LES BX,[BP + 0x8]
  003f:0791  MOV AX,word ptr ES:[BX]
  003f:0794  MOV CX,word ptr [BP + -0x12]
  003f:0797  CMP AX,CX
  003f:0799  JA 0x003f:07be
  003f:079b  MOV DX,word ptr ES:[BX + 0x2]
  003f:079f  MOV AX,word ptr [BP + -0x14]
  003f:07a2  CMP DX,AX
  003f:07a4  JA 0x003f:07be
  003f:07a6  MOV SI,word ptr ES:[BX]
  003f:07a9  MOV DI,word ptr ES:[BX + 0x6]
  003f:07ad  ADD SI,DI
  003f:07af  CMP SI,CX
  003f:07b1  JA 0x003f:07be
  003f:07b3  ADD DX,word ptr ES:[BX + 0x4]
  003f:07b7  CMP DX,AX
  003f:07b9  JA 0x003f:07be
  003f:07bb  JMP 0x003f:066e
  003f:07be  LES BX,[BP + 0x10]
  003f:07c1  PUSH ES
  003f:07c2  PUSH BX
  003f:07c3  MOV AX,0xfe65
  003f:07c6  PUSH AX
  003f:07c7  CALLF 0x0182:0002
  003f:07cc  MOV AX,0xfe65
  003f:07cf  MOV SP,BP
  003f:07d1  POP BP
  003f:07d2  POP DS
  003f:07d3  RETF 0xc

DEGRPU_11_APR_84_07d6:
  003f:07d6  PUSH DS
  003f:07d7  MOV DS,word ptr CS:[0x0]
  003f:07dc  PUSH BP
  003f:07dd  MOV BP,SP
  003f:07df  SUB SP,0xa
  003f:07e2  LES BX,[BP + 0x8]
  003f:07e5  PUSH ES
  003f:07e6  PUSH BX
  003f:07e7  CALLF 0x01be:0002
  003f:07ec  LES BX,[BP + 0x8]
  003f:07ef  PUSH ES
  003f:07f0  PUSH BX
  003f:07f1  LEA AX,[BP + -0x8]
  003f:07f4  PUSH SS
  003f:07f5  PUSH AX
  003f:07f6  CALLF 0x01bc:0002
  003f:07fb  MOV word ptr [BP + -0xa],AX
  003f:07fe  CMP AX,-0x1
  003f:0801  JLE 0x003f:0855
  003f:0803  CMP word ptr [BP + -0xa],0x3
  003f:0807  JNZ 0x003f:0817
  003f:0809  LES BX,[BP + 0x8]
  003f:080c  MOV word ptr ES:[BX + 0x8],0x0
  003f:0812  MOV AX,0x2
  003f:0815  JMP 0x003f:0855
  003f:0817  LES BX,[BP + 0xc]
  003f:081a  PUSH ES
  003f:081b  PUSH BX
  003f:081c  LES BX,[BP + -0x8]
  003f:081f  LES BX,ES:[BX]
  003f:0822  PUSH ES
  003f:0823  PUSH BX
  003f:0824  LEA AX,[BP + -0x4]
  003f:0827  PUSH SS
  003f:0828  PUSH AX
  003f:0829  CALLF 0x012a:0002
  003f:082e  MOV word ptr [BP + -0xa],AX
  003f:0831  CMP AX,-0x1
  003f:0834  JLE 0x003f:0855
  003f:0836  LES BX,[BP + 0xc]
  003f:0839  PUSH ES
  003f:083a  PUSH BX
  003f:083b  LES BX,[BP + -0x4]
  003f:083e  PUSH ES
  003f:083f  PUSH BX
  003f:0840  LES BX,[BP + -0x8]
  003f:0843  LES BX,ES:[BX]
  003f:0846  PUSH ES
  003f:0847  PUSH BX
  003f:0848  CALLF 0x0160:00cb
  003f:084d  MOV word ptr [BP + -0xa],AX
  003f:0850  CMP AX,-0x1
  003f:0853  JG 0x003f:07ec
  003f:0855  MOV SP,BP
  003f:0857  POP BP
  003f:0858  POP DS
  003f:0859  RETF 0x8

DEGRPU_11_APR_84_085c:
  003f:085c  PUSH DS
  003f:085d  MOV DS,word ptr CS:[0x0]
  003f:0862  PUSH BP
  003f:0863  MOV BP,SP
  003f:0865  SUB SP,0x24
  003f:0868  MOV AX,word ptr [BP + 0xe]
  003f:086b  OR AX,word ptr [BP + 0xc]
  003f:086e  JNZ 0x003f:087b
  003f:0870  MOV AX,word ptr [BP + 0xa]
  003f:0873  OR AX,word ptr [BP + 0x8]
  003f:0876  JNZ 0x003f:087b
  003f:0878  JMP 0x003f:0975
  003f:087b  MOV AX,word ptr [BP + 0xe]
  003f:087e  OR AX,word ptr [BP + 0xc]
  003f:0881  JNZ 0x003f:08af
  003f:0883  MOV AX,0x0
  003f:0886  MOV DX,AX
  003f:0888  MOV word ptr [BP + -0x14],AX
  003f:088b  MOV word ptr [BP + -0x12],DX
  003f:088e  MOV word ptr [BP + -0x18],AX
  003f:0891  MOV word ptr [BP + -0x16],DX
  003f:0894  MOV AX,word ptr [BP + 0xa]
  003f:0897  OR AX,word ptr [BP + 0x8]
  003f:089a  JNZ 0x003f:08c8
  003f:089c  MOV AX,0x0
  003f:089f  MOV DX,AX
  003f:08a1  MOV word ptr [BP + -0x1e],AX
  003f:08a4  MOV word ptr [BP + -0x1c],DX
  003f:08a7  MOV word ptr [BP + -0x22],AX
  003f:08aa  MOV word ptr [BP + -0x20],DX
  003f:08ad  JMP 0x003f:08de
  003f:08af  LES BX,[BP + 0xc]
  003f:08b2  PUSH ES
  003f:08b3  PUSH BX
  003f:08b4  MOV AX,0x0
  003f:08b7  PUSH AX
  003f:08b8  CALLF 0x01c0:0002
  003f:08bd  MOV word ptr [BP + -0x24],AX
  003f:08c0  CMP AX,-0x1
  003f:08c3  JG 0x003f:0894
  003f:08c5  JMP 0x003f:0978
  003f:08c8  LES BX,[BP + 0x8]
  003f:08cb  PUSH ES
  003f:08cc  PUSH BX
  003f:08cd  MOV AX,0x0
  003f:08d0  PUSH AX
  003f:08d1  CALLF 0x01c0:0002
  003f:08d6  MOV word ptr [BP + -0x24],AX
  003f:08d9  CMP AX,-0x1
  003f:08dc  JLE 0x003f:08c5
  003f:08de  LES BX,[BP + 0x10]
  003f:08e1  LEA AX,[BX + 0x9c]
  003f:08e5  MOV word ptr [BP + -0xc],AX
  003f:08e8  MOV word ptr [BP + -0xa],ES
  003f:08eb  PUSH ES
  003f:08ec  PUSH AX
  003f:08ed  LEA AX,[BP + -0x1a]
  003f:08f0  PUSH SS
  003f:08f1  PUSH AX
  003f:08f2  CALLF 0x01ca:0002
  003f:08f7  LES BX,[BP + -0xc]
  003f:08fa  PUSH ES
  003f:08fb  PUSH BX
  003f:08fc  PUSH word ptr [BP + -0x1a]
  003f:08ff  CALLF 0x01c0:0002
  003f:0904  MOV word ptr [BP + -0x24],AX
  003f:0907  LES AX,[BP + 0xc]
  003f:090a  MOV DI,ES
  003f:090c  OR DI,AX
  003f:090e  JZ 0x003f:0952
  003f:0910  PUSH ES
  003f:0911  PUSH AX
  003f:0912  LEA AX,[BP + -0x8]
  003f:0915  PUSH SS
  003f:0916  PUSH AX
  003f:0917  CALLF 0x01bc:0002
  003f:091c  MOV word ptr [BP + -0x24],AX
  003f:091f  CMP AX,-0x1
  003f:0922  JLE 0x003f:0978
  003f:0924  CMP word ptr [BP + -0x24],0x3
  003f:0928  JZ 0x003f:0975
  003f:092a  LES BX,[BP + -0x8]
  003f:092d  LES AX,ES:[BX]
  003f:0930  MOV word ptr [BP + -0x14],AX
  003f:0933  MOV word ptr [BP + -0x12],ES
  003f:0936  LES BX,[BP + 0x10]
  003f:0939  PUSH ES
  003f:093a  PUSH BX
  003f:093b  LES BX,[BP + -0x14]
  003f:093e  PUSH ES
  003f:093f  PUSH BX
  003f:0940  LEA AX,[BP + -0x18]
  003f:0943  PUSH SS
  003f:0944  PUSH AX
  003f:0945  CALLF 0x012a:0002
  003f:094a  MOV word ptr [BP + -0x24],AX
  003f:094d  CMP AX,-0x1
  003f:0950  JLE 0x003f:0978
  003f:0952  LES AX,[BP + 0x8]
  003f:0955  MOV DI,ES
  003f:0957  OR DI,AX
  003f:0959  JZ 0x003f:09a7
  003f:095b  PUSH ES
  003f:095c  PUSH AX
  003f:095d  LEA AX,[BP + -0x8]
  003f:0960  PUSH SS
  003f:0961  PUSH AX
  003f:0962  CALLF 0x01bc:0002
  003f:0967  MOV word ptr [BP + -0x24],AX
  003f:096a  CMP AX,-0x1
  003f:096d  JLE 0x003f:0978
  003f:096f  CMP word ptr [BP + -0x24],0x3
  003f:0973  JNZ 0x003f:097f
  003f:0975  MOV AX,0x2
  003f:0978  MOV SP,BP
  003f:097a  POP BP
  003f:097b  POP DS
  003f:097c  RETF 0xc
  003f:097f  LES BX,[BP + -0x8]
  003f:0982  LES AX,ES:[BX]
  003f:0985  MOV word ptr [BP + -0x1e],AX
  003f:0988  MOV word ptr [BP + -0x1c],ES
  003f:098b  LES BX,[BP + 0x10]
  003f:098e  PUSH ES
  003f:098f  PUSH BX
  003f:0990  LES BX,[BP + -0x1e]
  003f:0993  PUSH ES
  003f:0994  PUSH BX
  003f:0995  LEA AX,[BP + -0x22]
  003f:0998  PUSH SS
  003f:0999  PUSH AX
  003f:099a  CALLF 0x012a:0002
  003f:099f  MOV word ptr [BP + -0x24],AX
  003f:09a2  CMP AX,-0x1
  003f:09a5  JLE 0x003f:0978
  003f:09a7  LES BX,[BP + -0xc]
  003f:09aa  PUSH ES
  003f:09ab  PUSH BX
  003f:09ac  LEA AX,[BP + -0x10]
  003f:09af  PUSH SS
  003f:09b0  PUSH AX
  003f:09b1  CALLF 0x01c6:0002
  003f:09b6  MOV word ptr [BP + -0x24],AX
  003f:09b9  CMP AX,-0x1
  003f:09bc  JLE 0x003f:0978
  003f:09be  LES AX,[BP + -0x14]
  003f:09c1  PUSH ES
  003f:09c2  LES BX,[BP + -0x10]
  003f:09c5  MOV word ptr ES:[BX],AX
  003f:09c8  POP DX
  003f:09c9  MOV word ptr ES:[BX + 0x2],DX
  003f:09cd  PUSH ES
  003f:09ce  LES AX,[BP + -0x18]
  003f:09d1  PUSH ES
  003f:09d2  MOV ES,word ptr [BP + -0x26]
  003f:09d5  MOV word ptr ES:[BX + 0x4],AX
  003f:09d9  POP DX
  003f:09da  MOV word ptr ES:[BX + 0x6],DX
  003f:09de  LES AX,[BP + -0x1e]
  003f:09e1  PUSH ES
  003f:09e2  MOV ES,word ptr [BP + -0x26]
  003f:09e5  MOV word ptr ES:[BX + 0x8],AX
  003f:09e9  POP DX
  003f:09ea  MOV word ptr ES:[BX + 0xa],DX
  003f:09ee  LES AX,[BP + -0x22]
  003f:09f1  PUSH ES
  003f:09f2  MOV ES,word ptr [BP + -0x26]
  003f:09f5  MOV word ptr ES:[BX + 0xc],AX
  003f:09f9  POP DX
  003f:09fa  MOV word ptr ES:[BX + 0xe],DX
  003f:09fe  POP CX
  003f:09ff  JMP 0x003f:0907

DEGRPU_11_APR_84_0a02:
  003f:0a02  PUSH DS
  003f:0a03  MOV DS,word ptr CS:[0x0]
  003f:0a08  PUSH BP
  003f:0a09  MOV BP,SP
  003f:0a0b  SUB SP,0x1a
  003f:0a0e  MOV word ptr [BP + -0x1a],0x2
  003f:0a13  LES BX,[BP + 0xa]
  003f:0a16  LES AX,ES:[BX + 0x46]
  003f:0a1a  MOV word ptr [BP + -0x4],AX
  003f:0a1d  MOV word ptr [BP + -0x2],ES
  003f:0a20  LES BX,[BP + 0xa]
  003f:0a23  LES BX,ES:[BX + 0x4a]
  003f:0a27  MOV word ptr [BP + -0x8],BX
  003f:0a2a  MOV word ptr [BP + -0x6],ES
  003f:0a2d  PUSH ES
  003f:0a2e  LES SI,[BP + -0x4]
  003f:0a31  MOV AX,word ptr ES:[SI + 0x8]
  003f:0a35  POP ES
  003f:0a36  ADD AX,word ptr ES:[BX + 0x8]
  003f:0a3a  MOV word ptr ES:[BX + 0xc],AX
  003f:0a3e  CMP word ptr [BP + -0x1a],-0x1
  003f:0a42  JLE 0x003f:0a5d
  003f:0a44  LES BX,[BP + -0x8]
  003f:0a47  MOV AX,word ptr ES:[BX + 0xa]
  003f:0a4b  CMP AX,word ptr ES:[BX + 0xc]
  003f:0a4f  JNC 0x003f:0a5d
  003f:0a51  PUSH ES
  003f:0a52  PUSH BX
  003f:0a53  CALLF 0x01b0:0002
  003f:0a58  MOV word ptr [BP + -0x1a],AX
  003f:0a5b  JMP 0x003f:0a3e
  003f:0a5d  MOV AX,word ptr [BP + -0x1a]
  003f:0a60  CMP AX,-0x1
  003f:0a63  JG 0x003f:0a68
  003f:0a65  JMP 0x003f:0b43
  003f:0a68  LES BX,[BP + -0x4]
  003f:0a6b  PUSH ES
  003f:0a6c  PUSH BX
  003f:0a6d  CALLF 0x01be:0002
  003f:0a72  LES BX,[BP + -0x8]
  003f:0a75  PUSH ES
  003f:0a76  PUSH BX
  003f:0a77  CALLF 0x01be:0002
  003f:0a7c  LES BX,[BP + -0x8]
  003f:0a7f  LES AX,ES:[BX]
  003f:0a82  MOV word ptr [BP + -0x10],AX
  003f:0a85  MOV word ptr [BP + -0xe],ES
  003f:0a88  LES BX,[BP + -0x8]
  003f:0a8b  MOV AX,word ptr ES:[BX + 0x8]
  003f:0a8f  MOV word ptr [BP + -0x16],AX
  003f:0a92  MOV word ptr [BP + -0x18],AX
  003f:0a95  LES BX,[BP + -0x4]
  003f:0a98  PUSH ES
  003f:0a99  PUSH BX
  003f:0a9a  LEA AX,[BP + -0xc]
  003f:0a9d  PUSH SS
  003f:0a9e  PUSH AX
  003f:0a9f  CALLF 0x01bc:0002
  003f:0aa4  MOV word ptr [BP + -0x1a],AX
  003f:0aa7  MOV AX,word ptr [BP + -0x1a]
  003f:0aaa  CMP AX,-0x1
  003f:0aad  JLE 0x003f:0b10
  003f:0aaf  CMP AX,0x3
  003f:0ab2  JZ 0x003f:0b10
  003f:0ab4  LES BX,[BP + 0xe]
  003f:0ab7  PUSH ES
  003f:0ab8  PUSH BX
  003f:0ab9  LES BX,[BP + -0xc]
  003f:0abc  LES BX,ES:[BX]
  003f:0abf  PUSH ES
  003f:0ac0  PUSH BX
  003f:0ac1  LEA AX,[BP + -0x14]
  003f:0ac4  PUSH SS
  003f:0ac5  PUSH AX
  003f:0ac6  PUSH word ptr [BP + 0x8]
  003f:0ac9  CALLF 0x015c:02b0
  003f:0ace  MOV word ptr [BP + -0x1a],AX
  003f:0ad1  CMP AX,-0x1
  003f:0ad4  JLE 0x003f:0aa7
  003f:0ad6  LES AX,[BP + -0x14]
  003f:0ad9  PUSH ES
  003f:0ada  PUSH AX
  003f:0adb  MOV BX,AX
  003f:0add  PUSH word ptr ES:[BX + 0x6]
  003f:0ae1  CALLF 0x01e2:0002
  003f:0ae6  PUSH ES
  003f:0ae7  LES SI,[BP + 0xe]
  003f:0aea  MOV word ptr ES:[SI + 0x140],BX
  003f:0aef  POP DX
  003f:0af0  MOV word ptr ES:[SI + 0x142],DX
  003f:0af5  MOV SI,word ptr [BP + -0x18]
  003f:0af8  SHL SI,0x1
  003f:0afa  SHL SI,0x1
  003f:0afc  LES AX,[BP + -0x14]
  003f:0aff  PUSH ES
  003f:0b00  LES BX,[BP + -0x10]
  003f:0b03  MOV word ptr ES:[BX + SI],AX
  003f:0b06  POP DX
  003f:0b07  MOV word ptr ES:[BX + SI + 0x2],DX
  003f:0b0b  INC word ptr [BP + -0x18]
  003f:0b0e  JMP 0x003f:0a95
  003f:0b10  MOV AX,word ptr [BP + -0x18]
  003f:0b13  LES BX,[BP + -0x8]
  003f:0b16  MOV word ptr ES:[BX + 0x8],AX
  003f:0b1a  MOV AX,word ptr [BP + -0x1a]
  003f:0b1d  CMP AX,-0x1
  003f:0b20  JLE 0x003f:0b43
  003f:0b22  MOV SI,word ptr [BP + -0x16]
  003f:0b25  SHL SI,0x1
  003f:0b27  SHL SI,0x1
  003f:0b29  LES BX,[BP + -0x10]
  003f:0b2c  LEA AX,[BX + SI]
  003f:0b2e  PUSH ES
  003f:0b2f  PUSH AX
  003f:0b30  LES BX,[BP + -0x4]
  003f:0b33  PUSH word ptr ES:[BX + 0x8]
  003f:0b37  MOV AX,0x4000
  003f:0b3a  PUSH AX
  003f:0b3b  CALLF 0x0174:0060
  003f:0b40  MOV AX,0x2
  003f:0b43  MOV SP,BP
  003f:0b45  POP BP
  003f:0b46  POP DS
  003f:0b47  RETF 0xa
