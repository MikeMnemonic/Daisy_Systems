
FUN_00ad_0002:
  00ad:0002  PUSH BP
  00ad:0003  MOV BP,SP
  00ad:0005  SUB SP,0x32
  00ad:0008  LES BX,[BP + 0x4]
  00ad:000b  LES AX,ES:[BX + 0x4]
  00ad:000f  MOV word ptr [BP + -0x8],AX
  00ad:0012  MOV word ptr [BP + -0x6],ES
  00ad:0015  LES BX,[BP + 0x4]
  00ad:0018  LES AX,ES:[BX]
  00ad:001b  MOV word ptr [BP + -0xc],AX
  00ad:001e  MOV word ptr [BP + -0xa],ES
  00ad:0021  LES BX,[BP + 0x4]
  00ad:0024  LES AX,ES:[BX + 0xc]
  00ad:0028  MOV word ptr [BP + -0x10],AX
  00ad:002b  MOV word ptr [BP + -0xe],ES
  00ad:002e  LES BX,[BP + 0x8]
  00ad:0031  LES AX,ES:[BX + 0x2]
  00ad:0035  MOV word ptr [BP + -0x4],AX
  00ad:0038  MOV word ptr [BP + -0x2],ES
  00ad:003b  LES BX,[BP + 0x4]
  00ad:003e  MOV AL,byte ptr ES:[BX + 0x14]
  00ad:0042  RCR AL,0x1
  00ad:0044  JNC 0x00ad:0049
  00ad:0046  JMP 0x00ad:021d
  00ad:0049  LES AX,[BP + -0x8]
  00ad:004c  MOV DI,ES
  00ad:004e  OR DI,AX
  00ad:0050  JZ 0x00ad:007d
  00ad:0052  MOV BX,AX
  00ad:0054  MOV CX,word ptr ES:[BX + 0x6]
  00ad:0058  SUB CX,word ptr ES:[BX + 0x1]
  00ad:005c  LES SI,[BP + -0xc]
  00ad:005f  ADD CX,word ptr ES:[SI + 0x1]
  00ad:0063  LES BX,[BP + -0x10]
  00ad:0066  SUB CX,word ptr ES:[BX + 0x1]
  00ad:006a  PUSH CX
  00ad:006b  LES BX,[BP + -0x8]
  00ad:006e  PUSH ES
  00ad:006f  PUSH BX
  00ad:0070  CALLF 0x0164:0002
  00ad:0075  POP CX
  00ad:0076  SUB CX,AX
  00ad:0078  MOV word ptr [BP + -0x22],CX
  00ad:007b  JMP 0x00ad:0087
  00ad:007d  LES BX,[BP + -0xc]
  00ad:0080  MOV AX,word ptr ES:[BX + 0x1]
  00ad:0084  MOV word ptr [BP + -0x22],AX
  00ad:0087  MOV AX,word ptr [BP + -0x6]
  00ad:008a  OR AX,word ptr [BP + -0x8]
  00ad:008d  JNZ 0x00ad:00a9
  00ad:008f  LES BX,[BP + 0x8]
  00ad:0092  PUSH ES
  00ad:0093  PUSH BX
  00ad:0094  MOV AL,0x1
  00ad:0096  PUSH AX
  00ad:0097  CALLF 0x0162:0002
  00ad:009c  MOV word ptr [BP + -0x30],AX
  00ad:009f  OR AX,AX
  00ad:00a1  JNZ 0x00ad:00b3
  00ad:00a3  MOV AX,0xfebc
  00ad:00a6  JMP 0x00ad:02ed
  00ad:00a9  LES BX,[BP + -0x8]
  00ad:00ac  MOV AX,word ptr ES:[BX + 0x3]
  00ad:00b0  MOV word ptr [BP + -0x30],AX
  00ad:00b3  LES BX,[BP + 0x8]
  00ad:00b6  PUSH ES
  00ad:00b7  PUSH BX
  00ad:00b8  PUSH word ptr [BP + -0x22]
  00ad:00bb  LEA AX,[BP + -0x18]
  00ad:00be  PUSH SS
  00ad:00bf  PUSH AX
  00ad:00c0  LEA AX,[BP + -0x14]
  00ad:00c3  PUSH SS
  00ad:00c4  PUSH AX
  00ad:00c5  PUSH word ptr [BP + -0x30]
  00ad:00c8  CALLF 0x015e:06cf
  00ad:00cd  MOV word ptr [BP + -0x2c],AX
  00ad:00d0  CMP AX,0x2
  00ad:00d3  JL 0x00ad:00a6
  00ad:00d5  LES BX,[BP + -0xc]
  00ad:00d8  PUSH ES
  00ad:00d9  PUSH BX
  00ad:00da  MOV AX,0x12
  00ad:00dd  PUSH AX
  00ad:00de  CALLF 0x01e2:0002
  00ad:00e3  MOV word ptr [BP + -0x20],BX
  00ad:00e6  MOV word ptr [BP + -0x1e],ES
  00ad:00e9  LES BX,[BP + -0x8]
  00ad:00ec  PUSH ES
  00ad:00ed  PUSH BX
  00ad:00ee  LES BX,[BP + -0x20]
  00ad:00f1  PUSH ES
  00ad:00f2  PUSH BX
  00ad:00f3  LES BX,[BP + -0xc]
  00ad:00f6  PUSH word ptr ES:[BX + 0xa]
  00ad:00fa  PUSH word ptr ES:[BX + 0xc]
  00ad:00fe  LEA AX,[BP + -0x24]
  00ad:0101  PUSH SS
  00ad:0102  PUSH AX
  00ad:0103  LEA AX,[BP + -0x26]
  00ad:0106  PUSH SS
  00ad:0107  PUSH AX
  00ad:0108  LEA AX,[BP + -0x28]
  00ad:010b  PUSH SS
  00ad:010c  PUSH AX
  00ad:010d  LEA AX,[BP + -0x2a]
  00ad:0110  PUSH SS
  00ad:0111  PUSH AX
  00ad:0112  CALLF 0x00b1:049d
  00ad:0117  LES BX,[BP + -0x14]
  00ad:011a  MOV byte ptr ES:[BX],0x4
  00ad:011e  LES SI,[BP + -0x4]
  00ad:0121  CMP byte ptr ES:[SI + 0x3],0x0
  00ad:0126  JNZ 0x00ad:0132
  00ad:0128  LES BX,[BP + -0x14]
  00ad:012b  MOV byte ptr ES:[BX + 0x5],0x3
  00ad:0130  JMP 0x00ad:013a
  00ad:0132  LES BX,[BP + -0x14]
  00ad:0135  MOV byte ptr ES:[BX + 0x5],0x4
  00ad:013a  MOV AX,word ptr [BP + -0x24]
  00ad:013d  LES BX,[BP + -0x14]
  00ad:0140  MOV word ptr ES:[BX + 0x8],AX
  00ad:0144  MOV CX,word ptr [BP + -0x26]
  00ad:0147  MOV word ptr ES:[BX + 0xa],CX
  00ad:014b  MOV DX,word ptr [BP + -0x2a]
  00ad:014e  SUB DX,CX
  00ad:0150  INC DX
  00ad:0151  MOV word ptr ES:[BX + 0xc],DX
  00ad:0155  MOV CX,word ptr [BP + -0x28]
  00ad:0158  SUB CX,AX
  00ad:015a  INC CX
  00ad:015b  MOV word ptr ES:[BX + 0xe],CX
  00ad:015f  MOV word ptr ES:[BX + 0x10],0x0
  00ad:0165  PUSH ES
  00ad:0166  PUSH BX
  00ad:0167  PUSH word ptr ES:[BX + 0x1]
  00ad:016b  CALLF 0x01e2:0002
  00ad:0170  PUSH ES
  00ad:0171  LES SI,[BP + -0xc]
  00ad:0174  MOV CX,word ptr ES:[SI + 0x1]
  00ad:0178  MOV DI,BX
  00ad:017a  LES SI,[BP + -0xc]
  00ad:017d  PUSH DS
  00ad:017e  PUSH ES
  00ad:017f  MOV ES,word ptr [BP + -0x34]
  00ad:0182  POP DS
  00ad:0183  CLD
  00ad:0184  MOVSB.REP ES:DI,SI
  00ad:0186  POP DS
  00ad:0187  POP CX
  00ad:0188  LES AX,[BP + -0x8]
  00ad:018b  MOV DI,ES
  00ad:018d  OR DI,AX
  00ad:018f  JZ 0x00ad:01e2
  00ad:0191  CMP word ptr [BP + -0x22],0x12
  00ad:0195  JBE 0x00ad:01e2
  00ad:0197  PUSH ES
  00ad:0198  PUSH AX
  00ad:0199  MOV BX,AX
  00ad:019b  MOV AX,word ptr ES:[BX + 0x1]
  00ad:019f  LES BX,[BP + -0x10]
  00ad:01a2  ADD AX,word ptr ES:[BX + 0x1]
  00ad:01a6  PUSH AX
  00ad:01a7  CALLF 0x01e2:0002
  00ad:01ac  PUSH BX
  00ad:01ad  PUSH ES
  00ad:01ae  LES DI,[BP + -0x14]
  00ad:01b1  PUSH ES
  00ad:01b2  PUSH DI
  00ad:01b3  LES SI,[BP + -0x8]
  00ad:01b6  MOV AX,word ptr ES:[SI + 0x1]
  00ad:01ba  LES SI,[BP + -0xc]
  00ad:01bd  ADD AX,word ptr ES:[SI + 0x1]
  00ad:01c1  PUSH AX
  00ad:01c2  CALLF 0x01e2:0002
  00ad:01c7  MOV CX,word ptr [BP + -0x22]
  00ad:01ca  PUSH ES
  00ad:01cb  LES SI,[BP + -0xc]
  00ad:01ce  SUB CX,word ptr ES:[SI + 0x1]
  00ad:01d2  MOV DI,BX
  00ad:01d4  MOV SI,word ptr [BP + -0x34]
  00ad:01d7  POP ES
  00ad:01d8  PUSH DS
  00ad:01d9  MOV DS,word ptr [BP + -0x36]
  00ad:01dc  CLD
  00ad:01dd  MOVSB.REP ES:DI,SI
  00ad:01df  POP DS
  00ad:01e0  POP CX
  00ad:01e1  POP CX
  00ad:01e2  LES BX,[BP + 0x8]
  00ad:01e5  PUSH ES
  00ad:01e6  PUSH BX
  00ad:01e7  LES AX,[BP + -0x14]
  00ad:01ea  PUSH ES
  00ad:01eb  PUSH AX
  00ad:01ec  MOV BX,AX
  00ad:01ee  LEA AX,[BX + 0x8]
  00ad:01f1  PUSH ES
  00ad:01f2  PUSH AX
  00ad:01f3  CALLF 0x016e:0002
  00ad:01f8  MOV word ptr [BP + -0x2c],AX
  00ad:01fb  CMP AX,-0x1
  00ad:01fe  JG 0x00ad:022e
  00ad:0200  LES BX,[BP + 0x8]
  00ad:0203  PUSH ES
  00ad:0204  PUSH BX
  00ad:0205  LES BX,[BP + -0x18]
  00ad:0208  PUSH ES
  00ad:0209  PUSH BX
  00ad:020a  LES BX,[BP + -0x14]
  00ad:020d  PUSH ES
  00ad:020e  PUSH BX
  00ad:020f  CALLF 0x0160:00cb
  00ad:0214  MOV word ptr [BP + -0x32],AX
  00ad:0217  MOV AX,word ptr [BP + -0x2c]
  00ad:021a  JMP 0x00ad:02ed
  00ad:021d  MOV AX,0x0
  00ad:0220  MOV DX,AX
  00ad:0222  MOV word ptr [BP + -0x18],AX
  00ad:0225  MOV word ptr [BP + -0x16],DX
  00ad:0228  MOV word ptr [BP + -0x14],AX
  00ad:022b  MOV word ptr [BP + -0x12],DX
  00ad:022e  LES AX,[BP + -0x14]
  00ad:0231  PUSH ES
  00ad:0232  LES BX,[BP + -0x4]
  00ad:0235  MOV word ptr ES:[BX + 0x3a],AX
  00ad:0239  POP DX
  00ad:023a  MOV word ptr ES:[BX + 0x3c],DX
  00ad:023e  PUSH ES
  00ad:023f  LES AX,[BP + -0x18]
  00ad:0242  PUSH ES
  00ad:0243  MOV ES,word ptr [BP + -0x34]
  00ad:0246  MOV word ptr ES:[BX + 0x3e],AX
  00ad:024a  POP DX
  00ad:024b  MOV word ptr ES:[BX + 0x40],DX
  00ad:024f  LES BX,[BP + 0x4]
  00ad:0252  LES AX,ES:[BX + 0x4]
  00ad:0256  MOV DI,ES
  00ad:0258  OR DI,AX
  00ad:025a  POP CX
  00ad:025b  JZ 0x00ad:0282
  00ad:025d  LES BX,[BP + 0x8]
  00ad:0260  PUSH ES
  00ad:0261  PUSH BX
  00ad:0262  LES BX,[BP + 0x4]
  00ad:0265  LES BX,ES:[BX + 0x4]
  00ad:0269  PUSH ES
  00ad:026a  PUSH BX
  00ad:026b  MOV AX,0x0
  00ad:026e  PUSH AX
  00ad:026f  CALLF 0x0112:0002
  00ad:0274  LES BX,[BP + 0x4]
  00ad:0277  LES BX,ES:[BX + 0x4]
  00ad:027b  PUSH ES
  00ad:027c  PUSH BX
  00ad:027d  CALLF 0x0170:0002
  00ad:0282  LES BX,[BP + 0x8]
  00ad:0285  PUSH ES
  00ad:0286  PUSH BX
  00ad:0287  MOV AX,0x0
  00ad:028a  MOV DX,AX
  00ad:028c  PUSH DX
  00ad:028d  PUSH AX
  00ad:028e  LES BX,[BP + -0xc]
  00ad:0291  PUSH ES
  00ad:0292  PUSH BX
  00ad:0293  MOV AL,0xff
  00ad:0295  PUSH AX
  00ad:0296  CALLF 0x0106:0002
  00ad:029b  LES BX,[BP + 0x8]
  00ad:029e  PUSH ES
  00ad:029f  PUSH BX
  00ad:02a0  LES BX,[BP + -0x14]
  00ad:02a3  PUSH ES
  00ad:02a4  PUSH BX
  00ad:02a5  MOV AX,0x0
  00ad:02a8  PUSH AX
  00ad:02a9  CALLF 0x0112:0002
  00ad:02ae  LES BX,[BP + 0x8]
  00ad:02b1  PUSH ES
  00ad:02b2  PUSH BX
  00ad:02b3  LES BX,[BP + -0x14]
  00ad:02b6  PUSH ES
  00ad:02b7  PUSH BX
  00ad:02b8  MOV AX,0xfffe
  00ad:02bb  PUSH AX
  00ad:02bc  CALLF 0x0112:0002
  00ad:02c1  MOV word ptr [BP + -0x2e],0x0
  00ad:02c6  LES BX,[BP + 0x8]
  00ad:02c9  PUSH ES
  00ad:02ca  PUSH BX
  00ad:02cb  LES BX,[BP + -0x14]
  00ad:02ce  PUSH ES
  00ad:02cf  PUSH BX
  00ad:02d0  LES BX,[BP + -0x8]
  00ad:02d3  PUSH ES
  00ad:02d4  PUSH BX
  00ad:02d5  LES BX,[BP + -0x18]
  00ad:02d8  PUSH ES
  00ad:02d9  PUSH BX
  00ad:02da  LES BX,[BP + 0x4]
  00ad:02dd  LES BX,ES:[BX + 0x8]
  00ad:02e1  PUSH ES
  00ad:02e2  PUSH BX
  00ad:02e3  LEA AX,[BP + -0x2e]
  00ad:02e6  PUSH SS
  00ad:02e7  PUSH AX
  00ad:02e8  CALLF 0x01a6:0002
  00ad:02ed  MOV SP,BP
  00ad:02ef  POP BP
  00ad:02f0  RET 0x8

FUN_00ad_02f3:
  00ad:02f3  PUSH BP
  00ad:02f4  MOV BP,SP
  00ad:02f6  SUB SP,0x28
  00ad:02f9  LES BX,[BP + 0x8]
  00ad:02fc  LES AX,ES:[BX + 0x2]
  00ad:0300  MOV word ptr [BP + -0x28],AX
  00ad:0303  MOV word ptr [BP + -0x26],ES
  00ad:0306  LES BX,[BP + 0x4]
  00ad:0309  LES AX,ES:[BX + 0x4]
  00ad:030d  MOV word ptr [BP + -0x4],AX
  00ad:0310  MOV word ptr [BP + -0x2],ES
  00ad:0313  MOV DI,ES
  00ad:0315  OR DI,AX
  00ad:0317  JNZ 0x00ad:031e
  00ad:0319  MOV AX,0x2
  00ad:031c  JMP 0x00ad:0396
  00ad:031e  LES BX,[BP + 0x4]
  00ad:0321  LES AX,ES:[BX + 0x20]
  00ad:0325  MOV word ptr [BP + -0x8],AX
  00ad:0328  MOV word ptr [BP + -0x6],ES
  00ad:032b  LES BX,[BP + 0x4]
  00ad:032e  LES AX,ES:[BX + 0x24]
  00ad:0332  MOV word ptr [BP + -0xc],AX
  00ad:0335  MOV word ptr [BP + -0xa],ES
  00ad:0338  LES BX,[BP + 0x4]
  00ad:033b  MOV AL,byte ptr ES:[BX + 0x14]
  00ad:033f  RCR AL,0x1
  00ad:0341  JNC 0x00ad:0399
  00ad:0343  LES AX,[BP + -0x8]
  00ad:0346  MOV DI,ES
  00ad:0348  OR DI,AX
  00ad:034a  JZ 0x00ad:037a
  00ad:034c  LES BX,[BP + 0x8]
  00ad:034f  PUSH ES
  00ad:0350  PUSH BX
  00ad:0351  LES BX,[BP + -0xc]
  00ad:0354  PUSH ES
  00ad:0355  PUSH BX
  00ad:0356  LES BX,[BP + -0x8]
  00ad:0359  PUSH ES
  00ad:035a  PUSH BX
  00ad:035b  CALLF 0x0160:00cb
  00ad:0360  MOV word ptr [BP + -0x20],AX
  00ad:0363  CMP AX,-0x1
  00ad:0366  JLE 0x00ad:0396
  00ad:0368  LES BX,[BP + 0x8]
  00ad:036b  PUSH ES
  00ad:036c  PUSH BX
  00ad:036d  CALLF 0x010e:0002
  00ad:0372  MOV word ptr [BP + -0x20],AX
  00ad:0375  CMP AX,-0x1
  00ad:0378  JLE 0x00ad:0396
  00ad:037a  LES BX,[BP + 0x8]
  00ad:037d  PUSH ES
  00ad:037e  PUSH BX
  00ad:037f  LES BX,[BP + 0x4]
  00ad:0382  LES BX,ES:[BX + 0x4]
  00ad:0386  PUSH ES
  00ad:0387  PUSH BX
  00ad:0388  LES BX,[BP + 0x4]
  00ad:038b  LES BX,ES:[BX + 0x8]
  00ad:038f  PUSH ES
  00ad:0390  PUSH BX
  00ad:0391  CALLF 0x0027:16a1
  00ad:0396  JMP 0x00ad:0568
  00ad:0399  LES BX,[BP + 0x8]
  00ad:039c  PUSH ES
  00ad:039d  PUSH BX
  00ad:039e  LES BX,[BP + 0x4]
  00ad:03a1  LES BX,ES:[BX + 0x4]
  00ad:03a5  PUSH ES
  00ad:03a6  PUSH BX
  00ad:03a7  LES BX,[BP + 0x4]
  00ad:03aa  LES BX,ES:[BX + 0x8]
  00ad:03ae  PUSH ES
  00ad:03af  PUSH BX
  00ad:03b0  CALLF 0x0027:16a1
  00ad:03b5  MOV word ptr [BP + -0x20],AX
  00ad:03b8  CMP AX,-0x1
  00ad:03bb  JLE 0x00ad:0396
  00ad:03bd  LES BX,[BP + 0x8]
  00ad:03c0  LEA AX,[BX + 0x9c]
  00ad:03c4  MOV word ptr [BP + -0x10],AX
  00ad:03c7  MOV word ptr [BP + -0xe],ES
  00ad:03ca  MOV BX,AX
  00ad:03cc  MOV AX,word ptr ES:[BX + 0x8]
  00ad:03d0  MOV word ptr [BP + -0x12],AX
  00ad:03d3  LES BX,[BP + 0x8]
  00ad:03d6  PUSH ES
  00ad:03d7  PUSH BX
  00ad:03d8  LES BX,[BP + -0x8]
  00ad:03db  PUSH ES
  00ad:03dc  PUSH BX
  00ad:03dd  LES BX,[BP + -0xc]
  00ad:03e0  PUSH ES
  00ad:03e1  PUSH BX
  00ad:03e2  LEA AX,[BP + -0x12]
  00ad:03e5  PUSH SS
  00ad:03e6  PUSH AX
  00ad:03e7  LES BX,[BP + 0x4]
  00ad:03ea  PUSH word ptr ES:[BX + 0x16]
  00ad:03ee  CALLF 0x0027:0754
  00ad:03f3  MOV word ptr [BP + -0x20],AX
  00ad:03f6  CMP AX,-0x1
  00ad:03f9  JG 0x00ad:046f
  00ad:03fb  LES BX,[BP + -0x10]
  00ad:03fe  MOV CX,word ptr ES:[BX + 0x8]
  00ad:0402  MOV word ptr [BP + -0x18],CX
  00ad:0405  LES BX,[BP + 0x8]
  00ad:0408  LES DX,ES:[BX + 0x9c]
  00ad:040d  MOV word ptr [BP + -0x24],DX
  00ad:0410  MOV word ptr [BP + -0x22],ES
  00ad:0413  OR CX,CX
  00ad:0415  JNZ 0x00ad:041a
  00ad:0417  JMP 0x00ad:0568
  00ad:041a  MOV word ptr [BP + -0x1a],0x0
  00ad:041f  MOV word ptr [BP + -0x1e],0x2
  00ad:0424  MOV AX,word ptr [BP + -0x1a]
  00ad:0427  CMP word ptr [BP + -0x18],AX
  00ad:042a  JA 0x00ad:042f
  00ad:042c  JMP 0x00ad:0511
  00ad:042f  MOV CX,0x10
  00ad:0432  MUL CX
  00ad:0434  LES BX,[BP + -0x24]
  00ad:0437  MOV SI,AX
  00ad:0439  LES DX,ES:[BX + SI + 0x8]
  00ad:043d  MOV DI,ES
  00ad:043f  OR DI,DX
  00ad:0441  JZ 0x00ad:046a
  00ad:0443  LES BX,[BP + 0x8]
  00ad:0446  PUSH ES
  00ad:0447  PUSH BX
  00ad:0448  LES BX,[BP + -0x24]
  00ad:044b  LES BX,ES:[BX + SI + 0xc]
  00ad:044f  PUSH ES
  00ad:0450  PUSH BX
  00ad:0451  LES BX,[BP + -0x24]
  00ad:0454  LES BX,ES:[BX + SI + 0x8]
  00ad:0458  PUSH ES
  00ad:0459  PUSH BX
  00ad:045a  CALLF 0x0160:00cb
  00ad:045f  MOV word ptr [BP + -0x1c],AX
  00ad:0462  CMP AX,-0x1
  00ad:0465  JG 0x00ad:046a
  00ad:0467  MOV word ptr [BP + -0x1e],AX
  00ad:046a  INC word ptr [BP + -0x1a]
  00ad:046d  JMP 0x00ad:0424
  00ad:046f  LES BX,[BP + -0x28]
  00ad:0472  CMP byte ptr ES:[BX + 0x3],0x1
  00ad:0477  JZ 0x00ad:047c
  00ad:0479  JMP 0x00ad:0527
  00ad:047c  MOV AX,word ptr [BP + -0x12]
  00ad:047f  LES BX,[BP + -0x10]
  00ad:0482  MOV word ptr ES:[BX + 0x8],AX
  00ad:0486  LES BX,[BP + 0x8]
  00ad:0489  PUSH ES
  00ad:048a  PUSH BX
  00ad:048b  LES BX,[BP + -0x8]
  00ad:048e  PUSH ES
  00ad:048f  PUSH BX
  00ad:0490  MOV AL,0x3
  00ad:0492  PUSH AX
  00ad:0493  CALLF 0x0027:0e00
  00ad:0498  MOV word ptr [BP + -0x20],AX
  00ad:049b  CMP AX,-0x1
  00ad:049e  JLE 0x00ad:04a3
  00ad:04a0  JMP 0x00ad:0527
  00ad:04a3  LES BX,[BP + -0x10]
  00ad:04a6  MOV CX,word ptr ES:[BX + 0x8]
  00ad:04aa  MOV word ptr [BP + -0x18],CX
  00ad:04ad  LES BX,[BP + 0x8]
  00ad:04b0  LES DX,ES:[BX + 0x9c]
  00ad:04b5  MOV word ptr [BP + -0x24],DX
  00ad:04b8  MOV word ptr [BP + -0x22],ES
  00ad:04bb  OR CX,CX
  00ad:04bd  JZ 0x00ad:0525
  00ad:04bf  MOV word ptr [BP + -0x1a],0x0
  00ad:04c4  MOV word ptr [BP + -0x1e],0x2
  00ad:04c9  MOV AX,word ptr [BP + -0x1a]
  00ad:04cc  CMP word ptr [BP + -0x18],AX
  00ad:04cf  JBE 0x00ad:0511
  00ad:04d1  MOV CX,0x10
  00ad:04d4  MUL CX
  00ad:04d6  LES BX,[BP + -0x24]
  00ad:04d9  MOV SI,AX
  00ad:04db  LES DX,ES:[BX + SI + 0x8]
  00ad:04df  MOV DI,ES
  00ad:04e1  OR DI,DX
  00ad:04e3  JZ 0x00ad:050c
  00ad:04e5  LES BX,[BP + 0x8]
  00ad:04e8  PUSH ES
  00ad:04e9  PUSH BX
  00ad:04ea  LES BX,[BP + -0x24]
  00ad:04ed  LES BX,ES:[BX + SI + 0xc]
  00ad:04f1  PUSH ES
  00ad:04f2  PUSH BX
  00ad:04f3  LES BX,[BP + -0x24]
  00ad:04f6  LES BX,ES:[BX + SI + 0x8]
  00ad:04fa  PUSH ES
  00ad:04fb  PUSH BX
  00ad:04fc  CALLF 0x0160:00cb
  00ad:0501  MOV word ptr [BP + -0x1c],AX
  00ad:0504  CMP AX,-0x1
  00ad:0507  JG 0x00ad:050c
  00ad:0509  MOV word ptr [BP + -0x1e],AX
  00ad:050c  INC word ptr [BP + -0x1a]
  00ad:050f  JMP 0x00ad:04c9
  00ad:0511  LES BX,[BP + -0x10]
  00ad:0514  MOV word ptr ES:[BX + 0x8],0x0
  00ad:051a  MOV AX,word ptr [BP + -0x1e]
  00ad:051d  CMP AX,-0x1
  00ad:0520  JLE 0x00ad:0568
  00ad:0522  MOV AX,word ptr [BP + -0x20]
  00ad:0525  JMP 0x00ad:0568
  00ad:0527  LES BX,[BP + 0x8]
  00ad:052a  PUSH ES
  00ad:052b  PUSH BX
  00ad:052c  CALLF 0x010e:0002
  00ad:0531  MOV word ptr [BP + -0x20],AX
  00ad:0534  CMP AX,-0x1
  00ad:0537  JLE 0x00ad:0568
  00ad:0539  LES BX,[BP + -0x10]
  00ad:053c  MOV AX,word ptr ES:[BX + 0x8]
  00ad:0540  MOV word ptr [BP + -0x12],AX
  00ad:0543  LES BX,[BP + 0x8]
  00ad:0546  PUSH ES
  00ad:0547  PUSH BX
  00ad:0548  LES BX,[BP + -0x8]
  00ad:054b  PUSH ES
  00ad:054c  PUSH BX
  00ad:054d  MOV AX,0x0
  00ad:0550  MOV DX,AX
  00ad:0552  PUSH DX
  00ad:0553  PUSH AX
  00ad:0554  LES BX,[BP + -0xc]
  00ad:0557  PUSH ES
  00ad:0558  PUSH BX
  00ad:0559  PUSH DX
  00ad:055a  PUSH AX
  00ad:055b  LEA AX,[BP + -0x12]
  00ad:055e  PUSH SS
  00ad:055f  PUSH AX
  00ad:0560  CALLF 0x01a6:0002
  00ad:0565  MOV word ptr [BP + -0x20],AX
  00ad:0568  MOV SP,BP
  00ad:056a  POP BP
  00ad:056b  RET 0x8

FUN_00ad_056e:
  00ad:056e  PUSH BP
  00ad:056f  MOV BP,SP
  00ad:0571  SUB SP,0x16
  00ad:0574  LES BX,[BP + 0xe]
  00ad:0577  LES AX,ES:[BX + 0x9c]
  00ad:057c  MOV word ptr [BP + -0x8],AX
  00ad:057f  MOV word ptr [BP + -0x6],ES
  00ad:0582  LES BX,[BP + 0xe]
  00ad:0585  LEA BX,[BX + 0x9c]
  00ad:0589  MOV word ptr [BP + -0xc],BX
  00ad:058c  MOV word ptr [BP + -0xa],ES
  00ad:058f  MOV AX,0x0
  00ad:0592  MOV DX,AX
  00ad:0594  LES SI,[BP + 0xa]
  00ad:0597  MOV word ptr ES:[SI],AX
  00ad:059a  MOV word ptr ES:[SI + 0x2],DX
  00ad:059e  MOV AX,0x0
  00ad:05a1  LES BX,[BP + 0x6]
  00ad:05a4  MOV word ptr ES:[BX],AX
  00ad:05a7  LES BX,[BP + -0xc]
  00ad:05aa  MOV CX,word ptr ES:[BX + 0x8]
  00ad:05ae  OR CX,CX
  00ad:05b0  JNZ 0x00ad:05b5
  00ad:05b2  JMP 0x00ad:06b6
  00ad:05b5  LES BX,[BP + 0xa]
  00ad:05b8  PUSH ES
  00ad:05b9  PUSH BX
  00ad:05ba  SHL CX,0x1
  00ad:05bc  SHL CX,0x1
  00ad:05be  MOV DX,0x0
  00ad:05c1  PUSH DX
  00ad:05c2  PUSH CX
  00ad:05c3  PUSH AX
  00ad:05c4  CALLF 0x01fa:0087
  00ad:05c9  MOV word ptr [BP + -0x16],AX
  00ad:05cc  CMP AX,-0x1
  00ad:05cf  JG 0x00ad:05d4
  00ad:05d1  JMP 0x00ad:06b9
  00ad:05d4  LES BX,[BP + 0xa]
  00ad:05d7  LES AX,ES:[BX]
  00ad:05da  MOV word ptr [BP + -0x4],AX
  00ad:05dd  MOV word ptr [BP + -0x2],ES
  00ad:05e0  MOV word ptr [BP + -0x12],0x0
  00ad:05e5  LES BX,[BP + -0xc]
  00ad:05e8  MOV AX,word ptr ES:[BX + 0x8]
  00ad:05ec  DEC AX
  00ad:05ed  MOV CX,word ptr [BP + -0x12]
  00ad:05f0  CMP AX,CX
  00ad:05f2  JNC 0x00ad:05f7
  00ad:05f4  JMP 0x00ad:06b6
  00ad:05f7  MOV word ptr [BP + -0x14],0x0
  00ad:05fc  CMP byte ptr [BP + 0x4],0xff
  00ad:0600  JNZ 0x00ad:0642
  00ad:0602  MOV AX,CX
  00ad:0604  MOV CX,0x10
  00ad:0607  MUL CX
  00ad:0609  LES BX,[BP + -0x8]
  00ad:060c  MOV SI,AX
  00ad:060e  LES AX,ES:[BX + SI + 0x8]
  00ad:0612  MOV word ptr [BP + -0x10],AX
  00ad:0615  MOV word ptr [BP + -0xe],ES
  00ad:0618  LES BX,[BP + -0xc]
  00ad:061b  MOV AX,word ptr [BP + -0x14]
  00ad:061e  CMP word ptr ES:[BX + 0x8],AX
  00ad:0622  JBE 0x00ad:0683
  00ad:0624  MOV CX,0x10
  00ad:0627  MUL CX
  00ad:0629  LES BX,[BP + -0x8]
  00ad:062c  MOV SI,AX
  00ad:062e  LES AX,ES:[BX + SI]
  00ad:0631  MOV SI,ES
  00ad:0633  CMP SI,word ptr [BP + -0xe]
  00ad:0636  JNZ 0x00ad:063b
  00ad:0638  CMP AX,word ptr [BP + -0x10]
  00ad:063b  JZ 0x00ad:0683
  00ad:063d  INC word ptr [BP + -0x14]
  00ad:0640  JMP 0x00ad:0618
  00ad:0642  MOV AX,word ptr [BP + -0x12]
  00ad:0645  MOV CX,0x10
  00ad:0648  MUL CX
  00ad:064a  LES BX,[BP + -0x8]
  00ad:064d  MOV SI,AX
  00ad:064f  LES AX,ES:[BX + SI]
  00ad:0652  MOV word ptr [BP + -0x10],AX
  00ad:0655  MOV word ptr [BP + -0xe],ES
  00ad:0658  LES BX,[BP + -0xc]
  00ad:065b  MOV AX,word ptr [BP + -0x14]
  00ad:065e  CMP word ptr ES:[BX + 0x8],AX
  00ad:0662  JBE 0x00ad:0683
  00ad:0664  MOV CX,0x10
  00ad:0667  MUL CX
  00ad:0669  LES BX,[BP + -0x8]
  00ad:066c  MOV SI,AX
  00ad:066e  LES AX,ES:[BX + SI + 0x8]
  00ad:0672  MOV SI,ES
  00ad:0674  CMP SI,word ptr [BP + -0xe]
  00ad:0677  JNZ 0x00ad:067c
  00ad:0679  CMP AX,word ptr [BP + -0x10]
  00ad:067c  JZ 0x00ad:0683
  00ad:067e  INC word ptr [BP + -0x14]
  00ad:0681  JMP 0x00ad:0658
  00ad:0683  LES BX,[BP + -0xc]
  00ad:0686  MOV AX,word ptr ES:[BX + 0x8]
  00ad:068a  CMP AX,word ptr [BP + -0x14]
  00ad:068d  JA 0x00ad:06ae
  00ad:068f  LES BX,[BP + 0x6]
  00ad:0692  MOV SI,word ptr ES:[BX]
  00ad:0695  SHL SI,0x1
  00ad:0697  SHL SI,0x1
  00ad:0699  LES AX,[BP + -0x10]
  00ad:069c  PUSH ES
  00ad:069d  LES BX,[BP + -0x4]
  00ad:06a0  MOV word ptr ES:[BX + SI],AX
  00ad:06a3  POP DX
  00ad:06a4  MOV word ptr ES:[BX + SI + 0x2],DX
  00ad:06a8  LES BX,[BP + 0x6]
  00ad:06ab  INC word ptr ES:[BX]
  00ad:06ae  INC word ptr [BP + -0x12]
  00ad:06b1  JZ 0x00ad:06b6
  00ad:06b3  JMP 0x00ad:05e5
  00ad:06b6  MOV AX,0x2
  00ad:06b9  MOV SP,BP
  00ad:06bb  POP BP
  00ad:06bc  RET 0xe

FUN_00ad_06bf:
  00ad:06bf  PUSH BP
  00ad:06c0  MOV BP,SP
  00ad:06c2  SUB SP,0x10
  00ad:06c5  LES BX,[BP + 0x8]
  00ad:06c8  PUSH ES
  00ad:06c9  PUSH BX
  00ad:06ca  MOV AX,0x12
  00ad:06cd  PUSH AX
  00ad:06ce  CALLF 0x01e2:0002
  00ad:06d3  MOV word ptr [BP + -0x4],BX
  00ad:06d6  MOV word ptr [BP + -0x2],ES
  00ad:06d9  CMP byte ptr ES:[BX],0x3
  00ad:06dd  JBE 0x00ad:06e2
  00ad:06df  JMP 0x00ad:0831
  00ad:06e2  LES BX,[BP + 0x4]
  00ad:06e5  LES AX,ES:[BX]
  00ad:06e8  MOV word ptr [BP + -0x8],AX
  00ad:06eb  MOV word ptr [BP + -0x6],ES
  00ad:06ee  MOV DI,ES
  00ad:06f0  OR DI,AX
  00ad:06f2  JZ 0x00ad:0755
  00ad:06f4  MOV BX,AX
  00ad:06f6  PUSH word ptr ES:[BX]
  00ad:06f9  LES BX,[BP + -0x4]
  00ad:06fc  PUSH word ptr ES:[BX]
  00ad:06ff  CALLF 0x01e0:0002
  00ad:0704  MOV byte ptr [BP + -0xf],AL
  00ad:0707  LES BX,[BP + -0x8]
  00ad:070a  DEC word ptr ES:[BX + 0x1]
  00ad:070e  CMP AL,0x6
  00ad:0710  JZ 0x00ad:0716
  00ad:0712  CMP AL,0x3
  00ad:0714  JNZ 0x00ad:0755
  00ad:0716  LES BX,[BP + -0x4]
  00ad:0719  MOV AL,byte ptr ES:[BX]
  00ad:071c  LES SI,[BP + -0x8]
  00ad:071f  CMP AL,byte ptr ES:[SI]
  00ad:0722  JNZ 0x00ad:0733
  00ad:0724  PUSH ES
  00ad:0725  LES BX,[BP + -0x4]
  00ad:0728  MOV AX,word ptr ES:[BX + 0x1]
  00ad:072c  POP ES
  00ad:072d  ADD word ptr ES:[SI + 0x1],AX
  00ad:0731  JMP 0x00ad:0741
  00ad:0733  LES BX,[BP + 0x10]
  00ad:0736  PUSH ES
  00ad:0737  PUSH BX
  00ad:0738  MOV AX,0xfeda
  00ad:073b  PUSH AX
  00ad:073c  CALLF 0x0182:0002
  00ad:0741  LES BX,[BP + -0x4]
  00ad:0744  PUSH ES
  00ad:0745  PUSH BX
  00ad:0746  MOV AX,0x4
  00ad:0749  PUSH AX
  00ad:074a  CALLF 0x01e2:0002
  00ad:074f  MOV word ptr [BP + -0x4],BX
  00ad:0752  MOV word ptr [BP + -0x2],ES
  00ad:0755  LES AX,[BP + 0xc]
  00ad:0758  PUSH ES
  00ad:0759  PUSH AX
  00ad:075a  MOV BX,AX
  00ad:075c  MOV AX,word ptr ES:[BX + 0x1]
  00ad:0760  DEC AX
  00ad:0761  PUSH AX
  00ad:0762  CALLF 0x01e2:0002
  00ad:0767  MOV word ptr [BP + -0xc],BX
  00ad:076a  MOV word ptr [BP + -0xa],ES
  00ad:076d  LES AX,[BP + 0x8]
  00ad:0770  PUSH ES
  00ad:0771  PUSH AX
  00ad:0772  MOV BX,AX
  00ad:0774  PUSH word ptr ES:[BX + 0x1]
  00ad:0778  CALLF 0x01e2:0002
  00ad:077d  PUSH ES
  00ad:077e  PUSH BX
  00ad:077f  LES BX,[BP + -0x4]
  00ad:0782  PUSH ES
  00ad:0783  PUSH BX
  00ad:0784  CALLF 0x01e2:0026
  00ad:0789  MOV word ptr [BP + -0xe],AX
  00ad:078c  MOV CX,AX
  00ad:078e  LES SI,[BP + -0x4]
  00ad:0791  PUSH ES
  00ad:0792  LES DI,[BP + -0xc]
  00ad:0795  PUSH DS
  00ad:0796  MOV DS,word ptr [BP + -0x12]
  00ad:0799  CLD
  00ad:079a  MOVSB.REP ES:DI,SI
  00ad:079c  POP DS
  00ad:079d  POP CX
  00ad:079e  MOV AX,word ptr [BP + -0x6]
  00ad:07a1  OR AX,word ptr [BP + -0x8]
  00ad:07a4  JNZ 0x00ad:07d0
  00ad:07a6  LES AX,[BP + -0xc]
  00ad:07a9  MOV word ptr [BP + -0x8],AX
  00ad:07ac  MOV word ptr [BP + -0x6],ES
  00ad:07af  MOV BX,AX
  00ad:07b1  MOV CL,byte ptr ES:[BX]
  00ad:07b4  PUSH CX
  00ad:07b5  PUSH CX
  00ad:07b6  CALLF 0x01e0:0002
  00ad:07bb  LES BX,[BP + -0x8]
  00ad:07be  MOV byte ptr ES:[BX + 0x3],AL
  00ad:07c2  LES BX,[BP + -0xc]
  00ad:07c5  PUSH ES
  00ad:07c6  PUSH BX
  00ad:07c7  MOV AX,word ptr [BP + -0xe]
  00ad:07ca  DEC AX
  00ad:07cb  SUB AX,0x4
  00ad:07ce  JMP 0x00ad:07f8
  00ad:07d0  LES AX,[BP + -0xc]
  00ad:07d3  MOV word ptr [BP + -0x8],AX
  00ad:07d6  MOV word ptr [BP + -0x6],ES
  00ad:07d9  MOV CL,byte ptr [BP + -0xf]
  00ad:07dc  CMP CL,0x6
  00ad:07df  JZ 0x00ad:07ec
  00ad:07e1  CMP CL,0x3
  00ad:07e4  JZ 0x00ad:07ec
  00ad:07e6  MOV BX,AX
  00ad:07e8  MOV byte ptr ES:[BX + 0x3],CL
  00ad:07ec  LES BX,[BP + 0x4]
  00ad:07ef  LES BX,ES:[BX]
  00ad:07f2  PUSH ES
  00ad:07f3  PUSH BX
  00ad:07f4  MOV AX,word ptr [BP + -0xe]
  00ad:07f7  DEC AX
  00ad:07f8  PUSH AX
  00ad:07f9  CALLF 0x01e2:0002
  00ad:07fe  PUSH ES
  00ad:07ff  LES SI,[BP + 0x4]
  00ad:0802  MOV word ptr ES:[SI],BX
  00ad:0805  POP DX
  00ad:0806  MOV word ptr ES:[SI + 0x2],DX
  00ad:080a  LES BX,[BP + -0xc]
  00ad:080d  PUSH ES
  00ad:080e  PUSH BX
  00ad:080f  PUSH word ptr [BP + -0xe]
  00ad:0812  CALLF 0x01e2:0002
  00ad:0817  PUSH ES
  00ad:0818  PUSH BX
  00ad:0819  LES BX,[BP + 0xc]
  00ad:081c  PUSH ES
  00ad:081d  PUSH BX
  00ad:081e  CALLF 0x01e2:0026
  00ad:0823  LES BX,[BP + 0xc]
  00ad:0826  MOV word ptr ES:[BX + 0x1],AX
  00ad:082a  SUB AX,0xe
  00ad:082d  MOV word ptr ES:[BX + 0xf],AX
  00ad:0831  MOV SP,BP
  00ad:0833  POP BP
  00ad:0834  RET 0x10

FUN_00ad_0837:
  00ad:0837  PUSH BP
  00ad:0838  MOV BP,SP
  00ad:083a  SUB SP,0x14
  00ad:083d  LES BX,[BP + 0x8]
  00ad:0840  LES AX,ES:[BX + 0x38]
  00ad:0844  MOV word ptr [BP + -0xc],AX
  00ad:0847  MOV word ptr [BP + -0xa],ES
  00ad:084a  LES BX,[BP + 0x4]
  00ad:084d  LES AX,ES:[BX + 0x38]
  00ad:0851  MOV word ptr [BP + -0x4],AX
  00ad:0854  MOV word ptr [BP + -0x2],ES
  00ad:0857  LES BX,[BP + 0x4]
  00ad:085a  LES AX,ES:[BX]
  00ad:085d  MOV word ptr [BP + -0x8],AX
  00ad:0860  MOV word ptr [BP + -0x6],ES
  00ad:0863  LES SI,[BP + -0x4]
  00ad:0866  PUSH ES
  00ad:0867  LES DI,[BP + -0xc]
  00ad:086a  MOV CX,0x12
  00ad:086d  PUSH DS
  00ad:086e  MOV DS,word ptr [BP + -0x16]
  00ad:0871  CLD
  00ad:0872  MOVSB.REP ES:DI,SI
  00ad:0874  POP DS
  00ad:0875  POP CX
  00ad:0876  MOV AX,0x13
  00ad:0879  LES BX,[BP + -0xc]
  00ad:087c  MOV word ptr ES:[BX + 0x1],AX
  00ad:0880  SUB AX,0xe
  00ad:0883  MOV word ptr ES:[BX + 0xf],AX
  00ad:0887  PUSH ES
  00ad:0888  PUSH BX
  00ad:0889  MOV AX,0x13
  00ad:088c  DEC AX
  00ad:088d  PUSH AX
  00ad:088e  CALLF 0x01e2:0002
  00ad:0893  MOV word ptr [BP + -0x14],BX
  00ad:0896  MOV word ptr [BP + -0x12],ES
  00ad:0899  MOV byte ptr ES:[BX],0x4
  00ad:089d  MOV AX,0x0
  00ad:08a0  MOV DX,AX
  00ad:08a2  MOV word ptr [BP + -0x14],AX
  00ad:08a5  MOV word ptr [BP + -0x12],DX
  00ad:08a8  LES BX,[BP + 0x4]
  00ad:08ab  CMP byte ptr ES:[BX + 0x2c],0xff
  00ad:08b0  JNZ 0x00ad:08cf
  00ad:08b2  LES BX,[BP + 0x8]
  00ad:08b5  PUSH ES
  00ad:08b6  PUSH BX
  00ad:08b7  LES BX,[BP + -0xc]
  00ad:08ba  PUSH ES
  00ad:08bb  PUSH BX
  00ad:08bc  LES BX,[BP + 0x4]
  00ad:08bf  LES BX,ES:[BX + 0x38]
  00ad:08c3  PUSH ES
  00ad:08c4  PUSH BX
  00ad:08c5  LEA AX,[BP + -0x14]
  00ad:08c8  PUSH SS
  00ad:08c9  PUSH AX
  00ad:08ca  CALL 0x00ad:06bf
  00ad:08cd  JMP 0x00ad:08ea
  00ad:08cf  LES BX,[BP + -0x8]
  00ad:08d2  MOV AX,word ptr ES:[BX + 0xa]
  00ad:08d6  LES SI,[BP + -0xc]
  00ad:08d9  MOV word ptr ES:[SI + 0xa],AX
  00ad:08dd  PUSH ES
  00ad:08de  LES BX,[BP + -0x8]
  00ad:08e1  MOV AX,word ptr ES:[BX + 0xc]
  00ad:08e5  POP ES
  00ad:08e6  MOV word ptr ES:[SI + 0xc],AX
  00ad:08ea  LES BX,[BP + 0x8]
  00ad:08ed  PUSH ES
  00ad:08ee  PUSH BX
  00ad:08ef  LES BX,[BP + -0xc]
  00ad:08f2  PUSH ES
  00ad:08f3  PUSH BX
  00ad:08f4  LES BX,[BP + 0x4]
  00ad:08f7  LES BX,ES:[BX]
  00ad:08fa  PUSH ES
  00ad:08fb  PUSH BX
  00ad:08fc  LEA AX,[BP + -0x14]
  00ad:08ff  PUSH SS
  00ad:0900  PUSH AX
  00ad:0901  CALL 0x00ad:06bf
  00ad:0904  LES BX,[BP + 0x8]
  00ad:0907  PUSH ES
  00ad:0908  PUSH BX
  00ad:0909  LES BX,[BP + -0xc]
  00ad:090c  PUSH ES
  00ad:090d  PUSH BX
  00ad:090e  LES BX,[BP + 0x4]
  00ad:0911  LES BX,ES:[BX + 0x3c]
  00ad:0915  PUSH ES
  00ad:0916  PUSH BX
  00ad:0917  LEA AX,[BP + -0x14]
  00ad:091a  PUSH SS
  00ad:091b  PUSH AX
  00ad:091c  CALL 0x00ad:06bf
  00ad:091f  LES BX,[BP + 0x4]
  00ad:0922  LES AX,ES:[BX + 0x20]
  00ad:0926  MOV word ptr [BP + -0x10],AX
  00ad:0929  MOV word ptr [BP + -0xe],ES
  00ad:092c  PUSH ES
  00ad:092d  PUSH AX
  00ad:092e  MOV BX,AX
  00ad:0930  PUSH word ptr ES:[BX + 0x1]
  00ad:0934  CALLF 0x01e2:0002
  00ad:0939  MOV DI,BX
  00ad:093b  PUSH ES
  00ad:093c  LES SI,[BP + 0x4]
  00ad:093f  MOV CX,0x48
  00ad:0942  PUSH DS
  00ad:0943  PUSH ES
  00ad:0944  MOV ES,word ptr [BP + -0x16]
  00ad:0947  POP DS
  00ad:0948  CLD
  00ad:0949  MOVSB.REP ES:DI,SI
  00ad:094b  POP DS
  00ad:094c  POP CX
  00ad:094d  MOV AX,0x0
  00ad:0950  MOV DX,AX
  00ad:0952  LES BX,[BP + 0x4]
  00ad:0955  MOV word ptr ES:[BX + 0x40],AX
  00ad:0959  MOV word ptr ES:[BX + 0x42],DX
  00ad:095d  MOV word ptr ES:[BX + 0x3c],AX
  00ad:0961  MOV word ptr ES:[BX + 0x3e],DX
  00ad:0965  MOV word ptr ES:[BX + 0x38],AX
  00ad:0969  MOV word ptr ES:[BX + 0x3a],DX
  00ad:096d  PUSH ES
  00ad:096e  LES AX,[BP + -0xc]
  00ad:0971  PUSH ES
  00ad:0972  MOV ES,word ptr [BP + -0x16]
  00ad:0975  MOV word ptr ES:[BX],AX
  00ad:0978  POP DX
  00ad:0979  MOV word ptr ES:[BX + 0x2],DX
  00ad:097d  POP CX
  00ad:097e  MOV SP,BP
  00ad:0980  POP BP
  00ad:0981  RET 0x8

FUN_00ad_0984:
  00ad:0984  PUSH BP
  00ad:0985  MOV BP,SP
  00ad:0987  SUB SP,0x1a
  00ad:098a  LES BX,[BP + 0xe]
  00ad:098d  LEA AX,[BX + 0x9c]
  00ad:0991  MOV word ptr [BP + -0x8],AX
  00ad:0994  MOV word ptr [BP + -0x6],ES
  00ad:0997  LES BX,[BP + 0xe]
  00ad:099a  PUSH ES
  00ad:099b  PUSH BX
  00ad:099c  LEA AX,[BP + -0x10]
  00ad:099f  PUSH SS
  00ad:09a0  PUSH AX
  00ad:09a1  LEA AX,[BP + -0x12]
  00ad:09a4  PUSH SS
  00ad:09a5  PUSH AX
  00ad:09a6  MOV AL,0x0
  00ad:09a8  PUSH AX
  00ad:09a9  CALL 0x00ad:056e
  00ad:09ac  MOV word ptr [BP + -0x18],AX
  00ad:09af  CMP AX,-0x1
  00ad:09b2  JG 0x00ad:09b7
  00ad:09b4  JMP 0x00ad:0a9c
  00ad:09b7  MOV word ptr [BP + -0x18],0x2
  00ad:09bc  MOV word ptr [BP + -0x16],0x0
  00ad:09c1  MOV AX,word ptr [BP + -0xe]
  00ad:09c4  OR AX,word ptr [BP + -0x10]
  00ad:09c7  JZ 0x00ad:0a2a
  00ad:09c9  MOV AX,word ptr [BP + -0x16]
  00ad:09cc  CMP word ptr [BP + -0x12],AX
  00ad:09cf  JBE 0x00ad:0a2a
  00ad:09d1  CMP word ptr [BP + -0x18],-0x1
  00ad:09d5  JLE 0x00ad:0a2a
  00ad:09d7  SHL AX,0x1
  00ad:09d9  SHL AX,0x1
  00ad:09db  LES BX,[BP + -0x10]
  00ad:09de  MOV SI,AX
  00ad:09e0  LES AX,ES:[BX + SI]
  00ad:09e3  MOV word ptr [BP + -0xc],AX
  00ad:09e6  MOV word ptr [BP + -0xa],ES
  00ad:09e9  MOV DI,ES
  00ad:09eb  OR DI,AX
  00ad:09ed  JZ 0x00ad:0a25
  00ad:09ef  MOV BX,AX
  00ad:09f1  CMP byte ptr ES:[BX + 0x5],0x4
  00ad:09f6  JNZ 0x00ad:0a25
  00ad:09f8  LES SI,[BP + -0x8]
  00ad:09fb  MOV AX,word ptr ES:[SI + 0x8]
  00ad:09ff  MOV word ptr [BP + -0x14],AX
  00ad:0a02  LES BX,[BP + 0xe]
  00ad:0a05  PUSH ES
  00ad:0a06  PUSH BX
  00ad:0a07  LES BX,[BP + -0xc]
  00ad:0a0a  PUSH ES
  00ad:0a0b  PUSH BX
  00ad:0a0c  MOV AX,0x0
  00ad:0a0f  MOV DX,AX
  00ad:0a11  PUSH DX
  00ad:0a12  PUSH AX
  00ad:0a13  LEA CX,[BP + -0x14]
  00ad:0a16  PUSH SS
  00ad:0a17  PUSH CX
  00ad:0a18  PUSH DX
  00ad:0a19  PUSH AX
  00ad:0a1a  MOV AL,0x0
  00ad:0a1c  PUSH AX
  00ad:0a1d  CALLF 0x0027:12a4
  00ad:0a22  MOV word ptr [BP + -0x18],AX
  00ad:0a25  INC word ptr [BP + -0x16]
  00ad:0a28  JMP 0x00ad:09c9
  00ad:0a2a  MOV AX,word ptr [BP + 0x8]
  00ad:0a2d  OR AX,word ptr [BP + 0x6]
  00ad:0a30  JZ 0x00ad:0a86
  00ad:0a32  CMP word ptr [BP + -0x18],-0x1
  00ad:0a36  JLE 0x00ad:0a86
  00ad:0a38  MOV word ptr [BP + -0x16],0x0
  00ad:0a3d  MOV AX,word ptr [BP + -0x16]
  00ad:0a40  CMP word ptr [BP + 0x4],AX
  00ad:0a43  JBE 0x00ad:0a86
  00ad:0a45  CMP word ptr [BP + -0x18],-0x1
  00ad:0a49  JLE 0x00ad:0a86
  00ad:0a4b  SHL AX,0x1
  00ad:0a4d  SHL AX,0x1
  00ad:0a4f  LES BX,[BP + 0x6]
  00ad:0a52  MOV SI,AX
  00ad:0a54  LES AX,ES:[BX + SI]
  00ad:0a57  MOV word ptr [BP + -0xc],AX
  00ad:0a5a  MOV word ptr [BP + -0xa],ES
  00ad:0a5d  MOV DI,ES
  00ad:0a5f  OR DI,AX
  00ad:0a61  JZ 0x00ad:0a81
  00ad:0a63  MOV BX,AX
  00ad:0a65  CMP byte ptr ES:[BX + 0x5],0x4
  00ad:0a6a  JNZ 0x00ad:0a81
  00ad:0a6c  LES BX,[BP + 0xe]
  00ad:0a6f  PUSH ES
  00ad:0a70  PUSH BX
  00ad:0a71  LES BX,[BP + -0xc]
  00ad:0a74  PUSH ES
  00ad:0a75  PUSH BX
  00ad:0a76  MOV AL,0x3
  00ad:0a78  PUSH AX
  00ad:0a79  CALLF 0x0027:0e00
  00ad:0a7e  MOV word ptr [BP + -0x18],AX
  00ad:0a81  INC word ptr [BP + -0x16]
  00ad:0a84  JMP 0x00ad:0a3d
  00ad:0a86  LES AX,[BP + -0x10]
  00ad:0a89  MOV DI,ES
  00ad:0a8b  OR DI,AX
  00ad:0a8d  JZ 0x00ad:0a99
  00ad:0a8f  PUSH ES
  00ad:0a90  PUSH AX
  00ad:0a91  CALLF 0x01fa:0090
  00ad:0a96  MOV word ptr [BP + -0x1a],AX
  00ad:0a99  MOV AX,word ptr [BP + -0x18]
  00ad:0a9c  MOV SP,BP
  00ad:0a9e  POP BP
  00ad:0a9f  RET 0xe

FUN_00ad_0aa2:
  00ad:0aa2  PUSH BP
  00ad:0aa3  MOV BP,SP
  00ad:0aa5  SUB SP,0x26
  00ad:0aa8  LES BX,[BP + 0xc]
  00ad:0aab  LES AX,ES:[BX]
  00ad:0aae  MOV word ptr [BP + -0xc],AX
  00ad:0ab1  MOV word ptr [BP + -0xa],ES
  00ad:0ab4  LES BX,[BP + 0x10]
  00ad:0ab7  LES BX,ES:[BX + 0x2]
  00ad:0abb  MOV word ptr [BP + -0x4],BX
  00ad:0abe  MOV word ptr [BP + -0x2],ES
  00ad:0ac1  CMP byte ptr ES:[BX + 0x3],0x0
  00ad:0ac6  JNZ 0x00ad:0ace
  00ad:0ac8  MOV byte ptr [BP + -0x25],0x3
  00ad:0acc  JMP 0x00ad:0ad2
  00ad:0ace  MOV byte ptr [BP + -0x25],0x4
  00ad:0ad2  MOV AX,0x0
  00ad:0ad5  MOV DX,AX
  00ad:0ad7  MOV word ptr [BP + -0x8],AX
  00ad:0ada  MOV word ptr [BP + -0x6],DX
  00ad:0add  LES BX,[BP + 0x10]
  00ad:0ae0  PUSH ES
  00ad:0ae1  PUSH BX
  00ad:0ae2  LES BX,[BP + 0xc]
  00ad:0ae5  PUSH ES
  00ad:0ae6  PUSH BX
  00ad:0ae7  LEA AX,[BP + -0x8]
  00ad:0aea  PUSH SS
  00ad:0aeb  PUSH AX
  00ad:0aec  MOV AX,0x0
  00ad:0aef  PUSH AX
  00ad:0af0  CALLF 0x0017:300a
  00ad:0af5  MOV word ptr [BP + -0x1c],AX
  00ad:0af8  CMP AX,-0x1
  00ad:0afb  JG 0x00ad:0b00
  00ad:0afd  JMP 0x00ad:0bdc
  00ad:0b00  LES BX,[BP + 0xc]
  00ad:0b03  MOV byte ptr ES:[BX + 0x12],0xff
  00ad:0b08  LES AX,ES:[BX + 0x4]
  00ad:0b0c  MOV DI,ES
  00ad:0b0e  OR DI,AX
  00ad:0b10  JZ 0x00ad:0b37
  00ad:0b12  LES BX,[BP + 0x10]
  00ad:0b15  PUSH ES
  00ad:0b16  PUSH BX
  00ad:0b17  LES BX,[BP + 0xc]
  00ad:0b1a  LES BX,ES:[BX + 0x4]
  00ad:0b1e  PUSH ES
  00ad:0b1f  PUSH BX
  00ad:0b20  MOV AX,0x0
  00ad:0b23  PUSH AX
  00ad:0b24  CALLF 0x0112:0002
  00ad:0b29  LES BX,[BP + 0xc]
  00ad:0b2c  LES BX,ES:[BX + 0x4]
  00ad:0b30  PUSH ES
  00ad:0b31  PUSH BX
  00ad:0b32  CALLF 0x0170:0002
  00ad:0b37  LES BX,[BP + -0x4]
  00ad:0b3a  MOV AL,byte ptr ES:[BX]
  00ad:0b3d  RCR AL,0x1
  00ad:0b3f  JNC 0x00ad:0b75
  00ad:0b41  LES BX,[BP + 0x10]
  00ad:0b44  PUSH ES
  00ad:0b45  PUSH BX
  00ad:0b46  LES BX,[BP + 0x8]
  00ad:0b49  PUSH ES
  00ad:0b4a  PUSH BX
  00ad:0b4b  LES BX,[BP + 0x4]
  00ad:0b4e  PUSH ES
  00ad:0b4f  PUSH BX
  00ad:0b50  MOV AL,0xff
  00ad:0b52  PUSH AX
  00ad:0b53  CALL 0x00ad:056e
  00ad:0b56  MOV word ptr [BP + -0x1c],AX
  00ad:0b59  LES BX,[BP + 0x8]
  00ad:0b5c  LES CX,ES:[BX]
  00ad:0b5f  MOV word ptr [BP + -0x18],CX
  00ad:0b62  MOV word ptr [BP + -0x16],ES
  00ad:0b65  CMP AX,-0x1
  00ad:0b68  JG 0x00ad:0b77
  00ad:0b6a  LES BX,[BP + 0x10]
  00ad:0b6d  PUSH ES
  00ad:0b6e  PUSH BX
  00ad:0b6f  PUSH AX
  00ad:0b70  CALLF 0x0182:0002
  00ad:0b75  JMP 0x00ad:0bd9
  00ad:0b77  LES BX,[BP + 0x8]
  00ad:0b7a  MOV AX,word ptr ES:[BX + 0x2]
  00ad:0b7e  OR AX,word ptr ES:[BX]
  00ad:0b81  JZ 0x00ad:0bd9
  00ad:0b83  LES BX,[BP + 0x4]
  00ad:0b86  CMP word ptr ES:[BX],0x0
  00ad:0b8a  JZ 0x00ad:0bd9
  00ad:0b8c  LES BX,[BP + 0xc]
  00ad:0b8f  MOV AL,byte ptr ES:[BX + 0x29]
  00ad:0b93  RCR AL,0x1
  00ad:0b95  JNC 0x00ad:0bd9
  00ad:0b97  MOV word ptr [BP + -0x1a],0x0
  00ad:0b9c  LES BX,[BP + 0x4]
  00ad:0b9f  MOV AX,word ptr ES:[BX]
  00ad:0ba2  DEC AX
  00ad:0ba3  MOV CX,word ptr [BP + -0x1a]
  00ad:0ba6  CMP AX,CX
  00ad:0ba8  JC 0x00ad:0bd9
  00ad:0baa  SHL CX,0x1
  00ad:0bac  SHL CX,0x1
  00ad:0bae  LES BX,[BP + -0x18]
  00ad:0bb1  MOV SI,CX
  00ad:0bb3  LES AX,ES:[BX + SI]
  00ad:0bb6  MOV word ptr [BP + -0x8],AX
  00ad:0bb9  MOV word ptr [BP + -0x6],ES
  00ad:0bbc  MOV DI,ES
  00ad:0bbe  OR DI,AX
  00ad:0bc0  JZ 0x00ad:0bd4
  00ad:0bc2  MOV BX,AX
  00ad:0bc4  MOV CL,byte ptr ES:[BX + 0x5]
  00ad:0bc8  CMP CL,byte ptr [BP + -0x25]
  00ad:0bcb  JNZ 0x00ad:0bd4
  00ad:0bcd  PUSH ES
  00ad:0bce  PUSH AX
  00ad:0bcf  CALLF 0x0170:0002
  00ad:0bd4  INC word ptr [BP + -0x1a]
  00ad:0bd7  JNZ 0x00ad:0b9c
  00ad:0bd9  MOV AX,0x2
  00ad:0bdc  MOV SP,BP
  00ad:0bde  POP BP
  00ad:0bdf  RET 0x10

DEWRTN_15_JUN_84_0be2:
  00ad:0be2  PUSH DS
  00ad:0be3  MOV DS,word ptr CS:[0x0]
  00ad:0be8  PUSH BP
  00ad:0be9  MOV BP,SP
  00ad:0beb  SUB SP,0x2e
  00ad:0bee  LES BX,[BP + 0x8]
  00ad:0bf1  LES AX,ES:[BX]
  00ad:0bf4  MOV word ptr [BP + -0x4],AX
  00ad:0bf7  MOV word ptr [BP + -0x2],ES
  00ad:0bfa  LES BX,[BP + 0xc]
  00ad:0bfd  LES AX,ES:[BX + 0x2]
  00ad:0c01  MOV word ptr [BP + -0x8],AX
  00ad:0c04  MOV word ptr [BP + -0x6],ES
  00ad:0c07  MOV BX,AX
  00ad:0c09  LEA CX,[BX + 0x1c]
  00ad:0c0c  MOV word ptr [BP + -0x14],CX
  00ad:0c0f  MOV word ptr [BP + -0x12],ES
  00ad:0c12  LES BX,[BP + -0x8]
  00ad:0c15  LEA AX,[BX + 0x18]
  00ad:0c18  MOV word ptr [BP + -0x18],AX
  00ad:0c1b  MOV word ptr [BP + -0x16],ES
  00ad:0c1e  MOV AX,0x0
  00ad:0c21  MOV DX,AX
  00ad:0c23  MOV word ptr [BP + -0xc],AX
  00ad:0c26  MOV word ptr [BP + -0xa],DX
  00ad:0c29  LES BX,[BP + 0x8]
  00ad:0c2c  MOV AL,byte ptr ES:[BX + 0x10]
  00ad:0c30  RCR AL,0x1
  00ad:0c32  JNC 0x00ad:0c43
  00ad:0c34  LES BX,[BP + 0xc]
  00ad:0c37  PUSH ES
  00ad:0c38  PUSH BX
  00ad:0c39  LES BX,[BP + 0x8]
  00ad:0c3c  PUSH ES
  00ad:0c3d  PUSH BX
  00ad:0c3e  CALL 0x00ad:02f3
  00ad:0c41  JMP 0x00ad:0c80
  00ad:0c43  LES BX,[BP + 0x8]
  00ad:0c46  MOV AL,byte ptr ES:[BX + 0x14]
  00ad:0c4a  RCR AL,0x1
  00ad:0c4c  JNC 0x00ad:0c5d
  00ad:0c4e  MOV AX,word ptr ES:[BX + 0x6]
  00ad:0c52  OR AX,word ptr ES:[BX + 0x4]
  00ad:0c56  JNZ 0x00ad:0c5d
  00ad:0c58  MOV AX,0xfec5
  00ad:0c5b  JMP 0x00ad:0c80
  00ad:0c5d  LES BX,[BP + 0xc]
  00ad:0c60  PUSH ES
  00ad:0c61  PUSH BX
  00ad:0c62  MOV AL,0x1
  00ad:0c64  PUSH AX
  00ad:0c65  CALLF 0x006d:043f
  00ad:0c6a  LES BX,[BP + 0x8]
  00ad:0c6d  MOV AL,byte ptr ES:[BX + 0x11]
  00ad:0c71  RCR AL,0x1
  00ad:0c73  JC 0x00ad:0c83
  00ad:0c75  MOV AL,byte ptr ES:[BX + 0x29]
  00ad:0c79  RCR AL,0x1
  00ad:0c7b  JC 0x00ad:0c83
  00ad:0c7d  MOV AX,0x2
  00ad:0c80  JMP 0x00ad:1044
  00ad:0c83  LES BX,[BP + 0x8]
  00ad:0c86  MOV AL,byte ptr ES:[BX + 0x11]
  00ad:0c8a  RCR AL,0x1
  00ad:0c8c  JNC 0x00ad:0c9b
  00ad:0c8e  LES BX,[BP + 0xc]
  00ad:0c91  PUSH ES
  00ad:0c92  PUSH BX
  00ad:0c93  MOV AL,0x0
  00ad:0c95  PUSH AX
  00ad:0c96  CALLF 0x006d:043f
  00ad:0c9b  LES BX,[BP + 0x8]
  00ad:0c9e  CMP word ptr ES:[BX + 0x36],0x0
  00ad:0ca3  JZ 0x00ad:0cc2
  00ad:0ca5  LES BX,[BP + 0xc]
  00ad:0ca8  PUSH ES
  00ad:0ca9  PUSH BX
  00ad:0caa  CALLF 0x010e:0002
  00ad:0caf  MOV word ptr [BP + -0x26],AX
  00ad:0cb2  CMP AX,-0x1
  00ad:0cb5  JG 0x00ad:0cc2
  00ad:0cb7  LES BX,[BP + 0xc]
  00ad:0cba  PUSH ES
  00ad:0cbb  PUSH BX
  00ad:0cbc  PUSH AX
  00ad:0cbd  CALLF 0x0182:0002
  00ad:0cc2  LES BX,[BP + -0x4]
  00ad:0cc5  PUSH ES
  00ad:0cc6  PUSH BX
  00ad:0cc7  MOV AX,0x0
  00ad:0cca  PUSH AX
  00ad:0ccb  CALLF 0x0192:0002
  00ad:0cd0  LES BX,[BP + -0x4]
  00ad:0cd3  MOV word ptr ES:[BX + 0x7],AX
  00ad:0cd7  MOV AX,0x2
  00ad:0cda  MOV word ptr [BP + -0x2a],AX
  00ad:0cdd  MOV word ptr [BP + -0x28],AX
  00ad:0ce0  LES BX,[BP + 0x8]
  00ad:0ce3  MOV AL,byte ptr ES:[BX + 0x29]
  00ad:0ce7  RCR AL,0x1
  00ad:0ce9  JC 0x00ad:0cee
  00ad:0ceb  JMP 0x00ad:0dff
  00ad:0cee  LES BX,[BP + 0xc]
  00ad:0cf1  PUSH ES
  00ad:0cf2  PUSH BX
  00ad:0cf3  LES BX,[BP + 0x8]
  00ad:0cf6  PUSH ES
  00ad:0cf7  PUSH BX
  00ad:0cf8  CALLF 0x00b3:097d
  00ad:0cfd  MOV word ptr [BP + -0x28],AX
  00ad:0d00  CMP AX,-0x1
  00ad:0d03  JLE 0x00ad:0d68
  00ad:0d05  LES BX,[BP + 0xc]
  00ad:0d08  PUSH ES
  00ad:0d09  PUSH BX
  00ad:0d0a  LES BX,[BP + 0x8]
  00ad:0d0d  PUSH ES
  00ad:0d0e  PUSH BX
  00ad:0d0f  CALLF 0x00b3:03fe
  00ad:0d14  MOV word ptr [BP + -0x2a],AX
  00ad:0d17  CMP AX,-0x1
  00ad:0d1a  JLE 0x00ad:0d68
  00ad:0d1c  LES BX,[BP + 0xc]
  00ad:0d1f  PUSH ES
  00ad:0d20  PUSH BX
  00ad:0d21  LES BX,[BP + 0x8]
  00ad:0d24  PUSH ES
  00ad:0d25  PUSH BX
  00ad:0d26  CALL 0x00ad:0837
  00ad:0d29  LES BX,[BP + 0x8]
  00ad:0d2c  LES BX,ES:[BX]
  00ad:0d2f  MOV word ptr [BP + -0x4],BX
  00ad:0d32  MOV word ptr [BP + -0x2],ES
  00ad:0d35  MOV AX,word ptr ES:[BX + 0xa]
  00ad:0d39  LES SI,[BP + -0x14]
  00ad:0d3c  MOV word ptr ES:[SI],AX
  00ad:0d3f  PUSH ES
  00ad:0d40  LES BX,[BP + -0x4]
  00ad:0d43  MOV AX,word ptr ES:[BX + 0xc]
  00ad:0d47  POP ES
  00ad:0d48  MOV word ptr ES:[SI + 0x2],AX
  00ad:0d4c  LES BX,[BP + -0x4]
  00ad:0d4f  PUSH ES
  00ad:0d50  PUSH BX
  00ad:0d51  LES BX,[BP + -0x18]
  00ad:0d54  PUSH ES
  00ad:0d55  PUSH BX
  00ad:0d56  LEA AX,[BP + -0x24]
  00ad:0d59  PUSH SS
  00ad:0d5a  PUSH AX
  00ad:0d5b  LEA AX,[BP + -0x1c]
  00ad:0d5e  PUSH SS
  00ad:0d5f  PUSH AX
  00ad:0d60  CALLF 0x00af:0587
  00ad:0d65  MOV word ptr [BP + -0x2c],AX
  00ad:0d68  CMP word ptr [BP + -0x2a],-0x1
  00ad:0d6c  JG 0x00ad:0dbb
  00ad:0d6e  LES BX,[BP + 0xc]
  00ad:0d71  PUSH ES
  00ad:0d72  PUSH BX
  00ad:0d73  LES BX,[BP + 0x8]
  00ad:0d76  LES BX,ES:[BX + 0x24]
  00ad:0d7a  PUSH ES
  00ad:0d7b  PUSH BX
  00ad:0d7c  LES BX,[BP + 0x8]
  00ad:0d7f  LES BX,ES:[BX + 0x20]
  00ad:0d83  PUSH ES
  00ad:0d84  PUSH BX
  00ad:0d85  CALLF 0x0160:00cb
  00ad:0d8a  MOV word ptr [BP + -0x2c],AX
  00ad:0d8d  CMP AX,-0x1
  00ad:0d90  JG 0x00ad:0d9d
  00ad:0d92  LES BX,[BP + 0xc]
  00ad:0d95  PUSH ES
  00ad:0d96  PUSH BX
  00ad:0d97  PUSH AX
  00ad:0d98  CALLF 0x0182:0002
  00ad:0d9d  MOV AX,0x0
  00ad:0da0  MOV DX,AX
  00ad:0da2  LES BX,[BP + 0x8]
  00ad:0da5  MOV word ptr ES:[BX + 0x20],AX
  00ad:0da9  MOV word ptr ES:[BX + 0x22],DX
  00ad:0dad  MOV word ptr ES:[BX + 0x24],AX
  00ad:0db1  MOV word ptr ES:[BX + 0x26],DX
  00ad:0db5  MOV AX,word ptr [BP + -0x2a]
  00ad:0db8  MOV word ptr [BP + -0x28],AX
  00ad:0dbb  CMP word ptr [BP + -0x28],-0x1
  00ad:0dbf  JG 0x00ad:0dff
  00ad:0dc1  LES BX,[BP + 0xc]
  00ad:0dc4  PUSH ES
  00ad:0dc5  PUSH BX
  00ad:0dc6  LES BX,[BP + 0x8]
  00ad:0dc9  PUSH ES
  00ad:0dca  PUSH BX
  00ad:0dcb  CALLF 0x00af:0359
  00ad:0dd0  LES BX,[BP + 0x8]
  00ad:0dd3  MOV AL,byte ptr ES:[BX + 0x11]
  00ad:0dd7  RCR AL,0x1
  00ad:0dd9  JNC 0x00ad:0deb
  00ad:0ddb  LES BX,[BP + 0xc]
  00ad:0dde  PUSH ES
  00ad:0ddf  PUSH BX
  00ad:0de0  MOV AL,0x0
  00ad:0de2  PUSH AX
  00ad:0de3  MOV AL,0x1
  00ad:0de5  PUSH AX
  00ad:0de6  CALLF 0x006d:03e0
  00ad:0deb  LES BX,[BP + 0xc]
  00ad:0dee  PUSH ES
  00ad:0def  PUSH BX
  00ad:0df0  MOV AL,0x1
  00ad:0df2  PUSH AX
  00ad:0df3  PUSH AX
  00ad:0df4  CALLF 0x006d:03e0
  00ad:0df9  MOV AX,word ptr [BP + -0x28]
  00ad:0dfc  JMP 0x00ad:1044
  00ad:0dff  LES BX,[BP + 0x8]
  00ad:0e02  CMP word ptr ES:[BX + 0x36],0x0
  00ad:0e07  JNZ 0x00ad:0e16
  00ad:0e09  MOV AL,byte ptr ES:[BX + 0x29]
  00ad:0e0d  RCR AL,0x1
  00ad:0e0f  JNC 0x00ad:0e16
  00ad:0e11  MOV byte ptr ES:[BX + 0x14],0xff
  00ad:0e16  MOV AX,0x0
  00ad:0e19  MOV DX,AX
  00ad:0e1b  MOV word ptr [BP + -0x20],AX
  00ad:0e1e  MOV word ptr [BP + -0x1e],DX
  00ad:0e21  MOV word ptr [BP + -0x22],0x0
  00ad:0e26  LES BX,[BP + -0x8]
  00ad:0e29  MOV AL,byte ptr ES:[BX]
  00ad:0e2c  RCR AL,0x1
  00ad:0e2e  JNC 0x00ad:0e49
  00ad:0e30  LES BX,[BP + 0xc]
  00ad:0e33  PUSH ES
  00ad:0e34  PUSH BX
  00ad:0e35  LES BX,[BP + 0x8]
  00ad:0e38  PUSH ES
  00ad:0e39  PUSH BX
  00ad:0e3a  LEA AX,[BP + -0x20]
  00ad:0e3d  PUSH SS
  00ad:0e3e  PUSH AX
  00ad:0e3f  LEA AX,[BP + -0x22]
  00ad:0e42  PUSH SS
  00ad:0e43  PUSH AX
  00ad:0e44  CALL 0x00ad:0aa2
  00ad:0e47  JMP 0x00ad:0e56
  00ad:0e49  LES BX,[BP + 0xc]
  00ad:0e4c  PUSH ES
  00ad:0e4d  PUSH BX
  00ad:0e4e  LES BX,[BP + 0x8]
  00ad:0e51  PUSH ES
  00ad:0e52  PUSH BX
  00ad:0e53  CALL 0x00ad:0002
  00ad:0e56  MOV word ptr [BP + -0x26],AX
  00ad:0e59  CMP word ptr [BP + -0x26],-0x1
  00ad:0e5d  JLE 0x00ad:0ec8
  00ad:0e5f  LES BX,[BP + -0x8]
  00ad:0e62  CMP byte ptr ES:[BX + 0x3],0x1
  00ad:0e67  JNZ 0x00ad:0ec8
  00ad:0e69  MOV AL,byte ptr ES:[BX]
  00ad:0e6c  RCR AL,0x1
  00ad:0e6e  JNC 0x00ad:0ec8
  00ad:0e70  LES BX,[BP + 0xc]
  00ad:0e73  PUSH ES
  00ad:0e74  PUSH BX
  00ad:0e75  LES BX,[BP + 0x8]
  00ad:0e78  PUSH ES
  00ad:0e79  PUSH BX
  00ad:0e7a  LES BX,[BP + -0x20]
  00ad:0e7d  PUSH ES
  00ad:0e7e  PUSH BX
  00ad:0e7f  PUSH word ptr [BP + -0x22]
  00ad:0e82  CALL 0x00ad:0984
  00ad:0e85  MOV word ptr [BP + -0x2c],AX
  00ad:0e88  CMP AX,-0x1
  00ad:0e8b  JG 0x00ad:0ec8
  00ad:0e8d  LES BX,[BP + -0x4]
  00ad:0e90  OR word ptr ES:[BX + 0x5],0x1
  00ad:0e96  LES BX,[BP + 0xc]
  00ad:0e99  PUSH ES
  00ad:0e9a  PUSH BX
  00ad:0e9b  MOV AX,0x0
  00ad:0e9e  MOV DX,AX
  00ad:0ea0  PUSH DX
  00ad:0ea1  PUSH AX
  00ad:0ea2  LES BX,[BP + -0x4]
  00ad:0ea5  PUSH ES
  00ad:0ea6  PUSH BX
  00ad:0ea7  MOV AL,0x0
  00ad:0ea9  PUSH AX
  00ad:0eaa  CALLF 0x0106:0002
  00ad:0eaf  LES BX,[BP + 0xc]
  00ad:0eb2  PUSH ES
  00ad:0eb3  PUSH BX
  00ad:0eb4  MOV AX,0x0
  00ad:0eb7  MOV DX,AX
  00ad:0eb9  PUSH DX
  00ad:0eba  PUSH AX
  00ad:0ebb  PUSH DX
  00ad:0ebc  PUSH AX
  00ad:0ebd  CALLF 0x01aa:0002
  00ad:0ec2  MOV AX,word ptr [BP + -0x2c]
  00ad:0ec5  MOV word ptr [BP + -0x26],AX
  00ad:0ec8  CMP word ptr [BP + -0x26],-0x1
  00ad:0ecc  JG 0x00ad:0f1e
  00ad:0ece  LES BX,[BP + -0x8]
  00ad:0ed1  MOV AL,byte ptr ES:[BX]
  00ad:0ed4  RCR AL,0x1
  00ad:0ed6  JNC 0x00ad:0f1e
  00ad:0ed8  LES BX,[BP + 0xc]
  00ad:0edb  PUSH ES
  00ad:0edc  PUSH BX
  00ad:0edd  MOV AX,0x0
  00ad:0ee0  PUSH DS
  00ad:0ee1  PUSH AX
  00ad:0ee2  MOV AL,0x57
  00ad:0ee4  PUSH AX
  00ad:0ee5  LEA AX,[BP + -0x2e]
  00ad:0ee8  PUSH SS
  00ad:0ee9  PUSH AX
  00ad:0eea  CALLF 0x0019:0239
  00ad:0eef  MOV word ptr [BP + -0x2c],AX
  00ad:0ef2  CMP AX,-0x1
  00ad:0ef5  JG 0x00ad:0efa
  00ad:0ef7  JMP 0x00ad:1044
  00ad:0efa  LES BX,[BP + 0x8]
  00ad:0efd  MOV byte ptr ES:[BX + 0x12],0x0
  00ad:0f02  LES BX,[BP + -0x4]
  00ad:0f05  PUSH ES
  00ad:0f06  PUSH BX
  00ad:0f07  PUSH word ptr [BP + -0x2e]
  00ad:0f0a  CALLF 0x0192:0002
  00ad:0f0f  LES BX,[BP + -0x4]
  00ad:0f12  MOV word ptr ES:[BX + 0x7],AX
  00ad:0f16  LES BX,[BP + -0x8]
  00ad:0f19  MOV byte ptr ES:[BX + 0x4],0xff
  00ad:0f1e  LES BX,[BP + 0x8]
  00ad:0f21  MOV AL,byte ptr ES:[BX + 0x29]
  00ad:0f25  RCR AL,0x1
  00ad:0f27  JC 0x00ad:0f2c
  00ad:0f29  JMP 0x00ad:0ff0
  00ad:0f2c  CMP word ptr [BP + -0x26],-0x1
  00ad:0f30  JG 0x00ad:0fa9
  00ad:0f32  LES AX,ES:[BX + 0x20]
  00ad:0f36  MOV word ptr [BP + -0x10],AX
  00ad:0f39  MOV word ptr [BP + -0xe],ES
  00ad:0f3c  PUSH ES
  00ad:0f3d  PUSH AX
  00ad:0f3e  MOV BX,AX
  00ad:0f40  PUSH word ptr ES:[BX + 0x1]
  00ad:0f44  CALLF 0x01e2:0002
  00ad:0f49  MOV SI,BX
  00ad:0f4b  PUSH ES
  00ad:0f4c  LES DI,[BP + 0x8]
  00ad:0f4f  MOV CX,0x48
  00ad:0f52  PUSH DS
  00ad:0f53  MOV DS,word ptr [BP + -0x30]
  00ad:0f56  CLD
  00ad:0f57  MOVSB.REP ES:DI,SI
  00ad:0f59  POP DS
  00ad:0f5a  POP CX
  00ad:0f5b  LES BX,[BP + 0xc]
  00ad:0f5e  PUSH ES
  00ad:0f5f  PUSH BX
  00ad:0f60  LES BX,[BP + 0x8]
  00ad:0f63  PUSH ES
  00ad:0f64  PUSH BX
  00ad:0f65  CALLF 0x00b3:0c34
  00ad:0f6a  LES BX,[BP + 0x8]
  00ad:0f6d  LES BX,ES:[BX]
  00ad:0f70  MOV word ptr [BP + -0x4],BX
  00ad:0f73  MOV word ptr [BP + -0x2],ES
  00ad:0f76  MOV AX,word ptr ES:[BX + 0xa]
  00ad:0f7a  LES SI,[BP + -0x14]
  00ad:0f7d  MOV word ptr ES:[SI],AX
  00ad:0f80  PUSH ES
  00ad:0f81  LES BX,[BP + -0x4]
  00ad:0f84  MOV AX,word ptr ES:[BX + 0xc]
  00ad:0f88  POP ES
  00ad:0f89  MOV word ptr ES:[SI + 0x2],AX
  00ad:0f8d  LES BX,[BP + -0x4]
  00ad:0f90  PUSH ES
  00ad:0f91  PUSH BX
  00ad:0f92  LES BX,[BP + -0x18]
  00ad:0f95  PUSH ES
  00ad:0f96  PUSH BX
  00ad:0f97  LEA AX,[BP + -0x24]
  00ad:0f9a  PUSH SS
  00ad:0f9b  PUSH AX
  00ad:0f9c  LEA AX,[BP + -0x1c]
  00ad:0f9f  PUSH SS
  00ad:0fa0  PUSH AX
  00ad:0fa1  CALLF 0x00af:0587
  00ad:0fa6  MOV word ptr [BP + -0x2c],AX
  00ad:0fa9  LES BX,[BP + 0xc]
  00ad:0fac  PUSH ES
  00ad:0fad  PUSH BX
  00ad:0fae  LES BX,[BP + 0x8]
  00ad:0fb1  LES BX,ES:[BX + 0x24]
  00ad:0fb5  PUSH ES
  00ad:0fb6  PUSH BX
  00ad:0fb7  LES BX,[BP + 0x8]
  00ad:0fba  LES BX,ES:[BX + 0x20]
  00ad:0fbe  PUSH ES
  00ad:0fbf  PUSH BX
  00ad:0fc0  CALLF 0x0160:00cb
  00ad:0fc5  MOV word ptr [BP + -0x2c],AX
  00ad:0fc8  CMP AX,-0x1
  00ad:0fcb  JG 0x00ad:0fd8
  00ad:0fcd  LES BX,[BP + 0xc]
  00ad:0fd0  PUSH ES
  00ad:0fd1  PUSH BX
  00ad:0fd2  PUSH AX
  00ad:0fd3  CALLF 0x0182:0002
  00ad:0fd8  MOV AX,0x0
  00ad:0fdb  MOV DX,AX
  00ad:0fdd  LES BX,[BP + 0x8]
  00ad:0fe0  MOV word ptr ES:[BX + 0x20],AX
  00ad:0fe4  MOV word ptr ES:[BX + 0x22],DX
  00ad:0fe8  MOV word ptr ES:[BX + 0x24],AX
  00ad:0fec  MOV word ptr ES:[BX + 0x26],DX
  00ad:0ff0  CMP word ptr [BP + -0x26],-0x1
  00ad:0ff4  JG 0x00ad:102e
  00ad:0ff6  LES BX,[BP + 0xc]
  00ad:0ff9  PUSH ES
  00ad:0ffa  PUSH BX
  00ad:0ffb  LES BX,[BP + 0x8]
  00ad:0ffe  PUSH ES
  00ad:0fff  PUSH BX
  00ad:1000  CALLF 0x00af:0359
  00ad:1005  LES BX,[BP + 0x8]
  00ad:1008  MOV AL,byte ptr ES:[BX + 0x11]
  00ad:100c  RCR AL,0x1
  00ad:100e  JNC 0x00ad:1020
  00ad:1010  LES BX,[BP + 0xc]
  00ad:1013  PUSH ES
  00ad:1014  PUSH BX
  00ad:1015  MOV AL,0x0
  00ad:1017  PUSH AX
  00ad:1018  MOV AL,0x1
  00ad:101a  PUSH AX
  00ad:101b  CALLF 0x006d:03e0
  00ad:1020  LES BX,[BP + 0xc]
  00ad:1023  PUSH ES
  00ad:1024  PUSH BX
  00ad:1025  MOV AL,0x1
  00ad:1027  PUSH AX
  00ad:1028  PUSH AX
  00ad:1029  CALLF 0x006d:03e0
  00ad:102e  LES AX,[BP + -0x20]
  00ad:1031  MOV DI,ES
  00ad:1033  OR DI,AX
  00ad:1035  JZ 0x00ad:1041
  00ad:1037  PUSH ES
  00ad:1038  PUSH AX
  00ad:1039  CALLF 0x01fa:0090
  00ad:103e  MOV word ptr [BP + -0x2c],AX
  00ad:1041  MOV AX,word ptr [BP + -0x26]
  00ad:1044  MOV SP,BP
  00ad:1046  POP BP
  00ad:1047  POP DS
  00ad:1048  RETF 0x8
