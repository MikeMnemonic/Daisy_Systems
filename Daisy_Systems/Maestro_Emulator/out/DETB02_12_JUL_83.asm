
DETB02_12_JUL_83_0002:
  01b2:0002  PUSH DS
  01b2:0003  MOV DS,word ptr CS:[0x0]
  01b2:0008  PUSH BP
  01b2:0009  MOV BP,SP
  01b2:000b  PUSH CX
  01b2:000c  MOV AX,0x0
  01b2:000f  MOV DX,AX
  01b2:0011  LES BX,[BP + 0x12]
  01b2:0014  MOV word ptr ES:[BX],AX
  01b2:0017  MOV word ptr ES:[BX + 0x2],DX
  01b2:001b  MOV AX,word ptr [BP + 0xe]
  01b2:001e  MOV word ptr ES:[BX + 0x4],AX
  01b2:0022  MOV AX,word ptr [BP + 0x10]
  01b2:0025  MOV word ptr ES:[BX + 0x6],AX
  01b2:0029  MOV AX,0x0
  01b2:002c  MOV word ptr ES:[BX + 0x8],AX
  01b2:0030  MOV word ptr ES:[BX + 0xa],AX
  01b2:0034  MOV AX,word ptr [BP + 0xc]
  01b2:0037  MOV word ptr ES:[BX + 0xc],AX
  01b2:003b  MOV word ptr ES:[BX + 0xe],AX
  01b2:003f  MOV AX,word ptr [BP + 0xa]
  01b2:0042  MOV word ptr ES:[BX + 0x10],AX
  01b2:0046  MOV AX,word ptr [BP + 0x8]
  01b2:0049  MOV word ptr ES:[BX + 0x12],AX
  01b2:004d  PUSH ES
  01b2:004e  PUSH BX
  01b2:004f  CALLF 0x01b0:0002
  01b2:0054  MOV word ptr [BP + -0x2],AX
  01b2:0057  CMP AX,-0x1
  01b2:005a  JLE 0x01b2:0068
  01b2:005c  LES BX,[BP + 0x12]
  01b2:005f  MOV word ptr ES:[BX + 0xc],0x0
  01b2:0065  MOV AX,0x2
  01b2:0068  MOV SP,BP
  01b2:006a  POP BP
  01b2:006b  POP DS
  01b2:006c  RETF 0xe
