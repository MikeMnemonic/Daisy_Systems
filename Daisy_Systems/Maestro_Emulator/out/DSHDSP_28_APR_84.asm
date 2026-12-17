
caseD_6d:
  00bf:0002  PUSH BP
  00bf:0003  MOV BP,SP
  00bf:0005  MOV AX,word ptr [BP + 0x4]
  00bf:0008  POP BP
  00bf:0009  RET 0xa

FUN_00bf_000c:
  00bf:000c  PUSH BP
  00bf:000d  MOV BP,SP
  00bf:000f  SUB SP,0x8
  00bf:0013  LES BX,[BP + 0x8]
  00bf:0016  LEA AX,[BX + 0x5]
  00bf:0019  MOV word ptr [BP + -0x4],AX
  00bf:001c  MOV word ptr [BP + -0x2],ES
  00bf:001f  LES BX,[BP + -0x4]
  00bf:0022  MOV AX,word ptr ES:[BX]
  00bf:0025  AND AX,0x8000
  00bf:0029  MOV word ptr [BP + -0x8],AX
  00bf:002c  LES BX,[BP + -0x4]
  00bf:002f  MOV AX,word ptr ES:[BX]
  00bf:0032  AND AX,0x7fff
  00bf:0036  LES BX,[BP + -0x4]
  00bf:0039  MOV word ptr ES:[BX],AX
  00bf:003c  LES BX,[BP + -0x4]
  00bf:003f  TEST word ptr ES:[BX],0x4000
  00bf:0044  JNZ 0x00bf:0049
  00bf:0046  JMP 0x00bf:0051
  00bf:0049  MOV word ptr [BP + -0x6],0x0
  00bf:004e  JMP 0x00bf:005e
  00bf:0051  LES BX,[BP + -0x4]
  00bf:0054  MOV AX,word ptr ES:[BX]
  00bf:0057  AND AX,0x7ffe
  00bf:005b  MOV word ptr [BP + -0x6],AX
  00bf:005e  LES BX,[0x0]
  00bf:0062  CMP word ptr ES:[BX + 0x18],0x1
  00bf:0068  JNZ 0x00bf:006d
  00bf:006a  JMP 0x00bf:0077
  00bf:006d  MOV AX,word ptr [BP + 0x6]
  00bf:0070  AND AX,0x841e
  00bf:0074  MOV word ptr [BP + 0x6],AX
  00bf:0077  MOV AX,word ptr [BP + 0x6]
  00bf:007a  TEST word ptr [BP + -0x6],AX
  00bf:007d  JNZ 0x00bf:0082
  00bf:007f  JMP 0x00bf:009e
  00bf:0082  CMP byte ptr [BP + 0x4],0xff
  00bf:0086  JZ 0x00bf:008b
  00bf:0088  JMP 0x00bf:0096
  00bf:008b  MOV AL,0x0
  00bf:008d  MOV SP,BP
  00bf:008f  POP BP
  00bf:0090  RET 0x8
  00bf:0096  MOV AL,0x1
  00bf:0098  MOV SP,BP
  00bf:009a  POP BP
  00bf:009b  RET 0x8
  00bf:009e  MOV AX,word ptr [BP + 0x6]
  00bf:00a1  TEST word ptr [BP + -0x8],AX
  00bf:00a4  JNZ 0x00bf:00a9
  00bf:00a6  JMP 0x00bf:00b1
  00bf:00a9  MOV AL,0x1
  00bf:00ab  MOV SP,BP
  00bf:00ad  POP BP
  00bf:00ae  RET 0x8
  00bf:00b1  MOV AX,word ptr [BP + -0x8]
  00bf:00b4  LES BX,[BP + -0x4]
  00bf:00b7  OR AX,word ptr ES:[BX]
  00bf:00ba  LES BX,[BP + -0x4]
  00bf:00bd  MOV word ptr ES:[BX],AX
  00bf:00c0  MOV AL,0x2
  00bf:00c2  MOV SP,BP
  00bf:00c4  POP BP
  00bf:00c5  RET 0x8

DSHDSP_28_APR_84_00c8:
  00bf:00c8  PUSH DS
  00bf:00c9  MOV DS,word ptr CS:[0x0]
  00bf:00ce  PUSH BP
  00bf:00cf  MOV BP,SP
  00bf:00d1  PUSH CX
  00bf:00d2  LES BX,[BP + 0x14]
  00bf:00d5  CMP byte ptr ES:[BX + 0x9],0x3
  00bf:00da  JA 0x00bf:00df
  00bf:00dc  JMP 0x00bf:00ec
  00bf:00df  MOV AX,0xfefa
  00bf:00e2  MOV SP,BP
  00bf:00e4  POP BP
  00bf:00e5  POP DS
  00bf:00e6  RETF 0x10
  00bf:00ec  LES BX,[BP + 0x14]
  00bf:00ef  MOV BL,byte ptr ES:[BX + 0x9]
  00bf:00f3  MOV BH,0x0
  00bf:00f5  SHL BX,0x1
  00bf:00f7  JMP word ptr CS:[BX + 0x167]
  00bf:00fc  LES BX,[BP + 0x14]
  00bf:00ff  LEA AX,[BX + 0xe]
  00bf:0102  PUSH ES
  00bf:0103  LES BX,[BP + 0x10]
  00bf:0106  MOV word ptr ES:[BX],AX
  00bf:0109  POP DX
  00bf:010a  MOV word ptr ES:[BX + 0x2],DX
  00bf:010e  LES BX,[BP + 0x14]
  00bf:0111  MOV AX,word ptr ES:[BX + 0xf]
  00bf:0115  ADD AX,0xe
  00bf:0119  MOV word ptr [BP + -0x2],AX
  00bf:011c  JMP 0x00bf:016f
  00bf:011f  LES BX,[BP + 0x14]
  00bf:0122  LES AX,ES:[BX + 0xe]
  00bf:0126  PUSH ES
  00bf:0127  LES BX,[BP + 0x10]
  00bf:012a  MOV word ptr ES:[BX],AX
  00bf:012d  POP DX
  00bf:012e  MOV word ptr ES:[BX + 0x2],DX
  00bf:0132  MOV word ptr [BP + -0x2],0x12
  00bf:0137  JMP 0x00bf:016f
  00bf:013a  JMP 0x00bf:016f
  00bf:013d  LES BX,[BP + 0xc]
  00bf:0140  PUSH ES
  00bf:0141  PUSH BX
  00bf:0142  LES BX,[BP + 0x8]
  00bf:0145  PUSH ES
  00bf:0146  PUSH BX
  00bf:0147  LES BX,[BP + 0x14]
  00bf:014a  PUSH word ptr ES:[BX + 0xe]
  00bf:014e  CALLF 0x00cb:0002
  00bf:0153  PUSH ES
  00bf:0154  LES SI,[BP + 0x10]
  00bf:0157  MOV word ptr ES:[SI],BX
  00bf:015a  POP DX
  00bf:015b  MOV word ptr ES:[SI + 0x2],DX
  00bf:015f  MOV word ptr [BP + -0x2],0x10
  00bf:0164  JMP 0x00bf:016f
  00bf:016f  MOV AX,0x2
  00bf:0172  MOV SP,BP
  00bf:0174  POP BP
  00bf:0175  POP DS
  00bf:0176  RETF 0x10

FUN_00bf_0179:
  00bf:0179  PUSH BP
  00bf:017a  MOV BP,SP
  00bf:017c  PUSH CX
  00bf:017d  MOV word ptr [BP + -0x2],0x2
  00bf:0182  CMP byte ptr [BP + 0x4],0x1
  00bf:0186  JBE 0x00bf:018b
  00bf:0188  JMP 0x00bf:0231
  00bf:018b  MOV BL,byte ptr [BP + 0x4]
  00bf:018e  MOV BH,0x0
  00bf:0190  SHL BX,0x1
  00bf:0192  JMP word ptr CS:[BX + 0x22d]
  00bf:0197  LES BX,[BP + 0x6]
  00bf:019a  MOV AL,byte ptr ES:[BX + 0x3]
  00bf:019e  MOV CL,0x6
  00bf:01a0  MUL CL
  00bf:01a2  LES BX,[0x9]
  00bf:01a6  LES BX,ES:[BX]
  00bf:01a9  MOV SI,AX
  00bf:01ab  MOV AL,byte ptr ES:[BX + SI + 0x1]
  00bf:01af  NOT AL
  00bf:01b1  RCR AL,0x1
  00bf:01b3  JC 0x00bf:01b8
  00bf:01b5  JMP 0x00bf:01c1
  00bf:01b8  MOV AX,0xfefb
  00bf:01bb  MOV SP,BP
  00bf:01bd  POP BP
  00bf:01be  RET 0x12
  00bf:01c1  LES BX,[0x0]
  00bf:01c5  PUSH ES
  00bf:01c6  PUSH BX
  00bf:01c7  PUSH word ptr [BP + 0x14]
  00bf:01ca  LES BX,[BP + 0x10]
  00bf:01cd  PUSH ES
  00bf:01ce  PUSH BX
  00bf:01cf  PUSH word ptr [BP + 0xe]
  00bf:01d2  PUSH word ptr [BP + 0xc]
  00bf:01d5  PUSH word ptr [BP + 0xa]
  00bf:01d8  LES BX,[BP + 0x6]
  00bf:01db  LEA AX,[BX + 0x3]
  00bf:01de  PUSH ES
  00bf:01df  PUSH AX
  00bf:01e0  CALLF 0x00c7:0a6f
  00bf:01e5  MOV word ptr [BP + -0x2],AX
  00bf:01e8  JMP 0x00bf:0231
  00bf:01eb  LES BX,[0x9]
  00bf:01ef  LES BX,ES:[BX]
  00bf:01f2  MOV AL,byte ptr ES:[BX + 0x7]
  00bf:01f6  NOT AL
  00bf:01f8  RCR AL,0x1
  00bf:01fa  JC 0x00bf:01ff
  00bf:01fc  JMP 0x00bf:0208
  00bf:01ff  MOV AX,0xfefb
  00bf:0202  MOV SP,BP
  00bf:0204  POP BP
  00bf:0205  RET 0x12
  00bf:0208  LES BX,[0x0]
  00bf:020c  PUSH ES
  00bf:020d  PUSH BX
  00bf:020e  LES BX,[0x0]
  00bf:0212  LEA AX,[BX + 0x22]
  00bf:0215  PUSH ES
  00bf:0216  PUSH AX
  00bf:0217  PUSH word ptr [BP + 0xe]
  00bf:021a  PUSH word ptr [BP + 0xc]
  00bf:021d  LES BX,[BP + 0x6]
  00bf:0220  LEA AX,[BX + 0x3]
  00bf:0223  PUSH ES
  00bf:0224  PUSH AX
  00bf:0225  CALLF 0x00c7:0cde
  00bf:022a  JMP 0x00bf:0231
  00bf:0231  MOV AX,word ptr [BP + -0x2]
  00bf:0234  MOV SP,BP
  00bf:0236  POP BP
  00bf:0237  RET 0x12

FUN_00bf_023a:
  00bf:023a  PUSH BP
  00bf:023b  MOV BP,SP
  00bf:023d  PUSH CX
  00bf:023e  MOV word ptr [BP + -0x2],0x2
  00bf:0243  CMP byte ptr [BP + 0x4],0x1
  00bf:0247  JBE 0x00bf:024c
  00bf:0249  JMP 0x00bf:02e4
  00bf:024c  MOV BL,byte ptr [BP + 0x4]
  00bf:024f  MOV BH,0x0
  00bf:0251  SHL BX,0x1
  00bf:0253  JMP word ptr CS:[BX + 0x2e0]
  00bf:0258  LES BX,[0x9]
  00bf:025c  LES BX,ES:[BX]
  00bf:025f  MOV AL,byte ptr ES:[BX + 0x19]
  00bf:0263  NOT AL
  00bf:0265  RCR AL,0x1
  00bf:0267  JC 0x00bf:026c
  00bf:0269  JMP 0x00bf:0275
  00bf:026c  MOV AX,0xfefb
  00bf:026f  MOV SP,BP
  00bf:0271  POP BP
  00bf:0272  RET 0x12
  00bf:0275  LES BX,[0x0]
  00bf:0279  PUSH ES
  00bf:027a  PUSH BX
  00bf:027b  PUSH word ptr [BP + 0x14]
  00bf:027e  LES BX,[BP + 0x10]
  00bf:0281  PUSH ES
  00bf:0282  PUSH BX
  00bf:0283  PUSH word ptr [BP + 0xe]
  00bf:0286  PUSH word ptr [BP + 0xc]
  00bf:0289  PUSH word ptr [BP + 0xa]
  00bf:028c  LES BX,[BP + 0x6]
  00bf:028f  LEA AX,[BX + 0x3]
  00bf:0292  PUSH ES
  00bf:0293  PUSH AX
  00bf:0294  MOV AL,0x4
  00bf:0296  PUSH AX
  00bf:0297  CALLF 0x00c7:055f
  00bf:029c  MOV word ptr [BP + -0x2],AX
  00bf:029f  JMP 0x00bf:02e4
  00bf:02a2  LES BX,[0x9]
  00bf:02a6  LES BX,ES:[BX]
  00bf:02a9  MOV AL,byte ptr ES:[BX + 0x7]
  00bf:02ad  NOT AL
  00bf:02af  RCR AL,0x1
  00bf:02b1  JC 0x00bf:02b6
  00bf:02b3  JMP 0x00bf:02bf
  00bf:02b6  MOV AX,0xfefb
  00bf:02b9  MOV SP,BP
  00bf:02bb  POP BP
  00bf:02bc  RET 0x12
  00bf:02bf  LES BX,[0x0]
  00bf:02c3  PUSH ES
  00bf:02c4  PUSH BX
  00bf:02c5  LES BX,[BP + 0x10]
  00bf:02c8  PUSH ES
  00bf:02c9  PUSH BX
  00bf:02ca  PUSH word ptr [BP + 0xe]
  00bf:02cd  PUSH word ptr [BP + 0xc]
  00bf:02d0  LES BX,[BP + 0x6]
  00bf:02d3  LEA AX,[BX + 0x3]
  00bf:02d6  PUSH ES
  00bf:02d7  PUSH AX
  00bf:02d8  CALLF 0x00c7:0628
  00bf:02dd  JMP 0x00bf:02e4
  00bf:02e4  MOV AX,word ptr [BP + -0x2]
  00bf:02e7  MOV SP,BP
  00bf:02e9  POP BP
  00bf:02ea  RET 0x12

FUN_00bf_02ed:
  00bf:02ed  PUSH BP
  00bf:02ee  MOV BP,SP
  00bf:02f0  PUSH CX
  00bf:02f1  PUSH CX
  00bf:02f2  LES BX,[0x9]
  00bf:02f6  LES BX,ES:[BX]
  00bf:02f9  MOV AL,byte ptr ES:[BX + 0x19]
  00bf:02fd  NOT AL
  00bf:02ff  RCR AL,0x1
  00bf:0301  JC 0x00bf:0306
  00bf:0303  JMP 0x00bf:030f
  00bf:0306  MOV AX,0xfefb
  00bf:0309  MOV SP,BP
  00bf:030b  POP BP
  00bf:030c  RET 0x12
  00bf:030f  MOV word ptr [BP + -0x2],0x2
  00bf:0314  LES BX,[BP + 0x6]
  00bf:0317  MOV AL,byte ptr ES:[BX + 0x3]
  00bf:031b  MOV byte ptr [BP + -0x3],AL
  00bf:031e  LES BX,[BP + 0x6]
  00bf:0321  PUSH ES
  00bf:0322  PUSH BX
  00bf:0323  MOV AX,0x4
  00bf:0326  PUSH AX
  00bf:0327  CALLF 0x01e2:0002
  00bf:032c  MOV word ptr [BP + 0x6],BX
  00bf:032f  MOV word ptr [BP + 0x8],ES
  00bf:0332  CMP byte ptr [BP + 0x4],0x1
  00bf:0336  JBE 0x00bf:033b
  00bf:0338  JMP 0x00bf:0393
  00bf:033b  MOV BL,byte ptr [BP + 0x4]
  00bf:033e  MOV BH,0x0
  00bf:0340  SHL BX,0x1
  00bf:0342  JMP word ptr CS:[BX + 0x38f]
  00bf:0347  PUSH word ptr [BP + 0x14]
  00bf:034a  PUSH word ptr [BP + 0xa]
  00bf:034d  PUSH word ptr [BP + -0x3]
  00bf:0350  LES BX,[0x0]
  00bf:0354  PUSH ES
  00bf:0355  PUSH BX
  00bf:0356  LES BX,[BP + 0x10]
  00bf:0359  PUSH ES
  00bf:035a  PUSH BX
  00bf:035b  PUSH word ptr [BP + 0xe]
  00bf:035e  PUSH word ptr [BP + 0xc]
  00bf:0361  LES BX,[BP + 0x6]
  00bf:0364  PUSH ES
  00bf:0365  PUSH BX
  00bf:0366  CALLF 0x00d3:0000
  00bf:036b  MOV word ptr [BP + -0x2],AX
  00bf:036e  JMP 0x00bf:0393
  00bf:0371  LES BX,[0x0]
  00bf:0375  PUSH ES
  00bf:0376  PUSH BX
  00bf:0377  LES BX,[BP + 0x10]
  00bf:037a  PUSH ES
  00bf:037b  PUSH BX
  00bf:037c  PUSH word ptr [BP + 0xe]
  00bf:037f  PUSH word ptr [BP + 0xc]
  00bf:0382  LES BX,[BP + 0x6]
  00bf:0385  PUSH ES
  00bf:0386  PUSH BX
  00bf:0387  CALLF 0x00d3:0144
  00bf:038c  JMP 0x00bf:0393
  00bf:0393  MOV AX,word ptr [BP + -0x2]
  00bf:0396  MOV SP,BP
  00bf:0398  POP BP
  00bf:0399  RET 0x12

FUN_00bf_039c:
  00bf:039c  PUSH BP
  00bf:039d  MOV BP,SP
  00bf:039f  PUSH CX
  00bf:03a0  MOV word ptr [BP + -0x2],0x2
  00bf:03a5  LES BX,[BP + 0x6]
  00bf:03a8  PUSH ES
  00bf:03a9  PUSH BX
  00bf:03aa  MOV AX,0x3
  00bf:03ad  PUSH AX
  00bf:03ae  CALLF 0x01e2:0002
  00bf:03b3  MOV word ptr [BP + 0x6],BX
  00bf:03b6  MOV word ptr [BP + 0x8],ES
  00bf:03b9  LES BX,[BP + 0x6]
  00bf:03bc  CMP byte ptr ES:[BX + 0x4],0x5
  00bf:03c1  MOV AL,0xff
  00bf:03c3  JNZ 0x00bf:03c6
  00bf:03c5  INC AX
  00bf:03c6  CMP word ptr [BP + -0x2],0x2
  00bf:03cb  MOV CL,0xff
  00bf:03cd  JZ 0x00bf:03d0
  00bf:03cf  INC CX
  00bf:03d0  AND AL,CL
  00bf:03d2  RCR AL,0x1
  00bf:03d4  JC 0x00bf:03d9
  00bf:03d6  JMP 0x00bf:04e8
  00bf:03d9  LES BX,[BP + 0x6]
  00bf:03dc  CMP byte ptr ES:[BX + 0x4],0x2
  00bf:03e1  JA 0x00bf:03e6
  00bf:03e3  JMP 0x00bf:03ee
  00bf:03e6  MOV word ptr [BP + -0x2],0xfef9
  00bf:03eb  JMP 0x00bf:04e5
  00bf:03ee  LES BX,[BP + 0x6]
  00bf:03f1  MOV BL,byte ptr ES:[BX + 0x4]
  00bf:03f5  MOV BH,0x0
  00bf:03f7  SHL BX,0x1
  00bf:03f9  JMP word ptr CS:[BX + 0x4df]
  00bf:03fe  PUSH word ptr [BP + 0x14]
  00bf:0401  LES BX,[BP + 0x10]
  00bf:0404  PUSH ES
  00bf:0405  PUSH BX
  00bf:0406  MOV AX,word ptr [BP + 0xe]
  00bf:0409  LES BX,[BP + 0x6]
  00bf:040c  ADD AX,word ptr ES:[BX]
  00bf:040f  PUSH AX
  00bf:0410  MOV AX,word ptr [BP + 0xc]
  00bf:0413  LES BX,[BP + 0x6]
  00bf:0416  ADD AX,word ptr ES:[BX + 0x2]
  00bf:041a  PUSH AX
  00bf:041b  PUSH word ptr [BP + 0xa]
  00bf:041e  LES BX,[BP + 0x6]
  00bf:0421  LEA AX,[BX + 0x4]
  00bf:0424  PUSH ES
  00bf:0425  PUSH AX
  00bf:0426  PUSH word ptr [BP + 0x4]
  00bf:0429  CALL 0x00bf:0179
  00bf:042c  MOV word ptr [BP + -0x2],AX
  00bf:042f  LES BX,[BP + 0x6]
  00bf:0432  PUSH ES
  00bf:0433  PUSH BX
  00bf:0434  LES BX,[BP + 0x6]
  00bf:0437  PUSH word ptr ES:[BX + 0x5]
  00bf:043b  CALLF 0x01e2:0002
  00bf:0440  MOV word ptr [BP + 0x6],BX
  00bf:0443  MOV word ptr [BP + 0x8],ES
  00bf:0446  JMP 0x00bf:04e5
  00bf:0449  PUSH word ptr [BP + 0x14]
  00bf:044c  LES BX,[BP + 0x10]
  00bf:044f  PUSH ES
  00bf:0450  PUSH BX
  00bf:0451  MOV AX,word ptr [BP + 0xe]
  00bf:0454  LES BX,[BP + 0x6]
  00bf:0457  ADD AX,word ptr ES:[BX]
  00bf:045a  PUSH AX
  00bf:045b  MOV AX,word ptr [BP + 0xc]
  00bf:045e  LES BX,[BP + 0x6]
  00bf:0461  ADD AX,word ptr ES:[BX + 0x2]
  00bf:0465  PUSH AX
  00bf:0466  PUSH word ptr [BP + 0xa]
  00bf:0469  LES BX,[BP + 0x6]
  00bf:046c  LEA AX,[BX + 0x4]
  00bf:046f  PUSH ES
  00bf:0470  PUSH AX
  00bf:0471  PUSH word ptr [BP + 0x4]
  00bf:0474  CALL 0x00bf:02ed
  00bf:0477  MOV word ptr [BP + -0x2],AX
  00bf:047a  LES BX,[BP + 0x6]
  00bf:047d  PUSH ES
  00bf:047e  PUSH BX
  00bf:047f  LES BX,[BP + 0x6]
  00bf:0482  PUSH word ptr ES:[BX + 0x5]
  00bf:0486  CALLF 0x01e2:0002
  00bf:048b  MOV word ptr [BP + 0x6],BX
  00bf:048e  MOV word ptr [BP + 0x8],ES
  00bf:0491  JMP 0x00bf:04e5
  00bf:0494  PUSH word ptr [BP + 0x14]
  00bf:0497  LES BX,[BP + 0x10]
  00bf:049a  PUSH ES
  00bf:049b  PUSH BX
  00bf:049c  MOV AX,word ptr [BP + 0xe]
  00bf:049f  LES BX,[BP + 0x6]
  00bf:04a2  ADD AX,word ptr ES:[BX]
  00bf:04a5  PUSH AX
  00bf:04a6  MOV AX,word ptr [BP + 0xc]
  00bf:04a9  LES BX,[BP + 0x6]
  00bf:04ac  ADD AX,word ptr ES:[BX + 0x2]
  00bf:04b0  PUSH AX
  00bf:04b1  PUSH word ptr [BP + 0xa]
  00bf:04b4  LES BX,[BP + 0x6]
  00bf:04b7  LEA AX,[BX + 0x4]
  00bf:04ba  PUSH ES
  00bf:04bb  PUSH AX
  00bf:04bc  PUSH word ptr [BP + 0x4]
  00bf:04bf  CALL 0x00bf:023a
  00bf:04c2  MOV word ptr [BP + -0x2],AX
  00bf:04c5  LES BX,[BP + 0x6]
  00bf:04c8  PUSH ES
  00bf:04c9  PUSH BX
  00bf:04ca  LES BX,[BP + 0x6]
  00bf:04cd  PUSH word ptr ES:[BX + 0x5]
  00bf:04d1  CALLF 0x01e2:0002
  00bf:04d6  MOV word ptr [BP + 0x6],BX
  00bf:04d9  MOV word ptr [BP + 0x8],ES
  00bf:04dc  JMP 0x00bf:04e5
  00bf:04e5  JMP 0x00bf:03b9
  00bf:04e8  MOV AX,word ptr [BP + -0x2]
  00bf:04eb  MOV SP,BP
  00bf:04ed  POP BP
  00bf:04ee  RET 0x12

FUN_00bf_04f1:
  00bf:04f1  PUSH BP
  00bf:04f2  MOV BP,SP
  00bf:04f4  MOV AX,word ptr [BP + 0x4]
  00bf:04f7  NOT AX
  00bf:04f9  RCR AL,0x1
  00bf:04fb  JC 0x00bf:0500
  00bf:04fd  JMP 0x00bf:0507
  00bf:0500  MOV AX,word ptr [BP + 0x6]
  00bf:0503  POP BP
  00bf:0504  RET 0x4
  00bf:0507  MOV AX,word ptr [BP + 0x4]
  00bf:050a  AND AX,0xe000
  00bf:050e  POP BP
  00bf:050f  RET 0x4

FUN_00bf_0512:
  00bf:0512  PUSH BP
  00bf:0513  MOV BP,SP
  00bf:0515  CMP word ptr [BP + 0x4],0x0
  00bf:0519  JZ 0x00bf:051e
  00bf:051b  JMP 0x00bf:0522
  00bf:051e  POP BP
  00bf:051f  RET 0x4
  00bf:0522  MOV AX,word ptr [BP + 0x4]
  00bf:0525  MOV CX,0xc0
  00bf:0528  MUL CX
  00bf:052a  LES BX,[0x0]
  00bf:052e  MOV word ptr ES:[BX + 0x1e],AX
  00bf:0532  MOV AX,word ptr [BP + 0x4]
  00bf:0535  MOV CX,0x100
  00bf:0538  MUL CX
  00bf:053a  LES BX,[0x0]
  00bf:053e  MOV word ptr ES:[BX + 0x20],AX
  00bf:0542  LES BX,[0x0]
  00bf:0546  MOV AX,word ptr ES:[BX + 0x22]
  00bf:054a  LES BX,[0x0]
  00bf:054e  ADD AX,word ptr ES:[BX + 0x20]
  00bf:0552  LES BX,[0x0]
  00bf:0556  MOV word ptr ES:[BX + 0x26],AX
  00bf:055a  LES BX,[0x0]
  00bf:055e  MOV AX,word ptr ES:[BX + 0x24]
  00bf:0562  LES BX,[0x0]
  00bf:0566  ADD AX,word ptr ES:[BX + 0x1e]
  00bf:056a  LES BX,[0x0]
  00bf:056e  MOV word ptr ES:[BX + 0x28],AX
  00bf:0572  MOV AX,word ptr [BP + 0x4]
  00bf:0575  LES BX,[0x0]
  00bf:0579  MOV word ptr ES:[BX + 0x18],AX
  00bf:057d  POP BP
  00bf:057e  RET 0x4

FUN_00bf_0581:
  00bf:0581  PUSH BP
  00bf:0582  MOV BP,SP
  00bf:0584  SUB SP,0x1e
  00bf:0588  MOV AX,0x0
  00bf:058b  MOV word ptr [0x6],AX
  00bf:058f  MOV word ptr [0x4],AX
  00bf:0593  MOV byte ptr [0x8],0x0
  00bf:0598  LES BX,[0x0]
  00bf:059c  MOV AX,word ptr ES:[BX + 0x8e]
  00bf:05a1  MOV word ptr [BP + -0x18],AX
  00bf:05a4  LES BX,[0x0]
  00bf:05a8  MOV AX,word ptr ES:[BX + 0x90]
  00bf:05ad  MOV word ptr [BP + -0x1a],AX
  00bf:05b0  LES BX,[BP + 0x10]
  00bf:05b3  CMP byte ptr ES:[BX],0x4
  00bf:05b7  JZ 0x00bf:05bc
  00bf:05b9  JMP 0x00bf:0655
  00bf:05bc  LES AX,[BP + 0x10]
  00bf:05bf  MOV word ptr [BP + -0x4],AX
  00bf:05c2  MOV word ptr [BP + -0x2],ES
  00bf:05c5  LES BX,[BP + 0x10]
  00bf:05c8  MOV AX,word ptr ES:[BX + 0x1]
  00bf:05cc  MOV word ptr [BP + -0x8],AX
  00bf:05cf  MOV AX,word ptr [BP + 0x10]
  00bf:05d2  LES BX,[BP + 0x10]
  00bf:05d5  ADD AX,word ptr ES:[BX + 0x6]
  00bf:05d9  MOV word ptr [BP + -0x6],AX
  00bf:05dc  MOV AX,word ptr [BP + -0x18]
  00bf:05df  CMP AX,word ptr [BP + -0x1a]
  00bf:05e2  JNZ 0x00bf:05e7
  00bf:05e4  JMP 0x00bf:0652
  00bf:05e7  LES BX,[BP + 0x10]
  00bf:05ea  MOV AX,word ptr ES:[BX + 0x8]
  00bf:05ee  LES BX,[0x0]
  00bf:05f2  SUB AX,word ptr ES:[BX + 0x22]
  00bf:05f6  CWD
  00bf:05f7  IDIV word ptr [BP + -0x1a]
  00bf:05fa  LES BX,[BP + 0x10]
  00bf:05fd  PUSH AX
  00bf:05fe  MOV AX,word ptr ES:[BX + 0x8]
  00bf:0602  LES BX,[0x0]
  00bf:0606  SUB AX,word ptr ES:[BX + 0x22]
  00bf:060a  CWD
  00bf:060b  IDIV word ptr [BP + -0x18]
  00bf:060e  POP CX
  00bf:060f  SUB CX,AX
  00bf:0611  MOV AX,CX
  00bf:0613  IMUL word ptr [BP + -0x18]
  00bf:0616  MOV word ptr [0x4],AX
  00bf:061a  LES BX,[BP + 0x10]
  00bf:061d  MOV AX,word ptr ES:[BX + 0xa]
  00bf:0621  LES BX,[0x0]
  00bf:0625  SUB AX,word ptr ES:[BX + 0x24]
  00bf:0629  CWD
  00bf:062a  IDIV word ptr [BP + -0x1a]
  00bf:062d  LES BX,[BP + 0x10]
  00bf:0630  PUSH AX
  00bf:0631  MOV AX,word ptr ES:[BX + 0xa]
  00bf:0635  LES BX,[0x0]
  00bf:0639  SUB AX,word ptr ES:[BX + 0x24]
  00bf:063d  CWD
  00bf:063e  IDIV word ptr [BP + -0x18]
  00bf:0641  POP CX
  00bf:0642  SUB CX,AX
  00bf:0644  MOV AX,CX
  00bf:0646  IMUL word ptr [BP + -0x18]
  00bf:0649  MOV word ptr [0x6],AX
  00bf:064d  MOV byte ptr [0x8],0xff
  00bf:0652  JMP 0x00bf:0670
  00bf:0655  LES AX,[BP + 0x10]
  00bf:0658  MOV word ptr [BP + -0x4],AX
  00bf:065b  MOV word ptr [BP + -0x2],ES
  00bf:065e  MOV word ptr [BP + -0x8],0x0
  00bf:0663  MOV AX,word ptr [BP + -0x4]
  00bf:0666  LES BX,[BP + -0x4]
  00bf:0669  ADD AX,word ptr ES:[BX + 0x1]
  00bf:066d  MOV word ptr [BP + -0x6],AX
  00bf:0670  MOV word ptr [BP + -0x1c],0x2
  00bf:0675  MOV AX,word ptr [BP + -0x4]
  00bf:0678  ADD AX,word ptr [BP + -0x8]
  00bf:067b  MOV word ptr [BP + -0x14],AX
  00bf:067e  CMP word ptr [BP + -0x1c],0x2
  00bf:0683  MOV CL,0xff
  00bf:0685  JGE 0x00bf:0688
  00bf:0687  INC CX
  00bf:0688  CMP AX,word ptr [BP + -0x6]
  00bf:068b  SBB AL,AL
  00bf:068d  AND CL,AL
  00bf:068f  RCR CL,0x1
  00bf:0691  JC 0x00bf:0696
  00bf:0693  JMP 0x00bf:0923
  00bf:0696  MOV AX,word ptr [BP + -0x2]
  00bf:0699  MOV CX,word ptr [BP + -0x14]
  00bf:069c  MOV word ptr [BP + -0x4],CX
  00bf:069f  MOV word ptr [BP + -0x2],AX
  00bf:06a2  LES BX,[BP + -0x4]
  00bf:06a5  CMP byte ptr ES:[BX],0x6
  00bf:06a9  JA 0x00bf:06ae
  00bf:06ab  JMP 0x00bf:06c7
  00bf:06ae  LES BX,[BP + -0x4]
  00bf:06b1  PUSH ES
  00bf:06b2  PUSH BX
  00bf:06b3  MOV AX,0x0
  00bf:06b6  MOV DX,AX
  00bf:06b8  PUSH DX
  00bf:06b9  PUSH AX
  00bf:06ba  MOV AX,0xfef8
  00bf:06bd  PUSH AX
  00bf:06be  CALL 0x00bf:0002
  00bf:06c1  MOV SP,BP
  00bf:06c3  POP BP
  00bf:06c4  RET 0x10
  00bf:06c7  LES BX,[BP + -0x4]
  00bf:06ca  MOV BL,byte ptr ES:[BX]
  00bf:06cd  MOV BH,0x0
  00bf:06cf  SHL BX,0x1
  00bf:06d1  JMP word ptr CS:[BX + 0x912]
  00bf:06d6  MOV word ptr [BP + -0x8],0x1
  00bf:06db  JMP 0x00bf:0920
  00bf:06de  LES BX,[BP + -0x4]
  00bf:06e1  MOV AX,word ptr ES:[BX + 0x1]
  00bf:06e5  MOV word ptr [BP + -0x8],AX
  00bf:06e8  LES BX,[BP + -0x4]
  00bf:06eb  CMP byte ptr ES:[BX + 0x3],0xa
  00bf:06f0  JBE 0x00bf:06f5
  00bf:06f2  JMP 0x00bf:08e2
  00bf:06f5  LES BX,[BP + -0x4]
  00bf:06f8  PUSH ES
  00bf:06f9  PUSH BX
  00bf:06fa  LES BX,[BP + 0x6]
  00bf:06fd  PUSH word ptr ES:[BX + 0x8]
  00bf:0701  PUSH word ptr [BP + 0x4]
  00bf:0704  CALL 0x00bf:000c
  00bf:0707  MOV byte ptr [BP + -0x1d],AL
  00bf:070a  CMP AL,0x2
  00bf:070d  JNZ 0x00bf:0712
  00bf:070f  JMP 0x00bf:08e2
  00bf:0712  LES BX,[BP + -0x4]
  00bf:0715  PUSH word ptr ES:[BX + 0x7]
  00bf:0719  LES BX,[BP + -0x4]
  00bf:071c  MOV AL,byte ptr ES:[BX + 0x3]
  00bf:0720  MOV AH,0x0
  00bf:0722  SHL AX,0x1
  00bf:0724  MOV SI,AX
  00bf:0726  LES BX,[BP + 0x6]
  00bf:0729  PUSH word ptr ES:[BX + SI + 0xa]
  00bf:072d  CALL 0x00bf:04f1
  00bf:0730  MOV word ptr [BP + -0x16],AX
  00bf:0733  LES BX,[BP + -0x4]
  00bf:0736  PUSH ES
  00bf:0737  PUSH BX
  00bf:0738  LEA AX,[BP + -0xc]
  00bf:073b  PUSH SS
  00bf:073c  PUSH AX
  00bf:073d  LES BX,[0x0]
  00bf:0741  LES BX,ES:[BX + 0x39]
  00bf:0745  PUSH ES
  00bf:0746  PUSH BX
  00bf:0747  LES BX,[0x0]
  00bf:074b  LES BX,ES:[BX + 0x35]
  00bf:074f  PUSH ES
  00bf:0750  PUSH BX
  00bf:0751  CALLF 0x00bf:00c8
  00bf:0756  MOV word ptr [BP + -0x1c],AX
  00bf:0759  CMP AX,0xffff
  00bf:075d  JLE 0x00bf:0762
  00bf:075f  JMP 0x00bf:077a
  00bf:0762  LES BX,[BP + -0x4]
  00bf:0765  PUSH ES
  00bf:0766  PUSH BX
  00bf:0767  MOV AX,0x0
  00bf:076a  MOV DX,AX
  00bf:076c  PUSH DX
  00bf:076d  PUSH AX
  00bf:076e  PUSH word ptr [BP + -0x1c]
  00bf:0771  CALL 0x00bf:0002
  00bf:0774  MOV SP,BP
  00bf:0776  POP BP
  00bf:0777  RET 0x10
  00bf:077a  LES BX,[BP + -0xc]
  00bf:077d  CMP byte ptr ES:[BX],0x3
  00bf:0781  JA 0x00bf:0786
  00bf:0783  JMP 0x00bf:079d
  00bf:0786  LES BX,[BP + -0x4]
  00bf:0789  PUSH ES
  00bf:078a  PUSH BX
  00bf:078b  LES BX,[BP + -0xc]
  00bf:078e  PUSH ES
  00bf:078f  PUSH BX
  00bf:0790  MOV AX,0xfef9
  00bf:0793  PUSH AX
  00bf:0794  CALL 0x00bf:0002
  00bf:0797  MOV SP,BP
  00bf:0799  POP BP
  00bf:079a  RET 0x10
  00bf:079d  LES BX,[BP + 0x6]
  00bf:07a0  MOV AX,word ptr ES:[BX + 0x4]
  00bf:07a4  LES BX,[BP + -0x4]
  00bf:07a7  ADD AX,word ptr ES:[BX + 0xa]
  00bf:07ab  MOV word ptr [BP + -0x10],AX
  00bf:07ae  LES BX,[BP + 0x6]
  00bf:07b1  MOV AX,word ptr ES:[BX + 0x6]
  00bf:07b5  LES BX,[BP + -0x4]
  00bf:07b8  ADD AX,word ptr ES:[BX + 0xc]
  00bf:07bc  MOV word ptr [BP + -0x12],AX
  00bf:07bf  MOV AX,word ptr [BP + -0x18]
  00bf:07c2  CMP AX,word ptr [BP + -0x1a]
  00bf:07c5  JNZ 0x00bf:07ca
  00bf:07c7  JMP 0x00bf:0843
  00bf:07ca  CMP byte ptr [0x8],0x0
  00bf:07cf  JZ 0x00bf:07d4
  00bf:07d1  JMP 0x00bf:082f
  00bf:07d4  MOV AX,word ptr [BP + -0x10]
  00bf:07d7  LES BX,[0x0]
  00bf:07db  SUB AX,word ptr ES:[BX + 0x22]
  00bf:07df  CWD
  00bf:07e0  IDIV word ptr [BP + -0x1a]
  00bf:07e3  PUSH AX
  00bf:07e4  MOV AX,word ptr [BP + -0x10]
  00bf:07e7  LES BX,[0x0]
  00bf:07eb  SUB AX,word ptr ES:[BX + 0x22]
  00bf:07ef  CWD
  00bf:07f0  IDIV word ptr [BP + -0x18]
  00bf:07f3  POP CX
  00bf:07f4  SUB CX,AX
  00bf:07f6  MOV AX,CX
  00bf:07f8  IMUL word ptr [BP + -0x18]
  00bf:07fb  MOV word ptr [0x4],AX
  00bf:07ff  MOV AX,word ptr [BP + -0x12]
  00bf:0802  LES BX,[0x0]
  00bf:0806  SUB AX,word ptr ES:[BX + 0x24]
  00bf:080a  CWD
  00bf:080b  IDIV word ptr [BP + -0x1a]
  00bf:080e  PUSH AX
  00bf:080f  MOV AX,word ptr [BP + -0x12]
  00bf:0812  LES BX,[0x0]
  00bf:0816  SUB AX,word ptr ES:[BX + 0x24]
  00bf:081a  CWD
  00bf:081b  IDIV word ptr [BP + -0x18]
  00bf:081e  POP CX
  00bf:081f  SUB CX,AX
  00bf:0821  MOV AX,CX
  00bf:0823  IMUL word ptr [BP + -0x18]
  00bf:0826  MOV word ptr [0x6],AX
  00bf:082a  MOV byte ptr [0x8],0xff
  00bf:082f  MOV AX,word ptr [BP + -0x10]
  00bf:0832  ADD AX,word ptr [0x4]
  00bf:0836  MOV word ptr [BP + -0x10],AX
  00bf:0839  MOV AX,word ptr [BP + -0x12]
  00bf:083c  ADD AX,word ptr [0x6]
  00bf:0840  MOV word ptr [BP + -0x12],AX
  00bf:0843  LES BX,[BP + -0xc]
  00bf:0846  MOV BL,byte ptr ES:[BX]
  00bf:0849  MOV BH,0x0
  00bf:084b  SHL BX,0x1
  00bf:084d  JMP word ptr CS:[BX + 0x8da]
  00bf:0852  PUSH word ptr [BP + 0xe]
  00bf:0855  LES BX,[BP + 0xa]
  00bf:0858  PUSH ES
  00bf:0859  PUSH BX
  00bf:085a  PUSH word ptr [BP + -0x10]
  00bf:085d  PUSH word ptr [BP + -0x12]
  00bf:0860  PUSH word ptr [BP + -0x16]
  00bf:0863  LES BX,[BP + -0xc]
  00bf:0866  PUSH ES
  00bf:0867  PUSH BX
  00bf:0868  PUSH word ptr [BP + -0x1d]
  00bf:086b  CALL 0x00bf:0179
  00bf:086e  MOV word ptr [BP + -0x1c],AX
  00bf:0871  JMP 0x00bf:08e2
  00bf:0874  PUSH word ptr [BP + 0xe]
  00bf:0877  LES BX,[BP + 0xa]
  00bf:087a  PUSH ES
  00bf:087b  PUSH BX
  00bf:087c  PUSH word ptr [BP + -0x10]
  00bf:087f  PUSH word ptr [BP + -0x12]
  00bf:0882  PUSH word ptr [BP + -0x16]
  00bf:0885  LES BX,[BP + -0xc]
  00bf:0888  PUSH ES
  00bf:0889  PUSH BX
  00bf:088a  PUSH word ptr [BP + -0x1d]
  00bf:088d  CALL 0x00bf:02ed
  00bf:0890  MOV word ptr [BP + -0x1c],AX
  00bf:0893  JMP 0x00bf:08e2
  00bf:0896  PUSH word ptr [BP + 0xe]
  00bf:0899  LES BX,[BP + 0xa]
  00bf:089c  PUSH ES
  00bf:089d  PUSH BX
  00bf:089e  PUSH word ptr [BP + -0x10]
  00bf:08a1  PUSH word ptr [BP + -0x12]
  00bf:08a4  PUSH word ptr [BP + -0x16]
  00bf:08a7  LES BX,[BP + -0xc]
  00bf:08aa  PUSH ES
  00bf:08ab  PUSH BX
  00bf:08ac  PUSH word ptr [BP + -0x1d]
  00bf:08af  CALL 0x00bf:023a
  00bf:08b2  MOV word ptr [BP + -0x1c],AX
  00bf:08b5  JMP 0x00bf:08e2
  00bf:08b8  PUSH word ptr [BP + 0xe]
  00bf:08bb  LES BX,[BP + 0xa]
  00bf:08be  PUSH ES
  00bf:08bf  PUSH BX
  00bf:08c0  PUSH word ptr [BP + -0x10]
  00bf:08c3  PUSH word ptr [BP + -0x12]
  00bf:08c6  PUSH word ptr [BP + -0x16]
  00bf:08c9  LES BX,[BP + -0xc]
  00bf:08cc  PUSH ES
  00bf:08cd  PUSH BX
  00bf:08ce  PUSH word ptr [BP + -0x1d]
  00bf:08d1  CALL 0x00bf:039c
  00bf:08d4  MOV word ptr [BP + -0x1c],AX
  00bf:08d7  JMP 0x00bf:08e2
  00bf:08e2  JMP 0x00bf:0920
  00bf:08e5  MOV word ptr [BP + -0x8],0x5
  00bf:08ea  JMP 0x00bf:0920
  00bf:08ed  MOV word ptr [BP + -0x8],0x1
  00bf:08f2  JMP 0x00bf:0920
  00bf:08f5  LES BX,[BP + -0x4]
  00bf:08f8  MOV AX,word ptr ES:[BX + 0x1]
  00bf:08fc  MOV word ptr [BP + -0x8],AX
  00bf:08ff  JMP 0x00bf:0920
  00bf:0902  MOV word ptr [BP + -0x8],0x25
  00bf:0907  JMP 0x00bf:0920
  00bf:090a  MOV word ptr [BP + -0x8],0x3
  00bf:090f  JMP 0x00bf:0920
  00bf:0920  JMP 0x00bf:0675
  00bf:0923  CMP word ptr [BP + -0x1c],0x2
  00bf:0928  JGE 0x00bf:092d
  00bf:092a  JMP 0x00bf:0936
  00bf:092d  MOV AX,0x2
  00bf:0930  MOV SP,BP
  00bf:0932  POP BP
  00bf:0933  RET 0x10
  00bf:0936  LES BX,[BP + -0x4]
  00bf:0939  PUSH ES
  00bf:093a  PUSH BX
  00bf:093b  LES BX,[BP + -0xc]
  00bf:093e  PUSH ES
  00bf:093f  PUSH BX
  00bf:0940  PUSH word ptr [BP + -0x1c]
  00bf:0943  CALL 0x00bf:0002
  00bf:0946  MOV SP,BP
  00bf:0948  POP BP
  00bf:0949  RET 0x10

DSHDSP_28_APR_84_094c:
  00bf:094c  PUSH DS
  00bf:094d  MOV DS,word ptr CS:[0x0]
  00bf:0952  PUSH BP
  00bf:0953  MOV BP,SP
  00bf:0955  SUB SP,0x14
  00bf:0959  CALLF 0x00cd:0868
  00bf:095e  MOV word ptr [0x0],BX
  00bf:0962  MOV word ptr [0x2],ES
  00bf:0966  LES BX,[BP + 0x8]
  00bf:0969  TEST byte ptr ES:[BX + 0x24],0x1
  00bf:096e  JNZ 0x00bf:0973
  00bf:0970  JMP 0x00bf:0981
  00bf:0973  LES BX,[0x0]
  00bf:0977  MOV word ptr ES:[BX + 0x8e],0x1
  00bf:097e  JMP 0x00bf:0993
  00bf:0981  LES BX,[0x0]
  00bf:0985  MOV AX,word ptr ES:[BX + 0x90]
  00bf:098a  LES BX,[0x0]
  00bf:098e  MOV word ptr ES:[BX + 0x8e],AX
  00bf:0993  LES BX,[0x0]
  00bf:0997  MOV AX,word ptr ES:[BX + 0x90]
  00bf:099c  LES BX,[0x0]
  00bf:09a0  MOV word ptr ES:[BX + 0x18],AX
  00bf:09a4  LES BX,[0x0]
  00bf:09a8  MOV AX,word ptr ES:[BX + 0x8e]
  00bf:09ad  LES BX,[0x0]
  00bf:09b1  CMP AX,word ptr ES:[BX + 0x90]
  00bf:09b6  JNZ 0x00bf:09bb
  00bf:09b8  JMP 0x00bf:09d0
  00bf:09bb  LES BX,[0x0]
  00bf:09bf  PUSH word ptr ES:[BX + 0x90]
  00bf:09c4  LES BX,[0x0]
  00bf:09c8  PUSH word ptr ES:[BX + 0x8e]
  00bf:09cd  CALL 0x00bf:0512
  00bf:09d0  MOV word ptr [BP + -0x4],0x0
  00bf:09d5  MOV AX,word ptr [BP + 0x12]
  00bf:09d8  CMP AX,word ptr [BP + -0x4]
  00bf:09db  JA 0x00bf:09e0
  00bf:09dd  JMP 0x00bf:0ac6
  00bf:09e0  MOV AX,word ptr [BP + 0x16]
  00bf:09e3  OR AX,word ptr [BP + 0x14]
  00bf:09e6  JNZ 0x00bf:09eb
  00bf:09e8  JMP 0x00bf:09fc
  00bf:09eb  MOV SI,word ptr [BP + -0x4]
  00bf:09ee  SHL SI,0x1
  00bf:09f0  LES BX,[BP + 0x14]
  00bf:09f3  MOV AX,word ptr ES:[BX + SI]
  00bf:09f6  MOV word ptr [BP + -0x6],AX
  00bf:09f9  JMP 0x00bf:0a01
  00bf:09fc  MOV word ptr [BP + -0x6],0xffff
  00bf:0a01  MOV SI,word ptr [BP + -0x4]
  00bf:0a04  SHL SI,0x1
  00bf:0a06  SHL SI,0x1
  00bf:0a08  LES BX,[BP + 0x18]
  00bf:0a0b  LES AX,ES:[BX + SI]
  00bf:0a0e  MOV word ptr [BP + -0xa],AX
  00bf:0a11  MOV word ptr [BP + -0x8],ES
  00bf:0a14  MOV DI,ES
  00bf:0a16  OR DI,AX
  00bf:0a18  JNZ 0x00bf:0a1d
  00bf:0a1a  JMP 0x00bf:0abc
  00bf:0a1d  MOV word ptr [BP + -0x2],0x0
  00bf:0a22  MOV AX,word ptr [BP + 0xc]
  00bf:0a25  DEC AX
  00bf:0a26  CMP AX,word ptr [BP + -0x2]
  00bf:0a29  JNC 0x00bf:0a2e
  00bf:0a2b  JMP 0x00bf:0abc
  00bf:0a2e  LES BX,[0x0]
  00bf:0a32  PUSH ES
  00bf:0a33  PUSH BX
  00bf:0a34  MOV AX,word ptr [BP + -0x2]
  00bf:0a37  MOV CX,0x8
  00bf:0a3a  MUL CX
  00bf:0a3c  MOV SI,AX
  00bf:0a3e  LES BX,[BP + 0xe]
  00bf:0a41  LEA AX,[BX + SI]
  00bf:0a43  PUSH ES
  00bf:0a44  PUSH AX
  00bf:0a45  LEA AX,[BP + -0x12]
  00bf:0a48  PUSH SS
  00bf:0a49  PUSH AX
  00bf:0a4a  CALLF 0x00c5:04f7
  00bf:0a4f  CMP AX,0x2
  00bf:0a53  JGE 0x00bf:0a58
  00bf:0a55  JMP 0x00bf:0ab0
  00bf:0a58  LES BX,[BP + -0xa]
  00bf:0a5b  PUSH ES
  00bf:0a5c  PUSH BX
  00bf:0a5d  PUSH word ptr [BP + -0x6]
  00bf:0a60  LEA AX,[BP + -0x12]
  00bf:0a63  PUSH SS
  00bf:0a64  PUSH AX
  00bf:0a65  LES BX,[BP + 0x8]
  00bf:0a68  PUSH ES
  00bf:0a69  PUSH BX
  00bf:0a6a  MOV AL,0xff
  00bf:0a6c  PUSH AX
  00bf:0a6d  CALL 0x00bf:0581
  00bf:0a70  MOV word ptr [BP + -0x14],AX
  00bf:0a73  CMP AX,0xffff
  00bf:0a77  JLE 0x00bf:0a7c
  00bf:0a79  JMP 0x00bf:0ab0
  00bf:0a7c  LES BX,[0x0]
  00bf:0a80  MOV AX,word ptr ES:[BX + 0x18]
  00bf:0a84  LES BX,[0x0]
  00bf:0a88  CMP AX,word ptr ES:[BX + 0x90]
  00bf:0a8d  JNZ 0x00bf:0a92
  00bf:0a8f  JMP 0x00bf:0aa6
  00bf:0a92  LES BX,[0x0]
  00bf:0a96  PUSH word ptr ES:[BX + 0x18]
  00bf:0a9a  LES BX,[0x0]
  00bf:0a9e  PUSH word ptr ES:[BX + 0x90]
  00bf:0aa3  CALL 0x00bf:0512
  00bf:0aa6  MOV AX,word ptr [BP + -0x14]
  00bf:0aa9  MOV SP,BP
  00bf:0aab  POP BP
  00bf:0aac  POP DS
  00bf:0aad  RETF 0x14
  00bf:0ab0  MOV AX,word ptr [BP + -0x2]
  00bf:0ab3  INC AX
  00bf:0ab4  MOV word ptr [BP + -0x2],AX
  00bf:0ab7  JZ 0x00bf:0abc
  00bf:0ab9  JMP 0x00bf:0a22
  00bf:0abc  MOV AX,word ptr [BP + -0x4]
  00bf:0abf  INC AX
  00bf:0ac0  MOV word ptr [BP + -0x4],AX
  00bf:0ac3  JMP 0x00bf:09d5
  00bf:0ac6  LES BX,[0x0]
  00bf:0aca  MOV AX,word ptr ES:[BX + 0x18]
  00bf:0ace  LES BX,[0x0]
  00bf:0ad2  CMP AX,word ptr ES:[BX + 0x90]
  00bf:0ad7  JNZ 0x00bf:0adc
  00bf:0ad9  JMP 0x00bf:0af0
  00bf:0adc  LES BX,[0x0]
  00bf:0ae0  PUSH word ptr ES:[BX + 0x18]
  00bf:0ae4  LES BX,[0x0]
  00bf:0ae8  PUSH word ptr ES:[BX + 0x90]
  00bf:0aed  CALL 0x00bf:0512
  00bf:0af0  MOV AX,0x2
  00bf:0af3  MOV SP,BP
  00bf:0af5  POP BP
  00bf:0af6  POP DS
  00bf:0af7  RETF 0x14

DSHDSP_28_APR_84_0afa:
  00bf:0afa  PUSH DS
  00bf:0afb  MOV DS,word ptr CS:[0x0]
  00bf:0b00  PUSH BP
  00bf:0b01  MOV BP,SP
  00bf:0b03  SUB SP,0x14
  00bf:0b07  CALLF 0x00cd:0868
  00bf:0b0c  MOV word ptr [0x0],BX
  00bf:0b10  MOV word ptr [0x2],ES
  00bf:0b14  LES BX,[BP + 0x8]
  00bf:0b17  TEST byte ptr ES:[BX + 0x24],0x1
  00bf:0b1c  JNZ 0x00bf:0b21
  00bf:0b1e  JMP 0x00bf:0b2f
  00bf:0b21  LES BX,[0x0]
  00bf:0b25  MOV word ptr ES:[BX + 0x8e],0x1
  00bf:0b2c  JMP 0x00bf:0b41
  00bf:0b2f  LES BX,[0x0]
  00bf:0b33  MOV AX,word ptr ES:[BX + 0x90]
  00bf:0b38  LES BX,[0x0]
  00bf:0b3c  MOV word ptr ES:[BX + 0x8e],AX
  00bf:0b41  LES BX,[0x0]
  00bf:0b45  MOV AX,word ptr ES:[BX + 0x90]
  00bf:0b4a  LES BX,[0x0]
  00bf:0b4e  MOV word ptr ES:[BX + 0x18],AX
  00bf:0b52  MOV AX,word ptr [BP + 0x16]
  00bf:0b55  OR AX,word ptr [BP + 0x14]
  00bf:0b58  MOV AL,0xff
  00bf:0b5a  JNZ 0x00bf:0b5d
  00bf:0b5c  INC AX
  00bf:0b5d  LES BX,[BP + 0x8]
  00bf:0b60  CMP byte ptr ES:[BX + 0x3],0xff
  00bf:0b65  MOV CL,0xff
  00bf:0b67  JZ 0x00bf:0b6a
  00bf:0b69  INC CX
  00bf:0b6a  AND AL,CL
  00bf:0b6c  RCR AL,0x1
  00bf:0b6e  JC 0x00bf:0b73
  00bf:0b70  JMP 0x00bf:0b93
  00bf:0b73  LES BX,[0x0]
  00bf:0b77  PUSH ES
  00bf:0b78  PUSH BX
  00bf:0b79  LES BX,[BP + 0x14]
  00bf:0b7c  PUSH ES
  00bf:0b7d  PUSH BX
  00bf:0b7e  PUSH word ptr [BP + 0x12]
  00bf:0b81  CALLF 0x00cf:056b
  00bf:0b86  MOV word ptr [BP + -0x14],AX
  00bf:0b89  MOV AX,word ptr [BP + -0x14]
  00bf:0b8c  MOV SP,BP
  00bf:0b8e  POP BP
  00bf:0b8f  POP DS
  00bf:0b90  RETF 0x14
  00bf:0b93  LES BX,[0x0]
  00bf:0b97  MOV AX,word ptr ES:[BX + 0x8e]
  00bf:0b9c  LES BX,[0x0]
  00bf:0ba0  CMP AX,word ptr ES:[BX + 0x90]
  00bf:0ba5  JNZ 0x00bf:0baa
  00bf:0ba7  JMP 0x00bf:0bbf
  00bf:0baa  LES BX,[0x0]
  00bf:0bae  PUSH word ptr ES:[BX + 0x90]
  00bf:0bb3  LES BX,[0x0]
  00bf:0bb7  PUSH word ptr ES:[BX + 0x8e]
  00bf:0bbc  CALL 0x00bf:0512
  00bf:0bbf  MOV word ptr [BP + -0x4],0x0
  00bf:0bc4  MOV AX,word ptr [BP + 0x12]
  00bf:0bc7  CMP AX,word ptr [BP + -0x4]
  00bf:0bca  JA 0x00bf:0bcf
  00bf:0bcc  JMP 0x00bf:0c95
  00bf:0bcf  MOV SI,word ptr [BP + -0x4]
  00bf:0bd2  SHL SI,0x1
  00bf:0bd4  SHL SI,0x1
  00bf:0bd6  LES BX,[BP + 0x18]
  00bf:0bd9  LES AX,ES:[BX + SI]
  00bf:0bdc  MOV word ptr [BP + -0xa],AX
  00bf:0bdf  MOV word ptr [BP + -0x8],ES
  00bf:0be2  MOV DI,ES
  00bf:0be4  OR DI,AX
  00bf:0be6  JNZ 0x00bf:0beb
  00bf:0be8  JMP 0x00bf:0c8b
  00bf:0beb  MOV word ptr [BP + -0x2],0x0
  00bf:0bf0  MOV AX,word ptr [BP + 0xc]
  00bf:0bf3  DEC AX
  00bf:0bf4  CMP AX,word ptr [BP + -0x2]
  00bf:0bf7  JNC 0x00bf:0bfc
  00bf:0bf9  JMP 0x00bf:0c8b
  00bf:0bfc  LES BX,[0x0]
  00bf:0c00  PUSH ES
  00bf:0c01  PUSH BX
  00bf:0c02  MOV AX,word ptr [BP + -0x2]
  00bf:0c05  MOV CX,0x8
  00bf:0c08  MUL CX
  00bf:0c0a  MOV SI,AX
  00bf:0c0c  LES BX,[BP + 0xe]
  00bf:0c0f  LEA AX,[BX + SI]
  00bf:0c11  PUSH ES
  00bf:0c12  PUSH AX
  00bf:0c13  LEA AX,[BP + -0x12]
  00bf:0c16  PUSH SS
  00bf:0c17  PUSH AX
  00bf:0c18  CALLF 0x00c5:04f7
  00bf:0c1d  CMP AX,0x2
  00bf:0c21  JGE 0x00bf:0c26
  00bf:0c23  JMP 0x00bf:0c7f
  00bf:0c26  LES BX,[BP + -0xa]
  00bf:0c29  PUSH ES
  00bf:0c2a  PUSH BX
  00bf:0c2b  MOV AX,0xffff
  00bf:0c2e  PUSH AX
  00bf:0c2f  LEA AX,[BP + -0x12]
  00bf:0c32  PUSH SS
  00bf:0c33  PUSH AX
  00bf:0c34  LES BX,[BP + 0x8]
  00bf:0c37  PUSH ES
  00bf:0c38  PUSH BX
  00bf:0c39  MOV AL,0x0
  00bf:0c3b  PUSH AX
  00bf:0c3c  CALL 0x00bf:0581
  00bf:0c3f  MOV word ptr [BP + -0x14],AX
  00bf:0c42  CMP AX,0xffff
  00bf:0c46  JLE 0x00bf:0c4b
  00bf:0c48  JMP 0x00bf:0c7f
  00bf:0c4b  LES BX,[0x0]
  00bf:0c4f  MOV AX,word ptr ES:[BX + 0x18]
  00bf:0c53  LES BX,[0x0]
  00bf:0c57  CMP AX,word ptr ES:[BX + 0x90]
  00bf:0c5c  JNZ 0x00bf:0c61
  00bf:0c5e  JMP 0x00bf:0c75
  00bf:0c61  LES BX,[0x0]
  00bf:0c65  PUSH word ptr ES:[BX + 0x18]
  00bf:0c69  LES BX,[0x0]
  00bf:0c6d  PUSH word ptr ES:[BX + 0x90]
  00bf:0c72  CALL 0x00bf:0512
  00bf:0c75  MOV AX,word ptr [BP + -0x14]
  00bf:0c78  MOV SP,BP
  00bf:0c7a  POP BP
  00bf:0c7b  POP DS
  00bf:0c7c  RETF 0x14
  00bf:0c7f  MOV AX,word ptr [BP + -0x2]
  00bf:0c82  INC AX
  00bf:0c83  MOV word ptr [BP + -0x2],AX
  00bf:0c86  JZ 0x00bf:0c8b
  00bf:0c88  JMP 0x00bf:0bf0
  00bf:0c8b  MOV AX,word ptr [BP + -0x4]
  00bf:0c8e  INC AX
  00bf:0c8f  MOV word ptr [BP + -0x4],AX
  00bf:0c92  JMP 0x00bf:0bc4
  00bf:0c95  LES BX,[0x0]
  00bf:0c99  MOV AX,word ptr ES:[BX + 0x18]
  00bf:0c9d  LES BX,[0x0]
  00bf:0ca1  CMP AX,word ptr ES:[BX + 0x90]
  00bf:0ca6  JNZ 0x00bf:0cab
  00bf:0ca8  JMP 0x00bf:0cbf
  00bf:0cab  LES BX,[0x0]
  00bf:0caf  PUSH word ptr ES:[BX + 0x18]
  00bf:0cb3  LES BX,[0x0]
  00bf:0cb7  PUSH word ptr ES:[BX + 0x90]
  00bf:0cbc  CALL 0x00bf:0512
  00bf:0cbf  MOV AX,0x2
  00bf:0cc2  MOV SP,BP
  00bf:0cc4  POP BP
  00bf:0cc5  POP DS
  00bf:0cc6  RETF 0x14
