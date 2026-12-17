
DETB11_12_JUL_83_0002:
  01c4:0002  PUSH DS
  01c4:0003  MOV DS,word ptr CS:[0x0]
  01c4:0008  PUSH BP
  01c4:0009  MOV BP,SP
  01c4:000b  PUSH CX
  01c4:000c  LES BX,[BP + 0x8]
  01c4:000f  MOV AX,word ptr ES:[BX]
  01c4:0012  LES BX,[BP + 0x10]
  01c4:0015  MOV word ptr ES:[BX + 0xc],AX
  01c4:0019  CMP AX,word ptr ES:[BX + 0xa]
  01c4:001d  JC 0x01c4:002e
  01c4:001f  PUSH ES
  01c4:0020  PUSH BX
  01c4:0021  CALLF 0x01b0:0002
  01c4:0026  MOV word ptr [BP + -0x2],AX
  01c4:0029  CMP AX,-0x1
  01c4:002c  JLE 0x01c4:0074
  01c4:002e  LES BX,[BP + 0x8]
  01c4:0031  MOV AX,word ptr ES:[BX]
  01c4:0034  LES SI,[BP + 0x10]
  01c4:0037  CMP word ptr ES:[SI + 0x8],AX
  01c4:003b  JA 0x01c4:0049
  01c4:003d  INC AX
  01c4:003e  MOV word ptr ES:[SI + 0x8],AX
  01c4:0042  MOV word ptr [BP + -0x2],0x5
  01c4:0047  JMP 0x01c4:004e
  01c4:0049  MOV word ptr [BP + -0x2],0x2
  01c4:004e  LES BX,[BP + 0x10]
  01c4:0051  MOV AX,word ptr ES:[BX + 0xc]
  01c4:0055  MUL word ptr ES:[BX + 0x6]
  01c4:0059  ADD AX,word ptr ES:[BX]
  01c4:005c  MOV CX,word ptr ES:[BX + 0x2]
  01c4:0060  LES SI,[BP + 0xc]
  01c4:0063  MOV word ptr ES:[SI],AX
  01c4:0066  MOV word ptr ES:[SI + 0x2],CX
  01c4:006a  LES BX,[BP + 0x10]
  01c4:006d  INC word ptr ES:[BX + 0xc]
  01c4:0071  MOV AX,word ptr [BP + -0x2]
  01c4:0074  MOV SP,BP
  01c4:0076  POP BP
  01c4:0077  POP DS
  01c4:0078  RETF 0xc
