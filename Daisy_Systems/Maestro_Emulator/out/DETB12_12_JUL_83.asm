
DETB12_12_JUL_83_0002:
  01c6:0002  PUSH DS
  01c6:0003  MOV DS,word ptr CS:[0x0]
  01c6:0008  PUSH BP
  01c6:0009  MOV BP,SP
  01c6:000b  PUSH CX
  01c6:000c  LES BX,[BP + 0xc]
  01c6:000f  MOV AX,word ptr ES:[BX + 0xc]
  01c6:0013  CMP AX,word ptr ES:[BX + 0xa]
  01c6:0017  JC 0x01c6:0028
  01c6:0019  PUSH ES
  01c6:001a  PUSH BX
  01c6:001b  CALLF 0x01b0:0002
  01c6:0020  MOV word ptr [BP + -0x2],AX
  01c6:0023  CMP AX,-0x1
  01c6:0026  JLE 0x01c6:0060
  01c6:0028  LES BX,[BP + 0xc]
  01c6:002b  MOV AX,word ptr ES:[BX + 0xc]
  01c6:002f  PUSH AX
  01c6:0030  MUL word ptr ES:[BX + 0x6]
  01c6:0034  ADD AX,word ptr ES:[BX]
  01c6:0037  MOV CX,word ptr ES:[BX + 0x2]
  01c6:003b  LES SI,[BP + 0x8]
  01c6:003e  MOV word ptr ES:[SI],AX
  01c6:0041  MOV word ptr ES:[SI + 0x2],CX
  01c6:0045  POP AX
  01c6:0046  INC AX
  01c6:0047  LES BX,[BP + 0xc]
  01c6:004a  MOV word ptr ES:[BX + 0xc],AX
  01c6:004e  CMP AX,word ptr ES:[BX + 0x8]
  01c6:0052  JBE 0x01c6:005d
  01c6:0054  MOV word ptr ES:[BX + 0x8],AX
  01c6:0058  MOV AX,0x5
  01c6:005b  JMP 0x01c6:0060
  01c6:005d  MOV AX,0x2
  01c6:0060  MOV SP,BP
  01c6:0062  POP BP
  01c6:0063  POP DS
  01c6:0064  RETF 0x8
