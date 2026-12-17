
DEFR12_12_JUL_83_0002:
  016e:0002  PUSH DS
  016e:0003  MOV DS,word ptr CS:[0x0]
  016e:0008  PUSH BP
  016e:0009  MOV BP,SP
  016e:000b  SUB SP,0x1a
  016e:000e  MOV AX,0x0
  016e:0011  MOV DX,AX
  016e:0013  MOV word ptr [BP + -0x4],AX
  016e:0016  MOV word ptr [BP + -0x2],DX
  016e:0019  LES BX,[BP + 0xc]
  016e:001c  PUSH ES
  016e:001d  PUSH BX
  016e:001e  PUSH DX
  016e:001f  PUSH AX
  016e:0020  MOV AL,0xff
  016e:0022  PUSH AX
  016e:0023  PUSH AX
  016e:0024  CALLF 0x0130:0002
  016e:0029  MOV word ptr [BP + -0x4],BX
  016e:002c  MOV word ptr [BP + -0x2],ES
  016e:002f  MOV AX,ES
  016e:0031  OR AX,BX
  016e:0033  JZ 0x016e:0061
  016e:0035  LES BX,[BP + -0x4]
  016e:0038  MOV AX,word ptr ES:[BX + 0xa]
  016e:003c  MOV word ptr [BP + -0x14],AX
  016e:003f  MOV CX,word ptr ES:[BX + 0xc]
  016e:0043  MOV word ptr [BP + -0x12],CX
  016e:0046  MOV word ptr [BP + -0x18],AX
  016e:0049  MOV word ptr [BP + -0x16],CX
  016e:004c  LES AX,[BP + -0x4]
  016e:004f  MOV DI,ES
  016e:0051  OR DI,AX
  016e:0053  JNZ 0x016e:0058
  016e:0055  JMP 0x016e:00fd
  016e:0058  MOV BX,AX
  016e:005a  CMP byte ptr ES:[BX + 0x3],0xa
  016e:005f  JBE 0x016e:0067
  016e:0061  MOV AX,0xfe9c
  016e:0064  JMP 0x016e:0124
  016e:0067  LES BX,[BP + -0x4]
  016e:006a  MOV AL,0x1
  016e:006c  CMP byte ptr ES:[BX],AL
  016e:006f  JNZ 0x016e:0083
  016e:0071  MOV CL,byte ptr ES:[BX + 0x3]
  016e:0075  CMP CL,AL
  016e:0077  JZ 0x016e:0094
  016e:0079  CMP CL,0x2
  016e:007c  JZ 0x016e:0094
  016e:007e  CMP CL,0x7
  016e:0081  JZ 0x016e:0094
  016e:0083  LES BX,[BP + -0x4]
  016e:0086  CMP byte ptr ES:[BX + 0x3],0x3
  016e:008b  JNZ 0x016e:00e1
  016e:008d  CMP byte ptr ES:[BX + 0x4],0x1
  016e:0092  JZ 0x016e:00e1
  016e:0094  LES BX,[BP + 0x10]
  016e:0097  PUSH ES
  016e:0098  PUSH BX
  016e:0099  LES BX,[BP + -0x4]
  016e:009c  PUSH ES
  016e:009d  PUSH BX
  016e:009e  LEA AX,[BP + -0xc]
  016e:00a1  PUSH SS
  016e:00a2  PUSH AX
  016e:00a3  LEA AX,[BP + -0x10]
  016e:00a6  PUSH SS
  016e:00a7  PUSH AX
  016e:00a8  CALLF 0x019e:0364
  016e:00ad  MOV word ptr [BP + -0x1a],AX
  016e:00b0  CMP AX,-0x1
  016e:00b3  JLE 0x016e:0124
  016e:00b5  MOV AX,word ptr [BP + -0xc]
  016e:00b8  CMP AX,word ptr [BP + -0x14]
  016e:00bb  JGE 0x016e:00c0
  016e:00bd  MOV word ptr [BP + -0x14],AX
  016e:00c0  MOV AX,word ptr [BP + -0xa]
  016e:00c3  CMP AX,word ptr [BP + -0x12]
  016e:00c6  JGE 0x016e:00cb
  016e:00c8  MOV word ptr [BP + -0x12],AX
  016e:00cb  MOV AX,word ptr [BP + -0x10]
  016e:00ce  CMP AX,word ptr [BP + -0x18]
  016e:00d1  JLE 0x016e:00d6
  016e:00d3  MOV word ptr [BP + -0x18],AX
  016e:00d6  MOV AX,word ptr [BP + -0xe]
  016e:00d9  CMP AX,word ptr [BP + -0x16]
  016e:00dc  JLE 0x016e:00e1
  016e:00de  MOV word ptr [BP + -0x16],AX
  016e:00e1  LES BX,[BP + 0xc]
  016e:00e4  PUSH ES
  016e:00e5  PUSH BX
  016e:00e6  LES BX,[BP + -0x4]
  016e:00e9  PUSH ES
  016e:00ea  PUSH BX
  016e:00eb  MOV AL,0xff
  016e:00ed  PUSH AX
  016e:00ee  PUSH AX
  016e:00ef  CALLF 0x0130:0002
  016e:00f4  MOV word ptr [BP + -0x4],BX
  016e:00f7  MOV word ptr [BP + -0x2],ES
  016e:00fa  JMP 0x016e:004c
  016e:00fd  MOV AX,word ptr [BP + -0x14]
  016e:0100  LES BX,[BP + 0x8]
  016e:0103  MOV word ptr ES:[BX],AX
  016e:0106  MOV CX,word ptr [BP + -0x12]
  016e:0109  MOV word ptr ES:[BX + 0x2],CX
  016e:010d  MOV DX,word ptr [BP + -0x18]
  016e:0110  SUB DX,AX
  016e:0112  INC DX
  016e:0113  MOV word ptr ES:[BX + 0x6],DX
  016e:0117  MOV AX,word ptr [BP + -0x16]
  016e:011a  SUB AX,CX
  016e:011c  INC AX
  016e:011d  MOV word ptr ES:[BX + 0x4],AX
  016e:0121  MOV AX,0x2
  016e:0124  MOV SP,BP
  016e:0126  POP BP
  016e:0127  POP DS
  016e:0128  RETF 0xc
