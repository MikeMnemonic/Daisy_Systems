
DETB05_12_JUL_83_0002:
  01b8:0002  PUSH DS
  01b8:0003  MOV DS,word ptr CS:[0x0]
  01b8:0008  PUSH BP
  01b8:0009  MOV BP,SP
  01b8:000b  PUSH CX
  01b8:000c  LES BX,[BP + 0x10]
  01b8:000f  MOV AX,word ptr ES:[BX + 0x8]
  01b8:0013  LES BX,[BP + 0x8]
  01b8:0016  CMP AX,word ptr ES:[BX]
  01b8:0019  JA 0x01b8:0020
  01b8:001b  MOV word ptr [BP + -0x2],0x3
  01b8:0020  LES BX,[BP + 0x8]
  01b8:0023  MOV CX,word ptr ES:[BX]
  01b8:0026  LES BX,[BP + 0x10]
  01b8:0029  MOV AX,word ptr ES:[BX + 0x6]
  01b8:002d  MUL CX
  01b8:002f  ADD AX,word ptr ES:[BX]
  01b8:0032  MOV DX,word ptr ES:[BX + 0x2]
  01b8:0036  LES SI,[BP + 0xc]
  01b8:0039  MOV word ptr ES:[SI],AX
  01b8:003c  MOV word ptr ES:[SI + 0x2],DX
  01b8:0040  INC CX
  01b8:0041  LES BX,[BP + 0x10]
  01b8:0044  MOV word ptr ES:[BX + 0xc],CX
  01b8:0048  MOV AX,0x2
  01b8:004b  MOV SP,BP
  01b8:004d  POP BP
  01b8:004e  POP DS
  01b8:004f  RETF 0xc
