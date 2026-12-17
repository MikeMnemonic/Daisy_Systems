
DEHK03_29_MAY_84_0002:
  017a:0002  PUSH DS
  017a:0003  MOV DS,word ptr CS:[0x0]
  017a:0008  PUSH BP
  017a:0009  MOV BP,SP
  017a:000b  SUB SP,0x16
  017a:000e  LES BX,[BP + 0x8]
  017a:0011  LES AX,ES:[BX + 0x2]
  017a:0015  MOV word ptr [BP + -0x8],AX
  017a:0018  MOV word ptr [BP + -0x6],ES
  017a:001b  LES BX,[BP + 0x8]
  017a:001e  LES AX,ES:[BX + 0x1a]
  017a:0022  MOV word ptr [BP + -0x4],AX
  017a:0025  MOV word ptr [BP + -0x2],ES
  017a:0028  LES BX,[BP + 0x8]
  017a:002b  LES BX,ES:[BX + 0x6]
  017a:002f  MOV word ptr [BP + -0xc],BX
  017a:0032  MOV word ptr [BP + -0xa],ES
  017a:0035  MOV AX,word ptr [BP + -0xc]
  017a:0038  MOV CX,0x12
  017a:003b  ADD AX,CX
  017a:003d  MOV DX,word ptr [BP + -0xa]
  017a:0040  MOV word ptr [BP + -0x10],AX
  017a:0043  MOV word ptr [BP + -0xe],DX
  017a:0046  MOV SI,AX
  017a:0048  MOV AL,0x1
  017a:004a  MOV DX,ES
  017a:004c  MOV byte ptr ES:[SI],AL
  017a:004f  MOV BX,0x16
  017a:0052  MOV DI,SI
  017a:0054  MOV word ptr ES:[DI + 0x1],BX
  017a:0058  XCHG SI,BX
  017a:005a  MOV byte ptr ES:[BX + 0x3],AL
  017a:005e  MOV AL,0x0
  017a:0060  MOV byte ptr ES:[BX + 0x4],AL
  017a:0064  MOV byte ptr ES:[BX + 0x9],AL
  017a:0068  MOV AL,0x2
  017a:006a  MOV byte ptr ES:[BX + 0xe],AL
  017a:006e  MOV word ptr ES:[BX + 0xf],0x8
  017a:0074  MOV AX,0x0
  017a:0077  MOV word ptr ES:[BX + 0xa],AX
  017a:007b  MOV word ptr ES:[BX + 0xc],AX
  017a:007f  MOV AX,0x96
  017a:0082  MOV word ptr ES:[BX + 0x13],AX
  017a:0086  MOV AX,0xe7
  017a:0089  MOV word ptr ES:[BX + 0x11],AX
  017a:008d  LES BX,[BP + -0xc]
  017a:0090  MOV byte ptr ES:[BX],0x4
  017a:0094  MOV word ptr ES:[BX + 0x1],CX
  017a:0098  MOV AX,0x0
  017a:009b  MOV word ptr ES:[BX + 0x3],AX
  017a:009f  MOV byte ptr ES:[BX + 0x5],0x3
  017a:00a4  ADD SI,CX
  017a:00a6  MOV word ptr ES:[BX + 0x6],SI
  017a:00aa  MOV word ptr ES:[BX + 0x8],AX
  017a:00ae  MOV word ptr ES:[BX + 0xa],AX
  017a:00b2  MOV word ptr ES:[BX + 0xc],0x96
  017a:00b8  MOV word ptr ES:[BX + 0xe],0xe7
  017a:00be  MOV word ptr ES:[BX + 0x10],AX
  017a:00c2  LES BX,[BP + -0x4]
  017a:00c5  MOV AL,byte ptr ES:[BX + 0x27]
  017a:00c9  MOV byte ptr [BP + -0x15],AL
  017a:00cc  MOV DX,ES
  017a:00ce  MOV word ptr ES:[DI + 0x5],0x3ffe
  017a:00d4  OR AL,AL
  017a:00d6  JNZ 0x017a:00e3
  017a:00d8  MOV BX,DI
  017a:00da  MOV word ptr ES:[BX + 0x5],0x4000
  017a:00e0  JMP 0x017a:01a8
  017a:00e3  MOV AL,0x0
  017a:00e5  MOV byte ptr [BP + -0x13],AL
  017a:00e8  MOV byte ptr [BP + -0x14],AL
  017a:00eb  CMP byte ptr [BP + -0x14],0x0
  017a:00ef  JNZ 0x017a:0111
  017a:00f1  MOV AL,byte ptr [BP + -0x13]
  017a:00f4  CMP AL,0xf
  017a:00f6  JNC 0x017a:0111
  017a:00f8  MOV CL,0x8
  017a:00fa  MUL CL
  017a:00fc  MOV BX,AX
  017a:00fe  MOV AL,byte ptr [BX + 0x0]
  017a:0101  CMP AL,byte ptr [BP + -0x15]
  017a:0104  JNZ 0x017a:010c
  017a:0106  MOV byte ptr [BP + -0x14],0xff
  017a:010a  JMP 0x017a:00eb
  017a:010c  INC byte ptr [BP + -0x13]
  017a:010f  JMP 0x017a:00eb
  017a:0111  CMP byte ptr [BP + -0x14],0xff
  017a:0115  JZ 0x017a:011a
  017a:0117  JMP 0x017a:01a4
  017a:011a  MOV AL,byte ptr [BP + -0x13]
  017a:011d  MOV CL,0x8
  017a:011f  MUL CL
  017a:0121  MOV BX,AX
  017a:0123  MOV DL,byte ptr [BX + 0x3]
  017a:0126  CMP DL,0x2
  017a:0129  JA 0x017a:01a4
  017a:012b  MOV DH,0x0
  017a:012d  SHL DX,0x1
  017a:012f  MOV BX,DX
  017a:0131  JMP word ptr CS:[BX + 0x136]
  017a:013c  MOV AL,byte ptr [BP + -0x13]
  017a:013f  MOV CL,0x8
  017a:0141  MUL CL
  017a:0143  MOV BX,AX
  017a:0145  MOV CX,word ptr [BX + 0x6]
  017a:0148  LES SI,[BP + -0x10]
  017a:014b  MOV word ptr ES:[SI + 0x13],CX
  017a:014f  MOV AX,word ptr [BX + 0x4]
  017a:0152  JMP 0x017a:0183
  017a:0154  LES BX,[BP + -0x8]
  017a:0157  MOV AX,word ptr ES:[BX + 0x5e]
  017a:015b  LES SI,[BP + -0x10]
  017a:015e  MOV word ptr ES:[SI + 0x13],AX
  017a:0162  PUSH ES
  017a:0163  LES BX,[BP + -0x8]
  017a:0166  MOV AX,word ptr ES:[BX + 0x60]
  017a:016a  JMP 0x017a:0182
  017a:016c  LES BX,[BP + -0x8]
  017a:016f  MOV AX,word ptr ES:[BX + 0x5a]
  017a:0173  LES SI,[BP + -0x10]
  017a:0176  MOV word ptr ES:[SI + 0x13],AX
  017a:017a  PUSH ES
  017a:017b  LES BX,[BP + -0x8]
  017a:017e  MOV AX,word ptr ES:[BX + 0x5c]
  017a:0182  POP ES
  017a:0183  MOV word ptr ES:[SI + 0x11],AX
  017a:0187  LES BX,[BP + -0x10]
  017a:018a  MOV AX,word ptr ES:[BX + 0x13]
  017a:018e  LES SI,[BP + -0xc]
  017a:0191  MOV word ptr ES:[SI + 0xc],AX
  017a:0195  PUSH ES
  017a:0196  LES BX,[BP + -0x10]
  017a:0199  MOV AX,word ptr ES:[BX + 0x11]
  017a:019d  POP ES
  017a:019e  MOV word ptr ES:[SI + 0xe],AX
  017a:01a2  JMP 0x017a:01a8
  017a:01a4  MOV byte ptr [BP + -0x15],0x44
  017a:01a8  MOV AX,0x2
  017a:01ab  MOV SP,BP
  017a:01ad  POP BP
  017a:01ae  POP DS
  017a:01af  RETF 0x4

DEHK03_29_MAY_84_0335:
  017a:0335  PUSH DS
  017a:0336  MOV DS,word ptr CS:[0x0]
  017a:033b  PUSH BP
  017a:033c  MOV BP,SP
  017a:033e  SUB SP,0x1a
  017a:0341  MOV word ptr [BP + -0x1a],0x2
  017a:0346  LES BX,[BP + 0x8]
  017a:0349  LES AX,ES:[BX + 0x2]
  017a:034d  MOV word ptr [BP + -0xc],AX
  017a:0350  MOV word ptr [BP + -0xa],ES
  017a:0353  LES BX,[BP + 0x8]
  017a:0356  LES AX,ES:[BX + 0x1a]
  017a:035a  MOV word ptr [BP + -0x4],AX
  017a:035d  MOV word ptr [BP + -0x2],ES
  017a:0360  MOV BX,AX
  017a:0362  MOV word ptr ES:[BX + 0x21],0x3
  017a:0368  MOV AX,0x200
  017a:036b  MOV word ptr ES:[BX + 0xf],AX
  017a:036f  MOV CX,0x0
  017a:0372  MOV word ptr ES:[BX + 0x1b],CX
  017a:0376  MOV word ptr ES:[BX + 0x1f],CX
  017a:037a  MOV word ptr ES:[BX + 0x17],CX
  017a:037e  MOV DX,0x1a
  017a:0381  MOV word ptr ES:[BX + 0x29],DX
  017a:0385  MOV word ptr ES:[BX + 0x2b],0x6
  017a:038b  MOV word ptr ES:[BX + 0x2d],0x8
  017a:0391  MOV word ptr ES:[BX + 0x33],CX
  017a:0395  MOV word ptr ES:[BX + 0x35],CX
  017a:0399  MOV word ptr ES:[BX + 0x37],CX
  017a:039d  MOV word ptr ES:[BX + 0x39],CX
  017a:03a1  MOV word ptr ES:[BX + 0x3b],CX
  017a:03a5  PUSH ES
  017a:03a6  LES SI,[BP + -0xc]
  017a:03a9  MOV DI,word ptr ES:[SI + 0x5a]
  017a:03ad  POP ES
  017a:03ae  MOV word ptr ES:[BX + 0x23],DI
  017a:03b2  PUSH ES
  017a:03b3  LES SI,[BP + -0xc]
  017a:03b6  MOV SI,word ptr ES:[SI + 0x5c]
  017a:03ba  POP ES
  017a:03bb  MOV word ptr ES:[BX + 0x25],SI
  017a:03bf  XCHG AX,DX
  017a:03c0  MUL word ptr ES:[BX + 0x19]
  017a:03c4  MOV word ptr [BP + -0x16],AX
  017a:03c7  MOV DX,0x0
  017a:03ca  MOV word ptr ES:[BX + 0x8],CX
  017a:03ce  MOV word ptr ES:[BX + 0xa],DX
  017a:03d2  ADD CX,0x1400
  017a:03d6  ADC DX,0x0
  017a:03d9  MOV SI,0x200
  017a:03dc  PUSH DX
  017a:03dd  XOR DX,DX
  017a:03df  DIV SI
  017a:03e1  INC AX
  017a:03e2  MUL SI
  017a:03e4  ADD AX,SI
  017a:03e6  MOV DX,0x0
  017a:03e9  ADD AX,CX
  017a:03eb  POP DI
  017a:03ec  ADC DX,DI
  017a:03ee  MOV word ptr ES:[BX + 0x8],AX
  017a:03f2  MOV word ptr ES:[BX + 0xa],DX
  017a:03f6  MOV AX,0x0
  017a:03f9  MOV DX,AX
  017a:03fb  LES SI,[BP + 0x8]
  017a:03fe  MOV word ptr ES:[SI + 0x140],AX
  017a:0403  MOV word ptr ES:[SI + 0x142],DX
  017a:0408  LES BX,[BP + -0x4]
  017a:040b  MOV AX,word ptr ES:[BX + 0x15]
  017a:040f  MOV CX,0x5
  017a:0412  MUL CX
  017a:0414  MOV word ptr [BP + -0x12],AX
  017a:0417  MOV CX,0x0
  017a:041a  MOV DX,CX
  017a:041c  LES SI,[BP + 0x8]
  017a:041f  MOV word ptr ES:[SI + 0x60],CX
  017a:0423  MOV word ptr ES:[SI + 0x62],DX
  017a:0427  LEA CX,[SI + 0x60]
  017a:042a  PUSH ES
  017a:042b  PUSH CX
  017a:042c  MOV DX,0x0
  017a:042f  PUSH DX
  017a:0430  PUSH AX
  017a:0431  MOV AX,0x0
  017a:0434  PUSH AX
  017a:0435  CALLF 0x01fa:0087
  017a:043a  CMP AX,-0x1
  017a:043d  JG 0x017a:0446
  017a:043f  MOV word ptr [BP + -0x1a],0xfe87
  017a:0444  JMP 0x017a:0457
  017a:0446  LES BX,[BP + 0x8]
  017a:0449  LES BX,ES:[BX + 0x60]
  017a:044d  MOV word ptr [BP + -0x8],BX
  017a:0450  MOV word ptr [BP + -0x6],ES
  017a:0453  MOV byte ptr ES:[BX],0x3
  017a:0457  MOV AX,0x0
  017a:045a  MOV DX,AX
  017a:045c  LES BX,[BP + 0x8]
  017a:045f  MOV word ptr ES:[BX + 0x74],AX
  017a:0463  MOV word ptr ES:[BX + 0x76],DX
  017a:0467  LES SI,[BP + -0x4]
  017a:046a  MOV AX,word ptr ES:[SI + 0x19]
  017a:046e  MOV CX,0x1a
  017a:0471  MUL CX
  017a:0473  MOV word ptr [BP + -0x16],AX
  017a:0476  CMP word ptr [BP + -0x1a],-0x1
  017a:047a  JLE 0x017a:049c
  017a:047c  LES BX,[BP + 0x8]
  017a:047f  LEA CX,[BX + 0x74]
  017a:0482  PUSH ES
  017a:0483  PUSH CX
  017a:0484  MOV DX,0x0
  017a:0487  PUSH DX
  017a:0488  PUSH AX
  017a:0489  MOV AX,0x0
  017a:048c  PUSH AX
  017a:048d  CALLF 0x01fa:0087
  017a:0492  CMP AX,-0x1
  017a:0495  JG 0x017a:049c
  017a:0497  MOV word ptr [BP + -0x1a],0xfeec
  017a:049c  MOV AX,0x0
  017a:049f  MOV DX,AX
  017a:04a1  LES BX,[BP + 0x8]
  017a:04a4  MOV word ptr ES:[BX + 0x88],AX
  017a:04a9  MOV word ptr ES:[BX + 0x8a],DX
  017a:04ae  LES SI,[BP + -0x4]
  017a:04b1  MOV AX,word ptr ES:[SI + 0x1d]
  017a:04b5  MOV CX,0x8
  017a:04b8  MUL CX
  017a:04ba  MOV word ptr [BP + -0x14],AX
  017a:04bd  CMP word ptr [BP + -0x1a],-0x1
  017a:04c1  JLE 0x017a:04e4
  017a:04c3  LES BX,[BP + 0x8]
  017a:04c6  LEA CX,[BX + 0x88]
  017a:04ca  PUSH ES
  017a:04cb  PUSH CX
  017a:04cc  MOV DX,0x0
  017a:04cf  PUSH DX
  017a:04d0  PUSH AX
  017a:04d1  MOV AX,0x0
  017a:04d4  PUSH AX
  017a:04d5  CALLF 0x01fa:0087
  017a:04da  CMP AX,-0x1
  017a:04dd  JG 0x017a:04e4
  017a:04df  MOV word ptr [BP + -0x1a],0xfe87
  017a:04e4  CMP word ptr [BP + -0x1a],-0x1
  017a:04e8  JLE 0x017a:04fe
  017a:04ea  LES BX,[BP + 0x8]
  017a:04ed  PUSH ES
  017a:04ee  PUSH BX
  017a:04ef  CALLF 0x017a:0536
  017a:04f4  LES BX,[BP + -0xc]
  017a:04f7  MOV byte ptr ES:[BX + 0x4],0xff
  017a:04fc  JMP 0x017a:052c
  017a:04fe  LES BX,[BP + 0x8]
  017a:0501  LES AX,ES:[BX + 0x74]
  017a:0505  MOV DI,ES
  017a:0507  OR DI,AX
  017a:0509  JZ 0x017a:0515
  017a:050b  PUSH ES
  017a:050c  PUSH AX
  017a:050d  CALLF 0x01fa:0090
  017a:0512  MOV word ptr [BP + -0x18],AX
  017a:0515  LES BX,[BP + 0x8]
  017a:0518  LES AX,ES:[BX + 0x60]
  017a:051c  MOV DI,ES
  017a:051e  OR DI,AX
  017a:0520  JZ 0x017a:052c
  017a:0522  PUSH ES
  017a:0523  PUSH AX
  017a:0524  CALLF 0x01fa:0090
  017a:0529  MOV word ptr [BP + -0x18],AX
  017a:052c  MOV AX,word ptr [BP + -0x1a]
  017a:052f  MOV SP,BP
  017a:0531  POP BP
  017a:0532  POP DS
  017a:0533  RETF 0x4

DEHK03_29_MAY_84_0536:
  017a:0536  PUSH DS
  017a:0537  MOV DS,word ptr CS:[0x0]
  017a:053c  PUSH BP
  017a:053d  MOV BP,SP
  017a:053f  SUB SP,0xc
  017a:0542  LES BX,[BP + 0x8]
  017a:0545  LES AX,ES:[BX + 0x1a]
  017a:0549  MOV word ptr [BP + -0x4],AX
  017a:054c  MOV word ptr [BP + -0x2],ES
  017a:054f  LES BX,[BP + 0x8]
  017a:0552  LEA AX,[BX + 0x74]
  017a:0555  MOV word ptr [BP + -0xc],AX
  017a:0558  MOV word ptr [BP + -0xa],ES
  017a:055b  MOV BX,AX
  017a:055d  MOV word ptr ES:[BX + 0x4],0xf
  017a:0563  MOV CX,0x1a
  017a:0566  MOV word ptr ES:[BX + 0x6],CX
  017a:056a  PUSH ES
  017a:056b  LES SI,[BP + -0x4]
  017a:056e  MOV DX,word ptr ES:[SI + 0x1b]
  017a:0572  POP ES
  017a:0573  MOV word ptr ES:[BX + 0x8],DX
  017a:0577  LES SI,[BP + -0x4]
  017a:057a  MOV AX,word ptr ES:[SI + 0x19]
  017a:057e  LES BX,[BP + -0xc]
  017a:0581  MOV word ptr ES:[BX + 0xa],AX
  017a:0585  MOV word ptr ES:[BX + 0xe],AX
  017a:0589  MOV word ptr ES:[BX + 0x10],0x40
  017a:058f  MOV AX,0xffff
  017a:0592  XOR DX,DX
  017a:0594  DIV CX
  017a:0596  MOV word ptr ES:[BX + 0x12],AX
  017a:059a  LES BX,[BP + 0x8]
  017a:059d  LEA AX,[BX + 0x88]
  017a:05a1  MOV word ptr [BP + -0xc],AX
  017a:05a4  MOV word ptr [BP + -0xa],ES
  017a:05a7  MOV CX,0x8
  017a:05aa  MOV BX,AX
  017a:05ac  MOV word ptr ES:[BX + 0x6],CX
  017a:05b0  PUSH ES
  017a:05b1  LES SI,[BP + -0x4]
  017a:05b4  MOV DX,word ptr ES:[SI + 0x1f]
  017a:05b8  POP ES
  017a:05b9  MOV word ptr ES:[BX + 0x8],DX
  017a:05bd  LES SI,[BP + -0x4]
  017a:05c0  MOV AX,word ptr ES:[SI + 0x1d]
  017a:05c4  LES BX,[BP + -0xc]
  017a:05c7  MOV word ptr ES:[BX + 0xa],AX
  017a:05cb  MOV word ptr ES:[BX + 0xe],AX
  017a:05cf  MOV AX,0x1
  017a:05d2  MOV word ptr ES:[BX + 0x10],AX
  017a:05d6  MOV AX,0xffff
  017a:05d9  XOR DX,DX
  017a:05db  DIV CX
  017a:05dd  MOV word ptr ES:[BX + 0x12],AX
  017a:05e1  LES BX,[BP + 0x8]
  017a:05e4  LEA BX,[BX + 0x60]
  017a:05e7  MOV word ptr [BP + -0xc],BX
  017a:05ea  MOV word ptr [BP + -0xa],ES
  017a:05ed  MOV CX,0x5
  017a:05f0  MOV word ptr ES:[BX + 0x6],CX
  017a:05f4  PUSH ES
  017a:05f5  LES SI,[BP + -0x4]
  017a:05f8  MOV AX,word ptr ES:[SI + 0x17]
  017a:05fc  POP ES
  017a:05fd  MOV word ptr ES:[BX + 0x8],AX
  017a:0601  LES SI,[BP + -0x4]
  017a:0604  MOV AX,word ptr ES:[SI + 0x15]
  017a:0608  LES BX,[BP + -0xc]
  017a:060b  MOV word ptr ES:[BX + 0xa],AX
  017a:060f  MOV word ptr ES:[BX + 0xe],AX
  017a:0613  MOV word ptr ES:[BX + 0x10],0x1
  017a:0619  MOV AX,0xffff
  017a:061c  XOR DX,DX
  017a:061e  DIV CX
  017a:0620  MOV word ptr ES:[BX + 0x12],AX
  017a:0624  MOV SP,BP
  017a:0626  POP BP
  017a:0627  POP DS
  017a:0628  RETF 0x4

DEHK03_29_MAY_84_062b:
  017a:062b  PUSH DS
  017a:062c  MOV DS,word ptr CS:[0x0]
  017a:0631  PUSH BP
  017a:0632  MOV BP,SP
  017a:0634  SUB SP,0x6
  017a:0637  MOV word ptr [BP + -0x6],0x2
  017a:063c  LES BX,[BP + 0x8]
  017a:063f  LES AX,ES:[BX + 0x2]
  017a:0643  MOV word ptr [BP + -0x4],AX
  017a:0646  MOV word ptr [BP + -0x2],ES
  017a:0649  LES BX,[BP + 0x8]
  017a:064c  PUSH ES
  017a:064d  PUSH BX
  017a:064e  CALLF 0x017a:0dc7
  017a:0653  CMP AX,-0x1
  017a:0656  JG 0x017a:065d
  017a:0658  MOV word ptr [BP + -0x6],0xfeca
  017a:065d  LES BX,[BP + 0x8]
  017a:0660  PUSH ES
  017a:0661  PUSH BX
  017a:0662  CALLF 0x017a:0ec0
  017a:0667  CMP AX,-0x1
  017a:066a  JG 0x017a:0671
  017a:066c  MOV word ptr [BP + -0x6],0xfeca
  017a:0671  MOV AL,0x0
  017a:0673  LES BX,[BP + -0x4]
  017a:0676  MOV byte ptr ES:[BX + 0x5],AL
  017a:067a  MOV byte ptr ES:[BX + 0x6],AL
  017a:067e  MOV byte ptr ES:[BX + 0x4],AL
  017a:0682  MOV AX,word ptr [BP + -0x6]
  017a:0685  MOV SP,BP
  017a:0687  POP BP
  017a:0688  POP DS
  017a:0689  RETF 0x4

DEHK03_29_MAY_84_068c:
  017a:068c  PUSH DS
  017a:068d  MOV DS,word ptr CS:[0x0]
  017a:0692  PUSH BP
  017a:0693  MOV BP,SP
  017a:0695  SUB SP,0xc
  017a:0698  LES BX,[BP + 0x8]
  017a:069b  LES BX,ES:[BX + 0x1a]
  017a:069f  MOV word ptr [BP + -0x4],BX
  017a:06a2  MOV word ptr [BP + -0x2],ES
  017a:06a5  MOV AX,0x0
  017a:06a8  MOV DX,AX
  017a:06aa  MOV word ptr ES:[BX + 0x8],AX
  017a:06ae  MOV word ptr ES:[BX + 0xa],DX
  017a:06b2  MOV word ptr ES:[BX + 0xc],0x200
  017a:06b8  MOV byte ptr ES:[BX + 0xe],AL
  017a:06bc  LES BX,ES:[BX]
  017a:06bf  PUSH ES
  017a:06c0  PUSH BX
  017a:06c1  LES BX,[BP + -0x4]
  017a:06c4  PUSH word ptr ES:[BX + 0x6]
  017a:06c8  PUSH word ptr ES:[BX + 0x4]
  017a:06cc  LEA AX,[BX + 0x8]
  017a:06cf  PUSH ES
  017a:06d0  PUSH AX
  017a:06d1  LES BX,[BP + -0x4]
  017a:06d4  LEA AX,[BX + 0xf]
  017a:06d7  PUSH ES
  017a:06d8  PUSH AX
  017a:06d9  LES BX,[BP + -0x4]
  017a:06dc  LEA AX,[BX + 0xc]
  017a:06df  PUSH ES
  017a:06e0  PUSH AX
  017a:06e1  LES BX,[BP + -0x4]
  017a:06e4  LEA AX,[BX + 0xe]
  017a:06e7  PUSH ES
  017a:06e8  PUSH AX
  017a:06e9  CALLF 0x01f3:003f
  017a:06ee  MOV word ptr [BP + -0xc],AX
  017a:06f1  CMP AX,-0x1
  017a:06f4  JG 0x017a:06f9
  017a:06f6  JMP 0x017a:07e1
  017a:06f9  LES BX,[BP + -0x4]
  017a:06fc  CMP byte ptr ES:[BX + 0xe],0xff
  017a:0701  JNZ 0x017a:0706
  017a:0703  JMP 0x017a:07f0
  017a:0706  LES BX,[BP + -0x4]
  017a:0709  CMP word ptr ES:[BX + 0xf],0x200
  017a:070f  JA 0x017a:0714
  017a:0711  JMP 0x017a:07f5
  017a:0714  LES BX,[BP + -0x4]
  017a:0717  MOV AX,word ptr ES:[BX + 0xf]
  017a:071b  MOV word ptr [BP + -0xa],AX
  017a:071e  LEA CX,[BP + -0x8]
  017a:0721  PUSH SS
  017a:0722  PUSH CX
  017a:0723  ADD AX,0xf
  017a:0726  MOV DX,0x0
  017a:0729  PUSH DX
  017a:072a  PUSH AX
  017a:072b  MOV AX,0x0
  017a:072e  PUSH AX
  017a:072f  CALLF 0x01fa:0087
  017a:0734  MOV word ptr [BP + -0xc],AX
  017a:0737  CMP AX,-0x1
  017a:073a  JG 0x017a:0742
  017a:073c  MOV AX,0xfe87
  017a:073f  JMP 0x017a:07f8
  017a:0742  LES SI,[BP + -0x4]
  017a:0745  PUSH ES
  017a:0746  LES DI,[BP + -0x8]
  017a:0749  MOV CX,0xf
  017a:074c  PUSH DS
  017a:074d  MOV DS,word ptr [BP + -0xe]
  017a:0750  CLD
  017a:0751  MOVSB.REP ES:DI,SI
  017a:0753  POP DS
  017a:0754  POP CX
  017a:0755  LES BX,[BP + -0x4]
  017a:0758  PUSH ES
  017a:0759  PUSH BX
  017a:075a  CALLF 0x01fa:0090
  017a:075f  MOV word ptr [BP + -0xc],AX
  017a:0762  CMP AX,-0x1
  017a:0765  JG 0x017a:0775
  017a:0767  LES BX,[BP + 0x8]
  017a:076a  PUSH ES
  017a:076b  PUSH BX
  017a:076c  MOV AX,0xfeca
  017a:076f  PUSH AX
  017a:0770  CALLF 0x0182:0002
  017a:0775  LES AX,[BP + -0x8]
  017a:0778  MOV word ptr [BP + -0x4],AX
  017a:077b  MOV word ptr [BP + -0x2],ES
  017a:077e  PUSH ES
  017a:077f  LES BX,[BP + 0x8]
  017a:0782  MOV word ptr ES:[BX + 0x1a],AX
  017a:0786  POP DX
  017a:0787  MOV word ptr ES:[BX + 0x1c],DX
  017a:078b  MOV BX,AX
  017a:078d  MOV AX,0x0
  017a:0790  MOV DI,AX
  017a:0792  MOV DX,ES
  017a:0794  MOV word ptr ES:[BX + 0x8],AX
  017a:0798  MOV word ptr ES:[BX + 0xa],DI
  017a:079c  MOV SI,BX
  017a:079e  MOV CX,word ptr [BP + -0xa]
  017a:07a1  MOV word ptr ES:[SI + 0xc],CX
  017a:07a5  MOV byte ptr ES:[BX + 0xe],AL
  017a:07a9  MOV DI,BX
  017a:07ab  LES CX,ES:[DI]
  017a:07ae  PUSH ES
  017a:07af  PUSH CX
  017a:07b0  MOV DX,ES
  017a:07b2  PUSH word ptr ES:[BX + 0x6]
  017a:07b6  PUSH word ptr ES:[BX + 0x4]
  017a:07ba  LEA AX,[BX + 0x8]
  017a:07bd  PUSH ES
  017a:07be  PUSH AX
  017a:07bf  MOV DX,ES
  017a:07c1  LEA AX,[BX + 0xf]
  017a:07c4  PUSH ES
  017a:07c5  PUSH AX
  017a:07c6  MOV DX,ES
  017a:07c8  LEA AX,[BX + 0xc]
  017a:07cb  PUSH ES
  017a:07cc  PUSH AX
  017a:07cd  MOV DX,ES
  017a:07cf  LEA AX,[BX + 0xe]
  017a:07d2  PUSH ES
  017a:07d3  PUSH AX
  017a:07d4  CALLF 0x01f3:003f
  017a:07d9  MOV word ptr [BP + -0xc],AX
  017a:07dc  CMP AX,-0x1
  017a:07df  JG 0x017a:07e6
  017a:07e1  MOV AX,0xfee6
  017a:07e4  JMP 0x017a:07f8
  017a:07e6  LES BX,[BP + -0x4]
  017a:07e9  CMP byte ptr ES:[BX + 0xe],0xff
  017a:07ee  JNZ 0x017a:07f5
  017a:07f0  MOV AX,0xfee4
  017a:07f3  JMP 0x017a:07f8
  017a:07f5  MOV AX,0x2
  017a:07f8  MOV SP,BP
  017a:07fa  POP BP
  017a:07fb  POP DS
  017a:07fc  RETF 0x4

DEHK03_29_MAY_84_07ff:
  017a:07ff  PUSH DS
  017a:0800  MOV DS,word ptr CS:[0x0]
  017a:0805  PUSH BP
  017a:0806  MOV BP,SP
  017a:0808  SUB SP,0x18
  017a:080b  MOV AX,0x21a
  017a:080e  MOV word ptr [BP + -0x16],AX
  017a:0811  MOV CX,0x0
  017a:0814  MOV DX,CX
  017a:0816  LES BX,[BP + 0x8]
  017a:0819  MOV word ptr ES:[BX],CX
  017a:081c  MOV word ptr ES:[BX + 0x2],DX
  017a:0820  LEA CX,[BP + -0x4]
  017a:0823  PUSH SS
  017a:0824  PUSH CX
  017a:0825  MOV DX,0x0
  017a:0828  PUSH DX
  017a:0829  PUSH AX
  017a:082a  MOV AX,0x0
  017a:082d  PUSH AX
  017a:082e  CALLF 0x01fa:0087
  017a:0833  MOV word ptr [BP + -0x18],AX
  017a:0836  CMP AX,-0x1
  017a:0839  JLE 0x017a:085c
  017a:083b  LES BX,[BP + -0x4]
  017a:083e  LEA AX,[BX + 0x1a]
  017a:0841  PUSH ES
  017a:0842  PUSH AX
  017a:0843  MOV AX,0x0
  017a:0846  PUSH AX
  017a:0847  MOV AX,0x20f
  017a:084a  PUSH AX
  017a:084b  MOV AX,0x0
  017a:084e  PUSH AX
  017a:084f  CALLF 0x01fa:0087
  017a:0854  MOV word ptr [BP + -0x18],AX
  017a:0857  CMP AX,-0x1
  017a:085a  JG 0x017a:0862
  017a:085c  MOV AX,0xfeee
  017a:085f  JMP 0x017a:0904
  017a:0862  MOV AX,word ptr [BP + -0x16]
  017a:0865  LES BX,[BP + -0x4]
  017a:0868  MOV word ptr ES:[BX],AX
  017a:086b  PUSH ES
  017a:086c  LES SI,[BP + 0x8]
  017a:086f  MOV word ptr ES:[SI],BX
  017a:0872  POP DX
  017a:0873  MOV word ptr ES:[SI + 0x2],DX
  017a:0877  MOV AX,word ptr [BP + -0x4]
  017a:087a  ADD AX,0x144
  017a:087d  MOV CX,word ptr [BP + -0x2]
  017a:0880  MOV DX,ES
  017a:0882  MOV word ptr ES:[BX + 0x2],AX
  017a:0886  MOV word ptr ES:[BX + 0x4],CX
  017a:088a  MOV SI,BX
  017a:088c  LES AX,ES:[SI + 0x1a]
  017a:0890  MOV word ptr [BP + -0xc],AX
  017a:0893  MOV word ptr [BP + -0xa],ES
  017a:0896  MOV DI,AX
  017a:0898  PUSH ES
  017a:0899  LES AX,[BP + 0x10]
  017a:089c  PUSH ES
  017a:089d  MOV ES,word ptr [BP + -0x1a]
  017a:08a0  MOV word ptr ES:[DI],AX
  017a:08a3  POP CX
  017a:08a4  MOV word ptr ES:[DI + 0x2],CX
  017a:08a8  MOV AX,word ptr [BP + 0xc]
  017a:08ab  MOV CX,word ptr [BP + 0xe]
  017a:08ae  MOV word ptr ES:[DI + 0x4],AX
  017a:08b2  MOV word ptr ES:[DI + 0x6],CX
  017a:08b6  PUSH DX
  017a:08b7  PUSH BX
  017a:08b8  CALLF 0x017a:068c
  017a:08bd  MOV word ptr [BP + -0x18],AX
  017a:08c0  CMP AX,-0x1
  017a:08c3  POP CX
  017a:08c4  JLE 0x017a:0904
  017a:08c6  LES BX,[BP + -0x4]
  017a:08c9  LES AX,ES:[BX + 0x1a]
  017a:08cd  MOV word ptr [BP + -0xc],AX
  017a:08d0  MOV word ptr [BP + -0xa],ES
  017a:08d3  LES BX,[BP + -0x4]
  017a:08d6  PUSH ES
  017a:08d7  PUSH BX
  017a:08d8  CALLF 0x017a:0ac4
  017a:08dd  MOV word ptr [BP + -0x18],AX
  017a:08e0  CMP AX,-0x1
  017a:08e3  JLE 0x017a:0904
  017a:08e5  LES BX,[BP + -0x4]
  017a:08e8  PUSH ES
  017a:08e9  PUSH BX
  017a:08ea  CALLF 0x017a:090b
  017a:08ef  MOV word ptr [BP + -0x18],AX
  017a:08f2  CMP AX,-0x1
  017a:08f5  JLE 0x017a:0904
  017a:08f7  LES BX,[BP + -0x4]
  017a:08fa  PUSH ES
  017a:08fb  PUSH BX
  017a:08fc  CALLF 0x017a:0536
  017a:0901  MOV AX,word ptr [BP + -0x18]
  017a:0904  MOV SP,BP
  017a:0906  POP BP
  017a:0907  POP DS
  017a:0908  RETF 0xc

DEHK03_29_MAY_84_090b:
  017a:090b  PUSH DS
  017a:090c  MOV DS,word ptr CS:[0x0]
  017a:0911  PUSH BP
  017a:0912  MOV BP,SP
  017a:0914  SUB SP,0x10
  017a:0917  LES BX,[BP + 0x8]
  017a:091a  LES AX,ES:[BX + 0x1a]
  017a:091e  MOV word ptr [BP + -0x4],AX
  017a:0921  MOV word ptr [BP + -0x2],ES
  017a:0924  LES BX,[BP + 0x8]
  017a:0927  LEA AX,[BX + 0x60]
  017a:092a  PUSH ES
  017a:092b  PUSH AX
  017a:092c  LES BX,[BP + -0x4]
  017a:092f  MOV AX,word ptr ES:[BX + 0x15]
  017a:0933  MOV CX,0x5
  017a:0936  MUL CX
  017a:0938  MOV DX,0x0
  017a:093b  PUSH DX
  017a:093c  PUSH AX
  017a:093d  MOV AX,0x0
  017a:0940  PUSH AX
  017a:0941  CALLF 0x01fa:0087
  017a:0946  MOV word ptr [BP + -0x10],AX
  017a:0949  CMP AX,-0x1
  017a:094c  JG 0x017a:0964
  017a:094e  MOV AX,0x0
  017a:0951  MOV DX,AX
  017a:0953  LES BX,[BP + 0x8]
  017a:0956  MOV word ptr ES:[BX + 0x60],AX
  017a:095a  MOV word ptr ES:[BX + 0x62],DX
  017a:095e  MOV AX,0xfe87
  017a:0961  JMP 0x017a:0abd
  017a:0964  LES BX,[BP + 0x8]
  017a:0967  LES BX,ES:[BX + 0x60]
  017a:096b  MOV word ptr [BP + -0x8],BX
  017a:096e  MOV word ptr [BP + -0x6],ES
  017a:0971  LES SI,[BP + -0x4]
  017a:0974  CMP word ptr ES:[SI + 0x17],0x1
  017a:0979  JNC 0x017a:0985
  017a:097b  LES BX,[BP + -0x8]
  017a:097e  MOV byte ptr ES:[BX],0x3
  017a:0982  JMP 0x017a:0aba
  017a:0985  LES BX,[BP + -0x4]
  017a:0988  LEA AX,[BX + 0xf]
  017a:098b  PUSH ES
  017a:098c  PUSH ES
  017a:098d  LES BX,[BP + -0x4]
  017a:0990  ADD AX,word ptr ES:[BX + 0x13]
  017a:0994  POP CX
  017a:0995  MOV word ptr [BP + -0xc],AX
  017a:0998  MOV word ptr [BP + -0xa],CX
  017a:099b  MOV word ptr [BP + -0xe],0x0
  017a:09a0  POP CX
  017a:09a1  LES BX,[BP + -0x4]
  017a:09a4  MOV AX,word ptr ES:[BX + 0x17]
  017a:09a8  DEC AX
  017a:09a9  MOV CX,word ptr [BP + -0xe]
  017a:09ac  CMP AX,CX
  017a:09ae  JNC 0x017a:09b3
  017a:09b0  JMP 0x017a:0aa5
  017a:09b3  MOV AX,CX
  017a:09b5  MOV CX,0x5
  017a:09b8  MUL CX
  017a:09ba  MOV SI,AX
  017a:09bc  LES BX,[BP + -0x8]
  017a:09bf  LEA AX,[BX + SI + 0x1]
  017a:09c2  PUSH ES
  017a:09c3  PUSH AX
  017a:09c4  MOV AX,word ptr [BP + -0xe]
  017a:09c7  MOV CX,0x6
  017a:09ca  MUL CX
  017a:09cc  MOV SI,AX
  017a:09ce  LES BX,[BP + -0xc]
  017a:09d1  MOV AX,word ptr ES:[BX + SI]
  017a:09d4  MOV DX,0x0
  017a:09d7  PUSH DX
  017a:09d8  PUSH AX
  017a:09d9  MOV AX,0x0
  017a:09dc  PUSH AX
  017a:09dd  CALLF 0x01fa:0087
  017a:09e2  MOV word ptr [BP + -0x10],AX
  017a:09e5  CMP AX,-0x1
  017a:09e8  JG 0x017a:0a0a
  017a:09ea  MOV AX,word ptr [BP + -0xe]
  017a:09ed  MOV CX,0x5
  017a:09f0  MUL CX
  017a:09f2  MOV SI,AX
  017a:09f4  MOV AX,0x0
  017a:09f7  MOV DX,AX
  017a:09f9  LES BX,[BP + -0x8]
  017a:09fc  MOV word ptr ES:[BX + SI + 0x1],AX
  017a:0a00  MOV word ptr ES:[BX + SI + 0x3],DX
  017a:0a04  MOV AX,0xfeef
  017a:0a07  JMP 0x017a:0abd
  017a:0a0a  MOV AX,word ptr [BP + -0xe]
  017a:0a0d  MOV CX,0x5
  017a:0a10  MUL CX
  017a:0a12  MOV SI,AX
  017a:0a14  LES BX,[BP + -0x8]
  017a:0a17  MOV byte ptr ES:[BX + SI],0x2
  017a:0a1b  MOV AX,word ptr [BP + -0xe]
  017a:0a1e  MOV DX,0x6
  017a:0a21  MUL DX
  017a:0a23  LES BX,[BP + -0xc]
  017a:0a26  MOV DI,AX
  017a:0a28  MOV DX,word ptr ES:[BX + DI]
  017a:0a2b  LES BX,[BP + -0x4]
  017a:0a2e  MOV word ptr ES:[BX + 0xc],DX
  017a:0a32  PUSH BX
  017a:0a33  PUSH ES
  017a:0a34  LES BX,[BP + -0xc]
  017a:0a37  MOV AX,word ptr ES:[BX + DI + 0x2]
  017a:0a3b  MOV DX,word ptr ES:[BX + DI + 0x4]
  017a:0a3f  POP DI
  017a:0a40  POP BX
  017a:0a41  MOV DI,ES
  017a:0a43  MOV word ptr ES:[BX + 0x8],AX
  017a:0a47  MOV word ptr ES:[BX + 0xa],DX
  017a:0a4b  MOV byte ptr ES:[BX + 0xe],0x0
  017a:0a50  LES DX,ES:[BX]
  017a:0a53  PUSH ES
  017a:0a54  PUSH DX
  017a:0a55  MOV DI,ES
  017a:0a57  PUSH word ptr ES:[BX + 0x6]
  017a:0a5b  PUSH word ptr ES:[BX + 0x4]
  017a:0a5f  LEA AX,[BX + 0x8]
  017a:0a62  PUSH ES
  017a:0a63  PUSH AX
  017a:0a64  LES BX,[BP + -0x8]
  017a:0a67  LES BX,ES:[BX + SI + 0x1]
  017a:0a6b  PUSH ES
  017a:0a6c  PUSH BX
  017a:0a6d  LES BX,[BP + -0x4]
  017a:0a70  LEA AX,[BX + 0xc]
  017a:0a73  PUSH ES
  017a:0a74  PUSH AX
  017a:0a75  MOV DI,ES
  017a:0a77  LEA AX,[BX + 0xe]
  017a:0a7a  PUSH ES
  017a:0a7b  PUSH AX
  017a:0a7c  CALLF 0x01f3:003f
  017a:0a81  MOV word ptr [BP + -0x10],AX
  017a:0a84  CMP AX,-0x1
  017a:0a87  JG 0x017a:0a8e
  017a:0a89  MOV AX,0xfee6
  017a:0a8c  JMP 0x017a:0abd
  017a:0a8e  LES BX,[BP + -0x4]
  017a:0a91  CMP byte ptr ES:[BX + 0xe],0xff
  017a:0a96  JNZ 0x017a:0a9d
  017a:0a98  MOV AX,0xfee4
  017a:0a9b  JMP 0x017a:0abd
  017a:0a9d  INC word ptr [BP + -0xe]
  017a:0aa0  JZ 0x017a:0aa5
  017a:0aa2  JMP 0x017a:09a1
  017a:0aa5  LES BX,[BP + -0x4]
  017a:0aa8  MOV AX,word ptr ES:[BX + 0x17]
  017a:0aac  MOV CX,0x5
  017a:0aaf  MUL CX
  017a:0ab1  MOV SI,AX
  017a:0ab3  LES BX,[BP + -0x8]
  017a:0ab6  MOV byte ptr ES:[BX + SI],0x3
  017a:0aba  MOV AX,0x2
  017a:0abd  MOV SP,BP
  017a:0abf  POP BP
  017a:0ac0  POP DS
  017a:0ac1  RETF 0x4

DEHK03_29_MAY_84_0ac4:
  017a:0ac4  PUSH DS
  017a:0ac5  MOV DS,word ptr CS:[0x0]
  017a:0aca  PUSH BP
  017a:0acb  MOV BP,SP
  017a:0acd  SUB SP,0x6
  017a:0ad0  LES BX,[BP + 0x8]
  017a:0ad3  LES AX,ES:[BX + 0x1a]
  017a:0ad7  MOV word ptr [BP + -0x4],AX
  017a:0ada  MOV word ptr [BP + -0x2],ES
  017a:0add  LES BX,[BP + 0x8]
  017a:0ae0  LEA AX,[BX + 0x74]
  017a:0ae3  PUSH ES
  017a:0ae4  PUSH AX
  017a:0ae5  LES BX,[BP + -0x4]
  017a:0ae8  MOV AX,word ptr ES:[BX + 0x19]
  017a:0aec  MOV CX,0x1a
  017a:0aef  MUL CX
  017a:0af1  MOV DX,0x0
  017a:0af4  PUSH DX
  017a:0af5  PUSH AX
  017a:0af6  MOV AX,0x0
  017a:0af9  PUSH AX
  017a:0afa  CALLF 0x01fa:0087
  017a:0aff  MOV word ptr [BP + -0x6],AX
  017a:0b02  CMP AX,-0x1
  017a:0b05  JG 0x017a:0b1c
  017a:0b07  MOV AX,0x0
  017a:0b0a  MOV DX,AX
  017a:0b0c  LES BX,[BP + 0x8]
  017a:0b0f  MOV word ptr ES:[BX + 0x74],AX
  017a:0b13  MOV word ptr ES:[BX + 0x76],DX
  017a:0b17  MOV AX,0xfe87
  017a:0b1a  JMP 0x017a:0b3c
  017a:0b1c  LES BX,[BP + -0x4]
  017a:0b1f  CMP word ptr ES:[BX + 0x1b],0x0
  017a:0b24  JNZ 0x017a:0b2f
  017a:0b26  MOV word ptr ES:[BX + 0x1f],0x0
  017a:0b2c  JMP 0x017a:0bb2
  017a:0b2f  LES BX,[BP + -0x4]
  017a:0b32  CMP word ptr ES:[BX + 0x1f],0x1
  017a:0b37  JNC 0x017a:0b3e
  017a:0b39  MOV AX,0xfed3
  017a:0b3c  JMP 0x017a:0bb5
  017a:0b3e  LES BX,[BP + -0x4]
  017a:0b41  MOV AX,word ptr ES:[BX + 0x1b]
  017a:0b45  MOV CX,0x1a
  017a:0b48  MUL CX
  017a:0b4a  MOV word ptr ES:[BX + 0xc],AX
  017a:0b4e  MOV AX,word ptr ES:[BX + 0x2f]
  017a:0b52  MOV DX,word ptr ES:[BX + 0x31]
  017a:0b56  MOV word ptr ES:[BX + 0x8],AX
  017a:0b5a  MOV word ptr ES:[BX + 0xa],DX
  017a:0b5e  MOV byte ptr ES:[BX + 0xe],0x0
  017a:0b63  LES BX,ES:[BX]
  017a:0b66  PUSH ES
  017a:0b67  PUSH BX
  017a:0b68  LES BX,[BP + -0x4]
  017a:0b6b  PUSH word ptr ES:[BX + 0x6]
  017a:0b6f  PUSH word ptr ES:[BX + 0x4]
  017a:0b73  LEA AX,[BX + 0x8]
  017a:0b76  PUSH ES
  017a:0b77  PUSH AX
  017a:0b78  LES BX,[BP + 0x8]
  017a:0b7b  LES BX,ES:[BX + 0x74]
  017a:0b7f  PUSH ES
  017a:0b80  PUSH BX
  017a:0b81  LES BX,[BP + -0x4]
  017a:0b84  LEA AX,[BX + 0xc]
  017a:0b87  PUSH ES
  017a:0b88  PUSH AX
  017a:0b89  LES BX,[BP + -0x4]
  017a:0b8c  LEA AX,[BX + 0xe]
  017a:0b8f  PUSH ES
  017a:0b90  PUSH AX
  017a:0b91  CALLF 0x01f3:003f
  017a:0b96  MOV word ptr [BP + -0x6],AX
  017a:0b99  CMP AX,-0x1
  017a:0b9c  JG 0x017a:0ba3
  017a:0b9e  MOV AX,0xfee6
  017a:0ba1  JMP 0x017a:0bb5
  017a:0ba3  LES BX,[BP + -0x4]
  017a:0ba6  CMP byte ptr ES:[BX + 0xe],0xff
  017a:0bab  JNZ 0x017a:0bb2
  017a:0bad  MOV AX,0xfee4
  017a:0bb0  JMP 0x017a:0bb5
  017a:0bb2  MOV AX,0x2
  017a:0bb5  MOV SP,BP
  017a:0bb7  POP BP
  017a:0bb8  POP DS
  017a:0bb9  RETF 0x4

DEHK03_29_MAY_84_0bbc:
  017a:0bbc  PUSH DS
  017a:0bbd  MOV DS,word ptr CS:[0x0]
  017a:0bc2  PUSH BP
  017a:0bc3  MOV BP,SP
  017a:0bc5  SUB SP,0x10
  017a:0bc8  LES BX,[BP + 0x8]
  017a:0bcb  LES AX,ES:[BX + 0x1a]
  017a:0bcf  MOV word ptr [BP + -0x4],AX
  017a:0bd2  MOV word ptr [BP + -0x2],ES
  017a:0bd5  LES BX,[BP + 0x8]
  017a:0bd8  LEA AX,[BX + 0x88]
  017a:0bdc  PUSH ES
  017a:0bdd  PUSH AX
  017a:0bde  LES BX,[BP + -0x4]
  017a:0be1  MOV AX,word ptr ES:[BX + 0x1d]
  017a:0be5  MOV CX,0x8
  017a:0be8  MUL CX
  017a:0bea  MOV DX,0x0
  017a:0bed  PUSH DX
  017a:0bee  PUSH AX
  017a:0bef  MOV AX,0x0
  017a:0bf2  PUSH AX
  017a:0bf3  CALLF 0x01fa:0087
  017a:0bf8  MOV word ptr [BP + -0x10],AX
  017a:0bfb  CMP AX,-0x1
  017a:0bfe  JG 0x017a:0c03
  017a:0c00  JMP 0x017a:0ca3
  017a:0c03  LES BX,[BP + 0x8]
  017a:0c06  PUSH ES
  017a:0c07  PUSH BX
  017a:0c08  CALLF 0x017a:0ac4
  017a:0c0d  MOV word ptr [BP + -0x10],AX
  017a:0c10  CMP AX,-0x1
  017a:0c13  JG 0x017a:0c18
  017a:0c15  JMP 0x017a:0d43
  017a:0c18  LES BX,[BP + 0x8]
  017a:0c1b  LES AX,ES:[BX + 0x88]
  017a:0c20  MOV word ptr [BP + -0x8],AX
  017a:0c23  MOV word ptr [BP + -0x6],ES
  017a:0c26  LES BX,[BP + -0x4]
  017a:0c29  LEA AX,[BX + 0xf]
  017a:0c2c  PUSH ES
  017a:0c2d  PUSH ES
  017a:0c2e  LES BX,[BP + -0x4]
  017a:0c31  ADD AX,word ptr ES:[BX + 0x11]
  017a:0c35  POP CX
  017a:0c36  MOV word ptr [BP + -0xc],AX
  017a:0c39  MOV word ptr [BP + -0xa],CX
  017a:0c3c  CMP word ptr ES:[BX + 0x1f],0x0
  017a:0c41  POP CX
  017a:0c42  JNZ 0x017a:0c47
  017a:0c44  JMP 0x017a:0d40
  017a:0c47  MOV word ptr [BP + -0xe],0x0
  017a:0c4c  LES BX,[BP + -0x4]
  017a:0c4f  MOV AX,word ptr ES:[BX + 0x1f]
  017a:0c53  DEC AX
  017a:0c54  MOV CX,word ptr [BP + -0xe]
  017a:0c57  CMP AX,CX
  017a:0c59  JNC 0x017a:0c5e
  017a:0c5b  JMP 0x017a:0d40
  017a:0c5e  MOV AX,CX
  017a:0c60  MOV CX,0x8
  017a:0c63  MUL CX
  017a:0c65  MOV SI,AX
  017a:0c67  LES BX,[BP + -0x8]
  017a:0c6a  LEA DX,[BX + SI]
  017a:0c6c  PUSH ES
  017a:0c6d  PUSH DX
  017a:0c6e  LES BX,[BP + -0xc]
  017a:0c71  MOV AX,word ptr ES:[BX + SI]
  017a:0c74  MOV DX,0x0
  017a:0c77  PUSH DX
  017a:0c78  PUSH AX
  017a:0c79  MOV AX,0x0
  017a:0c7c  PUSH AX
  017a:0c7d  CALLF 0x01fa:0087
  017a:0c82  MOV word ptr [BP + -0x10],AX
  017a:0c85  CMP AX,-0x1
  017a:0c88  JG 0x017a:0ca8
  017a:0c8a  MOV AX,word ptr [BP + -0xe]
  017a:0c8d  MOV CX,0x8
  017a:0c90  MUL CX
  017a:0c92  MOV SI,AX
  017a:0c94  MOV AX,0x0
  017a:0c97  MOV DX,AX
  017a:0c99  LES BX,[BP + -0x8]
  017a:0c9c  MOV word ptr ES:[BX + SI],AX
  017a:0c9f  MOV word ptr ES:[BX + SI + 0x2],DX
  017a:0ca3  MOV AX,0xfe87
  017a:0ca6  JMP 0x017a:0d27
  017a:0ca8  MOV AX,word ptr [BP + -0xe]
  017a:0cab  MOV CX,0x8
  017a:0cae  MUL CX
  017a:0cb0  LES BX,[BP + -0xc]
  017a:0cb3  MOV SI,AX
  017a:0cb5  MOV DX,word ptr ES:[BX + SI]
  017a:0cb8  LES BX,[BP + -0x8]
  017a:0cbb  MOV word ptr ES:[BX + SI + 0x4],DX
  017a:0cbf  PUSH BX
  017a:0cc0  PUSH ES
  017a:0cc1  LES BX,[BP + -0xc]
  017a:0cc4  MOV DX,word ptr ES:[BX + SI + 0x6]
  017a:0cc8  POP DI
  017a:0cc9  POP BX
  017a:0cca  MOV DI,ES
  017a:0ccc  MOV word ptr ES:[BX + SI + 0x6],DX
  017a:0cd0  LES BX,[BP + -0xc]
  017a:0cd3  MOV DX,word ptr ES:[BX + SI + 0x2]
  017a:0cd7  MOV AX,word ptr ES:[BX + SI + 0x4]
  017a:0cdb  LES BX,[BP + -0x4]
  017a:0cde  MOV word ptr ES:[BX + 0x8],DX
  017a:0ce2  MOV word ptr ES:[BX + 0xa],AX
  017a:0ce6  MOV byte ptr ES:[BX + 0xe],0x0
  017a:0ceb  LES BX,ES:[BX]
  017a:0cee  PUSH ES
  017a:0cef  PUSH BX
  017a:0cf0  LES BX,[BP + -0x4]
  017a:0cf3  PUSH word ptr ES:[BX + 0x6]
  017a:0cf7  PUSH word ptr ES:[BX + 0x4]
  017a:0cfb  LEA AX,[BX + 0x8]
  017a:0cfe  PUSH ES
  017a:0cff  PUSH AX
  017a:0d00  LES BX,[BP + -0x8]
  017a:0d03  LES DX,ES:[BX + SI]
  017a:0d06  PUSH ES
  017a:0d07  PUSH DX
  017a:0d08  MOV DI,ES
  017a:0d0a  LEA AX,[BX + SI + 0x4]
  017a:0d0d  PUSH ES
  017a:0d0e  PUSH AX
  017a:0d0f  LES BX,[BP + -0x4]
  017a:0d12  LEA AX,[BX + 0xe]
  017a:0d15  PUSH ES
  017a:0d16  PUSH AX
  017a:0d17  CALLF 0x01f3:003f
  017a:0d1c  MOV word ptr [BP + -0x10],AX
  017a:0d1f  CMP AX,-0x1
  017a:0d22  JG 0x017a:0d29
  017a:0d24  MOV AX,0xfee6
  017a:0d27  JMP 0x017a:0d43
  017a:0d29  LES BX,[BP + -0x4]
  017a:0d2c  CMP byte ptr ES:[BX + 0xe],0xff
  017a:0d31  JNZ 0x017a:0d38
  017a:0d33  MOV AX,0xfee4
  017a:0d36  JMP 0x017a:0d43
  017a:0d38  INC word ptr [BP + -0xe]
  017a:0d3b  JZ 0x017a:0d40
  017a:0d3d  JMP 0x017a:0c4c
  017a:0d40  MOV AX,0x2
  017a:0d43  MOV SP,BP
  017a:0d45  POP BP
  017a:0d46  POP DS
  017a:0d47  RETF 0x4

DEHK03_29_MAY_84_0d4a:
  017a:0d4a  PUSH DS
  017a:0d4b  MOV DS,word ptr CS:[0x0]
  017a:0d50  PUSH BP
  017a:0d51  MOV BP,SP
  017a:0d53  SUB SP,0x6
  017a:0d56  LES BX,[BP + 0x8]
  017a:0d59  LES AX,ES:[BX + 0x2]
  017a:0d5d  MOV word ptr [BP + -0x4],AX
  017a:0d60  MOV word ptr [BP + -0x2],ES
  017a:0d63  LES BX,[BP + 0x8]
  017a:0d66  PUSH ES
  017a:0d67  PUSH BX
  017a:0d68  CALLF 0x017a:068c
  017a:0d6d  MOV word ptr [BP + -0x6],AX
  017a:0d70  CMP AX,-0x1
  017a:0d73  JLE 0x017a:0dc0
  017a:0d75  LES BX,[BP + -0x4]
  017a:0d78  MOV byte ptr ES:[BX + 0x4],0xff
  017a:0d7d  LES BX,[BP + 0x8]
  017a:0d80  PUSH ES
  017a:0d81  PUSH BX
  017a:0d82  CALLF 0x017a:0536
  017a:0d87  LES BX,[BP + 0x8]
  017a:0d8a  PUSH ES
  017a:0d8b  PUSH BX
  017a:0d8c  CALLF 0x017a:0bbc
  017a:0d91  MOV word ptr [BP + -0x6],AX
  017a:0d94  CMP AX,-0x1
  017a:0d97  JLE 0x017a:0dc0
  017a:0d99  LES BX,[BP + 0x8]
  017a:0d9c  PUSH ES
  017a:0d9d  PUSH BX
  017a:0d9e  CALLF 0x017a:090b
  017a:0da3  MOV word ptr [BP + -0x6],AX
  017a:0da6  CMP AX,-0x1
  017a:0da9  JLE 0x017a:0dc0
  017a:0dab  MOV AX,0x0
  017a:0dae  MOV DX,AX
  017a:0db0  LES BX,[BP + 0x8]
  017a:0db3  MOV word ptr ES:[BX + 0x140],AX
  017a:0db8  MOV word ptr ES:[BX + 0x142],DX
  017a:0dbd  MOV AX,word ptr [BP + -0x6]
  017a:0dc0  MOV SP,BP
  017a:0dc2  POP BP
  017a:0dc3  POP DS
  017a:0dc4  RETF 0x4

DEHK03_29_MAY_84_0dc7:
  017a:0dc7  PUSH DS
  017a:0dc8  MOV DS,word ptr CS:[0x0]
  017a:0dcd  PUSH BP
  017a:0dce  MOV BP,SP
  017a:0dd0  SUB SP,0xc
  017a:0dd3  MOV word ptr [BP + -0xc],0x2
  017a:0dd8  LES BX,[BP + 0x8]
  017a:0ddb  LES AX,ES:[BX + 0x88]
  017a:0de0  MOV word ptr [BP + -0x8],AX
  017a:0de3  MOV word ptr [BP + -0x6],ES
  017a:0de6  LES BX,[BP + 0x8]
  017a:0de9  LEA BX,[BX + 0x88]
  017a:0ded  MOV word ptr [BP + -0x4],BX
  017a:0df0  MOV word ptr [BP + -0x2],ES
  017a:0df3  MOV AX,word ptr [BP + -0x6]
  017a:0df6  OR AX,word ptr [BP + -0x8]
  017a:0df9  JZ 0x017a:0e5a
  017a:0dfb  CMP word ptr ES:[BX + 0x8],0x1
  017a:0e00  JC 0x017a:0e5a
  017a:0e02  MOV word ptr [BP + -0xa],0x0
  017a:0e07  LES BX,[BP + -0x4]
  017a:0e0a  MOV AX,word ptr ES:[BX + 0x8]
  017a:0e0e  DEC AX
  017a:0e0f  MOV CX,word ptr [BP + -0xa]
  017a:0e12  CMP AX,CX
  017a:0e14  JC 0x017a:0e5a
  017a:0e16  MOV AX,CX
  017a:0e18  MOV CX,0x8
  017a:0e1b  MUL CX
  017a:0e1d  LES BX,[BP + -0x8]
  017a:0e20  MOV SI,AX
  017a:0e22  LES DX,ES:[BX + SI]
  017a:0e25  MOV DI,ES
  017a:0e27  OR DI,DX
  017a:0e29  JZ 0x017a:0e3c
  017a:0e2b  PUSH ES
  017a:0e2c  PUSH DX
  017a:0e2d  CALLF 0x01fa:0090
  017a:0e32  CMP AX,-0x1
  017a:0e35  JG 0x017a:0e3c
  017a:0e37  MOV word ptr [BP + -0xc],0xfeca
  017a:0e3c  MOV AX,word ptr [BP + -0xa]
  017a:0e3f  MOV CX,0x8
  017a:0e42  MUL CX
  017a:0e44  MOV SI,AX
  017a:0e46  MOV AX,0x0
  017a:0e49  MOV DX,AX
  017a:0e4b  LES BX,[BP + -0x8]
  017a:0e4e  MOV word ptr ES:[BX + SI],AX
  017a:0e51  MOV word ptr ES:[BX + SI + 0x2],DX
  017a:0e55  INC word ptr [BP + -0xa]
  017a:0e58  JNZ 0x017a:0e07
  017a:0e5a  LES BX,[BP + 0x8]
  017a:0e5d  LES AX,ES:[BX + 0x74]
  017a:0e61  MOV DI,ES
  017a:0e63  OR DI,AX
  017a:0e65  JZ 0x017a:0e78
  017a:0e67  PUSH ES
  017a:0e68  PUSH AX
  017a:0e69  CALLF 0x01fa:0090
  017a:0e6e  CMP AX,-0x1
  017a:0e71  JG 0x017a:0e78
  017a:0e73  MOV word ptr [BP + -0xc],0xfeca
  017a:0e78  MOV AX,0x0
  017a:0e7b  MOV DX,AX
  017a:0e7d  LES BX,[BP + 0x8]
  017a:0e80  MOV word ptr ES:[BX + 0x74],AX
  017a:0e84  MOV word ptr ES:[BX + 0x76],DX
  017a:0e88  LES AX,ES:[BX + 0x88]
  017a:0e8d  MOV DI,ES
  017a:0e8f  OR DI,AX
  017a:0e91  JZ 0x017a:0ea4
  017a:0e93  PUSH ES
  017a:0e94  PUSH AX
  017a:0e95  CALLF 0x01fa:0090
  017a:0e9a  CMP AX,-0x1
  017a:0e9d  JG 0x017a:0ea4
  017a:0e9f  MOV word ptr [BP + -0xc],0xfeca
  017a:0ea4  MOV AX,0x0
  017a:0ea7  MOV DX,AX
  017a:0ea9  LES BX,[BP + 0x8]
  017a:0eac  MOV word ptr ES:[BX + 0x88],AX
  017a:0eb1  MOV word ptr ES:[BX + 0x8a],DX
  017a:0eb6  MOV AX,word ptr [BP + -0xc]
  017a:0eb9  MOV SP,BP
  017a:0ebb  POP BP
  017a:0ebc  POP DS
  017a:0ebd  RETF 0x4

DEHK03_29_MAY_84_0ec0:
  017a:0ec0  PUSH DS
  017a:0ec1  MOV DS,word ptr CS:[0x0]
  017a:0ec6  PUSH BP
  017a:0ec7  MOV BP,SP
  017a:0ec9  SUB SP,0xc
  017a:0ecc  MOV word ptr [BP + -0xc],0x2
  017a:0ed1  LES BX,[BP + 0x8]
  017a:0ed4  LES AX,ES:[BX + 0x60]
  017a:0ed8  MOV word ptr [BP + -0x8],AX
  017a:0edb  MOV word ptr [BP + -0x6],ES
  017a:0ede  LES BX,[BP + 0x8]
  017a:0ee1  LEA AX,[BX + 0x60]
  017a:0ee4  MOV word ptr [BP + -0x4],AX
  017a:0ee7  MOV word ptr [BP + -0x2],ES
  017a:0eea  MOV CX,0x0
  017a:0eed  MOV DX,CX
  017a:0eef  LES BX,[BP + 0x8]
  017a:0ef2  MOV word ptr ES:[BX + 0x140],CX
  017a:0ef7  MOV word ptr ES:[BX + 0x142],DX
  017a:0efc  LES BX,[BP + -0x4]
  017a:0eff  CMP word ptr ES:[BX + 0x8],0x1
  017a:0f04  JC 0x017a:0f60
  017a:0f06  MOV word ptr [BP + -0xa],0x0
  017a:0f0b  LES BX,[BP + -0x4]
  017a:0f0e  MOV AX,word ptr ES:[BX + 0x8]
  017a:0f12  DEC AX
  017a:0f13  MOV CX,word ptr [BP + -0xa]
  017a:0f16  CMP AX,CX
  017a:0f18  JC 0x017a:0f60
  017a:0f1a  MOV AX,CX
  017a:0f1c  MOV CX,0x5
  017a:0f1f  MUL CX
  017a:0f21  LES BX,[BP + -0x8]
  017a:0f24  MOV SI,AX
  017a:0f26  LES DX,ES:[BX + SI + 0x1]
  017a:0f2a  MOV DI,ES
  017a:0f2c  OR DI,DX
  017a:0f2e  JZ 0x017a:0f41
  017a:0f30  PUSH ES
  017a:0f31  PUSH DX
  017a:0f32  CALLF 0x01fa:0090
  017a:0f37  CMP AX,-0x1
  017a:0f3a  JG 0x017a:0f41
  017a:0f3c  MOV word ptr [BP + -0xc],0xfeca
  017a:0f41  MOV AX,word ptr [BP + -0xa]
  017a:0f44  MOV CX,0x5
  017a:0f47  MUL CX
  017a:0f49  MOV SI,AX
  017a:0f4b  MOV AX,0x0
  017a:0f4e  MOV DX,AX
  017a:0f50  LES BX,[BP + -0x8]
  017a:0f53  MOV word ptr ES:[BX + SI + 0x1],AX
  017a:0f57  MOV word ptr ES:[BX + SI + 0x3],DX
  017a:0f5b  INC word ptr [BP + -0xa]
  017a:0f5e  JNZ 0x017a:0f0b
  017a:0f60  LES BX,[BP + 0x8]
  017a:0f63  LES AX,ES:[BX + 0x60]
  017a:0f67  MOV DI,ES
  017a:0f69  OR DI,AX
  017a:0f6b  JZ 0x017a:0f7e
  017a:0f6d  PUSH ES
  017a:0f6e  PUSH AX
  017a:0f6f  CALLF 0x01fa:0090
  017a:0f74  CMP AX,-0x1
  017a:0f77  JG 0x017a:0f7e
  017a:0f79  MOV word ptr [BP + -0xc],0xfeca
  017a:0f7e  MOV AX,0x0
  017a:0f81  MOV DX,AX
  017a:0f83  LES BX,[BP + 0x8]
  017a:0f86  MOV word ptr ES:[BX + 0x60],AX
  017a:0f8a  MOV word ptr ES:[BX + 0x62],DX
  017a:0f8e  MOV AX,word ptr [BP + -0xc]
  017a:0f91  MOV SP,BP
  017a:0f93  POP BP
  017a:0f94  POP DS
  017a:0f95  RETF 0x4
