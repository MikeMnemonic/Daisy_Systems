
DEWR08_20_JUL_83_0002:
  01dc:0002  PUSH DS
  01dc:0003  MOV DS,word ptr CS:[0x0]
  01dc:0008  PUSH BP
  01dc:0009  MOV BP,SP
  01dc:000b  SUB SP,0x6
  01dc:000e  MOV AX,word ptr [BP + 0xc]
  01dc:0011  ADD AX,0x19
  01dc:0014  MOV CX,word ptr [BP + 0xe]
  01dc:0017  MOV word ptr [BP + -0x6],AX
  01dc:001a  MOV word ptr [BP + -0x4],CX
  01dc:001d  MOV word ptr [BP + -0x2],0x0
  01dc:0022  LES BX,[BP + 0xc]
  01dc:0025  MOV AX,word ptr ES:[BX + 0xa]
  01dc:0029  LES SI,[BP + 0x8]
  01dc:002c  MOV word ptr ES:[SI],AX
  01dc:002f  PUSH ES
  01dc:0030  LES BX,[BP + 0xc]
  01dc:0033  MOV AX,word ptr ES:[BX + 0xc]
  01dc:0037  POP ES
  01dc:0038  MOV word ptr ES:[SI + 0x2],AX
  01dc:003c  MOV SI,word ptr [BP + -0x2]
  01dc:003f  SHL SI,0x1
  01dc:0041  SHL SI,0x1
  01dc:0043  LES BX,[BP + -0x6]
  01dc:0046  MOV AL,byte ptr ES:[BX + SI]
  01dc:0049  CMP AL,0x4
  01dc:004b  JZ 0x01dc:00be
  01dc:004d  MOV AH,0x0
  01dc:004f  SHL AX,0x1
  01dc:0051  MOV BX,AX
  01dc:0053  JMP word ptr CS:[BX + 0x58]
  01dc:0060  MOV SI,word ptr [BP + -0x2]
  01dc:0063  SHL SI,0x1
  01dc:0065  SHL SI,0x1
  01dc:0067  LES BX,[BP + -0x6]
  01dc:006a  MOV AX,word ptr ES:[BX + SI + 0x1]
  01dc:006e  LES BX,[BP + 0x8]
  01dc:0071  ADD word ptr ES:[BX],AX
  01dc:0074  JMP 0x01dc:00b8
  01dc:0076  MOV SI,word ptr [BP + -0x2]
  01dc:0079  SHL SI,0x1
  01dc:007b  SHL SI,0x1
  01dc:007d  LES BX,[BP + -0x6]
  01dc:0080  MOV AX,word ptr ES:[BX + SI + 0x1]
  01dc:0084  LES BX,[BP + 0x8]
  01dc:0087  SUB word ptr ES:[BX],AX
  01dc:008a  JMP 0x01dc:00b8
  01dc:008c  MOV SI,word ptr [BP + -0x2]
  01dc:008f  SHL SI,0x1
  01dc:0091  SHL SI,0x1
  01dc:0093  LES BX,[BP + -0x6]
  01dc:0096  MOV AX,word ptr ES:[BX + SI + 0x1]
  01dc:009a  LES BX,[BP + 0x8]
  01dc:009d  ADD word ptr ES:[BX + 0x2],AX
  01dc:00a1  JMP 0x01dc:00b8
  01dc:00a3  MOV SI,word ptr [BP + -0x2]
  01dc:00a6  SHL SI,0x1
  01dc:00a8  SHL SI,0x1
  01dc:00aa  LES BX,[BP + -0x6]
  01dc:00ad  MOV AX,word ptr ES:[BX + SI + 0x1]
  01dc:00b1  LES BX,[BP + 0x8]
  01dc:00b4  SUB word ptr ES:[BX + 0x2],AX
  01dc:00b8  INC word ptr [BP + -0x2]
  01dc:00bb  JMP 0x01dc:003c
  01dc:00be  MOV SI,word ptr [BP + -0x2]
  01dc:00c1  DEC SI
  01dc:00c2  SHL SI,0x1
  01dc:00c4  SHL SI,0x1
  01dc:00c6  LES BX,[BP + -0x6]
  01dc:00c9  MOV BL,byte ptr ES:[BX + SI]
  01dc:00cc  MOV BH,0x0
  01dc:00ce  SHL BX,0x1
  01dc:00d0  JMP word ptr CS:[BX + 0xd5]
  01dc:00dd  LES BX,[BP + 0x8]
  01dc:00e0  DEC word ptr ES:[BX]
  01dc:00e3  JMP 0x01dc:00fd
  01dc:00e5  LES BX,[BP + 0x8]
  01dc:00e8  INC word ptr ES:[BX]
  01dc:00eb  JMP 0x01dc:00fd
  01dc:00ed  LES BX,[BP + 0x8]
  01dc:00f0  DEC word ptr ES:[BX + 0x2]
  01dc:00f4  JMP 0x01dc:00fd
  01dc:00f6  LES BX,[BP + 0x8]
  01dc:00f9  INC word ptr ES:[BX + 0x2]
  01dc:00fd  MOV SP,BP
  01dc:00ff  POP BP
  01dc:0100  POP DS
  01dc:0101  RETF 0x8
