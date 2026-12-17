
DEEX03_12_JUL_83_0002:
  011c:0002  PUSH DS
  011c:0003  MOV DS,word ptr CS:[0x0]
  011c:0008  PUSH BP
  011c:0009  MOV BP,SP
  011c:000b  LES BX,[BP + 0x8]
  011c:000e  MOV AX,word ptr ES:[BX + 0x12]
  011c:0012  MUL word ptr ES:[BX + 0x14]
  011c:0016  SHL AX,0x1
  011c:0018  MOV SI,AX
  011c:001a  MOV AX,word ptr ES:[BX + SI + 0x16]
  011c:001e  POP BP
  011c:001f  POP DS
  011c:0020  RETF 0x4
