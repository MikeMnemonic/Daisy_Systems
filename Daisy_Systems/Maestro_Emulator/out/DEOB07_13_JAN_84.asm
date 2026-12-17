
DEOB07_13_JAN_84_0002:
  0198:0002  PUSH DS
  0198:0003  MOV DS,word ptr CS:[0x0]
  0198:0008  PUSH BP
  0198:0009  MOV BP,SP
  0198:000b  SUB SP,0x6
  0198:000e  LES BX,[BP + 0xe]
  0198:0011  LES BX,ES:[BX + 0x2]
  0198:0015  MOV word ptr [BP + -0x4],BX
  0198:0018  MOV word ptr [BP + -0x2],ES
  0198:001b  CMP byte ptr ES:[BX + 0x13],0x4
  0198:0020  JBE 0x0198:0028
  0198:0022  MOV AX,0xfe51
  0198:0025  JMP 0x0198:00ed
  0198:0028  LES BX,[BP + -0x4]
  0198:002b  MOV BL,byte ptr ES:[BX + 0x13]
  0198:002f  MOV BH,0x0
  0198:0031  SHL BX,0x1
  0198:0033  JMP word ptr CS:[BX + 0x38]
  0198:0040  LES BX,[BP + 0xe]
  0198:0043  PUSH ES
  0198:0044  PUSH BX
  0198:0045  LES BX,[BP + 0xa]
  0198:0048  PUSH word ptr ES:[BX + 0xa]
  0198:004c  PUSH word ptr ES:[BX + 0xc]
  0198:0050  MOV AX,0x1
  0198:0053  PUSH AX
  0198:0054  PUSH word ptr [BP + 0x8]
  0198:0057  JMP 0x0198:0074
  0198:0059  LES BX,[BP + 0xe]
  0198:005c  PUSH ES
  0198:005d  PUSH BX
  0198:005e  LES BX,[BP + 0xa]
  0198:0061  MOV AX,word ptr ES:[BX + 0xa]
  0198:0065  MOV CX,word ptr [BP + 0x8]
  0198:0068  SUB AX,CX
  0198:006a  PUSH AX
  0198:006b  PUSH word ptr ES:[BX + 0xc]
  0198:006f  MOV AX,0x1
  0198:0072  PUSH AX
  0198:0073  PUSH CX
  0198:0074  CALLF 0x0180:004e
  0198:0079  MOV word ptr [BP + -0x6],AX
  0198:007c  CMP AX,-0x1
  0198:007f  JLE 0x0198:00ed
  0198:0081  MOV AX,word ptr [BP + 0x8]
  0198:0084  LES BX,[BP + 0xa]
  0198:0087  MOV word ptr ES:[BX + 0x12],AX
  0198:008b  MOV AX,0x1
  0198:008e  MOV word ptr ES:[BX + 0x14],AX
  0198:0092  MOV byte ptr ES:[BX + 0x11],AL
  0198:0096  JMP 0x0198:00ea
  0198:0098  LES BX,[BP + 0xe]
  0198:009b  PUSH ES
  0198:009c  PUSH BX
  0198:009d  LES BX,[BP + 0xa]
  0198:00a0  PUSH word ptr ES:[BX + 0xa]
  0198:00a4  PUSH word ptr ES:[BX + 0xc]
  0198:00a8  PUSH word ptr [BP + 0x8]
  0198:00ab  JMP 0x0198:00c4
  0198:00ad  LES BX,[BP + 0xe]
  0198:00b0  PUSH ES
  0198:00b1  PUSH BX
  0198:00b2  LES BX,[BP + 0xa]
  0198:00b5  PUSH word ptr ES:[BX + 0xa]
  0198:00b9  MOV AX,word ptr ES:[BX + 0xc]
  0198:00bd  MOV CX,word ptr [BP + 0x8]
  0198:00c0  SUB AX,CX
  0198:00c2  PUSH AX
  0198:00c3  PUSH CX
  0198:00c4  MOV AX,0x1
  0198:00c7  PUSH AX
  0198:00c8  CALLF 0x0180:004e
  0198:00cd  MOV word ptr [BP + -0x6],AX
  0198:00d0  CMP AX,-0x1
  0198:00d3  JLE 0x0198:00ed
  0198:00d5  LES BX,[BP + 0xa]
  0198:00d8  MOV word ptr ES:[BX + 0x12],0x1
  0198:00de  MOV AX,word ptr [BP + 0x8]
  0198:00e1  MOV word ptr ES:[BX + 0x14],AX
  0198:00e5  MOV byte ptr ES:[BX + 0x11],0x2
  0198:00ea  MOV AX,0x2
  0198:00ed  MOV SP,BP
  0198:00ef  POP BP
  0198:00f0  POP DS
  0198:00f1  RETF 0xa
