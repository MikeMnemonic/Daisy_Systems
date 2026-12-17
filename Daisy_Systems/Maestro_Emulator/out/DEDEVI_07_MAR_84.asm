
FUN_0023_0002:
  0023:0002  PUSH BP
  0023:0003  MOV BP,SP
  0023:0005  SUB SP,0xa
  0023:0008  LES BX,[BP + 0x4]
  0023:000b  LES AX,ES:[BX + 0x16]
  0023:000f  MOV word ptr [BP + -0x4],AX
  0023:0012  MOV word ptr [BP + -0x2],ES
  0023:0015  MOV byte ptr [BP + -0x8],0x0
  0023:0019  LES BX,[BP + 0x4]
  0023:001c  PUSH ES
  0023:001d  PUSH BX
  0023:001e  MOV AX,0x0
  0023:0021  PUSH DS
  0023:0022  PUSH AX
  0023:0023  MOV AL,0x42
  0023:0025  PUSH AX
  0023:0026  LEA AX,[BP + -0x8]
  0023:0029  PUSH SS
  0023:002a  PUSH AX
  0023:002b  CALLF 0x0019:0239
  0023:0030  MOV word ptr [BP + -0x6],AX
  0023:0033  CMP AX,0x2
  0023:0036  JL 0x0023:009f
  0023:0038  CMP byte ptr [BP + -0x8],0xff
  0023:003c  JNZ 0x0023:009f
  0023:003e  LES BX,[BP + 0x4]
  0023:0041  PUSH ES
  0023:0042  PUSH BX
  0023:0043  MOV AX,0xf
  0023:0046  PUSH DS
  0023:0047  PUSH AX
  0023:0048  MOV AL,0x42
  0023:004a  PUSH AX
  0023:004b  LEA AX,[BP + -0x7]
  0023:004e  PUSH SS
  0023:004f  PUSH AX
  0023:0050  CALLF 0x0019:0239
  0023:0055  MOV word ptr [BP + -0x6],AX
  0023:0058  CMP AX,0x2
  0023:005b  JL 0x0023:0078
  0023:005d  MOV AL,byte ptr [BP + -0x7]
  0023:0060  MOV CL,0x3
  0023:0062  PUSH AX
  0023:0063  MUL CL
  0023:0065  MOV SI,AX
  0023:0067  POP AX
  0023:0068  LES BX,[BP + -0x4]
  0023:006b  MOV byte ptr ES:[BX + SI],AL
  0023:006e  MOV byte ptr ES:[BX + SI + 0x1],0x81
  0023:0073  MOV byte ptr ES:[BX + SI + 0x2],0x1
  0023:0078  LES BX,[BP + -0x4]
  0023:007b  MOV byte ptr ES:[BX + 0x18f],0x95
  0023:0081  MOV AL,0x81
  0023:0083  MOV byte ptr ES:[BX + 0x190],AL
  0023:0088  MOV CL,0x1
  0023:008a  MOV byte ptr ES:[BX + 0x191],CL
  0023:008f  MOV byte ptr ES:[BX + 0x1b9],0x93
  0023:0095  MOV byte ptr ES:[BX + 0x1ba],AL
  0023:009a  MOV byte ptr ES:[BX + 0x1bb],CL
  0023:009f  LES BX,[BP + -0x4]
  0023:00a2  PUSH ES
  0023:00a3  PUSH BX
  0023:00a4  MOV AL,0x1
  0023:00a6  PUSH AX
  0023:00a7  CALLF 0x01f9:0024
  0023:00ac  MOV byte ptr [BP + -0x9],0x30
  0023:00b0  MOV AL,byte ptr [BP + -0x9]
  0023:00b3  CMP AL,0x39
  0023:00b5  JA 0x0023:00ca
  0023:00b7  MOV CL,0x3
  0023:00b9  MUL CL
  0023:00bb  MOV SI,AX
  0023:00bd  LES BX,[BP + -0x4]
  0023:00c0  MOV byte ptr ES:[BX + SI + 0x1],0x2
  0023:00c5  INC byte ptr [BP + -0x9]
  0023:00c8  JNZ 0x0023:00b0
  0023:00ca  MOV AL,0x5
  0023:00cc  LES BX,[BP + -0x4]
  0023:00cf  MOV byte ptr ES:[BX + 0x82],AL
  0023:00d4  MOV byte ptr ES:[BX + 0x88],AL
  0023:00d9  MOV AL,0x3
  0023:00db  MOV byte ptr ES:[BX + 0x8e],AL
  0023:00e0  MOV byte ptr ES:[BX + 0x11b],AL
  0023:00e5  MOV byte ptr ES:[BX + 0xaf],AL
  0023:00ea  MOV byte ptr ES:[BX + 0x112],AL
  0023:00ef  MOV byte ptr ES:[BX + 0x64],AL
  0023:00f3  MOV byte ptr ES:[BX + 0x85],0x6
  0023:00f9  MOV byte ptr ES:[BX + 0x76],0x7
  0023:00fe  MOV byte ptr ES:[BX + 0x79],0x8
  0023:0103  MOV byte ptr ES:[BX + 0x7c],0x9
  0023:0108  MOV byte ptr ES:[BX + 0x1ce],0x9a
  0023:010e  MOV byte ptr ES:[BX + 0x276],0xd2
  0023:0114  MOV byte ptr ES:[BX + 0x1d7],0x9d
  0023:011a  MOV byte ptr ES:[BX + 0x1dd],0x9f
  0023:0120  MOV byte ptr ES:[BX + 0x1d1],0x9b
  0023:0126  MOV byte ptr ES:[BX + 0x1b3],0x91
  0023:012c  MOV byte ptr ES:[BX + 0x28b],0xd9
  0023:0132  MOV byte ptr ES:[BX + 0x1c2],0x96
  0023:0138  MOV byte ptr ES:[BX + 0x1c5],0x97
  0023:013e  MOV byte ptr ES:[BX + 0x1bf],0x95
  0023:0144  MOV byte ptr ES:[BX + 0x1bc],0x94
  0023:014a  MOV byte ptr ES:[BX + 0x51],0x1b
  0023:014f  MOV byte ptr ES:[BX + 0x1d4],0x9c
  0023:0155  MOV byte ptr ES:[BX + 0x216],0xb2
  0023:015b  MOV byte ptr ES:[BX + 0x279],0xd3
  0023:0161  MOV byte ptr ES:[BX + 0x219],0xb3
  0023:0167  MOV byte ptr ES:[BX + 0x27],0xd
  0023:016c  MOV byte ptr ES:[BX + 0xf],0xa
  0023:0171  MOV AL,0x81
  0023:0173  MOV byte ptr ES:[BX + 0x1c3],AL
  0023:0178  MOV byte ptr ES:[BX + 0x1c6],AL
  0023:017d  MOV byte ptr ES:[BX + 0x1c0],AL
  0023:0182  MOV byte ptr ES:[BX + 0x1bd],AL
  0023:0187  MOV byte ptr ES:[BX + 0x52],AL
  0023:018b  MOV byte ptr ES:[BX + 0x1d5],AL
  0023:0190  MOV byte ptr ES:[BX + 0x28],AL
  0023:0194  MOV byte ptr ES:[BX + 0x217],AL
  0023:0199  MOV byte ptr ES:[BX + 0x27a],AL
  0023:019e  MOV byte ptr ES:[BX + 0x21a],AL
  0023:01a3  MOV byte ptr ES:[BX + 0x10],AL
  0023:01a7  MOV byte ptr ES:[BX + 0x1cf],AL
  0023:01ac  MOV byte ptr ES:[BX + 0x277],AL
  0023:01b1  MOV byte ptr ES:[BX + 0x1d8],AL
  0023:01b6  MOV byte ptr ES:[BX + 0x1de],AL
  0023:01bb  MOV byte ptr ES:[BX + 0x1d2],AL
  0023:01c0  MOV byte ptr ES:[BX + 0x1b4],AL
  0023:01c5  MOV byte ptr ES:[BX + 0x28c],AL
  0023:01ca  MOV AL,0x80
  0023:01cc  MOV byte ptr ES:[BX + 0x256],AL
  0023:01d1  MOV byte ptr ES:[BX + 0x26e],AL
  0023:01d6  MOV AL,0x1
  0023:01d8  MOV byte ptr ES:[BX + 0x1c4],AL
  0023:01dd  MOV byte ptr ES:[BX + 0x1c7],AL
  0023:01e2  MOV byte ptr ES:[BX + 0x1c1],AL
  0023:01e7  MOV byte ptr ES:[BX + 0x1be],AL
  0023:01ec  MOV byte ptr ES:[BX + 0x53],AL
  0023:01f0  MOV byte ptr ES:[BX + 0x1d6],AL
  0023:01f5  MOV byte ptr ES:[BX + 0x29],AL
  0023:01f9  MOV byte ptr ES:[BX + 0x218],AL
  0023:01fe  MOV byte ptr ES:[BX + 0x27b],AL
  0023:0203  MOV byte ptr ES:[BX + 0x21b],AL
  0023:0208  MOV byte ptr ES:[BX + 0x11],AL
  0023:020c  MOV byte ptr ES:[BX + 0x1d0],AL
  0023:0211  MOV byte ptr ES:[BX + 0x278],AL
  0023:0216  MOV byte ptr ES:[BX + 0x1d9],AL
  0023:021b  MOV byte ptr ES:[BX + 0x1df],AL
  0023:0220  MOV byte ptr ES:[BX + 0x1d3],AL
  0023:0225  MOV byte ptr ES:[BX + 0x1b5],AL
  0023:022a  MOV byte ptr ES:[BX + 0x28d],AL
  0023:022f  MOV SP,BP
  0023:0231  POP BP
  0023:0232  RET 0x4

DEDEVI_07_MAR_84_0235:
  0023:0235  PUSH DS
  0023:0236  MOV DS,word ptr CS:[0x0]
  0023:023b  PUSH BP
  0023:023c  MOV BP,SP
  0023:023e  SUB SP,0xe
  0023:0241  MOV AX,0x1e
  0023:0244  PUSH DS
  0023:0245  PUSH AX
  0023:0246  LEA AX,[BP + -0x2]
  0023:0249  PUSH SS
  0023:024a  PUSH AX
  0023:024b  CALLF 0x0019:0002
  0023:0250  MOV word ptr [BP + -0xe],AX
  0023:0253  CMP AX,-0x1
  0023:0256  JLE 0x0023:02a9
  0023:0258  LES BX,[BP + 0x8]
  0023:025b  LES AX,ES:[BX + 0x2]
  0023:025f  MOV word ptr [BP + -0x6],AX
  0023:0262  MOV word ptr [BP + -0x4],ES
  0023:0265  LES BX,[BP + 0x8]
  0023:0268  LES AX,ES:[BX + 0x16]
  0023:026c  MOV word ptr [BP + -0xa],AX
  0023:026f  MOV word ptr [BP + -0x8],ES
  0023:0272  MOV AX,word ptr [BP + -0x2]
  0023:0275  MOV CX,0x3
  0023:0278  MUL CX
  0023:027a  MOV word ptr [BP + -0xc],AX
  0023:027d  LES BX,[BP + -0xa]
  0023:0280  PUSH ES
  0023:0281  PUSH BX
  0023:0282  PUSH AX
  0023:0283  CALLF 0x01f4:0090
  0023:0288  LES BX,[BP + 0x8]
  0023:028b  PUSH ES
  0023:028c  PUSH BX
  0023:028d  CALL 0x0023:0002
  0023:0290  LES BX,[BP + -0x6]
  0023:0293  LES BX,ES:[BX + 0x66]
  0023:0297  PUSH ES
  0023:0298  PUSH BX
  0023:0299  LES BX,[BP + -0xa]
  0023:029c  PUSH ES
  0023:029d  PUSH BX
  0023:029e  PUSH word ptr [BP + -0xc]
  0023:02a1  CALLF 0x01f4:0087
  0023:02a6  MOV AX,0x2
  0023:02a9  MOV SP,BP
  0023:02ab  POP BP
  0023:02ac  POP DS
  0023:02ad  RETF 0x4

DEDEVI_07_MAR_84_02b0:
  0023:02b0  PUSH DS
  0023:02b1  MOV DS,word ptr CS:[0x0]
  0023:02b6  PUSH BP
  0023:02b7  MOV BP,SP
  0023:02b9  SUB SP,0x24
  0023:02bc  LES BX,[BP + 0xc]
  0023:02bf  LES AX,ES:[BX + 0x2]
  0023:02c3  MOV word ptr [BP + -0x4],AX
  0023:02c6  MOV word ptr [BP + -0x2],ES
  0023:02c9  LES BX,[BP + 0xc]
  0023:02cc  LES BX,ES:[BX + 0x1a]
  0023:02d0  MOV word ptr [BP + -0x8],BX
  0023:02d3  MOV word ptr [BP + -0x6],ES
  0023:02d6  LES BX,ES:[BX]
  0023:02d9  PUSH ES
  0023:02da  PUSH BX
  0023:02db  LES BX,[BP + 0x8]
  0023:02de  LES BX,ES:[BX]
  0023:02e1  PUSH ES
  0023:02e2  PUSH BX
  0023:02e3  LEA AX,[BP + -0x18]
  0023:02e6  PUSH SS
  0023:02e7  PUSH AX
  0023:02e8  CALLF 0x01f3:00f3
  0023:02ed  MOV word ptr [BP + -0x22],AX
  0023:02f0  CMP AX,-0x1
  0023:02f3  JG 0x0023:02f8
  0023:02f5  JMP 0x0023:03a3
  0023:02f8  MOV AX,word ptr [BP + -0xc]
  0023:02fb  MOV DX,word ptr [BP + -0xa]
  0023:02fe  MOV word ptr [BP + -0x1c],AX
  0023:0301  MOV word ptr [BP + -0x1a],DX
  0023:0304  CMP word ptr [BP + -0x1a],0x0
  0023:0308  JNZ 0x0023:032c
  0023:030a  LES BX,[BP + -0x4]
  0023:030d  LEA AX,[BX + 0x8a]
  0023:0311  PUSH ES
  0023:0312  PUSH AX
  0023:0313  MOV AX,word ptr [BP + -0x1c]
  0023:0316  MOV DX,0x0
  0023:0319  PUSH DX
  0023:031a  PUSH AX
  0023:031b  MOV AX,0x0
  0023:031e  PUSH AX
  0023:031f  CALLF 0x01fa:0087
  0023:0324  MOV word ptr [BP + -0x22],AX
  0023:0327  CMP AX,-0x1
  0023:032a  JG 0x0023:0331
  0023:032c  MOV AX,0xfe87
  0023:032f  JMP 0x0023:03a6
  0023:0331  LES BX,[BP + -0x8]
  0023:0334  LES BX,ES:[BX]
  0023:0337  PUSH ES
  0023:0338  PUSH BX
  0023:0339  LES BX,[BP + 0x8]
  0023:033c  LES BX,ES:[BX]
  0023:033f  PUSH ES
  0023:0340  PUSH BX
  0023:0341  MOV AX,0x0
  0023:0344  PUSH AX
  0023:0345  LES BX,[BP + -0x8]
  0023:0348  LEA AX,[BX + 0x4]
  0023:034b  PUSH ES
  0023:034c  PUSH AX
  0023:034d  CALLF 0x01f3:00bd
  0023:0352  MOV word ptr [BP + -0x22],AX
  0023:0355  CMP AX,-0x1
  0023:0358  JG 0x0023:035f
  0023:035a  MOV AX,0xfe7c
  0023:035d  JMP 0x0023:032f
  0023:035f  MOV AX,0x0
  0023:0362  MOV DX,AX
  0023:0364  MOV word ptr [BP + -0x20],AX
  0023:0367  MOV word ptr [BP + -0x1e],DX
  0023:036a  LES BX,[BP + -0x8]
  0023:036d  LES BX,ES:[BX]
  0023:0370  PUSH ES
  0023:0371  PUSH BX
  0023:0372  LES BX,[BP + -0x8]
  0023:0375  PUSH word ptr ES:[BX + 0x6]
  0023:0379  PUSH word ptr ES:[BX + 0x4]
  0023:037d  LEA AX,[BP + -0x20]
  0023:0380  PUSH SS
  0023:0381  PUSH AX
  0023:0382  LES BX,[BP + -0x4]
  0023:0385  LES BX,ES:[BX + 0x8a]
  0023:038a  PUSH ES
  0023:038b  PUSH BX
  0023:038c  LEA AX,[BP + -0x1c]
  0023:038f  PUSH SS
  0023:0390  PUSH AX
  0023:0391  LEA AX,[BP + -0x23]
  0023:0394  PUSH SS
  0023:0395  PUSH AX
  0023:0396  CALLF 0x01f3:003f
  0023:039b  MOV word ptr [BP + -0x22],AX
  0023:039e  CMP AX,-0x1
  0023:03a1  JG 0x0023:03a8
  0023:03a3  MOV AX,0xfee6
  0023:03a6  JMP 0x0023:03f9
  0023:03a8  LES BX,[BP + -0x8]
  0023:03ab  LES BX,ES:[BX]
  0023:03ae  PUSH ES
  0023:03af  PUSH BX
  0023:03b0  LES BX,[BP + -0x8]
  0023:03b3  PUSH word ptr ES:[BX + 0x6]
  0023:03b7  PUSH word ptr ES:[BX + 0x4]
  0023:03bb  CALLF 0x01f3:002d
  0023:03c0  MOV word ptr [BP + -0x22],AX
  0023:03c3  CMP AX,-0x1
  0023:03c6  JG 0x0023:03cd
  0023:03c8  MOV AX,0xfee3
  0023:03cb  JMP 0x0023:03f9
  0023:03cd  LES BX,[BP + -0x8]
  0023:03d0  MOV AX,0x0
  0023:03d3  MOV word ptr ES:[BX + 0x4],AX
  0023:03d7  MOV word ptr ES:[BX + 0x6],AX
  0023:03db  LES BX,[BP + -0x4]
  0023:03de  LES BX,ES:[BX + 0x66]
  0023:03e2  PUSH ES
  0023:03e3  PUSH BX
  0023:03e4  LES BX,[BP + -0x4]
  0023:03e7  LES BX,ES:[BX + 0x8a]
  0023:03ec  PUSH ES
  0023:03ed  PUSH BX
  0023:03ee  PUSH word ptr [BP + -0x1c]
  0023:03f1  CALLF 0x01f4:007e
  0023:03f6  MOV AX,0x2
  0023:03f9  MOV SP,BP
  0023:03fb  POP BP
  0023:03fc  POP DS
  0023:03fd  RETF 0x8
