
DETB14_12_JUL_83_0002:
  01ca:0002  PUSH DS
  01ca:0003  MOV DS,word ptr CS:[0x0]
  01ca:0008  PUSH BP
  01ca:0009  MOV BP,SP
  01ca:000b  LES BX,[BP + 0xc]
  01ca:000e  MOV AX,word ptr ES:[BX + 0x8]
  01ca:0012  LES BX,[BP + 0x8]
  01ca:0015  MOV word ptr ES:[BX],AX
  01ca:0018  POP BP
  01ca:0019  POP DS
  01ca:001a  RETF 0x8
