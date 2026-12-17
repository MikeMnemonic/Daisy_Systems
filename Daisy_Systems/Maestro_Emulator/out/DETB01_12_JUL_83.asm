
DETB01_12_JUL_83_0002:
  01b0:0002  PUSH DS
  01b0:0003  MOV DS,word ptr CS:[0x0]
  01b0:0008  PUSH BP
  01b0:0009  MOV BP,SP
  01b0:000b  SUB SP,0x8
  01b0:000e  LES BX,[BP + 0x8]
  01b0:0011  MOV AX,word ptr ES:[BX + 0xc]
  01b0:0015  CMP AX,word ptr ES:[BX + 0xa]
  01b0:0019  JNC 0x01b0:001e
  01b0:001b  JMP 0x01b0:00e5
  01b0:001e  LES BX,[BP + 0x8]
  01b0:0021  MOV AX,word ptr ES:[BX + 0xe]
  01b0:0025  MOV word ptr [BP + -0x6],AX
  01b0:0028  MOV CX,word ptr ES:[BX + 0xa]
  01b0:002c  CMP CX,AX
  01b0:002e  JC 0x01b0:0037
  01b0:0030  ADD CX,word ptr ES:[BX + 0x10]
  01b0:0034  MOV word ptr [BP + -0x6],CX
  01b0:0037  LES BX,[BP + 0x8]
  01b0:003a  MOV AX,word ptr ES:[BX + 0x12]
  01b0:003e  CMP AX,word ptr [BP + -0x6]
  01b0:0041  JNC 0x01b0:004c
  01b0:0043  CMP word ptr ES:[BX + 0xc],AX
  01b0:0047  JNC 0x01b0:0076
  01b0:0049  MOV word ptr [BP + -0x6],AX
  01b0:004c  LEA AX,[BP + -0x4]
  01b0:004f  PUSH SS
  01b0:0050  PUSH AX
  01b0:0051  MOV AX,word ptr [BP + -0x6]
  01b0:0054  LES BX,[BP + 0x8]
  01b0:0057  MUL word ptr ES:[BX + 0x6]
  01b0:005b  MOV DX,0x0
  01b0:005e  PUSH DX
  01b0:005f  PUSH AX
  01b0:0060  MOV AX,0x0
  01b0:0063  PUSH AX
  01b0:0064  CALLF 0x01fa:0087
  01b0:0069  MOV word ptr [BP + -0x8],AX
  01b0:006c  CMP AX,-0x1
  01b0:006f  JG 0x01b0:007b
  01b0:0071  MOV AX,0xfe87
  01b0:0074  JMP 0x01b0:00e8
  01b0:0076  MOV AX,0xfe71
  01b0:0079  JMP 0x01b0:00e8
  01b0:007b  LES BX,[BP + 0x8]
  01b0:007e  LES AX,ES:[BX]
  01b0:0081  MOV DI,ES
  01b0:0083  OR DI,AX
  01b0:0085  JZ 0x01b0:00cb
  01b0:0087  LES BX,[BP + 0x8]
  01b0:008a  MOV AX,word ptr ES:[BX + 0xa]
  01b0:008e  MUL word ptr ES:[BX + 0x6]
  01b0:0092  LES SI,ES:[BX]
  01b0:0095  MOV CX,AX
  01b0:0097  PUSH ES
  01b0:0098  LES DI,[BP + -0x4]
  01b0:009b  PUSH DS
  01b0:009c  MOV DS,word ptr [BP + -0xa]
  01b0:009f  CLD
  01b0:00a0  MOVSB.REP ES:DI,SI
  01b0:00a2  POP DS
  01b0:00a3  POP CX
  01b0:00a4  LES BX,[BP + 0x8]
  01b0:00a7  LES BX,ES:[BX]
  01b0:00aa  PUSH ES
  01b0:00ab  PUSH BX
  01b0:00ac  CALLF 0x01fa:0090
  01b0:00b1  MOV word ptr [BP + -0x8],AX
  01b0:00b4  CMP AX,-0x1
  01b0:00b7  JG 0x01b0:00cb
  01b0:00b9  LES BX,[BP + -0x4]
  01b0:00bc  PUSH ES
  01b0:00bd  PUSH BX
  01b0:00be  CALLF 0x01fa:0090
  01b0:00c3  MOV word ptr [BP + -0x8],AX
  01b0:00c6  MOV AX,0xfeca
  01b0:00c9  JMP 0x01b0:00e8
  01b0:00cb  MOV AX,word ptr [BP + -0x6]
  01b0:00ce  LES BX,[BP + 0x8]
  01b0:00d1  MOV word ptr ES:[BX + 0xa],AX
  01b0:00d5  PUSH ES
  01b0:00d6  LES AX,[BP + -0x4]
  01b0:00d9  PUSH ES
  01b0:00da  MOV ES,word ptr [BP + -0xa]
  01b0:00dd  MOV word ptr ES:[BX],AX
  01b0:00e0  POP DX
  01b0:00e1  MOV word ptr ES:[BX + 0x2],DX
  01b0:00e5  MOV AX,0x2
  01b0:00e8  MOV SP,BP
  01b0:00ea  POP BP
  01b0:00eb  POP DS
  01b0:00ec  RETF 0x4
