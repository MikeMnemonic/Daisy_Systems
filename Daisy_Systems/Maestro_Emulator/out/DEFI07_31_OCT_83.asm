
DEFI07_31_OCT_83_0002:
  0130:0002  PUSH DS
  0130:0003  MOV DS,word ptr CS:[0x0]
  0130:0008  PUSH BP
  0130:0009  MOV BP,SP
  0130:000b  PUSH CX
  0130:000c  PUSH CX
  0130:000d  MOV AX,word ptr [BP + 0xe]
  0130:0010  OR AX,word ptr [BP + 0xc]
  0130:0013  JNZ 0x0130:0024
  0130:0015  MOV AX,word ptr [BP + 0x10]
  0130:0018  LES BX,[BP + 0x10]
  0130:001b  ADD AX,word ptr ES:[BX + 0x1]
  0130:001f  MOV CX,word ptr [BP + 0x12]
  0130:0022  JMP 0x0130:0031
  0130:0024  MOV AX,word ptr [BP + 0xc]
  0130:0027  LES BX,[BP + 0xc]
  0130:002a  ADD AX,word ptr ES:[BX + 0x1]
  0130:002e  MOV CX,word ptr [BP + 0xe]
  0130:0031  MOV word ptr [BP + 0xc],AX
  0130:0034  MOV word ptr [BP + 0xe],CX
  0130:0037  MOV AX,word ptr [BP + 0x10]
  0130:003a  LES BX,[BP + 0x10]
  0130:003d  ADD AX,word ptr ES:[BX + 0x6]
  0130:0041  MOV CX,word ptr [BP + 0x12]
  0130:0044  MOV word ptr [BP + -0x4],AX
  0130:0047  MOV word ptr [BP + -0x2],CX
  0130:004a  MOV AX,word ptr [BP + 0xc]
  0130:004d  CMP AX,word ptr [BP + -0x4]
  0130:0050  JNC 0x0130:009f
  0130:0052  LES BX,[BP + 0xc]
  0130:0055  CMP byte ptr ES:[BX],0x0
  0130:0059  JZ 0x0130:0090
  0130:005b  MOV AL,byte ptr ES:[BX + 0x3]
  0130:005f  OR AL,AL
  0130:0061  JZ 0x0130:0084
  0130:0063  MOV CL,byte ptr [BP + 0xa]
  0130:0066  CMP AL,CL
  0130:0068  JZ 0x0130:006f
  0130:006a  CMP CL,0xa
  0130:006d  JBE 0x0130:0084
  0130:006f  LES BX,[BP + 0xc]
  0130:0072  MOV AL,byte ptr [BP + 0x8]
  0130:0075  CMP byte ptr ES:[BX + 0x4],AL
  0130:0079  JZ 0x0130:007f
  0130:007b  CMP AL,0xfe
  0130:007d  JBE 0x0130:0084
  0130:007f  LES BX,[BP + 0xc]
  0130:0082  JMP 0x0130:00a4
  0130:0084  MOV AX,word ptr [BP + 0xc]
  0130:0087  LES BX,[BP + 0xc]
  0130:008a  ADD AX,word ptr ES:[BX + 0x1]
  0130:008e  JMP 0x0130:0094
  0130:0090  MOV AX,word ptr [BP + 0xc]
  0130:0093  INC AX
  0130:0094  MOV CX,word ptr [BP + 0xe]
  0130:0097  MOV word ptr [BP + 0xc],AX
  0130:009a  MOV word ptr [BP + 0xe],CX
  0130:009d  JMP 0x0130:004a
  0130:009f  MOV BX,0x0
  0130:00a2  MOV BX,ES
  0130:00a4  MOV SP,BP
  0130:00a6  POP BP
  0130:00a7  POP DS
  0130:00a8  RETF 0xc
