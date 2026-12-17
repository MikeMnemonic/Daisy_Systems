
DEWR06_20_JUL_83_0002:
  01d8:0002  PUSH DS
  01d8:0003  MOV DS,word ptr CS:[0x0]
  01d8:0008  PUSH BP
  01d8:0009  MOV BP,SP
  01d8:000b  SUB SP,0x6
  01d8:000e  LES BX,[BP + 0xa]
  01d8:0011  LES BX,ES:[BX + 0x2]
  01d8:0015  MOV word ptr [BP + -0x4],BX
  01d8:0018  MOV word ptr [BP + -0x2],ES
  01d8:001b  MOV word ptr [BP + -0x6],0x0
  01d8:0020  MOV AL,0x1
  01d8:0022  CMP byte ptr ES:[BX + 0x3],AL
  01d8:0026  JNZ 0x01d8:002d
  01d8:0028  MOV AH,0x0
  01d8:002a  MOV word ptr [BP + -0x6],AX
  01d8:002d  CMP byte ptr [BP + 0x8],0x3
  01d8:0031  JBE 0x01d8:0038
  01d8:0033  MOV AX,0x27
  01d8:0036  JMP 0x01d8:006a
  01d8:0038  MOV BL,byte ptr [BP + 0x8]
  01d8:003b  MOV BH,0x0
  01d8:003d  SHL BX,0x1
  01d8:003f  JMP word ptr CS:[BX + 0x44]
  01d8:004c  MOV AX,word ptr [BP + -0x6]
  01d8:004f  ADD AX,0x27
  01d8:0052  JMP 0x01d8:006a
  01d8:0054  MOV AX,word ptr [BP + -0x6]
  01d8:0057  ADD AX,0x24
  01d8:005a  JMP 0x01d8:006a
  01d8:005c  MOV AX,word ptr [BP + -0x6]
  01d8:005f  ADD AX,0x2a
  01d8:0062  JMP 0x01d8:006a
  01d8:0064  MOV AX,word ptr [BP + -0x6]
  01d8:0067  ADD AX,0x2d
  01d8:006a  MOV SP,BP
  01d8:006c  POP BP
  01d8:006d  POP DS
  01d8:006e  RETF 0x6
