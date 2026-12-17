
FUN_00e0_0002:
  00e0:0002  PUSH BP
  00e0:0003  MOV BP,SP
  00e0:0005  LES BX,[BP + 0x4]
  00e0:0008  MOV AX,word ptr ES:[BX + 0xa]
  00e0:000c  ADD AX,word ptr ES:[BX + 0x8]
  00e0:0010  MOV [0x6],AX
  00e0:0013  CMP word ptr ES:[BX + 0x6],AX
  00e0:0017  JNC 0x00e0:001e
  00e0:0019  MOV AX,0xfdf1
  00e0:001c  JMP 0x00e0:009d
  00e0:001e  MOV AX,[0x6]
  00e0:0021  LES BX,[BP + 0x4]
  00e0:0024  MUL word ptr ES:[BX + 0xe]
  00e0:0028  MOV [0x0],AX
  00e0:002b  MOV CX,0x2
  00e0:002e  PUSH DS
  00e0:002f  PUSH CX
  00e0:0030  MOV DX,0x0
  00e0:0033  PUSH DX
  00e0:0034  PUSH AX
  00e0:0035  MOV AX,0x0
  00e0:0038  PUSH AX
  00e0:0039  CALLF 0x01fa:0087
  00e0:003e  MOV [0x8],AX
  00e0:0041  CMP AX,-0x1
  00e0:0044  JG 0x00e0:004b
  00e0:0046  MOV AX,0xfdf0
  00e0:0049  JMP 0x00e0:009d
  00e0:004b  LES BX,[BP + 0x4]
  00e0:004e  MOV AX,word ptr ES:[BX + 0xa]
  00e0:0052  MUL word ptr ES:[BX + 0xe]
  00e0:0056  LES SI,ES:[BX]
  00e0:0059  MOV CX,AX
  00e0:005b  PUSH ES
  00e0:005c  LES DI,[0x2]
  00e0:0060  PUSH DS
  00e0:0061  MOV DS,word ptr [BP + -0x2]
  00e0:0064  CLD
  00e0:0065  MOVSB.REP ES:DI,SI
  00e0:0067  POP DS
  00e0:0068  POP CX
  00e0:0069  LES BX,[BP + 0x4]
  00e0:006c  LES BX,ES:[BX]
  00e0:006f  PUSH ES
  00e0:0070  PUSH BX
  00e0:0071  CALLF 0x01fa:0090
  00e0:0076  MOV [0x8],AX
  00e0:0079  CMP AX,-0x1
  00e0:007c  JG 0x00e0:0083
  00e0:007e  MOV AX,0xfdef
  00e0:0081  JMP 0x00e0:009d
  00e0:0083  LES AX,[0x2]
  00e0:0087  PUSH ES
  00e0:0088  LES BX,[BP + 0x4]
  00e0:008b  MOV word ptr ES:[BX],AX
  00e0:008e  POP DX
  00e0:008f  MOV word ptr ES:[BX + 0x2],DX
  00e0:0093  MOV AX,[0x6]
  00e0:0096  MOV word ptr ES:[BX + 0xa],AX
  00e0:009a  MOV AX,0x2
  00e0:009d  POP BP
  00e0:009e  RET 0x4

MBADYN_04_NOV_83_00a1:
  00e0:00a1  PUSH DS
  00e0:00a2  MOV DS,word ptr CS:[0x0]
  00e0:00a7  PUSH BP
  00e0:00a8  MOV BP,SP
  00e0:00aa  MOV AX,0x0
  00e0:00ad  MOV DX,AX
  00e0:00af  LES BX,[BP + 0x8]
  00e0:00b2  MOV word ptr ES:[BX],AX
  00e0:00b5  MOV word ptr ES:[BX + 0x2],DX
  00e0:00b9  MOV AL,0x0
  00e0:00bb  MOV [0xcb],AL
  00e0:00be  LES BX,[BP + 0x14]
  00e0:00c1  LES CX,ES:[BX]
  00e0:00c4  MOV word ptr [0xa],CX
  00e0:00c8  MOV word ptr [0xc],ES
  00e0:00cc  MOV AH,0x0
  00e0:00ce  MOV [0xe],AX
  00e0:00d1  LES BX,[BP + 0x14]
  00e0:00d4  MOV AX,word ptr ES:[BX + 0xc]
  00e0:00d8  CMP AX,word ptr [0xe]
  00e0:00dc  JBE 0x00e0:0106
  00e0:00de  LES SI,[0xa]
  00e0:00e2  MOV AL,byte ptr ES:[SI]
  00e0:00e5  CMP AL,byte ptr [BP + 0x12]
  00e0:00e8  JZ 0x00e0:0106
  00e0:00ea  INC word ptr [0xe]
  00e0:00ee  PUSH ES
  00e0:00ef  PUSH SI
  00e0:00f0  LES BX,[BP + 0x14]
  00e0:00f3  PUSH word ptr ES:[BX + 0xe]
  00e0:00f7  CALLF 0x01e2:0002
  00e0:00fc  MOV word ptr [0xa],BX
  00e0:0100  MOV word ptr [0xc],ES
  00e0:0104  JMP 0x00e0:00d1
  00e0:0106  MOV byte ptr [0xcb],0x0
  00e0:010b  LES BX,[BP + 0x14]
  00e0:010e  MOV AX,word ptr ES:[BX + 0xc]
  00e0:0112  CMP AX,word ptr [0xe]
  00e0:0116  JA 0x00e0:011b
  00e0:0118  JMP 0x00e0:019e
  00e0:011b  TEST byte ptr [BP + 0xc],0x1
  00e0:011f  JNZ 0x00e0:0124
  00e0:0121  JMP 0x00e0:020c
  00e0:0124  LES BX,[0xa]
  00e0:0128  MOV AL,byte ptr ES:[BX + 0x1]
  00e0:012c  TEST AL,0x2
  00e0:012e  JZ 0x00e0:017a
  00e0:0130  LES CX,ES:[BX + 0x3]
  00e0:0134  MOV DI,ES
  00e0:0136  OR DI,CX
  00e0:0138  JZ 0x00e0:017a
  00e0:013a  TEST AL,0x4
  00e0:013c  JNZ 0x00e0:014f
  00e0:013e  PUSH ES
  00e0:013f  PUSH CX
  00e0:0140  CALLF 0x01fa:0090
  00e0:0145  CMP AX,-0x1
  00e0:0148  JG 0x00e0:0169
  00e0:014a  MOV AX,0xfde5
  00e0:014d  JMP 0x00e0:0166
  00e0:014f  LES BX,[0xa]
  00e0:0153  LES BX,ES:[BX + 0x3]
  00e0:0157  PUSH ES
  00e0:0158  PUSH BX
  00e0:0159  CALLF 0x01f4:006c
  00e0:015e  CMP AX,-0x1
  00e0:0161  JG 0x00e0:0169
  00e0:0163  MOV AX,0xfdd5
  00e0:0166  JMP 0x00e0:0226
  00e0:0169  MOV AX,0x0
  00e0:016c  MOV DX,AX
  00e0:016e  LES BX,[0xa]
  00e0:0172  MOV word ptr ES:[BX + 0x3],AX
  00e0:0176  MOV word ptr ES:[BX + 0x5],DX
  00e0:017a  MOV AL,byte ptr [BP + 0xc]
  00e0:017d  LES BX,[0xa]
  00e0:0181  MOV byte ptr ES:[BX + 0x1],AL
  00e0:0185  MOV AL,0xff
  00e0:0187  MOV byte ptr ES:[BX + 0x2],AL
  00e0:018b  PUSH ES
  00e0:018c  LES CX,[BP + 0xe]
  00e0:018f  PUSH ES
  00e0:0190  MOV ES,word ptr [BP + -0x2]
  00e0:0193  MOV word ptr ES:[BX + 0x3],CX
  00e0:0197  POP DX
  00e0:0198  MOV word ptr ES:[BX + 0x5],DX
  00e0:019c  JMP 0x00e0:0208
  00e0:019e  LES BX,[BP + 0x14]
  00e0:01a1  MOV AX,word ptr ES:[BX + 0xc]
  00e0:01a5  CMP AX,word ptr ES:[BX + 0xa]
  00e0:01a9  JC 0x00e0:01d9
  00e0:01ab  PUSH ES
  00e0:01ac  PUSH BX
  00e0:01ad  CALL 0x00e0:0002
  00e0:01b0  MOV [0x10],AX
  00e0:01b3  CMP AX,-0x1
  00e0:01b6  JLE 0x00e0:0226
  00e0:01b8  LES BX,[BP + 0x14]
  00e0:01bb  LES BX,ES:[BX]
  00e0:01be  PUSH ES
  00e0:01bf  PUSH BX
  00e0:01c0  LES BX,[BP + 0x14]
  00e0:01c3  MOV AX,word ptr ES:[BX + 0xe]
  00e0:01c7  MUL word ptr ES:[BX + 0xc]
  00e0:01cb  PUSH AX
  00e0:01cc  CALLF 0x01e2:0002
  00e0:01d1  MOV word ptr [0xa],BX
  00e0:01d5  MOV word ptr [0xc],ES
  00e0:01d9  MOV AL,byte ptr [BP + 0x12]
  00e0:01dc  LES BX,[0xa]
  00e0:01e0  MOV byte ptr ES:[BX],AL
  00e0:01e3  MOV AL,byte ptr [BP + 0xc]
  00e0:01e6  MOV byte ptr ES:[BX + 0x1],AL
  00e0:01ea  MOV AL,0xff
  00e0:01ec  MOV byte ptr ES:[BX + 0x2],AL
  00e0:01f0  PUSH ES
  00e0:01f1  LES CX,[BP + 0xe]
  00e0:01f4  PUSH ES
  00e0:01f5  MOV ES,word ptr [BP + -0x2]
  00e0:01f8  MOV word ptr ES:[BX + 0x3],CX
  00e0:01fc  POP DX
  00e0:01fd  MOV word ptr ES:[BX + 0x5],DX
  00e0:0201  LES BX,[BP + 0x14]
  00e0:0204  INC word ptr ES:[BX + 0xc]
  00e0:0208  MOV [0xcb],AL
  00e0:020b  POP CX
  00e0:020c  CMP byte ptr [0xcb],0xff
  00e0:0211  JNZ 0x00e0:0223
  00e0:0213  LES AX,[0xa]
  00e0:0217  PUSH ES
  00e0:0218  LES BX,[BP + 0x8]
  00e0:021b  MOV word ptr ES:[BX],AX
  00e0:021e  POP DX
  00e0:021f  MOV word ptr ES:[BX + 0x2],DX
  00e0:0223  MOV AX,0x2
  00e0:0226  POP BP
  00e0:0227  POP DS
  00e0:0228  RETF 0x10

FUN_00e0_022b:
  00e0:022b  PUSH BP
  00e0:022c  MOV BP,SP
  00e0:022e  MOV AX,0x0
  00e0:0231  MOV DX,AX
  00e0:0233  LES BX,[BP + 0x4]
  00e0:0236  MOV word ptr ES:[BX],AX
  00e0:0239  MOV word ptr ES:[BX + 0x2],DX
  00e0:023d  LES BX,[BP + 0xa]
  00e0:0240  MOV AX,word ptr ES:[BX + 0xc]
  00e0:0244  CMP AX,word ptr ES:[BX + 0xa]
  00e0:0248  JBE 0x00e0:024f
  00e0:024a  MOV AX,0xfde9
  00e0:024d  JMP 0x00e0:029a
  00e0:024f  LES BX,[BP + 0xa]
  00e0:0252  LES AX,ES:[BX]
  00e0:0255  MOV [0x12],AX
  00e0:0258  MOV word ptr [0x14],ES
  00e0:025c  MOV word ptr [0x16],0x0
  00e0:0262  LES BX,[BP + 0xa]
  00e0:0265  MOV AX,[0x16]
  00e0:0268  CMP word ptr ES:[BX + 0xc],AX
  00e0:026c  JBE 0x00e0:0297
  00e0:026e  MOV CX,0x7
  00e0:0271  MUL CX
  00e0:0273  LES BX,[0x12]
  00e0:0277  MOV SI,AX
  00e0:0279  MOV DL,byte ptr ES:[BX + SI]
  00e0:027c  CMP DL,byte ptr [BP + 0x8]
  00e0:027f  JNZ 0x00e0:0291
  00e0:0281  LEA AX,[BX + SI]
  00e0:0283  PUSH ES
  00e0:0284  LES BX,[BP + 0x4]
  00e0:0287  MOV word ptr ES:[BX],AX
  00e0:028a  POP DX
  00e0:028b  MOV word ptr ES:[BX + 0x2],DX
  00e0:028f  JMP 0x00e0:0297
  00e0:0291  INC word ptr [0x16]
  00e0:0295  JMP 0x00e0:0262
  00e0:0297  MOV AX,0x2
  00e0:029a  POP BP
  00e0:029b  RET 0xa

MBADYN_04_NOV_83_029e:
  00e0:029e  PUSH DS
  00e0:029f  MOV DS,word ptr CS:[0x0]
  00e0:02a4  PUSH BP
  00e0:02a5  MOV BP,SP
  00e0:02a7  MOV AX,0x0
  00e0:02aa  MOV DX,AX
  00e0:02ac  LES BX,[BP + 0xc]
  00e0:02af  MOV word ptr ES:[BX],AX
  00e0:02b2  MOV word ptr ES:[BX + 0x2],DX
  00e0:02b6  LES BX,[BP + 0x8]
  00e0:02b9  MOV byte ptr ES:[BX],0x0
  00e0:02bd  LES BX,[BP + 0x12]
  00e0:02c0  PUSH ES
  00e0:02c1  PUSH BX
  00e0:02c2  PUSH word ptr [BP + 0x10]
  00e0:02c5  MOV AX,0x1a
  00e0:02c8  PUSH DS
  00e0:02c9  PUSH AX
  00e0:02ca  CALL 0x00e0:022b
  00e0:02cd  MOV [0x1e],AX
  00e0:02d0  CMP AX,-0x1
  00e0:02d3  JLE 0x00e0:0302
  00e0:02d5  LES AX,[0x1a]
  00e0:02d9  MOV DI,ES
  00e0:02db  OR DI,AX
  00e0:02dd  JZ 0x00e0:02ff
  00e0:02df  MOV BX,AX
  00e0:02e1  LES CX,ES:[BX + 0x3]
  00e0:02e5  PUSH ES
  00e0:02e6  LES BX,[BP + 0xc]
  00e0:02e9  MOV word ptr ES:[BX],CX
  00e0:02ec  POP DX
  00e0:02ed  MOV word ptr ES:[BX + 0x2],DX
  00e0:02f1  LES BX,[0x1a]
  00e0:02f5  MOV AL,byte ptr ES:[BX + 0x1]
  00e0:02f9  LES BX,[BP + 0x8]
  00e0:02fc  MOV byte ptr ES:[BX],AL
  00e0:02ff  MOV AX,0x2
  00e0:0302  POP BP
  00e0:0303  POP DS
  00e0:0304  RETF 0xe

MBADYN_04_NOV_83_0307:
  00e0:0307  PUSH DS
  00e0:0308  MOV DS,word ptr CS:[0x0]
  00e0:030d  PUSH BP
  00e0:030e  MOV BP,SP
  00e0:0310  MOV AX,word ptr [BP + 0x14]
  00e0:0313  OR AX,word ptr [BP + 0x12]
  00e0:0316  JNZ 0x00e0:031d
  00e0:0318  MOV AX,0x105
  00e0:031b  JMP 0x00e0:033b
  00e0:031d  LES BX,[BP + 0x12]
  00e0:0320  LES BX,ES:[BX + 0x20]
  00e0:0324  PUSH ES
  00e0:0325  PUSH BX
  00e0:0326  PUSH word ptr [BP + 0x10]
  00e0:0329  LES BX,[BP + 0xc]
  00e0:032c  PUSH ES
  00e0:032d  PUSH BX
  00e0:032e  LES BX,[BP + 0x8]
  00e0:0331  PUSH ES
  00e0:0332  PUSH BX
  00e0:0333  CALLF 0x00e0:029e
  00e0:0338  MOV [0x20],AX
  00e0:033b  POP BP
  00e0:033c  POP DS
  00e0:033d  RETF 0xe

MBADYN_04_NOV_83_0340:
  00e0:0340  PUSH DS
  00e0:0341  MOV DS,word ptr CS:[0x0]
  00e0:0346  PUSH BP
  00e0:0347  MOV BP,SP
  00e0:0349  MOV AX,word ptr [BP + 0x14]
  00e0:034c  OR AX,word ptr [BP + 0x12]
  00e0:034f  JNZ 0x00e0:0356
  00e0:0351  MOV AX,0x105
  00e0:0354  JMP 0x00e0:0374
  00e0:0356  LES BX,[BP + 0x12]
  00e0:0359  LES BX,ES:[BX + 0x24]
  00e0:035d  PUSH ES
  00e0:035e  PUSH BX
  00e0:035f  PUSH word ptr [BP + 0x10]
  00e0:0362  LES BX,[BP + 0xc]
  00e0:0365  PUSH ES
  00e0:0366  PUSH BX
  00e0:0367  LES BX,[BP + 0x8]
  00e0:036a  PUSH ES
  00e0:036b  PUSH BX
  00e0:036c  CALLF 0x00e0:029e
  00e0:0371  MOV [0x22],AX
  00e0:0374  POP BP
  00e0:0375  POP DS
  00e0:0376  RETF 0xe

MBADYN_04_NOV_83_0379:
  00e0:0379  PUSH DS
  00e0:037a  MOV DS,word ptr CS:[0x0]
  00e0:037f  PUSH BP
  00e0:0380  MOV BP,SP
  00e0:0382  MOV AX,word ptr [BP + 0xe]
  00e0:0385  OR AX,word ptr [BP + 0xc]
  00e0:0388  JNZ 0x00e0:038f
  00e0:038a  MOV AX,0x105
  00e0:038d  JMP 0x00e0:03c1
  00e0:038f  LES BX,[BP + 0xc]
  00e0:0392  LES BX,ES:[BX + 0x20]
  00e0:0396  PUSH ES
  00e0:0397  PUSH BX
  00e0:0398  PUSH word ptr [BP + 0xa]
  00e0:039b  MOV AX,0x24
  00e0:039e  PUSH DS
  00e0:039f  PUSH AX
  00e0:03a0  CALL 0x00e0:022b
  00e0:03a3  MOV [0x28],AX
  00e0:03a6  CMP AX,-0x1
  00e0:03a9  JLE 0x00e0:03c1
  00e0:03ab  LES AX,[0x24]
  00e0:03af  MOV DI,ES
  00e0:03b1  OR DI,AX
  00e0:03b3  JZ 0x00e0:03be
  00e0:03b5  MOV BX,AX
  00e0:03b7  MOV AL,byte ptr [BP + 0x8]
  00e0:03ba  MOV byte ptr ES:[BX + 0x1],AL
  00e0:03be  MOV AX,0x2
  00e0:03c1  POP BP
  00e0:03c2  POP DS
  00e0:03c3  RETF 0x8

MBADYN_04_NOV_83_03c6:
  00e0:03c6  PUSH DS
  00e0:03c7  MOV DS,word ptr CS:[0x0]
  00e0:03cc  PUSH BP
  00e0:03cd  MOV BP,SP
  00e0:03cf  MOV AX,word ptr [BP + 0xe]
  00e0:03d2  OR AX,word ptr [BP + 0xc]
  00e0:03d5  JNZ 0x00e0:03dc
  00e0:03d7  MOV AX,0x105
  00e0:03da  JMP 0x00e0:040e
  00e0:03dc  LES BX,[BP + 0xc]
  00e0:03df  LES BX,ES:[BX + 0x24]
  00e0:03e3  PUSH ES
  00e0:03e4  PUSH BX
  00e0:03e5  PUSH word ptr [BP + 0xa]
  00e0:03e8  MOV AX,0x2a
  00e0:03eb  PUSH DS
  00e0:03ec  PUSH AX
  00e0:03ed  CALL 0x00e0:022b
  00e0:03f0  MOV [0x2e],AX
  00e0:03f3  CMP AX,-0x1
  00e0:03f6  JLE 0x00e0:040e
  00e0:03f8  LES AX,[0x2a]
  00e0:03fc  MOV DI,ES
  00e0:03fe  OR DI,AX
  00e0:0400  JZ 0x00e0:040b
  00e0:0402  MOV BX,AX
  00e0:0404  MOV AL,byte ptr [BP + 0x8]
  00e0:0407  MOV byte ptr ES:[BX + 0x1],AL
  00e0:040b  MOV AX,0x2
  00e0:040e  POP BP
  00e0:040f  POP DS
  00e0:0410  RETF 0x8

MBADYN_04_NOV_83_0413:
  00e0:0413  PUSH DS
  00e0:0414  MOV DS,word ptr CS:[0x0]
  00e0:0419  PUSH BP
  00e0:041a  MOV BP,SP
  00e0:041c  LES BX,[BP + 0x8]
  00e0:041f  LES AX,ES:[BX + 0x20]
  00e0:0423  MOV [0x34],AX
  00e0:0426  MOV word ptr [0x36],ES
  00e0:042a  MOV DI,ES
  00e0:042c  OR DI,AX
  00e0:042e  JZ 0x00e0:0484
  00e0:0430  LES BX,[0x34]
  00e0:0434  CMP word ptr ES:[BX + 0xc],0x0
  00e0:0439  JZ 0x00e0:0484
  00e0:043b  LES BX,[0x34]
  00e0:043f  LES AX,ES:[BX]
  00e0:0442  MOV [0x30],AX
  00e0:0445  MOV word ptr [0x32],ES
  00e0:0449  MOV word ptr [0x38],0x0
  00e0:044f  LES BX,[0x34]
  00e0:0453  MOV AX,word ptr ES:[BX + 0xc]
  00e0:0457  DEC AX
  00e0:0458  CMP AX,word ptr [0x38]
  00e0:045c  JC 0x00e0:0484
  00e0:045e  LES SI,[0x30]
  00e0:0462  MOV byte ptr ES:[SI + 0x2],0x0
  00e0:0467  PUSH ES
  00e0:0468  PUSH SI
  00e0:0469  LES BX,[0x34]
  00e0:046d  PUSH word ptr ES:[BX + 0xe]
  00e0:0471  CALLF 0x01e2:0002
  00e0:0476  MOV word ptr [0x30],BX
  00e0:047a  MOV word ptr [0x32],ES
  00e0:047e  INC word ptr [0x38]
  00e0:0482  JNZ 0x00e0:044f
  00e0:0484  MOV AX,0x2
  00e0:0487  POP BP
  00e0:0488  POP DS
  00e0:0489  RETF 0x4

FUN_00e0_048c:
  00e0:048c  PUSH BP
  00e0:048d  MOV BP,SP
  00e0:048f  LES BX,[BP + 0xc]
  00e0:0492  LES AX,ES:[BX + 0x18]
  00e0:0496  MOV [0x44],AX
  00e0:0499  MOV word ptr [0x46],ES
  00e0:049d  LES BX,[BP + 0xc]
  00e0:04a0  LES AX,ES:[BX + 0x10]
  00e0:04a4  MOV [0x3c],AX
  00e0:04a7  MOV word ptr [0x3e],ES
  00e0:04ab  MOV byte ptr [0xcc],0x0
  00e0:04b0  MOV AL,[0xcc]
  00e0:04b3  CMP byte ptr [BP + 0xa],AL
  00e0:04b6  JBE 0x00e0:052e
  00e0:04b8  MOV AH,0x0
  00e0:04ba  SHL AX,0x1
  00e0:04bc  SHL AX,0x1
  00e0:04be  LES BX,[BP + 0x6]
  00e0:04c1  MOV SI,AX
  00e0:04c3  LEA BX,[BX + SI]
  00e0:04c5  MOV word ptr [0x48],BX
  00e0:04c9  MOV word ptr [0x4a],ES
  00e0:04cd  MOV AX,word ptr ES:[BX]
  00e0:04d0  LES SI,[BP + 0xc]
  00e0:04d3  CMP word ptr ES:[SI + 0xe],AX
  00e0:04d7  JBE 0x00e0:0528
  00e0:04d9  MOV CX,0x12
  00e0:04dc  MUL CX
  00e0:04de  LES BX,[0x3c]
  00e0:04e2  MOV SI,AX
  00e0:04e4  LEA BX,[BX + SI]
  00e0:04e6  MOV word ptr [0x40],BX
  00e0:04ea  MOV word ptr [0x42],ES
  00e0:04ee  MOV AX,word ptr ES:[BX + 0x2]
  00e0:04f2  LES SI,[0x48]
  00e0:04f6  CMP AX,word ptr ES:[SI + 0x2]
  00e0:04fa  JC 0x00e0:0528
  00e0:04fc  CMP word ptr [BP + 0x4],-0x1
  00e0:0500  JNZ 0x00e0:0513
  00e0:0502  LES BX,[0x40]
  00e0:0506  CMP word ptr ES:[BX + 0xc],0x0
  00e0:050b  JZ 0x00e0:0513
  00e0:050d  DEC word ptr ES:[BX + 0xc]
  00e0:0511  JMP 0x00e0:0528
  00e0:0513  CMP word ptr [BP + 0x4],0x1
  00e0:0517  JNZ 0x00e0:0528
  00e0:0519  LES BX,[0x40]
  00e0:051d  CMP word ptr ES:[BX + 0xc],-0x1
  00e0:0522  JNC 0x00e0:0528
  00e0:0524  INC word ptr ES:[BX + 0xc]
  00e0:0528  INC byte ptr [0xcc]
  00e0:052c  JMP 0x00e0:04b0
  00e0:052e  POP BP
  00e0:052f  RET 0xc

MBADYN_04_NOV_83_0532:
  00e0:0532  PUSH DS
  00e0:0533  MOV DS,word ptr CS:[0x0]
  00e0:0538  PUSH BP
  00e0:0539  MOV BP,SP
  00e0:053b  LES BX,[BP + 0xe]
  00e0:053e  LES AX,ES:[BX + 0x2c]
  00e0:0542  MOV [0x4c],AX
  00e0:0545  MOV word ptr [0x4e],ES
  00e0:0549  LES BX,[BP + 0xe]
  00e0:054c  PUSH ES
  00e0:054d  PUSH BX
  00e0:054e  PUSH word ptr [BP + 0xc]
  00e0:0551  LES BX,[BP + 0x8]
  00e0:0554  PUSH ES
  00e0:0555  PUSH BX
  00e0:0556  MOV AX,0xffff
  00e0:0559  PUSH AX
  00e0:055a  CALL 0x00e0:048c
  00e0:055d  POP BP
  00e0:055e  POP DS
  00e0:055f  RETF 0xa

MBADYN_04_NOV_83_0562:
  00e0:0562  PUSH DS
  00e0:0563  MOV DS,word ptr CS:[0x0]
  00e0:0568  PUSH BP
  00e0:0569  MOV BP,SP
  00e0:056b  LES BX,[BP + 0xe]
  00e0:056e  LES AX,ES:[BX + 0x2c]
  00e0:0572  MOV [0x50],AX
  00e0:0575  MOV word ptr [0x52],ES
  00e0:0579  LES BX,[BP + 0xe]
  00e0:057c  PUSH ES
  00e0:057d  PUSH BX
  00e0:057e  PUSH word ptr [BP + 0xc]
  00e0:0581  LES BX,[BP + 0x8]
  00e0:0584  PUSH ES
  00e0:0585  PUSH BX
  00e0:0586  MOV AX,0x1
  00e0:0589  PUSH AX
  00e0:058a  CALL 0x00e0:048c
  00e0:058d  POP BP
  00e0:058e  POP DS
  00e0:058f  RETF 0xa

MBADYN_04_NOV_83_0592:
  00e0:0592  PUSH DS
  00e0:0593  MOV DS,word ptr CS:[0x0]
  00e0:0598  PUSH BP
  00e0:0599  MOV BP,SP
  00e0:059b  LES BX,[BP + 0x8]
  00e0:059e  LES BX,ES:[BX + 0x2c]
  00e0:05a2  MOV word ptr [0x5e],BX
  00e0:05a6  MOV word ptr [0x60],ES
  00e0:05aa  CMP byte ptr ES:[BX + 0x5],0xff
  00e0:05af  JNZ 0x00e0:05b4
  00e0:05b1  JMP 0x00e0:0642
  00e0:05b4  LES BX,[BP + 0x8]
  00e0:05b7  LES AX,ES:[BX + 0x18]
  00e0:05bb  MOV [0x58],AX
  00e0:05be  MOV word ptr [0x5a],ES
  00e0:05c2  LES BX,[BP + 0x8]
  00e0:05c5  LES AX,ES:[BX + 0x10]
  00e0:05c9  MOV [0x54],AX
  00e0:05cc  MOV word ptr [0x56],ES
  00e0:05d0  MOV word ptr [0x5c],0x0
  00e0:05d6  LES BX,[BP + 0x8]
  00e0:05d9  MOV AX,[0x5c]
  00e0:05dc  CMP word ptr ES:[BX + 0xe],AX
  00e0:05e0  JBE 0x00e0:0642
  00e0:05e2  MOV CX,0x12
  00e0:05e5  MUL CX
  00e0:05e7  LES BX,[0x54]
  00e0:05eb  MOV SI,AX
  00e0:05ed  LES DX,ES:[BX + SI + 0x8]
  00e0:05f1  MOV DI,ES
  00e0:05f3  OR DI,DX
  00e0:05f5  JZ 0x00e0:063c
  00e0:05f7  LES BX,[0x54]
  00e0:05fb  CMP word ptr ES:[BX + SI + 0xc],0x0
  00e0:0600  JNZ 0x00e0:063c
  00e0:0602  MOV DI,word ptr ES:[BX + SI + 0x10]
  00e0:0606  OR DI,word ptr ES:[BX + SI + 0xe]
  00e0:060a  JZ 0x00e0:063c
  00e0:060c  LES BX,ES:[BX + SI + 0x8]
  00e0:0610  PUSH ES
  00e0:0611  PUSH BX
  00e0:0612  CALLF 0x01fa:0090
  00e0:0617  CMP AX,-0x1
  00e0:061a  JG 0x00e0:0621
  00e0:061c  MOV AX,0xfdd7
  00e0:061f  JMP 0x00e0:0645
  00e0:0621  MOV AX,[0x5c]
  00e0:0624  MOV CX,0x12
  00e0:0627  MUL CX
  00e0:0629  MOV SI,AX
  00e0:062b  MOV AX,0x0
  00e0:062e  MOV DX,AX
  00e0:0630  LES BX,[0x54]
  00e0:0634  MOV word ptr ES:[BX + SI + 0x8],AX
  00e0:0638  MOV word ptr ES:[BX + SI + 0xa],DX
  00e0:063c  INC word ptr [0x5c]
  00e0:0640  JMP 0x00e0:05d6
  00e0:0642  MOV AX,0x2
  00e0:0645  POP BP
  00e0:0646  POP DS
  00e0:0647  RETF 0x4

MBADYN_04_NOV_83_064a:
  00e0:064a  PUSH DS
  00e0:064b  MOV DS,word ptr CS:[0x0]
  00e0:0650  PUSH BP
  00e0:0651  MOV BP,SP
  00e0:0653  LES BX,[BP + 0xa]
  00e0:0656  LES AX,ES:[BX + 0x18]
  00e0:065a  MOV [0x6c],AX
  00e0:065d  MOV word ptr [0x6e],ES
  00e0:0661  LES BX,[BP + 0xa]
  00e0:0664  LES BX,ES:[BX + 0x10]
  00e0:0668  MOV word ptr [0x64],BX
  00e0:066c  MOV word ptr [0x66],ES
  00e0:0670  MOV AX,word ptr [BP + 0x8]
  00e0:0673  MOV CX,0x12
  00e0:0676  MUL CX
  00e0:0678  MOV SI,AX
  00e0:067a  LEA BX,[BX + SI]
  00e0:067c  MOV word ptr [0x68],BX
  00e0:0680  MOV word ptr [0x6a],ES
  00e0:0684  MOV AX,word ptr ES:[BX + 0xa]
  00e0:0688  OR AX,word ptr ES:[BX + 0x8]
  00e0:068c  JZ 0x00e0:0691
  00e0:068e  JMP 0x00e0:071e
  00e0:0691  MOV AX,word ptr ES:[BX + 0x2]
  00e0:0695  MOV [0x78],AX
  00e0:0698  MOV CX,0x74
  00e0:069b  PUSH DS
  00e0:069c  PUSH CX
  00e0:069d  MOV DX,0x0
  00e0:06a0  PUSH DX
  00e0:06a1  PUSH AX
  00e0:06a2  MOV AX,0x0
  00e0:06a5  PUSH AX
  00e0:06a6  CALLF 0x01fa:0087
  00e0:06ab  CMP AX,-0x1
  00e0:06ae  JG 0x00e0:06b5
  00e0:06b0  MOV AX,0xfdd8
  00e0:06b3  JMP 0x00e0:0721
  00e0:06b5  LES AX,[0x74]
  00e0:06b9  PUSH ES
  00e0:06ba  LES BX,[0x68]
  00e0:06be  MOV word ptr ES:[BX + 0x8],AX
  00e0:06c2  POP DX
  00e0:06c3  MOV word ptr ES:[BX + 0xa],DX
  00e0:06c7  MOV CX,word ptr ES:[BX + 0xe]
  00e0:06cb  MOV DI,word ptr ES:[BX + 0x10]
  00e0:06cf  MOV word ptr [0x70],CX
  00e0:06d3  MOV word ptr [0x72],DI
  00e0:06d7  LES BX,[0x6c]
  00e0:06db  LES BX,ES:[BX + 0x10]
  00e0:06df  PUSH ES
  00e0:06e0  PUSH BX
  00e0:06e1  LES BX,[0x6c]
  00e0:06e5  PUSH word ptr ES:[BX + 0x16]
  00e0:06e9  PUSH word ptr ES:[BX + 0x14]
  00e0:06ed  MOV CX,0x70
  00e0:06f0  PUSH DS
  00e0:06f1  PUSH CX
  00e0:06f2  PUSH DX
  00e0:06f3  PUSH AX
  00e0:06f4  MOV AX,0x78
  00e0:06f7  PUSH DS
  00e0:06f8  PUSH AX
  00e0:06f9  MOV AX,0xcd
  00e0:06fc  PUSH DS
  00e0:06fd  PUSH AX
  00e0:06fe  CALLF 0x01f3:003f
  00e0:0703  MOV [0x7a],AX
  00e0:0706  CMP AX,-0x1
  00e0:0709  JLE 0x00e0:0719
  00e0:070b  LES BX,[0x68]
  00e0:070f  MOV AX,word ptr ES:[BX + 0x2]
  00e0:0713  CMP AX,word ptr [0x78]
  00e0:0717  JZ 0x00e0:071e
  00e0:0719  MOV AX,0xfdf9
  00e0:071c  JMP 0x00e0:0721
  00e0:071e  MOV AX,0x2
  00e0:0721  POP BP
  00e0:0722  POP DS
  00e0:0723  RETF 0x6

FUN_00e0_0726:
  00e0:0726  PUSH BP
  00e0:0727  MOV BP,SP
  00e0:0729  LES BX,[BP + 0x4]
  00e0:072c  MOV AX,word ptr ES:[BX]
  00e0:072f  INC AX
  00e0:0730  MOV [0x80],AX
  00e0:0733  MOV CX,0x12
  00e0:0736  MUL CX
  00e0:0738  MOV [0x82],AX
  00e0:073b  MOV CX,0x7c
  00e0:073e  PUSH DS
  00e0:073f  PUSH CX
  00e0:0740  MOV DX,0x0
  00e0:0743  PUSH DX
  00e0:0744  PUSH AX
  00e0:0745  MOV AX,0x0
  00e0:0748  PUSH AX
  00e0:0749  CALLF 0x01fa:0087
  00e0:074e  CMP AX,-0x1
  00e0:0751  JLE 0x00e0:07b8
  00e0:0753  LES BX,[BP + 0x4]
  00e0:0756  MOV AX,word ptr ES:[BX]
  00e0:0759  MOV CX,0x12
  00e0:075c  MUL CX
  00e0:075e  LES BX,[0x7c]
  00e0:0762  MOV SI,AX
  00e0:0764  LEA DI,[BX + SI]
  00e0:0766  MOV AL,0x0
  00e0:0768  CLD
  00e0:0769  STOSB.REP ES:DI
  00e0:076b  LES BX,[BP + 0x8]
  00e0:076e  LES AX,ES:[BX]
  00e0:0771  MOV DI,ES
  00e0:0773  OR DI,AX
  00e0:0775  JZ 0x00e0:07bd
  00e0:0777  LES BX,[BP + 0x4]
  00e0:077a  MOV AX,word ptr ES:[BX]
  00e0:077d  MOV CX,0x12
  00e0:0780  MUL CX
  00e0:0782  LES SI,[BP + 0x8]
  00e0:0785  LES SI,ES:[SI]
  00e0:0788  MOV CX,AX
  00e0:078a  PUSH ES
  00e0:078b  LES DI,[0x7c]
  00e0:078f  PUSH DS
  00e0:0790  MOV DS,word ptr [BP + -0x2]
  00e0:0793  CLD
  00e0:0794  MOVSB.REP ES:DI,SI
  00e0:0796  POP DS
  00e0:0797  POP CX
  00e0:0798  LES BX,[BP + 0x8]
  00e0:079b  LES BX,ES:[BX]
  00e0:079e  PUSH ES
  00e0:079f  PUSH BX
  00e0:07a0  CALLF 0x01fa:0090
  00e0:07a5  CMP AX,-0x1
  00e0:07a8  JG 0x00e0:07bd
  00e0:07aa  LES BX,[0x7c]
  00e0:07ae  PUSH ES
  00e0:07af  PUSH BX
  00e0:07b0  CALLF 0x01fa:0090
  00e0:07b5  MOV [0x84],AX
  00e0:07b8  MOV AX,0xfdd2
  00e0:07bb  JMP 0x00e0:07d9
  00e0:07bd  MOV AX,[0x80]
  00e0:07c0  LES BX,[BP + 0x4]
  00e0:07c3  MOV word ptr ES:[BX],AX
  00e0:07c6  LES AX,[0x7c]
  00e0:07ca  PUSH ES
  00e0:07cb  LES BX,[BP + 0x8]
  00e0:07ce  MOV word ptr ES:[BX],AX
  00e0:07d1  POP DX
  00e0:07d2  MOV word ptr ES:[BX + 0x2],DX
  00e0:07d6  MOV AX,0x2
  00e0:07d9  POP BP
  00e0:07da  RET 0x8

MBADYN_04_NOV_83_07dd:
  00e0:07dd  PUSH DS
  00e0:07de  MOV DS,word ptr CS:[0x0]
  00e0:07e3  PUSH BP
  00e0:07e4  MOV BP,SP
  00e0:07e6  LES BX,[BP + 0x12]
  00e0:07e9  MOV AX,word ptr ES:[BX + 0x4]
  00e0:07ed  MOV [0x86],AX
  00e0:07f0  LEA AX,[BX + 0x6]
  00e0:07f3  PUSH ES
  00e0:07f4  PUSH AX
  00e0:07f5  LES BX,[BP + 0x12]
  00e0:07f8  LEA AX,[BX + 0x4]
  00e0:07fb  PUSH ES
  00e0:07fc  PUSH AX
  00e0:07fd  CALL 0x00e0:0726
  00e0:0800  MOV [0x9e],AX
  00e0:0803  CMP AX,-0x1
  00e0:0806  JLE 0x00e0:0868
  00e0:0808  LES BX,[BP + 0xe]
  00e0:080b  PUSH ES
  00e0:080c  PUSH BX
  00e0:080d  MOV AX,0xce
  00e0:0810  PUSH DS
  00e0:0811  PUSH AX
  00e0:0812  MOV AX,0x8a
  00e0:0815  PUSH DS
  00e0:0816  PUSH AX
  00e0:0817  CALLF 0x00de:0783
  00e0:081c  MOV AX,[0x8c]
  00e0:081f  OR AX,word ptr [0x8a]
  00e0:0823  JNZ 0x00e0:082f
  00e0:0825  MOV AX,0xd0
  00e0:0828  MOV [0x8a],AX
  00e0:082b  MOV word ptr [0x8c],DS
  00e0:082f  MOV AL,byte ptr [BP + 0xc]
  00e0:0832  MOV AH,0x0
  00e0:0834  SHL AX,0x1
  00e0:0836  SHL AX,0x1
  00e0:0838  MOV [0x90],AX
  00e0:083b  LES BX,[0x8a]
  00e0:083f  MOV CL,byte ptr ES:[BX]
  00e0:0842  MOV CH,0x0
  00e0:0844  ADD CX,0x19
  00e0:0847  INC CX
  00e0:0848  ADD AX,CX
  00e0:084a  MOV [0x8e],AX
  00e0:084d  MOV CX,0x92
  00e0:0850  PUSH DS
  00e0:0851  PUSH CX
  00e0:0852  MOV DX,0x0
  00e0:0855  PUSH DX
  00e0:0856  PUSH AX
  00e0:0857  MOV AX,0x0
  00e0:085a  PUSH AX
  00e0:085b  CALLF 0x01fa:0087
  00e0:0860  CMP AX,-0x1
  00e0:0863  JG 0x00e0:086b
  00e0:0865  MOV AX,0xfdd1
  00e0:0868  JMP 0x00e0:09b2
  00e0:086b  MOV AL,0x0
  00e0:086d  LES DI,[0x92]
  00e0:0871  MOV CX,word ptr [0x8e]
  00e0:0875  CLD
  00e0:0876  STOSB.REP ES:DI
  00e0:0878  MOV AX,[0x8e]
  00e0:087b  LES BX,[0x92]
  00e0:087f  MOV word ptr ES:[BX],AX
  00e0:0882  MOV AL,[0xce]
  00e0:0885  MOV AH,0x0
  00e0:0887  MOV word ptr ES:[BX + 0x2],AX
  00e0:088b  MOV AL,byte ptr [BP + 0xc]
  00e0:088e  MOV byte ptr ES:[BX + 0x5],AL
  00e0:0892  LEA AX,[BX + 0xc]
  00e0:0895  MOV [0x96],AX
  00e0:0898  MOV word ptr [0x98],ES
  00e0:089c  MOV BX,AX
  00e0:089e  MOV AX,0xffff
  00e0:08a1  MOV word ptr ES:[BX],AX
  00e0:08a4  MOV word ptr ES:[BX + 0x2],AX
  00e0:08a8  LES BX,[0x92]
  00e0:08ac  LEA CX,[BX + 0x10]
  00e0:08af  MOV word ptr [0x96],CX
  00e0:08b3  MOV word ptr [0x98],ES
  00e0:08b7  MOV BX,CX
  00e0:08b9  MOV word ptr ES:[BX],AX
  00e0:08bc  MOV word ptr ES:[BX + 0x2],AX
  00e0:08c0  LES BX,[0x92]
  00e0:08c4  LEA CX,[BX + 0x14]
  00e0:08c7  MOV word ptr [0x96],CX
  00e0:08cb  MOV word ptr [0x98],ES
  00e0:08cf  MOV BX,CX
  00e0:08d1  MOV word ptr ES:[BX],AX
  00e0:08d4  MOV word ptr ES:[BX + 0x2],AX
  00e0:08d8  LES BX,[0x92]
  00e0:08dc  PUSH ES
  00e0:08dd  PUSH BX
  00e0:08de  MOV AX,0x18
  00e0:08e1  PUSH AX
  00e0:08e2  CALLF 0x01e2:0002
  00e0:08e7  MOV word ptr [0x96],BX
  00e0:08eb  MOV word ptr [0x98],ES
  00e0:08ef  LES SI,[0x8a]
  00e0:08f3  MOV CL,byte ptr ES:[SI]
  00e0:08f6  INC CL
  00e0:08f8  MOV CH,0x0
  00e0:08fa  PUSH ES
  00e0:08fb  LES DI,[0x96]
  00e0:08ff  PUSH DS
  00e0:0900  MOV DS,word ptr [BP + -0x2]
  00e0:0903  CLD
  00e0:0904  MOVSB.REP ES:DI,SI
  00e0:0906  POP DS
  00e0:0907  POP CX
  00e0:0908  LES BX,[0x96]
  00e0:090c  MOV AL,byte ptr ES:[BX]
  00e0:090f  MOV AH,0x0
  00e0:0911  MOV SI,AX
  00e0:0913  LEA BX,[BX + SI + 0x1]
  00e0:0916  MOV word ptr [0x96],BX
  00e0:091a  MOV word ptr [0x98],ES
  00e0:091e  MOV AL,byte ptr [BP + 0xc]
  00e0:0921  MOV byte ptr ES:[BX],AL
  00e0:0924  LEA DI,[BX + 0x1]
  00e0:0927  MOV AL,0xff
  00e0:0929  MOV CX,word ptr [0x90]
  00e0:092d  CLD
  00e0:092e  STOSB.REP ES:DI
  00e0:0930  LES BX,[BP + 0x12]
  00e0:0933  LES BX,ES:[BX + 0x6]
  00e0:0937  MOV word ptr [0x9a],BX
  00e0:093b  MOV word ptr [0x9c],ES
  00e0:093f  MOV AX,[0x86]
  00e0:0942  MOV CX,0x12
  00e0:0945  MUL CX
  00e0:0947  MOV SI,AX
  00e0:0949  LEA DI,[BX + SI]
  00e0:094b  MOV AL,0x0
  00e0:094d  CLD
  00e0:094e  STOSB.REP ES:DI
  00e0:0950  MOV AX,[0x86]
  00e0:0953  MOV CX,0x12
  00e0:0956  MUL CX
  00e0:0958  MOV SI,AX
  00e0:095a  MOV AX,[0x8e]
  00e0:095d  LES BX,[0x9a]
  00e0:0961  MOV word ptr ES:[BX + SI],AX
  00e0:0964  MOV word ptr ES:[BX + SI + 0x2],AX
  00e0:0968  PUSH ES
  00e0:0969  LES AX,[0x92]
  00e0:096d  PUSH ES
  00e0:096e  MOV ES,word ptr [BP + -0x2]
  00e0:0971  MOV word ptr ES:[BX + SI + 0x8],AX
  00e0:0975  POP DX
  00e0:0976  MOV word ptr ES:[BX + SI + 0xa],DX
  00e0:097a  MOV word ptr [0x88],0x0
  00e0:0980  LES BX,[BP + 0x12]
  00e0:0983  PUSH ES
  00e0:0984  PUSH BX
  00e0:0985  LES BX,[BP + 0xe]
  00e0:0988  PUSH ES
  00e0:0989  PUSH BX
  00e0:098a  PUSH DX
  00e0:098b  PUSH AX
  00e0:098c  MOV AX,0x86
  00e0:098f  PUSH DS
  00e0:0990  PUSH AX
  00e0:0991  CALLF 0x00de:066c
  00e0:0996  MOV [0x9e],AX
  00e0:0999  CMP AX,-0x1
  00e0:099c  POP CX
  00e0:099d  JLE 0x00e0:09b2
  00e0:099f  LES AX,[0x92]
  00e0:09a3  PUSH ES
  00e0:09a4  LES BX,[BP + 0x8]
  00e0:09a7  MOV word ptr ES:[BX],AX
  00e0:09aa  POP DX
  00e0:09ab  MOV word ptr ES:[BX + 0x2],DX
  00e0:09af  MOV AX,0x2
  00e0:09b2  POP BP
  00e0:09b3  POP DS
  00e0:09b4  RETF 0xe

MBADYN_04_NOV_83_09b7:
  00e0:09b7  PUSH DS
  00e0:09b8  MOV DS,word ptr CS:[0x0]
  00e0:09bd  PUSH BP
  00e0:09be  MOV BP,SP
  00e0:09c0  LES BX,[BP + 0x12]
  00e0:09c3  MOV AX,word ptr ES:[BX + 0xe]
  00e0:09c7  MOV [0xac],AX
  00e0:09ca  LEA AX,[BX + 0x10]
  00e0:09cd  PUSH ES
  00e0:09ce  PUSH AX
  00e0:09cf  LES BX,[BP + 0x12]
  00e0:09d2  LEA AX,[BX + 0xe]
  00e0:09d5  PUSH ES
  00e0:09d6  PUSH AX
  00e0:09d7  CALL 0x00e0:0726
  00e0:09da  MOV [0xc8],AX
  00e0:09dd  CMP AX,-0x1
  00e0:09e0  JLE 0x00e0:0a0e
  00e0:09e2  MOV CX,0x27
  00e0:09e5  MOV word ptr [0xa8],CX
  00e0:09e9  MOV AL,byte ptr [BP + 0xc]
  00e0:09ec  MOV AH,0x0
  00e0:09ee  MUL CX
  00e0:09f0  MOV [0xaa],AX
  00e0:09f3  MOV CX,0xa4
  00e0:09f6  PUSH DS
  00e0:09f7  PUSH CX
  00e0:09f8  MOV DX,0x0
  00e0:09fb  PUSH DX
  00e0:09fc  PUSH AX
  00e0:09fd  MOV AX,0x0
  00e0:0a00  PUSH AX
  00e0:0a01  CALLF 0x01fa:0087
  00e0:0a06  CMP AX,-0x1
  00e0:0a09  JG 0x00e0:0a11
  00e0:0a0b  MOV AX,0xfdd1
  00e0:0a0e  JMP 0x00e0:0b38
  00e0:0a11  MOV AL,0x0
  00e0:0a13  LES DI,[0xa4]
  00e0:0a17  MOV CX,word ptr [0xaa]
  00e0:0a1b  CLD
  00e0:0a1c  STOSB.REP ES:DI
  00e0:0a1e  LES BX,[BP + 0x12]
  00e0:0a21  LES BX,ES:[BX + 0x10]
  00e0:0a25  MOV word ptr [0xb4],BX
  00e0:0a29  MOV word ptr [0xb6],ES
  00e0:0a2d  MOV AX,[0xac]
  00e0:0a30  MOV CX,0x12
  00e0:0a33  MUL CX
  00e0:0a35  MOV SI,AX
  00e0:0a37  LEA DI,[BX + SI]
  00e0:0a39  MOV AL,0x0
  00e0:0a3b  CLD
  00e0:0a3c  STOSB.REP ES:DI
  00e0:0a3e  MOV AX,[0xac]
  00e0:0a41  MOV CX,0x12
  00e0:0a44  MUL CX
  00e0:0a46  MOV SI,AX
  00e0:0a48  MOV AX,[0xaa]
  00e0:0a4b  LES BX,[0xb4]
  00e0:0a4f  MOV word ptr ES:[BX + SI],AX
  00e0:0a52  MOV word ptr ES:[BX + SI + 0x2],AX
  00e0:0a56  PUSH ES
  00e0:0a57  LES AX,[0xa4]
  00e0:0a5b  PUSH ES
  00e0:0a5c  MOV ES,word ptr [BP + -0x2]
  00e0:0a5f  MOV word ptr ES:[BX + SI + 0x8],AX
  00e0:0a63  POP DX
  00e0:0a64  MOV word ptr ES:[BX + SI + 0xa],DX
  00e0:0a68  MOV AX,0x0
  00e0:0a6b  MOV word ptr ES:[BX + SI + 0xe],AX
  00e0:0a6f  MOV word ptr ES:[BX + SI + 0x10],AX
  00e0:0a73  LES BX,[BP + 0xe]
  00e0:0a76  PUSH ES
  00e0:0a77  PUSH BX
  00e0:0a78  MOV AX,0x18
  00e0:0a7b  PUSH AX
  00e0:0a7c  CALLF 0x01e2:0002
  00e0:0a81  MOV word ptr [0xbc],BX
  00e0:0a85  MOV word ptr [0xbe],ES
  00e0:0a89  MOV AL,byte ptr ES:[BX]
  00e0:0a8c  MOV AH,0x0
  00e0:0a8e  MOV SI,AX
  00e0:0a90  LEA AX,[BX + SI + 0x1]
  00e0:0a93  MOV [0xc0],AX
  00e0:0a96  MOV word ptr [0xc2],ES
  00e0:0a9a  MOV AL,0x0
  00e0:0a9c  MOV [0xcf],AL
  00e0:0a9f  MOV AH,0x0
  00e0:0aa1  MOV [0xae],AX
  00e0:0aa4  LES AX,[0xa4]
  00e0:0aa8  MOV [0xa0],AX
  00e0:0aab  MOV word ptr [0xa2],ES
  00e0:0aaf  POP CX
  00e0:0ab0  MOV AL,byte ptr [BP + 0xc]
  00e0:0ab3  CMP AL,byte ptr [0xcf]
  00e0:0ab7  JBE 0x00e0:0b35
  00e0:0ab9  MOV AX,[0xa8]
  00e0:0abc  LES BX,[0xa0]
  00e0:0ac0  MOV word ptr ES:[BX],AX
  00e0:0ac3  MOV byte ptr ES:[BX + 0x2],0x1
  00e0:0ac8  PUSH ES
  00e0:0ac9  PUSH BX
  00e0:0aca  MOV AX,0x17
  00e0:0acd  PUSH AX
  00e0:0ace  CALLF 0x01e2:0002
  00e0:0ad3  MOV word ptr [0xb8],BX
  00e0:0ad7  MOV word ptr [0xba],ES
  00e0:0adb  MOV byte ptr ES:[BX],0x1
  00e0:0adf  PUSH BX
  00e0:0ae0  PUSH ES
  00e0:0ae1  LES BX,[BP + 0x8]
  00e0:0ae4  MOV AL,[0xcf]
  00e0:0ae7  MOV AH,0x0
  00e0:0ae9  MOV SI,AX
  00e0:0aeb  MOV CL,byte ptr ES:[BX + SI]
  00e0:0aee  POP DI
  00e0:0aef  POP BX
  00e0:0af0  MOV DI,ES
  00e0:0af2  MOV byte ptr ES:[BX + 0x1],CL
  00e0:0af6  SHL AX,0x1
  00e0:0af8  SHL AX,0x1
  00e0:0afa  LES BX,[0xc0]
  00e0:0afe  MOV SI,AX
  00e0:0b00  LEA BX,[BX + SI + 0x1]
  00e0:0b03  MOV word ptr [0xc4],BX
  00e0:0b07  MOV word ptr [0xc6],ES
  00e0:0b0b  MOV AX,[0xac]
  00e0:0b0e  MOV word ptr ES:[BX],AX
  00e0:0b11  MOV AX,[0xae]
  00e0:0b14  MOV word ptr ES:[BX + 0x2],AX
  00e0:0b18  ADD AX,word ptr [0xa8]
  00e0:0b1c  MOV [0xae],AX
  00e0:0b1f  LES BX,[0xa4]
  00e0:0b23  MOV SI,AX
  00e0:0b25  LEA AX,[BX + SI]
  00e0:0b27  MOV [0xa0],AX
  00e0:0b2a  MOV word ptr [0xa2],ES
  00e0:0b2e  INC byte ptr [0xcf]
  00e0:0b32  JMP 0x00e0:0ab0
  00e0:0b35  MOV AX,0x2
  00e0:0b38  POP BP
  00e0:0b39  POP DS
  00e0:0b3a  RETF 0xe
