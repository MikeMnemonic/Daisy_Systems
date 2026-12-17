
FUN_0099_0002:
  0099:0002  PUSH BP
  0099:0003  MOV BP,SP
  0099:0005  SUB SP,0xa
  0099:0008  LES BX,[BP + 0x4]
  0099:000b  MOV AX,word ptr ES:[BX + 0x1]
  0099:000f  CMP AX,word ptr ES:[BX + 0x6]
  0099:0013  JNZ 0x0099:001d
  0099:0015  MOV word ptr ES:[BX + 0x6],0x0
  0099:001b  JMP 0x0099:0081
  0099:001d  LES BX,[BP + 0x4]
  0099:0020  CMP word ptr ES:[BX + 0x1],0x12
  0099:0025  JNZ 0x0099:0067
  0099:0027  LES BX,[BP + 0x4]
  0099:002a  MOV AX,word ptr ES:[BX + 0x1]
  0099:002e  MOV word ptr [BP + -0x6],AX
  0099:0031  LES BX,[BP + 0x4]
  0099:0034  MOV AX,word ptr [BP + -0x6]
  0099:0037  CMP word ptr ES:[BX + 0x6],AX
  0099:003b  JBE 0x0099:005b
  0099:003d  PUSH ES
  0099:003e  PUSH BX
  0099:003f  PUSH AX
  0099:0040  CALLF 0x01e2:0002
  0099:0045  MOV word ptr [BP + -0x4],BX
  0099:0048  MOV word ptr [BP + -0x2],ES
  0099:004b  MOV AX,word ptr ES:[BX + 0x1]
  0099:004f  ADD word ptr [BP + -0x6],AX
  0099:0052  OR AX,AX
  0099:0054  JNZ 0x0099:0031
  0099:0056  MOV AX,0xfe51
  0099:0059  JMP 0x0099:0084
  0099:005b  LES BX,[BP + 0x4]
  0099:005e  MOV AX,word ptr ES:[BX + 0x6]
  0099:0062  CMP AX,word ptr [BP + -0x6]
  0099:0065  JZ 0x0099:006c
  0099:0067  MOV AX,0xfe4a
  0099:006a  JMP 0x0099:0084
  0099:006c  LES BX,[BP + -0x4]
  0099:006f  CMP byte ptr ES:[BX + 0x3],0x0
  0099:0074  JNZ 0x0099:0081
  0099:0076  MOV AX,word ptr ES:[BX + 0x1]
  0099:007a  LES BX,[BP + 0x4]
  0099:007d  SUB word ptr ES:[BX + 0x6],AX
  0099:0081  MOV AX,0x2
  0099:0084  MOV SP,BP
  0099:0086  POP BP
  0099:0087  RET 0x8

FUN_0099_008a:
  0099:008a  PUSH BP
  0099:008b  MOV BP,SP
  0099:008d  SUB SP,0x6
  0099:0090  CMP word ptr [BP + 0x4],0x0
  0099:0094  JZ 0x0099:00c3
  0099:0096  LES AX,[BP + 0x6]
  0099:0099  PUSH ES
  0099:009a  PUSH AX
  0099:009b  MOV BX,AX
  0099:009d  PUSH word ptr ES:[BX + 0x6]
  0099:00a1  CALLF 0x01e2:0002
  0099:00a6  MOV word ptr [BP + -0x4],BX
  0099:00a9  MOV word ptr [BP + -0x2],ES
  0099:00ac  MOV byte ptr ES:[BX],0x4
  0099:00b0  MOV AX,word ptr [BP + 0x4]
  0099:00b3  MOV word ptr ES:[BX + 0x1],AX
  0099:00b7  MOV byte ptr ES:[BX + 0x3],0x0
  0099:00bc  LES BX,[BP + 0x6]
  0099:00bf  ADD word ptr ES:[BX + 0x6],AX
  0099:00c3  MOV AX,0x2
  0099:00c6  MOV SP,BP
  0099:00c8  POP BP
  0099:00c9  RET 0x6

FUN_0099_00cc:
  0099:00cc  PUSH BP
  0099:00cd  MOV BP,SP
  0099:00cf  SUB SP,0xc
  0099:00d2  MOV word ptr [BP + -0xa],0x0
  0099:00d7  MOV AX,word ptr [BP + -0xa]
  0099:00da  CMP word ptr [BP + 0xa],AX
  0099:00dd  JBE 0x0099:0121
  0099:00df  PUSH AX
  0099:00e0  LES BX,[BP + 0xc]
  0099:00e3  PUSH ES
  0099:00e4  PUSH BX
  0099:00e5  CALLF 0x0132:0002
  0099:00ea  MOV word ptr [BP + -0x8],BX
  0099:00ed  MOV word ptr [BP + -0x6],ES
  0099:00f0  PUSH ES
  0099:00f1  LES SI,[BP + 0x4]
  0099:00f4  MOV word ptr ES:[SI],BX
  0099:00f7  POP DX
  0099:00f8  MOV word ptr ES:[SI + 0x2],DX
  0099:00fc  MOV DX,ES
  0099:00fe  MOV AX,word ptr ES:[BX + 0x9]
  0099:0102  MOV SI,BX
  0099:0104  CMP AX,word ptr ES:[SI + 0x5]
  0099:0108  JZ 0x0099:011c
  0099:010a  MOV CX,word ptr [BP + 0x8]
  0099:010d  CMP AX,CX
  0099:010f  JZ 0x0099:0118
  0099:0111  ADD CX,0x12
  0099:0114  CMP CX,AX
  0099:0116  JA 0x0099:011c
  0099:0118  MOV AL,0xff
  0099:011a  JMP 0x0099:0123
  0099:011c  INC word ptr [BP + -0xa]
  0099:011f  JMP 0x0099:00d7
  0099:0121  MOV AL,0x0
  0099:0123  MOV SP,BP
  0099:0125  POP BP
  0099:0126  RET 0xc

FUN_0099_0129:
  0099:0129  PUSH BP
  0099:012a  MOV BP,SP
  0099:012c  SUB SP,0x6
  0099:012f  LES AX,[BP + 0x8]
  0099:0132  PUSH ES
  0099:0133  PUSH AX
  0099:0134  MOV BX,AX
  0099:0136  MOV CX,word ptr ES:[BX + 0x9]
  0099:013a  INC CX
  0099:013b  MOV AX,word ptr ES:[BX + 0x3]
  0099:013f  SUB AX,CX
  0099:0141  PUSH AX
  0099:0142  CALLF 0x01e2:0002
  0099:0147  MOV word ptr [BP + -0x4],BX
  0099:014a  MOV word ptr [BP + -0x2],ES
  0099:014d  PUSH ES
  0099:014e  LES SI,[BP + 0x4]
  0099:0151  MOV CX,word ptr ES:[SI + 0x6]
  0099:0155  MOV DI,BX
  0099:0157  PUSH DS
  0099:0158  PUSH ES
  0099:0159  MOV ES,word ptr [BP + -0x8]
  0099:015c  POP DS
  0099:015d  CLD
  0099:015e  MOVSB.REP ES:DI,SI
  0099:0160  POP DS
  0099:0161  POP CX
  0099:0162  LES BX,[BP + 0x8]
  0099:0165  MOV AX,word ptr ES:[BX + 0x9]
  0099:0169  LES SI,[BP + 0x4]
  0099:016c  SUB AX,word ptr ES:[SI + 0x6]
  0099:0170  LES BX,[BP + 0x8]
  0099:0173  MOV word ptr ES:[BX + 0x9],AX
  0099:0177  INC word ptr ES:[BX + 0xb]
  0099:017b  OR AX,AX
  0099:017d  JZ 0x0099:01b8
  0099:017f  LES BX,[BP + -0x4]
  0099:0182  PUSH ES
  0099:0183  PUSH BX
  0099:0184  LES BX,[BP + 0x4]
  0099:0187  PUSH word ptr ES:[BX + 0x6]
  0099:018b  CALLF 0x01e2:0002
  0099:0190  MOV word ptr [BP + 0x4],BX
  0099:0193  MOV word ptr [BP + 0x6],ES
  0099:0196  MOV byte ptr ES:[BX],0x4
  0099:019a  MOV AL,0x0
  0099:019c  MOV byte ptr ES:[BX + 0x5],AL
  0099:01a0  MOV AH,0x0
  0099:01a2  MOV word ptr ES:[BX + 0x3],AX
  0099:01a6  LES SI,[BP + 0x8]
  0099:01a9  MOV AX,word ptr ES:[SI + 0x9]
  0099:01ad  LES BX,[BP + 0x4]
  0099:01b0  MOV word ptr ES:[BX + 0x6],AX
  0099:01b4  MOV word ptr ES:[BX + 0x1],AX
  0099:01b8  MOV AX,0x2
  0099:01bb  MOV SP,BP
  0099:01bd  POP BP
  0099:01be  RET 0x8

FUN_0099_01c1:
  0099:01c1  PUSH BP
  0099:01c2  MOV BP,SP
  0099:01c4  SUB SP,0x6
  0099:01c7  LES AX,[BP + 0xc]
  0099:01ca  PUSH ES
  0099:01cb  PUSH AX
  0099:01cc  MOV BX,AX
  0099:01ce  PUSH word ptr ES:[BX + 0x7]
  0099:01d2  CALLF 0x01e2:0002
  0099:01d7  MOV word ptr [BP + -0x4],BX
  0099:01da  MOV word ptr [BP + -0x2],ES
  0099:01dd  LES SI,[BP + 0xc]
  0099:01e0  MOV AX,word ptr ES:[SI + 0x7]
  0099:01e4  LES BX,[BP + 0x4]
  0099:01e7  MOV word ptr ES:[BX],AX
  0099:01ea  LES BX,[BP + 0x8]
  0099:01ed  MOV CX,word ptr ES:[BX + 0x6]
  0099:01f1  LES SI,[BP + 0xc]
  0099:01f4  ADD word ptr ES:[SI + 0x7],CX
  0099:01f8  INC word ptr ES:[SI + 0xb]
  0099:01fc  LES DX,[BP + 0x8]
  0099:01ff  PUSH ES
  0099:0200  LES AX,[BP + -0x4]
  0099:0203  POP SI
  0099:0204  MOV DI,ES
  0099:0206  CMP SI,DI
  0099:0208  JNZ 0x0099:020c
  0099:020a  CMP DX,AX
  0099:020c  JZ 0x0099:0218
  0099:020e  XCHG DX,SI
  0099:0210  XCHG AX,DI
  0099:0211  PUSH DS
  0099:0212  MOV DX,DS
  0099:0214  CLD
  0099:0215  MOVSB.REP ES:DI,SI
  0099:0217  POP DS
  0099:0218  MOV AX,0x2
  0099:021b  MOV SP,BP
  0099:021d  POP BP
  0099:021e  RET 0xc

FUN_0099_0221:
  0099:0221  PUSH BP
  0099:0222  MOV BP,SP
  0099:0224  SUB SP,0x18
  0099:0227  PUSH word ptr [BP + 0x4]
  0099:022a  LES BX,[BP + 0x6]
  0099:022d  PUSH ES
  0099:022e  PUSH BX
  0099:022f  CALLF 0x0132:0002
  0099:0234  MOV word ptr [BP + -0xc],BX
  0099:0237  MOV word ptr [BP + -0xa],ES
  0099:023a  MOV AX,word ptr ES:[BX + 0x1]
  0099:023e  MOV word ptr [BP + -0xe],AX
  0099:0241  MOV word ptr ES:[BX + 0x7],AX
  0099:0245  MOV word ptr ES:[BX + 0xb],0x0
  0099:024b  MOV word ptr [BP + -0x16],AX
  0099:024e  LES BX,[BP + -0xc]
  0099:0251  MOV AX,word ptr ES:[BX + 0x3]
  0099:0255  DEC AX
  0099:0256  MOV CX,word ptr [BP + -0xe]
  0099:0259  CMP AX,CX
  0099:025b  JA 0x0099:0260
  0099:025d  JMP 0x0099:02ee
  0099:0260  PUSH ES
  0099:0261  PUSH BX
  0099:0262  PUSH CX
  0099:0263  CALLF 0x01e2:0002
  0099:0268  MOV word ptr [BP + -0x4],BX
  0099:026b  MOV word ptr [BP + -0x2],ES
  0099:026e  MOV AX,word ptr ES:[BX + 0x6]
  0099:0272  ADD word ptr [BP + -0xe],AX
  0099:0275  OR AX,AX
  0099:0277  JNZ 0x0099:027e
  0099:0279  MOV AX,0xfe4a
  0099:027c  JMP 0x0099:02ec
  0099:027e  LES BX,[BP + -0x4]
  0099:0281  MOV AX,word ptr ES:[BX + 0x6]
  0099:0285  MOV word ptr [BP + -0x10],AX
  0099:0288  LES BX,[BP + 0x6]
  0099:028b  PUSH ES
  0099:028c  PUSH BX
  0099:028d  LES BX,[BP + -0x4]
  0099:0290  PUSH ES
  0099:0291  PUSH BX
  0099:0292  CALL 0x0099:0002
  0099:0295  MOV word ptr [BP + -0x18],AX
  0099:0298  CMP AX,0x2
  0099:029b  JNZ 0x0099:02fe
  0099:029d  LES BX,[BP + -0x4]
  0099:02a0  MOV AX,word ptr ES:[BX + 0x6]
  0099:02a4  OR AX,AX
  0099:02a6  JZ 0x0099:02e1
  0099:02a8  LES BX,[BP + 0x6]
  0099:02ab  PUSH ES
  0099:02ac  PUSH BX
  0099:02ad  PUSH word ptr [BP + 0x4]
  0099:02b0  PUSH AX
  0099:02b1  LEA AX,[BP + -0x14]
  0099:02b4  PUSH SS
  0099:02b5  PUSH AX
  0099:02b6  CALL 0x0099:00cc
  0099:02b9  RCR AL,0x1
  0099:02bb  JNC 0x0099:02cc
  0099:02bd  LES BX,[BP + -0x14]
  0099:02c0  PUSH ES
  0099:02c1  PUSH BX
  0099:02c2  LES BX,[BP + -0x4]
  0099:02c5  PUSH ES
  0099:02c6  PUSH BX
  0099:02c7  CALL 0x0099:0129
  0099:02ca  JMP 0x0099:02de
  0099:02cc  LES BX,[BP + -0xc]
  0099:02cf  PUSH ES
  0099:02d0  PUSH BX
  0099:02d1  LES BX,[BP + -0x4]
  0099:02d4  PUSH ES
  0099:02d5  PUSH BX
  0099:02d6  LEA AX,[BP + -0x16]
  0099:02d9  PUSH SS
  0099:02da  PUSH AX
  0099:02db  CALL 0x0099:01c1
  0099:02de  MOV word ptr [BP + -0x18],AX
  0099:02e1  MOV AX,word ptr [BP + -0x18]
  0099:02e4  CMP AX,0x2
  0099:02e7  JNZ 0x0099:02ec
  0099:02e9  JMP 0x0099:024e
  0099:02ec  JMP 0x0099:02fe
  0099:02ee  LES BX,[BP + -0xc]
  0099:02f1  MOV AX,word ptr ES:[BX + 0x3]
  0099:02f5  DEC AX
  0099:02f6  CMP AX,word ptr [BP + -0xe]
  0099:02f9  JZ 0x0099:0301
  0099:02fb  MOV AX,0xfe4b
  0099:02fe  JMP 0x0099:038d
  0099:0301  LES BX,[BP + -0xc]
  0099:0304  MOV AX,word ptr ES:[BX + 0x7]
  0099:0308  INC AX
  0099:0309  MOV CX,word ptr ES:[BX + 0x3]
  0099:030d  SUB CX,AX
  0099:030f  MOV word ptr ES:[BX + 0x9],CX
  0099:0313  MOV word ptr ES:[BX + 0x7],0x0
  0099:0319  JZ 0x0099:038a
  0099:031b  LES BX,[BP + -0xc]
  0099:031e  MOV AX,word ptr ES:[BX + 0x9]
  0099:0322  CMP AX,0x12
  0099:0325  JNC 0x0099:034a
  0099:0327  MOV CX,word ptr [BP + -0xc]
  0099:032a  ADD CX,word ptr [BP + -0x16]
  0099:032d  MOV DX,word ptr [BP + -0xa]
  0099:0330  MOV word ptr [BP + -0x4],CX
  0099:0333  MOV word ptr [BP + -0x2],DX
  0099:0336  PUSH DX
  0099:0337  PUSH CX
  0099:0338  PUSH AX
  0099:0339  CALL 0x0099:008a
  0099:033c  MOV word ptr [BP + -0x18],AX
  0099:033f  LES BX,[BP + -0xc]
  0099:0342  MOV word ptr ES:[BX + 0x9],0x0
  0099:0348  JMP 0x0099:038a
  0099:034a  LES AX,[BP + -0xc]
  0099:034d  PUSH ES
  0099:034e  PUSH AX
  0099:034f  MOV BX,AX
  0099:0351  MOV CX,word ptr ES:[BX + 0x9]
  0099:0355  INC CX
  0099:0356  MOV AX,word ptr ES:[BX + 0x3]
  0099:035a  SUB AX,CX
  0099:035c  PUSH AX
  0099:035d  CALLF 0x01e2:0002
  0099:0362  MOV word ptr [BP + -0x4],BX
  0099:0365  MOV word ptr [BP + -0x2],ES
  0099:0368  MOV byte ptr ES:[BX],0x4
  0099:036c  MOV AL,0x0
  0099:036e  MOV byte ptr ES:[BX + 0x5],AL
  0099:0372  MOV AH,0x0
  0099:0374  MOV word ptr ES:[BX + 0x3],AX
  0099:0378  LES SI,[BP + -0xc]
  0099:037b  MOV AX,word ptr ES:[SI + 0x9]
  0099:037f  LES BX,[BP + -0x4]
  0099:0382  MOV word ptr ES:[BX + 0x6],AX
  0099:0386  MOV word ptr ES:[BX + 0x1],AX
  0099:038a  MOV AX,0x2
  0099:038d  MOV SP,BP
  0099:038f  POP BP
  0099:0390  RET 0x6

DEUPDT_28_JAN_84_0393:
  0099:0393  PUSH DS
  0099:0394  MOV DS,word ptr CS:[0x0]
  0099:0399  PUSH BP
  0099:039a  MOV BP,SP
  0099:039c  SUB SP,0x1a
  0099:039f  LES BX,[BP + 0x8]
  0099:03a2  LES AX,ES:[BX + 0x2]
  0099:03a6  MOV word ptr [BP + -0x4],AX
  0099:03a9  MOV word ptr [BP + -0x2],ES
  0099:03ac  LES BX,[BP + 0x8]
  0099:03af  LEA AX,[BX + 0x60]
  0099:03b2  MOV word ptr [BP + -0x8],AX
  0099:03b5  MOV word ptr [BP + -0x6],ES
  0099:03b8  LES BX,[BP + 0x8]
  0099:03bb  LES AX,ES:[BX + 0x60]
  0099:03bf  MOV word ptr [BP + -0xc],AX
  0099:03c2  MOV word ptr [BP + -0xa],ES
  0099:03c5  MOV AX,0x0
  0099:03c8  MOV DX,AX
  0099:03ca  LES BX,[BP + 0x8]
  0099:03cd  MOV word ptr ES:[BX + 0x140],AX
  0099:03d2  MOV word ptr ES:[BX + 0x142],DX
  0099:03d7  LES BX,[BP + -0x8]
  0099:03da  CMP word ptr ES:[BX + 0x8],0x0
  0099:03df  JNZ 0x0099:03e4
  0099:03e1  JMP 0x0099:060d
  0099:03e4  MOV word ptr [BP + -0x16],0x0
  0099:03e9  LES BX,[BP + -0x8]
  0099:03ec  MOV AX,word ptr [BP + -0x16]
  0099:03ef  CMP word ptr ES:[BX + 0x8],AX
  0099:03f3  JBE 0x0099:044a
  0099:03f5  MOV CX,0x5
  0099:03f8  MUL CX
  0099:03fa  MOV SI,AX
  0099:03fc  LES BX,[BP + -0xc]
  0099:03ff  CMP byte ptr ES:[BX + SI],0x2
  0099:0403  JNZ 0x0099:045d
  0099:0405  MOV AX,word ptr [BP + -0x16]
  0099:0408  MOV CX,0x5
  0099:040b  MUL CX
  0099:040d  LES BX,[BP + -0xc]
  0099:0410  MOV SI,AX
  0099:0412  LES BX,ES:[BX + SI + 0x1]
  0099:0416  MOV word ptr [BP + -0x10],BX
  0099:0419  MOV word ptr [BP + -0xe],ES
  0099:041c  CMP byte ptr ES:[BX],0x4
  0099:0420  JNZ 0x0099:0440
  0099:0422  LES AX,[BP + -0x10]
  0099:0425  PUSH ES
  0099:0426  PUSH AX
  0099:0427  MOV BX,AX
  0099:0429  MOV AX,word ptr ES:[BX + 0x3]
  0099:042d  DEC AX
  0099:042e  PUSH AX
  0099:042f  CALLF 0x01e2:0002
  0099:0434  MOV word ptr [BP + -0x14],BX
  0099:0437  MOV word ptr [BP + -0x12],ES
  0099:043a  CMP byte ptr ES:[BX],0x3
  0099:043e  JZ 0x0099:0445
  0099:0440  MOV AX,0xfe4b
  0099:0443  JMP 0x0099:0460
  0099:0445  INC word ptr [BP + -0x16]
  0099:0448  JMP 0x0099:03e9
  0099:044a  MOV AX,word ptr [BP + -0x16]
  0099:044d  MOV CX,0x5
  0099:0450  MUL CX
  0099:0452  MOV SI,AX
  0099:0454  LES BX,[BP + -0xc]
  0099:0457  CMP byte ptr ES:[BX + SI],0x3
  0099:045b  JZ 0x0099:0463
  0099:045d  MOV AX,0xfe4c
  0099:0460  JMP 0x0099:0610
  0099:0463  LES BX,[BP + 0x8]
  0099:0466  PUSH ES
  0099:0467  PUSH BX
  0099:0468  MOV AL,0xff
  0099:046a  PUSH AX
  0099:046b  CALLF 0x0045:021e
  0099:0470  MOV word ptr [BP + -0x18],AX
  0099:0473  CMP AX,0x2
  0099:0476  JL 0x0099:0485
  0099:0478  LES BX,[BP + 0x8]
  0099:047b  PUSH ES
  0099:047c  PUSH BX
  0099:047d  CALLF 0x0031:021b
  0099:0482  MOV word ptr [BP + -0x18],AX
  0099:0485  MOV AX,word ptr [BP + -0x18]
  0099:0488  CMP AX,-0x1
  0099:048b  JLE 0x0099:0460
  0099:048d  MOV word ptr [BP + -0x16],0x0
  0099:0492  MOV word ptr [BP + -0x18],0x2
  0099:0497  LES BX,[BP + -0x8]
  0099:049a  MOV AX,word ptr [BP + -0x16]
  0099:049d  CMP word ptr ES:[BX + 0x8],AX
  0099:04a1  JBE 0x0099:04ba
  0099:04a3  CMP word ptr [BP + -0x18],0x2
  0099:04a7  JNZ 0x0099:04ba
  0099:04a9  LES BX,[BP + 0x8]
  0099:04ac  PUSH ES
  0099:04ad  PUSH BX
  0099:04ae  PUSH AX
  0099:04af  CALL 0x0099:0221
  0099:04b2  MOV word ptr [BP + -0x18],AX
  0099:04b5  INC word ptr [BP + -0x16]
  0099:04b8  JMP 0x0099:0497
  0099:04ba  CMP word ptr [BP + -0x18],0x2
  0099:04be  JZ 0x0099:04c3
  0099:04c0  JMP 0x0099:0552
  0099:04c3  MOV word ptr [BP + -0x16],0x0
  0099:04c8  MOV AX,word ptr [BP + -0x16]
  0099:04cb  MOV CX,0x5
  0099:04ce  MUL CX
  0099:04d0  MOV SI,AX
  0099:04d2  LES BX,[BP + -0xc]
  0099:04d5  CMP byte ptr ES:[BX + SI],0x3
  0099:04d9  JZ 0x0099:0552
  0099:04db  CMP word ptr [BP + -0x18],0x2
  0099:04df  JL 0x0099:0552
  0099:04e1  LES BX,ES:[BX + SI + 0x1]
  0099:04e5  MOV word ptr [BP + -0x10],BX
  0099:04e8  MOV word ptr [BP + -0xe],ES
  0099:04eb  MOV AX,word ptr ES:[BX + 0x9]
  0099:04ef  CMP AX,word ptr ES:[BX + 0x5]
  0099:04f3  JNZ 0x0099:054d
  0099:04f5  PUSH ES
  0099:04f6  PUSH BX
  0099:04f7  CALLF 0x01fa:0090
  0099:04fc  CMP AX,0x2
  0099:04ff  JL 0x0099:0546
  0099:0501  LES BX,[BP + -0x8]
  0099:0504  MOV AX,word ptr ES:[BX + 0x8]
  0099:0508  DEC AX
  0099:0509  MOV word ptr ES:[BX + 0x8],AX
  0099:050d  PUSH AX
  0099:050e  MOV AX,word ptr [BP + -0x16]
  0099:0511  MOV CX,0x5
  0099:0514  MUL CX
  0099:0516  MOV SI,AX
  0099:0518  MOV AX,0x0
  0099:051b  MOV DX,AX
  0099:051d  LES BX,[BP + -0xc]
  0099:0520  MOV word ptr ES:[BX + SI + 0x1],AX
  0099:0524  MOV word ptr ES:[BX + SI + 0x3],DX
  0099:0528  POP AX
  0099:0529  MUL CX
  0099:052b  MOV DI,AX
  0099:052d  PUSH ES
  0099:052e  LES CX,ES:[BX + DI + 0x1]
  0099:0532  PUSH ES
  0099:0533  MOV ES,word ptr [BP + -0x1c]
  0099:0536  MOV word ptr ES:[BX + SI + 0x1],CX
  0099:053a  POP DX
  0099:053b  MOV word ptr ES:[BX + SI + 0x3],DX
  0099:053f  MOV byte ptr ES:[BX + DI],0x3
  0099:0543  POP CX
  0099:0544  JMP 0x0099:04c8
  0099:0546  MOV word ptr [BP + -0x18],0xfeca
  0099:054b  JMP 0x0099:0544
  0099:054d  INC word ptr [BP + -0x16]
  0099:0550  JMP 0x0099:0544
  0099:0552  CMP word ptr [BP + -0x18],0x2
  0099:0556  JL 0x0099:0569
  0099:0558  LES BX,[BP + -0x4]
  0099:055b  CMP byte ptr ES:[BX + 0x1],0x7
  0099:0560  JZ 0x0099:0571
  0099:0562  MOV byte ptr ES:[BX + 0x5],0xff
  0099:0567  JMP 0x0099:0571
  0099:0569  LES BX,[BP + -0x4]
  0099:056c  MOV byte ptr ES:[BX + 0x5],0x0
  0099:0571  LES BX,[BP + 0x8]
  0099:0574  PUSH ES
  0099:0575  PUSH BX
  0099:0576  CALLF 0x0031:00ac
  0099:057b  MOV word ptr [BP + -0x1a],AX
  0099:057e  CMP AX,0x2
  0099:0581  JL 0x0099:0590
  0099:0583  LES BX,[BP + 0x8]
  0099:0586  PUSH ES
  0099:0587  PUSH BX
  0099:0588  CALLF 0x0089:04c0
  0099:058d  MOV word ptr [BP + -0x1a],AX
  0099:0590  MOV AX,word ptr [BP + -0x18]
  0099:0593  CMP AX,-0x1
  0099:0596  JLE 0x0099:0610
  0099:0598  MOV AX,word ptr [BP + -0x1a]
  0099:059b  CMP AX,-0x1
  0099:059e  JLE 0x0099:0610
  0099:05a0  LES BX,[BP + -0x8]
  0099:05a3  MOV AX,word ptr ES:[BX + 0x8]
  0099:05a7  OR AX,AX
  0099:05a9  JZ 0x0099:05fb
  0099:05ab  DEC AX
  0099:05ac  MOV word ptr [BP + -0x16],AX
  0099:05af  MOV CX,0x5
  0099:05b2  MUL CX
  0099:05b4  LES BX,[BP + -0xc]
  0099:05b7  MOV SI,AX
  0099:05b9  LES AX,ES:[BX + SI + 0x1]
  0099:05bd  MOV word ptr [BP + -0x10],AX
  0099:05c0  MOV word ptr [BP + -0xe],ES
  0099:05c3  PUSH ES
  0099:05c4  PUSH AX
  0099:05c5  MOV BX,AX
  0099:05c7  PUSH word ptr ES:[BX + 0x1]
  0099:05cb  CALLF 0x01e2:0002
  0099:05d0  MOV word ptr [BP + -0x14],BX
  0099:05d3  MOV word ptr [BP + -0x12],ES
  0099:05d6  PUSH ES
  0099:05d7  PUSH BX
  0099:05d8  LEA AX,[BP + -0x16]
  0099:05db  PUSH SS
  0099:05dc  PUSH AX
  0099:05dd  LES BX,[BP + 0x8]
  0099:05e0  PUSH ES
  0099:05e1  PUSH BX
  0099:05e2  MOV AL,0x0
  0099:05e4  PUSH AX
  0099:05e5  CALLF 0x0136:0002
  0099:05ea  PUSH ES
  0099:05eb  LES SI,[BP + 0x8]
  0099:05ee  MOV word ptr ES:[SI + 0x140],BX
  0099:05f3  POP DX
  0099:05f4  MOV word ptr ES:[SI + 0x142],DX
  0099:05f9  JMP 0x0099:060d
  0099:05fb  MOV AX,0x0
  0099:05fe  MOV DX,AX
  0099:0600  LES BX,[BP + 0x8]
  0099:0603  MOV word ptr ES:[BX + 0x140],AX
  0099:0608  MOV word ptr ES:[BX + 0x142],DX
  0099:060d  MOV AX,0x2
  0099:0610  MOV SP,BP
  0099:0612  POP BP
  0099:0613  POP DS
  0099:0614  RETF 0x4

FUN_0099_0617:
  0099:0617  PUSH BP
  0099:0618  MOV BP,SP
  0099:061a  SUB SP,0x8
  0099:061d  LEA AX,[BP + -0x4]
  0099:0620  PUSH SS
  0099:0621  PUSH AX
  0099:0622  MOV AX,word ptr [BP + 0x8]
  0099:0625  SHL AX,0x1
  0099:0627  MOV DX,0x0
  0099:062a  PUSH DX
  0099:062b  PUSH AX
  0099:062c  MOV AX,0x0
  0099:062f  PUSH AX
  0099:0630  CALLF 0x01fa:0087
  0099:0635  MOV word ptr [BP + -0x8],AX
  0099:0638  CMP AX,-0x1
  0099:063b  JG 0x0099:0642
  0099:063d  MOV AX,0xfe87
  0099:0640  JMP 0x0099:0683
  0099:0642  MOV CX,word ptr [BP + 0x8]
  0099:0645  SHL CX,0x1
  0099:0647  MOV AL,0x0
  0099:0649  LES DI,[BP + -0x4]
  0099:064c  CLD
  0099:064d  STOSB.REP ES:DI
  0099:064f  MOV word ptr [BP + -0x6],0x0
  0099:0654  MOV AX,word ptr [BP + 0x8]
  0099:0657  DEC AX
  0099:0658  MOV CX,word ptr [BP + -0x6]
  0099:065b  CMP AX,CX
  0099:065d  JC 0x0099:0671
  0099:065f  SHL CX,0x1
  0099:0661  MOV SI,CX
  0099:0663  MOV AX,word ptr [BP + -0x6]
  0099:0666  LES BX,[BP + -0x4]
  0099:0669  MOV word ptr ES:[BX + SI],AX
  0099:066c  INC word ptr [BP + -0x6]
  0099:066f  JNZ 0x0099:0654
  0099:0671  LES AX,[BP + -0x4]
  0099:0674  PUSH ES
  0099:0675  LES BX,[BP + 0x4]
  0099:0678  MOV word ptr ES:[BX],AX
  0099:067b  POP DX
  0099:067c  MOV word ptr ES:[BX + 0x2],DX
  0099:0680  MOV AX,0x2
  0099:0683  MOV SP,BP
  0099:0685  POP BP
  0099:0686  RET 0x6

FUN_0099_0689:
  0099:0689  PUSH BP
  0099:068a  MOV BP,SP
  0099:068c  PUSH CX
  0099:068d  CMP word ptr [BP + 0x4],0x0
  0099:0691  JLE 0x0099:06c1
  0099:0693  MOV AX,word ptr [BP + 0xa]
  0099:0696  MOV word ptr [BP + -0x2],AX
  0099:0699  MOV AX,word ptr [BP + 0x4]
  0099:069c  DEC AX
  0099:069d  MOV CX,word ptr [BP + -0x2]
  0099:06a0  CMP AX,CX
  0099:06a2  JL 0x0099:06c1
  0099:06a4  MOV AX,CX
  0099:06a6  MOV CX,0x1a
  0099:06a9  IMUL CX
  0099:06ab  MOV SI,AX
  0099:06ad  LES BX,[BP + 0x6]
  0099:06b0  CMP word ptr ES:[BX + SI + 0x16],0x0
  0099:06b5  JNZ 0x0099:06bc
  0099:06b7  MOV AX,word ptr [BP + -0x2]
  0099:06ba  JMP 0x0099:06c4
  0099:06bc  INC word ptr [BP + -0x2]
  0099:06bf  JMP 0x0099:0699
  0099:06c1  MOV AX,word ptr [BP + 0x4]
  0099:06c4  MOV SP,BP
  0099:06c6  POP BP
  0099:06c7  RET 0x8

FUN_0099_06ca:
  0099:06ca  PUSH BP
  0099:06cb  MOV BP,SP
  0099:06cd  PUSH CX
  0099:06ce  MOV word ptr [BP + -0x2],0x0
  0099:06d3  MOV AX,word ptr [BP + 0x8]
  0099:06d6  MOV CX,word ptr [BP + -0x2]
  0099:06d9  CMP AX,CX
  0099:06db  JL 0x0099:06fc
  0099:06dd  SUB AX,CX
  0099:06df  MOV DX,0x1a
  0099:06e2  IMUL DX
  0099:06e4  MOV SI,AX
  0099:06e6  LES BX,[BP + 0x4]
  0099:06e9  CMP word ptr ES:[BX + SI + 0x16],0x0
  0099:06ee  JZ 0x0099:06f7
  0099:06f0  MOV AX,word ptr [BP + 0x8]
  0099:06f3  SUB AX,CX
  0099:06f5  JMP 0x0099:06ff
  0099:06f7  INC word ptr [BP + -0x2]
  0099:06fa  JMP 0x0099:06d3
  0099:06fc  MOV AX,0xffff
  0099:06ff  MOV SP,BP
  0099:0701  POP BP
  0099:0702  RET 0x6

FUN_0099_0705:
  0099:0705  PUSH BP
  0099:0706  MOV BP,SP
  0099:0708  SUB SP,0xe
  0099:070b  LES BX,[BP + 0xc]
  0099:070e  LEA AX,[BX + 0x74]
  0099:0711  MOV word ptr [BP + -0x4],AX
  0099:0714  MOV word ptr [BP + -0x2],ES
  0099:0717  LES BX,[BP + 0xc]
  0099:071a  LES AX,ES:[BX + 0x74]
  0099:071e  MOV word ptr [BP + -0x8],AX
  0099:0721  MOV word ptr [BP + -0x6],ES
  0099:0724  MOV word ptr [BP + -0xa],0x0
  0099:0729  LES BX,[BP + -0x4]
  0099:072c  MOV AX,word ptr ES:[BX + 0x8]
  0099:0730  PUSH AX
  0099:0731  DEC AX
  0099:0732  MOV word ptr [BP + -0xc],AX
  0099:0735  POP AX
  0099:0736  LES BX,[BP + 0x4]
  0099:0739  MOV word ptr ES:[BX],AX
  0099:073c  MOV AX,word ptr [BP + -0xa]
  0099:073f  CMP AX,word ptr [BP + -0xc]
  0099:0742  JG 0x0099:07b2
  0099:0744  PUSH AX
  0099:0745  LES BX,[BP + -0x8]
  0099:0748  PUSH ES
  0099:0749  PUSH BX
  0099:074a  LES BX,[BP + -0x4]
  0099:074d  PUSH word ptr ES:[BX + 0x8]
  0099:0751  CALL 0x0099:0689
  0099:0754  MOV word ptr [BP + -0xa],AX
  0099:0757  PUSH word ptr [BP + -0xc]
  0099:075a  LES BX,[BP + -0x8]
  0099:075d  PUSH ES
  0099:075e  PUSH BX
  0099:075f  CALL 0x0099:06ca
  0099:0762  MOV word ptr [BP + -0xc],AX
  0099:0765  MOV CX,word ptr [BP + -0xa]
  0099:0768  CMP CX,AX
  0099:076a  JGE 0x0099:073c
  0099:076c  MOV DX,0x1a
  0099:076f  IMUL DX
  0099:0771  XCHG AX,CX
  0099:0772  PUSH CX
  0099:0773  MOV CX,0x1a
  0099:0776  IMUL CX
  0099:0778  LES BX,[BP + -0x8]
  0099:077b  POP SI
  0099:077c  LEA SI,[BX + SI]
  0099:077e  MOV DI,AX
  0099:0780  PUSH ES
  0099:0781  LES BX,[BP + -0x8]
  0099:0784  LEA DI,[BX + DI]
  0099:0786  PUSH DS
  0099:0787  MOV DS,word ptr [BP + -0x10]
  0099:078a  CLD
  0099:078b  MOVSB.REP ES:DI,SI
  0099:078d  POP DS
  0099:078e  POP CX
  0099:078f  MOV SI,word ptr [BP + -0xc]
  0099:0792  SHL SI,0x1
  0099:0794  MOV AX,word ptr [BP + -0xa]
  0099:0797  LES BX,[BP + 0x8]
  0099:079a  MOV word ptr ES:[BX + SI],AX
  0099:079d  MOV AX,word ptr [BP + -0xc]
  0099:07a0  MOV CX,0x1a
  0099:07a3  IMUL CX
  0099:07a5  MOV SI,AX
  0099:07a7  LES BX,[BP + -0x8]
  0099:07aa  MOV word ptr ES:[BX + SI + 0x16],0x0
  0099:07b0  JMP 0x0099:073c
  0099:07b2  MOV AX,word ptr [BP + -0xc]
  0099:07b5  INC AX
  0099:07b6  CMP AX,word ptr [BP + -0xa]
  0099:07b9  JZ 0x0099:07c9
  0099:07bb  LES BX,[BP + 0xc]
  0099:07be  PUSH ES
  0099:07bf  PUSH BX
  0099:07c0  MOV AX,0xfe61
  0099:07c3  PUSH AX
  0099:07c4  CALLF 0x0182:0002
  0099:07c9  MOV AX,word ptr [BP + -0xa]
  0099:07cc  LES BX,[BP + 0x4]
  0099:07cf  MOV word ptr ES:[BX],AX
  0099:07d2  MOV SP,BP
  0099:07d4  POP BP
  0099:07d5  RET 0xc

FUN_0099_07d8:
  0099:07d8  PUSH BP
  0099:07d9  MOV BP,SP
  0099:07db  SUB SP,0xa
  0099:07de  MOV AX,0x0
  0099:07e1  MOV DX,AX
  0099:07e3  MOV word ptr [BP + -0x6],AX
  0099:07e6  MOV word ptr [BP + -0x4],DX
  0099:07e9  MOV word ptr [BP + -0x2],0x0
  0099:07ee  LES BX,[BP + -0x6]
  0099:07f1  PUSH ES
  0099:07f2  PUSH BX
  0099:07f3  LEA AX,[BP + -0x2]
  0099:07f6  PUSH SS
  0099:07f7  PUSH AX
  0099:07f8  LES BX,[BP + 0xa]
  0099:07fb  PUSH ES
  0099:07fc  PUSH BX
  0099:07fd  PUSH word ptr [BP + 0x4]
  0099:0800  CALLF 0x0136:0002
  0099:0805  MOV word ptr [BP + -0x6],BX
  0099:0808  MOV word ptr [BP + -0x4],ES
  0099:080b  MOV AX,ES
  0099:080d  OR AX,BX
  0099:080f  JZ 0x0099:083d
  0099:0811  LES BX,[BP + -0x6]
  0099:0814  PUSH ES
  0099:0815  PUSH BX
  0099:0816  MOV AX,0x12
  0099:0819  PUSH AX
  0099:081a  CALLF 0x01e2:0002
  0099:081f  MOV word ptr [BP + -0xa],BX
  0099:0822  MOV word ptr [BP + -0x8],ES
  0099:0825  MOV SI,word ptr ES:[BX + 0xe]
  0099:0829  SHL SI,0x1
  0099:082b  PUSH BX
  0099:082c  PUSH ES
  0099:082d  LES BX,[BP + 0x6]
  0099:0830  MOV AX,word ptr ES:[BX + SI]
  0099:0833  POP DI
  0099:0834  POP BX
  0099:0835  MOV DI,ES
  0099:0837  MOV word ptr ES:[BX + 0xe],AX
  0099:083b  JMP 0x0099:07ee
  0099:083d  MOV SP,BP
  0099:083f  POP BP
  0099:0840  RET 0xa

FUN_0099_0843:
  0099:0843  PUSH BP
  0099:0844  MOV BP,SP
  0099:0846  SUB SP,0x36
  0099:0849  CMP byte ptr [BP + 0x4],0xff
  0099:084d  JNZ 0x0099:085d
  0099:084f  LES BX,[BP + 0xa]
  0099:0852  PUSH ES
  0099:0853  PUSH BX
  0099:0854  MOV AX,0xffff
  0099:0857  PUSH AX
  0099:0858  CALLF 0x006f:13d1
  0099:085d  LES BX,[BP + 0xa]
  0099:0860  LEA BX,[BX + 0x74]
  0099:0863  MOV word ptr [BP + -0x10],BX
  0099:0866  MOV word ptr [BP + -0xe],ES
  0099:0869  CMP word ptr ES:[BX + 0x8],0x0
  0099:086e  JNZ 0x0099:0873
  0099:0870  JMP 0x0099:0adb
  0099:0873  LES BX,[BP + 0xa]
  0099:0876  LES AX,ES:[BX + 0x74]
  0099:087a  MOV word ptr [BP + -0x1c],AX
  0099:087d  MOV word ptr [BP + -0x1a],ES
  0099:0880  LES BX,[BP + -0x10]
  0099:0883  MOV AX,word ptr ES:[BX + 0x8]
  0099:0887  MOV word ptr [BP + -0x22],AX
  0099:088a  MOV AX,word ptr ES:[BX + 0xa]
  0099:088e  MOV word ptr [BP + -0x24],AX
  0099:0891  MOV AX,0x0
  0099:0894  MOV DX,AX
  0099:0896  LES SI,[BP + 0xa]
  0099:0899  MOV word ptr ES:[SI + 0x74],AX
  0099:089d  MOV word ptr ES:[SI + 0x76],DX
  0099:08a1  MOV CX,0x0
  0099:08a4  LES BX,[BP + -0x10]
  0099:08a7  MOV word ptr ES:[BX + 0x8],CX
  0099:08ab  MOV word ptr ES:[BX + 0xa],CX
  0099:08af  LES BX,[BP + 0xa]
  0099:08b2  LEA SI,[BX + 0x88]
  0099:08b6  MOV word ptr [BP + -0x8],SI
  0099:08b9  MOV word ptr [BP + -0x6],ES
  0099:08bc  LES BX,[BP + 0xa]
  0099:08bf  LES SI,ES:[BX + 0x88]
  0099:08c4  MOV word ptr [BP + -0x18],SI
  0099:08c7  MOV word ptr [BP + -0x16],ES
  0099:08ca  LES BX,[BP + -0x8]
  0099:08cd  MOV SI,word ptr ES:[BX + 0x8]
  0099:08d1  MOV word ptr [BP + -0x26],SI
  0099:08d4  MOV SI,word ptr ES:[BX + 0xa]
  0099:08d8  MOV word ptr [BP + -0x28],SI
  0099:08db  LES SI,[BP + 0xa]
  0099:08de  MOV word ptr ES:[SI + 0x88],AX
  0099:08e3  MOV word ptr ES:[SI + 0x8a],DX
  0099:08e8  LES BX,[BP + -0x8]
  0099:08eb  MOV word ptr ES:[BX + 0x8],CX
  0099:08ef  MOV word ptr ES:[BX + 0xa],CX
  0099:08f3  LES BX,[BP + 0xa]
  0099:08f6  LES BX,ES:[BX + 0x2]
  0099:08fa  MOV word ptr [BP + -0x4],BX
  0099:08fd  MOV word ptr [BP + -0x2],ES
  0099:0900  MOV byte ptr ES:[BX + 0x6],0xff
  0099:0905  LES BX,[BP + 0x6]
  0099:0908  LES AX,ES:[BX + 0xd]
  0099:090c  MOV word ptr [BP + -0x20],AX
  0099:090f  MOV word ptr [BP + -0x1e],ES
  0099:0912  MOV byte ptr [BP + -0x35],CL
  0099:0915  MOV AX,word ptr [BP + -0x22]
  0099:0918  DEC AX
  0099:0919  MOV CL,byte ptr [BP + -0x35]
  0099:091c  MOV CH,0x0
  0099:091e  CMP AX,CX
  0099:0920  JNC 0x0099:0925
  0099:0922  JMP 0x0099:0ac4
  0099:0925  CMP byte ptr [BP + 0x4],0xff
  0099:0929  JNZ 0x0099:096d
  0099:092b  LES BX,[BP + 0xa]
  0099:092e  PUSH ES
  0099:092f  PUSH BX
  0099:0930  MOV AX,CX
  0099:0932  MOV CL,0x1a
  0099:0934  MUL CL
  0099:0936  MOV SI,AX
  0099:0938  LES BX,[BP + -0x1c]
  0099:093b  LEA DX,[BX + SI + 0x5]
  0099:093e  PUSH ES
  0099:093f  PUSH DX
  0099:0940  LES BX,[BP + -0x1c]
  0099:0943  PUSH word ptr ES:[BX + SI + 0x4]
  0099:0947  LEA AX,[BP + -0x32]
  0099:094a  PUSH SS
  0099:094b  PUSH AX
  0099:094c  CALLF 0x0015:083e
  0099:0951  MOV word ptr [BP + -0x34],AX
  0099:0954  CMP AX,0x2
  0099:0957  JL 0x0099:0972
  0099:0959  LES AX,[BP + -0x20]
  0099:095c  MOV DI,ES
  0099:095e  OR DI,AX
  0099:0960  JZ 0x0099:0972
  0099:0962  MOV BX,AX
  0099:0964  MOV SI,word ptr [BP + -0x32]
  0099:0967  MOV byte ptr ES:[BX + SI],0xff
  0099:096b  JMP 0x0099:0972
  0099:096d  MOV word ptr [BP + -0x34],0xfe93
  0099:0972  CMP word ptr [BP + -0x34],0xfe93
  0099:0977  JNZ 0x0099:09e0
  0099:0979  LES BX,[BP + 0xa]
  0099:097c  PUSH ES
  0099:097d  PUSH BX
  0099:097e  MOV AL,byte ptr [BP + -0x35]
  0099:0981  MOV CL,0x1a
  0099:0983  MUL CL
  0099:0985  MOV SI,AX
  0099:0987  LES BX,[BP + -0x1c]
  0099:098a  LEA DX,[BX + SI + 0x5]
  0099:098d  PUSH ES
  0099:098e  PUSH DX
  0099:098f  LES BX,[BP + -0x1c]
  0099:0992  PUSH word ptr ES:[BX + SI + 0x4]
  0099:0996  LEA DX,[BP + -0x32]
  0099:0999  PUSH SS
  0099:099a  PUSH DX
  0099:099b  PUSH word ptr ES:[BX + SI + 0x18]
  0099:099f  LEA AX,[BP + -0x30]
  0099:09a2  PUSH SS
  0099:09a3  PUSH AX
  0099:09a4  CALLF 0x0015:021c
  0099:09a9  MOV word ptr [BP + -0x34],AX
  0099:09ac  MOV AL,byte ptr [BP + -0x35]
  0099:09af  MOV CL,0x1a
  0099:09b1  MUL CL
  0099:09b3  MOV SI,AX
  0099:09b5  LES BX,[BP + -0x1c]
  0099:09b8  MOV AX,word ptr ES:[BX + SI]
  0099:09bb  MOV DX,0x8
  0099:09be  MUL DX
  0099:09c0  MOV DI,AX
  0099:09c2  LES BX,[BP + -0x18]
  0099:09c5  LES BX,ES:[BX + DI]
  0099:09c8  PUSH ES
  0099:09c9  PUSH BX
  0099:09ca  LES BX,[BP + -0x1c]
  0099:09cd  PUSH word ptr ES:[BX + SI + 0x2]
  0099:09d1  CALLF 0x01e2:0002
  0099:09d6  MOV word ptr [BP + -0x2c],BX
  0099:09d9  MOV word ptr [BP + -0x2a],ES
  0099:09dc  CMP word ptr [BP + -0x34],0x2
  0099:09e0  JNZ 0x0099:0a00
  0099:09e2  MOV AL,byte ptr [BP + -0x35]
  0099:09e5  MOV CL,0x1a
  0099:09e7  MUL CL
  0099:09e9  PUSH BX
  0099:09ea  PUSH ES
  0099:09eb  LES BX,[BP + -0x1c]
  0099:09ee  MOV SI,AX
  0099:09f0  MOV CX,word ptr ES:[BX + SI + 0x18]
  0099:09f4  POP BX
  0099:09f5  POP SI
  0099:09f6  LES DI,[BP + -0x30]
  0099:09f9  PUSH DS
  0099:09fa  MOV BX,DS
  0099:09fc  CLD
  0099:09fd  MOVSB.REP ES:DI,SI
  0099:09ff  POP DS
  0099:0a00  MOV AX,word ptr [BP + -0x34]
  0099:0a03  CMP AX,-0x1
  0099:0a06  JG 0x0099:0a79
  0099:0a08  CMP AX,0xfe93
  0099:0a0b  JZ 0x0099:0a79
  0099:0a0d  LES AX,[BP + 0xa]
  0099:0a10  PUSH ES
  0099:0a11  PUSH AX
  0099:0a12  MOV BX,AX
  0099:0a14  LES DI,ES:[BX + 0x74]
  0099:0a18  PUSH ES
  0099:0a19  PUSH DI
  0099:0a1a  MOV ES,word ptr [BP + -0x38]
  0099:0a1d  LES DI,ES:[BX + 0x88]
  0099:0a22  PUSH ES
  0099:0a23  PUSH DI
  0099:0a24  LES BX,[BP + -0x8]
  0099:0a27  PUSH word ptr ES:[BX + 0x8]
  0099:0a2b  CALLF 0x0015:03ba
  0099:0a30  LES AX,[BP + -0x18]
  0099:0a33  PUSH ES
  0099:0a34  LES BX,[BP + 0xa]
  0099:0a37  MOV word ptr ES:[BX + 0x88],AX
  0099:0a3c  POP DX
  0099:0a3d  MOV word ptr ES:[BX + 0x8a],DX
  0099:0a42  MOV AX,word ptr [BP + -0x26]
  0099:0a45  LES SI,[BP + -0x8]
  0099:0a48  MOV word ptr ES:[SI + 0x8],AX
  0099:0a4c  MOV AX,word ptr [BP + -0x28]
  0099:0a4f  MOV word ptr ES:[SI + 0xa],AX
  0099:0a53  LES AX,[BP + -0x1c]
  0099:0a56  PUSH ES
  0099:0a57  LES BX,[BP + 0xa]
  0099:0a5a  MOV word ptr ES:[BX + 0x74],AX
  0099:0a5e  POP DX
  0099:0a5f  MOV word ptr ES:[BX + 0x76],DX
  0099:0a63  MOV AX,word ptr [BP + -0x22]
  0099:0a66  LES BX,[BP + -0x10]
  0099:0a69  MOV word ptr ES:[BX + 0x8],AX
  0099:0a6d  MOV AX,word ptr [BP + -0x24]
  0099:0a70  MOV word ptr ES:[BX + 0xa],AX
  0099:0a74  MOV AX,word ptr [BP + -0x34]
  0099:0a77  JMP 0x0099:0ade
  0099:0a79  LES BX,[BP + 0xa]
  0099:0a7c  LES BX,ES:[BX + 0x74]
  0099:0a80  MOV word ptr [BP + -0x14],BX
  0099:0a83  MOV word ptr [BP + -0x12],ES
  0099:0a86  MOV AL,byte ptr [BP + -0x35]
  0099:0a89  MOV CL,0x1a
  0099:0a8b  MUL CL
  0099:0a8d  LES SI,[BP + -0x10]
  0099:0a90  PUSH AX
  0099:0a91  MOV AX,word ptr ES:[SI + 0x8]
  0099:0a95  DEC AX
  0099:0a96  MOV CH,0x0
  0099:0a98  MUL CX
  0099:0a9a  LES BX,[BP + -0x1c]
  0099:0a9d  POP SI
  0099:0a9e  MOV CX,word ptr ES:[BX + SI + 0x16]
  0099:0aa2  MOV DI,AX
  0099:0aa4  LES BX,[BP + -0x14]
  0099:0aa7  MOV word ptr ES:[BX + DI + 0x16],CX
  0099:0aab  PUSH BX
  0099:0aac  PUSH ES
  0099:0aad  LES BX,[BP + -0x1c]
  0099:0ab0  MOV CL,byte ptr ES:[BX + SI + 0x14]
  0099:0ab4  POP SI
  0099:0ab5  POP BX
  0099:0ab6  MOV SI,ES
  0099:0ab8  MOV byte ptr ES:[BX + DI + 0x14],CL
  0099:0abc  INC byte ptr [BP + -0x35]
  0099:0abf  JZ 0x0099:0ac4
  0099:0ac1  JMP 0x0099:0915
  0099:0ac4  LES BX,[BP + 0xa]
  0099:0ac7  PUSH ES
  0099:0ac8  PUSH BX
  0099:0ac9  LES BX,[BP + -0x1c]
  0099:0acc  PUSH ES
  0099:0acd  PUSH BX
  0099:0ace  LES BX,[BP + -0x18]
  0099:0ad1  PUSH ES
  0099:0ad2  PUSH BX
  0099:0ad3  PUSH word ptr [BP + -0x26]
  0099:0ad6  CALLF 0x0015:03ba
  0099:0adb  MOV AX,0x2
  0099:0ade  MOV SP,BP
  0099:0ae0  POP BP
  0099:0ae1  RET 0xa

FUN_0099_0ae4:
  0099:0ae4  PUSH BP
  0099:0ae5  MOV BP,SP
  0099:0ae7  SUB SP,0xc
  0099:0aea  LES BX,[BP + 0x8]
  0099:0aed  LEA BX,[BX + 0x74]
  0099:0af0  MOV word ptr [BP + -0x4],BX
  0099:0af3  MOV word ptr [BP + -0x2],ES
  0099:0af6  CMP word ptr ES:[BX + 0x8],0x0
  0099:0afb  JNZ 0x0099:0b00
  0099:0afd  JMP 0x0099:0bb4
  0099:0b00  LES BX,[BP + 0x8]
  0099:0b03  PUSH ES
  0099:0b04  PUSH BX
  0099:0b05  CALLF 0x00fc:0002
  0099:0b0a  MOV word ptr [BP + -0xc],AX
  0099:0b0d  CMP AX,-0x1
  0099:0b10  JLE 0x0099:0b7a
  0099:0b12  LES BX,[BP + -0x4]
  0099:0b15  PUSH word ptr ES:[BX + 0x8]
  0099:0b19  LEA AX,[BP + -0x8]
  0099:0b1c  PUSH SS
  0099:0b1d  PUSH AX
  0099:0b1e  CALL 0x0099:0617
  0099:0b21  MOV word ptr [BP + -0xc],AX
  0099:0b24  CMP AX,-0x1
  0099:0b27  JLE 0x0099:0b10
  0099:0b29  LES BX,[BP + 0x8]
  0099:0b2c  PUSH ES
  0099:0b2d  PUSH BX
  0099:0b2e  LES BX,[BP + -0x8]
  0099:0b31  PUSH ES
  0099:0b32  PUSH BX
  0099:0b33  LEA AX,[BP + -0xa]
  0099:0b36  PUSH SS
  0099:0b37  PUSH AX
  0099:0b38  CALL 0x0099:0705
  0099:0b3b  MOV AX,word ptr [BP + -0xa]
  0099:0b3e  LES BX,[BP + -0x4]
  0099:0b41  MOV word ptr ES:[BX + 0x8],AX
  0099:0b45  LES BX,[BP + 0x8]
  0099:0b48  PUSH ES
  0099:0b49  PUSH BX
  0099:0b4a  LES BX,[BP + -0x8]
  0099:0b4d  PUSH ES
  0099:0b4e  PUSH BX
  0099:0b4f  MOV AL,0x2
  0099:0b51  PUSH AX
  0099:0b52  CALL 0x0099:07d8
  0099:0b55  LES BX,[BP + 0x8]
  0099:0b58  PUSH ES
  0099:0b59  PUSH BX
  0099:0b5a  LES BX,[BP + -0x8]
  0099:0b5d  PUSH ES
  0099:0b5e  PUSH BX
  0099:0b5f  MOV AL,0x5
  0099:0b61  PUSH AX
  0099:0b62  CALL 0x0099:07d8
  0099:0b65  LES BX,[BP + -0x8]
  0099:0b68  PUSH ES
  0099:0b69  PUSH BX
  0099:0b6a  CALLF 0x01fa:0090
  0099:0b6f  MOV word ptr [BP + -0xc],AX
  0099:0b72  CMP AX,-0x1
  0099:0b75  JG 0x0099:0b7c
  0099:0b77  MOV AX,0xfeca
  0099:0b7a  JMP 0x0099:0bb7
  0099:0b7c  LES BX,[BP + 0x8]
  0099:0b7f  PUSH ES
  0099:0b80  PUSH BX
  0099:0b81  LES BX,[BP + 0x4]
  0099:0b84  PUSH ES
  0099:0b85  PUSH BX
  0099:0b86  MOV AL,0x0
  0099:0b88  PUSH AX
  0099:0b89  CALL 0x0099:0843
  0099:0b8c  MOV word ptr [BP + -0xc],AX
  0099:0b8f  CMP AX,-0x1
  0099:0b92  JLE 0x0099:0bb7
  0099:0b94  LES BX,[BP + 0x8]
  0099:0b97  PUSH ES
  0099:0b98  PUSH BX
  0099:0b99  MOV AL,0xb
  0099:0b9b  PUSH AX
  0099:0b9c  CALLF 0x005f:06c8
  0099:0ba1  MOV word ptr [BP + -0xc],AX
  0099:0ba4  CMP AX,-0x1
  0099:0ba7  JG 0x0099:0bb4
  0099:0ba9  LES BX,[BP + 0x8]
  0099:0bac  PUSH ES
  0099:0bad  PUSH BX
  0099:0bae  PUSH AX
  0099:0baf  CALLF 0x0182:0002
  0099:0bb4  MOV AX,0x2
  0099:0bb7  MOV SP,BP
  0099:0bb9  POP BP
  0099:0bba  RET 0x8

FUN_0099_0bbd:
  0099:0bbd  PUSH BP
  0099:0bbe  MOV BP,SP
  0099:0bc0  SUB SP,0x1c
  0099:0bc3  CMP word ptr [BP + 0x8],0x0
  0099:0bc7  JZ 0x0099:0c3c
  0099:0bc9  LES BX,[BP + 0xe]
  0099:0bcc  LES AX,ES:[BX + 0x74]
  0099:0bd0  MOV word ptr [BP + -0x12],AX
  0099:0bd3  MOV word ptr [BP + -0x10],ES
  0099:0bd6  LES BX,[BP + 0xe]
  0099:0bd9  LEA BX,[BX + 0x74]
  0099:0bdc  MOV word ptr [BP + -0x16],BX
  0099:0bdf  MOV word ptr [BP + -0x14],ES
  0099:0be2  LES SI,[BP + -0x12]
  0099:0be5  LEA AX,[SI + 0x5]
  0099:0be8  MOV word ptr [BP + -0xe],AX
  0099:0beb  MOV word ptr [BP + -0xc],ES
  0099:0bee  MOV word ptr [BP + -0xa],0xf
  0099:0bf3  MOV word ptr [BP + -0x8],0x1a
  0099:0bf8  LES BX,[BP + -0x16]
  0099:0bfb  MOV AX,word ptr ES:[BX + 0x8]
  0099:0bff  MOV word ptr [BP + -0x6],AX
  0099:0c02  MOV AX,word ptr ES:[BX + 0xa]
  0099:0c06  MOV word ptr [BP + -0x4],AX
  0099:0c09  LES BX,[BP + 0x4]
  0099:0c0c  MOV AX,word ptr ES:[BX]
  0099:0c0f  MOV word ptr [BP + -0x2],AX
  0099:0c12  LEA AX,[BP + -0xe]
  0099:0c15  PUSH SS
  0099:0c16  PUSH AX
  0099:0c17  LES BX,[BP + 0xa]
  0099:0c1a  PUSH ES
  0099:0c1b  PUSH BX
  0099:0c1c  MOV AX,word ptr [BP + 0x8]
  0099:0c1f  PUSH AX
  0099:0c20  PUSH AX
  0099:0c21  LEA AX,[BP + -0x1a]
  0099:0c24  PUSH SS
  0099:0c25  PUSH AX
  0099:0c26  CALLF 0x01f9:0090
  0099:0c2b  MOV word ptr [BP + -0x1c],AX
  0099:0c2e  MOV CX,word ptr [BP + -0x2]
  0099:0c31  LES BX,[BP + 0x4]
  0099:0c34  MOV word ptr ES:[BX],CX
  0099:0c37  CMP AX,0x2
  0099:0c3a  JGE 0x0099:0c3f
  0099:0c3c  MOV AX,0xfef9
  0099:0c3f  MOV SP,BP
  0099:0c41  POP BP
  0099:0c42  RET 0xe

FUN_0099_0c45:
  0099:0c45  PUSH BP
  0099:0c46  MOV BP,SP
  0099:0c48  LES BX,[BP + 0x4]
  0099:0c4b  MOV byte ptr ES:[BX],0x4
  0099:0c4f  LES SI,[BP + 0x8]
  0099:0c52  CMP byte ptr ES:[SI],0x52
  0099:0c56  JNZ 0x0099:0c61
  0099:0c58  LES BX,[BP + 0x4]
  0099:0c5b  MOV byte ptr ES:[BX],0x0
  0099:0c5f  JMP 0x0099:0c95
  0099:0c61  LES BX,[BP + 0x8]
  0099:0c64  CMP byte ptr ES:[BX],0x4c
  0099:0c68  JNZ 0x0099:0c73
  0099:0c6a  LES BX,[BP + 0x4]
  0099:0c6d  MOV byte ptr ES:[BX],0x1
  0099:0c71  JMP 0x0099:0c95
  0099:0c73  LES BX,[BP + 0x8]
  0099:0c76  CMP byte ptr ES:[BX],0x55
  0099:0c7a  JNZ 0x0099:0c85
  0099:0c7c  LES BX,[BP + 0x4]
  0099:0c7f  MOV byte ptr ES:[BX],0x2
  0099:0c83  JMP 0x0099:0c95
  0099:0c85  LES BX,[BP + 0x8]
  0099:0c88  CMP byte ptr ES:[BX],0x44
  0099:0c8c  JNZ 0x0099:0c95
  0099:0c8e  LES BX,[BP + 0x4]
  0099:0c91  MOV byte ptr ES:[BX],0x3
  0099:0c95  POP BP
  0099:0c96  RET 0x8

FUN_0099_0c99:
  0099:0c99  PUSH BP
  0099:0c9a  MOV BP,SP
  0099:0c9c  SUB SP,0x2e
  0099:0c9f  LES BX,[BP + 0x12]
  0099:0ca2  LES AX,ES:[BX + 0x74]
  0099:0ca6  MOV word ptr [BP + -0x8],AX
  0099:0ca9  MOV word ptr [BP + -0x6],ES
  0099:0cac  LES BX,[BP + 0x12]
  0099:0caf  LES AX,ES:[BX + 0x2]
  0099:0cb3  MOV word ptr [BP + -0x4],AX
  0099:0cb6  MOV word ptr [BP + -0x2],ES
  0099:0cb9  MOV AX,word ptr [BP + 0x6]
  0099:0cbc  LES BX,[BP + 0xe]
  0099:0cbf  MOV word ptr ES:[BX + 0x30],AX
  0099:0cc3  LES BX,[BP + 0x12]
  0099:0cc6  PUSH ES
  0099:0cc7  PUSH BX
  0099:0cc8  PUSH AX
  0099:0cc9  CALLF 0x006f:13d1
  0099:0cce  LES BX,[BP + 0x12]
  0099:0cd1  PUSH ES
  0099:0cd2  PUSH BX
  0099:0cd3  PUSH word ptr [BP + 0x6]
  0099:0cd6  CALLF 0x00fa:0002
  0099:0cdb  MOV word ptr [BP + -0x10],BX
  0099:0cde  MOV word ptr [BP + -0xe],ES
  0099:0ce1  LEA AX,[BP + -0x14]
  0099:0ce4  PUSH SS
  0099:0ce5  PUSH AX
  0099:0ce6  MOV AX,word ptr ES:[BX + 0x4]
  0099:0cea  MOV CX,0x13
  0099:0ced  MUL CX
  0099:0cef  ADD AX,0xc
  0099:0cf2  PUSH AX
  0099:0cf3  MOV AX,word ptr ES:[BX + 0x6]
  0099:0cf7  MOV CX,0x3
  0099:0cfa  MUL CX
  0099:0cfc  POP CX
  0099:0cfd  ADD AX,CX
  0099:0cff  MOV DX,0x0
  0099:0d02  PUSH DX
  0099:0d03  PUSH AX
  0099:0d04  MOV AX,0x0
  0099:0d07  PUSH AX
  0099:0d08  CALLF 0x01fa:0087
  0099:0d0d  MOV word ptr [BP + -0x2c],AX
  0099:0d10  CMP AX,-0x1
  0099:0d13  JG 0x0099:0d18
  0099:0d15  JMP 0x0099:0ff5
  0099:0d18  LES SI,[BP + -0x10]
  0099:0d1b  MOV AX,word ptr ES:[SI + 0x4]
  0099:0d1f  MOV CX,0x13
  0099:0d22  MUL CX
  0099:0d24  ADD AX,0xc
  0099:0d27  PUSH AX
  0099:0d28  MOV AX,word ptr ES:[SI + 0x6]
  0099:0d2c  MOV CX,0x3
  0099:0d2f  MUL CX
  0099:0d31  POP CX
  0099:0d32  ADD CX,AX
  0099:0d34  PUSH ES
  0099:0d35  LES DI,[BP + -0x14]
  0099:0d38  PUSH DS
  0099:0d39  MOV DS,word ptr [BP + -0x30]
  0099:0d3c  CLD
  0099:0d3d  MOVSB.REP ES:DI,SI
  0099:0d3f  POP DS
  0099:0d40  POP CX
  0099:0d41  LES BX,[BP + 0x12]
  0099:0d44  PUSH ES
  0099:0d45  PUSH BX
  0099:0d46  LES BX,[BP + 0xa]
  0099:0d49  PUSH ES
  0099:0d4a  PUSH BX
  0099:0d4b  MOV AL,byte ptr [BP + 0x8]
  0099:0d4e  MOV AH,0x0
  0099:0d50  PUSH AX
  0099:0d51  PUSH word ptr [BP + 0x6]
  0099:0d54  CALLF 0x0015:0864
  0099:0d59  MOV word ptr [BP + -0x2c],AX
  0099:0d5c  CMP AX,0xfe93
  0099:0d5f  JNZ 0x0099:0ddf
  0099:0d61  CMP byte ptr [BP + 0x4],0xff
  0099:0d65  JNZ 0x0099:0ddf
  0099:0d67  LES BX,[BP + 0xa]
  0099:0d6a  PUSH ES
  0099:0d6b  PUSH BX
  0099:0d6c  LEA AX,[BP + -0x2e]
  0099:0d6f  PUSH SS
  0099:0d70  PUSH AX
  0099:0d71  CALL 0x0099:0c45
  0099:0d74  CMP byte ptr [BP + -0x2e],0x3
  0099:0d78  JA 0x0099:0dd9
  0099:0d7a  MOV AL,byte ptr [BP + 0x8]
  0099:0d7d  CMP AL,0x1
  0099:0d7f  JBE 0x0099:0dd9
  0099:0d81  MOV CL,byte ptr [0xda]
  0099:0d85  LES BX,[BP + 0xa]
  0099:0d88  MOV byte ptr ES:[BX],CL
  0099:0d8b  LES BX,[BP + 0x12]
  0099:0d8e  PUSH ES
  0099:0d8f  PUSH BX
  0099:0d90  LES BX,[BP + 0xa]
  0099:0d93  PUSH ES
  0099:0d94  PUSH BX
  0099:0d95  MOV AH,0x0
  0099:0d97  PUSH AX
  0099:0d98  PUSH word ptr [BP + 0x6]
  0099:0d9b  CALLF 0x0015:0864
  0099:0da0  MOV word ptr [BP + -0x2c],AX
  0099:0da3  CMP AX,-0x1
  0099:0da6  JLE 0x0099:0ddc
  0099:0da8  MOV AX,word ptr [BP + 0x6]
  0099:0dab  MOV CX,0x1a
  0099:0dae  MUL CX
  0099:0db0  MOV CL,byte ptr [0xda]
  0099:0db4  MOV SI,AX
  0099:0db6  LES BX,[BP + -0x8]
  0099:0db9  MOV byte ptr ES:[BX + SI + 0x5],CL
  0099:0dbd  MOV AL,byte ptr [BP + -0x2e]
  0099:0dc0  MOV CL,0x8
  0099:0dc2  MUL CL
  0099:0dc4  MOV BL,byte ptr ES:[BX + SI + 0x14]
  0099:0dc8  MOV BH,0x0
  0099:0dca  ADD BX,AX
  0099:0dcc  MOV AL,byte ptr [BX + 0xba]
  0099:0dd0  LES BX,[BP + -0x8]
  0099:0dd3  MOV byte ptr ES:[BX + SI + 0x14],AL
  0099:0dd7  JMP 0x0099:0de7
  0099:0dd9  MOV AX,word ptr [BP + -0x2c]
  0099:0ddc  JMP 0x0099:0ff5
  0099:0ddf  MOV AX,word ptr [BP + -0x2c]
  0099:0de2  CMP AX,-0x1
  0099:0de5  JLE 0x0099:0ddc
  0099:0de7  MOV AX,word ptr [BP + 0x6]
  0099:0dea  MOV CX,0x1a
  0099:0ded  MUL CX
  0099:0def  LES BX,[BP + -0x8]
  0099:0df2  MOV SI,AX
  0099:0df4  MOV DL,byte ptr ES:[BX + SI + 0x14]
  0099:0df8  OR DL,DL
  0099:0dfa  JZ 0x0099:0e14
  0099:0dfc  LES BX,[BP + 0x12]
  0099:0dff  PUSH ES
  0099:0e00  PUSH BX
  0099:0e01  MOV AX,word ptr [BP + 0x6]
  0099:0e04  PUSH AX
  0099:0e05  MOV BL,0xff
  0099:0e07  PUSH BX
  0099:0e08  MOV BL,0x0
  0099:0e0a  PUSH BX
  0099:0e0b  PUSH DX
  0099:0e0c  CALLF 0x01a2:1111
  0099:0e11  MOV word ptr [BP + -0x2c],AX
  0099:0e14  MOV AX,word ptr [BP + -0x2c]
  0099:0e17  CMP AX,-0x1
  0099:0e1a  JLE 0x0099:0ddc
  0099:0e1c  LES BX,[BP + -0x4]
  0099:0e1f  MOV byte ptr ES:[BX + 0x6],0xff
  0099:0e24  LES BX,[BP + 0xe]
  0099:0e27  LEA AX,[BX + 0x2c]
  0099:0e2a  PUSH ES
  0099:0e2b  PUSH AX
  0099:0e2c  LES BX,[BP + -0x14]
  0099:0e2f  MOV AX,word ptr ES:[BX + 0x4]
  0099:0e33  SHL AX,0x1
  0099:0e35  MOV DX,0x0
  0099:0e38  PUSH DX
  0099:0e39  PUSH AX
  0099:0e3a  MOV AX,0x0
  0099:0e3d  PUSH AX
  0099:0e3e  CALLF 0x01fa:0087
  0099:0e43  MOV word ptr [BP + -0x2c],AX
  0099:0e46  CMP AX,-0x1
  0099:0e49  JLE 0x0099:0ddc
  0099:0e4b  LES BX,[BP + -0x14]
  0099:0e4e  MOV CX,word ptr ES:[BX + 0x4]
  0099:0e52  LES BX,[BP + 0xe]
  0099:0e55  LES DI,ES:[BX + 0x2c]
  0099:0e59  MOV AX,0xffff
  0099:0e5c  CLD
  0099:0e5d  STOSW.REP ES:DI
  0099:0e5f  LES BX,[BP + 0xe]
  0099:0e62  LES AX,ES:[BX + 0x2c]
  0099:0e66  MOV word ptr [BP + -0x24],AX
  0099:0e69  MOV word ptr [BP + -0x22],ES
  0099:0e6c  LES BX,[BP + 0x12]
  0099:0e6f  PUSH ES
  0099:0e70  PUSH BX
  0099:0e71  PUSH word ptr [BP + 0x6]
  0099:0e74  CALLF 0x00fa:0002
  0099:0e79  MOV word ptr [BP + -0x10],BX
  0099:0e7c  MOV word ptr [BP + -0xe],ES
  0099:0e7f  PUSH ES
  0099:0e80  PUSH BX
  0099:0e81  MOV AX,0xc
  0099:0e84  PUSH AX
  0099:0e85  CALLF 0x01e2:0002
  0099:0e8a  MOV word ptr [BP + -0x20],BX
  0099:0e8d  MOV word ptr [BP + -0x1e],ES
  0099:0e90  LES BX,[BP + -0x10]
  0099:0e93  CMP word ptr ES:[BX + 0x4],0x0
  0099:0e98  JNZ 0x0099:0e9d
  0099:0e9a  JMP 0x0099:0fc9
  0099:0e9d  MOV word ptr [BP + -0x28],0x0
  0099:0ea2  LES BX,[BP + -0x10]
  0099:0ea5  MOV AX,word ptr ES:[BX + 0x4]
  0099:0ea9  DEC AX
  0099:0eaa  CMP AX,word ptr [BP + -0x28]
  0099:0ead  JNC 0x0099:0eb2
  0099:0eaf  JMP 0x0099:0fc9
  0099:0eb2  MOV AL,0x0
  0099:0eb4  MOV byte ptr [BP + -0x2d],AL
  0099:0eb7  MOV AH,0x0
  0099:0eb9  MOV word ptr [BP + -0x26],AX
  0099:0ebc  LES BX,[BP + -0x14]
  0099:0ebf  PUSH ES
  0099:0ec0  PUSH BX
  0099:0ec1  MOV AX,0xc
  0099:0ec4  PUSH AX
  0099:0ec5  CALLF 0x01e2:0002
  0099:0eca  MOV word ptr [BP + -0x1c],BX
  0099:0ecd  MOV word ptr [BP + -0x1a],ES
  0099:0ed0  LES BX,[BP + -0x14]
  0099:0ed3  MOV AX,word ptr [BP + -0x26]
  0099:0ed6  CMP word ptr ES:[BX + 0x4],AX
  0099:0eda  JBE 0x0099:0f35
  0099:0edc  MOV CL,byte ptr [BP + -0x2d]
  0099:0edf  RCR CL,0x1
  0099:0ee1  JC 0x0099:0f35
  0099:0ee3  LES BX,[BP + -0x1c]
  0099:0ee6  LEA SI,[BX + 0x6]
  0099:0ee9  PUSH ES
  0099:0eea  LES BX,[BP + -0x20]
  0099:0eed  LEA DI,[BX + 0x6]
  0099:0ef0  MOV CX,0x8
  0099:0ef3  PUSH DS
  0099:0ef4  MOV DS,word ptr [BP + -0x30]
  0099:0ef7  CLD
  0099:0ef8  MOV DX,CX
  0099:0efa  JCXZ 0x0099:0f02
  0099:0efc  CMPSB.REPE ES:DI,SI
  0099:0efe  JZ 0x0099:0ef8
  0099:0f00  SUB DX,CX
  0099:0f02  DEC DX
  0099:0f03  POP DS
  0099:0f04  MOV CX,0xffff
  0099:0f07  CMP DX,CX
  0099:0f09  MOV DL,0xff
  0099:0f0b  JZ 0x0099:0f0e
  0099:0f0d  INC DX
  0099:0f0e  MOV byte ptr [BP + -0x2d],DL
  0099:0f11  RCR DL,0x1
  0099:0f13  POP DI
  0099:0f14  JNC 0x0099:0f28
  0099:0f16  SHL AX,0x1
  0099:0f18  MOV SI,AX
  0099:0f1a  LES BX,[BP + -0x24]
  0099:0f1d  CMP word ptr ES:[BX + SI],CX
  0099:0f20  JNZ 0x0099:0f28
  0099:0f22  MOV AX,word ptr [BP + -0x28]
  0099:0f25  MOV word ptr ES:[BX + SI],AX
  0099:0f28  INC word ptr [BP + -0x26]
  0099:0f2b  LES BX,[BP + -0x1c]
  0099:0f2e  PUSH ES
  0099:0f2f  PUSH BX
  0099:0f30  MOV AX,0x13
  0099:0f33  JMP 0x0099:0ec4
  0099:0f35  MOV word ptr [BP + -0x26],0x0
  0099:0f3a  LES BX,[BP + -0x14]
  0099:0f3d  PUSH ES
  0099:0f3e  PUSH BX
  0099:0f3f  MOV AX,0xc
  0099:0f42  PUSH AX
  0099:0f43  CALLF 0x01e2:0002
  0099:0f48  MOV word ptr [BP + -0x1c],BX
  0099:0f4b  MOV word ptr [BP + -0x1a],ES
  0099:0f4e  LES BX,[BP + -0x14]
  0099:0f51  MOV AX,word ptr [BP + -0x26]
  0099:0f54  CMP word ptr ES:[BX + 0x4],AX
  0099:0f58  JBE 0x0099:0fad
  0099:0f5a  MOV CL,byte ptr [BP + -0x2d]
  0099:0f5d  RCR CL,0x1
  0099:0f5f  JC 0x0099:0fad
  0099:0f61  LES BX,[BP + -0x1c]
  0099:0f64  MOV CX,word ptr ES:[BX]
  0099:0f67  LES SI,[BP + -0x20]
  0099:0f6a  CMP CX,word ptr ES:[SI]
  0099:0f6d  MOV CL,0xff
  0099:0f6f  JZ 0x0099:0f72
  0099:0f71  INC CX
  0099:0f72  PUSH ES
  0099:0f73  LES BX,[BP + -0x1c]
  0099:0f76  MOV DX,word ptr ES:[BX + 0x2]
  0099:0f7a  POP ES
  0099:0f7b  CMP DX,word ptr ES:[SI + 0x2]
  0099:0f7f  MOV DL,0xff
  0099:0f81  JZ 0x0099:0f84
  0099:0f83  INC DX
  0099:0f84  AND CL,DL
  0099:0f86  MOV byte ptr [BP + -0x2d],CL
  0099:0f89  RCR CL,0x1
  0099:0f8b  JNC 0x0099:0fa0
  0099:0f8d  SHL AX,0x1
  0099:0f8f  MOV SI,AX
  0099:0f91  LES BX,[BP + -0x24]
  0099:0f94  CMP word ptr ES:[BX + SI],-0x1
  0099:0f98  JNZ 0x0099:0fa0
  0099:0f9a  MOV AX,word ptr [BP + -0x28]
  0099:0f9d  MOV word ptr ES:[BX + SI],AX
  0099:0fa0  INC word ptr [BP + -0x26]
  0099:0fa3  LES BX,[BP + -0x1c]
  0099:0fa6  PUSH ES
  0099:0fa7  PUSH BX
  0099:0fa8  MOV AX,0x13
  0099:0fab  JMP 0x0099:0f42
  0099:0fad  LES BX,[BP + -0x20]
  0099:0fb0  PUSH ES
  0099:0fb1  PUSH BX
  0099:0fb2  MOV AX,0x13
  0099:0fb5  PUSH AX
  0099:0fb6  CALLF 0x01e2:0002
  0099:0fbb  MOV word ptr [BP + -0x20],BX
  0099:0fbe  MOV word ptr [BP + -0x1e],ES
  0099:0fc1  INC word ptr [BP + -0x28]
  0099:0fc4  JZ 0x0099:0fc9
  0099:0fc6  JMP 0x0099:0ea2
  0099:0fc9  LES BX,[BP + -0x14]
  0099:0fcc  PUSH ES
  0099:0fcd  PUSH BX
  0099:0fce  CALLF 0x01fa:0090
  0099:0fd3  MOV word ptr [BP + -0x2c],AX
  0099:0fd6  LES BX,[BP + 0xe]
  0099:0fd9  LES AX,ES:[BX + 0xd]
  0099:0fdd  MOV DI,ES
  0099:0fdf  OR DI,AX
  0099:0fe1  JZ 0x0099:0ff2
  0099:0fe3  MOV word ptr [BP + -0xc],AX
  0099:0fe6  MOV word ptr [BP + -0xa],ES
  0099:0fe9  MOV BX,AX
  0099:0feb  MOV SI,word ptr [BP + 0x6]
  0099:0fee  MOV byte ptr ES:[BX + SI],0xff
  0099:0ff2  MOV AX,0x2
  0099:0ff5  MOV SP,BP
  0099:0ff7  POP BP
  0099:0ff8  RET 0x12

FUN_0099_0ffb:
  0099:0ffb  PUSH BP
  0099:0ffc  MOV BP,SP
  0099:0ffe  SUB SP,0x6
  0099:1001  LES BX,[BP + 0xc]
  0099:1004  LES AX,ES:[BX + 0x2]
  0099:1008  MOV word ptr [BP + -0x4],AX
  0099:100b  MOV word ptr [BP + -0x2],ES
  0099:100e  LES BX,[BP + 0x4]
  0099:1011  MOV byte ptr ES:[BX],0x0
  0099:1015  LES BX,[BP + 0xc]
  0099:1018  PUSH ES
  0099:1019  PUSH BX
  0099:101a  LES BX,[BP + 0x8]
  0099:101d  PUSH ES
  0099:101e  PUSH BX
  0099:101f  CALL 0x0099:1603
  0099:1022  MOV word ptr [BP + -0x6],AX
  0099:1025  LES BX,[BP + 0xc]
  0099:1028  PUSH ES
  0099:1029  PUSH BX
  0099:102a  MOV AX,0x170
  0099:102d  PUSH DS
  0099:102e  PUSH AX
  0099:102f  MOV AX,0x10
  0099:1032  PUSH AX
  0099:1033  LES BX,[BP + 0x4]
  0099:1036  PUSH ES
  0099:1037  PUSH BX
  0099:1038  CALLF 0x0186:0002
  0099:103d  MOV word ptr [BP + -0x6],AX
  0099:1040  CMP AX,-0x1
  0099:1043  JLE 0x0099:107b
  0099:1045  LES BX,[BP + 0x4]
  0099:1048  CMP byte ptr ES:[BX],0xff
  0099:104c  JNZ 0x0099:1061
  0099:104e  LES BX,[BP + -0x4]
  0099:1051  LES BX,ES:[BX + 0x6a]
  0099:1055  PUSH ES
  0099:1056  PUSH BX
  0099:1057  MOV AX,0x180
  0099:105a  PUSH DS
  0099:105b  PUSH AX
  0099:105c  MOV AX,0x30
  0099:105f  JMP 0x0099:1072
  0099:1061  LES BX,[BP + -0x4]
  0099:1064  LES BX,ES:[BX + 0x6a]
  0099:1068  PUSH ES
  0099:1069  PUSH BX
  0099:106a  MOV AX,0x1b0
  0099:106d  PUSH DS
  0099:106e  PUSH AX
  0099:106f  MOV AX,0x1d
  0099:1072  PUSH AX
  0099:1073  CALLF 0x01e4:0002
  0099:1078  MOV AX,0x2
  0099:107b  MOV SP,BP
  0099:107d  POP BP
  0099:107e  RET 0xc

FUN_0099_1081:
  0099:1081  PUSH BP
  0099:1082  MOV BP,SP
  0099:1084  SUB SP,0x14
  0099:1087  LES BX,[BP + 0x8]
  0099:108a  LEA BX,[BX + 0x74]
  0099:108d  MOV word ptr [BP + -0x6],BX
  0099:1090  MOV word ptr [BP + -0x4],ES
  0099:1093  CMP word ptr ES:[BX + 0x8],0x0
  0099:1098  JZ 0x0099:1102
  0099:109a  LES BX,[BP + 0x4]
  0099:109d  CMP word ptr ES:[BX + 0x2a],0x0
  0099:10a2  JZ 0x0099:1102
  0099:10a4  LES BX,[BP + 0x4]
  0099:10a7  LES AX,ES:[BX + 0x26]
  0099:10ab  MOV word ptr [BP + -0xe],AX
  0099:10ae  MOV word ptr [BP + -0xc],ES
  0099:10b1  MOV word ptr [BP + -0x2],0x0
  0099:10b6  LES BX,[BP + -0x6]
  0099:10b9  MOV AX,word ptr ES:[BX + 0x8]
  0099:10bd  DEC AX
  0099:10be  MOV CX,word ptr [BP + -0x2]
  0099:10c1  CMP AX,CX
  0099:10c3  JC 0x0099:1102
  0099:10c5  LES BX,[BP + 0x8]
  0099:10c8  PUSH ES
  0099:10c9  PUSH BX
  0099:10ca  PUSH CX
  0099:10cb  CALLF 0x00fa:0002
  0099:10d0  MOV word ptr [BP + -0x12],BX
  0099:10d3  MOV word ptr [BP + -0x10],ES
  0099:10d6  MOV AX,ES
  0099:10d8  OR AX,BX
  0099:10da  JZ 0x0099:1102
  0099:10dc  MOV SI,word ptr [BP + -0x2]
  0099:10df  SHL SI,0x1
  0099:10e1  SHL SI,0x1
  0099:10e3  LES BX,[BP + -0x12]
  0099:10e6  MOV AX,word ptr ES:[BX + 0x8]
  0099:10ea  LES BX,[BP + -0xe]
  0099:10ed  MOV word ptr ES:[BX + SI],AX
  0099:10f0  PUSH ES
  0099:10f1  LES DI,[BP + -0x12]
  0099:10f4  MOV AX,word ptr ES:[DI + 0xa]
  0099:10f8  POP ES
  0099:10f9  MOV word ptr ES:[BX + SI + 0x2],AX
  0099:10fd  INC word ptr [BP + -0x2]
  0099:1100  JNZ 0x0099:10b6
  0099:1102  MOV SP,BP
  0099:1104  POP BP
  0099:1105  RET 0x8

FUN_0099_1108:
  0099:1108  PUSH BP
  0099:1109  MOV BP,SP
  0099:110b  SUB SP,0x6
  0099:110e  LES BX,[BP + 0x10]
  0099:1111  MOV word ptr ES:[BX + 0x30],0xffff
  0099:1117  MOV byte ptr [BP + -0x5],0xff
  0099:111b  MOV AX,word ptr [BP + 0x8]
  0099:111e  MOV word ptr [BP + -0x2],AX
  0099:1121  MOV AL,byte ptr [BP + -0x5]
  0099:1124  RCR AL,0x1
  0099:1126  JC 0x0099:112b
  0099:1128  JMP 0x0099:11cc
  0099:112b  CMP byte ptr [BP + 0x6],0x0
  0099:112f  JZ 0x0099:1151
  0099:1131  LES BX,[BP + 0x14]
  0099:1134  PUSH ES
  0099:1135  PUSH BX
  0099:1136  LES BX,[BP + 0xc]
  0099:1139  PUSH ES
  0099:113a  PUSH BX
  0099:113b  MOV AL,byte ptr [BP + 0xa]
  0099:113e  MOV AH,0x0
  0099:1140  PUSH AX
  0099:1141  LEA AX,[BP + -0x2]
  0099:1144  PUSH SS
  0099:1145  PUSH AX
  0099:1146  CALL 0x0099:0bbd
  0099:1149  MOV word ptr [BP + -0x4],AX
  0099:114c  CMP AX,0x2
  0099:114f  JNZ 0x0099:1157
  0099:1151  MOV byte ptr [BP + -0x5],0x0
  0099:1155  JMP 0x0099:1163
  0099:1157  CMP word ptr [BP + -0x4],0x104
  0099:115c  JZ 0x0099:1163
  0099:115e  MOV AX,0xfef9
  0099:1161  JMP 0x0099:11cf
  0099:1163  LES BX,[BP + 0x14]
  0099:1166  PUSH ES
  0099:1167  PUSH BX
  0099:1168  LES BX,[BP + 0x10]
  0099:116b  PUSH ES
  0099:116c  PUSH BX
  0099:116d  LES BX,[BP + 0xc]
  0099:1170  PUSH ES
  0099:1171  PUSH BX
  0099:1172  PUSH word ptr [BP + 0xa]
  0099:1175  PUSH word ptr [BP + -0x2]
  0099:1178  PUSH word ptr [BP + 0x4]
  0099:117b  CALL 0x0099:0c99
  0099:117e  MOV word ptr [BP + -0x4],AX
  0099:1181  CMP AX,0x2
  0099:1184  JL 0x0099:1198
  0099:1186  LES BX,[BP + 0x14]
  0099:1189  PUSH ES
  0099:118a  PUSH BX
  0099:118b  LES BX,[BP + 0x10]
  0099:118e  PUSH ES
  0099:118f  PUSH BX
  0099:1190  CALLF 0x006f:0fd5
  0099:1195  MOV word ptr [BP + -0x4],AX
  0099:1198  LES BX,[BP + 0x10]
  0099:119b  LES AX,ES:[BX + 0x2c]
  0099:119f  MOV DI,ES
  0099:11a1  OR DI,AX
  0099:11a3  JZ 0x0099:11af
  0099:11a5  PUSH ES
  0099:11a6  PUSH AX
  0099:11a7  CALLF 0x01fa:0090
  0099:11ac  MOV word ptr [BP + -0x4],AX
  0099:11af  MOV AX,0x0
  0099:11b2  MOV DX,AX
  0099:11b4  LES BX,[BP + 0x10]
  0099:11b7  MOV word ptr ES:[BX + 0x2c],AX
  0099:11bb  MOV word ptr ES:[BX + 0x2e],DX
  0099:11bf  MOV AX,word ptr [BP + -0x4]
  0099:11c2  CMP AX,-0x1
  0099:11c5  JLE 0x0099:11ca
  0099:11c7  JMP 0x0099:1121
  0099:11ca  JMP 0x0099:11cf
  0099:11cc  MOV AX,0x2
  0099:11cf  MOV SP,BP
  0099:11d1  POP BP
  0099:11d2  RET 0x14

FUN_0099_11d5:
  0099:11d5  PUSH BP
  0099:11d6  MOV BP,SP
  0099:11d8  SUB SP,0x16
  0099:11db  CMP word ptr [BP + 0x8],0xf
  0099:11df  JBE 0x0099:11e4
  0099:11e1  JMP 0x0099:1265
  0099:11e4  MOV byte ptr [BP + -0x16],0x0
  0099:11e8  LEA DI,[BP + -0x15]
  0099:11eb  LES SI,[BP + 0xa]
  0099:11ee  MOV CX,word ptr [BP + 0x8]
  0099:11f1  PUSH DS
  0099:11f2  PUSH ES
  0099:11f3  PUSH SS
  0099:11f4  POP ES
  0099:11f5  POP DS
  0099:11f6  CLD
  0099:11f7  MOVSB.REP ES:DI,SI
  0099:11f9  POP DS
  0099:11fa  MOV AL,byte ptr [BP + -0x15]
  0099:11fd  CMP AL,byte ptr [0xda]
  0099:1201  JNZ 0x0099:1265
  0099:1203  MOV word ptr [BP + -0x2],0x1
  0099:1208  MOV AX,word ptr [BP + -0x2]
  0099:120b  CMP AX,0x3
  0099:120e  JA 0x0099:125a
  0099:1210  MOV word ptr [BP + -0x4],0xffff
  0099:1215  MOV SI,AX
  0099:1217  LES BX,[BP + 0x4]
  0099:121a  MOV byte ptr ES:[BX + SI],0x0
  0099:121e  MOV AL,byte ptr [SI + 0xda]
  0099:1222  MOV byte ptr [BP + -0x15],AL
  0099:1225  LES BX,[BP + 0xe]
  0099:1228  PUSH ES
  0099:1229  PUSH BX
  0099:122a  LEA AX,[BP + -0x15]
  0099:122d  PUSH SS
  0099:122e  PUSH AX
  0099:122f  PUSH word ptr [BP + 0x8]
  0099:1232  LEA AX,[BP + -0x4]
  0099:1235  PUSH SS
  0099:1236  PUSH AX
  0099:1237  CALL 0x0099:0bbd
  0099:123a  MOV word ptr [BP + -0x6],AX
  0099:123d  CMP AX,0x2
  0099:1240  JZ 0x0099:1247
  0099:1242  CMP AX,0x104
  0099:1245  JNZ 0x0099:1255
  0099:1247  MOV byte ptr [BP + -0x16],0xff
  0099:124b  LES BX,[BP + 0x4]
  0099:124e  MOV SI,word ptr [BP + -0x2]
  0099:1251  MOV byte ptr ES:[BX + SI],0x1
  0099:1255  INC word ptr [BP + -0x2]
  0099:1258  JNZ 0x0099:1208
  0099:125a  CMP byte ptr [BP + -0x16],0xff
  0099:125e  JNZ 0x0099:1265
  0099:1260  MOV AX,0x2
  0099:1263  JMP 0x0099:1268
  0099:1265  MOV AX,0xffff
  0099:1268  MOV SP,BP
  0099:126a  POP BP
  0099:126b  RET 0xe

FUN_0099_126e:
  0099:126e  PUSH BP
  0099:126f  MOV BP,SP
  0099:1271  SUB SP,0x3c
  0099:1274  LES BX,[BP + 0x8]
  0099:1277  LES AX,ES:[BX + 0x24]
  0099:127b  MOV word ptr [BP + -0x4],AX
  0099:127e  MOV word ptr [BP + -0x2],ES
  0099:1281  LES BX,[BP + 0x8]
  0099:1284  LES AX,ES:[BX + 0x2]
  0099:1288  MOV word ptr [BP + -0x8],AX
  0099:128b  MOV word ptr [BP + -0x6],ES
  0099:128e  LES BX,[BP + 0x8]
  0099:1291  LEA AX,[BX + 0x74]
  0099:1294  MOV word ptr [BP + -0xc],AX
  0099:1297  MOV word ptr [BP + -0xa],ES
  0099:129a  LES BX,[BP + 0x8]
  0099:129d  LES AX,ES:[BX + 0x74]
  0099:12a1  MOV word ptr [BP + -0x10],AX
  0099:12a4  MOV word ptr [BP + -0xe],ES
  0099:12a7  MOV word ptr [BP + -0x1e],0xffff
  0099:12ac  LES BX,[BP + -0xc]
  0099:12af  CMP word ptr ES:[BX + 0x8],0x0
  0099:12b4  JNZ 0x0099:12d3
  0099:12b6  LES BX,[BP + -0x8]
  0099:12b9  LES BX,ES:[BX + 0x6a]
  0099:12bd  PUSH ES
  0099:12be  PUSH BX
  0099:12bf  MOV AX,0x1cd
  0099:12c2  PUSH DS
  0099:12c3  PUSH AX
  0099:12c4  MOV AX,0x40
  0099:12c7  PUSH AX
  0099:12c8  CALLF 0x01e4:0002
  0099:12cd  MOV AX,0x2
  0099:12d0  JMP 0x0099:15fd
  0099:12d3  LES BX,[BP + 0x8]
  0099:12d6  PUSH ES
  0099:12d7  PUSH BX
  0099:12d8  MOV AX,0x20d
  0099:12db  PUSH DS
  0099:12dc  PUSH AX
  0099:12dd  MOV AL,0x42
  0099:12df  PUSH AX
  0099:12e0  LEA AX,[BP + -0x3b]
  0099:12e3  PUSH SS
  0099:12e4  PUSH AX
  0099:12e5  CALLF 0x0019:0239
  0099:12ea  MOV word ptr [BP + -0x22],AX
  0099:12ed  CMP AX,-0x1
  0099:12f0  JLE 0x0099:12d0
  0099:12f2  LES BX,[BP + -0x4]
  0099:12f5  CMP word ptr ES:[BX + 0x2],0x0
  0099:12fa  JZ 0x0099:136f
  0099:12fc  LES BX,[BP + -0x4]
  0099:12ff  MOV SI,word ptr ES:[BX + 0x6]
  0099:1303  CMP byte ptr ES:[BX + SI + 0x8],0x2a
  0099:1308  JZ 0x0099:1375
  0099:130a  LES BX,[BP + 0x8]
  0099:130d  PUSH ES
  0099:130e  PUSH BX
  0099:130f  LES BX,[BP + -0x4]
  0099:1312  LEA AX,[BX + SI + 0x8]
  0099:1315  PUSH ES
  0099:1316  PUSH AX
  0099:1317  LES BX,[BP + -0x4]
  0099:131a  PUSH word ptr ES:[BX + 0x2]
  0099:131e  LEA AX,[BP + -0x1e]
  0099:1321  PUSH SS
  0099:1322  PUSH AX
  0099:1323  CALL 0x0099:0bbd
  0099:1326  MOV word ptr [BP + -0x22],AX
  0099:1329  CMP byte ptr [BP + -0x3b],0xff
  0099:132d  JNZ 0x0099:1356
  0099:132f  LES BX,[BP + 0x8]
  0099:1332  PUSH ES
  0099:1333  PUSH BX
  0099:1334  LES SI,[BP + -0x4]
  0099:1337  MOV DI,word ptr ES:[SI + 0x6]
  0099:133b  MOV BX,SI
  0099:133d  LEA AX,[BX + DI + 0x8]
  0099:1340  PUSH ES
  0099:1341  PUSH AX
  0099:1342  LES BX,[BP + -0x4]
  0099:1345  PUSH word ptr ES:[BX + 0x2]
  0099:1349  LEA AX,[BP + -0x2a]
  0099:134c  PUSH SS
  0099:134d  PUSH AX
  0099:134e  CALL 0x0099:11d5
  0099:1351  MOV word ptr [BP + -0x24],AX
  0099:1354  JMP 0x0099:135b
  0099:1356  MOV word ptr [BP + -0x24],0xffff
  0099:135b  MOV AX,word ptr [BP + -0x22]
  0099:135e  MOV CX,0x2
  0099:1361  CMP AX,CX
  0099:1363  JZ 0x0099:1375
  0099:1365  CMP AX,0x104
  0099:1368  JZ 0x0099:1375
  0099:136a  CMP word ptr [BP + -0x24],CX
  0099:136d  JZ 0x0099:1375
  0099:136f  MOV AX,0xfef9
  0099:1372  JMP 0x0099:15fd
  0099:1375  LES BX,[BP + 0x4]
  0099:1378  MOV byte ptr ES:[BX],0xff
  0099:137c  LES BX,[BP + 0x8]
  0099:137f  PUSH ES
  0099:1380  PUSH BX
  0099:1381  LES BX,[BP + 0x4]
  0099:1384  PUSH ES
  0099:1385  PUSH BX
  0099:1386  LEA AX,[BP + -0x3a]
  0099:1389  PUSH SS
  0099:138a  PUSH AX
  0099:138b  CALL 0x0099:0ffb
  0099:138e  MOV word ptr [BP + -0x22],AX
  0099:1391  CMP AX,-0x1
  0099:1394  JG 0x0099:1399
  0099:1396  JMP 0x0099:15fa
  0099:1399  CMP byte ptr [BP + -0x3a],0xff
  0099:139d  JZ 0x0099:13a2
  0099:139f  JMP 0x0099:15fa
  0099:13a2  LES BX,[BP + -0xc]
  0099:13a5  MOV AX,word ptr ES:[BX + 0x8]
  0099:13a9  LES SI,[BP + 0x4]
  0099:13ac  MOV word ptr ES:[SI + 0x13],AX
  0099:13b0  LEA CX,[SI + 0xd]
  0099:13b3  PUSH ES
  0099:13b4  PUSH CX
  0099:13b5  MOV DX,0x0
  0099:13b8  PUSH DX
  0099:13b9  PUSH AX
  0099:13ba  MOV AX,0x0
  0099:13bd  PUSH AX
  0099:13be  CALLF 0x01fa:0087
  0099:13c3  MOV word ptr [BP + -0x22],AX
  0099:13c6  CMP AX,-0x1
  0099:13c9  JLE 0x0099:1372
  0099:13cb  LES BX,[BP + -0xc]
  0099:13ce  MOV CX,word ptr ES:[BX + 0x8]
  0099:13d2  LES BX,[BP + 0x4]
  0099:13d5  LES DI,ES:[BX + 0xd]
  0099:13d9  MOV AL,0x0
  0099:13db  CLD
  0099:13dc  STOSB.REP ES:DI
  0099:13de  LES BX,[BP + -0xc]
  0099:13e1  MOV AX,word ptr ES:[BX + 0x8]
  0099:13e5  SHL AX,0x1
  0099:13e7  SHL AX,0x1
  0099:13e9  LES BX,[BP + 0x4]
  0099:13ec  MOV word ptr ES:[BX + 0x2a],AX
  0099:13f0  LEA CX,[BX + 0x26]
  0099:13f3  PUSH ES
  0099:13f4  PUSH CX
  0099:13f5  MOV DX,0x0
  0099:13f8  PUSH DX
  0099:13f9  PUSH AX
  0099:13fa  MOV AX,0x0
  0099:13fd  PUSH AX
  0099:13fe  CALLF 0x01fa:0087
  0099:1403  MOV word ptr [BP + -0x22],AX
  0099:1406  CMP AX,-0x1
  0099:1409  JLE 0x0099:13c9
  0099:140b  LES BX,[BP + 0x4]
  0099:140e  MOV CX,word ptr ES:[BX + 0x2a]
  0099:1412  LES DI,ES:[BX + 0x26]
  0099:1416  MOV AL,0x0
  0099:1418  CLD
  0099:1419  STOSB.REP ES:DI
  0099:141b  LES BX,[BP + 0x8]
  0099:141e  PUSH ES
  0099:141f  PUSH BX
  0099:1420  LES BX,[BP + 0x4]
  0099:1423  PUSH ES
  0099:1424  PUSH BX
  0099:1425  CALL 0x0099:1081
  0099:1428  LES BX,[BP + -0x4]
  0099:142b  MOV SI,word ptr ES:[BX + 0x6]
  0099:142f  CMP byte ptr ES:[BX + SI + 0x8],0x2a
  0099:1434  JNZ 0x0099:1483
  0099:1436  MOV word ptr [BP + -0x20],0x0
  0099:143b  LES BX,[BP + -0xc]
  0099:143e  MOV AX,word ptr ES:[BX + 0x8]
  0099:1442  DEC AX
  0099:1443  MOV CX,word ptr [BP + -0x20]
  0099:1446  CMP AX,CX
  0099:1448  JC 0x0099:1480
  0099:144a  LES BX,[BP + 0x8]
  0099:144d  PUSH ES
  0099:144e  PUSH BX
  0099:144f  LES BX,[BP + 0x4]
  0099:1452  PUSH ES
  0099:1453  PUSH BX
  0099:1454  MOV AX,CX
  0099:1456  MOV CX,0x1a
  0099:1459  MUL CX
  0099:145b  MOV SI,AX
  0099:145d  LES BX,[BP + -0x10]
  0099:1460  LEA DX,[BX + SI + 0x5]
  0099:1463  PUSH ES
  0099:1464  PUSH DX
  0099:1465  LES BX,[BP + -0x10]
  0099:1468  PUSH word ptr ES:[BX + SI + 0x4]
  0099:146c  PUSH word ptr [BP + -0x20]
  0099:146f  MOV AL,0x0
  0099:1471  PUSH AX
  0099:1472  PUSH word ptr [BP + -0x3b]
  0099:1475  CALL 0x0099:1108
  0099:1478  MOV word ptr [BP + -0x22],AX
  0099:147b  INC word ptr [BP + -0x20]
  0099:147e  JNZ 0x0099:143b
  0099:1480  JMP 0x0099:1519
  0099:1483  LES BX,[BP + 0x8]
  0099:1486  PUSH ES
  0099:1487  PUSH BX
  0099:1488  LES BX,[BP + 0x4]
  0099:148b  PUSH ES
  0099:148c  PUSH BX
  0099:148d  LES SI,[BP + -0x4]
  0099:1490  MOV DI,word ptr ES:[SI + 0x6]
  0099:1494  MOV BX,SI
  0099:1496  LEA AX,[BX + DI + 0x8]
  0099:1499  PUSH ES
  0099:149a  PUSH AX
  0099:149b  LES BX,[BP + -0x4]
  0099:149e  PUSH word ptr ES:[BX + 0x2]
  0099:14a2  MOV AX,0xffff
  0099:14a5  PUSH AX
  0099:14a6  MOV AL,0xff
  0099:14a8  PUSH AX
  0099:14a9  PUSH word ptr [BP + -0x3b]
  0099:14ac  CALL 0x0099:1108
  0099:14af  MOV word ptr [BP + -0x22],AX
  0099:14b2  CMP word ptr [BP + -0x24],0x2
  0099:14b6  JNZ 0x0099:1519
  0099:14b8  LES BX,[BP + -0x4]
  0099:14bb  MOV CX,word ptr ES:[BX + 0x2]
  0099:14bf  MOV SI,word ptr ES:[BX + 0x6]
  0099:14c3  LEA SI,[BX + SI + 0x8]
  0099:14c6  LEA DI,[BP + -0x39]
  0099:14c9  PUSH DS
  0099:14ca  PUSH ES
  0099:14cb  PUSH SS
  0099:14cc  POP ES
  0099:14cd  POP DS
  0099:14ce  CLD
  0099:14cf  MOVSB.REP ES:DI,SI
  0099:14d1  POP DS
  0099:14d2  MOV word ptr [BP + -0x20],0x1
  0099:14d7  MOV AX,word ptr [BP + -0x20]
  0099:14da  CMP AX,0x3
  0099:14dd  JA 0x0099:1519
  0099:14df  MOV SI,AX
  0099:14e1  CMP byte ptr [BP + SI + -0x2a],0x1
  0099:14e5  JNZ 0x0099:1514
  0099:14e7  MOV AL,byte ptr [SI + 0xda]
  0099:14eb  MOV byte ptr [BP + -0x39],AL
  0099:14ee  LES BX,[BP + 0x8]
  0099:14f1  PUSH ES
  0099:14f2  PUSH BX
  0099:14f3  LES BX,[BP + 0x4]
  0099:14f6  PUSH ES
  0099:14f7  PUSH BX
  0099:14f8  LEA AX,[BP + -0x39]
  0099:14fb  PUSH SS
  0099:14fc  PUSH AX
  0099:14fd  LES BX,[BP + -0x4]
  0099:1500  PUSH word ptr ES:[BX + 0x2]
  0099:1504  MOV AX,0xffff
  0099:1507  PUSH AX
  0099:1508  MOV AL,0xff
  0099:150a  PUSH AX
  0099:150b  PUSH word ptr [BP + -0x3b]
  0099:150e  CALL 0x0099:1108
  0099:1511  MOV word ptr [BP + -0x22],AX
  0099:1514  INC word ptr [BP + -0x20]
  0099:1517  JNZ 0x0099:14d7
  0099:1519  LES BX,[BP + 0x8]
  0099:151c  PUSH ES
  0099:151d  PUSH BX
  0099:151e  CALLF 0x006f:1358
  0099:1523  CMP word ptr [BP + -0x22],0x2
  0099:1527  JL 0x0099:153b
  0099:1529  LES BX,[BP + 0x8]
  0099:152c  PUSH ES
  0099:152d  PUSH BX
  0099:152e  LES BX,[BP + 0x4]
  0099:1531  PUSH ES
  0099:1532  PUSH BX
  0099:1533  CALLF 0x0069:03a4
  0099:1538  MOV word ptr [BP + -0x22],AX
  0099:153b  CMP word ptr [BP + -0x22],0x2
  0099:153f  JL 0x0099:1549
  0099:1541  LES BX,[BP + 0x4]
  0099:1544  MOV byte ptr ES:[BX + 0x34],0xff
  0099:1549  LES BX,[BP + 0x4]
  0099:154c  LES AX,ES:[BX + 0xd]
  0099:1550  MOV DI,ES
  0099:1552  OR DI,AX
  0099:1554  JZ 0x0099:157f
  0099:1556  PUSH ES
  0099:1557  PUSH AX
  0099:1558  CALLF 0x01fa:0090
  0099:155d  MOV word ptr [BP + -0x26],AX
  0099:1560  LES BX,[BP + 0x4]
  0099:1563  MOV word ptr ES:[BX + 0x13],0x0
  0099:1569  MOV CX,0x0
  0099:156c  MOV DX,CX
  0099:156e  MOV word ptr ES:[BX + 0xd],CX
  0099:1572  MOV word ptr ES:[BX + 0xf],DX
  0099:1576  CMP word ptr [BP + -0x22],0x2
  0099:157a  JL 0x0099:157f
  0099:157c  MOV word ptr [BP + -0x22],AX
  0099:157f  LES BX,[BP + 0x4]
  0099:1582  LES AX,ES:[BX + 0x26]
  0099:1586  MOV DI,ES
  0099:1588  OR DI,AX
  0099:158a  JZ 0x0099:15b5
  0099:158c  PUSH ES
  0099:158d  PUSH AX
  0099:158e  CALLF 0x01fa:0090
  0099:1593  MOV word ptr [BP + -0x26],AX
  0099:1596  LES BX,[BP + 0x4]
  0099:1599  MOV word ptr ES:[BX + 0x2a],0x0
  0099:159f  MOV CX,0x0
  0099:15a2  MOV DX,CX
  0099:15a4  MOV word ptr ES:[BX + 0x26],CX
  0099:15a8  MOV word ptr ES:[BX + 0x28],DX
  0099:15ac  CMP word ptr [BP + -0x22],0x2
  0099:15b0  JL 0x0099:15b5
  0099:15b2  MOV word ptr [BP + -0x22],AX
  0099:15b5  LES BX,[BP + 0x8]
  0099:15b8  PUSH ES
  0099:15b9  PUSH BX
  0099:15ba  CALLF 0x0045:037f
  0099:15bf  MOV word ptr [BP + -0x24],AX
  0099:15c2  CMP AX,-0x1
  0099:15c5  JG 0x0099:15d2
  0099:15c7  LES BX,[BP + 0x8]
  0099:15ca  PUSH ES
  0099:15cb  PUSH BX
  0099:15cc  PUSH AX
  0099:15cd  CALLF 0x0182:0002
  0099:15d2  CMP word ptr [BP + -0x22],0x2
  0099:15d6  JL 0x0099:15fa
  0099:15d8  LES BX,[BP + -0x8]
  0099:15db  CMP byte ptr ES:[BX],0xff
  0099:15df  JNZ 0x0099:15ed
  0099:15e1  LES BX,[BP + 0x8]
  0099:15e4  PUSH ES
  0099:15e5  PUSH BX
  0099:15e6  CALLF 0x0089:04c0
  0099:15eb  JMP 0x0099:15f7
  0099:15ed  LES BX,[BP + 0x8]
  0099:15f0  PUSH ES
  0099:15f1  PUSH BX
  0099:15f2  CALLF 0x0089:0519
  0099:15f7  MOV word ptr [BP + -0x22],AX
  0099:15fa  MOV AX,word ptr [BP + -0x22]
  0099:15fd  MOV SP,BP
  0099:15ff  POP BP
  0099:1600  RET 0x8

FUN_0099_1603:
  0099:1603  PUSH BP
  0099:1604  MOV BP,SP
  0099:1606  SUB SP,0x10
  0099:1609  LES BX,[BP + 0x8]
  0099:160c  LES BX,ES:[BX + 0x2]
  0099:1610  MOV word ptr [BP + -0x4],BX
  0099:1613  MOV word ptr [BP + -0x2],ES
  0099:1616  LES SI,[BP + 0x4]
  0099:1619  LES BX,ES:[SI + 0x5]
  0099:161d  MOV word ptr [BP + -0x8],BX
  0099:1620  MOV word ptr [BP + -0x6],ES
  0099:1623  LES AX,ES:[BX]
  0099:1626  MOV word ptr [BP + -0xc],AX
  0099:1629  MOV word ptr [BP + -0xa],ES
  0099:162c  LES BX,[BP + -0x4]
  0099:162f  LES BX,ES:[BX + 0x6a]
  0099:1633  PUSH ES
  0099:1634  PUSH BX
  0099:1635  MOV AX,0x21c
  0099:1638  PUSH DS
  0099:1639  PUSH AX
  0099:163a  MOV AX,0x16
  0099:163d  PUSH AX
  0099:163e  CALLF 0x01e4:0002
  0099:1643  LES BX,[BP + 0x4]
  0099:1646  CMP byte ptr ES:[BX + 0x1],0xff
  0099:164b  JNZ 0x0099:1653
  0099:164d  MOV byte ptr [BP + -0xf],0x0
  0099:1651  JMP 0x0099:1657
  0099:1653  MOV byte ptr [BP + -0xf],0x1
  0099:1657  LES BX,[BP + -0x4]
  0099:165a  LES BX,ES:[BX + 0x6a]
  0099:165e  PUSH ES
  0099:165f  PUSH BX
  0099:1660  MOV AL,byte ptr [BP + -0xf]
  0099:1663  MOV CL,0xc
  0099:1665  MUL CL
  0099:1667  MOV SI,AX
  0099:1669  LES BX,[BP + -0xc]
  0099:166c  LEA DX,[BX + SI]
  0099:166e  PUSH ES
  0099:166f  PUSH DX
  0099:1670  LES BX,[BP + -0xc]
  0099:1673  MOV AL,byte ptr ES:[BX + SI + 0xa]
  0099:1677  INC AL
  0099:1679  MOV AH,0x0
  0099:167b  PUSH AX
  0099:167c  CALLF 0x01e4:0002
  0099:1681  LES BX,[BP + 0x4]
  0099:1684  CMP byte ptr ES:[BX + 0x2],0xff
  0099:1689  JNZ 0x0099:1691
  0099:168b  MOV byte ptr [BP + -0xf],0x2
  0099:168f  JMP 0x0099:1695
  0099:1691  MOV byte ptr [BP + -0xf],0x3
  0099:1695  LES BX,[BP + -0x4]
  0099:1698  LES BX,ES:[BX + 0x6a]
  0099:169c  PUSH ES
  0099:169d  PUSH BX
  0099:169e  MOV AL,byte ptr [BP + -0xf]
  0099:16a1  MOV CL,0xc
  0099:16a3  MUL CL
  0099:16a5  MOV SI,AX
  0099:16a7  LES BX,[BP + -0xc]
  0099:16aa  LEA DX,[BX + SI]
  0099:16ac  PUSH ES
  0099:16ad  PUSH DX
  0099:16ae  LES BX,[BP + -0xc]
  0099:16b1  MOV AL,byte ptr ES:[BX + SI + 0xa]
  0099:16b5  INC AL
  0099:16b7  MOV AH,0x0
  0099:16b9  PUSH AX
  0099:16ba  CALLF 0x01e4:0002
  0099:16bf  LES BX,[BP + 0x4]
  0099:16c2  CMP byte ptr ES:[BX + 0x3],0xff
  0099:16c7  JNZ 0x0099:16cf
  0099:16c9  MOV byte ptr [BP + -0xf],0x4
  0099:16cd  JMP 0x0099:16d3
  0099:16cf  MOV byte ptr [BP + -0xf],0x5
  0099:16d3  LES BX,[BP + -0x4]
  0099:16d6  LES BX,ES:[BX + 0x6a]
  0099:16da  PUSH ES
  0099:16db  PUSH BX
  0099:16dc  MOV AL,byte ptr [BP + -0xf]
  0099:16df  MOV CL,0xc
  0099:16e1  MUL CL
  0099:16e3  MOV SI,AX
  0099:16e5  LES BX,[BP + -0xc]
  0099:16e8  LEA DX,[BX + SI]
  0099:16ea  PUSH ES
  0099:16eb  PUSH DX
  0099:16ec  LES BX,[BP + -0xc]
  0099:16ef  MOV AL,byte ptr ES:[BX + SI + 0xa]
  0099:16f3  INC AL
  0099:16f5  MOV AH,0x0
  0099:16f7  PUSH AX
  0099:16f8  CALLF 0x01e4:0002
  0099:16fd  LES BX,[BP + 0x4]
  0099:1700  CMP byte ptr ES:[BX + 0x4],0xff
  0099:1705  JNZ 0x0099:170d
  0099:1707  MOV byte ptr [BP + -0xf],0x6
  0099:170b  JMP 0x0099:1711
  0099:170d  MOV byte ptr [BP + -0xf],0x7
  0099:1711  LES BX,[BP + -0x4]
  0099:1714  LES BX,ES:[BX + 0x6a]
  0099:1718  PUSH ES
  0099:1719  PUSH BX
  0099:171a  MOV AL,byte ptr [BP + -0xf]
  0099:171d  MOV CL,0xc
  0099:171f  MUL CL
  0099:1721  MOV SI,AX
  0099:1723  LES BX,[BP + -0xc]
  0099:1726  LEA DX,[BX + SI]
  0099:1728  PUSH ES
  0099:1729  PUSH DX
  0099:172a  LES BX,[BP + -0xc]
  0099:172d  MOV AL,byte ptr ES:[BX + SI + 0xa]
  0099:1731  INC AL
  0099:1733  MOV AH,0x0
  0099:1735  PUSH AX
  0099:1736  CALLF 0x01e4:0002
  0099:173b  LES BX,[BP + -0x4]
  0099:173e  LES BX,ES:[BX + 0x6a]
  0099:1742  PUSH ES
  0099:1743  PUSH BX
  0099:1744  MOV AX,0x232
  0099:1747  PUSH DS
  0099:1748  PUSH AX
  0099:1749  MOV AX,0x4
  0099:174c  PUSH AX
  0099:174d  CALLF 0x01e4:0002
  0099:1752  MOV AX,0x2
  0099:1755  MOV SP,BP
  0099:1757  POP BP
  0099:1758  RET 0x8

FUN_0099_175b:
  0099:175b  PUSH BP
  0099:175c  MOV BP,SP
  0099:175e  SUB SP,0x1a
  0099:1761  LES BX,[BP + 0x4]
  0099:1764  LES AX,ES:[BX + 0x5]
  0099:1768  MOV word ptr [BP + -0x4],AX
  0099:176b  MOV word ptr [BP + -0x2],ES
  0099:176e  LES BX,[BP + 0x8]
  0099:1771  LES AX,ES:[BX + 0x24]
  0099:1775  MOV word ptr [BP + -0x8],AX
  0099:1778  MOV word ptr [BP + -0x6],ES
  0099:177b  MOV AL,0x0
  0099:177d  LEA DI,[BP + -0x10]
  0099:1780  MOV CX,0x8
  0099:1783  PUSH SS
  0099:1784  POP ES
  0099:1785  CLD
  0099:1786  STOSB.REP ES:DI
  0099:1788  MOV word ptr [BP + -0x10],0x50
  0099:178d  LES BX,[BP + -0x8]
  0099:1790  PUSH ES
  0099:1791  PUSH BX
  0099:1792  CALLF 0x0184:0002
  0099:1797  LES BX,[BP + -0x8]
  0099:179a  PUSH ES
  0099:179b  PUSH BX
  0099:179c  LES BX,[BP + 0x8]
  0099:179f  LES BX,ES:[BX + 0x16]
  0099:17a3  PUSH ES
  0099:17a4  PUSH BX
  0099:17a5  LEA AX,[BP + -0x10]
  0099:17a8  PUSH SS
  0099:17a9  PUSH AX
  0099:17aa  CALLF 0x004b:05ce
  0099:17af  MOV word ptr [BP + -0x1a],AX
  0099:17b2  CMP AX,-0x1
  0099:17b5  JLE 0x0099:17bd
  0099:17b7  CMP word ptr [BP + -0xe],0x0
  0099:17bb  JNZ 0x0099:17cc
  0099:17bd  LES BX,[BP + 0x8]
  0099:17c0  PUSH ES
  0099:17c1  PUSH BX
  0099:17c2  LES BX,[BP + 0x4]
  0099:17c5  PUSH ES
  0099:17c6  PUSH BX
  0099:17c7  CALL 0x0099:1603
  0099:17ca  JMP 0x0099:183f
  0099:17cc  CMP word ptr [BP + -0xc],0xff
  0099:17d1  JZ 0x0099:17e3
  0099:17d3  LES BX,[BP + 0x8]
  0099:17d6  PUSH ES
  0099:17d7  PUSH BX
  0099:17d8  MOV AX,0xfef9
  0099:17db  PUSH AX
  0099:17dc  CALLF 0x0182:0002
  0099:17e1  JMP 0x0099:1797
  0099:17e3  LES BX,[BP + -0x4]
  0099:17e6  MOV word ptr ES:[BX + 0xc],0xffff
  0099:17ec  PUSH ES
  0099:17ed  PUSH BX
  0099:17ee  MOV SI,word ptr [BP + -0xa]
  0099:17f1  LES BX,[BP + -0x8]
  0099:17f4  LEA AX,[BX + SI + 0x8]
  0099:17f7  PUSH ES
  0099:17f8  PUSH AX
  0099:17f9  MOV AX,word ptr [BP + -0xe]
  0099:17fc  PUSH AX
  0099:17fd  PUSH AX
  0099:17fe  LEA AX,[BP + -0x14]
  0099:1801  PUSH SS
  0099:1802  PUSH AX
  0099:1803  CALLF 0x01f9:007e
  0099:1808  MOV word ptr [BP + -0x1a],AX
  0099:180b  CMP AX,-0x1
  0099:180e  JG 0x0099:1815
  0099:1810  MOV AX,0xfef2
  0099:1813  JMP 0x0099:183f
  0099:1815  LES BX,[BP + -0x4]
  0099:1818  PUSH ES
  0099:1819  PUSH BX
  0099:181a  MOV SI,word ptr [BP + -0xa]
  0099:181d  LES BX,[BP + -0x8]
  0099:1820  LEA AX,[BX + SI + 0x8]
  0099:1823  PUSH ES
  0099:1824  PUSH AX
  0099:1825  MOV AX,word ptr [BP + -0xe]
  0099:1828  PUSH AX
  0099:1829  PUSH AX
  0099:182a  LEA AX,[BP + -0x18]
  0099:182d  PUSH SS
  0099:182e  PUSH AX
  0099:182f  CALLF 0x01f9:007e
  0099:1834  MOV word ptr [BP + -0x1a],AX
  0099:1837  CMP AX,0x2
  0099:183a  JL 0x0099:1845
  0099:183c  MOV AX,0xfef1
  0099:183f  MOV SP,BP
  0099:1841  POP BP
  0099:1842  RET 0x8
  0099:1845  LES BX,[BP + -0x14]
  0099:1848  MOV AL,byte ptr ES:[BX + 0xb]
  0099:184c  CMP AL,0x7
  0099:184e  JA 0x0099:17e1
  0099:1850  MOV AH,0x0
  0099:1852  SHL AX,0x1
  0099:1854  MOV BX,AX
  0099:1856  JMP word ptr CS:[BX + 0x185b]
  0099:186b  LES BX,[BP + 0x4]
  0099:186e  MOV byte ptr ES:[BX + 0x1],0xff
  0099:1873  JMP 0x0099:18b9
  0099:1875  LES BX,[BP + 0x4]
  0099:1878  MOV byte ptr ES:[BX + 0x1],0x0
  0099:187d  JMP 0x0099:18b9
  0099:187f  LES BX,[BP + 0x4]
  0099:1882  MOV byte ptr ES:[BX + 0x2],0xff
  0099:1887  JMP 0x0099:18b9
  0099:1889  LES BX,[BP + 0x4]
  0099:188c  MOV byte ptr ES:[BX + 0x2],0x0
  0099:1891  JMP 0x0099:18b9
  0099:1893  LES BX,[BP + 0x4]
  0099:1896  MOV byte ptr ES:[BX + 0x3],0xff
  0099:189b  JMP 0x0099:18b9
  0099:189d  LES BX,[BP + 0x4]
  0099:18a0  MOV byte ptr ES:[BX + 0x3],0x0
  0099:18a5  JMP 0x0099:18b9
  0099:18a7  LES BX,[BP + 0x4]
  0099:18aa  MOV byte ptr ES:[BX + 0x4],0xff
  0099:18af  JMP 0x0099:18b9
  0099:18b1  LES BX,[BP + 0x4]
  0099:18b4  MOV byte ptr ES:[BX + 0x4],0x0
  0099:18b9  JMP 0x0099:1797

DEUPDT_28_JAN_84_18bc:
  0099:18bc  PUSH DS
  0099:18bd  MOV DS,word ptr CS:[0x0]
  0099:18c2  PUSH BP
  0099:18c3  MOV BP,SP
  0099:18c5  SUB SP,0x3e
  0099:18c8  LES BX,[BP + 0x8]
  0099:18cb  LES AX,ES:[BX + 0x2]
  0099:18cf  MOV word ptr [BP + -0x4],AX
  0099:18d2  MOV word ptr [BP + -0x2],ES
  0099:18d5  MOV AL,0x0
  0099:18d7  LEA DI,[BP + -0x3d]
  0099:18da  MOV CX,0x35
  0099:18dd  PUSH SS
  0099:18de  POP ES
  0099:18df  CLD
  0099:18e0  STOSB.REP ES:DI
  0099:18e2  LES BX,[BP + 0x8]
  0099:18e5  PUSH ES
  0099:18e6  PUSH BX
  0099:18e7  LEA AX,[BP + -0x3d]
  0099:18ea  PUSH SS
  0099:18eb  PUSH AX
  0099:18ec  CALL 0x0099:0ae4
  0099:18ef  MOV word ptr [BP + -0x6],AX
  0099:18f2  CMP AX,0x2
  0099:18f5  JL 0x0099:1908
  0099:18f7  LES BX,[BP + -0x4]
  0099:18fa  CMP byte ptr ES:[BX + 0x1],0x7
  0099:18ff  JZ 0x0099:1910
  0099:1901  MOV byte ptr ES:[BX + 0x6],0xff
  0099:1906  JMP 0x0099:1910
  0099:1908  LES BX,[BP + -0x4]
  0099:190b  MOV byte ptr ES:[BX + 0x6],0x0
  0099:1910  LES BX,[BP + 0x8]
  0099:1913  PUSH ES
  0099:1914  PUSH BX
  0099:1915  CALLF 0x0045:037f
  0099:191a  MOV word ptr [BP + -0x8],AX
  0099:191d  CMP AX,-0x1
  0099:1920  JG 0x0099:192d
  0099:1922  LES BX,[BP + 0x8]
  0099:1925  PUSH ES
  0099:1926  PUSH BX
  0099:1927  PUSH AX
  0099:1928  CALLF 0x0182:0002
  0099:192d  MOV AX,word ptr [BP + -0x6]
  0099:1930  MOV SP,BP
  0099:1932  POP BP
  0099:1933  POP DS
  0099:1934  RETF 0x4

FUN_0099_1937:
  0099:1937  PUSH BP
  0099:1938  MOV BP,SP
  0099:193a  SUB SP,0x6
  0099:193d  LES BX,[BP + 0x8]
  0099:1940  LES AX,ES:[BX + 0x24]
  0099:1944  MOV word ptr [BP + -0x4],AX
  0099:1947  MOV word ptr [BP + -0x2],ES
  0099:194a  PUSH ES
  0099:194b  PUSH AX
  0099:194c  CALLF 0x0184:0002
  0099:1951  MOV AL,0xff
  0099:1953  LES BX,[BP + 0x4]
  0099:1956  MOV byte ptr ES:[BX],AL
  0099:1959  LES BX,[BP + -0x4]
  0099:195c  MOV SI,word ptr ES:[BX + 0x6]
  0099:1960  CMP byte ptr ES:[BX + SI + 0x8],0x43
  0099:1965  JNZ 0x0099:1970
  0099:1967  LES BX,[BP + 0x4]
  0099:196a  MOV byte ptr ES:[BX + 0x32],AL
  0099:196e  JMP 0x0099:1986
  0099:1970  LES BX,[BP + -0x4]
  0099:1973  MOV SI,word ptr ES:[BX + 0x6]
  0099:1977  CMP byte ptr ES:[BX + SI + 0x8],0x53
  0099:197c  JNZ 0x0099:198b
  0099:197e  LES BX,[BP + 0x4]
  0099:1981  MOV byte ptr ES:[BX + 0x33],0xff
  0099:1986  MOV AX,0x2
  0099:1989  JMP 0x0099:1995
  0099:198b  LES BX,[BP + 0x4]
  0099:198e  MOV byte ptr ES:[BX],0x0
  0099:1992  MOV AX,0xfef9
  0099:1995  MOV SP,BP
  0099:1997  POP BP
  0099:1998  RET 0x8

FUN_0099_199b:
  0099:199b  PUSH BP
  0099:199c  MOV BP,SP
  0099:199e  PUSH CX
  0099:199f  PUSH CX
  0099:19a0  LES BX,[BP + 0x8]
  0099:19a3  LES BX,ES:[BX + 0x2]
  0099:19a7  MOV word ptr [BP + -0x4],BX
  0099:19aa  MOV word ptr [BP + -0x2],ES
  0099:19ad  LES BX,ES:[BX + 0x6a]
  0099:19b1  PUSH ES
  0099:19b2  PUSH BX
  0099:19b3  CALLF 0x01e4:002e
  0099:19b8  LES BX,[BP + -0x4]
  0099:19bb  LES BX,ES:[BX + 0x6a]
  0099:19bf  PUSH ES
  0099:19c0  PUSH BX
  0099:19c1  MOV AX,0x236
  0099:19c4  PUSH DS
  0099:19c5  PUSH AX
  0099:19c6  MOV AX,0x23
  0099:19c9  PUSH AX
  0099:19ca  CALLF 0x01e4:0002
  0099:19cf  LES BX,[BP + 0x4]
  0099:19d2  CMP byte ptr ES:[BX + 0x32],0xff
  0099:19d7  JNZ 0x0099:19f0
  0099:19d9  LES BX,[BP + -0x4]
  0099:19dc  LES BX,ES:[BX + 0x6a]
  0099:19e0  PUSH ES
  0099:19e1  PUSH BX
  0099:19e2  MOV AX,0x259
  0099:19e5  PUSH DS
  0099:19e6  PUSH AX
  0099:19e7  MOV AX,0x10
  0099:19ea  PUSH AX
  0099:19eb  CALLF 0x01e4:0002
  0099:19f0  LES BX,[BP + 0x4]
  0099:19f3  MOV AL,0xff
  0099:19f5  CMP byte ptr ES:[BX + 0x32],AL
  0099:19f9  JNZ 0x0099:1a18
  0099:19fb  CMP byte ptr ES:[BX + 0x33],AL
  0099:19ff  JNZ 0x0099:1a18
  0099:1a01  LES BX,[BP + -0x4]
  0099:1a04  LES BX,ES:[BX + 0x6a]
  0099:1a08  PUSH ES
  0099:1a09  PUSH BX
  0099:1a0a  MOV AX,0x269
  0099:1a0d  PUSH DS
  0099:1a0e  PUSH AX
  0099:1a0f  MOV AX,0x4
  0099:1a12  PUSH AX
  0099:1a13  CALLF 0x01e4:0002
  0099:1a18  LES BX,[BP + 0x4]
  0099:1a1b  CMP byte ptr ES:[BX + 0x33],0xff
  0099:1a20  JNZ 0x0099:1a39
  0099:1a22  LES BX,[BP + -0x4]
  0099:1a25  LES BX,ES:[BX + 0x6a]
  0099:1a29  PUSH ES
  0099:1a2a  PUSH BX
  0099:1a2b  MOV AX,0x26d
  0099:1a2e  PUSH DS
  0099:1a2f  PUSH AX
  0099:1a30  MOV AX,0xd
  0099:1a33  PUSH AX
  0099:1a34  CALLF 0x01e4:0002
  0099:1a39  LES BX,[BP + -0x4]
  0099:1a3c  LES BX,ES:[BX + 0x6a]
  0099:1a40  PUSH ES
  0099:1a41  PUSH BX
  0099:1a42  MOV AX,0x27a
  0099:1a45  PUSH DS
  0099:1a46  PUSH AX
  0099:1a47  MOV AX,0x4
  0099:1a4a  PUSH AX
  0099:1a4b  CALLF 0x01e4:0002
  0099:1a50  MOV SP,BP
  0099:1a52  POP BP
  0099:1a53  RET 0x8

DEUPDT_28_JAN_84_1a56:
  0099:1a56  PUSH DS
  0099:1a57  MOV DS,word ptr CS:[0x0]
  0099:1a5c  PUSH BP
  0099:1a5d  MOV BP,SP
  0099:1a5f  SUB SP,0x6
  0099:1a62  LES BX,[BP + 0xc]
  0099:1a65  LES AX,ES:[BX + 0x2]
  0099:1a69  MOV word ptr [BP + -0x4],AX
  0099:1a6c  MOV word ptr [BP + -0x2],ES
  0099:1a6f  LES BX,[BP + 0x8]
  0099:1a72  MOV AL,0xff
  0099:1a74  CMP byte ptr ES:[BX + 0x32],AL
  0099:1a78  JZ 0x0099:1a80
  0099:1a7a  CMP byte ptr ES:[BX + 0x34],AL
  0099:1a7e  JNZ 0x0099:1acd
  0099:1a80  MOV AL,0x0
  0099:1a82  LES BX,[BP + 0x8]
  0099:1a85  MOV byte ptr ES:[BX + 0x32],AL
  0099:1a89  MOV byte ptr ES:[BX + 0x34],AL
  0099:1a8d  LES BX,[BP + -0x4]
  0099:1a90  LES BX,ES:[BX + 0x6a]
  0099:1a94  PUSH ES
  0099:1a95  PUSH BX
  0099:1a96  MOV AX,0xfe
  0099:1a99  PUSH DS
  0099:1a9a  PUSH AX
  0099:1a9b  MOV AX,0x37
  0099:1a9e  PUSH AX
  0099:1a9f  CALLF 0x01e4:0002
  0099:1aa4  LES BX,[BP + 0xc]
  0099:1aa7  PUSH ES
  0099:1aa8  PUSH BX
  0099:1aa9  CALLF 0x0099:18bc
  0099:1aae  MOV word ptr [BP + -0x6],AX
  0099:1ab1  CMP AX,-0x1
  0099:1ab4  JLE 0x0099:1b1f
  0099:1ab6  LES BX,[BP + -0x4]
  0099:1ab9  LES BX,ES:[BX + 0x6a]
  0099:1abd  PUSH ES
  0099:1abe  PUSH BX
  0099:1abf  MOV AX,0x135
  0099:1ac2  PUSH DS
  0099:1ac3  PUSH AX
  0099:1ac4  MOV AX,0xe
  0099:1ac7  PUSH AX
  0099:1ac8  CALLF 0x01e4:0002
  0099:1acd  LES BX,[BP + 0x8]
  0099:1ad0  CMP byte ptr ES:[BX + 0x33],0xff
  0099:1ad5  JNZ 0x0099:1b1c
  0099:1ad7  MOV byte ptr ES:[BX + 0x33],0x0
  0099:1adc  LES BX,[BP + -0x4]
  0099:1adf  LES BX,ES:[BX + 0x6a]
  0099:1ae3  PUSH ES
  0099:1ae4  PUSH BX
  0099:1ae5  MOV AX,0x143
  0099:1ae8  PUSH DS
  0099:1ae9  PUSH AX
  0099:1aea  MOV AX,0x20
  0099:1aed  PUSH AX
  0099:1aee  CALLF 0x01e4:0002
  0099:1af3  LES BX,[BP + 0xc]
  0099:1af6  PUSH ES
  0099:1af7  PUSH BX
  0099:1af8  CALLF 0x0099:0393
  0099:1afd  MOV word ptr [BP + -0x6],AX
  0099:1b00  CMP AX,-0x1
  0099:1b03  JLE 0x0099:1b1f
  0099:1b05  LES BX,[BP + -0x4]
  0099:1b08  LES BX,ES:[BX + 0x6a]
  0099:1b0c  PUSH ES
  0099:1b0d  PUSH BX
  0099:1b0e  MOV AX,0x163
  0099:1b11  PUSH DS
  0099:1b12  PUSH AX
  0099:1b13  MOV AX,0xd
  0099:1b16  PUSH AX
  0099:1b17  CALLF 0x01e4:0002
  0099:1b1c  MOV AX,0x2
  0099:1b1f  MOV SP,BP
  0099:1b21  POP BP
  0099:1b22  POP DS
  0099:1b23  RETF 0x8

FUN_0099_1b26:
  0099:1b26  PUSH BP
  0099:1b27  MOV BP,SP
  0099:1b29  SUB SP,0x6
  0099:1b2c  LES BX,[BP + 0x8]
  0099:1b2f  LES AX,ES:[BX + 0x2]
  0099:1b33  MOV word ptr [BP + -0x4],AX
  0099:1b36  MOV word ptr [BP + -0x2],ES
  0099:1b39  LES BX,[BP + 0x8]
  0099:1b3c  PUSH ES
  0099:1b3d  PUSH BX
  0099:1b3e  LES BX,[BP + 0x4]
  0099:1b41  PUSH ES
  0099:1b42  PUSH BX
  0099:1b43  CALLF 0x0099:1a56
  0099:1b48  MOV word ptr [BP + -0x6],AX
  0099:1b4b  MOV SP,BP
  0099:1b4d  POP BP
  0099:1b4e  RET 0x8

DEUPDT_28_JAN_84_1b51:
  0099:1b51  PUSH DS
  0099:1b52  MOV DS,word ptr CS:[0x0]
  0099:1b57  PUSH BP
  0099:1b58  MOV BP,SP
  0099:1b5a  SUB SP,0x38
  0099:1b5d  MOV AL,0x0
  0099:1b5f  LEA DI,[BP + -0x37]
  0099:1b62  MOV CX,0x35
  0099:1b65  PUSH SS
  0099:1b66  POP ES
  0099:1b67  CLD
  0099:1b68  STOSB.REP ES:DI
  0099:1b6a  MOV AL,0x0
  0099:1b6c  MOV byte ptr [BP + -0x37],AL
  0099:1b6f  MOV byte ptr [BP + -0x5],AL
  0099:1b72  MOV byte ptr [BP + -0x4],AL
  0099:1b75  MOV byte ptr [BP + -0x3],AL
  0099:1b78  MOV CL,0xff
  0099:1b7a  MOV byte ptr [BP + -0x36],CL
  0099:1b7d  MOV byte ptr [BP + -0x35],CL
  0099:1b80  MOV byte ptr [BP + -0x34],AL
  0099:1b83  MOV byte ptr [BP + -0x33],AL
  0099:1b86  MOV AX,0x0
  0099:1b89  MOV word ptr [BP + -0x32],AX
  0099:1b8c  MOV word ptr [BP + -0x30],DS
  0099:1b8f  LES BX,[BP + 0x8]
  0099:1b92  PUSH ES
  0099:1b93  PUSH BX
  0099:1b94  CALLF 0x004b:0a1c
  0099:1b99  MOV AH,0x0
  0099:1b9b  SHL AX,0x1
  0099:1b9d  MOV BX,AX
  0099:1b9f  JMP word ptr CS:[BX + 0x1ba4]
  0099:1bb8  LES BX,[BP + 0x8]
  0099:1bbb  PUSH ES
  0099:1bbc  PUSH BX
  0099:1bbd  LEA AX,[BP + -0x37]
  0099:1bc0  PUSH SS
  0099:1bc1  PUSH AX
  0099:1bc2  CALL 0x0099:126e
  0099:1bc5  JMP 0x0099:1c0a
  0099:1bc7  LES BX,[BP + 0x8]
  0099:1bca  PUSH ES
  0099:1bcb  PUSH BX
  0099:1bcc  LEA AX,[BP + -0x37]
  0099:1bcf  PUSH SS
  0099:1bd0  PUSH AX
  0099:1bd1  CALL 0x0099:175b
  0099:1bd4  JMP 0x0099:1c0a
  0099:1bd6  LES BX,[BP + 0x8]
  0099:1bd9  PUSH ES
  0099:1bda  PUSH BX
  0099:1bdb  LEA AX,[BP + -0x37]
  0099:1bde  PUSH SS
  0099:1bdf  PUSH AX
  0099:1be0  CALLF 0x0099:1a56
  0099:1be5  JMP 0x0099:1c0a
  0099:1be7  LES BX,[BP + 0x8]
  0099:1bea  PUSH ES
  0099:1beb  PUSH BX
  0099:1bec  LEA AX,[BP + -0x37]
  0099:1bef  PUSH SS
  0099:1bf0  PUSH AX
  0099:1bf1  CALL 0x0099:1b26
  0099:1bf4  JMP 0x0099:1c26
  0099:1bf6  MOV word ptr [BP + -0x2],0xfef9
  0099:1bfb  JMP 0x0099:1c0d
  0099:1bfd  LES BX,[BP + 0x8]
  0099:1c00  PUSH ES
  0099:1c01  PUSH BX
  0099:1c02  LEA AX,[BP + -0x37]
  0099:1c05  PUSH SS
  0099:1c06  PUSH AX
  0099:1c07  CALL 0x0099:1937
  0099:1c0a  MOV word ptr [BP + -0x2],AX
  0099:1c0d  MOV AX,word ptr [BP + -0x2]
  0099:1c10  CMP AX,-0x1
  0099:1c13  JG 0x0099:1c20
  0099:1c15  LES BX,[BP + 0x8]
  0099:1c18  PUSH ES
  0099:1c19  PUSH BX
  0099:1c1a  PUSH AX
  0099:1c1b  CALLF 0x0182:0002
  0099:1c20  JMP 0x0099:1b8f
  0099:1c23  MOV AX,0x2
  0099:1c26  MOV SP,BP
  0099:1c28  POP BP
  0099:1c29  POP DS
  0099:1c2a  RETF 0x4
