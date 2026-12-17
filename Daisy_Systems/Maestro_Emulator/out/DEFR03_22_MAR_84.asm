
FUN_015c_0002:
  015c:0002  PUSH BP
  015c:0003  MOV BP,SP
  015c:0005  LES BX,[BP + 0x4]
  015c:0008  MOV CL,byte ptr ES:[BX + 0x3]
  015c:000c  DEC CL
  015c:000e  MOV AX,word ptr [BP + 0xc]
  015c:0011  SHR AX,CL
  015c:0013  MOV CX,0x1
  015c:0016  AND AX,CX
  015c:0018  CMP AX,CX
  015c:001a  JZ 0x015c:0060
  015c:001c  LES BX,[BP + 0x4]
  015c:001f  CMP byte ptr ES:[BX + 0x3],0x3
  015c:0024  JNZ 0x015c:0064
  015c:0026  CMP byte ptr ES:[BX + 0x4],0x2
  015c:002b  JZ 0x015c:0060
  015c:002d  MOV AX,word ptr ES:[BX + 0x14]
  015c:0031  MUL word ptr ES:[BX + 0x12]
  015c:0035  SHL AX,0x1
  015c:0037  MOV SI,AX
  015c:0039  CMP word ptr ES:[BX + SI + 0x16],-0x1
  015c:003e  JNZ 0x015c:0060
  015c:0040  LES BX,[BP + 0x8]
  015c:0043  MOV AL,byte ptr ES:[BX + 0x5]
  015c:0047  CMP AL,0x3
  015c:0049  JZ 0x015c:004f
  015c:004b  CMP AL,0x4
  015c:004d  JNZ 0x015c:0064
  015c:004f  TEST word ptr [BP + 0xc],0x4000
  015c:0054  JZ 0x015c:0064
  015c:0056  LES BX,[BP + 0x4]
  015c:0059  CMP byte ptr ES:[BX + 0x4],0x0
  015c:005e  JNZ 0x015c:0064
  015c:0060  MOV AL,0xff
  015c:0062  JMP 0x015c:0066
  015c:0064  MOV AL,0x0
  015c:0066  POP BP
  015c:0067  RET 0xa

FUN_015c_006a:
  015c:006a  PUSH BP
  015c:006b  MOV BP,SP
  015c:006d  SUB SP,0xc
  015c:0070  LES BX,[BP + 0x4]
  015c:0073  MOV word ptr ES:[BX],0x0
  015c:0078  LES BX,[BP + 0xe]
  015c:007b  PUSH ES
  015c:007c  PUSH BX
  015c:007d  MOV AX,0x0
  015c:0080  MOV DX,AX
  015c:0082  PUSH DX
  015c:0083  PUSH AX
  015c:0084  MOV AL,0xff
  015c:0086  PUSH AX
  015c:0087  PUSH AX
  015c:0088  CALLF 0x0130:0002
  015c:008d  MOV word ptr [BP + -0x4],BX
  015c:0090  MOV word ptr [BP + -0x2],ES
  015c:0093  LES BX,[BP + 0x8]
  015c:0096  MOV word ptr ES:[BX],0x0
  015c:009b  LES AX,[BP + -0x4]
  015c:009e  MOV DI,ES
  015c:00a0  OR DI,AX
  015c:00a2  JZ 0x015c:00f2
  015c:00a4  PUSH word ptr [BP + 0xc]
  015c:00a7  LES BX,[BP + 0xe]
  015c:00aa  PUSH ES
  015c:00ab  PUSH BX
  015c:00ac  LES BX,[BP + -0x4]
  015c:00af  PUSH ES
  015c:00b0  PUSH BX
  015c:00b1  CALL 0x015c:0002
  015c:00b4  CMP AL,0xff
  015c:00b6  JNZ 0x015c:00c7
  015c:00b8  LES BX,[BP + -0x4]
  015c:00bb  MOV AX,word ptr ES:[BX + 0x1]
  015c:00bf  LES BX,[BP + 0x4]
  015c:00c2  ADD word ptr ES:[BX],AX
  015c:00c5  JMP 0x015c:00d7
  015c:00c7  LES BX,[BP + -0x4]
  015c:00ca  CMP byte ptr ES:[BX + 0x3],0x3
  015c:00cf  JNZ 0x015c:00d7
  015c:00d1  LES BX,[BP + 0x8]
  015c:00d4  INC word ptr ES:[BX]
  015c:00d7  LES BX,[BP + 0xe]
  015c:00da  PUSH ES
  015c:00db  PUSH BX
  015c:00dc  LES BX,[BP + -0x4]
  015c:00df  PUSH ES
  015c:00e0  PUSH BX
  015c:00e1  MOV AL,0xff
  015c:00e3  PUSH AX
  015c:00e4  PUSH AX
  015c:00e5  CALLF 0x0130:0002
  015c:00ea  MOV word ptr [BP + -0x4],BX
  015c:00ed  MOV word ptr [BP + -0x2],ES
  015c:00f0  JMP 0x015c:009b
  015c:00f2  MOV AX,0x2
  015c:00f5  MOV SP,BP
  015c:00f7  POP BP
  015c:00f8  RET 0x12

FUN_015c_00fb:
  015c:00fb  PUSH BP
  015c:00fc  MOV BP,SP
  015c:00fe  LES BX,[BP + 0xa]
  015c:0101  CMP byte ptr ES:[BX + 0x3],0x3
  015c:0106  JZ 0x015c:010e
  015c:0108  MOV AX,0xfe9c
  015c:010b  JMP 0x015c:0216
  015c:010e  LES BX,[BP + 0xa]
  015c:0111  MOV AL,byte ptr ES:[BX]
  015c:0114  LES SI,[BP + 0x6]
  015c:0117  MOV byte ptr ES:[SI],AL
  015c:011a  MOV word ptr ES:[SI + 0x7],0x0
  015c:0120  LES BX,[BP + 0xa]
  015c:0123  CMP byte ptr ES:[BX + 0x3],0x1
  015c:0128  JZ 0x015c:0135
  015c:012a  MOV AX,word ptr ES:[BX + 0x7]
  015c:012e  LES BX,[BP + 0x6]
  015c:0131  MOV word ptr ES:[BX + 0x7],AX
  015c:0135  LES BX,[BP + 0xa]
  015c:0138  MOV AL,byte ptr ES:[BX + 0x3]
  015c:013c  LES SI,[BP + 0x6]
  015c:013f  MOV byte ptr ES:[SI + 0x3],AL
  015c:0143  PUSH ES
  015c:0144  LES BX,[BP + 0xa]
  015c:0147  MOV AL,byte ptr ES:[BX + 0x11]
  015c:014b  POP ES
  015c:014c  MOV byte ptr ES:[SI + 0x11],AL
  015c:0150  PUSH ES
  015c:0151  LES BX,[BP + 0xa]
  015c:0154  MOV AX,word ptr ES:[BX + 0xa]
  015c:0158  POP ES
  015c:0159  MOV word ptr ES:[SI + 0xa],AX
  015c:015d  PUSH ES
  015c:015e  LES BX,[BP + 0xa]
  015c:0161  MOV AX,word ptr ES:[BX + 0xc]
  015c:0165  POP ES
  015c:0166  MOV word ptr ES:[SI + 0xc],AX
  015c:016a  MOV AL,byte ptr [BP + 0x4]
  015c:016d  MOV byte ptr ES:[SI + 0x4],AL
  015c:0171  PUSH ES
  015c:0172  LES BX,[BP + 0xa]
  015c:0175  MOV CX,word ptr ES:[BX + 0x5]
  015c:0179  POP ES
  015c:017a  MOV word ptr ES:[SI + 0x5],CX
  015c:017e  OR AL,AL
  015c:0180  JNZ 0x015c:0188
  015c:0182  MOV word ptr ES:[SI + 0x5],0x20
  015c:0188  LES BX,[BP + 0x6]
  015c:018b  CMP byte ptr ES:[BX + 0x4],0x1
  015c:0190  JNZ 0x015c:0198
  015c:0192  MOV word ptr ES:[BX + 0x5],0x0
  015c:0198  PUSH word ptr [BP + 0xe]
  015c:019b  CALLF 0x019a:0002
  015c:01a0  LES BX,[BP + 0x6]
  015c:01a3  MOV word ptr ES:[BX + 0x1],AX
  015c:01a7  SUB AX,0xe
  015c:01aa  MOV word ptr ES:[BX + 0xf],AX
  015c:01ae  LES BX,[BP + 0xa]
  015c:01b1  MOV AX,word ptr ES:[BX + 0x12]
  015c:01b5  MUL word ptr ES:[BX + 0x14]
  015c:01b9  SHL AX,0x1
  015c:01bb  MOV SI,word ptr [BP + 0xe]
  015c:01be  SHL SI,0x1
  015c:01c0  MOV DI,AX
  015c:01c2  MOV AX,word ptr ES:[BX + DI + 0x16]
  015c:01c6  LES BX,[BP + 0x6]
  015c:01c9  MOV word ptr ES:[BX + SI + 0x16],AX
  015c:01cd  MOV AX,0x1
  015c:01d0  MOV word ptr ES:[BX + 0x12],AX
  015c:01d4  MOV word ptr ES:[BX + 0x14],AX
  015c:01d8  CMP byte ptr ES:[BX + 0x11],AL
  015c:01dc  JNZ 0x015c:01e7
  015c:01de  MOV AX,word ptr [BP + 0xe]
  015c:01e1  MOV word ptr ES:[BX + 0x12],AX
  015c:01e5  JMP 0x015c:01f1
  015c:01e7  MOV AX,word ptr [BP + 0xe]
  015c:01ea  LES BX,[BP + 0x6]
  015c:01ed  MOV word ptr ES:[BX + 0x14],AX
  015c:01f1  MOV AL,0x0
  015c:01f3  LES BX,[BP + 0x6]
  015c:01f6  MOV byte ptr ES:[BX + 0x9],AL
  015c:01fa  MOV byte ptr ES:[BX + 0xe],AL
  015c:01fe  LES BX,[BP + 0x10]
  015c:0201  PUSH ES
  015c:0202  PUSH BX
  015c:0203  LES BX,[BP + 0x6]
  015c:0206  LEA AX,[BX + 0x16]
  015c:0209  PUSH ES
  015c:020a  PUSH AX
  015c:020b  PUSH word ptr [BP + 0xe]
  015c:020e  CALLF 0x0194:0002
  015c:0213  MOV AX,0x2
  015c:0216  POP BP
  015c:0217  RET 0x10

FUN_015c_021a:
  015c:021a  PUSH BP
  015c:021b  MOV BP,SP
  015c:021d  SUB SP,0xe
  015c:0220  MOV AX,0x0
  015c:0223  MOV DX,AX
  015c:0225  MOV word ptr [BP + -0x4],AX
  015c:0228  MOV word ptr [BP + -0x2],DX
  015c:022b  LES BX,[BP + 0x4]
  015c:022e  MOV word ptr ES:[BX],AX
  015c:0231  MOV word ptr ES:[BX + 0x2],DX
  015c:0235  LES BX,[BP + 0x8]
  015c:0238  MOV CX,word ptr ES:[BX + 0x6]
  015c:023c  SUB CX,word ptr ES:[BX + 0x1]
  015c:0240  PUSH CX
  015c:0241  PUSH ES
  015c:0242  PUSH BX
  015c:0243  CALLF 0x0164:0002
  015c:0248  POP CX
  015c:0249  SUB CX,AX
  015c:024b  MOV word ptr [BP + -0x6],CX
  015c:024e  LES BX,[BP + 0xc]
  015c:0251  PUSH ES
  015c:0252  PUSH BX
  015c:0253  PUSH CX
  015c:0254  LEA AX,[BP + -0x4]
  015c:0257  PUSH SS
  015c:0258  PUSH AX
  015c:0259  LES BX,[BP + 0x4]
  015c:025c  PUSH ES
  015c:025d  PUSH BX
  015c:025e  LES BX,[BP + 0x8]
  015c:0261  PUSH word ptr ES:[BX + 0x3]
  015c:0265  CALLF 0x015e:06cf
  015c:026a  MOV word ptr [BP + -0xe],AX
  015c:026d  CMP AX,-0x1
  015c:0270  JLE 0x015c:02aa
  015c:0272  LES BX,[BP + 0x4]
  015c:0275  LES BX,ES:[BX]
  015c:0278  MOV word ptr [BP + -0xc],BX
  015c:027b  MOV word ptr [BP + -0xa],ES
  015c:027e  MOV AX,word ptr ES:[BX + 0x6]
  015c:0282  MOV word ptr [BP + -0x8],AX
  015c:0285  PUSH ES
  015c:0286  LES SI,[BP + 0x8]
  015c:0289  MOV CX,word ptr [BP + -0x6]
  015c:028c  ADD CX,word ptr ES:[SI + 0x1]
  015c:0290  MOV DI,BX
  015c:0292  PUSH DS
  015c:0293  PUSH ES
  015c:0294  MOV ES,word ptr [BP + -0x10]
  015c:0297  POP DS
  015c:0298  CLD
  015c:0299  MOVSB.REP ES:DI,SI
  015c:029b  POP DS
  015c:029c  POP CX
  015c:029d  MOV AX,word ptr [BP + -0x8]
  015c:02a0  LES BX,[BP + -0xc]
  015c:02a3  MOV word ptr ES:[BX + 0x6],AX
  015c:02a7  MOV AX,word ptr [BP + -0xe]
  015c:02aa  MOV SP,BP
  015c:02ac  POP BP
  015c:02ad  RET 0xc

DEFR03_22_MAR_84_02b0:
  015c:02b0  PUSH DS
  015c:02b1  MOV DS,word ptr CS:[0x0]
  015c:02b6  PUSH BP
  015c:02b7  MOV BP,SP
  015c:02b9  SUB SP,0x18
  015c:02bc  MOV word ptr [BP + -0x2],0x0
  015c:02c1  CMP word ptr [BP + 0x8],0xff
  015c:02c6  JNZ 0x015c:02dc
  015c:02c8  LES BX,[BP + 0x12]
  015c:02cb  PUSH ES
  015c:02cc  PUSH BX
  015c:02cd  LES BX,[BP + 0xe]
  015c:02d0  PUSH ES
  015c:02d1  PUSH BX
  015c:02d2  LES BX,[BP + 0xa]
  015c:02d5  PUSH ES
  015c:02d6  PUSH BX
  015c:02d7  CALL 0x015c:021a
  015c:02da  JMP 0x015c:0334
  015c:02dc  TEST word ptr [BP + 0x8],0x8000
  015c:02e1  JZ 0x015c:0306
  015c:02e3  LES BX,[BP + 0x12]
  015c:02e6  PUSH ES
  015c:02e7  PUSH BX
  015c:02e8  LES BX,[BP + 0xe]
  015c:02eb  PUSH word ptr ES:[BX + 0x5]
  015c:02ef  LEA AX,[BP + -0x18]
  015c:02f2  PUSH SS
  015c:02f3  PUSH AX
  015c:02f4  LEA AX,[BP + -0x2]
  015c:02f7  PUSH SS
  015c:02f8  PUSH AX
  015c:02f9  CALLF 0x0168:0002
  015c:02fe  MOV word ptr [BP + -0x4],AX
  015c:0301  CMP AX,-0x1
  015c:0304  JLE 0x015c:0334
  015c:0306  LES BX,[BP + 0x12]
  015c:0309  PUSH ES
  015c:030a  PUSH BX
  015c:030b  LES BX,[BP + 0xe]
  015c:030e  PUSH ES
  015c:030f  PUSH BX
  015c:0310  LES BX,[BP + 0xa]
  015c:0313  PUSH ES
  015c:0314  PUSH BX
  015c:0315  PUSH word ptr [BP + 0x8]
  015c:0318  LEA AX,[BP + -0x18]
  015c:031b  PUSH SS
  015c:031c  PUSH AX
  015c:031d  PUSH word ptr [BP + -0x2]
  015c:0320  MOV AX,0x1
  015c:0323  PUSH AX
  015c:0324  CALLF 0x015c:033b
  015c:0329  MOV word ptr [BP + -0x4],AX
  015c:032c  CMP AX,-0x1
  015c:032f  JLE 0x015c:0334
  015c:0331  MOV AX,0x2
  015c:0334  MOV SP,BP
  015c:0336  POP BP
  015c:0337  POP DS
  015c:0338  RETF 0xe

DEFR03_22_MAR_84_033b:
  015c:033b  PUSH DS
  015c:033c  MOV DS,word ptr CS:[0x0]
  015c:0341  PUSH BP
  015c:0342  MOV BP,SP
  015c:0344  SUB SP,0x1c
  015c:0347  MOV AX,0x0
  015c:034a  MOV DX,AX
  015c:034c  MOV word ptr [BP + -0x10],AX
  015c:034f  MOV word ptr [BP + -0xe],DX
  015c:0352  MOV word ptr [BP + -0x4],AX
  015c:0355  MOV word ptr [BP + -0x2],DX
  015c:0358  LES BX,[BP + 0x1a]
  015c:035b  PUSH ES
  015c:035c  PUSH BX
  015c:035d  LES BX,[BP + 0x16]
  015c:0360  PUSH ES
  015c:0361  PUSH BX
  015c:0362  PUSH word ptr [BP + 0x10]
  015c:0365  LEA AX,[BP + -0x18]
  015c:0368  PUSH SS
  015c:0369  PUSH AX
  015c:036a  LEA AX,[BP + -0x12]
  015c:036d  PUSH SS
  015c:036e  PUSH AX
  015c:036f  CALL 0x015c:006a
  015c:0372  MOV word ptr [BP + -0x1a],AX
  015c:0375  CMP AX,-0x1
  015c:0378  JLE 0x015c:03bf
  015c:037a  CMP word ptr [BP + -0x18],0x0
  015c:037e  JZ 0x015c:0391
  015c:0380  PUSH word ptr [BP + 0xa]
  015c:0383  CALLF 0x019a:0002
  015c:0388  MOV word ptr [BP + -0x14],AX
  015c:038b  MUL word ptr [BP + -0x18]
  015c:038e  ADD word ptr [BP + -0x12],AX
  015c:0391  LES BX,[BP + 0x16]
  015c:0394  MOV AX,word ptr ES:[BX + 0x3]
  015c:0398  MOV word ptr [BP + -0x16],AX
  015c:039b  TEST word ptr [BP + 0x10],0x8000
  015c:03a0  JZ 0x015c:03b6
  015c:03a2  LES BX,[BP + 0x1a]
  015c:03a5  PUSH ES
  015c:03a6  PUSH BX
  015c:03a7  LES BX,[BP + 0x16]
  015c:03aa  PUSH word ptr ES:[BX + 0x5]
  015c:03ae  CALLF 0x0162:0002
  015c:03b3  MOV word ptr [BP + -0x16],AX
  015c:03b6  CMP word ptr [BP + -0x16],0x0
  015c:03ba  JNZ 0x015c:03c2
  015c:03bc  MOV AX,0xfebc
  015c:03bf  JMP 0x015c:0514
  015c:03c2  LES BX,[BP + 0x1a]
  015c:03c5  PUSH ES
  015c:03c6  PUSH BX
  015c:03c7  PUSH word ptr [BP + -0x12]
  015c:03ca  LEA AX,[BP + -0x10]
  015c:03cd  PUSH SS
  015c:03ce  PUSH AX
  015c:03cf  LEA AX,[BP + -0x4]
  015c:03d2  PUSH SS
  015c:03d3  PUSH AX
  015c:03d4  PUSH word ptr [BP + -0x16]
  015c:03d7  CALLF 0x015e:06cf
  015c:03dc  MOV word ptr [BP + -0x1a],AX
  015c:03df  CMP AX,-0x1
  015c:03e2  JLE 0x015c:03bf
  015c:03e4  LES BX,[BP + 0x16]
  015c:03e7  MOV AL,byte ptr ES:[BX + 0x5]
  015c:03eb  LES SI,[BP + -0x4]
  015c:03ee  MOV byte ptr ES:[SI + 0x5],AL
  015c:03f2  PUSH ES
  015c:03f3  LES BX,[BP + 0x16]
  015c:03f6  MOV AX,word ptr ES:[BX + 0x8]
  015c:03fa  POP ES
  015c:03fb  MOV word ptr ES:[SI + 0x8],AX
  015c:03ff  PUSH ES
  015c:0400  LES BX,[BP + 0x16]
  015c:0403  MOV AX,word ptr ES:[BX + 0xa]
  015c:0407  POP ES
  015c:0408  MOV word ptr ES:[SI + 0xa],AX
  015c:040c  PUSH ES
  015c:040d  LES BX,[BP + 0x16]
  015c:0410  MOV AX,word ptr ES:[BX + 0xc]
  015c:0414  POP ES
  015c:0415  MOV word ptr ES:[SI + 0xc],AX
  015c:0419  PUSH ES
  015c:041a  LES BX,[BP + 0x16]
  015c:041d  MOV AX,word ptr ES:[BX + 0xe]
  015c:0421  POP ES
  015c:0422  MOV word ptr ES:[SI + 0xe],AX
  015c:0426  MOV word ptr ES:[SI + 0x10],0x0
  015c:042c  MOV AX,word ptr [BP + 0x16]
  015c:042f  LES BX,[BP + 0x16]
  015c:0432  ADD AX,word ptr ES:[BX + 0x1]
  015c:0436  MOV CX,word ptr [BP + 0x18]
  015c:0439  MOV word ptr [BP + -0x8],AX
  015c:043c  MOV word ptr [BP + -0x6],CX
  015c:043f  MOV AX,word ptr [BP + -0x4]
  015c:0442  LES BX,[BP + -0x4]
  015c:0445  ADD AX,word ptr ES:[BX + 0x1]
  015c:0449  MOV CX,word ptr [BP + -0x2]
  015c:044c  MOV word ptr [BP + -0xc],AX
  015c:044f  MOV word ptr [BP + -0xa],CX
  015c:0452  LES AX,[BP + -0x8]
  015c:0455  MOV DI,ES
  015c:0457  OR DI,AX
  015c:0459  JNZ 0x015c:045e
  015c:045b  JMP 0x015c:04ea
  015c:045e  PUSH word ptr [BP + 0x10]
  015c:0461  LES BX,[BP + 0x16]
  015c:0464  PUSH ES
  015c:0465  PUSH BX
  015c:0466  LES BX,[BP + -0x8]
  015c:0469  PUSH ES
  015c:046a  PUSH BX
  015c:046b  CALL 0x015c:0002
  015c:046e  CMP AL,0xff
  015c:0470  JNZ 0x015c:0488
  015c:0472  LES SI,[BP + -0x8]
  015c:0475  MOV CX,word ptr ES:[SI + 0x1]
  015c:0479  PUSH ES
  015c:047a  LES DI,[BP + -0xc]
  015c:047d  PUSH DS
  015c:047e  MOV DS,word ptr [BP + -0x1e]
  015c:0481  CLD
  015c:0482  MOVSB.REP ES:DI,SI
  015c:0484  POP DS
  015c:0485  POP CX
  015c:0486  JMP 0x015c:04bb
  015c:0488  LES BX,[BP + -0x8]
  015c:048b  CMP byte ptr ES:[BX + 0x3],0x3
  015c:0490  JNZ 0x015c:04ce
  015c:0492  CMP word ptr [BP + -0x18],0x0
  015c:0496  JZ 0x015c:04ce
  015c:0498  DEC word ptr [BP + -0x18]
  015c:049b  LES BX,[BP + 0xc]
  015c:049e  PUSH ES
  015c:049f  PUSH BX
  015c:04a0  PUSH word ptr [BP + 0xa]
  015c:04a3  LES BX,[BP + -0x8]
  015c:04a6  PUSH ES
  015c:04a7  PUSH BX
  015c:04a8  LES BX,[BP + -0xc]
  015c:04ab  PUSH ES
  015c:04ac  PUSH BX
  015c:04ad  PUSH word ptr [BP + 0x8]
  015c:04b0  CALL 0x015c:00fb
  015c:04b3  MOV word ptr [BP + -0x1a],AX
  015c:04b6  CMP AX,-0x1
  015c:04b9  JLE 0x015c:0514
  015c:04bb  MOV AX,word ptr [BP + -0xc]
  015c:04be  LES BX,[BP + -0xc]
  015c:04c1  ADD AX,word ptr ES:[BX + 0x1]
  015c:04c5  MOV CX,word ptr [BP + -0xa]
  015c:04c8  MOV word ptr [BP + -0xc],AX
  015c:04cb  MOV word ptr [BP + -0xa],CX
  015c:04ce  LES BX,[BP + 0x16]
  015c:04d1  PUSH ES
  015c:04d2  PUSH BX
  015c:04d3  LES BX,[BP + -0x8]
  015c:04d6  PUSH ES
  015c:04d7  PUSH BX
  015c:04d8  MOV AL,0xff
  015c:04da  PUSH AX
  015c:04db  PUSH AX
  015c:04dc  CALLF 0x0130:0002
  015c:04e1  MOV word ptr [BP + -0x8],BX
  015c:04e4  MOV word ptr [BP + -0x6],ES
  015c:04e7  JMP 0x015c:0452
  015c:04ea  LES AX,[BP + -0x4]
  015c:04ed  PUSH ES
  015c:04ee  LES BX,[BP + 0x12]
  015c:04f1  MOV word ptr ES:[BX],AX
  015c:04f4  POP DX
  015c:04f5  MOV word ptr ES:[BX + 0x2],DX
  015c:04f9  MOV BX,AX
  015c:04fb  MOV AX,word ptr [BP + -0x4]
  015c:04fe  MOV DX,ES
  015c:0500  ADD AX,word ptr ES:[BX + 0x6]
  015c:0504  MOV CX,word ptr [BP + -0x2]
  015c:0507  CMP AX,word ptr [BP + -0xc]
  015c:050a  JNC 0x015c:0511
  015c:050c  MOV AX,0xfe5f
  015c:050f  JMP 0x015c:0514
  015c:0511  MOV AX,0x2
  015c:0514  MOV SP,BP
  015c:0516  POP BP
  015c:0517  POP DS
  015c:0518  RETF 0x16
