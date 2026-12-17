
DEWR03_20_JUL_83_0002:
  01d2:0002  PUSH DS
  01d2:0003  MOV DS,word ptr CS:[0x0]
  01d2:0008  PUSH BP
  01d2:0009  MOV BP,SP
  01d2:000b  PUSH CX
  01d2:000c  PUSH CX
  01d2:000d  MOV AX,word ptr [BP + 0xc]
  01d2:0010  ADD AX,0x19
  01d2:0013  MOV CX,word ptr [BP + 0xe]
  01d2:0016  MOV word ptr [BP + -0x4],AX
  01d2:0019  MOV word ptr [BP + -0x2],CX
  01d2:001c  LES BX,[BP + 0xc]
  01d2:001f  MOV DX,word ptr ES:[BX + 0xa]
  01d2:0023  LES SI,[BP + 0x8]
  01d2:0026  CMP DX,word ptr ES:[SI]
  01d2:0029  JNZ 0x01d2:003a
  01d2:002b  PUSH ES
  01d2:002c  LES BX,[BP + 0xc]
  01d2:002f  MOV DX,word ptr ES:[BX + 0xc]
  01d2:0033  POP ES
  01d2:0034  CMP DX,word ptr ES:[SI + 0x2]
  01d2:0038  JZ 0x01d2:0057
  01d2:003a  MOV AX,word ptr [BP + 0xc]
  01d2:003d  ADD AX,0x19
  01d2:0040  LES BX,[BP + 0xc]
  01d2:0043  ADD AX,word ptr ES:[BX + 0x16]
  01d2:0047  SUB AX,0x4
  01d2:004a  SUB AX,0x8
  01d2:004d  DEC AX
  01d2:004e  MOV CX,word ptr [BP + 0xe]
  01d2:0051  MOV word ptr [BP + -0x4],AX
  01d2:0054  MOV word ptr [BP + -0x2],CX
  01d2:0057  MOV BX,AX
  01d2:0059  MOV CX,ES
  01d2:005b  MOV AL,byte ptr ES:[BX]
  01d2:005e  MOV SP,BP
  01d2:0060  POP BP
  01d2:0061  POP DS
  01d2:0062  RETF 0x8
