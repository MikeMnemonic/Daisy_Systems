
FUN_00f4_0002:
  00f4:0002  PUSH BP
  00f4:0003  MOV BP,SP
  00f4:0005  LES BX,[BP + 0x4]
  00f4:0008  CMP byte ptr ES:[BX],0x3
  00f4:000c  JNZ 0x00f4:0012
  00f4:000e  MOV AL,0xff
  00f4:0010  JMP 0x00f4:0014
  00f4:0012  MOV AL,0x0
  00f4:0014  POP BP
  00f4:0015  RET 0x4

HELDSP_18_MAR_85_0018:
  00f4:0018  PUSH DS
  00f4:0019  MOV DS,word ptr CS:[0x0]
  00f4:001e  PUSH BP
  00f4:001f  MOV BP,SP
  00f4:0021  LES BX,[BP + 0x8]
  00f4:0024  LES AX,ES:[BX + 0xa8]
  00f4:0029  MOV [0x4],AX
  00f4:002c  MOV word ptr [0x6],ES
  00f4:0030  PUSH ES
  00f4:0031  PUSH AX
  00f4:0032  CALL 0x00f4:0002
  00f4:0035  OR AL,AL
  00f4:0037  JNZ 0x00f4:003c
  00f4:0039  JMP 0x00f4:00cd
  00f4:003c  LES BX,[0x4]
  00f4:0040  MOV AX,word ptr ES:[BX + 0x7]
  00f4:0044  MOV [0x8],AX
  00f4:0047  MOV AX,0x17ce
  00f4:004a  PUSH DS
  00f4:004b  PUSH AX
  00f4:004c  MOV AX,0xa
  00f4:004f  PUSH DS
  00f4:0050  PUSH AX
  00f4:0051  MOV AL,0xe
  00f4:0053  PUSH AX
  00f4:0054  MOV AX,0x0
  00f4:0057  PUSH AX
  00f4:0058  PUSH AX
  00f4:0059  CALLF 0x01fa:0156
  00f4:005e  CMP AX,-0x1
  00f4:0061  JLE 0x00f4:00cd
  00f4:0063  MOV AX,0x0
  00f4:0066  PUSH DS
  00f4:0067  PUSH AX
  00f4:0068  MOV AX,0x1d
  00f4:006b  PUSH AX
  00f4:006c  MOV AX,0x1c
  00f4:006f  PUSH AX
  00f4:0070  MOV AX,0x1
  00f4:0073  PUSH AX
  00f4:0074  PUSH word ptr [0x8]
  00f4:0078  CALLF 0x01fa:0009
  00f4:007d  CMP AX,-0x1
  00f4:0080  JLE 0x00f4:00cd
  00f4:0082  LES BX,[0x4]
  00f4:0086  LES BX,ES:[BX + 0xb]
  00f4:008a  MOV word ptr [0xc],BX
  00f4:008e  MOV word ptr [0xe],ES
  00f4:0092  MOV AL,byte ptr ES:[BX + 0x1a]
  00f4:0096  LES SI,[0x0]
  00f4:009a  MOV byte ptr ES:[SI + 0x1a],AL
  00f4:009e  PUSH ES
  00f4:009f  LES BX,[0xc]
  00f4:00a3  MOV AL,byte ptr ES:[BX + 0x1b]
  00f4:00a7  POP ES
  00f4:00a8  MOV byte ptr ES:[SI + 0x1b],AL
  00f4:00ac  MOV byte ptr ES:[SI + 0x1c],0xff
  00f4:00b1  PUSH word ptr [0xa]
  00f4:00b5  PUSH ES
  00f4:00b6  PUSH SI
  00f4:00b7  CALLF 0x01fa:0012
  00f4:00bc  MOV [0x10],AX
  00f4:00bf  LES BX,[0x0]
  00f4:00c3  PUSH ES
  00f4:00c4  PUSH BX
  00f4:00c5  CALLF 0x01fa:0090
  00f4:00ca  MOV [0x10],AX
  00f4:00cd  POP BP
  00f4:00ce  POP DS
  00f4:00cf  RETF 0x4

FUN_00f4_00d2:
  00f4:00d2  PUSH BP
  00f4:00d3  MOV BP,SP
  00f4:00d5  LES BX,[BP + 0xa]
  00f4:00d8  PUSH ES
  00f4:00d9  PUSH BX
  00f4:00da  LES BX,[BP + 0x6]
  00f4:00dd  PUSH ES
  00f4:00de  PUSH BX
  00f4:00df  PUSH word ptr [BP + 0x4]
  00f4:00e2  CALLF 0x00f4:04a8
  00f4:00e7  LES BX,[BP + 0xa]
  00f4:00ea  LES BX,ES:[BX + 0xa8]
  00f4:00ef  PUSH ES
  00f4:00f0  PUSH BX
  00f4:00f1  MOV AX,0x170
  00f4:00f4  PUSH DS
  00f4:00f5  PUSH AX
  00f4:00f6  MOV AX,0xa
  00f4:00f9  PUSH AX
  00f4:00fa  CALLF 0x01e4:0002
  00f4:00ff  LES BX,[BP + 0xa]
  00f4:0102  LES BX,ES:[BX + 0xa8]
  00f4:0107  PUSH ES
  00f4:0108  PUSH BX
  00f4:0109  LES BX,[BP + 0x6]
  00f4:010c  PUSH ES
  00f4:010d  PUSH BX
  00f4:010e  PUSH word ptr [BP + 0x4]
  00f4:0111  CALLF 0x01e4:0002
  00f4:0116  LES BX,[BP + 0xa]
  00f4:0119  LES BX,ES:[BX + 0xa8]
  00f4:011e  PUSH ES
  00f4:011f  PUSH BX
  00f4:0120  MOV AX,0x17a
  00f4:0123  PUSH DS
  00f4:0124  PUSH AX
  00f4:0125  MOV AX,0x40
  00f4:0128  PUSH AX
  00f4:0129  CALLF 0x01e4:0002
  00f4:012e  LES BX,[BP + 0xa]
  00f4:0131  PUSH ES
  00f4:0132  PUSH BX
  00f4:0133  CALLF 0x00f4:0478
  00f4:0138  POP BP
  00f4:0139  RET 0xa

FUN_00f4_013c:
  00f4:013c  PUSH BP
  00f4:013d  MOV BP,SP
  00f4:013f  LES BX,[BP + 0x4]
  00f4:0142  PUSH ES
  00f4:0143  PUSH BX
  00f4:0144  MOV AL,0xff
  00f4:0146  PUSH AX
  00f4:0147  CALLF 0x00f2:0002
  00f4:014c  LES BX,[BP + 0x4]
  00f4:014f  LES BX,ES:[BX + 0x1a6]
  00f4:0154  MOV word ptr [0x12],BX
  00f4:0158  MOV word ptr [0x14],ES
  00f4:015c  LEA SI,[BX + 0x216]
  00f4:0160  MOV DI,0xfc
  00f4:0163  MOV CX,0x3
  00f4:0166  PUSH DS
  00f4:0167  PUSH ES
  00f4:0168  MOV ES,word ptr [BP + -0x2]
  00f4:016b  POP DS
  00f4:016c  CLD
  00f4:016d  MOVSB.REP ES:DI,SI
  00f4:016f  POP DS
  00f4:0170  LES BX,[0x12]
  00f4:0174  LEA DI,[BX + 0x216]
  00f4:0178  MOV SI,0x1ba
  00f4:017b  MOV CX,0x3
  00f4:017e  CLD
  00f4:017f  MOVSB.REP ES:DI,SI
  00f4:0181  LES BX,[BP + 0x4]
  00f4:0184  MOV byte ptr ES:[BX + 0x1a4],0x0
  00f4:018a  PUSH ES
  00f4:018b  PUSH BX
  00f4:018c  MOV AX,0xff
  00f4:018f  PUSH DS
  00f4:0190  PUSH AX
  00f4:0191  MOV AX,0x1bd
  00f4:0194  PUSH DS
  00f4:0195  PUSH AX
  00f4:0196  MOV AX,0x27
  00f4:0199  PUSH AX
  00f4:019a  CALLF 0x00f0:0002
  00f4:019f  MOV [0x16],AX
  00f4:01a2  LES BX,[0x12]
  00f4:01a6  LEA DI,[BX + 0x216]
  00f4:01aa  MOV SI,0xfc
  00f4:01ad  MOV CX,0x3
  00f4:01b0  CLD
  00f4:01b1  MOVSB.REP ES:DI,SI
  00f4:01b3  LES BX,[BP + 0x4]
  00f4:01b6  PUSH ES
  00f4:01b7  PUSH BX
  00f4:01b8  MOV AL,0x0
  00f4:01ba  PUSH AX
  00f4:01bb  CALLF 0x00f2:0002
  00f4:01c0  CMP word ptr [0x16],-0x1
  00f4:01c5  JLE 0x00f4:021c
  00f4:01c7  CMP byte ptr [0xff],0xff
  00f4:01cc  JZ 0x00f4:021c
  00f4:01ce  LES BX,[BP + 0x4]
  00f4:01d1  CMP word ptr ES:[BX + 0x1a2],0x0
  00f4:01d7  JZ 0x00f4:0204
  00f4:01d9  LES BX,[BP + 0x4]
  00f4:01dc  MOV SI,word ptr ES:[BX + 0x1a2]
  00f4:01e1  DEC SI
  00f4:01e2  MOV AL,byte ptr ES:[BX + SI + 0x12a]
  00f4:01e7  MOV [0x100],AL
  00f4:01ea  CMP AL,0xb2
  00f4:01ec  JZ 0x00f4:021c
  00f4:01ee  LES BX,[BP + 0x4]
  00f4:01f1  CMP word ptr ES:[BX + 0x1a2],0x1
  00f4:01f7  JNZ 0x00f4:0213
  00f4:01f9  MOV AL,[0x100]
  00f4:01fc  CMP AL,0x59
  00f4:01fe  JZ 0x00f4:0204
  00f4:0200  CMP AL,0x79
  00f4:0202  JNZ 0x00f4:0208
  00f4:0204  MOV AL,0xff
  00f4:0206  JMP 0x00f4:021e
  00f4:0208  MOV AL,[0x100]
  00f4:020b  CMP AL,0x4e
  00f4:020d  JZ 0x00f4:021c
  00f4:020f  CMP AL,0x6e
  00f4:0211  JZ 0x00f4:021c
  00f4:0213  LES BX,[BP + 0x4]
  00f4:0216  MOV byte ptr ES:[BX + 0x1a4],0xff
  00f4:021c  MOV AL,0x0
  00f4:021e  POP BP
  00f4:021f  RET 0x4

HELDSP_18_MAR_85_0222:
  00f4:0222  PUSH DS
  00f4:0223  MOV DS,word ptr CS:[0x0]
  00f4:0228  PUSH BP
  00f4:0229  MOV BP,SP
  00f4:022b  LES BX,[BP + 0x14]
  00f4:022e  PUSH ES
  00f4:022f  PUSH BX
  00f4:0230  LES BX,[BP + 0x10]
  00f4:0233  PUSH ES
  00f4:0234  PUSH BX
  00f4:0235  PUSH word ptr [BP + 0xe]
  00f4:0238  MOV AX,0x18
  00f4:023b  PUSH DS
  00f4:023c  PUSH AX
  00f4:023d  CALLF 0x00ee:053d
  00f4:0242  MOV [0x2c],AX
  00f4:0245  CMP AX,-0x1
  00f4:0248  JLE 0x00f4:029e
  00f4:024a  LES BX,[0x18]
  00f4:024e  PUSH ES
  00f4:024f  PUSH BX
  00f4:0250  MOV AX,0x1c
  00f4:0253  PUSH DS
  00f4:0254  PUSH AX
  00f4:0255  CALLF 0x00ea:0002
  00f4:025a  MOV [0x2c],AX
  00f4:025d  LES BX,[0x18]
  00f4:0261  PUSH ES
  00f4:0262  PUSH BX
  00f4:0263  CALLF 0x01fa:0090
  00f4:0268  MOV [0x2a],AX
  00f4:026b  CMP word ptr [0x2c],-0x1
  00f4:0270  JG 0x00f4:0277
  00f4:0272  MOV AX,0xfef3
  00f4:0275  JMP 0x00f4:029e
  00f4:0277  LES BX,[0x1c]
  00f4:027b  PUSH ES
  00f4:027c  PUSH BX
  00f4:027d  PUSH word ptr [BP + 0xc]
  00f4:0280  PUSH word ptr [BP + 0xa]
  00f4:0283  CALLF 0x00ea:0825
  00f4:0288  CMP AX,-0x1
  00f4:028b  JG 0x00f4:02a1
  00f4:028d  LES BX,[0x1c]
  00f4:0291  PUSH ES
  00f4:0292  PUSH BX
  00f4:0293  CALLF 0x00ea:00d6
  00f4:0298  MOV [0x2c],AX
  00f4:029b  MOV AX,0xfef0
  00f4:029e  JMP 0x00f4:0473
  00f4:02a1  LES BX,[BP + 0x14]
  00f4:02a4  PUSH ES
  00f4:02a5  PUSH BX
  00f4:02a6  CALLF 0x00f4:0018
  00f4:02ab  LES BX,[BP + 0x14]
  00f4:02ae  LES BX,ES:[BX + 0xa8]
  00f4:02b3  PUSH ES
  00f4:02b4  PUSH BX
  00f4:02b5  CALL 0x00f4:0002
  00f4:02b8  MOV [0x101],AL
  00f4:02bb  CMP AL,0xff
  00f4:02bd  JNZ 0x00f4:02d0
  00f4:02bf  MOV AL,0x2b
  00f4:02c1  LES BX,[BP + 0x14]
  00f4:02c4  SUB AL,byte ptr ES:[BX + 0x1b1]
  00f4:02c9  MOV AH,0x0
  00f4:02cb  MOV [0x28],AX
  00f4:02ce  JMP 0x00f4:02d6
  00f4:02d0  MOV word ptr [0x28],0xffff
  00f4:02d6  MOV word ptr [0x2c],0x2
  00f4:02dc  MOV AX,0x0
  00f4:02df  MOV [0x22],AX
  00f4:02e2  MOV [0x20],AX
  00f4:02e5  MOV AX,word ptr [BP + 0x8]
  00f4:02e8  CMP AX,word ptr [0x22]
  00f4:02ec  JA 0x00f4:02f1
  00f4:02ee  JMP 0x00f4:0454
  00f4:02f1  CALLF 0x01f2:002d
  00f4:02f6  MOV CX,0x2
  00f4:02f9  CMP AX,CX
  00f4:02fb  JNZ 0x00f4:0300
  00f4:02fd  JMP 0x00f4:0454
  00f4:0300  CMP word ptr [0x2c],CX
  00f4:0304  JZ 0x00f4:0309
  00f4:0306  JMP 0x00f4:0454
  00f4:0309  LES BX,[0x1c]
  00f4:030d  PUSH ES
  00f4:030e  PUSH BX
  00f4:030f  LES BX,[BP + 0x14]
  00f4:0312  LEA AX,[BX + 0xb0]
  00f4:0316  PUSH ES
  00f4:0317  PUSH AX
  00f4:0318  MOV AX,0x78
  00f4:031b  PUSH AX
  00f4:031c  LES BX,[BP + 0x14]
  00f4:031f  LEA AX,[BX + 0x128]
  00f4:0323  PUSH ES
  00f4:0324  PUSH AX
  00f4:0325  CALLF 0x00ea:0ec6
  00f4:032a  MOV [0x2c],AX
  00f4:032d  CMP AX,-0x1
  00f4:0330  JG 0x00f4:033a
  00f4:0332  MOV word ptr [0x2c],0xfeeb
  00f4:0338  JMP 0x00f4:02e5
  00f4:033a  CMP word ptr [0x2c],0x101
  00f4:0340  JNZ 0x00f4:034a
  00f4:0342  MOV word ptr [0x2c],0xfeea
  00f4:0348  JMP 0x00f4:02e5
  00f4:034a  MOV word ptr [0x2c],0x2
  00f4:0350  INC word ptr [0x22]
  00f4:0354  MOV AL,0x0
  00f4:0356  MOV [0x102],AL
  00f4:0359  LES BX,[BP + 0x14]
  00f4:035c  MOV CX,word ptr ES:[BX + 0x128]
  00f4:0361  LEA DI,[BX + 0xb0]
  00f4:0365  MOV AL,0x20
  00f4:0367  PUSH CX
  00f4:0368  CLD
  00f4:0369  MOV DX,CX
  00f4:036b  JCXZ 0x00f4:0373
  00f4:036d  SCASB.REPE ES:DI
  00f4:036f  JZ 0x00f4:0369
  00f4:0371  SUB DX,CX
  00f4:0373  DEC DX
  00f4:0374  POP AX
  00f4:0375  DEC AX
  00f4:0376  CMP DX,AX
  00f4:0378  JNC 0x00f4:03cc
  00f4:037a  MOV word ptr [0x24],0x0
  00f4:0380  CMP byte ptr [0x101],0xff
  00f4:0385  JNZ 0x00f4:03ac
  00f4:0387  MOV AX,[0x20]
  00f4:038a  CMP AX,word ptr [0x28]
  00f4:038e  JC 0x00f4:03ac
  00f4:0390  LES BX,[BP + 0x14]
  00f4:0393  PUSH ES
  00f4:0394  PUSH BX
  00f4:0395  CALL 0x00f4:013c
  00f4:0398  RCR AL,0x1
  00f4:039a  JNC 0x00f4:03b3
  00f4:039c  LES BX,[BP + 0x14]
  00f4:039f  PUSH ES
  00f4:03a0  PUSH BX
  00f4:03a1  CALLF 0x00f4:0018
  00f4:03a6  MOV word ptr [0x20],0x0
  00f4:03ac  MOV byte ptr [0x102],0xff
  00f4:03b1  JMP 0x00f4:03f3
  00f4:03b3  LES BX,[0x1c]
  00f4:03b7  PUSH ES
  00f4:03b8  PUSH BX
  00f4:03b9  CALLF 0x00ea:00d6
  00f4:03be  CMP AX,-0x1
  00f4:03c1  JG 0x00f4:03c6
  00f4:03c3  JMP 0x00f4:046b
  00f4:03c6  MOV AX,0x2
  00f4:03c9  JMP 0x00f4:0473
  00f4:03cc  CMP byte ptr [0x101],0xff
  00f4:03d1  JNZ 0x00f4:03dc
  00f4:03d3  MOV AX,[0x20]
  00f4:03d6  CMP AX,word ptr [0x28]
  00f4:03da  JNC 0x00f4:03e3
  00f4:03dc  CMP word ptr [0x24],0x3
  00f4:03e1  JC 0x00f4:03ea
  00f4:03e3  MOV byte ptr [0x102],0x0
  00f4:03e8  JMP 0x00f4:03f3
  00f4:03ea  MOV byte ptr [0x102],0xff
  00f4:03ef  INC word ptr [0x24]
  00f4:03f3  CMP byte ptr [0x102],0xff
  00f4:03f8  JNZ 0x00f4:0451
  00f4:03fa  INC word ptr [0x20]
  00f4:03fe  LES BX,[BP + 0x14]
  00f4:0401  LES BX,ES:[BX + 0xa8]
  00f4:0406  PUSH ES
  00f4:0407  PUSH BX
  00f4:0408  LES BX,[BP + 0x14]
  00f4:040b  LEA AX,[BX + 0xb0]
  00f4:040f  PUSH ES
  00f4:0410  PUSH AX
  00f4:0411  LES BX,[BP + 0x14]
  00f4:0414  PUSH word ptr ES:[BX + 0x128]
  00f4:0419  CALLF 0x01e4:0002
  00f4:041e  LES BX,[BP + 0x14]
  00f4:0421  LES AX,ES:[BX + 0xac]
  00f4:0426  MOV DI,ES
  00f4:0428  OR DI,AX
  00f4:042a  JZ 0x00f4:0451
  00f4:042c  PUSH ES
  00f4:042d  PUSH AX
  00f4:042e  LES BX,[BP + 0x14]
  00f4:0431  PUSH word ptr ES:[BX + 0x128]
  00f4:0436  MOV AX,0x26
  00f4:0439  PUSH DS
  00f4:043a  PUSH AX
  00f4:043b  LEA AX,[BX + 0xb0]
  00f4:043f  PUSH ES
  00f4:0440  PUSH AX
  00f4:0441  CALLF 0x01f4:002d
  00f4:0446  CMP AX,-0x1
  00f4:0449  JG 0x00f4:0451
  00f4:044b  MOV word ptr [0x2c],0xfef7
  00f4:0451  JMP 0x00f4:02e5
  00f4:0454  LES BX,[0x1c]
  00f4:0458  PUSH ES
  00f4:0459  PUSH BX
  00f4:045a  CALLF 0x00ea:00d6
  00f4:045f  CMP AX,-0x1
  00f4:0462  JG 0x00f4:0470
  00f4:0464  CMP word ptr [0x2c],0x2
  00f4:0469  JL 0x00f4:0470
  00f4:046b  MOV AX,0xfef9
  00f4:046e  JMP 0x00f4:0473
  00f4:0470  MOV AX,[0x2c]
  00f4:0473  POP BP
  00f4:0474  POP DS
  00f4:0475  RETF 0x10

HELDSP_18_MAR_85_0478:
  00f4:0478  PUSH DS
  00f4:0479  MOV DS,word ptr CS:[0x0]
  00f4:047e  PUSH BP
  00f4:047f  MOV BP,SP
  00f4:0481  LES BX,[BP + 0x8]
  00f4:0484  PUSH ES
  00f4:0485  PUSH BX
  00f4:0486  CALLF 0x00f4:0018
  00f4:048b  LES BX,[BP + 0x8]
  00f4:048e  LES BX,ES:[BX + 0xa8]
  00f4:0493  PUSH ES
  00f4:0494  PUSH BX
  00f4:0495  MOV AX,0x1e4
  00f4:0498  PUSH DS
  00f4:0499  PUSH AX
  00f4:049a  MOV AX,0x6a
  00f4:049d  PUSH AX
  00f4:049e  CALLF 0x01e4:0002
  00f4:04a3  POP BP
  00f4:04a4  POP DS
  00f4:04a5  RETF 0x4

HELDSP_18_MAR_85_04a8:
  00f4:04a8  PUSH DS
  00f4:04a9  MOV DS,word ptr CS:[0x0]
  00f4:04ae  PUSH BP
  00f4:04af  MOV BP,SP
  00f4:04b1  MOV AL,0x3d
  00f4:04b3  MOV DI,0x103
  00f4:04b6  MOV CX,0x64
  00f4:04b9  PUSH DS
  00f4:04ba  POP ES
  00f4:04bb  CLD
  00f4:04bc  STOSB.REP ES:DI
  00f4:04be  MOV AX,word ptr [BP + 0x8]
  00f4:04c1  OR AX,AX
  00f4:04c3  JZ 0x00f4:04f4
  00f4:04c5  MOV CX,0x64
  00f4:04c8  CMP AX,CX
  00f4:04ca  JBE 0x00f4:04cf
  00f4:04cc  MOV word ptr [BP + 0x8],CX
  00f4:04cf  MOV AX,0x64
  00f4:04d2  MOV CX,word ptr [BP + 0x8]
  00f4:04d5  SUB AX,CX
  00f4:04d7  MOV BX,0x2
  00f4:04da  XOR DX,DX
  00f4:04dc  DIV BX
  00f4:04de  MOV [0x2e],AX
  00f4:04e1  MOV DI,AX
  00f4:04e3  LEA DI,[DI + 0x103]
  00f4:04e7  LES SI,[BP + 0xa]
  00f4:04ea  PUSH DS
  00f4:04eb  PUSH ES
  00f4:04ec  MOV ES,word ptr [BP + -0x2]
  00f4:04ef  POP DS
  00f4:04f0  CLD
  00f4:04f1  MOVSB.REP ES:DI,SI
  00f4:04f3  POP DS
  00f4:04f4  LES BX,[BP + 0xe]
  00f4:04f7  PUSH ES
  00f4:04f8  PUSH BX
  00f4:04f9  CALLF 0x00f4:0018
  00f4:04fe  LES BX,[BP + 0xe]
  00f4:0501  LES BX,ES:[BX + 0xa8]
  00f4:0506  PUSH ES
  00f4:0507  PUSH BX
  00f4:0508  CALLF 0x01e4:002e
  00f4:050d  LES BX,[BP + 0xe]
  00f4:0510  LES BX,ES:[BX + 0xa8]
  00f4:0515  PUSH ES
  00f4:0516  PUSH BX
  00f4:0517  MOV AX,0x103
  00f4:051a  PUSH DS
  00f4:051b  PUSH AX
  00f4:051c  MOV AX,0x64
  00f4:051f  PUSH AX
  00f4:0520  CALLF 0x01e4:0002
  00f4:0525  LES BX,[BP + 0xe]
  00f4:0528  LES BX,ES:[BX + 0xa8]
  00f4:052d  PUSH ES
  00f4:052e  PUSH BX
  00f4:052f  CALLF 0x01e4:002e
  00f4:0534  POP BP
  00f4:0535  POP DS
  00f4:0536  RETF 0xa

FUN_00f4_0539:
  00f4:0539  PUSH BP
  00f4:053a  MOV BP,SP
  00f4:053c  LES BX,[BP + 0x6]
  00f4:053f  PUSH ES
  00f4:0540  PUSH BX
  00f4:0541  PUSH word ptr [BP + 0x4]
  00f4:0544  MOV AX,0x36
  00f4:0547  PUSH DS
  00f4:0548  PUSH AX
  00f4:0549  MOV AX,0x3a
  00f4:054c  PUSH DS
  00f4:054d  PUSH AX
  00f4:054e  CALLF 0x00f0:028b
  00f4:0553  LES BX,[BP + 0x6]
  00f4:0556  PUSH ES
  00f4:0557  PUSH BX
  00f4:0558  PUSH word ptr [BP + 0x4]
  00f4:055b  MOV CX,word ptr [0x36]
  00f4:055f  MOV AX,[0x3a]
  00f4:0562  ADD CX,AX
  00f4:0564  PUSH CX
  00f4:0565  MOV CX,0x3c
  00f4:0568  SUB CX,AX
  00f4:056a  PUSH CX
  00f4:056b  MOV AX,0x36
  00f4:056e  PUSH DS
  00f4:056f  PUSH AX
  00f4:0570  MOV AX,0x3a
  00f4:0573  PUSH DS
  00f4:0574  PUSH AX
  00f4:0575  CALLF 0x00f0:01fb
  00f4:057a  LES BX,[BP + 0xa]
  00f4:057d  PUSH ES
  00f4:057e  PUSH BX
  00f4:057f  LES BX,[BP + 0x6]
  00f4:0582  MOV SI,word ptr [0x36]
  00f4:0586  LEA AX,[BX + SI]
  00f4:0588  PUSH ES
  00f4:0589  PUSH AX
  00f4:058a  PUSH word ptr [0x3a]
  00f4:058e  CALLF 0x00f4:04a8
  00f4:0593  LES BX,[BP + 0x6]
  00f4:0596  PUSH ES
  00f4:0597  PUSH BX
  00f4:0598  PUSH word ptr [BP + 0x4]
  00f4:059b  MOV AX,0x3c
  00f4:059e  PUSH AX
  00f4:059f  MOV AX,0x14
  00f4:05a2  PUSH AX
  00f4:05a3  MOV AX,0x36
  00f4:05a6  PUSH DS
  00f4:05a7  PUSH AX
  00f4:05a8  MOV AX,0x3a
  00f4:05ab  PUSH DS
  00f4:05ac  PUSH AX
  00f4:05ad  CALLF 0x00f0:01fb
  00f4:05b2  LES BX,[BP + 0x6]
  00f4:05b5  MOV SI,word ptr [0x36]
  00f4:05b9  LEA AX,[BX + SI]
  00f4:05bb  MOV [0x30],AX
  00f4:05be  MOV word ptr [0x32],ES
  00f4:05c2  MOV AX,[0x3a]
  00f4:05c5  MOV [0x34],AX
  00f4:05c8  LES BX,[BP + 0x6]
  00f4:05cb  PUSH ES
  00f4:05cc  PUSH BX
  00f4:05cd  PUSH word ptr [BP + 0x4]
  00f4:05d0  MOV AX,0x50
  00f4:05d3  PUSH AX
  00f4:05d4  MOV AX,0x9
  00f4:05d7  PUSH AX
  00f4:05d8  MOV AX,0x36
  00f4:05db  PUSH DS
  00f4:05dc  PUSH AX
  00f4:05dd  MOV AX,0x3a
  00f4:05e0  PUSH DS
  00f4:05e1  PUSH AX
  00f4:05e2  CALLF 0x00f0:01fb
  00f4:05e7  PUSH word ptr [0x3a]
  00f4:05eb  LES BX,[BP + 0x6]
  00f4:05ee  MOV SI,word ptr [0x36]
  00f4:05f2  LEA AX,[BX + SI]
  00f4:05f4  PUSH ES
  00f4:05f5  PUSH AX
  00f4:05f6  MOV AX,0x3c
  00f4:05f9  PUSH DS
  00f4:05fa  PUSH AX
  00f4:05fb  CALLF 0x01e8:06fe
  00f4:0600  CMP AX,-0x1
  00f4:0603  JG 0x00f4:060e
  00f4:0605  MOV AX,0x0
  00f4:0608  MOV [0x3c],AX
  00f4:060b  MOV [0x3e],AX
  00f4:060e  LES BX,[BP + 0x6]
  00f4:0611  PUSH ES
  00f4:0612  PUSH BX
  00f4:0613  PUSH word ptr [BP + 0x4]
  00f4:0616  MOV AX,0x61
  00f4:0619  PUSH AX
  00f4:061a  MOV AX,0x5
  00f4:061d  PUSH AX
  00f4:061e  MOV AX,0x36
  00f4:0621  PUSH DS
  00f4:0622  PUSH AX
  00f4:0623  MOV AX,0x3a
  00f4:0626  PUSH DS
  00f4:0627  PUSH AX
  00f4:0628  CALLF 0x00f0:01fb
  00f4:062d  PUSH word ptr [0x3a]
  00f4:0631  LES BX,[BP + 0x6]
  00f4:0634  MOV SI,word ptr [0x36]
  00f4:0638  LEA AX,[BX + SI]
  00f4:063a  PUSH ES
  00f4:063b  PUSH AX
  00f4:063c  MOV AX,0x40
  00f4:063f  PUSH DS
  00f4:0640  PUSH AX
  00f4:0641  CALLF 0x01e8:04ed
  00f4:0646  CMP AX,-0x1
  00f4:0649  JG 0x00f4:0651
  00f4:064b  MOV word ptr [0x40],0x0
  00f4:0651  LES BX,[BP + 0xa]
  00f4:0654  PUSH ES
  00f4:0655  PUSH BX
  00f4:0656  LES BX,[0x30]
  00f4:065a  PUSH ES
  00f4:065b  PUSH BX
  00f4:065c  PUSH word ptr [0x34]
  00f4:0660  PUSH word ptr [0x3e]
  00f4:0664  PUSH word ptr [0x3c]
  00f4:0668  PUSH word ptr [0x40]
  00f4:066c  CALLF 0x00f4:0222
  00f4:0671  MOV [0x42],AX
  00f4:0674  LES BX,[BP + 0xa]
  00f4:0677  PUSH ES
  00f4:0678  PUSH BX
  00f4:0679  MOV AX,0x0
  00f4:067c  MOV DX,AX
  00f4:067e  PUSH DX
  00f4:067f  PUSH AX
  00f4:0680  MOV AX,0x0
  00f4:0683  PUSH AX
  00f4:0684  CALLF 0x00f4:04a8
  00f4:0689  POP BP
  00f4:068a  RET 0xa

HELDSP_18_MAR_85_068d:
  00f4:068d  PUSH DS
  00f4:068e  MOV DS,word ptr CS:[0x0]
  00f4:0693  PUSH BP
  00f4:0694  MOV BP,SP
  00f4:0696  LES BX,[BP + 0x8]
  00f4:0699  LEA AX,[BX + 0x7a]
  00f4:069c  MOV [0x44],AX
  00f4:069f  MOV word ptr [0x46],ES
  00f4:06a3  LES BX,[BP + 0x8]
  00f4:06a6  MOV AX,word ptr ES:[BX + 0x8e]
  00f4:06ab  MOV [0x48],AX
  00f4:06ae  MOV CX,0x9
  00f4:06b1  CMP AX,CX
  00f4:06b3  JNZ 0x00f4:06df
  00f4:06b5  MOV SI,0x24e
  00f4:06b8  LES DI,[0x44]
  00f4:06bc  CLD
  00f4:06bd  MOV DX,CX
  00f4:06bf  JCXZ 0x00f4:06c7
  00f4:06c1  CMPSB.REPE ES:DI,SI
  00f4:06c3  JZ 0x00f4:06bd
  00f4:06c5  SUB DX,CX
  00f4:06c7  DEC DX
  00f4:06c8  CMP DX,-0x1
  00f4:06cb  JNZ 0x00f4:06df
  00f4:06cd  MOV AX,0x257
  00f4:06d0  MOV [0x44],AX
  00f4:06d3  MOV word ptr [0x46],DS
  00f4:06d7  MOV word ptr [0x48],0xf
  00f4:06dd  JMP 0x00f4:0702
  00f4:06df  LES DI,[0x44]
  00f4:06e3  MOV AL,0x2e
  00f4:06e5  MOV CX,word ptr [0x48]
  00f4:06e9  CLD
  00f4:06ea  MOV DX,CX
  00f4:06ec  JCXZ 0x00f4:06f4
  00f4:06ee  SCASB.REPNE ES:DI
  00f4:06f0  JNZ 0x00f4:06ea
  00f4:06f2  SUB DX,CX
  00f4:06f4  DEC DX
  00f4:06f5  MOV word ptr [0x4a],DX
  00f4:06f9  CMP DX,-0x1
  00f4:06fc  JZ 0x00f4:0702
  00f4:06fe  MOV word ptr [0x48],DX
  00f4:0702  LES BX,[BP + 0x8]
  00f4:0705  PUSH ES
  00f4:0706  PUSH BX
  00f4:0707  LES BX,[0x44]
  00f4:070b  PUSH ES
  00f4:070c  PUSH BX
  00f4:070d  PUSH word ptr [0x48]
  00f4:0711  CALLF 0x00f4:04a8
  00f4:0716  LES BX,[BP + 0x8]
  00f4:0719  LES BX,ES:[BX + 0xa8]
  00f4:071e  PUSH ES
  00f4:071f  PUSH BX
  00f4:0720  MOV AX,0x266
  00f4:0723  PUSH DS
  00f4:0724  PUSH AX
  00f4:0725  MOV AX,0x11
  00f4:0728  PUSH AX
  00f4:0729  CALLF 0x01e4:0002
  00f4:072e  LES BX,[BP + 0x8]
  00f4:0731  LES BX,ES:[BX + 0xa8]
  00f4:0736  PUSH ES
  00f4:0737  PUSH BX
  00f4:0738  LES BX,[0x44]
  00f4:073c  PUSH ES
  00f4:073d  PUSH BX
  00f4:073e  PUSH word ptr [0x48]
  00f4:0742  CALLF 0x01e4:0002
  00f4:0747  LES BX,[BP + 0x8]
  00f4:074a  LES BX,ES:[BX + 0xa8]
  00f4:074f  PUSH ES
  00f4:0750  PUSH BX
  00f4:0751  MOV AX,0x277
  00f4:0754  PUSH DS
  00f4:0755  PUSH AX
  00f4:0756  MOV AX,0x3b
  00f4:0759  PUSH AX
  00f4:075a  CALLF 0x01e4:0002
  00f4:075f  MOV AX,0x257
  00f4:0762  MOV SI,DS
  00f4:0764  CMP SI,word ptr [0x46]
  00f4:0768  JNZ 0x00f4:076e
  00f4:076a  CMP AX,word ptr [0x44]
  00f4:076e  JNZ 0x00f4:0784
  00f4:0770  LES BX,[BP + 0x8]
  00f4:0773  LES BX,ES:[BX + 0xa8]
  00f4:0778  PUSH ES
  00f4:0779  PUSH BX
  00f4:077a  MOV AX,0x2e5
  00f4:077d  PUSH DS
  00f4:077e  PUSH AX
  00f4:077f  MOV AX,0x27
  00f4:0782  JMP 0x00f4:0796
  00f4:0784  LES BX,[BP + 0x8]
  00f4:0787  LES BX,ES:[BX + 0xa8]
  00f4:078c  PUSH ES
  00f4:078d  PUSH BX
  00f4:078e  MOV AX,0x2b2
  00f4:0791  PUSH DS
  00f4:0792  PUSH AX
  00f4:0793  MOV AX,0x33
  00f4:0796  PUSH AX
  00f4:0797  CALLF 0x01e4:0002
  00f4:079c  LES BX,[BP + 0x8]
  00f4:079f  PUSH ES
  00f4:07a0  PUSH BX
  00f4:07a1  MOV AX,0x0
  00f4:07a4  MOV DX,AX
  00f4:07a6  PUSH DX
  00f4:07a7  PUSH AX
  00f4:07a8  MOV AX,0x0
  00f4:07ab  PUSH AX
  00f4:07ac  CALLF 0x00f4:04a8
  00f4:07b1  POP BP
  00f4:07b2  POP DS
  00f4:07b3  RETF 0x4

FUN_00f4_07b6:
  00f4:07b6  PUSH BP
  00f4:07b7  MOV BP,SP
  00f4:07b9  LES BX,[BP + 0x6]
  00f4:07bc  PUSH ES
  00f4:07bd  PUSH BX
  00f4:07be  PUSH word ptr [BP + 0x4]
  00f4:07c1  MOV AX,0x4e
  00f4:07c4  PUSH DS
  00f4:07c5  PUSH AX
  00f4:07c6  MOV AX,0x50
  00f4:07c9  PUSH DS
  00f4:07ca  PUSH AX
  00f4:07cb  CALLF 0x00f0:028b
  00f4:07d0  CMP word ptr [0x50],0x0
  00f4:07d5  JZ 0x00f4:0810
  00f4:07d7  LES BX,[BP + 0x6]
  00f4:07da  MOV SI,word ptr [0x4e]
  00f4:07de  LEA AX,[BX + SI]
  00f4:07e0  PUSH ES
  00f4:07e1  PUSH AX
  00f4:07e2  PUSH word ptr [0x50]
  00f4:07e6  CALLF 0x00f0:03b2
  00f4:07eb  CMP AX,0x1
  00f4:07ee  JNZ 0x00f4:0810
  00f4:07f0  LES BX,[BP + 0x6]
  00f4:07f3  MOV SI,word ptr [0x4e]
  00f4:07f7  LEA AX,[BX + SI]
  00f4:07f9  PUSH ES
  00f4:07fa  PUSH AX
  00f4:07fb  PUSH word ptr [0x50]
  00f4:07ff  MOV AX,0x4c
  00f4:0802  PUSH DS
  00f4:0803  PUSH AX
  00f4:0804  CALLF 0x00f0:02e8
  00f4:0809  CMP word ptr [0x4c],0x0
  00f4:080e  JZ 0x00f4:0814
  00f4:0810  MOV AL,0x0
  00f4:0812  JMP 0x00f4:0816
  00f4:0814  MOV AL,0xff
  00f4:0816  POP BP
  00f4:0817  RET 0x6

HELDSP_18_MAR_85_081a:
  00f4:081a  PUSH DS
  00f4:081b  MOV DS,word ptr CS:[0x0]
  00f4:0820  PUSH BP
  00f4:0821  MOV BP,SP
  00f4:0823  LES BX,[BP + 0x8]
  00f4:0826  PUSH ES
  00f4:0827  PUSH BX
  00f4:0828  CALLF 0x00f2:149c
  00f4:082d  LES BX,[BP + 0x8]
  00f4:0830  PUSH ES
  00f4:0831  PUSH BX
  00f4:0832  MOV AX,0x52
  00f4:0835  PUSH DS
  00f4:0836  PUSH AX
  00f4:0837  MOV AX,0x0
  00f4:083a  PUSH AX
  00f4:083b  CALLF 0x00ee:04f6
  00f4:0840  MOV AX,[0x54]
  00f4:0843  OR AX,word ptr [0x52]
  00f4:0847  JZ 0x00f4:0866
  00f4:0849  LES BX,[BP + 0x8]
  00f4:084c  PUSH ES
  00f4:084d  PUSH BX
  00f4:084e  MOV AX,0x56
  00f4:0851  PUSH DS
  00f4:0852  PUSH AX
  00f4:0853  LES BX,[0x52]
  00f4:0857  PUSH word ptr ES:[BX]
  00f4:085a  CALLF 0x00ee:03dd
  00f4:085f  MOV AX,[0x58]
  00f4:0862  OR AX,word ptr [0x56]
  00f4:0866  JNZ 0x00f4:086b
  00f4:0868  JMP 0x00f4:0a07
  00f4:086b  LES BX,[BP + 0x8]
  00f4:086e  LEA AX,[BX + 0xb0]
  00f4:0872  MOV [0x5a],AX
  00f4:0875  MOV word ptr [0x5c],ES
  00f4:0879  MOV AX,0x0
  00f4:087c  MOV [0x5e],AX
  00f4:087f  LES BX,[0x52]
  00f4:0883  CMP word ptr ES:[BX + 0x2],0x0
  00f4:0888  JNZ 0x00f4:088f
  00f4:088a  MOV DX,0x0
  00f4:088d  JMP 0x00f4:089b
  00f4:088f  LES BX,[0x52]
  00f4:0893  MOV AX,word ptr ES:[BX + 0x6]
  00f4:0897  MOV DX,word ptr ES:[BX + 0x8]
  00f4:089b  MOV [0x66],AX
  00f4:089e  MOV word ptr [0x68],DX
  00f4:08a2  LES BX,[0x56]
  00f4:08a6  LES BX,ES:[BX]
  00f4:08a9  PUSH ES
  00f4:08aa  PUSH BX
  00f4:08ab  PUSH word ptr [0x68]
  00f4:08af  PUSH word ptr [0x66]
  00f4:08b3  CALLF 0x00ea:0825
  00f4:08b8  CMP AX,-0x1
  00f4:08bb  JG 0x00f4:08c2
  00f4:08bd  MOV AX,0xfef0
  00f4:08c0  JMP 0x00f4:08e7
  00f4:08c2  LES BX,[0x56]
  00f4:08c6  LES BX,ES:[BX]
  00f4:08c9  PUSH ES
  00f4:08ca  PUSH BX
  00f4:08cb  LES BX,[0x5a]
  00f4:08cf  PUSH ES
  00f4:08d0  PUSH BX
  00f4:08d1  MOV AX,0x78
  00f4:08d4  PUSH AX
  00f4:08d5  MOV AX,0x5e
  00f4:08d8  PUSH DS
  00f4:08d9  PUSH AX
  00f4:08da  CALLF 0x00ea:0ec6
  00f4:08df  CMP AX,-0x1
  00f4:08e2  JG 0x00f4:08ea
  00f4:08e4  MOV AX,0xfeee
  00f4:08e7  JMP 0x00f4:0a0a
  00f4:08ea  CMP word ptr [0x5e],0x0
  00f4:08ef  JZ 0x00f4:08f5
  00f4:08f1  DEC word ptr [0x5e]
  00f4:08f5  MOV word ptr [0x62],0x0
  00f4:08fb  LES BX,[0x52]
  00f4:08ff  CMP word ptr ES:[BX + 0x2],0x0
  00f4:0904  JZ 0x00f4:0929
  00f4:0906  LES BX,[0x5a]
  00f4:090a  PUSH ES
  00f4:090b  PUSH BX
  00f4:090c  PUSH word ptr [0x5e]
  00f4:0910  MOV AX,0x50
  00f4:0913  PUSH AX
  00f4:0914  MOV AX,0x9
  00f4:0917  PUSH AX
  00f4:0918  MOV AX,0x60
  00f4:091b  PUSH DS
  00f4:091c  PUSH AX
  00f4:091d  MOV AX,0x62
  00f4:0920  PUSH DS
  00f4:0921  PUSH AX
  00f4:0922  CALLF 0x00f0:01fb
  00f4:0927  JMP 0x00f4:09a2
  00f4:0929  LES BX,[0x5a]
  00f4:092d  PUSH ES
  00f4:092e  PUSH BX
  00f4:092f  PUSH word ptr [0x5e]
  00f4:0933  CALL 0x00f4:07b6
  00f4:0936  CMP AL,0xff
  00f4:0938  JNZ 0x00f4:09a2
  00f4:093a  LES BX,[0x5a]
  00f4:093e  PUSH ES
  00f4:093f  PUSH BX
  00f4:0940  PUSH word ptr [0x5e]
  00f4:0944  MOV AX,0x50
  00f4:0947  PUSH AX
  00f4:0948  MOV AX,0x9
  00f4:094b  PUSH AX
  00f4:094c  MOV AX,0x60
  00f4:094f  PUSH DS
  00f4:0950  PUSH AX
  00f4:0951  MOV AX,0x62
  00f4:0954  PUSH DS
  00f4:0955  PUSH AX
  00f4:0956  CALLF 0x00f0:01fb
  00f4:095b  CMP word ptr [0x62],0x0
  00f4:0960  JZ 0x00f4:09a2
  00f4:0962  MOV AL,0x20
  00f4:0964  LES DI,[0x5a]
  00f4:0968  MOV CX,0x3c
  00f4:096b  CLD
  00f4:096c  STOSB.REP ES:DI
  00f4:096e  MOV SI,0x17df
  00f4:0971  LES DI,[0x5a]
  00f4:0975  MOV CX,0x2
  00f4:0978  CLD
  00f4:0979  MOVSB.REP ES:DI,SI
  00f4:097b  MOV word ptr [0x6a],0x3a
  00f4:0981  LES BX,[BP + 0x8]
  00f4:0984  PUSH ES
  00f4:0985  PUSH BX
  00f4:0986  LES BX,[0x5a]
  00f4:098a  LEA AX,[BX + 0x2]
  00f4:098d  PUSH ES
  00f4:098e  PUSH AX
  00f4:098f  MOV AX,0x6a
  00f4:0992  PUSH DS
  00f4:0993  PUSH AX
  00f4:0994  MOV AX,0xffff
  00f4:0997  PUSH AX
  00f4:0998  MOV AX,0x64
  00f4:099b  PUSH DS
  00f4:099c  PUSH AX
  00f4:099d  CALLF 0x00f2:01a8
  00f4:09a2  CMP word ptr [0x62],0x0
  00f4:09a7  JZ 0x00f4:09bd
  00f4:09a9  LES BX,[BP + 0x8]
  00f4:09ac  PUSH ES
  00f4:09ad  PUSH BX
  00f4:09ae  LES BX,[0x5a]
  00f4:09b2  PUSH ES
  00f4:09b3  PUSH BX
  00f4:09b4  PUSH word ptr [0x5e]
  00f4:09b8  CALL 0x00f4:0539
  00f4:09bb  JMP 0x00f4:0a07
  00f4:09bd  LES BX,[BP + 0x8]
  00f4:09c0  CMP word ptr ES:[BX + 0x9e],0x0
  00f4:09c6  JLE 0x00f4:09fd
  00f4:09c8  MOV word ptr [0x5e],0x78
  00f4:09ce  PUSH ES
  00f4:09cf  PUSH BX
  00f4:09d0  LES BX,[0x5a]
  00f4:09d4  PUSH ES
  00f4:09d5  PUSH BX
  00f4:09d6  MOV AX,0x5e
  00f4:09d9  PUSH DS
  00f4:09da  PUSH AX
  00f4:09db  MOV AX,0xffff
  00f4:09de  PUSH AX
  00f4:09df  MOV AX,0x64
  00f4:09e2  PUSH DS
  00f4:09e3  PUSH AX
  00f4:09e4  CALLF 0x00f2:01a8
  00f4:09e9  LES BX,[BP + 0x8]
  00f4:09ec  PUSH ES
  00f4:09ed  PUSH BX
  00f4:09ee  LES BX,[0x5a]
  00f4:09f2  PUSH ES
  00f4:09f3  PUSH BX
  00f4:09f4  PUSH word ptr [0x5e]
  00f4:09f8  CALL 0x00f4:00d2
  00f4:09fb  JMP 0x00f4:0a07
  00f4:09fd  LES BX,[BP + 0x8]
  00f4:0a00  PUSH ES
  00f4:0a01  PUSH BX
  00f4:0a02  CALLF 0x00f4:068d
  00f4:0a07  MOV AX,0x2
  00f4:0a0a  POP BP
  00f4:0a0b  POP DS
  00f4:0a0c  RETF 0x4

FUN_00f4_0a0f:
  00f4:0a0f  PUSH BP
  00f4:0a10  MOV BP,SP
  00f4:0a12  MOV AL,0x0
  00f4:0a14  LES BX,[BP + 0x4]
  00f4:0a17  MOV byte ptr ES:[BX],AL
  00f4:0a1a  LES BX,[BP + 0x10]
  00f4:0a1d  MOV CX,word ptr ES:[BX]
  00f4:0a20  MOV word ptr [0x8e],CX
  00f4:0a24  MOV CX,0x0
  00f4:0a27  MOV DX,CX
  00f4:0a29  LES BX,[BP + 0xc]
  00f4:0a2c  MOV word ptr ES:[BX],CX
  00f4:0a2f  MOV word ptr ES:[BX + 0x2],DX
  00f4:0a33  LES BX,[BP + 0x1a]
  00f4:0a36  PUSH ES
  00f4:0a37  PUSH BX
  00f4:0a38  MOV CX,0x70
  00f4:0a3b  PUSH DS
  00f4:0a3c  PUSH CX
  00f4:0a3d  MOV AH,0x0
  00f4:0a3f  PUSH AX
  00f4:0a40  CALLF 0x00ee:04f6
  00f4:0a45  MOV AX,[0x72]
  00f4:0a48  OR AX,word ptr [0x70]
  00f4:0a4c  JZ 0x00f4:0a6b
  00f4:0a4e  LES BX,[BP + 0x1a]
  00f4:0a51  PUSH ES
  00f4:0a52  PUSH BX
  00f4:0a53  MOV AX,0x74
  00f4:0a56  PUSH DS
  00f4:0a57  PUSH AX
  00f4:0a58  LES BX,[0x70]
  00f4:0a5c  PUSH word ptr ES:[BX]
  00f4:0a5f  CALLF 0x00ee:03dd
  00f4:0a64  MOV AX,[0x76]
  00f4:0a67  OR AX,word ptr [0x74]
  00f4:0a6b  JZ 0x00f4:0adc
  00f4:0a6d  LES BX,[0x74]
  00f4:0a71  LES AX,ES:[BX]
  00f4:0a74  PUSH ES
  00f4:0a75  LES BX,[BP + 0xc]
  00f4:0a78  MOV word ptr ES:[BX],AX
  00f4:0a7b  POP DX
  00f4:0a7c  MOV word ptr ES:[BX + 0x2],DX
  00f4:0a80  PUSH DX
  00f4:0a81  PUSH AX
  00f4:0a82  LES BX,[0x70]
  00f4:0a86  PUSH word ptr ES:[BX + 0x8]
  00f4:0a8a  PUSH word ptr ES:[BX + 0x6]
  00f4:0a8e  CALLF 0x00ea:0825
  00f4:0a93  CMP AX,-0x1
  00f4:0a96  JG 0x00f4:0a9d
  00f4:0a98  MOV AX,0xfef0
  00f4:0a9b  JMP 0x00f4:0b08
  00f4:0a9d  LES BX,[0x70]
  00f4:0aa1  CMP word ptr ES:[BX + 0x2],0x0
  00f4:0aa6  JZ 0x00f4:0ac8
  00f4:0aa8  LES BX,[BP + 0xc]
  00f4:0aab  LES BX,ES:[BX]
  00f4:0aae  PUSH ES
  00f4:0aaf  PUSH BX
  00f4:0ab0  LES BX,[BP + 0x14]
  00f4:0ab3  PUSH ES
  00f4:0ab4  PUSH BX
  00f4:0ab5  PUSH word ptr [0x8e]
  00f4:0ab9  LES BX,[BP + 0x10]
  00f4:0abc  PUSH ES
  00f4:0abd  PUSH BX
  00f4:0abe  CALLF 0x00ea:0ec6
  00f4:0ac3  CMP AX,-0x1
  00f4:0ac6  JLE 0x00f4:0b2d
  00f4:0ac8  MOV word ptr [0x9a],0x2
  00f4:0ace  MOV AX,[0x9a]
  00f4:0ad1  CMP AX,0x2
  00f4:0ad4  JGE 0x00f4:0ad9
  00f4:0ad6  JMP 0x00f4:0ba2
  00f4:0ad9  CMP AX,0x101
  00f4:0adc  JNZ 0x00f4:0ae1
  00f4:0ade  JMP 0x00f4:0ba2
  00f4:0ae1  LES BX,[BP + 0x4]
  00f4:0ae4  MOV AL,byte ptr ES:[BX]
  00f4:0ae7  RCR AL,0x1
  00f4:0ae9  JNC 0x00f4:0aee
  00f4:0aeb  JMP 0x00f4:0ba2
  00f4:0aee  LES BX,[BP + 0xc]
  00f4:0af1  LES BX,ES:[BX]
  00f4:0af4  PUSH ES
  00f4:0af5  PUSH BX
  00f4:0af6  LES BX,[BP + 0x8]
  00f4:0af9  PUSH ES
  00f4:0afa  PUSH BX
  00f4:0afb  CALLF 0x00ea:0793
  00f4:0b00  CMP AX,-0x1
  00f4:0b03  JG 0x00f4:0b0a
  00f4:0b05  MOV AX,0xfeef
  00f4:0b08  JMP 0x00f4:0b30
  00f4:0b0a  LES BX,[BP + 0xc]
  00f4:0b0d  LES BX,ES:[BX]
  00f4:0b10  PUSH ES
  00f4:0b11  PUSH BX
  00f4:0b12  LES BX,[BP + 0x14]
  00f4:0b15  PUSH ES
  00f4:0b16  PUSH BX
  00f4:0b17  PUSH word ptr [0x8e]
  00f4:0b1b  LES BX,[BP + 0x10]
  00f4:0b1e  PUSH ES
  00f4:0b1f  PUSH BX
  00f4:0b20  CALLF 0x00ea:0ec6
  00f4:0b25  MOV [0x9a],AX
  00f4:0b28  CMP AX,-0x1
  00f4:0b2b  JG 0x00f4:0b32
  00f4:0b2d  MOV AX,0xfeee
  00f4:0b30  JMP 0x00f4:0ba5
  00f4:0b32  LES BX,[BP + 0x10]
  00f4:0b35  MOV AX,word ptr ES:[BX]
  00f4:0b38  CMP AX,0x1
  00f4:0b3b  JBE 0x00f4:0ace
  00f4:0b3d  DEC AX
  00f4:0b3e  MOV word ptr ES:[BX],AX
  00f4:0b41  LES BX,[BP + 0x14]
  00f4:0b44  PUSH ES
  00f4:0b45  PUSH BX
  00f4:0b46  PUSH AX
  00f4:0b47  MOV AX,0x92
  00f4:0b4a  PUSH DS
  00f4:0b4b  PUSH AX
  00f4:0b4c  MOV AX,0x94
  00f4:0b4f  PUSH DS
  00f4:0b50  PUSH AX
  00f4:0b51  CALLF 0x00f0:028b
  00f4:0b56  LES BX,[BP + 0x14]
  00f4:0b59  MOV SI,word ptr [0x92]
  00f4:0b5d  LEA AX,[BX + SI]
  00f4:0b5f  PUSH ES
  00f4:0b60  PUSH AX
  00f4:0b61  PUSH word ptr [0x94]
  00f4:0b65  CALLF 0x00f0:03b2
  00f4:0b6a  MOV [0x96],AX
  00f4:0b6d  LES BX,[0x70]
  00f4:0b71  MOV CX,word ptr ES:[BX + 0x2]
  00f4:0b75  INC CX
  00f4:0b76  CMP CX,AX
  00f4:0b78  JNZ 0x00f4:0b9f
  00f4:0b7a  LES BX,[BP + 0x14]
  00f4:0b7d  PUSH ES
  00f4:0b7e  PUSH BX
  00f4:0b7f  LES BX,[BP + 0x10]
  00f4:0b82  PUSH word ptr ES:[BX]
  00f4:0b85  MOV AX,0x98
  00f4:0b88  PUSH DS
  00f4:0b89  PUSH AX
  00f4:0b8a  CALLF 0x00f0:02e8
  00f4:0b8f  MOV AX,word ptr [BP + 0x18]
  00f4:0b92  CMP AX,word ptr [0x98]
  00f4:0b96  JNZ 0x00f4:0b9f
  00f4:0b98  LES BX,[BP + 0x4]
  00f4:0b9b  MOV byte ptr ES:[BX],0xff
  00f4:0b9f  JMP 0x00f4:0ace
  00f4:0ba2  MOV AX,0x2
  00f4:0ba5  POP BP
  00f4:0ba6  RET 0x1a

FUN_00f4_0ba9:
  00f4:0ba9  PUSH BP
  00f4:0baa  MOV BP,SP
  00f4:0bac  LES BX,[BP + 0x12]
  00f4:0baf  LEA AX,[BX + 0xb0]
  00f4:0bb3  MOV [0x9c],AX
  00f4:0bb6  MOV word ptr [0x9e],ES
  00f4:0bba  MOV word ptr [0xa0],0x0
  00f4:0bc0  CMP byte ptr [BP + 0x4],0x0
  00f4:0bc4  JNZ 0x00f4:0c07
  00f4:0bc6  LES BX,[BP + 0xe]
  00f4:0bc9  PUSH ES
  00f4:0bca  PUSH BX
  00f4:0bcb  PUSH word ptr [BP + 0x8]
  00f4:0bce  PUSH word ptr [BP + 0x6]
  00f4:0bd1  CALLF 0x00ea:0825
  00f4:0bd6  CMP AX,-0x1
  00f4:0bd9  JLE 0x00f4:0c19
  00f4:0bdb  LES BX,[BP + 0xe]
  00f4:0bde  PUSH ES
  00f4:0bdf  PUSH BX
  00f4:0be0  LES BX,[0x9c]
  00f4:0be4  PUSH ES
  00f4:0be5  PUSH BX
  00f4:0be6  MOV AX,0x78
  00f4:0be9  PUSH AX
  00f4:0bea  MOV AX,0xa0
  00f4:0bed  PUSH DS
  00f4:0bee  PUSH AX
  00f4:0bef  CALLF 0x00ea:0ec6
  00f4:0bf4  CMP AX,-0x1
  00f4:0bf7  JLE 0x00f4:0c37
  00f4:0bf9  CMP word ptr [0xa0],0x0
  00f4:0bfe  JZ 0x00f4:0c04
  00f4:0c00  DEC word ptr [0xa0]
  00f4:0c04  JMP 0x00f4:0c9f
  00f4:0c07  LES BX,[BP + 0xa]
  00f4:0c0a  PUSH ES
  00f4:0c0b  PUSH BX
  00f4:0c0c  MOV AX,0x0
  00f4:0c0f  PUSH AX
  00f4:0c10  PUSH AX
  00f4:0c11  CALLF 0x00ea:0825
  00f4:0c16  CMP AX,-0x1
  00f4:0c19  JLE 0x00f4:0c69
  00f4:0c1b  LES BX,[BP + 0xa]
  00f4:0c1e  PUSH ES
  00f4:0c1f  PUSH BX
  00f4:0c20  LES BX,[0x9c]
  00f4:0c24  PUSH ES
  00f4:0c25  PUSH BX
  00f4:0c26  MOV AX,0x78
  00f4:0c29  PUSH AX
  00f4:0c2a  MOV AX,0xa0
  00f4:0c2d  PUSH DS
  00f4:0c2e  PUSH AX
  00f4:0c2f  CALLF 0x00ea:0ec6
  00f4:0c34  CMP AX,-0x1
  00f4:0c37  JLE 0x00f4:0c9d
  00f4:0c39  CMP word ptr [0xa0],0x0
  00f4:0c3e  JZ 0x00f4:0c44
  00f4:0c40  DEC word ptr [0xa0]
  00f4:0c44  LES BX,[0x9c]
  00f4:0c48  PUSH ES
  00f4:0c49  PUSH BX
  00f4:0c4a  PUSH word ptr [0xa0]
  00f4:0c4e  CALL 0x00f4:07b6
  00f4:0c51  MOV [0x167],AL
  00f4:0c54  LES BX,[BP + 0xe]
  00f4:0c57  PUSH ES
  00f4:0c58  PUSH BX
  00f4:0c59  PUSH word ptr [BP + 0x8]
  00f4:0c5c  PUSH word ptr [BP + 0x6]
  00f4:0c5f  CALLF 0x00ea:0825
  00f4:0c64  CMP AX,-0x1
  00f4:0c67  JG 0x00f4:0c6e
  00f4:0c69  MOV AX,0xfef0
  00f4:0c6c  JMP 0x00f4:0cd4
  00f4:0c6e  CMP byte ptr [0x167],0xff
  00f4:0c73  JNZ 0x00f4:0cb3
  00f4:0c75  MOV AL,0x20
  00f4:0c77  LES DI,[0x9c]
  00f4:0c7b  MOV CX,0x3c
  00f4:0c7e  CLD
  00f4:0c7f  STOSB.REP ES:DI
  00f4:0c81  LES BX,[BP + 0xe]
  00f4:0c84  PUSH ES
  00f4:0c85  PUSH BX
  00f4:0c86  LES BX,[0x9c]
  00f4:0c8a  PUSH ES
  00f4:0c8b  PUSH BX
  00f4:0c8c  MOV AX,0x3c
  00f4:0c8f  PUSH AX
  00f4:0c90  MOV AX,0xa6
  00f4:0c93  PUSH DS
  00f4:0c94  PUSH AX
  00f4:0c95  CALLF 0x00ea:0ec6
  00f4:0c9a  CMP AX,-0x1
  00f4:0c9d  JLE 0x00f4:0cd1
  00f4:0c9f  LES BX,[BP + 0x12]
  00f4:0ca2  PUSH ES
  00f4:0ca3  PUSH BX
  00f4:0ca4  LES BX,[0x9c]
  00f4:0ca8  PUSH ES
  00f4:0ca9  PUSH BX
  00f4:0caa  PUSH word ptr [0xa0]
  00f4:0cae  CALL 0x00f4:0539
  00f4:0cb1  JMP 0x00f4:0d30
  00f4:0cb3  LES BX,[BP + 0xe]
  00f4:0cb6  PUSH ES
  00f4:0cb7  PUSH BX
  00f4:0cb8  LES BX,[0x9c]
  00f4:0cbc  PUSH ES
  00f4:0cbd  PUSH BX
  00f4:0cbe  MOV AX,0x78
  00f4:0cc1  PUSH AX
  00f4:0cc2  MOV AX,0xa0
  00f4:0cc5  PUSH DS
  00f4:0cc6  PUSH AX
  00f4:0cc7  CALLF 0x00ea:0ec6
  00f4:0ccc  CMP AX,-0x1
  00f4:0ccf  JG 0x00f4:0cd6
  00f4:0cd1  MOV AX,0xfeee
  00f4:0cd4  JMP 0x00f4:0d33
  00f4:0cd6  LES BX,[0x9c]
  00f4:0cda  PUSH ES
  00f4:0cdb  PUSH BX
  00f4:0cdc  PUSH word ptr [0xa0]
  00f4:0ce0  MOV AX,0xa2
  00f4:0ce3  PUSH DS
  00f4:0ce4  PUSH AX
  00f4:0ce5  MOV AX,0xa4
  00f4:0ce8  PUSH DS
  00f4:0ce9  PUSH AX
  00f4:0cea  CALLF 0x00f0:028b
  00f4:0cef  LES BX,[0x9c]
  00f4:0cf3  PUSH ES
  00f4:0cf4  PUSH BX
  00f4:0cf5  PUSH word ptr [0xa0]
  00f4:0cf9  MOV CX,word ptr [0xa2]
  00f4:0cfd  MOV AX,[0xa4]
  00f4:0d00  ADD CX,AX
  00f4:0d02  PUSH CX
  00f4:0d03  MOV CX,0x3c
  00f4:0d06  SUB CX,AX
  00f4:0d08  PUSH CX
  00f4:0d09  MOV AX,0xa2
  00f4:0d0c  PUSH DS
  00f4:0d0d  PUSH AX
  00f4:0d0e  MOV AX,0xa4
  00f4:0d11  PUSH DS
  00f4:0d12  PUSH AX
  00f4:0d13  CALLF 0x00f0:01fb
  00f4:0d18  LES BX,[BP + 0x12]
  00f4:0d1b  PUSH ES
  00f4:0d1c  PUSH BX
  00f4:0d1d  LES BX,[0x9c]
  00f4:0d21  MOV SI,word ptr [0xa2]
  00f4:0d25  LEA AX,[BX + SI]
  00f4:0d27  PUSH ES
  00f4:0d28  PUSH AX
  00f4:0d29  PUSH word ptr [0xa4]
  00f4:0d2d  CALL 0x00f4:00d2
  00f4:0d30  MOV AX,0x2
  00f4:0d33  POP BP
  00f4:0d34  RET 0x12

HELDSP_18_MAR_85_0d37:
  00f4:0d37  PUSH DS
  00f4:0d38  MOV DS,word ptr CS:[0x0]
  00f4:0d3d  PUSH BP
  00f4:0d3e  MOV BP,SP
  00f4:0d40  MOV AL,0x0
  00f4:0d42  MOV DI,0xc2
  00f4:0d45  MOV CX,0x6
  00f4:0d48  PUSH DS
  00f4:0d49  POP ES
  00f4:0d4a  CLD
  00f4:0d4b  STOSB.REP ES:DI
  00f4:0d4d  MOV AL,0x0
  00f4:0d4f  MOV DI,0xb2
  00f4:0d52  MOV CX,0x10
  00f4:0d55  PUSH DS
  00f4:0d56  POP ES
  00f4:0d57  CLD
  00f4:0d58  STOSB.REP ES:DI
  00f4:0d5a  LES BX,[BP + 0xa]
  00f4:0d5d  LEA AX,[BX + 0xb0]
  00f4:0d61  MOV [0xcc],AX
  00f4:0d64  MOV word ptr [0xce],ES
  00f4:0d68  MOV word ptr [0xd0],0x78
  00f4:0d6e  LES BX,[BP + 0xa]
  00f4:0d71  PUSH ES
  00f4:0d72  PUSH BX
  00f4:0d73  PUSH word ptr [BP + 0x8]
  00f4:0d76  LES BX,[0xcc]
  00f4:0d7a  PUSH ES
  00f4:0d7b  PUSH BX
  00f4:0d7c  MOV AX,0xd0
  00f4:0d7f  PUSH DS
  00f4:0d80  PUSH AX
  00f4:0d81  MOV AX,0xe0
  00f4:0d84  PUSH DS
  00f4:0d85  PUSH AX
  00f4:0d86  MOV AX,0xc8
  00f4:0d89  PUSH DS
  00f4:0d8a  PUSH AX
  00f4:0d8b  MOV AX,0x168
  00f4:0d8e  PUSH DS
  00f4:0d8f  PUSH AX
  00f4:0d90  CALL 0x00f4:0a0f
  00f4:0d93  MOV [0xe6],AX
  00f4:0d96  CMP AX,-0x1
  00f4:0d99  JLE 0x00f4:0da5
  00f4:0d9b  MOV AL,[0x168]
  00f4:0d9e  RCR AL,0x1
  00f4:0da0  JC 0x00f4:0da8
  00f4:0da2  MOV AX,0xfeed
  00f4:0da5  JMP 0x00f4:1087
  00f4:0da8  MOV word ptr [0xd4],0x0
  00f4:0dae  LES BX,[0xcc]
  00f4:0db2  PUSH ES
  00f4:0db3  PUSH BX
  00f4:0db4  PUSH word ptr [0xd0]
  00f4:0db8  MOV AX,0x50
  00f4:0dbb  PUSH AX
  00f4:0dbc  MOV AX,0x9
  00f4:0dbf  PUSH AX
  00f4:0dc0  MOV AX,0xd2
  00f4:0dc3  PUSH DS
  00f4:0dc4  PUSH AX
  00f4:0dc5  MOV AX,0xd4
  00f4:0dc8  PUSH DS
  00f4:0dc9  PUSH AX
  00f4:0dca  CALLF 0x00f0:01fb
  00f4:0dcf  MOV AL,0x0
  00f4:0dd1  MOV [0x16a],AL
  00f4:0dd4  CMP word ptr [0xd4],0x0
  00f4:0dd9  JNZ 0x00f4:0dde
  00f4:0ddb  JMP 0x00f4:0ea0
  00f4:0dde  MOV [0x169],AL
  00f4:0de1  LES BX,[0xcc]
  00f4:0de5  PUSH ES
  00f4:0de6  PUSH BX
  00f4:0de7  PUSH word ptr [0xd0]
  00f4:0deb  MOV AX,0xd6
  00f4:0dee  PUSH DS
  00f4:0def  PUSH AX
  00f4:0df0  CALLF 0x00f0:02e8
  00f4:0df5  LES BX,[BP + 0xa]
  00f4:0df8  PUSH ES
  00f4:0df9  PUSH BX
  00f4:0dfa  MOV AX,0xaa
  00f4:0dfd  PUSH DS
  00f4:0dfe  PUSH AX
  00f4:0dff  MOV AX,0x0
  00f4:0e02  PUSH AX
  00f4:0e03  CALLF 0x00ee:04f6
  00f4:0e08  MOV AX,[0xac]
  00f4:0e0b  OR AX,word ptr [0xaa]
  00f4:0e0f  JNZ 0x00f4:0e14
  00f4:0e11  JMP 0x00f4:1084
  00f4:0e14  LES BX,[0xaa]
  00f4:0e18  MOV AX,word ptr ES:[BX]
  00f4:0e1b  MOV [0xb2],AX
  00f4:0e1e  MOV AX,word ptr ES:[BX + 0x2]
  00f4:0e22  INC AX
  00f4:0e23  MOV [0xb4],AX
  00f4:0e26  MOV AX,[0xd6]
  00f4:0e29  MOV [0xb6],AX
  00f4:0e2c  MOV AX,[0xc8]
  00f4:0e2f  MOV DX,word ptr [0xca]
  00f4:0e33  MOV [0xb8],AX
  00f4:0e36  MOV word ptr [0xba],DX
  00f4:0e3a  MOV AX,0x0
  00f4:0e3d  MOV DX,AX
  00f4:0e3f  MOV [0xbc],AX
  00f4:0e42  MOV word ptr [0xbe],DX
  00f4:0e46  LES BX,[BP + 0xa]
  00f4:0e49  PUSH ES
  00f4:0e4a  PUSH BX
  00f4:0e4b  MOV AX,0xae
  00f4:0e4e  PUSH DS
  00f4:0e4f  PUSH AX
  00f4:0e50  MOV AX,0x0
  00f4:0e53  PUSH AX
  00f4:0e54  CALLF 0x00ee:0446
  00f4:0e59  LES SI,[0xae]
  00f4:0e5d  MOV DI,0xc2
  00f4:0e60  MOV CX,0x6
  00f4:0e63  PUSH DS
  00f4:0e64  PUSH ES
  00f4:0e65  MOV ES,word ptr [BP + -0x2]
  00f4:0e68  POP DS
  00f4:0e69  CLD
  00f4:0e6a  MOVSB.REP ES:DI,SI
  00f4:0e6c  POP DS
  00f4:0e6d  LES BX,[BP + 0xa]
  00f4:0e70  PUSH ES
  00f4:0e71  PUSH BX
  00f4:0e72  MOV AX,0xc2
  00f4:0e75  PUSH DS
  00f4:0e76  PUSH AX
  00f4:0e77  MOV AX,0xb2
  00f4:0e7a  PUSH DS
  00f4:0e7b  PUSH AX
  00f4:0e7c  MOV AX,0xbc
  00f4:0e7f  PUSH DS
  00f4:0e80  PUSH AX
  00f4:0e81  CALLF 0x00f2:0806
  00f4:0e86  MOV [0xe6],AX
  00f4:0e89  CMP AX,-0x1
  00f4:0e8c  JLE 0x00f4:0eeb
  00f4:0e8e  MOV AX,[0xbe]
  00f4:0e91  OR AX,word ptr [0xbc]
  00f4:0e95  JNZ 0x00f4:0e9a
  00f4:0e97  JMP 0x00f4:102c
  00f4:0e9a  LES BX,[BP + 0xa]
  00f4:0e9d  JMP 0x00f4:1011
  00f4:0ea0  MOV byte ptr [0x169],0xff
  00f4:0ea5  LES BX,[0xcc]
  00f4:0ea9  PUSH ES
  00f4:0eaa  PUSH BX
  00f4:0eab  PUSH word ptr [0xd0]
  00f4:0eaf  MOV AX,0x3c
  00f4:0eb2  PUSH AX
  00f4:0eb3  MOV AX,0x14
  00f4:0eb6  PUSH AX
  00f4:0eb7  MOV AX,0xd2
  00f4:0eba  PUSH DS
  00f4:0ebb  PUSH AX
  00f4:0ebc  MOV AX,0xd4
  00f4:0ebf  PUSH DS
  00f4:0ec0  PUSH AX
  00f4:0ec1  CALLF 0x00f0:01fb
  00f4:0ec6  LES BX,[BP + 0xa]
  00f4:0ec9  PUSH ES
  00f4:0eca  PUSH BX
  00f4:0ecb  LES BX,[0xcc]
  00f4:0ecf  MOV SI,word ptr [0xd2]
  00f4:0ed3  LEA AX,[BX + SI]
  00f4:0ed5  PUSH ES
  00f4:0ed6  PUSH AX
  00f4:0ed7  PUSH word ptr [0xd4]
  00f4:0edb  MOV AX,0xd8
  00f4:0ede  PUSH DS
  00f4:0edf  PUSH AX
  00f4:0ee0  CALLF 0x00ee:053d
  00f4:0ee5  MOV [0xe6],AX
  00f4:0ee8  CMP AX,-0x1
  00f4:0eeb  JLE 0x00f4:0f18
  00f4:0eed  LES BX,[0xd8]
  00f4:0ef1  PUSH ES
  00f4:0ef2  PUSH BX
  00f4:0ef3  MOV AX,0xdc
  00f4:0ef6  PUSH DS
  00f4:0ef7  PUSH AX
  00f4:0ef8  CALLF 0x00ea:0002
  00f4:0efd  MOV [0xe6],AX
  00f4:0f00  LES BX,[0xd8]
  00f4:0f04  PUSH ES
  00f4:0f05  PUSH BX
  00f4:0f06  CALLF 0x01fa:0090
  00f4:0f0b  MOV [0xe4],AX
  00f4:0f0e  CMP word ptr [0xe6],-0x1
  00f4:0f13  JG 0x00f4:0f1a
  00f4:0f15  MOV AX,0xfefb
  00f4:0f18  JMP 0x00f4:0f7b
  00f4:0f1a  LES BX,[0xdc]
  00f4:0f1e  PUSH ES
  00f4:0f1f  PUSH BX
  00f4:0f20  LES BX,[0xcc]
  00f4:0f24  PUSH ES
  00f4:0f25  PUSH BX
  00f4:0f26  MOV AX,0x78
  00f4:0f29  PUSH AX
  00f4:0f2a  MOV AX,0xd0
  00f4:0f2d  PUSH DS
  00f4:0f2e  PUSH AX
  00f4:0f2f  CALLF 0x00ea:0ec6
  00f4:0f34  CMP AX,-0x1
  00f4:0f37  JLE 0x00f4:0f6a
  00f4:0f39  CMP word ptr [0xd0],0x0
  00f4:0f3e  JZ 0x00f4:0f44
  00f4:0f40  DEC word ptr [0xd0]
  00f4:0f44  LES BX,[0xcc]
  00f4:0f48  PUSH ES
  00f4:0f49  PUSH BX
  00f4:0f4a  PUSH word ptr [0xd0]
  00f4:0f4e  CALL 0x00f4:07b6
  00f4:0f51  RCR AL,0x1
  00f4:0f53  JNC 0x00f4:0f7d
  00f4:0f55  LES BX,[0xdc]
  00f4:0f59  PUSH ES
  00f4:0f5a  PUSH BX
  00f4:0f5b  MOV AX,0xb8
  00f4:0f5e  PUSH DS
  00f4:0f5f  PUSH AX
  00f4:0f60  CALLF 0x00ea:0793
  00f4:0f65  CMP AX,-0x1
  00f4:0f68  JG 0x00f4:0f86
  00f4:0f6a  LES BX,[0xdc]
  00f4:0f6e  PUSH ES
  00f4:0f6f  PUSH BX
  00f4:0f70  CALLF 0x00ea:00d6
  00f4:0f75  MOV [0xe4],AX
  00f4:0f78  MOV AX,0xfeee
  00f4:0f7b  JMP 0x00f4:0fe4
  00f4:0f7d  MOV AX,0x0
  00f4:0f80  MOV [0xb8],AX
  00f4:0f83  MOV [0xba],AX
  00f4:0f86  LES AX,[0xdc]
  00f4:0f8a  MOV [0xc2],AX
  00f4:0f8d  MOV word ptr [0xc4],ES
  00f4:0f91  LES BX,[BP + 0xa]
  00f4:0f94  MOV AX,word ptr ES:[BX + 0x96]
  00f4:0f99  INC AX
  00f4:0f9a  MOV [0xb2],AX
  00f4:0f9d  MOV word ptr [0xb4],0x0
  00f4:0fa3  MOV AX,word ptr [BP + 0x8]
  00f4:0fa6  MOV [0xb6],AX
  00f4:0fa9  MOV AX,0x0
  00f4:0fac  MOV DX,AX
  00f4:0fae  MOV [0xbc],AX
  00f4:0fb1  MOV word ptr [0xbe],DX
  00f4:0fb5  PUSH ES
  00f4:0fb6  PUSH BX
  00f4:0fb7  MOV AX,0xc2
  00f4:0fba  PUSH DS
  00f4:0fbb  PUSH AX
  00f4:0fbc  MOV AX,0xb2
  00f4:0fbf  PUSH DS
  00f4:0fc0  PUSH AX
  00f4:0fc1  MOV AX,0xbc
  00f4:0fc4  PUSH DS
  00f4:0fc5  PUSH AX
  00f4:0fc6  CALLF 0x00f2:0806
  00f4:0fcb  MOV [0xe6],AX
  00f4:0fce  CMP AX,-0x1
  00f4:0fd1  JG 0x00f4:0fe6
  00f4:0fd3  LES BX,[0xdc]
  00f4:0fd7  PUSH ES
  00f4:0fd8  PUSH BX
  00f4:0fd9  CALLF 0x00ea:00d6
  00f4:0fde  MOV [0xe4],AX
  00f4:0fe1  MOV AX,[0xe6]
  00f4:0fe4  JMP 0x00f4:1025
  00f4:0fe6  MOV AX,[0xbe]
  00f4:0fe9  OR AX,word ptr [0xbc]
  00f4:0fed  JZ 0x00f4:1027
  00f4:0fef  LES BX,[BP + 0xa]
  00f4:0ff2  PUSH ES
  00f4:0ff3  PUSH BX
  00f4:0ff4  MOV AX,0xc2
  00f4:0ff7  PUSH DS
  00f4:0ff8  PUSH AX
  00f4:0ff9  CALLF 0x00ee:0180
  00f4:0ffe  MOV [0xe6],AX
  00f4:1001  CMP AX,-0x1
  00f4:1004  JLE 0x00f4:0fe4
  00f4:1006  LES BX,[BP + 0xa]
  00f4:1009  MOV AX,word ptr ES:[BX + 0x96]
  00f4:100e  MOV [0xb2],AX
  00f4:1011  PUSH ES
  00f4:1012  PUSH BX
  00f4:1013  MOV AX,0xb2
  00f4:1016  PUSH DS
  00f4:1017  PUSH AX
  00f4:1018  CALLF 0x00ee:01dc
  00f4:101d  MOV [0xe6],AX
  00f4:1020  CMP AX,-0x1
  00f4:1023  JG 0x00f4:102c
  00f4:1025  JMP 0x00f4:1087
  00f4:1027  MOV byte ptr [0x16a],0xff
  00f4:102c  MOV AX,[0xbe]
  00f4:102f  OR AX,word ptr [0xbc]
  00f4:1033  JNZ 0x00f4:106f
  00f4:1035  LES BX,[BP + 0xa]
  00f4:1038  PUSH ES
  00f4:1039  PUSH BX
  00f4:103a  LES BX,[0xe0]
  00f4:103e  PUSH ES
  00f4:103f  PUSH BX
  00f4:1040  LES BX,[0xc2]
  00f4:1044  PUSH ES
  00f4:1045  PUSH BX
  00f4:1046  PUSH word ptr [0xca]
  00f4:104a  PUSH word ptr [0xc8]
  00f4:104e  PUSH word ptr [0x169]
  00f4:1052  CALL 0x00f4:0ba9
  00f4:1055  MOV [0xe6],AX
  00f4:1058  MOV AL,[0x16a]
  00f4:105b  RCR AL,0x1
  00f4:105d  JNC 0x00f4:107c
  00f4:105f  LES BX,[0xc2]
  00f4:1063  PUSH ES
  00f4:1064  PUSH BX
  00f4:1065  CALLF 0x00ea:00d6
  00f4:106a  MOV [0xe4],AX
  00f4:106d  JMP 0x00f4:107c
  00f4:106f  LES BX,[BP + 0xa]
  00f4:1072  PUSH ES
  00f4:1073  PUSH BX
  00f4:1074  CALLF 0x00f4:081a
  00f4:1079  MOV [0xe6],AX
  00f4:107c  MOV AX,[0xe6]
  00f4:107f  CMP AX,-0x1
  00f4:1082  JLE 0x00f4:1087
  00f4:1084  MOV AX,0x2
  00f4:1087  POP BP
  00f4:1088  POP DS
  00f4:1089  RETF 0x6

FUN_00f4_108c:
  00f4:108c  PUSH BP
  00f4:108d  MOV BP,SP
  00f4:108f  MOV word ptr [0xe8],0x0
  00f4:1095  MOV AX,[0xe8]
  00f4:1098  CMP word ptr [BP + 0x4],AX
  00f4:109b  JBE 0x00f4:10b9
  00f4:109d  LES BX,[BP + 0x6]
  00f4:10a0  MOV SI,AX
  00f4:10a2  MOV CL,byte ptr ES:[BX + SI]
  00f4:10a5  CMP CL,0x61
  00f4:10a8  JC 0x00f4:10b3
  00f4:10aa  CMP CL,0x7a
  00f4:10ad  JA 0x00f4:10b3
  00f4:10af  SUB byte ptr ES:[BX + SI],0x20
  00f4:10b3  INC word ptr [0xe8]
  00f4:10b7  JMP 0x00f4:1095
  00f4:10b9  POP BP
  00f4:10ba  RET 0x6

FUN_00f4_10bd:
  00f4:10bd  PUSH BP
  00f4:10be  MOV BP,SP
  00f4:10c0  MOV AL,[0x30c]
  00f4:10c3  MOV AH,0x0
  00f4:10c5  CMP AX,word ptr [BP + 0x4]
  00f4:10c8  JC 0x00f4:10e4
  00f4:10ca  MOV SI,0x30d
  00f4:10cd  LES DI,[BP + 0x6]
  00f4:10d0  MOV CX,word ptr [BP + 0x4]
  00f4:10d3  CLD
  00f4:10d4  MOV DX,CX
  00f4:10d6  JCXZ 0x00f4:10de
  00f4:10d8  CMPSB.REPE ES:DI,SI
  00f4:10da  JZ 0x00f4:10d4
  00f4:10dc  SUB DX,CX
  00f4:10de  DEC DX
  00f4:10df  CMP DX,-0x1
  00f4:10e2  JZ 0x00f4:10e8
  00f4:10e4  MOV AL,0x0
  00f4:10e6  JMP 0x00f4:10ea
  00f4:10e8  MOV AL,0xff
  00f4:10ea  POP BP
  00f4:10eb  RET 0x6

HELDSP_18_MAR_85_10ee:
  00f4:10ee  PUSH DS
  00f4:10ef  MOV DS,word ptr CS:[0x0]
  00f4:10f4  PUSH BP
  00f4:10f5  MOV BP,SP
  00f4:10f7  MOV AX,0x0
  00f4:10fa  MOV DX,AX
  00f4:10fc  MOV [0xea],AX
  00f4:10ff  MOV word ptr [0xec],DX
  00f4:1103  MOV [0xee],AX
  00f4:1106  MOV word ptr [0xf0],DX
  00f4:110a  LES BX,[BP + 0x8]
  00f4:110d  PUSH ES
  00f4:110e  PUSH BX
  00f4:110f  MOV AX,0x319
  00f4:1112  PUSH DS
  00f4:1113  PUSH AX
  00f4:1114  MOV AX,0x3c
  00f4:1117  PUSH AX
  00f4:1118  CALLF 0x00f4:04a8
  00f4:111d  LES BX,[BP + 0x8]
  00f4:1120  LES BX,ES:[BX + 0xa8]
  00f4:1125  PUSH ES
  00f4:1126  PUSH BX
  00f4:1127  MOV AX,0x355
  00f4:112a  PUSH DS
  00f4:112b  PUSH AX
  00f4:112c  MOV AX,0x6b
  00f4:112f  PUSH AX
  00f4:1130  CALLF 0x01e4:0002
  00f4:1135  LES BX,[BP + 0x8]
  00f4:1138  LES BX,ES:[BX + 0xa8]
  00f4:113d  PUSH ES
  00f4:113e  PUSH BX
  00f4:113f  MOV AX,0x3c0
  00f4:1142  PUSH DS
  00f4:1143  PUSH AX
  00f4:1144  MOV AX,0x8f
  00f4:1147  PUSH AX
  00f4:1148  CALLF 0x01e4:0002
  00f4:114d  LES BX,[BP + 0x8]
  00f4:1150  LES BX,ES:[BX + 0x1a6]
  00f4:1155  MOV word ptr [0xf2],BX
  00f4:1159  MOV word ptr [0xf4],ES
  00f4:115d  LEA SI,[BX + 0x216]
  00f4:1161  MOV DI,0x16b
  00f4:1164  MOV CX,0x3
  00f4:1167  PUSH DS
  00f4:1168  PUSH ES
  00f4:1169  MOV ES,word ptr [BP + -0x2]
  00f4:116c  POP DS
  00f4:116d  CLD
  00f4:116e  MOVSB.REP ES:DI,SI
  00f4:1170  POP DS
  00f4:1171  LES BX,[0xf2]
  00f4:1175  LEA DI,[BX + 0x216]
  00f4:1179  MOV SI,0x316
  00f4:117c  MOV CX,0x3
  00f4:117f  CLD
  00f4:1180  MOVSB.REP ES:DI,SI
  00f4:1182  LES BX,[BP + 0x8]
  00f4:1185  PUSH ES
  00f4:1186  PUSH BX
  00f4:1187  MOV AX,0x16e
  00f4:118a  PUSH DS
  00f4:118b  PUSH AX
  00f4:118c  MOV AX,0x613
  00f4:118f  PUSH DS
  00f4:1190  PUSH AX
  00f4:1191  MOV AX,0x11
  00f4:1194  PUSH AX
  00f4:1195  CALLF 0x00f0:0002
  00f4:119a  MOV [0xf6],AX
  00f4:119d  LES BX,[0xf2]
  00f4:11a1  LEA DI,[BX + 0x216]
  00f4:11a5  MOV SI,0x16b
  00f4:11a8  MOV CX,0x3
  00f4:11ab  CLD
  00f4:11ac  MOVSB.REP ES:DI,SI
  00f4:11ae  CMP word ptr [0xf6],-0x1
  00f4:11b3  JLE 0x00f4:11e6
  00f4:11b5  CMP byte ptr [0x16e],0xff
  00f4:11ba  JZ 0x00f4:11e6
  00f4:11bc  LES BX,[BP + 0x8]
  00f4:11bf  MOV AL,byte ptr ES:[BX + 0x1a5]
  00f4:11c4  RCR AL,0x1
  00f4:11c6  JNC 0x00f4:11e9
  00f4:11c8  LES BX,ES:[BX + 0xa8]
  00f4:11cd  PUSH ES
  00f4:11ce  PUSH BX
  00f4:11cf  MOV AX,0x5e3
  00f4:11d2  PUSH DS
  00f4:11d3  PUSH AX
  00f4:11d4  MOV AX,0x30
  00f4:11d7  PUSH AX
  00f4:11d8  CALLF 0x01e4:0002
  00f4:11dd  LES BX,[BP + 0x8]
  00f4:11e0  MOV byte ptr ES:[BX + 0x1a4],0xff
  00f4:11e6  JMP 0x00f4:13fc
  00f4:11e9  LES BX,[BP + 0x8]
  00f4:11ec  LEA AX,[BX + 0x12a]
  00f4:11f0  PUSH ES
  00f4:11f1  PUSH AX
  00f4:11f2  LES BX,[BP + 0x8]
  00f4:11f5  PUSH word ptr ES:[BX + 0x1a2]
  00f4:11fa  CALL 0x00f4:108c
  00f4:11fd  LES BX,[BP + 0x8]
  00f4:1200  PUSH ES
  00f4:1201  PUSH BX
  00f4:1202  CALLF 0x00f4:0018
  00f4:1207  LES BX,[BP + 0x8]
  00f4:120a  CMP word ptr ES:[BX + 0x1a2],0x0
  00f4:1210  JNZ 0x00f4:1279
  00f4:1212  MOV AX,word ptr ES:[BX + 0xae]
  00f4:1217  OR AX,word ptr ES:[BX + 0xac]
  00f4:121c  JZ 0x00f4:1247
  00f4:121e  LES BX,ES:[BX + 0xa8]
  00f4:1223  PUSH ES
  00f4:1224  PUSH BX
  00f4:1225  MOV AX,0x489
  00f4:1228  PUSH DS
  00f4:1229  PUSH AX
  00f4:122a  MOV AX,0x1f
  00f4:122d  PUSH AX
  00f4:122e  CALLF 0x01e4:0002
  00f4:1233  LES BX,[BP + 0x8]
  00f4:1236  LES BX,ES:[BX + 0xac]
  00f4:123b  PUSH ES
  00f4:123c  PUSH BX
  00f4:123d  CALLF 0x01f4:006c
  00f4:1242  MOV [0xf6],AX
  00f4:1245  JMP 0x00f4:125f
  00f4:1247  LES BX,[BP + 0x8]
  00f4:124a  LES BX,ES:[BX + 0xa8]
  00f4:124f  PUSH ES
  00f4:1250  PUSH BX
  00f4:1251  MOV AX,0x4a8
  00f4:1254  PUSH DS
  00f4:1255  PUSH AX
  00f4:1256  MOV AX,0x28
  00f4:1259  PUSH AX
  00f4:125a  CALLF 0x01e4:0002
  00f4:125f  LES BX,[BP + 0x8]
  00f4:1262  MOV byte ptr ES:[BX + 0x1af],0x0
  00f4:1268  MOV AX,0x0
  00f4:126b  MOV DX,AX
  00f4:126d  MOV word ptr ES:[BX + 0xac],AX
  00f4:1272  MOV word ptr ES:[BX + 0xae],DX
  00f4:1277  JMP 0x00f4:129f
  00f4:1279  LES BX,[BP + 0x8]
  00f4:127c  MOV SI,word ptr ES:[BX + 0x1a2]
  00f4:1281  DEC SI
  00f4:1282  CMP byte ptr ES:[BX + SI + 0x12a],0xb2
  00f4:1288  JNZ 0x00f4:12a2
  00f4:128a  LES BX,ES:[BX + 0xa8]
  00f4:128f  PUSH ES
  00f4:1290  PUSH BX
  00f4:1291  MOV AX,0x5e3
  00f4:1294  PUSH DS
  00f4:1295  PUSH AX
  00f4:1296  MOV AX,0x30
  00f4:1299  PUSH AX
  00f4:129a  CALLF 0x01e4:0002
  00f4:129f  JMP 0x00f4:13c7
  00f4:12a2  LES BX,[BP + 0x8]
  00f4:12a5  LES BX,ES:[BX + 0xa8]
  00f4:12aa  PUSH ES
  00f4:12ab  PUSH BX
  00f4:12ac  CALL 0x00f4:0002
  00f4:12af  CMP AL,0xff
  00f4:12b1  JNZ 0x00f4:12df
  00f4:12b3  LES BX,[BP + 0x8]
  00f4:12b6  LEA AX,[BX + 0x12a]
  00f4:12ba  PUSH ES
  00f4:12bb  PUSH AX
  00f4:12bc  LES BX,[BP + 0x8]
  00f4:12bf  PUSH word ptr ES:[BX + 0x1a2]
  00f4:12c4  CALL 0x00f4:10bd
  00f4:12c7  CMP AL,0xff
  00f4:12c9  JNZ 0x00f4:12df
  00f4:12cb  LES BX,[BP + 0x8]
  00f4:12ce  LES BX,ES:[BX + 0xa8]
  00f4:12d3  PUSH ES
  00f4:12d4  PUSH BX
  00f4:12d5  MOV AX,0x4d0
  00f4:12d8  PUSH DS
  00f4:12d9  PUSH AX
  00f4:12da  MOV AX,0x7d
  00f4:12dd  JMP 0x00f4:1343
  00f4:12df  MOV AL,0x2
  00f4:12e1  PUSH AX
  00f4:12e2  LES BX,[BP + 0x8]
  00f4:12e5  LEA AX,[BX + 0x12a]
  00f4:12e9  PUSH ES
  00f4:12ea  PUSH AX
  00f4:12eb  LES BX,[BP + 0x8]
  00f4:12ee  PUSH word ptr ES:[BX + 0x1a2]
  00f4:12f3  MOV AX,0xea
  00f4:12f6  PUSH DS
  00f4:12f7  PUSH AX
  00f4:12f8  CALLF 0x01f0:007e
  00f4:12fd  MOV [0xf6],AX
  00f4:1300  CMP AX,-0x1
  00f4:1303  JG 0x00f4:1319
  00f4:1305  LES BX,[BP + 0x8]
  00f4:1308  LES BX,ES:[BX + 0xa8]
  00f4:130d  PUSH ES
  00f4:130e  PUSH BX
  00f4:130f  MOV AX,0x54d
  00f4:1312  PUSH DS
  00f4:1313  PUSH AX
  00f4:1314  MOV AX,0x43
  00f4:1317  JMP 0x00f4:1343
  00f4:1319  LES BX,[0xea]
  00f4:131d  PUSH ES
  00f4:131e  PUSH BX
  00f4:131f  MOV AX,0xee
  00f4:1322  PUSH DS
  00f4:1323  PUSH AX
  00f4:1324  CALLF 0x01f4:0063
  00f4:1329  MOV [0xf6],AX
  00f4:132c  CMP AX,-0x1
  00f4:132f  JG 0x00f4:1359
  00f4:1331  LES BX,[BP + 0x8]
  00f4:1334  LES BX,ES:[BX + 0xa8]
  00f4:1339  PUSH ES
  00f4:133a  PUSH BX
  00f4:133b  MOV AX,0x590
  00f4:133e  PUSH DS
  00f4:133f  PUSH AX
  00f4:1340  MOV AX,0x53
  00f4:1343  PUSH AX
  00f4:1344  CALLF 0x01e4:0002
  00f4:1349  LES BX,[BP + 0x8]
  00f4:134c  PUSH ES
  00f4:134d  PUSH BX
  00f4:134e  MOV AX,0xfef2
  00f4:1351  PUSH AX
  00f4:1352  CALLF 0x00f4:183e
  00f4:1357  JMP 0x00f4:13c7
  00f4:1359  LES BX,[BP + 0x8]
  00f4:135c  LES BX,ES:[BX + 0xa8]
  00f4:1361  PUSH ES
  00f4:1362  PUSH BX
  00f4:1363  MOV AX,0x44f
  00f4:1366  PUSH DS
  00f4:1367  PUSH AX
  00f4:1368  MOV AX,0x2c
  00f4:136b  PUSH AX
  00f4:136c  CALLF 0x01e4:0002
  00f4:1371  LES BX,[BP + 0x8]
  00f4:1374  LES BX,ES:[BX + 0xa8]
  00f4:1379  PUSH ES
  00f4:137a  PUSH BX
  00f4:137b  LES BX,[BP + 0x8]
  00f4:137e  LEA AX,[BX + 0x12a]
  00f4:1382  PUSH ES
  00f4:1383  PUSH AX
  00f4:1384  LES BX,[BP + 0x8]
  00f4:1387  PUSH word ptr ES:[BX + 0x1a2]
  00f4:138c  CALLF 0x01e4:0002
  00f4:1391  LES BX,[BP + 0x8]
  00f4:1394  LES BX,ES:[BX + 0xa8]
  00f4:1399  PUSH ES
  00f4:139a  PUSH BX
  00f4:139b  MOV AX,0x47b
  00f4:139e  PUSH DS
  00f4:139f  PUSH AX
  00f4:13a0  MOV AX,0xe
  00f4:13a3  PUSH AX
  00f4:13a4  CALLF 0x01e4:0002
  00f4:13a9  LES BX,[BP + 0x8]
  00f4:13ac  MOV byte ptr ES:[BX + 0x1af],0xff
  00f4:13b2  PUSH ES
  00f4:13b3  LES AX,[0xee]
  00f4:13b7  PUSH ES
  00f4:13b8  MOV ES,word ptr [BP + -0x2]
  00f4:13bb  MOV word ptr ES:[BX + 0xac],AX
  00f4:13c0  POP DX
  00f4:13c1  MOV word ptr ES:[BX + 0xae],DX
  00f4:13c6  POP CX
  00f4:13c7  LES BX,[BP + 0x8]
  00f4:13ca  PUSH ES
  00f4:13cb  PUSH BX
  00f4:13cc  MOV AX,0x0
  00f4:13cf  MOV DX,AX
  00f4:13d1  PUSH DX
  00f4:13d2  PUSH AX
  00f4:13d3  MOV AX,0x0
  00f4:13d6  PUSH AX
  00f4:13d7  CALLF 0x00f4:04a8
  00f4:13dc  LES AX,[0xea]
  00f4:13e0  MOV DI,ES
  00f4:13e2  OR DI,AX
  00f4:13e4  JZ 0x00f4:13fc
  00f4:13e6  PUSH ES
  00f4:13e7  PUSH AX
  00f4:13e8  CALLF 0x01fa:0090
  00f4:13ed  MOV [0xf6],AX
  00f4:13f0  MOV AX,0x0
  00f4:13f3  MOV DX,AX
  00f4:13f5  MOV [0xea],AX
  00f4:13f8  MOV word ptr [0xec],DX
  00f4:13fc  MOV AX,0x2
  00f4:13ff  POP BP
  00f4:1400  POP DS
  00f4:1401  RETF 0x4

HELDSP_18_MAR_85_1670:
  00f4:1670  PUSH DS
  00f4:1671  MOV DS,word ptr CS:[0x0]
  00f4:1676  PUSH BP
  00f4:1677  MOV BP,SP
  00f4:1679  LES BX,[BP + 0x8]
  00f4:167c  LES BX,ES:[BX + 0xa8]
  00f4:1681  PUSH ES
  00f4:1682  PUSH BX
  00f4:1683  MOV AX,0x6d2
  00f4:1686  PUSH DS
  00f4:1687  PUSH AX
  00f4:1688  MOV AX,0x152
  00f4:168b  PUSH AX
  00f4:168c  CALLF 0x01e4:0002
  00f4:1691  LES BX,[BP + 0x8]
  00f4:1694  LES BX,ES:[BX + 0xa8]
  00f4:1699  PUSH ES
  00f4:169a  PUSH BX
  00f4:169b  MOV AX,0x824
  00f4:169e  PUSH DS
  00f4:169f  PUSH AX
  00f4:16a0  MOV AX,0x110
  00f4:16a3  PUSH AX
  00f4:16a4  CALLF 0x01e4:0002
  00f4:16a9  LES BX,[BP + 0x8]
  00f4:16ac  LES BX,ES:[BX + 0xa8]
  00f4:16b1  PUSH ES
  00f4:16b2  PUSH BX
  00f4:16b3  MOV AX,0x934
  00f4:16b6  PUSH DS
  00f4:16b7  PUSH AX
  00f4:16b8  MOV AX,0x177
  00f4:16bb  PUSH AX
  00f4:16bc  CALLF 0x01e4:0002
  00f4:16c1  LES BX,[BP + 0x8]
  00f4:16c4  LES BX,ES:[BX + 0xa8]
  00f4:16c9  PUSH ES
  00f4:16ca  PUSH BX
  00f4:16cb  MOV AX,0xaab
  00f4:16ce  PUSH DS
  00f4:16cf  PUSH AX
  00f4:16d0  MOV AX,0x85
  00f4:16d3  PUSH AX
  00f4:16d4  CALLF 0x01e4:0002
  00f4:16d9  LES BX,[BP + 0x8]
  00f4:16dc  LES BX,ES:[BX + 0xa8]
  00f4:16e1  PUSH ES
  00f4:16e2  PUSH BX
  00f4:16e3  MOV AX,0xb30
  00f4:16e6  PUSH DS
  00f4:16e7  PUSH AX
  00f4:16e8  MOV AX,0x14d
  00f4:16eb  PUSH AX
  00f4:16ec  CALLF 0x01e4:0002
  00f4:16f1  LES BX,[BP + 0x8]
  00f4:16f4  LES BX,ES:[BX + 0xa8]
  00f4:16f9  PUSH ES
  00f4:16fa  PUSH BX
  00f4:16fb  MOV AX,0xc7d
  00f4:16fe  PUSH DS
  00f4:16ff  PUSH AX
  00f4:1700  MOV AX,0xe4
  00f4:1703  PUSH AX
  00f4:1704  CALLF 0x01e4:0002
  00f4:1709  LES BX,[BP + 0x8]
  00f4:170c  PUSH ES
  00f4:170d  PUSH BX
  00f4:170e  CALL 0x00f4:013c
  00f4:1711  RCR AL,0x1
  00f4:1713  JNC 0x00f4:178d
  00f4:1715  LES BX,[BP + 0x8]
  00f4:1718  LES BX,ES:[BX + 0xa8]
  00f4:171d  PUSH ES
  00f4:171e  PUSH BX
  00f4:171f  MOV AX,0xd61
  00f4:1722  PUSH DS
  00f4:1723  PUSH AX
  00f4:1724  MOV AX,0xc8
  00f4:1727  PUSH AX
  00f4:1728  CALLF 0x01e4:0002
  00f4:172d  LES BX,[BP + 0x8]
  00f4:1730  LES BX,ES:[BX + 0xa8]
  00f4:1735  PUSH ES
  00f4:1736  PUSH BX
  00f4:1737  MOV AX,0xe29
  00f4:173a  PUSH DS
  00f4:173b  PUSH AX
  00f4:173c  MOV AX,0x13e
  00f4:173f  PUSH AX
  00f4:1740  CALLF 0x01e4:0002
  00f4:1745  LES BX,[BP + 0x8]
  00f4:1748  LES BX,ES:[BX + 0xa8]
  00f4:174d  PUSH ES
  00f4:174e  PUSH BX
  00f4:174f  MOV AX,0xf67
  00f4:1752  PUSH DS
  00f4:1753  PUSH AX
  00f4:1754  MOV AX,0xac
  00f4:1757  PUSH AX
  00f4:1758  CALLF 0x01e4:0002
  00f4:175d  LES BX,[BP + 0x8]
  00f4:1760  LES BX,ES:[BX + 0xa8]
  00f4:1765  PUSH ES
  00f4:1766  PUSH BX
  00f4:1767  MOV AX,0x1013
  00f4:176a  PUSH DS
  00f4:176b  PUSH AX
  00f4:176c  MOV AX,0xc9
  00f4:176f  PUSH AX
  00f4:1770  CALLF 0x01e4:0002
  00f4:1775  LES BX,[BP + 0x8]
  00f4:1778  LES BX,ES:[BX + 0xa8]
  00f4:177d  PUSH ES
  00f4:177e  PUSH BX
  00f4:177f  MOV AX,0x10dc
  00f4:1782  PUSH DS
  00f4:1783  PUSH AX
  00f4:1784  MOV AX,0x7d
  00f4:1787  PUSH AX
  00f4:1788  CALLF 0x01e4:0002
  00f4:178d  POP BP
  00f4:178e  POP DS
  00f4:178f  RETF 0x4

HELDSP_18_MAR_85_1792:
  00f4:1792  PUSH DS
  00f4:1793  MOV DS,word ptr CS:[0x0]
  00f4:1798  PUSH BP
  00f4:1799  MOV BP,SP
  00f4:179b  LES BX,[BP + 0x8]
  00f4:179e  PUSH ES
  00f4:179f  PUSH BX
  00f4:17a0  MOV AX,0x1159
  00f4:17a3  PUSH DS
  00f4:17a4  PUSH AX
  00f4:17a5  MOV AX,0x33
  00f4:17a8  PUSH AX
  00f4:17a9  CALLF 0x00f4:04a8
  00f4:17ae  LES BX,[BP + 0x8]
  00f4:17b1  PUSH ES
  00f4:17b2  PUSH BX
  00f4:17b3  CALLF 0x00f4:1670
  00f4:17b8  LES BX,[BP + 0x8]
  00f4:17bb  PUSH ES
  00f4:17bc  PUSH BX
  00f4:17bd  MOV AX,0x0
  00f4:17c0  MOV DX,AX
  00f4:17c2  PUSH DX
  00f4:17c3  PUSH AX
  00f4:17c4  MOV AX,0x0
  00f4:17c7  PUSH AX
  00f4:17c8  CALLF 0x00f4:04a8
  00f4:17cd  MOV AX,0x2
  00f4:17d0  POP BP
  00f4:17d1  POP DS
  00f4:17d2  RETF 0x4

HELDSP_18_MAR_85_17d5:
  00f4:17d5  PUSH DS
  00f4:17d6  MOV DS,word ptr CS:[0x0]
  00f4:17db  PUSH BP
  00f4:17dc  MOV BP,SP
  00f4:17de  LES BX,[BP + 0x8]
  00f4:17e1  PUSH ES
  00f4:17e2  PUSH BX
  00f4:17e3  MOV AX,0x118c
  00f4:17e6  PUSH DS
  00f4:17e7  PUSH AX
  00f4:17e8  MOV AX,0x25
  00f4:17eb  PUSH AX
  00f4:17ec  CALLF 0x00f4:04a8
  00f4:17f1  LES BX,[BP + 0x8]
  00f4:17f4  LES BX,ES:[BX + 0xa8]
  00f4:17f9  PUSH ES
  00f4:17fa  PUSH BX
  00f4:17fb  MOV AX,0x11b1
  00f4:17fe  PUSH DS
  00f4:17ff  PUSH AX
  00f4:1800  MOV AX,0x40
  00f4:1803  PUSH AX
  00f4:1804  CALLF 0x01e4:0002
  00f4:1809  LES BX,[BP + 0x8]
  00f4:180c  LES BX,ES:[BX + 0xa8]
  00f4:1811  PUSH ES
  00f4:1812  PUSH BX
  00f4:1813  LES AX,[BP + 0x8]
  00f4:1816  PUSH ES
  00f4:1817  PUSH AX
  00f4:1818  MOV BX,AX
  00f4:181a  MOV AX,word ptr ES:[BX + 0x78]
  00f4:181e  DEC AX
  00f4:181f  PUSH AX
  00f4:1820  CALLF 0x01e4:0002
  00f4:1825  LES BX,[BP + 0x8]
  00f4:1828  PUSH ES
  00f4:1829  PUSH BX
  00f4:182a  CALLF 0x00f4:1670
  00f4:182f  LES BX,[BP + 0x8]
  00f4:1832  PUSH ES
  00f4:1833  PUSH BX
  00f4:1834  CALLF 0x00f4:0478
  00f4:1839  POP BP
  00f4:183a  POP DS
  00f4:183b  RETF 0x4

HELDSP_18_MAR_85_183e:
  00f4:183e  PUSH DS
  00f4:183f  MOV DS,word ptr CS:[0x0]
  00f4:1844  PUSH BP
  00f4:1845  MOV BP,SP
  00f4:1847  CALLF 0x01fa:0000
  00f4:184c  LES BX,[BP + 0xa]
  00f4:184f  LES BX,ES:[BX + 0xa4]
  00f4:1854  PUSH ES
  00f4:1855  PUSH BX
  00f4:1856  CALLF 0x01e4:002e
  00f4:185b  MOV AX,word ptr [BP + 0x8]
  00f4:185e  PUSH AX
  00f4:185f  MOV CX,0xff00
  00f4:1862  SUB CX,AX
  00f4:1864  PUSH CX
  00f4:1865  MOV AX,0x0
  00f4:1868  MOV DX,AX
  00f4:186a  PUSH DX
  00f4:186b  PUSH AX
  00f4:186c  LES BX,[BP + 0xa]
  00f4:186f  LES BX,ES:[BX + 0xa4]
  00f4:1874  PUSH ES
  00f4:1875  PUSH BX
  00f4:1876  MOV AX,0x2
  00f4:1879  PUSH AX
  00f4:187a  MOV AX,0x99
  00f4:187d  PUSH AX
  00f4:187e  CALLF 0x01fa:0132
  00f4:1883  MOV [0x16f],AL
  00f4:1886  POP BP
  00f4:1887  POP DS
  00f4:1888  RETF 0x6

HELDSP_18_MAR_85_188b:
  00f4:188b  PUSH DS
  00f4:188c  MOV DS,word ptr CS:[0x0]
  00f4:1891  PUSH BP
  00f4:1892  MOV BP,SP
  00f4:1894  LES BX,[BP + 0xa]
  00f4:1897  PUSH ES
  00f4:1898  PUSH BX
  00f4:1899  PUSH word ptr [BP + 0x8]
  00f4:189c  CALLF 0x00f4:183e
  00f4:18a1  LES BX,[BP + 0xa]
  00f4:18a4  PUSH ES
  00f4:18a5  PUSH BX
  00f4:18a6  CALLF 0x00f4:0018
  00f4:18ab  LES BX,[BP + 0xa]
  00f4:18ae  LES BX,ES:[BX + 0xa8]
  00f4:18b3  PUSH ES
  00f4:18b4  PUSH BX
  00f4:18b5  MOV AX,0x11f1
  00f4:18b8  PUSH DS
  00f4:18b9  PUSH AX
  00f4:18ba  MOV AX,0x45
  00f4:18bd  PUSH AX
  00f4:18be  CALLF 0x01e4:0002
  00f4:18c3  LES BX,[BP + 0xa]
  00f4:18c6  LES BX,ES:[BX + 0xa8]
  00f4:18cb  PUSH ES
  00f4:18cc  PUSH BX
  00f4:18cd  MOV AX,0xff00
  00f4:18d0  SUB AX,word ptr [BP + 0x8]
  00f4:18d3  PUSH AX
  00f4:18d4  CALLF 0x01e4:019f
  00f4:18d9  LES BX,[BP + 0xa]
  00f4:18dc  LES BX,ES:[BX + 0xa8]
  00f4:18e1  PUSH ES
  00f4:18e2  PUSH BX
  00f4:18e3  MOV AX,0x1236
  00f4:18e6  PUSH DS
  00f4:18e7  PUSH AX
  00f4:18e8  MOV AX,0x20
  00f4:18eb  PUSH AX
  00f4:18ec  CALLF 0x01e4:0002
  00f4:18f1  MOV AX,0xff00
  00f4:18f4  SUB AX,word ptr [BP + 0x8]
  00f4:18f7  DEC AX
  00f4:18f8  MOV [0xfa],AX
  00f4:18fb  CMP AX,0x18
  00f4:18fe  JBE 0x00f4:1903
  00f4:1900  JMP 0x00f4:1b18
  00f4:1903  SHL AX,0x1
  00f4:1905  MOV BX,AX
  00f4:1907  JMP word ptr CS:[BX + 0x190c]
  00f4:193e  LES BX,[BP + 0xa]
  00f4:1941  LES BX,ES:[BX + 0xa8]
  00f4:1946  PUSH ES
  00f4:1947  PUSH BX
  00f4:1948  MOV AX,0x1256
  00f4:194b  JMP 0x00f4:1ae9
  00f4:194e  LES BX,[BP + 0xa]
  00f4:1951  LES BX,ES:[BX + 0xa8]
  00f4:1956  PUSH ES
  00f4:1957  PUSH BX
  00f4:1958  MOV AX,0x1278
  00f4:195b  JMP 0x00f4:1a99
  00f4:195e  LES BX,[BP + 0xa]
  00f4:1961  LES BX,ES:[BX + 0xa8]
  00f4:1966  PUSH ES
  00f4:1967  PUSH BX
  00f4:1968  MOV AX,0x12a4
  00f4:196b  JMP 0x00f4:1a52
  00f4:196e  LES BX,[BP + 0xa]
  00f4:1971  LES BX,ES:[BX + 0xa8]
  00f4:1976  PUSH ES
  00f4:1977  PUSH BX
  00f4:1978  MOV AX,0x12d6
  00f4:197b  PUSH DS
  00f4:197c  PUSH AX
  00f4:197d  MOV AX,0x34
  00f4:1980  JMP 0x00f4:19f3
  00f4:1982  LES BX,[BP + 0xa]
  00f4:1985  LES BX,ES:[BX + 0xa8]
  00f4:198a  PUSH ES
  00f4:198b  PUSH BX
  00f4:198c  MOV AX,0x130a
  00f4:198f  JMP 0x00f4:19c6
  00f4:1991  LES BX,[BP + 0xa]
  00f4:1994  LES BX,ES:[BX + 0xa8]
  00f4:1999  PUSH ES
  00f4:199a  PUSH BX
  00f4:199b  MOV AX,0x1349
  00f4:199e  PUSH DS
  00f4:199f  PUSH AX
  00f4:19a0  MOV AX,0x39
  00f4:19a3  JMP 0x00f4:1a1b
  00f4:19a5  LES BX,[BP + 0xa]
  00f4:19a8  LES BX,ES:[BX + 0xa8]
  00f4:19ad  PUSH ES
  00f4:19ae  PUSH BX
  00f4:19af  MOV AX,0x1382
  00f4:19b2  PUSH DS
  00f4:19b3  PUSH AX
  00f4:19b4  MOV AX,0x3b
  00f4:19b7  JMP 0x00f4:1a2f
  00f4:19b9  LES BX,[BP + 0xa]
  00f4:19bc  LES BX,ES:[BX + 0xa8]
  00f4:19c1  PUSH ES
  00f4:19c2  PUSH BX
  00f4:19c3  MOV AX,0x13bd
  00f4:19c6  PUSH DS
  00f4:19c7  PUSH AX
  00f4:19c8  MOV AX,0x3f
  00f4:19cb  JMP 0x00f4:1a43
  00f4:19cd  LES BX,[BP + 0xa]
  00f4:19d0  LES BX,ES:[BX + 0xa8]
  00f4:19d5  PUSH ES
  00f4:19d6  PUSH BX
  00f4:19d7  MOV AX,0x13fc
  00f4:19da  PUSH DS
  00f4:19db  PUSH AX
  00f4:19dc  MOV AX,0x2e
  00f4:19df  JMP 0x00f4:1a57
  00f4:19e1  LES BX,[BP + 0xa]
  00f4:19e4  LES BX,ES:[BX + 0xa8]
  00f4:19e9  PUSH ES
  00f4:19ea  PUSH BX
  00f4:19eb  MOV AX,0x142a
  00f4:19ee  PUSH DS
  00f4:19ef  PUSH AX
  00f4:19f0  MOV AX,0x35
  00f4:19f3  JMP 0x00f4:1a57
  00f4:19f5  LES BX,[BP + 0xa]
  00f4:19f8  LES BX,ES:[BX + 0xa8]
  00f4:19fd  PUSH ES
  00f4:19fe  PUSH BX
  00f4:19ff  MOV AX,0x145f
  00f4:1a02  PUSH DS
  00f4:1a03  PUSH AX
  00f4:1a04  MOV AX,0x3d
  00f4:1a07  JMP 0x00f4:1a57
  00f4:1a09  LES BX,[BP + 0xa]
  00f4:1a0c  LES BX,ES:[BX + 0xa8]
  00f4:1a11  PUSH ES
  00f4:1a12  PUSH BX
  00f4:1a13  MOV AX,0x149c
  00f4:1a16  PUSH DS
  00f4:1a17  PUSH AX
  00f4:1a18  MOV AX,0x1f
  00f4:1a1b  JMP 0x00f4:1a8a
  00f4:1a1d  LES BX,[BP + 0xa]
  00f4:1a20  LES BX,ES:[BX + 0xa8]
  00f4:1a25  PUSH ES
  00f4:1a26  PUSH BX
  00f4:1a27  MOV AX,0x14bb
  00f4:1a2a  PUSH DS
  00f4:1a2b  PUSH AX
  00f4:1a2c  MOV AX,0x28
  00f4:1a2f  JMP 0x00f4:1a9e
  00f4:1a31  LES BX,[BP + 0xa]
  00f4:1a34  LES BX,ES:[BX + 0xa8]
  00f4:1a39  PUSH ES
  00f4:1a3a  PUSH BX
  00f4:1a3b  MOV AX,0x14e3
  00f4:1a3e  PUSH DS
  00f4:1a3f  PUSH AX
  00f4:1a40  MOV AX,0x36
  00f4:1a43  JMP 0x00f4:1ab2
  00f4:1a45  LES BX,[BP + 0xa]
  00f4:1a48  LES BX,ES:[BX + 0xa8]
  00f4:1a4d  PUSH ES
  00f4:1a4e  PUSH BX
  00f4:1a4f  MOV AX,0x1519
  00f4:1a52  PUSH DS
  00f4:1a53  PUSH AX
  00f4:1a54  MOV AX,0x32
  00f4:1a57  JMP 0x00f4:1a43
  00f4:1a59  LES BX,[BP + 0xa]
  00f4:1a5c  LES BX,ES:[BX + 0xa8]
  00f4:1a61  PUSH ES
  00f4:1a62  PUSH BX
  00f4:1a63  MOV AX,0x154b
  00f4:1a66  JMP 0x00f4:1a75
  00f4:1a68  LES BX,[BP + 0xa]
  00f4:1a6b  LES BX,ES:[BX + 0xa8]
  00f4:1a70  PUSH ES
  00f4:1a71  PUSH BX
  00f4:1a72  MOV AX,0x157e
  00f4:1a75  JMP 0x00f4:1afd
  00f4:1a78  LES BX,[BP + 0xa]
  00f4:1a7b  LES BX,ES:[BX + 0xa8]
  00f4:1a80  PUSH ES
  00f4:1a81  PUSH BX
  00f4:1a82  MOV AX,0x15b1
  00f4:1a85  PUSH DS
  00f4:1a86  PUSH AX
  00f4:1a87  MOV AX,0x27
  00f4:1a8a  JMP 0x00f4:1a43
  00f4:1a8c  LES BX,[BP + 0xa]
  00f4:1a8f  LES BX,ES:[BX + 0xa8]
  00f4:1a94  PUSH ES
  00f4:1a95  PUSH BX
  00f4:1a96  MOV AX,0x15d8
  00f4:1a99  PUSH DS
  00f4:1a9a  PUSH AX
  00f4:1a9b  MOV AX,0x2c
  00f4:1a9e  JMP 0x00f4:1a43
  00f4:1aa0  LES BX,[BP + 0xa]
  00f4:1aa3  LES BX,ES:[BX + 0xa8]
  00f4:1aa8  PUSH ES
  00f4:1aa9  PUSH BX
  00f4:1aaa  MOV AX,0x1604
  00f4:1aad  PUSH DS
  00f4:1aae  PUSH AX
  00f4:1aaf  MOV AX,0xd5
  00f4:1ab2  JMP 0x00f4:1b2a
  00f4:1ab4  LES BX,[BP + 0xa]
  00f4:1ab7  LES BX,ES:[BX + 0xa8]
  00f4:1abc  PUSH ES
  00f4:1abd  PUSH BX
  00f4:1abe  MOV AX,0x16d9
  00f4:1ac1  PUSH DS
  00f4:1ac2  PUSH AX
  00f4:1ac3  MOV AX,0x37
  00f4:1ac6  JMP 0x00f4:1b2a
  00f4:1ac8  LES BX,[BP + 0xa]
  00f4:1acb  LES BX,ES:[BX + 0xa8]
  00f4:1ad0  PUSH ES
  00f4:1ad1  PUSH BX
  00f4:1ad2  MOV AX,0x1710
  00f4:1ad5  PUSH DS
  00f4:1ad6  PUSH AX
  00f4:1ad7  MOV AX,0x43
  00f4:1ada  JMP 0x00f4:1b2a
  00f4:1adc  LES BX,[BP + 0xa]
  00f4:1adf  LES BX,ES:[BX + 0xa8]
  00f4:1ae4  PUSH ES
  00f4:1ae5  PUSH BX
  00f4:1ae6  MOV AX,0x1753
  00f4:1ae9  PUSH DS
  00f4:1aea  PUSH AX
  00f4:1aeb  MOV AX,0x22
  00f4:1aee  JMP 0x00f4:1b2a
  00f4:1af0  LES BX,[BP + 0xa]
  00f4:1af3  LES BX,ES:[BX + 0xa8]
  00f4:1af8  PUSH ES
  00f4:1af9  PUSH BX
  00f4:1afa  MOV AX,0x1775
  00f4:1afd  PUSH DS
  00f4:1afe  PUSH AX
  00f4:1aff  MOV AX,0x33
  00f4:1b02  JMP 0x00f4:1b2a
  00f4:1b04  LES BX,[BP + 0xa]
  00f4:1b07  LES BX,ES:[BX + 0xa8]
  00f4:1b0c  PUSH ES
  00f4:1b0d  PUSH BX
  00f4:1b0e  MOV AX,0x17a8
  00f4:1b11  PUSH DS
  00f4:1b12  PUSH AX
  00f4:1b13  MOV AX,0x26
  00f4:1b16  JMP 0x00f4:1b2a
  00f4:1b18  LES BX,[BP + 0xa]
  00f4:1b1b  LES BX,ES:[BX + 0xa8]
  00f4:1b20  PUSH ES
  00f4:1b21  PUSH BX
  00f4:1b22  MOV AX,0x17f9
  00f4:1b25  PUSH DS
  00f4:1b26  PUSH AX
  00f4:1b27  MOV AX,0x8
  00f4:1b2a  PUSH AX
  00f4:1b2b  CALLF 0x01e4:0002
  00f4:1b30  LES BX,[BP + 0xa]
  00f4:1b33  LES BX,ES:[BX + 0xa8]
  00f4:1b38  PUSH ES
  00f4:1b39  PUSH BX
  00f4:1b3a  CALLF 0x01e4:002e
  00f4:1b3f  POP BP
  00f4:1b40  POP DS
  00f4:1b41  RETF 0x6
