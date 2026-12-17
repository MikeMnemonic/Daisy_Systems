
FUN_018a_0002:
  018a:0002  PUSH BP
  018a:0003  MOV BP,SP
  018a:0005  PUSH CX
  018a:0006  MOV word ptr [BP + -0x2],0x0
  018a:000b  MOV AX,word ptr [BP + -0x2]
  018a:000e  CMP AX,0x1d
  018a:0011  JA 0x018a:0021
  018a:0013  MOV SI,AX
  018a:0015  LES BX,[BP + 0x4]
  018a:0018  MOV byte ptr ES:[BX + SI],0x20
  018a:001c  INC word ptr [BP + -0x2]
  018a:001f  JNZ 0x018a:000b
  018a:0021  MOV SP,BP
  018a:0023  POP BP
  018a:0024  RET 0x4

DEHK11_26_JUN_84_0027:
  018a:0027  PUSH DS
  018a:0028  MOV DS,word ptr CS:[0x0]
  018a:002d  PUSH BP
  018a:002e  MOV BP,SP
  018a:0030  SUB SP,0x8
  018a:0033  LES BX,[BP + 0x8]
  018a:0036  LES AX,ES:[BX + 0x1]
  018a:003a  MOV word ptr [BP + -0x8],AX
  018a:003d  MOV word ptr [BP + -0x6],ES
  018a:0040  LES BX,[BP + 0x8]
  018a:0043  MOV AL,byte ptr ES:[BX]
  018a:0046  MOV AH,0x0
  018a:0048  MOV word ptr [BP + -0x2],AX
  018a:004b  MOV word ptr [BP + -0x4],0x0
  018a:0050  MOV AX,word ptr [BP + -0x4]
  018a:0053  CMP AX,0xd
  018a:0056  JA 0x018a:0063
  018a:0058  MOV BX,AX
  018a:005a  MOV byte ptr [BX + 0x1e],0x20
  018a:005e  INC word ptr [BP + -0x4]
  018a:0061  JNZ 0x018a:0050
  018a:0063  MOV AX,0xe
  018a:0066  CMP word ptr [BP + -0x2],AX
  018a:0069  JBE 0x018a:006e
  018a:006b  MOV word ptr [BP + -0x2],AX
  018a:006e  CMP word ptr [BP + -0x2],0x0
  018a:0072  JZ 0x018a:0094
  018a:0074  MOV word ptr [BP + -0x4],0x0
  018a:0079  MOV AX,word ptr [BP + -0x2]
  018a:007c  DEC AX
  018a:007d  MOV CX,word ptr [BP + -0x4]
  018a:0080  CMP AX,CX
  018a:0082  JC 0x018a:0094
  018a:0084  LES BX,[BP + -0x8]
  018a:0087  MOV SI,CX
  018a:0089  MOV AL,byte ptr ES:[BX + SI]
  018a:008c  MOV byte ptr [SI + 0x1e],AL
  018a:008f  INC word ptr [BP + -0x4]
  018a:0092  JNZ 0x018a:0079
  018a:0094  MOV AX,0x1e
  018a:0097  PUSH DS
  018a:0098  PUSH AX
  018a:0099  MOV AX,0x1e
  018a:009c  PUSH AX
  018a:009d  CALLF 0x01e4:0274
  018a:00a2  MOV SP,BP
  018a:00a4  POP BP
  018a:00a5  POP DS
  018a:00a6  RETF 0x4

DEHK11_26_JUN_84_00a9:
  018a:00a9  PUSH DS
  018a:00aa  MOV DS,word ptr CS:[0x0]
  018a:00af  PUSH BP
  018a:00b0  MOV BP,SP
  018a:00b2  SUB SP,0x8
  018a:00b5  LES BX,[BP + 0x8]
  018a:00b8  LES AX,ES:[BX + 0x1]
  018a:00bc  MOV word ptr [BP + -0x8],AX
  018a:00bf  MOV word ptr [BP + -0x6],ES
  018a:00c2  LES BX,[BP + 0x8]
  018a:00c5  MOV AL,byte ptr ES:[BX]
  018a:00c8  MOV AH,0x0
  018a:00ca  MOV word ptr [BP + -0x2],AX
  018a:00cd  MOV word ptr [BP + -0x4],0xe
  018a:00d2  MOV AX,word ptr [BP + -0x4]
  018a:00d5  CMP AX,0x1d
  018a:00d8  JA 0x018a:00e5
  018a:00da  MOV BX,AX
  018a:00dc  MOV byte ptr [BX + 0x1e],0x20
  018a:00e0  INC word ptr [BP + -0x4]
  018a:00e3  JNZ 0x018a:00d2
  018a:00e5  MOV AX,0x10
  018a:00e8  CMP word ptr [BP + -0x2],AX
  018a:00eb  JBE 0x018a:00f0
  018a:00ed  MOV word ptr [BP + -0x2],AX
  018a:00f0  CMP word ptr [BP + -0x2],0x0
  018a:00f4  JZ 0x018a:0116
  018a:00f6  MOV word ptr [BP + -0x4],0x0
  018a:00fb  MOV AX,word ptr [BP + -0x2]
  018a:00fe  DEC AX
  018a:00ff  MOV CX,word ptr [BP + -0x4]
  018a:0102  CMP AX,CX
  018a:0104  JC 0x018a:0116
  018a:0106  LES BX,[BP + -0x8]
  018a:0109  MOV SI,CX
  018a:010b  MOV AL,byte ptr ES:[BX + SI]
  018a:010e  MOV byte ptr [SI + 0x2c],AL
  018a:0111  INC word ptr [BP + -0x4]
  018a:0114  JNZ 0x018a:00fb
  018a:0116  MOV AX,0x1e
  018a:0119  PUSH DS
  018a:011a  PUSH AX
  018a:011b  MOV AX,0x1e
  018a:011e  PUSH AX
  018a:011f  CALLF 0x01e4:0274
  018a:0124  MOV SP,BP
  018a:0126  POP BP
  018a:0127  POP DS
  018a:0128  RETF 0x4

DEHK11_26_JUN_84_012b:
  018a:012b  PUSH DS
  018a:012c  MOV DS,word ptr CS:[0x0]
  018a:0131  PUSH BP
  018a:0132  MOV BP,SP
  018a:0134  SUB SP,0x8
  018a:0137  LES BX,[BP + 0x8]
  018a:013a  LES AX,ES:[BX + 0x1]
  018a:013e  MOV word ptr [BP + -0x8],AX
  018a:0141  MOV word ptr [BP + -0x6],ES
  018a:0144  LES BX,[BP + 0x8]
  018a:0147  MOV AL,byte ptr ES:[BX]
  018a:014a  MOV AH,0x0
  018a:014c  MOV word ptr [BP + -0x2],AX
  018a:014f  MOV CX,0x1e
  018a:0152  CMP AX,CX
  018a:0154  JBE 0x018a:0159
  018a:0156  MOV word ptr [BP + -0x2],CX
  018a:0159  MOV AX,0x1e
  018a:015c  PUSH DS
  018a:015d  PUSH AX
  018a:015e  CALL 0x018a:0002
  018a:0161  CMP word ptr [BP + -0x2],0x0
  018a:0165  JZ 0x018a:0187
  018a:0167  MOV word ptr [BP + -0x4],0x0
  018a:016c  MOV AX,word ptr [BP + -0x2]
  018a:016f  DEC AX
  018a:0170  MOV CX,word ptr [BP + -0x4]
  018a:0173  CMP AX,CX
  018a:0175  JC 0x018a:0187
  018a:0177  LES BX,[BP + -0x8]
  018a:017a  MOV SI,CX
  018a:017c  MOV AL,byte ptr ES:[BX + SI]
  018a:017f  MOV byte ptr [SI + 0x1e],AL
  018a:0182  INC word ptr [BP + -0x4]
  018a:0185  JNZ 0x018a:016c
  018a:0187  MOV AX,0x1e
  018a:018a  PUSH DS
  018a:018b  PUSH AX
  018a:018c  MOV AX,0x1e
  018a:018f  PUSH AX
  018a:0190  CALLF 0x01e4:0274
  018a:0195  MOV SP,BP
  018a:0197  POP BP
  018a:0198  POP DS
  018a:0199  RETF 0x8

DEHK11_26_JUN_84_019c:
  018a:019c  PUSH DS
  018a:019d  MOV DS,word ptr CS:[0x0]
  018a:01a2  PUSH BP
  018a:01a3  MOV BP,SP
  018a:01a5  SUB SP,0x8
  018a:01a8  LES BX,[BP + 0xc]
  018a:01ab  PUSH ES
  018a:01ac  PUSH BX
  018a:01ad  LES BX,[BP + 0x8]
  018a:01b0  PUSH ES
  018a:01b1  PUSH BX
  018a:01b2  CALLF 0x018a:012b
  018a:01b7  MOV AX,0x0
  018a:01ba  PUSH DS
  018a:01bb  PUSH AX
  018a:01bc  CALL 0x018a:0002
  018a:01bf  LES BX,[BP + 0x8]
  018a:01c2  LES AX,ES:[BX + 0x1]
  018a:01c6  MOV word ptr [BP + -0x8],AX
  018a:01c9  MOV word ptr [BP + -0x6],ES
  018a:01cc  LES BX,[BP + 0x8]
  018a:01cf  MOV AL,byte ptr ES:[BX]
  018a:01d2  MOV AH,0x0
  018a:01d4  MOV word ptr [BP + -0x2],AX
  018a:01d7  OR AX,AX
  018a:01d9  JZ 0x018a:01fb
  018a:01db  MOV word ptr [BP + -0x4],0x0
  018a:01e0  MOV AX,word ptr [BP + -0x2]
  018a:01e3  DEC AX
  018a:01e4  MOV CX,word ptr [BP + -0x4]
  018a:01e7  CMP AX,CX
  018a:01e9  JC 0x018a:01fb
  018a:01eb  LES BX,[BP + -0x8]
  018a:01ee  MOV SI,CX
  018a:01f0  MOV AL,byte ptr ES:[BX + SI]
  018a:01f3  MOV byte ptr [SI + 0x0],AL
  018a:01f6  INC word ptr [BP + -0x4]
  018a:01f9  JNZ 0x018a:01e0
  018a:01fb  MOV SP,BP
  018a:01fd  POP BP
  018a:01fe  POP DS
  018a:01ff  RETF 0x8

DEHK11_26_JUN_84_0202:
  018a:0202  PUSH DS
  018a:0203  MOV DS,word ptr CS:[0x0]
  018a:0208  PUSH BP
  018a:0209  MOV BP,SP
  018a:020b  MOV AX,0x3c
  018a:020e  PUSH DS
  018a:020f  PUSH AX
  018a:0210  CALLF 0x018a:0027
  018a:0215  POP BP
  018a:0216  POP DS
  018a:0217  RETF 0x8

DEHK11_26_JUN_84_021a:
  018a:021a  PUSH DS
  018a:021b  MOV DS,word ptr CS:[0x0]
  018a:0220  PUSH BP
  018a:0221  MOV BP,SP
  018a:0223  LES BX,[BP + 0x8]
  018a:0226  PUSH ES
  018a:0227  PUSH BX
  018a:0228  CALLF 0x018a:0027
  018a:022d  POP BP
  018a:022e  POP DS
  018a:022f  RETF 0x8

DEHK11_26_JUN_84_0232:
  018a:0232  PUSH DS
  018a:0233  MOV DS,word ptr CS:[0x0]
  018a:0238  PUSH BP
  018a:0239  MOV BP,SP
  018a:023b  SUB SP,0x18
  018a:023e  MOV word ptr [BP + -0x2],0x10
  018a:0243  LES BX,[BP + 0xc]
  018a:0246  PUSH ES
  018a:0247  PUSH BX
  018a:0248  LES BX,[BP + 0x8]
  018a:024b  PUSH ES
  018a:024c  PUSH BX
  018a:024d  LEA AX,[BP + -0x12]
  018a:0250  PUSH SS
  018a:0251  PUSH AX
  018a:0252  LEA AX,[BP + -0x2]
  018a:0255  PUSH SS
  018a:0256  PUSH AX
  018a:0257  LEA AX,[BP + -0x18]
  018a:025a  PUSH SS
  018a:025b  PUSH AX
  018a:025c  CALLF 0x0120:0002
  018a:0261  MOV AL,byte ptr [BP + -0x2]
  018a:0264  MOV byte ptr [BP + -0x17],AL
  018a:0267  LEA AX,[BP + -0x12]
  018a:026a  MOV word ptr [BP + -0x16],AX
  018a:026d  MOV word ptr [BP + -0x14],SS
  018a:0270  LES BX,[BP + 0xc]
  018a:0273  PUSH ES
  018a:0274  PUSH BX
  018a:0275  LEA AX,[BP + -0x17]
  018a:0278  PUSH SS
  018a:0279  PUSH AX
  018a:027a  CALLF 0x018a:021a
  018a:027f  MOV SP,BP
  018a:0281  POP BP
  018a:0282  POP DS
  018a:0283  RETF 0x8

DEHK11_26_JUN_84_0286:
  018a:0286  PUSH DS
  018a:0287  MOV DS,word ptr CS:[0x0]
  018a:028c  PUSH BP
  018a:028d  MOV BP,SP
  018a:028f  LES BX,[BP + 0xc]
  018a:0292  PUSH ES
  018a:0293  PUSH BX
  018a:0294  LES BX,[BP + 0x8]
  018a:0297  PUSH ES
  018a:0298  PUSH BX
  018a:0299  CALLF 0x018a:0202
  018a:029e  POP BP
  018a:029f  POP DS
  018a:02a0  RETF 0x8

DEHK11_26_JUN_84_02a3:
  018a:02a3  PUSH DS
  018a:02a4  MOV DS,word ptr CS:[0x0]
  018a:02a9  PUSH BP
  018a:02aa  MOV BP,SP
  018a:02ac  LES BX,[BP + 0x8]
  018a:02af  PUSH ES
  018a:02b0  PUSH BX
  018a:02b1  CALLF 0x018a:00a9
  018a:02b6  POP BP
  018a:02b7  POP DS
  018a:02b8  RETF 0x8
