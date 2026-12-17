
DESCR1_06_MAR_84_0002:
  0085:0002  PUSH DS
  0085:0003  MOV DS,word ptr CS:[0x0]
  0085:0008  PUSH BP
  0085:0009  MOV BP,SP
  0085:000b  SUB SP,0x10
  0085:000e  LES BX,[BP + 0xc]
  0085:0011  CMP byte ptr ES:[BX + 0x118],0x0
  0085:0017  JNZ 0x0085:0069
  0085:0019  PUSH ES
  0085:001a  PUSH BX
  0085:001b  LEA AX,[BP + -0x8]
  0085:001e  PUSH SS
  0085:001f  PUSH AX
  0085:0020  CALLF 0x0045:0430
  0085:0025  CMP AX,-0x1
  0085:0028  JG 0x0085:0030
  0085:002a  MOV AX,0xfda5
  0085:002d  JMP 0x0085:00db
  0085:0030  LES BX,[BP + -0x8]
  0085:0033  MOV AX,word ptr ES:[BX + 0x8]
  0085:0037  LES SI,[BP + 0x8]
  0085:003a  MOV word ptr ES:[SI],AX
  0085:003d  PUSH ES
  0085:003e  LES BX,[BP + -0x8]
  0085:0041  MOV AX,word ptr ES:[BX + 0xa]
  0085:0045  POP ES
  0085:0046  MOV word ptr ES:[SI + 0x2],AX
  0085:004a  LES BX,[BP + -0x8]
  0085:004d  PUSH ES
  0085:004e  PUSH BX
  0085:004f  CALLF 0x01fa:0090
  0085:0054  CMP AX,-0x1
  0085:0057  JG 0x0085:00d8
  0085:0059  LES BX,[BP + 0xc]
  0085:005c  PUSH ES
  0085:005d  PUSH BX
  0085:005e  MOV AX,0xfeca
  0085:0061  PUSH AX
  0085:0062  CALLF 0x0182:0002
  0085:0067  JMP 0x0085:00d8
  0085:0069  LES BX,[BP + 0xc]
  0085:006c  LES AX,ES:[BX + 0x2]
  0085:0070  MOV word ptr [BP + -0x4],AX
  0085:0073  MOV word ptr [BP + -0x2],ES
  0085:0076  LES BX,[BP + 0xc]
  0085:0079  LES BX,ES:[BX + 0xa]
  0085:007d  MOV word ptr [BP + -0xc],BX
  0085:0080  MOV word ptr [BP + -0xa],ES
  0085:0083  MOV word ptr ES:[BX + 0x10],0x12
  0085:0089  PUSH BX
  0085:008a  PUSH ES
  0085:008b  LES BX,[BP + -0x4]
  0085:008e  MOV AL,byte ptr ES:[BX + 0x58]
  0085:0092  POP DI
  0085:0093  POP SI
  0085:0094  MOV DI,ES
  0085:0096  MOV byte ptr ES:[SI + 0x1a],AL
  0085:009a  LES BX,[BP + -0x4]
  0085:009d  MOV AL,byte ptr ES:[BX + 0x59]
  0085:00a1  MOV DI,ES
  0085:00a3  MOV byte ptr ES:[SI + 0x1b],AL
  0085:00a7  LES AX,[BP + 0x8]
  0085:00aa  PUSH ES
  0085:00ab  MOV DI,ES
  0085:00ad  MOV word ptr ES:[SI + 0x1c],AX
  0085:00b1  POP DX
  0085:00b2  MOV word ptr ES:[SI + 0x1e],DX
  0085:00b6  LES BX,[BP + -0x4]
  0085:00b9  PUSH word ptr ES:[BX + 0x52]
  0085:00bd  PUSH DI
  0085:00be  PUSH SI
  0085:00bf  CALLF 0x01fa:0012
  0085:00c4  CMP AX,-0x1
  0085:00c7  JLE 0x0085:00d3
  0085:00c9  LES BX,[BP + -0xc]
  0085:00cc  CMP word ptr ES:[BX + 0x18],-0x1
  0085:00d1  JG 0x0085:00d8
  0085:00d3  MOV AX,0xfe69
  0085:00d6  JMP 0x0085:00db
  0085:00d8  MOV AX,0x2
  0085:00db  MOV SP,BP
  0085:00dd  POP BP
  0085:00de  POP DS
  0085:00df  RETF 0x8

DESCR1_06_MAR_84_00e2:
  0085:00e2  PUSH DS
  0085:00e3  MOV DS,word ptr CS:[0x0]
  0085:00e8  PUSH BP
  0085:00e9  MOV BP,SP
  0085:00eb  SUB SP,0x1e
  0085:00ee  LES BX,[BP + 0xc]
  0085:00f1  CMP byte ptr ES:[BX + 0x118],0x0
  0085:00f7  JNZ 0x0085:0174
  0085:00f9  PUSH ES
  0085:00fa  PUSH BX
  0085:00fb  LEA AX,[BP + -0x8]
  0085:00fe  PUSH SS
  0085:00ff  PUSH AX
  0085:0100  CALLF 0x0045:0430
  0085:0105  CMP AX,-0x1
  0085:0108  JG 0x0085:0110
  0085:010a  MOV AX,0xfda5
  0085:010d  JMP 0x0085:0224
  0085:0110  LES BX,[BP + -0x8]
  0085:0113  MOV AX,word ptr ES:[BX + 0x14]
  0085:0117  AND AX,0x1d
  0085:011a  LES SI,[BP + 0x8]
  0085:011d  MOV word ptr ES:[SI],AX
  0085:0120  PUSH ES
  0085:0121  LES BX,[BP + -0x8]
  0085:0124  MOV AX,word ptr ES:[BX + 0xc]
  0085:0128  POP ES
  0085:0129  MOV word ptr ES:[SI + 0x2],AX
  0085:012d  PUSH ES
  0085:012e  LES BX,[BP + -0x8]
  0085:0131  MOV AX,word ptr ES:[BX + 0xe]
  0085:0135  POP ES
  0085:0136  MOV word ptr ES:[SI + 0x4],AX
  0085:013a  PUSH ES
  0085:013b  LES BX,[BP + -0x8]
  0085:013e  MOV AX,word ptr ES:[BX + 0x8]
  0085:0142  POP ES
  0085:0143  MOV word ptr ES:[SI + 0x6],AX
  0085:0147  PUSH ES
  0085:0148  LES BX,[BP + -0x8]
  0085:014b  MOV AX,word ptr ES:[BX + 0xa]
  0085:014f  POP ES
  0085:0150  MOV word ptr ES:[SI + 0x8],AX
  0085:0154  LES BX,[BP + -0x8]
  0085:0157  PUSH ES
  0085:0158  PUSH BX
  0085:0159  CALLF 0x01fa:0090
  0085:015e  CMP AX,-0x1
  0085:0161  JG 0x0085:0171
  0085:0163  LES BX,[BP + 0xc]
  0085:0166  PUSH ES
  0085:0167  PUSH BX
  0085:0168  MOV AX,0xfeca
  0085:016b  PUSH AX
  0085:016c  CALLF 0x0182:0002
  0085:0171  JMP 0x0085:0221
  0085:0174  LES BX,[BP + 0xc]
  0085:0177  LES AX,ES:[BX + 0xa]
  0085:017b  MOV word ptr [BP + -0xc],AX
  0085:017e  MOV word ptr [BP + -0xa],ES
  0085:0181  LES BX,[BP + 0xc]
  0085:0184  LES BX,ES:[BX + 0x2]
  0085:0188  MOV word ptr [BP + -0x4],BX
  0085:018b  MOV word ptr [BP + -0x2],ES
  0085:018e  LES SI,[BP + -0xc]
  0085:0191  MOV word ptr ES:[SI + 0x10],0x1b
  0085:0197  PUSH ES
  0085:0198  LES BX,[BP + -0x4]
  0085:019b  MOV AL,byte ptr ES:[BX + 0x58]
  0085:019f  POP ES
  0085:01a0  MOV byte ptr ES:[SI + 0x1a],AL
  0085:01a4  PUSH ES
  0085:01a5  LES BX,[BP + -0x4]
  0085:01a8  MOV AL,byte ptr ES:[BX + 0x59]
  0085:01ac  POP ES
  0085:01ad  MOV byte ptr ES:[SI + 0x1b],AL
  0085:01b1  LEA AX,[BP + -0x1d]
  0085:01b4  MOV word ptr ES:[SI + 0x1c],AX
  0085:01b8  MOV word ptr ES:[SI + 0x1e],SS
  0085:01bc  LES BX,[BP + -0x4]
  0085:01bf  PUSH word ptr ES:[BX + 0x52]
  0085:01c3  LES BX,[BP + -0xc]
  0085:01c6  PUSH ES
  0085:01c7  PUSH BX
  0085:01c8  CALLF 0x01fa:0012
  0085:01cd  CMP AX,-0x1
  0085:01d0  JLE 0x0085:01dc
  0085:01d2  LES BX,[BP + -0xc]
  0085:01d5  CMP word ptr ES:[BX + 0x18],-0x1
  0085:01da  JG 0x0085:01e1
  0085:01dc  MOV AX,0xfe69
  0085:01df  JMP 0x0085:0224
  0085:01e1  LES BX,[BP + 0xc]
  0085:01e4  PUSH ES
  0085:01e5  PUSH BX
  0085:01e6  LEA AX,[BP + -0x10]
  0085:01e9  PUSH SS
  0085:01ea  PUSH AX
  0085:01eb  CALLF 0x0085:0002
  0085:01f0  MOV word ptr [BP + -0x14],AX
  0085:01f3  CMP AX,-0x1
  0085:01f6  JLE 0x0085:0224
  0085:01f8  MOV AL,byte ptr [BP + -0x1d]
  0085:01fb  AND AL,0x1d
  0085:01fd  MOV AH,0x0
  0085:01ff  LES BX,[BP + 0x8]
  0085:0202  MOV word ptr ES:[BX],AX
  0085:0205  MOV AX,word ptr [BP + -0x1c]
  0085:0208  MOV word ptr ES:[BX + 0x2],AX
  0085:020c  MOV AX,word ptr [BP + -0x1a]
  0085:020f  MOV word ptr ES:[BX + 0x4],AX
  0085:0213  MOV AX,word ptr [BP + -0x10]
  0085:0216  MOV word ptr ES:[BX + 0x6],AX
  0085:021a  MOV AX,word ptr [BP + -0xe]
  0085:021d  MOV word ptr ES:[BX + 0x8],AX
  0085:0221  MOV AX,0x2
  0085:0224  MOV SP,BP
  0085:0226  POP BP
  0085:0227  POP DS
  0085:0228  RETF 0x8

DESCR1_06_MAR_84_022b:
  0085:022b  PUSH DS
  0085:022c  MOV DS,word ptr CS:[0x0]
  0085:0231  PUSH BP
  0085:0232  MOV BP,SP
  0085:0234  SUB SP,0x1a
  0085:0237  LES BX,[BP + 0xc]
  0085:023a  LES AX,ES:[BX + 0x2]
  0085:023e  MOV word ptr [BP + -0x18],AX
  0085:0241  MOV word ptr [BP + -0x16],ES
  0085:0244  LES BX,[BP + 0x8]
  0085:0247  TEST word ptr ES:[BX],0x8
  0085:024c  JZ 0x0085:02a4
  0085:024e  LES BX,[BP + 0xc]
  0085:0251  LES BX,ES:[BX + 0xa]
  0085:0255  MOV word ptr [BP + -0x4],BX
  0085:0258  MOV word ptr [BP + -0x2],ES
  0085:025b  MOV word ptr ES:[BX + 0x10],0x6
  0085:0261  PUSH BX
  0085:0262  PUSH ES
  0085:0263  LES BX,[BP + -0x18]
  0085:0266  MOV AL,byte ptr ES:[BX + 0x58]
  0085:026a  POP DI
  0085:026b  POP SI
  0085:026c  MOV DI,ES
  0085:026e  MOV byte ptr ES:[SI + 0x1a],AL
  0085:0272  LES BX,[BP + -0x18]
  0085:0275  MOV AL,byte ptr ES:[BX + 0x59]
  0085:0279  MOV DI,ES
  0085:027b  MOV byte ptr ES:[SI + 0x1b],AL
  0085:027f  LES BX,[BP + -0x18]
  0085:0282  PUSH word ptr ES:[BX + 0x52]
  0085:0286  PUSH DI
  0085:0287  PUSH SI
  0085:0288  CALLF 0x01fa:0012
  0085:028d  MOV word ptr [BP + -0x1a],AX
  0085:0290  CMP AX,-0x1
  0085:0293  JLE 0x0085:02f3
  0085:0295  LES BX,[BP + -0x4]
  0085:0298  CMP word ptr ES:[BX + 0x18],-0x1
  0085:029d  JG 0x0085:02a4
  0085:029f  MOV AX,0xfdf0
  0085:02a2  JMP 0x0085:0302
  0085:02a4  LES BX,[BP + 0x8]
  0085:02a7  TEST word ptr ES:[BX],0x10
  0085:02ac  JZ 0x0085:0304
  0085:02ae  LES BX,[BP + 0xc]
  0085:02b1  LES BX,ES:[BX + 0xa]
  0085:02b5  MOV word ptr [BP + -0x8],BX
  0085:02b8  MOV word ptr [BP + -0x6],ES
  0085:02bb  MOV word ptr ES:[BX + 0x10],0x17
  0085:02c1  PUSH ES
  0085:02c2  LES SI,[BP + -0x18]
  0085:02c5  MOV AL,byte ptr ES:[SI + 0x58]
  0085:02c9  POP ES
  0085:02ca  MOV byte ptr ES:[BX + 0x1a],AL
  0085:02ce  PUSH BX
  0085:02cf  PUSH ES
  0085:02d0  LES BX,[BP + -0x18]
  0085:02d3  MOV AL,byte ptr ES:[BX + 0x59]
  0085:02d7  POP DI
  0085:02d8  POP SI
  0085:02d9  MOV DI,ES
  0085:02db  MOV byte ptr ES:[SI + 0x1b],AL
  0085:02df  LES BX,[BP + -0x18]
  0085:02e2  PUSH word ptr ES:[BX + 0x52]
  0085:02e6  PUSH DI
  0085:02e7  PUSH SI
  0085:02e8  CALLF 0x01fa:0012
  0085:02ed  MOV word ptr [BP + -0x1a],AX
  0085:02f0  CMP AX,-0x1
  0085:02f3  JLE 0x0085:0358
  0085:02f5  LES BX,[BP + -0x8]
  0085:02f8  CMP word ptr ES:[BX + 0x18],-0x1
  0085:02fd  JG 0x0085:0304
  0085:02ff  MOV AX,0xfdef
  0085:0302  JMP 0x0085:0367
  0085:0304  LES BX,[BP + 0x8]
  0085:0307  TEST word ptr ES:[BX],0x1
  0085:030c  JZ 0x0085:0369
  0085:030e  LES BX,[BP + 0xc]
  0085:0311  LES BX,ES:[BX + 0xa]
  0085:0315  MOV word ptr [BP + -0xc],BX
  0085:0318  MOV word ptr [BP + -0xa],ES
  0085:031b  MOV word ptr ES:[BX + 0x10],0x7
  0085:0321  PUSH ES
  0085:0322  LES SI,[BP + -0x18]
  0085:0325  MOV AL,byte ptr ES:[SI + 0x58]
  0085:0329  POP ES
  0085:032a  MOV byte ptr ES:[BX + 0x1a],AL
  0085:032e  PUSH BX
  0085:032f  PUSH ES
  0085:0330  LES BX,[BP + -0x18]
  0085:0333  MOV AL,byte ptr ES:[BX + 0x59]
  0085:0337  POP DI
  0085:0338  POP SI
  0085:0339  MOV DI,ES
  0085:033b  MOV byte ptr ES:[SI + 0x1b],AL
  0085:033f  MOV byte ptr ES:[SI + 0x1c],0x5
  0085:0344  LES BX,[BP + -0x18]
  0085:0347  PUSH word ptr ES:[BX + 0x52]
  0085:034b  PUSH DI
  0085:034c  PUSH SI
  0085:034d  CALLF 0x01fa:0012
  0085:0352  MOV word ptr [BP + -0x1a],AX
  0085:0355  CMP AX,-0x1
  0085:0358  JLE 0x0085:03cf
  0085:035a  LES BX,[BP + -0xc]
  0085:035d  CMP word ptr ES:[BX + 0x18],-0x1
  0085:0362  JG 0x0085:0369
  0085:0364  MOV AX,0xfdee
  0085:0367  JMP 0x0085:03d2
  0085:0369  LES BX,[BP + 0xc]
  0085:036c  LES BX,ES:[BX + 0xa]
  0085:0370  MOV word ptr [BP + -0x10],BX
  0085:0373  MOV word ptr [BP + -0xe],ES
  0085:0376  MOV word ptr ES:[BX + 0x10],0x13
  0085:037c  PUSH ES
  0085:037d  LES SI,[BP + -0x18]
  0085:0380  MOV AL,byte ptr ES:[SI + 0x58]
  0085:0384  POP ES
  0085:0385  MOV byte ptr ES:[BX + 0x1a],AL
  0085:0389  PUSH BX
  0085:038a  PUSH ES
  0085:038b  LES BX,[BP + -0x18]
  0085:038e  MOV AL,byte ptr ES:[BX + 0x59]
  0085:0392  POP DI
  0085:0393  POP SI
  0085:0394  MOV DI,ES
  0085:0396  MOV byte ptr ES:[SI + 0x1b],AL
  0085:039a  MOV byte ptr ES:[SI + 0x1c],0x1
  0085:039f  LES BX,[BP + 0x8]
  0085:03a2  MOV AX,word ptr ES:[BX + 0x2]
  0085:03a6  MOV DI,ES
  0085:03a8  MOV word ptr ES:[SI + 0x1d],AX
  0085:03ac  LES BX,[BP + 0x8]
  0085:03af  MOV AX,word ptr ES:[BX + 0x4]
  0085:03b3  MOV DI,ES
  0085:03b5  MOV word ptr ES:[SI + 0x1f],AX
  0085:03b9  LES BX,[BP + -0x18]
  0085:03bc  PUSH word ptr ES:[BX + 0x52]
  0085:03c0  PUSH DI
  0085:03c1  PUSH SI
  0085:03c2  CALLF 0x01fa:0012
  0085:03c7  MOV word ptr [BP + -0x1a],AX
  0085:03ca  CMP AX,-0x1
  0085:03cd  JG 0x0085:03d4
  0085:03cf  MOV AX,0xfe69
  0085:03d2  JMP 0x0085:0404
  0085:03d4  LES BX,[BP + -0x10]
  0085:03d7  CMP word ptr ES:[BX + 0x18],0x2
  0085:03dc  JZ 0x0085:03e3
  0085:03de  MOV AX,0xfded
  0085:03e1  JMP 0x0085:0404
  0085:03e3  LES BX,[BP + 0xc]
  0085:03e6  PUSH ES
  0085:03e7  PUSH BX
  0085:03e8  LES BX,[BP + -0x18]
  0085:03eb  PUSH word ptr ES:[BX + 0x58]
  0085:03ef  PUSH word ptr ES:[BX + 0x59]
  0085:03f3  LES BX,[BP + 0x8]
  0085:03f6  PUSH word ptr ES:[BX + 0x6]
  0085:03fa  PUSH word ptr ES:[BX + 0x8]
  0085:03fe  CALL 0x0085:063a
  0085:0401  MOV word ptr [BP + -0x1a],AX
  0085:0404  MOV SP,BP
  0085:0406  POP BP
  0085:0407  POP DS
  0085:0408  RETF 0x8

DESCR1_06_MAR_84_040b:
  0085:040b  PUSH DS
  0085:040c  MOV DS,word ptr CS:[0x0]
  0085:0411  PUSH BP
  0085:0412  MOV BP,SP
  0085:0414  SUB SP,0x14
  0085:0417  LES BX,[BP + 0xc]
  0085:041a  LES AX,ES:[BX + 0x2]
  0085:041e  MOV word ptr [BP + -0x8],AX
  0085:0421  MOV word ptr [BP + -0x6],ES
  0085:0424  MOV AL,0x0
  0085:0426  LES DI,[BP + 0x8]
  0085:0429  MOV CX,0x6
  0085:042c  CLD
  0085:042d  STOSB.REP ES:DI
  0085:042f  LES BX,[BP + 0xc]
  0085:0432  LES BX,ES:[BX + 0xa]
  0085:0436  MOV word ptr [BP + -0x4],BX
  0085:0439  MOV word ptr [BP + -0x2],ES
  0085:043c  MOV word ptr ES:[BX + 0x10],0x21
  0085:0442  PUSH ES
  0085:0443  LES SI,[BP + 0x8]
  0085:0446  LEA AX,[SI + 0x2]
  0085:0449  PUSH ES
  0085:044a  MOV ES,word ptr [BP + -0x16]
  0085:044d  MOV word ptr ES:[BX + 0x1c],AX
  0085:0451  POP DX
  0085:0452  MOV word ptr ES:[BX + 0x1e],DX
  0085:0456  LES SI,[BP + -0x8]
  0085:0459  PUSH word ptr ES:[SI + 0x52]
  0085:045d  MOV ES,word ptr [BP + -0x16]
  0085:0460  PUSH ES
  0085:0461  PUSH BX
  0085:0462  CALLF 0x01fa:0012
  0085:0467  MOV word ptr [BP + -0x14],AX
  0085:046a  CMP AX,-0x1
  0085:046d  POP CX
  0085:046e  JLE 0x0085:047a
  0085:0470  LES BX,[BP + -0x4]
  0085:0473  CMP word ptr ES:[BX + 0x18],-0x1
  0085:0478  JG 0x0085:047f
  0085:047a  MOV AX,0xfe69
  0085:047d  JMP 0x0085:04c7
  0085:047f  LES BX,[BP + -0x4]
  0085:0482  MOV AL,byte ptr ES:[BX + 0x1a]
  0085:0486  LES SI,[BP + 0x8]
  0085:0489  MOV byte ptr ES:[SI],AL
  0085:048c  PUSH ES
  0085:048d  LES BX,[BP + -0x4]
  0085:0490  MOV CL,byte ptr ES:[BX + 0x1b]
  0085:0494  POP ES
  0085:0495  MOV byte ptr ES:[SI + 0x1],CL
  0085:0499  LES BX,[BP + -0x8]
  0085:049c  CMP AL,byte ptr ES:[BX + 0x58]
  0085:04a0  JNZ 0x0085:0501
  0085:04a2  CMP CL,byte ptr ES:[BX + 0x59]
  0085:04a6  JNZ 0x0085:0501
  0085:04a8  LES BX,[BP + 0xc]
  0085:04ab  CMP byte ptr ES:[BX + 0x118],0x0
  0085:04b1  JNZ 0x0085:0501
  0085:04b3  PUSH ES
  0085:04b4  PUSH BX
  0085:04b5  LEA AX,[BP + -0xc]
  0085:04b8  PUSH SS
  0085:04b9  PUSH AX
  0085:04ba  CALLF 0x0045:0430
  0085:04bf  CMP AX,-0x1
  0085:04c2  JG 0x0085:04c9
  0085:04c4  MOV AX,0xfda5
  0085:04c7  JMP 0x0085:0504
  0085:04c9  LES BX,[BP + -0xc]
  0085:04cc  MOV AX,word ptr ES:[BX + 0x8]
  0085:04d0  LES SI,[BP + 0x8]
  0085:04d3  MOV word ptr ES:[SI + 0x2],AX
  0085:04d7  PUSH ES
  0085:04d8  LES BX,[BP + -0xc]
  0085:04db  MOV AX,word ptr ES:[BX + 0xa]
  0085:04df  POP ES
  0085:04e0  MOV word ptr ES:[SI + 0x4],AX
  0085:04e4  LES BX,[BP + -0xc]
  0085:04e7  PUSH ES
  0085:04e8  PUSH BX
  0085:04e9  CALLF 0x01fa:0090
  0085:04ee  CMP AX,-0x1
  0085:04f1  JG 0x0085:0501
  0085:04f3  LES BX,[BP + 0xc]
  0085:04f6  PUSH ES
  0085:04f7  PUSH BX
  0085:04f8  MOV AX,0xfeca
  0085:04fb  PUSH AX
  0085:04fc  CALLF 0x0182:0002
  0085:0501  MOV AX,0x2
  0085:0504  MOV SP,BP
  0085:0506  POP BP
  0085:0507  POP DS
  0085:0508  RETF 0x8

DESCR1_06_MAR_84_050b:
  0085:050b  PUSH DS
  0085:050c  MOV DS,word ptr CS:[0x0]
  0085:0511  PUSH BP
  0085:0512  MOV BP,SP
  0085:0514  SUB SP,0x8
  0085:0517  LES BX,[BP + 0x10]
  0085:051a  LES BX,ES:[BX + 0x2]
  0085:051e  MOV word ptr [BP + -0x4],BX
  0085:0521  MOV word ptr [BP + -0x2],ES
  0085:0524  PUSH ES
  0085:0525  LES SI,[BP + 0xc]
  0085:0528  MOV AL,byte ptr ES:[SI]
  0085:052b  POP ES
  0085:052c  CMP AL,byte ptr ES:[BX + 0x58]
  0085:0530  JNZ 0x0085:0545
  0085:0532  PUSH BX
  0085:0533  PUSH ES
  0085:0534  LES BX,[BP + 0xc]
  0085:0537  MOV AL,byte ptr ES:[BX + 0x1]
  0085:053b  POP DI
  0085:053c  POP BX
  0085:053d  MOV DI,ES
  0085:053f  CMP AL,byte ptr ES:[BX + 0x59]
  0085:0543  JZ 0x0085:0578
  0085:0545  LES BX,[BP + 0x10]
  0085:0548  PUSH ES
  0085:0549  PUSH BX
  0085:054a  LEA AX,[BP + -0x7]
  0085:054d  PUSH SS
  0085:054e  PUSH AX
  0085:054f  CALLF 0x005f:0d6e
  0085:0554  MOV word ptr [BP + -0x6],AX
  0085:0557  CMP AX,-0x1
  0085:055a  JLE 0x0085:0562
  0085:055c  CMP byte ptr [BP + -0x7],0x0
  0085:0560  JNZ 0x0085:0578
  0085:0562  MOV AL,0x0
  0085:0564  LES BX,[BP + 0x8]
  0085:0567  MOV byte ptr ES:[BX],AL
  0085:056a  LES DI,[BP + 0xc]
  0085:056d  MOV CX,0x6
  0085:0570  CLD
  0085:0571  STOSB.REP ES:DI
  0085:0573  MOV AX,0x2
  0085:0576  JMP 0x0085:05aa
  0085:0578  LES BX,[BP + 0x8]
  0085:057b  MOV byte ptr ES:[BX],0xff
  0085:057f  LES BX,[BP + 0x10]
  0085:0582  PUSH ES
  0085:0583  PUSH BX
  0085:0584  LES BX,[BP + 0xc]
  0085:0587  PUSH word ptr ES:[BX]
  0085:058a  PUSH word ptr ES:[BX + 0x1]
  0085:058e  PUSH word ptr ES:[BX + 0x2]
  0085:0592  PUSH word ptr ES:[BX + 0x4]
  0085:0596  CALL 0x0085:063a
  0085:0599  MOV word ptr [BP + -0x6],AX
  0085:059c  MOV AL,0x0
  0085:059e  LES DI,[BP + 0xc]
  0085:05a1  MOV CX,0x6
  0085:05a4  CLD
  0085:05a5  STOSB.REP ES:DI
  0085:05a7  MOV AX,word ptr [BP + -0x6]
  0085:05aa  MOV SP,BP
  0085:05ac  POP BP
  0085:05ad  POP DS
  0085:05ae  RETF 0xc

DESCR1_06_MAR_84_05b1:
  0085:05b1  PUSH DS
  0085:05b2  MOV DS,word ptr CS:[0x0]
  0085:05b7  PUSH BP
  0085:05b8  MOV BP,SP
  0085:05ba  SUB SP,0x6
  0085:05bd  LES BX,[BP + 0x10]
  0085:05c0  LES BX,ES:[BX + 0x2]
  0085:05c4  MOV word ptr [BP + -0x4],BX
  0085:05c7  MOV word ptr [BP + -0x2],ES
  0085:05ca  PUSH ES
  0085:05cb  LES SI,[BP + 0xc]
  0085:05ce  MOV AL,byte ptr ES:[SI]
  0085:05d1  POP ES
  0085:05d2  CMP AL,byte ptr ES:[BX + 0x58]
  0085:05d6  JNZ 0x0085:05eb
  0085:05d8  PUSH BX
  0085:05d9  PUSH ES
  0085:05da  LES BX,[BP + 0xc]
  0085:05dd  MOV AL,byte ptr ES:[BX + 0x1]
  0085:05e1  POP DI
  0085:05e2  POP BX
  0085:05e3  MOV DI,ES
  0085:05e5  CMP AL,byte ptr ES:[BX + 0x59]
  0085:05e9  JZ 0x0085:0601
  0085:05eb  MOV AL,0x0
  0085:05ed  LES BX,[BP + 0x8]
  0085:05f0  MOV byte ptr ES:[BX],AL
  0085:05f3  LES DI,[BP + 0xc]
  0085:05f6  MOV CX,0x6
  0085:05f9  CLD
  0085:05fa  STOSB.REP ES:DI
  0085:05fc  MOV AX,0x2
  0085:05ff  JMP 0x0085:0633
  0085:0601  LES BX,[BP + 0x8]
  0085:0604  MOV byte ptr ES:[BX],0xff
  0085:0608  LES BX,[BP + 0x10]
  0085:060b  PUSH ES
  0085:060c  PUSH BX
  0085:060d  LES BX,[BP + 0xc]
  0085:0610  PUSH word ptr ES:[BX]
  0085:0613  PUSH word ptr ES:[BX + 0x1]
  0085:0617  PUSH word ptr ES:[BX + 0x2]
  0085:061b  PUSH word ptr ES:[BX + 0x4]
  0085:061f  CALL 0x0085:063a
  0085:0622  MOV word ptr [BP + -0x6],AX
  0085:0625  MOV AL,0x0
  0085:0627  LES DI,[BP + 0xc]
  0085:062a  MOV CX,0x6
  0085:062d  CLD
  0085:062e  STOSB.REP ES:DI
  0085:0630  MOV AX,word ptr [BP + -0x6]
  0085:0633  MOV SP,BP
  0085:0635  POP BP
  0085:0636  POP DS
  0085:0637  RETF 0xc

FUN_0085_063a:
  0085:063a  PUSH BP
  0085:063b  MOV BP,SP
  0085:063d  SUB SP,0x10
  0085:0640  LES BX,[BP + 0xc]
  0085:0643  LES AX,ES:[BX + 0x2]
  0085:0647  MOV word ptr [BP + -0x8],AX
  0085:064a  MOV word ptr [BP + -0x6],ES
  0085:064d  LES BX,[BP + 0xc]
  0085:0650  LES AX,ES:[BX + 0xa]
  0085:0654  MOV word ptr [BP + -0x4],AX
  0085:0657  MOV word ptr [BP + -0x2],ES
  0085:065a  MOV BX,AX
  0085:065c  MOV word ptr ES:[BX + 0x10],0x24
  0085:0662  MOV AL,byte ptr [BP + 0xa]
  0085:0665  MOV byte ptr ES:[BX + 0x1a],AL
  0085:0669  MOV CL,byte ptr [BP + 0x8]
  0085:066c  MOV byte ptr ES:[BX + 0x1b],CL
  0085:0670  MOV byte ptr ES:[BX + 0x1c],0x1
  0085:0675  LES BX,[BP + -0x8]
  0085:0678  CMP byte ptr ES:[BX + 0x58],AL
  0085:067c  JNZ 0x0085:06f2
  0085:067e  CMP byte ptr ES:[BX + 0x59],CL
  0085:0682  JNZ 0x0085:06f2
  0085:0684  LES BX,[BP + 0xc]
  0085:0687  CMP byte ptr ES:[BX + 0x118],0x0
  0085:068d  JNZ 0x0085:06f2
  0085:068f  PUSH ES
  0085:0690  PUSH BX
  0085:0691  LEA AX,[BP + -0xc]
  0085:0694  PUSH SS
  0085:0695  PUSH AX
  0085:0696  CALLF 0x0045:0430
  0085:069b  CMP AX,-0x1
  0085:069e  JG 0x0085:06a5
  0085:06a0  MOV AX,0xfda5
  0085:06a3  JMP 0x0085:071f
  0085:06a5  MOV AX,word ptr [BP + 0x6]
  0085:06a8  LES BX,[BP + -0xc]
  0085:06ab  SUB AX,word ptr ES:[BX + 0x10]
  0085:06af  MOV CX,word ptr ES:[BX + 0x27]
  0085:06b3  XOR DX,DX
  0085:06b5  DIV CX
  0085:06b7  LES SI,[BP + -0x4]
  0085:06ba  MOV word ptr ES:[SI + 0x1d],AX
  0085:06be  MOV AX,word ptr [BP + 0x4]
  0085:06c1  LES BX,[BP + -0xc]
  0085:06c4  SUB AX,word ptr ES:[BX + 0x12]
  0085:06c8  XOR DX,DX
  0085:06ca  DIV CX
  0085:06cc  LES SI,[BP + -0x4]
  0085:06cf  MOV word ptr ES:[SI + 0x1f],AX
  0085:06d3  LES BX,[BP + -0xc]
  0085:06d6  PUSH ES
  0085:06d7  PUSH BX
  0085:06d8  CALLF 0x01fa:0090
  0085:06dd  CMP AX,-0x1
  0085:06e0  JG 0x0085:0703
  0085:06e2  LES BX,[BP + 0xc]
  0085:06e5  PUSH ES
  0085:06e6  PUSH BX
  0085:06e7  MOV AX,0xfeca
  0085:06ea  PUSH AX
  0085:06eb  CALLF 0x0182:0002
  0085:06f0  JMP 0x0085:0703
  0085:06f2  MOV AX,word ptr [BP + 0x6]
  0085:06f5  LES BX,[BP + -0x4]
  0085:06f8  MOV word ptr ES:[BX + 0x1d],AX
  0085:06fc  MOV AX,word ptr [BP + 0x4]
  0085:06ff  MOV word ptr ES:[BX + 0x1f],AX
  0085:0703  LES BX,[BP + -0x8]
  0085:0706  PUSH word ptr ES:[BX + 0x52]
  0085:070a  LES BX,[BP + -0x4]
  0085:070d  PUSH ES
  0085:070e  PUSH BX
  0085:070f  CALLF 0x01fa:0012
  0085:0714  MOV word ptr [BP + -0x10],AX
  0085:0717  CMP AX,-0x1
  0085:071a  JG 0x0085:0721
  0085:071c  MOV AX,0xfeb7
  0085:071f  JMP 0x0085:0733
  0085:0721  LES BX,[BP + -0x4]
  0085:0724  CMP word ptr ES:[BX + 0x18],-0x1
  0085:0729  JG 0x0085:0730
  0085:072b  MOV AX,0xfdec
  0085:072e  JMP 0x0085:0733
  0085:0730  MOV AX,0x2
  0085:0733  MOV SP,BP
  0085:0735  POP BP
  0085:0736  RET 0xc

DESCR1_06_MAR_84_0739:
  0085:0739  PUSH DS
  0085:073a  MOV DS,word ptr CS:[0x0]
  0085:073f  PUSH BP
  0085:0740  MOV BP,SP
  0085:0742  SUB SP,0x46
  0085:0745  LES BX,[BP + 0xc]
  0085:0748  LES AX,ES:[BX + 0x2]
  0085:074c  MOV word ptr [BP + -0x4],AX
  0085:074f  MOV word ptr [BP + -0x2],ES
  0085:0752  LES BX,[BP + 0xc]
  0085:0755  CMP byte ptr ES:[BX + 0x118],0x0
  0085:075b  JNZ 0x0085:0776
  0085:075d  PUSH ES
  0085:075e  PUSH BX
  0085:075f  LEA AX,[BP + -0x24]
  0085:0762  PUSH SS
  0085:0763  PUSH AX
  0085:0764  CALLF 0x0045:0430
  0085:0769  CMP AX,-0x1
  0085:076c  JLE 0x0085:0771
  0085:076e  JMP 0x0085:086e
  0085:0771  MOV AX,0xfda5
  0085:0774  JMP 0x0085:0794
  0085:0776  LEA AX,[BP + -0x24]
  0085:0779  PUSH SS
  0085:077a  PUSH AX
  0085:077b  MOV AX,0x0
  0085:077e  PUSH AX
  0085:077f  MOV AX,0x29
  0085:0782  PUSH AX
  0085:0783  MOV AX,0x0
  0085:0786  PUSH AX
  0085:0787  CALLF 0x01fa:0087
  0085:078c  CMP AX,-0x1
  0085:078f  JG 0x0085:0797
  0085:0791  MOV AX,0xfe87
  0085:0794  JMP 0x0085:0a1b
  0085:0797  MOV AL,0x0
  0085:0799  LES DI,[BP + -0x24]
  0085:079c  MOV CX,0x29
  0085:079f  CLD
  0085:07a0  STOSB.REP ES:DI
  0085:07a2  LES BX,[BP + 0xc]
  0085:07a5  LES BX,ES:[BX + 0xa]
  0085:07a9  MOV word ptr [BP + -0xc],BX
  0085:07ac  MOV word ptr [BP + -0xa],ES
  0085:07af  MOV word ptr ES:[BX + 0x10],0x1b
  0085:07b5  PUSH ES
  0085:07b6  LES SI,[BP + -0x4]
  0085:07b9  MOV AL,byte ptr ES:[SI + 0x58]
  0085:07bd  POP ES
  0085:07be  MOV byte ptr ES:[BX + 0x1a],AL
  0085:07c2  PUSH BX
  0085:07c3  PUSH ES
  0085:07c4  LES BX,[BP + -0x4]
  0085:07c7  MOV AL,byte ptr ES:[BX + 0x59]
  0085:07cb  POP DI
  0085:07cc  POP SI
  0085:07cd  MOV DI,ES
  0085:07cf  MOV byte ptr ES:[SI + 0x1b],AL
  0085:07d3  LEA AX,[BP + -0x31]
  0085:07d6  MOV word ptr ES:[SI + 0x1c],AX
  0085:07da  MOV word ptr ES:[SI + 0x1e],SS
  0085:07de  LES BX,[BP + -0x4]
  0085:07e1  PUSH word ptr ES:[BX + 0x52]
  0085:07e5  PUSH DI
  0085:07e6  PUSH SI
  0085:07e7  CALLF 0x01fa:0012
  0085:07ec  CMP AX,-0x1
  0085:07ef  JLE 0x0085:0837
  0085:07f1  LES BX,[BP + -0xc]
  0085:07f4  CMP word ptr ES:[BX + 0x18],-0x1
  0085:07f9  JLE 0x0085:0837
  0085:07fb  LES BX,[BP + 0xc]
  0085:07fe  LES BX,ES:[BX + 0xa]
  0085:0802  MOV word ptr [BP + -0x10],BX
  0085:0805  MOV word ptr [BP + -0xe],ES
  0085:0808  MOV word ptr ES:[BX + 0x10],0x11
  0085:080e  LEA AX,[BP + -0x44]
  0085:0811  MOV word ptr ES:[BX + 0x1c],AX
  0085:0815  MOV word ptr ES:[BX + 0x1e],SS
  0085:0819  LES SI,[BP + -0x4]
  0085:081c  PUSH word ptr ES:[SI + 0x52]
  0085:0820  LES BX,[BP + -0x10]
  0085:0823  PUSH ES
  0085:0824  PUSH BX
  0085:0825  CALLF 0x01fa:0012
  0085:082a  CMP AX,-0x1
  0085:082d  JLE 0x0085:0837
  0085:082f  LES BX,[BP + -0x10]
  0085:0832  CMP word ptr ES:[BX + 0x18],-0x1
  0085:0837  JG 0x0085:083c
  0085:0839  JMP 0x0085:09ac
  0085:083c  MOV AX,word ptr [BP + -0x30]
  0085:083f  LES BX,[BP + -0x24]
  0085:0842  MOV word ptr ES:[BX + 0xc],AX
  0085:0846  MOV AX,word ptr [BP + -0x2e]
  0085:0849  MOV word ptr ES:[BX + 0xe],AX
  0085:084d  MOV AX,word ptr [BP + -0x2a]
  0085:0850  MOV word ptr ES:[BX + 0x18],AX
  0085:0854  MOV AX,word ptr [BP + -0x2c]
  0085:0857  MOV word ptr ES:[BX + 0x16],AX
  0085:085b  MOV AX,word ptr [BP + -0x43]
  0085:085e  MOV word ptr ES:[BX + 0x2],AX
  0085:0862  MOV AX,word ptr [BP + -0x41]
  0085:0865  MOV word ptr ES:[BX],AX
  0085:0868  MOV word ptr ES:[BX + 0x27],0x1
  0085:086e  LES BX,[BP + 0x8]
  0085:0871  MOV AX,word ptr ES:[BX + 0x6]
  0085:0875  LES SI,[BP + -0x24]
  0085:0878  MOV CX,word ptr ES:[SI + 0xc]
  0085:087c  CMP AX,CX
  0085:087e  JC 0x0085:08aa
  0085:0880  ADD CX,word ptr ES:[SI + 0x18]
  0085:0884  DEC CX
  0085:0885  CMP CX,AX
  0085:0887  JC 0x0085:08aa
  0085:0889  LES BX,[BP + 0x8]
  0085:088c  MOV AX,word ptr ES:[BX + 0x8]
  0085:0890  LES SI,[BP + -0x24]
  0085:0893  MOV CX,word ptr ES:[SI + 0xe]
  0085:0897  CMP AX,CX
  0085:0899  JC 0x0085:08aa
  0085:089b  ADD CX,word ptr ES:[SI + 0x16]
  0085:089f  DEC CX
  0085:08a0  CMP CX,AX
  0085:08a2  JC 0x0085:08aa
  0085:08a4  MOV byte ptr [BP + -0x45],0x0
  0085:08a8  JMP 0x0085:08ae
  0085:08aa  MOV byte ptr [BP + -0x45],0xff
  0085:08ae  MOV AL,byte ptr [BP + -0x45]
  0085:08b1  RCR AL,0x1
  0085:08b3  JC 0x0085:08b8
  0085:08b5  JMP 0x0085:09da
  0085:08b8  MOV AX,0x0
  0085:08bb  MOV word ptr [BP + -0x12],AX
  0085:08be  LES BX,[BP + -0x24]
  0085:08c1  MOV CX,word ptr ES:[BX + 0x18]
  0085:08c5  MOV DX,word ptr ES:[BX + 0x2]
  0085:08c9  SUB DX,CX
  0085:08cb  MOV word ptr [BP + -0x14],DX
  0085:08ce  MOV word ptr [BP + -0x16],AX
  0085:08d1  MOV DX,word ptr ES:[BX + 0x16]
  0085:08d5  MOV SI,word ptr ES:[BX]
  0085:08d8  SUB SI,DX
  0085:08da  MOV word ptr [BP + -0x18],SI
  0085:08dd  XCHG AX,CX
  0085:08de  MOV CX,0x2
  0085:08e1  PUSH DX
  0085:08e2  XOR DX,DX
  0085:08e4  DIV CX
  0085:08e6  MOV DX,word ptr ES:[BX + 0x27]
  0085:08ea  PUSH DX
  0085:08eb  MUL DX
  0085:08ed  LES BX,[BP + 0x8]
  0085:08f0  MOV DX,word ptr ES:[BX + 0x6]
  0085:08f4  SUB DX,AX
  0085:08f6  MOV word ptr [BP + -0x1e],DX
  0085:08f9  POP DI
  0085:08fa  POP AX
  0085:08fb  XOR DX,DX
  0085:08fd  DIV CX
  0085:08ff  MUL DI
  0085:0901  MOV CX,word ptr ES:[BX + 0x8]
  0085:0905  SUB CX,AX
  0085:0907  MOV word ptr [BP + -0x20],CX
  0085:090a  CMP word ptr [BP + -0x1e],0x0
  0085:090e  JGE 0x0085:0917
  0085:0910  MOV word ptr [BP + -0x1a],0x0
  0085:0915  JMP 0x0085:092e
  0085:0917  PUSH word ptr [BP + -0x1e]
  0085:091a  PUSH word ptr [BP + -0x12]
  0085:091d  CALLF 0x01e2:0259
  0085:0922  PUSH AX
  0085:0923  PUSH word ptr [BP + -0x14]
  0085:0926  CALLF 0x01e2:0240
  0085:092b  MOV word ptr [BP + -0x1a],AX
  0085:092e  CMP word ptr [BP + -0x20],0x0
  0085:0932  JGE 0x0085:093b
  0085:0934  MOV word ptr [BP + -0x1c],0x0
  0085:0939  JMP 0x0085:0952
  0085:093b  PUSH word ptr [BP + -0x20]
  0085:093e  PUSH word ptr [BP + -0x16]
  0085:0941  CALLF 0x01e2:0259
  0085:0946  PUSH AX
  0085:0947  PUSH word ptr [BP + -0x18]
  0085:094a  CALLF 0x01e2:0240
  0085:094f  MOV word ptr [BP + -0x1c],AX
  0085:0952  LES BX,[BP + 0xc]
  0085:0955  LES BX,ES:[BX + 0xa]
  0085:0959  MOV word ptr [BP + -0x8],BX
  0085:095c  MOV word ptr [BP + -0x6],ES
  0085:095f  MOV word ptr ES:[BX + 0x10],0x13
  0085:0965  PUSH ES
  0085:0966  LES SI,[BP + -0x4]
  0085:0969  MOV AL,byte ptr ES:[SI + 0x58]
  0085:096d  POP ES
  0085:096e  MOV byte ptr ES:[BX + 0x1a],AL
  0085:0972  PUSH BX
  0085:0973  PUSH ES
  0085:0974  LES BX,[BP + -0x4]
  0085:0977  MOV AL,byte ptr ES:[BX + 0x59]
  0085:097b  POP DI
  0085:097c  POP SI
  0085:097d  MOV DI,ES
  0085:097f  MOV byte ptr ES:[SI + 0x1b],AL
  0085:0983  MOV byte ptr ES:[SI + 0x1c],0x1
  0085:0988  MOV AX,word ptr [BP + -0x1a]
  0085:098b  MOV word ptr ES:[SI + 0x1d],AX
  0085:098f  MOV AX,word ptr [BP + -0x1c]
  0085:0992  MOV word ptr ES:[SI + 0x1f],AX
  0085:0996  LES BX,[BP + -0x4]
  0085:0999  PUSH word ptr ES:[BX + 0x52]
  0085:099d  PUSH DI
  0085:099e  PUSH SI
  0085:099f  CALLF 0x01fa:0012
  0085:09a4  MOV word ptr [BP + -0x28],AX
  0085:09a7  CMP AX,-0x1
  0085:09aa  JG 0x0085:09be
  0085:09ac  LES BX,[BP + -0x24]
  0085:09af  PUSH ES
  0085:09b0  PUSH BX
  0085:09b1  CALLF 0x01fa:0090
  0085:09b6  MOV word ptr [BP + -0x26],AX
  0085:09b9  MOV AX,0xfe69
  0085:09bc  JMP 0x0085:0a1b
  0085:09be  LES BX,[BP + -0x8]
  0085:09c1  CMP word ptr ES:[BX + 0x18],0x2
  0085:09c6  JZ 0x0085:09da
  0085:09c8  LES BX,[BP + -0x24]
  0085:09cb  PUSH ES
  0085:09cc  PUSH BX
  0085:09cd  CALLF 0x01fa:0090
  0085:09d2  MOV word ptr [BP + -0x26],AX
  0085:09d5  MOV AX,0xfded
  0085:09d8  JMP 0x0085:0a1b
  0085:09da  LES BX,[BP + 0xc]
  0085:09dd  PUSH ES
  0085:09de  PUSH BX
  0085:09df  LES BX,[BP + -0x4]
  0085:09e2  PUSH word ptr ES:[BX + 0x58]
  0085:09e6  PUSH word ptr ES:[BX + 0x59]
  0085:09ea  LES BX,[BP + 0x8]
  0085:09ed  PUSH word ptr ES:[BX + 0x6]
  0085:09f1  PUSH word ptr ES:[BX + 0x8]
  0085:09f5  CALL 0x0085:063a
  0085:09f8  MOV word ptr [BP + -0x28],AX
  0085:09fb  LES BX,[BP + -0x24]
  0085:09fe  PUSH ES
  0085:09ff  PUSH BX
  0085:0a00  CALLF 0x01fa:0090
  0085:0a05  CMP AX,-0x1
  0085:0a08  JG 0x0085:0a18
  0085:0a0a  LES BX,[BP + 0xc]
  0085:0a0d  PUSH ES
  0085:0a0e  PUSH BX
  0085:0a0f  MOV AX,0xfeca
  0085:0a12  PUSH AX
  0085:0a13  CALLF 0x0182:0002
  0085:0a18  MOV AX,word ptr [BP + -0x28]
  0085:0a1b  MOV SP,BP
  0085:0a1d  POP BP
  0085:0a1e  POP DS
  0085:0a1f  RETF 0x8

DESCR1_06_MAR_84_0a22:
  0085:0a22  PUSH DS
  0085:0a23  MOV DS,word ptr CS:[0x0]
  0085:0a28  PUSH BP
  0085:0a29  MOV BP,SP
  0085:0a2b  SUB SP,0x8
  0085:0a2e  LES BX,[BP + 0xc]
  0085:0a31  LES AX,ES:[BX + 0x2]
  0085:0a35  MOV word ptr [BP + -0x4],AX
  0085:0a38  MOV word ptr [BP + -0x2],ES
  0085:0a3b  LES BX,[BP + 0xc]
  0085:0a3e  LES BX,ES:[BX + 0xa]
  0085:0a42  MOV word ptr [BP + -0x8],BX
  0085:0a45  MOV word ptr [BP + -0x6],ES
  0085:0a48  MOV word ptr ES:[BX + 0x10],0x13
  0085:0a4e  PUSH BX
  0085:0a4f  PUSH ES
  0085:0a50  LES BX,[BP + -0x4]
  0085:0a53  MOV AL,byte ptr ES:[BX + 0x58]
  0085:0a57  POP DI
  0085:0a58  POP SI
  0085:0a59  MOV DI,ES
  0085:0a5b  MOV byte ptr ES:[SI + 0x1a],AL
  0085:0a5f  LES BX,[BP + -0x4]
  0085:0a62  MOV AL,byte ptr ES:[BX + 0x59]
  0085:0a66  MOV DI,ES
  0085:0a68  MOV byte ptr ES:[SI + 0x1b],AL
  0085:0a6c  MOV byte ptr ES:[SI + 0x1c],0x1
  0085:0a71  MOV AX,word ptr [BP + 0xa]
  0085:0a74  MOV word ptr ES:[SI + 0x1d],AX
  0085:0a78  MOV AX,word ptr [BP + 0x8]
  0085:0a7b  MOV word ptr ES:[SI + 0x1f],AX
  0085:0a7f  LES BX,[BP + -0x4]
  0085:0a82  PUSH word ptr ES:[BX + 0x52]
  0085:0a86  PUSH DI
  0085:0a87  PUSH SI
  0085:0a88  CALLF 0x01fa:0012
  0085:0a8d  CMP AX,-0x1
  0085:0a90  JG 0x0085:0a97
  0085:0a92  MOV AX,0xfe69
  0085:0a95  JMP 0x0085:0aa9
  0085:0a97  LES BX,[BP + -0x8]
  0085:0a9a  CMP word ptr ES:[BX + 0x18],-0x1
  0085:0a9f  JG 0x0085:0aa6
  0085:0aa1  MOV AX,0xfe68
  0085:0aa4  JMP 0x0085:0aa9
  0085:0aa6  MOV AX,0x2
  0085:0aa9  MOV SP,BP
  0085:0aab  POP BP
  0085:0aac  POP DS
  0085:0aad  RETF 0x8

DESCR1_06_MAR_84_0ab0:
  0085:0ab0  PUSH DS
  0085:0ab1  MOV DS,word ptr CS:[0x0]
  0085:0ab6  PUSH BP
  0085:0ab7  MOV BP,SP
  0085:0ab9  PUSH CX
  0085:0aba  PUSH CX
  0085:0abb  LES BX,[BP + 0xc]
  0085:0abe  LES AX,ES:[BX + 0x2]
  0085:0ac2  MOV word ptr [BP + -0x4],AX
  0085:0ac5  MOV word ptr [BP + -0x2],ES
  0085:0ac8  LES BX,[BP + 0xc]
  0085:0acb  PUSH ES
  0085:0acc  PUSH BX
  0085:0acd  LES BX,[BP + -0x4]
  0085:0ad0  PUSH word ptr ES:[BX + 0x58]
  0085:0ad4  PUSH word ptr ES:[BX + 0x59]
  0085:0ad8  PUSH word ptr [BP + 0xa]
  0085:0adb  PUSH word ptr [BP + 0x8]
  0085:0ade  CALL 0x0085:063a
  0085:0ae1  MOV SP,BP
  0085:0ae3  POP BP
  0085:0ae4  POP DS
  0085:0ae5  RETF 0x8
