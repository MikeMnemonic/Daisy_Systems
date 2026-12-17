
DETB13_12_JUL_83_0002:
  01c8:0002  PUSH DS
  01c8:0003  MOV DS,word ptr CS:[0x0]
  01c8:0008  PUSH BP
  01c8:0009  MOV BP,SP
  01c8:000b  LES BX,[BP + 0xc]
  01c8:000e  MOV AX,word ptr ES:[BX + 0xc]
  01c8:0012  LES BX,[BP + 0x8]
  01c8:0015  MOV word ptr ES:[BX],AX
  01c8:0018  POP BP
  01c8:0019  POP DS
  01c8:001a  RETF 0x8
