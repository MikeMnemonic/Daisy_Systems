
DETB07_12_JUL_83_0002:
  01bc:0002  PUSH DS
  01bc:0003  MOV DS,word ptr CS:[0x0]
  01bc:0008  PUSH BP
  01bc:0009  MOV BP,SP
  01bc:000b  PUSH CX
  01bc:000c  LES BX,[BP + 0xc]
  01bc:000f  MOV AX,word ptr ES:[BX + 0xc]
  01bc:0013  CMP AX,word ptr ES:[BX + 0x8]
  01bc:0017  JC 0x01bc:001e
  01bc:0019  MOV AX,0x3
  01bc:001c  JMP 0x01bc:0044
  01bc:001e  LES BX,[BP + 0xc]
  01bc:0021  MOV AX,word ptr ES:[BX + 0x6]
  01bc:0025  MUL word ptr ES:[BX + 0xc]
  01bc:0029  ADD AX,word ptr ES:[BX]
  01bc:002c  MOV CX,word ptr ES:[BX + 0x2]
  01bc:0030  LES SI,[BP + 0x8]
  01bc:0033  MOV word ptr ES:[SI],AX
  01bc:0036  MOV word ptr ES:[SI + 0x2],CX
  01bc:003a  LES BX,[BP + 0xc]
  01bc:003d  INC word ptr ES:[BX + 0xc]
  01bc:0041  MOV AX,0x2
  01bc:0044  MOV SP,BP
  01bc:0046  POP BP
  01bc:0047  POP DS
  01bc:0048  RETF 0x8
