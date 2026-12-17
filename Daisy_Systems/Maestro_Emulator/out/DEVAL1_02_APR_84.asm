
DEVAL1_02_APR_84_0002:
  009b:0002  PUSH DS
  009b:0003  MOV DS,word ptr CS:[0x0]
  009b:0008  PUSH BP
  009b:0009  MOV BP,SP
  009b:000b  PUSH CX
  009b:000c  LES BX,[BP + 0x8]
  009b:000f  CMP word ptr ES:[BX],0x0
  009b:0013  JGE 0x009b:001a
  009b:0015  INC word ptr ES:[BX]
  009b:0018  JMP 0x009b:002d
  009b:001a  LES BX,[BP + 0x8]
  009b:001d  CMP word ptr ES:[BX],0x0
  009b:0021  JLE 0x009b:0028
  009b:0023  DEC word ptr ES:[BX]
  009b:0026  JMP 0x009b:002d
  009b:0028  MOV AX,0xfffb
  009b:002b  JMP 0x009b:0030
  009b:002d  MOV AX,0x2
  009b:0030  MOV SP,BP
  009b:0032  POP BP
  009b:0033  POP DS
  009b:0034  RETF 0x4

DEVAL1_02_APR_84_0037:
  009b:0037  PUSH DS
  009b:0038  MOV DS,word ptr CS:[0x0]
  009b:003d  PUSH BP
  009b:003e  MOV BP,SP
  009b:0040  SUB SP,0xc
  009b:0043  CMP word ptr [BP + 0x12],0x0
  009b:0047  JZ 0x009b:0089
  009b:0049  MOV byte ptr [BP + -0xc],0x4
  009b:004d  LEA AX,[BP + 0x12]
  009b:0050  MOV word ptr [BP + -0xb],AX
  009b:0053  MOV word ptr [BP + -0x9],SS
  009b:0056  MOV AL,byte ptr [BP + 0x8]
  009b:0059  MOV byte ptr [BP + -0x7],AL
  009b:005c  LES AX,[BP + 0xa]
  009b:005f  MOV word ptr [BP + -0x6],AX
  009b:0062  MOV word ptr [BP + -0x4],ES
  009b:0065  LES BX,[BP + 0xe]
  009b:0068  PUSH ES
  009b:0069  PUSH BX
  009b:006a  MOV AX,0x0
  009b:006d  PUSH DS
  009b:006e  PUSH AX
  009b:006f  MOV AX,0x3a
  009b:0072  PUSH AX
  009b:0073  MOV AX,0x2
  009b:0076  PUSH AX
  009b:0077  LEA AX,[BP + -0xc]
  009b:007a  PUSH SS
  009b:007b  PUSH AX
  009b:007c  CALLF 0x00e8:08ca
  009b:0081  MOV word ptr [BP + -0x2],AX
  009b:0084  MOV AX,0xfffd
  009b:0087  JMP 0x009b:008c
  009b:0089  MOV AX,0x2
  009b:008c  MOV SP,BP
  009b:008e  POP BP
  009b:008f  POP DS
  009b:0090  RETF 0xe

FUN_009b_0093:
  009b:0093  PUSH BP
  009b:0094  MOV BP,SP
  009b:0096  SUB SP,0x32
  009b:0099  LES BX,[BP + 0x12]
  009b:009c  LES BX,ES:[BX + 0x74]
  009b:00a0  MOV word ptr [BP + -0x4],BX
  009b:00a3  MOV word ptr [BP + -0x2],ES
  009b:00a6  MOV AX,word ptr [BP + 0x10]
  009b:00a9  MOV CX,0x1a
  009b:00ac  MUL CX
  009b:00ae  MOV SI,AX
  009b:00b0  LEA CX,[BX + SI + 0x5]
  009b:00b3  MOV word ptr [BP + -0x8],CX
  009b:00b6  MOV word ptr [BP + -0x6],ES
  009b:00b9  LES BX,[BP + -0x4]
  009b:00bc  MOV AL,byte ptr ES:[BX + SI + 0x4]
  009b:00c0  MOV AH,0x0
  009b:00c2  MOV word ptr [BP + -0xa],AX
  009b:00c5  MOV CX,0xf
  009b:00c8  CMP AX,CX
  009b:00ca  JBE 0x009b:00cf
  009b:00cc  MOV word ptr [BP + -0xa],CX
  009b:00cf  MOV word ptr [BP + -0xc],0x0
  009b:00d4  MOV AX,word ptr [BP + -0xa]
  009b:00d7  DEC AX
  009b:00d8  MOV CX,word ptr [BP + -0xc]
  009b:00db  CMP AX,CX
  009b:00dd  JC 0x009b:00ef
  009b:00df  LES BX,[BP + -0x8]
  009b:00e2  MOV SI,CX
  009b:00e4  MOV AL,byte ptr ES:[BX + SI]
  009b:00e7  MOV byte ptr [BP + SI + -0x31],AL
  009b:00ea  INC word ptr [BP + -0xc]
  009b:00ed  JNZ 0x009b:00d4
  009b:00ef  MOV byte ptr [BP + -0x22],0x2
  009b:00f3  LEA AX,[BP + 0x10]
  009b:00f6  MOV word ptr [BP + -0x21],AX
  009b:00f9  MOV word ptr [BP + -0x1f],SS
  009b:00fc  MOV AL,byte ptr [BP + -0xa]
  009b:00ff  MOV byte ptr [BP + -0x1d],AL
  009b:0102  LEA AX,[BP + -0x31]
  009b:0105  MOV word ptr [BP + -0x1c],AX
  009b:0108  MOV word ptr [BP + -0x1a],SS
  009b:010b  MOV AL,byte ptr [BP + 0x4]
  009b:010e  MOV byte ptr [BP + -0x18],AL
  009b:0111  LES AX,[BP + 0x6]
  009b:0114  MOV word ptr [BP + -0x17],AX
  009b:0117  MOV word ptr [BP + -0x15],ES
  009b:011a  CMP word ptr [BP + 0xa],-0x1
  009b:011e  JNZ 0x009b:012a
  009b:0120  LES BX,[BP + 0x16]
  009b:0123  PUSH ES
  009b:0124  PUSH BX
  009b:0125  MOV AX,0xa0
  009b:0128  JMP 0x009b:0142
  009b:012a  CMP word ptr [BP + 0xa],-0x2
  009b:012e  JNZ 0x009b:013a
  009b:0130  LES BX,[BP + 0x16]
  009b:0133  PUSH ES
  009b:0134  PUSH BX
  009b:0135  MOV AX,0x6d
  009b:0138  JMP 0x009b:0142
  009b:013a  LES BX,[BP + 0x16]
  009b:013d  PUSH ES
  009b:013e  PUSH BX
  009b:013f  MOV AX,0x3a
  009b:0142  PUSH DS
  009b:0143  PUSH AX
  009b:0144  MOV AX,0x33
  009b:0147  PUSH AX
  009b:0148  MOV AX,0x3
  009b:014b  PUSH AX
  009b:014c  LEA AX,[BP + -0x22]
  009b:014f  PUSH SS
  009b:0150  PUSH AX
  009b:0151  CALLF 0x00e8:0922
  009b:0156  MOV word ptr [BP + -0xe],AX
  009b:0159  LES BX,[BP + 0xc]
  009b:015c  PUSH ES
  009b:015d  PUSH BX
  009b:015e  CALLF 0x009b:0002
  009b:0163  MOV word ptr [BP + -0xe],AX
  009b:0166  MOV CX,word ptr [BP + 0xa]
  009b:0169  CMP CX,AX
  009b:016b  JGE 0x009b:0170
  009b:016d  MOV word ptr [BP + -0xe],CX
  009b:0170  MOV AX,word ptr [BP + -0xe]
  009b:0173  MOV SP,BP
  009b:0175  POP BP
  009b:0176  RET 0x16

DEVAL1_02_APR_84_0179:
  009b:0179  PUSH DS
  009b:017a  MOV DS,word ptr CS:[0x0]
  009b:017f  PUSH BP
  009b:0180  MOV BP,SP
  009b:0182  SUB SP,0x24
  009b:0185  MOV word ptr [BP + -0x18],0x2
  009b:018a  LES BX,[BP + 0xc]
  009b:018d  LEA AX,[BX + 0x88]
  009b:0191  MOV word ptr [BP + -0x4],AX
  009b:0194  MOV word ptr [BP + -0x2],ES
  009b:0197  LES BX,[BP + 0xc]
  009b:019a  LES AX,ES:[BX + 0x88]
  009b:019f  MOV word ptr [BP + -0x8],AX
  009b:01a2  MOV word ptr [BP + -0x6],ES
  009b:01a5  PUSH ES
  009b:01a6  PUSH AX
  009b:01a7  LES BX,[BP + 0x10]
  009b:01aa  PUSH ES
  009b:01ab  PUSH BX
  009b:01ac  MOV AX,0x2f4
  009b:01af  PUSH DS
  009b:01b0  PUSH AX
  009b:01b1  MOV AX,0x7
  009b:01b4  PUSH AX
  009b:01b5  CALLF 0x009b:0037
  009b:01ba  CMP AX,-0x1
  009b:01bd  JG 0x009b:01c5
  009b:01bf  MOV AX,0xfffd
  009b:01c2  JMP 0x009b:0276
  009b:01c5  LES BX,[BP + -0x4]
  009b:01c8  CMP word ptr ES:[BX + 0x8],0x0
  009b:01cd  JNZ 0x009b:0220
  009b:01cf  LES BX,[BP + 0xc]
  009b:01d2  LEA BX,[BX + 0x74]
  009b:01d5  MOV word ptr [BP + -0x10],BX
  009b:01d8  MOV word ptr [BP + -0xe],ES
  009b:01db  CMP word ptr ES:[BX + 0x8],0x0
  009b:01e0  JZ 0x009b:0220
  009b:01e2  MOV AX,0xfffd
  009b:01e5  CMP word ptr [BP + -0x18],AX
  009b:01e8  JLE 0x009b:01ed
  009b:01ea  MOV word ptr [BP + -0x18],AX
  009b:01ed  LES BX,[BP + 0x10]
  009b:01f0  PUSH ES
  009b:01f1  PUSH BX
  009b:01f2  MOV AX,0xd3
  009b:01f5  PUSH DS
  009b:01f6  PUSH AX
  009b:01f7  MOV AX,0x60
  009b:01fa  PUSH AX
  009b:01fb  CALLF 0x00e8:017f
  009b:0200  MOV word ptr [BP + -0x1a],AX
  009b:0203  LES BX,[BP + 0x8]
  009b:0206  PUSH ES
  009b:0207  PUSH BX
  009b:0208  CALLF 0x009b:0002
  009b:020d  MOV word ptr [BP + -0x1a],AX
  009b:0210  CMP word ptr [BP + -0x18],AX
  009b:0213  JLE 0x009b:0218
  009b:0215  MOV word ptr [BP + -0x18],AX
  009b:0218  MOV AX,word ptr [BP + -0x18]
  009b:021b  CMP AX,-0x5
  009b:021e  JLE 0x009b:0276
  009b:0220  LES BX,[BP + -0x4]
  009b:0223  CMP word ptr ES:[BX + 0x8],0x0
  009b:0228  JZ 0x009b:0273
  009b:022a  MOV word ptr [BP + -0x16],0x0
  009b:022f  LES BX,[BP + -0x4]
  009b:0232  MOV AX,word ptr ES:[BX + 0x8]
  009b:0236  DEC AX
  009b:0237  MOV CX,word ptr [BP + -0x16]
  009b:023a  CMP AX,CX
  009b:023c  JC 0x009b:0273
  009b:023e  MOV AX,CX
  009b:0240  MOV CX,0x8
  009b:0243  MUL CX
  009b:0245  LES BX,[BP + -0x8]
  009b:0248  MOV SI,AX
  009b:024a  LES AX,ES:[BX + SI]
  009b:024d  MOV word ptr [BP + -0xc],AX
  009b:0250  MOV word ptr [BP + -0xa],ES
  009b:0253  PUSH ES
  009b:0254  PUSH AX
  009b:0255  LES BX,[BP + 0x10]
  009b:0258  PUSH ES
  009b:0259  PUSH BX
  009b:025a  MOV AX,0x2fb
  009b:025d  PUSH DS
  009b:025e  PUSH AX
  009b:025f  MOV AX,0xf
  009b:0262  PUSH AX
  009b:0263  CALLF 0x009b:0037
  009b:0268  MOV word ptr [BP + -0x1a],AX
  009b:026b  CMP word ptr [BP + -0x18],AX
  009b:026e  JLE 0x009b:0273
  009b:0270  MOV word ptr [BP + -0x18],AX
  009b:0273  MOV AX,word ptr [BP + -0x18]
  009b:0276  MOV SP,BP
  009b:0278  POP BP
  009b:0279  POP DS
  009b:027a  RETF 0xc

DEVAL1_02_APR_84_027d:
  009b:027d  PUSH DS
  009b:027e  MOV DS,word ptr CS:[0x0]
  009b:0283  PUSH BP
  009b:0284  MOV BP,SP
  009b:0286  SUB SP,0x22
  009b:0289  MOV AX,0x2
  009b:028c  MOV word ptr [BP + -0x1a],AX
  009b:028f  LES BX,[BP + 0xc]
  009b:0292  LEA CX,[BX + 0x88]
  009b:0296  MOV word ptr [BP + -0x4],CX
  009b:0299  MOV word ptr [BP + -0x2],ES
  009b:029c  MOV BX,CX
  009b:029e  MOV CX,word ptr ES:[BX + 0x8]
  009b:02a2  DEC CX
  009b:02a3  MOV word ptr [BP + -0x18],CX
  009b:02a6  LES BX,[BP + 0xc]
  009b:02a9  LEA BX,[BX + 0x74]
  009b:02ac  MOV word ptr [BP + -0xc],BX
  009b:02af  MOV word ptr [BP + -0xa],ES
  009b:02b2  CMP word ptr ES:[BX + 0x8],0x0
  009b:02b7  JNZ 0x009b:02bc
  009b:02b9  JMP 0x009b:05aa
  009b:02bc  LES BX,[BP + 0xc]
  009b:02bf  LES AX,ES:[BX + 0x88]
  009b:02c4  MOV word ptr [BP + -0x8],AX
  009b:02c7  MOV word ptr [BP + -0x6],ES
  009b:02ca  LES BX,[BP + 0xc]
  009b:02cd  LES AX,ES:[BX + 0x74]
  009b:02d1  MOV word ptr [BP + -0x10],AX
  009b:02d4  MOV word ptr [BP + -0xe],ES
  009b:02d7  MOV word ptr [BP + -0x16],0x0
  009b:02dc  LES BX,[BP + -0xc]
  009b:02df  MOV AX,word ptr ES:[BX + 0x8]
  009b:02e3  DEC AX
  009b:02e4  MOV CX,word ptr [BP + -0x16]
  009b:02e7  CMP AX,CX
  009b:02e9  JNC 0x009b:02ee
  009b:02eb  JMP 0x009b:04eb
  009b:02ee  MOV AX,CX
  009b:02f0  MOV CX,0x1a
  009b:02f3  MUL CX
  009b:02f5  LES BX,[BP + -0x10]
  009b:02f8  MOV SI,AX
  009b:02fa  MOV AX,word ptr ES:[BX + SI]
  009b:02fd  MOV word ptr [BP + -0x12],AX
  009b:0300  MOV byte ptr [BP + -0x21],0x2
  009b:0304  LEA CX,[BP + -0x16]
  009b:0307  MOV word ptr [BP + -0x20],CX
  009b:030a  MOV word ptr [BP + -0x1e],SS
  009b:030d  CMP AX,word ptr [BP + -0x18]
  009b:0310  JBE 0x009b:0372
  009b:0312  LES BX,[BP + 0x10]
  009b:0315  PUSH ES
  009b:0316  PUSH BX
  009b:0317  MOV AX,0x17d
  009b:031a  PUSH DS
  009b:031b  PUSH AX
  009b:031c  MOV AX,0x25
  009b:031f  PUSH AX
  009b:0320  MOV AX,0x1
  009b:0323  PUSH AX
  009b:0324  LEA AX,[BP + -0x21]
  009b:0327  PUSH SS
  009b:0328  PUSH AX
  009b:0329  CALLF 0x00e8:08ca
  009b:032e  MOV word ptr [BP + -0x1c],AX
  009b:0331  LES BX,[BP + 0x10]
  009b:0334  PUSH ES
  009b:0335  PUSH BX
  009b:0336  MOV AX,0x1a2
  009b:0339  PUSH DS
  009b:033a  PUSH AX
  009b:033b  MOV AX,0x38
  009b:033e  PUSH AX
  009b:033f  CALLF 0x00e8:017f
  009b:0344  MOV word ptr [BP + -0x1c],AX
  009b:0347  MOV AX,0xfffd
  009b:034a  CMP word ptr [BP + -0x1a],AX
  009b:034d  JLE 0x009b:0352
  009b:034f  MOV word ptr [BP + -0x1a],AX
  009b:0352  LES BX,[BP + 0x8]
  009b:0355  PUSH ES
  009b:0356  PUSH BX
  009b:0357  CALLF 0x009b:0002
  009b:035c  MOV word ptr [BP + -0x1c],AX
  009b:035f  CMP word ptr [BP + -0x1a],AX
  009b:0362  JLE 0x009b:0367
  009b:0364  MOV word ptr [BP + -0x1a],AX
  009b:0367  MOV AX,word ptr [BP + -0x1a]
  009b:036a  CMP AX,-0x5
  009b:036d  JG 0x009b:0372
  009b:036f  JMP 0x009b:05aa
  009b:0372  MOV AX,word ptr [BP + -0x12]
  009b:0375  MOV CX,0x8
  009b:0378  MUL CX
  009b:037a  PUSH AX
  009b:037b  MOV AX,word ptr [BP + -0x16]
  009b:037e  MOV DX,0x1a
  009b:0381  MUL DX
  009b:0383  LES BX,[BP + -0x8]
  009b:0386  POP SI
  009b:0387  MOV DX,word ptr ES:[BX + SI + 0x4]
  009b:038b  LES BX,[BP + -0x10]
  009b:038e  MOV DI,AX
  009b:0390  MOV AX,word ptr ES:[BX + DI + 0x2]
  009b:0394  CMP DX,AX
  009b:0396  JBE 0x009b:03a0
  009b:0398  ADD AX,word ptr ES:[BX + DI + 0x18]
  009b:039c  CMP AX,DX
  009b:039e  JBE 0x009b:0400
  009b:03a0  LES BX,[BP + 0x10]
  009b:03a3  PUSH ES
  009b:03a4  PUSH BX
  009b:03a5  MOV AX,0x17d
  009b:03a8  PUSH DS
  009b:03a9  PUSH AX
  009b:03aa  MOV AX,0x25
  009b:03ad  PUSH AX
  009b:03ae  MOV AX,0x1
  009b:03b1  PUSH AX
  009b:03b2  LEA AX,[BP + -0x21]
  009b:03b5  PUSH SS
  009b:03b6  PUSH AX
  009b:03b7  CALLF 0x00e8:08ca
  009b:03bc  MOV word ptr [BP + -0x1c],AX
  009b:03bf  LES BX,[BP + 0x10]
  009b:03c2  PUSH ES
  009b:03c3  PUSH BX
  009b:03c4  MOV AX,0x1da
  009b:03c7  PUSH DS
  009b:03c8  PUSH AX
  009b:03c9  MOV AX,0x3e
  009b:03cc  PUSH AX
  009b:03cd  CALLF 0x00e8:017f
  009b:03d2  MOV word ptr [BP + -0x1c],AX
  009b:03d5  MOV AX,0xfffd
  009b:03d8  CMP word ptr [BP + -0x1a],AX
  009b:03db  JLE 0x009b:03e0
  009b:03dd  MOV word ptr [BP + -0x1a],AX
  009b:03e0  LES BX,[BP + 0x8]
  009b:03e3  PUSH ES
  009b:03e4  PUSH BX
  009b:03e5  CALLF 0x009b:0002
  009b:03ea  MOV word ptr [BP + -0x1c],AX
  009b:03ed  CMP word ptr [BP + -0x1a],AX
  009b:03f0  JLE 0x009b:03f5
  009b:03f2  MOV word ptr [BP + -0x1a],AX
  009b:03f5  MOV AX,word ptr [BP + -0x1a]
  009b:03f8  CMP AX,-0x5
  009b:03fb  JG 0x009b:0400
  009b:03fd  JMP 0x009b:05aa
  009b:0400  MOV AX,word ptr [BP + -0x16]
  009b:0403  MOV CX,0x1a
  009b:0406  MUL CX
  009b:0408  LES BX,[BP + -0x10]
  009b:040b  MOV SI,AX
  009b:040d  MOV CX,word ptr ES:[BX + SI + 0x2]
  009b:0411  ADD CX,word ptr ES:[BX + SI + 0x18]
  009b:0415  MOV AX,word ptr [BP + -0x12]
  009b:0418  MOV DX,0x8
  009b:041b  MUL DX
  009b:041d  MOV SI,AX
  009b:041f  LES BX,[BP + -0x8]
  009b:0422  CMP CX,word ptr ES:[BX + SI + 0x6]
  009b:0426  JBE 0x009b:0485
  009b:0428  LES BX,[BP + 0x10]
  009b:042b  PUSH ES
  009b:042c  PUSH BX
  009b:042d  MOV AX,0x17d
  009b:0430  PUSH DS
  009b:0431  PUSH AX
  009b:0432  MOV AX,0x25
  009b:0435  PUSH AX
  009b:0436  MOV AX,0x1
  009b:0439  PUSH AX
  009b:043a  LEA AX,[BP + -0x21]
  009b:043d  PUSH SS
  009b:043e  PUSH AX
  009b:043f  CALLF 0x00e8:08ca
  009b:0444  MOV word ptr [BP + -0x1c],AX
  009b:0447  LES BX,[BP + 0x10]
  009b:044a  PUSH ES
  009b:044b  PUSH BX
  009b:044c  MOV AX,0x218
  009b:044f  PUSH DS
  009b:0450  PUSH AX
  009b:0451  MOV AX,0x3c
  009b:0454  PUSH AX
  009b:0455  CALLF 0x00e8:017f
  009b:045a  MOV word ptr [BP + -0x1c],AX
  009b:045d  MOV AX,0xfffd
  009b:0460  CMP word ptr [BP + -0x1a],AX
  009b:0463  JLE 0x009b:0468
  009b:0465  MOV word ptr [BP + -0x1a],AX
  009b:0468  LES BX,[BP + 0x8]
  009b:046b  PUSH ES
  009b:046c  PUSH BX
  009b:046d  CALLF 0x009b:0002
  009b:0472  MOV word ptr [BP + -0x1c],AX
  009b:0475  CMP word ptr [BP + -0x1a],AX
  009b:0478  JLE 0x009b:047d
  009b:047a  MOV word ptr [BP + -0x1a],AX
  009b:047d  MOV AX,word ptr [BP + -0x1a]
  009b:0480  CMP AX,-0x5
  009b:0483  JLE 0x009b:04de
  009b:0485  MOV AX,word ptr [BP + -0x16]
  009b:0488  MOV CX,0x1a
  009b:048b  MUL CX
  009b:048d  MOV SI,AX
  009b:048f  LES BX,[BP + -0x10]
  009b:0492  CMP byte ptr ES:[BX + SI + 0x4],0xf
  009b:0497  JBE 0x009b:04e3
  009b:0499  LES BX,[BP + 0x10]
  009b:049c  PUSH ES
  009b:049d  PUSH BX
  009b:049e  MOV AX,0x254
  009b:04a1  PUSH DS
  009b:04a2  PUSH AX
  009b:04a3  MOV AX,0x52
  009b:04a6  PUSH AX
  009b:04a7  MOV AX,0x1
  009b:04aa  PUSH AX
  009b:04ab  LEA AX,[BP + -0x21]
  009b:04ae  PUSH SS
  009b:04af  PUSH AX
  009b:04b0  CALLF 0x00e8:0922
  009b:04b5  MOV word ptr [BP + -0x1c],AX
  009b:04b8  MOV AX,0xfffe
  009b:04bb  CMP word ptr [BP + -0x1a],AX
  009b:04be  JLE 0x009b:04c3
  009b:04c0  MOV word ptr [BP + -0x1a],AX
  009b:04c3  LES BX,[BP + 0x8]
  009b:04c6  PUSH ES
  009b:04c7  PUSH BX
  009b:04c8  CALLF 0x009b:0002
  009b:04cd  MOV word ptr [BP + -0x1c],AX
  009b:04d0  CMP word ptr [BP + -0x1a],AX
  009b:04d3  JLE 0x009b:04d8
  009b:04d5  MOV word ptr [BP + -0x1a],AX
  009b:04d8  MOV AX,word ptr [BP + -0x1a]
  009b:04db  CMP AX,-0x5
  009b:04de  JG 0x009b:04e3
  009b:04e0  JMP 0x009b:05aa
  009b:04e3  INC word ptr [BP + -0x16]
  009b:04e6  JZ 0x009b:04eb
  009b:04e8  JMP 0x009b:02dc
  009b:04eb  MOV word ptr [BP + -0x12],0x0
  009b:04f0  LES BX,[BP + -0x4]
  009b:04f3  MOV AX,word ptr ES:[BX + 0x8]
  009b:04f7  CMP AX,word ptr [BP + -0x12]
  009b:04fa  JA 0x009b:04ff
  009b:04fc  JMP 0x009b:05a7
  009b:04ff  MOV AX,0x0
  009b:0502  MOV word ptr [BP + -0x14],AX
  009b:0505  MOV word ptr [BP + -0x16],AX
  009b:0508  LES BX,[BP + -0xc]
  009b:050b  MOV AX,word ptr ES:[BX + 0x8]
  009b:050f  DEC AX
  009b:0510  MOV CX,word ptr [BP + -0x16]
  009b:0513  CMP AX,CX
  009b:0515  JC 0x009b:0537
  009b:0517  MOV AX,CX
  009b:0519  MOV CX,0x1a
  009b:051c  MUL CX
  009b:051e  LES BX,[BP + -0x10]
  009b:0521  MOV SI,AX
  009b:0523  MOV DX,word ptr ES:[BX + SI]
  009b:0526  CMP DX,word ptr [BP + -0x12]
  009b:0529  JNZ 0x009b:0532
  009b:052b  MOV AX,word ptr ES:[BX + SI + 0x18]
  009b:052f  ADD word ptr [BP + -0x14],AX
  009b:0532  INC word ptr [BP + -0x16]
  009b:0535  JNZ 0x009b:0508
  009b:0537  MOV AX,word ptr [BP + -0x12]
  009b:053a  MOV CX,0x8
  009b:053d  MUL CX
  009b:053f  LES BX,[BP + -0x8]
  009b:0542  MOV SI,AX
  009b:0544  MOV AX,word ptr ES:[BX + SI + 0x6]
  009b:0548  CMP AX,word ptr [BP + -0x14]
  009b:054b  JZ 0x009b:05a1
  009b:054d  MOV byte ptr [BP + -0x21],0x2
  009b:0551  LEA AX,[BP + -0x12]
  009b:0554  MOV word ptr [BP + -0x20],AX
  009b:0557  MOV word ptr [BP + -0x1e],SS
  009b:055a  LES BX,[BP + 0x10]
  009b:055d  PUSH ES
  009b:055e  PUSH BX
  009b:055f  MOV AX,0x2a6
  009b:0562  PUSH DS
  009b:0563  PUSH AX
  009b:0564  MOV AX,0x4e
  009b:0567  PUSH AX
  009b:0568  MOV AX,0x1
  009b:056b  PUSH AX
  009b:056c  LEA AX,[BP + -0x21]
  009b:056f  PUSH SS
  009b:0570  PUSH AX
  009b:0571  CALLF 0x00e8:0922
  009b:0576  MOV word ptr [BP + -0x1c],AX
  009b:0579  MOV AX,0xfffe
  009b:057c  CMP word ptr [BP + -0x1a],AX
  009b:057f  JLE 0x009b:0584
  009b:0581  MOV word ptr [BP + -0x1a],AX
  009b:0584  LES BX,[BP + 0x8]
  009b:0587  PUSH ES
  009b:0588  PUSH BX
  009b:0589  CALLF 0x009b:0002
  009b:058e  MOV word ptr [BP + -0x1c],AX
  009b:0591  CMP word ptr [BP + -0x1a],AX
  009b:0594  JLE 0x009b:0599
  009b:0596  MOV word ptr [BP + -0x1a],AX
  009b:0599  MOV AX,word ptr [BP + -0x1a]
  009b:059c  CMP AX,-0x5
  009b:059f  JLE 0x009b:05aa
  009b:05a1  INC word ptr [BP + -0x12]
  009b:05a4  JMP 0x009b:04f0
  009b:05a7  MOV AX,word ptr [BP + -0x1a]
  009b:05aa  MOV SP,BP
  009b:05ac  POP BP
  009b:05ad  POP DS
  009b:05ae  RETF 0xc

DEVAL1_02_APR_84_05b1:
  009b:05b1  PUSH DS
  009b:05b2  MOV DS,word ptr CS:[0x0]
  009b:05b7  PUSH BP
  009b:05b8  MOV BP,SP
  009b:05ba  SUB SP,0x32
  009b:05bd  LES BX,[BP + 0x10]
  009b:05c0  LES AX,ES:[BX + 0x38]
  009b:05c4  MOV word ptr [BP + -0x4],AX
  009b:05c7  MOV word ptr [BP + -0x2],ES
  009b:05ca  LES BX,[BP + 0x10]
  009b:05cd  LEA BX,[BX + 0x74]
  009b:05d0  MOV word ptr [BP + -0x10],BX
  009b:05d3  MOV word ptr [BP + -0xe],ES
  009b:05d6  CMP word ptr ES:[BX + 0x8],0x0
  009b:05db  JZ 0x009b:0648
  009b:05dd  MOV word ptr [BP + -0x16],0x0
  009b:05e2  LES BX,[BP + -0x10]
  009b:05e5  MOV AX,word ptr ES:[BX + 0x8]
  009b:05e9  DEC AX
  009b:05ea  MOV CX,word ptr [BP + -0x16]
  009b:05ed  CMP AX,CX
  009b:05ef  JC 0x009b:0602
  009b:05f1  SHL CX,0x1
  009b:05f3  MOV SI,CX
  009b:05f5  LES BX,[BP + -0x4]
  009b:05f8  MOV word ptr ES:[BX + SI],0x0
  009b:05fd  INC word ptr [BP + -0x16]
  009b:0600  JNZ 0x009b:05e2
  009b:0602  MOV word ptr [BP + -0x16],0x0
  009b:0607  LES BX,[BP + -0x10]
  009b:060a  MOV AX,word ptr ES:[BX + 0x8]
  009b:060e  DEC AX
  009b:060f  MOV CX,word ptr [BP + -0x16]
  009b:0612  CMP AX,CX
  009b:0614  JC 0x009b:0648
  009b:0616  LES BX,[BP + 0x14]
  009b:0619  PUSH ES
  009b:061a  PUSH BX
  009b:061b  LES BX,[BP + 0x10]
  009b:061e  PUSH ES
  009b:061f  PUSH BX
  009b:0620  PUSH CX
  009b:0621  LES BX,[BP + 0xc]
  009b:0624  PUSH ES
  009b:0625  PUSH BX
  009b:0626  LES BX,[BP + 0x8]
  009b:0629  PUSH ES
  009b:062a  PUSH BX
  009b:062b  CALL 0x009b:0652
  009b:062e  MOV word ptr [BP + -0x18],AX
  009b:0631  MOV CX,0xffff
  009b:0634  CMP AX,CX
  009b:0636  JG 0x009b:0643
  009b:0638  MOV SI,word ptr [BP + -0x16]
  009b:063b  SHL SI,0x1
  009b:063d  LES BX,[BP + -0x4]
  009b:0640  MOV word ptr ES:[BX + SI],CX
  009b:0643  INC word ptr [BP + -0x16]
  009b:0646  JNZ 0x009b:0607
  009b:0648  MOV AX,0x2
  009b:064b  MOV SP,BP
  009b:064d  POP BP
  009b:064e  POP DS
  009b:064f  RETF 0x10

FUN_009b_0652:
  009b:0652  PUSH BP
  009b:0653  MOV BP,SP
  009b:0655  SUB SP,0x1e
  009b:0658  MOV AL,0x1
  009b:065a  MOV byte ptr [BP + -0x10],AL
  009b:065d  MOV byte ptr [BP + -0xd],AL
  009b:0660  MOV byte ptr [BP + -0x7],0x3
  009b:0664  MOV AX,word ptr [BP + 0xc]
  009b:0667  MOV word ptr [BP + -0x2],AX
  009b:066a  LEA AX,[BP + -0x10]
  009b:066d  PUSH SS
  009b:066e  PUSH AX
  009b:066f  LES BX,[BP + 0xe]
  009b:0672  PUSH ES
  009b:0673  PUSH BX
  009b:0674  CALLF 0x012c:0002
  009b:0679  MOV word ptr [BP + -0x14],BX
  009b:067c  MOV word ptr [BP + -0x12],ES
  009b:067f  MOV AX,0x0
  009b:0682  MOV DX,AX
  009b:0684  PUSH DX
  009b:0685  PUSH AX
  009b:0686  PUSH ES
  009b:0687  PUSH BX
  009b:0688  LEA AX,[BP + -0x1a]
  009b:068b  PUSH SS
  009b:068c  PUSH AX
  009b:068d  LEA AX,[BP + -0x1c]
  009b:0690  PUSH SS
  009b:0691  PUSH AX
  009b:0692  CALLF 0x00a1:040c
  009b:0697  MOV word ptr [BP + -0x16],AX
  009b:069a  CMP AX,-0x1
  009b:069d  JG 0x009b:06c2
  009b:069f  LES BX,[BP + 0x12]
  009b:06a2  PUSH ES
  009b:06a3  PUSH BX
  009b:06a4  LES BX,[BP + 0xe]
  009b:06a7  PUSH ES
  009b:06a8  PUSH BX
  009b:06a9  PUSH word ptr [BP + 0xc]
  009b:06ac  LES BX,[BP + 0x8]
  009b:06af  PUSH ES
  009b:06b0  PUSH BX
  009b:06b1  PUSH AX
  009b:06b2  LES BX,[BP + -0x1a]
  009b:06b5  PUSH ES
  009b:06b6  PUSH BX
  009b:06b7  PUSH word ptr [BP + -0x1c]
  009b:06ba  CALL 0x009b:0093
  009b:06bd  MOV word ptr [BP + -0x16],AX
  009b:06c0  JMP 0x009b:06c5
  009b:06c2  MOV AX,0x2
  009b:06c5  MOV SP,BP
  009b:06c7  POP BP
  009b:06c8  RET 0x12
