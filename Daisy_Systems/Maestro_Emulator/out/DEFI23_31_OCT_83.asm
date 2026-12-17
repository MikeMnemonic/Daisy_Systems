
DEFI23_31_OCT_83_0002:
  014e:0002  PUSH DS
  014e:0003  MOV DS,word ptr CS:[0x0]
  014e:0008  PUSH BP
  014e:0009  MOV BP,SP
  014e:000b  SUB SP,0x8
  014e:000e  MOV AX,0x0
  014e:0011  MOV DX,AX
  014e:0013  LES BX,[BP + 0xe]
  014e:0016  MOV word ptr ES:[BX],AX
  014e:0019  MOV word ptr ES:[BX + 0x2],DX
  014e:001d  LES BX,[BP + 0xa]
  014e:0020  MOV word ptr ES:[BX],AX
  014e:0023  MOV word ptr ES:[BX + 0x2],DX
  014e:0027  LES BX,[BP + 0x1c]
  014e:002a  LES AX,ES:[BX + 0x24]
  014e:002e  MOV word ptr [BP + -0x4],AX
  014e:0031  MOV word ptr [BP + -0x2],ES
  014e:0034  LES BX,[BP + 0x1c]
  014e:0037  PUSH ES
  014e:0038  PUSH BX
  014e:0039  LES BX,[BP + 0x18]
  014e:003c  PUSH ES
  014e:003d  PUSH BX
  014e:003e  PUSH word ptr [BP + 0x16]
  014e:0041  LES BX,[BP + 0x12]
  014e:0044  PUSH ES
  014e:0045  PUSH BX
  014e:0046  LES BX,[BP + 0xe]
  014e:0049  PUSH ES
  014e:004a  PUSH BX
  014e:004b  LES BX,[BP + 0xa]
  014e:004e  PUSH ES
  014e:004f  PUSH BX
  014e:0050  PUSH word ptr [BP + 0x8]
  014e:0053  LES SI,[BP + -0x4]
  014e:0056  MOV DI,word ptr ES:[SI + 0x6]
  014e:005a  MOV BX,SI
  014e:005c  LEA AX,[BX + DI + 0x8]
  014e:005f  PUSH ES
  014e:0060  PUSH AX
  014e:0061  LES BX,[BP + -0x4]
  014e:0064  PUSH word ptr ES:[BX + 0x2]
  014e:0068  CALLF 0x014c:0002
  014e:006d  MOV word ptr [BP + -0x8],AX
  014e:0070  MOV CX,0xffff
  014e:0073  CMP AX,CX
  014e:0075  JLE 0x014e:00bd
  014e:0077  MOV DI,0x0
  014e:007a  MOV AL,byte ptr [BP + 0x16]
  014e:007d  MOV CX,0x3
  014e:0080  PUSH DS
  014e:0081  POP ES
  014e:0082  CLD
  014e:0083  MOV DX,CX
  014e:0085  JCXZ 0x014e:008d
  014e:0087  SCASB.REPNE ES:DI
  014e:0089  JNZ 0x014e:0083
  014e:008b  SUB DX,CX
  014e:008d  DEC DX
  014e:008e  CMP DX,-0x1
  014e:0091  JZ 0x014e:00bd
  014e:0093  MOV AX,0x0
  014e:0096  MOV word ptr [BP + -0x6],AX
  014e:0099  LES BX,[BP + 0x1c]
  014e:009c  PUSH ES
  014e:009d  PUSH BX
  014e:009e  LEA CX,[BP + -0x6]
  014e:00a1  PUSH SS
  014e:00a2  PUSH CX
  014e:00a3  LES BX,[BP + 0xe]
  014e:00a6  LES BX,ES:[BX]
  014e:00a9  PUSH ES
  014e:00aa  PUSH BX
  014e:00ab  MOV BL,0xff
  014e:00ad  PUSH BX
  014e:00ae  PUSH AX
  014e:00af  CALLF 0x01a4:0002
  014e:00b4  MOV AX,ES
  014e:00b6  OR AX,BX
  014e:00b8  JZ 0x014e:00bd
  014e:00ba  JMP 0x014e:0034
  014e:00bd  MOV AX,word ptr [BP + -0x8]
  014e:00c0  MOV SP,BP
  014e:00c2  POP BP
  014e:00c3  POP DS
  014e:00c4  RETF 0x18
