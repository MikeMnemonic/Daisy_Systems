
FUN_015e_0002:
  015e:0002  PUSH BP
  015e:0003  MOV BP,SP
  015e:0005  SUB SP,0x6
  015e:0008  LES BX,[BP + 0x8]
  015e:000b  LES AX,ES:[BX + 0x60]
  015e:000f  MOV word ptr [BP + -0x4],AX
  015e:0012  MOV word ptr [BP + -0x2],ES
  015e:0015  MOV word ptr [BP + -0x6],0x0
  015e:001a  MOV AX,word ptr [BP + -0x6]
  015e:001d  MOV CX,0x5
  015e:0020  MUL CX
  015e:0022  MOV SI,AX
  015e:0024  LES BX,[BP + -0x4]
  015e:0027  CMP byte ptr ES:[BX + SI],0x3
  015e:002b  JZ 0x015e:003b
  015e:002d  MOV AX,word ptr ES:[BX + SI + 0x3]
  015e:0031  CMP AX,word ptr [BP + 0x6]
  015e:0034  JZ 0x015e:003b
  015e:0036  INC word ptr [BP + -0x6]
  015e:0039  JMP 0x015e:001a
  015e:003b  MOV AX,word ptr [BP + -0x6]
  015e:003e  MOV CX,0x5
  015e:0041  MUL CX
  015e:0043  MOV SI,AX
  015e:0045  LES BX,[BP + -0x4]
  015e:0048  CMP byte ptr ES:[BX + SI],0x3
  015e:004c  JNZ 0x015e:0053
  015e:004e  MOV word ptr [BP + -0x6],0xffff
  015e:0053  MOV AX,word ptr [BP + -0x6]
  015e:0056  MOV SP,BP
  015e:0058  POP BP
  015e:0059  RET 0x8

FUN_015e_005c:
  015e:005c  PUSH BP
  015e:005d  MOV BP,SP
  015e:005f  SUB SP,0xc
  015e:0062  LES BX,[BP + 0x6]
  015e:0065  MOV word ptr ES:[BX + 0x1],0x12
  015e:006b  LES BX,[BP + 0x6]
  015e:006e  MOV AX,word ptr ES:[BX + 0x6]
  015e:0072  SUB AX,word ptr [BP + 0x4]
  015e:0075  MOV word ptr [BP + -0x6],AX
  015e:0078  LES BX,[BP + 0xe]
  015e:007b  PUSH ES
  015e:007c  PUSH BX
  015e:007d  MOV AX,0x0
  015e:0080  PUSH DS
  015e:0081  PUSH AX
  015e:0082  MOV AL,0x57
  015e:0084  PUSH AX
  015e:0085  LEA AX,[BP + -0x8]
  015e:0088  PUSH SS
  015e:0089  PUSH AX
  015e:008a  CALLF 0x0019:0239
  015e:008f  MOV word ptr [BP + -0xa],AX
  015e:0092  CMP AX,-0x1
  015e:0095  JG 0x015e:00a4
  015e:0097  LES BX,[BP + 0xe]
  015e:009a  PUSH ES
  015e:009b  PUSH BX
  015e:009c  PUSH AX
  015e:009d  CALLF 0x0182:0002
  015e:00a2  JMP 0x015e:0115
  015e:00a4  LES BX,[BP + 0xa]
  015e:00a7  INC word ptr ES:[BX + 0xb]
  015e:00ab  MOV AX,word ptr [BP + -0x6]
  015e:00ae  CMP AX,word ptr [BP + -0x8]
  015e:00b1  JA 0x015e:00c3
  015e:00b3  LES BX,[BP + 0x6]
  015e:00b6  MOV AX,word ptr ES:[BX + 0x6]
  015e:00ba  LES BX,[BP + 0xa]
  015e:00bd  SUB word ptr ES:[BX + 0x9],AX
  015e:00c1  JMP 0x015e:00d7
  015e:00c3  LES BX,[BP + 0xa]
  015e:00c6  MOV AX,word ptr [BP + 0x4]
  015e:00c9  SUB word ptr ES:[BX + 0x9],AX
  015e:00cd  MOV AX,word ptr [BP + 0x4]
  015e:00d0  LES BX,[BP + 0x6]
  015e:00d3  MOV word ptr ES:[BX + 0x6],AX
  015e:00d7  LES BX,[BP + 0x6]
  015e:00da  MOV byte ptr ES:[BX + 0x5],0xff
  015e:00df  MOV AX,word ptr [BP + 0x6]
  015e:00e2  ADD AX,word ptr [BP + 0x4]
  015e:00e5  MOV CX,word ptr [BP + 0x8]
  015e:00e8  MOV word ptr [BP + -0x4],AX
  015e:00eb  MOV word ptr [BP + -0x2],CX
  015e:00ee  CMP word ptr [BP + -0x6],0x0
  015e:00f2  JZ 0x015e:00a2
  015e:00f4  MOV AX,word ptr [BP + -0x6]
  015e:00f7  CMP AX,word ptr [BP + -0x8]
  015e:00fa  JA 0x015e:0117
  015e:00fc  LES BX,[BP + -0x4]
  015e:00ff  MOV byte ptr ES:[BX],0x4
  015e:0103  MOV AX,word ptr [BP + -0x6]
  015e:0106  LES BX,[BP + -0x4]
  015e:0109  MOV word ptr ES:[BX + 0x1],AX
  015e:010d  LES BX,[BP + -0x4]
  015e:0110  MOV byte ptr ES:[BX + 0x3],0x0
  015e:0115  JMP 0x015e:018a
  015e:0117  LES BX,[BP + 0xe]
  015e:011a  LES AX,ES:[BX + 0x140]
  015e:011f  PUSH ES
  015e:0120  LES DX,[BP + 0x6]
  015e:0123  MOV DI,ES
  015e:0125  POP SI
  015e:0126  MOV CL,0x4
  015e:0128  MOV BX,AX
  015e:012a  SHR BX,CL
  015e:012c  ADD SI,BX
  015e:012e  MOV BX,DX
  015e:0130  SHR BX,CL
  015e:0132  ADD DI,BX
  015e:0134  CMP SI,DI
  015e:0136  JNZ 0x015e:013f
  015e:0138  AND AL,0xf
  015e:013a  AND DL,0xf
  015e:013d  CMP AL,DL
  015e:013f  JNZ 0x015e:0157
  015e:0141  MOV AX,word ptr [BP + 0x6]
  015e:0144  ADD AX,word ptr [BP + 0x4]
  015e:0147  MOV CX,word ptr [BP + 0x8]
  015e:014a  LES BX,[BP + 0xe]
  015e:014d  MOV word ptr ES:[BX + 0x140],AX
  015e:0152  MOV word ptr ES:[BX + 0x142],CX
  015e:0157  MOV AX,word ptr [BP + 0x6]
  015e:015a  ADD AX,word ptr [BP + 0x4]
  015e:015d  MOV CX,word ptr [BP + 0x8]
  015e:0160  MOV word ptr [BP + 0x6],AX
  015e:0163  MOV word ptr [BP + 0x8],CX
  015e:0166  MOV BX,AX
  015e:0168  MOV CX,ES
  015e:016a  MOV byte ptr ES:[BX],0x4
  015e:016e  MOV AX,word ptr [BP + -0x6]
  015e:0171  LES BX,[BP + 0x6]
  015e:0174  MOV word ptr ES:[BX + 0x6],AX
  015e:0178  MOV AX,word ptr [BP + -0x6]
  015e:017b  LES BX,[BP + 0x6]
  015e:017e  MOV word ptr ES:[BX + 0x1],AX
  015e:0182  LES BX,[BP + 0x6]
  015e:0185  MOV byte ptr ES:[BX + 0x5],0x0
  015e:018a  MOV SP,BP
  015e:018c  POP BP
  015e:018d  RET 0xe

FUN_015e_0190:
  015e:0190  PUSH BP
  015e:0191  MOV BP,SP
  015e:0193  PUSH CX
  015e:0194  PUSH CX
  015e:0195  MOV AL,0x4
  015e:0197  LES BX,[BP + 0x6]
  015e:019a  MOV byte ptr ES:[BX],AL
  015e:019d  MOV CX,0xd
  015e:01a0  LES BX,[BP + 0x6]
  015e:01a3  MOV word ptr ES:[BX + 0x1],CX
  015e:01a7  MOV DX,word ptr [BP + 0x4]
  015e:01aa  LES BX,[BP + 0x6]
  015e:01ad  MOV word ptr ES:[BX + 0x3],DX
  015e:01b1  LES BX,[BP + 0x6]
  015e:01b4  MOV DX,word ptr ES:[BX + 0x3]
  015e:01b8  SUB DX,CX
  015e:01ba  DEC DX
  015e:01bb  MOV word ptr ES:[BX + 0x5],DX
  015e:01bf  LES BX,[BP + 0x6]
  015e:01c2  MOV CX,word ptr ES:[BX + 0x5]
  015e:01c6  MOV word ptr ES:[BX + 0x9],CX
  015e:01ca  MOV CX,0x0
  015e:01cd  LES BX,[BP + 0x6]
  015e:01d0  MOV word ptr ES:[BX + 0xb],CX
  015e:01d4  LES BX,[BP + 0x6]
  015e:01d7  MOV word ptr ES:[BX + 0x7],CX
  015e:01db  MOV DX,word ptr [BP + 0x6]
  015e:01de  LES BX,[BP + 0x6]
  015e:01e1  ADD DX,word ptr ES:[BX + 0x1]
  015e:01e5  MOV BX,word ptr [BP + 0x8]
  015e:01e8  MOV word ptr [BP + -0x4],DX
  015e:01eb  MOV word ptr [BP + -0x2],BX
  015e:01ee  MOV SI,DX
  015e:01f0  MOV BX,ES
  015e:01f2  MOV byte ptr ES:[SI],AL
  015e:01f5  LES BX,[BP + 0x6]
  015e:01f8  MOV AX,word ptr ES:[BX + 0x5]
  015e:01fc  LES BX,[BP + -0x4]
  015e:01ff  MOV word ptr ES:[BX + 0x6],AX
  015e:0203  LES BX,[BP + 0x6]
  015e:0206  MOV AX,word ptr ES:[BX + 0x5]
  015e:020a  LES BX,[BP + -0x4]
  015e:020d  MOV word ptr ES:[BX + 0x1],AX
  015e:0211  LES BX,[BP + -0x4]
  015e:0214  MOV byte ptr ES:[BX + 0x5],CL
  015e:0218  LES BX,[BP + 0xa]
  015e:021b  MOV AX,word ptr ES:[BX + 0x142]
  015e:0220  OR AX,word ptr ES:[BX + 0x140]
  015e:0225  JNZ 0x015e:023b
  015e:0227  PUSH ES
  015e:0228  LES AX,[BP + -0x4]
  015e:022b  PUSH ES
  015e:022c  MOV ES,word ptr [BP + -0x6]
  015e:022f  MOV word ptr ES:[BX + 0x140],AX
  015e:0234  POP DX
  015e:0235  MOV word ptr ES:[BX + 0x142],DX
  015e:023a  POP CX
  015e:023b  MOV AX,word ptr [BP + -0x4]
  015e:023e  LES BX,[BP + -0x4]
  015e:0241  ADD AX,word ptr ES:[BX + 0x6]
  015e:0245  MOV CX,word ptr [BP + -0x2]
  015e:0248  MOV word ptr [BP + -0x4],AX
  015e:024b  MOV word ptr [BP + -0x2],CX
  015e:024e  MOV BX,AX
  015e:0250  MOV CX,ES
  015e:0252  MOV byte ptr ES:[BX],0x3
  015e:0256  MOV SP,BP
  015e:0258  POP BP
  015e:0259  RET 0xa

FUN_015e_025c:
  015e:025c  PUSH BP
  015e:025d  MOV BP,SP
  015e:025f  PUSH CX
  015e:0260  LES BX,[BP + 0x6]
  015e:0263  MOV AX,word ptr ES:[BX + 0x6]
  015e:0267  CMP AX,word ptr [BP + 0x4]
  015e:026a  JC 0x015e:028d
  015e:026c  LES BX,[BP + 0x6]
  015e:026f  MOV AX,word ptr ES:[BX + 0x6]
  015e:0273  SUB AX,word ptr [BP + 0x4]
  015e:0276  MOV word ptr [BP + -0x2],AX
  015e:0279  CMP byte ptr ES:[BX + 0x5],0x0
  015e:027e  JNZ 0x015e:028d
  015e:0280  OR AX,AX
  015e:0282  JZ 0x015e:0289
  015e:0284  CMP AX,0x4
  015e:0287  JC 0x015e:028d
  015e:0289  MOV AL,0xff
  015e:028b  JMP 0x015e:028f
  015e:028d  MOV AL,0x0
  015e:028f  MOV SP,BP
  015e:0291  POP BP
  015e:0292  RET 0x6

FUN_015e_0295:
  015e:0295  PUSH BP
  015e:0296  MOV BP,SP
  015e:0298  SUB SP,0x1e
  015e:029b  MOV word ptr [BP + -0x1c],0x7
  015e:02a0  LES BX,[BP + 0xe]
  015e:02a3  LES AX,ES:[BX + 0x2]
  015e:02a7  MOV word ptr [BP + -0x10],AX
  015e:02aa  MOV word ptr [BP + -0xe],ES
  015e:02ad  LES BX,[BP + 0xe]
  015e:02b0  LES AX,ES:[BX + 0x60]
  015e:02b4  MOV word ptr [BP + -0x14],AX
  015e:02b7  MOV word ptr [BP + -0x12],ES
  015e:02ba  LES BX,[BP + 0xe]
  015e:02bd  LES AX,ES:[BX + 0x140]
  015e:02c2  PUSH ES
  015e:02c3  LES BX,[BP + 0x4]
  015e:02c6  MOV word ptr ES:[BX],AX
  015e:02c9  POP DX
  015e:02ca  MOV word ptr ES:[BX + 0x2],DX
  015e:02ce  MOV AX,0x0
  015e:02d1  MOV DX,AX
  015e:02d3  LES BX,[BP + 0x8]
  015e:02d6  MOV word ptr ES:[BX],AX
  015e:02d9  MOV word ptr ES:[BX + 0x2],DX
  015e:02dd  MOV AX,0x0
  015e:02e0  MOV word ptr [BP + -0x1a],AX
  015e:02e3  LES BX,[BP + 0x4]
  015e:02e6  LES CX,ES:[BX]
  015e:02e9  MOV DI,ES
  015e:02eb  OR DI,CX
  015e:02ed  JNZ 0x015e:0322
  015e:02ef  PUSH ES
  015e:02f0  PUSH CX
  015e:02f1  LEA CX,[BP + -0x1a]
  015e:02f4  PUSH SS
  015e:02f5  PUSH CX
  015e:02f6  LES BX,[BP + 0xe]
  015e:02f9  PUSH ES
  015e:02fa  PUSH BX
  015e:02fb  PUSH AX
  015e:02fc  CALLF 0x0136:0002
  015e:0301  PUSH ES
  015e:0302  LES SI,[BP + 0x4]
  015e:0305  MOV word ptr ES:[SI],BX
  015e:0308  POP DX
  015e:0309  MOV word ptr ES:[SI + 0x2],DX
  015e:030d  LES BX,[BP + 0x4]
  015e:0310  LES AX,ES:[BX]
  015e:0313  PUSH ES
  015e:0314  LES BX,[BP + 0xe]
  015e:0317  MOV word ptr ES:[BX + 0x140],AX
  015e:031c  POP DX
  015e:031d  MOV word ptr ES:[BX + 0x142],DX
  015e:0322  LES BX,[BP + 0x4]
  015e:0325  LES AX,ES:[BX]
  015e:0328  MOV DI,ES
  015e:032a  OR DI,AX
  015e:032c  JNZ 0x015e:0331
  015e:032e  JMP 0x015e:03b9
  015e:0331  LES BX,[BP + 0xe]
  015e:0334  PUSH ES
  015e:0335  PUSH BX
  015e:0336  LES BX,[BP + 0x4]
  015e:0339  LES BX,ES:[BX]
  015e:033c  PUSH ES
  015e:033d  PUSH BX
  015e:033e  CALL 0x015e:0002
  015e:0341  MOV word ptr [BP + -0x1a],AX
  015e:0344  CMP AX,-0x1
  015e:0347  JNZ 0x015e:039c
  015e:0349  MOV word ptr [BP + -0x1c],0x8
  015e:034e  MOV AX,0x0
  015e:0351  MOV word ptr [BP + -0x1a],AX
  015e:0354  MOV CX,0x0
  015e:0357  MOV DX,CX
  015e:0359  LES BX,[BP + 0x4]
  015e:035c  MOV word ptr ES:[BX],CX
  015e:035f  MOV word ptr ES:[BX + 0x2],DX
  015e:0363  LES BX,[BP + 0x4]
  015e:0366  LES BX,ES:[BX]
  015e:0369  PUSH ES
  015e:036a  PUSH BX
  015e:036b  LEA CX,[BP + -0x1a]
  015e:036e  PUSH SS
  015e:036f  PUSH CX
  015e:0370  LES BX,[BP + 0xe]
  015e:0373  PUSH ES
  015e:0374  PUSH BX
  015e:0375  PUSH AX
  015e:0376  CALLF 0x0136:0002
  015e:037b  PUSH ES
  015e:037c  LES SI,[BP + 0x4]
  015e:037f  MOV word ptr ES:[SI],BX
  015e:0382  POP DX
  015e:0383  MOV word ptr ES:[SI + 0x2],DX
  015e:0387  LES BX,[BP + 0x4]
  015e:038a  LES AX,ES:[BX]
  015e:038d  PUSH ES
  015e:038e  LES BX,[BP + 0xe]
  015e:0391  MOV word ptr ES:[BX + 0x140],AX
  015e:0396  POP DX
  015e:0397  MOV word ptr ES:[BX + 0x142],DX
  015e:039c  MOV AX,word ptr [BP + -0x1a]
  015e:039f  MOV CX,0x5
  015e:03a2  MUL CX
  015e:03a4  LES BX,[BP + -0x14]
  015e:03a7  MOV SI,AX
  015e:03a9  LES AX,ES:[BX + SI + 0x1]
  015e:03ad  PUSH ES
  015e:03ae  LES BX,[BP + 0x8]
  015e:03b1  MOV word ptr ES:[BX],AX
  015e:03b4  POP DX
  015e:03b5  MOV word ptr ES:[BX + 0x2],DX
  015e:03b9  LES BX,[BP + 0x4]
  015e:03bc  MOV AX,word ptr ES:[BX + 0x2]
  015e:03c0  OR AX,word ptr ES:[BX]
  015e:03c3  JNZ 0x015e:03c8
  015e:03c5  JMP 0x015e:04ac
  015e:03c8  LES BX,[BP + 0x8]
  015e:03cb  LES AX,ES:[BX]
  015e:03ce  MOV word ptr [BP + -0x4],AX
  015e:03d1  MOV word ptr [BP + -0x2],ES
  015e:03d4  PUSH ES
  015e:03d5  LES BX,[BP + 0x8]
  015e:03d8  MOV CX,word ptr ES:[BX]
  015e:03db  MOV SI,AX
  015e:03dd  POP ES
  015e:03de  ADD CX,word ptr ES:[SI + 0x1]
  015e:03e2  ADD CX,word ptr ES:[SI + 0x5]
  015e:03e6  LES BX,[BP + 0x8]
  015e:03e9  MOV AX,word ptr ES:[BX + 0x2]
  015e:03ed  MOV word ptr [BP + -0x8],CX
  015e:03f0  MOV word ptr [BP + -0x6],AX
  015e:03f3  LES BX,[BP + -0x4]
  015e:03f6  MOV AX,word ptr ES:[BX + 0x9]
  015e:03fa  CMP AX,word ptr [BP + 0xc]
  015e:03fd  JC 0x015e:0446
  015e:03ff  LES BX,[BP + 0x4]
  015e:0402  MOV AX,word ptr ES:[BX]
  015e:0405  CMP AX,word ptr [BP + -0x8]
  015e:0408  JNC 0x015e:0446
  015e:040a  LES BX,ES:[BX]
  015e:040d  PUSH ES
  015e:040e  PUSH BX
  015e:040f  PUSH word ptr [BP + 0xc]
  015e:0412  CALL 0x015e:025c
  015e:0415  CMP AL,0xff
  015e:0417  JNZ 0x015e:041c
  015e:0419  JMP 0x015e:0555
  015e:041c  LES BX,[BP + 0x4]
  015e:041f  LES AX,ES:[BX]
  015e:0422  MOV word ptr [BP + -0xc],AX
  015e:0425  MOV word ptr [BP + -0xa],ES
  015e:0428  PUSH ES
  015e:0429  LES BX,[BP + 0x4]
  015e:042c  MOV CX,word ptr ES:[BX]
  015e:042f  MOV SI,AX
  015e:0431  POP ES
  015e:0432  ADD CX,word ptr ES:[SI + 0x6]
  015e:0436  LES BX,[BP + 0x4]
  015e:0439  MOV AX,word ptr ES:[BX + 0x2]
  015e:043d  MOV word ptr ES:[BX],CX
  015e:0440  MOV word ptr ES:[BX + 0x2],AX
  015e:0444  JMP 0x015e:03ff
  015e:0446  MOV AX,word ptr [BP + -0x1a]
  015e:0449  INC AX
  015e:044a  MOV word ptr [BP + -0x1a],AX
  015e:044d  MOV CX,0x5
  015e:0450  MUL CX
  015e:0452  MOV SI,AX
  015e:0454  LES BX,[BP + -0x14]
  015e:0457  CMP byte ptr ES:[BX + SI],0x3
  015e:045b  JZ 0x015e:049a
  015e:045d  LES AX,ES:[BX + SI + 0x1]
  015e:0461  PUSH ES
  015e:0462  LES BX,[BP + 0x8]
  015e:0465  MOV word ptr ES:[BX],AX
  015e:0468  POP DX
  015e:0469  MOV word ptr ES:[BX + 0x2],DX
  015e:046d  LES BX,[BP + 0x8]
  015e:0470  LES AX,ES:[BX]
  015e:0473  MOV word ptr [BP + -0x4],AX
  015e:0476  MOV word ptr [BP + -0x2],ES
  015e:0479  PUSH ES
  015e:047a  LES BX,[BP + 0x8]
  015e:047d  MOV CX,word ptr ES:[BX]
  015e:0480  MOV SI,AX
  015e:0482  POP ES
  015e:0483  ADD CX,word ptr ES:[SI + 0x1]
  015e:0487  LES BX,[BP + 0x8]
  015e:048a  MOV AX,word ptr ES:[BX + 0x2]
  015e:048e  LES BX,[BP + 0x4]
  015e:0491  MOV word ptr ES:[BX],CX
  015e:0494  MOV word ptr ES:[BX + 0x2],AX
  015e:0498  JMP 0x015e:04a9
  015e:049a  MOV AX,0x0
  015e:049d  MOV DX,AX
  015e:049f  LES BX,[BP + 0x4]
  015e:04a2  MOV word ptr ES:[BX],AX
  015e:04a5  MOV word ptr ES:[BX + 0x2],DX
  015e:04a9  JMP 0x015e:03b9
  015e:04ac  LES BX,[BP + -0x10]
  015e:04af  CMP byte ptr ES:[BX],0xff
  015e:04b3  JNZ 0x015e:04bf
  015e:04b5  LES BX,[BP + 0xe]
  015e:04b8  PUSH ES
  015e:04b9  PUSH BX
  015e:04ba  MOV AX,0xf
  015e:04bd  JMP 0x015e:04c7
  015e:04bf  LES BX,[BP + 0xe]
  015e:04c2  PUSH ES
  015e:04c3  PUSH BX
  015e:04c4  MOV AX,0x1e
  015e:04c7  PUSH DS
  015e:04c8  PUSH AX
  015e:04c9  MOV AL,0x57
  015e:04cb  PUSH AX
  015e:04cc  LEA AX,[BP + -0x16]
  015e:04cf  PUSH SS
  015e:04d0  PUSH AX
  015e:04d1  CALLF 0x0019:0239
  015e:04d6  MOV word ptr [BP + -0x1e],AX
  015e:04d9  MOV AX,word ptr [BP + -0x1e]
  015e:04dc  CMP AX,-0x1
  015e:04df  JLE 0x015e:055d
  015e:04e1  MOV AX,word ptr [BP + 0xc]
  015e:04e4  ADD AX,0xd
  015e:04e7  ADD AX,0x4
  015e:04ea  INC AX
  015e:04eb  MOV word ptr [BP + -0x18],AX
  015e:04ee  CMP word ptr [BP + -0x16],AX
  015e:04f1  JNC 0x015e:0500
  015e:04f3  MOV CX,0x200
  015e:04f6  XOR DX,DX
  015e:04f8  DIV CX
  015e:04fa  INC AX
  015e:04fb  MUL CX
  015e:04fd  MOV word ptr [BP + -0x16],AX
  015e:0500  LES BX,[BP + 0xe]
  015e:0503  PUSH ES
  015e:0504  PUSH BX
  015e:0505  PUSH word ptr [BP + -0x16]
  015e:0508  LES BX,[BP + 0x8]
  015e:050b  PUSH ES
  015e:050c  PUSH BX
  015e:050d  CALL 0x015e:0563
  015e:0510  MOV word ptr [BP + -0x1e],AX
  015e:0513  CMP AX,-0x1
  015e:0516  JLE 0x015e:055d
  015e:0518  LES BX,[BP + 0x8]
  015e:051b  LES AX,ES:[BX]
  015e:051e  MOV word ptr [BP + -0x4],AX
  015e:0521  MOV word ptr [BP + -0x2],ES
  015e:0524  PUSH ES
  015e:0525  LES BX,[BP + 0x8]
  015e:0528  MOV CX,word ptr ES:[BX]
  015e:052b  MOV SI,AX
  015e:052d  POP ES
  015e:052e  ADD CX,word ptr ES:[SI + 0x1]
  015e:0532  LES BX,[BP + 0x8]
  015e:0535  MOV AX,word ptr ES:[BX + 0x2]
  015e:0539  LES BX,[BP + 0x4]
  015e:053c  MOV word ptr ES:[BX],CX
  015e:053f  MOV word ptr ES:[BX + 0x2],AX
  015e:0543  LES BX,[BP + 0x4]
  015e:0546  LES BX,ES:[BX]
  015e:0549  PUSH ES
  015e:054a  PUSH BX
  015e:054b  PUSH word ptr [BP + 0xc]
  015e:054e  CALL 0x015e:025c
  015e:0551  CMP AL,0xff
  015e:0553  JNZ 0x015e:055a
  015e:0555  MOV AX,0x2
  015e:0558  JMP 0x015e:055d
  015e:055a  MOV AX,0xfe9a
  015e:055d  MOV SP,BP
  015e:055f  POP BP
  015e:0560  RET 0xe

FUN_015e_0563:
  015e:0563  PUSH BP
  015e:0564  MOV BP,SP
  015e:0566  SUB SP,0x10
  015e:0569  LES BX,[BP + 0xa]
  015e:056c  LEA BX,[BX + 0x60]
  015e:056f  MOV word ptr [BP + -0x4],BX
  015e:0572  MOV word ptr [BP + -0x2],ES
  015e:0575  MOV AX,word ptr ES:[BX + 0x8]
  015e:0579  INC AX
  015e:057a  MOV word ptr ES:[BX + 0xc],AX
  015e:057e  LES BX,[BP + -0x4]
  015e:0581  PUSH ES
  015e:0582  PUSH BX
  015e:0583  CALLF 0x01b0:0002
  015e:0588  MOV word ptr [BP + -0x10],AX
  015e:058b  CMP AX,-0x1
  015e:058e  JG 0x015e:0595
  015e:0590  MOV AX,0xfefd
  015e:0593  JMP 0x015e:05f8
  015e:0595  LES BX,[BP + 0x4]
  015e:0598  PUSH ES
  015e:0599  PUSH BX
  015e:059a  MOV AX,word ptr [BP + 0x8]
  015e:059d  MOV DX,0x0
  015e:05a0  PUSH DX
  015e:05a1  PUSH AX
  015e:05a2  MOV AX,0x0
  015e:05a5  PUSH AX
  015e:05a6  CALLF 0x01fa:0087
  015e:05ab  MOV word ptr [BP + -0x10],AX
  015e:05ae  CMP AX,-0x1
  015e:05b1  JG 0x015e:05b8
  015e:05b3  MOV AX,0xfeef
  015e:05b6  JMP 0x015e:0593
  015e:05b8  LES BX,[BP + 0xa]
  015e:05bb  LES BX,ES:[BX + 0x1a]
  015e:05bf  MOV word ptr [BP + -0xc],BX
  015e:05c2  MOV word ptr [BP + -0xa],ES
  015e:05c5  MOV AX,word ptr [BP + 0x8]
  015e:05c8  MOV DX,0x0
  015e:05cb  ADD word ptr ES:[BX + 0x8],AX
  015e:05cf  ADC word ptr ES:[BX + 0xa],DX
  015e:05d3  LES BX,[BP + 0xa]
  015e:05d6  PUSH ES
  015e:05d7  PUSH BX
  015e:05d8  CALLF 0x017c:0002
  015e:05dd  MOV word ptr [BP + -0x10],AX
  015e:05e0  CMP AX,-0x1
  015e:05e3  JG 0x015e:05fa
  015e:05e5  LES BX,[BP + 0x4]
  015e:05e8  LES BX,ES:[BX]
  015e:05eb  PUSH ES
  015e:05ec  PUSH BX
  015e:05ed  CALLF 0x01fa:0090
  015e:05f2  MOV word ptr [BP + -0xe],AX
  015e:05f5  MOV AX,word ptr [BP + -0x10]
  015e:05f8  JMP 0x015e:0669
  015e:05fa  LES BX,[BP + 0xa]
  015e:05fd  LES BX,ES:[BX + 0x60]
  015e:0601  MOV word ptr [BP + -0x8],BX
  015e:0604  MOV word ptr [BP + -0x6],ES
  015e:0607  LES SI,[BP + -0x4]
  015e:060a  MOV AX,word ptr ES:[SI + 0x8]
  015e:060e  MOV CX,0x5
  015e:0611  MUL CX
  015e:0613  MOV SI,AX
  015e:0615  LES BX,[BP + -0x8]
  015e:0618  MOV byte ptr ES:[BX + SI],0x2
  015e:061c  LES BX,[BP + -0x4]
  015e:061f  MOV AX,word ptr ES:[BX + 0x8]
  015e:0623  MUL CX
  015e:0625  LES BX,[BP + 0x4]
  015e:0628  LES DX,ES:[BX]
  015e:062b  MOV SI,AX
  015e:062d  PUSH ES
  015e:062e  LES BX,[BP + -0x8]
  015e:0631  MOV word ptr ES:[BX + SI + 0x1],DX
  015e:0635  POP DI
  015e:0636  MOV word ptr ES:[BX + SI + 0x3],DI
  015e:063a  LES BX,[BP + -0x4]
  015e:063d  INC word ptr ES:[BX + 0x8]
  015e:0641  MOV AX,CX
  015e:0643  LES BX,[BP + -0x4]
  015e:0646  MUL word ptr ES:[BX + 0x8]
  015e:064a  MOV SI,AX
  015e:064c  LES BX,[BP + -0x8]
  015e:064f  MOV byte ptr ES:[BX + SI],0x3
  015e:0653  LES BX,[BP + 0xa]
  015e:0656  PUSH ES
  015e:0657  PUSH BX
  015e:0658  LES BX,[BP + 0x4]
  015e:065b  LES BX,ES:[BX]
  015e:065e  PUSH ES
  015e:065f  PUSH BX
  015e:0660  PUSH word ptr [BP + 0x8]
  015e:0663  CALL 0x015e:0190
  015e:0666  MOV AX,0x2
  015e:0669  MOV SP,BP
  015e:066b  POP BP
  015e:066c  RET 0xa

FUN_015e_066f:
  015e:066f  PUSH BP
  015e:0670  MOV BP,SP
  015e:0672  SUB SP,0x8
  015e:0675  LES BX,[BP + 0xe]
  015e:0678  LES BX,ES:[BX + 0x2]
  015e:067c  MOV word ptr [BP + -0x4],BX
  015e:067f  MOV word ptr [BP + -0x2],ES
  015e:0682  MOV byte ptr ES:[BX + 0x5],0xff
  015e:0687  MOV AX,word ptr [BP + 0xc]
  015e:068a  ADD AX,0x12
  015e:068d  MOV word ptr [BP + -0x6],AX
  015e:0690  LES BX,[BP + 0xe]
  015e:0693  PUSH ES
  015e:0694  PUSH BX
  015e:0695  PUSH AX
  015e:0696  LES BX,[BP + 0x8]
  015e:0699  PUSH ES
  015e:069a  PUSH BX
  015e:069b  LES BX,[BP + 0x4]
  015e:069e  PUSH ES
  015e:069f  PUSH BX
  015e:06a0  CALL 0x015e:0295
  015e:06a3  MOV word ptr [BP + -0x8],AX
  015e:06a6  CMP AX,0x2
  015e:06a9  JL 0x015e:06c6
  015e:06ab  LES BX,[BP + 0xe]
  015e:06ae  PUSH ES
  015e:06af  PUSH BX
  015e:06b0  LES BX,[BP + 0x8]
  015e:06b3  LES BX,ES:[BX]
  015e:06b6  PUSH ES
  015e:06b7  PUSH BX
  015e:06b8  LES BX,[BP + 0x4]
  015e:06bb  LES BX,ES:[BX]
  015e:06be  PUSH ES
  015e:06bf  PUSH BX
  015e:06c0  PUSH word ptr [BP + -0x6]
  015e:06c3  CALL 0x015e:005c
  015e:06c6  MOV AX,word ptr [BP + -0x8]
  015e:06c9  MOV SP,BP
  015e:06cb  POP BP
  015e:06cc  RET 0xe

DEFR04_16_APR_84_06cf:
  015e:06cf  PUSH DS
  015e:06d0  MOV DS,word ptr CS:[0x0]
  015e:06d5  PUSH BP
  015e:06d6  MOV BP,SP
  015e:06d8  SUB SP,0x10
  015e:06db  LES AX,[BP + 0x14]
  015e:06de  MOV word ptr [BP + -0x8],AX
  015e:06e1  MOV word ptr [BP + -0x6],ES
  015e:06e4  MOV BX,AX
  015e:06e6  LES AX,ES:[BX + 0x140]
  015e:06eb  MOV word ptr [BP + -0xc],AX
  015e:06ee  MOV word ptr [BP + -0xa],ES
  015e:06f1  MOV AX,0x0
  015e:06f4  MOV DX,AX
  015e:06f6  LES BX,[BP + 0xa]
  015e:06f9  MOV word ptr ES:[BX],AX
  015e:06fc  MOV word ptr ES:[BX + 0x2],DX
  015e:0700  LES BX,[BP + 0xe]
  015e:0703  MOV word ptr ES:[BX],AX
  015e:0706  MOV word ptr ES:[BX + 0x2],DX
  015e:070a  LES BX,[BP + 0x14]
  015e:070d  PUSH ES
  015e:070e  PUSH BX
  015e:070f  PUSH word ptr [BP + 0x12]
  015e:0712  LES BX,[BP + 0xe]
  015e:0715  PUSH ES
  015e:0716  PUSH BX
  015e:0717  LES BX,[BP + 0xa]
  015e:071a  PUSH ES
  015e:071b  PUSH BX
  015e:071c  CALL 0x015e:066f
  015e:071f  MOV word ptr [BP + -0xe],AX
  015e:0722  CMP AX,-0x1
  015e:0725  JLE 0x015e:07a2
  015e:0727  LES BX,[BP + 0xa]
  015e:072a  LES BX,ES:[BX]
  015e:072d  MOV word ptr [BP + -0x4],BX
  015e:0730  MOV word ptr [BP + -0x2],ES
  015e:0733  MOV AX,word ptr [BP + 0x8]
  015e:0736  CMP AX,-0x1
  015e:0739  JNZ 0x015e:074b
  015e:073b  LES BX,[BP + 0x14]
  015e:073e  PUSH ES
  015e:073f  PUSH BX
  015e:0740  MOV AL,0x0
  015e:0742  PUSH AX
  015e:0743  CALLF 0x0162:0002
  015e:0748  LES BX,[BP + -0x4]
  015e:074b  MOV word ptr ES:[BX + 0x3],AX
  015e:074f  LES BX,[BP + 0x14]
  015e:0752  PUSH ES
  015e:0753  PUSH BX
  015e:0754  LES BX,[BP + 0xa]
  015e:0757  LES BX,ES:[BX]
  015e:075a  PUSH ES
  015e:075b  PUSH BX
  015e:075c  CALLF 0x0031:04b5
  015e:0761  MOV word ptr [BP + -0xe],AX
  015e:0764  CMP AX,-0x1
  015e:0767  JG 0x015e:07a4
  015e:0769  LES BX,[BP + 0x14]
  015e:076c  PUSH ES
  015e:076d  PUSH BX
  015e:076e  LES BX,[BP + 0xe]
  015e:0771  LES BX,ES:[BX]
  015e:0774  PUSH ES
  015e:0775  PUSH BX
  015e:0776  LES BX,[BP + 0xa]
  015e:0779  LES BX,ES:[BX]
  015e:077c  PUSH ES
  015e:077d  PUSH BX
  015e:077e  CALLF 0x0160:00cb
  015e:0783  MOV word ptr [BP + -0x10],AX
  015e:0786  MOV AX,0x0
  015e:0789  MOV DX,AX
  015e:078b  LES BX,[BP + 0xa]
  015e:078e  MOV word ptr ES:[BX],AX
  015e:0791  MOV word ptr ES:[BX + 0x2],DX
  015e:0795  LES BX,[BP + 0xe]
  015e:0798  MOV word ptr ES:[BX],AX
  015e:079b  MOV word ptr ES:[BX + 0x2],DX
  015e:079f  MOV AX,word ptr [BP + -0xe]
  015e:07a2  JMP 0x015e:07a7
  015e:07a4  MOV AX,0x2
  015e:07a7  MOV SP,BP
  015e:07a9  POP BP
  015e:07aa  POP DS
  015e:07ab  RETF 0x10
