
DEDBX1_11_MAY_84_0002:
  00fe:0002  PUSH DS
  00fe:0003  MOV DS,word ptr CS:[0x0]
  00fe:0008  PUSH BP
  00fe:0009  MOV BP,SP
  00fe:000b  SUB SP,0x8
  00fe:000e  LES BX,[BP + 0x8]
  00fe:0011  MOV AX,word ptr ES:[BX]
  00fe:0014  MOV word ptr [BP + -0x2],AX
  00fe:0017  LES BX,[BP + 0x10]
  00fe:001a  PUSH ES
  00fe:001b  PUSH BX
  00fe:001c  LES BX,[BP + 0xc]
  00fe:001f  PUSH ES
  00fe:0020  PUSH BX
  00fe:0021  LES BX,[BP + 0x8]
  00fe:0024  PUSH ES
  00fe:0025  PUSH BX
  00fe:0026  CALLF 0x01f1:00b4
  00fe:002b  MOV word ptr [BP + -0x8],AX
  00fe:002e  LES BX,[BP + 0x8]
  00fe:0031  MOV CX,word ptr ES:[BX]
  00fe:0034  SUB word ptr [BP + -0x2],CX
  00fe:0037  CMP AX,-0x1
  00fe:003a  JG 0x00fe:003f
  00fe:003c  JMP 0x00fe:00ca
  00fe:003f  MOV SI,CX
  00fe:0041  LES BX,[BP + 0xc]
  00fe:0044  MOV byte ptr ES:[BX + SI],0x20
  00fe:0048  INC CX
  00fe:0049  LES SI,[BP + 0x8]
  00fe:004c  MOV word ptr ES:[SI],CX
  00fe:004f  LES BX,[BP + 0x10]
  00fe:0052  PUSH ES
  00fe:0053  PUSH BX
  00fe:0054  MOV SI,CX
  00fe:0056  LES BX,[BP + 0xc]
  00fe:0059  LEA AX,[BX + SI]
  00fe:005b  PUSH ES
  00fe:005c  PUSH AX
  00fe:005d  LEA AX,[BP + -0x2]
  00fe:0060  PUSH SS
  00fe:0061  PUSH AX
  00fe:0062  CALLF 0x01f1:0036
  00fe:0067  MOV word ptr [BP + -0x8],AX
  00fe:006a  LES BX,[BP + 0xc]
  00fe:006d  PUSH ES
  00fe:006e  LES SI,[BP + 0x8]
  00fe:0071  MOV SI,word ptr ES:[SI]
  00fe:0074  POP ES
  00fe:0075  LEA DI,[BX + SI]
  00fe:0077  MOV AL,0x2e
  00fe:0079  MOV CX,word ptr [BP + -0x2]
  00fe:007c  CLD
  00fe:007d  MOV DX,CX
  00fe:007f  JCXZ 0x00fe:0087
  00fe:0081  SCASB.REPNE ES:DI
  00fe:0083  JNZ 0x00fe:007d
  00fe:0085  SUB DX,CX
  00fe:0087  DEC DX
  00fe:0088  CMP DX,-0x1
  00fe:008b  JNZ 0x00fe:00ca
  00fe:008d  CALLF 0x0029:0192
  00fe:0092  RCR AL,0x1
  00fe:0094  JNC 0x00fe:009b
  00fe:0096  MOV AX,0x100
  00fe:0099  JMP 0x00fe:009e
  00fe:009b  MOV AX,0x105
  00fe:009e  MOV word ptr [BP + -0x6],AX
  00fe:00a1  MOV word ptr [BP + -0x4],DS
  00fe:00a4  LES BX,[BP + 0x8]
  00fe:00a7  MOV AX,word ptr ES:[BX]
  00fe:00aa  MOV SI,word ptr [BP + -0x2]
  00fe:00ad  ADD SI,AX
  00fe:00af  LES BX,[BP + 0xc]
  00fe:00b2  LEA DI,[BX + SI]
  00fe:00b4  PUSH ES
  00fe:00b5  LES SI,[BP + -0x6]
  00fe:00b8  MOV CX,0x5
  00fe:00bb  PUSH DS
  00fe:00bc  PUSH ES
  00fe:00bd  MOV ES,word ptr [BP + -0xa]
  00fe:00c0  POP DS
  00fe:00c1  CLD
  00fe:00c2  MOVSB.REP ES:DI,SI
  00fe:00c4  POP DS
  00fe:00c5  POP CX
  00fe:00c6  ADD word ptr [BP + -0x2],0x5
  00fe:00ca  CMP word ptr [BP + -0x8],-0x1
  00fe:00ce  JLE 0x00fe:00db
  00fe:00d0  LES BX,[BP + 0x8]
  00fe:00d3  MOV AX,word ptr [BP + -0x2]
  00fe:00d6  ADD word ptr ES:[BX],AX
  00fe:00d9  JMP 0x00fe:00e3
  00fe:00db  LES BX,[BP + 0x8]
  00fe:00de  MOV word ptr ES:[BX],0x0
  00fe:00e3  MOV AX,word ptr [BP + -0x8]
  00fe:00e6  MOV SP,BP
  00fe:00e8  POP BP
  00fe:00e9  POP DS
  00fe:00ea  RETF 0xc

DEDBX1_11_MAY_84_00ed:
  00fe:00ed  PUSH DS
  00fe:00ee  MOV DS,word ptr CS:[0x0]
  00fe:00f3  PUSH BP
  00fe:00f4  MOV BP,SP
  00fe:00f6  PUSH CX
  00fe:00f7  PUSH CX
  00fe:00f8  MOV word ptr [BP + -0x2],0x100
  00fe:00fd  LES BX,[BP + 0x8]
  00fe:0100  PUSH ES
  00fe:0101  PUSH BX
  00fe:0102  MOV AX,0x0
  00fe:0105  PUSH DS
  00fe:0106  PUSH AX
  00fe:0107  LEA AX,[BP + -0x2]
  00fe:010a  PUSH SS
  00fe:010b  PUSH AX
  00fe:010c  CALLF 0x00fe:0002
  00fe:0111  MOV word ptr [BP + -0x4],AX
  00fe:0114  MOV CX,0x2
  00fe:0117  CMP AX,CX
  00fe:0119  JGE 0x00fe:0128
  00fe:011b  MOV word ptr [BP + -0x2],CX
  00fe:011e  MOV byte ptr [0x0],0x3f
  00fe:0123  MOV byte ptr [0x1],0x21
  00fe:0128  MOV AX,0x8
  00fe:012b  PUSH AX
  00fe:012c  MOV AX,0x0
  00fe:012f  PUSH DS
  00fe:0130  PUSH AX
  00fe:0131  PUSH word ptr [BP + -0x2]
  00fe:0134  CALLF 0x01e4:01d4
  00fe:0139  MOV SP,BP
  00fe:013b  POP BP
  00fe:013c  POP DS
  00fe:013d  RETF 0x4

DEDBX1_11_MAY_84_0140:
  00fe:0140  PUSH DS
  00fe:0141  MOV DS,word ptr CS:[0x0]
  00fe:0146  PUSH BP
  00fe:0147  MOV BP,SP
  00fe:0149  PUSH CX
  00fe:014a  PUSH CX
  00fe:014b  MOV word ptr [BP + -0x2],0x100
  00fe:0150  LES BX,[BP + 0x8]
  00fe:0153  PUSH ES
  00fe:0154  PUSH BX
  00fe:0155  MOV AX,0x0
  00fe:0158  PUSH DS
  00fe:0159  PUSH AX
  00fe:015a  LEA AX,[BP + -0x2]
  00fe:015d  PUSH SS
  00fe:015e  PUSH AX
  00fe:015f  CALLF 0x01f1:00b4
  00fe:0164  MOV word ptr [BP + -0x4],AX
  00fe:0167  MOV AX,0x8
  00fe:016a  PUSH AX
  00fe:016b  MOV AX,0x0
  00fe:016e  PUSH DS
  00fe:016f  PUSH AX
  00fe:0170  PUSH word ptr [BP + -0x2]
  00fe:0173  CALLF 0x01e4:01d4
  00fe:0178  MOV SP,BP
  00fe:017a  POP BP
  00fe:017b  POP DS
  00fe:017c  RETF 0x4
