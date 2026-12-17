
DEFND1_31_OCT_83_0002:
  002d:0002  PUSH DS
  002d:0003  MOV DS,word ptr CS:[0x0]
  002d:0008  PUSH BP
  002d:0009  MOV BP,SP
  002d:000b  PUSH CX
  002d:000c  PUSH CX
  002d:000d  LES BX,[BP + 0xe]
  002d:0010  PUSH ES
  002d:0011  PUSH BX
  002d:0012  LEA AX,[BP + -0x2]
  002d:0015  PUSH SS
  002d:0016  PUSH AX
  002d:0017  LES BX,[BP + 0x12]
  002d:001a  PUSH ES
  002d:001b  PUSH BX
  002d:001c  PUSH word ptr [BP + 0x8]
  002d:001f  CALLF 0x0136:0002
  002d:0024  PUSH ES
  002d:0025  LES SI,[BP + 0xa]
  002d:0028  MOV word ptr ES:[SI],BX
  002d:002b  POP DX
  002d:002c  MOV word ptr ES:[SI + 0x2],DX
  002d:0030  MOV AX,0x2
  002d:0033  MOV SP,BP
  002d:0035  POP BP
  002d:0036  POP DS
  002d:0037  RETF 0xe

DEFND1_31_OCT_83_003a:
  002d:003a  PUSH DS
  002d:003b  MOV DS,word ptr CS:[0x0]
  002d:0040  PUSH BP
  002d:0041  MOV BP,SP
  002d:0043  MOV AX,0x0
  002d:0046  MOV DX,AX
  002d:0048  LES BX,[BP + 0x8]
  002d:004b  MOV word ptr ES:[BX],AX
  002d:004e  MOV word ptr ES:[BX + 0x2],DX
  002d:0052  MOV AX,word ptr [BP + 0xe]
  002d:0055  DEC AX
  002d:0056  CMP AX,word ptr [BP + 0xc]
  002d:0059  JNC 0x002d:0060
  002d:005b  MOV AX,0x3
  002d:005e  JMP 0x002d:00cd
  002d:0060  MOV AX,word ptr [BP + 0xc]
  002d:0063  MOV CX,0x5
  002d:0066  MUL CX
  002d:0068  MOV SI,AX
  002d:006a  LES BX,[BP + 0x10]
  002d:006d  CMP byte ptr ES:[BX + SI],0x3
  002d:0071  JNZ 0x002d:007e
  002d:0073  MOV AX,word ptr [BP + 0xe]
  002d:0076  DEC AX
  002d:0077  CMP AX,word ptr [BP + 0xc]
  002d:007a  JNZ 0x002d:00a8
  002d:007c  JMP 0x002d:00ca
  002d:007e  MOV AX,word ptr [BP + 0xc]
  002d:0081  MOV CX,0x5
  002d:0084  MUL CX
  002d:0086  LES BX,[BP + 0x10]
  002d:0089  MOV SI,AX
  002d:008b  MOV DL,byte ptr ES:[BX + SI]
  002d:008e  CMP DL,0x2
  002d:0091  JZ 0x002d:00ad
  002d:0093  MOV CL,0x3
  002d:0095  CMP DL,CL
  002d:0097  JNZ 0x002d:00a8
  002d:0099  MOV AX,word ptr [BP + 0xe]
  002d:009c  DEC AX
  002d:009d  CMP AX,word ptr [BP + 0xc]
  002d:00a0  JNZ 0x002d:00a8
  002d:00a2  MOV CH,0x0
  002d:00a4  MOV AX,CX
  002d:00a6  JMP 0x002d:00cd
  002d:00a8  MOV AX,0xfe4c
  002d:00ab  JMP 0x002d:00cd
  002d:00ad  MOV AX,word ptr [BP + 0xc]
  002d:00b0  MOV CX,0x5
  002d:00b3  MUL CX
  002d:00b5  LES BX,[BP + 0x10]
  002d:00b8  MOV SI,AX
  002d:00ba  LES AX,ES:[BX + SI + 0x1]
  002d:00be  PUSH ES
  002d:00bf  LES BX,[BP + 0x8]
  002d:00c2  MOV word ptr ES:[BX],AX
  002d:00c5  POP DX
  002d:00c6  MOV word ptr ES:[BX + 0x2],DX
  002d:00ca  MOV AX,0x2
  002d:00cd  POP BP
  002d:00ce  POP DS
  002d:00cf  RETF 0xc

DEFND1_31_OCT_83_00d2:
  002d:00d2  PUSH DS
  002d:00d3  MOV DS,word ptr CS:[0x0]
  002d:00d8  PUSH BP
  002d:00d9  MOV BP,SP
  002d:00db  SUB SP,0x6
  002d:00de  MOV AX,word ptr [BP + 0xe]
  002d:00e1  OR AX,word ptr [BP + 0xc]
  002d:00e4  JNZ 0x002d:0102
  002d:00e6  LES BX,[BP + 0x10]
  002d:00e9  CMP word ptr ES:[BX + 0x1],0xd
  002d:00ee  JZ 0x002d:00f5
  002d:00f0  MOV AX,0xfe4b
  002d:00f3  JMP 0x002d:0143
  002d:00f5  LES AX,[BP + 0x10]
  002d:00f8  PUSH ES
  002d:00f9  PUSH AX
  002d:00fa  MOV BX,AX
  002d:00fc  PUSH word ptr ES:[BX + 0x1]
  002d:0100  JMP 0x002d:0120
  002d:0102  LES AX,[BP + 0xc]
  002d:0105  MOV word ptr [BP + -0x4],AX
  002d:0108  MOV word ptr [BP + -0x2],ES
  002d:010b  MOV BX,AX
  002d:010d  CMP word ptr ES:[BX + 0x6],0x0
  002d:0112  JZ 0x002d:0140
  002d:0114  LES BX,[BP + 0xc]
  002d:0117  PUSH ES
  002d:0118  PUSH BX
  002d:0119  LES BX,[BP + -0x4]
  002d:011c  PUSH word ptr ES:[BX + 0x6]
  002d:0120  CALLF 0x01e2:0002
  002d:0125  MOV word ptr [BP + -0x4],BX
  002d:0128  MOV word ptr [BP + -0x2],ES
  002d:012b  LES AX,[BP + 0x10]
  002d:012e  PUSH ES
  002d:012f  PUSH AX
  002d:0130  MOV BX,AX
  002d:0132  PUSH word ptr ES:[BX + 0x3]
  002d:0136  CALLF 0x01e2:0002
  002d:013b  CMP BX,word ptr [BP + -0x4]
  002d:013e  JNC 0x002d:0145
  002d:0140  MOV AX,0xfe4a
  002d:0143  JMP 0x002d:0192
  002d:0145  LES AX,[BP + 0x10]
  002d:0148  PUSH ES
  002d:0149  PUSH AX
  002d:014a  MOV BX,AX
  002d:014c  MOV CX,word ptr ES:[BX + 0x5]
  002d:0150  ADD CX,word ptr ES:[BX + 0x1]
  002d:0154  PUSH CX
  002d:0155  CALLF 0x01e2:0002
  002d:015a  MOV SI,ES
  002d:015c  CMP SI,word ptr [BP + -0x2]
  002d:015f  JNZ 0x002d:0164
  002d:0161  CMP BX,word ptr [BP + -0x4]
  002d:0164  JNZ 0x002d:0180
  002d:0166  MOV AX,0x0
  002d:0169  MOV DX,AX
  002d:016b  MOV word ptr [BP + -0x4],AX
  002d:016e  MOV word ptr [BP + -0x2],DX
  002d:0171  LES BX,[BP + 0x8]
  002d:0174  MOV word ptr ES:[BX],AX
  002d:0177  MOV word ptr ES:[BX + 0x2],DX
  002d:017b  MOV AX,0xffff
  002d:017e  JMP 0x002d:0192
  002d:0180  LES AX,[BP + -0x4]
  002d:0183  PUSH ES
  002d:0184  LES BX,[BP + 0x8]
  002d:0187  MOV word ptr ES:[BX],AX
  002d:018a  POP DX
  002d:018b  MOV word ptr ES:[BX + 0x2],DX
  002d:018f  MOV AX,0x2
  002d:0192  MOV SP,BP
  002d:0194  POP BP
  002d:0195  POP DS
  002d:0196  RETF 0xc

DEFND1_31_OCT_83_0199:
  002d:0199  PUSH DS
  002d:019a  MOV DS,word ptr CS:[0x0]
  002d:019f  PUSH BP
  002d:01a0  MOV BP,SP
  002d:01a2  SUB SP,0xa
  002d:01a5  LES BX,[BP + 0x8]
  002d:01a8  MOV word ptr ES:[BX],0x0
  002d:01ad  LES AX,[BP + 0x10]
  002d:01b0  PUSH ES
  002d:01b1  LES BX,[BP + 0xc]
  002d:01b4  MOV word ptr ES:[BX],AX
  002d:01b7  POP DX
  002d:01b8  MOV word ptr ES:[BX + 0x2],DX
  002d:01bc  OR DX,AX
  002d:01be  JNZ 0x002d:01dc
  002d:01c0  LES BX,[BP + 0x14]
  002d:01c3  CMP word ptr ES:[BX + 0x1],0x12
  002d:01c8  JZ 0x002d:01cf
  002d:01ca  MOV AX,0xfe4a
  002d:01cd  JMP 0x002d:021d
  002d:01cf  LES AX,[BP + 0x14]
  002d:01d2  PUSH ES
  002d:01d3  PUSH AX
  002d:01d4  MOV BX,AX
  002d:01d6  PUSH word ptr ES:[BX + 0x1]
  002d:01da  JMP 0x002d:01f1
  002d:01dc  LES BX,[BP + 0x10]
  002d:01df  CMP word ptr ES:[BX + 0x1],0x0
  002d:01e4  JZ 0x002d:021a
  002d:01e6  LES AX,[BP + 0x10]
  002d:01e9  PUSH ES
  002d:01ea  PUSH AX
  002d:01eb  MOV BX,AX
  002d:01ed  PUSH word ptr ES:[BX + 0x1]
  002d:01f1  CALLF 0x01e2:0002
  002d:01f6  MOV word ptr [BP + -0x4],BX
  002d:01f9  MOV word ptr [BP + -0x2],ES
  002d:01fc  LES AX,[BP + 0x14]
  002d:01ff  PUSH ES
  002d:0200  PUSH AX
  002d:0201  MOV BX,AX
  002d:0203  PUSH word ptr ES:[BX + 0x6]
  002d:0207  CALLF 0x01e2:0002
  002d:020c  MOV word ptr [BP + -0x8],BX
  002d:020f  MOV word ptr [BP + -0x6],ES
  002d:0212  MOV AX,word ptr [BP + -0x4]
  002d:0215  CMP AX,word ptr [BP + -0x8]
  002d:0218  JBE 0x002d:021f
  002d:021a  MOV AX,0xfe51
  002d:021d  JMP 0x002d:0272
  002d:021f  MOV AX,word ptr [BP + -0x4]
  002d:0222  CMP AX,word ptr [BP + -0x8]
  002d:0225  JNC 0x002d:0260
  002d:0227  LES BX,[BP + -0x4]
  002d:022a  CMP byte ptr ES:[BX],0x0
  002d:022e  JNZ 0x002d:024c
  002d:0230  LES SI,[BP + 0x8]
  002d:0233  INC word ptr ES:[SI]
  002d:0236  LES BX,[BP + -0x4]
  002d:0239  PUSH ES
  002d:023a  PUSH BX
  002d:023b  MOV AX,0x1
  002d:023e  PUSH AX
  002d:023f  CALLF 0x01e2:0002
  002d:0244  MOV word ptr [BP + -0x4],BX
  002d:0247  MOV word ptr [BP + -0x2],ES
  002d:024a  JMP 0x002d:021f
  002d:024c  LES AX,[BP + -0x4]
  002d:024f  PUSH ES
  002d:0250  LES BX,[BP + 0xc]
  002d:0253  MOV word ptr ES:[BX],AX
  002d:0256  POP DX
  002d:0257  MOV word ptr ES:[BX + 0x2],DX
  002d:025b  MOV AX,0x2
  002d:025e  JMP 0x002d:0272
  002d:0260  MOV AX,0x0
  002d:0263  MOV DX,AX
  002d:0265  LES BX,[BP + 0xc]
  002d:0268  MOV word ptr ES:[BX],AX
  002d:026b  MOV word ptr ES:[BX + 0x2],DX
  002d:026f  MOV AX,0xffff
  002d:0272  MOV SP,BP
  002d:0274  POP BP
  002d:0275  POP DS
  002d:0276  RETF 0x10
