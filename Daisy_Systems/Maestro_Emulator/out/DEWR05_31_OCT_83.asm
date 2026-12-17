
DEWR05_31_OCT_83_0002:
  01d6:0002  PUSH DS
  01d6:0003  MOV DS,word ptr CS:[0x0]
  01d6:0008  PUSH BP
  01d6:0009  MOV BP,SP
  01d6:000b  SUB SP,0x6
  01d6:000e  MOV word ptr [BP + -0x6],0x0
  01d6:0013  MOV AX,0x0
  01d6:0016  MOV DX,AX
  01d6:0018  MOV word ptr [BP + -0x4],AX
  01d6:001b  MOV word ptr [BP + -0x2],DX
  01d6:001e  LES BX,[BP + 0xa]
  01d6:0021  PUSH ES
  01d6:0022  PUSH BX
  01d6:0023  LES BX,[BP + -0x4]
  01d6:0026  PUSH ES
  01d6:0027  PUSH BX
  01d6:0028  MOV AL,0x1
  01d6:002a  PUSH AX
  01d6:002b  MOV AL,0xff
  01d6:002d  PUSH AX
  01d6:002e  CALLF 0x0130:0002
  01d6:0033  MOV word ptr [BP + -0x4],BX
  01d6:0036  MOV word ptr [BP + -0x2],ES
  01d6:0039  MOV AX,ES
  01d6:003b  OR AX,BX
  01d6:003d  JNZ 0x01d6:0046
  01d6:003f  MOV BX,0x0
  01d6:0042  MOV BX,ES
  01d6:0044  JMP 0x01d6:0051
  01d6:0046  MOV AX,word ptr [BP + 0x8]
  01d6:0049  CMP AX,word ptr [BP + -0x6]
  01d6:004c  JNZ 0x01d6:0058
  01d6:004e  LES BX,[BP + -0x4]
  01d6:0051  MOV SP,BP
  01d6:0053  POP BP
  01d6:0054  POP DS
  01d6:0055  RETF 0x6
  01d6:0058  INC word ptr [BP + -0x6]
  01d6:005b  JMP 0x01d6:001e
