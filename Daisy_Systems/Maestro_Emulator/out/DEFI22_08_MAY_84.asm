
DEFI22_08_MAY_84_0002:
  014c:0002  PUSH DS
  014c:0003  MOV DS,word ptr CS:[0x0]
  014c:0008  PUSH BP
  014c:0009  MOV BP,SP
  014c:000b  SUB SP,0x2a
  014c:000f  LES BX,[BP + 0x22]
  014c:0012  LES AX,ES:[BX + 0x2]
  014c:0016  MOV word ptr [BP + -0x4],AX
  014c:0019  MOV word ptr [BP + -0x2],ES
  014c:001c  LES BX,[BP + 0x22]
  014c:001f  LES AX,ES:[BX + 0x9c]
  014c:0024  MOV word ptr [BP + -0x8],AX
  014c:0027  MOV word ptr [BP + -0x6],ES
  014c:002a  CMP byte ptr [BP + 0x1c],0x0
  014c:002e  JZ 0x014c:0033
  014c:0030  JMP 0x014c:0069
  014c:0033  LES BX,[BP + 0x22]
  014c:0036  PUSH ES
  014c:0037  PUSH BX
  014c:0038  LES BX,[BP + 0x14]
  014c:003b  LES BX,ES:[BX]
  014c:003e  PUSH ES
  014c:003f  PUSH BX
  014c:0040  LES BX,[BP + 0x10]
  014c:0043  PUSH ES
  014c:0044  PUSH BX
  014c:0045  PUSH word ptr [BP + 0xe]
  014c:0048  LES BX,[BP + 0x1e]
  014c:004b  PUSH word ptr ES:[BX]
  014c:004e  LES BX,[BP + 0x1e]
  014c:0051  PUSH word ptr ES:[BX + 0x2]
  014c:0055  CALLF 0x0172:0002
  014c:005a  PUSH ES
  014c:005b  LES SI,[BP + 0x14]
  014c:005e  MOV word ptr ES:[SI],BX
  014c:0061  POP DX
  014c:0062  MOV word ptr ES:[SI + 0x2],DX
  014c:0066  JMP 0x014c:013f
  014c:0069  CMP byte ptr [BP + 0x1c],0x1
  014c:006d  JZ 0x014c:0072
  014c:006f  JMP 0x014c:007f
  014c:0072  MOV AX,0xfdbd
  014c:0075  MOV SP,BP
  014c:0077  POP BP
  014c:0078  POP DS
  014c:0079  RETF 0x1e
  014c:007f  CMP byte ptr [BP + 0x1c],0x2
  014c:0083  JZ 0x014c:0088
  014c:0085  JMP 0x014c:0095
  014c:0088  MOV AX,0xfe61
  014c:008b  MOV SP,BP
  014c:008d  POP BP
  014c:008e  POP DS
  014c:008f  RETF 0x1e
  014c:0095  CMP byte ptr [BP + 0x1c],0x3
  014c:0099  JZ 0x014c:009e
  014c:009b  JMP 0x014c:00cf
  014c:009e  LES BX,[BP + 0x22]
  014c:00a1  PUSH ES
  014c:00a2  PUSH BX
  014c:00a3  LES BX,[BP + 0x14]
  014c:00a6  LES BX,ES:[BX]
  014c:00a9  PUSH ES
  014c:00aa  PUSH BX
  014c:00ab  LES BX,[BP + 0x10]
  014c:00ae  PUSH ES
  014c:00af  PUSH BX
  014c:00b0  LES BX,[BP + 0xa]
  014c:00b3  PUSH ES
  014c:00b4  PUSH BX
  014c:00b5  PUSH word ptr [BP + 0x8]
  014c:00b8  PUSH word ptr [BP + 0xe]
  014c:00bb  CALLF 0x0126:0002
  014c:00c0  PUSH ES
  014c:00c1  LES SI,[BP + 0x14]
  014c:00c4  MOV word ptr ES:[SI],BX
  014c:00c7  POP DX
  014c:00c8  MOV word ptr ES:[SI + 0x2],DX
  014c:00cc  JMP 0x014c:013f
  014c:00cf  CMP byte ptr [BP + 0x1c],0x4
  014c:00d3  JZ 0x014c:00d8
  014c:00d5  JMP 0x014c:00db
  014c:00d8  JMP 0x014c:013f
  014c:00db  CMP byte ptr [BP + 0x1c],0x5
  014c:00df  JZ 0x014c:00e4
  014c:00e1  JMP 0x014c:0135
  014c:00e4  PUSH word ptr [BP + 0x8]
  014c:00e7  LES BX,[BP + 0xa]
  014c:00ea  PUSH ES
  014c:00eb  PUSH BX
  014c:00ec  LEA AX,[BP + -0x12]
  014c:00ef  PUSH SS
  014c:00f0  PUSH AX
  014c:00f1  CALLF 0x01e6:0002
  014c:00f6  CMP AX,0xffff
  014c:00fa  JLE 0x014c:00ff
  014c:00fc  JMP 0x014c:0109
  014c:00ff  MOV AX,0xfef8
  014c:0102  MOV SP,BP
  014c:0104  POP BP
  014c:0105  POP DS
  014c:0106  RETF 0x1e
  014c:0109  LES BX,[BP + 0x22]
  014c:010c  PUSH ES
  014c:010d  PUSH BX
  014c:010e  LES BX,[BP + 0x14]
  014c:0111  LES BX,ES:[BX]
  014c:0114  PUSH ES
  014c:0115  PUSH BX
  014c:0116  LES BX,[BP + 0x10]
  014c:0119  PUSH ES
  014c:011a  PUSH BX
  014c:011b  PUSH word ptr [BP + -0x12]
  014c:011e  PUSH word ptr [BP + 0xe]
  014c:0121  CALLF 0x013c:0002
  014c:0126  PUSH ES
  014c:0127  LES SI,[BP + 0x14]
  014c:012a  MOV word ptr ES:[SI],BX
  014c:012d  POP DX
  014c:012e  MOV word ptr ES:[SI + 0x2],DX
  014c:0132  JMP 0x014c:013f
  014c:0135  MOV AX,0xfe6e
  014c:0138  MOV SP,BP
  014c:013a  POP BP
  014c:013b  POP DS
  014c:013c  RETF 0x1e
  014c:013f  LES BX,[BP + 0x14]
  014c:0142  MOV AX,word ptr ES:[BX + 0x2]
  014c:0146  OR AX,word ptr ES:[BX]
  014c:0149  JZ 0x014c:014e
  014c:014b  JMP 0x014c:01b9
  014c:014e  CMP byte ptr [BP + 0x1c],0x0
  014c:0152  JZ 0x014c:0157
  014c:0154  JMP 0x014c:0164
  014c:0157  MOV AX,0xfdd4
  014c:015a  MOV SP,BP
  014c:015c  POP BP
  014c:015d  POP DS
  014c:015e  RETF 0x1e
  014c:0164  CMP byte ptr [BP + 0x1c],0x2
  014c:0168  JZ 0x014c:016d
  014c:016a  JMP 0x014c:017a
  014c:016d  MOV AX,0xfef9
  014c:0170  MOV SP,BP
  014c:0172  POP BP
  014c:0173  POP DS
  014c:0174  RETF 0x1e
  014c:017a  CMP byte ptr [BP + 0x1c],0x3
  014c:017e  JZ 0x014c:0183
  014c:0180  JMP 0x014c:0190
  014c:0183  MOV AX,0xfdd2
  014c:0186  MOV SP,BP
  014c:0188  POP BP
  014c:0189  POP DS
  014c:018a  RETF 0x1e
  014c:0190  CMP byte ptr [BP + 0x1c],0x4
  014c:0194  JZ 0x014c:0199
  014c:0196  JMP 0x014c:01a6
  014c:0199  MOV AX,0xfef9
  014c:019c  MOV SP,BP
  014c:019e  POP BP
  014c:019f  POP DS
  014c:01a0  RETF 0x1e
  014c:01a6  CMP byte ptr [BP + 0x1c],0x5
  014c:01aa  JZ 0x014c:01af
  014c:01ac  JMP 0x014c:01b9
  014c:01af  MOV AX,0xfdd3
  014c:01b2  MOV SP,BP
  014c:01b4  POP BP
  014c:01b5  POP DS
  014c:01b6  RETF 0x1e
  014c:01b9  LES BX,[BP + 0x14]
  014c:01bc  LES AX,ES:[BX]
  014c:01bf  MOV word ptr [BP + -0xc],AX
  014c:01c2  MOV word ptr [BP + -0xa],ES
  014c:01c5  LES BX,[BP + 0x22]
  014c:01c8  PUSH ES
  014c:01c9  PUSH BX
  014c:01ca  LES BX,[BP + -0xc]
  014c:01cd  LEA AX,[BX + 0x8]
  014c:01d0  PUSH ES
  014c:01d1  PUSH AX
  014c:01d2  LEA AX,[BP + -0x28]
  014c:01d5  PUSH SS
  014c:01d6  PUSH AX
  014c:01d7  CALLF 0x0180:00d0
  014c:01dc  MOV word ptr [BP + -0x2a],AX
  014c:01df  CMP word ptr [BP + -0x2a],0xfda8
  014c:01e4  JZ 0x014c:01e9
  014c:01e6  JMP 0x014c:01fb
  014c:01e9  LES BX,[BP + 0x22]
  014c:01ec  PUSH ES
  014c:01ed  PUSH BX
  014c:01ee  PUSH word ptr [BP + -0x2a]
  014c:01f1  CALLF 0x0182:0002
  014c:01f6  MOV word ptr [BP + -0x2a],0x2
  014c:01fb  CMP word ptr [BP + -0x2a],0xffff
  014c:0200  JLE 0x014c:0205
  014c:0202  JMP 0x014c:020f
  014c:0205  MOV AX,word ptr [BP + -0x2a]
  014c:0208  MOV SP,BP
  014c:020a  POP BP
  014c:020b  POP DS
  014c:020c  RETF 0x1e
  014c:020f  LES BX,[BP + 0x22]
  014c:0212  PUSH ES
  014c:0213  PUSH BX
  014c:0214  LES BX,[BP + 0x14]
  014c:0217  LES BX,ES:[BX]
  014c:021a  PUSH ES
  014c:021b  PUSH BX
  014c:021c  CALLF 0x018a:0232
  014c:0221  MOV AX,word ptr [BP + 0x1a]
  014c:0224  OR AX,word ptr [BP + 0x18]
  014c:0227  JZ 0x014c:022c
  014c:0229  JMP 0x014c:0236
  014c:022c  MOV AX,0x2
  014c:022f  MOV SP,BP
  014c:0231  POP BP
  014c:0232  POP DS
  014c:0233  RETF 0x1e
  014c:0236  LES BX,[BP + 0x14]
  014c:0239  MOV AX,word ptr ES:[BX]
  014c:023c  LES BX,[BP + -0xc]
  014c:023f  ADD AX,word ptr ES:[BX + 0x1]
  014c:0243  LES BX,[BP + 0x14]
  014c:0246  MOV CX,word ptr ES:[BX + 0x2]
  014c:024a  MOV word ptr [BP + -0x10],AX
  014c:024d  MOV word ptr [BP + -0xe],CX
  014c:0250  LES BX,[BP + -0x10]
  014c:0253  MOV AX,word ptr ES:[BX + 0xe]
  014c:0257  LES BX,[BP + 0x18]
  014c:025a  MOV word ptr ES:[BX],AX
  014c:025d  MOV AX,0x2
  014c:0260  MOV SP,BP
  014c:0262  POP BP
  014c:0263  POP DS
  014c:0264  RETF 0x1e

DEFI22_08_MAY_84_0267:
  014c:0267  PUSH DS
  014c:0268  MOV DS,word ptr CS:[0x0]
  014c:026d  PUSH BP
  014c:026e  MOV BP,SP
  014c:0270  SUB SP,0x8
  014c:0274  MOV AX,0x0
  014c:0277  MOV DX,AX
  014c:0279  LES BX,[BP + 0xe]
  014c:027c  MOV word ptr ES:[BX],AX
  014c:027f  MOV word ptr ES:[BX + 0x2],DX
  014c:0283  MOV AX,0x0
  014c:0286  MOV DX,AX
  014c:0288  LES BX,[BP + 0xa]
  014c:028b  MOV word ptr ES:[BX],AX
  014c:028e  MOV word ptr ES:[BX + 0x2],DX
  014c:0292  LES BX,[BP + 0x1c]
  014c:0295  LES AX,ES:[BX + 0x24]
  014c:0299  MOV word ptr [BP + -0x4],AX
  014c:029c  MOV word ptr [BP + -0x2],ES
  014c:029f  MOV word ptr [BP + -0x8],0x2
  014c:02a4  LES BX,[BP + 0x1c]
  014c:02a7  PUSH ES
  014c:02a8  PUSH BX
  014c:02a9  LES BX,[BP + 0x18]
  014c:02ac  PUSH ES
  014c:02ad  PUSH BX
  014c:02ae  PUSH word ptr [BP + 0x16]
  014c:02b1  LES BX,[BP + 0x12]
  014c:02b4  PUSH ES
  014c:02b5  PUSH BX
  014c:02b6  LES BX,[BP + 0xe]
  014c:02b9  PUSH ES
  014c:02ba  PUSH BX
  014c:02bb  LES BX,[BP + 0xa]
  014c:02be  PUSH ES
  014c:02bf  PUSH BX
  014c:02c0  PUSH word ptr [BP + 0x8]
  014c:02c3  LES SI,[BP + -0x4]
  014c:02c6  MOV SI,word ptr ES:[SI + 0x6]
  014c:02ca  LES BX,[BP + -0x4]
  014c:02cd  LEA AX,[BX + SI + 0x8]
  014c:02d0  PUSH ES
  014c:02d1  PUSH AX
  014c:02d2  LES BX,[BP + -0x4]
  014c:02d5  PUSH word ptr ES:[BX + 0x2]
  014c:02d9  CALLF 0x014c:0002
  014c:02de  MOV word ptr [BP + -0x6],AX
  014c:02e1  CMP word ptr [BP + -0x6],0x2
  014c:02e6  JL 0x014c:02eb
  014c:02e8  JMP 0x014c:0334
  014c:02eb  CMP word ptr [BP + -0x6],0xfdb0
  014c:02f0  JZ 0x014c:02f5
  014c:02f2  JMP 0x014c:0317
  014c:02f5  MOV AX,word ptr [BP + -0x6]
  014c:02f8  MOV word ptr [BP + -0x8],AX
  014c:02fb  LES BX,[BP + 0xe]
  014c:02fe  MOV AX,word ptr ES:[BX + 0x2]
  014c:0302  OR AX,word ptr ES:[BX]
  014c:0305  JZ 0x014c:030a
  014c:0307  JMP 0x014c:0314
  014c:030a  MOV AX,word ptr [BP + -0x6]
  014c:030d  MOV SP,BP
  014c:030f  POP BP
  014c:0310  POP DS
  014c:0311  RETF 0x18
  014c:0314  JMP 0x014c:0331
  014c:0317  CMP word ptr [BP + -0x8],0x2
  014c:031c  JL 0x014c:0321
  014c:031e  JMP 0x014c:0327
  014c:0321  MOV AX,word ptr [BP + -0x8]
  014c:0324  MOV word ptr [BP + -0x6],AX
  014c:0327  MOV AX,word ptr [BP + -0x6]
  014c:032a  MOV SP,BP
  014c:032c  POP BP
  014c:032d  POP DS
  014c:032e  RETF 0x18
  014c:0331  JMP 0x014c:033e
  014c:0334  MOV AX,word ptr [BP + -0x6]
  014c:0337  MOV SP,BP
  014c:0339  POP BP
  014c:033a  POP DS
  014c:033b  RETF 0x18
  014c:033e  JMP 0x014c:02a4
