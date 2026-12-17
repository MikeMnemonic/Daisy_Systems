
DEEX24_23_SEP_83_0002:
  0124:0002  PUSH DS
  0124:0003  MOV DS,word ptr CS:[0x0]
  0124:0008  PUSH BP
  0124:0009  MOV BP,SP
  0124:000b  SUB SP,0x1c
  0124:000e  LES BX,[BP + 0x12]
  0124:0011  LES BX,ES:[BX + 0x2]
  0124:0015  MOV word ptr [BP + -0x4],BX
  0124:0018  MOV word ptr [BP + -0x2],ES
  0124:001b  LES BX,ES:[BX + 0x7a]
  0124:001f  MOV word ptr [BP + -0x8],BX
  0124:0022  MOV word ptr [BP + -0x6],ES
  0124:0025  MOV AX,word ptr ES:[BX]
  0124:0028  ADD AX,word ptr ES:[BX + 0x4]
  0124:002c  MOV CX,word ptr ES:[BX + 0x2]
  0124:0030  MOV word ptr [BP + -0x16],AX
  0124:0033  MOV word ptr [BP + -0x14],CX
  0124:0036  MOV AX,0x1
  0124:0039  MOV word ptr [BP + -0x12],AX
  0124:003c  MOV CX,word ptr ES:[BX + 0x6]
  0124:0040  MOV word ptr [BP + -0x10],CX
  0124:0043  MOV CX,word ptr ES:[BX + 0x8]
  0124:0047  MOV word ptr [BP + -0xe],CX
  0124:004a  MOV CX,word ptr ES:[BX + 0xa]
  0124:004e  MOV word ptr [BP + -0xc],CX
  0124:0051  MOV word ptr [BP + -0xa],0xffff
  0124:0056  MOV CX,0x0
  0124:0059  MOV DX,CX
  0124:005b  MOV word ptr [BP + -0x1a],CX
  0124:005e  MOV word ptr [BP + -0x18],DX
  0124:0061  LEA CX,[BP + -0x16]
  0124:0064  PUSH SS
  0124:0065  PUSH CX
  0124:0066  LEA CX,[BP + 0x10]
  0124:0069  PUSH SS
  0124:006a  PUSH CX
  0124:006b  PUSH AX
  0124:006c  PUSH AX
  0124:006d  LEA AX,[BP + -0x1a]
  0124:0070  PUSH SS
  0124:0071  PUSH AX
  0124:0072  CALLF 0x01f9:0090
  0124:0077  MOV word ptr [BP + -0x1c],AX
  0124:007a  CMP AX,-0x1
  0124:007d  JG 0x0124:0084
  0124:007f  MOV AX,0xfe8c
  0124:0082  JMP 0x0124:00cf
  0124:0084  MOV AX,word ptr [BP + -0xa]
  0124:0087  LES BX,[BP + -0x8]
  0124:008a  MUL word ptr ES:[BX + 0x6]
  0124:008e  ADD AX,word ptr ES:[BX]
  0124:0091  MOV CX,word ptr ES:[BX + 0x2]
  0124:0095  MOV word ptr [BP + -0x1a],AX
  0124:0098  MOV word ptr [BP + -0x18],CX
  0124:009b  LES BX,[BP + 0x8]
  0124:009e  MOV word ptr ES:[BX],0x0
  0124:00a3  LES BX,[BP + -0x1a]
  0124:00a6  PUSH ES
  0124:00a7  LES SI,[BP + 0x8]
  0124:00aa  MOV DI,word ptr ES:[SI]
  0124:00ad  POP ES
  0124:00ae  MOV AL,byte ptr ES:[BX + DI]
  0124:00b1  OR AL,AL
  0124:00b3  JZ 0x0124:00cc
  0124:00b5  LES SI,[BP + -0x8]
  0124:00b8  CMP word ptr ES:[SI + 0x4],DI
  0124:00bc  JBE 0x0124:00cc
  0124:00be  LES BX,[BP + 0xc]
  0124:00c1  MOV byte ptr ES:[BX + DI],AL
  0124:00c4  LES BX,[BP + 0x8]
  0124:00c7  INC word ptr ES:[BX]
  0124:00ca  JMP 0x0124:00a3
  0124:00cc  MOV AX,0x2
  0124:00cf  MOV SP,BP
  0124:00d1  POP BP
  0124:00d2  POP DS
  0124:00d3  RETF 0xe
