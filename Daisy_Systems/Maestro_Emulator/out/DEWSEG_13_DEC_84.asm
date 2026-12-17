
caseD_4a:
  00b3:0002  PUSH BP
  00b3:0003  MOV BP,SP
  00b3:0005  SUB SP,0x22
  00b3:0008  LES BX,[BP + 0xc]
  00b3:000b  PUSH ES
  00b3:000c  PUSH BX
  00b3:000d  LEA AX,[BP + -0x1a]
  00b3:0010  PUSH SS
  00b3:0011  PUSH AX
  00b3:0012  LEA AX,[BP + -0xe]
  00b3:0015  PUSH SS
  00b3:0016  PUSH AX
  00b3:0017  LEA AX,[BP + -0xc]
  00b3:001a  PUSH SS
  00b3:001b  PUSH AX
  00b3:001c  CALLF 0x00af:0587
  00b3:0021  MOV word ptr [BP + -0x16],AX
  00b3:0024  CMP AX,-0x1
  00b3:0027  JLE 0x00b3:005d
  00b3:0029  LES BX,[BP + 0x8]
  00b3:002c  PUSH ES
  00b3:002d  PUSH BX
  00b3:002e  LEA AX,[BP + -0x1e]
  00b3:0031  PUSH SS
  00b3:0032  PUSH AX
  00b3:0033  LEA AX,[BP + -0x10]
  00b3:0036  PUSH SS
  00b3:0037  PUSH AX
  00b3:0038  LEA AX,[BP + -0xc]
  00b3:003b  PUSH SS
  00b3:003c  PUSH AX
  00b3:003d  CALLF 0x00af:0587
  00b3:0042  MOV word ptr [BP + -0x16],AX
  00b3:0045  CMP AX,-0x1
  00b3:0048  JLE 0x00b3:005d
  00b3:004a  MOV AX,word ptr [BP + -0x1a]
  00b3:004d  CMP AX,word ptr [BP + -0x1e]
  00b3:0050  JNZ 0x00b3:005a
  00b3:0052  MOV AX,word ptr [BP + -0x18]
  00b3:0055  CMP AX,word ptr [BP + -0x1c]
  00b3:0058  JZ 0x00b3:0060
  00b3:005a  MOV AX,0xfe09
  00b3:005d  JMP 0x00b3:0178
  00b3:0060  LES BX,[BP + 0xc]
  00b3:0063  PUSH ES
  00b3:0064  PUSH BX
  00b3:0065  MOV AX,0x12
  00b3:0068  PUSH AX
  00b3:0069  CALLF 0x01e2:0002
  00b3:006e  MOV word ptr [BP + -0x4],BX
  00b3:0071  MOV word ptr [BP + -0x2],ES
  00b3:0074  LES BX,[BP + 0x8]
  00b3:0077  PUSH ES
  00b3:0078  PUSH BX
  00b3:0079  MOV AX,0x12
  00b3:007c  PUSH AX
  00b3:007d  CALLF 0x01e2:0002
  00b3:0082  MOV word ptr [BP + -0x8],BX
  00b3:0085  MOV word ptr [BP + -0x6],ES
  00b3:0088  MOV AX,word ptr [BP + -0x1a]
  00b3:008b  LES BX,[BP + 0x4]
  00b3:008e  MOV word ptr ES:[BX],AX
  00b3:0091  MOV AX,word ptr [BP + -0x18]
  00b3:0094  LES BX,[BP + 0x4]
  00b3:0097  MOV word ptr ES:[BX + 0x2],AX
  00b3:009b  MOV byte ptr [BP + -0x1f],0x0
  00b3:009f  MOV byte ptr [BP + -0x20],0x1
  00b3:00a3  MOV AX,word ptr [BP + -0xe]
  00b3:00a6  OR AX,AX
  00b3:00a8  JZ 0x00b3:00af
  00b3:00aa  MOV CX,word ptr [BP + -0x10]
  00b3:00ad  OR CX,CX
  00b3:00af  JNZ 0x00b3:00b4
  00b3:00b1  JMP 0x00b3:0175
  00b3:00b4  CMP byte ptr [BP + -0x1f],0x0
  00b3:00b8  JZ 0x00b3:00bd
  00b3:00ba  JMP 0x00b3:0175
  00b3:00bd  DEC AX
  00b3:00be  MOV word ptr [BP + -0xe],AX
  00b3:00c1  DEC CX
  00b3:00c2  MOV word ptr [BP + -0x10],CX
  00b3:00c5  SHL AX,0x1
  00b3:00c7  SHL AX,0x1
  00b3:00c9  MOV SI,AX
  00b3:00cb  LES BX,[BP + -0x4]
  00b3:00ce  MOV AL,byte ptr ES:[BX + SI]
  00b3:00d1  MOV byte ptr [BP + -0x21],AL
  00b3:00d4  SHL CX,0x1
  00b3:00d6  SHL CX,0x1
  00b3:00d8  MOV SI,CX
  00b3:00da  LES BX,[BP + -0x8]
  00b3:00dd  CMP AL,byte ptr ES:[BX + SI]
  00b3:00e0  JZ 0x00b3:00e5
  00b3:00e2  JMP 0x00b3:016e
  00b3:00e5  CMP AL,0x3
  00b3:00e7  JBE 0x00b3:00ef
  00b3:00e9  MOV AX,0xfeda
  00b3:00ec  JMP 0x00b3:0178
  00b3:00ef  MOV SI,word ptr [BP + -0xe]
  00b3:00f2  SHL SI,0x1
  00b3:00f4  SHL SI,0x1
  00b3:00f6  LES BX,[BP + -0x4]
  00b3:00f9  MOV AX,word ptr ES:[BX + SI + 0x1]
  00b3:00fd  MOV word ptr [BP + -0x12],AX
  00b3:0100  MOV SI,word ptr [BP + -0x10]
  00b3:0103  SHL SI,0x1
  00b3:0105  SHL SI,0x1
  00b3:0107  LES BX,[BP + -0x8]
  00b3:010a  MOV CX,word ptr ES:[BX + SI + 0x1]
  00b3:010e  MOV word ptr [BP + -0x14],CX
  00b3:0111  CMP AX,CX
  00b3:0113  JZ 0x00b3:0120
  00b3:0115  CMP AX,CX
  00b3:0117  JBE 0x00b3:011c
  00b3:0119  MOV word ptr [BP + -0x12],CX
  00b3:011c  MOV byte ptr [BP + -0x1f],0xff
  00b3:0120  MOV AL,byte ptr [BP + -0x20]
  00b3:0123  MOV AH,0x0
  00b3:0125  SUB word ptr [BP + -0x12],AX
  00b3:0128  MOV byte ptr [BP + -0x20],0x0
  00b3:012c  MOV BL,byte ptr [BP + -0x21]
  00b3:012f  MOV BH,0x0
  00b3:0131  SHL BX,0x1
  00b3:0133  JMP word ptr CS:[BX + 0x138]
  00b3:0140  LES BX,[BP + 0x4]
  00b3:0143  MOV AX,word ptr [BP + -0x12]
  00b3:0146  SUB word ptr ES:[BX],AX
  00b3:0149  JMP 0x00b3:0172
  00b3:014b  LES BX,[BP + 0x4]
  00b3:014e  MOV AX,word ptr [BP + -0x12]
  00b3:0151  ADD word ptr ES:[BX],AX
  00b3:0154  JMP 0x00b3:0172
  00b3:0156  LES BX,[BP + 0x4]
  00b3:0159  MOV AX,word ptr [BP + -0x12]
  00b3:015c  SUB word ptr ES:[BX + 0x2],AX
  00b3:0160  JMP 0x00b3:0172
  00b3:0162  LES BX,[BP + 0x4]
  00b3:0165  MOV AX,word ptr [BP + -0x12]
  00b3:0168  ADD word ptr ES:[BX + 0x2],AX
  00b3:016c  JMP 0x00b3:0172
  00b3:016e  MOV byte ptr [BP + -0x1f],0xff
  00b3:0172  JMP 0x00b3:00a3
  00b3:0175  MOV AX,0x2
  00b3:0178  MOV SP,BP
  00b3:017a  POP BP
  00b3:017b  RET 0xc

FUN_00b3_017e:
  00b3:017e  PUSH BP
  00b3:017f  MOV BP,SP
  00b3:0181  SUB SP,0xe
  00b3:0184  LES BX,[BP + 0x4]
  00b3:0187  CMP byte ptr ES:[BX + 0x11],0xff
  00b3:018c  JNZ 0x00b3:01ce
  00b3:018e  LES AX,ES:[BX]
  00b3:0191  MOV word ptr [BP + -0x4],AX
  00b3:0194  MOV word ptr [BP + -0x2],ES
  00b3:0197  MOV BX,AX
  00b3:0199  MOV CX,word ptr ES:[BX + 0xa]
  00b3:019d  MOV word ptr [BP + -0xa],CX
  00b3:01a0  MOV AX,word ptr ES:[BX + 0xc]
  00b3:01a4  MOV word ptr [BP + -0x8],AX
  00b3:01a7  MOV word ptr [BP + -0xe],CX
  00b3:01aa  MOV word ptr [BP + -0xc],AX
  00b3:01ad  LES BX,[BP + 0x8]
  00b3:01b0  PUSH ES
  00b3:01b1  PUSH BX
  00b3:01b2  LES BX,[BP + 0x4]
  00b3:01b5  PUSH ES
  00b3:01b6  PUSH BX
  00b3:01b7  LEA AX,[BP + -0xe]
  00b3:01ba  PUSH SS
  00b3:01bb  PUSH AX
  00b3:01bc  LEA AX,[BP + -0xa]
  00b3:01bf  PUSH SS
  00b3:01c0  PUSH AX
  00b3:01c1  CALLF 0x00af:0757
  00b3:01c6  MOV word ptr [BP + -0x6],AX
  00b3:01c9  CMP AX,-0x1
  00b3:01cc  JLE 0x00b3:01d1
  00b3:01ce  MOV AX,0x2
  00b3:01d1  MOV SP,BP
  00b3:01d3  POP BP
  00b3:01d4  RET 0x8

FUN_00b3_01d7:
  00b3:01d7  PUSH BP
  00b3:01d8  MOV BP,SP
  00b3:01da  SUB SP,0xc
  00b3:01dd  LES BX,[BP + 0x4]
  00b3:01e0  LES AX,ES:[BX]
  00b3:01e3  MOV word ptr [BP + -0x4],AX
  00b3:01e6  MOV word ptr [BP + -0x2],ES
  00b3:01e9  PUSH ES
  00b3:01ea  PUSH AX
  00b3:01eb  MOV AX,0xe
  00b3:01ee  PUSH AX
  00b3:01ef  CALLF 0x01e2:0002
  00b3:01f4  MOV word ptr [BP + -0x8],BX
  00b3:01f7  MOV word ptr [BP + -0x6],ES
  00b3:01fa  PUSH ES
  00b3:01fb  PUSH BX
  00b3:01fc  MOV AX,0x4
  00b3:01ff  PUSH AX
  00b3:0200  CALLF 0x01e2:0002
  00b3:0205  MOV word ptr [BP + -0xc],BX
  00b3:0208  MOV word ptr [BP + -0xa],ES
  00b3:020b  MOV byte ptr ES:[BX],0x4
  00b3:020f  LES BX,[BP + -0x8]
  00b3:0212  MOV word ptr ES:[BX + 0x1],0x5
  00b3:0218  LES BX,[BP + -0x8]
  00b3:021b  MOV AX,word ptr ES:[BX + 0x1]
  00b3:021f  ADD AX,0xe
  00b3:0222  LES BX,[BP + -0x4]
  00b3:0225  MOV word ptr ES:[BX + 0x1],AX
  00b3:0229  MOV AL,0x0
  00b3:022b  LES BX,[BP + 0x4]
  00b3:022e  MOV byte ptr ES:[BX + 0x11],AL
  00b3:0232  LES BX,[BP + 0x4]
  00b3:0235  MOV byte ptr ES:[BX + 0x13],AL
  00b3:0239  MOV SP,BP
  00b3:023b  POP BP
  00b3:023c  RET 0x4

FUN_00b3_023f:
  00b3:023f  PUSH BP
  00b3:0240  MOV BP,SP
  00b3:0242  LES SI,[BP + 0x8]
  00b3:0245  PUSH ES
  00b3:0246  LES DI,[BP + 0xc]
  00b3:0249  MOV CX,0x48
  00b3:024c  PUSH DS
  00b3:024d  MOV DS,word ptr [BP + -0x2]
  00b3:0250  CLD
  00b3:0251  MOVSB.REP ES:DI,SI
  00b3:0253  POP DS
  00b3:0254  POP CX
  00b3:0255  LES AX,[BP + 0x4]
  00b3:0258  PUSH ES
  00b3:0259  LES BX,[BP + 0xc]
  00b3:025c  MOV word ptr ES:[BX],AX
  00b3:025f  POP DX
  00b3:0260  MOV word ptr ES:[BX + 0x2],DX
  00b3:0264  LES BX,[BP + 0xc]
  00b3:0267  MOV byte ptr ES:[BX + 0x13],0x0
  00b3:026c  LES BX,[BP + 0x4]
  00b3:026f  PUSH ES
  00b3:0270  PUSH BX
  00b3:0271  MOV AX,0x12
  00b3:0274  PUSH AX
  00b3:0275  CALLF 0x01e2:0002
  00b3:027a  MOV word ptr [BP + 0x4],BX
  00b3:027d  MOV word ptr [BP + 0x6],ES
  00b3:0280  CMP byte ptr ES:[BX],0x4
  00b3:0284  JNZ 0x00b3:0290
  00b3:0286  LES BX,[BP + 0xc]
  00b3:0289  MOV byte ptr ES:[BX + 0x11],0x0
  00b3:028e  JMP 0x00b3:0298
  00b3:0290  LES BX,[BP + 0xc]
  00b3:0293  MOV byte ptr ES:[BX + 0x11],0xff
  00b3:0298  POP BP
  00b3:0299  RET 0xc

FUN_00b3_029c:
  00b3:029c  PUSH BP
  00b3:029d  MOV BP,SP
  00b3:029f  SUB SP,0x20
  00b3:02a2  LES BX,[BP + 0x8]
  00b3:02a5  LES BX,ES:[BX]
  00b3:02a8  MOV word ptr [BP + -0x4],BX
  00b3:02ab  MOV word ptr [BP + -0x2],ES
  00b3:02ae  LES SI,[BP + 0x4]
  00b3:02b1  LES BX,ES:[SI]
  00b3:02b4  MOV word ptr [BP + -0x8],BX
  00b3:02b7  MOV word ptr [BP + -0x6],ES
  00b3:02ba  LES SI,[BP + -0x4]
  00b3:02bd  MOV AX,word ptr ES:[SI + 0xa]
  00b3:02c1  MOV word ptr [BP + -0x14],AX
  00b3:02c4  MOV AX,word ptr ES:[SI + 0xc]
  00b3:02c8  MOV word ptr [BP + -0x12],AX
  00b3:02cb  LES BX,[BP + -0x8]
  00b3:02ce  MOV AX,word ptr ES:[BX + 0xa]
  00b3:02d2  MOV word ptr [BP + -0x18],AX
  00b3:02d5  MOV AX,word ptr ES:[BX + 0xc]
  00b3:02d9  MOV word ptr [BP + -0x16],AX
  00b3:02dc  LES BX,[BP + -0x4]
  00b3:02df  PUSH ES
  00b3:02e0  PUSH BX
  00b3:02e1  LEA AX,[BP + -0x1c]
  00b3:02e4  PUSH SS
  00b3:02e5  PUSH AX
  00b3:02e6  LEA AX,[BP + -0xc]
  00b3:02e9  PUSH SS
  00b3:02ea  PUSH AX
  00b3:02eb  LEA AX,[BP + -0x10]
  00b3:02ee  PUSH SS
  00b3:02ef  PUSH AX
  00b3:02f0  CALLF 0x00af:0587
  00b3:02f5  MOV word ptr [BP + -0xa],AX
  00b3:02f8  CMP AX,-0x1
  00b3:02fb  JLE 0x00b3:031c
  00b3:02fd  LES BX,[BP + -0x8]
  00b3:0300  PUSH ES
  00b3:0301  PUSH BX
  00b3:0302  LEA AX,[BP + -0x20]
  00b3:0305  PUSH SS
  00b3:0306  PUSH AX
  00b3:0307  LEA AX,[BP + -0xc]
  00b3:030a  PUSH SS
  00b3:030b  PUSH AX
  00b3:030c  LEA AX,[BP + -0x10]
  00b3:030f  PUSH SS
  00b3:0310  PUSH AX
  00b3:0311  CALLF 0x00af:0587
  00b3:0316  MOV word ptr [BP + -0xa],AX
  00b3:0319  CMP AX,-0x1
  00b3:031c  JG 0x00b3:0321
  00b3:031e  JMP 0x00b3:03f8
  00b3:0321  MOV AX,word ptr [BP + -0x1c]
  00b3:0324  CMP AX,word ptr [BP + -0x20]
  00b3:0327  JNZ 0x00b3:0331
  00b3:0329  MOV AX,word ptr [BP + -0x1a]
  00b3:032c  CMP AX,word ptr [BP + -0x1e]
  00b3:032f  JZ 0x00b3:0390
  00b3:0331  MOV AX,word ptr [BP + -0x1c]
  00b3:0334  MOV word ptr [BP + -0x20],AX
  00b3:0337  MOV CX,word ptr [BP + -0x1a]
  00b3:033a  MOV word ptr [BP + -0x1e],CX
  00b3:033d  CMP word ptr [BP + -0x18],AX
  00b3:0340  JNZ 0x00b3:03b5
  00b3:0342  CMP word ptr [BP + -0x16],CX
  00b3:0345  JMP 0x00b3:0386
  00b3:0347  MOV AX,word ptr [BP + -0x1c]
  00b3:034a  CMP AX,word ptr [BP + -0x20]
  00b3:034d  JNZ 0x00b3:035a
  00b3:034f  MOV AX,word ptr [BP + -0x1a]
  00b3:0352  CMP AX,word ptr [BP + -0x1e]
  00b3:0355  JNZ 0x00b3:035a
  00b3:0357  JMP 0x00b3:03f5
  00b3:035a  MOV AX,word ptr [BP + -0x20]
  00b3:035d  MOV word ptr [BP + -0x1c],AX
  00b3:0360  MOV CX,word ptr [BP + -0x1e]
  00b3:0363  MOV word ptr [BP + -0x1a],CX
  00b3:0366  CMP word ptr [BP + -0x14],AX
  00b3:0369  JNZ 0x00b3:0392
  00b3:036b  CMP word ptr [BP + -0x12],CX
  00b3:036e  JNZ 0x00b3:0392
  00b3:0370  LES BX,[BP + 0x8]
  00b3:0373  PUSH ES
  00b3:0374  PUSH BX
  00b3:0375  CALL 0x00b3:01d7
  00b3:0378  MOV AX,word ptr [BP + -0x18]
  00b3:037b  CMP AX,word ptr [BP + -0x20]
  00b3:037e  JNZ 0x00b3:03b5
  00b3:0380  MOV AX,word ptr [BP + -0x16]
  00b3:0383  CMP AX,word ptr [BP + -0x1e]
  00b3:0386  JNZ 0x00b3:03b5
  00b3:0388  LES BX,[BP + 0x4]
  00b3:038b  PUSH ES
  00b3:038c  PUSH BX
  00b3:038d  CALL 0x00b3:01d7
  00b3:0390  JMP 0x00b3:03d6
  00b3:0392  LES BX,[BP + 0xc]
  00b3:0395  PUSH ES
  00b3:0396  PUSH BX
  00b3:0397  LES BX,[BP + 0x8]
  00b3:039a  PUSH ES
  00b3:039b  PUSH BX
  00b3:039c  LEA AX,[BP + -0x1c]
  00b3:039f  PUSH SS
  00b3:03a0  PUSH AX
  00b3:03a1  LEA AX,[BP + -0x14]
  00b3:03a4  PUSH SS
  00b3:03a5  PUSH AX
  00b3:03a6  CALLF 0x00af:0757
  00b3:03ab  MOV word ptr [BP + -0xa],AX
  00b3:03ae  CMP AX,-0x1
  00b3:03b1  JG 0x00b3:0378
  00b3:03b3  JMP 0x00b3:03f8
  00b3:03b5  LES BX,[BP + 0xc]
  00b3:03b8  PUSH ES
  00b3:03b9  PUSH BX
  00b3:03ba  LES BX,[BP + 0x4]
  00b3:03bd  PUSH ES
  00b3:03be  PUSH BX
  00b3:03bf  LEA AX,[BP + -0x20]
  00b3:03c2  PUSH SS
  00b3:03c3  PUSH AX
  00b3:03c4  LEA AX,[BP + -0x18]
  00b3:03c7  PUSH SS
  00b3:03c8  PUSH AX
  00b3:03c9  CALLF 0x00af:0757
  00b3:03ce  MOV word ptr [BP + -0xa],AX
  00b3:03d1  CMP AX,-0x1
  00b3:03d4  JLE 0x00b3:03f8
  00b3:03d6  LES BX,[BP + -0x4]
  00b3:03d9  PUSH ES
  00b3:03da  PUSH BX
  00b3:03db  LES BX,[BP + -0x8]
  00b3:03de  PUSH ES
  00b3:03df  PUSH BX
  00b3:03e0  LEA AX,[BP + -0x20]
  00b3:03e3  PUSH SS
  00b3:03e4  PUSH AX
  00b3:03e5  CALL 0x00b3:0002
  00b3:03e8  MOV word ptr [BP + -0xa],AX
  00b3:03eb  CMP AX,-0x1
  00b3:03ee  JLE 0x00b3:03f3
  00b3:03f0  JMP 0x00b3:0347
  00b3:03f3  JMP 0x00b3:03f8
  00b3:03f5  MOV AX,0x2
  00b3:03f8  MOV SP,BP
  00b3:03fa  POP BP
  00b3:03fb  RET 0xc

DEWSEG_13_DEC_84_03fe:
  00b3:03fe  PUSH DS
  00b3:03ff  MOV DS,word ptr CS:[0x0]
  00b3:0404  PUSH BP
  00b3:0405  MOV BP,SP
  00b3:0407  SUB SP,0x56
  00b3:040a  LES BX,[BP + 0x8]
  00b3:040d  CMP byte ptr ES:[BX + 0x2c],0xff
  00b3:0412  JNZ 0x00b3:0468
  00b3:0414  LEA AX,[BP + -0x4e]
  00b3:0417  PUSH SS
  00b3:0418  PUSH AX
  00b3:0419  PUSH ES
  00b3:041a  PUSH BX
  00b3:041b  LES DI,ES:[BX + 0x38]
  00b3:041f  PUSH ES
  00b3:0420  PUSH DI
  00b3:0421  CALL 0x00b3:023f
  00b3:0424  LES BX,[BP + 0xc]
  00b3:0427  PUSH ES
  00b3:0428  PUSH BX
  00b3:0429  LES BX,[BP + 0x8]
  00b3:042c  PUSH ES
  00b3:042d  PUSH BX
  00b3:042e  CALL 0x00b3:017e
  00b3:0431  MOV word ptr [BP + -0x6],AX
  00b3:0434  CMP AX,-0x1
  00b3:0437  JLE 0x00b3:0451
  00b3:0439  LES BX,[BP + 0xc]
  00b3:043c  PUSH ES
  00b3:043d  PUSH BX
  00b3:043e  LES BX,[BP + 0x8]
  00b3:0441  PUSH ES
  00b3:0442  PUSH BX
  00b3:0443  LEA AX,[BP + -0x4e]
  00b3:0446  PUSH SS
  00b3:0447  PUSH AX
  00b3:0448  CALL 0x00b3:029c
  00b3:044b  MOV word ptr [BP + -0x6],AX
  00b3:044e  CMP AX,-0x1
  00b3:0451  JLE 0x00b3:04c9
  00b3:0453  LES BX,[BP + 0xc]
  00b3:0456  PUSH ES
  00b3:0457  PUSH BX
  00b3:0458  LES BX,[BP + 0x8]
  00b3:045b  PUSH ES
  00b3:045c  PUSH BX
  00b3:045d  CALL 0x00b3:017e
  00b3:0460  MOV word ptr [BP + -0x6],AX
  00b3:0463  CMP AX,-0x1
  00b3:0466  JLE 0x00b3:04c9
  00b3:0468  LES BX,[BP + 0x8]
  00b3:046b  CMP byte ptr ES:[BX + 0x2d],0xff
  00b3:0470  JNZ 0x00b3:04c6
  00b3:0472  LEA AX,[BP + -0x4e]
  00b3:0475  PUSH SS
  00b3:0476  PUSH AX
  00b3:0477  PUSH ES
  00b3:0478  PUSH BX
  00b3:0479  LES DI,ES:[BX + 0x3c]
  00b3:047d  PUSH ES
  00b3:047e  PUSH DI
  00b3:047f  CALL 0x00b3:023f
  00b3:0482  LES BX,[BP + 0xc]
  00b3:0485  PUSH ES
  00b3:0486  PUSH BX
  00b3:0487  LEA AX,[BP + -0x4e]
  00b3:048a  PUSH SS
  00b3:048b  PUSH AX
  00b3:048c  CALL 0x00b3:017e
  00b3:048f  MOV word ptr [BP + -0x6],AX
  00b3:0492  CMP AX,-0x1
  00b3:0495  JLE 0x00b3:04c9
  00b3:0497  LES BX,[BP + 0xc]
  00b3:049a  PUSH ES
  00b3:049b  PUSH BX
  00b3:049c  LES BX,[BP + 0x8]
  00b3:049f  PUSH ES
  00b3:04a0  PUSH BX
  00b3:04a1  LEA AX,[BP + -0x4e]
  00b3:04a4  PUSH SS
  00b3:04a5  PUSH AX
  00b3:04a6  CALL 0x00b3:029c
  00b3:04a9  MOV word ptr [BP + -0x6],AX
  00b3:04ac  CMP AX,-0x1
  00b3:04af  JLE 0x00b3:04c9
  00b3:04b1  LES BX,[BP + 0xc]
  00b3:04b4  PUSH ES
  00b3:04b5  PUSH BX
  00b3:04b6  LEA AX,[BP + -0x4e]
  00b3:04b9  PUSH SS
  00b3:04ba  PUSH AX
  00b3:04bb  CALL 0x00b3:017e
  00b3:04be  MOV word ptr [BP + -0x6],AX
  00b3:04c1  CMP AX,-0x1
  00b3:04c4  JLE 0x00b3:04c9
  00b3:04c6  MOV AX,0x2
  00b3:04c9  MOV SP,BP
  00b3:04cb  POP BP
  00b3:04cc  POP DS
  00b3:04cd  RETF 0x8

FUN_00b3_04d0:
  00b3:04d0  PUSH BP
  00b3:04d1  MOV BP,SP
  00b3:04d3  SUB SP,0xa
  00b3:04d6  LES BX,[BP + 0xa]
  00b3:04d9  LES AX,ES:[BX + 0x20]
  00b3:04dd  MOV word ptr [BP + -0x4],AX
  00b3:04e0  MOV word ptr [BP + -0x2],ES
  00b3:04e3  PUSH ES
  00b3:04e4  PUSH AX
  00b3:04e5  MOV BX,AX
  00b3:04e7  PUSH word ptr ES:[BX + 0x1]
  00b3:04eb  CALLF 0x01e2:0002
  00b3:04f0  MOV SI,BX
  00b3:04f2  PUSH ES
  00b3:04f3  LES DI,[BP + 0xa]
  00b3:04f6  MOV CX,0x48
  00b3:04f9  PUSH DS
  00b3:04fa  MOV DS,word ptr [BP + -0xc]
  00b3:04fd  CLD
  00b3:04fe  MOVSB.REP ES:DI,SI
  00b3:0500  POP DS
  00b3:0501  POP CX
  00b3:0502  LES BX,[BP + 0xa]
  00b3:0505  LES BX,ES:[BX]
  00b3:0508  MOV word ptr [BP + -0x8],BX
  00b3:050b  MOV word ptr [BP + -0x6],ES
  00b3:050e  MOV AX,word ptr ES:[BX + 0xa]
  00b3:0512  LES BX,[BP + 0x6]
  00b3:0515  MOV word ptr ES:[BX],AX
  00b3:0518  LES BX,[BP + -0x8]
  00b3:051b  MOV AX,word ptr ES:[BX + 0xc]
  00b3:051f  LES BX,[BP + 0x6]
  00b3:0522  MOV word ptr ES:[BX + 0x2],AX
  00b3:0526  LES BX,[BP + 0xe]
  00b3:0529  PUSH ES
  00b3:052a  PUSH BX
  00b3:052b  LES BX,[BP + 0xa]
  00b3:052e  LES BX,ES:[BX + 0x24]
  00b3:0532  PUSH ES
  00b3:0533  PUSH BX
  00b3:0534  LES BX,[BP + 0xa]
  00b3:0537  LES BX,ES:[BX + 0x20]
  00b3:053b  PUSH ES
  00b3:053c  PUSH BX
  00b3:053d  CALLF 0x0160:00cb
  00b3:0542  MOV word ptr [BP + -0xa],AX
  00b3:0545  CMP AX,-0x1
  00b3:0548  JG 0x00b3:0555
  00b3:054a  LES BX,[BP + 0xe]
  00b3:054d  PUSH ES
  00b3:054e  PUSH BX
  00b3:054f  PUSH AX
  00b3:0550  CALLF 0x0182:0002
  00b3:0555  MOV AX,0x0
  00b3:0558  MOV DX,AX
  00b3:055a  LES BX,[BP + 0xa]
  00b3:055d  MOV word ptr ES:[BX + 0x20],AX
  00b3:0561  MOV word ptr ES:[BX + 0x22],DX
  00b3:0565  LES BX,[BP + 0xa]
  00b3:0568  MOV word ptr ES:[BX + 0x24],AX
  00b3:056c  MOV word ptr ES:[BX + 0x26],DX
  00b3:0570  MOV AX,word ptr [BP + 0x4]
  00b3:0573  MOV SP,BP
  00b3:0575  POP BP
  00b3:0576  RET 0xe

FUN_00b3_0579:
  00b3:0579  PUSH BP
  00b3:057a  MOV BP,SP
  00b3:057c  SUB SP,0x12
  00b3:057f  LES AX,[BP + 0x8]
  00b3:0582  MOV word ptr [BP + -0x4],AX
  00b3:0585  MOV word ptr [BP + -0x2],ES
  00b3:0588  MOV DI,AX
  00b3:058a  PUSH ES
  00b3:058b  LES SI,[BP + 0xc]
  00b3:058e  MOV CX,0xe
  00b3:0591  PUSH DS
  00b3:0592  PUSH ES
  00b3:0593  MOV ES,word ptr [BP + -0x14]
  00b3:0596  POP DS
  00b3:0597  CLD
  00b3:0598  MOVSB.REP ES:DI,SI
  00b3:059a  POP DS
  00b3:059b  POP CX
  00b3:059c  MOV word ptr [BP + -0x10],0x1
  00b3:05a1  LES BX,[BP + 0xc]
  00b3:05a4  CMP byte ptr ES:[BX + 0xe],0x3
  00b3:05a9  JNZ 0x00b3:05e4
  00b3:05ab  MOV AX,word ptr ES:[BX + 0x11]
  00b3:05af  ADD AX,word ptr ES:[BX + 0xa]
  00b3:05b3  LES BX,[BP + -0x4]
  00b3:05b6  MOV word ptr ES:[BX + 0xa],AX
  00b3:05ba  LES BX,[BP + 0xc]
  00b3:05bd  MOV AX,word ptr ES:[BX + 0x13]
  00b3:05c1  ADD AX,word ptr ES:[BX + 0xc]
  00b3:05c5  LES BX,[BP + -0x4]
  00b3:05c8  MOV word ptr ES:[BX + 0xc],AX
  00b3:05cc  LES BX,[BP + 0xc]
  00b3:05cf  PUSH ES
  00b3:05d0  PUSH BX
  00b3:05d1  MOV AX,0x7
  00b3:05d4  PUSH AX
  00b3:05d5  CALLF 0x01e2:0002
  00b3:05da  MOV word ptr [BP + 0xc],BX
  00b3:05dd  MOV word ptr [BP + 0xe],ES
  00b3:05e0  ADD word ptr [BP + -0x10],0x4
  00b3:05e4  LES BX,[BP + 0xc]
  00b3:05e7  PUSH ES
  00b3:05e8  PUSH BX
  00b3:05e9  MOV AX,0xe
  00b3:05ec  PUSH AX
  00b3:05ed  CALLF 0x01e2:0002
  00b3:05f2  MOV word ptr [BP + 0xc],BX
  00b3:05f5  MOV word ptr [BP + 0xe],ES
  00b3:05f8  LES BX,[BP + 0x8]
  00b3:05fb  PUSH ES
  00b3:05fc  PUSH BX
  00b3:05fd  MOV AX,0xe
  00b3:0600  PUSH AX
  00b3:0601  CALLF 0x01e2:0002
  00b3:0606  MOV word ptr [BP + 0x8],BX
  00b3:0609  MOV word ptr [BP + 0xa],ES
  00b3:060c  LES AX,[BP + 0xc]
  00b3:060f  PUSH ES
  00b3:0610  PUSH AX
  00b3:0611  MOV BX,AX
  00b3:0613  MOV AX,word ptr ES:[BX + 0x1]
  00b3:0617  SUB AX,word ptr [BP + -0x10]
  00b3:061a  PUSH AX
  00b3:061b  CALLF 0x01e2:0002
  00b3:0620  MOV word ptr [BP + -0x8],BX
  00b3:0623  MOV word ptr [BP + -0x6],ES
  00b3:0626  LES SI,[BP + 0xc]
  00b3:0629  PUSH ES
  00b3:062a  LES DI,[BP + 0x8]
  00b3:062d  MOV CX,0x4
  00b3:0630  PUSH DS
  00b3:0631  MOV DS,word ptr [BP + -0x14]
  00b3:0634  CLD
  00b3:0635  MOVSB.REP ES:DI,SI
  00b3:0637  POP DS
  00b3:0638  POP CX
  00b3:0639  LES BX,[BP + 0xc]
  00b3:063c  PUSH ES
  00b3:063d  PUSH BX
  00b3:063e  MOV AX,0x4
  00b3:0641  PUSH AX
  00b3:0642  CALLF 0x01e2:0002
  00b3:0647  MOV word ptr [BP + 0xc],BX
  00b3:064a  MOV word ptr [BP + 0xe],ES
  00b3:064d  LES BX,[BP + 0x8]
  00b3:0650  PUSH ES
  00b3:0651  PUSH BX
  00b3:0652  MOV AX,0x4
  00b3:0655  PUSH AX
  00b3:0656  CALLF 0x01e2:0002
  00b3:065b  MOV word ptr [BP + 0x8],BX
  00b3:065e  MOV word ptr [BP + 0xa],ES
  00b3:0661  MOV word ptr [BP + -0x10],0x0
  00b3:0666  MOV AX,word ptr [BP + 0x6]
  00b3:0669  CMP AX,word ptr [BP + -0x10]
  00b3:066c  JA 0x00b3:0671
  00b3:066e  JMP 0x00b3:06f7
  00b3:0671  MOV AX,word ptr [BP + 0xc]
  00b3:0674  CMP AX,word ptr [BP + -0x8]
  00b3:0677  JNC 0x00b3:06f7
  00b3:0679  LES BX,[BP + 0xc]
  00b3:067c  MOV AL,byte ptr ES:[BX]
  00b3:067f  MOV byte ptr [BP + -0x11],AL
  00b3:0682  CMP AL,0x3
  00b3:0684  JBE 0x00b3:068b
  00b3:0686  MOV AX,0xfeda
  00b3:0689  JMP 0x00b3:0702
  00b3:068b  MOV BL,byte ptr [BP + -0x11]
  00b3:068e  MOV BH,0x0
  00b3:0690  SHL BX,0x1
  00b3:0692  JMP word ptr CS:[BX + 0x697]
  00b3:069f  LES BX,[BP + 0xc]
  00b3:06a2  MOV AX,word ptr ES:[BX + 0x1]
  00b3:06a6  LES BX,[BP + -0x4]
  00b3:06a9  ADD word ptr ES:[BX + 0xa],AX
  00b3:06ad  JMP 0x00b3:06dd
  00b3:06af  LES BX,[BP + 0xc]
  00b3:06b2  MOV AX,word ptr ES:[BX + 0x1]
  00b3:06b6  LES BX,[BP + -0x4]
  00b3:06b9  SUB word ptr ES:[BX + 0xa],AX
  00b3:06bd  JMP 0x00b3:06dd
  00b3:06bf  LES BX,[BP + 0xc]
  00b3:06c2  MOV AX,word ptr ES:[BX + 0x1]
  00b3:06c6  LES BX,[BP + -0x4]
  00b3:06c9  ADD word ptr ES:[BX + 0xc],AX
  00b3:06cd  JMP 0x00b3:06dd
  00b3:06cf  LES BX,[BP + 0xc]
  00b3:06d2  MOV AX,word ptr ES:[BX + 0x1]
  00b3:06d6  LES BX,[BP + -0x4]
  00b3:06d9  SUB word ptr ES:[BX + 0xc],AX
  00b3:06dd  LES BX,[BP + 0xc]
  00b3:06e0  PUSH ES
  00b3:06e1  PUSH BX
  00b3:06e2  MOV AX,0x4
  00b3:06e5  PUSH AX
  00b3:06e6  CALLF 0x01e2:0002
  00b3:06eb  MOV word ptr [BP + 0xc],BX
  00b3:06ee  MOV word ptr [BP + 0xe],ES
  00b3:06f1  INC word ptr [BP + -0x10]
  00b3:06f4  JMP 0x00b3:0666
  00b3:06f7  MOV AX,word ptr [BP + 0x6]
  00b3:06fa  CMP AX,word ptr [BP + -0x10]
  00b3:06fd  JZ 0x00b3:0705
  00b3:06ff  MOV AX,0xfe08
  00b3:0702  JMP 0x00b3:0822
  00b3:0705  LES AX,[BP + 0xc]
  00b3:0708  PUSH ES
  00b3:0709  LES DX,[BP + -0x8]
  00b3:070c  MOV DI,ES
  00b3:070e  POP SI
  00b3:070f  MOV CL,0x4
  00b3:0711  MOV BX,AX
  00b3:0713  SHR BX,CL
  00b3:0715  ADD SI,BX
  00b3:0717  MOV BX,DX
  00b3:0719  SHR BX,CL
  00b3:071b  ADD DI,BX
  00b3:071d  CMP SI,DI
  00b3:071f  JNZ 0x00b3:0728
  00b3:0721  AND AL,0xf
  00b3:0723  AND DL,0xf
  00b3:0726  CMP AL,DL
  00b3:0728  JNZ 0x00b3:0760
  00b3:072a  MOV BL,byte ptr [BP + -0x11]
  00b3:072d  MOV BH,0x0
  00b3:072f  SHL BX,0x1
  00b3:0731  JMP word ptr CS:[BX + 0x736]
  00b3:073e  LES BX,[BP + -0x4]
  00b3:0741  DEC word ptr ES:[BX + 0xa]
  00b3:0745  JMP 0x00b3:0760
  00b3:0747  LES BX,[BP + -0x4]
  00b3:074a  INC word ptr ES:[BX + 0xa]
  00b3:074e  JMP 0x00b3:0760
  00b3:0750  LES BX,[BP + -0x4]
  00b3:0753  DEC word ptr ES:[BX + 0xc]
  00b3:0757  JMP 0x00b3:0760
  00b3:0759  LES BX,[BP + -0x4]
  00b3:075c  INC word ptr ES:[BX + 0xc]
  00b3:0760  CMP word ptr [BP + 0x4],0x7fff
  00b3:0765  JC 0x00b3:0778
  00b3:0767  LES BX,[BP + -0x8]
  00b3:076a  PUSH ES
  00b3:076b  PUSH BX
  00b3:076c  LES BX,[BP + 0xc]
  00b3:076f  PUSH ES
  00b3:0770  PUSH BX
  00b3:0771  CALLF 0x01e2:0026
  00b3:0776  JMP 0x00b3:077f
  00b3:0778  MOV AX,word ptr [BP + 0x4]
  00b3:077b  SHL AX,0x1
  00b3:077d  SHL AX,0x1
  00b3:077f  MOV word ptr [BP + -0xe],AX
  00b3:0782  LES BX,[BP + 0xc]
  00b3:0785  PUSH ES
  00b3:0786  PUSH BX
  00b3:0787  PUSH word ptr [BP + -0xe]
  00b3:078a  CALLF 0x01e2:0002
  00b3:078f  MOV word ptr [BP + -0xc],BX
  00b3:0792  MOV word ptr [BP + -0xa],ES
  00b3:0795  CMP BX,word ptr [BP + -0x8]
  00b3:0798  JBE 0x00b3:07a0
  00b3:079a  MOV AX,0xfe07
  00b3:079d  JMP 0x00b3:0822
  00b3:07a0  LES SI,[BP + 0xc]
  00b3:07a3  PUSH ES
  00b3:07a4  LES DI,[BP + 0x8]
  00b3:07a7  MOV CX,word ptr [BP + -0xe]
  00b3:07aa  PUSH DS
  00b3:07ab  MOV DS,word ptr [BP + -0x14]
  00b3:07ae  CLD
  00b3:07af  MOVSB.REP ES:DI,SI
  00b3:07b1  POP DS
  00b3:07b2  POP CX
  00b3:07b3  MOV AX,word ptr [BP + -0x8]
  00b3:07b6  CMP AX,word ptr [BP + -0xc]
  00b3:07b9  JBE 0x00b3:07e3
  00b3:07bb  LES BX,[BP + 0x8]
  00b3:07be  PUSH ES
  00b3:07bf  PUSH BX
  00b3:07c0  MOV AX,word ptr [BP + 0x4]
  00b3:07c3  DEC AX
  00b3:07c4  SHL AX,0x1
  00b3:07c6  SHL AX,0x1
  00b3:07c8  PUSH AX
  00b3:07c9  CALLF 0x01e2:0002
  00b3:07ce  MOV word ptr [BP + 0x8],BX
  00b3:07d1  MOV word ptr [BP + 0xa],ES
  00b3:07d4  INC word ptr ES:[BX + 0x1]
  00b3:07d8  LES BX,[BP + 0x8]
  00b3:07db  PUSH ES
  00b3:07dc  PUSH BX
  00b3:07dd  MOV AX,0x4
  00b3:07e0  PUSH AX
  00b3:07e1  JMP 0x00b3:07eb
  00b3:07e3  LES BX,[BP + 0x8]
  00b3:07e6  PUSH ES
  00b3:07e7  PUSH BX
  00b3:07e8  PUSH word ptr [BP + -0xe]
  00b3:07eb  CALLF 0x01e2:0002
  00b3:07f0  MOV word ptr [BP + 0x8],BX
  00b3:07f3  MOV word ptr [BP + 0xa],ES
  00b3:07f6  MOV AL,0x4
  00b3:07f8  LES BX,[BP + 0x8]
  00b3:07fb  MOV byte ptr ES:[BX],AL
  00b3:07fe  LES BX,[BP + -0x4]
  00b3:0801  MOV word ptr [BP + 0x8],BX
  00b3:0804  MOV word ptr [BP + 0xa],ES
  00b3:0807  MOV AH,0x0
  00b3:0809  ADD AX,word ptr [BP + -0xe]
  00b3:080c  INC AX
  00b3:080d  MOV word ptr ES:[BX + 0xf],AX
  00b3:0811  LES BX,[BP + 0x8]
  00b3:0814  MOV AX,word ptr ES:[BX + 0xf]
  00b3:0818  ADD AX,0xe
  00b3:081b  MOV word ptr ES:[BX + 0x1],AX
  00b3:081f  MOV AX,0x2
  00b3:0822  MOV SP,BP
  00b3:0824  POP BP
  00b3:0825  RET 0xc

FUN_00b3_0828:
  00b3:0828  PUSH BP
  00b3:0829  MOV BP,SP
  00b3:082b  SUB SP,0x10
  00b3:082e  LES BX,[BP + 0x4]
  00b3:0831  LES AX,ES:[BX]
  00b3:0834  MOV word ptr [BP + -0x4],AX
  00b3:0837  MOV word ptr [BP + -0x2],ES
  00b3:083a  PUSH ES
  00b3:083b  PUSH AX
  00b3:083c  LEA AX,[BP + -0x10]
  00b3:083f  PUSH SS
  00b3:0840  PUSH AX
  00b3:0841  LEA AX,[BP + -0xa]
  00b3:0844  PUSH SS
  00b3:0845  PUSH AX
  00b3:0846  LEA AX,[BP + -0x8]
  00b3:0849  PUSH SS
  00b3:084a  PUSH AX
  00b3:084b  CALLF 0x00af:0587
  00b3:0850  MOV word ptr [BP + -0xc],AX
  00b3:0853  CMP AX,-0x1
  00b3:0856  JLE 0x00b3:08a2
  00b3:0858  LES BX,[BP + 0x4]
  00b3:085b  MOV AL,0xff
  00b3:085d  CMP byte ptr ES:[BX + 0x2c],AL
  00b3:0861  JZ 0x00b3:0866
  00b3:0863  JMP 0x00b3:0913
  00b3:0866  CMP byte ptr ES:[BX + 0x13],AL
  00b3:086a  JNZ 0x00b3:08b7
  00b3:086c  MOV AX,word ptr ES:[BX + 0x2e]
  00b3:0870  CMP AX,word ptr [BP + -0x10]
  00b3:0873  JNZ 0x00b3:087e
  00b3:0875  MOV AX,word ptr ES:[BX + 0x30]
  00b3:0879  CMP AX,word ptr [BP + -0xe]
  00b3:087c  JZ 0x00b3:08a4
  00b3:087e  LES BX,[BP + 0x8]
  00b3:0881  PUSH ES
  00b3:0882  PUSH BX
  00b3:0883  LES AX,[BP + 0x4]
  00b3:0886  PUSH ES
  00b3:0887  PUSH AX
  00b3:0888  MOV BX,AX
  00b3:088a  LEA AX,[BX + 0x2e]
  00b3:088d  PUSH ES
  00b3:088e  PUSH AX
  00b3:088f  LES BX,[BP + -0x4]
  00b3:0892  LEA AX,[BX + 0xa]
  00b3:0895  PUSH ES
  00b3:0896  PUSH AX
  00b3:0897  CALLF 0x00af:0757
  00b3:089c  MOV word ptr [BP + -0xc],AX
  00b3:089f  CMP AX,-0x1
  00b3:08a2  JLE 0x00b3:0911
  00b3:08a4  LES BX,[BP + -0x4]
  00b3:08a7  MOV AX,word ptr ES:[BX + 0xa]
  00b3:08ab  MOV word ptr [BP + -0x10],AX
  00b3:08ae  MOV AX,word ptr ES:[BX + 0xc]
  00b3:08b2  MOV word ptr [BP + -0xe],AX
  00b3:08b5  JMP 0x00b3:091d
  00b3:08b7  LES BX,[BP + 0x4]
  00b3:08ba  MOV AX,word ptr ES:[BX + 0x2e]
  00b3:08be  LES SI,[BP + -0x4]
  00b3:08c1  CMP AX,word ptr ES:[SI + 0xa]
  00b3:08c5  JNZ 0x00b3:08d6
  00b3:08c7  PUSH ES
  00b3:08c8  LES BX,[BP + 0x4]
  00b3:08cb  MOV AX,word ptr ES:[BX + 0x30]
  00b3:08cf  POP ES
  00b3:08d0  CMP AX,word ptr ES:[SI + 0xc]
  00b3:08d4  JZ 0x00b3:0932
  00b3:08d6  LES BX,[BP + 0x8]
  00b3:08d9  PUSH ES
  00b3:08da  PUSH BX
  00b3:08db  LES BX,[BP + 0x4]
  00b3:08de  PUSH ES
  00b3:08df  PUSH BX
  00b3:08e0  CALL 0x00b3:017e
  00b3:08e3  MOV word ptr [BP + -0xc],AX
  00b3:08e6  CMP AX,-0x1
  00b3:08e9  JLE 0x00b3:08a2
  00b3:08eb  LES BX,[BP + 0x8]
  00b3:08ee  PUSH ES
  00b3:08ef  PUSH BX
  00b3:08f0  LES AX,[BP + 0x4]
  00b3:08f3  PUSH ES
  00b3:08f4  PUSH AX
  00b3:08f5  MOV BX,AX
  00b3:08f7  LEA AX,[BX + 0x2e]
  00b3:08fa  PUSH ES
  00b3:08fb  PUSH AX
  00b3:08fc  LES BX,[BP + -0x4]
  00b3:08ff  LEA AX,[BX + 0xa]
  00b3:0902  PUSH ES
  00b3:0903  PUSH AX
  00b3:0904  CALLF 0x00af:0757
  00b3:0909  MOV word ptr [BP + -0xc],AX
  00b3:090c  CMP AX,-0x1
  00b3:090f  JG 0x00b3:091d
  00b3:0911  JMP 0x00b3:0977
  00b3:0913  LES BX,[BP + 0x4]
  00b3:0916  CMP byte ptr ES:[BX + 0x13],0xff
  00b3:091b  JNZ 0x00b3:0932
  00b3:091d  LES BX,[BP + 0x8]
  00b3:0920  PUSH ES
  00b3:0921  PUSH BX
  00b3:0922  LES BX,[BP + 0x4]
  00b3:0925  PUSH ES
  00b3:0926  PUSH BX
  00b3:0927  CALL 0x00b3:017e
  00b3:092a  MOV word ptr [BP + -0xc],AX
  00b3:092d  CMP AX,-0x1
  00b3:0930  JLE 0x00b3:0977
  00b3:0932  LES BX,[BP + 0x4]
  00b3:0935  CMP byte ptr ES:[BX + 0x2d],0xff
  00b3:093a  JNZ 0x00b3:0974
  00b3:093c  MOV AX,word ptr ES:[BX + 0x32]
  00b3:0940  CMP AX,word ptr [BP + -0x10]
  00b3:0943  JNZ 0x00b3:094e
  00b3:0945  MOV AX,word ptr ES:[BX + 0x34]
  00b3:0949  CMP AX,word ptr [BP + -0xe]
  00b3:094c  JZ 0x00b3:0974
  00b3:094e  LES BX,[BP + 0x8]
  00b3:0951  PUSH ES
  00b3:0952  PUSH BX
  00b3:0953  LES AX,[BP + 0x4]
  00b3:0956  PUSH ES
  00b3:0957  PUSH AX
  00b3:0958  MOV BX,AX
  00b3:095a  LEA AX,[BX + 0x32]
  00b3:095d  PUSH ES
  00b3:095e  PUSH AX
  00b3:095f  LES BX,[BP + -0x4]
  00b3:0962  LEA AX,[BX + 0xa]
  00b3:0965  PUSH ES
  00b3:0966  PUSH AX
  00b3:0967  CALLF 0x00af:0757
  00b3:096c  MOV word ptr [BP + -0xc],AX
  00b3:096f  CMP AX,-0x1
  00b3:0972  JLE 0x00b3:0977
  00b3:0974  MOV AX,0x2
  00b3:0977  MOV SP,BP
  00b3:0979  POP BP
  00b3:097a  RET 0x8

DEWSEG_13_DEC_84_097d:
  00b3:097d  PUSH DS
  00b3:097e  MOV DS,word ptr CS:[0x0]
  00b3:0983  PUSH BP
  00b3:0984  MOV BP,SP
  00b3:0986  SUB SP,0x2a
  00b3:0989  LES BX,[BP + 0xc]
  00b3:098c  LES BX,ES:[BX + 0x2]
  00b3:0990  MOV word ptr [BP + -0x4],BX
  00b3:0993  MOV word ptr [BP + -0x2],ES
  00b3:0996  LEA AX,[BX + 0x1c]
  00b3:0999  MOV word ptr [BP + -0x20],AX
  00b3:099c  MOV word ptr [BP + -0x1e],ES
  00b3:099f  LES BX,[BP + 0x8]
  00b3:09a2  LES AX,ES:[BX + 0x38]
  00b3:09a6  MOV word ptr [BP + -0x8],AX
  00b3:09a9  MOV word ptr [BP + -0x6],ES
  00b3:09ac  LES BX,[BP + 0x8]
  00b3:09af  LES AX,ES:[BX + 0x3c]
  00b3:09b3  MOV word ptr [BP + -0xc],AX
  00b3:09b6  MOV word ptr [BP + -0xa],ES
  00b3:09b9  LES BX,[BP + 0x8]
  00b3:09bc  LES AX,ES:[BX + 0x40]
  00b3:09c0  MOV word ptr [BP + -0x14],AX
  00b3:09c3  MOV word ptr [BP + -0x12],ES
  00b3:09c6  LES BX,[BP + 0x8]
  00b3:09c9  LES AX,ES:[BX]
  00b3:09cc  MOV word ptr [BP + -0x10],AX
  00b3:09cf  MOV word ptr [BP + -0xe],ES
  00b3:09d2  MOV CX,0x28
  00b3:09d5  MOV word ptr [BP + -0x28],CX
  00b3:09d8  LES BX,[BP + -0x8]
  00b3:09db  MOV DX,word ptr ES:[BX + 0x1]
  00b3:09df  ADD DX,0x48
  00b3:09e2  LES BX,[BP + -0xc]
  00b3:09e5  ADD DX,word ptr ES:[BX + 0x1]
  00b3:09e9  MOV AX,0x10
  00b3:09ec  ADD DX,AX
  00b3:09ee  ADD DX,0x100
  00b3:09f2  XCHG AX,CX
  00b3:09f3  MOV CX,0x3
  00b3:09f6  PUSH DX
  00b3:09f7  MUL CX
  00b3:09f9  POP CX
  00b3:09fa  ADD AX,CX
  00b3:09fc  MOV word ptr [BP + -0x26],AX
  00b3:09ff  LES BX,[BP + 0x8]
  00b3:0a02  CMP byte ptr ES:[BX + 0x28],0xff
  00b3:0a07  JNZ 0x00b3:0a15
  00b3:0a09  LES BX,[BP + -0x10]
  00b3:0a0c  MOV AX,word ptr ES:[BX + 0x1]
  00b3:0a10  ADD AX,0x10
  00b3:0a13  JMP 0x00b3:0a1c
  00b3:0a15  LES BX,[BP + -0x14]
  00b3:0a18  MOV AX,word ptr ES:[BX + 0x1]
  00b3:0a1c  SHL AX,0x1
  00b3:0a1e  ADD word ptr [BP + -0x26],AX
  00b3:0a21  LES BX,[BP + 0xc]
  00b3:0a24  PUSH ES
  00b3:0a25  PUSH BX
  00b3:0a26  PUSH word ptr [BP + -0x26]
  00b3:0a29  LES BX,[BP + 0x8]
  00b3:0a2c  LEA AX,[BX + 0x24]
  00b3:0a2f  PUSH ES
  00b3:0a30  PUSH AX
  00b3:0a31  LES BX,[BP + 0x8]
  00b3:0a34  LEA AX,[BX + 0x20]
  00b3:0a37  PUSH ES
  00b3:0a38  PUSH AX
  00b3:0a39  MOV AX,0xffff
  00b3:0a3c  PUSH AX
  00b3:0a3d  CALLF 0x015e:06cf
  00b3:0a42  MOV word ptr [BP + -0x2a],AX
  00b3:0a45  CMP AX,-0x1
  00b3:0a48  JG 0x00b3:0a4d
  00b3:0a4a  JMP 0x00b3:0c2d
  00b3:0a4d  LES BX,[BP + 0x8]
  00b3:0a50  LES AX,ES:[BX + 0x20]
  00b3:0a54  MOV word ptr [BP + -0x18],AX
  00b3:0a57  MOV word ptr [BP + -0x16],ES
  00b3:0a5a  PUSH ES
  00b3:0a5b  PUSH AX
  00b3:0a5c  MOV BX,AX
  00b3:0a5e  PUSH word ptr ES:[BX + 0x1]
  00b3:0a62  CALLF 0x01e2:0002
  00b3:0a67  MOV word ptr [BP + -0x1c],BX
  00b3:0a6a  MOV word ptr [BP + -0x1a],ES
  00b3:0a6d  MOV DI,BX
  00b3:0a6f  PUSH ES
  00b3:0a70  LES SI,[BP + 0x8]
  00b3:0a73  MOV CX,0x48
  00b3:0a76  PUSH DS
  00b3:0a77  PUSH ES
  00b3:0a78  MOV ES,word ptr [BP + -0x2c]
  00b3:0a7b  POP DS
  00b3:0a7c  CLD
  00b3:0a7d  MOVSB.REP ES:DI,SI
  00b3:0a7f  POP DS
  00b3:0a80  POP CX
  00b3:0a81  LES BX,[BP + -0x1c]
  00b3:0a84  PUSH ES
  00b3:0a85  PUSH BX
  00b3:0a86  MOV AX,0x48
  00b3:0a89  PUSH AX
  00b3:0a8a  CALLF 0x01e2:0002
  00b3:0a8f  MOV word ptr [BP + -0x8],BX
  00b3:0a92  MOV word ptr [BP + -0x6],ES
  00b3:0a95  PUSH ES
  00b3:0a96  LES SI,[BP + 0x8]
  00b3:0a99  MOV word ptr ES:[SI + 0x38],BX
  00b3:0a9d  POP DX
  00b3:0a9e  MOV word ptr ES:[SI + 0x3a],DX
  00b3:0aa2  LES BX,[BP + 0x8]
  00b3:0aa5  LES BX,ES:[BX + 0xc]
  00b3:0aa9  PUSH ES
  00b3:0aaa  PUSH BX
  00b3:0aab  LES BX,[BP + -0x8]
  00b3:0aae  PUSH ES
  00b3:0aaf  PUSH BX
  00b3:0ab0  MOV AX,0x0
  00b3:0ab3  PUSH AX
  00b3:0ab4  LES BX,[BP + 0x8]
  00b3:0ab7  PUSH word ptr ES:[BX + 0x2a]
  00b3:0abb  CALL 0x00b3:0579
  00b3:0abe  MOV word ptr [BP + -0x2a],AX
  00b3:0ac1  CMP AX,-0x1
  00b3:0ac4  JLE 0x00b3:0b14
  00b3:0ac6  LES AX,[BP + -0x8]
  00b3:0ac9  PUSH ES
  00b3:0aca  PUSH AX
  00b3:0acb  MOV BX,AX
  00b3:0acd  MOV AX,word ptr ES:[BX + 0x1]
  00b3:0ad1  ADD AX,0x8
  00b3:0ad4  ADD AX,word ptr [BP + -0x28]
  00b3:0ad7  PUSH AX
  00b3:0ad8  CALLF 0x01e2:0002
  00b3:0add  MOV word ptr [BP + -0xc],BX
  00b3:0ae0  MOV word ptr [BP + -0xa],ES
  00b3:0ae3  PUSH ES
  00b3:0ae4  LES SI,[BP + 0x8]
  00b3:0ae7  MOV word ptr ES:[SI + 0x3c],BX
  00b3:0aeb  POP DX
  00b3:0aec  MOV word ptr ES:[SI + 0x3e],DX
  00b3:0af0  LES BX,[BP + 0x8]
  00b3:0af3  LES BX,ES:[BX + 0xc]
  00b3:0af7  PUSH ES
  00b3:0af8  PUSH BX
  00b3:0af9  LES BX,[BP + -0xc]
  00b3:0afc  PUSH ES
  00b3:0afd  PUSH BX
  00b3:0afe  LES BX,[BP + 0x8]
  00b3:0b01  MOV AX,word ptr ES:[BX + 0x2a]
  00b3:0b05  INC AX
  00b3:0b06  PUSH AX
  00b3:0b07  MOV AX,0x7fff
  00b3:0b0a  PUSH AX
  00b3:0b0b  CALL 0x00b3:0579
  00b3:0b0e  MOV word ptr [BP + -0x2a],AX
  00b3:0b11  CMP AX,-0x1
  00b3:0b14  JLE 0x00b3:0b7b
  00b3:0b16  LES AX,[BP + -0xc]
  00b3:0b19  PUSH ES
  00b3:0b1a  PUSH AX
  00b3:0b1b  MOV BX,AX
  00b3:0b1d  MOV AX,word ptr ES:[BX + 0x1]
  00b3:0b21  ADD AX,0x8
  00b3:0b24  ADD AX,word ptr [BP + -0x28]
  00b3:0b27  PUSH AX
  00b3:0b28  CALLF 0x01e2:0002
  00b3:0b2d  MOV word ptr [BP + -0x14],BX
  00b3:0b30  MOV word ptr [BP + -0x12],ES
  00b3:0b33  LES SI,[BP + 0x8]
  00b3:0b36  CMP byte ptr ES:[SI + 0x28],0xff
  00b3:0b3b  JNZ 0x00b3:0b91
  00b3:0b3d  LES BX,[BP + -0x10]
  00b3:0b40  MOV CX,word ptr ES:[BX + 0x1]
  00b3:0b44  LES SI,[BP + 0x8]
  00b3:0b47  LES SI,ES:[SI]
  00b3:0b4a  PUSH ES
  00b3:0b4b  LES DI,[BP + -0x14]
  00b3:0b4e  PUSH DS
  00b3:0b4f  MOV DS,word ptr [BP + -0x2c]
  00b3:0b52  CLD
  00b3:0b53  MOVSB.REP ES:DI,SI
  00b3:0b55  POP DS
  00b3:0b56  POP CX
  00b3:0b57  LES AX,[BP + -0x14]
  00b3:0b5a  PUSH ES
  00b3:0b5b  LES BX,[BP + 0x8]
  00b3:0b5e  MOV word ptr ES:[BX],AX
  00b3:0b61  POP DX
  00b3:0b62  MOV word ptr ES:[BX + 0x2],DX
  00b3:0b66  LES BX,[BP + 0xc]
  00b3:0b69  PUSH ES
  00b3:0b6a  PUSH BX
  00b3:0b6b  LES BX,[BP + 0x8]
  00b3:0b6e  PUSH ES
  00b3:0b6f  PUSH BX
  00b3:0b70  CALL 0x00b3:0828
  00b3:0b73  MOV word ptr [BP + -0x2a],AX
  00b3:0b76  CMP AX,-0x1
  00b3:0b79  JG 0x00b3:0bb8
  00b3:0b7b  LES BX,[BP + 0xc]
  00b3:0b7e  PUSH ES
  00b3:0b7f  PUSH BX
  00b3:0b80  LES BX,[BP + 0x8]
  00b3:0b83  PUSH ES
  00b3:0b84  PUSH BX
  00b3:0b85  LES BX,[BP + -0x20]
  00b3:0b88  PUSH ES
  00b3:0b89  PUSH BX
  00b3:0b8a  PUSH AX
  00b3:0b8b  CALL 0x00b3:04d0
  00b3:0b8e  JMP 0x00b3:0c2d
  00b3:0b91  LES BX,[BP + 0x8]
  00b3:0b94  LES AX,ES:[BX + 0x40]
  00b3:0b98  MOV word ptr [BP + -0x10],AX
  00b3:0b9b  MOV word ptr [BP + -0xe],ES
  00b3:0b9e  MOV BX,AX
  00b3:0ba0  MOV CX,word ptr ES:[BX + 0x1]
  00b3:0ba4  LES SI,[BP + 0x8]
  00b3:0ba7  LES SI,ES:[SI + 0x40]
  00b3:0bab  PUSH ES
  00b3:0bac  LES DI,[BP + -0x14]
  00b3:0baf  PUSH DS
  00b3:0bb0  MOV DS,word ptr [BP + -0x2c]
  00b3:0bb3  CLD
  00b3:0bb4  MOVSB.REP ES:DI,SI
  00b3:0bb6  POP DS
  00b3:0bb7  POP CX
  00b3:0bb8  LES AX,[BP + -0x14]
  00b3:0bbb  PUSH ES
  00b3:0bbc  LES BX,[BP + 0x8]
  00b3:0bbf  MOV word ptr ES:[BX + 0x40],AX
  00b3:0bc3  POP DX
  00b3:0bc4  MOV word ptr ES:[BX + 0x42],DX
  00b3:0bc8  LES AX,[BP + -0x14]
  00b3:0bcb  PUSH ES
  00b3:0bcc  PUSH AX
  00b3:0bcd  MOV BX,AX
  00b3:0bcf  PUSH word ptr ES:[BX + 0x1]
  00b3:0bd3  CALLF 0x01e2:0002
  00b3:0bd8  MOV word ptr [BP + -0x10],BX
  00b3:0bdb  MOV word ptr [BP + -0xe],ES
  00b3:0bde  PUSH ES
  00b3:0bdf  LES SI,[BP + 0x8]
  00b3:0be2  MOV word ptr ES:[SI],BX
  00b3:0be5  POP DX
  00b3:0be6  MOV word ptr ES:[SI + 0x2],DX
  00b3:0bea  LES SI,[BP + -0x14]
  00b3:0bed  MOV CX,word ptr ES:[SI + 0x1]
  00b3:0bf1  PUSH ES
  00b3:0bf2  LES DI,[BP + -0x10]
  00b3:0bf5  PUSH DS
  00b3:0bf6  MOV DS,word ptr [BP + -0x2c]
  00b3:0bf9  CLD
  00b3:0bfa  MOVSB.REP ES:DI,SI
  00b3:0bfc  POP DS
  00b3:0bfd  POP CX
  00b3:0bfe  LES BX,[BP + -0x10]
  00b3:0c01  PUSH ES
  00b3:0c02  PUSH BX
  00b3:0c03  MOV AX,0x12
  00b3:0c06  PUSH AX
  00b3:0c07  CALLF 0x01e2:0002
  00b3:0c0c  MOV word ptr [BP + -0x10],BX
  00b3:0c0f  MOV word ptr [BP + -0xe],ES
  00b3:0c12  CMP byte ptr ES:[BX],0x4
  00b3:0c16  JNZ 0x00b3:0c22
  00b3:0c18  LES BX,[BP + 0x8]
  00b3:0c1b  MOV byte ptr ES:[BX + 0x11],0x0
  00b3:0c20  JMP 0x00b3:0c2a
  00b3:0c22  LES BX,[BP + 0x8]
  00b3:0c25  MOV byte ptr ES:[BX + 0x11],0xff
  00b3:0c2a  MOV AX,0x2
  00b3:0c2d  MOV SP,BP
  00b3:0c2f  POP BP
  00b3:0c30  POP DS
  00b3:0c31  RETF 0x8

DEWSEG_13_DEC_84_0c34:
  00b3:0c34  PUSH DS
  00b3:0c35  MOV DS,word ptr CS:[0x0]
  00b3:0c3a  PUSH BP
  00b3:0c3b  MOV BP,SP
  00b3:0c3d  SUB SP,0x10
  00b3:0c40  LES BX,[BP + 0x8]
  00b3:0c43  LES AX,ES:[BX + 0x38]
  00b3:0c47  MOV word ptr [BP + -0x4],AX
  00b3:0c4a  MOV word ptr [BP + -0x2],ES
  00b3:0c4d  LES BX,[BP + 0x8]
  00b3:0c50  LES AX,ES:[BX + 0x3c]
  00b3:0c54  MOV word ptr [BP + -0x8],AX
  00b3:0c57  MOV word ptr [BP + -0x6],ES
  00b3:0c5a  LES BX,[BP + 0x8]
  00b3:0c5d  LES AX,ES:[BX + 0x40]
  00b3:0c61  MOV word ptr [BP + -0x10],AX
  00b3:0c64  MOV word ptr [BP + -0xe],ES
  00b3:0c67  LES BX,[BP + 0x8]
  00b3:0c6a  LES AX,ES:[BX]
  00b3:0c6d  MOV word ptr [BP + -0xc],AX
  00b3:0c70  MOV word ptr [BP + -0xa],ES
  00b3:0c73  LES BX,[BP + 0xc]
  00b3:0c76  LES AX,ES:[BX + 0x38]
  00b3:0c7a  PUSH ES
  00b3:0c7b  LES BX,[BP + 0x8]
  00b3:0c7e  MOV word ptr ES:[BX + 0x38],AX
  00b3:0c82  POP DX
  00b3:0c83  MOV word ptr ES:[BX + 0x3a],DX
  00b3:0c87  LES SI,[BP + -0x4]
  00b3:0c8a  MOV CX,word ptr ES:[SI + 0x1]
  00b3:0c8e  PUSH ES
  00b3:0c8f  LES BX,[BP + 0x8]
  00b3:0c92  LES DI,ES:[BX + 0x38]
  00b3:0c96  PUSH DS
  00b3:0c97  MOV DS,word ptr [BP + -0x12]
  00b3:0c9a  CLD
  00b3:0c9b  MOVSB.REP ES:DI,SI
  00b3:0c9d  POP DS
  00b3:0c9e  POP CX
  00b3:0c9f  LES BX,[BP + 0x8]
  00b3:0ca2  LES BX,ES:[BX + 0x38]
  00b3:0ca6  PUSH ES
  00b3:0ca7  PUSH BX
  00b3:0ca8  LES BX,[BP + -0x4]
  00b3:0cab  PUSH word ptr ES:[BX + 0x1]
  00b3:0caf  CALLF 0x01e2:0002
  00b3:0cb4  PUSH ES
  00b3:0cb5  LES SI,[BP + 0x8]
  00b3:0cb8  MOV word ptr ES:[SI + 0x3c],BX
  00b3:0cbc  POP DX
  00b3:0cbd  MOV word ptr ES:[SI + 0x3e],DX
  00b3:0cc1  LES SI,[BP + -0x8]
  00b3:0cc4  MOV CX,word ptr ES:[SI + 0x1]
  00b3:0cc8  PUSH ES
  00b3:0cc9  LES BX,[BP + 0x8]
  00b3:0ccc  LES DI,ES:[BX + 0x3c]
  00b3:0cd0  PUSH DS
  00b3:0cd1  MOV DS,word ptr [BP + -0x12]
  00b3:0cd4  CLD
  00b3:0cd5  MOVSB.REP ES:DI,SI
  00b3:0cd7  POP DS
  00b3:0cd8  POP CX
  00b3:0cd9  LES BX,[BP + 0x8]
  00b3:0cdc  LES BX,ES:[BX + 0x3c]
  00b3:0ce0  PUSH ES
  00b3:0ce1  PUSH BX
  00b3:0ce2  LES BX,[BP + -0x8]
  00b3:0ce5  PUSH word ptr ES:[BX + 0x1]
  00b3:0ce9  CALLF 0x01e2:0002
  00b3:0cee  PUSH ES
  00b3:0cef  LES SI,[BP + 0x8]
  00b3:0cf2  MOV word ptr ES:[SI + 0x40],BX
  00b3:0cf6  POP DX
  00b3:0cf7  MOV word ptr ES:[SI + 0x42],DX
  00b3:0cfb  LES SI,[BP + -0x10]
  00b3:0cfe  MOV CX,word ptr ES:[SI + 0x1]
  00b3:0d02  PUSH ES
  00b3:0d03  LES BX,[BP + 0x8]
  00b3:0d06  LES DI,ES:[BX + 0x40]
  00b3:0d0a  PUSH DS
  00b3:0d0b  MOV DS,word ptr [BP + -0x12]
  00b3:0d0e  CLD
  00b3:0d0f  MOVSB.REP ES:DI,SI
  00b3:0d11  POP DS
  00b3:0d12  POP CX
  00b3:0d13  LES BX,[BP + 0x8]
  00b3:0d16  LES BX,ES:[BX + 0x40]
  00b3:0d1a  PUSH ES
  00b3:0d1b  PUSH BX
  00b3:0d1c  LES BX,[BP + -0x10]
  00b3:0d1f  PUSH word ptr ES:[BX + 0x1]
  00b3:0d23  CALLF 0x01e2:0002
  00b3:0d28  PUSH ES
  00b3:0d29  LES SI,[BP + 0x8]
  00b3:0d2c  MOV word ptr ES:[SI],BX
  00b3:0d2f  POP DX
  00b3:0d30  MOV word ptr ES:[SI + 0x2],DX
  00b3:0d34  LES SI,[BP + -0xc]
  00b3:0d37  MOV CX,word ptr ES:[SI + 0x1]
  00b3:0d3b  PUSH ES
  00b3:0d3c  LES BX,[BP + 0x8]
  00b3:0d3f  LES DI,ES:[BX]
  00b3:0d42  PUSH DS
  00b3:0d43  MOV DS,word ptr [BP + -0x12]
  00b3:0d46  CLD
  00b3:0d47  MOVSB.REP ES:DI,SI
  00b3:0d49  POP DS
  00b3:0d4a  POP CX
  00b3:0d4b  MOV SP,BP
  00b3:0d4d  POP BP
  00b3:0d4e  POP DS
  00b3:0d4f  RETF 0x8

DEWSEG_13_DEC_84_0d52:
  00b3:0d52  PUSH DS
  00b3:0d53  MOV DS,word ptr CS:[0x0]
  00b3:0d58  PUSH BP
  00b3:0d59  MOV BP,SP
  00b3:0d5b  SUB SP,0x3c
  00b3:0d5e  LES BX,[BP + 0x10]
  00b3:0d61  LES AX,ES:[BX]
  00b3:0d64  MOV word ptr [BP + -0x8],AX
  00b3:0d67  MOV word ptr [BP + -0x6],ES
  00b3:0d6a  PUSH ES
  00b3:0d6b  LES BX,[BP + 0xc]
  00b3:0d6e  MOV CX,word ptr ES:[BX]
  00b3:0d71  MOV SI,AX
  00b3:0d73  POP ES
  00b3:0d74  SUB CX,word ptr ES:[SI + 0xa]
  00b3:0d78  MOV word ptr [BP + -0x30],CX
  00b3:0d7b  PUSH ES
  00b3:0d7c  LES BX,[BP + 0xc]
  00b3:0d7f  MOV CX,word ptr ES:[BX + 0x2]
  00b3:0d83  POP ES
  00b3:0d84  SUB CX,word ptr ES:[SI + 0xc]
  00b3:0d88  MOV word ptr [BP + -0x32],CX
  00b3:0d8b  LES BX,[BP + 0x10]
  00b3:0d8e  LES BX,ES:[BX + 0xc]
  00b3:0d92  PUSH ES
  00b3:0d93  PUSH BX
  00b3:0d94  MOV AX,0x19
  00b3:0d97  PUSH AX
  00b3:0d98  CALLF 0x01e2:0002
  00b3:0d9d  MOV word ptr [BP + -0x20],BX
  00b3:0da0  MOV word ptr [BP + -0x1e],ES
  00b3:0da3  LES SI,[BP + 0x10]
  00b3:0da6  MOV SI,word ptr ES:[SI + 0x2a]
  00b3:0daa  SHL SI,0x1
  00b3:0dac  SHL SI,0x1
  00b3:0dae  LES BX,[BP + -0x20]
  00b3:0db1  MOV AL,byte ptr ES:[BX + SI]
  00b3:0db4  MOV byte ptr [BP + -0x3b],AL
  00b3:0db7  CMP AL,0x2
  00b3:0db9  JNC 0x00b3:0dc2
  00b3:0dbb  MOV word ptr [BP + -0x30],0x0
  00b3:0dc0  JMP 0x00b3:0dcd
  00b3:0dc2  CMP byte ptr [BP + -0x3b],0x4
  00b3:0dc6  JNC 0x00b3:0dcd
  00b3:0dc8  MOV word ptr [BP + -0x32],0x0
  00b3:0dcd  LES BX,[BP + 0x10]
  00b3:0dd0  MOV AL,byte ptr ES:[BX + 0x11]
  00b3:0dd4  MOV byte ptr [BP + -0x3c],AL
  00b3:0dd7  LES BX,[BP + 0x14]
  00b3:0dda  PUSH ES
  00b3:0ddb  PUSH BX
  00b3:0ddc  LES BX,[BP + 0x10]
  00b3:0ddf  PUSH ES
  00b3:0de0  PUSH BX
  00b3:0de1  CALLF 0x00b3:097d
  00b3:0de6  MOV word ptr [BP + -0x34],AX
  00b3:0de9  CMP AX,-0x1
  00b3:0dec  JG 0x00b3:0df1
  00b3:0dee  JMP 0x00b3:0ff5
  00b3:0df1  LES BX,[BP + 0x10]
  00b3:0df4  LES AX,ES:[BX]
  00b3:0df7  MOV word ptr [BP + -0x8],AX
  00b3:0dfa  MOV word ptr [BP + -0x6],ES
  00b3:0dfd  LES BX,[BP + 0x10]
  00b3:0e00  LES AX,ES:[BX + 0x40]
  00b3:0e04  MOV word ptr [BP + -0x4],AX
  00b3:0e07  MOV word ptr [BP + -0x2],ES
  00b3:0e0a  MOV AX,word ptr [BP + -0x30]
  00b3:0e0d  LES BX,[BP + -0x8]
  00b3:0e10  ADD AX,word ptr ES:[BX + 0xa]
  00b3:0e14  LES BX,[BP + 0xc]
  00b3:0e17  MOV word ptr ES:[BX],AX
  00b3:0e1a  MOV AX,word ptr [BP + -0x32]
  00b3:0e1d  LES BX,[BP + -0x8]
  00b3:0e20  ADD AX,word ptr ES:[BX + 0xc]
  00b3:0e24  LES BX,[BP + 0xc]
  00b3:0e27  MOV word ptr ES:[BX + 0x2],AX
  00b3:0e2b  LES BX,[BP + 0x14]
  00b3:0e2e  PUSH ES
  00b3:0e2f  PUSH BX
  00b3:0e30  LES BX,[BP + -0x8]
  00b3:0e33  PUSH ES
  00b3:0e34  PUSH BX
  00b3:0e35  LES BX,[BP + 0xc]
  00b3:0e38  PUSH ES
  00b3:0e39  PUSH BX
  00b3:0e3a  CALLF 0x00af:0423
  00b3:0e3f  MOV word ptr [BP + -0x36],AX
  00b3:0e42  CMP AX,-0x1
  00b3:0e45  JLE 0x00b3:0e81
  00b3:0e47  LES BX,[BP + 0x14]
  00b3:0e4a  PUSH ES
  00b3:0e4b  PUSH BX
  00b3:0e4c  MOV AL,0x1
  00b3:0e4e  PUSH AX
  00b3:0e4f  CALLF 0x006d:043f
  00b3:0e54  CMP byte ptr [BP + -0x3c],0xff
  00b3:0e58  JNZ 0x00b3:0e67
  00b3:0e5a  LES BX,[BP + 0x14]
  00b3:0e5d  PUSH ES
  00b3:0e5e  PUSH BX
  00b3:0e5f  MOV AL,0x0
  00b3:0e61  PUSH AX
  00b3:0e62  CALLF 0x006d:043f
  00b3:0e67  LES BX,[BP + 0x10]
  00b3:0e6a  CMP word ptr ES:[BX + 0x36],0x0
  00b3:0e6f  JZ 0x00b3:0e83
  00b3:0e71  LES BX,[BP + 0x14]
  00b3:0e74  PUSH ES
  00b3:0e75  PUSH BX
  00b3:0e76  CALLF 0x010e:0002
  00b3:0e7b  MOV word ptr [BP + -0x34],AX
  00b3:0e7e  CMP AX,-0x1
  00b3:0e81  JLE 0x00b3:0eeb
  00b3:0e83  LES BX,[BP + 0x10]
  00b3:0e86  MOV AX,word ptr [BP + -0x30]
  00b3:0e89  ADD word ptr ES:[BX + 0x2e],AX
  00b3:0e8d  LES BX,[BP + 0x10]
  00b3:0e90  MOV AX,word ptr [BP + -0x32]
  00b3:0e93  ADD word ptr ES:[BX + 0x30],AX
  00b3:0e97  LES BX,[BP + 0x10]
  00b3:0e9a  MOV AX,word ptr [BP + -0x30]
  00b3:0e9d  ADD word ptr ES:[BX + 0x32],AX
  00b3:0ea1  LES BX,[BP + 0x10]
  00b3:0ea4  MOV AX,word ptr [BP + -0x32]
  00b3:0ea7  ADD word ptr ES:[BX + 0x34],AX
  00b3:0eab  LES BX,[BP + 0xc]
  00b3:0eae  MOV AX,word ptr ES:[BX]
  00b3:0eb1  LES BX,[BP + -0x4]
  00b3:0eb4  MOV word ptr ES:[BX + 0xa],AX
  00b3:0eb8  LES BX,[BP + -0x8]
  00b3:0ebb  MOV word ptr ES:[BX + 0xa],AX
  00b3:0ebf  LES BX,[BP + 0xc]
  00b3:0ec2  MOV AX,word ptr ES:[BX + 0x2]
  00b3:0ec6  LES BX,[BP + -0x4]
  00b3:0ec9  MOV word ptr ES:[BX + 0xc],AX
  00b3:0ecd  LES BX,[BP + -0x8]
  00b3:0ed0  MOV word ptr ES:[BX + 0xc],AX
  00b3:0ed4  LES BX,[BP + 0x14]
  00b3:0ed7  PUSH ES
  00b3:0ed8  PUSH BX
  00b3:0ed9  LES BX,[BP + 0x10]
  00b3:0edc  PUSH ES
  00b3:0edd  PUSH BX
  00b3:0ede  CALLF 0x00b3:03fe
  00b3:0ee3  MOV word ptr [BP + -0x34],AX
  00b3:0ee6  CMP AX,-0x1
  00b3:0ee9  JG 0x00b3:0f01
  00b3:0eeb  LES BX,[BP + 0x14]
  00b3:0eee  PUSH ES
  00b3:0eef  PUSH BX
  00b3:0ef0  LES BX,[BP + 0x10]
  00b3:0ef3  PUSH ES
  00b3:0ef4  PUSH BX
  00b3:0ef5  LES BX,[BP + 0xc]
  00b3:0ef8  PUSH ES
  00b3:0ef9  PUSH BX
  00b3:0efa  PUSH AX
  00b3:0efb  CALL 0x00b3:04d0
  00b3:0efe  JMP 0x00b3:0ff5
  00b3:0f01  LES BX,[BP + 0x10]
  00b3:0f04  LES BX,ES:[BX]
  00b3:0f07  PUSH ES
  00b3:0f08  PUSH BX
  00b3:0f09  LEA AX,[BP + -0x3a]
  00b3:0f0c  PUSH SS
  00b3:0f0d  PUSH AX
  00b3:0f0e  LEA AX,[BP + -0x2e]
  00b3:0f11  PUSH SS
  00b3:0f12  PUSH AX
  00b3:0f13  LEA AX,[BP + -0x28]
  00b3:0f16  PUSH SS
  00b3:0f17  PUSH AX
  00b3:0f18  CALLF 0x00af:0587
  00b3:0f1d  MOV word ptr [BP + -0x34],AX
  00b3:0f20  LES BX,[BP + 0x14]
  00b3:0f23  PUSH ES
  00b3:0f24  PUSH BX
  00b3:0f25  LES BX,[BP + 0x10]
  00b3:0f28  PUSH ES
  00b3:0f29  PUSH BX
  00b3:0f2a  CALLF 0x00b3:0c34
  00b3:0f2f  LES BX,[BP + 0x10]
  00b3:0f32  LES AX,ES:[BX]
  00b3:0f35  MOV word ptr [BP + -0x8],AX
  00b3:0f38  MOV word ptr [BP + -0x6],ES
  00b3:0f3b  LES BX,[BP + 0x14]
  00b3:0f3e  PUSH ES
  00b3:0f3f  PUSH BX
  00b3:0f40  LES BX,[BP + 0x10]
  00b3:0f43  LES BX,ES:[BX + 0x24]
  00b3:0f47  PUSH ES
  00b3:0f48  PUSH BX
  00b3:0f49  LES BX,[BP + 0x10]
  00b3:0f4c  LES BX,ES:[BX + 0x20]
  00b3:0f50  PUSH ES
  00b3:0f51  PUSH BX
  00b3:0f52  CALLF 0x0160:00cb
  00b3:0f57  MOV word ptr [BP + -0x34],AX
  00b3:0f5a  CMP AX,-0x1
  00b3:0f5d  JG 0x00b3:0f6a
  00b3:0f5f  LES BX,[BP + 0x14]
  00b3:0f62  PUSH ES
  00b3:0f63  PUSH BX
  00b3:0f64  PUSH AX
  00b3:0f65  CALLF 0x0182:0002
  00b3:0f6a  MOV AX,0x0
  00b3:0f6d  MOV DX,AX
  00b3:0f6f  LES BX,[BP + 0x10]
  00b3:0f72  MOV word ptr ES:[BX + 0x20],AX
  00b3:0f76  MOV word ptr ES:[BX + 0x22],DX
  00b3:0f7a  LES BX,[BP + 0x10]
  00b3:0f7d  MOV word ptr ES:[BX + 0x24],AX
  00b3:0f81  MOV word ptr ES:[BX + 0x26],DX
  00b3:0f85  MOV AX,word ptr [BP + -0x3a]
  00b3:0f88  LES BX,[BP + 0x8]
  00b3:0f8b  MOV word ptr ES:[BX],AX
  00b3:0f8e  MOV AX,word ptr [BP + -0x38]
  00b3:0f91  LES BX,[BP + 0x8]
  00b3:0f94  MOV word ptr ES:[BX + 0x2],AX
  00b3:0f98  LES BX,[BP + -0x8]
  00b3:0f9b  MOV AX,word ptr ES:[BX + 0xa]
  00b3:0f9f  LES BX,[BP + 0xc]
  00b3:0fa2  MOV word ptr ES:[BX],AX
  00b3:0fa5  LES BX,[BP + -0x8]
  00b3:0fa8  MOV AX,word ptr ES:[BX + 0xc]
  00b3:0fac  LES BX,[BP + 0xc]
  00b3:0faf  MOV word ptr ES:[BX + 0x2],AX
  00b3:0fb3  LES BX,[BP + 0x14]
  00b3:0fb6  PUSH ES
  00b3:0fb7  PUSH BX
  00b3:0fb8  LES BX,[BP + 0x10]
  00b3:0fbb  PUSH ES
  00b3:0fbc  PUSH BX
  00b3:0fbd  CALLF 0x00af:0359
  00b3:0fc2  LES BX,[BP + 0x10]
  00b3:0fc5  CMP byte ptr ES:[BX + 0x11],0xff
  00b3:0fca  JNZ 0x00b3:0fdc
  00b3:0fcc  LES BX,[BP + 0x14]
  00b3:0fcf  PUSH ES
  00b3:0fd0  PUSH BX
  00b3:0fd1  MOV AL,0x0
  00b3:0fd3  PUSH AX
  00b3:0fd4  MOV AL,0x1
  00b3:0fd6  PUSH AX
  00b3:0fd7  CALLF 0x006d:03e0
  00b3:0fdc  LES BX,[BP + 0x14]
  00b3:0fdf  PUSH ES
  00b3:0fe0  PUSH BX
  00b3:0fe1  MOV AL,0x1
  00b3:0fe3  PUSH AX
  00b3:0fe4  PUSH AX
  00b3:0fe5  CALLF 0x006d:03e0
  00b3:0fea  LES BX,[BP + 0x10]
  00b3:0fed  MOV byte ptr ES:[BX + 0x28],0x0
  00b3:0ff2  MOV AX,0x2
  00b3:0ff5  MOV SP,BP
  00b3:0ff7  POP BP
  00b3:0ff8  POP DS
  00b3:0ff9  RETF 0x10

FUN_00b3_0ffc:
  00b3:0ffc  PUSH BP
  00b3:0ffd  MOV BP,SP
  00b3:0fff  SUB SP,0xe
  00b3:1002  LES BX,[BP + 0x14]
  00b3:1005  CMP byte ptr ES:[BX + 0xe],0x3
  00b3:100a  JNZ 0x00b3:106d
  00b3:100c  LES BX,[BP + 0x18]
  00b3:100f  PUSH ES
  00b3:1010  PUSH BX
  00b3:1011  LES BX,[BP + 0x14]
  00b3:1014  PUSH word ptr ES:[BX + 0x1]
  00b3:1018  LEA AX,[BP + -0x4]
  00b3:101b  PUSH SS
  00b3:101c  PUSH AX
  00b3:101d  LEA AX,[BP + -0x8]
  00b3:1020  PUSH SS
  00b3:1021  PUSH AX
  00b3:1022  MOV AX,0xffff
  00b3:1025  PUSH AX
  00b3:1026  CALLF 0x015e:06cf
  00b3:102b  MOV word ptr [BP + -0xe],AX
  00b3:102e  CMP AX,-0x1
  00b3:1031  JG 0x00b3:1036
  00b3:1033  JMP 0x00b3:10cf
  00b3:1036  LES AX,[BP + -0x8]
  00b3:1039  PUSH ES
  00b3:103a  PUSH AX
  00b3:103b  MOV BX,AX
  00b3:103d  PUSH word ptr ES:[BX + 0x1]
  00b3:1041  CALLF 0x01e2:0002
  00b3:1046  MOV word ptr [BP + -0xc],BX
  00b3:1049  MOV word ptr [BP + -0xa],ES
  00b3:104c  PUSH ES
  00b3:104d  LES SI,[BP + 0x14]
  00b3:1050  MOV CX,word ptr ES:[SI + 0x1]
  00b3:1054  MOV DI,BX
  00b3:1056  PUSH DS
  00b3:1057  PUSH ES
  00b3:1058  MOV ES,word ptr [BP + -0x10]
  00b3:105b  POP DS
  00b3:105c  CLD
  00b3:105d  MOVSB.REP ES:DI,SI
  00b3:105f  POP DS
  00b3:1060  POP CX
  00b3:1061  LES BX,[BP + -0xc]
  00b3:1064  PUSH ES
  00b3:1065  PUSH BX
  00b3:1066  CALLF 0x01ce:0002
  00b3:106b  JMP 0x00b3:1076
  00b3:106d  LES AX,[BP + 0x14]
  00b3:1070  MOV word ptr [BP + -0xc],AX
  00b3:1073  MOV word ptr [BP + -0xa],ES
  00b3:1076  LES BX,[BP + -0xc]
  00b3:1079  PUSH ES
  00b3:107a  PUSH BX
  00b3:107b  LES BX,[BP + 0x18]
  00b3:107e  PUSH ES
  00b3:107f  PUSH BX
  00b3:1080  LES BX,[BP + 0x10]
  00b3:1083  PUSH word ptr ES:[BX]
  00b3:1086  PUSH word ptr ES:[BX + 0x2]
  00b3:108a  LES BX,[BP + 0xc]
  00b3:108d  PUSH ES
  00b3:108e  PUSH BX
  00b3:108f  LES AX,[BP + 0x8]
  00b3:1092  PUSH ES
  00b3:1093  PUSH AX
  00b3:1094  MOV BX,AX
  00b3:1096  LEA AX,[BX + 0x2]
  00b3:1099  PUSH ES
  00b3:109a  PUSH AX
  00b3:109b  CALLF 0x00b1:004d
  00b3:10a0  LES BX,[BP + 0x4]
  00b3:10a3  MOV byte ptr ES:[BX],AL
  00b3:10a6  LES BX,[BP + 0x14]
  00b3:10a9  CMP byte ptr ES:[BX + 0xe],0x3
  00b3:10ae  JNZ 0x00b3:10cc
  00b3:10b0  LES BX,[BP + 0x18]
  00b3:10b3  PUSH ES
  00b3:10b4  PUSH BX
  00b3:10b5  LES BX,[BP + -0x4]
  00b3:10b8  PUSH ES
  00b3:10b9  PUSH BX
  00b3:10ba  LES BX,[BP + -0x8]
  00b3:10bd  PUSH ES
  00b3:10be  PUSH BX
  00b3:10bf  CALLF 0x0160:00cb
  00b3:10c4  MOV word ptr [BP + -0xe],AX
  00b3:10c7  CMP AX,-0x1
  00b3:10ca  JLE 0x00b3:10cf
  00b3:10cc  MOV AX,0x2
  00b3:10cf  MOV SP,BP
  00b3:10d1  POP BP
  00b3:10d2  RET 0x18

DEWSEG_13_DEC_84_10d5:
  00b3:10d5  PUSH DS
  00b3:10d6  MOV DS,word ptr CS:[0x0]
  00b3:10db  PUSH BP
  00b3:10dc  MOV BP,SP
  00b3:10de  SUB SP,0x40
  00b3:10e1  LES BX,[BP + 0x14]
  00b3:10e4  LES BX,ES:[BX + 0x2]
  00b3:10e8  MOV word ptr [BP + -0x1c],BX
  00b3:10eb  MOV word ptr [BP + -0x1a],ES
  00b3:10ee  CMP byte ptr ES:[BX + 0x3],0x0
  00b3:10f3  JNZ 0x00b3:10fb
  00b3:10f5  MOV byte ptr [BP + -0x3f],0x3
  00b3:10f9  JMP 0x00b3:10ff
  00b3:10fb  MOV byte ptr [BP + -0x3f],0x4
  00b3:10ff  LES BX,[BP + 0x10]
  00b3:1102  LES AX,ES:[BX + 0x20]
  00b3:1106  MOV word ptr [BP + -0x20],AX
  00b3:1109  MOV word ptr [BP + -0x1e],ES
  00b3:110c  MOV DI,ES
  00b3:110e  OR DI,AX
  00b3:1110  JZ 0x00b3:1119
  00b3:1112  MOV BX,AX
  00b3:1114  MOV byte ptr ES:[BX + 0x5],0x0
  00b3:1119  LES BX,[BP + 0x14]
  00b3:111c  PUSH ES
  00b3:111d  PUSH BX
  00b3:111e  CALLF 0x004b:0002
  00b3:1123  LES BX,[BP + 0x14]
  00b3:1126  PUSH ES
  00b3:1127  PUSH BX
  00b3:1128  LES BX,[BP + -0x1c]
  00b3:112b  LEA AX,[BX + 0x14]
  00b3:112e  PUSH ES
  00b3:112f  PUSH AX
  00b3:1130  MOV AL,0x0
  00b3:1132  PUSH AX
  00b3:1133  MOV AX,0x0
  00b3:1136  MOV DX,AX
  00b3:1138  PUSH DX
  00b3:1139  PUSH AX
  00b3:113a  LEA AX,[BP + -0x24]
  00b3:113d  PUSH SS
  00b3:113e  PUSH AX
  00b3:113f  LEA AX,[BP + -0x28]
  00b3:1142  PUSH SS
  00b3:1143  PUSH AX
  00b3:1144  PUSH word ptr [BP + -0x3f]
  00b3:1147  CALLF 0x014c:0267
  00b3:114c  MOV word ptr [BP + -0x38],AX
  00b3:114f  LES AX,[BP + -0x20]
  00b3:1152  MOV DI,ES
  00b3:1154  OR DI,AX
  00b3:1156  JZ 0x00b3:1161
  00b3:1158  MOV BX,AX
  00b3:115a  MOV AL,byte ptr [BP + -0x3f]
  00b3:115d  MOV byte ptr ES:[BX + 0x5],AL
  00b3:1161  CMP word ptr [BP + -0x38],-0x1
  00b3:1165  JG 0x00b3:116d
  00b3:1167  MOV AX,0xfedb
  00b3:116a  JMP 0x00b3:153a
  00b3:116d  LES BX,[BP + -0x1c]
  00b3:1170  CMP byte ptr ES:[BX],0xff
  00b3:1174  JNZ 0x00b3:118f
  00b3:1176  LES BX,[BP + 0x14]
  00b3:1179  PUSH ES
  00b3:117a  PUSH BX
  00b3:117b  LES BX,[BP + -0x24]
  00b3:117e  PUSH ES
  00b3:117f  PUSH BX
  00b3:1180  LES BX,[BP + -0x1c]
  00b3:1183  LEA AX,[BX + 0x14]
  00b3:1186  PUSH ES
  00b3:1187  PUSH AX
  00b3:1188  CALLF 0x01d0:0002
  00b3:118d  JMP 0x00b3:119f
  00b3:118f  LES AX,[BP + -0x24]
  00b3:1192  PUSH ES
  00b3:1193  PUSH AX
  00b3:1194  MOV BX,AX
  00b3:1196  PUSH word ptr ES:[BX + 0x1]
  00b3:119a  CALLF 0x01e2:0002
  00b3:119f  MOV word ptr [BP + -0x2c],BX
  00b3:11a2  MOV word ptr [BP + -0x2a],ES
  00b3:11a5  MOV AX,word ptr [BP + -0x2a]
  00b3:11a8  OR AX,word ptr [BP + -0x2c]
  00b3:11ab  JNZ 0x00b3:11b0
  00b3:11ad  JMP 0x00b3:13e4
  00b3:11b0  LES BX,[BP + 0x14]
  00b3:11b3  PUSH ES
  00b3:11b4  PUSH BX
  00b3:11b5  LES BX,[BP + -0x2c]
  00b3:11b8  PUSH ES
  00b3:11b9  PUSH BX
  00b3:11ba  LES BX,[BP + -0x1c]
  00b3:11bd  LEA AX,[BX + 0x14]
  00b3:11c0  PUSH ES
  00b3:11c1  PUSH AX
  00b3:11c2  LEA AX,[BP + -0x36]
  00b3:11c5  PUSH SS
  00b3:11c6  PUSH AX
  00b3:11c7  LEA AX,[BP + -0x3c]
  00b3:11ca  PUSH SS
  00b3:11cb  PUSH AX
  00b3:11cc  LEA AX,[BP + -0x40]
  00b3:11cf  PUSH SS
  00b3:11d0  PUSH AX
  00b3:11d1  CALL 0x00b3:0ffc
  00b3:11d4  MOV word ptr [BP + -0x38],AX
  00b3:11d7  CMP AX,-0x1
  00b3:11da  JLE 0x00b3:116a
  00b3:11dc  CMP byte ptr [BP + -0x40],0xff
  00b3:11e0  JZ 0x00b3:11e5
  00b3:11e2  JMP 0x00b3:13e4
  00b3:11e5  LES BX,[BP + 0x14]
  00b3:11e8  PUSH ES
  00b3:11e9  PUSH BX
  00b3:11ea  LES BX,[BP + 0x10]
  00b3:11ed  PUSH ES
  00b3:11ee  PUSH BX
  00b3:11ef  CALLF 0x00af:021e
  00b3:11f4  MOV word ptr [BP + -0x38],AX
  00b3:11f7  CMP AX,-0x1
  00b3:11fa  JLE 0x00b3:11da
  00b3:11fc  LES BX,[BP + 0x10]
  00b3:11ff  LES AX,ES:[BX]
  00b3:1202  MOV word ptr [BP + -0xc],AX
  00b3:1205  MOV word ptr [BP + -0xa],ES
  00b3:1208  LES BX,[BP + -0x2c]
  00b3:120b  PUSH ES
  00b3:120c  PUSH BX
  00b3:120d  LES BX,[BP + -0xc]
  00b3:1210  PUSH ES
  00b3:1211  PUSH BX
  00b3:1212  MOV AX,0x0
  00b3:1215  PUSH AX
  00b3:1216  PUSH word ptr [BP + -0x36]
  00b3:1219  CALL 0x00b3:0579
  00b3:121c  MOV word ptr [BP + -0x38],AX
  00b3:121f  CMP AX,-0x1
  00b3:1222  JLE 0x00b3:11da
  00b3:1224  LES AX,[BP + -0xc]
  00b3:1227  PUSH ES
  00b3:1228  PUSH AX
  00b3:1229  MOV BX,AX
  00b3:122b  PUSH word ptr ES:[BX + 0x1]
  00b3:122f  CALLF 0x01e2:0002
  00b3:1234  MOV word ptr [BP + -0x8],BX
  00b3:1237  MOV word ptr [BP + -0x6],ES
  00b3:123a  LES BX,[BP + -0x2c]
  00b3:123d  PUSH ES
  00b3:123e  PUSH BX
  00b3:123f  LES BX,[BP + -0x8]
  00b3:1242  PUSH ES
  00b3:1243  PUSH BX
  00b3:1244  MOV AX,word ptr [BP + -0x36]
  00b3:1247  INC AX
  00b3:1248  PUSH AX
  00b3:1249  MOV AX,0x7fff
  00b3:124c  PUSH AX
  00b3:124d  CALL 0x00b3:0579
  00b3:1250  MOV word ptr [BP + -0x38],AX
  00b3:1253  CMP AX,-0x1
  00b3:1256  JLE 0x00b3:11da
  00b3:1258  LES AX,[BP + -0x8]
  00b3:125b  PUSH ES
  00b3:125c  PUSH AX
  00b3:125d  MOV BX,AX
  00b3:125f  PUSH word ptr ES:[BX + 0x1]
  00b3:1263  CALLF 0x01e2:0002
  00b3:1268  MOV word ptr [BP + -0x4],BX
  00b3:126b  MOV word ptr [BP + -0x2],ES
  00b3:126e  LES BX,[BP + -0x2c]
  00b3:1271  PUSH ES
  00b3:1272  PUSH BX
  00b3:1273  LES BX,[BP + -0x4]
  00b3:1276  PUSH ES
  00b3:1277  PUSH BX
  00b3:1278  PUSH word ptr [BP + -0x36]
  00b3:127b  MOV AX,0x1
  00b3:127e  PUSH AX
  00b3:127f  CALL 0x00b3:0579
  00b3:1282  MOV word ptr [BP + -0x38],AX
  00b3:1285  CMP AX,-0x1
  00b3:1288  JLE 0x00b3:1222
  00b3:128a  MOV AL,0xff
  00b3:128c  LES BX,[BP + 0x10]
  00b3:128f  MOV byte ptr ES:[BX + 0x29],AL
  00b3:1293  LES BX,[BP + 0x10]
  00b3:1296  MOV byte ptr ES:[BX + 0x28],AL
  00b3:129a  LES BX,[BP + 0x10]
  00b3:129d  MOV byte ptr ES:[BX + 0x11],AL
  00b3:12a1  MOV AX,word ptr [BP + -0x36]
  00b3:12a4  LES BX,[BP + 0x10]
  00b3:12a7  MOV word ptr ES:[BX + 0x2a],AX
  00b3:12ab  LES AX,[BP + -0x24]
  00b3:12ae  PUSH ES
  00b3:12af  LES BX,[BP + 0x10]
  00b3:12b2  MOV word ptr ES:[BX + 0x4],AX
  00b3:12b6  POP DX
  00b3:12b7  MOV word ptr ES:[BX + 0x6],DX
  00b3:12bb  LES AX,[BP + -0x28]
  00b3:12be  PUSH ES
  00b3:12bf  LES BX,[BP + 0x10]
  00b3:12c2  MOV word ptr ES:[BX + 0x8],AX
  00b3:12c6  POP DX
  00b3:12c7  MOV word ptr ES:[BX + 0xa],DX
  00b3:12cb  LES AX,[BP + -0x2c]
  00b3:12ce  PUSH ES
  00b3:12cf  LES BX,[BP + 0x10]
  00b3:12d2  MOV word ptr ES:[BX + 0xc],AX
  00b3:12d6  POP DX
  00b3:12d7  MOV word ptr ES:[BX + 0xe],DX
  00b3:12db  LES AX,[BP + -0x4]
  00b3:12de  PUSH ES
  00b3:12df  LES BX,[BP + 0x10]
  00b3:12e2  MOV word ptr ES:[BX],AX
  00b3:12e5  POP DX
  00b3:12e6  MOV word ptr ES:[BX + 0x2],DX
  00b3:12ea  LES AX,[BP + -0xc]
  00b3:12ed  PUSH ES
  00b3:12ee  LES BX,[BP + 0x10]
  00b3:12f1  MOV word ptr ES:[BX + 0x38],AX
  00b3:12f5  POP DX
  00b3:12f6  MOV word ptr ES:[BX + 0x3a],DX
  00b3:12fa  LES AX,[BP + -0x8]
  00b3:12fd  PUSH ES
  00b3:12fe  LES BX,[BP + 0x10]
  00b3:1301  MOV word ptr ES:[BX + 0x3c],AX
  00b3:1305  POP DX
  00b3:1306  MOV word ptr ES:[BX + 0x3e],DX
  00b3:130a  MOV AX,0x0
  00b3:130d  MOV DX,AX
  00b3:130f  LES BX,[BP + 0x10]
  00b3:1312  MOV word ptr ES:[BX + 0x40],AX
  00b3:1316  MOV word ptr ES:[BX + 0x42],DX
  00b3:131a  LES BX,[BP + 0x10]
  00b3:131d  LES BX,ES:[BX + 0x4]
  00b3:1321  PUSH ES
  00b3:1322  PUSH BX
  00b3:1323  LES BX,[BP + 0x10]
  00b3:1326  LES BX,ES:[BX + 0xc]
  00b3:132a  PUSH ES
  00b3:132b  PUSH BX
  00b3:132c  CALLF 0x00b1:0682
  00b3:1331  MOV word ptr [BP + -0x30],BX
  00b3:1334  MOV word ptr [BP + -0x2e],ES
  00b3:1337  MOV AX,ES
  00b3:1339  OR AX,BX
  00b3:133b  JNZ 0x00b3:1340
  00b3:133d  JMP 0x00b3:13e4
  00b3:1340  CMP word ptr [BP + -0x36],0x0
  00b3:1344  JNZ 0x00b3:135a
  00b3:1346  LES BX,[BP + -0x30]
  00b3:1349  CMP byte ptr ES:[BX + 0x4],0x5
  00b3:134e  JNZ 0x00b3:135a
  00b3:1350  LES BX,[BP + 0x10]
  00b3:1353  MOV byte ptr ES:[BX + 0x2c],0x0
  00b3:1358  JMP 0x00b3:1362
  00b3:135a  LES BX,[BP + 0x10]
  00b3:135d  MOV byte ptr ES:[BX + 0x2c],0xff
  00b3:1362  LES BX,[BP + -0x8]
  00b3:1365  PUSH ES
  00b3:1366  PUSH BX
  00b3:1367  MOV AX,0x12
  00b3:136a  PUSH AX
  00b3:136b  CALLF 0x01e2:0002
  00b3:1370  MOV word ptr [BP + -0x34],BX
  00b3:1373  MOV word ptr [BP + -0x32],ES
  00b3:1376  CMP byte ptr ES:[BX],0x4
  00b3:137a  JNZ 0x00b3:1390
  00b3:137c  LES BX,[BP + -0x30]
  00b3:137f  CMP byte ptr ES:[BX + 0xb],0x5
  00b3:1384  JNZ 0x00b3:1390
  00b3:1386  LES BX,[BP + 0x10]
  00b3:1389  MOV byte ptr ES:[BX + 0x2d],0x0
  00b3:138e  JMP 0x00b3:1398
  00b3:1390  LES BX,[BP + 0x10]
  00b3:1393  MOV byte ptr ES:[BX + 0x2d],0xff
  00b3:1398  LES BX,[BP + -0x4]
  00b3:139b  MOV AX,word ptr ES:[BX + 0xa]
  00b3:139f  LES BX,[BP + 0x8]
  00b3:13a2  MOV word ptr ES:[BX],AX
  00b3:13a5  LES BX,[BP + 0x10]
  00b3:13a8  MOV word ptr ES:[BX + 0x2e],AX
  00b3:13ac  LES BX,[BP + -0x4]
  00b3:13af  MOV AX,word ptr ES:[BX + 0xc]
  00b3:13b3  LES BX,[BP + 0x8]
  00b3:13b6  MOV word ptr ES:[BX + 0x2],AX
  00b3:13ba  LES BX,[BP + 0x10]
  00b3:13bd  MOV word ptr ES:[BX + 0x30],AX
  00b3:13c1  LES BX,[BP + -0x34]
  00b3:13c4  CMP byte ptr ES:[BX],0x4
  00b3:13c8  JNZ 0x00b3:1413
  00b3:13ca  LES BX,[BP + -0x4]
  00b3:13cd  PUSH ES
  00b3:13ce  PUSH BX
  00b3:13cf  MOV AX,0x12
  00b3:13d2  PUSH AX
  00b3:13d3  CALLF 0x01e2:0002
  00b3:13d8  MOV word ptr [BP + -0x34],BX
  00b3:13db  MOV word ptr [BP + -0x32],ES
  00b3:13de  CMP byte ptr ES:[BX],0x3
  00b3:13e2  JBE 0x00b3:13ea
  00b3:13e4  MOV AX,0xfeda
  00b3:13e7  JMP 0x00b3:153a
  00b3:13ea  LES BX,[BP + -0x34]
  00b3:13ed  MOV BL,byte ptr ES:[BX]
  00b3:13f0  MOV BH,0x0
  00b3:13f2  SHL BX,0x1
  00b3:13f4  JMP word ptr CS:[BX + 0x13f9]
  00b3:1401  DEC word ptr [BP + -0x3c]
  00b3:1404  JMP 0x00b3:1413
  00b3:1406  INC word ptr [BP + -0x3c]
  00b3:1409  JMP 0x00b3:1413
  00b3:140b  DEC word ptr [BP + -0x3a]
  00b3:140e  JMP 0x00b3:1413
  00b3:1410  INC word ptr [BP + -0x3a]
  00b3:1413  MOV AX,word ptr [BP + -0x3c]
  00b3:1416  LES BX,[BP + 0xc]
  00b3:1419  MOV word ptr ES:[BX],AX
  00b3:141c  LES BX,[BP + 0x10]
  00b3:141f  MOV word ptr ES:[BX + 0x32],AX
  00b3:1423  MOV AX,word ptr [BP + -0x3a]
  00b3:1426  LES BX,[BP + 0xc]
  00b3:1429  MOV word ptr ES:[BX + 0x2],AX
  00b3:142d  LES BX,[BP + 0x10]
  00b3:1430  MOV word ptr ES:[BX + 0x34],AX
  00b3:1434  CMP byte ptr [BP + -0x3f],0x3
  00b3:1438  JNZ 0x00b3:1465
  00b3:143a  LES BX,[BP + 0x14]
  00b3:143d  PUSH ES
  00b3:143e  PUSH BX
  00b3:143f  MOV AX,0x0
  00b3:1442  PUSH DS
  00b3:1443  PUSH AX
  00b3:1444  MOV AL,0x57
  00b3:1446  PUSH AX
  00b3:1447  LES BX,[BP + -0x4]
  00b3:144a  LEA AX,[BX + 0x7]
  00b3:144d  PUSH ES
  00b3:144e  PUSH AX
  00b3:144f  CALLF 0x0019:0239
  00b3:1454  MOV word ptr [BP + -0x38],AX
  00b3:1457  LES BX,[BP + -0x2c]
  00b3:145a  MOV word ptr ES:[BX + 0x5],0x9
  00b3:1460  MOV AX,0x8
  00b3:1463  JMP 0x00b3:148e
  00b3:1465  LES BX,[BP + 0x14]
  00b3:1468  PUSH ES
  00b3:1469  PUSH BX
  00b3:146a  MOV AX,0xf
  00b3:146d  PUSH DS
  00b3:146e  PUSH AX
  00b3:146f  MOV AL,0x57
  00b3:1471  PUSH AX
  00b3:1472  LES BX,[BP + -0x4]
  00b3:1475  LEA AX,[BX + 0x7]
  00b3:1478  PUSH ES
  00b3:1479  PUSH AX
  00b3:147a  CALLF 0x0019:0239
  00b3:147f  MOV word ptr [BP + -0x38],AX
  00b3:1482  LES BX,[BP + -0x2c]
  00b3:1485  MOV word ptr ES:[BX + 0x5],0x11
  00b3:148b  MOV AX,0x10
  00b3:148e  LES BX,[BP + -0x4]
  00b3:1491  MOV word ptr ES:[BX + 0x5],AX
  00b3:1495  LES BX,[BP + -0xc]
  00b3:1498  MOV word ptr ES:[BX + 0x5],AX
  00b3:149c  LES BX,[BP + -0x8]
  00b3:149f  MOV word ptr ES:[BX + 0x5],AX
  00b3:14a3  MOV AX,word ptr [BP + -0x38]
  00b3:14a6  CMP AX,-0x1
  00b3:14a9  JG 0x00b3:14ae
  00b3:14ab  JMP 0x00b3:153a
  00b3:14ae  LES BX,[BP + 0x14]
  00b3:14b1  PUSH ES
  00b3:14b2  PUSH BX
  00b3:14b3  LES BX,[BP + 0x10]
  00b3:14b6  LES BX,ES:[BX + 0x4]
  00b3:14ba  PUSH ES
  00b3:14bb  PUSH BX
  00b3:14bc  MOV AX,0x0
  00b3:14bf  PUSH AX
  00b3:14c0  CALLF 0x0112:0002
  00b3:14c5  LES BX,[BP + -0x2c]
  00b3:14c8  MOV AX,word ptr ES:[BX + 0x5]
  00b3:14cc  MOV word ptr [BP + -0x3e],AX
  00b3:14cf  MOV word ptr ES:[BX + 0x5],0x0
  00b3:14d5  LES BX,[BP + 0x14]
  00b3:14d8  PUSH ES
  00b3:14d9  PUSH BX
  00b3:14da  LES BX,[BP + 0x10]
  00b3:14dd  LES BX,ES:[BX + 0x4]
  00b3:14e1  PUSH ES
  00b3:14e2  PUSH BX
  00b3:14e3  MOV AX,0x7ffe
  00b3:14e6  PUSH AX
  00b3:14e7  CALLF 0x0112:0002
  00b3:14ec  MOV AX,word ptr [BP + -0x3e]
  00b3:14ef  LES BX,[BP + -0x2c]
  00b3:14f2  MOV word ptr ES:[BX + 0x5],AX
  00b3:14f6  LES BX,[BP + -0x2c]
  00b3:14f9  PUSH ES
  00b3:14fa  PUSH BX
  00b3:14fb  MOV AL,0x0
  00b3:14fd  PUSH AX
  00b3:14fe  CALLF 0x01a0:0002
  00b3:1503  LES BX,[BP + -0x2c]
  00b3:1506  MOV word ptr ES:[BX + 0x5],AX
  00b3:150a  LES BX,[BP + 0x14]
  00b3:150d  PUSH ES
  00b3:150e  PUSH BX
  00b3:150f  LES BX,[BP + 0x10]
  00b3:1512  PUSH ES
  00b3:1513  PUSH BX
  00b3:1514  CALLF 0x00af:0359
  00b3:1519  LES BX,[BP + 0x14]
  00b3:151c  PUSH ES
  00b3:151d  PUSH BX
  00b3:151e  MOV AL,0x0
  00b3:1520  PUSH AX
  00b3:1521  MOV AL,0x1
  00b3:1523  PUSH AX
  00b3:1524  CALLF 0x006d:03e0
  00b3:1529  LES BX,[BP + 0x14]
  00b3:152c  PUSH ES
  00b3:152d  PUSH BX
  00b3:152e  MOV AL,0x1
  00b3:1530  PUSH AX
  00b3:1531  PUSH AX
  00b3:1532  CALLF 0x006d:03e0
  00b3:1537  MOV AX,0x2
  00b3:153a  MOV SP,BP
  00b3:153c  POP BP
  00b3:153d  POP DS
  00b3:153e  RETF 0x10
