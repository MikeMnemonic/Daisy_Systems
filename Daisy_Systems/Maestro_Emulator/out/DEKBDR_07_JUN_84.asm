
DEKBDR_07_JUN_84_0002:
  004d:0002  PUSH DS
  004d:0003  MOV DS,word ptr CS:[0x0]
  004d:0008  PUSH BP
  004d:0009  MOV BP,SP
  004d:000b  SUB SP,0x22
  004d:000e  LES BX,[BP + 0xe]
  004d:0011  LES AX,ES:[BX + 0x2]
  004d:0015  MOV word ptr [BP + -0x4],AX
  004d:0018  MOV word ptr [BP + -0x2],ES
  004d:001b  LES BX,[BP + 0xe]
  004d:001e  LES AX,ES:[BX + 0x24]
  004d:0022  MOV word ptr [BP + -0xc],AX
  004d:0025  MOV word ptr [BP + -0xa],ES
  004d:0028  LES BX,[BP + 0xe]
  004d:002b  LES AX,ES:[BX + 0xe9]
  004d:0030  MOV word ptr [BP + -0x8],AX
  004d:0033  MOV word ptr [BP + -0x6],ES
  004d:0036  LES BX,[BP + 0xa]
  004d:0039  MOV byte ptr ES:[BX],0x0
  004d:003d  LES BX,[BP + 0xe]
  004d:0040  PUSH ES
  004d:0041  PUSH BX
  004d:0042  MOV AX,0x184
  004d:0045  PUSH DS
  004d:0046  PUSH AX
  004d:0047  MOV AL,0x42
  004d:0049  PUSH AX
  004d:004a  LEA AX,[BP + -0x1f]
  004d:004d  PUSH SS
  004d:004e  PUSH AX
  004d:004f  CALLF 0x0019:0239
  004d:0054  MOV word ptr [BP + -0x1c],AX
  004d:0057  CMP AX,-0x1
  004d:005a  JLE 0x004d:00cf
  004d:005c  LES BX,[BP + 0xe]
  004d:005f  PUSH ES
  004d:0060  PUSH BX
  004d:0061  MOV AX,0x193
  004d:0064  PUSH DS
  004d:0065  PUSH AX
  004d:0066  MOV AL,0x42
  004d:0068  PUSH AX
  004d:0069  LEA AX,[BP + -0x20]
  004d:006c  PUSH SS
  004d:006d  PUSH AX
  004d:006e  CALLF 0x0019:0239
  004d:0073  MOV word ptr [BP + -0x1c],AX
  004d:0076  CMP AX,-0x1
  004d:0079  JLE 0x004d:00cf
  004d:007b  LES BX,[BP + -0x4]
  004d:007e  CMP byte ptr ES:[BX + 0xad],0x0
  004d:0084  JNZ 0x004d:0089
  004d:0086  JMP 0x004d:0263
  004d:0089  LES BX,[BP + -0x4]
  004d:008c  MOV byte ptr ES:[BX + 0xad],0x0
  004d:0092  MOV byte ptr [BP + -0x21],0x0
  004d:0096  CALLF 0x01f2:0024
  004d:009b  CMP AX,0x2
  004d:009e  JNZ 0x004d:00a8
  004d:00a0  LES BX,[BP + 0xe]
  004d:00a3  PUSH ES
  004d:00a4  PUSH BX
  004d:00a5  CALL 0x004d:0278
  004d:00a8  LES BX,[BP + 0xe]
  004d:00ab  PUSH ES
  004d:00ac  PUSH BX
  004d:00ad  LES BX,[BP + 0xa]
  004d:00b0  PUSH ES
  004d:00b1  PUSH BX
  004d:00b2  PUSH word ptr [BP + 0x8]
  004d:00b5  PUSH word ptr [BP + -0x1f]
  004d:00b8  PUSH word ptr [BP + -0x20]
  004d:00bb  CALL 0x004d:0474
  004d:00be  MOV word ptr [BP + -0x1c],AX
  004d:00c1  CALLF 0x01f2:002d
  004d:00c6  MOV word ptr [BP + -0x16],AX
  004d:00c9  MOV AX,word ptr [BP + -0x1c]
  004d:00cc  CMP AX,-0x1
  004d:00cf  JG 0x004d:00d4
  004d:00d1  JMP 0x004d:025c
  004d:00d4  LES BX,[BP + -0xc]
  004d:00d7  MOV AX,word ptr ES:[BX + 0x2]
  004d:00db  OR AX,AX
  004d:00dd  JNZ 0x004d:00e2
  004d:00df  JMP 0x004d:021c
  004d:00e2  MOV CX,word ptr ES:[BX + 0x6]
  004d:00e6  PUSH AX
  004d:00e7  ADD AX,CX
  004d:00e9  DEC AX
  004d:00ea  MOV word ptr ES:[BX + 0x4],AX
  004d:00ee  MOV SI,AX
  004d:00f0  MOV AL,byte ptr ES:[BX + SI + 0x8]
  004d:00f4  MOV byte ptr [BP + -0x1d],AL
  004d:00f7  POP AX
  004d:00f8  CMP AX,0x27
  004d:00fb  JNZ 0x004d:0168
  004d:00fd  MOV SI,CX
  004d:00ff  LEA SI,[BX + SI + 0x8]
  004d:0102  MOV DI,0x1a2
  004d:0105  MOV CX,0x5
  004d:0108  PUSH DS
  004d:0109  PUSH ES
  004d:010a  MOV ES,word ptr [BP + -0x24]
  004d:010d  POP DS
  004d:010e  CLD
  004d:010f  MOV DX,CX
  004d:0111  JCXZ 0x004d:0119
  004d:0113  CMPSB.REPE ES:DI,SI
  004d:0115  JZ 0x004d:010f
  004d:0117  SUB DX,CX
  004d:0119  DEC DX
  004d:011a  POP DS
  004d:011b  CMP DX,-0x1
  004d:011e  JNZ 0x004d:0168
  004d:0120  LES BX,[BP + -0x4]
  004d:0123  LES BX,ES:[BX + 0x6a]
  004d:0127  PUSH ES
  004d:0128  PUSH BX
  004d:0129  MOV AX,0x1a7
  004d:012c  PUSH DS
  004d:012d  PUSH AX
  004d:012e  MOV AX,0x4
  004d:0131  PUSH AX
  004d:0132  CALLF 0x01e4:0002
  004d:0137  LES BX,[BP + 0xe]
  004d:013a  PUSH ES
  004d:013b  PUSH BX
  004d:013c  MOV AL,0xff
  004d:013e  PUSH AX
  004d:013f  MOV AX,0x27
  004d:0142  PUSH AX
  004d:0143  CALLF 0x0057:1341
  004d:0148  LES BX,[BP + 0xe]
  004d:014b  PUSH ES
  004d:014c  PUSH BX
  004d:014d  CALLF 0x004f:0394
  004d:0152  MOV word ptr [BP + -0x1c],AX
  004d:0155  CMP AX,-0x1
  004d:0158  JG 0x004d:0165
  004d:015a  LES BX,[BP + 0xe]
  004d:015d  PUSH ES
  004d:015e  PUSH BX
  004d:015f  PUSH AX
  004d:0160  CALLF 0x0182:0002
  004d:0165  JMP 0x004d:021c
  004d:0168  LES BX,[BP + -0x8]
  004d:016b  MOV AL,byte ptr ES:[BX + 0x4]
  004d:016f  CMP AL,byte ptr [BP + -0x1d]
  004d:0172  JNZ 0x004d:019c
  004d:0174  MOV AX,word ptr ES:[BX + 0x2]
  004d:0178  OR AX,word ptr ES:[BX]
  004d:017b  JZ 0x004d:019c
  004d:017d  LES BX,[BP + 0xe]
  004d:0180  PUSH ES
  004d:0181  PUSH BX
  004d:0182  CALLF 0x005f:0b33
  004d:0187  MOV byte ptr [BP + -0x1e],AL
  004d:018a  LES BX,[BP + 0xa]
  004d:018d  OR byte ptr ES:[BX],AL
  004d:0190  LES BX,[BP + -0xc]
  004d:0193  CMP word ptr ES:[BX + 0x2],0x0
  004d:0198  JZ 0x004d:0165
  004d:019a  JMP 0x004d:0218
  004d:019c  CMP byte ptr [BP + -0x1d],0xd9
  004d:01a0  JNZ 0x004d:0218
  004d:01a2  LES BX,[BP + 0xe]
  004d:01a5  PUSH ES
  004d:01a6  PUSH BX
  004d:01a7  CALLF 0x004b:0002
  004d:01ac  LES BX,[BP + 0xe]
  004d:01af  PUSH ES
  004d:01b0  PUSH BX
  004d:01b1  CALLF 0x004f:0002
  004d:01b6  LES BX,[BP + -0xc]
  004d:01b9  CMP word ptr ES:[BX + 0x2],0x1
  004d:01be  JNZ 0x004d:0218
  004d:01c0  LES BX,[BP + 0xe]
  004d:01c3  LES BX,ES:[BX + 0xa]
  004d:01c7  MOV word ptr [BP + -0x1a],BX
  004d:01ca  MOV word ptr [BP + -0x18],ES
  004d:01cd  MOV word ptr ES:[BX + 0x10],0x6
  004d:01d3  PUSH ES
  004d:01d4  LES SI,[BP + -0x4]
  004d:01d7  MOV AL,byte ptr ES:[SI + 0x58]
  004d:01db  POP ES
  004d:01dc  MOV byte ptr ES:[BX + 0x1a],AL
  004d:01e0  PUSH BX
  004d:01e1  PUSH ES
  004d:01e2  LES BX,[BP + -0x4]
  004d:01e5  MOV AL,byte ptr ES:[BX + 0x59]
  004d:01e9  POP DI
  004d:01ea  POP SI
  004d:01eb  MOV DI,ES
  004d:01ed  MOV byte ptr ES:[SI + 0x1b],AL
  004d:01f1  LES BX,[BP + -0x4]
  004d:01f4  PUSH word ptr ES:[BX + 0x52]
  004d:01f8  PUSH DI
  004d:01f9  PUSH SI
  004d:01fa  CALLF 0x01fa:0012
  004d:01ff  CMP AX,-0x1
  004d:0202  JG 0x004d:0209
  004d:0204  MOV AX,0xfe69
  004d:0207  JMP 0x004d:025c
  004d:0209  LES BX,[BP + -0x1a]
  004d:020c  CMP word ptr ES:[BX + 0x18],-0x1
  004d:0211  JG 0x004d:021c
  004d:0213  MOV AX,0xfdf0
  004d:0216  JMP 0x004d:025c
  004d:0218  MOV byte ptr [BP + -0x21],0xff
  004d:021c  MOV AL,0xff
  004d:021e  CMP byte ptr [BP + -0x21],AL
  004d:0221  JNZ 0x004d:0263
  004d:0223  LES BX,[BP + 0xe]
  004d:0226  CMP byte ptr ES:[BX + 0xfd],AL
  004d:022b  JNZ 0x004d:0259
  004d:022d  LES BX,[BP + -0x4]
  004d:0230  LES BX,ES:[BX + 0x6a]
  004d:0234  PUSH ES
  004d:0235  PUSH BX
  004d:0236  LES SI,[BP + -0xc]
  004d:0239  MOV DI,word ptr ES:[SI + 0x6]
  004d:023d  MOV BX,SI
  004d:023f  LEA AX,[BX + DI + 0x8]
  004d:0242  PUSH ES
  004d:0243  PUSH AX
  004d:0244  LES BX,[BP + -0xc]
  004d:0247  MOV AX,word ptr ES:[BX + 0x2]
  004d:024b  DEC AX
  004d:024c  PUSH AX
  004d:024d  CALLF 0x01e4:0002
  004d:0252  LES BX,[BP + 0xa]
  004d:0255  MOV byte ptr ES:[BX],0x0
  004d:0259  MOV AX,0x2
  004d:025c  MOV SP,BP
  004d:025e  POP BP
  004d:025f  POP DS
  004d:0260  RETF 0xa
  004d:0263  MOV AX,0x0
  004d:0266  LES BX,[BP + -0xc]
  004d:0269  MOV word ptr ES:[BX + 0x6],AX
  004d:026d  MOV word ptr ES:[BX + 0x2],AX
  004d:0271  MOV word ptr ES:[BX + 0x4],AX
  004d:0275  JMP 0x004d:0092

FUN_004d_0278:
  004d:0278  PUSH BP
  004d:0279  MOV BP,SP
  004d:027b  SUB SP,0x10
  004d:027e  LES BX,[BP + 0x4]
  004d:0281  LES AX,ES:[BX + 0xed]
  004d:0286  MOV word ptr [BP + -0x4],AX
  004d:0289  MOV word ptr [BP + -0x2],ES
  004d:028c  LES BX,[BP + -0x4]
  004d:028f  LES AX,ES:[BX]
  004d:0292  MOV DI,ES
  004d:0294  OR DI,AX
  004d:0296  JZ 0x004d:02c6
  004d:0298  PUSH ES
  004d:0299  LES BX,[BP + 0x4]
  004d:029c  MOV word ptr ES:[BX + 0xed],AX
  004d:02a1  POP DX
  004d:02a2  MOV word ptr ES:[BX + 0xef],DX
  004d:02a7  LES BX,[BP + -0x4]
  004d:02aa  PUSH ES
  004d:02ab  PUSH BX
  004d:02ac  CALLF 0x01fa:0090
  004d:02b1  CMP AX,-0x1
  004d:02b4  JG 0x004d:027e
  004d:02b6  LES BX,[BP + 0x4]
  004d:02b9  PUSH ES
  004d:02ba  PUSH BX
  004d:02bb  MOV AX,0xfeca
  004d:02be  PUSH AX
  004d:02bf  CALLF 0x0182:0002
  004d:02c4  JMP 0x004d:027e
  004d:02c6  LES BX,[BP + -0x4]
  004d:02c9  MOV AX,word ptr ES:[BX + 0x4]
  004d:02cd  MOV word ptr [BP + -0xe],AX
  004d:02d0  MOV DI,BX
  004d:02d2  MOV AL,0x0
  004d:02d4  MOV CX,0xd
  004d:02d7  CLD
  004d:02d8  STOSB.REP ES:DI
  004d:02da  MOV AX,word ptr [BP + -0xe]
  004d:02dd  LES BX,[BP + -0x4]
  004d:02e0  MOV word ptr ES:[BX + 0x4],AX
  004d:02e4  LES BX,[BP + 0x4]
  004d:02e7  LES AX,ES:[BX + 0x24]
  004d:02eb  MOV word ptr [BP + -0xc],AX
  004d:02ee  MOV word ptr [BP + -0xa],ES
  004d:02f1  MOV BX,AX
  004d:02f3  MOV AX,0x0
  004d:02f6  MOV word ptr ES:[BX + 0x6],AX
  004d:02fa  MOV word ptr ES:[BX + 0x2],AX
  004d:02fe  MOV word ptr ES:[BX + 0x4],AX
  004d:0302  LES BX,[BP + 0x4]
  004d:0305  LES CX,ES:[BX + 0x114]
  004d:030a  MOV word ptr [BP + -0xc],CX
  004d:030d  MOV word ptr [BP + -0xa],ES
  004d:0310  MOV BX,CX
  004d:0312  MOV word ptr ES:[BX + 0x6],AX
  004d:0316  MOV word ptr ES:[BX + 0x2],AX
  004d:031a  MOV word ptr ES:[BX + 0x4],AX
  004d:031e  LES BX,[BP + 0x4]
  004d:0321  LES BX,ES:[BX + 0x2]
  004d:0325  MOV word ptr [BP + -0x8],BX
  004d:0328  MOV word ptr [BP + -0x6],ES
  004d:032b  LES BX,ES:[BX + 0x66]
  004d:032f  PUSH ES
  004d:0330  PUSH BX
  004d:0331  CALLF 0x0033:0002
  004d:0336  CALLF 0x01f2:002d
  004d:033b  MOV word ptr [BP + -0x10],AX
  004d:033e  MOV SP,BP
  004d:0340  POP BP
  004d:0341  RET 0x4

FUN_004d_0344:
  004d:0344  PUSH BP
  004d:0345  MOV BP,SP
  004d:0347  SUB SP,0x14
  004d:034a  LES BX,[BP + 0x6]
  004d:034d  LES AX,ES:[BX + 0xed]
  004d:0352  MOV word ptr [BP + -0x8],AX
  004d:0355  MOV word ptr [BP + -0x6],ES
  004d:0358  LES BX,[BP + 0x6]
  004d:035b  LES AX,ES:[BX + 0x24]
  004d:035f  MOV word ptr [BP + -0x4],AX
  004d:0362  MOV word ptr [BP + -0x2],ES
  004d:0365  MOV byte ptr [BP + -0x13],0xff
  004d:0369  MOV word ptr [BP + -0x12],0x2
  004d:036e  MOV BX,AX
  004d:0370  CMP word ptr ES:[BX + 0x2],0x1
  004d:0375  JBE 0x004d:03d9
  004d:0377  MOV word ptr [BP + -0x10],0xf
  004d:037c  PUSH ES
  004d:037d  PUSH AX
  004d:037e  LES BX,[BP + 0x6]
  004d:0381  LES BX,ES:[BX + 0x16]
  004d:0385  PUSH ES
  004d:0386  PUSH BX
  004d:0387  LEA AX,[BP + -0x10]
  004d:038a  PUSH SS
  004d:038b  PUSH AX
  004d:038c  CALLF 0x004b:05ce
  004d:0391  MOV word ptr [BP + -0x12],AX
  004d:0394  CMP AX,-0x1
  004d:0397  JG 0x004d:03b3
  004d:0399  CMP AX,0xfef3
  004d:039c  JZ 0x004d:03b3
  004d:039e  LES BX,[BP + 0x6]
  004d:03a1  PUSH ES
  004d:03a2  PUSH BX
  004d:03a3  MOV AX,0xfdde
  004d:03a6  PUSH AX
  004d:03a7  CALLF 0x0182:0002
  004d:03ac  MOV word ptr [BP + -0x12],0x2
  004d:03b1  JMP 0x004d:03d5
  004d:03b3  MOV AX,word ptr [BP + -0xe]
  004d:03b6  OR AX,AX
  004d:03b8  JZ 0x004d:03d9
  004d:03ba  MOV CX,word ptr [BP + -0xa]
  004d:03bd  LES BX,[BP + -0x4]
  004d:03c0  MOV word ptr ES:[BX + 0x6],CX
  004d:03c4  MOV word ptr ES:[BX + 0x2],AX
  004d:03c8  LES BX,[BP + 0x6]
  004d:03cb  PUSH ES
  004d:03cc  PUSH BX
  004d:03cd  CALLF 0x0057:110a
  004d:03d2  MOV word ptr [BP + -0x12],AX
  004d:03d5  MOV byte ptr [BP + -0x13],0x0
  004d:03d9  MOV AX,0x0
  004d:03dc  LES BX,[BP + -0x4]
  004d:03df  MOV word ptr ES:[BX + 0x6],AX
  004d:03e3  MOV word ptr ES:[BX + 0x2],AX
  004d:03e7  MOV word ptr ES:[BX + 0x4],AX
  004d:03eb  MOV AX,word ptr [BP + -0x12]
  004d:03ee  CMP AX,-0x1
  004d:03f1  JLE 0x004d:046e
  004d:03f3  CMP byte ptr [BP + -0x13],0x0
  004d:03f7  JZ 0x004d:046b
  004d:03f9  LES BX,[BP + 0x6]
  004d:03fc  LES BX,ES:[BX + 0xf1]
  004d:0401  PUSH ES
  004d:0402  PUSH BX
  004d:0403  LES BX,[BP + 0x6]
  004d:0406  LES BX,ES:[BX + 0x24]
  004d:040a  PUSH ES
  004d:040b  PUSH BX
  004d:040c  CALLF 0x0057:007f
  004d:0411  LES BX,[BP + -0x8]
  004d:0414  CMP word ptr ES:[BX + 0x6],0x0
  004d:0419  JNZ 0x004d:043a
  004d:041b  LES BX,[BP + 0x6]
  004d:041e  PUSH ES
  004d:041f  PUSH BX
  004d:0420  LES BX,[BP + -0x4]
  004d:0423  PUSH ES
  004d:0424  PUSH BX
  004d:0425  PUSH word ptr [BP + 0x4]
  004d:0428  MOV AL,0x0
  004d:042a  PUSH AX
  004d:042b  CALLF 0x004d:0766
  004d:0430  MOV word ptr [BP + -0x12],AX
  004d:0433  CMP AX,-0x1
  004d:0436  JG 0x004d:046b
  004d:0438  JMP 0x004d:046e
  004d:043a  LES BX,[BP + 0x6]
  004d:043d  PUSH ES
  004d:043e  PUSH BX
  004d:043f  LES SI,[BP + -0x4]
  004d:0442  MOV DI,word ptr ES:[SI + 0x6]
  004d:0446  MOV BX,SI
  004d:0448  LEA AX,[BX + DI + 0x8]
  004d:044b  PUSH ES
  004d:044c  PUSH AX
  004d:044d  LES BX,[BP + -0x4]
  004d:0450  PUSH word ptr ES:[BX + 0x2]
  004d:0454  CALLF 0x004d:0a10
  004d:0459  MOV AX,0x0
  004d:045c  LES BX,[BP + -0x4]
  004d:045f  MOV word ptr ES:[BX + 0x6],AX
  004d:0463  MOV word ptr ES:[BX + 0x2],AX
  004d:0467  MOV word ptr ES:[BX + 0x4],AX
  004d:046b  MOV AX,0x2
  004d:046e  MOV SP,BP
  004d:0470  POP BP
  004d:0471  RET 0x6

FUN_004d_0474:
  004d:0474  PUSH BP
  004d:0475  MOV BP,SP
  004d:0477  SUB SP,0x16
  004d:047a  LES BX,[BP + 0xe]
  004d:047d  LES AX,ES:[BX + 0x2]
  004d:0481  MOV word ptr [BP + -0x4],AX
  004d:0484  MOV word ptr [BP + -0x2],ES
  004d:0487  LES BX,[BP + 0xe]
  004d:048a  LES AX,ES:[BX + 0x24]
  004d:048e  MOV word ptr [BP + -0x8],AX
  004d:0491  MOV word ptr [BP + -0x6],ES
  004d:0494  LES BX,[BP + 0xe]
  004d:0497  LES AX,ES:[BX + 0xed]
  004d:049c  MOV word ptr [BP + -0xc],AX
  004d:049f  MOV word ptr [BP + -0xa],ES
  004d:04a2  LES BX,[BP + -0xc]
  004d:04a5  CMP word ptr ES:[BX + 0x6],0x0
  004d:04aa  JNZ 0x004d:04e3
  004d:04ac  LES AX,ES:[BX]
  004d:04af  MOV DI,ES
  004d:04b1  OR DI,AX
  004d:04b3  JZ 0x004d:04e3
  004d:04b5  PUSH ES
  004d:04b6  LES BX,[BP + 0xe]
  004d:04b9  MOV word ptr ES:[BX + 0xed],AX
  004d:04be  POP DX
  004d:04bf  MOV word ptr ES:[BX + 0xef],DX
  004d:04c4  LES BX,[BP + -0xc]
  004d:04c7  PUSH ES
  004d:04c8  PUSH BX
  004d:04c9  CALLF 0x01fa:0090
  004d:04ce  CMP AX,-0x1
  004d:04d1  JG 0x004d:0494
  004d:04d3  LES BX,[BP + 0xe]
  004d:04d6  PUSH ES
  004d:04d7  PUSH BX
  004d:04d8  MOV AX,0xfeca
  004d:04db  PUSH AX
  004d:04dc  CALLF 0x0182:0002
  004d:04e1  JMP 0x004d:0494
  004d:04e3  LES BX,[BP + -0x8]
  004d:04e6  CMP word ptr ES:[BX + 0x2],0x0
  004d:04eb  JZ 0x004d:0536
  004d:04ed  LES SI,[BP + -0xc]
  004d:04f0  CMP word ptr ES:[SI + 0x6],0x0
  004d:04f5  JNZ 0x004d:0517
  004d:04f7  LES BX,[BP + 0xe]
  004d:04fa  PUSH ES
  004d:04fb  PUSH BX
  004d:04fc  LES BX,[BP + -0x8]
  004d:04ff  PUSH ES
  004d:0500  PUSH BX
  004d:0501  PUSH word ptr [BP + 0x8]
  004d:0504  MOV AL,0x0
  004d:0506  PUSH AX
  004d:0507  CALLF 0x004d:0766
  004d:050c  MOV word ptr [BP + -0x14],AX
  004d:050f  CMP AX,-0x1
  004d:0512  JG 0x004d:0536
  004d:0514  JMP 0x004d:0626
  004d:0517  LES BX,[BP + 0xe]
  004d:051a  PUSH ES
  004d:051b  PUSH BX
  004d:051c  LES SI,[BP + -0x8]
  004d:051f  MOV DI,word ptr ES:[SI + 0x6]
  004d:0523  MOV BX,SI
  004d:0525  LEA AX,[BX + DI + 0x8]
  004d:0528  PUSH ES
  004d:0529  PUSH AX
  004d:052a  LES BX,[BP + -0x8]
  004d:052d  PUSH word ptr ES:[BX + 0x2]
  004d:0531  CALLF 0x004d:0a10
  004d:0536  MOV AX,0x0
  004d:0539  LES BX,[BP + -0x8]
  004d:053c  MOV word ptr ES:[BX + 0x6],AX
  004d:0540  MOV word ptr ES:[BX + 0x2],AX
  004d:0544  MOV word ptr ES:[BX + 0x4],AX
  004d:0548  MOV byte ptr [BP + -0x15],AL
  004d:054b  LES BX,[BP + -0x8]
  004d:054e  MOV AX,word ptr ES:[BX]
  004d:0551  CMP word ptr ES:[BX + 0x6],AX
  004d:0555  JC 0x004d:0563
  004d:0557  MOV word ptr ES:[BX + 0x2],AX
  004d:055b  DEC AX
  004d:055c  MOV word ptr ES:[BX + 0x4],AX
  004d:0560  JMP 0x004d:061d
  004d:0563  LES BX,[BP + 0xe]
  004d:0566  LES BX,ES:[BX + 0x16]
  004d:056a  PUSH ES
  004d:056b  PUSH BX
  004d:056c  LES BX,[BP + 0xe]
  004d:056f  LES BX,ES:[BX + 0xed]
  004d:0574  PUSH ES
  004d:0575  PUSH BX
  004d:0576  LES BX,[BP + -0x8]
  004d:0579  PUSH ES
  004d:057a  PUSH BX
  004d:057b  PUSH word ptr [BP + 0x6]
  004d:057e  PUSH word ptr [BP + 0x4]
  004d:0581  LEA AX,[BP + -0x12]
  004d:0584  PUSH SS
  004d:0585  PUSH AX
  004d:0586  CALL 0x004d:0b6e
  004d:0589  MOV byte ptr [BP + -0x15],AL
  004d:058c  MOV AH,0x0
  004d:058e  SHL AX,0x1
  004d:0590  MOV BX,AX
  004d:0592  JMP word ptr CS:[BX + 0x597]
  004d:059d  LES BX,[BP + 0xe]
  004d:05a0  LES AX,ES:[BX + 0xed]
  004d:05a5  MOV word ptr [BP + -0xc],AX
  004d:05a8  MOV word ptr [BP + -0xa],ES
  004d:05ab  LES BX,[BP + -0x8]
  004d:05ae  MOV SI,word ptr ES:[BX + 0x6]
  004d:05b2  MOV AX,word ptr ES:[BX + 0x2]
  004d:05b6  ADD SI,AX
  004d:05b8  DEC SI
  004d:05b9  CMP byte ptr ES:[BX + SI + 0x8],0x20
  004d:05be  JNZ 0x004d:05f5
  004d:05c0  LES BX,[BP + -0xc]
  004d:05c3  CMP word ptr ES:[BX + 0x6],0x0
  004d:05c8  JNZ 0x004d:05f5
  004d:05ca  LES BX,[BP + 0xe]
  004d:05cd  LES BX,ES:[BX + 0x16]
  004d:05d1  MOV word ptr [BP + -0x10],BX
  004d:05d4  MOV word ptr [BP + -0xe],ES
  004d:05d7  MOV AL,0x1
  004d:05d9  CMP byte ptr ES:[BX + 0x62],AL
  004d:05dd  JNZ 0x004d:05f5
  004d:05df  LES BX,[BP + -0x4]
  004d:05e2  LES BX,ES:[BX + 0x6a]
  004d:05e6  PUSH ES
  004d:05e7  PUSH BX
  004d:05e8  MOV CX,0x1ab
  004d:05eb  PUSH DS
  004d:05ec  PUSH CX
  004d:05ed  MOV AH,0x0
  004d:05ef  PUSH AX
  004d:05f0  CALLF 0x01e4:0002
  004d:05f5  LES BX,[BP + 0xe]
  004d:05f8  PUSH ES
  004d:05f9  PUSH BX
  004d:05fa  MOV AL,0x0
  004d:05fc  PUSH AX
  004d:05fd  CALLF 0x0057:05f3
  004d:0602  LES BX,[BP + -0x8]
  004d:0605  MOV AX,word ptr ES:[BX + 0x6]
  004d:0609  ADD AX,word ptr ES:[BX + 0x2]
  004d:060d  MOV CX,word ptr ES:[BX]
  004d:0610  CMP AX,CX
  004d:0612  JC 0x004d:062c
  004d:0614  MOV word ptr ES:[BX + 0x2],CX
  004d:0618  DEC CX
  004d:0619  MOV word ptr ES:[BX + 0x4],CX
  004d:061d  MOV word ptr ES:[BX + 0x6],0x0
  004d:0623  MOV AX,0x2
  004d:0626  MOV SP,BP
  004d:0628  POP BP
  004d:0629  RET 0xe
  004d:062c  LES BX,[BP + -0x8]
  004d:062f  MOV AX,word ptr ES:[BX + 0x2]
  004d:0633  ADD word ptr ES:[BX + 0x6],AX
  004d:0637  MOV AX,0x0
  004d:063a  MOV word ptr ES:[BX + 0x2],AX
  004d:063e  LES SI,[BP + 0xe]
  004d:0641  LES BX,ES:[SI + 0xed]
  004d:0646  MOV word ptr [BP + -0xc],BX
  004d:0649  MOV word ptr [BP + -0xa],ES
  004d:064c  CMP word ptr ES:[BX + 0x6],0x0
  004d:0651  JZ 0x004d:0656
  004d:0653  JMP 0x004d:054b
  004d:0656  LES BX,[BP + 0xe]
  004d:0659  PUSH ES
  004d:065a  PUSH BX
  004d:065b  LES BX,[BP + -0x8]
  004d:065e  PUSH ES
  004d:065f  PUSH BX
  004d:0660  PUSH word ptr [BP + 0x8]
  004d:0663  PUSH AX
  004d:0664  CALLF 0x004d:0766
  004d:0669  MOV word ptr [BP + -0x14],AX
  004d:066c  CMP AX,-0x1
  004d:066f  JLE 0x004d:0674
  004d:0671  JMP 0x004d:054b
  004d:0674  JMP 0x004d:0626
  004d:0676  MOV AL,0xff
  004d:0678  CMP byte ptr [BP + 0x8],AL
  004d:067b  JNZ 0x004d:0690
  004d:067d  LES BX,[BP + -0x8]
  004d:0680  MOV SI,word ptr ES:[BX + 0x4]
  004d:0684  CMP byte ptr ES:[BX + SI + 0x8],0x9
  004d:0689  JNZ 0x004d:0690
  004d:068b  MOV byte ptr [BP + -0x16],AL
  004d:068e  JMP 0x004d:06a1
  004d:0690  LES BX,[BP + 0xe]
  004d:0693  PUSH ES
  004d:0694  PUSH BX
  004d:0695  MOV AL,0x0
  004d:0697  PUSH AX
  004d:0698  CALLF 0x0057:05f3
  004d:069d  MOV byte ptr [BP + -0x16],0x0
  004d:06a1  LES BX,[BP + -0x8]
  004d:06a4  MOV AX,word ptr ES:[BX + 0x2]
  004d:06a8  ADD AX,word ptr ES:[BX + 0x6]
  004d:06ac  MOV word ptr ES:[BX + 0x2],AX
  004d:06b0  MOV CX,0x0
  004d:06b3  MOV word ptr ES:[BX + 0x6],CX
  004d:06b7  MOV SI,CX
  004d:06b9  LEA CX,[BX + SI + 0x8]
  004d:06bc  PUSH ES
  004d:06bd  PUSH CX
  004d:06be  PUSH AX
  004d:06bf  LES BX,[BP + -0x8]
  004d:06c2  LEA AX,[BX + 0x2]
  004d:06c5  PUSH ES
  004d:06c6  PUSH AX
  004d:06c7  PUSH word ptr [BP + 0x6]
  004d:06ca  CALLF 0x0067:0074
  004d:06cf  LES BX,[BP + -0x8]
  004d:06d2  MOV AX,word ptr ES:[BX + 0x2]
  004d:06d6  ADD AX,word ptr ES:[BX + 0x6]
  004d:06da  DEC AX
  004d:06db  MOV word ptr ES:[BX + 0x4],AX
  004d:06df  MOV AL,byte ptr [BP + -0x16]
  004d:06e2  RCR AL,0x1
  004d:06e4  JC 0x004d:06e9
  004d:06e6  JMP 0x004d:0623
  004d:06e9  LES BX,[BP + 0xa]
  004d:06ec  MOV AL,byte ptr ES:[BX]
  004d:06ef  RCR AL,0x1
  004d:06f1  JNC 0x004d:06ff
  004d:06f3  LES BX,[BP + 0xe]
  004d:06f6  MOV AL,byte ptr ES:[BX + 0xfd]
  004d:06fb  RCR AL,0x1
  004d:06fd  JNC 0x004d:070c
  004d:06ff  LES BX,[BP + 0xe]
  004d:0702  PUSH ES
  004d:0703  PUSH BX
  004d:0704  MOV AL,0x9
  004d:0706  PUSH AX
  004d:0707  CALLF 0x004b:1065
  004d:070c  LES BX,[BP + 0xe]
  004d:070f  PUSH ES
  004d:0710  PUSH BX
  004d:0711  PUSH word ptr [BP + 0x8]
  004d:0714  CALL 0x004d:0344
  004d:0717  MOV word ptr [BP + -0x14],AX
  004d:071a  CMP AX,-0x1
  004d:071d  JG 0x004d:0763
  004d:071f  LES BX,[BP + 0xe]
  004d:0722  PUSH ES
  004d:0723  PUSH BX
  004d:0724  PUSH AX
  004d:0725  CALLF 0x0182:0002
  004d:072a  JMP 0x004d:0763
  004d:072c  LES BX,[BP + 0xe]
  004d:072f  PUSH ES
  004d:0730  PUSH BX
  004d:0731  PUSH word ptr [BP + 0x8]
  004d:0734  PUSH word ptr [BP + 0x6]
  004d:0737  PUSH word ptr [BP + 0x4]
  004d:073a  LES BX,[BP + 0xa]
  004d:073d  PUSH ES
  004d:073e  PUSH BX
  004d:073f  PUSH word ptr [BP + -0x12]
  004d:0742  CALLF 0x0067:08f9
  004d:0747  MOV word ptr [BP + -0x14],AX
  004d:074a  CMP AX,-0x1
  004d:074d  JG 0x004d:075a
  004d:074f  LES BX,[BP + 0xe]
  004d:0752  PUSH ES
  004d:0753  PUSH BX
  004d:0754  PUSH AX
  004d:0755  CALLF 0x0182:0002
  004d:075a  LES BX,[BP + -0x8]
  004d:075d  MOV word ptr ES:[BX + 0x2],0x0
  004d:0763  JMP 0x004d:054b

DEKBDR_07_JUN_84_0766:
  004d:0766  PUSH DS
  004d:0767  MOV DS,word ptr CS:[0x0]
  004d:076c  PUSH BP
  004d:076d  MOV BP,SP
  004d:076f  SUB SP,0x1a
  004d:0772  LES BX,[BP + 0x10]
  004d:0775  LES AX,ES:[BX + 0x2]
  004d:0779  MOV word ptr [BP + -0x4],AX
  004d:077c  MOV word ptr [BP + -0x2],ES
  004d:077f  LES BX,[BP + 0x10]
  004d:0782  LES AX,ES:[BX + 0x16]
  004d:0786  MOV word ptr [BP + -0x8],AX
  004d:0789  MOV word ptr [BP + -0x6],ES
  004d:078c  LES BX,[BP + 0xc]
  004d:078f  MOV AX,word ptr ES:[BX + 0x6]
  004d:0793  MOV word ptr [BP + -0xa],AX
  004d:0796  MOV AX,word ptr ES:[BX + 0x2]
  004d:079a  MOV word ptr [BP + -0xc],AX
  004d:079d  MOV word ptr [BP + -0xe],AX
  004d:07a0  MOV word ptr ES:[BX + 0x2],0x0
  004d:07a6  LES BX,[BP + 0xc]
  004d:07a9  CMP word ptr ES:[BX + 0x2],0x0
  004d:07ae  JZ 0x004d:07b3
  004d:07b0  JMP 0x004d:0845
  004d:07b3  MOV AX,word ptr ES:[BX]
  004d:07b6  CMP AX,word ptr [BP + -0xa]
  004d:07b9  JA 0x004d:07be
  004d:07bb  JMP 0x004d:0845
  004d:07be  LES BX,[BP + 0x10]
  004d:07c1  PUSH ES
  004d:07c2  PUSH BX
  004d:07c3  LES BX,[BP + 0xc]
  004d:07c6  PUSH ES
  004d:07c7  PUSH BX
  004d:07c8  LEA AX,[BP + -0xa]
  004d:07cb  PUSH SS
  004d:07cc  PUSH AX
  004d:07cd  LEA AX,[BP + -0xc]
  004d:07d0  PUSH SS
  004d:07d1  PUSH AX
  004d:07d2  LEA AX,[BP + -0xe]
  004d:07d5  PUSH SS
  004d:07d6  PUSH AX
  004d:07d7  CALL 0x004d:08fb
  004d:07da  MOV word ptr [BP + -0x18],AX
  004d:07dd  CMP AX,-0x1
  004d:07e0  JG 0x004d:07e5
  004d:07e2  JMP 0x004d:08f4
  004d:07e5  MOV AX,0x0
  004d:07e8  MOV word ptr [BP + -0xa],AX
  004d:07eb  MOV word ptr [BP + -0xc],AX
  004d:07ee  MOV word ptr [BP + -0xe],AX
  004d:07f1  LES BX,[BP + 0xc]
  004d:07f4  MOV CX,word ptr ES:[BX + 0x2]
  004d:07f8  ADD CX,word ptr ES:[BX + 0x6]
  004d:07fc  MOV word ptr ES:[BX + 0x2],CX
  004d:0800  MOV word ptr ES:[BX + 0x6],AX
  004d:0804  DEC CX
  004d:0805  MOV word ptr ES:[BX + 0x4],CX
  004d:0809  MOV SI,CX
  004d:080b  MOV AL,byte ptr ES:[BX + SI + 0x8]
  004d:080f  MOV byte ptr [BP + -0x19],AL
  004d:0812  CMP AL,0xb2
  004d:0814  JNZ 0x004d:07a6
  004d:0816  CMP byte ptr [BP + 0xa],0xff
  004d:081a  JNZ 0x004d:07a6
  004d:081c  CMP word ptr ES:[BX + 0x2],0x1
  004d:0821  JBE 0x004d:07a6
  004d:0823  LES BX,[BP + 0x10]
  004d:0826  PUSH ES
  004d:0827  PUSH BX
  004d:0828  MOV AL,0x7
  004d:082a  PUSH AX
  004d:082b  CALLF 0x004b:1065
  004d:0830  MOV AX,0x0
  004d:0833  LES BX,[BP + 0xc]
  004d:0836  MOV word ptr ES:[BX + 0x2],AX
  004d:083a  MOV word ptr ES:[BX + 0x6],AX
  004d:083e  MOV word ptr ES:[BX + 0x4],AX
  004d:0842  JMP 0x004d:07a6
  004d:0845  LES BX,[BP + 0xc]
  004d:0848  CMP word ptr ES:[BX + 0x2],0x0
  004d:084d  JZ 0x004d:0862
  004d:084f  MOV SI,word ptr ES:[BX + 0x4]
  004d:0853  CMP byte ptr ES:[BX + SI + 0x8],0xa
  004d:0858  JNZ 0x004d:0862
  004d:085a  DEC word ptr ES:[BX + 0x2]
  004d:085e  DEC word ptr ES:[BX + 0x4]
  004d:0862  LES BX,[BP + -0x4]
  004d:0865  MOV AL,byte ptr ES:[BX + 0xac]
  004d:086a  RCR AL,0x1
  004d:086c  JNC 0x004d:08c6
  004d:086e  LES BX,[BP + 0xc]
  004d:0871  MOV AX,word ptr ES:[BX + 0x2]
  004d:0875  OR AX,AX
  004d:0877  JZ 0x004d:08c6
  004d:0879  MOV SI,word ptr ES:[BX + 0x4]
  004d:087d  MOV AL,byte ptr ES:[BX + SI + 0x8]
  004d:0881  MOV CL,0x3
  004d:0883  MUL CL
  004d:0885  MOV SI,AX
  004d:0887  LES BX,[BP + -0x8]
  004d:088a  CMP byte ptr ES:[BX + SI + 0x2],0x1
  004d:088f  JNZ 0x004d:089b
  004d:0891  LES BX,[BP + 0xc]
  004d:0894  MOV AX,word ptr ES:[BX + 0x2]
  004d:0898  DEC AX
  004d:0899  JMP 0x004d:08a2
  004d:089b  LES BX,[BP + 0xc]
  004d:089e  MOV AX,word ptr ES:[BX + 0x2]
  004d:08a2  MOV word ptr [BP + -0x10],AX
  004d:08a5  LES BX,[BP + -0x4]
  004d:08a8  LES BX,ES:[BX + 0x6a]
  004d:08ac  PUSH ES
  004d:08ad  PUSH BX
  004d:08ae  PUSH word ptr [BP + -0x10]
  004d:08b1  LEA AX,[BP + -0x12]
  004d:08b4  PUSH SS
  004d:08b5  PUSH AX
  004d:08b6  LES BX,[BP + 0xc]
  004d:08b9  LEA AX,[BX + 0x8]
  004d:08bc  PUSH ES
  004d:08bd  PUSH AX
  004d:08be  CALLF 0x01f4:002d
  004d:08c3  MOV word ptr [BP + -0x16],AX
  004d:08c6  LES BX,[BP + 0x10]
  004d:08c9  PUSH ES
  004d:08ca  PUSH BX
  004d:08cb  LES BX,[BP + 0xc]
  004d:08ce  LEA AX,[BX + 0x8]
  004d:08d1  PUSH ES
  004d:08d2  PUSH AX
  004d:08d3  LES BX,[BP + 0xc]
  004d:08d6  PUSH word ptr ES:[BX + 0x2]
  004d:08da  CALLF 0x004d:0a10
  004d:08df  MOV AX,0x0
  004d:08e2  LES BX,[BP + 0xc]
  004d:08e5  MOV word ptr ES:[BX + 0x2],AX
  004d:08e9  MOV word ptr ES:[BX + 0x6],AX
  004d:08ed  MOV word ptr ES:[BX + 0x4],AX
  004d:08f1  MOV AX,0x2
  004d:08f4  MOV SP,BP
  004d:08f6  POP BP
  004d:08f7  POP DS
  004d:08f8  RETF 0xc

FUN_004d_08fb:
  004d:08fb  PUSH BP
  004d:08fc  MOV BP,SP
  004d:08fe  SUB SP,0x10
  004d:0901  LES BX,[BP + 0x14]
  004d:0904  LES AX,ES:[BX + 0x2]
  004d:0908  MOV word ptr [BP + -0x4],AX
  004d:090b  MOV word ptr [BP + -0x2],ES
  004d:090e  LES BX,[BP + 0x10]
  004d:0911  MOV AX,word ptr ES:[BX]
  004d:0914  LES BX,[BP + 0xc]
  004d:0917  CMP AX,word ptr ES:[BX]
  004d:091a  JA 0x004d:091f
  004d:091c  JMP 0x004d:0a07
  004d:091f  MOV byte ptr [BP + -0xf],0x0
  004d:0923  CMP byte ptr [BP + -0xf],0x0
  004d:0927  JZ 0x004d:092c
  004d:0929  JMP 0x004d:0a07
  004d:092c  MOV word ptr [BP + -0x6],0x0
  004d:0931  LES BX,[BP + 0x10]
  004d:0934  MOV AX,word ptr ES:[BX]
  004d:0937  LES SI,[BP + 0xc]
  004d:093a  MOV CX,word ptr ES:[SI]
  004d:093d  SUB AX,CX
  004d:093f  MOV word ptr [BP + -0xa],AX
  004d:0942  MOV DX,0xfffe
  004d:0945  MOV word ptr [BP + -0xc],DX
  004d:0948  LES BX,[BP + -0x4]
  004d:094b  LES BX,ES:[BX + 0x66]
  004d:094f  PUSH ES
  004d:0950  PUSH BX
  004d:0951  LES BX,[BP + 0x14]
  004d:0954  LES BX,ES:[BX + 0x16]
  004d:0958  PUSH ES
  004d:0959  PUSH BX
  004d:095a  PUSH DX
  004d:095b  LES BX,[BP + 0x8]
  004d:095e  PUSH word ptr ES:[BX]
  004d:0961  LES BX,[BP + 0x4]
  004d:0964  PUSH word ptr ES:[BX]
  004d:0967  PUSH AX
  004d:0968  LEA AX,[BP + -0x6]
  004d:096b  PUSH SS
  004d:096c  PUSH AX
  004d:096d  MOV SI,CX
  004d:096f  LES BX,[BP + 0x10]
  004d:0972  LEA AX,[BX + SI + 0x8]
  004d:0975  PUSH ES
  004d:0976  PUSH AX
  004d:0977  CALLF 0x01f4:0051
  004d:097c  MOV word ptr [BP + -0xe],AX
  004d:097f  CMP AX,0x101
  004d:0982  JZ 0x004d:098a
  004d:0984  CMP word ptr [BP + -0x6],0x0
  004d:0988  JNZ 0x004d:098f
  004d:098a  MOV AX,0xfd9d
  004d:098d  JMP 0x004d:0a0a
  004d:098f  CMP word ptr [BP + -0xe],-0x1
  004d:0993  JG 0x004d:099a
  004d:0995  MOV AX,0xfeb3
  004d:0998  JMP 0x004d:0a0a
  004d:099a  MOV AX,0x0
  004d:099d  LES BX,[BP + 0x8]
  004d:09a0  MOV word ptr ES:[BX],AX
  004d:09a3  LES BX,[BP + 0x4]
  004d:09a6  MOV word ptr ES:[BX],AX
  004d:09a9  MOV AX,word ptr [BP + -0x6]
  004d:09ac  LES BX,[BP + 0xc]
  004d:09af  ADD AX,word ptr ES:[BX]
  004d:09b2  DEC AX
  004d:09b3  MOV word ptr [BP + -0x8],AX
  004d:09b6  MOV SI,AX
  004d:09b8  LES BX,[BP + 0x10]
  004d:09bb  CMP byte ptr ES:[BX + SI + 0x8],0x93
  004d:09c0  JNZ 0x004d:09e4
  004d:09c2  DEC word ptr [BP + -0x6]
  004d:09c5  LES BX,[BP + 0x14]
  004d:09c8  PUSH ES
  004d:09c9  PUSH BX
  004d:09ca  CALLF 0x005f:0dcd
  004d:09cf  MOV word ptr [BP + -0xe],AX
  004d:09d2  CMP AX,-0x1
  004d:09d5  JG 0x004d:09e8
  004d:09d7  LES BX,[BP + 0x14]
  004d:09da  PUSH ES
  004d:09db  PUSH BX
  004d:09dc  PUSH AX
  004d:09dd  CALLF 0x0182:0002
  004d:09e2  JMP 0x004d:09e8
  004d:09e4  MOV byte ptr [BP + -0xf],0xff
  004d:09e8  LES BX,[BP + 0xc]
  004d:09eb  MOV AX,word ptr ES:[BX]
  004d:09ee  MOV CX,word ptr [BP + -0x6]
  004d:09f1  ADD AX,CX
  004d:09f3  MOV word ptr ES:[BX],AX
  004d:09f6  ADD AX,CX
  004d:09f8  DEC AX
  004d:09f9  LES BX,[BP + 0x10]
  004d:09fc  MOV word ptr ES:[BX + 0x4],AX
  004d:0a00  ADD word ptr ES:[BX + 0x2],CX
  004d:0a04  JMP 0x004d:0923
  004d:0a07  MOV AX,0x2
  004d:0a0a  MOV SP,BP
  004d:0a0c  POP BP
  004d:0a0d  RET 0x14

DEKBDR_07_JUN_84_0a10:
  004d:0a10  PUSH DS
  004d:0a11  MOV DS,word ptr CS:[0x0]
  004d:0a16  PUSH BP
  004d:0a17  MOV BP,SP
  004d:0a19  SUB SP,0xa
  004d:0a1c  LES BX,[BP + 0xe]
  004d:0a1f  LES AX,ES:[BX + 0xed]
  004d:0a24  MOV word ptr [BP + -0x4],AX
  004d:0a27  MOV word ptr [BP + -0x2],ES
  004d:0a2a  CMP word ptr [BP + 0x8],0x0
  004d:0a2e  JZ 0x004d:0aa2
  004d:0a30  LES BX,[BP + -0x4]
  004d:0a33  MOV AX,word ptr ES:[BX + 0x4]
  004d:0a37  SUB AX,word ptr ES:[BX + 0x6]
  004d:0a3b  CMP AX,word ptr [BP + 0x8]
  004d:0a3e  JC 0x004d:0a43
  004d:0a40  JMP 0x004d:0add
  004d:0a43  LES BX,[BP + 0xe]
  004d:0a46  PUSH ES
  004d:0a47  PUSH BX
  004d:0a48  MOV AX,0x1ac
  004d:0a4b  PUSH DS
  004d:0a4c  PUSH AX
  004d:0a4d  MOV AL,0x57
  004d:0a4f  PUSH AX
  004d:0a50  LEA AX,[BP + -0x8]
  004d:0a53  PUSH SS
  004d:0a54  PUSH AX
  004d:0a55  CALLF 0x0019:0239
  004d:0a5a  CMP AX,-0x1
  004d:0a5d  JG 0x004d:0a64
  004d:0a5f  MOV AX,word ptr [BP + 0x8]
  004d:0a62  JMP 0x004d:0a6f
  004d:0a64  PUSH word ptr [BP + 0x8]
  004d:0a67  PUSH word ptr [BP + -0x8]
  004d:0a6a  CALLF 0x01e2:0259
  004d:0a6f  MOV word ptr [BP + -0x6],AX
  004d:0a72  MOV AX,word ptr [BP + -0x6]
  004d:0a75  ADD AX,0xd
  004d:0a78  DEC AX
  004d:0a79  MOV word ptr [BP + -0x6],AX
  004d:0a7c  LEA CX,[BP + -0x4]
  004d:0a7f  PUSH SS
  004d:0a80  PUSH CX
  004d:0a81  MOV DX,0x0
  004d:0a84  PUSH DX
  004d:0a85  PUSH AX
  004d:0a86  MOV AX,0x0
  004d:0a89  PUSH AX
  004d:0a8a  CALLF 0x01fa:0087
  004d:0a8f  CMP AX,-0x1
  004d:0a92  JG 0x004d:0aa5
  004d:0a94  LES BX,[BP + 0xe]
  004d:0a97  PUSH ES
  004d:0a98  PUSH BX
  004d:0a99  MOV AX,0xfde6
  004d:0a9c  PUSH AX
  004d:0a9d  CALLF 0x0182:0002
  004d:0aa2  JMP 0x004d:0b30
  004d:0aa5  MOV AL,0x0
  004d:0aa7  LES DI,[BP + -0x4]
  004d:0aaa  MOV CX,word ptr [BP + -0x6]
  004d:0aad  CLD
  004d:0aae  STOSB.REP ES:DI
  004d:0ab0  MOV AX,word ptr [BP + -0x6]
  004d:0ab3  LES BX,[BP + -0x4]
  004d:0ab6  MOV word ptr ES:[BX + 0x4],AX
  004d:0aba  PUSH ES
  004d:0abb  LES SI,[BP + 0xe]
  004d:0abe  LES AX,ES:[SI + 0xed]
  004d:0ac3  PUSH ES
  004d:0ac4  MOV ES,word ptr [BP + -0xc]
  004d:0ac7  MOV word ptr ES:[BX],AX
  004d:0aca  POP DX
  004d:0acb  MOV word ptr ES:[BX + 0x2],DX
  004d:0acf  LES SI,[BP + 0xe]
  004d:0ad2  MOV word ptr ES:[SI + 0xed],BX
  004d:0ad7  POP DX
  004d:0ad8  MOV word ptr ES:[SI + 0xef],DX
  004d:0add  LES BX,[BP + -0x4]
  004d:0ae0  CMP word ptr ES:[BX + 0x6],0x0
  004d:0ae5  JNZ 0x004d:0b00
  004d:0ae7  MOV AX,word ptr ES:[BX + 0x4]
  004d:0aeb  DEC AX
  004d:0aec  MOV word ptr ES:[BX + 0x8],AX
  004d:0af0  MOV CX,word ptr [BP + 0x8]
  004d:0af3  SUB AX,CX
  004d:0af5  INC AX
  004d:0af6  MOV word ptr ES:[BX + 0xa],AX
  004d:0afa  MOV word ptr ES:[BX + 0x6],CX
  004d:0afe  JMP 0x004d:0b0e
  004d:0b00  LES BX,[BP + -0x4]
  004d:0b03  MOV AX,word ptr [BP + 0x8]
  004d:0b06  ADD word ptr ES:[BX + 0x6],AX
  004d:0b0a  SUB word ptr ES:[BX + 0xa],AX
  004d:0b0e  LES AX,[BP + 0xa]
  004d:0b11  MOV DI,ES
  004d:0b13  OR DI,AX
  004d:0b15  JZ 0x004d:0b30
  004d:0b17  PUSH ES
  004d:0b18  LES BX,[BP + -0x4]
  004d:0b1b  MOV SI,word ptr ES:[BX + 0xa]
  004d:0b1f  LEA DI,[BX + SI + 0xc]
  004d:0b22  MOV SI,AX
  004d:0b24  MOV CX,word ptr [BP + 0x8]
  004d:0b27  PUSH DS
  004d:0b28  MOV DS,word ptr [BP + -0xc]
  004d:0b2b  CLD
  004d:0b2c  MOVSB.REP ES:DI,SI
  004d:0b2e  POP DS
  004d:0b2f  POP CX
  004d:0b30  MOV SP,BP
  004d:0b32  POP BP
  004d:0b33  POP DS
  004d:0b34  RETF 0xa

FUN_004d_0b37:
  004d:0b37  PUSH BP
  004d:0b38  MOV BP,SP
  004d:0b3a  LES BX,[BP + 0x6]
  004d:0b3d  MOV AX,word ptr ES:[BX + 0x6]
  004d:0b41  ADD AX,word ptr ES:[BX + 0x2]
  004d:0b45  CMP AX,word ptr ES:[BX]
  004d:0b48  JC 0x004d:0b4f
  004d:0b4a  MOV AX,0xfde6
  004d:0b4d  JMP 0x004d:0b6a
  004d:0b4f  LES BX,[BP + 0x6]
  004d:0b52  MOV SI,word ptr ES:[BX + 0x2]
  004d:0b56  MOV AX,word ptr ES:[BX + 0x6]
  004d:0b5a  ADD SI,AX
  004d:0b5c  MOV AL,byte ptr [BP + 0x4]
  004d:0b5f  MOV byte ptr ES:[BX + SI + 0x8],AL
  004d:0b63  INC word ptr ES:[BX + 0x2]
  004d:0b67  MOV AX,0x2
  004d:0b6a  POP BP
  004d:0b6b  RET 0x6

FUN_004d_0b6e:
  004d:0b6e  PUSH BP
  004d:0b6f  MOV BP,SP
  004d:0b71  SUB SP,0x18
  004d:0b74  LES BX,[BP + 0x10]
  004d:0b77  MOV AX,word ptr ES:[BX + 0x6]
  004d:0b7b  MOV word ptr [BP + -0x2],AX
  004d:0b7e  OR AX,AX
  004d:0b80  JNZ 0x004d:0b87
  004d:0b82  MOV AL,0x0
  004d:0b84  JMP 0x004d:0e06
  004d:0b87  LES BX,[BP + 0x10]
  004d:0b8a  MOV SI,word ptr ES:[BX + 0xa]
  004d:0b8e  LEA AX,[BX + SI + 0xc]
  004d:0b91  MOV word ptr [BP + -0x6],AX
  004d:0b94  MOV word ptr [BP + -0x4],ES
  004d:0b97  MOV AL,0x0
  004d:0b99  MOV byte ptr [BP + -0x12],AL
  004d:0b9c  MOV byte ptr [BP + -0x13],AL
  004d:0b9f  MOV AH,0x0
  004d:0ba1  MOV word ptr [BP + -0xa],AX
  004d:0ba4  MOV byte ptr [BP + -0x16],AL
  004d:0ba7  LES BX,[BP + 0x4]
  004d:0baa  MOV word ptr ES:[BX],0xffff
  004d:0baf  MOV AX,word ptr [BP + -0xa]
  004d:0bb2  CMP word ptr [BP + -0x2],AX
  004d:0bb5  JA 0x004d:0bba
  004d:0bb7  JMP 0x004d:0db9
  004d:0bba  CMP byte ptr [BP + -0x16],0x0
  004d:0bbe  JZ 0x004d:0bc3
  004d:0bc0  JMP 0x004d:0db9
  004d:0bc3  LES BX,[BP + 0xc]
  004d:0bc6  MOV CX,word ptr ES:[BX + 0x6]
  004d:0bca  ADD CX,word ptr ES:[BX + 0x2]
  004d:0bce  CMP CX,word ptr ES:[BX]
  004d:0bd1  JC 0x004d:0bd6
  004d:0bd3  JMP 0x004d:0db9
  004d:0bd6  MOV CL,byte ptr [BP + -0x13]
  004d:0bd9  MOV byte ptr [BP + -0x12],CL
  004d:0bdc  LES BX,[BP + -0x6]
  004d:0bdf  MOV SI,AX
  004d:0be1  MOV AL,byte ptr ES:[BX + SI]
  004d:0be4  MOV byte ptr [BP + -0xf],AL
  004d:0be7  MOV DI,0x0
  004d:0bea  MOV CX,0xa
  004d:0bed  PUSH DS
  004d:0bee  POP ES
  004d:0bef  CLD
  004d:0bf0  MOV DX,CX
  004d:0bf2  JCXZ 0x004d:0bfa
  004d:0bf4  SCASB.REPNE ES:DI
  004d:0bf6  JNZ 0x004d:0bf0
  004d:0bf8  SUB DX,CX
  004d:0bfa  DEC DX
  004d:0bfb  MOV word ptr [BP + -0xc],DX
  004d:0bfe  CMP DX,-0x1
  004d:0c01  JZ 0x004d:0c12
  004d:0c03  MOV BX,DX
  004d:0c05  MOV AL,byte ptr [BX + 0xa]
  004d:0c09  MOV byte ptr [BP + -0x10],AL
  004d:0c0c  MOV byte ptr [BP + -0x11],0x81
  004d:0c10  JMP 0x004d:0c28
  004d:0c12  MOV AL,byte ptr [BP + -0xf]
  004d:0c15  MOV byte ptr [BP + -0x10],AL
  004d:0c18  MOV CL,0x3
  004d:0c1a  MUL CL
  004d:0c1c  LES BX,[BP + 0x14]
  004d:0c1f  MOV SI,AX
  004d:0c21  MOV AL,byte ptr ES:[BX + SI + 0x1]
  004d:0c25  MOV byte ptr [BP + -0x11],AL
  004d:0c28  MOV AL,byte ptr [BP + 0xa]
  004d:0c2b  CMP AL,byte ptr [BP + -0xf]
  004d:0c2e  JNZ 0x004d:0c36
  004d:0c30  MOV byte ptr [BP + -0x14],0x1
  004d:0c34  JMP 0x004d:0c73
  004d:0c36  MOV AL,byte ptr [BP + 0x8]
  004d:0c39  CMP AL,byte ptr [BP + -0xf]
  004d:0c3c  JNZ 0x004d:0c44
  004d:0c3e  MOV byte ptr [BP + -0x14],0x3
  004d:0c42  JMP 0x004d:0c34
  004d:0c44  CMP byte ptr [BP + -0x11],0x81
  004d:0c48  JZ 0x004d:0c50
  004d:0c4a  CMP byte ptr [BP + -0xf],0x20
  004d:0c4e  JNZ 0x004d:0c7b
  004d:0c50  MOV AL,byte ptr [BP + -0x12]
  004d:0c53  MOV CL,0x17
  004d:0c55  MUL CL
  004d:0c57  MOV BX,AX
  004d:0c59  MOV AL,byte ptr [BX + 0x29]
  004d:0c5d  RCR AL,0x1
  004d:0c5f  JNC 0x004d:0c69
  004d:0c61  CMP byte ptr [BP + -0xf],0x20
  004d:0c65  JNZ 0x004d:0c6f
  004d:0c67  JMP 0x004d:0c75
  004d:0c69  CMP byte ptr [BP + -0x11],0x81
  004d:0c6d  JNZ 0x004d:0c75
  004d:0c6f  MOV byte ptr [BP + -0x14],0x2
  004d:0c73  JMP 0x004d:0cdc
  004d:0c75  MOV byte ptr [BP + -0x14],0x4
  004d:0c79  JMP 0x004d:0cdc
  004d:0c7b  CMP byte ptr [BP + -0x11],0x8
  004d:0c7f  JNZ 0x004d:0c87
  004d:0c81  MOV byte ptr [BP + -0x14],0x5
  004d:0c85  JMP 0x004d:0cdc
  004d:0c87  CMP byte ptr [BP + -0x11],0x9
  004d:0c8b  JNZ 0x004d:0c93
  004d:0c8d  MOV byte ptr [BP + -0x14],0x6
  004d:0c91  JMP 0x004d:0cdc
  004d:0c93  MOV AL,0x7
  004d:0c95  CMP byte ptr [BP + -0x11],AL
  004d:0c98  JNZ 0x004d:0ccc
  004d:0c9a  MOV CX,word ptr [BP + -0xa]
  004d:0c9d  INC CX
  004d:0c9e  CMP CX,word ptr [BP + -0x2]
  004d:0ca1  JNC 0x004d:0cc1
  004d:0ca3  LES BX,[BP + -0x6]
  004d:0ca6  MOV SI,word ptr [BP + -0xa]
  004d:0ca9  MOV AL,byte ptr ES:[BX + SI + 0x1]
  004d:0cad  MOV byte ptr [BP + -0x17],AL
  004d:0cb0  MOV CL,0x3
  004d:0cb2  MUL CL
  004d:0cb4  MOV SI,AX
  004d:0cb6  LES BX,[BP + 0x14]
  004d:0cb9  MOV AL,0x7
  004d:0cbb  CMP byte ptr ES:[BX + SI + 0x1],AL
  004d:0cbf  JZ 0x004d:0cc6
  004d:0cc1  MOV byte ptr [BP + -0x14],AL
  004d:0cc4  JMP 0x004d:0cdc
  004d:0cc6  MOV byte ptr [BP + -0x14],0x8
  004d:0cca  JMP 0x004d:0cdc
  004d:0ccc  CMP byte ptr [BP + -0x11],0x9
  004d:0cd0  JA 0x004d:0cd8
  004d:0cd2  MOV byte ptr [BP + -0x14],0x0
  004d:0cd6  JMP 0x004d:0cdc
  004d:0cd8  MOV byte ptr [BP + -0x14],0x9
  004d:0cdc  MOV AL,byte ptr [BP + -0x12]
  004d:0cdf  MOV CL,0x17
  004d:0ce1  MUL CL
  004d:0ce3  MOV DL,byte ptr [BP + -0x14]
  004d:0ce6  MOV DH,0x0
  004d:0ce8  MOV BX,AX
  004d:0cea  MOV SI,DX
  004d:0cec  MOV AL,byte ptr [BX + SI + 0x1e]
  004d:0cf0  MOV byte ptr [BP + -0x15],AL
  004d:0cf3  MOV DL,byte ptr [BX + SI + 0x14]
  004d:0cf7  MOV byte ptr [BP + -0x13],DL
  004d:0cfa  XCHG AX,DX
  004d:0cfb  MUL CL
  004d:0cfd  MOV BX,AX
  004d:0cff  MOV AL,byte ptr [BX + 0x28]
  004d:0d03  MOV byte ptr [BP + -0x16],AL
  004d:0d06  CMP DL,0x9
  004d:0d09  JNC 0x004d:0d41
  004d:0d0b  MOV DH,0x0
  004d:0d0d  SHL DX,0x1
  004d:0d0f  MOV BX,DX
  004d:0d11  JMP word ptr CS:[BX + 0xd16]
  004d:0d28  LES BX,[BP + 0xc]
  004d:0d2b  PUSH ES
  004d:0d2c  PUSH BX
  004d:0d2d  PUSH word ptr [BP + -0xf]
  004d:0d30  JMP 0x004d:0d59
  004d:0d32  LES BX,[BP + 0xc]
  004d:0d35  PUSH ES
  004d:0d36  PUSH BX
  004d:0d37  PUSH word ptr [BP + -0x10]
  004d:0d3a  JMP 0x004d:0d59
  004d:0d3c  CALLF 0x01fa:0000
  004d:0d41  JMP 0x004d:0db3
  004d:0d43  LES BX,[BP + 0xc]
  004d:0d46  PUSH ES
  004d:0d47  PUSH BX
  004d:0d48  MOV AL,0x27
  004d:0d4a  PUSH AX
  004d:0d4b  CALL 0x004d:0b37
  004d:0d4e  MOV word ptr [BP + -0xe],AX
  004d:0d51  LES BX,[BP + 0xc]
  004d:0d54  PUSH ES
  004d:0d55  PUSH BX
  004d:0d56  MOV AL,0x29
  004d:0d58  PUSH AX
  004d:0d59  CALL 0x004d:0b37
  004d:0d5c  MOV word ptr [BP + -0xe],AX
  004d:0d5f  JMP 0x004d:0db3
  004d:0d61  LES BX,[BP + 0xc]
  004d:0d64  PUSH ES
  004d:0d65  PUSH BX
  004d:0d66  MOV AL,0x29
  004d:0d68  PUSH AX
  004d:0d69  CALL 0x004d:0b37
  004d:0d6c  MOV word ptr [BP + -0xe],AX
  004d:0d6f  DEC word ptr [BP + -0xa]
  004d:0d72  JMP 0x004d:0db3
  004d:0d74  LES BX,[BP + 0xc]
  004d:0d77  PUSH ES
  004d:0d78  PUSH BX
  004d:0d79  PUSH word ptr [BP + -0x10]
  004d:0d7c  CALL 0x004d:0b37
  004d:0d7f  MOV word ptr [BP + -0xe],AX
  004d:0d82  LES BX,[BP + 0xc]
  004d:0d85  PUSH ES
  004d:0d86  PUSH BX
  004d:0d87  PUSH word ptr [BP + -0x17]
  004d:0d8a  CALL 0x004d:0b37
  004d:0d8d  MOV word ptr [BP + -0xe],AX
  004d:0d90  INC word ptr [BP + -0xa]
  004d:0d93  JMP 0x004d:0db3
  004d:0d95  LES BX,[BP + 0xc]
  004d:0d98  PUSH ES
  004d:0d99  PUSH BX
  004d:0d9a  PUSH word ptr [BP + -0x10]
  004d:0d9d  CALL 0x004d:0b37
  004d:0da0  CMP AX,0x2
  004d:0da3  JL 0x004d:0db3
  004d:0da5  LES BX,[BP + 0xc]
  004d:0da8  MOV AX,word ptr ES:[BX + 0x2]
  004d:0dac  DEC AX
  004d:0dad  LES BX,[BP + 0x4]
  004d:0db0  MOV word ptr ES:[BX],AX
  004d:0db3  INC word ptr [BP + -0xa]
  004d:0db6  JMP 0x004d:0baf
  004d:0db9  LES BX,[BP + 0xc]
  004d:0dbc  MOV AX,word ptr ES:[BX + 0x2]
  004d:0dc0  OR AX,AX
  004d:0dc2  JZ 0x004d:0dcd
  004d:0dc4  ADD AX,word ptr ES:[BX + 0x6]
  004d:0dc8  DEC AX
  004d:0dc9  MOV word ptr ES:[BX + 0x4],AX
  004d:0dcd  LES BX,[BP + 0x10]
  004d:0dd0  MOV AX,word ptr [BP + -0xa]
  004d:0dd3  CMP word ptr ES:[BX + 0x6],AX
  004d:0dd7  JBE 0x004d:0de3
  004d:0dd9  ADD word ptr ES:[BX + 0xa],AX
  004d:0ddd  SUB word ptr ES:[BX + 0x6],AX
  004d:0de1  JMP 0x004d:0df9
  004d:0de3  LES BX,[BP + 0x10]
  004d:0de6  MOV AX,word ptr ES:[BX + 0x4]
  004d:0dea  DEC AX
  004d:0deb  MOV word ptr ES:[BX + 0xa],AX
  004d:0def  MOV word ptr ES:[BX + 0x8],AX
  004d:0df3  MOV word ptr ES:[BX + 0x6],0x0
  004d:0df9  MOV AL,byte ptr [BP + -0x13]
  004d:0dfc  MOV CL,0x17
  004d:0dfe  MUL CL
  004d:0e00  MOV BX,AX
  004d:0e02  MOV AL,byte ptr [BX + 0x2a]
  004d:0e06  MOV SP,BP
  004d:0e08  POP BP
  004d:0e09  RET 0x14
