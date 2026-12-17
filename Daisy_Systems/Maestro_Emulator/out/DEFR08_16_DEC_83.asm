
FUN_0166_0002:
  0166:0002  PUSH BP
  0166:0003  MOV BP,SP
  0166:0005  MOV AX,word ptr [BP + 0x8]
  0166:0008  SUB AX,word ptr [BP + 0x4]
  0166:000b  POP BP
  0166:000c  RET 0x8

DEFR08_16_DEC_83_000f:
  0166:000f  PUSH DS
  0166:0010  MOV DS,word ptr CS:[0x0]
  0166:0015  PUSH BP
  0166:0016  MOV BP,SP
  0166:0018  SUB SP,0xe
  0166:001b  MOV AX,word ptr [BP + 0x16]
  0166:001e  OR AX,word ptr [BP + 0x14]
  0166:0021  JZ 0x0166:0031
  0166:0023  MOV AX,word ptr [BP + 0x12]
  0166:0026  OR AX,word ptr [BP + 0x10]
  0166:0029  JNZ 0x0166:0036
  0166:002b  MOV AX,word ptr [BP + 0xe]
  0166:002e  OR AX,word ptr [BP + 0xc]
  0166:0031  JNZ 0x0166:0036
  0166:0033  JMP 0x0166:00ce
  0166:0036  LES BX,[BP + 0x14]
  0166:0039  MOV CX,word ptr ES:[BX + 0x6]
  0166:003d  SUB CX,word ptr ES:[BX + 0x1]
  0166:0041  PUSH CX
  0166:0042  PUSH ES
  0166:0043  PUSH BX
  0166:0044  CALLF 0x0164:0002
  0166:0049  POP CX
  0166:004a  SUB CX,AX
  0166:004c  MOV word ptr [BP + -0x4],CX
  0166:004f  MOV AX,word ptr [BP + 0x12]
  0166:0052  OR AX,word ptr [BP + 0x10]
  0166:0055  JNZ 0x0166:0066
  0166:0057  MOV word ptr [BP + -0x8],0x0
  0166:005c  LES BX,[BP + 0xc]
  0166:005f  ADD CX,word ptr ES:[BX + 0x1]
  0166:0063  MOV word ptr [BP + -0x2],CX
  0166:0066  MOV AX,word ptr [BP + 0xe]
  0166:0069  OR AX,word ptr [BP + 0xc]
  0166:006c  JNZ 0x0166:0080
  0166:006e  MOV word ptr [BP + -0x8],0x1
  0166:0073  MOV AX,word ptr [BP + -0x4]
  0166:0076  LES BX,[BP + 0x10]
  0166:0079  SUB AX,word ptr ES:[BX + 0x1]
  0166:007d  MOV word ptr [BP + -0x2],AX
  0166:0080  LES AX,[BP + 0xc]
  0166:0083  MOV DI,ES
  0166:0085  OR DI,AX
  0166:0087  JZ 0x0166:00ab
  0166:0089  LES BX,[BP + 0x10]
  0166:008c  MOV AX,ES
  0166:008e  OR AX,BX
  0166:0090  JZ 0x0166:00ab
  0166:0092  MOV word ptr [BP + -0x8],0x2
  0166:0097  MOV AX,word ptr [BP + -0x4]
  0166:009a  LES SI,[BP + 0xc]
  0166:009d  ADD AX,word ptr ES:[SI + 0x1]
  0166:00a1  LES BX,[BP + 0x10]
  0166:00a4  SUB AX,word ptr ES:[BX + 0x1]
  0166:00a8  MOV word ptr [BP + -0x2],AX
  0166:00ab  LES BX,[BP + 0x1c]
  0166:00ae  PUSH ES
  0166:00af  PUSH BX
  0166:00b0  PUSH word ptr [BP + -0x2]
  0166:00b3  LES BX,[BP + 0x8]
  0166:00b6  PUSH ES
  0166:00b7  PUSH BX
  0166:00b8  LEA AX,[BP + -0xe]
  0166:00bb  PUSH SS
  0166:00bc  PUSH AX
  0166:00bd  LES BX,[BP + 0x14]
  0166:00c0  PUSH word ptr ES:[BX + 0x3]
  0166:00c4  CALLF 0x015e:06cf
  0166:00c9  CMP AX,0x2
  0166:00cc  JGE 0x0166:00d6
  0166:00ce  MOV BX,0x0
  0166:00d1  MOV BX,ES
  0166:00d3  JMP 0x0166:0201
  0166:00d6  LES BX,[BP + -0xe]
  0166:00d9  MOV AX,word ptr ES:[BX + 0x6]
  0166:00dd  MOV word ptr [BP + -0x6],AX
  0166:00e0  LES BX,[BP + 0x14]
  0166:00e3  MOV AX,word ptr ES:[BX + 0x1]
  0166:00e7  ADD word ptr [BP + -0x4],AX
  0166:00ea  MOV BX,word ptr [BP + -0x8]
  0166:00ed  SHL BX,0x1
  0166:00ef  JMP word ptr CS:[BX + 0xf4]
  0166:00fa  LES SI,[BP + 0x14]
  0166:00fd  PUSH ES
  0166:00fe  LES DI,[BP + -0xe]
  0166:0101  MOV CX,word ptr [BP + -0x4]
  0166:0104  PUSH DS
  0166:0105  MOV DS,word ptr [BP + -0x10]
  0166:0108  CLD
  0166:0109  MOVSB.REP ES:DI,SI
  0166:010b  POP DS
  0166:010c  POP CX
  0166:010d  MOV AX,word ptr [BP + -0x6]
  0166:0110  LES BX,[BP + -0xe]
  0166:0113  MOV word ptr ES:[BX + 0x6],AX
  0166:0117  MOV AX,word ptr [BP + -0x4]
  0166:011a  ADD AX,word ptr [BP + -0xe]
  0166:011d  MOV CX,word ptr [BP + -0xc]
  0166:0120  LES SI,[BP + 0xc]
  0166:0123  PUSH CX
  0166:0124  MOV CX,word ptr ES:[SI + 0x1]
  0166:0128  MOV DI,AX
  0166:012a  PUSH DS
  0166:012b  PUSH ES
  0166:012c  MOV ES,word ptr [BP + -0x10]
  0166:012f  POP DS
  0166:0130  CLD
  0166:0131  MOVSB.REP ES:DI,SI
  0166:0133  POP DS
  0166:0134  POP CX
  0166:0135  JMP 0x0166:01fe
  0166:0138  LES BX,[BP + 0x10]
  0166:013b  PUSH ES
  0166:013c  PUSH BX
  0166:013d  LES BX,[BP + 0x14]
  0166:0140  PUSH ES
  0166:0141  PUSH BX
  0166:0142  CALL 0x0166:0002
  0166:0145  MOV word ptr [BP + -0xa],AX
  0166:0148  MOV CX,AX
  0166:014a  LES SI,[BP + 0x14]
  0166:014d  PUSH ES
  0166:014e  LES DI,[BP + -0xe]
  0166:0151  PUSH DS
  0166:0152  MOV DS,word ptr [BP + -0x10]
  0166:0155  CLD
  0166:0156  MOVSB.REP ES:DI,SI
  0166:0158  POP DS
  0166:0159  POP CX
  0166:015a  MOV AX,word ptr [BP + -0x6]
  0166:015d  LES BX,[BP + -0xe]
  0166:0160  MOV word ptr ES:[BX + 0x6],AX
  0166:0164  MOV CX,word ptr [BP + 0x14]
  0166:0167  MOV AX,word ptr [BP + -0xa]
  0166:016a  ADD CX,AX
  0166:016c  LES BX,[BP + 0x10]
  0166:016f  MOV DX,word ptr ES:[BX + 0x1]
  0166:0173  ADD CX,DX
  0166:0175  MOV BX,word ptr [BP + 0x16]
  0166:0178  ADD AX,word ptr [BP + -0xe]
  0166:017b  JMP 0x0166:01e5
  0166:017d  LES BX,[BP + 0x10]
  0166:0180  PUSH ES
  0166:0181  PUSH BX
  0166:0182  LES BX,[BP + 0x14]
  0166:0185  PUSH ES
  0166:0186  PUSH BX
  0166:0187  CALL 0x0166:0002
  0166:018a  MOV word ptr [BP + -0xa],AX
  0166:018d  MOV CX,AX
  0166:018f  LES SI,[BP + 0x14]
  0166:0192  PUSH ES
  0166:0193  LES DI,[BP + -0xe]
  0166:0196  PUSH DS
  0166:0197  MOV DS,word ptr [BP + -0x10]
  0166:019a  CLD
  0166:019b  MOVSB.REP ES:DI,SI
  0166:019d  POP DS
  0166:019e  POP CX
  0166:019f  MOV AX,word ptr [BP + -0x6]
  0166:01a2  LES BX,[BP + -0xe]
  0166:01a5  MOV word ptr ES:[BX + 0x6],AX
  0166:01a9  MOV AX,word ptr [BP + -0xa]
  0166:01ac  ADD AX,word ptr [BP + -0xe]
  0166:01af  MOV CX,word ptr [BP + -0xc]
  0166:01b2  LES SI,[BP + 0xc]
  0166:01b5  PUSH CX
  0166:01b6  MOV CX,word ptr ES:[SI + 0x1]
  0166:01ba  MOV DI,AX
  0166:01bc  PUSH DS
  0166:01bd  PUSH ES
  0166:01be  MOV ES,word ptr [BP + -0x10]
  0166:01c1  POP DS
  0166:01c2  CLD
  0166:01c3  MOVSB.REP ES:DI,SI
  0166:01c5  POP DS
  0166:01c6  POP CX
  0166:01c7  MOV CX,word ptr [BP + 0x14]
  0166:01ca  MOV AX,word ptr [BP + -0xa]
  0166:01cd  ADD CX,AX
  0166:01cf  LES BX,[BP + 0x10]
  0166:01d2  MOV DX,word ptr ES:[BX + 0x1]
  0166:01d6  ADD CX,DX
  0166:01d8  MOV BX,word ptr [BP + 0x16]
  0166:01db  ADD AX,word ptr [BP + -0xe]
  0166:01de  LES SI,[BP + 0xc]
  0166:01e1  ADD AX,word ptr ES:[SI + 0x1]
  0166:01e5  MOV SI,word ptr [BP + -0xc]
  0166:01e8  PUSH CX
  0166:01e9  MOV CX,word ptr [BP + -0x4]
  0166:01ec  SUB CX,word ptr [BP + -0xa]
  0166:01ef  SUB CX,DX
  0166:01f1  MOV DI,AX
  0166:01f3  XCHG word ptr [BP + -0x10],SI
  0166:01f6  POP ES
  0166:01f7  PUSH DS
  0166:01f8  MOV BX,DS
  0166:01fa  CLD
  0166:01fb  MOVSB.REP ES:DI,SI
  0166:01fd  POP DS
  0166:01fe  LES BX,[BP + -0xe]
  0166:0201  MOV SP,BP
  0166:0203  POP BP
  0166:0204  POP DS
  0166:0205  RETF 0x18
