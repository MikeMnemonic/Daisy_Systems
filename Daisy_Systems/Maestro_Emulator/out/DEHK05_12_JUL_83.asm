
DEHK05_12_JUL_83_0002:
  017e:0002  PUSH DS
  017e:0003  MOV DS,word ptr CS:[0x0]
  017e:0008  PUSH BP
  017e:0009  MOV BP,SP
  017e:000b  MOV CX,word ptr [BP + 0x12]
  017e:000e  MOV AX,word ptr [BP + 0x10]
  017e:0011  CMP CX,AX
  017e:0013  JA 0x017e:0026
  017e:0015  LES BX,[BP + 0xc]
  017e:0018  MOV word ptr ES:[BX],CX
  017e:001b  SUB AX,CX
  017e:001d  INC AX
  017e:001e  LES BX,[BP + 0x8]
  017e:0021  MOV word ptr ES:[BX],AX
  017e:0024  JMP 0x017e:003b
  017e:0026  MOV AX,word ptr [BP + 0x10]
  017e:0029  LES BX,[BP + 0xc]
  017e:002c  MOV word ptr ES:[BX],AX
  017e:002f  MOV CX,word ptr [BP + 0x12]
  017e:0032  SUB CX,AX
  017e:0034  INC CX
  017e:0035  LES BX,[BP + 0x8]
  017e:0038  MOV word ptr ES:[BX],CX
  017e:003b  POP BP
  017e:003c  POP DS
  017e:003d  RETF 0xc
