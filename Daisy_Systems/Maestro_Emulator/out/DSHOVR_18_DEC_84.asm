
FUN_00cf_0002:
  00cf:0002  PUSH BP
  00cf:0003  MOV BP,SP
  00cf:0005  SUB SP,0x1a
  00cf:0009  LES BX,[BP + 0x4]
  00cf:000c  LES AX,ES:[BX + 0x2e]
  00cf:0010  MOV word ptr [BP + -0x4],AX
  00cf:0013  MOV word ptr [BP + -0x2],ES
  00cf:0016  LES BX,[BP + -0x4]
  00cf:0019  MOV AX,word ptr ES:[BX + 0x4]
  00cf:001d  LES BX,[BP + -0x4]
  00cf:0020  CMP AX,word ptr ES:[BX + 0xa]
  00cf:0024  MOV AL,0xff
  00cf:0026  JZ 0x00cf:0029
  00cf:0028  INC AX
  00cf:0029  LES BX,[BP + -0x4]
  00cf:002c  MOV CX,word ptr ES:[BX + 0x4]
  00cf:0030  LES BX,[BP + -0x4]
  00cf:0033  SUB CX,word ptr ES:[BX + 0xa]
  00cf:0037  CMP CX,0x15
  00cf:003b  MOV CL,0xff
  00cf:003d  JBE 0x00cf:0040
  00cf:003f  INC CX
  00cf:0040  OR AL,CL
  00cf:0042  RCR AL,0x1
  00cf:0044  JC 0x00cf:0049
  00cf:0046  JMP 0x00cf:006e
  00cf:0049  LES BX,[BP + -0x4]
  00cf:004c  MOV AX,word ptr ES:[BX + 0x4]
  00cf:0050  LES BX,[BP + -0x4]
  00cf:0053  MOV word ptr ES:[BX + 0x6],AX
  00cf:0057  LES BX,[BP + -0x4]
  00cf:005a  MOV AX,word ptr ES:[BX + 0x4]
  00cf:005e  LES BX,[BP + -0x4]
  00cf:0061  MOV word ptr ES:[BX + 0xa],AX
  00cf:0065  MOV AX,0x2
  00cf:0068  MOV SP,BP
  00cf:006a  POP BP
  00cf:006b  RET 0x4
  00cf:006e  LEA AX,[BP + -0x14]
  00cf:0071  PUSH SS
  00cf:0072  PUSH AX
  00cf:0073  LES BX,[BP + 0x4]
  00cf:0076  MOV AX,word ptr ES:[BX + 0x33]
  00cf:007a  MOV DX,0x0
  00cf:007d  PUSH DX
  00cf:007e  PUSH AX
  00cf:007f  MOV AX,0x0
  00cf:0082  PUSH AX
  00cf:0083  CALLF 0x01fa:0087
  00cf:0088  CMP AX,0xffff
  00cf:008c  JLE 0x00cf:0091
  00cf:008e  JMP 0x00cf:009a
  00cf:0091  MOV AX,0xfef7
  00cf:0094  MOV SP,BP
  00cf:0096  POP BP
  00cf:0097  RET 0x4
  00cf:009a  LES BX,[BP + -0x4]
  00cf:009d  MOV AX,word ptr ES:[BX + 0x6]
  00cf:00a1  MOV word ptr [BP + -0x18],AX
  00cf:00a4  LES BX,[BP + -0x14]
  00cf:00a7  PUSH ES
  00cf:00a8  PUSH BX
  00cf:00a9  LES BX,[BP + -0x4]
  00cf:00ac  PUSH word ptr ES:[BX + 0xa]
  00cf:00b0  CALLF 0x01e2:0002
  00cf:00b5  MOV word ptr [BP + -0xc],BX
  00cf:00b8  MOV word ptr [BP + -0xa],ES
  00cf:00bb  MOV word ptr [BP + -0x16],0x0
  00cf:00c0  LES BX,[BP + -0x4]
  00cf:00c3  MOV AX,word ptr ES:[BX + 0x4]
  00cf:00c7  CMP AX,word ptr [BP + -0x18]
  00cf:00ca  JA 0x00cf:00cf
  00cf:00cc  JMP 0x00cf:0150
  00cf:00cf  LES BX,[BP + -0x4]
  00cf:00d2  LES BX,ES:[BX]
  00cf:00d5  PUSH ES
  00cf:00d6  PUSH BX
  00cf:00d7  PUSH word ptr [BP + -0x18]
  00cf:00da  CALLF 0x01e2:0002
  00cf:00df  MOV word ptr [BP + -0x8],BX
  00cf:00e2  MOV word ptr [BP + -0x6],ES
  00cf:00e5  LES BX,[BP + -0x8]
  00cf:00e8  CMP word ptr ES:[BX],0x15
  00cf:00ed  MOV AL,0xff
  00cf:00ef  JA 0x00cf:00f2
  00cf:00f1  INC AX
  00cf:00f2  LES BX,[BP + -0x8]
  00cf:00f5  CMP word ptr ES:[BX + 0x2],0xffff
  00cf:00fb  MOV CL,0xff
  00cf:00fd  JNZ 0x00cf:0100
  00cf:00ff  INC CX
  00cf:0100  AND AL,CL
  00cf:0102  RCR AL,0x1
  00cf:0104  JC 0x00cf:0109
  00cf:0106  JMP 0x00cf:0141
  00cf:0109  LES BX,[BP + -0x8]
  00cf:010c  MOV CX,word ptr ES:[BX]
  00cf:010f  LES SI,[BP + -0x8]
  00cf:0112  PUSH ES
  00cf:0113  LES DI,[BP + -0xc]
  00cf:0116  PUSH DS
  00cf:0117  MOV DS,word ptr [BP + -0x1c]
  00cf:011a  CLD
  00cf:011b  MOVSB.REP ES:DI,SI
  00cf:011d  POP DS
  00cf:011e  POP CX
  00cf:011f  LES BX,[BP + -0xc]
  00cf:0122  PUSH ES
  00cf:0123  PUSH BX
  00cf:0124  LES BX,[BP + -0x8]
  00cf:0127  PUSH word ptr ES:[BX]
  00cf:012a  CALLF 0x01e2:0002
  00cf:012f  MOV word ptr [BP + -0xc],BX
  00cf:0132  MOV word ptr [BP + -0xa],ES
  00cf:0135  MOV AX,word ptr [BP + -0x16]
  00cf:0138  LES BX,[BP + -0x8]
  00cf:013b  ADD AX,word ptr ES:[BX]
  00cf:013e  MOV word ptr [BP + -0x16],AX
  00cf:0141  MOV AX,word ptr [BP + -0x18]
  00cf:0144  LES BX,[BP + -0x8]
  00cf:0147  ADD AX,word ptr ES:[BX]
  00cf:014a  MOV word ptr [BP + -0x18],AX
  00cf:014d  JMP 0x00cf:00c0
  00cf:0150  MOV AX,word ptr [BP + -0x16]
  00cf:0153  LES BX,[BP + -0x4]
  00cf:0156  ADD AX,word ptr ES:[BX + 0xa]
  00cf:015a  LES BX,[BP + 0x4]
  00cf:015d  CMP AX,word ptr ES:[BX + 0x33]
  00cf:0161  JNZ 0x00cf:0166
  00cf:0163  JMP 0x00cf:016f
  00cf:0166  MOV AX,0xfef5
  00cf:0169  MOV SP,BP
  00cf:016b  POP BP
  00cf:016c  RET 0x4
  00cf:016f  LES BX,[BP + -0x4]
  00cf:0172  LES BX,ES:[BX]
  00cf:0175  PUSH ES
  00cf:0176  PUSH BX
  00cf:0177  CALLF 0x01fa:0090
  00cf:017c  MOV word ptr [BP + -0x1a],AX
  00cf:017f  LES AX,[BP + -0x14]
  00cf:0182  PUSH ES
  00cf:0183  LES BX,[BP + -0x4]
  00cf:0186  MOV word ptr ES:[BX],AX
  00cf:0189  POP DX
  00cf:018a  MOV word ptr ES:[BX + 0x2],DX
  00cf:018e  LES BX,[BP + -0x4]
  00cf:0191  MOV AX,word ptr ES:[BX + 0xa]
  00cf:0195  LES BX,[BP + -0x4]
  00cf:0198  MOV word ptr ES:[BX + 0x6],AX
  00cf:019c  CMP word ptr [BP + -0x1a],0xffff
  00cf:01a1  JLE 0x00cf:01a6
  00cf:01a3  JMP 0x00cf:01af
  00cf:01a6  MOV AX,0xfef6
  00cf:01a9  MOV SP,BP
  00cf:01ab  POP BP
  00cf:01ac  RET 0x4
  00cf:01af  MOV AX,0x2
  00cf:01b2  MOV SP,BP
  00cf:01b4  POP BP
  00cf:01b5  RET 0x4

FUN_00cf_01b8:
  00cf:01b8  PUSH BP
  00cf:01b9  MOV BP,SP
  00cf:01bb  SUB SP,0x8
  00cf:01bf  LES BX,[BP + 0xc]
  00cf:01c2  LES AX,ES:[BX + 0x2e]
  00cf:01c6  MOV word ptr [BP + -0x4],AX
  00cf:01c9  MOV word ptr [BP + -0x2],ES
  00cf:01cc  LES BX,[BP + -0x4]
  00cf:01cf  MOV AX,word ptr ES:[BX + 0x2]
  00cf:01d3  OR AX,word ptr ES:[BX]
  00cf:01d6  MOV AL,0xff
  00cf:01d8  JZ 0x00cf:01db
  00cf:01da  INC AX
  00cf:01db  LES BX,[BP + -0x4]
  00cf:01de  CMP word ptr ES:[BX + 0x4],0x0
  00cf:01e3  MOV CL,0xff
  00cf:01e5  JZ 0x00cf:01e8
  00cf:01e7  INC CX
  00cf:01e8  OR AL,CL
  00cf:01ea  RCR AL,0x1
  00cf:01ec  JC 0x00cf:01f1
  00cf:01ee  JMP 0x00cf:027b
  00cf:01f1  LES BX,[BP + 0xc]
  00cf:01f4  CMP word ptr ES:[BX + 0x33],0x0
  00cf:01f9  JZ 0x00cf:01fe
  00cf:01fb  JMP 0x00cf:0207
  00cf:01fe  MOV AX,0xfeea
  00cf:0201  MOV SP,BP
  00cf:0203  POP BP
  00cf:0204  RET 0xc
  00cf:0207  LES BX,[BP + 0x8]
  00cf:020a  MOV AX,word ptr ES:[BX]
  00cf:020d  LES BX,[BP + 0xc]
  00cf:0210  CMP AX,word ptr ES:[BX + 0x33]
  00cf:0214  JA 0x00cf:0219
  00cf:0216  JMP 0x00cf:0222
  00cf:0219  MOV AX,0xfeeb
  00cf:021c  MOV SP,BP
  00cf:021e  POP BP
  00cf:021f  RET 0xc
  00cf:0222  LES BX,[BP + -0x4]
  00cf:0225  PUSH ES
  00cf:0226  PUSH BX
  00cf:0227  LES BX,[BP + 0xc]
  00cf:022a  MOV AX,word ptr ES:[BX + 0x33]
  00cf:022e  MOV DX,0x0
  00cf:0231  PUSH DX
  00cf:0232  PUSH AX
  00cf:0233  MOV AX,0x0
  00cf:0236  PUSH AX
  00cf:0237  CALLF 0x01fa:0087
  00cf:023c  CMP AX,0xffff
  00cf:0240  JLE 0x00cf:0245
  00cf:0242  JMP 0x00cf:024e
  00cf:0245  MOV AX,0xfef7
  00cf:0248  MOV SP,BP
  00cf:024a  POP BP
  00cf:024b  RET 0xc
  00cf:024e  LES BX,[BP + 0xc]
  00cf:0251  MOV AX,word ptr ES:[BX + 0x33]
  00cf:0255  LES BX,[BP + -0x4]
  00cf:0258  MOV word ptr ES:[BX + 0x4],AX
  00cf:025c  LES BX,[BP + 0xc]
  00cf:025f  MOV AX,word ptr ES:[BX + 0x33]
  00cf:0263  LES BX,[BP + -0x4]
  00cf:0266  MOV word ptr ES:[BX + 0x6],AX
  00cf:026a  LES BX,[BP + 0xc]
  00cf:026d  MOV AX,word ptr ES:[BX + 0x33]
  00cf:0271  LES BX,[BP + -0x4]
  00cf:0274  MOV word ptr ES:[BX + 0xa],AX
  00cf:0278  JMP 0x00cf:032c
  00cf:027b  MOV byte ptr [BP + -0x7],0x0
  00cf:027f  LES BX,[BP + 0x8]
  00cf:0282  MOV AX,word ptr ES:[BX]
  00cf:0285  LES BX,[BP + -0x4]
  00cf:0288  CMP AX,word ptr ES:[BX + 0xa]
  00cf:028c  JA 0x00cf:0291
  00cf:028e  JMP 0x00cf:0298
  00cf:0291  MOV byte ptr [BP + -0x7],0xff
  00cf:0295  JMP 0x00cf:02bf
  00cf:0298  LES BX,[BP + 0x8]
  00cf:029b  MOV AX,word ptr ES:[BX]
  00cf:029e  LES BX,[BP + -0x4]
  00cf:02a1  CMP AX,word ptr ES:[BX + 0x6]
  00cf:02a5  JA 0x00cf:02aa
  00cf:02a7  JMP 0x00cf:02bf
  00cf:02aa  LES BX,[BP + 0xc]
  00cf:02ad  PUSH ES
  00cf:02ae  PUSH BX
  00cf:02af  CALL 0x00cf:0002
  00cf:02b2  CMP AX,0xffff
  00cf:02b6  JLE 0x00cf:02bb
  00cf:02b8  JMP 0x00cf:02bf
  00cf:02bb  MOV byte ptr [BP + -0x7],0xff
  00cf:02bf  MOV AL,byte ptr [BP + -0x7]
  00cf:02c2  RCR AL,0x1
  00cf:02c4  JC 0x00cf:02c9
  00cf:02c6  JMP 0x00cf:032c
  00cf:02c9  LES BX,[BP + -0x4]
  00cf:02cc  MOV AX,word ptr ES:[BX + 0x2]
  00cf:02d0  OR AX,word ptr ES:[BX]
  00cf:02d3  JNZ 0x00cf:02d8
  00cf:02d5  JMP 0x00cf:02eb
  00cf:02d8  LES BX,[BP + -0x4]
  00cf:02db  LES BX,ES:[BX]
  00cf:02de  PUSH ES
  00cf:02df  PUSH BX
  00cf:02e0  CALLF 0x01fa:0090
  00cf:02e5  MOV word ptr [BP + -0x6],AX
  00cf:02e8  JMP 0x00cf:02f0
  00cf:02eb  MOV word ptr [BP + -0x6],0x2
  00cf:02f0  MOV AX,0x0
  00cf:02f3  MOV DX,AX
  00cf:02f5  LES BX,[BP + -0x4]
  00cf:02f8  MOV word ptr ES:[BX],AX
  00cf:02fb  MOV word ptr ES:[BX + 0x2],DX
  00cf:02ff  LES BX,[BP + -0x4]
  00cf:0302  MOV word ptr ES:[BX + 0x4],0x0
  00cf:0308  LES BX,[BP + 0xc]
  00cf:030b  MOV byte ptr ES:[BX + 0x32],0x0
  00cf:0310  CMP word ptr [BP + -0x6],0xffff
  00cf:0315  JLE 0x00cf:031a
  00cf:0317  JMP 0x00cf:0323
  00cf:031a  MOV AX,0xfef6
  00cf:031d  MOV SP,BP
  00cf:031f  POP BP
  00cf:0320  RET 0xc
  00cf:0323  MOV AX,0xfeeb
  00cf:0326  MOV SP,BP
  00cf:0328  POP BP
  00cf:0329  RET 0xc
  00cf:032c  LES BX,[BP + -0x4]
  00cf:032f  MOV AX,word ptr ES:[BX + 0x6]
  00cf:0333  LES BX,[BP + 0x8]
  00cf:0336  SUB AX,word ptr ES:[BX]
  00cf:0339  LES BX,[BP + 0x4]
  00cf:033c  MOV word ptr ES:[BX],AX
  00cf:033f  CMP AX,0x1
  00cf:0343  JZ 0x00cf:0348
  00cf:0345  JMP 0x00cf:035d
  00cf:0348  LES BX,[BP + 0x4]
  00cf:034b  MOV word ptr ES:[BX],0x0
  00cf:0350  LES BX,[BP + 0x8]
  00cf:0353  MOV AX,word ptr ES:[BX]
  00cf:0356  INC AX
  00cf:0357  LES BX,[BP + 0x8]
  00cf:035a  MOV word ptr ES:[BX],AX
  00cf:035d  LES BX,[BP + 0x4]
  00cf:0360  MOV AX,word ptr ES:[BX]
  00cf:0363  LES BX,[BP + -0x4]
  00cf:0366  MOV word ptr ES:[BX + 0x6],AX
  00cf:036a  LES BX,[BP + -0x4]
  00cf:036d  MOV AX,word ptr ES:[BX + 0xa]
  00cf:0371  LES BX,[BP + 0x8]
  00cf:0374  SUB AX,word ptr ES:[BX]
  00cf:0377  LES BX,[BP + -0x4]
  00cf:037a  MOV word ptr ES:[BX + 0xa],AX
  00cf:037e  MOV AX,0x2
  00cf:0381  MOV SP,BP
  00cf:0383  POP BP
  00cf:0384  RET 0xc

DSHOVR_18_DEC_84_0387:
  00cf:0387  PUSH DS
  00cf:0388  MOV DS,word ptr CS:[0x0]
  00cf:038d  PUSH BP
  00cf:038e  MOV BP,SP
  00cf:0390  SUB SP,0x32
  00cf:0394  LES BX,[BP + 0x12]
  00cf:0397  CMP byte ptr ES:[BX + 0x32],0x0
  00cf:039c  JZ 0x00cf:03a1
  00cf:039e  JMP 0x00cf:03ab
  00cf:03a1  MOV AX,0x2
  00cf:03a4  MOV SP,BP
  00cf:03a6  POP BP
  00cf:03a7  POP DS
  00cf:03a8  RETF 0xe
  00cf:03ab  MOV AX,word ptr [BP + 0xc]
  00cf:03ae  MUL word ptr [BP + 0xa]
  00cf:03b1  SHL AX,0x1
  00cf:03b3  ADD AX,0x15
  00cf:03b7  MOV word ptr [BP + -0x30],AX
  00cf:03ba  LES BX,[BP + 0x12]
  00cf:03bd  PUSH ES
  00cf:03be  PUSH BX
  00cf:03bf  LEA AX,[BP + -0x30]
  00cf:03c2  PUSH SS
  00cf:03c3  PUSH AX
  00cf:03c4  LEA AX,[BP + -0x2]
  00cf:03c7  PUSH SS
  00cf:03c8  PUSH AX
  00cf:03c9  CALL 0x00cf:01b8
  00cf:03cc  MOV word ptr [BP + -0x32],AX
  00cf:03cf  CMP word ptr [BP + -0x32],0xffff
  00cf:03d4  JLE 0x00cf:03d9
  00cf:03d6  JMP 0x00cf:0427
  00cf:03d9  LES BX,[BP + 0x12]
  00cf:03dc  MOV byte ptr ES:[BX + 0x32],0x0
  00cf:03e1  CMP word ptr [BP + -0x32],0xfeea
  00cf:03e6  MOV AL,0xff
  00cf:03e8  JZ 0x00cf:03eb
  00cf:03ea  INC AX
  00cf:03eb  CMP word ptr [BP + -0x32],0xfeeb
  00cf:03f0  MOV CL,0xff
  00cf:03f2  JZ 0x00cf:03f5
  00cf:03f4  INC CX
  00cf:03f5  OR AL,CL
  00cf:03f7  RCR AL,0x1
  00cf:03f9  JC 0x00cf:03fe
  00cf:03fb  JMP 0x00cf:040b
  00cf:03fe  MOV AX,0x2
  00cf:0401  MOV SP,BP
  00cf:0403  POP BP
  00cf:0404  POP DS
  00cf:0405  RETF 0xe
  00cf:040b  LES BX,[BP + 0x12]
  00cf:040e  LES BX,ES:[BX + 0x89]
  00cf:0413  PUSH ES
  00cf:0414  PUSH BX
  00cf:0415  PUSH word ptr [BP + -0x32]
  00cf:0418  CALLF 0x00c5:0615
  00cf:041d  MOV AX,word ptr [BP + -0x32]
  00cf:0420  MOV SP,BP
  00cf:0422  POP BP
  00cf:0423  POP DS
  00cf:0424  RETF 0xe
  00cf:0427  LES BX,[BP + 0x12]
  00cf:042a  LES AX,ES:[BX + 0x2e]
  00cf:042e  MOV word ptr [BP + -0x6],AX
  00cf:0431  MOV word ptr [BP + -0x4],ES
  00cf:0434  LES BX,[BP + -0x6]
  00cf:0437  LES BX,ES:[BX]
  00cf:043a  PUSH ES
  00cf:043b  PUSH BX
  00cf:043c  PUSH word ptr [BP + -0x2]
  00cf:043f  CALLF 0x01e2:0002
  00cf:0444  MOV word ptr [BP + -0xa],BX
  00cf:0447  MOV word ptr [BP + -0x8],ES
  00cf:044a  MOV AX,word ptr [BP + -0x30]
  00cf:044d  LES BX,[BP + -0xa]
  00cf:0450  MOV word ptr ES:[BX],AX
  00cf:0453  MOV AX,word ptr [BP + 0x8]
  00cf:0456  LES BX,[BP + -0xa]
  00cf:0459  MOV word ptr ES:[BX + 0x2],AX
  00cf:045d  LES BX,[BP + -0xa]
  00cf:0460  MOV byte ptr ES:[BX + 0xc],0xff
  00cf:0465  MOV AX,word ptr [BP + 0x10]
  00cf:0468  LES BX,[BP + 0x12]
  00cf:046b  SUB AX,word ptr ES:[BX + 0x2a]
  00cf:046f  LES BX,[BP + -0xa]
  00cf:0472  MOV word ptr ES:[BX + 0xd],AX
  00cf:0476  MOV AX,word ptr [BP + 0xe]
  00cf:0479  LES BX,[BP + 0x12]
  00cf:047c  SUB AX,word ptr ES:[BX + 0x2c]
  00cf:0480  LES BX,[BP + -0xa]
  00cf:0483  MOV word ptr ES:[BX + 0xf],AX
  00cf:0487  MOV AX,word ptr [BP + 0xa]
  00cf:048a  LES BX,[BP + -0xa]
  00cf:048d  MOV word ptr ES:[BX + 0x13],AX
  00cf:0491  MOV AX,word ptr [BP + 0xc]
  00cf:0494  LES BX,[BP + -0xa]
  00cf:0497  MOV word ptr ES:[BX + 0x11],AX
  00cf:049b  LES BX,[BP + -0xa]
  00cf:049e  MOV AX,word ptr ES:[BX + 0xd]
  00cf:04a2  LES BX,[BP + 0x12]
  00cf:04a5  XOR DX,DX
  00cf:04a7  DIV word ptr ES:[BX + 0x3d]
  00cf:04ab  LES BX,[BP + -0xa]
  00cf:04ae  MOV word ptr ES:[BX + 0x4],AX
  00cf:04b2  LES BX,[BP + -0xa]
  00cf:04b5  MOV AX,word ptr ES:[BX + 0xf]
  00cf:04b9  LES BX,[BP + 0x12]
  00cf:04bc  XOR DX,DX
  00cf:04be  DIV word ptr ES:[BX + 0x3d]
  00cf:04c2  LES BX,[BP + -0xa]
  00cf:04c5  MOV word ptr ES:[BX + 0x6],AX
  00cf:04c9  MOV AX,word ptr [BP + 0xc]
  00cf:04cc  LES BX,[BP + -0xa]
  00cf:04cf  ADD AX,word ptr ES:[BX + 0xd]
  00cf:04d3  DEC AX
  00cf:04d4  LES BX,[BP + 0x12]
  00cf:04d7  XOR DX,DX
  00cf:04d9  DIV word ptr ES:[BX + 0x3d]
  00cf:04dd  LES BX,[BP + -0xa]
  00cf:04e0  MOV word ptr ES:[BX + 0x8],AX
  00cf:04e4  MOV AX,word ptr [BP + 0xa]
  00cf:04e7  LES BX,[BP + -0xa]
  00cf:04ea  ADD AX,word ptr ES:[BX + 0xf]
  00cf:04ee  DEC AX
  00cf:04ef  LES BX,[BP + 0x12]
  00cf:04f2  XOR DX,DX
  00cf:04f4  DIV word ptr ES:[BX + 0x3d]
  00cf:04f8  LES BX,[BP + -0xa]
  00cf:04fb  MOV word ptr ES:[BX + 0xa],AX
  00cf:04ff  LES BX,[BP + 0x12]
  00cf:0502  MOV AL,byte ptr ES:[BX + 0x14]
  00cf:0506  MOV byte ptr [BP + -0x10],AL
  00cf:0509  LES BX,[BP + 0x12]
  00cf:050c  MOV AL,byte ptr ES:[BX + 0x15]
  00cf:0510  MOV byte ptr [BP + -0xf],AL
  00cf:0513  LES BX,[BP + -0xa]
  00cf:0516  LEA AX,[BX + 0xc]
  00cf:0519  MOV word ptr [BP + -0xe],AX
  00cf:051c  MOV word ptr [BP + -0xc],ES
  00cf:051f  LES BX,[BP + 0x12]
  00cf:0522  LES AX,ES:[BX + 0x10]
  00cf:0526  MOV word ptr [BP + -0x2e],AX
  00cf:0529  MOV word ptr [BP + -0x2c],ES
  00cf:052c  LES BX,[BP + -0x2e]
  00cf:052f  PUSH ES
  00cf:0530  PUSH BX
  00cf:0531  CALLF 0x01f8:0024
  00cf:0536  LEA AX,[BP + -0x2a]
  00cf:0539  PUSH SS
  00cf:053a  PUSH AX
  00cf:053b  CALLF 0x01f8:006c
  00cf:0540  MOV word ptr [BP + -0x32],AX
  00cf:0543  LES BX,[BP + -0x2e]
  00cf:0546  PUSH ES
  00cf:0547  PUSH BX
  00cf:0548  CALLF 0x01f8:001b
  00cf:054d  CMP word ptr [BP + -0x32],0xffff
  00cf:0552  JLE 0x00cf:0557
  00cf:0554  JMP 0x00cf:0561
  00cf:0557  MOV AX,0xfeed
  00cf:055a  MOV SP,BP
  00cf:055c  POP BP
  00cf:055d  POP DS
  00cf:055e  RETF 0xe
  00cf:0561  MOV AX,0x2
  00cf:0564  MOV SP,BP
  00cf:0566  POP BP
  00cf:0567  POP DS
  00cf:0568  RETF 0xe

DSHOVR_18_DEC_84_056b:
  00cf:056b  PUSH DS
  00cf:056c  MOV DS,word ptr CS:[0x0]
  00cf:0571  PUSH BP
  00cf:0572  MOV BP,SP
  00cf:0574  SUB SP,0x34
  00cf:0578  LES BX,[BP + 0xe]
  00cf:057b  LES AX,ES:[BX + 0x2e]
  00cf:057f  MOV word ptr [BP + -0x4],AX
  00cf:0582  MOV word ptr [BP + -0x2],ES
  00cf:0585  MOV DI,ES
  00cf:0587  OR DI,AX
  00cf:0589  JZ 0x00cf:058e
  00cf:058b  JMP 0x00cf:0598
  00cf:058e  MOV AX,0x2
  00cf:0591  MOV SP,BP
  00cf:0593  POP BP
  00cf:0594  POP DS
  00cf:0595  RETF 0xa
  00cf:0598  LES BX,[BP + -0x4]
  00cf:059b  LES AX,ES:[BX]
  00cf:059e  MOV word ptr [BP + -0x8],AX
  00cf:05a1  MOV word ptr [BP + -0x6],ES
  00cf:05a4  MOV DI,ES
  00cf:05a6  OR DI,AX
  00cf:05a8  MOV AL,0xff
  00cf:05aa  JZ 0x00cf:05ad
  00cf:05ac  INC AX
  00cf:05ad  CMP word ptr [BP + 0x8],0x0
  00cf:05b1  MOV CL,0xff
  00cf:05b3  JZ 0x00cf:05b6
  00cf:05b5  INC CX
  00cf:05b6  OR AL,CL
  00cf:05b8  LES BX,[BP + -0x4]
  00cf:05bb  MOV CX,word ptr ES:[BX + 0x4]
  00cf:05bf  LES BX,[BP + -0x4]
  00cf:05c2  CMP CX,word ptr ES:[BX + 0xa]
  00cf:05c6  MOV CL,0xff
  00cf:05c8  JZ 0x00cf:05cb
  00cf:05ca  INC CX
  00cf:05cb  OR AL,CL
  00cf:05cd  RCR AL,0x1
  00cf:05cf  JC 0x00cf:05d4
  00cf:05d1  JMP 0x00cf:05de
  00cf:05d4  MOV AX,0x2
  00cf:05d7  MOV SP,BP
  00cf:05d9  POP BP
  00cf:05da  POP DS
  00cf:05db  RETF 0xa
  00cf:05de  LES BX,[BP + -0x8]
  00cf:05e1  PUSH ES
  00cf:05e2  PUSH BX
  00cf:05e3  LES BX,[BP + -0x4]
  00cf:05e6  PUSH word ptr ES:[BX + 0x4]
  00cf:05ea  CALLF 0x01e2:0002
  00cf:05ef  MOV word ptr [BP + -0xc],BX
  00cf:05f2  MOV word ptr [BP + -0xa],ES
  00cf:05f5  LES BX,[BP + -0x8]
  00cf:05f8  PUSH ES
  00cf:05f9  PUSH BX
  00cf:05fa  LES BX,[BP + -0x4]
  00cf:05fd  PUSH word ptr ES:[BX + 0x6]
  00cf:0601  CALLF 0x01e2:0002
  00cf:0606  MOV word ptr [BP + -0x8],BX
  00cf:0609  MOV word ptr [BP + -0x6],ES
  00cf:060c  LES BX,[BP + 0xe]
  00cf:060f  MOV AL,byte ptr ES:[BX + 0x14]
  00cf:0613  MOV byte ptr [BP + -0x12],AL
  00cf:0616  LES BX,[BP + 0xe]
  00cf:0619  MOV AL,byte ptr ES:[BX + 0x15]
  00cf:061d  MOV byte ptr [BP + -0x11],AL
  00cf:0620  LES BX,[BP + -0x4]
  00cf:0623  MOV AX,word ptr ES:[BX + 0x4]
  00cf:0627  LES BX,[BP + -0x4]
  00cf:062a  SUB AX,word ptr ES:[BX + 0xa]
  00cf:062e  MOV word ptr [BP + -0x32],AX
  00cf:0631  CMP word ptr [BP + -0x32],0x0
  00cf:0635  MOV AL,0xff
  00cf:0637  JA 0x00cf:063a
  00cf:0639  INC AX
  00cf:063a  PUSH AX
  00cf:063b  LES AX,[BP + -0x8]
  00cf:063e  PUSH ES
  00cf:063f  LES DX,[BP + -0xc]
  00cf:0642  MOV DI,ES
  00cf:0644  POP SI
  00cf:0645  MOV CL,0x4
  00cf:0647  MOV BX,AX
  00cf:0649  SHR BX,CL
  00cf:064b  ADD SI,BX
  00cf:064d  MOV BX,DX
  00cf:064f  SHR BX,CL
  00cf:0651  ADD DI,BX
  00cf:0653  CMP SI,DI
  00cf:0655  JNZ 0x00cf:065e
  00cf:0657  AND AL,0xf
  00cf:0659  AND DL,0xf
  00cf:065c  CMP AL,DL
  00cf:065e  SBB AL,AL
  00cf:0660  POP CX
  00cf:0661  AND AL,CL
  00cf:0663  RCR AL,0x1
  00cf:0665  JC 0x00cf:066a
  00cf:0667  JMP 0x00cf:075c
  00cf:066a  LES BX,[BP + -0x8]
  00cf:066d  CMP word ptr ES:[BX],0x15
  00cf:0672  MOV AL,0xff
  00cf:0674  JA 0x00cf:0677
  00cf:0676  INC AX
  00cf:0677  LES BX,[BP + -0x8]
  00cf:067a  CMP word ptr ES:[BX + 0x2],0xffff
  00cf:0680  MOV CL,0xff
  00cf:0682  JNZ 0x00cf:0685
  00cf:0684  INC CX
  00cf:0685  AND AL,CL
  00cf:0687  LES BX,[BP + -0x8]
  00cf:068a  PUSH AX
  00cf:068b  MOV AX,word ptr ES:[BX + 0x2]
  00cf:068f  LES DI,[BP + 0xa]
  00cf:0692  MOV CX,word ptr [BP + 0x8]
  00cf:0695  CLD
  00cf:0696  MOV DX,CX
  00cf:0698  JCXZ 0x00cf:06a0
  00cf:069a  SCASW.REPNE ES:DI
  00cf:069c  JNZ 0x00cf:0696
  00cf:069e  SUB DX,CX
  00cf:06a0  DEC DX
  00cf:06a1  CMP DX,0xffff
  00cf:06a5  MOV AL,0xff
  00cf:06a7  JNZ 0x00cf:06aa
  00cf:06a9  INC AX
  00cf:06aa  POP CX
  00cf:06ab  AND AL,CL
  00cf:06ad  RCR AL,0x1
  00cf:06af  JC 0x00cf:06b4
  00cf:06b1  JMP 0x00cf:0743
  00cf:06b4  LES BX,[BP + -0x8]
  00cf:06b7  LEA AX,[BX + 0xc]
  00cf:06ba  MOV word ptr [BP + -0x10],AX
  00cf:06bd  MOV word ptr [BP + -0xe],ES
  00cf:06c0  LES BX,[BP + 0xe]
  00cf:06c3  LES AX,ES:[BX + 0x10]
  00cf:06c7  MOV word ptr [BP + -0x30],AX
  00cf:06ca  MOV word ptr [BP + -0x2e],ES
  00cf:06cd  LES BX,[BP + -0x30]
  00cf:06d0  PUSH ES
  00cf:06d1  PUSH BX
  00cf:06d2  CALLF 0x01f8:0024
  00cf:06d7  LEA AX,[BP + -0x2c]
  00cf:06da  PUSH SS
  00cf:06db  PUSH AX
  00cf:06dc  CALLF 0x01f8:0075
  00cf:06e1  MOV word ptr [BP + -0x34],AX
  00cf:06e4  LES BX,[BP + -0x30]
  00cf:06e7  PUSH ES
  00cf:06e8  PUSH BX
  00cf:06e9  CALLF 0x01f8:001b
  00cf:06ee  CMP word ptr [BP + -0x34],0xffff
  00cf:06f3  JLE 0x00cf:06f8
  00cf:06f5  JMP 0x00cf:0702
  00cf:06f8  MOV AX,0xfeec
  00cf:06fb  MOV SP,BP
  00cf:06fd  POP BP
  00cf:06fe  POP DS
  00cf:06ff  RETF 0xa
  00cf:0702  LES BX,[BP + -0x8]
  00cf:0705  MOV word ptr ES:[BX + 0x2],0xffff
  00cf:070b  LES BX,[BP + -0x4]
  00cf:070e  MOV AX,word ptr ES:[BX + 0xa]
  00cf:0712  LES BX,[BP + -0x8]
  00cf:0715  ADD AX,word ptr ES:[BX]
  00cf:0718  LES BX,[BP + -0x4]
  00cf:071b  MOV word ptr ES:[BX + 0xa],AX
  00cf:071f  LES BX,[BP + -0x8]
  00cf:0722  MOV AX,word ptr ES:[BX]
  00cf:0725  CMP AX,word ptr [BP + -0x32]
  00cf:0728  JA 0x00cf:072d
  00cf:072a  JMP 0x00cf:0737
  00cf:072d  MOV AX,0xfef5
  00cf:0730  MOV SP,BP
  00cf:0732  POP BP
  00cf:0733  POP DS
  00cf:0734  RETF 0xa
  00cf:0737  MOV AX,word ptr [BP + -0x32]
  00cf:073a  LES BX,[BP + -0x8]
  00cf:073d  SUB AX,word ptr ES:[BX]
  00cf:0740  MOV word ptr [BP + -0x32],AX
  00cf:0743  LES BX,[BP + -0x8]
  00cf:0746  PUSH ES
  00cf:0747  PUSH BX
  00cf:0748  LES BX,[BP + -0x8]
  00cf:074b  PUSH word ptr ES:[BX]
  00cf:074e  CALLF 0x01e2:0002
  00cf:0753  MOV word ptr [BP + -0x8],BX
  00cf:0756  MOV word ptr [BP + -0x6],ES
  00cf:0759  JMP 0x00cf:0631
  00cf:075c  MOV AX,0x2
  00cf:075f  MOV SP,BP
  00cf:0761  POP BP
  00cf:0762  POP DS
  00cf:0763  RETF 0xa

DSHOVR_18_DEC_84_0766:
  00cf:0766  PUSH DS
  00cf:0767  MOV DS,word ptr CS:[0x0]
  00cf:076c  PUSH BP
  00cf:076d  MOV BP,SP
  00cf:076f  PUSH CX
  00cf:0770  PUSH CX
  00cf:0771  LES BX,[BP + 0x8]
  00cf:0774  LES AX,ES:[BX + 0x2e]
  00cf:0778  MOV word ptr [BP + -0x4],AX
  00cf:077b  MOV word ptr [BP + -0x2],ES
  00cf:077e  LES BX,[BP + -0x4]
  00cf:0781  MOV AX,word ptr ES:[BX + 0x2]
  00cf:0785  OR AX,word ptr ES:[BX]
  00cf:0788  MOV AL,0xff
  00cf:078a  JZ 0x00cf:078d
  00cf:078c  INC AX
  00cf:078d  LES BX,[BP + -0x4]
  00cf:0790  CMP word ptr ES:[BX + 0x4],0x0
  00cf:0795  MOV CL,0xff
  00cf:0797  JZ 0x00cf:079a
  00cf:0799  INC CX
  00cf:079a  OR AL,CL
  00cf:079c  RCR AL,0x1
  00cf:079e  JC 0x00cf:07a3
  00cf:07a0  JMP 0x00cf:07aa
  00cf:07a3  MOV SP,BP
  00cf:07a5  POP BP
  00cf:07a6  POP DS
  00cf:07a7  RETF 0x4
  00cf:07aa  LES BX,[BP + 0x8]
  00cf:07ad  MOV AX,word ptr ES:[BX + 0x33]
  00cf:07b1  LES BX,[BP + -0x4]
  00cf:07b4  MOV word ptr ES:[BX + 0x4],AX
  00cf:07b8  LES BX,[BP + 0x8]
  00cf:07bb  MOV AX,word ptr ES:[BX + 0x33]
  00cf:07bf  LES BX,[BP + -0x4]
  00cf:07c2  MOV word ptr ES:[BX + 0x6],AX
  00cf:07c6  LES BX,[BP + 0x8]
  00cf:07c9  MOV AX,word ptr ES:[BX + 0x33]
  00cf:07cd  LES BX,[BP + -0x4]
  00cf:07d0  MOV word ptr ES:[BX + 0xa],AX
  00cf:07d4  MOV SP,BP
  00cf:07d6  POP BP
  00cf:07d7  POP DS
  00cf:07d8  RETF 0x4
