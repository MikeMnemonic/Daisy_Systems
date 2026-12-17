
FUN_009d_0002:
  009d:0002  PUSH BP
  009d:0003  MOV BP,SP
  009d:0005  SUB SP,0x12
  009d:0008  MOV byte ptr [BP + -0x11],0x2
  009d:000c  LEA AX,[BP + 0x14]
  009d:000f  MOV word ptr [BP + -0x10],AX
  009d:0012  MOV word ptr [BP + -0xe],SS
  009d:0015  MOV byte ptr [BP + -0xc],0x4
  009d:0019  MOV AX,word ptr [BP + 0x14]
  009d:001c  MOV CX,0x5
  009d:001f  MUL CX
  009d:0021  LES BX,[BP + 0x10]
  009d:0024  MOV SI,AX
  009d:0026  LEA AX,[BX + SI]
  009d:0028  MOV word ptr [BP + -0xb],AX
  009d:002b  MOV word ptr [BP + -0x9],ES
  009d:002e  MOV AL,byte ptr [BP + 0x4]
  009d:0031  MOV byte ptr [BP + -0x7],AL
  009d:0034  LES AX,[BP + 0x6]
  009d:0037  MOV word ptr [BP + -0x6],AX
  009d:003a  MOV word ptr [BP + -0x4],ES
  009d:003d  LES BX,[BP + 0x16]
  009d:0040  PUSH ES
  009d:0041  PUSH BX
  009d:0042  MOV AX,0x0
  009d:0045  PUSH DS
  009d:0046  PUSH AX
  009d:0047  MOV AX,0x33
  009d:004a  PUSH AX
  009d:004b  MOV AX,0x3
  009d:004e  PUSH AX
  009d:004f  LEA AX,[BP + -0x11]
  009d:0052  PUSH SS
  009d:0053  PUSH AX
  009d:0054  CALLF 0x00e8:0922
  009d:0059  MOV word ptr [BP + -0x2],AX
  009d:005c  LES BX,[BP + 0xc]
  009d:005f  PUSH ES
  009d:0060  PUSH BX
  009d:0061  CALLF 0x009b:0002
  009d:0066  MOV word ptr [BP + -0x2],AX
  009d:0069  MOV CX,word ptr [BP + 0xa]
  009d:006c  CMP CX,AX
  009d:006e  JGE 0x009d:0073
  009d:0070  MOV word ptr [BP + -0x2],CX
  009d:0073  MOV AX,word ptr [BP + -0x2]
  009d:0076  MOV SP,BP
  009d:0078  POP BP
  009d:0079  RET 0x16

FUN_009d_007c:
  009d:007c  PUSH BP
  009d:007d  MOV BP,SP
  009d:007f  SUB SP,0xc
  009d:0082  MOV byte ptr [BP + -0xc],0x2
  009d:0086  LEA AX,[BP + 0x14]
  009d:0089  MOV word ptr [BP + -0xb],AX
  009d:008c  MOV word ptr [BP + -0x9],SS
  009d:008f  MOV byte ptr [BP + -0x7],0x4
  009d:0093  LEA AX,[BP + 0x10]
  009d:0096  MOV word ptr [BP + -0x6],AX
  009d:0099  MOV word ptr [BP + -0x4],SS
  009d:009c  MOV AL,byte ptr [BP + 0x4]
  009d:009f  MOV byte ptr [BP + -0x2],AL
  009d:00a2  LES AX,[BP + 0x6]
  009d:00a5  MOV word ptr [BP + -0x1],AX
  009d:00a8  MOV word ptr [BP + 0x1],ES
  009d:00ab  CMP word ptr [BP + 0xa],-0x1
  009d:00af  JNZ 0x009d:00bb
  009d:00b1  LES BX,[BP + 0x16]
  009d:00b4  PUSH ES
  009d:00b5  PUSH BX
  009d:00b6  MOV AX,0x81
  009d:00b9  JMP 0x009d:00d3
  009d:00bb  CMP word ptr [BP + 0xa],-0x2
  009d:00bf  JNZ 0x009d:00cb
  009d:00c1  LES BX,[BP + 0x16]
  009d:00c4  PUSH ES
  009d:00c5  PUSH BX
  009d:00c6  MOV AX,0x5a
  009d:00c9  JMP 0x009d:00d3
  009d:00cb  LES BX,[BP + 0x16]
  009d:00ce  PUSH ES
  009d:00cf  PUSH BX
  009d:00d0  MOV AX,0x33
  009d:00d3  PUSH DS
  009d:00d4  PUSH AX
  009d:00d5  MOV AX,0x27
  009d:00d8  PUSH AX
  009d:00d9  MOV AX,0x3
  009d:00dc  PUSH AX
  009d:00dd  LEA AX,[BP + -0xc]
  009d:00e0  PUSH SS
  009d:00e1  PUSH AX
  009d:00e2  CALLF 0x00e8:0922
  009d:00e7  MOV word ptr [BP + -0x2],AX
  009d:00ea  LES BX,[BP + 0xc]
  009d:00ed  PUSH ES
  009d:00ee  PUSH BX
  009d:00ef  CALLF 0x009b:0002
  009d:00f4  MOV word ptr [BP + -0x2],AX
  009d:00f7  MOV CX,word ptr [BP + 0xa]
  009d:00fa  CMP CX,AX
  009d:00fc  JGE 0x009d:0101
  009d:00fe  MOV word ptr [BP + -0x2],CX
  009d:0101  MOV AX,word ptr [BP + -0x2]
  009d:0104  MOV SP,BP
  009d:0106  POP BP
  009d:0107  RET 0x16

FUN_009d_010a:
  009d:010a  PUSH BP
  009d:010b  MOV BP,SP
  009d:010d  SUB SP,0xc
  009d:0110  MOV byte ptr [BP + -0xc],0x2
  009d:0114  LES BX,[BP + 0x10]
  009d:0117  LEA AX,[BX + 0x3]
  009d:011a  MOV word ptr [BP + -0xb],AX
  009d:011d  MOV word ptr [BP + -0x9],ES
  009d:0120  MOV byte ptr [BP + -0x7],0x4
  009d:0124  LEA AX,[BP + 0x10]
  009d:0127  MOV word ptr [BP + -0x6],AX
  009d:012a  MOV word ptr [BP + -0x4],SS
  009d:012d  MOV AL,byte ptr [BP + 0x4]
  009d:0130  MOV byte ptr [BP + -0x2],AL
  009d:0133  LES AX,[BP + 0x6]
  009d:0136  MOV word ptr [BP + -0x1],AX
  009d:0139  MOV word ptr [BP + 0x1],ES
  009d:013c  CMP word ptr [BP + 0xa],-0x1
  009d:0140  JNZ 0x009d:014c
  009d:0142  LES BX,[BP + 0x14]
  009d:0145  PUSH ES
  009d:0146  PUSH BX
  009d:0147  MOV AX,0xf6
  009d:014a  JMP 0x009d:0164
  009d:014c  CMP word ptr [BP + 0xa],-0x2
  009d:0150  JNZ 0x009d:015c
  009d:0152  LES BX,[BP + 0x14]
  009d:0155  PUSH ES
  009d:0156  PUSH BX
  009d:0157  MOV AX,0xcf
  009d:015a  JMP 0x009d:0164
  009d:015c  LES BX,[BP + 0x14]
  009d:015f  PUSH ES
  009d:0160  PUSH BX
  009d:0161  MOV AX,0xa8
  009d:0164  PUSH DS
  009d:0165  PUSH AX
  009d:0166  MOV AX,0x27
  009d:0169  PUSH AX
  009d:016a  MOV AX,0x3
  009d:016d  PUSH AX
  009d:016e  LEA AX,[BP + -0xc]
  009d:0171  PUSH SS
  009d:0172  PUSH AX
  009d:0173  CALLF 0x00e8:0922
  009d:0178  MOV word ptr [BP + -0x2],AX
  009d:017b  LES BX,[BP + 0xc]
  009d:017e  PUSH ES
  009d:017f  PUSH BX
  009d:0180  CALLF 0x009b:0002
  009d:0185  MOV word ptr [BP + -0x2],AX
  009d:0188  MOV CX,word ptr [BP + 0xa]
  009d:018b  CMP CX,AX
  009d:018d  JGE 0x009d:0192
  009d:018f  MOV word ptr [BP + -0x2],CX
  009d:0192  MOV AX,word ptr [BP + -0x2]
  009d:0195  MOV SP,BP
  009d:0197  POP BP
  009d:0198  RET 0x14

FUN_009d_019b:
  009d:019b  PUSH BP
  009d:019c  MOV BP,SP
  009d:019e  SUB SP,0x16
  009d:01a1  MOV AL,0x2
  009d:01a3  MOV byte ptr [BP + -0x16],AL
  009d:01a6  LES BX,[BP + 0x16]
  009d:01a9  LEA CX,[BX + 0x3]
  009d:01ac  MOV word ptr [BP + -0x15],CX
  009d:01af  MOV word ptr [BP + -0x13],ES
  009d:01b2  MOV byte ptr [BP + -0x11],AL
  009d:01b5  LEA AX,[BP + 0x14]
  009d:01b8  MOV word ptr [BP + -0x10],AX
  009d:01bb  MOV word ptr [BP + -0xe],SS
  009d:01be  MOV AL,0x4
  009d:01c0  MOV byte ptr [BP + -0xc],AL
  009d:01c3  LEA CX,[BP + 0x10]
  009d:01c6  MOV word ptr [BP + -0xb],CX
  009d:01c9  MOV word ptr [BP + -0x9],SS
  009d:01cc  MOV CL,byte ptr [BP + 0x4]
  009d:01cf  MOV byte ptr [BP + -0x7],CL
  009d:01d2  LES CX,[BP + 0x6]
  009d:01d5  MOV word ptr [BP + -0x6],CX
  009d:01d8  MOV word ptr [BP + -0x4],ES
  009d:01db  CMP word ptr [BP + 0xa],-0x1
  009d:01df  JNZ 0x009d:01f3
  009d:01e1  LES BX,[BP + 0x1a]
  009d:01e4  PUSH ES
  009d:01e5  PUSH BX
  009d:01e6  MOV CX,0x17f
  009d:01e9  PUSH DS
  009d:01ea  PUSH CX
  009d:01eb  MOV DI,0x31
  009d:01ee  PUSH DI
  009d:01ef  MOV AH,0x0
  009d:01f1  JMP 0x009d:0214
  009d:01f3  CMP word ptr [BP + 0xa],-0x2
  009d:01f7  JNZ 0x009d:0203
  009d:01f9  LES BX,[BP + 0x1a]
  009d:01fc  PUSH ES
  009d:01fd  PUSH BX
  009d:01fe  MOV AX,0x14e
  009d:0201  JMP 0x009d:020b
  009d:0203  LES BX,[BP + 0x1a]
  009d:0206  PUSH ES
  009d:0207  PUSH BX
  009d:0208  MOV AX,0x11d
  009d:020b  PUSH DS
  009d:020c  PUSH AX
  009d:020d  MOV AX,0x31
  009d:0210  PUSH AX
  009d:0211  MOV AX,0x4
  009d:0214  PUSH AX
  009d:0215  LEA AX,[BP + -0x16]
  009d:0218  PUSH SS
  009d:0219  PUSH AX
  009d:021a  CALLF 0x00e8:0922
  009d:021f  MOV word ptr [BP + -0x2],AX
  009d:0222  LES BX,[BP + 0xc]
  009d:0225  PUSH ES
  009d:0226  PUSH BX
  009d:0227  CALLF 0x009b:0002
  009d:022c  MOV word ptr [BP + -0x2],AX
  009d:022f  MOV CX,word ptr [BP + 0xa]
  009d:0232  CMP CX,AX
  009d:0234  JGE 0x009d:0239
  009d:0236  MOV word ptr [BP + -0x2],CX
  009d:0239  MOV AX,word ptr [BP + -0x2]
  009d:023c  MOV SP,BP
  009d:023e  POP BP
  009d:023f  RET 0x1a

DEVAL2_02_APR_84_0242:
  009d:0242  PUSH DS
  009d:0243  MOV DS,word ptr CS:[0x0]
  009d:0248  PUSH BP
  009d:0249  MOV BP,SP
  009d:024b  SUB SP,0x12
  009d:024e  MOV word ptr [BP + -0x10],0x2
  009d:0253  MOV AL,0x0
  009d:0255  LES DI,[BP + 0x8]
  009d:0258  MOV CX,0x80
  009d:025b  CLD
  009d:025c  STOSB.REP ES:DI
  009d:025e  LES BX,[BP + 0x10]
  009d:0261  LEA BX,[BX + 0x60]
  009d:0264  MOV word ptr [BP + -0x4],BX
  009d:0267  MOV word ptr [BP + -0x2],ES
  009d:026a  CMP word ptr ES:[BX + 0x8],0x0
  009d:026f  JNZ 0x009d:0276
  009d:0271  MOV AX,0x2
  009d:0274  JMP 0x009d:02d1
  009d:0276  LES BX,[BP + 0x10]
  009d:0279  LES AX,ES:[BX + 0x60]
  009d:027d  MOV word ptr [BP + -0x8],AX
  009d:0280  MOV word ptr [BP + -0x6],ES
  009d:0283  MOV word ptr [BP + -0xe],0x0
  009d:0288  LES BX,[BP + -0x4]
  009d:028b  MOV AX,word ptr ES:[BX + 0x8]
  009d:028f  DEC AX
  009d:0290  MOV CX,word ptr [BP + -0xe]
  009d:0293  CMP AX,CX
  009d:0295  JNC 0x009d:029a
  009d:0297  JMP 0x009d:0361
  009d:029a  MOV AX,CX
  009d:029c  MOV CX,0x5
  009d:029f  MUL CX
  009d:02a1  MOV SI,AX
  009d:02a3  LES BX,[BP + -0x8]
  009d:02a6  CMP byte ptr ES:[BX + SI],0x2
  009d:02aa  JZ 0x009d:02d4
  009d:02ac  LES BX,[BP + 0x14]
  009d:02af  PUSH ES
  009d:02b0  PUSH BX
  009d:02b1  PUSH word ptr [BP + -0xe]
  009d:02b4  LES BX,[BP + -0x8]
  009d:02b7  PUSH ES
  009d:02b8  PUSH BX
  009d:02b9  LES BX,[BP + 0xc]
  009d:02bc  PUSH ES
  009d:02bd  PUSH BX
  009d:02be  MOV AX,0xfffd
  009d:02c1  PUSH AX
  009d:02c2  MOV AX,0x1b0
  009d:02c5  PUSH DS
  009d:02c6  PUSH AX
  009d:02c7  MOV AX,0xe
  009d:02ca  PUSH AX
  009d:02cb  CALL 0x009d:0002
  009d:02ce  MOV word ptr [BP + -0x10],AX
  009d:02d1  JMP 0x009d:0364
  009d:02d4  MOV AX,word ptr [BP + -0xe]
  009d:02d7  MOV CX,0x5
  009d:02da  MUL CX
  009d:02dc  LES BX,[BP + -0x8]
  009d:02df  MOV SI,AX
  009d:02e1  LES AX,ES:[BX + SI + 0x1]
  009d:02e5  MOV word ptr [BP + -0xc],AX
  009d:02e8  MOV word ptr [BP + -0xa],ES
  009d:02eb  PUSH ES
  009d:02ec  PUSH AX
  009d:02ed  LES BX,[BP + 0x14]
  009d:02f0  PUSH ES
  009d:02f1  PUSH BX
  009d:02f2  MOV AX,0x629
  009d:02f5  PUSH DS
  009d:02f6  PUSH AX
  009d:02f7  MOV AX,0x6
  009d:02fa  PUSH AX
  009d:02fb  CALLF 0x009b:0037
  009d:0300  CMP AX,-0x1
  009d:0303  JG 0x009d:030c
  009d:0305  MOV word ptr [BP + -0x10],0xfffd
  009d:030a  JMP 0x009d:0351
  009d:030c  LES BX,[BP + 0x14]
  009d:030f  PUSH ES
  009d:0310  PUSH BX
  009d:0311  LES BX,[BP + 0x10]
  009d:0314  PUSH ES
  009d:0315  PUSH BX
  009d:0316  PUSH word ptr [BP + -0xe]
  009d:0319  LES BX,[BP + -0xc]
  009d:031c  PUSH ES
  009d:031d  PUSH BX
  009d:031e  LES BX,[BP + 0xc]
  009d:0321  PUSH ES
  009d:0322  PUSH BX
  009d:0323  LES BX,[BP + 0x8]
  009d:0326  PUSH ES
  009d:0327  PUSH BX
  009d:0328  CALL 0x009d:036b
  009d:032b  MOV word ptr [BP + -0x12],AX
  009d:032e  CMP word ptr [BP + -0x10],AX
  009d:0331  JLE 0x009d:0336
  009d:0333  MOV word ptr [BP + -0x10],AX
  009d:0336  LES BX,[BP + 0x8]
  009d:0339  INC word ptr ES:[BX + 0x2]
  009d:033d  PUSH ES
  009d:033e  LES SI,[BP + -0xc]
  009d:0341  MOV AX,word ptr ES:[SI + 0x3]
  009d:0345  MOV DX,0x0
  009d:0348  POP ES
  009d:0349  ADD word ptr ES:[BX + 0x4],AX
  009d:034d  ADC word ptr ES:[BX + 0x6],DX
  009d:0351  MOV AX,word ptr [BP + -0x10]
  009d:0354  CMP AX,-0x5
  009d:0357  JLE 0x009d:0364
  009d:0359  INC word ptr [BP + -0xe]
  009d:035c  JZ 0x009d:0361
  009d:035e  JMP 0x009d:0288
  009d:0361  MOV AX,word ptr [BP + -0x10]
  009d:0364  MOV SP,BP
  009d:0366  POP BP
  009d:0367  POP DS
  009d:0368  RETF 0x10

FUN_009d_036b:
  009d:036b  PUSH BP
  009d:036c  MOV BP,SP
  009d:036e  SUB SP,0x16
  009d:0371  MOV word ptr [BP + -0xa],0x2
  009d:0376  LES BX,[BP + 0xc]
  009d:0379  PUSH ES
  009d:037a  PUSH BX
  009d:037b  CALL 0x009d:04fc
  009d:037e  CMP AL,0xff
  009d:0380  JZ 0x009d:03a3
  009d:0382  LES BX,[BP + 0x16]
  009d:0385  PUSH ES
  009d:0386  PUSH BX
  009d:0387  PUSH word ptr [BP + 0x10]
  009d:038a  LES BX,[BP + 0xc]
  009d:038d  PUSH ES
  009d:038e  PUSH BX
  009d:038f  LES BX,[BP + 0x8]
  009d:0392  PUSH ES
  009d:0393  PUSH BX
  009d:0394  MOV AX,0xfffd
  009d:0397  PUSH AX
  009d:0398  MOV AX,0x1d0
  009d:039b  PUSH DS
  009d:039c  PUSH AX
  009d:039d  MOV AX,0x19
  009d:03a0  JMP 0x009d:046b
  009d:03a3  MOV AX,0x0
  009d:03a6  MOV word ptr [BP + -0x6],AX
  009d:03a9  MOV word ptr [BP + -0x8],AX
  009d:03ac  MOV AX,0x0
  009d:03af  MOV DX,AX
  009d:03b1  MOV word ptr [BP + -0x4],AX
  009d:03b4  MOV word ptr [BP + -0x2],DX
  009d:03b7  LES BX,[BP + 0xc]
  009d:03ba  PUSH ES
  009d:03bb  PUSH BX
  009d:03bc  LES BX,[BP + -0x4]
  009d:03bf  PUSH ES
  009d:03c0  PUSH BX
  009d:03c1  LEA AX,[BP + -0x4]
  009d:03c4  PUSH SS
  009d:03c5  PUSH AX
  009d:03c6  CALLF 0x002d:00d2
  009d:03cb  CMP AX,0x2
  009d:03ce  JL 0x009d:0445
  009d:03d0  LES BX,[BP + 0x16]
  009d:03d3  PUSH ES
  009d:03d4  PUSH BX
  009d:03d5  LES BX,[BP + 0x12]
  009d:03d8  PUSH ES
  009d:03d9  PUSH BX
  009d:03da  LES BX,[BP + -0x4]
  009d:03dd  PUSH ES
  009d:03de  PUSH BX
  009d:03df  LES BX,[BP + 0x8]
  009d:03e2  PUSH ES
  009d:03e3  PUSH BX
  009d:03e4  LES BX,[BP + 0x4]
  009d:03e7  PUSH ES
  009d:03e8  PUSH BX
  009d:03e9  CALL 0x009d:0528
  009d:03ec  MOV word ptr [BP + -0xc],AX
  009d:03ef  CMP word ptr [BP + -0xa],AX
  009d:03f2  JLE 0x009d:03f7
  009d:03f4  MOV word ptr [BP + -0xa],AX
  009d:03f7  MOV AX,word ptr [BP + -0xa]
  009d:03fa  CMP AX,-0x5
  009d:03fd  JLE 0x009d:0472
  009d:03ff  MOV AX,word ptr [BP + -0xc]
  009d:0402  CMP AX,-0x4
  009d:0405  JNZ 0x009d:0430
  009d:0407  MOV CX,word ptr [BP + -0x8]
  009d:040a  INC CX
  009d:040b  MOV word ptr [BP + -0x8],CX
  009d:040e  CMP CX,0x2
  009d:0411  JBE 0x009d:0430
  009d:0413  LES BX,[BP + 0x16]
  009d:0416  PUSH ES
  009d:0417  PUSH BX
  009d:0418  PUSH word ptr [BP + 0x10]
  009d:041b  LES BX,[BP + 0xc]
  009d:041e  PUSH ES
  009d:041f  PUSH BX
  009d:0420  LES BX,[BP + 0x8]
  009d:0423  PUSH ES
  009d:0424  PUSH BX
  009d:0425  PUSH AX
  009d:0426  MOV AX,0x1e9
  009d:0429  PUSH DS
  009d:042a  PUSH AX
  009d:042b  MOV AX,0x37
  009d:042e  JMP 0x009d:046b
  009d:0430  MOV word ptr [BP + -0x8],0x0
  009d:0435  LES BX,[BP + -0x4]
  009d:0438  CMP byte ptr ES:[BX + 0x5],0x0
  009d:043d  JZ 0x009d:0442
  009d:043f  INC word ptr [BP + -0x6]
  009d:0442  JMP 0x009d:03b7
  009d:0445  MOV AX,word ptr [BP + -0x2]
  009d:0448  OR AX,word ptr [BP + -0x4]
  009d:044b  JZ 0x009d:0475
  009d:044d  LES BX,[BP + 0x16]
  009d:0450  PUSH ES
  009d:0451  PUSH BX
  009d:0452  PUSH word ptr [BP + 0x10]
  009d:0455  LES BX,[BP + 0xc]
  009d:0458  PUSH ES
  009d:0459  PUSH BX
  009d:045a  LES BX,[BP + 0x8]
  009d:045d  PUSH ES
  009d:045e  PUSH BX
  009d:045f  MOV AX,0xfffd
  009d:0462  PUSH AX
  009d:0463  MOV AX,0x220
  009d:0466  PUSH DS
  009d:0467  PUSH AX
  009d:0468  MOV AX,0x1e
  009d:046b  PUSH AX
  009d:046c  CALL 0x009d:007c
  009d:046f  MOV word ptr [BP + -0xa],AX
  009d:0472  JMP 0x009d:04f6
  009d:0475  LES AX,[BP + 0xc]
  009d:0478  PUSH ES
  009d:0479  PUSH AX
  009d:047a  MOV BX,AX
  009d:047c  MOV AX,word ptr ES:[BX + 0x3]
  009d:0480  DEC AX
  009d:0481  PUSH AX
  009d:0482  CALLF 0x01e2:0002
  009d:0487  MOV word ptr [BP + -0x4],BX
  009d:048a  MOV word ptr [BP + -0x2],ES
  009d:048d  CMP byte ptr ES:[BX],0x3
  009d:0491  JZ 0x009d:04bd
  009d:0493  LES BX,[BP + 0x16]
  009d:0496  PUSH ES
  009d:0497  PUSH BX
  009d:0498  PUSH word ptr [BP + 0x10]
  009d:049b  LES BX,[BP + 0xc]
  009d:049e  PUSH ES
  009d:049f  PUSH BX
  009d:04a0  LES BX,[BP + 0x8]
  009d:04a3  PUSH ES
  009d:04a4  PUSH BX
  009d:04a5  MOV AX,0xfffd
  009d:04a8  PUSH AX
  009d:04a9  MOV AX,0x23e
  009d:04ac  PUSH DS
  009d:04ad  PUSH AX
  009d:04ae  MOV AX,0x19
  009d:04b1  PUSH AX
  009d:04b2  CALL 0x009d:007c
  009d:04b5  MOV word ptr [BP + -0xa],AX
  009d:04b8  CMP AX,-0x5
  009d:04bb  JLE 0x009d:04f6
  009d:04bd  LES BX,[BP + 0xc]
  009d:04c0  MOV AX,word ptr ES:[BX + 0xb]
  009d:04c4  CMP AX,word ptr [BP + -0x6]
  009d:04c7  JZ 0x009d:04f3
  009d:04c9  LES BX,[BP + 0x16]
  009d:04cc  PUSH ES
  009d:04cd  PUSH BX
  009d:04ce  PUSH word ptr [BP + 0x10]
  009d:04d1  LES BX,[BP + 0xc]
  009d:04d4  PUSH ES
  009d:04d5  PUSH BX
  009d:04d6  LES BX,[BP + 0x8]
  009d:04d9  PUSH ES
  009d:04da  PUSH BX
  009d:04db  MOV AX,0xffff
  009d:04de  PUSH AX
  009d:04df  MOV AX,0x257
  009d:04e2  PUSH DS
  009d:04e3  PUSH AX
  009d:04e4  MOV AX,0x31
  009d:04e7  PUSH AX
  009d:04e8  CALL 0x009d:007c
  009d:04eb  MOV word ptr [BP + -0xa],AX
  009d:04ee  CMP AX,-0x5
  009d:04f1  JLE 0x009d:04f6
  009d:04f3  MOV AX,word ptr [BP + -0xa]
  009d:04f6  MOV SP,BP
  009d:04f8  POP BP
  009d:04f9  RET 0x16

FUN_009d_04fc:
  009d:04fc  PUSH BP
  009d:04fd  MOV BP,SP
  009d:04ff  LES BX,[BP + 0x4]
  009d:0502  MOV AX,word ptr ES:[BX + 0x1]
  009d:0506  CMP AX,0xd
  009d:0509  JNZ 0x009d:051e
  009d:050b  CMP byte ptr ES:[BX],0x4
  009d:050f  JNZ 0x009d:051e
  009d:0511  MOV CX,word ptr ES:[BX + 0x3]
  009d:0515  SUB CX,AX
  009d:0517  DEC CX
  009d:0518  CMP CX,word ptr ES:[BX + 0x5]
  009d:051c  JZ 0x009d:0522
  009d:051e  MOV AL,0x0
  009d:0520  JMP 0x009d:0524
  009d:0522  MOV AL,0xff
  009d:0524  POP BP
  009d:0525  RET 0x4

FUN_009d_0528:
  009d:0528  PUSH BP
  009d:0529  MOV BP,SP
  009d:052b  SUB SP,0x1c
  009d:052e  MOV word ptr [BP + -0x10],0x2
  009d:0533  LES BX,[BP + 0xc]
  009d:0536  PUSH ES
  009d:0537  PUSH BX
  009d:0538  CALL 0x009d:06db
  009d:053b  CMP AL,0xff
  009d:053d  JZ 0x009d:055d
  009d:053f  LES BX,[BP + 0x14]
  009d:0542  PUSH ES
  009d:0543  PUSH BX
  009d:0544  LES BX,[BP + 0xc]
  009d:0547  PUSH ES
  009d:0548  PUSH BX
  009d:0549  LES BX,[BP + 0x8]
  009d:054c  PUSH ES
  009d:054d  PUSH BX
  009d:054e  MOV AX,0xfffc
  009d:0551  PUSH AX
  009d:0552  MOV AX,0x288
  009d:0555  PUSH DS
  009d:0556  PUSH AX
  009d:0557  MOV AX,0x18
  009d:055a  JMP 0x009d:06c9
  009d:055d  LES BX,[BP + 0xc]
  009d:0560  MOV AL,byte ptr ES:[BX + 0x5]
  009d:0564  MOV AH,0x0
  009d:0566  PUSH AX
  009d:0567  SHL AX,0x1
  009d:0569  MOV SI,AX
  009d:056b  LES BX,[BP + 0x4]
  009d:056e  INC word ptr ES:[BX + SI + 0x8]
  009d:0572  POP SI
  009d:0573  PUSH SI
  009d:0574  SHL SI,0x1
  009d:0576  SHL SI,0x1
  009d:0578  PUSH ES
  009d:0579  LES DI,[BP + 0xc]
  009d:057c  MOV AX,word ptr ES:[DI + 0x6]
  009d:0580  MOV DX,0x0
  009d:0583  POP ES
  009d:0584  ADD word ptr ES:[BX + SI + 0x1a],AX
  009d:0588  ADC word ptr ES:[BX + SI + 0x1c],DX
  009d:058c  POP AX
  009d:058d  OR AL,AL
  009d:058f  JNZ 0x009d:0597
  009d:0591  MOV AX,0x2
  009d:0594  JMP 0x009d:06d5
  009d:0597  LES BX,[BP + 0x10]
  009d:059a  LES BX,ES:[BX + 0x2]
  009d:059e  MOV word ptr [BP + -0x4],BX
  009d:05a1  MOV word ptr [BP + -0x2],ES
  009d:05a4  LES SI,[BP + 0xc]
  009d:05a7  MOV AX,word ptr ES:[SI + 0x8]
  009d:05ab  ADD AX,word ptr ES:[SI + 0xe]
  009d:05af  LES BX,[BP + -0x4]
  009d:05b2  CMP AX,word ptr ES:[BX + 0x5c]
  009d:05b6  JA 0x009d:05cc
  009d:05b8  LES SI,[BP + 0xc]
  009d:05bb  MOV AX,word ptr ES:[SI + 0xa]
  009d:05bf  ADD AX,word ptr ES:[SI + 0xc]
  009d:05c3  LES BX,[BP + -0x4]
  009d:05c6  CMP AX,word ptr ES:[BX + 0x5a]
  009d:05ca  JBE 0x009d:05f6
  009d:05cc  MOV AX,0xffff
  009d:05cf  MOV word ptr [BP + -0x12],AX
  009d:05d2  LES BX,[BP + 0x14]
  009d:05d5  PUSH ES
  009d:05d6  PUSH BX
  009d:05d7  LES BX,[BP + 0xc]
  009d:05da  PUSH ES
  009d:05db  PUSH BX
  009d:05dc  LES BX,[BP + 0x8]
  009d:05df  PUSH ES
  009d:05e0  PUSH BX
  009d:05e1  PUSH AX
  009d:05e2  MOV AX,0x306
  009d:05e5  PUSH DS
  009d:05e6  PUSH AX
  009d:05e7  MOV AX,0x3c
  009d:05ea  PUSH AX
  009d:05eb  CALL 0x009d:010a
  009d:05ee  MOV word ptr [BP + -0x10],AX
  009d:05f1  CMP AX,-0x5
  009d:05f4  JLE 0x009d:0594
  009d:05f6  MOV AX,0x0
  009d:05f9  MOV word ptr [BP + -0xe],AX
  009d:05fc  MOV CX,0x0
  009d:05ff  MOV DX,CX
  009d:0601  MOV word ptr [BP + -0x8],CX
  009d:0604  MOV word ptr [BP + -0x6],DX
  009d:0607  MOV word ptr [BP + -0xa],AX
  009d:060a  LES BX,[BP + 0xc]
  009d:060d  PUSH ES
  009d:060e  PUSH BX
  009d:060f  LES BX,[BP + -0x8]
  009d:0612  PUSH ES
  009d:0613  PUSH BX
  009d:0614  LEA AX,[BP + -0x8]
  009d:0617  PUSH SS
  009d:0618  PUSH AX
  009d:0619  LEA AX,[BP + -0xc]
  009d:061c  PUSH SS
  009d:061d  PUSH AX
  009d:061e  CALLF 0x002d:0199
  009d:0623  CMP AX,0x2
  009d:0626  JL 0x009d:06a3
  009d:0628  LES BX,[BP + 0x4]
  009d:062b  MOV AX,word ptr [BP + -0xc]
  009d:062e  ADD word ptr ES:[BX],AX
  009d:0631  MOV AX,word ptr [BP + -0xa]
  009d:0634  INC AX
  009d:0635  MOV word ptr [BP + -0xa],AX
  009d:0638  LES BX,[BP + 0x14]
  009d:063b  PUSH ES
  009d:063c  PUSH BX
  009d:063d  LES BX,[BP + 0xc]
  009d:0640  PUSH ES
  009d:0641  PUSH BX
  009d:0642  PUSH AX
  009d:0643  LES BX,[BP + -0x8]
  009d:0646  PUSH ES
  009d:0647  PUSH BX
  009d:0648  LES BX,[BP + 0x8]
  009d:064b  PUSH ES
  009d:064c  PUSH BX
  009d:064d  LES BX,[BP + 0x4]
  009d:0650  PUSH ES
  009d:0651  PUSH BX
  009d:0652  CALL 0x009d:074a
  009d:0655  MOV word ptr [BP + -0x12],AX
  009d:0658  CMP word ptr [BP + -0x10],AX
  009d:065b  JLE 0x009d:0660
  009d:065d  MOV word ptr [BP + -0x10],AX
  009d:0660  MOV AX,word ptr [BP + -0x10]
  009d:0663  CMP AX,-0x5
  009d:0666  JLE 0x009d:06d5
  009d:0668  MOV AX,word ptr [BP + -0x12]
  009d:066b  CMP AX,-0x4
  009d:066e  JNZ 0x009d:069b
  009d:0670  MOV word ptr [BP + -0x10],0xfffd
  009d:0675  MOV CX,word ptr [BP + -0xe]
  009d:0678  INC CX
  009d:0679  MOV word ptr [BP + -0xe],CX
  009d:067c  CMP CX,0x2
  009d:067f  JBE 0x009d:069b
  009d:0681  LES BX,[BP + 0x14]
  009d:0684  PUSH ES
  009d:0685  PUSH BX
  009d:0686  LES BX,[BP + 0xc]
  009d:0689  PUSH ES
  009d:068a  PUSH BX
  009d:068b  LES BX,[BP + 0x8]
  009d:068e  PUSH ES
  009d:068f  PUSH BX
  009d:0690  PUSH AX
  009d:0691  MOV AX,0x2a0
  009d:0694  PUSH DS
  009d:0695  PUSH AX
  009d:0696  MOV AX,0x37
  009d:0699  JMP 0x009d:06c9
  009d:069b  MOV word ptr [BP + -0xe],0x0
  009d:06a0  JMP 0x009d:060a
  009d:06a3  MOV AX,word ptr [BP + -0x6]
  009d:06a6  OR AX,word ptr [BP + -0x8]
  009d:06a9  JZ 0x009d:06d2
  009d:06ab  MOV AX,0xfffd
  009d:06ae  MOV word ptr [BP + -0x12],AX
  009d:06b1  LES BX,[BP + 0x14]
  009d:06b4  PUSH ES
  009d:06b5  PUSH BX
  009d:06b6  LES BX,[BP + 0xc]
  009d:06b9  PUSH ES
  009d:06ba  PUSH BX
  009d:06bb  LES BX,[BP + 0x8]
  009d:06be  PUSH ES
  009d:06bf  PUSH BX
  009d:06c0  PUSH AX
  009d:06c1  MOV AX,0x2d7
  009d:06c4  PUSH DS
  009d:06c5  PUSH AX
  009d:06c6  MOV AX,0x1e
  009d:06c9  PUSH AX
  009d:06ca  CALL 0x009d:010a
  009d:06cd  MOV word ptr [BP + -0x10],AX
  009d:06d0  JMP 0x009d:06d5
  009d:06d2  MOV AX,word ptr [BP + -0x10]
  009d:06d5  MOV SP,BP
  009d:06d7  POP BP
  009d:06d8  RET 0x14

FUN_009d_06db:
  009d:06db  PUSH BP
  009d:06dc  MOV BP,SP
  009d:06de  LES BX,[BP + 0x4]
  009d:06e1  CMP byte ptr ES:[BX + 0x5],0x8
  009d:06e6  JA 0x009d:0740
  009d:06e8  LES BX,[BP + 0x4]
  009d:06eb  CMP byte ptr ES:[BX],0x4
  009d:06ef  JNZ 0x009d:0740
  009d:06f1  LES BX,[BP + 0x4]
  009d:06f4  CMP byte ptr ES:[BX + 0x5],0x0
  009d:06f9  JNZ 0x009d:0707
  009d:06fb  MOV AX,word ptr ES:[BX + 0x1]
  009d:06ff  CMP AX,word ptr ES:[BX + 0x6]
  009d:0703  JZ 0x009d:0744
  009d:0705  JMP 0x009d:0740
  009d:0707  LES BX,[BP + 0x4]
  009d:070a  MOV AL,byte ptr ES:[BX + 0x5]
  009d:070e  CMP AL,0x1
  009d:0710  JZ 0x009d:072e
  009d:0712  CMP AL,0x2
  009d:0714  JZ 0x009d:072e
  009d:0716  CMP AL,0x3
  009d:0718  JZ 0x009d:072e
  009d:071a  CMP AL,0x4
  009d:071c  JZ 0x009d:072e
  009d:071e  CMP AL,0x5
  009d:0720  JZ 0x009d:072e
  009d:0722  CMP AL,0x6
  009d:0724  JZ 0x009d:072e
  009d:0726  CMP AL,0x7
  009d:0728  JZ 0x009d:072e
  009d:072a  CMP AL,0x8
  009d:072c  JNZ 0x009d:0740
  009d:072e  LES BX,[BP + 0x4]
  009d:0731  MOV AX,word ptr ES:[BX + 0x1]
  009d:0735  CMP AX,0x12
  009d:0738  JNZ 0x009d:0740
  009d:073a  CMP AX,word ptr ES:[BX + 0x6]
  009d:073e  JC 0x009d:0744
  009d:0740  MOV AL,0x0
  009d:0742  JMP 0x009d:0746
  009d:0744  MOV AL,0xff
  009d:0746  POP BP
  009d:0747  RET 0x4

FUN_009d_074a:
  009d:074a  PUSH BP
  009d:074b  MOV BP,SP
  009d:074d  SUB SP,0x1a
  009d:0750  MOV word ptr [BP + -0x8],0x2
  009d:0755  LES BX,[BP + 0xc]
  009d:0758  PUSH ES
  009d:0759  PUSH BX
  009d:075a  CALL 0x009d:0935
  009d:075d  CMP AL,0xff
  009d:075f  JZ 0x009d:0790
  009d:0761  MOV AX,0xfffc
  009d:0764  MOV word ptr [BP + -0xa],AX
  009d:0767  LES BX,[BP + 0x16]
  009d:076a  PUSH ES
  009d:076b  PUSH BX
  009d:076c  LES BX,[BP + 0x12]
  009d:076f  PUSH ES
  009d:0770  PUSH BX
  009d:0771  PUSH word ptr [BP + 0x10]
  009d:0774  LES BX,[BP + 0xc]
  009d:0777  PUSH ES
  009d:0778  PUSH BX
  009d:0779  LES BX,[BP + 0x8]
  009d:077c  PUSH ES
  009d:077d  PUSH BX
  009d:077e  PUSH AX
  009d:077f  MOV AX,0x342
  009d:0782  PUSH DS
  009d:0783  PUSH AX
  009d:0784  MOV AX,0x19
  009d:0787  PUSH AX
  009d:0788  CALL 0x009d:019b
  009d:078b  MOV word ptr [BP + -0x8],AX
  009d:078e  JMP 0x009d:07c7
  009d:0790  LES BX,[BP + 0xc]
  009d:0793  MOV AL,byte ptr ES:[BX + 0x3]
  009d:0797  MOV AH,0x0
  009d:0799  PUSH AX
  009d:079a  SHL AX,0x1
  009d:079c  MOV SI,AX
  009d:079e  LES BX,[BP + 0x4]
  009d:07a1  INC word ptr ES:[BX + SI + 0x3e]
  009d:07a5  POP SI
  009d:07a6  PUSH SI
  009d:07a7  SHL SI,0x1
  009d:07a9  SHL SI,0x1
  009d:07ab  PUSH ES
  009d:07ac  LES DI,[BP + 0xc]
  009d:07af  MOV AX,word ptr ES:[DI + 0x1]
  009d:07b3  MOV DX,0x0
  009d:07b6  POP ES
  009d:07b7  ADD word ptr ES:[BX + SI + 0x54],AX
  009d:07bb  ADC word ptr ES:[BX + SI + 0x56],DX
  009d:07bf  POP AX
  009d:07c0  OR AL,AL
  009d:07c2  JNZ 0x009d:07ca
  009d:07c4  MOV AX,0x2
  009d:07c7  JMP 0x009d:092f
  009d:07ca  LES BX,[BP + 0xc]
  009d:07cd  CMP byte ptr ES:[BX],0x1
  009d:07d1  JNZ 0x009d:0844
  009d:07d3  TEST word ptr ES:[BX + 0x5],0xfffe
  009d:07d9  JZ 0x009d:0844
  009d:07db  LES SI,[BP + 0x12]
  009d:07de  MOV AX,word ptr ES:[SI + 0x8]
  009d:07e2  LES BX,[BP + 0xc]
  009d:07e5  MOV CX,word ptr ES:[BX + 0xa]
  009d:07e9  CMP AX,CX
  009d:07eb  JA 0x009d:0812
  009d:07ed  LES SI,[BP + 0x12]
  009d:07f0  MOV DX,word ptr ES:[SI + 0xa]
  009d:07f4  LES BX,[BP + 0xc]
  009d:07f7  MOV SI,word ptr ES:[BX + 0xc]
  009d:07fb  CMP DX,SI
  009d:07fd  JA 0x009d:0812
  009d:07ff  LES DI,[BP + 0x12]
  009d:0802  ADD AX,word ptr ES:[DI + 0xe]
  009d:0806  CMP AX,CX
  009d:0808  JC 0x009d:0812
  009d:080a  ADD DX,word ptr ES:[DI + 0xc]
  009d:080e  CMP DX,SI
  009d:0810  JNC 0x009d:0844
  009d:0812  MOV AX,0xffff
  009d:0815  MOV word ptr [BP + -0xa],AX
  009d:0818  LES BX,[BP + 0x16]
  009d:081b  PUSH ES
  009d:081c  PUSH BX
  009d:081d  LES BX,[BP + 0x12]
  009d:0820  PUSH ES
  009d:0821  PUSH BX
  009d:0822  PUSH word ptr [BP + 0x10]
  009d:0825  LES BX,[BP + 0xc]
  009d:0828  PUSH ES
  009d:0829  PUSH BX
  009d:082a  LES BX,[BP + 0x8]
  009d:082d  PUSH ES
  009d:082e  PUSH BX
  009d:082f  PUSH AX
  009d:0830  MOV AX,0x35b
  009d:0833  PUSH DS
  009d:0834  PUSH AX
  009d:0835  MOV AX,0x2b
  009d:0838  PUSH AX
  009d:0839  CALL 0x009d:019b
  009d:083c  MOV word ptr [BP + -0x8],AX
  009d:083f  CMP AX,-0x5
  009d:0842  JLE 0x009d:07c7
  009d:0844  LES BX,[BP + 0xc]
  009d:0847  CMP byte ptr ES:[BX + 0x3],0x1
  009d:084c  JNZ 0x009d:086a
  009d:084e  LES BX,[BP + 0x16]
  009d:0851  PUSH ES
  009d:0852  PUSH BX
  009d:0853  LES BX,[BP + 0x12]
  009d:0856  PUSH ES
  009d:0857  PUSH BX
  009d:0858  PUSH word ptr [BP + 0x10]
  009d:085b  LES BX,[BP + 0xc]
  009d:085e  PUSH ES
  009d:085f  PUSH BX
  009d:0860  LES BX,[BP + 0x8]
  009d:0863  PUSH ES
  009d:0864  PUSH BX
  009d:0865  CALL 0x009d:09a2
  009d:0868  JMP 0x009d:08a2
  009d:086a  LES BX,[BP + 0xc]
  009d:086d  CMP byte ptr ES:[BX + 0x3],0x2
  009d:0872  JZ 0x009d:08ae
  009d:0874  LES BX,[BP + 0xc]
  009d:0877  CMP byte ptr ES:[BX + 0x3],0x3
  009d:087c  JZ 0x009d:08ae
  009d:087e  LES BX,[BP + 0xc]
  009d:0881  CMP byte ptr ES:[BX + 0x3],0x6
  009d:0886  JNZ 0x009d:08a4
  009d:0888  LES BX,[BP + 0x16]
  009d:088b  PUSH ES
  009d:088c  PUSH BX
  009d:088d  LES BX,[BP + 0x12]
  009d:0890  PUSH ES
  009d:0891  PUSH BX
  009d:0892  PUSH word ptr [BP + 0x10]
  009d:0895  LES BX,[BP + 0xc]
  009d:0898  PUSH ES
  009d:0899  PUSH BX
  009d:089a  LES BX,[BP + 0x8]
  009d:089d  PUSH ES
  009d:089e  PUSH BX
  009d:089f  CALL 0x009d:0d21
  009d:08a2  JMP 0x009d:091e
  009d:08a4  LES BX,[BP + 0xc]
  009d:08a7  CMP byte ptr ES:[BX + 0x3],0x7
  009d:08ac  JNZ 0x009d:08ca
  009d:08ae  LES BX,[BP + 0x16]
  009d:08b1  PUSH ES
  009d:08b2  PUSH BX
  009d:08b3  LES BX,[BP + 0x12]
  009d:08b6  PUSH ES
  009d:08b7  PUSH BX
  009d:08b8  PUSH word ptr [BP + 0x10]
  009d:08bb  LES BX,[BP + 0xc]
  009d:08be  PUSH ES
  009d:08bf  PUSH BX
  009d:08c0  LES BX,[BP + 0x8]
  009d:08c3  PUSH ES
  009d:08c4  PUSH BX
  009d:08c5  CALL 0x009d:0ba7
  009d:08c8  JMP 0x009d:091e
  009d:08ca  LES BX,[BP + 0xc]
  009d:08cd  CMP byte ptr ES:[BX + 0x3],0x8
  009d:08d2  JNZ 0x009d:08f0
  009d:08d4  LES BX,[BP + 0x16]
  009d:08d7  PUSH ES
  009d:08d8  PUSH BX
  009d:08d9  LES BX,[BP + 0x12]
  009d:08dc  PUSH ES
  009d:08dd  PUSH BX
  009d:08de  PUSH word ptr [BP + 0x10]
  009d:08e1  LES BX,[BP + 0xc]
  009d:08e4  PUSH ES
  009d:08e5  PUSH BX
  009d:08e6  LES BX,[BP + 0x8]
  009d:08e9  PUSH ES
  009d:08ea  PUSH BX
  009d:08eb  CALL 0x009d:0de1
  009d:08ee  JMP 0x009d:091e
  009d:08f0  LES BX,[BP + 0xc]
  009d:08f3  CMP byte ptr ES:[BX + 0x3],0xa
  009d:08f8  JZ 0x009d:0904
  009d:08fa  LES BX,[BP + 0xc]
  009d:08fd  CMP byte ptr ES:[BX + 0x3],0x9
  009d:0902  JNZ 0x009d:0921
  009d:0904  LES BX,[BP + 0x16]
  009d:0907  PUSH ES
  009d:0908  PUSH BX
  009d:0909  LES BX,[BP + 0x12]
  009d:090c  PUSH ES
  009d:090d  PUSH BX
  009d:090e  PUSH word ptr [BP + 0x10]
  009d:0911  LES BX,[BP + 0xc]
  009d:0914  PUSH ES
  009d:0915  PUSH BX
  009d:0916  LES BX,[BP + 0x8]
  009d:0919  PUSH ES
  009d:091a  PUSH BX
  009d:091b  CALL 0x009d:0fbc
  009d:091e  MOV word ptr [BP + -0xa],AX
  009d:0921  MOV AX,word ptr [BP + -0xa]
  009d:0924  CMP word ptr [BP + -0x8],AX
  009d:0927  JLE 0x009d:092c
  009d:0929  MOV word ptr [BP + -0x8],AX
  009d:092c  MOV AX,word ptr [BP + -0x8]
  009d:092f  MOV SP,BP
  009d:0931  POP BP
  009d:0932  RET 0x16

FUN_009d_0935:
  009d:0935  PUSH BP
  009d:0936  MOV BP,SP
  009d:0938  LES BX,[BP + 0x4]
  009d:093b  CMP byte ptr ES:[BX + 0x3],0xa
  009d:0940  JA 0x009d:0998
  009d:0942  LES BX,[BP + 0x4]
  009d:0945  MOV AL,0x1
  009d:0947  CMP byte ptr ES:[BX],AL
  009d:094a  JNZ 0x009d:0977
  009d:094c  MOV CL,byte ptr ES:[BX + 0x3]
  009d:0950  CMP CL,AL
  009d:0952  JZ 0x009d:0968
  009d:0954  CMP CL,0x2
  009d:0957  JZ 0x009d:0968
  009d:0959  CMP CL,0x3
  009d:095c  JZ 0x009d:0968
  009d:095e  CMP CL,0x7
  009d:0961  JZ 0x009d:0968
  009d:0963  CMP CL,0x8
  009d:0966  JNZ 0x009d:0998
  009d:0968  LES BX,[BP + 0x4]
  009d:096b  MOV AL,byte ptr ES:[BX + 0x9]
  009d:096f  OR AL,AL
  009d:0971  JZ 0x009d:099c
  009d:0973  CMP AL,0x3
  009d:0975  JMP 0x009d:0996
  009d:0977  LES BX,[BP + 0x4]
  009d:097a  CMP byte ptr ES:[BX],0x4
  009d:097e  JNZ 0x009d:0998
  009d:0980  MOV AL,byte ptr ES:[BX + 0x3]
  009d:0984  OR AL,AL
  009d:0986  JZ 0x009d:099c
  009d:0988  CMP AL,0x6
  009d:098a  JZ 0x009d:099c
  009d:098c  CMP AL,0x9
  009d:098e  JZ 0x009d:099c
  009d:0990  CMP AL,0x8
  009d:0992  JZ 0x009d:099c
  009d:0994  CMP AL,0xa
  009d:0996  JZ 0x009d:099c
  009d:0998  MOV AL,0x0
  009d:099a  JMP 0x009d:099e
  009d:099c  MOV AL,0xff
  009d:099e  POP BP
  009d:099f  RET 0x4

FUN_009d_09a2:
  009d:09a2  PUSH BP
  009d:09a3  MOV BP,SP
  009d:09a5  SUB SP,0xe
  009d:09a8  MOV AX,0x2
  009d:09ab  MOV word ptr [BP + -0xc],AX
  009d:09ae  LES BX,[BP + 0xe]
  009d:09b1  MOV CL,byte ptr ES:[BX + 0x5]
  009d:09b5  CMP CL,AL
  009d:09b7  JZ 0x009d:09be
  009d:09b9  CMP CL,0x5
  009d:09bc  JNZ 0x009d:09c8
  009d:09be  LES BX,[BP + 0x8]
  009d:09c1  CMP byte ptr ES:[BX + 0x9],0x3
  009d:09c6  JNZ 0x009d:09e1
  009d:09c8  LES BX,[BP + 0xe]
  009d:09cb  MOV AL,byte ptr ES:[BX + 0x5]
  009d:09cf  CMP AL,0x2
  009d:09d1  JZ 0x009d:0a16
  009d:09d3  CMP AL,0x5
  009d:09d5  JZ 0x009d:0a16
  009d:09d7  LES BX,[BP + 0x8]
  009d:09da  CMP byte ptr ES:[BX + 0x9],0x0
  009d:09df  JZ 0x009d:0a16
  009d:09e1  MOV AX,0xfffd
  009d:09e4  MOV word ptr [BP + -0xe],AX
  009d:09e7  LES BX,[BP + 0x12]
  009d:09ea  PUSH ES
  009d:09eb  PUSH BX
  009d:09ec  LES BX,[BP + 0xe]
  009d:09ef  PUSH ES
  009d:09f0  PUSH BX
  009d:09f1  PUSH word ptr [BP + 0xc]
  009d:09f4  LES BX,[BP + 0x8]
  009d:09f7  PUSH ES
  009d:09f8  PUSH BX
  009d:09f9  LES BX,[BP + 0x4]
  009d:09fc  PUSH ES
  009d:09fd  PUSH BX
  009d:09fe  PUSH AX
  009d:09ff  MOV AX,0x386
  009d:0a02  PUSH DS
  009d:0a03  PUSH AX
  009d:0a04  MOV AX,0x16
  009d:0a07  PUSH AX
  009d:0a08  CALL 0x009d:019b
  009d:0a0b  MOV word ptr [BP + -0xc],AX
  009d:0a0e  CMP AX,-0x5
  009d:0a11  JG 0x009d:0a16
  009d:0a13  JMP 0x009d:0ba1
  009d:0a16  LES BX,[BP + 0x8]
  009d:0a19  MOV AX,word ptr ES:[BX + 0x5]
  009d:0a1d  TEST AX,0xfffe
  009d:0a20  JNZ 0x009d:0a25
  009d:0a22  JMP 0x009d:0abd
  009d:0a25  LES SI,[BP + 0xe]
  009d:0a28  CMP byte ptr ES:[SI + 0x5],0x2
  009d:0a2d  JNZ 0x009d:0a34
  009d:0a2f  TEST AX,0x4
  009d:0a32  JZ 0x009d:0a88
  009d:0a34  LES BX,[BP + 0xe]
  009d:0a37  CMP byte ptr ES:[BX + 0x5],0x5
  009d:0a3c  JNZ 0x009d:0a49
  009d:0a3e  LES BX,[BP + 0x8]
  009d:0a41  TEST word ptr ES:[BX + 0x5],0x4
  009d:0a47  JZ 0x009d:0a88
  009d:0a49  LES BX,[BP + 0xe]
  009d:0a4c  CMP byte ptr ES:[BX + 0x5],0x1
  009d:0a51  JNZ 0x009d:0a5e
  009d:0a53  LES BX,[BP + 0x8]
  009d:0a56  TEST word ptr ES:[BX + 0x5],0x2
  009d:0a5c  JZ 0x009d:0a88
  009d:0a5e  LES BX,[BP + 0xe]
  009d:0a61  CMP byte ptr ES:[BX + 0x5],0x3
  009d:0a66  JNZ 0x009d:0a73
  009d:0a68  LES BX,[BP + 0x8]
  009d:0a6b  TEST word ptr ES:[BX + 0x5],0x8
  009d:0a71  JZ 0x009d:0a88
  009d:0a73  LES BX,[BP + 0xe]
  009d:0a76  CMP byte ptr ES:[BX + 0x5],0x4
  009d:0a7b  JNZ 0x009d:0abd
  009d:0a7d  LES BX,[BP + 0x8]
  009d:0a80  TEST word ptr ES:[BX + 0x5],0x10
  009d:0a86  JNZ 0x009d:0abd
  009d:0a88  MOV AX,0xffff
  009d:0a8b  MOV word ptr [BP + -0xe],AX
  009d:0a8e  LES BX,[BP + 0x12]
  009d:0a91  PUSH ES
  009d:0a92  PUSH BX
  009d:0a93  LES BX,[BP + 0xe]
  009d:0a96  PUSH ES
  009d:0a97  PUSH BX
  009d:0a98  PUSH word ptr [BP + 0xc]
  009d:0a9b  LES BX,[BP + 0x8]
  009d:0a9e  PUSH ES
  009d:0a9f  PUSH BX
  009d:0aa0  LES BX,[BP + 0x4]
  009d:0aa3  PUSH ES
  009d:0aa4  PUSH BX
  009d:0aa5  PUSH AX
  009d:0aa6  MOV AX,0x3b5
  009d:0aa9  PUSH DS
  009d:0aaa  PUSH AX
  009d:0aab  MOV AX,0x1a
  009d:0aae  PUSH AX
  009d:0aaf  CALL 0x009d:019b
  009d:0ab2  MOV word ptr [BP + -0xc],AX
  009d:0ab5  CMP AX,-0x5
  009d:0ab8  JG 0x009d:0abd
  009d:0aba  JMP 0x009d:0ba1
  009d:0abd  LES BX,[BP + 0x8]
  009d:0ac0  PUSH ES
  009d:0ac1  PUSH BX
  009d:0ac2  MOV AX,0xe
  009d:0ac5  PUSH AX
  009d:0ac6  CALLF 0x01e2:0002
  009d:0acb  MOV word ptr [BP + -0x4],BX
  009d:0ace  MOV word ptr [BP + -0x2],ES
  009d:0ad1  LES BX,[BP + 0x8]
  009d:0ad4  CMP byte ptr ES:[BX + 0x9],0x3
  009d:0ad9  JNZ 0x009d:0b0a
  009d:0adb  CMP word ptr ES:[BX + 0x1],0x10
  009d:0ae0  JZ 0x009d:0b46
  009d:0ae2  MOV AX,0xfffd
  009d:0ae5  MOV word ptr [BP + -0xe],AX
  009d:0ae8  LES BX,[BP + 0x12]
  009d:0aeb  PUSH ES
  009d:0aec  PUSH BX
  009d:0aed  LES BX,[BP + 0xe]
  009d:0af0  PUSH ES
  009d:0af1  PUSH BX
  009d:0af2  PUSH word ptr [BP + 0xc]
  009d:0af5  LES BX,[BP + 0x8]
  009d:0af8  PUSH ES
  009d:0af9  PUSH BX
  009d:0afa  LES BX,[BP + 0x4]
  009d:0afd  PUSH ES
  009d:0afe  PUSH BX
  009d:0aff  PUSH AX
  009d:0b00  MOV AX,0x39c
  009d:0b03  PUSH DS
  009d:0b04  PUSH AX
  009d:0b05  MOV AX,0x19
  009d:0b08  JMP 0x009d:0b43
  009d:0b0a  LES BX,[BP + -0x4]
  009d:0b0d  MOV AX,word ptr ES:[BX + 0x1]
  009d:0b11  ADD AX,0xe
  009d:0b14  LES BX,[BP + 0x8]
  009d:0b17  CMP AX,word ptr ES:[BX + 0x1]
  009d:0b1b  JZ 0x009d:0b46
  009d:0b1d  MOV AX,0xfffd
  009d:0b20  MOV word ptr [BP + -0xe],AX
  009d:0b23  LES BX,[BP + 0x12]
  009d:0b26  PUSH ES
  009d:0b27  PUSH BX
  009d:0b28  LES BX,[BP + 0xe]
  009d:0b2b  PUSH ES
  009d:0b2c  PUSH BX
  009d:0b2d  PUSH word ptr [BP + 0xc]
  009d:0b30  LES BX,[BP + 0x8]
  009d:0b33  PUSH ES
  009d:0b34  PUSH BX
  009d:0b35  LES BX,[BP + 0x4]
  009d:0b38  PUSH ES
  009d:0b39  PUSH BX
  009d:0b3a  PUSH AX
  009d:0b3b  MOV AX,0x3cf
  009d:0b3e  PUSH DS
  009d:0b3f  PUSH AX
  009d:0b40  MOV AX,0x18
  009d:0b43  PUSH AX
  009d:0b44  JMP 0x009d:0b96
  009d:0b46  LES BX,[BP + 0x8]
  009d:0b49  CMP byte ptr ES:[BX + 0x9],0x3
  009d:0b4e  JNZ 0x009d:0b55
  009d:0b50  MOV AX,0x2
  009d:0b53  JMP 0x009d:0ba1
  009d:0b55  LES BX,[BP + 0x8]
  009d:0b58  PUSH ES
  009d:0b59  PUSH BX
  009d:0b5a  LES BX,[BP + -0x4]
  009d:0b5d  PUSH ES
  009d:0b5e  PUSH BX
  009d:0b5f  LEA AX,[BP + -0x8]
  009d:0b62  PUSH SS
  009d:0b63  PUSH AX
  009d:0b64  LEA AX,[BP + -0xa]
  009d:0b67  PUSH SS
  009d:0b68  PUSH AX
  009d:0b69  CALLF 0x00a1:040c
  009d:0b6e  MOV word ptr [BP + -0xe],AX
  009d:0b71  CMP AX,-0x1
  009d:0b74  JG 0x009d:0b9e
  009d:0b76  LES BX,[BP + 0x12]
  009d:0b79  PUSH ES
  009d:0b7a  PUSH BX
  009d:0b7b  LES BX,[BP + 0xe]
  009d:0b7e  PUSH ES
  009d:0b7f  PUSH BX
  009d:0b80  PUSH word ptr [BP + 0xc]
  009d:0b83  LES BX,[BP + 0x8]
  009d:0b86  PUSH ES
  009d:0b87  PUSH BX
  009d:0b88  LES BX,[BP + 0x4]
  009d:0b8b  PUSH ES
  009d:0b8c  PUSH BX
  009d:0b8d  PUSH AX
  009d:0b8e  LES BX,[BP + -0x8]
  009d:0b91  PUSH ES
  009d:0b92  PUSH BX
  009d:0b93  PUSH word ptr [BP + -0xa]
  009d:0b96  CALL 0x009d:019b
  009d:0b99  MOV word ptr [BP + -0xc],AX
  009d:0b9c  JMP 0x009d:0ba1
  009d:0b9e  MOV AX,word ptr [BP + -0xc]
  009d:0ba1  MOV SP,BP
  009d:0ba3  POP BP
  009d:0ba4  RET 0x12

FUN_009d_0ba7:
  009d:0ba7  PUSH BP
  009d:0ba8  MOV BP,SP
  009d:0baa  SUB SP,0xe
  009d:0bad  MOV word ptr [BP + -0xc],0x2
  009d:0bb2  LES BX,[BP + 0x8]
  009d:0bb5  CMP byte ptr ES:[BX + 0x9],0x0
  009d:0bba  JZ 0x009d:0be5
  009d:0bbc  MOV AX,0xfffd
  009d:0bbf  MOV word ptr [BP + -0xe],AX
  009d:0bc2  LES BX,[BP + 0x12]
  009d:0bc5  PUSH ES
  009d:0bc6  PUSH BX
  009d:0bc7  LES BX,[BP + 0xe]
  009d:0bca  PUSH ES
  009d:0bcb  PUSH BX
  009d:0bcc  PUSH word ptr [BP + 0xc]
  009d:0bcf  LES BX,[BP + 0x8]
  009d:0bd2  PUSH ES
  009d:0bd3  PUSH BX
  009d:0bd4  LES BX,[BP + 0x4]
  009d:0bd7  PUSH ES
  009d:0bd8  PUSH BX
  009d:0bd9  PUSH AX
  009d:0bda  MOV AX,0x3ff
  009d:0bdd  PUSH DS
  009d:0bde  PUSH AX
  009d:0bdf  MOV AX,0x16
  009d:0be2  JMP 0x009d:0ccc
  009d:0be5  LES BX,[BP + 0x8]
  009d:0be8  MOV AX,word ptr ES:[BX + 0x5]
  009d:0bec  TEST AX,0xfffe
  009d:0bef  JZ 0x009d:0c56
  009d:0bf1  CMP byte ptr ES:[BX + 0x3],0x2
  009d:0bf6  JNZ 0x009d:0bfd
  009d:0bf8  TEST AX,0x204
  009d:0bfb  JZ 0x009d:0c21
  009d:0bfd  LES BX,[BP + 0x8]
  009d:0c00  CMP byte ptr ES:[BX + 0x3],0x3
  009d:0c05  JNZ 0x009d:0c0f
  009d:0c07  TEST word ptr ES:[BX + 0x5],0x20
  009d:0c0d  JZ 0x009d:0c21
  009d:0c0f  LES BX,[BP + 0x8]
  009d:0c12  CMP byte ptr ES:[BX + 0x3],0x7
  009d:0c17  JNZ 0x009d:0c56
  009d:0c19  TEST word ptr ES:[BX + 0x5],0x40
  009d:0c1f  JNZ 0x009d:0c56
  009d:0c21  MOV AX,0xffff
  009d:0c24  MOV word ptr [BP + -0xe],AX
  009d:0c27  LES BX,[BP + 0x12]
  009d:0c2a  PUSH ES
  009d:0c2b  PUSH BX
  009d:0c2c  LES BX,[BP + 0xe]
  009d:0c2f  PUSH ES
  009d:0c30  PUSH BX
  009d:0c31  PUSH word ptr [BP + 0xc]
  009d:0c34  LES BX,[BP + 0x8]
  009d:0c37  PUSH ES
  009d:0c38  PUSH BX
  009d:0c39  LES BX,[BP + 0x4]
  009d:0c3c  PUSH ES
  009d:0c3d  PUSH BX
  009d:0c3e  PUSH AX
  009d:0c3f  MOV AX,0x42e
  009d:0c42  PUSH DS
  009d:0c43  PUSH AX
  009d:0c44  MOV AX,0x1a
  009d:0c47  PUSH AX
  009d:0c48  CALL 0x009d:019b
  009d:0c4b  MOV word ptr [BP + -0xc],AX
  009d:0c4e  CMP AX,-0x5
  009d:0c51  JG 0x009d:0c56
  009d:0c53  JMP 0x009d:0d1b
  009d:0c56  LES BX,[BP + 0x8]
  009d:0c59  PUSH ES
  009d:0c5a  PUSH BX
  009d:0c5b  MOV AX,0xe
  009d:0c5e  PUSH AX
  009d:0c5f  CALLF 0x01e2:0002
  009d:0c64  MOV word ptr [BP + -0x4],BX
  009d:0c67  MOV word ptr [BP + -0x2],ES
  009d:0c6a  MOV AX,word ptr ES:[BX + 0x1]
  009d:0c6e  ADD AX,0xe
  009d:0c71  LES BX,[BP + 0x8]
  009d:0c74  CMP AX,word ptr ES:[BX + 0x1]
  009d:0c78  JZ 0x009d:0c9d
  009d:0c7a  MOV AX,0xfffd
  009d:0c7d  MOV word ptr [BP + -0xe],AX
  009d:0c80  LES BX,[BP + 0x12]
  009d:0c83  PUSH ES
  009d:0c84  PUSH BX
  009d:0c85  LES BX,[BP + 0xe]
  009d:0c88  PUSH ES
  009d:0c89  PUSH BX
  009d:0c8a  PUSH word ptr [BP + 0xc]
  009d:0c8d  LES BX,[BP + 0x8]
  009d:0c90  PUSH ES
  009d:0c91  PUSH BX
  009d:0c92  LES BX,[BP + 0x4]
  009d:0c95  PUSH ES
  009d:0c96  PUSH BX
  009d:0c97  PUSH AX
  009d:0c98  MOV AX,0x448
  009d:0c9b  JMP 0x009d:0cc7
  009d:0c9d  LES BX,[BP + -0x4]
  009d:0ca0  CMP byte ptr ES:[BX],0x0
  009d:0ca4  JZ 0x009d:0ccf
  009d:0ca6  MOV AX,0xfffd
  009d:0ca9  MOV word ptr [BP + -0xe],AX
  009d:0cac  LES BX,[BP + 0x12]
  009d:0caf  PUSH ES
  009d:0cb0  PUSH BX
  009d:0cb1  LES BX,[BP + 0xe]
  009d:0cb4  PUSH ES
  009d:0cb5  PUSH BX
  009d:0cb6  PUSH word ptr [BP + 0xc]
  009d:0cb9  LES BX,[BP + 0x8]
  009d:0cbc  PUSH ES
  009d:0cbd  PUSH BX
  009d:0cbe  LES BX,[BP + 0x4]
  009d:0cc1  PUSH ES
  009d:0cc2  PUSH BX
  009d:0cc3  PUSH AX
  009d:0cc4  MOV AX,0x460
  009d:0cc7  PUSH DS
  009d:0cc8  PUSH AX
  009d:0cc9  MOV AX,0x18
  009d:0ccc  PUSH AX
  009d:0ccd  JMP 0x009d:0d10
  009d:0ccf  LES BX,[BP + 0x8]
  009d:0cd2  PUSH ES
  009d:0cd3  PUSH BX
  009d:0cd4  LES BX,[BP + -0x4]
  009d:0cd7  PUSH ES
  009d:0cd8  PUSH BX
  009d:0cd9  LEA AX,[BP + -0x8]
  009d:0cdc  PUSH SS
  009d:0cdd  PUSH AX
  009d:0cde  LEA AX,[BP + -0xa]
  009d:0ce1  PUSH SS
  009d:0ce2  PUSH AX
  009d:0ce3  CALLF 0x00a1:040c
  009d:0ce8  MOV word ptr [BP + -0xe],AX
  009d:0ceb  CMP AX,-0x1
  009d:0cee  JG 0x009d:0d18
  009d:0cf0  LES BX,[BP + 0x12]
  009d:0cf3  PUSH ES
  009d:0cf4  PUSH BX
  009d:0cf5  LES BX,[BP + 0xe]
  009d:0cf8  PUSH ES
  009d:0cf9  PUSH BX
  009d:0cfa  PUSH word ptr [BP + 0xc]
  009d:0cfd  LES BX,[BP + 0x8]
  009d:0d00  PUSH ES
  009d:0d01  PUSH BX
  009d:0d02  LES BX,[BP + 0x4]
  009d:0d05  PUSH ES
  009d:0d06  PUSH BX
  009d:0d07  PUSH AX
  009d:0d08  LES BX,[BP + -0x8]
  009d:0d0b  PUSH ES
  009d:0d0c  PUSH BX
  009d:0d0d  PUSH word ptr [BP + -0xa]
  009d:0d10  CALL 0x009d:019b
  009d:0d13  MOV word ptr [BP + -0xc],AX
  009d:0d16  JMP 0x009d:0d1b
  009d:0d18  MOV AX,word ptr [BP + -0xc]
  009d:0d1b  MOV SP,BP
  009d:0d1d  POP BP
  009d:0d1e  RET 0x12

FUN_009d_0d21:
  009d:0d21  PUSH BP
  009d:0d22  MOV BP,SP
  009d:0d24  SUB SP,0xe
  009d:0d27  MOV word ptr [BP + -0xc],0x2
  009d:0d2c  LES BX,[BP + 0x8]
  009d:0d2f  PUSH ES
  009d:0d30  PUSH BX
  009d:0d31  MOV AX,0xe
  009d:0d34  PUSH AX
  009d:0d35  CALLF 0x01e2:0002
  009d:0d3a  MOV word ptr [BP + -0x4],BX
  009d:0d3d  MOV word ptr [BP + -0x2],ES
  009d:0d40  MOV AX,word ptr ES:[BX + 0x2]
  009d:0d44  DEC AX
  009d:0d45  MOV CX,0x2
  009d:0d48  XOR DX,DX
  009d:0d4a  DIV CX
  009d:0d4c  CMP AX,word ptr ES:[BX]
  009d:0d4f  JZ 0x009d:0d83
  009d:0d51  MOV AX,0xfffd
  009d:0d54  MOV word ptr [BP + -0xe],AX
  009d:0d57  LES BX,[BP + 0x12]
  009d:0d5a  PUSH ES
  009d:0d5b  PUSH BX
  009d:0d5c  LES BX,[BP + 0xe]
  009d:0d5f  PUSH ES
  009d:0d60  PUSH BX
  009d:0d61  PUSH word ptr [BP + 0xc]
  009d:0d64  LES BX,[BP + 0x8]
  009d:0d67  PUSH ES
  009d:0d68  PUSH BX
  009d:0d69  LES BX,[BP + 0x4]
  009d:0d6c  PUSH ES
  009d:0d6d  PUSH BX
  009d:0d6e  PUSH AX
  009d:0d6f  MOV AX,0x491
  009d:0d72  PUSH DS
  009d:0d73  PUSH AX
  009d:0d74  MOV AX,0x20
  009d:0d77  PUSH AX
  009d:0d78  CALL 0x009d:019b
  009d:0d7b  MOV word ptr [BP + -0xc],AX
  009d:0d7e  CMP AX,-0x5
  009d:0d81  JLE 0x009d:0ddb
  009d:0d83  LES BX,[BP + -0x4]
  009d:0d86  MOV AX,word ptr ES:[BX]
  009d:0d89  MOV CX,0x8
  009d:0d8c  MUL CX
  009d:0d8e  ADD AX,0x12
  009d:0d91  PUSH AX
  009d:0d92  MOV AX,word ptr ES:[BX + 0x2]
  009d:0d96  MOV CX,0x7
  009d:0d99  MUL CX
  009d:0d9b  SHL AX,0x1
  009d:0d9d  POP CX
  009d:0d9e  ADD AX,CX
  009d:0da0  LES BX,[BP + 0x8]
  009d:0da3  CMP AX,word ptr ES:[BX + 0x1]
  009d:0da7  JZ 0x009d:0dd8
  009d:0da9  MOV AX,0xfffd
  009d:0dac  MOV word ptr [BP + -0xe],AX
  009d:0daf  LES BX,[BP + 0x12]
  009d:0db2  PUSH ES
  009d:0db3  PUSH BX
  009d:0db4  LES BX,[BP + 0xe]
  009d:0db7  PUSH ES
  009d:0db8  PUSH BX
  009d:0db9  PUSH word ptr [BP + 0xc]
  009d:0dbc  LES BX,[BP + 0x8]
  009d:0dbf  PUSH ES
  009d:0dc0  PUSH BX
  009d:0dc1  LES BX,[BP + 0x4]
  009d:0dc4  PUSH ES
  009d:0dc5  PUSH BX
  009d:0dc6  PUSH AX
  009d:0dc7  MOV AX,0x4b1
  009d:0dca  PUSH DS
  009d:0dcb  PUSH AX
  009d:0dcc  MOV AX,0x18
  009d:0dcf  PUSH AX
  009d:0dd0  CALL 0x009d:019b
  009d:0dd3  MOV word ptr [BP + -0xc],AX
  009d:0dd6  JMP 0x009d:0ddb
  009d:0dd8  MOV AX,word ptr [BP + -0xc]
  009d:0ddb  MOV SP,BP
  009d:0ddd  POP BP
  009d:0dde  RET 0x12

FUN_009d_0de1:
  009d:0de1  PUSH BP
  009d:0de2  MOV BP,SP
  009d:0de4  SUB SP,0xe
  009d:0de7  MOV AX,0x2
  009d:0dea  MOV word ptr [BP + -0xc],AX
  009d:0ded  LES BX,[BP + 0xe]
  009d:0df0  CMP byte ptr ES:[BX + 0x5],0x6
  009d:0df5  JNZ 0x009d:0dfa
  009d:0df7  JMP 0x009d:0eb0
  009d:0dfa  LES SI,[BP + 0x8]
  009d:0dfd  MOV CX,word ptr ES:[SI + 0x5]
  009d:0e01  TEST CX,0xfffe
  009d:0e05  JZ 0x009d:0e40
  009d:0e07  TEST AX,CX
  009d:0e09  JNZ 0x009d:0e40
  009d:0e0b  MOV AX,0xffff
  009d:0e0e  MOV word ptr [BP + -0xe],AX
  009d:0e11  LES BX,[BP + 0x12]
  009d:0e14  PUSH ES
  009d:0e15  PUSH BX
  009d:0e16  LES BX,[BP + 0xe]
  009d:0e19  PUSH ES
  009d:0e1a  PUSH BX
  009d:0e1b  PUSH word ptr [BP + 0xc]
  009d:0e1e  LES BX,[BP + 0x8]
  009d:0e21  PUSH ES
  009d:0e22  PUSH BX
  009d:0e23  LES BX,[BP + 0x4]
  009d:0e26  PUSH ES
  009d:0e27  PUSH BX
  009d:0e28  PUSH AX
  009d:0e29  MOV AX,0x510
  009d:0e2c  PUSH DS
  009d:0e2d  PUSH AX
  009d:0e2e  MOV AX,0x1a
  009d:0e31  PUSH AX
  009d:0e32  CALL 0x009d:019b
  009d:0e35  MOV word ptr [BP + -0xc],AX
  009d:0e38  CMP AX,-0x5
  009d:0e3b  JG 0x009d:0e40
  009d:0e3d  JMP 0x009d:0fb6
  009d:0e40  LES BX,[BP + 0x8]
  009d:0e43  PUSH ES
  009d:0e44  PUSH BX
  009d:0e45  MOV AX,0xe
  009d:0e48  PUSH AX
  009d:0e49  CALLF 0x01e2:0002
  009d:0e4e  MOV word ptr [BP + -0x4],BX
  009d:0e51  MOV word ptr [BP + -0x2],ES
  009d:0e54  MOV AX,word ptr ES:[BX + 0x1]
  009d:0e58  ADD AX,0xe
  009d:0e5b  LES BX,[BP + 0x8]
  009d:0e5e  CMP AX,word ptr ES:[BX + 0x1]
  009d:0e62  JZ 0x009d:0e67
  009d:0e64  JMP 0x009d:0f48
  009d:0e67  LES BX,[BP + -0x4]
  009d:0e6a  CMP byte ptr ES:[BX],0x0
  009d:0e6e  JZ 0x009d:0e94
  009d:0e70  MOV AX,0xfffd
  009d:0e73  MOV word ptr [BP + -0xe],AX
  009d:0e76  LES BX,[BP + 0x12]
  009d:0e79  PUSH ES
  009d:0e7a  PUSH BX
  009d:0e7b  LES BX,[BP + 0xe]
  009d:0e7e  PUSH ES
  009d:0e7f  PUSH BX
  009d:0e80  PUSH word ptr [BP + 0xc]
  009d:0e83  LES BX,[BP + 0x8]
  009d:0e86  PUSH ES
  009d:0e87  PUSH BX
  009d:0e88  LES BX,[BP + 0x4]
  009d:0e8b  PUSH ES
  009d:0e8c  PUSH BX
  009d:0e8d  PUSH AX
  009d:0e8e  MOV AX,0x542
  009d:0e91  JMP 0x009d:0f69
  009d:0e94  LES BX,[BP + 0x8]
  009d:0e97  PUSH ES
  009d:0e98  PUSH BX
  009d:0e99  LES BX,[BP + -0x4]
  009d:0e9c  PUSH ES
  009d:0e9d  PUSH BX
  009d:0e9e  LEA AX,[BP + -0x8]
  009d:0ea1  PUSH SS
  009d:0ea2  PUSH AX
  009d:0ea3  LEA AX,[BP + -0xa]
  009d:0ea6  PUSH SS
  009d:0ea7  PUSH AX
  009d:0ea8  CALLF 0x00a1:040c
  009d:0ead  JMP 0x009d:0f83
  009d:0eb0  LES BX,[BP + 0x8]
  009d:0eb3  CMP byte ptr ES:[BX],0x4
  009d:0eb7  JZ 0x009d:0eeb
  009d:0eb9  MOV AX,0xfffe
  009d:0ebc  MOV word ptr [BP + -0xe],AX
  009d:0ebf  LES BX,[BP + 0x12]
  009d:0ec2  PUSH ES
  009d:0ec3  PUSH BX
  009d:0ec4  LES BX,[BP + 0xe]
  009d:0ec7  PUSH ES
  009d:0ec8  PUSH BX
  009d:0ec9  PUSH word ptr [BP + 0xc]
  009d:0ecc  LES BX,[BP + 0x8]
  009d:0ecf  PUSH ES
  009d:0ed0  PUSH BX
  009d:0ed1  LES BX,[BP + 0x4]
  009d:0ed4  PUSH ES
  009d:0ed5  PUSH BX
  009d:0ed6  PUSH AX
  009d:0ed7  MOV AX,0x56f
  009d:0eda  PUSH DS
  009d:0edb  PUSH AX
  009d:0edc  MOV AX,0x10
  009d:0edf  PUSH AX
  009d:0ee0  CALL 0x009d:019b
  009d:0ee3  MOV word ptr [BP + -0xc],AX
  009d:0ee6  CMP AX,-0x5
  009d:0ee9  JLE 0x009d:0f25
  009d:0eeb  LES BX,[BP + 0x8]
  009d:0eee  CMP byte ptr ES:[BX + 0x9],0x0
  009d:0ef3  JZ 0x009d:0f2a
  009d:0ef5  MOV AX,0xfffe
  009d:0ef8  MOV word ptr [BP + -0xe],AX
  009d:0efb  LES BX,[BP + 0x12]
  009d:0efe  PUSH ES
  009d:0eff  PUSH BX
  009d:0f00  LES BX,[BP + 0xe]
  009d:0f03  PUSH ES
  009d:0f04  PUSH BX
  009d:0f05  PUSH word ptr [BP + 0xc]
  009d:0f08  LES BX,[BP + 0x8]
  009d:0f0b  PUSH ES
  009d:0f0c  PUSH BX
  009d:0f0d  LES BX,[BP + 0x4]
  009d:0f10  PUSH ES
  009d:0f11  PUSH BX
  009d:0f12  PUSH AX
  009d:0f13  MOV AX,0x55a
  009d:0f16  PUSH DS
  009d:0f17  PUSH AX
  009d:0f18  MOV AX,0x15
  009d:0f1b  PUSH AX
  009d:0f1c  CALL 0x009d:019b
  009d:0f1f  MOV word ptr [BP + -0xc],AX
  009d:0f22  CMP AX,-0x5
  009d:0f25  JG 0x009d:0f2a
  009d:0f27  JMP 0x009d:0fb6
  009d:0f2a  LES BX,[BP + 0x8]
  009d:0f2d  PUSH ES
  009d:0f2e  PUSH BX
  009d:0f2f  MOV AX,0xe
  009d:0f32  PUSH AX
  009d:0f33  CALLF 0x01e2:0002
  009d:0f38  MOV word ptr [BP + -0x4],BX
  009d:0f3b  MOV word ptr [BP + -0x2],ES
  009d:0f3e  LES BX,[BP + 0x8]
  009d:0f41  CMP word ptr ES:[BX + 0x1],0x21
  009d:0f46  JZ 0x009d:0f71
  009d:0f48  MOV AX,0xfffd
  009d:0f4b  MOV word ptr [BP + -0xe],AX
  009d:0f4e  LES BX,[BP + 0x12]
  009d:0f51  PUSH ES
  009d:0f52  PUSH BX
  009d:0f53  LES BX,[BP + 0xe]
  009d:0f56  PUSH ES
  009d:0f57  PUSH BX
  009d:0f58  PUSH word ptr [BP + 0xc]
  009d:0f5b  LES BX,[BP + 0x8]
  009d:0f5e  PUSH ES
  009d:0f5f  PUSH BX
  009d:0f60  LES BX,[BP + 0x4]
  009d:0f63  PUSH ES
  009d:0f64  PUSH BX
  009d:0f65  PUSH AX
  009d:0f66  MOV AX,0x52a
  009d:0f69  PUSH DS
  009d:0f6a  PUSH AX
  009d:0f6b  MOV AX,0x18
  009d:0f6e  PUSH AX
  009d:0f6f  JMP 0x009d:0fab
  009d:0f71  LES BX,[BP + -0x4]
  009d:0f74  PUSH ES
  009d:0f75  PUSH BX
  009d:0f76  LEA AX,[BP + -0x8]
  009d:0f79  PUSH SS
  009d:0f7a  PUSH AX
  009d:0f7b  LEA AX,[BP + -0xa]
  009d:0f7e  PUSH SS
  009d:0f7f  PUSH AX
  009d:0f80  CALL 0x009d:1044
  009d:0f83  MOV word ptr [BP + -0xe],AX
  009d:0f86  CMP AX,-0x1
  009d:0f89  JG 0x009d:0fb3
  009d:0f8b  LES BX,[BP + 0x12]
  009d:0f8e  PUSH ES
  009d:0f8f  PUSH BX
  009d:0f90  LES BX,[BP + 0xe]
  009d:0f93  PUSH ES
  009d:0f94  PUSH BX
  009d:0f95  PUSH word ptr [BP + 0xc]
  009d:0f98  LES BX,[BP + 0x8]
  009d:0f9b  PUSH ES
  009d:0f9c  PUSH BX
  009d:0f9d  LES BX,[BP + 0x4]
  009d:0fa0  PUSH ES
  009d:0fa1  PUSH BX
  009d:0fa2  PUSH AX
  009d:0fa3  LES BX,[BP + -0x8]
  009d:0fa6  PUSH ES
  009d:0fa7  PUSH BX
  009d:0fa8  PUSH word ptr [BP + -0xa]
  009d:0fab  CALL 0x009d:019b
  009d:0fae  MOV word ptr [BP + -0xc],AX
  009d:0fb1  JMP 0x009d:0fb6
  009d:0fb3  MOV AX,word ptr [BP + -0xc]
  009d:0fb6  MOV SP,BP
  009d:0fb8  POP BP
  009d:0fb9  RET 0x12

FUN_009d_0fbc:
  009d:0fbc  PUSH BP
  009d:0fbd  MOV BP,SP
  009d:0fbf  SUB SP,0xa
  009d:0fc2  MOV word ptr [BP + -0x8],0x2
  009d:0fc7  LES BX,[BP + 0x8]
  009d:0fca  CMP byte ptr ES:[BX],0x4
  009d:0fce  JZ 0x009d:1002
  009d:0fd0  MOV AX,0xfffe
  009d:0fd3  MOV word ptr [BP + -0xa],AX
  009d:0fd6  LES BX,[BP + 0x12]
  009d:0fd9  PUSH ES
  009d:0fda  PUSH BX
  009d:0fdb  LES BX,[BP + 0xe]
  009d:0fde  PUSH ES
  009d:0fdf  PUSH BX
  009d:0fe0  PUSH word ptr [BP + 0xc]
  009d:0fe3  LES BX,[BP + 0x8]
  009d:0fe6  PUSH ES
  009d:0fe7  PUSH BX
  009d:0fe8  LES BX,[BP + 0x4]
  009d:0feb  PUSH ES
  009d:0fec  PUSH BX
  009d:0fed  PUSH AX
  009d:0fee  MOV AX,0x57f
  009d:0ff1  PUSH DS
  009d:0ff2  PUSH AX
  009d:0ff3  MOV AX,0x10
  009d:0ff6  PUSH AX
  009d:0ff7  CALL 0x009d:019b
  009d:0ffa  MOV word ptr [BP + -0x8],AX
  009d:0ffd  CMP AX,-0x5
  009d:1000  JLE 0x009d:103e
  009d:1002  LES BX,[BP + 0x8]
  009d:1005  CMP word ptr ES:[BX + 0x1],0xa
  009d:100a  JZ 0x009d:103b
  009d:100c  MOV AX,0xfffd
  009d:100f  MOV word ptr [BP + -0xa],AX
  009d:1012  LES BX,[BP + 0x12]
  009d:1015  PUSH ES
  009d:1016  PUSH BX
  009d:1017  LES BX,[BP + 0xe]
  009d:101a  PUSH ES
  009d:101b  PUSH BX
  009d:101c  PUSH word ptr [BP + 0xc]
  009d:101f  LES BX,[BP + 0x8]
  009d:1022  PUSH ES
  009d:1023  PUSH BX
  009d:1024  LES BX,[BP + 0x4]
  009d:1027  PUSH ES
  009d:1028  PUSH BX
  009d:1029  PUSH AX
  009d:102a  MOV AX,0x58f
  009d:102d  PUSH DS
  009d:102e  PUSH AX
  009d:102f  MOV AX,0x1d
  009d:1032  PUSH AX
  009d:1033  CALL 0x009d:019b
  009d:1036  MOV word ptr [BP + -0x8],AX
  009d:1039  JMP 0x009d:103e
  009d:103b  MOV AX,word ptr [BP + -0x8]
  009d:103e  MOV SP,BP
  009d:1040  POP BP
  009d:1041  RET 0x12

FUN_009d_1044:
  009d:1044  PUSH BP
  009d:1045  MOV BP,SP
  009d:1047  LES BX,[BP + 0xc]
  009d:104a  MOV AL,byte ptr ES:[BX + 0x4]
  009d:104e  OR AL,AL
  009d:1050  JZ 0x009d:1075
  009d:1052  CMP AL,0x1
  009d:1054  JZ 0x009d:1075
  009d:1056  CMP AL,0x2
  009d:1058  JZ 0x009d:1075
  009d:105a  CMP AL,0x3
  009d:105c  JZ 0x009d:1075
  009d:105e  MOV AX,0x5ac
  009d:1061  LES BX,[BP + 0x8]
  009d:1064  MOV word ptr ES:[BX],AX
  009d:1067  MOV word ptr ES:[BX + 0x2],DS
  009d:106b  LES BX,[BP + 0x4]
  009d:106e  MOV word ptr ES:[BX],0x2e
  009d:1073  JMP 0x009d:10b5
  009d:1075  LES BX,[BP + 0xc]
  009d:1078  CMP byte ptr ES:[BX + 0xe],0x3
  009d:107d  JBE 0x009d:1096
  009d:107f  MOV AX,0x5da
  009d:1082  LES BX,[BP + 0x8]
  009d:1085  MOV word ptr ES:[BX],AX
  009d:1088  MOV word ptr ES:[BX + 0x2],DS
  009d:108c  LES BX,[BP + 0x4]
  009d:108f  MOV word ptr ES:[BX],0x25
  009d:1094  JMP 0x009d:10b5
  009d:1096  LES BX,[BP + 0xc]
  009d:1099  CMP word ptr ES:[BX + 0xf],0xe
  009d:109e  JBE 0x009d:10ba
  009d:10a0  MOV AX,0x5ff
  009d:10a3  LES BX,[BP + 0x8]
  009d:10a6  MOV word ptr ES:[BX],AX
  009d:10a9  MOV word ptr ES:[BX + 0x2],DS
  009d:10ad  LES BX,[BP + 0x4]
  009d:10b0  MOV word ptr ES:[BX],0x2a
  009d:10b5  MOV AX,0xffff
  009d:10b8  JMP 0x009d:10bd
  009d:10ba  MOV AX,0x2
  009d:10bd  POP BP
  009d:10be  RET 0xc
