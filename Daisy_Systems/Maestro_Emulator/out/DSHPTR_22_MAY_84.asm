
DSHPTR_22_MAY_84_0002:
  00cb:0002  PUSH DS
  00cb:0003  MOV DS,word ptr CS:[0x0]
  00cb:0008  PUSH BP
  00cb:0009  MOV BP,SP
  00cb:000b  MOV AX,word ptr [BP + 0x8]
  00cb:000e  MOV CX,0x1a
  00cb:0011  MUL CX
  00cb:0013  MOV SI,AX
  00cb:0015  LES BX,[BP + 0xe]
  00cb:0018  MOV AX,word ptr ES:[BX + SI]
  00cb:001b  MOV DX,0x8
  00cb:001e  MUL DX
  00cb:0020  MOV DI,AX
  00cb:0022  LES BX,[BP + 0xa]
  00cb:0025  LES BX,ES:[BX + DI]
  00cb:0028  PUSH ES
  00cb:0029  PUSH BX
  00cb:002a  LES BX,[BP + 0xe]
  00cb:002d  PUSH word ptr ES:[BX + SI + 0x2]
  00cb:0031  CALLF 0x01e2:0002
  00cb:0036  POP BP
  00cb:0037  POP DS
  00cb:0038  RETF 0xa
