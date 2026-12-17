
FUN_00ec_0002:
  00ec:0002  PUSH BP
  00ec:0003  MOV BP,SP
  00ec:0005  LES AX,[BP + 0x4]
  00ec:0008  MOV [0xe],AX
  00ec:000b  MOV word ptr [0x10],ES
  00ec:000f  MOV AX,0x0
  00ec:0012  MOV [0x12],AX
  00ec:0015  MOV [0x62],AL
  00ec:0018  MOV AL,0x1
  00ec:001a  PUSH AX
  00ec:001b  MOV AX,0xfd
  00ec:001e  PUSH DS
  00ec:001f  PUSH AX
  00ec:0020  MOV AX,0x11
  00ec:0023  PUSH AX
  00ec:0024  MOV AX,0x6
  00ec:0027  PUSH DS
  00ec:0028  PUSH AX
  00ec:0029  CALLF 0x01f0:007e
  00ec:002e  MOV [0x18],AX
  00ec:0031  CMP AX,0x2
  00ec:0034  JL 0x00ec:0049
  00ec:0036  LES BX,[0x6]
  00ec:003a  PUSH ES
  00ec:003b  PUSH BX
  00ec:003c  MOV AX,0xa
  00ec:003f  PUSH DS
  00ec:0040  PUSH AX
  00ec:0041  CALLF 0x00ea:0002
  00ec:0046  MOV [0x18],AX
  00ec:0049  CMP word ptr [0x18],0x2
  00ec:004e  JL 0x00ec:00b8
  00ec:0050  LES BX,[0xa]
  00ec:0054  PUSH ES
  00ec:0055  PUSH BX
  00ec:0056  LES BX,[0xe]
  00ec:005a  PUSH ES
  00ec:005b  PUSH BX
  00ec:005c  MOV AX,0x78
  00ec:005f  PUSH AX
  00ec:0060  MOV AX,0x12
  00ec:0063  PUSH DS
  00ec:0064  PUSH AX
  00ec:0065  CALLF 0x00ea:0ec6
  00ec:006a  MOV [0x18],AX
  00ec:006d  CMP AX,-0x1
  00ec:0070  JG 0x00ec:0083
  00ec:0072  LES BX,[0xa]
  00ec:0076  PUSH ES
  00ec:0077  PUSH BX
  00ec:0078  CALLF 0x00ea:00d6
  00ec:007d  MOV [0x18],AX
  00ec:0080  JMP 0x00ec:016d
  00ec:0083  LES BX,[0xa]
  00ec:0087  PUSH ES
  00ec:0088  PUSH BX
  00ec:0089  CALLF 0x00ea:00d6
  00ec:008e  MOV [0x18],AX
  00ec:0091  CMP word ptr [0x12],0x0
  00ec:0096  JZ 0x00ec:009c
  00ec:0098  DEC word ptr [0x12]
  00ec:009c  CMP word ptr [0x12],0x0
  00ec:00a1  JZ 0x00ec:00b8
  00ec:00a3  MOV SI,word ptr [0x12]
  00ec:00a7  DEC SI
  00ec:00a8  LES BX,[0xe]
  00ec:00ac  CMP byte ptr ES:[BX + SI],0x20
  00ec:00b0  JNZ 0x00ec:00b8
  00ec:00b2  MOV word ptr [0x12],SI
  00ec:00b6  JMP 0x00ec:00a3
  00ec:00b8  MOV word ptr [0x18],0x2
  00ec:00be  LES SI,[0xe]
  00ec:00c2  MOV DI,0x63
  00ec:00c5  MOV CX,word ptr [0x12]
  00ec:00c9  PUSH DS
  00ec:00ca  PUSH ES
  00ec:00cb  MOV ES,word ptr [BP + -0x2]
  00ec:00ce  POP DS
  00ec:00cf  CLD
  00ec:00d0  MOVSB.REP ES:DI,SI
  00ec:00d2  POP DS
  00ec:00d3  MOV BX,word ptr [0x12]
  00ec:00d7  LEA DI,[BX + 0x63]
  00ec:00da  MOV SI,0x10e
  00ec:00dd  MOV CX,0x10
  00ec:00e0  PUSH DS
  00ec:00e1  POP ES
  00ec:00e2  CLD
  00ec:00e3  MOVSB.REP ES:DI,SI
  00ec:00e5  MOV AX,[0x12]
  00ec:00e8  ADD AX,0x10
  00ec:00eb  MOV [0x14],AX
  00ec:00ee  MOV BL,0x1
  00ec:00f0  PUSH BX
  00ec:00f1  MOV CX,0x63
  00ec:00f4  PUSH DS
  00ec:00f5  PUSH CX
  00ec:00f6  PUSH AX
  00ec:00f7  MOV AX,0x6
  00ec:00fa  PUSH DS
  00ec:00fb  PUSH AX
  00ec:00fc  CALLF 0x01f0:007e
  00ec:0101  MOV [0x18],AX
  00ec:0104  CMP AX,0x2
  00ec:0107  JL 0x00ec:011c
  00ec:0109  LES BX,[0x6]
  00ec:010d  PUSH ES
  00ec:010e  PUSH BX
  00ec:010f  MOV AX,0xa
  00ec:0112  PUSH DS
  00ec:0113  PUSH AX
  00ec:0114  CALLF 0x00ea:0002
  00ec:0119  MOV [0x18],AX
  00ec:011c  CMP word ptr [0x18],-0x1
  00ec:0121  JLE 0x00ec:016d
  00ec:0123  LES BX,[BP + 0x4]
  00ec:0126  MOV SI,word ptr [0x12]
  00ec:012a  LEA AX,[BX + SI]
  00ec:012c  MOV [0x0],AX
  00ec:012f  MOV word ptr [0x2],ES
  00ec:0133  MOV word ptr [0x4],0x0
  00ec:0139  LES BX,[0xa]
  00ec:013d  PUSH ES
  00ec:013e  PUSH BX
  00ec:013f  LES BX,[0x0]
  00ec:0143  PUSH ES
  00ec:0144  PUSH BX
  00ec:0145  MOV AX,0x78
  00ec:0148  SUB AX,SI
  00ec:014a  PUSH AX
  00ec:014b  MOV AX,0x4
  00ec:014e  PUSH DS
  00ec:014f  PUSH AX
  00ec:0150  CALLF 0x00ea:0ec6
  00ec:0155  MOV [0x18],AX
  00ec:0158  LES BX,[0xa]
  00ec:015c  PUSH ES
  00ec:015d  PUSH BX
  00ec:015e  CALLF 0x00ea:00d6
  00ec:0163  MOV [0x16],AX
  00ec:0166  CMP word ptr [0x18],-0x1
  00ec:016b  JG 0x00ec:0172
  00ec:016d  MOV AX,0xfefd
  00ec:0170  JMP 0x00ec:01ee
  00ec:0172  CMP word ptr [0x4],0x0
  00ec:0177  JZ 0x00ec:017d
  00ec:0179  DEC word ptr [0x4]
  00ec:017d  CMP word ptr [0x4],0x0
  00ec:0182  JZ 0x00ec:0199
  00ec:0184  MOV SI,word ptr [0x4]
  00ec:0188  DEC SI
  00ec:0189  LES BX,[0x0]
  00ec:018d  CMP byte ptr ES:[BX + SI],0x20
  00ec:0191  JNZ 0x00ec:0199
  00ec:0193  MOV word ptr [0x4],SI
  00ec:0197  JMP 0x00ec:0184
  00ec:0199  MOV AX,[0x4]
  00ec:019c  OR AX,AX
  00ec:019e  JZ 0x00ec:01b5
  00ec:01a0  DEC AX
  00ec:01a1  MOV SI,AX
  00ec:01a3  LES BX,[0x0]
  00ec:01a7  CMP byte ptr ES:[BX + SI],0x2a
  00ec:01ab  JNZ 0x00ec:01b5
  00ec:01ad  MOV byte ptr [0x62],0xff
  00ec:01b2  MOV [0x4],AX
  00ec:01b5  MOV AX,[0x4]
  00ec:01b8  OR AX,AX
  00ec:01ba  JZ 0x00ec:01d5
  00ec:01bc  DEC AX
  00ec:01bd  MOV SI,AX
  00ec:01bf  LES BX,[0x0]
  00ec:01c3  MOV AL,0x2f
  00ec:01c5  CMP byte ptr ES:[BX + SI],AL
  00ec:01c8  JZ 0x00ec:01d5
  00ec:01ca  MOV SI,word ptr [0x4]
  00ec:01ce  MOV byte ptr ES:[BX + SI],AL
  00ec:01d1  INC word ptr [0x4]
  00ec:01d5  MOV AX,[0x4]
  00ec:01d8  ADD AX,word ptr [0x12]
  00ec:01dc  LES BX,[BP + 0x4]
  00ec:01df  MOV word ptr ES:[BX + 0x78],AX
  00ec:01e3  MOV AL,[0x62]
  00ec:01e6  MOV byte ptr ES:[BX + 0x1ae],AL
  00ec:01eb  MOV AX,0x2
  00ec:01ee  POP BP
  00ec:01ef  RET 0x4

FUN_00ec_01f2:
  00ec:01f2  PUSH BP
  00ec:01f3  MOV BP,SP
  00ec:01f5  MOV AX,0x0
  00ec:01f8  MOV DX,AX
  00ec:01fa  LES BX,[BP + 0x6]
  00ec:01fd  MOV word ptr ES:[BX + 0x1aa],AX
  00ec:0202  MOV word ptr ES:[BX + 0x1ac],DX
  00ec:0207  LES AX,ES:[BX + 0xa0]
  00ec:020c  MOV [0x1a],AX
  00ec:020f  MOV word ptr [0x1c],ES
  00ec:0213  MOV BX,AX
  00ec:0215  CMP byte ptr ES:[BX],0x7
  00ec:0219  JNZ 0x00ec:023a
  00ec:021b  LES BX,ES:[BX + 0xb]
  00ec:021f  MOV word ptr [0x1e],BX
  00ec:0223  MOV word ptr [0x20],ES
  00ec:0227  LES AX,ES:[BX + 0x2]
  00ec:022b  PUSH ES
  00ec:022c  LES BX,[BP + 0x6]
  00ec:022f  MOV word ptr ES:[BX + 0x1aa],AX
  00ec:0234  POP DX
  00ec:0235  MOV word ptr ES:[BX + 0x1ac],DX
  00ec:023a  LES BX,[BP + 0x6]
  00ec:023d  LES BX,ES:[BX + 0x1a6]
  00ec:0242  PUSH ES
  00ec:0243  PUSH BX
  00ec:0244  PUSH word ptr [BP + 0x4]
  00ec:0247  CALLF 0x01f4:0090
  00ec:024c  LES BX,[BP + 0x6]
  00ec:024f  LES BX,ES:[BX + 0x1a6]
  00ec:0254  PUSH ES
  00ec:0255  PUSH BX
  00ec:0256  MOV AX,0x1bf
  00ec:0259  PUSH AX
  00ec:025a  CALLF 0x01e2:0002
  00ec:025f  MOV word ptr [0x22],BX
  00ec:0263  MOV word ptr [0x24],ES
  00ec:0267  MOV byte ptr ES:[BX],0x95
  00ec:026b  MOV byte ptr ES:[BX + 0x1],0x81
  00ec:0270  MOV byte ptr ES:[BX + 0x2],0x1
  00ec:0275  LES BX,[BP + 0x6]
  00ec:0278  LES BX,ES:[BX + 0x1a6]
  00ec:027d  PUSH ES
  00ec:027e  PUSH BX
  00ec:027f  MOV AX,0x27
  00ec:0282  PUSH AX
  00ec:0283  CALLF 0x01e2:0002
  00ec:0288  MOV word ptr [0x22],BX
  00ec:028c  MOV word ptr [0x24],ES
  00ec:0290  MOV byte ptr ES:[BX],0xd
  00ec:0294  MOV byte ptr ES:[BX + 0x1],0x81
  00ec:0299  MOV AL,0x0
  00ec:029b  MOV byte ptr ES:[BX + 0x2],AL
  00ec:029f  MOV AH,0x0
  00ec:02a1  MOV [0x26],AX
  00ec:02a4  MOV AX,[0x26]
  00ec:02a7  CMP AX,0x5
  00ec:02aa  JG 0x00ec:02ec
  00ec:02ac  LES BX,[BP + 0x6]
  00ec:02af  LES BX,ES:[BX + 0x1a6]
  00ec:02b4  PUSH ES
  00ec:02b5  PUSH BX
  00ec:02b6  MOV BX,AX
  00ec:02b8  MOV AL,byte ptr [BX + 0x11e]
  00ec:02bc  MOV AH,0x0
  00ec:02be  MOV CX,0x3
  00ec:02c1  MUL CX
  00ec:02c3  PUSH AX
  00ec:02c4  CALLF 0x01e2:0002
  00ec:02c9  MOV word ptr [0x22],BX
  00ec:02cd  MOV word ptr [0x24],ES
  00ec:02d1  MOV SI,word ptr [0x26]
  00ec:02d5  MOV AL,byte ptr [SI + 0x11e]
  00ec:02d9  MOV byte ptr ES:[BX],AL
  00ec:02dc  MOV byte ptr ES:[BX + 0x1],0x81
  00ec:02e1  MOV byte ptr ES:[BX + 0x2],0x1
  00ec:02e6  INC word ptr [0x26]
  00ec:02ea  JMP 0x00ec:02a4
  00ec:02ec  LES BX,[BP + 0x6]
  00ec:02ef  LES BX,ES:[BX + 0x1a6]
  00ec:02f4  PUSH ES
  00ec:02f5  PUSH BX
  00ec:02f6  MOV AX,0x255
  00ec:02f9  PUSH AX
  00ec:02fa  CALLF 0x01e2:0002
  00ec:02ff  MOV word ptr [0x22],BX
  00ec:0303  MOV word ptr [0x24],ES
  00ec:0307  MOV byte ptr ES:[BX + 0x1],0x80
  00ec:030c  MOV byte ptr ES:[BX + 0x2],0x2
  00ec:0311  LES BX,[BP + 0x6]
  00ec:0314  LES BX,ES:[BX + 0x1a6]
  00ec:0319  PUSH ES
  00ec:031a  PUSH BX
  00ec:031b  MOV AX,0x26d
  00ec:031e  PUSH AX
  00ec:031f  CALLF 0x01e2:0002
  00ec:0324  MOV word ptr [0x22],BX
  00ec:0328  MOV word ptr [0x24],ES
  00ec:032c  MOV byte ptr ES:[BX + 0x1],0x80
  00ec:0331  MOV byte ptr ES:[BX + 0x2],0x2
  00ec:0336  LES BX,[0x1a]
  00ec:033a  PUSH ES
  00ec:033b  PUSH BX
  00ec:033c  LES BX,[BP + 0x6]
  00ec:033f  LES BX,ES:[BX + 0x1a6]
  00ec:0344  PUSH ES
  00ec:0345  PUSH BX
  00ec:0346  PUSH word ptr [BP + 0x4]
  00ec:0349  CALLF 0x01f4:0087
  00ec:034e  POP BP
  00ec:034f  RET 0x6

HELMAI_12_AUG_84_0352:
  00ec:0352  PUSH DS
  00ec:0353  MOV DS,word ptr CS:[0x0]
  00ec:0358  PUSH BP
  00ec:0359  MOV BP,SP
  00ec:035b  MOV AX,0x0
  00ec:035e  MOV DX,AX
  00ec:0360  LES BX,[BP + 0x1e]
  00ec:0363  MOV word ptr ES:[BX],AX
  00ec:0366  MOV word ptr ES:[BX + 0x2],DX
  00ec:036a  CMP word ptr [BP + 0xc],0x14
  00ec:036e  JBE 0x00ec:0375
  00ec:0370  MOV AX,0xfefd
  00ec:0373  JMP 0x00ec:03a0
  00ec:0375  MOV AX,0x300
  00ec:0378  MOV [0x34],AX
  00ec:037b  ADD AX,0x1cd
  00ec:037e  MOV DX,0x0
  00ec:0381  MOV [0x30],AX
  00ec:0384  MOV word ptr [0x32],DX
  00ec:0388  MOV CX,0x28
  00ec:038b  PUSH DS
  00ec:038c  PUSH CX
  00ec:038d  PUSH DX
  00ec:038e  PUSH AX
  00ec:038f  MOV AX,0x0
  00ec:0392  PUSH AX
  00ec:0393  CALLF 0x01fa:0087
  00ec:0398  CMP AX,-0x1
  00ec:039b  JG 0x00ec:03a3
  00ec:039d  MOV AX,0xfeff
  00ec:03a0  JMP 0x00ec:054e
  00ec:03a3  MOV AL,0x0
  00ec:03a5  LES DI,[0x28]
  00ec:03a9  MOV CX,0x1cd
  00ec:03ac  CLD
  00ec:03ad  STOSB.REP ES:DI
  00ec:03af  LES BX,[0x28]
  00ec:03b3  PUSH ES
  00ec:03b4  PUSH BX
  00ec:03b5  MOV AX,0x1cd
  00ec:03b8  PUSH AX
  00ec:03b9  CALLF 0x01e2:0002
  00ec:03be  PUSH ES
  00ec:03bf  LES SI,[0x28]
  00ec:03c3  MOV word ptr ES:[SI + 0x1a6],BX
  00ec:03c8  POP DX
  00ec:03c9  MOV word ptr ES:[SI + 0x1a8],DX
  00ec:03ce  MOV AX,0xffff
  00ec:03d1  MOV word ptr ES:[SI + 0x96],AX
  00ec:03d6  MOV word ptr ES:[SI + 0x9e],AX
  00ec:03db  PUSH ES
  00ec:03dc  LES AX,[BP + 0x1a]
  00ec:03df  PUSH ES
  00ec:03e0  MOV ES,word ptr [BP + -0x2]
  00ec:03e3  MOV word ptr ES:[SI + 0xa0],AX
  00ec:03e8  POP DX
  00ec:03e9  MOV word ptr ES:[SI + 0xa2],DX
  00ec:03ee  LES AX,[BP + 0x16]
  00ec:03f1  PUSH ES
  00ec:03f2  MOV ES,word ptr [BP + -0x2]
  00ec:03f5  MOV word ptr ES:[SI + 0xa4],AX
  00ec:03fa  POP DX
  00ec:03fb  MOV word ptr ES:[SI + 0xa6],DX
  00ec:0400  LES AX,[BP + 0x12]
  00ec:0403  PUSH ES
  00ec:0404  MOV ES,word ptr [BP + -0x2]
  00ec:0407  MOV word ptr ES:[SI + 0xa8],AX
  00ec:040c  POP DX
  00ec:040d  MOV word ptr ES:[SI + 0xaa],DX
  00ec:0412  MOV AL,0x0
  00ec:0414  MOV byte ptr ES:[SI + 0x1a4],AL
  00ec:0419  MOV byte ptr ES:[SI + 0x1b3],AL
  00ec:041e  MOV AL,byte ptr [BP + 0xa]
  00ec:0421  MOV byte ptr ES:[SI + 0x1b2],AL
  00ec:0426  CMP byte ptr [BP + 0x8],0x0
  00ec:042a  POP CX
  00ec:042b  JNZ 0x00ec:0437
  00ec:042d  MOV BX,SI
  00ec:042f  MOV byte ptr ES:[BX + 0x1b1],0xf
  00ec:0435  JMP 0x00ec:0443
  00ec:0437  MOV AL,byte ptr [BP + 0x8]
  00ec:043a  LES BX,[0x28]
  00ec:043e  MOV byte ptr ES:[BX + 0x1b1],AL
  00ec:0443  LES BX,[0x28]
  00ec:0447  PUSH ES
  00ec:0448  PUSH BX
  00ec:0449  CALLF 0x00f4:0018
  00ec:044e  LES BX,[BP + 0x16]
  00ec:0451  PUSH ES
  00ec:0452  PUSH BX
  00ec:0453  CALLF 0x01e4:002e
  00ec:0458  LES BX,[0x28]
  00ec:045c  PUSH ES
  00ec:045d  PUSH BX
  00ec:045e  PUSH word ptr [0x34]
  00ec:0462  CALL 0x00ec:01f2
  00ec:0465  LES AX,[BP + 0xe]
  00ec:0468  MOV DI,ES
  00ec:046a  OR DI,AX
  00ec:046c  JZ 0x00ec:04d8
  00ec:046e  MOV CX,word ptr [BP + 0xc]
  00ec:0471  OR CX,CX
  00ec:0473  JZ 0x00ec:04d8
  00ec:0475  LES BX,[0x28]
  00ec:0479  MOV word ptr ES:[BX + 0x8e],CX
  00ec:047e  LEA DI,[BX + 0x7a]
  00ec:0481  PUSH ES
  00ec:0482  LES SI,[BP + 0xe]
  00ec:0485  PUSH DS
  00ec:0486  PUSH ES
  00ec:0487  MOV ES,word ptr [BP + -0x2]
  00ec:048a  POP DS
  00ec:048b  CLD
  00ec:048c  MOVSB.REP ES:DI,SI
  00ec:048e  POP DS
  00ec:048f  POP CX
  00ec:0490  LES DI,[BP + 0xe]
  00ec:0493  MOV AL,0x2e
  00ec:0495  MOV CX,word ptr [BP + 0xc]
  00ec:0498  CLD
  00ec:0499  MOV DX,CX
  00ec:049b  JCXZ 0x00ec:04a3
  00ec:049d  SCASB.REPNE ES:DI
  00ec:049f  JNZ 0x00ec:0499
  00ec:04a1  SUB DX,CX
  00ec:04a3  DEC DX
  00ec:04a4  CMP DX,-0x1
  00ec:04a7  JNZ 0x00ec:04ed
  00ec:04a9  LES BX,[0x28]
  00ec:04ad  MOV SI,word ptr [BP + 0xc]
  00ec:04b0  MOV byte ptr ES:[BX + SI + 0x7a],AL
  00ec:04b4  MOV AX,word ptr ES:[BX + 0x8e]
  00ec:04b9  INC AX
  00ec:04ba  MOV word ptr ES:[BX + 0x8e],AX
  00ec:04bf  MOV SI,AX
  00ec:04c1  LEA DI,[BX + SI + 0x7a]
  00ec:04c4  MOV SI,0x12d
  00ec:04c7  MOV CX,0x4
  00ec:04ca  MOVSB.REP ES:DI,SI
  00ec:04cc  LES BX,[0x28]
  00ec:04d0  ADD word ptr ES:[BX + 0x8e],0x4
  00ec:04d6  JMP 0x00ec:04ed
  00ec:04d8  MOV CX,0x9
  00ec:04db  LES BX,[0x28]
  00ec:04df  MOV word ptr ES:[BX + 0x8e],CX
  00ec:04e4  LEA DI,[BX + 0x7a]
  00ec:04e7  MOV SI,0x124
  00ec:04ea  CLD
  00ec:04eb  MOVSB.REP ES:DI,SI
  00ec:04ed  LES BX,[0x28]
  00ec:04f1  PUSH ES
  00ec:04f2  PUSH BX
  00ec:04f3  CALL 0x00ec:0002
  00ec:04f6  MOV [0x38],AX
  00ec:04f9  CMP AX,0x2
  00ec:04fc  JL 0x00ec:050c
  00ec:04fe  LES BX,[0x28]
  00ec:0502  PUSH ES
  00ec:0503  PUSH BX
  00ec:0504  CALLF 0x00ee:068b
  00ec:0509  MOV [0x38],AX
  00ec:050c  CMP word ptr [0x38],0x2
  00ec:0511  JL 0x00ec:0521
  00ec:0513  LES BX,[0x28]
  00ec:0517  PUSH ES
  00ec:0518  PUSH BX
  00ec:0519  CALLF 0x00f2:05cf
  00ec:051e  MOV [0x38],AX
  00ec:0521  CMP word ptr [0x38],-0x1
  00ec:0526  JG 0x00ec:053b
  00ec:0528  LES BX,[0x28]
  00ec:052c  PUSH ES
  00ec:052d  PUSH BX
  00ec:052e  CALLF 0x00ec:0553
  00ec:0533  MOV [0x36],AX
  00ec:0536  MOV AX,[0x38]
  00ec:0539  JMP 0x00ec:054e
  00ec:053b  LES AX,[0x28]
  00ec:053f  PUSH ES
  00ec:0540  LES BX,[BP + 0x1e]
  00ec:0543  MOV word ptr ES:[BX],AX
  00ec:0546  POP DX
  00ec:0547  MOV word ptr ES:[BX + 0x2],DX
  00ec:054b  MOV AX,0x2
  00ec:054e  POP BP
  00ec:054f  POP DS
  00ec:0550  RETF 0x1a

HELMAI_12_AUG_84_0553:
  00ec:0553  PUSH DS
  00ec:0554  MOV DS,word ptr CS:[0x0]
  00ec:0559  PUSH BP
  00ec:055a  MOV BP,SP
  00ec:055c  MOV word ptr [0x44],0x2
  00ec:0562  LES BX,[BP + 0x8]
  00ec:0565  LES AX,ES:[BX + 0xa0]
  00ec:056a  MOV [0x3a],AX
  00ec:056d  MOV word ptr [0x3c],ES
  00ec:0571  MOV BX,AX
  00ec:0573  CMP byte ptr ES:[BX],0x7
  00ec:0577  JNZ 0x00ec:059c
  00ec:0579  LES BX,ES:[BX + 0xb]
  00ec:057d  MOV word ptr [0x3e],BX
  00ec:0581  MOV word ptr [0x40],ES
  00ec:0585  PUSH ES
  00ec:0586  LES SI,[BP + 0x8]
  00ec:0589  LES AX,ES:[SI + 0x1aa]
  00ec:058e  PUSH ES
  00ec:058f  MOV ES,word ptr [BP + -0x2]
  00ec:0592  MOV word ptr ES:[BX + 0x2],AX
  00ec:0596  POP DX
  00ec:0597  MOV word ptr ES:[BX + 0x4],DX
  00ec:059b  POP CX
  00ec:059c  MOV AX,0x0
  00ec:059f  MOV DX,AX
  00ec:05a1  LES BX,[BP + 0x8]
  00ec:05a4  MOV word ptr ES:[BX + 0x1aa],AX
  00ec:05a9  MOV word ptr ES:[BX + 0x1ac],DX
  00ec:05ae  LES AX,ES:[BX + 0xac]
  00ec:05b3  MOV DI,ES
  00ec:05b5  OR DI,AX
  00ec:05b7  JZ 0x00ec:05d2
  00ec:05b9  PUSH ES
  00ec:05ba  PUSH AX
  00ec:05bb  CALLF 0x01f4:006c
  00ec:05c0  CMP AX,-0x1
  00ec:05c3  JG 0x00ec:05d2
  00ec:05c5  CMP word ptr [0x44],0x2
  00ec:05ca  JL 0x00ec:05d2
  00ec:05cc  MOV word ptr [0x44],0xfefc
  00ec:05d2  LES BX,[BP + 0x8]
  00ec:05d5  PUSH ES
  00ec:05d6  PUSH BX
  00ec:05d7  CALLF 0x00ee:0781
  00ec:05dc  MOV [0x42],AX
  00ec:05df  CMP word ptr [0x44],0x2
  00ec:05e4  JL 0x00ec:05e9
  00ec:05e6  MOV [0x44],AX
  00ec:05e9  LES BX,[BP + 0x8]
  00ec:05ec  CMP byte ptr ES:[BX + 0x1b4],0xff
  00ec:05f2  JNZ 0x00ec:060d
  00ec:05f4  PUSH ES
  00ec:05f5  PUSH BX
  00ec:05f6  CALLF 0x00f2:0761
  00ec:05fb  MOV [0x42],AX
  00ec:05fe  CMP AX,-0x1
  00ec:0601  JG 0x00ec:060d
  00ec:0603  CMP word ptr [0x44],0x2
  00ec:0608  JL 0x00ec:060d
  00ec:060a  MOV [0x44],AX
  00ec:060d  LES BX,[BP + 0x8]
  00ec:0610  PUSH ES
  00ec:0611  PUSH BX
  00ec:0612  CALLF 0x01fa:0090
  00ec:0617  CMP AX,-0x1
  00ec:061a  JG 0x00ec:0629
  00ec:061c  CMP word ptr [0x44],0x2
  00ec:0621  JL 0x00ec:0629
  00ec:0623  MOV word ptr [0x44],0xfefe
  00ec:0629  MOV AX,[0x44]
  00ec:062c  POP BP
  00ec:062d  POP DS
  00ec:062e  RETF 0x4

HELMAI_12_AUG_84_0631:
  00ec:0631  PUSH DS
  00ec:0632  MOV DS,word ptr CS:[0x0]
  00ec:0637  PUSH BP
  00ec:0638  MOV BP,SP
  00ec:063a  LES BX,[BP + 0x8]
  00ec:063d  MOV byte ptr ES:[BX],0x0
  00ec:0641  MOV AX,word ptr [BP + 0xe]
  00ec:0644  CMP AX,0x3f0
  00ec:0647  JA 0x00ec:064e
  00ec:0649  CMP AX,0x3e8
  00ec:064c  JNC 0x00ec:0653
  00ec:064e  MOV AX,0xfeec
  00ec:0651  JMP 0x00ec:06be
  00ec:0653  MOV BX,word ptr [BP + 0xe]
  00ec:0656  SUB BX,0x3e8
  00ec:065a  SHL BX,0x1
  00ec:065c  JMP word ptr CS:[BX + 0x661]
  00ec:0673  LES BX,[BP + 0x10]
  00ec:0676  PUSH ES
  00ec:0677  PUSH BX
  00ec:0678  PUSH word ptr [BP + 0xc]
  00ec:067b  CALLF 0x00ee:0858
  00ec:0680  JMP 0x00ec:06d6
  00ec:0682  LES BX,[BP + 0x10]
  00ec:0685  PUSH ES
  00ec:0686  PUSH BX
  00ec:0687  PUSH word ptr [BP + 0xc]
  00ec:068a  CALLF 0x00ee:089a
  00ec:068f  JMP 0x00ec:06d6
  00ec:0691  LES BX,[BP + 0x10]
  00ec:0694  PUSH ES
  00ec:0695  PUSH BX
  00ec:0696  PUSH word ptr [BP + 0xc]
  00ec:0699  CALLF 0x00ee:08e5
  00ec:069e  JMP 0x00ec:06d6
  00ec:06a0  MOV word ptr [0x46],0x2
  00ec:06a6  JMP 0x00ec:06d9
  00ec:06a8  LES BX,[BP + 0x10]
  00ec:06ab  PUSH ES
  00ec:06ac  PUSH BX
  00ec:06ad  CALLF 0x00ee:0949
  00ec:06b2  JMP 0x00ec:06d6
  00ec:06b4  LES BX,[BP + 0x8]
  00ec:06b7  MOV byte ptr ES:[BX],0xff
  00ec:06bb  MOV AX,0x2
  00ec:06be  JMP 0x00ec:06ec
  00ec:06c0  LES BX,[BP + 0x10]
  00ec:06c3  PUSH ES
  00ec:06c4  PUSH BX
  00ec:06c5  CALLF 0x00f4:1792
  00ec:06ca  JMP 0x00ec:06d6
  00ec:06cc  LES BX,[BP + 0x10]
  00ec:06cf  PUSH ES
  00ec:06d0  PUSH BX
  00ec:06d1  CALLF 0x00f4:10ee
  00ec:06d6  MOV [0x46],AX
  00ec:06d9  LES BX,[BP + 0x10]
  00ec:06dc  PUSH ES
  00ec:06dd  PUSH BX
  00ec:06de  PUSH word ptr [BP + 0xe]
  00ec:06e1  PUSH word ptr [BP + 0xc]
  00ec:06e4  CALLF 0x00f2:179f
  00ec:06e9  MOV AX,[0x46]
  00ec:06ec  POP BP
  00ec:06ed  POP DS
  00ec:06ee  RETF 0xc

FUN_00ec_06f1:
  00ec:06f1  PUSH BP
  00ec:06f2  MOV BP,SP
  00ec:06f4  MOV byte ptr [0xdb],0x0
  00ec:06f9  MOV AL,[0xdb]
  00ec:06fc  RCR AL,0x1
  00ec:06fe  JC 0x00ec:0739
  00ec:0700  LES BX,[BP + 0x4]
  00ec:0703  PUSH ES
  00ec:0704  PUSH BX
  00ec:0705  MOV AX,0xdc
  00ec:0708  PUSH DS
  00ec:0709  PUSH AX
  00ec:070a  MOV AX,0x131
  00ec:070d  PUSH DS
  00ec:070e  PUSH AX
  00ec:070f  MOV AX,0x6
  00ec:0712  PUSH AX
  00ec:0713  CALLF 0x00f0:0002
  00ec:0718  MOV [0x4c],AX
  00ec:071b  CMP AX,-0x1
  00ec:071e  JLE 0x00ec:078c
  00ec:0720  MOV AL,[0xdc]
  00ec:0723  RCR AL,0x1
  00ec:0725  JC 0x00ec:0789
  00ec:0727  LES BX,[BP + 0x4]
  00ec:072a  CMP word ptr ES:[BX + 0x1a2],0x0
  00ec:0730  JZ 0x00ec:06f9
  00ec:0732  MOV byte ptr [0xdb],0xff
  00ec:0737  JMP 0x00ec:06f9
  00ec:0739  LES BX,[BP + 0x4]
  00ec:073c  PUSH ES
  00ec:073d  PUSH BX
  00ec:073e  MOV AX,0x48
  00ec:0741  PUSH DS
  00ec:0742  PUSH AX
  00ec:0743  MOV AX,0x4a
  00ec:0746  PUSH DS
  00ec:0747  PUSH AX
  00ec:0748  CALLF 0x00f0:0190
  00ec:074d  MOV [0x4c],AX
  00ec:0750  CMP AX,-0x1
  00ec:0753  JLE 0x00ec:078c
  00ec:0755  LES BX,[BP + 0x4]
  00ec:0758  PUSH ES
  00ec:0759  PUSH BX
  00ec:075a  PUSH word ptr [0x48]
  00ec:075e  PUSH word ptr [0x4a]
  00ec:0762  MOV AX,0xdc
  00ec:0765  PUSH DS
  00ec:0766  PUSH AX
  00ec:0767  CALLF 0x00ec:0631
  00ec:076c  MOV [0x4c],AX
  00ec:076f  CMP AX,-0x1
  00ec:0772  JG 0x00ec:077f
  00ec:0774  LES BX,[BP + 0x4]
  00ec:0777  PUSH ES
  00ec:0778  PUSH BX
  00ec:0779  PUSH AX
  00ec:077a  CALLF 0x00f4:188b
  00ec:077f  MOV AL,[0xdc]
  00ec:0782  RCR AL,0x1
  00ec:0784  JC 0x00ec:0789
  00ec:0786  JMP 0x00ec:06f4
  00ec:0789  MOV AX,0x2
  00ec:078c  POP BP
  00ec:078d  RET 0x4

HELMAI_12_AUG_84_0790:
  00ec:0790  PUSH DS
  00ec:0791  MOV DS,word ptr CS:[0x0]
  00ec:0796  PUSH BP
  00ec:0797  MOV BP,SP
  00ec:0799  MOV AX,word ptr [BP + 0x1c]
  00ec:079c  OR AX,word ptr [BP + 0x1a]
  00ec:079f  JNZ 0x00ec:07a6
  00ec:07a1  MOV AX,0xfee3
  00ec:07a4  JMP 0x00ec:0816
  00ec:07a6  MOV AX,word ptr [BP + 0x18]
  00ec:07a9  OR AX,word ptr [BP + 0x16]
  00ec:07ac  JNZ 0x00ec:07b3
  00ec:07ae  MOV AX,0xfee2
  00ec:07b1  JMP 0x00ec:0816
  00ec:07b3  CMP byte ptr [BP + 0x8],0x0
  00ec:07b7  JNZ 0x00ec:07bd
  00ec:07b9  MOV byte ptr [BP + 0x8],0xf
  00ec:07bd  MOV AX,word ptr [BP + 0x14]
  00ec:07c0  OR AX,word ptr [BP + 0x12]
  00ec:07c3  JNZ 0x00ec:0819
  00ec:07c5  MOV byte ptr [0xfc],0x0
  00ec:07ca  MOV AL,byte ptr [BP + 0xa]
  00ec:07cd  RCR AL,0x1
  00ec:07cf  JNC 0x00ec:07f7
  00ec:07d1  LES BX,[BP + 0x1a]
  00ec:07d4  PUSH ES
  00ec:07d5  PUSH BX
  00ec:07d6  MOV AX,0xf1
  00ec:07d9  PUSH DS
  00ec:07da  PUSH AX
  00ec:07db  CALLF 0x01f5:0036
  00ec:07e0  CMP AX,-0x1
  00ec:07e3  JG 0x00ec:07ea
  00ec:07e5  MOV AX,0xfee4
  00ec:07e8  JMP 0x00ec:0816
  00ec:07ea  CMP byte ptr [0xf1],0xff
  00ec:07ef  JNZ 0x00ec:07f7
  00ec:07f1  MOV AL,[0xf2]
  00ec:07f4  MOV [0xfc],AL
  00ec:07f7  MOV AL,0x1
  00ec:07f9  PUSH AX
  00ec:07fa  MOV AL,0x0
  00ec:07fc  PUSH AX
  00ec:07fd  PUSH word ptr [BP + 0x8]
  00ec:0800  PUSH word ptr [0xfc]
  00ec:0804  MOV AX,0x5a
  00ec:0807  PUSH DS
  00ec:0808  PUSH AX
  00ec:0809  CALLF 0x00f6:0002
  00ec:080e  MOV [0x60],AX
  00ec:0811  CMP AX,-0x1
  00ec:0814  JG 0x00ec:0823
  00ec:0816  JMP 0x00ec:08ff
  00ec:0819  LES AX,[BP + 0x12]
  00ec:081c  MOV [0x5a],AX
  00ec:081f  MOV word ptr [0x5c],ES
  00ec:0823  MOV AX,word ptr [BP + 0xc]
  00ec:0826  MOV [0x58],AX
  00ec:0829  MOV CX,0x14
  00ec:082c  CMP AX,CX
  00ec:082e  JC 0x00ec:0834
  00ec:0830  MOV word ptr [0x58],CX
  00ec:0834  LES AX,[BP + 0xe]
  00ec:0837  MOV [0x54],AX
  00ec:083a  MOV word ptr [0x56],ES
  00ec:083e  MOV DI,ES
  00ec:0840  OR DI,AX
  00ec:0842  JZ 0x00ec:089d
  00ec:0844  MOV DI,AX
  00ec:0846  MOV AL,0x2e
  00ec:0848  MOV CX,word ptr [0x58]
  00ec:084c  CLD
  00ec:084d  MOV DX,CX
  00ec:084f  JCXZ 0x00ec:0857
  00ec:0851  SCASB.REPNE ES:DI
  00ec:0853  JNZ 0x00ec:084d
  00ec:0855  SUB DX,CX
  00ec:0857  DEC DX
  00ec:0858  CMP DX,-0x1
  00ec:085b  JNZ 0x00ec:089d
  00ec:085d  LES SI,[0x54]
  00ec:0861  MOV DI,0xdd
  00ec:0864  MOV CX,word ptr [0x58]
  00ec:0868  PUSH DS
  00ec:0869  PUSH ES
  00ec:086a  MOV ES,word ptr [BP + -0x2]
  00ec:086d  POP DS
  00ec:086e  MOVSB.REP ES:DI,SI
  00ec:0870  POP DS
  00ec:0871  MOV BX,word ptr [0x58]
  00ec:0875  MOV byte ptr [BX + 0xdd],0x2e
  00ec:087a  INC BX
  00ec:087b  MOV word ptr [0x58],BX
  00ec:087f  LEA DI,[BX + 0xdd]
  00ec:0883  MOV SI,0x137
  00ec:0886  MOV CX,0x4
  00ec:0889  PUSH DS
  00ec:088a  POP ES
  00ec:088b  CLD
  00ec:088c  MOVSB.REP ES:DI,SI
  00ec:088e  ADD word ptr [0x58],0x4
  00ec:0893  MOV AX,0xdd
  00ec:0896  MOV [0x54],AX
  00ec:0899  MOV word ptr [0x56],DS
  00ec:089d  MOV AX,0x4e
  00ec:08a0  PUSH DS
  00ec:08a1  PUSH AX
  00ec:08a2  LES BX,[BP + 0x1a]
  00ec:08a5  PUSH ES
  00ec:08a6  PUSH BX
  00ec:08a7  LES BX,[BP + 0x16]
  00ec:08aa  PUSH ES
  00ec:08ab  PUSH BX
  00ec:08ac  LES BX,[0x5a]
  00ec:08b0  PUSH ES
  00ec:08b1  PUSH BX
  00ec:08b2  LES BX,[0x54]
  00ec:08b6  PUSH ES
  00ec:08b7  PUSH BX
  00ec:08b8  PUSH word ptr [0x58]
  00ec:08bc  PUSH word ptr [BP + 0xa]
  00ec:08bf  PUSH word ptr [BP + 0x8]
  00ec:08c2  CALLF 0x00ec:0352
  00ec:08c7  MOV [0x60],AX
  00ec:08ca  CMP AX,-0x1
  00ec:08cd  JLE 0x00ec:08ff
  00ec:08cf  LES BX,[0x4e]
  00ec:08d3  PUSH ES
  00ec:08d4  PUSH BX
  00ec:08d5  CALLF 0x00f4:17d5
  00ec:08da  LES BX,[0x4e]
  00ec:08de  PUSH ES
  00ec:08df  PUSH BX
  00ec:08e0  CALL 0x00ec:06f1
  00ec:08e3  MOV [0x60],AX
  00ec:08e6  LES BX,[0x4e]
  00ec:08ea  PUSH ES
  00ec:08eb  PUSH BX
  00ec:08ec  CALLF 0x00ec:0553
  00ec:08f1  MOV [0x5e],AX
  00ec:08f4  MOV AX,[0x60]
  00ec:08f7  CMP AX,-0x1
  00ec:08fa  JLE 0x00ec:08ff
  00ec:08fc  MOV AX,[0x5e]
  00ec:08ff  POP BP
  00ec:0900  POP DS
  00ec:0901  RETF 0x16
