
DEMENI_20_APR_84_0002:
  005b:0002  PUSH DS
  005b:0003  MOV DS,word ptr CS:[0x0]
  005b:0008  PUSH BP
  005b:0009  MOV BP,SP
  005b:000b  SUB SP,0xe
  005b:000e  LES BX,[BP + 0xe]
  005b:0011  LES AX,ES:[BX + 0x2]
  005b:0015  MOV word ptr [BP + -0x4],AX
  005b:0018  MOV word ptr [BP + -0x2],ES
  005b:001b  LES BX,[BP + 0xe]
  005b:001e  LES BX,ES:[BX + 0xe9]
  005b:0023  MOV word ptr [BP + -0x8],BX
  005b:0026  MOV word ptr [BP + -0x6],ES
  005b:0029  MOV AX,0x0
  005b:002c  MOV DX,AX
  005b:002e  MOV word ptr ES:[BX],AX
  005b:0031  MOV word ptr ES:[BX + 0x2],DX
  005b:0035  MOV byte ptr ES:[BX + 0x17],0x0
  005b:003a  MOV AX,word ptr [BP + 0xc]
  005b:003d  OR AX,word ptr [BP + 0xa]
  005b:0040  JZ 0x005b:0048
  005b:0042  CMP word ptr [BP + 0x8],0x0
  005b:0046  JNZ 0x005b:0050
  005b:0048  LES BX,[BP + -0x8]
  005b:004b  MOV byte ptr ES:[BX + 0x18],0xff
  005b:0050  LES BX,[BP + 0xe]
  005b:0053  PUSH ES
  005b:0054  PUSH BX
  005b:0055  MOV AX,0x9
  005b:0058  PUSH DS
  005b:0059  PUSH AX
  005b:005a  MOV AL,0x42
  005b:005c  PUSH AX
  005b:005d  LES BX,[BP + -0x8]
  005b:0060  LEA AX,[BX + 0x4]
  005b:0063  PUSH ES
  005b:0064  PUSH AX
  005b:0065  CALLF 0x0019:0239
  005b:006a  MOV word ptr [BP + -0xc],AX
  005b:006d  CMP AX,-0x1
  005b:0070  JLE 0x005b:008f
  005b:0072  LES BX,[BP + 0xe]
  005b:0075  PUSH ES
  005b:0076  PUSH BX
  005b:0077  MOV AX,0x18
  005b:007a  PUSH DS
  005b:007b  PUSH AX
  005b:007c  MOV AL,0x42
  005b:007e  PUSH AX
  005b:007f  LEA AX,[BP + -0xd]
  005b:0082  PUSH SS
  005b:0083  PUSH AX
  005b:0084  CALLF 0x0019:0239
  005b:0089  MOV word ptr [BP + -0xc],AX
  005b:008c  CMP AX,-0x1
  005b:008f  JLE 0x005b:00f5
  005b:0091  LES BX,[BP + -0x8]
  005b:0094  PUSH ES
  005b:0095  PUSH BX
  005b:0096  LES BX,[BP + -0x4]
  005b:0099  LES BX,ES:[BX + 0x66]
  005b:009d  PUSH ES
  005b:009e  PUSH BX
  005b:009f  MOV AX,0x0
  005b:00a2  PUSH AX
  005b:00a3  LES BX,[BP + 0xa]
  005b:00a6  PUSH ES
  005b:00a7  PUSH BX
  005b:00a8  PUSH word ptr [BP + 0x8]
  005b:00ab  PUSH word ptr [BP + -0xd]
  005b:00ae  CALLF 0x00e6:0002
  005b:00b3  MOV word ptr [BP + -0xc],AX
  005b:00b6  CMP AX,-0x1
  005b:00b9  JG 0x005b:00c0
  005b:00bb  MOV AX,0xfe0b
  005b:00be  JMP 0x005b:00f5
  005b:00c0  LES BX,[BP + 0xe]
  005b:00c3  PUSH ES
  005b:00c4  PUSH BX
  005b:00c5  CALL 0x005b:00fc
  005b:00c8  MOV word ptr [BP + -0xc],AX
  005b:00cb  CMP AX,-0x1
  005b:00ce  JLE 0x005b:00e0
  005b:00d0  LES BX,[BP + 0xe]
  005b:00d3  PUSH ES
  005b:00d4  PUSH BX
  005b:00d5  CALL 0x005b:0282
  005b:00d8  MOV word ptr [BP + -0xc],AX
  005b:00db  CMP AX,-0x1
  005b:00de  JG 0x005b:00f2
  005b:00e0  LES BX,[BP + 0xe]
  005b:00e3  PUSH ES
  005b:00e4  PUSH BX
  005b:00e5  CALLF 0x005b:02c3
  005b:00ea  MOV word ptr [BP + -0xa],AX
  005b:00ed  MOV AX,word ptr [BP + -0xc]
  005b:00f0  JMP 0x005b:00f5
  005b:00f2  MOV AX,0x2
  005b:00f5  MOV SP,BP
  005b:00f7  POP BP
  005b:00f8  POP DS
  005b:00f9  RETF 0xa

FUN_005b_00fc:
  005b:00fc  PUSH BP
  005b:00fd  MOV BP,SP
  005b:00ff  SUB SP,0x1a
  005b:0102  LES BX,[BP + 0x4]
  005b:0105  LES AX,ES:[BX + 0xe9]
  005b:010a  MOV word ptr [BP + -0x4],AX
  005b:010d  MOV word ptr [BP + -0x2],ES
  005b:0110  LES BX,[BP + 0x4]
  005b:0113  LES AX,ES:[BX + 0x2]
  005b:0117  MOV word ptr [BP + -0x14],AX
  005b:011a  MOV word ptr [BP + -0x12],ES
  005b:011d  LES BX,[BP + -0x4]
  005b:0120  LES BX,ES:[BX]
  005b:0123  PUSH ES
  005b:0124  PUSH BX
  005b:0125  MOV AX,0x6
  005b:0128  PUSH AX
  005b:0129  MOV AL,0xff
  005b:012b  PUSH AX
  005b:012c  CALLF 0x00e4:1432
  005b:0131  MOV word ptr [BP + -0x16],AX
  005b:0134  CMP AX,-0x1
  005b:0137  JLE 0x005b:0153
  005b:0139  LES BX,[BP + -0x4]
  005b:013c  LES BX,ES:[BX]
  005b:013f  PUSH ES
  005b:0140  PUSH BX
  005b:0141  MOV AX,0x2
  005b:0144  PUSH AX
  005b:0145  MOV AL,0x1
  005b:0147  PUSH AX
  005b:0148  CALLF 0x00e4:1432
  005b:014d  MOV word ptr [BP + -0x16],AX
  005b:0150  CMP AX,-0x1
  005b:0153  JLE 0x005b:01cb
  005b:0155  LES BX,[BP + 0x4]
  005b:0158  PUSH ES
  005b:0159  PUSH BX
  005b:015a  MOV AX,0x27
  005b:015d  PUSH DS
  005b:015e  PUSH AX
  005b:015f  MOV AL,0x42
  005b:0161  PUSH AX
  005b:0162  LEA AX,[BP + -0x18]
  005b:0165  PUSH SS
  005b:0166  PUSH AX
  005b:0167  CALLF 0x0019:0239
  005b:016c  MOV word ptr [BP + -0x16],AX
  005b:016f  CMP AX,-0x1
  005b:0172  JLE 0x005b:01ce
  005b:0174  LES BX,[BP + -0x4]
  005b:0177  LES BX,ES:[BX]
  005b:017a  PUSH ES
  005b:017b  PUSH BX
  005b:017c  MOV AX,0x3
  005b:017f  PUSH AX
  005b:0180  PUSH word ptr [BP + -0x18]
  005b:0183  CALLF 0x00e4:1432
  005b:0188  MOV word ptr [BP + -0x16],AX
  005b:018b  CMP AX,-0x1
  005b:018e  JLE 0x005b:01cb
  005b:0190  LES BX,[BP + 0x4]
  005b:0193  PUSH ES
  005b:0194  PUSH BX
  005b:0195  MOV AX,0x36
  005b:0198  PUSH DS
  005b:0199  PUSH AX
  005b:019a  MOV AL,0x42
  005b:019c  PUSH AX
  005b:019d  LEA AX,[BP + -0x17]
  005b:01a0  PUSH SS
  005b:01a1  PUSH AX
  005b:01a2  CALLF 0x0019:0239
  005b:01a7  MOV word ptr [BP + -0x16],AX
  005b:01aa  CMP AX,-0x1
  005b:01ad  JLE 0x005b:01ce
  005b:01af  LES BX,[BP + -0x4]
  005b:01b2  LES BX,ES:[BX]
  005b:01b5  PUSH ES
  005b:01b6  PUSH BX
  005b:01b7  MOV AX,0x0
  005b:01ba  PUSH AX
  005b:01bb  PUSH word ptr [BP + -0x17]
  005b:01be  CALLF 0x00e4:1432
  005b:01c3  MOV word ptr [BP + -0x16],AX
  005b:01c6  CMP AX,-0x1
  005b:01c9  JG 0x005b:01d1
  005b:01cb  MOV AX,0xfdfe
  005b:01ce  JMP 0x005b:027c
  005b:01d1  LES BX,[BP + 0x4]
  005b:01d4  PUSH ES
  005b:01d5  PUSH BX
  005b:01d6  MOV AX,0x45
  005b:01d9  PUSH DS
  005b:01da  PUSH AX
  005b:01db  MOV AL,0x44
  005b:01dd  PUSH AX
  005b:01de  LEA AX,[BP + -0xc]
  005b:01e1  PUSH SS
  005b:01e2  PUSH AX
  005b:01e3  CALLF 0x0019:0239
  005b:01e8  MOV word ptr [BP + -0x16],AX
  005b:01eb  CMP AX,-0x1
  005b:01ee  JLE 0x005b:01ce
  005b:01f0  MOV AX,word ptr [BP + -0xc]
  005b:01f3  MOV DX,word ptr [BP + -0xa]
  005b:01f6  LES BX,[BP + -0x4]
  005b:01f9  MOV word ptr ES:[BX + 0x13],AX
  005b:01fd  MOV word ptr ES:[BX + 0x15],DX
  005b:0201  OR DX,AX
  005b:0203  JZ 0x005b:0279
  005b:0205  LES BX,[BP + 0x4]
  005b:0208  LES AX,ES:[BX + 0x16]
  005b:020c  MOV word ptr [BP + -0x8],AX
  005b:020f  MOV word ptr [BP + -0x6],ES
  005b:0212  LEA AX,[BP + -0xc]
  005b:0215  MOV word ptr [BP + -0x10],AX
  005b:0218  MOV word ptr [BP + -0xe],SS
  005b:021b  MOV byte ptr [BP + -0x19],0x0
  005b:021f  MOV AL,byte ptr [BP + -0x19]
  005b:0222  MOV AH,0x0
  005b:0224  MOV CX,0x3
  005b:0227  CMP AX,CX
  005b:0229  JA 0x005b:0250
  005b:022b  LES BX,[BP + -0x10]
  005b:022e  MOV SI,AX
  005b:0230  MOV AL,byte ptr ES:[BX + SI]
  005b:0233  MOV byte ptr [BP + -0x1a],AL
  005b:0236  OR AL,AL
  005b:0238  JZ 0x005b:024b
  005b:023a  MUL CL
  005b:023c  MOV SI,AX
  005b:023e  LES BX,[BP + -0x8]
  005b:0241  MOV byte ptr ES:[BX + SI + 0x1],0x81
  005b:0246  MOV byte ptr ES:[BX + SI + 0x2],0x1
  005b:024b  INC byte ptr [BP + -0x19]
  005b:024e  JNZ 0x005b:021f
  005b:0250  LES BX,[BP + -0x4]
  005b:0253  LES BX,ES:[BX]
  005b:0256  PUSH ES
  005b:0257  PUSH BX
  005b:0258  MOV AL,0x3
  005b:025a  PUSH AX
  005b:025b  MOV AX,0x4
  005b:025e  PUSH AX
  005b:025f  LEA AX,[BP + -0xc]
  005b:0262  PUSH SS
  005b:0263  PUSH AX
  005b:0264  MOV AL,0xff
  005b:0266  PUSH AX
  005b:0267  CALLF 0x00e4:1361
  005b:026c  MOV word ptr [BP + -0x16],AX
  005b:026f  CMP AX,-0x1
  005b:0272  JG 0x005b:0279
  005b:0274  MOV AX,0xfdfc
  005b:0277  JMP 0x005b:027c
  005b:0279  MOV AX,0x2
  005b:027c  MOV SP,BP
  005b:027e  POP BP
  005b:027f  RET 0x4

FUN_005b_0282:
  005b:0282  PUSH BP
  005b:0283  MOV BP,SP
  005b:0285  SUB SP,0x6
  005b:0288  LES BX,[BP + 0x4]
  005b:028b  LES BX,ES:[BX + 0xe9]
  005b:0290  MOV word ptr [BP + -0x4],BX
  005b:0293  MOV word ptr [BP + -0x2],ES
  005b:0296  LES BX,ES:[BX]
  005b:0299  PUSH ES
  005b:029a  PUSH BX
  005b:029b  MOV AX,0x0
  005b:029e  PUSH DS
  005b:029f  PUSH AX
  005b:02a0  MOV AL,0x1
  005b:02a2  PUSH AX
  005b:02a3  MOV AX,0x54
  005b:02a6  PUSH DS
  005b:02a7  PUSH AX
  005b:02a8  CALLF 0x00e4:165c
  005b:02ad  MOV word ptr [BP + -0x6],AX
  005b:02b0  CMP AX,-0x1
  005b:02b3  JG 0x005b:02ba
  005b:02b5  MOV AX,0xfdcc
  005b:02b8  JMP 0x005b:02bd
  005b:02ba  MOV AX,0x2
  005b:02bd  MOV SP,BP
  005b:02bf  POP BP
  005b:02c0  RET 0x4

DEMENI_20_APR_84_02c3:
  005b:02c3  PUSH DS
  005b:02c4  MOV DS,word ptr CS:[0x0]
  005b:02c9  PUSH BP
  005b:02ca  MOV BP,SP
  005b:02cc  SUB SP,0x6
  005b:02cf  LES BX,[BP + 0x8]
  005b:02d2  LES BX,ES:[BX + 0xe9]
  005b:02d7  MOV word ptr [BP + -0x4],BX
  005b:02da  MOV word ptr [BP + -0x2],ES
  005b:02dd  MOV AX,word ptr ES:[BX + 0x2]
  005b:02e1  OR AX,word ptr ES:[BX]
  005b:02e4  JZ 0x005b:030f
  005b:02e6  LES BX,[BP + -0x4]
  005b:02e9  LES BX,ES:[BX]
  005b:02ec  PUSH ES
  005b:02ed  PUSH BX
  005b:02ee  CALLF 0x00e6:005d
  005b:02f3  MOV word ptr [BP + -0x6],AX
  005b:02f6  CMP AX,-0x1
  005b:02f9  JG 0x005b:0300
  005b:02fb  MOV AX,0xfe0a
  005b:02fe  JMP 0x005b:0312
  005b:0300  MOV AX,0x0
  005b:0303  MOV DX,AX
  005b:0305  LES BX,[BP + -0x4]
  005b:0308  MOV word ptr ES:[BX],AX
  005b:030b  MOV word ptr ES:[BX + 0x2],DX
  005b:030f  MOV AX,0x2
  005b:0312  MOV SP,BP
  005b:0314  POP BP
  005b:0315  POP DS
  005b:0316  RETF 0x4
