
FUN_002b_0002:
  002b:0002  PUSH BP
  002b:0003  MOV BP,SP
  002b:0005  MOV AL,byte ptr [BP + 0x4]
  002b:0008  RCR AL,0x1
  002b:000a  JNC 0x002b:0028
  002b:000c  LES BX,[BP + 0xa]
  002b:000f  PUSH ES
  002b:0010  PUSH BX
  002b:0011  MOV AL,0x1
  002b:0013  PUSH AX
  002b:0014  MOV DI,0x7ffe
  002b:0017  PUSH DI
  002b:0018  MOV AH,0x0
  002b:001a  PUSH AX
  002b:001b  LEA CX,[BP + 0x6]
  002b:001e  PUSH SS
  002b:001f  PUSH CX
  002b:0020  PUSH AX
  002b:0021  CALLF 0x0045:09ba
  002b:0026  JMP 0x002b:0041
  002b:0028  LES BX,[BP + 0xa]
  002b:002b  PUSH ES
  002b:002c  PUSH BX
  002b:002d  MOV AL,0x1
  002b:002f  PUSH AX
  002b:0030  MOV DI,0x7ffe
  002b:0033  PUSH DI
  002b:0034  MOV AH,0x0
  002b:0036  PUSH AX
  002b:0037  LEA AX,[BP + 0x6]
  002b:003a  PUSH SS
  002b:003b  PUSH AX
  002b:003c  CALLF 0x0045:05c3
  002b:0041  POP BP
  002b:0042  RET 0xa

FUN_002b_0045:
  002b:0045  PUSH BP
  002b:0046  MOV BP,SP
  002b:0048  MOV AL,byte ptr [BP + 0x4]
  002b:004b  RCR AL,0x1
  002b:004d  JNC 0x002b:006b
  002b:004f  LES BX,[BP + 0xa]
  002b:0052  PUSH ES
  002b:0053  PUSH BX
  002b:0054  MOV AL,0x1
  002b:0056  PUSH AX
  002b:0057  MOV DI,0x7ffe
  002b:005a  PUSH DI
  002b:005b  MOV AH,0x0
  002b:005d  PUSH AX
  002b:005e  LEA CX,[BP + 0x6]
  002b:0061  PUSH SS
  002b:0062  PUSH CX
  002b:0063  PUSH AX
  002b:0064  CALLF 0x0045:08a0
  002b:0069  JMP 0x002b:0084
  002b:006b  LES BX,[BP + 0xa]
  002b:006e  PUSH ES
  002b:006f  PUSH BX
  002b:0070  MOV AL,0x1
  002b:0072  PUSH AX
  002b:0073  MOV DI,0x7ffe
  002b:0076  PUSH DI
  002b:0077  MOV AH,0x0
  002b:0079  PUSH AX
  002b:007a  LEA AX,[BP + 0x6]
  002b:007d  PUSH SS
  002b:007e  PUSH AX
  002b:007f  CALLF 0x0045:04af
  002b:0084  POP BP
  002b:0085  RET 0xa

FUN_002b_0088:
  002b:0088  PUSH BP
  002b:0089  MOV BP,SP
  002b:008b  SUB SP,0x6
  002b:008e  MOV AX,word ptr [BP + 0xa]
  002b:0091  OR AX,word ptr [BP + 0x8]
  002b:0094  JZ 0x002b:00ce
  002b:0096  AND word ptr [BP + 0x4],0xfe
  002b:009b  JNZ 0x002b:00d1
  002b:009d  LES BX,[BP + 0x8]
  002b:00a0  PUSH ES
  002b:00a1  PUSH BX
  002b:00a2  CALLF 0x0174:0002
  002b:00a7  LES BX,[BP + 0x10]
  002b:00aa  PUSH ES
  002b:00ab  PUSH BX
  002b:00ac  LES BX,[BP + 0x8]
  002b:00af  PUSH ES
  002b:00b0  PUSH BX
  002b:00b1  LES BX,[BP + 0xc]
  002b:00b4  PUSH word ptr ES:[BX + 0xd0]
  002b:00b9  CALL 0x002b:0002
  002b:00bc  MOV word ptr [BP + -0x6],AX
  002b:00bf  CMP AX,-0x1
  002b:00c2  JLE 0x002b:012b
  002b:00c4  LES BX,[BP + 0x8]
  002b:00c7  PUSH ES
  002b:00c8  PUSH BX
  002b:00c9  CALLF 0x0170:0002
  002b:00ce  JMP 0x002b:0208
  002b:00d1  CMP word ptr [BP + 0x6],0x0
  002b:00d5  JNZ 0x002b:00ee
  002b:00d7  LES BX,[BP + 0x10]
  002b:00da  PUSH ES
  002b:00db  PUSH BX
  002b:00dc  LES BX,[BP + 0x8]
  002b:00df  PUSH ES
  002b:00e0  PUSH BX
  002b:00e1  LES BX,[BP + 0xc]
  002b:00e4  PUSH word ptr ES:[BX + 0xd0]
  002b:00e9  CALL 0x002b:0002
  002b:00ec  JMP 0x002b:011b
  002b:00ee  LES BX,[BP + 0x10]
  002b:00f1  PUSH ES
  002b:00f2  PUSH BX
  002b:00f3  LES BX,[BP + 0x8]
  002b:00f6  PUSH ES
  002b:00f7  PUSH BX
  002b:00f8  CALLF 0x0031:0334
  002b:00fd  RCR AL,0x1
  002b:00ff  JNC 0x002b:0120
  002b:0101  LES BX,[BP + 0x10]
  002b:0104  PUSH ES
  002b:0105  PUSH BX
  002b:0106  MOV AL,0x0
  002b:0108  PUSH AX
  002b:0109  MOV AX,0x7ffe
  002b:010c  PUSH AX
  002b:010d  MOV AX,0x1
  002b:0110  PUSH AX
  002b:0111  LEA AX,[BP + 0x8]
  002b:0114  PUSH SS
  002b:0115  PUSH AX
  002b:0116  CALLF 0x0045:05c3
  002b:011b  MOV word ptr [BP + -0x6],AX
  002b:011e  JMP 0x002b:0125
  002b:0120  MOV word ptr [BP + -0x6],0x2
  002b:0125  MOV AX,word ptr [BP + -0x6]
  002b:0128  CMP AX,-0x1
  002b:012b  JG 0x002b:0130
  002b:012d  JMP 0x002b:020b
  002b:0130  CMP word ptr [BP + 0x6],0xbfff
  002b:0135  JZ 0x002b:01af
  002b:0137  LES BX,[BP + 0x8]
  002b:013a  PUSH ES
  002b:013b  PUSH BX
  002b:013c  MOV AX,0x0
  002b:013f  MOV DX,AX
  002b:0141  PUSH DX
  002b:0142  PUSH AX
  002b:0143  MOV AL,0xff
  002b:0145  PUSH AX
  002b:0146  PUSH AX
  002b:0147  CALLF 0x0130:0002
  002b:014c  MOV word ptr [BP + -0x4],BX
  002b:014f  MOV word ptr [BP + -0x2],ES
  002b:0152  LES AX,[BP + -0x4]
  002b:0155  MOV DI,ES
  002b:0157  OR DI,AX
  002b:0159  JZ 0x002b:01af
  002b:015b  MOV BX,AX
  002b:015d  MOV CL,byte ptr ES:[BX + 0x3]
  002b:0161  CMP CL,0x1
  002b:0164  JZ 0x002b:0175
  002b:0166  CMP CL,0x3
  002b:0169  JZ 0x002b:0175
  002b:016b  CMP CL,0x2
  002b:016e  JZ 0x002b:0175
  002b:0170  CMP CL,0x7
  002b:0173  JNZ 0x002b:018f
  002b:0175  LES BX,[BP + -0x4]
  002b:0178  PUSH ES
  002b:0179  PUSH BX
  002b:017a  PUSH word ptr [BP + 0x6]
  002b:017d  CALLF 0x0192:0002
  002b:0182  LES BX,[BP + -0x4]
  002b:0185  MOV word ptr ES:[BX + 0x7],AX
  002b:0189  PUSH ES
  002b:018a  PUSH BX
  002b:018b  MOV AL,0xff
  002b:018d  JMP 0x002b:0196
  002b:018f  LES BX,[BP + -0x4]
  002b:0192  PUSH ES
  002b:0193  PUSH BX
  002b:0194  MOV AL,0x0
  002b:0196  PUSH AX
  002b:0197  CALLF 0x01a0:0002
  002b:019c  LES BX,[BP + -0x4]
  002b:019f  MOV word ptr ES:[BX + 0x5],AX
  002b:01a3  LES BX,[BP + 0x8]
  002b:01a6  PUSH ES
  002b:01a7  PUSH BX
  002b:01a8  LES BX,[BP + -0x4]
  002b:01ab  PUSH ES
  002b:01ac  PUSH BX
  002b:01ad  JMP 0x002b:0143
  002b:01af  CMP word ptr [BP + 0x6],0x0
  002b:01b3  JNZ 0x002b:01e8
  002b:01b5  LES BX,[BP + 0x8]
  002b:01b8  PUSH ES
  002b:01b9  PUSH BX
  002b:01ba  CALLF 0x0174:0002
  002b:01bf  LES BX,[BP + 0x10]
  002b:01c2  PUSH ES
  002b:01c3  PUSH BX
  002b:01c4  MOV AL,0x0
  002b:01c6  PUSH AX
  002b:01c7  MOV AX,0x7ffe
  002b:01ca  PUSH AX
  002b:01cb  MOV AX,0x1
  002b:01ce  PUSH AX
  002b:01cf  LEA AX,[BP + 0x8]
  002b:01d2  PUSH SS
  002b:01d3  PUSH AX
  002b:01d4  CALLF 0x0045:04af
  002b:01d9  MOV word ptr [BP + -0x6],AX
  002b:01dc  LES BX,[BP + 0x8]
  002b:01df  PUSH ES
  002b:01e0  PUSH BX
  002b:01e1  CALLF 0x0170:0002
  002b:01e6  JMP 0x002b:0200
  002b:01e8  LES BX,[BP + 0x10]
  002b:01eb  PUSH ES
  002b:01ec  PUSH BX
  002b:01ed  LES BX,[BP + 0x8]
  002b:01f0  PUSH ES
  002b:01f1  PUSH BX
  002b:01f2  LES BX,[BP + 0xc]
  002b:01f5  PUSH word ptr ES:[BX + 0xd0]
  002b:01fa  CALL 0x002b:0045
  002b:01fd  MOV word ptr [BP + -0x6],AX
  002b:0200  MOV AX,word ptr [BP + -0x6]
  002b:0203  CMP AX,-0x1
  002b:0206  JLE 0x002b:020b
  002b:0208  MOV AX,0x2
  002b:020b  MOV SP,BP
  002b:020d  POP BP
  002b:020e  RET 0x10

FUN_002b_0211:
  002b:0211  PUSH BP
  002b:0212  MOV BP,SP
  002b:0214  SUB SP,0x6
  002b:0217  LES BX,[BP + 0xc]
  002b:021a  PUSH ES
  002b:021b  PUSH BX
  002b:021c  LEA AX,[BP + -0x4]
  002b:021f  PUSH SS
  002b:0220  PUSH AX
  002b:0221  CALLF 0x0045:0430
  002b:0226  MOV word ptr [BP + -0x6],AX
  002b:0229  CMP AX,0x2
  002b:022c  JL 0x002b:028e
  002b:022e  LES BX,[BP + -0x4]
  002b:0231  MOV AX,word ptr ES:[BX + 0xc]
  002b:0235  LES SI,[BP + 0x8]
  002b:0238  MOV word ptr ES:[SI],AX
  002b:023b  PUSH ES
  002b:023c  LES BX,[BP + -0x4]
  002b:023f  MOV AX,word ptr ES:[BX + 0xe]
  002b:0243  POP ES
  002b:0244  MOV word ptr ES:[SI + 0x2],AX
  002b:0248  PUSH ES
  002b:0249  LES BX,[BP + -0x4]
  002b:024c  MOV AX,word ptr ES:[BX + 0x18]
  002b:0250  POP ES
  002b:0251  MOV word ptr ES:[SI + 0x6],AX
  002b:0255  PUSH ES
  002b:0256  LES BX,[BP + -0x4]
  002b:0259  MOV AX,word ptr ES:[BX + 0x16]
  002b:025d  POP ES
  002b:025e  MOV word ptr ES:[SI + 0x4],AX
  002b:0262  LES BX,[BP + -0x4]
  002b:0265  MOV AL,byte ptr ES:[BX + 0x14]
  002b:0269  LES SI,[BP + 0x4]
  002b:026c  MOV byte ptr ES:[SI],AL
  002b:026f  LES BX,[BP + -0x4]
  002b:0272  PUSH ES
  002b:0273  PUSH BX
  002b:0274  CALLF 0x01fa:0090
  002b:0279  CMP AX,-0x1
  002b:027c  JG 0x002b:0289
  002b:027e  CMP word ptr [BP + -0x6],0x2
  002b:0282  JL 0x002b:0289
  002b:0284  MOV AX,0xfeca
  002b:0287  JMP 0x002b:0291
  002b:0289  MOV AX,0x2
  002b:028c  JMP 0x002b:0291
  002b:028e  MOV AX,word ptr [BP + -0x6]
  002b:0291  MOV SP,BP
  002b:0293  POP BP
  002b:0294  RET 0xc

FUN_002b_0297:
  002b:0297  PUSH BP
  002b:0298  MOV BP,SP
  002b:029a  SUB SP,0x12
  002b:029d  LES BX,[BP + 0xc]
  002b:02a0  PUSH ES
  002b:02a1  PUSH BX
  002b:02a2  LES BX,[BP + 0x4]
  002b:02a5  PUSH ES
  002b:02a6  PUSH BX
  002b:02a7  CALLF 0x018a:0232
  002b:02ac  LES BX,[BP + 0xc]
  002b:02af  PUSH ES
  002b:02b0  PUSH BX
  002b:02b1  LEA AX,[BP + -0x8]
  002b:02b4  PUSH SS
  002b:02b5  PUSH AX
  002b:02b6  CALLF 0x0045:0430
  002b:02bb  MOV word ptr [BP + -0x12],AX
  002b:02be  CMP AX,0x2
  002b:02c1  JGE 0x002b:02c6
  002b:02c3  JMP 0x002b:040a
  002b:02c6  LES BX,[BP + 0x8]
  002b:02c9  CMP byte ptr ES:[BX + 0x1],0x0
  002b:02ce  JNZ 0x002b:02e0
  002b:02d0  LES BX,[BP + -0x8]
  002b:02d3  MOV AX,word ptr ES:[BX + 0x8]
  002b:02d7  MOV word ptr [BP + -0x10],AX
  002b:02da  MOV AX,word ptr ES:[BX + 0xa]
  002b:02de  JMP 0x002b:02f8
  002b:02e0  LES BX,[BP + -0x8]
  002b:02e3  CMP word ptr ES:[BX + 0x27],0x1
  002b:02e8  JNZ 0x002b:0320
  002b:02ea  LES BX,[BP + 0x4]
  002b:02ed  MOV AX,word ptr ES:[BX + 0x8]
  002b:02f1  MOV word ptr [BP + -0x10],AX
  002b:02f4  MOV AX,word ptr ES:[BX + 0xa]
  002b:02f8  MOV word ptr [BP + -0xe],AX
  002b:02fb  MOV AX,word ptr [BP + -0x10]
  002b:02fe  MOV word ptr [BP + -0x2],AX
  002b:0301  MOV CX,word ptr [BP + -0xe]
  002b:0304  MOV word ptr [BP + -0x4],CX
  002b:0307  LES BX,[BP + -0x8]
  002b:030a  CMP word ptr ES:[BX + 0xc],AX
  002b:030e  JBE 0x002b:0346
  002b:0310  MOV AX,word ptr ES:[BX + 0x27]
  002b:0314  MOV CX,0x1e
  002b:0317  MUL CX
  002b:0319  CMP AX,word ptr [BP + -0x2]
  002b:031c  JNC 0x002b:033f
  002b:031e  JMP 0x002b:0366
  002b:0320  LES BX,[BP + 0xc]
  002b:0323  PUSH ES
  002b:0324  PUSH BX
  002b:0325  LES BX,[BP + 0x4]
  002b:0328  PUSH ES
  002b:0329  PUSH BX
  002b:032a  LEA AX,[BP + -0x10]
  002b:032d  PUSH SS
  002b:032e  PUSH AX
  002b:032f  CALLF 0x019c:0002
  002b:0334  MOV word ptr [BP + -0x12],AX
  002b:0337  CMP AX,-0x1
  002b:033a  JG 0x002b:02fb
  002b:033c  JMP 0x002b:040d
  002b:033f  MOV word ptr [BP + -0x2],0x0
  002b:0344  JMP 0x002b:0375
  002b:0346  MOV CX,word ptr [BP + -0x2]
  002b:0349  LES BX,[BP + -0x8]
  002b:034c  SUB CX,word ptr ES:[BX + 0xc]
  002b:0350  MOV AX,word ptr ES:[BX + 0x27]
  002b:0354  MOV DX,0x1e
  002b:0357  IMUL DX
  002b:0359  CMP CX,AX
  002b:035b  JLE 0x002b:036b
  002b:035d  MOV AX,word ptr ES:[BX + 0x27]
  002b:0361  MOV CX,0x1e
  002b:0364  MUL CX
  002b:0366  SUB word ptr [BP + -0x2],AX
  002b:0369  JMP 0x002b:0375
  002b:036b  LES BX,[BP + -0x8]
  002b:036e  MOV AX,word ptr ES:[BX + 0xc]
  002b:0372  MOV word ptr [BP + -0x2],AX
  002b:0375  LES BX,[BP + -0x8]
  002b:0378  MOV AX,word ptr [BP + -0x4]
  002b:037b  CMP word ptr ES:[BX + 0xe],AX
  002b:037f  JBE 0x002b:0396
  002b:0381  MOV AX,word ptr ES:[BX + 0x27]
  002b:0385  MOV CX,0x14
  002b:0388  MUL CX
  002b:038a  CMP AX,word ptr [BP + -0x4]
  002b:038d  JC 0x002b:03b6
  002b:038f  MOV word ptr [BP + -0x4],0x0
  002b:0394  JMP 0x002b:03c5
  002b:0396  MOV CX,word ptr [BP + -0x4]
  002b:0399  LES BX,[BP + -0x8]
  002b:039c  SUB CX,word ptr ES:[BX + 0xe]
  002b:03a0  MOV AX,word ptr ES:[BX + 0x27]
  002b:03a4  MOV DX,0x14
  002b:03a7  IMUL DX
  002b:03a9  CMP CX,AX
  002b:03ab  JLE 0x002b:03bb
  002b:03ad  MOV AX,word ptr ES:[BX + 0x27]
  002b:03b1  MOV CX,0x14
  002b:03b4  MUL CX
  002b:03b6  SUB word ptr [BP + -0x4],AX
  002b:03b9  JMP 0x002b:03c5
  002b:03bb  LES BX,[BP + -0x8]
  002b:03be  MOV AX,word ptr ES:[BX + 0xe]
  002b:03c2  MOV word ptr [BP + -0x4],AX
  002b:03c5  LES BX,[BP + 0xc]
  002b:03c8  PUSH ES
  002b:03c9  PUSH BX
  002b:03ca  PUSH word ptr [BP + -0x2]
  002b:03cd  PUSH word ptr [BP + -0x4]
  002b:03d0  CALLF 0x0085:0a22
  002b:03d5  MOV word ptr [BP + -0x12],AX
  002b:03d8  CMP AX,0x2
  002b:03db  JL 0x002b:03f0
  002b:03dd  LES BX,[BP + 0xc]
  002b:03e0  PUSH ES
  002b:03e1  PUSH BX
  002b:03e2  PUSH word ptr [BP + -0x10]
  002b:03e5  PUSH word ptr [BP + -0xe]
  002b:03e8  CALLF 0x0085:0ab0
  002b:03ed  MOV word ptr [BP + -0x12],AX
  002b:03f0  LES BX,[BP + -0x8]
  002b:03f3  PUSH ES
  002b:03f4  PUSH BX
  002b:03f5  CALLF 0x01fa:0090
  002b:03fa  CMP AX,-0x1
  002b:03fd  JG 0x002b:040a
  002b:03ff  CMP word ptr [BP + -0x12],0x2
  002b:0403  JL 0x002b:040a
  002b:0405  MOV AX,0xfeca
  002b:0408  JMP 0x002b:040d
  002b:040a  MOV AX,word ptr [BP + -0x12]
  002b:040d  MOV SP,BP
  002b:040f  POP BP
  002b:0410  RET 0xc

FUN_002b_0413:
  002b:0413  PUSH BP
  002b:0414  MOV BP,SP
  002b:0416  SUB SP,0xc
  002b:0419  LES BX,[BP + 0x8]
  002b:041c  MOV AX,word ptr ES:[BX + 0x2]
  002b:0420  OR AX,word ptr ES:[BX]
  002b:0423  JZ 0x002b:0444
  002b:0425  LES BX,[BP + 0x10]
  002b:0428  PUSH ES
  002b:0429  PUSH BX
  002b:042a  LES BX,[BP + 0x4]
  002b:042d  LES BX,ES:[BX]
  002b:0430  PUSH ES
  002b:0431  PUSH BX
  002b:0432  LEA AX,[BP + -0x6]
  002b:0435  PUSH SS
  002b:0436  PUSH AX
  002b:0437  CALLF 0x0128:0002
  002b:043c  MOV word ptr [BP + -0xc],AX
  002b:043f  CMP AX,-0x1
  002b:0442  JLE 0x002b:047b
  002b:0444  LES BX,[BP + 0x8]
  002b:0447  LES AX,ES:[BX]
  002b:044a  MOV word ptr [BP + -0x4],AX
  002b:044d  MOV word ptr [BP + -0x2],ES
  002b:0450  LES BX,[BP + -0x4]
  002b:0453  PUSH ES
  002b:0454  PUSH BX
  002b:0455  LEA AX,[BP + -0x6]
  002b:0458  PUSH SS
  002b:0459  PUSH AX
  002b:045a  LES BX,[BP + 0x10]
  002b:045d  PUSH ES
  002b:045e  PUSH BX
  002b:045f  LES BX,[BP + 0xc]
  002b:0462  PUSH word ptr ES:[BX + 0xb5]
  002b:0467  CALLF 0x0136:0002
  002b:046c  MOV word ptr [BP + -0x4],BX
  002b:046f  MOV word ptr [BP + -0x2],ES
  002b:0472  MOV AX,ES
  002b:0474  OR AX,BX
  002b:0476  JNZ 0x002b:047e
  002b:0478  MOV AX,0x0
  002b:047b  JMP 0x002b:0568
  002b:047e  LES BX,[BP + 0xc]
  002b:0481  CMP byte ptr ES:[BX + 0x1],0x0
  002b:0486  JNZ 0x002b:04cb
  002b:0488  LES SI,[BP + -0x4]
  002b:048b  PUSH word ptr ES:[SI + 0x8]
  002b:048f  PUSH word ptr ES:[SI + 0xa]
  002b:0493  PUSH word ptr ES:[SI + 0xc]
  002b:0497  PUSH word ptr ES:[SI + 0xe]
  002b:049b  LES BX,[BP + 0xc]
  002b:049e  PUSH word ptr ES:[BX + 0x2]
  002b:04a2  PUSH word ptr ES:[BX + 0x4]
  002b:04a6  CALLF 0x0146:0002
  002b:04ab  CMP AL,0xff
  002b:04ad  JNZ 0x002b:0450
  002b:04af  LES BX,[BP + -0x4]
  002b:04b2  PUSH ES
  002b:04b3  PUSH BX
  002b:04b4  LES BX,[BP + 0x10]
  002b:04b7  PUSH ES
  002b:04b8  PUSH BX
  002b:04b9  LES BX,[BP + 0xc]
  002b:04bc  PUSH word ptr ES:[BX + 0x2]
  002b:04c0  PUSH word ptr ES:[BX + 0x4]
  002b:04c4  CALLF 0x012e:0315
  002b:04c9  JMP 0x002b:0510
  002b:04cb  LES BX,[BP + 0xc]
  002b:04ce  MOV AL,0x3
  002b:04d0  CMP byte ptr ES:[BX + 0x1],AL
  002b:04d4  JNZ 0x002b:0514
  002b:04d6  LES BX,[BP + -0x4]
  002b:04d9  PUSH ES
  002b:04da  PUSH BX
  002b:04db  MOV CX,0x0
  002b:04de  MOV DX,CX
  002b:04e0  PUSH DX
  002b:04e1  PUSH CX
  002b:04e2  PUSH AX
  002b:04e3  MOV AL,0xff
  002b:04e5  PUSH AX
  002b:04e6  CALLF 0x0130:0002
  002b:04eb  MOV word ptr [BP + -0xa],BX
  002b:04ee  MOV word ptr [BP + -0x8],ES
  002b:04f1  MOV AX,ES
  002b:04f3  OR AX,BX
  002b:04f5  JZ 0x002b:052b
  002b:04f7  LES SI,[BP + 0xc]
  002b:04fa  LEA AX,[SI + 0x6]
  002b:04fd  PUSH ES
  002b:04fe  PUSH AX
  002b:04ff  LES BX,[BP + 0xc]
  002b:0502  PUSH word ptr ES:[BX + 0x56]
  002b:0506  LES BX,[BP + -0xa]
  002b:0509  PUSH ES
  002b:050a  PUSH BX
  002b:050b  CALLF 0x0140:0002
  002b:0510  CMP AL,0xff
  002b:0512  JMP 0x002b:0529
  002b:0514  LES BX,[BP + 0xc]
  002b:0517  CMP byte ptr ES:[BX + 0x1],0x5
  002b:051c  JNZ 0x002b:052e
  002b:051e  MOV AX,word ptr ES:[BX + 0x58]
  002b:0522  LES BX,[BP + -0x4]
  002b:0525  CMP AX,word ptr ES:[BX + 0x3]
  002b:0529  JZ 0x002b:053d
  002b:052b  JMP 0x002b:0450
  002b:052e  LES BX,[BP + 0xc]
  002b:0531  CMP byte ptr ES:[BX + 0x1],0x6
  002b:0536  JZ 0x002b:053d
  002b:0538  MOV AX,0xfe6e
  002b:053b  JMP 0x002b:0568
  002b:053d  LES AX,[BP + -0x4]
  002b:0540  PUSH ES
  002b:0541  LES BX,[BP + 0x8]
  002b:0544  MOV word ptr ES:[BX],AX
  002b:0547  POP DX
  002b:0548  MOV word ptr ES:[BX + 0x2],DX
  002b:054c  PUSH word ptr [BP + -0x6]
  002b:054f  LES BX,[BP + 0x10]
  002b:0552  PUSH ES
  002b:0553  PUSH BX
  002b:0554  CALLF 0x0132:0002
  002b:0559  PUSH ES
  002b:055a  LES SI,[BP + 0x4]
  002b:055d  MOV word ptr ES:[SI],BX
  002b:0560  POP DX
  002b:0561  MOV word ptr ES:[SI + 0x2],DX
  002b:0565  MOV AX,0x2
  002b:0568  MOV SP,BP
  002b:056a  POP BP
  002b:056b  RET 0x10

FUN_002b_056e:
  002b:056e  PUSH BP
  002b:056f  MOV BP,SP
  002b:0571  SUB SP,0xa
  002b:0574  LES BX,[BP + 0x4]
  002b:0577  MOV word ptr ES:[BX],0x0
  002b:057c  MOV word ptr [BP + -0xa],0x2
  002b:0581  LES BX,[BP + 0xa]
  002b:0584  MOV AX,word ptr ES:[BX + 0xc4]
  002b:0589  OR AX,word ptr ES:[BX + 0xc2]
  002b:058e  JZ 0x002b:0593
  002b:0590  JMP 0x002b:062b
  002b:0593  MOV AX,word ptr ES:[BX + 0xc0]
  002b:0598  OR AX,word ptr ES:[BX + 0xbe]
  002b:059d  JNZ 0x002b:05c5
  002b:059f  LES BX,[BP + 0xe]
  002b:05a2  PUSH ES
  002b:05a3  PUSH BX
  002b:05a4  LES AX,[BP + 0xa]
  002b:05a7  PUSH ES
  002b:05a8  PUSH AX
  002b:05a9  MOV BX,AX
  002b:05ab  LEA CX,[BX + 0xbe]
  002b:05af  PUSH ES
  002b:05b0  PUSH CX
  002b:05b1  MOV ES,word ptr [BP + -0x10]
  002b:05b4  LEA AX,[BX + 0xc6]
  002b:05b8  PUSH ES
  002b:05b9  PUSH AX
  002b:05ba  CALL 0x002b:0413
  002b:05bd  MOV word ptr [BP + -0xa],AX
  002b:05c0  CMP AX,-0x1
  002b:05c3  JLE 0x002b:061c
  002b:05c5  LES BX,[BP + 0xa]
  002b:05c8  PUSH ES
  002b:05c9  LES AX,ES:[BX + 0xbe]
  002b:05ce  PUSH ES
  002b:05cf  MOV ES,word ptr [BP + -0xc]
  002b:05d2  MOV word ptr ES:[BX + 0xc2],AX
  002b:05d7  POP DX
  002b:05d8  MOV word ptr ES:[BX + 0xc4],DX
  002b:05dd  LES AX,ES:[BX + 0xc6]
  002b:05e2  PUSH ES
  002b:05e3  MOV ES,word ptr [BP + -0xc]
  002b:05e6  MOV word ptr ES:[BX + 0xca],AX
  002b:05eb  POP DX
  002b:05ec  MOV word ptr ES:[BX + 0xcc],DX
  002b:05f1  CMP word ptr [BP + -0xa],0x0
  002b:05f5  POP CX
  002b:05f6  JZ 0x002b:0663
  002b:05f8  LES BX,[BP + 0xe]
  002b:05fb  PUSH ES
  002b:05fc  PUSH BX
  002b:05fd  LES AX,[BP + 0xa]
  002b:0600  PUSH ES
  002b:0601  PUSH AX
  002b:0602  MOV BX,AX
  002b:0604  LES DI,ES:[BX + 0xc2]
  002b:0609  PUSH ES
  002b:060a  PUSH DI
  002b:060b  MOV AX,0x6000
  002b:060e  PUSH AX
  002b:060f  MOV AX,0xfffe
  002b:0612  PUSH AX
  002b:0613  CALL 0x002b:0088
  002b:0616  MOV word ptr [BP + -0xa],AX
  002b:0619  CMP AX,-0x1
  002b:061c  JLE 0x002b:0685
  002b:061e  LES BX,[BP + 0xa]
  002b:0621  MOV word ptr ES:[BX + 0xce],0x1
  002b:0628  JMP 0x002b:06d4
  002b:062b  LES BX,[BP + 0xa]
  002b:062e  LES AX,ES:[BX + 0xc2]
  002b:0633  MOV word ptr [BP + -0x4],AX
  002b:0636  MOV word ptr [BP + -0x2],ES
  002b:0639  LES BX,[BP + 0xe]
  002b:063c  PUSH ES
  002b:063d  PUSH BX
  002b:063e  LES AX,[BP + 0xa]
  002b:0641  PUSH ES
  002b:0642  PUSH AX
  002b:0643  MOV BX,AX
  002b:0645  LEA CX,[BX + 0xc2]
  002b:0649  PUSH ES
  002b:064a  PUSH CX
  002b:064b  MOV ES,word ptr [BP + -0x10]
  002b:064e  LEA AX,[BX + 0xca]
  002b:0652  PUSH ES
  002b:0653  PUSH AX
  002b:0654  CALL 0x002b:0413
  002b:0657  MOV word ptr [BP + -0xa],AX
  002b:065a  CMP AX,-0x1
  002b:065d  JLE 0x002b:06ca
  002b:065f  CMP word ptr [BP + -0xa],0x0
  002b:0663  JNZ 0x002b:0668
  002b:0665  JMP 0x002b:0795
  002b:0668  LES BX,[BP + 0xe]
  002b:066b  PUSH ES
  002b:066c  PUSH BX
  002b:066d  LES BX,[BP + 0xa]
  002b:0670  PUSH ES
  002b:0671  PUSH BX
  002b:0672  LES BX,[BP + -0x4]
  002b:0675  PUSH ES
  002b:0676  PUSH BX
  002b:0677  MOV AX,0x0
  002b:067a  PUSH AX
  002b:067b  PUSH AX
  002b:067c  CALL 0x002b:0088
  002b:067f  MOV word ptr [BP + -0xa],AX
  002b:0682  CMP AX,-0x1
  002b:0685  JLE 0x002b:06ca
  002b:0687  LES BX,[BP + 0xe]
  002b:068a  PUSH ES
  002b:068b  PUSH BX
  002b:068c  LES BX,[BP + -0x4]
  002b:068f  PUSH ES
  002b:0690  PUSH BX
  002b:0691  MOV AX,0x4000
  002b:0694  PUSH AX
  002b:0695  MOV AX,0xfffe
  002b:0698  PUSH AX
  002b:0699  CALLF 0x0102:0002
  002b:069e  MOV word ptr [BP + -0xa],AX
  002b:06a1  CMP AX,-0x1
  002b:06a4  JLE 0x002b:0710
  002b:06a6  LES BX,[BP + 0xe]
  002b:06a9  PUSH ES
  002b:06aa  PUSH BX
  002b:06ab  LES AX,[BP + 0xa]
  002b:06ae  PUSH ES
  002b:06af  PUSH AX
  002b:06b0  MOV BX,AX
  002b:06b2  LES DI,ES:[BX + 0xc2]
  002b:06b7  PUSH ES
  002b:06b8  PUSH DI
  002b:06b9  MOV AX,0x6000
  002b:06bc  PUSH AX
  002b:06bd  MOV AX,0xfffe
  002b:06c0  PUSH AX
  002b:06c1  CALL 0x002b:0088
  002b:06c4  MOV word ptr [BP + -0xa],AX
  002b:06c7  CMP AX,-0x1
  002b:06ca  JLE 0x002b:0733
  002b:06cc  LES BX,[BP + 0xa]
  002b:06cf  INC word ptr ES:[BX + 0xce]
  002b:06d4  LES BX,[BP + 0x4]
  002b:06d7  MOV word ptr ES:[BX],0x1
  002b:06dc  LES BX,[BP + 0xa]
  002b:06df  LES AX,ES:[BX + 0xc2]
  002b:06e4  MOV word ptr [BP + -0x4],AX
  002b:06e7  MOV word ptr [BP + -0x2],ES
  002b:06ea  LES BX,[BP + 0xa]
  002b:06ed  LES AX,ES:[BX + 0xca]
  002b:06f2  MOV word ptr [BP + -0x8],AX
  002b:06f5  MOV word ptr [BP + -0x6],ES
  002b:06f8  LES BX,[BP + 0xe]
  002b:06fb  PUSH ES
  002b:06fc  PUSH BX
  002b:06fd  LES BX,[BP + 0xa]
  002b:0700  PUSH ES
  002b:0701  PUSH BX
  002b:0702  LES BX,[BP + -0x4]
  002b:0705  PUSH ES
  002b:0706  PUSH BX
  002b:0707  CALL 0x002b:0297
  002b:070a  MOV word ptr [BP + -0xa],AX
  002b:070d  CMP AX,-0x1
  002b:0710  JLE 0x002b:06ca
  002b:0712  LES BX,[BP + 0x4]
  002b:0715  MOV word ptr ES:[BX],0x1
  002b:071a  MOV AX,word ptr [BP + 0x8]
  002b:071d  DEC AX
  002b:071e  LES BX,[BP + 0x4]
  002b:0721  CMP AX,word ptr ES:[BX]
  002b:0724  JL 0x002b:078c
  002b:0726  CALLF 0x01f2:0024
  002b:072b  CMP AX,0x2
  002b:072e  JNZ 0x002b:0735
  002b:0730  MOV AX,0xfd9c
  002b:0733  JMP 0x002b:0798
  002b:0735  LES BX,[BP + 0xe]
  002b:0738  PUSH ES
  002b:0739  PUSH BX
  002b:073a  LES BX,[BP + 0xa]
  002b:073d  PUSH ES
  002b:073e  PUSH BX
  002b:073f  LEA AX,[BP + -0x4]
  002b:0742  PUSH SS
  002b:0743  PUSH AX
  002b:0744  LEA AX,[BP + -0x8]
  002b:0747  PUSH SS
  002b:0748  PUSH AX
  002b:0749  CALL 0x002b:0413
  002b:074c  MOV word ptr [BP + -0xa],AX
  002b:074f  CMP AX,-0x1
  002b:0752  JLE 0x002b:0798
  002b:0754  CMP word ptr [BP + -0xa],0x0
  002b:0758  JZ 0x002b:0795
  002b:075a  LES BX,[BP + 0xe]
  002b:075d  PUSH ES
  002b:075e  PUSH BX
  002b:075f  LES BX,[BP + -0x4]
  002b:0762  PUSH ES
  002b:0763  PUSH BX
  002b:0764  MOV AX,0x4000
  002b:0767  PUSH AX
  002b:0768  MOV AX,0xfffe
  002b:076b  PUSH AX
  002b:076c  CALLF 0x0102:0002
  002b:0771  MOV word ptr [BP + -0xa],AX
  002b:0774  CMP AX,-0x1
  002b:0777  JG 0x002b:0784
  002b:0779  LES BX,[BP + 0xe]
  002b:077c  PUSH ES
  002b:077d  PUSH BX
  002b:077e  PUSH AX
  002b:077f  CALLF 0x0182:0002
  002b:0784  LES BX,[BP + 0x4]
  002b:0787  INC word ptr ES:[BX]
  002b:078a  JMP 0x002b:071a
  002b:078c  MOV AX,word ptr [BP + 0x8]
  002b:078f  LES BX,[BP + 0x4]
  002b:0792  MOV word ptr ES:[BX],AX
  002b:0795  MOV AX,0x2
  002b:0798  MOV SP,BP
  002b:079a  POP BP
  002b:079b  RET 0xe

FUN_002b_079e:
  002b:079e  PUSH BP
  002b:079f  MOV BP,SP
  002b:07a1  SUB SP,0x14
  002b:07a4  LES BX,[BP + 0x4]
  002b:07a7  CMP byte ptr ES:[BX],0xff
  002b:07ab  JZ 0x002b:07b0
  002b:07ad  JMP 0x002b:0900
  002b:07b0  LES BX,[BP + 0x4]
  002b:07b3  MOV AX,word ptr ES:[BX + 0xb3]
  002b:07b8  MOV word ptr [BP + -0x14],AX
  002b:07bb  OR AX,AX
  002b:07bd  JNZ 0x002b:07c2
  002b:07bf  JMP 0x002b:0900
  002b:07c2  LES BX,[BP + 0x4]
  002b:07c5  LES AX,ES:[BX + 0xbe]
  002b:07ca  MOV word ptr [BP + -0x4],AX
  002b:07cd  MOV word ptr [BP + -0x2],ES
  002b:07d0  LES BX,[BP + 0x4]
  002b:07d3  LES AX,ES:[BX + 0xc6]
  002b:07d8  MOV word ptr [BP + -0x8],AX
  002b:07db  MOV word ptr [BP + -0x6],ES
  002b:07de  LES BX,[BP + 0x4]
  002b:07e1  LES AX,ES:[BX + 0xc2]
  002b:07e6  MOV word ptr [BP + -0xe],AX
  002b:07e9  MOV word ptr [BP + -0xc],ES
  002b:07ec  LES BX,[BP + 0x4]
  002b:07ef  LES AX,ES:[BX + 0xca]
  002b:07f4  MOV word ptr [BP + -0x12],AX
  002b:07f7  MOV word ptr [BP + -0x10],ES
  002b:07fa  MOV AX,0x0
  002b:07fd  MOV DX,AX
  002b:07ff  LES BX,[BP + 0x4]
  002b:0802  MOV word ptr ES:[BX + 0xbe],AX
  002b:0807  MOV word ptr ES:[BX + 0xc0],DX
  002b:080c  MOV word ptr ES:[BX + 0xc2],AX
  002b:0811  MOV word ptr ES:[BX + 0xc4],DX
  002b:0816  MOV AX,word ptr ES:[BX + 0xb3]
  002b:081b  CMP AX,word ptr [0x0]
  002b:081f  JLE 0x002b:086e
  002b:0821  MOV word ptr [BP + -0xa],0x2
  002b:0826  CMP word ptr [BP + -0xa],0x0
  002b:082a  JZ 0x002b:0861
  002b:082c  LES BX,[BP + -0x4]
  002b:082f  PUSH ES
  002b:0830  PUSH BX
  002b:0831  CALLF 0x0174:0002
  002b:0836  LES BX,[BP + -0x4]
  002b:0839  PUSH ES
  002b:083a  PUSH BX
  002b:083b  CALLF 0x0170:0002
  002b:0840  LES BX,[BP + 0x8]
  002b:0843  PUSH ES
  002b:0844  PUSH BX
  002b:0845  LES BX,[BP + 0x4]
  002b:0848  PUSH ES
  002b:0849  PUSH BX
  002b:084a  LEA AX,[BP + -0x4]
  002b:084d  PUSH SS
  002b:084e  PUSH AX
  002b:084f  LEA AX,[BP + -0x8]
  002b:0852  PUSH SS
  002b:0853  PUSH AX
  002b:0854  CALL 0x002b:0413
  002b:0857  MOV word ptr [BP + -0xa],AX
  002b:085a  CMP AX,-0x1
  002b:085d  JG 0x002b:0826
  002b:085f  JMP 0x002b:086b
  002b:0861  LES BX,[BP + 0x8]
  002b:0864  PUSH ES
  002b:0865  PUSH BX
  002b:0866  CALLF 0x0089:04c0
  002b:086b  JMP 0x002b:0903
  002b:086e  MOV word ptr [BP + -0xa],0x2
  002b:0873  CMP word ptr [BP + -0x14],0x0
  002b:0877  JG 0x002b:087c
  002b:0879  JMP 0x002b:0900
  002b:087c  CMP word ptr [BP + -0xa],0x0
  002b:0880  JZ 0x002b:0900
  002b:0882  LES AX,[BP + -0xe]
  002b:0885  MOV DI,ES
  002b:0887  CMP word ptr [BP + -0x2],DI
  002b:088a  JNZ 0x002b:088f
  002b:088c  CMP word ptr [BP + -0x4],AX
  002b:088f  JNZ 0x002b:08b9
  002b:0891  LES CX,[BP + -0x8]
  002b:0894  MOV SI,ES
  002b:0896  CMP SI,word ptr [BP + -0x10]
  002b:0899  JNZ 0x002b:089e
  002b:089b  CMP CX,word ptr [BP + -0x12]
  002b:089e  JNZ 0x002b:08b9
  002b:08a0  LES BX,[BP + 0x8]
  002b:08a3  PUSH ES
  002b:08a4  PUSH BX
  002b:08a5  LES BX,[BP + 0x4]
  002b:08a8  PUSH ES
  002b:08a9  PUSH BX
  002b:08aa  PUSH DI
  002b:08ab  PUSH AX
  002b:08ac  MOV AX,0x0
  002b:08af  PUSH AX
  002b:08b0  MOV AX,0xfffe
  002b:08b3  PUSH AX
  002b:08b4  CALL 0x002b:0088
  002b:08b7  JMP 0x002b:08d0
  002b:08b9  LES BX,[BP + 0x8]
  002b:08bc  PUSH ES
  002b:08bd  PUSH BX
  002b:08be  LES BX,[BP + -0x4]
  002b:08c1  PUSH ES
  002b:08c2  PUSH BX
  002b:08c3  MOV AX,0x0
  002b:08c6  PUSH AX
  002b:08c7  MOV AX,0xfffe
  002b:08ca  PUSH AX
  002b:08cb  CALLF 0x0102:0002
  002b:08d0  MOV word ptr [BP + -0xa],AX
  002b:08d3  MOV AX,word ptr [BP + -0xa]
  002b:08d6  CMP AX,-0x1
  002b:08d9  JLE 0x002b:0903
  002b:08db  LES BX,[BP + 0x8]
  002b:08de  PUSH ES
  002b:08df  PUSH BX
  002b:08e0  LES BX,[BP + 0x4]
  002b:08e3  PUSH ES
  002b:08e4  PUSH BX
  002b:08e5  LEA AX,[BP + -0x4]
  002b:08e8  PUSH SS
  002b:08e9  PUSH AX
  002b:08ea  LEA AX,[BP + -0x8]
  002b:08ed  PUSH SS
  002b:08ee  PUSH AX
  002b:08ef  CALL 0x002b:0413
  002b:08f2  MOV word ptr [BP + -0xa],AX
  002b:08f5  CMP AX,-0x1
  002b:08f8  JLE 0x002b:0903
  002b:08fa  DEC word ptr [BP + -0x14]
  002b:08fd  JMP 0x002b:0873
  002b:0900  MOV AX,0x2
  002b:0903  MOV SP,BP
  002b:0905  POP BP
  002b:0906  RET 0x8

FUN_002b_0909:
  002b:0909  PUSH BP
  002b:090a  MOV BP,SP
  002b:090c  SUB SP,0x6
  002b:090f  LES BX,[BP + 0x8]
  002b:0912  LES BX,ES:[BX + 0x2]
  002b:0916  MOV word ptr [BP + -0x4],BX
  002b:0919  MOV word ptr [BP + -0x2],ES
  002b:091c  LES BX,ES:[BX + 0x6a]
  002b:0920  PUSH ES
  002b:0921  PUSH BX
  002b:0922  MOV AX,0xc
  002b:0925  PUSH DS
  002b:0926  PUSH AX
  002b:0927  MOV AX,0x12
  002b:092a  PUSH AX
  002b:092b  CALLF 0x00e8:015b
  002b:0930  MOV word ptr [BP + -0x6],AX
  002b:0933  LES BX,[BP + 0x4]
  002b:0936  CMP byte ptr ES:[BX + 0xb5],0x3
  002b:093c  JNZ 0x002b:0951
  002b:093e  LES BX,[BP + -0x4]
  002b:0941  LES BX,ES:[BX + 0x6a]
  002b:0945  PUSH ES
  002b:0946  PUSH BX
  002b:0947  MOV AX,0x1e
  002b:094a  PUSH DS
  002b:094b  PUSH AX
  002b:094c  MOV AX,0x8
  002b:094f  JMP 0x002b:0986
  002b:0951  LES BX,[BP + 0x4]
  002b:0954  CMP byte ptr ES:[BX + 0xb5],0x2
  002b:095a  JNZ 0x002b:096a
  002b:095c  LES BX,[BP + -0x4]
  002b:095f  LES BX,ES:[BX + 0x6a]
  002b:0963  PUSH ES
  002b:0964  PUSH BX
  002b:0965  MOV AX,0x26
  002b:0968  JMP 0x002b:0981
  002b:096a  LES BX,[BP + 0x4]
  002b:096d  CMP byte ptr ES:[BX + 0xb5],0x4
  002b:0973  JNZ 0x002b:0988
  002b:0975  LES BX,[BP + -0x4]
  002b:0978  LES BX,ES:[BX + 0x6a]
  002b:097c  PUSH ES
  002b:097d  PUSH BX
  002b:097e  MOV AX,0x30
  002b:0981  PUSH DS
  002b:0982  PUSH AX
  002b:0983  MOV AX,0xa
  002b:0986  JMP 0x002b:09f3
  002b:0988  LES BX,[BP + 0x4]
  002b:098b  CMP byte ptr ES:[BX + 0xb5],0x1
  002b:0991  JNZ 0x002b:09a6
  002b:0993  LES BX,[BP + -0x4]
  002b:0996  LES BX,ES:[BX + 0x6a]
  002b:099a  PUSH ES
  002b:099b  PUSH BX
  002b:099c  MOV AX,0x3a
  002b:099f  PUSH DS
  002b:09a0  PUSH AX
  002b:09a1  MOV AX,0x6
  002b:09a4  JMP 0x002b:09f3
  002b:09a6  LES BX,[BP + 0x4]
  002b:09a9  CMP byte ptr ES:[BX + 0xb5],0x5
  002b:09af  JNZ 0x002b:09c4
  002b:09b1  LES BX,[BP + -0x4]
  002b:09b4  LES BX,ES:[BX + 0x6a]
  002b:09b8  PUSH ES
  002b:09b9  PUSH BX
  002b:09ba  MOV AX,0x40
  002b:09bd  PUSH DS
  002b:09be  PUSH AX
  002b:09bf  MOV AX,0x13
  002b:09c2  JMP 0x002b:09f3
  002b:09c4  LES BX,[BP + 0x4]
  002b:09c7  CMP byte ptr ES:[BX + 0xb5],0x7
  002b:09cd  JNZ 0x002b:09e2
  002b:09cf  LES BX,[BP + -0x4]
  002b:09d2  LES BX,ES:[BX + 0x6a]
  002b:09d6  PUSH ES
  002b:09d7  PUSH BX
  002b:09d8  MOV AX,0x53
  002b:09db  PUSH DS
  002b:09dc  PUSH AX
  002b:09dd  MOV AX,0x5
  002b:09e0  JMP 0x002b:09f3
  002b:09e2  LES BX,[BP + -0x4]
  002b:09e5  LES BX,ES:[BX + 0x6a]
  002b:09e9  PUSH ES
  002b:09ea  PUSH BX
  002b:09eb  MOV AX,0x58
  002b:09ee  PUSH DS
  002b:09ef  PUSH AX
  002b:09f0  MOV AX,0xb
  002b:09f3  PUSH AX
  002b:09f4  CALLF 0x00e8:015b
  002b:09f9  MOV word ptr [BP + -0x6],AX
  002b:09fc  LES BX,[BP + 0x4]
  002b:09ff  CMP byte ptr ES:[BX + 0x5a],0x0
  002b:0a04  JNZ 0x002b:0a3b
  002b:0a06  LEA AX,[BX + 0x5b]
  002b:0a09  MOV [0x3],AX
  002b:0a0c  MOV word ptr [0x5],ES
  002b:0a10  LES BX,[BP + 0x4]
  002b:0a13  LEA AX,[BX + 0x5d]
  002b:0a16  MOV [0x8],AX
  002b:0a19  MOV word ptr [0xa],ES
  002b:0a1d  MOV AL,0x2
  002b:0a1f  MOV [0x2],AL
  002b:0a22  MOV [0x7],AL
  002b:0a25  LES BX,[BP + -0x4]
  002b:0a28  LES BX,ES:[BX + 0x6a]
  002b:0a2c  PUSH ES
  002b:0a2d  PUSH BX
  002b:0a2e  MOV CX,0x63
  002b:0a31  PUSH DS
  002b:0a32  PUSH CX
  002b:0a33  MOV DI,0x16
  002b:0a36  PUSH DI
  002b:0a37  MOV AH,0x0
  002b:0a39  JMP 0x002b:0aa1
  002b:0a3b  LES BX,[BP + 0x4]
  002b:0a3e  CMP byte ptr ES:[BX + 0x5a],0x5
  002b:0a43  JNZ 0x002b:0a6d
  002b:0a45  LEA AX,[BX + 0x5f]
  002b:0a48  MOV [0x3],AX
  002b:0a4b  MOV word ptr [0x5],ES
  002b:0a4f  LES BX,[BP + 0x4]
  002b:0a52  MOV AL,byte ptr ES:[BX + 0xaf]
  002b:0a57  MOV [0x2],AL
  002b:0a5a  LES BX,[BP + -0x4]
  002b:0a5d  LES BX,ES:[BX + 0x6a]
  002b:0a61  PUSH ES
  002b:0a62  PUSH BX
  002b:0a63  MOV AX,0x8c
  002b:0a66  PUSH DS
  002b:0a67  PUSH AX
  002b:0a68  MOV AX,0x9
  002b:0a6b  JMP 0x002b:0a9d
  002b:0a6d  LES BX,[BP + 0x4]
  002b:0a70  CMP byte ptr ES:[BX + 0x5a],0x3
  002b:0a75  JNZ 0x002b:0aae
  002b:0a77  LEA AX,[BX + 0x5f]
  002b:0a7a  MOV [0x3],AX
  002b:0a7d  MOV word ptr [0x5],ES
  002b:0a81  LES BX,[BP + 0x4]
  002b:0a84  MOV AL,byte ptr ES:[BX + 0xaf]
  002b:0a89  MOV [0x2],AL
  002b:0a8c  LES BX,[BP + -0x4]
  002b:0a8f  LES BX,ES:[BX + 0x6a]
  002b:0a93  PUSH ES
  002b:0a94  PUSH BX
  002b:0a95  MOV AX,0x79
  002b:0a98  PUSH DS
  002b:0a99  PUSH AX
  002b:0a9a  MOV AX,0xb
  002b:0a9d  PUSH AX
  002b:0a9e  MOV AX,0x1
  002b:0aa1  PUSH AX
  002b:0aa2  MOV AX,0x2
  002b:0aa5  PUSH DS
  002b:0aa6  PUSH AX
  002b:0aa7  CALLF 0x00e8:08ca
  002b:0aac  JMP 0x002b:0acf
  002b:0aae  LES BX,[BP + 0x4]
  002b:0ab1  CMP byte ptr ES:[BX + 0x5a],0x6
  002b:0ab6  JNZ 0x002b:0ad4
  002b:0ab8  LES BX,[BP + -0x4]
  002b:0abb  LES BX,ES:[BX + 0x6a]
  002b:0abf  PUSH ES
  002b:0ac0  PUSH BX
  002b:0ac1  MOV AX,0x84
  002b:0ac4  PUSH DS
  002b:0ac5  PUSH AX
  002b:0ac6  MOV AX,0x8
  002b:0ac9  PUSH AX
  002b:0aca  CALLF 0x00e8:015b
  002b:0acf  MOV word ptr [BP + -0x6],AX
  002b:0ad2  JMP 0x002b:0ad9
  002b:0ad4  MOV AX,0xfe6e
  002b:0ad7  JMP 0x002b:0adc
  002b:0ad9  MOV AX,0x2
  002b:0adc  MOV SP,BP
  002b:0ade  POP BP
  002b:0adf  RET 0x8

FUN_002b_0ae2:
  002b:0ae2  PUSH BP
  002b:0ae3  MOV BP,SP
  002b:0ae5  SUB SP,0x6
  002b:0ae8  LES BX,[BP + 0xc]
  002b:0aeb  LES BX,ES:[BX + 0x2]
  002b:0aef  MOV word ptr [BP + -0x4],BX
  002b:0af2  MOV word ptr [BP + -0x2],ES
  002b:0af5  LEA AX,[BP + 0x6]
  002b:0af8  MOV [0x3],AX
  002b:0afb  MOV word ptr [0x5],SS
  002b:0aff  MOV byte ptr [0x2],0x2
  002b:0b04  CMP word ptr [BP + 0x4],0xfd9c
  002b:0b09  JNZ 0x002b:0b1b
  002b:0b0b  LES BX,ES:[BX + 0x6a]
  002b:0b0f  PUSH ES
  002b:0b10  PUSH BX
  002b:0b11  MOV AX,0xa3
  002b:0b14  PUSH DS
  002b:0b15  PUSH AX
  002b:0b16  MOV AX,0x24
  002b:0b19  JMP 0x002b:0b2c
  002b:0b1b  LES BX,[BP + -0x4]
  002b:0b1e  LES BX,ES:[BX + 0x6a]
  002b:0b22  PUSH ES
  002b:0b23  PUSH BX
  002b:0b24  MOV AX,0x95
  002b:0b27  PUSH DS
  002b:0b28  PUSH AX
  002b:0b29  MOV AX,0xe
  002b:0b2c  PUSH AX
  002b:0b2d  MOV AX,0x1
  002b:0b30  PUSH AX
  002b:0b31  MOV AX,0x2
  002b:0b34  PUSH DS
  002b:0b35  PUSH AX
  002b:0b36  CALLF 0x00e8:0922
  002b:0b3b  MOV word ptr [BP + -0x6],AX
  002b:0b3e  MOV AX,0x2
  002b:0b41  MOV SP,BP
  002b:0b43  POP BP
  002b:0b44  RET 0xc

FUN_002b_0b47:
  002b:0b47  PUSH BP
  002b:0b48  MOV BP,SP
  002b:0b4a  SUB SP,0xc
  002b:0b4d  LES BX,[BP + 0x8]
  002b:0b50  LES AX,ES:[BX + 0x24]
  002b:0b54  MOV word ptr [BP + -0x4],AX
  002b:0b57  MOV word ptr [BP + -0x2],ES
  002b:0b5a  LES BX,[BP + 0x8]
  002b:0b5d  LES AX,ES:[BX + 0x2]
  002b:0b61  MOV word ptr [BP + -0xa],AX
  002b:0b64  MOV word ptr [BP + -0x8],ES
  002b:0b67  LES BX,[BP + 0x4]
  002b:0b6a  CMP byte ptr ES:[BX],0xff
  002b:0b6e  JNZ 0x002b:0b88
  002b:0b70  LES BX,[BP + 0x8]
  002b:0b73  PUSH ES
  002b:0b74  PUSH BX
  002b:0b75  LES BX,[BP + 0x4]
  002b:0b78  PUSH ES
  002b:0b79  PUSH BX
  002b:0b7a  CALL 0x002b:079e
  002b:0b7d  MOV word ptr [BP + -0xc],AX
  002b:0b80  CMP AX,-0x1
  002b:0b83  JG 0x002b:0b88
  002b:0b85  JMP 0x002b:0d68
  002b:0b88  LES BX,[BP + -0x4]
  002b:0b8b  PUSH ES
  002b:0b8c  PUSH BX
  002b:0b8d  CALLF 0x0184:0002
  002b:0b92  LES BX,[BP + -0x4]
  002b:0b95  MOV SI,word ptr ES:[BX + 0x6]
  002b:0b99  LEA SI,[BX + SI + 0x8]
  002b:0b9c  MOV DI,0x103
  002b:0b9f  MOV CX,0x1
  002b:0ba2  PUSH DS
  002b:0ba3  PUSH ES
  002b:0ba4  MOV ES,word ptr [BP + -0xe]
  002b:0ba7  POP DS
  002b:0ba8  CLD
  002b:0ba9  MOV DX,CX
  002b:0bab  JCXZ 0x002b:0bb3
  002b:0bad  CMPSB.REPE ES:DI,SI
  002b:0baf  JZ 0x002b:0ba9
  002b:0bb1  SUB DX,CX
  002b:0bb3  DEC DX
  002b:0bb4  POP DS
  002b:0bb5  CMP DX,-0x1
  002b:0bb8  JNZ 0x002b:0bc5
  002b:0bba  LES BX,[BP + 0x4]
  002b:0bbd  MOV byte ptr ES:[BX + 0xb5],0x3
  002b:0bc3  JMP 0x002b:0c29
  002b:0bc5  LES BX,[BP + -0x4]
  002b:0bc8  MOV SI,word ptr ES:[BX + 0x6]
  002b:0bcc  LEA SI,[BX + SI + 0x8]
  002b:0bcf  MOV DI,0x104
  002b:0bd2  MOV CX,0x2
  002b:0bd5  PUSH DS
  002b:0bd6  PUSH ES
  002b:0bd7  MOV ES,word ptr [BP + -0xe]
  002b:0bda  POP DS
  002b:0bdb  CLD
  002b:0bdc  MOV DX,CX
  002b:0bde  JCXZ 0x002b:0be6
  002b:0be0  CMPSB.REPE ES:DI,SI
  002b:0be2  JZ 0x002b:0bdc
  002b:0be4  SUB DX,CX
  002b:0be6  DEC DX
  002b:0be7  POP DS
  002b:0be8  CMP DX,-0x1
  002b:0beb  JNZ 0x002b:0bf8
  002b:0bed  LES BX,[BP + 0x4]
  002b:0bf0  MOV byte ptr ES:[BX + 0xb5],0x7
  002b:0bf6  JMP 0x002b:0c5c
  002b:0bf8  LES BX,[BP + -0x4]
  002b:0bfb  MOV SI,word ptr ES:[BX + 0x6]
  002b:0bff  LEA SI,[BX + SI + 0x8]
  002b:0c02  MOV DI,0x106
  002b:0c05  MOV CX,0x1
  002b:0c08  PUSH DS
  002b:0c09  PUSH ES
  002b:0c0a  MOV ES,word ptr [BP + -0xe]
  002b:0c0d  POP DS
  002b:0c0e  CLD
  002b:0c0f  MOV DX,CX
  002b:0c11  JCXZ 0x002b:0c19
  002b:0c13  CMPSB.REPE ES:DI,SI
  002b:0c15  JZ 0x002b:0c0f
  002b:0c17  SUB DX,CX
  002b:0c19  DEC DX
  002b:0c1a  POP DS
  002b:0c1b  CMP DX,-0x1
  002b:0c1e  JNZ 0x002b:0c2b
  002b:0c20  LES BX,[BP + 0x4]
  002b:0c23  MOV byte ptr ES:[BX + 0xb5],0x2
  002b:0c29  JMP 0x002b:0c8f
  002b:0c2b  LES BX,[BP + -0x4]
  002b:0c2e  MOV SI,word ptr ES:[BX + 0x6]
  002b:0c32  LEA SI,[BX + SI + 0x8]
  002b:0c35  MOV DI,0x107
  002b:0c38  MOV CX,0x2
  002b:0c3b  PUSH DS
  002b:0c3c  PUSH ES
  002b:0c3d  MOV ES,word ptr [BP + -0xe]
  002b:0c40  POP DS
  002b:0c41  CLD
  002b:0c42  MOV DX,CX
  002b:0c44  JCXZ 0x002b:0c4c
  002b:0c46  CMPSB.REPE ES:DI,SI
  002b:0c48  JZ 0x002b:0c42
  002b:0c4a  SUB DX,CX
  002b:0c4c  DEC DX
  002b:0c4d  POP DS
  002b:0c4e  CMP DX,-0x1
  002b:0c51  JNZ 0x002b:0c5e
  002b:0c53  LES BX,[BP + 0x4]
  002b:0c56  MOV byte ptr ES:[BX + 0xb5],0x1
  002b:0c5c  JMP 0x002b:0c29
  002b:0c5e  LES BX,[BP + -0x4]
  002b:0c61  MOV SI,word ptr ES:[BX + 0x6]
  002b:0c65  LEA SI,[BX + SI + 0x8]
  002b:0c68  MOV DI,0x109
  002b:0c6b  MOV CX,0x1
  002b:0c6e  PUSH DS
  002b:0c6f  PUSH ES
  002b:0c70  MOV ES,word ptr [BP + -0xe]
  002b:0c73  POP DS
  002b:0c74  CLD
  002b:0c75  MOV DX,CX
  002b:0c77  JCXZ 0x002b:0c7f
  002b:0c79  CMPSB.REPE ES:DI,SI
  002b:0c7b  JZ 0x002b:0c75
  002b:0c7d  SUB DX,CX
  002b:0c7f  DEC DX
  002b:0c80  POP DS
  002b:0c81  CMP DX,-0x1
  002b:0c84  JNZ 0x002b:0c91
  002b:0c86  LES BX,[BP + 0x4]
  002b:0c89  MOV byte ptr ES:[BX + 0xb5],0x4
  002b:0c8f  JMP 0x002b:0cf1
  002b:0c91  LES BX,[BP + -0x4]
  002b:0c94  MOV SI,word ptr ES:[BX + 0x6]
  002b:0c98  LEA SI,[BX + SI + 0x8]
  002b:0c9b  MOV DI,0x10a
  002b:0c9e  MOV CX,0x1
  002b:0ca1  PUSH DS
  002b:0ca2  PUSH ES
  002b:0ca3  MOV ES,word ptr [BP + -0xe]
  002b:0ca6  POP DS
  002b:0ca7  CLD
  002b:0ca8  MOV DX,CX
  002b:0caa  JCXZ 0x002b:0cb2
  002b:0cac  CMPSB.REPE ES:DI,SI
  002b:0cae  JZ 0x002b:0ca8
  002b:0cb0  SUB DX,CX
  002b:0cb2  DEC DX
  002b:0cb3  POP DS
  002b:0cb4  CMP DX,-0x1
  002b:0cb7  JNZ 0x002b:0cc4
  002b:0cb9  LES BX,[BP + 0x4]
  002b:0cbc  MOV byte ptr ES:[BX + 0xb5],0x5
  002b:0cc2  JMP 0x002b:0cf1
  002b:0cc4  LES BX,[BP + -0x4]
  002b:0cc7  CMP word ptr ES:[BX + 0x2],0x0
  002b:0ccc  JZ 0x002b:0ce8
  002b:0cce  LES BX,[BP + -0xa]
  002b:0cd1  LES BX,ES:[BX + 0x6a]
  002b:0cd5  PUSH ES
  002b:0cd6  PUSH BX
  002b:0cd7  MOV AX,0xc7
  002b:0cda  PUSH DS
  002b:0cdb  PUSH AX
  002b:0cdc  MOV AX,0x3c
  002b:0cdf  PUSH AX
  002b:0ce0  CALLF 0x00e8:017f
  002b:0ce5  MOV word ptr [BP + -0xc],AX
  002b:0ce8  LES BX,[BP + 0x4]
  002b:0ceb  MOV byte ptr ES:[BX + 0xb5],0xff
  002b:0cf1  LES BX,[BP + 0x4]
  002b:0cf4  CMP byte ptr ES:[BX],0xff
  002b:0cf8  JNZ 0x002b:0d53
  002b:0cfa  LES BX,[BP + 0x8]
  002b:0cfd  PUSH ES
  002b:0cfe  PUSH BX
  002b:0cff  LES BX,[BP + 0x4]
  002b:0d02  PUSH ES
  002b:0d03  PUSH BX
  002b:0d04  CALL 0x002b:0909
  002b:0d07  MOV word ptr [BP + -0xc],AX
  002b:0d0a  LES BX,[BP + 0x8]
  002b:0d0d  PUSH ES
  002b:0d0e  PUSH BX
  002b:0d0f  LES BX,[BP + 0x4]
  002b:0d12  PUSH ES
  002b:0d13  PUSH BX
  002b:0d14  MOV AX,0x7fff
  002b:0d17  PUSH AX
  002b:0d18  LEA AX,[BP + -0x6]
  002b:0d1b  PUSH SS
  002b:0d1c  PUSH AX
  002b:0d1d  CALL 0x002b:056e
  002b:0d20  MOV word ptr [BP + -0xc],AX
  002b:0d23  CMP AX,-0x1
  002b:0d26  JG 0x002b:0d2d
  002b:0d28  CMP AX,0xfd9c
  002b:0d2b  JNZ 0x002b:0d68
  002b:0d2d  MOV AX,word ptr [BP + -0x6]
  002b:0d30  LES BX,[BP + 0x4]
  002b:0d33  MOV word ptr ES:[BX + 0xb3],AX
  002b:0d38  LES BX,[BP + 0x8]
  002b:0d3b  PUSH ES
  002b:0d3c  PUSH BX
  002b:0d3d  LES BX,[BP + 0x4]
  002b:0d40  PUSH ES
  002b:0d41  PUSH BX
  002b:0d42  PUSH AX
  002b:0d43  PUSH word ptr [BP + -0xc]
  002b:0d46  CALL 0x002b:0ae2
  002b:0d49  MOV word ptr [BP + -0xc],AX
  002b:0d4c  CMP AX,-0x1
  002b:0d4f  JG 0x002b:0d65
  002b:0d51  JMP 0x002b:0d68
  002b:0d53  MOV AX,0x0
  002b:0d56  MOV DX,AX
  002b:0d58  LES BX,[BP + 0x4]
  002b:0d5b  MOV word ptr ES:[BX + 0xbe],AX
  002b:0d60  MOV word ptr ES:[BX + 0xc0],DX
  002b:0d65  MOV AX,0x2
  002b:0d68  MOV SP,BP
  002b:0d6a  POP BP
  002b:0d6b  RET 0x8

FUN_002b_0d6e:
  002b:0d6e  PUSH BP
  002b:0d6f  MOV BP,SP
  002b:0d71  SUB SP,0x1a
  002b:0d74  LES BX,[BP + 0x8]
  002b:0d77  LES AX,ES:[BX + 0x2]
  002b:0d7b  MOV word ptr [BP + -0x4],AX
  002b:0d7e  MOV word ptr [BP + -0x2],ES
  002b:0d81  LES BX,[BP + 0x8]
  002b:0d84  LES AX,ES:[BX + 0x24]
  002b:0d88  MOV word ptr [BP + -0x8],AX
  002b:0d8b  MOV word ptr [BP + -0x6],ES
  002b:0d8e  MOV AX,0x0
  002b:0d91  MOV DX,AX
  002b:0d93  MOV word ptr [BP + -0xc],AX
  002b:0d96  MOV word ptr [BP + -0xa],DX
  002b:0d99  LES BX,[BP + -0x4]
  002b:0d9c  MOV CL,byte ptr ES:[BX + 0x28]
  002b:0da0  MOV byte ptr [BP + -0x19],CL
  002b:0da3  LES BX,[BP + 0x8]
  002b:0da6  PUSH ES
  002b:0da7  PUSH BX
  002b:0da8  LES BX,[BP + -0x4]
  002b:0dab  LEA BX,[BX + 0x20]
  002b:0dae  PUSH ES
  002b:0daf  PUSH BX
  002b:0db0  PUSH CX
  002b:0db1  PUSH DX
  002b:0db2  PUSH AX
  002b:0db3  LEA AX,[BP + -0xc]
  002b:0db6  PUSH SS
  002b:0db7  PUSH AX
  002b:0db8  LEA AX,[BP + -0x10]
  002b:0dbb  PUSH SS
  002b:0dbc  PUSH AX
  002b:0dbd  LES BX,[BP + 0x4]
  002b:0dc0  PUSH word ptr ES:[BX + 0xb5]
  002b:0dc5  CALLF 0x014c:0267
  002b:0dca  MOV word ptr [BP + -0x18],AX
  002b:0dcd  MOV AL,byte ptr [BP + -0x19]
  002b:0dd0  LES BX,[BP + 0x4]
  002b:0dd3  MOV byte ptr ES:[BX + 0x5a],AL
  002b:0dd7  PUSH ES
  002b:0dd8  LES SI,[BP + -0x4]
  002b:0ddb  MOV AX,word ptr ES:[SI + 0x20]
  002b:0ddf  POP ES
  002b:0de0  MOV word ptr ES:[BX + 0x5b],AX
  002b:0de4  PUSH ES
  002b:0de5  LES SI,[BP + -0x4]
  002b:0de8  MOV AX,word ptr ES:[SI + 0x22]
  002b:0dec  POP ES
  002b:0ded  MOV word ptr ES:[BX + 0x5d],AX
  002b:0df1  MOV AX,0x50
  002b:0df4  MOV word ptr ES:[BX + 0xaf],AX
  002b:0df9  LES SI,[BP + -0x8]
  002b:0dfc  MOV CX,word ptr ES:[SI + 0x2]
  002b:0e00  CMP CX,AX
  002b:0e02  JNC 0x002b:0e0c
  002b:0e04  LES BX,[BP + 0x4]
  002b:0e07  MOV word ptr ES:[BX + 0xaf],CX
  002b:0e0c  LES BX,[BP + 0x4]
  002b:0e0f  MOV CX,word ptr ES:[BX + 0xaf]
  002b:0e14  PUSH BX
  002b:0e15  PUSH ES
  002b:0e16  LES BX,[BP + -0x8]
  002b:0e19  MOV SI,word ptr ES:[BX + 0x6]
  002b:0e1d  LEA SI,[BX + SI + 0x8]
  002b:0e20  POP DI
  002b:0e21  POP BX
  002b:0e22  PUSH ES
  002b:0e23  MOV DI,ES
  002b:0e25  LEA DI,[BX + 0x5f]
  002b:0e28  PUSH DS
  002b:0e29  MOV DS,word ptr [BP + -0x1c]
  002b:0e2c  CLD
  002b:0e2d  MOVSB.REP ES:DI,SI
  002b:0e2f  POP DS
  002b:0e30  POP CX
  002b:0e31  LES AX,[BP + -0xc]
  002b:0e34  MOV DI,ES
  002b:0e36  OR DI,AX
  002b:0e38  JZ 0x002b:0e48
  002b:0e3a  MOV BX,AX
  002b:0e3c  MOV AX,word ptr ES:[BX + 0x3]
  002b:0e40  LES BX,[BP + 0x4]
  002b:0e43  MOV word ptr ES:[BX + 0xb1],AX
  002b:0e48  LES BX,[BP + 0x8]
  002b:0e4b  PUSH ES
  002b:0e4c  PUSH BX
  002b:0e4d  LES BX,[BP + 0x4]
  002b:0e50  PUSH ES
  002b:0e51  PUSH BX
  002b:0e52  CALL 0x002b:0909
  002b:0e55  MOV word ptr [BP + -0x16],AX
  002b:0e58  CMP word ptr [BP + -0x18],-0x1
  002b:0e5c  JG 0x002b:0e9f
  002b:0e5e  MOV AX,0x0
  002b:0e61  MOV word ptr [BP + -0x12],AX
  002b:0e64  LES BX,[BP + 0x8]
  002b:0e67  PUSH ES
  002b:0e68  PUSH BX
  002b:0e69  LES BX,[BP + 0x4]
  002b:0e6c  PUSH ES
  002b:0e6d  PUSH BX
  002b:0e6e  PUSH AX
  002b:0e6f  MOV AX,0x2
  002b:0e72  PUSH AX
  002b:0e73  CALL 0x002b:0ae2
  002b:0e76  MOV word ptr [BP + -0x16],AX
  002b:0e79  CMP byte ptr [BP + -0x19],0x0
  002b:0e7d  JZ 0x002b:0e85
  002b:0e7f  MOV AX,0x2
  002b:0e82  JMP 0x002b:0fa0
  002b:0e85  LES BX,[BP + 0x4]
  002b:0e88  MOV byte ptr ES:[BX + 0x5a],0x6
  002b:0e8d  LES BX,[BP + 0x8]
  002b:0e90  PUSH ES
  002b:0e91  PUSH BX
  002b:0e92  LES BX,[BP + 0x4]
  002b:0e95  PUSH ES
  002b:0e96  PUSH BX
  002b:0e97  CALL 0x002b:0909
  002b:0e9a  MOV word ptr [BP + -0x16],AX
  002b:0e9d  JMP 0x002b:0eb4
  002b:0e9f  LES BX,[BP + 0x4]
  002b:0ea2  MOV AL,byte ptr ES:[BX + 0xb5]
  002b:0ea7  CMP AL,0xff
  002b:0ea9  JZ 0x002b:0ec5
  002b:0eab  LES SI,[BP + -0xc]
  002b:0eae  CMP AL,byte ptr ES:[SI + 0x5]
  002b:0eb2  JZ 0x002b:0ec5
  002b:0eb4  MOV AX,0x0
  002b:0eb7  MOV DX,AX
  002b:0eb9  MOV word ptr [BP + -0xc],AX
  002b:0ebc  MOV word ptr [BP + -0xa],DX
  002b:0ebf  MOV word ptr [BP + -0x10],AX
  002b:0ec2  MOV word ptr [BP + -0xe],DX
  002b:0ec5  LES BX,[BP + 0x4]
  002b:0ec8  CMP byte ptr ES:[BX],0xff
  002b:0ecc  JNZ 0x002b:0ee3
  002b:0ece  LES BX,[BP + 0x8]
  002b:0ed1  PUSH ES
  002b:0ed2  PUSH BX
  002b:0ed3  LES BX,[BP + 0x4]
  002b:0ed6  PUSH ES
  002b:0ed7  PUSH BX
  002b:0ed8  CALL 0x002b:079e
  002b:0edb  MOV word ptr [BP + -0x18],AX
  002b:0ede  CMP AX,-0x1
  002b:0ee1  JLE 0x002b:0e82
  002b:0ee3  LES BX,[BP + 0x4]
  002b:0ee6  MOV byte ptr ES:[BX],0xff
  002b:0eea  MOV AL,byte ptr ES:[BX + 0x5a]
  002b:0eee  MOV byte ptr ES:[BX + 0x1],AL
  002b:0ef2  MOV AX,word ptr ES:[BX + 0x5b]
  002b:0ef6  MOV word ptr ES:[BX + 0x2],AX
  002b:0efa  MOV AX,word ptr ES:[BX + 0x5d]
  002b:0efe  MOV word ptr ES:[BX + 0x4],AX
  002b:0f02  MOV AX,word ptr ES:[BX + 0xb1]
  002b:0f07  MOV word ptr ES:[BX + 0x58],AX
  002b:0f0b  MOV CX,word ptr ES:[BX + 0xaf]
  002b:0f10  MOV word ptr ES:[BX + 0x56],CX
  002b:0f14  LEA SI,[BX + 0x5f]
  002b:0f17  PUSH ES
  002b:0f18  LES DI,[BP + 0x4]
  002b:0f1b  LEA DI,[DI + 0x6]
  002b:0f1e  PUSH DS
  002b:0f1f  MOV DS,word ptr [BP + -0x1c]
  002b:0f22  CLD
  002b:0f23  MOVSB.REP ES:DI,SI
  002b:0f25  POP DS
  002b:0f26  POP CX
  002b:0f27  LES AX,[BP + -0xc]
  002b:0f2a  PUSH ES
  002b:0f2b  LES BX,[BP + 0x4]
  002b:0f2e  MOV word ptr ES:[BX + 0xbe],AX
  002b:0f33  POP DX
  002b:0f34  MOV word ptr ES:[BX + 0xc0],DX
  002b:0f39  PUSH ES
  002b:0f3a  LES AX,[BP + -0x10]
  002b:0f3d  PUSH ES
  002b:0f3e  MOV ES,word ptr [BP + -0x1c]
  002b:0f41  MOV word ptr ES:[BX + 0xc6],AX
  002b:0f46  POP DX
  002b:0f47  MOV word ptr ES:[BX + 0xc8],DX
  002b:0f4c  MOV AX,0x0
  002b:0f4f  MOV DX,AX
  002b:0f51  MOV word ptr ES:[BX + 0xc2],AX
  002b:0f56  MOV word ptr ES:[BX + 0xc4],DX
  002b:0f5b  LES DI,[BP + 0x8]
  002b:0f5e  PUSH ES
  002b:0f5f  PUSH DI
  002b:0f60  MOV ES,word ptr [BP + -0x1c]
  002b:0f63  PUSH ES
  002b:0f64  PUSH BX
  002b:0f65  MOV AX,0x7fff
  002b:0f68  PUSH AX
  002b:0f69  LEA AX,[BP + -0x12]
  002b:0f6c  PUSH SS
  002b:0f6d  PUSH AX
  002b:0f6e  CALL 0x002b:056e
  002b:0f71  MOV word ptr [BP + -0x18],AX
  002b:0f74  MOV CX,word ptr [BP + -0x12]
  002b:0f77  LES BX,[BP + 0x4]
  002b:0f7a  MOV word ptr ES:[BX + 0xb3],CX
  002b:0f7f  CMP AX,-0x1
  002b:0f82  POP CX
  002b:0f83  JG 0x002b:0f8a
  002b:0f85  CMP AX,0xfd9c
  002b:0f88  JNZ 0x002b:0fa0
  002b:0f8a  LES BX,[BP + 0x8]
  002b:0f8d  PUSH ES
  002b:0f8e  PUSH BX
  002b:0f8f  LES BX,[BP + 0x4]
  002b:0f92  PUSH ES
  002b:0f93  PUSH BX
  002b:0f94  PUSH word ptr [BP + -0x12]
  002b:0f97  PUSH word ptr [BP + -0x18]
  002b:0f9a  CALL 0x002b:0ae2
  002b:0f9d  MOV word ptr [BP + -0x18],AX
  002b:0fa0  MOV SP,BP
  002b:0fa2  POP BP
  002b:0fa3  RET 0x8

FUN_002b_0fa6:
  002b:0fa6  PUSH BP
  002b:0fa7  MOV BP,SP
  002b:0fa9  SUB SP,0x12
  002b:0fac  LES BX,[BP + 0x8]
  002b:0faf  LES BX,ES:[BX + 0x24]
  002b:0fb3  MOV word ptr [BP + -0x10],BX
  002b:0fb6  MOV word ptr [BP + -0xe],ES
  002b:0fb9  CMP word ptr ES:[BX + 0x2],0x0
  002b:0fbe  JNZ 0x002b:0fc3
  002b:0fc0  JMP 0x002b:105c
  002b:0fc3  PUSH ES
  002b:0fc4  PUSH BX
  002b:0fc5  CALLF 0x0184:0002
  002b:0fca  LES BX,[BP + -0x10]
  002b:0fcd  MOV SI,word ptr ES:[BX + 0x6]
  002b:0fd1  CMP byte ptr ES:[BX + SI + 0x8],0x42
  002b:0fd6  JNZ 0x002b:0fde
  002b:0fd8  MOV byte ptr [BP + -0x11],0xff
  002b:0fdc  JMP 0x002b:0ff3
  002b:0fde  LES BX,[BP + -0x10]
  002b:0fe1  MOV SI,word ptr ES:[BX + 0x6]
  002b:0fe5  CMP byte ptr ES:[BX + SI + 0x8],0x4c
  002b:0fea  JZ 0x002b:0fef
  002b:0fec  JMP 0x002b:110e
  002b:0fef  MOV byte ptr [BP + -0x11],0x0
  002b:0ff3  LES BX,[BP + 0x4]
  002b:0ff6  MOV AL,byte ptr ES:[BX + 0xd0]
  002b:0ffb  CMP AL,byte ptr [BP + -0x11]
  002b:0ffe  JNZ 0x002b:1003
  002b:1000  JMP 0x002b:110e
  002b:1003  LES BX,[BP + 0x8]
  002b:1006  PUSH ES
  002b:1007  PUSH BX
  002b:1008  LES AX,[BP + 0x4]
  002b:100b  PUSH ES
  002b:100c  PUSH AX
  002b:100d  MOV BX,AX
  002b:100f  LES DI,ES:[BX + 0xc2]
  002b:1014  PUSH ES
  002b:1015  PUSH DI
  002b:1016  MOV AX,0x0
  002b:1019  PUSH AX
  002b:101a  PUSH AX
  002b:101b  CALL 0x002b:0088
  002b:101e  MOV word ptr [BP + -0xa],AX
  002b:1021  CMP AX,-0x1
  002b:1024  JLE 0x002b:1073
  002b:1026  MOV AL,byte ptr [BP + -0x11]
  002b:1029  LES BX,[BP + 0x4]
  002b:102c  MOV byte ptr ES:[BX + 0xd0],AL
  002b:1031  LES BX,[BP + 0x8]
  002b:1034  PUSH ES
  002b:1035  PUSH BX
  002b:1036  LES AX,[BP + 0x4]
  002b:1039  PUSH ES
  002b:103a  PUSH AX
  002b:103b  MOV BX,AX
  002b:103d  LES DI,ES:[BX + 0xc2]
  002b:1042  PUSH ES
  002b:1043  PUSH DI
  002b:1044  MOV AX,0x6000
  002b:1047  PUSH AX
  002b:1048  MOV AX,0xfffe
  002b:104b  PUSH AX
  002b:104c  CALL 0x002b:0088
  002b:104f  MOV word ptr [BP + -0xa],AX
  002b:1052  CMP AX,-0x1
  002b:1055  JLE 0x002b:105a
  002b:1057  JMP 0x002b:110e
  002b:105a  JMP 0x002b:1073
  002b:105c  LES BX,[BP + 0x4]
  002b:105f  CMP byte ptr ES:[BX],0x0
  002b:1063  JZ 0x002b:1070
  002b:1065  LES BX,[BP + 0x4]
  002b:1068  CMP word ptr ES:[BX + 0xb3],0x0
  002b:106e  JNZ 0x002b:1076
  002b:1070  MOV AX,0xfe6f
  002b:1073  JMP 0x002b:11d4
  002b:1076  LES BX,[BP + 0x4]
  002b:1079  LES AX,ES:[BX + 0xc2]
  002b:107e  MOV word ptr [BP + -0x4],AX
  002b:1081  MOV word ptr [BP + -0x2],ES
  002b:1084  LES BX,[BP + 0x4]
  002b:1087  LES AX,ES:[BX + 0xca]
  002b:108c  MOV word ptr [BP + -0x8],AX
  002b:108f  MOV word ptr [BP + -0x6],ES
  002b:1092  LES BX,[BP + 0x8]
  002b:1095  PUSH ES
  002b:1096  PUSH BX
  002b:1097  LES BX,[BP + 0x4]
  002b:109a  PUSH ES
  002b:109b  PUSH BX
  002b:109c  LEA AX,[BP + -0x4]
  002b:109f  PUSH SS
  002b:10a0  PUSH AX
  002b:10a1  LEA AX,[BP + -0x8]
  002b:10a4  PUSH SS
  002b:10a5  PUSH AX
  002b:10a6  CALL 0x002b:0413
  002b:10a9  MOV word ptr [BP + -0xa],AX
  002b:10ac  CMP AX,-0x1
  002b:10af  JLE 0x002b:1073
  002b:10b1  CMP word ptr [BP + -0xa],0x0
  002b:10b5  JNZ 0x002b:10da
  002b:10b7  LES BX,[BP + 0x4]
  002b:10ba  LES AX,ES:[BX + 0xbe]
  002b:10bf  MOV word ptr [BP + -0x4],AX
  002b:10c2  MOV word ptr [BP + -0x2],ES
  002b:10c5  LES BX,[BP + 0x4]
  002b:10c8  LES AX,ES:[BX + 0xc6]
  002b:10cd  MOV word ptr [BP + -0x8],AX
  002b:10d0  MOV word ptr [BP + -0x6],ES
  002b:10d3  MOV word ptr [BP + -0xc],0x1
  002b:10d8  JMP 0x002b:10e6
  002b:10da  LES BX,[BP + 0x4]
  002b:10dd  MOV AX,word ptr ES:[BX + 0xce]
  002b:10e2  INC AX
  002b:10e3  MOV word ptr [BP + -0xc],AX
  002b:10e6  LES BX,[BP + 0x4]
  002b:10e9  LES AX,ES:[BX + 0xc2]
  002b:10ee  MOV SI,ES
  002b:10f0  CMP SI,word ptr [BP + -0x2]
  002b:10f3  JNZ 0x002b:10f8
  002b:10f5  CMP AX,word ptr [BP + -0x4]
  002b:10f8  JNZ 0x002b:1114
  002b:10fa  LES BX,[BP + 0x4]
  002b:10fd  LES AX,ES:[BX + 0xca]
  002b:1102  MOV SI,ES
  002b:1104  CMP SI,word ptr [BP + -0x6]
  002b:1107  JNZ 0x002b:110c
  002b:1109  CMP AX,word ptr [BP + -0x8]
  002b:110c  JNZ 0x002b:1114
  002b:110e  MOV AX,0x2
  002b:1111  JMP 0x002b:11d4
  002b:1114  LES BX,[BP + 0x8]
  002b:1117  PUSH ES
  002b:1118  PUSH BX
  002b:1119  LES AX,[BP + 0x4]
  002b:111c  PUSH ES
  002b:111d  PUSH AX
  002b:111e  MOV BX,AX
  002b:1120  LES DI,ES:[BX + 0xc2]
  002b:1125  PUSH ES
  002b:1126  PUSH DI
  002b:1127  MOV AX,0x0
  002b:112a  PUSH AX
  002b:112b  PUSH AX
  002b:112c  CALL 0x002b:0088
  002b:112f  MOV word ptr [BP + -0xa],AX
  002b:1132  CMP AX,-0x1
  002b:1135  JLE 0x002b:1111
  002b:1137  LES BX,[BP + 0x8]
  002b:113a  PUSH ES
  002b:113b  PUSH BX
  002b:113c  LES BX,[BP + 0x4]
  002b:113f  LES BX,ES:[BX + 0xc2]
  002b:1144  PUSH ES
  002b:1145  PUSH BX
  002b:1146  MOV AX,0x4000
  002b:1149  PUSH AX
  002b:114a  MOV AX,0xfffe
  002b:114d  PUSH AX
  002b:114e  CALLF 0x0102:0002
  002b:1153  MOV word ptr [BP + -0xa],AX
  002b:1156  CMP AX,-0x1
  002b:1159  JLE 0x002b:11d4
  002b:115b  LES BX,[BP + 0x8]
  002b:115e  PUSH ES
  002b:115f  PUSH BX
  002b:1160  LES BX,[BP + 0x4]
  002b:1163  PUSH ES
  002b:1164  PUSH BX
  002b:1165  LES BX,[BP + -0x4]
  002b:1168  PUSH ES
  002b:1169  PUSH BX
  002b:116a  MOV AX,0x6000
  002b:116d  PUSH AX
  002b:116e  MOV AX,0xfffe
  002b:1171  PUSH AX
  002b:1172  CALL 0x002b:0088
  002b:1175  MOV word ptr [BP + -0xa],AX
  002b:1178  CMP AX,-0x1
  002b:117b  JLE 0x002b:11d4
  002b:117d  LES BX,[BP + 0x4]
  002b:1180  MOV AX,word ptr [BP + -0xc]
  002b:1183  CMP word ptr ES:[BX + 0xb3],AX
  002b:1188  JGE 0x002b:118f
  002b:118a  MOV word ptr ES:[BX + 0xb3],AX
  002b:118f  MOV AX,word ptr [BP + -0xc]
  002b:1192  LES BX,[BP + 0x4]
  002b:1195  MOV word ptr ES:[BX + 0xce],AX
  002b:119a  LES BX,[BP + 0x8]
  002b:119d  PUSH ES
  002b:119e  PUSH BX
  002b:119f  LES BX,[BP + 0x4]
  002b:11a2  PUSH ES
  002b:11a3  PUSH BX
  002b:11a4  LES BX,[BP + -0x4]
  002b:11a7  PUSH ES
  002b:11a8  PUSH BX
  002b:11a9  CALL 0x002b:0297
  002b:11ac  MOV word ptr [BP + -0xa],AX
  002b:11af  LES CX,[BP + -0x4]
  002b:11b2  PUSH ES
  002b:11b3  LES BX,[BP + 0x4]
  002b:11b6  MOV word ptr ES:[BX + 0xc2],CX
  002b:11bb  POP DX
  002b:11bc  MOV word ptr ES:[BX + 0xc4],DX
  002b:11c1  PUSH ES
  002b:11c2  LES CX,[BP + -0x8]
  002b:11c5  PUSH ES
  002b:11c6  MOV ES,word ptr [BP + -0x14]
  002b:11c9  MOV word ptr ES:[BX + 0xca],CX
  002b:11ce  POP DX
  002b:11cf  MOV word ptr ES:[BX + 0xcc],DX
  002b:11d4  MOV SP,BP
  002b:11d6  POP BP
  002b:11d7  RET 0x8

FUN_002b_11da:
  002b:11da  PUSH BP
  002b:11db  MOV BP,SP
  002b:11dd  LES BX,[BP + 0x4]
  002b:11e0  CMP byte ptr ES:[BX],0x0
  002b:11e4  JNZ 0x002b:11eb
  002b:11e6  MOV AX,0x2
  002b:11e9  JMP 0x002b:11f8
  002b:11eb  LES BX,[BP + 0x8]
  002b:11ee  PUSH ES
  002b:11ef  PUSH BX
  002b:11f0  LES BX,[BP + 0x4]
  002b:11f3  PUSH ES
  002b:11f4  PUSH BX
  002b:11f5  CALL 0x002b:079e
  002b:11f8  POP BP
  002b:11f9  RET 0x8

FUN_002b_11fc:
  002b:11fc  PUSH BP
  002b:11fd  MOV BP,SP
  002b:11ff  SUB SP,0xa
  002b:1202  LES BX,[BP + 0x4]
  002b:1205  CMP byte ptr ES:[BX],0x0
  002b:1209  JNZ 0x002b:1210
  002b:120b  MOV AX,0x2
  002b:120e  JMP 0x002b:1249
  002b:1210  LES BX,[BP + 0x8]
  002b:1213  PUSH ES
  002b:1214  PUSH BX
  002b:1215  LES BX,[BP + 0x4]
  002b:1218  PUSH ES
  002b:1219  PUSH BX
  002b:121a  CALL 0x002b:079e
  002b:121d  MOV word ptr [BP + -0xa],AX
  002b:1220  LES BX,[BP + 0x4]
  002b:1223  LEA BX,[BX + 0xb6]
  002b:1227  MOV word ptr [BP + -0x4],BX
  002b:122a  MOV word ptr [BP + -0x2],ES
  002b:122d  MOV AX,word ptr ES:[BX]
  002b:1230  MOV word ptr [BP + -0x6],AX
  002b:1233  MOV CX,word ptr ES:[BX + 0x2]
  002b:1237  MOV word ptr [BP + -0x8],CX
  002b:123a  LES BX,[BP + 0x8]
  002b:123d  PUSH ES
  002b:123e  PUSH BX
  002b:123f  PUSH AX
  002b:1240  PUSH CX
  002b:1241  CALLF 0x0085:0a22
  002b:1246  MOV word ptr [BP + -0xa],AX
  002b:1249  MOV SP,BP
  002b:124b  POP BP
  002b:124c  RET 0x8

DEFINC_11_MAY_84_124f:
  002b:124f  PUSH DS
  002b:1250  MOV DS,word ptr CS:[0x0]
  002b:1255  PUSH BP
  002b:1256  MOV BP,SP
  002b:1258  SUB SP,0xd4
  002b:125c  MOV AX,0x0
  002b:125f  MOV DX,AX
  002b:1261  MOV word ptr [BP + -0x15],AX
  002b:1264  MOV word ptr [BP + -0x13],DX
  002b:1267  MOV word ptr [BP + -0x11],AX
  002b:126a  MOV word ptr [BP + -0xf],DX
  002b:126d  MOV byte ptr [BP + -0x1e],0xff
  002b:1271  MOV AL,0x0
  002b:1273  MOV byte ptr [BP + 0xff2d],AL
  002b:1277  MOV AH,0x0
  002b:1279  MOV word ptr [BP + -0x20],AX
  002b:127c  MOV byte ptr [BP + -0x3],AL
  002b:127f  MOV byte ptr [BP + 0xff2e],AL
  002b:1283  MOV word ptr [BP + 0xff2f],AX
  002b:1287  MOV word ptr [BP + 0xff31],AX
  002b:128b  MOV word ptr [BP + -0x7b],AX
  002b:128e  MOV word ptr [BP + -0x7d],AX
  002b:1291  LES BX,[BP + 0x8]
  002b:1294  PUSH ES
  002b:1295  PUSH BX
  002b:1296  LEA AX,[BP + -0x1d]
  002b:1299  PUSH SS
  002b:129a  PUSH AX
  002b:129b  LEA AX,[BP + 0xff2c]
  002b:129f  PUSH SS
  002b:12a0  PUSH AX
  002b:12a1  CALL 0x002b:0211
  002b:12a4  MOV word ptr [BP + -0x2],AX
  002b:12a7  CMP AX,-0x1
  002b:12aa  JG 0x002b:1328
  002b:12ac  JMP 0x002b:1303
  002b:12c2  LES BX,[BP + 0x8]
  002b:12c5  PUSH ES
  002b:12c6  PUSH BX
  002b:12c7  LEA AX,[BP + 0xff2d]
  002b:12cb  PUSH SS
  002b:12cc  PUSH AX
  002b:12cd  CALL 0x002b:0d6e
  002b:12d0  JMP 0x002b:131f
  002b:12d2  LES BX,[BP + 0x8]
  002b:12d5  PUSH ES
  002b:12d6  PUSH BX
  002b:12d7  LEA AX,[BP + 0xff2d]
  002b:12db  PUSH SS
  002b:12dc  PUSH AX
  002b:12dd  CALL 0x002b:0b47
  002b:12e0  JMP 0x002b:131f
  002b:12e2  LES BX,[BP + 0x8]
  002b:12e5  PUSH ES
  002b:12e6  PUSH BX
  002b:12e7  LEA AX,[BP + 0xff2d]
  002b:12eb  PUSH SS
  002b:12ec  PUSH AX
  002b:12ed  CALL 0x002b:11da
  002b:12f0  JMP 0x002b:1300
  002b:12f2  LES BX,[BP + 0x8]
  002b:12f5  PUSH ES
  002b:12f6  PUSH BX
  002b:12f7  LEA AX,[BP + 0xff2d]
  002b:12fb  PUSH SS
  002b:12fc  PUSH AX
  002b:12fd  CALL 0x002b:11fc
  002b:1300  MOV word ptr [BP + -0x2],AX
  002b:1303  MOV SP,BP
  002b:1305  POP BP
  002b:1306  POP DS
  002b:1307  RETF 0x4
  002b:130a  CALLF 0x01fa:0000
  002b:130f  JMP 0x002b:1322
  002b:1311  LES BX,[BP + 0x8]
  002b:1314  PUSH ES
  002b:1315  PUSH BX
  002b:1316  LEA AX,[BP + 0xff2d]
  002b:131a  PUSH SS
  002b:131b  PUSH AX
  002b:131c  CALL 0x002b:0fa6
  002b:131f  MOV word ptr [BP + -0x2],AX
  002b:1322  MOV AX,word ptr [BP + -0x2]
  002b:1325  CMP AX,-0x1
  002b:1328  JG 0x002b:1335
  002b:132a  LES BX,[BP + 0x8]
  002b:132d  PUSH ES
  002b:132e  PUSH BX
  002b:132f  PUSH AX
  002b:1330  CALLF 0x0182:0002
  002b:1335  CALLF 0x01f2:002d
  002b:133a  MOV word ptr [BP + -0x2],AX
  002b:133d  MOV word ptr [BP + -0x2],0x2
  002b:1342  LES BX,[BP + 0x8]
  002b:1345  PUSH ES
  002b:1346  PUSH BX
  002b:1347  CALLF 0x004b:0a1c
  002b:134c  MOV AH,0x0
  002b:134e  SHL AX,0x1
  002b:1350  MOV BX,AX
  002b:1352  JMP word ptr CS:[BX + 0x12ae]
