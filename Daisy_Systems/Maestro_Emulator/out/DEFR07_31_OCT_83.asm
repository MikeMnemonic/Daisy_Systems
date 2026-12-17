
DEFR07_31_OCT_83_0002:
  0164:0002  PUSH DS
  0164:0003  MOV DS,word ptr CS:[0x0]
  0164:0008  PUSH BP
  0164:0009  MOV BP,SP
  0164:000b  SUB SP,0x8
  0164:000e  MOV AX,word ptr [BP + 0xa]
  0164:0011  OR AX,word ptr [BP + 0x8]
  0164:0014  JZ 0x0164:006f
  0164:0016  MOV AX,word ptr [BP + 0x8]
  0164:0019  LES BX,[BP + 0x8]
  0164:001c  ADD AX,word ptr ES:[BX + 0x1]
  0164:0020  MOV CX,word ptr [BP + 0xa]
  0164:0023  MOV word ptr [BP + -0x4],AX
  0164:0026  MOV word ptr [BP + -0x2],CX
  0164:0029  MOV AX,word ptr [BP + 0x8]
  0164:002c  LES BX,[BP + 0x8]
  0164:002f  ADD AX,word ptr ES:[BX + 0x6]
  0164:0033  MOV CX,word ptr [BP + 0xa]
  0164:0036  MOV CX,word ptr [BP + -0x4]
  0164:0039  CMP AX,CX
  0164:003b  JBE 0x0164:0057
  0164:003d  LES AX,[BP + -0x4]
  0164:0040  MOV word ptr [BP + -0x8],AX
  0164:0043  MOV word ptr [BP + -0x6],ES
  0164:0046  MOV BX,AX
  0164:0048  ADD CX,word ptr ES:[BX + 0x1]
  0164:004c  MOV AX,word ptr [BP + -0x2]
  0164:004f  MOV word ptr [BP + -0x4],CX
  0164:0052  MOV word ptr [BP + -0x2],AX
  0164:0055  JMP 0x0164:0029
  0164:0057  LES AX,[BP + -0x8]
  0164:005a  MOV word ptr [BP + -0x4],AX
  0164:005d  MOV word ptr [BP + -0x2],ES
  0164:0060  MOV BX,AX
  0164:0062  CMP byte ptr ES:[BX + 0x3],0x0
  0164:0067  JNZ 0x0164:006f
  0164:0069  MOV AX,word ptr ES:[BX + 0x1]
  0164:006d  JMP 0x0164:0072
  0164:006f  MOV AX,0x0
  0164:0072  MOV SP,BP
  0164:0074  POP BP
  0164:0075  POP DS
  0164:0076  RETF 0x4
