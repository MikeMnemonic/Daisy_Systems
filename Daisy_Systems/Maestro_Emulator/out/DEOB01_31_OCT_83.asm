
FUN_018e_0002:
  018e:0002  PUSH BP
  018e:0003  MOV BP,SP
  018e:0005  SUB SP,0xc
  018e:0008  MOV AX,word ptr [BP + 0x10]
  018e:000b  MOV CX,0x12
  018e:000e  ADD AX,CX
  018e:0010  MOV DX,word ptr [BP + 0x12]
  018e:0013  MOV word ptr [BP + -0x8],AX
  018e:0016  MOV word ptr [BP + -0x6],DX
  018e:0019  ADD CX,word ptr [BP + 0xc]
  018e:001c  MOV AX,word ptr [BP + 0xe]
  018e:001f  MOV word ptr [BP + -0x4],CX
  018e:0022  MOV word ptr [BP + -0x2],AX
  018e:0025  MOV AX,word ptr [BP + 0xa]
  018e:0028  OR AX,word ptr [BP + 0x8]
  018e:002b  JZ 0x018e:0076
  018e:002d  MOV AX,word ptr [BP + 0x6]
  018e:0030  OR AX,word ptr [BP + 0x4]
  018e:0033  JZ 0x018e:0076
  018e:0035  LES BX,[BP + -0x4]
  018e:0038  MOV AX,word ptr ES:[BX + 0xa]
  018e:003c  LES SI,[BP + -0x8]
  018e:003f  SUB AX,word ptr ES:[SI + 0xa]
  018e:0043  LES BX,[BP + 0x4]
  018e:0046  ADD AX,word ptr ES:[BX + 0xa]
  018e:004a  MOV word ptr [BP + -0xa],AX
  018e:004d  LES SI,[BP + -0x4]
  018e:0050  MOV CX,word ptr ES:[SI + 0xc]
  018e:0054  LES BX,[BP + -0x8]
  018e:0057  SUB CX,word ptr ES:[BX + 0xc]
  018e:005b  LES BX,[BP + 0x4]
  018e:005e  ADD CX,word ptr ES:[BX + 0xc]
  018e:0062  MOV word ptr [BP + -0xc],CX
  018e:0065  JL 0x018e:0076
  018e:0067  OR AX,AX
  018e:0069  JL 0x018e:0076
  018e:006b  LES BX,[BP + 0x8]
  018e:006e  MOV word ptr ES:[BX + 0xa],AX
  018e:0072  MOV word ptr ES:[BX + 0xc],CX
  018e:0076  MOV SP,BP
  018e:0078  POP BP
  018e:0079  RET 0x10

FUN_018e_007c:
  018e:007c  PUSH BP
  018e:007d  MOV BP,SP
  018e:007f  SUB SP,0x8
  018e:0082  LES BX,[BP + 0x6]
  018e:0085  PUSH ES
  018e:0086  PUSH BX
  018e:0087  MOV AX,0x0
  018e:008a  MOV DX,AX
  018e:008c  PUSH DX
  018e:008d  PUSH AX
  018e:008e  PUSH word ptr [BP + 0x4]
  018e:0091  MOV AL,0xff
  018e:0093  PUSH AX
  018e:0094  CALLF 0x0130:0002
  018e:0099  MOV word ptr [BP + -0x4],BX
  018e:009c  MOV word ptr [BP + -0x2],ES
  018e:009f  LES BX,[BP + 0xa]
  018e:00a2  PUSH ES
  018e:00a3  PUSH BX
  018e:00a4  MOV AX,0x0
  018e:00a7  MOV DX,AX
  018e:00a9  PUSH DX
  018e:00aa  PUSH AX
  018e:00ab  PUSH word ptr [BP + 0x4]
  018e:00ae  MOV AL,0xff
  018e:00b0  PUSH AX
  018e:00b1  CALLF 0x0130:0002
  018e:00b6  MOV word ptr [BP + -0x8],BX
  018e:00b9  MOV word ptr [BP + -0x6],ES
  018e:00bc  LES AX,[BP + -0x4]
  018e:00bf  MOV DI,ES
  018e:00c1  OR DI,AX
  018e:00c3  JZ 0x018e:0112
  018e:00c5  LES BX,[BP + 0xa]
  018e:00c8  PUSH ES
  018e:00c9  PUSH BX
  018e:00ca  LES BX,[BP + 0x6]
  018e:00cd  PUSH ES
  018e:00ce  PUSH BX
  018e:00cf  LES BX,[BP + -0x4]
  018e:00d2  PUSH ES
  018e:00d3  PUSH BX
  018e:00d4  LES BX,[BP + -0x8]
  018e:00d7  PUSH ES
  018e:00d8  PUSH BX
  018e:00d9  CALL 0x018e:0002
  018e:00dc  LES BX,[BP + 0x6]
  018e:00df  PUSH ES
  018e:00e0  PUSH BX
  018e:00e1  LES BX,[BP + -0x4]
  018e:00e4  PUSH ES
  018e:00e5  PUSH BX
  018e:00e6  CALLF 0x016c:0002
  018e:00eb  LES BX,[BP + 0x6]
  018e:00ee  PUSH ES
  018e:00ef  PUSH BX
  018e:00f0  LES BX,[BP + -0x4]
  018e:00f3  PUSH ES
  018e:00f4  PUSH BX
  018e:00f5  PUSH word ptr [BP + 0x4]
  018e:00f8  MOV AL,0xff
  018e:00fa  PUSH AX
  018e:00fb  CALLF 0x0130:0002
  018e:0100  MOV word ptr [BP + -0x4],BX
  018e:0103  MOV word ptr [BP + -0x2],ES
  018e:0106  LES BX,[BP + 0xa]
  018e:0109  PUSH ES
  018e:010a  PUSH BX
  018e:010b  LES BX,[BP + -0x8]
  018e:010e  PUSH ES
  018e:010f  PUSH BX
  018e:0110  JMP 0x018e:00ab
  018e:0112  MOV SP,BP
  018e:0114  POP BP
  018e:0115  RET 0xa

DEOB01_31_OCT_83_0118:
  018e:0118  PUSH DS
  018e:0119  MOV DS,word ptr CS:[0x0]
  018e:011e  PUSH BP
  018e:011f  MOV BP,SP
  018e:0121  LES BX,[BP + 0xc]
  018e:0124  PUSH ES
  018e:0125  PUSH BX
  018e:0126  LES BX,[BP + 0x8]
  018e:0129  PUSH ES
  018e:012a  PUSH BX
  018e:012b  MOV AL,0x3
  018e:012d  PUSH AX
  018e:012e  CALL 0x018e:007c
  018e:0131  LES BX,[BP + 0xc]
  018e:0134  PUSH ES
  018e:0135  PUSH BX
  018e:0136  LES BX,[BP + 0x8]
  018e:0139  PUSH ES
  018e:013a  PUSH BX
  018e:013b  MOV AL,0x7
  018e:013d  PUSH AX
  018e:013e  CALL 0x018e:007c
  018e:0141  LES BX,[BP + 0xc]
  018e:0144  PUSH ES
  018e:0145  PUSH BX
  018e:0146  LES BX,[BP + 0x8]
  018e:0149  PUSH ES
  018e:014a  PUSH BX
  018e:014b  MOV AL,0x2
  018e:014d  PUSH AX
  018e:014e  CALL 0x018e:007c
  018e:0151  LES BX,[BP + 0xc]
  018e:0154  PUSH ES
  018e:0155  PUSH BX
  018e:0156  LES BX,[BP + 0x8]
  018e:0159  PUSH ES
  018e:015a  PUSH BX
  018e:015b  MOV AL,0x8
  018e:015d  PUSH AX
  018e:015e  CALL 0x018e:007c
  018e:0161  POP BP
  018e:0162  POP DS
  018e:0163  RETF 0x8
