
DEEX04_12_JUL_83_0002:
  011e:0002  PUSH DS
  011e:0003  MOV DS,word ptr CS:[0x0]
  011e:0008  PUSH BP
  011e:0009  MOV BP,SP
  011e:000b  SUB SP,0xc
  011e:000e  LES BX,[BP + 0xa]
  011e:0011  MOV AL,byte ptr ES:[BX + 0x5]
  011e:0015  CMP AL,0x2
  011e:0017  JZ 0x011e:001d
  011e:0019  CMP AL,0x5
  011e:001b  JNZ 0x011e:005a
  011e:001d  MOV AX,word ptr [BP + 0xa]
  011e:0020  LES BX,[BP + 0xa]
  011e:0023  ADD AX,word ptr ES:[BX + 0x1]
  011e:0027  MOV CX,word ptr [BP + 0xc]
  011e:002a  MOV word ptr [BP + -0x4],AX
  011e:002d  MOV word ptr [BP + -0x2],CX
  011e:0030  LES BX,[BP + 0xe]
  011e:0033  PUSH ES
  011e:0034  PUSH BX
  011e:0035  MOV BX,AX
  011e:0037  MOV CX,ES
  011e:0039  PUSH word ptr ES:[BX + 0xe]
  011e:003d  CALLF 0x00fa:0002
  011e:0042  MOV word ptr [BP + -0xc],BX
  011e:0045  MOV word ptr [BP + -0xa],ES
  011e:0048  MOV AX,ES
  011e:004a  OR AX,BX
  011e:004c  JZ 0x011e:005a
  011e:004e  LES BX,[BP + -0xc]
  011e:0051  MOV AX,word ptr ES:[BX + 0x4]
  011e:0055  CMP AX,word ptr [BP + 0x8]
  011e:0058  JA 0x011e:005f
  011e:005a  MOV AX,0x7fff
  011e:005d  JMP 0x011e:007f
  011e:005f  MOV AX,word ptr [BP + -0xc]
  011e:0062  ADD AX,0xc
  011e:0065  MOV CX,word ptr [BP + -0xa]
  011e:0068  MOV word ptr [BP + -0x8],AX
  011e:006b  MOV word ptr [BP + -0x6],CX
  011e:006e  MOV AX,word ptr [BP + 0x8]
  011e:0071  MOV DX,0x13
  011e:0074  MUL DX
  011e:0076  MOV SI,AX
  011e:0078  LES BX,[BP + -0x8]
  011e:007b  MOV AX,word ptr ES:[BX + SI + 0xf]
  011e:007f  MOV SP,BP
  011e:0081  POP BP
  011e:0082  POP DS
  011e:0083  RETF 0xa
