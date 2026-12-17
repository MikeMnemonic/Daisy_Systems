
FUN_008f_0002:
  008f:0002  PUSH BP
  008f:0003  MOV BP,SP
  008f:0005  LES BX,[BP + 0x4]
  008f:0008  LES BX,ES:[BX + 0x2]
  008f:000c  MOV word ptr [0x0],BX
  008f:0010  MOV word ptr [0x2],ES
  008f:0014  CMP word ptr ES:[BX + 0x4a],0x0
  008f:0019  JZ 0x008f:007f
  008f:001b  MOV AX,0x8
  008f:001e  MOV [0x4],AX
  008f:0021  MOV word ptr [0x6],DS
  008f:0025  MOV AX,0x4
  008f:0028  PUSH DS
  008f:0029  PUSH AX
  008f:002a  MOV AX,0x0
  008f:002d  PUSH AX
  008f:002e  MOV AX,0x20
  008f:0031  PUSH AX
  008f:0032  MOV AX,0x1
  008f:0035  PUSH AX
  008f:0036  LES BX,[0x0]
  008f:003a  PUSH word ptr ES:[BX + 0x4a]
  008f:003e  CALLF 0x01fa:0009
  008f:0043  MOV [0x24],AX
  008f:0046  CMP AX,-0x1
  008f:0049  JLE 0x008f:0082
  008f:004b  LES BX,[0x0]
  008f:004f  MOV AL,byte ptr ES:[BX + 0x58]
  008f:0053  MOV [0x22],AL
  008f:0056  MOV AL,byte ptr ES:[BX + 0x59]
  008f:005a  MOV [0x23],AL
  008f:005d  PUSH word ptr ES:[BX + 0x52]
  008f:0061  MOV AX,0x8
  008f:0064  PUSH DS
  008f:0065  PUSH AX
  008f:0066  CALLF 0x01fa:0012
  008f:006b  MOV [0x24],AX
  008f:006e  CMP AX,-0x1
  008f:0071  JLE 0x008f:007a
  008f:0073  CMP word ptr [0x20],-0x1
  008f:0078  JG 0x008f:007f
  008f:007a  MOV AX,0xfe69
  008f:007d  JMP 0x008f:0082
  008f:007f  MOV AX,0x2
  008f:0082  POP BP
  008f:0083  RET 0x4

FUN_008f_0086:
  008f:0086  PUSH BP
  008f:0087  MOV BP,SP
  008f:0089  LES BX,[BP + 0x4]
  008f:008c  LES BX,ES:[BX + 0x2]
  008f:0090  MOV word ptr [0x26],BX
  008f:0094  MOV word ptr [0x28],ES
  008f:0098  PUSH word ptr ES:[BX + 0x50]
  008f:009c  CALLF 0x01fa:007e
  008f:00a1  MOV [0x2a],AX
  008f:00a4  CMP AX,-0x1
  008f:00a7  JLE 0x008f:00df
  008f:00a9  LES BX,[0x26]
  008f:00ad  MOV word ptr ES:[BX + 0x50],0x0
  008f:00b3  PUSH word ptr ES:[BX + 0x4e]
  008f:00b7  CALLF 0x01fa:007e
  008f:00bc  MOV [0x2a],AX
  008f:00bf  CMP AX,-0x1
  008f:00c2  JLE 0x008f:00df
  008f:00c4  LES BX,[0x26]
  008f:00c8  MOV word ptr ES:[BX + 0x4e],0x0
  008f:00ce  PUSH word ptr ES:[BX + 0x4a]
  008f:00d2  CALLF 0x01fa:007e
  008f:00d7  MOV [0x2a],AX
  008f:00da  CMP AX,-0x1
  008f:00dd  JG 0x008f:00e4
  008f:00df  MOV AX,0xfe74
  008f:00e2  JMP 0x008f:00f1
  008f:00e4  LES BX,[0x26]
  008f:00e8  MOV word ptr ES:[BX + 0x4a],0x0
  008f:00ee  MOV AX,0x2
  008f:00f1  POP BP
  008f:00f2  RET 0x4

FUN_008f_00f5:
  008f:00f5  PUSH BP
  008f:00f6  MOV BP,SP
  008f:00f8  LES BX,[BP + 0x4]
  008f:00fb  LES AX,ES:[BX + 0x1a]
  008f:00ff  MOV [0x2c],AX
  008f:0102  MOV word ptr [0x2e],ES
  008f:0106  LES BX,[BP + 0x4]
  008f:0109  LES AX,ES:[BX + 0x2]
  008f:010d  MOV [0x30],AX
  008f:0110  MOV word ptr [0x32],ES
  008f:0114  MOV AX,[0x2e]
  008f:0117  OR AX,word ptr [0x2c]
  008f:011b  JZ 0x008f:013b
  008f:011d  MOV AX,[0x32]
  008f:0120  OR AX,word ptr [0x30]
  008f:0124  JZ 0x008f:013b
  008f:0126  LES BX,[BP + 0x4]
  008f:0129  PUSH ES
  008f:012a  PUSH BX
  008f:012b  CALLF 0x0093:0117
  008f:0130  LES BX,[0x2c]
  008f:0134  LES AX,ES:[BX]
  008f:0137  MOV DI,ES
  008f:0139  OR DI,AX
  008f:013b  JNZ 0x008f:0140
  008f:013d  JMP 0x008f:02b4
  008f:0140  LES BX,[0x2c]
  008f:0144  MOV AX,word ptr ES:[BX + 0x4]
  008f:0148  MOV DX,word ptr ES:[BX + 0x6]
  008f:014c  OR DX,AX
  008f:014e  JZ 0x008f:018b
  008f:0150  LES BX,ES:[BX]
  008f:0153  PUSH ES
  008f:0154  PUSH BX
  008f:0155  LES BX,[0x2c]
  008f:0159  PUSH word ptr ES:[BX + 0x6]
  008f:015d  PUSH word ptr ES:[BX + 0x4]
  008f:0161  CALLF 0x01f3:002d
  008f:0166  MOV [0x36],AX
  008f:0169  CMP AX,-0x1
  008f:016c  JG 0x008f:017c
  008f:016e  LES BX,[BP + 0x4]
  008f:0171  PUSH ES
  008f:0172  PUSH BX
  008f:0173  MOV AX,0xfe28
  008f:0176  PUSH AX
  008f:0177  CALLF 0x0182:0002
  008f:017c  LES BX,[0x2c]
  008f:0180  MOV AX,0x0
  008f:0183  MOV word ptr ES:[BX + 0x4],AX
  008f:0187  MOV word ptr ES:[BX + 0x6],AX
  008f:018b  LES BX,[0x30]
  008f:018f  MOV AX,word ptr ES:[BX + 0x9a]
  008f:0194  MOV DX,word ptr ES:[BX + 0x9c]
  008f:0199  OR DX,AX
  008f:019b  JNZ 0x008f:01a0
  008f:019d  JMP 0x008f:022b
  008f:01a0  MOV word ptr [0x34],0x1
  008f:01a6  LES SI,[0x2c]
  008f:01aa  LES BX,ES:[SI]
  008f:01ad  PUSH ES
  008f:01ae  PUSH BX
  008f:01af  LES BX,[0x30]
  008f:01b3  PUSH word ptr ES:[BX + 0x9c]
  008f:01b8  PUSH word ptr ES:[BX + 0x9a]
  008f:01bd  LEA AX,[BX + 0x9e]
  008f:01c1  PUSH ES
  008f:01c2  PUSH AX
  008f:01c3  MOV AX,0x60
  008f:01c6  PUSH DS
  008f:01c7  PUSH AX
  008f:01c8  MOV AX,0x34
  008f:01cb  PUSH DS
  008f:01cc  PUSH AX
  008f:01cd  CALLF 0x01f3:0048
  008f:01d2  MOV [0x36],AX
  008f:01d5  CMP AX,-0x1
  008f:01d8  JG 0x008f:01e8
  008f:01da  LES BX,[BP + 0x4]
  008f:01dd  PUSH ES
  008f:01de  PUSH BX
  008f:01df  MOV AX,0xfe20
  008f:01e2  PUSH AX
  008f:01e3  CALLF 0x0182:0002
  008f:01e8  LES BX,[0x2c]
  008f:01ec  LES BX,ES:[BX]
  008f:01ef  PUSH ES
  008f:01f0  PUSH BX
  008f:01f1  LES BX,[0x30]
  008f:01f5  PUSH word ptr ES:[BX + 0x9c]
  008f:01fa  PUSH word ptr ES:[BX + 0x9a]
  008f:01ff  CALLF 0x01f3:002d
  008f:0204  MOV [0x36],AX
  008f:0207  CMP AX,-0x1
  008f:020a  JG 0x008f:021a
  008f:020c  LES BX,[BP + 0x4]
  008f:020f  PUSH ES
  008f:0210  PUSH BX
  008f:0211  MOV AX,0xfe1f
  008f:0214  PUSH AX
  008f:0215  CALLF 0x0182:0002
  008f:021a  LES BX,[0x30]
  008f:021e  MOV AX,0x0
  008f:0221  MOV word ptr ES:[BX + 0x9a],AX
  008f:0226  MOV word ptr ES:[BX + 0x9c],AX
  008f:022b  LES BX,[0x30]
  008f:022f  MOV AX,word ptr ES:[BX + 0x8e]
  008f:0234  MOV DX,word ptr ES:[BX + 0x90]
  008f:0239  OR DX,AX
  008f:023b  JZ 0x008f:0280
  008f:023d  LES SI,[0x2c]
  008f:0241  LES BX,ES:[SI]
  008f:0244  PUSH ES
  008f:0245  PUSH BX
  008f:0246  LES BX,[0x30]
  008f:024a  PUSH word ptr ES:[BX + 0x90]
  008f:024f  PUSH word ptr ES:[BX + 0x8e]
  008f:0254  CALLF 0x01f3:002d
  008f:0259  MOV [0x36],AX
  008f:025c  CMP AX,-0x1
  008f:025f  JG 0x008f:026f
  008f:0261  LES BX,[BP + 0x4]
  008f:0264  PUSH ES
  008f:0265  PUSH BX
  008f:0266  MOV AX,0xfe2f
  008f:0269  PUSH AX
  008f:026a  CALLF 0x0182:0002
  008f:026f  LES BX,[0x30]
  008f:0273  MOV AX,0x0
  008f:0276  MOV word ptr ES:[BX + 0x8e],AX
  008f:027b  MOV word ptr ES:[BX + 0x90],AX
  008f:0280  LES BX,[0x2c]
  008f:0284  LES BX,ES:[BX]
  008f:0287  PUSH ES
  008f:0288  PUSH BX
  008f:0289  CALLF 0x01f3:0009
  008f:028e  MOV [0x36],AX
  008f:0291  CMP AX,-0x1
  008f:0294  JG 0x008f:02a4
  008f:0296  LES BX,[BP + 0x4]
  008f:0299  PUSH ES
  008f:029a  PUSH BX
  008f:029b  MOV AX,0xfec3
  008f:029e  PUSH AX
  008f:029f  CALLF 0x0182:0002
  008f:02a4  MOV AX,0x0
  008f:02a7  MOV DX,AX
  008f:02a9  LES BX,[0x2c]
  008f:02ad  MOV word ptr ES:[BX],AX
  008f:02b0  MOV word ptr ES:[BX + 0x2],DX
  008f:02b4  MOV AX,0x2
  008f:02b7  POP BP
  008f:02b8  RET 0x4

FUN_008f_02bb:
  008f:02bb  PUSH BP
  008f:02bc  MOV BP,SP
  008f:02be  MOV word ptr [0x44],0x2
  008f:02c4  LES BX,[BP + 0x4]
  008f:02c7  LES AX,ES:[BX + 0x1a]
  008f:02cb  MOV [0x38],AX
  008f:02ce  MOV word ptr [0x3a],ES
  008f:02d2  MOV DI,ES
  008f:02d4  OR DI,AX
  008f:02d6  JZ 0x008f:02e2
  008f:02d8  PUSH ES
  008f:02d9  PUSH AX
  008f:02da  CALLF 0x01fa:0090
  008f:02df  MOV [0x44],AX
  008f:02e2  MOV AX,0x0
  008f:02e5  MOV DX,AX
  008f:02e7  LES BX,[BP + 0x4]
  008f:02ea  MOV word ptr ES:[BX + 0x1a],AX
  008f:02ee  MOV word ptr ES:[BX + 0x1c],DX
  008f:02f2  CMP word ptr [0x44],-0x1
  008f:02f7  JLE 0x008f:0356
  008f:02f9  LES BX,[BP + 0x4]
  008f:02fc  LES AX,ES:[BX + 0x114]
  008f:0301  MOV DI,ES
  008f:0303  OR DI,AX
  008f:0305  JZ 0x008f:0311
  008f:0307  PUSH ES
  008f:0308  PUSH AX
  008f:0309  CALLF 0x01fa:0090
  008f:030e  MOV [0x44],AX
  008f:0311  MOV AX,0x0
  008f:0314  MOV DX,AX
  008f:0316  LES BX,[BP + 0x4]
  008f:0319  MOV word ptr ES:[BX + 0x114],AX
  008f:031e  MOV word ptr ES:[BX + 0x116],DX
  008f:0323  CMP word ptr [0x44],-0x1
  008f:0328  JLE 0x008f:0384
  008f:032a  LES BX,[BP + 0x4]
  008f:032d  LES AX,ES:[BX + 0x24]
  008f:0331  MOV DI,ES
  008f:0333  OR DI,AX
  008f:0335  JZ 0x008f:0341
  008f:0337  PUSH ES
  008f:0338  PUSH AX
  008f:0339  CALLF 0x01fa:0090
  008f:033e  MOV [0x44],AX
  008f:0341  MOV AX,0x0
  008f:0344  MOV DX,AX
  008f:0346  LES BX,[BP + 0x4]
  008f:0349  MOV word ptr ES:[BX + 0x24],AX
  008f:034d  MOV word ptr ES:[BX + 0x26],DX
  008f:0351  CMP word ptr [0x44],-0x1
  008f:0356  JLE 0x008f:03b2
  008f:0358  LES BX,[BP + 0x4]
  008f:035b  LES AX,ES:[BX + 0x2e]
  008f:035f  MOV DI,ES
  008f:0361  OR DI,AX
  008f:0363  JZ 0x008f:036f
  008f:0365  PUSH ES
  008f:0366  PUSH AX
  008f:0367  CALLF 0x01fa:0090
  008f:036c  MOV [0x44],AX
  008f:036f  MOV AX,0x0
  008f:0372  MOV DX,AX
  008f:0374  LES BX,[BP + 0x4]
  008f:0377  MOV word ptr ES:[BX + 0x2e],AX
  008f:037b  MOV word ptr ES:[BX + 0x30],DX
  008f:037f  CMP word ptr [0x44],-0x1
  008f:0384  JLE 0x008f:03e0
  008f:0386  LES BX,[BP + 0x4]
  008f:0389  LES AX,ES:[BX + 0x38]
  008f:038d  MOV DI,ES
  008f:038f  OR DI,AX
  008f:0391  JZ 0x008f:039d
  008f:0393  PUSH ES
  008f:0394  PUSH AX
  008f:0395  CALLF 0x01fa:0090
  008f:039a  MOV [0x44],AX
  008f:039d  MOV AX,0x0
  008f:03a0  MOV DX,AX
  008f:03a2  LES BX,[BP + 0x4]
  008f:03a5  MOV word ptr ES:[BX + 0x38],AX
  008f:03a9  MOV word ptr ES:[BX + 0x3a],DX
  008f:03ad  CMP word ptr [0x44],-0x1
  008f:03b2  JLE 0x008f:040e
  008f:03b4  LES BX,[BP + 0x4]
  008f:03b7  LES AX,ES:[BX + 0x4c]
  008f:03bb  MOV DI,ES
  008f:03bd  OR DI,AX
  008f:03bf  JZ 0x008f:03cb
  008f:03c1  PUSH ES
  008f:03c2  PUSH AX
  008f:03c3  CALLF 0x01fa:0090
  008f:03c8  MOV [0x44],AX
  008f:03cb  MOV AX,0x0
  008f:03ce  MOV DX,AX
  008f:03d0  LES BX,[BP + 0x4]
  008f:03d3  MOV word ptr ES:[BX + 0x4c],AX
  008f:03d7  MOV word ptr ES:[BX + 0x4e],DX
  008f:03db  CMP word ptr [0x44],-0x1
  008f:03e0  JLE 0x008f:043c
  008f:03e2  LES BX,[BP + 0x4]
  008f:03e5  LES AX,ES:[BX + 0x42]
  008f:03e9  MOV DI,ES
  008f:03eb  OR DI,AX
  008f:03ed  JZ 0x008f:03f9
  008f:03ef  PUSH ES
  008f:03f0  PUSH AX
  008f:03f1  CALLF 0x01fa:0090
  008f:03f6  MOV [0x44],AX
  008f:03f9  MOV AX,0x0
  008f:03fc  MOV DX,AX
  008f:03fe  LES BX,[BP + 0x4]
  008f:0401  MOV word ptr ES:[BX + 0x42],AX
  008f:0405  MOV word ptr ES:[BX + 0x44],DX
  008f:0409  CMP word ptr [0x44],-0x1
  008f:040e  JLE 0x008f:046d
  008f:0410  LES BX,[BP + 0x4]
  008f:0413  LES AX,ES:[BX + 0x56]
  008f:0417  MOV DI,ES
  008f:0419  OR DI,AX
  008f:041b  JZ 0x008f:0427
  008f:041d  PUSH ES
  008f:041e  PUSH AX
  008f:041f  CALLF 0x01fa:0090
  008f:0424  MOV [0x44],AX
  008f:0427  MOV AX,0x0
  008f:042a  MOV DX,AX
  008f:042c  LES BX,[BP + 0x4]
  008f:042f  MOV word ptr ES:[BX + 0x56],AX
  008f:0433  MOV word ptr ES:[BX + 0x58],DX
  008f:0437  CMP word ptr [0x44],-0x1
  008f:043c  JLE 0x008f:049e
  008f:043e  LES BX,[BP + 0x4]
  008f:0441  LES AX,ES:[BX + 0x9c]
  008f:0446  MOV DI,ES
  008f:0448  OR DI,AX
  008f:044a  JZ 0x008f:0456
  008f:044c  PUSH ES
  008f:044d  PUSH AX
  008f:044e  CALLF 0x01fa:0090
  008f:0453  MOV [0x44],AX
  008f:0456  MOV AX,0x0
  008f:0459  MOV DX,AX
  008f:045b  LES BX,[BP + 0x4]
  008f:045e  MOV word ptr ES:[BX + 0x9c],AX
  008f:0463  MOV word ptr ES:[BX + 0x9e],DX
  008f:0468  CMP word ptr [0x44],-0x1
  008f:046d  JLE 0x008f:04d4
  008f:046f  LES BX,[BP + 0x4]
  008f:0472  LES AX,ES:[BX + 0xb0]
  008f:0477  MOV DI,ES
  008f:0479  OR DI,AX
  008f:047b  JZ 0x008f:0487
  008f:047d  PUSH ES
  008f:047e  PUSH AX
  008f:047f  CALLF 0x01fa:0090
  008f:0484  MOV [0x44],AX
  008f:0487  MOV AX,0x0
  008f:048a  MOV DX,AX
  008f:048c  LES BX,[BP + 0x4]
  008f:048f  MOV word ptr ES:[BX + 0xb0],AX
  008f:0494  MOV word ptr ES:[BX + 0xb2],DX
  008f:0499  CMP word ptr [0x44],-0x1
  008f:049e  JLE 0x008f:04d4
  008f:04a0  LES BX,[BP + 0x4]
  008f:04a3  LES AX,ES:[BX + 0xed]
  008f:04a8  MOV [0x40],AX
  008f:04ab  MOV word ptr [0x42],ES
  008f:04af  LES AX,[0x40]
  008f:04b3  MOV DI,ES
  008f:04b5  OR DI,AX
  008f:04b7  JZ 0x008f:04f2
  008f:04b9  MOV BX,AX
  008f:04bb  LES CX,ES:[BX]
  008f:04be  MOV word ptr [0x3c],CX
  008f:04c2  MOV word ptr [0x3e],ES
  008f:04c6  LES BX,[0x40]
  008f:04ca  PUSH ES
  008f:04cb  PUSH BX
  008f:04cc  CALLF 0x01fa:0090
  008f:04d1  CMP AX,-0x1
  008f:04d4  JLE 0x008f:0530
  008f:04d6  LES AX,[0x3c]
  008f:04da  MOV [0x40],AX
  008f:04dd  MOV word ptr [0x42],ES
  008f:04e1  PUSH ES
  008f:04e2  LES BX,[BP + 0x4]
  008f:04e5  MOV word ptr ES:[BX + 0xed],AX
  008f:04ea  POP DX
  008f:04eb  MOV word ptr ES:[BX + 0xef],DX
  008f:04f0  JMP 0x008f:04af
  008f:04f2  MOV AX,0x0
  008f:04f5  MOV DX,AX
  008f:04f7  LES BX,[BP + 0x4]
  008f:04fa  MOV word ptr ES:[BX + 0xed],AX
  008f:04ff  MOV word ptr ES:[BX + 0xef],DX
  008f:0504  LES AX,ES:[BX + 0xf1]
  008f:0509  MOV DI,ES
  008f:050b  OR DI,AX
  008f:050d  JZ 0x008f:0519
  008f:050f  PUSH ES
  008f:0510  PUSH AX
  008f:0511  CALLF 0x01fa:0090
  008f:0516  MOV [0x44],AX
  008f:0519  MOV AX,0x0
  008f:051c  MOV DX,AX
  008f:051e  LES BX,[BP + 0x4]
  008f:0521  MOV word ptr ES:[BX + 0xf1],AX
  008f:0526  MOV word ptr ES:[BX + 0xf3],DX
  008f:052b  CMP word ptr [0x44],-0x1
  008f:0530  JLE 0x008f:0561
  008f:0532  LES BX,[BP + 0x4]
  008f:0535  LES AX,ES:[BX + 0xf5]
  008f:053a  MOV DI,ES
  008f:053c  OR DI,AX
  008f:053e  JZ 0x008f:054a
  008f:0540  PUSH ES
  008f:0541  PUSH AX
  008f:0542  CALLF 0x01fa:0090
  008f:0547  MOV [0x44],AX
  008f:054a  MOV AX,0x0
  008f:054d  MOV DX,AX
  008f:054f  LES BX,[BP + 0x4]
  008f:0552  MOV word ptr ES:[BX + 0xf5],AX
  008f:0557  MOV word ptr ES:[BX + 0xf7],DX
  008f:055c  CMP word ptr [0x44],-0x1
  008f:0561  JLE 0x008f:05c5
  008f:0563  LES BX,[BP + 0x4]
  008f:0566  LES AX,ES:[BX + 0xf9]
  008f:056b  MOV DI,ES
  008f:056d  OR DI,AX
  008f:056f  JZ 0x008f:057b
  008f:0571  PUSH ES
  008f:0572  PUSH AX
  008f:0573  CALLF 0x01fa:0090
  008f:0578  MOV [0x44],AX
  008f:057b  MOV AX,0x0
  008f:057e  MOV DX,AX
  008f:0580  LES BX,[BP + 0x4]
  008f:0583  MOV word ptr ES:[BX + 0xf9],AX
  008f:0588  MOV word ptr ES:[BX + 0xfb],DX
  008f:058d  CMP word ptr [0x44],-0x1
  008f:0592  JLE 0x008f:05c5
  008f:0594  LES BX,[BP + 0x4]
  008f:0597  LES AX,ES:[BX + 0x126]
  008f:059c  MOV DI,ES
  008f:059e  OR DI,AX
  008f:05a0  JZ 0x008f:05be
  008f:05a2  PUSH ES
  008f:05a3  PUSH AX
  008f:05a4  CALLF 0x01fa:0090
  008f:05a9  MOV [0x44],AX
  008f:05ac  MOV AX,0x0
  008f:05af  MOV DX,AX
  008f:05b1  LES BX,[BP + 0x4]
  008f:05b4  MOV word ptr ES:[BX + 0x126],AX
  008f:05b9  MOV word ptr ES:[BX + 0x128],DX
  008f:05be  CMP word ptr [0x44],-0x1
  008f:05c3  JG 0x008f:05ca
  008f:05c5  MOV AX,0xfeca
  008f:05c8  JMP 0x008f:05cd
  008f:05ca  MOV AX,0x2
  008f:05cd  POP BP
  008f:05ce  RET 0x4

FUN_008f_05d1:
  008f:05d1  PUSH BP
  008f:05d2  MOV BP,SP
  008f:05d4  LES BX,[BP + 0x4]
  008f:05d7  LES AX,ES:[BX + 0x2]
  008f:05db  MOV [0x46],AX
  008f:05de  MOV word ptr [0x48],ES
  008f:05e2  LES BX,[BP + 0x4]
  008f:05e5  LES AX,ES:[BX + 0x1a]
  008f:05e9  MOV [0x4a],AX
  008f:05ec  MOV word ptr [0x4c],ES
  008f:05f0  LES BX,[BP + 0x4]
  008f:05f3  LES AX,ES:[BX + 0xe9]
  008f:05f8  MOV [0x4e],AX
  008f:05fb  MOV word ptr [0x50],ES
  008f:05ff  MOV BX,AX
  008f:0601  MOV DI,word ptr ES:[BX + 0x2]
  008f:0605  OR DI,word ptr ES:[BX]
  008f:0608  JZ 0x008f:062c
  008f:060a  LES BX,[BP + 0x4]
  008f:060d  PUSH ES
  008f:060e  PUSH BX
  008f:060f  CALLF 0x005b:02c3
  008f:0614  MOV [0x52],AX
  008f:0617  CMP AX,-0x1
  008f:061a  JLE 0x008f:0698
  008f:061c  MOV AX,0x0
  008f:061f  MOV DX,AX
  008f:0621  LES BX,[0x4e]
  008f:0625  MOV word ptr ES:[BX],AX
  008f:0628  MOV word ptr ES:[BX + 0x2],DX
  008f:062c  LES BX,[0x46]
  008f:0630  LES BX,ES:[BX + 0x66]
  008f:0634  PUSH ES
  008f:0635  PUSH BX
  008f:0636  LES BX,[0x46]
  008f:063a  LES BX,ES:[BX + 0x6a]
  008f:063e  PUSH ES
  008f:063f  PUSH BX
  008f:0640  MOV AX,0x0
  008f:0643  MOV DX,AX
  008f:0645  PUSH DX
  008f:0646  PUSH AX
  008f:0647  PUSH DX
  008f:0648  PUSH AX
  008f:0649  CALLF 0x01f0:00f3
  008f:064e  MOV [0x52],AX
  008f:0651  CMP AX,-0x1
  008f:0654  JG 0x008f:065b
  008f:0656  MOV AX,0xfec7
  008f:0659  JMP 0x008f:0698
  008f:065b  MOV AX,0x0
  008f:065e  MOV DX,AX
  008f:0660  LES BX,[0x46]
  008f:0664  MOV word ptr ES:[BX + 0x66],AX
  008f:0668  MOV word ptr ES:[BX + 0x68],DX
  008f:066c  MOV word ptr ES:[BX + 0x6a],AX
  008f:0670  MOV word ptr ES:[BX + 0x6c],DX
  008f:0674  MOV word ptr [0x52],0x2
  008f:067a  LES AX,ES:[BX + 0x6e]
  008f:067e  MOV DI,ES
  008f:0680  OR DI,AX
  008f:0682  JZ 0x008f:068e
  008f:0684  PUSH ES
  008f:0685  PUSH AX
  008f:0686  CALLF 0x01f1:002d
  008f:068b  MOV [0x52],AX
  008f:068e  CMP word ptr [0x52],-0x1
  008f:0693  JG 0x008f:069b
  008f:0695  MOV AX,0xfee1
  008f:0698  JMP 0x008f:07a4
  008f:069b  MOV AX,0x0
  008f:069e  MOV DX,AX
  008f:06a0  LES BX,[0x46]
  008f:06a4  MOV word ptr ES:[BX + 0x6e],AX
  008f:06a8  MOV word ptr ES:[BX + 0x70],DX
  008f:06ac  LES AX,ES:[BX + 0x72]
  008f:06b0  MOV DI,ES
  008f:06b2  OR DI,AX
  008f:06b4  JZ 0x008f:06c0
  008f:06b6  PUSH ES
  008f:06b7  PUSH AX
  008f:06b8  CALLF 0x00d6:05e8
  008f:06bd  MOV [0x52],AX
  008f:06c0  CMP word ptr [0x52],-0x1
  008f:06c5  JG 0x008f:06ca
  008f:06c7  JMP 0x008f:0789
  008f:06ca  MOV AX,0x0
  008f:06cd  MOV DX,AX
  008f:06cf  LES BX,[0x46]
  008f:06d3  MOV word ptr ES:[BX + 0x72],AX
  008f:06d7  MOV word ptr ES:[BX + 0x74],DX
  008f:06db  LES AX,ES:[BX + 0x7a]
  008f:06df  MOV DI,ES
  008f:06e1  OR DI,AX
  008f:06e3  JZ 0x008f:06ef
  008f:06e5  PUSH ES
  008f:06e6  PUSH AX
  008f:06e7  CALLF 0x01f9:0012
  008f:06ec  MOV [0x52],AX
  008f:06ef  CMP word ptr [0x52],-0x1
  008f:06f4  JLE 0x008f:0752
  008f:06f6  MOV AX,0x0
  008f:06f9  MOV DX,AX
  008f:06fb  LES BX,[0x46]
  008f:06ff  MOV word ptr ES:[BX + 0x7a],AX
  008f:0703  MOV word ptr ES:[BX + 0x7c],DX
  008f:0707  LES AX,ES:[BX + 0x76]
  008f:070b  MOV DI,ES
  008f:070d  OR DI,AX
  008f:070f  JZ 0x008f:071b
  008f:0711  PUSH ES
  008f:0712  PUSH AX
  008f:0713  CALLF 0x01f9:0012
  008f:0718  MOV [0x52],AX
  008f:071b  CMP word ptr [0x52],-0x1
  008f:0720  JLE 0x008f:0752
  008f:0722  MOV AX,0x0
  008f:0725  MOV DX,AX
  008f:0727  LES BX,[0x46]
  008f:072b  MOV word ptr ES:[BX + 0x76],AX
  008f:072f  MOV word ptr ES:[BX + 0x78],DX
  008f:0733  LES BX,[BP + 0x4]
  008f:0736  LES AX,ES:[BX + 0xd8]
  008f:073b  MOV DI,ES
  008f:073d  OR DI,AX
  008f:073f  JZ 0x008f:074b
  008f:0741  PUSH ES
  008f:0742  PUSH AX
  008f:0743  CALLF 0x01f9:0012
  008f:0748  MOV [0x52],AX
  008f:074b  CMP word ptr [0x52],-0x1
  008f:0750  JG 0x008f:0757
  008f:0752  MOV AX,0xfe8e
  008f:0755  JMP 0x008f:07a4
  008f:0757  MOV AX,0x0
  008f:075a  MOV DX,AX
  008f:075c  LES BX,[BP + 0x4]
  008f:075f  MOV word ptr ES:[BX + 0xd8],AX
  008f:0764  MOV word ptr ES:[BX + 0xda],DX
  008f:0769  LES BX,[0x46]
  008f:076d  LES AX,ES:[BX + 0x96]
  008f:0772  MOV DI,ES
  008f:0774  OR DI,AX
  008f:0776  JZ 0x008f:0782
  008f:0778  PUSH ES
  008f:0779  PUSH AX
  008f:077a  CALLF 0x00d6:05e8
  008f:077f  MOV [0x52],AX
  008f:0782  CMP word ptr [0x52],-0x1
  008f:0787  JG 0x008f:078e
  008f:0789  MOV AX,0xfe90
  008f:078c  JMP 0x008f:07a4
  008f:078e  MOV AX,0x0
  008f:0791  MOV DX,AX
  008f:0793  LES BX,[0x46]
  008f:0797  MOV word ptr ES:[BX + 0x96],AX
  008f:079c  MOV word ptr ES:[BX + 0x98],DX
  008f:07a1  MOV AX,0x2
  008f:07a4  POP BP
  008f:07a5  RET 0x4

DETERM_12_APR_84_07a8:
  008f:07a8  PUSH DS
  008f:07a9  MOV DS,word ptr CS:[0x0]
  008f:07ae  PUSH BP
  008f:07af  MOV BP,SP
  008f:07b1  LES BX,[BP + 0xc]
  008f:07b4  LES BX,ES:[BX]
  008f:07b7  MOV word ptr [0x54],BX
  008f:07bb  MOV word ptr [0x56],ES
  008f:07bf  LES AX,ES:[BX + 0x2]
  008f:07c3  MOV [0x58],AX
  008f:07c6  MOV word ptr [0x5a],ES
  008f:07ca  LES BX,[0x54]
  008f:07ce  PUSH ES
  008f:07cf  PUSH BX
  008f:07d0  MOV AX,0x61
  008f:07d3  PUSH DS
  008f:07d4  PUSH AX
  008f:07d5  MOV AL,0x49
  008f:07d7  PUSH AX
  008f:07d8  LES BX,[BP + 0x8]
  008f:07db  PUSH ES
  008f:07dc  PUSH BX
  008f:07dd  CALLF 0x0019:0239
  008f:07e2  MOV [0x5e],AX
  008f:07e5  CMP AX,-0x1
  008f:07e8  JG 0x008f:07f1
  008f:07ea  LES BX,[BP + 0x8]
  008f:07ed  MOV byte ptr ES:[BX],0x2
  008f:07f1  LES AX,[0x58]
  008f:07f5  MOV DI,ES
  008f:07f7  OR DI,AX
  008f:07f9  JZ 0x008f:0865
  008f:07fb  MOV BX,AX
  008f:07fd  CMP word ptr ES:[BX + 0x5c],0x0
  008f:0802  JZ 0x008f:0865
  008f:0804  LES BX,[0x54]
  008f:0808  PUSH ES
  008f:0809  PUSH BX
  008f:080a  MOV AL,0xff
  008f:080c  PUSH AX
  008f:080d  CALLF 0x0045:021e
  008f:0812  MOV [0x5e],AX
  008f:0815  CMP AX,-0x1
  008f:0818  JG 0x008f:0826
  008f:081a  LES BX,[0x54]
  008f:081e  PUSH ES
  008f:081f  PUSH BX
  008f:0820  PUSH AX
  008f:0821  CALLF 0x0182:0002
  008f:0826  LES BX,[0x54]
  008f:082a  PUSH ES
  008f:082b  PUSH BX
  008f:082c  CALLF 0x0055:0333
  008f:0831  MOV [0x5e],AX
  008f:0834  CMP AX,-0x1
  008f:0837  JG 0x008f:0845
  008f:0839  LES BX,[0x54]
  008f:083d  PUSH ES
  008f:083e  PUSH BX
  008f:083f  PUSH AX
  008f:0840  CALLF 0x0182:0002
  008f:0845  LES BX,[0x58]
  008f:0849  LES BX,ES:[BX + 0x6a]
  008f:084d  PUSH ES
  008f:084e  PUSH BX
  008f:084f  MOV AX,0x1
  008f:0852  PUSH AX
  008f:0853  MOV AX,0x5c
  008f:0856  PUSH DS
  008f:0857  PUSH AX
  008f:0858  MOV AX,0x70
  008f:085b  PUSH DS
  008f:085c  PUSH AX
  008f:085d  CALLF 0x01f4:002d
  008f:0862  MOV [0x5e],AX
  008f:0865  LES BX,[0x54]
  008f:0869  PUSH ES
  008f:086a  PUSH BX
  008f:086b  CALL 0x008f:0002
  008f:086e  MOV [0x5e],AX
  008f:0871  CMP AX,-0x1
  008f:0874  JLE 0x008f:0896
  008f:0876  LES BX,[0x54]
  008f:087a  PUSH ES
  008f:087b  PUSH BX
  008f:087c  CALL 0x008f:00f5
  008f:087f  MOV [0x5e],AX
  008f:0882  CMP AX,-0x1
  008f:0885  JLE 0x008f:0874
  008f:0887  LES BX,[0x54]
  008f:088b  PUSH ES
  008f:088c  PUSH BX
  008f:088d  CALL 0x008f:02bb
  008f:0890  MOV [0x5e],AX
  008f:0893  CMP AX,-0x1
  008f:0896  JLE 0x008f:0914
  008f:0898  LES BX,[0x54]
  008f:089c  PUSH ES
  008f:089d  PUSH BX
  008f:089e  CALL 0x008f:0086
  008f:08a1  MOV [0x5e],AX
  008f:08a4  CMP AX,-0x1
  008f:08a7  JLE 0x008f:0914
  008f:08a9  LES BX,[0x54]
  008f:08ad  PUSH ES
  008f:08ae  PUSH BX
  008f:08af  CALL 0x008f:05d1
  008f:08b2  MOV [0x5e],AX
  008f:08b5  CMP AX,-0x1
  008f:08b8  JLE 0x008f:0914
  008f:08ba  LES BX,[0x54]
  008f:08be  PUSH ES
  008f:08bf  PUSH BX
  008f:08c0  CALLF 0x0019:0688
  008f:08c5  MOV [0x5e],AX
  008f:08c8  CMP AX,-0x1
  008f:08cb  JLE 0x008f:0914
  008f:08cd  LES BX,[0x58]
  008f:08d1  LES BX,ES:[BX + 0x82]
  008f:08d6  PUSH ES
  008f:08d7  PUSH BX
  008f:08d8  CALLF 0x01f4:006c
  008f:08dd  MOV [0x5e],AX
  008f:08e0  CMP AX,-0x1
  008f:08e3  JG 0x008f:08ea
  008f:08e5  MOV AX,0xfec7
  008f:08e8  JMP 0x008f:0914
  008f:08ea  LES BX,[0x54]
  008f:08ee  PUSH ES
  008f:08ef  PUSH BX
  008f:08f0  CALLF 0x01fa:0090
  008f:08f5  MOV [0x5e],AX
  008f:08f8  CMP AX,-0x1
  008f:08fb  JG 0x008f:0902
  008f:08fd  MOV AX,0xfeca
  008f:0900  JMP 0x008f:0914
  008f:0902  MOV AX,0x0
  008f:0905  MOV DX,AX
  008f:0907  LES BX,[BP + 0xc]
  008f:090a  MOV word ptr ES:[BX],AX
  008f:090d  MOV word ptr ES:[BX + 0x2],DX
  008f:0911  MOV AX,[0x5e]
  008f:0914  POP BP
  008f:0915  POP DS
  008f:0916  RETF 0x8
