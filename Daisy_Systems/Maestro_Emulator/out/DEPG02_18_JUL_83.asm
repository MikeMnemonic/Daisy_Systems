
DEPG02_18_JUL_83_0002:
  01a6:0002  PUSH DS
  01a6:0003  MOV DS,word ptr CS:[0x0]
  01a6:0008  PUSH BP
  01a6:0009  MOV BP,SP
  01a6:000b  SUB SP,0x16
  01a6:000e  LES BX,[BP + 0x1c]
  01a6:0011  LEA AX,[BX + 0x9c]
  01a6:0015  MOV word ptr [BP + -0x4],AX
  01a6:0018  MOV word ptr [BP + -0x2],ES
  01a6:001b  LES BX,[BP + 0x1c]
  01a6:001e  LES AX,ES:[BX + 0x9c]
  01a6:0023  MOV word ptr [BP + -0x8],AX
  01a6:0026  MOV word ptr [BP + -0x6],ES
  01a6:0029  LES BX,[BP + 0x8]
  01a6:002c  MOV AX,word ptr ES:[BX]
  01a6:002f  INC AX
  01a6:0030  LES BX,[BP + -0x4]
  01a6:0033  MOV word ptr ES:[BX + 0x8],AX
  01a6:0037  LES BX,[BP + 0x1c]
  01a6:003a  PUSH ES
  01a6:003b  PUSH BX
  01a6:003c  LES BX,[BP + -0x4]
  01a6:003f  PUSH ES
  01a6:0040  PUSH BX
  01a6:0041  CALLF 0x000b:0143
  01a6:0046  MOV word ptr [BP + -0x14],AX
  01a6:0049  CMP AX,-0x1
  01a6:004c  JLE 0x01a6:00b2
  01a6:004e  LES BX,[BP + 0x1c]
  01a6:0051  LES BX,ES:[BX + 0x9c]
  01a6:0056  MOV word ptr [BP + -0x8],BX
  01a6:0059  MOV word ptr [BP + -0x6],ES
  01a6:005c  LES SI,[BP + 0x8]
  01a6:005f  MOV AX,word ptr ES:[SI]
  01a6:0062  MOV CX,0x10
  01a6:0065  MUL CX
  01a6:0067  MOV DI,AX
  01a6:0069  LES AX,[BP + 0x14]
  01a6:006c  PUSH ES
  01a6:006d  LES BX,[BP + -0x8]
  01a6:0070  MOV word ptr ES:[BX + DI],AX
  01a6:0073  POP DX
  01a6:0074  MOV word ptr ES:[BX + DI + 0x2],DX
  01a6:0078  PUSH ES
  01a6:0079  LES AX,[BP + 0xc]
  01a6:007c  PUSH ES
  01a6:007d  MOV ES,word ptr [BP + -0x18]
  01a6:0080  MOV word ptr ES:[BX + DI + 0x4],AX
  01a6:0084  POP DX
  01a6:0085  MOV word ptr ES:[BX + DI + 0x6],DX
  01a6:0089  LES AX,[BP + 0x18]
  01a6:008c  PUSH ES
  01a6:008d  MOV ES,word ptr [BP + -0x18]
  01a6:0090  MOV word ptr ES:[BX + DI + 0x8],AX
  01a6:0094  POP DX
  01a6:0095  MOV word ptr ES:[BX + DI + 0xa],DX
  01a6:0099  LES AX,[BP + 0x10]
  01a6:009c  PUSH ES
  01a6:009d  MOV ES,word ptr [BP + -0x18]
  01a6:00a0  MOV word ptr ES:[BX + DI + 0xc],AX
  01a6:00a4  POP DX
  01a6:00a5  MOV word ptr ES:[BX + DI + 0xe],DX
  01a6:00a9  LES BX,[BP + 0x8]
  01a6:00ac  INC word ptr ES:[BX]
  01a6:00af  MOV AX,0x2
  01a6:00b2  MOV SP,BP
  01a6:00b4  POP BP
  01a6:00b5  POP DS
  01a6:00b6  RETF 0x18
