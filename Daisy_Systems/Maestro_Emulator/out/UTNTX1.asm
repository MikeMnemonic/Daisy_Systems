
UTNTX1_0002:
  01e6:0002  PUSH DS
  01e6:0003  MOV DS,word ptr CS:[0x0]
  01e6:0008  PUSH BP
  01e6:0009  MOV BP,SP
  01e6:000b  PUSH CX
  01e6:000c  PUSH CX
  01e6:000d  LES BX,[BP + 0x8]
  01e6:0010  MOV word ptr ES:[BX],0x0
  01e6:0015  MOV byte ptr [BP + -0x3],0x1
  01e6:0019  MOV AL,byte ptr [BP + -0x3]
  01e6:001c  CMP byte ptr [BP + 0x10],AL
  01e6:001f  JC 0x01e6:005f
  01e6:0021  DEC AL
  01e6:0023  MOV AH,0x0
  01e6:0025  LES BX,[BP + 0xc]
  01e6:0028  MOV SI,AX
  01e6:002a  MOV AL,byte ptr ES:[BX + SI]
  01e6:002d  MOV AH,0x0
  01e6:002f  MOV word ptr [BP + -0x2],AX
  01e6:0032  MOV CX,0x30
  01e6:0035  CMP AX,CX
  01e6:0037  JL 0x01e6:0055
  01e6:0039  CMP AX,0x39
  01e6:003c  JG 0x01e6:0055
  01e6:003e  LES BX,[BP + 0x8]
  01e6:0041  MOV AX,word ptr ES:[BX]
  01e6:0044  MOV DX,0xa
  01e6:0047  IMUL DX
  01e6:0049  MOV DX,word ptr [BP + -0x2]
  01e6:004c  SUB DX,CX
  01e6:004e  ADD AX,DX
  01e6:0050  MOV word ptr ES:[BX],AX
  01e6:0053  JMP 0x01e6:005a
  01e6:0055  MOV AX,0xffff
  01e6:0058  JMP 0x01e6:0062
  01e6:005a  INC byte ptr [BP + -0x3]
  01e6:005d  JNZ 0x01e6:0019
  01e6:005f  MOV AX,0x2
  01e6:0062  MOV SP,BP
  01e6:0064  POP BP
  01e6:0065  POP DS
  01e6:0066  RETF 0xa

UTNTX1_0069:
  01e6:0069  PUSH DS
  01e6:006a  MOV DS,word ptr CS:[0x0]
  01e6:006f  PUSH BP
  01e6:0070  MOV BP,SP
  01e6:0072  SUB SP,0x14
  01e6:0075  CMP word ptr [BP + 0x10],0x0
  01e6:0079  JGE 0x01e6:0084
  01e6:007b  MOV byte ptr [BP + -0x3],0xff
  01e6:007f  NEG word ptr [BP + 0x10]
  01e6:0082  JMP 0x01e6:0088
  01e6:0084  MOV byte ptr [BP + -0x3],0x0
  01e6:0088  MOV AX,word ptr [BP + 0x10]
  01e6:008b  MOV word ptr [BP + -0x2],AX
  01e6:008e  MOV byte ptr [BP + -0x4],0xf
  01e6:0092  LES BX,[BP + 0xc]
  01e6:0095  MOV byte ptr ES:[BX],0x0
  01e6:0099  MOV AX,word ptr [BP + -0x2]
  01e6:009c  CMP AX,0x9
  01e6:009f  JBE 0x01e6:00ca
  01e6:00a1  MOV CX,0xa
  01e6:00a4  XOR DX,DX
  01e6:00a6  DIV CX
  01e6:00a8  ADD DX,0x30
  01e6:00ab  MOV AL,byte ptr [BP + -0x4]
  01e6:00ae  MOV AH,0x0
  01e6:00b0  MOV SI,AX
  01e6:00b2  MOV byte ptr [BP + SI + -0x14],DL
  01e6:00b5  MOV AX,word ptr [BP + -0x2]
  01e6:00b8  XOR DX,DX
  01e6:00ba  DIV CX
  01e6:00bc  MOV word ptr [BP + -0x2],AX
  01e6:00bf  DEC byte ptr [BP + -0x4]
  01e6:00c2  LES BX,[BP + 0xc]
  01e6:00c5  INC byte ptr ES:[BX]
  01e6:00c8  JMP 0x01e6:0099
  01e6:00ca  MOV AX,word ptr [BP + -0x2]
  01e6:00cd  ADD AX,0x30
  01e6:00d0  MOV CL,byte ptr [BP + -0x4]
  01e6:00d3  MOV CH,0x0
  01e6:00d5  MOV SI,CX
  01e6:00d7  MOV byte ptr [BP + SI + -0x14],AL
  01e6:00da  LES BX,[BP + 0xc]
  01e6:00dd  MOV AL,byte ptr ES:[BX]
  01e6:00e0  INC AL
  01e6:00e2  MOV byte ptr ES:[BX],AL
  01e6:00e5  MOV AL,byte ptr [BP + -0x3]
  01e6:00e8  RCR AL,0x1
  01e6:00ea  JNC 0x01e6:00fc
  01e6:00ec  DEC CL
  01e6:00ee  MOV byte ptr [BP + -0x4],CL
  01e6:00f1  MOV CH,0x0
  01e6:00f3  MOV SI,CX
  01e6:00f5  MOV byte ptr [BP + SI + -0x14],0x2d
  01e6:00f9  INC byte ptr ES:[BX]
  01e6:00fc  LES BX,[BP + 0xc]
  01e6:00ff  MOV CL,byte ptr ES:[BX]
  01e6:0102  MOV CH,0x0
  01e6:0104  MOV AL,byte ptr [BP + -0x4]
  01e6:0107  MOV AH,0x0
  01e6:0109  MOV SI,AX
  01e6:010b  LEA SI,[BP + SI + -0x14]
  01e6:010e  LES DI,[BP + 0x8]
  01e6:0111  PUSH DS
  01e6:0112  PUSH SS
  01e6:0113  POP DS
  01e6:0114  CLD
  01e6:0115  MOVSB.REP ES:DI,SI
  01e6:0117  POP DS
  01e6:0118  MOV SP,BP
  01e6:011a  POP BP
  01e6:011b  POP DS
  01e6:011c  RETF 0xa

UTNTX1_011f:
  01e6:011f  PUSH DS
  01e6:0120  MOV DS,word ptr CS:[0x0]
  01e6:0125  PUSH BP
  01e6:0126  MOV BP,SP
  01e6:0128  PUSH CX
  01e6:0129  PUSH CX
  01e6:012a  MOV AL,byte ptr [BP + 0x10]
  01e6:012d  MOV CL,0x1
  01e6:012f  CMP AL,CL
  01e6:0131  JA 0x01e6:0136
  01e6:0133  JMP 0x01e6:01be
  01e6:0136  CMP AL,0x10
  01e6:0138  JBE 0x01e6:013d
  01e6:013a  JMP 0x01e6:01be
  01e6:013d  MOV word ptr [BP + -0x2],0x2
  01e6:0142  MOV byte ptr [BP + -0x3],CL
  01e6:0145  MOV CL,byte ptr [BP + 0xc]
  01e6:0148  MOV AL,byte ptr [BP + -0x3]
  01e6:014b  CMP CL,AL
  01e6:014d  JC 0x01e6:0196
  01e6:014f  MOV AX,word ptr [BP + 0x12]
  01e6:0152  MOV DX,word ptr [BP + 0x14]
  01e6:0155  MOV CL,byte ptr [BP + 0x10]
  01e6:0158  MOV CH,0x0
  01e6:015a  MOV DI,0x0
  01e6:015d  CALLF 0x01fc:0000
  01e6:0162  MOV AL,byte ptr [BP + 0xc]
  01e6:0165  SUB AL,byte ptr [BP + -0x3]
  01e6:0168  MOV AH,0x0
  01e6:016a  MOV BX,DI
  01e6:016c  MOV CL,byte ptr [BX + 0x0]
  01e6:0170  MOV SI,AX
  01e6:0172  LES BX,[BP + 0x8]
  01e6:0175  MOV byte ptr ES:[BX + SI],CL
  01e6:0178  MOV AX,word ptr [BP + 0x12]
  01e6:017b  MOV DX,word ptr [BP + 0x14]
  01e6:017e  MOV CL,byte ptr [BP + 0x10]
  01e6:0181  MOV CH,0x0
  01e6:0183  MOV DI,0x0
  01e6:0186  CALLF 0x01fc:0000
  01e6:018b  MOV word ptr [BP + 0x12],AX
  01e6:018e  MOV word ptr [BP + 0x14],DX
  01e6:0191  INC byte ptr [BP + -0x3]
  01e6:0194  JNZ 0x01e6:0145
  01e6:0196  MOV byte ptr [BP + -0x3],0x0
  01e6:019a  MOV AL,byte ptr [BP + -0x3]
  01e6:019d  MOV AH,0x0
  01e6:019f  MOV SI,AX
  01e6:01a1  LES BX,[BP + 0x8]
  01e6:01a4  CMP byte ptr ES:[BX + SI],0x30
  01e6:01a8  JNZ 0x01e6:01c3
  01e6:01aa  MOV CL,byte ptr [BP + 0xc]
  01e6:01ad  DEC CL
  01e6:01af  CMP CL,AL
  01e6:01b1  JBE 0x01e6:01c3
  01e6:01b3  MOV AL,byte ptr [BP + 0xe]
  01e6:01b6  MOV byte ptr ES:[BX + SI],AL
  01e6:01b9  INC byte ptr [BP + -0x3]
  01e6:01bc  JMP 0x01e6:019a
  01e6:01be  MOV word ptr [BP + -0x2],0xfffe
  01e6:01c3  MOV AX,word ptr [BP + -0x2]
  01e6:01c6  MOV SP,BP
  01e6:01c8  POP BP
  01e6:01c9  POP DS
  01e6:01ca  RETF 0xe
