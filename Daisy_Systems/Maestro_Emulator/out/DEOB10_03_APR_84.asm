
caseD_99:
  019e:0002  PUSH BP
  019e:0003  MOV BP,SP
  019e:0005  MOV AX,0x0
  019e:0008  LES BX,[BP + 0x8]
  019e:000b  MOV word ptr ES:[BX],AX
  019e:000e  MOV word ptr ES:[BX + 0x2],AX
  019e:0012  LES BX,[BP + 0xc]
  019e:0015  MOV AX,word ptr ES:[BX + 0x4]
  019e:0019  DEC AX
  019e:001a  LES SI,[BP + 0x4]
  019e:001d  MOV word ptr ES:[SI],AX
  019e:0020  LES BX,[BP + 0xc]
  019e:0023  MOV AX,word ptr ES:[BX + 0x6]
  019e:0027  DEC AX
  019e:0028  LES BX,[BP + 0x4]
  019e:002b  MOV word ptr ES:[BX + 0x2],AX
  019e:002f  MOV AX,0x2
  019e:0032  POP BP
  019e:0033  RET 0xc

FUN_019e_0036:
  019e:0036  PUSH BP
  019e:0037  MOV BP,SP
  019e:0039  SUB SP,0x10
  019e:003c  MOV AX,word ptr [BP + 0xe]
  019e:003f  MOV CX,word ptr [BP + 0xc]
  019e:0042  ADD CX,0x4
  019e:0045  PUSH AX
  019e:0046  MOV word ptr [BP + -0x4],CX
  019e:0049  MOV word ptr [BP + -0x2],AX
  019e:004c  MOV AX,word ptr [BP + 0xc]
  019e:004f  LES BX,[BP + 0xc]
  019e:0052  ADD AX,word ptr ES:[BX + 0x1]
  019e:0056  DEC AX
  019e:0057  POP CX
  019e:0058  MOV word ptr [BP + -0x8],AX
  019e:005b  MOV word ptr [BP + -0x6],CX
  019e:005e  MOV AX,0x0
  019e:0061  MOV word ptr [BP + -0xa],AX
  019e:0064  MOV word ptr [BP + -0xc],AX
  019e:0067  LES BX,[BP + 0x8]
  019e:006a  MOV word ptr ES:[BX],AX
  019e:006d  MOV word ptr ES:[BX + 0x2],AX
  019e:0071  LES BX,[BP + 0x4]
  019e:0074  MOV word ptr ES:[BX],AX
  019e:0077  MOV word ptr ES:[BX + 0x2],AX
  019e:007b  LES BX,[BP + -0x4]
  019e:007e  MOV AL,byte ptr ES:[BX]
  019e:0081  CMP AL,0x4
  019e:0083  JNZ 0x019e:0088
  019e:0085  JMP 0x019e:014f
  019e:0088  MOV AH,0x0
  019e:008a  SHL AX,0x1
  019e:008c  MOV BX,AX
  019e:008e  JMP word ptr CS:[BX + 0x93]
  019e:009b  LES BX,[BP + -0x4]
  019e:009e  MOV AX,word ptr ES:[BX + 0x1]
  019e:00a2  ADD word ptr [BP + -0xa],AX
  019e:00a5  JMP 0x019e:00c9
  019e:00a7  LES BX,[BP + -0x4]
  019e:00aa  MOV AX,word ptr ES:[BX + 0x1]
  019e:00ae  SUB word ptr [BP + -0xa],AX
  019e:00b1  JMP 0x019e:00c9
  019e:00b3  LES BX,[BP + -0x4]
  019e:00b6  MOV AX,word ptr ES:[BX + 0x1]
  019e:00ba  ADD word ptr [BP + -0xc],AX
  019e:00bd  JMP 0x019e:00c9
  019e:00bf  LES BX,[BP + -0x4]
  019e:00c2  MOV AX,word ptr ES:[BX + 0x1]
  019e:00c6  SUB word ptr [BP + -0xc],AX
  019e:00c9  LES BX,[BP + -0x4]
  019e:00cc  MOV BL,byte ptr ES:[BX]
  019e:00cf  MOV byte ptr [BP + -0xf],BL
  019e:00d2  MOV AX,word ptr [BP + -0x4]
  019e:00d5  MOV CX,0x4
  019e:00d8  ADD AX,CX
  019e:00da  MOV DX,word ptr [BP + -0x2]
  019e:00dd  MOV word ptr [BP + -0x4],AX
  019e:00e0  MOV word ptr [BP + -0x2],DX
  019e:00e3  MOV SI,AX
  019e:00e5  MOV DX,ES
  019e:00e7  CMP byte ptr ES:[SI],CL
  019e:00ea  JNZ 0x019e:010f
  019e:00ec  MOV BH,0x0
  019e:00ee  SHL BX,0x1
  019e:00f0  JMP word ptr CS:[BX + 0xf5]
  019e:00fd  DEC word ptr [BP + -0xa]
  019e:0100  JMP 0x019e:010f
  019e:0102  INC word ptr [BP + -0xa]
  019e:0105  JMP 0x019e:010f
  019e:0107  DEC word ptr [BP + -0xc]
  019e:010a  JMP 0x019e:010f
  019e:010c  INC word ptr [BP + -0xc]
  019e:010f  LES BX,[BP + 0x8]
  019e:0112  MOV AX,word ptr [BP + -0xa]
  019e:0115  CMP word ptr ES:[BX],AX
  019e:0118  JLE 0x019e:011f
  019e:011a  MOV word ptr ES:[BX],AX
  019e:011d  JMP 0x019e:012d
  019e:011f  LES BX,[BP + 0x4]
  019e:0122  MOV AX,word ptr [BP + -0xa]
  019e:0125  CMP word ptr ES:[BX],AX
  019e:0128  JGE 0x019e:012d
  019e:012a  MOV word ptr ES:[BX],AX
  019e:012d  LES BX,[BP + 0x8]
  019e:0130  MOV AX,word ptr [BP + -0xc]
  019e:0133  CMP word ptr ES:[BX + 0x2],AX
  019e:0137  JLE 0x019e:0140
  019e:0139  MOV word ptr ES:[BX + 0x2],AX
  019e:013d  JMP 0x019e:007b
  019e:0140  LES BX,[BP + 0x4]
  019e:0143  MOV AX,word ptr [BP + -0xc]
  019e:0146  CMP word ptr ES:[BX + 0x2],AX
  019e:014a  JGE 0x019e:013d
  019e:014c  JMP 0x019e:0077
  019e:014f  MOV AX,0x2
  019e:0152  MOV SP,BP
  019e:0154  POP BP
  019e:0155  RET 0xc

FUN_019e_0158:
  019e:0158  PUSH BP
  019e:0159  MOV BP,SP
  019e:015b  MOV AX,0x0
  019e:015e  LES BX,[BP + 0x8]
  019e:0161  MOV word ptr ES:[BX],AX
  019e:0164  MOV word ptr ES:[BX + 0x2],AX
  019e:0168  LES BX,[BP + 0xc]
  019e:016b  MOV AX,word ptr ES:[BX + 0x3]
  019e:016f  DEC AX
  019e:0170  LES SI,[BP + 0x4]
  019e:0173  MOV word ptr ES:[SI],AX
  019e:0176  LES BX,[BP + 0xc]
  019e:0179  MOV AX,word ptr ES:[BX + 0x5]
  019e:017d  DEC AX
  019e:017e  LES BX,[BP + 0x4]
  019e:0181  MOV word ptr ES:[BX + 0x2],AX
  019e:0185  MOV AX,0x2
  019e:0188  POP BP
  019e:0189  RET 0xc

FUN_019e_018c:
  019e:018c  PUSH BP
  019e:018d  MOV BP,SP
  019e:018f  SUB SP,0x12
  019e:0192  MOV AX,0x0
  019e:0195  MOV DX,AX
  019e:0197  MOV word ptr [BP + -0x4],AX
  019e:019a  MOV word ptr [BP + -0x2],DX
  019e:019d  MOV AX,0x7fff
  019e:01a0  LES BX,[BP + 0x8]
  019e:01a3  MOV word ptr ES:[BX],AX
  019e:01a6  MOV word ptr ES:[BX + 0x2],AX
  019e:01aa  MOV AX,0x8001
  019e:01ad  LES BX,[BP + 0x4]
  019e:01b0  MOV word ptr ES:[BX],AX
  019e:01b3  MOV word ptr ES:[BX + 0x2],AX
  019e:01b7  LES BX,[BP + 0xc]
  019e:01ba  PUSH ES
  019e:01bb  PUSH BX
  019e:01bc  LES BX,[BP + -0x4]
  019e:01bf  PUSH ES
  019e:01c0  PUSH BX
  019e:01c1  MOV AL,0xff
  019e:01c3  PUSH AX
  019e:01c4  CALLF 0x0142:0002
  019e:01c9  MOV word ptr [BP + -0x4],BX
  019e:01cc  MOV word ptr [BP + -0x2],ES
  019e:01cf  MOV AX,ES
  019e:01d1  OR AX,BX
  019e:01d3  JNZ 0x019e:01de
  019e:01d5  MOV AX,0x2
  019e:01d8  MOV SP,BP
  019e:01da  POP BP
  019e:01db  RET 0xc
  019e:01de  MOV AX,word ptr [BP + -0x4]
  019e:01e1  ADD AX,0x4
  019e:01e4  MOV CX,word ptr [BP + -0x2]
  019e:01e7  MOV word ptr [BP + -0x8],AX
  019e:01ea  MOV word ptr [BP + -0x6],CX
  019e:01ed  MOV BX,AX
  019e:01ef  MOV CX,ES
  019e:01f1  CMP byte ptr ES:[BX],0x2
  019e:01f5  JBE 0x019e:01fc
  019e:01f7  MOV AX,0xfe9c
  019e:01fa  JMP 0x019e:01d8
  019e:01fc  LES BX,[BP + -0x8]
  019e:01ff  MOV BL,byte ptr ES:[BX]
  019e:0202  MOV BH,0x0
  019e:0204  SHL BX,0x1
  019e:0206  JMP word ptr CS:[BX + 0x20b]
  019e:0211  LES BX,[BP + -0x8]
  019e:0214  PUSH ES
  019e:0215  PUSH BX
  019e:0216  LEA AX,[BP + -0xc]
  019e:0219  PUSH SS
  019e:021a  PUSH AX
  019e:021b  LEA AX,[BP + -0x10]
  019e:021e  PUSH SS
  019e:021f  PUSH AX
  019e:0220  CALL 0x019e:0002
  019e:0223  JMP 0x019e:024b
  019e:0225  LES BX,[BP + -0x8]
  019e:0228  PUSH ES
  019e:0229  PUSH BX
  019e:022a  LEA AX,[BP + -0xc]
  019e:022d  PUSH SS
  019e:022e  PUSH AX
  019e:022f  LEA AX,[BP + -0x10]
  019e:0232  PUSH SS
  019e:0233  PUSH AX
  019e:0234  CALL 0x019e:0036
  019e:0237  JMP 0x019e:024b
  019e:0239  LES BX,[BP + -0x8]
  019e:023c  PUSH ES
  019e:023d  PUSH BX
  019e:023e  LEA AX,[BP + -0xc]
  019e:0241  PUSH SS
  019e:0242  PUSH AX
  019e:0243  LEA AX,[BP + -0x10]
  019e:0246  PUSH SS
  019e:0247  PUSH AX
  019e:0248  CALL 0x019e:0158
  019e:024b  MOV word ptr [BP + -0x12],AX
  019e:024e  MOV AX,word ptr [BP + -0x12]
  019e:0251  CMP AX,-0x1
  019e:0254  JLE 0x019e:01d8
  019e:0256  LES BX,[BP + -0x4]
  019e:0259  MOV AX,word ptr ES:[BX]
  019e:025c  PUSH AX
  019e:025d  ADD AX,word ptr [BP + -0xc]
  019e:0260  MOV word ptr [BP + -0xc],AX
  019e:0263  MOV CX,word ptr ES:[BX + 0x2]
  019e:0267  ADD word ptr [BP + -0xa],CX
  019e:026a  POP DX
  019e:026b  ADD word ptr [BP + -0x10],DX
  019e:026e  ADD word ptr [BP + -0xe],CX
  019e:0271  LES BX,[BP + 0x8]
  019e:0274  CMP word ptr ES:[BX],AX
  019e:0277  JLE 0x019e:027c
  019e:0279  MOV word ptr ES:[BX],AX
  019e:027c  MOV AX,word ptr [BP + -0xa]
  019e:027f  LES BX,[BP + 0x8]
  019e:0282  CMP word ptr ES:[BX + 0x2],AX
  019e:0286  JLE 0x019e:028c
  019e:0288  MOV word ptr ES:[BX + 0x2],AX
  019e:028c  MOV AX,word ptr [BP + -0x10]
  019e:028f  LES BX,[BP + 0x4]
  019e:0292  CMP word ptr ES:[BX],AX
  019e:0295  JGE 0x019e:029a
  019e:0297  MOV word ptr ES:[BX],AX
  019e:029a  MOV AX,word ptr [BP + -0xe]
  019e:029d  LES BX,[BP + 0x4]
  019e:02a0  CMP word ptr ES:[BX + 0x2],AX
  019e:02a4  JL 0x019e:02a9
  019e:02a6  JMP 0x019e:01b7
  019e:02a9  JMP 0x019e:01b3

DEOB10_03_APR_84_02ac:
  019e:02ac  PUSH DS
  019e:02ad  MOV DS,word ptr CS:[0x0]
  019e:02b2  PUSH BP
  019e:02b3  MOV BP,SP
  019e:02b5  PUSH CX
  019e:02b6  MOV AX,word ptr [BP + 0x12]
  019e:02b9  OR AX,word ptr [BP + 0x10]
  019e:02bc  JZ 0x019e:02c7
  019e:02be  LES BX,[BP + 0x10]
  019e:02c1  CMP byte ptr ES:[BX],0x3
  019e:02c5  JBE 0x019e:02cd
  019e:02c7  MOV AX,0xfe9c
  019e:02ca  JMP 0x019e:035d
  019e:02cd  LES BX,[BP + 0x10]
  019e:02d0  MOV BL,byte ptr ES:[BX]
  019e:02d3  MOV BH,0x0
  019e:02d5  SHL BX,0x1
  019e:02d7  JMP word ptr CS:[BX + 0x2dc]
  019e:02e4  LES BX,[BP + 0x10]
  019e:02e7  PUSH ES
  019e:02e8  PUSH BX
  019e:02e9  LES BX,[BP + 0xc]
  019e:02ec  PUSH ES
  019e:02ed  PUSH BX
  019e:02ee  LES BX,[BP + 0x8]
  019e:02f1  PUSH ES
  019e:02f2  PUSH BX
  019e:02f3  CALL 0x019e:0002
  019e:02f6  JMP 0x019e:0332
  019e:02f8  LES BX,[BP + 0x10]
  019e:02fb  PUSH ES
  019e:02fc  PUSH BX
  019e:02fd  LES BX,[BP + 0xc]
  019e:0300  PUSH ES
  019e:0301  PUSH BX
  019e:0302  LES BX,[BP + 0x8]
  019e:0305  PUSH ES
  019e:0306  PUSH BX
  019e:0307  CALL 0x019e:0036
  019e:030a  JMP 0x019e:0332
  019e:030c  LES BX,[BP + 0x10]
  019e:030f  PUSH ES
  019e:0310  PUSH BX
  019e:0311  LES BX,[BP + 0xc]
  019e:0314  PUSH ES
  019e:0315  PUSH BX
  019e:0316  LES BX,[BP + 0x8]
  019e:0319  PUSH ES
  019e:031a  PUSH BX
  019e:031b  CALL 0x019e:0158
  019e:031e  JMP 0x019e:0332
  019e:0320  LES BX,[BP + 0x10]
  019e:0323  PUSH ES
  019e:0324  PUSH BX
  019e:0325  LES BX,[BP + 0xc]
  019e:0328  PUSH ES
  019e:0329  PUSH BX
  019e:032a  LES BX,[BP + 0x8]
  019e:032d  PUSH ES
  019e:032e  PUSH BX
  019e:032f  CALL 0x019e:018c
  019e:0332  MOV word ptr [BP + -0x2],AX
  019e:0335  LES BX,[BP + 0x14]
  019e:0338  MOV AX,word ptr ES:[BX + 0xa]
  019e:033c  LES SI,[BP + 0xc]
  019e:033f  ADD word ptr ES:[SI],AX
  019e:0342  LES BX,[BP + 0x14]
  019e:0345  MOV CX,word ptr ES:[BX + 0xc]
  019e:0349  LES BX,[BP + 0xc]
  019e:034c  ADD word ptr ES:[BX + 0x2],CX
  019e:0350  LES BX,[BP + 0x8]
  019e:0353  ADD word ptr ES:[BX],AX
  019e:0356  ADD word ptr ES:[BX + 0x2],CX
  019e:035a  MOV AX,0x2
  019e:035d  MOV SP,BP
  019e:035f  POP BP
  019e:0360  POP DS
  019e:0361  RETF 0x10

DEOB10_03_APR_84_0364:
  019e:0364  PUSH DS
  019e:0365  MOV DS,word ptr CS:[0x0]
  019e:036a  PUSH BP
  019e:036b  MOV BP,SP
  019e:036d  PUSH CX
  019e:036e  PUSH CX
  019e:036f  LES BX,[BP + 0x10]
  019e:0372  PUSH ES
  019e:0373  PUSH BX
  019e:0374  LES BX,[BP + 0x14]
  019e:0377  PUSH ES
  019e:0378  PUSH BX
  019e:0379  CALLF 0x012c:0002
  019e:037e  MOV word ptr [BP + -0x4],BX
  019e:0381  MOV word ptr [BP + -0x2],ES
  019e:0384  LES BX,[BP + 0x10]
  019e:0387  PUSH ES
  019e:0388  PUSH BX
  019e:0389  LES BX,[BP + -0x4]
  019e:038c  PUSH ES
  019e:038d  PUSH BX
  019e:038e  LES BX,[BP + 0xc]
  019e:0391  PUSH ES
  019e:0392  PUSH BX
  019e:0393  LES BX,[BP + 0x8]
  019e:0396  PUSH ES
  019e:0397  PUSH BX
  019e:0398  CALLF 0x019e:02ac
  019e:039d  MOV SP,BP
  019e:039f  POP BP
  019e:03a0  POP DS
  019e:03a1  RETF 0x10
