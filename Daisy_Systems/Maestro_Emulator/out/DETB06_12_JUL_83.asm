
DETB06_12_JUL_83_0002:
  01ba:0002  PUSH DS
  01ba:0003  MOV DS,word ptr CS:[0x0]
  01ba:0008  PUSH BP
  01ba:0009  MOV BP,SP
  01ba:000b  PUSH CX
  01ba:000c  LES BX,[BP + 0xe]
  01ba:000f  MOV AX,word ptr ES:[BX + 0x8]
  01ba:0013  CMP AX,word ptr [BP + 0x8]
  01ba:0016  JA 0x01ba:001d
  01ba:0018  MOV AX,0x3
  01ba:001b  JMP 0x01ba:003b
  01ba:001d  LES BX,[BP + 0xe]
  01ba:0020  MOV AX,word ptr [BP + 0x8]
  01ba:0023  MUL word ptr ES:[BX + 0x6]
  01ba:0027  ADD AX,word ptr ES:[BX]
  01ba:002a  MOV CX,word ptr ES:[BX + 0x2]
  01ba:002e  LES BX,[BP + 0xa]
  01ba:0031  MOV word ptr ES:[BX],AX
  01ba:0034  MOV word ptr ES:[BX + 0x2],CX
  01ba:0038  MOV AX,0x2
  01ba:003b  MOV SP,BP
  01ba:003d  POP BP
  01ba:003e  POP DS
  01ba:003f  RETF 0xa
