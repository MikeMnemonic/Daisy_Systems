
DEFNDT_03_APR_84_0002:
  002f:0002  PUSH DS
  002f:0003  MOV DS,word ptr CS:[0x0]
  002f:0008  PUSH BP
  002f:0009  MOV BP,SP
  002f:000b  SUB SP,0x5e
  002f:000e  LES BX,[BP + 0x14]
  002f:0011  LES BX,ES:[BX + 0x2]
  002f:0015  MOV word ptr [BP + -0x4],BX
  002f:0018  MOV word ptr [BP + -0x2],ES
  002f:001b  LES AX,ES:[BX + 0x76]
  002f:001f  MOV word ptr [BP + -0x8],AX
  002f:0022  MOV word ptr [BP + -0x6],ES
  002f:0025  MOV DI,ES
  002f:0027  OR DI,AX
  002f:0029  JNZ 0x002f:002e
  002f:002b  JMP 0x002f:00b8
  002f:002e  LES BX,[BP + -0x8]
  002f:0031  MOV word ptr ES:[BX + 0xc],0xffff
  002f:0037  MOV AX,0x0
  002f:003a  MOV DX,AX
  002f:003c  MOV word ptr [BP + -0xc],AX
  002f:003f  MOV word ptr [BP + -0xa],DX
  002f:0042  MOV AL,0x0
  002f:0044  LEA DI,[BP + -0x5e]
  002f:0047  MOV CX,0x50
  002f:004a  PUSH SS
  002f:004b  POP ES
  002f:004c  CLD
  002f:004d  STOSB.REP ES:DI
  002f:004f  MOV AX,0x50
  002f:0052  CMP word ptr [BP + 0x8],AX
  002f:0055  JBE 0x002f:005a
  002f:0057  MOV word ptr [BP + 0x8],AX
  002f:005a  LES SI,[BP + 0xa]
  002f:005d  LEA DI,[BP + -0x5e]
  002f:0060  MOV CX,word ptr [BP + 0x8]
  002f:0063  PUSH DS
  002f:0064  PUSH ES
  002f:0065  PUSH SS
  002f:0066  POP ES
  002f:0067  POP DS
  002f:0068  CLD
  002f:0069  MOVSB.REP ES:DI,SI
  002f:006b  POP DS
  002f:006c  LES BX,[BP + -0x8]
  002f:006f  PUSH ES
  002f:0070  PUSH BX
  002f:0071  LEA AX,[BP + -0x5e]
  002f:0074  PUSH SS
  002f:0075  PUSH AX
  002f:0076  LEA AX,[BP + -0xc]
  002f:0079  PUSH SS
  002f:007a  PUSH AX
  002f:007b  CALLF 0x01f9:0099
  002f:0080  MOV word ptr [BP + -0xe],AX
  002f:0083  CMP AX,-0x1
  002f:0086  JLE 0x002f:00b8
  002f:0088  LES BX,[BP + -0xc]
  002f:008b  PUSH ES
  002f:008c  PUSH BX
  002f:008d  LES BX,[BP + -0x8]
  002f:0090  PUSH word ptr ES:[BX + 0x4]
  002f:0094  CALLF 0x01e2:0002
  002f:0099  MOV word ptr [BP + -0xc],BX
  002f:009c  MOV word ptr [BP + -0xa],ES
  002f:009f  MOV AL,0xff
  002f:00a1  CMP byte ptr ES:[BX],AL
  002f:00a4  JNZ 0x002f:00bd
  002f:00a6  CMP byte ptr ES:[BX + 0x1],AL
  002f:00aa  JNZ 0x002f:00bd
  002f:00ac  CMP byte ptr ES:[BX + 0x2],AL
  002f:00b0  JNZ 0x002f:00bd
  002f:00b2  CMP byte ptr ES:[BX + 0x3],AL
  002f:00b6  JNZ 0x002f:00bd
  002f:00b8  MOV AX,0xfe8d
  002f:00bb  JMP 0x002f:00df
  002f:00bd  LES BX,[BP + -0xc]
  002f:00c0  PUSH ES
  002f:00c1  PUSH BX
  002f:00c2  MOV AL,byte ptr [BP + 0xe]
  002f:00c5  MOV AH,0x0
  002f:00c7  PUSH AX
  002f:00c8  CALLF 0x01e2:0002
  002f:00cd  MOV word ptr [BP + -0xc],BX
  002f:00d0  MOV word ptr [BP + -0xa],ES
  002f:00d3  MOV AL,byte ptr ES:[BX]
  002f:00d6  LES BX,[BP + 0x10]
  002f:00d9  MOV byte ptr ES:[BX],AL
  002f:00dc  MOV AX,0x2
  002f:00df  MOV SP,BP
  002f:00e1  POP BP
  002f:00e2  POP DS
  002f:00e3  RETF 0x10

DEFNDT_03_APR_84_00e6:
  002f:00e6  PUSH DS
  002f:00e7  MOV DS,word ptr CS:[0x0]
  002f:00ec  PUSH BP
  002f:00ed  MOV BP,SP
  002f:00ef  SUB SP,0x10
  002f:00f2  LES BX,[BP + 0x14]
  002f:00f5  PUSH ES
  002f:00f6  PUSH BX
  002f:00f7  LES BX,[BP + 0x10]
  002f:00fa  PUSH ES
  002f:00fb  PUSH BX
  002f:00fc  LES BX,[BP + 0xc]
  002f:00ff  PUSH ES
  002f:0100  PUSH BX
  002f:0101  CALLF 0x01d0:0002
  002f:0106  MOV word ptr [BP + -0x8],BX
  002f:0109  MOV word ptr [BP + -0x6],ES
  002f:010c  MOV AX,ES
  002f:010e  OR AX,BX
  002f:0110  JNZ 0x002f:0117
  002f:0112  MOV AX,0xfedb
  002f:0115  JMP 0x002f:0159
  002f:0117  LES BX,[BP + 0x10]
  002f:011a  PUSH ES
  002f:011b  PUSH BX
  002f:011c  MOV AX,0x0
  002f:011f  MOV DX,AX
  002f:0121  PUSH DX
  002f:0122  PUSH AX
  002f:0123  MOV AL,0x6
  002f:0125  PUSH AX
  002f:0126  MOV AL,0xff
  002f:0128  PUSH AX
  002f:0129  CALLF 0x0130:0002
  002f:012e  MOV word ptr [BP + -0x10],BX
  002f:0131  MOV word ptr [BP + -0xe],ES
  002f:0134  MOV AX,ES
  002f:0136  OR AX,BX
  002f:0138  JZ 0x002f:0156
  002f:013a  LES BX,[BP + -0x10]
  002f:013d  PUSH ES
  002f:013e  PUSH BX
  002f:013f  MOV AX,0x12
  002f:0142  PUSH AX
  002f:0143  CALLF 0x01e2:0002
  002f:0148  MOV word ptr [BP + -0xc],BX
  002f:014b  MOV word ptr [BP + -0xa],ES
  002f:014e  MOV AX,word ptr [BP + -0xe]
  002f:0151  OR AX,word ptr [BP + -0x10]
  002f:0154  JNZ 0x002f:015b
  002f:0156  MOV AX,0xfeda
  002f:0159  JMP 0x002f:01a0
  002f:015b  LES BX,[BP + 0x8]
  002f:015e  MOV word ptr ES:[BX],0x0
  002f:0163  LES BX,[BP + 0x10]
  002f:0166  PUSH ES
  002f:0167  PUSH BX
  002f:0168  MOV AX,0x0
  002f:016b  MOV DX,AX
  002f:016d  PUSH DX
  002f:016e  PUSH AX
  002f:016f  MOV AL,0x1
  002f:0171  PUSH AX
  002f:0172  MOV AL,0xff
  002f:0174  PUSH AX
  002f:0175  CALLF 0x0130:0002
  002f:017a  MOV word ptr [BP + -0x4],BX
  002f:017d  MOV word ptr [BP + -0x2],ES
  002f:0180  LES AX,[BP + -0x4]
  002f:0183  MOV SI,ES
  002f:0185  CMP SI,word ptr [BP + -0x6]
  002f:0188  JNZ 0x002f:018d
  002f:018a  CMP AX,word ptr [BP + -0x8]
  002f:018d  JZ 0x002f:019d
  002f:018f  LES BX,[BP + 0x8]
  002f:0192  INC word ptr ES:[BX]
  002f:0195  LES BX,[BP + 0x10]
  002f:0198  PUSH ES
  002f:0199  PUSH BX
  002f:019a  PUSH SI
  002f:019b  JMP 0x002f:016e
  002f:019d  MOV AX,0x2
  002f:01a0  MOV SP,BP
  002f:01a2  POP BP
  002f:01a3  POP DS
  002f:01a4  RETF 0x10

DEFNDT_03_APR_84_01a7:
  002f:01a7  PUSH DS
  002f:01a8  MOV DS,word ptr CS:[0x0]
  002f:01ad  PUSH BP
  002f:01ae  MOV BP,SP
  002f:01b0  SUB SP,0x36
  002f:01b3  LES BX,[BP + 0x14]
  002f:01b6  LES AX,ES:[BX + 0x2]
  002f:01ba  MOV word ptr [BP + -0xc],AX
  002f:01bd  MOV word ptr [BP + -0xa],ES
  002f:01c0  LES BX,[BP + 0x14]
  002f:01c3  PUSH ES
  002f:01c4  PUSH BX
  002f:01c5  LES BX,[BP + 0x8]
  002f:01c8  PUSH ES
  002f:01c9  PUSH BX
  002f:01ca  LES BX,[BP + -0xc]
  002f:01cd  LEA AX,[BX + 0x20]
  002f:01d0  PUSH ES
  002f:01d1  PUSH AX
  002f:01d2  CALLF 0x01d0:0002
  002f:01d7  MOV word ptr [BP + -0x10],BX
  002f:01da  MOV word ptr [BP + -0xe],ES
  002f:01dd  MOV AX,ES
  002f:01df  OR AX,BX
  002f:01e1  JNZ 0x002f:01e8
  002f:01e3  MOV AX,0xfec2
  002f:01e6  JMP 0x002f:0258
  002f:01e8  LES AX,[BP + -0x10]
  002f:01eb  PUSH ES
  002f:01ec  PUSH AX
  002f:01ed  MOV BX,AX
  002f:01ef  MOV AX,word ptr ES:[BX + 0x1]
  002f:01f3  SUB AX,0x1c
  002f:01f6  SUB AX,0x5
  002f:01f9  PUSH AX
  002f:01fa  CALLF 0x01e2:0002
  002f:01ff  MOV word ptr [BP + -0x4],BX
  002f:0202  MOV word ptr [BP + -0x2],ES
  002f:0205  PUSH ES
  002f:0206  PUSH BX
  002f:0207  MOV AX,0xe
  002f:020a  PUSH AX
  002f:020b  CALLF 0x01e2:0002
  002f:0210  MOV word ptr [BP + -0x8],BX
  002f:0213  MOV word ptr [BP + -0x6],ES
  002f:0216  LES BX,[BP + 0x8]
  002f:0219  PUSH ES
  002f:021a  PUSH BX
  002f:021b  MOV AX,0x0
  002f:021e  MOV DX,AX
  002f:0220  PUSH DX
  002f:0221  PUSH AX
  002f:0222  MOV AL,0x6
  002f:0224  PUSH AX
  002f:0225  MOV AL,0xff
  002f:0227  PUSH AX
  002f:0228  CALLF 0x0130:0002
  002f:022d  MOV word ptr [BP + -0x18],BX
  002f:0230  MOV word ptr [BP + -0x16],ES
  002f:0233  MOV AX,ES
  002f:0235  OR AX,BX
  002f:0237  JZ 0x002f:0255
  002f:0239  LES BX,[BP + -0x18]
  002f:023c  PUSH ES
  002f:023d  PUSH BX
  002f:023e  MOV AX,0x12
  002f:0241  PUSH AX
  002f:0242  CALLF 0x01e2:0002
  002f:0247  MOV word ptr [BP + -0x14],BX
  002f:024a  MOV word ptr [BP + -0x12],ES
  002f:024d  MOV AX,word ptr [BP + -0x16]
  002f:0250  OR AX,word ptr [BP + -0x18]
  002f:0253  JNZ 0x002f:025b
  002f:0255  MOV AX,0xfeda
  002f:0258  JMP 0x002f:03ca
  002f:025b  MOV word ptr [BP + -0x1c],0x14
  002f:0260  LES BX,[BP + 0xc]
  002f:0263  PUSH ES
  002f:0264  PUSH BX
  002f:0265  LEA AX,[BP + -0x36]
  002f:0268  PUSH SS
  002f:0269  PUSH AX
  002f:026a  LEA AX,[BP + -0x1c]
  002f:026d  PUSH SS
  002f:026e  PUSH AX
  002f:026f  CALLF 0x011a:0002
  002f:0274  LES BX,[BP + 0x10]
  002f:0277  MOV AX,word ptr ES:[BX + 0x8]
  002f:027b  MOV CX,0xe
  002f:027e  MUL CX
  002f:0280  MOV SI,AX
  002f:0282  LES BX,[BP + -0x14]
  002f:0285  MOV AL,0x5
  002f:0287  CMP byte ptr ES:[BX + SI + 0x4],AL
  002f:028b  JNZ 0x002f:0293
  002f:028d  CMP byte ptr ES:[BX + SI + 0xb],AL
  002f:0291  JNZ 0x002f:02ab
  002f:0293  LES BX,[BP + 0x10]
  002f:0296  MOV AX,word ptr ES:[BX + 0x8]
  002f:029a  MOV CX,0xe
  002f:029d  MUL CX
  002f:029f  MOV SI,AX
  002f:02a1  LES BX,[BP + -0x14]
  002f:02a4  CMP byte ptr ES:[BX + SI + 0x4],0x6
  002f:02a9  JNZ 0x002f:0321
  002f:02ab  LES BX,[BP + 0x10]
  002f:02ae  MOV AX,word ptr ES:[BX + 0x8]
  002f:02b2  MOV CX,0xe
  002f:02b5  MUL CX
  002f:02b7  MOV SI,AX
  002f:02b9  LES BX,[BP + -0x14]
  002f:02bc  MOV byte ptr ES:[BX + SI + 0x4],0x6
  002f:02c1  LES BX,[BP + -0x10]
  002f:02c4  MOV AX,word ptr ES:[BX + 0xa]
  002f:02c8  MOV word ptr [BP + -0x20],AX
  002f:02cb  MOV AX,word ptr ES:[BX + 0xc]
  002f:02cf  MOV word ptr [BP + -0x1e],AX
  002f:02d2  PUSH ES
  002f:02d3  PUSH BX
  002f:02d4  LEA AX,[BP + -0x20]
  002f:02d7  PUSH SS
  002f:02d8  PUSH AX
  002f:02d9  CALLF 0x01d2:0002
  002f:02de  MOV byte ptr [BP + -0x21],AL
  002f:02e1  PUSH AX
  002f:02e2  CALLF 0x01d4:0002
  002f:02e7  MOV byte ptr [BP + -0x21],AL
  002f:02ea  LES BX,[BP + 0x14]
  002f:02ed  PUSH ES
  002f:02ee  PUSH BX
  002f:02ef  LEA CX,[BP + -0x22]
  002f:02f2  PUSH SS
  002f:02f3  PUSH CX
  002f:02f4  PUSH AX
  002f:02f5  LEA AX,[BP + -0x36]
  002f:02f8  PUSH SS
  002f:02f9  PUSH AX
  002f:02fa  PUSH word ptr [BP + -0x1c]
  002f:02fd  CALLF 0x002f:0002
  002f:0302  MOV word ptr [BP + -0x1a],AX
  002f:0305  CMP AX,0x2
  002f:0308  JNZ 0x002f:0316
  002f:030a  MOV AL,byte ptr [BP + -0x22]
  002f:030d  MOV AH,0x0
  002f:030f  LES BX,[BP + -0x4]
  002f:0312  MOV word ptr ES:[BX + 0xc],AX
  002f:0316  CMP byte ptr [BP + -0x22],0xff
  002f:031a  JNZ 0x002f:0321
  002f:031c  MOV word ptr [BP + -0x1a],0xfec2
  002f:0321  LES BX,[BP + 0x10]
  002f:0324  MOV AX,word ptr ES:[BX + 0x8]
  002f:0328  MOV CX,0xe
  002f:032b  MUL CX
  002f:032d  MOV SI,AX
  002f:032f  LES BX,[BP + -0x14]
  002f:0332  MOV AL,0x5
  002f:0334  CMP byte ptr ES:[BX + SI + 0x4],AL
  002f:0338  JZ 0x002f:0340
  002f:033a  CMP byte ptr ES:[BX + SI + 0xb],AL
  002f:033e  JZ 0x002f:0358
  002f:0340  LES BX,[BP + 0x10]
  002f:0343  MOV AX,word ptr ES:[BX + 0x8]
  002f:0347  MOV CX,0xe
  002f:034a  MUL CX
  002f:034c  MOV SI,AX
  002f:034e  LES BX,[BP + -0x14]
  002f:0351  CMP byte ptr ES:[BX + SI + 0xb],0x6
  002f:0356  JNZ 0x002f:03c7
  002f:0358  LES BX,[BP + 0x10]
  002f:035b  MOV AX,word ptr ES:[BX + 0x8]
  002f:035f  MOV CX,0xe
  002f:0362  MUL CX
  002f:0364  MOV SI,AX
  002f:0366  LES BX,[BP + -0x14]
  002f:0369  MOV byte ptr ES:[BX + SI + 0xb],0x6
  002f:036e  LES BX,[BP + -0x10]
  002f:0371  MOV AX,word ptr ES:[BX + 0xa]
  002f:0375  INC AX
  002f:0376  MOV word ptr [BP + -0x20],AX
  002f:0379  MOV AX,word ptr ES:[BX + 0xc]
  002f:037d  INC AX
  002f:037e  MOV word ptr [BP + -0x1e],AX
  002f:0381  PUSH ES
  002f:0382  PUSH BX
  002f:0383  LEA AX,[BP + -0x20]
  002f:0386  PUSH SS
  002f:0387  PUSH AX
  002f:0388  CALLF 0x01d2:0002
  002f:038d  MOV byte ptr [BP + -0x21],AL
  002f:0390  LES BX,[BP + 0x14]
  002f:0393  PUSH ES
  002f:0394  PUSH BX
  002f:0395  LEA CX,[BP + -0x22]
  002f:0398  PUSH SS
  002f:0399  PUSH CX
  002f:039a  PUSH AX
  002f:039b  LEA AX,[BP + -0x36]
  002f:039e  PUSH SS
  002f:039f  PUSH AX
  002f:03a0  PUSH word ptr [BP + -0x1c]
  002f:03a3  CALLF 0x002f:0002
  002f:03a8  MOV word ptr [BP + -0x1a],AX
  002f:03ab  CMP AX,0x2
  002f:03ae  JNZ 0x002f:03bc
  002f:03b0  MOV AL,byte ptr [BP + -0x22]
  002f:03b3  MOV AH,0x0
  002f:03b5  LES BX,[BP + -0x8]
  002f:03b8  MOV word ptr ES:[BX + 0xc],AX
  002f:03bc  CMP byte ptr [BP + -0x22],0xff
  002f:03c0  JNZ 0x002f:03c7
  002f:03c2  MOV word ptr [BP + -0x1a],0xfec2
  002f:03c7  MOV AX,word ptr [BP + -0x1a]
  002f:03ca  MOV SP,BP
  002f:03cc  POP BP
  002f:03cd  POP DS
  002f:03ce  RETF 0x10

DEFNDT_03_APR_84_03d1:
  002f:03d1  PUSH DS
  002f:03d2  MOV DS,word ptr CS:[0x0]
  002f:03d7  PUSH BP
  002f:03d8  MOV BP,SP
  002f:03da  SUB SP,0x2e
  002f:03dd  LES BX,[BP + 0x10]
  002f:03e0  LES AX,ES:[BX + 0x2]
  002f:03e4  MOV word ptr [BP + -0x8],AX
  002f:03e7  MOV word ptr [BP + -0x6],ES
  002f:03ea  MOV word ptr [BP + -0x16],0x14
  002f:03ef  LES BX,[BP + 0x8]
  002f:03f2  PUSH ES
  002f:03f3  PUSH BX
  002f:03f4  LEA AX,[BP + -0x2c]
  002f:03f7  PUSH SS
  002f:03f8  PUSH AX
  002f:03f9  LEA AX,[BP + -0x16]
  002f:03fc  PUSH SS
  002f:03fd  PUSH AX
  002f:03fe  CALLF 0x011a:0002
  002f:0403  LES BX,[BP + 0x10]
  002f:0406  PUSH ES
  002f:0407  PUSH BX
  002f:0408  LEA AX,[BP + -0x2d]
  002f:040b  PUSH SS
  002f:040c  PUSH AX
  002f:040d  MOV AL,0x0
  002f:040f  PUSH AX
  002f:0410  LEA AX,[BP + -0x2c]
  002f:0413  PUSH SS
  002f:0414  PUSH AX
  002f:0415  PUSH word ptr [BP + -0x16]
  002f:0418  CALLF 0x002f:0002
  002f:041d  MOV CX,0x2
  002f:0420  CMP AX,CX
  002f:0422  JZ 0x002f:0430
  002f:0424  LES BX,[BP + 0xc]
  002f:0427  MOV byte ptr ES:[BX + 0x5],0x0
  002f:042c  MOV AX,CX
  002f:042e  JMP 0x002f:04a0
  002f:0430  LES BX,[BP + 0x10]
  002f:0433  PUSH ES
  002f:0434  PUSH BX
  002f:0435  LES BX,[BP + 0xc]
  002f:0438  LES BX,ES:[BX + 0xc]
  002f:043c  PUSH ES
  002f:043d  PUSH BX
  002f:043e  LES BX,[BP + -0x8]
  002f:0441  LEA AX,[BX + 0x20]
  002f:0444  PUSH ES
  002f:0445  PUSH AX
  002f:0446  CALLF 0x01d0:0002
  002f:044b  MOV word ptr [BP + -0xc],BX
  002f:044e  MOV word ptr [BP + -0xa],ES
  002f:0451  MOV AX,ES
  002f:0453  OR AX,BX
  002f:0455  JNZ 0x002f:045a
  002f:0457  JMP 0x002f:054c
  002f:045a  LES BX,[BP + 0xc]
  002f:045d  LES BX,ES:[BX + 0xc]
  002f:0461  PUSH ES
  002f:0462  PUSH BX
  002f:0463  MOV AX,0x0
  002f:0466  MOV DX,AX
  002f:0468  PUSH DX
  002f:0469  PUSH AX
  002f:046a  MOV AL,0x6
  002f:046c  PUSH AX
  002f:046d  MOV AL,0xff
  002f:046f  PUSH AX
  002f:0470  CALLF 0x0130:0002
  002f:0475  MOV word ptr [BP + -0x14],BX
  002f:0478  MOV word ptr [BP + -0x12],ES
  002f:047b  MOV AX,ES
  002f:047d  OR AX,BX
  002f:047f  JZ 0x002f:049d
  002f:0481  LES BX,[BP + -0x14]
  002f:0484  PUSH ES
  002f:0485  PUSH BX
  002f:0486  MOV AX,0x12
  002f:0489  PUSH AX
  002f:048a  CALLF 0x01e2:0002
  002f:048f  MOV word ptr [BP + -0x10],BX
  002f:0492  MOV word ptr [BP + -0xe],ES
  002f:0495  MOV AX,word ptr [BP + -0x12]
  002f:0498  OR AX,word ptr [BP + -0x14]
  002f:049b  JNZ 0x002f:04a3
  002f:049d  MOV AX,0xfeda
  002f:04a0  JMP 0x002f:054f
  002f:04a3  MOV word ptr [BP + -0x18],0x0
  002f:04a8  LES BX,[BP + 0xc]
  002f:04ab  LES BX,ES:[BX + 0xc]
  002f:04af  PUSH ES
  002f:04b0  PUSH BX
  002f:04b1  MOV AX,0x0
  002f:04b4  MOV DX,AX
  002f:04b6  PUSH DX
  002f:04b7  PUSH AX
  002f:04b8  MOV AL,0x1
  002f:04ba  PUSH AX
  002f:04bb  MOV AL,0xff
  002f:04bd  PUSH AX
  002f:04be  CALLF 0x0130:0002
  002f:04c3  MOV word ptr [BP + -0x4],BX
  002f:04c6  MOV word ptr [BP + -0x2],ES
  002f:04c9  LES AX,[BP + -0x4]
  002f:04cc  MOV SI,ES
  002f:04ce  CMP SI,word ptr [BP + -0xa]
  002f:04d1  JNZ 0x002f:04d6
  002f:04d3  CMP AX,word ptr [BP + -0xc]
  002f:04d6  JZ 0x002f:04e7
  002f:04d8  INC word ptr [BP + -0x18]
  002f:04db  LES BX,[BP + 0xc]
  002f:04de  LES BX,ES:[BX + 0xc]
  002f:04e2  PUSH ES
  002f:04e3  PUSH BX
  002f:04e4  PUSH SI
  002f:04e5  JMP 0x002f:04b7
  002f:04e7  MOV AX,word ptr [BP + -0x18]
  002f:04ea  MOV CX,0xe
  002f:04ed  MUL CX
  002f:04ef  MOV SI,AX
  002f:04f1  LES BX,[BP + -0x10]
  002f:04f4  MOV AL,0x5
  002f:04f6  CMP byte ptr ES:[BX + SI + 0x4],AL
  002f:04fa  JNZ 0x002f:0502
  002f:04fc  CMP byte ptr ES:[BX + SI + 0xb],AL
  002f:0500  JNZ 0x002f:0538
  002f:0502  MOV AX,word ptr [BP + -0x18]
  002f:0505  MOV CX,0xe
  002f:0508  MUL CX
  002f:050a  MOV SI,AX
  002f:050c  LES BX,[BP + -0x10]
  002f:050f  MOV AL,0x5
  002f:0511  CMP byte ptr ES:[BX + SI + 0x4],AL
  002f:0515  JZ 0x002f:051d
  002f:0517  CMP byte ptr ES:[BX + SI + 0xb],AL
  002f:051b  JZ 0x002f:0538
  002f:051d  MOV AX,word ptr [BP + -0x18]
  002f:0520  MOV CX,0xe
  002f:0523  MUL CX
  002f:0525  MOV SI,AX
  002f:0527  LES BX,[BP + -0x10]
  002f:052a  MOV AL,0x6
  002f:052c  CMP byte ptr ES:[BX + SI + 0x4],AL
  002f:0530  JZ 0x002f:0538
  002f:0532  CMP byte ptr ES:[BX + SI + 0xb],AL
  002f:0536  JNZ 0x002f:054c
  002f:0538  MOV AX,word ptr [BP + -0x18]
  002f:053b  LES BX,[BP + 0xc]
  002f:053e  MOV word ptr ES:[BX + 0x8],AX
  002f:0542  MOV byte ptr ES:[BX + 0x5],0xff
  002f:0547  MOV AX,0x2
  002f:054a  JMP 0x002f:054f
  002f:054c  MOV AX,0xfec2
  002f:054f  MOV SP,BP
  002f:0551  POP BP
  002f:0552  POP DS
  002f:0553  RETF 0xc

DEFNDT_03_APR_84_0556:
  002f:0556  PUSH DS
  002f:0557  MOV DS,word ptr CS:[0x0]
  002f:055c  PUSH BP
  002f:055d  MOV BP,SP
  002f:055f  SUB SP,0xe
  002f:0562  LES BX,[BP + 0x8]
  002f:0565  PUSH ES
  002f:0566  PUSH BX
  002f:0567  MOV AX,0x0
  002f:056a  MOV DX,AX
  002f:056c  PUSH DX
  002f:056d  PUSH AX
  002f:056e  MOV AL,0x6
  002f:0570  PUSH AX
  002f:0571  MOV AL,0xff
  002f:0573  PUSH AX
  002f:0574  CALLF 0x0130:0002
  002f:0579  MOV word ptr [BP + -0xc],BX
  002f:057c  MOV word ptr [BP + -0xa],ES
  002f:057f  MOV AX,ES
  002f:0581  OR AX,BX
  002f:0583  JZ 0x002f:05a1
  002f:0585  LES BX,[BP + -0xc]
  002f:0588  PUSH ES
  002f:0589  PUSH BX
  002f:058a  MOV AX,0x12
  002f:058d  PUSH AX
  002f:058e  CALLF 0x01e2:0002
  002f:0593  MOV word ptr [BP + -0x8],BX
  002f:0596  MOV word ptr [BP + -0x6],ES
  002f:0599  MOV AX,word ptr [BP + -0xa]
  002f:059c  OR AX,word ptr [BP + -0xc]
  002f:059f  JNZ 0x002f:05a7
  002f:05a1  MOV AX,0xfeda
  002f:05a4  JMP 0x002f:064c
  002f:05a7  MOV word ptr [BP + -0xe],0x0
  002f:05ac  LES BX,[BP + 0x8]
  002f:05af  PUSH ES
  002f:05b0  PUSH BX
  002f:05b1  MOV AX,0x0
  002f:05b4  MOV DX,AX
  002f:05b6  PUSH DX
  002f:05b7  PUSH AX
  002f:05b8  MOV AL,0x1
  002f:05ba  PUSH AX
  002f:05bb  MOV AL,0xff
  002f:05bd  PUSH AX
  002f:05be  CALLF 0x0130:0002
  002f:05c3  MOV word ptr [BP + -0x4],BX
  002f:05c6  MOV word ptr [BP + -0x2],ES
  002f:05c9  LES BX,[BP + -0xc]
  002f:05cc  MOV AX,word ptr ES:[BX + 0x10]
  002f:05d0  CMP AX,word ptr [BP + -0xe]
  002f:05d3  JA 0x002f:05dd
  002f:05d5  MOV AX,word ptr [BP + -0x2]
  002f:05d8  OR AX,word ptr [BP + -0x4]
  002f:05db  JZ 0x002f:0649
  002f:05dd  MOV AX,word ptr [BP + -0xe]
  002f:05e0  MOV CX,0xe
  002f:05e3  MUL CX
  002f:05e5  MOV SI,AX
  002f:05e7  LES BX,[BP + -0x8]
  002f:05ea  CMP byte ptr ES:[BX + SI + 0x4],0x6
  002f:05ef  JNZ 0x002f:060b
  002f:05f1  MOV byte ptr ES:[BX + SI + 0x4],0x5
  002f:05f6  LES BX,[BP + 0xc]
  002f:05f9  PUSH ES
  002f:05fa  PUSH BX
  002f:05fb  LES BX,[BP + 0x8]
  002f:05fe  PUSH ES
  002f:05ff  PUSH BX
  002f:0600  PUSH word ptr [BP + -0xe]
  002f:0603  MOV AL,0xff
  002f:0605  PUSH AX
  002f:0606  CALLF 0x01da:0002
  002f:060b  MOV AX,word ptr [BP + -0xe]
  002f:060e  MOV CX,0xe
  002f:0611  MUL CX
  002f:0613  MOV SI,AX
  002f:0615  LES BX,[BP + -0x8]
  002f:0618  CMP byte ptr ES:[BX + SI + 0xb],0x6
  002f:061d  JNZ 0x002f:0639
  002f:061f  MOV byte ptr ES:[BX + SI + 0xb],0x5
  002f:0624  LES BX,[BP + 0xc]
  002f:0627  PUSH ES
  002f:0628  PUSH BX
  002f:0629  LES BX,[BP + 0x8]
  002f:062c  PUSH ES
  002f:062d  PUSH BX
  002f:062e  PUSH word ptr [BP + -0xe]
  002f:0631  MOV AL,0x0
  002f:0633  PUSH AX
  002f:0634  CALLF 0x01da:0002
  002f:0639  INC word ptr [BP + -0xe]
  002f:063c  LES BX,[BP + 0x8]
  002f:063f  PUSH ES
  002f:0640  PUSH BX
  002f:0641  LES BX,[BP + -0x4]
  002f:0644  PUSH ES
  002f:0645  PUSH BX
  002f:0646  JMP 0x002f:05b8
  002f:0649  MOV AX,0x2
  002f:064c  MOV SP,BP
  002f:064e  POP BP
  002f:064f  POP DS
  002f:0650  RETF 0x8

DEFNDT_03_APR_84_0653:
  002f:0653  PUSH DS
  002f:0654  MOV DS,word ptr CS:[0x0]
  002f:0659  PUSH BP
  002f:065a  MOV BP,SP
  002f:065c  SUB SP,0x12
  002f:065f  LES BX,[BP + 0xc]
  002f:0662  LES AX,ES:[BX + 0x24]
  002f:0666  MOV word ptr [BP + -0x8],AX
  002f:0669  MOV word ptr [BP + -0x6],ES
  002f:066c  LES BX,[BP + 0xc]
  002f:066f  LES BX,ES:[BX + 0x2]
  002f:0673  MOV word ptr [BP + -0x4],BX
  002f:0676  MOV word ptr [BP + -0x2],ES
  002f:0679  LES BX,ES:[BX + 0x7a]
  002f:067d  MOV word ptr [BP + -0xc],BX
  002f:0680  MOV word ptr [BP + -0xa],ES
  002f:0683  MOV word ptr ES:[BX + 0xc],0xffff
  002f:0689  MOV AX,0x0
  002f:068c  MOV DX,AX
  002f:068e  MOV word ptr [BP + -0x10],AX
  002f:0691  MOV word ptr [BP + -0xe],DX
  002f:0694  PUSH ES
  002f:0695  PUSH BX
  002f:0696  LES SI,[BP + -0x8]
  002f:0699  MOV DI,word ptr ES:[SI + 0x6]
  002f:069d  MOV BX,SI
  002f:069f  LEA AX,[BX + DI + 0x8]
  002f:06a2  PUSH ES
  002f:06a3  PUSH AX
  002f:06a4  LES BX,[BP + -0x8]
  002f:06a7  MOV AX,word ptr ES:[BX + 0x2]
  002f:06ab  PUSH AX
  002f:06ac  PUSH AX
  002f:06ad  LEA AX,[BP + -0x10]
  002f:06b0  PUSH SS
  002f:06b1  PUSH AX
  002f:06b2  CALLF 0x01f9:0090
  002f:06b7  MOV word ptr [BP + -0x12],AX
  002f:06ba  CMP AX,-0x1
  002f:06bd  JG 0x002f:06c4
  002f:06bf  MOV AX,0xfe8c
  002f:06c2  JMP 0x002f:06e7
  002f:06c4  LES BX,[BP + -0x10]
  002f:06c7  PUSH ES
  002f:06c8  PUSH BX
  002f:06c9  LES BX,[BP + -0xc]
  002f:06cc  PUSH word ptr ES:[BX + 0x4]
  002f:06d0  CALLF 0x01e2:0002
  002f:06d5  MOV word ptr [BP + -0x10],BX
  002f:06d8  MOV word ptr [BP + -0xe],ES
  002f:06db  MOV AL,byte ptr ES:[BX]
  002f:06de  LES BX,[BP + 0x8]
  002f:06e1  MOV byte ptr ES:[BX],AL
  002f:06e4  MOV AX,0x2
  002f:06e7  MOV SP,BP
  002f:06e9  POP BP
  002f:06ea  POP DS
  002f:06eb  RETF 0x8

DEFNDT_03_APR_84_06ee:
  002f:06ee  PUSH DS
  002f:06ef  MOV DS,word ptr CS:[0x0]
  002f:06f4  PUSH BP
  002f:06f5  MOV BP,SP
  002f:06f7  SUB SP,0x1e
  002f:06fa  LES BX,[BP + 0xc]
  002f:06fd  LES BX,ES:[BX + 0x2]
  002f:0701  MOV word ptr [BP + -0x4],BX
  002f:0704  MOV word ptr [BP + -0x2],ES
  002f:0707  CMP byte ptr ES:[BX + 0x3],0x1
  002f:070c  JZ 0x002f:0711
  002f:070e  JMP 0x002f:07b7
  002f:0711  CMP byte ptr [BP + 0xa],0xff
  002f:0715  JNZ 0x002f:071a
  002f:0717  JMP 0x002f:07b7
  002f:071a  MOV word ptr [BP + -0x6],0x14
  002f:071f  LES BX,[BP + 0xc]
  002f:0722  PUSH ES
  002f:0723  PUSH BX
  002f:0724  PUSH word ptr [BP + 0xa]
  002f:0727  LEA AX,[BP + -0x1e]
  002f:072a  PUSH SS
  002f:072b  PUSH AX
  002f:072c  LEA AX,[BP + -0x6]
  002f:072f  PUSH SS
  002f:0730  PUSH AX
  002f:0731  CALLF 0x0124:0002
  002f:0736  MOV word ptr [BP + -0xa],AX
  002f:0739  CMP AX,-0x1
  002f:073c  JLE 0x002f:07b7
  002f:073e  LES BX,[BP + -0x4]
  002f:0741  LES BX,ES:[BX + 0x6a]
  002f:0745  PUSH ES
  002f:0746  PUSH BX
  002f:0747  PUSH word ptr [BP + -0x6]
  002f:074a  LEA AX,[BP + -0x8]
  002f:074d  PUSH SS
  002f:074e  PUSH AX
  002f:074f  LEA AX,[BP + -0x1e]
  002f:0752  PUSH SS
  002f:0753  PUSH AX
  002f:0754  CALLF 0x01f4:002d
  002f:0759  MOV word ptr [BP + -0xa],AX
  002f:075c  CMP word ptr [BP + 0x8],-0x1
  002f:0760  JZ 0x002f:0779
  002f:0762  LES BX,[BP + -0x4]
  002f:0765  LES BX,ES:[BX + 0x6a]
  002f:0769  PUSH ES
  002f:076a  PUSH BX
  002f:076b  MOV AX,0x6
  002f:076e  PUSH AX
  002f:076f  LEA AX,[BP + -0x8]
  002f:0772  PUSH SS
  002f:0773  PUSH AX
  002f:0774  MOV AX,0x0
  002f:0777  JMP 0x002f:078e
  002f:0779  LES BX,[BP + -0x4]
  002f:077c  LES BX,ES:[BX + 0x6a]
  002f:0780  PUSH ES
  002f:0781  PUSH BX
  002f:0782  MOV AX,0x7
  002f:0785  PUSH AX
  002f:0786  LEA AX,[BP + -0x8]
  002f:0789  PUSH SS
  002f:078a  PUSH AX
  002f:078b  MOV AX,0x6
  002f:078e  PUSH DS
  002f:078f  PUSH AX
  002f:0790  CALLF 0x01f4:002d
  002f:0795  MOV word ptr [BP + -0xa],AX
  002f:0798  LES BX,[BP + -0x4]
  002f:079b  LES BX,ES:[BX + 0x6a]
  002f:079f  PUSH ES
  002f:07a0  PUSH BX
  002f:07a1  MOV AX,0x2
  002f:07a4  PUSH AX
  002f:07a5  LEA AX,[BP + -0x8]
  002f:07a8  PUSH SS
  002f:07a9  PUSH AX
  002f:07aa  MOV AX,0xd
  002f:07ad  PUSH DS
  002f:07ae  PUSH AX
  002f:07af  CALLF 0x01f4:002d
  002f:07b4  MOV word ptr [BP + -0xa],AX
  002f:07b7  MOV SP,BP
  002f:07b9  POP BP
  002f:07ba  POP DS
  002f:07bb  RETF 0x8

DEFNDT_03_APR_84_07be:
  002f:07be  PUSH DS
  002f:07bf  MOV DS,word ptr CS:[0x0]
  002f:07c4  PUSH BP
  002f:07c5  MOV BP,SP
  002f:07c7  PUSH CX
  002f:07c8  LES BX,[BP + 0x14]
  002f:07cb  PUSH ES
  002f:07cc  PUSH BX
  002f:07cd  LES BX,[BP + 0x10]
  002f:07d0  PUSH ES
  002f:07d1  PUSH BX
  002f:07d2  PUSH word ptr [BP + 0xe]
  002f:07d5  PUSH word ptr [BP + 0xc]
  002f:07d8  CALLF 0x0130:0002
  002f:07dd  MOV word ptr [BP + 0x10],BX
  002f:07e0  MOV word ptr [BP + 0x12],ES
  002f:07e3  LES AX,[BP + 0x10]
  002f:07e6  MOV DI,ES
  002f:07e8  OR DI,AX
  002f:07ea  JZ 0x002f:082c
  002f:07ec  MOV BX,AX
  002f:07ee  MOV AX,word ptr ES:[BX + 0x14]
  002f:07f2  MUL word ptr ES:[BX + 0x12]
  002f:07f6  SHL AX,0x1
  002f:07f8  MOV SI,AX
  002f:07fa  MOV AX,word ptr ES:[BX + SI + 0x16]
  002f:07fe  MOV word ptr [BP + -0x2],AX
  002f:0801  CMP byte ptr [BP + 0x8],0x0
  002f:0805  JNZ 0x002f:080c
  002f:0807  CMP AX,-0x1
  002f:080a  JZ 0x002f:0831
  002f:080c  CMP byte ptr [BP + 0x8],0xff
  002f:0810  JNZ 0x002f:07c8
  002f:0812  MOV AX,word ptr [BP + -0x2]
  002f:0815  MOV CX,0xffff
  002f:0818  CMP AX,CX
  002f:081a  JZ 0x002f:07c8
  002f:081c  MOV DX,word ptr [BP + 0xa]
  002f:081f  CMP DX,AX
  002f:0821  JZ 0x002f:0827
  002f:0823  CMP DX,CX
  002f:0825  JNZ 0x002f:07c8
  002f:0827  LES BX,[BP + 0x10]
  002f:082a  JMP 0x002f:0831
  002f:082c  MOV BX,0x0
  002f:082f  MOV BX,ES
  002f:0831  MOV SP,BP
  002f:0833  POP BP
  002f:0834  POP DS
  002f:0835  RETF 0x10

DEFNDT_03_APR_84_0838:
  002f:0838  PUSH DS
  002f:0839  MOV DS,word ptr CS:[0x0]
  002f:083e  PUSH BP
  002f:083f  MOV BP,SP
  002f:0841  SUB SP,0x8
  002f:0844  LES BX,[BP + 0x1a]
  002f:0847  LES AX,ES:[BX + 0x2]
  002f:084b  MOV word ptr [BP + -0x8],AX
  002f:084e  MOV word ptr [BP + -0x6],ES
  002f:0851  MOV AX,0x0
  002f:0854  MOV DX,AX
  002f:0856  MOV word ptr [BP + -0x4],AX
  002f:0859  MOV word ptr [BP + -0x2],DX
  002f:085c  LES BX,[BP + 0x16]
  002f:085f  PUSH ES
  002f:0860  PUSH BX
  002f:0861  LES BX,[BP + -0x4]
  002f:0864  PUSH ES
  002f:0865  PUSH BX
  002f:0866  PUSH word ptr [BP + 0x14]
  002f:0869  PUSH word ptr [BP + 0x12]
  002f:086c  PUSH word ptr [BP + 0xa]
  002f:086f  PUSH word ptr [BP + 0x8]
  002f:0872  CALLF 0x002f:07be
  002f:0877  MOV word ptr [BP + -0x4],BX
  002f:087a  MOV word ptr [BP + -0x2],ES
  002f:087d  MOV AX,ES
  002f:087f  OR AX,BX
  002f:0881  JNZ 0x002f:08b9
  002f:0883  CMP byte ptr [BP + 0x10],0xff
  002f:0887  JZ 0x002f:0893
  002f:0889  LES BX,[BP + -0x8]
  002f:088c  CMP byte ptr ES:[BX + 0x3],0x1
  002f:0891  JZ 0x002f:08b2
  002f:0893  LES BX,[BP + 0x16]
  002f:0896  PUSH ES
  002f:0897  PUSH BX
  002f:0898  MOV AX,0x0
  002f:089b  MOV DX,AX
  002f:089d  PUSH DX
  002f:089e  PUSH AX
  002f:089f  PUSH word ptr [BP + 0x14]
  002f:08a2  PUSH word ptr [BP + 0x12]
  002f:08a5  PUSH word ptr [BP + 0xa]
  002f:08a8  PUSH word ptr [BP + 0x8]
  002f:08ab  CALLF 0x002f:07be
  002f:08b0  JMP 0x002f:08d9
  002f:08b2  MOV BX,0x0
  002f:08b5  MOV BX,ES
  002f:08b7  JMP 0x002f:08d9
  002f:08b9  LES BX,[BP + -0x4]
  002f:08bc  PUSH ES
  002f:08bd  PUSH BX
  002f:08be  LES BX,[BP + 0x1a]
  002f:08c1  PUSH ES
  002f:08c2  PUSH BX
  002f:08c3  LES BX,[BP + 0xc]
  002f:08c6  PUSH word ptr ES:[BX]
  002f:08c9  PUSH word ptr ES:[BX + 0x2]
  002f:08cd  CALLF 0x012e:019c
  002f:08d2  CMP AL,0xff
  002f:08d4  JNZ 0x002f:085c
  002f:08d6  LES BX,[BP + -0x4]
  002f:08d9  MOV SP,BP
  002f:08db  POP BP
  002f:08dc  POP DS
  002f:08dd  RETF 0x16

DEFNDT_03_APR_84_08e0:
  002f:08e0  PUSH DS
  002f:08e1  MOV DS,word ptr CS:[0x0]
  002f:08e6  PUSH BP
  002f:08e7  MOV BP,SP
  002f:08e9  SUB SP,0xe
  002f:08ec  LES AX,[BP + 0x10]
  002f:08ef  PUSH ES
  002f:08f0  PUSH AX
  002f:08f1  MOV BX,AX
  002f:08f3  PUSH word ptr ES:[BX + 0x1]
  002f:08f7  CALLF 0x01e2:0002
  002f:08fc  MOV word ptr [BP + -0xc],BX
  002f:08ff  MOV word ptr [BP + -0xa],ES
  002f:0902  LES BX,[BP + 0x14]
  002f:0905  PUSH ES
  002f:0906  PUSH BX
  002f:0907  LES BX,[BP + -0xc]
  002f:090a  PUSH word ptr ES:[BX + 0xe]
  002f:090e  CALLF 0x00fa:0002
  002f:0913  MOV word ptr [BP + -0x8],BX
  002f:0916  MOV word ptr [BP + -0x6],ES
  002f:0919  MOV AX,ES
  002f:091b  OR AX,BX
  002f:091d  JNZ 0x002f:0924
  002f:091f  MOV AX,0xfe9c
  002f:0922  JMP 0x002f:0992
  002f:0924  LES BX,[BP + -0x8]
  002f:0927  PUSH ES
  002f:0928  PUSH BX
  002f:0929  MOV AX,0xc
  002f:092c  PUSH AX
  002f:092d  CALLF 0x01e2:0002
  002f:0932  MOV word ptr [BP + -0x4],BX
  002f:0935  MOV word ptr [BP + -0x2],ES
  002f:0938  MOV word ptr [BP + -0xe],0x0
  002f:093d  LES BX,[BP + -0x8]
  002f:0940  MOV AX,word ptr [BP + -0xe]
  002f:0943  CMP word ptr ES:[BX + 0x4],AX
  002f:0947  JBE 0x002f:098f
  002f:0949  MOV CX,0x13
  002f:094c  MUL CX
  002f:094e  LES BX,[BP + -0xc]
  002f:0951  MOV DX,word ptr ES:[BX + 0xa]
  002f:0955  MOV SI,AX
  002f:0957  LES BX,[BP + -0x4]
  002f:095a  ADD DX,word ptr ES:[BX + SI]
  002f:095d  LES DI,[BP + 0xc]
  002f:0960  CMP DX,word ptr ES:[DI]
  002f:0963  JNZ 0x002f:098a
  002f:0965  LES BX,[BP + -0xc]
  002f:0968  MOV CX,word ptr ES:[BX + 0xc]
  002f:096c  LES BX,[BP + -0x4]
  002f:096f  ADD CX,word ptr ES:[BX + SI + 0x2]
  002f:0973  LES BX,[BP + 0xc]
  002f:0976  CMP CX,word ptr ES:[BX + 0x2]
  002f:097a  JNZ 0x002f:098a
  002f:097c  MOV AX,word ptr [BP + -0xe]
  002f:097f  LES BX,[BP + 0x8]
  002f:0982  MOV word ptr ES:[BX],AX
  002f:0985  MOV AX,0x2
  002f:0988  JMP 0x002f:0992
  002f:098a  INC word ptr [BP + -0xe]
  002f:098d  JMP 0x002f:093d
  002f:098f  MOV AX,0xfedb
  002f:0992  MOV SP,BP
  002f:0994  POP BP
  002f:0995  POP DS
  002f:0996  RETF 0x10
