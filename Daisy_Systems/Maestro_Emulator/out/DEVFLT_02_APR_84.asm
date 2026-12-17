
caseD_40:
  00a7:0002  PUSH BP
  00a7:0003  MOV BP,SP
  00a7:0005  PUSH CX
  00a7:0006  LES BX,[BP + 0x6]
  00a7:0009  MOV AL,byte ptr ES:[BX + 0x3]
  00a7:000d  MOV AH,0x0
  00a7:000f  MOV SI,AX
  00a7:0011  LES BX,[BP + 0xa]
  00a7:0014  CMP byte ptr ES:[BX + SI + 0xc],0x0
  00a7:0019  JZ 0x00a7:002e
  00a7:001b  LES BX,[BP + 0x6]
  00a7:001e  MOV AX,word ptr ES:[BX + 0x7]
  00a7:0022  AND AX,0x4000
  00a7:0025  MOV CX,word ptr [BP + 0x4]
  00a7:0028  CMP AX,CX
  00a7:002a  JNZ 0x00a7:0033
  00a7:002c  OR CX,CX
  00a7:002e  JNZ 0x00a7:0033
  00a7:0030  JMP 0x00a7:00c3
  00a7:0033  LES BX,[BP + 0x6]
  00a7:0036  MOV AL,byte ptr ES:[BX + 0x3]
  00a7:003a  CMP AL,0x1
  00a7:003c  JZ 0x00a7:0040
  00a7:003e  CMP AL,0x8
  00a7:0040  JZ 0x00a7:00bf
  00a7:0042  LES BX,[BP + 0x6]
  00a7:0045  CMP byte ptr ES:[BX + 0x3],0x2
  00a7:004a  JNZ 0x00a7:005b
  00a7:004c  MOV AL,byte ptr ES:[BX + 0x4]
  00a7:0050  MOV AH,0x0
  00a7:0052  LES BX,[BP + 0xa]
  00a7:0055  MOV CX,word ptr ES:[BX + 0x6]
  00a7:0059  JMP 0x00a7:0072
  00a7:005b  LES BX,[BP + 0x6]
  00a7:005e  CMP byte ptr ES:[BX + 0x3],0x3
  00a7:0063  JNZ 0x00a7:007c
  00a7:0065  MOV AL,byte ptr ES:[BX + 0x4]
  00a7:0069  MOV AH,0x0
  00a7:006b  LES BX,[BP + 0xa]
  00a7:006e  MOV CX,word ptr ES:[BX + 0xa]
  00a7:0072  CMP AX,CX
  00a7:0074  JZ 0x00a7:007c
  00a7:0076  CMP CX,0xff
  00a7:007a  JNZ 0x00a7:00c3
  00a7:007c  LES BX,[BP + 0xa]
  00a7:007f  MOV AX,0xff
  00a7:0082  CMP word ptr ES:[BX + 0x8],AX
  00a7:0086  JZ 0x00a7:00c5
  00a7:0088  LES BX,[BP + 0x6]
  00a7:008b  MOV AX,word ptr ES:[BX + 0x14]
  00a7:008f  MUL word ptr ES:[BX + 0x12]
  00a7:0093  SHL AX,0x1
  00a7:0095  MOV SI,AX
  00a7:0097  MOV AX,word ptr ES:[BX + SI + 0x16]
  00a7:009b  MOV word ptr [BP + -0x2],AX
  00a7:009e  LES BX,[BP + 0xa]
  00a7:00a1  MOV CX,0xffff
  00a7:00a4  CMP word ptr ES:[BX + 0x8],CX
  00a7:00a8  JNZ 0x00a7:00ae
  00a7:00aa  CMP AX,CX
  00a7:00ac  JZ 0x00a7:00bf
  00a7:00ae  LES BX,[BP + 0xa]
  00a7:00b1  MOV AX,0xffff
  00a7:00b4  CMP word ptr ES:[BX + 0x8],AX
  00a7:00b8  JZ 0x00a7:00c3
  00a7:00ba  CMP word ptr [BP + -0x2],AX
  00a7:00bd  JZ 0x00a7:00c3
  00a7:00bf  MOV AL,0xff
  00a7:00c1  JMP 0x00a7:00c5
  00a7:00c3  MOV AL,0x0
  00a7:00c5  MOV SP,BP
  00a7:00c7  POP BP
  00a7:00c8  RET 0xa

DEVFLT_02_APR_84_00cb:
  00a7:00cb  PUSH DS
  00a7:00cc  MOV DS,word ptr CS:[0x0]
  00a7:00d1  PUSH BP
  00a7:00d2  MOV BP,SP
  00a7:00d4  PUSH CX
  00a7:00d5  PUSH CX
  00a7:00d6  MOV AX,word ptr [BP + 0x14]
  00a7:00d9  OR AX,word ptr [BP + 0x12]
  00a7:00dc  JZ 0x00a7:0116
  00a7:00de  LES BX,[BP + 0x12]
  00a7:00e1  PUSH ES
  00a7:00e2  PUSH BX
  00a7:00e3  LES BX,[BP + 0xe]
  00a7:00e6  PUSH ES
  00a7:00e7  PUSH BX
  00a7:00e8  MOV AL,0xff
  00a7:00ea  PUSH AX
  00a7:00eb  PUSH AX
  00a7:00ec  CALLF 0x0130:0002
  00a7:00f1  MOV word ptr [BP + 0xe],BX
  00a7:00f4  MOV word ptr [BP + 0x10],ES
  00a7:00f7  MOV AX,ES
  00a7:00f9  OR AX,BX
  00a7:00fb  JZ 0x00a7:0116
  00a7:00fd  LES BX,[BP + 0xa]
  00a7:0100  PUSH ES
  00a7:0101  PUSH BX
  00a7:0102  LES BX,[BP + 0xe]
  00a7:0105  PUSH ES
  00a7:0106  PUSH BX
  00a7:0107  PUSH word ptr [BP + 0x8]
  00a7:010a  CALL 0x00a7:0002
  00a7:010d  RCR AL,0x1
  00a7:010f  JNC 0x00a7:00de
  00a7:0111  LES BX,[BP + 0xe]
  00a7:0114  JMP 0x00a7:011b
  00a7:0116  MOV BX,0x0
  00a7:0119  MOV BX,ES
  00a7:011b  MOV SP,BP
  00a7:011d  POP BP
  00a7:011e  POP DS
  00a7:011f  RETF 0xe

FUN_00a7_0122:
  00a7:0122  PUSH BP
  00a7:0123  MOV BP,SP
  00a7:0125  SUB SP,0x12
  00a7:0128  LES BX,[BP + 0x4]
  00a7:012b  LES AX,ES:[BX]
  00a7:012e  MOV DI,ES
  00a7:0130  OR DI,AX
  00a7:0132  JZ 0x00a7:0156
  00a7:0134  LES BX,[BP + 0x10]
  00a7:0137  PUSH ES
  00a7:0138  PUSH BX
  00a7:0139  LES BX,[BP + 0x4]
  00a7:013c  LES BX,ES:[BX]
  00a7:013f  PUSH ES
  00a7:0140  PUSH BX
  00a7:0141  LEA AX,[BP + -0xa]
  00a7:0144  PUSH SS
  00a7:0145  PUSH AX
  00a7:0146  CALLF 0x0128:0002
  00a7:014b  MOV word ptr [BP + -0x10],AX
  00a7:014e  CMP AX,-0x1
  00a7:0151  JG 0x00a7:0156
  00a7:0153  JMP 0x00a7:022a
  00a7:0156  LES BX,[BP + 0x8]
  00a7:0159  LES AX,ES:[BX]
  00a7:015c  MOV word ptr [BP + -0x4],AX
  00a7:015f  MOV word ptr [BP + -0x2],ES
  00a7:0162  LES BX,[BP + 0xc]
  00a7:0165  CMP word ptr ES:[BX + 0x1a],0x6
  00a7:016a  JNZ 0x00a7:01ae
  00a7:016c  LES BX,[BP + -0x4]
  00a7:016f  PUSH ES
  00a7:0170  PUSH BX
  00a7:0171  LEA AX,[BP + -0xa]
  00a7:0174  PUSH SS
  00a7:0175  PUSH AX
  00a7:0176  LES BX,[BP + 0x10]
  00a7:0179  PUSH ES
  00a7:017a  PUSH BX
  00a7:017b  LES BX,[BP + 0xc]
  00a7:017e  PUSH word ptr ES:[BX + 0x2]
  00a7:0182  CALLF 0x0136:0002
  00a7:0187  MOV word ptr [BP + -0x4],BX
  00a7:018a  MOV word ptr [BP + -0x2],ES
  00a7:018d  MOV AX,ES
  00a7:018f  OR AX,BX
  00a7:0191  JZ 0x00a7:0204
  00a7:0193  PUSH word ptr [BP + -0xa]
  00a7:0196  LES BX,[BP + 0x10]
  00a7:0199  PUSH ES
  00a7:019a  PUSH BX
  00a7:019b  CALLF 0x0132:0002
  00a7:01a0  PUSH ES
  00a7:01a1  LES SI,[BP + 0x4]
  00a7:01a4  MOV word ptr ES:[SI],BX
  00a7:01a7  POP DX
  00a7:01a8  MOV word ptr ES:[SI + 0x2],DX
  00a7:01ac  JMP 0x00a7:0218
  00a7:01ae  LES BX,[BP + 0x4]
  00a7:01b1  LES AX,ES:[BX]
  00a7:01b4  MOV word ptr [BP + -0x8],AX
  00a7:01b7  MOV word ptr [BP + -0x6],ES
  00a7:01ba  LES BX,[BP + 0x10]
  00a7:01bd  PUSH ES
  00a7:01be  PUSH BX
  00a7:01bf  LES BX,[BP + 0xc]
  00a7:01c2  LEA AX,[BX + 0x1c]
  00a7:01c5  PUSH ES
  00a7:01c6  PUSH AX
  00a7:01c7  LES BX,[BP + 0xc]
  00a7:01ca  PUSH word ptr ES:[BX + 0x1a]
  00a7:01ce  MOV AX,0x0
  00a7:01d1  MOV DX,AX
  00a7:01d3  PUSH DX
  00a7:01d4  PUSH AX
  00a7:01d5  LEA AX,[BP + -0x4]
  00a7:01d8  PUSH SS
  00a7:01d9  PUSH AX
  00a7:01da  LEA AX,[BP + -0x8]
  00a7:01dd  PUSH SS
  00a7:01de  PUSH AX
  00a7:01df  PUSH word ptr ES:[BX + 0x2]
  00a7:01e3  LEA AX,[BX + 0x22]
  00a7:01e6  PUSH ES
  00a7:01e7  PUSH AX
  00a7:01e8  LES BX,[BP + 0xc]
  00a7:01eb  PUSH word ptr ES:[BX + 0x72]
  00a7:01ef  CALLF 0x014c:0002
  00a7:01f4  MOV word ptr [BP + -0x10],AX
  00a7:01f7  CMP AX,-0x1
  00a7:01fa  JLE 0x00a7:0204
  00a7:01fc  MOV AX,word ptr [BP + -0x2]
  00a7:01ff  OR AX,word ptr [BP + -0x4]
  00a7:0202  JNZ 0x00a7:0209
  00a7:0204  MOV AX,0x0
  00a7:0207  JMP 0x00a7:022a
  00a7:0209  LES AX,[BP + -0x8]
  00a7:020c  PUSH ES
  00a7:020d  LES BX,[BP + 0x4]
  00a7:0210  MOV word ptr ES:[BX],AX
  00a7:0213  POP DX
  00a7:0214  MOV word ptr ES:[BX + 0x2],DX
  00a7:0218  LES AX,[BP + -0x4]
  00a7:021b  PUSH ES
  00a7:021c  LES BX,[BP + 0x8]
  00a7:021f  MOV word ptr ES:[BX],AX
  00a7:0222  POP DX
  00a7:0223  MOV word ptr ES:[BX + 0x2],DX
  00a7:0227  MOV AX,0x2
  00a7:022a  MOV SP,BP
  00a7:022c  POP BP
  00a7:022d  RET 0x10

FUN_00a7_0230:
  00a7:0230  PUSH BP
  00a7:0231  MOV BP,SP
  00a7:0233  PUSH CX
  00a7:0234  PUSH CX
  00a7:0235  MOV word ptr [BP + -0x2],0x0
  00a7:023a  MOV AX,word ptr [BP + 0xa]
  00a7:023d  OR AX,word ptr [BP + 0x8]
  00a7:0240  JZ 0x00a7:0248
  00a7:0242  MOV AX,word ptr [BP + 0x6]
  00a7:0245  OR AX,word ptr [BP + 0x4]
  00a7:0248  JNZ 0x00a7:024d
  00a7:024a  JMP 0x00a7:02f8
  00a7:024d  LES BX,[BP + 0x8]
  00a7:0250  CMP byte ptr ES:[BX + 0x5],0x8
  00a7:0255  JA 0x00a7:025f
  00a7:0257  LES BX,[BP + 0x4]
  00a7:025a  CMP byte ptr ES:[BX + 0x3],0xa
  00a7:025f  JBE 0x00a7:0264
  00a7:0261  JMP 0x00a7:02f8
  00a7:0264  LES BX,[BP + 0x4]
  00a7:0267  MOV BL,byte ptr ES:[BX + 0x3]
  00a7:026b  MOV BH,0x0
  00a7:026d  SHL BX,0x1
  00a7:026f  JMP word ptr CS:[BX + 0x274]
  00a7:028a  LES BX,[BP + 0x8]
  00a7:028d  MOV BL,byte ptr ES:[BX + 0x5]
  00a7:0291  MOV BH,0x0
  00a7:0293  SHL BX,0x1
  00a7:0295  JMP word ptr CS:[BX + 0x29a]
  00a7:02ac  OR word ptr [BP + -0x2],0x8
  00a7:02b1  JMP 0x00a7:02e9
  00a7:02b3  OR word ptr [BP + -0x2],0x10
  00a7:02b8  JMP 0x00a7:02e9
  00a7:02ba  OR word ptr [BP + -0x2],0x4
  00a7:02bf  JMP 0x00a7:02e9
  00a7:02c1  OR word ptr [BP + -0x2],0x400
  00a7:02c6  JMP 0x00a7:02e9
  00a7:02c8  OR word ptr [BP + -0x2],0x200
  00a7:02cd  JMP 0x00a7:02e9
  00a7:02cf  OR word ptr [BP + -0x2],0x20
  00a7:02d4  JMP 0x00a7:02e9
  00a7:02d6  OR word ptr [BP + -0x2],0x8018
  00a7:02db  JMP 0x00a7:02e9
  00a7:02dd  OR word ptr [BP + -0x2],0x40
  00a7:02e2  JMP 0x00a7:02e9
  00a7:02e4  OR word ptr [BP + -0x2],0x2
  00a7:02e9  MOV AX,word ptr [BP + -0x2]
  00a7:02ec  LES BX,[BP + 0x4]
  00a7:02ef  MOV word ptr ES:[BX + 0x5],AX
  00a7:02f3  MOV AX,0x2
  00a7:02f6  JMP 0x00a7:02fb
  00a7:02f8  MOV AX,0xfe9c
  00a7:02fb  MOV SP,BP
  00a7:02fd  POP BP
  00a7:02fe  RET 0x8

FUN_00a7_0301:
  00a7:0301  PUSH BP
  00a7:0302  MOV BP,SP
  00a7:0304  PUSH CX
  00a7:0305  MOV word ptr [BP + -0x2],0x0
  00a7:030a  MOV AX,word ptr [BP + 0xe]
  00a7:030d  OR AX,word ptr [BP + 0xc]
  00a7:0310  JZ 0x00a7:032e
  00a7:0312  MOV AX,word ptr [BP + 0xa]
  00a7:0315  OR AX,word ptr [BP + 0x8]
  00a7:0318  JZ 0x00a7:032e
  00a7:031a  LES BX,[BP + 0xc]
  00a7:031d  CMP byte ptr ES:[BX + 0x5],0x8
  00a7:0322  JA 0x00a7:032e
  00a7:0324  LES BX,[BP + 0x8]
  00a7:0327  CMP byte ptr ES:[BX + 0x3],0xa
  00a7:032c  JBE 0x00a7:0333
  00a7:032e  MOV AX,0xfe9c
  00a7:0331  JMP 0x00a7:0398
  00a7:0333  LES BX,[BP + 0x8]
  00a7:0336  CMP byte ptr ES:[BX + 0x3],0x1
  00a7:033b  JNZ 0x00a7:0358
  00a7:033d  LES BX,[BP + 0x4]
  00a7:0340  PUSH BX
  00a7:0341  PUSH ES
  00a7:0342  LES BX,[BP + 0xc]
  00a7:0345  MOV AL,byte ptr ES:[BX + 0x5]
  00a7:0349  MOV AH,0x0
  00a7:034b  MOV SI,AX
  00a7:034d  POP DI
  00a7:034e  POP BX
  00a7:034f  MOV DI,ES
  00a7:0351  MOV AL,byte ptr ES:[BX + SI + 0x89]
  00a7:0356  JMP 0x00a7:0371
  00a7:0358  LES BX,[BP + 0x4]
  00a7:035b  PUSH BX
  00a7:035c  PUSH ES
  00a7:035d  LES BX,[BP + 0x8]
  00a7:0360  MOV AL,byte ptr ES:[BX + 0x3]
  00a7:0364  MOV AH,0x0
  00a7:0366  MOV SI,AX
  00a7:0368  POP DI
  00a7:0369  POP BX
  00a7:036a  MOV DI,ES
  00a7:036c  MOV AL,byte ptr ES:[BX + SI + 0x92]
  00a7:0371  MOV AH,0x0
  00a7:0373  MOV word ptr [BP + -0x2],AX
  00a7:0376  MOV AX,word ptr [BP + -0x2]
  00a7:0379  CMP AX,0x3
  00a7:037c  JA 0x00a7:0395
  00a7:037e  LES BX,[BP + 0x8]
  00a7:0381  MOV CX,word ptr ES:[BX + 0x7]
  00a7:0385  AND CX,0x5fff
  00a7:0389  SHL AX,0x1
  00a7:038b  MOV SI,AX
  00a7:038d  OR CX,word ptr [SI + 0x0]
  00a7:0391  MOV word ptr ES:[BX + 0x7],CX
  00a7:0395  MOV AX,0x2
  00a7:0398  MOV SP,BP
  00a7:039a  POP BP
  00a7:039b  RET 0xc

FUN_00a7_039e:
  00a7:039e  PUSH BP
  00a7:039f  MOV BP,SP
  00a7:03a1  CMP word ptr [BP + 0x4],0x0
  00a7:03a5  JNZ 0x00a7:03bd
  00a7:03a7  LES BX,[BP + 0x6]
  00a7:03aa  MOV AX,word ptr ES:[BX + 0x7]
  00a7:03ae  PUSH AX
  00a7:03af  AND AX,0x1ff8
  00a7:03b2  POP DX
  00a7:03b3  AND DX,0x7
  00a7:03b7  MOV CL,0x3
  00a7:03b9  ROR DX,CL
  00a7:03bb  JMP 0x00a7:03d4
  00a7:03bd  LES BX,[BP + 0x6]
  00a7:03c0  MOV AX,word ptr ES:[BX + 0x7]
  00a7:03c4  PUSH AX
  00a7:03c5  AND AX,0x1ff8
  00a7:03c8  OR AX,word ptr [BP + 0x4]
  00a7:03cb  POP DX
  00a7:03cc  AND DX,0xe000
  00a7:03d0  MOV CL,0x3
  00a7:03d2  ROL DX,CL
  00a7:03d4  OR AX,DX
  00a7:03d6  POP BP
  00a7:03d7  RET 0x6

FUN_00a7_03da:
  00a7:03da  PUSH BP
  00a7:03db  MOV BP,SP
  00a7:03dd  SUB SP,0x8
  00a7:03e0  MOV AX,word ptr [BP + 0xe]
  00a7:03e3  OR AX,word ptr [BP + 0xc]
  00a7:03e6  JNZ 0x00a7:03ee
  00a7:03e8  MOV AX,0x0
  00a7:03eb  JMP 0x00a7:0555
  00a7:03ee  MOV word ptr [BP + -0x6],0x0
  00a7:03f3  MOV AX,0x0
  00a7:03f6  MOV DX,AX
  00a7:03f8  MOV word ptr [BP + -0x4],AX
  00a7:03fb  MOV word ptr [BP + -0x2],DX
  00a7:03fe  LES BX,[BP + 0xc]
  00a7:0401  PUSH ES
  00a7:0402  PUSH BX
  00a7:0403  LES BX,[BP + -0x4]
  00a7:0406  PUSH ES
  00a7:0407  PUSH BX
  00a7:0408  LES BX,[BP + 0x8]
  00a7:040b  PUSH ES
  00a7:040c  PUSH BX
  00a7:040d  PUSH word ptr [BP + 0x6]
  00a7:0410  CALLF 0x00a7:00cb
  00a7:0415  MOV word ptr [BP + -0x4],BX
  00a7:0418  MOV word ptr [BP + -0x2],ES
  00a7:041b  MOV AX,ES
  00a7:041d  OR AX,BX
  00a7:041f  JZ 0x00a7:0493
  00a7:0421  CMP word ptr [BP + 0x4],0x2
  00a7:0425  JZ 0x00a7:042a
  00a7:0427  JMP 0x00a7:04b4
  00a7:042a  CMP word ptr [BP + 0x6],0x0
  00a7:042e  JNZ 0x00a7:0453
  00a7:0430  CMP word ptr ES:[BX + 0x5],0x2000
  00a7:0436  JNZ 0x00a7:0440
  00a7:0438  MOV word ptr ES:[BX + 0x5],0x8000
  00a7:043e  JMP 0x00a7:0449
  00a7:0440  LES BX,[BP + -0x4]
  00a7:0443  AND word ptr ES:[BX + 0x5],0xdfff
  00a7:0449  LES BX,[BP + -0x4]
  00a7:044c  PUSH ES
  00a7:044d  PUSH BX
  00a7:044e  MOV AX,0x0
  00a7:0451  JMP 0x00a7:04a7
  00a7:0453  LES BX,[BP + -0x4]
  00a7:0456  OR word ptr ES:[BX + 0x5],0x2000
  00a7:045c  LES SI,[BP + 0x8]
  00a7:045f  CMP byte ptr ES:[SI + 0x88],0xff
  00a7:0465  JNZ 0x00a7:0496
  00a7:0467  LES BX,[BP + -0x4]
  00a7:046a  PUSH ES
  00a7:046b  PUSH BX
  00a7:046c  PUSH word ptr [BP + 0x6]
  00a7:046f  CALL 0x00a7:039e
  00a7:0472  LES BX,[BP + -0x4]
  00a7:0475  MOV word ptr ES:[BX + 0x7],AX
  00a7:0479  LES BX,[BP + 0xc]
  00a7:047c  PUSH ES
  00a7:047d  PUSH BX
  00a7:047e  LES BX,[BP + -0x4]
  00a7:0481  PUSH ES
  00a7:0482  PUSH BX
  00a7:0483  LES BX,[BP + 0x8]
  00a7:0486  PUSH ES
  00a7:0487  PUSH BX
  00a7:0488  CALL 0x00a7:0301
  00a7:048b  MOV word ptr [BP + -0x8],AX
  00a7:048e  CMP AX,-0x1
  00a7:0491  JG 0x00a7:04df
  00a7:0493  JMP 0x00a7:0552
  00a7:0496  LES AX,[BP + -0x4]
  00a7:0499  PUSH ES
  00a7:049a  PUSH AX
  00a7:049b  MOV BX,AX
  00a7:049d  MOV AX,word ptr ES:[BX + 0x7]
  00a7:04a1  AND AX,0xe000
  00a7:04a4  OR AX,word ptr [BP + 0x6]
  00a7:04a7  PUSH AX
  00a7:04a8  CALL 0x00a7:039e
  00a7:04ab  LES BX,[BP + -0x4]
  00a7:04ae  MOV word ptr ES:[BX + 0x7],AX
  00a7:04b2  JMP 0x00a7:04df
  00a7:04b4  CMP word ptr [BP + 0x4],0x3
  00a7:04b8  JNZ 0x00a7:04e1
  00a7:04ba  LES BX,[BP + -0x4]
  00a7:04bd  CMP word ptr ES:[BX + 0x5],0x2000
  00a7:04c3  JNZ 0x00a7:04cd
  00a7:04c5  MOV word ptr ES:[BX + 0x5],0x8000
  00a7:04cb  JMP 0x00a7:04d6
  00a7:04cd  LES BX,[BP + -0x4]
  00a7:04d0  AND word ptr ES:[BX + 0x5],0xdfff
  00a7:04d6  LES BX,[BP + -0x4]
  00a7:04d9  AND word ptr ES:[BX + 0x7],0xbfff
  00a7:04df  JMP 0x00a7:054c
  00a7:04e1  LES BX,[BP + 0x8]
  00a7:04e4  CMP word ptr ES:[BX + 0x18],0xff
  00a7:04ea  JNZ 0x00a7:0501
  00a7:04ec  LES BX,[BP + -0x4]
  00a7:04ef  PUSH ES
  00a7:04f0  PUSH BX
  00a7:04f1  MOV AX,0x0
  00a7:04f4  PUSH AX
  00a7:04f5  CALL 0x00a7:039e
  00a7:04f8  LES BX,[BP + -0x4]
  00a7:04fb  MOV word ptr ES:[BX + 0x7],AX
  00a7:04ff  JMP 0x00a7:050a
  00a7:0501  LES BX,[BP + -0x4]
  00a7:0504  AND word ptr ES:[BX + 0x7],0xbfff
  00a7:050a  CMP word ptr [BP + 0x4],0x0
  00a7:050e  JNZ 0x00a7:0530
  00a7:0510  LES BX,[BP + 0xc]
  00a7:0513  PUSH ES
  00a7:0514  PUSH BX
  00a7:0515  LES BX,[BP + -0x4]
  00a7:0518  PUSH ES
  00a7:0519  PUSH BX
  00a7:051a  CALL 0x00a7:0230
  00a7:051d  MOV word ptr [BP + -0x8],AX
  00a7:0520  CMP AX,-0x1
  00a7:0523  JLE 0x00a7:0552
  00a7:0525  LES BX,[BP + -0x4]
  00a7:0528  OR word ptr ES:[BX + 0x5],0x2000
  00a7:052e  JMP 0x00a7:054c
  00a7:0530  LES BX,[BP + -0x4]
  00a7:0533  TEST word ptr ES:[BX + 0x5],0x7ffe
  00a7:0539  JZ 0x00a7:0543
  00a7:053b  MOV word ptr ES:[BX + 0x5],0x8000
  00a7:0541  JMP 0x00a7:054c
  00a7:0543  LES BX,[BP + -0x4]
  00a7:0546  MOV word ptr ES:[BX + 0x5],0x0
  00a7:054c  INC word ptr [BP + -0x6]
  00a7:054f  JMP 0x00a7:03fe
  00a7:0552  MOV AX,word ptr [BP + -0x6]
  00a7:0555  MOV SP,BP
  00a7:0557  POP BP
  00a7:0558  RET 0x10

FUN_00a7_055b:
  00a7:055b  PUSH BP
  00a7:055c  MOV BP,SP
  00a7:055e  LES BX,[BP + 0x8]
  00a7:0561  MOV AX,0xff
  00a7:0564  CMP word ptr ES:[BX + 0x2],AX
  00a7:0568  JNZ 0x00a7:0583
  00a7:056a  CMP word ptr ES:[BX + 0x4],AX
  00a7:056e  JNZ 0x00a7:0583
  00a7:0570  CMP word ptr ES:[BX + 0x8],AX
  00a7:0574  JNZ 0x00a7:0583
  00a7:0576  CMP word ptr ES:[BX + 0x1a],0x6
  00a7:057b  JNZ 0x00a7:0583
  00a7:057d  CMP word ptr [BP + 0x4],0x2
  00a7:0581  JZ 0x00a7:059f
  00a7:0583  CMP word ptr [BP + 0x6],0x0
  00a7:0587  JNZ 0x00a7:059d
  00a7:0589  CMP word ptr [BP + 0x4],0x0
  00a7:058d  JZ 0x00a7:059d
  00a7:058f  LES BX,[BP + 0x8]
  00a7:0592  CMP word ptr ES:[BX + 0x74],0x20
  00a7:0597  JLE 0x00a7:059d
  00a7:0599  MOV AL,0xff
  00a7:059b  JMP 0x00a7:059f
  00a7:059d  MOV AL,0x0
  00a7:059f  POP BP
  00a7:05a0  RET 0x8

FUN_00a7_05a3:
  00a7:05a3  PUSH BP
  00a7:05a4  MOV BP,SP
  00a7:05a6  SUB SP,0xe
  00a7:05a9  LES BX,[BP + 0x4]
  00a7:05ac  LES AX,ES:[BX]
  00a7:05af  MOV word ptr [BP + -0x4],AX
  00a7:05b2  MOV word ptr [BP + -0x2],ES
  00a7:05b5  MOV word ptr [BP + -0xe],0x0
  00a7:05ba  LES BX,[BP + 0x4]
  00a7:05bd  MOV AX,word ptr [BP + -0xe]
  00a7:05c0  CMP word ptr ES:[BX + 0x8],AX
  00a7:05c4  JBE 0x00a7:060f
  00a7:05c6  SHL AX,0x1
  00a7:05c8  SHL AX,0x1
  00a7:05ca  LES BX,[BP + -0x4]
  00a7:05cd  MOV SI,AX
  00a7:05cf  LES AX,ES:[BX + SI]
  00a7:05d2  MOV word ptr [BP + -0x8],AX
  00a7:05d5  MOV word ptr [BP + -0x6],ES
  00a7:05d8  MOV AX,0x0
  00a7:05db  MOV DX,AX
  00a7:05dd  MOV word ptr [BP + -0xc],AX
  00a7:05e0  MOV word ptr [BP + -0xa],DX
  00a7:05e3  LES BX,[BP + -0x8]
  00a7:05e6  PUSH ES
  00a7:05e7  PUSH BX
  00a7:05e8  LES BX,[BP + -0xc]
  00a7:05eb  PUSH ES
  00a7:05ec  PUSH BX
  00a7:05ed  MOV AL,0xff
  00a7:05ef  PUSH AX
  00a7:05f0  PUSH AX
  00a7:05f1  CALLF 0x0130:0002
  00a7:05f6  MOV word ptr [BP + -0xc],BX
  00a7:05f9  MOV word ptr [BP + -0xa],ES
  00a7:05fc  MOV AX,ES
  00a7:05fe  OR AX,BX
  00a7:0600  JZ 0x00a7:060a
  00a7:0602  AND word ptr ES:[BX + 0x5],0x7ffe
  00a7:0608  JMP 0x00a7:05e3
  00a7:060a  INC word ptr [BP + -0xe]
  00a7:060d  JMP 0x00a7:05ba
  00a7:060f  MOV SP,BP
  00a7:0611  POP BP
  00a7:0612  RET 0x4

FUN_00a7_0615:
  00a7:0615  PUSH BP
  00a7:0616  MOV BP,SP
  00a7:0618  SUB SP,0x2e
  00a7:061b  MOV AX,0x0
  00a7:061e  LES BX,[BP + 0x8]
  00a7:0621  MOV word ptr ES:[BX],AX
  00a7:0624  LES BX,[BP + 0x4]
  00a7:0627  MOV word ptr ES:[BX],AX
  00a7:062a  LEA DI,[BP + -0x22]
  00a7:062d  MOV CX,0x14
  00a7:0630  PUSH SS
  00a7:0631  POP ES
  00a7:0632  CLD
  00a7:0633  STOSB.REP ES:DI
  00a7:0635  LES BX,[BP + 0x10]
  00a7:0638  PUSH ES
  00a7:0639  PUSH BX
  00a7:063a  PUSH word ptr [BP + 0xe]
  00a7:063d  PUSH word ptr [BP + 0xc]
  00a7:0640  CALL 0x00a7:055b
  00a7:0643  MOV byte ptr [BP + -0x2d],AL
  00a7:0646  LEA AX,[BP + -0x22]
  00a7:0649  PUSH SS
  00a7:064a  PUSH AX
  00a7:064b  MOV AX,0x4
  00a7:064e  PUSH AX
  00a7:064f  PUSH AX
  00a7:0650  MOV AX,0x10
  00a7:0653  PUSH AX
  00a7:0654  PUSH AX
  00a7:0655  MOV AX,0x3fff
  00a7:0658  PUSH AX
  00a7:0659  CALLF 0x01b2:0002
  00a7:065e  MOV word ptr [BP + -0x2c],AX
  00a7:0661  CMP AX,-0x1
  00a7:0664  JG 0x00a7:0669
  00a7:0666  JMP 0x00a7:07f5
  00a7:0669  MOV AL,byte ptr [BP + -0x2d]
  00a7:066c  RCR AL,0x1
  00a7:066e  JNC 0x00a7:0677
  00a7:0670  MOV word ptr [BP + -0x28],0x2000
  00a7:0675  JMP 0x00a7:067c
  00a7:0677  MOV word ptr [BP + -0x28],0xa000
  00a7:067c  LES BX,[BP + 0x14]
  00a7:067f  PUSH ES
  00a7:0680  PUSH BX
  00a7:0681  PUSH word ptr [BP + -0x28]
  00a7:0684  CALLF 0x0045:079f
  00a7:0689  MOV word ptr [BP + -0x2c],AX
  00a7:068c  CMP AX,-0x1
  00a7:068f  JG 0x00a7:069c
  00a7:0691  LES BX,[BP + 0x14]
  00a7:0694  PUSH ES
  00a7:0695  PUSH BX
  00a7:0696  PUSH AX
  00a7:0697  CALLF 0x0182:0002
  00a7:069c  LES BX,[BP + 0x10]
  00a7:069f  LES AX,ES:[BX + 0x78]
  00a7:06a3  MOV word ptr [BP + -0xa],AX
  00a7:06a6  MOV word ptr [BP + -0x8],ES
  00a7:06a9  LES BX,[BP + 0x10]
  00a7:06ac  LES AX,ES:[BX + 0x7c]
  00a7:06b0  MOV word ptr [BP + -0xe],AX
  00a7:06b3  MOV word ptr [BP + -0xc],ES
  00a7:06b6  MOV word ptr [BP + -0x2c],0x2
  00a7:06bb  CMP word ptr [BP + -0x2c],0x2
  00a7:06bf  JGE 0x00a7:06c4
  00a7:06c1  JMP 0x00a7:0752
  00a7:06c4  LES BX,[BP + 0x14]
  00a7:06c7  PUSH ES
  00a7:06c8  PUSH BX
  00a7:06c9  LES BX,[BP + -0xa]
  00a7:06cc  PUSH ES
  00a7:06cd  PUSH BX
  00a7:06ce  LES BX,[BP + 0x10]
  00a7:06d1  PUSH ES
  00a7:06d2  PUSH BX
  00a7:06d3  PUSH word ptr [BP + 0xe]
  00a7:06d6  PUSH word ptr [BP + 0xc]
  00a7:06d9  CALL 0x00a7:03da
  00a7:06dc  MOV word ptr [BP + -0x2],AX
  00a7:06df  OR AX,AX
  00a7:06e1  JLE 0x00a7:0715
  00a7:06e3  LES BX,[BP + 0x8]
  00a7:06e6  ADD word ptr ES:[BX],AX
  00a7:06e9  LES BX,[BP + 0x4]
  00a7:06ec  INC word ptr ES:[BX]
  00a7:06ef  LEA AX,[BP + -0x22]
  00a7:06f2  PUSH SS
  00a7:06f3  PUSH AX
  00a7:06f4  LEA AX,[BP + -0x26]
  00a7:06f7  PUSH SS
  00a7:06f8  PUSH AX
  00a7:06f9  CALLF 0x01c6:0002
  00a7:06fe  MOV word ptr [BP + -0x2c],AX
  00a7:0701  CMP AX,0x2
  00a7:0704  JL 0x00a7:0715
  00a7:0706  LES AX,[BP + -0xa]
  00a7:0709  PUSH ES
  00a7:070a  LES BX,[BP + -0x26]
  00a7:070d  MOV word ptr ES:[BX],AX
  00a7:0710  POP DX
  00a7:0711  MOV word ptr ES:[BX + 0x2],DX
  00a7:0715  CMP word ptr [BP + -0x2c],0x2
  00a7:0719  JL 0x00a7:06bb
  00a7:071b  LES BX,[BP + 0x10]
  00a7:071e  LES AX,ES:[BX + 0x80]
  00a7:0723  MOV SI,ES
  00a7:0725  CMP SI,word ptr [BP + -0x8]
  00a7:0728  JNZ 0x00a7:072d
  00a7:072a  CMP AX,word ptr [BP + -0xa]
  00a7:072d  JNZ 0x00a7:0736
  00a7:072f  MOV word ptr [BP + -0x2c],0x0
  00a7:0734  JMP 0x00a7:06bb
  00a7:0736  LES BX,[BP + 0x14]
  00a7:0739  PUSH ES
  00a7:073a  PUSH BX
  00a7:073b  LES BX,[BP + 0x10]
  00a7:073e  PUSH ES
  00a7:073f  PUSH BX
  00a7:0740  LEA AX,[BP + -0xa]
  00a7:0743  PUSH SS
  00a7:0744  PUSH AX
  00a7:0745  LEA AX,[BP + -0xe]
  00a7:0748  PUSH SS
  00a7:0749  PUSH AX
  00a7:074a  CALL 0x00a7:0122
  00a7:074d  MOV word ptr [BP + -0x2c],AX
  00a7:0750  JMP 0x00a7:0734
  00a7:0752  CMP word ptr [BP + -0x2c],0x0
  00a7:0756  JNZ 0x00a7:075d
  00a7:0758  MOV word ptr [BP + -0x2c],0x2
  00a7:075d  CMP word ptr [BP + -0x1a],0x0
  00a7:0761  JZ 0x00a7:07c9
  00a7:0763  MOV AL,byte ptr [BP + -0x2d]
  00a7:0766  RCR AL,0x1
  00a7:0768  JNC 0x00a7:0779
  00a7:076a  LES BX,[BP + 0x14]
  00a7:076d  PUSH ES
  00a7:076e  PUSH BX
  00a7:076f  MOV AL,0x0
  00a7:0771  PUSH AX
  00a7:0772  CALLF 0x0045:021e
  00a7:0777  JMP 0x00a7:07b3
  00a7:0779  LES BX,[BP + 0x14]
  00a7:077c  PUSH ES
  00a7:077d  PUSH BX
  00a7:077e  MOV AL,0x0
  00a7:0780  PUSH AX
  00a7:0781  MOV AX,0x7ffe
  00a7:0784  PUSH AX
  00a7:0785  PUSH word ptr [BP + -0x1a]
  00a7:0788  LES BX,[BP + -0x22]
  00a7:078b  PUSH ES
  00a7:078c  PUSH BX
  00a7:078d  CALLF 0x0045:04af
  00a7:0792  MOV word ptr [BP + -0x2a],AX
  00a7:0795  CMP AX,-0x1
  00a7:0798  JG 0x00a7:07a5
  00a7:079a  LES BX,[BP + 0x14]
  00a7:079d  PUSH ES
  00a7:079e  PUSH BX
  00a7:079f  PUSH AX
  00a7:07a0  CALLF 0x0182:0002
  00a7:07a5  LES BX,[BP + 0x14]
  00a7:07a8  PUSH ES
  00a7:07a9  PUSH BX
  00a7:07aa  MOV AX,0x2000
  00a7:07ad  PUSH AX
  00a7:07ae  CALLF 0x0045:079f
  00a7:07b3  MOV word ptr [BP + -0x2a],AX
  00a7:07b6  MOV AX,word ptr [BP + -0x2a]
  00a7:07b9  CMP AX,-0x1
  00a7:07bc  JG 0x00a7:07c9
  00a7:07be  LES BX,[BP + 0x14]
  00a7:07c1  PUSH ES
  00a7:07c2  PUSH BX
  00a7:07c3  PUSH AX
  00a7:07c4  CALLF 0x0182:0002
  00a7:07c9  MOV byte ptr [BP + -0x2d],0x0
  00a7:07cd  LEA AX,[BP + -0x22]
  00a7:07d0  PUSH SS
  00a7:07d1  PUSH AX
  00a7:07d2  CALL 0x00a7:05a3
  00a7:07d5  LEA AX,[BP + -0x22]
  00a7:07d8  PUSH SS
  00a7:07d9  PUSH AX
  00a7:07da  CALLF 0x01b4:0002
  00a7:07df  MOV word ptr [BP + -0x2a],AX
  00a7:07e2  CMP AX,-0x1
  00a7:07e5  JG 0x00a7:07f2
  00a7:07e7  LES BX,[BP + 0x14]
  00a7:07ea  PUSH ES
  00a7:07eb  PUSH BX
  00a7:07ec  PUSH AX
  00a7:07ed  CALLF 0x0182:0002
  00a7:07f2  MOV AX,word ptr [BP + -0x2c]
  00a7:07f5  MOV SP,BP
  00a7:07f7  POP BP
  00a7:07f8  RET 0x14

DEVFLT_02_APR_84_07fb:
  00a7:07fb  PUSH DS
  00a7:07fc  MOV DS,word ptr CS:[0x0]
  00a7:0801  PUSH BP
  00a7:0802  MOV BP,SP
  00a7:0804  SUB SP,0xe
  00a7:0807  MOV AX,0x0
  00a7:080a  LES BX,[BP + 0xc]
  00a7:080d  MOV word ptr ES:[BX + 0x74],AX
  00a7:0811  MOV word ptr ES:[BX + 0x76],AX
  00a7:0815  MOV AX,word ptr ES:[BX + 0x7a]
  00a7:0819  OR AX,word ptr ES:[BX + 0x78]
  00a7:081d  JNZ 0x00a7:0898
  00a7:081f  MOV AX,0x0
  00a7:0822  MOV DX,AX
  00a7:0824  MOV word ptr [BP + -0x4],AX
  00a7:0827  MOV word ptr [BP + -0x2],DX
  00a7:082a  MOV word ptr [BP + -0x8],AX
  00a7:082d  MOV word ptr [BP + -0x6],DX
  00a7:0830  LES BX,[BP + 0x10]
  00a7:0833  PUSH ES
  00a7:0834  PUSH BX
  00a7:0835  LES BX,[BP + 0xc]
  00a7:0838  PUSH ES
  00a7:0839  PUSH BX
  00a7:083a  LEA AX,[BP + -0x4]
  00a7:083d  PUSH SS
  00a7:083e  PUSH AX
  00a7:083f  LEA AX,[BP + -0x8]
  00a7:0842  PUSH SS
  00a7:0843  PUSH AX
  00a7:0844  CALL 0x00a7:0122
  00a7:0847  MOV word ptr [BP + -0xe],AX
  00a7:084a  CMP AX,-0x1
  00a7:084d  JLE 0x00a7:0858
  00a7:084f  CMP word ptr [BP + -0xe],0x0
  00a7:0853  JNZ 0x00a7:085b
  00a7:0855  MOV AX,0x2
  00a7:0858  JMP 0x00a7:08e8
  00a7:085b  LES AX,[BP + -0x4]
  00a7:085e  PUSH ES
  00a7:085f  LES BX,[BP + 0xc]
  00a7:0862  MOV word ptr ES:[BX + 0x78],AX
  00a7:0866  POP DX
  00a7:0867  MOV word ptr ES:[BX + 0x7a],DX
  00a7:086b  PUSH ES
  00a7:086c  LES AX,[BP + -0x8]
  00a7:086f  PUSH ES
  00a7:0870  MOV ES,word ptr [BP + -0x10]
  00a7:0873  MOV word ptr ES:[BX + 0x7c],AX
  00a7:0877  POP DX
  00a7:0878  MOV word ptr ES:[BX + 0x7e],DX
  00a7:087c  MOV AX,0x0
  00a7:087f  MOV DX,AX
  00a7:0881  MOV word ptr ES:[BX + 0x80],AX
  00a7:0886  MOV word ptr ES:[BX + 0x82],DX
  00a7:088b  MOV word ptr ES:[BX + 0x84],AX
  00a7:0890  MOV word ptr ES:[BX + 0x86],DX
  00a7:0895  POP CX
  00a7:0896  JMP 0x00a7:08b7
  00a7:0898  LES BX,[BP + 0xc]
  00a7:089b  LES AX,ES:[BX + 0x78]
  00a7:089f  MOV word ptr [BP + -0x4],AX
  00a7:08a2  MOV word ptr [BP + -0x2],ES
  00a7:08a5  LES BX,[BP + 0xc]
  00a7:08a8  LES AX,ES:[BX + 0x7c]
  00a7:08ac  MOV word ptr [BP + -0x8],AX
  00a7:08af  MOV word ptr [BP + -0x6],ES
  00a7:08b2  MOV word ptr [BP + -0xe],0x2
  00a7:08b7  LES BX,[BP + 0x10]
  00a7:08ba  PUSH ES
  00a7:08bb  PUSH BX
  00a7:08bc  LES BX,[BP + 0xc]
  00a7:08bf  PUSH ES
  00a7:08c0  PUSH BX
  00a7:08c1  PUSH word ptr [BP + 0xa]
  00a7:08c4  PUSH word ptr [BP + 0x8]
  00a7:08c7  LEA AX,[BP + -0xa]
  00a7:08ca  PUSH SS
  00a7:08cb  PUSH AX
  00a7:08cc  LEA AX,[BP + -0xc]
  00a7:08cf  PUSH SS
  00a7:08d0  PUSH AX
  00a7:08d1  CALL 0x00a7:0615
  00a7:08d4  MOV word ptr [BP + -0xe],AX
  00a7:08d7  MOV CX,word ptr [BP + -0xa]
  00a7:08da  LES BX,[BP + 0xc]
  00a7:08dd  MOV word ptr ES:[BX + 0x76],CX
  00a7:08e1  MOV CX,word ptr [BP + -0xc]
  00a7:08e4  MOV word ptr ES:[BX + 0x74],CX
  00a7:08e8  MOV SP,BP
  00a7:08ea  POP BP
  00a7:08eb  POP DS
  00a7:08ec  RETF 0xc

DEVFLT_02_APR_84_08ef:
  00a7:08ef  PUSH DS
  00a7:08f0  MOV DS,word ptr CS:[0x0]
  00a7:08f5  PUSH BP
  00a7:08f6  MOV BP,SP
  00a7:08f8  SUB SP,0x6
  00a7:08fb  MOV word ptr [BP + -0x6],0x2
  00a7:0900  LES BX,[BP + 0xa]
  00a7:0903  MOV AX,word ptr ES:[BX + 0x7a]
  00a7:0907  OR AX,word ptr ES:[BX + 0x78]
  00a7:090b  JZ 0x00a7:0954
  00a7:090d  CMP word ptr ES:[BX + 0x74],0x0
  00a7:0912  JLE 0x00a7:0954
  00a7:0914  LES BX,[BP + 0xe]
  00a7:0917  PUSH ES
  00a7:0918  PUSH BX
  00a7:0919  LES BX,[BP + 0xa]
  00a7:091c  PUSH ES
  00a7:091d  PUSH BX
  00a7:091e  MOV AX,0x0
  00a7:0921  PUSH AX
  00a7:0922  PUSH word ptr [BP + 0x8]
  00a7:0925  LEA AX,[BP + -0x2]
  00a7:0928  PUSH SS
  00a7:0929  PUSH AX
  00a7:092a  LEA AX,[BP + -0x4]
  00a7:092d  PUSH SS
  00a7:092e  PUSH AX
  00a7:092f  CALL 0x00a7:0615
  00a7:0932  MOV word ptr [BP + -0x6],AX
  00a7:0935  CMP AX,0x2
  00a7:0938  JL 0x00a7:0954
  00a7:093a  LES BX,[BP + 0xa]
  00a7:093d  MOV AX,word ptr ES:[BX + 0x76]
  00a7:0941  CMP AX,word ptr [BP + -0x2]
  00a7:0944  JNZ 0x00a7:094f
  00a7:0946  MOV AX,word ptr ES:[BX + 0x74]
  00a7:094a  CMP AX,word ptr [BP + -0x4]
  00a7:094d  JZ 0x00a7:0954
  00a7:094f  MOV word ptr [BP + -0x6],0xfe48
  00a7:0954  MOV AX,0x0
  00a7:0957  LES BX,[BP + 0xa]
  00a7:095a  MOV word ptr ES:[BX + 0x74],AX
  00a7:095e  MOV word ptr ES:[BX + 0x76],AX
  00a7:0962  MOV AX,0x0
  00a7:0965  MOV DX,AX
  00a7:0967  MOV word ptr ES:[BX + 0x78],AX
  00a7:096b  MOV word ptr ES:[BX + 0x7a],DX
  00a7:096f  MOV word ptr ES:[BX + 0x7c],AX
  00a7:0973  MOV word ptr ES:[BX + 0x7e],DX
  00a7:0977  MOV word ptr ES:[BX + 0x80],AX
  00a7:097c  MOV word ptr ES:[BX + 0x82],DX
  00a7:0981  MOV word ptr ES:[BX + 0x84],AX
  00a7:0986  MOV word ptr ES:[BX + 0x86],DX
  00a7:098b  MOV AX,word ptr [BP + -0x6]
  00a7:098e  MOV SP,BP
  00a7:0990  POP BP
  00a7:0991  POP DS
  00a7:0992  RETF 0xa
