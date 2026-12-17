
UTTIME_0002:
  01ee:0002  PUSH DS
  01ee:0003  MOV DS,word ptr CS:[0x0]
  01ee:0008  PUSH BP
  01ee:0009  MOV BP,SP
  01ee:000b  SUB SP,0x16
  01ee:000e  MOV AL,0x0
  01ee:0010  LES DI,[BP + 0x8]
  01ee:0013  MOV CX,0x6
  01ee:0016  CLD
  01ee:0017  STOSB.REP ES:DI
  01ee:0019  MOV AX,0x0
  01ee:001c  PUSH AX
  01ee:001d  LEA AX,[BP + -0x16]
  01ee:0020  PUSH SS
  01ee:0021  PUSH AX
  01ee:0022  LEA AX,[BP + -0x2]
  01ee:0025  PUSH SS
  01ee:0026  PUSH AX
  01ee:0027  CALLF 0x01f6:001b
  01ee:002c  TEST word ptr [BP + -0x2],0xc0
  01ee:0031  JZ 0x01ee:0039
  01ee:0033  MOV AX,0xff00
  01ee:0036  JMP 0x01ee:00e2
  01ee:0039  MOV byte ptr [BP + -0x3],0x3
  01ee:003d  MOV byte ptr [BP + -0x5],0x0
  01ee:0041  MOV AL,byte ptr [BP + -0x5]
  01ee:0044  RCR AL,0x1
  01ee:0046  JC 0x01ee:0092
  01ee:0048  LEA SI,[BP + -0x13]
  01ee:004b  MOV BL,byte ptr [BP + -0x3]
  01ee:004e  MOV BH,0x0
  01ee:0050  LEA DI,[BX + 0x11]
  01ee:0054  MOV CX,0x3
  01ee:0057  PUSH DS
  01ee:0058  POP ES
  01ee:0059  PUSH SS
  01ee:005a  POP DS
  01ee:005b  CLD
  01ee:005c  MOV DX,CX
  01ee:005e  JCXZ 0x01ee:0066
  01ee:0060  CMPSB.REPE ES:DI,SI
  01ee:0062  JZ 0x01ee:005c
  01ee:0064  SUB DX,CX
  01ee:0066  DEC DX
  01ee:0067  PUSH ES
  01ee:0068  POP DS
  01ee:0069  CMP DX,-0x1
  01ee:006c  JNZ 0x01ee:0080
  01ee:006e  MOV AX,BX
  01ee:0070  MOV CX,0x3
  01ee:0073  XOR DX,DX
  01ee:0075  DIV CX
  01ee:0077  LES BX,[BP + 0x8]
  01ee:007a  MOV byte ptr ES:[BX + 0x1],AL
  01ee:007e  JMP 0x01ee:008c
  01ee:0080  MOV AL,byte ptr [BP + -0x3]
  01ee:0083  ADD AL,0x3
  01ee:0085  MOV byte ptr [BP + -0x3],AL
  01ee:0088  CMP AL,0x24
  01ee:008a  JBE 0x01ee:0041
  01ee:008c  MOV byte ptr [BP + -0x5],0xff
  01ee:0090  JMP 0x01ee:0041
  01ee:0092  LEA AX,[BP + -0x16]
  01ee:0095  PUSH SS
  01ee:0096  PUSH AX
  01ee:0097  CALL 0x01ee:061d
  01ee:009a  LES BX,[BP + 0x8]
  01ee:009d  MOV byte ptr ES:[BX],AL
  01ee:00a0  LEA AX,[BP + -0xf]
  01ee:00a3  PUSH SS
  01ee:00a4  PUSH AX
  01ee:00a5  CALL 0x01ee:061d
  01ee:00a8  MOV CL,0x8
  01ee:00aa  SHL AL,CL
  01ee:00ac  PUSH AX
  01ee:00ad  LEA CX,[BP + -0xd]
  01ee:00b0  PUSH SS
  01ee:00b1  PUSH CX
  01ee:00b2  CALL 0x01ee:061d
  01ee:00b5  POP CX
  01ee:00b6  ADD AL,CL
  01ee:00b8  MOV AH,0x0
  01ee:00ba  LES BX,[BP + 0x8]
  01ee:00bd  MOV word ptr ES:[BX + 0x2],AX
  01ee:00c1  LEA AX,[BP + -0xa]
  01ee:00c4  PUSH SS
  01ee:00c5  PUSH AX
  01ee:00c6  CALL 0x01ee:061d
  01ee:00c9  LES BX,[BP + 0x8]
  01ee:00cc  MOV byte ptr ES:[BX + 0x4],AL
  01ee:00d0  LEA AX,[BP + -0x7]
  01ee:00d3  PUSH SS
  01ee:00d4  PUSH AX
  01ee:00d5  CALL 0x01ee:061d
  01ee:00d8  LES BX,[BP + 0x8]
  01ee:00db  MOV byte ptr ES:[BX + 0x5],AL
  01ee:00df  MOV AX,0x2
  01ee:00e2  MOV SP,BP
  01ee:00e4  POP BP
  01ee:00e5  POP DS
  01ee:00e6  RETF 0x4

UTTIME_00e9:
  01ee:00e9  PUSH DS
  01ee:00ea  MOV DS,word ptr CS:[0x0]
  01ee:00ef  PUSH BP
  01ee:00f0  MOV BP,SP
  01ee:00f2  PUSH CX
  01ee:00f3  MOV AL,0x20
  01ee:00f5  LES DI,[BP + 0x8]
  01ee:00f8  MOV CX,0xf
  01ee:00fb  CLD
  01ee:00fc  STOSB.REP ES:DI
  01ee:00fe  LES BX,[BP + 0x8]
  01ee:0101  MOV byte ptr ES:[BX + 0xc],0x3a
  01ee:0106  LES SI,[BP + 0xc]
  01ee:0109  PUSH word ptr ES:[SI]
  01ee:010c  LES BX,[BP + 0x8]
  01ee:010f  PUSH ES
  01ee:0110  PUSH BX
  01ee:0111  CALL 0x01ee:05e5
  01ee:0114  LES BX,[BP + 0xc]
  01ee:0117  MOV AL,byte ptr ES:[BX + 0x1]
  01ee:011b  MOV CL,0x3
  01ee:011d  MUL CL
  01ee:011f  MOV byte ptr [BP + -0x1],AL
  01ee:0122  CMP AL,0x24
  01ee:0124  JBE 0x01ee:012a
  01ee:0126  MOV byte ptr [BP + -0x1],0x0
  01ee:012a  MOV BL,byte ptr [BP + -0x1]
  01ee:012d  MOV BH,0x0
  01ee:012f  LEA SI,[BX + 0x11]
  01ee:0133  LES BX,[BP + 0x8]
  01ee:0136  LEA DI,[BX + 0x3]
  01ee:0139  MOV CX,0x3
  01ee:013c  CLD
  01ee:013d  MOVSB.REP ES:DI,SI
  01ee:013f  LES BX,[BP + 0xc]
  01ee:0142  MOV AX,word ptr ES:[BX + 0x2]
  01ee:0146  MOV CX,0x64
  01ee:0149  XOR DX,DX
  01ee:014b  DIV CX
  01ee:014d  PUSH DX
  01ee:014e  LES BX,[BP + 0x8]
  01ee:0151  LEA AX,[BX + 0x7]
  01ee:0154  PUSH ES
  01ee:0155  PUSH AX
  01ee:0156  CALL 0x01ee:05e5
  01ee:0159  LES BX,[BP + 0xc]
  01ee:015c  PUSH word ptr ES:[BX + 0x4]
  01ee:0160  LES BX,[BP + 0x8]
  01ee:0163  LEA AX,[BX + 0xa]
  01ee:0166  PUSH ES
  01ee:0167  PUSH AX
  01ee:0168  CALL 0x01ee:05e5
  01ee:016b  LES BX,[BP + 0xc]
  01ee:016e  PUSH word ptr ES:[BX + 0x5]
  01ee:0172  LES BX,[BP + 0x8]
  01ee:0175  LEA AX,[BX + 0xd]
  01ee:0178  PUSH ES
  01ee:0179  PUSH AX
  01ee:017a  CALL 0x01ee:05e5
  01ee:017d  MOV SP,BP
  01ee:017f  POP BP
  01ee:0180  POP DS
  01ee:0181  RETF 0x8

UTTIME_0184:
  01ee:0184  PUSH DS
  01ee:0185  MOV DS,word ptr CS:[0x0]
  01ee:018a  PUSH BP
  01ee:018b  MOV BP,SP
  01ee:018d  SUB SP,0x174
  01ee:0191  LEA AX,[BP + 0xfea0]
  01ee:0195  PUSH SS
  01ee:0196  PUSH AX
  01ee:0197  MOV AX,0x160
  01ee:019a  PUSH AX
  01ee:019b  CALLF 0x01fa:013b
  01ee:01a0  CMP AX,0x2
  01ee:01a3  JZ 0x01ee:01ab
  01ee:01a5  MOV AX,0xfff7
  01ee:01a8  JMP 0x01ee:02a2
  01ee:01ab  MOV AL,byte ptr [BP + 0xfea5]
  01ee:01af  RCR AL,0x1
  01ee:01b1  JC 0x01ee:01b6
  01ee:01b3  JMP 0x01ee:029f
  01ee:01b6  LES SI,[BP + 0x8]
  01ee:01b9  LEA DI,[BP + 0xfe8d]
  01ee:01bd  MOV CX,0x11
  01ee:01c0  PUSH DS
  01ee:01c1  PUSH ES
  01ee:01c2  PUSH SS
  01ee:01c3  POP ES
  01ee:01c4  POP DS
  01ee:01c5  CLD
  01ee:01c6  MOVSB.REP ES:DI,SI
  01ee:01c8  POP DS
  01ee:01c9  MOV byte ptr [BP + 0xfe9f],0x0
  01ee:01ce  MOV AL,byte ptr [BP + 0xfe9f]
  01ee:01d2  CMP AL,0xc
  01ee:01d4  JA 0x01ee:0203
  01ee:01d6  MOV CL,0x3
  01ee:01d8  MUL CL
  01ee:01da  LEA SI,[BP + 0xfe90]
  01ee:01de  MOV BX,AX
  01ee:01e0  LEA DI,[BX + 0x11]
  01ee:01e4  MOV CH,0x0
  01ee:01e6  PUSH DS
  01ee:01e7  POP ES
  01ee:01e8  PUSH SS
  01ee:01e9  POP DS
  01ee:01ea  CLD
  01ee:01eb  MOV DX,CX
  01ee:01ed  JCXZ 0x01ee:01f5
  01ee:01ef  CMPSB.REPE ES:DI,SI
  01ee:01f1  JZ 0x01ee:01eb
  01ee:01f3  SUB DX,CX
  01ee:01f5  DEC DX
  01ee:01f6  PUSH ES
  01ee:01f7  POP DS
  01ee:01f8  CMP DX,-0x1
  01ee:01fb  JZ 0x01ee:0203
  01ee:01fd  INC byte ptr [BP + 0xfe9f]
  01ee:0201  JMP 0x01ee:01ce
  01ee:0203  MOV byte ptr [BP + 0xfe9e],0x0
  01ee:0208  MOV AL,byte ptr [BP + 0xfe9e]
  01ee:020c  MOV AH,0x0
  01ee:020e  CMP AX,0x10
  01ee:0211  JA 0x01ee:0220
  01ee:0213  MOV SI,AX
  01ee:0215  SUB byte ptr [BP + SI + 0xfe8d],0x30
  01ee:021a  INC byte ptr [BP + 0xfe9e]
  01ee:021e  JNZ 0x01ee:0208
  01ee:0220  LEA DI,[BP + 0xfe90]
  01ee:0224  MOV AL,0x0
  01ee:0226  MOV CX,0x3
  01ee:0229  PUSH SS
  01ee:022a  POP ES
  01ee:022b  CLD
  01ee:022c  STOSB.REP ES:DI
  01ee:022e  MOV AL,byte ptr [BP + 0xfe9f]
  01ee:0232  CMP AL,0x9
  01ee:0234  JBE 0x01ee:023f
  01ee:0236  MOV byte ptr [BP + 0xfe91],0x1
  01ee:023b  SUB AL,0xa
  01ee:023d  JMP 0x01ee:0243
  01ee:023f  MOV AL,byte ptr [BP + 0xfe9f]
  01ee:0243  MOV byte ptr [BP + 0xfe92],AL
  01ee:0247  MOV AL,0xff
  01ee:0249  OUT 0x51,AL
  01ee:024b  OUT 0x42,AL
  01ee:024d  LEA AX,[BP + 0xfe94]
  01ee:0251  PUSH SS
  01ee:0252  PUSH AX
  01ee:0253  CALL 0x01ee:0706
  01ee:0256  NOT AL
  01ee:0258  OUT 0x4a,AL
  01ee:025a  LEA AX,[BP + 0xfe96]
  01ee:025e  PUSH SS
  01ee:025f  PUSH AX
  01ee:0260  CALL 0x01ee:0706
  01ee:0263  NOT AL
  01ee:0265  OUT 0x49,AL
  01ee:0267  LEA AX,[BP + 0xfe91]
  01ee:026b  PUSH SS
  01ee:026c  PUSH AX
  01ee:026d  CALL 0x01ee:0706
  01ee:0270  NOT AL
  01ee:0272  OUT 0x47,AL
  01ee:0274  LEA AX,[BP + 0xfe8d]
  01ee:0278  PUSH SS
  01ee:0279  PUSH AX
  01ee:027a  CALL 0x01ee:0706
  01ee:027d  NOT AL
  01ee:027f  OUT 0x46,AL
  01ee:0281  LEA AX,[BP + 0xfe99]
  01ee:0285  PUSH SS
  01ee:0286  PUSH AX
  01ee:0287  CALL 0x01ee:0706
  01ee:028a  NOT AL
  01ee:028c  OUT 0x44,AL
  01ee:028e  LEA AX,[BP + 0xfe9c]
  01ee:0292  PUSH SS
  01ee:0293  PUSH AX
  01ee:0294  CALL 0x01ee:0706
  01ee:0297  NOT AL
  01ee:0299  OUT 0x43,AL
  01ee:029b  MOV AL,0xff
  01ee:029d  OUT 0x42,AL
  01ee:029f  MOV AX,0x2
  01ee:02a2  MOV SP,BP
  01ee:02a4  POP BP
  01ee:02a5  POP DS
  01ee:02a6  RETF 0x4

FUN_01ee_0438:
  01ee:0438  PUSH BP
  01ee:0439  MOV BP,SP
  01ee:043b  SUB SP,0xe
  01ee:043e  MOV AL,0x0
  01ee:0440  MOV byte ptr [BP + -0x9],AL
  01ee:0443  LES BX,[BP + 0x8]
  01ee:0446  MOV byte ptr ES:[BX],AL
  01ee:0449  CMP byte ptr [BP + 0xc],0x28
  01ee:044d  JBE 0x01ee:0456
  01ee:044f  MOV byte ptr ES:[BX],0x1
  01ee:0453  JMP 0x01ee:05cf
  01ee:0456  MOV SI,0x0
  01ee:0459  LES DI,[BP + 0x4]
  01ee:045c  MOV CX,0x11
  01ee:045f  CLD
  01ee:0460  MOVSB.REP ES:DI,SI
  01ee:0462  MOV byte ptr [BP + -0xc],0x1
  01ee:0466  CMP byte ptr [BP + -0xc],0x5
  01ee:046a  JBE 0x01ee:046f
  01ee:046c  JMP 0x01ee:05dc
  01ee:046f  MOV AL,0x1
  01ee:0471  PUSH AX
  01ee:0472  LES BX,[BP + 0xe]
  01ee:0475  PUSH ES
  01ee:0476  PUSH BX
  01ee:0477  PUSH word ptr [BP + 0xc]
  01ee:047a  LEA AX,[BP + -0x9]
  01ee:047d  PUSH SS
  01ee:047e  PUSH AX
  01ee:047f  LEA AX,[BP + -0xa]
  01ee:0482  PUSH SS
  01ee:0483  PUSH AX
  01ee:0484  CALL 0x01ee:0655
  01ee:0487  MOV word ptr [BP + -0x4],BX
  01ee:048a  MOV word ptr [BP + -0x2],ES
  01ee:048d  CMP byte ptr [BP + -0xc],0x2
  01ee:0491  JNZ 0x01ee:04d5
  01ee:0493  CMP byte ptr [BP + -0xa],0x3
  01ee:0497  JNZ 0x01ee:04d5
  01ee:0499  MOV byte ptr [BP + -0xb],0xd
  01ee:049d  MOV byte ptr [BP + -0xd],0x1
  01ee:04a1  MOV AL,byte ptr [BP + -0xd]
  01ee:04a4  CMP AL,0xc
  01ee:04a6  JA 0x01ee:04d3
  01ee:04a8  MOV CL,0x3
  01ee:04aa  MUL CL
  01ee:04ac  MOV BX,AX
  01ee:04ae  LEA SI,[BX + 0x11]
  01ee:04b2  MOV CH,0x0
  01ee:04b4  LES DI,[BP + -0x4]
  01ee:04b7  CLD
  01ee:04b8  MOV DX,CX
  01ee:04ba  JCXZ 0x01ee:04c2
  01ee:04bc  CMPSB.REPE ES:DI,SI
  01ee:04be  JZ 0x01ee:04b8
  01ee:04c0  SUB DX,CX
  01ee:04c2  DEC DX
  01ee:04c3  CMP DX,-0x1
  01ee:04c6  JNZ 0x01ee:04ce
  01ee:04c8  MOV AL,byte ptr [BP + -0xd]
  01ee:04cb  MOV byte ptr [BP + -0xb],AL
  01ee:04ce  INC byte ptr [BP + -0xd]
  01ee:04d1  JNZ 0x01ee:04a1
  01ee:04d3  JMP 0x01ee:052f
  01ee:04d5  MOV AL,byte ptr [BP + -0xa]
  01ee:04d8  CMP AL,0x1
  01ee:04da  JZ 0x01ee:04e0
  01ee:04dc  CMP AL,0x2
  01ee:04de  JNZ 0x01ee:0519
  01ee:04e0  MOV AL,byte ptr [BP + -0x9]
  01ee:04e3  DEC AL
  01ee:04e5  MOV AH,0x0
  01ee:04e7  LES BX,[BP + 0xe]
  01ee:04ea  MOV SI,AX
  01ee:04ec  MOV CL,byte ptr ES:[BX + SI]
  01ee:04ef  CMP CL,0x30
  01ee:04f2  JC 0x01ee:0519
  01ee:04f4  CMP CL,0x39
  01ee:04f7  JA 0x01ee:0519
  01ee:04f9  MOV AL,0x2
  01ee:04fb  CMP byte ptr [BP + -0xa],AL
  01ee:04fe  JNZ 0x01ee:0524
  01ee:0500  MOV CL,byte ptr [BP + -0x9]
  01ee:0503  SUB CL,AL
  01ee:0505  MOV CH,0x0
  01ee:0507  LES BX,[BP + 0xe]
  01ee:050a  MOV SI,CX
  01ee:050c  MOV DL,byte ptr ES:[BX + SI]
  01ee:050f  CMP DL,0x30
  01ee:0512  JC 0x01ee:0519
  01ee:0514  CMP DL,0x39
  01ee:0517  JBE 0x01ee:0524
  01ee:0519  MOV AL,byte ptr [BP + -0xc]
  01ee:051c  INC AL
  01ee:051e  LES BX,[BP + 0x8]
  01ee:0521  JMP 0x01ee:05cc
  01ee:0524  LES BX,[BP + -0x4]
  01ee:0527  PUSH ES
  01ee:0528  PUSH BX
  01ee:0529  CALL 0x01ee:061d
  01ee:052c  MOV byte ptr [BP + -0xb],AL
  01ee:052f  MOV BL,byte ptr [BP + -0xc]
  01ee:0532  MOV BH,0x0
  01ee:0534  SHL BX,0x1
  01ee:0536  JMP word ptr CS:[BX + 0x53b]
  01ee:0547  MOV AL,byte ptr [BP + -0xb]
  01ee:054a  OR AL,AL
  01ee:054c  JZ 0x01ee:05b7
  01ee:054e  CMP AL,0x1f
  01ee:0550  JA 0x01ee:05b7
  01ee:0552  MOV CL,0x2
  01ee:0554  JMP 0x01ee:0594
  01ee:0556  MOV AL,byte ptr [BP + -0xb]
  01ee:0559  OR AL,AL
  01ee:055b  JZ 0x01ee:05b7
  01ee:055d  CMP AL,0xc
  01ee:055f  JA 0x01ee:05b7
  01ee:0561  MOV CL,0x3
  01ee:0563  MUL CL
  01ee:0565  MOV BX,AX
  01ee:0567  LEA SI,[BX + 0x11]
  01ee:056b  LES BX,[BP + 0x4]
  01ee:056e  LEA DI,[BX + 0x3]
  01ee:0571  MOV CH,0x0
  01ee:0573  CLD
  01ee:0574  MOVSB.REP ES:DI,SI
  01ee:0576  JMP 0x01ee:05be
  01ee:0578  CMP byte ptr [BP + -0xb],0x63
  01ee:057c  JA 0x01ee:05b7
  01ee:057e  MOV CL,0xb
  01ee:0580  JMP 0x01ee:0594
  01ee:0582  CMP byte ptr [BP + -0xb],0x17
  01ee:0586  JA 0x01ee:05b7
  01ee:0588  MOV CL,0xe
  01ee:058a  JMP 0x01ee:0594
  01ee:058c  CMP byte ptr [BP + -0xb],0x3b
  01ee:0590  JA 0x01ee:05b7
  01ee:0592  MOV CL,0x11
  01ee:0594  MOV AL,byte ptr [BP + -0xa]
  01ee:0597  SUB CL,AL
  01ee:0599  MOV CH,0x0
  01ee:059b  LES BX,[BP + 0x4]
  01ee:059e  MOV SI,CX
  01ee:05a0  LEA DI,[BX + SI]
  01ee:05a2  MOV AH,0x0
  01ee:05a4  MOV CX,AX
  01ee:05a6  PUSH ES
  01ee:05a7  LES SI,[BP + -0x4]
  01ee:05aa  PUSH DS
  01ee:05ab  PUSH ES
  01ee:05ac  MOV ES,word ptr [BP + -0x10]
  01ee:05af  POP DS
  01ee:05b0  CLD
  01ee:05b1  MOVSB.REP ES:DI,SI
  01ee:05b3  POP DS
  01ee:05b4  POP CX
  01ee:05b5  JMP 0x01ee:05be
  01ee:05b7  LES BX,[BP + 0x8]
  01ee:05ba  MOV byte ptr ES:[BX],0x1
  01ee:05be  LES BX,[BP + 0x8]
  01ee:05c1  CMP byte ptr ES:[BX],0x1
  01ee:05c5  JNZ 0x01ee:05d4
  01ee:05c7  MOV AL,byte ptr [BP + -0xc]
  01ee:05ca  INC AL
  01ee:05cc  MOV byte ptr ES:[BX],AL
  01ee:05cf  MOV AX,0xfeff
  01ee:05d2  JMP 0x01ee:05df
  01ee:05d4  INC byte ptr [BP + -0xc]
  01ee:05d7  JZ 0x01ee:05dc
  01ee:05d9  JMP 0x01ee:0466
  01ee:05dc  MOV AX,0x2
  01ee:05df  MOV SP,BP
  01ee:05e1  POP BP
  01ee:05e2  RET 0xe

FUN_01ee_05e5:
  01ee:05e5  PUSH BP
  01ee:05e6  MOV BP,SP
  01ee:05e8  MOV AL,0x63
  01ee:05ea  CMP byte ptr [BP + 0x8],AL
  01ee:05ed  JBE 0x01ee:05f2
  01ee:05ef  MOV byte ptr [BP + 0x8],AL
  01ee:05f2  MOV AL,byte ptr [BP + 0x8]
  01ee:05f5  MOV AH,0x0
  01ee:05f7  MOV CX,0xa
  01ee:05fa  XOR DX,DX
  01ee:05fc  DIV CX
  01ee:05fe  MOV DX,0x30
  01ee:0601  ADD AX,DX
  01ee:0603  LES BX,[BP + 0x4]
  01ee:0606  MOV byte ptr ES:[BX],AL
  01ee:0609  MOV AL,byte ptr [BP + 0x8]
  01ee:060c  MOV AH,0x0
  01ee:060e  XOR DX,DX
  01ee:0610  DIV CX
  01ee:0612  ADD DX,0x30
  01ee:0615  MOV byte ptr ES:[BX + 0x1],DL
  01ee:0619  POP BP
  01ee:061a  RET 0x6

FUN_01ee_061d:
  01ee:061d  PUSH BP
  01ee:061e  MOV BP,SP
  01ee:0620  LES BX,[BP + 0x4]
  01ee:0623  MOV AL,byte ptr ES:[BX + 0x1]
  01ee:0627  CMP AL,0x30
  01ee:0629  JC 0x01ee:062f
  01ee:062b  CMP AL,0x39
  01ee:062d  JBE 0x01ee:0639
  01ee:062f  LES BX,[BP + 0x4]
  01ee:0632  MOV AL,byte ptr ES:[BX]
  01ee:0635  SUB AL,0x30
  01ee:0637  JMP 0x01ee:0651
  01ee:0639  LES BX,[BP + 0x4]
  01ee:063c  MOV AL,byte ptr ES:[BX]
  01ee:063f  MOV CL,0x30
  01ee:0641  SUB AL,CL
  01ee:0643  MOV DL,0xa
  01ee:0645  MUL DL
  01ee:0647  MOV DL,byte ptr ES:[BX + 0x1]
  01ee:064b  SUB DL,CL
  01ee:064d  MOV DH,0x0
  01ee:064f  ADD AX,DX
  01ee:0651  POP BP
  01ee:0652  RET 0x4

FUN_01ee_0655:
  01ee:0655  PUSH BP
  01ee:0656  MOV BP,SP
  01ee:0658  SUB SP,0x8
  01ee:065b  MOV AL,0x0
  01ee:065d  MOV byte ptr [BP + -0x7],AL
  01ee:0660  LES BX,[BP + 0x4]
  01ee:0663  MOV byte ptr ES:[BX],AL
  01ee:0666  MOV BX,0x0
  01ee:0669  MOV DX,BX
  01ee:066b  MOV word ptr [BP + -0x4],BX
  01ee:066e  MOV word ptr [BP + -0x2],DX
  01ee:0671  LES BX,[BP + 0x8]
  01ee:0674  MOV AL,byte ptr ES:[BX]
  01ee:0677  MOV byte ptr [BP + -0x6],AL
  01ee:067a  CMP AL,byte ptr [BP + 0xc]
  01ee:067d  JNC 0x01ee:06fd
  01ee:067f  MOV AL,byte ptr [BP + -0x6]
  01ee:0682  LES BX,[BP + 0x8]
  01ee:0685  MOV byte ptr ES:[BX],AL
  01ee:0688  LES BX,[BP + 0x8]
  01ee:068b  MOV AL,byte ptr ES:[BX]
  01ee:068e  CMP AL,byte ptr [BP + 0xc]
  01ee:0691  JA 0x01ee:06fd
  01ee:0693  LES BX,[BP + 0xe]
  01ee:0696  MOV AH,0x0
  01ee:0698  MOV SI,AX
  01ee:069a  MOV AL,byte ptr ES:[BX + SI]
  01ee:069d  MOV byte ptr [BP + -0x5],AL
  01ee:06a0  CMP AL,0x30
  01ee:06a2  JC 0x01ee:06a8
  01ee:06a4  CMP AL,0x39
  01ee:06a6  JBE 0x01ee:06b9
  01ee:06a8  MOV AL,byte ptr [BP + -0x5]
  01ee:06ab  CMP AL,0x41
  01ee:06ad  JC 0x01ee:06e1
  01ee:06af  CMP AL,0x5a
  01ee:06b1  JA 0x01ee:06e1
  01ee:06b3  CMP byte ptr [BP + 0x12],0x1
  01ee:06b7  JNZ 0x01ee:06e1
  01ee:06b9  INC byte ptr [BP + -0x7]
  01ee:06bc  MOV AX,word ptr [BP + -0x2]
  01ee:06bf  OR AX,word ptr [BP + -0x4]
  01ee:06c2  JNZ 0x01ee:06f5
  01ee:06c4  LES BX,[BP + 0xe]
  01ee:06c7  PUSH BX
  01ee:06c8  PUSH ES
  01ee:06c9  LES BX,[BP + 0x8]
  01ee:06cc  MOV AL,byte ptr ES:[BX]
  01ee:06cf  MOV AH,0x0
  01ee:06d1  MOV SI,AX
  01ee:06d3  POP DI
  01ee:06d4  POP BX
  01ee:06d5  MOV DI,ES
  01ee:06d7  LEA AX,[BX + SI]
  01ee:06d9  MOV word ptr [BP + -0x4],AX
  01ee:06dc  MOV word ptr [BP + -0x2],ES
  01ee:06df  JMP 0x01ee:06f5
  01ee:06e1  LES AX,[BP + -0x4]
  01ee:06e4  MOV DI,ES
  01ee:06e6  OR DI,AX
  01ee:06e8  JZ 0x01ee:06f5
  01ee:06ea  MOV CL,byte ptr [BP + -0x7]
  01ee:06ed  LES BX,[BP + 0x4]
  01ee:06f0  MOV byte ptr ES:[BX],CL
  01ee:06f3  JMP 0x01ee:06fd
  01ee:06f5  LES BX,[BP + 0x8]
  01ee:06f8  INC byte ptr ES:[BX]
  01ee:06fb  JNZ 0x01ee:0688
  01ee:06fd  LES BX,[BP + -0x4]
  01ee:0700  MOV SP,BP
  01ee:0702  POP BP
  01ee:0703  RET 0x10

FUN_01ee_0706:
  01ee:0706  PUSH BP
  01ee:0707  MOV BP,SP
  01ee:0709  LES BX,[BP + 0x4]
  01ee:070c  MOV AL,byte ptr ES:[BX]
  01ee:070f  MOV CL,0x4
  01ee:0711  SHL AL,CL
  01ee:0713  MOV CL,byte ptr ES:[BX + 0x1]
  01ee:0717  AND CL,0xf
  01ee:071a  OR AL,CL
  01ee:071c  POP BP
  01ee:071d  RET 0x4

FUN_01ee_0720:
  01ee:0720  PUSH BP
  01ee:0721  MOV BP,SP
  01ee:0723  MOV AL,byte ptr [BP + 0x8]
  01ee:0726  MOV CL,0x4
  01ee:0728  SHR AL,CL
  01ee:072a  LES BX,[BP + 0x4]
  01ee:072d  MOV byte ptr ES:[BX],AL
  01ee:0730  MOV AL,byte ptr [BP + 0x8]
  01ee:0733  AND AL,0xf
  01ee:0735  MOV byte ptr ES:[BX + 0x1],AL
  01ee:0739  POP BP
  01ee:073a  RET 0x6
