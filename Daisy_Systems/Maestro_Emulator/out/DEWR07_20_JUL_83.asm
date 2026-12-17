
DEWR07_20_JUL_83_0002:
  01da:0002  PUSH DS
  01da:0003  MOV DS,word ptr CS:[0x0]
  01da:0008  PUSH BP
  01da:0009  MOV BP,SP
  01da:000b  SUB SP,0x12
  01da:000e  LES BX,[BP + 0x10]
  01da:0011  LES AX,ES:[BX + 0x2]
  01da:0015  MOV word ptr [BP + -0x8],AX
  01da:0018  MOV word ptr [BP + -0x6],ES
  01da:001b  INC word ptr [BP + 0xa]
  01da:001e  MOV AX,0x0
  01da:0021  MOV DX,AX
  01da:0023  MOV word ptr [BP + -0x4],AX
  01da:0026  MOV word ptr [BP + -0x2],DX
  01da:0029  CMP word ptr [BP + 0xa],0x0
  01da:002d  JZ 0x01da:0066
  01da:002f  LES BX,[BP + 0xc]
  01da:0032  PUSH ES
  01da:0033  PUSH BX
  01da:0034  LES BX,[BP + -0x4]
  01da:0037  PUSH ES
  01da:0038  PUSH BX
  01da:0039  MOV AL,0x1
  01da:003b  PUSH AX
  01da:003c  MOV AL,0xff
  01da:003e  PUSH AX
  01da:003f  CALLF 0x0130:0002
  01da:0044  MOV word ptr [BP + -0x4],BX
  01da:0047  MOV word ptr [BP + -0x2],ES
  01da:004a  MOV AX,ES
  01da:004c  OR AX,BX
  01da:004e  JNZ 0x01da:0061
  01da:0050  LES BX,[BP + 0x10]
  01da:0053  PUSH ES
  01da:0054  PUSH BX
  01da:0055  MOV AX,0xfeda
  01da:0058  PUSH AX
  01da:0059  CALLF 0x0182:0002
  01da:005e  JMP 0x01da:0136
  01da:0061  DEC word ptr [BP + 0xa]
  01da:0064  JMP 0x01da:0029
  01da:0066  MOV AX,word ptr [BP + -0x4]
  01da:0069  ADD AX,0xe
  01da:006c  ADD AX,0x3
  01da:006f  LES BX,[BP + -0x4]
  01da:0072  ADD AX,word ptr ES:[BX + 0x16]
  01da:0076  MOV CX,word ptr [BP + -0x2]
  01da:0079  MOV word ptr [BP + -0xc],AX
  01da:007c  MOV word ptr [BP + -0xa],CX
  01da:007f  MOV AL,byte ptr [BP + 0x8]
  01da:0082  RCR AL,0x1
  01da:0084  JNC 0x01da:008c
  01da:0086  MOV AX,word ptr ES:[BX + 0xa]
  01da:008a  JMP 0x01da:0094
  01da:008c  LES BX,[BP + -0x4]
  01da:008f  MOV AX,word ptr ES:[BX + 0xa]
  01da:0093  INC AX
  01da:0094  MOV word ptr [BP + -0x10],AX
  01da:0097  LES BX,[BP + -0x4]
  01da:009a  MOV AX,word ptr ES:[BX + 0xc]
  01da:009e  MOV word ptr [BP + -0xe],AX
  01da:00a1  PUSH ES
  01da:00a2  PUSH BX
  01da:00a3  LEA AX,[BP + -0x10]
  01da:00a6  PUSH SS
  01da:00a7  PUSH AX
  01da:00a8  CALLF 0x01d2:0002
  01da:00ad  MOV byte ptr [BP + -0x12],AL
  01da:00b0  CMP byte ptr [BP + 0x8],0x0
  01da:00b4  JNZ 0x01da:00f2
  01da:00b6  MOV CX,word ptr [BP + -0xc]
  01da:00b9  ADD CX,0xe
  01da:00bc  MOV DX,word ptr [BP + -0xa]
  01da:00bf  MOV word ptr [BP + -0xc],CX
  01da:00c2  MOV word ptr [BP + -0xa],DX
  01da:00c5  CMP AL,0x4
  01da:00c7  JNC 0x01da:00f2
  01da:00c9  MOV AH,0x0
  01da:00cb  SHL AX,0x1
  01da:00cd  MOV BX,AX
  01da:00cf  JMP word ptr CS:[BX + 0xd4]
  01da:00dc  MOV byte ptr [BP + -0x12],0x1
  01da:00e0  JMP 0x01da:00f2
  01da:00e2  MOV byte ptr [BP + -0x12],0x0
  01da:00e6  JMP 0x01da:00f2
  01da:00e8  MOV byte ptr [BP + -0x12],0x3
  01da:00ec  JMP 0x01da:00f2
  01da:00ee  MOV byte ptr [BP + -0x12],0x2
  01da:00f2  LES BX,[BP + -0x8]
  01da:00f5  MOV AL,byte ptr ES:[BX + 0x3]
  01da:00f9  MOV byte ptr [BP + -0x11],AL
  01da:00fc  LES SI,[BP + 0xc]
  01da:00ff  CMP byte ptr ES:[SI + 0x5],0x3
  01da:0104  JNZ 0x01da:0110
  01da:0106  LES BX,[BP + -0x8]
  01da:0109  MOV byte ptr ES:[BX + 0x3],0x0
  01da:010e  JMP 0x01da:0118
  01da:0110  LES BX,[BP + -0x8]
  01da:0113  MOV byte ptr ES:[BX + 0x3],0x1
  01da:0118  LES BX,[BP + 0x10]
  01da:011b  PUSH ES
  01da:011c  PUSH BX
  01da:011d  PUSH word ptr [BP + -0x12]
  01da:0120  CALLF 0x01d8:0002
  01da:0125  LES BX,[BP + -0xc]
  01da:0128  MOV word ptr ES:[BX + 0xc],AX
  01da:012c  MOV AL,byte ptr [BP + -0x11]
  01da:012f  LES BX,[BP + -0x8]
  01da:0132  MOV byte ptr ES:[BX + 0x3],AL
  01da:0136  MOV SP,BP
  01da:0138  POP BP
  01da:0139  POP DS
  01da:013a  RETF 0xc
