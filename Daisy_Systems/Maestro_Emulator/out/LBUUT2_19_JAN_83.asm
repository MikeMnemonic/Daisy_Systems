
FUN_00da_0002:
  00da:0002  PUSH BP
  00da:0003  MOV BP,SP
  00da:0005  LES BX,[BP + 0x8]
  00da:0008  LEA AX,[BX + 0x20]
  00da:000b  MOV [0x0],AX
  00da:000e  MOV word ptr [0x2],ES
  00da:0012  LES BX,[BP + 0x8]
  00da:0015  LES AX,ES:[BX + 0x12]
  00da:0019  MOV [0x4],AX
  00da:001c  MOV word ptr [0x6],ES
  00da:0020  LES BX,[BP + 0x8]
  00da:0023  PUSH ES
  00da:0024  PUSH BX
  00da:0025  CALLF 0x00dc:0002
  00da:002a  JMP 0x00da:00e5
  00da:002d  LES BX,[BP + 0x8]
  00da:0030  MOV AX,word ptr ES:[BX + 0x1c]
  00da:0034  MOV DX,word ptr ES:[BX + 0x1e]
  00da:0038  MOV CX,0x20
  00da:003b  MOV DI,0x0
  00da:003e  ADD AX,CX
  00da:0040  ADC DX,DI
  00da:0042  PUSH AX
  00da:0043  MOV AL,byte ptr ES:[BX + 0x18]
  00da:0047  MOV CL,0x26
  00da:0049  MUL CL
  00da:004b  MOV SI,AX
  00da:004d  POP AX
  00da:004e  LES BX,[0x0]
  00da:0052  CMP DX,word ptr ES:[BX + SI + 0xd]
  00da:0056  JNZ 0x00da:005c
  00da:0058  CMP AX,word ptr ES:[BX + SI + 0xb]
  00da:005c  JBE 0x00da:0061
  00da:005e  JMP 0x00da:00f2
  00da:0061  LES BX,[BP + 0x8]
  00da:0064  MOV AX,word ptr ES:[BX + 0x1a]
  00da:0068  MOV CX,0x20
  00da:006b  MUL CX
  00da:006d  LES BX,[0x4]
  00da:0071  MOV SI,AX
  00da:0073  LEA BX,[BX + SI]
  00da:0075  MOV word ptr [0xc],BX
  00da:0079  MOV word ptr [0xe],ES
  00da:007d  TEST byte ptr ES:[BX + 0x1a],0x1
  00da:0082  JNZ 0x00da:00db
  00da:0084  LES BX,[BP + 0x4]
  00da:0087  LES BX,ES:[BX]
  00da:008a  PUSH ES
  00da:008b  PUSH BX
  00da:008c  LES BX,[BP + 0x4]
  00da:008f  MOV AX,word ptr ES:[BX + 0x6]
  00da:0093  MUL word ptr ES:[BX + 0x8]
  00da:0097  PUSH AX
  00da:0098  CALLF 0x01e2:0002
  00da:009d  MOV word ptr [0x8],BX
  00da:00a1  MOV word ptr [0xa],ES
  00da:00a5  PUSH ES
  00da:00a6  LES SI,[0xc]
  00da:00aa  MOV CL,byte ptr ES:[SI]
  00da:00ad  MOV CH,0x0
  00da:00af  LEA SI,[SI + 0x1]
  00da:00b2  MOV DI,BX
  00da:00b4  PUSH DS
  00da:00b5  PUSH ES
  00da:00b6  MOV ES,word ptr [BP + -0x2]
  00da:00b9  POP DS
  00da:00ba  CLD
  00da:00bb  MOVSB.REP ES:DI,SI
  00da:00bd  POP DS
  00da:00be  POP CX
  00da:00bf  LES BX,[0xc]
  00da:00c3  MOV AL,byte ptr ES:[BX]
  00da:00c6  LES BX,[BP + 0x4]
  00da:00c9  MOV SI,word ptr ES:[BX + 0x4]
  00da:00cd  LES BX,[0x8]
  00da:00d1  MOV byte ptr ES:[BX + SI],AL
  00da:00d4  LES BX,[BP + 0x4]
  00da:00d7  INC word ptr ES:[BX + 0x8]
  00da:00db  LES BX,[BP + 0x8]
  00da:00de  PUSH ES
  00da:00df  PUSH BX
  00da:00e0  CALLF 0x00dc:009a
  00da:00e5  MOV [0x10],AX
  00da:00e8  CMP AX,0x2
  00da:00eb  JNZ 0x00da:00f0
  00da:00ed  JMP 0x00da:002d
  00da:00f0  JMP 0x00da:00f5
  00da:00f2  MOV AX,0x2
  00da:00f5  POP BP
  00da:00f6  RET 0x8

LBUUT2_19_JAN_83_00f9:
  00da:00f9  PUSH DS
  00da:00fa  MOV DS,word ptr CS:[0x0]
  00da:00ff  PUSH BP
  00da:0100  MOV BP,SP
  00da:0102  MOV AX,0x0
  00da:0105  MOV DX,AX
  00da:0107  LES BX,[BP + 0x8]
  00da:010a  MOV word ptr ES:[BX],AX
  00da:010d  MOV word ptr ES:[BX + 0x2],DX
  00da:0111  LES BX,[BP + 0xc]
  00da:0114  LEA AX,[BX + 0x20]
  00da:0117  MOV [0x12],AX
  00da:011a  MOV word ptr [0x14],ES
  00da:011e  MOV AX,0x0
  00da:0121  MOV [0x1c],AX
  00da:0124  MOV [0x1a],AX
  00da:0127  LES BX,[BP + 0xc]
  00da:012a  MOV AL,byte ptr ES:[BX + 0x19]
  00da:012e  MOV AH,0x0
  00da:0130  MOV CX,word ptr [0x1a]
  00da:0134  CMP AX,CX
  00da:0136  JZ 0x00da:0153
  00da:0138  MOV AX,CX
  00da:013a  MOV CX,0x26
  00da:013d  MUL CX
  00da:013f  LES BX,[0x12]
  00da:0143  MOV SI,AX
  00da:0145  MOV AX,word ptr ES:[BX + SI + 0x9]
  00da:0149  ADD word ptr [0x1c],AX
  00da:014d  INC word ptr [0x1a]
  00da:0151  JMP 0x00da:0127
  00da:0153  MOV AX,[0x1c]
  00da:0156  MOV CX,0x10
  00da:0159  MUL CX
  00da:015b  ADD AX,0xe
  00da:015e  MOV [0x1e],AX
  00da:0161  MOV CX,0x16
  00da:0164  PUSH DS
  00da:0165  PUSH CX
  00da:0166  MOV DX,0x0
  00da:0169  PUSH DX
  00da:016a  PUSH AX
  00da:016b  MOV AX,0x0
  00da:016e  PUSH AX
  00da:016f  CALLF 0x01fa:0087
  00da:0174  MOV [0x22],AX
  00da:0177  CMP AX,-0x1
  00da:017a  JG 0x00da:017f
  00da:017c  JMP 0x00da:0231
  00da:017f  MOV AL,0x0
  00da:0181  LES DI,[0x16]
  00da:0185  MOV CX,word ptr [0x1e]
  00da:0189  CLD
  00da:018a  STOSB.REP ES:DI
  00da:018c  LES BX,[0x16]
  00da:0190  PUSH ES
  00da:0191  PUSH BX
  00da:0192  MOV AX,0xe
  00da:0195  PUSH AX
  00da:0196  CALLF 0x01e2:0002
  00da:019b  PUSH ES
  00da:019c  LES SI,[0x16]
  00da:01a0  MOV word ptr ES:[SI],BX
  00da:01a3  POP DX
  00da:01a4  MOV word ptr ES:[SI + 0x2],DX
  00da:01a8  LES BX,[0x16]
  00da:01ac  MOV word ptr ES:[BX + 0x4],0xf
  00da:01b2  LES BX,[0x16]
  00da:01b6  MOV word ptr ES:[BX + 0x6],0x10
  00da:01bc  MOV AX,0x0
  00da:01bf  LES BX,[0x16]
  00da:01c3  MOV word ptr ES:[BX + 0x8],AX
  00da:01c7  MOV CX,word ptr [0x1c]
  00da:01cb  LES BX,[0x16]
  00da:01cf  MOV word ptr ES:[BX + 0xa],CX
  00da:01d3  LES BX,[0x16]
  00da:01d7  MOV word ptr ES:[BX + 0xc],AX
  00da:01db  LES BX,[BP + 0xc]
  00da:01de  MOV byte ptr ES:[BX + 0x18],AL
  00da:01e2  LES BX,[BP + 0xc]
  00da:01e5  MOV AL,byte ptr ES:[BX + 0x18]
  00da:01e9  CMP AL,byte ptr ES:[BX + 0x19]
  00da:01ed  JZ 0x00da:021e
  00da:01ef  PUSH ES
  00da:01f0  PUSH BX
  00da:01f1  LES BX,[0x16]
  00da:01f5  PUSH ES
  00da:01f6  PUSH BX
  00da:01f7  CALL 0x00da:0002
  00da:01fa  MOV [0x22],AX
  00da:01fd  CMP AX,-0x1
  00da:0200  JG 0x00da:0215
  00da:0202  LES BX,[0x16]
  00da:0206  PUSH ES
  00da:0207  PUSH BX
  00da:0208  CALLF 0x01fa:0090
  00da:020d  MOV [0x20],AX
  00da:0210  MOV AX,[0x22]
  00da:0213  JMP 0x00da:0231
  00da:0215  LES BX,[BP + 0xc]
  00da:0218  INC byte ptr ES:[BX + 0x18]
  00da:021c  JMP 0x00da:01e2
  00da:021e  LES AX,[0x16]
  00da:0222  PUSH ES
  00da:0223  LES BX,[BP + 0x8]
  00da:0226  MOV word ptr ES:[BX],AX
  00da:0229  POP DX
  00da:022a  MOV word ptr ES:[BX + 0x2],DX
  00da:022e  MOV AX,0x2
  00da:0231  POP BP
  00da:0232  POP DS
  00da:0233  RETF 0x8
