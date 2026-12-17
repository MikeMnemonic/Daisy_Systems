
FUN_00b7_0002:
  00b7:0002  PUSH BP
  00b7:0003  MOV BP,SP
  00b7:0005  SUB SP,0xa
  00b7:0008  LES BX,[BP + 0xc]
  00b7:000b  PUSH ES
  00b7:000c  PUSH BX
  00b7:000d  LEA AX,[BP + -0x4]
  00b7:0010  PUSH SS
  00b7:0011  PUSH AX
  00b7:0012  CALLF 0x0045:0430
  00b7:0017  MOV word ptr [BP + -0xa],AX
  00b7:001a  CMP AX,-0x1
  00b7:001d  JLE 0x00b7:008b
  00b7:001f  LES BX,[BP + 0x8]
  00b7:0022  MOV AX,word ptr ES:[BX + 0x6]
  00b7:0026  LES BX,[BP + -0x4]
  00b7:0029  MOV CX,word ptr ES:[BX + 0x18]
  00b7:002d  XOR DX,DX
  00b7:002f  PUSH AX
  00b7:0030  DIV CX
  00b7:0032  MOV word ptr [BP + -0x6],AX
  00b7:0035  POP AX
  00b7:0036  XOR DX,DX
  00b7:0038  DIV CX
  00b7:003a  OR DX,DX
  00b7:003c  JZ 0x00b7:0041
  00b7:003e  INC word ptr [BP + -0x6]
  00b7:0041  LES BX,[BP + 0x8]
  00b7:0044  MOV AX,word ptr ES:[BX + 0x4]
  00b7:0048  LES BX,[BP + -0x4]
  00b7:004b  MOV CX,word ptr ES:[BX + 0x16]
  00b7:004f  XOR DX,DX
  00b7:0051  PUSH AX
  00b7:0052  DIV CX
  00b7:0054  MOV word ptr [BP + -0x8],AX
  00b7:0057  POP AX
  00b7:0058  XOR DX,DX
  00b7:005a  DIV CX
  00b7:005c  OR DX,DX
  00b7:005e  JZ 0x00b7:0063
  00b7:0060  INC word ptr [BP + -0x8]
  00b7:0063  PUSH word ptr [BP + -0x6]
  00b7:0066  PUSH word ptr [BP + -0x8]
  00b7:0069  CALLF 0x01e2:0259
  00b7:006e  LES BX,[BP + 0x4]
  00b7:0071  MOV word ptr ES:[BX],AX
  00b7:0074  LES BX,[BP + -0x4]
  00b7:0077  PUSH ES
  00b7:0078  PUSH BX
  00b7:0079  CALLF 0x01fa:0090
  00b7:007e  CMP AX,-0x1
  00b7:0081  JG 0x00b7:0088
  00b7:0083  MOV AX,0xfeca
  00b7:0086  JMP 0x00b7:008b
  00b7:0088  MOV AX,0x2
  00b7:008b  MOV SP,BP
  00b7:008d  POP BP
  00b7:008e  RET 0xc

FUN_00b7_0091:
  00b7:0091  PUSH BP
  00b7:0092  MOV BP,SP
  00b7:0094  SUB SP,0x6
  00b7:0097  LES BX,[BP + 0x8]
  00b7:009a  MOV SI,word ptr ES:[BX + 0x6]
  00b7:009e  MOV AL,byte ptr ES:[BX + SI + 0x8]
  00b7:00a2  CMP AL,0x46
  00b7:00a4  JZ 0x00b7:00aa
  00b7:00a6  CMP AL,0x66
  00b7:00a8  JNZ 0x00b7:00be
  00b7:00aa  LES BX,[BP + 0xc]
  00b7:00ad  PUSH ES
  00b7:00ae  PUSH BX
  00b7:00af  LES BX,[BP + 0x4]
  00b7:00b2  PUSH ES
  00b7:00b3  PUSH BX
  00b7:00b4  CALLF 0x0178:0002
  00b7:00b9  MOV word ptr [BP + -0x6],AX
  00b7:00bc  JMP 0x00b7:0121
  00b7:00be  LES BX,[BP + 0x8]
  00b7:00c1  MOV SI,word ptr ES:[BX + 0x6]
  00b7:00c5  MOV AL,byte ptr ES:[BX + SI + 0x8]
  00b7:00c9  CMP AL,0x42
  00b7:00cb  JZ 0x00b7:00d1
  00b7:00cd  CMP AL,0x62
  00b7:00cf  JNZ 0x00b7:011c
  00b7:00d1  LES BX,[BP + 0xc]
  00b7:00d4  LES BX,ES:[BX + 0x6]
  00b7:00d8  PUSH ES
  00b7:00d9  PUSH BX
  00b7:00da  MOV AX,0x12
  00b7:00dd  PUSH AX
  00b7:00de  CALLF 0x01e2:0002
  00b7:00e3  MOV word ptr [BP + -0x4],BX
  00b7:00e6  MOV word ptr [BP + -0x2],ES
  00b7:00e9  MOV AX,word ptr ES:[BX + 0xa]
  00b7:00ed  LES SI,[BP + 0x4]
  00b7:00f0  MOV word ptr ES:[SI],AX
  00b7:00f3  PUSH ES
  00b7:00f4  LES BX,[BP + -0x4]
  00b7:00f7  MOV AX,word ptr ES:[BX + 0xc]
  00b7:00fb  POP ES
  00b7:00fc  MOV word ptr ES:[SI + 0x2],AX
  00b7:0100  PUSH ES
  00b7:0101  LES BX,[BP + -0x4]
  00b7:0104  MOV AX,word ptr ES:[BX + 0x11]
  00b7:0108  POP ES
  00b7:0109  MOV word ptr ES:[SI + 0x6],AX
  00b7:010d  PUSH ES
  00b7:010e  LES BX,[BP + -0x4]
  00b7:0111  MOV AX,word ptr ES:[BX + 0x13]
  00b7:0115  POP ES
  00b7:0116  MOV word ptr ES:[SI + 0x4],AX
  00b7:011a  JMP 0x00b7:0121
  00b7:011c  MOV AX,0xffff
  00b7:011f  JMP 0x00b7:0124
  00b7:0121  MOV AX,word ptr [BP + -0x6]
  00b7:0124  MOV SP,BP
  00b7:0126  POP BP
  00b7:0127  RET 0xc

DEZOOM_21_MAR_84_012a:
  00b7:012a  PUSH DS
  00b7:012b  MOV DS,word ptr CS:[0x0]
  00b7:0130  PUSH BP
  00b7:0131  MOV BP,SP
  00b7:0133  SUB SP,0x18
  00b7:0136  LES BX,[BP + 0xa]
  00b7:0139  LES BX,ES:[BX + 0x24]
  00b7:013d  MOV word ptr [BP + -0x4],BX
  00b7:0140  MOV word ptr [BP + -0x2],ES
  00b7:0143  CMP word ptr ES:[BX + 0x2],0x0
  00b7:0148  JNZ 0x00b7:014d
  00b7:014a  JMP 0x00b7:021f
  00b7:014d  LES BX,[BP + 0xa]
  00b7:0150  LES BX,ES:[BX + 0x2]
  00b7:0154  MOV word ptr [BP + -0x8],BX
  00b7:0157  MOV word ptr [BP + -0x6],ES
  00b7:015a  CMP byte ptr ES:[BX],0x0
  00b7:015e  JNZ 0x00b7:0174
  00b7:0160  CMP byte ptr [BP + 0x8],0xff
  00b7:0164  JNZ 0x00b7:016d
  00b7:0166  MOV word ptr [BP + -0x18],0xfeff
  00b7:016b  JMP 0x00b7:0172
  00b7:016d  MOV word ptr [BP + -0x18],0xfef9
  00b7:0172  JMP 0x00b7:01ee
  00b7:0174  MOV word ptr [BP + -0x18],0x2
  00b7:0179  MOV AX,0x0
  00b7:017c  MOV DX,AX
  00b7:017e  MOV word ptr [BP + -0x16],AX
  00b7:0181  MOV word ptr [BP + -0x14],DX
  00b7:0184  LES BX,[BP + -0x4]
  00b7:0187  MOV AX,word ptr ES:[BX + 0x2]
  00b7:018b  DEC AX
  00b7:018c  PUSH AX
  00b7:018d  MOV SI,word ptr ES:[BX + 0x6]
  00b7:0191  LEA AX,[BX + SI + 0x8]
  00b7:0194  PUSH ES
  00b7:0195  PUSH AX
  00b7:0196  LEA AX,[BP + -0xa]
  00b7:0199  PUSH SS
  00b7:019a  PUSH AX
  00b7:019b  CALLF 0x01e6:0002
  00b7:01a0  CMP AX,-0x1
  00b7:01a3  JG 0x00b7:01dd
  00b7:01a5  LES BX,[BP + 0xa]
  00b7:01a8  PUSH ES
  00b7:01a9  PUSH BX
  00b7:01aa  LES BX,[BP + -0x4]
  00b7:01ad  PUSH ES
  00b7:01ae  PUSH BX
  00b7:01af  LEA AX,[BP + -0x12]
  00b7:01b2  PUSH SS
  00b7:01b3  PUSH AX
  00b7:01b4  CALL 0x00b7:0091
  00b7:01b7  MOV word ptr [BP + -0x18],AX
  00b7:01ba  CMP AX,0x2
  00b7:01bd  JL 0x00b7:01d4
  00b7:01bf  LES BX,[BP + 0xa]
  00b7:01c2  PUSH ES
  00b7:01c3  PUSH BX
  00b7:01c4  LEA AX,[BP + -0x12]
  00b7:01c7  PUSH SS
  00b7:01c8  PUSH AX
  00b7:01c9  LEA AX,[BP + -0xa]
  00b7:01cc  PUSH SS
  00b7:01cd  PUSH AX
  00b7:01ce  CALL 0x00b7:0002
  00b7:01d1  MOV word ptr [BP + -0x18],AX
  00b7:01d4  LEA AX,[BP + -0x12]
  00b7:01d7  MOV word ptr [BP + -0x16],AX
  00b7:01da  MOV word ptr [BP + -0x14],SS
  00b7:01dd  CMP word ptr [BP + -0xa],0x0
  00b7:01e1  JZ 0x00b7:01e9
  00b7:01e3  CMP word ptr [BP + -0x18],-0x1
  00b7:01e7  JG 0x00b7:01f0
  00b7:01e9  MOV word ptr [BP + -0x18],0xfef8
  00b7:01ee  JMP 0x00b7:020c
  00b7:01f0  LES BX,[BP + 0xa]
  00b7:01f3  PUSH ES
  00b7:01f4  PUSH BX
  00b7:01f5  PUSH word ptr [BP + -0xa]
  00b7:01f8  LES BX,[BP + -0x16]
  00b7:01fb  PUSH ES
  00b7:01fc  PUSH BX
  00b7:01fd  CALLF 0x0045:081b
  00b7:0202  CMP AX,-0x1
  00b7:0205  JG 0x00b7:020c
  00b7:0207  MOV word ptr [BP + -0x18],0xfdf0
  00b7:020c  MOV AX,word ptr [BP + -0x18]
  00b7:020f  CMP AX,-0x1
  00b7:0212  JG 0x00b7:021f
  00b7:0214  LES BX,[BP + 0xa]
  00b7:0217  PUSH ES
  00b7:0218  PUSH BX
  00b7:0219  PUSH AX
  00b7:021a  CALLF 0x0182:0002
  00b7:021f  MOV SP,BP
  00b7:0221  POP BP
  00b7:0222  POP DS
  00b7:0223  RETF 0x6
