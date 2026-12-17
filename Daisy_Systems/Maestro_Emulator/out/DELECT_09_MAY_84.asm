
DELECT_09_MAY_84_0002:
  0051:0002  PUSH DS
  0051:0003  MOV DS,word ptr CS:[0x0]
  0051:0008  PUSH BP
  0051:0009  MOV BP,SP
  0051:000b  SUB SP,0x8
  0051:000e  LES BX,[BP + 0x14]
  0051:0011  LES AX,ES:[BX + 0x2]
  0051:0015  MOV word ptr [BP + -0x4],AX
  0051:0018  MOV word ptr [BP + -0x2],ES
  0051:001b  MOV AL,byte ptr [BP + 0x8]
  0051:001e  RCR AL,0x1
  0051:0020  JC 0x0051:0036
  0051:0022  LES BX,[BP + 0x10]
  0051:0025  PUSH ES
  0051:0026  PUSH BX
  0051:0027  MOV AX,0x7
  0051:002a  PUSH AX
  0051:002b  CALLF 0x01e2:0002
  0051:0030  MOV word ptr [BP + 0x10],BX
  0051:0033  MOV word ptr [BP + 0x12],ES
  0051:0036  MOV AX,word ptr [BP + 0xe]
  0051:0039  OR AX,word ptr [BP + 0xc]
  0051:003c  JNZ 0x0051:005f
  0051:003e  MOV AX,0x0
  0051:0041  LES BX,[BP + 0x10]
  0051:0044  MOV word ptr ES:[BX],AX
  0051:0047  LES BX,[BP + 0x10]
  0051:004a  MOV word ptr ES:[BX + 0x2],AX
  0051:004e  LES BX,[BP + 0x10]
  0051:0051  MOV byte ptr ES:[BX + 0x4],0x5
  0051:0056  LES BX,[BP + 0x10]
  0051:0059  MOV word ptr ES:[BX + 0x5],AX
  0051:005d  JMP 0x0051:0077
  0051:005f  LES BX,[BP + 0xc]
  0051:0062  CMP byte ptr ES:[BX + 0x5],0x7
  0051:0067  JBE 0x0051:007a
  0051:0069  LES BX,[BP + 0x14]
  0051:006c  PUSH ES
  0051:006d  PUSH BX
  0051:006e  MOV AX,0xfe6e
  0051:0071  PUSH AX
  0051:0072  CALLF 0x0182:0002
  0051:0077  JMP 0x0051:0172
  0051:007a  LES BX,[BP + 0xc]
  0051:007d  MOV BL,byte ptr ES:[BX + 0x5]
  0051:0081  MOV BH,0x0
  0051:0083  SHL BX,0x1
  0051:0085  JMP word ptr CS:[BX + 0x8a]
  0051:009a  LES BX,[BP + 0x10]
  0051:009d  MOV byte ptr ES:[BX + 0x4],0x0
  0051:00a2  LES BX,[BP + 0x14]
  0051:00a5  PUSH ES
  0051:00a6  PUSH BX
  0051:00a7  LES BX,[BP + 0xc]
  0051:00aa  PUSH ES
  0051:00ab  PUSH BX
  0051:00ac  PUSH word ptr [BP + 0xa]
  0051:00af  CALLF 0x011e:0002
  0051:00b4  JMP 0x0051:0118
  0051:00b6  LES BX,[BP + -0x4]
  0051:00b9  CMP byte ptr ES:[BX + 0x3],0x0
  0051:00be  JNZ 0x0051:00ca
  0051:00c0  LES BX,[BP + 0x10]
  0051:00c3  MOV byte ptr ES:[BX + 0x4],0x2
  0051:00c8  JMP 0x0051:00d2
  0051:00ca  LES BX,[BP + 0x10]
  0051:00cd  MOV byte ptr ES:[BX + 0x4],0x3
  0051:00d2  LES BX,[BP + 0x10]
  0051:00d5  MOV word ptr ES:[BX + 0x5],0x0
  0051:00db  JMP 0x0051:015b
  0051:00dd  LES BX,[BP + 0x14]
  0051:00e0  PUSH ES
  0051:00e1  PUSH BX
  0051:00e2  LES BX,[BP + 0xc]
  0051:00e5  PUSH ES
  0051:00e6  PUSH BX
  0051:00e7  PUSH word ptr [BP + 0xa]
  0051:00ea  CALLF 0x011e:0002
  0051:00ef  LES BX,[BP + 0x10]
  0051:00f2  MOV word ptr ES:[BX + 0x5],AX
  0051:00f6  LES BX,[BP + 0x10]
  0051:00f9  MOV byte ptr ES:[BX + 0x4],0x4
  0051:00fe  JMP 0x0051:015b
  0051:0100  MOV AX,0x0
  0051:0103  LES BX,[BP + 0x10]
  0051:0106  MOV word ptr ES:[BX],AX
  0051:0109  LES BX,[BP + 0x10]
  0051:010c  MOV word ptr ES:[BX + 0x2],AX
  0051:0110  LES BX,[BP + 0x10]
  0051:0113  MOV byte ptr ES:[BX + 0x4],0x5
  0051:0118  LES BX,[BP + 0x10]
  0051:011b  MOV word ptr ES:[BX + 0x5],AX
  0051:011f  JMP 0x0051:015b
  0051:0121  LES BX,[BP + 0x10]
  0051:0124  MOV byte ptr ES:[BX + 0x4],0x1
  0051:0129  LEA BX,[BP + 0xa]
  0051:012c  MOV word ptr [BP + -0x8],BX
  0051:012f  MOV word ptr [BP + -0x6],SS
  0051:0132  MOV AL,byte ptr SS:[BX]
  0051:0135  MOV AH,0x0
  0051:0137  LES BX,[BP + 0x10]
  0051:013a  MOV word ptr ES:[BX + 0x5],AX
  0051:013e  LES BX,[BP + -0x8]
  0051:0141  CMP byte ptr ES:[BX + 0x1],0xff
  0051:0146  JNZ 0x0051:014f
  0051:0148  MOV word ptr [BP + 0xa],0xffff
  0051:014d  JMP 0x0051:015b
  0051:014f  LES BX,[BP + -0x8]
  0051:0152  MOV AL,byte ptr ES:[BX + 0x1]
  0051:0156  MOV AH,0x0
  0051:0158  MOV word ptr [BP + 0xa],AX
  0051:015b  LES BX,[BP + 0xc]
  0051:015e  MOV AX,word ptr ES:[BX + 0x3]
  0051:0162  LES BX,[BP + 0x10]
  0051:0165  MOV word ptr ES:[BX],AX
  0051:0168  MOV AX,word ptr [BP + 0xa]
  0051:016b  LES BX,[BP + 0x10]
  0051:016e  MOV word ptr ES:[BX + 0x2],AX
  0051:0172  MOV SP,BP
  0051:0174  POP BP
  0051:0175  POP DS
  0051:0176  RETF 0x10

DELECT_09_MAY_84_0179:
  0051:0179  PUSH DS
  0051:017a  MOV DS,word ptr CS:[0x0]
  0051:017f  PUSH BP
  0051:0180  MOV BP,SP
  0051:0182  SUB SP,0x1c
  0051:0185  LES BX,[BP + 0x10]
  0051:0188  PUSH ES
  0051:0189  PUSH BX
  0051:018a  LES BX,[BP + 0xc]
  0051:018d  PUSH word ptr ES:[BX + 0x1]
  0051:0191  LEA AX,[BP + -0x10]
  0051:0194  PUSH SS
  0051:0195  PUSH AX
  0051:0196  LEA AX,[BP + -0xc]
  0051:0199  PUSH SS
  0051:019a  PUSH AX
  0051:019b  MOV AX,0xffff
  0051:019e  PUSH AX
  0051:019f  CALLF 0x015e:06cf
  0051:01a4  MOV word ptr [BP + -0x2],AX
  0051:01a7  CMP AX,0x2
  0051:01aa  JGE 0x0051:01bd
  0051:01ac  LES BX,[BP + 0x10]
  0051:01af  PUSH ES
  0051:01b0  PUSH BX
  0051:01b1  PUSH AX
  0051:01b2  CALLF 0x0182:0002
  0051:01b7  MOV AX,0xffff
  0051:01ba  JMP 0x0051:037b
  0051:01bd  LES AX,[BP + -0xc]
  0051:01c0  PUSH ES
  0051:01c1  PUSH AX
  0051:01c2  MOV BX,AX
  0051:01c4  PUSH word ptr ES:[BX + 0x1]
  0051:01c8  CALLF 0x01e2:0002
  0051:01cd  MOV word ptr [BP + -0x14],BX
  0051:01d0  MOV word ptr [BP + -0x12],ES
  0051:01d3  PUSH ES
  0051:01d4  LES SI,[BP + 0xc]
  0051:01d7  MOV CX,word ptr ES:[SI + 0x1]
  0051:01db  MOV DI,BX
  0051:01dd  PUSH DS
  0051:01de  PUSH ES
  0051:01df  MOV ES,word ptr [BP + -0x1e]
  0051:01e2  POP DS
  0051:01e3  CLD
  0051:01e4  MOVSB.REP ES:DI,SI
  0051:01e6  POP DS
  0051:01e7  POP CX
  0051:01e8  LES BX,[BP + 0xc]
  0051:01eb  PUSH ES
  0051:01ec  PUSH BX
  0051:01ed  MOV AX,0x19
  0051:01f0  PUSH AX
  0051:01f1  CALLF 0x01e2:0002
  0051:01f6  MOV word ptr [BP + -0x18],BX
  0051:01f9  MOV word ptr [BP + -0x16],ES
  0051:01fc  LES BX,[BP + -0x14]
  0051:01ff  PUSH ES
  0051:0200  PUSH BX
  0051:0201  MOV AX,0x19
  0051:0204  PUSH AX
  0051:0205  CALLF 0x01e2:0002
  0051:020a  MOV word ptr [BP + -0x1c],BX
  0051:020d  MOV word ptr [BP + -0x1a],ES
  0051:0210  MOV word ptr [BP + -0x6],0x0
  0051:0215  MOV SI,word ptr [BP + -0x6]
  0051:0218  SHL SI,0x1
  0051:021a  SHL SI,0x1
  0051:021c  LES BX,[BP + -0x18]
  0051:021f  CMP byte ptr ES:[BX + SI],0x4
  0051:0223  JZ 0x0051:022a
  0051:0225  INC word ptr [BP + -0x6]
  0051:0228  JMP 0x0051:0215
  0051:022a  MOV AX,word ptr [BP + -0x6]
  0051:022d  DEC AX
  0051:022e  MOV word ptr [BP + -0x4],AX
  0051:0231  MOV AX,word ptr [BP + -0x6]
  0051:0234  OR AX,AX
  0051:0236  JNZ 0x0051:023b
  0051:0238  JMP 0x0051:0321
  0051:023b  DEC AX
  0051:023c  MOV word ptr [BP + -0x6],AX
  0051:023f  MOV CX,word ptr [BP + -0x4]
  0051:0242  SUB CX,AX
  0051:0244  MOV word ptr [BP + -0x8],CX
  0051:0247  SHL CX,0x1
  0051:0249  SHL CX,0x1
  0051:024b  MOV SI,CX
  0051:024d  LES BX,[BP + -0x18]
  0051:0250  CMP byte ptr ES:[BX + SI],0x3
  0051:0254  JBE 0x0051:025c
  0051:0256  MOV AX,0xfeda
  0051:0259  JMP 0x0051:037b
  0051:025c  MOV SI,word ptr [BP + -0x8]
  0051:025f  SHL SI,0x1
  0051:0261  SHL SI,0x1
  0051:0263  LES BX,[BP + -0x18]
  0051:0266  MOV BL,byte ptr ES:[BX + SI]
  0051:0269  MOV BH,0x0
  0051:026b  SHL BX,0x1
  0051:026d  JMP word ptr CS:[BX + 0x272]
  0051:027a  MOV SI,word ptr [BP + -0x6]
  0051:027d  SHL SI,0x1
  0051:027f  SHL SI,0x1
  0051:0281  LES BX,[BP + -0x1c]
  0051:0284  MOV byte ptr ES:[BX + SI],0x1
  0051:0288  JMP 0x0051:02b8
  0051:028a  MOV SI,word ptr [BP + -0x6]
  0051:028d  SHL SI,0x1
  0051:028f  SHL SI,0x1
  0051:0291  LES BX,[BP + -0x1c]
  0051:0294  MOV byte ptr ES:[BX + SI],0x0
  0051:0298  JMP 0x0051:02b8
  0051:029a  MOV SI,word ptr [BP + -0x6]
  0051:029d  SHL SI,0x1
  0051:029f  SHL SI,0x1
  0051:02a1  LES BX,[BP + -0x1c]
  0051:02a4  MOV byte ptr ES:[BX + SI],0x3
  0051:02a8  JMP 0x0051:02b8
  0051:02aa  MOV SI,word ptr [BP + -0x6]
  0051:02ad  SHL SI,0x1
  0051:02af  SHL SI,0x1
  0051:02b1  LES BX,[BP + -0x1c]
  0051:02b4  MOV byte ptr ES:[BX + SI],0x2
  0051:02b8  MOV SI,word ptr [BP + -0x8]
  0051:02bb  SHL SI,0x1
  0051:02bd  SHL SI,0x1
  0051:02bf  MOV DI,word ptr [BP + -0x6]
  0051:02c2  SHL DI,0x1
  0051:02c4  SHL DI,0x1
  0051:02c6  LES BX,[BP + -0x18]
  0051:02c9  MOV AX,word ptr ES:[BX + SI + 0x1]
  0051:02cd  LES BX,[BP + -0x1c]
  0051:02d0  MOV word ptr ES:[BX + DI + 0x1],AX
  0051:02d4  MOV AX,word ptr [BP + -0x6]
  0051:02d7  OR AX,AX
  0051:02d9  JNZ 0x0051:0302
  0051:02db  SHL AX,0x1
  0051:02dd  SHL AX,0x1
  0051:02df  MOV SI,AX
  0051:02e1  LES BX,[BP + -0x1c]
  0051:02e4  CMP byte ptr ES:[BX + SI],0x1
  0051:02e8  JA 0x0051:02f1
  0051:02ea  MOV byte ptr ES:[BX + SI + 0x3],0x3
  0051:02ef  JMP 0x0051:031e
  0051:02f1  MOV SI,word ptr [BP + -0x6]
  0051:02f4  SHL SI,0x1
  0051:02f6  SHL SI,0x1
  0051:02f8  LES BX,[BP + -0x1c]
  0051:02fb  MOV byte ptr ES:[BX + SI + 0x3],0x6
  0051:0300  JMP 0x0051:031e
  0051:0302  MOV SI,word ptr [BP + -0x8]
  0051:0305  SHL SI,0x1
  0051:0307  SHL SI,0x1
  0051:0309  MOV DI,word ptr [BP + -0x6]
  0051:030c  SHL DI,0x1
  0051:030e  SHL DI,0x1
  0051:0310  LES BX,[BP + -0x18]
  0051:0313  MOV AL,byte ptr ES:[BX + SI + 0x7]
  0051:0317  LES BX,[BP + -0x1c]
  0051:031a  MOV byte ptr ES:[BX + DI + 0x3],AL
  0051:031e  JMP 0x0051:0231
  0051:0321  LES BX,[BP + 0x8]
  0051:0324  MOV AX,word ptr ES:[BX]
  0051:0327  LES BX,[BP + -0x14]
  0051:032a  MOV word ptr ES:[BX + 0xa],AX
  0051:032e  LES BX,[BP + 0x8]
  0051:0331  MOV AX,word ptr ES:[BX + 0x2]
  0051:0335  LES BX,[BP + -0x14]
  0051:0338  MOV word ptr ES:[BX + 0xc],AX
  0051:033c  LES BX,[BP + -0x1c]
  0051:033f  DEC word ptr ES:[BX + 0x1]
  0051:0343  MOV SI,word ptr [BP + -0x4]
  0051:0346  SHL SI,0x1
  0051:0348  SHL SI,0x1
  0051:034a  LES BX,[BP + -0x1c]
  0051:034d  INC word ptr ES:[BX + SI + 0x1]
  0051:0351  LES DI,[BP + 0xc]
  0051:0354  MOV CX,word ptr ES:[DI + 0x1]
  0051:0358  PUSH ES
  0051:0359  LES SI,[BP + -0x14]
  0051:035c  PUSH DS
  0051:035d  PUSH ES
  0051:035e  MOV ES,word ptr [BP + -0x1e]
  0051:0361  POP DS
  0051:0362  CLD
  0051:0363  MOVSB.REP ES:DI,SI
  0051:0365  POP DS
  0051:0366  POP CX
  0051:0367  LES BX,[BP + 0x10]
  0051:036a  PUSH ES
  0051:036b  PUSH BX
  0051:036c  LES BX,[BP + -0x10]
  0051:036f  PUSH ES
  0051:0370  PUSH BX
  0051:0371  LES BX,[BP + -0xc]
  0051:0374  PUSH ES
  0051:0375  PUSH BX
  0051:0376  CALLF 0x0160:00cb
  0051:037b  MOV SP,BP
  0051:037d  POP BP
  0051:037e  POP DS
  0051:037f  RETF 0xc

DELECT_09_MAY_84_0382:
  0051:0382  PUSH DS
  0051:0383  MOV DS,word ptr CS:[0x0]
  0051:0388  PUSH BP
  0051:0389  MOV BP,SP
  0051:038b  PUSH CX
  0051:038c  CMP byte ptr [BP + 0x16],0x3
  0051:0390  JBE 0x0051:0397
  0051:0392  MOV AL,0x0
  0051:0394  JMP 0x0051:045e
  0051:0397  MOV BL,byte ptr [BP + 0x16]
  0051:039a  MOV BH,0x0
  0051:039c  SHL BX,0x1
  0051:039e  JMP word ptr CS:[BX + 0x3a3]
  0051:03ab  LES BX,[BP + 0x10]
  0051:03ae  PUSH word ptr ES:[BX]
  0051:03b1  LES BX,[BP + 0xc]
  0051:03b4  PUSH word ptr ES:[BX]
  0051:03b7  MOV AX,0x1
  0051:03ba  PUSH AX
  0051:03bb  PUSH word ptr [BP + 0x14]
  0051:03be  LES BX,[BP + 0x8]
  0051:03c1  PUSH word ptr ES:[BX]
  0051:03c4  PUSH word ptr ES:[BX + 0x2]
  0051:03c8  CALLF 0x0146:0002
  0051:03cd  MOV byte ptr [BP + -0x1],AL
  0051:03d0  LES BX,[BP + 0x10]
  0051:03d3  MOV AX,word ptr [BP + 0x14]
  0051:03d6  ADD word ptr ES:[BX],AX
  0051:03d9  JMP 0x0051:0429
  0051:03db  LES BX,[BP + 0x10]
  0051:03de  MOV AX,word ptr [BP + 0x14]
  0051:03e1  SUB word ptr ES:[BX],AX
  0051:03e4  LES BX,[BP + 0x10]
  0051:03e7  MOV AX,word ptr ES:[BX]
  0051:03ea  INC AX
  0051:03eb  PUSH AX
  0051:03ec  LES BX,[BP + 0xc]
  0051:03ef  PUSH word ptr ES:[BX]
  0051:03f2  MOV AX,0x1
  0051:03f5  PUSH AX
  0051:03f6  PUSH word ptr [BP + 0x14]
  0051:03f9  JMP 0x0051:0449
  0051:03fb  LES BX,[BP + 0x10]
  0051:03fe  PUSH word ptr ES:[BX]
  0051:0401  LES BX,[BP + 0xc]
  0051:0404  PUSH word ptr ES:[BX]
  0051:0407  PUSH word ptr [BP + 0x14]
  0051:040a  MOV AX,0x1
  0051:040d  PUSH AX
  0051:040e  LES BX,[BP + 0x8]
  0051:0411  PUSH word ptr ES:[BX]
  0051:0414  PUSH word ptr ES:[BX + 0x2]
  0051:0418  CALLF 0x0146:0002
  0051:041d  MOV byte ptr [BP + -0x1],AL
  0051:0420  LES BX,[BP + 0xc]
  0051:0423  MOV AX,word ptr [BP + 0x14]
  0051:0426  ADD word ptr ES:[BX],AX
  0051:0429  JMP 0x0051:045b
  0051:042b  LES BX,[BP + 0xc]
  0051:042e  MOV AX,word ptr [BP + 0x14]
  0051:0431  SUB word ptr ES:[BX],AX
  0051:0434  LES BX,[BP + 0x10]
  0051:0437  PUSH word ptr ES:[BX]
  0051:043a  LES BX,[BP + 0xc]
  0051:043d  MOV AX,word ptr ES:[BX]
  0051:0440  INC AX
  0051:0441  PUSH AX
  0051:0442  PUSH word ptr [BP + 0x14]
  0051:0445  MOV AX,0x1
  0051:0448  PUSH AX
  0051:0449  LES BX,[BP + 0x8]
  0051:044c  PUSH word ptr ES:[BX]
  0051:044f  PUSH word ptr ES:[BX + 0x2]
  0051:0453  CALLF 0x0146:0002
  0051:0458  MOV byte ptr [BP + -0x1],AL
  0051:045b  MOV AL,byte ptr [BP + -0x1]
  0051:045e  MOV SP,BP
  0051:0460  POP BP
  0051:0461  POP DS
  0051:0462  RETF 0x10

FUN_0051_0465:
  0051:0465  PUSH BP
  0051:0466  MOV BP,SP
  0051:0468  SUB SP,0x8
  0051:046b  LES BX,[BP + 0x8]
  0051:046e  PUSH ES
  0051:046f  PUSH BX
  0051:0470  MOV AX,0x19
  0051:0473  PUSH AX
  0051:0474  CALLF 0x01e2:0002
  0051:0479  MOV word ptr [BP + -0x4],BX
  0051:047c  MOV word ptr [BP + -0x2],ES
  0051:047f  LES BX,[BP + 0x8]
  0051:0482  MOV AX,word ptr ES:[BX + 0xa]
  0051:0486  LES SI,[BP + 0x4]
  0051:0489  CMP AX,word ptr ES:[SI]
  0051:048c  JNZ 0x0051:049d
  0051:048e  PUSH ES
  0051:048f  LES BX,[BP + 0x8]
  0051:0492  MOV AX,word ptr ES:[BX + 0xc]
  0051:0496  POP ES
  0051:0497  CMP AX,word ptr ES:[SI + 0x2]
  0051:049b  JZ 0x0051:04c0
  0051:049d  LES BX,[BP + 0x8]
  0051:04a0  PUSH ES
  0051:04a1  PUSH BX
  0051:04a2  LEA AX,[BP + -0x8]
  0051:04a5  PUSH SS
  0051:04a6  PUSH AX
  0051:04a7  CALLF 0x01dc:0002
  0051:04ac  LES BX,[BP + 0x4]
  0051:04af  MOV AX,word ptr ES:[BX]
  0051:04b2  CMP AX,word ptr [BP + -0x8]
  0051:04b5  JNZ 0x0051:04c4
  0051:04b7  MOV AX,word ptr ES:[BX + 0x2]
  0051:04bb  CMP AX,word ptr [BP + -0x6]
  0051:04be  JNZ 0x0051:04c4
  0051:04c0  MOV AL,0xff
  0051:04c2  JMP 0x0051:04c6
  0051:04c4  MOV AL,0x0
  0051:04c6  MOV SP,BP
  0051:04c8  POP BP
  0051:04c9  RET 0x8

DELECT_09_MAY_84_04cc:
  0051:04cc  PUSH DS
  0051:04cd  MOV DS,word ptr CS:[0x0]
  0051:04d2  PUSH BP
  0051:04d3  MOV BP,SP
  0051:04d5  SUB SP,0x1a
  0051:04d8  MOV AX,word ptr [BP + 0x12]
  0051:04db  OR AX,word ptr [BP + 0x10]
  0051:04de  JNZ 0x0051:04e3
  0051:04e0  JMP 0x0051:0570
  0051:04e3  MOV word ptr [BP + -0x14],0x0
  0051:04e8  LES BX,[BP + 0x10]
  0051:04eb  PUSH ES
  0051:04ec  PUSH BX
  0051:04ed  MOV AX,0x0
  0051:04f0  MOV DX,AX
  0051:04f2  PUSH DX
  0051:04f3  PUSH AX
  0051:04f4  MOV AL,0x1
  0051:04f6  PUSH AX
  0051:04f7  MOV AL,0xff
  0051:04f9  PUSH AX
  0051:04fa  CALLF 0x0130:0002
  0051:04ff  MOV word ptr [BP + -0x8],BX
  0051:0502  MOV word ptr [BP + -0x6],ES
  0051:0505  MOV AL,0x0
  0051:0507  MOV byte ptr [BP + -0x1a],AL
  0051:050a  LES BX,[BP + 0x8]
  0051:050d  MOV byte ptr ES:[BX + 0xd],AL
  0051:0511  LES AX,[BP + -0x8]
  0051:0514  MOV DI,ES
  0051:0516  OR DI,AX
  0051:0518  JNZ 0x0051:051d
  0051:051a  JMP 0x0051:06a7
  0051:051d  PUSH ES
  0051:051e  PUSH AX
  0051:051f  MOV AX,0x19
  0051:0522  PUSH AX
  0051:0523  CALLF 0x01e2:0002
  0051:0528  MOV word ptr [BP + -0x4],BX
  0051:052b  MOV word ptr [BP + -0x2],ES
  0051:052e  INC word ptr [BP + -0x14]
  0051:0531  LES BX,[BP + -0x8]
  0051:0534  MOV AX,word ptr ES:[BX + 0xa]
  0051:0538  MOV word ptr [BP + -0x16],AX
  0051:053b  MOV CX,word ptr ES:[BX + 0xc]
  0051:053f  MOV word ptr [BP + -0x18],CX
  0051:0542  MOV word ptr [BP + -0xe],0x0
  0051:0547  LES BX,[BP + 0xc]
  0051:054a  CMP word ptr ES:[BX],AX
  0051:054d  JNZ 0x0051:055d
  0051:054f  CMP word ptr ES:[BX + 0x2],CX
  0051:0553  JNZ 0x0051:055d
  0051:0555  LES BX,[BP + 0x8]
  0051:0558  MOV byte ptr ES:[BX + 0xd],0x1
  0051:055d  LES BX,[BP + -0x4]
  0051:0560  MOV AL,byte ptr ES:[BX]
  0051:0563  MOV CL,0x4
  0051:0565  CMP AL,CL
  0051:0567  JC 0x0051:056c
  0051:0569  JMP 0x0051:0689
  0051:056c  CMP AL,CL
  0051:056e  JBE 0x0051:0575
  0051:0570  MOV AL,0x0
  0051:0572  JMP 0x0051:06d8
  0051:0575  LES BX,[BP + -0x4]
  0051:0578  PUSH word ptr ES:[BX]
  0051:057b  PUSH word ptr ES:[BX + 0x1]
  0051:057f  LEA AX,[BP + -0x16]
  0051:0582  PUSH SS
  0051:0583  PUSH AX
  0051:0584  LEA AX,[BP + -0x18]
  0051:0587  PUSH SS
  0051:0588  PUSH AX
  0051:0589  LES BX,[BP + 0xc]
  0051:058c  PUSH ES
  0051:058d  PUSH BX
  0051:058e  CALLF 0x0051:0382
  0051:0593  MOV byte ptr [BP + -0x19],AL
  0051:0596  RCR AL,0x1
  0051:0598  JC 0x0051:059d
  0051:059a  JMP 0x0051:066f
  0051:059d  MOV AX,word ptr [BP + -0xe]
  0051:05a0  LES BX,[BP + 0x8]
  0051:05a3  MOV word ptr ES:[BX + 0x4],AX
  0051:05a7  LES AX,[BP + -0x8]
  0051:05aa  PUSH ES
  0051:05ab  LES BX,[BP + 0x8]
  0051:05ae  MOV word ptr ES:[BX],AX
  0051:05b1  POP DX
  0051:05b2  MOV word ptr ES:[BX + 0x2],DX
  0051:05b6  MOV AX,word ptr [BP + -0x14]
  0051:05b9  LES BX,[BP + 0x8]
  0051:05bc  MOV word ptr ES:[BX + 0x6],AX
  0051:05c0  LES BX,[BP + -0x4]
  0051:05c3  MOV AL,byte ptr ES:[BX]
  0051:05c6  LES BX,[BP + 0x8]
  0051:05c9  MOV byte ptr ES:[BX + 0xc],AL
  0051:05cd  MOV AX,word ptr [BP + -0x16]
  0051:05d0  LES BX,[BP + 0x8]
  0051:05d3  MOV word ptr ES:[BX + 0x8],AX
  0051:05d7  MOV AX,word ptr [BP + -0x18]
  0051:05da  LES BX,[BP + 0x8]
  0051:05dd  MOV word ptr ES:[BX + 0xa],AX
  0051:05e1  MOV AX,word ptr [BP + -0x16]
  0051:05e4  MOV word ptr [BP + -0x10],AX
  0051:05e7  MOV AX,word ptr [BP + -0x18]
  0051:05ea  MOV word ptr [BP + -0x12],AX
  0051:05ed  LES BX,[BP + -0x4]
  0051:05f0  MOV BL,byte ptr ES:[BX]
  0051:05f3  MOV BH,0x0
  0051:05f5  SHL BX,0x1
  0051:05f7  JMP word ptr CS:[BX + 0x5fc]
  0051:0604  LES BX,[BP + -0x4]
  0051:0607  MOV AX,word ptr ES:[BX + 0x1]
  0051:060b  SUB word ptr [BP + -0x10],AX
  0051:060e  JMP 0x0051:0632
  0051:0610  LES BX,[BP + -0x4]
  0051:0613  MOV AX,word ptr ES:[BX + 0x1]
  0051:0617  ADD word ptr [BP + -0x10],AX
  0051:061a  JMP 0x0051:0632
  0051:061c  LES BX,[BP + -0x4]
  0051:061f  MOV AX,word ptr ES:[BX + 0x1]
  0051:0623  SUB word ptr [BP + -0x12],AX
  0051:0626  JMP 0x0051:0632
  0051:0628  LES BX,[BP + -0x4]
  0051:062b  MOV AX,word ptr ES:[BX + 0x1]
  0051:062f  ADD word ptr [BP + -0x12],AX
  0051:0632  LES BX,[BP + 0xc]
  0051:0635  MOV AX,word ptr ES:[BX]
  0051:0638  CMP AX,word ptr [BP + -0x10]
  0051:063b  JNZ 0x0051:064e
  0051:063d  MOV AX,word ptr ES:[BX + 0x2]
  0051:0641  CMP AX,word ptr [BP + -0x12]
  0051:0644  JNZ 0x0051:064e
  0051:0646  LES BX,[BP + 0x8]
  0051:0649  MOV byte ptr ES:[BX + 0xd],0x2
  0051:064e  CMP byte ptr [BP + -0x1a],0xff
  0051:0652  JNZ 0x0051:065c
  0051:0654  LES BX,[BP + 0x8]
  0051:0657  MOV byte ptr ES:[BX + 0xd],0x5
  0051:065c  LES BX,[BP + 0x8]
  0051:065f  CMP byte ptr ES:[BX + 0xd],0x0
  0051:0664  JNZ 0x0051:066b
  0051:0666  MOV byte ptr ES:[BX + 0xd],0x3
  0051:066b  MOV byte ptr [BP + -0x1a],0xff
  0051:066f  INC word ptr [BP + -0xe]
  0051:0672  LES BX,[BP + -0x4]
  0051:0675  PUSH ES
  0051:0676  PUSH BX
  0051:0677  MOV AX,0x4
  0051:067a  PUSH AX
  0051:067b  CALLF 0x01e2:0002
  0051:0680  MOV word ptr [BP + -0x4],BX
  0051:0683  MOV word ptr [BP + -0x2],ES
  0051:0686  JMP 0x0051:055d
  0051:0689  LES BX,[BP + 0x10]
  0051:068c  PUSH ES
  0051:068d  PUSH BX
  0051:068e  LES BX,[BP + -0x8]
  0051:0691  PUSH ES
  0051:0692  PUSH BX
  0051:0693  MOV AL,0x1
  0051:0695  PUSH AX
  0051:0696  MOV AL,0xff
  0051:0698  PUSH AX
  0051:0699  CALLF 0x0130:0002
  0051:069e  MOV word ptr [BP + -0x8],BX
  0051:06a1  MOV word ptr [BP + -0x6],ES
  0051:06a4  JMP 0x0051:0511
  0051:06a7  CMP byte ptr [BP + -0x1a],0x0
  0051:06ab  JNZ 0x0051:06d6
  0051:06ad  MOV AX,0x0
  0051:06b0  LES BX,[BP + 0x8]
  0051:06b3  MOV word ptr ES:[BX + 0x4],AX
  0051:06b7  MOV CX,0x0
  0051:06ba  MOV DX,CX
  0051:06bc  LES BX,[BP + 0x8]
  0051:06bf  MOV word ptr ES:[BX],CX
  0051:06c2  MOV word ptr ES:[BX + 0x2],DX
  0051:06c6  LES BX,[BP + 0x8]
  0051:06c9  MOV byte ptr ES:[BX + 0xd],AL
  0051:06cd  LES BX,[BP + 0x8]
  0051:06d0  MOV word ptr ES:[BX + 0x6],AX
  0051:06d4  JMP 0x0051:06d8
  0051:06d6  MOV AL,0xff
  0051:06d8  MOV SP,BP
  0051:06da  POP BP
  0051:06db  POP DS
  0051:06dc  RETF 0xc

DELECT_09_MAY_84_06df:
  0051:06df  PUSH DS
  0051:06e0  MOV DS,word ptr CS:[0x0]
  0051:06e5  PUSH BP
  0051:06e6  MOV BP,SP
  0051:06e8  SUB SP,0x18
  0051:06eb  LES SI,[BP + 0x8]
  0051:06ee  LEA DI,[BP + -0x16]
  0051:06f1  MOV CX,0x12
  0051:06f4  PUSH DS
  0051:06f5  PUSH ES
  0051:06f6  PUSH SS
  0051:06f7  POP ES
  0051:06f8  POP DS
  0051:06f9  CLD
  0051:06fa  MOVSB.REP ES:DI,SI
  0051:06fc  POP DS
  0051:06fd  MOV byte ptr [BP + -0x17],0x7
  0051:0701  LES BX,[BP + 0x8]
  0051:0704  PUSH ES
  0051:0705  PUSH BX
  0051:0706  MOV AX,0x12
  0051:0709  PUSH AX
  0051:070a  CALLF 0x01e2:0002
  0051:070f  MOV word ptr [BP + -0x4],BX
  0051:0712  MOV word ptr [BP + -0x2],ES
  0051:0715  PUSH ES
  0051:0716  PUSH BX
  0051:0717  MOV AL,byte ptr [BP + -0x17]
  0051:071a  MOV AH,0x0
  0051:071c  PUSH AX
  0051:071d  CALLF 0x01e2:0002
  0051:0722  PUSH ES
  0051:0723  LES SI,[BP + 0x8]
  0051:0726  MOV CX,word ptr ES:[SI + 0x1]
  0051:072a  SUB CX,0xe
  0051:072d  MOV DI,BX
  0051:072f  LES SI,[BP + -0x4]
  0051:0732  PUSH DS
  0051:0733  PUSH ES
  0051:0734  MOV ES,word ptr [BP + -0x1a]
  0051:0737  POP DS
  0051:0738  ADD SI,CX
  0051:073a  DEC SI
  0051:073b  ADD DI,CX
  0051:073d  DEC DI
  0051:073e  STD
  0051:073f  MOVSB.REP ES:DI,SI
  0051:0741  POP DS
  0051:0742  POP CX
  0051:0743  LEA SI,[BP + -0x16]
  0051:0746  LES DI,[BP + 0x8]
  0051:0749  MOV CX,0x12
  0051:074c  PUSH DS
  0051:074d  PUSH SS
  0051:074e  POP DS
  0051:074f  CLD
  0051:0750  MOVSB.REP ES:DI,SI
  0051:0752  POP DS
  0051:0753  LES BX,[BP + 0x8]
  0051:0756  MOV byte ptr ES:[BX + 0xe],0x3
  0051:075b  MOV AL,byte ptr [BP + -0x17]
  0051:075e  MOV AH,0x0
  0051:0760  ADD AX,word ptr [BP + -0x7]
  0051:0763  MOV CX,0x21
  0051:0766  ADD AX,CX
  0051:0768  LES BX,[BP + 0x8]
  0051:076b  MOV word ptr ES:[BX + 0xf],AX
  0051:076f  MOV AL,byte ptr [BP + -0x17]
  0051:0772  MOV AH,0x0
  0051:0774  ADD AX,word ptr [BP + -0x15]
  0051:0777  ADD AX,CX
  0051:0779  LES BX,[BP + 0x8]
  0051:077c  MOV word ptr ES:[BX + 0x1],AX
  0051:0780  LES BX,[BP + 0x8]
  0051:0783  MOV byte ptr ES:[BX + 0x15],0x1
  0051:0788  MOV AX,0x0
  0051:078b  LES BX,[BP + 0x8]
  0051:078e  MOV word ptr ES:[BX + 0x11],AX
  0051:0792  LES BX,[BP + 0x8]
  0051:0795  MOV word ptr ES:[BX + 0x13],AX
  0051:0799  MOV AL,byte ptr [BP + -0x5]
  0051:079c  LES BX,[BP + 0x8]
  0051:079f  MOV byte ptr ES:[BX + 0x18],AL
  0051:07a3  MOV AX,word ptr [BP + -0x7]
  0051:07a6  ADD AX,0x4
  0051:07a9  LES BX,[BP + 0x8]
  0051:07ac  MOV word ptr ES:[BX + 0x16],AX
  0051:07b0  LES BX,[BP + 0x8]
  0051:07b3  PUSH ES
  0051:07b4  PUSH BX
  0051:07b5  MOV AL,byte ptr [BP + -0x17]
  0051:07b8  MOV AH,0x0
  0051:07ba  ADD AX,word ptr [BP + -0x15]
  0051:07bd  PUSH AX
  0051:07be  CALLF 0x01e2:0002
  0051:07c3  MOV word ptr [BP + -0x4],BX
  0051:07c6  MOV word ptr [BP + -0x2],ES
  0051:07c9  MOV byte ptr ES:[BX + 0x20],0x5
  0051:07ce  MOV AX,0x0
  0051:07d1  LES BX,[BP + -0x4]
  0051:07d4  MOV word ptr ES:[BX + 0x1c],AX
  0051:07d8  LES BX,[BP + -0x4]
  0051:07db  MOV word ptr ES:[BX + 0x1c],AX
  0051:07df  LES BX,[BP + -0x4]
  0051:07e2  MOV SP,BP
  0051:07e4  POP BP
  0051:07e5  POP DS
  0051:07e6  RETF 0x4

FUN_0051_07e9:
  0051:07e9  PUSH BP
  0051:07ea  MOV BP,SP
  0051:07ec  MOV AX,word ptr [BP + 0x6]
  0051:07ef  MOV CX,0x10
  0051:07f2  MUL CX
  0051:07f4  MOV SI,word ptr [BP + 0x4]
  0051:07f7  SHL SI,0x1
  0051:07f9  MOV BX,AX
  0051:07fb  MOV AX,word ptr [BX + SI + 0x0]
  0051:07ff  AND AX,0xff
  0051:0802  POP BP
  0051:0803  RET 0x4

DELECT_09_MAY_84_0806:
  0051:0806  PUSH DS
  0051:0807  MOV DS,word ptr CS:[0x0]
  0051:080c  PUSH BP
  0051:080d  MOV BP,SP
  0051:080f  PUSH CX
  0051:0810  PUSH CX
  0051:0811  LES BX,[BP + 0x14]
  0051:0814  PUSH ES
  0051:0815  PUSH BX
  0051:0816  MOV AX,0x0
  0051:0819  MOV DX,AX
  0051:081b  PUSH DX
  0051:081c  PUSH AX
  0051:081d  MOV AL,0x8
  0051:081f  PUSH AX
  0051:0820  MOV AL,0xff
  0051:0822  PUSH AX
  0051:0823  CALLF 0x0130:0002
  0051:0828  MOV word ptr [BP + -0x4],BX
  0051:082b  MOV word ptr [BP + -0x2],ES
  0051:082e  LES AX,[BP + -0x4]
  0051:0831  MOV DI,ES
  0051:0833  OR DI,AX
  0051:0835  JZ 0x0051:0889
  0051:0837  PUSH ES
  0051:0838  LES BX,[BP + 0x10]
  0051:083b  MOV CX,word ptr ES:[BX]
  0051:083e  MOV SI,AX
  0051:0840  POP ES
  0051:0841  CMP CX,word ptr ES:[SI + 0xa]
  0051:0845  JNZ 0x0051:087d
  0051:0847  PUSH ES
  0051:0848  LES BX,[BP + 0x10]
  0051:084b  MOV CX,word ptr ES:[BX + 0x2]
  0051:084f  POP ES
  0051:0850  CMP CX,word ptr ES:[SI + 0xc]
  0051:0854  JNZ 0x0051:087d
  0051:0856  MOV AL,byte ptr ES:[SI + 0x4]
  0051:085a  LES BX,[BP + 0x8]
  0051:085d  MOV byte ptr ES:[BX + 0x1],AL
  0051:0861  LES BX,[BP + -0x4]
  0051:0864  MOV AL,byte ptr ES:[BX + 0x2f]
  0051:0868  LES BX,[BP + 0x8]
  0051:086b  MOV byte ptr ES:[BX],AL
  0051:086e  LES BX,[BP + -0x4]
  0051:0871  MOV AL,byte ptr ES:[BX + 0x2e]
  0051:0875  LES BX,[BP + 0xc]
  0051:0878  MOV byte ptr ES:[BX],AL
  0051:087b  JMP 0x0051:0891
  0051:087d  LES BX,[BP + 0x14]
  0051:0880  PUSH ES
  0051:0881  PUSH BX
  0051:0882  LES BX,[BP + -0x4]
  0051:0885  PUSH ES
  0051:0886  PUSH BX
  0051:0887  JMP 0x0051:081d
  0051:0889  LES BX,[BP + 0x8]
  0051:088c  MOV byte ptr ES:[BX + 0x1],0xff
  0051:0891  MOV SP,BP
  0051:0893  POP BP
  0051:0894  POP DS
  0051:0895  RETF 0x10

DELECT_09_MAY_84_0898:
  0051:0898  PUSH DS
  0051:0899  MOV DS,word ptr CS:[0x0]
  0051:089e  PUSH BP
  0051:089f  MOV BP,SP
  0051:08a1  SUB SP,0xe
  0051:08a4  LES BX,[BP + 0x18]
  0051:08a7  LES BX,ES:[BX + 0x2]
  0051:08ab  MOV word ptr [BP + -0x8],BX
  0051:08ae  MOV word ptr [BP + -0x6],ES
  0051:08b1  CMP byte ptr ES:[BX + 0x3],0x0
  0051:08b6  MOV AL,0xff
  0051:08b8  JZ 0x0051:08bb
  0051:08ba  INC AX
  0051:08bb  NOT AL
  0051:08bd  MOV byte ptr [BP + -0xe],AL
  0051:08c0  LES AX,[BP + 0x14]
  0051:08c3  PUSH ES
  0051:08c4  PUSH AX
  0051:08c5  MOV BX,AX
  0051:08c7  PUSH word ptr ES:[BX + 0x1]
  0051:08cb  CALLF 0x01e2:0002
  0051:08d0  MOV word ptr [BP + -0x4],BX
  0051:08d3  MOV word ptr [BP + -0x2],ES
  0051:08d6  MOV AL,0x0
  0051:08d8  MOV byte ptr [BP + -0x9],AL
  0051:08db  MOV byte ptr [BP + -0xa],AL
  0051:08de  MOV byte ptr [BP + -0xb],AL
  0051:08e1  MOV byte ptr [BP + -0xc],AL
  0051:08e4  PUSH ES
  0051:08e5  LES SI,[BP + 0x10]
  0051:08e8  MOV AX,word ptr ES:[SI]
  0051:08eb  POP ES
  0051:08ec  CMP AX,word ptr ES:[BX + 0xa]
  0051:08f0  JNZ 0x0051:08f6
  0051:08f2  MOV byte ptr [BP + -0xa],0xff
  0051:08f6  LES BX,[BP + 0x10]
  0051:08f9  MOV AX,word ptr ES:[BX + 0x2]
  0051:08fd  LES BX,[BP + -0x4]
  0051:0900  CMP AX,word ptr ES:[BX + 0xc]
  0051:0904  JNZ 0x0051:090a
  0051:0906  MOV byte ptr [BP + -0xc],0xff
  0051:090a  LES BX,[BP + -0x4]
  0051:090d  MOV AX,word ptr ES:[BX + 0xa]
  0051:0911  ADD AX,word ptr ES:[BX + 0x11]
  0051:0915  DEC AX
  0051:0916  LES BX,[BP + 0x10]
  0051:0919  CMP AX,word ptr ES:[BX]
  0051:091c  JNZ 0x0051:0922
  0051:091e  MOV byte ptr [BP + -0x9],0xff
  0051:0922  LES BX,[BP + -0x4]
  0051:0925  MOV AX,word ptr ES:[BX + 0xc]
  0051:0929  ADD AX,word ptr ES:[BX + 0x13]
  0051:092d  DEC AX
  0051:092e  LES BX,[BP + 0x10]
  0051:0931  CMP AX,word ptr ES:[BX + 0x2]
  0051:0935  JNZ 0x0051:093b
  0051:0937  MOV byte ptr [BP + -0xb],0xff
  0051:093b  MOV AL,byte ptr [BP + -0x9]
  0051:093e  RCR AL,0x1
  0051:0940  JNC 0x0051:0949
  0051:0942  LES BX,[BP + 0xa]
  0051:0945  MOV byte ptr ES:[BX],0x2
  0051:0949  MOV AL,byte ptr [BP + -0xa]
  0051:094c  RCR AL,0x1
  0051:094e  JNC 0x0051:0957
  0051:0950  LES BX,[BP + 0xa]
  0051:0953  MOV byte ptr ES:[BX],0x1
  0051:0957  MOV AL,byte ptr [BP + -0xb]
  0051:095a  RCR AL,0x1
  0051:095c  JNC 0x0051:0965
  0051:095e  LES BX,[BP + 0xa]
  0051:0961  MOV byte ptr ES:[BX],0x1
  0051:0965  MOV AL,byte ptr [BP + -0xc]
  0051:0968  RCR AL,0x1
  0051:096a  JNC 0x0051:0973
  0051:096c  LES BX,[BP + 0xa]
  0051:096f  MOV byte ptr ES:[BX],0x2
  0051:0973  CMP word ptr [BP + 0x8],0x0
  0051:0977  JNZ 0x0051:0980
  0051:0979  LES BX,[BP + 0xa]
  0051:097c  MOV byte ptr ES:[BX],0x1
  0051:0980  CMP word ptr [BP + 0x8],0x1
  0051:0984  JNZ 0x0051:098d
  0051:0986  LES BX,[BP + 0xa]
  0051:0989  MOV byte ptr ES:[BX],0x2
  0051:098d  CMP word ptr [BP + 0x8],0x3
  0051:0991  JNZ 0x0051:099a
  0051:0993  LES BX,[BP + 0xa]
  0051:0996  MOV byte ptr ES:[BX],0xd
  0051:099a  CMP word ptr [BP + 0x8],0x2
  0051:099e  JNZ 0x0051:09a7
  0051:09a0  LES BX,[BP + 0xa]
  0051:09a3  MOV byte ptr ES:[BX],0x9
  0051:09a7  LES BX,[BP + 0x14]
  0051:09aa  PUSH ES
  0051:09ab  PUSH BX
  0051:09ac  LES BX,[BP + 0x10]
  0051:09af  PUSH ES
  0051:09b0  PUSH BX
  0051:09b1  LEA AX,[BP + -0xd]
  0051:09b4  PUSH SS
  0051:09b5  PUSH AX
  0051:09b6  LES BX,[BP + 0xa]
  0051:09b9  PUSH ES
  0051:09ba  PUSH BX
  0051:09bb  CALLF 0x0051:0806
  0051:09c0  LES BX,[BP + 0xa]
  0051:09c3  MOV AL,0xff
  0051:09c5  CMP byte ptr ES:[BX + 0x1],AL
  0051:09c9  JZ 0x0051:0a43
  0051:09cb  LES BX,[BP + -0x8]
  0051:09ce  CMP byte ptr ES:[BX + 0x3],AL
  0051:09d2  JZ 0x0051:09e4
  0051:09d4  CMP byte ptr [BP + -0xd],0x1
  0051:09d8  JNZ 0x0051:09e4
  0051:09da  MOV AL,byte ptr [BP + -0xe]
  0051:09dd  RCR AL,0x1
  0051:09df  JNC 0x0051:09e4
  0051:09e1  JMP 0x0051:0b89
  0051:09e4  CMP byte ptr [BP + -0xd],0x2
  0051:09e8  JNZ 0x0051:09f4
  0051:09ea  MOV AL,byte ptr [BP + -0xe]
  0051:09ed  RCR AL,0x1
  0051:09ef  JC 0x0051:09f4
  0051:09f1  JMP 0x0051:0b89
  0051:09f4  LES BX,[BP + 0xa]
  0051:09f7  MOV AL,byte ptr ES:[BX]
  0051:09fa  MOV AH,0x0
  0051:09fc  MOV word ptr [BP + 0x8],AX
  0051:09ff  OR AX,AX
  0051:0a01  JNZ 0x0051:0a0e
  0051:0a03  MOV byte ptr ES:[BX],0x1
  0051:0a07  MOV word ptr [BP + 0x8],0x6
  0051:0a0c  JMP 0x0051:0a43
  0051:0a0e  CMP word ptr [BP + 0x8],0x1
  0051:0a12  JNZ 0x0051:0a22
  0051:0a14  LES BX,[BP + 0xa]
  0051:0a17  MOV byte ptr ES:[BX],0x2
  0051:0a1b  MOV word ptr [BP + 0x8],0x5
  0051:0a20  JMP 0x0051:0a43
  0051:0a22  CMP word ptr [BP + 0x8],0x3
  0051:0a26  JNZ 0x0051:0a36
  0051:0a28  LES BX,[BP + 0xa]
  0051:0a2b  MOV byte ptr ES:[BX],0xd
  0051:0a2f  MOV word ptr [BP + 0x8],0x7
  0051:0a34  JMP 0x0051:0a43
  0051:0a36  CMP word ptr [BP + 0x8],0x2
  0051:0a3a  JNZ 0x0051:0a43
  0051:0a3c  LES BX,[BP + 0xa]
  0051:0a3f  MOV byte ptr ES:[BX],0x9
  0051:0a43  LES BX,[BP + -0x4]
  0051:0a46  PUSH word ptr ES:[BX + 0xa]
  0051:0a4a  PUSH word ptr ES:[BX + 0xc]
  0051:0a4e  PUSH word ptr ES:[BX + 0x13]
  0051:0a52  PUSH word ptr ES:[BX + 0x11]
  0051:0a56  LES BX,[BP + 0x10]
  0051:0a59  PUSH word ptr ES:[BX]
  0051:0a5c  PUSH word ptr ES:[BX + 0x2]
  0051:0a60  CALLF 0x0146:0002
  0051:0a65  NOT AL
  0051:0a67  RCR AL,0x1
  0051:0a69  JC 0x0051:0ab2
  0051:0a6b  CMP byte ptr [BP + 0xe],0x3
  0051:0a6f  JBE 0x0051:0a74
  0051:0a71  JMP 0x0051:0b89
  0051:0a74  LES BX,[BP + -0x4]
  0051:0a77  MOV AX,word ptr ES:[BX + 0x13]
  0051:0a7b  MOV CX,0x1
  0051:0a7e  CMP AX,CX
  0051:0a80  JBE 0x0051:0ac2
  0051:0a82  MOV DX,word ptr ES:[BX + 0x11]
  0051:0a86  CMP DX,CX
  0051:0a88  JBE 0x0051:0ac2
  0051:0a8a  MOV CX,word ptr ES:[BX + 0xa]
  0051:0a8e  INC CX
  0051:0a8f  PUSH CX
  0051:0a90  MOV CX,word ptr ES:[BX + 0xc]
  0051:0a94  INC CX
  0051:0a95  PUSH CX
  0051:0a96  MOV CX,0x2
  0051:0a99  SUB AX,CX
  0051:0a9b  PUSH AX
  0051:0a9c  SUB DX,CX
  0051:0a9e  PUSH DX
  0051:0a9f  LES BX,[BP + 0x10]
  0051:0aa2  PUSH word ptr ES:[BX]
  0051:0aa5  PUSH word ptr ES:[BX + 0x2]
  0051:0aa9  CALLF 0x0146:0002
  0051:0aae  RCR AL,0x1
  0051:0ab0  JNC 0x0051:0ac2
  0051:0ab2  LES BX,[BP + 0x18]
  0051:0ab5  PUSH ES
  0051:0ab6  PUSH BX
  0051:0ab7  PUSH word ptr [BP + 0xe]
  0051:0aba  CALLF 0x01d8:0002
  0051:0abf  JMP 0x0051:0b8c
  0051:0ac2  MOV BL,byte ptr [BP + 0xe]
  0051:0ac5  MOV BH,0x0
  0051:0ac7  SHL BX,0x1
  0051:0ac9  JMP word ptr CS:[BX + 0xace]
  0051:0ad6  MOV AL,byte ptr [BP + -0x9]
  0051:0ad9  RCR AL,0x1
  0051:0adb  JNC 0x0051:0b0f
  0051:0add  MOV AL,byte ptr [BP + -0xb]
  0051:0ae0  RCR AL,0x1
  0051:0ae2  JC 0x0051:0b18
  0051:0ae4  MOV AL,byte ptr [BP + -0xc]
  0051:0ae7  RCR AL,0x1
  0051:0ae9  JC 0x0051:0b54
  0051:0aeb  MOV AX,0x4
  0051:0aee  JMP 0x0051:0b08
  0051:0af0  MOV AL,byte ptr [BP + -0xa]
  0051:0af3  RCR AL,0x1
  0051:0af5  JNC 0x0051:0adb
  0051:0af7  MOV AL,byte ptr [BP + -0xb]
  0051:0afa  RCR AL,0x1
  0051:0afc  JC 0x0051:0b30
  0051:0afe  MOV AL,byte ptr [BP + -0xc]
  0051:0b01  RCR AL,0x1
  0051:0b03  JC 0x0051:0b6c
  0051:0b05  MOV AX,0x5
  0051:0b08  JMP 0x0051:0b80
  0051:0b0a  MOV AL,byte ptr [BP + -0xb]
  0051:0b0d  RCR AL,0x1
  0051:0b0f  JNC 0x0051:0b89
  0051:0b11  MOV AL,byte ptr [BP + -0x9]
  0051:0b14  RCR AL,0x1
  0051:0b16  JNC 0x0051:0b29
  0051:0b18  MOV AL,byte ptr [BP + -0xe]
  0051:0b1b  RCR AL,0x1
  0051:0b1d  JC 0x0051:0b24
  0051:0b1f  MOV AX,0x1
  0051:0b22  JMP 0x0051:0b80
  0051:0b24  MOV AX,0x9
  0051:0b27  JMP 0x0051:0b80
  0051:0b29  MOV AL,byte ptr [BP + -0xa]
  0051:0b2c  RCR AL,0x1
  0051:0b2e  JNC 0x0051:0b41
  0051:0b30  MOV AL,byte ptr [BP + -0xe]
  0051:0b33  RCR AL,0x1
  0051:0b35  JC 0x0051:0b3c
  0051:0b37  MOV AX,0x0
  0051:0b3a  JMP 0x0051:0b80
  0051:0b3c  MOV AX,0x8
  0051:0b3f  JMP 0x0051:0b80
  0051:0b41  MOV AX,0x6
  0051:0b44  JMP 0x0051:0b80
  0051:0b46  MOV AL,byte ptr [BP + -0xc]
  0051:0b49  RCR AL,0x1
  0051:0b4b  JNC 0x0051:0b89
  0051:0b4d  MOV AL,byte ptr [BP + -0x9]
  0051:0b50  RCR AL,0x1
  0051:0b52  JNC 0x0051:0b65
  0051:0b54  MOV AL,byte ptr [BP + -0xe]
  0051:0b57  RCR AL,0x1
  0051:0b59  JC 0x0051:0b60
  0051:0b5b  MOV AX,0x3
  0051:0b5e  JMP 0x0051:0b80
  0051:0b60  MOV AX,0xb
  0051:0b63  JMP 0x0051:0b80
  0051:0b65  MOV AL,byte ptr [BP + -0xa]
  0051:0b68  RCR AL,0x1
  0051:0b6a  JNC 0x0051:0b7d
  0051:0b6c  MOV AL,byte ptr [BP + -0xe]
  0051:0b6f  RCR AL,0x1
  0051:0b71  JC 0x0051:0b78
  0051:0b73  MOV AX,0x2
  0051:0b76  JMP 0x0051:0b80
  0051:0b78  MOV AX,0xa
  0051:0b7b  JMP 0x0051:0b80
  0051:0b7d  MOV AX,0x7
  0051:0b80  PUSH AX
  0051:0b81  PUSH word ptr [BP + 0x8]
  0051:0b84  CALL 0x0051:07e9
  0051:0b87  JMP 0x0051:0b8c
  0051:0b89  MOV AX,0xff
  0051:0b8c  MOV SP,BP
  0051:0b8e  POP BP
  0051:0b8f  POP DS
  0051:0b90  RETF 0x14

FUN_0051_0b93:
  0051:0b93  PUSH BP
  0051:0b94  MOV BP,SP
  0051:0b96  SUB SP,0xe
  0051:0b99  LES BX,[BP + 0x14]
  0051:0b9c  LES BX,ES:[BX + 0x2]
  0051:0ba0  MOV word ptr [BP + -0x8],BX
  0051:0ba3  MOV word ptr [BP + -0x6],ES
  0051:0ba6  CMP byte ptr ES:[BX + 0x3],0x0
  0051:0bab  MOV AL,0xff
  0051:0bad  JZ 0x0051:0bb0
  0051:0baf  INC AX
  0051:0bb0  NOT AL
  0051:0bb2  MOV byte ptr [BP + -0xe],AL
  0051:0bb5  LES AX,[BP + 0x10]
  0051:0bb8  PUSH ES
  0051:0bb9  PUSH AX
  0051:0bba  MOV BX,AX
  0051:0bbc  PUSH word ptr ES:[BX + 0x1]
  0051:0bc0  CALLF 0x01e2:0002
  0051:0bc5  MOV word ptr [BP + -0x4],BX
  0051:0bc8  MOV word ptr [BP + -0x2],ES
  0051:0bcb  MOV AL,0x0
  0051:0bcd  MOV byte ptr [BP + -0x9],AL
  0051:0bd0  MOV byte ptr [BP + -0xa],AL
  0051:0bd3  MOV byte ptr [BP + -0xb],AL
  0051:0bd6  MOV byte ptr [BP + -0xc],AL
  0051:0bd9  PUSH ES
  0051:0bda  LES SI,[BP + 0xc]
  0051:0bdd  MOV AX,word ptr ES:[SI]
  0051:0be0  POP ES
  0051:0be1  CMP AX,word ptr ES:[BX + 0xa]
  0051:0be5  JNZ 0x0051:0beb
  0051:0be7  MOV byte ptr [BP + -0xa],0xff
  0051:0beb  LES BX,[BP + 0xc]
  0051:0bee  MOV AX,word ptr ES:[BX + 0x2]
  0051:0bf2  LES BX,[BP + -0x4]
  0051:0bf5  CMP AX,word ptr ES:[BX + 0xc]
  0051:0bf9  JNZ 0x0051:0bff
  0051:0bfb  MOV byte ptr [BP + -0xc],0xff
  0051:0bff  LES BX,[BP + -0x4]
  0051:0c02  MOV AX,word ptr ES:[BX + 0xa]
  0051:0c06  ADD AX,word ptr ES:[BX + 0x11]
  0051:0c0a  DEC AX
  0051:0c0b  LES BX,[BP + 0xc]
  0051:0c0e  CMP AX,word ptr ES:[BX]
  0051:0c11  JNZ 0x0051:0c17
  0051:0c13  MOV byte ptr [BP + -0x9],0xff
  0051:0c17  LES BX,[BP + -0x4]
  0051:0c1a  MOV AX,word ptr ES:[BX + 0xc]
  0051:0c1e  ADD AX,word ptr ES:[BX + 0x13]
  0051:0c22  DEC AX
  0051:0c23  LES BX,[BP + 0xc]
  0051:0c26  CMP AX,word ptr ES:[BX + 0x2]
  0051:0c2a  JNZ 0x0051:0c30
  0051:0c2c  MOV byte ptr [BP + -0xb],0xff
  0051:0c30  MOV AL,byte ptr [BP + -0x9]
  0051:0c33  RCR AL,0x1
  0051:0c35  JNC 0x0051:0c3e
  0051:0c37  LES BX,[BP + 0x6]
  0051:0c3a  MOV byte ptr ES:[BX],0x2
  0051:0c3e  MOV AL,byte ptr [BP + -0xa]
  0051:0c41  RCR AL,0x1
  0051:0c43  JNC 0x0051:0c4c
  0051:0c45  LES BX,[BP + 0x6]
  0051:0c48  MOV byte ptr ES:[BX],0x1
  0051:0c4c  MOV AL,byte ptr [BP + -0xb]
  0051:0c4f  RCR AL,0x1
  0051:0c51  JNC 0x0051:0c5a
  0051:0c53  LES BX,[BP + 0x6]
  0051:0c56  MOV byte ptr ES:[BX],0x1
  0051:0c5a  MOV AL,byte ptr [BP + -0xc]
  0051:0c5d  RCR AL,0x1
  0051:0c5f  JNC 0x0051:0c68
  0051:0c61  LES BX,[BP + 0x6]
  0051:0c64  MOV byte ptr ES:[BX],0x2
  0051:0c68  CMP word ptr [BP + 0x4],0x0
  0051:0c6c  JNZ 0x0051:0c75
  0051:0c6e  LES BX,[BP + 0x6]
  0051:0c71  MOV byte ptr ES:[BX],0x1
  0051:0c75  CMP word ptr [BP + 0x4],0x1
  0051:0c79  JNZ 0x0051:0c82
  0051:0c7b  LES BX,[BP + 0x6]
  0051:0c7e  MOV byte ptr ES:[BX],0x2
  0051:0c82  CMP word ptr [BP + 0x4],0x3
  0051:0c86  JNZ 0x0051:0c8f
  0051:0c88  LES BX,[BP + 0x6]
  0051:0c8b  MOV byte ptr ES:[BX],0xd
  0051:0c8f  CMP word ptr [BP + 0x4],0x2
  0051:0c93  JNZ 0x0051:0c9c
  0051:0c95  LES BX,[BP + 0x6]
  0051:0c98  MOV byte ptr ES:[BX],0x9
  0051:0c9c  LES BX,[BP + 0x10]
  0051:0c9f  PUSH ES
  0051:0ca0  PUSH BX
  0051:0ca1  LES BX,[BP + 0xc]
  0051:0ca4  PUSH ES
  0051:0ca5  PUSH BX
  0051:0ca6  LEA AX,[BP + -0xd]
  0051:0ca9  PUSH SS
  0051:0caa  PUSH AX
  0051:0cab  LES BX,[BP + 0x6]
  0051:0cae  PUSH ES
  0051:0caf  PUSH BX
  0051:0cb0  CALLF 0x0051:0806
  0051:0cb5  LES BX,[BP + 0x6]
  0051:0cb8  MOV AL,0xff
  0051:0cba  CMP byte ptr ES:[BX + 0x1],AL
  0051:0cbe  JZ 0x0051:0d32
  0051:0cc0  LES BX,[BP + -0x8]
  0051:0cc3  CMP byte ptr ES:[BX + 0x3],AL
  0051:0cc7  JZ 0x0051:0cd6
  0051:0cc9  CMP byte ptr [BP + -0xd],0x1
  0051:0ccd  JNZ 0x0051:0cd6
  0051:0ccf  MOV AL,byte ptr [BP + -0xe]
  0051:0cd2  RCR AL,0x1
  0051:0cd4  JC 0x0051:0d32
  0051:0cd6  CMP byte ptr [BP + -0xd],0x2
  0051:0cda  JNZ 0x0051:0ce3
  0051:0cdc  MOV AL,byte ptr [BP + -0xe]
  0051:0cdf  RCR AL,0x1
  0051:0ce1  JNC 0x0051:0d32
  0051:0ce3  LES BX,[BP + 0x6]
  0051:0ce6  MOV AL,byte ptr ES:[BX]
  0051:0ce9  MOV AH,0x0
  0051:0ceb  MOV word ptr [BP + 0x4],AX
  0051:0cee  OR AX,AX
  0051:0cf0  JNZ 0x0051:0cfd
  0051:0cf2  MOV byte ptr ES:[BX],0x1
  0051:0cf6  MOV word ptr [BP + 0x4],0x6
  0051:0cfb  JMP 0x0051:0d32
  0051:0cfd  CMP word ptr [BP + 0x4],0x1
  0051:0d01  JNZ 0x0051:0d11
  0051:0d03  LES BX,[BP + 0x6]
  0051:0d06  MOV byte ptr ES:[BX],0x2
  0051:0d0a  MOV word ptr [BP + 0x4],0x5
  0051:0d0f  JMP 0x0051:0d32
  0051:0d11  CMP word ptr [BP + 0x4],0x3
  0051:0d15  JNZ 0x0051:0d25
  0051:0d17  LES BX,[BP + 0x6]
  0051:0d1a  MOV byte ptr ES:[BX],0xd
  0051:0d1e  MOV word ptr [BP + 0x4],0x7
  0051:0d23  JMP 0x0051:0d32
  0051:0d25  CMP word ptr [BP + 0x4],0x2
  0051:0d29  JNZ 0x0051:0d32
  0051:0d2b  LES BX,[BP + 0x6]
  0051:0d2e  MOV byte ptr ES:[BX],0x9
  0051:0d32  MOV SP,BP
  0051:0d34  POP BP
  0051:0d35  RET 0x14

FUN_0051_0d38:
  0051:0d38  PUSH BP
  0051:0d39  MOV BP,SP
  0051:0d3b  SUB SP,0x6
  0051:0d3e  LES BX,[BP + 0x8]
  0051:0d41  LES BX,ES:[BX + 0x2]
  0051:0d45  MOV word ptr [BP + -0x4],BX
  0051:0d48  MOV word ptr [BP + -0x2],ES
  0051:0d4b  CMP byte ptr ES:[BX + 0x3],0x0
  0051:0d50  JNZ 0x0051:0d59
  0051:0d52  MOV word ptr [BP + -0x6],0x0
  0051:0d57  JMP 0x0051:0d5e
  0051:0d59  MOV word ptr [BP + -0x6],0x1
  0051:0d5e  MOV AL,0x3
  0051:0d60  CMP byte ptr [BP + 0x4],AL
  0051:0d63  JA 0x0051:0d68
  0051:0d65  CMP byte ptr [BP + 0x6],AL
  0051:0d68  JBE 0x0051:0d6d
  0051:0d6a  JMP 0x0051:0e01
  0051:0d6d  MOV BL,byte ptr [BP + 0x4]
  0051:0d70  MOV BH,0x0
  0051:0d72  SHL BX,0x1
  0051:0d74  JMP word ptr CS:[BX + 0xd79]
  0051:0d81  MOV BL,byte ptr [BP + 0x6]
  0051:0d84  MOV BH,0x0
  0051:0d86  SHL BX,0x1
  0051:0d88  JMP word ptr CS:[BX + 0xd8d]
  0051:0d95  MOV BL,byte ptr [BP + 0x6]
  0051:0d98  MOV BH,0x0
  0051:0d9a  SHL BX,0x1
  0051:0d9c  JMP word ptr CS:[BX + 0xda1]
  0051:0da9  MOV AX,word ptr [BP + -0x6]
  0051:0dac  ADD AX,0x3
  0051:0daf  JMP 0x0051:0e04
  0051:0db1  MOV BL,byte ptr [BP + 0x6]
  0051:0db4  MOV BH,0x0
  0051:0db6  SHL BX,0x1
  0051:0db8  JMP word ptr CS:[BX + 0xdbd]
  0051:0dc5  MOV AX,word ptr [BP + -0x6]
  0051:0dc8  ADD AX,0xc
  0051:0dcb  JMP 0x0051:0e04
  0051:0dcd  MOV AX,word ptr [BP + -0x6]
  0051:0dd0  ADD AX,0x15
  0051:0dd3  JMP 0x0051:0e04
  0051:0dd5  MOV BL,byte ptr [BP + 0x6]
  0051:0dd8  MOV BH,0x0
  0051:0dda  SHL BX,0x1
  0051:0ddc  JMP word ptr CS:[BX + 0xde1]
  0051:0de9  MOV AX,word ptr [BP + -0x6]
  0051:0dec  ADD AX,0x9
  0051:0def  JMP 0x0051:0e04
  0051:0df1  MOV AX,word ptr [BP + -0x6]
  0051:0df4  ADD AX,0xf
  0051:0df7  JMP 0x0051:0e04
  0051:0df9  MOV AX,word ptr [BP + -0x6]
  0051:0dfc  ADD AX,0x6
  0051:0dff  JMP 0x0051:0e04
  0051:0e01  MOV AX,0xff
  0051:0e04  MOV SP,BP
  0051:0e06  POP BP
  0051:0e07  RET 0x8

DELECT_09_MAY_84_0e0a:
  0051:0e0a  PUSH DS
  0051:0e0b  MOV DS,word ptr CS:[0x0]
  0051:0e10  PUSH BP
  0051:0e11  MOV BP,SP
  0051:0e13  SUB SP,0x16
  0051:0e16  LES AX,[BP + 0x14]
  0051:0e19  PUSH ES
  0051:0e1a  PUSH AX
  0051:0e1b  MOV BX,AX
  0051:0e1d  PUSH word ptr ES:[BX + 0x1]
  0051:0e21  CALLF 0x01e2:0002
  0051:0e26  MOV word ptr [BP + -0x14],BX
  0051:0e29  MOV word ptr [BP + -0x12],ES
  0051:0e2c  LES BX,[BP + 0x18]
  0051:0e2f  PUSH ES
  0051:0e30  PUSH BX
  0051:0e31  LES BX,[BP + -0x14]
  0051:0e34  PUSH word ptr ES:[BX + 0xe]
  0051:0e38  CALLF 0x00fa:0002
  0051:0e3d  MOV word ptr [BP + -0x10],BX
  0051:0e40  MOV word ptr [BP + -0xe],ES
  0051:0e43  MOV AX,ES
  0051:0e45  OR AX,BX
  0051:0e47  JNZ 0x0051:0e4c
  0051:0e49  JMP 0x0051:0edc
  0051:0e4c  LES BX,[BP + -0x10]
  0051:0e4f  PUSH ES
  0051:0e50  PUSH BX
  0051:0e51  MOV AX,0xc
  0051:0e54  PUSH AX
  0051:0e55  CALLF 0x01e2:0002
  0051:0e5a  MOV word ptr [BP + -0xc],BX
  0051:0e5d  MOV word ptr [BP + -0xa],ES
  0051:0e60  MOV word ptr [BP + -0x16],0x0
  0051:0e65  LES BX,[BP + -0x10]
  0051:0e68  MOV AX,word ptr [BP + -0x16]
  0051:0e6b  CMP word ptr ES:[BX + 0x4],AX
  0051:0e6f  JBE 0x0051:0edc
  0051:0e71  MOV CX,0x13
  0051:0e74  MUL CX
  0051:0e76  LES BX,[BP + -0x14]
  0051:0e79  MOV DX,word ptr ES:[BX + 0xa]
  0051:0e7d  MOV SI,AX
  0051:0e7f  LES BX,[BP + -0xc]
  0051:0e82  ADD DX,word ptr ES:[BX + SI]
  0051:0e85  LES DI,[BP + 0xc]
  0051:0e88  CMP DX,word ptr ES:[DI]
  0051:0e8b  JNZ 0x0051:0ed7
  0051:0e8d  LES BX,[BP + -0x14]
  0051:0e90  MOV DX,word ptr ES:[BX + 0xc]
  0051:0e94  LES BX,[BP + -0xc]
  0051:0e97  ADD DX,word ptr ES:[BX + SI + 0x2]
  0051:0e9b  LES DI,[BP + 0xc]
  0051:0e9e  CMP DX,word ptr ES:[DI + 0x2]
  0051:0ea2  JNZ 0x0051:0ed7
  0051:0ea4  LES BX,[BP + -0xc]
  0051:0ea7  MOV AL,byte ptr ES:[BX + SI + 0xe]
  0051:0eab  CMP AL,byte ptr [BP + 0x8]
  0051:0eae  JNZ 0x0051:0edc
  0051:0eb0  MOV AX,word ptr [BP + -0x16]
  0051:0eb3  LES BX,[BP + 0x10]
  0051:0eb6  MOV word ptr ES:[BX],AX
  0051:0eb9  LES BX,[BP + 0x18]
  0051:0ebc  PUSH ES
  0051:0ebd  PUSH BX
  0051:0ebe  MOV AX,word ptr [BP + -0x16]
  0051:0ec1  MOV CX,0x13
  0051:0ec4  MUL CX
  0051:0ec6  MOV SI,AX
  0051:0ec8  LES BX,[BP + -0xc]
  0051:0ecb  PUSH word ptr ES:[BX + SI + 0x4]
  0051:0ecf  PUSH word ptr [BP + 0xa]
  0051:0ed2  CALL 0x0051:0d38
  0051:0ed5  JMP 0x0051:0edf
  0051:0ed7  INC word ptr [BP + -0x16]
  0051:0eda  JMP 0x0051:0e65
  0051:0edc  MOV AX,0xff
  0051:0edf  MOV SP,BP
  0051:0ee1  POP BP
  0051:0ee2  POP DS
  0051:0ee3  RETF 0x14

DELECT_09_MAY_84_0ee6:
  0051:0ee6  PUSH DS
  0051:0ee7  MOV DS,word ptr CS:[0x0]
  0051:0eec  PUSH BP
  0051:0eed  MOV BP,SP
  0051:0eef  SUB SP,0xa
  0051:0ef2  LES BX,[BP + 0xc]
  0051:0ef5  LES AX,ES:[BX]
  0051:0ef8  MOV word ptr [BP + -0x4],AX
  0051:0efb  MOV word ptr [BP + -0x2],ES
  0051:0efe  PUSH ES
  0051:0eff  PUSH AX
  0051:0f00  MOV AX,0x19
  0051:0f03  PUSH AX
  0051:0f04  CALLF 0x01e2:0002
  0051:0f09  MOV word ptr [BP + -0x8],BX
  0051:0f0c  MOV word ptr [BP + -0x6],ES
  0051:0f0f  LES BX,[BP + 0xc]
  0051:0f12  CMP byte ptr ES:[BX + 0xd],0x3
  0051:0f17  JNZ 0x0051:0f6d
  0051:0f19  MOV AL,byte ptr ES:[BX + 0xc]
  0051:0f1d  CMP AL,0x1
  0051:0f1f  JZ 0x0051:0f25
  0051:0f21  OR AL,AL
  0051:0f23  JNZ 0x0051:0f4f
  0051:0f25  CMP byte ptr [BP + 0xa],0x2
  0051:0f29  JNZ 0x0051:0f34
  0051:0f2b  CMP byte ptr [BP + 0x8],0x0
  0051:0f2f  JNZ 0x0051:0f34
  0051:0f31  JMP 0x0051:1005
  0051:0f34  CMP byte ptr [BP + 0xa],0x2
  0051:0f38  JNZ 0x0051:0f43
  0051:0f3a  CMP byte ptr [BP + 0x8],0xff
  0051:0f3e  JNZ 0x0051:0f43
  0051:0f40  JMP 0x0051:1029
  0051:0f43  CMP byte ptr [BP + 0x8],0x0
  0051:0f47  JZ 0x0051:0f4c
  0051:0f49  JMP 0x0051:102d
  0051:0f4c  JMP 0x0051:1009
  0051:0f4f  CMP byte ptr [BP + 0x8],0x0
  0051:0f53  JNZ 0x0051:0f61
  0051:0f55  CMP byte ptr [BP + 0xa],0x1
  0051:0f59  JZ 0x0051:0f5e
  0051:0f5b  JMP 0x0051:0ffd
  0051:0f5e  JMP 0x0051:1001
  0051:0f61  CMP byte ptr [BP + 0xa],0x1
  0051:0f65  JZ 0x0051:0f6a
  0051:0f67  JMP 0x0051:1021
  0051:0f6a  JMP 0x0051:1025
  0051:0f6d  LES BX,[BP + 0xc]
  0051:0f70  CMP byte ptr ES:[BX + 0xd],0x2
  0051:0f75  JZ 0x0051:0f7a
  0051:0f77  JMP 0x0051:1031
  0051:0f7a  MOV SI,word ptr ES:[BX + 0x4]
  0051:0f7e  DEC SI
  0051:0f7f  SHL SI,0x1
  0051:0f81  SHL SI,0x1
  0051:0f83  LES BX,[BP + -0x8]
  0051:0f86  MOV AL,byte ptr [BP + 0xa]
  0051:0f89  CMP byte ptr ES:[BX + SI],AL
  0051:0f8c  MOV CL,0xff
  0051:0f8e  JZ 0x0051:0f91
  0051:0f90  INC CX
  0051:0f91  PUSH CX
  0051:0f92  PUSH AX
  0051:0f93  CALLF 0x01d4:0002
  0051:0f98  LES BX,[BP + 0xc]
  0051:0f9b  MOV SI,word ptr ES:[BX + 0x4]
  0051:0f9f  DEC SI
  0051:0fa0  SHL SI,0x1
  0051:0fa2  SHL SI,0x1
  0051:0fa4  LES BX,[BP + -0x8]
  0051:0fa7  CMP AL,byte ptr ES:[BX + SI]
  0051:0faa  MOV AL,0xff
  0051:0fac  JZ 0x0051:0faf
  0051:0fae  INC AX
  0051:0faf  POP CX
  0051:0fb0  OR AL,CL
  0051:0fb2  RCR AL,0x1
  0051:0fb4  JNC 0x0051:0fc9
  0051:0fb6  LES SI,[BP + 0xc]
  0051:0fb9  MOV SI,word ptr ES:[SI + 0x4]
  0051:0fbd  SHL SI,0x1
  0051:0fbf  SHL SI,0x1
  0051:0fc1  LES BX,[BP + -0x8]
  0051:0fc4  MOV AL,byte ptr ES:[BX + SI]
  0051:0fc7  JMP 0x0051:0fe0
  0051:0fc9  LES SI,[BP + 0xc]
  0051:0fcc  MOV SI,word ptr ES:[SI + 0x4]
  0051:0fd0  DEC SI
  0051:0fd1  SHL SI,0x1
  0051:0fd3  SHL SI,0x1
  0051:0fd5  LES BX,[BP + -0x8]
  0051:0fd8  PUSH word ptr ES:[BX + SI]
  0051:0fdb  CALLF 0x01d4:0002
  0051:0fe0  MOV byte ptr [BP + -0x9],AL
  0051:0fe3  CMP byte ptr [BP + 0x8],0x0
  0051:0fe7  JNZ 0x0051:100d
  0051:0fe9  MOV BL,byte ptr [BP + -0x9]
  0051:0fec  MOV BH,0x0
  0051:0fee  SHL BX,0x1
  0051:0ff0  JMP word ptr CS:[BX + 0xff5]
  0051:0ffd  MOV AL,0xb4
  0051:0fff  JMP 0x0051:1033
  0051:1001  MOV AL,0xb5
  0051:1003  JMP 0x0051:1033
  0051:1005  MOV AL,0xb3
  0051:1007  JMP 0x0051:1033
  0051:1009  MOV AL,0xb2
  0051:100b  JMP 0x0051:1033
  0051:100d  MOV BL,byte ptr [BP + -0x9]
  0051:1010  MOV BH,0x0
  0051:1012  SHL BX,0x1
  0051:1014  JMP word ptr CS:[BX + 0x1019]
  0051:1021  MOV AL,0xb8
  0051:1023  JMP 0x0051:1033
  0051:1025  MOV AL,0xb9
  0051:1027  JMP 0x0051:1033
  0051:1029  MOV AL,0xb7
  0051:102b  JMP 0x0051:1033
  0051:102d  MOV AL,0xb6
  0051:102f  JMP 0x0051:1033
  0051:1031  MOV AL,0xff
  0051:1033  MOV SP,BP
  0051:1035  POP BP
  0051:1036  POP DS
  0051:1037  RETF 0x8

FUN_0051_103a:
  0051:103a  PUSH BP
  0051:103b  MOV BP,SP
  0051:103d  SUB SP,0xc
  0051:1040  LES BX,[BP + 0x12]
  0051:1043  LES BX,ES:[BX + 0x2]
  0051:1047  MOV word ptr [BP + -0x8],BX
  0051:104a  MOV word ptr [BP + -0x6],ES
  0051:104d  CMP byte ptr ES:[BX + 0x3],0x1
  0051:1052  JNZ 0x0051:105e
  0051:1054  LES BX,[BP + 0xe]
  0051:1057  CMP byte ptr ES:[BX + 0x5],0x3
  0051:105c  JZ 0x0051:10d1
  0051:105e  LES BX,[BP + 0xe]
  0051:1061  PUSH ES
  0051:1062  PUSH BX
  0051:1063  LES BX,[BP + 0xa]
  0051:1066  PUSH ES
  0051:1067  PUSH BX
  0051:1068  LES BX,[BP + 0x4]
  0051:106b  PUSH ES
  0051:106c  PUSH BX
  0051:106d  CALLF 0x0051:04cc
  0051:1072  NOT AL
  0051:1074  RCR AL,0x1
  0051:1076  JC 0x0051:1090
  0051:1078  LES BX,[BP + 0x4]
  0051:107b  LES AX,ES:[BX]
  0051:107e  MOV word ptr [BP + -0x4],AX
  0051:1081  MOV word ptr [BP + -0x2],ES
  0051:1084  PUSH ES
  0051:1085  PUSH AX
  0051:1086  LES BX,[BP + 0xa]
  0051:1089  PUSH ES
  0051:108a  PUSH BX
  0051:108b  CALL 0x0051:0465
  0051:108e  RCR AL,0x1
  0051:1090  JNC 0x0051:1095
  0051:1092  JMP 0x0051:1151
  0051:1095  LES BX,[BP + 0x4]
  0051:1098  MOV AL,0x3
  0051:109a  CMP byte ptr ES:[BX + 0xd],AL
  0051:109e  JNZ 0x0051:10d7
  0051:10a0  CMP byte ptr ES:[BX + 0xc],AL
  0051:10a4  JBE 0x0051:10a9
  0051:10a6  JMP 0x0051:1151
  0051:10a9  LES BX,[BP + 0x4]
  0051:10ac  MOV BL,byte ptr ES:[BX + 0xc]
  0051:10b0  MOV BH,0x0
  0051:10b2  SHL BX,0x1
  0051:10b4  JMP word ptr CS:[BX + 0x10b9]
  0051:10c1  MOV AL,byte ptr [BP + 0x8]
  0051:10c4  CMP AL,0x1
  0051:10c6  JZ 0x0051:105c
  0051:10c8  OR AL,AL
  0051:10ca  JMP 0x0051:1125
  0051:10cc  MOV AL,byte ptr [BP + 0x8]
  0051:10cf  CMP AL,0x2
  0051:10d1  JZ 0x0051:1151
  0051:10d3  CMP AL,0x3
  0051:10d5  JMP 0x0051:1125
  0051:10d7  LES BX,[BP + 0x4]
  0051:10da  CMP byte ptr ES:[BX + 0xd],0x2
  0051:10df  JNZ 0x0051:1151
  0051:10e1  LES BX,[BP + -0x4]
  0051:10e4  PUSH ES
  0051:10e5  PUSH BX
  0051:10e6  MOV AX,0x19
  0051:10e9  PUSH AX
  0051:10ea  CALLF 0x01e2:0002
  0051:10ef  MOV word ptr [BP + -0xc],BX
  0051:10f2  MOV word ptr [BP + -0xa],ES
  0051:10f5  PUSH word ptr [BP + 0x8]
  0051:10f8  CALLF 0x01d4:0002
  0051:10fd  LES BX,[BP + 0x4]
  0051:1100  MOV SI,word ptr ES:[BX + 0x4]
  0051:1104  DEC SI
  0051:1105  SHL SI,0x1
  0051:1107  SHL SI,0x1
  0051:1109  LES BX,[BP + -0xc]
  0051:110c  CMP AL,byte ptr ES:[BX + SI]
  0051:110f  JZ 0x0051:1151
  0051:1111  LES BX,[BP + 0x4]
  0051:1114  MOV SI,word ptr ES:[BX + 0x4]
  0051:1118  SHL SI,0x1
  0051:111a  SHL SI,0x1
  0051:111c  LES BX,[BP + -0xc]
  0051:111f  MOV AL,byte ptr ES:[BX + SI]
  0051:1122  CMP AL,byte ptr [BP + 0x8]
  0051:1125  JZ 0x0051:1151
  0051:1127  LES BX,[BP + -0x8]
  0051:112a  CMP byte ptr ES:[BX + 0x3],0x0
  0051:112f  JNZ 0x0051:113d
  0051:1131  LES BX,[BP + 0x4]
  0051:1134  PUSH ES
  0051:1135  PUSH BX
  0051:1136  PUSH word ptr [BP + 0x8]
  0051:1139  MOV AL,0x0
  0051:113b  JMP 0x0051:1147
  0051:113d  LES BX,[BP + 0x4]
  0051:1140  PUSH ES
  0051:1141  PUSH BX
  0051:1142  PUSH word ptr [BP + 0x8]
  0051:1145  MOV AL,0xff
  0051:1147  PUSH AX
  0051:1148  CALLF 0x0051:0ee6
  0051:114d  MOV AH,0x0
  0051:114f  JMP 0x0051:1154
  0051:1151  MOV AX,0xff
  0051:1154  MOV SP,BP
  0051:1156  POP BP
  0051:1157  RET 0x12

DELECT_09_MAY_84_115a:
  0051:115a  PUSH DS
  0051:115b  MOV DS,word ptr CS:[0x0]
  0051:1160  PUSH BP
  0051:1161  MOV BP,SP
  0051:1163  SUB SP,0x1c
  0051:1166  LES BX,[BP + 0x16]
  0051:1169  LES AX,ES:[BX + 0x2]
  0051:116d  MOV word ptr [BP + -0xe],AX
  0051:1170  MOV word ptr [BP + -0xc],ES
  0051:1173  MOV BX,AX
  0051:1175  CMP byte ptr ES:[BX + 0x3],0x1
  0051:117a  JNZ 0x0051:1199
  0051:117c  LES BX,[BP + 0x16]
  0051:117f  PUSH ES
  0051:1180  PUSH BX
  0051:1181  LES BX,[BP + 0x12]
  0051:1184  PUSH ES
  0051:1185  PUSH BX
  0051:1186  LES BX,[BP + 0xe]
  0051:1189  PUSH ES
  0051:118a  PUSH BX
  0051:118b  PUSH word ptr [BP + 0xc]
  0051:118e  LES BX,[BP + 0x8]
  0051:1191  PUSH ES
  0051:1192  PUSH BX
  0051:1193  CALL 0x0051:103a
  0051:1196  JMP 0x0051:1346
  0051:1199  LES BX,[BP + 0x12]
  0051:119c  PUSH ES
  0051:119d  PUSH BX
  0051:119e  LES BX,[BP + 0xe]
  0051:11a1  PUSH ES
  0051:11a2  PUSH BX
  0051:11a3  LEA AX,[BP + -0x1c]
  0051:11a6  PUSH SS
  0051:11a7  PUSH AX
  0051:11a8  CALLF 0x0051:04cc
  0051:11ad  NOT AL
  0051:11af  MOV CL,0x3
  0051:11b1  CMP byte ptr [BP + -0x10],CL
  0051:11b4  MOV DL,0xff
  0051:11b6  JA 0x0051:11b9
  0051:11b8  INC DX
  0051:11b9  OR AL,DL
  0051:11bb  CMP byte ptr [BP + 0xc],CL
  0051:11be  MOV CL,0xff
  0051:11c0  JA 0x0051:11c3
  0051:11c2  INC CX
  0051:11c3  OR AL,CL
  0051:11c5  RCR AL,0x1
  0051:11c7  JNC 0x0051:11cc
  0051:11c9  JMP 0x0051:1343
  0051:11cc  LES BX,[BP + -0x1c]
  0051:11cf  PUSH ES
  0051:11d0  PUSH BX
  0051:11d1  MOV AX,0x19
  0051:11d4  PUSH AX
  0051:11d5  CALLF 0x01e2:0002
  0051:11da  MOV word ptr [BP + -0xa],BX
  0051:11dd  MOV word ptr [BP + -0x8],ES
  0051:11e0  MOV AX,word ptr [BP + -0x18]
  0051:11e3  MOV word ptr [BP + -0x2],AX
  0051:11e6  LES BX,[BP + -0x1c]
  0051:11e9  PUSH ES
  0051:11ea  PUSH BX
  0051:11eb  LES BX,[BP + 0xe]
  0051:11ee  PUSH ES
  0051:11ef  PUSH BX
  0051:11f0  CALL 0x0051:0465
  0051:11f3  NOT AL
  0051:11f5  CMP byte ptr [BP + -0xf],0x2
  0051:11f9  MOV CL,0xff
  0051:11fb  JZ 0x0051:11fe
  0051:11fd  INC CX
  0051:11fe  AND AL,CL
  0051:1200  RCR AL,0x1
  0051:1202  JC 0x0051:1207
  0051:1204  JMP 0x0051:12cb
  0051:1207  MOV BL,byte ptr [BP + 0xc]
  0051:120a  MOV BH,0x0
  0051:120c  SHL BX,0x1
  0051:120e  JMP word ptr CS:[BX + 0x1213]
  0051:121b  MOV SI,word ptr [BP + -0x2]
  0051:121e  SHL SI,0x1
  0051:1220  SHL SI,0x1
  0051:1222  LES BX,[BP + -0xa]
  0051:1225  CMP byte ptr ES:[BX + SI + 0x3],0xf
  0051:122a  JNZ 0x0051:1231
  0051:122c  MOV AX,0xae
  0051:122f  JMP 0x0051:129d
  0051:1231  MOV SI,word ptr [BP + -0x2]
  0051:1234  SHL SI,0x1
  0051:1236  SHL SI,0x1
  0051:1238  LES BX,[BP + -0xa]
  0051:123b  CMP byte ptr ES:[BX + SI + 0x3],0x15
  0051:1240  JNZ 0x0051:1298
  0051:1242  MOV AX,0xb0
  0051:1245  JMP 0x0051:12b3
  0051:1247  MOV SI,word ptr [BP + -0x2]
  0051:124a  SHL SI,0x1
  0051:124c  SHL SI,0x1
  0051:124e  LES BX,[BP + -0xa]
  0051:1251  CMP byte ptr ES:[BX + SI + 0x3],0x9
  0051:1256  JNZ 0x0051:125d
  0051:1258  MOV AX,0xaf
  0051:125b  JMP 0x0051:12c9
  0051:125d  MOV SI,word ptr [BP + -0x2]
  0051:1260  SHL SI,0x1
  0051:1262  SHL SI,0x1
  0051:1264  LES BX,[BP + -0xa]
  0051:1267  CMP byte ptr ES:[BX + SI + 0x3],0xc
  0051:126c  JNZ 0x0051:12c4
  0051:126e  MOV AX,0xb1
  0051:1271  JMP 0x0051:125b
  0051:1273  MOV SI,word ptr [BP + -0x2]
  0051:1276  SHL SI,0x1
  0051:1278  SHL SI,0x1
  0051:127a  LES BX,[BP + -0xa]
  0051:127d  CMP byte ptr ES:[BX + SI + 0x3],0xf
  0051:1282  JNZ 0x0051:1289
  0051:1284  MOV AX,0xab
  0051:1287  JMP 0x0051:125b
  0051:1289  MOV SI,word ptr [BP + -0x2]
  0051:128c  SHL SI,0x1
  0051:128e  SHL SI,0x1
  0051:1290  LES BX,[BP + -0xa]
  0051:1293  CMP byte ptr ES:[BX + SI + 0x3],0x9
  0051:1298  JNZ 0x0051:126c
  0051:129a  MOV AX,0xaa
  0051:129d  JMP 0x0051:125b
  0051:129f  MOV SI,word ptr [BP + -0x2]
  0051:12a2  SHL SI,0x1
  0051:12a4  SHL SI,0x1
  0051:12a6  LES BX,[BP + -0xa]
  0051:12a9  CMP byte ptr ES:[BX + SI + 0x3],0xc
  0051:12ae  JNZ 0x0051:12b5
  0051:12b0  MOV AX,0xac
  0051:12b3  JMP 0x0051:125b
  0051:12b5  MOV SI,word ptr [BP + -0x2]
  0051:12b8  SHL SI,0x1
  0051:12ba  SHL SI,0x1
  0051:12bc  LES BX,[BP + -0xa]
  0051:12bf  CMP byte ptr ES:[BX + SI + 0x3],0x15
  0051:12c4  JNZ 0x0051:1343
  0051:12c6  MOV AX,0xad
  0051:12c9  JMP 0x0051:1346
  0051:12cb  MOV BL,byte ptr [BP + 0xc]
  0051:12ce  MOV BH,0x0
  0051:12d0  SHL BX,0x1
  0051:12d2  JMP word ptr CS:[BX + 0x12d7]
  0051:12df  MOV BL,byte ptr [BP + -0x10]
  0051:12e2  MOV BH,0x0
  0051:12e4  SHL BX,0x1
  0051:12e6  JMP word ptr CS:[BX + 0x12eb]
  0051:12f3  MOV AX,0x72
  0051:12f6  JMP 0x0051:1346
  0051:12f8  MOV BL,byte ptr [BP + -0x10]
  0051:12fb  MOV BH,0x0
  0051:12fd  SHL BX,0x1
  0051:12ff  JMP word ptr CS:[BX + 0x1304]
  0051:130c  MOV AX,0x78
  0051:130f  JMP 0x0051:1346
  0051:1311  MOV BL,byte ptr [BP + -0x10]
  0051:1314  MOV BH,0x0
  0051:1316  SHL BX,0x1
  0051:1318  JMP word ptr CS:[BX + 0x131d]
  0051:1325  MOV AX,0x75
  0051:1328  JMP 0x0051:1346
  0051:132a  MOV BL,byte ptr [BP + -0x10]
  0051:132d  MOV BH,0x0
  0051:132f  SHL BX,0x1
  0051:1331  JMP word ptr CS:[BX + 0x1336]
  0051:133e  MOV AX,0x6f
  0051:1341  JMP 0x0051:1346
  0051:1343  MOV AX,0xff
  0051:1346  MOV SP,BP
  0051:1348  POP BP
  0051:1349  POP DS
  0051:134a  RETF 0x12

DELECT_09_MAY_84_134d:
  0051:134d  PUSH DS
  0051:134e  MOV DS,word ptr CS:[0x0]
  0051:1353  PUSH BP
  0051:1354  MOV BP,SP
  0051:1356  SUB SP,0xa
  0051:1359  LES BX,[BP + 0x1c]
  0051:135c  LES BX,ES:[BX + 0x2]
  0051:1360  MOV word ptr [BP + -0x8],BX
  0051:1363  MOV word ptr [BP + -0x6],ES
  0051:1366  LEA AX,[BX + 0x1c]
  0051:1369  MOV word ptr [BP + -0x4],AX
  0051:136c  MOV word ptr [BP + -0x2],ES
  0051:136f  LES BX,[BP + -0x8]
  0051:1372  CMP byte ptr ES:[BX + 0x3],0x1
  0051:1377  JNZ 0x0051:137f
  0051:1379  MOV byte ptr [BP + -0x9],0x2
  0051:137d  JMP 0x0051:1383
  0051:137f  MOV byte ptr [BP + -0x9],0x1
  0051:1383  LES BX,[BP + 0x14]
  0051:1386  MOV AX,word ptr ES:[BX]
  0051:1389  LES BX,[BP + -0x4]
  0051:138c  SUB AX,word ptr ES:[BX]
  0051:138f  LES BX,[BP + 0x18]
  0051:1392  MOV word ptr ES:[BX],AX
  0051:1395  LES BX,[BP + 0x14]
  0051:1398  MOV AX,word ptr ES:[BX + 0x2]
  0051:139c  LES BX,[BP + -0x4]
  0051:139f  SUB AX,word ptr ES:[BX + 0x2]
  0051:13a3  LES BX,[BP + 0x18]
  0051:13a6  MOV word ptr ES:[BX + 0x2],AX
  0051:13aa  MOV AL,0x0
  0051:13ac  LES BX,[BP + 0x18]
  0051:13af  MOV byte ptr ES:[BX + 0x4],AL
  0051:13b3  LES BX,[BP + 0x18]
  0051:13b6  MOV word ptr ES:[BX + 0x5],0xe
  0051:13bc  LES BX,[BP + 0x18]
  0051:13bf  MOV byte ptr ES:[BX + 0x7],0x4
  0051:13c4  MOV CX,0x1
  0051:13c7  LES BX,[BP + 0x18]
  0051:13ca  MOV word ptr ES:[BX + 0x8],CX
  0051:13ce  LES BX,[BP + 0x18]
  0051:13d1  MOV word ptr ES:[BX + 0xa],CX
  0051:13d5  MOV DI,word ptr [BP + 0x10]
  0051:13d8  OR DI,word ptr [BP + 0xe]
  0051:13db  JZ 0x0051:13e4
  0051:13dd  LES BX,[BP + 0xe]
  0051:13e0  MOV AL,byte ptr ES:[BX + 0x5]
  0051:13e4  MOV byte ptr [BP + -0xa],AL
  0051:13e7  CMP byte ptr [BP + -0xa],0x7
  0051:13eb  JBE 0x0051:13f3
  0051:13ed  MOV AX,0xfe6e
  0051:13f0  JMP 0x0051:14fe
  0051:13f3  MOV BL,byte ptr [BP + -0xa]
  0051:13f6  MOV BH,0x0
  0051:13f8  SHL BX,0x1
  0051:13fa  JMP word ptr CS:[BX + 0x13ff]
  0051:140f  LES BX,[BP + 0x1c]
  0051:1412  PUSH ES
  0051:1413  PUSH BX
  0051:1414  PUSH word ptr [BP + 0x12]
  0051:1417  CALLF 0x01d8:0002
  0051:141c  JMP 0x0051:1454
  0051:141e  LES BX,[BP + 0x1c]
  0051:1421  PUSH ES
  0051:1422  PUSH BX
  0051:1423  LES BX,[BP + 0xe]
  0051:1426  PUSH ES
  0051:1427  PUSH BX
  0051:1428  LES BX,[BP + 0xa]
  0051:142b  PUSH ES
  0051:142c  PUSH BX
  0051:142d  LES BX,[BP + 0x14]
  0051:1430  PUSH ES
  0051:1431  PUSH BX
  0051:1432  PUSH word ptr [BP + 0x12]
  0051:1435  PUSH word ptr [BP + -0x9]
  0051:1438  JMP 0x0051:148e
  0051:143a  LES BX,[BP + 0x1c]
  0051:143d  PUSH ES
  0051:143e  PUSH BX
  0051:143f  LES BX,[BP + 0xe]
  0051:1442  PUSH ES
  0051:1443  PUSH BX
  0051:1444  LES BX,[BP + 0x14]
  0051:1447  PUSH ES
  0051:1448  PUSH BX
  0051:1449  PUSH word ptr [BP + 0x12]
  0051:144c  LES BX,[BP + 0xa]
  0051:144f  PUSH ES
  0051:1450  PUSH BX
  0051:1451  CALL 0x0051:103a
  0051:1454  JMP 0x0051:14c5
  0051:1456  LES BX,[BP + 0x1c]
  0051:1459  PUSH ES
  0051:145a  PUSH BX
  0051:145b  LES BX,[BP + 0xe]
  0051:145e  PUSH ES
  0051:145f  PUSH BX
  0051:1460  LES BX,[BP + 0x14]
  0051:1463  PUSH ES
  0051:1464  PUSH BX
  0051:1465  PUSH word ptr [BP + 0x12]
  0051:1468  LES BX,[BP + 0xa]
  0051:146b  PUSH ES
  0051:146c  PUSH BX
  0051:146d  CALLF 0x0051:115a
  0051:1472  JMP 0x0051:14c5
  0051:1474  LES BX,[BP + 0x1c]
  0051:1477  PUSH ES
  0051:1478  PUSH BX
  0051:1479  LES BX,[BP + 0xe]
  0051:147c  PUSH ES
  0051:147d  PUSH BX
  0051:147e  LES BX,[BP + 0xa]
  0051:1481  PUSH ES
  0051:1482  PUSH BX
  0051:1483  LES BX,[BP + 0x14]
  0051:1486  PUSH ES
  0051:1487  PUSH BX
  0051:1488  PUSH word ptr [BP + 0x12]
  0051:148b  MOV AL,0x3
  0051:148d  PUSH AX
  0051:148e  CALLF 0x0051:0e0a
  0051:1493  JMP 0x0051:14c5
  0051:1495  LES BX,[BP + 0x18]
  0051:1498  MOV word ptr ES:[BX + 0xc],0xff
  0051:149e  JMP 0x0051:14eb
  0051:14a0  MOV AX,word ptr [BP + 0x8]
  0051:14a3  CMP AX,0x4
  0051:14a6  JNZ 0x0051:14ce
  0051:14a8  LES BX,[BP + 0x1c]
  0051:14ab  PUSH ES
  0051:14ac  PUSH BX
  0051:14ad  LES BX,[BP + 0xe]
  0051:14b0  PUSH ES
  0051:14b1  PUSH BX
  0051:14b2  LES BX,[BP + 0x14]
  0051:14b5  PUSH ES
  0051:14b6  PUSH BX
  0051:14b7  PUSH word ptr [BP + 0x12]
  0051:14ba  LES BX,[BP + 0xa]
  0051:14bd  PUSH ES
  0051:14be  PUSH BX
  0051:14bf  PUSH AX
  0051:14c0  CALLF 0x0051:0898
  0051:14c5  LES BX,[BP + 0x18]
  0051:14c8  MOV word ptr ES:[BX + 0xc],AX
  0051:14cc  JMP 0x0051:14eb
  0051:14ce  LES BX,[BP + 0x1c]
  0051:14d1  PUSH ES
  0051:14d2  PUSH BX
  0051:14d3  LES BX,[BP + 0xe]
  0051:14d6  PUSH ES
  0051:14d7  PUSH BX
  0051:14d8  LES BX,[BP + 0x14]
  0051:14db  PUSH ES
  0051:14dc  PUSH BX
  0051:14dd  PUSH word ptr [BP + 0x12]
  0051:14e0  LES BX,[BP + 0xa]
  0051:14e3  PUSH ES
  0051:14e4  PUSH BX
  0051:14e5  PUSH word ptr [BP + 0x8]
  0051:14e8  CALL 0x0051:0b93
  0051:14eb  LES BX,[BP + 0x18]
  0051:14ee  CMP word ptr ES:[BX + 0xc],0xff
  0051:14f4  JNZ 0x0051:14fb
  0051:14f6  MOV AX,0xfede
  0051:14f9  JMP 0x0051:14fe
  0051:14fb  MOV AX,0x2
  0051:14fe  MOV SP,BP
  0051:1500  POP BP
  0051:1501  POP DS
  0051:1502  RETF 0x18
