
DEWR02_31_OCT_83_0002:
  01d0:0002  PUSH DS
  01d0:0003  MOV DS,word ptr CS:[0x0]
  01d0:0008  PUSH BP
  01d0:0009  MOV BP,SP
  01d0:000b  SUB SP,0x6
  01d0:000e  MOV AX,0x0
  01d0:0011  MOV DX,AX
  01d0:0013  MOV word ptr [BP + -0x4],AX
  01d0:0016  MOV word ptr [BP + -0x2],DX
  01d0:0019  LES BX,[BP + 0xc]
  01d0:001c  PUSH ES
  01d0:001d  PUSH BX
  01d0:001e  LES BX,[BP + -0x4]
  01d0:0021  PUSH ES
  01d0:0022  PUSH BX
  01d0:0023  MOV AL,0x1
  01d0:0025  PUSH AX
  01d0:0026  MOV AL,0xff
  01d0:0028  PUSH AX
  01d0:0029  CALLF 0x0130:0002
  01d0:002e  MOV word ptr [BP + -0x4],BX
  01d0:0031  MOV word ptr [BP + -0x2],ES
  01d0:0034  MOV AX,ES
  01d0:0036  OR AX,BX
  01d0:0038  JZ 0x01d0:0072
  01d0:003a  LES BX,[BP + -0x4]
  01d0:003d  CMP byte ptr ES:[BX + 0xe],0x3
  01d0:0042  JNZ 0x01d0:0066
  01d0:0044  LEA AX,[BX + 0x11]
  01d0:0047  PUSH ES
  01d0:0048  PUSH AX
  01d0:0049  LES BX,[BP + -0x4]
  01d0:004c  PUSH word ptr ES:[BX + 0xa]
  01d0:0050  PUSH word ptr ES:[BX + 0xc]
  01d0:0054  LES BX,[BP + 0x8]
  01d0:0057  PUSH word ptr ES:[BX]
  01d0:005a  PUSH word ptr ES:[BX + 0x2]
  01d0:005e  CALLF 0x014a:0002
  01d0:0063  MOV byte ptr [BP + -0x5],AL
  01d0:0066  MOV AL,byte ptr [BP + -0x5]
  01d0:0069  RCR AL,0x1
  01d0:006b  JNC 0x01d0:0019
  01d0:006d  LES BX,[BP + -0x4]
  01d0:0070  JMP 0x01d0:0077
  01d0:0072  MOV BX,0x0
  01d0:0075  MOV BX,ES
  01d0:0077  MOV SP,BP
  01d0:0079  POP BP
  01d0:007a  POP DS
  01d0:007b  RETF 0xc
