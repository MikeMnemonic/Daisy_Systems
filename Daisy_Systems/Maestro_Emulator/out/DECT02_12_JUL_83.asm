
DECT02_12_JUL_83_0002:
  00fc:0002  PUSH DS
  00fc:0003  MOV DS,word ptr CS:[0x0]
  00fc:0008  PUSH BP
  00fc:0009  MOV BP,SP
  00fc:000b  SUB SP,0xc
  00fc:000e  LES BX,[BP + 0x8]
  00fc:0011  LEA AX,[BX + 0x74]
  00fc:0014  MOV word ptr [BP + -0x4],AX
  00fc:0017  MOV word ptr [BP + -0x2],ES
  00fc:001a  LES BX,[BP + 0x8]
  00fc:001d  LES AX,ES:[BX + 0x74]
  00fc:0021  MOV word ptr [BP + -0x8],AX
  00fc:0024  MOV word ptr [BP + -0x6],ES
  00fc:0027  LES BX,[BP + -0x4]
  00fc:002a  CMP word ptr ES:[BX + 0x8],0x0
  00fc:002f  JZ 0x00fc:005c
  00fc:0031  MOV word ptr [BP + -0xa],0x0
  00fc:0036  LES BX,[BP + -0x4]
  00fc:0039  MOV AX,word ptr ES:[BX + 0x8]
  00fc:003d  DEC AX
  00fc:003e  MOV CX,word ptr [BP + -0xa]
  00fc:0041  CMP AX,CX
  00fc:0043  JC 0x00fc:005c
  00fc:0045  MOV AX,CX
  00fc:0047  MOV CX,0x1a
  00fc:004a  MUL CX
  00fc:004c  MOV SI,AX
  00fc:004e  LES BX,[BP + -0x8]
  00fc:0051  MOV word ptr ES:[BX + SI + 0x16],0x0
  00fc:0057  INC word ptr [BP + -0xa]
  00fc:005a  JNZ 0x00fc:0036
  00fc:005c  LES BX,[BP + 0x8]
  00fc:005f  PUSH ES
  00fc:0060  PUSH BX
  00fc:0061  MOV AL,0x2
  00fc:0063  PUSH AX
  00fc:0064  CALL 0x00fc:0084
  00fc:0067  MOV word ptr [BP + -0xc],AX
  00fc:006a  CMP AX,-0x1
  00fc:006d  JLE 0x00fc:007d
  00fc:006f  LES BX,[BP + 0x8]
  00fc:0072  PUSH ES
  00fc:0073  PUSH BX
  00fc:0074  MOV AL,0x5
  00fc:0076  PUSH AX
  00fc:0077  CALL 0x00fc:0084
  00fc:007a  MOV word ptr [BP + -0xc],AX
  00fc:007d  MOV SP,BP
  00fc:007f  POP BP
  00fc:0080  POP DS
  00fc:0081  RETF 0x4

FUN_00fc_0084:
  00fc:0084  PUSH BP
  00fc:0085  MOV BP,SP
  00fc:0087  SUB SP,0x12
  00fc:008a  LES BX,[BP + 0x6]
  00fc:008d  LEA AX,[BX + 0x74]
  00fc:0090  MOV word ptr [BP + -0xa],AX
  00fc:0093  MOV word ptr [BP + -0x8],ES
  00fc:0096  LES BX,[BP + 0x6]
  00fc:0099  LES AX,ES:[BX + 0x74]
  00fc:009d  MOV word ptr [BP + -0xe],AX
  00fc:00a0  MOV word ptr [BP + -0xc],ES
  00fc:00a3  MOV AX,0x0
  00fc:00a6  MOV DX,AX
  00fc:00a8  MOV word ptr [BP + -0x6],AX
  00fc:00ab  MOV word ptr [BP + -0x4],DX
  00fc:00ae  MOV word ptr [BP + -0x2],0x0
  00fc:00b3  LES BX,[BP + -0x6]
  00fc:00b6  PUSH ES
  00fc:00b7  PUSH BX
  00fc:00b8  LEA AX,[BP + -0x2]
  00fc:00bb  PUSH SS
  00fc:00bc  PUSH AX
  00fc:00bd  LES BX,[BP + 0x6]
  00fc:00c0  PUSH ES
  00fc:00c1  PUSH BX
  00fc:00c2  PUSH word ptr [BP + 0x4]
  00fc:00c5  CALLF 0x0136:0002
  00fc:00ca  MOV word ptr [BP + -0x6],BX
  00fc:00cd  MOV word ptr [BP + -0x4],ES
  00fc:00d0  MOV AX,ES
  00fc:00d2  OR AX,BX
  00fc:00d4  JNZ 0x00fc:00db
  00fc:00d6  MOV AX,0x2
  00fc:00d9  JMP 0x00fc:00fe
  00fc:00db  MOV AX,word ptr [BP + -0x6]
  00fc:00de  ADD AX,0x12
  00fc:00e1  MOV CX,word ptr [BP + -0x4]
  00fc:00e4  MOV word ptr [BP + -0x12],AX
  00fc:00e7  MOV word ptr [BP + -0x10],CX
  00fc:00ea  LES BX,[BP + -0xa]
  00fc:00ed  MOV DX,word ptr ES:[BX + 0x8]
  00fc:00f1  MOV BX,AX
  00fc:00f3  MOV CX,ES
  00fc:00f5  CMP DX,word ptr ES:[BX + 0xe]
  00fc:00f9  JA 0x00fc:0104
  00fc:00fb  MOV AX,0xfe51
  00fc:00fe  MOV SP,BP
  00fc:0100  POP BP
  00fc:0101  RET 0x6
  00fc:0104  LES BX,[BP + -0x12]
  00fc:0107  MOV AX,word ptr ES:[BX + 0xe]
  00fc:010b  MOV CX,0x1a
  00fc:010e  MUL CX
  00fc:0110  MOV SI,AX
  00fc:0112  LES BX,[BP + -0xe]
  00fc:0115  INC word ptr ES:[BX + SI + 0x16]
  00fc:0119  JMP 0x00fc:00b3
