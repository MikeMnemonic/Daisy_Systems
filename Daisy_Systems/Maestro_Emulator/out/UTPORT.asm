
UTPORT_0002:
  01ea:0002  PUSH DS
  01ea:0003  MOV DS,word ptr CS:[0x0]
  01ea:0008  PUSH BP
  01ea:0009  MOV BP,SP
  01ea:000b  SUB SP,0xa
  01ea:000e  LES BX,[BP + 0x8]
  01ea:0011  MOV AX,word ptr ES:[BX]
  01ea:0014  MOV word ptr [BP + -0x4],AX
  01ea:0017  OR AX,AX
  01ea:0019  JNZ 0x01ea:001e
  01ea:001b  JMP 0x01ea:0170
  01ea:001e  LES BX,[BP + 0x8]
  01ea:0021  MOV word ptr ES:[BX],0x0
  01ea:0026  LES BX,[BP + 0x10]
  01ea:0029  PUSH ES
  01ea:002a  PUSH BX
  01ea:002b  MOV AX,0x5
  01ea:002e  PUSH AX
  01ea:002f  CALLF 0x01e2:0002
  01ea:0034  MOV word ptr [BP + -0xa],BX
  01ea:0037  MOV word ptr [BP + -0x8],ES
  01ea:003a  LES BX,[BP + 0x10]
  01ea:003d  MOV AX,word ptr ES:[BX + 0x3]
  01ea:0041  OR AX,word ptr ES:[BX + 0x1]
  01ea:0045  JNZ 0x01ea:0050
  01ea:0047  LES BX,[BP + 0xc]
  01ea:004a  MOV byte ptr ES:[BX],0x2f
  01ea:004e  JMP 0x01ea:0057
  01ea:0050  LES BX,[BP + 0xc]
  01ea:0053  MOV byte ptr ES:[BX],0x2d
  01ea:0057  MOV AX,0x1
  01ea:005a  MOV word ptr [BP + -0x2],AX
  01ea:005d  LES BX,[BP + 0x10]
  01ea:0060  CMP byte ptr ES:[BX],0x0
  01ea:0064  JNZ 0x01ea:0069
  01ea:0066  JMP 0x01ea:0167
  01ea:0069  MOV word ptr [BP + -0x6],AX
  01ea:006c  LES BX,[BP + 0x10]
  01ea:006f  MOV AL,byte ptr ES:[BX]
  01ea:0072  DEC AL
  01ea:0074  MOV AH,0x0
  01ea:0076  MOV CX,word ptr [BP + -0x6]
  01ea:0079  CMP AX,CX
  01ea:007b  JC 0x01ea:00ea
  01ea:007d  MOV AX,CX
  01ea:007f  DEC AX
  01ea:0080  MOV CX,0x14
  01ea:0083  MUL CX
  01ea:0085  LES BX,[BP + -0xa]
  01ea:0088  MOV SI,AX
  01ea:008a  MOV AL,byte ptr ES:[BX + SI]
  01ea:008d  MOV AH,0x0
  01ea:008f  ADD AX,word ptr [BP + -0x2]
  01ea:0092  INC AX
  01ea:0093  CMP AX,word ptr [BP + -0x4]
  01ea:0096  JA 0x01ea:0113
  01ea:0098  MOV AX,word ptr [BP + -0x6]
  01ea:009b  DEC AX
  01ea:009c  MOV CX,0x14
  01ea:009f  MUL CX
  01ea:00a1  LES BX,[BP + -0xa]
  01ea:00a4  MOV SI,AX
  01ea:00a6  MOV CL,byte ptr ES:[BX + SI]
  01ea:00a9  MOV CH,0x0
  01ea:00ab  LEA SI,[BX + SI + 0x1]
  01ea:00ae  PUSH ES
  01ea:00af  LES BX,[BP + 0xc]
  01ea:00b2  MOV DI,word ptr [BP + -0x2]
  01ea:00b5  LEA DI,[BX + DI]
  01ea:00b7  PUSH DS
  01ea:00b8  MOV DS,word ptr [BP + -0xc]
  01ea:00bb  CLD
  01ea:00bc  MOVSB.REP ES:DI,SI
  01ea:00be  POP DS
  01ea:00bf  POP CX
  01ea:00c0  MOV AX,word ptr [BP + -0x6]
  01ea:00c3  DEC AX
  01ea:00c4  MOV CX,0x14
  01ea:00c7  MUL CX
  01ea:00c9  LES BX,[BP + -0xa]
  01ea:00cc  MOV SI,AX
  01ea:00ce  MOV AL,byte ptr ES:[BX + SI]
  01ea:00d1  MOV AH,0x0
  01ea:00d3  ADD AX,word ptr [BP + -0x2]
  01ea:00d6  MOV word ptr [BP + -0x2],AX
  01ea:00d9  MOV SI,AX
  01ea:00db  LES BX,[BP + 0xc]
  01ea:00de  MOV byte ptr ES:[BX + SI],0x2f
  01ea:00e2  INC word ptr [BP + -0x2]
  01ea:00e5  INC word ptr [BP + -0x6]
  01ea:00e8  JNZ 0x01ea:006c
  01ea:00ea  LES BX,[BP + 0x10]
  01ea:00ed  CMP byte ptr ES:[BX],0x1
  01ea:00f1  JBE 0x01ea:00f6
  01ea:00f3  DEC word ptr [BP + -0x2]
  01ea:00f6  LES BX,[BP + 0x10]
  01ea:00f9  MOV AL,byte ptr ES:[BX]
  01ea:00fc  DEC AL
  01ea:00fe  MOV CL,0x14
  01ea:0100  MUL CL
  01ea:0102  LES BX,[BP + -0xa]
  01ea:0105  MOV SI,AX
  01ea:0107  MOV AL,byte ptr ES:[BX + SI]
  01ea:010a  MOV AH,0x0
  01ea:010c  ADD AX,word ptr [BP + -0x2]
  01ea:010f  INC AX
  01ea:0110  CMP AX,word ptr [BP + -0x4]
  01ea:0113  JA 0x01ea:0170
  01ea:0115  LES BX,[BP + 0xc]
  01ea:0118  MOV SI,word ptr [BP + -0x2]
  01ea:011b  MOV byte ptr ES:[BX + SI],0x20
  01ea:011f  INC SI
  01ea:0120  MOV word ptr [BP + -0x2],SI
  01ea:0123  LES DI,[BP + 0x10]
  01ea:0126  MOV AL,byte ptr ES:[DI]
  01ea:0129  DEC AL
  01ea:012b  MOV CL,0x14
  01ea:012d  MUL CL
  01ea:012f  LES BX,[BP + -0xa]
  01ea:0132  MOV DI,AX
  01ea:0134  MOV CL,byte ptr ES:[BX + DI]
  01ea:0137  MOV CH,0x0
  01ea:0139  LEA SI,[BX + DI + 0x1]
  01ea:013c  PUSH ES
  01ea:013d  LES BX,[BP + 0xc]
  01ea:0140  MOV DI,word ptr [BP + -0x2]
  01ea:0143  LEA DI,[BX + DI]
  01ea:0145  PUSH DS
  01ea:0146  MOV DS,word ptr [BP + -0xc]
  01ea:0149  CLD
  01ea:014a  MOVSB.REP ES:DI,SI
  01ea:014c  POP DS
  01ea:014d  POP CX
  01ea:014e  LES BX,[BP + 0x10]
  01ea:0151  MOV AL,byte ptr ES:[BX]
  01ea:0154  DEC AL
  01ea:0156  MOV CL,0x14
  01ea:0158  MUL CL
  01ea:015a  LES BX,[BP + -0xa]
  01ea:015d  MOV SI,AX
  01ea:015f  MOV AL,byte ptr ES:[BX + SI]
  01ea:0162  MOV AH,0x0
  01ea:0164  ADD word ptr [BP + -0x2],AX
  01ea:0167  MOV AX,word ptr [BP + -0x2]
  01ea:016a  LES BX,[BP + 0x8]
  01ea:016d  MOV word ptr ES:[BX],AX
  01ea:0170  MOV SP,BP
  01ea:0172  POP BP
  01ea:0173  POP DS
  01ea:0174  RETF 0xc

UTPORT_0177:
  01ea:0177  PUSH DS
  01ea:0178  MOV DS,word ptr CS:[0x0]
  01ea:017d  PUSH BP
  01ea:017e  MOV BP,SP
  01ea:0180  SUB SP,0x1e
  01ea:0183  MOV AL,0x0
  01ea:0185  LEA DI,[BP + -0x16]
  01ea:0188  MOV CX,0x16
  01ea:018b  PUSH SS
  01ea:018c  POP ES
  01ea:018d  CLD
  01ea:018e  STOSB.REP ES:DI
  01ea:0190  LES BX,[BP + 0x14]
  01ea:0193  PUSH ES
  01ea:0194  PUSH BX
  01ea:0195  PUSH word ptr [BP + 0x12]
  01ea:0198  LES BX,[BP + 0xe]
  01ea:019b  PUSH ES
  01ea:019c  PUSH BX
  01ea:019d  LEA AX,[BP + -0x1e]
  01ea:01a0  PUSH SS
  01ea:01a1  PUSH AX
  01ea:01a2  CALLF 0x01f0:0168
  01ea:01a7  CMP AX,-0x1
  01ea:01aa  JG 0x01ea:01b2
  01ea:01ac  MOV AX,0xfeff
  01ea:01af  JMP 0x01ea:0280
  01ea:01b2  LES AX,[BP + -0x1e]
  01ea:01b5  MOV word ptr [BP + -0x16],AX
  01ea:01b8  MOV word ptr [BP + -0x14],ES
  01ea:01bb  LEA CX,[BP + -0x1a]
  01ea:01be  PUSH SS
  01ea:01bf  PUSH CX
  01ea:01c0  MOV BX,AX
  01ea:01c2  MOV AL,byte ptr ES:[BX]
  01ea:01c5  MOV CL,0x14
  01ea:01c7  MUL CL
  01ea:01c9  ADD AX,0x9
  01ea:01cc  MOV DX,0x0
  01ea:01cf  PUSH DX
  01ea:01d0  PUSH AX
  01ea:01d1  MOV AX,0x0
  01ea:01d4  PUSH AX
  01ea:01d5  CALLF 0x01fa:0087
  01ea:01da  CMP AX,-0x1
  01ea:01dd  JG 0x01ea:01e9
  01ea:01df  LEA AX,[BP + -0x16]
  01ea:01e2  PUSH SS
  01ea:01e3  PUSH AX
  01ea:01e4  MOV AX,0xfefe
  01ea:01e7  JMP 0x01ea:0266
  01ea:01e9  LES AX,[BP + -0x1a]
  01ea:01ec  MOV word ptr [BP + -0x12],AX
  01ea:01ef  MOV word ptr [BP + -0x10],ES
  01ea:01f2  MOV BX,AX
  01ea:01f4  MOV byte ptr ES:[BX],0x1
  01ea:01f8  MOV AL,byte ptr [BP + 0xc]
  01ea:01fb  MOV byte ptr ES:[BX + 0x1],AL
  01ea:01ff  PUSH ES
  01ea:0200  LES SI,[BP + -0x1e]
  01ea:0203  MOV AX,word ptr ES:[SI + 0x1]
  01ea:0207  MOV DX,word ptr ES:[SI + 0x3]
  01ea:020b  POP ES
  01ea:020c  MOV word ptr ES:[BX + 0x5],AX
  01ea:0210  MOV word ptr ES:[BX + 0x7],DX
  01ea:0214  PUSH BX
  01ea:0215  PUSH ES
  01ea:0216  LES BX,[BP + -0x1e]
  01ea:0219  MOV AL,byte ptr ES:[BX]
  01ea:021c  POP DI
  01ea:021d  POP SI
  01ea:021e  MOV DI,ES
  01ea:0220  MOV byte ptr ES:[SI + 0x4],AL
  01ea:0224  LES BX,[BP + -0x1e]
  01ea:0227  PUSH ES
  01ea:0228  PUSH BX
  01ea:0229  MOV AX,0x5
  01ea:022c  PUSH AX
  01ea:022d  CALLF 0x01e2:0002
  01ea:0232  PUSH ES
  01ea:0233  PUSH BX
  01ea:0234  LES BX,[BP + -0x1a]
  01ea:0237  PUSH ES
  01ea:0238  PUSH BX
  01ea:0239  MOV AX,0x9
  01ea:023c  PUSH AX
  01ea:023d  CALLF 0x01e2:0002
  01ea:0242  PUSH ES
  01ea:0243  PUSH BX
  01ea:0244  LES BX,[BP + -0x1e]
  01ea:0247  PUSH word ptr ES:[BX]
  01ea:024a  CALLF 0x01f0:0129
  01ea:024f  LES BX,[BP + -0x1e]
  01ea:0252  PUSH ES
  01ea:0253  PUSH BX
  01ea:0254  CALLF 0x01fa:0090
  01ea:0259  CMP AX,-0x1
  01ea:025c  JG 0x01ea:026e
  01ea:025e  LEA AX,[BP + -0x16]
  01ea:0261  PUSH SS
  01ea:0262  PUSH AX
  01ea:0263  MOV AX,0xfefd
  01ea:0266  PUSH AX
  01ea:0267  CALLF 0x01ea:0287
  01ea:026c  JMP 0x01ea:0280
  01ea:026e  LES AX,[BP + -0x1a]
  01ea:0271  PUSH ES
  01ea:0272  LES BX,[BP + 0x8]
  01ea:0275  MOV word ptr ES:[BX],AX
  01ea:0278  POP DX
  01ea:0279  MOV word ptr ES:[BX + 0x2],DX
  01ea:027d  MOV AX,0x2
  01ea:0280  MOV SP,BP
  01ea:0282  POP BP
  01ea:0283  POP DS
  01ea:0284  RETF 0x10

UTPORT_0287:
  01ea:0287  PUSH DS
  01ea:0288  MOV DS,word ptr CS:[0x0]
  01ea:028d  PUSH BP
  01ea:028e  MOV BP,SP
  01ea:0290  PUSH CX
  01ea:0291  PUSH CX
  01ea:0292  MOV word ptr [BP + -0x2],0x0
  01ea:0297  MOV AX,word ptr [BP + -0x2]
  01ea:029a  CMP AX,0x4
  01ea:029d  JA 0x01ea:02d6
  01ea:029f  SHL AX,0x1
  01ea:02a1  SHL AX,0x1
  01ea:02a3  LES BX,[BP + 0xa]
  01ea:02a6  MOV SI,AX
  01ea:02a8  LES CX,ES:[BX + SI]
  01ea:02ab  MOV DI,ES
  01ea:02ad  OR DI,CX
  01ea:02af  JZ 0x01ea:02d1
  01ea:02b1  PUSH ES
  01ea:02b2  PUSH CX
  01ea:02b3  CALLF 0x01fa:0090
  01ea:02b8  MOV word ptr [BP + -0x4],AX
  01ea:02bb  MOV SI,word ptr [BP + -0x2]
  01ea:02be  SHL SI,0x1
  01ea:02c0  SHL SI,0x1
  01ea:02c2  MOV AX,0x0
  01ea:02c5  MOV DX,AX
  01ea:02c7  LES BX,[BP + 0xa]
  01ea:02ca  MOV word ptr ES:[BX + SI],AX
  01ea:02cd  MOV word ptr ES:[BX + SI + 0x2],DX
  01ea:02d1  INC word ptr [BP + -0x2]
  01ea:02d4  JNZ 0x01ea:0297
  01ea:02d6  LES BX,[BP + 0xa]
  01ea:02d9  MOV AX,word ptr ES:[BX + 0x14]
  01ea:02dd  OR AX,AX
  01ea:02df  JZ 0x01ea:02f3
  01ea:02e1  PUSH AX
  01ea:02e2  CALLF 0x01fa:007e
  01ea:02e7  MOV word ptr [BP + -0x4],AX
  01ea:02ea  LES BX,[BP + 0xa]
  01ea:02ed  MOV word ptr ES:[BX + 0x14],0x0
  01ea:02f3  MOV AX,word ptr [BP + 0x8]
  01ea:02f6  MOV SP,BP
  01ea:02f8  POP BP
  01ea:02f9  POP DS
  01ea:02fa  RETF 0x6
