
FUN_000f_0002:
  000f:0002  PUSH BP
  000f:0003  MOV BP,SP
  000f:0005  CMP byte ptr [0x0],0x1
  000f:000a  JNZ 0x000f:0025
  000f:000c  LES BX,[BP + 0xc]
  000f:000f  PUSH ES
  000f:0010  PUSH BX
  000f:0011  MOV AX,0x0
  000f:0014  MOV DX,AX
  000f:0016  PUSH DX
  000f:0017  PUSH AX
  000f:0018  MOV AX,0x0
  000f:001b  PUSH DS
  000f:001c  PUSH AX
  000f:001d  MOV AL,0x0
  000f:001f  PUSH AX
  000f:0020  CALLF 0x0106:0002
  000f:0025  MOV AL,0x1
  000f:0027  MOV [0x0],AL
  000f:002a  MOV word ptr [0x1],0x18
  000f:0030  MOV [0x3],AL
  000f:0033  MOV CL,0x0
  000f:0035  MOV byte ptr [0x4],CL
  000f:0039  MOV word ptr [0x5],0x2
  000f:003f  MOV DX,word ptr [BP + 0x6]
  000f:0042  MOV word ptr [0x7],DX
  000f:0046  MOV byte ptr [0x9],CL
  000f:004a  MOV DX,word ptr [BP + 0xa]
  000f:004d  MOV word ptr [0xa],DX
  000f:0051  MOV DX,word ptr [BP + 0x8]
  000f:0054  MOV word ptr [0xc],DX
  000f:0058  MOV byte ptr [0xe],CL
  000f:005c  MOV word ptr [0xf],0xa
  000f:0062  MOV byte ptr [0x11],0x4
  000f:0067  MOV AH,0x0
  000f:0069  MOV [0x12],AX
  000f:006c  MOV [0x14],AX
  000f:006f  MOV AX,word ptr [BP + 0x4]
  000f:0072  MOV [0x16],AX
  000f:0075  MOV AX,0x0
  000f:0078  PUSH DS
  000f:0079  PUSH AX
  000f:007a  MOV AX,0x2000
  000f:007d  PUSH AX
  000f:007e  CALLF 0x0192:0002
  000f:0083  MOV [0x7],AX
  000f:0086  LES BX,[BP + 0xc]
  000f:0089  PUSH ES
  000f:008a  PUSH BX
  000f:008b  MOV AX,0x0
  000f:008e  MOV DX,AX
  000f:0090  PUSH DX
  000f:0091  PUSH AX
  000f:0092  MOV AX,0x0
  000f:0095  PUSH DS
  000f:0096  PUSH AX
  000f:0097  MOV AL,0x0
  000f:0099  PUSH AX
  000f:009a  CALLF 0x0108:0002
  000f:009f  POP BP
  000f:00a0  RET 0xc

FUN_000f_00a3:
  000f:00a3  PUSH BP
  000f:00a4  MOV BP,SP
  000f:00a6  PUSH CX
  000f:00a7  PUSH CX
  000f:00a8  CMP byte ptr [0x0],0x1
  000f:00ad  JNZ 0x000f:00c8
  000f:00af  LES BX,[BP + 0x8]
  000f:00b2  PUSH ES
  000f:00b3  PUSH BX
  000f:00b4  MOV AX,0x0
  000f:00b7  MOV DX,AX
  000f:00b9  PUSH DX
  000f:00ba  PUSH AX
  000f:00bb  MOV AX,0x0
  000f:00be  PUSH DS
  000f:00bf  PUSH AX
  000f:00c0  MOV AL,0x0
  000f:00c2  PUSH AX
  000f:00c3  CALLF 0x0106:0002
  000f:00c8  MOV AX,word ptr [BP + 0x6]
  000f:00cb  OR AX,word ptr [BP + 0x4]
  000f:00ce  JZ 0x000f:0117
  000f:00d0  MOV AX,0x0
  000f:00d3  MOV DX,AX
  000f:00d5  MOV word ptr [BP + -0x4],AX
  000f:00d8  MOV word ptr [BP + -0x2],DX
  000f:00db  LES BX,[BP + 0x4]
  000f:00de  PUSH ES
  000f:00df  PUSH BX
  000f:00e0  LES BX,[BP + -0x4]
  000f:00e3  PUSH ES
  000f:00e4  PUSH BX
  000f:00e5  MOV AL,0x8
  000f:00e7  PUSH AX
  000f:00e8  MOV AL,0xff
  000f:00ea  PUSH AX
  000f:00eb  CALLF 0x0130:0002
  000f:00f0  MOV word ptr [BP + -0x4],BX
  000f:00f3  MOV word ptr [BP + -0x2],ES
  000f:00f6  MOV AX,ES
  000f:00f8  OR AX,BX
  000f:00fa  JZ 0x000f:0117
  000f:00fc  LES BX,[BP + 0x8]
  000f:00ff  PUSH ES
  000f:0100  PUSH BX
  000f:0101  MOV AX,0x0
  000f:0104  MOV DX,AX
  000f:0106  PUSH DX
  000f:0107  PUSH AX
  000f:0108  LES BX,[BP + -0x4]
  000f:010b  PUSH ES
  000f:010c  PUSH BX
  000f:010d  MOV AL,0x0
  000f:010f  PUSH AX
  000f:0110  CALLF 0x0106:0002
  000f:0115  JMP 0x000f:00db
  000f:0117  MOV SP,BP
  000f:0119  POP BP
  000f:011a  RET 0x8

FUN_000f_011d:
  000f:011d  PUSH BP
  000f:011e  MOV BP,SP
  000f:0120  LES BX,[BP + 0x4]
  000f:0123  PUSH ES
  000f:0124  PUSH BX
  000f:0125  MOV AL,0xff
  000f:0127  PUSH AX
  000f:0128  CALLF 0x01a0:0002
  000f:012d  LES BX,[BP + 0x4]
  000f:0130  MOV word ptr ES:[BX + 0x5],AX
  000f:0134  LES BX,[BP + 0x8]
  000f:0137  PUSH ES
  000f:0138  PUSH BX
  000f:0139  MOV AX,0x0
  000f:013c  MOV DX,AX
  000f:013e  PUSH DX
  000f:013f  PUSH AX
  000f:0140  LES BX,[BP + 0x4]
  000f:0143  PUSH ES
  000f:0144  PUSH BX
  000f:0145  MOV AL,0x0
  000f:0147  PUSH AX
  000f:0148  CALLF 0x0108:0002
  000f:014d  POP BP
  000f:014e  RET 0x8

FUN_000f_0151:
  000f:0151  PUSH BP
  000f:0152  MOV BP,SP
  000f:0154  SUB SP,0x6
  000f:0157  LES BX,[BP + 0xc]
  000f:015a  MOV AX,word ptr ES:[BX + 0x2]
  000f:015e  MOV word ptr [BP + -0x6],AX
  000f:0161  CMP AX,0x1
  000f:0164  JNC 0x000f:0169
  000f:0166  JMP 0x000f:0228
  000f:0169  MOV AX,0x50
  000f:016c  CMP word ptr [BP + -0x6],AX
  000f:016f  JBE 0x000f:0174
  000f:0171  MOV word ptr [BP + -0x6],AX
  000f:0174  MOV AX,0xbe
  000f:0177  PUSH DS
  000f:0178  PUSH AX
  000f:0179  LES BX,[BP + 0x8]
  000f:017c  PUSH word ptr ES:[BX]
  000f:017f  CALLF 0x01e2:0002
  000f:0184  MOV word ptr [BP + -0x4],BX
  000f:0187  MOV word ptr [BP + -0x2],ES
  000f:018a  MOV AL,0x1
  000f:018c  MOV byte ptr ES:[BX],AL
  000f:018f  MOV CX,word ptr [BP + -0x6]
  000f:0192  DEC CX
  000f:0193  SHL CX,0x1
  000f:0195  PUSH CX
  000f:0196  ADD CX,0x18
  000f:0199  MOV word ptr ES:[BX + 0x1],CX
  000f:019d  MOV byte ptr ES:[BX + 0x3],AL
  000f:01a1  MOV CL,0x0
  000f:01a3  MOV byte ptr ES:[BX + 0x4],CL
  000f:01a7  MOV word ptr ES:[BX + 0x5],0x2
  000f:01ad  MOV DX,word ptr [0xb8]
  000f:01b1  MOV word ptr ES:[BX + 0x7],DX
  000f:01b5  MOV byte ptr ES:[BX + 0x9],CL
  000f:01b9  MOV DX,word ptr [BP + 0x14]
  000f:01bc  MOV word ptr ES:[BX + 0xa],DX
  000f:01c0  MOV DX,word ptr [BP + 0x12]
  000f:01c3  MOV word ptr ES:[BX + 0xc],DX
  000f:01c7  MOV byte ptr ES:[BX + 0xe],CL
  000f:01cb  POP CX
  000f:01cc  ADD CX,0xa
  000f:01cf  MOV word ptr ES:[BX + 0xf],CX
  000f:01d3  MOV byte ptr ES:[BX + 0x11],AL
  000f:01d7  MOV CX,word ptr [BP + -0x6]
  000f:01da  MOV word ptr ES:[BX + 0x12],CX
  000f:01de  MOV AH,0x0
  000f:01e0  MOV word ptr ES:[BX + 0x14],AX
  000f:01e4  LES SI,[BP + 0xc]
  000f:01e7  LEA AX,[SI + 0x8]
  000f:01ea  PUSH ES
  000f:01eb  PUSH AX
  000f:01ec  LES BX,[BP + -0x4]
  000f:01ef  LEA AX,[BX + 0x16]
  000f:01f2  PUSH ES
  000f:01f3  PUSH AX
  000f:01f4  PUSH CX
  000f:01f5  CALLF 0x0194:0002
  000f:01fa  LES AX,[BP + -0x4]
  000f:01fd  PUSH ES
  000f:01fe  LES BX,[BP + 0x4]
  000f:0201  MOV word ptr ES:[BX],AX
  000f:0204  POP DX
  000f:0205  MOV word ptr ES:[BX + 0x2],DX
  000f:0209  MOV BX,AX
  000f:020b  MOV DX,ES
  000f:020d  MOV CX,word ptr ES:[BX + 0x1]
  000f:0211  LES SI,[BP + 0x8]
  000f:0214  ADD word ptr ES:[SI],CX
  000f:0217  PUSH DX
  000f:0218  PUSH AX
  000f:0219  PUSH word ptr [BP + 0x10]
  000f:021c  CALLF 0x0192:0002
  000f:0221  LES BX,[BP + -0x4]
  000f:0224  MOV word ptr ES:[BX + 0x7],AX
  000f:0228  MOV SP,BP
  000f:022a  POP BP
  000f:022b  RET 0x16

FUN_000f_022e:
  000f:022e  PUSH BP
  000f:022f  MOV BP,SP
  000f:0231  SUB SP,0x14
  000f:0234  MOV AX,0xbe
  000f:0237  PUSH DS
  000f:0238  PUSH AX
  000f:0239  LES BX,[BP + 0x10]
  000f:023c  PUSH word ptr ES:[BX]
  000f:023f  CALLF 0x01e2:0002
  000f:0244  MOV word ptr [BP + -0x10],BX
  000f:0247  MOV word ptr [BP + -0xe],ES
  000f:024a  LES BX,[BP + 0x14]
  000f:024d  LES AX,ES:[BX + 0x4]
  000f:0251  MOV word ptr [BP + -0x8],AX
  000f:0254  MOV word ptr [BP + -0x6],ES
  000f:0257  PUSH ES
  000f:0258  PUSH AX
  000f:0259  MOV BX,AX
  000f:025b  PUSH word ptr ES:[BX + 0x1]
  000f:025f  CALLF 0x01e2:0002
  000f:0264  MOV word ptr [BP + -0xc],BX
  000f:0267  MOV word ptr [BP + -0xa],ES
  000f:026a  MOV AX,word ptr ES:[BX + 0xa]
  000f:026e  LES SI,[BP + 0x8]
  000f:0271  MOV word ptr ES:[SI],AX
  000f:0274  LES BX,[BP + -0xc]
  000f:0277  MOV CX,word ptr ES:[BX + 0xc]
  000f:027b  LES SI,[BP + 0x4]
  000f:027e  MOV word ptr ES:[SI],CX
  000f:0281  LES BX,[BP + -0xc]
  000f:0284  MOV DX,word ptr ES:[BX + 0x11]
  000f:0288  MOV word ptr [BP + -0x2],DX
  000f:028b  MOV BX,word ptr ES:[BX + 0x13]
  000f:028f  MOV word ptr [BP + -0x4],BX
  000f:0292  LES DI,[BP + 0x18]
  000f:0295  PUSH ES
  000f:0296  PUSH DI
  000f:0297  ADD AX,DX
  000f:0299  MOV DX,0x2
  000f:029c  ADD AX,DX
  000f:029e  PUSH AX
  000f:029f  ADD CX,BX
  000f:02a1  ADD CX,DX
  000f:02a3  PUSH CX
  000f:02a4  MOV AX,0xd
  000f:02a7  PUSH AX
  000f:02a8  MOV AX,0x1c
  000f:02ab  PUSH AX
  000f:02ac  CALLF 0x0180:004e
  000f:02b1  CMP AX,-0x1
  000f:02b4  JLE 0x000f:02c7
  000f:02b6  MOV AX,word ptr [BP + -0x2]
  000f:02b9  LES BX,[BP + 0x8]
  000f:02bc  ADD AX,word ptr ES:[BX]
  000f:02bf  MOV CX,0x2
  000f:02c2  ADD AX,CX
  000f:02c4  JMP 0x000f:0395
  000f:02c7  LES BX,[BP + 0x18]
  000f:02ca  PUSH ES
  000f:02cb  PUSH BX
  000f:02cc  LES BX,[BP + 0x8]
  000f:02cf  MOV AX,word ptr ES:[BX]
  000f:02d2  MOV CX,0x1c
  000f:02d5  SUB AX,CX
  000f:02d7  MOV DX,0x2
  000f:02da  SUB AX,DX
  000f:02dc  PUSH AX
  000f:02dd  LES BX,[BP + 0x4]
  000f:02e0  MOV AX,word ptr ES:[BX]
  000f:02e3  MOV BX,0xd
  000f:02e6  SUB AX,BX
  000f:02e8  SUB AX,DX
  000f:02ea  PUSH AX
  000f:02eb  PUSH BX
  000f:02ec  PUSH CX
  000f:02ed  CALLF 0x0180:004e
  000f:02f2  CMP AX,-0x1
  000f:02f5  JLE 0x000f:0307
  000f:02f7  LES BX,[BP + 0x8]
  000f:02fa  MOV AX,word ptr ES:[BX]
  000f:02fd  SUB AX,0x1c
  000f:0300  MOV CX,0x2
  000f:0303  SUB AX,CX
  000f:0305  JMP 0x000f:0346
  000f:0307  LES BX,[BP + 0x18]
  000f:030a  PUSH ES
  000f:030b  PUSH BX
  000f:030c  MOV AX,word ptr [BP + -0x2]
  000f:030f  LES BX,[BP + 0x8]
  000f:0312  ADD AX,word ptr ES:[BX]
  000f:0315  MOV CX,0x2
  000f:0318  ADD AX,CX
  000f:031a  PUSH AX
  000f:031b  LES BX,[BP + 0x4]
  000f:031e  MOV AX,word ptr ES:[BX]
  000f:0321  MOV DX,0xd
  000f:0324  SUB AX,DX
  000f:0326  SUB AX,CX
  000f:0328  PUSH AX
  000f:0329  PUSH DX
  000f:032a  MOV AX,0x1c
  000f:032d  PUSH AX
  000f:032e  CALLF 0x0180:004e
  000f:0333  CMP AX,-0x1
  000f:0336  JLE 0x000f:0356
  000f:0338  MOV AX,word ptr [BP + -0x2]
  000f:033b  LES BX,[BP + 0x8]
  000f:033e  ADD AX,word ptr ES:[BX]
  000f:0341  MOV CX,0x2
  000f:0344  ADD AX,CX
  000f:0346  MOV word ptr ES:[BX],AX
  000f:0349  LES BX,[BP + 0x4]
  000f:034c  MOV AX,word ptr ES:[BX]
  000f:034f  SUB AX,0xd
  000f:0352  SUB AX,CX
  000f:0354  JMP 0x000f:03b1
  000f:0356  LES BX,[BP + 0x18]
  000f:0359  PUSH ES
  000f:035a  PUSH BX
  000f:035b  LES BX,[BP + 0x8]
  000f:035e  MOV AX,word ptr ES:[BX]
  000f:0361  MOV CX,0x1c
  000f:0364  SUB AX,CX
  000f:0366  MOV DX,0x2
  000f:0369  SUB AX,DX
  000f:036b  PUSH AX
  000f:036c  MOV AX,word ptr [BP + -0x4]
  000f:036f  LES BX,[BP + 0x4]
  000f:0372  ADD AX,word ptr ES:[BX]
  000f:0375  ADD AX,DX
  000f:0377  PUSH AX
  000f:0378  MOV AX,0xd
  000f:037b  PUSH AX
  000f:037c  PUSH CX
  000f:037d  CALLF 0x0180:004e
  000f:0382  CMP AX,-0x1
  000f:0385  JLE 0x000f:03a5
  000f:0387  LES BX,[BP + 0x8]
  000f:038a  MOV AX,word ptr ES:[BX]
  000f:038d  SUB AX,0x1c
  000f:0390  MOV CX,0x2
  000f:0393  SUB AX,CX
  000f:0395  MOV word ptr ES:[BX],AX
  000f:0398  MOV AX,word ptr [BP + -0x4]
  000f:039b  LES BX,[BP + 0x4]
  000f:039e  ADD AX,word ptr ES:[BX]
  000f:03a1  ADD AX,CX
  000f:03a3  JMP 0x000f:03b1
  000f:03a5  MOV AX,0x0
  000f:03a8  LES BX,[BP + 0x8]
  000f:03ab  MOV word ptr ES:[BX],AX
  000f:03ae  LES BX,[BP + 0x4]
  000f:03b1  MOV word ptr ES:[BX],AX
  000f:03b4  MOV AL,0x1
  000f:03b6  LES BX,[BP + -0x10]
  000f:03b9  MOV byte ptr ES:[BX],AL
  000f:03bc  MOV CX,0x16
  000f:03bf  MOV word ptr ES:[BX + 0x1],CX
  000f:03c3  MOV byte ptr ES:[BX + 0x3],AL
  000f:03c7  MOV AL,0x0
  000f:03c9  MOV byte ptr ES:[BX + 0x4],AL
  000f:03cd  MOV DX,0x2
  000f:03d0  MOV word ptr ES:[BX + 0x5],DX
  000f:03d4  MOV AX,[0xba]
  000f:03d7  MOV word ptr ES:[BX + 0x7],AX
  000f:03db  MOV AL,0x0
  000f:03dd  MOV byte ptr ES:[BX + 0x9],AL
  000f:03e1  PUSH ES
  000f:03e2  LES SI,[BP + 0x8]
  000f:03e5  MOV SI,word ptr ES:[SI]
  000f:03e8  POP ES
  000f:03e9  MOV word ptr ES:[BX + 0xa],SI
  000f:03ed  PUSH ES
  000f:03ee  LES SI,[BP + 0x4]
  000f:03f1  MOV SI,word ptr ES:[SI]
  000f:03f4  POP ES
  000f:03f5  MOV word ptr ES:[BX + 0xc],SI
  000f:03f9  MOV byte ptr ES:[BX + 0xe],DL
  000f:03fd  MOV word ptr ES:[BX + 0xf],0x8
  000f:0403  MOV word ptr ES:[BX + 0x11],0x1c
  000f:0409  MOV word ptr ES:[BX + 0x13],0xd
  000f:040f  MOV byte ptr ES:[BX + 0x15],AL
  000f:0413  PUSH ES
  000f:0414  LES SI,[BP + 0xc]
  000f:0417  MOV word ptr ES:[SI],BX
  000f:041a  POP DX
  000f:041b  MOV word ptr ES:[SI + 0x2],DX
  000f:041f  LES BX,[BP + 0x10]
  000f:0422  ADD word ptr ES:[BX],CX
  000f:0425  MOV SP,BP
  000f:0427  POP BP
  000f:0428  RET 0x18

FUN_000f_042b:
  000f:042b  PUSH BP
  000f:042c  MOV BP,SP
  000f:042e  SUB SP,0xa
  000f:0431  CMP word ptr [BP + 0x8],0x0
  000f:0435  JNZ 0x000f:0443
  000f:0437  LES BX,[BP + 0x4]
  000f:043a  MOV byte ptr ES:[BX],0x30
  000f:043e  MOV AX,0x1
  000f:0441  JMP 0x000f:0495
  000f:0443  MOV word ptr [BP + -0x2],0x0
  000f:0448  MOV AX,word ptr [BP + 0x8]
  000f:044b  OR AX,AX
  000f:044d  JZ 0x000f:046e
  000f:044f  MOV CX,0xa
  000f:0452  XOR DX,DX
  000f:0454  DIV CX
  000f:0456  ADD DL,0x30
  000f:0459  MOV SI,word ptr [BP + -0x2]
  000f:045c  MOV byte ptr [BP + SI + -0x9],DL
  000f:045f  MOV AX,word ptr [BP + 0x8]
  000f:0462  XOR DX,DX
  000f:0464  DIV CX
  000f:0466  MOV word ptr [BP + 0x8],AX
  000f:0469  INC word ptr [BP + -0x2]
  000f:046c  JMP 0x000f:0448
  000f:046e  MOV AX,word ptr [BP + -0x2]
  000f:0471  MOV word ptr [BP + -0x4],AX
  000f:0474  MOV AX,word ptr [BP + -0x2]
  000f:0477  OR AX,AX
  000f:0479  JZ 0x000f:0492
  000f:047b  DEC AX
  000f:047c  MOV SI,word ptr [BP + -0x4]
  000f:047f  SUB SI,word ptr [BP + -0x2]
  000f:0482  MOV DI,AX
  000f:0484  MOV CL,byte ptr [BP + DI + -0x9]
  000f:0487  LES BX,[BP + 0x4]
  000f:048a  MOV byte ptr ES:[BX + SI],CL
  000f:048d  MOV word ptr [BP + -0x2],AX
  000f:0490  JMP 0x000f:0474
  000f:0492  MOV AX,word ptr [BP + -0x4]
  000f:0495  MOV SP,BP
  000f:0497  POP BP
  000f:0498  RET 0x6

FUN_000f_049b:
  000f:049b  PUSH BP
  000f:049c  MOV BP,SP
  000f:049e  PUSH CX
  000f:049f  PUSH CX
  000f:04a0  MOV word ptr [BP + -0x2],0x0
  000f:04a5  MOV AX,word ptr [BP + -0x2]
  000f:04a8  CMP AX,0x1
  000f:04ab  JA 0x000f:04da
  000f:04ad  MOV CX,0x10
  000f:04b0  MUL CX
  000f:04b2  MOV BX,AX
  000f:04b4  MOV DL,byte ptr [BX + 0x270]
  000f:04b8  CMP DL,byte ptr [BP + 0x8]
  000f:04bb  JNZ 0x000f:04d5
  000f:04bd  MOV CL,byte ptr [BX + 0x26f]
  000f:04c1  MOV CH,0x0
  000f:04c3  MOV word ptr [BP + -0x4],CX
  000f:04c6  LEA SI,[BX + 0x261]
  000f:04ca  LES DI,[BP + 0x4]
  000f:04cd  CLD
  000f:04ce  MOVSB.REP ES:DI,SI
  000f:04d0  MOV AX,word ptr [BP + -0x4]
  000f:04d3  JMP 0x000f:04dd
  000f:04d5  INC word ptr [BP + -0x2]
  000f:04d8  JNZ 0x000f:04a5
  000f:04da  MOV AX,0x0
  000f:04dd  MOV SP,BP
  000f:04df  POP BP
  000f:04e0  RET 0x6

FUN_000f_04e3:
  000f:04e3  PUSH BP
  000f:04e4  MOV BP,SP
  000f:04e6  PUSH CX
  000f:04e7  PUSH CX
  000f:04e8  MOV word ptr [BP + -0x2],0x0
  000f:04ed  MOV AX,word ptr [BP + -0x2]
  000f:04f0  CMP AX,0x2
  000f:04f3  JA 0x000f:0524
  000f:04f5  MOV CX,0x10
  000f:04f8  MUL CX
  000f:04fa  MOV BX,AX
  000f:04fc  MOV DL,byte ptr [BX + 0x290]
  000f:0500  MOV DH,0x0
  000f:0502  CMP DX,word ptr [BP + 0x8]
  000f:0505  JNZ 0x000f:051f
  000f:0507  MOV CL,byte ptr [BX + 0x28f]
  000f:050b  MOV CH,0x0
  000f:050d  MOV word ptr [BP + -0x4],CX
  000f:0510  LEA SI,[BX + 0x281]
  000f:0514  LES DI,[BP + 0x4]
  000f:0517  CLD
  000f:0518  MOVSB.REP ES:DI,SI
  000f:051a  MOV AX,word ptr [BP + -0x4]
  000f:051d  JMP 0x000f:0527
  000f:051f  INC word ptr [BP + -0x2]
  000f:0522  JNZ 0x000f:04ed
  000f:0524  MOV AX,0x0
  000f:0527  MOV SP,BP
  000f:0529  POP BP
  000f:052a  RET 0x6

FUN_000f_052d:
  000f:052d  PUSH BP
  000f:052e  MOV BP,SP
  000f:0530  PUSH CX
  000f:0531  LES BX,[BP + 0x4]
  000f:0534  CMP byte ptr ES:[BX + 0x18],0xff
  000f:0539  JNZ 0x000f:056a
  000f:053b  LES BX,[BP + 0x8]
  000f:053e  PUSH ES
  000f:053f  PUSH BX
  000f:0540  MOV AX,0xbe
  000f:0543  PUSH DS
  000f:0544  PUSH AX
  000f:0545  MOV AX,0x0
  000f:0548  PUSH AX
  000f:0549  PUSH AX
  000f:054a  CALLF 0x0102:0002
  000f:054f  MOV word ptr [BP + -0x2],AX
  000f:0552  CMP AX,-0x1
  000f:0555  JG 0x000f:0562
  000f:0557  LES BX,[BP + 0x8]
  000f:055a  PUSH ES
  000f:055b  PUSH BX
  000f:055c  PUSH AX
  000f:055d  CALLF 0x0182:0002
  000f:0562  LES BX,[BP + 0x4]
  000f:0565  MOV byte ptr ES:[BX + 0x18],0x0
  000f:056a  MOV SP,BP
  000f:056c  POP BP
  000f:056d  RET 0x8

FUN_000f_0570:
  000f:0570  PUSH BP
  000f:0571  MOV BP,SP
  000f:0573  SUB SP,0x4e
  000f:0576  LES BX,[BP + 0x8]
  000f:0579  PUSH ES
  000f:057a  PUSH BX
  000f:057b  LES BX,[BP + 0x4]
  000f:057e  PUSH ES
  000f:057f  PUSH BX
  000f:0580  CALL 0x000f:052d
  000f:0583  MOV word ptr [BP + -0x8],0x12
  000f:0588  LES BX,[BP + 0x4]
  000f:058b  LES AX,ES:[BX + 0xc]
  000f:058f  MOV word ptr [BP + -0x4],AX
  000f:0592  MOV word ptr [BP + -0x2],ES
  000f:0595  MOV DI,ES
  000f:0597  OR DI,AX
  000f:0599  JNZ 0x000f:059e
  000f:059b  JMP 0x000f:0802
  000f:059e  LES BX,[BP + 0x8]
  000f:05a1  PUSH ES
  000f:05a2  PUSH BX
  000f:05a3  LES BX,[BP + 0x4]
  000f:05a6  PUSH ES
  000f:05a7  PUSH BX
  000f:05a8  LEA AX,[BP + -0x8]
  000f:05ab  PUSH SS
  000f:05ac  PUSH AX
  000f:05ad  LEA AX,[BP + -0x20]
  000f:05b0  PUSH SS
  000f:05b1  PUSH AX
  000f:05b2  LEA AX,[BP + -0x26]
  000f:05b5  PUSH SS
  000f:05b6  PUSH AX
  000f:05b7  LEA AX,[BP + -0x28]
  000f:05ba  PUSH SS
  000f:05bb  PUSH AX
  000f:05bc  CALL 0x000f:022e
  000f:05bf  LEA DI,[BP + -0x45]
  000f:05c2  MOV SI,0x2b9
  000f:05c5  MOV CX,0x8
  000f:05c8  PUSH SS
  000f:05c9  POP ES
  000f:05ca  CLD
  000f:05cb  MOVSB.REP ES:DI,SI
  000f:05cd  LES BX,[BP + -0x4]
  000f:05d0  LEA SI,[BX + 0x1e]
  000f:05d3  LEA DI,[BP + -0x3d]
  000f:05d6  MOV CX,0x10
  000f:05d9  PUSH DS
  000f:05da  PUSH ES
  000f:05db  PUSH SS
  000f:05dc  POP ES
  000f:05dd  POP DS
  000f:05de  CLD
  000f:05df  MOVSB.REP ES:DI,SI
  000f:05e1  POP DS
  000f:05e2  MOV word ptr [BP + -0x4b],0x18
  000f:05e7  LES BX,[BP + 0x4]
  000f:05ea  CMP byte ptr ES:[BX + 0x15],0x0
  000f:05ef  JNZ 0x000f:05f8
  000f:05f1  MOV word ptr [BP + -0x6],0x4000
  000f:05f6  JMP 0x000f:05fd
  000f:05f8  MOV word ptr [BP + -0x6],0x0
  000f:05fd  LES BX,[BP + 0x8]
  000f:0600  PUSH ES
  000f:0601  PUSH BX
  000f:0602  MOV AX,word ptr [BP + -0x26]
  000f:0605  INC AX
  000f:0606  PUSH AX
  000f:0607  MOV AX,word ptr [BP + -0x28]
  000f:060a  ADD AX,0xa
  000f:060d  PUSH AX
  000f:060e  PUSH word ptr [BP + -0x6]
  000f:0611  LEA AX,[BP + -0x4d]
  000f:0614  PUSH SS
  000f:0615  PUSH AX
  000f:0616  LEA AX,[BP + -0x8]
  000f:0619  PUSH SS
  000f:061a  PUSH AX
  000f:061b  LEA AX,[BP + -0x1c]
  000f:061e  PUSH SS
  000f:061f  PUSH AX
  000f:0620  CALL 0x000f:0151
  000f:0623  LEA DI,[BP + -0x45]
  000f:0626  MOV SI,0x2c1
  000f:0629  MOV CX,0x8
  000f:062c  PUSH SS
  000f:062d  POP ES
  000f:062e  CLD
  000f:062f  MOVSB.REP ES:DI,SI
  000f:0631  LES BX,[BP + -0x4]
  000f:0634  MOV AL,byte ptr ES:[BX + 0x1d]
  000f:0638  MOV AH,0x0
  000f:063a  PUSH AX
  000f:063b  LEA AX,[BP + -0x3d]
  000f:063e  PUSH SS
  000f:063f  PUSH AX
  000f:0640  CALL 0x000f:042b
  000f:0643  ADD AX,0x8
  000f:0646  MOV word ptr [BP + -0x4b],AX
  000f:0649  LES BX,[BP + 0x4]
  000f:064c  CMP byte ptr ES:[BX + 0x15],0x1
  000f:0651  JNZ 0x000f:065a
  000f:0653  MOV word ptr [BP + -0x6],0x4000
  000f:0658  JMP 0x000f:065f
  000f:065a  MOV word ptr [BP + -0x6],0x0
  000f:065f  LES BX,[BP + 0x8]
  000f:0662  PUSH ES
  000f:0663  PUSH BX
  000f:0664  MOV AX,word ptr [BP + -0x26]
  000f:0667  INC AX
  000f:0668  PUSH AX
  000f:0669  MOV AX,word ptr [BP + -0x28]
  000f:066c  ADD AX,0x8
  000f:066f  PUSH AX
  000f:0670  PUSH word ptr [BP + -0x6]
  000f:0673  LEA AX,[BP + -0x4d]
  000f:0676  PUSH SS
  000f:0677  PUSH AX
  000f:0678  LEA AX,[BP + -0x8]
  000f:067b  PUSH SS
  000f:067c  PUSH AX
  000f:067d  LEA AX,[BP + -0x18]
  000f:0680  PUSH SS
  000f:0681  PUSH AX
  000f:0682  CALL 0x000f:0151
  000f:0685  LEA DI,[BP + -0x45]
  000f:0688  MOV SI,0x2c9
  000f:068b  MOV CX,0x8
  000f:068e  PUSH SS
  000f:068f  POP ES
  000f:0690  CLD
  000f:0691  MOVSB.REP ES:DI,SI
  000f:0693  LES BX,[BP + -0x4]
  000f:0696  PUSH word ptr ES:[BX + 0x2e]
  000f:069a  LEA AX,[BP + -0x3d]
  000f:069d  PUSH SS
  000f:069e  PUSH AX
  000f:069f  CALL 0x000f:049b
  000f:06a2  ADD AX,0x8
  000f:06a5  MOV word ptr [BP + -0x4b],AX
  000f:06a8  LES BX,[BP + 0x4]
  000f:06ab  CMP byte ptr ES:[BX + 0x15],0x2
  000f:06b0  JNZ 0x000f:06b9
  000f:06b2  MOV word ptr [BP + -0x6],0x4000
  000f:06b7  JMP 0x000f:06be
  000f:06b9  MOV word ptr [BP + -0x6],0x0
  000f:06be  LES BX,[BP + 0x8]
  000f:06c1  PUSH ES
  000f:06c2  PUSH BX
  000f:06c3  MOV AX,word ptr [BP + -0x26]
  000f:06c6  INC AX
  000f:06c7  PUSH AX
  000f:06c8  MOV AX,word ptr [BP + -0x28]
  000f:06cb  ADD AX,0x6
  000f:06ce  PUSH AX
  000f:06cf  PUSH word ptr [BP + -0x6]
  000f:06d2  LEA AX,[BP + -0x4d]
  000f:06d5  PUSH SS
  000f:06d6  PUSH AX
  000f:06d7  LEA AX,[BP + -0x8]
  000f:06da  PUSH SS
  000f:06db  PUSH AX
  000f:06dc  LEA AX,[BP + -0x14]
  000f:06df  PUSH SS
  000f:06e0  PUSH AX
  000f:06e1  CALL 0x000f:0151
  000f:06e4  LEA DI,[BP + -0x45]
  000f:06e7  MOV SI,0x2d1
  000f:06ea  MOV CX,0x8
  000f:06ed  PUSH SS
  000f:06ee  POP ES
  000f:06ef  CLD
  000f:06f0  MOVSB.REP ES:DI,SI
  000f:06f2  LES BX,[BP + -0x4]
  000f:06f5  PUSH word ptr ES:[BX + 0x2f]
  000f:06f9  LEA AX,[BP + -0x3d]
  000f:06fc  PUSH SS
  000f:06fd  PUSH AX
  000f:06fe  CALL 0x000f:04e3
  000f:0701  ADD AX,0x8
  000f:0704  MOV word ptr [BP + -0x4b],AX
  000f:0707  LES BX,[BP + 0x4]
  000f:070a  CMP byte ptr ES:[BX + 0x15],0x3
  000f:070f  JNZ 0x000f:0718
  000f:0711  MOV word ptr [BP + -0x6],0x4000
  000f:0716  JMP 0x000f:071d
  000f:0718  MOV word ptr [BP + -0x6],0x0
  000f:071d  LES BX,[BP + 0x8]
  000f:0720  PUSH ES
  000f:0721  PUSH BX
  000f:0722  MOV AX,word ptr [BP + -0x26]
  000f:0725  INC AX
  000f:0726  PUSH AX
  000f:0727  MOV AX,word ptr [BP + -0x28]
  000f:072a  ADD AX,0x4
  000f:072d  PUSH AX
  000f:072e  PUSH word ptr [BP + -0x6]
  000f:0731  LEA AX,[BP + -0x4d]
  000f:0734  PUSH SS
  000f:0735  PUSH AX
  000f:0736  LEA AX,[BP + -0x8]
  000f:0739  PUSH SS
  000f:073a  PUSH AX
  000f:073b  LEA AX,[BP + -0x10]
  000f:073e  PUSH SS
  000f:073f  PUSH AX
  000f:0740  CALL 0x000f:0151
  000f:0743  LEA DI,[BP + -0x45]
  000f:0746  MOV SI,0x2d9
  000f:0749  MOV CX,0x8
  000f:074c  PUSH SS
  000f:074d  POP ES
  000f:074e  CLD
  000f:074f  MOVSB.REP ES:DI,SI
  000f:0751  LES BX,[BP + -0x4]
  000f:0754  PUSH word ptr ES:[BX + 0x31]
  000f:0758  LEA AX,[BP + -0x3d]
  000f:075b  PUSH SS
  000f:075c  PUSH AX
  000f:075d  CALL 0x000f:042b
  000f:0760  ADD AX,0x8
  000f:0763  MOV word ptr [BP + -0x4b],AX
  000f:0766  LES BX,[BP + 0x4]
  000f:0769  CMP byte ptr ES:[BX + 0x15],0x4
  000f:076e  JNZ 0x000f:0777
  000f:0770  MOV word ptr [BP + -0x6],0x4000
  000f:0775  JMP 0x000f:077c
  000f:0777  MOV word ptr [BP + -0x6],0x0
  000f:077c  LES BX,[BP + 0x8]
  000f:077f  PUSH ES
  000f:0780  PUSH BX
  000f:0781  MOV AX,word ptr [BP + -0x26]
  000f:0784  INC AX
  000f:0785  PUSH AX
  000f:0786  MOV AX,word ptr [BP + -0x28]
  000f:0789  ADD AX,0x2
  000f:078c  PUSH AX
  000f:078d  PUSH word ptr [BP + -0x6]
  000f:0790  LEA AX,[BP + -0x4d]
  000f:0793  PUSH SS
  000f:0794  PUSH AX
  000f:0795  LEA AX,[BP + -0x8]
  000f:0798  PUSH SS
  000f:0799  PUSH AX
  000f:079a  LEA AX,[BP + -0xc]
  000f:079d  PUSH SS
  000f:079e  PUSH AX
  000f:079f  CALL 0x000f:0151
  000f:07a2  MOV BX,0xbe
  000f:07a5  MOV word ptr [BP + -0x2e],BX
  000f:07a8  MOV word ptr [BP + -0x2c],DS
  000f:07ab  MOV byte ptr [BX],0x4
  000f:07ae  MOV word ptr [BX + 0x1],0x12
  000f:07b3  MOV word ptr [BX + 0x3],0x0
  000f:07b8  MOV byte ptr [BX + 0x5],0x3
  000f:07bc  MOV AX,word ptr [BP + -0x8]
  000f:07bf  MOV word ptr [BX + 0x6],AX
  000f:07c2  LES DI,[BP + 0x8]
  000f:07c5  PUSH ES
  000f:07c6  PUSH DI
  000f:07c7  PUSH DS
  000f:07c8  PUSH BX
  000f:07c9  LEA AX,[BX + 0x8]
  000f:07cc  PUSH DS
  000f:07cd  PUSH AX
  000f:07ce  CALLF 0x016e:0002
  000f:07d3  MOV word ptr [BP + -0x2a],AX
  000f:07d6  CMP AX,-0x1
  000f:07d9  JLE 0x000f:0805
  000f:07db  LES BX,[BP + 0x8]
  000f:07de  PUSH ES
  000f:07df  PUSH BX
  000f:07e0  MOV AX,0xbe
  000f:07e3  PUSH DS
  000f:07e4  PUSH AX
  000f:07e5  MOV AX,0xbfff
  000f:07e8  PUSH AX
  000f:07e9  MOV AX,0x7ffe
  000f:07ec  PUSH AX
  000f:07ed  CALLF 0x0102:0002
  000f:07f2  MOV word ptr [BP + -0x2a],AX
  000f:07f5  CMP AX,-0x1
  000f:07f8  JLE 0x000f:0805
  000f:07fa  LES BX,[BP + 0x4]
  000f:07fd  MOV byte ptr ES:[BX + 0x18],0xff
  000f:0802  MOV AX,0x2
  000f:0805  MOV SP,BP
  000f:0807  POP BP
  000f:0808  RET 0x8

FUN_000f_080b:
  000f:080b  PUSH BP
  000f:080c  MOV BP,SP
  000f:080e  PUSH CX
  000f:080f  LES BX,[BP + 0x4]
  000f:0812  MOV AX,word ptr ES:[BX + 0x6]
  000f:0816  OR AX,word ptr ES:[BX + 0x4]
  000f:081a  JNZ 0x000f:0821
  000f:081c  MOV AX,0xfe6f
  000f:081f  JMP 0x000f:0849
  000f:0821  LES BX,[BP + 0x4]
  000f:0824  CMP byte ptr ES:[BX + 0x15],0x4
  000f:0829  JNZ 0x000f:0832
  000f:082b  MOV byte ptr ES:[BX + 0x15],0x0
  000f:0830  JMP 0x000f:0839
  000f:0832  LES BX,[BP + 0x4]
  000f:0835  INC byte ptr ES:[BX + 0x15]
  000f:0839  LES BX,[BP + 0x8]
  000f:083c  PUSH ES
  000f:083d  PUSH BX
  000f:083e  LES BX,[BP + 0x4]
  000f:0841  PUSH ES
  000f:0842  PUSH BX
  000f:0843  CALL 0x000f:0570
  000f:0846  MOV word ptr [BP + -0x2],AX
  000f:0849  MOV SP,BP
  000f:084b  POP BP
  000f:084c  RET 0x8

FUN_000f_084f:
  000f:084f  PUSH BP
  000f:0850  MOV BP,SP
  000f:0852  PUSH CX
  000f:0853  LES BX,[BP + 0x8]
  000f:0856  MOV AX,word ptr ES:[BX + 0x2]
  000f:085a  MOV word ptr [BP + -0x2],AX
  000f:085d  MOV CX,0x10
  000f:0860  CMP AX,CX
  000f:0862  JNC 0x000f:0875
  000f:0864  SUB CX,AX
  000f:0866  LES BX,[BP + 0x4]
  000f:0869  MOV SI,AX
  000f:086b  LEA DI,[BX + SI]
  000f:086d  MOV SI,0x2e1
  000f:0870  CLD
  000f:0871  MOVSB.REP ES:DI,SI
  000f:0873  JMP 0x000f:0899
  000f:0875  MOV CX,0x10
  000f:0878  CMP word ptr [BP + -0x2],CX
  000f:087b  JBE 0x000f:0899
  000f:087d  LES BX,[BP + 0x8]
  000f:0880  MOV SI,word ptr ES:[BX + 0x6]
  000f:0884  LEA SI,[BX + SI + 0x8]
  000f:0887  PUSH ES
  000f:0888  LES DI,[BP + 0x4]
  000f:088b  PUSH DS
  000f:088c  MOV DS,word ptr [BP + -0x4]
  000f:088f  CLD
  000f:0890  MOVSB.REP ES:DI,SI
  000f:0892  POP DS
  000f:0893  POP CX
  000f:0894  MOV AX,0xfea9
  000f:0897  JMP 0x000f:08b6
  000f:0899  LES BX,[BP + 0x8]
  000f:089c  MOV SI,word ptr ES:[BX + 0x6]
  000f:08a0  LEA SI,[BX + SI + 0x8]
  000f:08a3  PUSH ES
  000f:08a4  LES DI,[BP + 0x4]
  000f:08a7  MOV CX,word ptr [BP + -0x2]
  000f:08aa  PUSH DS
  000f:08ab  MOV DS,word ptr [BP + -0x4]
  000f:08ae  CLD
  000f:08af  MOVSB.REP ES:DI,SI
  000f:08b1  POP DS
  000f:08b2  POP CX
  000f:08b3  MOV AX,0x2
  000f:08b6  MOV SP,BP
  000f:08b8  POP BP
  000f:08b9  RET 0x8

FUN_000f_08bc:
  000f:08bc  PUSH BP
  000f:08bd  MOV BP,SP
  000f:08bf  SUB SP,0x6
  000f:08c2  MOV word ptr [BP + -0x4],0x0
  000f:08c7  LES BX,[BP + 0x8]
  000f:08ca  MOV AX,word ptr ES:[BX + 0x6]
  000f:08ce  MOV word ptr [BP + -0x2],AX
  000f:08d1  LES BX,[BP + 0x8]
  000f:08d4  MOV AX,word ptr ES:[BX + 0x2]
  000f:08d8  DEC AX
  000f:08d9  MOV CX,word ptr [BP + -0x2]
  000f:08dc  CMP AX,CX
  000f:08de  JC 0x000f:091e
  000f:08e0  MOV SI,CX
  000f:08e2  MOV AL,byte ptr ES:[BX + SI + 0x8]
  000f:08e6  MOV byte ptr [BP + -0x5],AL
  000f:08e9  CMP AL,0x20
  000f:08eb  JBE 0x000f:0919
  000f:08ed  CMP AL,0x30
  000f:08ef  JC 0x000f:08f5
  000f:08f1  CMP AL,0x39
  000f:08f3  JBE 0x000f:08fa
  000f:08f5  MOV AX,0xfea6
  000f:08f8  JMP 0x000f:092a
  000f:08fa  MOV AX,word ptr [BP + -0x4]
  000f:08fd  MOV CX,0xa
  000f:0900  MUL CX
  000f:0902  MOV CL,byte ptr [BP + -0x5]
  000f:0905  SUB CL,0x30
  000f:0908  MOV CH,0x0
  000f:090a  ADD AX,CX
  000f:090c  MOV word ptr [BP + -0x4],AX
  000f:090f  CMP AX,0xff
  000f:0912  JBE 0x000f:0919
  000f:0914  MOV AX,0xfeab
  000f:0917  JMP 0x000f:092a
  000f:0919  INC word ptr [BP + -0x2]
  000f:091c  JNZ 0x000f:08d1
  000f:091e  MOV AX,word ptr [BP + -0x4]
  000f:0921  LES BX,[BP + 0x4]
  000f:0924  MOV byte ptr ES:[BX],AL
  000f:0927  MOV AX,0x2
  000f:092a  MOV SP,BP
  000f:092c  POP BP
  000f:092d  RET 0x8

FUN_000f_0930:
  000f:0930  PUSH BP
  000f:0931  MOV BP,SP
  000f:0933  PUSH CX
  000f:0934  PUSH CX
  000f:0935  LES BX,[BP + 0x8]
  000f:0938  MOV AX,word ptr ES:[BX + 0x2]
  000f:093c  MOV word ptr [BP + -0x2],AX
  000f:093f  MOV CX,0xe
  000f:0942  CMP AX,CX
  000f:0944  JBE 0x000f:0949
  000f:0946  MOV word ptr [BP + -0x2],CX
  000f:0949  LES BX,[BP + 0x8]
  000f:094c  PUSH ES
  000f:094d  PUSH BX
  000f:094e  CALLF 0x0184:0002
  000f:0953  MOV word ptr [BP + -0x4],0x0
  000f:0958  MOV AX,word ptr [BP + -0x4]
  000f:095b  CMP AX,0x1
  000f:095e  JA 0x000f:09a4
  000f:0960  MOV CX,0x10
  000f:0963  MUL CX
  000f:0965  LES BX,[BP + 0x8]
  000f:0968  MOV SI,word ptr ES:[BX + 0x6]
  000f:096c  LEA SI,[BX + SI + 0x8]
  000f:096f  MOV BX,AX
  000f:0971  LEA DI,[BX + 0x261]
  000f:0975  MOV CX,word ptr [BP + -0x2]
  000f:0978  PUSH DS
  000f:0979  PUSH ES
  000f:097a  MOV ES,word ptr [BP + -0x6]
  000f:097d  POP DS
  000f:097e  CLD
  000f:097f  MOV DX,CX
  000f:0981  JCXZ 0x000f:0989
  000f:0983  CMPSB.REPE ES:DI,SI
  000f:0985  JZ 0x000f:097f
  000f:0987  SUB DX,CX
  000f:0989  DEC DX
  000f:098a  POP DS
  000f:098b  CMP DX,-0x1
  000f:098e  JNZ 0x000f:099f
  000f:0990  MOV AL,byte ptr [BX + 0x270]
  000f:0994  LES BX,[BP + 0x4]
  000f:0997  MOV byte ptr ES:[BX],AL
  000f:099a  MOV AX,0x2
  000f:099d  JMP 0x000f:09a7
  000f:099f  INC word ptr [BP + -0x4]
  000f:09a2  JNZ 0x000f:0958
  000f:09a4  MOV AX,0xfea8
  000f:09a7  MOV SP,BP
  000f:09a9  POP BP
  000f:09aa  RET 0x8

FUN_000f_09ad:
  000f:09ad  PUSH BP
  000f:09ae  MOV BP,SP
  000f:09b0  PUSH CX
  000f:09b1  PUSH CX
  000f:09b2  LES BX,[BP + 0x8]
  000f:09b5  MOV AX,word ptr ES:[BX + 0x2]
  000f:09b9  MOV word ptr [BP + -0x2],AX
  000f:09bc  MOV CX,0xe
  000f:09bf  CMP AX,CX
  000f:09c1  JBE 0x000f:09c6
  000f:09c3  MOV word ptr [BP + -0x2],CX
  000f:09c6  LES BX,[BP + 0x8]
  000f:09c9  PUSH ES
  000f:09ca  PUSH BX
  000f:09cb  CALLF 0x0184:0002
  000f:09d0  MOV word ptr [BP + -0x4],0x0
  000f:09d5  MOV AX,word ptr [BP + -0x4]
  000f:09d8  MOV CX,0x2
  000f:09db  CMP AX,CX
  000f:09dd  JA 0x000f:0a25
  000f:09df  MOV DX,0x10
  000f:09e2  MUL DX
  000f:09e4  LES BX,[BP + 0x8]
  000f:09e7  MOV SI,word ptr ES:[BX + 0x6]
  000f:09eb  LEA SI,[BX + SI + 0x8]
  000f:09ee  MOV BX,AX
  000f:09f0  LEA DI,[BX + 0x281]
  000f:09f4  MOV CX,word ptr [BP + -0x2]
  000f:09f7  PUSH DS
  000f:09f8  PUSH ES
  000f:09f9  MOV ES,word ptr [BP + -0x6]
  000f:09fc  POP DS
  000f:09fd  CLD
  000f:09fe  MOV DX,CX
  000f:0a00  JCXZ 0x000f:0a08
  000f:0a02  CMPSB.REPE ES:DI,SI
  000f:0a04  JZ 0x000f:09fe
  000f:0a06  SUB DX,CX
  000f:0a08  DEC DX
  000f:0a09  POP DS
  000f:0a0a  CMP DX,-0x1
  000f:0a0d  JNZ 0x000f:0a20
  000f:0a0f  MOV AL,byte ptr [BX + 0x290]
  000f:0a13  MOV AH,0x0
  000f:0a15  LES BX,[BP + 0x4]
  000f:0a18  MOV word ptr ES:[BX],AX
  000f:0a1b  MOV AX,0x2
  000f:0a1e  JMP 0x000f:0a28
  000f:0a20  INC word ptr [BP + -0x4]
  000f:0a23  JNZ 0x000f:09d5
  000f:0a25  MOV AX,0xfea7
  000f:0a28  MOV SP,BP
  000f:0a2a  POP BP
  000f:0a2b  RET 0x8

FUN_000f_0a2e:
  000f:0a2e  PUSH BP
  000f:0a2f  MOV BP,SP
  000f:0a31  SUB SP,0x6
  000f:0a34  MOV word ptr [BP + -0x4],0x0
  000f:0a39  LES BX,[BP + 0x8]
  000f:0a3c  MOV AX,word ptr ES:[BX + 0x6]
  000f:0a40  MOV word ptr [BP + -0x2],AX
  000f:0a43  LES BX,[BP + 0x8]
  000f:0a46  MOV AX,word ptr ES:[BX + 0x2]
  000f:0a4a  DEC AX
  000f:0a4b  MOV CX,word ptr [BP + -0x2]
  000f:0a4e  CMP AX,CX
  000f:0a50  JC 0x000f:0a9f
  000f:0a52  MOV SI,CX
  000f:0a54  MOV AL,byte ptr ES:[BX + SI + 0x8]
  000f:0a58  MOV byte ptr [BP + -0x5],AL
  000f:0a5b  CMP AL,0x20
  000f:0a5d  JBE 0x000f:0a9a
  000f:0a5f  CMP AL,0x30
  000f:0a61  JC 0x000f:0a67
  000f:0a63  CMP AL,0x39
  000f:0a65  JBE 0x000f:0a6c
  000f:0a67  MOV AX,0xfea6
  000f:0a6a  JMP 0x000f:0aab
  000f:0a6c  MOV AX,word ptr [BP + -0x4]
  000f:0a6f  MOV CX,0x1999
  000f:0a72  CMP AX,CX
  000f:0a74  JC 0x000f:0a85
  000f:0a76  CMP AX,CX
  000f:0a78  JA 0x000f:0a80
  000f:0a7a  CMP byte ptr [BP + -0x5],0x35
  000f:0a7e  JBE 0x000f:0a85
  000f:0a80  MOV AX,0xfeaa
  000f:0a83  JMP 0x000f:0aab
  000f:0a85  MOV AX,word ptr [BP + -0x4]
  000f:0a88  MOV CX,0xa
  000f:0a8b  MUL CX
  000f:0a8d  MOV CL,byte ptr [BP + -0x5]
  000f:0a90  SUB CL,0x30
  000f:0a93  MOV CH,0x0
  000f:0a95  ADD AX,CX
  000f:0a97  MOV word ptr [BP + -0x4],AX
  000f:0a9a  INC word ptr [BP + -0x2]
  000f:0a9d  JNZ 0x000f:0a43
  000f:0a9f  MOV AX,word ptr [BP + -0x4]
  000f:0aa2  LES BX,[BP + 0x4]
  000f:0aa5  MOV word ptr ES:[BX],AX
  000f:0aa8  MOV AX,0x2
  000f:0aab  MOV SP,BP
  000f:0aad  POP BP
  000f:0aae  RET 0x8

FUN_000f_0ab1:
  000f:0ab1  PUSH BP
  000f:0ab2  MOV BP,SP
  000f:0ab4  SUB SP,0x14
  000f:0ab7  LES BX,[BP + 0x8]
  000f:0aba  LES AX,ES:[BX + 0x24]
  000f:0abe  MOV word ptr [BP + -0x4],AX
  000f:0ac1  MOV word ptr [BP + -0x2],ES
  000f:0ac4  LES BX,[BP + 0x4]
  000f:0ac7  CMP byte ptr ES:[BX + 0x15],0x4
  000f:0acc  JBE 0x000f:0ad3
  000f:0ace  MOV AX,0xfead
  000f:0ad1  JMP 0x000f:0b15
  000f:0ad3  LES BX,[BP + 0x4]
  000f:0ad6  LES AX,ES:[BX + 0xc]
  000f:0ada  MOV word ptr [BP + -0xa],AX
  000f:0add  MOV word ptr [BP + -0x8],ES
  000f:0ae0  LES BX,[BP + 0x4]
  000f:0ae3  MOV AX,word ptr ES:[BX + 0x6]
  000f:0ae7  OR AX,word ptr ES:[BX + 0x4]
  000f:0aeb  JNZ 0x000f:0af2
  000f:0aed  MOV AX,0xfe6f
  000f:0af0  JMP 0x000f:0b15
  000f:0af2  LES BX,[BP + 0x8]
  000f:0af5  LES BX,ES:[BX + 0x2]
  000f:0af9  MOV word ptr [BP + -0xe],BX
  000f:0afc  MOV word ptr [BP + -0xc],ES
  000f:0aff  LEA AX,[BX + 0x14]
  000f:0b02  MOV word ptr [BP + -0x12],AX
  000f:0b05  MOV word ptr [BP + -0x10],ES
  000f:0b08  LES BX,[BP + 0x4]
  000f:0b0b  CMP byte ptr ES:[BX + 0x15],0x5
  000f:0b10  JBE 0x000f:0b18
  000f:0b12  MOV AX,0xfe6e
  000f:0b15  JMP 0x000f:0ca7
  000f:0b18  LES BX,[BP + -0x4]
  000f:0b1b  CMP word ptr ES:[BX + 0x2],0x0
  000f:0b20  JNZ 0x000f:0b7c
  000f:0b22  LES BX,[BP + 0x4]
  000f:0b25  MOV BL,byte ptr ES:[BX + 0x15]
  000f:0b29  MOV BH,0x0
  000f:0b2b  SHL BX,0x1
  000f:0b2d  JMP word ptr CS:[BX + 0xb32]
  000f:0b3c  LES BX,[BP + -0xa]
  000f:0b3f  LEA DI,[BX + 0x1e]
  000f:0b42  MOV SI,0x2e9
  000f:0b45  MOV CX,0x10
  000f:0b48  CLD
  000f:0b49  MOVSB.REP ES:DI,SI
  000f:0b4b  JMP 0x000f:0b75
  000f:0b4d  LES BX,[BP + -0xa]
  000f:0b50  MOV byte ptr ES:[BX + 0x1d],0x1
  000f:0b55  JMP 0x000f:0b75
  000f:0b57  LES BX,[BP + -0xa]
  000f:0b5a  MOV byte ptr ES:[BX + 0x2e],0x1
  000f:0b5f  JMP 0x000f:0b75
  000f:0b61  LES BX,[BP + -0xa]
  000f:0b64  MOV word ptr ES:[BX + 0x2f],0x0
  000f:0b6a  JMP 0x000f:0b75
  000f:0b6c  LES BX,[BP + -0xa]
  000f:0b6f  MOV word ptr ES:[BX + 0x31],0x1
  000f:0b75  MOV word ptr [BP + -0x6],0x2
  000f:0b7a  JMP 0x000f:0bdf
  000f:0b7c  LES BX,[BP + 0x4]
  000f:0b7f  MOV BL,byte ptr ES:[BX + 0x15]
  000f:0b83  MOV BH,0x0
  000f:0b85  SHL BX,0x1
  000f:0b87  JMP word ptr CS:[BX + 0xb8c]
  000f:0b96  LES BX,[BP + -0x4]
  000f:0b99  PUSH ES
  000f:0b9a  PUSH BX
  000f:0b9b  LES BX,[BP + -0xa]
  000f:0b9e  LEA AX,[BX + 0x1e]
  000f:0ba1  PUSH ES
  000f:0ba2  PUSH AX
  000f:0ba3  CALL 0x000f:084f
  000f:0ba6  JMP 0x000f:0bdc
  000f:0ba8  LES BX,[BP + -0x4]
  000f:0bab  PUSH ES
  000f:0bac  PUSH BX
  000f:0bad  LES BX,[BP + -0xa]
  000f:0bb0  LEA AX,[BX + 0x1d]
  000f:0bb3  PUSH ES
  000f:0bb4  PUSH AX
  000f:0bb5  CALL 0x000f:08bc
  000f:0bb8  JMP 0x000f:0bdc
  000f:0bba  LES BX,[BP + -0x4]
  000f:0bbd  PUSH ES
  000f:0bbe  PUSH BX
  000f:0bbf  LES BX,[BP + -0xa]
  000f:0bc2  LEA AX,[BX + 0x2e]
  000f:0bc5  PUSH ES
  000f:0bc6  PUSH AX
  000f:0bc7  CALL 0x000f:0930
  000f:0bca  JMP 0x000f:0bdc
  000f:0bcc  LES BX,[BP + -0x4]
  000f:0bcf  PUSH ES
  000f:0bd0  PUSH BX
  000f:0bd1  LES BX,[BP + -0xa]
  000f:0bd4  LEA AX,[BX + 0x2f]
  000f:0bd7  PUSH ES
  000f:0bd8  PUSH AX
  000f:0bd9  CALL 0x000f:09ad
  000f:0bdc  MOV word ptr [BP + -0x6],AX
  000f:0bdf  JMP 0x000f:0c16
  000f:0be1  LES BX,[BP + -0x4]
  000f:0be4  PUSH ES
  000f:0be5  PUSH BX
  000f:0be6  LEA AX,[BP + -0x14]
  000f:0be9  PUSH SS
  000f:0bea  PUSH AX
  000f:0beb  CALL 0x000f:0a2e
  000f:0bee  MOV word ptr [BP + -0x6],AX
  000f:0bf1  MOV CX,0x1
  000f:0bf4  CMP word ptr [BP + -0x14],CX
  000f:0bf7  JZ 0x000f:0c0c
  000f:0bf9  LES BX,[BP + -0xa]
  000f:0bfc  CMP byte ptr ES:[BX + 0x2e],CL
  000f:0c00  JNZ 0x000f:0c0c
  000f:0c02  CMP AX,0x2
  000f:0c05  JNZ 0x000f:0c0c
  000f:0c07  MOV word ptr [BP + -0x6],0xfea8
  000f:0c0c  MOV AX,word ptr [BP + -0x14]
  000f:0c0f  LES BX,[BP + -0xa]
  000f:0c12  MOV word ptr ES:[BX + 0x31],AX
  000f:0c16  LES BX,[BP + -0xa]
  000f:0c19  MOV AX,word ptr ES:[BX + 0xa]
  000f:0c1d  LES SI,[BP + -0x12]
  000f:0c20  MOV word ptr ES:[SI],AX
  000f:0c23  PUSH ES
  000f:0c24  LES BX,[BP + -0xa]
  000f:0c27  MOV AX,word ptr ES:[BX + 0xc]
  000f:0c2b  POP ES
  000f:0c2c  MOV word ptr ES:[SI + 0x2],AX
  000f:0c30  CMP word ptr [BP + -0x6],0x2
  000f:0c34  JL 0x000f:0c85
  000f:0c36  LES BX,[BP + 0x4]
  000f:0c39  CMP byte ptr ES:[BX + 0x17],0xff
  000f:0c3e  JNZ 0x000f:0c52
  000f:0c40  LES BX,[BP + 0x8]
  000f:0c43  PUSH ES
  000f:0c44  PUSH BX
  000f:0c45  LES BX,[BP + 0x4]
  000f:0c48  PUSH ES
  000f:0c49  PUSH BX
  000f:0c4a  CALL 0x000f:0cf6
  000f:0c4d  MOV word ptr [BP + -0x6],AX
  000f:0c50  JMP 0x000f:0c6d
  000f:0c52  LES BX,[BP + 0x8]
  000f:0c55  PUSH ES
  000f:0c56  PUSH BX
  000f:0c57  LES BX,[BP + -0xa]
  000f:0c5a  PUSH word ptr ES:[BX + 0xa]
  000f:0c5e  PUSH word ptr ES:[BX + 0xc]
  000f:0c62  PUSH word ptr ES:[BX + 0x7]
  000f:0c66  PUSH word ptr ES:[BX + 0x16]
  000f:0c6a  CALL 0x000f:0002
  000f:0c6d  CMP word ptr [BP + -0x6],0x2
  000f:0c71  JL 0x000f:0ca4
  000f:0c73  LES BX,[BP + 0x8]
  000f:0c76  PUSH ES
  000f:0c77  PUSH BX
  000f:0c78  LES BX,[BP + 0x4]
  000f:0c7b  PUSH ES
  000f:0c7c  PUSH BX
  000f:0c7d  CALL 0x000f:080b
  000f:0c80  MOV word ptr [BP + -0x6],AX
  000f:0c83  JMP 0x000f:0ca4
  000f:0c85  CMP word ptr [BP + -0x6],0xfea9
  000f:0c8a  JNZ 0x000f:0ca4
  000f:0c8c  LES BX,[BP + 0x8]
  000f:0c8f  PUSH ES
  000f:0c90  PUSH BX
  000f:0c91  LES BX,[BP + 0x4]
  000f:0c94  PUSH ES
  000f:0c95  PUSH BX
  000f:0c96  CALL 0x000f:0570
  000f:0c99  MOV word ptr [BP + -0x6],AX
  000f:0c9c  LES BX,[BP + 0x4]
  000f:0c9f  MOV byte ptr ES:[BX + 0x17],0xff
  000f:0ca4  MOV AX,word ptr [BP + -0x6]
  000f:0ca7  MOV SP,BP
  000f:0ca9  POP BP
  000f:0caa  RET 0x8

FUN_000f_0cad:
  000f:0cad  PUSH BP
  000f:0cae  MOV BP,SP
  000f:0cb0  SUB SP,0x6
  000f:0cb3  MOV byte ptr [BP + -0x5],0x0
  000f:0cb7  MOV AX,0x0
  000f:0cba  MOV DX,AX
  000f:0cbc  MOV word ptr [BP + -0x4],AX
  000f:0cbf  MOV word ptr [BP + -0x2],DX
  000f:0cc2  MOV AL,byte ptr [BP + -0x5]
  000f:0cc5  CMP AL,0xff
  000f:0cc7  JNC 0x000f:0ced
  000f:0cc9  LES BX,[BP + 0x4]
  000f:0ccc  PUSH ES
  000f:0ccd  PUSH BX
  000f:0cce  LES BX,[BP + -0x4]
  000f:0cd1  PUSH ES
  000f:0cd2  PUSH BX
  000f:0cd3  MOV BL,0x8
  000f:0cd5  PUSH BX
  000f:0cd6  PUSH AX
  000f:0cd7  CALLF 0x0130:0002
  000f:0cdc  MOV word ptr [BP + -0x4],BX
  000f:0cdf  MOV word ptr [BP + -0x2],ES
  000f:0ce2  MOV AX,ES
  000f:0ce4  OR AX,BX
  000f:0ce6  JZ 0x000f:0ced
  000f:0ce8  INC byte ptr [BP + -0x5]
  000f:0ceb  JMP 0x000f:0cc2
  000f:0ced  MOV AL,byte ptr [BP + -0x5]
  000f:0cf0  MOV SP,BP
  000f:0cf2  POP BP
  000f:0cf3  RET 0x4

FUN_000f_0cf6:
  000f:0cf6  PUSH BP
  000f:0cf7  MOV BP,SP
  000f:0cf9  SUB SP,0x2e
  000f:0cfc  LES BX,[BP + 0x4]
  000f:0cff  LES AX,ES:[BX + 0x4]
  000f:0d03  MOV word ptr [BP + -0x4],AX
  000f:0d06  MOV word ptr [BP + -0x2],ES
  000f:0d09  LES BX,[BP + 0x8]
  000f:0d0c  LES BX,ES:[BX + 0x2]
  000f:0d10  MOV word ptr [BP + -0xc],BX
  000f:0d13  MOV word ptr [BP + -0xa],ES
  000f:0d16  LEA AX,[BX + 0x14]
  000f:0d19  MOV word ptr [BP + -0x10],AX
  000f:0d1c  MOV word ptr [BP + -0xe],ES
  000f:0d1f  LES BX,[BP + -0xc]
  000f:0d22  LEA BX,[BX + 0x1c]
  000f:0d25  MOV word ptr [BP + -0x2a],BX
  000f:0d28  MOV word ptr [BP + -0x28],ES
  000f:0d2b  PUSH ES
  000f:0d2c  LES SI,[BP + 0x4]
  000f:0d2f  MOV AX,word ptr ES:[SI + 0x10]
  000f:0d33  POP ES
  000f:0d34  MOV word ptr ES:[BX],AX
  000f:0d37  PUSH ES
  000f:0d38  LES SI,[BP + 0x4]
  000f:0d3b  MOV AX,word ptr ES:[SI + 0x12]
  000f:0d3f  POP ES
  000f:0d40  MOV word ptr ES:[BX + 0x2],AX
  000f:0d44  LES BX,[BP + -0x4]
  000f:0d47  PUSH ES
  000f:0d48  PUSH BX
  000f:0d49  MOV AX,0x0
  000f:0d4c  MOV DX,AX
  000f:0d4e  PUSH DX
  000f:0d4f  PUSH AX
  000f:0d50  MOV AL,0x1
  000f:0d52  PUSH AX
  000f:0d53  MOV AL,0xff
  000f:0d55  PUSH AX
  000f:0d56  CALLF 0x0130:0002
  000f:0d5b  MOV word ptr [BP + -0x26],BX
  000f:0d5e  MOV word ptr [BP + -0x24],ES
  000f:0d61  MOV byte ptr [BP + -0x2b],0xff
  000f:0d65  PUSH ES
  000f:0d66  LES SI,[BP + -0x10]
  000f:0d69  MOV AX,word ptr ES:[SI]
  000f:0d6c  POP ES
  000f:0d6d  CMP AX,word ptr ES:[BX + 0xa]
  000f:0d71  JNZ 0x000f:0d77
  000f:0d73  MOV byte ptr [BP + -0x2b],0x1
  000f:0d77  LES BX,[BP + -0x26]
  000f:0d7a  MOV AX,word ptr ES:[BX + 0xa]
  000f:0d7e  ADD AX,word ptr ES:[BX + 0x11]
  000f:0d82  DEC AX
  000f:0d83  LES BX,[BP + -0x10]
  000f:0d86  CMP AX,word ptr ES:[BX]
  000f:0d89  JNZ 0x000f:0d8f
  000f:0d8b  MOV byte ptr [BP + -0x2b],0x0
  000f:0d8f  LES BX,[BP + -0x10]
  000f:0d92  MOV AX,word ptr ES:[BX + 0x2]
  000f:0d96  LES BX,[BP + -0x26]
  000f:0d99  CMP AX,word ptr ES:[BX + 0xc]
  000f:0d9d  JNZ 0x000f:0da3
  000f:0d9f  MOV byte ptr [BP + -0x2b],0x3
  000f:0da3  LES BX,[BP + -0x26]
  000f:0da6  MOV AX,word ptr ES:[BX + 0xc]
  000f:0daa  ADD AX,word ptr ES:[BX + 0x13]
  000f:0dae  DEC AX
  000f:0daf  LES BX,[BP + -0x10]
  000f:0db2  CMP AX,word ptr ES:[BX + 0x2]
  000f:0db6  JNZ 0x000f:0dbc
  000f:0db8  MOV byte ptr [BP + -0x2b],0x2
  000f:0dbc  CMP byte ptr [BP + -0x2b],0xff
  000f:0dc0  JNZ 0x000f:0dc5
  000f:0dc2  JMP 0x000f:0e9d
  000f:0dc5  LES BX,[BP + -0xc]
  000f:0dc8  MOV AL,byte ptr ES:[BX + 0x3]
  000f:0dcc  MOV byte ptr [BP + -0x2d],AL
  000f:0dcf  MOV AL,0xff
  000f:0dd1  MOV byte ptr ES:[BX + 0x3],AL
  000f:0dd5  MOV CX,0x22e
  000f:0dd8  LES BX,[BP + 0x4]
  000f:0ddb  MOV word ptr ES:[BX + 0xc],CX
  000f:0ddf  MOV word ptr ES:[BX + 0xe],DS
  000f:0de3  MOV word ptr [BP + -0x22],CX
  000f:0de6  MOV word ptr [BP + -0x20],DS
  000f:0de9  CMP byte ptr ES:[BX + 0x17],AL
  000f:0ded  JNZ 0x000f:0df6
  000f:0def  MOV BX,CX
  000f:0df1  MOV AX,word ptr [BX + 0x2f]
  000f:0df4  JMP 0x000f:0e01
  000f:0df6  MOV AL,0x0
  000f:0df8  LES BX,[BP + 0x4]
  000f:0dfb  MOV byte ptr ES:[BX + 0x15],AL
  000f:0dff  MOV AH,0x0
  000f:0e01  MOV word ptr [BP + -0x14],AX
  000f:0e04  CMP word ptr [BP + -0x14],0x0
  000f:0e08  JNZ 0x000f:0e0f
  000f:0e0a  MOV word ptr [BP + -0x18],0x6
  000f:0e0f  CMP word ptr [BP + -0x14],0x1
  000f:0e13  JNZ 0x000f:0e1a
  000f:0e15  MOV word ptr [BP + -0x18],0x5
  000f:0e1a  CMP word ptr [BP + -0x14],0x3
  000f:0e1e  JNZ 0x000f:0e25
  000f:0e20  MOV word ptr [BP + -0x18],0x7
  000f:0e25  LES BX,[BP + 0x4]
  000f:0e28  LES AX,ES:[BX + 0x8]
  000f:0e2c  MOV word ptr [BP + -0x1e],AX
  000f:0e2f  MOV word ptr [BP + -0x1c],ES
  000f:0e32  MOV DI,ES
  000f:0e34  OR DI,AX
  000f:0e36  JZ 0x000f:0e53
  000f:0e38  MOV BX,AX
  000f:0e3a  MOV CX,word ptr ES:[BX + 0x2f]
  000f:0e3e  MOV word ptr [BP + -0x16],CX
  000f:0e41  MOV AX,word ptr [BP + -0x14]
  000f:0e44  MOV word ptr ES:[BX + 0x2f],AX
  000f:0e48  MOV AX,word ptr ES:[BX + 0x7]
  000f:0e4c  LES BX,[BP + -0x22]
  000f:0e4f  MOV word ptr ES:[BX + 0x7],AX
  000f:0e53  LES BX,[BP + 0x8]
  000f:0e56  PUSH ES
  000f:0e57  PUSH BX
  000f:0e58  LES BX,[BP + -0x4]
  000f:0e5b  PUSH ES
  000f:0e5c  PUSH BX
  000f:0e5d  LES BX,[BP + -0x10]
  000f:0e60  PUSH ES
  000f:0e61  PUSH BX
  000f:0e62  PUSH word ptr [BP + -0x2b]
  000f:0e65  LEA AX,[BP + -0x1a]
  000f:0e68  PUSH SS
  000f:0e69  PUSH AX
  000f:0e6a  PUSH word ptr [BP + -0x18]
  000f:0e6d  CALLF 0x0051:0898
  000f:0e72  MOV word ptr [BP + -0x12],AX
  000f:0e75  LES BX,[BP + 0x4]
  000f:0e78  MOV AX,word ptr ES:[BX + 0xa]
  000f:0e7c  OR AX,word ptr ES:[BX + 0x8]
  000f:0e80  JZ 0x000f:0e8c
  000f:0e82  MOV AX,word ptr [BP + -0x16]
  000f:0e85  LES BX,[BP + -0x1e]
  000f:0e88  MOV word ptr ES:[BX + 0x2f],AX
  000f:0e8c  MOV AL,byte ptr [BP + -0x2d]
  000f:0e8f  LES BX,[BP + -0xc]
  000f:0e92  MOV byte ptr ES:[BX + 0x3],AL
  000f:0e96  CMP word ptr [BP + -0x12],0xff
  000f:0e9b  JNZ 0x000f:0ea2
  000f:0e9d  MOV AX,0xfed8
  000f:0ea0  JMP 0x000f:0edd
  000f:0ea2  LES BX,[BP + 0x8]
  000f:0ea5  PUSH ES
  000f:0ea6  PUSH BX
  000f:0ea7  LES BX,[BP + -0x10]
  000f:0eaa  PUSH word ptr ES:[BX]
  000f:0ead  PUSH word ptr ES:[BX + 0x2]
  000f:0eb1  LES BX,[BP + -0x22]
  000f:0eb4  PUSH word ptr ES:[BX + 0x7]
  000f:0eb8  PUSH word ptr [BP + -0x12]
  000f:0ebb  CALL 0x000f:0002
  000f:0ebe  LES BX,[BP + 0x4]
  000f:0ec1  MOV AX,word ptr ES:[BX + 0xa]
  000f:0ec5  OR AX,word ptr ES:[BX + 0x8]
  000f:0ec9  JNZ 0x000f:0eec
  000f:0ecb  LES BX,[BP + -0x4]
  000f:0ece  PUSH ES
  000f:0ecf  PUSH BX
  000f:0ed0  CALL 0x000f:0cad
  000f:0ed3  MOV byte ptr [BP + -0x2c],AL
  000f:0ed6  CMP AL,0xff
  000f:0ed8  JNZ 0x000f:0ee0
  000f:0eda  MOV AX,0xfeab
  000f:0edd  JMP 0x000f:0fb6
  000f:0ee0  MOV AX,[0xbc]
  000f:0ee3  LES BX,[BP + -0x22]
  000f:0ee6  MOV word ptr ES:[BX + 0x7],AX
  000f:0eea  JMP 0x000f:0ef6
  000f:0eec  LES BX,[BP + -0x1e]
  000f:0eef  MOV AL,byte ptr ES:[BX + 0x4]
  000f:0ef3  MOV byte ptr [BP + -0x2c],AL
  000f:0ef6  MOV AL,0x1
  000f:0ef8  LES BX,[BP + -0x22]
  000f:0efb  MOV byte ptr ES:[BX],AL
  000f:0efe  MOV word ptr ES:[BX + 0x1],0x33
  000f:0f04  MOV byte ptr ES:[BX + 0x3],0x8
  000f:0f09  MOV CL,byte ptr [BP + -0x2c]
  000f:0f0c  MOV byte ptr ES:[BX + 0x4],CL
  000f:0f10  MOV word ptr ES:[BX + 0x5],0x2
  000f:0f16  MOV CL,0x0
  000f:0f18  MOV byte ptr ES:[BX + 0x9],CL
  000f:0f1c  PUSH ES
  000f:0f1d  LES SI,[BP + -0x10]
  000f:0f20  MOV DX,word ptr ES:[SI]
  000f:0f23  POP ES
  000f:0f24  MOV word ptr ES:[BX + 0xa],DX
  000f:0f28  PUSH ES
  000f:0f29  LES SI,[BP + -0x10]
  000f:0f2c  MOV DX,word ptr ES:[SI + 0x2]
  000f:0f30  POP ES
  000f:0f31  MOV word ptr ES:[BX + 0xc],DX
  000f:0f35  MOV byte ptr ES:[BX + 0xe],CL
  000f:0f39  MOV word ptr ES:[BX + 0xf],0x25
  000f:0f3f  MOV byte ptr ES:[BX + 0x11],0x4
  000f:0f44  MOV AH,0x0
  000f:0f46  MOV word ptr ES:[BX + 0x12],AX
  000f:0f4a  MOV word ptr ES:[BX + 0x14],AX
  000f:0f4e  MOV AX,word ptr [BP + -0x12]
  000f:0f51  MOV word ptr ES:[BX + 0x16],AX
  000f:0f55  MOV CH,0x0
  000f:0f57  MOV word ptr ES:[BX + 0x18],CX
  000f:0f5b  MOV word ptr ES:[BX + 0x1a],CX
  000f:0f5f  LES SI,[BP + 0x4]
  000f:0f62  CMP byte ptr ES:[SI + 0x17],0x0
  000f:0f67  JNZ 0x000f:0f92
  000f:0f69  LES BX,[BP + -0x22]
  000f:0f6c  MOV byte ptr ES:[BX + 0x1d],CL
  000f:0f70  MOV AX,word ptr [BP + -0x14]
  000f:0f73  MOV word ptr ES:[BX + 0x2f],AX
  000f:0f77  LEA DI,[BX + 0x1e]
  000f:0f7a  MOV SI,0x2f9
  000f:0f7d  MOV CX,0x10
  000f:0f80  CLD
  000f:0f81  MOVSB.REP ES:DI,SI
  000f:0f83  MOV AL,0x1
  000f:0f85  LES BX,[BP + -0x22]
  000f:0f88  MOV byte ptr ES:[BX + 0x2e],AL
  000f:0f8c  MOV AH,0x0
  000f:0f8e  MOV word ptr ES:[BX + 0x31],AX
  000f:0f92  MOV AL,byte ptr [BP + -0x2b]
  000f:0f95  LES BX,[BP + -0x22]
  000f:0f98  MOV byte ptr ES:[BX + 0x1c],AL
  000f:0f9c  MOV AX,word ptr ES:[BX + 0xa]
  000f:0fa0  LES SI,[BP + -0x2a]
  000f:0fa3  MOV word ptr ES:[SI],AX
  000f:0fa6  PUSH ES
  000f:0fa7  LES BX,[BP + -0x22]
  000f:0faa  MOV AX,word ptr ES:[BX + 0xc]
  000f:0fae  POP ES
  000f:0faf  MOV word ptr ES:[SI + 0x2],AX
  000f:0fb3  MOV AX,0x2
  000f:0fb6  MOV SP,BP
  000f:0fb8  POP BP
  000f:0fb9  RET 0x8

FUN_000f_0fbc:
  000f:0fbc  PUSH BP
  000f:0fbd  MOV BP,SP
  000f:0fbf  SUB SP,0x22
  000f:0fc2  LES BX,[BP + 0xa]
  000f:0fc5  LES BX,ES:[BX + 0x2]
  000f:0fc9  MOV word ptr [BP + -0x4],BX
  000f:0fcc  MOV word ptr [BP + -0x2],ES
  000f:0fcf  LEA AX,[BX + 0x14]
  000f:0fd2  MOV word ptr [BP + -0x10],AX
  000f:0fd5  MOV word ptr [BP + -0xe],ES
  000f:0fd8  LES BX,[BP + 0x6]
  000f:0fdb  LES AX,ES:[BX + 0xc]
  000f:0fdf  MOV word ptr [BP + -0x1c],AX
  000f:0fe2  MOV word ptr [BP + -0x1a],ES
  000f:0fe5  LES BX,[BP + 0x6]
  000f:0fe8  LES AX,ES:[BX + 0x4]
  000f:0fec  MOV word ptr [BP + -0xc],AX
  000f:0fef  MOV word ptr [BP + -0xa],ES
  000f:0ff2  LES BX,[BP + -0x4]
  000f:0ff5  LEA BX,[BX + 0x1c]
  000f:0ff8  MOV word ptr [BP + -0x20],BX
  000f:0ffb  MOV word ptr [BP + -0x1e],ES
  000f:0ffe  PUSH ES
  000f:0fff  LES SI,[BP + 0x6]
  000f:1002  MOV AX,word ptr ES:[SI + 0x10]
  000f:1006  POP ES
  000f:1007  MOV word ptr ES:[BX],AX
  000f:100a  PUSH ES
  000f:100b  LES SI,[BP + 0x6]
  000f:100e  MOV AX,word ptr ES:[SI + 0x12]
  000f:1012  POP ES
  000f:1013  MOV word ptr ES:[BX + 0x2],AX
  000f:1017  LES BX,[BP + -0xc]
  000f:101a  PUSH ES
  000f:101b  PUSH BX
  000f:101c  MOV AX,0x0
  000f:101f  MOV DX,AX
  000f:1021  PUSH DX
  000f:1022  PUSH AX
  000f:1023  MOV AL,0x8
  000f:1025  PUSH AX
  000f:1026  MOV AL,0xff
  000f:1028  PUSH AX
  000f:1029  CALLF 0x0130:0002
  000f:102e  MOV word ptr [BP + -0x18],BX
  000f:1031  MOV word ptr [BP + -0x16],ES
  000f:1034  LES AX,[BP + -0x18]
  000f:1037  MOV DI,ES
  000f:1039  OR DI,AX
  000f:103b  JZ 0x000f:10ac
  000f:103d  PUSH ES
  000f:103e  LES BX,[BP + -0x10]
  000f:1041  MOV CX,word ptr ES:[BX]
  000f:1044  MOV SI,AX
  000f:1046  POP ES
  000f:1047  CMP CX,word ptr ES:[SI + 0xa]
  000f:104b  JNZ 0x000f:1062
  000f:104d  PUSH ES
  000f:104e  LES BX,[BP + -0x10]
  000f:1051  MOV CX,word ptr ES:[BX + 0x2]
  000f:1055  POP ES
  000f:1056  CMP CX,word ptr ES:[SI + 0xc]
  000f:105a  JNZ 0x000f:1062
  000f:105c  CMP byte ptr [BP + 0x4],0xff
  000f:1060  JZ 0x000f:109a
  000f:1062  LES BX,[BP + -0x18]
  000f:1065  MOV AX,word ptr ES:[BX + 0xa]
  000f:1069  LES SI,[BP + -0x1c]
  000f:106c  CMP AX,word ptr ES:[SI + 0xa]
  000f:1070  JNZ 0x000f:109f
  000f:1072  PUSH ES
  000f:1073  LES BX,[BP + -0x18]
  000f:1076  MOV AX,word ptr ES:[BX + 0xc]
  000f:107a  POP ES
  000f:107b  CMP AX,word ptr ES:[SI + 0xc]
  000f:107f  JNZ 0x000f:109f
  000f:1081  CMP byte ptr [BP + 0x4],0x0
  000f:1085  JNZ 0x000f:109f
  000f:1087  LES BX,[BP + 0x6]
  000f:108a  LES AX,ES:[BX + 0x8]
  000f:108e  MOV SI,ES
  000f:1090  CMP SI,word ptr [BP + -0x16]
  000f:1093  JNZ 0x000f:1098
  000f:1095  CMP AX,word ptr [BP + -0x18]
  000f:1098  JZ 0x000f:109f
  000f:109a  MOV AX,0xfeaf
  000f:109d  JMP 0x000f:10b5
  000f:109f  LES BX,[BP + -0xc]
  000f:10a2  PUSH ES
  000f:10a3  PUSH BX
  000f:10a4  LES BX,[BP + -0x18]
  000f:10a7  PUSH ES
  000f:10a8  PUSH BX
  000f:10a9  JMP 0x000f:1023
  000f:10ac  CMP byte ptr [BP + 0x4],0x0
  000f:10b0  JNZ 0x000f:10b8
  000f:10b2  MOV AX,0x2
  000f:10b5  JMP 0x000f:119c
  000f:10b8  LES BX,[BP + 0x6]
  000f:10bb  LES AX,ES:[BX + 0x4]
  000f:10bf  MOV word ptr [BP + -0xc],AX
  000f:10c2  MOV word ptr [BP + -0xa],ES
  000f:10c5  PUSH ES
  000f:10c6  PUSH AX
  000f:10c7  MOV AX,0x0
  000f:10ca  MOV DX,AX
  000f:10cc  PUSH DX
  000f:10cd  PUSH AX
  000f:10ce  MOV AL,0x1
  000f:10d0  PUSH AX
  000f:10d1  MOV AL,0xff
  000f:10d3  PUSH AX
  000f:10d4  CALLF 0x0130:0002
  000f:10d9  MOV word ptr [BP + -0x14],BX
  000f:10dc  MOV word ptr [BP + -0x12],ES
  000f:10df  PUSH ES
  000f:10e0  LES SI,[BP + -0x10]
  000f:10e3  MOV AX,word ptr ES:[SI]
  000f:10e6  POP ES
  000f:10e7  CMP AX,word ptr ES:[BX + 0xa]
  000f:10eb  JNZ 0x000f:1108
  000f:10ed  LES SI,[BP + -0x10]
  000f:10f0  MOV AX,word ptr ES:[SI + 0x2]
  000f:10f4  LES BX,[BP + -0x14]
  000f:10f7  MOV CX,word ptr ES:[BX + 0xc]
  000f:10fb  CMP AX,CX
  000f:10fd  JBE 0x000f:1108
  000f:10ff  ADD CX,word ptr ES:[BX + 0x13]
  000f:1103  DEC CX
  000f:1104  CMP CX,AX
  000f:1106  JA 0x000f:1132
  000f:1108  LES BX,[BP + -0x14]
  000f:110b  MOV AX,word ptr ES:[BX + 0xa]
  000f:110f  ADD AX,word ptr ES:[BX + 0x11]
  000f:1113  DEC AX
  000f:1114  LES SI,[BP + -0x10]
  000f:1117  CMP AX,word ptr ES:[SI]
  000f:111a  JNZ 0x000f:1134
  000f:111c  MOV AX,word ptr ES:[SI + 0x2]
  000f:1120  LES BX,[BP + -0x14]
  000f:1123  MOV CX,word ptr ES:[BX + 0xc]
  000f:1127  CMP AX,CX
  000f:1129  JBE 0x000f:1134
  000f:112b  ADD CX,word ptr ES:[BX + 0x13]
  000f:112f  DEC CX
  000f:1130  CMP CX,AX
  000f:1132  JA 0x000f:118f
  000f:1134  LES BX,[BP + -0x10]
  000f:1137  MOV AX,word ptr ES:[BX + 0x2]
  000f:113b  LES SI,[BP + -0x14]
  000f:113e  CMP AX,word ptr ES:[SI + 0xc]
  000f:1142  JNZ 0x000f:115e
  000f:1144  LES BX,[BP + -0x10]
  000f:1147  MOV AX,word ptr ES:[BX]
  000f:114a  LES SI,[BP + -0x14]
  000f:114d  MOV CX,word ptr ES:[SI + 0xa]
  000f:1151  CMP AX,CX
  000f:1153  JBE 0x000f:115e
  000f:1155  ADD CX,word ptr ES:[SI + 0x11]
  000f:1159  DEC CX
  000f:115a  CMP CX,AX
  000f:115c  JA 0x000f:118f
  000f:115e  LES BX,[BP + -0x14]
  000f:1161  MOV AX,word ptr ES:[BX + 0xc]
  000f:1165  ADD AX,word ptr ES:[BX + 0x13]
  000f:1169  DEC AX
  000f:116a  LES SI,[BP + -0x10]
  000f:116d  CMP AX,word ptr ES:[SI + 0x2]
  000f:1171  JNZ 0x000f:118a
  000f:1173  MOV AX,word ptr ES:[SI]
  000f:1176  LES BX,[BP + -0x14]
  000f:1179  MOV CX,word ptr ES:[BX + 0xa]
  000f:117d  CMP AX,CX
  000f:117f  JBE 0x000f:118a
  000f:1181  ADD CX,word ptr ES:[BX + 0x11]
  000f:1185  DEC CX
  000f:1186  CMP CX,AX
  000f:1188  JA 0x000f:118f
  000f:118a  MOV AX,0xfd86
  000f:118d  JMP 0x000f:119c
  000f:118f  LES BX,[BP + 0xa]
  000f:1192  PUSH ES
  000f:1193  PUSH BX
  000f:1194  LES BX,[BP + 0x6]
  000f:1197  PUSH ES
  000f:1198  PUSH BX
  000f:1199  CALL 0x000f:0cf6
  000f:119c  MOV SP,BP
  000f:119e  POP BP
  000f:119f  RET 0xa

FUN_000f_11a2:
  000f:11a2  PUSH BP
  000f:11a3  MOV BP,SP
  000f:11a5  SUB SP,0x1c
  000f:11a8  MOV word ptr [BP + -0x18],0xfe6f
  000f:11ad  LES BX,[BP + 0x10]
  000f:11b0  LES BX,ES:[BX + 0x2]
  000f:11b4  MOV word ptr [BP + -0x4],BX
  000f:11b7  MOV word ptr [BP + -0x2],ES
  000f:11ba  LEA AX,[BX + 0x14]
  000f:11bd  MOV word ptr [BP + -0x8],AX
  000f:11c0  MOV word ptr [BP + -0x6],ES
  000f:11c3  LES BX,[BP + -0x4]
  000f:11c6  LEA BX,[BX + 0x1c]
  000f:11c9  MOV word ptr [BP + -0x1c],BX
  000f:11cc  MOV word ptr [BP + -0x1a],ES
  000f:11cf  PUSH ES
  000f:11d0  LES SI,[BP + 0xc]
  000f:11d3  MOV AX,word ptr ES:[SI + 0x10]
  000f:11d7  POP ES
  000f:11d8  MOV word ptr ES:[BX],AX
  000f:11db  PUSH ES
  000f:11dc  LES SI,[BP + 0xc]
  000f:11df  MOV AX,word ptr ES:[SI + 0x12]
  000f:11e3  POP ES
  000f:11e4  MOV word ptr ES:[BX + 0x2],AX
  000f:11e8  LES BX,[BP + 0xc]
  000f:11eb  LES AX,ES:[BX + 0x4]
  000f:11ef  MOV word ptr [BP + -0x16],AX
  000f:11f2  MOV word ptr [BP + -0x14],ES
  000f:11f5  MOV AX,0x0
  000f:11f8  MOV DX,AX
  000f:11fa  MOV word ptr [BP + -0x10],AX
  000f:11fd  MOV word ptr [BP + -0xe],DX
  000f:1200  LES BX,[BP + -0x16]
  000f:1203  PUSH ES
  000f:1204  PUSH BX
  000f:1205  LES BX,[BP + -0x10]
  000f:1208  PUSH ES
  000f:1209  PUSH BX
  000f:120a  MOV AL,0x8
  000f:120c  PUSH AX
  000f:120d  MOV AL,0xff
  000f:120f  PUSH AX
  000f:1210  CALLF 0x0130:0002
  000f:1215  MOV word ptr [BP + -0x10],BX
  000f:1218  MOV word ptr [BP + -0xe],ES
  000f:121b  MOV AX,ES
  000f:121d  OR AX,BX
  000f:121f  JZ 0x000f:129f
  000f:1221  PUSH ES
  000f:1222  LES SI,[BP + -0x8]
  000f:1225  MOV AX,word ptr ES:[SI]
  000f:1228  POP ES
  000f:1229  CMP AX,word ptr ES:[BX + 0xa]
  000f:122d  JNZ 0x000f:1283
  000f:122f  PUSH ES
  000f:1230  LES SI,[BP + -0x8]
  000f:1233  MOV CX,word ptr ES:[SI + 0x2]
  000f:1237  POP ES
  000f:1238  CMP CX,word ptr ES:[BX + 0xc]
  000f:123c  JNZ 0x000f:1283
  000f:123e  LES BX,[BP + 0x10]
  000f:1241  PUSH ES
  000f:1242  PUSH BX
  000f:1243  PUSH AX
  000f:1244  PUSH CX
  000f:1245  LES BX,[BP + -0x10]
  000f:1248  PUSH word ptr ES:[BX + 0x7]
  000f:124c  PUSH word ptr ES:[BX + 0x16]
  000f:1250  CALL 0x000f:0002
  000f:1253  LES AX,[BP + -0x10]
  000f:1256  PUSH ES
  000f:1257  LES BX,[BP + 0xc]
  000f:125a  MOV word ptr ES:[BX + 0x8],AX
  000f:125e  POP DX
  000f:125f  MOV word ptr ES:[BX + 0xa],DX
  000f:1263  LES BX,[BP + -0x8]
  000f:1266  MOV AX,word ptr ES:[BX]
  000f:1269  LES SI,[BP + -0x1c]
  000f:126c  MOV word ptr ES:[SI],AX
  000f:126f  PUSH ES
  000f:1270  LES BX,[BP + -0x8]
  000f:1273  MOV AX,word ptr ES:[BX + 0x2]
  000f:1277  POP ES
  000f:1278  MOV word ptr ES:[SI + 0x2],AX
  000f:127c  MOV word ptr [BP + -0x18],0x2
  000f:1281  JMP 0x000f:129c
  000f:1283  LES AX,[BP + -0x10]
  000f:1286  MOV DI,ES
  000f:1288  CMP word ptr [BP + 0x6],DI
  000f:128b  JNZ 0x000f:1290
  000f:128d  CMP word ptr [BP + 0x4],AX
  000f:1290  JZ 0x000f:129c
  000f:1292  LES BX,[BP + 0x10]
  000f:1295  PUSH ES
  000f:1296  PUSH BX
  000f:1297  PUSH DI
  000f:1298  PUSH AX
  000f:1299  CALL 0x000f:011d
  000f:129c  JMP 0x000f:1200
  000f:129f  MOV AX,word ptr [BP + -0x18]
  000f:12a2  MOV SP,BP
  000f:12a4  POP BP
  000f:12a5  RET 0x10

FUN_000f_12a8:
  000f:12a8  PUSH BP
  000f:12a9  MOV BP,SP
  000f:12ab  PUSH CX
  000f:12ac  LES BX,[BP + 0x4]
  000f:12af  MOV AX,word ptr ES:[BX + 0x6]
  000f:12b3  OR AX,word ptr ES:[BX + 0x4]
  000f:12b7  JNZ 0x000f:12c0
  000f:12b9  MOV byte ptr ES:[BX + 0x14],0xff
  000f:12be  JMP 0x000f:132d
  000f:12c0  LES BX,[BP + 0x8]
  000f:12c3  PUSH ES
  000f:12c4  PUSH BX
  000f:12c5  LES BX,[BP + 0x4]
  000f:12c8  PUSH ES
  000f:12c9  PUSH BX
  000f:12ca  MOV AX,0x0
  000f:12cd  PUSH AX
  000f:12ce  MOV AX,0x2000
  000f:12d1  PUSH AX
  000f:12d2  MOV AX,0x0
  000f:12d5  MOV DX,AX
  000f:12d7  PUSH DX
  000f:12d8  PUSH AX
  000f:12d9  CALL 0x000f:11a2
  000f:12dc  MOV word ptr [BP + -0x2],AX
  000f:12df  CMP AX,-0x1
  000f:12e2  JLE 0x000f:1330
  000f:12e4  LES BX,[BP + 0x4]
  000f:12e7  CMP byte ptr ES:[BX + 0x17],0xff
  000f:12ec  JNZ 0x000f:130c
  000f:12ee  LES BX,[BP + 0x8]
  000f:12f1  PUSH ES
  000f:12f2  PUSH BX
  000f:12f3  LES BX,[BP + 0x4]
  000f:12f6  LES BX,ES:[BX + 0x4]
  000f:12fa  PUSH ES
  000f:12fb  PUSH BX
  000f:12fc  CALL 0x000f:00a3
  000f:12ff  LES BX,[BP + 0x8]
  000f:1302  PUSH ES
  000f:1303  PUSH BX
  000f:1304  LES BX,[BP + 0x4]
  000f:1307  PUSH ES
  000f:1308  PUSH BX
  000f:1309  CALL 0x000f:052d
  000f:130c  LES BX,[BP + 0x4]
  000f:130f  CMP byte ptr ES:[BX + 0x14],0xff
  000f:1314  JNZ 0x000f:131d
  000f:1316  MOV byte ptr ES:[BX + 0x14],0x0
  000f:131b  JMP 0x000f:1325
  000f:131d  LES BX,[BP + 0x4]
  000f:1320  MOV byte ptr ES:[BX + 0x14],0xff
  000f:1325  LES BX,[BP + 0x4]
  000f:1328  MOV byte ptr ES:[BX + 0x17],0x0
  000f:132d  MOV AX,0x2
  000f:1330  MOV SP,BP
  000f:1332  POP BP
  000f:1333  RET 0x8

FUN_000f_1336:
  000f:1336  PUSH BP
  000f:1337  MOV BP,SP
  000f:1339  SUB SP,0x1a
  000f:133c  LES BX,[BP + 0x8]
  000f:133f  LES AX,ES:[BX + 0x2]
  000f:1343  MOV word ptr [BP + -0x6],AX
  000f:1346  MOV word ptr [BP + -0x4],ES
  000f:1349  MOV BX,AX
  000f:134b  LEA CX,[BX + 0x20]
  000f:134e  MOV word ptr [BP + -0xa],CX
  000f:1351  MOV word ptr [BP + -0x8],ES
  000f:1354  LES BX,[BP + -0x6]
  000f:1357  LEA AX,[BX + 0x14]
  000f:135a  MOV word ptr [BP + -0xe],AX
  000f:135d  MOV word ptr [BP + -0xc],ES
  000f:1360  LES BX,[BP + -0x6]
  000f:1363  LEA AX,[BX + 0x1c]
  000f:1366  MOV word ptr [BP + -0x16],AX
  000f:1369  MOV word ptr [BP + -0x14],ES
  000f:136c  LES BX,[BP + -0xe]
  000f:136f  MOV AX,word ptr ES:[BX]
  000f:1372  MOV word ptr [BP + -0x1a],AX
  000f:1375  MOV AX,word ptr ES:[BX + 0x2]
  000f:1379  MOV word ptr [BP + -0x18],AX
  000f:137c  PUSH ES
  000f:137d  LES SI,[BP + -0x16]
  000f:1380  MOV AX,word ptr ES:[SI]
  000f:1383  POP ES
  000f:1384  MOV word ptr ES:[BX],AX
  000f:1387  PUSH ES
  000f:1388  LES SI,[BP + -0x16]
  000f:138b  MOV CX,word ptr ES:[SI + 0x2]
  000f:138f  POP ES
  000f:1390  MOV word ptr ES:[BX + 0x2],CX
  000f:1394  LES BX,[BP + 0x4]
  000f:1397  MOV DI,word ptr ES:[BX + 0x6]
  000f:139b  OR DI,word ptr ES:[BX + 0x4]
  000f:139f  JNZ 0x000f:13de
  000f:13a1  LES SI,[BP + -0xa]
  000f:13a4  MOV word ptr ES:[SI],AX
  000f:13a7  MOV word ptr ES:[SI + 0x2],CX
  000f:13ab  LES BX,[BP + -0x6]
  000f:13ae  MOV byte ptr ES:[BX + 0x28],0x0
  000f:13b3  LES BX,[BP + 0x8]
  000f:13b6  PUSH ES
  000f:13b7  PUSH BX
  000f:13b8  LES BX,[BP + 0x4]
  000f:13bb  PUSH ES
  000f:13bc  PUSH BX
  000f:13bd  CALL 0x000f:1505
  000f:13c0  MOV word ptr [BP + -0x12],AX
  000f:13c3  CMP AX,-0x1
  000f:13c6  JG 0x000f:13de
  000f:13c8  MOV AX,word ptr [BP + -0x1a]
  000f:13cb  LES BX,[BP + -0xe]
  000f:13ce  MOV word ptr ES:[BX],AX
  000f:13d1  MOV AX,word ptr [BP + -0x18]
  000f:13d4  MOV word ptr ES:[BX + 0x2],AX
  000f:13d8  MOV AX,0xfd86
  000f:13db  JMP 0x000f:14c4
  000f:13de  LES BX,[BP + 0x8]
  000f:13e1  LES AX,ES:[BX + 0x2]
  000f:13e5  MOV word ptr [BP + -0x6],AX
  000f:13e8  MOV word ptr [BP + -0x4],ES
  000f:13eb  LES BX,[BP + 0x8]
  000f:13ee  PUSH ES
  000f:13ef  PUSH BX
  000f:13f0  LES BX,[BP + 0x4]
  000f:13f3  LES BX,ES:[BX + 0x4]
  000f:13f7  PUSH ES
  000f:13f8  PUSH BX
  000f:13f9  CALL 0x000f:00a3
  000f:13fc  LES BX,[BP + 0x8]
  000f:13ff  PUSH ES
  000f:1400  PUSH BX
  000f:1401  LES BX,[BP + 0x4]
  000f:1404  PUSH ES
  000f:1405  PUSH BX
  000f:1406  MOV AX,0x2000
  000f:1409  PUSH AX
  000f:140a  PUSH AX
  000f:140b  MOV AX,0x0
  000f:140e  MOV DX,AX
  000f:1410  PUSH DX
  000f:1411  PUSH AX
  000f:1412  CALL 0x000f:11a2
  000f:1415  MOV word ptr [BP + -0x12],AX
  000f:1418  LES BX,[BP + 0x8]
  000f:141b  PUSH ES
  000f:141c  PUSH BX
  000f:141d  LES BX,[BP + 0x4]
  000f:1420  PUSH ES
  000f:1421  PUSH BX
  000f:1422  MOV AL,0xff
  000f:1424  PUSH AX
  000f:1425  CALL 0x000f:0fbc
  000f:1428  MOV word ptr [BP + -0x12],AX
  000f:142b  CMP AX,-0x1
  000f:142e  JG 0x000f:147d
  000f:1430  LES BX,[BP + 0x4]
  000f:1433  CMP byte ptr ES:[BX + 0x17],0xff
  000f:1438  JNZ 0x000f:1460
  000f:143a  LES BX,[BP + 0x8]
  000f:143d  PUSH ES
  000f:143e  PUSH BX
  000f:143f  LES BX,[BP + 0x4]
  000f:1442  LES BX,ES:[BX + 0x4]
  000f:1446  PUSH ES
  000f:1447  PUSH BX
  000f:1448  CALL 0x000f:00a3
  000f:144b  LES BX,[BP + 0x8]
  000f:144e  PUSH ES
  000f:144f  PUSH BX
  000f:1450  LES BX,[BP + 0x4]
  000f:1453  PUSH ES
  000f:1454  PUSH BX
  000f:1455  CALL 0x000f:052d
  000f:1458  LES BX,[BP + 0x4]
  000f:145b  MOV byte ptr ES:[BX + 0x17],0x0
  000f:1460  LES BX,[BP + 0x4]
  000f:1463  MOV byte ptr ES:[BX + 0x14],0x0
  000f:1468  MOV AX,word ptr [BP + -0x1a]
  000f:146b  LES BX,[BP + -0xe]
  000f:146e  MOV word ptr ES:[BX],AX
  000f:1471  MOV AX,word ptr [BP + -0x18]
  000f:1474  MOV word ptr ES:[BX + 0x2],AX
  000f:1478  MOV AX,word ptr [BP + -0x12]
  000f:147b  JMP 0x000f:14c4
  000f:147d  LES BX,[BP + 0x8]
  000f:1480  PUSH ES
  000f:1481  PUSH BX
  000f:1482  LES BX,[BP + 0x4]
  000f:1485  PUSH ES
  000f:1486  PUSH BX
  000f:1487  CALL 0x000f:0570
  000f:148a  MOV word ptr [BP + -0x12],AX
  000f:148d  CMP AX,-0x1
  000f:1490  JG 0x000f:14a4
  000f:1492  MOV CX,word ptr [BP + -0x1a]
  000f:1495  LES BX,[BP + -0xe]
  000f:1498  MOV word ptr ES:[BX],CX
  000f:149b  MOV CX,word ptr [BP + -0x18]
  000f:149e  MOV word ptr ES:[BX + 0x2],CX
  000f:14a2  JMP 0x000f:14c4
  000f:14a4  MOV AL,0xff
  000f:14a6  LES BX,[BP + 0x4]
  000f:14a9  MOV byte ptr ES:[BX + 0x17],AL
  000f:14ad  MOV byte ptr ES:[BX + 0x16],AL
  000f:14b1  MOV AX,word ptr [BP + -0x1a]
  000f:14b4  LES BX,[BP + -0xe]
  000f:14b7  MOV word ptr ES:[BX],AX
  000f:14ba  MOV AX,word ptr [BP + -0x18]
  000f:14bd  MOV word ptr ES:[BX + 0x2],AX
  000f:14c1  MOV AX,0x2
  000f:14c4  MOV SP,BP
  000f:14c6  POP BP
  000f:14c7  RET 0x8

FUN_000f_14ca:
  000f:14ca  PUSH BP
  000f:14cb  MOV BP,SP
  000f:14cd  PUSH CX
  000f:14ce  PUSH CX
  000f:14cf  MOV BX,0x22e
  000f:14d2  MOV word ptr [BP + -0x4],BX
  000f:14d5  MOV word ptr [BP + -0x2],DS
  000f:14d8  MOV AL,0x1
  000f:14da  MOV byte ptr [BX + 0x1d],AL
  000f:14dd  MOV byte ptr [BX + 0x2e],AL
  000f:14e0  MOV word ptr [BX + 0x2f],0x0
  000f:14e5  MOV CX,word ptr [0xbc]
  000f:14e9  MOV word ptr [BX + 0x7],CX
  000f:14ec  MOV AH,0x0
  000f:14ee  MOV word ptr [BX + 0x31],AX
  000f:14f1  LEA DI,[BX + 0x1e]
  000f:14f4  MOV SI,0x309
  000f:14f7  MOV CX,0x10
  000f:14fa  PUSH DS
  000f:14fb  POP ES
  000f:14fc  CLD
  000f:14fd  MOVSB.REP ES:DI,SI
  000f:14ff  MOV SP,BP
  000f:1501  POP BP
  000f:1502  RET 0x4

FUN_000f_1505:
  000f:1505  PUSH BP
  000f:1506  MOV BP,SP
  000f:1508  SUB SP,0x22
  000f:150b  LES BX,[BP + 0x8]
  000f:150e  LES AX,ES:[BX + 0x2]
  000f:1512  MOV word ptr [BP + -0xe],AX
  000f:1515  MOV word ptr [BP + -0xc],ES
  000f:1518  MOV BX,AX
  000f:151a  LEA AX,[BX + 0x14]
  000f:151d  MOV word ptr [BP + -0x1c],AX
  000f:1520  MOV word ptr [BP + -0x1a],ES
  000f:1523  LES BX,[BP + 0x8]
  000f:1526  PUSH ES
  000f:1527  PUSH BX
  000f:1528  MOV AX,0x319
  000f:152b  PUSH DS
  000f:152c  PUSH AX
  000f:152d  MOV AL,0x57
  000f:152f  PUSH AX
  000f:1530  LEA AX,[BP + -0x10]
  000f:1533  PUSH SS
  000f:1534  PUSH AX
  000f:1535  CALLF 0x0019:0239
  000f:153a  MOV word ptr [BP + -0x2],AX
  000f:153d  CMP AX,-0x1
  000f:1540  JG 0x000f:1545
  000f:1542  JMP 0x000f:1762
  000f:1545  LES BX,[BP + 0x8]
  000f:1548  PUSH ES
  000f:1549  PUSH BX
  000f:154a  LES BX,[BP + -0xe]
  000f:154d  LEA AX,[BX + 0x20]
  000f:1550  PUSH ES
  000f:1551  PUSH AX
  000f:1552  LES BX,[BP + -0xe]
  000f:1555  PUSH word ptr ES:[BX + 0x28]
  000f:1559  MOV AX,0x0
  000f:155c  MOV DX,AX
  000f:155e  PUSH DX
  000f:155f  PUSH AX
  000f:1560  LEA AX,[BP + -0x14]
  000f:1563  PUSH SS
  000f:1564  PUSH AX
  000f:1565  LEA AX,[BP + -0x18]
  000f:1568  PUSH SS
  000f:1569  PUSH AX
  000f:156a  MOV AL,0x1
  000f:156c  PUSH AX
  000f:156d  CALLF 0x014c:0267
  000f:1572  MOV word ptr [BP + -0x2],AX
  000f:1575  CMP AX,-0x1
  000f:1578  JG 0x000f:15b2
  000f:157a  LES BX,[BP + 0x8]
  000f:157d  PUSH ES
  000f:157e  PUSH BX
  000f:157f  LES BX,[BP + -0xe]
  000f:1582  LEA AX,[BX + 0x20]
  000f:1585  PUSH ES
  000f:1586  PUSH AX
  000f:1587  LES BX,[BP + -0xe]
  000f:158a  PUSH word ptr ES:[BX + 0x28]
  000f:158e  MOV AX,0x0
  000f:1591  MOV DX,AX
  000f:1593  PUSH DX
  000f:1594  PUSH AX
  000f:1595  LEA AX,[BP + -0x14]
  000f:1598  PUSH SS
  000f:1599  PUSH AX
  000f:159a  LEA AX,[BP + -0x18]
  000f:159d  PUSH SS
  000f:159e  PUSH AX
  000f:159f  MOV AL,0x7
  000f:15a1  PUSH AX
  000f:15a2  CALLF 0x014c:0267
  000f:15a7  MOV word ptr [BP + -0x2],AX
  000f:15aa  CMP AX,-0x1
  000f:15ad  JG 0x000f:15b2
  000f:15af  JMP 0x000f:16d7
  000f:15b2  LES BX,[BP + 0x4]
  000f:15b5  LES AX,ES:[BX + 0x4]
  000f:15b9  MOV DI,ES
  000f:15bb  OR DI,AX
  000f:15bd  JZ 0x000f:15e7
  000f:15bf  LES BX,[BP + 0x8]
  000f:15c2  PUSH ES
  000f:15c3  PUSH BX
  000f:15c4  LES BX,[BP + 0x4]
  000f:15c7  LES BX,ES:[BX + 0x4]
  000f:15cb  PUSH ES
  000f:15cc  PUSH BX
  000f:15cd  CALL 0x000f:00a3
  000f:15d0  LES BX,[BP + 0x8]
  000f:15d3  PUSH ES
  000f:15d4  PUSH BX
  000f:15d5  LES BX,[BP + 0x4]
  000f:15d8  LES BX,ES:[BX + 0x4]
  000f:15dc  PUSH ES
  000f:15dd  PUSH BX
  000f:15de  MOV AX,0x0
  000f:15e1  PUSH AX
  000f:15e2  CALLF 0x0100:0002
  000f:15e7  LES BX,[BP + 0x8]
  000f:15ea  PUSH ES
  000f:15eb  PUSH BX
  000f:15ec  LES BX,[BP + -0x14]
  000f:15ef  PUSH ES
  000f:15f0  PUSH BX
  000f:15f1  PUSH word ptr [BP + -0x10]
  000f:15f4  CALLF 0x0100:0002
  000f:15f9  LES AX,[BP + -0x14]
  000f:15fc  PUSH ES
  000f:15fd  LES BX,[BP + 0x4]
  000f:1600  MOV word ptr ES:[BX + 0x4],AX
  000f:1604  POP DX
  000f:1605  MOV word ptr ES:[BX + 0x6],DX
  000f:1609  PUSH ES
  000f:160a  LES CX,[BP + -0x18]
  000f:160d  PUSH ES
  000f:160e  MOV ES,word ptr [BP + -0x24]
  000f:1611  MOV word ptr ES:[BX],CX
  000f:1614  POP DI
  000f:1615  MOV word ptr ES:[BX + 0x2],DI
  000f:1619  PUSH DX
  000f:161a  PUSH AX
  000f:161b  MOV AX,0x0
  000f:161e  MOV DX,AX
  000f:1620  PUSH DX
  000f:1621  PUSH AX
  000f:1622  MOV AL,0x1
  000f:1624  PUSH AX
  000f:1625  MOV AL,0xff
  000f:1627  PUSH AX
  000f:1628  CALLF 0x0130:0002
  000f:162d  MOV word ptr [BP + -0x20],BX
  000f:1630  MOV word ptr [BP + -0x1e],ES
  000f:1633  MOV AX,word ptr ES:[BX + 0xa]
  000f:1637  LES SI,[BP + 0x4]
  000f:163a  MOV word ptr ES:[SI + 0x10],AX
  000f:163e  PUSH ES
  000f:163f  LES BX,[BP + -0x20]
  000f:1642  MOV AX,word ptr ES:[BX + 0xc]
  000f:1646  POP ES
  000f:1647  MOV word ptr ES:[SI + 0x12],AX
  000f:164b  LES BX,[BP + 0x8]
  000f:164e  PUSH ES
  000f:164f  PUSH BX
  000f:1650  LES BX,[BP + 0x4]
  000f:1653  PUSH ES
  000f:1654  PUSH BX
  000f:1655  MOV AX,0x2000
  000f:1658  PUSH AX
  000f:1659  PUSH AX
  000f:165a  MOV AX,0x0
  000f:165d  MOV DX,AX
  000f:165f  PUSH DX
  000f:1660  PUSH AX
  000f:1661  CALL 0x000f:11a2
  000f:1664  MOV word ptr [BP + -0x2],AX
  000f:1667  LES BX,[BP + 0x4]
  000f:166a  MOV byte ptr ES:[BX + 0x15],0x0
  000f:166f  CMP AX,-0x1
  000f:1672  POP CX
  000f:1673  JLE 0x000f:1678
  000f:1675  JMP 0x000f:172a
  000f:1678  MOV AX,word ptr ES:[BX + 0xa]
  000f:167c  OR AX,word ptr ES:[BX + 0x8]
  000f:1680  JZ 0x000f:16b9
  000f:1682  MOV byte ptr [BP + -0x21],0xff
  000f:1686  LES BX,[BP + 0x8]
  000f:1689  PUSH ES
  000f:168a  PUSH BX
  000f:168b  LES BX,[BP + 0x4]
  000f:168e  PUSH ES
  000f:168f  PUSH BX
  000f:1690  CALL 0x000f:0cf6
  000f:1693  MOV word ptr [BP + -0x2],AX
  000f:1696  CMP AX,-0x1
  000f:1699  JLE 0x000f:16da
  000f:169b  MOV AX,0x22e
  000f:169e  MOV word ptr [BP + -0xa],AX
  000f:16a1  MOV word ptr [BP + -0x8],DS
  000f:16a4  LES BX,[BP + 0x4]
  000f:16a7  LES BX,ES:[BX + 0x4]
  000f:16ab  PUSH ES
  000f:16ac  PUSH BX
  000f:16ad  CALL 0x000f:0cad
  000f:16b0  LES BX,[BP + -0xa]
  000f:16b3  MOV byte ptr ES:[BX + 0x4],AL
  000f:16b7  JMP 0x000f:16bd
  000f:16b9  MOV byte ptr [BP + -0x21],0x0
  000f:16bd  CMP byte ptr [BP + -0x21],0x0
  000f:16c1  JNZ 0x000f:16dc
  000f:16c3  LES BX,[BP + 0x4]
  000f:16c6  CMP byte ptr ES:[BX + 0x17],0x0
  000f:16cb  JNZ 0x000f:16dc
  000f:16cd  LES BX,[BP + -0xe]
  000f:16d0  CMP byte ptr ES:[BX + 0x2],0x2
  000f:16d5  JNZ 0x000f:16dc
  000f:16d7  MOV AX,0xfd87
  000f:16da  JMP 0x000f:1728
  000f:16dc  MOV AX,0x0
  000f:16df  MOV DX,AX
  000f:16e1  LES BX,[BP + 0x4]
  000f:16e4  MOV word ptr ES:[BX + 0x8],AX
  000f:16e8  MOV word ptr ES:[BX + 0xa],DX
  000f:16ec  CMP byte ptr ES:[BX + 0x17],0x0
  000f:16f1  JNZ 0x000f:1702
  000f:16f3  PUSH ES
  000f:16f4  PUSH BX
  000f:16f5  CALL 0x000f:14ca
  000f:16f8  LES BX,[BP + 0x4]
  000f:16fb  MOV byte ptr ES:[BX + 0x16],0x0
  000f:1700  JMP 0x000f:1725
  000f:1702  CMP byte ptr [BP + -0x21],0x0
  000f:1706  JNZ 0x000f:1725
  000f:1708  LES BX,[BP + 0x8]
  000f:170b  PUSH ES
  000f:170c  PUSH BX
  000f:170d  LES BX,[BP + 0x4]
  000f:1710  PUSH ES
  000f:1711  PUSH BX
  000f:1712  CALL 0x000f:0cf6
  000f:1715  MOV word ptr [BP + -0x2],AX
  000f:1718  CMP AX,-0x1
  000f:171b  JLE 0x000f:1762
  000f:171d  LES BX,[BP + 0x4]
  000f:1720  MOV byte ptr ES:[BX + 0x16],0xff
  000f:1725  MOV AX,0x2
  000f:1728  JMP 0x000f:1762
  000f:172a  LES BX,[BP + 0x4]
  000f:172d  MOV byte ptr ES:[BX + 0x16],0xff
  000f:1732  LES SI,ES:[BX + 0x8]
  000f:1736  PUSH ES
  000f:1737  LES DI,[BP + 0x4]
  000f:173a  LES DI,ES:[DI + 0xc]
  000f:173e  MOV CX,0x33
  000f:1741  PUSH DS
  000f:1742  MOV DS,word ptr [BP + -0x24]
  000f:1745  CLD
  000f:1746  MOVSB.REP ES:DI,SI
  000f:1748  POP DS
  000f:1749  POP CX
  000f:174a  LES BX,[BP + 0x8]
  000f:174d  PUSH ES
  000f:174e  PUSH BX
  000f:174f  LES BX,[BP + 0x4]
  000f:1752  PUSH ES
  000f:1753  PUSH BX
  000f:1754  CALL 0x000f:0570
  000f:1757  MOV word ptr [BP + -0x2],AX
  000f:175a  LES BX,[BP + 0x4]
  000f:175d  MOV byte ptr ES:[BX + 0x17],0xff
  000f:1762  MOV SP,BP
  000f:1764  POP BP
  000f:1765  RET 0x8

FUN_000f_1768:
  000f:1768  PUSH BP
  000f:1769  MOV BP,SP
  000f:176b  PUSH CX
  000f:176c  PUSH CX
  000f:176d  MOV AX,0x0
  000f:1770  MOV DX,AX
  000f:1772  MOV word ptr [BP + -0x4],AX
  000f:1775  MOV word ptr [BP + -0x2],DX
  000f:1778  LES BX,[BP + 0x8]
  000f:177b  PUSH ES
  000f:177c  PUSH BX
  000f:177d  LES BX,[BP + -0x4]
  000f:1780  PUSH ES
  000f:1781  PUSH BX
  000f:1782  MOV AL,0xff
  000f:1784  PUSH AX
  000f:1785  PUSH AX
  000f:1786  CALLF 0x0130:0002
  000f:178b  MOV word ptr [BP + -0x4],BX
  000f:178e  MOV word ptr [BP + -0x2],ES
  000f:1791  MOV AX,ES
  000f:1793  OR AX,BX
  000f:1795  JZ 0x000f:17e0
  000f:1797  LES BX,[BP + -0x4]
  000f:179a  MOV AL,byte ptr ES:[BX + 0x3]
  000f:179e  CMP AL,0x2
  000f:17a0  JZ 0x000f:17aa
  000f:17a2  CMP AL,0x3
  000f:17a4  JZ 0x000f:17aa
  000f:17a6  CMP AL,0x7
  000f:17a8  JNZ 0x000f:1778
  000f:17aa  LES BX,[BP + -0x4]
  000f:17ad  MOV AX,word ptr ES:[BX + 0x14]
  000f:17b1  MOV CX,word ptr ES:[BX + 0x12]
  000f:17b5  MUL CX
  000f:17b7  SHL AX,0x1
  000f:17b9  MOV SI,AX
  000f:17bb  MOV DX,word ptr ES:[BX + SI + 0x16]
  000f:17bf  CMP DX,-0x1
  000f:17c2  JZ 0x000f:1778
  000f:17c4  MOV AX,word ptr ES:[BX + 0x14]
  000f:17c8  MUL CX
  000f:17ca  MOV DX,word ptr ES:[BX + SI + 0x16]
  000f:17ce  CMP DX,word ptr [BP + 0x6]
  000f:17d1  JNZ 0x000f:1778
  000f:17d3  MOV DX,word ptr [BP + 0x4]
  000f:17d6  OR DX,0x8000
  000f:17da  MOV word ptr ES:[BX + SI + 0x16],DX
  000f:17de  JMP 0x000f:1778
  000f:17e0  MOV SP,BP
  000f:17e2  POP BP
  000f:17e3  RET 0x8

FUN_000f_17e6:
  000f:17e6  PUSH BP
  000f:17e7  MOV BP,SP
  000f:17e9  SUB SP,0xa
  000f:17ec  LES BX,[BP + 0x4]
  000f:17ef  PUSH ES
  000f:17f0  PUSH BX
  000f:17f1  MOV AX,0x0
  000f:17f4  MOV DX,AX
  000f:17f6  PUSH DX
  000f:17f7  PUSH AX
  000f:17f8  MOV AL,0x8
  000f:17fa  PUSH AX
  000f:17fb  MOV AL,0xff
  000f:17fd  PUSH AX
  000f:17fe  CALLF 0x0130:0002
  000f:1803  MOV word ptr [BP + -0x4],BX
  000f:1806  MOV word ptr [BP + -0x2],ES
  000f:1809  MOV word ptr [BP + -0xa],0x0
  000f:180e  LES AX,[BP + -0x4]
  000f:1811  MOV DI,ES
  000f:1813  OR DI,AX
  000f:1815  JZ 0x000f:1856
  000f:1817  LES BX,[BP + 0x4]
  000f:181a  PUSH ES
  000f:181b  PUSH BX
  000f:181c  LES BX,[BP + -0x4]
  000f:181f  MOV AL,byte ptr ES:[BX + 0x4]
  000f:1823  MOV AH,0x0
  000f:1825  PUSH AX
  000f:1826  PUSH word ptr [BP + -0xa]
  000f:1829  CALL 0x000f:1768
  000f:182c  MOV AX,word ptr [BP + -0xa]
  000f:182f  LES BX,[BP + -0x4]
  000f:1832  MOV byte ptr ES:[BX + 0x4],AL
  000f:1836  INC word ptr [BP + -0xa]
  000f:1839  LES BX,[BP + 0x4]
  000f:183c  PUSH ES
  000f:183d  PUSH BX
  000f:183e  LES BX,[BP + -0x4]
  000f:1841  PUSH ES
  000f:1842  PUSH BX
  000f:1843  MOV AL,0x8
  000f:1845  PUSH AX
  000f:1846  MOV AL,0xff
  000f:1848  PUSH AX
  000f:1849  CALLF 0x0130:0002
  000f:184e  MOV word ptr [BP + -0x4],BX
  000f:1851  MOV word ptr [BP + -0x2],ES
  000f:1854  JMP 0x000f:180e
  000f:1856  MOV AX,0x0
  000f:1859  MOV DX,AX
  000f:185b  MOV word ptr [BP + -0x8],AX
  000f:185e  MOV word ptr [BP + -0x6],DX
  000f:1861  LES BX,[BP + 0x4]
  000f:1864  PUSH ES
  000f:1865  PUSH BX
  000f:1866  LES BX,[BP + -0x8]
  000f:1869  PUSH ES
  000f:186a  PUSH BX
  000f:186b  MOV AL,0xff
  000f:186d  PUSH AX
  000f:186e  PUSH AX
  000f:186f  CALLF 0x0130:0002
  000f:1874  MOV word ptr [BP + -0x8],BX
  000f:1877  MOV word ptr [BP + -0x6],ES
  000f:187a  MOV AX,ES
  000f:187c  OR AX,BX
  000f:187e  JZ 0x000f:18b3
  000f:1880  LES BX,[BP + -0x8]
  000f:1883  MOV AL,byte ptr ES:[BX + 0x3]
  000f:1887  CMP AL,0x2
  000f:1889  JZ 0x000f:1893
  000f:188b  CMP AL,0x3
  000f:188d  JZ 0x000f:1893
  000f:188f  CMP AL,0x7
  000f:1891  JNZ 0x000f:1861
  000f:1893  LES BX,[BP + -0x8]
  000f:1896  MOV AX,word ptr ES:[BX + 0x14]
  000f:189a  MOV CX,word ptr ES:[BX + 0x12]
  000f:189e  MUL CX
  000f:18a0  SHL AX,0x1
  000f:18a2  MOV SI,AX
  000f:18a4  CMP word ptr ES:[BX + SI + 0x16],-0x1
  000f:18a9  JZ 0x000f:1861
  000f:18ab  AND word ptr ES:[BX + SI + 0x16],0x7fff
  000f:18b1  JMP 0x000f:1861
  000f:18b3  MOV SP,BP
  000f:18b5  POP BP
  000f:18b6  RET 0x8

FUN_000f_18b9:
  000f:18b9  PUSH BP
  000f:18ba  MOV BP,SP
  000f:18bc  SUB SP,0x8
  000f:18bf  LES BX,[BP + 0x8]
  000f:18c2  MOV CX,word ptr ES:[BX + 0x6]
  000f:18c6  SUB CX,word ptr ES:[BX + 0x1]
  000f:18ca  LES SI,[BP + 0x4]
  000f:18cd  SUB CX,word ptr ES:[SI + 0x1]
  000f:18d1  PUSH CX
  000f:18d2  LES BX,[BP + 0x8]
  000f:18d5  PUSH ES
  000f:18d6  PUSH BX
  000f:18d7  CALLF 0x0164:0002
  000f:18dc  POP CX
  000f:18dd  SUB CX,AX
  000f:18df  MOV word ptr [BP + -0x6],CX
  000f:18e2  MOV AX,0x0
  000f:18e5  MOV DX,AX
  000f:18e7  MOV word ptr [BP + -0x4],AX
  000f:18ea  MOV word ptr [BP + -0x2],DX
  000f:18ed  LES BX,[BP + 0x8]
  000f:18f0  PUSH ES
  000f:18f1  PUSH BX
  000f:18f2  LES BX,[BP + -0x4]
  000f:18f5  PUSH ES
  000f:18f6  PUSH BX
  000f:18f7  MOV AL,0xff
  000f:18f9  PUSH AX
  000f:18fa  PUSH AX
  000f:18fb  CALLF 0x0130:0002
  000f:1900  MOV word ptr [BP + -0x4],BX
  000f:1903  MOV word ptr [BP + -0x2],ES
  000f:1906  MOV AX,ES
  000f:1908  OR AX,BX
  000f:190a  JNZ 0x000f:1915
  000f:190c  MOV AX,word ptr [BP + -0x6]
  000f:190f  MOV SP,BP
  000f:1911  POP BP
  000f:1912  RET 0x8
  000f:1915  LES BX,[BP + -0x4]
  000f:1918  MOV AL,byte ptr ES:[BX + 0x3]
  000f:191c  CMP AL,0x7
  000f:191e  JZ 0x000f:1928
  000f:1920  CMP AL,0x2
  000f:1922  JZ 0x000f:1928
  000f:1924  CMP AL,0x3
  000f:1926  JNZ 0x000f:18ed
  000f:1928  LES BX,[BP + -0x4]
  000f:192b  MOV AX,word ptr ES:[BX + 0x14]
  000f:192f  MUL word ptr ES:[BX + 0x12]
  000f:1933  SHL AX,0x1
  000f:1935  PUSH ES
  000f:1936  LES SI,[BP + 0x4]
  000f:1939  MOV CL,byte ptr ES:[SI + 0x4]
  000f:193d  MOV CH,0x0
  000f:193f  MOV SI,AX
  000f:1941  POP ES
  000f:1942  CMP CX,word ptr ES:[BX + SI + 0x16]
  000f:1946  JNZ 0x000f:18ed
  000f:1948  MOV AX,word ptr ES:[BX + 0x1]
  000f:194c  SUB word ptr [BP + -0x6],AX
  000f:194f  JMP 0x000f:18ed

FUN_000f_1951:
  000f:1951  PUSH BP
  000f:1952  MOV BP,SP
  000f:1954  SUB SP,0xc
  000f:1957  LES BX,[BP + 0xc]
  000f:195a  MOV AX,word ptr ES:[BX + 0x6]
  000f:195e  MOV word ptr [BP + -0xa],AX
  000f:1961  PUSH ES
  000f:1962  LES SI,[BP + 0x8]
  000f:1965  MOV CX,word ptr ES:[SI + 0x1]
  000f:1969  MOV DI,BX
  000f:196b  PUSH DS
  000f:196c  PUSH ES
  000f:196d  MOV ES,word ptr [BP + -0xe]
  000f:1970  POP DS
  000f:1971  CLD
  000f:1972  MOVSB.REP ES:DI,SI
  000f:1974  POP DS
  000f:1975  POP CX
  000f:1976  MOV AX,word ptr [BP + -0xa]
  000f:1979  LES BX,[BP + 0xc]
  000f:197c  MOV word ptr ES:[BX + 0x6],AX
  000f:1980  PUSH ES
  000f:1981  PUSH BX
  000f:1982  PUSH word ptr ES:[BX + 0x1]
  000f:1986  CALLF 0x01e2:0002
  000f:198b  MOV word ptr [BP + -0x8],BX
  000f:198e  MOV word ptr [BP + -0x6],ES
  000f:1991  MOV AX,0x0
  000f:1994  MOV DX,AX
  000f:1996  MOV word ptr [BP + -0x4],AX
  000f:1999  MOV word ptr [BP + -0x2],DX
  000f:199c  LES BX,[BP + 0x8]
  000f:199f  PUSH ES
  000f:19a0  PUSH BX
  000f:19a1  LES BX,[BP + -0x4]
  000f:19a4  PUSH ES
  000f:19a5  PUSH BX
  000f:19a6  MOV AL,0xff
  000f:19a8  PUSH AX
  000f:19a9  PUSH AX
  000f:19aa  CALLF 0x0130:0002
  000f:19af  MOV word ptr [BP + -0x4],BX
  000f:19b2  MOV word ptr [BP + -0x2],ES
  000f:19b5  MOV AX,ES
  000f:19b7  OR AX,BX
  000f:19b9  JNZ 0x000f:19be
  000f:19bb  JMP 0x000f:1a3e
  000f:19be  LES BX,[BP + -0x4]
  000f:19c1  MOV AL,byte ptr ES:[BX + 0x3]
  000f:19c5  CMP AL,0x7
  000f:19c7  JZ 0x000f:19d1
  000f:19c9  CMP AL,0x2
  000f:19cb  JZ 0x000f:19d1
  000f:19cd  CMP AL,0x3
  000f:19cf  JNZ 0x000f:19f9
  000f:19d1  LES BX,[BP + -0x4]
  000f:19d4  MOV AX,word ptr ES:[BX + 0x14]
  000f:19d8  MUL word ptr ES:[BX + 0x12]
  000f:19dc  SHL AX,0x1
  000f:19de  PUSH ES
  000f:19df  LES SI,[BP + 0x4]
  000f:19e2  MOV CL,byte ptr ES:[SI + 0x4]
  000f:19e6  MOV CH,0x0
  000f:19e8  MOV SI,AX
  000f:19ea  POP ES
  000f:19eb  CMP CX,word ptr ES:[BX + SI + 0x16]
  000f:19ef  JZ 0x000f:199c
  000f:19f1  MOV CX,word ptr ES:[BX + 0x1]
  000f:19f5  MOV SI,BX
  000f:19f7  JMP 0x000f:1a17
  000f:19f9  LES BX,[BP + -0x4]
  000f:19fc  CMP byte ptr ES:[BX + 0x3],0x8
  000f:1a01  JNZ 0x000f:1a10
  000f:1a03  MOV AL,byte ptr ES:[BX + 0x4]
  000f:1a07  LES BX,[BP + 0x4]
  000f:1a0a  CMP AL,byte ptr ES:[BX + 0x4]
  000f:1a0e  JZ 0x000f:199c
  000f:1a10  LES SI,[BP + -0x4]
  000f:1a13  MOV CX,word ptr ES:[SI + 0x1]
  000f:1a17  PUSH ES
  000f:1a18  LES DI,[BP + -0x8]
  000f:1a1b  PUSH DS
  000f:1a1c  MOV DS,word ptr [BP + -0xe]
  000f:1a1f  CLD
  000f:1a20  MOVSB.REP ES:DI,SI
  000f:1a22  POP DS
  000f:1a23  POP CX
  000f:1a24  LES BX,[BP + -0x8]
  000f:1a27  PUSH ES
  000f:1a28  PUSH BX
  000f:1a29  LES BX,[BP + -0x4]
  000f:1a2c  PUSH word ptr ES:[BX + 0x1]
  000f:1a30  CALLF 0x01e2:0002
  000f:1a35  MOV word ptr [BP + -0x8],BX
  000f:1a38  MOV word ptr [BP + -0x6],ES
  000f:1a3b  JMP 0x000f:199c
  000f:1a3e  MOV SP,BP
  000f:1a40  POP BP
  000f:1a41  RET 0xc

FUN_000f_1a44:
  000f:1a44  PUSH BP
  000f:1a45  MOV BP,SP
  000f:1a47  SUB SP,0x24
  000f:1a4a  LES BX,[BP + 0x4]
  000f:1a4d  CMP byte ptr ES:[BX + 0x17],0x0
  000f:1a52  JNZ 0x000f:1a5b
  000f:1a54  CMP byte ptr ES:[BX + 0x14],0x0
  000f:1a59  JZ 0x000f:1a6f
  000f:1a5b  LES BX,[BP + 0x4]
  000f:1a5e  MOV AX,word ptr ES:[BX + 0x6]
  000f:1a62  OR AX,word ptr ES:[BX + 0x4]
  000f:1a66  JZ 0x000f:1a6f
  000f:1a68  CMP byte ptr ES:[BX + 0x16],0x0
  000f:1a6d  JNZ 0x000f:1a75
  000f:1a6f  MOV AX,0xfedb
  000f:1a72  JMP 0x000f:1d8e
  000f:1a75  LES BX,[BP + 0x8]
  000f:1a78  PUSH ES
  000f:1a79  PUSH BX
  000f:1a7a  LES BX,[BP + 0x4]
  000f:1a7d  LES BX,ES:[BX + 0x4]
  000f:1a81  PUSH ES
  000f:1a82  PUSH BX
  000f:1a83  CALL 0x000f:00a3
  000f:1a86  LES BX,[BP + 0x8]
  000f:1a89  PUSH ES
  000f:1a8a  PUSH BX
  000f:1a8b  LES BX,[BP + 0x4]
  000f:1a8e  PUSH ES
  000f:1a8f  PUSH BX
  000f:1a90  CALL 0x000f:052d
  000f:1a93  MOV AX,0x0
  000f:1a96  MOV DX,AX
  000f:1a98  MOV word ptr [BP + -0x4],AX
  000f:1a9b  MOV word ptr [BP + -0x2],DX
  000f:1a9e  MOV word ptr [BP + -0x14],0x0
  000f:1aa3  LES BX,[BP + 0x8]
  000f:1aa6  LEA CX,[BX + 0x9c]
  000f:1aaa  MOV word ptr [BP + -0x18],CX
  000f:1aad  MOV word ptr [BP + -0x16],ES
  000f:1ab0  LES BX,[BP + 0x8]
  000f:1ab3  PUSH ES
  000f:1ab4  PUSH BX
  000f:1ab5  PUSH DX
  000f:1ab6  PUSH AX
  000f:1ab7  PUSH DX
  000f:1ab8  PUSH AX
  000f:1ab9  PUSH DX
  000f:1aba  PUSH AX
  000f:1abb  PUSH DX
  000f:1abc  PUSH AX
  000f:1abd  LEA AX,[BP + -0x14]
  000f:1ac0  PUSH SS
  000f:1ac1  PUSH AX
  000f:1ac2  CALLF 0x01a6:0002
  000f:1ac7  MOV word ptr [BP + -0xa],AX
  000f:1aca  MOV word ptr [BP + -0x14],0x0
  000f:1acf  LES BX,[BP + 0x8]
  000f:1ad2  LES AX,ES:[BX + 0x2]
  000f:1ad6  MOV word ptr [BP + -0xe],AX
  000f:1ad9  MOV word ptr [BP + -0xc],ES
  000f:1adc  LES BX,[BP + 0x8]
  000f:1adf  PUSH ES
  000f:1ae0  PUSH BX
  000f:1ae1  LES BX,[BP + 0x4]
  000f:1ae4  LES BX,ES:[BX + 0x4]
  000f:1ae8  PUSH ES
  000f:1ae9  PUSH BX
  000f:1aea  LES BX,[BP + 0x4]
  000f:1aed  LES BX,ES:[BX]
  000f:1af0  PUSH ES
  000f:1af1  PUSH BX
  000f:1af2  MOV AX,0x0
  000f:1af5  MOV DX,AX
  000f:1af7  PUSH DX
  000f:1af8  PUSH AX
  000f:1af9  MOV AL,0xff
  000f:1afb  PUSH AX
  000f:1afc  CALLF 0x0027:138c
  000f:1b01  MOV word ptr [BP + -0xa],AX
  000f:1b04  CMP AX,-0x1
  000f:1b07  JG 0x000f:1b0c
  000f:1b09  JMP 0x000f:1c91
  000f:1b0c  LES BX,[BP + 0x4]
  000f:1b0f  CMP byte ptr ES:[BX + 0x14],0xff
  000f:1b14  JZ 0x000f:1b19
  000f:1b16  JMP 0x000f:1bad
  000f:1b19  LES BX,ES:[BX + 0x4]
  000f:1b1d  PUSH ES
  000f:1b1e  PUSH BX
  000f:1b1f  LES BX,[BP + 0x4]
  000f:1b22  LES BX,ES:[BX + 0x8]
  000f:1b26  PUSH ES
  000f:1b27  PUSH BX
  000f:1b28  CALL 0x000f:18b9
  000f:1b2b  MOV word ptr [BP + -0x12],AX
  000f:1b2e  LES BX,[BP + 0x4]
  000f:1b31  LES BX,ES:[BX + 0x4]
  000f:1b35  MOV word ptr [BP + -0x20],BX
  000f:1b38  MOV word ptr [BP + -0x1e],ES
  000f:1b3b  LES BX,[BP + 0x8]
  000f:1b3e  PUSH ES
  000f:1b3f  PUSH BX
  000f:1b40  PUSH AX
  000f:1b41  LEA AX,[BP + -0x8]
  000f:1b44  PUSH SS
  000f:1b45  PUSH AX
  000f:1b46  LEA AX,[BP + -0x4]
  000f:1b49  PUSH SS
  000f:1b4a  PUSH AX
  000f:1b4b  LES BX,[BP + -0x20]
  000f:1b4e  PUSH word ptr ES:[BX + 0x3]
  000f:1b52  CALLF 0x015e:06cf
  000f:1b57  MOV word ptr [BP + -0xa],AX
  000f:1b5a  CMP AX,-0x1
  000f:1b5d  JG 0x000f:1b62
  000f:1b5f  JMP 0x000f:1c22
  000f:1b62  LES BX,[BP + -0x4]
  000f:1b65  PUSH ES
  000f:1b66  PUSH BX
  000f:1b67  LES BX,[BP + 0x4]
  000f:1b6a  LES BX,ES:[BX + 0x4]
  000f:1b6e  PUSH ES
  000f:1b6f  PUSH BX
  000f:1b70  LES BX,[BP + 0x4]
  000f:1b73  LES BX,ES:[BX + 0x8]
  000f:1b77  PUSH ES
  000f:1b78  PUSH BX
  000f:1b79  CALL 0x000f:1951
  000f:1b7c  LES BX,[BP + 0x8]
  000f:1b7f  PUSH ES
  000f:1b80  PUSH BX
  000f:1b81  LES BX,[BP + -0x4]
  000f:1b84  PUSH ES
  000f:1b85  PUSH BX
  000f:1b86  CALL 0x000f:17e6
  000f:1b89  LES BX,[BP + 0x8]
  000f:1b8c  PUSH ES
  000f:1b8d  PUSH BX
  000f:1b8e  LES AX,[BP + -0x4]
  000f:1b91  PUSH ES
  000f:1b92  PUSH AX
  000f:1b93  MOV BX,AX
  000f:1b95  LEA AX,[BX + 0x8]
  000f:1b98  PUSH ES
  000f:1b99  PUSH AX
  000f:1b9a  CALLF 0x016e:0002
  000f:1b9f  MOV word ptr [BP + -0xa],AX
  000f:1ba2  CMP AX,-0x1
  000f:1ba5  JLE 0x000f:1baa
  000f:1ba7  JMP 0x000f:1c44
  000f:1baa  JMP 0x000f:1c91
  000f:1bad  LES BX,[BP + 0x8]
  000f:1bb0  PUSH ES
  000f:1bb1  PUSH BX
  000f:1bb2  LES BX,[BP + 0x4]
  000f:1bb5  PUSH ES
  000f:1bb6  PUSH BX
  000f:1bb7  MOV AL,0x0
  000f:1bb9  PUSH AX
  000f:1bba  CALL 0x000f:0fbc
  000f:1bbd  MOV word ptr [BP + -0xa],AX
  000f:1bc0  CMP AX,-0x1
  000f:1bc3  JLE 0x000f:1baa
  000f:1bc5  LES BX,[BP + 0x4]
  000f:1bc8  LES AX,ES:[BX + 0xc]
  000f:1bcc  MOV word ptr [BP + -0x1c],AX
  000f:1bcf  MOV word ptr [BP + -0x1a],ES
  000f:1bd2  PUSH ES
  000f:1bd3  PUSH AX
  000f:1bd4  MOV AX,0x0
  000f:1bd7  PUSH AX
  000f:1bd8  CALLF 0x0192:0002
  000f:1bdd  LES BX,[BP + -0x1c]
  000f:1be0  MOV word ptr ES:[BX + 0x7],AX
  000f:1be4  LES BX,[BP + 0x8]
  000f:1be7  PUSH ES
  000f:1be8  PUSH BX
  000f:1be9  LES BX,[BP + 0x4]
  000f:1bec  LES BX,ES:[BX]
  000f:1bef  PUSH ES
  000f:1bf0  PUSH BX
  000f:1bf1  LES BX,[BP + 0x4]
  000f:1bf4  LES BX,ES:[BX + 0x4]
  000f:1bf8  PUSH ES
  000f:1bf9  PUSH BX
  000f:1bfa  LES BX,[BP + 0x4]
  000f:1bfd  LES BX,ES:[BX + 0x8]
  000f:1c01  PUSH ES
  000f:1c02  PUSH BX
  000f:1c03  LES BX,[BP + 0x4]
  000f:1c06  LES BX,ES:[BX + 0xc]
  000f:1c0a  PUSH ES
  000f:1c0b  PUSH BX
  000f:1c0c  LEA AX,[BP + -0x8]
  000f:1c0f  PUSH SS
  000f:1c10  PUSH AX
  000f:1c11  CALLF 0x0166:000f
  000f:1c16  MOV word ptr [BP + -0x4],BX
  000f:1c19  MOV word ptr [BP + -0x2],ES
  000f:1c1c  MOV AX,ES
  000f:1c1e  OR AX,BX
  000f:1c20  JNZ 0x000f:1c44
  000f:1c22  LES BX,[BP + 0x8]
  000f:1c25  PUSH ES
  000f:1c26  PUSH BX
  000f:1c27  LES BX,[BP + -0x8]
  000f:1c2a  PUSH ES
  000f:1c2b  PUSH BX
  000f:1c2c  LES BX,[BP + -0x4]
  000f:1c2f  PUSH ES
  000f:1c30  PUSH BX
  000f:1c31  CALLF 0x01aa:0002
  000f:1c36  LES BX,[BP + -0x18]
  000f:1c39  MOV word ptr ES:[BX + 0x8],0x0
  000f:1c3f  MOV AX,0xfe9c
  000f:1c42  JMP 0x000f:1cb1
  000f:1c44  LES BX,[BP + 0x8]
  000f:1c47  PUSH ES
  000f:1c48  PUSH BX
  000f:1c49  LES BX,[BP + -0x4]
  000f:1c4c  PUSH ES
  000f:1c4d  PUSH BX
  000f:1c4e  MOV AL,0x3
  000f:1c50  PUSH AX
  000f:1c51  CALLF 0x0027:0e00
  000f:1c56  MOV word ptr [BP + -0xa],AX
  000f:1c59  CMP AX,-0x1
  000f:1c5c  JLE 0x000f:1c91
  000f:1c5e  LES BX,[BP + -0xe]
  000f:1c61  MOV AL,byte ptr ES:[BX + 0x3]
  000f:1c65  MOV byte ptr [BP + -0x23],AL
  000f:1c68  MOV byte ptr ES:[BX + 0x3],0x1
  000f:1c6d  LES BX,[BP + 0x8]
  000f:1c70  PUSH ES
  000f:1c71  PUSH BX
  000f:1c72  LES BX,[BP + -0x4]
  000f:1c75  PUSH ES
  000f:1c76  PUSH BX
  000f:1c77  MOV AL,0x4
  000f:1c79  PUSH AX
  000f:1c7a  CALLF 0x0027:0e00
  000f:1c7f  MOV word ptr [BP + -0xa],AX
  000f:1c82  MOV CL,byte ptr [BP + -0x23]
  000f:1c85  LES BX,[BP + -0xe]
  000f:1c88  MOV byte ptr ES:[BX + 0x3],CL
  000f:1c8c  CMP AX,-0x1
  000f:1c8f  JG 0x000f:1cb4
  000f:1c91  LES BX,[BP + 0x8]
  000f:1c94  PUSH ES
  000f:1c95  PUSH BX
  000f:1c96  LES BX,[BP + -0x8]
  000f:1c99  PUSH ES
  000f:1c9a  PUSH BX
  000f:1c9b  LES BX,[BP + -0x4]
  000f:1c9e  PUSH ES
  000f:1c9f  PUSH BX
  000f:1ca0  CALLF 0x01aa:0002
  000f:1ca5  LES BX,[BP + -0x18]
  000f:1ca8  MOV word ptr ES:[BX + 0x8],0x0
  000f:1cae  MOV AX,word ptr [BP + -0xa]
  000f:1cb1  JMP 0x000f:1d8e
  000f:1cb4  LES BX,[BP + -0x18]
  000f:1cb7  MOV AX,word ptr ES:[BX + 0x8]
  000f:1cbb  MOV word ptr [BP + -0x10],AX
  000f:1cbe  LES BX,[BP + 0x8]
  000f:1cc1  PUSH ES
  000f:1cc2  PUSH BX
  000f:1cc3  LES BX,[BP + -0x4]
  000f:1cc6  PUSH ES
  000f:1cc7  PUSH BX
  000f:1cc8  LES BX,[BP + 0x4]
  000f:1ccb  LES BX,ES:[BX + 0x4]
  000f:1ccf  PUSH ES
  000f:1cd0  PUSH BX
  000f:1cd1  LES BX,[BP + -0x8]
  000f:1cd4  PUSH ES
  000f:1cd5  PUSH BX
  000f:1cd6  LES BX,[BP + 0x4]
  000f:1cd9  LES BX,ES:[BX]
  000f:1cdc  PUSH ES
  000f:1cdd  PUSH BX
  000f:1cde  LEA AX,[BP + -0x14]
  000f:1ce1  PUSH SS
  000f:1ce2  PUSH AX
  000f:1ce3  CALLF 0x01a6:0002
  000f:1ce8  MOV word ptr [BP + -0xa],AX
  000f:1ceb  CMP word ptr [BP + -0x10],0x0
  000f:1cef  JNZ 0x000f:1cfc
  000f:1cf1  LES BX,[BP + -0x18]
  000f:1cf4  MOV word ptr ES:[BX + 0x8],0x1
  000f:1cfa  JMP 0x000f:1d06
  000f:1cfc  MOV AX,word ptr [BP + -0x10]
  000f:1cff  LES BX,[BP + -0x18]
  000f:1d02  MOV word ptr ES:[BX + 0x8],AX
  000f:1d06  MOV AX,word ptr [BP + -0xa]
  000f:1d09  CMP AX,-0x1
  000f:1d0c  JLE 0x000f:1cb1
  000f:1d0e  LES BX,[BP + 0x8]
  000f:1d11  PUSH ES
  000f:1d12  PUSH BX
  000f:1d13  CALLF 0x010e:0002
  000f:1d18  MOV word ptr [BP + -0x22],AX
  000f:1d1b  CMP AX,-0x1
  000f:1d1e  JG 0x000f:1d2b
  000f:1d20  LES BX,[BP + 0x8]
  000f:1d23  PUSH ES
  000f:1d24  PUSH BX
  000f:1d25  PUSH AX
  000f:1d26  CALLF 0x0182:0002
  000f:1d2b  LES BX,[BP + 0x4]
  000f:1d2e  LES AX,ES:[BX + 0x4]
  000f:1d32  MOV DI,ES
  000f:1d34  OR DI,AX
  000f:1d36  JZ 0x000f:1d64
  000f:1d38  PUSH ES
  000f:1d39  PUSH AX
  000f:1d3a  CALLF 0x0170:0002
  000f:1d3f  LES BX,[BP + 0x4]
  000f:1d42  LES BX,ES:[BX + 0x4]
  000f:1d46  PUSH ES
  000f:1d47  PUSH BX
  000f:1d48  CALLF 0x0174:0002
  000f:1d4d  LES BX,[BP + 0x8]
  000f:1d50  PUSH ES
  000f:1d51  PUSH BX
  000f:1d52  LES BX,[BP + 0x4]
  000f:1d55  LES BX,ES:[BX + 0x4]
  000f:1d59  PUSH ES
  000f:1d5a  PUSH BX
  000f:1d5b  MOV AX,0x0
  000f:1d5e  PUSH AX
  000f:1d5f  CALLF 0x0112:0002
  000f:1d64  LES BX,[BP + -0x4]
  000f:1d67  PUSH ES
  000f:1d68  PUSH BX
  000f:1d69  CALLF 0x0170:0002
  000f:1d6e  LES BX,[BP + -0x4]
  000f:1d71  PUSH ES
  000f:1d72  PUSH BX
  000f:1d73  CALLF 0x0174:0002
  000f:1d78  LES BX,[BP + 0x8]
  000f:1d7b  PUSH ES
  000f:1d7c  PUSH BX
  000f:1d7d  LES BX,[BP + -0x4]
  000f:1d80  PUSH ES
  000f:1d81  PUSH BX
  000f:1d82  MOV AX,0xfffe
  000f:1d85  PUSH AX
  000f:1d86  CALLF 0x0112:0002
  000f:1d8b  MOV AX,0x2
  000f:1d8e  MOV SP,BP
  000f:1d90  POP BP
  000f:1d91  RET 0x8

FUN_000f_1d94:
  000f:1d94  PUSH BP
  000f:1d95  MOV BP,SP
  000f:1d97  PUSH CX
  000f:1d98  LES BX,[BP + 0x8]
  000f:1d9b  PUSH ES
  000f:1d9c  PUSH BX
  000f:1d9d  CALLF 0x010e:0002
  000f:1da2  MOV word ptr [BP + -0x2],AX
  000f:1da5  LES BX,[BP + 0x4]
  000f:1da8  LES AX,ES:[BX + 0x4]
  000f:1dac  MOV DI,ES
  000f:1dae  OR DI,AX
  000f:1db0  JZ 0x000f:1dde
  000f:1db2  PUSH ES
  000f:1db3  PUSH AX
  000f:1db4  CALLF 0x0170:0002
  000f:1db9  LES BX,[BP + 0x4]
  000f:1dbc  LES BX,ES:[BX + 0x4]
  000f:1dc0  PUSH ES
  000f:1dc1  PUSH BX
  000f:1dc2  CALLF 0x0174:0002
  000f:1dc7  LES BX,[BP + 0x8]
  000f:1dca  PUSH ES
  000f:1dcb  PUSH BX
  000f:1dcc  LES BX,[BP + 0x4]
  000f:1dcf  LES BX,ES:[BX + 0x4]
  000f:1dd3  PUSH ES
  000f:1dd4  PUSH BX
  000f:1dd5  MOV AX,0xfffe
  000f:1dd8  PUSH AX
  000f:1dd9  CALLF 0x0112:0002
  000f:1dde  MOV AX,0x2
  000f:1de1  MOV SP,BP
  000f:1de3  POP BP
  000f:1de4  RET 0x8

DEBPIN_10_JAN_84_1de7:
  000f:1de7  PUSH DS
  000f:1de8  MOV DS,word ptr CS:[0x0]
  000f:1ded  PUSH BP
  000f:1dee  MOV BP,SP
  000f:1df0  SUB SP,0x28
  000f:1df3  LES BX,[BP + 0x8]
  000f:1df6  PUSH ES
  000f:1df7  PUSH BX
  000f:1df8  MOV AX,0x328
  000f:1dfb  PUSH DS
  000f:1dfc  PUSH AX
  000f:1dfd  MOV AL,0x57
  000f:1dff  PUSH AX
  000f:1e00  MOV AX,0xbc
  000f:1e03  PUSH DS
  000f:1e04  PUSH AX
  000f:1e05  CALLF 0x0019:0239
  000f:1e0a  MOV word ptr [BP + -0xe],AX
  000f:1e0d  CMP AX,-0x1
  000f:1e10  JLE 0x000f:1e4e
  000f:1e12  LES BX,[BP + 0x8]
  000f:1e15  PUSH ES
  000f:1e16  PUSH BX
  000f:1e17  MOV AX,0x337
  000f:1e1a  PUSH DS
  000f:1e1b  PUSH AX
  000f:1e1c  MOV AL,0x57
  000f:1e1e  PUSH AX
  000f:1e1f  MOV AX,0xba
  000f:1e22  PUSH DS
  000f:1e23  PUSH AX
  000f:1e24  CALLF 0x0019:0239
  000f:1e29  MOV word ptr [BP + -0xe],AX
  000f:1e2c  CMP AX,-0x1
  000f:1e2f  JLE 0x000f:1e4e
  000f:1e31  LES BX,[BP + 0x8]
  000f:1e34  PUSH ES
  000f:1e35  PUSH BX
  000f:1e36  MOV AX,0x346
  000f:1e39  PUSH DS
  000f:1e3a  PUSH AX
  000f:1e3b  MOV AL,0x57
  000f:1e3d  PUSH AX
  000f:1e3e  MOV AX,0xb8
  000f:1e41  PUSH DS
  000f:1e42  PUSH AX
  000f:1e43  CALLF 0x0019:0239
  000f:1e48  MOV word ptr [BP + -0xe],AX
  000f:1e4b  CMP AX,-0x1
  000f:1e4e  JG 0x000f:1e53
  000f:1e50  JMP 0x000f:1f86
  000f:1e53  MOV AX,0xbfff
  000f:1e56  AND word ptr [0xba],AX
  000f:1e5a  AND word ptr [0xb8],AX
  000f:1e5e  MOV AX,0x0
  000f:1e61  MOV DX,AX
  000f:1e63  MOV word ptr [BP + -0x27],AX
  000f:1e66  MOV word ptr [BP + -0x25],DX
  000f:1e69  MOV word ptr [BP + -0x23],AX
  000f:1e6c  MOV word ptr [BP + -0x21],DX
  000f:1e6f  MOV word ptr [BP + -0x1f],AX
  000f:1e72  MOV word ptr [BP + -0x1d],DX
  000f:1e75  MOV AX,0x22e
  000f:1e78  MOV word ptr [BP + -0x1b],AX
  000f:1e7b  MOV word ptr [BP + -0x19],DS
  000f:1e7e  MOV AL,0x0
  000f:1e80  MOV byte ptr [BP + -0x13],AL
  000f:1e83  MOV byte ptr [BP + -0x12],AL
  000f:1e86  MOV byte ptr [BP + -0x10],AL
  000f:1e89  MOV byte ptr [BP + -0x11],AL
  000f:1e8c  MOV byte ptr [BP + -0xf],AL
  000f:1e8f  LES BX,[BP + 0x8]
  000f:1e92  LES BX,ES:[BX + 0x2]
  000f:1e96  MOV word ptr [BP + -0x4],BX
  000f:1e99  MOV word ptr [BP + -0x2],ES
  000f:1e9c  LEA CX,[BX + 0x14]
  000f:1e9f  MOV word ptr [BP + -0xc],CX
  000f:1ea2  MOV word ptr [BP + -0xa],ES
  000f:1ea5  LES BX,[BP + -0x4]
  000f:1ea8  LEA BX,[BX + 0x1c]
  000f:1eab  MOV word ptr [BP + -0x8],BX
  000f:1eae  MOV word ptr [BP + -0x6],ES
  000f:1eb1  PUSH ES
  000f:1eb2  LES SI,[BP + -0xc]
  000f:1eb5  MOV CX,word ptr ES:[SI]
  000f:1eb8  POP ES
  000f:1eb9  MOV word ptr ES:[BX],CX
  000f:1ebc  PUSH ES
  000f:1ebd  LES SI,[BP + -0xc]
  000f:1ec0  MOV CX,word ptr ES:[SI + 0x2]
  000f:1ec4  POP ES
  000f:1ec5  MOV word ptr ES:[BX + 0x2],CX
  000f:1ec9  MOV DI,0xbe
  000f:1ecc  MOV CX,0x170
  000f:1ecf  PUSH DS
  000f:1ed0  POP ES
  000f:1ed1  CLD
  000f:1ed2  STOSB.REP ES:DI
  000f:1ed4  MOV AL,0x0
  000f:1ed6  MOV DI,0x0
  000f:1ed9  MOV CX,0xb8
  000f:1edc  PUSH DS
  000f:1edd  POP ES
  000f:1ede  CLD
  000f:1edf  STOSB.REP ES:DI
  000f:1ee1  MOV AL,0x0
  000f:1ee3  MOV DI,0x22e
  000f:1ee6  MOV CX,0x33
  000f:1ee9  PUSH DS
  000f:1eea  POP ES
  000f:1eeb  CLD
  000f:1eec  STOSB.REP ES:DI
  000f:1eee  LEA AX,[BP + -0x27]
  000f:1ef1  PUSH SS
  000f:1ef2  PUSH AX
  000f:1ef3  CALL 0x000f:14ca
  000f:1ef6  LES BX,[BP + 0x8]
  000f:1ef9  PUSH ES
  000f:1efa  PUSH BX
  000f:1efb  CALLF 0x004b:0a1c
  000f:1f00  MOV AH,0x0
  000f:1f02  SHL AX,0x1
  000f:1f04  MOV BX,AX
  000f:1f06  JMP word ptr CS:[BX + 0x1f0b]
  000f:1f23  LES BX,[BP + 0x8]
  000f:1f26  PUSH ES
  000f:1f27  PUSH BX
  000f:1f28  LEA AX,[BP + -0x27]
  000f:1f2b  PUSH SS
  000f:1f2c  PUSH AX
  000f:1f2d  CALL 0x000f:1336
  000f:1f30  JMP 0x000f:1f9a
  000f:1f32  LES BX,[BP + 0x8]
  000f:1f35  PUSH ES
  000f:1f36  PUSH BX
  000f:1f37  LEA AX,[BP + -0x27]
  000f:1f3a  PUSH SS
  000f:1f3b  PUSH AX
  000f:1f3c  CALL 0x000f:1505
  000f:1f3f  JMP 0x000f:1f9a
  000f:1f41  LES BX,[BP + 0x8]
  000f:1f44  PUSH ES
  000f:1f45  PUSH BX
  000f:1f46  LEA AX,[BP + -0x27]
  000f:1f49  PUSH SS
  000f:1f4a  PUSH AX
  000f:1f4b  CALL 0x000f:0ab1
  000f:1f4e  JMP 0x000f:1f9a
  000f:1f50  LES BX,[BP + 0x8]
  000f:1f53  PUSH ES
  000f:1f54  PUSH BX
  000f:1f55  LEA AX,[BP + -0x27]
  000f:1f58  PUSH SS
  000f:1f59  PUSH AX
  000f:1f5a  CALL 0x000f:080b
  000f:1f5d  JMP 0x000f:1f9a
  000f:1f5f  LES BX,[BP + 0x8]
  000f:1f62  PUSH ES
  000f:1f63  PUSH BX
  000f:1f64  LEA AX,[BP + -0x27]
  000f:1f67  PUSH SS
  000f:1f68  PUSH AX
  000f:1f69  CALL 0x000f:1a44
  000f:1f6c  MOV word ptr [BP + -0xe],AX
  000f:1f6f  CMP AX,0x2
  000f:1f72  JL 0x000f:1fa4
  000f:1f74  JMP 0x000f:1f86
  000f:1f76  LES BX,[BP + 0x8]
  000f:1f79  PUSH ES
  000f:1f7a  PUSH BX
  000f:1f7b  LEA AX,[BP + -0x27]
  000f:1f7e  PUSH SS
  000f:1f7f  PUSH AX
  000f:1f80  CALL 0x000f:1d94
  000f:1f83  MOV word ptr [BP + -0xe],AX
  000f:1f86  MOV SP,BP
  000f:1f88  POP BP
  000f:1f89  POP DS
  000f:1f8a  RETF 0x4
  000f:1f8d  LES BX,[BP + 0x8]
  000f:1f90  PUSH ES
  000f:1f91  PUSH BX
  000f:1f92  LEA AX,[BP + -0x27]
  000f:1f95  PUSH SS
  000f:1f96  PUSH AX
  000f:1f97  CALL 0x000f:12a8
  000f:1f9a  MOV word ptr [BP + -0xe],AX
  000f:1f9d  JMP 0x000f:1fa4
  000f:1f9f  MOV word ptr [BP + -0xe],0xfef9
  000f:1fa4  MOV AX,word ptr [BP + -0xe]
  000f:1fa7  CMP AX,-0x1
  000f:1faa  JG 0x000f:1fb7
  000f:1fac  LES BX,[BP + 0x8]
  000f:1faf  PUSH ES
  000f:1fb0  PUSH BX
  000f:1fb1  PUSH AX
  000f:1fb2  CALLF 0x0182:0002
  000f:1fb7  JMP 0x000f:1ef6
