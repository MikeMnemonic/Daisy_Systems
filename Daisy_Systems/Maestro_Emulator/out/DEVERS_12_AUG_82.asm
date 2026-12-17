
FUN_00a5_0002:
  00a5:0002  PUSH BP
  00a5:0003  MOV BP,SP
  00a5:0005  SUB SP,0x22
  00a5:0008  MOV AX,0x0
  00a5:000b  MOV DX,AX
  00a5:000d  PUSH DX
  00a5:000e  PUSH AX
  00a5:000f  LEA AX,[BP + -0x20]
  00a5:0012  PUSH SS
  00a5:0013  PUSH AX
  00a5:0014  LES BX,[BP + 0x6]
  00a5:0017  PUSH ES
  00a5:0018  PUSH BX
  00a5:0019  MOV AL,0x6
  00a5:001b  PUSH AX
  00a5:001c  CALLF 0x0136:0002
  00a5:0021  MOV word ptr [BP + -0x10],BX
  00a5:0024  MOV word ptr [BP + -0xe],ES
  00a5:0027  LES AX,[BP + -0x10]
  00a5:002a  MOV DI,ES
  00a5:002c  OR DI,AX
  00a5:002e  JNZ 0x00a5:0033
  00a5:0030  JMP 0x00a5:010e
  00a5:0033  PUSH ES
  00a5:0034  PUSH AX
  00a5:0035  MOV AX,0x0
  00a5:0038  MOV DX,AX
  00a5:003a  PUSH DX
  00a5:003b  PUSH AX
  00a5:003c  PUSH word ptr [BP + 0x4]
  00a5:003f  MOV AL,0xff
  00a5:0041  PUSH AX
  00a5:0042  CALLF 0x0130:0002
  00a5:0047  MOV word ptr [BP + -0x14],BX
  00a5:004a  MOV word ptr [BP + -0x12],ES
  00a5:004d  LES AX,[BP + -0x14]
  00a5:0050  MOV DI,ES
  00a5:0052  OR DI,AX
  00a5:0054  JNZ 0x00a5:0059
  00a5:0056  JMP 0x00a5:0106
  00a5:0059  MOV BX,AX
  00a5:005b  CMP word ptr ES:[BX + 0x1],0xa
  00a5:0060  JNZ 0x00a5:0065
  00a5:0062  JMP 0x00a5:00f9
  00a5:0065  PUSH word ptr [BP + -0x20]
  00a5:0068  LES BX,[BP + 0x6]
  00a5:006b  PUSH ES
  00a5:006c  PUSH BX
  00a5:006d  CALLF 0x0132:0002
  00a5:0072  MOV word ptr [BP + -0x8],BX
  00a5:0075  MOV word ptr [BP + -0x6],ES
  00a5:0078  LES SI,[BP + -0x14]
  00a5:007b  MOV CX,word ptr ES:[SI + 0x1]
  00a5:007f  LEA DI,[BP + -0x1e]
  00a5:0082  PUSH DS
  00a5:0083  PUSH ES
  00a5:0084  PUSH SS
  00a5:0085  POP ES
  00a5:0086  POP DS
  00a5:0087  CLD
  00a5:0088  MOVSB.REP ES:DI,SI
  00a5:008a  POP DS
  00a5:008b  MOV word ptr [BP + -0x1d],0xa
  00a5:0090  MOV word ptr [BP + -0x16],0xffff
  00a5:0095  LES BX,[BP + 0x6]
  00a5:0098  PUSH ES
  00a5:0099  PUSH BX
  00a5:009a  LES BX,[BP + -0x8]
  00a5:009d  PUSH ES
  00a5:009e  PUSH BX
  00a5:009f  LES BX,[BP + -0x10]
  00a5:00a2  PUSH ES
  00a5:00a3  PUSH BX
  00a5:00a4  LES BX,[BP + -0x14]
  00a5:00a7  PUSH ES
  00a5:00a8  PUSH BX
  00a5:00a9  LEA AX,[BP + -0x1e]
  00a5:00ac  PUSH SS
  00a5:00ad  PUSH AX
  00a5:00ae  LEA AX,[BP + -0x4]
  00a5:00b1  PUSH SS
  00a5:00b2  PUSH AX
  00a5:00b3  CALLF 0x0166:000f
  00a5:00b8  MOV word ptr [BP + -0xc],BX
  00a5:00bb  MOV word ptr [BP + -0xa],ES
  00a5:00be  MOV AX,ES
  00a5:00c0  OR AX,BX
  00a5:00c2  JNZ 0x00a5:00c9
  00a5:00c4  MOV AX,0xfe87
  00a5:00c7  JMP 0x00a5:0111
  00a5:00c9  LES BX,[BP + 0x6]
  00a5:00cc  PUSH ES
  00a5:00cd  PUSH BX
  00a5:00ce  LES BX,[BP + -0x8]
  00a5:00d1  PUSH ES
  00a5:00d2  PUSH BX
  00a5:00d3  LES BX,[BP + -0x10]
  00a5:00d6  PUSH ES
  00a5:00d7  PUSH BX
  00a5:00d8  CALLF 0x0160:00cb
  00a5:00dd  MOV word ptr [BP + -0x22],AX
  00a5:00e0  CMP AX,-0x1
  00a5:00e3  JLE 0x00a5:0111
  00a5:00e5  MOV AX,0x0
  00a5:00e8  MOV DX,AX
  00a5:00ea  MOV word ptr [BP + -0x10],AX
  00a5:00ed  MOV word ptr [BP + -0xe],DX
  00a5:00f0  MOV word ptr [BP + -0x14],AX
  00a5:00f3  MOV word ptr [BP + -0x12],DX
  00a5:00f6  JMP 0x00a5:004d
  00a5:00f9  LES BX,[BP + -0x10]
  00a5:00fc  PUSH ES
  00a5:00fd  PUSH BX
  00a5:00fe  LES BX,[BP + -0x14]
  00a5:0101  PUSH ES
  00a5:0102  PUSH BX
  00a5:0103  JMP 0x00a5:003c
  00a5:0106  LES BX,[BP + -0x10]
  00a5:0109  PUSH ES
  00a5:010a  PUSH BX
  00a5:010b  JMP 0x00a5:000f
  00a5:010e  MOV AX,0x2
  00a5:0111  MOV SP,BP
  00a5:0113  POP BP
  00a5:0114  RET 0x6

FUN_00a5_0117:
  00a5:0117  PUSH BP
  00a5:0118  MOV BP,SP
  00a5:011a  SUB SP,0x18
  00a5:011d  LES BX,[BP + 0x14]
  00a5:0120  LES BX,ES:[BX + 0x2]
  00a5:0124  MOV word ptr [BP + -0x14],BX
  00a5:0127  MOV word ptr [BP + -0x12],ES
  00a5:012a  LES SI,[BP + 0x8]
  00a5:012d  LES BX,ES:[SI]
  00a5:0130  MOV word ptr [BP + -0x10],BX
  00a5:0133  MOV word ptr [BP + -0xe],ES
  00a5:0136  MOV AX,word ptr ES:[BX + 0x12]
  00a5:013a  SHL AX,0x1
  00a5:013c  MUL word ptr ES:[BX + 0x14]
  00a5:0140  ADD AX,0x18
  00a5:0143  SUB AX,0x2
  00a5:0146  CMP AX,word ptr ES:[BX + 0x1]
  00a5:014a  JBE 0x00a5:017b
  00a5:014c  LES BX,[BP + -0x14]
  00a5:014f  LES BX,ES:[BX + 0x6a]
  00a5:0153  PUSH ES
  00a5:0154  PUSH BX
  00a5:0155  MOV AX,0x36
  00a5:0158  PUSH AX
  00a5:0159  LEA AX,[BP + -0x16]
  00a5:015c  PUSH SS
  00a5:015d  PUSH AX
  00a5:015e  MOV AX,0x297
  00a5:0161  PUSH DS
  00a5:0162  PUSH AX
  00a5:0163  CALLF 0x01f4:002d
  00a5:0168  MOV word ptr [BP + -0x18],AX
  00a5:016b  CMP AX,-0x1
  00a5:016e  JG 0x00a5:0175
  00a5:0170  MOV AX,0xfeb2
  00a5:0173  JMP 0x00a5:0178
  00a5:0175  MOV AX,0xfe51
  00a5:0178  JMP 0x00a5:02b9
  00a5:017b  LES BX,[BP + -0x10]
  00a5:017e  MOV AX,word ptr ES:[BX + 0x12]
  00a5:0182  SHL AX,0x1
  00a5:0184  MUL word ptr ES:[BX + 0x14]
  00a5:0188  ADD AX,0x18
  00a5:018b  SUB AX,0x2
  00a5:018e  CMP AX,word ptr ES:[BX + 0x1]
  00a5:0192  JNC 0x00a5:019a
  00a5:0194  LES BX,[BP + 0x4]
  00a5:0197  INC word ptr ES:[BX]
  00a5:019a  LEA AX,[BP + -0xc]
  00a5:019d  PUSH SS
  00a5:019e  PUSH AX
  00a5:019f  LES BX,[BP + -0x10]
  00a5:01a2  MOV AX,word ptr ES:[BX + 0x1]
  00a5:01a6  ADD AX,0x2
  00a5:01a9  MOV DX,0x0
  00a5:01ac  PUSH DX
  00a5:01ad  PUSH AX
  00a5:01ae  MOV AX,0x0
  00a5:01b1  PUSH AX
  00a5:01b2  CALLF 0x01fa:0087
  00a5:01b7  MOV word ptr [BP + -0x18],AX
  00a5:01ba  CMP AX,-0x1
  00a5:01bd  JG 0x00a5:01c2
  00a5:01bf  JMP 0x00a5:0262
  00a5:01c2  LES BX,[BP + -0x10]
  00a5:01c5  MOV CX,word ptr ES:[BX + 0x1]
  00a5:01c9  LES BX,[BP + 0x8]
  00a5:01cc  LES SI,ES:[BX]
  00a5:01cf  PUSH ES
  00a5:01d0  LES DI,[BP + -0xc]
  00a5:01d3  PUSH DS
  00a5:01d4  MOV DS,word ptr [BP + -0x1a]
  00a5:01d7  CLD
  00a5:01d8  MOVSB.REP ES:DI,SI
  00a5:01da  POP DS
  00a5:01db  POP CX
  00a5:01dc  LES AX,[BP + -0xc]
  00a5:01df  MOV word ptr [BP + -0x10],AX
  00a5:01e2  MOV word ptr [BP + -0xe],ES
  00a5:01e5  MOV BX,AX
  00a5:01e7  MOV AX,word ptr ES:[BX + 0x12]
  00a5:01eb  PUSH AX
  00a5:01ec  SHL AX,0x1
  00a5:01ee  MOV CX,word ptr ES:[BX + 0x14]
  00a5:01f2  MUL CX
  00a5:01f4  PUSH AX
  00a5:01f5  ADD AX,0x18
  00a5:01f8  MOV word ptr ES:[BX + 0x1],AX
  00a5:01fc  POP AX
  00a5:01fd  ADD AX,0xa
  00a5:0200  MOV word ptr ES:[BX + 0xf],AX
  00a5:0204  POP AX
  00a5:0205  MUL CX
  00a5:0207  SHL AX,0x1
  00a5:0209  MOV SI,AX
  00a5:020b  MOV word ptr ES:[BX + SI + 0x16],0xffff
  00a5:0211  LES BX,[BP + 0x14]
  00a5:0214  PUSH ES
  00a5:0215  PUSH BX
  00a5:0216  LES BX,[BP + 0x10]
  00a5:0219  LES BX,ES:[BX]
  00a5:021c  PUSH ES
  00a5:021d  PUSH BX
  00a5:021e  LES BX,[BP + 0xc]
  00a5:0221  LES BX,ES:[BX]
  00a5:0224  PUSH ES
  00a5:0225  PUSH BX
  00a5:0226  LES BX,[BP + 0x8]
  00a5:0229  LES BX,ES:[BX]
  00a5:022c  PUSH ES
  00a5:022d  PUSH BX
  00a5:022e  LES BX,[BP + -0xc]
  00a5:0231  PUSH ES
  00a5:0232  PUSH BX
  00a5:0233  LEA AX,[BP + -0x8]
  00a5:0236  PUSH SS
  00a5:0237  PUSH AX
  00a5:0238  CALLF 0x0166:000f
  00a5:023d  MOV word ptr [BP + -0x4],BX
  00a5:0240  MOV word ptr [BP + -0x2],ES
  00a5:0243  LES BX,[BP + -0xc]
  00a5:0246  PUSH ES
  00a5:0247  PUSH BX
  00a5:0248  CALLF 0x01fa:0090
  00a5:024d  MOV word ptr [BP + -0x18],AX
  00a5:0250  CMP AX,-0x1
  00a5:0253  JG 0x00a5:025a
  00a5:0255  MOV AX,0xfeca
  00a5:0258  JMP 0x00a5:02b9
  00a5:025a  MOV AX,word ptr [BP + -0x2]
  00a5:025d  OR AX,word ptr [BP + -0x4]
  00a5:0260  JNZ 0x00a5:0267
  00a5:0262  MOV AX,0xfe87
  00a5:0265  JMP 0x00a5:02b9
  00a5:0267  LES BX,[BP + 0x14]
  00a5:026a  PUSH ES
  00a5:026b  PUSH BX
  00a5:026c  LES BX,[BP + 0x10]
  00a5:026f  LES BX,ES:[BX]
  00a5:0272  PUSH ES
  00a5:0273  PUSH BX
  00a5:0274  LES BX,[BP + 0xc]
  00a5:0277  LES BX,ES:[BX]
  00a5:027a  PUSH ES
  00a5:027b  PUSH BX
  00a5:027c  CALLF 0x0160:00cb
  00a5:0281  MOV word ptr [BP + -0x18],AX
  00a5:0284  CMP AX,-0x1
  00a5:0287  JLE 0x00a5:02b9
  00a5:0289  LES AX,[BP + -0x8]
  00a5:028c  PUSH ES
  00a5:028d  LES BX,[BP + 0x10]
  00a5:0290  MOV word ptr ES:[BX],AX
  00a5:0293  POP DX
  00a5:0294  MOV word ptr ES:[BX + 0x2],DX
  00a5:0298  LES AX,[BP + -0x4]
  00a5:029b  PUSH ES
  00a5:029c  LES BX,[BP + 0xc]
  00a5:029f  MOV word ptr ES:[BX],AX
  00a5:02a2  POP DX
  00a5:02a3  MOV word ptr ES:[BX + 0x2],DX
  00a5:02a7  MOV AX,0x0
  00a5:02aa  MOV DX,AX
  00a5:02ac  LES BX,[BP + 0x8]
  00a5:02af  MOV word ptr ES:[BX],AX
  00a5:02b2  MOV word ptr ES:[BX + 0x2],DX
  00a5:02b6  MOV AX,0x2
  00a5:02b9  MOV SP,BP
  00a5:02bb  POP BP
  00a5:02bc  RET 0x14

FUN_00a5_02bf:
  00a5:02bf  PUSH BP
  00a5:02c0  MOV BP,SP
  00a5:02c2  SUB SP,0x6
  00a5:02c5  MOV AX,0x0
  00a5:02c8  MOV DX,AX
  00a5:02ca  MOV word ptr [BP + -0x4],AX
  00a5:02cd  MOV word ptr [BP + -0x2],DX
  00a5:02d0  MOV word ptr [BP + -0x6],0x2
  00a5:02d5  LES BX,[BP + 0x8]
  00a5:02d8  MOV byte ptr ES:[BX],0x0
  00a5:02dc  LES BX,[BP + 0xc]
  00a5:02df  PUSH ES
  00a5:02e0  PUSH BX
  00a5:02e1  LES BX,[BP + -0x4]
  00a5:02e4  PUSH ES
  00a5:02e5  PUSH BX
  00a5:02e6  MOV AL,0xff
  00a5:02e8  PUSH AX
  00a5:02e9  PUSH AX
  00a5:02ea  CALLF 0x0130:0002
  00a5:02ef  MOV word ptr [BP + -0x4],BX
  00a5:02f2  MOV word ptr [BP + -0x2],ES
  00a5:02f5  MOV AX,ES
  00a5:02f7  OR AX,BX
  00a5:02f9  JNZ 0x00a5:0304
  00a5:02fb  MOV AX,0x2
  00a5:02fe  MOV SP,BP
  00a5:0300  POP BP
  00a5:0301  RET 0x14
  00a5:0304  LES BX,[BP + -0x4]
  00a5:0307  MOV AL,byte ptr ES:[BX + 0x3]
  00a5:030b  CMP AL,0x3
  00a5:030d  JZ 0x00a5:0317
  00a5:030f  CMP AL,0x7
  00a5:0311  JZ 0x00a5:0317
  00a5:0313  CMP AL,0x2
  00a5:0315  JNZ 0x00a5:02dc
  00a5:0317  LES BX,[BP + -0x4]
  00a5:031a  MOV AX,word ptr ES:[BX + 0x12]
  00a5:031e  SHL AX,0x1
  00a5:0320  MOV CX,word ptr ES:[BX + 0x14]
  00a5:0324  MUL CX
  00a5:0326  ADD AX,0x18
  00a5:0329  CMP AX,word ptr ES:[BX + 0x1]
  00a5:032d  JNZ 0x00a5:0341
  00a5:032f  MOV AX,CX
  00a5:0331  MUL word ptr ES:[BX + 0x12]
  00a5:0335  SHL AX,0x1
  00a5:0337  MOV SI,AX
  00a5:0339  MOV word ptr ES:[BX + SI + 0x16],0xffff
  00a5:033f  JMP 0x00a5:02dc
  00a5:0341  LES BX,[BP + 0x14]
  00a5:0344  PUSH ES
  00a5:0345  PUSH BX
  00a5:0346  LEA AX,[BP + 0x10]
  00a5:0349  PUSH SS
  00a5:034a  PUSH AX
  00a5:034b  LEA AX,[BP + 0xc]
  00a5:034e  PUSH SS
  00a5:034f  PUSH AX
  00a5:0350  LEA AX,[BP + -0x4]
  00a5:0353  PUSH SS
  00a5:0354  PUSH AX
  00a5:0355  LES BX,[BP + 0x4]
  00a5:0358  PUSH ES
  00a5:0359  PUSH BX
  00a5:035a  CALL 0x00a5:0117
  00a5:035d  MOV word ptr [BP + -0x6],AX
  00a5:0360  CMP AX,-0x1
  00a5:0363  JLE 0x00a5:02fe
  00a5:0365  LES BX,[BP + 0x8]
  00a5:0368  MOV byte ptr ES:[BX],0xff
  00a5:036c  JMP 0x00a5:033f

FUN_00a5_036e:
  00a5:036e  PUSH BP
  00a5:036f  MOV BP,SP
  00a5:0371  SUB SP,0x16
  00a5:0374  LES BX,[BP + 0x4]
  00a5:0377  LES AX,ES:[BX + 0x2]
  00a5:037b  MOV word ptr [BP + -0x10],AX
  00a5:037e  MOV word ptr [BP + -0xe],ES
  00a5:0381  MOV AX,0x0
  00a5:0384  MOV word ptr [BP + -0xc],AX
  00a5:0387  MOV CX,0x0
  00a5:038a  MOV DX,CX
  00a5:038c  MOV word ptr [BP + -0x4],CX
  00a5:038f  MOV word ptr [BP + -0x2],DX
  00a5:0392  MOV word ptr [BP + -0xa],AX
  00a5:0395  LES BX,[BP + -0x4]
  00a5:0398  PUSH ES
  00a5:0399  PUSH BX
  00a5:039a  LEA AX,[BP + -0xa]
  00a5:039d  PUSH SS
  00a5:039e  PUSH AX
  00a5:039f  LES BX,[BP + 0x4]
  00a5:03a2  PUSH ES
  00a5:03a3  PUSH BX
  00a5:03a4  MOV AL,0xff
  00a5:03a6  PUSH AX
  00a5:03a7  CALLF 0x0136:0002
  00a5:03ac  MOV word ptr [BP + -0x4],BX
  00a5:03af  MOV word ptr [BP + -0x2],ES
  00a5:03b2  MOV AX,ES
  00a5:03b4  OR AX,BX
  00a5:03b6  JNZ 0x00a5:03f9
  00a5:03b8  CMP word ptr [BP + -0xc],0x0
  00a5:03bc  JZ 0x00a5:03f0
  00a5:03be  MOV byte ptr [0x0],0x2
  00a5:03c3  LEA AX,[BP + -0xc]
  00a5:03c6  MOV [0x1],AX
  00a5:03c9  MOV word ptr [0x3],SS
  00a5:03cd  LES BX,[BP + -0x10]
  00a5:03d0  LES BX,ES:[BX + 0x6a]
  00a5:03d4  PUSH ES
  00a5:03d5  PUSH BX
  00a5:03d6  MOV AX,0xa
  00a5:03d9  PUSH DS
  00a5:03da  PUSH AX
  00a5:03db  MOV AX,0x1f
  00a5:03de  PUSH AX
  00a5:03df  MOV AX,0x1
  00a5:03e2  PUSH AX
  00a5:03e3  MOV AX,0x0
  00a5:03e6  PUSH DS
  00a5:03e7  PUSH AX
  00a5:03e8  CALLF 0x00e8:0922
  00a5:03ed  MOV word ptr [BP + -0x14],AX
  00a5:03f0  MOV AX,0x2
  00a5:03f3  MOV SP,BP
  00a5:03f5  POP BP
  00a5:03f6  RET 0x4
  00a5:03f9  PUSH word ptr [BP + -0xa]
  00a5:03fc  LES BX,[BP + 0x4]
  00a5:03ff  PUSH ES
  00a5:0400  PUSH BX
  00a5:0401  CALLF 0x0132:0002
  00a5:0406  MOV word ptr [BP + -0x8],BX
  00a5:0409  MOV word ptr [BP + -0x6],ES
  00a5:040c  LES BX,[BP + 0x4]
  00a5:040f  PUSH ES
  00a5:0410  PUSH BX
  00a5:0411  LES BX,[BP + -0x8]
  00a5:0414  PUSH ES
  00a5:0415  PUSH BX
  00a5:0416  LES BX,[BP + -0x4]
  00a5:0419  PUSH ES
  00a5:041a  PUSH BX
  00a5:041b  LEA AX,[BP + -0x15]
  00a5:041e  PUSH SS
  00a5:041f  PUSH AX
  00a5:0420  LEA AX,[BP + -0xc]
  00a5:0423  PUSH SS
  00a5:0424  PUSH AX
  00a5:0425  CALL 0x00a5:02bf
  00a5:0428  MOV word ptr [BP + -0x14],AX
  00a5:042b  CMP AX,-0x1
  00a5:042e  JLE 0x00a5:03f3
  00a5:0430  CMP byte ptr [BP + -0x15],0xff
  00a5:0434  JNZ 0x00a5:0441
  00a5:0436  MOV AX,0x0
  00a5:0439  MOV DX,AX
  00a5:043b  MOV word ptr [BP + -0x4],AX
  00a5:043e  MOV word ptr [BP + -0x2],DX
  00a5:0441  JMP 0x00a5:0395

FUN_00a5_0444:
  00a5:0444  PUSH BP
  00a5:0445  MOV BP,SP
  00a5:0447  SUB SP,0x12
  00a5:044a  MOV AX,0x0
  00a5:044d  MOV DX,AX
  00a5:044f  MOV word ptr [BP + -0x4],AX
  00a5:0452  MOV word ptr [BP + -0x2],DX
  00a5:0455  MOV AX,0x0
  00a5:0458  MOV word ptr [BP + -0xe],AX
  00a5:045b  MOV word ptr [BP + -0x10],AX
  00a5:045e  LES BX,[BP + -0x4]
  00a5:0461  PUSH ES
  00a5:0462  PUSH BX
  00a5:0463  LEA AX,[BP + -0xe]
  00a5:0466  PUSH SS
  00a5:0467  PUSH AX
  00a5:0468  LES BX,[BP + 0x4]
  00a5:046b  PUSH ES
  00a5:046c  PUSH BX
  00a5:046d  MOV AL,0xff
  00a5:046f  PUSH AX
  00a5:0470  CALLF 0x0136:0002
  00a5:0475  MOV word ptr [BP + -0x4],BX
  00a5:0478  MOV word ptr [BP + -0x2],ES
  00a5:047b  MOV AX,ES
  00a5:047d  OR AX,BX
  00a5:047f  JNZ 0x00a5:048a
  00a5:0481  MOV AX,0x2
  00a5:0484  MOV SP,BP
  00a5:0486  POP BP
  00a5:0487  RET 0x4
  00a5:048a  LES BX,[BP + 0x4]
  00a5:048d  PUSH ES
  00a5:048e  PUSH BX
  00a5:048f  LES BX,[BP + -0x4]
  00a5:0492  PUSH ES
  00a5:0493  PUSH BX
  00a5:0494  LEA AX,[BP + -0xc]
  00a5:0497  PUSH SS
  00a5:0498  PUSH AX
  00a5:0499  CALLF 0x016e:0002
  00a5:049e  MOV word ptr [BP + -0x12],AX
  00a5:04a1  CMP AX,-0x1
  00a5:04a4  JLE 0x00a5:0484
  00a5:04a6  LES BX,[BP + -0x4]
  00a5:04a9  MOV AX,word ptr ES:[BX + 0x8]
  00a5:04ad  CMP AX,word ptr [BP + -0xc]
  00a5:04b0  JNZ 0x00a5:04cd
  00a5:04b2  MOV AX,word ptr ES:[BX + 0xa]
  00a5:04b6  CMP AX,word ptr [BP + -0xa]
  00a5:04b9  JNZ 0x00a5:04cd
  00a5:04bb  MOV AX,word ptr ES:[BX + 0xe]
  00a5:04bf  CMP AX,word ptr [BP + -0x6]
  00a5:04c2  JNZ 0x00a5:04cd
  00a5:04c4  MOV AX,word ptr ES:[BX + 0xc]
  00a5:04c8  CMP AX,word ptr [BP + -0x8]
  00a5:04cb  JZ 0x00a5:045e
  00a5:04cd  INC word ptr [BP + -0x10]
  00a5:04d0  MOV AX,word ptr [BP + -0xc]
  00a5:04d3  LES BX,[BP + -0x4]
  00a5:04d6  MOV word ptr ES:[BX + 0x8],AX
  00a5:04da  MOV AX,word ptr [BP + -0xa]
  00a5:04dd  MOV word ptr ES:[BX + 0xa],AX
  00a5:04e1  MOV AX,word ptr [BP + -0x8]
  00a5:04e4  MOV word ptr ES:[BX + 0xc],AX
  00a5:04e8  MOV AX,word ptr [BP + -0x6]
  00a5:04eb  MOV word ptr ES:[BX + 0xe],AX
  00a5:04ef  JMP 0x00a5:045e

FUN_00a5_04f2:
  00a5:04f2  PUSH BP
  00a5:04f3  MOV BP,SP
  00a5:04f5  SUB SP,0xa
  00a5:04f8  MOV AX,0x0
  00a5:04fb  MOV DX,AX
  00a5:04fd  MOV word ptr [BP + -0x4],AX
  00a5:0500  MOV word ptr [BP + -0x2],DX
  00a5:0503  MOV word ptr [BP + -0x8],0x0
  00a5:0508  LES BX,[BP + -0x4]
  00a5:050b  PUSH ES
  00a5:050c  PUSH BX
  00a5:050d  LEA AX,[BP + -0x6]
  00a5:0510  PUSH SS
  00a5:0511  PUSH AX
  00a5:0512  LES BX,[BP + 0x4]
  00a5:0515  PUSH ES
  00a5:0516  PUSH BX
  00a5:0517  MOV AL,0xff
  00a5:0519  PUSH AX
  00a5:051a  CALLF 0x0136:0002
  00a5:051f  MOV word ptr [BP + -0x4],BX
  00a5:0522  MOV word ptr [BP + -0x2],ES
  00a5:0525  MOV AX,ES
  00a5:0527  OR AX,BX
  00a5:0529  JNZ 0x00a5:0530
  00a5:052b  MOV AX,0x2
  00a5:052e  JMP 0x00a5:0554
  00a5:0530  LES BX,[BP + -0x4]
  00a5:0533  MOV AL,byte ptr ES:[BX + 0x5]
  00a5:0537  CMP AL,0x4
  00a5:0539  JZ 0x00a5:053f
  00a5:053b  CMP AL,0x3
  00a5:053d  JNZ 0x00a5:0508
  00a5:053f  LES BX,[BP + -0x4]
  00a5:0542  PUSH ES
  00a5:0543  PUSH BX
  00a5:0544  LEA AX,[BP + -0x8]
  00a5:0547  PUSH SS
  00a5:0548  PUSH AX
  00a5:0549  CALL 0x00a5:055a
  00a5:054c  MOV word ptr [BP + -0xa],AX
  00a5:054f  CMP AX,-0x1
  00a5:0552  JG 0x00a5:0508
  00a5:0554  MOV SP,BP
  00a5:0556  POP BP
  00a5:0557  RET 0x4

FUN_00a5_055a:
  00a5:055a  PUSH BP
  00a5:055b  MOV BP,SP
  00a5:055d  SUB SP,0xa
  00a5:0560  MOV word ptr [BP + -0x8],0x0
  00a5:0565  MOV word ptr [BP + -0x6],0x2
  00a5:056a  MOV AX,word ptr [BP + -0x6]
  00a5:056d  CMP AX,word ptr [BP + -0x8]
  00a5:0570  JBE 0x00a5:05cc
  00a5:0572  LES BX,[BP + 0x8]
  00a5:0575  PUSH ES
  00a5:0576  PUSH BX
  00a5:0577  LEA AX,[BP + -0x8]
  00a5:057a  PUSH SS
  00a5:057b  PUSH AX
  00a5:057c  LEA AX,[BP + -0x4]
  00a5:057f  PUSH SS
  00a5:0580  PUSH AX
  00a5:0581  LEA AX,[BP + -0x6]
  00a5:0584  PUSH SS
  00a5:0585  PUSH AX
  00a5:0586  CALLF 0x0134:0002
  00a5:058b  MOV word ptr [BP + -0xa],AX
  00a5:058e  CMP AX,-0x1
  00a5:0591  JLE 0x00a5:05cf
  00a5:0593  LES BX,[BP + -0x4]
  00a5:0596  CMP byte ptr ES:[BX + 0x4],0x1
  00a5:059b  JNZ 0x00a5:05a9
  00a5:059d  MOV word ptr ES:[BX + 0x2],0xffff
  00a5:05a3  LES BX,[BP + 0x4]
  00a5:05a6  INC word ptr ES:[BX]
  00a5:05a9  LES BX,[BP + -0x4]
  00a5:05ac  CMP byte ptr ES:[BX + 0x4],0x3
  00a5:05b1  JNZ 0x00a5:056a
  00a5:05b3  PUSH ES
  00a5:05b4  LES SI,[BP + 0x8]
  00a5:05b7  MOV AX,word ptr ES:[SI + 0x3]
  00a5:05bb  POP ES
  00a5:05bc  CMP AX,word ptr ES:[BX]
  00a5:05bf  JZ 0x00a5:056a
  00a5:05c1  MOV word ptr ES:[BX],AX
  00a5:05c4  LES BX,[BP + 0x4]
  00a5:05c7  INC word ptr ES:[BX]
  00a5:05ca  JMP 0x00a5:056a
  00a5:05cc  MOV AX,0x2
  00a5:05cf  MOV SP,BP
  00a5:05d1  POP BP
  00a5:05d2  RET 0x8

DEVERS_12_AUG_82_05d5:
  00a5:05d5  PUSH DS
  00a5:05d6  MOV DS,word ptr CS:[0x0]
  00a5:05db  PUSH BP
  00a5:05dc  MOV BP,SP
  00a5:05de  SUB SP,0xe
  00a5:05e1  LES BX,[BP + 0xe]
  00a5:05e4  LES AX,ES:[BX + 0x1a]
  00a5:05e8  MOV word ptr [BP + -0x8],AX
  00a5:05eb  MOV word ptr [BP + -0x6],ES
  00a5:05ee  LES BX,[BP + 0xe]
  00a5:05f1  LES AX,ES:[BX + 0x2]
  00a5:05f5  MOV word ptr [BP + -0x4],AX
  00a5:05f8  MOV word ptr [BP + -0x2],ES
  00a5:05fb  LES BX,[BP + 0xa]
  00a5:05fe  MOV AX,word ptr ES:[BX]
  00a5:0601  CMP AX,word ptr [BP + 0x8]
  00a5:0604  JNZ 0x00a5:0609
  00a5:0606  JMP 0x00a5:073e
  00a5:0609  MOV AL,0x2
  00a5:060b  MOV [0x0],AL
  00a5:060e  LES BX,[BP + 0xa]
  00a5:0611  MOV word ptr [0x1],BX
  00a5:0615  MOV word ptr [0x3],ES
  00a5:0619  MOV [0x5],AL
  00a5:061c  LEA AX,[BP + 0x8]
  00a5:061f  MOV [0x6],AX
  00a5:0622  MOV word ptr [0x8],SS
  00a5:0626  MOV AX,word ptr ES:[BX]
  00a5:0629  CMP AX,0x1
  00a5:062c  JC 0x00a5:0633
  00a5:062e  CMP AX,word ptr [BP + 0x8]
  00a5:0631  JBE 0x00a5:06a7
  00a5:0633  LES BX,[BP + -0x4]
  00a5:0636  LES BX,ES:[BX + 0x6a]
  00a5:063a  PUSH ES
  00a5:063b  PUSH BX
  00a5:063c  MOV AX,0x29
  00a5:063f  PUSH DS
  00a5:0640  PUSH AX
  00a5:0641  MOV AX,0x58
  00a5:0644  PUSH AX
  00a5:0645  MOV AX,0x2
  00a5:0648  PUSH AX
  00a5:0649  MOV AX,0x0
  00a5:064c  PUSH DS
  00a5:064d  PUSH AX
  00a5:064e  CALLF 0x00e8:08ca
  00a5:0653  MOV word ptr [BP + -0xc],AX
  00a5:0656  LES BX,[BP + -0x4]
  00a5:0659  LES BX,ES:[BX + 0x6a]
  00a5:065d  PUSH ES
  00a5:065e  PUSH BX
  00a5:065f  MOV AX,0x81
  00a5:0662  PUSH DS
  00a5:0663  PUSH AX
  00a5:0664  MOV AX,0x4a
  00a5:0667  PUSH AX
  00a5:0668  CALLF 0x00e8:015b
  00a5:066d  MOV word ptr [BP + -0xc],AX
  00a5:0670  LES BX,[BP + 0xe]
  00a5:0673  PUSH ES
  00a5:0674  PUSH BX
  00a5:0675  MOV AX,0xcb
  00a5:0678  PUSH DS
  00a5:0679  PUSH AX
  00a5:067a  MOV AX,0x55
  00a5:067d  PUSH AX
  00a5:067e  LEA AX,[BP + -0xd]
  00a5:0681  PUSH SS
  00a5:0682  PUSH AX
  00a5:0683  CALLF 0x0186:0002
  00a5:0688  MOV word ptr [BP + -0xc],AX
  00a5:068b  CMP AX,-0x1
  00a5:068e  JG 0x00a5:0693
  00a5:0690  JMP 0x00a5:0741
  00a5:0693  CMP byte ptr [BP + -0xd],0xff
  00a5:0697  JZ 0x00a5:069c
  00a5:0699  JMP 0x00a5:071f
  00a5:069c  LES BX,[BP + 0xa]
  00a5:069f  MOV word ptr ES:[BX],0x0
  00a5:06a4  JMP 0x00a5:073e
  00a5:06a7  MOV byte ptr [BP + -0xd],0xff
  00a5:06ab  LES BX,[BP + 0xe]
  00a5:06ae  PUSH ES
  00a5:06af  PUSH BX
  00a5:06b0  MOV AX,0x2cd
  00a5:06b3  PUSH DS
  00a5:06b4  PUSH AX
  00a5:06b5  MOV AL,0x42
  00a5:06b7  PUSH AX
  00a5:06b8  LEA AX,[BP + -0xd]
  00a5:06bb  PUSH SS
  00a5:06bc  PUSH AX
  00a5:06bd  CALLF 0x0019:0239
  00a5:06c2  MOV word ptr [BP + -0xc],AX
  00a5:06c5  CMP AX,0x2
  00a5:06c8  JG 0x00a5:06d5
  00a5:06ca  LES BX,[BP + 0xe]
  00a5:06cd  PUSH ES
  00a5:06ce  PUSH BX
  00a5:06cf  PUSH AX
  00a5:06d0  CALLF 0x0182:0002
  00a5:06d5  CMP byte ptr [BP + -0xd],0xff
  00a5:06d9  JZ 0x00a5:0719
  00a5:06db  LES BX,[BP + -0x4]
  00a5:06de  LES BX,ES:[BX + 0x6a]
  00a5:06e2  PUSH ES
  00a5:06e3  PUSH BX
  00a5:06e4  MOV AX,0x161
  00a5:06e7  PUSH DS
  00a5:06e8  PUSH AX
  00a5:06e9  MOV AX,0x57
  00a5:06ec  PUSH AX
  00a5:06ed  MOV AX,0x2
  00a5:06f0  PUSH AX
  00a5:06f1  MOV AX,0x0
  00a5:06f4  PUSH DS
  00a5:06f5  PUSH AX
  00a5:06f6  CALLF 0x00e8:08ca
  00a5:06fb  MOV word ptr [BP + -0xc],AX
  00a5:06fe  LES BX,[BP + 0xe]
  00a5:0701  PUSH ES
  00a5:0702  PUSH BX
  00a5:0703  MOV AX,0x1b8
  00a5:0706  PUSH DS
  00a5:0707  PUSH AX
  00a5:0708  MOV AX,0x38
  00a5:070b  PUSH AX
  00a5:070c  LEA AX,[BP + -0xd]
  00a5:070f  PUSH SS
  00a5:0710  PUSH AX
  00a5:0711  CALLF 0x0186:0002
  00a5:0716  MOV word ptr [BP + -0xc],AX
  00a5:0719  CMP byte ptr [BP + -0xd],0xff
  00a5:071d  JZ 0x00a5:073e
  00a5:071f  LES BX,[BP + -0x4]
  00a5:0722  LES BX,ES:[BX + 0x6a]
  00a5:0726  PUSH ES
  00a5:0727  PUSH BX
  00a5:0728  MOV AX,0x120
  00a5:072b  PUSH DS
  00a5:072c  PUSH AX
  00a5:072d  MOV AX,0x41
  00a5:0730  PUSH AX
  00a5:0731  CALLF 0x00e8:017f
  00a5:0736  MOV word ptr [BP + -0xc],AX
  00a5:0739  MOV AX,0xfe2a
  00a5:073c  JMP 0x00a5:0741
  00a5:073e  MOV AX,0x2
  00a5:0741  MOV SP,BP
  00a5:0743  POP BP
  00a5:0744  POP DS
  00a5:0745  RETF 0xa

FUN_00a5_0748:
  00a5:0748  PUSH BP
  00a5:0749  MOV BP,SP
  00a5:074b  SUB SP,0xa
  00a5:074e  LES BX,[BP + 0xa]
  00a5:0751  LES AX,ES:[BX + 0x1a]
  00a5:0755  MOV word ptr [BP + -0x8],AX
  00a5:0758  MOV word ptr [BP + -0x6],ES
  00a5:075b  LES BX,[BP + 0xa]
  00a5:075e  LES AX,ES:[BX + 0x2]
  00a5:0762  MOV word ptr [BP + -0x4],AX
  00a5:0765  MOV word ptr [BP + -0x2],ES
  00a5:0768  CMP word ptr [BP + 0x4],0x3
  00a5:076c  JZ 0x00a5:0773
  00a5:076e  MOV AX,0xfe29
  00a5:0771  JMP 0x00a5:07eb
  00a5:0773  LES BX,[BP + 0x6]
  00a5:0776  CMP word ptr ES:[BX],0x0
  00a5:077a  JNZ 0x00a5:0794
  00a5:077c  LES BX,[BP + 0xa]
  00a5:077f  PUSH ES
  00a5:0780  PUSH BX
  00a5:0781  CALL 0x00a5:036e
  00a5:0784  MOV word ptr [BP + -0xa],AX
  00a5:0787  CMP AX,-0x1
  00a5:078a  JLE 0x00a5:07eb
  00a5:078c  LES BX,[BP + 0x6]
  00a5:078f  MOV word ptr ES:[BX],0x1
  00a5:0794  LES BX,[BP + 0x6]
  00a5:0797  CMP word ptr ES:[BX],0x1
  00a5:079b  JNZ 0x00a5:07c5
  00a5:079d  LES BX,[BP + 0xa]
  00a5:07a0  PUSH ES
  00a5:07a1  PUSH BX
  00a5:07a2  CALL 0x00a5:0444
  00a5:07a5  MOV word ptr [BP + -0xa],AX
  00a5:07a8  CMP AX,-0x1
  00a5:07ab  JLE 0x00a5:07eb
  00a5:07ad  LES BX,[BP + 0xa]
  00a5:07b0  PUSH ES
  00a5:07b1  PUSH BX
  00a5:07b2  CALL 0x00a5:04f2
  00a5:07b5  MOV word ptr [BP + -0xa],AX
  00a5:07b8  CMP AX,-0x1
  00a5:07bb  JLE 0x00a5:07eb
  00a5:07bd  LES BX,[BP + 0x6]
  00a5:07c0  MOV word ptr ES:[BX],0x2
  00a5:07c5  LES BX,[BP + 0x6]
  00a5:07c8  CMP word ptr ES:[BX],0x2
  00a5:07cc  JNZ 0x00a5:07e8
  00a5:07ce  LES BX,[BP + 0xa]
  00a5:07d1  PUSH ES
  00a5:07d2  PUSH BX
  00a5:07d3  CALLF 0x0015:099a
  00a5:07d8  MOV word ptr [BP + -0xa],AX
  00a5:07db  CMP AX,-0x1
  00a5:07de  JLE 0x00a5:07eb
  00a5:07e0  LES BX,[BP + 0x6]
  00a5:07e3  MOV word ptr ES:[BX],0x3
  00a5:07e8  MOV AX,0x2
  00a5:07eb  MOV SP,BP
  00a5:07ed  POP BP
  00a5:07ee  RET 0xa

FUN_00a5_07f1:
  00a5:07f1  PUSH BP
  00a5:07f2  MOV BP,SP
  00a5:07f4  SUB SP,0xa
  00a5:07f7  CMP word ptr [BP + 0x4],0x3
  00a5:07fb  JZ 0x00a5:0802
  00a5:07fd  MOV AX,0xfe29
  00a5:0800  JMP 0x00a5:084e
  00a5:0802  LES BX,[BP + 0xa]
  00a5:0805  LES AX,ES:[BX + 0x1a]
  00a5:0809  MOV word ptr [BP + -0x8],AX
  00a5:080c  MOV word ptr [BP + -0x6],ES
  00a5:080f  LES BX,[BP + 0xa]
  00a5:0812  LES AX,ES:[BX + 0x2]
  00a5:0816  MOV word ptr [BP + -0x4],AX
  00a5:0819  MOV word ptr [BP + -0x2],ES
  00a5:081c  LES BX,[BP + 0x6]
  00a5:081f  MOV AX,word ptr ES:[BX]
  00a5:0822  CMP AX,word ptr [BP + 0x4]
  00a5:0825  JZ 0x00a5:0843
  00a5:0827  LES BX,[BP + 0xa]
  00a5:082a  PUSH ES
  00a5:082b  PUSH BX
  00a5:082c  MOV AL,0x9
  00a5:082e  PUSH AX
  00a5:082f  CALL 0x00a5:0002
  00a5:0832  MOV word ptr [BP + -0xa],AX
  00a5:0835  CMP AX,-0x1
  00a5:0838  JLE 0x00a5:084e
  00a5:083a  MOV AX,word ptr [BP + 0x4]
  00a5:083d  LES BX,[BP + 0x6]
  00a5:0840  MOV word ptr ES:[BX],AX
  00a5:0843  LES BX,[BP + 0xa]
  00a5:0846  PUSH ES
  00a5:0847  PUSH BX
  00a5:0848  MOV AL,0xa
  00a5:084a  PUSH AX
  00a5:084b  CALL 0x00a5:0002
  00a5:084e  MOV SP,BP
  00a5:0850  POP BP
  00a5:0851  RET 0xa

DEVERS_12_AUG_82_0854:
  00a5:0854  PUSH DS
  00a5:0855  MOV DS,word ptr CS:[0x0]
  00a5:085a  PUSH BP
  00a5:085b  MOV BP,SP
  00a5:085d  LES BX,[BP + 0x8]
  00a5:0860  PUSH ES
  00a5:0861  PUSH BX
  00a5:0862  CALLF 0x00a5:086c
  00a5:0867  POP BP
  00a5:0868  POP DS
  00a5:0869  RETF 0x4

DEVERS_12_AUG_82_086c:
  00a5:086c  PUSH DS
  00a5:086d  MOV DS,word ptr CS:[0x0]
  00a5:0872  PUSH BP
  00a5:0873  MOV BP,SP
  00a5:0875  SUB SP,0x14
  00a5:0878  LES BX,[BP + 0x8]
  00a5:087b  LES AX,ES:[BX + 0x1a]
  00a5:087f  MOV word ptr [BP + -0x8],AX
  00a5:0882  MOV word ptr [BP + -0x6],ES
  00a5:0885  LES BX,[BP + 0x8]
  00a5:0888  LES AX,ES:[BX + 0x2]
  00a5:088c  MOV word ptr [BP + -0x4],AX
  00a5:088f  MOV word ptr [BP + -0x2],ES
  00a5:0892  MOV byte ptr [BP + -0x13],0xff
  00a5:0896  LES BX,[BP + -0x8]
  00a5:0899  MOV AX,word ptr ES:[BX + 0x21]
  00a5:089d  MOV word ptr [BP + -0xa],AX
  00a5:08a0  MOV AX,0x3
  00a5:08a3  MOV word ptr [BP + -0xc],AX
  00a5:08a6  LES BX,[BP + 0x8]
  00a5:08a9  PUSH ES
  00a5:08aa  PUSH BX
  00a5:08ab  LEA CX,[BP + -0xa]
  00a5:08ae  PUSH SS
  00a5:08af  PUSH CX
  00a5:08b0  PUSH AX
  00a5:08b1  CALLF 0x00a5:05d5
  00a5:08b6  MOV word ptr [BP + -0x12],AX
  00a5:08b9  CMP AX,-0x1
  00a5:08bc  JG 0x00a5:08c1
  00a5:08be  JMP 0x00a5:0985
  00a5:08c1  MOV AL,0x2
  00a5:08c3  MOV [0x0],AL
  00a5:08c6  LEA CX,[BP + -0xa]
  00a5:08c9  MOV word ptr [0x1],CX
  00a5:08cd  MOV word ptr [0x3],SS
  00a5:08d1  MOV [0x5],AL
  00a5:08d4  LEA CX,[BP + -0xc]
  00a5:08d7  MOV word ptr [0x6],CX
  00a5:08db  MOV word ptr [0x8],SS
  00a5:08df  MOV CX,word ptr [BP + -0xa]
  00a5:08e2  CMP CX,word ptr [BP + -0xc]
  00a5:08e5  JZ 0x00a5:0909
  00a5:08e7  LES BX,[BP + -0x4]
  00a5:08ea  LES BX,ES:[BX + 0x6a]
  00a5:08ee  PUSH ES
  00a5:08ef  PUSH BX
  00a5:08f0  MOV CX,0x1f0
  00a5:08f3  PUSH DS
  00a5:08f4  PUSH CX
  00a5:08f5  MOV DI,0x57
  00a5:08f8  PUSH DI
  00a5:08f9  MOV AH,0x0
  00a5:08fb  PUSH AX
  00a5:08fc  MOV AX,0x0
  00a5:08ff  PUSH DS
  00a5:0900  PUSH AX
  00a5:0901  CALLF 0x00e8:0922
  00a5:0906  MOV word ptr [BP + -0x10],AX
  00a5:0909  LES BX,[BP + -0x4]
  00a5:090c  CMP byte ptr ES:[BX],0xff
  00a5:0910  JZ 0x00a5:0925
  00a5:0912  LES BX,[BP + 0x8]
  00a5:0915  PUSH ES
  00a5:0916  PUSH BX
  00a5:0917  LEA AX,[BP + -0xa]
  00a5:091a  PUSH SS
  00a5:091b  PUSH AX
  00a5:091c  MOV AX,0x3
  00a5:091f  PUSH AX
  00a5:0920  CALL 0x00a5:07f1
  00a5:0923  JMP 0x00a5:0936
  00a5:0925  LES BX,[BP + 0x8]
  00a5:0928  PUSH ES
  00a5:0929  PUSH BX
  00a5:092a  LEA AX,[BP + -0xa]
  00a5:092d  PUSH SS
  00a5:092e  PUSH AX
  00a5:092f  MOV AX,0x3
  00a5:0932  PUSH AX
  00a5:0933  CALL 0x00a5:0748
  00a5:0936  MOV word ptr [BP + -0x12],AX
  00a5:0939  LES BX,[BP + -0x8]
  00a5:093c  MOV AX,word ptr ES:[BX + 0x21]
  00a5:0940  CMP AX,word ptr [BP + -0xa]
  00a5:0943  JZ 0x00a5:094d
  00a5:0945  LES BX,[BP + -0x4]
  00a5:0948  MOV byte ptr ES:[BX + 0x5],0xff
  00a5:094d  MOV AX,word ptr [BP + -0xa]
  00a5:0950  CMP AX,word ptr [BP + -0xc]
  00a5:0953  JZ 0x00a5:0978
  00a5:0955  LES BX,[BP + -0x4]
  00a5:0958  LES BX,ES:[BX + 0x6a]
  00a5:095c  PUSH ES
  00a5:095d  PUSH BX
  00a5:095e  MOV AX,0x247
  00a5:0961  PUSH DS
  00a5:0962  PUSH AX
  00a5:0963  MOV AX,0x50
  00a5:0966  PUSH AX
  00a5:0967  MOV AX,0x1
  00a5:096a  PUSH AX
  00a5:096b  MOV AX,0x0
  00a5:096e  PUSH DS
  00a5:096f  PUSH AX
  00a5:0970  CALLF 0x00e8:0922
  00a5:0975  MOV word ptr [BP + -0x10],AX
  00a5:0978  MOV AX,word ptr [BP + -0xa]
  00a5:097b  LES BX,[BP + -0x8]
  00a5:097e  MOV word ptr ES:[BX + 0x21],AX
  00a5:0982  MOV AX,word ptr [BP + -0x12]
  00a5:0985  MOV SP,BP
  00a5:0987  POP BP
  00a5:0988  POP DS
  00a5:0989  RETF 0x4
