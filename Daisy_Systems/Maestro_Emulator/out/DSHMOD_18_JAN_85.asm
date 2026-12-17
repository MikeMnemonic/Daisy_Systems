
DSHMOD_18_JAN_85_0002:
  00bd:0002  PUSH DS
  00bd:0003  MOV DS,word ptr CS:[0x0]
  00bd:0008  PUSH BP
  00bd:0009  MOV BP,SP
  00bd:000b  MOV AX,0x2
  00bd:000e  POP BP
  00bd:000f  POP DS
  00bd:0010  RETF 0xc

DSHMOD_18_JAN_85_0013:
  00bd:0013  PUSH DS
  00bd:0014  MOV DS,word ptr CS:[0x0]
  00bd:0019  PUSH BP
  00bd:001a  MOV BP,SP
  00bd:001c  MOV AX,0x2
  00bd:001f  POP BP
  00bd:0020  POP DS
  00bd:0021  RETF 0xc

FUN_00bd_0024:
  00bd:0024  PUSH BP
  00bd:0025  MOV BP,SP
  00bd:0027  SUB SP,0x6
  00bd:002a  LES BX,[BP + 0x6]
  00bd:002d  CMP word ptr ES:[BX + 0x1],0x0
  00bd:0032  JZ 0x00bd:007d
  00bd:0034  MOV AL,byte ptr ES:[BX + 0x5]
  00bd:0038  OR AL,AL
  00bd:003a  JZ 0x00bd:0032
  00bd:003c  CMP AL,0x7
  00bd:003e  JA 0x00bd:004a
  00bd:0040  CMP byte ptr [BP + 0x4],0x0
  00bd:0044  JZ 0x00bd:0084
  00bd:0046  CMP byte ptr [BP + 0x4],0x3
  00bd:004a  JBE 0x00bd:004f
  00bd:004c  JMP 0x00bd:00f0
  00bd:004f  CMP byte ptr [BP + 0x4],0x1
  00bd:0053  JNZ 0x00bd:0086
  00bd:0055  LES BX,[BP + 0x6]
  00bd:0058  CMP byte ptr ES:[BX + 0x5],0x6
  00bd:005d  JNZ 0x00bd:0084
  00bd:005f  MOV AX,word ptr [BP + 0x6]
  00bd:0062  LES BX,[BP + 0x6]
  00bd:0065  ADD AX,word ptr ES:[BX + 0x1]
  00bd:0069  MOV CX,word ptr [BP + 0x8]
  00bd:006c  MOV word ptr [BP + -0x4],AX
  00bd:006f  MOV word ptr [BP + -0x2],CX
  00bd:0072  MOV BX,AX
  00bd:0074  MOV CX,ES
  00bd:0076  MOV DL,byte ptr ES:[BX + 0x4]
  00bd:007a  CMP DL,0x3
  00bd:007d  JZ 0x00bd:00f0
  00bd:007f  CMP DL,0x4
  00bd:0082  JZ 0x00bd:00f0
  00bd:0084  JMP 0x00bd:00ec
  00bd:0086  MOV AL,byte ptr [BP + 0x4]
  00bd:0089  CMP AL,0x2
  00bd:008b  JNZ 0x00bd:00a5
  00bd:008d  DEC AL
  00bd:008f  MOV AH,0x0
  00bd:0091  SHL AX,0x1
  00bd:0093  LES BX,[0x4]
  00bd:0097  MOV SI,AX
  00bd:0099  MOV AX,word ptr ES:[BX + SI]
  00bd:009c  LES BX,[BP + 0x6]
  00bd:009f  MOV CL,byte ptr ES:[BX + 0x5]
  00bd:00a3  JMP 0x00bd:00c3
  00bd:00a5  LES BX,[BP + 0x6]
  00bd:00a8  MOV CL,byte ptr ES:[BX + 0x5]
  00bd:00ac  CMP CL,0x6
  00bd:00af  JZ 0x00bd:00c7
  00bd:00b1  MOV AL,byte ptr [BP + 0x4]
  00bd:00b4  DEC AL
  00bd:00b6  MOV AH,0x0
  00bd:00b8  SHL AX,0x1
  00bd:00ba  LES BX,[0x4]
  00bd:00be  MOV SI,AX
  00bd:00c0  MOV AX,word ptr ES:[BX + SI]
  00bd:00c3  SHR AX,CL
  00bd:00c5  JMP 0x00bd:00f2
  00bd:00c7  MOV AX,word ptr [BP + 0x6]
  00bd:00ca  LES BX,[BP + 0x6]
  00bd:00cd  ADD AX,word ptr ES:[BX + 0x1]
  00bd:00d1  MOV CX,word ptr [BP + 0x8]
  00bd:00d4  MOV word ptr [BP + -0x4],AX
  00bd:00d7  MOV word ptr [BP + -0x2],CX
  00bd:00da  MOV BX,AX
  00bd:00dc  MOV CX,ES
  00bd:00de  MOV DL,byte ptr ES:[BX + 0x4]
  00bd:00e2  CMP DL,0x3
  00bd:00e5  JZ 0x00bd:00ec
  00bd:00e7  CMP DL,0x4
  00bd:00ea  JNZ 0x00bd:00f0
  00bd:00ec  MOV AL,0xff
  00bd:00ee  JMP 0x00bd:00f2
  00bd:00f0  MOV AL,0x0
  00bd:00f2  MOV SP,BP
  00bd:00f4  POP BP
  00bd:00f5  RET 0x6

FUN_00bd_00f8:
  00bd:00f8  PUSH BP
  00bd:00f9  MOV BP,SP
  00bd:00fb  PUSH CX
  00bd:00fc  MOV word ptr [BP + -0x2],0x0
  00bd:0101  MOV AX,word ptr [BP + -0x2]
  00bd:0104  CMP word ptr [BP + 0x4],AX
  00bd:0107  JBE 0x00bd:0157
  00bd:0109  MOV CX,0x8
  00bd:010c  MUL CX
  00bd:010e  LES BX,[BP + 0xa]
  00bd:0111  MOV DX,word ptr ES:[BX + 0x8]
  00bd:0115  MOV SI,AX
  00bd:0117  LES BX,[BP + 0x6]
  00bd:011a  CMP word ptr ES:[BX + SI + 0x4],DX
  00bd:011e  JBE 0x00bd:0152
  00bd:0120  LES DI,[BP + 0xa]
  00bd:0123  ADD DX,word ptr ES:[DI + 0xe]
  00bd:0127  LES BX,[BP + 0x6]
  00bd:012a  CMP DX,word ptr ES:[BX + SI]
  00bd:012d  JC 0x00bd:0152
  00bd:012f  PUSH ES
  00bd:0130  LES DI,[BP + 0xa]
  00bd:0133  MOV DX,word ptr ES:[DI + 0xa]
  00bd:0137  POP ES
  00bd:0138  CMP word ptr ES:[BX + SI + 0x6],DX
  00bd:013c  JBE 0x00bd:0152
  00bd:013e  LES DI,[BP + 0xa]
  00bd:0141  ADD DX,word ptr ES:[DI + 0xc]
  00bd:0145  LES BX,[BP + 0x6]
  00bd:0148  CMP DX,word ptr ES:[BX + SI + 0x2]
  00bd:014c  JC 0x00bd:0152
  00bd:014e  MOV AL,0xff
  00bd:0150  JMP 0x00bd:0159
  00bd:0152  INC word ptr [BP + -0x2]
  00bd:0155  JMP 0x00bd:0101
  00bd:0157  MOV AL,0x0
  00bd:0159  MOV SP,BP
  00bd:015b  POP BP
  00bd:015c  RET 0xa

FUN_00bd_015f:
  00bd:015f  PUSH BP
  00bd:0160  MOV BP,SP
  00bd:0162  SUB SP,0xc
  00bd:0165  LES BX,[BP + 0xe]
  00bd:0168  PUSH ES
  00bd:0169  PUSH BX
  00bd:016a  LES BX,[BP + 0xa]
  00bd:016d  PUSH ES
  00bd:016e  PUSH BX
  00bd:016f  LEA AX,[BP + -0x4]
  00bd:0172  PUSH SS
  00bd:0173  PUSH AX
  00bd:0174  LEA AX,[BP + -0x8]
  00bd:0177  PUSH SS
  00bd:0178  PUSH AX
  00bd:0179  CALLF 0x00c1:0002
  00bd:017e  OR AL,AL
  00bd:0180  JZ 0x00bd:01c2
  00bd:0182  INC word ptr [BP + -0x8]
  00bd:0185  INC word ptr [BP + -0x6]
  00bd:0188  MOV word ptr [BP + -0xa],0x0
  00bd:018d  MOV AX,word ptr [BP + -0xa]
  00bd:0190  CMP word ptr [BP + 0x4],AX
  00bd:0193  JBE 0x00bd:01cb
  00bd:0195  MOV CX,0x8
  00bd:0198  MUL CX
  00bd:019a  LES BX,[BP + 0x6]
  00bd:019d  MOV SI,AX
  00bd:019f  MOV DX,word ptr ES:[BX + SI + 0x4]
  00bd:01a3  CMP DX,word ptr [BP + -0x4]
  00bd:01a6  JBE 0x00bd:01c6
  00bd:01a8  MOV DX,word ptr ES:[BX + SI]
  00bd:01ab  CMP DX,word ptr [BP + -0x8]
  00bd:01ae  JA 0x00bd:01c6
  00bd:01b0  MOV DX,word ptr ES:[BX + SI + 0x6]
  00bd:01b4  CMP DX,word ptr [BP + -0x2]
  00bd:01b7  JBE 0x00bd:01c6
  00bd:01b9  MOV AX,word ptr ES:[BX + SI + 0x2]
  00bd:01bd  CMP AX,word ptr [BP + -0x6]
  00bd:01c0  JA 0x00bd:01c6
  00bd:01c2  MOV AL,0xff
  00bd:01c4  JMP 0x00bd:01cd
  00bd:01c6  INC word ptr [BP + -0xa]
  00bd:01c9  JMP 0x00bd:018d
  00bd:01cb  MOV AL,0x0
  00bd:01cd  MOV SP,BP
  00bd:01cf  POP BP
  00bd:01d0  RET 0xe

FUN_00bd_01d3:
  00bd:01d3  PUSH BP
  00bd:01d4  MOV BP,SP
  00bd:01d6  SUB SP,0x14
  00bd:01d9  LES BX,[BP + 0x20]
  00bd:01dc  MOV CX,word ptr ES:[BX + 0x7b]
  00bd:01e0  MOV word ptr [BP + -0x12],CX
  00bd:01e3  LES AX,ES:[BX + 0x7d]
  00bd:01e7  MOV word ptr [BP + -0x4],AX
  00bd:01ea  MOV word ptr [BP + -0x2],ES
  00bd:01ed  LES BX,[BP + 0x20]
  00bd:01f0  LES AX,ES:[BX + 0x81]
  00bd:01f5  MOV word ptr [BP + -0x8],AX
  00bd:01f8  MOV word ptr [BP + -0x6],ES
  00bd:01fb  MOV DI,AX
  00bd:01fd  MOV AX,0xffff
  00bd:0200  CLD
  00bd:0201  STOSW.REP ES:DI
  00bd:0203  MOV AX,0x0
  00bd:0206  MOV word ptr [BP + -0x10],AX
  00bd:0209  MOV word ptr [BP + -0xa],AX
  00bd:020c  MOV AX,word ptr [BP + -0xa]
  00bd:020f  CMP word ptr [BP + 0x16],AX
  00bd:0212  JA 0x00bd:0217
  00bd:0214  JMP 0x00bd:034b
  00bd:0217  MOV CX,word ptr [BP + -0x10]
  00bd:021a  CMP CX,word ptr [BP + -0x12]
  00bd:021d  JC 0x00bd:0222
  00bd:021f  JMP 0x00bd:034b
  00bd:0222  MOV byte ptr [BP + -0x13],0xff
  00bd:0226  LES BX,[BP + 0x10]
  00bd:0229  MOV DI,ES
  00bd:022b  OR DI,BX
  00bd:022d  JZ 0x00bd:023d
  00bd:022f  MOV SI,AX
  00bd:0231  MOV AL,byte ptr ES:[BX + SI]
  00bd:0234  CMP AL,byte ptr [BP + 0xe]
  00bd:0237  JZ 0x00bd:023d
  00bd:0239  MOV byte ptr [BP + -0x13],0x0
  00bd:023d  MOV AL,byte ptr [BP + -0x13]
  00bd:0240  RCR AL,0x1
  00bd:0242  JC 0x00bd:0247
  00bd:0244  JMP 0x00bd:0324
  00bd:0247  MOV SI,word ptr [BP + -0xa]
  00bd:024a  SHL SI,0x1
  00bd:024c  SHL SI,0x1
  00bd:024e  LES BX,[BP + 0x1c]
  00bd:0251  LES AX,ES:[BX + SI]
  00bd:0254  MOV word ptr [BP + -0xe],AX
  00bd:0257  MOV word ptr [BP + -0xc],ES
  00bd:025a  MOV DI,ES
  00bd:025c  OR DI,AX
  00bd:025e  JNZ 0x00bd:0263
  00bd:0260  JMP 0x00bd:0324
  00bd:0263  LES BX,[BP + 0x20]
  00bd:0266  PUSH ES
  00bd:0267  PUSH BX
  00bd:0268  PUSH word ptr [BP + 0xe]
  00bd:026b  LEA AX,[BP + -0xe]
  00bd:026e  PUSH SS
  00bd:026f  PUSH AX
  00bd:0270  MOV AX,0x1
  00bd:0273  PUSH AX
  00bd:0274  CALLF 0x00bd:0002
  00bd:0279  CMP AX,-0x1
  00bd:027c  JG 0x00bd:0281
  00bd:027e  JMP 0x00bd:034b
  00bd:0281  LES BX,[BP + -0xe]
  00bd:0284  CMP byte ptr ES:[BX],0x4
  00bd:0288  JNZ 0x00bd:02ab
  00bd:028a  PUSH ES
  00bd:028b  PUSH BX
  00bd:028c  PUSH word ptr [BP + 0x14]
  00bd:028f  CALL 0x00bd:0024
  00bd:0292  MOV byte ptr [BP + -0x14],AL
  00bd:0295  RCR AL,0x1
  00bd:0297  JNC 0x00bd:02e6
  00bd:0299  LES BX,[BP + -0xe]
  00bd:029c  PUSH ES
  00bd:029d  PUSH BX
  00bd:029e  LES BX,[BP + 0xa]
  00bd:02a1  PUSH ES
  00bd:02a2  PUSH BX
  00bd:02a3  PUSH word ptr [BP + 0x8]
  00bd:02a6  CALL 0x00bd:00f8
  00bd:02a9  JMP 0x00bd:02c9
  00bd:02ab  LES BX,[BP + -0xe]
  00bd:02ae  CMP byte ptr ES:[BX],0x1
  00bd:02b2  JNZ 0x00bd:02ce
  00bd:02b4  LES BX,[BP + 0x20]
  00bd:02b7  PUSH ES
  00bd:02b8  PUSH BX
  00bd:02b9  LES BX,[BP + -0xe]
  00bd:02bc  PUSH ES
  00bd:02bd  PUSH BX
  00bd:02be  LES BX,[BP + 0xa]
  00bd:02c1  PUSH ES
  00bd:02c2  PUSH BX
  00bd:02c3  PUSH word ptr [BP + 0x8]
  00bd:02c6  CALL 0x00bd:015f
  00bd:02c9  MOV byte ptr [BP + -0x14],AL
  00bd:02cc  JMP 0x00bd:02e6
  00bd:02ce  LES BX,[BP + -0xe]
  00bd:02d1  MOV AL,byte ptr ES:[BX]
  00bd:02d4  CMP AL,0x5
  00bd:02d6  JZ 0x00bd:02dc
  00bd:02d8  CMP AL,0x6
  00bd:02da  JNZ 0x00bd:02e2
  00bd:02dc  MOV byte ptr [BP + -0x14],0xff
  00bd:02e0  JMP 0x00bd:02e6
  00bd:02e2  MOV byte ptr [BP + -0x14],0x0
  00bd:02e6  MOV AL,byte ptr [BP + -0x14]
  00bd:02e9  RCR AL,0x1
  00bd:02eb  JNC 0x00bd:032a
  00bd:02ed  MOV SI,word ptr [BP + -0x10]
  00bd:02f0  SHL SI,0x1
  00bd:02f2  SHL SI,0x1
  00bd:02f4  LES AX,[BP + -0xe]
  00bd:02f7  PUSH ES
  00bd:02f8  LES BX,[BP + -0x4]
  00bd:02fb  MOV word ptr ES:[BX + SI],AX
  00bd:02fe  POP DX
  00bd:02ff  MOV word ptr ES:[BX + SI + 0x2],DX
  00bd:0303  LES AX,[BP + 0x18]
  00bd:0306  MOV DI,ES
  00bd:0308  OR DI,AX
  00bd:030a  JZ 0x00bd:0321
  00bd:030c  MOV SI,word ptr [BP + -0xa]
  00bd:030f  SHL SI,0x1
  00bd:0311  MOV DI,word ptr [BP + -0x10]
  00bd:0314  SHL DI,0x1
  00bd:0316  MOV BX,AX
  00bd:0318  MOV AX,word ptr ES:[BX + SI]
  00bd:031b  LES BX,[BP + -0x8]
  00bd:031e  MOV word ptr ES:[BX + DI],AX
  00bd:0321  INC word ptr [BP + -0x10]
  00bd:0324  INC word ptr [BP + -0xa]
  00bd:0327  JMP 0x00bd:020c
  00bd:032a  LES BX,[BP + 0x20]
  00bd:032d  PUSH ES
  00bd:032e  PUSH BX
  00bd:032f  PUSH word ptr [BP + 0xe]
  00bd:0332  LEA AX,[BP + -0xe]
  00bd:0335  PUSH SS
  00bd:0336  PUSH AX
  00bd:0337  MOV AX,0x1
  00bd:033a  PUSH AX
  00bd:033b  CALLF 0x00bd:0013
  00bd:0340  CMP AX,-0x1
  00bd:0343  JG 0x00bd:0324
  00bd:0345  MOV AX,word ptr [BP + -0xa]
  00bd:0348  INC AX
  00bd:0349  JMP 0x00bd:034e
  00bd:034b  MOV AX,word ptr [BP + -0xa]
  00bd:034e  LES BX,[BP + 0x4]
  00bd:0351  MOV word ptr ES:[BX],AX
  00bd:0354  MOV AX,word ptr [BP + -0x10]
  00bd:0357  MOV SP,BP
  00bd:0359  POP BP
  00bd:035a  RET 0x20

FUN_00bd_035d:
  00bd:035d  PUSH BP
  00bd:035e  MOV BP,SP
  00bd:0360  SUB SP,0x14
  00bd:0363  MOV word ptr [BP + -0x6],0x0
  00bd:0368  LES BX,[BP + 0x1e]
  00bd:036b  PUSH ES
  00bd:036c  PUSH BX
  00bd:036d  LES BX,[BP + 0x1a]
  00bd:0370  PUSH ES
  00bd:0371  PUSH BX
  00bd:0372  LES BX,[BP + 0x16]
  00bd:0375  PUSH ES
  00bd:0376  PUSH BX
  00bd:0377  PUSH word ptr [BP + 0x14]
  00bd:037a  PUSH word ptr [BP + 0x12]
  00bd:037d  LES BX,[BP + 0xe]
  00bd:0380  PUSH ES
  00bd:0381  PUSH BX
  00bd:0382  PUSH word ptr [BP + 0xc]
  00bd:0385  LES BX,[BP + 0x8]
  00bd:0388  PUSH ES
  00bd:0389  PUSH BX
  00bd:038a  PUSH word ptr [BP + 0x6]
  00bd:038d  LEA AX,[BP + -0x2]
  00bd:0390  PUSH SS
  00bd:0391  PUSH AX
  00bd:0392  CALL 0x00bd:01d3
  00bd:0395  MOV word ptr [BP + -0x4],AX
  00bd:0398  MOV AX,0x0
  00bd:039b  MOV DX,AX
  00bd:039d  MOV word ptr [BP + -0xa],AX
  00bd:03a0  MOV word ptr [BP + -0x8],DX
  00bd:03a3  MOV AX,word ptr [BP + 0x18]
  00bd:03a6  OR AX,word ptr [BP + 0x16]
  00bd:03a9  JZ 0x00bd:03bb
  00bd:03ab  LES BX,[BP + 0x1e]
  00bd:03ae  LES AX,ES:[BX + 0x81]
  00bd:03b3  MOV word ptr [BP + -0xe],AX
  00bd:03b6  MOV word ptr [BP + -0xc],ES
  00bd:03b9  JMP 0x00bd:03c6
  00bd:03bb  MOV AX,0x0
  00bd:03be  MOV DX,AX
  00bd:03c0  MOV word ptr [BP + -0xe],AX
  00bd:03c3  MOV word ptr [BP + -0xc],DX
  00bd:03c6  MOV AX,word ptr [BP + -0x4]
  00bd:03c9  OR AX,AX
  00bd:03cb  JNZ 0x00bd:03d0
  00bd:03cd  JMP 0x00bd:04d6
  00bd:03d0  CMP byte ptr [BP + 0x4],0x0
  00bd:03d4  JNZ 0x00bd:03fe
  00bd:03d6  LES BX,[BP + 0x1e]
  00bd:03d9  LES BX,ES:[BX + 0x7d]
  00bd:03dd  PUSH ES
  00bd:03de  PUSH BX
  00bd:03df  LES BX,[BP + -0xe]
  00bd:03e2  PUSH ES
  00bd:03e3  PUSH BX
  00bd:03e4  PUSH AX
  00bd:03e5  LES BX,[BP + 0x8]
  00bd:03e8  PUSH ES
  00bd:03e9  PUSH BX
  00bd:03ea  PUSH word ptr [BP + 0x6]
  00bd:03ed  LES BX,[BP + 0x1e]
  00bd:03f0  LES BX,ES:[BX + 0x85]
  00bd:03f5  PUSH ES
  00bd:03f6  PUSH BX
  00bd:03f7  CALLF 0x00bf:0afa
  00bd:03fc  JMP 0x00bd:0426
  00bd:03fe  LES BX,[BP + 0x1e]
  00bd:0401  LES BX,ES:[BX + 0x7d]
  00bd:0405  PUSH ES
  00bd:0406  PUSH BX
  00bd:0407  LES BX,[BP + -0xe]
  00bd:040a  PUSH ES
  00bd:040b  PUSH BX
  00bd:040c  PUSH word ptr [BP + -0x4]
  00bd:040f  LES BX,[BP + 0x8]
  00bd:0412  PUSH ES
  00bd:0413  PUSH BX
  00bd:0414  PUSH word ptr [BP + 0x6]
  00bd:0417  LES BX,[BP + 0x1e]
  00bd:041a  LES BX,ES:[BX + 0x85]
  00bd:041f  PUSH ES
  00bd:0420  PUSH BX
  00bd:0421  CALLF 0x00bf:094c
  00bd:0426  MOV word ptr [BP + -0x14],AX
  00bd:0429  CMP word ptr [BP + -0x14],0x2
  00bd:042d  JL 0x00bd:044a
  00bd:042f  LES AX,[BP + 0x1e]
  00bd:0432  PUSH ES
  00bd:0433  PUSH AX
  00bd:0434  PUSH word ptr [BP + 0xc]
  00bd:0437  MOV BX,AX
  00bd:0439  LES DI,ES:[BX + 0x7d]
  00bd:043d  PUSH ES
  00bd:043e  PUSH DI
  00bd:043f  PUSH word ptr [BP + -0x2]
  00bd:0442  CALLF 0x00bd:0013
  00bd:0447  MOV word ptr [BP + -0x14],AX
  00bd:044a  MOV AX,word ptr [BP + -0x14]
  00bd:044d  CMP AX,-0x1
  00bd:0450  JG 0x00bd:0455
  00bd:0452  JMP 0x00bd:04d9
  00bd:0455  MOV AX,word ptr [BP + -0x2]
  00bd:0458  ADD AX,word ptr [BP + -0x6]
  00bd:045b  MOV word ptr [BP + -0x6],AX
  00bd:045e  LES BX,[BP + 0x16]
  00bd:0461  MOV DI,ES
  00bd:0463  OR DI,BX
  00bd:0465  JZ 0x00bd:0473
  00bd:0467  SHL AX,0x1
  00bd:0469  MOV SI,AX
  00bd:046b  LEA AX,[BX + SI]
  00bd:046d  MOV word ptr [BP + -0xa],AX
  00bd:0470  MOV word ptr [BP + -0x8],ES
  00bd:0473  LES AX,[BP + 0xe]
  00bd:0476  MOV DI,ES
  00bd:0478  OR DI,AX
  00bd:047a  JZ 0x00bd:048b
  00bd:047c  MOV SI,word ptr [BP + -0x6]
  00bd:047f  MOV BX,AX
  00bd:0481  LEA AX,[BX + SI]
  00bd:0483  MOV word ptr [BP + -0x12],AX
  00bd:0486  MOV word ptr [BP + -0x10],ES
  00bd:0489  JMP 0x00bd:0496
  00bd:048b  MOV AX,0x0
  00bd:048e  MOV DX,AX
  00bd:0490  MOV word ptr [BP + -0x12],AX
  00bd:0493  MOV word ptr [BP + -0x10],DX
  00bd:0496  LES BX,[BP + 0x1e]
  00bd:0499  PUSH ES
  00bd:049a  PUSH BX
  00bd:049b  MOV SI,word ptr [BP + -0x6]
  00bd:049e  SHL SI,0x1
  00bd:04a0  SHL SI,0x1
  00bd:04a2  LES BX,[BP + 0x1a]
  00bd:04a5  LEA AX,[BX + SI]
  00bd:04a7  PUSH ES
  00bd:04a8  PUSH AX
  00bd:04a9  LES BX,[BP + -0xa]
  00bd:04ac  PUSH ES
  00bd:04ad  PUSH BX
  00bd:04ae  MOV AX,word ptr [BP + 0x14]
  00bd:04b1  SUB AX,word ptr [BP + -0x6]
  00bd:04b4  PUSH AX
  00bd:04b5  PUSH word ptr [BP + 0x12]
  00bd:04b8  LES BX,[BP + -0x12]
  00bd:04bb  PUSH ES
  00bd:04bc  PUSH BX
  00bd:04bd  PUSH word ptr [BP + 0xc]
  00bd:04c0  LES BX,[BP + 0x8]
  00bd:04c3  PUSH ES
  00bd:04c4  PUSH BX
  00bd:04c5  PUSH word ptr [BP + 0x6]
  00bd:04c8  LEA AX,[BP + -0x2]
  00bd:04cb  PUSH SS
  00bd:04cc  PUSH AX
  00bd:04cd  CALL 0x00bd:01d3
  00bd:04d0  MOV word ptr [BP + -0x4],AX
  00bd:04d3  JMP 0x00bd:03c6
  00bd:04d6  MOV AX,0x2
  00bd:04d9  MOV SP,BP
  00bd:04db  POP BP
  00bd:04dc  RET 0x1e

DSHMOD_18_JAN_85_04df:
  00bd:04df  PUSH DS
  00bd:04e0  MOV DS,word ptr CS:[0x0]
  00bd:04e5  PUSH BP
  00bd:04e6  MOV BP,SP
  00bd:04e8  SUB SP,0x16
  00bd:04eb  LEA AX,[BP + -0x4]
  00bd:04ee  PUSH SS
  00bd:04ef  PUSH AX
  00bd:04f0  MOV AX,word ptr [BP + 0x10]
  00bd:04f3  SHL AX,0x1
  00bd:04f5  MOV DX,0x0
  00bd:04f8  PUSH DX
  00bd:04f9  PUSH AX
  00bd:04fa  MOV AX,0x0
  00bd:04fd  PUSH AX
  00bd:04fe  CALLF 0x01fa:0087
  00bd:0503  CMP AX,-0x1
  00bd:0506  JG 0x00bd:050e
  00bd:0508  MOV AX,0xfef7
  00bd:050b  JMP 0x00bd:0629
  00bd:050e  LES BX,[BP + 0x12]
  00bd:0511  PUSH ES
  00bd:0512  PUSH BX
  00bd:0513  PUSH word ptr [BP + 0x10]
  00bd:0516  LES BX,[BP + 0xc]
  00bd:0519  PUSH ES
  00bd:051a  PUSH BX
  00bd:051b  LES BX,[BP + -0x4]
  00bd:051e  PUSH ES
  00bd:051f  PUSH BX
  00bd:0520  PUSH word ptr [BP + 0x8]
  00bd:0523  CALLF 0x00c3:07ee
  00bd:0528  MOV word ptr [BP + -0x14],AX
  00bd:052b  CMP AX,0x2
  00bd:052e  JL 0x00bd:058e
  00bd:0530  LES BX,[BP + 0x12]
  00bd:0533  MOV AL,byte ptr ES:[BX + 0x32]
  00bd:0537  CMP AL,0xff
  00bd:0539  JNZ 0x00bd:0590
  00bd:053b  LES CX,ES:[BX + 0x85]
  00bd:0540  MOV word ptr [BP + -0x8],CX
  00bd:0543  MOV word ptr [BP + -0x6],ES
  00bd:0546  MOV BX,CX
  00bd:0548  MOV byte ptr ES:[BX + 0x3],AL
  00bd:054c  MOV CX,word ptr [BP + 0xa]
  00bd:054f  MOV word ptr ES:[BX + 0x8],CX
  00bd:0553  MOV AL,byte ptr [BP + 0x8]
  00bd:0556  MOV byte ptr ES:[BX + 0x24],AL
  00bd:055a  LES AX,[BP + 0x12]
  00bd:055d  PUSH ES
  00bd:055e  PUSH AX
  00bd:055f  LES BX,[BP + 0xc]
  00bd:0562  PUSH ES
  00bd:0563  PUSH BX
  00bd:0564  LES BX,[BP + -0x4]
  00bd:0567  PUSH ES
  00bd:0568  PUSH BX
  00bd:0569  PUSH word ptr [BP + 0x10]
  00bd:056c  MOV CL,0x0
  00bd:056e  PUSH CX
  00bd:056f  MOV DX,0x0
  00bd:0572  MOV DI,DX
  00bd:0574  PUSH DI
  00bd:0575  PUSH DX
  00bd:0576  MOV BL,0x80
  00bd:0578  PUSH BX
  00bd:0579  MOV BX,AX
  00bd:057b  MOV ES,word ptr [BP + -0x18]
  00bd:057e  LEA AX,[BX + 0x22]
  00bd:0581  PUSH ES
  00bd:0582  PUSH AX
  00bd:0583  MOV AX,0x1
  00bd:0586  PUSH AX
  00bd:0587  PUSH CX
  00bd:0588  CALL 0x00bd:035d
  00bd:058b  MOV word ptr [BP + -0x14],AX
  00bd:058e  JMP 0x00bd:05ef
  00bd:0590  MOV AL,0x0
  00bd:0592  LEA DI,[BP + -0x10]
  00bd:0595  MOV CX,0x8
  00bd:0598  PUSH SS
  00bd:0599  POP ES
  00bd:059a  CLD
  00bd:059b  STOSB.REP ES:DI
  00bd:059d  MOV word ptr [BP + -0x12],0x0
  00bd:05a2  MOV AX,word ptr [BP + -0x12]
  00bd:05a5  CMP word ptr [BP + 0x10],AX
  00bd:05a8  JBE 0x00bd:05e0
  00bd:05aa  SHL AX,0x1
  00bd:05ac  MOV SI,AX
  00bd:05ae  LES BX,[BP + -0x4]
  00bd:05b1  CMP word ptr ES:[BX + SI],-0x1
  00bd:05b5  JZ 0x00bd:05db
  00bd:05b7  LES BX,[BP + 0x12]
  00bd:05ba  PUSH ES
  00bd:05bb  PUSH BX
  00bd:05bc  MOV SI,word ptr [BP + -0x12]
  00bd:05bf  SHL SI,0x1
  00bd:05c1  SHL SI,0x1
  00bd:05c3  LES BX,[BP + 0xc]
  00bd:05c6  LES BX,ES:[BX + SI]
  00bd:05c9  PUSH ES
  00bd:05ca  PUSH BX
  00bd:05cb  MOV AL,byte ptr [BP + 0x8]
  00bd:05ce  MOV AH,0x0
  00bd:05d0  PUSH AX
  00bd:05d1  LEA AX,[BP + -0x10]
  00bd:05d4  PUSH SS
  00bd:05d5  PUSH AX
  00bd:05d6  CALLF 0x00c1:005e
  00bd:05db  INC word ptr [BP + -0x12]
  00bd:05de  JMP 0x00bd:05a2
  00bd:05e0  LES BX,[BP + 0x12]
  00bd:05e3  PUSH ES
  00bd:05e4  PUSH BX
  00bd:05e5  LEA AX,[BP + -0x10]
  00bd:05e8  PUSH SS
  00bd:05e9  PUSH AX
  00bd:05ea  CALLF 0x00c1:019c
  00bd:05ef  LES BX,[BP + -0x4]
  00bd:05f2  PUSH ES
  00bd:05f3  PUSH BX
  00bd:05f4  CALLF 0x01fa:0090
  00bd:05f9  CMP AX,-0x1
  00bd:05fc  JG 0x00bd:0609
  00bd:05fe  CMP word ptr [BP + -0x14],0x2
  00bd:0602  JL 0x00bd:0609
  00bd:0604  MOV word ptr [BP + -0x14],0xfef6
  00bd:0609  LES BX,[BP + 0x12]
  00bd:060c  CMP word ptr ES:[BX + 0x75],0x0
  00bd:0611  JNZ 0x00bd:0626
  00bd:0613  PUSH ES
  00bd:0614  PUSH BX
  00bd:0615  CALLF 0x00cd:0002
  00bd:061a  MOV word ptr [BP + -0x16],AX
  00bd:061d  CMP word ptr [BP + -0x14],0x2
  00bd:0621  JL 0x00bd:0626
  00bd:0623  MOV word ptr [BP + -0x14],AX
  00bd:0626  MOV AX,word ptr [BP + -0x14]
  00bd:0629  MOV SP,BP
  00bd:062b  POP BP
  00bd:062c  POP DS
  00bd:062d  RETF 0xe

DSHMOD_18_JAN_85_0630:
  00bd:0630  PUSH DS
  00bd:0631  MOV DS,word ptr CS:[0x0]
  00bd:0636  PUSH BP
  00bd:0637  MOV BP,SP
  00bd:0639  SUB SP,0xa
  00bd:063c  LEA AX,[BP + -0x4]
  00bd:063f  PUSH SS
  00bd:0640  PUSH AX
  00bd:0641  MOV AX,word ptr [BP + 0x10]
  00bd:0644  SHL AX,0x1
  00bd:0646  MOV DX,0x0
  00bd:0649  PUSH DX
  00bd:064a  PUSH AX
  00bd:064b  MOV AX,0x0
  00bd:064e  PUSH AX
  00bd:064f  CALLF 0x01fa:0087
  00bd:0654  CMP AX,-0x1
  00bd:0657  JG 0x00bd:065f
  00bd:0659  MOV AX,0xfef7
  00bd:065c  JMP 0x00bd:0761
  00bd:065f  LES BX,[BP + 0x12]
  00bd:0662  LES AX,ES:[BX + 0x85]
  00bd:0667  MOV word ptr [BP + -0x8],AX
  00bd:066a  MOV word ptr [BP + -0x6],ES
  00bd:066d  PUSH ES
  00bd:066e  LES BX,[BP + 0x12]
  00bd:0671  MOV CL,byte ptr ES:[BX + 0x32]
  00bd:0675  MOV SI,AX
  00bd:0677  POP ES
  00bd:0678  MOV byte ptr ES:[SI + 0x3],CL
  00bd:067c  LES BX,[BP + 0x12]
  00bd:067f  MOV AX,word ptr ES:[BX + 0x16]
  00bd:0683  NOT AX
  00bd:0685  AND AX,word ptr [BP + 0xa]
  00bd:0688  LES SI,[BP + -0x8]
  00bd:068b  MOV word ptr ES:[SI + 0x8],AX
  00bd:068f  MOV AL,byte ptr [BP + 0x8]
  00bd:0692  MOV byte ptr ES:[SI + 0x24],AL
  00bd:0696  LES BX,[BP + 0x12]
  00bd:0699  PUSH ES
  00bd:069a  PUSH BX
  00bd:069b  PUSH word ptr [BP + 0x10]
  00bd:069e  LES BX,[BP + 0xc]
  00bd:06a1  PUSH ES
  00bd:06a2  PUSH BX
  00bd:06a3  LES BX,[BP + -0x4]
  00bd:06a6  PUSH ES
  00bd:06a7  PUSH BX
  00bd:06a8  PUSH AX
  00bd:06a9  CALLF 0x00c3:0710
  00bd:06ae  MOV word ptr [BP + -0xa],AX
  00bd:06b1  CMP AX,0x2
  00bd:06b4  JL 0x00bd:06f6
  00bd:06b6  LES BX,[BP + -0x8]
  00bd:06b9  CMP word ptr ES:[BX + 0x8],0x0
  00bd:06be  JZ 0x00bd:06f6
  00bd:06c0  LES AX,[BP + 0x12]
  00bd:06c3  PUSH ES
  00bd:06c4  PUSH AX
  00bd:06c5  LES BX,[BP + 0xc]
  00bd:06c8  PUSH ES
  00bd:06c9  PUSH BX
  00bd:06ca  LES BX,[BP + -0x4]
  00bd:06cd  PUSH ES
  00bd:06ce  PUSH BX
  00bd:06cf  PUSH word ptr [BP + 0x10]
  00bd:06d2  MOV BL,0x0
  00bd:06d4  PUSH BX
  00bd:06d5  MOV CX,0x0
  00bd:06d8  MOV DX,CX
  00bd:06da  PUSH DX
  00bd:06db  PUSH CX
  00bd:06dc  MOV BL,0x80
  00bd:06de  PUSH BX
  00bd:06df  MOV BX,AX
  00bd:06e1  MOV ES,word ptr [BP + -0xc]
  00bd:06e4  LEA AX,[BX + 0x22]
  00bd:06e7  PUSH ES
  00bd:06e8  PUSH AX
  00bd:06e9  MOV AX,0x1
  00bd:06ec  PUSH AX
  00bd:06ed  MOV AL,0xff
  00bd:06ef  PUSH AX
  00bd:06f0  CALL 0x00bd:035d
  00bd:06f3  MOV word ptr [BP + -0xa],AX
  00bd:06f6  CMP word ptr [BP + -0xa],0x2
  00bd:06fa  JL 0x00bd:0744
  00bd:06fc  LES BX,[BP + 0x12]
  00bd:06ff  MOV AX,word ptr ES:[BX + 0x16]
  00bd:0703  OR AX,AX
  00bd:0705  JZ 0x00bd:0744
  00bd:0707  LES SI,[BP + -0x8]
  00bd:070a  MOV word ptr ES:[SI + 0x8],AX
  00bd:070e  LES AX,[BP + 0x12]
  00bd:0711  PUSH ES
  00bd:0712  PUSH AX
  00bd:0713  LES BX,[BP + 0xc]
  00bd:0716  PUSH ES
  00bd:0717  PUSH BX
  00bd:0718  LES BX,[BP + -0x4]
  00bd:071b  PUSH ES
  00bd:071c  PUSH BX
  00bd:071d  PUSH word ptr [BP + 0x10]
  00bd:0720  MOV BL,0x0
  00bd:0722  PUSH BX
  00bd:0723  MOV CX,0x0
  00bd:0726  MOV DX,CX
  00bd:0728  PUSH DX
  00bd:0729  PUSH CX
  00bd:072a  MOV BL,0x80
  00bd:072c  PUSH BX
  00bd:072d  MOV BX,AX
  00bd:072f  MOV ES,word ptr [BP + -0xc]
  00bd:0732  LEA AX,[BX + 0x22]
  00bd:0735  PUSH ES
  00bd:0736  PUSH AX
  00bd:0737  MOV AX,0x1
  00bd:073a  PUSH AX
  00bd:073b  MOV AL,0xff
  00bd:073d  PUSH AX
  00bd:073e  CALL 0x00bd:035d
  00bd:0741  MOV word ptr [BP + -0xa],AX
  00bd:0744  LES BX,[BP + -0x4]
  00bd:0747  PUSH ES
  00bd:0748  PUSH BX
  00bd:0749  CALLF 0x01fa:0090
  00bd:074e  CMP AX,-0x1
  00bd:0751  JG 0x00bd:075e
  00bd:0753  CMP word ptr [BP + -0xa],0x2
  00bd:0757  JL 0x00bd:075e
  00bd:0759  MOV AX,0xfef6
  00bd:075c  JMP 0x00bd:0761
  00bd:075e  MOV AX,word ptr [BP + -0xa]
  00bd:0761  MOV SP,BP
  00bd:0763  POP BP
  00bd:0764  POP DS
  00bd:0765  RETF 0xe

DSHMOD_18_JAN_85_0768:
  00bd:0768  PUSH DS
  00bd:0769  MOV DS,word ptr CS:[0x0]
  00bd:076e  PUSH BP
  00bd:076f  MOV BP,SP
  00bd:0771  SUB SP,0x12
  00bd:0774  LES BX,[BP + 0xe]
  00bd:0777  MOV AX,word ptr ES:[BX + 0x75]
  00bd:077b  MOV word ptr [BP + -0x2],AX
  00bd:077e  OR AX,AX
  00bd:0780  JNZ 0x00bd:0787
  00bd:0782  MOV AX,0x2
  00bd:0785  JMP 0x00bd:07b4
  00bd:0787  LES BX,[BP + 0xe]
  00bd:078a  LES AX,ES:[BX + 0x65]
  00bd:078e  MOV word ptr [BP + -0x6],AX
  00bd:0791  MOV word ptr [BP + -0x4],ES
  00bd:0794  LEA AX,[BP + -0xa]
  00bd:0797  PUSH SS
  00bd:0798  PUSH AX
  00bd:0799  MOV AX,word ptr [BP + -0x2]
  00bd:079c  SHL AX,0x1
  00bd:079e  MOV DX,0x0
  00bd:07a1  PUSH DX
  00bd:07a2  PUSH AX
  00bd:07a3  MOV AX,0x0
  00bd:07a6  PUSH AX
  00bd:07a7  CALLF 0x01fa:0087
  00bd:07ac  CMP AX,-0x1
  00bd:07af  JG 0x00bd:07b7
  00bd:07b1  MOV AX,0xfef7
  00bd:07b4  JMP 0x00bd:0946
  00bd:07b7  MOV word ptr [BP + -0x10],0x0
  00bd:07bc  MOV AX,word ptr [BP + -0x2]
  00bd:07bf  DEC AX
  00bd:07c0  MOV CX,word ptr [BP + -0x10]
  00bd:07c3  CMP AX,CX
  00bd:07c5  JC 0x00bd:07d9
  00bd:07c7  SHL CX,0x1
  00bd:07c9  MOV SI,CX
  00bd:07cb  MOV AX,word ptr [BP + -0x10]
  00bd:07ce  LES BX,[BP + -0xa]
  00bd:07d1  MOV word ptr ES:[BX + SI],AX
  00bd:07d4  INC word ptr [BP + -0x10]
  00bd:07d7  JNZ 0x00bd:07bc
  00bd:07d9  LES BX,[BP + 0xe]
  00bd:07dc  LES AX,ES:[BX + 0x85]
  00bd:07e1  MOV word ptr [BP + -0xe],AX
  00bd:07e4  MOV word ptr [BP + -0xc],ES
  00bd:07e7  PUSH ES
  00bd:07e8  LES BX,[BP + 0xe]
  00bd:07eb  MOV CL,byte ptr ES:[BX + 0x32]
  00bd:07ef  MOV SI,AX
  00bd:07f1  POP ES
  00bd:07f2  MOV byte ptr ES:[SI + 0x3],CL
  00bd:07f6  LES BX,[BP + 0xe]
  00bd:07f9  MOV AX,word ptr ES:[BX + 0x16]
  00bd:07fd  NOT AX
  00bd:07ff  AND AX,0x7ffe
  00bd:0802  LES SI,[BP + -0xe]
  00bd:0805  MOV word ptr ES:[SI + 0x8],AX
  00bd:0809  MOV AL,0x80
  00bd:080b  MOV byte ptr ES:[SI + 0x24],AL
  00bd:080f  JZ 0x00bd:0841
  00bd:0811  LES BX,[BP + 0xe]
  00bd:0814  PUSH ES
  00bd:0815  PUSH BX
  00bd:0816  LES DI,[BP + -0x6]
  00bd:0819  PUSH ES
  00bd:081a  PUSH DI
  00bd:081b  LES DI,[BP + -0xa]
  00bd:081e  PUSH ES
  00bd:081f  PUSH DI
  00bd:0820  PUSH word ptr [BP + -0x2]
  00bd:0823  MOV DL,0x0
  00bd:0825  PUSH DX
  00bd:0826  MOV ES,word ptr [BP + -0x14]
  00bd:0829  LES DI,ES:[BX + 0x69]
  00bd:082d  PUSH ES
  00bd:082e  PUSH DI
  00bd:082f  PUSH AX
  00bd:0830  LES BX,[BP + 0xa]
  00bd:0833  PUSH ES
  00bd:0834  PUSH BX
  00bd:0835  PUSH word ptr [BP + 0x8]
  00bd:0838  MOV AL,0xff
  00bd:083a  PUSH AX
  00bd:083b  CALL 0x00bd:035d
  00bd:083e  MOV word ptr [BP + -0x12],AX
  00bd:0841  CMP word ptr [BP + -0x12],0x2
  00bd:0845  JL 0x00bd:0891
  00bd:0847  LES BX,[BP + 0xe]
  00bd:084a  MOV AX,word ptr ES:[BX + 0x16]
  00bd:084e  OR AX,AX
  00bd:0850  JZ 0x00bd:0891
  00bd:0852  LES SI,[BP + -0xe]
  00bd:0855  MOV word ptr ES:[SI + 0x8],AX
  00bd:0859  LES AX,[BP + 0xe]
  00bd:085c  PUSH ES
  00bd:085d  PUSH AX
  00bd:085e  LES BX,[BP + -0x6]
  00bd:0861  PUSH ES
  00bd:0862  PUSH BX
  00bd:0863  LES BX,[BP + -0xa]
  00bd:0866  PUSH ES
  00bd:0867  PUSH BX
  00bd:0868  PUSH word ptr [BP + -0x2]
  00bd:086b  MOV BL,0x0
  00bd:086d  PUSH BX
  00bd:086e  MOV BX,AX
  00bd:0870  MOV ES,word ptr [BP + -0x14]
  00bd:0873  LES DI,ES:[BX + 0x69]
  00bd:0877  PUSH ES
  00bd:0878  PUSH DI
  00bd:0879  LES BX,[BP + -0xe]
  00bd:087c  PUSH word ptr ES:[BX + 0x24]
  00bd:0880  LES BX,[BP + 0xa]
  00bd:0883  PUSH ES
  00bd:0884  PUSH BX
  00bd:0885  PUSH word ptr [BP + 0x8]
  00bd:0888  MOV AL,0xff
  00bd:088a  PUSH AX
  00bd:088b  CALL 0x00bd:035d
  00bd:088e  MOV word ptr [BP + -0x12],AX
  00bd:0891  MOV AL,0x81
  00bd:0893  LES BX,[BP + -0xe]
  00bd:0896  MOV byte ptr ES:[BX + 0x24],AL
  00bd:089a  CMP word ptr [BP + -0x12],0x2
  00bd:089e  JL 0x00bd:08d9
  00bd:08a0  CMP word ptr ES:[BX + 0x8],0x0
  00bd:08a5  JZ 0x00bd:08d9
  00bd:08a7  LES CX,[BP + 0xe]
  00bd:08aa  PUSH ES
  00bd:08ab  PUSH CX
  00bd:08ac  LES BX,[BP + -0x6]
  00bd:08af  PUSH ES
  00bd:08b0  PUSH BX
  00bd:08b1  LES BX,[BP + -0xa]
  00bd:08b4  PUSH ES
  00bd:08b5  PUSH BX
  00bd:08b6  PUSH word ptr [BP + -0x2]
  00bd:08b9  MOV BL,0x0
  00bd:08bb  PUSH BX
  00bd:08bc  MOV BX,CX
  00bd:08be  MOV ES,word ptr [BP + -0x14]
  00bd:08c1  LES DI,ES:[BX + 0x69]
  00bd:08c5  PUSH ES
  00bd:08c6  PUSH DI
  00bd:08c7  PUSH AX
  00bd:08c8  LES BX,[BP + 0xa]
  00bd:08cb  PUSH ES
  00bd:08cc  PUSH BX
  00bd:08cd  PUSH word ptr [BP + 0x8]
  00bd:08d0  MOV AL,0xff
  00bd:08d2  PUSH AX
  00bd:08d3  CALL 0x00bd:035d
  00bd:08d6  MOV word ptr [BP + -0x12],AX
  00bd:08d9  CMP word ptr [BP + -0x12],0x2
  00bd:08dd  JL 0x00bd:0929
  00bd:08df  LES BX,[BP + 0xe]
  00bd:08e2  MOV AX,word ptr ES:[BX + 0x16]
  00bd:08e6  OR AX,AX
  00bd:08e8  JZ 0x00bd:0929
  00bd:08ea  LES SI,[BP + -0xe]
  00bd:08ed  MOV word ptr ES:[SI + 0x8],AX
  00bd:08f1  LES AX,[BP + 0xe]
  00bd:08f4  PUSH ES
  00bd:08f5  PUSH AX
  00bd:08f6  LES BX,[BP + -0x6]
  00bd:08f9  PUSH ES
  00bd:08fa  PUSH BX
  00bd:08fb  LES BX,[BP + -0xa]
  00bd:08fe  PUSH ES
  00bd:08ff  PUSH BX
  00bd:0900  PUSH word ptr [BP + -0x2]
  00bd:0903  MOV BL,0x0
  00bd:0905  PUSH BX
  00bd:0906  MOV BX,AX
  00bd:0908  MOV ES,word ptr [BP + -0x14]
  00bd:090b  LES DI,ES:[BX + 0x69]
  00bd:090f  PUSH ES
  00bd:0910  PUSH DI
  00bd:0911  LES BX,[BP + -0xe]
  00bd:0914  PUSH word ptr ES:[BX + 0x24]
  00bd:0918  LES BX,[BP + 0xa]
  00bd:091b  PUSH ES
  00bd:091c  PUSH BX
  00bd:091d  PUSH word ptr [BP + 0x8]
  00bd:0920  MOV AL,0xff
  00bd:0922  PUSH AX
  00bd:0923  CALL 0x00bd:035d
  00bd:0926  MOV word ptr [BP + -0x12],AX
  00bd:0929  LES BX,[BP + -0xa]
  00bd:092c  PUSH ES
  00bd:092d  PUSH BX
  00bd:092e  CALLF 0x01fa:0090
  00bd:0933  CMP AX,-0x1
  00bd:0936  JG 0x00bd:0943
  00bd:0938  CMP word ptr [BP + -0x12],0x2
  00bd:093c  JL 0x00bd:0943
  00bd:093e  MOV AX,0xfef6
  00bd:0941  JMP 0x00bd:0946
  00bd:0943  MOV AX,word ptr [BP + -0x12]
  00bd:0946  MOV SP,BP
  00bd:0948  POP BP
  00bd:0949  POP DS
  00bd:094a  RETF 0xa

DSHMOD_18_JAN_85_094d:
  00bd:094d  PUSH DS
  00bd:094e  MOV DS,word ptr CS:[0x0]
  00bd:0953  PUSH BP
  00bd:0954  MOV BP,SP
  00bd:0956  SUB SP,0x1e
  00bd:0959  LES BX,[BP + 0x8]
  00bd:095c  MOV AX,word ptr ES:[BX + 0x75]
  00bd:0960  MOV word ptr [BP + -0x2],AX
  00bd:0963  OR AX,AX
  00bd:0965  JNZ 0x00bd:0970
  00bd:0967  PUSH ES
  00bd:0968  PUSH BX
  00bd:0969  CALLF 0x00cd:0002
  00bd:096e  JMP 0x00bd:09b8
  00bd:0970  LES BX,[BP + 0x8]
  00bd:0973  LES AX,ES:[BX + 0x65]
  00bd:0977  MOV word ptr [BP + -0x6],AX
  00bd:097a  MOV word ptr [BP + -0x4],ES
  00bd:097d  LES BX,[BP + 0x8]
  00bd:0980  LES AX,ES:[BX + 0x69]
  00bd:0984  MOV word ptr [BP + -0x14],AX
  00bd:0987  MOV word ptr [BP + -0x12],ES
  00bd:098a  LES BX,[BP + 0x8]
  00bd:098d  MOV AL,byte ptr ES:[BX + 0x32]
  00bd:0991  RCR AL,0x1
  00bd:0993  JC 0x00bd:0998
  00bd:0995  JMP 0x00bd:0a97
  00bd:0998  LEA AX,[BP + -0xa]
  00bd:099b  PUSH SS
  00bd:099c  PUSH AX
  00bd:099d  MOV AX,word ptr [BP + -0x2]
  00bd:09a0  SHL AX,0x1
  00bd:09a2  MOV DX,0x0
  00bd:09a5  PUSH DX
  00bd:09a6  PUSH AX
  00bd:09a7  MOV AX,0x0
  00bd:09aa  PUSH AX
  00bd:09ab  CALLF 0x01fa:0087
  00bd:09b0  CMP AX,-0x1
  00bd:09b3  JG 0x00bd:09bb
  00bd:09b5  MOV AX,0xfef7
  00bd:09b8  JMP 0x00bd:0b25
  00bd:09bb  MOV word ptr [BP + -0x10],0x0
  00bd:09c0  MOV AX,word ptr [BP + -0x2]
  00bd:09c3  DEC AX
  00bd:09c4  MOV CX,word ptr [BP + -0x10]
  00bd:09c7  CMP AX,CX
  00bd:09c9  JC 0x00bd:09dd
  00bd:09cb  SHL CX,0x1
  00bd:09cd  MOV SI,CX
  00bd:09cf  MOV AX,word ptr [BP + -0x10]
  00bd:09d2  LES BX,[BP + -0xa]
  00bd:09d5  MOV word ptr ES:[BX + SI],AX
  00bd:09d8  INC word ptr [BP + -0x10]
  00bd:09db  JNZ 0x00bd:09c0
  00bd:09dd  LES BX,[BP + 0x8]
  00bd:09e0  LES AX,ES:[BX + 0x85]
  00bd:09e5  MOV word ptr [BP + -0xe],AX
  00bd:09e8  MOV word ptr [BP + -0xc],ES
  00bd:09eb  PUSH ES
  00bd:09ec  LES BX,[BP + 0x8]
  00bd:09ef  MOV CL,byte ptr ES:[BX + 0x32]
  00bd:09f3  MOV SI,AX
  00bd:09f5  POP ES
  00bd:09f6  MOV byte ptr ES:[SI + 0x3],CL
  00bd:09fa  MOV word ptr ES:[SI + 0x8],0x7ffe
  00bd:0a00  MOV AL,0x81
  00bd:0a02  MOV byte ptr ES:[SI + 0x24],AL
  00bd:0a06  LES BX,[BP + 0x8]
  00bd:0a09  PUSH ES
  00bd:0a0a  PUSH BX
  00bd:0a0b  LES DI,[BP + -0x6]
  00bd:0a0e  PUSH ES
  00bd:0a0f  PUSH DI
  00bd:0a10  LES DI,[BP + -0xa]
  00bd:0a13  PUSH ES
  00bd:0a14  PUSH DI
  00bd:0a15  PUSH word ptr [BP + -0x2]
  00bd:0a18  MOV CL,0x0
  00bd:0a1a  PUSH CX
  00bd:0a1b  LES DI,[BP + -0x14]
  00bd:0a1e  PUSH ES
  00bd:0a1f  PUSH DI
  00bd:0a20  PUSH AX
  00bd:0a21  MOV ES,word ptr [BP + -0x20]
  00bd:0a24  LEA AX,[BX + 0x22]
  00bd:0a27  PUSH ES
  00bd:0a28  PUSH AX
  00bd:0a29  MOV AX,0x1
  00bd:0a2c  PUSH AX
  00bd:0a2d  PUSH CX
  00bd:0a2e  CALL 0x00bd:035d
  00bd:0a31  MOV word ptr [BP + -0x1e],AX
  00bd:0a34  MOV CL,0x80
  00bd:0a36  LES BX,[BP + -0xe]
  00bd:0a39  MOV byte ptr ES:[BX + 0x24],CL
  00bd:0a3d  CMP AX,0x2
  00bd:0a40  JL 0x00bd:0a72
  00bd:0a42  LES AX,[BP + 0x8]
  00bd:0a45  PUSH ES
  00bd:0a46  PUSH AX
  00bd:0a47  LES BX,[BP + -0x6]
  00bd:0a4a  PUSH ES
  00bd:0a4b  PUSH BX
  00bd:0a4c  LES BX,[BP + -0xa]
  00bd:0a4f  PUSH ES
  00bd:0a50  PUSH BX
  00bd:0a51  PUSH word ptr [BP + -0x2]
  00bd:0a54  MOV DL,0x0
  00bd:0a56  PUSH DX
  00bd:0a57  LES BX,[BP + -0x14]
  00bd:0a5a  PUSH ES
  00bd:0a5b  PUSH BX
  00bd:0a5c  PUSH CX
  00bd:0a5d  MOV BX,AX
  00bd:0a5f  MOV ES,word ptr [BP + -0x20]
  00bd:0a62  LEA AX,[BX + 0x22]
  00bd:0a65  PUSH ES
  00bd:0a66  PUSH AX
  00bd:0a67  MOV AX,0x1
  00bd:0a6a  PUSH AX
  00bd:0a6b  PUSH DX
  00bd:0a6c  CALL 0x00bd:035d
  00bd:0a6f  MOV word ptr [BP + -0x1e],AX
  00bd:0a72  LES BX,[BP + -0xa]
  00bd:0a75  PUSH ES
  00bd:0a76  PUSH BX
  00bd:0a77  CALLF 0x01fa:0090
  00bd:0a7c  CMP AX,-0x1
  00bd:0a7f  JG 0x00bd:0a8c
  00bd:0a81  CMP word ptr [BP + -0x1e],0x2
  00bd:0a85  JL 0x00bd:0a8c
  00bd:0a87  MOV word ptr [BP + -0x1e],0xfef6
  00bd:0a8c  MOV AX,word ptr [BP + -0x1e]
  00bd:0a8f  CMP AX,-0x1
  00bd:0a92  JG 0x00bd:0ae1
  00bd:0a94  JMP 0x00bd:0b25
  00bd:0a97  MOV AL,0x0
  00bd:0a99  LEA DI,[BP + -0x1c]
  00bd:0a9c  MOV CX,0x8
  00bd:0a9f  PUSH SS
  00bd:0aa0  POP ES
  00bd:0aa1  CLD
  00bd:0aa2  STOSB.REP ES:DI
  00bd:0aa4  MOV word ptr [BP + -0x10],0x0
  00bd:0aa9  MOV AX,word ptr [BP + -0x10]
  00bd:0aac  CMP word ptr [BP + -0x2],AX
  00bd:0aaf  JBE 0x00bd:0ae1
  00bd:0ab1  LES BX,[BP + -0x14]
  00bd:0ab4  MOV SI,AX
  00bd:0ab6  MOV CL,byte ptr ES:[BX + SI]
  00bd:0ab9  CMP CL,0xff
  00bd:0abc  JZ 0x00bd:0adc
  00bd:0abe  LES BX,[BP + 0x8]
  00bd:0ac1  PUSH ES
  00bd:0ac2  PUSH BX
  00bd:0ac3  SHL SI,0x1
  00bd:0ac5  SHL SI,0x1
  00bd:0ac7  LES BX,[BP + -0x6]
  00bd:0aca  LES BX,ES:[BX + SI]
  00bd:0acd  PUSH ES
  00bd:0ace  PUSH BX
  00bd:0acf  MOV CH,0x0
  00bd:0ad1  PUSH CX
  00bd:0ad2  LEA AX,[BP + -0x1c]
  00bd:0ad5  PUSH SS
  00bd:0ad6  PUSH AX
  00bd:0ad7  CALLF 0x00c1:005e
  00bd:0adc  INC word ptr [BP + -0x10]
  00bd:0adf  JMP 0x00bd:0aa9
  00bd:0ae1  LES BX,[BP + 0x8]
  00bd:0ae4  PUSH ES
  00bd:0ae5  PUSH BX
  00bd:0ae6  MOV AX,0x0
  00bd:0ae9  PUSH AX
  00bd:0aea  MOV AL,0x80
  00bd:0aec  PUSH AX
  00bd:0aed  CALLF 0x00c3:0277
  00bd:0af2  MOV word ptr [BP + -0x1e],AX
  00bd:0af5  CMP AX,-0x1
  00bd:0af8  JLE 0x00bd:0b25
  00bd:0afa  LES BX,[BP + 0x8]
  00bd:0afd  CMP byte ptr ES:[BX + 0x32],0x0
  00bd:0b02  JNZ 0x00bd:0b10
  00bd:0b04  PUSH ES
  00bd:0b05  PUSH BX
  00bd:0b06  LEA AX,[BP + -0x1c]
  00bd:0b09  PUSH SS
  00bd:0b0a  PUSH AX
  00bd:0b0b  CALLF 0x00c1:019c
  00bd:0b10  LES BX,[BP + 0x8]
  00bd:0b13  PUSH ES
  00bd:0b14  PUSH BX
  00bd:0b15  CALLF 0x00cd:0002
  00bd:0b1a  MOV word ptr [BP + -0x1e],AX
  00bd:0b1d  CMP AX,-0x1
  00bd:0b20  JLE 0x00bd:0b25
  00bd:0b22  MOV AX,0x2
  00bd:0b25  MOV SP,BP
  00bd:0b27  POP BP
  00bd:0b28  POP DS
  00bd:0b29  RETF 0x4

DSHMOD_18_JAN_85_0b2c:
  00bd:0b2c  PUSH DS
  00bd:0b2d  MOV DS,word ptr CS:[0x0]
  00bd:0b32  PUSH BP
  00bd:0b33  MOV BP,SP
  00bd:0b35  SUB SP,0x14
  00bd:0b38  LEA AX,[BP + -0x4]
  00bd:0b3b  PUSH SS
  00bd:0b3c  PUSH AX
  00bd:0b3d  MOV AX,word ptr [BP + 0x10]
  00bd:0b40  SHL AX,0x1
  00bd:0b42  SHL AX,0x1
  00bd:0b44  MOV DX,0x0
  00bd:0b47  PUSH DX
  00bd:0b48  PUSH AX
  00bd:0b49  MOV AX,0x0
  00bd:0b4c  PUSH AX
  00bd:0b4d  CALLF 0x01fa:0087
  00bd:0b52  CMP AX,-0x1
  00bd:0b55  JG 0x00bd:0b5d
  00bd:0b57  MOV AX,0xfef7
  00bd:0b5a  JMP 0x00bd:0bf6
  00bd:0b5d  LES BX,[BP + 0x12]
  00bd:0b60  PUSH ES
  00bd:0b61  PUSH BX
  00bd:0b62  PUSH word ptr [BP + 0x10]
  00bd:0b65  LES BX,[BP + -0x4]
  00bd:0b68  PUSH ES
  00bd:0b69  PUSH BX
  00bd:0b6a  LES BX,[BP + 0xc]
  00bd:0b6d  PUSH ES
  00bd:0b6e  PUSH BX
  00bd:0b6f  CALLF 0x00c3:09bf
  00bd:0b74  MOV word ptr [BP + -0x14],AX
  00bd:0b77  CMP AX,0x2
  00bd:0b7a  JL 0x00bd:0bd9
  00bd:0b7c  MOV AL,0x0
  00bd:0b7e  LEA DI,[BP + -0x10]
  00bd:0b81  MOV CX,0x8
  00bd:0b84  PUSH SS
  00bd:0b85  POP ES
  00bd:0b86  CLD
  00bd:0b87  STOSB.REP ES:DI
  00bd:0b89  MOV word ptr [BP + -0x12],0x0
  00bd:0b8e  MOV AX,word ptr [BP + -0x12]
  00bd:0b91  CMP word ptr [BP + 0x10],AX
  00bd:0b94  JBE 0x00bd:0bca
  00bd:0b96  SHL AX,0x1
  00bd:0b98  SHL AX,0x1
  00bd:0b9a  LES BX,[BP + -0x4]
  00bd:0b9d  MOV SI,AX
  00bd:0b9f  LES CX,ES:[BX + SI]
  00bd:0ba2  MOV DI,ES
  00bd:0ba4  OR DI,CX
  00bd:0ba6  JZ 0x00bd:0bc5
  00bd:0ba8  LES BX,[BP + 0x12]
  00bd:0bab  PUSH ES
  00bd:0bac  PUSH BX
  00bd:0bad  LES BX,[BP + -0x4]
  00bd:0bb0  LES BX,ES:[BX + SI]
  00bd:0bb3  PUSH ES
  00bd:0bb4  PUSH BX
  00bd:0bb5  MOV AL,byte ptr [BP + 0x8]
  00bd:0bb8  MOV AH,0x0
  00bd:0bba  PUSH AX
  00bd:0bbb  LEA AX,[BP + -0x10]
  00bd:0bbe  PUSH SS
  00bd:0bbf  PUSH AX
  00bd:0bc0  CALLF 0x00c1:005e
  00bd:0bc5  INC word ptr [BP + -0x12]
  00bd:0bc8  JMP 0x00bd:0b8e
  00bd:0bca  LES BX,[BP + 0x12]
  00bd:0bcd  PUSH ES
  00bd:0bce  PUSH BX
  00bd:0bcf  LEA AX,[BP + -0x10]
  00bd:0bd2  PUSH SS
  00bd:0bd3  PUSH AX
  00bd:0bd4  CALLF 0x00c1:019c
  00bd:0bd9  LES BX,[BP + -0x4]
  00bd:0bdc  PUSH ES
  00bd:0bdd  PUSH BX
  00bd:0bde  CALLF 0x01fa:0090
  00bd:0be3  CMP AX,-0x1
  00bd:0be6  JG 0x00bd:0bf3
  00bd:0be8  CMP word ptr [BP + -0x14],0x2
  00bd:0bec  JL 0x00bd:0bf3
  00bd:0bee  MOV AX,0xfef6
  00bd:0bf1  JMP 0x00bd:0bf6
  00bd:0bf3  MOV AX,word ptr [BP + -0x14]
  00bd:0bf6  MOV SP,BP
  00bd:0bf8  POP BP
  00bd:0bf9  POP DS
  00bd:0bfa  RETF 0xe

DSHMOD_18_JAN_85_0bfd:
  00bd:0bfd  PUSH DS
  00bd:0bfe  MOV DS,word ptr CS:[0x0]
  00bd:0c03  PUSH BP
  00bd:0c04  MOV BP,SP
  00bd:0c06  SUB SP,0xa
  00bd:0c09  LEA AX,[BP + -0x4]
  00bd:0c0c  PUSH SS
  00bd:0c0d  PUSH AX
  00bd:0c0e  MOV AX,word ptr [BP + 0x10]
  00bd:0c11  SHL AX,0x1
  00bd:0c13  SHL AX,0x1
  00bd:0c15  MOV DX,0x0
  00bd:0c18  PUSH DX
  00bd:0c19  PUSH AX
  00bd:0c1a  MOV AX,0x0
  00bd:0c1d  PUSH AX
  00bd:0c1e  CALLF 0x01fa:0087
  00bd:0c23  CMP AX,-0x1
  00bd:0c26  JG 0x00bd:0c2e
  00bd:0c28  MOV AX,0xfef7
  00bd:0c2b  JMP 0x00bd:0d20
  00bd:0c2e  LES BX,[BP + 0x12]
  00bd:0c31  PUSH ES
  00bd:0c32  PUSH BX
  00bd:0c33  PUSH word ptr [BP + 0x10]
  00bd:0c36  LES BX,[BP + -0x4]
  00bd:0c39  PUSH ES
  00bd:0c3a  PUSH BX
  00bd:0c3b  LES BX,[BP + 0xc]
  00bd:0c3e  PUSH ES
  00bd:0c3f  PUSH BX
  00bd:0c40  PUSH word ptr [BP + 0x8]
  00bd:0c43  CALLF 0x00c3:08b5
  00bd:0c48  MOV word ptr [BP + -0xa],AX
  00bd:0c4b  LES BX,[BP + 0x12]
  00bd:0c4e  LES CX,ES:[BX + 0x85]
  00bd:0c53  MOV word ptr [BP + -0x8],CX
  00bd:0c56  MOV word ptr [BP + -0x6],ES
  00bd:0c59  MOV BX,CX
  00bd:0c5b  MOV CL,0x0
  00bd:0c5d  MOV byte ptr ES:[BX + 0x3],CL
  00bd:0c61  LES SI,[BP + 0x12]
  00bd:0c64  MOV DX,word ptr ES:[SI + 0x16]
  00bd:0c68  NOT DX
  00bd:0c6a  AND DX,word ptr [BP + 0xa]
  00bd:0c6d  LES BX,[BP + -0x8]
  00bd:0c70  MOV word ptr ES:[BX + 0x8],DX
  00bd:0c74  MOV AL,byte ptr [BP + 0x8]
  00bd:0c77  MOV byte ptr ES:[BX + 0x24],AL
  00bd:0c7b  CMP word ptr [BP + -0xa],0x2
  00bd:0c7f  JL 0x00bd:0cb4
  00bd:0c81  OR DX,DX
  00bd:0c83  JZ 0x00bd:0cb4
  00bd:0c85  LES DX,[BP + 0x12]
  00bd:0c88  PUSH ES
  00bd:0c89  PUSH DX
  00bd:0c8a  LES BX,[BP + -0x4]
  00bd:0c8d  PUSH ES
  00bd:0c8e  PUSH BX
  00bd:0c8f  MOV BX,0x0
  00bd:0c92  MOV DI,BX
  00bd:0c94  PUSH DI
  00bd:0c95  PUSH BX
  00bd:0c96  PUSH word ptr [BP + 0x10]
  00bd:0c99  PUSH CX
  00bd:0c9a  PUSH DI
  00bd:0c9b  PUSH BX
  00bd:0c9c  PUSH AX
  00bd:0c9d  MOV BX,DX
  00bd:0c9f  MOV ES,word ptr [BP + -0xc]
  00bd:0ca2  LEA AX,[BX + 0x22]
  00bd:0ca5  PUSH ES
  00bd:0ca6  PUSH AX
  00bd:0ca7  MOV AX,0x1
  00bd:0caa  PUSH AX
  00bd:0cab  MOV AL,0xff
  00bd:0cad  PUSH AX
  00bd:0cae  CALL 0x00bd:035d
  00bd:0cb1  MOV word ptr [BP + -0xa],AX
  00bd:0cb4  CMP word ptr [BP + -0xa],0x2
  00bd:0cb8  JL 0x00bd:0d03
  00bd:0cba  LES BX,[BP + 0x12]
  00bd:0cbd  MOV AX,word ptr ES:[BX + 0x16]
  00bd:0cc1  OR AX,AX
  00bd:0cc3  JZ 0x00bd:0d03
  00bd:0cc5  LES SI,[BP + -0x8]
  00bd:0cc8  MOV word ptr ES:[SI + 0x8],AX
  00bd:0ccc  LES AX,[BP + 0x12]
  00bd:0ccf  PUSH ES
  00bd:0cd0  PUSH AX
  00bd:0cd1  LES BX,[BP + -0x4]
  00bd:0cd4  PUSH ES
  00bd:0cd5  PUSH BX
  00bd:0cd6  MOV CX,0x0
  00bd:0cd9  MOV DX,CX
  00bd:0cdb  PUSH DX
  00bd:0cdc  PUSH CX
  00bd:0cdd  PUSH word ptr [BP + 0x10]
  00bd:0ce0  MOV BL,0x0
  00bd:0ce2  PUSH BX
  00bd:0ce3  PUSH DX
  00bd:0ce4  PUSH CX
  00bd:0ce5  LES BX,[BP + -0x8]
  00bd:0ce8  PUSH word ptr ES:[BX + 0x24]
  00bd:0cec  MOV BX,AX
  00bd:0cee  MOV ES,word ptr [BP + -0xc]
  00bd:0cf1  LEA AX,[BX + 0x22]
  00bd:0cf4  PUSH ES
  00bd:0cf5  PUSH AX
  00bd:0cf6  MOV AX,0x1
  00bd:0cf9  PUSH AX
  00bd:0cfa  MOV AL,0xff
  00bd:0cfc  PUSH AX
  00bd:0cfd  CALL 0x00bd:035d
  00bd:0d00  MOV word ptr [BP + -0xa],AX
  00bd:0d03  LES BX,[BP + -0x4]
  00bd:0d06  PUSH ES
  00bd:0d07  PUSH BX
  00bd:0d08  CALLF 0x01fa:0090
  00bd:0d0d  CMP AX,-0x1
  00bd:0d10  JG 0x00bd:0d1d
  00bd:0d12  CMP word ptr [BP + -0xa],0x2
  00bd:0d16  JL 0x00bd:0d1d
  00bd:0d18  MOV AX,0xfef6
  00bd:0d1b  JMP 0x00bd:0d20
  00bd:0d1d  MOV AX,word ptr [BP + -0xa]
  00bd:0d20  MOV SP,BP
  00bd:0d22  POP BP
  00bd:0d23  POP DS
  00bd:0d24  RETF 0xe

DSHMOD_18_JAN_85_0d27:
  00bd:0d27  PUSH DS
  00bd:0d28  MOV DS,word ptr CS:[0x0]
  00bd:0d2d  PUSH BP
  00bd:0d2e  MOV BP,SP
  00bd:0d30  SUB SP,0x1a
  00bd:0d33  LES BX,[BP + 0xe]
  00bd:0d36  MOV AX,word ptr ES:[BX + 0x5f]
  00bd:0d3a  MOV word ptr [BP + -0x2],AX
  00bd:0d3d  OR AX,AX
  00bd:0d3f  JNZ 0x00bd:0d47
  00bd:0d41  MOV AX,0x2
  00bd:0d44  JMP 0x00bd:0e5c
  00bd:0d47  LES BX,[BP + 0xe]
  00bd:0d4a  LES AX,ES:[BX + 0x4f]
  00bd:0d4e  MOV word ptr [BP + -0x6],AX
  00bd:0d51  MOV word ptr [BP + -0x4],ES
  00bd:0d54  LES BX,[BP + 0xe]
  00bd:0d57  LES AX,ES:[BX + 0x53]
  00bd:0d5b  MOV word ptr [BP + -0xa],AX
  00bd:0d5e  MOV word ptr [BP + -0x8],ES
  00bd:0d61  LES BX,[BP + 0xe]
  00bd:0d64  LES AX,ES:[BX + 0x85]
  00bd:0d69  MOV word ptr [BP + -0xe],AX
  00bd:0d6c  MOV word ptr [BP + -0xc],ES
  00bd:0d6f  MOV BX,AX
  00bd:0d71  MOV AL,0x0
  00bd:0d73  MOV byte ptr ES:[BX + 0x3],AL
  00bd:0d77  MOV byte ptr ES:[BX + 0x24],AL
  00bd:0d7b  MOV word ptr [BP + -0x12],0x2
  00bd:0d80  LES BX,[BP + 0xe]
  00bd:0d83  MOV AX,0x1
  00bd:0d86  CMP word ptr ES:[BX + 0x18],AX
  00bd:0d8a  JNZ 0x00bd:0da0
  00bd:0d8c  LES CX,[0x8]
  00bd:0d90  MOV word ptr [BP + -0x16],CX
  00bd:0d93  MOV word ptr [BP + -0x14],ES
  00bd:0d96  MOV byte ptr [BP + -0x19],AL
  00bd:0d99  MOV word ptr [BP + -0x18],0x3
  00bd:0d9e  JMP 0x00bd:0db2
  00bd:0da0  MOV AX,0x0
  00bd:0da3  MOV word ptr [BP + -0x16],AX
  00bd:0da6  MOV word ptr [BP + -0x14],DS
  00bd:0da9  MOV byte ptr [BP + -0x19],0x0
  00bd:0dad  MOV word ptr [BP + -0x18],0x1
  00bd:0db2  MOV AL,byte ptr [BP + -0x19]
  00bd:0db5  MOV AH,0x0
  00bd:0db7  CMP AX,word ptr [BP + -0x18]
  00bd:0dba  JA 0x00bd:0e13
  00bd:0dbc  CMP word ptr [BP + -0x12],0x2
  00bd:0dc0  JL 0x00bd:0e13
  00bd:0dc2  LES BX,[BP + 0xe]
  00bd:0dc5  MOV CX,word ptr ES:[BX + 0x16]
  00bd:0dc9  NOT CX
  00bd:0dcb  SHL AX,0x1
  00bd:0dcd  MOV SI,AX
  00bd:0dcf  LES BX,[BP + -0x16]
  00bd:0dd2  AND CX,word ptr ES:[BX + SI]
  00bd:0dd5  LES BX,[BP + -0xe]
  00bd:0dd8  MOV word ptr ES:[BX + 0x8],CX
  00bd:0ddc  JZ 0x00bd:0e0e
  00bd:0dde  LES BX,[BP + 0xe]
  00bd:0de1  PUSH ES
  00bd:0de2  PUSH BX
  00bd:0de3  LES BX,[BP + -0x6]
  00bd:0de6  PUSH ES
  00bd:0de7  PUSH BX
  00bd:0de8  MOV AX,0x0
  00bd:0deb  MOV DX,AX
  00bd:0ded  PUSH DX
  00bd:0dee  PUSH AX
  00bd:0def  PUSH word ptr [BP + -0x2]
  00bd:0df2  PUSH word ptr [BP + -0x19]
  00bd:0df5  LES BX,[BP + -0xa]
  00bd:0df8  PUSH ES
  00bd:0df9  PUSH BX
  00bd:0dfa  MOV AL,0x0
  00bd:0dfc  PUSH AX
  00bd:0dfd  LES BX,[BP + 0xa]
  00bd:0e00  PUSH ES
  00bd:0e01  PUSH BX
  00bd:0e02  PUSH word ptr [BP + 0x8]
  00bd:0e05  MOV AL,0xff
  00bd:0e07  PUSH AX
  00bd:0e08  CALL 0x00bd:035d
  00bd:0e0b  MOV word ptr [BP + -0x12],AX
  00bd:0e0e  INC byte ptr [BP + -0x19]
  00bd:0e11  JMP 0x00bd:0db2
  00bd:0e13  CMP word ptr [BP + -0x12],0x2
  00bd:0e17  JL 0x00bd:0e59
  00bd:0e19  LES BX,[BP + 0xe]
  00bd:0e1c  MOV AX,word ptr ES:[BX + 0x16]
  00bd:0e20  OR AX,AX
  00bd:0e22  JZ 0x00bd:0e59
  00bd:0e24  LES SI,[BP + -0xe]
  00bd:0e27  MOV word ptr ES:[SI + 0x8],AX
  00bd:0e2b  LES BX,[BP + 0xe]
  00bd:0e2e  PUSH ES
  00bd:0e2f  PUSH BX
  00bd:0e30  LES BX,[BP + -0x6]
  00bd:0e33  PUSH ES
  00bd:0e34  PUSH BX
  00bd:0e35  MOV AX,0x0
  00bd:0e38  MOV DX,AX
  00bd:0e3a  PUSH DX
  00bd:0e3b  PUSH AX
  00bd:0e3c  PUSH word ptr [BP + -0x2]
  00bd:0e3f  MOV AL,0x0
  00bd:0e41  PUSH AX
  00bd:0e42  LES BX,[BP + -0xa]
  00bd:0e45  PUSH ES
  00bd:0e46  PUSH BX
  00bd:0e47  PUSH AX
  00bd:0e48  LES BX,[BP + 0xa]
  00bd:0e4b  PUSH ES
  00bd:0e4c  PUSH BX
  00bd:0e4d  PUSH word ptr [BP + 0x8]
  00bd:0e50  MOV AL,0xff
  00bd:0e52  PUSH AX
  00bd:0e53  CALL 0x00bd:035d
  00bd:0e56  MOV word ptr [BP + -0x12],AX
  00bd:0e59  MOV AX,word ptr [BP + -0x12]
  00bd:0e5c  MOV SP,BP
  00bd:0e5e  POP BP
  00bd:0e5f  POP DS
  00bd:0e60  RETF 0xa
