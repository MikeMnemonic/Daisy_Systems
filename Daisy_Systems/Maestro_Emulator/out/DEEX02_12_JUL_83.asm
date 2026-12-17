
DEEX02_12_JUL_83_0002:
  011a:0002  PUSH DS
  011a:0003  MOV DS,word ptr CS:[0x0]
  011a:0008  PUSH BP
  011a:0009  MOV BP,SP
  011a:000b  SUB SP,0x6
  011a:000e  MOV AX,word ptr [BP + 0x10]
  011a:0011  ADD AX,0xe
  011a:0014  MOV CX,word ptr [BP + 0x12]
  011a:0017  MOV word ptr [BP + -0x4],AX
  011a:001a  MOV word ptr [BP + -0x2],CX
  011a:001d  MOV BX,AX
  011a:001f  MOV CX,ES
  011a:0021  MOV AX,word ptr ES:[BX + 0x4]
  011a:0025  MOV SI,BX
  011a:0027  MUL word ptr ES:[SI + 0x6]
  011a:002b  MOV word ptr [BP + -0x6],AX
  011a:002e  LES BX,[BP + 0x8]
  011a:0031  CMP word ptr ES:[BX],AX
  011a:0034  JBE 0x011a:0039
  011a:0036  MOV word ptr ES:[BX],AX
  011a:0039  LES BX,[BP + -0x4]
  011a:003c  LEA AX,[BX + 0x8]
  011a:003f  PUSH ES
  011a:0040  PUSH AX
  011a:0041  LES BX,[BP + 0xc]
  011a:0044  PUSH ES
  011a:0045  PUSH BX
  011a:0046  LES BX,[BP + 0x8]
  011a:0049  PUSH word ptr ES:[BX]
  011a:004c  CALLF 0x0118:0002
  011a:0051  MOV SP,BP
  011a:0053  POP BP
  011a:0054  POP DS
  011a:0055  RETF 0xc
