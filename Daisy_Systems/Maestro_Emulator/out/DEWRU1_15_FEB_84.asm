
DEWRU1_15_FEB_84_0002:
  00af:0002  PUSH DS
  00af:0003  MOV DS,word ptr CS:[0x0]
  00af:0008  PUSH BP
  00af:0009  MOV BP,SP
  00af:000b  PUSH CX
  00af:000c  MOV AL,0x1
  00af:000e  LES BX,[BP + 0xe]
  00af:0011  MOV byte ptr ES:[BX],AL
  00af:0014  LES BX,[BP + 0xe]
  00af:0017  MOV word ptr ES:[BX + 0x1],0x13
  00af:001d  LES BX,[BP + 0xe]
  00af:0020  MOV byte ptr ES:[BX + 0x3],AL
  00af:0024  LES BX,[BP + 0xe]
  00af:0027  MOV byte ptr ES:[BX + 0x4],0x0
  00af:002c  MOV AL,byte ptr [BP + 0x8]
  00af:002f  RCR AL,0x1
  00af:0031  JNC 0x00af:0068
  00af:0033  LES BX,[BP + 0xe]
  00af:0036  MOV word ptr ES:[BX + 0x5],0x8
  00af:003c  LES BX,[BP + 0x12]
  00af:003f  PUSH ES
  00af:0040  PUSH BX
  00af:0041  MOV AX,0x0
  00af:0044  PUSH DS
  00af:0045  PUSH AX
  00af:0046  MOV AL,0x57
  00af:0048  PUSH AX
  00af:0049  LES BX,[BP + 0xe]
  00af:004c  LEA AX,[BX + 0x7]
  00af:004f  PUSH ES
  00af:0050  PUSH AX
  00af:0051  CALLF 0x0019:0239
  00af:0056  MOV word ptr [BP + -0x2],AX
  00af:0059  CMP AX,-0x1
  00af:005c  JLE 0x00af:0091
  00af:005e  LES BX,[BP + 0x12]
  00af:0061  PUSH ES
  00af:0062  PUSH BX
  00af:0063  MOV AX,0xf
  00af:0066  JMP 0x00af:009b
  00af:0068  LES BX,[BP + 0xe]
  00af:006b  MOV word ptr ES:[BX + 0x5],0x10
  00af:0071  LES BX,[BP + 0x12]
  00af:0074  PUSH ES
  00af:0075  PUSH BX
  00af:0076  MOV AX,0x1e
  00af:0079  PUSH DS
  00af:007a  PUSH AX
  00af:007b  MOV AL,0x57
  00af:007d  PUSH AX
  00af:007e  LES BX,[BP + 0xe]
  00af:0081  LEA AX,[BX + 0x7]
  00af:0084  PUSH ES
  00af:0085  PUSH AX
  00af:0086  CALLF 0x0019:0239
  00af:008b  MOV word ptr [BP + -0x2],AX
  00af:008e  CMP AX,-0x1
  00af:0091  JLE 0x00af:0107
  00af:0093  LES BX,[BP + 0x12]
  00af:0096  PUSH ES
  00af:0097  PUSH BX
  00af:0098  MOV AX,0x2d
  00af:009b  PUSH DS
  00af:009c  PUSH AX
  00af:009d  MOV AL,0x42
  00af:009f  PUSH AX
  00af:00a0  LES BX,[BP + 0xe]
  00af:00a3  LEA AX,[BX + 0x11]
  00af:00a6  PUSH ES
  00af:00a7  PUSH AX
  00af:00a8  CALLF 0x0019:0239
  00af:00ad  MOV word ptr [BP + -0x2],AX
  00af:00b0  MOV AX,word ptr [BP + -0x2]
  00af:00b3  CMP AX,-0x1
  00af:00b6  JLE 0x00af:0107
  00af:00b8  LES BX,[BP + 0xe]
  00af:00bb  MOV byte ptr ES:[BX + 0x9],0x0
  00af:00c0  LES BX,[BP + 0xe]
  00af:00c3  MOV byte ptr ES:[BX + 0xe],0x1
  00af:00c8  LES BX,[BP + 0xe]
  00af:00cb  MOV word ptr ES:[BX + 0xf],0x5
  00af:00d1  LES BX,[BP + 0xa]
  00af:00d4  MOV AX,word ptr ES:[BX]
  00af:00d7  LES BX,[BP + 0xe]
  00af:00da  MOV word ptr ES:[BX + 0xa],AX
  00af:00de  LES BX,[BP + 0xa]
  00af:00e1  MOV AX,word ptr ES:[BX + 0x2]
  00af:00e5  LES BX,[BP + 0xe]
  00af:00e8  MOV word ptr ES:[BX + 0xc],AX
  00af:00ec  LES BX,[BP + 0xe]
  00af:00ef  PUSH ES
  00af:00f0  PUSH BX
  00af:00f1  MOV AX,0x12
  00af:00f4  PUSH AX
  00af:00f5  CALLF 0x01e2:0002
  00af:00fa  MOV word ptr [BP + 0xe],BX
  00af:00fd  MOV word ptr [BP + 0x10],ES
  00af:0100  MOV byte ptr ES:[BX],0x4
  00af:0104  MOV AX,0x2
  00af:0107  MOV SP,BP
  00af:0109  POP BP
  00af:010a  POP DS
  00af:010b  RETF 0xe

DEWRU1_15_FEB_84_010e:
  00af:010e  PUSH DS
  00af:010f  MOV DS,word ptr CS:[0x0]
  00af:0114  PUSH BP
  00af:0115  MOV BP,SP
  00af:0117  LES BX,[BP + 0xc]
  00af:011a  LES AX,ES:[BX + 0x38]
  00af:011e  PUSH ES
  00af:011f  LES BX,[BP + 0x8]
  00af:0122  MOV word ptr ES:[BX],AX
  00af:0125  POP DX
  00af:0126  MOV word ptr ES:[BX + 0x2],DX
  00af:012a  MOV AX,0x0
  00af:012d  MOV DX,AX
  00af:012f  LES BX,[BP + 0x8]
  00af:0132  MOV word ptr ES:[BX + 0x20],AX
  00af:0136  MOV word ptr ES:[BX + 0x22],DX
  00af:013a  LES BX,[BP + 0x8]
  00af:013d  MOV word ptr ES:[BX + 0x24],AX
  00af:0141  MOV word ptr ES:[BX + 0x26],DX
  00af:0145  LES BX,[BP + 0x8]
  00af:0148  MOV word ptr ES:[BX + 0xc],AX
  00af:014c  MOV word ptr ES:[BX + 0xe],DX
  00af:0150  LES BX,[BP + 0x8]
  00af:0153  MOV word ptr ES:[BX + 0x4],AX
  00af:0157  MOV word ptr ES:[BX + 0x6],DX
  00af:015b  LES BX,[BP + 0x8]
  00af:015e  MOV word ptr ES:[BX + 0x8],AX
  00af:0162  MOV word ptr ES:[BX + 0xa],DX
  00af:0166  MOV CL,0x0
  00af:0168  LES BX,[BP + 0x8]
  00af:016b  MOV byte ptr ES:[BX + 0x10],CL
  00af:016f  LES BX,[BP + 0x8]
  00af:0172  MOV byte ptr ES:[BX + 0x14],CL
  00af:0176  LES BX,[BP + 0x8]
  00af:0179  MOV byte ptr ES:[BX + 0x11],CL
  00af:017d  LES BX,[BP + 0x8]
  00af:0180  MOV byte ptr ES:[BX + 0x12],CL
  00af:0184  LES BX,[BP + 0x8]
  00af:0187  MOV byte ptr ES:[BX + 0x13],CL
  00af:018b  LES BX,[BP + 0x8]
  00af:018e  MOV byte ptr ES:[BX + 0x15],CL
  00af:0192  LES BX,[BP + 0x8]
  00af:0195  MOV byte ptr ES:[BX + 0x16],CL
  00af:0199  LES BX,[BP + 0x8]
  00af:019c  MOV word ptr ES:[BX + 0x17],0x4
  00af:01a2  MOV CH,0x0
  00af:01a4  LES BX,[BP + 0x8]
  00af:01a7  MOV word ptr ES:[BX + 0x36],CX
  00af:01ab  LES BX,[BP + 0x8]
  00af:01ae  MOV word ptr ES:[BX + 0x46],CX
  00af:01b2  LES BX,[BP + 0x8]
  00af:01b5  MOV word ptr ES:[BX + 0x44],CX
  00af:01b9  LES BX,[BP + 0x8]
  00af:01bc  MOV word ptr ES:[BX + 0x38],AX
  00af:01c0  MOV word ptr ES:[BX + 0x3a],DX
  00af:01c4  LES BX,[BP + 0x8]
  00af:01c7  MOV word ptr ES:[BX + 0x3c],AX
  00af:01cb  MOV word ptr ES:[BX + 0x3e],DX
  00af:01cf  LES BX,[BP + 0x8]
  00af:01d2  MOV word ptr ES:[BX + 0x40],AX
  00af:01d6  MOV word ptr ES:[BX + 0x42],DX
  00af:01da  LES BX,[BP + 0x8]
  00af:01dd  MOV byte ptr ES:[BX + 0x29],CL
  00af:01e1  LES BX,[BP + 0x8]
  00af:01e4  MOV byte ptr ES:[BX + 0x28],CL
  00af:01e8  LES BX,[BP + 0x8]
  00af:01eb  MOV word ptr ES:[BX + 0x2a],CX
  00af:01ef  LES BX,[BP + 0x8]
  00af:01f2  MOV byte ptr ES:[BX + 0x2d],CL
  00af:01f6  LES BX,[BP + 0x8]
  00af:01f9  MOV byte ptr ES:[BX + 0x2c],CL
  00af:01fd  LES BX,[BP + 0x8]
  00af:0200  MOV word ptr ES:[BX + 0x30],CX
  00af:0204  LES BX,[BP + 0x8]
  00af:0207  MOV word ptr ES:[BX + 0x2e],CX
  00af:020b  LES BX,[BP + 0x8]
  00af:020e  MOV word ptr ES:[BX + 0x34],CX
  00af:0212  LES BX,[BP + 0x8]
  00af:0215  MOV word ptr ES:[BX + 0x32],CX
  00af:0219  POP BP
  00af:021a  POP DS
  00af:021b  RETF 0x8

DEWRU1_15_FEB_84_021e:
  00af:021e  PUSH DS
  00af:021f  MOV DS,word ptr CS:[0x0]
  00af:0224  PUSH BP
  00af:0225  MOV BP,SP
  00af:0227  SUB SP,0xa
  00af:022a  MOV word ptr [BP + -0x6],0x2
  00af:022f  LES BX,[BP + 0xc]
  00af:0232  PUSH ES
  00af:0233  PUSH BX
  00af:0234  MOV AL,0x1
  00af:0236  PUSH AX
  00af:0237  CALLF 0x006d:043f
  00af:023c  LES BX,[BP + 0x8]
  00af:023f  CMP byte ptr ES:[BX + 0x10],0xff
  00af:0244  JNZ 0x00af:02a7
  00af:0246  LES BX,[BP + 0xc]
  00af:0249  PUSH ES
  00af:024a  PUSH BX
  00af:024b  CALLF 0x010e:0002
  00af:0250  MOV word ptr [BP + -0x6],AX
  00af:0253  CMP AX,-0x1
  00af:0256  JG 0x00af:0263
  00af:0258  LES BX,[BP + 0xc]
  00af:025b  PUSH ES
  00af:025c  PUSH BX
  00af:025d  PUSH AX
  00af:025e  CALLF 0x0182:0002
  00af:0263  LES BX,[BP + 0xc]
  00af:0266  PUSH ES
  00af:0267  PUSH BX
  00af:0268  LES BX,[BP + 0x8]
  00af:026b  LES BX,ES:[BX + 0x24]
  00af:026f  PUSH ES
  00af:0270  PUSH BX
  00af:0271  LES BX,[BP + 0x8]
  00af:0274  LES BX,ES:[BX + 0x20]
  00af:0278  PUSH ES
  00af:0279  PUSH BX
  00af:027a  CALLF 0x0160:00cb
  00af:027f  MOV word ptr [BP + -0x6],AX
  00af:0282  LES BX,[BP + 0x8]
  00af:0285  LES BX,ES:[BX + 0x4]
  00af:0289  PUSH ES
  00af:028a  PUSH BX
  00af:028b  CALLF 0x0170:0002
  00af:0290  LES BX,[BP + 0xc]
  00af:0293  PUSH ES
  00af:0294  PUSH BX
  00af:0295  LES BX,[BP + 0x8]
  00af:0298  LES BX,ES:[BX + 0x4]
  00af:029c  PUSH ES
  00af:029d  PUSH BX
  00af:029e  MOV AX,0xfffe
  00af:02a1  PUSH AX
  00af:02a2  CALLF 0x0112:0002
  00af:02a7  LES BX,[BP + 0x8]
  00af:02aa  CMP byte ptr ES:[BX + 0x11],0xff
  00af:02af  JNZ 0x00af:02be
  00af:02b1  LES BX,[BP + 0xc]
  00af:02b4  PUSH ES
  00af:02b5  PUSH BX
  00af:02b6  MOV AL,0x0
  00af:02b8  PUSH AX
  00af:02b9  CALLF 0x006d:043f
  00af:02be  LES BX,[BP + 0x8]
  00af:02c1  CMP word ptr ES:[BX + 0x36],0x0
  00af:02c6  JZ 0x00af:02e5
  00af:02c8  LES BX,[BP + 0xc]
  00af:02cb  PUSH ES
  00af:02cc  PUSH BX
  00af:02cd  CALLF 0x010e:0002
  00af:02d2  MOV word ptr [BP + -0x6],AX
  00af:02d5  CMP AX,-0x1
  00af:02d8  JG 0x00af:02e5
  00af:02da  LES BX,[BP + 0xc]
  00af:02dd  PUSH ES
  00af:02de  PUSH BX
  00af:02df  PUSH AX
  00af:02e0  CALLF 0x0182:0002
  00af:02e5  LES BX,[BP + 0x8]
  00af:02e8  MOV AL,0xff
  00af:02ea  CMP byte ptr ES:[BX + 0x15],AL
  00af:02ee  JZ 0x00af:02f6
  00af:02f0  CMP byte ptr ES:[BX + 0x29],AL
  00af:02f4  JNZ 0x00af:031b
  00af:02f6  LES BX,[BP + 0x8]
  00af:02f9  LES BX,ES:[BX + 0x4]
  00af:02fd  PUSH ES
  00af:02fe  PUSH BX
  00af:02ff  CALLF 0x0170:0002
  00af:0304  LES BX,[BP + 0xc]
  00af:0307  PUSH ES
  00af:0308  PUSH BX
  00af:0309  LES BX,[BP + 0x8]
  00af:030c  LES BX,ES:[BX + 0x4]
  00af:0310  PUSH ES
  00af:0311  PUSH BX
  00af:0312  MOV AX,0xfffe
  00af:0315  PUSH AX
  00af:0316  CALLF 0x0112:0002
  00af:031b  LES BX,[BP + 0x8]
  00af:031e  MOV AL,byte ptr ES:[BX + 0x16]
  00af:0322  MOV byte ptr [BP + -0x9],AL
  00af:0325  MOV AX,word ptr ES:[BX + 0x17]
  00af:0329  MOV word ptr [BP + -0x8],AX
  00af:032c  LES BX,[BP + 0xc]
  00af:032f  PUSH ES
  00af:0330  PUSH BX
  00af:0331  LES BX,[BP + 0x8]
  00af:0334  PUSH ES
  00af:0335  PUSH BX
  00af:0336  CALLF 0x00af:010e
  00af:033b  MOV AL,byte ptr [BP + -0x9]
  00af:033e  LES BX,[BP + 0x8]
  00af:0341  MOV byte ptr ES:[BX + 0x16],AL
  00af:0345  MOV AX,word ptr [BP + -0x8]
  00af:0348  LES BX,[BP + 0x8]
  00af:034b  MOV word ptr ES:[BX + 0x17],AX
  00af:034f  MOV AX,word ptr [BP + -0x6]
  00af:0352  MOV SP,BP
  00af:0354  POP BP
  00af:0355  POP DS
  00af:0356  RETF 0x8

DEWRU1_15_FEB_84_0359:
  00af:0359  PUSH DS
  00af:035a  MOV DS,word ptr CS:[0x0]
  00af:035f  PUSH BP
  00af:0360  MOV BP,SP
  00af:0362  SUB SP,0x24
  00af:0365  LES BX,[BP + 0x8]
  00af:0368  LES AX,ES:[BX + 0x38]
  00af:036c  MOV word ptr [BP + -0xc],AX
  00af:036f  MOV word ptr [BP + -0xa],ES
  00af:0372  LES BX,[BP + 0x8]
  00af:0375  LES AX,ES:[BX + 0x3c]
  00af:0379  MOV word ptr [BP + -0x8],AX
  00af:037c  MOV word ptr [BP + -0x6],ES
  00af:037f  LES BX,[BP + 0x8]
  00af:0382  LES AX,ES:[BX]
  00af:0385  MOV word ptr [BP + -0x4],AX
  00af:0388  MOV word ptr [BP + -0x2],ES
  00af:038b  MOV AL,0x0
  00af:038d  MOV byte ptr [BP + -0x23],AL
  00af:0390  MOV byte ptr [BP + -0x24],AL
  00af:0393  MOV AL,byte ptr [BP + -0x24]
  00af:0396  CMP AL,0x2
  00af:0398  JA 0x00af:03e4
  00af:039a  MOV AH,0x0
  00af:039c  SHL AX,0x1
  00af:039e  SHL AX,0x1
  00af:03a0  MOV SI,AX
  00af:03a2  LES AX,[BP + SI + -0xc]
  00af:03a5  MOV word ptr [BP + -0x1c],AX
  00af:03a8  MOV word ptr [BP + -0x1a],ES
  00af:03ab  MOV DI,ES
  00af:03ad  OR DI,AX
  00af:03af  JZ 0x00af:03df
  00af:03b1  PUSH ES
  00af:03b2  PUSH AX
  00af:03b3  MOV AX,0x12
  00af:03b6  PUSH AX
  00af:03b7  CALLF 0x01e2:0002
  00af:03bc  MOV word ptr [BP + -0x20],BX
  00af:03bf  MOV word ptr [BP + -0x1e],ES
  00af:03c2  CMP byte ptr ES:[BX],0x4
  00af:03c6  JZ 0x00af:03df
  00af:03c8  MOV AL,byte ptr [BP + -0x23]
  00af:03cb  MOV AH,0x0
  00af:03cd  SHL AX,0x1
  00af:03cf  SHL AX,0x1
  00af:03d1  MOV SI,AX
  00af:03d3  LES AX,[BP + -0x1c]
  00af:03d6  MOV word ptr [BP + SI + -0x18],AX
  00af:03d9  MOV word ptr [BP + SI + -0x16],ES
  00af:03dc  INC byte ptr [BP + -0x23]
  00af:03df  INC byte ptr [BP + -0x24]
  00af:03e2  JNZ 0x00af:0393
  00af:03e4  MOV AL,byte ptr [BP + -0x23]
  00af:03e7  MOV AH,0x0
  00af:03e9  LES BX,[BP + 0x8]
  00af:03ec  MOV word ptr ES:[BX + 0x36],AX
  00af:03f0  MOV AL,byte ptr [BP + -0x23]
  00af:03f3  OR AL,AL
  00af:03f5  JZ 0x00af:041c
  00af:03f7  LES BX,[BP + 0xc]
  00af:03fa  PUSH ES
  00af:03fb  PUSH BX
  00af:03fc  LEA CX,[BP + -0x18]
  00af:03ff  PUSH SS
  00af:0400  PUSH CX
  00af:0401  MOV AH,0x0
  00af:0403  PUSH AX
  00af:0404  CALLF 0x0110:00b5
  00af:0409  MOV word ptr [BP + -0x22],AX
  00af:040c  CMP AX,-0x1
  00af:040f  JG 0x00af:041c
  00af:0411  LES BX,[BP + 0xc]
  00af:0414  PUSH ES
  00af:0415  PUSH BX
  00af:0416  PUSH AX
  00af:0417  CALLF 0x0182:0002
  00af:041c  MOV SP,BP
  00af:041e  POP BP
  00af:041f  POP DS
  00af:0420  RETF 0x8

DEWRU1_15_FEB_84_0423:
  00af:0423  PUSH DS
  00af:0424  MOV DS,word ptr CS:[0x0]
  00af:0429  PUSH BP
  00af:042a  MOV BP,SP
  00af:042c  SUB SP,0x1c
  00af:042f  LES BX,[BP + 0xc]
  00af:0432  PUSH ES
  00af:0433  PUSH BX
  00af:0434  MOV AX,0xe
  00af:0437  PUSH AX
  00af:0438  CALLF 0x01e2:0002
  00af:043d  MOV word ptr [BP + -0x4],BX
  00af:0440  MOV word ptr [BP + -0x2],ES
  00af:0443  PUSH ES
  00af:0444  PUSH BX
  00af:0445  MOV AX,0x4
  00af:0448  PUSH AX
  00af:0449  CALLF 0x01e2:0002
  00af:044e  MOV word ptr [BP + -0x8],BX
  00af:0451  MOV word ptr [BP + -0x6],ES
  00af:0454  LES AX,[BP + -0x4]
  00af:0457  PUSH ES
  00af:0458  PUSH AX
  00af:0459  MOV BX,AX
  00af:045b  MOV AX,word ptr ES:[BX + 0x1]
  00af:045f  DEC AX
  00af:0460  PUSH AX
  00af:0461  CALLF 0x01e2:0002
  00af:0466  MOV word ptr [BP + -0xc],BX
  00af:0469  MOV word ptr [BP + -0xa],ES
  00af:046c  MOV word ptr [BP + -0xe],0x0
  00af:0471  LES BX,[BP + 0x8]
  00af:0474  MOV AX,word ptr ES:[BX]
  00af:0477  MOV word ptr [BP + -0x18],AX
  00af:047a  MOV AX,word ptr ES:[BX + 0x2]
  00af:047e  MOV word ptr [BP + -0x16],AX
  00af:0481  MOV AX,word ptr [BP + -0x8]
  00af:0484  CMP AX,word ptr [BP + -0xc]
  00af:0487  JC 0x00af:048c
  00af:0489  JMP 0x00af:057d
  00af:048c  LES BX,[BP + -0x8]
  00af:048f  CMP byte ptr ES:[BX],0x3
  00af:0493  JBE 0x00af:049b
  00af:0495  MOV AX,0xfe51
  00af:0498  JMP 0x00af:0580
  00af:049b  LES BX,[BP + -0x8]
  00af:049e  MOV BL,byte ptr ES:[BX]
  00af:04a1  MOV BH,0x0
  00af:04a3  SHL BX,0x1
  00af:04a5  JMP word ptr CS:[BX + 0x4aa]
  00af:04b2  MOV word ptr [BP + -0x14],0x1
  00af:04b7  LES BX,[BP + -0x8]
  00af:04ba  MOV AX,word ptr ES:[BX + 0x1]
  00af:04be  MOV word ptr [BP + -0x12],AX
  00af:04c1  LES BX,[BP + 0x10]
  00af:04c4  PUSH ES
  00af:04c5  PUSH BX
  00af:04c6  LEA AX,[BP + -0x18]
  00af:04c9  PUSH SS
  00af:04ca  PUSH AX
  00af:04cb  LEA AX,[BP + -0x1a]
  00af:04ce  PUSH SS
  00af:04cf  PUSH AX
  00af:04d0  CALLF 0x0180:0261
  00af:04d5  MOV word ptr [BP + -0x10],AX
  00af:04d8  LES BX,[BP + -0x8]
  00af:04db  MOV AX,word ptr ES:[BX + 0x1]
  00af:04df  ADD word ptr [BP + -0x18],AX
  00af:04e2  JMP 0x00af:055b
  00af:04e4  LES BX,[BP + -0x8]
  00af:04e7  MOV AX,word ptr ES:[BX + 0x1]
  00af:04eb  SUB word ptr [BP + -0x18],AX
  00af:04ee  MOV word ptr [BP + -0x14],0x1
  00af:04f3  MOV AX,word ptr ES:[BX + 0x1]
  00af:04f7  MOV word ptr [BP + -0x12],AX
  00af:04fa  JMP 0x00af:0544
  00af:04fc  LES BX,[BP + -0x8]
  00af:04ff  MOV AX,word ptr ES:[BX + 0x1]
  00af:0503  MOV word ptr [BP + -0x14],AX
  00af:0506  MOV word ptr [BP + -0x12],0x1
  00af:050b  LES BX,[BP + 0x10]
  00af:050e  PUSH ES
  00af:050f  PUSH BX
  00af:0510  LEA AX,[BP + -0x18]
  00af:0513  PUSH SS
  00af:0514  PUSH AX
  00af:0515  LEA AX,[BP + -0x1a]
  00af:0518  PUSH SS
  00af:0519  PUSH AX
  00af:051a  CALLF 0x0180:0261
  00af:051f  MOV word ptr [BP + -0x10],AX
  00af:0522  LES BX,[BP + -0x8]
  00af:0525  MOV AX,word ptr ES:[BX + 0x1]
  00af:0529  ADD word ptr [BP + -0x16],AX
  00af:052c  JMP 0x00af:055b
  00af:052e  LES BX,[BP + -0x8]
  00af:0531  MOV AX,word ptr ES:[BX + 0x1]
  00af:0535  SUB word ptr [BP + -0x16],AX
  00af:0538  MOV AX,word ptr ES:[BX + 0x1]
  00af:053c  MOV word ptr [BP + -0x14],AX
  00af:053f  MOV word ptr [BP + -0x12],0x1
  00af:0544  LES BX,[BP + 0x10]
  00af:0547  PUSH ES
  00af:0548  PUSH BX
  00af:0549  LEA AX,[BP + -0x18]
  00af:054c  PUSH SS
  00af:054d  PUSH AX
  00af:054e  LEA AX,[BP + -0x1a]
  00af:0551  PUSH SS
  00af:0552  PUSH AX
  00af:0553  CALLF 0x0180:0261
  00af:0558  MOV word ptr [BP + -0x10],AX
  00af:055b  MOV AX,word ptr [BP + -0x10]
  00af:055e  CMP AX,-0x1
  00af:0561  JLE 0x00af:0580
  00af:0563  INC word ptr [BP + -0xe]
  00af:0566  LES BX,[BP + -0x8]
  00af:0569  PUSH ES
  00af:056a  PUSH BX
  00af:056b  MOV AX,0x4
  00af:056e  PUSH AX
  00af:056f  CALLF 0x01e2:0002
  00af:0574  MOV word ptr [BP + -0x8],BX
  00af:0577  MOV word ptr [BP + -0x6],ES
  00af:057a  JMP 0x00af:0481
  00af:057d  MOV AX,0x2
  00af:0580  MOV SP,BP
  00af:0582  POP BP
  00af:0583  POP DS
  00af:0584  RETF 0xc

DEWRU1_15_FEB_84_0587:
  00af:0587  PUSH DS
  00af:0588  MOV DS,word ptr CS:[0x0]
  00af:058d  PUSH BP
  00af:058e  MOV BP,SP
  00af:0590  SUB SP,0x6
  00af:0593  LES BX,[BP + 0x14]
  00af:0596  PUSH ES
  00af:0597  PUSH BX
  00af:0598  MOV AX,0x12
  00af:059b  PUSH AX
  00af:059c  CALLF 0x01e2:0002
  00af:05a1  MOV word ptr [BP + -0x4],BX
  00af:05a4  MOV word ptr [BP + -0x2],ES
  00af:05a7  LES AX,[BP + 0x14]
  00af:05aa  PUSH ES
  00af:05ab  PUSH AX
  00af:05ac  MOV BX,AX
  00af:05ae  MOV AX,word ptr ES:[BX + 0x1]
  00af:05b2  DEC AX
  00af:05b3  PUSH AX
  00af:05b4  CALLF 0x01e2:0002
  00af:05b9  PUSH ES
  00af:05ba  LES SI,[BP + 0x8]
  00af:05bd  MOV word ptr ES:[SI],BX
  00af:05c0  POP DX
  00af:05c1  MOV word ptr ES:[SI + 0x2],DX
  00af:05c5  LES BX,[BP + 0x14]
  00af:05c8  MOV AX,word ptr ES:[BX + 0xa]
  00af:05cc  LES BX,[BP + 0x10]
  00af:05cf  MOV word ptr ES:[BX],AX
  00af:05d2  LES BX,[BP + 0x14]
  00af:05d5  MOV AX,word ptr ES:[BX + 0xc]
  00af:05d9  LES BX,[BP + 0x10]
  00af:05dc  MOV word ptr ES:[BX + 0x2],AX
  00af:05e0  MOV byte ptr [BP + -0x5],0x4
  00af:05e4  LES BX,[BP + 0xc]
  00af:05e7  MOV word ptr ES:[BX],0x0
  00af:05ec  LES BX,[BP + 0x8]
  00af:05ef  MOV AX,word ptr ES:[BX]
  00af:05f2  CMP AX,word ptr [BP + -0x4]
  00af:05f5  JA 0x00af:05fa
  00af:05f7  JMP 0x00af:067a
  00af:05fa  LES BX,[BP + -0x4]
  00af:05fd  MOV AL,byte ptr ES:[BX]
  00af:0600  MOV byte ptr [BP + -0x5],AL
  00af:0603  CMP AL,0x3
  00af:0605  JBE 0x00af:060d
  00af:0607  MOV AX,0xfeda
  00af:060a  JMP 0x00af:06b3
  00af:060d  MOV BL,byte ptr [BP + -0x5]
  00af:0610  MOV BH,0x0
  00af:0612  SHL BX,0x1
  00af:0614  JMP word ptr CS:[BX + 0x619]
  00af:0621  LES BX,[BP + -0x4]
  00af:0624  MOV AX,word ptr ES:[BX + 0x1]
  00af:0628  LES BX,[BP + 0x10]
  00af:062b  ADD word ptr ES:[BX],AX
  00af:062e  JMP 0x00af:065d
  00af:0630  LES BX,[BP + -0x4]
  00af:0633  MOV AX,word ptr ES:[BX + 0x1]
  00af:0637  LES BX,[BP + 0x10]
  00af:063a  SUB word ptr ES:[BX],AX
  00af:063d  JMP 0x00af:065d
  00af:063f  LES BX,[BP + -0x4]
  00af:0642  MOV AX,word ptr ES:[BX + 0x1]
  00af:0646  LES BX,[BP + 0x10]
  00af:0649  ADD word ptr ES:[BX + 0x2],AX
  00af:064d  JMP 0x00af:065d
  00af:064f  LES BX,[BP + -0x4]
  00af:0652  MOV AX,word ptr ES:[BX + 0x1]
  00af:0656  LES BX,[BP + 0x10]
  00af:0659  SUB word ptr ES:[BX + 0x2],AX
  00af:065d  LES BX,[BP + -0x4]
  00af:0660  PUSH ES
  00af:0661  PUSH BX
  00af:0662  MOV AX,0x4
  00af:0665  PUSH AX
  00af:0666  CALLF 0x01e2:0002
  00af:066b  MOV word ptr [BP + -0x4],BX
  00af:066e  MOV word ptr [BP + -0x2],ES
  00af:0671  LES BX,[BP + 0xc]
  00af:0674  INC word ptr ES:[BX]
  00af:0677  JMP 0x00af:05ec
  00af:067a  MOV BL,byte ptr [BP + -0x5]
  00af:067d  MOV BH,0x0
  00af:067f  SHL BX,0x1
  00af:0681  JMP word ptr CS:[BX + 0x686]
  00af:0690  LES BX,[BP + 0x10]
  00af:0693  DEC word ptr ES:[BX]
  00af:0696  JMP 0x00af:06b0
  00af:0698  LES BX,[BP + 0x10]
  00af:069b  INC word ptr ES:[BX]
  00af:069e  JMP 0x00af:06b0
  00af:06a0  LES BX,[BP + 0x10]
  00af:06a3  DEC word ptr ES:[BX + 0x2]
  00af:06a7  JMP 0x00af:06b0
  00af:06a9  LES BX,[BP + 0x10]
  00af:06ac  INC word ptr ES:[BX + 0x2]
  00af:06b0  MOV AX,0x2
  00af:06b3  MOV SP,BP
  00af:06b5  POP BP
  00af:06b6  POP DS
  00af:06b7  RETF 0x10

DEWRU1_15_FEB_84_06ba:
  00af:06ba  PUSH DS
  00af:06bb  MOV DS,word ptr CS:[0x0]
  00af:06c0  PUSH BP
  00af:06c1  MOV BP,SP
  00af:06c3  SUB SP,0xe
  00af:06c6  LES BX,[BP + 0x10]
  00af:06c9  PUSH ES
  00af:06ca  PUSH BX
  00af:06cb  LES BX,[BP + 0xc]
  00af:06ce  PUSH ES
  00af:06cf  PUSH BX
  00af:06d0  CALLF 0x00af:0359
  00af:06d5  LES BX,[BP + 0x10]
  00af:06d8  PUSH ES
  00af:06d9  PUSH BX
  00af:06da  MOV AX,0x3c
  00af:06dd  PUSH DS
  00af:06de  PUSH AX
  00af:06df  MOV AL,0x50
  00af:06e1  PUSH AX
  00af:06e2  LEA AX,[BP + -0x4]
  00af:06e5  PUSH SS
  00af:06e6  PUSH AX
  00af:06e7  CALLF 0x0019:0239
  00af:06ec  MOV word ptr [BP + -0xe],AX
  00af:06ef  CMP AX,-0x1
  00af:06f2  JLE 0x00af:0750
  00af:06f4  LES BX,[BP + 0x10]
  00af:06f7  LES BX,ES:[BX + 0x2]
  00af:06fb  MOV word ptr [BP + -0xc],BX
  00af:06fe  MOV word ptr [BP + -0xa],ES
  00af:0701  LEA BX,[BX + 0x18]
  00af:0704  MOV word ptr [BP + -0x8],BX
  00af:0707  MOV word ptr [BP + -0x6],ES
  00af:070a  LES SI,[BP + 0xc]
  00af:070d  CMP byte ptr ES:[SI + 0x11],0xff
  00af:0712  JNZ 0x00af:073f
  00af:0714  LES BX,[BP + -0x4]
  00af:0717  MOV AX,word ptr ES:[BX + 0xa]
  00af:071b  LES BX,[BP + -0x8]
  00af:071e  MOV word ptr ES:[BX],AX
  00af:0721  LES BX,[BP + -0x4]
  00af:0724  MOV AX,word ptr ES:[BX + 0xc]
  00af:0728  LES BX,[BP + -0x8]
  00af:072b  MOV word ptr ES:[BX + 0x2],AX
  00af:072f  LES BX,[BP + 0x10]
  00af:0732  PUSH ES
  00af:0733  PUSH BX
  00af:0734  MOV AL,0x0
  00af:0736  PUSH AX
  00af:0737  MOV AL,0x1
  00af:0739  PUSH AX
  00af:073a  CALLF 0x006d:03e0
  00af:073f  LES BX,[BP + 0x10]
  00af:0742  PUSH ES
  00af:0743  PUSH BX
  00af:0744  MOV AL,0x1
  00af:0746  PUSH AX
  00af:0747  PUSH AX
  00af:0748  CALLF 0x006d:03e0
  00af:074d  MOV AX,0x2
  00af:0750  MOV SP,BP
  00af:0752  POP BP
  00af:0753  POP DS
  00af:0754  RETF 0xc

DEWRU1_15_FEB_84_0757:
  00af:0757  PUSH DS
  00af:0758  MOV DS,word ptr CS:[0x0]
  00af:075d  PUSH BP
  00af:075e  MOV BP,SP
  00af:0760  PUSH CX
  00af:0761  LES BX,[BP + 0x10]
  00af:0764  LES BX,ES:[BX]
  00af:0767  PUSH ES
  00af:0768  PUSH BX
  00af:0769  LES BX,[BP + 0x14]
  00af:076c  PUSH ES
  00af:076d  PUSH BX
  00af:076e  LES BX,[BP + 0xc]
  00af:0771  PUSH word ptr ES:[BX]
  00af:0774  PUSH word ptr ES:[BX + 0x2]
  00af:0778  LES BX,[BP + 0x10]
  00af:077b  LEA AX,[BX + 0x1e]
  00af:077e  PUSH ES
  00af:077f  PUSH AX
  00af:0780  LES BX,[BP + 0x10]
  00af:0783  LEA AX,[BX + 0x19]
  00af:0786  PUSH ES
  00af:0787  PUSH AX
  00af:0788  LES BX,[BP + 0x10]
  00af:078b  LEA AX,[BX + 0x1b]
  00af:078e  PUSH ES
  00af:078f  PUSH AX
  00af:0790  CALLF 0x00b1:004d
  00af:0795  NOT AL
  00af:0797  RCR AL,0x1
  00af:0799  JNC 0x00af:07c6
  00af:079b  LES BX,[BP + 0x14]
  00af:079e  PUSH ES
  00af:079f  PUSH BX
  00af:07a0  LES BX,[BP + 0x10]
  00af:07a3  PUSH ES
  00af:07a4  PUSH BX
  00af:07a5  LES BX,[BP + 0xc]
  00af:07a8  PUSH ES
  00af:07a9  PUSH BX
  00af:07aa  LES BX,[BP + 0x8]
  00af:07ad  PUSH ES
  00af:07ae  PUSH BX
  00af:07af  CALLF 0x00b1:09ee
  00af:07b4  MOV word ptr [BP + -0x2],AX
  00af:07b7  CMP AX,-0x1
  00af:07ba  JLE 0x00af:07ea
  00af:07bc  LES BX,[BP + 0x10]
  00af:07bf  MOV byte ptr ES:[BX + 0x11],0xff
  00af:07c4  JMP 0x00af:07e7
  00af:07c6  LES BX,[BP + 0x14]
  00af:07c9  PUSH ES
  00af:07ca  PUSH BX
  00af:07cb  LES BX,[BP + 0x10]
  00af:07ce  PUSH ES
  00af:07cf  PUSH BX
  00af:07d0  LES BX,[BP + 0xc]
  00af:07d3  PUSH ES
  00af:07d4  PUSH BX
  00af:07d5  LES BX,[BP + 0x8]
  00af:07d8  PUSH ES
  00af:07d9  PUSH BX
  00af:07da  CALLF 0x00b1:1169
  00af:07df  MOV word ptr [BP + -0x2],AX
  00af:07e2  CMP AX,-0x1
  00af:07e5  JLE 0x00af:07ea
  00af:07e7  MOV AX,0x2
  00af:07ea  MOV SP,BP
  00af:07ec  POP BP
  00af:07ed  POP DS
  00af:07ee  RETF 0x10

DEWRU1_15_FEB_84_07f1:
  00af:07f1  PUSH DS
  00af:07f2  MOV DS,word ptr CS:[0x0]
  00af:07f7  PUSH BP
  00af:07f8  MOV BP,SP
  00af:07fa  SUB SP,0x6
  00af:07fd  LES BX,[BP + 0x10]
  00af:0800  CMP byte ptr ES:[BX + 0x10],0xff
  00af:0805  JNZ 0x00af:080d
  00af:0807  MOV AX,0xfdaa
  00af:080a  JMP 0x00af:08f6
  00af:080d  LES BX,[BP + 0x14]
  00af:0810  PUSH ES
  00af:0811  PUSH BX
  00af:0812  LES BX,[BP + 0xc]
  00af:0815  PUSH ES
  00af:0816  PUSH BX
  00af:0817  LEA AX,[BP + -0x4]
  00af:081a  PUSH SS
  00af:081b  PUSH AX
  00af:081c  CALLF 0x0180:0118
  00af:0821  MOV word ptr [BP + -0x2],AX
  00af:0824  CMP AX,-0x1
  00af:0827  JLE 0x00af:080a
  00af:0829  LES BX,[BP + 0x14]
  00af:082c  PUSH ES
  00af:082d  PUSH BX
  00af:082e  MOV AL,0x1
  00af:0830  PUSH AX
  00af:0831  CALLF 0x006d:043f
  00af:0836  LES BX,[BP + 0x10]
  00af:0839  MOV AL,byte ptr ES:[BX + 0x11]
  00af:083d  RCR AL,0x1
  00af:083f  JNC 0x00af:084e
  00af:0841  LES BX,[BP + 0x14]
  00af:0844  PUSH ES
  00af:0845  PUSH BX
  00af:0846  MOV AL,0x0
  00af:0848  PUSH AX
  00af:0849  CALLF 0x006d:043f
  00af:084e  LES BX,[BP + 0x10]
  00af:0851  CMP word ptr ES:[BX + 0x36],0x0
  00af:0856  JZ 0x00af:0874
  00af:0858  LES BX,[BP + 0x14]
  00af:085b  PUSH ES
  00af:085c  PUSH BX
  00af:085d  MOV AX,0x0
  00af:0860  MOV DX,AX
  00af:0862  PUSH DX
  00af:0863  PUSH AX
  00af:0864  LES BX,[BP + 0x10]
  00af:0867  LES BX,ES:[BX]
  00af:086a  PUSH ES
  00af:086b  PUSH BX
  00af:086c  MOV AL,0xff
  00af:086e  PUSH AX
  00af:086f  CALLF 0x0106:0002
  00af:0874  LES BX,[BP + 0x14]
  00af:0877  PUSH ES
  00af:0878  PUSH BX
  00af:0879  LES BX,[BP + 0x10]
  00af:087c  PUSH ES
  00af:087d  PUSH BX
  00af:087e  LES BX,[BP + 0xc]
  00af:0881  PUSH ES
  00af:0882  PUSH BX
  00af:0883  LES BX,[BP + 0x8]
  00af:0886  PUSH ES
  00af:0887  PUSH BX
  00af:0888  CALLF 0x00af:0757
  00af:088d  MOV word ptr [BP + -0x2],AX
  00af:0890  CMP AX,-0x1
  00af:0893  JG 0x00af:08b3
  00af:0895  LES BX,[BP + 0x14]
  00af:0898  PUSH ES
  00af:0899  PUSH BX
  00af:089a  LES AX,[BP + 0x10]
  00af:089d  PUSH ES
  00af:089e  PUSH AX
  00af:089f  MOV BX,AX
  00af:08a1  LES DI,ES:[BX]
  00af:08a4  PUSH ES
  00af:08a5  PUSH DI
  00af:08a6  CALLF 0x00af:06ba
  00af:08ab  MOV word ptr [BP + -0x6],AX
  00af:08ae  MOV AX,word ptr [BP + -0x2]
  00af:08b1  JMP 0x00af:08f6
  00af:08b3  LES BX,[BP + 0x14]
  00af:08b6  PUSH ES
  00af:08b7  PUSH BX
  00af:08b8  LES BX,[BP + 0x10]
  00af:08bb  PUSH ES
  00af:08bc  PUSH BX
  00af:08bd  CALLF 0x00af:0359
  00af:08c2  LES BX,[BP + 0x10]
  00af:08c5  MOV AL,byte ptr ES:[BX + 0x11]
  00af:08c9  RCR AL,0x1
  00af:08cb  JNC 0x00af:08dd
  00af:08cd  LES BX,[BP + 0x14]
  00af:08d0  PUSH ES
  00af:08d1  PUSH BX
  00af:08d2  MOV AL,0x0
  00af:08d4  PUSH AX
  00af:08d5  MOV AL,0x1
  00af:08d7  PUSH AX
  00af:08d8  CALLF 0x006d:03e0
  00af:08dd  LES BX,[BP + 0x14]
  00af:08e0  PUSH ES
  00af:08e1  PUSH BX
  00af:08e2  MOV AL,0x1
  00af:08e4  PUSH AX
  00af:08e5  PUSH AX
  00af:08e6  CALLF 0x006d:03e0
  00af:08eb  LES BX,[BP + 0x10]
  00af:08ee  MOV byte ptr ES:[BX + 0x28],0xff
  00af:08f3  MOV AX,0x2
  00af:08f6  MOV SP,BP
  00af:08f8  POP BP
  00af:08f9  POP DS
  00af:08fa  RETF 0x10
