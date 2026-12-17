
FUN_01e8_0002:
  01e8:0002  PUSH BP
  01e8:0003  MOV BP,SP
  01e8:0005  MOV AL,0x0
  01e8:0007  MOV [0x14],AL
  01e8:000a  MOV AH,0x0
  01e8:000c  MOV [0x0],AX
  01e8:000f  MOV AX,word ptr [BP + 0x4]
  01e8:0012  DEC AX
  01e8:0013  MOV CX,word ptr [0x0]
  01e8:0017  CMP AX,CX
  01e8:0019  JC 0x01e8:0059
  01e8:001b  LES BX,[BP + 0xa]
  01e8:001e  MOV SI,CX
  01e8:0020  MOV AL,byte ptr ES:[BX + SI]
  01e8:0023  LES BX,[BP + 0x6]
  01e8:0026  ADD AL,byte ptr ES:[BX + SI]
  01e8:0029  ADD AL,byte ptr [0x14]
  01e8:002d  MOV [0x15],AL
  01e8:0030  MOV CL,0xa
  01e8:0032  CMP AL,CL
  01e8:0034  JC 0x01e8:0041
  01e8:0036  SUB byte ptr [0x15],CL
  01e8:003a  MOV byte ptr [0x14],0x1
  01e8:003f  JMP 0x01e8:0046
  01e8:0041  MOV byte ptr [0x14],0x0
  01e8:0046  MOV AL,[0x15]
  01e8:0049  LES BX,[BP + 0x6]
  01e8:004c  MOV SI,word ptr [0x0]
  01e8:0050  MOV byte ptr ES:[BX + SI],AL
  01e8:0053  INC word ptr [0x0]
  01e8:0057  JNZ 0x01e8:000f
  01e8:0059  POP BP
  01e8:005a  RET 0xa

FUN_01e8_005d:
  01e8:005d  PUSH BP
  01e8:005e  MOV BP,SP
  01e8:0060  MOV byte ptr [0x20],0x0
  01e8:0065  MOV AL,[0x20]
  01e8:0068  CMP AL,0x5
  01e8:006a  JNC 0x01e8:00a7
  01e8:006c  MOV AX,word ptr [BP + 0xa]
  01e8:006f  MOV CX,0xa
  01e8:0072  XOR DX,DX
  01e8:0074  PUSH AX
  01e8:0075  DIV CX
  01e8:0077  MOV AL,[0x20]
  01e8:007a  MOV AH,0x0
  01e8:007c  MOV SI,AX
  01e8:007e  LES BX,[BP + 0x4]
  01e8:0081  MOV byte ptr ES:[BX + SI],DL
  01e8:0084  MOV AX,word ptr [BP + 0x8]
  01e8:0087  XOR DX,DX
  01e8:0089  PUSH AX
  01e8:008a  DIV CX
  01e8:008c  MOV byte ptr [SI + 0x16],DL
  01e8:008f  POP DI
  01e8:0090  POP AX
  01e8:0091  XOR DX,DX
  01e8:0093  DIV CX
  01e8:0095  MOV word ptr [BP + 0xa],AX
  01e8:0098  MOV AX,DI
  01e8:009a  XOR DX,DX
  01e8:009c  DIV CX
  01e8:009e  MOV word ptr [BP + 0x8],AX
  01e8:00a1  INC byte ptr [0x20]
  01e8:00a5  JMP 0x01e8:0065
  01e8:00a7  MOV byte ptr [0x20],0x5
  01e8:00ac  MOV AL,[0x20]
  01e8:00af  CMP AL,0x9
  01e8:00b1  JA 0x01e8:00c8
  01e8:00b3  MOV AH,0x0
  01e8:00b5  MOV SI,AX
  01e8:00b7  MOV AL,0x0
  01e8:00b9  LES BX,[BP + 0x4]
  01e8:00bc  MOV byte ptr ES:[BX + SI],AL
  01e8:00bf  MOV byte ptr [SI + 0x16],AL
  01e8:00c2  INC byte ptr [0x20]
  01e8:00c6  JNZ 0x01e8:00ac
  01e8:00c8  MOV byte ptr [0x20],0x1
  01e8:00cd  CMP byte ptr [0x20],0x10
  01e8:00d2  JA 0x01e8:00e8
  01e8:00d4  LES AX,[BP + 0x4]
  01e8:00d7  PUSH ES
  01e8:00d8  PUSH AX
  01e8:00d9  PUSH ES
  01e8:00da  PUSH AX
  01e8:00db  MOV AX,0xa
  01e8:00de  PUSH AX
  01e8:00df  CALL 0x01e8:0002
  01e8:00e2  INC byte ptr [0x20]
  01e8:00e6  JNZ 0x01e8:00cd
  01e8:00e8  MOV AX,0x16
  01e8:00eb  PUSH DS
  01e8:00ec  PUSH AX
  01e8:00ed  LES BX,[BP + 0x4]
  01e8:00f0  PUSH ES
  01e8:00f1  PUSH BX
  01e8:00f2  MOV AX,0xa
  01e8:00f5  PUSH AX
  01e8:00f6  CALL 0x01e8:0002
  01e8:00f9  MOV byte ptr [0x20],0x0
  01e8:00fe  MOV AL,[0x20]
  01e8:0101  CMP AL,0x4
  01e8:0103  JA 0x01e8:012a
  01e8:0105  MOV CL,0x9
  01e8:0107  SUB CL,AL
  01e8:0109  MOV CH,0x0
  01e8:010b  LES BX,[BP + 0x4]
  01e8:010e  MOV SI,CX
  01e8:0110  MOV DL,byte ptr ES:[BX + SI]
  01e8:0113  MOV byte ptr [0x21],DL
  01e8:0117  MOV AH,0x0
  01e8:0119  MOV DI,AX
  01e8:011b  MOV AL,byte ptr ES:[BX + DI]
  01e8:011e  MOV byte ptr ES:[BX + SI],AL
  01e8:0121  MOV byte ptr ES:[BX + DI],DL
  01e8:0124  INC byte ptr [0x20]
  01e8:0128  JNZ 0x01e8:00fe
  01e8:012a  MOV byte ptr [0x20],0x0
  01e8:012f  MOV AL,[0x20]
  01e8:0132  CMP AL,0x9
  01e8:0134  JA 0x01e8:0147
  01e8:0136  MOV AH,0x0
  01e8:0138  MOV SI,AX
  01e8:013a  LES BX,[BP + 0x4]
  01e8:013d  ADD byte ptr ES:[BX + SI],0x30
  01e8:0141  INC byte ptr [0x20]
  01e8:0145  JNZ 0x01e8:012f
  01e8:0147  POP BP
  01e8:0148  RET 0x8

FUN_01e8_014b:
  01e8:014b  PUSH BP
  01e8:014c  MOV BP,SP
  01e8:014e  LES BX,[BP + 0x4]
  01e8:0151  MOV byte ptr ES:[BX],0x0
  01e8:0155  MOV AL,byte ptr [BP + 0x8]
  01e8:0158  DEC AL
  01e8:015a  LES BX,[BP + 0x4]
  01e8:015d  MOV CL,byte ptr ES:[BX]
  01e8:0160  CMP AL,CL
  01e8:0162  JC 0x01e8:018a
  01e8:0164  MOV CH,0x0
  01e8:0166  MOV SI,CX
  01e8:0168  LES BX,[BP + 0xa]
  01e8:016b  CMP byte ptr ES:[BX + SI],0x30
  01e8:016f  JNZ 0x01e8:01a0
  01e8:0171  LES BX,[BP + 0x4]
  01e8:0174  MOV AL,byte ptr ES:[BX]
  01e8:0177  MOV AH,0x0
  01e8:0179  MOV SI,AX
  01e8:017b  LES BX,[BP + 0xa]
  01e8:017e  MOV byte ptr ES:[BX + SI],0x20
  01e8:0182  LES BX,[BP + 0x4]
  01e8:0185  INC byte ptr ES:[BX]
  01e8:0188  JNZ 0x01e8:0155
  01e8:018a  MOV AL,byte ptr [BP + 0x8]
  01e8:018d  DEC AL
  01e8:018f  MOV AH,0x0
  01e8:0191  LES BX,[BP + 0x4]
  01e8:0194  MOV byte ptr ES:[BX],AL
  01e8:0197  MOV SI,AX
  01e8:0199  LES BX,[BP + 0xa]
  01e8:019c  MOV byte ptr ES:[BX + SI],0x30
  01e8:01a0  POP BP
  01e8:01a1  RET 0xa

UTNTX2_01a4:
  01e8:01a4  PUSH DS
  01e8:01a5  MOV DS,word ptr CS:[0x0]
  01e8:01aa  PUSH BP
  01e8:01ab  MOV BP,SP
  01e8:01ad  PUSH word ptr [BP + 0x10]
  01e8:01b0  PUSH word ptr [BP + 0xe]
  01e8:01b3  LES BX,[BP + 0xa]
  01e8:01b6  PUSH ES
  01e8:01b7  PUSH BX
  01e8:01b8  CALL 0x01e8:005d
  01e8:01bb  MOV AL,0x2
  01e8:01bd  CMP byte ptr [BP + 0x8],AL
  01e8:01c0  JBE 0x01e8:01c5
  01e8:01c2  MOV byte ptr [BP + 0x8],AL
  01e8:01c5  MOV BL,byte ptr [BP + 0x8]
  01e8:01c8  MOV BH,0x0
  01e8:01ca  SHL BX,0x1
  01e8:01cc  JMP word ptr CS:[BX + 0x1d1]
  01e8:01d7  MOV AL,0xa
  01e8:01d9  JMP 0x01e8:0220
  01e8:01db  LES BX,[BP + 0xa]
  01e8:01de  PUSH ES
  01e8:01df  PUSH BX
  01e8:01e0  MOV AL,0xa
  01e8:01e2  PUSH AX
  01e8:01e3  MOV AX,0x22
  01e8:01e6  PUSH DS
  01e8:01e7  PUSH AX
  01e8:01e8  CALL 0x01e8:014b
  01e8:01eb  JMP 0x01e8:021a
  01e8:01ed  LES BX,[BP + 0xa]
  01e8:01f0  PUSH ES
  01e8:01f1  PUSH BX
  01e8:01f2  MOV AL,0xa
  01e8:01f4  PUSH AX
  01e8:01f5  MOV AX,0x22
  01e8:01f8  PUSH DS
  01e8:01f9  PUSH AX
  01e8:01fa  CALL 0x01e8:014b
  01e8:01fd  LES BX,[BP + 0xa]
  01e8:0200  MOV AL,[0x22]
  01e8:0203  MOV AH,0x0
  01e8:0205  MOV SI,AX
  01e8:0207  PUSH ES
  01e8:0208  LEA SI,[BX + SI]
  01e8:020a  MOV DI,BX
  01e8:020c  MOV CX,0xa
  01e8:020f  PUSH DS
  01e8:0210  PUSH ES
  01e8:0211  MOV ES,word ptr [BP + -0x2]
  01e8:0214  POP DS
  01e8:0215  CLD
  01e8:0216  MOVSB.REP ES:DI,SI
  01e8:0218  POP DS
  01e8:0219  POP CX
  01e8:021a  MOV AL,0xa
  01e8:021c  SUB AL,byte ptr [0x22]
  01e8:0220  POP BP
  01e8:0221  POP DS
  01e8:0222  RETF 0xa

UTNTX2_0246:
  01e8:0246  PUSH DS
  01e8:0247  MOV DS,word ptr CS:[0x0]
  01e8:024c  PUSH BP
  01e8:024d  MOV BP,SP
  01e8:024f  SUB SP,0x12
  01e8:0252  MOV word ptr [BP + -0x2],0xf
  01e8:0257  LES BX,[BP + 0xc]
  01e8:025a  MOV word ptr ES:[BX],0x0
  01e8:025f  MOV AX,word ptr [BP + 0x10]
  01e8:0262  CMP AX,0x9
  01e8:0265  JBE 0x01e8:028c
  01e8:0267  MOV CX,0xa
  01e8:026a  XOR DX,DX
  01e8:026c  DIV CX
  01e8:026e  ADD DX,0x30
  01e8:0271  MOV SI,word ptr [BP + -0x2]
  01e8:0274  MOV byte ptr [BP + SI + -0x12],DL
  01e8:0277  MOV AX,word ptr [BP + 0x10]
  01e8:027a  XOR DX,DX
  01e8:027c  DIV CX
  01e8:027e  MOV word ptr [BP + 0x10],AX
  01e8:0281  DEC word ptr [BP + -0x2]
  01e8:0284  LES BX,[BP + 0xc]
  01e8:0287  INC word ptr ES:[BX]
  01e8:028a  JMP 0x01e8:025f
  01e8:028c  MOV AX,word ptr [BP + 0x10]
  01e8:028f  ADD AX,0x30
  01e8:0292  MOV SI,word ptr [BP + -0x2]
  01e8:0295  MOV byte ptr [BP + SI + -0x12],AL
  01e8:0298  LES BX,[BP + 0xc]
  01e8:029b  MOV AX,word ptr ES:[BX]
  01e8:029e  INC AX
  01e8:029f  MOV word ptr ES:[BX],AX
  01e8:02a2  LEA SI,[BP + SI + -0x12]
  01e8:02a5  MOV CX,AX
  01e8:02a7  LES DI,[BP + 0x8]
  01e8:02aa  PUSH DS
  01e8:02ab  PUSH SS
  01e8:02ac  POP DS
  01e8:02ad  CLD
  01e8:02ae  MOVSB.REP ES:DI,SI
  01e8:02b0  POP DS
  01e8:02b1  MOV AX,0x2
  01e8:02b4  MOV SP,BP
  01e8:02b6  POP BP
  01e8:02b7  POP DS
  01e8:02b8  RETF 0xa

UTNTX2_02de:
  01e8:02de  PUSH DS
  01e8:02df  MOV DS,word ptr CS:[0x0]
  01e8:02e4  PUSH BP
  01e8:02e5  MOV BP,SP
  01e8:02e7  SUB SP,0xc
  01e8:02ea  LES BX,[BP + 0xc]
  01e8:02ed  MOV word ptr ES:[BX],0x1
  01e8:02f2  MOV AL,[0x24]
  01e8:02f5  MOV byte ptr [BP + -0xa],AL
  01e8:02f8  MOV byte ptr [BP + -0xc],0x0
  01e8:02fc  MOV AL,byte ptr [BP + -0xc]
  01e8:02ff  MOV CL,0x3
  01e8:0301  CMP AL,CL
  01e8:0303  JA 0x01e8:0331
  01e8:0305  SUB CL,AL
  01e8:0307  MOV CH,0x0
  01e8:0309  SHL CX,0x1
  01e8:030b  SHL CX,0x1
  01e8:030d  MOV AX,word ptr [BP + 0x10]
  01e8:0310  SHR AX,CL
  01e8:0312  AND AX,0xf
  01e8:0315  MOV byte ptr [BP + -0xb],AL
  01e8:0318  MOV AH,0x0
  01e8:031a  MOV BX,AX
  01e8:031c  MOV AL,byte ptr [BX + 0x24]
  01e8:0320  LES BX,[BP + 0xc]
  01e8:0323  MOV SI,word ptr ES:[BX]
  01e8:0326  MOV byte ptr [BP + SI + -0xa],AL
  01e8:0329  INC word ptr ES:[BX]
  01e8:032c  INC byte ptr [BP + -0xc]
  01e8:032f  JNZ 0x01e8:02fc
  01e8:0331  MOV word ptr [BP + -0x2],0x1
  01e8:0336  LES BX,[BP + 0xc]
  01e8:0339  MOV AX,word ptr [BP + -0x2]
  01e8:033c  CMP word ptr ES:[BX],AX
  01e8:033f  JBE 0x01e8:0351
  01e8:0341  MOV SI,AX
  01e8:0343  MOV AL,byte ptr [BP + SI + -0xa]
  01e8:0346  CMP AL,byte ptr [0x24]
  01e8:034a  JNZ 0x01e8:0351
  01e8:034c  INC word ptr [BP + -0x2]
  01e8:034f  JMP 0x01e8:0336
  01e8:0351  LES BX,[BP + 0xc]
  01e8:0354  MOV AX,word ptr ES:[BX]
  01e8:0357  CMP AX,word ptr [BP + -0x2]
  01e8:035a  JNZ 0x01e8:0360
  01e8:035c  DEC AX
  01e8:035d  MOV word ptr [BP + -0x2],AX
  01e8:0360  MOV SI,word ptr [BP + -0x2]
  01e8:0363  MOV AL,byte ptr [BP + SI + -0xa]
  01e8:0366  CMP AL,byte ptr [0x2d]
  01e8:036a  JBE 0x01e8:036f
  01e8:036c  DEC word ptr [BP + -0x2]
  01e8:036f  LES SI,[BP + 0xc]
  01e8:0372  MOV DI,word ptr ES:[SI]
  01e8:0375  MOV byte ptr [BP + DI + -0xa],0x48
  01e8:0379  INC DI
  01e8:037a  MOV AX,word ptr [BP + -0x2]
  01e8:037d  SUB DI,AX
  01e8:037f  MOV word ptr ES:[SI],DI
  01e8:0382  MOV SI,AX
  01e8:0384  LEA SI,[BP + SI + -0xa]
  01e8:0387  MOV CX,DI
  01e8:0389  LES DI,[BP + 0x8]
  01e8:038c  PUSH DS
  01e8:038d  PUSH SS
  01e8:038e  POP DS
  01e8:038f  CLD
  01e8:0390  MOVSB.REP ES:DI,SI
  01e8:0392  POP DS
  01e8:0393  MOV AX,0x2
  01e8:0396  MOV SP,BP
  01e8:0398  POP BP
  01e8:0399  POP DS
  01e8:039a  RETF 0xa

UTNTX2_03dc:
  01e8:03dc  PUSH DS
  01e8:03dd  MOV DS,word ptr CS:[0x0]
  01e8:03e2  PUSH BP
  01e8:03e3  MOV BP,SP
  01e8:03e5  SUB SP,0x6
  01e8:03e8  MOV AX,word ptr [BP + 0x12]
  01e8:03eb  PUSH AX
  01e8:03ec  LEA AX,[BP + -0x4]
  01e8:03ef  PUSH SS
  01e8:03f0  PUSH AX
  01e8:03f1  LES BX,[BP + 0x8]
  01e8:03f4  PUSH ES
  01e8:03f5  PUSH BX
  01e8:03f6  CALLF 0x01e8:02de
  01e8:03fb  MOV word ptr [BP + -0x2],AX
  01e8:03fe  MOV SI,word ptr [BP + -0x4]
  01e8:0401  DEC SI
  01e8:0402  LES BX,[BP + 0x8]
  01e8:0405  MOV byte ptr ES:[BX + SI],0x3a
  01e8:0409  PUSH word ptr [BP + 0x10]
  01e8:040c  LEA AX,[BP + -0x6]
  01e8:040f  PUSH SS
  01e8:0410  PUSH AX
  01e8:0411  MOV SI,word ptr [BP + -0x4]
  01e8:0414  LEA AX,[BX + SI]
  01e8:0416  PUSH ES
  01e8:0417  PUSH AX
  01e8:0418  CALLF 0x01e8:02de
  01e8:041d  MOV word ptr [BP + -0x2],AX
  01e8:0420  MOV AX,word ptr [BP + -0x4]
  01e8:0423  ADD AX,word ptr [BP + -0x6]
  01e8:0426  LES BX,[BP + 0xc]
  01e8:0429  MOV word ptr ES:[BX],AX
  01e8:042c  MOV AX,0x2
  01e8:042f  MOV SP,BP
  01e8:0431  POP BP
  01e8:0432  POP DS
  01e8:0433  RETF 0xc

UTNTX2_0436:
  01e8:0436  PUSH DS
  01e8:0437  MOV DS,word ptr CS:[0x0]
  01e8:043c  PUSH BP
  01e8:043d  MOV BP,SP
  01e8:043f  SUB SP,0x6
  01e8:0442  MOV byte ptr [BP + -0x5],0x0
  01e8:0446  MOV AL,byte ptr [BP + -0x5]
  01e8:0449  MOV CL,0x3
  01e8:044b  CMP AL,CL
  01e8:044d  JA 0x01e8:048f
  01e8:044f  SUB CL,AL
  01e8:0451  MOV CH,0x0
  01e8:0453  MOV SI,CX
  01e8:0455  MOV BL,byte ptr [BP + SI + 0x10]
  01e8:0458  MOV byte ptr [BP + -0x3],BL
  01e8:045b  MOV AH,0x0
  01e8:045d  SHL AX,0x1
  01e8:045f  INC AX
  01e8:0460  MOV byte ptr [BP + -0x4],AL
  01e8:0463  MOV CL,0x4
  01e8:0465  SHR BL,CL
  01e8:0467  MOV BH,0x0
  01e8:0469  MOV CL,byte ptr [BX + 0x44]
  01e8:046d  MOV AH,0x0
  01e8:046f  MOV SI,AX
  01e8:0471  LES BX,[BP + 0x8]
  01e8:0474  MOV byte ptr ES:[BX + SI],CL
  01e8:0477  MOV BL,byte ptr [BP + -0x3]
  01e8:047a  AND BL,0xf
  01e8:047d  MOV BH,0x0
  01e8:047f  MOV CL,byte ptr [BX + 0x44]
  01e8:0483  LES BX,[BP + 0x8]
  01e8:0486  MOV byte ptr ES:[BX + SI + 0x1],CL
  01e8:048a  INC byte ptr [BP + -0x5]
  01e8:048d  JNZ 0x01e8:0446
  01e8:048f  MOV AL,0x30
  01e8:0491  LES BX,[BP + 0x8]
  01e8:0494  MOV byte ptr ES:[BX],AL
  01e8:0497  MOV byte ptr ES:[BX + 0x9],0x48
  01e8:049c  MOV DI,BX
  01e8:049e  MOV CX,0xa
  01e8:04a1  CLD
  01e8:04a2  MOV DX,CX
  01e8:04a4  JCXZ 0x01e8:04ac
  01e8:04a6  SCASB.REPE ES:DI
  01e8:04a8  JZ 0x01e8:04a2
  01e8:04aa  SUB DX,CX
  01e8:04ac  DEC DX
  01e8:04ad  MOV byte ptr [BP + -0x5],DL
  01e8:04b0  MOV DH,0x0
  01e8:04b2  MOV SI,DX
  01e8:04b4  CMP byte ptr ES:[BX + SI],0x39
  01e8:04b8  JBE 0x01e8:04bd
  01e8:04ba  DEC byte ptr [BP + -0x5]
  01e8:04bd  MOV CL,0xa
  01e8:04bf  MOV AL,byte ptr [BP + -0x5]
  01e8:04c2  SUB CL,AL
  01e8:04c4  MOV CH,0x0
  01e8:04c6  LES BX,[BP + 0xc]
  01e8:04c9  MOV word ptr ES:[BX],CX
  01e8:04cc  LES BX,[BP + 0x8]
  01e8:04cf  MOV AH,0x0
  01e8:04d1  MOV SI,AX
  01e8:04d3  PUSH ES
  01e8:04d4  LEA SI,[BX + SI]
  01e8:04d6  MOV DI,BX
  01e8:04d8  PUSH DS
  01e8:04d9  PUSH ES
  01e8:04da  MOV ES,word ptr [BP + -0x8]
  01e8:04dd  POP DS
  01e8:04de  CLD
  01e8:04df  MOVSB.REP ES:DI,SI
  01e8:04e1  POP DS
  01e8:04e2  POP CX
  01e8:04e3  MOV AX,0x2
  01e8:04e6  MOV SP,BP
  01e8:04e8  POP BP
  01e8:04e9  POP DS
  01e8:04ea  RETF 0xc

UTNTX2_04ed:
  01e8:04ed  PUSH DS
  01e8:04ee  MOV DS,word ptr CS:[0x0]
  01e8:04f3  PUSH BP
  01e8:04f4  MOV BP,SP
  01e8:04f6  SUB SP,0x8
  01e8:04f9  LES BX,[BP + 0x8]
  01e8:04fc  MOV word ptr ES:[BX],0x0
  01e8:0501  CMP word ptr [BP + 0x10],0x0
  01e8:0505  JZ 0x01e8:057d
  01e8:0507  MOV word ptr [BP + -0x2],0xa
  01e8:050c  MOV AX,word ptr [BP + 0x10]
  01e8:050f  CMP AX,0x1
  01e8:0512  JBE 0x01e8:0528
  01e8:0514  DEC AX
  01e8:0515  MOV SI,AX
  01e8:0517  LES BX,[BP + 0xc]
  01e8:051a  CMP byte ptr ES:[BX + SI],0x48
  01e8:051e  JNZ 0x01e8:0528
  01e8:0520  MOV word ptr [BP + 0x10],AX
  01e8:0523  MOV word ptr [BP + -0x2],0x10
  01e8:0528  MOV word ptr [BP + -0x6],0x0
  01e8:052d  MOV AX,word ptr [BP + 0x10]
  01e8:0530  DEC AX
  01e8:0531  MOV CX,word ptr [BP + -0x6]
  01e8:0534  CMP AX,CX
  01e8:0536  JC 0x01e8:0596
  01e8:0538  LES BX,[BP + 0xc]
  01e8:053b  MOV SI,CX
  01e8:053d  MOV AL,byte ptr ES:[BX + SI]
  01e8:0540  MOV byte ptr [BP + -0x7],AL
  01e8:0543  MOV CX,word ptr [BP + -0x2]
  01e8:0546  MOV word ptr [BP + -0x4],CX
  01e8:0549  MOV CL,0x30
  01e8:054b  CMP AL,CL
  01e8:054d  JC 0x01e8:0557
  01e8:054f  CMP AL,0x39
  01e8:0551  JA 0x01e8:0557
  01e8:0553  SUB AL,CL
  01e8:0555  JMP 0x01e8:0568
  01e8:0557  MOV AL,byte ptr [BP + -0x7]
  01e8:055a  MOV CL,0x41
  01e8:055c  CMP AL,CL
  01e8:055e  JC 0x01e8:056d
  01e8:0560  CMP AL,0x46
  01e8:0562  JA 0x01e8:056d
  01e8:0564  SUB AL,CL
  01e8:0566  ADD AL,0xa
  01e8:0568  MOV AH,0x0
  01e8:056a  MOV word ptr [BP + -0x4],AX
  01e8:056d  MOV AX,word ptr [BP + -0x2]
  01e8:0570  CMP AX,word ptr [BP + -0x4]
  01e8:0573  JA 0x01e8:0582
  01e8:0575  LES BX,[BP + 0x8]
  01e8:0578  MOV word ptr ES:[BX],0x0
  01e8:057d  MOV AX,0xffff
  01e8:0580  JMP 0x01e8:0599
  01e8:0582  MOV AX,word ptr [BP + -0x2]
  01e8:0585  LES BX,[BP + 0x8]
  01e8:0588  MUL word ptr ES:[BX]
  01e8:058b  ADD AX,word ptr [BP + -0x4]
  01e8:058e  MOV word ptr ES:[BX],AX
  01e8:0591  INC word ptr [BP + -0x6]
  01e8:0594  JNZ 0x01e8:052d
  01e8:0596  MOV AX,0x2
  01e8:0599  MOV SP,BP
  01e8:059b  POP BP
  01e8:059c  POP DS
  01e8:059d  RETF 0xa

UTNTX2_06fe:
  01e8:06fe  PUSH DS
  01e8:06ff  MOV DS,word ptr CS:[0x0]
  01e8:0704  PUSH BP
  01e8:0705  MOV BP,SP
  01e8:0707  SUB SP,0x6
  01e8:070a  LES BX,[BP + 0x8]
  01e8:070d  MOV AX,0x0
  01e8:0710  MOV word ptr ES:[BX],AX
  01e8:0713  MOV word ptr ES:[BX + 0x2],AX
  01e8:0717  MOV byte ptr [BP + -0x3],0xa
  01e8:071b  MOV AX,word ptr [BP + 0x10]
  01e8:071e  CMP AX,0x1
  01e8:0721  JBE 0x01e8:0736
  01e8:0723  DEC AX
  01e8:0724  MOV SI,AX
  01e8:0726  LES BX,[BP + 0xc]
  01e8:0729  CMP byte ptr ES:[BX + SI],0x48
  01e8:072d  JNZ 0x01e8:0736
  01e8:072f  MOV word ptr [BP + 0x10],AX
  01e8:0732  MOV byte ptr [BP + -0x3],0x10
  01e8:0736  CMP word ptr [BP + 0x10],0x0
  01e8:073a  JZ 0x01e8:0797
  01e8:073c  MOV word ptr [BP + -0x2],0x0
  01e8:0741  MOV AX,word ptr [BP + 0x10]
  01e8:0744  DEC AX
  01e8:0745  MOV CX,word ptr [BP + -0x2]
  01e8:0748  CMP AX,CX
  01e8:074a  JNC 0x01e8:074f
  01e8:074c  JMP 0x01e8:07d3
  01e8:074f  LES BX,[BP + 0xc]
  01e8:0752  MOV SI,CX
  01e8:0754  MOV AL,byte ptr ES:[BX + SI]
  01e8:0757  MOV byte ptr [BP + -0x5],AL
  01e8:075a  MOV CL,byte ptr [BP + -0x3]
  01e8:075d  MOV byte ptr [BP + -0x4],CL
  01e8:0760  MOV CL,0x30
  01e8:0762  CMP AL,CL
  01e8:0764  JC 0x01e8:076e
  01e8:0766  CMP AL,0x39
  01e8:0768  JA 0x01e8:076e
  01e8:076a  SUB AL,CL
  01e8:076c  JMP 0x01e8:077f
  01e8:076e  MOV AL,byte ptr [BP + -0x5]
  01e8:0771  MOV CL,0x41
  01e8:0773  CMP AL,CL
  01e8:0775  JC 0x01e8:0782
  01e8:0777  CMP AL,0x46
  01e8:0779  JA 0x01e8:0782
  01e8:077b  SUB AL,CL
  01e8:077d  ADD AL,0xa
  01e8:077f  MOV byte ptr [BP + -0x4],AL
  01e8:0782  MOV AL,byte ptr [BP + -0x3]
  01e8:0785  CMP AL,byte ptr [BP + -0x4]
  01e8:0788  JA 0x01e8:079c
  01e8:078a  LES BX,[BP + 0x8]
  01e8:078d  MOV AX,0x0
  01e8:0790  MOV word ptr ES:[BX],AX
  01e8:0793  MOV word ptr ES:[BX + 0x2],AX
  01e8:0797  MOV AX,0xffff
  01e8:079a  JMP 0x01e8:07d6
  01e8:079c  LES BX,[BP + 0x8]
  01e8:079f  MOV CX,word ptr ES:[BX]
  01e8:07a2  MOV DX,word ptr ES:[BX + 0x2]
  01e8:07a6  MOV AL,byte ptr [BP + -0x3]
  01e8:07a9  MOV AH,0x0
  01e8:07ab  MOV DI,0x0
  01e8:07ae  XCHG DI,DX
  01e8:07b0  CALLF 0x01fc:0050
  01e8:07b5  MOV CL,byte ptr [BP + -0x4]
  01e8:07b8  MOV CH,0x0
  01e8:07ba  MOV DI,0x0
  01e8:07bd  ADD AX,CX
  01e8:07bf  ADC DX,DI
  01e8:07c1  LES BX,[BP + 0x8]
  01e8:07c4  MOV word ptr ES:[BX],AX
  01e8:07c7  MOV word ptr ES:[BX + 0x2],DX
  01e8:07cb  INC word ptr [BP + -0x2]
  01e8:07ce  JZ 0x01e8:07d3
  01e8:07d0  JMP 0x01e8:0741
  01e8:07d3  MOV AX,0x2
  01e8:07d6  MOV SP,BP
  01e8:07d8  POP BP
  01e8:07d9  POP DS
  01e8:07da  RETF 0xa
