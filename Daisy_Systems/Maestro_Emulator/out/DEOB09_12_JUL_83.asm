
DEOB09_12_JUL_83_0002:
  019c:0002  PUSH DS
  019c:0003  MOV DS,word ptr CS:[0x0]
  019c:0008  PUSH BP
  019c:0009  MOV BP,SP
  019c:000b  SUB SP,0x1a
  019c:000e  MOV AX,0x0
  019c:0011  MOV DX,AX
  019c:0013  MOV word ptr [BP + -0x4],AX
  019c:0016  MOV word ptr [BP + -0x2],DX
  019c:0019  LES BX,[BP + 0xc]
  019c:001c  PUSH ES
  019c:001d  PUSH BX
  019c:001e  PUSH DX
  019c:001f  PUSH AX
  019c:0020  MOV AL,0x1
  019c:0022  PUSH AX
  019c:0023  MOV AL,0xff
  019c:0025  PUSH AX
  019c:0026  CALLF 0x0130:0002
  019c:002b  MOV word ptr [BP + -0x4],BX
  019c:002e  MOV word ptr [BP + -0x2],ES
  019c:0031  MOV AX,ES
  019c:0033  OR AX,BX
  019c:0035  JZ 0x019c:0060
  019c:0037  LES BX,[BP + -0x4]
  019c:003a  MOV AX,word ptr ES:[BX + 0xa]
  019c:003e  MOV word ptr [BP + -0x14],AX
  019c:0041  MOV CX,word ptr ES:[BX + 0xc]
  019c:0045  MOV word ptr [BP + -0x12],CX
  019c:0048  MOV word ptr [BP + -0x18],AX
  019c:004b  MOV word ptr [BP + -0x16],CX
  019c:004e  LES AX,[BP + -0x4]
  019c:0051  MOV DI,ES
  019c:0053  OR DI,AX
  019c:0055  JZ 0x019c:00d1
  019c:0057  MOV BX,AX
  019c:0059  CMP byte ptr ES:[BX + 0x3],0xa
  019c:005e  JBE 0x019c:0066
  019c:0060  MOV AX,0xfe9c
  019c:0063  JMP 0x019c:00f8
  019c:0066  LES BX,[BP + 0x10]
  019c:0069  PUSH ES
  019c:006a  PUSH BX
  019c:006b  LES BX,[BP + -0x4]
  019c:006e  PUSH ES
  019c:006f  PUSH BX
  019c:0070  LEA AX,[BP + -0xc]
  019c:0073  PUSH SS
  019c:0074  PUSH AX
  019c:0075  LEA AX,[BP + -0x10]
  019c:0078  PUSH SS
  019c:0079  PUSH AX
  019c:007a  CALLF 0x019e:0364
  019c:007f  MOV word ptr [BP + -0x1a],AX
  019c:0082  CMP AX,-0x1
  019c:0085  JLE 0x019c:00f8
  019c:0087  MOV AX,word ptr [BP + -0xc]
  019c:008a  CMP AX,word ptr [BP + -0x14]
  019c:008d  JGE 0x019c:0092
  019c:008f  MOV word ptr [BP + -0x14],AX
  019c:0092  MOV AX,word ptr [BP + -0xa]
  019c:0095  CMP AX,word ptr [BP + -0x12]
  019c:0098  JGE 0x019c:009d
  019c:009a  MOV word ptr [BP + -0x12],AX
  019c:009d  MOV AX,word ptr [BP + -0x10]
  019c:00a0  CMP AX,word ptr [BP + -0x18]
  019c:00a3  JLE 0x019c:00a8
  019c:00a5  MOV word ptr [BP + -0x18],AX
  019c:00a8  MOV AX,word ptr [BP + -0xe]
  019c:00ab  CMP AX,word ptr [BP + -0x16]
  019c:00ae  JLE 0x019c:00b3
  019c:00b0  MOV word ptr [BP + -0x16],AX
  019c:00b3  LES BX,[BP + 0xc]
  019c:00b6  PUSH ES
  019c:00b7  PUSH BX
  019c:00b8  LES BX,[BP + -0x4]
  019c:00bb  PUSH ES
  019c:00bc  PUSH BX
  019c:00bd  MOV AL,0x1
  019c:00bf  PUSH AX
  019c:00c0  MOV AL,0xff
  019c:00c2  PUSH AX
  019c:00c3  CALLF 0x0130:0002
  019c:00c8  MOV word ptr [BP + -0x4],BX
  019c:00cb  MOV word ptr [BP + -0x2],ES
  019c:00ce  JMP 0x019c:004e
  019c:00d1  MOV AX,word ptr [BP + -0x14]
  019c:00d4  LES BX,[BP + 0x8]
  019c:00d7  MOV word ptr ES:[BX],AX
  019c:00da  MOV CX,word ptr [BP + -0x12]
  019c:00dd  MOV word ptr ES:[BX + 0x2],CX
  019c:00e1  MOV DX,word ptr [BP + -0x18]
  019c:00e4  SUB DX,AX
  019c:00e6  INC DX
  019c:00e7  MOV word ptr ES:[BX + 0x6],DX
  019c:00eb  MOV AX,word ptr [BP + -0x16]
  019c:00ee  SUB AX,CX
  019c:00f0  INC AX
  019c:00f1  MOV word ptr ES:[BX + 0x4],AX
  019c:00f5  MOV AX,0x2
  019c:00f8  MOV SP,BP
  019c:00fa  POP BP
  019c:00fb  POP DS
  019c:00fc  RETF 0xc
