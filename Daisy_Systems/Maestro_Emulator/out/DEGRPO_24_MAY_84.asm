
FUN_003b_0002:
  003b:0002  PUSH BP
  003b:0003  MOV BP,SP
  003b:0005  SUB SP,0x1c
  003b:0008  LES BX,[BP + 0x6]
  003b:000b  MOV AL,byte ptr ES:[BX]
  003b:000e  CMP AL,byte ptr [BP + 0x4]
  003b:0011  JNZ 0x003b:0016
  003b:0013  JMP 0x003b:00e7
  003b:0016  LES BX,[BP + 0xa]
  003b:0019  PUSH ES
  003b:001a  PUSH BX
  003b:001b  LES BX,[BP + 0x6]
  003b:001e  PUSH ES
  003b:001f  PUSH BX
  003b:0020  CALLF 0x003f:034a
  003b:0025  MOV word ptr [BP + -0x1c],AX
  003b:0028  LES BX,[BP + 0xa]
  003b:002b  PUSH ES
  003b:002c  PUSH BX
  003b:002d  LES BX,[BP + 0x6]
  003b:0030  LES BX,ES:[BX + 0x4a]
  003b:0034  PUSH ES
  003b:0035  PUSH BX
  003b:0036  CALLF 0x003f:07d6
  003b:003b  MOV word ptr [BP + -0x1c],AX
  003b:003e  CMP AX,-0x1
  003b:0041  JG 0x003b:0046
  003b:0043  JMP 0x003b:01d6
  003b:0046  LES BX,[BP + 0x6]
  003b:0049  MOV AL,0x1
  003b:004b  CMP byte ptr ES:[BX],AL
  003b:004e  JNZ 0x003b:0095
  003b:0050  CMP byte ptr [BP + 0x4],0x2
  003b:0054  JNZ 0x003b:0083
  003b:0056  LES BX,[BP + 0xa]
  003b:0059  PUSH ES
  003b:005a  PUSH BX
  003b:005b  LES BX,[BP + 0x6]
  003b:005e  PUSH ES
  003b:005f  PUSH BX
  003b:0060  MOV AH,0x0
  003b:0062  PUSH AX
  003b:0063  CALLF 0x003f:042a
  003b:0068  MOV word ptr [BP + -0x1c],AX
  003b:006b  LES BX,[BP + 0xa]
  003b:006e  PUSH ES
  003b:006f  PUSH BX
  003b:0070  LES BX,[BP + 0x6]
  003b:0073  PUSH ES
  003b:0074  PUSH BX
  003b:0075  MOV AX,0x0
  003b:0078  PUSH AX
  003b:0079  CALLF 0x003f:042a
  003b:007e  MOV word ptr [BP + -0x1c],AX
  003b:0081  JMP 0x003b:0095
  003b:0083  LES BX,[BP + 0x6]
  003b:0086  LES BX,ES:[BX + 0x46]
  003b:008a  PUSH ES
  003b:008b  PUSH BX
  003b:008c  MOV AX,0x0
  003b:008f  PUSH AX
  003b:0090  CALLF 0x003f:00dd
  003b:0095  LES BX,[BP + 0x6]
  003b:0098  CMP byte ptr ES:[BX],0x2
  003b:009c  JNZ 0x003b:00b5
  003b:009e  LES BX,[BP + 0xa]
  003b:00a1  PUSH ES
  003b:00a2  PUSH BX
  003b:00a3  LES BX,[BP + 0x6]
  003b:00a6  PUSH ES
  003b:00a7  PUSH BX
  003b:00a8  MOV AX,0x0
  003b:00ab  PUSH AX
  003b:00ac  PUSH AX
  003b:00ad  CALLF 0x003f:060e
  003b:00b2  MOV word ptr [BP + -0x1c],AX
  003b:00b5  LES BX,[BP + 0x6]
  003b:00b8  CMP byte ptr ES:[BX],0x3
  003b:00bc  JNZ 0x003b:00da
  003b:00be  CMP byte ptr [BP + 0x4],0x2
  003b:00c2  JNZ 0x003b:00da
  003b:00c4  LES BX,[BP + 0xa]
  003b:00c7  PUSH ES
  003b:00c8  PUSH BX
  003b:00c9  LES BX,[BP + 0x6]
  003b:00cc  PUSH ES
  003b:00cd  PUSH BX
  003b:00ce  MOV AX,0x0
  003b:00d1  PUSH AX
  003b:00d2  CALLF 0x003f:042a
  003b:00d7  MOV word ptr [BP + -0x1c],AX
  003b:00da  MOV AL,byte ptr [BP + 0x4]
  003b:00dd  LES BX,[BP + 0x6]
  003b:00e0  MOV byte ptr ES:[BX],AL
  003b:00e3  CMP AL,0x1
  003b:00e5  JNZ 0x003b:00ed
  003b:00e7  MOV AX,0x2
  003b:00ea  JMP 0x003b:01d6
  003b:00ed  LES BX,[BP + 0x6]
  003b:00f0  MOV AX,word ptr ES:[BX + 0x14]
  003b:00f4  MOV word ptr [BP + -0x6],AX
  003b:00f7  CMP byte ptr [BP + 0x4],0x2
  003b:00fb  JNZ 0x003b:0104
  003b:00fd  MOV AX,word ptr ES:[BX + 0x16]
  003b:0101  MOV word ptr [BP + -0x6],AX
  003b:0104  LES BX,[BP + 0x6]
  003b:0107  MOV AL,byte ptr ES:[BX + 0x5]
  003b:010b  RCR AL,0x1
  003b:010d  JNC 0x003b:011e
  003b:010f  LES BX,[BP + 0xa]
  003b:0112  PUSH ES
  003b:0113  PUSH BX
  003b:0114  LES BX,[BP + 0x6]
  003b:0117  PUSH ES
  003b:0118  PUSH BX
  003b:0119  CALL 0x003b:078a
  003b:011c  JMP 0x003b:016d
  003b:011e  LES BX,[BP + 0xa]
  003b:0121  PUSH ES
  003b:0122  PUSH BX
  003b:0123  LES BX,[BP + 0x6]
  003b:0126  PUSH ES
  003b:0127  PUSH BX
  003b:0128  PUSH word ptr [BP + -0x6]
  003b:012b  CALLF 0x003f:0a02
  003b:0130  MOV word ptr [BP + -0x1c],AX
  003b:0133  LES BX,[BP + 0xa]
  003b:0136  PUSH ES
  003b:0137  PUSH BX
  003b:0138  LEA AX,[BP + -0x16]
  003b:013b  PUSH SS
  003b:013c  PUSH AX
  003b:013d  CALLF 0x0085:00e2
  003b:0142  MOV word ptr [BP + -0x1c],AX
  003b:0145  LES BX,[BP + 0x6]
  003b:0148  LEA BX,[BX + 0x26]
  003b:014b  MOV word ptr [BP + -0x1a],BX
  003b:014e  MOV word ptr [BP + -0x18],ES
  003b:0151  MOV AX,word ptr ES:[BX]
  003b:0154  MOV word ptr [BP + -0x10],AX
  003b:0157  MOV AX,word ptr ES:[BX + 0x2]
  003b:015b  MOV word ptr [BP + -0xe],AX
  003b:015e  LES BX,[BP + 0xa]
  003b:0161  PUSH ES
  003b:0162  PUSH BX
  003b:0163  LEA AX,[BP + -0x16]
  003b:0166  PUSH SS
  003b:0167  PUSH AX
  003b:0168  CALLF 0x0085:022b
  003b:016d  MOV word ptr [BP + -0x1c],AX
  003b:0170  LES BX,[BP + 0x6]
  003b:0173  LES BX,ES:[BX + 0x4a]
  003b:0177  MOV word ptr [BP + -0x4],BX
  003b:017a  MOV word ptr [BP + -0x2],ES
  003b:017d  LES BX,ES:[BX]
  003b:0180  PUSH ES
  003b:0181  PUSH BX
  003b:0182  LES BX,[BP + -0x4]
  003b:0185  PUSH word ptr ES:[BX + 0x8]
  003b:0189  MOV AX,0x4000
  003b:018c  PUSH AX
  003b:018d  CALLF 0x0174:0060
  003b:0192  LES BX,[BP + 0x6]
  003b:0195  LEA AX,[BX + 0x2e]
  003b:0198  MOV word ptr [BP + -0xc],AX
  003b:019b  MOV word ptr [BP + -0xa],ES
  003b:019e  MOV AX,word ptr [BP + -0x1c]
  003b:01a1  CMP AX,-0x1
  003b:01a4  JLE 0x003b:01d6
  003b:01a6  LES BX,[BP + -0x4]
  003b:01a9  LES BX,ES:[BX]
  003b:01ac  PUSH ES
  003b:01ad  PUSH BX
  003b:01ae  LES BX,[BP + -0x4]
  003b:01b1  PUSH word ptr ES:[BX + 0x8]
  003b:01b5  LES BX,[BP + -0xc]
  003b:01b8  PUSH word ptr ES:[BX]
  003b:01bb  PUSH word ptr ES:[BX + 0x2]
  003b:01bf  CALLF 0x015a:0062
  003b:01c4  LES BX,[BP + 0xa]
  003b:01c7  PUSH ES
  003b:01c8  PUSH BX
  003b:01c9  LES BX,[BP + 0x6]
  003b:01cc  PUSH ES
  003b:01cd  PUSH BX
  003b:01ce  CALLF 0x003f:03b1
  003b:01d3  MOV word ptr [BP + -0x1c],AX
  003b:01d6  MOV SP,BP
  003b:01d8  POP BP
  003b:01d9  RET 0xa

FUN_003b_01dc:
  003b:01dc  PUSH BP
  003b:01dd  MOV BP,SP
  003b:01df  PUSH CX
  003b:01e0  LES BX,[BP + 0x4]
  003b:01e3  CMP byte ptr ES:[BX],0x2
  003b:01e7  JZ 0x003b:01ff
  003b:01e9  LES BX,[BP + 0x8]
  003b:01ec  PUSH ES
  003b:01ed  PUSH BX
  003b:01ee  LES BX,[BP + 0x4]
  003b:01f1  PUSH ES
  003b:01f2  PUSH BX
  003b:01f3  MOV AX,0x0
  003b:01f6  PUSH AX
  003b:01f7  CALLF 0x003f:042a
  003b:01fc  MOV word ptr [BP + -0x2],AX
  003b:01ff  LES BX,[BP + 0x8]
  003b:0202  PUSH ES
  003b:0203  PUSH BX
  003b:0204  LES BX,[BP + 0x4]
  003b:0207  PUSH ES
  003b:0208  PUSH BX
  003b:0209  MOV AL,0x2
  003b:020b  PUSH AX
  003b:020c  CALL 0x003b:0002
  003b:020f  MOV word ptr [BP + -0x2],AX
  003b:0212  MOV SP,BP
  003b:0214  POP BP
  003b:0215  RET 0x8

FUN_003b_0218:
  003b:0218  PUSH BP
  003b:0219  MOV BP,SP
  003b:021b  PUSH CX
  003b:021c  LES BX,[BP + 0x8]
  003b:021f  PUSH ES
  003b:0220  PUSH BX
  003b:0221  LES BX,[BP + 0x4]
  003b:0224  PUSH ES
  003b:0225  PUSH BX
  003b:0226  CALLF 0x003f:0002
  003b:022b  MOV word ptr [BP + -0x2],AX
  003b:022e  LES BX,[BP + 0x8]
  003b:0231  PUSH ES
  003b:0232  PUSH BX
  003b:0233  LES BX,[BP + 0x4]
  003b:0236  PUSH ES
  003b:0237  PUSH BX
  003b:0238  MOV AL,0x3
  003b:023a  PUSH AX
  003b:023b  CALL 0x003b:0002
  003b:023e  MOV word ptr [BP + -0x2],AX
  003b:0241  MOV SP,BP
  003b:0243  POP BP
  003b:0244  RET 0x8

FUN_003b_0247:
  003b:0247  PUSH BP
  003b:0248  MOV BP,SP
  003b:024a  SUB SP,0xe
  003b:024d  LES BX,[BP + 0x8]
  003b:0250  LES AX,ES:[BX + 0x24]
  003b:0254  MOV word ptr [BP + -0xc],AX
  003b:0257  MOV word ptr [BP + -0xa],ES
  003b:025a  PUSH ES
  003b:025b  PUSH AX
  003b:025c  CALLF 0x0184:0002
  003b:0261  LES BX,[BP + -0xc]
  003b:0264  MOV SI,word ptr ES:[BX + 0x6]
  003b:0268  LEA SI,[BX + SI + 0x8]
  003b:026b  MOV DI,0x0
  003b:026e  MOV CX,0x1
  003b:0271  PUSH DS
  003b:0272  PUSH ES
  003b:0273  MOV ES,word ptr [BP + -0x10]
  003b:0276  POP DS
  003b:0277  CLD
  003b:0278  MOV DX,CX
  003b:027a  JCXZ 0x003b:0282
  003b:027c  CMPSB.REPE ES:DI,SI
  003b:027e  JZ 0x003b:0278
  003b:0280  SUB DX,CX
  003b:0282  DEC DX
  003b:0283  POP DS
  003b:0284  CMP DX,-0x1
  003b:0287  JNZ 0x003b:029c
  003b:0289  LES BX,[BP + 0x8]
  003b:028c  PUSH ES
  003b:028d  PUSH BX
  003b:028e  LES BX,[BP + 0x4]
  003b:0291  PUSH ES
  003b:0292  PUSH BX
  003b:0293  CALL 0x003b:03a4
  003b:0296  MOV word ptr [BP + -0xe],AX
  003b:0299  JMP 0x003b:039b
  003b:029c  LES BX,[BP + -0xc]
  003b:029f  MOV SI,word ptr ES:[BX + 0x6]
  003b:02a3  LEA SI,[BX + SI + 0x8]
  003b:02a6  MOV DI,0x1
  003b:02a9  MOV CX,0x1
  003b:02ac  PUSH DS
  003b:02ad  PUSH ES
  003b:02ae  MOV ES,word ptr [BP + -0x10]
  003b:02b1  POP DS
  003b:02b2  CLD
  003b:02b3  MOV DX,CX
  003b:02b5  JCXZ 0x003b:02bd
  003b:02b7  CMPSB.REPE ES:DI,SI
  003b:02b9  JZ 0x003b:02b3
  003b:02bb  SUB DX,CX
  003b:02bd  DEC DX
  003b:02be  POP DS
  003b:02bf  CMP DX,-0x1
  003b:02c2  JZ 0x003b:033f
  003b:02c4  LES BX,[BP + -0xc]
  003b:02c7  MOV SI,word ptr ES:[BX + 0x6]
  003b:02cb  LEA SI,[BX + SI + 0x8]
  003b:02ce  MOV DI,0x2
  003b:02d1  MOV CX,0x1
  003b:02d4  PUSH DS
  003b:02d5  PUSH ES
  003b:02d6  MOV ES,word ptr [BP + -0x10]
  003b:02d9  POP DS
  003b:02da  CLD
  003b:02db  MOV DX,CX
  003b:02dd  JCXZ 0x003b:02e5
  003b:02df  CMPSB.REPE ES:DI,SI
  003b:02e1  JZ 0x003b:02db
  003b:02e3  SUB DX,CX
  003b:02e5  DEC DX
  003b:02e6  POP DS
  003b:02e7  CMP DX,-0x1
  003b:02ea  JZ 0x003b:0314
  003b:02ec  LES BX,[BP + -0xc]
  003b:02ef  MOV SI,word ptr ES:[BX + 0x6]
  003b:02f3  LEA SI,[BX + SI + 0x8]
  003b:02f6  MOV DI,0x3
  003b:02f9  MOV CX,0x1
  003b:02fc  PUSH DS
  003b:02fd  PUSH ES
  003b:02fe  MOV ES,word ptr [BP + -0x10]
  003b:0301  POP DS
  003b:0302  CLD
  003b:0303  MOV DX,CX
  003b:0305  JCXZ 0x003b:030d
  003b:0307  CMPSB.REPE ES:DI,SI
  003b:0309  JZ 0x003b:0303
  003b:030b  SUB DX,CX
  003b:030d  DEC DX
  003b:030e  POP DS
  003b:030f  CMP DX,-0x1
  003b:0312  JNZ 0x003b:0319
  003b:0314  MOV AX,0xfde3
  003b:0317  JMP 0x003b:0394
  003b:0319  LES BX,[BP + -0xc]
  003b:031c  MOV SI,word ptr ES:[BX + 0x6]
  003b:0320  LEA SI,[BX + SI + 0x8]
  003b:0323  MOV DI,0x4
  003b:0326  MOV CX,0x1
  003b:0329  PUSH DS
  003b:032a  PUSH ES
  003b:032b  MOV ES,word ptr [BP + -0x10]
  003b:032e  POP DS
  003b:032f  CLD
  003b:0330  MOV DX,CX
  003b:0332  JCXZ 0x003b:033a
  003b:0334  CMPSB.REPE ES:DI,SI
  003b:0336  JZ 0x003b:0330
  003b:0338  SUB DX,CX
  003b:033a  DEC DX
  003b:033b  POP DS
  003b:033c  CMP DX,-0x1
  003b:033f  JZ 0x003b:0391
  003b:0341  LES BX,[BP + -0xc]
  003b:0344  MOV SI,word ptr ES:[BX + 0x6]
  003b:0348  LEA SI,[BX + SI + 0x8]
  003b:034b  MOV DI,0x5
  003b:034e  MOV CX,0x1
  003b:0351  PUSH DS
  003b:0352  PUSH ES
  003b:0353  MOV ES,word ptr [BP + -0x10]
  003b:0356  POP DS
  003b:0357  CLD
  003b:0358  MOV DX,CX
  003b:035a  JCXZ 0x003b:0362
  003b:035c  CMPSB.REPE ES:DI,SI
  003b:035e  JZ 0x003b:0358
  003b:0360  SUB DX,CX
  003b:0362  DEC DX
  003b:0363  POP DS
  003b:0364  CMP DX,-0x1
  003b:0367  JZ 0x003b:0391
  003b:0369  LES BX,[BP + -0xc]
  003b:036c  MOV SI,word ptr ES:[BX + 0x6]
  003b:0370  LEA SI,[BX + SI + 0x8]
  003b:0373  MOV DI,0x6
  003b:0376  MOV CX,0x1
  003b:0379  PUSH DS
  003b:037a  PUSH ES
  003b:037b  MOV ES,word ptr [BP + -0x10]
  003b:037e  POP DS
  003b:037f  CLD
  003b:0380  MOV DX,CX
  003b:0382  JCXZ 0x003b:038a
  003b:0384  CMPSB.REPE ES:DI,SI
  003b:0386  JZ 0x003b:0380
  003b:0388  SUB DX,CX
  003b:038a  DEC DX
  003b:038b  POP DS
  003b:038c  CMP DX,-0x1
  003b:038f  JNZ 0x003b:0396
  003b:0391  MOV AX,0xfeba
  003b:0394  JMP 0x003b:039e
  003b:0396  MOV AX,0xfebe
  003b:0399  JMP 0x003b:039e
  003b:039b  MOV AX,word ptr [BP + -0xe]
  003b:039e  MOV SP,BP
  003b:03a0  POP BP
  003b:03a1  RET 0x8

FUN_003b_03a4:
  003b:03a4  PUSH BP
  003b:03a5  MOV BP,SP
  003b:03a7  SUB SP,0x8
  003b:03aa  LES BX,[BP + 0x8]
  003b:03ad  LES AX,ES:[BX + 0x2]
  003b:03b1  MOV word ptr [BP + -0x6],AX
  003b:03b4  MOV word ptr [BP + -0x4],ES
  003b:03b7  LES BX,[BP + 0x4]
  003b:03ba  MOV byte ptr ES:[BX + 0x4],0x2
  003b:03bf  LES BX,[BP + 0x8]
  003b:03c2  PUSH ES
  003b:03c3  PUSH BX
  003b:03c4  LES BX,[BP + 0x4]
  003b:03c7  PUSH ES
  003b:03c8  PUSH BX
  003b:03c9  CALLF 0x003f:034a
  003b:03ce  MOV word ptr [BP + -0x2],AX
  003b:03d1  CMP AX,-0x1
  003b:03d4  JLE 0x003b:0402
  003b:03d6  LES BX,[BP + -0x6]
  003b:03d9  LES BX,ES:[BX + 0x6a]
  003b:03dd  PUSH ES
  003b:03de  PUSH BX
  003b:03df  MOV AX,0xe
  003b:03e2  PUSH AX
  003b:03e3  LEA AX,[BP + -0x8]
  003b:03e6  PUSH SS
  003b:03e7  PUSH AX
  003b:03e8  MOV AX,0x7
  003b:03eb  PUSH DS
  003b:03ec  PUSH AX
  003b:03ed  CALLF 0x01f4:002d
  003b:03f2  MOV word ptr [BP + -0x2],AX
  003b:03f5  CMP AX,-0x1
  003b:03f8  JG 0x003b:03ff
  003b:03fa  MOV AX,0xfeb2
  003b:03fd  JMP 0x003b:0402
  003b:03ff  MOV AX,0x2
  003b:0402  MOV SP,BP
  003b:0404  POP BP
  003b:0405  RET 0x8

FUN_003b_0408:
  003b:0408  PUSH BP
  003b:0409  MOV BP,SP
  003b:040b  SUB SP,0x16
  003b:040e  LES BX,[BP + 0x8]
  003b:0411  LES AX,ES:[BX + 0x2]
  003b:0415  MOV word ptr [BP + -0xc],AX
  003b:0418  MOV word ptr [BP + -0xa],ES
  003b:041b  MOV BX,AX
  003b:041d  LEA AX,[BX + 0x18]
  003b:0420  MOV word ptr [BP + -0x4],AX
  003b:0423  MOV word ptr [BP + -0x2],ES
  003b:0426  LES BX,[BP + 0x4]
  003b:0429  MOV AL,0x1
  003b:042b  CMP byte ptr ES:[BX + 0x4],AL
  003b:042f  JZ 0x003b:0447
  003b:0431  MOV byte ptr ES:[BX + 0x4],AL
  003b:0435  LES BX,[BP + 0x8]
  003b:0438  PUSH ES
  003b:0439  PUSH BX
  003b:043a  LES BX,[BP + 0x4]
  003b:043d  PUSH ES
  003b:043e  PUSH BX
  003b:043f  CALLF 0x003f:03b1
  003b:0444  MOV word ptr [BP + -0x16],AX
  003b:0447  LES BX,[BP + 0x4]
  003b:044a  LEA BX,[BX + 0x36]
  003b:044d  MOV word ptr [BP + -0x8],BX
  003b:0450  MOV word ptr [BP + -0x6],ES
  003b:0453  PUSH ES
  003b:0454  LES SI,[BP + -0x4]
  003b:0457  MOV AX,word ptr ES:[SI]
  003b:045a  POP ES
  003b:045b  MOV word ptr ES:[BX],AX
  003b:045e  PUSH ES
  003b:045f  LES SI,[BP + -0x4]
  003b:0462  MOV AX,word ptr ES:[SI + 0x2]
  003b:0466  POP ES
  003b:0467  MOV word ptr ES:[BX + 0x2],AX
  003b:046b  LES BX,[BP + 0x8]
  003b:046e  PUSH ES
  003b:046f  PUSH BX
  003b:0470  MOV AL,0x0
  003b:0472  PUSH AX
  003b:0473  CALLF 0x006d:043f
  003b:0478  LES BX,[BP + 0x8]
  003b:047b  PUSH ES
  003b:047c  PUSH BX
  003b:047d  MOV AL,0x0
  003b:047f  PUSH AX
  003b:0480  MOV AL,0x1
  003b:0482  PUSH AX
  003b:0483  CALLF 0x006d:03e0
  003b:0488  MOV AX,0x2
  003b:048b  MOV SP,BP
  003b:048d  POP BP
  003b:048e  RET 0x8

FUN_003b_0491:
  003b:0491  PUSH BP
  003b:0492  MOV BP,SP
  003b:0494  SUB SP,0x32
  003b:0497  LES BX,[BP + 0x8]
  003b:049a  LES BX,ES:[BX + 0x2]
  003b:049e  MOV word ptr [BP + -0x24],BX
  003b:04a1  MOV word ptr [BP + -0x22],ES
  003b:04a4  LEA AX,[BX + 0x1c]
  003b:04a7  MOV word ptr [BP + -0x10],AX
  003b:04aa  MOV word ptr [BP + -0xe],ES
  003b:04ad  LES BX,[BP + -0x24]
  003b:04b0  LEA AX,[BX + 0x18]
  003b:04b3  MOV word ptr [BP + -0x14],AX
  003b:04b6  MOV word ptr [BP + -0x12],ES
  003b:04b9  LES BX,[BP + 0x4]
  003b:04bc  LEA AX,[BX + 0x2e]
  003b:04bf  MOV word ptr [BP + -0x1c],AX
  003b:04c2  MOV word ptr [BP + -0x1a],ES
  003b:04c5  LES BX,[BP + 0x4]
  003b:04c8  LES AX,ES:[BX + 0x4a]
  003b:04cc  MOV word ptr [BP + -0xc],AX
  003b:04cf  MOV word ptr [BP + -0xa],ES
  003b:04d2  LES BX,[BP + 0x4]
  003b:04d5  MOV AL,0x1
  003b:04d7  CMP byte ptr ES:[BX + 0x4],AL
  003b:04db  JZ 0x003b:04e1
  003b:04dd  MOV byte ptr ES:[BX + 0x4],AL
  003b:04e1  LES BX,[BP + 0x4]
  003b:04e4  LEA AX,[BX + 0x3a]
  003b:04e7  MOV word ptr [BP + -0x4],AX
  003b:04ea  MOV word ptr [BP + -0x2],ES
  003b:04ed  LES BX,[BP + 0x4]
  003b:04f0  LEA AX,[BX + 0x26]
  003b:04f3  MOV word ptr [BP + -0x8],AX
  003b:04f6  MOV word ptr [BP + -0x6],ES
  003b:04f9  LES BX,[BP + 0x4]
  003b:04fc  LEA AX,[BX + 0x36]
  003b:04ff  MOV word ptr [BP + -0x20],AX
  003b:0502  MOV word ptr [BP + -0x1e],ES
  003b:0505  LES BX,[BP + 0x4]
  003b:0508  LEA AX,[BX + 0x32]
  003b:050b  MOV word ptr [BP + -0x18],AX
  003b:050e  MOV word ptr [BP + -0x16],ES
  003b:0511  LES BX,[BP + -0x10]
  003b:0514  MOV AX,word ptr ES:[BX]
  003b:0517  LES SI,[BP + -0x20]
  003b:051a  SUB AX,word ptr ES:[SI]
  003b:051d  MOV word ptr [BP + -0x2e],AX
  003b:0520  PUSH ES
  003b:0521  LES BX,[BP + -0x10]
  003b:0524  MOV CX,word ptr ES:[BX + 0x2]
  003b:0528  POP ES
  003b:0529  SUB CX,word ptr ES:[SI + 0x2]
  003b:052d  MOV word ptr [BP + -0x30],CX
  003b:0530  LES BX,[BP + -0x8]
  003b:0533  ADD AX,word ptr ES:[BX]
  003b:0536  LES SI,[BP + -0x4]
  003b:0539  MOV word ptr ES:[SI],AX
  003b:053c  LES BX,[BP + -0x8]
  003b:053f  ADD CX,word ptr ES:[BX + 0x2]
  003b:0543  LES SI,[BP + -0x4]
  003b:0546  MOV word ptr ES:[SI + 0x2],CX
  003b:054a  PUSH ES
  003b:054b  LES BX,[BP + -0x8]
  003b:054e  MOV DX,word ptr ES:[BX + 0x4]
  003b:0552  POP ES
  003b:0553  MOV word ptr ES:[SI + 0x4],DX
  003b:0557  PUSH ES
  003b:0558  LES BX,[BP + -0x8]
  003b:055b  MOV BX,word ptr ES:[BX + 0x6]
  003b:055f  POP ES
  003b:0560  MOV word ptr ES:[SI + 0x6],BX
  003b:0564  LES DI,[BP + 0x8]
  003b:0567  PUSH ES
  003b:0568  PUSH DI
  003b:0569  PUSH AX
  003b:056a  PUSH CX
  003b:056b  PUSH DX
  003b:056c  PUSH BX
  003b:056d  CALLF 0x0180:004e
  003b:0572  MOV word ptr [BP + -0x32],AX
  003b:0575  CMP AX,-0x1
  003b:0578  JLE 0x003b:05cc
  003b:057a  LES BX,[BP + 0x8]
  003b:057d  PUSH ES
  003b:057e  PUSH BX
  003b:057f  LES BX,[BP + 0x4]
  003b:0582  PUSH ES
  003b:0583  PUSH BX
  003b:0584  CALLF 0x003f:034a
  003b:0589  MOV word ptr [BP + -0x32],AX
  003b:058c  CMP AX,-0x1
  003b:058f  JLE 0x003b:0578
  003b:0591  LES BX,[BP + -0x4]
  003b:0594  PUSH ES
  003b:0595  PUSH BX
  003b:0596  MOV AX,0x0
  003b:0599  PUSH AX
  003b:059a  MOV AX,0x4000
  003b:059d  PUSH AX
  003b:059e  LES BX,[BP + 0x4]
  003b:05a1  LES BX,ES:[BX + 0x56]
  003b:05a5  PUSH ES
  003b:05a6  PUSH BX
  003b:05a7  CALLF 0x0190:0002
  003b:05ac  LES BX,[BP + -0xc]
  003b:05af  LES BX,ES:[BX]
  003b:05b2  PUSH ES
  003b:05b3  PUSH BX
  003b:05b4  LES BX,[BP + -0xc]
  003b:05b7  PUSH word ptr ES:[BX + 0x8]
  003b:05bb  PUSH word ptr [BP + -0x2e]
  003b:05be  PUSH word ptr [BP + -0x30]
  003b:05c1  CALLF 0x015a:0062
  003b:05c6  MOV AX,word ptr [BP + -0x32]
  003b:05c9  CMP AX,-0x1
  003b:05cc  JLE 0x003b:063b
  003b:05ce  LES BX,[BP + -0x1c]
  003b:05d1  MOV AX,word ptr [BP + -0x2e]
  003b:05d4  ADD word ptr ES:[BX],AX
  003b:05d7  MOV CX,word ptr [BP + -0x30]
  003b:05da  ADD word ptr ES:[BX + 0x2],CX
  003b:05de  LES BX,[BP + -0x4]
  003b:05e1  MOV DX,word ptr ES:[BX]
  003b:05e4  LES SI,[BP + -0x8]
  003b:05e7  MOV word ptr ES:[SI],DX
  003b:05ea  PUSH ES
  003b:05eb  LES BX,[BP + -0x4]
  003b:05ee  MOV DX,word ptr ES:[BX + 0x2]
  003b:05f2  POP ES
  003b:05f3  MOV word ptr ES:[SI + 0x2],DX
  003b:05f7  LES BX,[BP + -0x10]
  003b:05fa  MOV DX,word ptr ES:[BX]
  003b:05fd  LES SI,[BP + -0x20]
  003b:0600  MOV word ptr ES:[SI],DX
  003b:0603  LES BX,[BP + -0x10]
  003b:0606  MOV BX,word ptr ES:[BX + 0x2]
  003b:060a  LES SI,[BP + -0x20]
  003b:060d  MOV word ptr ES:[SI + 0x2],BX
  003b:0611  ADD AX,DX
  003b:0613  LES SI,[BP + -0x18]
  003b:0616  MOV word ptr ES:[SI],AX
  003b:0619  ADD CX,BX
  003b:061b  MOV word ptr ES:[SI + 0x2],CX
  003b:061f  LES SI,[BP + -0x14]
  003b:0622  MOV word ptr ES:[SI],DX
  003b:0625  MOV word ptr ES:[SI + 0x2],BX
  003b:0629  LES BX,[BP + 0x8]
  003b:062c  PUSH ES
  003b:062d  PUSH BX
  003b:062e  LES BX,[BP + 0x4]
  003b:0631  PUSH ES
  003b:0632  PUSH BX
  003b:0633  CALLF 0x003f:03b1
  003b:0638  MOV word ptr [BP + -0x32],AX
  003b:063b  MOV SP,BP
  003b:063d  POP BP
  003b:063e  RET 0x8

FUN_003b_0641:
  003b:0641  PUSH BP
  003b:0642  MOV BP,SP
  003b:0644  PUSH CX
  003b:0645  LES BX,[BP + 0x4]
  003b:0648  CMP byte ptr ES:[BX],0x2
  003b:064c  JNZ 0x003b:0658
  003b:064e  CALLF 0x01fa:0000
  003b:0653  MOV AX,0x2
  003b:0656  JMP 0x003b:0660
  003b:0658  CALLF 0x01fa:0000
  003b:065d  MOV AX,0xfeba
  003b:0660  MOV SP,BP
  003b:0662  POP BP
  003b:0663  RET 0x8

FUN_003b_0666:
  003b:0666  PUSH BP
  003b:0667  MOV BP,SP
  003b:0669  SUB SP,0x1c
  003b:066c  LES BX,[BP + 0x8]
  003b:066f  LES BX,ES:[BX + 0x2]
  003b:0673  MOV word ptr [BP + -0x1a],BX
  003b:0676  MOV word ptr [BP + -0x18],ES
  003b:0679  LEA AX,[BX + 0x18]
  003b:067c  MOV word ptr [BP + -0x16],AX
  003b:067f  MOV word ptr [BP + -0x14],ES
  003b:0682  LES BX,[BP + 0x4]
  003b:0685  LEA AX,[BX + 0x32]
  003b:0688  MOV word ptr [BP + -0xa],AX
  003b:068b  MOV word ptr [BP + -0x8],ES
  003b:068e  LES BX,[BP + 0x4]
  003b:0691  LEA AX,[BX + 0x2e]
  003b:0694  MOV word ptr [BP + -0x12],AX
  003b:0697  MOV word ptr [BP + -0x10],ES
  003b:069a  LES BX,[BP + 0x4]
  003b:069d  LEA AX,[BX + 0x36]
  003b:06a0  MOV word ptr [BP + -0xe],AX
  003b:06a3  MOV word ptr [BP + -0xc],ES
  003b:06a6  LES BX,[BP + 0x4]
  003b:06a9  MOV AL,byte ptr ES:[BX + 0x5]
  003b:06ad  RCR AL,0x1
  003b:06af  JNC 0x003b:06b7
  003b:06b1  LES BX,ES:[BX + 0x4a]
  003b:06b5  JMP 0x003b:06be
  003b:06b7  LES BX,[BP + 0x4]
  003b:06ba  LES BX,ES:[BX + 0x46]
  003b:06be  PUSH ES
  003b:06bf  PUSH BX
  003b:06c0  LEA AX,[BP + -0x6]
  003b:06c3  PUSH SS
  003b:06c4  PUSH AX
  003b:06c5  CALLF 0x01ca:0002
  003b:06ca  LES BX,[BP + 0x4]
  003b:06cd  MOV AX,word ptr ES:[BX + 0xa]
  003b:06d1  CMP AX,word ptr [BP + -0x6]
  003b:06d4  JNC 0x003b:06db
  003b:06d6  MOV byte ptr ES:[BX + 0x6],0x0
  003b:06db  LES BX,[BP + 0x4]
  003b:06de  LEA AX,[BX + 0x26]
  003b:06e1  MOV word ptr [BP + -0x4],AX
  003b:06e4  MOV word ptr [BP + -0x2],ES
  003b:06e7  LES BX,[BP + 0x4]
  003b:06ea  MOV AL,byte ptr ES:[BX + 0x5]
  003b:06ee  RCR AL,0x1
  003b:06f0  JNC 0x003b:0700
  003b:06f2  LES BX,[BP + 0x8]
  003b:06f5  PUSH ES
  003b:06f6  PUSH BX
  003b:06f7  LES BX,[BP + 0x4]
  003b:06fa  LES BX,ES:[BX + 0x4a]
  003b:06fe  JMP 0x003b:070c
  003b:0700  LES BX,[BP + 0x8]
  003b:0703  PUSH ES
  003b:0704  PUSH BX
  003b:0705  LES BX,[BP + 0x4]
  003b:0708  LES BX,ES:[BX + 0x46]
  003b:070c  PUSH ES
  003b:070d  PUSH BX
  003b:070e  LES BX,[BP + -0x4]
  003b:0711  PUSH ES
  003b:0712  PUSH BX
  003b:0713  CALLF 0x003f:0635
  003b:0718  MOV word ptr [BP + -0x1c],AX
  003b:071b  MOV AX,word ptr [BP + -0x1c]
  003b:071e  CMP AX,-0x1
  003b:0721  JLE 0x003b:0784
  003b:0723  LES BX,[BP + -0x4]
  003b:0726  PUSH ES
  003b:0727  PUSH BX
  003b:0728  MOV AX,0x0
  003b:072b  PUSH AX
  003b:072c  MOV AX,0x4000
  003b:072f  PUSH AX
  003b:0730  LES BX,[BP + 0x4]
  003b:0733  LES BX,ES:[BX + 0x56]
  003b:0737  PUSH ES
  003b:0738  PUSH BX
  003b:0739  CALLF 0x0190:0002
  003b:073e  LES BX,[BP + -0x4]
  003b:0741  MOV AX,word ptr ES:[BX]
  003b:0744  LES SI,[BP + -0xe]
  003b:0747  MOV word ptr ES:[SI],AX
  003b:074a  LES BX,[BP + -0x4]
  003b:074d  MOV CX,word ptr ES:[BX + 0x2]
  003b:0751  LES BX,[BP + -0xe]
  003b:0754  MOV word ptr ES:[BX + 0x2],CX
  003b:0758  LES BX,[BP + -0xa]
  003b:075b  MOV word ptr ES:[BX],AX
  003b:075e  MOV word ptr ES:[BX + 0x2],CX
  003b:0762  MOV DX,0x0
  003b:0765  LES BX,[BP + -0x12]
  003b:0768  MOV word ptr ES:[BX],DX
  003b:076b  MOV word ptr ES:[BX + 0x2],DX
  003b:076f  LES BX,[BP + -0x16]
  003b:0772  MOV word ptr ES:[BX],AX
  003b:0775  MOV word ptr ES:[BX + 0x2],CX
  003b:0779  LES BX,[BP + 0x4]
  003b:077c  MOV byte ptr ES:[BX + 0x4],0x1
  003b:0781  MOV AX,word ptr [BP + -0x1c]
  003b:0784  MOV SP,BP
  003b:0786  POP BP
  003b:0787  RET 0x8

FUN_003b_078a:
  003b:078a  PUSH BP
  003b:078b  MOV BP,SP
  003b:078d  SUB SP,0x86
  003b:0791  LES BX,[BP + 0x8]
  003b:0794  LES BX,ES:[BX + 0x2]
  003b:0798  MOV word ptr [BP + -0x7e],BX
  003b:079b  MOV word ptr [BP + -0x7c],ES
  003b:079e  LEA AX,[BX + 0x14]
  003b:07a1  MOV word ptr [BP + 0xff7e],AX
  003b:07a5  MOV word ptr [BP + -0x80],ES
  003b:07a8  MOV AL,0x0
  003b:07aa  LEA DI,[BP + -0x70]
  003b:07ad  MOV CX,0x68
  003b:07b0  PUSH SS
  003b:07b1  POP ES
  003b:07b2  CLD
  003b:07b3  STOSB.REP ES:DI
  003b:07b5  LES BX,[BP + 0x4]
  003b:07b8  MOV CX,word ptr ES:[BX + 0x12]
  003b:07bc  LEA SI,[BX + 0xaa]
  003b:07c0  LEA DI,[BP + -0x5a]
  003b:07c3  PUSH DS
  003b:07c4  PUSH ES
  003b:07c5  PUSH SS
  003b:07c6  POP ES
  003b:07c7  POP DS
  003b:07c8  CLD
  003b:07c9  MOVSB.REP ES:DI,SI
  003b:07cb  POP DS
  003b:07cc  LES BX,[BP + 0x4]
  003b:07cf  MOV AX,word ptr ES:[BX + 0x12]
  003b:07d3  MOV word ptr [BP + -0xa],AX
  003b:07d6  LES BX,[BP + 0xff7e]
  003b:07da  MOV AX,word ptr ES:[BX]
  003b:07dd  MOV word ptr [BP + -0x6a],AX
  003b:07e0  MOV AX,word ptr ES:[BX + 0x2]
  003b:07e4  MOV word ptr [BP + -0x68],AX
  003b:07e7  LES BX,[BP + 0x8]
  003b:07ea  PUSH ES
  003b:07eb  PUSH BX
  003b:07ec  LEA AX,[BP + -0x70]
  003b:07ef  PUSH SS
  003b:07f0  PUSH AX
  003b:07f1  CALLF 0x007b:0a5a
  003b:07f6  MOV word ptr [BP + 0xff7a],AX
  003b:07fa  CMP AX,-0x1
  003b:07fd  JG 0x003b:0802
  003b:07ff  JMP 0x003b:092f
  003b:0802  MOV word ptr [BP + -0x76],0x0
  003b:0807  LES AX,[BP + -0x70]
  003b:080a  MOV word ptr [BP + -0x74],AX
  003b:080d  MOV word ptr [BP + -0x72],ES
  003b:0810  LES BX,[BP + 0x4]
  003b:0813  LES BX,ES:[BX + 0x4a]
  003b:0817  PUSH ES
  003b:0818  PUSH BX
  003b:0819  CALLF 0x01be:0002
  003b:081e  MOV AX,word ptr [BP + -0x6c]
  003b:0821  CMP AX,word ptr [BP + -0x76]
  003b:0824  JBE 0x003b:088f
  003b:0826  CMP word ptr [BP + 0xff7a],-0x1
  003b:082b  JLE 0x003b:088f
  003b:082d  LES BX,[BP + 0x4]
  003b:0830  LES BX,ES:[BX + 0x4a]
  003b:0834  PUSH ES
  003b:0835  PUSH BX
  003b:0836  LEA AX,[BP + -0x8]
  003b:0839  PUSH SS
  003b:083a  PUSH AX
  003b:083b  CALLF 0x01c6:0002
  003b:0840  MOV word ptr [BP + 0xff7a],AX
  003b:0844  CMP AX,-0x1
  003b:0847  JLE 0x003b:081e
  003b:0849  MOV SI,word ptr [BP + -0x76]
  003b:084c  SHL SI,0x1
  003b:084e  SHL SI,0x1
  003b:0850  LES BX,[BP + -0x74]
  003b:0853  LES BX,ES:[BX + SI]
  003b:0856  PUSH ES
  003b:0857  PUSH BX
  003b:0858  CALLF 0x0174:0002
  003b:085d  MOV SI,word ptr [BP + -0x76]
  003b:0860  SHL SI,0x1
  003b:0862  SHL SI,0x1
  003b:0864  LES BX,[BP + -0x74]
  003b:0867  LES BX,ES:[BX + SI]
  003b:086a  PUSH ES
  003b:086b  PUSH BX
  003b:086c  CALLF 0x0170:0002
  003b:0871  MOV SI,word ptr [BP + -0x76]
  003b:0874  SHL SI,0x1
  003b:0876  SHL SI,0x1
  003b:0878  LES BX,[BP + -0x74]
  003b:087b  LES AX,ES:[BX + SI]
  003b:087e  PUSH ES
  003b:087f  LES BX,[BP + -0x8]
  003b:0882  MOV word ptr ES:[BX],AX
  003b:0885  POP DX
  003b:0886  MOV word ptr ES:[BX + 0x2],DX
  003b:088a  INC word ptr [BP + -0x76]
  003b:088d  JMP 0x003b:081e
  003b:088f  MOV AX,word ptr [BP + -0x76]
  003b:0892  CMP word ptr [BP + -0x6c],AX
  003b:0895  JBE 0x003b:08f8
  003b:0897  LES BX,[BP + 0x8]
  003b:089a  PUSH ES
  003b:089b  PUSH BX
  003b:089c  SHL AX,0x1
  003b:089e  SHL AX,0x1
  003b:08a0  MOV SI,AX
  003b:08a2  LES BX,[BP + -0x74]
  003b:08a5  LES BX,ES:[BX + SI]
  003b:08a8  PUSH ES
  003b:08a9  PUSH BX
  003b:08aa  LEA AX,[BP + -0x7a]
  003b:08ad  PUSH SS
  003b:08ae  PUSH AX
  003b:08af  CALLF 0x012a:0002
  003b:08b4  MOV word ptr [BP + 0xff7c],AX
  003b:08b8  CMP AX,0x2
  003b:08bb  JL 0x003b:08df
  003b:08bd  LES BX,[BP + 0x8]
  003b:08c0  PUSH ES
  003b:08c1  PUSH BX
  003b:08c2  LES BX,[BP + -0x7a]
  003b:08c5  PUSH ES
  003b:08c6  PUSH BX
  003b:08c7  MOV SI,word ptr [BP + -0x76]
  003b:08ca  SHL SI,0x1
  003b:08cc  SHL SI,0x1
  003b:08ce  LES BX,[BP + -0x74]
  003b:08d1  LES BX,ES:[BX + SI]
  003b:08d4  PUSH ES
  003b:08d5  PUSH BX
  003b:08d6  CALLF 0x0160:00cb
  003b:08db  MOV word ptr [BP + 0xff7c],AX
  003b:08df  MOV AX,word ptr [BP + 0xff7c]
  003b:08e3  CMP AX,-0x1
  003b:08e6  JG 0x003b:08f3
  003b:08e8  LES BX,[BP + 0x8]
  003b:08eb  PUSH ES
  003b:08ec  PUSH BX
  003b:08ed  PUSH AX
  003b:08ee  CALLF 0x0182:0002
  003b:08f3  INC word ptr [BP + -0x76]
  003b:08f6  JMP 0x003b:088f
  003b:08f8  LES AX,[BP + -0x70]
  003b:08fb  MOV DI,ES
  003b:08fd  OR DI,AX
  003b:08ff  JZ 0x003b:090c
  003b:0901  PUSH ES
  003b:0902  PUSH AX
  003b:0903  CALLF 0x01fa:0090
  003b:0908  MOV word ptr [BP + 0xff7c],AX
  003b:090c  LES BX,[BP + 0x8]
  003b:090f  PUSH ES
  003b:0910  PUSH BX
  003b:0911  LES BX,[BP + 0x4]
  003b:0914  PUSH ES
  003b:0915  PUSH BX
  003b:0916  CALL 0x003b:0666
  003b:0919  MOV word ptr [BP + 0xff7a],AX
  003b:091d  LES BX,[BP + 0x4]
  003b:0920  LES BX,ES:[BX + 0x4a]
  003b:0924  PUSH ES
  003b:0925  PUSH BX
  003b:0926  CALLF 0x01be:0002
  003b:092b  MOV AX,word ptr [BP + 0xff7a]
  003b:092f  MOV SP,BP
  003b:0931  POP BP
  003b:0932  RET 0x8

FUN_003b_0935:
  003b:0935  PUSH BP
  003b:0936  MOV BP,SP
  003b:0938  PUSH CX
  003b:0939  LES BX,[BP + 0x4]
  003b:093c  CMP byte ptr ES:[BX],0x3
  003b:0940  JNZ 0x003b:0960
  003b:0942  LES BX,[BP + 0x4]
  003b:0945  CMP word ptr ES:[BX + 0x2e],0x0
  003b:094a  JNZ 0x003b:0960
  003b:094c  CMP word ptr ES:[BX + 0x30],0x0
  003b:0951  JNZ 0x003b:0960
  003b:0953  MOV AL,byte ptr ES:[BX + 0x5]
  003b:0957  RCR AL,0x1
  003b:0959  JC 0x003b:0960
  003b:095b  MOV AX,0xfdc3
  003b:095e  JMP 0x003b:0963
  003b:0960  MOV AX,0x2
  003b:0963  MOV SP,BP
  003b:0965  POP BP
  003b:0966  RET 0x8

DEGRPO_24_MAY_84_0969:
  003b:0969  PUSH DS
  003b:096a  MOV DS,word ptr CS:[0x0]
  003b:096f  PUSH BP
  003b:0970  MOV BP,SP
  003b:0972  PUSH CX
  003b:0973  PUSH CX
  003b:0974  LES BX,[BP + 0x10]
  003b:0977  PUSH ES
  003b:0978  PUSH BX
  003b:0979  LES BX,[BP + 0xc]
  003b:097c  PUSH ES
  003b:097d  PUSH BX
  003b:097e  CALL 0x003b:0666
  003b:0981  MOV word ptr [BP + -0x4],AX
  003b:0984  CMP AX,-0x1
  003b:0987  JG 0x003b:0993
  003b:0989  LES BX,[BP + 0x8]
  003b:098c  MOV byte ptr ES:[BX],0x8
  003b:0990  JMP 0x003b:0a86
  003b:0993  LES BX,[BP + 0x8]
  003b:0996  CMP byte ptr ES:[BX],0xa
  003b:099a  JC 0x003b:09ac
  003b:099c  LES BX,[BP + 0x10]
  003b:099f  PUSH ES
  003b:09a0  PUSH BX
  003b:09a1  CALLF 0x004b:0a1c
  003b:09a6  LES BX,[BP + 0x8]
  003b:09a9  MOV byte ptr ES:[BX],AL
  003b:09ac  LES BX,[BP + 0x8]
  003b:09af  MOV BL,byte ptr ES:[BX]
  003b:09b2  MOV BH,0x0
  003b:09b4  SHL BX,0x1
  003b:09b6  JMP word ptr CS:[BX + 0x9bb]
  003b:09cf  LES BX,[BP + 0x10]
  003b:09d2  PUSH ES
  003b:09d3  PUSH BX
  003b:09d4  LES BX,[BP + 0xc]
  003b:09d7  PUSH ES
  003b:09d8  PUSH BX
  003b:09d9  CALL 0x003b:0408
  003b:09dc  JMP 0x003b:0a42
  003b:09de  LES BX,[BP + 0x10]
  003b:09e1  PUSH ES
  003b:09e2  PUSH BX
  003b:09e3  LES BX,[BP + 0xc]
  003b:09e6  PUSH ES
  003b:09e7  PUSH BX
  003b:09e8  CALL 0x003b:0491
  003b:09eb  JMP 0x003b:09dc
  003b:09ed  LES BX,[BP + 0x10]
  003b:09f0  PUSH ES
  003b:09f1  PUSH BX
  003b:09f2  LES BX,[BP + 0xc]
  003b:09f5  PUSH ES
  003b:09f6  PUSH BX
  003b:09f7  CALL 0x003b:01dc
  003b:09fa  JMP 0x003b:0a09
  003b:09fc  LES BX,[BP + 0x10]
  003b:09ff  PUSH ES
  003b:0a00  PUSH BX
  003b:0a01  LES BX,[BP + 0xc]
  003b:0a04  PUSH ES
  003b:0a05  PUSH BX
  003b:0a06  CALL 0x003b:0218
  003b:0a09  MOV word ptr [BP + -0x4],AX
  003b:0a0c  CMP AX,-0x1
  003b:0a0f  JLE 0x003b:0a14
  003b:0a11  JMP 0x003b:0a9d
  003b:0a14  LES BX,[BP + 0x10]
  003b:0a17  PUSH ES
  003b:0a18  PUSH BX
  003b:0a19  LES BX,[BP + 0xc]
  003b:0a1c  PUSH ES
  003b:0a1d  PUSH BX
  003b:0a1e  MOV AL,0x1
  003b:0a20  PUSH AX
  003b:0a21  CALL 0x003b:0002
  003b:0a24  MOV word ptr [BP + -0x2],AX
  003b:0a27  LES BX,[BP + 0x8]
  003b:0a2a  MOV byte ptr ES:[BX],0x8
  003b:0a2e  MOV AX,word ptr [BP + -0x4]
  003b:0a31  JMP 0x003b:0a86
  003b:0a33  LES BX,[BP + 0x10]
  003b:0a36  PUSH ES
  003b:0a37  PUSH BX
  003b:0a38  LES BX,[BP + 0xc]
  003b:0a3b  PUSH ES
  003b:0a3c  PUSH BX
  003b:0a3d  CALLF 0x003f:0002
  003b:0a42  JMP 0x003b:0a9a
  003b:0a44  LES BX,[BP + 0x10]
  003b:0a47  PUSH ES
  003b:0a48  PUSH BX
  003b:0a49  LES BX,[BP + 0xc]
  003b:0a4c  PUSH ES
  003b:0a4d  PUSH BX
  003b:0a4e  CALL 0x003b:0641
  003b:0a51  JMP 0x003b:0a9a
  003b:0a53  LES BX,[BP + 0x10]
  003b:0a56  PUSH ES
  003b:0a57  PUSH BX
  003b:0a58  LES BX,[BP + 0xc]
  003b:0a5b  PUSH ES
  003b:0a5c  PUSH BX
  003b:0a5d  CALL 0x003b:0935
  003b:0a60  MOV word ptr [BP + -0x4],AX
  003b:0a63  MOV CX,0x2
  003b:0a66  CMP AX,CX
  003b:0a68  JL 0x003b:0a9d
  003b:0a6a  MOV AX,CX
  003b:0a6c  JMP 0x003b:0a86
  003b:0a6e  MOV AX,0x2
  003b:0a71  JMP 0x003b:0a86
  003b:0a73  LES BX,[BP + 0x10]
  003b:0a76  PUSH ES
  003b:0a77  PUSH BX
  003b:0a78  LES BX,[BP + 0xc]
  003b:0a7b  PUSH ES
  003b:0a7c  PUSH BX
  003b:0a7d  MOV AL,0x1
  003b:0a7f  PUSH AX
  003b:0a80  CALL 0x003b:0002
  003b:0a83  MOV word ptr [BP + -0x4],AX
  003b:0a86  MOV SP,BP
  003b:0a88  POP BP
  003b:0a89  POP DS
  003b:0a8a  RETF 0xc
  003b:0a8d  LES BX,[BP + 0x10]
  003b:0a90  PUSH ES
  003b:0a91  PUSH BX
  003b:0a92  LES BX,[BP + 0xc]
  003b:0a95  PUSH ES
  003b:0a96  PUSH BX
  003b:0a97  CALL 0x003b:0247
  003b:0a9a  MOV word ptr [BP + -0x4],AX
  003b:0a9d  MOV AX,word ptr [BP + -0x4]
  003b:0aa0  CMP AX,-0x1
  003b:0aa3  JG 0x003b:0ab0
  003b:0aa5  LES BX,[BP + 0x10]
  003b:0aa8  PUSH ES
  003b:0aa9  PUSH BX
  003b:0aaa  PUSH AX
  003b:0aab  CALLF 0x0182:0002
  003b:0ab0  MOV word ptr [BP + -0x4],0x2
  003b:0ab5  JMP 0x003b:099c
