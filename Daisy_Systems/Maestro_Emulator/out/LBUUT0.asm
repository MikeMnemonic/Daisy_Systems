
LBUUT0_0002:
  00d6:0002  PUSH DS
  00d6:0003  MOV DS,word ptr CS:[0x0]
  00d6:0008  PUSH BP
  00d6:0009  MOV BP,SP
  00d6:000b  SUB SP,0x30
  00d6:000e  LES BX,[BP + 0x8]
  00d6:0011  MOV AX,word ptr ES:[BX + 0x2]
  00d6:0015  OR AX,word ptr ES:[BX]
  00d6:0018  JNZ 0x00d6:001d
  00d6:001a  JMP 0x00d6:01e2
  00d6:001d  LES BX,[BP + 0x8]
  00d6:0020  LES BX,ES:[BX]
  00d6:0023  MOV word ptr [BP + -0x4],BX
  00d6:0026  MOV word ptr [BP + -0x2],ES
  00d6:0029  LEA AX,[BX + 0x20]
  00d6:002c  MOV word ptr [BP + -0x8],AX
  00d6:002f  MOV word ptr [BP + -0x6],ES
  00d6:0032  LES BX,[BP + -0x4]
  00d6:0035  CMP byte ptr ES:[BX + 0x19],0x0
  00d6:003a  JNZ 0x00d6:003f
  00d6:003c  JMP 0x00d6:011b
  00d6:003f  MOV byte ptr ES:[BX + 0x18],0x0
  00d6:0044  LES BX,[BP + -0x4]
  00d6:0047  MOV AL,byte ptr ES:[BX + 0x19]
  00d6:004b  DEC AL
  00d6:004d  MOV CL,byte ptr ES:[BX + 0x18]
  00d6:0051  CMP AL,CL
  00d6:0053  JNC 0x00d6:0058
  00d6:0055  JMP 0x00d6:011b
  00d6:0058  MOV AX,CX
  00d6:005a  MOV CL,0x26
  00d6:005c  MUL CL
  00d6:005e  MOV SI,AX
  00d6:0060  LES BX,[BP + -0x8]
  00d6:0063  MOV DI,word ptr ES:[BX + SI + 0x2]
  00d6:0067  OR DI,word ptr ES:[BX + SI]
  00d6:006a  JNZ 0x00d6:006f
  00d6:006c  JMP 0x00d6:010f
  00d6:006f  MOV AX,0x0
  00d6:0072  MOV word ptr [BP + -0x2e],AX
  00d6:0075  MOV word ptr [BP + -0x2c],AX
  00d6:0078  LES SI,[BP + -0x4]
  00d6:007b  MOV AL,byte ptr ES:[SI + 0x18]
  00d6:007f  MUL CL
  00d6:0081  MOV DI,AX
  00d6:0083  LES BX,[BP + -0x8]
  00d6:0086  MOV AL,byte ptr ES:[BX + DI + 0x6]
  00d6:008a  MOV AH,0x0
  00d6:008c  MOV word ptr [BP + -0x2a],AX
  00d6:008f  LES SI,[BP + -0x4]
  00d6:0092  MOV AL,byte ptr ES:[SI + 0x18]
  00d6:0096  MUL CL
  00d6:0098  MOV DI,AX
  00d6:009a  LES BX,[BP + -0x8]
  00d6:009d  TEST word ptr ES:[BX + DI + 0x4],0x2
  00d6:00a3  JZ 0x00d6:00ce
  00d6:00a5  LES SI,[BP + -0x4]
  00d6:00a8  LES BX,ES:[SI]
  00d6:00ab  PUSH ES
  00d6:00ac  PUSH BX
  00d6:00ad  LES BX,[BP + -0x8]
  00d6:00b0  PUSH word ptr ES:[BX + DI + 0x2]
  00d6:00b4  PUSH word ptr ES:[BX + DI]
  00d6:00b7  LEA DX,[BP + -0x2e]
  00d6:00ba  PUSH SS
  00d6:00bb  PUSH DX
  00d6:00bc  LEA AX,[BX + DI + 0x6]
  00d6:00bf  PUSH ES
  00d6:00c0  PUSH AX
  00d6:00c1  LEA AX,[BP + -0x2a]
  00d6:00c4  PUSH SS
  00d6:00c5  PUSH AX
  00d6:00c6  CALLF 0x01f3:0048
  00d6:00cb  MOV word ptr [BP + -0x30],AX
  00d6:00ce  LES BX,[BP + -0x4]
  00d6:00d1  LES BX,ES:[BX]
  00d6:00d4  PUSH ES
  00d6:00d5  PUSH BX
  00d6:00d6  LES BX,[BP + -0x4]
  00d6:00d9  MOV AL,byte ptr ES:[BX + 0x18]
  00d6:00dd  MOV CL,0x26
  00d6:00df  MUL CL
  00d6:00e1  MOV SI,AX
  00d6:00e3  LES BX,[BP + -0x8]
  00d6:00e6  PUSH word ptr ES:[BX + SI + 0x2]
  00d6:00ea  PUSH word ptr ES:[BX + SI]
  00d6:00ed  CALLF 0x01f3:002d
  00d6:00f2  MOV word ptr [BP + -0x30],AX
  00d6:00f5  LES BX,[BP + -0x4]
  00d6:00f8  MOV AL,byte ptr ES:[BX + 0x18]
  00d6:00fc  MOV CL,0x26
  00d6:00fe  MUL CL
  00d6:0100  MOV SI,AX
  00d6:0102  LES BX,[BP + -0x8]
  00d6:0105  MOV DI,0x0
  00d6:0108  MOV word ptr ES:[BX + SI],DI
  00d6:010b  MOV word ptr ES:[BX + SI + 0x2],DI
  00d6:010f  LES BX,[BP + -0x4]
  00d6:0112  INC byte ptr ES:[BX + 0x18]
  00d6:0116  JZ 0x00d6:011b
  00d6:0118  JMP 0x00d6:0044
  00d6:011b  LES BX,[BP + -0x4]
  00d6:011e  MOV AX,word ptr ES:[BX + 0x4]
  00d6:0122  MOV DX,word ptr ES:[BX + 0x6]
  00d6:0126  OR DX,AX
  00d6:0128  JZ 0x00d6:0142
  00d6:012a  LES BX,ES:[BX]
  00d6:012d  PUSH ES
  00d6:012e  PUSH BX
  00d6:012f  LES BX,[BP + -0x4]
  00d6:0132  PUSH word ptr ES:[BX + 0x6]
  00d6:0136  PUSH word ptr ES:[BX + 0x4]
  00d6:013a  CALLF 0x01f3:002d
  00d6:013f  MOV word ptr [BP + -0x30],AX
  00d6:0142  LES BX,[BP + -0x4]
  00d6:0145  MOV AX,0x0
  00d6:0148  MOV word ptr ES:[BX + 0x4],AX
  00d6:014c  MOV word ptr ES:[BX + 0x6],AX
  00d6:0150  LES BX,[BP + -0x4]
  00d6:0153  LES AX,ES:[BX]
  00d6:0156  MOV DI,ES
  00d6:0158  OR DI,AX
  00d6:015a  JZ 0x00d6:0166
  00d6:015c  PUSH ES
  00d6:015d  PUSH AX
  00d6:015e  CALLF 0x01f3:0009
  00d6:0163  MOV word ptr [BP + -0x30],AX
  00d6:0166  MOV AX,0x0
  00d6:0169  MOV DX,AX
  00d6:016b  LES BX,[BP + -0x4]
  00d6:016e  MOV word ptr ES:[BX],AX
  00d6:0171  MOV word ptr ES:[BX + 0x2],DX
  00d6:0175  LES BX,[BP + -0x4]
  00d6:0178  LES AX,ES:[BX + 0x8]
  00d6:017c  MOV DI,ES
  00d6:017e  OR DI,AX
  00d6:0180  JZ 0x00d6:018c
  00d6:0182  PUSH ES
  00d6:0183  PUSH AX
  00d6:0184  CALLF 0x01fa:0090
  00d6:0189  MOV word ptr [BP + -0x30],AX
  00d6:018c  MOV AX,0x0
  00d6:018f  MOV DX,AX
  00d6:0191  LES BX,[BP + -0x4]
  00d6:0194  MOV word ptr ES:[BX + 0x8],AX
  00d6:0198  MOV word ptr ES:[BX + 0xa],DX
  00d6:019c  LES BX,[BP + -0x4]
  00d6:019f  LES AX,ES:[BX + 0xe]
  00d6:01a3  MOV DI,ES
  00d6:01a5  OR DI,AX
  00d6:01a7  JZ 0x00d6:01b3
  00d6:01a9  PUSH ES
  00d6:01aa  PUSH AX
  00d6:01ab  CALLF 0x01fa:0090
  00d6:01b0  MOV word ptr [BP + -0x30],AX
  00d6:01b3  MOV AX,0x0
  00d6:01b6  MOV DX,AX
  00d6:01b8  LES BX,[BP + -0x4]
  00d6:01bb  MOV word ptr ES:[BX + 0xe],AX
  00d6:01bf  MOV word ptr ES:[BX + 0x10],DX
  00d6:01c3  LES BX,[BP + 0x8]
  00d6:01c6  LES BX,ES:[BX]
  00d6:01c9  PUSH ES
  00d6:01ca  PUSH BX
  00d6:01cb  CALLF 0x01fa:0090
  00d6:01d0  MOV word ptr [BP + -0x30],AX
  00d6:01d3  MOV AX,0x0
  00d6:01d6  MOV DX,AX
  00d6:01d8  LES BX,[BP + 0x8]
  00d6:01db  MOV word ptr ES:[BX],AX
  00d6:01de  MOV word ptr ES:[BX + 0x2],DX
  00d6:01e2  MOV SP,BP
  00d6:01e4  POP BP
  00d6:01e5  POP DS
  00d6:01e6  RETF 0x4

FUN_00d6_01e9:
  00d6:01e9  PUSH BP
  00d6:01ea  MOV BP,SP
  00d6:01ec  SUB SP,0x32
  00d6:01ef  LES BX,[BP + 0x4]
  00d6:01f2  PUSH ES
  00d6:01f3  PUSH BX
  00d6:01f4  MOV CX,word ptr [BP + 0xa]
  00d6:01f7  ADD CX,0x21
  00d6:01fa  MOV AL,byte ptr [BP + 0xc]
  00d6:01fd  MOV AH,0x0
  00d6:01ff  MOV DX,0x26
  00d6:0202  MUL DX
  00d6:0204  ADD AX,CX
  00d6:0206  MOV DX,0x0
  00d6:0209  PUSH DX
  00d6:020a  PUSH AX
  00d6:020b  MOV AX,0x0
  00d6:020e  PUSH AX
  00d6:020f  CALLF 0x01fa:0087
  00d6:0214  MOV word ptr [BP + -0x30],AX
  00d6:0217  CMP AX,0x2
  00d6:021a  JZ 0x00d6:0222
  00d6:021c  MOV AX,0xfee9
  00d6:021f  JMP 0x00d6:039f
  00d6:0222  MOV CX,word ptr [BP + 0xa]
  00d6:0225  ADD CX,0x21
  00d6:0228  MOV AL,byte ptr [BP + 0xc]
  00d6:022b  MOV AH,0x0
  00d6:022d  MOV DX,0x26
  00d6:0230  MUL DX
  00d6:0232  ADD CX,AX
  00d6:0234  LES BX,[BP + 0x4]
  00d6:0237  LES DI,ES:[BX]
  00d6:023a  MOV AL,0x0
  00d6:023c  CLD
  00d6:023d  STOSB.REP ES:DI
  00d6:023f  LES BX,[BP + 0x4]
  00d6:0242  LES BX,ES:[BX]
  00d6:0245  MOV word ptr [BP + -0x24],BX
  00d6:0248  MOV word ptr [BP + -0x22],ES
  00d6:024b  LEA AX,[BX + 0x20]
  00d6:024e  MOV word ptr [BP + -0x28],AX
  00d6:0251  MOV word ptr [BP + -0x26],ES
  00d6:0254  MOV AL,byte ptr [BP + 0xc]
  00d6:0257  LES BX,[BP + -0x24]
  00d6:025a  MOV byte ptr ES:[BX + 0x19],AL
  00d6:025e  MOV AX,word ptr [BP + 0xa]
  00d6:0261  LES BX,[BP + -0x24]
  00d6:0264  MOV word ptr ES:[BX + 0x16],AX
  00d6:0268  LES BX,[BP + -0x24]
  00d6:026b  PUSH ES
  00d6:026c  PUSH BX
  00d6:026d  MOV AL,byte ptr [BP + 0xc]
  00d6:0270  MOV AH,0x0
  00d6:0272  MOV CX,0x26
  00d6:0275  MUL CX
  00d6:0277  ADD AX,0x21
  00d6:027a  PUSH AX
  00d6:027b  CALLF 0x01e2:0002
  00d6:0280  PUSH ES
  00d6:0281  LES SI,[BP + -0x24]
  00d6:0284  MOV word ptr ES:[SI + 0x12],BX
  00d6:0288  POP DX
  00d6:0289  MOV word ptr ES:[SI + 0x14],DX
  00d6:028d  LES BX,[BP + -0x24]
  00d6:0290  PUSH ES
  00d6:0291  PUSH BX
  00d6:0292  CALLF 0x01f3:0000
  00d6:0297  MOV word ptr [BP + -0x30],AX
  00d6:029a  CMP AX,0x2
  00d6:029d  JZ 0x00d6:02a4
  00d6:029f  MOV AX,0xfee7
  00d6:02a2  JMP 0x00d6:02fc
  00d6:02a4  LES BX,[BP + -0x24]
  00d6:02a7  MOV byte ptr ES:[BX + 0x18],0x0
  00d6:02ac  MOV AL,byte ptr [BP + 0xc]
  00d6:02af  DEC AL
  00d6:02b1  LES BX,[BP + -0x24]
  00d6:02b4  MOV CL,byte ptr ES:[BX + 0x18]
  00d6:02b8  CMP AL,CL
  00d6:02ba  JNC 0x00d6:02bf
  00d6:02bc  JMP 0x00d6:0394
  00d6:02bf  LES BX,ES:[BX]
  00d6:02c2  PUSH ES
  00d6:02c3  PUSH BX
  00d6:02c4  MOV CH,0x0
  00d6:02c6  SHL CX,0x1
  00d6:02c8  SHL CX,0x1
  00d6:02ca  MOV SI,CX
  00d6:02cc  LES BX,[BP + 0xe]
  00d6:02cf  LES BX,ES:[BX + SI]
  00d6:02d2  PUSH ES
  00d6:02d3  PUSH BX
  00d6:02d4  MOV AX,0x1
  00d6:02d7  PUSH AX
  00d6:02d8  LES BX,[BP + -0x24]
  00d6:02db  MOV AL,byte ptr ES:[BX + 0x18]
  00d6:02df  MOV CL,0x26
  00d6:02e1  MUL CL
  00d6:02e3  LES BX,[BP + -0x28]
  00d6:02e6  MOV SI,AX
  00d6:02e8  LEA AX,[BX + SI]
  00d6:02ea  PUSH ES
  00d6:02eb  PUSH AX
  00d6:02ec  CALLF 0x01f3:00bd
  00d6:02f1  MOV word ptr [BP + -0x30],AX
  00d6:02f4  CMP AX,0x2
  00d6:02f7  JZ 0x00d6:02fe
  00d6:02f9  MOV AX,0xfeff
  00d6:02fc  JMP 0x00d6:034f
  00d6:02fe  MOV AX,0x0
  00d6:0301  MOV word ptr [BP + -0x2c],AX
  00d6:0304  MOV word ptr [BP + -0x2a],AX
  00d6:0307  MOV word ptr [BP + -0x2e],0x20
  00d6:030c  LES BX,[BP + -0x24]
  00d6:030f  LES BX,ES:[BX]
  00d6:0312  PUSH ES
  00d6:0313  PUSH BX
  00d6:0314  LES BX,[BP + -0x24]
  00d6:0317  MOV AL,byte ptr ES:[BX + 0x18]
  00d6:031b  MOV CL,0x26
  00d6:031d  MUL CL
  00d6:031f  MOV SI,AX
  00d6:0321  LES BX,[BP + -0x28]
  00d6:0324  PUSH word ptr ES:[BX + SI + 0x2]
  00d6:0328  PUSH word ptr ES:[BX + SI]
  00d6:032b  LEA DX,[BP + -0x2c]
  00d6:032e  PUSH SS
  00d6:032f  PUSH DX
  00d6:0330  LEA AX,[BX + SI + 0x6]
  00d6:0333  PUSH ES
  00d6:0334  PUSH AX
  00d6:0335  LEA AX,[BP + -0x2e]
  00d6:0338  PUSH SS
  00d6:0339  PUSH AX
  00d6:033a  LEA AX,[BP + -0x31]
  00d6:033d  PUSH SS
  00d6:033e  PUSH AX
  00d6:033f  CALLF 0x01f3:003f
  00d6:0344  MOV word ptr [BP + -0x30],AX
  00d6:0347  CMP AX,0x2
  00d6:034a  JZ 0x00d6:0351
  00d6:034c  MOV AX,0xfefe
  00d6:034f  JMP 0x00d6:039f
  00d6:0351  LES BX,[BP + -0x24]
  00d6:0354  MOV AL,byte ptr ES:[BX + 0x18]
  00d6:0358  MOV CL,0x26
  00d6:035a  MUL CL
  00d6:035c  LES BX,[BP + -0x28]
  00d6:035f  MOV SI,AX
  00d6:0361  MOV AL,byte ptr ES:[BX + SI + 0x8]
  00d6:0365  MOV AH,0x0
  00d6:0367  CMP AX,word ptr [BP + 0xa]
  00d6:036a  JBE 0x00d6:0371
  00d6:036c  MOV AX,0xfef3
  00d6:036f  JMP 0x00d6:039f
  00d6:0371  LES BX,[BP + -0x24]
  00d6:0374  MOV AL,byte ptr ES:[BX + 0x18]
  00d6:0378  MOV CL,0x26
  00d6:037a  MUL CL
  00d6:037c  MOV SI,AX
  00d6:037e  LES BX,[BP + -0x28]
  00d6:0381  MOV AX,word ptr [BP + 0x8]
  00d6:0384  OR word ptr ES:[BX + SI + 0x4],AX
  00d6:0388  LES BX,[BP + -0x24]
  00d6:038b  INC byte ptr ES:[BX + 0x18]
  00d6:038f  JZ 0x00d6:0394
  00d6:0391  JMP 0x00d6:02ac
  00d6:0394  LES BX,[BP + -0x24]
  00d6:0397  MOV byte ptr ES:[BX + 0x18],0x0
  00d6:039c  MOV AX,0x2
  00d6:039f  MOV SP,BP
  00d6:03a1  POP BP
  00d6:03a2  RET 0xe

LBUUT0_03a5:
  00d6:03a5  PUSH DS
  00d6:03a6  MOV DS,word ptr CS:[0x0]
  00d6:03ab  PUSH BP
  00d6:03ac  MOV BP,SP
  00d6:03ae  PUSH CX
  00d6:03af  LES BX,[BP + 0x10]
  00d6:03b2  PUSH ES
  00d6:03b3  PUSH BX
  00d6:03b4  PUSH word ptr [BP + 0xe]
  00d6:03b7  PUSH word ptr [BP + 0xc]
  00d6:03ba  MOV AX,0x0
  00d6:03bd  PUSH AX
  00d6:03be  LES BX,[BP + 0x8]
  00d6:03c1  PUSH ES
  00d6:03c2  PUSH BX
  00d6:03c3  CALL 0x00d6:01e9
  00d6:03c6  MOV word ptr [BP + -0x2],AX
  00d6:03c9  CMP AX,0x2
  00d6:03cc  JZ 0x00d6:03d8
  00d6:03ce  LES BX,[BP + 0x8]
  00d6:03d1  PUSH ES
  00d6:03d2  PUSH BX
  00d6:03d3  CALLF 0x00d6:0002
  00d6:03d8  MOV AX,word ptr [BP + -0x2]
  00d6:03db  MOV SP,BP
  00d6:03dd  POP BP
  00d6:03de  POP DS
  00d6:03df  RETF 0xc

LBUUT0_03e2:
  00d6:03e2  PUSH DS
  00d6:03e3  MOV DS,word ptr CS:[0x0]
  00d6:03e8  PUSH BP
  00d6:03e9  MOV BP,SP
  00d6:03eb  SUB SP,0x2e
  00d6:03ee  LES BX,[BP + 0x8]
  00d6:03f1  LEA AX,[BX + 0x20]
  00d6:03f4  MOV word ptr [BP + -0x4],AX
  00d6:03f7  MOV word ptr [BP + -0x2],ES
  00d6:03fa  MOV word ptr [BP + -0x2c],0x2
  00d6:03ff  LES BX,[BP + 0x8]
  00d6:0402  MOV byte ptr ES:[BX + 0x18],0x0
  00d6:0407  LES BX,[BP + 0x8]
  00d6:040a  MOV AL,byte ptr ES:[BX + 0x19]
  00d6:040e  DEC AL
  00d6:0410  CMP AL,byte ptr ES:[BX + 0x18]
  00d6:0414  JC 0x00d6:0477
  00d6:0416  MOV AX,0x0
  00d6:0419  MOV word ptr [BP + -0x28],AX
  00d6:041c  MOV word ptr [BP + -0x26],AX
  00d6:041f  MOV AL,byte ptr ES:[BX + 0x18]
  00d6:0423  MOV CL,0x26
  00d6:0425  MUL CL
  00d6:0427  LES BX,[BP + -0x4]
  00d6:042a  MOV SI,AX
  00d6:042c  MOV AL,byte ptr ES:[BX + SI + 0x6]
  00d6:0430  MOV AH,0x0
  00d6:0432  MOV word ptr [BP + -0x2a],AX
  00d6:0435  LES SI,[BP + 0x8]
  00d6:0438  LES BX,ES:[SI]
  00d6:043b  PUSH ES
  00d6:043c  PUSH BX
  00d6:043d  LES BX,[BP + 0x8]
  00d6:0440  MOV AL,byte ptr ES:[BX + 0x18]
  00d6:0444  MUL CL
  00d6:0446  MOV SI,AX
  00d6:0448  LES BX,[BP + -0x4]
  00d6:044b  PUSH word ptr ES:[BX + SI + 0x2]
  00d6:044f  PUSH word ptr ES:[BX + SI]
  00d6:0452  LEA DX,[BP + -0x28]
  00d6:0455  PUSH SS
  00d6:0456  PUSH DX
  00d6:0457  LEA AX,[BX + SI + 0x6]
  00d6:045a  PUSH ES
  00d6:045b  PUSH AX
  00d6:045c  LEA AX,[BP + -0x2a]
  00d6:045f  PUSH SS
  00d6:0460  PUSH AX
  00d6:0461  CALLF 0x01f3:0048
  00d6:0466  MOV word ptr [BP + -0x2c],AX
  00d6:0469  CMP AX,0x2
  00d6:046c  JNZ 0x00d6:048c
  00d6:046e  LES BX,[BP + 0x8]
  00d6:0471  INC byte ptr ES:[BX + 0x18]
  00d6:0475  JNZ 0x00d6:0407
  00d6:0477  LES BX,[BP + 0x8]
  00d6:047a  LES BX,ES:[BX]
  00d6:047d  PUSH ES
  00d6:047e  PUSH BX
  00d6:047f  CALLF 0x01f3:0012
  00d6:0484  MOV word ptr [BP + -0x2c],AX
  00d6:0487  CMP AX,0x2
  00d6:048a  JZ 0x00d6:0491
  00d6:048c  MOV AX,0xfefd
  00d6:048f  JMP 0x00d6:049c
  00d6:0491  LES BX,[BP + 0x8]
  00d6:0494  MOV byte ptr ES:[BX + 0x18],0x0
  00d6:0499  MOV AX,0x2
  00d6:049c  MOV SP,BP
  00d6:049e  POP BP
  00d6:049f  POP DS
  00d6:04a0  RETF 0x4

FUN_00d6_04a3:
  00d6:04a3  PUSH BP
  00d6:04a4  MOV BP,SP
  00d6:04a6  SUB SP,0x2c
  00d6:04a9  LES BX,[BP + 0x4]
  00d6:04ac  LEA AX,[BX + 0x20]
  00d6:04af  MOV word ptr [BP + -0x4],AX
  00d6:04b2  MOV word ptr [BP + -0x2],ES
  00d6:04b5  MOV word ptr [BP + -0x2c],0x2
  00d6:04ba  LES BX,[BP + 0x4]
  00d6:04bd  MOV byte ptr ES:[BX + 0x18],0x0
  00d6:04c2  LES BX,[BP + 0x4]
  00d6:04c5  MOV AL,byte ptr ES:[BX + 0x19]
  00d6:04c9  DEC AL
  00d6:04cb  CMP AL,byte ptr ES:[BX + 0x18]
  00d6:04cf  JNC 0x00d6:04d4
  00d6:04d1  JMP 0x00d6:0594
  00d6:04d4  MOV AX,0x0
  00d6:04d7  MOV word ptr [BP + -0x28],AX
  00d6:04da  MOV word ptr [BP + -0x26],AX
  00d6:04dd  MOV AL,byte ptr ES:[BX + 0x18]
  00d6:04e1  MOV CL,0x26
  00d6:04e3  MUL CL
  00d6:04e5  LES BX,[BP + -0x4]
  00d6:04e8  MOV SI,AX
  00d6:04ea  MOV AL,byte ptr ES:[BX + SI + 0x6]
  00d6:04ee  MOV AH,0x0
  00d6:04f0  MOV word ptr [BP + -0x2a],AX
  00d6:04f3  LES SI,[BP + 0x4]
  00d6:04f6  MOV AL,byte ptr ES:[SI + 0x18]
  00d6:04fa  MUL CL
  00d6:04fc  MOV DI,AX
  00d6:04fe  LES BX,[BP + -0x4]
  00d6:0501  TEST word ptr ES:[BX + DI + 0x4],0x2
  00d6:0507  JZ 0x00d6:0532
  00d6:0509  LES SI,[BP + 0x4]
  00d6:050c  LES BX,ES:[SI]
  00d6:050f  PUSH ES
  00d6:0510  PUSH BX
  00d6:0511  LES BX,[BP + -0x4]
  00d6:0514  PUSH word ptr ES:[BX + DI + 0x2]
  00d6:0518  PUSH word ptr ES:[BX + DI]
  00d6:051b  LEA DX,[BP + -0x28]
  00d6:051e  PUSH SS
  00d6:051f  PUSH DX
  00d6:0520  LEA AX,[BX + DI + 0x6]
  00d6:0523  PUSH ES
  00d6:0524  PUSH AX
  00d6:0525  LEA AX,[BP + -0x2a]
  00d6:0528  PUSH SS
  00d6:0529  PUSH AX
  00d6:052a  CALLF 0x01f3:0048
  00d6:052f  MOV word ptr [BP + -0x2c],AX
  00d6:0532  CMP word ptr [BP + -0x2c],0x2
  00d6:0536  JZ 0x00d6:053d
  00d6:0538  MOV AX,0xfefd
  00d6:053b  JMP 0x00d6:056c
  00d6:053d  LES BX,[BP + 0x4]
  00d6:0540  LES BX,ES:[BX]
  00d6:0543  PUSH ES
  00d6:0544  PUSH BX
  00d6:0545  LES BX,[BP + 0x4]
  00d6:0548  MOV AL,byte ptr ES:[BX + 0x18]
  00d6:054c  MOV CL,0x26
  00d6:054e  MUL CL
  00d6:0550  MOV SI,AX
  00d6:0552  LES BX,[BP + -0x4]
  00d6:0555  PUSH word ptr ES:[BX + SI + 0x2]
  00d6:0559  PUSH word ptr ES:[BX + SI]
  00d6:055c  CALLF 0x01f3:002d
  00d6:0561  MOV word ptr [BP + -0x2c],AX
  00d6:0564  CMP AX,0x2
  00d6:0567  JZ 0x00d6:056e
  00d6:0569  MOV AX,0xfefc
  00d6:056c  JMP 0x00d6:05e2
  00d6:056e  LES BX,[BP + 0x4]
  00d6:0571  MOV AL,byte ptr ES:[BX + 0x18]
  00d6:0575  MOV CL,0x26
  00d6:0577  MUL CL
  00d6:0579  MOV SI,AX
  00d6:057b  LES BX,[BP + -0x4]
  00d6:057e  MOV DI,0x0
  00d6:0581  MOV word ptr ES:[BX + SI],DI
  00d6:0584  MOV word ptr ES:[BX + SI + 0x2],DI
  00d6:0588  LES BX,[BP + 0x4]
  00d6:058b  INC byte ptr ES:[BX + 0x18]
  00d6:058f  JZ 0x00d6:0594
  00d6:0591  JMP 0x00d6:04c2
  00d6:0594  LES BX,[BP + 0x4]
  00d6:0597  LES BX,ES:[BX]
  00d6:059a  PUSH ES
  00d6:059b  PUSH BX
  00d6:059c  CALLF 0x01f3:0009
  00d6:05a1  MOV word ptr [BP + -0x2c],AX
  00d6:05a4  CMP AX,0x2
  00d6:05a7  JZ 0x00d6:05ae
  00d6:05a9  MOV AX,0xfee6
  00d6:05ac  JMP 0x00d6:05e2
  00d6:05ae  MOV AX,0x0
  00d6:05b1  MOV DX,AX
  00d6:05b3  LES BX,[BP + 0x4]
  00d6:05b6  MOV word ptr ES:[BX],AX
  00d6:05b9  MOV word ptr ES:[BX + 0x2],DX
  00d6:05bd  LES BX,[BP + 0x4]
  00d6:05c0  PUSH ES
  00d6:05c1  PUSH BX
  00d6:05c2  CALLF 0x01fa:0090
  00d6:05c7  MOV word ptr [BP + -0x2c],AX
  00d6:05ca  CMP AX,0x2
  00d6:05cd  JZ 0x00d6:05d4
  00d6:05cf  MOV AX,0xfee8
  00d6:05d2  JMP 0x00d6:05e2
  00d6:05d4  MOV AX,0x0
  00d6:05d7  MOV DX,AX
  00d6:05d9  MOV word ptr [BP + 0x4],AX
  00d6:05dc  MOV word ptr [BP + 0x6],DX
  00d6:05df  MOV AX,0x2
  00d6:05e2  MOV SP,BP
  00d6:05e4  POP BP
  00d6:05e5  RET 0x4

LBUUT0_05e8:
  00d6:05e8  PUSH DS
  00d6:05e9  MOV DS,word ptr CS:[0x0]
  00d6:05ee  PUSH BP
  00d6:05ef  MOV BP,SP
  00d6:05f1  PUSH CX
  00d6:05f2  LES BX,[BP + 0x8]
  00d6:05f5  PUSH ES
  00d6:05f6  PUSH BX
  00d6:05f7  CALL 0x00d6:04a3
  00d6:05fa  MOV word ptr [BP + -0x2],AX
  00d6:05fd  CMP AX,0x2
  00d6:0600  JZ 0x00d6:060c
  00d6:0602  LEA AX,[BP + 0x8]
  00d6:0605  PUSH SS
  00d6:0606  PUSH AX
  00d6:0607  CALLF 0x00d6:0002
  00d6:060c  MOV AX,word ptr [BP + -0x2]
  00d6:060f  MOV SP,BP
  00d6:0611  POP BP
  00d6:0612  POP DS
  00d6:0613  RETF 0x4

LBUUT0_087a:
  00d6:087a  PUSH DS
  00d6:087b  MOV DS,word ptr CS:[0x0]
  00d6:0880  PUSH BP
  00d6:0881  MOV BP,SP
  00d6:0883  SUB SP,0x10
  00d6:0886  LES BX,[BP + 0xc]
  00d6:0889  LEA AX,[BX + 0x20]
  00d6:088c  MOV word ptr [BP + -0x4],AX
  00d6:088f  MOV word ptr [BP + -0x2],ES
  00d6:0892  LES BX,[BP + 0xc]
  00d6:0895  LES AX,ES:[BX + 0x12]
  00d6:0899  MOV word ptr [BP + -0x8],AX
  00d6:089c  MOV word ptr [BP + -0x6],ES
  00d6:089f  LES BX,[BP + 0xc]
  00d6:08a2  MOV AX,word ptr ES:[BX + 0x1a]
  00d6:08a6  MOV CX,0x20
  00d6:08a9  MUL CX
  00d6:08ab  MOV SI,AX
  00d6:08ad  LES BX,[BP + -0x8]
  00d6:08b0  CMP word ptr ES:[BX + SI + 0x14],0x0
  00d6:08b5  JZ 0x00d6:092f
  00d6:08b7  LES BX,[BP + 0xc]
  00d6:08ba  MOV AX,word ptr ES:[BX + 0x1a]
  00d6:08be  MOV CX,0x20
  00d6:08c1  MUL CX
  00d6:08c3  LES BX,[BP + -0x8]
  00d6:08c6  MOV SI,AX
  00d6:08c8  MOV AX,word ptr ES:[BX + SI + 0x10]
  00d6:08cc  MOV DX,word ptr ES:[BX + SI + 0x12]
  00d6:08d0  ADD AX,0x1
  00d6:08d3  ADC DX,0x0
  00d6:08d6  MOV word ptr [BP + -0xe],AX
  00d6:08d9  MOV word ptr [BP + -0xc],DX
  00d6:08dc  LES SI,[BP + 0xc]
  00d6:08df  LES BX,ES:[SI]
  00d6:08e2  PUSH ES
  00d6:08e3  PUSH BX
  00d6:08e4  LES BX,[BP + 0xc]
  00d6:08e7  MOV AL,byte ptr ES:[BX + 0x18]
  00d6:08eb  MOV DL,0x26
  00d6:08ed  MUL DL
  00d6:08ef  MOV SI,AX
  00d6:08f1  LES BX,[BP + -0x4]
  00d6:08f4  PUSH word ptr ES:[BX + SI + 0x2]
  00d6:08f8  PUSH word ptr ES:[BX + SI]
  00d6:08fb  LEA AX,[BP + -0xe]
  00d6:08fe  PUSH SS
  00d6:08ff  PUSH AX
  00d6:0900  LES BX,[BP + 0x8]
  00d6:0903  PUSH ES
  00d6:0904  PUSH BX
  00d6:0905  MOV AX,CX
  00d6:0907  LES BX,[BP + 0xc]
  00d6:090a  MUL word ptr ES:[BX + 0x1a]
  00d6:090e  MOV SI,AX
  00d6:0910  LES BX,[BP + -0x8]
  00d6:0913  LEA AX,[BX + SI + 0x14]
  00d6:0916  PUSH ES
  00d6:0917  PUSH AX
  00d6:0918  LEA AX,[BP + -0x10]
  00d6:091b  PUSH SS
  00d6:091c  PUSH AX
  00d6:091d  CALLF 0x01f3:003f
  00d6:0922  MOV word ptr [BP + -0xa],AX
  00d6:0925  CMP AX,0x2
  00d6:0928  JZ 0x00d6:092f
  00d6:092a  MOV AX,0xfefe
  00d6:092d  JMP 0x00d6:0932
  00d6:092f  MOV AX,0x2
  00d6:0932  MOV SP,BP
  00d6:0934  POP BP
  00d6:0935  POP DS
  00d6:0936  RETF 0x8

LBUUT0_0939:
  00d6:0939  PUSH DS
  00d6:093a  MOV DS,word ptr CS:[0x0]
  00d6:093f  PUSH BP
  00d6:0940  MOV BP,SP
  00d6:0942  PUSH CX
  00d6:0943  PUSH CX
  00d6:0944  LES BX,[BP + 0x10]
  00d6:0947  LES AX,ES:[BX + 0x12]
  00d6:094b  MOV word ptr [BP + -0x4],AX
  00d6:094e  MOV word ptr [BP + -0x2],ES
  00d6:0951  LES BX,[BP + 0x10]
  00d6:0954  MOV AX,word ptr ES:[BX + 0x1a]
  00d6:0958  MOV CX,0x20
  00d6:095b  MUL CX
  00d6:095d  MOV SI,AX
  00d6:095f  LES BX,[BP + -0x4]
  00d6:0962  MOV AL,byte ptr ES:[BX + SI]
  00d6:0965  LES BX,[BP + 0x8]
  00d6:0968  MOV byte ptr ES:[BX],AL
  00d6:096b  MOV AX,CX
  00d6:096d  LES BX,[BP + 0x10]
  00d6:0970  MUL word ptr ES:[BX + 0x1a]
  00d6:0974  LES BX,[BP + 0x8]
  00d6:0977  MOV CL,byte ptr ES:[BX]
  00d6:097a  MOV CH,0x0
  00d6:097c  LES BX,[BP + -0x4]
  00d6:097f  MOV SI,AX
  00d6:0981  LEA SI,[BX + SI + 0x1]
  00d6:0984  PUSH ES
  00d6:0985  LES DI,[BP + 0xc]
  00d6:0988  PUSH DS
  00d6:0989  MOV DS,word ptr [BP + -0x6]
  00d6:098c  CLD
  00d6:098d  MOVSB.REP ES:DI,SI
  00d6:098f  POP DS
  00d6:0990  POP CX
  00d6:0991  MOV AX,0x2
  00d6:0994  MOV SP,BP
  00d6:0996  POP BP
  00d6:0997  POP DS
  00d6:0998  RETF 0xc
