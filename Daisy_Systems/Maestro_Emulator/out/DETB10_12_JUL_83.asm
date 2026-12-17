
DETB10_12_JUL_83_0002:
  01c2:0002  PUSH DS
  01c2:0003  MOV DS,word ptr CS:[0x0]
  01c2:0008  PUSH BP
  01c2:0009  MOV BP,SP
  01c2:000b  SUB SP,0x8
  01c2:000e  LES BX,[BP + 0x8]
  01c2:0011  CMP word ptr ES:[BX + 0xc],0x0
  01c2:0016  JZ 0x01c2:002a
  01c2:0018  LES BX,[BP + 0x8]
  01c2:001b  MOV AX,word ptr ES:[BX + 0xc]
  01c2:001f  DEC AX
  01c2:0020  MOV word ptr ES:[BX + 0xc],AX
  01c2:0024  CMP word ptr ES:[BX + 0x8],AX
  01c2:0028  JA 0x01c2:002f
  01c2:002a  MOV AX,0xfe63
  01c2:002d  JMP 0x01c2:007f
  01c2:002f  LES BX,[BP + 0x8]
  01c2:0032  MOV CX,word ptr ES:[BX + 0xc]
  01c2:0036  MOV AX,word ptr ES:[BX + 0x8]
  01c2:003a  SUB AX,CX
  01c2:003c  DEC AX
  01c2:003d  MOV DX,word ptr ES:[BX + 0x6]
  01c2:0041  PUSH DX
  01c2:0042  MUL DX
  01c2:0044  MOV word ptr [BP + -0x2],AX
  01c2:0047  XCHG AX,CX
  01c2:0048  POP CX
  01c2:0049  MUL CX
  01c2:004b  ADD AX,word ptr ES:[BX]
  01c2:004e  MOV DX,word ptr ES:[BX + 0x2]
  01c2:0052  MOV word ptr [BP + -0x6],AX
  01c2:0055  MOV word ptr [BP + -0x4],DX
  01c2:0058  ADD CX,word ptr [BP + -0x6]
  01c2:005b  MOV BX,word ptr [BP + -0x4]
  01c2:005e  MOV SI,CX
  01c2:0060  MOV DI,AX
  01c2:0062  MOV CX,word ptr [BP + -0x2]
  01c2:0065  MOV DX,ES
  01c2:0067  PUSH DS
  01c2:0068  MOV BX,DS
  01c2:006a  CLD
  01c2:006b  MOVSB.REP ES:DI,SI
  01c2:006d  POP DS
  01c2:006e  LES BX,[BP + 0x8]
  01c2:0071  DEC word ptr ES:[BX + 0x8]
  01c2:0075  JNZ 0x01c2:007c
  01c2:0077  MOV AX,0x3
  01c2:007a  JMP 0x01c2:007f
  01c2:007c  MOV AX,0x2
  01c2:007f  MOV SP,BP
  01c2:0081  POP BP
  01c2:0082  POP DS
  01c2:0083  RETF 0x4
