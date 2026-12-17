
DEPG05_20_JUL_83_0002:
  01aa:0002  PUSH DS
  01aa:0003  MOV DS,word ptr CS:[0x0]
  01aa:0008  PUSH BP
  01aa:0009  MOV BP,SP
  01aa:000b  SUB SP,0x10
  01aa:000e  LES BX,[BP + 0x10]
  01aa:0011  LEA AX,[BX + 0x9c]
  01aa:0015  MOV word ptr [BP + -0xc],AX
  01aa:0018  MOV word ptr [BP + -0xa],ES
  01aa:001b  LES BX,[BP + 0x10]
  01aa:001e  LES AX,ES:[BX + 0x9c]
  01aa:0023  MOV word ptr [BP + -0x10],AX
  01aa:0026  MOV word ptr [BP + -0xe],ES
  01aa:0029  LES AX,[BP + 0x8]
  01aa:002c  MOV DI,ES
  01aa:002e  OR DI,AX
  01aa:0030  JZ 0x01aa:0049
  01aa:0032  LES BX,[BP + 0x10]
  01aa:0035  PUSH ES
  01aa:0036  PUSH BX
  01aa:0037  LES BX,[BP + 0xc]
  01aa:003a  PUSH ES
  01aa:003b  PUSH BX
  01aa:003c  LES BX,[BP + 0x8]
  01aa:003f  PUSH ES
  01aa:0040  PUSH BX
  01aa:0041  CALLF 0x0160:00cb
  01aa:0046  MOV word ptr [BP + -0x2],AX
  01aa:0049  MOV word ptr [BP + -0x4],0x0
  01aa:004e  LES BX,[BP + -0xc]
  01aa:0051  MOV AX,word ptr [BP + -0x4]
  01aa:0054  CMP word ptr ES:[BX + 0x8],AX
  01aa:0058  JBE 0x01aa:0092
  01aa:005a  MOV CX,0x10
  01aa:005d  MUL CX
  01aa:005f  LES BX,[BP + -0x10]
  01aa:0062  MOV SI,AX
  01aa:0064  LES DX,ES:[BX + SI + 0x8]
  01aa:0068  MOV DI,ES
  01aa:006a  OR DI,DX
  01aa:006c  JZ 0x01aa:008d
  01aa:006e  LES BX,[BP + 0x10]
  01aa:0071  PUSH ES
  01aa:0072  PUSH BX
  01aa:0073  LES BX,[BP + -0x10]
  01aa:0076  LES BX,ES:[BX + SI + 0xc]
  01aa:007a  PUSH ES
  01aa:007b  PUSH BX
  01aa:007c  LES BX,[BP + -0x10]
  01aa:007f  LES BX,ES:[BX + SI + 0x8]
  01aa:0083  PUSH ES
  01aa:0084  PUSH BX
  01aa:0085  CALLF 0x0160:00cb
  01aa:008a  MOV word ptr [BP + -0x2],AX
  01aa:008d  INC word ptr [BP + -0x4]
  01aa:0090  JMP 0x01aa:004e
  01aa:0092  LES BX,[BP + -0xc]
  01aa:0095  MOV word ptr ES:[BX + 0x8],0x0
  01aa:009b  MOV SP,BP
  01aa:009d  POP BP
  01aa:009e  POP DS
  01aa:009f  RETF 0xc
