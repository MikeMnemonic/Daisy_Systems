
FUN_008b_0002:
  008b:0002  PUSH BP
  008b:0003  MOV BP,SP
  008b:0005  SUB SP,0xa
  008b:0008  LES BX,[BP + 0x8]
  008b:000b  LES AX,ES:[BX]
  008b:000e  MOV word ptr [BP + -0x4],AX
  008b:0011  MOV word ptr [BP + -0x2],ES
  008b:0014  MOV AL,0x0
  008b:0016  MOV byte ptr [BP + -0x9],AL
  008b:0019  MOV byte ptr [BP + -0xa],0xff
  008b:001d  MOV AH,0x0
  008b:001f  MOV word ptr [BP + -0x6],AX
  008b:0022  MOV AL,0xff
  008b:0024  CMP byte ptr [BP + -0xa],AL
  008b:0027  JZ 0x008b:002c
  008b:0029  JMP 0x008b:00b3
  008b:002c  LES BX,[BP + 0x4]
  008b:002f  MOV CX,word ptr ES:[BX]
  008b:0032  MOV DX,word ptr [BP + -0x6]
  008b:0035  CMP CX,DX
  008b:0037  JBE 0x008b:00b3
  008b:0039  CMP byte ptr [BP + -0x9],0x0
  008b:003d  JNZ 0x008b:007c
  008b:003f  MOV SI,DX
  008b:0041  LES BX,[BP + -0x4]
  008b:0044  CMP byte ptr ES:[BX + SI],0x2f
  008b:0048  JNZ 0x008b:0062
  008b:004a  CMP byte ptr ES:[BX + SI + 0x1],0x2a
  008b:004f  JNZ 0x008b:0062
  008b:0051  SUB CX,DX
  008b:0053  MOV DX,0x2
  008b:0056  CMP CX,DX
  008b:0058  JC 0x008b:0062
  008b:005a  ADD word ptr [BP + -0x6],DX
  008b:005d  MOV byte ptr [BP + -0x9],AL
  008b:0060  JMP 0x008b:007c
  008b:0062  LES BX,[BP + -0x4]
  008b:0065  MOV SI,word ptr [BP + -0x6]
  008b:0068  MOV AL,byte ptr ES:[BX + SI]
  008b:006b  CMP AL,0x20
  008b:006d  JZ 0x008b:0079
  008b:006f  CMP AL,0xd
  008b:0071  JZ 0x008b:0079
  008b:0073  MOV byte ptr [BP + -0xa],0x0
  008b:0077  JMP 0x008b:007c
  008b:0079  INC word ptr [BP + -0x6]
  008b:007c  CMP byte ptr [BP + -0x9],0xff
  008b:0080  JNZ 0x008b:0022
  008b:0082  LES BX,[BP + -0x4]
  008b:0085  MOV SI,word ptr [BP + -0x6]
  008b:0088  CMP byte ptr ES:[BX + SI],0x2a
  008b:008c  JNZ 0x008b:00ad
  008b:008e  CMP byte ptr ES:[BX + SI + 0x1],0x2f
  008b:0093  JNZ 0x008b:00ad
  008b:0095  LES BX,[BP + 0x4]
  008b:0098  MOV AX,word ptr ES:[BX]
  008b:009b  SUB AX,SI
  008b:009d  MOV CX,0x2
  008b:00a0  CMP AX,CX
  008b:00a2  JC 0x008b:00ad
  008b:00a4  ADD word ptr [BP + -0x6],CX
  008b:00a7  MOV byte ptr [BP + -0x9],0x0
  008b:00ab  JMP 0x008b:00b0
  008b:00ad  INC word ptr [BP + -0x6]
  008b:00b0  JMP 0x008b:0022
  008b:00b3  CMP byte ptr [BP + -0x9],0xff
  008b:00b7  JNZ 0x008b:00be
  008b:00b9  MOV AX,0xfd8f
  008b:00bc  JMP 0x008b:00dd
  008b:00be  LES BX,[BP + 0x8]
  008b:00c1  MOV AX,word ptr ES:[BX]
  008b:00c4  MOV CX,word ptr [BP + -0x6]
  008b:00c7  ADD AX,CX
  008b:00c9  MOV DX,word ptr ES:[BX + 0x2]
  008b:00cd  MOV word ptr ES:[BX],AX
  008b:00d0  MOV word ptr ES:[BX + 0x2],DX
  008b:00d4  LES BX,[BP + 0x4]
  008b:00d7  SUB word ptr ES:[BX],CX
  008b:00da  MOV AX,0x2
  008b:00dd  MOV SP,BP
  008b:00df  POP BP
  008b:00e0  RET 0x8

FUN_008b_00e3:
  008b:00e3  PUSH BP
  008b:00e4  MOV BP,SP
  008b:00e6  PUSH CX
  008b:00e7  PUSH CX
  008b:00e8  LES BX,[BP + 0x4]
  008b:00eb  MOV word ptr ES:[BX],0x0
  008b:00f0  LES BX,[BP + 0xa]
  008b:00f3  CMP byte ptr ES:[BX],0x24
  008b:00f7  JNZ 0x008b:012f
  008b:00f9  LES BX,[BP + 0xa]
  008b:00fc  LEA DI,[BX + 0x1]
  008b:00ff  MOV AL,0x24
  008b:0101  MOV CX,word ptr [BP + 0x8]
  008b:0104  CLD
  008b:0105  MOV DX,CX
  008b:0107  JCXZ 0x008b:010f
  008b:0109  SCASB.REPNE ES:DI
  008b:010b  JNZ 0x008b:0105
  008b:010d  SUB DX,CX
  008b:010f  DEC DX
  008b:0110  MOV word ptr [BP + -0x2],DX
  008b:0113  CMP DX,-0x1
  008b:0116  JZ 0x008b:012f
  008b:0118  CMP word ptr [BP + -0x2],0x0
  008b:011c  JNZ 0x008b:0134
  008b:011e  LES BX,[BP + 0xa]
  008b:0121  CMP byte ptr ES:[BX + 0x2],0x24
  008b:0126  JNZ 0x008b:012f
  008b:0128  MOV word ptr [BP + -0x2],0x1
  008b:012d  JMP 0x008b:0134
  008b:012f  MOV AX,0xfd8f
  008b:0132  JMP 0x008b:0144
  008b:0134  MOV AX,word ptr [BP + -0x2]
  008b:0137  MOV CX,0x2
  008b:013a  ADD AX,CX
  008b:013c  LES BX,[BP + 0x4]
  008b:013f  MOV word ptr ES:[BX],AX
  008b:0142  MOV AX,CX
  008b:0144  MOV SP,BP
  008b:0146  POP BP
  008b:0147  RET 0xa

FUN_008b_014a:
  008b:014a  PUSH BP
  008b:014b  MOV BP,SP
  008b:014d  SUB SP,0x6
  008b:0150  LES BX,[BP + 0xa]
  008b:0153  CMP byte ptr ES:[BX],0x27
  008b:0157  JNZ 0x008b:01b7
  008b:0159  MOV AX,0x0
  008b:015c  LES BX,[BP + 0x4]
  008b:015f  MOV word ptr ES:[BX],AX
  008b:0162  MOV byte ptr [BP + -0x5],AL
  008b:0165  MOV word ptr [BP + -0x2],0x1
  008b:016a  MOV CX,word ptr [BP + 0x8]
  008b:016d  MOV AX,word ptr [BP + -0x2]
  008b:0170  CMP CX,AX
  008b:0172  JBE 0x008b:01b1
  008b:0174  CMP byte ptr [BP + -0x5],0x0
  008b:0178  JNZ 0x008b:01b1
  008b:017a  MOV SI,AX
  008b:017c  LES BX,[BP + 0xa]
  008b:017f  MOV AL,0x27
  008b:0181  CMP byte ptr ES:[BX + SI],AL
  008b:0184  JNZ 0x008b:019a
  008b:0186  CMP byte ptr ES:[BX + SI + 0x1],AL
  008b:018a  JNZ 0x008b:019a
  008b:018c  SUB CX,SI
  008b:018e  MOV AX,0x2
  008b:0191  CMP CX,AX
  008b:0193  JC 0x008b:019a
  008b:0195  ADD word ptr [BP + -0x2],AX
  008b:0198  JMP 0x008b:016a
  008b:019a  LES BX,[BP + 0xa]
  008b:019d  MOV SI,word ptr [BP + -0x2]
  008b:01a0  CMP byte ptr ES:[BX + SI],0x27
  008b:01a4  JNZ 0x008b:01ac
  008b:01a6  MOV byte ptr [BP + -0x5],0xff
  008b:01aa  JMP 0x008b:016a
  008b:01ac  INC word ptr [BP + -0x2]
  008b:01af  JMP 0x008b:016a
  008b:01b1  CMP byte ptr [BP + -0x5],0x0
  008b:01b5  JNZ 0x008b:01bc
  008b:01b7  MOV AX,0xfd8f
  008b:01ba  JMP 0x008b:01c9
  008b:01bc  MOV AX,word ptr [BP + -0x2]
  008b:01bf  INC AX
  008b:01c0  LES BX,[BP + 0x4]
  008b:01c3  MOV word ptr ES:[BX],AX
  008b:01c6  MOV AX,0x2
  008b:01c9  MOV SP,BP
  008b:01cb  POP BP
  008b:01cc  RET 0xa

FUN_008b_01cf:
  008b:01cf  PUSH BP
  008b:01d0  MOV BP,SP
  008b:01d2  SUB SP,0x6
  008b:01d5  LES BX,[BP + 0xa]
  008b:01d8  CMP byte ptr ES:[BX],0x24
  008b:01dc  JNZ 0x008b:01eb
  008b:01de  MOV SI,word ptr [BP + 0x8]
  008b:01e1  DEC SI
  008b:01e2  LES BX,[BP + 0xa]
  008b:01e5  CMP byte ptr ES:[BX + SI],0x24
  008b:01e9  JZ 0x008b:01f0
  008b:01eb  MOV AX,0xfd8e
  008b:01ee  JMP 0x008b:0231
  008b:01f0  MOV word ptr [0xc],0xffff
  008b:01f6  MOV AX,0x0
  008b:01f9  PUSH DS
  008b:01fa  PUSH AX
  008b:01fb  LES BX,[BP + 0xa]
  008b:01fe  LEA AX,[BX + 0x1]
  008b:0201  PUSH ES
  008b:0202  PUSH AX
  008b:0203  MOV AX,word ptr [BP + 0x8]
  008b:0206  SUB AX,0x2
  008b:0209  PUSH AX
  008b:020a  MOV AX,0xf
  008b:020d  PUSH AX
  008b:020e  LEA AX,[BP + -0x4]
  008b:0211  PUSH SS
  008b:0212  PUSH AX
  008b:0213  CALLF 0x01f9:007e
  008b:0218  MOV word ptr [BP + -0x6],AX
  008b:021b  CMP AX,0x2
  008b:021e  JZ 0x008b:0225
  008b:0220  MOV AX,0xfd8d
  008b:0223  JMP 0x008b:0231
  008b:0225  MOV AX,[0xc]
  008b:0228  LES BX,[BP + 0x4]
  008b:022b  MOV word ptr ES:[BX],AX
  008b:022e  MOV AX,0x2
  008b:0231  MOV SP,BP
  008b:0233  POP BP
  008b:0234  RET 0xa

FUN_008b_0237:
  008b:0237  PUSH BP
  008b:0238  MOV BP,SP
  008b:023a  SUB SP,0x6
  008b:023d  LES BX,[BP + 0x10]
  008b:0240  CMP byte ptr ES:[BX],0x27
  008b:0244  JNZ 0x008b:0253
  008b:0246  MOV SI,word ptr [BP + 0xe]
  008b:0249  DEC SI
  008b:024a  LES BX,[BP + 0x10]
  008b:024d  CMP byte ptr ES:[BX + SI],0x27
  008b:0251  JZ 0x008b:0258
  008b:0253  MOV AX,0xfd8e
  008b:0256  JMP 0x008b:02bc
  008b:0258  MOV word ptr [BP + -0x2],0x1
  008b:025d  MOV word ptr [BP + -0x4],0x0
  008b:0262  MOV AX,word ptr [BP + 0xe]
  008b:0265  DEC AX
  008b:0266  MOV CX,word ptr [BP + -0x2]
  008b:0269  CMP AX,CX
  008b:026b  JBE 0x008b:02a2
  008b:026d  MOV AX,word ptr [BP + -0x4]
  008b:0270  CMP word ptr [BP + 0x8],AX
  008b:0273  JBE 0x008b:02a2
  008b:0275  MOV SI,CX
  008b:0277  LES BX,[BP + 0x10]
  008b:027a  MOV DL,byte ptr ES:[BX + SI]
  008b:027d  MOV DI,AX
  008b:027f  LES BX,[BP + 0xa]
  008b:0282  MOV byte ptr ES:[BX + DI],DL
  008b:0285  MOV AL,0x27
  008b:0287  CMP DL,AL
  008b:0289  JNZ 0x008b:029a
  008b:028b  LES BX,[BP + 0x10]
  008b:028e  CMP byte ptr ES:[BX + SI + 0x1],AL
  008b:0292  JNZ 0x008b:029a
  008b:0294  ADD word ptr [BP + -0x2],0x2
  008b:0298  JMP 0x008b:029d
  008b:029a  INC word ptr [BP + -0x2]
  008b:029d  INC word ptr [BP + -0x4]
  008b:02a0  JMP 0x008b:0262
  008b:02a2  MOV AX,word ptr [BP + -0x4]
  008b:02a5  LES BX,[BP + 0x4]
  008b:02a8  MOV word ptr ES:[BX],AX
  008b:02ab  MOV AX,word ptr [BP + 0xe]
  008b:02ae  DEC AX
  008b:02af  CMP AX,word ptr [BP + -0x2]
  008b:02b2  JZ 0x008b:02b9
  008b:02b4  MOV AX,0xfd8c
  008b:02b7  JMP 0x008b:02bc
  008b:02b9  MOV AX,0x2
  008b:02bc  MOV SP,BP
  008b:02be  POP BP
  008b:02bf  RET 0x10

FUN_008b_02c2:
  008b:02c2  PUSH BP
  008b:02c3  MOV BP,SP
  008b:02c5  PUSH CX
  008b:02c6  MOV word ptr [BP + -0x2],0x2
  008b:02cb  LES BX,[BP + 0xa]
  008b:02ce  CMP word ptr ES:[BX],0x3
  008b:02d2  JBE 0x008b:02d9
  008b:02d4  MOV AX,0xfd8e
  008b:02d7  JMP 0x008b:0337
  008b:02d9  CMP word ptr [BP + 0x4],0x0
  008b:02dd  JZ 0x008b:032c
  008b:02df  LES BX,[BP + 0xa]
  008b:02e2  MOV BX,word ptr ES:[BX]
  008b:02e5  SHL BX,0x1
  008b:02e7  JMP word ptr CS:[BX + 0x2ec]
  008b:02f4  LES BX,[BP + 0x6]
  008b:02f7  CMP byte ptr ES:[BX],0x24
  008b:02fb  JNZ 0x008b:0325
  008b:02fd  JMP 0x008b:0308
  008b:02ff  LES BX,[BP + 0x6]
  008b:0302  CMP byte ptr ES:[BX],0x24
  008b:0306  JNZ 0x008b:0312
  008b:0308  LES BX,[BP + 0xa]
  008b:030b  MOV word ptr ES:[BX],0x1
  008b:0310  JMP 0x008b:0334
  008b:0312  LES BX,[BP + 0x6]
  008b:0315  CMP byte ptr ES:[BX],0x27
  008b:0319  JNZ 0x008b:0325
  008b:031b  LES BX,[BP + 0xa]
  008b:031e  MOV word ptr ES:[BX],0x2
  008b:0323  JMP 0x008b:0334
  008b:0325  MOV word ptr [BP + -0x2],0xfd8f
  008b:032a  JMP 0x008b:0334
  008b:032c  LES BX,[BP + 0xa]
  008b:032f  MOV word ptr ES:[BX],0x3
  008b:0334  MOV AX,word ptr [BP + -0x2]
  008b:0337  MOV SP,BP
  008b:0339  POP BP
  008b:033a  RET 0xa

FUN_008b_033d:
  008b:033d  PUSH BP
  008b:033e  MOV BP,SP
  008b:0340  SUB SP,0x16
  008b:0343  LES BX,[BP + 0x4]
  008b:0346  LES AX,ES:[BX + 0x1c]
  008b:034a  MOV word ptr [BP + -0x4],AX
  008b:034d  MOV word ptr [BP + -0x2],ES
  008b:0350  PUSH ES
  008b:0351  LES BX,[BP + 0x4]
  008b:0354  MOV CX,word ptr ES:[BX + 0x20]
  008b:0358  MOV word ptr [BP + -0x6],CX
  008b:035b  MOV word ptr [BP + -0xa],AX
  008b:035e  POP DX
  008b:035f  MOV word ptr [BP + -0x8],DX
  008b:0362  MOV word ptr [BP + -0xc],CX
  008b:0365  LEA AX,[BP + -0x4]
  008b:0368  PUSH SS
  008b:0369  PUSH AX
  008b:036a  LEA AX,[BP + -0x6]
  008b:036d  PUSH SS
  008b:036e  PUSH AX
  008b:036f  CALL 0x008b:0002
  008b:0372  MOV word ptr [BP + -0x16],AX
  008b:0375  CMP AX,-0x1
  008b:0378  JLE 0x008b:03f0
  008b:037a  MOV word ptr [BP + -0x14],0x0
  008b:037f  LEA AX,[BP + -0x14]
  008b:0382  PUSH SS
  008b:0383  PUSH AX
  008b:0384  LES BX,[BP + -0x4]
  008b:0387  PUSH ES
  008b:0388  PUSH BX
  008b:0389  PUSH word ptr [BP + -0x6]
  008b:038c  CALL 0x008b:02c2
  008b:038f  MOV word ptr [BP + -0x16],AX
  008b:0392  CMP AX,-0x1
  008b:0395  JLE 0x008b:03f0
  008b:0397  CMP word ptr [BP + -0x14],0x1
  008b:039b  JZ 0x008b:03a0
  008b:039d  JMP 0x008b:0497
  008b:03a0  MOV AX,word ptr [BP + -0x14]
  008b:03a3  CMP AX,0x3
  008b:03a6  JZ 0x008b:03ac
  008b:03a8  CMP word ptr [BP + -0x6],0x0
  008b:03ac  JNZ 0x008b:03b1
  008b:03ae  JMP 0x008b:04b9
  008b:03b1  SHL AX,0x1
  008b:03b3  MOV BX,AX
  008b:03b5  JMP word ptr CS:[BX + 0x3ba]
  008b:03c2  LES BX,[BP + -0x4]
  008b:03c5  PUSH ES
  008b:03c6  PUSH BX
  008b:03c7  PUSH word ptr [BP + -0x6]
  008b:03ca  LEA AX,[BP + -0xe]
  008b:03cd  PUSH SS
  008b:03ce  PUSH AX
  008b:03cf  CALL 0x008b:00e3
  008b:03d2  MOV word ptr [BP + -0x16],AX
  008b:03d5  CMP AX,-0x1
  008b:03d8  JLE 0x008b:0446
  008b:03da  LES BX,[BP + -0x4]
  008b:03dd  PUSH ES
  008b:03de  PUSH BX
  008b:03df  PUSH word ptr [BP + -0xe]
  008b:03e2  LEA AX,[BP + -0x10]
  008b:03e5  PUSH SS
  008b:03e6  PUSH AX
  008b:03e7  CALL 0x008b:01cf
  008b:03ea  MOV word ptr [BP + -0x16],AX
  008b:03ed  CMP AX,-0x1
  008b:03f0  JLE 0x008b:03d8
  008b:03f2  MOV AX,word ptr [BP + -0x10]
  008b:03f5  MOV CX,0x16
  008b:03f8  MUL CX
  008b:03fa  MOV BX,AX
  008b:03fc  MOV AX,0x0
  008b:03ff  MOV word ptr [BX + 0x2d],AX
  008b:0402  LES CX,[BP + -0xa]
  008b:0405  MOV word ptr [BX + 0x29],CX
  008b:0408  MOV word ptr [BX + 0x2b],ES
  008b:040b  MOV word ptr [BP + -0x12],AX
  008b:040e  JMP 0x008b:0458
  008b:0410  LES BX,[BP + -0x4]
  008b:0413  PUSH ES
  008b:0414  PUSH BX
  008b:0415  PUSH word ptr [BP + -0x6]
  008b:0418  LEA AX,[BP + -0xe]
  008b:041b  PUSH SS
  008b:041c  PUSH AX
  008b:041d  CALL 0x008b:014a
  008b:0420  MOV word ptr [BP + -0x16],AX
  008b:0423  CMP AX,-0x1
  008b:0426  JLE 0x008b:03d8
  008b:0428  LES BX,[BP + -0x4]
  008b:042b  PUSH ES
  008b:042c  PUSH BX
  008b:042d  PUSH word ptr [BP + -0xe]
  008b:0430  LES BX,[BP + -0xa]
  008b:0433  PUSH ES
  008b:0434  PUSH BX
  008b:0435  PUSH word ptr [BP + -0xc]
  008b:0438  LEA AX,[BP + -0x12]
  008b:043b  PUSH SS
  008b:043c  PUSH AX
  008b:043d  CALL 0x008b:0237
  008b:0440  MOV word ptr [BP + -0x16],AX
  008b:0443  CMP AX,-0x1
  008b:0446  JLE 0x008b:04bc
  008b:0448  MOV AX,word ptr [BP + -0x10]
  008b:044b  MOV CX,0x16
  008b:044e  MUL CX
  008b:0450  MOV BX,AX
  008b:0452  MOV AX,word ptr [BP + -0x12]
  008b:0455  ADD word ptr [BX + 0x2d],AX
  008b:0458  MOV CX,word ptr [BP + -0x4]
  008b:045b  MOV AX,word ptr [BP + -0xe]
  008b:045e  ADD CX,AX
  008b:0460  MOV DX,word ptr [BP + -0x2]
  008b:0463  MOV word ptr [BP + -0x4],CX
  008b:0466  MOV word ptr [BP + -0x2],DX
  008b:0469  SUB word ptr [BP + -0x6],AX
  008b:046c  MOV CX,word ptr [BP + -0xa]
  008b:046f  MOV AX,word ptr [BP + -0x12]
  008b:0472  ADD CX,AX
  008b:0474  MOV DX,word ptr [BP + -0x8]
  008b:0477  MOV word ptr [BP + -0xa],CX
  008b:047a  MOV word ptr [BP + -0x8],DX
  008b:047d  SUB word ptr [BP + -0xc],AX
  008b:0480  LEA AX,[BP + -0x4]
  008b:0483  PUSH SS
  008b:0484  PUSH AX
  008b:0485  LEA AX,[BP + -0x6]
  008b:0488  PUSH SS
  008b:0489  PUSH AX
  008b:048a  CALL 0x008b:0002
  008b:048d  MOV word ptr [BP + -0x16],AX
  008b:0490  CMP AX,-0x1
  008b:0493  JG 0x008b:049c
  008b:0495  JMP 0x008b:04bc
  008b:0497  MOV AX,0xfd8e
  008b:049a  JMP 0x008b:04bc
  008b:049c  LEA AX,[BP + -0x14]
  008b:049f  PUSH SS
  008b:04a0  PUSH AX
  008b:04a1  LES BX,[BP + -0x4]
  008b:04a4  PUSH ES
  008b:04a5  PUSH BX
  008b:04a6  PUSH word ptr [BP + -0x6]
  008b:04a9  CALL 0x008b:02c2
  008b:04ac  MOV word ptr [BP + -0x16],AX
  008b:04af  CMP AX,-0x1
  008b:04b2  JLE 0x008b:04b7
  008b:04b4  JMP 0x008b:03a0
  008b:04b7  JMP 0x008b:04bc
  008b:04b9  MOV AX,0x2
  008b:04bc  MOV SP,BP
  008b:04be  POP BP
  008b:04bf  RET 0x4

FUN_008b_04c2:
  008b:04c2  PUSH BP
  008b:04c3  MOV BP,SP
  008b:04c5  SUB SP,0x1c
  008b:04c8  MOV AX,0x0
  008b:04cb  MOV word ptr [BP + -0x6],AX
  008b:04ce  MOV word ptr [BP + -0xa],AX
  008b:04d1  MOV word ptr [BP + -0x18],AX
  008b:04d4  MOV AX,[0x8]
  008b:04d7  DEC AX
  008b:04d8  MOV CX,word ptr [BP + -0x18]
  008b:04db  CMP AX,CX
  008b:04dd  JC 0x008b:04fa
  008b:04df  MOV AX,CX
  008b:04e1  MOV CX,0x16
  008b:04e4  MUL CX
  008b:04e6  MOV BX,AX
  008b:04e8  MOV DX,word ptr [BX + 0x2d]
  008b:04eb  OR DX,DX
  008b:04ed  JZ 0x008b:04f5
  008b:04ef  ADD word ptr [BP + -0x6],DX
  008b:04f2  INC word ptr [BP + -0xa]
  008b:04f5  INC word ptr [BP + -0x18]
  008b:04f8  JNZ 0x008b:04d4
  008b:04fa  CMP word ptr [BP + -0xa],0x0
  008b:04fe  JNZ 0x008b:0505
  008b:0500  MOV AX,0xfd90
  008b:0503  JMP 0x008b:0537
  008b:0505  MOV AX,word ptr [BP + -0xa]
  008b:0508  MOV CX,0x5
  008b:050b  MUL CX
  008b:050d  ADD AX,0x2
  008b:0510  ADD AX,word ptr [BP + -0x6]
  008b:0513  MOV word ptr [BP + -0x8],AX
  008b:0516  LES BX,[BP + 0x4]
  008b:0519  LEA CX,[BX + 0x26]
  008b:051c  PUSH ES
  008b:051d  PUSH CX
  008b:051e  MOV DX,0x0
  008b:0521  PUSH DX
  008b:0522  PUSH AX
  008b:0523  MOV AX,0x0
  008b:0526  PUSH AX
  008b:0527  CALLF 0x01fa:0087
  008b:052c  MOV word ptr [BP + -0x1c],AX
  008b:052f  CMP AX,-0x1
  008b:0532  JG 0x008b:053a
  008b:0534  MOV AX,0xfe87
  008b:0537  JMP 0x008b:061e
  008b:053a  LES BX,[BP + 0x4]
  008b:053d  LES DI,ES:[BX + 0x26]
  008b:0541  MOV AL,0x0
  008b:0543  MOV CX,word ptr [BP + -0x8]
  008b:0546  CLD
  008b:0547  STOSB.REP ES:DI
  008b:0549  LES BX,[BP + 0x4]
  008b:054c  LES BX,ES:[BX + 0x26]
  008b:0550  MOV word ptr [BP + -0x12],BX
  008b:0553  MOV word ptr [BP + -0x10],ES
  008b:0556  MOV AX,word ptr [BP + -0x10]
  008b:0559  MOV CX,word ptr [BP + -0x12]
  008b:055c  ADD CX,0x2
  008b:055f  MOV DX,word ptr [BP + -0xa]
  008b:0562  PUSH CX
  008b:0563  ADD CX,DX
  008b:0565  PUSH AX
  008b:0566  MOV word ptr [BP + -0x16],CX
  008b:0569  MOV word ptr [BP + -0x14],AX
  008b:056c  MOV AX,DX
  008b:056e  MOV CX,0x3
  008b:0571  MUL CX
  008b:0573  POP DI
  008b:0574  POP CX
  008b:0575  ADD AX,CX
  008b:0577  MOV word ptr [BP + -0x4],AX
  008b:057a  MOV word ptr [BP + -0x2],DI
  008b:057d  MOV AX,word ptr [BP + -0xa]
  008b:0580  MOV word ptr ES:[BX],AX
  008b:0583  MOV AX,0x0
  008b:0586  MOV word ptr [BP + -0x1a],AX
  008b:0589  MOV word ptr [BP + -0x18],AX
  008b:058c  MOV AX,[0x8]
  008b:058f  DEC AX
  008b:0590  MOV CX,word ptr [BP + -0x18]
  008b:0593  CMP AX,CX
  008b:0595  JC 0x008b:0607
  008b:0597  MOV AX,CX
  008b:0599  MOV CX,0x16
  008b:059c  MUL CX
  008b:059e  MOV BX,AX
  008b:05a0  MOV DX,word ptr [BX + 0x2d]
  008b:05a3  OR DX,DX
  008b:05a5  JZ 0x008b:0602
  008b:05a7  MOV CL,byte ptr [BX + 0x2f]
  008b:05aa  LES BX,[BP + -0x12]
  008b:05ad  MOV SI,word ptr [BP + -0x1a]
  008b:05b0  MOV byte ptr ES:[BX + SI + 0x2],CL
  008b:05b4  SHL SI,0x1
  008b:05b6  MOV CX,word ptr [BP + -0x4]
  008b:05b9  LES BX,[BP + -0x16]
  008b:05bc  MOV word ptr ES:[BX + SI],CX
  008b:05bf  LES BX,[BP + -0x4]
  008b:05c2  MOV word ptr ES:[BX],DX
  008b:05c5  MOV CX,word ptr [BP + -0x4]
  008b:05c8  ADD CX,0x2
  008b:05cb  MOV BX,word ptr [BP + -0x2]
  008b:05ce  MOV word ptr [BP + -0x4],CX
  008b:05d1  MOV word ptr [BP + -0x2],BX
  008b:05d4  MOV SI,AX
  008b:05d6  LES SI,[SI + 0x29]
  008b:05d9  MOV DI,CX
  008b:05db  XCHG DX,CX
  008b:05dd  PUSH DS
  008b:05de  PUSH ES
  008b:05df  MOV BX,ES
  008b:05e1  POP DS
  008b:05e2  CLD
  008b:05e3  MOVSB.REP ES:DI,SI
  008b:05e5  POP DS
  008b:05e6  MOV AX,word ptr [BP + -0x18]
  008b:05e9  MOV CX,0x16
  008b:05ec  MUL CX
  008b:05ee  MOV BX,AX
  008b:05f0  MOV AX,word ptr [BP + -0x4]
  008b:05f3  ADD AX,word ptr [BX + 0x2d]
  008b:05f6  MOV CX,word ptr [BP + -0x2]
  008b:05f9  MOV word ptr [BP + -0x4],AX
  008b:05fc  MOV word ptr [BP + -0x2],CX
  008b:05ff  INC word ptr [BP + -0x1a]
  008b:0602  INC word ptr [BP + -0x18]
  008b:0605  JNZ 0x008b:058c
  008b:0607  MOV AX,word ptr [BP + -0x8]
  008b:060a  MOV [0xe],AX
  008b:060d  LES BX,[BP + 0x4]
  008b:0610  LES AX,ES:[BX + 0x26]
  008b:0614  MOV [0x10],AX
  008b:0617  MOV word ptr [0x12],ES
  008b:061b  MOV AX,0x2
  008b:061e  MOV SP,BP
  008b:0620  POP BP
  008b:0621  RET 0x4

FUN_008b_0624:
  008b:0624  PUSH BP
  008b:0625  MOV BP,SP
  008b:0627  SUB SP,0x6
  008b:062a  LES BX,[BP + 0x4]
  008b:062d  LES AX,ES:[BX]
  008b:0630  MOV word ptr [BP + -0x4],AX
  008b:0633  MOV word ptr [BP + -0x2],ES
  008b:0636  PUSH ES
  008b:0637  PUSH AX
  008b:0638  CALLF 0x01fa:0090
  008b:063d  MOV word ptr [BP + -0x6],AX
  008b:0640  CMP AX,0x2
  008b:0643  JZ 0x008b:064a
  008b:0645  MOV AX,0xfeca
  008b:0648  JMP 0x008b:065c
  008b:064a  MOV AX,0x0
  008b:064d  MOV DX,AX
  008b:064f  LES BX,[BP + 0x4]
  008b:0652  MOV word ptr ES:[BX],AX
  008b:0655  MOV word ptr ES:[BX + 0x2],DX
  008b:0659  MOV AX,0x2
  008b:065c  MOV SP,BP
  008b:065e  POP BP
  008b:065f  RET 0x4

FUN_008b_0662:
  008b:0662  PUSH BP
  008b:0663  MOV BP,SP
  008b:0665  PUSH CX
  008b:0666  PUSH CX
  008b:0667  CMP word ptr [0x14],0x0
  008b:066c  JZ 0x008b:069f
  008b:066e  MOV word ptr [0x14],0x0
  008b:0674  LES AX,[0x16]
  008b:0678  MOV DI,ES
  008b:067a  OR DI,AX
  008b:067c  JZ 0x008b:069f
  008b:067e  PUSH ES
  008b:067f  PUSH AX
  008b:0680  CALLF 0x01fa:0090
  008b:0685  MOV word ptr [BP + -0x4],AX
  008b:0688  MOV CX,0x0
  008b:068b  MOV DX,CX
  008b:068d  MOV word ptr [0x16],CX
  008b:0691  MOV word ptr [0x18],DX
  008b:0695  CMP AX,0x2
  008b:0698  JZ 0x008b:069f
  008b:069a  MOV AX,0xfeca
  008b:069d  JMP 0x008b:06e6
  008b:069f  LES AX,[0x10]
  008b:06a3  MOV [0x16],AX
  008b:06a6  MOV word ptr [0x18],ES
  008b:06aa  MOV AX,[0xe]
  008b:06ad  MOV [0x14],AX
  008b:06b0  MOV AX,0x0
  008b:06b3  MOV DX,AX
  008b:06b5  MOV [0x10],AX
  008b:06b8  MOV word ptr [0x12],DX
  008b:06bc  MOV AX,0x0
  008b:06bf  MOV [0xe],AX
  008b:06c2  MOV word ptr [BP + -0x2],AX
  008b:06c5  MOV AX,[0x8]
  008b:06c8  DEC AX
  008b:06c9  MOV CX,word ptr [BP + -0x2]
  008b:06cc  CMP AX,CX
  008b:06ce  JC 0x008b:06e3
  008b:06d0  MOV AX,CX
  008b:06d2  MOV CX,0x16
  008b:06d5  MUL CX
  008b:06d7  MOV BX,AX
  008b:06d9  MOV word ptr [BX + 0x2d],0x0
  008b:06de  INC word ptr [BP + -0x2]
  008b:06e1  JNZ 0x008b:06c5
  008b:06e3  MOV AX,0x2
  008b:06e6  MOV SP,BP
  008b:06e8  POP BP
  008b:06e9  RET

DESOFT_15_JUN_84_06ea:
  008b:06ea  PUSH DS
  008b:06eb  MOV DS,word ptr CS:[0x0]
  008b:06f0  PUSH BP
  008b:06f1  MOV BP,SP
  008b:06f3  SUB SP,0xa
  008b:06f6  LES BX,[BP + 0xe]
  008b:06f9  LES AX,ES:[BX + 0x2]
  008b:06fd  MOV word ptr [BP + -0x4],AX
  008b:0700  MOV word ptr [BP + -0x2],ES
  008b:0703  CALL 0x008b:0662
  008b:0706  MOV word ptr [BP + -0xa],AX
  008b:0709  CMP AX,-0x1
  008b:070c  JLE 0x008b:073a
  008b:070e  MOV AX,0x0
  008b:0711  MOV DX,AX
  008b:0713  MOV word ptr [BP + -0x8],AX
  008b:0716  MOV word ptr [BP + -0x6],DX
  008b:0719  LEA AX,[BP + -0x8]
  008b:071c  PUSH SS
  008b:071d  PUSH AX
  008b:071e  MOV AX,0x0
  008b:0721  PUSH AX
  008b:0722  MOV AX,0x2c
  008b:0725  PUSH AX
  008b:0726  MOV AX,0x0
  008b:0729  PUSH AX
  008b:072a  CALLF 0x01fa:0087
  008b:072f  MOV word ptr [BP + -0xa],AX
  008b:0732  CMP AX,0x2
  008b:0735  JZ 0x008b:073c
  008b:0737  MOV AX,0xfe87
  008b:073a  JMP 0x008b:079e
  008b:073c  MOV AL,0x0
  008b:073e  LES DI,[BP + -0x8]
  008b:0741  MOV CX,0x2c
  008b:0744  CLD
  008b:0745  STOSB.REP ES:DI
  008b:0747  LES AX,[BP + 0xa]
  008b:074a  PUSH ES
  008b:074b  LES BX,[BP + -0x8]
  008b:074e  MOV word ptr ES:[BX + 0x1c],AX
  008b:0752  POP DX
  008b:0753  MOV word ptr ES:[BX + 0x1e],DX
  008b:0757  MOV AX,word ptr [BP + 0x8]
  008b:075a  MOV word ptr ES:[BX + 0x20],AX
  008b:075e  PUSH ES
  008b:075f  PUSH BX
  008b:0760  CALL 0x008b:033d
  008b:0763  MOV word ptr [BP + -0xa],AX
  008b:0766  CMP AX,0x2
  008b:0769  JNZ 0x008b:079e
  008b:076b  LES BX,[BP + -0x8]
  008b:076e  PUSH ES
  008b:076f  PUSH BX
  008b:0770  CALL 0x008b:04c2
  008b:0773  MOV word ptr [BP + -0xa],AX
  008b:0776  CMP AX,0x2
  008b:0779  JNZ 0x008b:079e
  008b:077b  LES BX,[BP + -0x4]
  008b:077e  LES BX,ES:[BX + 0x66]
  008b:0782  PUSH ES
  008b:0783  PUSH BX
  008b:0784  LES BX,[0x10]
  008b:0788  PUSH ES
  008b:0789  PUSH BX
  008b:078a  PUSH word ptr [0xe]
  008b:078e  CALLF 0x01f4:007e
  008b:0793  LEA AX,[BP + -0x8]
  008b:0796  PUSH SS
  008b:0797  PUSH AX
  008b:0798  CALL 0x008b:0624
  008b:079b  MOV word ptr [BP + -0xa],AX
  008b:079e  MOV SP,BP
  008b:07a0  POP BP
  008b:07a1  POP DS
  008b:07a2  RETF 0xa
