
caseD_b:
  007f:0002  PUSH BP
  007f:0003  MOV BP,SP
  007f:0005  SUB SP,0x6
  007f:0008  MOV AX,[0x1c]
  007f:000b  OR AX,word ptr [0x1a]
  007f:000f  JZ 0x007f:0016
  007f:0011  CMP word ptr [0x18],0x0
  007f:0016  JNZ 0x007f:001b
  007f:0018  JMP 0x007f:00c6
  007f:001b  MOV word ptr [BP + -0x2],0x0
  007f:0020  MOV AX,[0x18]
  007f:0023  DEC AX
  007f:0024  MOV CX,word ptr [BP + -0x2]
  007f:0027  CMP AX,CX
  007f:0029  JC 0x007f:0096
  007f:002b  SHL CX,0x1
  007f:002d  SHL CX,0x1
  007f:002f  MOV SI,CX
  007f:0031  LES BX,[0x1a]
  007f:0035  LES AX,ES:[BX + SI]
  007f:0038  MOV word ptr [BP + -0x6],AX
  007f:003b  MOV word ptr [BP + -0x4],ES
  007f:003e  MOV DI,ES
  007f:0040  OR DI,AX
  007f:0042  JZ 0x007f:0091
  007f:0044  LES BX,[BP + 0x4]
  007f:0047  PUSH ES
  007f:0048  PUSH BX
  007f:0049  MOV AX,0x0
  007f:004c  MOV DX,AX
  007f:004e  PUSH DX
  007f:004f  PUSH AX
  007f:0050  LES BX,[BP + -0x6]
  007f:0053  PUSH ES
  007f:0054  PUSH BX
  007f:0055  MOV AL,0x0
  007f:0057  PUSH AX
  007f:0058  CALLF 0x0106:0002
  007f:005d  LES BX,[BP + -0x6]
  007f:0060  PUSH ES
  007f:0061  PUSH BX
  007f:0062  CALLF 0x01fa:0090
  007f:0067  CMP AX,-0x1
  007f:006a  JG 0x007f:007a
  007f:006c  LES BX,[BP + 0x4]
  007f:006f  PUSH ES
  007f:0070  PUSH BX
  007f:0071  MOV AX,0xfeca
  007f:0074  PUSH AX
  007f:0075  CALLF 0x0182:0002
  007f:007a  MOV SI,word ptr [BP + -0x2]
  007f:007d  SHL SI,0x1
  007f:007f  SHL SI,0x1
  007f:0081  MOV AX,0x0
  007f:0084  MOV DX,AX
  007f:0086  LES BX,[0x1a]
  007f:008a  MOV word ptr ES:[BX + SI],AX
  007f:008d  MOV word ptr ES:[BX + SI + 0x2],DX
  007f:0091  INC word ptr [BP + -0x2]
  007f:0094  JNZ 0x007f:0020
  007f:0096  LES BX,[0x1a]
  007f:009a  PUSH ES
  007f:009b  PUSH BX
  007f:009c  CALLF 0x01fa:0090
  007f:00a1  CMP AX,-0x1
  007f:00a4  JG 0x007f:00b4
  007f:00a6  LES BX,[BP + 0x4]
  007f:00a9  PUSH ES
  007f:00aa  PUSH BX
  007f:00ab  MOV AX,0xfeca
  007f:00ae  PUSH AX
  007f:00af  CALLF 0x0182:0002
  007f:00b4  MOV AX,0x0
  007f:00b7  MOV DX,AX
  007f:00b9  MOV [0x1a],AX
  007f:00bc  MOV word ptr [0x1c],DX
  007f:00c0  MOV word ptr [0x18],0x0
  007f:00c6  MOV SP,BP
  007f:00c8  POP BP
  007f:00c9  RET 0x4

FUN_007f_00cc:
  007f:00cc  PUSH BP
  007f:00cd  MOV BP,SP
  007f:00cf  SUB SP,0x12
  007f:00d2  LEA AX,[BP + -0xe]
  007f:00d5  PUSH SS
  007f:00d6  PUSH AX
  007f:00d7  MOV AX,0x0
  007f:00da  PUSH AX
  007f:00db  MOV AX,0x18
  007f:00de  PUSH AX
  007f:00df  MOV AX,0x0
  007f:00e2  PUSH AX
  007f:00e3  CALLF 0x01fa:0087
  007f:00e8  CMP AX,-0x1
  007f:00eb  JLE 0x007f:0122
  007f:00ed  MOV SI,0x0
  007f:00f0  LES DI,[BP + -0xe]
  007f:00f3  MOV CX,0x18
  007f:00f6  CLD
  007f:00f7  MOVSB.REP ES:DI,SI
  007f:00f9  MOV AX,[0x1c]
  007f:00fc  OR AX,word ptr [0x1a]
  007f:0100  JZ 0x007f:0109
  007f:0102  CMP word ptr [0x18],0x0
  007f:0107  JNZ 0x007f:014c
  007f:0109  LEA AX,[BP + -0x4]
  007f:010c  PUSH SS
  007f:010d  PUSH AX
  007f:010e  MOV AX,0x0
  007f:0111  PUSH AX
  007f:0112  MOV AX,0x4
  007f:0115  PUSH AX
  007f:0116  MOV AX,0x0
  007f:0119  PUSH AX
  007f:011a  CALLF 0x01fa:0087
  007f:011f  CMP AX,-0x1
  007f:0122  JG 0x007f:0127
  007f:0124  JMP 0x007f:01c7
  007f:0127  MOV word ptr [0x18],0x1
  007f:012d  LES AX,[BP + -0x4]
  007f:0130  MOV [0x1a],AX
  007f:0133  MOV word ptr [0x1c],ES
  007f:0137  MOV BX,AX
  007f:0139  PUSH ES
  007f:013a  LES AX,[BP + -0xe]
  007f:013d  PUSH ES
  007f:013e  MOV ES,word ptr [BP + -0x14]
  007f:0141  MOV word ptr ES:[BX],AX
  007f:0144  POP DX
  007f:0145  MOV word ptr ES:[BX + 0x2],DX
  007f:0149  JMP 0x007f:0231
  007f:014c  MOV AX,0x0
  007f:014f  MOV word ptr [BP + -0xa],AX
  007f:0152  MOV byte ptr [BP + -0x11],AL
  007f:0155  MOV AX,word ptr [BP + -0xa]
  007f:0158  CMP AX,word ptr [0x18]
  007f:015c  JNC 0x007f:0192
  007f:015e  MOV CL,byte ptr [BP + -0x11]
  007f:0161  RCR CL,0x1
  007f:0163  JC 0x007f:0192
  007f:0165  SHL AX,0x1
  007f:0167  SHL AX,0x1
  007f:0169  MOV SI,AX
  007f:016b  LES BX,[0x1a]
  007f:016f  MOV DI,word ptr ES:[BX + SI + 0x2]
  007f:0173  OR DI,word ptr ES:[BX + SI]
  007f:0176  JNZ 0x007f:018d
  007f:0178  PUSH ES
  007f:0179  LES AX,[BP + -0xe]
  007f:017c  PUSH ES
  007f:017d  MOV ES,word ptr [BP + -0x14]
  007f:0180  MOV word ptr ES:[BX + SI],AX
  007f:0183  POP DX
  007f:0184  MOV word ptr ES:[BX + SI + 0x2],DX
  007f:0188  MOV byte ptr [BP + -0x11],0xff
  007f:018c  POP CX
  007f:018d  INC word ptr [BP + -0xa]
  007f:0190  JMP 0x007f:0155
  007f:0192  MOV AL,byte ptr [BP + -0x11]
  007f:0195  RCR AL,0x1
  007f:0197  JNC 0x007f:019c
  007f:0199  JMP 0x007f:0232
  007f:019c  MOV AX,[0x18]
  007f:019f  SHL AX,0x1
  007f:01a1  SHL AX,0x1
  007f:01a3  MOV DX,0x0
  007f:01a6  MOV word ptr [BP + -0x8],AX
  007f:01a9  MOV word ptr [BP + -0x6],DX
  007f:01ac  LEA CX,[BP + -0x4]
  007f:01af  PUSH SS
  007f:01b0  PUSH CX
  007f:01b1  ADD AX,0x4
  007f:01b4  ADC DX,0x0
  007f:01b7  PUSH DX
  007f:01b8  PUSH AX
  007f:01b9  MOV AX,0x0
  007f:01bc  PUSH AX
  007f:01bd  CALLF 0x01fa:0087
  007f:01c2  CMP AX,-0x1
  007f:01c5  JG 0x007f:01d7
  007f:01c7  LES BX,[BP + 0x4]
  007f:01ca  PUSH ES
  007f:01cb  PUSH BX
  007f:01cc  MOV AX,0xfe87
  007f:01cf  PUSH AX
  007f:01d0  CALLF 0x0182:0002
  007f:01d5  JMP 0x007f:024b
  007f:01d7  LES SI,[0x1a]
  007f:01db  PUSH ES
  007f:01dc  LES DI,[BP + -0x4]
  007f:01df  MOV CX,word ptr [BP + -0x8]
  007f:01e2  PUSH DS
  007f:01e3  MOV DS,word ptr [BP + -0x14]
  007f:01e6  CLD
  007f:01e7  MOVSB.REP ES:DI,SI
  007f:01e9  POP DS
  007f:01ea  POP CX
  007f:01eb  LES BX,[0x1a]
  007f:01ef  PUSH ES
  007f:01f0  PUSH BX
  007f:01f1  CALLF 0x01fa:0090
  007f:01f6  CMP AX,-0x1
  007f:01f9  JG 0x007f:0209
  007f:01fb  LES BX,[BP + 0x4]
  007f:01fe  PUSH ES
  007f:01ff  PUSH BX
  007f:0200  MOV AX,0xfeca
  007f:0203  PUSH AX
  007f:0204  CALLF 0x0182:0002
  007f:0209  LES AX,[BP + -0x4]
  007f:020c  MOV [0x1a],AX
  007f:020f  MOV word ptr [0x1c],ES
  007f:0213  MOV SI,word ptr [0x18]
  007f:0217  SHL SI,0x1
  007f:0219  SHL SI,0x1
  007f:021b  MOV BX,AX
  007f:021d  PUSH ES
  007f:021e  LES AX,[BP + -0xe]
  007f:0221  PUSH ES
  007f:0222  MOV ES,word ptr [BP + -0x14]
  007f:0225  MOV word ptr ES:[BX + SI],AX
  007f:0228  POP DX
  007f:0229  MOV word ptr ES:[BX + SI + 0x2],DX
  007f:022d  INC word ptr [0x18]
  007f:0231  POP CX
  007f:0232  LES BX,[BP + 0x4]
  007f:0235  PUSH ES
  007f:0236  PUSH BX
  007f:0237  MOV AX,0x0
  007f:023a  MOV DX,AX
  007f:023c  PUSH DX
  007f:023d  PUSH AX
  007f:023e  LES BX,[BP + -0xe]
  007f:0241  PUSH ES
  007f:0242  PUSH BX
  007f:0243  MOV AL,0x0
  007f:0245  PUSH AX
  007f:0246  CALLF 0x0108:0002
  007f:024b  MOV SP,BP
  007f:024d  POP BP
  007f:024e  RET 0x4

FUN_007f_0251:
  007f:0251  PUSH BP
  007f:0252  MOV BP,SP
  007f:0254  SUB SP,0x6
  007f:0257  MOV AX,[0x1c]
  007f:025a  OR AX,word ptr [0x1a]
  007f:025e  JZ 0x007f:0265
  007f:0260  CMP word ptr [0x18],0x0
  007f:0265  JNZ 0x007f:026a
  007f:0267  JMP 0x007f:0300
  007f:026a  MOV word ptr [BP + -0x2],0x0
  007f:026f  MOV AX,[0x18]
  007f:0272  DEC AX
  007f:0273  MOV CX,word ptr [BP + -0x2]
  007f:0276  CMP AX,CX
  007f:0278  JC 0x007f:02f6
  007f:027a  SHL CX,0x1
  007f:027c  SHL CX,0x1
  007f:027e  MOV SI,CX
  007f:0280  LES BX,[0x1a]
  007f:0284  LES AX,ES:[BX + SI]
  007f:0287  MOV word ptr [BP + -0x6],AX
  007f:028a  MOV word ptr [BP + -0x4],ES
  007f:028d  MOV DI,ES
  007f:028f  OR DI,AX
  007f:0291  JZ 0x007f:02f8
  007f:0293  MOV BX,AX
  007f:0295  MOV CX,word ptr ES:[BX + 0xa]
  007f:0299  CMP CX,word ptr [0xa]
  007f:029d  JNZ 0x007f:02f8
  007f:029f  MOV CX,word ptr ES:[BX + 0xc]
  007f:02a3  CMP CX,word ptr [0xc]
  007f:02a7  JNZ 0x007f:02f8
  007f:02a9  LES BX,[BP + 0x4]
  007f:02ac  PUSH ES
  007f:02ad  PUSH BX
  007f:02ae  MOV AX,0x0
  007f:02b1  MOV DX,AX
  007f:02b3  PUSH DX
  007f:02b4  PUSH AX
  007f:02b5  LES BX,[BP + -0x6]
  007f:02b8  PUSH ES
  007f:02b9  PUSH BX
  007f:02ba  MOV AL,0x0
  007f:02bc  PUSH AX
  007f:02bd  CALLF 0x0106:0002
  007f:02c2  LES BX,[BP + -0x6]
  007f:02c5  PUSH ES
  007f:02c6  PUSH BX
  007f:02c7  CALLF 0x01fa:0090
  007f:02cc  CMP AX,-0x1
  007f:02cf  JG 0x007f:02df
  007f:02d1  LES BX,[BP + 0x4]
  007f:02d4  PUSH ES
  007f:02d5  PUSH BX
  007f:02d6  MOV AX,0xfeca
  007f:02d9  PUSH AX
  007f:02da  CALLF 0x0182:0002
  007f:02df  MOV SI,word ptr [BP + -0x2]
  007f:02e2  SHL SI,0x1
  007f:02e4  SHL SI,0x1
  007f:02e6  MOV AX,0x0
  007f:02e9  MOV DX,AX
  007f:02eb  LES BX,[0x1a]
  007f:02ef  MOV word ptr ES:[BX + SI],AX
  007f:02f2  MOV word ptr ES:[BX + SI + 0x2],DX
  007f:02f6  JMP 0x007f:0300
  007f:02f8  INC word ptr [BP + -0x2]
  007f:02fb  JZ 0x007f:0300
  007f:02fd  JMP 0x007f:026f
  007f:0300  MOV SP,BP
  007f:0302  POP BP
  007f:0303  RET 0x4

DEROUC_11_MAY_84_0306:
  007f:0306  PUSH DS
  007f:0307  MOV DS,word ptr CS:[0x0]
  007f:030c  PUSH BP
  007f:030d  MOV BP,SP
  007f:030f  SUB SP,0xc
  007f:0312  MOV AL,0x0
  007f:0314  LES DI,[BP + 0x8]
  007f:0317  MOV CX,0x3e
  007f:031a  CLD
  007f:031b  STOSB.REP ES:DI
  007f:031d  MOV AX,0x170
  007f:0320  MOV word ptr [BP + -0xa],AX
  007f:0323  LES BX,[BP + 0x8]
  007f:0326  PUSH ES
  007f:0327  PUSH BX
  007f:0328  MOV DX,0x0
  007f:032b  PUSH DX
  007f:032c  PUSH AX
  007f:032d  MOV AX,0x0
  007f:0330  PUSH AX
  007f:0331  CALLF 0x01fa:0087
  007f:0336  MOV word ptr [BP + -0xc],AX
  007f:0339  CMP AX,-0x1
  007f:033c  JLE 0x007f:03b9
  007f:033e  LES BX,[BP + 0x8]
  007f:0341  LES BX,ES:[BX]
  007f:0344  PUSH ES
  007f:0345  PUSH BX
  007f:0346  MOV AX,0x1c
  007f:0349  PUSH AX
  007f:034a  MOV AX,0x4
  007f:034d  PUSH AX
  007f:034e  MOV AX,0xa
  007f:0351  PUSH AX
  007f:0352  PUSH AX
  007f:0353  MOV AX,0x64
  007f:0356  PUSH AX
  007f:0357  CALLF 0x01b2:0002
  007f:035c  MOV word ptr [BP + -0xc],AX
  007f:035f  CMP AX,-0x1
  007f:0362  JLE 0x007f:03a9
  007f:0364  LES BX,[BP + 0x8]
  007f:0367  LES BX,ES:[BX]
  007f:036a  PUSH ES
  007f:036b  PUSH BX
  007f:036c  MOV AX,0x14
  007f:036f  PUSH AX
  007f:0370  CALLF 0x01e2:0002
  007f:0375  PUSH ES
  007f:0376  LES SI,[BP + 0x8]
  007f:0379  MOV word ptr ES:[SI + 0x4],BX
  007f:037d  POP DX
  007f:037e  MOV word ptr ES:[SI + 0x6],DX
  007f:0382  LES BX,[BP + 0x8]
  007f:0385  LES BX,ES:[BX + 0x4]
  007f:0389  PUSH ES
  007f:038a  PUSH BX
  007f:038b  MOV AX,0x1c
  007f:038e  PUSH AX
  007f:038f  MOV AX,0x4
  007f:0392  PUSH AX
  007f:0393  MOV AX,0xa
  007f:0396  PUSH AX
  007f:0397  PUSH AX
  007f:0398  MOV AX,0x64
  007f:039b  PUSH AX
  007f:039c  CALLF 0x01b2:0002
  007f:03a1  MOV word ptr [BP + -0xc],AX
  007f:03a4  CMP AX,-0x1
  007f:03a7  JG 0x007f:03bc
  007f:03a9  LES BX,[BP + 0xc]
  007f:03ac  PUSH ES
  007f:03ad  PUSH BX
  007f:03ae  LES BX,[BP + 0x8]
  007f:03b1  PUSH ES
  007f:03b2  PUSH BX
  007f:03b3  PUSH AX
  007f:03b4  CALLF 0x007f:052d
  007f:03b9  JMP 0x007f:0526
  007f:03bc  LES BX,[BP + 0x8]
  007f:03bf  LES BX,ES:[BX]
  007f:03c2  PUSH ES
  007f:03c3  PUSH BX
  007f:03c4  CALLF 0x01be:0002
  007f:03c9  LES BX,[BP + 0x8]
  007f:03cc  LES BX,ES:[BX + 0x4]
  007f:03d0  PUSH ES
  007f:03d1  PUSH BX
  007f:03d2  CALLF 0x01be:0002
  007f:03d7  LES BX,[BP + 0x8]
  007f:03da  LES BX,ES:[BX + 0x4]
  007f:03de  PUSH ES
  007f:03df  PUSH BX
  007f:03e0  MOV AX,0x14
  007f:03e3  PUSH AX
  007f:03e4  CALLF 0x01e2:0002
  007f:03e9  PUSH ES
  007f:03ea  LES SI,[BP + 0x8]
  007f:03ed  MOV word ptr ES:[SI + 0x8],BX
  007f:03f1  POP DX
  007f:03f2  MOV word ptr ES:[SI + 0xa],DX
  007f:03f6  LES BX,[BP + 0x8]
  007f:03f9  LES AX,ES:[BX + 0x8]
  007f:03fd  MOV word ptr [BP + -0x4],AX
  007f:0400  MOV word ptr [BP + -0x2],ES
  007f:0403  LES BX,[BP + 0xc]
  007f:0406  PUSH ES
  007f:0407  PUSH BX
  007f:0408  LES BX,[BP + -0x4]
  007f:040b  PUSH ES
  007f:040c  PUSH BX
  007f:040d  CALLF 0x00af:010e
  007f:0412  LES BX,[BP + 0x8]
  007f:0415  LES BX,ES:[BX + 0x8]
  007f:0419  PUSH ES
  007f:041a  PUSH BX
  007f:041b  MOV AX,0x48
  007f:041e  PUSH AX
  007f:041f  CALLF 0x01e2:0002
  007f:0424  PUSH ES
  007f:0425  LES SI,[BP + -0x4]
  007f:0428  MOV word ptr ES:[SI],BX
  007f:042b  POP DX
  007f:042c  MOV word ptr ES:[SI + 0x2],DX
  007f:0430  MOV AX,0x0
  007f:0433  MOV DX,AX
  007f:0435  LES BX,[BP + 0x8]
  007f:0438  MOV word ptr ES:[BX + 0xc],AX
  007f:043c  MOV word ptr ES:[BX + 0xe],DX
  007f:0440  LES BX,[BP + 0x8]
  007f:0443  MOV word ptr ES:[BX + 0x10],AX
  007f:0447  MOV word ptr ES:[BX + 0x12],DX
  007f:044b  LES BX,[BP + 0x8]
  007f:044e  MOV word ptr ES:[BX + 0x14],AX
  007f:0452  MOV word ptr ES:[BX + 0x16],DX
  007f:0456  LES BX,[BP + 0x8]
  007f:0459  MOV word ptr ES:[BX + 0x18],AX
  007f:045d  MOV word ptr ES:[BX + 0x1a],DX
  007f:0461  LES BX,[BP + 0x8]
  007f:0464  LEA DI,[BX + 0x24]
  007f:0467  MOV SI,0x1e
  007f:046a  MOV CX,0x4
  007f:046d  CLD
  007f:046e  MOVSB.REP ES:DI,SI
  007f:0470  LES BX,[BP + 0x8]
  007f:0473  LEA DI,[BX + 0x28]
  007f:0476  MOV SI,0x22
  007f:0479  MOV CX,0x4
  007f:047c  CLD
  007f:047d  MOVSB.REP ES:DI,SI
  007f:047f  LES BX,[BP + 0x8]
  007f:0482  LEA DI,[BX + 0x2c]
  007f:0485  MOV SI,0x26
  007f:0488  MOV CX,0x4
  007f:048b  CLD
  007f:048c  MOVSB.REP ES:DI,SI
  007f:048e  LES BX,[BP + 0x8]
  007f:0491  LEA DI,[BX + 0x30]
  007f:0494  MOV SI,0x2a
  007f:0497  MOV CX,0x4
  007f:049a  CLD
  007f:049b  MOVSB.REP ES:DI,SI
  007f:049d  LES BX,[BP + 0x8]
  007f:04a0  LEA DI,[BX + 0x34]
  007f:04a3  MOV SI,0x2e
  007f:04a6  MOV CX,0x4
  007f:04a9  CLD
  007f:04aa  MOVSB.REP ES:DI,SI
  007f:04ac  MOV AX,0x0
  007f:04af  LES BX,[BP + 0x8]
  007f:04b2  MOV word ptr ES:[BX + 0x38],AX
  007f:04b6  MOV CL,0xff
  007f:04b8  LES BX,[BP + 0x8]
  007f:04bb  MOV byte ptr ES:[BX + 0x3a],CL
  007f:04bf  LES BX,[BP + 0x8]
  007f:04c2  MOV byte ptr ES:[BX + 0x3b],0x3
  007f:04c7  LES BX,[BP + 0x8]
  007f:04ca  MOV byte ptr ES:[BX + 0x3c],CL
  007f:04ce  MOV CL,0x1
  007f:04d0  MOV byte ptr [0x0],CL
  007f:04d4  MOV word ptr [0x1],0x18
  007f:04da  MOV byte ptr [0x3],CL
  007f:04de  MOV [0x4],AL
  007f:04e1  MOV word ptr [0x5],0x3ff
  007f:04e7  MOV word ptr [0x7],0x4000
  007f:04ed  MOV [0x9],AL
  007f:04f0  MOV [0xa],AX
  007f:04f3  MOV [0xc],AX
  007f:04f6  MOV [0xe],AL
  007f:04f9  MOV word ptr [0xf],0xa
  007f:04ff  MOV byte ptr [0x11],CL
  007f:0503  MOV CH,0x0
  007f:0505  MOV word ptr [0x12],CX
  007f:0509  MOV word ptr [0x14],CX
  007f:050d  MOV word ptr [0x16],0x2b
  007f:0513  MOV CX,0x0
  007f:0516  MOV DX,CX
  007f:0518  MOV word ptr [0x1a],CX
  007f:051c  MOV word ptr [0x1c],DX
  007f:0520  MOV [0x18],AX
  007f:0523  MOV AX,0x2
  007f:0526  MOV SP,BP
  007f:0528  POP BP
  007f:0529  POP DS
  007f:052a  RETF 0x8

DEROUC_11_MAY_84_052d:
  007f:052d  PUSH DS
  007f:052e  MOV DS,word ptr CS:[0x0]
  007f:0533  PUSH BP
  007f:0534  MOV BP,SP
  007f:0536  SUB SP,0xa
  007f:0539  LES BX,[BP + 0xa]
  007f:053c  LES AX,ES:[BX + 0x4]
  007f:0540  MOV DI,ES
  007f:0542  OR DI,AX
  007f:0544  JZ 0x007f:05b4
  007f:0546  PUSH ES
  007f:0547  PUSH AX
  007f:0548  CALLF 0x01be:0002
  007f:054d  LES BX,[BP + 0xa]
  007f:0550  LES BX,ES:[BX + 0x4]
  007f:0554  PUSH ES
  007f:0555  PUSH BX
  007f:0556  LEA AX,[BP + -0x8]
  007f:0559  PUSH SS
  007f:055a  PUSH AX
  007f:055b  CALLF 0x01bc:0002
  007f:0560  CMP AX,0x2
  007f:0563  MOV AL,0xff
  007f:0565  JZ 0x007f:0568
  007f:0567  INC AX
  007f:0568  LES BX,[BP + 0xa]
  007f:056b  AND AL,byte ptr ES:[BX + 0x3c]
  007f:056f  RCR AL,0x1
  007f:0571  JNC 0x007f:0593
  007f:0573  LES BX,[BP + 0xe]
  007f:0576  PUSH ES
  007f:0577  PUSH BX
  007f:0578  LES BX,[BP + -0x8]
  007f:057b  LES BX,ES:[BX + 0x4]
  007f:057f  PUSH ES
  007f:0580  PUSH BX
  007f:0581  MOV AX,0x0
  007f:0584  PUSH AX
  007f:0585  MOV AX,0xfffe
  007f:0588  PUSH AX
  007f:0589  CALLF 0x0104:0002
  007f:058e  MOV word ptr [BP + -0xa],AX
  007f:0591  JMP 0x007f:054d
  007f:0593  LES BX,[BP + 0xa]
  007f:0596  LES BX,ES:[BX + 0x4]
  007f:059a  PUSH ES
  007f:059b  PUSH BX
  007f:059c  CALLF 0x01b4:0002
  007f:05a1  MOV word ptr [BP + -0xa],AX
  007f:05a4  CMP AX,-0x1
  007f:05a7  JG 0x007f:05b4
  007f:05a9  LES BX,[BP + 0xe]
  007f:05ac  PUSH ES
  007f:05ad  PUSH BX
  007f:05ae  PUSH AX
  007f:05af  CALLF 0x0182:0002
  007f:05b4  LES BX,[BP + 0xa]
  007f:05b7  MOV AX,word ptr ES:[BX + 0x2]
  007f:05bb  OR AX,word ptr ES:[BX]
  007f:05be  JZ 0x007f:0608
  007f:05c0  LES BX,[BP + 0xe]
  007f:05c3  PUSH ES
  007f:05c4  PUSH BX
  007f:05c5  CALL 0x007f:0002
  007f:05c8  LES BX,[BP + 0xa]
  007f:05cb  LES BX,ES:[BX]
  007f:05ce  PUSH ES
  007f:05cf  PUSH BX
  007f:05d0  CALLF 0x01b4:0002
  007f:05d5  MOV word ptr [BP + -0xa],AX
  007f:05d8  CMP AX,-0x1
  007f:05db  JG 0x007f:05e8
  007f:05dd  LES BX,[BP + 0xe]
  007f:05e0  PUSH ES
  007f:05e1  PUSH BX
  007f:05e2  PUSH AX
  007f:05e3  CALLF 0x0182:0002
  007f:05e8  LES BX,[BP + 0xa]
  007f:05eb  LES BX,ES:[BX]
  007f:05ee  PUSH ES
  007f:05ef  PUSH BX
  007f:05f0  CALLF 0x01fa:0090
  007f:05f5  MOV word ptr [BP + -0xa],AX
  007f:05f8  CMP AX,-0x1
  007f:05fb  JG 0x007f:0608
  007f:05fd  LES BX,[BP + 0xe]
  007f:0600  PUSH ES
  007f:0601  PUSH BX
  007f:0602  PUSH AX
  007f:0603  CALLF 0x0182:0002
  007f:0608  MOV AX,word ptr [BP + 0x8]
  007f:060b  MOV SP,BP
  007f:060d  POP BP
  007f:060e  POP DS
  007f:060f  RETF 0xa

FUN_007f_0612:
  007f:0612  PUSH BP
  007f:0613  MOV BP,SP
  007f:0615  SUB SP,0x6
  007f:0618  LES BX,[BP + 0x8]
  007f:061b  LES AX,ES:[BX + 0x24]
  007f:061f  MOV word ptr [BP + -0x4],AX
  007f:0622  MOV word ptr [BP + -0x2],ES
  007f:0625  PUSH ES
  007f:0626  PUSH AX
  007f:0627  CALLF 0x0184:0002
  007f:062c  MOV word ptr [BP + -0x6],0x2
  007f:0631  LES BX,[BP + -0x4]
  007f:0634  MOV SI,word ptr ES:[BX + 0x6]
  007f:0638  MOV AL,byte ptr ES:[BX + SI + 0x8]
  007f:063c  MOV DI,0x32
  007f:063f  MOV CX,0x4
  007f:0642  PUSH DS
  007f:0643  POP ES
  007f:0644  CLD
  007f:0645  MOV DX,CX
  007f:0647  JCXZ 0x007f:064f
  007f:0649  SCASB.REPNE ES:DI
  007f:064b  JNZ 0x007f:0645
  007f:064d  SUB DX,CX
  007f:064f  DEC DX
  007f:0650  INC DX
  007f:0651  SHL DX,0x1
  007f:0653  MOV BX,DX
  007f:0655  JMP word ptr CS:[BX + 0x65a]
  007f:0664  MOV word ptr [BP + -0x6],0xfebe
  007f:0669  JMP 0x007f:0691
  007f:066b  LES BX,[BP + 0x4]
  007f:066e  MOV byte ptr ES:[BX + 0x3a],0x0
  007f:0673  JMP 0x007f:0691
  007f:0675  LES BX,[BP + 0x4]
  007f:0678  MOV byte ptr ES:[BX + 0x3a],0xff
  007f:067d  JMP 0x007f:0691
  007f:067f  LES BX,[BP + 0x4]
  007f:0682  MOV byte ptr ES:[BX + 0x3b],0x3
  007f:0687  JMP 0x007f:0691
  007f:0689  LES BX,[BP + 0x4]
  007f:068c  MOV byte ptr ES:[BX + 0x3b],0x4
  007f:0691  MOV AX,word ptr [BP + -0x6]
  007f:0694  MOV SP,BP
  007f:0696  POP BP
  007f:0697  RET 0x8

FUN_007f_069a:
  007f:069a  PUSH BP
  007f:069b  MOV BP,SP
  007f:069d  MOV AX,word ptr [BP + 0xa]
  007f:06a0  OR AX,word ptr [BP + 0x8]
  007f:06a3  JNZ 0x007f:06aa
  007f:06a5  MOV AX,0xfe9c
  007f:06a8  JMP 0x007f:06da
  007f:06aa  LES BX,[BP + 0x8]
  007f:06ad  MOV AX,word ptr ES:[BX + 0xe]
  007f:06b1  MOV CX,0x2
  007f:06b4  XOR DX,DX
  007f:06b6  DIV CX
  007f:06b8  ADD AX,word ptr ES:[BX + 0x8]
  007f:06bc  LES BX,[BP + 0x4]
  007f:06bf  MOV word ptr ES:[BX],AX
  007f:06c2  LES BX,[BP + 0x8]
  007f:06c5  MOV AX,word ptr ES:[BX + 0xc]
  007f:06c9  XOR DX,DX
  007f:06cb  DIV CX
  007f:06cd  ADD AX,word ptr ES:[BX + 0xa]
  007f:06d1  LES BX,[BP + 0x4]
  007f:06d4  MOV word ptr ES:[BX + 0x2],AX
  007f:06d8  MOV AX,CX
  007f:06da  POP BP
  007f:06db  RET 0x8

FUN_007f_06de:
  007f:06de  PUSH BP
  007f:06df  MOV BP,SP
  007f:06e1  LES BX,[BP + 0x4]
  007f:06e4  MOV byte ptr ES:[BX + 0x1a],0xf
  007f:06e9  POP BP
  007f:06ea  RET 0x4

FUN_007f_06ed:
  007f:06ed  PUSH BP
  007f:06ee  MOV BP,SP
  007f:06f0  SUB SP,0xc
  007f:06f3  MOV byte ptr [BP + -0xa],0x0
  007f:06f7  MOV AL,0xff
  007f:06f9  MOV byte ptr [BP + -0x9],AL
  007f:06fc  MOV byte ptr [BP + -0xb],AL
  007f:06ff  LES BX,[BP + 0x4]
  007f:0702  LES AX,ES:[BX + 0x4]
  007f:0706  MOV word ptr [BP + -0x4],AX
  007f:0709  MOV word ptr [BP + -0x2],ES
  007f:070c  PUSH ES
  007f:070d  PUSH AX
  007f:070e  MOV BX,AX
  007f:0710  PUSH word ptr ES:[BX + 0x1]
  007f:0714  CALLF 0x01e2:0002
  007f:0719  MOV word ptr [BP + -0x8],BX
  007f:071c  MOV word ptr [BP + -0x6],ES
  007f:071f  PUSH ES
  007f:0720  LES SI,[BP + 0x4]
  007f:0723  MOV word ptr ES:[SI + 0xc],BX
  007f:0727  POP DX
  007f:0728  MOV word ptr ES:[SI + 0xe],DX
  007f:072c  LES BX,[BP + 0x4]
  007f:072f  MOV byte ptr ES:[BX + 0x1a],0x0
  007f:0734  LES BX,[BP + 0x4]
  007f:0737  MOV AX,word ptr ES:[BX]
  007f:073a  LES SI,[BP + -0x8]
  007f:073d  CMP AX,word ptr ES:[SI + 0xa]
  007f:0741  JNZ 0x007f:074b
  007f:0743  LES BX,[BP + 0x4]
  007f:0746  OR byte ptr ES:[BX + 0x1a],0x1
  007f:074b  LES BX,[BP + 0x4]
  007f:074e  MOV AX,word ptr ES:[BX + 0x2]
  007f:0752  LES SI,[BP + -0x8]
  007f:0755  CMP AX,word ptr ES:[SI + 0xc]
  007f:0759  JNZ 0x007f:0763
  007f:075b  LES BX,[BP + 0x4]
  007f:075e  OR byte ptr ES:[BX + 0x1a],0x4
  007f:0763  LES BX,[BP + -0x8]
  007f:0766  MOV AX,word ptr ES:[BX + 0xa]
  007f:076a  ADD AX,word ptr ES:[BX + 0x11]
  007f:076e  DEC AX
  007f:076f  LES BX,[BP + 0x4]
  007f:0772  CMP AX,word ptr ES:[BX]
  007f:0775  JNZ 0x007f:077c
  007f:0777  OR byte ptr ES:[BX + 0x1a],0x2
  007f:077c  LES BX,[BP + -0x8]
  007f:077f  MOV AX,word ptr ES:[BX + 0xc]
  007f:0783  ADD AX,word ptr ES:[BX + 0x13]
  007f:0787  DEC AX
  007f:0788  LES BX,[BP + 0x4]
  007f:078b  CMP AX,word ptr ES:[BX + 0x2]
  007f:078f  JNZ 0x007f:0796
  007f:0791  OR byte ptr ES:[BX + 0x1a],0x8
  007f:0796  LES BX,[BP + -0x4]
  007f:0799  PUSH ES
  007f:079a  PUSH BX
  007f:079b  LES BX,[BP + 0x4]
  007f:079e  PUSH ES
  007f:079f  PUSH BX
  007f:07a0  LEA AX,[BP + -0xb]
  007f:07a3  PUSH SS
  007f:07a4  PUSH AX
  007f:07a5  LEA AX,[BP + -0xa]
  007f:07a8  PUSH SS
  007f:07a9  PUSH AX
  007f:07aa  CALLF 0x0051:0806
  007f:07af  MOV AL,byte ptr [BP + -0xb]
  007f:07b2  LES BX,[BP + 0x4]
  007f:07b5  MOV byte ptr ES:[BX + 0x19],AL
  007f:07b9  MOV AL,byte ptr [BP + -0x9]
  007f:07bc  INC AL
  007f:07be  MOV AH,0x0
  007f:07c0  LES BX,[BP + 0x4]
  007f:07c3  MOV word ptr ES:[BX + 0x10],AX
  007f:07c7  CMP byte ptr [BP + -0x9],0xff
  007f:07cb  JZ 0x007f:07f2
  007f:07cd  CMP byte ptr [BP + -0xb],0x1
  007f:07d1  JNZ 0x007f:07dd
  007f:07d3  LES BX,[BP + 0x8]
  007f:07d6  CMP byte ptr ES:[BX + 0x3b],0x3
  007f:07db  JNZ 0x007f:07ed
  007f:07dd  CMP byte ptr [BP + -0xb],0x2
  007f:07e1  JNZ 0x007f:07f2
  007f:07e3  LES BX,[BP + 0x8]
  007f:07e6  CMP byte ptr ES:[BX + 0x3b],0x4
  007f:07eb  JZ 0x007f:07f2
  007f:07ed  MOV AX,0xfdd5
  007f:07f0  JMP 0x007f:07f5
  007f:07f2  MOV AX,0x2
  007f:07f5  MOV SP,BP
  007f:07f7  POP BP
  007f:07f8  RET 0xc

FUN_007f_07fb:
  007f:07fb  PUSH BP
  007f:07fc  MOV BP,SP
  007f:07fe  SUB SP,0x12
  007f:0801  LES BX,[BP + 0x4]
  007f:0804  LES AX,ES:[BX + 0x4]
  007f:0808  MOV word ptr [BP + -0x4],AX
  007f:080b  MOV word ptr [BP + -0x2],ES
  007f:080e  PUSH ES
  007f:080f  PUSH AX
  007f:0810  MOV BX,AX
  007f:0812  PUSH word ptr ES:[BX + 0x1]
  007f:0816  CALLF 0x01e2:0002
  007f:081b  MOV word ptr [BP + -0x8],BX
  007f:081e  MOV word ptr [BP + -0x6],ES
  007f:0821  LES BX,[BP + 0xc]
  007f:0824  PUSH ES
  007f:0825  PUSH BX
  007f:0826  LES BX,[BP + -0x8]
  007f:0829  PUSH word ptr ES:[BX + 0xe]
  007f:082d  CALLF 0x00fa:0002
  007f:0832  MOV word ptr [BP + -0xc],BX
  007f:0835  MOV word ptr [BP + -0xa],ES
  007f:0838  LES AX,[BP + -0x8]
  007f:083b  PUSH ES
  007f:083c  LES BX,[BP + 0x4]
  007f:083f  MOV word ptr ES:[BX + 0xc],AX
  007f:0843  POP DX
  007f:0844  MOV word ptr ES:[BX + 0xe],DX
  007f:0848  MOV AX,word ptr [BP + -0xa]
  007f:084b  OR AX,word ptr [BP + -0xc]
  007f:084e  JNZ 0x007f:0856
  007f:0850  MOV AX,0xfe9c
  007f:0853  JMP 0x007f:0925
  007f:0856  LES BX,[BP + -0xc]
  007f:0859  PUSH ES
  007f:085a  PUSH BX
  007f:085b  MOV AX,0xc
  007f:085e  PUSH AX
  007f:085f  CALLF 0x01e2:0002
  007f:0864  MOV word ptr [BP + -0x10],BX
  007f:0867  MOV word ptr [BP + -0xe],ES
  007f:086a  MOV word ptr [BP + -0x12],0x0
  007f:086f  LES BX,[BP + -0xc]
  007f:0872  MOV AX,word ptr [BP + -0x12]
  007f:0875  CMP word ptr ES:[BX + 0x4],AX
  007f:0879  JA 0x007f:087e
  007f:087b  JMP 0x007f:0922
  007f:087e  MOV CX,0x13
  007f:0881  MUL CX
  007f:0883  LES BX,[BP + -0x8]
  007f:0886  MOV DX,word ptr ES:[BX + 0xa]
  007f:088a  MOV SI,AX
  007f:088c  LES BX,[BP + -0x10]
  007f:088f  ADD DX,word ptr ES:[BX + SI]
  007f:0892  LES DI,[BP + 0x4]
  007f:0895  CMP DX,word ptr ES:[DI]
  007f:0898  JNZ 0x007f:08af
  007f:089a  LES BX,[BP + -0x8]
  007f:089d  MOV DX,word ptr ES:[BX + 0xc]
  007f:08a1  LES BX,[BP + -0x10]
  007f:08a4  ADD DX,word ptr ES:[BX + SI + 0x2]
  007f:08a8  LES DI,[BP + 0x4]
  007f:08ab  CMP DX,word ptr ES:[DI + 0x2]
  007f:08af  JNZ 0x007f:091c
  007f:08b1  PUSH ES
  007f:08b2  LES BX,[BP + -0x10]
  007f:08b5  MOV AL,byte ptr ES:[BX + SI + 0xe]
  007f:08b9  POP ES
  007f:08ba  MOV byte ptr ES:[DI + 0x19],AL
  007f:08be  MOV AX,word ptr [BP + -0x12]
  007f:08c1  INC AX
  007f:08c2  LES BX,[BP + 0x4]
  007f:08c5  MOV word ptr ES:[BX + 0x10],AX
  007f:08c9  MOV AX,word ptr [BP + -0x12]
  007f:08cc  MUL CX
  007f:08ce  LES BX,[BP + 0x8]
  007f:08d1  MOV SI,AX
  007f:08d3  PUSH BX
  007f:08d4  PUSH ES
  007f:08d5  LES BX,[BP + -0x10]
  007f:08d8  MOV AL,byte ptr ES:[BX + SI + 0x4]
  007f:08dc  MOV AH,0x0
  007f:08de  MOV SI,AX
  007f:08e0  POP DI
  007f:08e1  POP BX
  007f:08e2  MOV DI,ES
  007f:08e4  MOV AL,byte ptr ES:[BX + SI + 0x24]
  007f:08e8  LES BX,[BP + 0x4]
  007f:08eb  MOV byte ptr ES:[BX + 0x1a],AL
  007f:08ef  LES BX,[BP + 0x4]
  007f:08f2  CMP byte ptr ES:[BX + 0x19],0x1
  007f:08f7  JNZ 0x007f:0903
  007f:08f9  LES BX,[BP + 0x8]
  007f:08fc  CMP byte ptr ES:[BX + 0x3b],0x3
  007f:0901  JNZ 0x007f:0917
  007f:0903  LES BX,[BP + 0x4]
  007f:0906  CMP byte ptr ES:[BX + 0x19],0x2
  007f:090b  JNZ 0x007f:0922
  007f:090d  LES BX,[BP + 0x8]
  007f:0910  CMP byte ptr ES:[BX + 0x3b],0x4
  007f:0915  JZ 0x007f:0922
  007f:0917  MOV AX,0xfdd5
  007f:091a  JMP 0x007f:0925
  007f:091c  INC word ptr [BP + -0x12]
  007f:091f  JMP 0x007f:086f
  007f:0922  MOV AX,0x2
  007f:0925  MOV SP,BP
  007f:0927  POP BP
  007f:0928  RET 0xc

FUN_007f_092b:
  007f:092b  PUSH BP
  007f:092c  MOV BP,SP
  007f:092e  SUB SP,0x1a
  007f:0931  LES BX,[BP + 0x4]
  007f:0934  LES AX,ES:[BX + 0x4]
  007f:0938  MOV word ptr [BP + -0x4],AX
  007f:093b  MOV word ptr [BP + -0x2],ES
  007f:093e  PUSH ES
  007f:093f  PUSH AX
  007f:0940  LES BX,[BP + 0x4]
  007f:0943  PUSH ES
  007f:0944  PUSH BX
  007f:0945  LEA AX,[BP + -0x16]
  007f:0948  PUSH SS
  007f:0949  PUSH AX
  007f:094a  CALLF 0x0051:04cc
  007f:094f  MOV byte ptr [BP + -0x19],AL
  007f:0952  LES AX,[BP + -0x16]
  007f:0955  PUSH ES
  007f:0956  LES BX,[BP + 0x4]
  007f:0959  MOV word ptr ES:[BX + 0xc],AX
  007f:095d  POP DX
  007f:095e  MOV word ptr ES:[BX + 0xe],DX
  007f:0962  MOV AL,byte ptr [BP + -0x9]
  007f:0965  LES BX,[BP + 0x4]
  007f:0968  MOV byte ptr ES:[BX + 0x19],AL
  007f:096c  MOV AX,word ptr [BP + -0x10]
  007f:096f  LES BX,[BP + 0x4]
  007f:0972  MOV word ptr ES:[BX + 0x10],AX
  007f:0976  MOV AX,word ptr [BP + -0x12]
  007f:0979  INC AX
  007f:097a  LES BX,[BP + 0x4]
  007f:097d  MOV word ptr ES:[BX + 0x12],AX
  007f:0981  LES BX,[BP + 0x4]
  007f:0984  MOV byte ptr ES:[BX + 0x1a],0x0
  007f:0989  LES BX,[BP + 0x8]
  007f:098c  MOV AL,0x4
  007f:098e  CMP byte ptr ES:[BX + 0x3b],AL
  007f:0992  JNZ 0x007f:09a3
  007f:0994  LES BX,[BP + -0x4]
  007f:0997  CMP byte ptr ES:[BX + 0x5],AL
  007f:099b  JZ 0x007f:09a3
  007f:099d  MOV AX,0xfdd5
  007f:09a0  JMP 0x007f:0a50
  007f:09a3  LES BX,[BP + -0x16]
  007f:09a6  PUSH ES
  007f:09a7  PUSH BX
  007f:09a8  MOV AX,word ptr [BP + -0x12]
  007f:09ab  SHL AX,0x1
  007f:09ad  SHL AX,0x1
  007f:09af  ADD AX,0x19
  007f:09b2  PUSH AX
  007f:09b3  CALLF 0x01e2:0002
  007f:09b8  MOV word ptr [BP + -0x8],BX
  007f:09bb  MOV word ptr [BP + -0x6],ES
  007f:09be  MOV AL,byte ptr ES:[BX]
  007f:09c1  MOV byte ptr [BP + -0x17],AL
  007f:09c4  MOV BL,byte ptr [BP + -0x9]
  007f:09c7  MOV BH,0x0
  007f:09c9  SHL BX,0x1
  007f:09cb  JMP word ptr CS:[BX + 0x9d0]
  007f:09dc  CMP word ptr [BP + -0x12],0x0
  007f:09e0  JNZ 0x007f:09ed
  007f:09e2  PUSH word ptr [BP + -0x17]
  007f:09e5  CALLF 0x01d4:0002
  007f:09ea  MOV byte ptr [BP + -0x17],AL
  007f:09ed  LES BX,[BP + 0x8]
  007f:09f0  MOV AL,byte ptr [BP + -0x17]
  007f:09f3  MOV AH,0x0
  007f:09f5  MOV SI,AX
  007f:09f7  MOV AL,byte ptr ES:[BX + SI + 0x2c]
  007f:09fb  JMP 0x007f:0a46
  007f:09fd  LES BX,[BP + -0x8]
  007f:0a00  MOV AL,byte ptr ES:[BX + 0x3]
  007f:0a04  LES BX,[BP + 0x8]
  007f:0a07  LEA DI,[BX + 0x28]
  007f:0a0a  MOV CX,0x4
  007f:0a0d  CLD
  007f:0a0e  MOV DX,CX
  007f:0a10  JCXZ 0x007f:0a18
  007f:0a12  SCASB.REPNE ES:DI
  007f:0a14  JNZ 0x007f:0a0e
  007f:0a16  SUB DX,CX
  007f:0a18  DEC DX
  007f:0a19  MOV byte ptr [BP + -0x18],DL
  007f:0a1c  MOV DH,0x0
  007f:0a1e  CMP DX,0x4
  007f:0a21  JC 0x007f:0a28
  007f:0a23  MOV AX,0xfeda
  007f:0a26  JMP 0x007f:0a50
  007f:0a28  LES BX,[BP + 0x8]
  007f:0a2b  MOV AL,byte ptr [BP + -0x18]
  007f:0a2e  MOV AH,0x0
  007f:0a30  MOV SI,AX
  007f:0a32  MOV AL,byte ptr ES:[BX + SI + 0x30]
  007f:0a36  JMP 0x007f:0a46
  007f:0a38  LES BX,[BP + 0x8]
  007f:0a3b  MOV AL,byte ptr [BP + -0x17]
  007f:0a3e  MOV AH,0x0
  007f:0a40  MOV SI,AX
  007f:0a42  MOV AL,byte ptr ES:[BX + SI + 0x34]
  007f:0a46  LES BX,[BP + 0x4]
  007f:0a49  MOV byte ptr ES:[BX + 0x1a],AL
  007f:0a4d  MOV AX,0x2
  007f:0a50  MOV SP,BP
  007f:0a52  POP BP
  007f:0a53  RET 0x8

FUN_007f_0a56:
  007f:0a56  PUSH BP
  007f:0a57  MOV BP,SP
  007f:0a59  PUSH CX
  007f:0a5a  MOV AL,0x0
  007f:0a5c  LES DI,[BP + 0x4]
  007f:0a5f  MOV CX,0x1c
  007f:0a62  CLD
  007f:0a63  STOSB.REP ES:DI
  007f:0a65  LES BX,[BP + 0x8]
  007f:0a68  MOV AX,word ptr ES:[BX]
  007f:0a6b  LES BX,[BP + 0x4]
  007f:0a6e  MOV word ptr ES:[BX],AX
  007f:0a71  LES BX,[BP + 0x8]
  007f:0a74  MOV AX,word ptr ES:[BX + 0x2]
  007f:0a78  LES BX,[BP + 0x4]
  007f:0a7b  MOV word ptr ES:[BX + 0x2],AX
  007f:0a7f  LES AX,[BP + 0x10]
  007f:0a82  PUSH ES
  007f:0a83  LES BX,[BP + 0x4]
  007f:0a86  MOV word ptr ES:[BX + 0x4],AX
  007f:0a8a  POP DX
  007f:0a8b  MOV word ptr ES:[BX + 0x6],DX
  007f:0a8f  LES AX,[BP + 0xc]
  007f:0a92  PUSH ES
  007f:0a93  LES BX,[BP + 0x4]
  007f:0a96  MOV word ptr ES:[BX + 0x8],AX
  007f:0a9a  POP DX
  007f:0a9b  MOV word ptr ES:[BX + 0xa],DX
  007f:0a9f  MOV AX,word ptr [BP + 0x12]
  007f:0aa2  OR AX,word ptr [BP + 0x10]
  007f:0aa5  JNZ 0x007f:0aad
  007f:0aa7  MOV byte ptr [BP + -0x1],0x0
  007f:0aab  JMP 0x007f:0ab7
  007f:0aad  LES BX,[BP + 0x10]
  007f:0ab0  MOV AL,byte ptr ES:[BX + 0x5]
  007f:0ab4  MOV byte ptr [BP + -0x1],AL
  007f:0ab7  CMP byte ptr [BP + -0x1],0x7
  007f:0abb  JBE 0x007f:0ac2
  007f:0abd  MOV AX,0xfe9c
  007f:0ac0  JMP 0x007f:0b22
  007f:0ac2  MOV BL,byte ptr [BP + -0x1]
  007f:0ac5  MOV BH,0x0
  007f:0ac7  SHL BX,0x1
  007f:0ac9  JMP word ptr CS:[BX + 0xace]
  007f:0ade  LES BX,[BP + 0x14]
  007f:0ae1  PUSH ES
  007f:0ae2  PUSH BX
  007f:0ae3  LES BX,[BP + 0x4]
  007f:0ae6  PUSH ES
  007f:0ae7  PUSH BX
  007f:0ae8  CALL 0x007f:092b
  007f:0aeb  JMP 0x007f:0b22
  007f:0aed  LES BX,[BP + 0x18]
  007f:0af0  PUSH ES
  007f:0af1  PUSH BX
  007f:0af2  LES BX,[BP + 0x14]
  007f:0af5  PUSH ES
  007f:0af6  PUSH BX
  007f:0af7  LES BX,[BP + 0x4]
  007f:0afa  PUSH ES
  007f:0afb  PUSH BX
  007f:0afc  CALL 0x007f:07fb
  007f:0aff  JMP 0x007f:0b22
  007f:0b01  LES BX,[BP + 0x4]
  007f:0b04  PUSH ES
  007f:0b05  PUSH BX
  007f:0b06  CALL 0x007f:06de
  007f:0b09  JMP 0x007f:0b1f
  007f:0b0b  LES BX,[BP + 0x18]
  007f:0b0e  PUSH ES
  007f:0b0f  PUSH BX
  007f:0b10  LES BX,[BP + 0x14]
  007f:0b13  PUSH ES
  007f:0b14  PUSH BX
  007f:0b15  LES BX,[BP + 0x4]
  007f:0b18  PUSH ES
  007f:0b19  PUSH BX
  007f:0b1a  CALL 0x007f:06ed
  007f:0b1d  JMP 0x007f:0b22
  007f:0b1f  MOV AX,0x2
  007f:0b22  MOV SP,BP
  007f:0b24  POP BP
  007f:0b25  RET 0x18

DEROUC_11_MAY_84_0b28:
  007f:0b28  PUSH DS
  007f:0b29  MOV DS,word ptr CS:[0x0]
  007f:0b2e  PUSH BP
  007f:0b2f  MOV BP,SP
  007f:0b31  SUB SP,0x8
  007f:0b34  LES BX,[BP + 0x8]
  007f:0b37  LES BX,ES:[BX + 0x4]
  007f:0b3b  PUSH ES
  007f:0b3c  PUSH BX
  007f:0b3d  LEA AX,[BP + -0x6]
  007f:0b40  PUSH SS
  007f:0b41  PUSH AX
  007f:0b42  CALLF 0x01ca:0002
  007f:0b47  LES BX,[BP + 0x8]
  007f:0b4a  LES BX,ES:[BX + 0x4]
  007f:0b4e  PUSH ES
  007f:0b4f  PUSH BX
  007f:0b50  LEA AX,[BP + -0x4]
  007f:0b53  PUSH SS
  007f:0b54  PUSH AX
  007f:0b55  LEA AX,[BP + -0x6]
  007f:0b58  PUSH SS
  007f:0b59  PUSH AX
  007f:0b5a  CALLF 0x01c4:0002
  007f:0b5f  MOV word ptr [BP + -0x8],AX
  007f:0b62  CMP AX,-0x1
  007f:0b65  JLE 0x007f:0b89
  007f:0b67  MOV AL,0x0
  007f:0b69  LES DI,[BP + -0x4]
  007f:0b6c  MOV CX,0x1c
  007f:0b6f  CLD
  007f:0b70  STOSB.REP ES:DI
  007f:0b72  LES BX,[BP + 0x8]
  007f:0b75  LES BX,ES:[BX + 0x14]
  007f:0b79  PUSH ES
  007f:0b7a  PUSH BX
  007f:0b7b  LES BX,[BP + -0x4]
  007f:0b7e  PUSH ES
  007f:0b7f  PUSH BX
  007f:0b80  CALL 0x007f:069a
  007f:0b83  MOV word ptr [BP + -0x8],AX
  007f:0b86  CMP AX,-0x1
  007f:0b89  JLE 0x007f:0bef
  007f:0b8b  LES BX,[BP + 0x8]
  007f:0b8e  LES AX,ES:[BX + 0x14]
  007f:0b92  PUSH ES
  007f:0b93  LES BX,[BP + -0x4]
  007f:0b96  MOV word ptr ES:[BX + 0x4],AX
  007f:0b9a  POP DX
  007f:0b9b  MOV word ptr ES:[BX + 0x6],DX
  007f:0b9f  LES BX,[BP + 0x8]
  007f:0ba2  LES AX,ES:[BX + 0x18]
  007f:0ba6  PUSH ES
  007f:0ba7  LES BX,[BP + -0x4]
  007f:0baa  MOV word ptr ES:[BX + 0x8],AX
  007f:0bae  POP DX
  007f:0baf  MOV word ptr ES:[BX + 0xa],DX
  007f:0bb3  LES AX,[BP + -0x4]
  007f:0bb6  PUSH ES
  007f:0bb7  LES BX,[BP + 0x8]
  007f:0bba  MOV word ptr ES:[BX + 0x20],AX
  007f:0bbe  POP DX
  007f:0bbf  MOV word ptr ES:[BX + 0x22],DX
  007f:0bc3  LES BX,[BP + 0x8]
  007f:0bc6  MOV AL,byte ptr ES:[BX + 0x3c]
  007f:0bca  RCR AL,0x1
  007f:0bcc  JNC 0x007f:0bec
  007f:0bce  LES BX,[BP + 0xc]
  007f:0bd1  PUSH ES
  007f:0bd2  PUSH BX
  007f:0bd3  LES BX,[BP + 0x8]
  007f:0bd6  LES BX,ES:[BX + 0x14]
  007f:0bda  PUSH ES
  007f:0bdb  PUSH BX
  007f:0bdc  MOV AX,0x4000
  007f:0bdf  PUSH AX
  007f:0be0  MOV AX,0xfffe
  007f:0be3  PUSH AX
  007f:0be4  CALLF 0x0104:0002
  007f:0be9  MOV word ptr [BP + -0x8],AX
  007f:0bec  MOV AX,0x2
  007f:0bef  MOV SP,BP
  007f:0bf1  POP BP
  007f:0bf2  POP DS
  007f:0bf3  RETF 0x8

DEROUC_11_MAY_84_0bf6:
  007f:0bf6  PUSH DS
  007f:0bf7  MOV DS,word ptr CS:[0x0]
  007f:0bfc  PUSH BP
  007f:0bfd  MOV BP,SP
  007f:0bff  SUB SP,0xa
  007f:0c02  LES BX,[BP + 0xa]
  007f:0c05  LES BX,ES:[BX + 0x4]
  007f:0c09  PUSH ES
  007f:0c0a  PUSH BX
  007f:0c0b  LEA AX,[BP + -0x4]
  007f:0c0e  PUSH SS
  007f:0c0f  PUSH AX
  007f:0c10  LEA AX,[BP + 0x8]
  007f:0c13  PUSH SS
  007f:0c14  PUSH AX
  007f:0c15  CALLF 0x01b8:0002
  007f:0c1a  MOV word ptr [BP + -0xa],AX
  007f:0c1d  CMP AX,-0x1
  007f:0c20  JLE 0x007f:0c6d
  007f:0c22  LES BX,[BP + -0x4]
  007f:0c25  LES AX,ES:[BX + 0x4]
  007f:0c29  MOV word ptr [BP + -0x8],AX
  007f:0c2c  MOV word ptr [BP + -0x6],ES
  007f:0c2f  LES BX,[BP + 0xa]
  007f:0c32  LES BX,ES:[BX + 0x4]
  007f:0c36  PUSH ES
  007f:0c37  PUSH BX
  007f:0c38  CALLF 0x01c2:0002
  007f:0c3d  MOV word ptr [BP + -0xa],AX
  007f:0c40  CMP AX,-0x1
  007f:0c43  JLE 0x007f:0c6d
  007f:0c45  LES BX,[BP + 0xa]
  007f:0c48  MOV AL,byte ptr ES:[BX + 0x3c]
  007f:0c4c  RCR AL,0x1
  007f:0c4e  JNC 0x007f:0c6a
  007f:0c50  LES BX,[BP + 0xe]
  007f:0c53  PUSH ES
  007f:0c54  PUSH BX
  007f:0c55  LES BX,[BP + -0x8]
  007f:0c58  PUSH ES
  007f:0c59  PUSH BX
  007f:0c5a  MOV AX,0x0
  007f:0c5d  PUSH AX
  007f:0c5e  MOV AX,0xfffe
  007f:0c61  PUSH AX
  007f:0c62  CALLF 0x0104:0002
  007f:0c67  MOV word ptr [BP + -0xa],AX
  007f:0c6a  MOV AX,0x2
  007f:0c6d  MOV SP,BP
  007f:0c6f  POP BP
  007f:0c70  POP DS
  007f:0c71  RETF 0xa

DEROUC_11_MAY_84_0c74:
  007f:0c74  PUSH DS
  007f:0c75  MOV DS,word ptr CS:[0x0]
  007f:0c7a  PUSH BP
  007f:0c7b  MOV BP,SP
  007f:0c7d  SUB SP,0x8
  007f:0c80  LES BX,[BP + 0xc]
  007f:0c83  LES BX,ES:[BX]
  007f:0c86  PUSH ES
  007f:0c87  PUSH BX
  007f:0c88  LEA AX,[BP + -0x6]
  007f:0c8b  PUSH SS
  007f:0c8c  PUSH AX
  007f:0c8d  CALLF 0x01ca:0002
  007f:0c92  LES BX,[BP + 0xc]
  007f:0c95  LES BX,ES:[BX]
  007f:0c98  PUSH ES
  007f:0c99  PUSH BX
  007f:0c9a  LEA AX,[BP + -0x4]
  007f:0c9d  PUSH SS
  007f:0c9e  PUSH AX
  007f:0c9f  LEA AX,[BP + -0x6]
  007f:0ca2  PUSH SS
  007f:0ca3  PUSH AX
  007f:0ca4  CALLF 0x01c4:0002
  007f:0ca9  MOV word ptr [BP + -0x8],AX
  007f:0cac  CMP AX,-0x1
  007f:0caf  JLE 0x007f:0cfa
  007f:0cb1  LES SI,[BP + 0x8]
  007f:0cb4  PUSH ES
  007f:0cb5  LES DI,[BP + -0x4]
  007f:0cb8  MOV CX,0x1c
  007f:0cbb  PUSH DS
  007f:0cbc  MOV DS,word ptr [BP + -0xa]
  007f:0cbf  CLD
  007f:0cc0  MOVSB.REP ES:DI,SI
  007f:0cc2  POP DS
  007f:0cc3  POP CX
  007f:0cc4  LES AX,[BP + -0x4]
  007f:0cc7  PUSH ES
  007f:0cc8  LES BX,[BP + 0xc]
  007f:0ccb  MOV word ptr ES:[BX + 0x1c],AX
  007f:0ccf  POP DX
  007f:0cd0  MOV word ptr ES:[BX + 0x1e],DX
  007f:0cd4  LES BX,[BP + 0xc]
  007f:0cd7  MOV AL,byte ptr ES:[BX + 0x3c]
  007f:0cdb  RCR AL,0x1
  007f:0cdd  JNC 0x007f:0cf7
  007f:0cdf  LES BX,[BP + -0x4]
  007f:0ce2  MOV AX,word ptr ES:[BX]
  007f:0ce5  MOV [0xa],AX
  007f:0ce8  MOV AX,word ptr ES:[BX + 0x2]
  007f:0cec  MOV [0xc],AX
  007f:0cef  LES BX,[BP + 0x10]
  007f:0cf2  PUSH ES
  007f:0cf3  PUSH BX
  007f:0cf4  CALL 0x007f:00cc
  007f:0cf7  MOV AX,0x2
  007f:0cfa  MOV SP,BP
  007f:0cfc  POP BP
  007f:0cfd  POP DS
  007f:0cfe  RETF 0xc

DEROUC_11_MAY_84_0d01:
  007f:0d01  PUSH DS
  007f:0d02  MOV DS,word ptr CS:[0x0]
  007f:0d07  PUSH BP
  007f:0d08  MOV BP,SP
  007f:0d0a  SUB SP,0x6
  007f:0d0d  LES BX,[BP + 0xa]
  007f:0d10  LES BX,ES:[BX]
  007f:0d13  PUSH ES
  007f:0d14  PUSH BX
  007f:0d15  LEA AX,[BP + -0x4]
  007f:0d18  PUSH SS
  007f:0d19  PUSH AX
  007f:0d1a  LEA AX,[BP + 0x8]
  007f:0d1d  PUSH SS
  007f:0d1e  PUSH AX
  007f:0d1f  CALLF 0x01b8:0002
  007f:0d24  MOV word ptr [BP + -0x6],AX
  007f:0d27  CMP AX,-0x1
  007f:0d2a  JLE 0x007f:0d67
  007f:0d2c  LES BX,[BP + -0x4]
  007f:0d2f  MOV AX,word ptr ES:[BX]
  007f:0d32  MOV [0xa],AX
  007f:0d35  MOV AX,word ptr ES:[BX + 0x2]
  007f:0d39  MOV [0xc],AX
  007f:0d3c  LES BX,[BP + 0xa]
  007f:0d3f  LES BX,ES:[BX]
  007f:0d42  PUSH ES
  007f:0d43  PUSH BX
  007f:0d44  CALLF 0x01c2:0002
  007f:0d49  MOV word ptr [BP + -0x6],AX
  007f:0d4c  CMP AX,-0x1
  007f:0d4f  JLE 0x007f:0d67
  007f:0d51  LES BX,[BP + 0xa]
  007f:0d54  MOV AL,byte ptr ES:[BX + 0x3c]
  007f:0d58  RCR AL,0x1
  007f:0d5a  JNC 0x007f:0d64
  007f:0d5c  LES BX,[BP + 0xe]
  007f:0d5f  PUSH ES
  007f:0d60  PUSH BX
  007f:0d61  CALL 0x007f:0251
  007f:0d64  MOV AX,0x2
  007f:0d67  MOV SP,BP
  007f:0d69  POP BP
  007f:0d6a  POP DS
  007f:0d6b  RETF 0xa

DEROUC_11_MAY_84_0d6e:
  007f:0d6e  PUSH DS
  007f:0d6f  MOV DS,word ptr CS:[0x0]
  007f:0d74  PUSH BP
  007f:0d75  MOV BP,SP
  007f:0d77  SUB SP,0x1c
  007f:0d7a  LES BX,[BP + 0x10]
  007f:0d7d  LES AX,ES:[BX]
  007f:0d80  MOV word ptr [BP + -0x4],AX
  007f:0d83  MOV word ptr [BP + -0x2],ES
  007f:0d86  LES BX,[BP + 0x10]
  007f:0d89  LES AX,ES:[BX + 0x4]
  007f:0d8d  MOV word ptr [BP + -0x8],AX
  007f:0d90  MOV word ptr [BP + -0x6],ES
  007f:0d93  LES AX,[BP + 0x14]
  007f:0d96  MOV word ptr [BP + -0x14],AX
  007f:0d99  MOV word ptr [BP + -0x12],ES
  007f:0d9c  MOV CX,0x0
  007f:0d9f  MOV DX,CX
  007f:0da1  MOV word ptr [BP + -0x10],CX
  007f:0da4  MOV word ptr [BP + -0xe],DX
  007f:0da7  MOV word ptr [BP + -0xc],CX
  007f:0daa  MOV word ptr [BP + -0xa],DX
  007f:0dad  MOV BX,AX
  007f:0daf  LEA CX,[BX + 0x4]
  007f:0db2  PUSH ES
  007f:0db3  PUSH CX
  007f:0db4  LES BX,[BP + -0x14]
  007f:0db7  PUSH ES
  007f:0db8  PUSH BX
  007f:0db9  CALLF 0x01e2:0026
  007f:0dbe  MOV word ptr [BP + -0x18],AX
  007f:0dc1  LES BX,[BP + -0x8]
  007f:0dc4  PUSH ES
  007f:0dc5  PUSH BX
  007f:0dc6  LEA CX,[BP + -0x10]
  007f:0dc9  PUSH SS
  007f:0dca  PUSH CX
  007f:0dcb  LEA CX,[BP + 0xc]
  007f:0dce  PUSH SS
  007f:0dcf  PUSH CX
  007f:0dd0  PUSH AX
  007f:0dd1  MOV AX,0x4
  007f:0dd4  PUSH AX
  007f:0dd5  MOV AL,0xff
  007f:0dd7  PUSH AX
  007f:0dd8  CALLF 0x01cc:0002
  007f:0ddd  MOV word ptr [BP + -0x1a],AX
  007f:0de0  CMP AX,0x2
  007f:0de3  JNZ 0x007f:0e0d
  007f:0de5  LES BX,[BP + -0x8]
  007f:0de8  PUSH ES
  007f:0de9  PUSH BX
  007f:0dea  LEA AX,[BP + -0x16]
  007f:0ded  PUSH SS
  007f:0dee  PUSH AX
  007f:0def  CALLF 0x01c8:0002
  007f:0df4  MOV AX,word ptr [BP + -0x16]
  007f:0df7  DEC AX
  007f:0df8  MOV word ptr [BP + -0x16],AX
  007f:0dfb  LES BX,[BP + 0x14]
  007f:0dfe  PUSH ES
  007f:0dff  PUSH BX
  007f:0e00  LES BX,[BP + 0x10]
  007f:0e03  PUSH ES
  007f:0e04  PUSH BX
  007f:0e05  PUSH AX
  007f:0e06  CALLF 0x007f:0bf6
  007f:0e0b  JMP 0x007f:0e24
  007f:0e0d  LES BX,[BP + 0xc]
  007f:0e10  MOV AL,byte ptr ES:[BX + 0x5]
  007f:0e14  LES SI,[BP + 0x10]
  007f:0e17  CMP byte ptr ES:[SI + 0x3b],AL
  007f:0e1b  JZ 0x007f:0e27
  007f:0e1d  CMP AL,0x4
  007f:0e1f  JZ 0x007f:0e27
  007f:0e21  MOV AX,0xfdd6
  007f:0e24  JMP 0x007f:0ed1
  007f:0e27  MOV byte ptr [BP + -0x1b],0xff
  007f:0e2b  LES BX,[BP + -0x14]
  007f:0e2e  LEA AX,[BX + 0x4]
  007f:0e31  PUSH ES
  007f:0e32  PUSH AX
  007f:0e33  LES BX,[BP + -0x14]
  007f:0e36  PUSH ES
  007f:0e37  PUSH BX
  007f:0e38  CALLF 0x01e2:0026
  007f:0e3d  MOV word ptr [BP + -0x18],AX
  007f:0e40  LES BX,[BP + -0x4]
  007f:0e43  PUSH ES
  007f:0e44  PUSH BX
  007f:0e45  LEA AX,[BP + -0xc]
  007f:0e48  PUSH SS
  007f:0e49  PUSH AX
  007f:0e4a  LEA AX,[BP + 0xc]
  007f:0e4d  PUSH SS
  007f:0e4e  PUSH AX
  007f:0e4f  PUSH word ptr [BP + -0x18]
  007f:0e52  MOV AX,0x4
  007f:0e55  PUSH AX
  007f:0e56  PUSH word ptr [BP + -0x1b]
  007f:0e59  CALLF 0x01cc:0002
  007f:0e5e  CMP AX,0x2
  007f:0e61  JNZ 0x007f:0e97
  007f:0e63  LES BX,[BP + -0x4]
  007f:0e66  PUSH ES
  007f:0e67  PUSH BX
  007f:0e68  LEA AX,[BP + -0x16]
  007f:0e6b  PUSH SS
  007f:0e6c  PUSH AX
  007f:0e6d  CALLF 0x01c8:0002
  007f:0e72  MOV AX,word ptr [BP + -0x16]
  007f:0e75  DEC AX
  007f:0e76  MOV word ptr [BP + -0x16],AX
  007f:0e79  LES BX,[BP + 0x14]
  007f:0e7c  PUSH ES
  007f:0e7d  PUSH BX
  007f:0e7e  LES BX,[BP + 0x10]
  007f:0e81  PUSH ES
  007f:0e82  PUSH BX
  007f:0e83  PUSH AX
  007f:0e84  CALLF 0x007f:0d01
  007f:0e89  MOV word ptr [BP + -0x1a],AX
  007f:0e8c  CMP AX,-0x1
  007f:0e8f  JLE 0x007f:0ed1
  007f:0e91  MOV byte ptr [BP + -0x1b],0x0
  007f:0e95  JMP 0x007f:0e40
  007f:0e97  LES AX,[BP + 0xc]
  007f:0e9a  PUSH ES
  007f:0e9b  LES BX,[BP + 0x10]
  007f:0e9e  MOV word ptr ES:[BX + 0x14],AX
  007f:0ea2  POP DX
  007f:0ea3  MOV word ptr ES:[BX + 0x16],DX
  007f:0ea7  LES AX,[BP + 0x8]
  007f:0eaa  PUSH ES
  007f:0eab  LES BX,[BP + 0x10]
  007f:0eae  MOV word ptr ES:[BX + 0x18],AX
  007f:0eb2  POP DX
  007f:0eb3  MOV word ptr ES:[BX + 0x1a],DX
  007f:0eb7  LES BX,[BP + 0x14]
  007f:0eba  PUSH ES
  007f:0ebb  PUSH BX
  007f:0ebc  LES BX,[BP + 0x10]
  007f:0ebf  PUSH ES
  007f:0ec0  PUSH BX
  007f:0ec1  CALLF 0x007f:0b28
  007f:0ec6  MOV word ptr [BP + -0x1a],AX
  007f:0ec9  CMP AX,-0x1
  007f:0ecc  JLE 0x007f:0ed1
  007f:0ece  MOV AX,0x2
  007f:0ed1  MOV SP,BP
  007f:0ed3  POP BP
  007f:0ed4  POP DS
  007f:0ed5  RETF 0x10

FUN_007f_0ed8:
  007f:0ed8  PUSH BP
  007f:0ed9  MOV BP,SP
  007f:0edb  SUB SP,0xe
  007f:0ede  LES BX,[BP + 0x8]
  007f:0ee1  LES AX,ES:[BX + 0x2]
  007f:0ee5  MOV word ptr [BP + -0x4],AX
  007f:0ee8  MOV word ptr [BP + -0x2],ES
  007f:0eeb  MOV CX,0x0
  007f:0eee  MOV DX,CX
  007f:0ef0  MOV word ptr [BP + -0x8],CX
  007f:0ef3  MOV word ptr [BP + -0x6],DX
  007f:0ef6  MOV word ptr [BP + -0xc],CX
  007f:0ef9  MOV word ptr [BP + -0xa],DX
  007f:0efc  LES BX,[BP + 0x8]
  007f:0eff  PUSH ES
  007f:0f00  PUSH BX
  007f:0f01  LES BX,[BP + -0x4]
  007f:0f04  LEA AX,[BX + 0x20]
  007f:0f07  PUSH ES
  007f:0f08  PUSH AX
  007f:0f09  LES BX,[BP + -0x4]
  007f:0f0c  PUSH word ptr ES:[BX + 0x28]
  007f:0f10  PUSH DX
  007f:0f11  PUSH CX
  007f:0f12  LEA AX,[BP + -0x8]
  007f:0f15  PUSH SS
  007f:0f16  PUSH AX
  007f:0f17  LEA AX,[BP + -0xc]
  007f:0f1a  PUSH SS
  007f:0f1b  PUSH AX
  007f:0f1c  MOV AL,0xff
  007f:0f1e  PUSH AX
  007f:0f1f  CALLF 0x014e:0002
  007f:0f24  MOV word ptr [BP + -0xe],AX
  007f:0f27  CMP AX,-0x1
  007f:0f2a  JLE 0x007f:0f45
  007f:0f2c  LES BX,[BP + 0x8]
  007f:0f2f  PUSH ES
  007f:0f30  PUSH BX
  007f:0f31  LES BX,[BP + 0x4]
  007f:0f34  PUSH ES
  007f:0f35  PUSH BX
  007f:0f36  LES BX,[BP + -0x8]
  007f:0f39  PUSH ES
  007f:0f3a  PUSH BX
  007f:0f3b  LES BX,[BP + -0xc]
  007f:0f3e  PUSH ES
  007f:0f3f  PUSH BX
  007f:0f40  CALLF 0x007f:0d6e
  007f:0f45  MOV SP,BP
  007f:0f47  POP BP
  007f:0f48  RET 0x8

DEROUC_11_MAY_84_0f4b:
  007f:0f4b  PUSH DS
  007f:0f4c  MOV DS,word ptr CS:[0x0]
  007f:0f51  PUSH BP
  007f:0f52  MOV BP,SP
  007f:0f54  SUB SP,0x38
  007f:0f57  LES AX,[BP + 0x1a]
  007f:0f5a  MOV word ptr [BP + -0x14],AX
  007f:0f5d  MOV word ptr [BP + -0x12],ES
  007f:0f60  LES BX,[BP + 0x16]
  007f:0f63  LES AX,ES:[BX]
  007f:0f66  MOV word ptr [BP + -0x4],AX
  007f:0f69  MOV word ptr [BP + -0x2],ES
  007f:0f6c  LES BX,[BP + 0x16]
  007f:0f6f  LES AX,ES:[BX + 0x4]
  007f:0f73  MOV word ptr [BP + -0x8],AX
  007f:0f76  MOV word ptr [BP + -0x6],ES
  007f:0f79  MOV AX,word ptr [BP + 0x10]
  007f:0f7c  OR AX,word ptr [BP + 0xe]
  007f:0f7f  MOV AL,0xff
  007f:0f81  JNZ 0x007f:0f84
  007f:0f83  INC AX
  007f:0f84  MOV byte ptr [BP + -0x37],AL
  007f:0f87  MOV AX,0x0
  007f:0f8a  MOV DX,AX
  007f:0f8c  MOV word ptr [BP + -0xc],AX
  007f:0f8f  MOV word ptr [BP + -0xa],DX
  007f:0f92  MOV word ptr [BP + -0x10],AX
  007f:0f95  MOV word ptr [BP + -0xe],DX
  007f:0f98  LES AX,[BP + -0x14]
  007f:0f9b  PUSH ES
  007f:0f9c  PUSH AX
  007f:0f9d  PUSH ES
  007f:0f9e  PUSH AX
  007f:0f9f  CALLF 0x01e2:0026
  007f:0fa4  MOV word ptr [BP + -0x18],AX
  007f:0fa7  LES BX,[BP + -0x4]
  007f:0faa  PUSH ES
  007f:0fab  PUSH BX
  007f:0fac  LEA CX,[BP + -0xc]
  007f:0faf  PUSH SS
  007f:0fb0  PUSH CX
  007f:0fb1  LES BX,[BP + 0x12]
  007f:0fb4  PUSH ES
  007f:0fb5  PUSH BX
  007f:0fb6  PUSH AX
  007f:0fb7  MOV AX,0x4
  007f:0fba  PUSH AX
  007f:0fbb  MOV AL,0xff
  007f:0fbd  PUSH AX
  007f:0fbe  CALLF 0x01cc:0002
  007f:0fc3  MOV word ptr [BP + -0x1a],AX
  007f:0fc6  CMP AX,0x2
  007f:0fc9  JNZ 0x007f:0ff4
  007f:0fcb  LES BX,[BP + -0x4]
  007f:0fce  PUSH ES
  007f:0fcf  PUSH BX
  007f:0fd0  LEA AX,[BP + -0x16]
  007f:0fd3  PUSH SS
  007f:0fd4  PUSH AX
  007f:0fd5  CALLF 0x01c8:0002
  007f:0fda  MOV AX,word ptr [BP + -0x16]
  007f:0fdd  DEC AX
  007f:0fde  MOV word ptr [BP + -0x16],AX
  007f:0fe1  LES BX,[BP + 0x1a]
  007f:0fe4  PUSH ES
  007f:0fe5  PUSH BX
  007f:0fe6  LES BX,[BP + 0x16]
  007f:0fe9  PUSH ES
  007f:0fea  PUSH BX
  007f:0feb  PUSH AX
  007f:0fec  CALLF 0x007f:0d01
  007f:0ff1  JMP 0x007f:1151
  007f:0ff4  MOV AL,byte ptr [BP + 0x8]
  007f:0ff7  RCR AL,0x1
  007f:0ff9  JNC 0x007f:103a
  007f:0ffb  LES BX,[BP + 0x1a]
  007f:0ffe  PUSH ES
  007f:0fff  PUSH BX
  007f:1000  LES BX,[BP + 0x12]
  007f:1003  PUSH ES
  007f:1004  PUSH BX
  007f:1005  MOV AL,0x0
  007f:1007  PUSH AX
  007f:1008  MOV AX,0x0
  007f:100b  MOV DX,AX
  007f:100d  PUSH DX
  007f:100e  PUSH AX
  007f:100f  LEA AX,[BP + 0xe]
  007f:1012  PUSH SS
  007f:1013  PUSH AX
  007f:1014  LEA AX,[BP + 0xa]
  007f:1017  PUSH SS
  007f:1018  PUSH AX
  007f:1019  MOV AL,0xff
  007f:101b  PUSH AX
  007f:101c  CALLF 0x014e:0002
  007f:1021  MOV word ptr [BP + -0x1a],AX
  007f:1024  CMP AX,-0x1
  007f:1027  JG 0x007f:102e
  007f:1029  CMP AX,0xfdd4
  007f:102c  JNZ 0x007f:0ff1
  007f:102e  CMP word ptr [BP + -0x1a],-0x1
  007f:1032  MOV AL,0xff
  007f:1034  JG 0x007f:1037
  007f:1036  INC AX
  007f:1037  MOV byte ptr [BP + -0x37],AL
  007f:103a  MOV AL,byte ptr [BP + -0x37]
  007f:103d  RCR AL,0x1
  007f:103f  JNC 0x007f:108f
  007f:1041  LES BX,[BP + 0x16]
  007f:1044  MOV AL,byte ptr ES:[BX + 0x3b]
  007f:1048  LES BX,[BP + 0xe]
  007f:104b  CMP AL,byte ptr ES:[BX + 0x5]
  007f:104f  JNZ 0x007f:108f
  007f:1051  LES BX,[BP + -0x14]
  007f:1054  LEA AX,[BX + 0x4]
  007f:1057  PUSH ES
  007f:1058  PUSH AX
  007f:1059  LES BX,[BP + -0x14]
  007f:105c  PUSH ES
  007f:105d  PUSH BX
  007f:105e  CALLF 0x01e2:0026
  007f:1063  MOV word ptr [BP + -0x18],AX
  007f:1066  LES BX,[BP + -0x4]
  007f:1069  PUSH ES
  007f:106a  PUSH BX
  007f:106b  LEA CX,[BP + -0xc]
  007f:106e  PUSH SS
  007f:106f  PUSH CX
  007f:1070  LEA CX,[BP + 0xe]
  007f:1073  PUSH SS
  007f:1074  PUSH CX
  007f:1075  PUSH AX
  007f:1076  MOV AX,0x4
  007f:1079  PUSH AX
  007f:107a  MOV AL,0xff
  007f:107c  PUSH AX
  007f:107d  CALLF 0x01cc:0002
  007f:1082  MOV word ptr [BP + -0x1a],AX
  007f:1085  CMP AX,0x2
  007f:1088  JNZ 0x007f:108f
  007f:108a  MOV AX,0xfdd7
  007f:108d  JMP 0x007f:10c1
  007f:108f  LES BX,[BP + 0x1a]
  007f:1092  PUSH ES
  007f:1093  PUSH BX
  007f:1094  LES BX,[BP + 0x16]
  007f:1097  PUSH ES
  007f:1098  PUSH BX
  007f:1099  LES BX,[BP + 0xe]
  007f:109c  PUSH ES
  007f:109d  PUSH BX
  007f:109e  LES BX,[BP + 0xa]
  007f:10a1  PUSH ES
  007f:10a2  PUSH BX
  007f:10a3  LES BX,[BP + 0x12]
  007f:10a6  PUSH ES
  007f:10a7  PUSH BX
  007f:10a8  LEA AX,[BP + -0x36]
  007f:10ab  PUSH SS
  007f:10ac  PUSH AX
  007f:10ad  CALL 0x007f:0a56
  007f:10b0  MOV word ptr [BP + -0x1a],AX
  007f:10b3  CMP AX,-0x1
  007f:10b6  JLE 0x007f:1130
  007f:10b8  CMP byte ptr [BP + -0x1c],0x0
  007f:10bc  JNZ 0x007f:10c4
  007f:10be  MOV AX,0xfdd8
  007f:10c1  JMP 0x007f:1151
  007f:10c4  MOV AL,byte ptr [BP + -0x37]
  007f:10c7  RCR AL,0x1
  007f:10c9  JNC 0x007f:1132
  007f:10cb  LES BX,[BP + -0x14]
  007f:10ce  LEA AX,[BX + 0x4]
  007f:10d1  PUSH ES
  007f:10d2  PUSH AX
  007f:10d3  LES BX,[BP + -0x14]
  007f:10d6  PUSH ES
  007f:10d7  PUSH BX
  007f:10d8  CALLF 0x01e2:0026
  007f:10dd  MOV word ptr [BP + -0x18],AX
  007f:10e0  LES BX,[BP + -0x8]
  007f:10e3  PUSH ES
  007f:10e4  PUSH BX
  007f:10e5  LEA CX,[BP + -0x10]
  007f:10e8  PUSH SS
  007f:10e9  PUSH CX
  007f:10ea  LEA CX,[BP + 0xe]
  007f:10ed  PUSH SS
  007f:10ee  PUSH CX
  007f:10ef  PUSH AX
  007f:10f0  MOV AX,0x4
  007f:10f3  PUSH AX
  007f:10f4  MOV AL,0xff
  007f:10f6  PUSH AX
  007f:10f7  CALLF 0x01cc:0002
  007f:10fc  MOV word ptr [BP + -0x1a],AX
  007f:10ff  CMP AX,0x2
  007f:1102  JNZ 0x007f:1132
  007f:1104  LES BX,[BP + -0x8]
  007f:1107  PUSH ES
  007f:1108  PUSH BX
  007f:1109  LEA AX,[BP + -0x16]
  007f:110c  PUSH SS
  007f:110d  PUSH AX
  007f:110e  CALLF 0x01c8:0002
  007f:1113  MOV AX,word ptr [BP + -0x16]
  007f:1116  DEC AX
  007f:1117  MOV word ptr [BP + -0x16],AX
  007f:111a  LES BX,[BP + 0x1a]
  007f:111d  PUSH ES
  007f:111e  PUSH BX
  007f:111f  LES BX,[BP + 0x16]
  007f:1122  PUSH ES
  007f:1123  PUSH BX
  007f:1124  PUSH AX
  007f:1125  CALLF 0x007f:0bf6
  007f:112a  MOV word ptr [BP + -0x1a],AX
  007f:112d  CMP AX,-0x1
  007f:1130  JLE 0x007f:1151
  007f:1132  LES BX,[BP + 0x1a]
  007f:1135  PUSH ES
  007f:1136  PUSH BX
  007f:1137  LES BX,[BP + 0x16]
  007f:113a  PUSH ES
  007f:113b  PUSH BX
  007f:113c  LEA AX,[BP + -0x36]
  007f:113f  PUSH SS
  007f:1140  PUSH AX
  007f:1141  CALLF 0x007f:0c74
  007f:1146  MOV word ptr [BP + -0x1a],AX
  007f:1149  CMP AX,-0x1
  007f:114c  JLE 0x007f:1151
  007f:114e  MOV AX,0x2
  007f:1151  MOV SP,BP
  007f:1153  POP BP
  007f:1154  POP DS
  007f:1155  RETF 0x16

FUN_007f_1158:
  007f:1158  PUSH BP
  007f:1159  MOV BP,SP
  007f:115b  PUSH CX
  007f:115c  PUSH CX
  007f:115d  LES BX,[BP + 0x8]
  007f:1160  LES AX,ES:[BX + 0x2]
  007f:1164  MOV word ptr [BP + -0x4],AX
  007f:1167  MOV word ptr [BP + -0x2],ES
  007f:116a  LES BX,[BP + 0x8]
  007f:116d  PUSH ES
  007f:116e  PUSH BX
  007f:116f  LES BX,[BP + 0x4]
  007f:1172  PUSH ES
  007f:1173  PUSH BX
  007f:1174  LES BX,[BP + -0x4]
  007f:1177  LEA AX,[BX + 0x1c]
  007f:117a  PUSH ES
  007f:117b  PUSH AX
  007f:117c  MOV AX,0x0
  007f:117f  MOV DX,AX
  007f:1181  PUSH DX
  007f:1182  PUSH AX
  007f:1183  PUSH DX
  007f:1184  PUSH AX
  007f:1185  MOV AL,0xff
  007f:1187  PUSH AX
  007f:1188  CALLF 0x007f:0f4b
  007f:118d  MOV SP,BP
  007f:118f  POP BP
  007f:1190  RET 0x8

DEROUC_11_MAY_84_1193:
  007f:1193  PUSH DS
  007f:1194  MOV DS,word ptr CS:[0x0]
  007f:1199  PUSH BP
  007f:119a  MOV BP,SP
  007f:119c  SUB SP,0x40
  007f:119f  LES BX,[BP + 0x8]
  007f:11a2  PUSH ES
  007f:11a3  PUSH BX
  007f:11a4  LEA AX,[BP + -0x40]
  007f:11a7  PUSH SS
  007f:11a8  PUSH AX
  007f:11a9  CALLF 0x007f:0306
  007f:11ae  MOV word ptr [BP + -0x2],AX
  007f:11b1  CMP AX,-0x1
  007f:11b4  JLE 0x007f:11b9
  007f:11b6  JMP 0x007f:129c
  007f:11b9  JMP 0x007f:1259
  007f:11d4  LES BX,[BP + 0x8]
  007f:11d7  PUSH ES
  007f:11d8  PUSH BX
  007f:11d9  LEA AX,[BP + -0x40]
  007f:11dc  PUSH SS
  007f:11dd  PUSH AX
  007f:11de  CALL 0x007f:1158
  007f:11e1  JMP 0x007f:1201
  007f:11e3  LES BX,[BP + 0x8]
  007f:11e6  PUSH ES
  007f:11e7  PUSH BX
  007f:11e8  LEA AX,[BP + -0x40]
  007f:11eb  PUSH SS
  007f:11ec  PUSH AX
  007f:11ed  CALL 0x007f:0ed8
  007f:11f0  JMP 0x007f:11e1
  007f:11f2  LES BX,[BP + 0x8]
  007f:11f5  PUSH ES
  007f:11f6  PUSH BX
  007f:11f7  LEA AX,[BP + -0x40]
  007f:11fa  PUSH SS
  007f:11fb  PUSH AX
  007f:11fc  CALLF 0x0081:0e41
  007f:1201  JMP 0x007f:127f
  007f:1203  LES BX,[BP + 0x8]
  007f:1206  PUSH ES
  007f:1207  PUSH BX
  007f:1208  LEA AX,[BP + -0x40]
  007f:120b  PUSH SS
  007f:120c  PUSH AX
  007f:120d  CALLF 0x0081:0e41
  007f:1212  MOV word ptr [BP + -0x2],AX
  007f:1215  MOV CX,0x2
  007f:1218  CMP AX,CX
  007f:121a  JNZ 0x007f:1289
  007f:121c  LES BX,[BP + 0x8]
  007f:121f  PUSH ES
  007f:1220  PUSH BX
  007f:1221  LEA AX,[BP + -0x40]
  007f:1224  PUSH SS
  007f:1225  PUSH AX
  007f:1226  PUSH CX
  007f:1227  CALLF 0x007f:052d
  007f:122c  MOV word ptr [BP + -0x2],AX
  007f:122f  JMP 0x007f:1264
  007f:1231  LES BX,[BP + 0x8]
  007f:1234  PUSH ES
  007f:1235  PUSH BX
  007f:1236  LEA AX,[BP + -0x40]
  007f:1239  PUSH SS
  007f:123a  PUSH AX
  007f:123b  MOV AX,0x2
  007f:123e  PUSH AX
  007f:123f  CALLF 0x007f:052d
  007f:1244  MOV word ptr [BP + -0x2],AX
  007f:1247  LES BX,[BP + 0x8]
  007f:124a  PUSH ES
  007f:124b  PUSH BX
  007f:124c  CALLF 0x0089:0899
  007f:1251  MOV word ptr [BP + -0x2],AX
  007f:1254  CMP AX,-0x1
  007f:1257  JG 0x007f:1264
  007f:1259  LES BX,[BP + 0x8]
  007f:125c  PUSH ES
  007f:125d  PUSH BX
  007f:125e  PUSH AX
  007f:125f  CALLF 0x0182:0002
  007f:1264  MOV SP,BP
  007f:1266  POP BP
  007f:1267  POP DS
  007f:1268  RETF 0x4
  007f:126b  MOV word ptr [BP + -0x2],0x2
  007f:1270  JMP 0x007f:1289
  007f:1272  LES BX,[BP + 0x8]
  007f:1275  PUSH ES
  007f:1276  PUSH BX
  007f:1277  LEA AX,[BP + -0x40]
  007f:127a  PUSH SS
  007f:127b  PUSH AX
  007f:127c  CALL 0x007f:0612
  007f:127f  MOV word ptr [BP + -0x2],AX
  007f:1282  JMP 0x007f:1289
  007f:1284  MOV word ptr [BP + -0x2],0xfef9
  007f:1289  MOV AX,word ptr [BP + -0x2]
  007f:128c  CMP AX,-0x1
  007f:128f  JG 0x007f:129c
  007f:1291  LES BX,[BP + 0x8]
  007f:1294  PUSH ES
  007f:1295  PUSH BX
  007f:1296  PUSH AX
  007f:1297  CALLF 0x0182:0002
  007f:129c  LES BX,[BP + 0x8]
  007f:129f  PUSH ES
  007f:12a0  PUSH BX
  007f:12a1  CALLF 0x004b:0a1c
  007f:12a6  MOV AH,0x0
  007f:12a8  SHL AX,0x1
  007f:12aa  MOV BX,AX
  007f:12ac  JMP word ptr CS:[BX + 0x11bc]
