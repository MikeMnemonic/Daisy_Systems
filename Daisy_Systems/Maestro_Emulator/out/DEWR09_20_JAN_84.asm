
DEWR09_20_JAN_84_0002:
  01de:0002  PUSH DS
  01de:0003  MOV DS,word ptr CS:[0x0]
  01de:0008  PUSH BP
  01de:0009  MOV BP,SP
  01de:000b  SUB SP,0xa
  01de:000e  LES BX,[BP + 0xa]
  01de:0011  PUSH ES
  01de:0012  PUSH BX
  01de:0013  MOV AX,0x0
  01de:0016  MOV DX,AX
  01de:0018  PUSH DX
  01de:0019  PUSH AX
  01de:001a  MOV AL,0x6
  01de:001c  PUSH AX
  01de:001d  MOV AL,0xff
  01de:001f  PUSH AX
  01de:0020  CALLF 0x0130:0002
  01de:0025  MOV word ptr [BP + -0x6],BX
  01de:0028  MOV word ptr [BP + -0x4],ES
  01de:002b  MOV AX,word ptr [BP + -0x6]
  01de:002e  ADD AX,0x12
  01de:0031  MOV CX,word ptr [BP + -0x4]
  01de:0034  MOV word ptr [BP + -0x6],AX
  01de:0037  MOV word ptr [BP + -0x4],CX
  01de:003a  MOV AX,word ptr [BP + 0x8]
  01de:003d  DEC AX
  01de:003e  MOV CX,0x2
  01de:0041  XOR DX,DX
  01de:0043  DIV CX
  01de:0045  MOV word ptr [BP + -0x2],AX
  01de:0048  MOV byte ptr [BP + -0x9],0xff
  01de:004c  TEST word ptr [BP + 0x8],0x1
  01de:0051  JNZ 0x01de:0057
  01de:0053  MOV byte ptr [BP + -0x9],0x0
  01de:0057  LES BX,[BP + 0xe]
  01de:005a  PUSH ES
  01de:005b  PUSH BX
  01de:005c  LES BX,[BP + 0xa]
  01de:005f  PUSH ES
  01de:0060  PUSH BX
  01de:0061  PUSH word ptr [BP + -0x2]
  01de:0064  PUSH word ptr [BP + -0x9]
  01de:0067  CALLF 0x01da:0002
  01de:006c  CMP byte ptr [BP + -0x9],0xff
  01de:0070  JNZ 0x01de:0094
  01de:0072  MOV AX,word ptr [BP + -0x2]
  01de:0075  MOV CX,0xe
  01de:0078  MUL CX
  01de:007a  MOV SI,AX
  01de:007c  MOV AX,0x0
  01de:007f  LES BX,[BP + -0x6]
  01de:0082  MOV word ptr ES:[BX + SI],AX
  01de:0085  MOV word ptr ES:[BX + SI + 0x5],AX
  01de:0089  MOV word ptr ES:[BX + SI + 0x2],AX
  01de:008d  MOV byte ptr ES:[BX + SI + 0x4],0x5
  01de:0092  JMP 0x01de:00b5
  01de:0094  MOV AX,word ptr [BP + -0x2]
  01de:0097  MOV CX,0xe
  01de:009a  MUL CX
  01de:009c  MOV SI,AX
  01de:009e  MOV AX,0x0
  01de:00a1  LES BX,[BP + -0x6]
  01de:00a4  MOV word ptr ES:[BX + SI + 0x7],AX
  01de:00a8  MOV word ptr ES:[BX + SI + 0xc],AX
  01de:00ac  MOV word ptr ES:[BX + SI + 0x9],AX
  01de:00b0  MOV byte ptr ES:[BX + SI + 0xb],0x5
  01de:00b5  MOV AX,0x2
  01de:00b8  MOV SP,BP
  01de:00ba  POP BP
  01de:00bb  POP DS
  01de:00bc  RETF 0xa
