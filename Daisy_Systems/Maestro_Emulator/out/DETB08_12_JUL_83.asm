
DETB08_12_JUL_83_0002:
  01be:0002  PUSH DS
  01be:0003  MOV DS,word ptr CS:[0x0]
  01be:0008  PUSH BP
  01be:0009  MOV BP,SP
  01be:000b  PUSH CX
  01be:000c  LES BX,[BP + 0x8]
  01be:000f  MOV word ptr ES:[BX + 0xc],0x0
  01be:0015  MOV SP,BP
  01be:0017  POP BP
  01be:0018  POP DS
  01be:0019  RETF 0x4
