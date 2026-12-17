
DSHGLB_17_JAN_84_0002:
  00cd:0002  PUSH DS
  00cd:0003  MOV DS,word ptr CS:[0x0]
  00cd:0008  PUSH BP
  00cd:0009  MOV BP,SP
  00cd:000b  SUB SP,0x6
  00cd:000f  LES BX,[BP + 0x8]
  00cd:0012  CMP word ptr ES:[BX + 0x33],0x0
  00cd:0017  JZ 0x00cd:001c
  00cd:0019  JMP 0x00cd:0027
  00cd:001c  LES BX,[BP + 0x8]
  00cd:001f  MOV byte ptr ES:[BX + 0x32],0x0
  00cd:0024  JMP 0x00cd:002f
  00cd:0027  LES BX,[BP + 0x8]
  00cd:002a  MOV byte ptr ES:[BX + 0x32],0xff
  00cd:002f  LES BX,[BP + 0x8]
  00cd:0032  LES AX,ES:[BX + 0x2e]
  00cd:0036  MOV word ptr [BP + -0x4],AX
  00cd:0039  MOV word ptr [BP + -0x2],ES
  00cd:003c  MOV word ptr [BP + -0x6],0x2
  00cd:0041  LES BX,[BP + -0x4]
  00cd:0044  MOV AX,word ptr ES:[BX + 0x2]
  00cd:0048  OR AX,word ptr ES:[BX]
  00cd:004b  JNZ 0x00cd:0050
  00cd:004d  JMP 0x00cd:007a
  00cd:0050  LES BX,[BP + -0x4]
  00cd:0053  LES BX,ES:[BX]
  00cd:0056  PUSH ES
  00cd:0057  PUSH BX
  00cd:0058  CALLF 0x01fa:0090
  00cd:005d  CMP AX,0xffff
  00cd:0061  JLE 0x00cd:0066
  00cd:0063  JMP 0x00cd:006b
  00cd:0066  MOV word ptr [BP + -0x6],0xfefd
  00cd:006b  MOV AX,0x0
  00cd:006e  MOV DX,AX
  00cd:0070  LES BX,[BP + -0x4]
  00cd:0073  MOV word ptr ES:[BX],AX
  00cd:0076  MOV word ptr ES:[BX + 0x2],DX
  00cd:007a  MOV AL,0x0
  00cd:007c  LES DI,[BP + -0x4]
  00cd:007f  MOV CX,0xc
  00cd:0082  CLD
  00cd:0083  STOSB.REP ES:DI
  00cd:0085  MOV AX,word ptr [BP + -0x6]
  00cd:0088  MOV SP,BP
  00cd:008a  POP BP
  00cd:008b  POP DS
  00cd:008c  RETF 0x4

FUN_00cd_008f:
  00cd:008f  PUSH BP
  00cd:0090  MOV BP,SP
  00cd:0092  PUSH CX
  00cd:0093  CMP word ptr [0x37],0x0
  00cd:0098  JZ 0x00cd:009d
  00cd:009a  JMP 0x00cd:00a5
  00cd:009d  MOV byte ptr [0x36],0x0
  00cd:00a2  JMP 0x00cd:00aa
  00cd:00a5  MOV byte ptr [0x36],0xff
  00cd:00aa  MOV word ptr [BP + -0x2],0x2
  00cd:00af  MOV AX,word ptr [0x98]
  00cd:00b3  OR AX,word ptr [0x96]
  00cd:00b7  JNZ 0x00cd:00bc
  00cd:00b9  JMP 0x00cd:00e2
  00cd:00bc  LES BX,[0x96]
  00cd:00c0  PUSH ES
  00cd:00c1  PUSH BX
  00cd:00c2  CALLF 0x01fa:0090
  00cd:00c7  CMP AX,0xffff
  00cd:00cb  JLE 0x00cd:00d0
  00cd:00cd  JMP 0x00cd:00d5
  00cd:00d0  MOV word ptr [BP + -0x2],0xfefd
  00cd:00d5  MOV AX,0x0
  00cd:00d8  MOV DX,AX
  00cd:00da  MOV word ptr [0x96],AX
  00cd:00de  MOV word ptr [0x98],DX
  00cd:00e2  MOV AL,0x0
  00cd:00e4  MOV DI,0x96
  00cd:00e7  MOV CX,0xc
  00cd:00ea  PUSH DS
  00cd:00eb  POP ES
  00cd:00ec  CLD
  00cd:00ed  STOSB.REP ES:DI
  00cd:00ef  MOV AX,word ptr [BP + -0x2]
  00cd:00f2  MOV SP,BP
  00cd:00f4  POP BP
  00cd:00f5  RET

DSHGLB_17_JAN_84_00f6:
  00cd:00f6  PUSH DS
  00cd:00f7  MOV DS,word ptr CS:[0x0]
  00cd:00fc  PUSH BP
  00cd:00fd  MOV BP,SP
  00cd:00ff  SUB SP,0x1c
  00cd:0103  MOV AX,0x4
  00cd:0106  MOV word ptr [0x0],AX
  00cd:010a  MOV word ptr [0x2],DS
  00cd:010e  MOV AL,0x0
  00cd:0110  MOV DI,0x4
  00cd:0113  MOV CX,0x92
  00cd:0116  PUSH DS
  00cd:0117  POP ES
  00cd:0118  CLD
  00cd:0119  STOSB.REP ES:DI
  00cd:011b  MOV AL,0x0
  00cd:011d  MOV DI,0x96
  00cd:0120  MOV CX,0xc
  00cd:0123  PUSH DS
  00cd:0124  POP ES
  00cd:0125  CLD
  00cd:0126  STOSB.REP ES:DI
  00cd:0128  MOV AL,0x0
  00cd:012a  MOV DI,0x308
  00cd:012d  MOV CX,0x25
  00cd:0130  PUSH DS
  00cd:0131  POP ES
  00cd:0132  CLD
  00cd:0133  STOSB.REP ES:DI
  00cd:0135  MOV byte ptr [0x308],0x5
  00cd:013a  MOV word ptr [0x309],0x25
  00cd:0140  MOV word ptr [0x1c],0x1
  00cd:0146  MOV word ptr [0x7f],0x64
  00cd:014c  MOV AX,0xa2
  00cd:014f  MOV word ptr [0x81],AX
  00cd:0153  MOV word ptr [0x83],DS
  00cd:0157  MOV AX,0x232
  00cd:015a  MOV word ptr [0x85],AX
  00cd:015e  MOV word ptr [0x87],DS
  00cd:0162  MOV AX,0x308
  00cd:0165  MOV word ptr [0x89],AX
  00cd:0169  MOV word ptr [0x8b],DS
  00cd:016d  MOV AX,0x96
  00cd:0170  MOV word ptr [0x32],AX
  00cd:0174  MOV word ptr [0x34],DS
  00cd:0178  LES BX,[BP + 0xc]
  00cd:017b  LES AX,ES:[BX + 0x10]
  00cd:017f  MOV word ptr [0x8d],AX
  00cd:0183  MOV word ptr [0x8f],ES
  00cd:0187  LES BX,[BP + 0xc]
  00cd:018a  MOV AL,byte ptr ES:[BX + 0x14]
  00cd:018e  MOV byte ptr [0x91],AL
  00cd:0192  MOV AX,0x1
  00cd:0195  MOV word ptr [0x94],AX
  00cd:0199  MOV word ptr [0x92],AX
  00cd:019d  MOV AL,0x1
  00cd:019f  PUSH AX
  00cd:01a0  LEA AX,[BP + -0x4]
  00cd:01a3  PUSH SS
  00cd:01a4  PUSH AX
  00cd:01a5  CALLF 0x01f8:0063
  00cd:01aa  CMP AX,0xffff
  00cd:01ae  JLE 0x00cd:01b3
  00cd:01b0  JMP 0x00cd:01cc
  00cd:01b3  LES BX,[0x8d]
  00cd:01b7  PUSH ES
  00cd:01b8  PUSH BX
  00cd:01b9  MOV AX,0xfefc
  00cd:01bc  PUSH AX
  00cd:01bd  CALLF 0x00c5:0615
  00cd:01c2  MOV AX,0xfefc
  00cd:01c5  MOV SP,BP
  00cd:01c7  POP BP
  00cd:01c8  POP DS
  00cd:01c9  RETF 0x8
  00cd:01cc  MOV AL,0x3
  00cd:01ce  PUSH AX
  00cd:01cf  MOV AX,0x8
  00cd:01d2  PUSH DS
  00cd:01d3  PUSH AX
  00cd:01d4  CALLF 0x01f8:0063
  00cd:01d9  CMP AX,0xffff
  00cd:01dd  JLE 0x00cd:01e2
  00cd:01df  JMP 0x00cd:01fb
  00cd:01e2  LES BX,[0x8d]
  00cd:01e6  PUSH ES
  00cd:01e7  PUSH BX
  00cd:01e8  MOV AX,0xfefc
  00cd:01eb  PUSH AX
  00cd:01ec  CALLF 0x00c5:0615
  00cd:01f1  MOV AX,0xfefc
  00cd:01f4  MOV SP,BP
  00cd:01f6  POP BP
  00cd:01f7  POP DS
  00cd:01f8  RETF 0x8
  00cd:01fb  MOV AL,0x4
  00cd:01fd  PUSH AX
  00cd:01fe  MOV AX,0xc
  00cd:0201  PUSH DS
  00cd:0202  PUSH AX
  00cd:0203  CALLF 0x01f8:0063
  00cd:0208  CMP AX,0xffff
  00cd:020c  JLE 0x00cd:0211
  00cd:020e  JMP 0x00cd:022a
  00cd:0211  LES BX,[0x8d]
  00cd:0215  PUSH ES
  00cd:0216  PUSH BX
  00cd:0217  MOV AX,0xfefc
  00cd:021a  PUSH AX
  00cd:021b  CALLF 0x00c5:0615
  00cd:0220  MOV AX,0xfefc
  00cd:0223  MOV SP,BP
  00cd:0225  POP BP
  00cd:0226  POP DS
  00cd:0227  RETF 0x8
  00cd:022a  MOV AL,0x5
  00cd:022c  PUSH AX
  00cd:022d  MOV AX,0x10
  00cd:0230  PUSH DS
  00cd:0231  PUSH AX
  00cd:0232  CALLF 0x01f8:0063
  00cd:0237  CMP AX,0xffff
  00cd:023b  JLE 0x00cd:0240
  00cd:023d  JMP 0x00cd:0259
  00cd:0240  LES BX,[0x8d]
  00cd:0244  PUSH ES
  00cd:0245  PUSH BX
  00cd:0246  MOV AX,0xfefc
  00cd:0249  PUSH AX
  00cd:024a  CALLF 0x00c5:0615
  00cd:024f  MOV AX,0xfefc
  00cd:0252  MOV SP,BP
  00cd:0254  POP BP
  00cd:0255  POP DS
  00cd:0256  RETF 0x8
  00cd:0259  LES BX,[BP + 0xc]
  00cd:025c  MOV AX,word ptr ES:[BX + 0x4]
  00cd:0260  LES BX,[BP + 0xc]
  00cd:0263  CMP AX,word ptr ES:[BX]
  00cd:0266  MOV AL,0xff
  00cd:0268  JA 0x00cd:026b
  00cd:026a  INC AX
  00cd:026b  LES BX,[BP + 0xc]
  00cd:026e  MOV CX,word ptr ES:[BX + 0x6]
  00cd:0272  LES BX,[BP + 0xc]
  00cd:0275  CMP CX,word ptr ES:[BX + 0x2]
  00cd:0279  MOV CL,0xff
  00cd:027b  JA 0x00cd:027e
  00cd:027d  INC CX
  00cd:027e  OR AL,CL
  00cd:0280  RCR AL,0x1
  00cd:0282  JC 0x00cd:0287
  00cd:0284  JMP 0x00cd:0291
  00cd:0287  MOV AX,0xfef4
  00cd:028a  MOV SP,BP
  00cd:028c  POP BP
  00cd:028d  POP DS
  00cd:028e  RETF 0x8
  00cd:0291  MOV AL,byte ptr [BP + 0xa]
  00cd:0294  MOV CL,0x2d
  00cd:0296  MUL CL
  00cd:0298  LES BX,[BP + -0x4]
  00cd:029b  MOV SI,AX
  00cd:029d  LEA AX,[BX + SI]
  00cd:029f  MOV word ptr [BP + -0x10],AX
  00cd:02a2  MOV word ptr [BP + -0xe],ES
  00cd:02a5  LES BX,[BP + -0x10]
  00cd:02a8  LES AX,ES:[BX + 0x17]
  00cd:02ac  MOV word ptr [BP + -0x8],AX
  00cd:02af  MOV word ptr [BP + -0x6],ES
  00cd:02b2  MOV AL,byte ptr [BP + 0x8]
  00cd:02b5  MOV CL,0x25
  00cd:02b7  MUL CL
  00cd:02b9  LES BX,[BP + -0x8]
  00cd:02bc  MOV SI,AX
  00cd:02be  LEA AX,[BX + SI]
  00cd:02c0  MOV word ptr [BP + -0xc],AX
  00cd:02c3  MOV word ptr [BP + -0xa],ES
  00cd:02c6  LES BX,[BP + 0xc]
  00cd:02c9  MOV AX,word ptr ES:[BX]
  00cd:02cc  MOV word ptr [0x1e],AX
  00cd:02d0  LES BX,[BP + 0xc]
  00cd:02d3  MOV AX,word ptr ES:[BX + 0x2]
  00cd:02d7  MOV word ptr [0x20],AX
  00cd:02db  LES BX,[BP + 0xc]
  00cd:02de  MOV AX,word ptr ES:[BX + 0x4]
  00cd:02e2  MOV word ptr [0x22],AX
  00cd:02e6  LES BX,[BP + 0xc]
  00cd:02e9  MOV AX,word ptr ES:[BX + 0x6]
  00cd:02ed  MOV word ptr [0x24],AX
  00cd:02f1  LES BX,[BP + 0xc]
  00cd:02f4  MOV AX,word ptr ES:[BX + 0x8]
  00cd:02f8  MOV word ptr [0x26],AX
  00cd:02fc  LES BX,[BP + 0xc]
  00cd:02ff  MOV AX,word ptr ES:[BX + 0xa]
  00cd:0303  MOV word ptr [0x28],AX
  00cd:0307  MOV AX,word ptr [0x26]
  00cd:030b  LES BX,[BP + 0xc]
  00cd:030e  ADD AX,word ptr ES:[BX + 0x6]
  00cd:0312  MOV word ptr [0x2a],AX
  00cd:0316  MOV AX,word ptr [0x28]
  00cd:031a  LES BX,[BP + 0xc]
  00cd:031d  ADD AX,word ptr ES:[BX + 0x4]
  00cd:0321  MOV word ptr [0x2c],AX
  00cd:0325  LES BX,[BP + 0xc]
  00cd:0328  MOV AX,word ptr ES:[BX + 0xc]
  00cd:032c  MOV word ptr [0x41],AX
  00cd:0330  MOV AX,word ptr [0x20]
  00cd:0334  XOR DX,DX
  00cd:0336  DIV word ptr [0x41]
  00cd:033a  MOV word ptr [0x43],AX
  00cd:033e  MOV AX,word ptr [0x1e]
  00cd:0342  XOR DX,DX
  00cd:0344  DIV word ptr [0x41]
  00cd:0348  MOV word ptr [0x45],AX
  00cd:034c  MOV AX,word ptr [0x24]
  00cd:0350  XOR DX,DX
  00cd:0352  DIV word ptr [0x41]
  00cd:0356  MOV word ptr [0x47],AX
  00cd:035a  MOV AX,word ptr [0x22]
  00cd:035e  XOR DX,DX
  00cd:0360  DIV word ptr [0x41]
  00cd:0364  MOV word ptr [0x49],AX
  00cd:0368  MOV AX,word ptr [0x26]
  00cd:036c  XOR DX,DX
  00cd:036e  DIV word ptr [0x41]
  00cd:0372  MOV word ptr [0x4b],AX
  00cd:0376  MOV AX,word ptr [0x28]
  00cd:037a  XOR DX,DX
  00cd:037c  DIV word ptr [0x41]
  00cd:0380  MOV word ptr [0x4d],AX
  00cd:0384  MOV AX,word ptr [0x47]
  00cd:0388  DEC AX
  00cd:0389  MOV word ptr [0x4f],AX
  00cd:038d  MOV AX,word ptr [0x49]
  00cd:0391  DEC AX
  00cd:0392  MOV word ptr [0x51],AX
  00cd:0396  LES BX,[BP + -0xc]
  00cd:0399  MOV AX,word ptr ES:[BX]
  00cd:039c  MOV word ptr [0x2e],AX
  00cd:03a0  LES BX,[BP + -0xc]
  00cd:03a3  MOV AX,word ptr ES:[BX + 0x2]
  00cd:03a7  MOV word ptr [0x30],AX
  00cd:03ab  LES BX,[BP + 0xc]
  00cd:03ae  MOV AX,word ptr ES:[BX + 0xe]
  00cd:03b2  MOV word ptr [0x37],AX
  00cd:03b6  LES AX,[BP + -0x10]
  00cd:03b9  MOV word ptr [0x4],AX
  00cd:03bd  MOV word ptr [0x6],ES
  00cd:03c1  LES AX,[BP + -0xc]
  00cd:03c4  MOV word ptr [0x14],AX
  00cd:03c8  MOV word ptr [0x16],ES
  00cd:03cc  MOV AL,byte ptr [BP + 0xa]
  00cd:03cf  MOV byte ptr [0x18],AL
  00cd:03d3  MOV AL,byte ptr [BP + 0x8]
  00cd:03d6  MOV byte ptr [0x19],AL
  00cd:03da  LES BX,[BP + 0xc]
  00cd:03dd  LEA SI,[BX + 0x15]
  00cd:03e0  MOV DI,0x2fa
  00cd:03e3  MOV CX,0x3
  00cd:03e6  PUSH DS
  00cd:03e7  PUSH ES
  00cd:03e8  MOV ES,word ptr [BP + -0x1e]
  00cd:03eb  POP DS
  00cd:03ec  CLD
  00cd:03ed  MOVSW.REP ES:DI,SI
  00cd:03ef  POP DS
  00cd:03f0  LES BX,[BP + 0xc]
  00cd:03f3  LEA SI,[BX + 0x1b]
  00cd:03f6  MOV DI,0x300
  00cd:03f9  MOV CX,0x4
  00cd:03fc  PUSH DS
  00cd:03fd  PUSH ES
  00cd:03fe  MOV ES,word ptr [BP + -0x1e]
  00cd:0401  POP DS
  00cd:0402  CLD
  00cd:0403  MOVSW.REP ES:DI,SI
  00cd:0405  POP DS
  00cd:0406  CALL 0x00cd:008f
  00cd:0409  MOV word ptr [BP + -0x1a],AX
  00cd:040c  CALLF 0x00cd:046c
  00cd:0411  MOV word ptr [BP + -0x1c],AX
  00cd:0414  LES BX,[BP + -0xc]
  00cd:0417  PUSH ES
  00cd:0418  PUSH BX
  00cd:0419  CALLF 0x01f8:0024
  00cd:041e  CMP word ptr [BP + -0x1a],0xffff
  00cd:0423  JLE 0x00cd:0428
  00cd:0425  JMP 0x00cd:0440
  00cd:0428  LES BX,[0x8d]
  00cd:042c  PUSH ES
  00cd:042d  PUSH BX
  00cd:042e  PUSH word ptr [BP + -0x1a]
  00cd:0431  CALLF 0x00c5:0615
  00cd:0436  MOV AX,word ptr [BP + -0x1a]
  00cd:0439  MOV SP,BP
  00cd:043b  POP BP
  00cd:043c  POP DS
  00cd:043d  RETF 0x8
  00cd:0440  CMP word ptr [BP + -0x1c],0xffff
  00cd:0445  JLE 0x00cd:044a
  00cd:0447  JMP 0x00cd:0462
  00cd:044a  LES BX,[0x8d]
  00cd:044e  PUSH ES
  00cd:044f  PUSH BX
  00cd:0450  PUSH word ptr [BP + -0x1c]
  00cd:0453  CALLF 0x00c5:0615
  00cd:0458  MOV AX,word ptr [BP + -0x1c]
  00cd:045b  MOV SP,BP
  00cd:045d  POP BP
  00cd:045e  POP DS
  00cd:045f  RETF 0x8
  00cd:0462  MOV AX,0x2
  00cd:0465  MOV SP,BP
  00cd:0467  POP BP
  00cd:0468  POP DS
  00cd:0469  RETF 0x8

DSHGLB_17_JAN_84_046c:
  00cd:046c  PUSH DS
  00cd:046d  MOV DS,word ptr CS:[0x0]
  00cd:0472  PUSH BP
  00cd:0473  MOV BP,SP
  00cd:0475  SUB SP,0x12
  00cd:0479  MOV AL,0x0
  00cd:047b  PUSH AX
  00cd:047c  LEA AX,[BP + -0x10]
  00cd:047f  PUSH SS
  00cd:0480  PUSH AX
  00cd:0481  CALLF 0x01f8:0063
  00cd:0486  CMP AX,0xffff
  00cd:048a  JLE 0x00cd:048f
  00cd:048c  JMP 0x00cd:0497
  00cd:048f  MOV AX,0xfefc
  00cd:0492  MOV SP,BP
  00cd:0494  POP BP
  00cd:0495  POP DS
  00cd:0496  RETF
  00cd:0497  LES BX,[BP + -0x10]
  00cd:049a  LES AX,ES:[BX + 0x14]
  00cd:049e  MOV word ptr [BP + -0x4],AX
  00cd:04a1  MOV word ptr [BP + -0x2],ES
  00cd:04a4  LES BX,[BP + -0x4]
  00cd:04a7  MOV AX,word ptr ES:[BX + 0xf]
  00cd:04ab  LES BX,[BP + -0x4]
  00cd:04ae  ADD AX,word ptr ES:[BX + 0xa]
  00cd:04b2  MOV byte ptr [BP + -0x11],AL
  00cd:04b5  LES AX,[0x14]
  00cd:04b9  MOV word ptr [BP + -0xc],AX
  00cd:04bc  MOV word ptr [BP + -0xa],ES
  00cd:04bf  LES BX,[BP + -0xc]
  00cd:04c2  MOV AX,word ptr ES:[BX + 0x4]
  00cd:04c6  MOV word ptr [BP + -0x8],AX
  00cd:04c9  LES BX,[BP + -0xc]
  00cd:04cc  MOV AX,word ptr ES:[BX + 0x6]
  00cd:04d0  MOV word ptr [BP + -0x6],AX
  00cd:04d3  LES BX,[BP + -0xc]
  00cd:04d6  PUSH word ptr ES:[BX]
  00cd:04d9  LES BX,[BP + -0xc]
  00cd:04dc  PUSH word ptr ES:[BX + 0x2]
  00cd:04e0  MOV AL,0x1
  00cd:04e2  PUSH AX
  00cd:04e3  MOV AX,0x0
  00cd:04e6  PUSH AX
  00cd:04e7  LEA AX,[BP + -0x8]
  00cd:04ea  PUSH SS
  00cd:04eb  PUSH AX
  00cd:04ec  CALLF 0x01f8:0009
  00cd:04f1  PUSH word ptr [0x18]
  00cd:04f5  CALLF 0x01f8:005a
  00cd:04fa  MOV AL,byte ptr [BP + -0x11]
  00cd:04fd  MOV AH,0x0
  00cd:04ff  LES BX,[BP + -0xc]
  00cd:0502  MOV word ptr ES:[BX + 0xf],AX
  00cd:0506  MOV AX,0x2
  00cd:0509  MOV SP,BP
  00cd:050b  POP BP
  00cd:050c  POP DS
  00cd:050d  RETF

DSHGLB_17_JAN_84_050e:
  00cd:050e  PUSH DS
  00cd:050f  MOV DS,word ptr CS:[0x0]
  00cd:0514  PUSH BP
  00cd:0515  MOV BP,SP
  00cd:0517  SUB SP,0x8
  00cd:051b  MOV word ptr [0x1a],0x0
  00cd:0521  CALL 0x00cd:008f
  00cd:0524  MOV word ptr [BP + -0x8],AX
  00cd:0527  CMP AX,0xffff
  00cd:052b  JLE 0x00cd:0530
  00cd:052d  JMP 0x00cd:053a
  00cd:0530  MOV AX,word ptr [BP + -0x8]
  00cd:0533  MOV SP,BP
  00cd:0535  POP BP
  00cd:0536  POP DS
  00cd:0537  RETF 0x4
  00cd:053a  LES BX,[0x0]
  00cd:053e  PUSH ES
  00cd:053f  PUSH BX
  00cd:0540  MOV AX,0x0
  00cd:0543  PUSH AX
  00cd:0544  MOV AL,0x80
  00cd:0546  PUSH AX
  00cd:0547  CALLF 0x00c3:0277
  00cd:054c  MOV word ptr [BP + -0x8],AX
  00cd:054f  CMP AX,0xffff
  00cd:0553  JLE 0x00cd:0558
  00cd:0555  JMP 0x00cd:0562
  00cd:0558  MOV AX,word ptr [BP + -0x8]
  00cd:055b  MOV SP,BP
  00cd:055d  POP BP
  00cd:055e  POP DS
  00cd:055f  RETF 0x4
  00cd:0562  LES BX,[BP + 0x8]
  00cd:0565  LES AX,ES:[BX + 0x6]
  00cd:0569  MOV word ptr [0x3d],AX
  00cd:056d  MOV word ptr [0x3f],ES
  00cd:0571  LES BX,[BP + 0x8]
  00cd:0574  LES AX,ES:[BX + 0xa]
  00cd:0578  MOV word ptr [0x39],AX
  00cd:057c  MOV word ptr [0x3b],ES
  00cd:0580  MOV AX,0x0
  00cd:0583  MOV DX,AX
  00cd:0585  MOV word ptr [0x53],AX
  00cd:0589  MOV word ptr [0x55],DX
  00cd:058d  LES BX,[0x0]
  00cd:0591  PUSH ES
  00cd:0592  PUSH BX
  00cd:0593  MOV AX,0x0
  00cd:0596  PUSH AX
  00cd:0597  MOV AL,0x0
  00cd:0599  PUSH AX
  00cd:059a  CALLF 0x00c3:0252
  00cd:059f  MOV word ptr [BP + -0x8],AX
  00cd:05a2  CMP word ptr [BP + -0x8],0x2
  00cd:05a7  MOV AL,0xff
  00cd:05a9  JGE 0x00cd:05ac
  00cd:05ab  INC AX
  00cd:05ac  LES BX,[BP + 0x8]
  00cd:05af  CMP word ptr ES:[BX],0x0
  00cd:05b3  MOV CL,0xff
  00cd:05b5  JA 0x00cd:05b8
  00cd:05b7  INC CX
  00cd:05b8  AND AL,CL
  00cd:05ba  RCR AL,0x1
  00cd:05bc  JC 0x00cd:05c1
  00cd:05be  JMP 0x00cd:05e1
  00cd:05c1  LES BX,[0x0]
  00cd:05c5  PUSH ES
  00cd:05c6  PUSH BX
  00cd:05c7  LES BX,[BP + 0x8]
  00cd:05ca  PUSH word ptr ES:[BX]
  00cd:05cd  LES BX,[BP + 0x8]
  00cd:05d0  LES BX,ES:[BX + 0x2]
  00cd:05d4  PUSH ES
  00cd:05d5  PUSH BX
  00cd:05d6  MOV AL,0x0
  00cd:05d8  PUSH AX
  00cd:05d9  CALLF 0x00c3:0358
  00cd:05de  MOV word ptr [BP + -0x8],AX
  00cd:05e1  CMP word ptr [BP + -0x8],0x2
  00cd:05e6  JGE 0x00cd:05eb
  00cd:05e8  JMP 0x00cd:05f3
  00cd:05eb  CALLF 0x00cd:046c
  00cd:05f0  MOV word ptr [BP + -0x8],AX
  00cd:05f3  CMP word ptr [BP + -0x8],0xffff
  00cd:05f8  JLE 0x00cd:05fd
  00cd:05fa  JMP 0x00cd:0607
  00cd:05fd  MOV AX,word ptr [BP + -0x8]
  00cd:0600  MOV SP,BP
  00cd:0602  POP BP
  00cd:0603  POP DS
  00cd:0604  RETF 0x4
  00cd:0607  CMP word ptr [0x63],0x0
  00cd:060c  JNZ 0x00cd:0611
  00cd:060e  JMP 0x00cd:062c
  00cd:0611  LES BX,[0x0]
  00cd:0615  PUSH ES
  00cd:0616  PUSH BX
  00cd:0617  MOV AX,0x26
  00cd:061a  PUSH DS
  00cd:061b  PUSH AX
  00cd:061c  MOV AX,0x1
  00cd:061f  PUSH AX
  00cd:0620  CALLF 0x00bd:0d27
  00cd:0625  MOV SP,BP
  00cd:0627  POP BP
  00cd:0628  POP DS
  00cd:0629  RETF 0x4
  00cd:062c  MOV AX,0x2
  00cd:062f  MOV SP,BP
  00cd:0631  POP BP
  00cd:0632  POP DS
  00cd:0633  RETF 0x4

DSHGLB_17_JAN_84_0636:
  00cd:0636  PUSH DS
  00cd:0637  MOV DS,word ptr CS:[0x0]
  00cd:063c  PUSH BP
  00cd:063d  MOV BP,SP
  00cd:063f  PUSH CX
  00cd:0640  LES BX,[BP + 0x8]
  00cd:0643  LES AX,ES:[BX + 0x6]
  00cd:0647  MOV word ptr [0x3d],AX
  00cd:064b  MOV word ptr [0x3f],ES
  00cd:064f  LES BX,[BP + 0x8]
  00cd:0652  LES AX,ES:[BX + 0xa]
  00cd:0656  MOV word ptr [0x39],AX
  00cd:065a  MOV word ptr [0x3b],ES
  00cd:065e  LES BX,[BP + 0x8]
  00cd:0661  LES AX,ES:[BX + 0x2]
  00cd:0665  MOV word ptr [0x53],AX
  00cd:0669  MOV word ptr [0x55],ES
  00cd:066d  LES BX,[0x0]
  00cd:0671  PUSH ES
  00cd:0672  PUSH BX
  00cd:0673  LES BX,[BP + 0x8]
  00cd:0676  PUSH word ptr ES:[BX]
  00cd:0679  MOV AL,0x0
  00cd:067b  PUSH AX
  00cd:067c  CALLF 0x00c3:0252
  00cd:0681  MOV word ptr [BP + -0x2],AX
  00cd:0684  CMP AX,0xffff
  00cd:0688  JLE 0x00cd:068d
  00cd:068a  JMP 0x00cd:069b
  00cd:068d  LES BX,[0x8d]
  00cd:0691  PUSH ES
  00cd:0692  PUSH BX
  00cd:0693  PUSH word ptr [BP + -0x2]
  00cd:0696  CALLF 0x00c5:0615
  00cd:069b  MOV AX,word ptr [BP + -0x2]
  00cd:069e  MOV SP,BP
  00cd:06a0  POP BP
  00cd:06a1  POP DS
  00cd:06a2  RETF 0x4

DSHGLB_17_JAN_84_06a5:
  00cd:06a5  PUSH DS
  00cd:06a6  MOV DS,word ptr CS:[0x0]
  00cd:06ab  PUSH BP
  00cd:06ac  MOV BP,SP
  00cd:06ae  SUB SP,0x10
  00cd:06b2  LES AX,[0x4]
  00cd:06b6  MOV word ptr [BP + -0xc],AX
  00cd:06b9  MOV word ptr [BP + -0xa],ES
  00cd:06bc  LES AX,[0x14]
  00cd:06c0  MOV word ptr [BP + -0x8],AX
  00cd:06c3  MOV word ptr [BP + -0x6],ES
  00cd:06c6  MOV AX,0x0
  00cd:06c9  MOV DX,AX
  00cd:06cb  LES BX,[BP + 0x8]
  00cd:06ce  MOV word ptr ES:[BX],AX
  00cd:06d1  MOV word ptr ES:[BX + 0x2],DX
  00cd:06d5  LEA AX,[BP + -0x4]
  00cd:06d8  PUSH SS
  00cd:06d9  PUSH AX
  00cd:06da  MOV AX,0x0
  00cd:06dd  PUSH AX
  00cd:06de  MOV AX,0x29
  00cd:06e1  PUSH AX
  00cd:06e2  MOV AX,0x0
  00cd:06e5  PUSH AX
  00cd:06e6  CALLF 0x01fa:0087
  00cd:06eb  CMP AX,0xffff
  00cd:06ef  JLE 0x00cd:06f4
  00cd:06f1  JMP 0x00cd:06fe
  00cd:06f4  MOV AX,0xfef7
  00cd:06f7  MOV SP,BP
  00cd:06f9  POP BP
  00cd:06fa  POP DS
  00cd:06fb  RETF 0x4
  00cd:06fe  LES AX,[BP + -0x4]
  00cd:0701  PUSH ES
  00cd:0702  LES BX,[BP + 0x8]
  00cd:0705  MOV word ptr ES:[BX],AX
  00cd:0708  POP DX
  00cd:0709  MOV word ptr ES:[BX + 0x2],DX
  00cd:070d  MOV AX,word ptr [0x1e]
  00cd:0711  LES BX,[BP + -0x4]
  00cd:0714  MOV word ptr ES:[BX],AX
  00cd:0717  MOV AX,word ptr [0x20]
  00cd:071b  LES BX,[BP + -0x4]
  00cd:071e  MOV word ptr ES:[BX + 0x2],AX
  00cd:0722  MOV AX,word ptr [0x22]
  00cd:0726  LES BX,[BP + -0x4]
  00cd:0729  MOV word ptr ES:[BX + 0x4],AX
  00cd:072d  MOV AX,word ptr [0x24]
  00cd:0731  LES BX,[BP + -0x4]
  00cd:0734  MOV word ptr ES:[BX + 0x6],AX
  00cd:0738  LES BX,[BP + -0x8]
  00cd:073b  MOV AX,word ptr ES:[BX + 0xb]
  00cd:073f  LES BX,[BP + -0x8]
  00cd:0742  SUB AX,word ptr ES:[BX]
  00cd:0745  MUL word ptr [0x1c]
  00cd:0749  ADD AX,word ptr [0x26]
  00cd:074d  LES BX,[BP + -0x4]
  00cd:0750  MOV word ptr ES:[BX + 0x8],AX
  00cd:0754  LES BX,[BP + -0x8]
  00cd:0757  MOV AX,word ptr ES:[BX + 0xd]
  00cd:075b  LES BX,[BP + -0x8]
  00cd:075e  SUB AX,word ptr ES:[BX + 0x2]
  00cd:0762  MUL word ptr [0x1c]
  00cd:0766  ADD AX,word ptr [0x28]
  00cd:076a  LES BX,[BP + -0x4]
  00cd:076d  MOV word ptr ES:[BX + 0xa],AX
  00cd:0771  LES BX,[BP + -0xc]
  00cd:0774  MOV AX,word ptr ES:[BX + 0x21]
  00cd:0778  LES BX,[BP + -0x8]
  00cd:077b  SUB AX,word ptr ES:[BX]
  00cd:077e  MUL word ptr [0x1c]
  00cd:0782  ADD AX,word ptr [0x26]
  00cd:0786  LES BX,[BP + -0x4]
  00cd:0789  MOV word ptr ES:[BX + 0xc],AX
  00cd:078d  LES BX,[BP + -0xc]
  00cd:0790  MOV AX,word ptr ES:[BX + 0x23]
  00cd:0794  LES BX,[BP + -0xc]
  00cd:0797  SUB AX,word ptr ES:[BX + 0xb]
  00cd:079b  INC AX
  00cd:079c  LES BX,[BP + -0x8]
  00cd:079f  SUB AX,word ptr ES:[BX + 0x2]
  00cd:07a3  MUL word ptr [0x1c]
  00cd:07a7  ADD AX,word ptr [0x28]
  00cd:07ab  LES BX,[BP + -0x4]
  00cd:07ae  MOV word ptr ES:[BX + 0xe],AX
  00cd:07b2  MOV AX,word ptr [0x26]
  00cd:07b6  LES BX,[BP + -0x4]
  00cd:07b9  MOV word ptr ES:[BX + 0x10],AX
  00cd:07bd  MOV AX,word ptr [0x28]
  00cd:07c1  LES BX,[BP + -0x4]
  00cd:07c4  MOV word ptr ES:[BX + 0x12],AX
  00cd:07c8  LES BX,[BP + -0x4]
  00cd:07cb  MOV word ptr ES:[BX + 0x14],0x62
  00cd:07d1  LES BX,[BP + -0xc]
  00cd:07d4  MOV AX,word ptr ES:[BX + 0xb]
  00cd:07d8  LES BX,[BP + -0x4]
  00cd:07db  MOV word ptr ES:[BX + 0x16],AX
  00cd:07df  LES BX,[BP + -0xc]
  00cd:07e2  MOV AX,word ptr ES:[BX + 0x9]
  00cd:07e6  LES BX,[BP + -0x4]
  00cd:07e9  MOV word ptr ES:[BX + 0x18],AX
  00cd:07ed  LES BX,[BP + -0x8]
  00cd:07f0  MOV AX,word ptr ES:[BX + 0x6]
  00cd:07f4  LES BX,[BP + -0x4]
  00cd:07f7  MOV word ptr ES:[BX + 0x1a],AX
  00cd:07fb  LES BX,[BP + -0x8]
  00cd:07fe  MOV AX,word ptr ES:[BX + 0x4]
  00cd:0802  LES BX,[BP + -0x4]
  00cd:0805  MOV word ptr ES:[BX + 0x1c],AX
  00cd:0809  MOV AX,word ptr [0x2e]
  00cd:080d  LES BX,[BP + -0x4]
  00cd:0810  MOV word ptr ES:[BX + 0x1e],AX
  00cd:0814  MOV AX,word ptr [0x30]
  00cd:0818  LES BX,[BP + -0x4]
  00cd:081b  MOV word ptr ES:[BX + 0x20],AX
  00cd:081f  LES AX,[BP + -0x8]
  00cd:0822  PUSH ES
  00cd:0823  LES BX,[BP + -0x4]
  00cd:0826  MOV word ptr ES:[BX + 0x22],AX
  00cd:082a  POP DX
  00cd:082b  MOV word ptr ES:[BX + 0x24],DX
  00cd:082f  MOV AL,byte ptr [0x36]
  00cd:0833  LES BX,[BP + -0x4]
  00cd:0836  MOV byte ptr ES:[BX + 0x26],AL
  00cd:083a  MOV AX,word ptr [0x1c]
  00cd:083e  LES BX,[BP + -0x4]
  00cd:0841  MOV word ptr ES:[BX + 0x27],AX
  00cd:0845  MOV AX,0x2
  00cd:0848  MOV SP,BP
  00cd:084a  POP BP
  00cd:084b  POP DS
  00cd:084c  RETF 0x4

DSHGLB_17_JAN_84_0868:
  00cd:0868  PUSH DS
  00cd:0869  MOV DS,word ptr CS:[0x0]
  00cd:086e  PUSH BP
  00cd:086f  MOV BP,SP
  00cd:0871  LES BX,[0x0]
  00cd:0875  POP BP
  00cd:0876  POP DS
  00cd:0877  RETF

DSHGLB_17_JAN_84_0878:
  00cd:0878  PUSH DS
  00cd:0879  MOV DS,word ptr CS:[0x0]
  00cd:087e  PUSH BP
  00cd:087f  MOV BP,SP
  00cd:0881  LES BX,[0x14]
  00cd:0885  PUSH ES
  00cd:0886  PUSH BX
  00cd:0887  CALLF 0x01f8:001b
  00cd:088c  POP BP
  00cd:088d  POP DS
  00cd:088e  RETF

DSHGLB_17_JAN_84_088f:
  00cd:088f  PUSH DS
  00cd:0890  MOV DS,word ptr CS:[0x0]
  00cd:0895  PUSH BP
  00cd:0896  MOV BP,SP
  00cd:0898  LES BX,[0x14]
  00cd:089c  PUSH ES
  00cd:089d  PUSH BX
  00cd:089e  CALLF 0x01f8:0024
  00cd:08a3  POP BP
  00cd:08a4  POP DS
  00cd:08a5  RETF

DSHGLB_17_JAN_84_08a6:
  00cd:08a6  PUSH DS
  00cd:08a7  MOV DS,word ptr CS:[0x0]
  00cd:08ac  PUSH BP
  00cd:08ad  MOV BP,SP
  00cd:08af  PUSH CX
  00cd:08b0  PUSH CX
  00cd:08b1  LES BX,[BP + 0x8]
  00cd:08b4  MOV AX,word ptr ES:[BX]
  00cd:08b7  CMP AX,word ptr [0x20]
  00cd:08bb  MOV AL,0xff
  00cd:08bd  JNC 0x00cd:08c0
  00cd:08bf  INC AX
  00cd:08c0  LES BX,[BP + 0x8]
  00cd:08c3  MOV CX,word ptr ES:[BX + 0x2]
  00cd:08c7  CMP CX,word ptr [0x1e]
  00cd:08cb  MOV CL,0xff
  00cd:08cd  JNC 0x00cd:08d0
  00cd:08cf  INC CX
  00cd:08d0  OR AL,CL
  00cd:08d2  RCR AL,0x1
  00cd:08d4  JC 0x00cd:08d9
  00cd:08d6  JMP 0x00cd:08f2
  00cd:08d9  LES BX,[0x8d]
  00cd:08dd  PUSH ES
  00cd:08de  PUSH BX
  00cd:08df  MOV AX,0xfef4
  00cd:08e2  PUSH AX
  00cd:08e3  CALLF 0x00c5:0615
  00cd:08e8  MOV AX,0xfef4
  00cd:08eb  MOV SP,BP
  00cd:08ed  POP BP
  00cd:08ee  POP DS
  00cd:08ef  RETF 0x4
  00cd:08f2  LES BX,[BP + 0x8]
  00cd:08f5  MOV AX,word ptr ES:[BX]
  00cd:08f8  MOV word ptr [0x26],AX
  00cd:08fc  LES BX,[BP + 0x8]
  00cd:08ff  MOV AX,word ptr ES:[BX + 0x2]
  00cd:0903  MOV word ptr [0x28],AX
  00cd:0907  MOV AX,word ptr [0x26]
  00cd:090b  LES BX,[BP + 0x8]
  00cd:090e  ADD AX,word ptr ES:[BX + 0x6]
  00cd:0912  MOV word ptr [0x2a],AX
  00cd:0916  CMP AX,word ptr [0x20]
  00cd:091a  JA 0x00cd:091f
  00cd:091c  JMP 0x00cd:0927
  00cd:091f  MOV AX,word ptr [0x20]
  00cd:0923  MOV word ptr [0x2a],AX
  00cd:0927  MOV AX,word ptr [0x28]
  00cd:092b  LES BX,[BP + 0x8]
  00cd:092e  ADD AX,word ptr ES:[BX + 0x4]
  00cd:0932  MOV word ptr [0x2c],AX
  00cd:0936  CMP AX,word ptr [0x1e]
  00cd:093a  JA 0x00cd:093f
  00cd:093c  JMP 0x00cd:0947
  00cd:093f  MOV AX,word ptr [0x1e]
  00cd:0943  MOV word ptr [0x2c],AX
  00cd:0947  MOV AX,word ptr [0x2c]
  00cd:094b  SUB AX,word ptr [0x28]
  00cd:094f  MOV word ptr [0x22],AX
  00cd:0953  MOV AX,word ptr [0x2a]
  00cd:0957  SUB AX,word ptr [0x26]
  00cd:095b  MOV word ptr [0x24],AX
  00cd:095f  CALLF 0x00cd:0878
  00cd:0964  MOV word ptr [BP + -0x4],0x2
  00cd:0969  CALLF 0x00cd:046c
  00cd:096e  MOV word ptr [BP + -0x2],AX
  00cd:0971  CMP AX,0x2
  00cd:0975  JGE 0x00cd:097a
  00cd:0977  JMP 0x00cd:09bc
  00cd:097a  CMP word ptr [0x63],0x0
  00cd:097f  JNZ 0x00cd:0984
  00cd:0981  JMP 0x00cd:099b
  00cd:0984  LES BX,[0x0]
  00cd:0988  PUSH ES
  00cd:0989  PUSH BX
  00cd:098a  MOV AX,0x26
  00cd:098d  PUSH DS
  00cd:098e  PUSH AX
  00cd:098f  MOV AX,0x1
  00cd:0992  PUSH AX
  00cd:0993  CALLF 0x00bd:0d27
  00cd:0998  MOV word ptr [BP + -0x2],AX
  00cd:099b  CMP word ptr [0x79],0x0
  00cd:09a0  JNZ 0x00cd:09a5
  00cd:09a2  JMP 0x00cd:09bc
  00cd:09a5  LES BX,[0x0]
  00cd:09a9  PUSH ES
  00cd:09aa  PUSH BX
  00cd:09ab  MOV AX,0x26
  00cd:09ae  PUSH DS
  00cd:09af  PUSH AX
  00cd:09b0  MOV AX,0x1
  00cd:09b3  PUSH AX
  00cd:09b4  CALLF 0x00bd:0768
  00cd:09b9  MOV word ptr [BP + -0x4],AX
  00cd:09bc  CALLF 0x00cd:088f
  00cd:09c1  CMP word ptr [BP + -0x2],0x2
  00cd:09c6  JGE 0x00cd:09cb
  00cd:09c8  JMP 0x00cd:09d1
  00cd:09cb  MOV AX,word ptr [BP + -0x4]
  00cd:09ce  MOV word ptr [BP + -0x2],AX
  00cd:09d1  CMP word ptr [BP + -0x2],0xffff
  00cd:09d6  JLE 0x00cd:09db
  00cd:09d8  JMP 0x00cd:09e9
  00cd:09db  LES BX,[0x8d]
  00cd:09df  PUSH ES
  00cd:09e0  PUSH BX
  00cd:09e1  PUSH word ptr [BP + -0x2]
  00cd:09e4  CALLF 0x00c5:0615
  00cd:09e9  MOV AX,word ptr [BP + -0x2]
  00cd:09ec  MOV SP,BP
  00cd:09ee  POP BP
  00cd:09ef  POP DS
  00cd:09f0  RETF 0x4

DSHGLB_17_JAN_84_09f3:
  00cd:09f3  PUSH DS
  00cd:09f4  MOV DS,word ptr CS:[0x0]
  00cd:09f9  PUSH BP
  00cd:09fa  MOV BP,SP
  00cd:09fc  LES BX,[BP + 0x8]
  00cd:09ff  MOV AX,word ptr ES:[BX]
  00cd:0a02  MOV word ptr [0x1a],AX
  00cd:0a06  MOV AX,0x2
  00cd:0a09  POP BP
  00cd:0a0a  POP DS
  00cd:0a0b  RETF 0x4

DSHGLB_17_JAN_84_0a0e:
  00cd:0a0e  PUSH DS
  00cd:0a0f  MOV DS,word ptr CS:[0x0]
  00cd:0a14  PUSH BP
  00cd:0a15  MOV BP,SP
  00cd:0a17  SUB SP,0x3c
  00cd:0a1b  LES BX,[BP + 0x8]
  00cd:0a1e  MOV AX,word ptr ES:[BX]
  00cd:0a21  MOV word ptr [BP + -0x6],AX
  00cd:0a24  CMP word ptr [BP + -0x6],0x0
  00cd:0a28  MOV AL,0xff
  00cd:0a2a  JZ 0x00cd:0a2d
  00cd:0a2c  INC AX
  00cd:0a2d  MOV CX,word ptr [BP + -0x6]
  00cd:0a30  CMP CX,word ptr [0x1c]
  00cd:0a34  MOV CL,0xff
  00cd:0a36  JZ 0x00cd:0a39
  00cd:0a38  INC CX
  00cd:0a39  OR AL,CL
  00cd:0a3b  RCR AL,0x1
  00cd:0a3d  JC 0x00cd:0a42
  00cd:0a3f  JMP 0x00cd:0a4c
  00cd:0a42  MOV AX,0x2
  00cd:0a45  MOV SP,BP
  00cd:0a47  POP BP
  00cd:0a48  POP DS
  00cd:0a49  RETF 0x4
  00cd:0a4c  CMP word ptr [BP + -0x6],0x100
  00cd:0a51  MOV AL,0xff
  00cd:0a53  JNC 0x00cd:0a56
  00cd:0a55  INC AX
  00cd:0a56  CMP word ptr [BP + -0x6],0xc0
  00cd:0a5b  MOV CL,0xff
  00cd:0a5d  JNC 0x00cd:0a60
  00cd:0a5f  INC CX
  00cd:0a60  OR AL,CL
  00cd:0a62  RCR AL,0x1
  00cd:0a64  JC 0x00cd:0a69
  00cd:0a66  JMP 0x00cd:0a82
  00cd:0a69  LES BX,[0x8d]
  00cd:0a6d  PUSH ES
  00cd:0a6e  PUSH BX
  00cd:0a6f  MOV AX,0xfee9
  00cd:0a72  PUSH AX
  00cd:0a73  CALLF 0x00c5:0615
  00cd:0a78  MOV AX,0x2
  00cd:0a7b  MOV SP,BP
  00cd:0a7d  POP BP
  00cd:0a7e  POP DS
  00cd:0a7f  RETF 0x4
  00cd:0a82  LES AX,[0x14]
  00cd:0a86  MOV word ptr [BP + -0xa],AX
  00cd:0a89  MOV word ptr [BP + -0x8],ES
  00cd:0a8c  LES AX,[0x4]
  00cd:0a90  MOV word ptr [BP + -0xe],AX
  00cd:0a93  MOV word ptr [BP + -0xc],ES
  00cd:0a96  LES BX,[BP + -0xa]
  00cd:0a99  MOV AX,word ptr ES:[BX + 0xb]
  00cd:0a9d  LES BX,[BP + -0xe]
  00cd:0aa0  CMP AX,word ptr ES:[BX + 0x21]
  00cd:0aa4  SBB AL,AL
  00cd:0aa6  LES BX,[BP + -0xe]
  00cd:0aa9  MOV CX,word ptr ES:[BX + 0x21]
  00cd:0aad  LES BX,[BP + -0xe]
  00cd:0ab0  ADD CX,word ptr ES:[BX + 0x9]
  00cd:0ab4  LES BX,[BP + -0xa]
  00cd:0ab7  CMP CX,word ptr ES:[BX + 0xb]
  00cd:0abb  MOV CL,0xff
  00cd:0abd  JBE 0x00cd:0ac0
  00cd:0abf  INC CX
  00cd:0ac0  OR AL,CL
  00cd:0ac2  LES BX,[BP + -0xa]
  00cd:0ac5  MOV CX,word ptr ES:[BX + 0xd]
  00cd:0ac9  LES BX,[BP + -0xe]
  00cd:0acc  CMP CX,word ptr ES:[BX + 0x23]
  00cd:0ad0  MOV CL,0xff
  00cd:0ad2  JA 0x00cd:0ad5
  00cd:0ad4  INC CX
  00cd:0ad5  OR AL,CL
  00cd:0ad7  LES BX,[BP + -0xe]
  00cd:0ada  MOV CX,word ptr ES:[BX + 0x23]
  00cd:0ade  LES BX,[BP + -0xe]
  00cd:0ae1  SUB CX,word ptr ES:[BX + 0xb]
  00cd:0ae5  LES BX,[BP + -0xa]
  00cd:0ae8  CMP CX,word ptr ES:[BX + 0xd]
  00cd:0aec  MOV CL,0xff
  00cd:0aee  JNC 0x00cd:0af1
  00cd:0af0  INC CX
  00cd:0af1  OR AL,CL
  00cd:0af3  RCR AL,0x1
  00cd:0af5  JC 0x00cd:0afa
  00cd:0af7  JMP 0x00cd:0b1f
  00cd:0afa  LES BX,[BP + -0xe]
  00cd:0afd  MOV AX,word ptr ES:[BX + 0x9]
  00cd:0b01  MOV CX,0x2
  00cd:0b04  XOR DX,DX
  00cd:0b06  DIV CX
  00cd:0b08  MOV word ptr [BP + -0x16],AX
  00cd:0b0b  LES BX,[BP + -0xe]
  00cd:0b0e  MOV AX,word ptr ES:[BX + 0xb]
  00cd:0b12  MOV CX,0x2
  00cd:0b15  XOR DX,DX
  00cd:0b17  DIV CX
  00cd:0b19  MOV word ptr [BP + -0x18],AX
  00cd:0b1c  JMP 0x00cd:0b4b
  00cd:0b1f  LES BX,[BP + -0xa]
  00cd:0b22  MOV AX,word ptr ES:[BX + 0xb]
  00cd:0b26  LES BX,[BP + -0xe]
  00cd:0b29  SUB AX,word ptr ES:[BX + 0x21]
  00cd:0b2d  MOV word ptr [BP + -0x16],AX
  00cd:0b30  LES BX,[BP + -0xe]
  00cd:0b33  MOV AX,word ptr ES:[BX + 0x23]
  00cd:0b37  LES BX,[BP + -0xe]
  00cd:0b3a  SUB AX,word ptr ES:[BX + 0xb]
  00cd:0b3e  INC AX
  00cd:0b3f  LES BX,[BP + -0xa]
  00cd:0b42  MOV CX,word ptr ES:[BX + 0xd]
  00cd:0b46  SUB CX,AX
  00cd:0b48  MOV word ptr [BP + -0x18],CX
  00cd:0b4b  LES BX,[BP + -0xe]
  00cd:0b4e  MOV AX,word ptr ES:[BX + 0x21]
  00cd:0b52  LES BX,[BP + -0xa]
  00cd:0b55  SUB AX,word ptr ES:[BX]
  00cd:0b58  ADD AX,word ptr [BP + -0x16]
  00cd:0b5b  MUL word ptr [0x1c]
  00cd:0b5f  ADD AX,word ptr [0x26]
  00cd:0b63  MOV word ptr [BP + -0x12],AX
  00cd:0b66  LES BX,[BP + -0xe]
  00cd:0b69  MOV AX,word ptr ES:[BX + 0x23]
  00cd:0b6d  LES BX,[BP + -0xe]
  00cd:0b70  SUB AX,word ptr ES:[BX + 0xb]
  00cd:0b74  INC AX
  00cd:0b75  LES BX,[BP + -0xa]
  00cd:0b78  SUB AX,word ptr ES:[BX + 0x2]
  00cd:0b7c  ADD AX,word ptr [BP + -0x18]
  00cd:0b7f  MUL word ptr [0x1c]
  00cd:0b83  ADD AX,word ptr [0x28]
  00cd:0b87  MOV word ptr [BP + -0x14],AX
  00cd:0b8a  MOV AX,word ptr [BP + -0x12]
  00cd:0b8d  CMP AX,word ptr [0x20]
  00cd:0b91  JNC 0x00cd:0b96
  00cd:0b93  JMP 0x00cd:0b9e
  00cd:0b96  MOV AX,word ptr [0x20]
  00cd:0b9a  DEC AX
  00cd:0b9b  MOV word ptr [BP + -0x12],AX
  00cd:0b9e  MOV AX,word ptr [BP + -0x14]
  00cd:0ba1  CMP AX,word ptr [0x1e]
  00cd:0ba5  JNC 0x00cd:0baa
  00cd:0ba7  JMP 0x00cd:0bb2
  00cd:0baa  MOV AX,word ptr [0x1e]
  00cd:0bae  DEC AX
  00cd:0baf  MOV word ptr [BP + -0x14],AX
  00cd:0bb2  LES BX,[BP + 0x8]
  00cd:0bb5  LES AX,ES:[BX + 0x2]
  00cd:0bb9  MOV word ptr [BP + -0x4],AX
  00cd:0bbc  MOV word ptr [BP + -0x2],ES
  00cd:0bbf  MOV DI,ES
  00cd:0bc1  OR DI,AX
  00cd:0bc3  JNZ 0x00cd:0bc8
  00cd:0bc5  JMP 0x00cd:0bde
  00cd:0bc8  LES BX,[BP + -0x4]
  00cd:0bcb  MOV AX,word ptr ES:[BX]
  00cd:0bce  MOV word ptr [BP + -0x1e],AX
  00cd:0bd1  LES BX,[BP + -0x4]
  00cd:0bd4  MOV AX,word ptr ES:[BX + 0x2]
  00cd:0bd8  MOV word ptr [BP + -0x1c],AX
  00cd:0bdb  JMP 0x00cd:0c26
  00cd:0bde  MOV AX,word ptr [BP + -0x6]
  00cd:0be1  MUL word ptr [BP + -0x16]
  00cd:0be4  CMP AX,word ptr [BP + -0x12]
  00cd:0be7  JA 0x00cd:0bec
  00cd:0be9  JMP 0x00cd:0bf4
  00cd:0bec  MOV word ptr [BP + -0x1e],0x0
  00cd:0bf1  JMP 0x00cd:0c02
  00cd:0bf4  MOV AX,word ptr [BP + -0x6]
  00cd:0bf7  MUL word ptr [BP + -0x16]
  00cd:0bfa  MOV CX,word ptr [BP + -0x12]
  00cd:0bfd  SUB CX,AX
  00cd:0bff  MOV word ptr [BP + -0x1e],CX
  00cd:0c02  MOV AX,word ptr [BP + -0x6]
  00cd:0c05  MUL word ptr [BP + -0x18]
  00cd:0c08  CMP AX,word ptr [BP + -0x14]
  00cd:0c0b  JA 0x00cd:0c10
  00cd:0c0d  JMP 0x00cd:0c18
  00cd:0c10  MOV word ptr [BP + -0x1c],0x0
  00cd:0c15  JMP 0x00cd:0c26
  00cd:0c18  MOV AX,word ptr [BP + -0x6]
  00cd:0c1b  MUL word ptr [BP + -0x18]
  00cd:0c1e  MOV CX,word ptr [BP + -0x14]
  00cd:0c21  SUB CX,AX
  00cd:0c23  MOV word ptr [BP + -0x1c],CX
  00cd:0c26  MOV AX,word ptr [BP + -0x6]
  00cd:0c29  MUL word ptr [0x41]
  00cd:0c2d  MOV word ptr [BP + -0x1a],AX
  00cd:0c30  MOV AX,word ptr [BP + -0x1e]
  00cd:0c33  XOR DX,DX
  00cd:0c35  DIV word ptr [BP + -0x1a]
  00cd:0c38  MUL word ptr [BP + -0x1a]
  00cd:0c3b  MOV word ptr [0x26],AX
  00cd:0c3f  MOV AX,word ptr [BP + -0x1c]
  00cd:0c42  XOR DX,DX
  00cd:0c44  DIV word ptr [BP + -0x1a]
  00cd:0c47  MUL word ptr [BP + -0x1a]
  00cd:0c4a  MOV word ptr [0x28],AX
  00cd:0c4e  MOV AX,word ptr [BP + -0x6]
  00cd:0c51  MOV CX,0xc0
  00cd:0c54  MUL CX
  00cd:0c56  MOV word ptr [0x22],AX
  00cd:0c5a  MOV AX,word ptr [BP + -0x6]
  00cd:0c5d  MOV CX,0x100
  00cd:0c60  MUL CX
  00cd:0c62  MOV word ptr [0x24],AX
  00cd:0c66  MOV AX,word ptr [0x26]
  00cd:0c6a  ADD AX,word ptr [0x24]
  00cd:0c6e  MOV word ptr [0x2a],AX
  00cd:0c72  MOV AX,word ptr [0x28]
  00cd:0c76  ADD AX,word ptr [0x22]
  00cd:0c7a  MOV word ptr [0x2c],AX
  00cd:0c7e  MOV AX,word ptr [BP + -0x6]
  00cd:0c81  MOV word ptr [0x94],AX
  00cd:0c85  MOV word ptr [0x1c],AX
  00cd:0c89  CALLF 0x00cd:0878
  00cd:0c8e  CALLF 0x00cd:046c
  00cd:0c93  MOV word ptr [BP + -0x10],AX
  00cd:0c96  CMP AX,0xffff
  00cd:0c9a  JLE 0x00cd:0c9f
  00cd:0c9c  JMP 0x00cd:0cbc
  00cd:0c9f  CALLF 0x00cd:088f
  00cd:0ca4  LES BX,[0x8d]
  00cd:0ca8  PUSH ES
  00cd:0ca9  PUSH BX
  00cd:0caa  PUSH word ptr [BP + -0x10]
  00cd:0cad  CALLF 0x00c5:0615
  00cd:0cb2  MOV AX,word ptr [BP + -0x10]
  00cd:0cb5  MOV SP,BP
  00cd:0cb7  POP BP
  00cd:0cb8  POP DS
  00cd:0cb9  RETF 0x4
  00cd:0cbc  CALLF 0x00cd:088f
  00cd:0cc1  MOV byte ptr [BP + -0x1f],0x1
  00cd:0cc5  MOV AL,byte ptr [0x18]
  00cd:0cc9  MOV byte ptr [BP + -0x21],AL
  00cd:0ccc  MOV AL,byte ptr [0x19]
  00cd:0cd0  MOV byte ptr [BP + -0x20],AL
  00cd:0cd3  MOV AX,word ptr [BP + -0x1e]
  00cd:0cd6  SUB AX,word ptr [0x26]
  00cd:0cda  XOR DX,DX
  00cd:0cdc  DIV word ptr [BP + -0x6]
  00cd:0cdf  MOV word ptr [BP + -0x1e],AX
  00cd:0ce2  MOV AX,word ptr [BP + -0x1c]
  00cd:0ce5  SUB AX,word ptr [0x28]
  00cd:0ce9  XOR DX,DX
  00cd:0ceb  DIV word ptr [BP + -0x6]
  00cd:0cee  MOV word ptr [BP + -0x1c],AX
  00cd:0cf1  LEA AX,[BP + -0x3b]
  00cd:0cf4  PUSH SS
  00cd:0cf5  PUSH AX
  00cd:0cf6  CALLF 0x01f8:002d
  00cd:0cfb  MOV word ptr [BP + -0x10],AX
  00cd:0cfe  CMP AX,0xffff
  00cd:0d02  JLE 0x00cd:0d07
  00cd:0d04  JMP 0x00cd:0d11
  00cd:0d07  MOV AX,word ptr [BP + -0x10]
  00cd:0d0a  MOV SP,BP
  00cd:0d0c  POP BP
  00cd:0d0d  POP DS
  00cd:0d0e  RETF 0x4
  00cd:0d11  MOV AX,word ptr [BP + -0x12]
  00cd:0d14  SUB AX,word ptr [0x26]
  00cd:0d18  XOR DX,DX
  00cd:0d1a  DIV word ptr [0x1c]
  00cd:0d1e  LES BX,[BP + -0xa]
  00cd:0d21  ADD AX,word ptr ES:[BX]
  00cd:0d24  MOV word ptr [BP + -0x12],AX
  00cd:0d27  MOV AX,word ptr [BP + -0x14]
  00cd:0d2a  SUB AX,word ptr [0x28]
  00cd:0d2e  XOR DX,DX
  00cd:0d30  DIV word ptr [0x1c]
  00cd:0d34  LES BX,[BP + -0xa]
  00cd:0d37  ADD AX,word ptr ES:[BX + 0x2]
  00cd:0d3b  MOV word ptr [BP + -0x14],AX
  00cd:0d3e  LES BX,[BP + -0xa]
  00cd:0d41  PUSH ES
  00cd:0d42  PUSH BX
  00cd:0d43  PUSH word ptr [BP + -0x12]
  00cd:0d46  PUSH word ptr [BP + -0x14]
  00cd:0d49  CALLF 0x01f8:0051
  00cd:0d4e  CALLF 0x00cd:0878
  00cd:0d53  MOV word ptr [BP + -0x10],0x2
  00cd:0d58  CMP word ptr [0x63],0x0
  00cd:0d5d  JNZ 0x00cd:0d62
  00cd:0d5f  JMP 0x00cd:0d79
  00cd:0d62  LES BX,[0x0]
  00cd:0d66  PUSH ES
  00cd:0d67  PUSH BX
  00cd:0d68  MOV AX,0x26
  00cd:0d6b  PUSH DS
  00cd:0d6c  PUSH AX
  00cd:0d6d  MOV AX,0x1
  00cd:0d70  PUSH AX
  00cd:0d71  CALLF 0x00bd:0d27
  00cd:0d76  MOV word ptr [BP + -0x10],AX
  00cd:0d79  MOV AX,0x4
  00cd:0d7c  PUSH DS
  00cd:0d7d  PUSH AX
  00cd:0d7e  CALLF 0x00cf:0766
  00cd:0d83  CMP word ptr [BP + -0x10],0x2
  00cd:0d88  MOV AL,0xff
  00cd:0d8a  JGE 0x00cd:0d8d
  00cd:0d8c  INC AX
  00cd:0d8d  CMP word ptr [0x79],0x0
  00cd:0d92  MOV CL,0xff
  00cd:0d94  JA 0x00cd:0d97
  00cd:0d96  INC CX
  00cd:0d97  AND AL,CL
  00cd:0d99  RCR AL,0x1
  00cd:0d9b  JC 0x00cd:0da0
  00cd:0d9d  JMP 0x00cd:0db7
  00cd:0da0  LES BX,[0x0]
  00cd:0da4  PUSH ES
  00cd:0da5  PUSH BX
  00cd:0da6  MOV AX,0x26
  00cd:0da9  PUSH DS
  00cd:0daa  PUSH AX
  00cd:0dab  MOV AX,0x1
  00cd:0dae  PUSH AX
  00cd:0daf  CALLF 0x00bd:0768
  00cd:0db4  MOV word ptr [BP + -0x10],AX
  00cd:0db7  CALLF 0x00cd:088f
  00cd:0dbc  CMP word ptr [BP + -0x10],0xffff
  00cd:0dc1  JLE 0x00cd:0dc6
  00cd:0dc3  JMP 0x00cd:0dde
  00cd:0dc6  LES BX,[0x8d]
  00cd:0dca  PUSH ES
  00cd:0dcb  PUSH BX
  00cd:0dcc  PUSH word ptr [BP + -0x10]
  00cd:0dcf  CALLF 0x00c5:0615
  00cd:0dd4  MOV AX,word ptr [BP + -0x10]
  00cd:0dd7  MOV SP,BP
  00cd:0dd9  POP BP
  00cd:0dda  POP DS
  00cd:0ddb  RETF 0x4
  00cd:0dde  MOV AX,0x2
  00cd:0de1  MOV SP,BP
  00cd:0de3  POP BP
  00cd:0de4  POP DS
  00cd:0de5  RETF 0x4
