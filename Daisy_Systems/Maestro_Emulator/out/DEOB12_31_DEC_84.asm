
caseD_4a:
  01a2:0002  PUSH BP
  01a2:0003  MOV BP,SP
  01a2:0005  LES BX,[BP + 0x4]
  01a2:0008  MOV AX,word ptr ES:[BX]
  01a2:000b  CMP AX,0x8
  01a2:000e  JC 0x01a2:0015
  01a2:0010  CMP AX,0x2f7
  01a2:0013  JBE 0x01a2:0025
  01a2:0015  LES BX,[BP + 0x4]
  01a2:0018  MOV AX,word ptr ES:[BX]
  01a2:001b  CMP AX,0x3e0
  01a2:001e  JZ 0x01a2:0025
  01a2:0020  CMP AX,0x3e1
  01a2:0023  JNZ 0x01a2:0029
  01a2:0025  MOV AL,0xff
  01a2:0027  JMP 0x01a2:002b
  01a2:0029  MOV AL,0x0
  01a2:002b  POP BP
  01a2:002c  RET 0x4

DEOB12_31_DEC_84_002f:
  01a2:002f  PUSH DS
  01a2:0030  MOV DS,word ptr CS:[0x0]
  01a2:0035  PUSH BP
  01a2:0036  MOV BP,SP
  01a2:0038  CMP byte ptr [BP + 0x8],0x3
  01a2:003c  JBE 0x01a2:0043
  01a2:003e  MOV AX,0xfe61
  01a2:0041  JMP 0x01a2:0069
  01a2:0043  LES BX,[BP + 0xa]
  01a2:0046  MOV AX,word ptr ES:[BX]
  01a2:0049  PUSH AX
  01a2:004a  AND AX,0xfff8
  01a2:004d  POP SI
  01a2:004e  AND SI,0x7
  01a2:0052  PUSH AX
  01a2:0053  MOV AL,byte ptr [BP + 0x8]
  01a2:0056  MOV CL,0x8
  01a2:0058  MUL CL
  01a2:005a  ADD SI,AX
  01a2:005c  SHL SI,0x1
  01a2:005e  POP AX
  01a2:005f  OR AX,word ptr [SI + 0x10]
  01a2:0063  MOV word ptr ES:[BX],AX
  01a2:0066  MOV AX,0x2
  01a2:0069  POP BP
  01a2:006a  POP DS
  01a2:006b  RETF 0x6

FUN_01a2_006e:
  01a2:006e  PUSH BP
  01a2:006f  MOV BP,SP
  01a2:0071  PUSH CX
  01a2:0072  CMP word ptr [BP + 0x8],0x0
  01a2:0076  JZ 0x01a2:007b
  01a2:0078  JMP 0x01a2:015c
  01a2:007b  MOV AX,word ptr [BP + 0xa]
  01a2:007e  LES BX,[BP + 0x12]
  01a2:0081  MUL word ptr ES:[BX]
  01a2:0084  MOV word ptr [BP + -0x2],AX
  01a2:0087  LES BX,[BP + 0x12]
  01a2:008a  CMP word ptr ES:[BX],0x0
  01a2:008e  JNZ 0x01a2:0093
  01a2:0090  JMP 0x01a2:0245
  01a2:0093  LES BX,[BP + 0xe]
  01a2:0096  MOV AX,word ptr ES:[BX]
  01a2:0099  CMP AX,word ptr [BP + -0x2]
  01a2:009c  JC 0x01a2:00a1
  01a2:009e  JMP 0x01a2:012d
  01a2:00a1  SHL AX,0x1
  01a2:00a3  MOV SI,AX
  01a2:00a5  LES BX,[BP + 0x4]
  01a2:00a8  LEA AX,[BX + SI]
  01a2:00aa  PUSH ES
  01a2:00ab  PUSH AX
  01a2:00ac  CALL 0x01a2:0002
  01a2:00af  CMP AL,0xff
  01a2:00b1  JNZ 0x01a2:0124
  01a2:00b3  LES BX,[BP + 0xe]
  01a2:00b6  MOV SI,word ptr ES:[BX]
  01a2:00b9  SHL SI,0x1
  01a2:00bb  LES BX,[BP + 0x4]
  01a2:00be  MOV AX,word ptr ES:[BX + SI]
  01a2:00c1  TEST AX,0x7
  01a2:00c4  JNZ 0x01a2:0124
  01a2:00c6  AND AX,0xfff8
  01a2:00c9  CMP AX,0x3e0
  01a2:00cc  JZ 0x01a2:0124
  01a2:00ce  LES BX,[BP + 0xe]
  01a2:00d1  MOV AX,word ptr ES:[BX]
  01a2:00d4  LES SI,[BP + 0x1a]
  01a2:00d7  MOV word ptr ES:[SI],AX
  01a2:00da  LES BX,[BP + 0xe]
  01a2:00dd  INC word ptr ES:[BX]
  01a2:00e0  LES BX,[BP + 0xe]
  01a2:00e3  MOV AX,word ptr ES:[BX]
  01a2:00e6  CMP AX,word ptr [BP + -0x2]
  01a2:00e9  JNC 0x01a2:011a
  01a2:00eb  SHL AX,0x1
  01a2:00ed  MOV SI,AX
  01a2:00ef  LES BX,[BP + 0x4]
  01a2:00f2  LEA AX,[BX + SI]
  01a2:00f4  PUSH ES
  01a2:00f5  PUSH AX
  01a2:00f6  CALL 0x01a2:0002
  01a2:00f9  CMP AL,0xff
  01a2:00fb  JNZ 0x01a2:011a
  01a2:00fd  LES BX,[BP + 0xe]
  01a2:0100  MOV SI,word ptr ES:[BX]
  01a2:0103  SHL SI,0x1
  01a2:0105  LES BX,[BP + 0x4]
  01a2:0108  MOV AX,word ptr ES:[BX + SI]
  01a2:010b  AND AX,0xfff8
  01a2:010e  CMP AX,0x3e0
  01a2:0111  JZ 0x01a2:011a
  01a2:0113  TEST word ptr ES:[BX + SI],0x7
  01a2:0118  JZ 0x01a2:00da
  01a2:011a  LES BX,[BP + 0xe]
  01a2:011d  MOV AX,word ptr ES:[BX]
  01a2:0120  DEC AX
  01a2:0121  JMP 0x01a2:0218
  01a2:0124  LES BX,[BP + 0xe]
  01a2:0127  INC word ptr ES:[BX]
  01a2:012a  JMP 0x01a2:0093
  01a2:012d  LES BX,[BP + 0x12]
  01a2:0130  MOV AX,word ptr ES:[BX]
  01a2:0133  DEC AX
  01a2:0134  MOV word ptr ES:[BX],AX
  01a2:0137  PUSH AX
  01a2:0138  MUL word ptr [BP + 0xa]
  01a2:013b  MOV word ptr [BP + -0x2],AX
  01a2:013e  POP AX
  01a2:013f  OR AX,AX
  01a2:0141  JNZ 0x01a2:014d
  01a2:0143  LES BX,[BP + 0xe]
  01a2:0146  MOV word ptr ES:[BX],0x0
  01a2:014b  JMP 0x01a2:0159
  01a2:014d  MOV AX,word ptr [BP + -0x2]
  01a2:0150  SUB AX,word ptr [BP + 0xa]
  01a2:0153  LES BX,[BP + 0xe]
  01a2:0156  MOV word ptr ES:[BX],AX
  01a2:0159  JMP 0x01a2:0087
  01a2:015c  MOV AX,word ptr [BP + 0xc]
  01a2:015f  DEC AX
  01a2:0160  MUL word ptr [BP + 0xa]
  01a2:0163  LES BX,[BP + 0x12]
  01a2:0166  ADD AX,word ptr ES:[BX]
  01a2:0169  INC AX
  01a2:016a  MOV word ptr [BP + -0x2],AX
  01a2:016d  LES BX,[BP + 0x12]
  01a2:0170  MOV AX,word ptr ES:[BX]
  01a2:0173  CMP AX,word ptr [BP + 0xa]
  01a2:0176  JC 0x01a2:017b
  01a2:0178  JMP 0x01a2:0245
  01a2:017b  LES BX,[BP + 0xe]
  01a2:017e  MOV AX,word ptr ES:[BX]
  01a2:0181  CMP AX,word ptr [BP + -0x2]
  01a2:0184  JC 0x01a2:0189
  01a2:0186  JMP 0x01a2:022f
  01a2:0189  SHL AX,0x1
  01a2:018b  MOV SI,AX
  01a2:018d  LES BX,[BP + 0x4]
  01a2:0190  LEA AX,[BX + SI]
  01a2:0192  PUSH ES
  01a2:0193  PUSH AX
  01a2:0194  CALL 0x01a2:0002
  01a2:0197  CMP AL,0xff
  01a2:0199  JNZ 0x01a2:01af
  01a2:019b  LES BX,[BP + 0xe]
  01a2:019e  MOV SI,word ptr ES:[BX]
  01a2:01a1  SHL SI,0x1
  01a2:01a3  LES BX,[BP + 0x4]
  01a2:01a6  MOV AX,word ptr ES:[BX + SI]
  01a2:01a9  AND AX,0x7
  01a2:01ac  CMP AX,0x1
  01a2:01af  JNZ 0x01a2:0223
  01a2:01b1  MOV AX,word ptr ES:[BX + SI]
  01a2:01b4  AND AX,0xfff8
  01a2:01b7  CMP AX,0x3e0
  01a2:01ba  JZ 0x01a2:0223
  01a2:01bc  LES BX,[BP + 0xe]
  01a2:01bf  MOV AX,word ptr ES:[BX]
  01a2:01c2  LES SI,[BP + 0x1a]
  01a2:01c5  MOV word ptr ES:[SI],AX
  01a2:01c8  LES BX,[BP + 0xe]
  01a2:01cb  MOV AX,word ptr [BP + 0xa]
  01a2:01ce  ADD word ptr ES:[BX],AX
  01a2:01d1  LES BX,[BP + 0xe]
  01a2:01d4  MOV AX,word ptr ES:[BX]
  01a2:01d7  CMP AX,word ptr [BP + -0x2]
  01a2:01da  JNC 0x01a2:020f
  01a2:01dc  SHL AX,0x1
  01a2:01de  MOV SI,AX
  01a2:01e0  LES BX,[BP + 0x4]
  01a2:01e3  LEA AX,[BX + SI]
  01a2:01e5  PUSH ES
  01a2:01e6  PUSH AX
  01a2:01e7  CALL 0x01a2:0002
  01a2:01ea  CMP AL,0xff
  01a2:01ec  JNZ 0x01a2:020f
  01a2:01ee  LES BX,[BP + 0xe]
  01a2:01f1  MOV SI,word ptr ES:[BX]
  01a2:01f4  SHL SI,0x1
  01a2:01f6  LES BX,[BP + 0x4]
  01a2:01f9  MOV AX,word ptr ES:[BX + SI]
  01a2:01fc  AND AX,0xfff8
  01a2:01ff  CMP AX,0x3e0
  01a2:0202  JZ 0x01a2:020f
  01a2:0204  MOV AX,word ptr ES:[BX + SI]
  01a2:0207  AND AX,0x7
  01a2:020a  CMP AX,0x1
  01a2:020d  JZ 0x01a2:01c8
  01a2:020f  LES BX,[BP + 0xe]
  01a2:0212  MOV AX,word ptr ES:[BX]
  01a2:0215  SUB AX,word ptr [BP + 0xa]
  01a2:0218  LES BX,[BP + 0x16]
  01a2:021b  MOV word ptr ES:[BX],AX
  01a2:021e  MOV AX,0x0
  01a2:0221  JMP 0x01a2:0248
  01a2:0223  LES BX,[BP + 0xe]
  01a2:0226  MOV AX,word ptr [BP + 0xa]
  01a2:0229  ADD word ptr ES:[BX],AX
  01a2:022c  JMP 0x01a2:017b
  01a2:022f  INC word ptr [BP + -0x2]
  01a2:0232  LES BX,[BP + 0x12]
  01a2:0235  MOV AX,word ptr ES:[BX]
  01a2:0238  INC AX
  01a2:0239  MOV word ptr ES:[BX],AX
  01a2:023c  LES BX,[BP + 0xe]
  01a2:023f  MOV word ptr ES:[BX],AX
  01a2:0242  JMP 0x01a2:016d
  01a2:0245  MOV AX,0x1
  01a2:0248  MOV SP,BP
  01a2:024a  POP BP
  01a2:024b  RET 0x1a

FUN_01a2_024e:
  01a2:024e  PUSH BP
  01a2:024f  MOV BP,SP
  01a2:0251  SUB SP,0x6
  01a2:0254  CMP word ptr [BP + 0x4],0x0
  01a2:0258  JNZ 0x01a2:02bf
  01a2:025a  MOV AX,0x1
  01a2:025d  CMP word ptr [BP + 0x6],AX
  01a2:0260  JNZ 0x01a2:0274
  01a2:0262  MOV CX,word ptr [BP + 0xe]
  01a2:0265  CMP CX,word ptr [BP + 0x8]
  01a2:0268  JNC 0x01a2:026d
  01a2:026a  JMP 0x01a2:0343
  01a2:026d  MOV word ptr [BP + -0x6],0x3e2
  01a2:0272  JMP 0x01a2:0288
  01a2:0274  MOV AX,word ptr [BP + 0xa]
  01a2:0277  DEC AX
  01a2:0278  MUL word ptr [BP + 0x8]
  01a2:027b  CMP AX,word ptr [BP + 0xe]
  01a2:027e  JA 0x01a2:0283
  01a2:0280  JMP 0x01a2:0340
  01a2:0283  MOV word ptr [BP + -0x6],0x3e0
  01a2:0288  MOV AX,word ptr [BP + 0xe]
  01a2:028b  MOV word ptr [BP + -0x2],AX
  01a2:028e  MOV AX,word ptr [BP + -0x2]
  01a2:0291  CMP word ptr [BP + 0xc],AX
  01a2:0294  JC 0x01a2:0312
  01a2:0296  CMP word ptr [BP + 0x6],0x1
  01a2:029a  JNZ 0x01a2:02a1
  01a2:029c  SUB AX,word ptr [BP + 0x8]
  01a2:029f  JMP 0x01a2:02a7
  01a2:02a1  MOV AX,word ptr [BP + 0x8]
  01a2:02a4  ADD AX,word ptr [BP + -0x2]
  01a2:02a7  MOV word ptr [BP + -0x4],AX
  01a2:02aa  MOV SI,word ptr [BP + -0x4]
  01a2:02ad  SHL SI,0x1
  01a2:02af  LES BX,[BP + 0x10]
  01a2:02b2  MOV AX,word ptr ES:[BX + SI]
  01a2:02b5  CMP AX,word ptr [BP + -0x6]
  01a2:02b8  JZ 0x01a2:0333
  01a2:02ba  INC word ptr [BP + -0x2]
  01a2:02bd  JMP 0x01a2:028e
  01a2:02bf  CMP word ptr [BP + 0x6],0x1
  01a2:02c3  JNZ 0x01a2:02e6
  01a2:02c5  MOV AX,word ptr [BP + 0x8]
  01a2:02c8  DEC AX
  01a2:02c9  MOV word ptr [BP + -0x2],AX
  01a2:02cc  MOV AX,word ptr [BP + 0xa]
  01a2:02cf  MUL word ptr [BP + 0x8]
  01a2:02d2  MOV CX,word ptr [BP + -0x2]
  01a2:02d5  CMP AX,CX
  01a2:02d7  JBE 0x01a2:0306
  01a2:02d9  CMP word ptr [BP + 0xe],CX
  01a2:02dc  JZ 0x01a2:0340
  01a2:02de  MOV AX,word ptr [BP + 0x8]
  01a2:02e1  ADD word ptr [BP + -0x2],AX
  01a2:02e4  JMP 0x01a2:02cc
  01a2:02e6  MOV word ptr [BP + -0x2],0x0
  01a2:02eb  MOV AX,word ptr [BP + 0xa]
  01a2:02ee  DEC AX
  01a2:02ef  MUL word ptr [BP + 0x8]
  01a2:02f2  MOV CX,word ptr [BP + -0x2]
  01a2:02f5  CMP AX,CX
  01a2:02f7  JC 0x01a2:0306
  01a2:02f9  CMP word ptr [BP + 0xe],CX
  01a2:02fc  JZ 0x01a2:0340
  01a2:02fe  MOV AX,word ptr [BP + 0x8]
  01a2:0301  ADD word ptr [BP + -0x2],AX
  01a2:0304  JMP 0x01a2:02eb
  01a2:0306  MOV AX,word ptr [BP + 0xe]
  01a2:0309  MOV word ptr [BP + -0x2],AX
  01a2:030c  MOV AX,word ptr [BP + -0x2]
  01a2:030f  CMP word ptr [BP + 0xc],AX
  01a2:0312  JC 0x01a2:0340
  01a2:0314  CMP word ptr [BP + 0x6],0x1
  01a2:0318  JNZ 0x01a2:031d
  01a2:031a  INC AX
  01a2:031b  JMP 0x01a2:0321
  01a2:031d  MOV AX,word ptr [BP + -0x2]
  01a2:0320  DEC AX
  01a2:0321  MOV word ptr [BP + -0x4],AX
  01a2:0324  MOV SI,word ptr [BP + -0x4]
  01a2:0327  SHL SI,0x1
  01a2:0329  LES BX,[BP + 0x10]
  01a2:032c  CMP word ptr ES:[BX + SI],0x3e1
  01a2:0331  JNZ 0x01a2:0338
  01a2:0333  MOV AX,0x0
  01a2:0336  JMP 0x01a2:0343
  01a2:0338  MOV AX,word ptr [BP + 0x8]
  01a2:033b  ADD word ptr [BP + -0x2],AX
  01a2:033e  JMP 0x01a2:030c
  01a2:0340  MOV AX,0x1
  01a2:0343  MOV SP,BP
  01a2:0345  POP BP
  01a2:0346  RET 0x10

FUN_01a2_0349:
  01a2:0349  PUSH BP
  01a2:034a  MOV BP,SP
  01a2:034c  PUSH CX
  01a2:034d  MOV SI,word ptr [BP + 0x6]
  01a2:0350  SHL SI,0x1
  01a2:0352  LES BX,[BP + 0x8]
  01a2:0355  MOV AX,word ptr ES:[BX + SI]
  01a2:0358  MOV word ptr [BP + -0x2],AX
  01a2:035b  MOV DI,word ptr [BP + 0x4]
  01a2:035e  SHL DI,0x1
  01a2:0360  MOV CX,word ptr ES:[BX + DI]
  01a2:0363  MOV word ptr ES:[BX + SI],CX
  01a2:0366  MOV word ptr ES:[BX + DI],AX
  01a2:0369  MOV SP,BP
  01a2:036b  POP BP
  01a2:036c  RET 0x8

FUN_01a2_036f:
  01a2:036f  PUSH BP
  01a2:0370  MOV BP,SP
  01a2:0372  SUB SP,0x8
  01a2:0375  MOV word ptr [BP + -0x6],0x0
  01a2:037a  MOV AX,0xff
  01a2:037d  MOV word ptr [BP + -0x8],AX
  01a2:0380  CMP word ptr [BP + 0x8],0x0
  01a2:0384  JZ 0x01a2:0389
  01a2:0386  JMP 0x01a2:0416
  01a2:0389  MOV AX,word ptr [BP + 0xa]
  01a2:038c  DEC AX
  01a2:038d  MUL word ptr [BP + 0xc]
  01a2:0390  CMP AX,word ptr [BP + 0x10]
  01a2:0393  JNC 0x01a2:039a
  01a2:0395  MOV word ptr [BP + -0x6],0xff
  01a2:039a  CMP word ptr [BP + -0x6],0x0
  01a2:039e  JNZ 0x01a2:03c9
  01a2:03a0  MOV AX,word ptr [BP + 0x10]
  01a2:03a3  MOV word ptr [BP + -0x2],AX
  01a2:03a6  MOV AX,word ptr [BP + -0x2]
  01a2:03a9  CMP word ptr [BP + 0xe],AX
  01a2:03ac  JC 0x01a2:03c9
  01a2:03ae  MOV SI,word ptr [BP + 0xc]
  01a2:03b1  ADD SI,AX
  01a2:03b3  SHL SI,0x1
  01a2:03b5  LES BX,[BP + 0x4]
  01a2:03b8  TEST word ptr ES:[BX + SI],0xfff8
  01a2:03bd  JZ 0x01a2:03c4
  01a2:03bf  MOV word ptr [BP + -0x8],0x0
  01a2:03c4  INC word ptr [BP + -0x2]
  01a2:03c7  JMP 0x01a2:03a6
  01a2:03c9  MOV AX,word ptr [BP + 0x10]
  01a2:03cc  MOV word ptr [BP + -0x2],AX
  01a2:03cf  MOV AX,word ptr [BP + -0x2]
  01a2:03d2  CMP word ptr [BP + 0xe],AX
  01a2:03d5  JNC 0x01a2:03da
  01a2:03d7  JMP 0x01a2:04ad
  01a2:03da  CMP word ptr [BP + -0x6],0x0
  01a2:03de  JNZ 0x01a2:03ec
  01a2:03e0  CMP word ptr [BP + -0x8],0xff
  01a2:03e5  JNZ 0x01a2:03ec
  01a2:03e7  ADD AX,word ptr [BP + 0xc]
  01a2:03ea  JMP 0x01a2:03ef
  01a2:03ec  MOV AX,word ptr [BP + -0x2]
  01a2:03ef  MOV word ptr [BP + -0x4],AX
  01a2:03f2  LES BX,[BP + 0x4]
  01a2:03f5  PUSH ES
  01a2:03f6  PUSH BX
  01a2:03f7  PUSH word ptr [BP + -0x4]
  01a2:03fa  MOV AX,word ptr [BP + -0x2]
  01a2:03fd  SUB AX,word ptr [BP + 0xc]
  01a2:0400  PUSH AX
  01a2:0401  CALL 0x01a2:0349
  01a2:0404  MOV SI,word ptr [BP + -0x4]
  01a2:0407  SHL SI,0x1
  01a2:0409  LES BX,[BP + 0x4]
  01a2:040c  AND word ptr ES:[BX + SI],0xfff8
  01a2:0411  INC word ptr [BP + -0x2]
  01a2:0414  JMP 0x01a2:03cf
  01a2:0416  MOV word ptr [BP + -0x2],0x0
  01a2:041b  MOV AX,word ptr [BP + 0xa]
  01a2:041e  DEC AX
  01a2:041f  MUL word ptr [BP + 0xc]
  01a2:0422  MOV CX,word ptr [BP + -0x2]
  01a2:0425  CMP AX,CX
  01a2:0427  JC 0x01a2:0441
  01a2:0429  CMP word ptr [BP + -0x6],0x0
  01a2:042d  JNZ 0x01a2:0441
  01a2:042f  CMP word ptr [BP + 0x10],CX
  01a2:0432  JNZ 0x01a2:0439
  01a2:0434  MOV word ptr [BP + -0x6],0xff
  01a2:0439  MOV AX,word ptr [BP + 0xc]
  01a2:043c  ADD word ptr [BP + -0x2],AX
  01a2:043f  JMP 0x01a2:041b
  01a2:0441  CMP word ptr [BP + -0x6],0x0
  01a2:0445  JNZ 0x01a2:0471
  01a2:0447  MOV AX,word ptr [BP + 0x10]
  01a2:044a  MOV word ptr [BP + -0x2],AX
  01a2:044d  MOV AX,word ptr [BP + -0x2]
  01a2:0450  CMP word ptr [BP + 0xe],AX
  01a2:0453  JC 0x01a2:0471
  01a2:0455  DEC AX
  01a2:0456  SHL AX,0x1
  01a2:0458  MOV SI,AX
  01a2:045a  LES BX,[BP + 0x4]
  01a2:045d  TEST word ptr ES:[BX + SI],0xfff8
  01a2:0462  JZ 0x01a2:0469
  01a2:0464  MOV word ptr [BP + -0x8],0x0
  01a2:0469  MOV AX,word ptr [BP + 0xc]
  01a2:046c  ADD word ptr [BP + -0x2],AX
  01a2:046f  JMP 0x01a2:044d
  01a2:0471  MOV AX,word ptr [BP + 0x10]
  01a2:0474  MOV word ptr [BP + -0x2],AX
  01a2:0477  MOV AX,word ptr [BP + -0x2]
  01a2:047a  CMP word ptr [BP + 0xe],AX
  01a2:047d  JC 0x01a2:04ad
  01a2:047f  CMP word ptr [BP + -0x6],0x0
  01a2:0483  JNZ 0x01a2:048f
  01a2:0485  CMP word ptr [BP + -0x8],0xff
  01a2:048a  JNZ 0x01a2:048f
  01a2:048c  DEC AX
  01a2:048d  JMP 0x01a2:0492
  01a2:048f  MOV AX,word ptr [BP + -0x2]
  01a2:0492  MOV word ptr [BP + -0x4],AX
  01a2:0495  LES BX,[BP + 0x4]
  01a2:0498  PUSH ES
  01a2:0499  PUSH BX
  01a2:049a  PUSH word ptr [BP + -0x4]
  01a2:049d  MOV AX,word ptr [BP + -0x2]
  01a2:04a0  INC AX
  01a2:04a1  PUSH AX
  01a2:04a2  CALL 0x01a2:0349
  01a2:04a5  MOV AX,word ptr [BP + 0xc]
  01a2:04a8  ADD word ptr [BP + -0x2],AX
  01a2:04ab  JMP 0x01a2:0477
  01a2:04ad  MOV SP,BP
  01a2:04af  POP BP
  01a2:04b0  RET 0xe

FUN_01a2_04b3:
  01a2:04b3  PUSH BP
  01a2:04b4  MOV BP,SP
  01a2:04b6  SUB SP,0x10
  01a2:04b9  MOV AL,byte ptr [BP + 0x4]
  01a2:04bc  OR AL,AL
  01a2:04be  JZ 0x01a2:04c4
  01a2:04c0  CMP AL,0x3
  01a2:04c2  JNZ 0x01a2:04d9
  01a2:04c4  MOV AX,0x0
  01a2:04c7  MOV word ptr [BP + -0xa],AX
  01a2:04ca  MOV word ptr [BP + -0xc],AX
  01a2:04cd  MOV AX,word ptr [BP + 0x6]
  01a2:04d0  MOV word ptr [BP + -0x8],AX
  01a2:04d3  DEC AX
  01a2:04d4  MUL word ptr [BP + 0x8]
  01a2:04d7  JMP 0x01a2:04e8
  01a2:04d9  MOV AX,0x1
  01a2:04dc  MOV word ptr [BP + -0xa],AX
  01a2:04df  MOV word ptr [BP + -0xc],AX
  01a2:04e2  MOV AX,0x0
  01a2:04e5  MOV word ptr [BP + -0x8],AX
  01a2:04e8  MOV word ptr [BP + -0x2],AX
  01a2:04eb  LEA AX,[BP + -0x4]
  01a2:04ee  PUSH SS
  01a2:04ef  PUSH AX
  01a2:04f0  LEA AX,[BP + -0x6]
  01a2:04f3  PUSH SS
  01a2:04f4  PUSH AX
  01a2:04f5  LEA AX,[BP + -0x8]
  01a2:04f8  PUSH SS
  01a2:04f9  PUSH AX
  01a2:04fa  LEA AX,[BP + -0x2]
  01a2:04fd  PUSH SS
  01a2:04fe  PUSH AX
  01a2:04ff  PUSH word ptr [BP + 0x6]
  01a2:0502  PUSH word ptr [BP + 0x8]
  01a2:0505  PUSH word ptr [BP + -0xa]
  01a2:0508  LES BX,[BP + 0xa]
  01a2:050b  PUSH ES
  01a2:050c  PUSH BX
  01a2:050d  CALL 0x01a2:006e
  01a2:0510  MOV word ptr [BP + -0x10],AX
  01a2:0513  CMP word ptr [BP + -0x10],0x0
  01a2:0517  JNZ 0x01a2:0554
  01a2:0519  LES BX,[BP + 0xa]
  01a2:051c  PUSH ES
  01a2:051d  PUSH BX
  01a2:051e  PUSH word ptr [BP + -0x4]
  01a2:0521  PUSH word ptr [BP + -0x6]
  01a2:0524  PUSH word ptr [BP + 0x6]
  01a2:0527  PUSH word ptr [BP + 0x8]
  01a2:052a  MOV AX,0x1
  01a2:052d  PUSH AX
  01a2:052e  PUSH word ptr [BP + -0xa]
  01a2:0531  CALL 0x01a2:024e
  01a2:0534  MOV word ptr [BP + -0xe],AX
  01a2:0537  OR AX,AX
  01a2:0539  JNZ 0x01a2:04eb
  01a2:053b  PUSH word ptr [BP + -0x4]
  01a2:053e  PUSH word ptr [BP + -0x6]
  01a2:0541  PUSH word ptr [BP + 0x8]
  01a2:0544  PUSH word ptr [BP + 0x6]
  01a2:0547  PUSH word ptr [BP + -0xc]
  01a2:054a  LES BX,[BP + 0xa]
  01a2:054d  PUSH ES
  01a2:054e  PUSH BX
  01a2:054f  CALL 0x01a2:036f
  01a2:0552  JMP 0x01a2:04eb
  01a2:0554  MOV SP,BP
  01a2:0556  POP BP
  01a2:0557  RET 0xa

FUN_01a2_055a:
  01a2:055a  PUSH BP
  01a2:055b  MOV BP,SP
  01a2:055d  PUSH CX
  01a2:055e  PUSH CX
  01a2:055f  MOV AX,word ptr [BP + 0x10]
  01a2:0562  MOV word ptr [BP + -0x2],AX
  01a2:0565  MOV AX,word ptr [BP + 0xe]
  01a2:0568  MOV word ptr [BP + -0x4],AX
  01a2:056b  CMP word ptr [BP + 0xa],0x0
  01a2:056f  JNZ 0x01a2:05a8
  01a2:0571  MOV CX,word ptr [BP + -0x2]
  01a2:0574  MOV AX,word ptr [BP + -0x4]
  01a2:0577  CMP CX,AX
  01a2:0579  JNC 0x01a2:05df
  01a2:057b  LES BX,[BP + 0x4]
  01a2:057e  PUSH ES
  01a2:057f  PUSH BX
  01a2:0580  PUSH CX
  01a2:0581  PUSH AX
  01a2:0582  CALL 0x01a2:0349
  01a2:0585  CMP word ptr [BP + 0x8],0x0
  01a2:0589  JNZ 0x01a2:05a0
  01a2:058b  LES BX,[BP + 0x4]
  01a2:058e  PUSH ES
  01a2:058f  PUSH BX
  01a2:0590  MOV CX,word ptr [BP + -0x2]
  01a2:0593  MOV AX,word ptr [BP + 0xc]
  01a2:0596  ADD CX,AX
  01a2:0598  PUSH CX
  01a2:0599  ADD AX,word ptr [BP + -0x4]
  01a2:059c  PUSH AX
  01a2:059d  CALL 0x01a2:0349
  01a2:05a0  INC word ptr [BP + -0x2]
  01a2:05a3  DEC word ptr [BP + -0x4]
  01a2:05a6  JMP 0x01a2:0571
  01a2:05a8  MOV CX,word ptr [BP + -0x2]
  01a2:05ab  MOV AX,word ptr [BP + -0x4]
  01a2:05ae  CMP CX,AX
  01a2:05b0  JNC 0x01a2:05df
  01a2:05b2  LES BX,[BP + 0x4]
  01a2:05b5  PUSH ES
  01a2:05b6  PUSH BX
  01a2:05b7  PUSH CX
  01a2:05b8  PUSH AX
  01a2:05b9  CALL 0x01a2:0349
  01a2:05bc  CMP word ptr [BP + 0x8],0x0
  01a2:05c0  JNZ 0x01a2:05d4
  01a2:05c2  LES BX,[BP + 0x4]
  01a2:05c5  PUSH ES
  01a2:05c6  PUSH BX
  01a2:05c7  MOV AX,word ptr [BP + -0x2]
  01a2:05ca  DEC AX
  01a2:05cb  PUSH AX
  01a2:05cc  MOV AX,word ptr [BP + -0x4]
  01a2:05cf  DEC AX
  01a2:05d0  PUSH AX
  01a2:05d1  CALL 0x01a2:0349
  01a2:05d4  MOV AX,word ptr [BP + 0xc]
  01a2:05d7  ADD word ptr [BP + -0x2],AX
  01a2:05da  SUB word ptr [BP + -0x4],AX
  01a2:05dd  JMP 0x01a2:05a8
  01a2:05df  MOV SP,BP
  01a2:05e1  POP BP
  01a2:05e2  RET 0xe

FUN_01a2_05e5:
  01a2:05e5  PUSH BP
  01a2:05e6  MOV BP,SP
  01a2:05e8  SUB SP,0x10
  01a2:05eb  MOV AL,byte ptr [BP + 0x4]
  01a2:05ee  OR AL,AL
  01a2:05f0  JZ 0x01a2:05f6
  01a2:05f2  CMP AL,0x2
  01a2:05f4  JNZ 0x01a2:060b
  01a2:05f6  MOV AX,0x0
  01a2:05f9  MOV word ptr [BP + -0xa],AX
  01a2:05fc  MOV word ptr [BP + -0xc],AX
  01a2:05ff  MOV AX,word ptr [BP + 0x6]
  01a2:0602  MOV word ptr [BP + -0x8],AX
  01a2:0605  DEC AX
  01a2:0606  MUL word ptr [BP + 0x8]
  01a2:0609  JMP 0x01a2:061a
  01a2:060b  MOV AX,0x1
  01a2:060e  MOV word ptr [BP + -0xa],AX
  01a2:0611  MOV word ptr [BP + -0xc],AX
  01a2:0614  MOV AX,0x0
  01a2:0617  MOV word ptr [BP + -0x8],AX
  01a2:061a  MOV word ptr [BP + -0x2],AX
  01a2:061d  LEA AX,[BP + -0x4]
  01a2:0620  PUSH SS
  01a2:0621  PUSH AX
  01a2:0622  LEA AX,[BP + -0x6]
  01a2:0625  PUSH SS
  01a2:0626  PUSH AX
  01a2:0627  LEA AX,[BP + -0x8]
  01a2:062a  PUSH SS
  01a2:062b  PUSH AX
  01a2:062c  LEA AX,[BP + -0x2]
  01a2:062f  PUSH SS
  01a2:0630  PUSH AX
  01a2:0631  PUSH word ptr [BP + 0x6]
  01a2:0634  PUSH word ptr [BP + 0x8]
  01a2:0637  PUSH word ptr [BP + -0xa]
  01a2:063a  LES BX,[BP + 0xa]
  01a2:063d  PUSH ES
  01a2:063e  PUSH BX
  01a2:063f  CALL 0x01a2:006e
  01a2:0642  MOV word ptr [BP + -0x10],AX
  01a2:0645  CMP word ptr [BP + -0x10],0x0
  01a2:0649  JNZ 0x01a2:0680
  01a2:064b  LES BX,[BP + 0xa]
  01a2:064e  PUSH ES
  01a2:064f  PUSH BX
  01a2:0650  PUSH word ptr [BP + -0x4]
  01a2:0653  PUSH word ptr [BP + -0x6]
  01a2:0656  PUSH word ptr [BP + 0x6]
  01a2:0659  PUSH word ptr [BP + 0x8]
  01a2:065c  MOV AX,0x0
  01a2:065f  PUSH AX
  01a2:0660  PUSH word ptr [BP + -0xa]
  01a2:0663  CALL 0x01a2:024e
  01a2:0666  MOV word ptr [BP + -0xe],AX
  01a2:0669  PUSH word ptr [BP + -0x4]
  01a2:066c  PUSH word ptr [BP + -0x6]
  01a2:066f  PUSH word ptr [BP + 0x8]
  01a2:0672  PUSH word ptr [BP + -0xc]
  01a2:0675  PUSH AX
  01a2:0676  LES BX,[BP + 0xa]
  01a2:0679  PUSH ES
  01a2:067a  PUSH BX
  01a2:067b  CALL 0x01a2:055a
  01a2:067e  JMP 0x01a2:061d
  01a2:0680  MOV SP,BP
  01a2:0682  POP BP
  01a2:0683  RET 0xa

FUN_01a2_0686:
  01a2:0686  PUSH BP
  01a2:0687  MOV BP,SP
  01a2:0689  SUB SP,0x18
  01a2:068c  MOV AX,0x0
  01a2:068f  MOV word ptr [BP + -0xe],AX
  01a2:0692  LES BX,[BP + 0x6]
  01a2:0695  MOV CX,word ptr ES:[BX + 0x4]
  01a2:0699  MOV word ptr [BP + -0x6],CX
  01a2:069c  DEC CX
  01a2:069d  MOV word ptr [BP + -0x8],CX
  01a2:06a0  MOV CX,word ptr ES:[BX + 0x6]
  01a2:06a4  MOV word ptr [BP + -0xa],CX
  01a2:06a7  DEC CX
  01a2:06a8  MOV word ptr [BP + -0xc],CX
  01a2:06ab  CMP byte ptr [BP + 0x4],0x0
  01a2:06af  JZ 0x01a2:06b4
  01a2:06b1  JMP 0x01a2:077c
  01a2:06b4  MOV word ptr [BP + -0x4],AX
  01a2:06b7  MOV CX,word ptr [BP + -0x4]
  01a2:06ba  MOV AX,word ptr [BP + -0xc]
  01a2:06bd  CMP CX,AX
  01a2:06bf  JBE 0x01a2:06c4
  01a2:06c1  JMP 0x01a2:0832
  01a2:06c4  SUB AX,CX
  01a2:06c6  MOV word ptr [BP + -0x10],AX
  01a2:06c9  MOV word ptr [BP + -0x2],0x0
  01a2:06ce  MOV AX,word ptr [BP + -0x2]
  01a2:06d1  CMP AX,word ptr [BP + -0x8]
  01a2:06d4  JBE 0x01a2:06d9
  01a2:06d6  JMP 0x01a2:0771
  01a2:06d9  MOV SI,word ptr [BP + -0xe]
  01a2:06dc  SHL SI,0x1
  01a2:06de  LES BX,[BP + 0x6]
  01a2:06e1  MOV AX,word ptr ES:[BX + SI + 0x8]
  01a2:06e5  MOV word ptr [BP + -0x14],AX
  01a2:06e8  AND AX,0x7
  01a2:06eb  MOV byte ptr [BP + -0x17],AL
  01a2:06ee  MOV SI,word ptr [BP + -0x10]
  01a2:06f1  SHL SI,0x1
  01a2:06f3  MOV AX,word ptr [BP + -0x14]
  01a2:06f6  LES BX,[BP + 0xa]
  01a2:06f9  MOV word ptr ES:[BX + SI + 0x8],AX
  01a2:06fd  LEA AX,[BP + -0x14]
  01a2:0700  PUSH SS
  01a2:0701  PUSH AX
  01a2:0702  CALL 0x01a2:0002
  01a2:0705  CMP AL,0xff
  01a2:0707  JNZ 0x01a2:0720
  01a2:0709  MOV AL,0x1
  01a2:070b  CMP byte ptr [BP + -0x17],AL
  01a2:070e  JNZ 0x01a2:0720
  01a2:0710  MOV SI,word ptr [BP + -0x10]
  01a2:0713  SHL SI,0x1
  01a2:0715  LES BX,[BP + 0xa]
  01a2:0718  LEA CX,[BX + SI + 0x8]
  01a2:071b  PUSH ES
  01a2:071c  PUSH CX
  01a2:071d  PUSH AX
  01a2:071e  JMP 0x01a2:0730
  01a2:0720  MOV SI,word ptr [BP + -0x10]
  01a2:0723  SHL SI,0x1
  01a2:0725  LES BX,[BP + 0xa]
  01a2:0728  LEA AX,[BX + SI + 0x8]
  01a2:072b  PUSH ES
  01a2:072c  PUSH AX
  01a2:072d  PUSH word ptr [BP + 0x4]
  01a2:0730  CALLF 0x01a2:002f
  01a2:0735  MOV word ptr [BP + -0x16],AX
  01a2:0738  MOV AX,word ptr [BP + -0x16]
  01a2:073b  CMP AX,-0x1
  01a2:073e  JG 0x01a2:0743
  01a2:0740  JMP 0x01a2:09e5
  01a2:0743  MOV SI,word ptr [BP + -0x10]
  01a2:0746  SHL SI,0x1
  01a2:0748  LES BX,[BP + 0xa]
  01a2:074b  CMP word ptr ES:[BX + SI + 0x8],0x3e0
  01a2:0751  JNZ 0x01a2:0760
  01a2:0753  CMP word ptr [BP + -0x14],0x3e3
  01a2:0758  JZ 0x01a2:0760
  01a2:075a  MOV word ptr ES:[BX + SI + 0x8],0x3e2
  01a2:0760  MOV AX,word ptr [BP + -0xa]
  01a2:0763  ADD word ptr [BP + -0x10],AX
  01a2:0766  INC word ptr [BP + -0xe]
  01a2:0769  INC word ptr [BP + -0x2]
  01a2:076c  JZ 0x01a2:0771
  01a2:076e  JMP 0x01a2:06ce
  01a2:0771  INC word ptr [BP + -0x4]
  01a2:0774  JZ 0x01a2:0779
  01a2:0776  JMP 0x01a2:06b7
  01a2:0779  JMP 0x01a2:0832
  01a2:077c  CMP byte ptr [BP + 0x4],0x1
  01a2:0780  JZ 0x01a2:0785
  01a2:0782  JMP 0x01a2:0857
  01a2:0785  MOV AX,word ptr [BP + -0x8]
  01a2:0788  MUL word ptr [BP + -0xa]
  01a2:078b  MOV word ptr [BP + -0x12],AX
  01a2:078e  MOV word ptr [BP + -0x4],0x0
  01a2:0793  MOV AX,word ptr [BP + -0x4]
  01a2:0796  CMP AX,word ptr [BP + -0xc]
  01a2:0799  JA 0x01a2:0779
  01a2:079b  ADD AX,word ptr [BP + -0x12]
  01a2:079e  MOV word ptr [BP + -0x10],AX
  01a2:07a1  MOV word ptr [BP + -0x2],0x0
  01a2:07a6  MOV AX,word ptr [BP + -0x2]
  01a2:07a9  CMP AX,word ptr [BP + -0x8]
  01a2:07ac  JA 0x01a2:082a
  01a2:07ae  MOV SI,word ptr [BP + -0xe]
  01a2:07b1  SHL SI,0x1
  01a2:07b3  LES BX,[BP + 0x6]
  01a2:07b6  MOV AX,word ptr ES:[BX + SI + 0x8]
  01a2:07ba  MOV word ptr [BP + -0x14],AX
  01a2:07bd  AND AX,0x7
  01a2:07c0  MOV byte ptr [BP + -0x17],AL
  01a2:07c3  MOV SI,word ptr [BP + -0x10]
  01a2:07c6  SHL SI,0x1
  01a2:07c8  MOV AX,word ptr [BP + -0x14]
  01a2:07cb  LES BX,[BP + 0xa]
  01a2:07ce  MOV word ptr ES:[BX + SI + 0x8],AX
  01a2:07d2  LEA AX,[BP + -0x14]
  01a2:07d5  PUSH SS
  01a2:07d6  PUSH AX
  01a2:07d7  CALL 0x01a2:0002
  01a2:07da  CMP AL,0xff
  01a2:07dc  JNZ 0x01a2:07f6
  01a2:07de  CMP byte ptr [BP + -0x17],0x0
  01a2:07e2  JNZ 0x01a2:07f6
  01a2:07e4  MOV SI,word ptr [BP + -0x10]
  01a2:07e7  SHL SI,0x1
  01a2:07e9  LES BX,[BP + 0xa]
  01a2:07ec  LEA AX,[BX + SI + 0x8]
  01a2:07ef  PUSH ES
  01a2:07f0  PUSH AX
  01a2:07f1  MOV AL,0x0
  01a2:07f3  PUSH AX
  01a2:07f4  JMP 0x01a2:0806
  01a2:07f6  MOV SI,word ptr [BP + -0x10]
  01a2:07f9  SHL SI,0x1
  01a2:07fb  LES BX,[BP + 0xa]
  01a2:07fe  LEA AX,[BX + SI + 0x8]
  01a2:0801  PUSH ES
  01a2:0802  PUSH AX
  01a2:0803  PUSH word ptr [BP + 0x4]
  01a2:0806  CALLF 0x01a2:002f
  01a2:080b  MOV word ptr [BP + -0x16],AX
  01a2:080e  MOV AX,word ptr [BP + -0x16]
  01a2:0811  CMP AX,-0x1
  01a2:0814  JG 0x01a2:0819
  01a2:0816  JMP 0x01a2:09e5
  01a2:0819  MOV AX,word ptr [BP + -0xa]
  01a2:081c  SUB word ptr [BP + -0x10],AX
  01a2:081f  INC word ptr [BP + -0xe]
  01a2:0822  INC word ptr [BP + -0x2]
  01a2:0825  JZ 0x01a2:082a
  01a2:0827  JMP 0x01a2:07a6
  01a2:082a  INC word ptr [BP + -0x4]
  01a2:082d  JZ 0x01a2:0832
  01a2:082f  JMP 0x01a2:0793
  01a2:0832  LES BX,[BP + 0xa]
  01a2:0835  LEA AX,[BX + 0x8]
  01a2:0838  PUSH ES
  01a2:0839  PUSH AX
  01a2:083a  PUSH word ptr [BP + -0xa]
  01a2:083d  PUSH word ptr [BP + -0x6]
  01a2:0840  PUSH word ptr [BP + 0x4]
  01a2:0843  CALL 0x01a2:04b3
  01a2:0846  LES BX,[BP + 0xa]
  01a2:0849  LEA AX,[BX + 0x8]
  01a2:084c  PUSH ES
  01a2:084d  PUSH AX
  01a2:084e  PUSH word ptr [BP + -0xa]
  01a2:0851  PUSH word ptr [BP + -0x6]
  01a2:0854  JMP 0x01a2:09dc
  01a2:0857  CMP byte ptr [BP + 0x4],0x2
  01a2:085b  JZ 0x01a2:0860
  01a2:085d  JMP 0x01a2:08f7
  01a2:0860  MOV word ptr [BP + -0x4],0x0
  01a2:0865  MOV AX,word ptr [BP + -0x4]
  01a2:0868  CMP AX,word ptr [BP + -0xc]
  01a2:086b  JBE 0x01a2:0870
  01a2:086d  JMP 0x01a2:09ba
  01a2:0870  MOV AX,word ptr [BP + -0x8]
  01a2:0873  ADD AX,word ptr [BP + -0xe]
  01a2:0876  MOV word ptr [BP + -0x10],AX
  01a2:0879  MOV word ptr [BP + -0x2],0x0
  01a2:087e  MOV AX,word ptr [BP + -0x2]
  01a2:0881  CMP AX,word ptr [BP + -0x8]
  01a2:0884  JA 0x01a2:08ec
  01a2:0886  MOV SI,word ptr [BP + -0xe]
  01a2:0889  SHL SI,0x1
  01a2:088b  LES BX,[BP + 0x6]
  01a2:088e  MOV AX,word ptr ES:[BX + SI + 0x8]
  01a2:0892  MOV word ptr [BP + -0x14],AX
  01a2:0895  AND AX,0x7
  01a2:0898  MOV byte ptr [BP + -0x17],AL
  01a2:089b  MOV SI,word ptr [BP + -0x10]
  01a2:089e  SHL SI,0x1
  01a2:08a0  MOV AX,word ptr [BP + -0x14]
  01a2:08a3  LES BX,[BP + 0xa]
  01a2:08a6  MOV word ptr ES:[BX + SI + 0x8],AX
  01a2:08aa  LEA AX,[BP + -0x14]
  01a2:08ad  PUSH SS
  01a2:08ae  PUSH AX
  01a2:08af  CALL 0x01a2:0002
  01a2:08b2  OR AL,AL
  01a2:08b4  JZ 0x01a2:08c1
  01a2:08b6  MOV AL,byte ptr [BP + -0x17]
  01a2:08b9  OR AL,AL
  01a2:08bb  JZ 0x01a2:08e1
  01a2:08bd  CMP AL,0x1
  01a2:08bf  JZ 0x01a2:08e1
  01a2:08c1  MOV SI,word ptr [BP + -0x10]
  01a2:08c4  SHL SI,0x1
  01a2:08c6  LES BX,[BP + 0xa]
  01a2:08c9  LEA AX,[BX + SI + 0x8]
  01a2:08cc  PUSH ES
  01a2:08cd  PUSH AX
  01a2:08ce  PUSH word ptr [BP + 0x4]
  01a2:08d1  CALLF 0x01a2:002f
  01a2:08d6  MOV word ptr [BP + -0x16],AX
  01a2:08d9  CMP AX,-0x1
  01a2:08dc  JG 0x01a2:08e1
  01a2:08de  JMP 0x01a2:09e5
  01a2:08e1  DEC word ptr [BP + -0x10]
  01a2:08e4  INC word ptr [BP + -0xe]
  01a2:08e7  INC word ptr [BP + -0x2]
  01a2:08ea  JNZ 0x01a2:087e
  01a2:08ec  INC word ptr [BP + -0x4]
  01a2:08ef  JZ 0x01a2:08f4
  01a2:08f1  JMP 0x01a2:0865
  01a2:08f4  JMP 0x01a2:09ba
  01a2:08f7  CMP byte ptr [BP + 0x4],0x3
  01a2:08fb  JZ 0x01a2:0900
  01a2:08fd  JMP 0x01a2:09e5
  01a2:0900  MOV AX,word ptr [BP + -0x6]
  01a2:0903  MUL word ptr [BP + -0xc]
  01a2:0906  MOV word ptr [BP + -0x12],AX
  01a2:0909  MOV word ptr [BP + -0x4],0x0
  01a2:090e  MOV AX,word ptr [BP + -0x4]
  01a2:0911  CMP AX,word ptr [BP + -0xc]
  01a2:0914  JA 0x01a2:08f4
  01a2:0916  MOV AX,word ptr [BP + -0x12]
  01a2:0919  SUB AX,word ptr [BP + -0xe]
  01a2:091c  MOV word ptr [BP + -0x10],AX
  01a2:091f  MOV word ptr [BP + -0x2],0x0
  01a2:0924  MOV AX,word ptr [BP + -0x2]
  01a2:0927  CMP AX,word ptr [BP + -0x8]
  01a2:092a  JBE 0x01a2:092f
  01a2:092c  JMP 0x01a2:09b2
  01a2:092f  MOV SI,word ptr [BP + -0xe]
  01a2:0932  SHL SI,0x1
  01a2:0934  LES BX,[BP + 0x6]
  01a2:0937  MOV AX,word ptr ES:[BX + SI + 0x8]
  01a2:093b  MOV word ptr [BP + -0x14],AX
  01a2:093e  AND AX,0x7
  01a2:0941  MOV byte ptr [BP + -0x17],AL
  01a2:0944  MOV SI,word ptr [BP + -0x10]
  01a2:0947  SHL SI,0x1
  01a2:0949  MOV AX,word ptr [BP + -0x14]
  01a2:094c  LES BX,[BP + 0xa]
  01a2:094f  MOV word ptr ES:[BX + SI + 0x8],AX
  01a2:0953  LEA AX,[BP + -0x14]
  01a2:0956  PUSH SS
  01a2:0957  PUSH AX
  01a2:0958  CALL 0x01a2:0002
  01a2:095b  OR AL,AL
  01a2:095d  JZ 0x01a2:096a
  01a2:095f  MOV AL,byte ptr [BP + -0x17]
  01a2:0962  OR AL,AL
  01a2:0964  JZ 0x01a2:0987
  01a2:0966  CMP AL,0x1
  01a2:0968  JZ 0x01a2:0987
  01a2:096a  MOV SI,word ptr [BP + -0x10]
  01a2:096d  SHL SI,0x1
  01a2:096f  LES BX,[BP + 0xa]
  01a2:0972  LEA AX,[BX + SI + 0x8]
  01a2:0975  PUSH ES
  01a2:0976  PUSH AX
  01a2:0977  PUSH word ptr [BP + 0x4]
  01a2:097a  CALLF 0x01a2:002f
  01a2:097f  MOV word ptr [BP + -0x16],AX
  01a2:0982  CMP AX,-0x1
  01a2:0985  JLE 0x01a2:09e5
  01a2:0987  MOV SI,word ptr [BP + -0x10]
  01a2:098a  SHL SI,0x1
  01a2:098c  LES BX,[BP + 0xa]
  01a2:098f  CMP word ptr ES:[BX + SI + 0x8],0x3e0
  01a2:0995  JNZ 0x01a2:09a4
  01a2:0997  CMP word ptr [BP + -0x14],0x3e3
  01a2:099c  JZ 0x01a2:09a4
  01a2:099e  MOV word ptr ES:[BX + SI + 0x8],0x3e2
  01a2:09a4  INC word ptr [BP + -0x10]
  01a2:09a7  INC word ptr [BP + -0xe]
  01a2:09aa  INC word ptr [BP + -0x2]
  01a2:09ad  JZ 0x01a2:09b2
  01a2:09af  JMP 0x01a2:0924
  01a2:09b2  INC word ptr [BP + -0x4]
  01a2:09b5  JZ 0x01a2:09ba
  01a2:09b7  JMP 0x01a2:090e
  01a2:09ba  LES BX,[BP + 0xa]
  01a2:09bd  LEA AX,[BX + 0x8]
  01a2:09c0  PUSH ES
  01a2:09c1  PUSH AX
  01a2:09c2  PUSH word ptr [BP + -0x6]
  01a2:09c5  PUSH word ptr [BP + -0xa]
  01a2:09c8  PUSH word ptr [BP + 0x4]
  01a2:09cb  CALL 0x01a2:04b3
  01a2:09ce  LES BX,[BP + 0xa]
  01a2:09d1  LEA AX,[BX + 0x8]
  01a2:09d4  PUSH ES
  01a2:09d5  PUSH AX
  01a2:09d6  PUSH word ptr [BP + -0x6]
  01a2:09d9  PUSH word ptr [BP + -0xa]
  01a2:09dc  PUSH word ptr [BP + 0x4]
  01a2:09df  CALL 0x01a2:05e5
  01a2:09e2  MOV AX,0x2
  01a2:09e5  MOV SP,BP
  01a2:09e7  POP BP
  01a2:09e8  RET 0xa

DEOB12_31_DEC_84_09eb:
  01a2:09eb  PUSH DS
  01a2:09ec  MOV DS,word ptr CS:[0x0]
  01a2:09f1  PUSH BP
  01a2:09f2  MOV BP,SP
  01a2:09f4  MOV AL,byte ptr [BP + 0x8]
  01a2:09f7  CMP AL,0x1
  01a2:09f9  JZ 0x01a2:09ff
  01a2:09fb  OR AL,AL
  01a2:09fd  JNZ 0x01a2:0a1a
  01a2:09ff  LES BX,[BP + 0xa]
  01a2:0a02  MOV AX,word ptr ES:[BX + 0x6]
  01a2:0a06  LES SI,[BP + 0xe]
  01a2:0a09  MOV word ptr ES:[SI + 0x4],AX
  01a2:0a0d  PUSH ES
  01a2:0a0e  LES BX,[BP + 0xa]
  01a2:0a11  MOV AX,word ptr ES:[BX + 0x4]
  01a2:0a15  POP ES
  01a2:0a16  MOV word ptr ES:[SI + 0x6],AX
  01a2:0a1a  LES BX,[BP + 0xe]
  01a2:0a1d  CMP byte ptr ES:[BX + 0x3],0x4
  01a2:0a22  JBE 0x01a2:0a29
  01a2:0a24  MOV AX,0xfe61
  01a2:0a27  JMP 0x01a2:0a78
  01a2:0a29  LES BX,[BP + 0xe]
  01a2:0a2c  MOV AL,byte ptr ES:[BX + 0x3]
  01a2:0a30  CMP AL,0x3
  01a2:0a32  JZ 0x01a2:0a38
  01a2:0a34  CMP AL,0x4
  01a2:0a36  JNZ 0x01a2:0a4a
  01a2:0a38  LES BX,[BP + 0xe]
  01a2:0a3b  PUSH ES
  01a2:0a3c  PUSH BX
  01a2:0a3d  LES BX,[BP + 0xa]
  01a2:0a40  PUSH ES
  01a2:0a41  PUSH BX
  01a2:0a42  PUSH word ptr [BP + 0x8]
  01a2:0a45  CALL 0x01a2:0686
  01a2:0a48  JMP 0x01a2:0a78
  01a2:0a4a  MOV AL,byte ptr [BP + 0x8]
  01a2:0a4d  CMP AL,0x1
  01a2:0a4f  JZ 0x01a2:0a55
  01a2:0a51  OR AL,AL
  01a2:0a53  JNZ 0x01a2:0a75
  01a2:0a55  LES BX,[BP + 0xe]
  01a2:0a58  CMP byte ptr ES:[BX + 0x3],0x1
  01a2:0a5d  JNZ 0x01a2:0a66
  01a2:0a5f  MOV byte ptr ES:[BX + 0x3],0x2
  01a2:0a64  JMP 0x01a2:0a75
  01a2:0a66  LES BX,[BP + 0xe]
  01a2:0a69  CMP byte ptr ES:[BX + 0x3],0x2
  01a2:0a6e  JNZ 0x01a2:0a75
  01a2:0a70  MOV byte ptr ES:[BX + 0x3],0x1
  01a2:0a75  MOV AX,0x2
  01a2:0a78  POP BP
  01a2:0a79  POP DS
  01a2:0a7a  RETF 0xa

FUN_01a2_0a7d:
  01a2:0a7d  PUSH BP
  01a2:0a7e  MOV BP,SP
  01a2:0a80  MOV BL,byte ptr [BP + 0x4]
  01a2:0a83  MOV BH,0x0
  01a2:0a85  SHL BX,0x1
  01a2:0a87  SHL BX,0x1
  01a2:0a89  MOV AL,byte ptr [BP + 0x6]
  01a2:0a8c  MOV AH,0x0
  01a2:0a8e  ADD BX,AX
  01a2:0a90  MOV AL,byte ptr [BX + 0x0]
  01a2:0a93  POP BP
  01a2:0a94  RET 0x4

FUN_01a2_0a97:
  01a2:0a97  PUSH BP
  01a2:0a98  MOV BP,SP
  01a2:0a9a  SUB SP,0x6
  01a2:0a9d  MOV AX,word ptr [BP + 0x6]
  01a2:0aa0  ADD AX,0x4
  01a2:0aa3  MOV CX,word ptr [BP + 0x8]
  01a2:0aa6  MOV word ptr [BP + -0x4],AX
  01a2:0aa9  MOV word ptr [BP + -0x2],CX
  01a2:0aac  CMP byte ptr [BP + 0x4],0x3
  01a2:0ab0  JA 0x01a2:0ad3
  01a2:0ab2  LES BX,[BP + -0x4]
  01a2:0ab5  CMP byte ptr ES:[BX],0x3
  01a2:0ab9  JA 0x01a2:0ad3
  01a2:0abb  LES BX,[BP + -0x4]
  01a2:0abe  PUSH word ptr ES:[BX]
  01a2:0ac1  PUSH word ptr [BP + 0x4]
  01a2:0ac4  CALL 0x01a2:0a7d
  01a2:0ac7  MOV byte ptr [BP + -0x5],AL
  01a2:0aca  LES BX,[BP + -0x4]
  01a2:0acd  CMP byte ptr ES:[BX],0x4
  01a2:0ad1  JBE 0x01a2:0ad8
  01a2:0ad3  MOV AX,0xfe61
  01a2:0ad6  JMP 0x01a2:0b0f
  01a2:0ad8  LES BX,[BP + -0x4]
  01a2:0adb  CMP byte ptr ES:[BX],0x4
  01a2:0adf  JNZ 0x01a2:0ae6
  01a2:0ae1  MOV AX,0x2
  01a2:0ae4  JMP 0x01a2:0b0f
  01a2:0ae6  LES BX,[BP + -0x4]
  01a2:0ae9  PUSH word ptr ES:[BX]
  01a2:0aec  PUSH word ptr [BP + 0x4]
  01a2:0aef  CALL 0x01a2:0a7d
  01a2:0af2  LES BX,[BP + -0x4]
  01a2:0af5  MOV byte ptr ES:[BX],AL
  01a2:0af8  CMP byte ptr [BP + -0x5],0x3
  01a2:0afc  JBE 0x01a2:0b03
  01a2:0afe  MOV AX,0xfe60
  01a2:0b01  JMP 0x01a2:0b0f
  01a2:0b03  LES BX,[BP + -0x4]
  01a2:0b06  CMP byte ptr ES:[BX],0x3
  01a2:0b0a  JBE 0x01a2:0b15
  01a2:0b0c  MOV AX,0xfe5f
  01a2:0b0f  MOV SP,BP
  01a2:0b11  POP BP
  01a2:0b12  RET 0x6
  01a2:0b15  PUSH word ptr [BP + -0x5]
  01a2:0b18  LES BX,[BP + -0x4]
  01a2:0b1b  PUSH word ptr ES:[BX]
  01a2:0b1e  CALLF 0x01e0:0002
  01a2:0b23  LES BX,[BP + -0x4]
  01a2:0b26  MOV byte ptr ES:[BX + 0x3],AL
  01a2:0b2a  MOV AL,byte ptr ES:[BX]
  01a2:0b2d  MOV byte ptr [BP + -0x5],AL
  01a2:0b30  MOV AX,word ptr [BP + -0x4]
  01a2:0b33  ADD AX,0x4
  01a2:0b36  MOV CX,word ptr [BP + -0x2]
  01a2:0b39  MOV word ptr [BP + -0x4],AX
  01a2:0b3c  MOV word ptr [BP + -0x2],CX
  01a2:0b3f  JMP 0x01a2:0aca

FUN_01a2_0b41:
  01a2:0b41  PUSH BP
  01a2:0b42  MOV BP,SP
  01a2:0b44  PUSH CX
  01a2:0b45  MOV AL,byte ptr [BP + 0x4]
  01a2:0b48  CMP AL,0x1
  01a2:0b4a  JZ 0x01a2:0b50
  01a2:0b4c  OR AL,AL
  01a2:0b4e  JNZ 0x01a2:0b66
  01a2:0b50  LES BX,[BP + 0x6]
  01a2:0b53  MOV AX,word ptr ES:[BX + 0x3]
  01a2:0b57  MOV word ptr [BP + -0x2],AX
  01a2:0b5a  MOV CX,word ptr ES:[BX + 0x5]
  01a2:0b5e  MOV word ptr ES:[BX + 0x3],CX
  01a2:0b62  MOV word ptr ES:[BX + 0x5],AX
  01a2:0b66  MOV SP,BP
  01a2:0b68  POP BP
  01a2:0b69  RET 0x6

DEOB12_31_DEC_84_0b6c:
  01a2:0b6c  PUSH DS
  01a2:0b6d  MOV DS,word ptr CS:[0x0]
  01a2:0b72  PUSH BP
  01a2:0b73  MOV BP,SP
  01a2:0b75  PUSH CX
  01a2:0b76  MOV BL,byte ptr [BP + 0x10]
  01a2:0b79  MOV BH,0x0
  01a2:0b7b  SHL BX,0x1
  01a2:0b7d  JMP word ptr CS:[BX + 0xb82]
  01a2:0b8a  LES BX,[BP + 0x12]
  01a2:0b8d  MOV AX,word ptr ES:[BX]
  01a2:0b90  MOV word ptr [BP + -0x2],AX
  01a2:0b93  MOV CX,word ptr [BP + 0xe]
  01a2:0b96  SUB CX,word ptr ES:[BX + 0x2]
  01a2:0b9a  SUB CX,word ptr [BP + 0xa]
  01a2:0b9d  MOV word ptr ES:[BX],CX
  01a2:0ba0  JMP 0x01a2:0bd9
  01a2:0ba2  LES BX,[BP + 0x12]
  01a2:0ba5  MOV AX,word ptr ES:[BX + 0x2]
  01a2:0ba9  MOV word ptr [BP + -0x2],AX
  01a2:0bac  MOV CX,word ptr [BP + 0xc]
  01a2:0baf  SUB CX,word ptr ES:[BX]
  01a2:0bb2  SUB CX,word ptr [BP + 0x8]
  01a2:0bb5  MOV word ptr ES:[BX + 0x2],CX
  01a2:0bb9  JMP 0x01a2:0bc7
  01a2:0bbb  MOV AX,word ptr [BP + 0xc]
  01a2:0bbe  LES BX,[BP + 0x12]
  01a2:0bc1  SUB AX,word ptr ES:[BX]
  01a2:0bc4  SUB AX,word ptr [BP + 0x8]
  01a2:0bc7  MOV word ptr ES:[BX],AX
  01a2:0bca  JMP 0x01a2:0bdd
  01a2:0bcc  MOV AX,word ptr [BP + 0xe]
  01a2:0bcf  LES BX,[BP + 0x12]
  01a2:0bd2  SUB AX,word ptr ES:[BX + 0x2]
  01a2:0bd6  SUB AX,word ptr [BP + 0xa]
  01a2:0bd9  MOV word ptr ES:[BX + 0x2],AX
  01a2:0bdd  MOV SP,BP
  01a2:0bdf  POP BP
  01a2:0be0  POP DS
  01a2:0be1  RETF 0xe

DEOB12_31_DEC_84_0be4:
  01a2:0be4  PUSH DS
  01a2:0be5  MOV DS,word ptr CS:[0x0]
  01a2:0bea  PUSH BP
  01a2:0beb  MOV BP,SP
  01a2:0bed  SUB SP,0x8
  01a2:0bf0  LES BX,[BP + 0x12]
  01a2:0bf3  MOV AX,word ptr ES:[BX]
  01a2:0bf6  LES SI,[BP + 0x8]
  01a2:0bf9  SUB AX,word ptr ES:[SI]
  01a2:0bfc  MOV word ptr [BP + -0x2],AX
  01a2:0bff  PUSH ES
  01a2:0c00  LES BX,[BP + 0x12]
  01a2:0c03  MOV AX,word ptr ES:[BX + 0x2]
  01a2:0c07  POP ES
  01a2:0c08  SUB AX,word ptr ES:[SI + 0x2]
  01a2:0c0c  MOV word ptr [BP + -0x4],AX
  01a2:0c0f  MOV BL,byte ptr [BP + 0x10]
  01a2:0c12  MOV BH,0x0
  01a2:0c14  SHL BX,0x1
  01a2:0c16  JMP word ptr CS:[BX + 0xc1b]
  01a2:0c23  LES BX,[BP + 0x12]
  01a2:0c26  MOV AX,word ptr ES:[BX]
  01a2:0c29  MOV CX,word ptr [BP + -0x2]
  01a2:0c2c  SUB AX,CX
  01a2:0c2e  MOV DX,word ptr [BP + -0x4]
  01a2:0c31  SUB AX,DX
  01a2:0c33  SUB AX,word ptr [BP + 0xe]
  01a2:0c36  INC AX
  01a2:0c37  MOV word ptr [BP + -0x6],AX
  01a2:0c3a  MOV SI,word ptr ES:[BX + 0x2]
  01a2:0c3e  SUB SI,DX
  01a2:0c40  ADD SI,CX
  01a2:0c42  JMP 0x01a2:0c63
  01a2:0c44  LES BX,[BP + 0x12]
  01a2:0c47  MOV AX,word ptr ES:[BX]
  01a2:0c4a  MOV CX,word ptr [BP + -0x2]
  01a2:0c4d  SUB AX,CX
  01a2:0c4f  MOV DX,word ptr [BP + -0x4]
  01a2:0c52  ADD AX,DX
  01a2:0c54  MOV word ptr [BP + -0x6],AX
  01a2:0c57  MOV SI,word ptr ES:[BX + 0x2]
  01a2:0c5b  SUB SI,CX
  01a2:0c5d  SUB SI,DX
  01a2:0c5f  SUB SI,word ptr [BP + 0xc]
  01a2:0c62  INC SI
  01a2:0c63  MOV word ptr [BP + -0x8],SI
  01a2:0c66  MOV word ptr ES:[BX],AX
  01a2:0c69  MOV word ptr ES:[BX + 0x2],SI
  01a2:0c6d  OR AX,AX
  01a2:0c6f  JL 0x01a2:0ca9
  01a2:0c71  OR SI,SI
  01a2:0c73  JMP 0x01a2:0ca7
  01a2:0c75  MOV AX,word ptr [BP + -0x2]
  01a2:0c78  SHL AX,0x1
  01a2:0c7a  LES BX,[BP + 0x12]
  01a2:0c7d  MOV CX,word ptr ES:[BX]
  01a2:0c80  SUB CX,AX
  01a2:0c82  SUB CX,word ptr [BP + 0xc]
  01a2:0c85  INC CX
  01a2:0c86  MOV word ptr [BP + -0x6],CX
  01a2:0c89  MOV word ptr ES:[BX],CX
  01a2:0c8c  JMP 0x01a2:0ca7
  01a2:0c8e  MOV AX,word ptr [BP + -0x4]
  01a2:0c91  SHL AX,0x1
  01a2:0c93  LES BX,[BP + 0x12]
  01a2:0c96  MOV CX,word ptr ES:[BX + 0x2]
  01a2:0c9a  SUB CX,AX
  01a2:0c9c  SUB CX,word ptr [BP + 0xe]
  01a2:0c9f  INC CX
  01a2:0ca0  MOV word ptr [BP + -0x8],CX
  01a2:0ca3  MOV word ptr ES:[BX + 0x2],CX
  01a2:0ca7  JGE 0x01a2:0cae
  01a2:0ca9  MOV AX,0xfda8
  01a2:0cac  JMP 0x01a2:0cb1
  01a2:0cae  MOV AX,0x2
  01a2:0cb1  MOV SP,BP
  01a2:0cb3  POP BP
  01a2:0cb4  POP DS
  01a2:0cb5  RETF 0xe

DEOB12_31_DEC_84_0cb8:
  01a2:0cb8  PUSH DS
  01a2:0cb9  MOV DS,word ptr CS:[0x0]
  01a2:0cbe  PUSH BP
  01a2:0cbf  MOV BP,SP
  01a2:0cc1  SUB SP,0x20
  01a2:0cc4  MOV word ptr [BP + -0x20],0x2
  01a2:0cc9  CMP byte ptr [BP + 0xc],0x3
  01a2:0ccd  JA 0x01a2:0d2e
  01a2:0ccf  LES AX,[BP + 0x12]
  01a2:0cd2  MOV DI,ES
  01a2:0cd4  OR DI,AX
  01a2:0cd6  JZ 0x01a2:0cff
  01a2:0cd8  LES CX,[BP + 0xe]
  01a2:0cdb  MOV AX,ES
  01a2:0cdd  OR AX,CX
  01a2:0cdf  JZ 0x01a2:0cff
  01a2:0ce1  LES BX,[BP + 0x12]
  01a2:0ce4  LEA AX,[BX + 0xa]
  01a2:0ce7  PUSH ES
  01a2:0ce8  PUSH AX
  01a2:0ce9  PUSH word ptr [BP + 0xc]
  01a2:0cec  PUSH word ptr [BP + 0x8]
  01a2:0cef  PUSH word ptr [BP + 0xa]
  01a2:0cf2  LES BX,[BP + 0xe]
  01a2:0cf5  PUSH ES
  01a2:0cf6  PUSH BX
  01a2:0cf7  CALLF 0x01a2:0be4
  01a2:0cfc  MOV word ptr [BP + -0x20],AX
  01a2:0cff  MOV AX,word ptr [BP + -0x20]
  01a2:0d02  CMP AX,-0x1
  01a2:0d05  JLE 0x01a2:0d31
  01a2:0d07  MOV AX,word ptr [BP + 0x16]
  01a2:0d0a  MOV CX,0x3
  01a2:0d0d  ADD AX,CX
  01a2:0d0f  MOV DX,word ptr [BP + 0x18]
  01a2:0d12  MOV word ptr [BP + -0x18],AX
  01a2:0d15  MOV word ptr [BP + -0x16],DX
  01a2:0d18  ADD CX,word ptr [BP + 0x1a]
  01a2:0d1b  MOV AX,word ptr [BP + 0x1c]
  01a2:0d1e  MOV word ptr [BP + -0x1c],CX
  01a2:0d21  MOV word ptr [BP + -0x1a],AX
  01a2:0d24  LES BX,[BP + -0x18]
  01a2:0d27  CMP byte ptr ES:[BX + 0x4],0x5
  01a2:0d2c  JBE 0x01a2:0d34
  01a2:0d2e  MOV AX,0xfe61
  01a2:0d31  JMP 0x01a2:0e37
  01a2:0d34  LES BX,[BP + -0x18]
  01a2:0d37  MOV BL,byte ptr ES:[BX + 0x4]
  01a2:0d3b  MOV BH,0x0
  01a2:0d3d  SHL BX,0x1
  01a2:0d3f  JMP word ptr CS:[BX + 0xd44]
  01a2:0d50  LES AX,[BP + -0x18]
  01a2:0d53  MOV word ptr [BP + -0x4],AX
  01a2:0d56  MOV word ptr [BP + -0x2],ES
  01a2:0d59  PUSH ES
  01a2:0d5a  PUSH AX
  01a2:0d5b  PUSH word ptr [BP + 0xc]
  01a2:0d5e  PUSH word ptr [BP + 0x8]
  01a2:0d61  PUSH word ptr [BP + 0xa]
  01a2:0d64  MOV BX,AX
  01a2:0d66  PUSH word ptr ES:[BX + 0xa]
  01a2:0d6a  PUSH word ptr ES:[BX + 0x8]
  01a2:0d6e  CALLF 0x01a2:0b6c
  01a2:0d73  LES BX,[BP + -0x4]
  01a2:0d76  LEA AX,[BX + 0x4]
  01a2:0d79  PUSH ES
  01a2:0d7a  PUSH AX
  01a2:0d7b  LES BX,[BP + -0x1c]
  01a2:0d7e  LEA AX,[BX + 0x4]
  01a2:0d81  PUSH ES
  01a2:0d82  PUSH AX
  01a2:0d83  PUSH word ptr [BP + 0xc]
  01a2:0d86  CALLF 0x01a2:09eb
  01a2:0d8b  MOV word ptr [BP + -0x20],AX
  01a2:0d8e  CMP AX,0x2
  01a2:0d91  JL 0x01a2:0d31
  01a2:0d93  LES BX,[BP + -0x4]
  01a2:0d96  MOV AX,word ptr ES:[BX + 0x5]
  01a2:0d9a  JMP 0x01a2:0e11
  01a2:0d9c  LES AX,[BP + -0x18]
  01a2:0d9f  MOV word ptr [BP + -0xc],AX
  01a2:0da2  MOV word ptr [BP + -0xa],ES
  01a2:0da5  PUSH ES
  01a2:0da6  PUSH AX
  01a2:0da7  PUSH word ptr [BP + 0xc]
  01a2:0daa  PUSH word ptr [BP + 0x8]
  01a2:0dad  PUSH word ptr [BP + 0xa]
  01a2:0db0  MOV AX,0x1
  01a2:0db3  PUSH AX
  01a2:0db4  PUSH AX
  01a2:0db5  CALLF 0x01a2:0b6c
  01a2:0dba  LES BX,[BP + -0xc]
  01a2:0dbd  LEA AX,[BX + 0x4]
  01a2:0dc0  PUSH ES
  01a2:0dc1  PUSH AX
  01a2:0dc2  PUSH word ptr [BP + 0xc]
  01a2:0dc5  CALL 0x01a2:0a97
  01a2:0dc8  MOV word ptr [BP + -0x20],AX
  01a2:0dcb  CMP AX,0x2
  01a2:0dce  JL 0x01a2:0e37
  01a2:0dd0  LES BX,[BP + -0xc]
  01a2:0dd3  MOV AX,word ptr ES:[BX + 0x5]
  01a2:0dd7  JMP 0x01a2:0e11
  01a2:0dd9  LES AX,[BP + -0x18]
  01a2:0ddc  MOV word ptr [BP + -0x8],AX
  01a2:0ddf  MOV word ptr [BP + -0x6],ES
  01a2:0de2  PUSH ES
  01a2:0de3  PUSH AX
  01a2:0de4  PUSH word ptr [BP + 0xc]
  01a2:0de7  PUSH word ptr [BP + 0x8]
  01a2:0dea  PUSH word ptr [BP + 0xa]
  01a2:0ded  MOV BX,AX
  01a2:0def  PUSH word ptr ES:[BX + 0x9]
  01a2:0df3  PUSH word ptr ES:[BX + 0x7]
  01a2:0df7  CALLF 0x01a2:0b6c
  01a2:0dfc  LES BX,[BP + -0x8]
  01a2:0dff  LEA AX,[BX + 0x4]
  01a2:0e02  PUSH ES
  01a2:0e03  PUSH AX
  01a2:0e04  PUSH word ptr [BP + 0xc]
  01a2:0e07  CALL 0x01a2:0b41
  01a2:0e0a  LES BX,[BP + -0x8]
  01a2:0e0d  MOV AX,word ptr ES:[BX + 0x5]
  01a2:0e11  MOV word ptr [BP + -0x1e],AX
  01a2:0e14  MOV CX,word ptr [BP + -0x18]
  01a2:0e17  MOV AX,word ptr [BP + -0x1e]
  01a2:0e1a  ADD CX,AX
  01a2:0e1c  MOV DX,word ptr [BP + -0x16]
  01a2:0e1f  MOV word ptr [BP + -0x18],CX
  01a2:0e22  MOV word ptr [BP + -0x16],DX
  01a2:0e25  ADD AX,word ptr [BP + -0x1c]
  01a2:0e28  MOV CX,word ptr [BP + -0x1a]
  01a2:0e2b  MOV word ptr [BP + -0x1c],AX
  01a2:0e2e  MOV word ptr [BP + -0x1a],CX
  01a2:0e31  JMP 0x01a2:0d24
  01a2:0e34  MOV AX,0x2
  01a2:0e37  MOV SP,BP
  01a2:0e39  POP BP
  01a2:0e3a  POP DS
  01a2:0e3b  RETF 0x16

DEOB12_31_DEC_84_0e3e:
  01a2:0e3e  PUSH DS
  01a2:0e3f  MOV DS,word ptr CS:[0x0]
  01a2:0e44  PUSH BP
  01a2:0e45  MOV BP,SP
  01a2:0e47  SUB SP,0x2c
  01a2:0e4a  MOV AX,word ptr [BP + 0x16]
  01a2:0e4d  LES BX,[BP + 0x16]
  01a2:0e50  ADD AX,word ptr ES:[BX + 0x1]
  01a2:0e54  MOV CX,word ptr [BP + 0x18]
  01a2:0e57  MOV word ptr [BP + -0x8],AX
  01a2:0e5a  MOV word ptr [BP + -0x6],CX
  01a2:0e5d  LES BX,[BP + 0x12]
  01a2:0e60  MOV CX,word ptr ES:[BX + 0x1]
  01a2:0e64  MOV AX,word ptr [BP + 0xe]
  01a2:0e67  ADD AX,CX
  01a2:0e69  MOV DX,word ptr [BP + 0x10]
  01a2:0e6c  MOV word ptr [BP + -0x4],AX
  01a2:0e6f  MOV word ptr [BP + -0x2],DX
  01a2:0e72  ADD CX,0xc
  01a2:0e75  MOV SI,BX
  01a2:0e77  PUSH ES
  01a2:0e78  LES DI,[BP + 0xe]
  01a2:0e7b  PUSH DS
  01a2:0e7c  MOV DS,word ptr [BP + -0x2e]
  01a2:0e7f  CLD
  01a2:0e80  MOVSB.REP ES:DI,SI
  01a2:0e82  POP DS
  01a2:0e83  POP CX
  01a2:0e84  LES BX,[BP + 0x12]
  01a2:0e87  PUSH ES
  01a2:0e88  PUSH BX
  01a2:0e89  LES BX,[BP + 0xe]
  01a2:0e8c  PUSH ES
  01a2:0e8d  PUSH BX
  01a2:0e8e  LES BX,[BP + -0x8]
  01a2:0e91  PUSH ES
  01a2:0e92  PUSH BX
  01a2:0e93  LES BX,[BP + 0x8]
  01a2:0e96  PUSH ES
  01a2:0e97  PUSH BX
  01a2:0e98  PUSH word ptr [BP + 0xc]
  01a2:0e9b  LES BX,[BP + -0x4]
  01a2:0e9e  PUSH word ptr ES:[BX + 0x2]
  01a2:0ea2  PUSH word ptr ES:[BX]
  01a2:0ea5  CALLF 0x01a2:0cb8
  01a2:0eaa  MOV word ptr [BP + -0x16],AX
  01a2:0ead  CMP AX,-0x1
  01a2:0eb0  JG 0x01a2:0eb5
  01a2:0eb2  JMP 0x01a2:1053
  01a2:0eb5  LES BX,[BP + -0x4]
  01a2:0eb8  LEA AX,[BX + 0x8]
  01a2:0ebb  PUSH ES
  01a2:0ebc  PUSH AX
  01a2:0ebd  PUSH word ptr [BP + 0xc]
  01a2:0ec0  LES BX,[BP + -0x4]
  01a2:0ec3  PUSH word ptr ES:[BX]
  01a2:0ec6  PUSH word ptr ES:[BX + 0x2]
  01a2:0eca  MOV AX,0x1
  01a2:0ecd  PUSH AX
  01a2:0ece  PUSH AX
  01a2:0ecf  CALLF 0x01a2:0b6c
  01a2:0ed4  MOV AL,byte ptr [BP + 0xc]
  01a2:0ed7  CMP AL,0x1
  01a2:0ed9  JZ 0x01a2:0edf
  01a2:0edb  OR AL,AL
  01a2:0edd  JNZ 0x01a2:0ef3
  01a2:0edf  LES BX,[BP + -0x4]
  01a2:0ee2  MOV AX,word ptr ES:[BX]
  01a2:0ee5  MOV word ptr [BP + -0x1a],AX
  01a2:0ee8  MOV CX,word ptr ES:[BX + 0x2]
  01a2:0eec  MOV word ptr ES:[BX],CX
  01a2:0eef  MOV word ptr ES:[BX + 0x2],AX
  01a2:0ef3  LES BX,[BP + 0x16]
  01a2:0ef6  MOV AX,word ptr ES:[BX + 0x6]
  01a2:0efa  SUB AX,word ptr ES:[BX + 0x1]
  01a2:0efe  MOV CX,0x12
  01a2:0f01  SUB AX,CX
  01a2:0f03  MOV word ptr [BP + -0x18],AX
  01a2:0f06  ADD CX,word ptr [BP + -0x8]
  01a2:0f09  MOV AX,word ptr [BP + -0x6]
  01a2:0f0c  MOV word ptr [BP + -0xc],CX
  01a2:0f0f  MOV word ptr [BP + -0xa],AX
  01a2:0f12  CMP word ptr [BP + -0x18],0x0
  01a2:0f16  JNZ 0x01a2:0f1b
  01a2:0f18  JMP 0x01a2:1007
  01a2:0f1b  LES BX,[BP + -0xc]
  01a2:0f1e  MOV AL,byte ptr ES:[BX + 0x3]
  01a2:0f22  CMP AL,0x2
  01a2:0f24  JZ 0x01a2:0f31
  01a2:0f26  CMP AL,0x3
  01a2:0f28  JZ 0x01a2:0f31
  01a2:0f2a  CMP AL,0x7
  01a2:0f2c  JZ 0x01a2:0f31
  01a2:0f2e  JMP 0x01a2:0fd1
  01a2:0f31  MOV AX,word ptr [BP + -0xc]
  01a2:0f34  ADD AX,0xe
  01a2:0f37  MOV CX,word ptr [BP + -0xa]
  01a2:0f3a  MOV word ptr [BP + -0x10],AX
  01a2:0f3d  MOV word ptr [BP + -0xe],CX
  01a2:0f40  LES BX,[BP + -0xc]
  01a2:0f43  LEA DX,[BX + 0xa]
  01a2:0f46  PUSH ES
  01a2:0f47  PUSH DX
  01a2:0f48  PUSH word ptr [BP + 0xc]
  01a2:0f4b  MOV BX,AX
  01a2:0f4d  MOV CX,ES
  01a2:0f4f  PUSH word ptr ES:[BX + 0x6]
  01a2:0f53  MOV SI,AX
  01a2:0f55  PUSH word ptr ES:[SI + 0x4]
  01a2:0f59  LES BX,[BP + 0x8]
  01a2:0f5c  PUSH ES
  01a2:0f5d  PUSH BX
  01a2:0f5e  CALLF 0x01a2:0be4
  01a2:0f63  MOV word ptr [BP + -0x16],AX
  01a2:0f66  CMP AX,-0x1
  01a2:0f69  JLE 0x01a2:0fd4
  01a2:0f6b  LEA AX,[BP + -0x14]
  01a2:0f6e  PUSH SS
  01a2:0f6f  PUSH AX
  01a2:0f70  LES BX,[BP + -0x10]
  01a2:0f73  MOV AX,word ptr ES:[BX + 0x1]
  01a2:0f77  MOV DX,0x0
  01a2:0f7a  PUSH DX
  01a2:0f7b  PUSH AX
  01a2:0f7c  MOV AX,0x0
  01a2:0f7f  PUSH AX
  01a2:0f80  CALLF 0x01fa:0087
  01a2:0f85  CMP AX,0x2
  01a2:0f88  JZ 0x01a2:0f8f
  01a2:0f8a  MOV AX,0xfe87
  01a2:0f8d  JMP 0x01a2:0fd4
  01a2:0f8f  LES SI,[BP + -0x10]
  01a2:0f92  MOV CX,word ptr ES:[SI + 0x1]
  01a2:0f96  PUSH ES
  01a2:0f97  LES DI,[BP + -0x14]
  01a2:0f9a  PUSH DS
  01a2:0f9b  MOV DS,word ptr [BP + -0x2e]
  01a2:0f9e  CLD
  01a2:0f9f  MOVSB.REP ES:DI,SI
  01a2:0fa1  POP DS
  01a2:0fa2  POP CX
  01a2:0fa3  LES BX,[BP + -0x10]
  01a2:0fa6  PUSH ES
  01a2:0fa7  PUSH BX
  01a2:0fa8  LES BX,[BP + -0x14]
  01a2:0fab  PUSH ES
  01a2:0fac  PUSH BX
  01a2:0fad  PUSH word ptr [BP + 0xc]
  01a2:0fb0  CALLF 0x01a2:09eb
  01a2:0fb5  MOV word ptr [BP + -0x16],AX
  01a2:0fb8  CMP AX,-0x1
  01a2:0fbb  JLE 0x01a2:0f69
  01a2:0fbd  LES BX,[BP + -0x14]
  01a2:0fc0  PUSH ES
  01a2:0fc1  PUSH BX
  01a2:0fc2  CALLF 0x01fa:0090
  01a2:0fc7  CMP AX,0x2
  01a2:0fca  JZ 0x01a2:0fd6
  01a2:0fcc  MOV AX,0xfeca
  01a2:0fcf  JMP 0x01a2:0f8d
  01a2:0fd1  MOV AX,0xfe60
  01a2:0fd4  JMP 0x01a2:1053
  01a2:0fd6  LES BX,[BP + -0xc]
  01a2:0fd9  MOV AX,word ptr ES:[BX + 0x1]
  01a2:0fdd  CMP AX,word ptr [BP + -0x18]
  01a2:0fe0  JBE 0x01a2:0fe7
  01a2:0fe2  MOV AX,0xfe61
  01a2:0fe5  JMP 0x01a2:1053
  01a2:0fe7  LES BX,[BP + -0xc]
  01a2:0fea  MOV AX,word ptr ES:[BX + 0x1]
  01a2:0fee  SUB word ptr [BP + -0x18],AX
  01a2:0ff1  MOV AX,word ptr [BP + -0x10]
  01a2:0ff4  LES BX,[BP + -0x10]
  01a2:0ff7  ADD AX,word ptr ES:[BX + 0x1]
  01a2:0ffb  MOV CX,word ptr [BP + -0xe]
  01a2:0ffe  MOV word ptr [BP + -0xc],AX
  01a2:1001  MOV word ptr [BP + -0xa],CX
  01a2:1004  JMP 0x01a2:0f12
  01a2:1007  LES BX,[BP + 0x16]
  01a2:100a  LEA AX,[BX + 0x8]
  01a2:100d  PUSH ES
  01a2:100e  PUSH AX
  01a2:100f  PUSH word ptr [BP + 0xc]
  01a2:1012  LES BX,[BP + 0x16]
  01a2:1015  PUSH word ptr ES:[BX + 0xc]
  01a2:1019  PUSH word ptr ES:[BX + 0xe]
  01a2:101d  LES BX,[BP + 0x8]
  01a2:1020  PUSH ES
  01a2:1021  PUSH BX
  01a2:1022  CALLF 0x01a2:0be4
  01a2:1027  MOV word ptr [BP + -0x16],AX
  01a2:102a  CMP AX,-0x1
  01a2:102d  JLE 0x01a2:1053
  01a2:102f  MOV AL,byte ptr [BP + 0xc]
  01a2:1032  OR AL,AL
  01a2:1034  JZ 0x01a2:103a
  01a2:1036  CMP AL,0x1
  01a2:1038  JNZ 0x01a2:1050
  01a2:103a  LES BX,[BP + 0x16]
  01a2:103d  MOV AX,word ptr ES:[BX + 0xc]
  01a2:1041  MOV word ptr [BP + -0x1a],AX
  01a2:1044  MOV CX,word ptr ES:[BX + 0xe]
  01a2:1048  MOV word ptr ES:[BX + 0xc],CX
  01a2:104c  MOV word ptr ES:[BX + 0xe],AX
  01a2:1050  MOV AX,0x2
  01a2:1053  MOV SP,BP
  01a2:1055  POP BP
  01a2:1056  POP DS
  01a2:1057  RETF 0x12

DEOB12_31_DEC_84_105a:
  01a2:105a  PUSH DS
  01a2:105b  MOV DS,word ptr CS:[0x0]
  01a2:1060  PUSH BP
  01a2:1061  MOV BP,SP
  01a2:1063  SUB SP,0x1c
  01a2:1066  CMP word ptr [BP + 0xe],0x0
  01a2:106a  JNZ 0x01a2:1072
  01a2:106c  MOV AX,0xfef9
  01a2:106f  JMP 0x01a2:110a
  01a2:1072  LES BX,[BP + 0x14]
  01a2:1075  LES AX,ES:[BX + 0x74]
  01a2:1079  MOV word ptr [BP + -0x4],AX
  01a2:107c  MOV word ptr [BP + -0x2],ES
  01a2:107f  LES BX,[BP + 0x14]
  01a2:1082  LEA BX,[BX + 0x74]
  01a2:1085  MOV word ptr [BP + -0x8],BX
  01a2:1088  MOV word ptr [BP + -0x6],ES
  01a2:108b  LES SI,[BP + -0x4]
  01a2:108e  LEA AX,[SI + 0x5]
  01a2:1091  MOV word ptr [BP + -0x1c],AX
  01a2:1094  MOV word ptr [BP + -0x1a],ES
  01a2:1097  MOV word ptr [BP + -0x18],0xf
  01a2:109c  MOV word ptr [BP + -0x16],0x1a
  01a2:10a1  LES BX,[BP + -0x8]
  01a2:10a4  MOV AX,word ptr ES:[BX + 0x8]
  01a2:10a8  MOV word ptr [BP + -0x14],AX
  01a2:10ab  MOV AX,word ptr ES:[BX + 0xa]
  01a2:10af  MOV word ptr [BP + -0x12],AX
  01a2:10b2  MOV word ptr [BP + -0x10],0xffff
  01a2:10b7  LEA AX,[BP + -0x1c]
  01a2:10ba  PUSH SS
  01a2:10bb  PUSH AX
  01a2:10bc  LES BX,[BP + 0x10]
  01a2:10bf  PUSH ES
  01a2:10c0  PUSH BX
  01a2:10c1  MOV AX,word ptr [BP + 0xe]
  01a2:10c4  PUSH AX
  01a2:10c5  PUSH AX
  01a2:10c6  LEA AX,[BP + -0xc]
  01a2:10c9  PUSH SS
  01a2:10ca  PUSH AX
  01a2:10cb  CALLF 0x01f9:0090
  01a2:10d0  MOV word ptr [BP + -0xe],AX
  01a2:10d3  CMP AX,0x2
  01a2:10d6  JZ 0x01a2:10dd
  01a2:10d8  CMP AX,0x104
  01a2:10db  JNZ 0x01a2:1107
  01a2:10dd  MOV AX,word ptr [BP + -0x10]
  01a2:10e0  MOV CX,0x1a
  01a2:10e3  MUL CX
  01a2:10e5  LES BX,[BP + -0x4]
  01a2:10e8  MOV SI,AX
  01a2:10ea  MOV AL,byte ptr ES:[BX + SI + 0x14]
  01a2:10ee  CMP AL,byte ptr [BP + 0x8]
  01a2:10f1  JNZ 0x01a2:1101
  01a2:10f3  MOV AX,word ptr [BP + -0x10]
  01a2:10f6  LES BX,[BP + 0xa]
  01a2:10f9  MOV word ptr ES:[BX],AX
  01a2:10fc  MOV AX,0x2
  01a2:10ff  JMP 0x01a2:110a
  01a2:1101  CMP word ptr [BP + -0xe],0x2
  01a2:1105  JNZ 0x01a2:10b7
  01a2:1107  MOV AX,0xfefe
  01a2:110a  MOV SP,BP
  01a2:110c  POP BP
  01a2:110d  POP DS
  01a2:110e  RETF 0x10

DEOB12_31_DEC_84_1111:
  01a2:1111  PUSH DS
  01a2:1112  MOV DS,word ptr CS:[0x0]
  01a2:1117  PUSH BP
  01a2:1118  MOV BP,SP
  01a2:111a  SUB SP,0x30
  01a2:111d  LES BX,[BP + 0x10]
  01a2:1120  LES AX,ES:[BX + 0x74]
  01a2:1124  MOV word ptr [BP + -0x4],AX
  01a2:1127  MOV word ptr [BP + -0x2],ES
  01a2:112a  LES BX,[BP + 0x10]
  01a2:112d  LES AX,ES:[BX + 0x88]
  01a2:1132  MOV word ptr [BP + -0x8],AX
  01a2:1135  MOV word ptr [BP + -0x6],ES
  01a2:1138  CMP byte ptr [BP + 0xc],0xff
  01a2:113c  JNZ 0x01a2:1175
  01a2:113e  LES BX,[BP + -0x4]
  01a2:1141  PUSH ES
  01a2:1142  PUSH BX
  01a2:1143  LES BX,[BP + -0x8]
  01a2:1146  PUSH ES
  01a2:1147  PUSH BX
  01a2:1148  PUSH word ptr [BP + 0xe]
  01a2:114b  CALLF 0x00cb:0002
  01a2:1150  MOV word ptr [BP + -0xc],BX
  01a2:1153  MOV word ptr [BP + -0xa],ES
  01a2:1156  LEA AX,[BP + -0x10]
  01a2:1159  PUSH SS
  01a2:115a  PUSH AX
  01a2:115b  MOV AX,word ptr ES:[BX + 0x1]
  01a2:115f  MOV DX,0x0
  01a2:1162  PUSH DX
  01a2:1163  PUSH AX
  01a2:1164  MOV AX,0x0
  01a2:1167  PUSH AX
  01a2:1168  CALLF 0x01fa:0087
  01a2:116d  CMP AX,0x2
  01a2:1170  JZ 0x01a2:1175
  01a2:1172  JMP 0x01a2:134e
  01a2:1175  LES BX,[BP + 0x10]
  01a2:1178  PUSH ES
  01a2:1179  PUSH BX
  01a2:117a  PUSH word ptr [BP + 0xe]
  01a2:117d  CALLF 0x00fa:0002
  01a2:1182  MOV word ptr [BP + -0x14],BX
  01a2:1185  MOV word ptr [BP + -0x12],ES
  01a2:1188  MOV AX,word ptr [BP + -0x14]
  01a2:118b  ADD AX,0xc
  01a2:118e  MOV CX,word ptr [BP + -0x12]
  01a2:1191  MOV word ptr [BP + -0x18],AX
  01a2:1194  MOV word ptr [BP + -0x16],CX
  01a2:1197  MOV AX,word ptr ES:[BX + 0x4]
  01a2:119b  MOV CX,0x13
  01a2:119e  MUL CX
  01a2:11a0  ADD AX,word ptr [BP + -0x18]
  01a2:11a3  MOV CX,word ptr [BP + -0x16]
  01a2:11a6  MOV word ptr [BP + -0x1c],AX
  01a2:11a9  MOV word ptr [BP + -0x1a],CX
  01a2:11ac  MOV AX,word ptr ES:[BX + 0x6]
  01a2:11b0  MOV CX,0x3
  01a2:11b3  MUL CX
  01a2:11b5  ADD AX,word ptr [BP + -0x1c]
  01a2:11b8  MOV CX,word ptr [BP + -0x1a]
  01a2:11bb  MOV word ptr [BP + -0x20],AX
  01a2:11be  MOV word ptr [BP + -0x1e],CX
  01a2:11c1  MOV BL,byte ptr [BP + 0x8]
  01a2:11c4  MOV BH,0x0
  01a2:11c6  ADD BX,0x18
  01a2:11c9  SHL BX,0x1
  01a2:11cb  MOV AL,byte ptr [BX + 0x10]
  01a2:11cf  MOV byte ptr [BP + -0x2b],AL
  01a2:11d2  MOV AL,0x0
  01a2:11d4  MOV byte ptr [BP + -0x2c],AL
  01a2:11d7  MOV byte ptr [BP + -0x2d],AL
  01a2:11da  MOV AL,byte ptr [BP + -0x2d]
  01a2:11dd  CMP AL,0x4
  01a2:11df  JNC 0x01a2:1229
  01a2:11e1  CMP byte ptr [BP + -0x2c],0x0
  01a2:11e5  JNZ 0x01a2:1229
  01a2:11e7  MOV CL,0x8
  01a2:11e9  MUL CL
  01a2:11eb  MOV BL,byte ptr [BP + 0xa]
  01a2:11ee  MOV BH,0x0
  01a2:11f0  ADD BX,AX
  01a2:11f2  SHL BX,0x1
  01a2:11f4  MOV AL,byte ptr [BP + 0x8]
  01a2:11f7  MOV AH,0x0
  01a2:11f9  CMP AX,word ptr [BX + 0x10]
  01a2:11fd  JNZ 0x01a2:1205
  01a2:11ff  MOV byte ptr [BP + -0x2c],0x1
  01a2:1203  JMP 0x01a2:1224
  01a2:1205  MOV AL,byte ptr [BP + -0x2d]
  01a2:1208  MOV CL,0x8
  01a2:120a  MUL CL
  01a2:120c  MOV BL,byte ptr [BP + 0xa]
  01a2:120f  MOV BH,0x0
  01a2:1211  ADD BX,AX
  01a2:1213  SHL BX,0x1
  01a2:1215  MOV AL,byte ptr [BP + -0x2b]
  01a2:1218  MOV AH,0x0
  01a2:121a  CMP AX,word ptr [BX + 0x10]
  01a2:121e  JNZ 0x01a2:1224
  01a2:1220  MOV byte ptr [BP + -0x2c],0x2
  01a2:1224  INC byte ptr [BP + -0x2d]
  01a2:1227  JMP 0x01a2:11da
  01a2:1229  CMP byte ptr [BP + -0x2c],0x0
  01a2:122d  JZ 0x01a2:1239
  01a2:122f  MOV AL,byte ptr [BP + -0x2d]
  01a2:1232  DEC AL
  01a2:1234  MOV byte ptr [BP + -0x2e],AL
  01a2:1237  JMP 0x01a2:123f
  01a2:1239  MOV AX,0xfe61
  01a2:123c  JMP 0x01a2:1447
  01a2:123f  MOV byte ptr [BP + -0x2f],0x0
  01a2:1243  MOV AL,byte ptr [BP + -0x2c]
  01a2:1246  CMP AL,byte ptr [BP + -0x2f]
  01a2:1249  JA 0x01a2:124e
  01a2:124b  JMP 0x01a2:1430
  01a2:124e  CMP byte ptr [BP + 0xc],0xff
  01a2:1252  JNZ 0x01a2:1295
  01a2:1254  LES SI,[BP + -0xc]
  01a2:1257  MOV CX,word ptr ES:[SI + 0x1]
  01a2:125b  PUSH ES
  01a2:125c  LES DI,[BP + -0x10]
  01a2:125f  PUSH DS
  01a2:1260  MOV DS,word ptr [BP + -0x32]
  01a2:1263  CLD
  01a2:1264  MOVSB.REP ES:DI,SI
  01a2:1266  POP DS
  01a2:1267  POP CX
  01a2:1268  LES BX,[BP + -0x10]
  01a2:126b  PUSH ES
  01a2:126c  PUSH BX
  01a2:126d  LES BX,[BP + -0xc]
  01a2:1270  PUSH ES
  01a2:1271  PUSH BX
  01a2:1272  MOV AX,0x0
  01a2:1275  MOV DX,AX
  01a2:1277  PUSH DX
  01a2:1278  PUSH AX
  01a2:1279  PUSH DX
  01a2:127a  PUSH AX
  01a2:127b  PUSH word ptr [BP + -0x2e]
  01a2:127e  LES BX,[BP + -0x14]
  01a2:1281  PUSH word ptr ES:[BX + 0x2]
  01a2:1285  PUSH word ptr ES:[BX]
  01a2:1288  CALLF 0x01a2:0cb8
  01a2:128d  MOV word ptr [BP + -0x2a],AX
  01a2:1290  CMP AX,-0x1
  01a2:1293  JLE 0x01a2:123c
  01a2:1295  MOV word ptr [BP + -0x26],0x0
  01a2:129a  LES BX,[BP + -0x14]
  01a2:129d  MOV AX,word ptr ES:[BX + 0x4]
  01a2:12a1  CMP AX,word ptr [BP + -0x26]
  01a2:12a4  JBE 0x01a2:12f4
  01a2:12a6  LES BX,[BP + -0x18]
  01a2:12a9  PUSH ES
  01a2:12aa  PUSH BX
  01a2:12ab  PUSH word ptr [BP + -0x2e]
  01a2:12ae  LES BX,[BP + -0x14]
  01a2:12b1  PUSH word ptr ES:[BX]
  01a2:12b4  PUSH word ptr ES:[BX + 0x2]
  01a2:12b8  MOV AX,0x1
  01a2:12bb  PUSH AX
  01a2:12bc  PUSH AX
  01a2:12bd  CALLF 0x01a2:0b6c
  01a2:12c2  MOV AL,byte ptr [BP + -0x2e]
  01a2:12c5  MOV AH,0x0
  01a2:12c7  SHL AX,0x1
  01a2:12c9  SHL AX,0x1
  01a2:12cb  LES BX,[BP + -0x18]
  01a2:12ce  MOV BL,byte ptr ES:[BX + 0x4]
  01a2:12d2  MOV BH,0x0
  01a2:12d4  ADD BX,AX
  01a2:12d6  MOV AL,byte ptr [BX + 0x0]
  01a2:12d9  LES BX,[BP + -0x18]
  01a2:12dc  MOV byte ptr ES:[BX + 0x4],AL
  01a2:12e0  MOV AX,word ptr [BP + -0x18]
  01a2:12e3  ADD AX,0x13
  01a2:12e6  MOV CX,word ptr [BP + -0x16]
  01a2:12e9  MOV word ptr [BP + -0x18],AX
  01a2:12ec  MOV word ptr [BP + -0x16],CX
  01a2:12ef  INC word ptr [BP + -0x26]
  01a2:12f2  JMP 0x01a2:129a
  01a2:12f4  MOV word ptr [BP + -0x26],0x0
  01a2:12f9  LES BX,[BP + -0x14]
  01a2:12fc  MOV AX,word ptr ES:[BX + 0x6]
  01a2:1300  CMP AX,word ptr [BP + -0x26]
  01a2:1303  JA 0x01a2:1308
  01a2:1305  JMP 0x01a2:13b8
  01a2:1308  LES AX,[BP + -0x20]
  01a2:130b  PUSH ES
  01a2:130c  PUSH AX
  01a2:130d  PUSH word ptr [BP + -0x2e]
  01a2:1310  LES BX,[BP + -0x14]
  01a2:1313  PUSH word ptr ES:[BX]
  01a2:1316  PUSH word ptr ES:[BX + 0x2]
  01a2:131a  MOV BX,AX
  01a2:131c  MOV ES,word ptr [BP + -0x32]
  01a2:131f  PUSH word ptr ES:[BX + 0xa]
  01a2:1323  PUSH word ptr ES:[BX + 0x8]
  01a2:1327  CALLF 0x01a2:0b6c
  01a2:132c  LEA AX,[BP + -0x24]
  01a2:132f  PUSH SS
  01a2:1330  PUSH AX
  01a2:1331  LES BX,[BP + -0x20]
  01a2:1334  MOV AX,word ptr ES:[BX + 0x5]
  01a2:1338  SUB AX,0x2
  01a2:133b  MOV DX,0x0
  01a2:133e  PUSH DX
  01a2:133f  PUSH AX
  01a2:1340  MOV AX,0x0
  01a2:1343  PUSH AX
  01a2:1344  CALLF 0x01fa:0087
  01a2:1349  CMP AX,0x2
  01a2:134c  JZ 0x01a2:1353
  01a2:134e  MOV AX,0xfe87
  01a2:1351  JMP 0x01a2:139c
  01a2:1353  LES SI,[BP + -0x20]
  01a2:1356  MOV CX,word ptr ES:[SI + 0x5]
  01a2:135a  SUB CX,0x2
  01a2:135d  PUSH ES
  01a2:135e  LES DI,[BP + -0x24]
  01a2:1361  PUSH DS
  01a2:1362  MOV DS,word ptr [BP + -0x32]
  01a2:1365  CLD
  01a2:1366  MOVSB.REP ES:DI,SI
  01a2:1368  POP DS
  01a2:1369  POP CX
  01a2:136a  LES BX,[BP + -0x20]
  01a2:136d  LEA AX,[BX + 0x4]
  01a2:1370  PUSH ES
  01a2:1371  PUSH AX
  01a2:1372  LES BX,[BP + -0x24]
  01a2:1375  LEA AX,[BX + 0x4]
  01a2:1378  PUSH ES
  01a2:1379  PUSH AX
  01a2:137a  PUSH word ptr [BP + -0x2e]
  01a2:137d  CALLF 0x01a2:09eb
  01a2:1382  MOV word ptr [BP + -0x2a],AX
  01a2:1385  CMP AX,-0x1
  01a2:1388  JLE 0x01a2:139c
  01a2:138a  LES BX,[BP + -0x24]
  01a2:138d  PUSH ES
  01a2:138e  PUSH BX
  01a2:138f  CALLF 0x01fa:0090
  01a2:1394  CMP AX,0x2
  01a2:1397  JZ 0x01a2:139f
  01a2:1399  MOV AX,0xfeca
  01a2:139c  JMP 0x01a2:1447
  01a2:139f  MOV AX,word ptr [BP + -0x20]
  01a2:13a2  LES BX,[BP + -0x20]
  01a2:13a5  ADD AX,word ptr ES:[BX + 0x5]
  01a2:13a9  MOV CX,word ptr [BP + -0x1e]
  01a2:13ac  MOV word ptr [BP + -0x20],AX
  01a2:13af  MOV word ptr [BP + -0x1e],CX
  01a2:13b2  INC word ptr [BP + -0x26]
  01a2:13b5  JMP 0x01a2:12f9
  01a2:13b8  LES BX,[BP + -0x14]
  01a2:13bb  LEA AX,[BX + 0x8]
  01a2:13be  PUSH ES
  01a2:13bf  PUSH AX
  01a2:13c0  PUSH word ptr [BP + -0x2e]
  01a2:13c3  LES BX,[BP + -0x14]
  01a2:13c6  PUSH word ptr ES:[BX]
  01a2:13c9  PUSH word ptr ES:[BX + 0x2]
  01a2:13cd  MOV AX,0x1
  01a2:13d0  PUSH AX
  01a2:13d1  PUSH AX
  01a2:13d2  CALLF 0x01a2:0b6c
  01a2:13d7  MOV AL,byte ptr [BP + -0x2e]
  01a2:13da  CMP AL,0x1
  01a2:13dc  JZ 0x01a2:13e2
  01a2:13de  OR AL,AL
  01a2:13e0  JNZ 0x01a2:13f6
  01a2:13e2  LES BX,[BP + -0x14]
  01a2:13e5  MOV AX,word ptr ES:[BX]
  01a2:13e8  MOV word ptr [BP + -0x28],AX
  01a2:13eb  MOV CX,word ptr ES:[BX + 0x2]
  01a2:13ef  MOV word ptr ES:[BX],CX
  01a2:13f2  MOV word ptr ES:[BX + 0x2],AX
  01a2:13f6  MOV AL,byte ptr [BP + -0x2f]
  01a2:13f9  INC AL
  01a2:13fb  MOV byte ptr [BP + -0x2f],AL
  01a2:13fe  CMP byte ptr [BP + -0x2c],AL
  01a2:1401  JBE 0x01a2:142d
  01a2:1403  MOV AX,word ptr [BP + -0x14]
  01a2:1406  ADD AX,0xc
  01a2:1409  MOV CX,word ptr [BP + -0x12]
  01a2:140c  MOV word ptr [BP + -0x18],AX
  01a2:140f  MOV word ptr [BP + -0x16],CX
  01a2:1412  LES BX,[BP + -0x14]
  01a2:1415  MOV AX,word ptr ES:[BX + 0x6]
  01a2:1419  MOV CX,0x3
  01a2:141c  MUL CX
  01a2:141e  ADD AX,word ptr [BP + -0x1c]
  01a2:1421  MOV DX,word ptr [BP + -0x1a]
  01a2:1424  MOV word ptr [BP + -0x20],AX
  01a2:1427  MOV word ptr [BP + -0x1e],DX
  01a2:142a  MOV byte ptr [BP + -0x2e],CL
  01a2:142d  JMP 0x01a2:1243
  01a2:1430  MOV AX,word ptr [BP + 0xe]
  01a2:1433  MOV CX,0x1a
  01a2:1436  MUL CX
  01a2:1438  MOV SI,AX
  01a2:143a  MOV AL,byte ptr [BP + 0x8]
  01a2:143d  LES BX,[BP + -0x4]
  01a2:1440  MOV byte ptr ES:[BX + SI + 0x14],AL
  01a2:1444  MOV AX,0x2
  01a2:1447  MOV SP,BP
  01a2:1449  POP BP
  01a2:144a  POP DS
  01a2:144b  RETF 0xc
