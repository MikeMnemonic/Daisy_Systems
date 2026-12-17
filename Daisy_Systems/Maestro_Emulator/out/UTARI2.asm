
UTARI2_0002:
  01e2:0002  PUSH DS
  01e2:0003  MOV DS,word ptr CS:[0x0]
  01e2:0008  PUSH BP
  01e2:0009  MOV BP,SP
  01e2:000b  PUSH CX
  01e2:000c  PUSH CX
  01e2:000d  MOV AX,word ptr [BP + 0x8]
  01e2:0010  ADD AX,word ptr [BP + 0xa]
  01e2:0013  MOV word ptr [BP + -0x4],AX
  01e2:0016  MOV AX,word ptr [BP + 0xc]
  01e2:0019  MOV word ptr [BP + -0x2],AX
  01e2:001c  LES BX,[BP + -0x4]
  01e2:001f  MOV SP,BP
  01e2:0021  POP BP
  01e2:0022  POP DS
  01e2:0023  RETF 0x6

UTARI2_0026:
  01e2:0026  PUSH DS
  01e2:0027  MOV DS,word ptr CS:[0x0]
  01e2:002c  PUSH BP
  01e2:002d  MOV BP,SP
  01e2:002f  MOV AX,word ptr [BP + 0xc]
  01e2:0032  SUB AX,word ptr [BP + 0x8]
  01e2:0035  POP BP
  01e2:0036  POP DS
  01e2:0037  RETF 0x8

UTARI2_0240:
  01e2:0240  PUSH DS
  01e2:0241  MOV DS,word ptr CS:[0x0]
  01e2:0246  PUSH BP
  01e2:0247  MOV BP,SP
  01e2:0249  MOV AX,word ptr [BP + 0xa]
  01e2:024c  CMP AX,word ptr [BP + 0x8]
  01e2:024f  JC 0x01e2:0254
  01e2:0251  MOV AX,word ptr [BP + 0x8]
  01e2:0254  POP BP
  01e2:0255  POP DS
  01e2:0256  RETF 0x4

UTARI2_0259:
  01e2:0259  PUSH DS
  01e2:025a  MOV DS,word ptr CS:[0x0]
  01e2:025f  PUSH BP
  01e2:0260  MOV BP,SP
  01e2:0262  MOV AX,word ptr [BP + 0xa]
  01e2:0265  CMP AX,word ptr [BP + 0x8]
  01e2:0268  JA 0x01e2:026d
  01e2:026a  MOV AX,word ptr [BP + 0x8]
  01e2:026d  POP BP
  01e2:026e  POP DS
  01e2:026f  RETF 0x4
