
UTIO_0002:
  01e4:0002  PUSH DS
  01e4:0003  MOV DS,word ptr CS:[0x0]
  01e4:0008  PUSH BP
  01e4:0009  MOV BP,SP
  01e4:000b  PUSH CX
  01e4:000c  PUSH CX
  01e4:000d  LES BX,[BP + 0xe]
  01e4:0010  PUSH ES
  01e4:0011  PUSH BX
  01e4:0012  PUSH word ptr [BP + 0x8]
  01e4:0015  LEA AX,[BP + -0x2]
  01e4:0018  PUSH SS
  01e4:0019  PUSH AX
  01e4:001a  LES BX,[BP + 0xa]
  01e4:001d  PUSH ES
  01e4:001e  PUSH BX
  01e4:001f  CALLF 0x01f4:002d
  01e4:0024  MOV word ptr [BP + -0x4],AX
  01e4:0027  MOV SP,BP
  01e4:0029  POP BP
  01e4:002a  POP DS
  01e4:002b  RETF 0xa

UTIO_002e:
  01e4:002e  PUSH DS
  01e4:002f  MOV DS,word ptr CS:[0x0]
  01e4:0034  PUSH BP
  01e4:0035  MOV BP,SP
  01e4:0037  PUSH CX
  01e4:0038  MOV byte ptr [BP + -0x1],0xd
  01e4:003c  LES BX,[BP + 0x8]
  01e4:003f  PUSH ES
  01e4:0040  PUSH BX
  01e4:0041  LEA AX,[BP + -0x1]
  01e4:0044  PUSH SS
  01e4:0045  PUSH AX
  01e4:0046  MOV AX,0x1
  01e4:0049  PUSH AX
  01e4:004a  CALLF 0x01e4:0002
  01e4:004f  MOV SP,BP
  01e4:0051  POP BP
  01e4:0052  POP DS
  01e4:0053  RETF 0x4

FUN_01e4_0056:
  01e4:0056  PUSH BP
  01e4:0057  MOV BP,SP
  01e4:0059  MOV AL,byte ptr [BP + 0x4]
  01e4:005c  CMP AL,0xa
  01e4:005e  JNC 0x01e4:0064
  01e4:0060  ADD AL,0x30
  01e4:0062  JMP 0x01e4:0069
  01e4:0064  MOV AL,byte ptr [BP + 0x4]
  01e4:0067  ADD AL,0x37
  01e4:0069  POP BP
  01e4:006a  RET 0x2

UTIO_006d:
  01e4:006d  PUSH DS
  01e4:006e  MOV DS,word ptr CS:[0x0]
  01e4:0073  PUSH BP
  01e4:0074  MOV BP,SP
  01e4:0076  LES BX,[BP + 0xc]
  01e4:0079  PUSH ES
  01e4:007a  PUSH BX
  01e4:007b  PUSH word ptr [BP + 0xa]
  01e4:007e  PUSH word ptr [BP + 0x8]
  01e4:0081  CALLF 0x01e4:008b
  01e4:0086  POP BP
  01e4:0087  POP DS
  01e4:0088  RETF 0x8

UTIO_008b:
  01e4:008b  PUSH DS
  01e4:008c  MOV DS,word ptr CS:[0x0]
  01e4:0091  PUSH BP
  01e4:0092  MOV BP,SP
  01e4:0094  SUB SP,0xa
  01e4:0097  MOV word ptr [BP + -0x2],0x0
  01e4:009c  MOV AX,word ptr [BP + -0x2]
  01e4:009f  MOV CX,0x4
  01e4:00a2  CMP AX,CX
  01e4:00a4  JNC 0x01e4:00dc
  01e4:00a6  MOV SI,AX
  01e4:00a8  MOV AL,byte ptr [BP + SI + 0x8]
  01e4:00ab  SHR AL,CL
  01e4:00ad  PUSH AX
  01e4:00ae  CALL 0x01e4:0056
  01e4:00b1  MOV CX,word ptr [BP + -0x2]
  01e4:00b4  SHL CX,0x1
  01e4:00b6  MOV SI,0x6
  01e4:00b9  SUB SI,CX
  01e4:00bb  MOV byte ptr [BP + SI + -0xa],AL
  01e4:00be  MOV SI,word ptr [BP + -0x2]
  01e4:00c1  MOV AL,byte ptr [BP + SI + 0x8]
  01e4:00c4  AND AL,0xf
  01e4:00c6  PUSH AX
  01e4:00c7  CALL 0x01e4:0056
  01e4:00ca  MOV CX,word ptr [BP + -0x2]
  01e4:00cd  SHL CX,0x1
  01e4:00cf  MOV SI,0x7
  01e4:00d2  SUB SI,CX
  01e4:00d4  MOV byte ptr [BP + SI + -0xa],AL
  01e4:00d7  INC word ptr [BP + -0x2]
  01e4:00da  JMP 0x01e4:009c
  01e4:00dc  LES BX,[BP + 0xc]
  01e4:00df  PUSH ES
  01e4:00e0  PUSH BX
  01e4:00e1  LEA AX,[BP + -0xa]
  01e4:00e4  PUSH SS
  01e4:00e5  PUSH AX
  01e4:00e6  MOV AX,0x8
  01e4:00e9  PUSH AX
  01e4:00ea  CALLF 0x01e4:0002
  01e4:00ef  MOV SP,BP
  01e4:00f1  POP BP
  01e4:00f2  POP DS
  01e4:00f3  RETF 0x8

UTIO_019f:
  01e4:019f  PUSH DS
  01e4:01a0  MOV DS,word ptr CS:[0x0]
  01e4:01a5  PUSH BP
  01e4:01a6  MOV BP,SP
  01e4:01a8  PUSH word ptr [BP + 0x8]
  01e4:01ab  MOV AX,0xf
  01e4:01ae  PUSH DS
  01e4:01af  PUSH AX
  01e4:01b0  MOV AX,0xa
  01e4:01b3  PUSH DS
  01e4:01b4  PUSH AX
  01e4:01b5  CALLF 0x01e6:0069
  01e4:01ba  LES BX,[BP + 0xa]
  01e4:01bd  PUSH ES
  01e4:01be  PUSH BX
  01e4:01bf  MOV AX,0xa
  01e4:01c2  PUSH DS
  01e4:01c3  PUSH AX
  01e4:01c4  MOV AL,[0xf]
  01e4:01c7  MOV AH,0x0
  01e4:01c9  PUSH AX
  01e4:01ca  CALLF 0x01e4:0002
  01e4:01cf  POP BP
  01e4:01d0  POP DS
  01e4:01d1  RETF 0x6

UTIO_01d4:
  01e4:01d4  PUSH DS
  01e4:01d5  MOV DS,word ptr CS:[0x0]
  01e4:01da  PUSH BP
  01e4:01db  MOV BP,SP
  01e4:01dd  MOV AX,0x10
  01e4:01e0  PUSH DS
  01e4:01e1  PUSH AX
  01e4:01e2  MOV AX,0x8
  01e4:01e5  PUSH DS
  01e4:01e6  PUSH AX
  01e4:01e7  MOV AL,0xe
  01e4:01e9  PUSH AX
  01e4:01ea  MOV AX,0x0
  01e4:01ed  PUSH AX
  01e4:01ee  PUSH AX
  01e4:01ef  CALLF 0x01fa:0156
  01e4:01f4  CMP AX,0x2
  01e4:01f7  JNZ 0x01e4:026f
  01e4:01f9  MOV AX,0x2
  01e4:01fc  PUSH DS
  01e4:01fd  PUSH AX
  01e4:01fe  MOV AX,0x0
  01e4:0201  PUSH AX
  01e4:0202  CALLF 0x01fa:005a
  01e4:0207  CMP AX,-0x1
  01e4:020a  JLE 0x01e4:026f
  01e4:020c  MOV AX,0x4
  01e4:020f  PUSH DS
  01e4:0210  PUSH AX
  01e4:0211  MOV AX,0x28
  01e4:0214  PUSH AX
  01e4:0215  PUSH word ptr [BP + 0xe]
  01e4:0218  MOV AX,0x1
  01e4:021b  PUSH AX
  01e4:021c  PUSH word ptr [0x2]
  01e4:0220  CALLF 0x01fa:0009
  01e4:0225  CMP AX,-0x1
  01e4:0228  JLE 0x01e4:0263
  01e4:022a  LES AX,[BP + 0xa]
  01e4:022d  PUSH ES
  01e4:022e  LES BX,[0x4]
  01e4:0232  MOV word ptr ES:[BX + 0x1a],AX
  01e4:0236  POP DX
  01e4:0237  MOV word ptr ES:[BX + 0x1c],DX
  01e4:023b  MOV AX,word ptr [BP + 0x8]
  01e4:023e  MOV word ptr ES:[BX + 0x1e],AX
  01e4:0242  MOV byte ptr ES:[BX + 0x26],0x0
  01e4:0247  PUSH word ptr [0x8]
  01e4:024b  PUSH ES
  01e4:024c  PUSH BX
  01e4:024d  CALLF 0x01fa:0012
  01e4:0252  MOV [0x0],AX
  01e4:0255  LES BX,[0x4]
  01e4:0259  PUSH ES
  01e4:025a  PUSH BX
  01e4:025b  CALLF 0x01fa:0090
  01e4:0260  MOV [0x0],AX
  01e4:0263  PUSH word ptr [0x2]
  01e4:0267  CALLF 0x01fa:007e
  01e4:026c  MOV [0x0],AX
  01e4:026f  POP BP
  01e4:0270  POP DS
  01e4:0271  RETF 0x8

UTIO_0274:
  01e4:0274  PUSH DS
  01e4:0275  MOV DS,word ptr CS:[0x0]
  01e4:027a  PUSH BP
  01e4:027b  MOV BP,SP
  01e4:027d  MOV AX,0x9
  01e4:0280  PUSH AX
  01e4:0281  LES BX,[BP + 0xa]
  01e4:0284  PUSH ES
  01e4:0285  PUSH BX
  01e4:0286  PUSH word ptr [BP + 0x8]
  01e4:0289  CALLF 0x01e4:01d4
  01e4:028e  POP BP
  01e4:028f  POP DS
  01e4:0290  RETF 0x6
