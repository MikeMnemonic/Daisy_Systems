
DSHRDR_22_MAR_84_0002:
  00c1:0002  PUSH DS
  00c1:0003  MOV DS,word ptr CS:[0x0]
  00c1:0008  PUSH BP
  00c1:0009  MOV BP,SP
  00c1:000b  PUSH CX
  00c1:000c  PUSH CX
  00c1:000d  LES BX,[BP + 0x10]
  00c1:0010  PUSH ES
  00c1:0011  PUSH BX
  00c1:0012  LEA AX,[BP + -0x4]
  00c1:0015  PUSH SS
  00c1:0016  PUSH AX
  00c1:0017  LES BX,[BP + 0x14]
  00c1:001a  LES BX,ES:[BX + 0x39]
  00c1:001e  PUSH ES
  00c1:001f  PUSH BX
  00c1:0020  LES BX,[BP + 0x14]
  00c1:0023  LES BX,ES:[BX + 0x35]
  00c1:0027  PUSH ES
  00c1:0028  PUSH BX
  00c1:0029  CALLF 0x00bf:00c8
  00c1:002e  CMP AX,-0x1
  00c1:0031  JLE 0x00c1:0051
  00c1:0033  LES BX,[BP + 0x10]
  00c1:0036  PUSH ES
  00c1:0037  PUSH BX
  00c1:0038  LES BX,[BP + -0x4]
  00c1:003b  PUSH ES
  00c1:003c  PUSH BX
  00c1:003d  LES BX,[BP + 0xc]
  00c1:0040  PUSH ES
  00c1:0041  PUSH BX
  00c1:0042  LES BX,[BP + 0x8]
  00c1:0045  PUSH ES
  00c1:0046  PUSH BX
  00c1:0047  CALLF 0x019e:02ac
  00c1:004c  CMP AX,-0x1
  00c1:004f  JG 0x00c1:0055
  00c1:0051  MOV AL,0x0
  00c1:0053  JMP 0x00c1:0057
  00c1:0055  MOV AL,0xff
  00c1:0057  MOV SP,BP
  00c1:0059  POP BP
  00c1:005a  POP DS
  00c1:005b  RETF 0x10

DSHRDR_22_MAR_84_005e:
  00c1:005e  PUSH DS
  00c1:005f  MOV DS,word ptr CS:[0x0]
  00c1:0064  PUSH BP
  00c1:0065  MOV BP,SP
  00c1:0067  SUB SP,0x18
  00c1:006a  MOV AX,word ptr [BP + 0x10]
  00c1:006d  OR AX,word ptr [BP + 0xe]
  00c1:0070  JZ 0x00c1:00bc
  00c1:0072  LES BX,[BP + 0x12]
  00c1:0075  MOV AX,word ptr ES:[BX + 0x90]
  00c1:007a  MOV word ptr [BP + -0x2],AX
  00c1:007d  LES BX,[BP + 0xe]
  00c1:0080  CMP byte ptr ES:[BX],0x4
  00c1:0084  JNZ 0x00c1:00a1
  00c1:0086  MOV AX,word ptr ES:[BX + 0x8]
  00c1:008a  MOV word ptr [BP + -0x12],AX
  00c1:008d  MOV AX,word ptr ES:[BX + 0xe]
  00c1:0091  MOV word ptr [BP + -0x14],AX
  00c1:0094  MOV AX,word ptr ES:[BX + 0xa]
  00c1:0098  MOV word ptr [BP + -0x10],AX
  00c1:009b  MOV AX,word ptr ES:[BX + 0xc]
  00c1:009f  JMP 0x00c1:00dc
  00c1:00a1  LES BX,[BP + 0x12]
  00c1:00a4  PUSH ES
  00c1:00a5  PUSH BX
  00c1:00a6  LES BX,[BP + 0xe]
  00c1:00a9  PUSH ES
  00c1:00aa  PUSH BX
  00c1:00ab  LEA AX,[BP + -0x6]
  00c1:00ae  PUSH SS
  00c1:00af  PUSH AX
  00c1:00b0  LEA AX,[BP + -0xa]
  00c1:00b3  PUSH SS
  00c1:00b4  PUSH AX
  00c1:00b5  CALLF 0x00c1:0002
  00c1:00ba  OR AL,AL
  00c1:00bc  JNZ 0x00c1:00c1
  00c1:00be  JMP 0x00c1:0195
  00c1:00c1  MOV AX,word ptr [BP + -0x6]
  00c1:00c4  MOV word ptr [BP + -0x12],AX
  00c1:00c7  MOV CX,word ptr [BP + -0x4]
  00c1:00ca  MOV word ptr [BP + -0x10],CX
  00c1:00cd  MOV DX,word ptr [BP + -0xa]
  00c1:00d0  SUB DX,AX
  00c1:00d2  INC DX
  00c1:00d3  MOV word ptr [BP + -0x14],DX
  00c1:00d6  MOV AX,word ptr [BP + -0x8]
  00c1:00d9  SUB AX,CX
  00c1:00db  INC AX
  00c1:00dc  MOV word ptr [BP + -0x16],AX
  00c1:00df  MOV AX,word ptr [BP + -0x2]
  00c1:00e2  MOV CX,0x1
  00c1:00e5  CMP AX,CX
  00c1:00e7  JZ 0x00c1:0113
  00c1:00e9  MUL word ptr [BP + -0x14]
  00c1:00ec  MOV word ptr [BP + -0x14],AX
  00c1:00ef  MOV AX,word ptr [BP + -0x16]
  00c1:00f2  MOV BX,word ptr [BP + -0x2]
  00c1:00f5  MUL BX
  00c1:00f7  MOV word ptr [BP + -0x16],AX
  00c1:00fa  TEST word ptr [BP + 0xc],CX
  00c1:00fd  JNZ 0x00c1:0113
  00c1:00ff  MOV AX,word ptr [BP + -0x14]
  00c1:0102  XOR DX,DX
  00c1:0104  DIV BX
  00c1:0106  MOV word ptr [BP + -0x14],AX
  00c1:0109  MOV AX,word ptr [BP + -0x16]
  00c1:010c  XOR DX,DX
  00c1:010e  DIV BX
  00c1:0110  MOV word ptr [BP + -0x16],AX
  00c1:0113  MOV AX,word ptr [BP + -0x12]
  00c1:0116  ADD AX,word ptr [BP + -0x14]
  00c1:0119  MOV word ptr [BP + -0xe],AX
  00c1:011c  MOV AX,word ptr [BP + -0x10]
  00c1:011f  ADD AX,word ptr [BP + -0x16]
  00c1:0122  MOV word ptr [BP + -0xc],AX
  00c1:0125  LES BX,[BP + 0x8]
  00c1:0128  MOV AX,word ptr ES:[BX + 0x4]
  00c1:012c  CMP AX,word ptr ES:[BX]
  00c1:012f  JZ 0x00c1:013b
  00c1:0131  MOV AX,word ptr ES:[BX + 0x6]
  00c1:0135  CMP AX,word ptr ES:[BX + 0x2]
  00c1:0139  JNZ 0x00c1:0157
  00c1:013b  MOV AX,word ptr [BP + -0x12]
  00c1:013e  LES BX,[BP + 0x8]
  00c1:0141  MOV word ptr ES:[BX],AX
  00c1:0144  MOV AX,word ptr [BP + -0x10]
  00c1:0147  MOV word ptr ES:[BX + 0x2],AX
  00c1:014b  MOV AX,word ptr [BP + -0xe]
  00c1:014e  MOV word ptr ES:[BX + 0x4],AX
  00c1:0152  MOV AX,word ptr [BP + -0xc]
  00c1:0155  JMP 0x00c1:0191
  00c1:0157  MOV AX,word ptr [BP + -0x12]
  00c1:015a  LES BX,[BP + 0x8]
  00c1:015d  CMP word ptr ES:[BX],AX
  00c1:0160  JBE 0x00c1:0165
  00c1:0162  MOV word ptr ES:[BX],AX
  00c1:0165  MOV AX,word ptr [BP + -0x10]
  00c1:0168  LES BX,[BP + 0x8]
  00c1:016b  CMP word ptr ES:[BX + 0x2],AX
  00c1:016f  JBE 0x00c1:0175
  00c1:0171  MOV word ptr ES:[BX + 0x2],AX
  00c1:0175  MOV AX,word ptr [BP + -0xe]
  00c1:0178  LES BX,[BP + 0x8]
  00c1:017b  CMP word ptr ES:[BX + 0x4],AX
  00c1:017f  JNC 0x00c1:0185
  00c1:0181  MOV word ptr ES:[BX + 0x4],AX
  00c1:0185  MOV AX,word ptr [BP + -0xc]
  00c1:0188  LES BX,[BP + 0x8]
  00c1:018b  CMP word ptr ES:[BX + 0x6],AX
  00c1:018f  JNC 0x00c1:0195
  00c1:0191  MOV word ptr ES:[BX + 0x6],AX
  00c1:0195  MOV SP,BP
  00c1:0197  POP BP
  00c1:0198  POP DS
  00c1:0199  RETF 0xe

DSHRDR_22_MAR_84_019c:
  00c1:019c  PUSH DS
  00c1:019d  MOV DS,word ptr CS:[0x0]
  00c1:01a2  PUSH BP
  00c1:01a3  MOV BP,SP
  00c1:01a5  SUB SP,0xa
  00c1:01a8  LES BX,[BP + 0xc]
  00c1:01ab  PUSH ES
  00c1:01ac  PUSH BX
  00c1:01ad  LES BX,[BP + 0x8]
  00c1:01b0  PUSH ES
  00c1:01b1  PUSH BX
  00c1:01b2  LEA AX,[BP + -0x8]
  00c1:01b5  PUSH SS
  00c1:01b6  PUSH AX
  00c1:01b7  CALLF 0x00c5:04f7
  00c1:01bc  CMP AX,-0x1
  00c1:01bf  JLE 0x00c1:0207
  00c1:01c1  LES AX,[BP + 0xc]
  00c1:01c4  PUSH ES
  00c1:01c5  PUSH AX
  00c1:01c6  MOV BX,AX
  00c1:01c8  LEA AX,[BX + 0x22]
  00c1:01cb  PUSH ES
  00c1:01cc  PUSH AX
  00c1:01cd  LEA AX,[BP + -0x8]
  00c1:01d0  PUSH SS
  00c1:01d1  PUSH AX
  00c1:01d2  MOV AX,0x1
  00c1:01d5  PUSH AX
  00c1:01d6  CALLF 0x00c5:0144
  00c1:01db  LES BX,[BP + 0xc]
  00c1:01de  PUSH ES
  00c1:01df  PUSH BX
  00c1:01e0  LEA AX,[BP + -0x8]
  00c1:01e3  PUSH SS
  00c1:01e4  PUSH AX
  00c1:01e5  MOV AX,0x1
  00c1:01e8  PUSH AX
  00c1:01e9  CALLF 0x00bd:0d27
  00c1:01ee  MOV word ptr [BP + -0xa],AX
  00c1:01f1  LES BX,[BP + 0xc]
  00c1:01f4  PUSH ES
  00c1:01f5  PUSH BX
  00c1:01f6  LEA AX,[BP + -0x8]
  00c1:01f9  PUSH SS
  00c1:01fa  PUSH AX
  00c1:01fb  MOV AX,0x1
  00c1:01fe  PUSH AX
  00c1:01ff  CALLF 0x00bd:0768
  00c1:0204  MOV word ptr [BP + -0xa],AX
  00c1:0207  MOV SP,BP
  00c1:0209  POP BP
  00c1:020a  POP DS
  00c1:020b  RETF 0x8
