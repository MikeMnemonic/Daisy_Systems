
DECT01_14_JUL_83_0002:
  00fa:0002  PUSH DS
  00fa:0003  MOV DS,word ptr CS:[0x0]
  00fa:0008  PUSH BP
  00fa:0009  MOV BP,SP
  00fa:000b  PUSH CX
  00fa:000c  PUSH CX
  00fa:000d  LES BX,[BP + 0xa]
  00fa:0010  LES BX,ES:[BX + 0x74]
  00fa:0014  PUSH ES
  00fa:0015  PUSH BX
  00fa:0016  LES BX,[BP + 0xa]
  00fa:0019  LES BX,ES:[BX + 0x88]
  00fa:001e  PUSH ES
  00fa:001f  PUSH BX
  00fa:0020  PUSH word ptr [BP + 0x8]
  00fa:0023  CALLF 0x00cb:0002
  00fa:0028  MOV word ptr [BP + -0x4],BX
  00fa:002b  MOV word ptr [BP + -0x2],ES
  00fa:002e  MOV AX,word ptr [BP + -0x4]
  00fa:0031  ADD AX,word ptr ES:[BX + 0x1]
  00fa:0035  MOV CX,word ptr [BP + -0x2]
  00fa:0038  MOV BX,AX
  00fa:003a  MOV CX,ES
  00fa:003c  MOV SP,BP
  00fa:003e  POP BP
  00fa:003f  POP DS
  00fa:0040  RETF 0x6
