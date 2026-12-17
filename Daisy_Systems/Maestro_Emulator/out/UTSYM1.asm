
UTSYM1_0002:
  01ec:0002  PUSH DS
  01ec:0003  MOV DS,word ptr CS:[0x0]
  01ec:0008  PUSH BP
  01ec:0009  MOV BP,SP
  01ec:000b  MOV AL,0x0
  01ec:000d  MOV DI,0x12
  01ec:0010  MOV CX,0x13
  01ec:0013  PUSH DS
  01ec:0014  POP ES
  01ec:0015  CLD
  01ec:0016  STOSB.REP ES:DI
  01ec:0018  LES BX,[BP + 0xc]
  01ec:001b  MOV CX,word ptr ES:[BX + 0x4]
  01ec:001f  MOV AL,byte ptr [BP + 0x10]
  01ec:0022  MOV AH,0x0
  01ec:0024  CMP AX,CX
  01ec:0026  JBE 0x01ec:0030
  01ec:0028  LES SI,[BP + 0x12]
  01ec:002b  MOV DI,0x12
  01ec:002e  JMP 0x01ec:003b
  01ec:0030  LES SI,[BP + 0x12]
  01ec:0033  MOV DI,0x12
  01ec:0036  MOV CL,byte ptr [BP + 0x10]
  01ec:0039  MOV CH,0x0
  01ec:003b  PUSH DS
  01ec:003c  PUSH ES
  01ec:003d  MOV ES,word ptr [BP + -0x2]
  01ec:0040  POP DS
  01ec:0041  CLD
  01ec:0042  MOVSB.REP ES:DI,SI
  01ec:0044  POP DS
  01ec:0045  LES BX,[BP + 0xc]
  01ec:0048  PUSH ES
  01ec:0049  PUSH BX
  01ec:004a  MOV AX,0x12
  01ec:004d  PUSH DS
  01ec:004e  PUSH AX
  01ec:004f  LES BX,[BP + 0x8]
  01ec:0052  PUSH ES
  01ec:0053  PUSH BX
  01ec:0054  CALLF 0x01f9:0099
  01ec:0059  MOV [0x0],AX
  01ec:005c  CMP AX,0xfefe
  01ec:005f  JNZ 0x01ec:0066
  01ec:0061  MOV AX,0x104
  01ec:0064  JMP 0x01ec:0069
  01ec:0066  MOV AX,0x2
  01ec:0069  POP BP
  01ec:006a  POP DS
  01ec:006b  RETF 0xe

UTSYM1_01a6:
  01ec:01a6  PUSH DS
  01ec:01a7  MOV DS,word ptr CS:[0x0]
  01ec:01ac  PUSH BP
  01ec:01ad  MOV BP,SP
  01ec:01af  MOV AL,byte ptr [BP + 0x8]
  01ec:01b2  CMP AL,0x20
  01ec:01b4  JZ 0x01ec:01be
  01ec:01b6  CMP AL,0xd
  01ec:01b8  JZ 0x01ec:01be
  01ec:01ba  CMP AL,0x9
  01ec:01bc  JNZ 0x01ec:01c2
  01ec:01be  MOV AL,0xff
  01ec:01c0  JMP 0x01ec:01c4
  01ec:01c2  MOV AL,0x0
  01ec:01c4  POP BP
  01ec:01c5  POP DS
  01ec:01c6  RETF 0x2

FUN_01ec_01c9:
  01ec:01c9  PUSH BP
  01ec:01ca  MOV BP,SP
  01ec:01cc  PUSH CX
  01ec:01cd  LES BX,[BP + 0x4]
  01ec:01d0  MOV AX,word ptr ES:[BX + 0x3]
  01ec:01d4  CMP AX,word ptr ES:[BX + 0x1]
  01ec:01d8  JBE 0x01ec:0209
  01ec:01da  LES BX,[BP + 0x4]
  01ec:01dd  MOV AX,word ptr ES:[BX + 0x1]
  01ec:01e1  MOV word ptr [BP + -0x2],AX
  01ec:01e4  LES BX,[BP + 0x4]
  01ec:01e7  MOV AX,word ptr [BP + -0x2]
  01ec:01ea  CMP word ptr ES:[BX + 0x3],AX
  01ec:01ee  JC 0x01ec:0209
  01ec:01f0  MOV SI,AX
  01ec:01f2  PUSH word ptr ES:[BX + SI + 0x5]
  01ec:01f6  CALLF 0x01ec:01a6
  01ec:01fb  RCR AL,0x1
  01ec:01fd  JNC 0x01ec:0204
  01ec:01ff  MOV AX,word ptr [BP + -0x2]
  01ec:0202  JMP 0x01ec:020c
  01ec:0204  INC word ptr [BP + -0x2]
  01ec:0207  JNZ 0x01ec:01e4
  01ec:0209  MOV AX,0xffff
  01ec:020c  MOV SP,BP
  01ec:020e  POP BP
  01ec:020f  RET 0x4

FUN_01ec_0212:
  01ec:0212  PUSH BP
  01ec:0213  MOV BP,SP
  01ec:0215  LES BX,[BP + 0x4]
  01ec:0218  MOV AX,word ptr ES:[BX + 0x1]
  01ec:021c  CMP AX,word ptr ES:[BX + 0x3]
  01ec:0220  JNC 0x01ec:023a
  01ec:0222  MOV SI,AX
  01ec:0224  PUSH word ptr ES:[BX + SI + 0x5]
  01ec:0228  CALLF 0x01ec:01a6
  01ec:022d  RCR AL,0x1
  01ec:022f  JNC 0x01ec:023a
  01ec:0231  LES BX,[BP + 0x4]
  01ec:0234  INC word ptr ES:[BX + 0x1]
  01ec:0238  JMP 0x01ec:0215
  01ec:023a  POP BP
  01ec:023b  RET 0x4
