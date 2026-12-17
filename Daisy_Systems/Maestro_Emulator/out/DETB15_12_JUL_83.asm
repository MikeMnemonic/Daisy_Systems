
DETB15_12_JUL_83_0002:
  01cc:0002  PUSH DS
  01cc:0003  MOV DS,word ptr CS:[0x0]
  01cc:0008  PUSH BP
  01cc:0009  MOV BP,SP
  01cc:000b  SUB SP,0x6
  01cc:000e  LES BX,[BP + 0x16]
  01cc:0011  MOV AX,word ptr ES:[BX + 0xc]
  01cc:0015  MOV word ptr [BP + -0x6],AX
  01cc:0018  MOV AL,byte ptr [BP + 0x8]
  01cc:001b  RCR AL,0x1
  01cc:001d  JNC 0x01cc:0025
  01cc:001f  MOV word ptr ES:[BX + 0xc],0x0
  01cc:0025  LES BX,[BP + 0x12]
  01cc:0028  LES AX,ES:[BX]
  01cc:002b  MOV word ptr [BP + -0x4],AX
  01cc:002e  MOV word ptr [BP + -0x2],ES
  01cc:0031  LES BX,[BP + 0x16]
  01cc:0034  MOV AX,word ptr ES:[BX + 0x6]
  01cc:0038  MUL word ptr ES:[BX + 0xc]
  01cc:003c  ADD AX,word ptr ES:[BX]
  01cc:003f  MOV CX,word ptr ES:[BX + 0x2]
  01cc:0043  LES BX,[BP + 0x12]
  01cc:0046  MOV word ptr ES:[BX],AX
  01cc:0049  MOV word ptr ES:[BX + 0x2],CX
  01cc:004d  LES BX,[BP + 0x16]
  01cc:0050  MOV AX,word ptr ES:[BX + 0xc]
  01cc:0054  CMP AX,word ptr ES:[BX + 0x8]
  01cc:0058  JNC 0x01cc:00aa
  01cc:005a  LES SI,[BP + 0x12]
  01cc:005d  MOV AX,word ptr [BP + 0xc]
  01cc:0060  ADD AX,word ptr ES:[SI]
  01cc:0063  MOV CX,word ptr ES:[SI + 0x2]
  01cc:0067  MOV SI,AX
  01cc:0069  LES DI,[BP + 0xe]
  01cc:006c  PUSH CX
  01cc:006d  MOV CX,word ptr [BP + 0xa]
  01cc:0070  PUSH DS
  01cc:0071  MOV DS,word ptr [BP + -0x8]
  01cc:0074  CLD
  01cc:0075  MOV DX,CX
  01cc:0077  JCXZ 0x01cc:007f
  01cc:0079  CMPSB.REPE ES:DI,SI
  01cc:007b  JZ 0x01cc:0075
  01cc:007d  SUB DX,CX
  01cc:007f  DEC DX
  01cc:0080  POP DS
  01cc:0081  CMP DX,-0x1
  01cc:0084  POP CX
  01cc:0085  JNZ 0x01cc:0093
  01cc:0087  LES BX,[BP + 0x16]
  01cc:008a  INC word ptr ES:[BX + 0xc]
  01cc:008e  MOV AX,0x2
  01cc:0091  JMP 0x01cc:00c6
  01cc:0093  LES BX,[BP + 0x16]
  01cc:0096  INC word ptr ES:[BX + 0xc]
  01cc:009a  MOV AX,word ptr ES:[BX + 0x6]
  01cc:009e  LES BX,[BP + 0x12]
  01cc:00a1  ADD AX,word ptr ES:[BX]
  01cc:00a4  MOV CX,word ptr ES:[BX + 0x2]
  01cc:00a8  JMP 0x01cc:0046
  01cc:00aa  LES AX,[BP + -0x4]
  01cc:00ad  PUSH ES
  01cc:00ae  LES BX,[BP + 0x12]
  01cc:00b1  MOV word ptr ES:[BX],AX
  01cc:00b4  POP DX
  01cc:00b5  MOV word ptr ES:[BX + 0x2],DX
  01cc:00b9  MOV AX,word ptr [BP + -0x6]
  01cc:00bc  LES BX,[BP + 0x16]
  01cc:00bf  MOV word ptr ES:[BX + 0xc],AX
  01cc:00c3  MOV AX,0x3
  01cc:00c6  MOV SP,BP
  01cc:00c8  POP BP
  01cc:00c9  POP DS
  01cc:00ca  RETF 0x12
