
DEPG01_18_JUL_83_0002:
  01a4:0002  PUSH DS
  01a4:0003  MOV DS,word ptr CS:[0x0]
  01a4:0008  PUSH BP
  01a4:0009  MOV BP,SP
  01a4:000b  SUB SP,0x12
  01a4:000e  LES BX,[BP + 0x14]
  01a4:0011  LEA AX,[BX + 0x9c]
  01a4:0015  MOV word ptr [BP + -0x4],AX
  01a4:0018  MOV word ptr [BP + -0x2],ES
  01a4:001b  LES BX,[BP + 0x14]
  01a4:001e  LES AX,ES:[BX + 0x9c]
  01a4:0023  MOV word ptr [BP + -0x8],AX
  01a4:0026  MOV word ptr [BP + -0x6],ES
  01a4:0029  MOV byte ptr [BP + -0x11],0x0
  01a4:002d  LES BX,[BP + 0x10]
  01a4:0030  MOV AX,word ptr ES:[BX]
  01a4:0033  LES SI,[BP + -0x4]
  01a4:0036  CMP AX,word ptr ES:[SI + 0x8]
  01a4:003a  JNC 0x01a4:0095
  01a4:003c  MOV CL,byte ptr [BP + -0x11]
  01a4:003f  RCR CL,0x1
  01a4:0041  JC 0x01a4:0095
  01a4:0043  MOV CX,0x10
  01a4:0046  MUL CX
  01a4:0048  LES BX,[BP + -0x8]
  01a4:004b  MOV SI,AX
  01a4:004d  LEA BX,[BX + SI]
  01a4:004f  MOV word ptr [BP + -0xc],BX
  01a4:0052  MOV word ptr [BP + -0xa],ES
  01a4:0055  MOV AL,byte ptr [BP + 0xa]
  01a4:0058  RCR AL,0x1
  01a4:005a  JNC 0x01a4:006f
  01a4:005c  LES AX,ES:[BX]
  01a4:005f  MOV SI,ES
  01a4:0061  CMP SI,word ptr [BP + 0xe]
  01a4:0064  JNZ 0x01a4:0069
  01a4:0066  CMP AX,word ptr [BP + 0xc]
  01a4:0069  JNZ 0x01a4:006f
  01a4:006b  MOV byte ptr [BP + -0x11],0xff
  01a4:006f  MOV AL,byte ptr [BP + 0x8]
  01a4:0072  RCR AL,0x1
  01a4:0074  JNC 0x01a4:008d
  01a4:0076  LES BX,[BP + -0xc]
  01a4:0079  LES AX,ES:[BX + 0x8]
  01a4:007d  MOV SI,ES
  01a4:007f  CMP SI,word ptr [BP + 0xe]
  01a4:0082  JNZ 0x01a4:0087
  01a4:0084  CMP AX,word ptr [BP + 0xc]
  01a4:0087  JNZ 0x01a4:008d
  01a4:0089  MOV byte ptr [BP + -0x11],0xff
  01a4:008d  LES BX,[BP + 0x10]
  01a4:0090  INC word ptr ES:[BX]
  01a4:0093  JMP 0x01a4:002d
  01a4:0095  MOV AL,byte ptr [BP + -0x11]
  01a4:0098  RCR AL,0x1
  01a4:009a  JC 0x01a4:00a7
  01a4:009c  MOV AX,0x0
  01a4:009f  MOV DX,AX
  01a4:00a1  MOV word ptr [BP + -0xc],AX
  01a4:00a4  MOV word ptr [BP + -0xa],DX
  01a4:00a7  LES BX,[BP + -0xc]
  01a4:00aa  MOV SP,BP
  01a4:00ac  POP BP
  01a4:00ad  POP DS
  01a4:00ae  RETF 0x10
