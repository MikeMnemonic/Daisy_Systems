
FUN_018c_0002:
  018c:0002  PUSH BP
  018c:0003  MOV BP,SP
  018c:0005  SUB SP,0x14
  018c:0008  LES BX,[BP + 0x8]
  018c:000b  LES AX,ES:[BX + 0x1a]
  018c:000f  MOV word ptr [BP + -0x4],AX
  018c:0012  MOV word ptr [BP + -0x2],ES
  018c:0015  LES BX,[BP + 0x8]
  018c:0018  LEA AX,[BX + 0x74]
  018c:001b  MOV word ptr [BP + -0x8],AX
  018c:001e  MOV word ptr [BP + -0x6],ES
  018c:0021  MOV BX,AX
  018c:0023  MOV CX,word ptr ES:[BX + 0x8]
  018c:0027  LES SI,[BP + -0x4]
  018c:002a  MOV word ptr ES:[SI + 0x1b],CX
  018c:002e  PUSH ES
  018c:002f  LES BX,[BP + -0x8]
  018c:0032  MOV AX,word ptr ES:[BX + 0xa]
  018c:0036  POP ES
  018c:0037  MOV word ptr ES:[SI + 0x19],AX
  018c:003b  LES BX,[BP + 0x8]
  018c:003e  LEA AX,[BX + 0x88]
  018c:0042  MOV word ptr [BP + -0x8],AX
  018c:0045  MOV word ptr [BP + -0x6],ES
  018c:0048  MOV BX,AX
  018c:004a  MOV CX,word ptr ES:[BX + 0x8]
  018c:004e  LES SI,[BP + -0x4]
  018c:0051  MOV word ptr ES:[SI + 0x1f],CX
  018c:0055  PUSH ES
  018c:0056  LES BX,[BP + -0x8]
  018c:0059  MOV AX,word ptr ES:[BX + 0xa]
  018c:005d  POP ES
  018c:005e  MOV word ptr ES:[SI + 0x1d],AX
  018c:0062  LES BX,[BP + 0x8]
  018c:0065  LEA BX,[BX + 0x60]
  018c:0068  MOV word ptr [BP + -0x8],BX
  018c:006b  MOV word ptr [BP + -0x6],ES
  018c:006e  MOV AX,word ptr ES:[BX + 0x8]
  018c:0072  LES SI,[BP + -0x4]
  018c:0075  MOV word ptr ES:[SI + 0x17],AX
  018c:0079  PUSH ES
  018c:007a  LES BX,[BP + -0x8]
  018c:007d  MOV AX,word ptr ES:[BX + 0xa]
  018c:0081  POP ES
  018c:0082  MOV word ptr ES:[SI + 0x15],AX
  018c:0086  MOV word ptr ES:[SI + 0x29],0x1a
  018c:008c  MOV word ptr ES:[SI + 0x2b],0x6
  018c:0092  MOV AX,0x8
  018c:0095  MOV word ptr ES:[SI + 0x2d],AX
  018c:0099  MOV DX,0x34
  018c:009c  MOV word ptr ES:[SI + 0x11],DX
  018c:00a0  MUL CX
  018c:00a2  ADD AX,0x34
  018c:00a5  MOV word ptr ES:[SI + 0x13],AX
  018c:00a9  MOV AX,word ptr ES:[SI + 0xf]
  018c:00ad  MOV DX,0x0
  018c:00b0  MOV word ptr ES:[SI + 0x2f],AX
  018c:00b4  MOV word ptr ES:[SI + 0x31],DX
  018c:00b8  LEA AX,[SI + 0x3d]
  018c:00bb  PUSH ES
  018c:00bc  PUSH AX
  018c:00bd  CALLF 0x01ee:0002
  018c:00c2  MOV word ptr [BP + -0x14],AX
  018c:00c5  LES AX,[BP + -0x4]
  018c:00c8  PUSH ES
  018c:00c9  LES BX,[BP + 0x4]
  018c:00cc  MOV word ptr ES:[BX],AX
  018c:00cf  POP DX
  018c:00d0  MOV word ptr ES:[BX + 0x2],DX
  018c:00d4  MOV BX,AX
  018c:00d6  MOV DX,ES
  018c:00d8  MOV AX,word ptr ES:[BX + 0x2b]
  018c:00dc  MOV SI,BX
  018c:00de  MUL word ptr ES:[SI + 0x17]
  018c:00e2  ADD AX,word ptr ES:[BX + 0x13]
  018c:00e6  MOV word ptr [BP + -0xe],AX
  018c:00e9  MOV CX,0x200
  018c:00ec  CMP AX,CX
  018c:00ee  JNC 0x018c:00f3
  018c:00f0  MOV word ptr [BP + -0xe],CX
  018c:00f3  LES BX,[BP + -0x4]
  018c:00f6  MOV AX,word ptr ES:[BX + 0xf]
  018c:00fa  CMP AX,word ptr [BP + -0xe]
  018c:00fd  JNZ 0x018c:0104
  018c:00ff  MOV AX,0x2
  018c:0102  JMP 0x018c:013a
  018c:0104  MOV AX,word ptr [BP + -0xe]
  018c:0107  MOV CX,0x200
  018c:010a  ADD AX,CX
  018c:010c  DEC AX
  018c:010d  XOR DX,DX
  018c:010f  DIV CX
  018c:0111  MUL CX
  018c:0113  MOV word ptr [BP + -0xe],AX
  018c:0116  ADD AX,0xf
  018c:0119  MOV word ptr [BP + -0x10],AX
  018c:011c  LEA CX,[BP + -0xc]
  018c:011f  PUSH SS
  018c:0120  PUSH CX
  018c:0121  MOV DX,0x0
  018c:0124  PUSH DX
  018c:0125  PUSH AX
  018c:0126  MOV AX,0x0
  018c:0129  PUSH AX
  018c:012a  CALLF 0x01fa:0087
  018c:012f  MOV word ptr [BP + -0x14],AX
  018c:0132  CMP AX,-0x1
  018c:0135  JG 0x018c:013d
  018c:0137  MOV AX,0xfe87
  018c:013a  JMP 0x018c:01be
  018c:013d  LES BX,[BP + -0x4]
  018c:0140  MOV AX,word ptr ES:[BX + 0xf]
  018c:0144  ADD AX,0xf
  018c:0147  MOV word ptr [BP + -0x12],AX
  018c:014a  MOV CX,word ptr [BP + -0x10]
  018c:014d  CMP CX,AX
  018c:014f  JNC 0x018c:0154
  018c:0151  MOV word ptr [BP + -0x12],CX
  018c:0154  LES SI,[BP + -0x4]
  018c:0157  PUSH ES
  018c:0158  LES DI,[BP + -0xc]
  018c:015b  MOV CX,word ptr [BP + -0x12]
  018c:015e  PUSH DS
  018c:015f  MOV DS,word ptr [BP + -0x16]
  018c:0162  CLD
  018c:0163  MOVSB.REP ES:DI,SI
  018c:0165  POP DS
  018c:0166  POP CX
  018c:0167  LES BX,[BP + -0x4]
  018c:016a  PUSH ES
  018c:016b  PUSH BX
  018c:016c  CALLF 0x01fa:0090
  018c:0171  MOV word ptr [BP + -0x14],AX
  018c:0174  CMP AX,-0x1
  018c:0177  JG 0x018c:0187
  018c:0179  LES BX,[BP + 0x8]
  018c:017c  PUSH ES
  018c:017d  PUSH BX
  018c:017e  MOV AX,0xfeca
  018c:0181  PUSH AX
  018c:0182  CALLF 0x0182:0002
  018c:0187  LES AX,[BP + -0xc]
  018c:018a  MOV word ptr [BP + -0x4],AX
  018c:018d  MOV word ptr [BP + -0x2],ES
  018c:0190  MOV CX,word ptr [BP + -0xe]
  018c:0193  MOV BX,AX
  018c:0195  MOV word ptr ES:[BX + 0xf],CX
  018c:0199  MOV DX,0x0
  018c:019c  MOV word ptr ES:[BX + 0x2f],CX
  018c:01a0  MOV word ptr ES:[BX + 0x31],DX
  018c:01a4  PUSH ES
  018c:01a5  LES SI,[BP + 0x4]
  018c:01a8  MOV word ptr ES:[SI],AX
  018c:01ab  POP DX
  018c:01ac  MOV word ptr ES:[SI + 0x2],DX
  018c:01b0  LES SI,[BP + 0x8]
  018c:01b3  MOV word ptr ES:[SI + 0x1a],AX
  018c:01b7  MOV word ptr ES:[SI + 0x1c],DX
  018c:01bb  MOV AX,word ptr [BP + -0x14]
  018c:01be  MOV SP,BP
  018c:01c0  POP BP
  018c:01c1  RET 0x8

FUN_018c_01c4:
  018c:01c4  PUSH BP
  018c:01c5  MOV BP,SP
  018c:01c7  SUB SP,0x14
  018c:01ca  LES BX,[BP + 0x4]
  018c:01cd  LES BX,ES:[BX + 0x1a]
  018c:01d1  MOV word ptr [BP + -0x4],BX
  018c:01d4  MOV word ptr [BP + -0x2],ES
  018c:01d7  CMP word ptr ES:[BX + 0x17],0x1
  018c:01dc  JNC 0x018c:01e1
  018c:01de  JMP 0x018c:02b2
  018c:01e1  LES BX,[BP + 0x4]
  018c:01e4  LES AX,ES:[BX + 0x60]
  018c:01e8  MOV word ptr [BP + -0x8],AX
  018c:01eb  MOV word ptr [BP + -0x6],ES
  018c:01ee  LES BX,[BP + -0x4]
  018c:01f1  LEA AX,[BX + 0xf]
  018c:01f4  PUSH ES
  018c:01f5  PUSH ES
  018c:01f6  LES BX,[BP + -0x4]
  018c:01f9  ADD AX,word ptr ES:[BX + 0x13]
  018c:01fd  POP CX
  018c:01fe  MOV word ptr [BP + -0xc],AX
  018c:0201  MOV word ptr [BP + -0xa],CX
  018c:0204  MOV AL,0x0
  018c:0206  MOV byte ptr [BP + -0x13],AL
  018c:0209  MOV byte ptr [BP + -0x14],AL
  018c:020c  POP CX
  018c:020d  LES BX,[BP + -0x4]
  018c:0210  MOV AX,word ptr ES:[BX + 0x17]
  018c:0214  DEC AX
  018c:0215  MOV CL,byte ptr [BP + -0x14]
  018c:0218  MOV CH,0x0
  018c:021a  CMP AX,CX
  018c:021c  JNC 0x018c:0221
  018c:021e  JMP 0x018c:02a6
  018c:0221  MOV AX,CX
  018c:0223  MOV CL,0x5
  018c:0225  MUL CL
  018c:0227  LES BX,[BP + -0x8]
  018c:022a  MOV SI,AX
  018c:022c  LES DX,ES:[BX + SI + 0x1]
  018c:0230  MOV word ptr [BP + -0x10],DX
  018c:0233  MOV word ptr [BP + -0xe],ES
  018c:0236  MOV AL,byte ptr [BP + -0x13]
  018c:0239  MOV BL,0x6
  018c:023b  MUL BL
  018c:023d  MOV DI,DX
  018c:023f  MOV CX,word ptr ES:[DI + 0x3]
  018c:0243  XCHG AX,SI
  018c:0244  LES BX,[BP + -0xc]
  018c:0247  MOV word ptr ES:[BX + SI],CX
  018c:024a  PUSH ES
  018c:024b  LES DI,[BP + -0x4]
  018c:024e  MOV CX,word ptr ES:[DI + 0x8]
  018c:0252  MOV DX,word ptr ES:[DI + 0xa]
  018c:0256  POP ES
  018c:0257  MOV word ptr ES:[BX + SI + 0x2],CX
  018c:025b  MOV word ptr ES:[BX + SI + 0x4],DX
  018c:025f  LES DI,[BP + -0x4]
  018c:0262  LES BX,ES:[DI]
  018c:0265  PUSH ES
  018c:0266  PUSH BX
  018c:0267  LES BX,[BP + -0x4]
  018c:026a  PUSH word ptr ES:[BX + 0x6]
  018c:026e  PUSH word ptr ES:[BX + 0x4]
  018c:0272  LEA CX,[BX + 0x8]
  018c:0275  PUSH ES
  018c:0276  PUSH CX
  018c:0277  MOV DI,AX
  018c:0279  LES BX,[BP + -0x8]
  018c:027c  LES BX,ES:[BX + DI + 0x1]
  018c:0280  PUSH ES
  018c:0281  PUSH BX
  018c:0282  LES BX,[BP + -0xc]
  018c:0285  LEA AX,[BX + SI]
  018c:0287  PUSH ES
  018c:0288  PUSH AX
  018c:0289  CALLF 0x01f3:0048
  018c:028e  MOV word ptr [BP + -0x12],AX
  018c:0291  CMP AX,-0x1
  018c:0294  JG 0x018c:029b
  018c:0296  MOV AX,0xfee5
  018c:0299  JMP 0x018c:02b5
  018c:029b  INC byte ptr [BP + -0x13]
  018c:029e  INC byte ptr [BP + -0x14]
  018c:02a1  JZ 0x018c:02a6
  018c:02a3  JMP 0x018c:020d
  018c:02a6  MOV AL,byte ptr [BP + -0x13]
  018c:02a9  MOV AH,0x0
  018c:02ab  LES BX,[BP + -0x4]
  018c:02ae  MOV word ptr ES:[BX + 0x17],AX
  018c:02b2  MOV AX,0x2
  018c:02b5  MOV SP,BP
  018c:02b7  POP BP
  018c:02b8  RET 0x4

FUN_018c_02bb:
  018c:02bb  PUSH BP
  018c:02bc  MOV BP,SP
  018c:02be  SUB SP,0x10
  018c:02c1  LES BX,[BP + 0x4]
  018c:02c4  LES BX,ES:[BX + 0x1a]
  018c:02c8  MOV word ptr [BP + -0x4],BX
  018c:02cb  MOV word ptr [BP + -0x2],ES
  018c:02ce  CMP word ptr ES:[BX + 0x1b],0x0
  018c:02d3  JNZ 0x018c:02d8
  018c:02d5  JMP 0x018c:03fd
  018c:02d8  LES BX,[BP + -0x4]
  018c:02db  MOV AX,word ptr ES:[BX + 0x1b]
  018c:02df  MOV CX,0x1a
  018c:02e2  MUL CX
  018c:02e4  MOV CX,0x200
  018c:02e7  ADD AX,CX
  018c:02e9  DEC AX
  018c:02ea  XOR DX,DX
  018c:02ec  DIV CX
  018c:02ee  MUL CX
  018c:02f0  MOV word ptr ES:[BX + 0xc],AX
  018c:02f4  LES BX,ES:[BX]
  018c:02f7  PUSH ES
  018c:02f8  PUSH BX
  018c:02f9  LES BX,[BP + -0x4]
  018c:02fc  PUSH word ptr ES:[BX + 0x6]
  018c:0300  PUSH word ptr ES:[BX + 0x4]
  018c:0304  LEA AX,[BX + 0x8]
  018c:0307  PUSH ES
  018c:0308  PUSH AX
  018c:0309  LES BX,[BP + 0x4]
  018c:030c  LES BX,ES:[BX + 0x74]
  018c:0310  PUSH ES
  018c:0311  PUSH BX
  018c:0312  LES BX,[BP + -0x4]
  018c:0315  LEA AX,[BX + 0xc]
  018c:0318  PUSH ES
  018c:0319  PUSH AX
  018c:031a  CALLF 0x01f3:0048
  018c:031f  MOV word ptr [BP + -0xe],AX
  018c:0322  CMP AX,-0x1
  018c:0325  JG 0x018c:032a
  018c:0327  JMP 0x018c:03f0
  018c:032a  LES BX,[BP + -0x4]
  018c:032d  CMP word ptr ES:[BX + 0x1f],0x1
  018c:0332  JNC 0x018c:033a
  018c:0334  MOV AX,0xfed3
  018c:0337  JMP 0x018c:0400
  018c:033a  LES BX,[BP + 0x4]
  018c:033d  LES AX,ES:[BX + 0x88]
  018c:0342  MOV word ptr [BP + -0x8],AX
  018c:0345  MOV word ptr [BP + -0x6],ES
  018c:0348  LES BX,[BP + -0x4]
  018c:034b  LEA AX,[BX + 0xf]
  018c:034e  PUSH ES
  018c:034f  PUSH ES
  018c:0350  LES BX,[BP + -0x4]
  018c:0353  ADD AX,word ptr ES:[BX + 0x11]
  018c:0357  POP CX
  018c:0358  MOV word ptr [BP + -0xc],AX
  018c:035b  MOV word ptr [BP + -0xa],CX
  018c:035e  MOV byte ptr [BP + -0xf],0x0
  018c:0362  POP CX
  018c:0363  LES BX,[BP + -0x4]
  018c:0366  MOV AX,word ptr ES:[BX + 0x1f]
  018c:036a  DEC AX
  018c:036b  MOV CL,byte ptr [BP + -0xf]
  018c:036e  MOV CH,0x0
  018c:0370  CMP AX,CX
  018c:0372  JNC 0x018c:0377
  018c:0374  JMP 0x018c:03fd
  018c:0377  MOV AX,CX
  018c:0379  MOV CL,0x8
  018c:037b  MUL CL
  018c:037d  MOV SI,AX
  018c:037f  LES BX,[BP + -0x8]
  018c:0382  MOV DX,word ptr ES:[BX + SI + 0x6]
  018c:0386  LES BX,[BP + -0xc]
  018c:0389  MOV word ptr ES:[BX + SI + 0x6],DX
  018c:038d  MOV word ptr ES:[BX + SI],DX
  018c:0390  PUSH ES
  018c:0391  LES DI,[BP + -0x4]
  018c:0394  MOV DX,word ptr ES:[DI + 0x8]
  018c:0398  MOV AX,word ptr ES:[DI + 0xa]
  018c:039c  POP ES
  018c:039d  MOV word ptr ES:[BX + SI + 0x2],DX
  018c:03a1  MOV word ptr ES:[BX + SI + 0x4],AX
  018c:03a5  LES DI,[BP + -0x4]
  018c:03a8  LES BX,ES:[DI]
  018c:03ab  PUSH ES
  018c:03ac  PUSH BX
  018c:03ad  LES BX,[BP + -0x4]
  018c:03b0  PUSH word ptr ES:[BX + 0x6]
  018c:03b4  PUSH word ptr ES:[BX + 0x4]
  018c:03b8  LEA AX,[BX + 0x8]
  018c:03bb  PUSH ES
  018c:03bc  PUSH AX
  018c:03bd  LES BX,[BP + -0x8]
  018c:03c0  LES BX,ES:[BX + SI]
  018c:03c3  PUSH ES
  018c:03c4  PUSH BX
  018c:03c5  LES BX,[BP + -0xc]
  018c:03c8  LEA AX,[BX + SI]
  018c:03ca  PUSH ES
  018c:03cb  PUSH AX
  018c:03cc  CALLF 0x01f3:0048
  018c:03d1  MOV word ptr [BP + -0xe],AX
  018c:03d4  MOV AL,byte ptr [BP + -0xf]
  018c:03d7  MOV CL,0x8
  018c:03d9  MUL CL
  018c:03db  LES BX,[BP + -0x8]
  018c:03de  MOV SI,AX
  018c:03e0  MOV CX,word ptr ES:[BX + SI + 0x4]
  018c:03e4  LES BX,[BP + -0xc]
  018c:03e7  MOV word ptr ES:[BX + SI],CX
  018c:03ea  CMP word ptr [BP + -0xe],-0x1
  018c:03ee  JG 0x018c:03f5
  018c:03f0  MOV AX,0xfee5
  018c:03f3  JMP 0x018c:0400
  018c:03f5  INC byte ptr [BP + -0xf]
  018c:03f8  JZ 0x018c:03fd
  018c:03fa  JMP 0x018c:0363
  018c:03fd  MOV AX,0x2
  018c:0400  MOV SP,BP
  018c:0402  POP BP
  018c:0403  RET 0x4

FUN_018c_0406:
  018c:0406  PUSH BP
  018c:0407  MOV BP,SP
  018c:0409  SUB SP,0xa
  018c:040c  LES BX,[BP + 0x4]
  018c:040f  LES BX,ES:[BX + 0x1a]
  018c:0413  MOV word ptr [BP + -0x4],BX
  018c:0416  MOV word ptr [BP + -0x2],ES
  018c:0419  MOV AX,word ptr ES:[BX + 0x8]
  018c:041d  MOV DX,word ptr ES:[BX + 0xa]
  018c:0421  MOV word ptr [BP + -0x8],AX
  018c:0424  MOV word ptr [BP + -0x6],DX
  018c:0427  MOV AX,0x0
  018c:042a  MOV word ptr ES:[BX + 0x8],AX
  018c:042e  MOV word ptr ES:[BX + 0xa],AX
  018c:0432  MOV AX,word ptr ES:[BX + 0xf]
  018c:0436  MOV word ptr ES:[BX + 0xc],AX
  018c:043a  LES BX,ES:[BX]
  018c:043d  PUSH ES
  018c:043e  PUSH BX
  018c:043f  LES BX,[BP + -0x4]
  018c:0442  PUSH word ptr ES:[BX + 0x6]
  018c:0446  PUSH word ptr ES:[BX + 0x4]
  018c:044a  LEA AX,[BX + 0x8]
  018c:044d  PUSH ES
  018c:044e  PUSH AX
  018c:044f  LES BX,[BP + -0x4]
  018c:0452  LEA AX,[BX + 0xf]
  018c:0455  PUSH ES
  018c:0456  PUSH AX
  018c:0457  LES BX,[BP + -0x4]
  018c:045a  LEA AX,[BX + 0xc]
  018c:045d  PUSH ES
  018c:045e  PUSH AX
  018c:045f  CALLF 0x01f3:0048
  018c:0464  MOV word ptr [BP + -0xa],AX
  018c:0467  MOV CX,word ptr [BP + -0x8]
  018c:046a  MOV DX,word ptr [BP + -0x6]
  018c:046d  LES BX,[BP + -0x4]
  018c:0470  MOV word ptr ES:[BX + 0x8],CX
  018c:0474  MOV word ptr ES:[BX + 0xa],DX
  018c:0478  CMP AX,-0x1
  018c:047b  JG 0x018c:0482
  018c:047d  MOV AX,0xfee5
  018c:0480  JMP 0x018c:0485
  018c:0482  MOV AX,0x2
  018c:0485  MOV SP,BP
  018c:0487  POP BP
  018c:0488  RET 0x4

FUN_018c_048b:
  018c:048b  PUSH BP
  018c:048c  MOV BP,SP
  018c:048e  SUB SP,0x3c
  018c:0491  LES BX,[BP + 0x14]
  018c:0494  LES AX,ES:[BX + 0x1a]
  018c:0498  MOV word ptr [BP + -0x14],AX
  018c:049b  MOV word ptr [BP + -0x12],ES
  018c:049e  LES BX,[BP + 0x14]
  018c:04a1  LES AX,ES:[BX + 0x74]
  018c:04a5  MOV word ptr [BP + -0x8],AX
  018c:04a8  MOV word ptr [BP + -0x6],ES
  018c:04ab  LES BX,[BP + 0x14]
  018c:04ae  LES AX,ES:[BX + 0x88]
  018c:04b3  MOV word ptr [BP + -0x10],AX
  018c:04b6  MOV word ptr [BP + -0xe],ES
  018c:04b9  LES BX,[BP + 0x10]
  018c:04bc  PUSH ES
  018c:04bd  PUSH BX
  018c:04be  LEA AX,[BP + -0x28]
  018c:04c1  PUSH SS
  018c:04c2  PUSH AX
  018c:04c3  CALLF 0x01ca:0002
  018c:04c8  LES BX,[BP + 0x14]
  018c:04cb  PUSH ES
  018c:04cc  PUSH BX
  018c:04cd  MOV AX,0x0
  018c:04d0  PUSH DS
  018c:04d1  PUSH AX
  018c:04d2  MOV AL,0x57
  018c:04d4  PUSH AX
  018c:04d5  LEA AX,[BP + -0x32]
  018c:04d8  PUSH SS
  018c:04d9  PUSH AX
  018c:04da  CALLF 0x0019:0239
  018c:04df  MOV word ptr [BP + -0x3c],AX
  018c:04e2  CMP AX,-0x1
  018c:04e5  JG 0x018c:04ea
  018c:04e7  JMP 0x018c:090c
  018c:04ea  LES BX,[BP + -0x10]
  018c:04ed  MOV AX,word ptr ES:[BX + 0x4]
  018c:04f1  CMP AX,word ptr [BP + -0x32]
  018c:04f4  JBE 0x018c:04f9
  018c:04f6  MOV word ptr [BP + -0x32],AX
  018c:04f9  LES BX,[BP + 0x14]
  018c:04fc  LEA BX,[BX + 0x88]
  018c:0500  MOV word ptr [BP + -0x30],BX
  018c:0503  MOV word ptr [BP + -0x2e],ES
  018c:0506  LEA AX,[BP + -0xc]
  018c:0509  PUSH SS
  018c:050a  PUSH AX
  018c:050b  MOV AX,word ptr ES:[BX + 0x8]
  018c:050f  MOV CX,0x8
  018c:0512  MUL CX
  018c:0514  MOV DX,0x0
  018c:0517  PUSH DX
  018c:0518  PUSH AX
  018c:0519  MOV AX,0x0
  018c:051c  PUSH AX
  018c:051d  CALLF 0x01fa:0087
  018c:0522  MOV word ptr [BP + -0x3c],AX
  018c:0525  CMP AX,-0x1
  018c:0528  JLE 0x018c:0570
  018c:052a  LES BX,[BP + -0x30]
  018c:052d  MOV AX,word ptr ES:[BX + 0x8]
  018c:0531  MOV CX,0x8
  018c:0534  MUL CX
  018c:0536  MOV CX,AX
  018c:0538  MOV AL,0x0
  018c:053a  LES DI,[BP + -0xc]
  018c:053d  CLD
  018c:053e  STOSB.REP ES:DI
  018c:0540  LEA AX,[BP + -0x4]
  018c:0543  PUSH SS
  018c:0544  PUSH AX
  018c:0545  MOV AX,word ptr [BP + -0x28]
  018c:0548  MOV CX,0x1a
  018c:054b  MUL CX
  018c:054d  MOV DX,0x0
  018c:0550  PUSH DX
  018c:0551  PUSH AX
  018c:0552  MOV AX,0x0
  018c:0555  PUSH AX
  018c:0556  CALLF 0x01fa:0087
  018c:055b  MOV word ptr [BP + -0x3c],AX
  018c:055e  CMP AX,-0x1
  018c:0561  JG 0x018c:0576
  018c:0563  LES BX,[BP + -0xc]
  018c:0566  PUSH ES
  018c:0567  PUSH BX
  018c:0568  CALLF 0x01fa:0090
  018c:056d  MOV word ptr [BP + -0x3c],AX
  018c:0570  MOV AX,0xfe87
  018c:0573  JMP 0x018c:090c
  018c:0576  MOV AX,word ptr [BP + -0x28]
  018c:0579  MOV CX,0x1a
  018c:057c  MUL CX
  018c:057e  MOV CX,AX
  018c:0580  MOV AL,0x0
  018c:0582  LES DI,[BP + -0x4]
  018c:0585  CLD
  018c:0586  STOSB.REP ES:DI
  018c:0588  MOV AX,0x0
  018c:058b  LES BX,[BP + 0x4]
  018c:058e  MOV word ptr ES:[BX],AX
  018c:0591  MOV word ptr [BP + -0x1a],AX
  018c:0594  LES BX,[BP + 0x8]
  018c:0597  MOV word ptr ES:[BX],AX
  018c:059a  LES BX,[BP + 0x10]
  018c:059d  PUSH ES
  018c:059e  PUSH BX
  018c:059f  CALLF 0x01be:0002
  018c:05a4  LES BX,[BP + 0x10]
  018c:05a7  PUSH ES
  018c:05a8  PUSH BX
  018c:05a9  LEA AX,[BP + -0x22]
  018c:05ac  PUSH SS
  018c:05ad  PUSH AX
  018c:05ae  CALLF 0x01bc:0002
  018c:05b3  MOV word ptr [BP + -0x3c],AX
  018c:05b6  MOV AX,0x2
  018c:05b9  CMP word ptr [BP + -0x3c],AX
  018c:05bc  JZ 0x018c:05c1
  018c:05be  JMP 0x018c:06d2
  018c:05c1  LES BX,[BP + -0x22]
  018c:05c4  LES BX,ES:[BX]
  018c:05c7  MOV word ptr [BP + -0x26],BX
  018c:05ca  MOV word ptr [BP + -0x24],ES
  018c:05cd  MOV CL,byte ptr ES:[BX + 0x5]
  018c:05d1  CMP CL,AL
  018c:05d3  JZ 0x018c:05da
  018c:05d5  CMP CL,0x5
  018c:05d8  JNZ 0x018c:05a4
  018c:05da  LES BX,[BP + -0x26]
  018c:05dd  PUSH ES
  018c:05de  PUSH BX
  018c:05df  MOV AX,0x0
  018c:05e2  MOV DX,AX
  018c:05e4  PUSH DX
  018c:05e5  PUSH AX
  018c:05e6  MOV AL,0x1
  018c:05e8  PUSH AX
  018c:05e9  MOV AL,0xff
  018c:05eb  PUSH AX
  018c:05ec  CALLF 0x0130:0002
  018c:05f1  MOV word ptr [BP + -0x2c],BX
  018c:05f4  MOV word ptr [BP + -0x2a],ES
  018c:05f7  MOV AX,word ptr ES:[BX + 0xe]
  018c:05fb  MOV word ptr [BP + -0x1e],AX
  018c:05fe  LES BX,[BP + 0x8]
  018c:0601  MOV CX,word ptr ES:[BX]
  018c:0604  LES DI,[BP + 0xc]
  018c:0607  CLD
  018c:0608  MOV DX,CX
  018c:060a  JCXZ 0x018c:0612
  018c:060c  SCASW.REPNE ES:DI
  018c:060e  JNZ 0x018c:0608
  018c:0610  SUB DX,CX
  018c:0612  DEC DX
  018c:0613  MOV word ptr [BP + -0x1c],DX
  018c:0616  CMP DX,-0x1
  018c:0619  JZ 0x018c:061e
  018c:061b  JMP 0x018c:06be
  018c:061e  LES BX,[BP + 0x8]
  018c:0621  MOV CX,word ptr ES:[BX]
  018c:0624  MOV word ptr [BP + -0x1c],CX
  018c:0627  INC word ptr ES:[BX]
  018c:062a  SHL CX,0x1
  018c:062c  MOV SI,CX
  018c:062e  LES BX,[BP + 0xc]
  018c:0631  MOV word ptr ES:[BX + SI],AX
  018c:0634  MOV CX,word ptr [BP + -0x32]
  018c:0637  SUB CX,word ptr [BP + -0x1a]
  018c:063a  MOV DX,0x1a
  018c:063d  MUL DX
  018c:063f  MOV SI,AX
  018c:0641  LES BX,[BP + -0x8]
  018c:0644  CMP CX,word ptr ES:[BX + SI + 0x18]
  018c:0648  JNC 0x018c:0655
  018c:064a  MOV word ptr [BP + -0x1a],0x0
  018c:064f  LES BX,[BP + 0x4]
  018c:0652  INC word ptr ES:[BX]
  018c:0655  MOV AX,word ptr [BP + -0x1e]
  018c:0658  MOV CX,0x1a
  018c:065b  MUL CX
  018c:065d  PUSH AX
  018c:065e  MOV AX,word ptr [BP + -0x1c]
  018c:0661  MUL CX
  018c:0663  LES BX,[BP + -0x8]
  018c:0666  POP SI
  018c:0667  LEA SI,[BX + SI]
  018c:0669  PUSH ES
  018c:066a  LES BX,[BP + -0x4]
  018c:066d  MOV DI,AX
  018c:066f  LEA DI,[BX + DI]
  018c:0671  PUSH DS
  018c:0672  MOV DS,word ptr [BP + -0x3e]
  018c:0675  CLD
  018c:0676  MOVSB.REP ES:DI,SI
  018c:0678  POP DS
  018c:0679  POP CX
  018c:067a  MOV AX,word ptr [BP + -0x1c]
  018c:067d  MOV CX,0x1a
  018c:0680  MUL CX
  018c:0682  MOV SI,AX
  018c:0684  LES BX,[BP + -0x4]
  018c:0687  MOV word ptr ES:[BX + SI + 0x16],0x1
  018c:068d  LES DI,[BP + 0x4]
  018c:0690  MOV CX,word ptr ES:[DI]
  018c:0693  LES BX,[BP + -0x4]
  018c:0696  MOV word ptr ES:[BX + SI],CX
  018c:0699  MOV AX,word ptr [BP + -0x1a]
  018c:069c  MOV word ptr ES:[BX + SI + 0x2],AX
  018c:06a0  ADD AX,word ptr ES:[BX + SI + 0x18]
  018c:06a4  MOV word ptr [BP + -0x1a],AX
  018c:06a7  XCHG AX,CX
  018c:06a8  MOV CX,0x8
  018c:06ab  MUL CX
  018c:06ad  MOV SI,AX
  018c:06af  MOV AX,word ptr [BP + -0x1a]
  018c:06b2  LES BX,[BP + -0xc]
  018c:06b5  MOV word ptr ES:[BX + SI + 0x6],AX
  018c:06b9  MOV word ptr ES:[BX + SI],AX
  018c:06bc  JMP 0x018c:06cf
  018c:06be  MOV AX,word ptr [BP + -0x1c]
  018c:06c1  MOV CX,0x1a
  018c:06c4  MUL CX
  018c:06c6  MOV SI,AX
  018c:06c8  LES BX,[BP + -0x4]
  018c:06cb  INC word ptr ES:[BX + SI + 0x16]
  018c:06cf  JMP 0x018c:05a4
  018c:06d2  LES BX,[BP + 0x4]
  018c:06d5  INC word ptr ES:[BX]
  018c:06d8  LES BX,[BP + 0x8]
  018c:06db  MOV AX,word ptr ES:[BX]
  018c:06de  MOV CX,0x1a
  018c:06e1  MUL CX
  018c:06e3  MOV word ptr [BP + -0x34],AX
  018c:06e6  LES BX,[BP + -0x14]
  018c:06e9  LES BX,ES:[BX]
  018c:06ec  PUSH ES
  018c:06ed  PUSH BX
  018c:06ee  LES BX,[BP + -0x14]
  018c:06f1  PUSH word ptr ES:[BX + 0x6]
  018c:06f5  PUSH word ptr ES:[BX + 0x4]
  018c:06f9  LEA AX,[BX + 0x8]
  018c:06fc  PUSH ES
  018c:06fd  PUSH AX
  018c:06fe  LES BX,[BP + -0x4]
  018c:0701  PUSH ES
  018c:0702  PUSH BX
  018c:0703  LEA AX,[BP + -0x34]
  018c:0706  PUSH SS
  018c:0707  PUSH AX
  018c:0708  CALLF 0x01f3:0048
  018c:070d  MOV word ptr [BP + -0x3c],AX
  018c:0710  CMP AX,-0x1
  018c:0713  JG 0x018c:071a
  018c:0715  MOV word ptr [BP + -0x3c],0xfee5
  018c:071a  LES BX,[BP + -0x14]
  018c:071d  MOV AX,word ptr ES:[BX + 0x8]
  018c:0721  MOV DX,word ptr ES:[BX + 0xa]
  018c:0725  MOV CX,0x200
  018c:0728  MOV DI,0x0
  018c:072b  CALLF 0x01fc:0000
  018c:0730  ADD AX,0x1
  018c:0733  ADC DX,0x0
  018c:0736  MOV CX,0x200
  018c:0739  MOV DI,0x0
  018c:073c  CALLF 0x01fc:0050
  018c:0741  LES BX,[BP + -0x14]
  018c:0744  MOV word ptr ES:[BX + 0x8],AX
  018c:0748  MOV word ptr ES:[BX + 0xa],DX
  018c:074c  CMP word ptr [BP + -0x3c],-0x1
  018c:0750  JLE 0x018c:076c
  018c:0752  LES BX,ES:[BX]
  018c:0755  PUSH ES
  018c:0756  PUSH BX
  018c:0757  LES BX,[BP + -0x14]
  018c:075a  PUSH word ptr ES:[BX + 0x6]
  018c:075e  PUSH word ptr ES:[BX + 0x4]
  018c:0762  PUSH DX
  018c:0763  PUSH AX
  018c:0764  CALLF 0x01f3:0063
  018c:0769  MOV word ptr [BP + -0x3c],AX
  018c:076c  MOV AX,0x0
  018c:076f  MOV word ptr [BP + -0x1c],AX
  018c:0772  MOV word ptr [BP + -0x16],AX
  018c:0775  LES BX,[BP + 0x4]
  018c:0778  MOV AX,word ptr [BP + -0x16]
  018c:077b  CMP word ptr ES:[BX],AX
  018c:077e  JA 0x018c:0783
  018c:0780  JMP 0x018c:084b
  018c:0783  CMP word ptr [BP + -0x3c],-0x1
  018c:0787  JG 0x018c:078c
  018c:0789  JMP 0x018c:084b
  018c:078c  MOV CX,0x8
  018c:078f  MUL CX
  018c:0791  LES BX,[BP + -0x14]
  018c:0794  MOV CX,word ptr ES:[BX + 0x8]
  018c:0798  MOV DX,word ptr ES:[BX + 0xa]
  018c:079c  MOV SI,AX
  018c:079e  LES BX,[BP + -0xc]
  018c:07a1  MOV word ptr ES:[BX + SI + 0x2],CX
  018c:07a5  MOV word ptr ES:[BX + SI + 0x4],DX
  018c:07a9  LES BX,[BP + 0x8]
  018c:07ac  MOV AX,word ptr [BP + -0x1c]
  018c:07af  CMP word ptr ES:[BX],AX
  018c:07b2  JA 0x018c:07b7
  018c:07b4  JMP 0x018c:0845
  018c:07b7  MOV CX,0x1a
  018c:07ba  MUL CX
  018c:07bc  LES BX,[BP + -0x4]
  018c:07bf  MOV SI,AX
  018c:07c1  MOV DX,word ptr ES:[BX + SI]
  018c:07c4  CMP DX,word ptr [BP + -0x16]
  018c:07c7  JNZ 0x018c:0845
  018c:07c9  CMP word ptr [BP + -0x3c],-0x1
  018c:07cd  JLE 0x018c:0845
  018c:07cf  MOV DI,word ptr [BP + -0x1c]
  018c:07d2  SHL DI,0x1
  018c:07d4  LES BX,[BP + 0xc]
  018c:07d7  MOV DX,word ptr ES:[BX + DI]
  018c:07da  MOV word ptr [BP + -0x1e],DX
  018c:07dd  XCHG AX,DX
  018c:07de  MUL CX
  018c:07e0  LES BX,[BP + -0x8]
  018c:07e3  MOV DI,AX
  018c:07e5  MOV DX,word ptr ES:[BX + DI]
  018c:07e8  MOV word ptr [BP + -0x18],DX
  018c:07eb  LES BX,[BP + -0x4]
  018c:07ee  MOV BX,word ptr ES:[BX + SI + 0x18]
  018c:07f2  MOV word ptr [BP + -0x34],BX
  018c:07f5  LES BX,[BP + -0x14]
  018c:07f8  LES BX,ES:[BX]
  018c:07fb  PUSH ES
  018c:07fc  PUSH BX
  018c:07fd  LES BX,[BP + -0x14]
  018c:0800  PUSH word ptr ES:[BX + 0x6]
  018c:0804  PUSH word ptr ES:[BX + 0x4]
  018c:0808  LEA BX,[BX + 0x8]
  018c:080b  PUSH ES
  018c:080c  PUSH BX
  018c:080d  XCHG AX,DX
  018c:080e  MOV DX,0x8
  018c:0811  MUL DX
  018c:0813  LES BX,[BP + -0x8]
  018c:0816  MOV CX,word ptr ES:[BX + DI + 0x2]
  018c:081a  MOV SI,AX
  018c:081c  LES BX,[BP + -0x10]
  018c:081f  ADD CX,word ptr ES:[BX + SI]
  018c:0822  MOV AX,word ptr ES:[BX + SI + 0x2]
  018c:0826  PUSH AX
  018c:0827  PUSH CX
  018c:0828  LEA AX,[BP + -0x34]
  018c:082b  PUSH SS
  018c:082c  PUSH AX
  018c:082d  CALLF 0x01f3:0048
  018c:0832  MOV word ptr [BP + -0x3c],AX
  018c:0835  CMP AX,-0x1
  018c:0838  JG 0x018c:083f
  018c:083a  MOV word ptr [BP + -0x3c],0xfee5
  018c:083f  INC word ptr [BP + -0x1c]
  018c:0842  JMP 0x018c:07a9
  018c:0845  INC word ptr [BP + -0x16]
  018c:0848  JMP 0x018c:0775
  018c:084b  MOV CX,0x34
  018c:084e  LES BX,[BP + -0x14]
  018c:0851  MOV word ptr ES:[BX + 0x11],CX
  018c:0855  LES SI,[BP + 0x4]
  018c:0858  MOV AX,word ptr ES:[SI]
  018c:085b  MOV DX,0x8
  018c:085e  MUL DX
  018c:0860  ADD AX,CX
  018c:0862  LES BX,[BP + -0x14]
  018c:0865  MOV word ptr ES:[BX + 0x13],AX
  018c:0869  MOV AX,word ptr ES:[BX + 0x8]
  018c:086d  MOV DX,word ptr ES:[BX + 0xa]
  018c:0871  MOV word ptr [BP + -0x38],AX
  018c:0874  MOV word ptr [BP + -0x36],DX
  018c:0877  MOV DX,0x0
  018c:087a  MOV word ptr ES:[BX + 0x8],CX
  018c:087e  MOV word ptr ES:[BX + 0xa],DX
  018c:0882  MOV word ptr [BP + -0x16],0x0
  018c:0887  LES BX,[BP + 0x4]
  018c:088a  MOV AX,word ptr [BP + -0x16]
  018c:088d  CMP word ptr ES:[BX],AX
  018c:0890  JBE 0x018c:08d3
  018c:0892  CMP word ptr [BP + -0x3c],-0x1
  018c:0896  JLE 0x018c:08d3
  018c:0898  MOV CX,0x8
  018c:089b  MOV word ptr [BP + -0x34],CX
  018c:089e  LES BX,[BP + -0x14]
  018c:08a1  LES BX,ES:[BX]
  018c:08a4  PUSH ES
  018c:08a5  PUSH BX
  018c:08a6  LES BX,[BP + -0x14]
  018c:08a9  PUSH word ptr ES:[BX + 0x6]
  018c:08ad  PUSH word ptr ES:[BX + 0x4]
  018c:08b1  LEA DX,[BX + 0x8]
  018c:08b4  PUSH ES
  018c:08b5  PUSH DX
  018c:08b6  MUL CX
  018c:08b8  MOV SI,AX
  018c:08ba  LES BX,[BP + -0xc]
  018c:08bd  LEA AX,[BX + SI]
  018c:08bf  PUSH ES
  018c:08c0  PUSH AX
  018c:08c1  LEA AX,[BP + -0x34]
  018c:08c4  PUSH SS
  018c:08c5  PUSH AX
  018c:08c6  CALLF 0x01f3:0048
  018c:08cb  MOV word ptr [BP + -0x3c],AX
  018c:08ce  INC word ptr [BP + -0x16]
  018c:08d1  JMP 0x018c:0887
  018c:08d3  MOV AX,word ptr [BP + -0x38]
  018c:08d6  MOV DX,word ptr [BP + -0x36]
  018c:08d9  LES BX,[BP + -0x14]
  018c:08dc  MOV word ptr ES:[BX + 0x8],AX
  018c:08e0  MOV word ptr ES:[BX + 0xa],DX
  018c:08e4  LES BX,[BP + -0xc]
  018c:08e7  PUSH ES
  018c:08e8  PUSH BX
  018c:08e9  CALLF 0x01fa:0090
  018c:08ee  MOV word ptr [BP + -0x3a],AX
  018c:08f1  LES BX,[BP + -0x4]
  018c:08f4  PUSH ES
  018c:08f5  PUSH BX
  018c:08f6  CALLF 0x01fa:0090
  018c:08fb  MOV word ptr [BP + -0x3a],AX
  018c:08fe  CMP word ptr [BP + -0x3c],-0x1
  018c:0902  JG 0x018c:0909
  018c:0904  MOV word ptr [BP + -0x3c],0xfee5
  018c:0909  MOV AX,word ptr [BP + -0x3c]
  018c:090c  MOV SP,BP
  018c:090e  POP BP
  018c:090f  RET 0x14

FUN_018c_0912:
  018c:0912  PUSH BP
  018c:0913  MOV BP,SP
  018c:0915  SUB SP,0x3c
  018c:0918  LES BX,[BP + 0x12]
  018c:091b  LES AX,ES:[BX + 0x1a]
  018c:091f  MOV word ptr [BP + -0x8],AX
  018c:0922  MOV word ptr [BP + -0x6],ES
  018c:0925  LES BX,[BP + 0x12]
  018c:0928  LES AX,ES:[BX + 0x60]
  018c:092c  MOV word ptr [BP + -0x14],AX
  018c:092f  MOV word ptr [BP + -0x12],ES
  018c:0932  MOV byte ptr [BP + -0x3b],0x3
  018c:0936  LES BX,[BP + 0x12]
  018c:0939  PUSH ES
  018c:093a  PUSH BX
  018c:093b  MOV AX,0xf
  018c:093e  PUSH DS
  018c:093f  PUSH AX
  018c:0940  MOV AL,0x57
  018c:0942  PUSH AX
  018c:0943  LEA AX,[BP + -0x32]
  018c:0946  PUSH SS
  018c:0947  PUSH AX
  018c:0948  CALLF 0x0019:0239
  018c:094d  MOV word ptr [BP + -0x3a],AX
  018c:0950  CMP AX,-0x1
  018c:0953  JLE 0x018c:09d4
  018c:0955  LES BX,[BP + -0x14]
  018c:0958  MOV AX,word ptr ES:[BX + 0x3]
  018c:095c  CMP AX,word ptr [BP + -0x32]
  018c:095f  JBE 0x018c:0964
  018c:0961  MOV word ptr [BP + -0x32],AX
  018c:0964  LES BX,[BP + 0x12]
  018c:0967  LEA BX,[BX + 0x60]
  018c:096a  MOV word ptr [BP + -0x20],BX
  018c:096d  MOV word ptr [BP + -0x1e],ES
  018c:0970  LEA AX,[BP + -0x18]
  018c:0973  PUSH SS
  018c:0974  PUSH AX
  018c:0975  MOV AX,word ptr ES:[BX + 0x8]
  018c:0979  MOV CX,0x1a
  018c:097c  MUL CX
  018c:097e  MOV DX,0x0
  018c:0981  PUSH DX
  018c:0982  PUSH AX
  018c:0983  MOV AX,0x0
  018c:0986  PUSH AX
  018c:0987  CALLF 0x01fa:0087
  018c:098c  MOV word ptr [BP + -0x3a],AX
  018c:098f  CMP AX,-0x1
  018c:0992  JLE 0x018c:09d1
  018c:0994  LES BX,[BP + -0x20]
  018c:0997  MOV AX,word ptr ES:[BX + 0x8]
  018c:099b  MOV CX,0x1a
  018c:099e  MUL CX
  018c:09a0  MOV CX,AX
  018c:09a2  MOV AL,0x0
  018c:09a4  LES DI,[BP + -0x18]
  018c:09a7  CLD
  018c:09a8  STOSB.REP ES:DI
  018c:09aa  LEA AX,[BP + -0x1c]
  018c:09ad  PUSH SS
  018c:09ae  PUSH AX
  018c:09af  LES BX,[BP + -0x20]
  018c:09b2  MOV AX,word ptr ES:[BX + 0x8]
  018c:09b6  MOV CX,0xc
  018c:09b9  MUL CX
  018c:09bb  MOV DX,0x0
  018c:09be  PUSH DX
  018c:09bf  PUSH AX
  018c:09c0  MOV AX,0x0
  018c:09c3  PUSH AX
  018c:09c4  CALLF 0x01fa:0087
  018c:09c9  MOV word ptr [BP + -0x3a],AX
  018c:09cc  CMP AX,-0x1
  018c:09cf  JG 0x018c:09d7
  018c:09d1  MOV AX,0xfe87
  018c:09d4  JMP 0x018c:0d5e
  018c:09d7  LES BX,[BP + -0x20]
  018c:09da  MOV AX,word ptr ES:[BX + 0x8]
  018c:09de  MOV CX,0xc
  018c:09e1  MUL CX
  018c:09e3  MOV CX,AX
  018c:09e5  MOV AL,0x0
  018c:09e7  LES DI,[BP + -0x1c]
  018c:09ea  CLD
  018c:09eb  STOSB.REP ES:DI
  018c:09ed  MOV AX,0xffff
  018c:09f0  MOV word ptr [BP + -0x2a],AX
  018c:09f3  MOV word ptr [BP + -0x28],AX
  018c:09f6  MOV AX,0x0
  018c:09f9  MOV word ptr [BP + -0x2c],AX
  018c:09fc  LES BX,[BP + 0x4]
  018c:09ff  MOV word ptr ES:[BX],AX
  018c:0a02  LES BX,[BP + 0xe]
  018c:0a05  PUSH ES
  018c:0a06  PUSH BX
  018c:0a07  CALLF 0x01be:0002
  018c:0a0c  LES BX,[BP + 0xe]
  018c:0a0f  PUSH ES
  018c:0a10  PUSH BX
  018c:0a11  LEA AX,[BP + -0x4]
  018c:0a14  PUSH SS
  018c:0a15  PUSH AX
  018c:0a16  CALLF 0x01bc:0002
  018c:0a1b  MOV word ptr [BP + -0x3a],AX
  018c:0a1e  CMP word ptr [BP + -0x3a],0x2
  018c:0a22  JZ 0x018c:0a27
  018c:0a24  JMP 0x018c:0ad6
  018c:0a27  LES BX,[BP + -0x4]
  018c:0a2a  LES AX,ES:[BX]
  018c:0a2d  MOV word ptr [BP + -0xc],AX
  018c:0a30  MOV word ptr [BP + -0xa],ES
  018c:0a33  MOV AX,word ptr [BP + -0x2c]
  018c:0a36  OR AX,AX
  018c:0a38  JZ 0x018c:0a48
  018c:0a3a  MOV CX,word ptr [BP + -0x32]
  018c:0a3d  SUB CX,AX
  018c:0a3f  LES BX,[BP + -0xc]
  018c:0a42  CMP CX,word ptr ES:[BX + 0x6]
  018c:0a46  JBE 0x018c:0a9e
  018c:0a48  CMP word ptr [BP + -0x3a],0x2
  018c:0a4c  JNZ 0x018c:0a9e
  018c:0a4e  LES BX,[BP + -0xc]
  018c:0a51  MOV AX,word ptr ES:[BX + 0x8]
  018c:0a55  CMP AX,word ptr [BP + -0x28]
  018c:0a58  JNC 0x018c:0a5d
  018c:0a5a  MOV word ptr [BP + -0x28],AX
  018c:0a5d  LES BX,[BP + -0xc]
  018c:0a60  MOV AX,word ptr ES:[BX + 0xa]
  018c:0a64  CMP AX,word ptr [BP + -0x2a]
  018c:0a67  JNC 0x018c:0a6c
  018c:0a69  MOV word ptr [BP + -0x2a],AX
  018c:0a6c  LES BX,[BP + 0x4]
  018c:0a6f  MOV AX,word ptr ES:[BX]
  018c:0a72  MOV CX,0xd
  018c:0a75  MUL CX
  018c:0a77  MOV SI,AX
  018c:0a79  LES BX,[BP + -0x18]
  018c:0a7c  INC word ptr ES:[BX + SI + 0xb]
  018c:0a80  LES BX,[BP + -0xc]
  018c:0a83  MOV AX,word ptr ES:[BX + 0x6]
  018c:0a87  ADD word ptr [BP + -0x2c],AX
  018c:0a8a  LES BX,[BP + 0xe]
  018c:0a8d  PUSH ES
  018c:0a8e  PUSH BX
  018c:0a8f  LEA AX,[BP + -0x4]
  018c:0a92  PUSH SS
  018c:0a93  PUSH AX
  018c:0a94  CALLF 0x01bc:0002
  018c:0a99  MOV word ptr [BP + -0x3a],AX
  018c:0a9c  JMP 0x018c:0a27
  018c:0a9e  LES BX,[BP + 0x4]
  018c:0aa1  MOV AX,word ptr ES:[BX]
  018c:0aa4  MOV CX,0xd
  018c:0aa7  MUL CX
  018c:0aa9  MOV SI,AX
  018c:0aab  LES BX,[BP + -0x18]
  018c:0aae  MOV byte ptr ES:[BX + SI],0x4
  018c:0ab2  MOV word ptr ES:[BX + SI + 0x1],CX
  018c:0ab6  MOV AX,word ptr [BP + -0x2c]
  018c:0ab9  MOV word ptr ES:[BX + SI + 0x5],AX
  018c:0abd  MOV word ptr ES:[BX + SI + 0x7],AX
  018c:0ac1  ADD AX,CX
  018c:0ac3  INC AX
  018c:0ac4  MOV word ptr ES:[BX + SI + 0x3],AX
  018c:0ac8  MOV word ptr [BP + -0x2c],0x0
  018c:0acd  LES BX,[BP + 0x4]
  018c:0ad0  INC word ptr ES:[BX]
  018c:0ad3  JMP 0x018c:0a1e
  018c:0ad6  LES BX,[BP + 0xe]
  018c:0ad9  PUSH ES
  018c:0ada  PUSH BX
  018c:0adb  CALLF 0x01be:0002
  018c:0ae0  MOV word ptr [BP + -0x22],0x0
  018c:0ae5  LES BX,[BP + 0x4]
  018c:0ae8  MOV AX,word ptr [BP + -0x22]
  018c:0aeb  CMP word ptr ES:[BX],AX
  018c:0aee  JA 0x018c:0af3
  018c:0af0  JMP 0x018c:0cc1
  018c:0af3  CMP word ptr [BP + -0x3a],-0x1
  018c:0af7  JG 0x018c:0afc
  018c:0af9  JMP 0x018c:0cc1
  018c:0afc  MOV CX,0xd
  018c:0aff  MUL CX
  018c:0b01  PUSH AX
  018c:0b02  MOV AX,word ptr [BP + -0x22]
  018c:0b05  MOV DX,0x6
  018c:0b08  MUL DX
  018c:0b0a  LES BX,[BP + -0x18]
  018c:0b0d  POP SI
  018c:0b0e  MOV DX,word ptr ES:[BX + SI + 0x3]
  018c:0b12  MOV DI,AX
  018c:0b14  LES BX,[BP + -0x1c]
  018c:0b17  MOV word ptr ES:[BX + DI],DX
  018c:0b1a  PUSH ES
  018c:0b1b  LES SI,[BP + -0x8]
  018c:0b1e  MOV DX,word ptr ES:[SI + 0x8]
  018c:0b22  MOV AX,word ptr ES:[SI + 0xa]
  018c:0b26  POP ES
  018c:0b27  MOV word ptr ES:[BX + DI + 0x2],DX
  018c:0b2b  MOV word ptr ES:[BX + DI + 0x4],AX
  018c:0b2f  MOV word ptr [BP + -0x2e],CX
  018c:0b32  LES BX,[BP + -0x8]
  018c:0b35  LES BX,ES:[BX]
  018c:0b38  PUSH ES
  018c:0b39  PUSH BX
  018c:0b3a  LES BX,[BP + -0x8]
  018c:0b3d  PUSH word ptr ES:[BX + 0x6]
  018c:0b41  PUSH word ptr ES:[BX + 0x4]
  018c:0b45  LEA AX,[BX + 0x8]
  018c:0b48  PUSH ES
  018c:0b49  PUSH AX
  018c:0b4a  MOV AX,word ptr [BP + -0x22]
  018c:0b4d  MUL CX
  018c:0b4f  MOV SI,AX
  018c:0b51  LES BX,[BP + -0x18]
  018c:0b54  LEA AX,[BX + SI]
  018c:0b56  PUSH ES
  018c:0b57  PUSH AX
  018c:0b58  LEA AX,[BP + -0x2e]
  018c:0b5b  PUSH SS
  018c:0b5c  PUSH AX
  018c:0b5d  CALLF 0x01f3:0048
  018c:0b62  MOV word ptr [BP + -0x3a],AX
  018c:0b65  MOV word ptr [BP + -0x24],0x0
  018c:0b6a  MOV AX,word ptr [BP + -0x22]
  018c:0b6d  MOV CX,0xd
  018c:0b70  MUL CX
  018c:0b72  LES BX,[BP + -0x18]
  018c:0b75  MOV SI,AX
  018c:0b77  MOV AX,word ptr ES:[BX + SI + 0xb]
  018c:0b7b  CMP AX,word ptr [BP + -0x24]
  018c:0b7e  JA 0x018c:0b83
  018c:0b80  JMP 0x018c:0c86
  018c:0b83  CMP word ptr [BP + -0x3a],-0x1
  018c:0b87  JG 0x018c:0b8c
  018c:0b89  JMP 0x018c:0c86
  018c:0b8c  LES BX,[BP + 0xe]
  018c:0b8f  PUSH ES
  018c:0b90  PUSH BX
  018c:0b91  LEA AX,[BP + -0x4]
  018c:0b94  PUSH SS
  018c:0b95  PUSH AX
  018c:0b96  CALLF 0x01bc:0002
  018c:0b9b  MOV word ptr [BP + -0x3a],AX
  018c:0b9e  LES BX,[BP + -0x4]
  018c:0ba1  LES AX,ES:[BX]
  018c:0ba4  MOV word ptr [BP + -0xc],AX
  018c:0ba7  MOV word ptr [BP + -0xa],ES
  018c:0baa  PUSH ES
  018c:0bab  PUSH AX
  018c:0bac  MOV AX,word ptr [BP + -0x28]
  018c:0baf  NEG AX
  018c:0bb1  PUSH AX
  018c:0bb2  MOV AX,word ptr [BP + -0x2a]
  018c:0bb5  NEG AX
  018c:0bb7  PUSH AX
  018c:0bb8  CALLF 0x015a:0002
  018c:0bbd  LES BX,[BP + -0xc]
  018c:0bc0  MOV AX,word ptr ES:[BX + 0x6]
  018c:0bc4  MOV word ptr [BP + -0x2e],AX
  018c:0bc7  MOV AL,byte ptr ES:[BX + 0x5]
  018c:0bcb  CMP AL,0x2
  018c:0bcd  JZ 0x018c:0bd3
  018c:0bcf  CMP AL,0x5
  018c:0bd1  JNZ 0x018c:0c46
  018c:0bd3  LES BX,[BP + -0xc]
  018c:0bd6  PUSH ES
  018c:0bd7  PUSH BX
  018c:0bd8  MOV AX,0x0
  018c:0bdb  MOV DX,AX
  018c:0bdd  PUSH DX
  018c:0bde  PUSH AX
  018c:0bdf  MOV AL,0x1
  018c:0be1  PUSH AX
  018c:0be2  MOV AL,0xff
  018c:0be4  PUSH AX
  018c:0be5  CALLF 0x0130:0002
  018c:0bea  MOV word ptr [BP + -0x10],BX
  018c:0bed  MOV word ptr [BP + -0xe],ES
  018c:0bf0  MOV AX,word ptr ES:[BX + 0xe]
  018c:0bf4  MOV word ptr [BP + -0x30],AX
  018c:0bf7  LES DI,[BP + 0xa]
  018c:0bfa  MOV CX,word ptr [BP + 0x8]
  018c:0bfd  CLD
  018c:0bfe  MOV DX,CX
  018c:0c00  JCXZ 0x018c:0c08
  018c:0c02  SCASW.REPNE ES:DI
  018c:0c04  JNZ 0x018c:0bfe
  018c:0c06  SUB DX,CX
  018c:0c08  DEC DX
  018c:0c09  LES BX,[BP + -0x10]
  018c:0c0c  MOV word ptr ES:[BX + 0xe],DX
  018c:0c10  LES BX,[BP + -0x8]
  018c:0c13  LES BX,ES:[BX]
  018c:0c16  PUSH ES
  018c:0c17  PUSH BX
  018c:0c18  LES BX,[BP + -0x8]
  018c:0c1b  PUSH word ptr ES:[BX + 0x6]
  018c:0c1f  PUSH word ptr ES:[BX + 0x4]
  018c:0c23  LEA AX,[BX + 0x8]
  018c:0c26  PUSH ES
  018c:0c27  PUSH AX
  018c:0c28  LES BX,[BP + -0xc]
  018c:0c2b  PUSH ES
  018c:0c2c  PUSH BX
  018c:0c2d  LEA AX,[BP + -0x2e]
  018c:0c30  PUSH SS
  018c:0c31  PUSH AX
  018c:0c32  CALLF 0x01f3:0048
  018c:0c37  MOV word ptr [BP + -0x3a],AX
  018c:0c3a  MOV AX,word ptr [BP + -0x30]
  018c:0c3d  LES BX,[BP + -0x10]
  018c:0c40  MOV word ptr ES:[BX + 0xe],AX
  018c:0c44  JMP 0x018c:0c70
  018c:0c46  LES BX,[BP + -0x8]
  018c:0c49  LES BX,ES:[BX]
  018c:0c4c  PUSH ES
  018c:0c4d  PUSH BX
  018c:0c4e  LES BX,[BP + -0x8]
  018c:0c51  PUSH word ptr ES:[BX + 0x6]
  018c:0c55  PUSH word ptr ES:[BX + 0x4]
  018c:0c59  LEA AX,[BX + 0x8]
  018c:0c5c  PUSH ES
  018c:0c5d  PUSH AX
  018c:0c5e  LES BX,[BP + -0xc]
  018c:0c61  PUSH ES
  018c:0c62  PUSH BX
  018c:0c63  LEA AX,[BP + -0x2e]
  018c:0c66  PUSH SS
  018c:0c67  PUSH AX
  018c:0c68  CALLF 0x01f3:0048
  018c:0c6d  MOV word ptr [BP + -0x3a],AX
  018c:0c70  LES BX,[BP + -0xc]
  018c:0c73  PUSH ES
  018c:0c74  PUSH BX
  018c:0c75  PUSH word ptr [BP + -0x28]
  018c:0c78  PUSH word ptr [BP + -0x2a]
  018c:0c7b  CALLF 0x015a:0002
  018c:0c80  INC word ptr [BP + -0x24]
  018c:0c83  JMP 0x018c:0b6a
  018c:0c86  MOV word ptr [BP + -0x2e],0x1
  018c:0c8b  CMP word ptr [BP + -0x3a],-0x1
  018c:0c8f  JLE 0x018c:0cbb
  018c:0c91  LES BX,[BP + -0x8]
  018c:0c94  LES BX,ES:[BX]
  018c:0c97  PUSH ES
  018c:0c98  PUSH BX
  018c:0c99  LES BX,[BP + -0x8]
  018c:0c9c  PUSH word ptr ES:[BX + 0x6]
  018c:0ca0  PUSH word ptr ES:[BX + 0x4]
  018c:0ca4  LEA AX,[BX + 0x8]
  018c:0ca7  PUSH ES
  018c:0ca8  PUSH AX
  018c:0ca9  LEA AX,[BP + -0x3b]
  018c:0cac  PUSH SS
  018c:0cad  PUSH AX
  018c:0cae  LEA AX,[BP + -0x2e]
  018c:0cb1  PUSH SS
  018c:0cb2  PUSH AX
  018c:0cb3  CALLF 0x01f3:0048
  018c:0cb8  MOV word ptr [BP + -0x3a],AX
  018c:0cbb  INC word ptr [BP + -0x22]
  018c:0cbe  JMP 0x018c:0ae5
  018c:0cc1  LES BX,[BP + -0x8]
  018c:0cc4  MOV AX,word ptr ES:[BX + 0x8]
  018c:0cc8  MOV DX,word ptr ES:[BX + 0xa]
  018c:0ccc  MOV word ptr [BP + -0x36],AX
  018c:0ccf  MOV word ptr [BP + -0x34],DX
  018c:0cd2  MOV AX,word ptr ES:[BX + 0x13]
  018c:0cd6  MOV DX,0x0
  018c:0cd9  MOV word ptr ES:[BX + 0x8],AX
  018c:0cdd  MOV word ptr ES:[BX + 0xa],DX
  018c:0ce1  MOV word ptr [BP + -0x22],0x0
  018c:0ce6  LES BX,[BP + 0x4]
  018c:0ce9  MOV AX,word ptr [BP + -0x22]
  018c:0cec  CMP word ptr ES:[BX],AX
  018c:0cef  JBE 0x018c:0d32
  018c:0cf1  CMP word ptr [BP + -0x3a],-0x1
  018c:0cf5  JLE 0x018c:0d32
  018c:0cf7  MOV CX,0x6
  018c:0cfa  MOV word ptr [BP + -0x2e],CX
  018c:0cfd  LES BX,[BP + -0x8]
  018c:0d00  LES BX,ES:[BX]
  018c:0d03  PUSH ES
  018c:0d04  PUSH BX
  018c:0d05  LES BX,[BP + -0x8]
  018c:0d08  PUSH word ptr ES:[BX + 0x6]
  018c:0d0c  PUSH word ptr ES:[BX + 0x4]
  018c:0d10  LEA DX,[BX + 0x8]
  018c:0d13  PUSH ES
  018c:0d14  PUSH DX
  018c:0d15  MUL CX
  018c:0d17  MOV SI,AX
  018c:0d19  LES BX,[BP + -0x1c]
  018c:0d1c  LEA AX,[BX + SI]
  018c:0d1e  PUSH ES
  018c:0d1f  PUSH AX
  018c:0d20  LEA AX,[BP + -0x2e]
  018c:0d23  PUSH SS
  018c:0d24  PUSH AX
  018c:0d25  CALLF 0x01f3:0048
  018c:0d2a  MOV word ptr [BP + -0x3a],AX
  018c:0d2d  INC word ptr [BP + -0x22]
  018c:0d30  JMP 0x018c:0ce6
  018c:0d32  MOV AX,word ptr [BP + -0x36]
  018c:0d35  MOV DX,word ptr [BP + -0x34]
  018c:0d38  LES BX,[BP + -0x8]
  018c:0d3b  MOV word ptr ES:[BX + 0x8],AX
  018c:0d3f  MOV word ptr ES:[BX + 0xa],DX
  018c:0d43  CMP word ptr [BP + -0x3a],-0x1
  018c:0d47  JG 0x018c:0d4e
  018c:0d49  MOV word ptr [BP + -0x3a],0xfee5
  018c:0d4e  LES BX,[BP + -0x18]
  018c:0d51  PUSH ES
  018c:0d52  PUSH BX
  018c:0d53  CALLF 0x01fa:0090
  018c:0d58  MOV word ptr [BP + -0x38],AX
  018c:0d5b  MOV AX,word ptr [BP + -0x3a]
  018c:0d5e  MOV SP,BP
  018c:0d60  POP BP
  018c:0d61  RET 0x12

FUN_018c_0d64:
  018c:0d64  PUSH BP
  018c:0d65  MOV BP,SP
  018c:0d67  SUB SP,0x10
  018c:0d6a  LES BX,[BP + 0xa]
  018c:0d6d  LES AX,ES:[BX + 0x1a]
  018c:0d71  MOV word ptr [BP + -0x4],AX
  018c:0d74  MOV word ptr [BP + -0x2],ES
  018c:0d77  LEA AX,[BP + -0x8]
  018c:0d7a  PUSH SS
  018c:0d7b  PUSH AX
  018c:0d7c  MOV AX,0x0
  018c:0d7f  PUSH AX
  018c:0d80  MOV AX,0x43
  018c:0d83  PUSH AX
  018c:0d84  MOV AX,0x0
  018c:0d87  PUSH AX
  018c:0d88  CALLF 0x01fa:0087
  018c:0d8d  MOV word ptr [BP + -0x10],AX
  018c:0d90  CMP AX,-0x1
  018c:0d93  JG 0x018c:0d9b
  018c:0d95  MOV AX,0xfe87
  018c:0d98  JMP 0x018c:0eb2
  018c:0d9b  LES SI,[BP + -0x4]
  018c:0d9e  PUSH ES
  018c:0d9f  LES DI,[BP + -0x8]
  018c:0da2  MOV CX,0x43
  018c:0da5  PUSH DS
  018c:0da6  MOV DS,word ptr [BP + -0x12]
  018c:0da9  CLD
  018c:0daa  MOVSB.REP ES:DI,SI
  018c:0dac  POP DS
  018c:0dad  POP CX
  018c:0dae  LES BX,[BP + 0xa]
  018c:0db1  LEA AX,[BX + 0x74]
  018c:0db4  MOV word ptr [BP + -0xc],AX
  018c:0db7  MOV word ptr [BP + -0xa],ES
  018c:0dba  LES BX,[BP + -0x8]
  018c:0dbd  MOV AX,word ptr ES:[BX + 0xf]
  018c:0dc1  MOV DX,0x0
  018c:0dc4  MOV word ptr ES:[BX + 0x2f],AX
  018c:0dc8  MOV word ptr ES:[BX + 0x31],DX
  018c:0dcc  MOV AX,word ptr [BP + 0x8]
  018c:0dcf  MOV word ptr ES:[BX + 0x1b],AX
  018c:0dd3  PUSH ES
  018c:0dd4  LES SI,[BP + -0xc]
  018c:0dd7  MOV AX,word ptr ES:[SI + 0xa]
  018c:0ddb  POP ES
  018c:0ddc  MOV word ptr ES:[BX + 0x19],AX
  018c:0de0  LES SI,[BP + 0xa]
  018c:0de3  LEA BX,[SI + 0x88]
  018c:0de7  MOV word ptr [BP + -0xc],BX
  018c:0dea  MOV word ptr [BP + -0xa],ES
  018c:0ded  MOV AX,word ptr [BP + 0x6]
  018c:0df0  LES SI,[BP + -0x8]
  018c:0df3  MOV word ptr ES:[SI + 0x1f],AX
  018c:0df7  PUSH ES
  018c:0df8  LES BX,[BP + -0xc]
  018c:0dfb  MOV CX,word ptr ES:[BX + 0xa]
  018c:0dff  POP ES
  018c:0e00  MOV word ptr ES:[SI + 0x1d],CX
  018c:0e04  LES BX,[BP + 0xa]
  018c:0e07  LEA BX,[BX + 0x60]
  018c:0e0a  MOV word ptr [BP + -0xc],BX
  018c:0e0d  MOV word ptr [BP + -0xa],ES
  018c:0e10  MOV CX,word ptr [BP + 0x4]
  018c:0e13  LES SI,[BP + -0x8]
  018c:0e16  MOV word ptr ES:[SI + 0x17],CX
  018c:0e1a  PUSH ES
  018c:0e1b  LES BX,[BP + -0xc]
  018c:0e1e  MOV CX,word ptr ES:[BX + 0xa]
  018c:0e22  POP ES
  018c:0e23  MOV word ptr ES:[SI + 0x15],CX
  018c:0e27  MOV word ptr ES:[SI + 0x29],0x1a
  018c:0e2d  MOV word ptr ES:[SI + 0x2b],0x6
  018c:0e33  MOV CX,0x8
  018c:0e36  MOV word ptr ES:[SI + 0x2d],CX
  018c:0e3a  MOV DX,0x34
  018c:0e3d  MOV word ptr ES:[SI + 0x11],DX
  018c:0e41  MUL CX
  018c:0e43  ADD AX,0x34
  018c:0e46  MOV word ptr ES:[SI + 0x13],AX
  018c:0e4a  LEA AX,[SI + 0x3d]
  018c:0e4d  PUSH ES
  018c:0e4e  PUSH AX
  018c:0e4f  CALLF 0x01ee:0002
  018c:0e54  MOV word ptr [BP + -0xe],AX
  018c:0e57  LES BX,[BP + -0x8]
  018c:0e5a  MOV AX,0x0
  018c:0e5d  MOV word ptr ES:[BX + 0x8],AX
  018c:0e61  MOV word ptr ES:[BX + 0xa],AX
  018c:0e65  MOV word ptr ES:[BX + 0xc],0x34
  018c:0e6b  LES BX,ES:[BX]
  018c:0e6e  PUSH ES
  018c:0e6f  PUSH BX
  018c:0e70  LES BX,[BP + -0x8]
  018c:0e73  PUSH word ptr ES:[BX + 0x6]
  018c:0e77  PUSH word ptr ES:[BX + 0x4]
  018c:0e7b  LEA AX,[BX + 0x8]
  018c:0e7e  PUSH ES
  018c:0e7f  PUSH AX
  018c:0e80  LES BX,[BP + -0x8]
  018c:0e83  LEA AX,[BX + 0xf]
  018c:0e86  PUSH ES
  018c:0e87  PUSH AX
  018c:0e88  LES BX,[BP + -0x8]
  018c:0e8b  LEA AX,[BX + 0xc]
  018c:0e8e  PUSH ES
  018c:0e8f  PUSH AX
  018c:0e90  CALLF 0x01f3:0048
  018c:0e95  MOV word ptr [BP + -0x10],AX
  018c:0e98  CMP AX,-0x1
  018c:0e9b  JG 0x018c:0ea2
  018c:0e9d  MOV word ptr [BP + -0x10],0xfee5
  018c:0ea2  LES BX,[BP + -0x8]
  018c:0ea5  PUSH ES
  018c:0ea6  PUSH BX
  018c:0ea7  CALLF 0x01fa:0090
  018c:0eac  MOV word ptr [BP + -0xe],AX
  018c:0eaf  MOV AX,word ptr [BP + -0x10]
  018c:0eb2  MOV SP,BP
  018c:0eb4  POP BP
  018c:0eb5  RET 0xa

DEHK12_24_JAN_84_0eb8:
  018c:0eb8  PUSH DS
  018c:0eb9  MOV DS,word ptr CS:[0x0]
  018c:0ebe  PUSH BP
  018c:0ebf  MOV BP,SP
  018c:0ec1  SUB SP,0x14
  018c:0ec4  LES BX,[BP + 0xc]
  018c:0ec7  LES BX,ES:[BX + 0x1a]
  018c:0ecb  MOV word ptr [BP + -0x4],BX
  018c:0ece  MOV word ptr [BP + -0x2],ES
  018c:0ed1  LES BX,ES:[BX]
  018c:0ed4  PUSH ES
  018c:0ed5  PUSH BX
  018c:0ed6  LES BX,[BP + -0x4]
  018c:0ed9  PUSH word ptr ES:[BX + 0x6]
  018c:0edd  PUSH word ptr ES:[BX + 0x4]
  018c:0ee1  MOV AX,0x0
  018c:0ee4  PUSH AX
  018c:0ee5  PUSH AX
  018c:0ee6  CALLF 0x01f3:005a
  018c:0eeb  CMP AX,-0x1
  018c:0eee  JG 0x018c:0ef5
  018c:0ef0  MOV word ptr [BP + -0x14],0xfed4
  018c:0ef5  LES BX,[BP + 0xc]
  018c:0ef8  PUSH ES
  018c:0ef9  PUSH BX
  018c:0efa  LEA AX,[BP + -0x4]
  018c:0efd  PUSH SS
  018c:0efe  PUSH AX
  018c:0eff  CALL 0x018c:0002
  018c:0f02  MOV word ptr [BP + -0x14],AX
  018c:0f05  CMP AX,-0x1
  018c:0f08  JLE 0x018c:0f72
  018c:0f0a  LES BX,[BP + -0x4]
  018c:0f0d  MOV AX,word ptr ES:[BX + 0xf]
  018c:0f11  MOV DX,0x0
  018c:0f14  MOV word ptr ES:[BX + 0x8],AX
  018c:0f18  MOV word ptr ES:[BX + 0xa],DX
  018c:0f1c  LES BX,ES:[BX]
  018c:0f1f  PUSH ES
  018c:0f20  PUSH BX
  018c:0f21  LES BX,[BP + -0x4]
  018c:0f24  PUSH word ptr ES:[BX + 0x6]
  018c:0f28  PUSH word ptr ES:[BX + 0x4]
  018c:0f2c  PUSH DX
  018c:0f2d  PUSH AX
  018c:0f2e  CALLF 0x01f3:0063
  018c:0f33  MOV word ptr [BP + -0x14],AX
  018c:0f36  CMP AX,-0x1
  018c:0f39  JG 0x018c:0f40
  018c:0f3b  MOV AX,0xfee5
  018c:0f3e  JMP 0x018c:0f72
  018c:0f40  LES BX,[BP + 0x8]
  018c:0f43  PUSH ES
  018c:0f44  PUSH BX
  018c:0f45  LEA AX,[BP + -0x6]
  018c:0f48  PUSH SS
  018c:0f49  PUSH AX
  018c:0f4a  CALLF 0x01ca:0002
  018c:0f4f  LEA AX,[BP + -0x10]
  018c:0f52  PUSH SS
  018c:0f53  PUSH AX
  018c:0f54  MOV AX,word ptr [BP + -0x6]
  018c:0f57  SHL AX,0x1
  018c:0f59  MOV DX,0x0
  018c:0f5c  PUSH DX
  018c:0f5d  PUSH AX
  018c:0f5e  MOV AX,0x0
  018c:0f61  PUSH AX
  018c:0f62  CALLF 0x01fa:0087
  018c:0f67  MOV word ptr [BP + -0x14],AX
  018c:0f6a  CMP AX,-0x1
  018c:0f6d  JG 0x018c:0f75
  018c:0f6f  MOV AX,0xfe87
  018c:0f72  JMP 0x018c:1000
  018c:0f75  MOV CX,word ptr [BP + -0x6]
  018c:0f78  SHL CX,0x1
  018c:0f7a  MOV AL,0x0
  018c:0f7c  LES DI,[BP + -0x10]
  018c:0f7f  CLD
  018c:0f80  STOSB.REP ES:DI
  018c:0f82  LES BX,[BP + 0xc]
  018c:0f85  PUSH ES
  018c:0f86  PUSH BX
  018c:0f87  LES BX,[BP + 0x8]
  018c:0f8a  PUSH ES
  018c:0f8b  PUSH BX
  018c:0f8c  LES BX,[BP + -0x10]
  018c:0f8f  PUSH ES
  018c:0f90  PUSH BX
  018c:0f91  LEA AX,[BP + -0x8]
  018c:0f94  PUSH SS
  018c:0f95  PUSH AX
  018c:0f96  LEA AX,[BP + -0xa]
  018c:0f99  PUSH SS
  018c:0f9a  PUSH AX
  018c:0f9b  CALL 0x018c:048b
  018c:0f9e  MOV word ptr [BP + -0x14],AX
  018c:0fa1  CMP AX,-0x1
  018c:0fa4  JLE 0x018c:0fc3
  018c:0fa6  LES BX,[BP + 0xc]
  018c:0fa9  PUSH ES
  018c:0faa  PUSH BX
  018c:0fab  LES BX,[BP + 0x8]
  018c:0fae  PUSH ES
  018c:0faf  PUSH BX
  018c:0fb0  LES BX,[BP + -0x10]
  018c:0fb3  PUSH ES
  018c:0fb4  PUSH BX
  018c:0fb5  PUSH word ptr [BP + -0x8]
  018c:0fb8  LEA AX,[BP + -0xc]
  018c:0fbb  PUSH SS
  018c:0fbc  PUSH AX
  018c:0fbd  CALL 0x018c:0912
  018c:0fc0  MOV word ptr [BP + -0x14],AX
  018c:0fc3  CMP word ptr [BP + -0x14],-0x1
  018c:0fc7  JLE 0x018c:0fdd
  018c:0fc9  LES BX,[BP + 0xc]
  018c:0fcc  PUSH ES
  018c:0fcd  PUSH BX
  018c:0fce  PUSH word ptr [BP + -0x8]
  018c:0fd1  PUSH word ptr [BP + -0xa]
  018c:0fd4  PUSH word ptr [BP + -0xc]
  018c:0fd7  CALL 0x018c:0d64
  018c:0fda  MOV word ptr [BP + -0x14],AX
  018c:0fdd  MOV AX,word ptr [BP + -0x14]
  018c:0fe0  CMP AX,-0x1
  018c:0fe3  JG 0x018c:0ff0
  018c:0fe5  LES BX,[BP + 0xc]
  018c:0fe8  PUSH ES
  018c:0fe9  PUSH BX
  018c:0fea  PUSH AX
  018c:0feb  CALLF 0x0182:0002
  018c:0ff0  LES BX,[BP + -0x10]
  018c:0ff3  PUSH ES
  018c:0ff4  PUSH BX
  018c:0ff5  CALLF 0x01fa:0090
  018c:0ffa  MOV word ptr [BP + -0x12],AX
  018c:0ffd  MOV AX,word ptr [BP + -0x14]
  018c:1000  MOV SP,BP
  018c:1002  POP BP
  018c:1003  POP DS
  018c:1004  RETF 0x8

DEHK12_24_JAN_84_1007:
  018c:1007  PUSH DS
  018c:1008  MOV DS,word ptr CS:[0x0]
  018c:100d  PUSH BP
  018c:100e  MOV BP,SP
  018c:1010  SUB SP,0x8
  018c:1013  LES BX,[BP + 0x8]
  018c:1016  PUSH ES
  018c:1017  PUSH BX
  018c:1018  LEA AX,[BP + -0x4]
  018c:101b  PUSH SS
  018c:101c  PUSH AX
  018c:101d  CALL 0x018c:0002
  018c:1020  MOV word ptr [BP + -0x8],AX
  018c:1023  CMP AX,-0x1
  018c:1026  JLE 0x018c:106d
  018c:1028  MOV AX,0x0
  018c:102b  MOV DX,AX
  018c:102d  LES BX,[BP + -0x4]
  018c:1030  MOV word ptr ES:[BX + 0x8],AX
  018c:1034  MOV word ptr ES:[BX + 0xa],DX
  018c:1038  MOV CX,word ptr ES:[BX + 0xf]
  018c:103c  MOV DI,0x0
  018c:103f  ADD AX,CX
  018c:1041  ADC DX,DI
  018c:1043  MOV word ptr ES:[BX + 0x8],AX
  018c:1047  MOV word ptr ES:[BX + 0xa],DX
  018c:104b  LES BX,ES:[BX]
  018c:104e  PUSH ES
  018c:104f  PUSH BX
  018c:1050  LES BX,[BP + -0x4]
  018c:1053  PUSH word ptr ES:[BX + 0x6]
  018c:1057  PUSH word ptr ES:[BX + 0x4]
  018c:105b  PUSH DX
  018c:105c  PUSH AX
  018c:105d  CALLF 0x01f3:0063
  018c:1062  MOV word ptr [BP + -0x8],AX
  018c:1065  CMP AX,-0x1
  018c:1068  JG 0x018c:1070
  018c:106a  MOV AX,0xfee5
  018c:106d  JMP 0x018c:10f5
  018c:1070  LES BX,[BP + 0x8]
  018c:1073  PUSH ES
  018c:1074  PUSH BX
  018c:1075  CALL 0x018c:02bb
  018c:1078  MOV word ptr [BP + -0x8],AX
  018c:107b  CMP AX,-0x1
  018c:107e  JLE 0x018c:108b
  018c:1080  LES BX,[BP + 0x8]
  018c:1083  PUSH ES
  018c:1084  PUSH BX
  018c:1085  CALL 0x018c:01c4
  018c:1088  MOV word ptr [BP + -0x8],AX
  018c:108b  CMP word ptr [BP + -0x8],-0x1
  018c:108f  JLE 0x018c:10bb
  018c:1091  LES BX,[BP + -0x4]
  018c:1094  LES BX,ES:[BX]
  018c:1097  PUSH ES
  018c:1098  PUSH BX
  018c:1099  LES BX,[BP + -0x4]
  018c:109c  PUSH word ptr ES:[BX + 0x6]
  018c:10a0  PUSH word ptr ES:[BX + 0x4]
  018c:10a4  PUSH word ptr ES:[BX + 0xa]
  018c:10a8  PUSH word ptr ES:[BX + 0x8]
  018c:10ac  CALLF 0x01f3:005a
  018c:10b1  CMP AX,-0x1
  018c:10b4  JG 0x018c:10bb
  018c:10b6  MOV word ptr [BP + -0x8],0xfed4
  018c:10bb  CMP word ptr [BP + -0x8],-0x1
  018c:10bf  JLE 0x018c:10cc
  018c:10c1  LES BX,[BP + 0x8]
  018c:10c4  PUSH ES
  018c:10c5  PUSH BX
  018c:10c6  CALL 0x018c:0406
  018c:10c9  MOV word ptr [BP + -0x8],AX
  018c:10cc  CMP word ptr [BP + -0x8],-0x1
  018c:10d0  JG 0x018c:10f2
  018c:10d2  LES BX,[BP + -0x4]
  018c:10d5  LES BX,ES:[BX]
  018c:10d8  PUSH ES
  018c:10d9  PUSH BX
  018c:10da  LES BX,[BP + -0x4]
  018c:10dd  PUSH word ptr ES:[BX + 0x6]
  018c:10e1  PUSH word ptr ES:[BX + 0x4]
  018c:10e5  MOV AX,0x0
  018c:10e8  PUSH AX
  018c:10e9  PUSH AX
  018c:10ea  CALLF 0x01f3:005a
  018c:10ef  MOV word ptr [BP + -0x6],AX
  018c:10f2  MOV AX,word ptr [BP + -0x8]
  018c:10f5  MOV SP,BP
  018c:10f7  POP BP
  018c:10f8  POP DS
  018c:10f9  RETF 0x4
