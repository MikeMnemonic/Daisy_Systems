
DEPG06_31_MAY_84_0002:
  01ac:0002  PUSH DS
  01ac:0003  MOV DS,word ptr CS:[0x0]
  01ac:0008  PUSH BP
  01ac:0009  MOV BP,SP
  01ac:000b  PUSH CX
  01ac:000c  PUSH CX
  01ac:000d  LES BX,[BP + 0x1a]
  01ac:0010  LES AX,ES:[BX]
  01ac:0013  PUSH ES
  01ac:0014  LES BX,[BP + 0x16]
  01ac:0017  MOV word ptr ES:[BX],AX
  01ac:001a  POP DX
  01ac:001b  MOV word ptr ES:[BX + 0x2],DX
  01ac:001f  LES SI,[BP + 0x12]
  01ac:0022  LES CX,ES:[SI]
  01ac:0025  PUSH ES
  01ac:0026  LES BX,[BP + 0xe]
  01ac:0029  MOV word ptr ES:[BX],CX
  01ac:002c  POP DI
  01ac:002d  MOV word ptr ES:[BX + 0x2],DI
  01ac:0031  OR DX,AX
  01ac:0033  JNZ 0x01ac:0038
  01ac:0035  JMP 0x01ac:00d3
  01ac:0038  LES BX,[BP + 0x1e]
  01ac:003b  PUSH ES
  01ac:003c  PUSH BX
  01ac:003d  LES BX,[BP + 0x16]
  01ac:0040  LES BX,ES:[BX]
  01ac:0043  PUSH ES
  01ac:0044  PUSH BX
  01ac:0045  LES BX,[BP + 0x1a]
  01ac:0048  PUSH ES
  01ac:0049  PUSH BX
  01ac:004a  MOV AX,0xff
  01ac:004d  PUSH AX
  01ac:004e  CALLF 0x015c:02b0
  01ac:0053  MOV word ptr [BP + -0x2],AX
  01ac:0056  CMP AX,-0x1
  01ac:0059  JLE 0x01ac:00d6
  01ac:005b  LES BX,[BP + 0x1e]
  01ac:005e  PUSH ES
  01ac:005f  PUSH BX
  01ac:0060  LES BX,[BP + 0x1a]
  01ac:0063  LES BX,ES:[BX]
  01ac:0066  PUSH ES
  01ac:0067  PUSH BX
  01ac:0068  LES BX,[BP + 0x12]
  01ac:006b  PUSH ES
  01ac:006c  PUSH BX
  01ac:006d  CALLF 0x012a:0002
  01ac:0072  MOV word ptr [BP + -0x2],AX
  01ac:0075  CMP AX,-0x1
  01ac:0078  JLE 0x01ac:00d6
  01ac:007a  LES BX,[BP + 0x1e]
  01ac:007d  PUSH ES
  01ac:007e  PUSH BX
  01ac:007f  LES BX,[BP + 0x1a]
  01ac:0082  LES BX,ES:[BX]
  01ac:0085  PUSH ES
  01ac:0086  PUSH BX
  01ac:0087  LES BX,[BP + 0x16]
  01ac:008a  LES BX,ES:[BX]
  01ac:008d  PUSH ES
  01ac:008e  PUSH BX
  01ac:008f  LES BX,[BP + 0x12]
  01ac:0092  LES BX,ES:[BX]
  01ac:0095  PUSH ES
  01ac:0096  PUSH BX
  01ac:0097  LES BX,[BP + 0xe]
  01ac:009a  LES BX,ES:[BX]
  01ac:009d  PUSH ES
  01ac:009e  PUSH BX
  01ac:009f  LES BX,[BP + 0x8]
  01ac:00a2  PUSH ES
  01ac:00a3  PUSH BX
  01ac:00a4  CALLF 0x01a6:0002
  01ac:00a9  MOV word ptr [BP + -0x2],AX
  01ac:00ac  CMP AX,-0x1
  01ac:00af  JG 0x01ac:00d3
  01ac:00b1  LES BX,[BP + 0x1e]
  01ac:00b4  PUSH ES
  01ac:00b5  PUSH BX
  01ac:00b6  LES BX,[BP + 0x12]
  01ac:00b9  LES BX,ES:[BX]
  01ac:00bc  PUSH ES
  01ac:00bd  PUSH BX
  01ac:00be  LES BX,[BP + 0x1a]
  01ac:00c1  LES BX,ES:[BX]
  01ac:00c4  PUSH ES
  01ac:00c5  PUSH BX
  01ac:00c6  CALLF 0x0160:00cb
  01ac:00cb  MOV word ptr [BP + -0x4],AX
  01ac:00ce  MOV AX,word ptr [BP + -0x2]
  01ac:00d1  JMP 0x01ac:00d6
  01ac:00d3  MOV AX,0x2
  01ac:00d6  MOV SP,BP
  01ac:00d8  POP BP
  01ac:00d9  POP DS
  01ac:00da  RETF 0x1a
