
DEFI05_31_OCT_83_0002:
  012c:0002  PUSH DS
  012c:0003  MOV DS,word ptr CS:[0x0]
  012c:0008  PUSH BP
  012c:0009  MOV BP,SP
  012c:000b  SUB SP,0xc
  012c:000e  LES BX,[BP + 0xc]
  012c:0011  CMP byte ptr ES:[BX],0x1
  012c:0015  JZ 0x012c:0026
  012c:0017  MOV AX,word ptr [BP + 0xc]
  012c:001a  ADD AX,0xe
  012c:001d  MOV CX,word ptr [BP + 0xe]
  012c:0020  MOV BX,AX
  012c:0022  MOV CX,ES
  012c:0024  JMP 0x012c:0043
  012c:0026  LES BX,[BP + 0x8]
  012c:0029  LES AX,ES:[BX + 0x88]
  012c:002e  MOV word ptr [BP + -0x8],AX
  012c:0031  MOV word ptr [BP + -0x6],ES
  012c:0034  LES BX,[BP + 0xc]
  012c:0037  CMP byte ptr ES:[BX + 0x9],0x3
  012c:003c  JBE 0x012c:0045
  012c:003e  MOV BX,0x0
  012c:0041  MOV BX,ES
  012c:0043  JMP 0x012c:00b5
  012c:0045  LES BX,[BP + 0xc]
  012c:0048  MOV BL,byte ptr ES:[BX + 0x9]
  012c:004c  MOV BH,0x0
  012c:004e  SHL BX,0x1
  012c:0050  JMP word ptr CS:[BX + 0x55]
  012c:005d  LES BX,[BP + 0xc]
  012c:0060  LEA BX,[BX + 0xe]
  012c:0063  JMP 0x012c:00b5
  012c:0065  LES BX,[BP + 0xc]
  012c:0068  LES BX,ES:[BX + 0xe]
  012c:006c  JMP 0x012c:00b5
  012c:006e  LES BX,[BP + 0xc]
  012c:0071  MOV AX,word ptr ES:[BX + 0xe]
  012c:0075  MOV CX,0x8
  012c:0078  MUL CX
  012c:007a  LES BX,[BP + -0x8]
  012c:007d  MOV SI,AX
  012c:007f  LES BX,ES:[BX + SI]
  012c:0082  MOV word ptr [BP + -0xc],BX
  012c:0085  MOV word ptr [BP + -0xa],ES
  012c:0088  LES SI,[BP + 0xc]
  012c:008b  MOV SI,word ptr ES:[SI + 0x10]
  012c:008f  LES BX,[BP + -0xc]
  012c:0092  LEA BX,[BX + SI]
  012c:0094  JMP 0x012c:00b5
  012c:0096  LES BX,[BP + 0x8]
  012c:0099  LES BX,ES:[BX + 0x74]
  012c:009d  PUSH ES
  012c:009e  PUSH BX
  012c:009f  LES BX,[BP + 0x8]
  012c:00a2  LES BX,ES:[BX + 0x88]
  012c:00a7  PUSH ES
  012c:00a8  PUSH BX
  012c:00a9  LES BX,[BP + 0xc]
  012c:00ac  PUSH word ptr ES:[BX + 0xe]
  012c:00b0  CALLF 0x00cb:0002
  012c:00b5  MOV SP,BP
  012c:00b7  POP BP
  012c:00b8  POP DS
  012c:00b9  RETF 0x8
