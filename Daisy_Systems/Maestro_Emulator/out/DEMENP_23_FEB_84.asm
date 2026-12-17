
FUN_005d_0002:
  005d:0002  PUSH BP
  005d:0003  MOV BP,SP
  005d:0005  SUB SP,0x12
  005d:0008  MOV CX,0xa
  005d:000b  MOV word ptr [BP + -0xe],CX
  005d:000e  MOV AX,0x2
  005d:0011  MOV word ptr [BP + -0x10],AX
  005d:0014  MOV AX,0xffff
  005d:0017  XOR DX,DX
  005d:0019  DIV CX
  005d:001b  MOV word ptr [BP + -0x12],AX
  005d:001e  LES BX,[BP + 0x4]
  005d:0021  PUSH ES
  005d:0022  PUSH BX
  005d:0023  PUSH CX
  005d:0024  MOV DI,0x2
  005d:0027  PUSH DI
  005d:0028  MOV CX,0x10
  005d:002b  PUSH CX
  005d:002c  PUSH CX
  005d:002d  PUSH AX
  005d:002e  CALLF 0x01b2:0002
  005d:0033  MOV word ptr [BP + -0xc],AX
  005d:0036  CMP AX,-0x1
  005d:0039  JLE 0x005d:0091
  005d:003b  MOV AX,0x0
  005d:003e  MOV DX,AX
  005d:0040  MOV word ptr [BP + -0x8],AX
  005d:0043  MOV word ptr [BP + -0x6],DX
  005d:0046  LES BX,[BP + 0xa]
  005d:0049  PUSH ES
  005d:004a  PUSH BX
  005d:004b  LES BX,[BP + -0x8]
  005d:004e  PUSH ES
  005d:004f  PUSH BX
  005d:0050  PUSH word ptr [BP + 0x8]
  005d:0053  MOV AL,0xff
  005d:0055  PUSH AX
  005d:0056  CALLF 0x0130:0002
  005d:005b  MOV word ptr [BP + -0x8],BX
  005d:005e  MOV word ptr [BP + -0x6],ES
  005d:0061  MOV AX,ES
  005d:0063  OR AX,BX
  005d:0065  JNZ 0x005d:006a
  005d:0067  JMP 0x005d:00ef
  005d:006a  LES BX,[BP + 0x4]
  005d:006d  PUSH ES
  005d:006e  PUSH BX
  005d:006f  LEA AX,[BP + -0x4]
  005d:0072  PUSH SS
  005d:0073  PUSH AX
  005d:0074  CALLF 0x01c6:0002
  005d:0079  MOV word ptr [BP + -0xc],AX
  005d:007c  CMP AX,-0x1
  005d:007f  JG 0x005d:0093
  005d:0081  LES BX,[BP + 0x4]
  005d:0084  PUSH ES
  005d:0085  PUSH BX
  005d:0086  CALLF 0x01b4:0002
  005d:008b  MOV word ptr [BP + -0xa],AX
  005d:008e  MOV AX,word ptr [BP + -0xc]
  005d:0091  JMP 0x005d:00f2
  005d:0093  LES BX,[BP + -0x8]
  005d:0096  MOV AX,word ptr ES:[BX + 0x12]
  005d:009a  MUL word ptr ES:[BX + 0x14]
  005d:009e  LES SI,[BP + -0x4]
  005d:00a1  MOV word ptr ES:[SI + 0x3],AX
  005d:00a5  SHL AX,0x1
  005d:00a7  MOV DI,AX
  005d:00a9  PUSH ES
  005d:00aa  LES BX,[BP + -0x8]
  005d:00ad  MOV AX,word ptr ES:[BX + DI + 0x16]
  005d:00b1  POP ES
  005d:00b2  MOV word ptr ES:[SI],AX
  005d:00b5  CMP byte ptr [BP + 0x8],0x3
  005d:00b9  JNZ 0x005d:00c1
  005d:00bb  MOV byte ptr ES:[SI + 0x2],AL
  005d:00bf  JMP 0x005d:00cf
  005d:00c1  LES BX,[BP + -0x8]
  005d:00c4  MOV AL,byte ptr ES:[BX + 0x4]
  005d:00c8  LES BX,[BP + -0x4]
  005d:00cb  MOV byte ptr ES:[BX + 0x2],AL
  005d:00cf  LES BX,[BP + -0x4]
  005d:00d2  MOV byte ptr ES:[BX + 0x5],0x2
  005d:00d7  PUSH ES
  005d:00d8  LES SI,[BP + -0x8]
  005d:00db  LEA AX,[SI + 0x16]
  005d:00de  PUSH ES
  005d:00df  MOV ES,word ptr [BP + -0x14]
  005d:00e2  MOV word ptr ES:[BX + 0x6],AX
  005d:00e6  POP DX
  005d:00e7  MOV word ptr ES:[BX + 0x8],DX
  005d:00eb  POP CX
  005d:00ec  JMP 0x005d:0046
  005d:00ef  MOV AX,0x2
  005d:00f2  MOV SP,BP
  005d:00f4  POP BP
  005d:00f5  RET 0xa

FUN_005d_00f8:
  005d:00f8  PUSH BP
  005d:00f9  MOV BP,SP
  005d:00fb  SUB SP,0x16
  005d:00fe  MOV CX,0xa
  005d:0101  MOV word ptr [BP + -0x12],CX
  005d:0104  MOV AX,0x2
  005d:0107  MOV word ptr [BP + -0x14],AX
  005d:010a  MOV AX,0xffff
  005d:010d  XOR DX,DX
  005d:010f  DIV CX
  005d:0111  MOV word ptr [BP + -0x16],AX
  005d:0114  LES BX,[BP + 0x4]
  005d:0117  PUSH ES
  005d:0118  PUSH BX
  005d:0119  PUSH CX
  005d:011a  MOV DI,0x2
  005d:011d  PUSH DI
  005d:011e  MOV CX,0x10
  005d:0121  PUSH CX
  005d:0122  PUSH CX
  005d:0123  PUSH AX
  005d:0124  CALLF 0x01b2:0002
  005d:0129  MOV word ptr [BP + -0x10],AX
  005d:012c  CMP AX,-0x1
  005d:012f  JLE 0x005d:018c
  005d:0131  MOV word ptr [BP + -0xc],0x0
  005d:0136  MOV AX,0x0
  005d:0139  MOV DX,AX
  005d:013b  MOV word ptr [BP + -0x8],AX
  005d:013e  MOV word ptr [BP + -0x6],DX
  005d:0141  LES BX,[BP + 0x8]
  005d:0144  PUSH ES
  005d:0145  PUSH BX
  005d:0146  LES BX,[BP + -0x8]
  005d:0149  PUSH ES
  005d:014a  PUSH BX
  005d:014b  MOV AL,0x8
  005d:014d  PUSH AX
  005d:014e  MOV AL,0xff
  005d:0150  PUSH AX
  005d:0151  CALLF 0x0130:0002
  005d:0156  MOV word ptr [BP + -0x8],BX
  005d:0159  MOV word ptr [BP + -0x6],ES
  005d:015c  MOV AX,ES
  005d:015e  OR AX,BX
  005d:0160  JNZ 0x005d:0165
  005d:0162  JMP 0x005d:01ef
  005d:0165  LES BX,[BP + 0x4]
  005d:0168  PUSH ES
  005d:0169  PUSH BX
  005d:016a  LEA AX,[BP + -0x4]
  005d:016d  PUSH SS
  005d:016e  PUSH AX
  005d:016f  CALLF 0x01c6:0002
  005d:0174  MOV word ptr [BP + -0x10],AX
  005d:0177  CMP AX,-0x1
  005d:017a  JG 0x005d:018e
  005d:017c  LES BX,[BP + 0x4]
  005d:017f  PUSH ES
  005d:0180  PUSH BX
  005d:0181  CALLF 0x01b4:0002
  005d:0186  MOV word ptr [BP + -0xe],AX
  005d:0189  MOV AX,word ptr [BP + -0x10]
  005d:018c  JMP 0x005d:01f2
  005d:018e  LES BX,[BP + -0x8]
  005d:0191  LEA DI,[BX + 0x1e]
  005d:0194  MOV AL,0x20
  005d:0196  MOV CX,0x10
  005d:0199  CLD
  005d:019a  MOV DX,CX
  005d:019c  JCXZ 0x005d:01a4
  005d:019e  SCASB.REPNE ES:DI
  005d:01a0  JNZ 0x005d:019a
  005d:01a2  SUB DX,CX
  005d:01a4  DEC DX
  005d:01a5  MOV word ptr [BP + -0xa],DX
  005d:01a8  CMP DX,-0x1
  005d:01ab  JNZ 0x005d:01b2
  005d:01ad  MOV word ptr [BP + -0xa],0x10
  005d:01b2  MOV AX,word ptr [BP + -0xa]
  005d:01b5  LES BX,[BP + -0x4]
  005d:01b8  MOV word ptr ES:[BX + 0x3],AX
  005d:01bc  MOV AX,word ptr [BP + -0xc]
  005d:01bf  MOV word ptr ES:[BX],AX
  005d:01c2  PUSH ES
  005d:01c3  LES SI,[BP + -0x8]
  005d:01c6  MOV AL,byte ptr ES:[SI + 0x1d]
  005d:01ca  POP ES
  005d:01cb  MOV byte ptr ES:[BX + 0x2],AL
  005d:01cf  MOV byte ptr ES:[BX + 0x5],0x1
  005d:01d4  PUSH ES
  005d:01d5  LES SI,[BP + -0x8]
  005d:01d8  LEA AX,[SI + 0x1e]
  005d:01db  PUSH ES
  005d:01dc  MOV ES,word ptr [BP + -0x18]
  005d:01df  MOV word ptr ES:[BX + 0x6],AX
  005d:01e3  POP DX
  005d:01e4  MOV word ptr ES:[BX + 0x8],DX
  005d:01e8  INC word ptr [BP + -0xc]
  005d:01eb  POP CX
  005d:01ec  JMP 0x005d:0141
  005d:01ef  MOV AX,0x2
  005d:01f2  MOV SP,BP
  005d:01f4  POP BP
  005d:01f5  RET 0x8

FUN_005d_01f8:
  005d:01f8  PUSH BP
  005d:01f9  MOV BP,SP
  005d:01fb  SUB SP,0x22
  005d:01fe  MOV CX,0xa
  005d:0201  MOV word ptr [BP + -0x1e],CX
  005d:0204  MOV AX,0x2
  005d:0207  MOV word ptr [BP + -0x20],AX
  005d:020a  MOV AX,0xffff
  005d:020d  XOR DX,DX
  005d:020f  DIV CX
  005d:0211  MOV word ptr [BP + -0x22],AX
  005d:0214  LES BX,[BP + 0x4]
  005d:0217  PUSH ES
  005d:0218  PUSH BX
  005d:0219  PUSH CX
  005d:021a  MOV DI,0x2
  005d:021d  PUSH DI
  005d:021e  MOV CX,0x10
  005d:0221  PUSH CX
  005d:0222  PUSH CX
  005d:0223  PUSH AX
  005d:0224  CALLF 0x01b2:0002
  005d:0229  MOV word ptr [BP + -0x1c],AX
  005d:022c  CMP AX,-0x1
  005d:022f  JG 0x005d:0234
  005d:0231  JMP 0x005d:033f
  005d:0234  LES BX,[BP + 0x8]
  005d:0237  PUSH ES
  005d:0238  PUSH BX
  005d:0239  MOV AX,0x0
  005d:023c  MOV DX,AX
  005d:023e  PUSH DX
  005d:023f  PUSH AX
  005d:0240  MOV AL,0x1
  005d:0242  PUSH AX
  005d:0243  MOV AL,0xff
  005d:0245  PUSH AX
  005d:0246  CALLF 0x0130:0002
  005d:024b  MOV word ptr [BP + -0x8],BX
  005d:024e  MOV word ptr [BP + -0x6],ES
  005d:0251  MOV AX,ES
  005d:0253  OR AX,BX
  005d:0255  JZ 0x005d:027c
  005d:0257  LES BX,[BP + 0xc]
  005d:025a  PUSH ES
  005d:025b  PUSH BX
  005d:025c  LES BX,[BP + -0x8]
  005d:025f  PUSH word ptr ES:[BX + 0xe]
  005d:0263  CALLF 0x00fa:0002
  005d:0268  MOV word ptr [BP + -0xc],BX
  005d:026b  MOV word ptr [BP + -0xa],ES
  005d:026e  MOV AX,ES
  005d:0270  OR AX,BX
  005d:0272  JZ 0x005d:027c
  005d:0274  LES BX,[BP + -0xc]
  005d:0277  CMP word ptr ES:[BX + 0x4],0x0
  005d:027c  JNZ 0x005d:0281
  005d:027e  JMP 0x005d:033c
  005d:0281  LES BX,[BP + -0xc]
  005d:0284  PUSH ES
  005d:0285  PUSH BX
  005d:0286  MOV AX,0xc
  005d:0289  PUSH AX
  005d:028a  CALLF 0x01e2:0002
  005d:028f  MOV word ptr [BP + -0x10],BX
  005d:0292  MOV word ptr [BP + -0xe],ES
  005d:0295  MOV word ptr [BP + -0x16],0x0
  005d:029a  LES BX,[BP + -0xc]
  005d:029d  MOV AX,word ptr ES:[BX + 0x4]
  005d:02a1  CMP AX,word ptr [BP + -0x16]
  005d:02a4  JA 0x005d:02a9
  005d:02a6  JMP 0x005d:033c
  005d:02a9  LES BX,[BP + 0x4]
  005d:02ac  PUSH ES
  005d:02ad  PUSH BX
  005d:02ae  LEA AX,[BP + -0x4]
  005d:02b1  PUSH SS
  005d:02b2  PUSH AX
  005d:02b3  CALLF 0x01c6:0002
  005d:02b8  MOV word ptr [BP + -0x1c],AX
  005d:02bb  CMP AX,-0x1
  005d:02be  JG 0x005d:02d2
  005d:02c0  LES BX,[BP + 0x4]
  005d:02c3  PUSH ES
  005d:02c4  PUSH BX
  005d:02c5  CALLF 0x01b4:0002
  005d:02ca  MOV word ptr [BP + -0x1a],AX
  005d:02cd  MOV AX,word ptr [BP + -0x1c]
  005d:02d0  JMP 0x005d:033f
  005d:02d2  MOV AX,word ptr [BP + -0x16]
  005d:02d5  MOV CX,0x13
  005d:02d8  MUL CX
  005d:02da  LES BX,[BP + -0x10]
  005d:02dd  MOV SI,AX
  005d:02df  LEA BX,[BX + SI]
  005d:02e1  MOV word ptr [BP + -0x14],BX
  005d:02e4  MOV word ptr [BP + -0x12],ES
  005d:02e7  LEA DI,[BX + 0x6]
  005d:02ea  MOV AL,0x20
  005d:02ec  MOV CX,0x8
  005d:02ef  CLD
  005d:02f0  MOV DX,CX
  005d:02f2  JCXZ 0x005d:02fa
  005d:02f4  SCASB.REPNE ES:DI
  005d:02f6  JNZ 0x005d:02f0
  005d:02f8  SUB DX,CX
  005d:02fa  DEC DX
  005d:02fb  MOV word ptr [BP + -0x18],DX
  005d:02fe  CMP DX,-0x1
  005d:0301  JNZ 0x005d:0308
  005d:0303  MOV word ptr [BP + -0x18],0x8
  005d:0308  MOV AX,word ptr [BP + -0x18]
  005d:030b  LES BX,[BP + -0x4]
  005d:030e  MOV word ptr ES:[BX + 0x3],AX
  005d:0312  MOV AX,word ptr [BP + -0x16]
  005d:0315  MOV word ptr ES:[BX],AX
  005d:0318  MOV byte ptr ES:[BX + 0x2],AL
  005d:031c  MOV byte ptr ES:[BX + 0x5],0x1
  005d:0321  PUSH ES
  005d:0322  LES SI,[BP + -0x14]
  005d:0325  LEA AX,[SI + 0x6]
  005d:0328  PUSH ES
  005d:0329  MOV ES,word ptr [BP + -0x24]
  005d:032c  MOV word ptr ES:[BX + 0x6],AX
  005d:0330  POP DX
  005d:0331  MOV word ptr ES:[BX + 0x8],DX
  005d:0335  INC word ptr [BP + -0x16]
  005d:0338  POP CX
  005d:0339  JMP 0x005d:029a
  005d:033c  MOV AX,0x2
  005d:033f  MOV SP,BP
  005d:0341  POP BP
  005d:0342  RET 0xc

FUN_005d_0345:
  005d:0345  PUSH BP
  005d:0346  MOV BP,SP
  005d:0348  SUB SP,0x2e
  005d:034b  MOV AX,0x0
  005d:034e  MOV DX,AX
  005d:0350  LES BX,[BP + 0x4]
  005d:0353  MOV word ptr ES:[BX],AX
  005d:0356  MOV word ptr ES:[BX + 0x2],DX
  005d:035a  MOV AX,word ptr [BP + 0xe]
  005d:035d  ADD AX,word ptr [BP + 0x8]
  005d:0360  MOV word ptr [BP + -0x16],AX
  005d:0363  JNZ 0x005d:0368
  005d:0365  JMP 0x005d:06a1
  005d:0368  LES BX,[BP + 0x14]
  005d:036b  LES BX,ES:[BX + 0x2]
  005d:036f  MOV word ptr [BP + -0x4],BX
  005d:0372  MOV word ptr [BP + -0x2],ES
  005d:0375  LES AX,ES:[BX + 0x7a]
  005d:0379  MOV word ptr [BP + -0x8],AX
  005d:037c  MOV word ptr [BP + -0x6],ES
  005d:037f  MOV word ptr [BP + -0xe],0x5
  005d:0384  MOV word ptr [BP + -0x12],0x0
  005d:0389  MOV AX,word ptr [BP + -0x12]
  005d:038c  CMP word ptr [BP + 0x8],AX
  005d:038f  JBE 0x005d:03b2
  005d:0391  MOV CX,0xa
  005d:0394  MUL CX
  005d:0396  MOV SI,AX
  005d:0398  LES BX,[BP + 0xa]
  005d:039b  CMP word ptr ES:[BX + SI],-0x1
  005d:039f  JZ 0x005d:03ad
  005d:03a1  MOV DX,word ptr ES:[BX + SI + 0x3]
  005d:03a5  CMP DX,word ptr [BP + -0xe]
  005d:03a8  JBE 0x005d:03ad
  005d:03aa  MOV word ptr [BP + -0xe],DX
  005d:03ad  INC word ptr [BP + -0x12]
  005d:03b0  JMP 0x005d:0389
  005d:03b2  MOV AX,word ptr [BP + -0xe]
  005d:03b5  ADD AX,0x5
  005d:03b8  LES BX,[BP + -0x8]
  005d:03bb  ADD AX,word ptr ES:[BX + 0x4]
  005d:03bf  MOV word ptr [BP + -0x14],AX
  005d:03c2  MUL word ptr [BP + -0x16]
  005d:03c5  ADD AX,0xe
  005d:03c8  MOV DX,0x0
  005d:03cb  MOV word ptr [BP + -0x1e],AX
  005d:03ce  MOV word ptr [BP + -0x1c],DX
  005d:03d1  LEA CX,[BP + -0x1a]
  005d:03d4  PUSH SS
  005d:03d5  PUSH CX
  005d:03d6  PUSH DX
  005d:03d7  PUSH AX
  005d:03d8  MOV AX,0x0
  005d:03db  PUSH AX
  005d:03dc  CALLF 0x01fa:0087
  005d:03e1  CMP AX,-0x1
  005d:03e4  JG 0x005d:03ec
  005d:03e6  MOV AX,0xfe87
  005d:03e9  JMP 0x005d:06a4
  005d:03ec  MOV AX,0x0
  005d:03ef  LES DI,[BP + -0x1a]
  005d:03f2  MOV CX,word ptr [BP + -0x1e]
  005d:03f5  CLD
  005d:03f6  STOSB.REP ES:DI
  005d:03f8  LES AX,[BP + -0x1a]
  005d:03fb  PUSH ES
  005d:03fc  LES BX,[BP + 0x4]
  005d:03ff  MOV word ptr ES:[BX],AX
  005d:0402  POP DX
  005d:0403  MOV word ptr ES:[BX + 0x2],DX
  005d:0407  PUSH DX
  005d:0408  PUSH AX
  005d:0409  MOV AX,0xe
  005d:040c  PUSH AX
  005d:040d  CALLF 0x01e2:0002
  005d:0412  PUSH ES
  005d:0413  LES SI,[BP + -0x1a]
  005d:0416  MOV word ptr ES:[SI],BX
  005d:0419  POP DX
  005d:041a  MOV word ptr ES:[SI + 0x2],DX
  005d:041e  MOV AX,word ptr [BP + -0x14]
  005d:0421  SUB AX,0x2
  005d:0424  MOV word ptr ES:[SI + 0x4],AX
  005d:0428  MOV AX,word ptr [BP + -0x14]
  005d:042b  MOV word ptr ES:[SI + 0x6],AX
  005d:042f  MOV AX,0x0
  005d:0432  MOV word ptr ES:[SI + 0x8],AX
  005d:0436  MOV CX,word ptr [BP + -0x16]
  005d:0439  MOV word ptr ES:[SI + 0xa],CX
  005d:043d  MOV word ptr ES:[SI + 0xc],AX
  005d:0441  MOV word ptr [BP + -0x28],BX
  005d:0444  MOV word ptr [BP + -0x26],DX
  005d:0447  MOV word ptr [BP + -0x12],AX
  005d:044a  MOV AX,word ptr [BP + -0x12]
  005d:044d  CMP word ptr [BP + 0xe],AX
  005d:0450  JA 0x005d:0455
  005d:0452  JMP 0x005d:05e4
  005d:0455  MOV CX,0xa
  005d:0458  MUL CX
  005d:045a  LES BX,[BP + 0x10]
  005d:045d  MOV SI,AX
  005d:045f  LEA BX,[BX + SI]
  005d:0461  MOV word ptr [BP + -0xc],BX
  005d:0464  MOV word ptr [BP + -0xa],ES
  005d:0467  MOV AX,0x0
  005d:046a  MOV word ptr [BP + -0x20],AX
  005d:046d  MOV CX,word ptr ES:[BX]
  005d:0470  MOV word ptr [BP + -0x24],CX
  005d:0473  CMP CX,-0x1
  005d:0476  JNZ 0x005d:047b
  005d:0478  JMP 0x005d:056f
  005d:047b  MOV CX,0x0
  005d:047e  MOV DX,CX
  005d:0480  MOV word ptr [BP + -0x2c],CX
  005d:0483  MOV word ptr [BP + -0x2a],DX
  005d:0486  MOV word ptr [BP + -0x10],AX
  005d:0489  MOV AX,word ptr [BP + -0x10]
  005d:048c  CMP word ptr [BP + 0x8],AX
  005d:048f  JBE 0x005d:04b8
  005d:0491  MOV DI,word ptr [BP + -0x2a]
  005d:0494  OR DI,word ptr [BP + -0x2c]
  005d:0497  JNZ 0x005d:04b8
  005d:0499  MOV CX,0xa
  005d:049c  MUL CX
  005d:049e  LES BX,[BP + 0xa]
  005d:04a1  MOV SI,AX
  005d:04a3  MOV DX,word ptr ES:[BX + SI]
  005d:04a6  CMP DX,word ptr [BP + -0x24]
  005d:04a9  JNZ 0x005d:04b3
  005d:04ab  LEA AX,[BX + SI]
  005d:04ad  MOV word ptr [BP + -0x2c],AX
  005d:04b0  MOV word ptr [BP + -0x2a],ES
  005d:04b3  INC word ptr [BP + -0x10]
  005d:04b6  JMP 0x005d:0489
  005d:04b8  LES AX,[BP + -0x2c]
  005d:04bb  MOV DI,ES
  005d:04bd  OR DI,AX
  005d:04bf  JZ 0x005d:052d
  005d:04c1  MOV BX,AX
  005d:04c3  MOV CX,word ptr ES:[BX + 0x3]
  005d:04c7  OR CX,CX
  005d:04c9  JZ 0x005d:0521
  005d:04cb  LES BX,[BP + -0x28]
  005d:04ce  MOV SI,word ptr [BP + -0x20]
  005d:04d1  MOV byte ptr ES:[BX + SI],0x3a
  005d:04d5  INC SI
  005d:04d6  MOV word ptr [BP + -0x20],SI
  005d:04d9  MOV word ptr [BP + -0x22],CX
  005d:04dc  LES DI,[BP + -0x2c]
  005d:04df  CMP byte ptr ES:[DI + 0x5],0x1
  005d:04e4  JNZ 0x005d:04fe
  005d:04e6  LES SI,ES:[DI + 0x6]
  005d:04ea  PUSH ES
  005d:04eb  LES BX,[BP + -0x28]
  005d:04ee  MOV DI,word ptr [BP + -0x20]
  005d:04f1  LEA DI,[BX + DI]
  005d:04f3  PUSH DS
  005d:04f4  MOV DS,word ptr [BP + -0x30]
  005d:04f7  CLD
  005d:04f8  MOVSB.REP ES:DI,SI
  005d:04fa  POP DS
  005d:04fb  POP CX
  005d:04fc  JMP 0x005d:0519
  005d:04fe  LES BX,[BP + -0x2c]
  005d:0501  LES BX,ES:[BX + 0x6]
  005d:0505  PUSH ES
  005d:0506  PUSH BX
  005d:0507  LES BX,[BP + -0x28]
  005d:050a  MOV SI,word ptr [BP + -0x20]
  005d:050d  LEA AX,[BX + SI]
  005d:050f  PUSH ES
  005d:0510  PUSH AX
  005d:0511  PUSH word ptr [BP + -0x22]
  005d:0514  CALLF 0x0118:0002
  005d:0519  MOV AX,word ptr [BP + -0x22]
  005d:051c  ADD word ptr [BP + -0x20],AX
  005d:051f  JMP 0x005d:052d
  005d:0521  LES BX,[BP + -0x2c]
  005d:0524  MOV AL,byte ptr ES:[BX + 0x2]
  005d:0528  MOV AH,0x0
  005d:052a  MOV word ptr [BP + -0x24],AX
  005d:052d  MOV AX,word ptr [BP + -0x20]
  005d:0530  OR AX,AX
  005d:0532  JNZ 0x005d:0562
  005d:0534  MOV SI,AX
  005d:0536  LES BX,[BP + -0x28]
  005d:0539  MOV byte ptr ES:[BX + SI],0x21
  005d:053d  INC AX
  005d:053e  MOV word ptr [BP + -0x20],AX
  005d:0541  MOV word ptr [BP + -0x22],0x0
  005d:0546  PUSH word ptr [BP + -0x24]
  005d:0549  LEA CX,[BP + -0x22]
  005d:054c  PUSH SS
  005d:054d  PUSH CX
  005d:054e  MOV SI,AX
  005d:0550  LEA AX,[BX + SI]
  005d:0552  PUSH ES
  005d:0553  PUSH AX
  005d:0554  CALLF 0x01e8:0246
  005d:0559  MOV word ptr [BP + -0x2e],AX
  005d:055c  MOV AX,word ptr [BP + -0x22]
  005d:055f  ADD word ptr [BP + -0x20],AX
  005d:0562  LES BX,[BP + -0x28]
  005d:0565  MOV SI,word ptr [BP + -0x20]
  005d:0568  MOV byte ptr ES:[BX + SI],0xd3
  005d:056c  INC word ptr [BP + -0x20]
  005d:056f  LES BX,[BP + -0x28]
  005d:0572  MOV SI,word ptr [BP + -0x20]
  005d:0575  MOV byte ptr ES:[BX + SI],0x2f
  005d:0579  INC SI
  005d:057a  MOV word ptr [BP + -0x20],SI
  005d:057d  LES BX,[BP + 0x14]
  005d:0580  PUSH ES
  005d:0581  PUSH BX
  005d:0582  LES BX,[BP + -0xc]
  005d:0585  PUSH word ptr ES:[BX + 0x2]
  005d:0589  LES BX,[BP + -0x28]
  005d:058c  LEA AX,[BX + SI]
  005d:058e  PUSH ES
  005d:058f  PUSH AX
  005d:0590  LEA AX,[BP + -0x22]
  005d:0593  PUSH SS
  005d:0594  PUSH AX
  005d:0595  CALLF 0x0124:0002
  005d:059a  MOV word ptr [BP + -0x2e],AX
  005d:059d  CMP AX,0x2
  005d:05a0  JL 0x005d:05c9
  005d:05a2  MOV AX,word ptr [BP + -0x20]
  005d:05a5  ADD AX,word ptr [BP + -0x22]
  005d:05a8  MOV word ptr [BP + -0x20],AX
  005d:05ab  LES BX,[BP + -0xc]
  005d:05ae  CMP word ptr ES:[BX],-0x1
  005d:05b2  JNZ 0x005d:05bf
  005d:05b4  MOV SI,AX
  005d:05b6  LES BX,[BP + -0x28]
  005d:05b9  MOV byte ptr ES:[BX + SI],0x85
  005d:05bd  JMP 0x005d:05c9
  005d:05bf  LES BX,[BP + -0x28]
  005d:05c2  MOV SI,word ptr [BP + -0x20]
  005d:05c5  MOV byte ptr ES:[BX + SI],0xd3
  005d:05c9  LES BX,[BP + -0x28]
  005d:05cc  MOV SI,word ptr [BP + -0x14]
  005d:05cf  LEA AX,[BX + SI]
  005d:05d1  MOV word ptr [BP + -0x28],AX
  005d:05d4  MOV word ptr [BP + -0x26],ES
  005d:05d7  LES BX,[BP + -0x1a]
  005d:05da  INC word ptr ES:[BX + 0x8]
  005d:05de  INC word ptr [BP + -0x12]
  005d:05e1  JMP 0x005d:044a
  005d:05e4  MOV word ptr [BP + -0x12],0x0
  005d:05e9  MOV AX,word ptr [BP + -0x12]
  005d:05ec  CMP word ptr [BP + 0x8],AX
  005d:05ef  JA 0x005d:05f4
  005d:05f1  JMP 0x005d:06a1
  005d:05f4  MOV CX,0xa
  005d:05f7  MUL CX
  005d:05f9  LES BX,[BP + 0xa]
  005d:05fc  MOV SI,AX
  005d:05fe  LEA BX,[BX + SI]
  005d:0600  MOV word ptr [BP + -0xc],BX
  005d:0603  MOV word ptr [BP + -0xa],ES
  005d:0606  MOV AX,0x0
  005d:0609  MOV word ptr [BP + -0x20],AX
  005d:060c  MOV CX,word ptr ES:[BX + 0x3]
  005d:0610  MOV word ptr [BP + -0x22],CX
  005d:0613  OR CX,CX
  005d:0615  MOV DL,0xff
  005d:0617  JA 0x005d:061a
  005d:0619  INC DX
  005d:061a  CMP word ptr ES:[BX],-0x1
  005d:061e  MOV AL,0xff
  005d:0620  JNZ 0x005d:0623
  005d:0622  INC AX
  005d:0623  AND AL,DL
  005d:0625  RCR AL,0x1
  005d:0627  JNC 0x005d:069b
  005d:0629  LES BX,[BP + -0x28]
  005d:062c  MOV SI,0x0
  005d:062f  MOV byte ptr ES:[BX + SI],0x3a
  005d:0633  INC SI
  005d:0634  MOV word ptr [BP + -0x20],SI
  005d:0637  LES DI,[BP + -0xc]
  005d:063a  CMP byte ptr ES:[DI + 0x5],0x1
  005d:063f  JNZ 0x005d:0659
  005d:0641  LES SI,ES:[DI + 0x6]
  005d:0645  PUSH ES
  005d:0646  LES BX,[BP + -0x28]
  005d:0649  MOV DI,word ptr [BP + -0x20]
  005d:064c  LEA DI,[BX + DI]
  005d:064e  PUSH DS
  005d:064f  MOV DS,word ptr [BP + -0x30]
  005d:0652  CLD
  005d:0653  MOVSB.REP ES:DI,SI
  005d:0655  POP DS
  005d:0656  POP CX
  005d:0657  JMP 0x005d:0674
  005d:0659  LES BX,[BP + -0xc]
  005d:065c  LES BX,ES:[BX + 0x6]
  005d:0660  PUSH ES
  005d:0661  PUSH BX
  005d:0662  LES BX,[BP + -0x28]
  005d:0665  MOV SI,word ptr [BP + -0x20]
  005d:0668  LEA AX,[BX + SI]
  005d:066a  PUSH ES
  005d:066b  PUSH AX
  005d:066c  PUSH word ptr [BP + -0x22]
  005d:066f  CALLF 0x0118:0002
  005d:0674  MOV AX,word ptr [BP + -0x20]
  005d:0677  ADD AX,word ptr [BP + -0x22]
  005d:067a  MOV word ptr [BP + -0x20],AX
  005d:067d  MOV SI,AX
  005d:067f  LES BX,[BP + -0x28]
  005d:0682  MOV byte ptr ES:[BX + SI],0xd3
  005d:0686  INC word ptr [BP + -0x20]
  005d:0689  MOV SI,word ptr [BP + -0x14]
  005d:068c  LEA AX,[BX + SI]
  005d:068e  MOV word ptr [BP + -0x28],AX
  005d:0691  MOV word ptr [BP + -0x26],ES
  005d:0694  LES BX,[BP + -0x1a]
  005d:0697  INC word ptr ES:[BX + 0x8]
  005d:069b  INC word ptr [BP + -0x12]
  005d:069e  JMP 0x005d:05e9
  005d:06a1  MOV AX,0x2
  005d:06a4  MOV SP,BP
  005d:06a6  POP BP
  005d:06a7  RET 0x14

FUN_005d_06aa:
  005d:06aa  PUSH BP
  005d:06ab  MOV BP,SP
  005d:06ad  PUSH CX
  005d:06ae  LES AX,[BP + 0xe]
  005d:06b1  MOV DI,ES
  005d:06b3  OR DI,AX
  005d:06b5  JZ 0x005d:06c1
  005d:06b7  PUSH ES
  005d:06b8  PUSH AX
  005d:06b9  CALLF 0x01fa:0090
  005d:06be  MOV word ptr [BP + -0x2],AX
  005d:06c1  LES AX,[BP + 0xa]
  005d:06c4  MOV DI,ES
  005d:06c6  OR DI,AX
  005d:06c8  JZ 0x005d:06d4
  005d:06ca  PUSH ES
  005d:06cb  PUSH AX
  005d:06cc  CALLF 0x01fa:0090
  005d:06d1  MOV word ptr [BP + -0x2],AX
  005d:06d4  LES AX,[BP + 0x6]
  005d:06d7  MOV DI,ES
  005d:06d9  OR DI,AX
  005d:06db  JZ 0x005d:06e7
  005d:06dd  PUSH ES
  005d:06de  PUSH AX
  005d:06df  CALLF 0x01fa:0090
  005d:06e4  MOV word ptr [BP + -0x2],AX
  005d:06e7  MOV AX,word ptr [BP + 0x4]
  005d:06ea  MOV SP,BP
  005d:06ec  POP BP
  005d:06ed  RET 0xe

FUN_005d_06f0:
  005d:06f0  PUSH BP
  005d:06f1  MOV BP,SP
  005d:06f3  SUB SP,0x26
  005d:06f6  MOV AX,0x0
  005d:06f9  MOV DX,AX
  005d:06fb  MOV word ptr [BP + -0x18],AX
  005d:06fe  MOV word ptr [BP + -0x16],DX
  005d:0701  MOV word ptr [BP + -0x1c],AX
  005d:0704  MOV word ptr [BP + -0x1a],DX
  005d:0707  MOV word ptr [BP + -0x20],AX
  005d:070a  MOV word ptr [BP + -0x1e],DX
  005d:070d  MOV AX,0x0
  005d:0710  MOV word ptr [BP + -0x22],AX
  005d:0713  MOV word ptr [BP + -0x24],AX
  005d:0716  LES BX,[BP + 0x8]
  005d:0719  PUSH ES
  005d:071a  PUSH BX
  005d:071b  MOV AL,0x2
  005d:071d  PUSH AX
  005d:071e  LEA AX,[BP + -0x14]
  005d:0721  PUSH SS
  005d:0722  PUSH AX
  005d:0723  CALL 0x005d:0002
  005d:0726  MOV word ptr [BP + -0x26],AX
  005d:0729  LES CX,[BP + -0x14]
  005d:072c  MOV word ptr [BP + -0x18],CX
  005d:072f  MOV word ptr [BP + -0x16],ES
  005d:0732  CMP AX,-0x1
  005d:0735  JG 0x005d:073c
  005d:0737  PUSH ES
  005d:0738  PUSH CX
  005d:0739  JMP 0x005d:07df
  005d:073c  MOV AX,word ptr [BP + -0x8]
  005d:073f  MOV word ptr [BP + -0x22],AX
  005d:0742  LES BX,[BP + 0x8]
  005d:0745  CMP byte ptr ES:[BX + 0x5],0x1
  005d:074a  JNZ 0x005d:0758
  005d:074c  PUSH ES
  005d:074d  PUSH BX
  005d:074e  LEA AX,[BP + -0x14]
  005d:0751  PUSH SS
  005d:0752  PUSH AX
  005d:0753  CALL 0x005d:00f8
  005d:0756  JMP 0x005d:078b
  005d:0758  LES BX,[BP + 0x8]
  005d:075b  MOV AL,byte ptr ES:[BX + 0x5]
  005d:075f  CMP AL,0x2
  005d:0761  JZ 0x005d:0767
  005d:0763  CMP AL,0x5
  005d:0765  JNZ 0x005d:077b
  005d:0767  LES BX,[BP + 0xc]
  005d:076a  PUSH ES
  005d:076b  PUSH BX
  005d:076c  LES BX,[BP + 0x8]
  005d:076f  PUSH ES
  005d:0770  PUSH BX
  005d:0771  LEA AX,[BP + -0x14]
  005d:0774  PUSH SS
  005d:0775  PUSH AX
  005d:0776  CALL 0x005d:01f8
  005d:0779  JMP 0x005d:078b
  005d:077b  LES BX,[BP + 0x8]
  005d:077e  PUSH ES
  005d:077f  PUSH BX
  005d:0780  MOV AL,0x3
  005d:0782  PUSH AX
  005d:0783  LEA AX,[BP + -0x14]
  005d:0786  PUSH SS
  005d:0787  PUSH AX
  005d:0788  CALL 0x005d:0002
  005d:078b  MOV word ptr [BP + -0x26],AX
  005d:078e  LES AX,[BP + -0x14]
  005d:0791  MOV word ptr [BP + -0x1c],AX
  005d:0794  MOV word ptr [BP + -0x1a],ES
  005d:0797  MOV CX,word ptr [BP + -0x26]
  005d:079a  CMP CX,-0x1
  005d:079d  JG 0x005d:07b1
  005d:079f  LES BX,[BP + -0x18]
  005d:07a2  PUSH ES
  005d:07a3  PUSH BX
  005d:07a4  LES BX,[BP + -0x1c]
  005d:07a7  PUSH ES
  005d:07a8  PUSH BX
  005d:07a9  LES BX,[BP + -0x20]
  005d:07ac  PUSH ES
  005d:07ad  PUSH BX
  005d:07ae  PUSH CX
  005d:07af  JMP 0x005d:0815
  005d:07b1  MOV AX,word ptr [BP + -0x8]
  005d:07b4  MOV word ptr [BP + -0x24],AX
  005d:07b7  LES BX,[BP + 0xc]
  005d:07ba  PUSH ES
  005d:07bb  PUSH BX
  005d:07bc  LES BX,[BP + -0x18]
  005d:07bf  PUSH ES
  005d:07c0  PUSH BX
  005d:07c1  PUSH word ptr [BP + -0x22]
  005d:07c4  LES BX,[BP + -0x1c]
  005d:07c7  PUSH ES
  005d:07c8  PUSH BX
  005d:07c9  PUSH AX
  005d:07ca  LEA AX,[BP + -0x20]
  005d:07cd  PUSH SS
  005d:07ce  PUSH AX
  005d:07cf  CALL 0x005d:0345
  005d:07d2  MOV word ptr [BP + -0x26],AX
  005d:07d5  CMP AX,-0x1
  005d:07d8  JG 0x005d:07eb
  005d:07da  LES BX,[BP + -0x18]
  005d:07dd  PUSH ES
  005d:07de  PUSH BX
  005d:07df  LES BX,[BP + -0x1c]
  005d:07e2  PUSH ES
  005d:07e3  PUSH BX
  005d:07e4  LES BX,[BP + -0x20]
  005d:07e7  PUSH ES
  005d:07e8  PUSH BX
  005d:07e9  JMP 0x005d:0814
  005d:07eb  LES AX,[BP + -0x20]
  005d:07ee  PUSH ES
  005d:07ef  LES BX,[BP + 0x4]
  005d:07f2  MOV word ptr ES:[BX],AX
  005d:07f5  POP DX
  005d:07f6  MOV word ptr ES:[BX + 0x2],DX
  005d:07fa  MOV AX,0x0
  005d:07fd  MOV DX,AX
  005d:07ff  MOV word ptr [BP + -0x20],AX
  005d:0802  MOV word ptr [BP + -0x1e],DX
  005d:0805  LES BX,[BP + -0x18]
  005d:0808  PUSH ES
  005d:0809  PUSH BX
  005d:080a  LES BX,[BP + -0x1c]
  005d:080d  PUSH ES
  005d:080e  PUSH BX
  005d:080f  PUSH DX
  005d:0810  PUSH AX
  005d:0811  MOV AX,0x2
  005d:0814  PUSH AX
  005d:0815  CALL 0x005d:06aa
  005d:0818  MOV SP,BP
  005d:081a  POP BP
  005d:081b  RET 0xc

DEMENP_23_FEB_84_081e:
  005d:081e  PUSH DS
  005d:081f  MOV DS,word ptr CS:[0x0]
  005d:0824  PUSH BP
  005d:0825  MOV BP,SP
  005d:0827  SUB SP,0xa
  005d:082a  LES BX,[BP + 0xc]
  005d:082d  LES BX,ES:[BX + 0xe9]
  005d:0832  MOV word ptr [BP + -0x4],BX
  005d:0835  MOV word ptr [BP + -0x2],ES
  005d:0838  MOV AX,word ptr ES:[BX + 0x2]
  005d:083c  OR AX,word ptr ES:[BX]
  005d:083f  JZ 0x005d:0846
  005d:0841  CMP byte ptr ES:[BX + 0x18],0xff
  005d:0846  JNZ 0x005d:084b
  005d:0848  JMP 0x005d:08de
  005d:084b  MOV AX,0x0
  005d:084e  MOV DX,AX
  005d:0850  MOV word ptr [BP + -0x8],AX
  005d:0853  MOV word ptr [BP + -0x6],DX
  005d:0856  MOV word ptr [BP + -0xa],0x2
  005d:085b  LES AX,[BP + 0x8]
  005d:085e  MOV DI,ES
  005d:0860  OR DI,AX
  005d:0862  JZ 0x005d:08a1
  005d:0864  MOV BX,AX
  005d:0866  MOV CL,byte ptr ES:[BX + 0x5]
  005d:086a  CMP CL,0x8
  005d:086d  JA 0x005d:08a1
  005d:086f  MOV CH,0x0
  005d:0871  SHL CX,0x1
  005d:0873  MOV BX,CX
  005d:0875  JMP word ptr CS:[BX + 0x87a]
  005d:088c  LES BX,[BP + 0xc]
  005d:088f  PUSH ES
  005d:0890  PUSH BX
  005d:0891  LES BX,[BP + 0x8]
  005d:0894  PUSH ES
  005d:0895  PUSH BX
  005d:0896  LEA AX,[BP + -0x8]
  005d:0899  PUSH SS
  005d:089a  PUSH AX
  005d:089b  CALL 0x005d:06f0
  005d:089e  MOV word ptr [BP + -0xa],AX
  005d:08a1  MOV AX,word ptr [BP + -0xa]
  005d:08a4  CMP AX,-0x1
  005d:08a7  JG 0x005d:08b0
  005d:08a9  LES BX,[BP + 0xc]
  005d:08ac  PUSH ES
  005d:08ad  PUSH BX
  005d:08ae  JMP 0x005d:08d8
  005d:08b0  LES BX,[BP + -0x4]
  005d:08b3  LES BX,ES:[BX]
  005d:08b6  PUSH ES
  005d:08b7  PUSH BX
  005d:08b8  MOV AL,0x3
  005d:08ba  PUSH AX
  005d:08bb  MOV AL,0x5
  005d:08bd  PUSH AX
  005d:08be  LES BX,[BP + -0x8]
  005d:08c1  PUSH ES
  005d:08c2  PUSH BX
  005d:08c3  CALLF 0x00e4:092c
  005d:08c8  MOV word ptr [BP + -0xa],AX
  005d:08cb  CMP AX,-0x1
  005d:08ce  JG 0x005d:08de
  005d:08d0  LES BX,[BP + 0xc]
  005d:08d3  PUSH ES
  005d:08d4  PUSH BX
  005d:08d5  MOV AX,0xfe06
  005d:08d8  PUSH AX
  005d:08d9  CALLF 0x0182:0002
  005d:08de  MOV SP,BP
  005d:08e0  POP BP
  005d:08e1  POP DS
  005d:08e2  RETF 0x8
