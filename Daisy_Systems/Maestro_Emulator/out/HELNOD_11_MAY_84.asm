
FUN_00ee_0002:
  00ee:0002  PUSH BP
  00ee:0003  MOV BP,SP
  00ee:0005  LES BX,[BP + 0x4]
  00ee:0008  MOV AX,word ptr ES:[BX + 0x94]
  00ee:000d  DEC AX
  00ee:000e  CMP AX,word ptr ES:[BX + 0x96]
  00ee:0013  JLE 0x00ee:0018
  00ee:0015  JMP 0x00ee:00ba
  00ee:0018  LES BX,[BP + 0x4]
  00ee:001b  MOV AX,word ptr ES:[BX + 0x94]
  00ee:0020  ADD AX,0x4
  00ee:0023  MOV [0x8],AX
  00ee:0026  MOV CX,0x6
  00ee:0029  MUL CX
  00ee:002b  MOV DX,0x0
  00ee:002e  MOV [0x4],AX
  00ee:0031  MOV word ptr [0x6],DX
  00ee:0035  MOV CX,0x0
  00ee:0038  PUSH DS
  00ee:0039  PUSH CX
  00ee:003a  PUSH DX
  00ee:003b  PUSH AX
  00ee:003c  MOV AX,0x0
  00ee:003f  PUSH AX
  00ee:0040  CALLF 0x01fa:0087
  00ee:0045  CMP AX,-0x1
  00ee:0048  JG 0x00ee:004f
  00ee:004a  MOV AX,0xfefa
  00ee:004d  JMP 0x00ee:00bd
  00ee:004f  MOV AX,0x0
  00ee:0052  LES DI,[0x0]
  00ee:0056  MOV CX,word ptr [0x4]
  00ee:005a  CLD
  00ee:005b  STOSB.REP ES:DI
  00ee:005d  LES BX,[BP + 0x4]
  00ee:0060  LES AX,ES:[BX + 0x90]
  00ee:0065  MOV DI,ES
  00ee:0067  OR DI,AX
  00ee:0069  JZ 0x00ee:009f
  00ee:006b  LES BX,[BP + 0x4]
  00ee:006e  MOV AX,word ptr ES:[BX + 0x94]
  00ee:0073  MOV CX,0x6
  00ee:0076  MUL CX
  00ee:0078  LES SI,ES:[BX + 0x90]
  00ee:007d  MOV CX,AX
  00ee:007f  PUSH ES
  00ee:0080  LES DI,[0x0]
  00ee:0084  PUSH DS
  00ee:0085  MOV DS,word ptr [BP + -0x2]
  00ee:0088  CLD
  00ee:0089  MOVSB.REP ES:DI,SI
  00ee:008b  POP DS
  00ee:008c  POP CX
  00ee:008d  LES BX,[BP + 0x4]
  00ee:0090  LES BX,ES:[BX + 0x90]
  00ee:0095  PUSH ES
  00ee:0096  PUSH BX
  00ee:0097  CALLF 0x01fa:0090
  00ee:009c  MOV [0xa],AX
  00ee:009f  LES AX,[0x0]
  00ee:00a3  PUSH ES
  00ee:00a4  LES BX,[BP + 0x4]
  00ee:00a7  MOV word ptr ES:[BX + 0x90],AX
  00ee:00ac  POP DX
  00ee:00ad  MOV word ptr ES:[BX + 0x92],DX
  00ee:00b2  MOV AX,[0x8]
  00ee:00b5  MOV word ptr ES:[BX + 0x94],AX
  00ee:00ba  MOV AX,0x2
  00ee:00bd  POP BP
  00ee:00be  RET 0x4

FUN_00ee_00c1:
  00ee:00c1  PUSH BP
  00ee:00c2  MOV BP,SP
  00ee:00c4  LES BX,[BP + 0x4]
  00ee:00c7  MOV AX,word ptr ES:[BX + 0x9c]
  00ee:00cc  DEC AX
  00ee:00cd  CMP AX,word ptr ES:[BX + 0x9e]
  00ee:00d2  JLE 0x00ee:00d7
  00ee:00d4  JMP 0x00ee:0179
  00ee:00d7  LES BX,[BP + 0x4]
  00ee:00da  MOV AX,word ptr ES:[BX + 0x9c]
  00ee:00df  ADD AX,0x4
  00ee:00e2  MOV [0x14],AX
  00ee:00e5  MOV CX,0x10
  00ee:00e8  MUL CX
  00ee:00ea  MOV DX,0x0
  00ee:00ed  MOV [0x10],AX
  00ee:00f0  MOV word ptr [0x12],DX
  00ee:00f4  MOV CX,0xc
  00ee:00f7  PUSH DS
  00ee:00f8  PUSH CX
  00ee:00f9  PUSH DX
  00ee:00fa  PUSH AX
  00ee:00fb  MOV AX,0x0
  00ee:00fe  PUSH AX
  00ee:00ff  CALLF 0x01fa:0087
  00ee:0104  CMP AX,-0x1
  00ee:0107  JG 0x00ee:010e
  00ee:0109  MOV AX,0xfefa
  00ee:010c  JMP 0x00ee:017c
  00ee:010e  MOV AX,0x0
  00ee:0111  LES DI,[0xc]
  00ee:0115  MOV CX,word ptr [0x10]
  00ee:0119  CLD
  00ee:011a  STOSB.REP ES:DI
  00ee:011c  LES BX,[BP + 0x4]
  00ee:011f  LES AX,ES:[BX + 0x98]
  00ee:0124  MOV DI,ES
  00ee:0126  OR DI,AX
  00ee:0128  JZ 0x00ee:015e
  00ee:012a  LES BX,[BP + 0x4]
  00ee:012d  MOV AX,word ptr ES:[BX + 0x9c]
  00ee:0132  MOV CX,0x10
  00ee:0135  MUL CX
  00ee:0137  LES SI,ES:[BX + 0x98]
  00ee:013c  MOV CX,AX
  00ee:013e  PUSH ES
  00ee:013f  LES DI,[0xc]
  00ee:0143  PUSH DS
  00ee:0144  MOV DS,word ptr [BP + -0x2]
  00ee:0147  CLD
  00ee:0148  MOVSB.REP ES:DI,SI
  00ee:014a  POP DS
  00ee:014b  POP CX
  00ee:014c  LES BX,[BP + 0x4]
  00ee:014f  LES BX,ES:[BX + 0x98]
  00ee:0154  PUSH ES
  00ee:0155  PUSH BX
  00ee:0156  CALLF 0x01fa:0090
  00ee:015b  MOV [0x16],AX
  00ee:015e  LES AX,[0xc]
  00ee:0162  PUSH ES
  00ee:0163  LES BX,[BP + 0x4]
  00ee:0166  MOV word ptr ES:[BX + 0x98],AX
  00ee:016b  POP DX
  00ee:016c  MOV word ptr ES:[BX + 0x9a],DX
  00ee:0171  MOV AX,[0x14]
  00ee:0174  MOV word ptr ES:[BX + 0x9c],AX
  00ee:0179  MOV AX,0x2
  00ee:017c  POP BP
  00ee:017d  RET 0x4

HELNOD_11_MAY_84_0180:
  00ee:0180  PUSH DS
  00ee:0181  MOV DS,word ptr CS:[0x0]
  00ee:0186  PUSH BP
  00ee:0187  MOV BP,SP
  00ee:0189  LES BX,[BP + 0xc]
  00ee:018c  PUSH ES
  00ee:018d  PUSH BX
  00ee:018e  CALL 0x00ee:0002
  00ee:0191  MOV [0x1c],AX
  00ee:0194  CMP AX,-0x1
  00ee:0197  JLE 0x00ee:01d7
  00ee:0199  LES BX,[BP + 0xc]
  00ee:019c  MOV AX,word ptr ES:[BX + 0x96]
  00ee:01a1  INC AX
  00ee:01a2  MOV word ptr ES:[BX + 0x96],AX
  00ee:01a7  LES BX,ES:[BX + 0x90]
  00ee:01ac  MOV word ptr [0x18],BX
  00ee:01b0  MOV word ptr [0x1a],ES
  00ee:01b4  LES SI,[BP + 0x8]
  00ee:01b7  MOV word ptr ES:[SI + 0x4],0x0
  00ee:01bd  MOV CX,0x6
  00ee:01c0  IMUL CX
  00ee:01c2  MOV DI,AX
  00ee:01c4  PUSH ES
  00ee:01c5  LES BX,[0x18]
  00ee:01c9  LEA DI,[BX + DI]
  00ee:01cb  PUSH DS
  00ee:01cc  MOV DS,word ptr [BP + -0x2]
  00ee:01cf  CLD
  00ee:01d0  MOVSB.REP ES:DI,SI
  00ee:01d2  POP DS
  00ee:01d3  POP CX
  00ee:01d4  MOV AX,0x2
  00ee:01d7  POP BP
  00ee:01d8  POP DS
  00ee:01d9  RETF 0x8

HELNOD_11_MAY_84_01dc:
  00ee:01dc  PUSH DS
  00ee:01dd  MOV DS,word ptr CS:[0x0]
  00ee:01e2  PUSH BP
  00ee:01e3  MOV BP,SP
  00ee:01e5  LES BX,[BP + 0xc]
  00ee:01e8  PUSH ES
  00ee:01e9  PUSH BX
  00ee:01ea  CALL 0x00ee:00c1
  00ee:01ed  MOV [0x28],AX
  00ee:01f0  CMP AX,-0x1
  00ee:01f3  JLE 0x00ee:021d
  00ee:01f5  LES BX,[BP + 0x8]
  00ee:01f8  MOV AX,word ptr ES:[BX]
  00ee:01fb  MOV [0x26],AX
  00ee:01fe  LES BX,[BP + 0xc]
  00ee:0201  MOV CX,word ptr ES:[BX + 0x96]
  00ee:0206  OR CX,CX
  00ee:0208  JL 0x00ee:021a
  00ee:020a  CMP CX,AX
  00ee:020c  JL 0x00ee:021a
  00ee:020e  MOV AX,word ptr ES:[BX + 0x92]
  00ee:0213  OR AX,word ptr ES:[BX + 0x90]
  00ee:0218  JNZ 0x00ee:021f
  00ee:021a  MOV AX,0xfef4
  00ee:021d  JMP 0x00ee:0276
  00ee:021f  LES BX,[BP + 0xc]
  00ee:0222  LES AX,ES:[BX + 0x90]
  00ee:0227  MOV [0x1e],AX
  00ee:022a  MOV word ptr [0x20],ES
  00ee:022e  MOV AX,[0x26]
  00ee:0231  MOV CX,0x6
  00ee:0234  MUL CX
  00ee:0236  MOV SI,AX
  00ee:0238  LES BX,[0x1e]
  00ee:023c  INC word ptr ES:[BX + SI + 0x4]
  00ee:0240  LES BX,[BP + 0xc]
  00ee:0243  MOV AX,word ptr ES:[BX + 0x9e]
  00ee:0248  INC AX
  00ee:0249  MOV word ptr ES:[BX + 0x9e],AX
  00ee:024e  LES BX,ES:[BX + 0x98]
  00ee:0253  MOV word ptr [0x22],BX
  00ee:0257  MOV word ptr [0x24],ES
  00ee:025b  MOV CX,0x10
  00ee:025e  IMUL CX
  00ee:0260  MOV SI,AX
  00ee:0262  LEA DI,[BX + SI]
  00ee:0264  PUSH ES
  00ee:0265  LES SI,[BP + 0x8]
  00ee:0268  PUSH DS
  00ee:0269  PUSH ES
  00ee:026a  MOV ES,word ptr [BP + -0x2]
  00ee:026d  POP DS
  00ee:026e  CLD
  00ee:026f  MOVSB.REP ES:DI,SI
  00ee:0271  POP DS
  00ee:0272  POP CX
  00ee:0273  MOV AX,0x2
  00ee:0276  POP BP
  00ee:0277  POP DS
  00ee:0278  RETF 0x8

HELNOD_11_MAY_84_027b:
  00ee:027b  PUSH DS
  00ee:027c  MOV DS,word ptr CS:[0x0]
  00ee:0281  PUSH BP
  00ee:0282  MOV BP,SP
  00ee:0284  MOV AX,word ptr [BP + 0xa]
  00ee:0287  OR AX,word ptr [BP + 0x8]
  00ee:028a  JZ 0x00ee:02ad
  00ee:028c  LES BX,[BP + 0x8]
  00ee:028f  LES AX,ES:[BX]
  00ee:0292  MOV DI,ES
  00ee:0294  OR DI,AX
  00ee:0296  JZ 0x00ee:02a2
  00ee:0298  PUSH ES
  00ee:0299  PUSH AX
  00ee:029a  CALLF 0x00ea:00d6
  00ee:029f  MOV [0x2a],AX
  00ee:02a2  MOV AL,0x0
  00ee:02a4  LES DI,[BP + 0x8]
  00ee:02a7  MOV CX,0x6
  00ee:02aa  CLD
  00ee:02ab  STOSB.REP ES:DI
  00ee:02ad  POP BP
  00ee:02ae  POP DS
  00ee:02af  RETF 0x8

HELNOD_11_MAY_84_02b2:
  00ee:02b2  PUSH DS
  00ee:02b3  MOV DS,word ptr CS:[0x0]
  00ee:02b8  PUSH BP
  00ee:02b9  MOV BP,SP
  00ee:02bb  LES BX,[BP + 0x8]
  00ee:02be  PUSH ES
  00ee:02bf  PUSH BX
  00ee:02c0  MOV AX,0x2c
  00ee:02c3  PUSH DS
  00ee:02c4  PUSH AX
  00ee:02c5  MOV AX,0x0
  00ee:02c8  PUSH AX
  00ee:02c9  CALLF 0x00ee:0446
  00ee:02ce  MOV AX,[0x2e]
  00ee:02d1  OR AX,word ptr [0x2c]
  00ee:02d5  JNZ 0x00ee:02dc
  00ee:02d7  MOV AX,0xfef4
  00ee:02da  JMP 0x00ee:02f4
  00ee:02dc  LES BX,[BP + 0x8]
  00ee:02df  DEC word ptr ES:[BX + 0x96]
  00ee:02e4  PUSH ES
  00ee:02e5  PUSH BX
  00ee:02e6  LES BX,[0x2c]
  00ee:02ea  PUSH ES
  00ee:02eb  PUSH BX
  00ee:02ec  CALLF 0x00ee:027b
  00ee:02f1  MOV AX,0x2
  00ee:02f4  POP BP
  00ee:02f5  POP DS
  00ee:02f6  RETF 0x4

HELNOD_11_MAY_84_02f9:
  00ee:02f9  PUSH DS
  00ee:02fa  MOV DS,word ptr CS:[0x0]
  00ee:02ff  PUSH BP
  00ee:0300  MOV BP,SP
  00ee:0302  MOV AX,word ptr [BP + 0xa]
  00ee:0305  OR AX,word ptr [BP + 0x8]
  00ee:0308  JZ 0x00ee:0380
  00ee:030a  LES BX,[BP + 0xc]
  00ee:030d  PUSH ES
  00ee:030e  PUSH BX
  00ee:030f  MOV AX,0x32
  00ee:0312  PUSH DS
  00ee:0313  PUSH AX
  00ee:0314  LES BX,[BP + 0x8]
  00ee:0317  PUSH word ptr ES:[BX]
  00ee:031a  CALLF 0x00ee:03dd
  00ee:031f  LES AX,[0x32]
  00ee:0323  MOV DI,ES
  00ee:0325  OR DI,AX
  00ee:0327  JZ 0x00ee:035e
  00ee:0329  MOV BX,AX
  00ee:032b  CMP word ptr ES:[BX + 0x4],0x0
  00ee:0330  JZ 0x00ee:0336
  00ee:0332  DEC word ptr ES:[BX + 0x4]
  00ee:0336  LES BX,[0x32]
  00ee:033a  CMP word ptr ES:[BX + 0x4],0x0
  00ee:033f  JNZ 0x00ee:035e
  00ee:0341  LES BX,[BP + 0xc]
  00ee:0344  MOV AX,word ptr ES:[BX + 0x96]
  00ee:0349  LES SI,[BP + 0x8]
  00ee:034c  CMP AX,word ptr ES:[SI]
  00ee:034f  JNZ 0x00ee:035e
  00ee:0351  LES BX,[BP + 0xc]
  00ee:0354  PUSH ES
  00ee:0355  PUSH BX
  00ee:0356  CALLF 0x00ee:02b2
  00ee:035b  MOV [0x38],AX
  00ee:035e  LES BX,[BP + 0x8]
  00ee:0361  LES AX,ES:[BX + 0xa]
  00ee:0365  MOV DI,ES
  00ee:0367  OR DI,AX
  00ee:0369  JZ 0x00ee:0375
  00ee:036b  PUSH ES
  00ee:036c  PUSH AX
  00ee:036d  CALLF 0x01fa:0090
  00ee:0372  MOV [0x38],AX
  00ee:0375  MOV AL,0x0
  00ee:0377  LES DI,[BP + 0x8]
  00ee:037a  MOV CX,0x10
  00ee:037d  CLD
  00ee:037e  STOSB.REP ES:DI
  00ee:0380  POP BP
  00ee:0381  POP DS
  00ee:0382  RETF 0x8

HELNOD_11_MAY_84_0385:
  00ee:0385  PUSH DS
  00ee:0386  MOV DS,word ptr CS:[0x0]
  00ee:038b  PUSH BP
  00ee:038c  MOV BP,SP
  00ee:038e  LES BX,[BP + 0x8]
  00ee:0391  PUSH ES
  00ee:0392  PUSH BX
  00ee:0393  MOV AX,0x3a
  00ee:0396  PUSH DS
  00ee:0397  PUSH AX
  00ee:0398  MOV AX,0x0
  00ee:039b  PUSH AX
  00ee:039c  CALLF 0x00ee:04f6
  00ee:03a1  MOV AX,[0x3c]
  00ee:03a4  OR AX,word ptr [0x3a]
  00ee:03a8  JNZ 0x00ee:03af
  00ee:03aa  MOV AX,0xfef4
  00ee:03ad  JMP 0x00ee:03d8
  00ee:03af  LES AX,[BP + 0x8]
  00ee:03b2  PUSH ES
  00ee:03b3  PUSH AX
  00ee:03b4  MOV BX,AX
  00ee:03b6  PUSH word ptr ES:[BX + 0x9e]
  00ee:03bb  CALLF 0x00f2:1724
  00ee:03c0  LES BX,[BP + 0x8]
  00ee:03c3  DEC word ptr ES:[BX + 0x9e]
  00ee:03c8  PUSH ES
  00ee:03c9  PUSH BX
  00ee:03ca  LES BX,[0x3a]
  00ee:03ce  PUSH ES
  00ee:03cf  PUSH BX
  00ee:03d0  CALLF 0x00ee:02f9
  00ee:03d5  MOV AX,0x2
  00ee:03d8  POP BP
  00ee:03d9  POP DS
  00ee:03da  RETF 0x4

HELNOD_11_MAY_84_03dd:
  00ee:03dd  PUSH DS
  00ee:03de  MOV DS,word ptr CS:[0x0]
  00ee:03e3  PUSH BP
  00ee:03e4  MOV BP,SP
  00ee:03e6  MOV AX,0x0
  00ee:03e9  MOV DX,AX
  00ee:03eb  LES BX,[BP + 0xa]
  00ee:03ee  MOV word ptr ES:[BX],AX
  00ee:03f1  MOV word ptr ES:[BX + 0x2],DX
  00ee:03f5  LES BX,[BP + 0xe]
  00ee:03f8  CMP word ptr ES:[BX + 0x96],0x0
  00ee:03fe  JL 0x00ee:0441
  00ee:0400  MOV AX,word ptr ES:[BX + 0x92]
  00ee:0405  OR AX,word ptr ES:[BX + 0x90]
  00ee:040a  JZ 0x00ee:0441
  00ee:040c  LES BX,[BP + 0xe]
  00ee:040f  MOV AX,word ptr ES:[BX + 0x96]
  00ee:0414  CMP AX,word ptr [BP + 0x8]
  00ee:0417  JC 0x00ee:0441
  00ee:0419  LES BX,[BP + 0xe]
  00ee:041c  LES BX,ES:[BX + 0x90]
  00ee:0421  MOV word ptr [0x40],BX
  00ee:0425  MOV word ptr [0x42],ES
  00ee:0429  MOV AX,word ptr [BP + 0x8]
  00ee:042c  MOV CX,0x6
  00ee:042f  MUL CX
  00ee:0431  MOV SI,AX
  00ee:0433  LEA AX,[BX + SI]
  00ee:0435  PUSH ES
  00ee:0436  LES BX,[BP + 0xa]
  00ee:0439  MOV word ptr ES:[BX],AX
  00ee:043c  POP DX
  00ee:043d  MOV word ptr ES:[BX + 0x2],DX
  00ee:0441  POP BP
  00ee:0442  POP DS
  00ee:0443  RETF 0xa

HELNOD_11_MAY_84_0446:
  00ee:0446  PUSH DS
  00ee:0447  MOV DS,word ptr CS:[0x0]
  00ee:044c  PUSH BP
  00ee:044d  MOV BP,SP
  00ee:044f  MOV AX,0x0
  00ee:0452  MOV DX,AX
  00ee:0454  LES BX,[BP + 0xa]
  00ee:0457  MOV word ptr ES:[BX],AX
  00ee:045a  MOV word ptr ES:[BX + 0x2],DX
  00ee:045e  LES BX,[BP + 0xe]
  00ee:0461  MOV AX,word ptr ES:[BX + 0x96]
  00ee:0466  CMP AX,word ptr [BP + 0x8]
  00ee:0469  JC 0x00ee:0488
  00ee:046b  LES AX,[BP + 0xe]
  00ee:046e  PUSH ES
  00ee:046f  PUSH AX
  00ee:0470  LES BX,[BP + 0xa]
  00ee:0473  PUSH ES
  00ee:0474  PUSH BX
  00ee:0475  MOV BX,AX
  00ee:0477  MOV ES,word ptr [BP + -0x2]
  00ee:047a  MOV AX,word ptr ES:[BX + 0x96]
  00ee:047f  SUB AX,word ptr [BP + 0x8]
  00ee:0482  PUSH AX
  00ee:0483  CALLF 0x00ee:03dd
  00ee:0488  POP BP
  00ee:0489  POP DS
  00ee:048a  RETF 0xa

HELNOD_11_MAY_84_048d:
  00ee:048d  PUSH DS
  00ee:048e  MOV DS,word ptr CS:[0x0]
  00ee:0493  PUSH BP
  00ee:0494  MOV BP,SP
  00ee:0496  MOV AX,0x0
  00ee:0499  MOV DX,AX
  00ee:049b  LES BX,[BP + 0xa]
  00ee:049e  MOV word ptr ES:[BX],AX
  00ee:04a1  MOV word ptr ES:[BX + 0x2],DX
  00ee:04a5  LES BX,[BP + 0xe]
  00ee:04a8  CMP word ptr ES:[BX + 0x9e],0x0
  00ee:04ae  JL 0x00ee:04f1
  00ee:04b0  MOV AX,word ptr ES:[BX + 0x9a]
  00ee:04b5  OR AX,word ptr ES:[BX + 0x98]
  00ee:04ba  JZ 0x00ee:04f1
  00ee:04bc  LES BX,[BP + 0xe]
  00ee:04bf  MOV AX,word ptr ES:[BX + 0x9e]
  00ee:04c4  CMP AX,word ptr [BP + 0x8]
  00ee:04c7  JC 0x00ee:04f1
  00ee:04c9  LES BX,[BP + 0xe]
  00ee:04cc  LES BX,ES:[BX + 0x98]
  00ee:04d1  MOV word ptr [0x44],BX
  00ee:04d5  MOV word ptr [0x46],ES
  00ee:04d9  MOV AX,word ptr [BP + 0x8]
  00ee:04dc  MOV CX,0x10
  00ee:04df  MUL CX
  00ee:04e1  MOV SI,AX
  00ee:04e3  LEA AX,[BX + SI]
  00ee:04e5  PUSH ES
  00ee:04e6  LES BX,[BP + 0xa]
  00ee:04e9  MOV word ptr ES:[BX],AX
  00ee:04ec  POP DX
  00ee:04ed  MOV word ptr ES:[BX + 0x2],DX
  00ee:04f1  POP BP
  00ee:04f2  POP DS
  00ee:04f3  RETF 0xa

HELNOD_11_MAY_84_04f6:
  00ee:04f6  PUSH DS
  00ee:04f7  MOV DS,word ptr CS:[0x0]
  00ee:04fc  PUSH BP
  00ee:04fd  MOV BP,SP
  00ee:04ff  MOV AX,0x0
  00ee:0502  MOV DX,AX
  00ee:0504  LES BX,[BP + 0xa]
  00ee:0507  MOV word ptr ES:[BX],AX
  00ee:050a  MOV word ptr ES:[BX + 0x2],DX
  00ee:050e  LES BX,[BP + 0xe]
  00ee:0511  MOV AX,word ptr ES:[BX + 0x9e]
  00ee:0516  CMP AX,word ptr [BP + 0x8]
  00ee:0519  JC 0x00ee:0538
  00ee:051b  LES AX,[BP + 0xe]
  00ee:051e  PUSH ES
  00ee:051f  PUSH AX
  00ee:0520  LES BX,[BP + 0xa]
  00ee:0523  PUSH ES
  00ee:0524  PUSH BX
  00ee:0525  MOV BX,AX
  00ee:0527  MOV ES,word ptr [BP + -0x2]
  00ee:052a  MOV AX,word ptr ES:[BX + 0x9e]
  00ee:052f  SUB AX,word ptr [BP + 0x8]
  00ee:0532  PUSH AX
  00ee:0533  CALLF 0x00ee:048d
  00ee:0538  POP BP
  00ee:0539  POP DS
  00ee:053a  RETF 0xa

HELNOD_11_MAY_84_053d:
  00ee:053d  PUSH DS
  00ee:053e  MOV DS,word ptr CS:[0x0]
  00ee:0543  PUSH BP
  00ee:0544  MOV BP,SP
  00ee:0546  LES BX,[BP + 0x12]
  00ee:0549  MOV AX,word ptr ES:[BX + 0x78]
  00ee:054d  MOV [0x50],AX
  00ee:0550  MOV word ptr [0x4c],BX
  00ee:0554  MOV word ptr [0x4e],ES
  00ee:0558  MOV CL,byte ptr ES:[BX + 0x1ae]
  00ee:055d  RCR CL,0x1
  00ee:055f  JNC 0x00ee:0578
  00ee:0561  PUSH ES
  00ee:0562  LES SI,[BP + 0xe]
  00ee:0565  MOV CL,byte ptr ES:[SI]
  00ee:0568  MOV SI,AX
  00ee:056a  POP ES
  00ee:056b  MOV byte ptr ES:[BX + SI],CL
  00ee:056e  MOV byte ptr ES:[BX + SI + 0x1],0x2f
  00ee:0573  ADD word ptr [0x50],0x2
  00ee:0578  LES BX,[0x4c]
  00ee:057c  MOV SI,word ptr [0x50]
  00ee:0580  LEA DI,[BX + SI]
  00ee:0582  PUSH ES
  00ee:0583  LES SI,[BP + 0xe]
  00ee:0586  MOV CX,word ptr [BP + 0xc]
  00ee:0589  PUSH DS
  00ee:058a  PUSH ES
  00ee:058b  MOV ES,word ptr [BP + -0x2]
  00ee:058e  POP DS
  00ee:058f  CLD
  00ee:0590  MOVSB.REP ES:DI,SI
  00ee:0592  POP DS
  00ee:0593  POP CX
  00ee:0594  MOV AX,word ptr [BP + 0xc]
  00ee:0597  ADD AX,word ptr [0x50]
  00ee:059b  MOV [0x50],AX
  00ee:059e  MOV BL,0x1
  00ee:05a0  PUSH BX
  00ee:05a1  LES BX,[0x4c]
  00ee:05a5  PUSH ES
  00ee:05a6  PUSH BX
  00ee:05a7  PUSH AX
  00ee:05a8  LES BX,[BP + 0x8]
  00ee:05ab  PUSH ES
  00ee:05ac  PUSH BX
  00ee:05ad  CALLF 0x01f0:007e
  00ee:05b2  CMP AX,-0x1
  00ee:05b5  JG 0x00ee:05bc
  00ee:05b7  MOV AX,0xfef8
  00ee:05ba  JMP 0x00ee:05bf
  00ee:05bc  MOV AX,0x2
  00ee:05bf  POP BP
  00ee:05c0  POP DS
  00ee:05c1  RETF 0xe

FUN_00ee_05c4:
  00ee:05c4  PUSH BP
  00ee:05c5  MOV BP,SP
  00ee:05c7  MOV AX,0x0
  00ee:05ca  MOV DX,AX
  00ee:05cc  LES BX,[BP + 0x4]
  00ee:05cf  MOV word ptr ES:[BX],AX
  00ee:05d2  MOV word ptr ES:[BX + 0x2],DX
  00ee:05d6  LES AX,[BP + 0x8]
  00ee:05d9  PUSH ES
  00ee:05da  PUSH AX
  00ee:05db  MOV BX,AX
  00ee:05dd  LEA CX,[BX + 0x7a]
  00ee:05e0  PUSH ES
  00ee:05e1  PUSH CX
  00ee:05e2  MOV ES,word ptr [BP + -0x2]
  00ee:05e5  PUSH word ptr ES:[BX + 0x8e]
  00ee:05ea  MOV AX,0x54
  00ee:05ed  PUSH DS
  00ee:05ee  PUSH AX
  00ee:05ef  CALLF 0x00ee:053d
  00ee:05f4  MOV [0x5c],AX
  00ee:05f7  CMP AX,-0x1
  00ee:05fa  JLE 0x00ee:0658
  00ee:05fc  LES BX,[0x54]
  00ee:0600  PUSH ES
  00ee:0601  PUSH BX
  00ee:0602  LES BX,[BP + 0x4]
  00ee:0605  PUSH ES
  00ee:0606  PUSH BX
  00ee:0607  CALLF 0x00ea:0002
  00ee:060c  MOV [0x5c],AX
  00ee:060f  LES BX,[0x54]
  00ee:0613  PUSH ES
  00ee:0614  PUSH BX
  00ee:0615  CALLF 0x01fa:0090
  00ee:061a  MOV [0x5e],AX
  00ee:061d  MOV AX,0x2
  00ee:0620  CMP word ptr [0x5c],AX
  00ee:0624  JGE 0x00ee:0687
  00ee:0626  LES BX,[BP + 0x8]
  00ee:0629  LEA DI,[BX + 0x7a]
  00ee:062c  MOV SI,0xa2
  00ee:062f  MOV CX,0x9
  00ee:0632  CLD
  00ee:0633  MOVSB.REP ES:DI,SI
  00ee:0635  MOV AX,0x9
  00ee:0638  LES BX,[BP + 0x8]
  00ee:063b  MOV word ptr ES:[BX + 0x8e],AX
  00ee:0640  PUSH ES
  00ee:0641  PUSH BX
  00ee:0642  LEA CX,[BX + 0x7a]
  00ee:0645  PUSH ES
  00ee:0646  PUSH CX
  00ee:0647  PUSH AX
  00ee:0648  MOV AX,0x54
  00ee:064b  PUSH DS
  00ee:064c  PUSH AX
  00ee:064d  CALLF 0x00ee:053d
  00ee:0652  MOV [0x5c],AX
  00ee:0655  CMP AX,-0x1
  00ee:0658  JLE 0x00ee:0684
  00ee:065a  LES BX,[0x54]
  00ee:065e  PUSH ES
  00ee:065f  PUSH BX
  00ee:0660  LES BX,[BP + 0x4]
  00ee:0663  PUSH ES
  00ee:0664  PUSH BX
  00ee:0665  CALLF 0x00ea:0002
  00ee:066a  MOV [0x5c],AX
  00ee:066d  LES BX,[0x54]
  00ee:0671  PUSH ES
  00ee:0672  PUSH BX
  00ee:0673  CALLF 0x01fa:0090
  00ee:0678  MOV [0x5e],AX
  00ee:067b  MOV AX,0x2
  00ee:067e  CMP word ptr [0x5c],AX
  00ee:0682  JGE 0x00ee:0687
  00ee:0684  MOV AX,0xfee8
  00ee:0687  POP BP
  00ee:0688  RET 0x8

HELNOD_11_MAY_84_068b:
  00ee:068b  PUSH DS
  00ee:068c  MOV DS,word ptr CS:[0x0]
  00ee:0691  PUSH BP
  00ee:0692  MOV BP,SP
  00ee:0694  LES BX,[BP + 0x8]
  00ee:0697  PUSH ES
  00ee:0698  PUSH BX
  00ee:0699  CALL 0x00ee:00c1
  00ee:069c  MOV [0x86],AX
  00ee:069f  CMP AX,-0x1
  00ee:06a2  JLE 0x00ee:06fc
  00ee:06a4  LES BX,[BP + 0x8]
  00ee:06a7  PUSH ES
  00ee:06a8  PUSH BX
  00ee:06a9  CALL 0x00ee:0002
  00ee:06ac  MOV [0x86],AX
  00ee:06af  CMP AX,-0x1
  00ee:06b2  JLE 0x00ee:06a2
  00ee:06b4  LES BX,[BP + 0x8]
  00ee:06b7  PUSH ES
  00ee:06b8  PUSH BX
  00ee:06b9  MOV AX,0x80
  00ee:06bc  PUSH DS
  00ee:06bd  PUSH AX
  00ee:06be  CALL 0x00ee:05c4
  00ee:06c1  MOV [0x86],AX
  00ee:06c4  CMP AX,-0x1
  00ee:06c7  JLE 0x00ee:06a2
  00ee:06c9  MOV AL,0x0
  00ee:06cb  MOV DI,0x60
  00ee:06ce  MOV CX,0x6
  00ee:06d1  PUSH DS
  00ee:06d2  POP ES
  00ee:06d3  CLD
  00ee:06d4  STOSB.REP ES:DI
  00ee:06d6  MOV word ptr [0x64],0x0
  00ee:06dc  LES AX,[0x80]
  00ee:06e0  MOV [0x60],AX
  00ee:06e3  MOV word ptr [0x62],ES
  00ee:06e7  LES BX,[BP + 0x8]
  00ee:06ea  PUSH ES
  00ee:06eb  PUSH BX
  00ee:06ec  MOV AX,0x60
  00ee:06ef  PUSH DS
  00ee:06f0  PUSH AX
  00ee:06f1  CALLF 0x00ee:0180
  00ee:06f6  MOV [0x86],AX
  00ee:06f9  CMP AX,-0x1
  00ee:06fc  JLE 0x00ee:077c
  00ee:06fe  MOV AL,0x0
  00ee:0700  MOV DI,0x66
  00ee:0703  MOV CX,0x10
  00ee:0706  PUSH DS
  00ee:0707  POP ES
  00ee:0708  CLD
  00ee:0709  STOSB.REP ES:DI
  00ee:070b  LES BX,[BP + 0x8]
  00ee:070e  MOV AX,word ptr ES:[BX + 0x96]
  00ee:0713  MOV [0x66],AX
  00ee:0716  MOV AX,0x0
  00ee:0719  MOV [0x68],AX
  00ee:071c  MOV DX,0x0
  00ee:071f  MOV [0x6c],AX
  00ee:0722  MOV word ptr [0x6e],DX
  00ee:0726  MOV AX,0x0
  00ee:0729  MOV DX,AX
  00ee:072b  MOV [0x70],AX
  00ee:072e  MOV word ptr [0x72],DX
  00ee:0732  PUSH ES
  00ee:0733  PUSH BX
  00ee:0734  MOV AX,0x60
  00ee:0737  PUSH DS
  00ee:0738  PUSH AX
  00ee:0739  MOV AX,0x66
  00ee:073c  PUSH DS
  00ee:073d  PUSH AX
  00ee:073e  MOV AX,0x70
  00ee:0741  PUSH DS
  00ee:0742  PUSH AX
  00ee:0743  CALLF 0x00f2:0806
  00ee:0748  MOV [0x86],AX
  00ee:074b  CMP AX,-0x1
  00ee:074e  JG 0x00ee:0762
  00ee:0750  LES BX,[BP + 0x8]
  00ee:0753  PUSH ES
  00ee:0754  PUSH BX
  00ee:0755  CALLF 0x00ee:02b2
  00ee:075a  MOV [0x84],AX
  00ee:075d  MOV AX,[0x86]
  00ee:0760  JMP 0x00ee:077c
  00ee:0762  LES BX,[BP + 0x8]
  00ee:0765  PUSH ES
  00ee:0766  PUSH BX
  00ee:0767  MOV AX,0x66
  00ee:076a  PUSH DS
  00ee:076b  PUSH AX
  00ee:076c  CALLF 0x00ee:01dc
  00ee:0771  MOV [0x86],AX
  00ee:0774  CMP AX,-0x1
  00ee:0777  JLE 0x00ee:077c
  00ee:0779  MOV AX,0x2
  00ee:077c  POP BP
  00ee:077d  POP DS
  00ee:077e  RETF 0x4

HELNOD_11_MAY_84_0781:
  00ee:0781  PUSH DS
  00ee:0782  MOV DS,word ptr CS:[0x0]
  00ee:0787  PUSH BP
  00ee:0788  MOV BP,SP
  00ee:078a  MOV AX,0x2
  00ee:078d  MOV [0x92],AX
  00ee:0790  MOV [0x90],AX
  00ee:0793  CMP word ptr [0x90],0x2
  00ee:0798  JL 0x00ee:07a6
  00ee:079a  LES BX,[BP + 0x8]
  00ee:079d  PUSH ES
  00ee:079e  PUSH BX
  00ee:079f  CALLF 0x00ee:0385
  00ee:07a4  JMP 0x00ee:0790
  00ee:07a6  LES BX,[BP + 0x8]
  00ee:07a9  LES AX,ES:[BX + 0x98]
  00ee:07ae  MOV DI,ES
  00ee:07b0  OR DI,AX
  00ee:07b2  JZ 0x00ee:07cd
  00ee:07b4  PUSH ES
  00ee:07b5  PUSH AX
  00ee:07b6  CALLF 0x01fa:0090
  00ee:07bb  CMP AX,-0x1
  00ee:07be  JG 0x00ee:07cd
  00ee:07c0  CMP word ptr [0x92],0x2
  00ee:07c5  JL 0x00ee:07cd
  00ee:07c7  MOV word ptr [0x92],0xfefe
  00ee:07cd  MOV AX,0x0
  00ee:07d0  MOV DX,AX
  00ee:07d2  LES BX,[BP + 0x8]
  00ee:07d5  MOV word ptr ES:[BX + 0x98],AX
  00ee:07da  MOV word ptr ES:[BX + 0x9a],DX
  00ee:07df  MOV word ptr ES:[BX + 0x9c],0x0
  00ee:07e6  MOV word ptr ES:[BX + 0x9e],0xffff
  00ee:07ed  MOV word ptr [0x90],0x2
  00ee:07f3  CMP word ptr [0x90],0x2
  00ee:07f8  JL 0x00ee:0809
  00ee:07fa  LES BX,[BP + 0x8]
  00ee:07fd  PUSH ES
  00ee:07fe  PUSH BX
  00ee:07ff  CALLF 0x00ee:02b2
  00ee:0804  MOV [0x90],AX
  00ee:0807  JMP 0x00ee:07f3
  00ee:0809  LES BX,[BP + 0x8]
  00ee:080c  LES AX,ES:[BX + 0x90]
  00ee:0811  MOV DI,ES
  00ee:0813  OR DI,AX
  00ee:0815  JZ 0x00ee:0830
  00ee:0817  PUSH ES
  00ee:0818  PUSH AX
  00ee:0819  CALLF 0x01fa:0090
  00ee:081e  CMP AX,-0x1
  00ee:0821  JG 0x00ee:0830
  00ee:0823  CMP word ptr [0x92],0x2
  00ee:0828  JL 0x00ee:0830
  00ee:082a  MOV word ptr [0x92],0xfefe
  00ee:0830  MOV AX,0x0
  00ee:0833  MOV DX,AX
  00ee:0835  LES BX,[BP + 0x8]
  00ee:0838  MOV word ptr ES:[BX + 0x90],AX
  00ee:083d  MOV word ptr ES:[BX + 0x92],DX
  00ee:0842  MOV word ptr ES:[BX + 0x94],0x0
  00ee:0849  MOV word ptr ES:[BX + 0x96],0xffff
  00ee:0850  MOV AX,[0x92]
  00ee:0853  POP BP
  00ee:0854  POP DS
  00ee:0855  RETF 0x4

HELNOD_11_MAY_84_0858:
  00ee:0858  PUSH DS
  00ee:0859  MOV DS,word ptr CS:[0x0]
  00ee:085e  PUSH BP
  00ee:085f  MOV BP,SP
  00ee:0861  MOV word ptr [0x94],0x0
  00ee:0867  MOV AX,word ptr [BP + 0x8]
  00ee:086a  CMP AX,word ptr [0x94]
  00ee:086e  JBE 0x00ee:0888
  00ee:0870  LES BX,[BP + 0xa]
  00ee:0873  PUSH ES
  00ee:0874  PUSH BX
  00ee:0875  CALLF 0x00ee:0385
  00ee:087a  MOV [0x96],AX
  00ee:087d  CMP AX,-0x1
  00ee:0880  JLE 0x00ee:0895
  00ee:0882  INC word ptr [0x94]
  00ee:0886  JMP 0x00ee:0867
  00ee:0888  LES BX,[BP + 0xa]
  00ee:088b  PUSH ES
  00ee:088c  PUSH BX
  00ee:088d  CALLF 0x00f4:081a
  00ee:0892  MOV [0x96],AX
  00ee:0895  POP BP
  00ee:0896  POP DS
  00ee:0897  RETF 0x6

HELNOD_11_MAY_84_089a:
  00ee:089a  PUSH DS
  00ee:089b  MOV DS,word ptr CS:[0x0]
  00ee:08a0  PUSH BP
  00ee:08a1  MOV BP,SP
  00ee:08a3  LES BX,[BP + 0xa]
  00ee:08a6  PUSH ES
  00ee:08a7  PUSH BX
  00ee:08a8  CALL 0x00ee:0002
  00ee:08ab  MOV [0x98],AX
  00ee:08ae  CMP AX,-0x1
  00ee:08b1  JLE 0x00ee:08e0
  00ee:08b3  LES BX,[BP + 0xa]
  00ee:08b6  PUSH ES
  00ee:08b7  PUSH BX
  00ee:08b8  CALL 0x00ee:00c1
  00ee:08bb  MOV [0x98],AX
  00ee:08be  CMP AX,-0x1
  00ee:08c1  JLE 0x00ee:08e0
  00ee:08c3  LES BX,[BP + 0xa]
  00ee:08c6  PUSH ES
  00ee:08c7  PUSH BX
  00ee:08c8  PUSH word ptr [BP + 0x8]
  00ee:08cb  CALLF 0x00f4:0d37
  00ee:08d0  MOV [0x98],AX
  00ee:08d3  LES BX,[BP + 0xa]
  00ee:08d6  PUSH ES
  00ee:08d7  PUSH BX
  00ee:08d8  CALLF 0x00f2:149c
  00ee:08dd  MOV AX,[0x98]
  00ee:08e0  POP BP
  00ee:08e1  POP DS
  00ee:08e2  RETF 0x6

HELNOD_11_MAY_84_08e5:
  00ee:08e5  PUSH DS
  00ee:08e6  MOV DS,word ptr CS:[0x0]
  00ee:08eb  PUSH BP
  00ee:08ec  MOV BP,SP
  00ee:08ee  LES BX,[BP + 0xa]
  00ee:08f1  PUSH ES
  00ee:08f2  PUSH BX
  00ee:08f3  MOV AX,0x9a
  00ee:08f6  PUSH DS
  00ee:08f7  PUSH AX
  00ee:08f8  MOV AX,0x0
  00ee:08fb  PUSH AX
  00ee:08fc  CALLF 0x00ee:04f6
  00ee:0901  LES AX,[0x9a]
  00ee:0905  MOV DI,ES
  00ee:0907  OR DI,AX
  00ee:0909  JZ 0x00ee:0937
  00ee:090b  MOV BX,AX
  00ee:090d  MOV AX,word ptr ES:[BX + 0x4]
  00ee:0911  CMP AX,word ptr [BP + 0x8]
  00ee:0914  JZ 0x00ee:0937
  00ee:0916  LES BX,[BP + 0xa]
  00ee:0919  PUSH ES
  00ee:091a  PUSH BX
  00ee:091b  CALLF 0x00ee:0385
  00ee:0920  MOV [0x9e],AX
  00ee:0923  CMP AX,-0x1
  00ee:0926  JLE 0x00ee:0944
  00ee:0928  LES BX,[BP + 0xa]
  00ee:092b  PUSH ES
  00ee:092c  PUSH BX
  00ee:092d  PUSH word ptr [BP + 0x8]
  00ee:0930  CALLF 0x00ee:089a
  00ee:0935  JMP 0x00ee:0941
  00ee:0937  LES BX,[BP + 0xa]
  00ee:093a  PUSH ES
  00ee:093b  PUSH BX
  00ee:093c  CALLF 0x00f4:081a
  00ee:0941  MOV [0x9e],AX
  00ee:0944  POP BP
  00ee:0945  POP DS
  00ee:0946  RETF 0x6

HELNOD_11_MAY_84_0949:
  00ee:0949  PUSH DS
  00ee:094a  MOV DS,word ptr CS:[0x0]
  00ee:094f  PUSH BP
  00ee:0950  MOV BP,SP
  00ee:0952  LES BX,[BP + 0x8]
  00ee:0955  MOV CX,0x9
  00ee:0958  CMP word ptr ES:[BX + 0x8e],CX
  00ee:095d  JNZ 0x00ee:09aa
  00ee:095f  LEA SI,[BX + 0x7a]
  00ee:0962  MOV DI,0xab
  00ee:0965  PUSH DS
  00ee:0966  PUSH ES
  00ee:0967  MOV ES,word ptr [BP + -0x2]
  00ee:096a  POP DS
  00ee:096b  CLD
  00ee:096c  MOV DX,CX
  00ee:096e  JCXZ 0x00ee:0976
  00ee:0970  CMPSB.REPE ES:DI,SI
  00ee:0972  JZ 0x00ee:096c
  00ee:0974  SUB DX,CX
  00ee:0976  DEC DX
  00ee:0977  POP DS
  00ee:0978  CMP DX,-0x1
  00ee:097b  JNZ 0x00ee:09aa
  00ee:097d  LES BX,[BP + 0x8]
  00ee:0980  MOV AX,word ptr ES:[BX + 0x9e]
  00ee:0985  OR AX,AX
  00ee:0987  JLE 0x00ee:0993
  00ee:0989  PUSH ES
  00ee:098a  PUSH BX
  00ee:098b  PUSH AX
  00ee:098c  CALLF 0x00ee:0858
  00ee:0991  JMP 0x00ee:099d
  00ee:0993  LES BX,[BP + 0x8]
  00ee:0996  PUSH ES
  00ee:0997  PUSH BX
  00ee:0998  CALLF 0x00f4:081a
  00ee:099d  MOV [0xa0],AX
  00ee:09a0  MOV AX,[0xa0]
  00ee:09a3  CMP AX,-0x1
  00ee:09a6  JG 0x00ee:09fd
  00ee:09a8  JMP 0x00ee:0a00
  00ee:09aa  LES BX,[BP + 0x8]
  00ee:09ad  PUSH ES
  00ee:09ae  PUSH BX
  00ee:09af  CALLF 0x00ee:0781
  00ee:09b4  MOV [0xa0],AX
  00ee:09b7  CMP AX,-0x1
  00ee:09ba  JLE 0x00ee:0a00
  00ee:09bc  LES BX,[BP + 0x8]
  00ee:09bf  MOV word ptr ES:[BX + 0x8e],0x9
  00ee:09c6  LES BX,[BP + 0x8]
  00ee:09c9  MOV CX,word ptr ES:[BX + 0x8e]
  00ee:09ce  LEA DI,[BX + 0x7a]
  00ee:09d1  MOV SI,0xab
  00ee:09d4  CLD
  00ee:09d5  MOVSB.REP ES:DI,SI
  00ee:09d7  LES BX,[BP + 0x8]
  00ee:09da  PUSH ES
  00ee:09db  PUSH BX
  00ee:09dc  CALLF 0x00ee:068b
  00ee:09e1  MOV [0xa0],AX
  00ee:09e4  CMP AX,-0x1
  00ee:09e7  JLE 0x00ee:0a00
  00ee:09e9  LES BX,[BP + 0x8]
  00ee:09ec  PUSH ES
  00ee:09ed  PUSH BX
  00ee:09ee  CALLF 0x00f2:149c
  00ee:09f3  LES BX,[BP + 0x8]
  00ee:09f6  PUSH ES
  00ee:09f7  PUSH BX
  00ee:09f8  CALLF 0x00f4:068d
  00ee:09fd  MOV AX,0x2
  00ee:0a00  POP BP
  00ee:0a01  POP DS
  00ee:0a02  RETF 0x4
