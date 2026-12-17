
FUN_00e2_0002:
  00e2:0002  PUSH BP
  00e2:0003  MOV BP,SP
  00e2:0005  LES BX,[BP + 0x8]
  00e2:0008  LES AX,ES:[BX + 0x28]
  00e2:000c  MOV [0x4],AX
  00e2:000f  MOV word ptr [0x6],ES
  00e2:0013  LES BX,[BP + 0x4]
  00e2:0016  LES BX,ES:[BX]
  00e2:0019  PUSH ES
  00e2:001a  PUSH BX
  00e2:001b  LES BX,[BP + 0x4]
  00e2:001e  PUSH word ptr ES:[BX + 0x8]
  00e2:0022  LES BX,ES:[BX + 0x4]
  00e2:0026  PUSH ES
  00e2:0027  PUSH BX
  00e2:0028  CALLF 0x01f5:0012
  00e2:002d  MOV [0x8],AX
  00e2:0030  CMP AX,-0x1
  00e2:0033  JG 0x00e2:003a
  00e2:0035  MOV AX,0xfdeb
  00e2:0038  JMP 0x00e2:0088
  00e2:003a  LES BX,[BP + 0x4]
  00e2:003d  LES BX,ES:[BX + 0x4]
  00e2:0041  MOV word ptr [0x0],BX
  00e2:0045  MOV word ptr [0x2],ES
  00e2:0049  CMP byte ptr ES:[BX],0x1
  00e2:004d  JNZ 0x00e2:005a
  00e2:004f  LES BX,[0x4]
  00e2:0053  MOV byte ptr ES:[BX + 0xe],0xff
  00e2:0058  JMP 0x00e2:0085
  00e2:005a  LES BX,[0x0]
  00e2:005e  CMP byte ptr ES:[BX],0x0
  00e2:0062  JNZ 0x00e2:006f
  00e2:0064  LES BX,[0x4]
  00e2:0068  MOV byte ptr ES:[BX + 0xe],0x0
  00e2:006d  JMP 0x00e2:0085
  00e2:006f  LES BX,[BP + 0x8]
  00e2:0072  PUSH ES
  00e2:0073  PUSH BX
  00e2:0074  LES BX,[0x4]
  00e2:0078  LEA AX,[BX + 0xe]
  00e2:007b  PUSH ES
  00e2:007c  PUSH AX
  00e2:007d  CALLF 0x00e4:1016
  00e2:0082  MOV [0x8],AX
  00e2:0085  MOV AX,0x2
  00e2:0088  POP BP
  00e2:0089  RET 0x8

FUN_00e2_008c:
  00e2:008c  PUSH BP
  00e2:008d  MOV BP,SP
  00e2:008f  LES BX,[BP + 0x10]
  00e2:0092  LES BX,ES:[BX]
  00e2:0095  PUSH ES
  00e2:0096  PUSH BX
  00e2:0097  PUSH word ptr [BP + 0xe]
  00e2:009a  LES BX,[BP + 0x10]
  00e2:009d  PUSH word ptr ES:[BX + 0xf]
  00e2:00a1  PUSH word ptr [BP + 0xc]
  00e2:00a4  LES BX,[BP + 0x8]
  00e2:00a7  PUSH ES
  00e2:00a8  PUSH BX
  00e2:00a9  LES BX,[BP + 0x4]
  00e2:00ac  PUSH ES
  00e2:00ad  PUSH BX
  00e2:00ae  CALLF 0x01f5:001b
  00e2:00b3  MOV [0xa],AX
  00e2:00b6  CMP AX,-0x1
  00e2:00b9  JG 0x00e2:00c0
  00e2:00bb  MOV AX,0xfde8
  00e2:00be  JMP 0x00e2:00c3
  00e2:00c0  MOV AX,0x2
  00e2:00c3  POP BP
  00e2:00c4  RET 0x10

FUN_00e2_00c7:
  00e2:00c7  PUSH BP
  00e2:00c8  MOV BP,SP
  00e2:00ca  LES BX,[BP + 0x10]
  00e2:00cd  LES BX,ES:[BX]
  00e2:00d0  PUSH ES
  00e2:00d1  PUSH BX
  00e2:00d2  PUSH word ptr [BP + 0xe]
  00e2:00d5  LES BX,[BP + 0x10]
  00e2:00d8  PUSH word ptr ES:[BX + 0x18]
  00e2:00dc  PUSH word ptr [BP + 0xc]
  00e2:00df  LES BX,[BP + 0x8]
  00e2:00e2  PUSH ES
  00e2:00e3  PUSH BX
  00e2:00e4  LES BX,[BP + 0x4]
  00e2:00e7  PUSH ES
  00e2:00e8  PUSH BX
  00e2:00e9  CALLF 0x01f5:002d
  00e2:00ee  MOV [0xc],AX
  00e2:00f1  CMP AX,-0x1
  00e2:00f4  JG 0x00e2:00fb
  00e2:00f6  MOV AX,0xfde8
  00e2:00f9  JMP 0x00e2:00fe
  00e2:00fb  MOV AX,0x2
  00e2:00fe  POP BP
  00e2:00ff  RET 0x10

FUN_00e2_0102:
  00e2:0102  PUSH BP
  00e2:0103  MOV BP,SP
  00e2:0105  LES BX,[BP + 0x6]
  00e2:0108  LES BX,ES:[BX]
  00e2:010b  PUSH ES
  00e2:010c  PUSH BX
  00e2:010d  PUSH word ptr [BP + 0x4]
  00e2:0110  LES BX,[BP + 0x6]
  00e2:0113  PUSH word ptr ES:[BX + 0xf]
  00e2:0117  MOV AL,0x0
  00e2:0119  PUSH AX
  00e2:011a  MOV AX,0x0
  00e2:011d  MOV DX,AX
  00e2:011f  PUSH DX
  00e2:0120  PUSH AX
  00e2:0121  PUSH DX
  00e2:0122  PUSH AX
  00e2:0123  CALLF 0x01f5:001b
  00e2:0128  MOV [0xe],AX
  00e2:012b  CMP AX,-0x1
  00e2:012e  JG 0x00e2:0135
  00e2:0130  MOV AX,0xfde8
  00e2:0133  JMP 0x00e2:0138
  00e2:0135  MOV AX,0x2
  00e2:0138  POP BP
  00e2:0139  RET 0x6

FUN_00e2_013c:
  00e2:013c  PUSH BP
  00e2:013d  MOV BP,SP
  00e2:013f  MOV word ptr [0x10],0x14
  00e2:0145  MOV AL,byte ptr [BP + 0xc]
  00e2:0148  CMP AL,0x5
  00e2:014a  JA 0x00e2:0150
  00e2:014c  OR AL,AL
  00e2:014e  JNZ 0x00e2:0155
  00e2:0150  MOV AX,0xfdea
  00e2:0153  JMP 0x00e2:01b1
  00e2:0155  MOV byte ptr [0xb0],0x1
  00e2:015a  MOV AL,byte ptr [BP + 0xc]
  00e2:015d  CMP AL,byte ptr [0xb0]
  00e2:0161  JZ 0x00e2:017b
  00e2:0163  LES BX,[BP + 0xe]
  00e2:0166  MOV SI,word ptr [0x10]
  00e2:016a  MOV AL,byte ptr ES:[BX + SI]
  00e2:016d  MOV AH,0x0
  00e2:016f  ADD AX,SI
  00e2:0171  INC AX
  00e2:0172  MOV [0x10],AX
  00e2:0175  INC byte ptr [0xb0]
  00e2:0179  JMP 0x00e2:015a
  00e2:017b  CMP byte ptr [BP + 0xc],0x5
  00e2:017f  JZ 0x00e2:0199
  00e2:0181  LES BX,[BP + 0xe]
  00e2:0184  MOV SI,word ptr [0x10]
  00e2:0188  MOV AL,byte ptr ES:[BX + SI]
  00e2:018b  LES DI,[BP + 0x8]
  00e2:018e  MOV byte ptr ES:[DI],AL
  00e2:0191  LES BX,[BP + 0xe]
  00e2:0194  LEA AX,[BX + SI + 0x1]
  00e2:0197  JMP 0x00e2:01a2
  00e2:0199  LES BX,[BP + 0xe]
  00e2:019c  MOV SI,word ptr [0x10]
  00e2:01a0  LEA AX,[BX + SI]
  00e2:01a2  PUSH ES
  00e2:01a3  LES BX,[BP + 0x4]
  00e2:01a6  MOV word ptr ES:[BX],AX
  00e2:01a9  POP DX
  00e2:01aa  MOV word ptr ES:[BX + 0x2],DX
  00e2:01ae  MOV AX,0x2
  00e2:01b1  POP BP
  00e2:01b2  RET 0xe

MBAMUH_21_JUN_84_01b5:
  00e2:01b5  PUSH DS
  00e2:01b6  MOV DS,word ptr CS:[0x0]
  00e2:01bb  PUSH BP
  00e2:01bc  MOV BP,SP
  00e2:01be  MOV AX,0x0
  00e2:01c1  MOV DX,AX
  00e2:01c3  LES BX,[BP + 0x8]
  00e2:01c6  MOV word ptr ES:[BX],AX
  00e2:01c9  MOV word ptr ES:[BX + 0x2],DX
  00e2:01cd  LES BX,[BP + 0xc]
  00e2:01d0  MOV AX,0xffff
  00e2:01d3  CMP word ptr ES:[BX],AX
  00e2:01d6  JNZ 0x00e2:01e1
  00e2:01d8  CMP word ptr ES:[BX + 0x2],AX
  00e2:01dc  JNZ 0x00e2:01e1
  00e2:01de  JMP 0x00e2:0266
  00e2:01e1  LES BX,[BP + 0x10]
  00e2:01e4  MOV AX,word ptr ES:[BX + 0xe]
  00e2:01e8  LES BX,[BP + 0xc]
  00e2:01eb  CMP AX,word ptr ES:[BX]
  00e2:01ee  JBE 0x00e2:0232
  00e2:01f0  LES BX,[BP + 0x10]
  00e2:01f3  PUSH ES
  00e2:01f4  PUSH BX
  00e2:01f5  LES BX,[BP + 0xc]
  00e2:01f8  PUSH word ptr ES:[BX]
  00e2:01fb  CALLF 0x00e0:064a
  00e2:0200  MOV [0x18],AX
  00e2:0203  CMP AX,-0x1
  00e2:0206  JLE 0x00e2:0269
  00e2:0208  LES BX,[BP + 0x10]
  00e2:020b  LES BX,ES:[BX + 0x10]
  00e2:020f  MOV word ptr [0x14],BX
  00e2:0213  MOV word ptr [0x16],ES
  00e2:0217  LES SI,[BP + 0xc]
  00e2:021a  MOV AX,word ptr ES:[SI]
  00e2:021d  MOV CX,0x12
  00e2:0220  MUL CX
  00e2:0222  MOV CX,word ptr ES:[SI + 0x2]
  00e2:0226  MOV SI,AX
  00e2:0228  LES BX,[0x14]
  00e2:022c  CMP CX,word ptr ES:[BX + SI + 0x2]
  00e2:0230  JC 0x00e2:0237
  00e2:0232  MOV AX,0xfde6
  00e2:0235  JMP 0x00e2:0269
  00e2:0237  LES BX,[BP + 0xc]
  00e2:023a  MOV AX,word ptr ES:[BX]
  00e2:023d  MOV CX,0x12
  00e2:0240  MUL CX
  00e2:0242  MOV SI,AX
  00e2:0244  LES BX,[0x14]
  00e2:0248  LES BX,ES:[BX + SI + 0x8]
  00e2:024c  PUSH ES
  00e2:024d  PUSH BX
  00e2:024e  LES BX,[BP + 0xc]
  00e2:0251  PUSH word ptr ES:[BX + 0x2]
  00e2:0255  CALLF 0x01e2:0002
  00e2:025a  PUSH ES
  00e2:025b  LES SI,[BP + 0x8]
  00e2:025e  MOV word ptr ES:[SI],BX
  00e2:0261  POP DX
  00e2:0262  MOV word ptr ES:[SI + 0x2],DX
  00e2:0266  MOV AX,0x2
  00e2:0269  POP BP
  00e2:026a  POP DS
  00e2:026b  RETF 0xc

FUN_00e2_026e:
  00e2:026e  PUSH BP
  00e2:026f  MOV BP,SP
  00e2:0271  LES BX,[BP + 0xa]
  00e2:0274  LES BX,ES:[BX + 0x18]
  00e2:0278  MOV word ptr [0x1a],BX
  00e2:027c  MOV word ptr [0x1c],ES
  00e2:0280  LES AX,ES:[BX + 0x4]
  00e2:0284  MOV [0x1e],AX
  00e2:0287  MOV word ptr [0x20],ES
  00e2:028b  LES BX,[0x1a]
  00e2:028f  MOV AL,byte ptr ES:[BX + 0x9]
  00e2:0293  MOV AH,0x0
  00e2:0295  MOV [0x22],AX
  00e2:0298  OR AX,AX
  00e2:029a  JZ 0x00e2:02ba
  00e2:029c  LES CX,ES:[BX + 0xa]
  00e2:02a0  MOV DI,ES
  00e2:02a2  OR DI,CX
  00e2:02a4  JZ 0x00e2:02ba
  00e2:02a6  LES BX,[0x1e]
  00e2:02aa  MOV byte ptr ES:[BX + 0x2],AL
  00e2:02ae  PUSH ES
  00e2:02af  LES SI,[0x1a]
  00e2:02b3  LES AX,ES:[SI + 0xa]
  00e2:02b7  JMP 0x00e2:0476
  00e2:02ba  MOV word ptr [0x22],0x0
  00e2:02c0  CMP byte ptr [BP + 0x4],0x0
  00e2:02c4  JNZ 0x00e2:02cc
  00e2:02c6  MOV AX,0x2
  00e2:02c9  JMP 0x00e2:0488
  00e2:02cc  MOV byte ptr [0xb1],0x0
  00e2:02d1  MOV AL,byte ptr [BP + 0x4]
  00e2:02d4  DEC AL
  00e2:02d6  MOV CL,byte ptr [0xb1]
  00e2:02da  CMP AL,CL
  00e2:02dc  JC 0x00e2:0331
  00e2:02de  LES BX,[BP + 0xa]
  00e2:02e1  PUSH ES
  00e2:02e2  PUSH BX
  00e2:02e3  MOV CH,0x0
  00e2:02e5  SHL CX,0x1
  00e2:02e7  SHL CX,0x1
  00e2:02e9  MOV SI,CX
  00e2:02eb  LES BX,[BP + 0x6]
  00e2:02ee  LEA AX,[BX + SI]
  00e2:02f0  PUSH ES
  00e2:02f1  PUSH AX
  00e2:02f2  MOV AX,0x28
  00e2:02f5  PUSH DS
  00e2:02f6  PUSH AX
  00e2:02f7  CALLF 0x00e2:01b5
  00e2:02fc  MOV [0x30],AX
  00e2:02ff  CMP AX,-0x1
  00e2:0302  JLE 0x00e2:02c9
  00e2:0304  LES BX,[0x28]
  00e2:0308  PUSH ES
  00e2:0309  PUSH BX
  00e2:030a  MOV AL,0x2
  00e2:030c  PUSH AX
  00e2:030d  MOV AX,0xb2
  00e2:0310  PUSH DS
  00e2:0311  PUSH AX
  00e2:0312  MOV AX,0x2c
  00e2:0315  PUSH DS
  00e2:0316  PUSH AX
  00e2:0317  CALL 0x00e2:013c
  00e2:031a  MOV [0x30],AX
  00e2:031d  CMP AX,-0x1
  00e2:0320  JLE 0x00e2:02c9
  00e2:0322  MOV AL,[0xb2]
  00e2:0325  MOV AH,0x0
  00e2:0327  ADD word ptr [0x22],AX
  00e2:032b  INC byte ptr [0xb1]
  00e2:032f  JNZ 0x00e2:02d1
  00e2:0331  CMP word ptr [0x22],0x0
  00e2:0336  JNZ 0x00e2:037c
  00e2:0338  MOV AX,0x24
  00e2:033b  PUSH DS
  00e2:033c  PUSH AX
  00e2:033d  MOV AX,0x0
  00e2:0340  PUSH AX
  00e2:0341  MOV AX,0x1
  00e2:0344  PUSH AX
  00e2:0345  MOV AX,0x0
  00e2:0348  PUSH AX
  00e2:0349  CALLF 0x01fa:0087
  00e2:034e  MOV [0x30],AX
  00e2:0351  CMP AX,-0x1
  00e2:0354  JLE 0x00e2:03a6
  00e2:0356  LES BX,[0x24]
  00e2:035a  MOV byte ptr ES:[BX],0x0
  00e2:035e  LES SI,[0x1e]
  00e2:0362  MOV byte ptr ES:[SI + 0x2],0x1
  00e2:0367  PUSH ES
  00e2:0368  LES AX,[0x24]
  00e2:036c  PUSH ES
  00e2:036d  MOV ES,word ptr [BP + -0x2]
  00e2:0370  MOV word ptr ES:[SI + 0x3],AX
  00e2:0374  POP DX
  00e2:0375  MOV word ptr ES:[SI + 0x5],DX
  00e2:0379  JMP 0x00e2:0483
  00e2:037c  MOV AX,0xff
  00e2:037f  CMP word ptr [0x22],AX
  00e2:0383  JBE 0x00e2:0388
  00e2:0385  MOV [0x22],AX
  00e2:0388  MOV AX,0x24
  00e2:038b  PUSH DS
  00e2:038c  PUSH AX
  00e2:038d  MOV AX,[0x22]
  00e2:0390  MOV DX,0x0
  00e2:0393  PUSH DX
  00e2:0394  PUSH AX
  00e2:0395  MOV AX,0x0
  00e2:0398  PUSH AX
  00e2:0399  CALLF 0x01fa:0087
  00e2:039e  MOV [0x30],AX
  00e2:03a1  CMP AX,-0x1
  00e2:03a4  JG 0x00e2:03ab
  00e2:03a6  MOV AX,0xfde2
  00e2:03a9  JMP 0x00e2:0418
  00e2:03ab  MOV AL,0x0
  00e2:03ad  MOV [0xb3],AL
  00e2:03b0  MOV [0xb1],AL
  00e2:03b3  MOV AL,byte ptr [BP + 0x4]
  00e2:03b6  DEC AL
  00e2:03b8  MOV CL,byte ptr [0xb1]
  00e2:03bc  CMP AL,CL
  00e2:03be  JNC 0x00e2:03c3
  00e2:03c0  JMP 0x00e2:0466
  00e2:03c3  LES BX,[BP + 0xa]
  00e2:03c6  PUSH ES
  00e2:03c7  PUSH BX
  00e2:03c8  MOV CH,0x0
  00e2:03ca  SHL CX,0x1
  00e2:03cc  SHL CX,0x1
  00e2:03ce  MOV SI,CX
  00e2:03d0  LES BX,[BP + 0x6]
  00e2:03d3  LEA AX,[BX + SI]
  00e2:03d5  PUSH ES
  00e2:03d6  PUSH AX
  00e2:03d7  MOV AX,0x28
  00e2:03da  PUSH DS
  00e2:03db  PUSH AX
  00e2:03dc  CALLF 0x00e2:01b5
  00e2:03e1  MOV [0x30],AX
  00e2:03e4  CMP AX,-0x1
  00e2:03e7  JLE 0x00e2:0407
  00e2:03e9  LES BX,[0x28]
  00e2:03ed  PUSH ES
  00e2:03ee  PUSH BX
  00e2:03ef  MOV AL,0x2
  00e2:03f1  PUSH AX
  00e2:03f2  MOV AX,0xb2
  00e2:03f5  PUSH DS
  00e2:03f6  PUSH AX
  00e2:03f7  MOV AX,0x2c
  00e2:03fa  PUSH DS
  00e2:03fb  PUSH AX
  00e2:03fc  CALL 0x00e2:013c
  00e2:03ff  MOV [0x30],AX
  00e2:0402  CMP AX,-0x1
  00e2:0405  JG 0x00e2:041a
  00e2:0407  LES BX,[0x24]
  00e2:040b  PUSH ES
  00e2:040c  PUSH BX
  00e2:040d  CALLF 0x01fa:0090
  00e2:0412  MOV [0x32],AX
  00e2:0415  MOV AX,[0x30]
  00e2:0418  JMP 0x00e2:0488
  00e2:041a  MOV CX,word ptr [0x22]
  00e2:041e  MOV AL,[0xb3]
  00e2:0421  MOV AH,0x0
  00e2:0423  SUB CX,AX
  00e2:0425  MOV DL,byte ptr [0xb2]
  00e2:0429  MOV DH,0x0
  00e2:042b  CMP CX,DX
  00e2:042d  JNC 0x00e2:0433
  00e2:042f  MOV byte ptr [0xb2],CL
  00e2:0433  LES BX,[0x24]
  00e2:0437  MOV AL,[0xb3]
  00e2:043a  MOV AH,0x0
  00e2:043c  MOV SI,AX
  00e2:043e  LEA DI,[BX + SI]
  00e2:0440  PUSH ES
  00e2:0441  LES SI,[0x2c]
  00e2:0445  MOV CL,byte ptr [0xb2]
  00e2:0449  MOV CH,0x0
  00e2:044b  PUSH DS
  00e2:044c  PUSH ES
  00e2:044d  MOV ES,word ptr [BP + -0x2]
  00e2:0450  POP DS
  00e2:0451  CLD
  00e2:0452  MOVSB.REP ES:DI,SI
  00e2:0454  POP DS
  00e2:0455  POP CX
  00e2:0456  MOV AL,[0xb2]
  00e2:0459  ADD byte ptr [0xb3],AL
  00e2:045d  INC byte ptr [0xb1]
  00e2:0461  JZ 0x00e2:0466
  00e2:0463  JMP 0x00e2:03b3
  00e2:0466  MOV AL,[0x22]
  00e2:0469  LES BX,[0x1e]
  00e2:046d  MOV byte ptr ES:[BX + 0x2],AL
  00e2:0471  PUSH ES
  00e2:0472  LES AX,[0x24]
  00e2:0476  PUSH ES
  00e2:0477  MOV ES,word ptr [BP + -0x2]
  00e2:047a  MOV word ptr ES:[BX + 0x3],AX
  00e2:047e  POP DX
  00e2:047f  MOV word ptr ES:[BX + 0x5],DX
  00e2:0483  MOV AX,0x2
  00e2:0486  MOV SP,BP
  00e2:0488  POP BP
  00e2:0489  RET 0xa

FUN_00e2_048c:
  00e2:048c  PUSH BP
  00e2:048d  MOV BP,SP
  00e2:048f  MOV AX,word ptr [BP + 0x6]
  00e2:0492  OR AX,word ptr [BP + 0x4]
  00e2:0495  JZ 0x00e2:04e5
  00e2:0497  LES BX,[BP + 0x4]
  00e2:049a  LES AX,ES:[BX]
  00e2:049d  MOV [0x34],AX
  00e2:04a0  MOV word ptr [0x36],ES
  00e2:04a4  MOV DI,ES
  00e2:04a6  OR DI,AX
  00e2:04a8  JZ 0x00e2:04e5
  00e2:04aa  MOV word ptr [0x38],0x0
  00e2:04b0  LES BX,[BP + 0x4]
  00e2:04b3  MOV AX,word ptr ES:[BX + 0x8]
  00e2:04b7  CMP AX,word ptr [0x38]
  00e2:04bb  JBE 0x00e2:04e5
  00e2:04bd  MOV SI,word ptr ES:[BX + 0x4]
  00e2:04c1  LES BX,[0x34]
  00e2:04c5  MOV byte ptr ES:[BX + SI],0x0
  00e2:04c9  INC word ptr [0x38]
  00e2:04cd  PUSH ES
  00e2:04ce  PUSH BX
  00e2:04cf  LES BX,[BP + 0x4]
  00e2:04d2  PUSH word ptr ES:[BX + 0x6]
  00e2:04d6  CALLF 0x01e2:0002
  00e2:04db  MOV word ptr [0x34],BX
  00e2:04df  MOV word ptr [0x36],ES
  00e2:04e3  JMP 0x00e2:04b0
  00e2:04e5  MOV AX,0x2
  00e2:04e8  POP BP
  00e2:04e9  RET 0x4

FUN_00e2_04ec:
  00e2:04ec  PUSH BP
  00e2:04ed  MOV BP,SP
  00e2:04ef  MOV AL,0x0
  00e2:04f1  LES BX,[BP + 0x10]
  00e2:04f4  MOV byte ptr ES:[BX],AL
  00e2:04f7  MOV CX,0x0
  00e2:04fa  MOV DX,CX
  00e2:04fc  LES BX,[BP + 0xc]
  00e2:04ff  MOV word ptr ES:[BX],CX
  00e2:0502  MOV word ptr ES:[BX + 0x2],DX
  00e2:0506  LES BX,[BP + 0x8]
  00e2:0509  MOV word ptr ES:[BX],CX
  00e2:050c  MOV word ptr ES:[BX + 0x2],DX
  00e2:0510  LES BX,[BP + 0x4]
  00e2:0513  MOV byte ptr ES:[BX],AL
  00e2:0516  LES BX,[BP + 0x18]
  00e2:0519  PUSH ES
  00e2:051a  PUSH BX
  00e2:051b  LES BX,[BP + 0x14]
  00e2:051e  PUSH ES
  00e2:051f  PUSH BX
  00e2:0520  MOV AX,0x3a
  00e2:0523  PUSH DS
  00e2:0524  PUSH AX
  00e2:0525  CALLF 0x00e2:01b5
  00e2:052a  MOV [0x4a],AX
  00e2:052d  CMP AX,-0x1
  00e2:0530  JLE 0x00e2:0578
  00e2:0532  MOV AX,[0x3c]
  00e2:0535  OR AX,word ptr [0x3a]
  00e2:0539  JNZ 0x00e2:053e
  00e2:053b  JMP 0x00e2:06b0
  00e2:053e  LES BX,[0x3a]
  00e2:0542  PUSH ES
  00e2:0543  PUSH BX
  00e2:0544  MOV AL,0x1
  00e2:0546  PUSH AX
  00e2:0547  LES BX,[BP + 0x10]
  00e2:054a  PUSH ES
  00e2:054b  PUSH BX
  00e2:054c  LES BX,[BP + 0xc]
  00e2:054f  PUSH ES
  00e2:0550  PUSH BX
  00e2:0551  CALL 0x00e2:013c
  00e2:0554  MOV [0x4a],AX
  00e2:0557  CMP AX,-0x1
  00e2:055a  JLE 0x00e2:0578
  00e2:055c  LES BX,[0x3a]
  00e2:0560  PUSH ES
  00e2:0561  PUSH BX
  00e2:0562  MOV AL,0x4
  00e2:0564  PUSH AX
  00e2:0565  MOV AX,0xb4
  00e2:0568  PUSH DS
  00e2:0569  PUSH AX
  00e2:056a  MOV AX,0x3e
  00e2:056d  PUSH DS
  00e2:056e  PUSH AX
  00e2:056f  CALL 0x00e2:013c
  00e2:0572  MOV [0x4a],AX
  00e2:0575  CMP AX,-0x1
  00e2:0578  JG 0x00e2:057d
  00e2:057a  JMP 0x00e2:06b3
  00e2:057d  CMP byte ptr [0xb4],0x0
  00e2:0582  JNZ 0x00e2:0587
  00e2:0584  JMP 0x00e2:0654
  00e2:0587  MOV byte ptr [0xb5],0x0
  00e2:058c  MOV AX,0x0
  00e2:058f  MOV DX,AX
  00e2:0591  MOV [0x42],AX
  00e2:0594  MOV word ptr [0x44],DX
  00e2:0598  MOV AL,[0xb5]
  00e2:059b  CMP byte ptr [0xb4],AL
  00e2:059f  JA 0x00e2:05a4
  00e2:05a1  JMP 0x00e2:0654
  00e2:05a4  LES BX,[BP + 0x18]
  00e2:05a7  LES BX,ES:[BX + 0x20]
  00e2:05ab  PUSH ES
  00e2:05ac  PUSH BX
  00e2:05ad  MOV AH,0x0
  00e2:05af  MOV SI,AX
  00e2:05b1  LES BX,[0x3e]
  00e2:05b5  PUSH word ptr ES:[BX + SI]
  00e2:05b8  MOV AX,0x42
  00e2:05bb  PUSH DS
  00e2:05bc  PUSH AX
  00e2:05bd  MOV AX,0xb6
  00e2:05c0  PUSH DS
  00e2:05c1  PUSH AX
  00e2:05c2  CALLF 0x00e0:029e
  00e2:05c7  MOV [0x4a],AX
  00e2:05ca  MOV DI,word ptr [0x44]
  00e2:05ce  OR DI,word ptr [0x42]
  00e2:05d2  JZ 0x00e2:064d
  00e2:05d4  CMP AX,0x2
  00e2:05d7  JL 0x00e2:064d
  00e2:05d9  TEST byte ptr [0xb6],0x4
  00e2:05de  JZ 0x00e2:05e7
  00e2:05e0  LES BX,[BP + 0x4]
  00e2:05e3  MOV byte ptr ES:[BX],0xff
  00e2:05e7  LES AX,[0x42]
  00e2:05eb  PUSH ES
  00e2:05ec  LES BX,[BP + 0x8]
  00e2:05ef  MOV word ptr ES:[BX],AX
  00e2:05f2  POP DX
  00e2:05f3  MOV word ptr ES:[BX + 0x2],DX
  00e2:05f7  LES BX,[BP + 0x18]
  00e2:05fa  LES BX,ES:[BX + 0x24]
  00e2:05fe  PUSH ES
  00e2:05ff  PUSH BX
  00e2:0600  MOV AL,[0xb5]
  00e2:0603  MOV AH,0x0
  00e2:0605  MOV SI,AX
  00e2:0607  LES BX,[0x3e]
  00e2:060b  PUSH word ptr ES:[BX + SI]
  00e2:060e  MOV AX,0x46
  00e2:0611  PUSH DS
  00e2:0612  PUSH AX
  00e2:0613  MOV AX,0xb6
  00e2:0616  PUSH DS
  00e2:0617  PUSH AX
  00e2:0618  CALLF 0x00e0:029e
  00e2:061d  MOV [0x4a],AX
  00e2:0620  LES BX,[0x46]
  00e2:0624  MOV DI,ES
  00e2:0626  OR DI,BX
  00e2:0628  JZ 0x00e2:064b
  00e2:062a  CMP AX,0x2
  00e2:062d  JL 0x00e2:064b
  00e2:062f  MOV AL,byte ptr ES:[BX]
  00e2:0632  LES SI,[BP + 0x10]
  00e2:0635  MOV byte ptr ES:[SI],AL
  00e2:0638  LES BX,[0x46]
  00e2:063c  LEA AX,[BX + 0x1]
  00e2:063f  PUSH ES
  00e2:0640  LES BX,[BP + 0xc]
  00e2:0643  MOV word ptr ES:[BX],AX
  00e2:0646  POP DX
  00e2:0647  MOV word ptr ES:[BX + 0x2],DX
  00e2:064b  JMP 0x00e2:06b0
  00e2:064d  INC byte ptr [0xb5]
  00e2:0651  JMP 0x00e2:0598
  00e2:0654  LES BX,[0x3a]
  00e2:0658  PUSH ES
  00e2:0659  PUSH BX
  00e2:065a  MOV AL,0x5
  00e2:065c  PUSH AX
  00e2:065d  MOV AX,0xb6
  00e2:0660  PUSH DS
  00e2:0661  PUSH AX
  00e2:0662  MOV AX,0x42
  00e2:0665  PUSH DS
  00e2:0666  PUSH AX
  00e2:0667  CALL 0x00e2:013c
  00e2:066a  MOV [0x4a],AX
  00e2:066d  CMP AX,-0x1
  00e2:0670  JLE 0x00e2:06b3
  00e2:0672  MOV AX,[0x44]
  00e2:0675  OR AX,word ptr [0x42]
  00e2:0679  JZ 0x00e2:06b0
  00e2:067b  LES AX,[0x42]
  00e2:067f  PUSH ES
  00e2:0680  LES BX,[BP + 0x8]
  00e2:0683  MOV word ptr ES:[BX],AX
  00e2:0686  POP DX
  00e2:0687  MOV word ptr ES:[BX + 0x2],DX
  00e2:068b  MOV BX,AX
  00e2:068d  MOV DX,ES
  00e2:068f  MOV DI,word ptr ES:[BX + 0x2]
  00e2:0693  OR DI,word ptr ES:[BX]
  00e2:0696  JZ 0x00e2:06b0
  00e2:0698  PUSH ES
  00e2:0699  PUSH AX
  00e2:069a  MOV AX,0xe
  00e2:069d  PUSH AX
  00e2:069e  CALLF 0x01e2:0002
  00e2:06a3  PUSH ES
  00e2:06a4  LES SI,[0x42]
  00e2:06a8  MOV word ptr ES:[SI],BX
  00e2:06ab  POP DX
  00e2:06ac  MOV word ptr ES:[SI + 0x2],DX
  00e2:06b0  MOV AX,0x2
  00e2:06b3  POP BP
  00e2:06b4  RET 0x18

FUN_00e2_06b7:
  00e2:06b7  PUSH BP
  00e2:06b8  MOV BP,SP
  00e2:06ba  LES BX,[BP + 0xe]
  00e2:06bd  LES AX,ES:[BX + 0x2c]
  00e2:06c1  MOV [0x54],AX
  00e2:06c4  MOV word ptr [0x56],ES
  00e2:06c8  MOV byte ptr [0xb9],0x0
  00e2:06cd  MOV AL,[0xb9]
  00e2:06d0  CMP byte ptr [BP + 0x8],AL
  00e2:06d3  JNZ 0x00e2:06d8
  00e2:06d5  JMP 0x00e2:07a9
  00e2:06d8  ADD AL,byte ptr [BP + 0x6]
  00e2:06db  CMP AL,byte ptr [BP + 0x4]
  00e2:06de  JBE 0x00e2:06e3
  00e2:06e0  JMP 0x00e2:07f4
  00e2:06e3  LES BX,[BP + 0xe]
  00e2:06e6  PUSH ES
  00e2:06e7  PUSH BX
  00e2:06e8  MOV AL,[0xb9]
  00e2:06eb  MOV AH,0x0
  00e2:06ed  SHL AX,0x1
  00e2:06ef  SHL AX,0x1
  00e2:06f1  MOV SI,AX
  00e2:06f3  LES BX,[BP + 0xa]
  00e2:06f6  LEA AX,[BX + SI]
  00e2:06f8  PUSH ES
  00e2:06f9  PUSH AX
  00e2:06fa  MOV AX,0xb8
  00e2:06fd  PUSH DS
  00e2:06fe  PUSH AX
  00e2:06ff  MOV AX,0x4c
  00e2:0702  PUSH DS
  00e2:0703  PUSH AX
  00e2:0704  MOV AX,0x50
  00e2:0707  PUSH DS
  00e2:0708  PUSH AX
  00e2:0709  MOV AX,0xba
  00e2:070c  PUSH DS
  00e2:070d  PUSH AX
  00e2:070e  CALL 0x00e2:04ec
  00e2:0711  MOV [0x58],AX
  00e2:0714  LES CX,[0x50]
  00e2:0718  MOV DI,ES
  00e2:071a  OR DI,CX
  00e2:071c  JZ 0x00e2:0783
  00e2:071e  CMP AX,0x2
  00e2:0721  JL 0x00e2:0783
  00e2:0723  CMP byte ptr [0xba],0x0
  00e2:0728  JNZ 0x00e2:075d
  00e2:072a  PUSH ES
  00e2:072b  PUSH CX
  00e2:072c  CALL 0x00e2:048c
  00e2:072f  MOV [0x58],AX
  00e2:0732  CMP AX,-0x1
  00e2:0735  JLE 0x00e2:07a0
  00e2:0737  LES BX,[BP + 0xe]
  00e2:073a  LES BX,ES:[BX + 0x18]
  00e2:073e  PUSH ES
  00e2:073f  PUSH BX
  00e2:0740  MOV AL,byte ptr [BP + 0x6]
  00e2:0743  ADD AL,byte ptr [0xb9]
  00e2:0747  PUSH AX
  00e2:0748  PUSH word ptr [0xb8]
  00e2:074c  LES BX,[0x4c]
  00e2:0750  PUSH ES
  00e2:0751  PUSH BX
  00e2:0752  LES BX,[0x50]
  00e2:0756  PUSH ES
  00e2:0757  PUSH BX
  00e2:0758  CALL 0x00e2:008c
  00e2:075b  JMP 0x00e2:0797
  00e2:075d  LES BX,[BP + 0xe]
  00e2:0760  LES BX,ES:[BX + 0x18]
  00e2:0764  PUSH ES
  00e2:0765  PUSH BX
  00e2:0766  MOV AL,byte ptr [BP + 0x6]
  00e2:0769  ADD AL,byte ptr [0xb9]
  00e2:076d  PUSH AX
  00e2:076e  PUSH word ptr [0xb8]
  00e2:0772  LES BX,[0x4c]
  00e2:0776  PUSH ES
  00e2:0777  PUSH BX
  00e2:0778  LES BX,[0x50]
  00e2:077c  PUSH ES
  00e2:077d  PUSH BX
  00e2:077e  CALL 0x00e2:00c7
  00e2:0781  JMP 0x00e2:0797
  00e2:0783  LES BX,[BP + 0xe]
  00e2:0786  LES BX,ES:[BX + 0x18]
  00e2:078a  PUSH ES
  00e2:078b  PUSH BX
  00e2:078c  MOV AL,byte ptr [BP + 0x6]
  00e2:078f  ADD AL,byte ptr [0xb9]
  00e2:0793  PUSH AX
  00e2:0794  CALL 0x00e2:0102
  00e2:0797  MOV [0x58],AX
  00e2:079a  MOV AX,[0x58]
  00e2:079d  CMP AX,-0x1
  00e2:07a0  JLE 0x00e2:07f7
  00e2:07a2  INC byte ptr [0xb9]
  00e2:07a6  JMP 0x00e2:06cd
  00e2:07a9  MOV AL,byte ptr [BP + 0x8]
  00e2:07ac  ADD AL,byte ptr [BP + 0x6]
  00e2:07af  MOV [0xb9],AL
  00e2:07b2  MOV AL,[0xb9]
  00e2:07b5  CMP byte ptr [BP + 0x4],AL
  00e2:07b8  JBE 0x00e2:07d5
  00e2:07ba  LES BX,[BP + 0xe]
  00e2:07bd  LES BX,ES:[BX + 0x18]
  00e2:07c1  PUSH ES
  00e2:07c2  PUSH BX
  00e2:07c3  PUSH AX
  00e2:07c4  CALL 0x00e2:0102
  00e2:07c7  MOV [0x58],AX
  00e2:07ca  CMP AX,-0x1
  00e2:07cd  JLE 0x00e2:07f7
  00e2:07cf  INC byte ptr [0xb9]
  00e2:07d3  JMP 0x00e2:07b2
  00e2:07d5  LES BX,[0x54]
  00e2:07d9  CMP byte ptr ES:[BX + 0x4],0xff
  00e2:07de  JNZ 0x00e2:07f4
  00e2:07e0  LES BX,[BP + 0xe]
  00e2:07e3  PUSH ES
  00e2:07e4  PUSH BX
  00e2:07e5  MOV AL,0x0
  00e2:07e7  PUSH AX
  00e2:07e8  PUSH word ptr [BP + 0x6]
  00e2:07eb  MOV AH,0x0
  00e2:07ed  PUSH AX
  00e2:07ee  CALL 0x00e2:0b69
  00e2:07f1  MOV [0x58],AX
  00e2:07f4  MOV AX,0x2
  00e2:07f7  POP BP
  00e2:07f8  RET 0xe

MBAMUH_21_JUN_84_07fb:
  00e2:07fb  PUSH DS
  00e2:07fc  MOV DS,word ptr CS:[0x0]
  00e2:0801  PUSH BP
  00e2:0802  MOV BP,SP
  00e2:0804  LES BX,[BP + 0x16]
  00e2:0807  LES AX,ES:[BX + 0x2c]
  00e2:080b  MOV [0x66],AX
  00e2:080e  MOV word ptr [0x68],ES
  00e2:0812  LES BX,[BP + 0x16]
  00e2:0815  LES AX,ES:[BX + 0x28]
  00e2:0819  MOV [0x62],AX
  00e2:081c  MOV word ptr [0x64],ES
  00e2:0820  LES BX,[BP + 0x16]
  00e2:0823  LES BX,ES:[BX + 0x18]
  00e2:0827  MOV word ptr [0x5a],BX
  00e2:082b  MOV word ptr [0x5c],ES
  00e2:082f  LES BX,ES:[BX + 0x4]
  00e2:0833  MOV word ptr [0x5e],BX
  00e2:0837  MOV word ptr [0x60],ES
  00e2:083b  MOV AL,0xff
  00e2:083d  MOV byte ptr ES:[BX + 0x1],AL
  00e2:0841  LES SI,[0x66]
  00e2:0845  CMP byte ptr ES:[SI + 0x6],AL
  00e2:0849  JNZ 0x00e2:085c
  00e2:084b  LES AX,[BP + 0xe]
  00e2:084e  MOV DI,ES
  00e2:0850  OR DI,AX
  00e2:0852  JZ 0x00e2:085c
  00e2:0854  MOV BX,AX
  00e2:0856  MOV AL,byte ptr ES:[BX + 0x9]
  00e2:085a  JMP 0x00e2:0864
  00e2:085c  LES BX,[0x66]
  00e2:0860  MOV AL,byte ptr ES:[BX + 0x2]
  00e2:0864  LES BX,[0x5e]
  00e2:0868  MOV byte ptr ES:[BX],AL
  00e2:086b  MOV AX,word ptr [BP + 0x10]
  00e2:086e  OR AX,word ptr [BP + 0xe]
  00e2:0871  JZ 0x00e2:0881
  00e2:0873  CMP byte ptr [BP + 0xc],0x0
  00e2:0877  JZ 0x00e2:0881
  00e2:0879  MOV AX,word ptr [BP + 0xa]
  00e2:087c  OR AX,word ptr [BP + 0x8]
  00e2:087f  JNZ 0x00e2:08c5
  00e2:0881  LES BX,[0x66]
  00e2:0885  CMP byte ptr ES:[BX],0x0
  00e2:0889  JNZ 0x00e2:088e
  00e2:088b  JMP 0x00e2:0932
  00e2:088e  LES BX,[0x5e]
  00e2:0892  MOV AL,0x1
  00e2:0894  CMP byte ptr ES:[BX + 0x8],AL
  00e2:0898  JZ 0x00e2:08ae
  00e2:089a  MOV byte ptr ES:[BX + 0x8],AL
  00e2:089e  LES BX,[BP + 0x16]
  00e2:08a1  PUSH ES
  00e2:08a2  PUSH BX
  00e2:08a3  LES BX,[0x5a]
  00e2:08a7  PUSH ES
  00e2:08a8  PUSH BX
  00e2:08a9  CALL 0x00e2:0002
  00e2:08ac  JMP 0x00e2:08bd
  00e2:08ae  LES BX,[BP + 0x16]
  00e2:08b1  LES BX,ES:[BX + 0x18]
  00e2:08b5  PUSH ES
  00e2:08b6  PUSH BX
  00e2:08b7  MOV AL,0x1
  00e2:08b9  PUSH AX
  00e2:08ba  CALL 0x00e2:0102
  00e2:08bd  MOV [0x6a],AX
  00e2:08c0  MOV AX,[0x6a]
  00e2:08c3  JMP 0x00e2:0924
  00e2:08c5  LES BX,[BP + 0xe]
  00e2:08c8  MOV AL,byte ptr ES:[BX + 0x5]
  00e2:08cc  LES SI,[0x5e]
  00e2:08d0  CMP AL,byte ptr ES:[SI + 0x8]
  00e2:08d4  JZ 0x00e2:0906
  00e2:08d6  MOV byte ptr ES:[SI + 0x8],AL
  00e2:08da  LES BX,[BP + 0x16]
  00e2:08dd  PUSH ES
  00e2:08de  PUSH BX
  00e2:08df  LES BX,[BP + 0x8]
  00e2:08e2  PUSH ES
  00e2:08e3  PUSH BX
  00e2:08e4  PUSH AX
  00e2:08e5  CALL 0x00e2:026e
  00e2:08e8  MOV [0x6a],AX
  00e2:08eb  CMP AX,-0x1
  00e2:08ee  JLE 0x00e2:0935
  00e2:08f0  LES BX,[BP + 0x16]
  00e2:08f3  PUSH ES
  00e2:08f4  PUSH BX
  00e2:08f5  LES BX,[0x5a]
  00e2:08f9  PUSH ES
  00e2:08fa  PUSH BX
  00e2:08fb  CALL 0x00e2:0002
  00e2:08fe  MOV [0x6a],AX
  00e2:0901  CMP AX,-0x1
  00e2:0904  JLE 0x00e2:0935
  00e2:0906  LES BX,[BP + 0x16]
  00e2:0909  PUSH ES
  00e2:090a  PUSH BX
  00e2:090b  LES BX,[BP + 0x8]
  00e2:090e  PUSH ES
  00e2:090f  PUSH BX
  00e2:0910  PUSH word ptr [BP + 0xc]
  00e2:0913  MOV AL,0x0
  00e2:0915  PUSH AX
  00e2:0916  LES BX,[0x5e]
  00e2:091a  PUSH word ptr ES:[BX + 0x8]
  00e2:091e  CALL 0x00e2:06b7
  00e2:0921  MOV [0x6a],AX
  00e2:0924  CMP AX,-0x1
  00e2:0927  JLE 0x00e2:0935
  00e2:0929  LES BX,[0x62]
  00e2:092d  MOV byte ptr ES:[BX + 0xd],0xff
  00e2:0932  MOV AX,0x2
  00e2:0935  POP BP
  00e2:0936  POP DS
  00e2:0937  RETF 0x12

MBAMUH_21_JUN_84_093a:
  00e2:093a  PUSH DS
  00e2:093b  MOV DS,word ptr CS:[0x0]
  00e2:0940  PUSH BP
  00e2:0941  MOV BP,SP
  00e2:0943  LES BX,[BP + 0x14]
  00e2:0946  LES AX,ES:[BX + 0x18]
  00e2:094a  MOV [0x6c],AX
  00e2:094d  MOV word ptr [0x6e],ES
  00e2:0951  MOV BX,AX
  00e2:0953  LES BX,ES:[BX + 0x4]
  00e2:0957  MOV word ptr [0x70],BX
  00e2:095b  MOV word ptr [0x72],ES
  00e2:095f  LES BX,[BP + 0x14]
  00e2:0962  PUSH ES
  00e2:0963  PUSH BX
  00e2:0964  LES BX,[BP + 0x8]
  00e2:0967  PUSH ES
  00e2:0968  PUSH BX
  00e2:0969  PUSH word ptr [BP + 0xc]
  00e2:096c  PUSH word ptr [BP + 0xe]
  00e2:096f  LES BX,[0x70]
  00e2:0973  PUSH word ptr ES:[BX + 0x8]
  00e2:0977  CALL 0x00e2:06b7
  00e2:097a  POP BP
  00e2:097b  POP DS
  00e2:097c  RETF 0x10

MBAMUH_21_JUN_84_097f:
  00e2:097f  PUSH DS
  00e2:0980  MOV DS,word ptr CS:[0x0]
  00e2:0985  PUSH BP
  00e2:0986  MOV BP,SP
  00e2:0988  MOV byte ptr [0xbc],0x0
  00e2:098d  MOV AL,[0xbc]
  00e2:0990  CMP byte ptr [BP + 0xe],AL
  00e2:0993  JA 0x00e2:0998
  00e2:0995  JMP 0x00e2:0b61
  00e2:0998  LES BX,[BP + 0x18]
  00e2:099b  PUSH ES
  00e2:099c  PUSH BX
  00e2:099d  MOV AH,0x0
  00e2:099f  SHL AX,0x1
  00e2:09a1  SHL AX,0x1
  00e2:09a3  MOV SI,AX
  00e2:09a5  LES BX,[BP + 0x10]
  00e2:09a8  LEA AX,[BX + SI]
  00e2:09aa  PUSH ES
  00e2:09ab  PUSH AX
  00e2:09ac  MOV AX,0x76
  00e2:09af  PUSH DS
  00e2:09b0  PUSH AX
  00e2:09b1  CALLF 0x00e2:01b5
  00e2:09b6  MOV [0x8a],AX
  00e2:09b9  CMP AX,-0x1
  00e2:09bc  JLE 0x00e2:09da
  00e2:09be  LES BX,[0x76]
  00e2:09c2  PUSH ES
  00e2:09c3  PUSH BX
  00e2:09c4  MOV AL,0x4
  00e2:09c6  PUSH AX
  00e2:09c7  MOV AX,0xbe
  00e2:09ca  PUSH DS
  00e2:09cb  PUSH AX
  00e2:09cc  MOV AX,0x82
  00e2:09cf  PUSH DS
  00e2:09d0  PUSH AX
  00e2:09d1  CALL 0x00e2:013c
  00e2:09d4  MOV [0x8a],AX
  00e2:09d7  CMP AX,-0x1
  00e2:09da  JG 0x00e2:09df
  00e2:09dc  JMP 0x00e2:0b64
  00e2:09df  LES DI,[0x82]
  00e2:09e3  MOV AL,byte ptr [BP + 0x16]
  00e2:09e6  MOV CL,byte ptr [0xbe]
  00e2:09ea  MOV CH,0x0
  00e2:09ec  CLD
  00e2:09ed  MOV DX,CX
  00e2:09ef  JCXZ 0x00e2:09f7
  00e2:09f1  SCASB.REPNE ES:DI
  00e2:09f3  JNZ 0x00e2:09ed
  00e2:09f5  SUB DX,CX
  00e2:09f7  DEC DX
  00e2:09f8  CMP DX,-0x1
  00e2:09fb  JNZ 0x00e2:0a00
  00e2:09fd  JMP 0x00e2:0b5a
  00e2:0a00  LES AX,[BP + 0xa]
  00e2:0a03  MOV [0x86],AX
  00e2:0a06  MOV word ptr [0x88],ES
  00e2:0a0a  MOV DI,ES
  00e2:0a0c  OR DI,AX
  00e2:0a0e  JNZ 0x00e2:0a5b
  00e2:0a10  LES BX,[0x76]
  00e2:0a14  PUSH ES
  00e2:0a15  PUSH BX
  00e2:0a16  MOV AL,0x5
  00e2:0a18  PUSH AX
  00e2:0a19  MOV AX,0xbf
  00e2:0a1c  PUSH DS
  00e2:0a1d  PUSH AX
  00e2:0a1e  MOV AX,0x86
  00e2:0a21  PUSH DS
  00e2:0a22  PUSH AX
  00e2:0a23  CALL 0x00e2:013c
  00e2:0a26  MOV [0x8a],AX
  00e2:0a29  CMP AX,0x2
  00e2:0a2c  JL 0x00e2:0a5b
  00e2:0a2e  LES AX,[0x86]
  00e2:0a32  MOV DI,ES
  00e2:0a34  OR DI,AX
  00e2:0a36  JZ 0x00e2:0a5b
  00e2:0a38  MOV BX,AX
  00e2:0a3a  MOV DI,word ptr ES:[BX + 0x2]
  00e2:0a3e  OR DI,word ptr ES:[BX]
  00e2:0a41  JZ 0x00e2:0a5b
  00e2:0a43  PUSH ES
  00e2:0a44  PUSH AX
  00e2:0a45  MOV AX,0xe
  00e2:0a48  PUSH AX
  00e2:0a49  CALLF 0x01e2:0002
  00e2:0a4e  PUSH ES
  00e2:0a4f  LES SI,[0x86]
  00e2:0a53  MOV word ptr ES:[SI],BX
  00e2:0a56  POP DX
  00e2:0a57  MOV word ptr ES:[SI + 0x2],DX
  00e2:0a5b  MOV AX,[0x88]
  00e2:0a5e  OR AX,word ptr [0x86]
  00e2:0a62  JNZ 0x00e2:0a67
  00e2:0a64  JMP 0x00e2:0b3b
  00e2:0a67  LES BX,[BP + 0x18]
  00e2:0a6a  LES BX,ES:[BX + 0x24]
  00e2:0a6e  PUSH ES
  00e2:0a6f  PUSH BX
  00e2:0a70  PUSH word ptr [BP + 0x16]
  00e2:0a73  MOV AX,0x7e
  00e2:0a76  PUSH DS
  00e2:0a77  PUSH AX
  00e2:0a78  MOV AX,0xbf
  00e2:0a7b  PUSH DS
  00e2:0a7c  PUSH AX
  00e2:0a7d  CALLF 0x00e0:029e
  00e2:0a82  MOV [0x8a],AX
  00e2:0a85  CMP AX,0x2
  00e2:0a88  JL 0x00e2:0aa9
  00e2:0a8a  LES AX,[0x7e]
  00e2:0a8e  MOV DI,ES
  00e2:0a90  OR DI,AX
  00e2:0a92  JZ 0x00e2:0aa9
  00e2:0a94  MOV BX,AX
  00e2:0a96  MOV CL,byte ptr ES:[BX]
  00e2:0a99  MOV byte ptr [0xbd],CL
  00e2:0a9d  LEA AX,[BX + 0x1]
  00e2:0aa0  MOV [0x7a],AX
  00e2:0aa3  MOV word ptr [0x7c],ES
  00e2:0aa7  JMP 0x00e2:0ad8
  00e2:0aa9  LES BX,[0x76]
  00e2:0aad  PUSH ES
  00e2:0aae  PUSH BX
  00e2:0aaf  MOV AL,0x1
  00e2:0ab1  PUSH AX
  00e2:0ab2  MOV AX,0xbd
  00e2:0ab5  PUSH DS
  00e2:0ab6  PUSH AX
  00e2:0ab7  MOV AX,0x7a
  00e2:0aba  PUSH DS
  00e2:0abb  PUSH AX
  00e2:0abc  CALL 0x00e2:013c
  00e2:0abf  MOV [0x8a],AX
  00e2:0ac2  CMP AX,-0x1
  00e2:0ac5  JG 0x00e2:0ad8
  00e2:0ac7  MOV byte ptr [0xbd],0x0
  00e2:0acc  MOV AX,0x0
  00e2:0acf  MOV DX,AX
  00e2:0ad1  MOV [0x7a],AX
  00e2:0ad4  MOV word ptr [0x7c],DX
  00e2:0ad8  TEST byte ptr [BP + 0x14],0x4
  00e2:0adc  JNZ 0x00e2:0b15
  00e2:0ade  LES BX,[0x86]
  00e2:0ae2  PUSH ES
  00e2:0ae3  PUSH BX
  00e2:0ae4  CALL 0x00e2:048c
  00e2:0ae7  MOV [0x8a],AX
  00e2:0aea  CMP AX,-0x1
  00e2:0aed  JLE 0x00e2:0b64
  00e2:0aef  LES BX,[BP + 0x18]
  00e2:0af2  LES BX,ES:[BX + 0x18]
  00e2:0af6  PUSH ES
  00e2:0af7  PUSH BX
  00e2:0af8  MOV AL,byte ptr [BP + 0x8]
  00e2:0afb  ADD AL,byte ptr [0xbc]
  00e2:0aff  PUSH AX
  00e2:0b00  PUSH word ptr [0xbd]
  00e2:0b04  LES BX,[0x7a]
  00e2:0b08  PUSH ES
  00e2:0b09  PUSH BX
  00e2:0b0a  LES BX,[0x86]
  00e2:0b0e  PUSH ES
  00e2:0b0f  PUSH BX
  00e2:0b10  CALL 0x00e2:008c
  00e2:0b13  JMP 0x00e2:0b4f
  00e2:0b15  LES BX,[BP + 0x18]
  00e2:0b18  LES BX,ES:[BX + 0x18]
  00e2:0b1c  PUSH ES
  00e2:0b1d  PUSH BX
  00e2:0b1e  MOV AL,byte ptr [BP + 0x8]
  00e2:0b21  ADD AL,byte ptr [0xbc]
  00e2:0b25  PUSH AX
  00e2:0b26  PUSH word ptr [0xbd]
  00e2:0b2a  LES BX,[0x7a]
  00e2:0b2e  PUSH ES
  00e2:0b2f  PUSH BX
  00e2:0b30  LES BX,[0x86]
  00e2:0b34  PUSH ES
  00e2:0b35  PUSH BX
  00e2:0b36  CALL 0x00e2:00c7
  00e2:0b39  JMP 0x00e2:0b4f
  00e2:0b3b  LES BX,[BP + 0x18]
  00e2:0b3e  LES BX,ES:[BX + 0x18]
  00e2:0b42  PUSH ES
  00e2:0b43  PUSH BX
  00e2:0b44  MOV AL,byte ptr [BP + 0x8]
  00e2:0b47  ADD AL,byte ptr [0xbc]
  00e2:0b4b  PUSH AX
  00e2:0b4c  CALL 0x00e2:0102
  00e2:0b4f  MOV [0x8a],AX
  00e2:0b52  MOV AX,[0x8a]
  00e2:0b55  CMP AX,-0x1
  00e2:0b58  JLE 0x00e2:0b64
  00e2:0b5a  INC byte ptr [0xbc]
  00e2:0b5e  JMP 0x00e2:098d
  00e2:0b61  MOV AX,0x2
  00e2:0b64  POP BP
  00e2:0b65  POP DS
  00e2:0b66  RETF 0x14

FUN_00e2_0b69:
  00e2:0b69  PUSH BP
  00e2:0b6a  MOV BP,SP
  00e2:0b6c  LES BX,[BP + 0xa]
  00e2:0b6f  LES AX,ES:[BX + 0x18]
  00e2:0b73  MOV [0x8c],AX
  00e2:0b76  MOV word ptr [0x8e],ES
  00e2:0b7a  CMP byte ptr [BP + 0x8],0x1
  00e2:0b7e  JNZ 0x00e2:0b87
  00e2:0b80  MOV byte ptr [0xc0],0x0
  00e2:0b85  JMP 0x00e2:0b8c
  00e2:0b87  MOV byte ptr [0xc0],0xff
  00e2:0b8c  LES BX,[0x8c]
  00e2:0b90  LES BX,ES:[BX]
  00e2:0b93  PUSH ES
  00e2:0b94  PUSH BX
  00e2:0b95  MOV AL,0x0
  00e2:0b97  PUSH AX
  00e2:0b98  PUSH word ptr [BP + 0x6]
  00e2:0b9b  PUSH word ptr [BP + 0x4]
  00e2:0b9e  MOV AL,byte ptr [BP + 0x8]
  00e2:0ba1  MOV AH,0x0
  00e2:0ba3  PUSH AX
  00e2:0ba4  MOV AX,0x1
  00e2:0ba7  PUSH AX
  00e2:0ba8  PUSH AX
  00e2:0ba9  CALLF 0x01f5:0048
  00e2:0bae  MOV [0x90],AX
  00e2:0bb1  MOV AX,0x2
  00e2:0bb4  POP BP
  00e2:0bb5  RET 0xa

FUN_00e2_0bb8:
  00e2:0bb8  PUSH BP
  00e2:0bb9  MOV BP,SP
  00e2:0bbb  MOV AX,0x0
  00e2:0bbe  MOV DX,AX
  00e2:0bc0  LES BX,[BP + 0x4]
  00e2:0bc3  MOV word ptr ES:[BX],AX
  00e2:0bc6  MOV word ptr ES:[BX + 0x2],DX
  00e2:0bca  LES BX,[BP + 0xe]
  00e2:0bcd  LES AX,ES:[BX]
  00e2:0bd0  MOV [0x94],AX
  00e2:0bd3  MOV word ptr [0x96],ES
  00e2:0bd7  LES BX,[BP + 0xe]
  00e2:0bda  MOV AX,word ptr ES:[BX + 0x4]
  00e2:0bde  CMP AX,word ptr [BP + 0x8]
  00e2:0be1  JNC 0x00e2:0be6
  00e2:0be3  JMP 0x00e2:0c8e
  00e2:0be6  MOV word ptr [0x92],0x0
  00e2:0bec  LES BX,[BP + 0xe]
  00e2:0bef  MOV AX,word ptr ES:[BX + 0x8]
  00e2:0bf3  CMP AX,word ptr [0x92]
  00e2:0bf7  JNZ 0x00e2:0bfc
  00e2:0bf9  JMP 0x00e2:0c8e
  00e2:0bfc  MOV CX,word ptr ES:[BX + 0x4]
  00e2:0c00  LES DI,[0x94]
  00e2:0c04  MOV AL,0x0
  00e2:0c06  CLD
  00e2:0c07  MOV DX,CX
  00e2:0c09  JCXZ 0x00e2:0c11
  00e2:0c0b  SCASB.REPNE ES:DI
  00e2:0c0d  JNZ 0x00e2:0c07
  00e2:0c0f  SUB DX,CX
  00e2:0c11  DEC DX
  00e2:0c12  MOV word ptr [0x98],DX
  00e2:0c16  CMP DX,-0x1
  00e2:0c19  JNZ 0x00e2:0c25
  00e2:0c1b  LES BX,[BP + 0xe]
  00e2:0c1e  MOV AX,word ptr ES:[BX + 0x4]
  00e2:0c22  MOV [0x98],AX
  00e2:0c25  MOV AX,[0x98]
  00e2:0c28  CMP word ptr [BP + 0x8],AX
  00e2:0c2b  JNZ 0x00e2:0c6d
  00e2:0c2d  MOV CX,AX
  00e2:0c2f  LES SI,[BP + 0xa]
  00e2:0c32  PUSH ES
  00e2:0c33  LES DI,[0x94]
  00e2:0c37  PUSH DS
  00e2:0c38  MOV DS,word ptr [BP + -0x2]
  00e2:0c3b  CLD
  00e2:0c3c  MOV DX,CX
  00e2:0c3e  JCXZ 0x00e2:0c46
  00e2:0c40  CMPSB.REPE ES:DI,SI
  00e2:0c42  JZ 0x00e2:0c3c
  00e2:0c44  SUB DX,CX
  00e2:0c46  DEC DX
  00e2:0c47  POP DS
  00e2:0c48  CMP DX,-0x1
  00e2:0c4b  POP CX
  00e2:0c4c  JNZ 0x00e2:0c6d
  00e2:0c4e  LES AX,[0x94]
  00e2:0c52  PUSH ES
  00e2:0c53  LES BX,[BP + 0x4]
  00e2:0c56  MOV word ptr ES:[BX],AX
  00e2:0c59  POP DX
  00e2:0c5a  MOV word ptr ES:[BX + 0x2],DX
  00e2:0c5e  MOV AX,[0x92]
  00e2:0c61  LES BX,[BP + 0xe]
  00e2:0c64  MOV word ptr ES:[BX + 0xc],AX
  00e2:0c68  MOV AX,0x2
  00e2:0c6b  JMP 0x00e2:0c91
  00e2:0c6d  LES BX,[0x94]
  00e2:0c71  PUSH ES
  00e2:0c72  PUSH BX
  00e2:0c73  LES BX,[BP + 0xe]
  00e2:0c76  PUSH word ptr ES:[BX + 0x6]
  00e2:0c7a  CALLF 0x01e2:0002
  00e2:0c7f  MOV word ptr [0x94],BX
  00e2:0c83  MOV word ptr [0x96],ES
  00e2:0c87  INC word ptr [0x92]
  00e2:0c8b  JMP 0x00e2:0bec
  00e2:0c8e  MOV AX,0xfddf
  00e2:0c91  POP BP
  00e2:0c92  RET 0xe

MBAMUH_21_JUN_84_0c95:
  00e2:0c95  PUSH DS
  00e2:0c96  MOV DS,word ptr CS:[0x0]
  00e2:0c9b  PUSH BP
  00e2:0c9c  MOV BP,SP
  00e2:0c9e  MOV AX,word ptr [BP + 0x16]
  00e2:0ca1  OR AX,word ptr [BP + 0x14]
  00e2:0ca4  JNZ 0x00e2:0ca9
  00e2:0ca6  JMP 0x00e2:0e31
  00e2:0ca9  LES BX,[BP + 0x14]
  00e2:0cac  PUSH ES
  00e2:0cad  PUSH BX
  00e2:0cae  MOV AL,0x4
  00e2:0cb0  PUSH AX
  00e2:0cb1  MOV AX,0xc2
  00e2:0cb4  PUSH DS
  00e2:0cb5  PUSH AX
  00e2:0cb6  MOV AX,0xa0
  00e2:0cb9  PUSH DS
  00e2:0cba  PUSH AX
  00e2:0cbb  CALL 0x00e2:013c
  00e2:0cbe  MOV [0xae],AX
  00e2:0cc1  CMP AX,-0x1
  00e2:0cc4  JLE 0x00e2:0d3e
  00e2:0cc6  MOV byte ptr [0xc3],0xff
  00e2:0ccb  CMP byte ptr [0xc2],0x0
  00e2:0cd0  JNZ 0x00e2:0cd5
  00e2:0cd2  JMP 0x00e2:0d59
  00e2:0cd5  MOV byte ptr [0xc4],0x0
  00e2:0cda  MOV AX,0x0
  00e2:0cdd  MOV DX,AX
  00e2:0cdf  MOV [0xa4],AX
  00e2:0ce2  MOV word ptr [0xa6],DX
  00e2:0ce6  MOV AL,[0xc4]
  00e2:0ce9  CMP byte ptr [0xc2],AL
  00e2:0ced  JA 0x00e2:0cf2
  00e2:0cef  JMP 0x00e2:0da0
  00e2:0cf2  MOV DI,word ptr [0xa6]
  00e2:0cf6  OR DI,word ptr [0xa4]
  00e2:0cfa  JZ 0x00e2:0cff
  00e2:0cfc  JMP 0x00e2:0da0
  00e2:0cff  LES BX,[BP + 0x18]
  00e2:0d02  LES BX,ES:[BX + 0x20]
  00e2:0d06  PUSH ES
  00e2:0d07  PUSH BX
  00e2:0d08  MOV AH,0x0
  00e2:0d0a  MOV SI,AX
  00e2:0d0c  LES BX,[0xa0]
  00e2:0d10  PUSH word ptr ES:[BX + SI]
  00e2:0d13  MOV AX,0xa4
  00e2:0d16  PUSH DS
  00e2:0d17  PUSH AX
  00e2:0d18  MOV AX,0xc5
  00e2:0d1b  PUSH DS
  00e2:0d1c  PUSH AX
  00e2:0d1d  CALLF 0x00e0:029e
  00e2:0d22  MOV [0xae],AX
  00e2:0d25  MOV CX,0x2
  00e2:0d28  CMP AX,CX
  00e2:0d2a  JL 0x00e2:0d53
  00e2:0d2c  MOV AX,[0xa6]
  00e2:0d2f  OR AX,word ptr [0xa4]
  00e2:0d33  JZ 0x00e2:0d53
  00e2:0d35  TEST byte ptr [0xc5],0x4
  00e2:0d3a  JZ 0x00e2:0d41
  00e2:0d3c  MOV AX,CX
  00e2:0d3e  JMP 0x00e2:0e34
  00e2:0d41  MOV byte ptr [0xc3],0x0
  00e2:0d46  LES AX,[0xa4]
  00e2:0d4a  MOV [0x9c],AX
  00e2:0d4d  MOV word ptr [0x9e],ES
  00e2:0d51  JMP 0x00e2:0ce6
  00e2:0d53  INC byte ptr [0xc4]
  00e2:0d57  JMP 0x00e2:0ce6
  00e2:0d59  LES BX,[BP + 0x14]
  00e2:0d5c  PUSH ES
  00e2:0d5d  PUSH BX
  00e2:0d5e  MOV AL,0x5
  00e2:0d60  PUSH AX
  00e2:0d61  MOV AX,0xc1
  00e2:0d64  PUSH DS
  00e2:0d65  PUSH AX
  00e2:0d66  MOV AX,0x9c
  00e2:0d69  PUSH DS
  00e2:0d6a  PUSH AX
  00e2:0d6b  CALL 0x00e2:013c
  00e2:0d6e  MOV [0xae],AX
  00e2:0d71  CMP AX,-0x1
  00e2:0d74  JLE 0x00e2:0d3e
  00e2:0d76  LES BX,[0x9c]
  00e2:0d7a  MOV AX,word ptr ES:[BX + 0x2]
  00e2:0d7e  OR AX,word ptr ES:[BX]
  00e2:0d81  JZ 0x00e2:0da0
  00e2:0d83  PUSH ES
  00e2:0d84  PUSH BX
  00e2:0d85  MOV AX,0xe
  00e2:0d88  PUSH AX
  00e2:0d89  CALLF 0x01e2:0002
  00e2:0d8e  PUSH ES
  00e2:0d8f  LES SI,[0x9c]
  00e2:0d93  MOV word ptr ES:[SI],BX
  00e2:0d96  POP DX
  00e2:0d97  MOV word ptr ES:[SI + 0x2],DX
  00e2:0d9b  MOV byte ptr [0xc3],0x0
  00e2:0da0  CMP byte ptr [0xc3],0x0
  00e2:0da5  JNZ 0x00e2:0e11
  00e2:0da7  MOV AX,word ptr [BP + 0xe]
  00e2:0daa  OR AX,word ptr [BP + 0xc]
  00e2:0dad  JNZ 0x00e2:0df5
  00e2:0daf  CMP word ptr [BP + 0x8],-0x1
  00e2:0db3  JNZ 0x00e2:0de5
  00e2:0db5  MOV word ptr [0xa8],0x0
  00e2:0dbb  LES BX,[0x9c]
  00e2:0dbf  MOV AX,[0xa8]
  00e2:0dc2  CMP word ptr ES:[BX + 0xa],AX
  00e2:0dc6  JBE 0x00e2:0e31
  00e2:0dc8  LES BX,[BP + 0x18]
  00e2:0dcb  PUSH ES
  00e2:0dcc  PUSH BX
  00e2:0dcd  PUSH word ptr [BP + 0x10]
  00e2:0dd0  PUSH word ptr [BP + 0x12]
  00e2:0dd3  PUSH AX
  00e2:0dd4  CALL 0x00e2:0b69
  00e2:0dd7  MOV [0xae],AX
  00e2:0dda  CMP AX,-0x1
  00e2:0ddd  JLE 0x00e2:0e34
  00e2:0ddf  INC word ptr [0xa8]
  00e2:0de3  JMP 0x00e2:0dbb
  00e2:0de5  LES BX,[BP + 0x18]
  00e2:0de8  PUSH ES
  00e2:0de9  PUSH BX
  00e2:0dea  PUSH word ptr [BP + 0x10]
  00e2:0ded  PUSH word ptr [BP + 0x12]
  00e2:0df0  PUSH word ptr [BP + 0x8]
  00e2:0df3  JMP 0x00e2:0e26
  00e2:0df5  LES BX,[0x9c]
  00e2:0df9  PUSH ES
  00e2:0dfa  PUSH BX
  00e2:0dfb  LES BX,[BP + 0xc]
  00e2:0dfe  PUSH ES
  00e2:0dff  PUSH BX
  00e2:0e00  PUSH word ptr [BP + 0xa]
  00e2:0e03  MOV AX,0xaa
  00e2:0e06  PUSH DS
  00e2:0e07  PUSH AX
  00e2:0e08  CALL 0x00e2:0bb8
  00e2:0e0b  MOV [0xae],AX
  00e2:0e0e  CMP AX,0x2
  00e2:0e11  JNZ 0x00e2:0e31
  00e2:0e13  LES BX,[BP + 0x18]
  00e2:0e16  PUSH ES
  00e2:0e17  PUSH BX
  00e2:0e18  PUSH word ptr [BP + 0x10]
  00e2:0e1b  PUSH word ptr [BP + 0x12]
  00e2:0e1e  LES BX,[0x9c]
  00e2:0e22  PUSH word ptr ES:[BX + 0xc]
  00e2:0e26  CALL 0x00e2:0b69
  00e2:0e29  MOV [0xae],AX
  00e2:0e2c  CMP AX,-0x1
  00e2:0e2f  JLE 0x00e2:0e34
  00e2:0e31  MOV AX,0x2
  00e2:0e34  POP BP
  00e2:0e35  POP DS
  00e2:0e36  RETF 0x14
