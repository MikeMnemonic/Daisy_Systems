
FUN_00ab_0002:
  00ab:0002  PUSH BP
  00ab:0003  MOV BP,SP
  00ab:0005  SUB SP,0x1a
  00ab:0008  MOV AX,0x0
  00ab:000b  MOV DX,AX
  00ab:000d  MOV word ptr [BP + -0x1a],AX
  00ab:0010  MOV word ptr [BP + -0x18],DX
  00ab:0013  LES BX,[BP + 0x8]
  00ab:0016  LES AX,ES:[BX + 0x20]
  00ab:001a  MOV word ptr [BP + -0x16],AX
  00ab:001d  MOV word ptr [BP + -0x14],ES
  00ab:0020  PUSH ES
  00ab:0021  PUSH AX
  00ab:0022  MOV BX,AX
  00ab:0024  PUSH word ptr ES:[BX + 0x1]
  00ab:0028  CALLF 0x01e2:0002
  00ab:002d  MOV word ptr [BP + -0x12],BX
  00ab:0030  MOV word ptr [BP + -0x10],ES
  00ab:0033  PUSH ES
  00ab:0034  LES SI,[BP + 0x4]
  00ab:0037  MOV AX,word ptr ES:[SI]
  00ab:003a  POP ES
  00ab:003b  SUB AX,word ptr ES:[BX + 0xa]
  00ab:003f  MOV word ptr [BP + -0x6],AX
  00ab:0042  PUSH ES
  00ab:0043  LES SI,[BP + 0x4]
  00ab:0046  MOV CX,word ptr ES:[SI + 0x2]
  00ab:004a  POP ES
  00ab:004b  SUB CX,word ptr ES:[BX + 0xc]
  00ab:004f  MOV word ptr [BP + -0x8],CX
  00ab:0052  LES BX,[BP + 0xc]
  00ab:0055  PUSH ES
  00ab:0056  PUSH BX
  00ab:0057  LES BX,[BP + -0x16]
  00ab:005a  ADD AX,word ptr ES:[BX + 0x8]
  00ab:005e  PUSH AX
  00ab:005f  ADD CX,word ptr ES:[BX + 0xa]
  00ab:0063  PUSH CX
  00ab:0064  PUSH word ptr ES:[BX + 0xc]
  00ab:0068  PUSH word ptr ES:[BX + 0xe]
  00ab:006c  CALLF 0x0180:004e
  00ab:0071  MOV word ptr [BP + -0x2],AX
  00ab:0074  CMP AX,-0x1
  00ab:0077  JLE 0x00ab:0096
  00ab:0079  LES BX,[BP + 0xc]
  00ab:007c  PUSH ES
  00ab:007d  PUSH BX
  00ab:007e  MOV AL,0x1
  00ab:0080  PUSH AX
  00ab:0081  CALLF 0x006d:043f
  00ab:0086  LES BX,[BP + 0xc]
  00ab:0089  PUSH ES
  00ab:008a  PUSH BX
  00ab:008b  CALLF 0x010e:0002
  00ab:0090  MOV word ptr [BP + -0x2],AX
  00ab:0093  CMP AX,-0x1
  00ab:0096  JG 0x00ab:009b
  00ab:0098  JMP 0x00ab:0169
  00ab:009b  LES BX,[BP + -0x16]
  00ab:009e  MOV AX,word ptr [BP + -0x6]
  00ab:00a1  ADD word ptr ES:[BX + 0x8],AX
  00ab:00a5  LES BX,[BP + -0x16]
  00ab:00a8  MOV AX,word ptr [BP + -0x8]
  00ab:00ab  ADD word ptr ES:[BX + 0xa],AX
  00ab:00af  LES BX,[BP + -0x16]
  00ab:00b2  PUSH ES
  00ab:00b3  PUSH BX
  00ab:00b4  MOV AX,0x0
  00ab:00b7  MOV DX,AX
  00ab:00b9  PUSH DX
  00ab:00ba  PUSH AX
  00ab:00bb  MOV AL,0xff
  00ab:00bd  PUSH AX
  00ab:00be  PUSH AX
  00ab:00bf  CALLF 0x0130:0002
  00ab:00c4  MOV word ptr [BP + -0x1a],BX
  00ab:00c7  MOV word ptr [BP + -0x18],ES
  00ab:00ca  LES AX,[BP + -0x1a]
  00ab:00cd  MOV DI,ES
  00ab:00cf  OR DI,AX
  00ab:00d1  JZ 0x00ab:00f9
  00ab:00d3  MOV BX,AX
  00ab:00d5  CMP byte ptr ES:[BX + 0x3],0x0
  00ab:00da  JZ 0x00ab:00ed
  00ab:00dc  MOV AX,word ptr [BP + -0x6]
  00ab:00df  ADD word ptr ES:[BX + 0xa],AX
  00ab:00e3  LES BX,[BP + -0x1a]
  00ab:00e6  MOV AX,word ptr [BP + -0x8]
  00ab:00e9  ADD word ptr ES:[BX + 0xc],AX
  00ab:00ed  LES BX,[BP + -0x16]
  00ab:00f0  PUSH ES
  00ab:00f1  PUSH BX
  00ab:00f2  LES BX,[BP + -0x1a]
  00ab:00f5  PUSH ES
  00ab:00f6  PUSH BX
  00ab:00f7  JMP 0x00ab:00bb
  00ab:00f9  MOV AX,0x0
  00ab:00fc  MOV DX,AX
  00ab:00fe  MOV word ptr [BP + -0xc],AX
  00ab:0101  MOV word ptr [BP + -0xa],DX
  00ab:0104  LES BX,[BP + 0xc]
  00ab:0107  PUSH ES
  00ab:0108  PUSH BX
  00ab:0109  LES BX,[BP + -0x16]
  00ab:010c  PUSH ES
  00ab:010d  PUSH BX
  00ab:010e  LEA AX,[BP + -0xc]
  00ab:0111  PUSH SS
  00ab:0112  PUSH AX
  00ab:0113  LEA AX,[BP + -0xe]
  00ab:0116  PUSH SS
  00ab:0117  PUSH AX
  00ab:0118  CALL 0x00ab:033f
  00ab:011b  MOV word ptr [BP + -0x2],AX
  00ab:011e  CMP AX,-0x1
  00ab:0121  JLE 0x00ab:0169
  00ab:0123  LES BX,[BP + 0xc]
  00ab:0126  PUSH ES
  00ab:0127  PUSH BX
  00ab:0128  LES BX,[BP + -0xc]
  00ab:012b  PUSH ES
  00ab:012c  PUSH BX
  00ab:012d  PUSH word ptr [BP + -0xe]
  00ab:0130  CALLF 0x0110:00b5
  00ab:0135  MOV word ptr [BP + -0x2],AX
  00ab:0138  LES BX,[BP + 0xc]
  00ab:013b  PUSH ES
  00ab:013c  PUSH BX
  00ab:013d  MOV AL,0x1
  00ab:013f  PUSH AX
  00ab:0140  PUSH AX
  00ab:0141  CALLF 0x006d:03e0
  00ab:0146  LES AX,[BP + -0xc]
  00ab:0149  MOV DI,ES
  00ab:014b  OR DI,AX
  00ab:014d  JZ 0x00ab:0166
  00ab:014f  PUSH ES
  00ab:0150  PUSH AX
  00ab:0151  CALLF 0x01fa:0090
  00ab:0156  CMP AX,-0x1
  00ab:0159  JG 0x00ab:0166
  00ab:015b  CMP word ptr [BP + -0x2],0x2
  00ab:015f  JL 0x00ab:0166
  00ab:0161  MOV AX,0xfeca
  00ab:0164  JMP 0x00ab:0169
  00ab:0166  MOV AX,word ptr [BP + -0x2]
  00ab:0169  MOV SP,BP
  00ab:016b  POP BP
  00ab:016c  RET 0xc

FUN_00ab_016f:
  00ab:016f  PUSH BP
  00ab:0170  MOV BP,SP
  00ab:0172  SUB SP,0xc
  00ab:0175  LES BX,[BP + 0xc]
  00ab:0178  CMP byte ptr ES:[BX + 0x10],0xff
  00ab:017d  JNZ 0x00ab:019d
  00ab:017f  MOV AX,word ptr ES:[BX + 0x22]
  00ab:0183  OR AX,word ptr ES:[BX + 0x20]
  00ab:0187  JZ 0x00ab:019d
  00ab:0189  LES BX,[BP + 0x10]
  00ab:018c  PUSH ES
  00ab:018d  PUSH BX
  00ab:018e  LES BX,[BP + 0xc]
  00ab:0191  PUSH ES
  00ab:0192  PUSH BX
  00ab:0193  LES BX,[BP + 0x8]
  00ab:0196  PUSH ES
  00ab:0197  PUSH BX
  00ab:0198  CALL 0x00ab:0002
  00ab:019b  JMP 0x00ab:01c0
  00ab:019d  LES BX,[BP + 0xc]
  00ab:01a0  CMP byte ptr ES:[BX + 0x29],0xff
  00ab:01a5  JNZ 0x00ab:01c2
  00ab:01a7  LES BX,[BP + 0x10]
  00ab:01aa  PUSH ES
  00ab:01ab  PUSH BX
  00ab:01ac  LES BX,[BP + 0xc]
  00ab:01af  PUSH ES
  00ab:01b0  PUSH BX
  00ab:01b1  LES BX,[BP + 0x8]
  00ab:01b4  PUSH ES
  00ab:01b5  PUSH BX
  00ab:01b6  LES BX,[BP + 0x4]
  00ab:01b9  PUSH ES
  00ab:01ba  PUSH BX
  00ab:01bb  CALLF 0x00b3:0d52
  00ab:01c0  JMP 0x00ab:023d
  00ab:01c2  LES BX,[BP + 0xc]
  00ab:01c5  LES AX,ES:[BX]
  00ab:01c8  MOV word ptr [BP + -0x4],AX
  00ab:01cb  MOV word ptr [BP + -0x2],ES
  00ab:01ce  LES BX,[BP + 0xc]
  00ab:01d1  CMP byte ptr ES:[BX + 0x11],0x0
  00ab:01d6  JNZ 0x00ab:0203
  00ab:01d8  LES BX,[BP + 0x10]
  00ab:01db  PUSH ES
  00ab:01dc  PUSH BX
  00ab:01dd  MOV AL,0x1
  00ab:01df  PUSH AX
  00ab:01e0  CALLF 0x006d:043f
  00ab:01e5  LES BX,[BP + 0x8]
  00ab:01e8  MOV AX,word ptr ES:[BX]
  00ab:01eb  LES BX,[BP + -0x4]
  00ab:01ee  MOV word ptr ES:[BX + 0xa],AX
  00ab:01f2  LES BX,[BP + 0x8]
  00ab:01f5  MOV AX,word ptr ES:[BX + 0x2]
  00ab:01f9  LES BX,[BP + -0x4]
  00ab:01fc  MOV word ptr ES:[BX + 0xc],AX
  00ab:0200  JMP 0x00ab:02fc
  00ab:0203  LES BX,[BP + 0x10]
  00ab:0206  PUSH ES
  00ab:0207  PUSH BX
  00ab:0208  LES BX,[BP + -0x4]
  00ab:020b  PUSH ES
  00ab:020c  PUSH BX
  00ab:020d  LES BX,[BP + 0x8]
  00ab:0210  PUSH ES
  00ab:0211  PUSH BX
  00ab:0212  CALLF 0x00af:0423
  00ab:0217  MOV word ptr [BP + -0xc],AX
  00ab:021a  CMP AX,-0x1
  00ab:021d  JG 0x00ab:0240
  00ab:021f  LES BX,[BP + -0x4]
  00ab:0222  MOV AX,word ptr ES:[BX + 0xa]
  00ab:0226  LES BX,[BP + 0x8]
  00ab:0229  MOV word ptr ES:[BX],AX
  00ab:022c  LES BX,[BP + -0x4]
  00ab:022f  MOV AX,word ptr ES:[BX + 0xc]
  00ab:0233  LES BX,[BP + 0x8]
  00ab:0236  MOV word ptr ES:[BX + 0x2],AX
  00ab:023a  MOV AX,word ptr [BP + -0xc]
  00ab:023d  JMP 0x00ab:030d
  00ab:0240  LES BX,[BP + 0xc]
  00ab:0243  CMP byte ptr ES:[BX + 0x11],0xff
  00ab:0248  JNZ 0x00ab:027d
  00ab:024a  LES BX,[BP + 0x10]
  00ab:024d  PUSH ES
  00ab:024e  PUSH BX
  00ab:024f  MOV AL,0x1
  00ab:0251  PUSH AX
  00ab:0252  CALLF 0x006d:043f
  00ab:0257  LES BX,[BP + 0x10]
  00ab:025a  PUSH ES
  00ab:025b  PUSH BX
  00ab:025c  MOV AL,0x0
  00ab:025e  PUSH AX
  00ab:025f  CALLF 0x006d:043f
  00ab:0264  LES BX,[BP + 0x10]
  00ab:0267  PUSH ES
  00ab:0268  PUSH BX
  00ab:0269  MOV AX,0x0
  00ab:026c  MOV DX,AX
  00ab:026e  PUSH DX
  00ab:026f  PUSH AX
  00ab:0270  LES BX,[BP + -0x4]
  00ab:0273  PUSH ES
  00ab:0274  PUSH BX
  00ab:0275  MOV AL,0xff
  00ab:0277  PUSH AX
  00ab:0278  CALLF 0x0106:0002
  00ab:027d  LES BX,[BP + 0x8]
  00ab:0280  MOV AX,word ptr ES:[BX]
  00ab:0283  LES BX,[BP + -0x4]
  00ab:0286  SUB AX,word ptr ES:[BX + 0xa]
  00ab:028a  LES BX,[BP + 0xc]
  00ab:028d  ADD word ptr ES:[BX + 0x44],AX
  00ab:0291  LES BX,[BP + 0x8]
  00ab:0294  MOV AX,word ptr ES:[BX + 0x2]
  00ab:0298  LES BX,[BP + -0x4]
  00ab:029b  SUB AX,word ptr ES:[BX + 0xc]
  00ab:029f  LES BX,[BP + 0xc]
  00ab:02a2  ADD word ptr ES:[BX + 0x46],AX
  00ab:02a6  LES BX,[BP + 0x8]
  00ab:02a9  MOV AX,word ptr ES:[BX]
  00ab:02ac  LES BX,[BP + -0x4]
  00ab:02af  MOV word ptr ES:[BX + 0xa],AX
  00ab:02b3  LES BX,[BP + 0x8]
  00ab:02b6  MOV AX,word ptr ES:[BX + 0x2]
  00ab:02ba  LES BX,[BP + -0x4]
  00ab:02bd  MOV word ptr ES:[BX + 0xc],AX
  00ab:02c1  LES BX,[BP + -0x4]
  00ab:02c4  PUSH ES
  00ab:02c5  PUSH BX
  00ab:02c6  LES BX,[BP + 0x4]
  00ab:02c9  PUSH ES
  00ab:02ca  PUSH BX
  00ab:02cb  LEA AX,[BP + -0xa]
  00ab:02ce  PUSH SS
  00ab:02cf  PUSH AX
  00ab:02d0  LEA AX,[BP + -0x8]
  00ab:02d3  PUSH SS
  00ab:02d4  PUSH AX
  00ab:02d5  CALLF 0x00af:0587
  00ab:02da  MOV word ptr [BP + -0xc],AX
  00ab:02dd  LES BX,[BP + 0x10]
  00ab:02e0  PUSH ES
  00ab:02e1  PUSH BX
  00ab:02e2  LES BX,[BP + 0xc]
  00ab:02e5  PUSH ES
  00ab:02e6  PUSH BX
  00ab:02e7  CALLF 0x00af:0359
  00ab:02ec  LES BX,[BP + 0x10]
  00ab:02ef  PUSH ES
  00ab:02f0  PUSH BX
  00ab:02f1  MOV AL,0x0
  00ab:02f3  PUSH AX
  00ab:02f4  MOV AL,0x1
  00ab:02f6  PUSH AX
  00ab:02f7  CALLF 0x006d:03e0
  00ab:02fc  LES BX,[BP + 0x10]
  00ab:02ff  PUSH ES
  00ab:0300  PUSH BX
  00ab:0301  MOV AL,0x1
  00ab:0303  PUSH AX
  00ab:0304  PUSH AX
  00ab:0305  CALLF 0x006d:03e0
  00ab:030a  MOV AX,0x2
  00ab:030d  MOV SP,BP
  00ab:030f  POP BP
  00ab:0310  RET 0x10

FUN_00ab_0313:
  00ab:0313  PUSH BP
  00ab:0314  MOV BP,SP
  00ab:0316  PUSH CX
  00ab:0317  LES BX,[BP + 0x8]
  00ab:031a  PUSH ES
  00ab:031b  PUSH BX
  00ab:031c  LES BX,[BP + 0x4]
  00ab:031f  PUSH ES
  00ab:0320  PUSH BX
  00ab:0321  CALLF 0x00af:021e
  00ab:0326  MOV word ptr [BP + -0x2],AX
  00ab:0329  CMP AX,-0x1
  00ab:032c  JG 0x00ab:0339
  00ab:032e  LES BX,[BP + 0x8]
  00ab:0331  PUSH ES
  00ab:0332  PUSH BX
  00ab:0333  PUSH AX
  00ab:0334  CALLF 0x0182:0002
  00ab:0339  MOV SP,BP
  00ab:033b  POP BP
  00ab:033c  RET 0x8

FUN_00ab_033f:
  00ab:033f  PUSH BP
  00ab:0340  MOV BP,SP
  00ab:0342  SUB SP,0xa
  00ab:0345  MOV AX,0x0
  00ab:0348  MOV DX,AX
  00ab:034a  LES BX,[BP + 0x8]
  00ab:034d  MOV word ptr ES:[BX],AX
  00ab:0350  MOV word ptr ES:[BX + 0x2],DX
  00ab:0354  LES BX,[BP + 0x4]
  00ab:0357  MOV word ptr ES:[BX],0x0
  00ab:035c  MOV word ptr [BP + -0x8],AX
  00ab:035f  MOV word ptr [BP + -0x6],DX
  00ab:0362  LES BX,[BP + 0xc]
  00ab:0365  PUSH ES
  00ab:0366  PUSH BX
  00ab:0367  LES BX,[BP + -0x8]
  00ab:036a  PUSH ES
  00ab:036b  PUSH BX
  00ab:036c  MOV AL,0x1
  00ab:036e  PUSH AX
  00ab:036f  MOV AL,0xff
  00ab:0371  PUSH AX
  00ab:0372  CALLF 0x0130:0002
  00ab:0377  MOV word ptr [BP + -0x8],BX
  00ab:037a  MOV word ptr [BP + -0x6],ES
  00ab:037d  MOV AX,ES
  00ab:037f  OR AX,BX
  00ab:0381  JZ 0x00ab:038b
  00ab:0383  LES BX,[BP + 0x4]
  00ab:0386  INC word ptr ES:[BX]
  00ab:0389  JMP 0x00ab:0362
  00ab:038b  LES BX,[BP + 0x4]
  00ab:038e  CMP word ptr ES:[BX],0x0
  00ab:0392  JNZ 0x00ab:0397
  00ab:0394  JMP 0x00ab:0422
  00ab:0397  LEA AX,[BP + -0x4]
  00ab:039a  PUSH SS
  00ab:039b  PUSH AX
  00ab:039c  LES BX,[BP + 0x4]
  00ab:039f  MOV AX,word ptr ES:[BX]
  00ab:03a2  SHL AX,0x1
  00ab:03a4  SHL AX,0x1
  00ab:03a6  MOV DX,0x0
  00ab:03a9  PUSH DX
  00ab:03aa  PUSH AX
  00ab:03ab  MOV AX,0x0
  00ab:03ae  PUSH AX
  00ab:03af  CALLF 0x01fa:0087
  00ab:03b4  CMP AX,-0x1
  00ab:03b7  JG 0x00ab:03be
  00ab:03b9  MOV AX,0xfe87
  00ab:03bc  JMP 0x00ab:0425
  00ab:03be  LES BX,[BP + 0x4]
  00ab:03c1  MOV word ptr ES:[BX],0x0
  00ab:03c6  MOV AX,0x0
  00ab:03c9  MOV DX,AX
  00ab:03cb  MOV word ptr [BP + -0x8],AX
  00ab:03ce  MOV word ptr [BP + -0x6],DX
  00ab:03d1  LES BX,[BP + 0xc]
  00ab:03d4  PUSH ES
  00ab:03d5  PUSH BX
  00ab:03d6  LES BX,[BP + -0x8]
  00ab:03d9  PUSH ES
  00ab:03da  PUSH BX
  00ab:03db  MOV AL,0x1
  00ab:03dd  PUSH AX
  00ab:03de  MOV AL,0xff
  00ab:03e0  PUSH AX
  00ab:03e1  CALLF 0x0130:0002
  00ab:03e6  MOV word ptr [BP + -0x8],BX
  00ab:03e9  MOV word ptr [BP + -0x6],ES
  00ab:03ec  MOV AX,ES
  00ab:03ee  OR AX,BX
  00ab:03f0  JZ 0x00ab:0413
  00ab:03f2  LES SI,[BP + 0x4]
  00ab:03f5  MOV SI,word ptr ES:[SI]
  00ab:03f8  SHL SI,0x1
  00ab:03fa  SHL SI,0x1
  00ab:03fc  LES AX,[BP + -0x8]
  00ab:03ff  PUSH ES
  00ab:0400  LES BX,[BP + -0x4]
  00ab:0403  MOV word ptr ES:[BX + SI],AX
  00ab:0406  POP DX
  00ab:0407  MOV word ptr ES:[BX + SI + 0x2],DX
  00ab:040b  LES BX,[BP + 0x4]
  00ab:040e  INC word ptr ES:[BX]
  00ab:0411  JMP 0x00ab:03d1
  00ab:0413  LES AX,[BP + -0x4]
  00ab:0416  PUSH ES
  00ab:0417  LES BX,[BP + 0x8]
  00ab:041a  MOV word ptr ES:[BX],AX
  00ab:041d  POP DX
  00ab:041e  MOV word ptr ES:[BX + 0x2],DX
  00ab:0422  MOV AX,0x2
  00ab:0425  MOV SP,BP
  00ab:0427  POP BP
  00ab:0428  RET 0x10

FUN_00ab_042b:
  00ab:042b  PUSH BP
  00ab:042c  MOV BP,SP
  00ab:042e  SUB SP,0xa
  00ab:0431  MOV AX,word ptr [BP + 0x6]
  00ab:0434  OR AX,word ptr [BP + 0x4]
  00ab:0437  JZ 0x00ab:04b5
  00ab:0439  LES BX,[BP + 0x4]
  00ab:043c  CMP byte ptr ES:[BX + 0x5],0x3
  00ab:0441  JZ 0x00ab:0464
  00ab:0443  LES BX,[BP + 0x8]
  00ab:0446  PUSH ES
  00ab:0447  PUSH BX
  00ab:0448  MOV AX,0x0
  00ab:044b  PUSH DS
  00ab:044c  PUSH AX
  00ab:044d  MOV AL,0x57
  00ab:044f  PUSH AX
  00ab:0450  LEA AX,[BP + -0xa]
  00ab:0453  PUSH SS
  00ab:0454  PUSH AX
  00ab:0455  CALLF 0x0019:0239
  00ab:045a  MOV word ptr [BP + -0x2],AX
  00ab:045d  MOV word ptr [BP + -0x8],0x10
  00ab:0462  JMP 0x00ab:0483
  00ab:0464  LES BX,[BP + 0x8]
  00ab:0467  PUSH ES
  00ab:0468  PUSH BX
  00ab:0469  MOV AX,0xf
  00ab:046c  PUSH DS
  00ab:046d  PUSH AX
  00ab:046e  MOV AL,0x57
  00ab:0470  PUSH AX
  00ab:0471  LEA AX,[BP + -0xa]
  00ab:0474  PUSH SS
  00ab:0475  PUSH AX
  00ab:0476  CALLF 0x0019:0239
  00ab:047b  MOV word ptr [BP + -0x2],AX
  00ab:047e  MOV word ptr [BP + -0x8],0x8
  00ab:0483  MOV AX,word ptr [BP + -0x2]
  00ab:0486  CMP AX,-0x1
  00ab:0489  JLE 0x00ab:04d7
  00ab:048b  MOV AX,0x0
  00ab:048e  MOV DX,AX
  00ab:0490  MOV word ptr [BP + -0x6],AX
  00ab:0493  MOV word ptr [BP + -0x4],DX
  00ab:0496  LES BX,[BP + 0x4]
  00ab:0499  PUSH ES
  00ab:049a  PUSH BX
  00ab:049b  LES BX,[BP + -0x6]
  00ab:049e  PUSH ES
  00ab:049f  PUSH BX
  00ab:04a0  MOV AL,0x1
  00ab:04a2  PUSH AX
  00ab:04a3  MOV AL,0xff
  00ab:04a5  PUSH AX
  00ab:04a6  CALLF 0x0130:0002
  00ab:04ab  MOV word ptr [BP + -0x6],BX
  00ab:04ae  MOV word ptr [BP + -0x4],ES
  00ab:04b1  MOV AX,ES
  00ab:04b3  OR AX,BX
  00ab:04b5  JZ 0x00ab:04d4
  00ab:04b7  PUSH ES
  00ab:04b8  PUSH BX
  00ab:04b9  PUSH word ptr [BP + -0xa]
  00ab:04bc  CALLF 0x0192:0002
  00ab:04c1  LES BX,[BP + -0x6]
  00ab:04c4  MOV word ptr ES:[BX + 0x7],AX
  00ab:04c8  MOV AX,word ptr [BP + -0x8]
  00ab:04cb  LES BX,[BP + -0x6]
  00ab:04ce  MOV word ptr ES:[BX + 0x5],AX
  00ab:04d2  JMP 0x00ab:0496
  00ab:04d4  MOV AX,0x2
  00ab:04d7  MOV SP,BP
  00ab:04d9  POP BP
  00ab:04da  RET 0x8

FUN_00ab_04dd:
  00ab:04dd  PUSH BP
  00ab:04de  MOV BP,SP
  00ab:04e0  SUB SP,0x6
  00ab:04e3  MOV AX,word ptr [BP + 0x6]
  00ab:04e6  OR AX,word ptr [BP + 0x4]
  00ab:04e9  JZ 0x00ab:0517
  00ab:04eb  MOV AX,0x0
  00ab:04ee  MOV DX,AX
  00ab:04f0  MOV word ptr [BP + -0x6],AX
  00ab:04f3  MOV word ptr [BP + -0x4],DX
  00ab:04f6  LES BX,[BP + 0x4]
  00ab:04f9  PUSH ES
  00ab:04fa  PUSH BX
  00ab:04fb  LES BX,[BP + -0x6]
  00ab:04fe  PUSH ES
  00ab:04ff  PUSH BX
  00ab:0500  MOV AL,0x1
  00ab:0502  PUSH AX
  00ab:0503  MOV AL,0xff
  00ab:0505  PUSH AX
  00ab:0506  CALLF 0x0130:0002
  00ab:050b  MOV word ptr [BP + -0x6],BX
  00ab:050e  MOV word ptr [BP + -0x4],ES
  00ab:0511  MOV AX,ES
  00ab:0513  OR AX,BX
  00ab:0515  JNZ 0x00ab:0520
  00ab:0517  MOV AX,0x2
  00ab:051a  MOV SP,BP
  00ab:051c  POP BP
  00ab:051d  RET 0x8
  00ab:0520  LES BX,[BP + -0x6]
  00ab:0523  PUSH ES
  00ab:0524  PUSH BX
  00ab:0525  MOV AX,0x0
  00ab:0528  PUSH AX
  00ab:0529  CALLF 0x0192:0002
  00ab:052e  LES BX,[BP + -0x6]
  00ab:0531  MOV word ptr ES:[BX + 0x7],AX
  00ab:0535  JMP 0x00ab:04f6

FUN_00ab_0537:
  00ab:0537  PUSH BP
  00ab:0538  MOV BP,SP
  00ab:053a  SUB SP,0x2a
  00ab:053d  LES BX,[BP + 0x10]
  00ab:0540  LES BX,ES:[BX + 0x2]
  00ab:0544  MOV word ptr [BP + -0x4],BX
  00ab:0547  MOV word ptr [BP + -0x2],ES
  00ab:054a  CMP byte ptr ES:[BX],0x0
  00ab:054e  JNZ 0x00ab:0555
  00ab:0550  MOV AX,0xfef9
  00ab:0553  JMP 0x00ab:05ca
  00ab:0555  LES BX,[BP + -0x4]
  00ab:0558  CMP byte ptr ES:[BX + 0x3],0x0
  00ab:055d  JNZ 0x00ab:0565
  00ab:055f  MOV byte ptr [BP + -0x29],0x3
  00ab:0563  JMP 0x00ab:0569
  00ab:0565  MOV byte ptr [BP + -0x29],0x4
  00ab:0569  LES BX,[BP + 0x10]
  00ab:056c  PUSH ES
  00ab:056d  PUSH BX
  00ab:056e  LES BX,[BP + -0x4]
  00ab:0571  LEA AX,[BX + 0x20]
  00ab:0574  PUSH ES
  00ab:0575  PUSH AX
  00ab:0576  LES BX,[BP + -0x4]
  00ab:0579  PUSH word ptr ES:[BX + 0x28]
  00ab:057d  MOV AX,0x0
  00ab:0580  MOV DX,AX
  00ab:0582  PUSH DX
  00ab:0583  PUSH AX
  00ab:0584  LEA AX,[BP + -0x8]
  00ab:0587  PUSH SS
  00ab:0588  PUSH AX
  00ab:0589  LEA AX,[BP + -0x10]
  00ab:058c  PUSH SS
  00ab:058d  PUSH AX
  00ab:058e  PUSH word ptr [BP + -0x29]
  00ab:0591  CALLF 0x014c:0267
  00ab:0596  MOV word ptr [BP + -0x24],AX
  00ab:0599  CMP AX,-0x1
  00ab:059c  JLE 0x00ab:05ca
  00ab:059e  LES BX,[BP + 0xc]
  00ab:05a1  LES AX,ES:[BX + 0x20]
  00ab:05a5  PUSH ES
  00ab:05a6  LES DX,[BP + -0x8]
  00ab:05a9  MOV DI,ES
  00ab:05ab  POP SI
  00ab:05ac  MOV CL,0x4
  00ab:05ae  MOV BX,AX
  00ab:05b0  SHR BX,CL
  00ab:05b2  ADD SI,BX
  00ab:05b4  MOV BX,DX
  00ab:05b6  SHR BX,CL
  00ab:05b8  ADD DI,BX
  00ab:05ba  CMP SI,DI
  00ab:05bc  JNZ 0x00ab:05c5
  00ab:05be  AND AL,0xf
  00ab:05c0  AND DL,0xf
  00ab:05c3  CMP AL,DL
  00ab:05c5  JNZ 0x00ab:05cd
  00ab:05c7  MOV AX,0xfedb
  00ab:05ca  JMP 0x00ab:07b9
  00ab:05cd  LES BX,[BP + -0x8]
  00ab:05d0  PUSH ES
  00ab:05d1  PUSH BX
  00ab:05d2  CALLF 0x0164:0002
  00ab:05d7  LES BX,[BP + -0x8]
  00ab:05da  MOV CX,word ptr ES:[BX + 0x6]
  00ab:05de  SUB CX,AX
  00ab:05e0  LES BX,[BP + -0x8]
  00ab:05e3  SUB CX,word ptr ES:[BX + 0x1]
  00ab:05e7  MOV word ptr [BP + -0x1e],CX
  00ab:05ea  LES BX,[BP + 0x10]
  00ab:05ed  PUSH ES
  00ab:05ee  PUSH BX
  00ab:05ef  PUSH CX
  00ab:05f0  LEA AX,[BP + -0x14]
  00ab:05f3  PUSH SS
  00ab:05f4  PUSH AX
  00ab:05f5  LEA AX,[BP + -0xc]
  00ab:05f8  PUSH SS
  00ab:05f9  PUSH AX
  00ab:05fa  LES BX,[BP + -0x8]
  00ab:05fd  PUSH word ptr ES:[BX + 0x3]
  00ab:0601  CALLF 0x015e:06cf
  00ab:0606  MOV word ptr [BP + -0x24],AX
  00ab:0609  CMP AX,-0x1
  00ab:060c  JLE 0x00ab:05ca
  00ab:060e  LES BX,[BP + -0xc]
  00ab:0611  MOV AX,word ptr ES:[BX + 0x6]
  00ab:0615  MOV word ptr [BP + -0x20],AX
  00ab:0618  LES SI,[BP + -0x8]
  00ab:061b  MOV CX,word ptr [BP + -0x1e]
  00ab:061e  ADD CX,word ptr ES:[SI + 0x1]
  00ab:0622  PUSH ES
  00ab:0623  LES DI,[BP + -0xc]
  00ab:0626  PUSH DS
  00ab:0627  MOV DS,word ptr [BP + -0x2c]
  00ab:062a  CLD
  00ab:062b  MOVSB.REP ES:DI,SI
  00ab:062d  POP DS
  00ab:062e  POP CX
  00ab:062f  MOV AX,word ptr [BP + -0x20]
  00ab:0632  LES BX,[BP + -0xc]
  00ab:0635  MOV word ptr ES:[BX + 0x6],AX
  00ab:0639  MOV AX,0x0
  00ab:063c  MOV DX,AX
  00ab:063e  MOV word ptr [BP + -0x1c],AX
  00ab:0641  MOV word ptr [BP + -0x1a],DX
  00ab:0644  LES BX,[BP + 0x10]
  00ab:0647  PUSH ES
  00ab:0648  PUSH BX
  00ab:0649  LES BX,[BP + -0xc]
  00ab:064c  PUSH ES
  00ab:064d  PUSH BX
  00ab:064e  LEA AX,[BP + -0x1c]
  00ab:0651  PUSH SS
  00ab:0652  PUSH AX
  00ab:0653  LEA AX,[BP + -0x22]
  00ab:0656  PUSH SS
  00ab:0657  PUSH AX
  00ab:0658  CALL 0x00ab:033f
  00ab:065b  MOV word ptr [BP + -0x24],AX
  00ab:065e  CMP AX,0x2
  00ab:0661  JL 0x00ab:0673
  00ab:0663  LES BX,[BP + 0x10]
  00ab:0666  PUSH ES
  00ab:0667  PUSH BX
  00ab:0668  LES BX,[BP + -0xc]
  00ab:066b  PUSH ES
  00ab:066c  PUSH BX
  00ab:066d  CALL 0x00ab:042b
  00ab:0670  MOV word ptr [BP + -0x24],AX
  00ab:0673  CMP word ptr [BP + -0x24],0x2
  00ab:0677  JL 0x00ab:068b
  00ab:0679  LES BX,[BP + 0x10]
  00ab:067c  PUSH ES
  00ab:067d  PUSH BX
  00ab:067e  LES BX,[BP + 0xc]
  00ab:0681  PUSH ES
  00ab:0682  PUSH BX
  00ab:0683  CALLF 0x00af:021e
  00ab:0688  MOV word ptr [BP + -0x24],AX
  00ab:068b  CMP word ptr [BP + -0x24],-0x1
  00ab:068f  JG 0x00ab:06d2
  00ab:0691  LES AX,[BP + -0x1c]
  00ab:0694  MOV DI,ES
  00ab:0696  OR DI,AX
  00ab:0698  JZ 0x00ab:06a4
  00ab:069a  PUSH ES
  00ab:069b  PUSH AX
  00ab:069c  CALLF 0x01fa:0090
  00ab:06a1  MOV word ptr [BP + -0x26],AX
  00ab:06a4  LES BX,[BP + 0x10]
  00ab:06a7  PUSH ES
  00ab:06a8  PUSH BX
  00ab:06a9  LES BX,[BP + -0x14]
  00ab:06ac  PUSH ES
  00ab:06ad  PUSH BX
  00ab:06ae  LES BX,[BP + -0xc]
  00ab:06b1  PUSH ES
  00ab:06b2  PUSH BX
  00ab:06b3  CALLF 0x0160:00cb
  00ab:06b8  MOV word ptr [BP + -0x28],AX
  00ab:06bb  CMP word ptr [BP + -0x26],-0x1
  00ab:06bf  JG 0x00ab:06c4
  00ab:06c1  JMP 0x00ab:07b1
  00ab:06c4  MOV AX,word ptr [BP + -0x28]
  00ab:06c7  CMP AX,-0x1
  00ab:06ca  JLE 0x00ab:06cf
  00ab:06cc  JMP 0x00ab:07b6
  00ab:06cf  JMP 0x00ab:07b9
  00ab:06d2  MOV AL,0xff
  00ab:06d4  LES BX,[BP + 0xc]
  00ab:06d7  MOV byte ptr ES:[BX + 0x10],AL
  00ab:06db  MOV CX,0x0
  00ab:06de  MOV DX,CX
  00ab:06e0  LES BX,[BP + 0xc]
  00ab:06e3  MOV word ptr ES:[BX + 0xc],CX
  00ab:06e7  MOV word ptr ES:[BX + 0xe],DX
  00ab:06eb  LES BX,[BP + 0xc]
  00ab:06ee  MOV byte ptr ES:[BX + 0x10],AL
  00ab:06f2  LES AX,[BP + -0x8]
  00ab:06f5  PUSH ES
  00ab:06f6  LES BX,[BP + 0xc]
  00ab:06f9  MOV word ptr ES:[BX + 0x4],AX
  00ab:06fd  POP DX
  00ab:06fe  MOV word ptr ES:[BX + 0x6],DX
  00ab:0702  LES AX,[BP + -0xc]
  00ab:0705  PUSH ES
  00ab:0706  LES BX,[BP + 0xc]
  00ab:0709  MOV word ptr ES:[BX + 0x20],AX
  00ab:070d  POP DX
  00ab:070e  MOV word ptr ES:[BX + 0x22],DX
  00ab:0712  LES AX,[BP + -0x10]
  00ab:0715  PUSH ES
  00ab:0716  LES BX,[BP + 0xc]
  00ab:0719  MOV word ptr ES:[BX + 0x8],AX
  00ab:071d  POP DX
  00ab:071e  MOV word ptr ES:[BX + 0xa],DX
  00ab:0722  LES AX,[BP + -0x14]
  00ab:0725  PUSH ES
  00ab:0726  LES BX,[BP + 0xc]
  00ab:0729  MOV word ptr ES:[BX + 0x24],AX
  00ab:072d  POP DX
  00ab:072e  MOV word ptr ES:[BX + 0x26],DX
  00ab:0732  LES AX,[BP + -0xc]
  00ab:0735  PUSH ES
  00ab:0736  PUSH AX
  00ab:0737  MOV BX,AX
  00ab:0739  PUSH word ptr ES:[BX + 0x1]
  00ab:073d  CALLF 0x01e2:0002
  00ab:0742  MOV word ptr [BP + -0x18],BX
  00ab:0745  MOV word ptr [BP + -0x16],ES
  00ab:0748  MOV AX,word ptr ES:[BX + 0xa]
  00ab:074c  LES BX,[BP + 0x4]
  00ab:074f  MOV word ptr ES:[BX],AX
  00ab:0752  LES BX,[BP + -0x18]
  00ab:0755  MOV AX,word ptr ES:[BX + 0xc]
  00ab:0759  LES BX,[BP + 0x4]
  00ab:075c  MOV word ptr ES:[BX + 0x2],AX
  00ab:0760  LES BX,[BP + 0x10]
  00ab:0763  PUSH ES
  00ab:0764  PUSH BX
  00ab:0765  LES BX,[BP + -0x8]
  00ab:0768  PUSH ES
  00ab:0769  PUSH BX
  00ab:076a  MOV AX,0x0
  00ab:076d  PUSH AX
  00ab:076e  CALLF 0x0112:0002
  00ab:0773  LES BX,[BP + 0x10]
  00ab:0776  PUSH ES
  00ab:0777  PUSH BX
  00ab:0778  LES BX,[BP + -0x1c]
  00ab:077b  PUSH ES
  00ab:077c  PUSH BX
  00ab:077d  PUSH word ptr [BP + -0x22]
  00ab:0780  CALLF 0x0110:00b5
  00ab:0785  MOV word ptr [BP + -0x24],AX
  00ab:0788  LES BX,[BP + 0x10]
  00ab:078b  PUSH ES
  00ab:078c  PUSH BX
  00ab:078d  MOV AL,0x1
  00ab:078f  PUSH AX
  00ab:0790  PUSH AX
  00ab:0791  CALLF 0x006d:03e0
  00ab:0796  LES AX,[BP + -0x1c]
  00ab:0799  MOV DI,ES
  00ab:079b  OR DI,AX
  00ab:079d  JZ 0x00ab:07b6
  00ab:079f  PUSH ES
  00ab:07a0  PUSH AX
  00ab:07a1  CALLF 0x01fa:0090
  00ab:07a6  CMP AX,-0x1
  00ab:07a9  JG 0x00ab:07b6
  00ab:07ab  CMP word ptr [BP + -0x24],0x2
  00ab:07af  JL 0x00ab:07b6
  00ab:07b1  MOV AX,0xfeca
  00ab:07b4  JMP 0x00ab:07b9
  00ab:07b6  MOV AX,word ptr [BP + -0x24]
  00ab:07b9  MOV SP,BP
  00ab:07bb  POP BP
  00ab:07bc  RET 0x10

FUN_00ab_07bf:
  00ab:07bf  PUSH BP
  00ab:07c0  MOV BP,SP
  00ab:07c2  SUB SP,0x28
  00ab:07c5  LES BX,[BP + 0x10]
  00ab:07c8  LES BX,ES:[BX + 0x2]
  00ab:07cc  MOV word ptr [BP + -0x4],BX
  00ab:07cf  MOV word ptr [BP + -0x2],ES
  00ab:07d2  CMP byte ptr ES:[BX + 0x3],0x0
  00ab:07d7  JNZ 0x00ab:07df
  00ab:07d9  MOV byte ptr [BP + -0x27],0x3
  00ab:07dd  JMP 0x00ab:07e3
  00ab:07df  MOV byte ptr [BP + -0x27],0x4
  00ab:07e3  LES BX,[BP + 0xc]
  00ab:07e6  LES AX,ES:[BX + 0x20]
  00ab:07ea  MOV word ptr [BP + -0xc],AX
  00ab:07ed  MOV word ptr [BP + -0xa],ES
  00ab:07f0  MOV DI,ES
  00ab:07f2  OR DI,AX
  00ab:07f4  JZ 0x00ab:07fd
  00ab:07f6  MOV BX,AX
  00ab:07f8  MOV byte ptr ES:[BX + 0x5],0x0
  00ab:07fd  LES BX,[BP + 0x10]
  00ab:0800  PUSH ES
  00ab:0801  PUSH BX
  00ab:0802  LES BX,[BP + -0x4]
  00ab:0805  LEA AX,[BX + 0x20]
  00ab:0808  PUSH ES
  00ab:0809  PUSH AX
  00ab:080a  LES BX,[BP + -0x4]
  00ab:080d  PUSH word ptr ES:[BX + 0x28]
  00ab:0811  MOV AX,0x0
  00ab:0814  MOV DX,AX
  00ab:0816  PUSH DX
  00ab:0817  PUSH AX
  00ab:0818  LEA AX,[BP + -0x8]
  00ab:081b  PUSH SS
  00ab:081c  PUSH AX
  00ab:081d  LEA AX,[BP + -0x10]
  00ab:0820  PUSH SS
  00ab:0821  PUSH AX
  00ab:0822  PUSH word ptr [BP + -0x27]
  00ab:0825  CALLF 0x014c:0267
  00ab:082a  MOV word ptr [BP + -0x1e],AX
  00ab:082d  LES AX,[BP + -0xc]
  00ab:0830  MOV DI,ES
  00ab:0832  OR DI,AX
  00ab:0834  JZ 0x00ab:083f
  00ab:0836  MOV BX,AX
  00ab:0838  MOV AL,byte ptr [BP + -0x27]
  00ab:083b  MOV byte ptr ES:[BX + 0x5],AL
  00ab:083f  MOV AX,word ptr [BP + -0x1e]
  00ab:0842  CMP AX,-0x1
  00ab:0845  JLE 0x00ab:08a6
  00ab:0847  LES BX,[BP + -0x4]
  00ab:084a  CMP byte ptr ES:[BX],0xff
  00ab:084e  JNZ 0x00ab:0870
  00ab:0850  CMP byte ptr ES:[BX + 0x28],0x0
  00ab:0855  JNZ 0x00ab:0870
  00ab:0857  LES BX,[BP + 0x10]
  00ab:085a  PUSH ES
  00ab:085b  PUSH BX
  00ab:085c  LES BX,[BP + -0x8]
  00ab:085f  PUSH ES
  00ab:0860  PUSH BX
  00ab:0861  LES BX,[BP + -0x4]
  00ab:0864  LEA AX,[BX + 0x20]
  00ab:0867  PUSH ES
  00ab:0868  PUSH AX
  00ab:0869  CALLF 0x01d0:0002
  00ab:086e  JMP 0x00ab:0880
  00ab:0870  LES AX,[BP + -0x8]
  00ab:0873  PUSH ES
  00ab:0874  PUSH AX
  00ab:0875  MOV BX,AX
  00ab:0877  PUSH word ptr ES:[BX + 0x1]
  00ab:087b  CALLF 0x01e2:0002
  00ab:0880  MOV word ptr [BP + -0x14],BX
  00ab:0883  MOV word ptr [BP + -0x12],ES
  00ab:0886  MOV AX,word ptr [BP + -0x12]
  00ab:0889  OR AX,word ptr [BP + -0x14]
  00ab:088c  JNZ 0x00ab:0891
  00ab:088e  JMP 0x00ab:095e
  00ab:0891  LES BX,[BP + 0x10]
  00ab:0894  PUSH ES
  00ab:0895  PUSH BX
  00ab:0896  LES BX,[BP + 0xc]
  00ab:0899  PUSH ES
  00ab:089a  PUSH BX
  00ab:089b  CALLF 0x00af:021e
  00ab:08a0  MOV word ptr [BP + -0x1e],AX
  00ab:08a3  CMP AX,-0x1
  00ab:08a6  JG 0x00ab:08ab
  00ab:08a8  JMP 0x00ab:0aa4
  00ab:08ab  LES AX,[BP + -0x10]
  00ab:08ae  PUSH ES
  00ab:08af  LES BX,[BP + 0xc]
  00ab:08b2  MOV word ptr ES:[BX + 0x8],AX
  00ab:08b6  POP DX
  00ab:08b7  MOV word ptr ES:[BX + 0xa],DX
  00ab:08bb  LES AX,[BP + -0x8]
  00ab:08be  PUSH ES
  00ab:08bf  LES BX,[BP + 0xc]
  00ab:08c2  MOV word ptr ES:[BX + 0x4],AX
  00ab:08c6  POP DX
  00ab:08c7  MOV word ptr ES:[BX + 0x6],DX
  00ab:08cb  LES AX,[BP + -0x14]
  00ab:08ce  PUSH ES
  00ab:08cf  LES BX,[BP + 0xc]
  00ab:08d2  MOV word ptr ES:[BX + 0xc],AX
  00ab:08d6  POP DX
  00ab:08d7  MOV word ptr ES:[BX + 0xe],DX
  00ab:08db  LES BX,[BP + -0x14]
  00ab:08de  MOV CX,word ptr ES:[BX + 0x1]
  00ab:08e2  LES BX,[BP + 0xc]
  00ab:08e5  LES SI,ES:[BX + 0xc]
  00ab:08e9  PUSH ES
  00ab:08ea  LES DI,[BP + 0xc]
  00ab:08ed  LES DI,ES:[DI]
  00ab:08f0  PUSH DS
  00ab:08f1  MOV DS,word ptr [BP + -0x2a]
  00ab:08f4  CLD
  00ab:08f5  MOVSB.REP ES:DI,SI
  00ab:08f7  POP DS
  00ab:08f8  POP CX
  00ab:08f9  LES BX,[BP + -0x4]
  00ab:08fc  CMP byte ptr ES:[BX],0xff
  00ab:0900  JNZ 0x00ab:090f
  00ab:0902  LES BX,[BP + 0xc]
  00ab:0905  LES BX,ES:[BX]
  00ab:0908  PUSH ES
  00ab:0909  PUSH BX
  00ab:090a  CALLF 0x01ce:0002
  00ab:090f  MOV AL,0xff
  00ab:0911  LES BX,[BP + 0xc]
  00ab:0914  MOV byte ptr ES:[BX + 0x15],AL
  00ab:0918  LES BX,[BP + 0xc]
  00ab:091b  MOV byte ptr ES:[BX + 0x11],AL
  00ab:091f  LES BX,[BP + -0x14]
  00ab:0922  MOV AX,word ptr ES:[BX + 0xa]
  00ab:0926  LES BX,[BP + 0x4]
  00ab:0929  MOV word ptr ES:[BX],AX
  00ab:092c  LES BX,[BP + -0x14]
  00ab:092f  MOV AX,word ptr ES:[BX + 0xc]
  00ab:0933  LES BX,[BP + 0x4]
  00ab:0936  MOV word ptr ES:[BX + 0x2],AX
  00ab:093a  LES BX,[BP + 0xc]
  00ab:093d  LES BX,ES:[BX]
  00ab:0940  PUSH ES
  00ab:0941  PUSH BX
  00ab:0942  LES BX,[BP + 0x8]
  00ab:0945  PUSH ES
  00ab:0946  PUSH BX
  00ab:0947  LEA AX,[BP + -0x22]
  00ab:094a  PUSH SS
  00ab:094b  PUSH AX
  00ab:094c  LEA AX,[BP + -0x1c]
  00ab:094f  PUSH SS
  00ab:0950  PUSH AX
  00ab:0951  CALLF 0x00af:0587
  00ab:0956  MOV word ptr [BP + -0x1e],AX
  00ab:0959  CMP AX,-0x1
  00ab:095c  JG 0x00ab:0964
  00ab:095e  MOV AX,0xfeda
  00ab:0961  JMP 0x00ab:0aa4
  00ab:0964  LES BX,[BP + 0xc]
  00ab:0967  LES AX,ES:[BX]
  00ab:096a  MOV word ptr [BP + -0x14],AX
  00ab:096d  MOV word ptr [BP + -0x12],ES
  00ab:0970  LES BX,[BP + 0xc]
  00ab:0973  LES AX,ES:[BX + 0xc]
  00ab:0977  MOV word ptr [BP + -0x18],AX
  00ab:097a  MOV word ptr [BP + -0x16],ES
  00ab:097d  CMP byte ptr [BP + -0x27],0x3
  00ab:0981  JZ 0x00ab:09bc
  00ab:0983  LES BX,[BP + 0x10]
  00ab:0986  PUSH ES
  00ab:0987  PUSH BX
  00ab:0988  MOV AX,0x1e
  00ab:098b  PUSH DS
  00ab:098c  PUSH AX
  00ab:098d  MOV AL,0x57
  00ab:098f  PUSH AX
  00ab:0990  LEA AX,[BP + -0x24]
  00ab:0993  PUSH SS
  00ab:0994  PUSH AX
  00ab:0995  CALLF 0x0019:0239
  00ab:099a  MOV word ptr [BP + -0x1e],AX
  00ab:099d  LES BX,[BP + -0x14]
  00ab:09a0  PUSH ES
  00ab:09a1  PUSH BX
  00ab:09a2  PUSH word ptr [BP + -0x24]
  00ab:09a5  CALLF 0x0192:0002
  00ab:09aa  LES BX,[BP + -0x14]
  00ab:09ad  MOV word ptr ES:[BX + 0x7],AX
  00ab:09b1  LES BX,[BP + -0x18]
  00ab:09b4  MOV word ptr ES:[BX + 0x5],0x11
  00ab:09ba  JMP 0x00ab:09f3
  00ab:09bc  LES BX,[BP + 0x10]
  00ab:09bf  PUSH ES
  00ab:09c0  PUSH BX
  00ab:09c1  MOV AX,0x2d
  00ab:09c4  PUSH DS
  00ab:09c5  PUSH AX
  00ab:09c6  MOV AL,0x57
  00ab:09c8  PUSH AX
  00ab:09c9  LEA AX,[BP + -0x24]
  00ab:09cc  PUSH SS
  00ab:09cd  PUSH AX
  00ab:09ce  CALLF 0x0019:0239
  00ab:09d3  MOV word ptr [BP + -0x1e],AX
  00ab:09d6  LES BX,[BP + -0x14]
  00ab:09d9  PUSH ES
  00ab:09da  PUSH BX
  00ab:09db  PUSH word ptr [BP + -0x24]
  00ab:09de  CALLF 0x0192:0002
  00ab:09e3  LES BX,[BP + -0x14]
  00ab:09e6  MOV word ptr ES:[BX + 0x7],AX
  00ab:09ea  LES BX,[BP + -0x18]
  00ab:09ed  MOV word ptr ES:[BX + 0x5],0x9
  00ab:09f3  MOV AX,word ptr [BP + -0x1e]
  00ab:09f6  CMP AX,-0x1
  00ab:09f9  JG 0x00ab:09fe
  00ab:09fb  JMP 0x00ab:0aa4
  00ab:09fe  LES BX,[BP + 0x10]
  00ab:0a01  PUSH ES
  00ab:0a02  PUSH BX
  00ab:0a03  LES BX,[BP + 0xc]
  00ab:0a06  LES BX,ES:[BX + 0x4]
  00ab:0a0a  PUSH ES
  00ab:0a0b  PUSH BX
  00ab:0a0c  MOV AX,0x0
  00ab:0a0f  PUSH AX
  00ab:0a10  CALLF 0x0112:0002
  00ab:0a15  LES BX,[BP + -0x18]
  00ab:0a18  MOV AX,word ptr ES:[BX + 0x5]
  00ab:0a1c  MOV word ptr [BP + -0x26],AX
  00ab:0a1f  MOV word ptr ES:[BX + 0x5],0x0
  00ab:0a25  LES BX,[BP + 0x10]
  00ab:0a28  PUSH ES
  00ab:0a29  PUSH BX
  00ab:0a2a  LES BX,[BP + 0xc]
  00ab:0a2d  LES BX,ES:[BX + 0x4]
  00ab:0a31  PUSH ES
  00ab:0a32  PUSH BX
  00ab:0a33  MOV AX,0x7ffe
  00ab:0a36  PUSH AX
  00ab:0a37  CALLF 0x0112:0002
  00ab:0a3c  MOV AX,word ptr [BP + -0x26]
  00ab:0a3f  LES BX,[BP + -0x18]
  00ab:0a42  MOV word ptr ES:[BX + 0x5],AX
  00ab:0a46  LES BX,[BP + -0x18]
  00ab:0a49  PUSH ES
  00ab:0a4a  PUSH BX
  00ab:0a4b  MOV AL,0x0
  00ab:0a4d  PUSH AX
  00ab:0a4e  CALLF 0x01a0:0002
  00ab:0a53  LES BX,[BP + -0x18]
  00ab:0a56  MOV word ptr ES:[BX + 0x5],AX
  00ab:0a5a  CMP byte ptr [BP + -0x27],0x3
  00ab:0a5e  JNZ 0x00ab:0a6b
  00ab:0a60  LES BX,[BP + -0x14]
  00ab:0a63  MOV word ptr ES:[BX + 0x5],0x8
  00ab:0a69  JMP 0x00ab:0a74
  00ab:0a6b  LES BX,[BP + -0x14]
  00ab:0a6e  MOV word ptr ES:[BX + 0x5],0x10
  00ab:0a74  LES BX,[BP + 0x10]
  00ab:0a77  PUSH ES
  00ab:0a78  PUSH BX
  00ab:0a79  LES BX,[BP + 0xc]
  00ab:0a7c  PUSH ES
  00ab:0a7d  PUSH BX
  00ab:0a7e  CALLF 0x00af:0359
  00ab:0a83  LES BX,[BP + 0x10]
  00ab:0a86  PUSH ES
  00ab:0a87  PUSH BX
  00ab:0a88  MOV AL,0x0
  00ab:0a8a  PUSH AX
  00ab:0a8b  MOV AL,0x1
  00ab:0a8d  PUSH AX
  00ab:0a8e  CALLF 0x006d:03e0
  00ab:0a93  LES BX,[BP + 0x10]
  00ab:0a96  PUSH ES
  00ab:0a97  PUSH BX
  00ab:0a98  MOV AL,0x1
  00ab:0a9a  PUSH AX
  00ab:0a9b  PUSH AX
  00ab:0a9c  CALLF 0x006d:03e0
  00ab:0aa1  MOV AX,0x2
  00ab:0aa4  MOV SP,BP
  00ab:0aa6  POP BP
  00ab:0aa7  RET 0x10

FUN_00ab_0aaa:
  00ab:0aaa  PUSH BP
  00ab:0aab  MOV BP,SP
  00ab:0aad  SUB SP,0x8
  00ab:0ab0  LES BX,[BP + 0x8]
  00ab:0ab3  LES AX,ES:[BX + 0x24]
  00ab:0ab7  MOV word ptr [BP + -0x4],AX
  00ab:0aba  MOV word ptr [BP + -0x2],ES
  00ab:0abd  PUSH ES
  00ab:0abe  PUSH AX
  00ab:0abf  CALLF 0x0184:0002
  00ab:0ac4  LES BX,[BP + -0x4]
  00ab:0ac7  MOV SI,word ptr ES:[BX + 0x6]
  00ab:0acb  CMP byte ptr ES:[BX + SI + 0x8],0x47
  00ab:0ad0  JNZ 0x00ab:0b00
  00ab:0ad2  LES BX,[BP + 0x8]
  00ab:0ad5  LES AX,ES:[BX + 0x2]
  00ab:0ad9  MOV word ptr [BP + -0x8],AX
  00ab:0adc  MOV word ptr [BP + -0x6],ES
  00ab:0adf  LES BX,[BP + 0x8]
  00ab:0ae2  PUSH ES
  00ab:0ae3  PUSH BX
  00ab:0ae4  LES BX,[BP + 0x4]
  00ab:0ae7  PUSH ES
  00ab:0ae8  PUSH BX
  00ab:0ae9  LES BX,[BP + -0x8]
  00ab:0aec  LEA AX,[BX + 0x18]
  00ab:0aef  PUSH ES
  00ab:0af0  PUSH AX
  00ab:0af1  LES BX,[BP + -0x8]
  00ab:0af4  LEA AX,[BX + 0x1c]
  00ab:0af7  PUSH ES
  00ab:0af8  PUSH AX
  00ab:0af9  CALLF 0x00b3:10d5
  00ab:0afe  JMP 0x00ab:0b6c
  00ab:0b00  LES BX,[BP + -0x4]
  00ab:0b03  MOV SI,word ptr ES:[BX + 0x6]
  00ab:0b07  CMP byte ptr ES:[BX + SI + 0x8],0x44
  00ab:0b0c  JNZ 0x00ab:0b18
  00ab:0b0e  LES BX,[BP + 0x4]
  00ab:0b11  MOV byte ptr ES:[BX + 0x14],0xff
  00ab:0b16  JMP 0x00ab:0b69
  00ab:0b18  LES BX,[BP + 0x4]
  00ab:0b1b  MOV byte ptr ES:[BX + 0x16],0xff
  00ab:0b20  LES BX,[BP + -0x4]
  00ab:0b23  MOV SI,word ptr ES:[BX + 0x6]
  00ab:0b27  CMP byte ptr ES:[BX + SI + 0x8],0x49
  00ab:0b2c  JNZ 0x00ab:0b39
  00ab:0b2e  LES BX,[BP + 0x4]
  00ab:0b31  MOV word ptr ES:[BX + 0x17],0x0
  00ab:0b37  JMP 0x00ab:0b69
  00ab:0b39  LES BX,[BP + -0x4]
  00ab:0b3c  MOV SI,word ptr ES:[BX + 0x6]
  00ab:0b40  CMP byte ptr ES:[BX + SI + 0x8],0x4f
  00ab:0b45  JNZ 0x00ab:0b52
  00ab:0b47  LES BX,[BP + 0x4]
  00ab:0b4a  MOV word ptr ES:[BX + 0x17],0x1
  00ab:0b50  JMP 0x00ab:0b69
  00ab:0b52  LES BX,[BP + -0x4]
  00ab:0b55  MOV SI,word ptr ES:[BX + 0x6]
  00ab:0b59  CMP byte ptr ES:[BX + SI + 0x8],0x42
  00ab:0b5e  JNZ 0x00ab:0b6e
  00ab:0b60  LES BX,[BP + 0x4]
  00ab:0b63  MOV word ptr ES:[BX + 0x17],0x3
  00ab:0b69  MOV AX,0x2
  00ab:0b6c  JMP 0x00ab:0b93
  00ab:0b6e  LES BX,[BP + -0x4]
  00ab:0b71  MOV SI,word ptr ES:[BX + 0x6]
  00ab:0b75  CMP byte ptr ES:[BX + SI + 0x8],0x54
  00ab:0b7a  JNZ 0x00ab:0b88
  00ab:0b7c  MOV AX,0x2
  00ab:0b7f  LES BX,[BP + 0x4]
  00ab:0b82  MOV word ptr ES:[BX + 0x17],AX
  00ab:0b86  JMP 0x00ab:0b93
  00ab:0b88  LES BX,[BP + 0x4]
  00ab:0b8b  MOV byte ptr ES:[BX + 0x16],0x0
  00ab:0b90  MOV AX,0xfebe
  00ab:0b93  MOV SP,BP
  00ab:0b95  POP BP
  00ab:0b96  RET 0x8

DEWIRE_13_DEC_84_0b99:
  00ab:0b99  PUSH DS
  00ab:0b9a  MOV DS,word ptr CS:[0x0]
  00ab:0b9f  PUSH BP
  00ab:0ba0  MOV BP,SP
  00ab:0ba2  SUB SP,0x64
  00ab:0ba5  LES BX,[BP + 0x8]
  00ab:0ba8  LES AX,ES:[BX + 0x2]
  00ab:0bac  MOV word ptr [BP + -0x4],AX
  00ab:0baf  MOV word ptr [BP + -0x2],ES
  00ab:0bb2  LES BX,[BP + 0x8]
  00ab:0bb5  PUSH ES
  00ab:0bb6  PUSH BX
  00ab:0bb7  MOV AX,0x3c
  00ab:0bba  PUSH DS
  00ab:0bbb  PUSH AX
  00ab:0bbc  MOV AL,0x50
  00ab:0bbe  PUSH AX
  00ab:0bbf  LEA AX,[BP + -0x14]
  00ab:0bc2  PUSH SS
  00ab:0bc3  PUSH AX
  00ab:0bc4  CALLF 0x0019:0239
  00ab:0bc9  MOV word ptr [BP + -0x1a],AX
  00ab:0bcc  CMP AX,-0x1
  00ab:0bcf  JG 0x00ab:0bd4
  00ab:0bd1  JMP 0x00ab:0c6b
  00ab:0bd4  LES BX,[BP + -0x4]
  00ab:0bd7  CMP byte ptr ES:[BX + 0x3],0x0
  00ab:0bdc  MOV AL,0xff
  00ab:0bde  JZ 0x00ab:0be1
  00ab:0be0  INC AX
  00ab:0be1  MOV byte ptr [BP + -0x63],AL
  00ab:0be4  LEA AX,[BX + 0x14]
  00ab:0be7  MOV word ptr [BP + -0x18],AX
  00ab:0bea  MOV word ptr [BP + -0x16],ES
  00ab:0bed  LES BX,[BP + -0x4]
  00ab:0bf0  LEA AX,[BX + 0x1c]
  00ab:0bf3  MOV word ptr [BP + -0x10],AX
  00ab:0bf6  MOV word ptr [BP + -0xe],ES
  00ab:0bf9  LES BX,[BP + -0x4]
  00ab:0bfc  LEA AX,[BX + 0x18]
  00ab:0bff  MOV word ptr [BP + -0xc],AX
  00ab:0c02  MOV word ptr [BP + -0xa],ES
  00ab:0c05  LES BX,[BP + 0x8]
  00ab:0c08  PUSH ES
  00ab:0c09  PUSH BX
  00ab:0c0a  LEA AX,[BP + -0x62]
  00ab:0c0d  PUSH SS
  00ab:0c0e  PUSH AX
  00ab:0c0f  CALLF 0x00af:010e
  00ab:0c14  LES BX,[BP + -0x18]
  00ab:0c17  MOV AX,word ptr ES:[BX]
  00ab:0c1a  LES BX,[BP + -0xc]
  00ab:0c1d  MOV word ptr ES:[BX],AX
  00ab:0c20  LES BX,[BP + -0x10]
  00ab:0c23  MOV word ptr ES:[BX],AX
  00ab:0c26  LES BX,[BP + -0x18]
  00ab:0c29  MOV AX,word ptr ES:[BX + 0x2]
  00ab:0c2d  LES BX,[BP + -0xc]
  00ab:0c30  MOV word ptr ES:[BX + 0x2],AX
  00ab:0c34  LES BX,[BP + -0x10]
  00ab:0c37  MOV word ptr ES:[BX + 0x2],AX
  00ab:0c3b  LES BX,[BP + 0x8]
  00ab:0c3e  PUSH ES
  00ab:0c3f  PUSH BX
  00ab:0c40  MOV AL,0x1
  00ab:0c42  PUSH AX
  00ab:0c43  PUSH AX
  00ab:0c44  CALLF 0x006d:03e0
  00ab:0c49  LES BX,[BP + 0x8]
  00ab:0c4c  PUSH ES
  00ab:0c4d  PUSH BX
  00ab:0c4e  LES BX,[BP + -0x62]
  00ab:0c51  PUSH ES
  00ab:0c52  PUSH BX
  00ab:0c53  LES BX,[BP + -0x10]
  00ab:0c56  PUSH ES
  00ab:0c57  PUSH BX
  00ab:0c58  PUSH word ptr [BP + -0x63]
  00ab:0c5b  CALLF 0x00af:0002
  00ab:0c60  MOV word ptr [BP + -0x1a],AX
  00ab:0c63  CMP AX,-0x1
  00ab:0c66  JLE 0x00ab:0c6b
  00ab:0c68  JMP 0x00ab:0d86
  00ab:0c6b  LES BX,[BP + 0x8]
  00ab:0c6e  PUSH ES
  00ab:0c6f  PUSH BX
  00ab:0c70  PUSH AX
  00ab:0c71  CALLF 0x0182:0002
  00ab:0c76  JMP 0x00ab:0d3c
  00ab:0c91  LES BX,[BP + 0x8]
  00ab:0c94  PUSH ES
  00ab:0c95  PUSH BX
  00ab:0c96  LEA AX,[BP + -0x62]
  00ab:0c99  PUSH SS
  00ab:0c9a  PUSH AX
  00ab:0c9b  LES BX,[BP + -0xc]
  00ab:0c9e  PUSH ES
  00ab:0c9f  PUSH BX
  00ab:0ca0  LES BX,[BP + -0x10]
  00ab:0ca3  PUSH ES
  00ab:0ca4  PUSH BX
  00ab:0ca5  CALLF 0x00af:07f1
  00ab:0caa  JMP 0x00ab:0cdc
  00ab:0cac  LES BX,[BP + 0x8]
  00ab:0caf  PUSH ES
  00ab:0cb0  PUSH BX
  00ab:0cb1  LEA AX,[BP + -0x62]
  00ab:0cb4  PUSH SS
  00ab:0cb5  PUSH AX
  00ab:0cb6  LES BX,[BP + -0x10]
  00ab:0cb9  PUSH ES
  00ab:0cba  PUSH BX
  00ab:0cbb  LES BX,[BP + -0xc]
  00ab:0cbe  PUSH ES
  00ab:0cbf  PUSH BX
  00ab:0cc0  CALL 0x00ab:016f
  00ab:0cc3  JMP 0x00ab:0d2d
  00ab:0cc5  LES BX,[BP + 0x8]
  00ab:0cc8  PUSH ES
  00ab:0cc9  PUSH BX
  00ab:0cca  LEA AX,[BP + -0x62]
  00ab:0ccd  PUSH SS
  00ab:0cce  PUSH AX
  00ab:0ccf  LES BX,[BP + -0xc]
  00ab:0cd2  PUSH ES
  00ab:0cd3  PUSH BX
  00ab:0cd4  LES BX,[BP + -0x10]
  00ab:0cd7  PUSH ES
  00ab:0cd8  PUSH BX
  00ab:0cd9  CALL 0x00ab:0537
  00ab:0cdc  JMP 0x00ab:0cc3
  00ab:0cde  MOV AL,byte ptr [BP + -0x52]
  00ab:0ce1  RCR AL,0x1
  00ab:0ce3  JNC 0x00ab:0cf5
  00ab:0ce5  LES BX,[BP + 0x8]
  00ab:0ce8  PUSH ES
  00ab:0ce9  PUSH BX
  00ab:0cea  LES BX,[BP + -0x42]
  00ab:0ced  PUSH ES
  00ab:0cee  PUSH BX
  00ab:0cef  CALL 0x00ab:04dd
  00ab:0cf2  MOV word ptr [BP + -0x1a],AX
  00ab:0cf5  LES BX,[BP + 0x8]
  00ab:0cf8  PUSH ES
  00ab:0cf9  PUSH BX
  00ab:0cfa  LEA AX,[BP + -0x62]
  00ab:0cfd  PUSH SS
  00ab:0cfe  PUSH AX
  00ab:0cff  CALLF 0x00ad:0be2
  00ab:0d04  MOV word ptr [BP + -0x1a],AX
  00ab:0d07  CMP AX,0x2
  00ab:0d0a  JGE 0x00ab:0d3c
  00ab:0d0c  MOV AL,byte ptr [BP + -0x52]
  00ab:0d0f  RCR AL,0x1
  00ab:0d11  JNC 0x00ab:0d73
  00ab:0d13  LES BX,[BP + 0x8]
  00ab:0d16  PUSH ES
  00ab:0d17  PUSH BX
  00ab:0d18  PUSH word ptr [BP + -0x1a]
  00ab:0d1b  CALLF 0x0182:0002
  00ab:0d20  LES BX,[BP + 0x8]
  00ab:0d23  PUSH ES
  00ab:0d24  PUSH BX
  00ab:0d25  LES BX,[BP + -0x42]
  00ab:0d28  PUSH ES
  00ab:0d29  PUSH BX
  00ab:0d2a  CALL 0x00ab:042b
  00ab:0d2d  JMP 0x00ab:0d69
  00ab:0d2f  LES BX,[BP + 0x8]
  00ab:0d32  PUSH ES
  00ab:0d33  PUSH BX
  00ab:0d34  LEA AX,[BP + -0x62]
  00ab:0d37  PUSH SS
  00ab:0d38  PUSH AX
  00ab:0d39  CALL 0x00ab:0313
  00ab:0d3c  MOV SP,BP
  00ab:0d3e  POP BP
  00ab:0d3f  POP DS
  00ab:0d40  RETF 0x4
  00ab:0d43  LES BX,[BP + 0x8]
  00ab:0d46  PUSH ES
  00ab:0d47  PUSH BX
  00ab:0d48  LEA AX,[BP + -0x62]
  00ab:0d4b  PUSH SS
  00ab:0d4c  PUSH AX
  00ab:0d4d  LES BX,[BP + -0xc]
  00ab:0d50  PUSH ES
  00ab:0d51  PUSH BX
  00ab:0d52  LES BX,[BP + -0x10]
  00ab:0d55  PUSH ES
  00ab:0d56  PUSH BX
  00ab:0d57  CALL 0x00ab:07bf
  00ab:0d5a  JMP 0x00ab:0d69
  00ab:0d5c  LES BX,[BP + 0x8]
  00ab:0d5f  PUSH ES
  00ab:0d60  PUSH BX
  00ab:0d61  LEA AX,[BP + -0x62]
  00ab:0d64  PUSH SS
  00ab:0d65  PUSH AX
  00ab:0d66  CALL 0x00ab:0aaa
  00ab:0d69  MOV word ptr [BP + -0x1a],AX
  00ab:0d6c  JMP 0x00ab:0d73
  00ab:0d6e  MOV word ptr [BP + -0x1a],0xfef9
  00ab:0d73  MOV AX,word ptr [BP + -0x1a]
  00ab:0d76  CMP AX,-0x1
  00ab:0d79  JG 0x00ab:0d86
  00ab:0d7b  LES BX,[BP + 0x8]
  00ab:0d7e  PUSH ES
  00ab:0d7f  PUSH BX
  00ab:0d80  PUSH AX
  00ab:0d81  CALLF 0x0182:0002
  00ab:0d86  LES BX,[BP + 0x8]
  00ab:0d89  PUSH ES
  00ab:0d8a  PUSH BX
  00ab:0d8b  CALLF 0x004b:0a1c
  00ab:0d90  MOV AH,0x0
  00ab:0d92  SHL AX,0x1
  00ab:0d94  MOV BX,AX
  00ab:0d96  JMP word ptr CS:[BX + 0xc79]
