
caseD_25:
  000d:0002  PUSH BP
  000d:0003  MOV BP,SP
  000d:0005  SUB SP,0xa
  000d:0008  LES BX,[BP + 0xc]
  000d:000b  PUSH word ptr ES:[BX + 0xa]
  000d:000f  LES BX,[BP + 0x8]
  000d:0012  PUSH word ptr ES:[BX]
  000d:0015  LEA AX,[BP + -0x2]
  000d:0018  PUSH SS
  000d:0019  PUSH AX
  000d:001a  LEA AX,[BP + -0x8]
  000d:001d  PUSH SS
  000d:001e  PUSH AX
  000d:001f  CALLF 0x017e:0002
  000d:0024  LES BX,[BP + 0xc]
  000d:0027  PUSH word ptr ES:[BX + 0xc]
  000d:002b  LES BX,[BP + 0x8]
  000d:002e  PUSH word ptr ES:[BX + 0x2]
  000d:0032  LEA AX,[BP + -0x4]
  000d:0035  PUSH SS
  000d:0036  PUSH AX
  000d:0037  LEA AX,[BP + -0x6]
  000d:003a  PUSH SS
  000d:003b  PUSH AX
  000d:003c  CALLF 0x017e:0002
  000d:0041  MOV AX,0x1
  000d:0044  CMP word ptr [BP + -0x8],AX
  000d:0047  JBE 0x000d:004e
  000d:0049  CMP word ptr [BP + -0x6],AX
  000d:004c  JA 0x000d:0054
  000d:004e  MOV AX,0xfece
  000d:0051  JMP 0x000d:00e3
  000d:0054  LES BX,[BP + 0x10]
  000d:0057  PUSH ES
  000d:0058  PUSH BX
  000d:0059  PUSH word ptr [BP + -0x2]
  000d:005c  PUSH word ptr [BP + -0x4]
  000d:005f  PUSH word ptr [BP + -0x6]
  000d:0062  PUSH word ptr [BP + -0x8]
  000d:0065  CALLF 0x0180:004e
  000d:006a  MOV word ptr [BP + -0xa],AX
  000d:006d  CMP AX,-0x1
  000d:0070  JLE 0x000d:00e3
  000d:0072  LES BX,[BP + 0x10]
  000d:0075  PUSH ES
  000d:0076  PUSH BX
  000d:0077  MOV AX,0x0
  000d:007a  MOV DX,AX
  000d:007c  PUSH DX
  000d:007d  PUSH AX
  000d:007e  LES BX,[BP + 0xc]
  000d:0081  PUSH ES
  000d:0082  PUSH BX
  000d:0083  MOV AL,0x0
  000d:0085  PUSH AX
  000d:0086  CALLF 0x0106:0002
  000d:008b  MOV AX,word ptr [BP + -0x2]
  000d:008e  LES BX,[BP + 0xc]
  000d:0091  MOV word ptr ES:[BX + 0xa],AX
  000d:0095  MOV CX,word ptr [BP + -0x4]
  000d:0098  MOV word ptr ES:[BX + 0xc],CX
  000d:009c  LES SI,[BP + 0x4]
  000d:009f  MOV word ptr ES:[SI],AX
  000d:00a2  MOV word ptr ES:[SI + 0x2],CX
  000d:00a6  MOV DX,word ptr [BP + -0x8]
  000d:00a9  ADD AX,DX
  000d:00ab  DEC AX
  000d:00ac  LES BX,[BP + 0x8]
  000d:00af  MOV word ptr ES:[BX],AX
  000d:00b2  MOV AX,word ptr [BP + -0x6]
  000d:00b5  ADD CX,AX
  000d:00b7  DEC CX
  000d:00b8  MOV word ptr ES:[BX + 0x2],CX
  000d:00bc  LES BX,[BP + 0xc]
  000d:00bf  MOV word ptr ES:[BX + 0x13],AX
  000d:00c3  MOV word ptr ES:[BX + 0x11],DX
  000d:00c7  LES BX,[BP + 0x10]
  000d:00ca  PUSH ES
  000d:00cb  PUSH BX
  000d:00cc  MOV AX,0x0
  000d:00cf  MOV DX,AX
  000d:00d1  PUSH DX
  000d:00d2  PUSH AX
  000d:00d3  LES BX,[BP + 0xc]
  000d:00d6  PUSH ES
  000d:00d7  PUSH BX
  000d:00d8  MOV AL,0x0
  000d:00da  PUSH AX
  000d:00db  CALLF 0x0108:0002
  000d:00e0  MOV AX,0x2
  000d:00e3  MOV SP,BP
  000d:00e5  POP BP
  000d:00e6  RET 0x10

FUN_000d_00e9:
  000d:00e9  PUSH BP
  000d:00ea  MOV BP,SP
  000d:00ec  PUSH CX
  000d:00ed  LES BX,[BP + 0x10]
  000d:00f0  PUSH ES
  000d:00f1  PUSH BX
  000d:00f2  LES BX,[BP + 0x4]
  000d:00f5  PUSH word ptr ES:[BX]
  000d:00f8  PUSH word ptr ES:[BX + 0x2]
  000d:00fc  LES BX,[BP + 0xc]
  000d:00ff  PUSH word ptr ES:[BX + 0x13]
  000d:0103  PUSH word ptr ES:[BX + 0x11]
  000d:0107  CALLF 0x0180:004e
  000d:010c  CMP AX,-0x1
  000d:010f  JG 0x000d:0116
  000d:0111  MOV AX,0xfece
  000d:0114  JMP 0x000d:017e
  000d:0116  LES BX,[BP + 0x10]
  000d:0119  PUSH ES
  000d:011a  PUSH BX
  000d:011b  MOV AX,0x0
  000d:011e  MOV DX,AX
  000d:0120  PUSH DX
  000d:0121  PUSH AX
  000d:0122  LES BX,[BP + 0xc]
  000d:0125  PUSH ES
  000d:0126  PUSH BX
  000d:0127  MOV AL,0x0
  000d:0129  PUSH AX
  000d:012a  CALLF 0x0106:0002
  000d:012f  LES BX,[BP + 0x4]
  000d:0132  MOV AX,word ptr ES:[BX]
  000d:0135  LES SI,[BP + 0xc]
  000d:0138  MOV word ptr ES:[SI + 0xa],AX
  000d:013c  LES BX,[BP + 0x4]
  000d:013f  MOV CX,word ptr ES:[BX + 0x2]
  000d:0143  LES BX,[BP + 0xc]
  000d:0146  MOV word ptr ES:[BX + 0xc],CX
  000d:014a  ADD AX,word ptr ES:[BX + 0x11]
  000d:014e  LES SI,[BP + 0x8]
  000d:0151  MOV word ptr ES:[SI],AX
  000d:0154  LES BX,[BP + 0xc]
  000d:0157  ADD CX,word ptr ES:[BX + 0x13]
  000d:015b  LES SI,[BP + 0x8]
  000d:015e  MOV word ptr ES:[SI + 0x2],CX
  000d:0162  LES BX,[BP + 0x10]
  000d:0165  PUSH ES
  000d:0166  PUSH BX
  000d:0167  MOV AX,0x0
  000d:016a  MOV DX,AX
  000d:016c  PUSH DX
  000d:016d  PUSH AX
  000d:016e  LES BX,[BP + 0xc]
  000d:0171  PUSH ES
  000d:0172  PUSH BX
  000d:0173  MOV AL,0x0
  000d:0175  PUSH AX
  000d:0176  CALLF 0x0108:0002
  000d:017b  MOV AX,0x2
  000d:017e  MOV SP,BP
  000d:0180  POP BP
  000d:0181  RET 0x10

FUN_000d_0184:
  000d:0184  PUSH BP
  000d:0185  MOV BP,SP
  000d:0187  SUB SP,0x12
  000d:018a  LES BX,[BP + 0xc]
  000d:018d  LES AX,ES:[BX + 0x24]
  000d:0191  MOV word ptr [BP + -0x8],AX
  000d:0194  MOV word ptr [BP + -0x6],ES
  000d:0197  LES BX,[BP + 0xc]
  000d:019a  LES AX,ES:[BX + 0x2]
  000d:019e  MOV word ptr [BP + -0x4],AX
  000d:01a1  MOV word ptr [BP + -0x2],ES
  000d:01a4  LES BX,[BP + -0x8]
  000d:01a7  PUSH ES
  000d:01a8  PUSH BX
  000d:01a9  CALLF 0x0184:0002
  000d:01ae  MOV AL,0x0
  000d:01b0  MOV byte ptr [BP + -0x11],AL
  000d:01b3  MOV AH,0x0
  000d:01b5  MOV word ptr [BP + -0xe],AX
  000d:01b8  MOV AX,0xffff
  000d:01bb  CMP word ptr [BP + -0xe],AX
  000d:01be  JZ 0x000d:0206
  000d:01c0  MOV AL,byte ptr [BP + -0x11]
  000d:01c3  CMP AL,0xf
  000d:01c5  JNC 0x000d:0206
  000d:01c7  MOV CL,0x8
  000d:01c9  MUL CL
  000d:01cb  MOV BX,AX
  000d:01cd  LEA AX,[BX + 0x1]
  000d:01d0  MOV word ptr [BP + -0xc],AX
  000d:01d3  MOV word ptr [BP + -0xa],DS
  000d:01d6  LES BX,[BP + -0x8]
  000d:01d9  MOV CX,word ptr ES:[BX + 0x2]
  000d:01dd  MOV SI,word ptr ES:[BX + 0x6]
  000d:01e1  LEA SI,[BX + SI + 0x8]
  000d:01e4  MOV DI,AX
  000d:01e6  PUSH DS
  000d:01e7  PUSH ES
  000d:01e8  MOV ES,word ptr [BP + -0x14]
  000d:01eb  POP DS
  000d:01ec  CLD
  000d:01ed  MOV DX,CX
  000d:01ef  JCXZ 0x000d:01f7
  000d:01f1  CMPSB.REPE ES:DI,SI
  000d:01f3  JZ 0x000d:01ed
  000d:01f5  SUB DX,CX
  000d:01f7  DEC DX
  000d:01f8  POP DS
  000d:01f9  MOV word ptr [BP + -0xe],DX
  000d:01fc  CMP DX,-0x1
  000d:01ff  JZ 0x000d:01b8
  000d:0201  INC byte ptr [BP + -0x11]
  000d:0204  JMP 0x000d:01b8
  000d:0206  CMP word ptr [BP + -0xe],-0x1
  000d:020a  JNZ 0x000d:0224
  000d:020c  MOV AL,byte ptr [BP + -0x11]
  000d:020f  MOV CL,0x8
  000d:0211  MUL CL
  000d:0213  MOV BX,AX
  000d:0215  MOV CL,byte ptr [BX + 0x0]
  000d:0218  LES SI,[BP + 0x4]
  000d:021b  MOV byte ptr ES:[SI],CL
  000d:021e  CMP byte ptr [BX + 0x3],0x2
  000d:0222  JBE 0x000d:022a
  000d:0224  MOV AX,0xfef9
  000d:0227  JMP 0x000d:02d1
  000d:022a  LES BX,[BP + 0xc]
  000d:022d  PUSH ES
  000d:022e  PUSH BX
  000d:022f  MOV AX,0x0
  000d:0232  MOV DX,AX
  000d:0234  PUSH DX
  000d:0235  PUSH AX
  000d:0236  LES BX,[BP + 0x8]
  000d:0239  PUSH ES
  000d:023a  PUSH BX
  000d:023b  MOV AL,0x0
  000d:023d  PUSH AX
  000d:023e  CALLF 0x0106:0002
  000d:0243  MOV AL,byte ptr [BP + -0x11]
  000d:0246  MOV CL,0x8
  000d:0248  MUL CL
  000d:024a  MOV BX,AX
  000d:024c  MOV BL,byte ptr [BX + 0x3]
  000d:024f  MOV BH,0x0
  000d:0251  SHL BX,0x1
  000d:0253  JMP word ptr CS:[BX + 0x258]
  000d:025e  MOV AL,byte ptr [BP + -0x11]
  000d:0261  MOV CL,0x8
  000d:0263  MUL CL
  000d:0265  MOV BX,AX
  000d:0267  MOV CX,word ptr [BX + 0x6]
  000d:026a  LES SI,[BP + 0x8]
  000d:026d  MOV word ptr ES:[SI + 0x13],CX
  000d:0271  MOV AX,word ptr [BX + 0x4]
  000d:0274  JMP 0x000d:02a5
  000d:0276  LES BX,[BP + -0x4]
  000d:0279  MOV AX,word ptr ES:[BX + 0x5e]
  000d:027d  LES SI,[BP + 0x8]
  000d:0280  MOV word ptr ES:[SI + 0x13],AX
  000d:0284  PUSH ES
  000d:0285  LES BX,[BP + -0x4]
  000d:0288  MOV AX,word ptr ES:[BX + 0x60]
  000d:028c  JMP 0x000d:02a4
  000d:028e  LES BX,[BP + -0x4]
  000d:0291  MOV AX,word ptr ES:[BX + 0x5a]
  000d:0295  LES SI,[BP + 0x8]
  000d:0298  MOV word ptr ES:[SI + 0x13],AX
  000d:029c  PUSH ES
  000d:029d  LES BX,[BP + -0x4]
  000d:02a0  MOV AX,word ptr ES:[BX + 0x5c]
  000d:02a4  POP ES
  000d:02a5  MOV word ptr ES:[SI + 0x11],AX
  000d:02a9  MOV AX,0x0
  000d:02ac  LES BX,[BP + 0x8]
  000d:02af  MOV word ptr ES:[BX + 0xa],AX
  000d:02b3  MOV word ptr ES:[BX + 0xc],AX
  000d:02b7  LES BX,[BP + 0xc]
  000d:02ba  PUSH ES
  000d:02bb  PUSH BX
  000d:02bc  MOV CX,0x0
  000d:02bf  MOV DX,CX
  000d:02c1  PUSH DX
  000d:02c2  PUSH CX
  000d:02c3  LES BX,[BP + 0x8]
  000d:02c6  PUSH ES
  000d:02c7  PUSH BX
  000d:02c8  PUSH AX
  000d:02c9  CALLF 0x0108:0002
  000d:02ce  MOV AX,0x2
  000d:02d1  MOV SP,BP
  000d:02d3  POP BP
  000d:02d4  RET 0xc

DEBORD_12_APR_84_02d7:
  000d:02d7  PUSH DS
  000d:02d8  MOV DS,word ptr CS:[0x0]
  000d:02dd  PUSH BP
  000d:02de  MOV BP,SP
  000d:02e0  SUB SP,0xa
  000d:02e3  LES BX,[BP + 0x8]
  000d:02e6  LES AX,ES:[BX + 0x6]
  000d:02ea  MOV word ptr [BP + -0x4],AX
  000d:02ed  MOV word ptr [BP + -0x2],ES
  000d:02f0  PUSH ES
  000d:02f1  PUSH AX
  000d:02f2  MOV AX,0x12
  000d:02f5  PUSH AX
  000d:02f6  CALLF 0x01e2:0002
  000d:02fb  MOV word ptr [BP + -0x8],BX
  000d:02fe  MOV word ptr [BP + -0x6],ES
  000d:0301  LES BX,[BP + 0x8]
  000d:0304  PUSH ES
  000d:0305  PUSH BX
  000d:0306  CALLF 0x004b:0a1c
  000d:030b  MOV AH,0x0
  000d:030d  SHL AX,0x1
  000d:030f  MOV BX,AX
  000d:0311  JMP word ptr CS:[BX + 0x316]
  000d:032a  LES BX,[BP + -0x8]
  000d:032d  MOV word ptr ES:[BX + 0x5],0x0
  000d:0333  LES BX,[BP + 0x8]
  000d:0336  PUSH ES
  000d:0337  PUSH BX
  000d:0338  CALLF 0x0089:04c0
  000d:033d  MOV word ptr [BP + -0xa],AX
  000d:0340  JMP 0x000d:0345
  000d:0342  MOV AX,0x2
  000d:0345  MOV SP,BP
  000d:0347  POP BP
  000d:0348  POP DS
  000d:0349  RETF 0x4
  000d:034c  MOV word ptr [BP + -0xa],0xfef9
  000d:0351  MOV AX,word ptr [BP + -0xa]
  000d:0354  CMP AX,-0x1
  000d:0357  JG 0x000d:0301
  000d:0359  LES BX,[BP + 0x8]
  000d:035c  PUSH ES
  000d:035d  PUSH BX
  000d:035e  PUSH AX
  000d:035f  CALLF 0x0182:0002
  000d:0364  JMP 0x000d:0301

FUN_000d_0366:
  000d:0366  PUSH BP
  000d:0367  MOV BP,SP
  000d:0369  SUB SP,0x8
  000d:036c  LES BX,[BP + 0xe]
  000d:036f  PUSH ES
  000d:0370  PUSH BX
  000d:0371  MOV AX,0x0
  000d:0374  MOV DX,AX
  000d:0376  PUSH DX
  000d:0377  PUSH AX
  000d:0378  LES BX,[BP + 0xa]
  000d:037b  PUSH ES
  000d:037c  PUSH BX
  000d:037d  MOV AL,0x0
  000d:037f  PUSH AX
  000d:0380  CALLF 0x0106:0002
  000d:0385  LES BX,[BP + 0x6]
  000d:0388  PUSH ES
  000d:0389  PUSH BX
  000d:038a  MOV AX,0x12
  000d:038d  PUSH AX
  000d:038e  CALLF 0x01e2:0002
  000d:0393  MOV word ptr [BP + -0x4],BX
  000d:0396  MOV word ptr [BP + -0x2],ES
  000d:0399  PUSH ES
  000d:039a  PUSH BX
  000d:039b  MOV AX,0x0
  000d:039e  PUSH AX
  000d:039f  CALLF 0x0192:0002
  000d:03a4  LES BX,[BP + 0xa]
  000d:03a7  MOV word ptr ES:[BX + 0x7],AX
  000d:03ab  MOV SI,BX
  000d:03ad  PUSH ES
  000d:03ae  LES DI,[BP + -0x4]
  000d:03b1  MOV CX,0x16
  000d:03b4  PUSH DS
  000d:03b5  MOV DS,word ptr [BP + -0xa]
  000d:03b8  CLD
  000d:03b9  MOVSB.REP ES:DI,SI
  000d:03bb  POP DS
  000d:03bc  POP CX
  000d:03bd  LES BX,[BP + 0xa]
  000d:03c0  MOV AX,word ptr ES:[BX + 0xa]
  000d:03c4  LES SI,[BP + 0x6]
  000d:03c7  MOV word ptr ES:[SI + 0x8],AX
  000d:03cb  PUSH ES
  000d:03cc  LES BX,[BP + 0xa]
  000d:03cf  MOV AX,word ptr ES:[BX + 0xc]
  000d:03d3  POP ES
  000d:03d4  MOV word ptr ES:[SI + 0xa],AX
  000d:03d8  PUSH ES
  000d:03d9  LES BX,[BP + 0xa]
  000d:03dc  MOV AX,word ptr ES:[BX + 0x13]
  000d:03e0  POP ES
  000d:03e1  MOV word ptr ES:[SI + 0xc],AX
  000d:03e5  PUSH ES
  000d:03e6  LES BX,[BP + 0xa]
  000d:03e9  MOV AX,word ptr ES:[BX + 0x11]
  000d:03ed  POP ES
  000d:03ee  MOV word ptr ES:[SI + 0xe],AX
  000d:03f2  LES BX,[BP + 0xe]
  000d:03f5  PUSH ES
  000d:03f6  PUSH BX
  000d:03f7  LES BX,[BP + 0x6]
  000d:03fa  PUSH ES
  000d:03fb  PUSH BX
  000d:03fc  MOV AX,0xfffe
  000d:03ff  PUSH AX
  000d:0400  CALLF 0x0112:0002
  000d:0405  LES BX,[BP + 0xe]
  000d:0408  LES BX,ES:[BX + 0x1a]
  000d:040c  MOV word ptr [BP + -0x8],BX
  000d:040f  MOV word ptr [BP + -0x6],ES
  000d:0412  MOV AL,byte ptr [BP + 0x4]
  000d:0415  MOV byte ptr ES:[BX + 0x27],AL
  000d:0419  MOV SP,BP
  000d:041b  POP BP
  000d:041c  RET 0xe

DEBORD_12_APR_84_041f:
  000d:041f  PUSH DS
  000d:0420  MOV DS,word ptr CS:[0x0]
  000d:0425  PUSH BP
  000d:0426  MOV BP,SP
  000d:0428  SUB SP,0x2c
  000d:042b  LES BX,[BP + 0x8]
  000d:042e  LES AX,ES:[BX + 0x2]
  000d:0432  MOV word ptr [BP + -0x4],AX
  000d:0435  MOV word ptr [BP + -0x2],ES
  000d:0438  LES BX,[BP + 0x8]
  000d:043b  LES AX,ES:[BX + 0x6]
  000d:043f  MOV word ptr [BP + -0xc],AX
  000d:0442  MOV word ptr [BP + -0xa],ES
  000d:0445  PUSH ES
  000d:0446  PUSH AX
  000d:0447  MOV AX,0x12
  000d:044a  PUSH AX
  000d:044b  CALLF 0x01e2:0002
  000d:0450  MOV word ptr [BP + -0x10],BX
  000d:0453  MOV word ptr [BP + -0xe],ES
  000d:0456  LES BX,[BP + 0x8]
  000d:0459  LES BX,ES:[BX + 0x1a]
  000d:045d  MOV word ptr [BP + -0x8],BX
  000d:0460  MOV word ptr [BP + -0x6],ES
  000d:0463  MOV AL,byte ptr ES:[BX + 0x27]
  000d:0467  MOV byte ptr [BP + -0x2b],AL
  000d:046a  LES BX,[BP + -0x4]
  000d:046d  CMP byte ptr ES:[BX + 0x3],0x1
  000d:0472  JBE 0x000d:047a
  000d:0474  MOV AX,0xfeff
  000d:0477  JMP 0x000d:05a0
  000d:047a  LES BX,[BP + -0x4]
  000d:047d  CMP byte ptr ES:[BX + 0x3],0x1
  000d:0482  JNZ 0x000d:0491
  000d:0484  LES BX,[BP + 0x8]
  000d:0487  PUSH ES
  000d:0488  PUSH BX
  000d:0489  CALLF 0x000d:02d7
  000d:048e  JMP 0x000d:059d
  000d:0491  LES BX,[BP + -0x10]
  000d:0494  MOV AX,word ptr ES:[BX + 0x5]
  000d:0498  MOV word ptr [BP + -0x28],AX
  000d:049b  MOV word ptr ES:[BX + 0x5],0x0
  000d:04a1  LES BX,[BP + 0x8]
  000d:04a4  PUSH ES
  000d:04a5  PUSH BX
  000d:04a6  CALLF 0x0089:04c0
  000d:04ab  MOV word ptr [BP + -0x2a],AX
  000d:04ae  CMP AX,-0x1
  000d:04b1  JLE 0x000d:0477
  000d:04b3  LES SI,[BP + -0x10]
  000d:04b6  LEA DI,[BP + -0x26]
  000d:04b9  MOV CX,0x16
  000d:04bc  PUSH DS
  000d:04bd  PUSH ES
  000d:04be  PUSH SS
  000d:04bf  POP ES
  000d:04c0  POP DS
  000d:04c1  CLD
  000d:04c2  MOVSB.REP ES:DI,SI
  000d:04c4  POP DS
  000d:04c5  LES BX,[BP + -0x10]
  000d:04c8  PUSH ES
  000d:04c9  PUSH BX
  000d:04ca  MOV AX,0x4000
  000d:04cd  PUSH AX
  000d:04ce  CALLF 0x0192:0002
  000d:04d3  MOV word ptr [BP + -0x1f],AX
  000d:04d6  MOV word ptr [BP + -0x21],0x7ffe
  000d:04db  LES BX,[BP + 0x8]
  000d:04de  PUSH ES
  000d:04df  PUSH BX
  000d:04e0  MOV AX,0x0
  000d:04e3  MOV DX,AX
  000d:04e5  PUSH DX
  000d:04e6  PUSH AX
  000d:04e7  LEA AX,[BP + -0x26]
  000d:04ea  PUSH SS
  000d:04eb  PUSH AX
  000d:04ec  MOV AL,0x0
  000d:04ee  PUSH AX
  000d:04ef  CALLF 0x0108:0002
  000d:04f4  LES BX,[BP + 0x8]
  000d:04f7  PUSH ES
  000d:04f8  PUSH BX
  000d:04f9  CALLF 0x004b:0a1c
  000d:04fe  MOV AH,0x0
  000d:0500  SHL AX,0x1
  000d:0502  MOV BX,AX
  000d:0504  JMP word ptr CS:[BX + 0x509]
  000d:051d  LES BX,[BP + 0x8]
  000d:0520  PUSH ES
  000d:0521  PUSH BX
  000d:0522  LEA AX,[BP + -0x26]
  000d:0525  PUSH SS
  000d:0526  PUSH AX
  000d:0527  LES BX,[BP + -0x4]
  000d:052a  LEA AX,[BX + 0x18]
  000d:052d  PUSH ES
  000d:052e  PUSH AX
  000d:052f  LES BX,[BP + -0x4]
  000d:0532  LEA AX,[BX + 0x1c]
  000d:0535  PUSH ES
  000d:0536  PUSH AX
  000d:0537  CALL 0x000d:0002
  000d:053a  JMP 0x000d:0559
  000d:053c  LES BX,[BP + 0x8]
  000d:053f  PUSH ES
  000d:0540  PUSH BX
  000d:0541  LEA AX,[BP + -0x26]
  000d:0544  PUSH SS
  000d:0545  PUSH AX
  000d:0546  LES BX,[BP + -0x4]
  000d:0549  LEA AX,[BX + 0x18]
  000d:054c  PUSH ES
  000d:054d  PUSH AX
  000d:054e  LES BX,[BP + -0x4]
  000d:0551  LEA AX,[BX + 0x1c]
  000d:0554  PUSH ES
  000d:0555  PUSH AX
  000d:0556  CALL 0x000d:00e9
  000d:0559  MOV word ptr [BP + -0x2a],AX
  000d:055c  CMP AX,0x2
  000d:055f  JL 0x000d:05c3
  000d:0561  MOV byte ptr [BP + -0x2b],0x0
  000d:0565  JMP 0x000d:05c3
  000d:0567  LES AX,[BP + 0x8]
  000d:056a  PUSH ES
  000d:056b  PUSH AX
  000d:056c  LEA CX,[BP + -0x26]
  000d:056f  PUSH SS
  000d:0570  PUSH CX
  000d:0571  MOV BX,AX
  000d:0573  LES DI,ES:[BX + 0x6]
  000d:0577  PUSH ES
  000d:0578  PUSH DI
  000d:0579  PUSH word ptr [BP + -0x2b]
  000d:057c  CALL 0x000d:0366
  000d:057f  MOV AX,0x2
  000d:0582  JMP 0x000d:05a0
  000d:0584  MOV AX,word ptr [BP + -0x28]
  000d:0587  LES BX,[BP + -0x10]
  000d:058a  MOV word ptr ES:[BX + 0x5],AX
  000d:058e  AND word ptr [BP + -0x1f],0xbfff
  000d:0593  LES BX,[BP + 0x8]
  000d:0596  PUSH ES
  000d:0597  PUSH BX
  000d:0598  CALLF 0x0089:04c0
  000d:059d  MOV word ptr [BP + -0x2a],AX
  000d:05a0  MOV SP,BP
  000d:05a2  POP BP
  000d:05a3  POP DS
  000d:05a4  RETF 0x4
  000d:05a7  MOV word ptr [BP + -0x2a],0xfef9
  000d:05ac  JMP 0x000d:05c3
  000d:05ae  LES BX,[BP + 0x8]
  000d:05b1  PUSH ES
  000d:05b2  PUSH BX
  000d:05b3  LEA AX,[BP + -0x26]
  000d:05b6  PUSH SS
  000d:05b7  PUSH AX
  000d:05b8  LEA AX,[BP + -0x2b]
  000d:05bb  PUSH SS
  000d:05bc  PUSH AX
  000d:05bd  CALL 0x000d:0184
  000d:05c0  MOV word ptr [BP + -0x2a],AX
  000d:05c3  MOV AX,word ptr [BP + -0x2a]
  000d:05c6  CMP AX,-0x1
  000d:05c9  JG 0x000d:05d6
  000d:05cb  LES BX,[BP + 0x8]
  000d:05ce  PUSH ES
  000d:05cf  PUSH BX
  000d:05d0  PUSH AX
  000d:05d1  CALLF 0x0182:0002
  000d:05d6  JMP 0x000d:04f4
