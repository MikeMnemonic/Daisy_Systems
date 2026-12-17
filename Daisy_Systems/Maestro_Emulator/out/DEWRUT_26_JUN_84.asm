
DEWRUT_26_JUN_84_0002:
  00b1:0002  PUSH DS
  00b1:0003  MOV DS,word ptr CS:[0x0]
  00b1:0008  PUSH BP
  00b1:0009  MOV BP,SP
  00b1:000b  PUSH CX
  00b1:000c  LES BX,[BP + 0xc]
  00b1:000f  PUSH word ptr ES:[BX]
  00b1:0012  PUSH word ptr ES:[BX + 0x2]
  00b1:0016  LES BX,[BP + 0x8]
  00b1:0019  PUSH word ptr ES:[BX]
  00b1:001c  PUSH word ptr ES:[BX + 0x2]
  00b1:0020  CALLF 0x0196:0002
  00b1:0025  MOV byte ptr [BP + -0x1],AL
  00b1:0028  CMP AL,0x3
  00b1:002a  JA 0x00b1:0040
  00b1:002c  MOV BL,byte ptr [BP + -0x1]
  00b1:002f  MOV BH,0x0
  00b1:0031  SHL BX,0x1
  00b1:0033  JMP word ptr CS:[BX + 0x38]
  00b1:0040  MOV AL,0x2
  00b1:0042  JMP 0x00b1:0046
  00b1:0044  MOV AL,0x0
  00b1:0046  MOV SP,BP
  00b1:0048  POP BP
  00b1:0049  POP DS
  00b1:004a  RETF 0x8

DEWRUT_26_JUN_84_004d:
  00b1:004d  PUSH DS
  00b1:004e  MOV DS,word ptr CS:[0x0]
  00b1:0053  PUSH BP
  00b1:0054  MOV BP,SP
  00b1:0056  SUB SP,0xe
  00b1:0059  LES BX,[BP + 0x1c]
  00b1:005c  PUSH ES
  00b1:005d  PUSH BX
  00b1:005e  MOV AX,0xe
  00b1:0061  PUSH AX
  00b1:0062  CALLF 0x01e2:0002
  00b1:0067  MOV word ptr [BP + -0x8],BX
  00b1:006a  MOV word ptr [BP + -0x6],ES
  00b1:006d  PUSH ES
  00b1:006e  PUSH BX
  00b1:006f  MOV AX,0x4
  00b1:0072  PUSH AX
  00b1:0073  CALLF 0x01e2:0002
  00b1:0078  MOV word ptr [BP + -0x4],BX
  00b1:007b  MOV word ptr [BP + -0x2],ES
  00b1:007e  LES BX,[BP + 0x1c]
  00b1:0081  MOV AX,word ptr ES:[BX + 0xa]
  00b1:0085  LES SI,[BP + 0xc]
  00b1:0088  MOV word ptr ES:[SI],AX
  00b1:008b  LES BX,[BP + 0x1c]
  00b1:008e  MOV AX,word ptr ES:[BX + 0xc]
  00b1:0092  LES BX,[BP + 0x8]
  00b1:0095  MOV word ptr ES:[BX],AX
  00b1:0098  LES AX,[BP + -0x8]
  00b1:009b  PUSH ES
  00b1:009c  PUSH AX
  00b1:009d  MOV BX,AX
  00b1:009f  MOV AX,word ptr ES:[BX + 0x1]
  00b1:00a3  DEC AX
  00b1:00a4  PUSH AX
  00b1:00a5  CALLF 0x01e2:0002
  00b1:00aa  MOV word ptr [BP + -0xc],BX
  00b1:00ad  MOV word ptr [BP + -0xa],ES
  00b1:00b0  MOV AX,0x0
  00b1:00b3  LES BX,[BP + 0x10]
  00b1:00b6  MOV word ptr ES:[BX],AX
  00b1:00b9  MOV CX,word ptr [BP + -0x4]
  00b1:00bc  CMP CX,word ptr [BP + -0xc]
  00b1:00bf  JNC 0x00b1:00c4
  00b1:00c1  JMP 0x00b1:01c7
  00b1:00c4  JMP 0x00b1:0211
  00b1:00c7  LES BX,[BP + -0x4]
  00b1:00ca  MOV BL,byte ptr ES:[BX]
  00b1:00cd  MOV byte ptr [BP + -0xd],BL
  00b1:00d0  MOV BH,0x0
  00b1:00d2  SHL BX,0x1
  00b1:00d4  JMP word ptr CS:[BX + 0xd9]
  00b1:00e1  LES BX,[BP + 0xc]
  00b1:00e4  PUSH word ptr ES:[BX]
  00b1:00e7  LES BX,[BP + 0x8]
  00b1:00ea  PUSH word ptr ES:[BX]
  00b1:00ed  MOV AX,0x1
  00b1:00f0  PUSH AX
  00b1:00f1  LES BX,[BP + -0x4]
  00b1:00f4  MOV AX,word ptr ES:[BX + 0x1]
  00b1:00f8  INC AX
  00b1:00f9  PUSH AX
  00b1:00fa  PUSH word ptr [BP + 0x16]
  00b1:00fd  PUSH word ptr [BP + 0x14]
  00b1:0100  CALLF 0x0146:0002
  00b1:0105  MOV byte ptr [BP + -0xe],AL
  00b1:0108  LES BX,[BP + -0x4]
  00b1:010b  MOV AX,word ptr ES:[BX + 0x1]
  00b1:010f  LES BX,[BP + 0xc]
  00b1:0112  ADD word ptr ES:[BX],AX
  00b1:0115  JMP 0x00b1:016f
  00b1:0117  LES BX,[BP + 0xc]
  00b1:011a  MOV AX,word ptr ES:[BX]
  00b1:011d  LES SI,[BP + -0x4]
  00b1:0120  MOV CX,word ptr ES:[SI + 0x1]
  00b1:0124  SUB AX,CX
  00b1:0126  LES BX,[BP + 0xc]
  00b1:0129  MOV word ptr ES:[BX],AX
  00b1:012c  PUSH AX
  00b1:012d  LES BX,[BP + 0x8]
  00b1:0130  PUSH word ptr ES:[BX]
  00b1:0133  MOV AX,0x1
  00b1:0136  PUSH AX
  00b1:0137  INC CX
  00b1:0138  PUSH CX
  00b1:0139  JMP 0x00b1:0193
  00b1:013b  LES BX,[BP + 0xc]
  00b1:013e  PUSH word ptr ES:[BX]
  00b1:0141  LES BX,[BP + 0x8]
  00b1:0144  PUSH word ptr ES:[BX]
  00b1:0147  LES BX,[BP + -0x4]
  00b1:014a  MOV AX,word ptr ES:[BX + 0x1]
  00b1:014e  INC AX
  00b1:014f  PUSH AX
  00b1:0150  MOV AX,0x1
  00b1:0153  PUSH AX
  00b1:0154  PUSH word ptr [BP + 0x16]
  00b1:0157  PUSH word ptr [BP + 0x14]
  00b1:015a  CALLF 0x0146:0002
  00b1:015f  MOV byte ptr [BP + -0xe],AL
  00b1:0162  LES BX,[BP + -0x4]
  00b1:0165  MOV AX,word ptr ES:[BX + 0x1]
  00b1:0169  LES BX,[BP + 0x8]
  00b1:016c  ADD word ptr ES:[BX],AX
  00b1:016f  JMP 0x00b1:01a1
  00b1:0171  LES BX,[BP + 0x8]
  00b1:0174  MOV AX,word ptr ES:[BX]
  00b1:0177  LES SI,[BP + -0x4]
  00b1:017a  MOV CX,word ptr ES:[SI + 0x1]
  00b1:017e  SUB AX,CX
  00b1:0180  LES BX,[BP + 0x8]
  00b1:0183  MOV word ptr ES:[BX],AX
  00b1:0186  LES SI,[BP + 0xc]
  00b1:0189  PUSH word ptr ES:[SI]
  00b1:018c  PUSH AX
  00b1:018d  INC CX
  00b1:018e  PUSH CX
  00b1:018f  MOV AX,0x1
  00b1:0192  PUSH AX
  00b1:0193  PUSH word ptr [BP + 0x16]
  00b1:0196  PUSH word ptr [BP + 0x14]
  00b1:0199  CALLF 0x0146:0002
  00b1:019e  MOV byte ptr [BP + -0xe],AL
  00b1:01a1  MOV AL,byte ptr [BP + -0xe]
  00b1:01a4  RCR AL,0x1
  00b1:01a6  JNC 0x00b1:01ad
  00b1:01a8  MOV AL,byte ptr [BP + -0xe]
  00b1:01ab  JMP 0x00b1:0211
  00b1:01ad  LES BX,[BP + 0x10]
  00b1:01b0  INC word ptr ES:[BX]
  00b1:01b3  LES BX,[BP + -0x4]
  00b1:01b6  PUSH ES
  00b1:01b7  PUSH BX
  00b1:01b8  MOV AX,0x4
  00b1:01bb  PUSH AX
  00b1:01bc  CALLF 0x01e2:0002
  00b1:01c1  MOV word ptr [BP + -0x4],BX
  00b1:01c4  MOV word ptr [BP + -0x2],ES
  00b1:01c7  MOV AX,word ptr [BP + -0x4]
  00b1:01ca  CMP AX,word ptr [BP + -0xc]
  00b1:01cd  JNC 0x00b1:01dd
  00b1:01cf  LES BX,[BP + -0x4]
  00b1:01d2  CMP byte ptr ES:[BX],0x3
  00b1:01d6  JA 0x00b1:01db
  00b1:01d8  JMP 0x00b1:00c7
  00b1:01db  JMP 0x00b1:020f
  00b1:01dd  MOV BL,byte ptr [BP + -0xd]
  00b1:01e0  MOV BH,0x0
  00b1:01e2  SHL BX,0x1
  00b1:01e4  JMP word ptr CS:[BX + 0x1e9]
  00b1:01f1  LES BX,[BP + 0xc]
  00b1:01f4  DEC word ptr ES:[BX]
  00b1:01f7  JMP 0x00b1:020f
  00b1:01f9  LES BX,[BP + 0xc]
  00b1:01fc  INC word ptr ES:[BX]
  00b1:01ff  JMP 0x00b1:020f
  00b1:0201  LES BX,[BP + 0x8]
  00b1:0204  DEC word ptr ES:[BX]
  00b1:0207  JMP 0x00b1:020f
  00b1:0209  LES BX,[BP + 0x8]
  00b1:020c  INC word ptr ES:[BX]
  00b1:020f  MOV AL,0x0
  00b1:0211  MOV SP,BP
  00b1:0213  POP BP
  00b1:0214  POP DS
  00b1:0215  RETF 0x18

DEWRUT_26_JUN_84_0218:
  00b1:0218  PUSH DS
  00b1:0219  MOV DS,word ptr CS:[0x0]
  00b1:021e  PUSH BP
  00b1:021f  MOV BP,SP
  00b1:0221  CMP byte ptr [BP + 0x14],0x3
  00b1:0225  JBE 0x00b1:022d
  00b1:0227  MOV AX,0xfe51
  00b1:022a  JMP 0x00b1:02b3
  00b1:022d  MOV BL,byte ptr [BP + 0x14]
  00b1:0230  MOV BH,0x0
  00b1:0232  SHL BX,0x1
  00b1:0234  JMP word ptr CS:[BX + 0x239]
  00b1:0241  LES BX,[BP + 0x10]
  00b1:0244  PUSH ES
  00b1:0245  PUSH BX
  00b1:0246  MOV AX,word ptr [BP + 0xe]
  00b1:0249  PUSH AX
  00b1:024a  PUSH word ptr [BP + 0xc]
  00b1:024d  MOV DI,0x1
  00b1:0250  PUSH DI
  00b1:0251  SUB AX,word ptr [BP + 0xa]
  00b1:0254  OR AX,AX
  00b1:0256  JNS 0x00b1:025a
  00b1:0258  NEG AX
  00b1:025a  JMP 0x00b1:02ad
  00b1:025c  LES BX,[BP + 0x10]
  00b1:025f  PUSH ES
  00b1:0260  PUSH BX
  00b1:0261  MOV AX,word ptr [BP + 0xa]
  00b1:0264  PUSH AX
  00b1:0265  PUSH word ptr [BP + 0x8]
  00b1:0268  MOV DI,0x1
  00b1:026b  PUSH DI
  00b1:026c  MOV CX,word ptr [BP + 0xe]
  00b1:026f  SUB CX,AX
  00b1:0271  OR CX,CX
  00b1:0273  JNS 0x00b1:0277
  00b1:0275  NEG CX
  00b1:0277  PUSH CX
  00b1:0278  JMP 0x00b1:02ae
  00b1:027a  LES BX,[BP + 0x10]
  00b1:027d  PUSH ES
  00b1:027e  PUSH BX
  00b1:027f  PUSH word ptr [BP + 0xe]
  00b1:0282  MOV AX,word ptr [BP + 0xc]
  00b1:0285  PUSH AX
  00b1:0286  SUB AX,word ptr [BP + 0x8]
  00b1:0289  OR AX,AX
  00b1:028b  JNS 0x00b1:028f
  00b1:028d  NEG AX
  00b1:028f  PUSH AX
  00b1:0290  JMP 0x00b1:02aa
  00b1:0292  LES BX,[BP + 0x10]
  00b1:0295  PUSH ES
  00b1:0296  PUSH BX
  00b1:0297  PUSH word ptr [BP + 0xa]
  00b1:029a  MOV AX,word ptr [BP + 0x8]
  00b1:029d  PUSH AX
  00b1:029e  MOV CX,word ptr [BP + 0xc]
  00b1:02a1  SUB CX,AX
  00b1:02a3  OR CX,CX
  00b1:02a5  JNS 0x00b1:02a9
  00b1:02a7  NEG CX
  00b1:02a9  PUSH CX
  00b1:02aa  MOV AX,0x1
  00b1:02ad  PUSH AX
  00b1:02ae  CALLF 0x0180:004e
  00b1:02b3  POP BP
  00b1:02b4  POP DS
  00b1:02b5  RETF 0xe

DEWRUT_26_JUN_84_02b8:
  00b1:02b8  PUSH DS
  00b1:02b9  MOV DS,word ptr CS:[0x0]
  00b1:02be  PUSH BP
  00b1:02bf  MOV BP,SP
  00b1:02c1  SUB SP,0xc
  00b1:02c4  LES BX,[BP + 0x12]
  00b1:02c7  PUSH ES
  00b1:02c8  PUSH BX
  00b1:02c9  MOV AX,0x12
  00b1:02cc  PUSH AX
  00b1:02cd  CALLF 0x01e2:0002
  00b1:02d2  MOV word ptr [BP + -0x8],BX
  00b1:02d5  MOV word ptr [BP + -0x6],ES
  00b1:02d8  PUSH word ptr [BP + 0x10]
  00b1:02db  PUSH word ptr [BP + 0xe]
  00b1:02de  PUSH word ptr [BP + 0xc]
  00b1:02e1  PUSH word ptr [BP + 0xa]
  00b1:02e4  CALLF 0x0196:0002
  00b1:02e9  MOV byte ptr [BP + -0xb],AL
  00b1:02ec  PUSH AX
  00b1:02ed  LES BX,[BP + 0x16]
  00b1:02f0  PUSH ES
  00b1:02f1  PUSH BX
  00b1:02f2  PUSH word ptr [BP + 0x10]
  00b1:02f5  PUSH word ptr [BP + 0xe]
  00b1:02f8  PUSH word ptr [BP + 0xc]
  00b1:02fb  PUSH word ptr [BP + 0xa]
  00b1:02fe  CALLF 0x00b1:0218
  00b1:0303  MOV word ptr [BP + -0xa],AX
  00b1:0306  CMP AX,-0x1
  00b1:0309  JLE 0x00b1:033e
  00b1:030b  MOV AX,word ptr [BP + 0x8]
  00b1:030e  INC AX
  00b1:030f  SHL AX,0x1
  00b1:0311  SHL AX,0x1
  00b1:0313  PUSH AX
  00b1:0314  ADD AX,0x12
  00b1:0317  INC AX
  00b1:0318  LES BX,[BP + 0x12]
  00b1:031b  MOV word ptr ES:[BX + 0x1],AX
  00b1:031f  POP CX
  00b1:0320  ADD CX,0x4
  00b1:0323  INC CX
  00b1:0324  MOV word ptr ES:[BX + 0xf],CX
  00b1:0328  PUSH ES
  00b1:0329  PUSH BX
  00b1:032a  DEC AX
  00b1:032b  PUSH AX
  00b1:032c  CALLF 0x01e2:0002
  00b1:0331  MOV word ptr [BP + -0x4],BX
  00b1:0334  MOV word ptr [BP + -0x2],ES
  00b1:0337  MOV byte ptr ES:[BX],0x4
  00b1:033b  MOV AX,0x2
  00b1:033e  MOV SP,BP
  00b1:0340  POP BP
  00b1:0341  POP DS
  00b1:0342  RETF 0x12

DEWRUT_26_JUN_84_0345:
  00b1:0345  PUSH DS
  00b1:0346  MOV DS,word ptr CS:[0x0]
  00b1:034b  PUSH BP
  00b1:034c  MOV BP,SP
  00b1:034e  SUB SP,0xc
  00b1:0351  LES BX,[BP + 0x1a]
  00b1:0354  PUSH ES
  00b1:0355  PUSH BX
  00b1:0356  MOV AX,0x12
  00b1:0359  PUSH AX
  00b1:035a  CALLF 0x01e2:0002
  00b1:035f  MOV word ptr [BP + -0x4],BX
  00b1:0362  MOV word ptr [BP + -0x2],ES
  00b1:0365  LES BX,[BP + 0x16]
  00b1:0368  PUSH ES
  00b1:0369  PUSH BX
  00b1:036a  LES BX,[BP + 0x1a]
  00b1:036d  PUSH ES
  00b1:036e  PUSH BX
  00b1:036f  PUSH word ptr [BP + 0xe]
  00b1:0372  PUSH word ptr [BP + 0xc]
  00b1:0375  PUSH word ptr [BP + 0xa]
  00b1:0378  PUSH word ptr [BP + 0x8]
  00b1:037b  PUSH word ptr [BP + 0x10]
  00b1:037e  CALLF 0x00b1:02b8
  00b1:0383  MOV word ptr [BP + -0xa],AX
  00b1:0386  CMP AX,-0x1
  00b1:0389  JG 0x00b1:038e
  00b1:038b  JMP 0x00b1:0496
  00b1:038e  PUSH word ptr [BP + 0xe]
  00b1:0391  PUSH word ptr [BP + 0xc]
  00b1:0394  PUSH word ptr [BP + 0xa]
  00b1:0397  PUSH word ptr [BP + 0x8]
  00b1:039a  CALLF 0x0196:0002
  00b1:039f  MOV byte ptr [BP + -0xb],AL
  00b1:03a2  MOV CL,0x3
  00b1:03a4  CMP AL,CL
  00b1:03a6  JA 0x00b1:041f
  00b1:03a8  LES BX,[BP + 0x12]
  00b1:03ab  CMP byte ptr ES:[BX],CL
  00b1:03ae  JA 0x00b1:041f
  00b1:03b0  MOV SI,word ptr [BP + 0x10]
  00b1:03b3  SHL SI,0x1
  00b1:03b5  SHL SI,0x1
  00b1:03b7  MOV AL,byte ptr [BP + -0xb]
  00b1:03ba  LES BX,[BP + -0x4]
  00b1:03bd  MOV byte ptr ES:[BX + SI],AL
  00b1:03c0  CMP AL,0x1
  00b1:03c2  JZ 0x00b1:03c8
  00b1:03c4  OR AL,AL
  00b1:03c6  JNZ 0x00b1:03e9
  00b1:03c8  MOV AX,word ptr [BP + 0xe]
  00b1:03cb  SUB AX,word ptr [BP + 0xa]
  00b1:03ce  OR AX,AX
  00b1:03d0  JNS 0x00b1:03d4
  00b1:03d2  NEG AX
  00b1:03d4  INC AX
  00b1:03d5  MOV SI,word ptr [BP + 0x10]
  00b1:03d8  SHL SI,0x1
  00b1:03da  SHL SI,0x1
  00b1:03dc  LES BX,[BP + -0x4]
  00b1:03df  MOV word ptr ES:[BX + SI + 0x1],AX
  00b1:03e3  MOV byte ptr [BP + -0xc],0x3
  00b1:03e7  JMP 0x00b1:0408
  00b1:03e9  MOV byte ptr [BP + -0xc],0x6
  00b1:03ed  MOV AX,word ptr [BP + 0xc]
  00b1:03f0  SUB AX,word ptr [BP + 0x8]
  00b1:03f3  OR AX,AX
  00b1:03f5  JNS 0x00b1:03f9
  00b1:03f7  NEG AX
  00b1:03f9  INC AX
  00b1:03fa  MOV SI,word ptr [BP + 0x10]
  00b1:03fd  SHL SI,0x1
  00b1:03ff  SHL SI,0x1
  00b1:0401  LES BX,[BP + -0x4]
  00b1:0404  MOV word ptr ES:[BX + SI + 0x1],AX
  00b1:0408  MOV SI,word ptr [BP + 0x10]
  00b1:040b  SHL SI,0x1
  00b1:040d  SHL SI,0x1
  00b1:040f  LES BX,[BP + -0x4]
  00b1:0412  CMP word ptr ES:[BX + SI + 0x1],0x1
  00b1:0417  JNZ 0x00b1:0449
  00b1:0419  CMP word ptr [BP + 0x10],0x0
  00b1:041d  JNZ 0x00b1:0424
  00b1:041f  MOV AX,0xfe51
  00b1:0422  JMP 0x00b1:0496
  00b1:0424  LES BX,[BP + 0x16]
  00b1:0427  PUSH ES
  00b1:0428  PUSH BX
  00b1:0429  LES BX,[BP + 0x1a]
  00b1:042c  PUSH ES
  00b1:042d  PUSH BX
  00b1:042e  PUSH word ptr [BP + 0xe]
  00b1:0431  PUSH word ptr [BP + 0xc]
  00b1:0434  PUSH word ptr [BP + 0xa]
  00b1:0437  PUSH word ptr [BP + 0x8]
  00b1:043a  MOV AX,word ptr [BP + 0x10]
  00b1:043d  DEC AX
  00b1:043e  PUSH AX
  00b1:043f  CALLF 0x00b1:02b8
  00b1:0444  MOV word ptr [BP + -0xa],AX
  00b1:0447  JMP 0x00b1:0496
  00b1:0449  MOV AX,word ptr [BP + 0x10]
  00b1:044c  OR AX,AX
  00b1:044e  JNZ 0x00b1:0462
  00b1:0450  SHL AX,0x1
  00b1:0452  SHL AX,0x1
  00b1:0454  MOV SI,AX
  00b1:0456  MOV AL,byte ptr [BP + -0xc]
  00b1:0459  LES BX,[BP + -0x4]
  00b1:045c  MOV byte ptr ES:[BX + SI + 0x3],AL
  00b1:0460  JMP 0x00b1:048a
  00b1:0462  LES BX,[BP + 0x12]
  00b1:0465  PUSH word ptr ES:[BX]
  00b1:0468  PUSH word ptr [BP + -0xb]
  00b1:046b  CALLF 0x01e0:0002
  00b1:0470  MOV SI,word ptr [BP + 0x10]
  00b1:0473  SHL SI,0x1
  00b1:0475  SHL SI,0x1
  00b1:0477  LES BX,[BP + -0x4]
  00b1:047a  MOV byte ptr ES:[BX + SI + 0x3],AL
  00b1:047e  MOV SI,word ptr [BP + 0x10]
  00b1:0481  DEC SI
  00b1:0482  SHL SI,0x1
  00b1:0484  SHL SI,0x1
  00b1:0486  DEC word ptr ES:[BX + SI + 0x1]
  00b1:048a  MOV AL,byte ptr [BP + -0xb]
  00b1:048d  LES BX,[BP + 0x12]
  00b1:0490  MOV byte ptr ES:[BX],AL
  00b1:0493  MOV AX,0x2
  00b1:0496  MOV SP,BP
  00b1:0498  POP BP
  00b1:0499  POP DS
  00b1:049a  RETF 0x16

DEWRUT_26_JUN_84_049d:
  00b1:049d  PUSH DS
  00b1:049e  MOV DS,word ptr CS:[0x0]
  00b1:04a3  PUSH BP
  00b1:04a4  MOV BP,SP
  00b1:04a6  PUSH CX
  00b1:04a7  MOV AX,word ptr [BP + 0x1a]
  00b1:04aa  LES BX,[BP + 0x14]
  00b1:04ad  MOV word ptr ES:[BX],AX
  00b1:04b0  LES BX,[BP + 0xc]
  00b1:04b3  MOV word ptr ES:[BX],AX
  00b1:04b6  MOV AX,word ptr [BP + 0x18]
  00b1:04b9  LES BX,[BP + 0x10]
  00b1:04bc  MOV word ptr ES:[BX],AX
  00b1:04bf  LES BX,[BP + 0x8]
  00b1:04c2  MOV word ptr ES:[BX],AX
  00b1:04c5  LES BX,[BP + 0x1c]
  00b1:04c8  MOV AL,byte ptr ES:[BX]
  00b1:04cb  CMP AL,0x4
  00b1:04cd  JNZ 0x00b1:04d2
  00b1:04cf  JMP 0x00b1:05ac
  00b1:04d2  MOV AH,0x0
  00b1:04d4  SHL AX,0x1
  00b1:04d6  MOV BX,AX
  00b1:04d8  JMP word ptr CS:[BX + 0x4dd]
  00b1:04e5  LES BX,[BP + 0x1c]
  00b1:04e8  MOV AX,word ptr ES:[BX + 0x1]
  00b1:04ec  ADD word ptr [BP + 0x1a],AX
  00b1:04ef  JMP 0x00b1:0513
  00b1:04f1  LES BX,[BP + 0x1c]
  00b1:04f4  MOV AX,word ptr ES:[BX + 0x1]
  00b1:04f8  SUB word ptr [BP + 0x1a],AX
  00b1:04fb  JMP 0x00b1:0513
  00b1:04fd  LES BX,[BP + 0x1c]
  00b1:0500  MOV AX,word ptr ES:[BX + 0x1]
  00b1:0504  ADD word ptr [BP + 0x18],AX
  00b1:0507  JMP 0x00b1:0513
  00b1:0509  LES BX,[BP + 0x1c]
  00b1:050c  MOV AX,word ptr ES:[BX + 0x1]
  00b1:0510  SUB word ptr [BP + 0x18],AX
  00b1:0513  LES BX,[BP + 0x1c]
  00b1:0516  MOV AL,byte ptr ES:[BX]
  00b1:0519  MOV byte ptr [BP + -0x1],AL
  00b1:051c  PUSH ES
  00b1:051d  PUSH BX
  00b1:051e  MOV AX,0x4
  00b1:0521  PUSH AX
  00b1:0522  CALLF 0x01e2:0002
  00b1:0527  MOV word ptr [BP + 0x1c],BX
  00b1:052a  MOV word ptr [BP + 0x1e],ES
  00b1:052d  CMP byte ptr ES:[BX],0x4
  00b1:0531  JNZ 0x00b1:0559
  00b1:0533  MOV BL,byte ptr [BP + -0x1]
  00b1:0536  MOV BH,0x0
  00b1:0538  SHL BX,0x1
  00b1:053a  JMP word ptr CS:[BX + 0x53f]
  00b1:0547  DEC word ptr [BP + 0x1a]
  00b1:054a  JMP 0x00b1:0559
  00b1:054c  INC word ptr [BP + 0x1a]
  00b1:054f  JMP 0x00b1:0559
  00b1:0551  DEC word ptr [BP + 0x18]
  00b1:0554  JMP 0x00b1:0559
  00b1:0556  INC word ptr [BP + 0x18]
  00b1:0559  LES BX,[BP + 0x14]
  00b1:055c  PUSH word ptr ES:[BX]
  00b1:055f  PUSH word ptr [BP + 0x1a]
  00b1:0562  CALLF 0x01e2:0240
  00b1:0567  LES BX,[BP + 0x14]
  00b1:056a  MOV word ptr ES:[BX],AX
  00b1:056d  LES BX,[BP + 0xc]
  00b1:0570  PUSH word ptr ES:[BX]
  00b1:0573  PUSH word ptr [BP + 0x1a]
  00b1:0576  CALLF 0x01e2:0259
  00b1:057b  LES BX,[BP + 0xc]
  00b1:057e  MOV word ptr ES:[BX],AX
  00b1:0581  LES BX,[BP + 0x8]
  00b1:0584  PUSH word ptr ES:[BX]
  00b1:0587  PUSH word ptr [BP + 0x18]
  00b1:058a  CALLF 0x01e2:0259
  00b1:058f  LES BX,[BP + 0x8]
  00b1:0592  MOV word ptr ES:[BX],AX
  00b1:0595  LES BX,[BP + 0x10]
  00b1:0598  PUSH word ptr ES:[BX]
  00b1:059b  PUSH word ptr [BP + 0x18]
  00b1:059e  CALLF 0x01e2:0240
  00b1:05a3  LES BX,[BP + 0x10]
  00b1:05a6  MOV word ptr ES:[BX],AX
  00b1:05a9  JMP 0x00b1:04c5
  00b1:05ac  LES AX,[BP + 0x20]
  00b1:05af  MOV DI,ES
  00b1:05b1  OR DI,AX
  00b1:05b3  JZ 0x00b1:061f
  00b1:05b5  LES BX,[BP + 0x14]
  00b1:05b8  PUSH word ptr ES:[BX]
  00b1:05bb  LES BX,[BP + 0x20]
  00b1:05be  PUSH word ptr ES:[BX + 0x8]
  00b1:05c2  CALLF 0x01e2:0240
  00b1:05c7  LES BX,[BP + 0x14]
  00b1:05ca  MOV word ptr ES:[BX],AX
  00b1:05cd  LES BX,[BP + 0xc]
  00b1:05d0  PUSH word ptr ES:[BX]
  00b1:05d3  LES BX,[BP + 0x20]
  00b1:05d6  MOV AX,word ptr ES:[BX + 0x8]
  00b1:05da  ADD AX,word ptr ES:[BX + 0xe]
  00b1:05de  PUSH AX
  00b1:05df  CALLF 0x01e2:0259
  00b1:05e4  LES BX,[BP + 0xc]
  00b1:05e7  MOV word ptr ES:[BX],AX
  00b1:05ea  LES BX,[BP + 0x10]
  00b1:05ed  PUSH word ptr ES:[BX]
  00b1:05f0  LES BX,[BP + 0x20]
  00b1:05f3  PUSH word ptr ES:[BX + 0xa]
  00b1:05f7  CALLF 0x01e2:0240
  00b1:05fc  LES BX,[BP + 0x10]
  00b1:05ff  MOV word ptr ES:[BX],AX
  00b1:0602  LES BX,[BP + 0x8]
  00b1:0605  PUSH word ptr ES:[BX]
  00b1:0608  LES BX,[BP + 0x20]
  00b1:060b  MOV AX,word ptr ES:[BX + 0xa]
  00b1:060f  ADD AX,word ptr ES:[BX + 0xc]
  00b1:0613  PUSH AX
  00b1:0614  CALLF 0x01e2:0259
  00b1:0619  LES BX,[BP + 0x8]
  00b1:061c  MOV word ptr ES:[BX],AX
  00b1:061f  MOV SP,BP
  00b1:0621  POP BP
  00b1:0622  POP DS
  00b1:0623  RETF 0x1c

DEWRUT_26_JUN_84_0626:
  00b1:0626  PUSH DS
  00b1:0627  MOV DS,word ptr CS:[0x0]
  00b1:062c  PUSH BP
  00b1:062d  MOV BP,SP
  00b1:062f  SUB SP,0x6
  00b1:0632  LES BX,[BP + 0x14]
  00b1:0635  LES BX,ES:[BX + 0x2]
  00b1:0639  MOV word ptr [BP + -0x4],BX
  00b1:063c  MOV word ptr [BP + -0x2],ES
  00b1:063f  LES SI,[BP + 0x10]
  00b1:0642  MOV byte ptr ES:[SI],0x4
  00b1:0646  LES BX,[BP + -0x4]
  00b1:0649  CMP byte ptr ES:[BX + 0x3],0x0
  00b1:064e  JNZ 0x00b1:065a
  00b1:0650  LES BX,[BP + 0x10]
  00b1:0653  MOV byte ptr ES:[BX + 0x5],0x3
  00b1:0658  JMP 0x00b1:0662
  00b1:065a  LES BX,[BP + 0x10]
  00b1:065d  MOV byte ptr ES:[BX + 0x5],0x4
  00b1:0662  LES BX,[BP + 0x14]
  00b1:0665  PUSH ES
  00b1:0666  PUSH BX
  00b1:0667  LES AX,[BP + 0x10]
  00b1:066a  PUSH ES
  00b1:066b  PUSH AX
  00b1:066c  MOV BX,AX
  00b1:066e  LEA AX,[BX + 0x8]
  00b1:0671  PUSH ES
  00b1:0672  PUSH AX
  00b1:0673  CALLF 0x016e:0002
  00b1:0678  MOV word ptr [BP + -0x6],AX
  00b1:067b  MOV SP,BP
  00b1:067d  POP BP
  00b1:067e  POP DS
  00b1:067f  RETF 0x10

DEWRUT_26_JUN_84_0682:
  00b1:0682  PUSH DS
  00b1:0683  MOV DS,word ptr CS:[0x0]
  00b1:0688  PUSH BP
  00b1:0689  MOV BP,SP
  00b1:068b  SUB SP,0xe
  00b1:068e  MOV AX,0x0
  00b1:0691  MOV DX,AX
  00b1:0693  MOV word ptr [BP + -0x6],AX
  00b1:0696  MOV word ptr [BP + -0x4],DX
  00b1:0699  MOV word ptr [BP + -0x2],0x0
  00b1:069e  LES BX,[BP + 0xc]
  00b1:06a1  PUSH ES
  00b1:06a2  PUSH BX
  00b1:06a3  LES BX,[BP + -0x6]
  00b1:06a6  PUSH ES
  00b1:06a7  PUSH BX
  00b1:06a8  MOV AL,0x1
  00b1:06aa  PUSH AX
  00b1:06ab  MOV AL,0xff
  00b1:06ad  PUSH AX
  00b1:06ae  CALLF 0x0130:0002
  00b1:06b3  MOV word ptr [BP + -0x6],BX
  00b1:06b6  MOV word ptr [BP + -0x4],ES
  00b1:06b9  MOV AX,ES
  00b1:06bb  OR AX,BX
  00b1:06bd  JNZ 0x00b1:06c6
  00b1:06bf  MOV BX,0x0
  00b1:06c2  MOV BX,ES
  00b1:06c4  JMP 0x00b1:070f
  00b1:06c6  LES AX,[BP + 0x8]
  00b1:06c9  MOV SI,ES
  00b1:06cb  CMP SI,word ptr [BP + -0x4]
  00b1:06ce  JNZ 0x00b1:06d3
  00b1:06d0  CMP AX,word ptr [BP + -0x6]
  00b1:06d3  JNZ 0x00b1:0716
  00b1:06d5  LES BX,[BP + 0xc]
  00b1:06d8  PUSH ES
  00b1:06d9  PUSH BX
  00b1:06da  MOV AX,0x0
  00b1:06dd  MOV DX,AX
  00b1:06df  PUSH DX
  00b1:06e0  PUSH AX
  00b1:06e1  MOV AL,0x6
  00b1:06e3  PUSH AX
  00b1:06e4  MOV AL,0xff
  00b1:06e6  PUSH AX
  00b1:06e7  CALLF 0x0130:0002
  00b1:06ec  MOV word ptr [BP + -0xa],BX
  00b1:06ef  MOV word ptr [BP + -0x8],ES
  00b1:06f2  PUSH ES
  00b1:06f3  PUSH BX
  00b1:06f4  MOV AX,0x12
  00b1:06f7  PUSH AX
  00b1:06f8  CALLF 0x01e2:0002
  00b1:06fd  MOV word ptr [BP + -0xe],BX
  00b1:0700  MOV word ptr [BP + -0xc],ES
  00b1:0703  MOV AX,word ptr [BP + -0x2]
  00b1:0706  MOV CX,0xe
  00b1:0709  MUL CX
  00b1:070b  MOV SI,AX
  00b1:070d  LEA BX,[BX + SI]
  00b1:070f  MOV SP,BP
  00b1:0711  POP BP
  00b1:0712  POP DS
  00b1:0713  RETF 0x8
  00b1:0716  INC word ptr [BP + -0x2]
  00b1:0719  JMP 0x00b1:069e

FUN_00b1_071b:
  00b1:071b  PUSH BP
  00b1:071c  MOV BP,SP
  00b1:071e  LES BX,[BP + 0x8]
  00b1:0721  CMP byte ptr ES:[BX + 0x1d],0x1
  00b1:0726  JNZ 0x00b1:0745
  00b1:0728  PUSH ES
  00b1:0729  LES SI,[BP + 0x4]
  00b1:072c  MOV AX,word ptr ES:[SI + 0x2]
  00b1:0730  POP ES
  00b1:0731  CMP AX,word ptr ES:[BX + 0x1b]
  00b1:0735  JNZ 0x00b1:0745
  00b1:0737  PUSH ES
  00b1:0738  LES SI,[BP + 0x4]
  00b1:073b  MOV AX,word ptr ES:[SI]
  00b1:073e  POP ES
  00b1:073f  CMP AX,word ptr ES:[BX + 0x19]
  00b1:0743  JA 0x00b1:07ba
  00b1:0745  LES BX,[BP + 0x8]
  00b1:0748  CMP byte ptr ES:[BX + 0x1d],0x0
  00b1:074d  JNZ 0x00b1:076c
  00b1:074f  PUSH ES
  00b1:0750  LES SI,[BP + 0x4]
  00b1:0753  MOV AX,word ptr ES:[SI + 0x2]
  00b1:0757  POP ES
  00b1:0758  CMP AX,word ptr ES:[BX + 0x1b]
  00b1:075c  JNZ 0x00b1:076c
  00b1:075e  PUSH ES
  00b1:075f  LES SI,[BP + 0x4]
  00b1:0762  MOV AX,word ptr ES:[SI]
  00b1:0765  POP ES
  00b1:0766  CMP AX,word ptr ES:[BX + 0x19]
  00b1:076a  JC 0x00b1:07ba
  00b1:076c  LES BX,[BP + 0x8]
  00b1:076f  CMP byte ptr ES:[BX + 0x1d],0x2
  00b1:0774  JNZ 0x00b1:0793
  00b1:0776  PUSH ES
  00b1:0777  LES SI,[BP + 0x4]
  00b1:077a  MOV AX,word ptr ES:[SI]
  00b1:077d  POP ES
  00b1:077e  CMP AX,word ptr ES:[BX + 0x19]
  00b1:0782  JNZ 0x00b1:0793
  00b1:0784  PUSH ES
  00b1:0785  LES SI,[BP + 0x4]
  00b1:0788  MOV AX,word ptr ES:[SI + 0x2]
  00b1:078c  POP ES
  00b1:078d  CMP AX,word ptr ES:[BX + 0x1b]
  00b1:0791  JC 0x00b1:07ba
  00b1:0793  LES BX,[BP + 0x8]
  00b1:0796  CMP byte ptr ES:[BX + 0x1d],0x3
  00b1:079b  JNZ 0x00b1:07be
  00b1:079d  PUSH ES
  00b1:079e  LES SI,[BP + 0x4]
  00b1:07a1  MOV AX,word ptr ES:[SI]
  00b1:07a4  POP ES
  00b1:07a5  CMP AX,word ptr ES:[BX + 0x19]
  00b1:07a9  JNZ 0x00b1:07be
  00b1:07ab  PUSH ES
  00b1:07ac  LES SI,[BP + 0x4]
  00b1:07af  MOV AX,word ptr ES:[SI + 0x2]
  00b1:07b3  POP ES
  00b1:07b4  CMP AX,word ptr ES:[BX + 0x1b]
  00b1:07b8  JBE 0x00b1:07be
  00b1:07ba  MOV AL,0xff
  00b1:07bc  JMP 0x00b1:07c0
  00b1:07be  MOV AL,0x0
  00b1:07c0  POP BP
  00b1:07c1  RET 0x8

FUN_00b1_07c4:
  00b1:07c4  PUSH BP
  00b1:07c5  MOV BP,SP
  00b1:07c7  SUB SP,0x12
  00b1:07ca  LES BX,[BP + 0xc]
  00b1:07cd  LES AX,ES:[BX]
  00b1:07d0  MOV word ptr [BP + -0xc],AX
  00b1:07d3  MOV word ptr [BP + -0xa],ES
  00b1:07d6  PUSH ES
  00b1:07d7  PUSH AX
  00b1:07d8  MOV AX,0x12
  00b1:07db  PUSH AX
  00b1:07dc  CALLF 0x01e2:0002
  00b1:07e1  MOV word ptr [BP + -0x10],BX
  00b1:07e4  MOV word ptr [BP + -0xe],ES
  00b1:07e7  LES BX,[BP + 0xc]
  00b1:07ea  MOV AL,byte ptr ES:[BX + 0x11]
  00b1:07ee  RCR AL,0x1
  00b1:07f0  JC 0x00b1:082a
  00b1:07f2  PUSH ES
  00b1:07f3  LES SI,[BP + 0x4]
  00b1:07f6  MOV AX,word ptr ES:[SI]
  00b1:07f9  POP ES
  00b1:07fa  MOV word ptr ES:[BX + 0x19],AX
  00b1:07fe  PUSH ES
  00b1:07ff  LES SI,[BP + 0x4]
  00b1:0802  MOV AX,word ptr ES:[SI + 0x2]
  00b1:0806  POP ES
  00b1:0807  MOV word ptr ES:[BX + 0x1b],AX
  00b1:080b  LES BX,[BP + 0x4]
  00b1:080e  PUSH ES
  00b1:080f  PUSH BX
  00b1:0810  LES BX,[BP + 0x8]
  00b1:0813  PUSH ES
  00b1:0814  PUSH BX
  00b1:0815  CALLF 0x00b1:0002
  00b1:081a  LES BX,[BP + 0xc]
  00b1:081d  MOV byte ptr ES:[BX + 0x1d],AL
  00b1:0821  MOV word ptr ES:[BX + 0x1e],0x0
  00b1:0827  JMP 0x00b1:0984
  00b1:082a  LES BX,[BP + 0xc]
  00b1:082d  MOV SI,word ptr ES:[BX + 0x1e]
  00b1:0831  DEC SI
  00b1:0832  SHL SI,0x1
  00b1:0834  SHL SI,0x1
  00b1:0836  PUSH BX
  00b1:0837  PUSH ES
  00b1:0838  LES BX,[BP + -0x10]
  00b1:083b  MOV AL,byte ptr ES:[BX + SI]
  00b1:083e  POP DI
  00b1:083f  POP BX
  00b1:0840  MOV DI,ES
  00b1:0842  MOV byte ptr ES:[BX + 0x1d],AL
  00b1:0846  PUSH ES
  00b1:0847  PUSH BX
  00b1:0848  LES BX,[BP + 0x8]
  00b1:084b  PUSH ES
  00b1:084c  PUSH BX
  00b1:084d  CALL 0x00b1:071b
  00b1:0850  RCR AL,0x1
  00b1:0852  JNC 0x00b1:0827
  00b1:0854  LES BX,[BP + 0xc]
  00b1:0857  DEC word ptr ES:[BX + 0x1e]
  00b1:085b  JNZ 0x00b1:088b
  00b1:085d  PUSH ES
  00b1:085e  LES SI,[BP + 0x4]
  00b1:0861  MOV AX,word ptr ES:[SI]
  00b1:0864  POP ES
  00b1:0865  MOV word ptr ES:[BX + 0x19],AX
  00b1:0869  PUSH ES
  00b1:086a  LES SI,[BP + 0x4]
  00b1:086d  MOV AX,word ptr ES:[SI + 0x2]
  00b1:0871  POP ES
  00b1:0872  MOV word ptr ES:[BX + 0x1b],AX
  00b1:0876  LES BX,[BP + 0x4]
  00b1:0879  PUSH ES
  00b1:087a  PUSH BX
  00b1:087b  LES BX,[BP + 0x8]
  00b1:087e  PUSH ES
  00b1:087f  PUSH BX
  00b1:0880  CALLF 0x00b1:0002
  00b1:0885  LES BX,[BP + 0xc]
  00b1:0888  JMP 0x00b1:0980
  00b1:088b  MOV AX,0xffff
  00b1:088e  PUSH AX
  00b1:088f  LES AX,[BP + -0xc]
  00b1:0892  PUSH ES
  00b1:0893  PUSH AX
  00b1:0894  MOV BX,AX
  00b1:0896  PUSH word ptr ES:[BX + 0x1]
  00b1:089a  CALLF 0x01e2:0002
  00b1:089f  PUSH ES
  00b1:08a0  PUSH BX
  00b1:08a1  CALL 0x00b1:098d
  00b1:08a4  LES BX,[BP + -0xc]
  00b1:08a7  MOV AX,word ptr ES:[BX + 0x1]
  00b1:08ab  MOV word ptr [BP + -0x2],AX
  00b1:08ae  MOV AX,word ptr ES:[BX + 0xf]
  00b1:08b2  MOV word ptr [BP + -0x4],AX
  00b1:08b5  LES SI,[BP + 0xc]
  00b1:08b8  MOV AX,word ptr ES:[SI + 0x1e]
  00b1:08bc  SHL AX,0x1
  00b1:08be  SHL AX,0x1
  00b1:08c0  PUSH AX
  00b1:08c1  ADD AX,0x12
  00b1:08c4  INC AX
  00b1:08c5  LES BX,[BP + -0xc]
  00b1:08c8  MOV word ptr ES:[BX + 0x1],AX
  00b1:08cc  POP CX
  00b1:08cd  ADD CX,0x4
  00b1:08d0  INC CX
  00b1:08d1  MOV word ptr ES:[BX + 0xf],CX
  00b1:08d5  PUSH ES
  00b1:08d6  PUSH BX
  00b1:08d7  DEC AX
  00b1:08d8  PUSH AX
  00b1:08d9  CALLF 0x01e2:0002
  00b1:08de  MOV word ptr [BP + -0x8],BX
  00b1:08e1  MOV word ptr [BP + -0x6],ES
  00b1:08e4  MOV AL,byte ptr ES:[BX]
  00b1:08e7  MOV byte ptr [BP + -0x11],AL
  00b1:08ea  MOV byte ptr ES:[BX],0x4
  00b1:08ee  LES BX,[BP + 0xc]
  00b1:08f1  MOV SI,word ptr ES:[BX + 0x1e]
  00b1:08f5  DEC SI
  00b1:08f6  SHL SI,0x1
  00b1:08f8  SHL SI,0x1
  00b1:08fa  LES BX,[BP + -0x10]
  00b1:08fd  INC word ptr ES:[BX + SI + 0x1]
  00b1:0901  LES BX,[BP + -0xc]
  00b1:0904  PUSH ES
  00b1:0905  PUSH BX
  00b1:0906  LES BX,[BP + 0x10]
  00b1:0909  PUSH ES
  00b1:090a  PUSH BX
  00b1:090b  LES BX,[BP + 0x8]
  00b1:090e  PUSH word ptr ES:[BX]
  00b1:0911  PUSH word ptr ES:[BX + 0x2]
  00b1:0915  LES BX,[BP + 0xc]
  00b1:0918  LEA AX,[BX + 0x1e]
  00b1:091b  PUSH ES
  00b1:091c  PUSH AX
  00b1:091d  LES BX,[BP + 0xc]
  00b1:0920  LEA AX,[BX + 0x19]
  00b1:0923  PUSH ES
  00b1:0924  PUSH AX
  00b1:0925  LES BX,[BP + 0xc]
  00b1:0928  LEA AX,[BX + 0x1b]
  00b1:092b  PUSH ES
  00b1:092c  PUSH AX
  00b1:092d  CALLF 0x00b1:004d
  00b1:0932  RCR AL,0x1
  00b1:0934  JNC 0x00b1:0968
  00b1:0936  MOV AX,word ptr [BP + -0x2]
  00b1:0939  LES BX,[BP + -0xc]
  00b1:093c  MOV word ptr ES:[BX + 0x1],AX
  00b1:0940  MOV AX,word ptr [BP + -0x4]
  00b1:0943  MOV word ptr ES:[BX + 0xf],AX
  00b1:0947  MOV AL,byte ptr [BP + -0x11]
  00b1:094a  LES BX,[BP + -0x8]
  00b1:094d  MOV byte ptr ES:[BX],AL
  00b1:0950  LES BX,[BP + 0xc]
  00b1:0953  MOV SI,word ptr ES:[BX + 0x1e]
  00b1:0957  DEC SI
  00b1:0958  SHL SI,0x1
  00b1:095a  SHL SI,0x1
  00b1:095c  LES BX,[BP + -0x10]
  00b1:095f  DEC word ptr ES:[BX + SI + 0x1]
  00b1:0963  MOV AX,0xfed9
  00b1:0966  JMP 0x00b1:0987
  00b1:0968  LES BX,[BP + 0xc]
  00b1:096b  MOV SI,word ptr ES:[BX + 0x1e]
  00b1:096f  DEC SI
  00b1:0970  SHL SI,0x1
  00b1:0972  SHL SI,0x1
  00b1:0974  PUSH BX
  00b1:0975  PUSH ES
  00b1:0976  LES BX,[BP + -0x10]
  00b1:0979  MOV AL,byte ptr ES:[BX + SI]
  00b1:097c  POP DI
  00b1:097d  POP BX
  00b1:097e  MOV DI,ES
  00b1:0980  MOV byte ptr ES:[BX + 0x1d],AL
  00b1:0984  MOV AX,0x2
  00b1:0987  MOV SP,BP
  00b1:0989  POP BP
  00b1:098a  RET 0x10

FUN_00b1_098d:
  00b1:098d  PUSH BP
  00b1:098e  MOV BP,SP
  00b1:0990  MOV AX,word ptr [BP + 0x8]
  00b1:0993  OR AX,AX
  00b1:0995  JGE 0x00b1:09ba
  00b1:0997  LES BX,[BP + 0x4]
  00b1:099a  PUSH ES
  00b1:099b  PUSH BX
  00b1:099c  SHL AX,0x1
  00b1:099e  SHL AX,0x1
  00b1:09a0  PUSH AX
  00b1:09a1  CALLF 0x01e2:0002
  00b1:09a6  MOV DI,BX
  00b1:09a8  PUSH ES
  00b1:09a9  LES SI,[BP + 0x4]
  00b1:09ac  MOV CX,0x1c
  00b1:09af  PUSH DS
  00b1:09b0  PUSH ES
  00b1:09b1  MOV ES,word ptr [BP + -0x2]
  00b1:09b4  POP DS
  00b1:09b5  CLD
  00b1:09b6  MOVSB.REP ES:DI,SI
  00b1:09b8  POP DS
  00b1:09b9  POP CX
  00b1:09ba  MOV AX,word ptr [BP + 0x8]
  00b1:09bd  OR AX,AX
  00b1:09bf  JLE 0x00b1:09ea
  00b1:09c1  LES BX,[BP + 0x4]
  00b1:09c4  PUSH ES
  00b1:09c5  PUSH BX
  00b1:09c6  SHL AX,0x1
  00b1:09c8  SHL AX,0x1
  00b1:09ca  PUSH AX
  00b1:09cb  CALLF 0x01e2:0002
  00b1:09d0  MOV DI,BX
  00b1:09d2  PUSH ES
  00b1:09d3  LES SI,[BP + 0x4]
  00b1:09d6  MOV CX,0x1c
  00b1:09d9  PUSH DS
  00b1:09da  PUSH ES
  00b1:09db  MOV ES,word ptr [BP + -0x2]
  00b1:09de  POP DS
  00b1:09df  ADD SI,CX
  00b1:09e1  DEC SI
  00b1:09e2  ADD DI,CX
  00b1:09e4  DEC DI
  00b1:09e5  STD
  00b1:09e6  MOVSB.REP ES:DI,SI
  00b1:09e8  POP DS
  00b1:09e9  POP CX
  00b1:09ea  POP BP
  00b1:09eb  RET 0x6

DEWRUT_26_JUN_84_09ee:
  00b1:09ee  PUSH DS
  00b1:09ef  MOV DS,word ptr CS:[0x0]
  00b1:09f4  PUSH BP
  00b1:09f5  MOV BP,SP
  00b1:09f7  SUB SP,0xa
  00b1:09fa  LES BX,[BP + 0x10]
  00b1:09fd  LES AX,ES:[BX]
  00b1:0a00  MOV word ptr [BP + -0x4],AX
  00b1:0a03  MOV word ptr [BP + -0x2],ES
  00b1:0a06  PUSH ES
  00b1:0a07  PUSH AX
  00b1:0a08  MOV AX,0x12
  00b1:0a0b  PUSH AX
  00b1:0a0c  CALLF 0x01e2:0002
  00b1:0a11  MOV word ptr [BP + -0x8],BX
  00b1:0a14  MOV word ptr [BP + -0x6],ES
  00b1:0a17  LES BX,[BP + 0x14]
  00b1:0a1a  PUSH ES
  00b1:0a1b  PUSH BX
  00b1:0a1c  LES BX,[BP + 0x10]
  00b1:0a1f  PUSH ES
  00b1:0a20  PUSH BX
  00b1:0a21  LES BX,[BP + 0xc]
  00b1:0a24  PUSH ES
  00b1:0a25  PUSH BX
  00b1:0a26  LES BX,[BP + 0x8]
  00b1:0a29  PUSH ES
  00b1:0a2a  PUSH BX
  00b1:0a2b  CALL 0x00b1:07c4
  00b1:0a2e  MOV word ptr [BP + -0xa],AX
  00b1:0a31  CMP AX,-0x1
  00b1:0a34  JLE 0x00b1:0a61
  00b1:0a36  LES BX,[BP + 0x10]
  00b1:0a39  MOV AX,word ptr ES:[BX + 0x1b]
  00b1:0a3d  LES SI,[BP + 0xc]
  00b1:0a40  CMP AX,word ptr ES:[SI + 0x2]
  00b1:0a44  JNZ 0x00b1:0a64
  00b1:0a46  PUSH ES
  00b1:0a47  LES BX,[BP + 0x10]
  00b1:0a4a  MOV AX,word ptr ES:[BX + 0x19]
  00b1:0a4e  POP ES
  00b1:0a4f  CMP AX,word ptr ES:[SI]
  00b1:0a52  JNZ 0x00b1:0a64
  00b1:0a54  LES BX,[BP + 0x10]
  00b1:0a57  CMP word ptr ES:[BX + 0x1e],0x0
  00b1:0a5c  JNZ 0x00b1:0a64
  00b1:0a5e  MOV AX,0xfd8a
  00b1:0a61  JMP 0x00b1:0c9a
  00b1:0a64  LES BX,[BP + 0x10]
  00b1:0a67  MOV AX,word ptr ES:[BX + 0x1b]
  00b1:0a6b  LES SI,[BP + 0xc]
  00b1:0a6e  CMP AX,word ptr ES:[SI + 0x2]
  00b1:0a72  JZ 0x00b1:0a85
  00b1:0a74  PUSH ES
  00b1:0a75  LES BX,[BP + 0x10]
  00b1:0a78  MOV AX,word ptr ES:[BX + 0x19]
  00b1:0a7c  POP ES
  00b1:0a7d  CMP AX,word ptr ES:[SI]
  00b1:0a80  JZ 0x00b1:0a85
  00b1:0a82  JMP 0x00b1:0b55
  00b1:0a85  LES BX,[BP + 0x10]
  00b1:0a88  MOV AX,word ptr ES:[BX + 0x1b]
  00b1:0a8c  LES SI,[BP + 0xc]
  00b1:0a8f  CMP AX,word ptr ES:[SI + 0x2]
  00b1:0a93  JNZ 0x00b1:0aba
  00b1:0a95  LES BX,[BP + 0x10]
  00b1:0a98  CMP word ptr ES:[BX + 0x1e],0x0
  00b1:0a9d  JZ 0x00b1:0aba
  00b1:0a9f  MOV AL,byte ptr ES:[BX + 0x1d]
  00b1:0aa3  CMP AL,0x1
  00b1:0aa5  JZ 0x00b1:0aab
  00b1:0aa7  OR AL,AL
  00b1:0aa9  JNZ 0x00b1:0aba
  00b1:0aab  LES BX,[BP + 0x10]
  00b1:0aae  MOV AX,word ptr ES:[BX + 0x19]
  00b1:0ab2  LES SI,[BP + 0xc]
  00b1:0ab5  SUB AX,word ptr ES:[SI]
  00b1:0ab8  JMP 0x00b1:0aed
  00b1:0aba  LES BX,[BP + 0x10]
  00b1:0abd  MOV AX,word ptr ES:[BX + 0x19]
  00b1:0ac1  LES SI,[BP + 0xc]
  00b1:0ac4  CMP AX,word ptr ES:[SI]
  00b1:0ac7  JNZ 0x00b1:0b09
  00b1:0ac9  LES BX,[BP + 0x10]
  00b1:0acc  CMP word ptr ES:[BX + 0x1e],0x0
  00b1:0ad1  JZ 0x00b1:0b09
  00b1:0ad3  MOV AL,byte ptr ES:[BX + 0x1d]
  00b1:0ad7  CMP AL,0x2
  00b1:0ad9  JZ 0x00b1:0adf
  00b1:0adb  CMP AL,0x3
  00b1:0add  JNZ 0x00b1:0b09
  00b1:0adf  LES BX,[BP + 0x10]
  00b1:0ae2  MOV AX,word ptr ES:[BX + 0x1b]
  00b1:0ae6  LES SI,[BP + 0xc]
  00b1:0ae9  SUB AX,word ptr ES:[SI + 0x2]
  00b1:0aed  OR AX,AX
  00b1:0aef  JNS 0x00b1:0af3
  00b1:0af1  NEG AX
  00b1:0af3  LES SI,[BP + 0x10]
  00b1:0af6  MOV SI,word ptr ES:[SI + 0x1e]
  00b1:0afa  DEC SI
  00b1:0afb  SHL SI,0x1
  00b1:0afd  SHL SI,0x1
  00b1:0aff  LES BX,[BP + -0x8]
  00b1:0b02  ADD word ptr ES:[BX + SI + 0x1],AX
  00b1:0b06  JMP 0x00b1:0c97
  00b1:0b09  MOV AX,0x1
  00b1:0b0c  PUSH AX
  00b1:0b0d  LES AX,[BP + -0x4]
  00b1:0b10  PUSH ES
  00b1:0b11  PUSH AX
  00b1:0b12  MOV BX,AX
  00b1:0b14  PUSH word ptr ES:[BX + 0x1]
  00b1:0b18  CALLF 0x01e2:0002
  00b1:0b1d  PUSH ES
  00b1:0b1e  PUSH BX
  00b1:0b1f  CALL 0x00b1:098d
  00b1:0b22  LES BX,[BP + -0x4]
  00b1:0b25  PUSH ES
  00b1:0b26  PUSH BX
  00b1:0b27  LES BX,[BP + 0x14]
  00b1:0b2a  PUSH ES
  00b1:0b2b  PUSH BX
  00b1:0b2c  LES BX,[BP + 0x10]
  00b1:0b2f  LEA AX,[BX + 0x1d]
  00b1:0b32  PUSH ES
  00b1:0b33  PUSH AX
  00b1:0b34  LES BX,[BP + 0x10]
  00b1:0b37  PUSH word ptr ES:[BX + 0x1e]
  00b1:0b3b  PUSH word ptr ES:[BX + 0x19]
  00b1:0b3f  PUSH word ptr ES:[BX + 0x1b]
  00b1:0b43  LES BX,[BP + 0xc]
  00b1:0b46  PUSH word ptr ES:[BX]
  00b1:0b49  PUSH word ptr ES:[BX + 0x2]
  00b1:0b4d  CALLF 0x00b1:0345
  00b1:0b52  JMP 0x00b1:0c9a
  00b1:0b55  MOV AX,0x2
  00b1:0b58  PUSH AX
  00b1:0b59  LES AX,[BP + -0x4]
  00b1:0b5c  PUSH ES
  00b1:0b5d  PUSH AX
  00b1:0b5e  MOV BX,AX
  00b1:0b60  PUSH word ptr ES:[BX + 0x1]
  00b1:0b64  CALLF 0x01e2:0002
  00b1:0b69  PUSH ES
  00b1:0b6a  PUSH BX
  00b1:0b6b  CALL 0x00b1:098d
  00b1:0b6e  LES BX,[BP + 0x10]
  00b1:0b71  MOV AL,byte ptr ES:[BX + 0x1d]
  00b1:0b75  CMP AL,0x1
  00b1:0b77  JZ 0x00b1:0b80
  00b1:0b79  OR AL,AL
  00b1:0b7b  JZ 0x00b1:0b80
  00b1:0b7d  JMP 0x00b1:0c0a
  00b1:0b80  LES BX,[BP + -0x4]
  00b1:0b83  PUSH ES
  00b1:0b84  PUSH BX
  00b1:0b85  LES BX,[BP + 0x14]
  00b1:0b88  PUSH ES
  00b1:0b89  PUSH BX
  00b1:0b8a  LES BX,[BP + 0x10]
  00b1:0b8d  LEA AX,[BX + 0x1d]
  00b1:0b90  PUSH ES
  00b1:0b91  PUSH AX
  00b1:0b92  LES BX,[BP + 0x10]
  00b1:0b95  PUSH word ptr ES:[BX + 0x1e]
  00b1:0b99  MOV AX,word ptr ES:[BX + 0x19]
  00b1:0b9d  PUSH AX
  00b1:0b9e  PUSH word ptr ES:[BX + 0x1b]
  00b1:0ba2  PUSH AX
  00b1:0ba3  LES BX,[BP + 0xc]
  00b1:0ba6  PUSH word ptr ES:[BX + 0x2]
  00b1:0baa  CALLF 0x00b1:0345
  00b1:0baf  MOV word ptr [BP + -0xa],AX
  00b1:0bb2  CMP AX,-0x1
  00b1:0bb5  JLE 0x00b1:0b52
  00b1:0bb7  LES BX,[BP + -0x4]
  00b1:0bba  PUSH ES
  00b1:0bbb  PUSH BX
  00b1:0bbc  LES BX,[BP + 0x14]
  00b1:0bbf  PUSH ES
  00b1:0bc0  PUSH BX
  00b1:0bc1  LES BX,[BP + 0x10]
  00b1:0bc4  LEA AX,[BX + 0x1d]
  00b1:0bc7  PUSH ES
  00b1:0bc8  PUSH AX
  00b1:0bc9  LES BX,[BP + 0x10]
  00b1:0bcc  MOV AX,word ptr ES:[BX + 0x1e]
  00b1:0bd0  INC AX
  00b1:0bd1  PUSH AX
  00b1:0bd2  PUSH word ptr ES:[BX + 0x19]
  00b1:0bd6  LES BX,[BP + 0xc]
  00b1:0bd9  MOV AX,word ptr ES:[BX + 0x2]
  00b1:0bdd  PUSH AX
  00b1:0bde  PUSH word ptr ES:[BX]
  00b1:0be1  PUSH AX
  00b1:0be2  CALLF 0x00b1:0345
  00b1:0be7  MOV word ptr [BP + -0xa],AX
  00b1:0bea  CMP AX,-0x1
  00b1:0bed  JG 0x00b1:0c07
  00b1:0bef  LES BX,[BP + 0x14]
  00b1:0bf2  PUSH ES
  00b1:0bf3  PUSH BX
  00b1:0bf4  PUSH AX
  00b1:0bf5  CALLF 0x0182:0002
  00b1:0bfa  LES BX,[BP + 0x10]
  00b1:0bfd  MOV AX,word ptr ES:[BX + 0x19]
  00b1:0c01  LES BX,[BP + 0xc]
  00b1:0c04  MOV word ptr ES:[BX],AX
  00b1:0c07  JMP 0x00b1:0c97
  00b1:0c0a  LES BX,[BP + -0x4]
  00b1:0c0d  PUSH ES
  00b1:0c0e  PUSH BX
  00b1:0c0f  LES BX,[BP + 0x14]
  00b1:0c12  PUSH ES
  00b1:0c13  PUSH BX
  00b1:0c14  LES BX,[BP + 0x10]
  00b1:0c17  LEA AX,[BX + 0x1d]
  00b1:0c1a  PUSH ES
  00b1:0c1b  PUSH AX
  00b1:0c1c  LES BX,[BP + 0x10]
  00b1:0c1f  PUSH word ptr ES:[BX + 0x1e]
  00b1:0c23  PUSH word ptr ES:[BX + 0x19]
  00b1:0c27  MOV AX,word ptr ES:[BX + 0x1b]
  00b1:0c2b  PUSH AX
  00b1:0c2c  LES SI,[BP + 0xc]
  00b1:0c2f  PUSH word ptr ES:[SI]
  00b1:0c32  PUSH AX
  00b1:0c33  CALLF 0x00b1:0345
  00b1:0c38  MOV word ptr [BP + -0xa],AX
  00b1:0c3b  CMP AX,-0x1
  00b1:0c3e  JLE 0x00b1:0c9a
  00b1:0c40  LES BX,[BP + -0x4]
  00b1:0c43  PUSH ES
  00b1:0c44  PUSH BX
  00b1:0c45  LES BX,[BP + 0x14]
  00b1:0c48  PUSH ES
  00b1:0c49  PUSH BX
  00b1:0c4a  LES BX,[BP + 0x10]
  00b1:0c4d  LEA AX,[BX + 0x1d]
  00b1:0c50  PUSH ES
  00b1:0c51  PUSH AX
  00b1:0c52  LES BX,[BP + 0x10]
  00b1:0c55  MOV AX,word ptr ES:[BX + 0x1e]
  00b1:0c59  INC AX
  00b1:0c5a  PUSH AX
  00b1:0c5b  LES SI,[BP + 0xc]
  00b1:0c5e  MOV AX,word ptr ES:[SI]
  00b1:0c61  PUSH AX
  00b1:0c62  LES BX,[BP + 0x10]
  00b1:0c65  PUSH word ptr ES:[BX + 0x1b]
  00b1:0c69  PUSH AX
  00b1:0c6a  LES BX,[BP + 0xc]
  00b1:0c6d  PUSH word ptr ES:[BX + 0x2]
  00b1:0c71  CALLF 0x00b1:0345
  00b1:0c76  MOV word ptr [BP + -0xa],AX
  00b1:0c79  CMP AX,-0x1
  00b1:0c7c  JG 0x00b1:0c97
  00b1:0c7e  LES BX,[BP + 0x10]
  00b1:0c81  MOV CX,word ptr ES:[BX + 0x1b]
  00b1:0c85  LES BX,[BP + 0xc]
  00b1:0c88  MOV word ptr ES:[BX + 0x2],CX
  00b1:0c8c  LES BX,[BP + 0x14]
  00b1:0c8f  PUSH ES
  00b1:0c90  PUSH BX
  00b1:0c91  PUSH AX
  00b1:0c92  CALLF 0x0182:0002
  00b1:0c97  MOV AX,0x2
  00b1:0c9a  MOV SP,BP
  00b1:0c9c  POP BP
  00b1:0c9d  POP DS
  00b1:0c9e  RETF 0x10

FUN_00b1_0ca1:
  00b1:0ca1  PUSH BP
  00b1:0ca2  MOV BP,SP
  00b1:0ca4  SUB SP,0x12
  00b1:0ca7  LES BX,[BP + 0xc]
  00b1:0caa  LES AX,ES:[BX]
  00b1:0cad  MOV word ptr [BP + -0xe],AX
  00b1:0cb0  MOV word ptr [BP + -0xc],ES
  00b1:0cb3  PUSH ES
  00b1:0cb4  PUSH AX
  00b1:0cb5  MOV AX,0x12
  00b1:0cb8  PUSH AX
  00b1:0cb9  CALLF 0x01e2:0002
  00b1:0cbe  MOV word ptr [BP + -0x12],BX
  00b1:0cc1  MOV word ptr [BP + -0x10],ES
  00b1:0cc4  LES SI,[BP + 0x8]
  00b1:0cc7  MOV AX,word ptr ES:[SI]
  00b1:0cca  MOV word ptr [BP + -0x4],AX
  00b1:0ccd  MOV CX,word ptr ES:[SI + 0x2]
  00b1:0cd1  MOV word ptr [BP + -0x2],CX
  00b1:0cd4  LES BX,[BP + 0xc]
  00b1:0cd7  MOV SI,word ptr ES:[BX + 0x1e]
  00b1:0cdb  SHL SI,0x1
  00b1:0cdd  SHL SI,0x1
  00b1:0cdf  LES BX,[BP + -0x12]
  00b1:0ce2  CMP byte ptr ES:[BX + SI],0x0
  00b1:0ce6  JNZ 0x00b1:0d61
  00b1:0ce8  LES DI,[BP + 0xc]
  00b1:0ceb  MOV SI,word ptr ES:[DI + 0x1e]
  00b1:0cef  PUSH SI
  00b1:0cf0  SHL SI,0x1
  00b1:0cf2  SHL SI,0x1
  00b1:0cf4  LES BX,[BP + -0x12]
  00b1:0cf7  SUB AX,word ptr ES:[BX + SI + 0x1]
  00b1:0cfb  INC AX
  00b1:0cfc  POP SI
  00b1:0cfd  PUSH SI
  00b1:0cfe  SUB SI,0x2
  00b1:0d01  SHL SI,0x1
  00b1:0d03  SHL SI,0x1
  00b1:0d05  ADD AX,word ptr ES:[BX + SI + 0x1]
  00b1:0d09  MOV word ptr [BP + -0x6],AX
  00b1:0d0c  POP SI
  00b1:0d0d  DEC SI
  00b1:0d0e  SHL SI,0x1
  00b1:0d10  SHL SI,0x1
  00b1:0d12  CMP byte ptr ES:[BX + SI],0x3
  00b1:0d16  JNZ 0x00b1:0d2c
  00b1:0d18  LES DI,[BP + 0xc]
  00b1:0d1b  MOV DI,word ptr ES:[DI + 0x1e]
  00b1:0d1f  DEC DI
  00b1:0d20  LES BX,[BP + -0x12]
  00b1:0d23  ADD CX,word ptr ES:[BX + SI + 0x1]
  00b1:0d27  MOV word ptr [BP + -0x8],CX
  00b1:0d2a  JMP 0x00b1:0d49
  00b1:0d2c  LES BX,[BP + 0xc]
  00b1:0d2f  MOV SI,word ptr ES:[BX + 0x1e]
  00b1:0d33  DEC SI
  00b1:0d34  SHL SI,0x1
  00b1:0d36  SHL SI,0x1
  00b1:0d38  LES BX,[BP + 0x8]
  00b1:0d3b  MOV AX,word ptr ES:[BX + 0x2]
  00b1:0d3f  LES BX,[BP + -0x12]
  00b1:0d42  SUB AX,word ptr ES:[BX + SI + 0x1]
  00b1:0d46  MOV word ptr [BP + -0x8],AX
  00b1:0d49  LES BX,[BP + 0x8]
  00b1:0d4c  MOV AX,word ptr [BP + -0x6]
  00b1:0d4f  CMP word ptr ES:[BX],AX
  00b1:0d52  JBE 0x00b1:0d57
  00b1:0d54  MOV word ptr ES:[BX],AX
  00b1:0d57  MOV AX,word ptr [BP + -0x8]
  00b1:0d5a  LES BX,[BP + 0x8]
  00b1:0d5d  MOV word ptr ES:[BX + 0x2],AX
  00b1:0d61  LES BX,[BP + 0xc]
  00b1:0d64  MOV SI,word ptr ES:[BX + 0x1e]
  00b1:0d68  SHL SI,0x1
  00b1:0d6a  SHL SI,0x1
  00b1:0d6c  LES BX,[BP + -0x12]
  00b1:0d6f  CMP byte ptr ES:[BX + SI],0x1
  00b1:0d73  JZ 0x00b1:0d78
  00b1:0d75  JMP 0x00b1:0dfb
  00b1:0d78  LES DI,[BP + 0xc]
  00b1:0d7b  MOV SI,word ptr ES:[DI + 0x1e]
  00b1:0d7f  PUSH SI
  00b1:0d80  SHL SI,0x1
  00b1:0d82  SHL SI,0x1
  00b1:0d84  LES BX,[BP + 0x8]
  00b1:0d87  MOV AX,word ptr ES:[BX]
  00b1:0d8a  LES BX,[BP + -0x12]
  00b1:0d8d  ADD AX,word ptr ES:[BX + SI + 0x1]
  00b1:0d91  DEC AX
  00b1:0d92  POP SI
  00b1:0d93  PUSH SI
  00b1:0d94  SUB SI,0x2
  00b1:0d97  SHL SI,0x1
  00b1:0d99  SHL SI,0x1
  00b1:0d9b  SUB AX,word ptr ES:[BX + SI + 0x1]
  00b1:0d9f  MOV word ptr [BP + -0x6],AX
  00b1:0da2  POP SI
  00b1:0da3  DEC SI
  00b1:0da4  SHL SI,0x1
  00b1:0da6  SHL SI,0x1
  00b1:0da8  CMP byte ptr ES:[BX + SI],0x3
  00b1:0dac  JNZ 0x00b1:0dc6
  00b1:0dae  LES DI,[BP + 0xc]
  00b1:0db1  MOV DI,word ptr ES:[DI + 0x1e]
  00b1:0db5  DEC DI
  00b1:0db6  LES BX,[BP + 0x8]
  00b1:0db9  MOV AX,word ptr ES:[BX + 0x2]
  00b1:0dbd  LES BX,[BP + -0x12]
  00b1:0dc0  ADD AX,word ptr ES:[BX + SI + 0x1]
  00b1:0dc4  JMP 0x00b1:0de0
  00b1:0dc6  LES BX,[BP + 0xc]
  00b1:0dc9  MOV SI,word ptr ES:[BX + 0x1e]
  00b1:0dcd  DEC SI
  00b1:0dce  SHL SI,0x1
  00b1:0dd0  SHL SI,0x1
  00b1:0dd2  LES BX,[BP + 0x8]
  00b1:0dd5  MOV AX,word ptr ES:[BX + 0x2]
  00b1:0dd9  LES BX,[BP + -0x12]
  00b1:0ddc  SUB AX,word ptr ES:[BX + SI + 0x1]
  00b1:0de0  MOV word ptr [BP + -0x8],AX
  00b1:0de3  LES BX,[BP + 0x8]
  00b1:0de6  MOV AX,word ptr [BP + -0x6]
  00b1:0de9  CMP word ptr ES:[BX],AX
  00b1:0dec  JNC 0x00b1:0df1
  00b1:0dee  MOV word ptr ES:[BX],AX
  00b1:0df1  MOV AX,word ptr [BP + -0x8]
  00b1:0df4  LES BX,[BP + 0x8]
  00b1:0df7  MOV word ptr ES:[BX + 0x2],AX
  00b1:0dfb  LES BX,[BP + 0xc]
  00b1:0dfe  MOV SI,word ptr ES:[BX + 0x1e]
  00b1:0e02  SHL SI,0x1
  00b1:0e04  SHL SI,0x1
  00b1:0e06  LES BX,[BP + -0x12]
  00b1:0e09  MOV AL,0x2
  00b1:0e0b  CMP byte ptr ES:[BX + SI],AL
  00b1:0e0e  JZ 0x00b1:0e13
  00b1:0e10  JMP 0x00b1:0e97
  00b1:0e13  LES DI,[BP + 0xc]
  00b1:0e16  MOV SI,word ptr ES:[DI + 0x1e]
  00b1:0e1a  PUSH SI
  00b1:0e1b  SHL SI,0x1
  00b1:0e1d  SHL SI,0x1
  00b1:0e1f  LES BX,[BP + 0x8]
  00b1:0e22  MOV CX,word ptr ES:[BX + 0x2]
  00b1:0e26  LES BX,[BP + -0x12]
  00b1:0e29  SUB CX,word ptr ES:[BX + SI + 0x1]
  00b1:0e2d  INC CX
  00b1:0e2e  MOV AH,0x0
  00b1:0e30  POP SI
  00b1:0e31  PUSH SI
  00b1:0e32  SUB SI,AX
  00b1:0e34  SHL SI,0x1
  00b1:0e36  SHL SI,0x1
  00b1:0e38  ADD CX,word ptr ES:[BX + SI + 0x1]
  00b1:0e3c  MOV word ptr [BP + -0x8],CX
  00b1:0e3f  POP SI
  00b1:0e40  DEC SI
  00b1:0e41  SHL SI,0x1
  00b1:0e43  SHL SI,0x1
  00b1:0e45  CMP byte ptr ES:[BX + SI],0x1
  00b1:0e49  JNZ 0x00b1:0e62
  00b1:0e4b  LES DI,[BP + 0xc]
  00b1:0e4e  MOV DI,word ptr ES:[DI + 0x1e]
  00b1:0e52  DEC DI
  00b1:0e53  LES BX,[BP + 0x8]
  00b1:0e56  MOV AX,word ptr ES:[BX]
  00b1:0e59  LES BX,[BP + -0x12]
  00b1:0e5c  ADD AX,word ptr ES:[BX + SI + 0x1]
  00b1:0e60  JMP 0x00b1:0e7b
  00b1:0e62  LES BX,[BP + 0xc]
  00b1:0e65  MOV SI,word ptr ES:[BX + 0x1e]
  00b1:0e69  DEC SI
  00b1:0e6a  SHL SI,0x1
  00b1:0e6c  SHL SI,0x1
  00b1:0e6e  LES BX,[BP + 0x8]
  00b1:0e71  MOV AX,word ptr ES:[BX]
  00b1:0e74  LES BX,[BP + -0x12]
  00b1:0e77  SUB AX,word ptr ES:[BX + SI + 0x1]
  00b1:0e7b  MOV word ptr [BP + -0x6],AX
  00b1:0e7e  LES BX,[BP + 0x8]
  00b1:0e81  MOV AX,word ptr [BP + -0x8]
  00b1:0e84  CMP word ptr ES:[BX + 0x2],AX
  00b1:0e88  JBE 0x00b1:0e8e
  00b1:0e8a  MOV word ptr ES:[BX + 0x2],AX
  00b1:0e8e  MOV AX,word ptr [BP + -0x6]
  00b1:0e91  LES BX,[BP + 0x8]
  00b1:0e94  MOV word ptr ES:[BX],AX
  00b1:0e97  LES BX,[BP + 0xc]
  00b1:0e9a  MOV SI,word ptr ES:[BX + 0x1e]
  00b1:0e9e  SHL SI,0x1
  00b1:0ea0  SHL SI,0x1
  00b1:0ea2  LES BX,[BP + -0x12]
  00b1:0ea5  CMP byte ptr ES:[BX + SI],0x3
  00b1:0ea9  JZ 0x00b1:0eae
  00b1:0eab  JMP 0x00b1:0f31
  00b1:0eae  LES DI,[BP + 0xc]
  00b1:0eb1  MOV SI,word ptr ES:[DI + 0x1e]
  00b1:0eb5  PUSH SI
  00b1:0eb6  SHL SI,0x1
  00b1:0eb8  SHL SI,0x1
  00b1:0eba  LES BX,[BP + 0x8]
  00b1:0ebd  MOV AX,word ptr ES:[BX + 0x2]
  00b1:0ec1  LES BX,[BP + -0x12]
  00b1:0ec4  ADD AX,word ptr ES:[BX + SI + 0x1]
  00b1:0ec8  DEC AX
  00b1:0ec9  POP SI
  00b1:0eca  PUSH SI
  00b1:0ecb  SUB SI,0x2
  00b1:0ece  SHL SI,0x1
  00b1:0ed0  SHL SI,0x1
  00b1:0ed2  SUB AX,word ptr ES:[BX + SI + 0x1]
  00b1:0ed6  MOV word ptr [BP + -0x8],AX
  00b1:0ed9  POP SI
  00b1:0eda  DEC SI
  00b1:0edb  SHL SI,0x1
  00b1:0edd  SHL SI,0x1
  00b1:0edf  CMP byte ptr ES:[BX + SI],0x1
  00b1:0ee3  JNZ 0x00b1:0efc
  00b1:0ee5  LES DI,[BP + 0xc]
  00b1:0ee8  MOV DI,word ptr ES:[DI + 0x1e]
  00b1:0eec  DEC DI
  00b1:0eed  LES BX,[BP + 0x8]
  00b1:0ef0  MOV AX,word ptr ES:[BX]
  00b1:0ef3  LES BX,[BP + -0x12]
  00b1:0ef6  ADD AX,word ptr ES:[BX + SI + 0x1]
  00b1:0efa  JMP 0x00b1:0f15
  00b1:0efc  LES BX,[BP + 0xc]
  00b1:0eff  MOV SI,word ptr ES:[BX + 0x1e]
  00b1:0f03  DEC SI
  00b1:0f04  SHL SI,0x1
  00b1:0f06  SHL SI,0x1
  00b1:0f08  LES BX,[BP + 0x8]
  00b1:0f0b  MOV AX,word ptr ES:[BX]
  00b1:0f0e  LES BX,[BP + -0x12]
  00b1:0f11  SUB AX,word ptr ES:[BX + SI + 0x1]
  00b1:0f15  MOV word ptr [BP + -0x6],AX
  00b1:0f18  LES BX,[BP + 0x8]
  00b1:0f1b  MOV AX,word ptr [BP + -0x8]
  00b1:0f1e  CMP word ptr ES:[BX + 0x2],AX
  00b1:0f22  JNC 0x00b1:0f28
  00b1:0f24  MOV word ptr ES:[BX + 0x2],AX
  00b1:0f28  MOV AX,word ptr [BP + -0x6]
  00b1:0f2b  LES BX,[BP + 0x8]
  00b1:0f2e  MOV word ptr ES:[BX],AX
  00b1:0f31  LES BX,[BP + 0xc]
  00b1:0f34  CMP word ptr ES:[BX + 0x1e],0x2
  00b1:0f39  JBE 0x00b1:0f90
  00b1:0f3b  LES BX,[BP + -0xe]
  00b1:0f3e  PUSH ES
  00b1:0f3f  PUSH BX
  00b1:0f40  LES BX,[BP + 0x10]
  00b1:0f43  PUSH ES
  00b1:0f44  PUSH BX
  00b1:0f45  LES BX,[BP + 0x8]
  00b1:0f48  PUSH word ptr ES:[BX]
  00b1:0f4b  PUSH word ptr ES:[BX + 0x2]
  00b1:0f4f  LES BX,[BP + 0xc]
  00b1:0f52  LEA AX,[BX + 0x1e]
  00b1:0f55  PUSH ES
  00b1:0f56  PUSH AX
  00b1:0f57  LES BX,[BP + 0xc]
  00b1:0f5a  LEA AX,[BX + 0x19]
  00b1:0f5d  PUSH ES
  00b1:0f5e  PUSH AX
  00b1:0f5f  LES BX,[BP + 0xc]
  00b1:0f62  LEA AX,[BX + 0x1b]
  00b1:0f65  PUSH ES
  00b1:0f66  PUSH AX
  00b1:0f67  CALLF 0x00b1:004d
  00b1:0f6c  RCR AL,0x1
  00b1:0f6e  JNC 0x00b1:0fe0
  00b1:0f70  LES BX,[BP + 0x10]
  00b1:0f73  PUSH ES
  00b1:0f74  PUSH BX
  00b1:0f75  LES BX,[BP + 0xc]
  00b1:0f78  PUSH ES
  00b1:0f79  PUSH BX
  00b1:0f7a  LES BX,[BP + 0x8]
  00b1:0f7d  PUSH ES
  00b1:0f7e  PUSH BX
  00b1:0f7f  LES BX,[BP + 0x4]
  00b1:0f82  PUSH ES
  00b1:0f83  PUSH BX
  00b1:0f84  CALLF 0x00b1:1169
  00b1:0f89  CMP AX,-0x1
  00b1:0f8c  JG 0x00b1:0f98
  00b1:0f8e  JMP 0x00b1:0fe0
  00b1:0f90  LES BX,[BP + 0xc]
  00b1:0f93  MOV byte ptr ES:[BX + 0x11],0x0
  00b1:0f98  MOV AX,word ptr [BP + -0x4]
  00b1:0f9b  LES BX,[BP + 0x8]
  00b1:0f9e  MOV word ptr ES:[BX],AX
  00b1:0fa1  MOV CX,word ptr [BP + -0x2]
  00b1:0fa4  MOV word ptr ES:[BX + 0x2],CX
  00b1:0fa8  LES BX,[BP + -0xe]
  00b1:0fab  PUSH ES
  00b1:0fac  PUSH BX
  00b1:0fad  LES BX,[BP + 0x10]
  00b1:0fb0  PUSH ES
  00b1:0fb1  PUSH BX
  00b1:0fb2  PUSH AX
  00b1:0fb3  PUSH CX
  00b1:0fb4  LES BX,[BP + 0xc]
  00b1:0fb7  LEA AX,[BX + 0x1e]
  00b1:0fba  PUSH ES
  00b1:0fbb  PUSH AX
  00b1:0fbc  LES BX,[BP + 0xc]
  00b1:0fbf  LEA AX,[BX + 0x19]
  00b1:0fc2  PUSH ES
  00b1:0fc3  PUSH AX
  00b1:0fc4  LES BX,[BP + 0xc]
  00b1:0fc7  LEA AX,[BX + 0x1b]
  00b1:0fca  PUSH ES
  00b1:0fcb  PUSH AX
  00b1:0fcc  CALLF 0x00b1:004d
  00b1:0fd1  RCR AL,0x1
  00b1:0fd3  JNC 0x00b1:0fe5
  00b1:0fd5  LES BX,[BP + 0xc]
  00b1:0fd8  MOV AL,byte ptr ES:[BX + 0x11]
  00b1:0fdc  RCR AL,0x1
  00b1:0fde  JNC 0x00b1:0fe5
  00b1:0fe0  MOV AX,0xfed9
  00b1:0fe3  JMP 0x00b1:1009
  00b1:0fe5  LES BX,[BP + 0x10]
  00b1:0fe8  PUSH ES
  00b1:0fe9  PUSH BX
  00b1:0fea  LES BX,[BP + 0xc]
  00b1:0fed  PUSH ES
  00b1:0fee  PUSH BX
  00b1:0fef  LES BX,[BP + 0x8]
  00b1:0ff2  PUSH ES
  00b1:0ff3  PUSH BX
  00b1:0ff4  LES BX,[BP + 0x4]
  00b1:0ff7  PUSH ES
  00b1:0ff8  PUSH BX
  00b1:0ff9  CALLF 0x00b1:09ee
  00b1:0ffe  MOV word ptr [BP + -0xa],AX
  00b1:1001  LES BX,[BP + 0xc]
  00b1:1004  MOV byte ptr ES:[BX + 0x11],0xff
  00b1:1009  MOV SP,BP
  00b1:100b  POP BP
  00b1:100c  RET 0x10

FUN_00b1_100f:
  00b1:100f  PUSH BP
  00b1:1010  MOV BP,SP
  00b1:1012  SUB SP,0x10
  00b1:1015  LES BX,[BP + 0xc]
  00b1:1018  LES AX,ES:[BX]
  00b1:101b  MOV word ptr [BP + -0x6],AX
  00b1:101e  MOV word ptr [BP + -0x4],ES
  00b1:1021  PUSH ES
  00b1:1022  PUSH AX
  00b1:1023  MOV AX,0x12
  00b1:1026  PUSH AX
  00b1:1027  CALLF 0x01e2:0002
  00b1:102c  MOV word ptr [BP + -0xa],BX
  00b1:102f  MOV word ptr [BP + -0x8],ES
  00b1:1032  LES SI,[BP + 0xc]
  00b1:1035  MOV SI,word ptr ES:[SI + 0x1e]
  00b1:1039  PUSH SI
  00b1:103a  SHL SI,0x1
  00b1:103c  SHL SI,0x1
  00b1:103e  LES BX,[BP + -0xa]
  00b1:1041  MOV AX,word ptr ES:[BX + SI + 0x1]
  00b1:1045  MOV word ptr [BP + -0x2],AX
  00b1:1048  MOV CL,byte ptr ES:[BX + SI]
  00b1:104b  MOV byte ptr [BP + -0x10],CL
  00b1:104e  POP DX
  00b1:104f  CMP DX,0x1
  00b1:1052  JNZ 0x00b1:109f
  00b1:1054  MOV DX,word ptr ES:[BX + 0x1]
  00b1:1058  INC DX
  00b1:1059  MOV word ptr ES:[BX + 0x5],DX
  00b1:105d  DEC AX
  00b1:105e  MOV word ptr ES:[BX + 0x1],AX
  00b1:1062  MOV AL,byte ptr ES:[BX]
  00b1:1065  MOV byte ptr ES:[BX + 0x4],AL
  00b1:1069  MOV byte ptr ES:[BX],CL
  00b1:106c  PUSH CX
  00b1:106d  PUSH word ptr ES:[BX + 0x4]
  00b1:1071  CALLF 0x01e0:0002
  00b1:1076  LES BX,[BP + -0xa]
  00b1:1079  MOV byte ptr ES:[BX + 0x7],AL
  00b1:107d  MOV AL,byte ptr [BP + -0x10]
  00b1:1080  OR AL,AL
  00b1:1082  JZ 0x00b1:1088
  00b1:1084  CMP AL,0x1
  00b1:1086  JNZ 0x00b1:1092
  00b1:1088  LES BX,[BP + -0xa]
  00b1:108b  MOV byte ptr ES:[BX + 0x3],0x3
  00b1:1090  JMP 0x00b1:109a
  00b1:1092  LES BX,[BP + -0xa]
  00b1:1095  MOV byte ptr ES:[BX + 0x3],0x6
  00b1:109a  MOV AX,0x2
  00b1:109d  JMP 0x00b1:10e2
  00b1:109f  LES SI,[BP + 0xc]
  00b1:10a2  MOV SI,word ptr ES:[SI + 0x1e]
  00b1:10a6  SHL SI,0x1
  00b1:10a8  SHL SI,0x1
  00b1:10aa  LES BX,[BP + -0xa]
  00b1:10ad  PUSH word ptr ES:[BX + SI]
  00b1:10b0  CALLF 0x01d4:0002
  00b1:10b5  LES BX,[BP + 0xc]
  00b1:10b8  MOV SI,word ptr ES:[BX + 0x1e]
  00b1:10bc  SUB SI,0x2
  00b1:10bf  SHL SI,0x1
  00b1:10c1  SHL SI,0x1
  00b1:10c3  LES BX,[BP + -0xa]
  00b1:10c6  CMP AL,byte ptr ES:[BX + SI]
  00b1:10c9  JNZ 0x00b1:10e4
  00b1:10cb  LES BX,[BP + 0x10]
  00b1:10ce  PUSH ES
  00b1:10cf  PUSH BX
  00b1:10d0  LES BX,[BP + 0xc]
  00b1:10d3  PUSH ES
  00b1:10d4  PUSH BX
  00b1:10d5  LES BX,[BP + 0x8]
  00b1:10d8  PUSH ES
  00b1:10d9  PUSH BX
  00b1:10da  LES BX,[BP + 0x4]
  00b1:10dd  PUSH ES
  00b1:10de  PUSH BX
  00b1:10df  CALL 0x00b1:0ca1
  00b1:10e2  JMP 0x00b1:1163
  00b1:10e4  LES SI,[BP + 0xc]
  00b1:10e7  MOV DI,word ptr ES:[SI + 0x1e]
  00b1:10eb  PUSH DI
  00b1:10ec  SUB DI,0x2
  00b1:10ef  SHL DI,0x1
  00b1:10f1  SHL DI,0x1
  00b1:10f3  POP SI
  00b1:10f4  SHL SI,0x1
  00b1:10f6  SHL SI,0x1
  00b1:10f8  LES BX,[BP + -0xa]
  00b1:10fb  MOV AX,word ptr ES:[BX + DI + 0x1]
  00b1:10ff  ADD AX,word ptr ES:[BX + SI + 0x1]
  00b1:1103  DEC AX
  00b1:1104  MOV word ptr ES:[BX + DI + 0x1],AX
  00b1:1108  LES SI,[BP + 0xc]
  00b1:110b  MOV DI,word ptr ES:[SI + 0x1e]
  00b1:110f  DEC DI
  00b1:1110  SHL DI,0x1
  00b1:1112  SHL DI,0x1
  00b1:1114  LES BX,[BP + -0xa]
  00b1:1117  INC word ptr ES:[BX + DI + 0x1]
  00b1:111b  LES BX,[BP + -0x6]
  00b1:111e  MOV AX,word ptr ES:[BX + 0x1]
  00b1:1122  MOV word ptr [BP + -0xe],AX
  00b1:1125  LES BX,[BP + 0x10]
  00b1:1128  PUSH ES
  00b1:1129  PUSH BX
  00b1:112a  LES BX,[BP + -0x6]
  00b1:112d  PUSH ES
  00b1:112e  PUSH BX
  00b1:112f  MOV AX,0x0
  00b1:1132  PUSH AX
  00b1:1133  PUSH AX
  00b1:1134  MOV AX,0x1
  00b1:1137  PUSH AX
  00b1:1138  PUSH AX
  00b1:1139  LES BX,[BP + 0xc]
  00b1:113c  MOV AX,word ptr ES:[BX + 0x1e]
  00b1:1140  DEC AX
  00b1:1141  PUSH AX
  00b1:1142  CALLF 0x00b1:02b8
  00b1:1147  MOV word ptr [BP + -0xc],AX
  00b1:114a  MOV AX,0xffff
  00b1:114d  PUSH AX
  00b1:114e  LES BX,[BP + -0x6]
  00b1:1151  PUSH ES
  00b1:1152  PUSH BX
  00b1:1153  PUSH word ptr [BP + -0xe]
  00b1:1156  CALLF 0x01e2:0002
  00b1:115b  PUSH ES
  00b1:115c  PUSH BX
  00b1:115d  CALL 0x00b1:098d
  00b1:1160  MOV AX,word ptr [BP + -0xc]
  00b1:1163  MOV SP,BP
  00b1:1165  POP BP
  00b1:1166  RET 0x10

DEWRUT_26_JUN_84_1169:
  00b1:1169  PUSH DS
  00b1:116a  MOV DS,word ptr CS:[0x0]
  00b1:116f  PUSH BP
  00b1:1170  MOV BP,SP
  00b1:1172  SUB SP,0x1e
  00b1:1175  LES BX,[BP + 0x10]
  00b1:1178  LES AX,ES:[BX]
  00b1:117b  MOV word ptr [BP + -0xa],AX
  00b1:117e  MOV word ptr [BP + -0x8],ES
  00b1:1181  PUSH ES
  00b1:1182  PUSH AX
  00b1:1183  MOV AX,0x12
  00b1:1186  PUSH AX
  00b1:1187  CALLF 0x01e2:0002
  00b1:118c  MOV word ptr [BP + -0xe],BX
  00b1:118f  MOV word ptr [BP + -0xc],ES
  00b1:1192  LES BX,[BP + -0xa]
  00b1:1195  PUSH ES
  00b1:1196  PUSH BX
  00b1:1197  CALLF 0x0051:06df
  00b1:119c  MOV word ptr [BP + -0x6],BX
  00b1:119f  MOV word ptr [BP + -0x4],ES
  00b1:11a2  LES BX,[BP + -0xa]
  00b1:11a5  PUSH ES
  00b1:11a6  PUSH BX
  00b1:11a7  LEA AX,[BP + -0x18]
  00b1:11aa  PUSH SS
  00b1:11ab  PUSH AX
  00b1:11ac  CALLF 0x01dc:0002
  00b1:11b1  LES BX,[BP + -0xa]
  00b1:11b4  PUSH ES
  00b1:11b5  PUSH BX
  00b1:11b6  CALLF 0x01ce:0002
  00b1:11bb  LES BX,[BP + 0xc]
  00b1:11be  MOV AX,word ptr ES:[BX]
  00b1:11c1  CMP AX,word ptr [BP + -0x18]
  00b1:11c4  JNZ 0x00b1:11f3
  00b1:11c6  MOV AX,word ptr ES:[BX + 0x2]
  00b1:11ca  CMP AX,word ptr [BP + -0x16]
  00b1:11cd  JNZ 0x00b1:11f3
  00b1:11cf  LES SI,[BP + 0x10]
  00b1:11d2  CMP word ptr ES:[SI + 0x1e],0x0
  00b1:11d7  JZ 0x00b1:11f3
  00b1:11d9  LES BX,[BP + 0x14]
  00b1:11dc  PUSH ES
  00b1:11dd  PUSH BX
  00b1:11de  LES BX,[BP + 0x10]
  00b1:11e1  PUSH ES
  00b1:11e2  PUSH BX
  00b1:11e3  LES BX,[BP + 0xc]
  00b1:11e6  PUSH ES
  00b1:11e7  PUSH BX
  00b1:11e8  LES BX,[BP + 0x8]
  00b1:11eb  PUSH ES
  00b1:11ec  PUSH BX
  00b1:11ed  CALL 0x00b1:100f
  00b1:11f0  JMP 0x00b1:14dd
  00b1:11f3  LES BX,[BP + 0x8]
  00b1:11f6  MOV AX,word ptr ES:[BX]
  00b1:11f9  MOV word ptr [BP + -0x18],AX
  00b1:11fc  MOV CX,word ptr ES:[BX + 0x2]
  00b1:1200  MOV word ptr [BP + -0x16],CX
  00b1:1203  LES SI,[BP + 0xc]
  00b1:1206  CMP AX,word ptr ES:[SI]
  00b1:1209  JNZ 0x00b1:120f
  00b1:120b  CMP CX,word ptr ES:[SI + 0x2]
  00b1:120f  JZ 0x00b1:1214
  00b1:1211  JMP 0x00b1:133a
  00b1:1214  MOV word ptr [BP + -0x10],0x0
  00b1:1219  LES BX,[BP + -0xa]
  00b1:121c  MOV AX,word ptr ES:[BX + 0xa]
  00b1:1220  LES SI,[BP + 0x8]
  00b1:1223  MOV word ptr ES:[SI],AX
  00b1:1226  PUSH ES
  00b1:1227  LES BX,[BP + -0xa]
  00b1:122a  MOV AX,word ptr ES:[BX + 0xc]
  00b1:122e  POP ES
  00b1:122f  MOV word ptr ES:[SI + 0x2],AX
  00b1:1233  MOV SI,word ptr [BP + -0x10]
  00b1:1236  SHL SI,0x1
  00b1:1238  SHL SI,0x1
  00b1:123a  LES BX,[BP + -0xe]
  00b1:123d  MOV AL,byte ptr ES:[BX + SI]
  00b1:1240  CMP AL,0x4
  00b1:1242  JZ 0x00b1:12b5
  00b1:1244  MOV AH,0x0
  00b1:1246  SHL AX,0x1
  00b1:1248  MOV BX,AX
  00b1:124a  JMP word ptr CS:[BX + 0x124f]
  00b1:1257  MOV SI,word ptr [BP + -0x10]
  00b1:125a  SHL SI,0x1
  00b1:125c  SHL SI,0x1
  00b1:125e  LES BX,[BP + -0xe]
  00b1:1261  MOV AX,word ptr ES:[BX + SI + 0x1]
  00b1:1265  LES BX,[BP + 0x8]
  00b1:1268  ADD word ptr ES:[BX],AX
  00b1:126b  JMP 0x00b1:12af
  00b1:126d  MOV SI,word ptr [BP + -0x10]
  00b1:1270  SHL SI,0x1
  00b1:1272  SHL SI,0x1
  00b1:1274  LES BX,[BP + -0xe]
  00b1:1277  MOV AX,word ptr ES:[BX + SI + 0x1]
  00b1:127b  LES BX,[BP + 0x8]
  00b1:127e  SUB word ptr ES:[BX],AX
  00b1:1281  JMP 0x00b1:12af
  00b1:1283  MOV SI,word ptr [BP + -0x10]
  00b1:1286  SHL SI,0x1
  00b1:1288  SHL SI,0x1
  00b1:128a  LES BX,[BP + -0xe]
  00b1:128d  MOV AX,word ptr ES:[BX + SI + 0x1]
  00b1:1291  LES BX,[BP + 0x8]
  00b1:1294  ADD word ptr ES:[BX + 0x2],AX
  00b1:1298  JMP 0x00b1:12af
  00b1:129a  MOV SI,word ptr [BP + -0x10]
  00b1:129d  SHL SI,0x1
  00b1:129f  SHL SI,0x1
  00b1:12a1  LES BX,[BP + -0xe]
  00b1:12a4  MOV AX,word ptr ES:[BX + SI + 0x1]
  00b1:12a8  LES BX,[BP + 0x8]
  00b1:12ab  SUB word ptr ES:[BX + 0x2],AX
  00b1:12af  INC word ptr [BP + -0x10]
  00b1:12b2  JMP 0x00b1:1233
  00b1:12b5  MOV SI,word ptr [BP + -0x10]
  00b1:12b8  DEC SI
  00b1:12b9  SHL SI,0x1
  00b1:12bb  SHL SI,0x1
  00b1:12bd  LES BX,[BP + -0xe]
  00b1:12c0  MOV BL,byte ptr ES:[BX + SI]
  00b1:12c3  MOV BH,0x0
  00b1:12c5  SHL BX,0x1
  00b1:12c7  JMP word ptr CS:[BX + 0x12cc]
  00b1:12d4  LES BX,[BP + 0x8]
  00b1:12d7  DEC word ptr ES:[BX]
  00b1:12da  JMP 0x00b1:12f4
  00b1:12dc  LES BX,[BP + 0x8]
  00b1:12df  INC word ptr ES:[BX]
  00b1:12e2  JMP 0x00b1:12f4
  00b1:12e4  LES BX,[BP + 0x8]
  00b1:12e7  DEC word ptr ES:[BX + 0x2]
  00b1:12eb  JMP 0x00b1:12f4
  00b1:12ed  LES BX,[BP + 0x8]
  00b1:12f0  INC word ptr ES:[BX + 0x2]
  00b1:12f4  LES BX,[BP + -0xa]
  00b1:12f7  PUSH ES
  00b1:12f8  PUSH BX
  00b1:12f9  CALLF 0x0051:06df
  00b1:12fe  MOV word ptr [BP + -0x6],BX
  00b1:1301  MOV word ptr [BP + -0x4],ES
  00b1:1304  LES BX,[BP + 0x14]
  00b1:1307  PUSH ES
  00b1:1308  PUSH BX
  00b1:1309  LES BX,[BP + -0xa]
  00b1:130c  PUSH ES
  00b1:130d  PUSH BX
  00b1:130e  LES BX,[BP + 0x8]
  00b1:1311  PUSH ES
  00b1:1312  PUSH BX
  00b1:1313  CALLF 0x0051:0179
  00b1:1318  MOV word ptr [BP + -0x2],AX
  00b1:131b  LES BX,[BP + -0xa]
  00b1:131e  PUSH ES
  00b1:131f  PUSH BX
  00b1:1320  CALLF 0x01ce:0002
  00b1:1325  MOV AX,word ptr [BP + -0x2]
  00b1:1328  CMP AX,-0x1
  00b1:132b  JG 0x00b1:1330
  00b1:132d  JMP 0x00b1:149b
  00b1:1330  LES BX,[BP + 0x10]
  00b1:1333  NOT byte ptr ES:[BX + 0x13]
  00b1:1337  JMP 0x00b1:14c1
  00b1:133a  MOV word ptr [BP + -0x10],0x0
  00b1:133f  MOV SI,word ptr [BP + -0x10]
  00b1:1342  SHL SI,0x1
  00b1:1344  SHL SI,0x1
  00b1:1346  LES BX,[BP + -0xe]
  00b1:1349  CMP byte ptr ES:[BX + SI],0x4
  00b1:134d  JZ 0x00b1:1354
  00b1:134f  INC word ptr [BP + -0x10]
  00b1:1352  JMP 0x00b1:133f
  00b1:1354  LES AX,[BP + -0xa]
  00b1:1357  PUSH ES
  00b1:1358  PUSH AX
  00b1:1359  MOV BX,AX
  00b1:135b  PUSH word ptr ES:[BX + 0x1]
  00b1:135f  CALLF 0x01e2:0002
  00b1:1364  MOV word ptr [BP + -0x1c],BX
  00b1:1367  MOV word ptr [BP + -0x1a],ES
  00b1:136a  LES BX,[BP + 0x10]
  00b1:136d  CMP word ptr ES:[BX + 0x1e],0x0
  00b1:1372  JNZ 0x00b1:13a6
  00b1:1374  PUSH ES
  00b1:1375  LES SI,[BP + 0x8]
  00b1:1378  MOV AX,word ptr ES:[SI]
  00b1:137b  POP ES
  00b1:137c  MOV word ptr ES:[BX + 0x19],AX
  00b1:1380  PUSH ES
  00b1:1381  LES SI,[BP + 0x8]
  00b1:1384  MOV AX,word ptr ES:[SI + 0x2]
  00b1:1388  POP ES
  00b1:1389  MOV word ptr ES:[BX + 0x1b],AX
  00b1:138d  LES BX,[BP + 0x8]
  00b1:1390  PUSH ES
  00b1:1391  PUSH BX
  00b1:1392  LES BX,[BP + 0xc]
  00b1:1395  PUSH ES
  00b1:1396  PUSH BX
  00b1:1397  CALLF 0x00b1:0002
  00b1:139c  LES BX,[BP + 0x10]
  00b1:139f  MOV byte ptr ES:[BX + 0x1d],AL
  00b1:13a3  JMP 0x00b1:1463
  00b1:13a6  LES SI,[BP + 0x10]
  00b1:13a9  MOV DI,word ptr ES:[SI + 0x1e]
  00b1:13ad  PUSH DI
  00b1:13ae  DEC DI
  00b1:13af  SHL DI,0x1
  00b1:13b1  SHL DI,0x1
  00b1:13b3  PUSH ES
  00b1:13b4  LES BX,[BP + -0xe]
  00b1:13b7  MOV AL,byte ptr ES:[BX + DI]
  00b1:13ba  POP ES
  00b1:13bb  MOV byte ptr ES:[SI + 0x1d],AL
  00b1:13bf  POP SI
  00b1:13c0  SHL SI,0x1
  00b1:13c2  SHL SI,0x1
  00b1:13c4  LES BX,[BP + -0xe]
  00b1:13c7  MOV AL,byte ptr ES:[BX + SI]
  00b1:13ca  MOV byte ptr [BP + -0x1d],AL
  00b1:13cd  CMP AL,0x3
  00b1:13cf  JBE 0x00b1:13d7
  00b1:13d1  MOV AX,0xfeda
  00b1:13d4  JMP 0x00b1:14dd
  00b1:13d7  MOV BL,byte ptr [BP + -0x1d]
  00b1:13da  MOV BH,0x0
  00b1:13dc  SHL BX,0x1
  00b1:13de  JMP word ptr CS:[BX + 0x13e3]
  00b1:13eb  LES BX,[BP + 0x10]
  00b1:13ee  MOV SI,word ptr ES:[BX + 0x1e]
  00b1:13f2  SHL SI,0x1
  00b1:13f4  SHL SI,0x1
  00b1:13f6  MOV AX,word ptr ES:[BX + 0x19]
  00b1:13fa  LES BX,[BP + -0xe]
  00b1:13fd  SUB AX,word ptr ES:[BX + SI + 0x1]
  00b1:1401  JMP 0x00b1:1419
  00b1:1403  LES BX,[BP + 0x10]
  00b1:1406  MOV SI,word ptr ES:[BX + 0x1e]
  00b1:140a  SHL SI,0x1
  00b1:140c  SHL SI,0x1
  00b1:140e  MOV AX,word ptr ES:[BX + 0x19]
  00b1:1412  LES BX,[BP + -0xe]
  00b1:1415  ADD AX,word ptr ES:[BX + SI + 0x1]
  00b1:1419  OR AX,AX
  00b1:141b  JNS 0x00b1:141f
  00b1:141d  NEG AX
  00b1:141f  LES BX,[BP + 0x10]
  00b1:1422  MOV word ptr ES:[BX + 0x19],AX
  00b1:1426  JMP 0x00b1:1463
  00b1:1428  LES BX,[BP + 0x10]
  00b1:142b  MOV SI,word ptr ES:[BX + 0x1e]
  00b1:142f  SHL SI,0x1
  00b1:1431  SHL SI,0x1
  00b1:1433  MOV AX,word ptr ES:[BX + 0x1b]
  00b1:1437  LES BX,[BP + -0xe]
  00b1:143a  SUB AX,word ptr ES:[BX + SI + 0x1]
  00b1:143e  JMP 0x00b1:1456
  00b1:1440  LES BX,[BP + 0x10]
  00b1:1443  MOV SI,word ptr ES:[BX + 0x1e]
  00b1:1447  SHL SI,0x1
  00b1:1449  SHL SI,0x1
  00b1:144b  MOV AX,word ptr ES:[BX + 0x1b]
  00b1:144f  LES BX,[BP + -0xe]
  00b1:1452  ADD AX,word ptr ES:[BX + SI + 0x1]
  00b1:1456  OR AX,AX
  00b1:1458  JNS 0x00b1:145c
  00b1:145a  NEG AX
  00b1:145c  LES BX,[BP + 0x10]
  00b1:145f  MOV word ptr ES:[BX + 0x1b],AX
  00b1:1463  LES BX,[BP + -0xa]
  00b1:1466  PUSH ES
  00b1:1467  PUSH BX
  00b1:1468  LES BX,[BP + 0x14]
  00b1:146b  PUSH ES
  00b1:146c  PUSH BX
  00b1:146d  LES BX,[BP + 0x10]
  00b1:1470  LEA AX,[BX + 0x1d]
  00b1:1473  PUSH ES
  00b1:1474  PUSH AX
  00b1:1475  LES BX,[BP + 0x10]
  00b1:1478  PUSH word ptr ES:[BX + 0x1e]
  00b1:147c  PUSH word ptr ES:[BX + 0x19]
  00b1:1480  PUSH word ptr ES:[BX + 0x1b]
  00b1:1484  LES BX,[BP + 0xc]
  00b1:1487  PUSH word ptr ES:[BX]
  00b1:148a  PUSH word ptr ES:[BX + 0x2]
  00b1:148e  CALLF 0x00b1:0345
  00b1:1493  MOV word ptr [BP + -0x2],AX
  00b1:1496  CMP AX,-0x1
  00b1:1499  JG 0x00b1:14ad
  00b1:149b  MOV CX,word ptr [BP + -0x18]
  00b1:149e  LES BX,[BP + 0x8]
  00b1:14a1  MOV word ptr ES:[BX],CX
  00b1:14a4  MOV CX,word ptr [BP + -0x16]
  00b1:14a7  MOV word ptr ES:[BX + 0x2],CX
  00b1:14ab  JMP 0x00b1:14dd
  00b1:14ad  LES BX,[BP + 0x10]
  00b1:14b0  MOV AX,word ptr ES:[BX + 0x1e]
  00b1:14b4  SUB AX,word ptr [BP + -0x10]
  00b1:14b7  INC AX
  00b1:14b8  PUSH AX
  00b1:14b9  LES BX,[BP + -0x1c]
  00b1:14bc  PUSH ES
  00b1:14bd  PUSH BX
  00b1:14be  CALL 0x00b1:098d
  00b1:14c1  LES BX,[BP + 0x10]
  00b1:14c4  MOV AX,word ptr ES:[BX + 0x1e]
  00b1:14c8  OR AX,AX
  00b1:14ca  JZ 0x00b1:14da
  00b1:14cc  DEC AX
  00b1:14cd  SHL AX,0x1
  00b1:14cf  SHL AX,0x1
  00b1:14d1  MOV SI,AX
  00b1:14d3  LES BX,[BP + -0xe]
  00b1:14d6  INC word ptr ES:[BX + SI + 0x1]
  00b1:14da  MOV AX,0x2
  00b1:14dd  MOV SP,BP
  00b1:14df  POP BP
  00b1:14e0  POP DS
  00b1:14e1  RETF 0x10
