
DETB03_12_JUL_83_0002:
  01b4:0002  PUSH DS
  01b4:0003  MOV DS,word ptr CS:[0x0]
  01b4:0008  PUSH BP
  01b4:0009  MOV BP,SP
  01b4:000b  PUSH CX
  01b4:000c  MOV AX,word ptr [BP + 0xa]
  01b4:000f  OR AX,word ptr [BP + 0x8]
  01b4:0012  JZ 0x01b4:004f
  01b4:0014  LES BX,[BP + 0x8]
  01b4:0017  MOV AX,word ptr ES:[BX + 0x2]
  01b4:001b  OR AX,word ptr ES:[BX]
  01b4:001e  JZ 0x01b4:004f
  01b4:0020  LES BX,[BP + 0x8]
  01b4:0023  LES BX,ES:[BX]
  01b4:0026  PUSH ES
  01b4:0027  PUSH BX
  01b4:0028  CALLF 0x01fa:0090
  01b4:002d  MOV word ptr [BP + -0x2],AX
  01b4:0030  CMP AX,-0x1
  01b4:0033  JG 0x01b4:003a
  01b4:0035  MOV AX,0xfeca
  01b4:0038  JMP 0x01b4:0052
  01b4:003a  MOV AX,0x0
  01b4:003d  MOV DX,AX
  01b4:003f  LES BX,[BP + 0x8]
  01b4:0042  MOV word ptr ES:[BX],AX
  01b4:0045  MOV word ptr ES:[BX + 0x2],DX
  01b4:0049  MOV word ptr ES:[BX + 0xa],0x0
  01b4:004f  MOV AX,0x2
  01b4:0052  MOV SP,BP
  01b4:0054  POP BP
  01b4:0055  POP DS
  01b4:0056  RETF 0x4
