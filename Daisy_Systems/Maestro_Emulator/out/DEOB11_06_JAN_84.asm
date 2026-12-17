
DEOB11_06_JAN_84_0002:
  01a0:0002  PUSH DS
  01a0:0003  MOV DS,word ptr CS:[0x0]
  01a0:0008  PUSH BP
  01a0:0009  MOV BP,SP
  01a0:000b  MOV AL,byte ptr [BP + 0x8]
  01a0:000e  RCR AL,0x1
  01a0:0010  JNC 0x01a0:001e
  01a0:0012  LES BX,[BP + 0xa]
  01a0:0015  MOV AX,word ptr ES:[BX + 0x5]
  01a0:0019  AND AX,0xbfff
  01a0:001c  JMP 0x01a0:0037
  01a0:001e  LES BX,[BP + 0xa]
  01a0:0021  CMP word ptr ES:[BX + 0x5],0x0
  01a0:0026  JNZ 0x01a0:002d
  01a0:0028  MOV AX,0x0
  01a0:002b  JMP 0x01a0:0037
  01a0:002d  LES BX,[BP + 0xa]
  01a0:0030  MOV AX,word ptr ES:[BX + 0x5]
  01a0:0034  OR AX,0x4000
  01a0:0037  POP BP
  01a0:0038  POP DS
  01a0:0039  RETF 0x6
