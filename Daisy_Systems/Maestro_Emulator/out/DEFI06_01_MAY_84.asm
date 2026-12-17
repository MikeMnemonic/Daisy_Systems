
caseD_4a:
  012e:0002  PUSH BP
  012e:0003  MOV BP,SP
  012e:0005  SUB SP,0x16
  012e:0008  LES BX,[BP + 0xc]
  012e:000b  PUSH ES
  012e:000c  PUSH BX
  012e:000d  LES BX,[BP + 0x8]
  012e:0010  PUSH ES
  012e:0011  PUSH BX
  012e:0012  CALLF 0x012c:0002
  012e:0017  MOV word ptr [BP + -0x8],BX
  012e:001a  MOV word ptr [BP + -0x6],ES
  012e:001d  MOV AX,ES
  012e:001f  OR AX,BX
  012e:0021  JNZ 0x012e:0026
  012e:0023  JMP 0x012e:0149
  012e:0026  MOV AX,word ptr [BP + -0x6]
  012e:0029  MOV CX,word ptr [BP + -0x8]
  012e:002c  ADD CX,0x4
  012e:002f  PUSH AX
  012e:0030  MOV word ptr [BP + -0x4],CX
  012e:0033  MOV word ptr [BP + -0x2],AX
  012e:0036  LES BX,[BP + 0xc]
  012e:0039  MOV AX,word ptr ES:[BX + 0xa]
  012e:003d  MOV word ptr [BP + -0x12],AX
  012e:0040  MOV AX,word ptr ES:[BX + 0xc]
  012e:0044  MOV word ptr [BP + -0x14],AX
  012e:0047  MOV AX,word ptr [BP + -0x8]
  012e:004a  LES BX,[BP + -0x8]
  012e:004d  ADD AX,word ptr ES:[BX + 0x1]
  012e:0051  DEC AX
  012e:0052  POP CX
  012e:0053  MOV word ptr [BP + -0xc],AX
  012e:0056  MOV word ptr [BP + -0xa],CX
  012e:0059  MOV AX,word ptr [BP + -0x4]
  012e:005c  CMP AX,word ptr [BP + -0xc]
  012e:005f  JC 0x012e:0064
  012e:0061  JMP 0x012e:0140
  012e:0064  LES BX,[BP + -0x4]
  012e:0067  CMP byte ptr ES:[BX],0x4
  012e:006b  JBE 0x012e:0070
  012e:006d  JMP 0x012e:0149
  012e:0070  LES BX,[BP + -0x4]
  012e:0073  MOV BL,byte ptr ES:[BX]
  012e:0076  MOV BH,0x0
  012e:0078  SHL BX,0x1
  012e:007a  JMP word ptr CS:[BX + 0x7f]
  012e:0087  PUSH word ptr [BP + -0x12]
  012e:008a  PUSH word ptr [BP + -0x14]
  012e:008d  MOV AX,0x1
  012e:0090  PUSH AX
  012e:0091  LES BX,[BP + -0x4]
  012e:0094  PUSH word ptr ES:[BX + 0x1]
  012e:0098  PUSH word ptr [BP + 0x6]
  012e:009b  PUSH word ptr [BP + 0x4]
  012e:009e  CALLF 0x0146:0002
  012e:00a3  MOV byte ptr [BP + -0x15],AL
  012e:00a6  LES BX,[BP + -0x4]
  012e:00a9  MOV AX,word ptr ES:[BX + 0x1]
  012e:00ad  ADD word ptr [BP + -0x12],AX
  012e:00b0  JMP 0x012e:011e
  012e:00b2  LES BX,[BP + -0x4]
  012e:00b5  MOV AX,word ptr ES:[BX + 0x1]
  012e:00b9  MOV CX,word ptr [BP + -0x12]
  012e:00bc  SUB CX,AX
  012e:00be  MOV word ptr [BP + -0x12],CX
  012e:00c1  INC CX
  012e:00c2  PUSH CX
  012e:00c3  PUSH word ptr [BP + -0x14]
  012e:00c6  MOV DI,0x1
  012e:00c9  PUSH DI
  012e:00ca  JMP 0x012e:010f
  012e:00cc  PUSH word ptr [BP + -0x12]
  012e:00cf  PUSH word ptr [BP + -0x14]
  012e:00d2  LES BX,[BP + -0x4]
  012e:00d5  PUSH word ptr ES:[BX + 0x1]
  012e:00d9  MOV AX,0x1
  012e:00dc  PUSH AX
  012e:00dd  PUSH word ptr [BP + 0x6]
  012e:00e0  PUSH word ptr [BP + 0x4]
  012e:00e3  CALLF 0x0146:0002
  012e:00e8  MOV byte ptr [BP + -0x15],AL
  012e:00eb  LES BX,[BP + -0x4]
  012e:00ee  MOV AX,word ptr ES:[BX + 0x1]
  012e:00f2  ADD word ptr [BP + -0x14],AX
  012e:00f5  JMP 0x012e:011e
  012e:00f7  LES BX,[BP + -0x4]
  012e:00fa  MOV AX,word ptr ES:[BX + 0x1]
  012e:00fe  MOV CX,word ptr [BP + -0x14]
  012e:0101  SUB CX,AX
  012e:0103  MOV word ptr [BP + -0x14],CX
  012e:0106  PUSH word ptr [BP + -0x12]
  012e:0109  INC CX
  012e:010a  PUSH CX
  012e:010b  PUSH AX
  012e:010c  MOV AX,0x1
  012e:010f  PUSH AX
  012e:0110  PUSH word ptr [BP + 0x6]
  012e:0113  PUSH word ptr [BP + 0x4]
  012e:0116  CALLF 0x0146:0002
  012e:011b  MOV byte ptr [BP + -0x15],AL
  012e:011e  MOV AL,0xff
  012e:0120  CMP byte ptr [BP + -0x15],AL
  012e:0123  JZ 0x012e:014b
  012e:0125  LES AX,[BP + -0x4]
  012e:0128  MOV word ptr [BP + -0x10],AX
  012e:012b  MOV word ptr [BP + -0xe],ES
  012e:012e  MOV AX,word ptr [BP + -0x4]
  012e:0131  ADD AX,0x4
  012e:0134  MOV CX,word ptr [BP + -0x2]
  012e:0137  MOV word ptr [BP + -0x4],AX
  012e:013a  MOV word ptr [BP + -0x2],CX
  012e:013d  JMP 0x012e:0059
  012e:0140  LES AX,[BP + -0x10]
  012e:0143  MOV word ptr [BP + -0x4],AX
  012e:0146  MOV word ptr [BP + -0x2],ES
  012e:0149  MOV AL,0x0
  012e:014b  MOV SP,BP
  012e:014d  POP BP
  012e:014e  RET 0xc

FUN_012e_0151:
  012e:0151  PUSH BP
  012e:0152  MOV BP,SP
  012e:0154  PUSH CX
  012e:0155  PUSH CX
  012e:0156  LES BX,[BP + 0xc]
  012e:0159  PUSH ES
  012e:015a  PUSH BX
  012e:015b  LES BX,[BP + 0x8]
  012e:015e  PUSH ES
  012e:015f  PUSH BX
  012e:0160  CALLF 0x012c:0002
  012e:0165  MOV word ptr [BP + -0x4],BX
  012e:0168  MOV word ptr [BP + -0x2],ES
  012e:016b  MOV AX,ES
  012e:016d  OR AX,BX
  012e:016f  JNZ 0x012e:0175
  012e:0171  MOV AL,0x0
  012e:0173  JMP 0x012e:0196
  012e:0175  LES BX,[BP + 0xc]
  012e:0178  PUSH word ptr ES:[BX + 0xa]
  012e:017c  PUSH word ptr ES:[BX + 0xc]
  012e:0180  LES BX,[BP + -0x4]
  012e:0183  PUSH word ptr ES:[BX + 0x5]
  012e:0187  PUSH word ptr ES:[BX + 0x3]
  012e:018b  PUSH word ptr [BP + 0x6]
  012e:018e  PUSH word ptr [BP + 0x4]
  012e:0191  CALLF 0x0146:0002
  012e:0196  MOV SP,BP
  012e:0198  POP BP
  012e:0199  RET 0xc

DEFI06_01_MAY_84_019c:
  012e:019c  PUSH DS
  012e:019d  MOV DS,word ptr CS:[0x0]
  012e:01a2  PUSH BP
  012e:01a3  MOV BP,SP
  012e:01a5  PUSH CX
  012e:01a6  PUSH CX
  012e:01a7  LES BX,[BP + 0x10]
  012e:01aa  PUSH ES
  012e:01ab  PUSH BX
  012e:01ac  LES BX,[BP + 0xc]
  012e:01af  PUSH ES
  012e:01b0  PUSH BX
  012e:01b1  CALLF 0x012c:0002
  012e:01b6  MOV word ptr [BP + -0x4],BX
  012e:01b9  MOV word ptr [BP + -0x2],ES
  012e:01bc  MOV AX,ES
  012e:01be  OR AX,BX
  012e:01c0  JNZ 0x012e:01c6
  012e:01c2  MOV AL,0x0
  012e:01c4  JMP 0x012e:01e7
  012e:01c6  LES BX,[BP + 0x10]
  012e:01c9  PUSH word ptr ES:[BX + 0xa]
  012e:01cd  PUSH word ptr ES:[BX + 0xc]
  012e:01d1  LES BX,[BP + -0x4]
  012e:01d4  PUSH word ptr ES:[BX + 0x6]
  012e:01d8  PUSH word ptr ES:[BX + 0x4]
  012e:01dc  PUSH word ptr [BP + 0xa]
  012e:01df  PUSH word ptr [BP + 0x8]
  012e:01e2  CALLF 0x0146:0002
  012e:01e7  MOV SP,BP
  012e:01e9  POP BP
  012e:01ea  POP DS
  012e:01eb  RETF 0xc

FUN_012e_01ee:
  012e:01ee  PUSH BP
  012e:01ef  MOV BP,SP
  012e:01f1  MOV AX,word ptr [BP + 0xa]
  012e:01f4  LES BX,[BP + 0xc]
  012e:01f7  ADD AX,word ptr ES:[BX]
  012e:01fa  PUSH AX
  012e:01fb  MOV AX,word ptr [BP + 0x8]
  012e:01fe  ADD AX,word ptr ES:[BX + 0x2]
  012e:0202  PUSH AX
  012e:0203  PUSH word ptr ES:[BX + 0x9]
  012e:0207  PUSH word ptr ES:[BX + 0x7]
  012e:020b  PUSH word ptr [BP + 0x6]
  012e:020e  PUSH word ptr [BP + 0x4]
  012e:0211  CALLF 0x0146:0002
  012e:0216  POP BP
  012e:0217  RET 0xc

FUN_012e_021a:
  012e:021a  PUSH BP
  012e:021b  MOV BP,SP
  012e:021d  MOV AX,word ptr [BP + 0xa]
  012e:0220  LES BX,[BP + 0xc]
  012e:0223  ADD AX,word ptr ES:[BX]
  012e:0226  PUSH AX
  012e:0227  MOV AX,word ptr [BP + 0x8]
  012e:022a  ADD AX,word ptr ES:[BX + 0x2]
  012e:022e  PUSH AX
  012e:022f  PUSH word ptr ES:[BX + 0xa]
  012e:0233  PUSH word ptr ES:[BX + 0x8]
  012e:0237  PUSH word ptr [BP + 0x6]
  012e:023a  PUSH word ptr [BP + 0x4]
  012e:023d  CALLF 0x0146:0002
  012e:0242  POP BP
  012e:0243  RET 0xc

FUN_012e_0246:
  012e:0246  PUSH BP
  012e:0247  MOV BP,SP
  012e:0249  SUB SP,0xa
  012e:024c  LES BX,[BP + 0xc]
  012e:024f  PUSH ES
  012e:0250  PUSH BX
  012e:0251  LES BX,[BP + 0x8]
  012e:0254  PUSH ES
  012e:0255  PUSH BX
  012e:0256  CALLF 0x012c:0002
  012e:025b  MOV word ptr [BP + -0x8],BX
  012e:025e  MOV word ptr [BP + -0x6],ES
  012e:0261  MOV AX,ES
  012e:0263  OR AX,BX
  012e:0265  JZ 0x012e:028e
  012e:0267  MOV AX,0x0
  012e:026a  MOV DX,AX
  012e:026c  MOV word ptr [BP + -0x4],AX
  012e:026f  MOV word ptr [BP + -0x2],DX
  012e:0272  LES BX,[BP + -0x8]
  012e:0275  PUSH ES
  012e:0276  PUSH BX
  012e:0277  LES BX,[BP + -0x4]
  012e:027a  PUSH ES
  012e:027b  PUSH BX
  012e:027c  MOV AL,0xff
  012e:027e  PUSH AX
  012e:027f  CALLF 0x0142:0002
  012e:0284  MOV word ptr [BP + -0x4],BX
  012e:0287  MOV word ptr [BP + -0x2],ES
  012e:028a  MOV AX,ES
  012e:028c  OR AX,BX
  012e:028e  JZ 0x012e:030d
  012e:0290  CMP byte ptr ES:[BX + 0x4],0x2
  012e:0295  JA 0x012e:030d
  012e:0297  LES BX,[BP + -0x4]
  012e:029a  MOV BL,byte ptr ES:[BX + 0x4]
  012e:029e  MOV BH,0x0
  012e:02a0  SHL BX,0x1
  012e:02a2  JMP word ptr CS:[BX + 0x2a7]
  012e:02ad  LES BX,[BP + -0x4]
  012e:02b0  PUSH ES
  012e:02b1  PUSH BX
  012e:02b2  LES BX,[BP + 0xc]
  012e:02b5  PUSH word ptr ES:[BX + 0xa]
  012e:02b9  PUSH word ptr ES:[BX + 0xc]
  012e:02bd  PUSH word ptr [BP + 0x6]
  012e:02c0  PUSH word ptr [BP + 0x4]
  012e:02c3  CALL 0x012e:021a
  012e:02c6  JMP 0x012e:02fe
  012e:02c8  LES BX,[BP + -0x4]
  012e:02cb  PUSH ES
  012e:02cc  PUSH BX
  012e:02cd  LES BX,[BP + 0xc]
  012e:02d0  PUSH word ptr ES:[BX + 0xa]
  012e:02d4  PUSH word ptr ES:[BX + 0xc]
  012e:02d8  PUSH word ptr [BP + 0x6]
  012e:02db  PUSH word ptr [BP + 0x4]
  012e:02de  CALLF 0x014a:0002
  012e:02e3  JMP 0x012e:02fe
  012e:02e5  LES BX,[BP + -0x4]
  012e:02e8  PUSH ES
  012e:02e9  PUSH BX
  012e:02ea  LES BX,[BP + 0xc]
  012e:02ed  PUSH word ptr ES:[BX + 0xa]
  012e:02f1  PUSH word ptr ES:[BX + 0xc]
  012e:02f5  PUSH word ptr [BP + 0x6]
  012e:02f8  PUSH word ptr [BP + 0x4]
  012e:02fb  CALL 0x012e:01ee
  012e:02fe  MOV byte ptr [BP + -0x9],AL
  012e:0301  MOV AL,0xff
  012e:0303  CMP byte ptr [BP + -0x9],AL
  012e:0306  JZ 0x012e:030b
  012e:0308  JMP 0x012e:0272
  012e:030b  JMP 0x012e:030f
  012e:030d  MOV AL,0x0
  012e:030f  MOV SP,BP
  012e:0311  POP BP
  012e:0312  RET 0xc

DEFI06_01_MAY_84_0315:
  012e:0315  PUSH DS
  012e:0316  MOV DS,word ptr CS:[0x0]
  012e:031b  PUSH BP
  012e:031c  MOV BP,SP
  012e:031e  SUB SP,0xa
  012e:0321  MOV AX,0x0
  012e:0324  MOV DX,AX
  012e:0326  MOV word ptr [BP + -0x4],AX
  012e:0329  MOV word ptr [BP + -0x2],DX
  012e:032c  LES BX,[BP + 0x10]
  012e:032f  PUSH ES
  012e:0330  PUSH BX
  012e:0331  LES BX,[BP + -0x4]
  012e:0334  PUSH ES
  012e:0335  PUSH BX
  012e:0336  MOV AL,0xff
  012e:0338  PUSH AX
  012e:0339  PUSH AX
  012e:033a  CALLF 0x0130:0002
  012e:033f  MOV word ptr [BP + -0x4],BX
  012e:0342  MOV word ptr [BP + -0x2],ES
  012e:0345  MOV AX,ES
  012e:0347  OR AX,BX
  012e:0349  JZ 0x012e:0355
  012e:034b  LES BX,[BP + -0x4]
  012e:034e  CMP byte ptr ES:[BX + 0x3],0xa
  012e:0353  JBE 0x012e:035a
  012e:0355  MOV AL,0x0
  012e:0357  JMP 0x012e:0402
  012e:035a  LES BX,[BP + -0x4]
  012e:035d  CMP word ptr ES:[BX + 0x5],0x0
  012e:0362  JZ 0x012e:032c
  012e:0364  MOV AL,byte ptr ES:[BX + 0x3]
  012e:0368  CMP AL,0x1
  012e:036a  JZ 0x012e:0378
  012e:036c  CMP AL,0x3
  012e:036e  JZ 0x012e:0378
  012e:0370  CMP AL,0x2
  012e:0372  JZ 0x012e:0378
  012e:0374  CMP AL,0x7
  012e:0376  JNZ 0x012e:032c
  012e:0378  LES BX,[BP + -0x4]
  012e:037b  PUSH ES
  012e:037c  PUSH BX
  012e:037d  LES BX,[BP + 0xc]
  012e:0380  PUSH ES
  012e:0381  PUSH BX
  012e:0382  CALLF 0x012c:0002
  012e:0387  MOV word ptr [BP + -0x8],BX
  012e:038a  MOV word ptr [BP + -0x6],ES
  012e:038d  MOV BL,byte ptr ES:[BX]
  012e:0390  MOV BH,0x0
  012e:0392  SHL BX,0x1
  012e:0394  JMP word ptr CS:[BX + 0x399]
  012e:03a1  LES BX,[BP + -0x4]
  012e:03a4  PUSH ES
  012e:03a5  PUSH BX
  012e:03a6  LES BX,[BP + 0xc]
  012e:03a9  PUSH ES
  012e:03aa  PUSH BX
  012e:03ab  PUSH word ptr [BP + 0xa]
  012e:03ae  PUSH word ptr [BP + 0x8]
  012e:03b1  CALLF 0x012e:019c
  012e:03b6  JMP 0x012e:03f5
  012e:03b8  LES BX,[BP + -0x4]
  012e:03bb  PUSH ES
  012e:03bc  PUSH BX
  012e:03bd  LES BX,[BP + 0xc]
  012e:03c0  PUSH ES
  012e:03c1  PUSH BX
  012e:03c2  PUSH word ptr [BP + 0xa]
  012e:03c5  PUSH word ptr [BP + 0x8]
  012e:03c8  CALL 0x012e:0002
  012e:03cb  JMP 0x012e:03f5
  012e:03cd  LES BX,[BP + -0x4]
  012e:03d0  PUSH ES
  012e:03d1  PUSH BX
  012e:03d2  LES BX,[BP + 0xc]
  012e:03d5  PUSH ES
  012e:03d6  PUSH BX
  012e:03d7  PUSH word ptr [BP + 0xa]
  012e:03da  PUSH word ptr [BP + 0x8]
  012e:03dd  CALL 0x012e:0151
  012e:03e0  JMP 0x012e:03f5
  012e:03e2  LES BX,[BP + -0x4]
  012e:03e5  PUSH ES
  012e:03e6  PUSH BX
  012e:03e7  LES BX,[BP + 0xc]
  012e:03ea  PUSH ES
  012e:03eb  PUSH BX
  012e:03ec  PUSH word ptr [BP + 0xa]
  012e:03ef  PUSH word ptr [BP + 0x8]
  012e:03f2  CALL 0x012e:0246
  012e:03f5  MOV byte ptr [BP + -0x9],AL
  012e:03f8  MOV AL,0xff
  012e:03fa  CMP byte ptr [BP + -0x9],AL
  012e:03fd  JZ 0x012e:0402
  012e:03ff  JMP 0x012e:032c
  012e:0402  MOV SP,BP
  012e:0404  POP BP
  012e:0405  POP DS
  012e:0406  RETF 0xc

FUN_012e_0409:
  012e:0409  PUSH BP
  012e:040a  MOV BP,SP
  012e:040c  SUB SP,0x1c
  012e:040f  MOV AX,0x0
  012e:0412  MOV DX,AX
  012e:0414  MOV word ptr [BP + -0x4],AX
  012e:0417  MOV word ptr [BP + -0x2],DX
  012e:041a  LES BX,[BP + -0x4]
  012e:041d  PUSH ES
  012e:041e  PUSH BX
  012e:041f  LEA AX,[BP + -0x12]
  012e:0422  PUSH SS
  012e:0423  PUSH AX
  012e:0424  LES BX,[BP + 0x16]
  012e:0427  PUSH ES
  012e:0428  PUSH BX
  012e:0429  PUSH word ptr [BP + 0x4]
  012e:042c  CALLF 0x0136:0002
  012e:0431  MOV word ptr [BP + -0x4],BX
  012e:0434  MOV word ptr [BP + -0x2],ES
  012e:0437  PUSH word ptr [BP + -0x12]
  012e:043a  LES BX,[BP + 0x16]
  012e:043d  PUSH ES
  012e:043e  PUSH BX
  012e:043f  CALLF 0x0132:0002
  012e:0444  PUSH ES
  012e:0445  LES SI,[BP + 0xa]
  012e:0448  MOV word ptr ES:[SI],BX
  012e:044b  POP DX
  012e:044c  MOV word ptr ES:[SI + 0x2],DX
  012e:0450  MOV AX,word ptr [BP + -0x2]
  012e:0453  OR AX,word ptr [BP + -0x4]
  012e:0456  JZ 0x012e:045a
  012e:0458  OR DX,BX
  012e:045a  JNZ 0x012e:045f
  012e:045c  JMP 0x012e:0633
  012e:045f  LES BX,[BP + -0x4]
  012e:0462  PUSH word ptr ES:[BX + 0x8]
  012e:0466  PUSH word ptr ES:[BX + 0xa]
  012e:046a  PUSH word ptr ES:[BX + 0xc]
  012e:046e  PUSH word ptr ES:[BX + 0xe]
  012e:0472  LES BX,[BP + 0x6]
  012e:0475  PUSH word ptr ES:[BX]
  012e:0478  PUSH word ptr ES:[BX + 0x2]
  012e:047c  CALLF 0x0146:0002
  012e:0481  CMP AL,0xff
  012e:0483  JNZ 0x012e:041a
  012e:0485  LES BX,[BP + -0x4]
  012e:0488  PUSH ES
  012e:0489  PUSH BX
  012e:048a  LES BX,[BP + 0x16]
  012e:048d  PUSH ES
  012e:048e  PUSH BX
  012e:048f  LES BX,[BP + 0x6]
  012e:0492  PUSH word ptr ES:[BX]
  012e:0495  PUSH word ptr ES:[BX + 0x2]
  012e:0499  CALLF 0x012e:0315
  012e:049e  CMP AL,0xff
  012e:04a0  JNZ 0x012e:0483
  012e:04a2  LES AX,[BP + -0x4]
  012e:04a5  MOV DI,ES
  012e:04a7  CMP word ptr [BP + 0x14],DI
  012e:04aa  JNZ 0x012e:04af
  012e:04ac  CMP word ptr [BP + 0x12],AX
  012e:04af  JZ 0x012e:04c4
  012e:04b1  MOV BX,AX
  012e:04b3  MOV CL,byte ptr ES:[BX + 0x5]
  012e:04b7  CMP CL,0x7
  012e:04ba  JZ 0x012e:04c4
  012e:04bc  CMP CL,0x1
  012e:04bf  JZ 0x012e:04c4
  012e:04c1  JMP 0x012e:0638
  012e:04c4  LES BX,[BP + -0x4]
  012e:04c7  MOV AL,byte ptr ES:[BX + 0x5]
  012e:04cb  CMP AL,0x7
  012e:04cd  JZ 0x012e:04d6
  012e:04cf  CMP AL,0x1
  012e:04d1  JZ 0x012e:04d6
  012e:04d3  JMP 0x012e:0556
  012e:04d6  LES BX,[BP + -0x4]
  012e:04d9  PUSH ES
  012e:04da  PUSH BX
  012e:04db  MOV AX,0x0
  012e:04de  MOV DX,AX
  012e:04e0  PUSH DX
  012e:04e1  PUSH AX
  012e:04e2  MOV AL,0x1
  012e:04e4  PUSH AX
  012e:04e5  MOV AL,0xff
  012e:04e7  PUSH AX
  012e:04e8  CALLF 0x0130:0002
  012e:04ed  MOV word ptr [BP + -0x8],BX
  012e:04f0  MOV word ptr [BP + -0x6],ES
  012e:04f3  PUSH ES
  012e:04f4  PUSH BX
  012e:04f5  LES BX,[BP + 0x16]
  012e:04f8  PUSH ES
  012e:04f9  PUSH BX
  012e:04fa  CALLF 0x012c:0002
  012e:04ff  MOV word ptr [BP + -0xc],BX
  012e:0502  MOV word ptr [BP + -0xa],ES
  012e:0505  MOV AX,ES
  012e:0507  OR AX,BX
  012e:0509  JNZ 0x012e:050e
  012e:050b  JMP 0x012e:0633
  012e:050e  LES BX,[BP + -0x8]
  012e:0511  MOV AX,word ptr ES:[BX + 0xa]
  012e:0515  INC AX
  012e:0516  MOV word ptr [BP + -0x1a],AX
  012e:0519  MOV CX,word ptr ES:[BX + 0xc]
  012e:051d  INC CX
  012e:051e  MOV word ptr [BP + -0x18],CX
  012e:0521  LES BX,[BP + -0xc]
  012e:0524  MOV DX,word ptr ES:[BX + 0x3]
  012e:0528  MOV SI,0x2
  012e:052b  SUB DX,SI
  012e:052d  MOV word ptr [BP + -0x14],DX
  012e:0530  MOV BX,word ptr ES:[BX + 0x5]
  012e:0534  SUB BX,SI
  012e:0536  MOV word ptr [BP + -0x16],BX
  012e:0539  PUSH AX
  012e:053a  PUSH CX
  012e:053b  PUSH BX
  012e:053c  PUSH DX
  012e:053d  LES BX,[BP + 0x6]
  012e:0540  PUSH word ptr ES:[BX]
  012e:0543  PUSH word ptr ES:[BX + 0x2]
  012e:0547  CALLF 0x0146:0002
  012e:054c  OR AL,AL
  012e:054e  JZ 0x012e:0553
  012e:0550  JMP 0x012e:041a
  012e:0553  JMP 0x012e:0621
  012e:0556  LES BX,[BP + -0x4]
  012e:0559  PUSH ES
  012e:055a  PUSH BX
  012e:055b  MOV AX,0x0
  012e:055e  MOV DX,AX
  012e:0560  PUSH DX
  012e:0561  PUSH AX
  012e:0562  MOV AL,0x1
  012e:0564  PUSH AX
  012e:0565  MOV AL,0xff
  012e:0567  PUSH AX
  012e:0568  CALLF 0x0130:0002
  012e:056d  MOV word ptr [BP + -0x8],BX
  012e:0570  MOV word ptr [BP + -0x6],ES
  012e:0573  LES AX,[BP + -0x8]
  012e:0576  MOV DI,ES
  012e:0578  OR DI,AX
  012e:057a  JNZ 0x012e:057f
  012e:057c  JMP 0x012e:041a
  012e:057f  PUSH ES
  012e:0580  PUSH AX
  012e:0581  LES BX,[BP + 0x16]
  012e:0584  PUSH ES
  012e:0585  PUSH BX
  012e:0586  CALLF 0x012c:0002
  012e:058b  MOV word ptr [BP + -0x10],BX
  012e:058e  MOV word ptr [BP + -0xe],ES
  012e:0591  MOV BL,byte ptr ES:[BX]
  012e:0594  MOV BH,0x0
  012e:0596  SHL BX,0x1
  012e:0598  JMP word ptr CS:[BX + 0x59d]
  012e:05a5  LES BX,[BP + -0x8]
  012e:05a8  PUSH ES
  012e:05a9  PUSH BX
  012e:05aa  LES BX,[BP + 0x16]
  012e:05ad  PUSH ES
  012e:05ae  PUSH BX
  012e:05af  LES BX,[BP + 0x6]
  012e:05b2  PUSH word ptr ES:[BX]
  012e:05b5  PUSH word ptr ES:[BX + 0x2]
  012e:05b9  CALLF 0x012e:019c
  012e:05be  JMP 0x012e:0609
  012e:05c0  LES BX,[BP + -0x8]
  012e:05c3  PUSH ES
  012e:05c4  PUSH BX
  012e:05c5  LES BX,[BP + 0x16]
  012e:05c8  PUSH ES
  012e:05c9  PUSH BX
  012e:05ca  LES BX,[BP + 0x6]
  012e:05cd  PUSH word ptr ES:[BX]
  012e:05d0  PUSH word ptr ES:[BX + 0x2]
  012e:05d4  CALL 0x012e:0002
  012e:05d7  JMP 0x012e:0609
  012e:05d9  LES BX,[BP + -0x8]
  012e:05dc  PUSH ES
  012e:05dd  PUSH BX
  012e:05de  LES BX,[BP + 0x16]
  012e:05e1  PUSH ES
  012e:05e2  PUSH BX
  012e:05e3  LES BX,[BP + 0x6]
  012e:05e6  PUSH word ptr ES:[BX]
  012e:05e9  PUSH word ptr ES:[BX + 0x2]
  012e:05ed  CALL 0x012e:0151
  012e:05f0  JMP 0x012e:0609
  012e:05f2  LES BX,[BP + -0x8]
  012e:05f5  PUSH ES
  012e:05f6  PUSH BX
  012e:05f7  LES BX,[BP + 0x16]
  012e:05fa  PUSH ES
  012e:05fb  PUSH BX
  012e:05fc  LES BX,[BP + 0x6]
  012e:05ff  PUSH word ptr ES:[BX]
  012e:0602  PUSH word ptr ES:[BX + 0x2]
  012e:0606  CALL 0x012e:0246
  012e:0609  MOV byte ptr [BP + -0x1b],AL
  012e:060c  LES AX,[BP + 0xe]
  012e:060f  MOV SI,ES
  012e:0611  CMP SI,word ptr [BP + -0x6]
  012e:0614  JNZ 0x012e:0619
  012e:0616  CMP AX,word ptr [BP + -0x8]
  012e:0619  JZ 0x012e:0626
  012e:061b  CMP byte ptr [BP + -0x1b],0xff
  012e:061f  JNZ 0x012e:0626
  012e:0621  LES BX,[BP + -0x4]
  012e:0624  JMP 0x012e:0638
  012e:0626  LES BX,[BP + -0x4]
  012e:0629  PUSH ES
  012e:062a  PUSH BX
  012e:062b  LES BX,[BP + -0x8]
  012e:062e  PUSH ES
  012e:062f  PUSH BX
  012e:0630  JMP 0x012e:0562
  012e:0633  MOV BX,0x0
  012e:0636  MOV BX,ES
  012e:0638  MOV SP,BP
  012e:063a  POP BP
  012e:063b  RET 0x16

DEFI06_01_MAY_84_063e:
  012e:063e  PUSH DS
  012e:063f  MOV DS,word ptr CS:[0x0]
  012e:0644  PUSH BP
  012e:0645  MOV BP,SP
  012e:0647  PUSH CX
  012e:0648  PUSH CX
  012e:0649  LES BX,[BP + 0x18]
  012e:064c  PUSH ES
  012e:064d  PUSH BX
  012e:064e  LES BX,[BP + 0x14]
  012e:0651  PUSH ES
  012e:0652  PUSH BX
  012e:0653  LES BX,[BP + 0x10]
  012e:0656  PUSH ES
  012e:0657  PUSH BX
  012e:0658  LES BX,[BP + 0xc]
  012e:065b  PUSH ES
  012e:065c  PUSH BX
  012e:065d  LES BX,[BP + 0x8]
  012e:0660  PUSH ES
  012e:0661  PUSH BX
  012e:0662  MOV AL,0x3
  012e:0664  PUSH AX
  012e:0665  CALL 0x012e:0409
  012e:0668  MOV word ptr [BP + -0x4],BX
  012e:066b  MOV word ptr [BP + -0x2],ES
  012e:066e  MOV AX,ES
  012e:0670  OR AX,BX
  012e:0672  JNZ 0x012e:06c4
  012e:0674  LES BX,[BP + 0x18]
  012e:0677  PUSH ES
  012e:0678  PUSH BX
  012e:0679  LES BX,[BP + 0x14]
  012e:067c  PUSH ES
  012e:067d  PUSH BX
  012e:067e  LES BX,[BP + 0x10]
  012e:0681  PUSH ES
  012e:0682  PUSH BX
  012e:0683  LES BX,[BP + 0xc]
  012e:0686  PUSH ES
  012e:0687  PUSH BX
  012e:0688  LES BX,[BP + 0x8]
  012e:068b  PUSH ES
  012e:068c  PUSH BX
  012e:068d  MOV AL,0x4
  012e:068f  PUSH AX
  012e:0690  CALL 0x012e:0409
  012e:0693  MOV word ptr [BP + -0x4],BX
  012e:0696  MOV word ptr [BP + -0x2],ES
  012e:0699  MOV AX,ES
  012e:069b  OR AX,BX
  012e:069d  JNZ 0x012e:06c4
  012e:069f  LES BX,[BP + 0x18]
  012e:06a2  PUSH ES
  012e:06a3  PUSH BX
  012e:06a4  LES BX,[BP + 0x14]
  012e:06a7  PUSH ES
  012e:06a8  PUSH BX
  012e:06a9  LES BX,[BP + 0x10]
  012e:06ac  PUSH ES
  012e:06ad  PUSH BX
  012e:06ae  LES BX,[BP + 0xc]
  012e:06b1  PUSH ES
  012e:06b2  PUSH BX
  012e:06b3  LES BX,[BP + 0x8]
  012e:06b6  PUSH ES
  012e:06b7  PUSH BX
  012e:06b8  MOV AL,0xff
  012e:06ba  PUSH AX
  012e:06bb  CALL 0x012e:0409
  012e:06be  MOV word ptr [BP + -0x4],BX
  012e:06c1  MOV word ptr [BP + -0x2],ES
  012e:06c4  MOV SP,BP
  012e:06c6  POP BP
  012e:06c7  POP DS
  012e:06c8  RETF 0x14
