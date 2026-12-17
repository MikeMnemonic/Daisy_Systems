
DEFI12_31_OCT_83_0002:
  013a:0002  PUSH DS
  013a:0003  MOV DS,word ptr CS:[0x0]
  013a:0008  PUSH BP
  013a:0009  MOV BP,SP
  013a:000b  SUB SP,0x6
  013a:000e  MOV AX,0x0
  013a:0011  MOV DX,AX
  013a:0013  MOV word ptr [BP + -0x4],AX
  013a:0016  MOV word ptr [BP + -0x2],DX
  013a:0019  LES BX,[BP + -0x4]
  013a:001c  PUSH ES
  013a:001d  PUSH BX
  013a:001e  LEA AX,[BP + -0x6]
  013a:0021  PUSH SS
  013a:0022  PUSH AX
  013a:0023  LES BX,[BP + 0xe]
  013a:0026  PUSH ES
  013a:0027  PUSH BX
  013a:0028  MOV AL,0xff
  013a:002a  PUSH AX
  013a:002b  CALLF 0x0136:0002
  013a:0030  MOV word ptr [BP + -0x4],BX
  013a:0033  MOV word ptr [BP + -0x2],ES
  013a:0036  PUSH word ptr [BP + -0x6]
  013a:0039  LES BX,[BP + 0xe]
  013a:003c  PUSH ES
  013a:003d  PUSH BX
  013a:003e  CALLF 0x0132:0002
  013a:0043  PUSH ES
  013a:0044  LES SI,[BP + 0xa]
  013a:0047  MOV word ptr ES:[SI],BX
  013a:004a  POP DX
  013a:004b  MOV word ptr ES:[SI + 0x2],DX
  013a:004f  MOV AX,word ptr [BP + -0x2]
  013a:0052  OR AX,word ptr [BP + -0x4]
  013a:0055  JZ 0x013a:005b
  013a:0057  OR DX,BX
  013a:0059  JNZ 0x013a:0062
  013a:005b  MOV BX,0x0
  013a:005e  MOV BX,ES
  013a:0060  JMP 0x013a:006e
  013a:0062  LES BX,[BP + -0x4]
  013a:0065  MOV AX,word ptr ES:[BX + 0x3]
  013a:0069  CMP AX,word ptr [BP + 0x8]
  013a:006c  JNZ 0x013a:0019
  013a:006e  MOV SP,BP
  013a:0070  POP BP
  013a:0071  POP DS
  013a:0072  RETF 0xa
