
LBUUT1_0034:
  00d8:0034  PUSH DS
  00d8:0035  MOV DS,word ptr CS:[0x0]
  00d8:003a  PUSH BP
  00d8:003b  MOV BP,SP
  00d8:003d  SUB SP,0x6
  00d8:0040  LES BX,[BP + 0x8]
  00d8:0043  LEA AX,[BX + 0x20]
  00d8:0046  MOV word ptr [BP + -0x4],AX
  00d8:0049  MOV word ptr [BP + -0x2],ES
  00d8:004c  LES BX,[BP + 0x8]
  00d8:004f  MOV AL,byte ptr ES:[BX + 0x18]
  00d8:0053  MOV CL,0x26
  00d8:0055  MUL CL
  00d8:0057  MOV SI,AX
  00d8:0059  LES BX,[BP + -0x4]
  00d8:005c  MOV DX,word ptr ES:[BX + SI + 0x4]
  00d8:0060  TEST DX,0x2
  00d8:0064  JNZ 0x00d8:0087
  00d8:0066  TEST DX,0x4
  00d8:006a  JZ 0x00d8:0071
  00d8:006c  MOV AX,0xfee1
  00d8:006f  JMP 0x00d8:008a
  00d8:0071  LES BX,[BP + 0x8]
  00d8:0074  MOV AL,byte ptr ES:[BX + 0x18]
  00d8:0078  MOV CL,0x26
  00d8:007a  MUL CL
  00d8:007c  MOV SI,AX
  00d8:007e  LES BX,[BP + -0x4]
  00d8:0081  OR word ptr ES:[BX + SI + 0x4],0x2
  00d8:0087  MOV AX,0x2
  00d8:008a  MOV SP,BP
  00d8:008c  POP BP
  00d8:008d  POP DS
  00d8:008e  RETF 0x4

LBUUT1_0091:
  00d8:0091  PUSH DS
  00d8:0092  MOV DS,word ptr CS:[0x0]
  00d8:0097  PUSH BP
  00d8:0098  MOV BP,SP
  00d8:009a  SUB SP,0x12
  00d8:009d  LES BX,[BP + 0xc]
  00d8:00a0  LEA AX,[BX + 0x20]
  00d8:00a3  MOV word ptr [BP + -0x4],AX
  00d8:00a6  MOV word ptr [BP + -0x2],ES
  00d8:00a9  LES BX,[BP + 0xc]
  00d8:00ac  LES AX,ES:[BX + 0x12]
  00d8:00b0  MOV word ptr [BP + -0x8],AX
  00d8:00b3  MOV word ptr [BP + -0x6],ES
  00d8:00b6  MOV AX,word ptr [BP + 0xa]
  00d8:00b9  MOV CX,0x20
  00d8:00bc  MUL CX
  00d8:00be  MOV SI,AX
  00d8:00c0  LES BX,[BP + -0x8]
  00d8:00c3  MOV AX,word ptr ES:[BX + SI + 0x10]
  00d8:00c7  MOV DX,word ptr ES:[BX + SI + 0x12]
  00d8:00cb  MOV word ptr [BP + -0xc],AX
  00d8:00ce  MOV word ptr [BP + -0xa],DX
  00d8:00d1  LES BX,[BP + -0x4]
  00d8:00d4  MOV AL,byte ptr ES:[BX + 0x7]
  00d8:00d8  MOV AH,0x0
  00d8:00da  MOV word ptr [BP + -0xe],AX
  00d8:00dd  LES SI,[BP + 0xc]
  00d8:00e0  LES BX,ES:[SI]
  00d8:00e3  PUSH ES
  00d8:00e4  PUSH BX
  00d8:00e5  LES BX,[BP + -0x4]
  00d8:00e8  PUSH word ptr ES:[BX + 0x2]
  00d8:00ec  PUSH word ptr ES:[BX]
  00d8:00ef  LEA AX,[BP + -0xc]
  00d8:00f2  PUSH SS
  00d8:00f3  PUSH AX
  00d8:00f4  LEA AX,[BP + -0x11]
  00d8:00f7  PUSH SS
  00d8:00f8  PUSH AX
  00d8:00f9  LEA AX,[BP + -0xe]
  00d8:00fc  PUSH SS
  00d8:00fd  PUSH AX
  00d8:00fe  LEA AX,[BP + -0x12]
  00d8:0101  PUSH SS
  00d8:0102  PUSH AX
  00d8:0103  CALLF 0x01f3:003f
  00d8:0108  MOV word ptr [BP + -0x10],AX
  00d8:010b  CMP AX,0x2
  00d8:010e  JZ 0x00d8:0116
  00d8:0110  MOV AX,0xfefe
  00d8:0113  JMP 0x00d8:01e0
  00d8:0116  CMP byte ptr [BP + 0x8],0x1
  00d8:011a  JNZ 0x00d8:0149
  00d8:011c  DEC byte ptr [BP + -0x11]
  00d8:011f  JNZ 0x00d8:0149
  00d8:0121  MOV AX,word ptr [BP + 0xa]
  00d8:0124  MOV CX,0x20
  00d8:0127  MUL CX
  00d8:0129  LES BX,[BP + -0x4]
  00d8:012c  MOV CL,byte ptr ES:[BX + 0x7]
  00d8:0130  MOV CH,0x0
  00d8:0132  MOV SI,AX
  00d8:0134  LES BX,[BP + -0x8]
  00d8:0137  ADD CX,word ptr ES:[BX + SI + 0x14]
  00d8:013b  MOV DX,0x0
  00d8:013e  LES BX,[BP + -0x4]
  00d8:0141  ADD word ptr ES:[BX + 0x17],CX
  00d8:0145  ADC word ptr ES:[BX + 0x19],DX
  00d8:0149  CMP byte ptr [BP + 0x8],0x2
  00d8:014d  JNZ 0x00d8:0183
  00d8:014f  MOV AL,byte ptr [BP + -0x11]
  00d8:0152  INC AL
  00d8:0154  MOV byte ptr [BP + -0x11],AL
  00d8:0157  CMP AL,0x1
  00d8:0159  JNZ 0x00d8:0183
  00d8:015b  MOV AX,word ptr [BP + 0xa]
  00d8:015e  MOV CX,0x20
  00d8:0161  MUL CX
  00d8:0163  LES BX,[BP + -0x4]
  00d8:0166  MOV CL,byte ptr ES:[BX + 0x7]
  00d8:016a  MOV CH,0x0
  00d8:016c  MOV SI,AX
  00d8:016e  LES BX,[BP + -0x8]
  00d8:0171  ADD CX,word ptr ES:[BX + SI + 0x14]
  00d8:0175  MOV DX,0x0
  00d8:0178  LES BX,[BP + -0x4]
  00d8:017b  SUB word ptr ES:[BX + 0x17],CX
  00d8:017f  SBB word ptr ES:[BX + 0x19],DX
  00d8:0183  MOV AX,word ptr [BP + 0xa]
  00d8:0186  MOV CX,0x20
  00d8:0189  MUL CX
  00d8:018b  LES BX,[BP + -0x8]
  00d8:018e  MOV SI,AX
  00d8:0190  MOV AX,word ptr ES:[BX + SI + 0x10]
  00d8:0194  MOV DX,word ptr ES:[BX + SI + 0x12]
  00d8:0198  MOV word ptr [BP + -0xc],AX
  00d8:019b  MOV word ptr [BP + -0xa],DX
  00d8:019e  LES BX,[BP + -0x4]
  00d8:01a1  MOV AL,byte ptr ES:[BX + 0x7]
  00d8:01a5  MOV AH,0x0
  00d8:01a7  MOV word ptr [BP + -0xe],AX
  00d8:01aa  LES SI,[BP + 0xc]
  00d8:01ad  LES BX,ES:[SI]
  00d8:01b0  PUSH ES
  00d8:01b1  PUSH BX
  00d8:01b2  LES BX,[BP + -0x4]
  00d8:01b5  PUSH word ptr ES:[BX + 0x2]
  00d8:01b9  PUSH word ptr ES:[BX]
  00d8:01bc  LEA AX,[BP + -0xc]
  00d8:01bf  PUSH SS
  00d8:01c0  PUSH AX
  00d8:01c1  LEA AX,[BP + -0x11]
  00d8:01c4  PUSH SS
  00d8:01c5  PUSH AX
  00d8:01c6  LEA AX,[BP + -0xe]
  00d8:01c9  PUSH SS
  00d8:01ca  PUSH AX
  00d8:01cb  CALLF 0x01f3:0048
  00d8:01d0  MOV word ptr [BP + -0x10],AX
  00d8:01d3  CMP AX,0x2
  00d8:01d6  JZ 0x00d8:01dd
  00d8:01d8  MOV AX,0xfefd
  00d8:01db  JMP 0x00d8:01e0
  00d8:01dd  MOV AX,0x2
  00d8:01e0  MOV SP,BP
  00d8:01e2  POP BP
  00d8:01e3  POP DS
  00d8:01e4  RETF 0x8

LBUUT1_01e7:
  00d8:01e7  PUSH DS
  00d8:01e8  MOV DS,word ptr CS:[0x0]
  00d8:01ed  PUSH BP
  00d8:01ee  MOV BP,SP
  00d8:01f0  SUB SP,0x1c
  00d8:01f3  CMP byte ptr [BP + 0x8],0x0
  00d8:01f7  JNZ 0x00d8:01ff
  00d8:01f9  MOV AX,0xfeeb
  00d8:01fc  JMP 0x00d8:04e8
  00d8:01ff  LES BX,[BP + 0xe]
  00d8:0202  LEA AX,[BX + 0x20]
  00d8:0205  MOV word ptr [BP + -0x4],AX
  00d8:0208  MOV word ptr [BP + -0x2],ES
  00d8:020b  LES BX,[BP + 0xe]
  00d8:020e  LES AX,ES:[BX + 0x12]
  00d8:0212  MOV word ptr [BP + -0x8],AX
  00d8:0215  MOV word ptr [BP + -0x6],ES
  00d8:0218  MOV AX,0x0
  00d8:021b  MOV word ptr [BP + -0xc],AX
  00d8:021e  MOV word ptr [BP + -0xa],AX
  00d8:0221  LES BX,[BP + 0xe]
  00d8:0224  PUSH ES
  00d8:0225  PUSH BX
  00d8:0226  CALLF 0x00dc:0002
  00d8:022b  MOV word ptr [BP + -0x1a],AX
  00d8:022e  CMP AX,0x2
  00d8:0231  JNZ 0x00d8:01fc
  00d8:0233  LES BX,[BP + 0xe]
  00d8:0236  PUSH ES
  00d8:0237  PUSH BX
  00d8:0238  LES BX,[BP + 0xa]
  00d8:023b  PUSH ES
  00d8:023c  PUSH BX
  00d8:023d  PUSH word ptr [BP + 0x8]
  00d8:0240  CALLF 0x00dc:0170
  00d8:0245  MOV word ptr [BP + -0x10],AX
  00d8:0248  CMP AX,0x2
  00d8:024b  JNZ 0x00d8:01fc
  00d8:024d  CMP word ptr [BP + -0x10],0x2
  00d8:0251  JNZ 0x00d8:028d
  00d8:0253  LES BX,[BP + 0xe]
  00d8:0256  MOV AX,word ptr ES:[BX + 0x1c]
  00d8:025a  MOV DX,word ptr ES:[BX + 0x1e]
  00d8:025e  MOV word ptr [BP + -0xc],AX
  00d8:0261  MOV word ptr [BP + -0xa],DX
  00d8:0264  MOV AX,word ptr ES:[BX + 0x1a]
  00d8:0268  MOV CX,0x20
  00d8:026b  MUL CX
  00d8:026d  LES BX,[BP + -0x8]
  00d8:0270  MOV SI,AX
  00d8:0272  MOV AL,byte ptr ES:[BX + SI + 0x1a]
  00d8:0276  MOV AH,0x0
  00d8:0278  MOV word ptr [BP + -0xe],AX
  00d8:027b  LES BX,[BP + 0xe]
  00d8:027e  PUSH ES
  00d8:027f  PUSH BX
  00d8:0280  CALLF 0x00dc:009a
  00d8:0285  MOV word ptr [BP + -0x1a],AX
  00d8:0288  CMP AX,0x2
  00d8:028b  JNZ 0x00d8:0231
  00d8:028d  LES BX,[BP + 0xe]
  00d8:0290  PUSH ES
  00d8:0291  PUSH BX
  00d8:0292  LES BX,[BP + 0xa]
  00d8:0295  PUSH ES
  00d8:0296  PUSH BX
  00d8:0297  PUSH word ptr [BP + 0x8]
  00d8:029a  CALLF 0x00dc:0170
  00d8:029f  MOV word ptr [BP + -0x10],AX
  00d8:02a2  CMP AX,0x2
  00d8:02a5  JZ 0x00d8:02ac
  00d8:02a7  CMP AX,0xfeeb
  00d8:02aa  JNZ 0x00d8:0231
  00d8:02ac  LES BX,[BP + 0xe]
  00d8:02af  PUSH ES
  00d8:02b0  PUSH BX
  00d8:02b1  CALLF 0x00d8:0034
  00d8:02b6  MOV word ptr [BP + -0x1a],AX
  00d8:02b9  CMP AX,0x2
  00d8:02bc  JNZ 0x00d8:024b
  00d8:02be  LES BX,[BP + 0xe]
  00d8:02c1  MOV AX,word ptr ES:[BX + 0x1a]
  00d8:02c5  MOV word ptr [BP + -0x12],AX
  00d8:02c8  MOV AX,word ptr [BP + -0xa]
  00d8:02cb  OR AX,word ptr [BP + -0xc]
  00d8:02ce  JNZ 0x00d8:02d3
  00d8:02d0  JMP 0x00d8:038d
  00d8:02d3  CMP word ptr [BP + -0x10],0xfeeb
  00d8:02d8  JNZ 0x00d8:02e0
  00d8:02da  MOV AX,0x1
  00d8:02dd  TEST word ptr [BP + -0xe],AX
  00d8:02e0  JZ 0x00d8:02e5
  00d8:02e2  JMP 0x00d8:038d
  00d8:02e5  CMP byte ptr [BP + 0x12],AL
  00d8:02e8  JZ 0x00d8:02ed
  00d8:02ea  JMP 0x00d8:03a7
  00d8:02ed  MOV AX,word ptr [BP + -0xc]
  00d8:02f0  MOV DX,word ptr [BP + -0xa]
  00d8:02f3  MOV word ptr [BP + -0x16],AX
  00d8:02f6  MOV word ptr [BP + -0x14],DX
  00d8:02f9  MOV word ptr [BP + -0x18],0x20
  00d8:02fe  LES BX,[BP + 0xe]
  00d8:0301  LES BX,ES:[BX]
  00d8:0304  PUSH ES
  00d8:0305  PUSH BX
  00d8:0306  LES BX,[BP + -0x4]
  00d8:0309  PUSH word ptr ES:[BX + 0x2]
  00d8:030d  PUSH word ptr ES:[BX]
  00d8:0310  LEA AX,[BP + -0x16]
  00d8:0313  PUSH SS
  00d8:0314  PUSH AX
  00d8:0315  LES BX,[BP + 0xe]
  00d8:0318  LES BX,ES:[BX + 0x12]
  00d8:031c  PUSH ES
  00d8:031d  PUSH BX
  00d8:031e  LEA AX,[BP + -0x18]
  00d8:0321  PUSH SS
  00d8:0322  PUSH AX
  00d8:0323  LEA AX,[BP + -0x1c]
  00d8:0326  PUSH SS
  00d8:0327  PUSH AX
  00d8:0328  CALLF 0x01f3:003f
  00d8:032d  MOV word ptr [BP + -0x1a],AX
  00d8:0330  CMP AX,0x2
  00d8:0333  JZ 0x00d8:0338
  00d8:0335  JMP 0x00d8:047a
  00d8:0338  LES BX,[BP + -0x8]
  00d8:033b  MOV AL,0x1
  00d8:033d  OR byte ptr ES:[BX + 0x1a],AL
  00d8:0341  LES BX,[BP + 0xe]
  00d8:0344  PUSH ES
  00d8:0345  PUSH BX
  00d8:0346  MOV DI,0x0
  00d8:0349  PUSH DI
  00d8:034a  PUSH AX
  00d8:034b  CALLF 0x00d8:0091
  00d8:0350  MOV word ptr [BP + -0x1a],AX
  00d8:0353  CMP AX,0x2
  00d8:0356  JNZ 0x00d8:03aa
  00d8:0358  LES BX,[BP + 0xe]
  00d8:035b  LES BX,ES:[BX]
  00d8:035e  PUSH ES
  00d8:035f  PUSH BX
  00d8:0360  LES BX,[BP + -0x4]
  00d8:0363  PUSH word ptr ES:[BX + 0x2]
  00d8:0367  PUSH word ptr ES:[BX]
  00d8:036a  LEA AX,[BP + -0xc]
  00d8:036d  PUSH SS
  00d8:036e  PUSH AX
  00d8:036f  LES BX,[BP + 0xe]
  00d8:0372  LES BX,ES:[BX + 0x12]
  00d8:0376  PUSH ES
  00d8:0377  PUSH BX
  00d8:0378  LEA AX,[BP + -0x18]
  00d8:037b  PUSH SS
  00d8:037c  PUSH AX
  00d8:037d  CALLF 0x01f3:0048
  00d8:0382  MOV word ptr [BP + -0x1a],AX
  00d8:0385  CMP AX,0x2
  00d8:0388  JZ 0x00d8:038d
  00d8:038a  JMP 0x00d8:04e0
  00d8:038d  MOV AX,word ptr [BP + -0xa]
  00d8:0390  OR AX,word ptr [BP + -0xc]
  00d8:0393  JNZ 0x00d8:0398
  00d8:0395  JMP 0x00d8:04e5
  00d8:0398  CMP word ptr [BP + -0x10],0x2
  00d8:039c  JZ 0x00d8:03a1
  00d8:039e  JMP 0x00d8:04e5
  00d8:03a1  CMP byte ptr [BP + 0x12],0x1
  00d8:03a5  JZ 0x00d8:03ac
  00d8:03a7  MOV AX,0xfeea
  00d8:03aa  JMP 0x00d8:03db
  00d8:03ac  MOV AX,word ptr [BP + -0x12]
  00d8:03af  MOV CX,0x20
  00d8:03b2  MUL CX
  00d8:03b4  MOV SI,AX
  00d8:03b6  LES BX,[BP + -0x8]
  00d8:03b9  MOV AL,0x1
  00d8:03bb  TEST byte ptr ES:[BX + SI + 0x1a],AL
  00d8:03bf  JNZ 0x00d8:03de
  00d8:03c1  OR byte ptr ES:[BX + SI + 0x1a],AL
  00d8:03c5  LES BX,[BP + 0xe]
  00d8:03c8  PUSH ES
  00d8:03c9  PUSH BX
  00d8:03ca  PUSH word ptr [BP + -0x12]
  00d8:03cd  PUSH AX
  00d8:03ce  CALLF 0x00d8:0091
  00d8:03d3  MOV word ptr [BP + -0x1a],AX
  00d8:03d6  CMP AX,0x2
  00d8:03d9  JZ 0x00d8:03ef
  00d8:03db  JMP 0x00d8:04e8
  00d8:03de  MOV AX,word ptr [BP + -0x12]
  00d8:03e1  MOV CX,0x20
  00d8:03e4  MUL CX
  00d8:03e6  MOV SI,AX
  00d8:03e8  LES BX,[BP + -0x8]
  00d8:03eb  MOV byte ptr ES:[BX + SI],0x0
  00d8:03ef  MOV CX,0x20
  00d8:03f2  MOV word ptr [BP + -0x18],CX
  00d8:03f5  LES BX,[BP + 0xe]
  00d8:03f8  LES BX,ES:[BX]
  00d8:03fb  PUSH ES
  00d8:03fc  PUSH BX
  00d8:03fd  LES BX,[BP + -0x4]
  00d8:0400  PUSH word ptr ES:[BX + 0x2]
  00d8:0404  PUSH word ptr ES:[BX]
  00d8:0407  LES BX,[BP + 0xe]
  00d8:040a  LEA AX,[BX + 0x1c]
  00d8:040d  PUSH ES
  00d8:040e  PUSH AX
  00d8:040f  MOV AX,word ptr [BP + -0x12]
  00d8:0412  MUL CX
  00d8:0414  LES BX,[BP + -0x8]
  00d8:0417  MOV SI,AX
  00d8:0419  LEA AX,[BX + SI]
  00d8:041b  PUSH ES
  00d8:041c  PUSH AX
  00d8:041d  LEA AX,[BP + -0x18]
  00d8:0420  PUSH SS
  00d8:0421  PUSH AX
  00d8:0422  CALLF 0x01f3:0048
  00d8:0427  MOV word ptr [BP + -0x1a],AX
  00d8:042a  CMP AX,0x2
  00d8:042d  JZ 0x00d8:0432
  00d8:042f  JMP 0x00d8:04e0
  00d8:0432  MOV AX,word ptr [BP + -0xc]
  00d8:0435  MOV DX,word ptr [BP + -0xa]
  00d8:0438  MOV word ptr [BP + -0x16],AX
  00d8:043b  MOV word ptr [BP + -0x14],DX
  00d8:043e  MOV word ptr [BP + -0x18],0x20
  00d8:0443  LES BX,[BP + 0xe]
  00d8:0446  LES BX,ES:[BX]
  00d8:0449  PUSH ES
  00d8:044a  PUSH BX
  00d8:044b  LES BX,[BP + -0x4]
  00d8:044e  PUSH word ptr ES:[BX + 0x2]
  00d8:0452  PUSH word ptr ES:[BX]
  00d8:0455  LEA AX,[BP + -0x16]
  00d8:0458  PUSH SS
  00d8:0459  PUSH AX
  00d8:045a  LES BX,[BP + 0xe]
  00d8:045d  LES BX,ES:[BX + 0x12]
  00d8:0461  PUSH ES
  00d8:0462  PUSH BX
  00d8:0463  LEA AX,[BP + -0x18]
  00d8:0466  PUSH SS
  00d8:0467  PUSH AX
  00d8:0468  LEA AX,[BP + -0x1c]
  00d8:046b  PUSH SS
  00d8:046c  PUSH AX
  00d8:046d  CALLF 0x01f3:003f
  00d8:0472  MOV word ptr [BP + -0x1a],AX
  00d8:0475  CMP AX,0x2
  00d8:0478  JZ 0x00d8:047f
  00d8:047a  MOV AX,0xfefe
  00d8:047d  JMP 0x00d8:04e8
  00d8:047f  LES BX,[BP + -0x8]
  00d8:0482  MOV AL,0x1
  00d8:0484  TEST byte ptr ES:[BX + 0x1a],AL
  00d8:0488  JNZ 0x00d8:04a7
  00d8:048a  OR byte ptr ES:[BX + 0x1a],AL
  00d8:048e  LES BX,[BP + 0xe]
  00d8:0491  PUSH ES
  00d8:0492  PUSH BX
  00d8:0493  MOV DI,0x0
  00d8:0496  PUSH DI
  00d8:0497  PUSH AX
  00d8:0498  CALLF 0x00d8:0091
  00d8:049d  MOV word ptr [BP + -0x1a],AX
  00d8:04a0  CMP AX,0x2
  00d8:04a3  JZ 0x00d8:04ae
  00d8:04a5  JMP 0x00d8:04e8
  00d8:04a7  LES BX,[BP + -0x8]
  00d8:04aa  MOV byte ptr ES:[BX],0x0
  00d8:04ae  LES BX,[BP + 0xe]
  00d8:04b1  LES BX,ES:[BX]
  00d8:04b4  PUSH ES
  00d8:04b5  PUSH BX
  00d8:04b6  LES BX,[BP + -0x4]
  00d8:04b9  PUSH word ptr ES:[BX + 0x2]
  00d8:04bd  PUSH word ptr ES:[BX]
  00d8:04c0  LEA AX,[BP + -0xc]
  00d8:04c3  PUSH SS
  00d8:04c4  PUSH AX
  00d8:04c5  LES BX,[BP + 0xe]
  00d8:04c8  LES BX,ES:[BX + 0x12]
  00d8:04cc  PUSH ES
  00d8:04cd  PUSH BX
  00d8:04ce  LEA AX,[BP + -0x18]
  00d8:04d1  PUSH SS
  00d8:04d2  PUSH AX
  00d8:04d3  CALLF 0x01f3:0048
  00d8:04d8  MOV word ptr [BP + -0x1a],AX
  00d8:04db  CMP AX,0x2
  00d8:04de  JZ 0x00d8:04e5
  00d8:04e0  MOV AX,0xfefd
  00d8:04e3  JMP 0x00d8:04e8
  00d8:04e5  MOV AX,0x2
  00d8:04e8  MOV SP,BP
  00d8:04ea  POP BP
  00d8:04eb  POP DS
  00d8:04ec  RETF 0xc

FUN_00d8_0816:
  00d8:0816  PUSH BP
  00d8:0817  MOV BP,SP
  00d8:0819  SUB SP,0xa
  00d8:081c  LES BX,[BP + 0x8]
  00d8:081f  LEA AX,[BX + 0x20]
  00d8:0822  MOV word ptr [BP + -0x4],AX
  00d8:0825  MOV word ptr [BP + -0x2],ES
  00d8:0828  LES BX,[BP + 0x8]
  00d8:082b  LES AX,ES:[BX + 0x12]
  00d8:082f  MOV word ptr [BP + -0x8],AX
  00d8:0832  MOV word ptr [BP + -0x6],ES
  00d8:0835  LES BX,[BP + 0x8]
  00d8:0838  MOV AX,word ptr ES:[BX + 0x1c]
  00d8:083c  MOV DX,word ptr ES:[BX + 0x1e]
  00d8:0840  MOV CX,0x20
  00d8:0843  MOV DI,0x0
  00d8:0846  ADD AX,CX
  00d8:0848  ADC DX,DI
  00d8:084a  PUSH AX
  00d8:084b  MOV AL,byte ptr ES:[BX + 0x18]
  00d8:084f  MOV CL,0x26
  00d8:0851  MUL CL
  00d8:0853  MOV SI,AX
  00d8:0855  POP AX
  00d8:0856  LES BX,[BP + -0x4]
  00d8:0859  CMP DX,word ptr ES:[BX + SI + 0xd]
  00d8:085d  JNZ 0x00d8:0863
  00d8:085f  CMP AX,word ptr ES:[BX + SI + 0xb]
  00d8:0863  JA 0x00d8:08a1
  00d8:0865  LES BX,[BP + 0x8]
  00d8:0868  MOV AX,word ptr ES:[BX + 0x1a]
  00d8:086c  MOV CX,0x20
  00d8:086f  MUL CX
  00d8:0871  LES BX,[BP + -0x8]
  00d8:0874  MOV SI,AX
  00d8:0876  MOV AX,word ptr ES:[BX + SI + 0x10]
  00d8:087a  MOV DX,word ptr ES:[BX + SI + 0x12]
  00d8:087e  CMP DX,word ptr [BP + 0x6]
  00d8:0881  JNZ 0x00d8:0886
  00d8:0883  CMP AX,word ptr [BP + 0x4]
  00d8:0886  JNZ 0x00d8:088d
  00d8:0888  MOV AX,0x2
  00d8:088b  JMP 0x00d8:08a4
  00d8:088d  LES BX,[BP + 0x8]
  00d8:0890  PUSH ES
  00d8:0891  PUSH BX
  00d8:0892  CALLF 0x00dc:009a
  00d8:0897  MOV word ptr [BP + -0xa],AX
  00d8:089a  CMP AX,0x2
  00d8:089d  JZ 0x00d8:0835
  00d8:089f  JMP 0x00d8:08a4
  00d8:08a1  MOV AX,0xfeeb
  00d8:08a4  MOV SP,BP
  00d8:08a6  POP BP
  00d8:08a7  RET 0x8

FUN_00d8_08aa:
  00d8:08aa  PUSH BP
  00d8:08ab  MOV BP,SP
  00d8:08ad  SUB SP,0x16
  00d8:08b0  LES BX,[BP + 0x4]
  00d8:08b3  PUSH ES
  00d8:08b4  PUSH BX
  00d8:08b5  CALLF 0x00d8:0034
  00d8:08ba  MOV word ptr [BP + -0x10],AX
  00d8:08bd  CMP AX,0x2
  00d8:08c0  JZ 0x00d8:08c5
  00d8:08c2  JMP 0x00d8:0aa6
  00d8:08c5  LES BX,[BP + 0x4]
  00d8:08c8  LEA AX,[BX + 0x20]
  00d8:08cb  MOV word ptr [BP + -0x4],AX
  00d8:08ce  MOV word ptr [BP + -0x2],ES
  00d8:08d1  LES BX,[BP + 0x4]
  00d8:08d4  LES AX,ES:[BX + 0x12]
  00d8:08d8  MOV word ptr [BP + -0x8],AX
  00d8:08db  MOV word ptr [BP + -0x6],ES
  00d8:08de  LES BX,[BP + 0x4]
  00d8:08e1  PUSH ES
  00d8:08e2  PUSH BX
  00d8:08e3  CALLF 0x00dc:0002
  00d8:08e8  JMP 0x00d8:09cc
  00d8:08eb  LES BX,[BP + 0x4]
  00d8:08ee  MOV AX,word ptr ES:[BX + 0x1c]
  00d8:08f2  MOV DX,word ptr ES:[BX + 0x1e]
  00d8:08f6  ADD AX,0x20
  00d8:08f9  ADC DX,0x0
  00d8:08fc  LES SI,[BP + -0x4]
  00d8:08ff  CMP DX,word ptr ES:[SI + 0xd]
  00d8:0903  JNZ 0x00d8:0909
  00d8:0905  CMP AX,word ptr ES:[SI + 0xb]
  00d8:0909  JBE 0x00d8:090e
  00d8:090b  JMP 0x00d8:09d9
  00d8:090e  LES BX,[BP + 0x4]
  00d8:0911  PUSH ES
  00d8:0912  PUSH BX
  00d8:0913  LES BX,[BP + -0x4]
  00d8:0916  PUSH word ptr ES:[BX + 0x11]
  00d8:091a  PUSH word ptr ES:[BX + 0xf]
  00d8:091e  CALL 0x00d8:0816
  00d8:0921  MOV word ptr [BP + -0x12],AX
  00d8:0924  CMP AX,0x2
  00d8:0927  JZ 0x00d8:092c
  00d8:0929  JMP 0x00d8:09ba
  00d8:092c  MOV CX,0x20
  00d8:092f  MOV word ptr [BP + -0xe],CX
  00d8:0932  LES BX,[BP + 0x4]
  00d8:0935  MOV AX,word ptr ES:[BX + 0x1a]
  00d8:0939  MUL CX
  00d8:093b  LES BX,[BP + -0x4]
  00d8:093e  MOV DX,word ptr ES:[BX + 0x13]
  00d8:0942  MOV DI,word ptr ES:[BX + 0x15]
  00d8:0946  MOV SI,AX
  00d8:0948  LES BX,[BP + -0x8]
  00d8:094b  MOV word ptr ES:[BX + SI + 0x10],DX
  00d8:094f  MOV word ptr ES:[BX + SI + 0x12],DI
  00d8:0953  LES BX,[BP + 0x4]
  00d8:0956  MOV AX,word ptr ES:[BX + 0x1c]
  00d8:095a  MOV DX,word ptr ES:[BX + 0x1e]
  00d8:095e  MOV word ptr [BP + -0xc],AX
  00d8:0961  MOV word ptr [BP + -0xa],DX
  00d8:0964  LES BX,ES:[BX]
  00d8:0967  PUSH ES
  00d8:0968  PUSH BX
  00d8:0969  LES BX,[BP + -0x4]
  00d8:096c  PUSH word ptr ES:[BX + 0x2]
  00d8:0970  PUSH word ptr ES:[BX]
  00d8:0973  LEA AX,[BP + -0xc]
  00d8:0976  PUSH SS
  00d8:0977  PUSH AX
  00d8:0978  MOV AX,CX
  00d8:097a  LES BX,[BP + 0x4]
  00d8:097d  MUL word ptr ES:[BX + 0x1a]
  00d8:0981  LES BX,[BP + -0x8]
  00d8:0984  MOV SI,AX
  00d8:0986  LEA AX,[BX + SI]
  00d8:0988  PUSH ES
  00d8:0989  PUSH AX
  00d8:098a  LEA AX,[BP + -0xe]
  00d8:098d  PUSH SS
  00d8:098e  PUSH AX
  00d8:098f  CALLF 0x01f3:0048
  00d8:0994  MOV word ptr [BP + -0x10],AX
  00d8:0997  CMP AX,0x2
  00d8:099a  JZ 0x00d8:099f
  00d8:099c  JMP 0x00d8:0a73
  00d8:099f  LES BX,[BP + 0x4]
  00d8:09a2  MOV AX,word ptr ES:[BX + 0x1a]
  00d8:09a6  MOV CX,0x20
  00d8:09a9  MUL CX
  00d8:09ab  LES BX,[BP + -0x8]
  00d8:09ae  MOV SI,AX
  00d8:09b0  MOV AX,word ptr ES:[BX + SI + 0x14]
  00d8:09b4  INC AX
  00d8:09b5  MOV word ptr [BP + -0xe],AX
  00d8:09b8  JMP 0x00d8:09c2
  00d8:09ba  MOV AX,word ptr [BP + -0x12]
  00d8:09bd  CMP AX,0xfeeb
  00d8:09c0  JNZ 0x00d8:0a3f
  00d8:09c2  LES BX,[BP + 0x4]
  00d8:09c5  PUSH ES
  00d8:09c6  PUSH BX
  00d8:09c7  CALLF 0x00dc:009a
  00d8:09cc  MOV word ptr [BP + -0x10],AX
  00d8:09cf  CMP AX,0x2
  00d8:09d2  JNZ 0x00d8:09d7
  00d8:09d4  JMP 0x00d8:08eb
  00d8:09d7  JMP 0x00d8:0a3f
  00d8:09d9  LES BX,[BP + 0x4]
  00d8:09dc  LEA AX,[BX + 0xe]
  00d8:09df  PUSH ES
  00d8:09e0  PUSH AX
  00d8:09e1  MOV AX,word ptr [BP + -0xe]
  00d8:09e4  MOV DX,0x0
  00d8:09e7  PUSH DX
  00d8:09e8  PUSH AX
  00d8:09e9  MOV AX,0x0
  00d8:09ec  PUSH AX
  00d8:09ed  CALLF 0x01fa:0087
  00d8:09f2  MOV word ptr [BP + -0x10],AX
  00d8:09f5  CMP AX,0x2
  00d8:09f8  JZ 0x00d8:09ff
  00d8:09fa  MOV AX,0xfee9
  00d8:09fd  JMP 0x00d8:09d7
  00d8:09ff  MOV AX,word ptr [BP + -0xe]
  00d8:0a02  MOV word ptr [BP + -0x14],AX
  00d8:0a05  LES BX,[BP + 0x4]
  00d8:0a08  LES BX,ES:[BX]
  00d8:0a0b  PUSH ES
  00d8:0a0c  PUSH BX
  00d8:0a0d  LES BX,[BP + -0x4]
  00d8:0a10  PUSH word ptr ES:[BX + 0x2]
  00d8:0a14  PUSH word ptr ES:[BX]
  00d8:0a17  LEA AX,[BX + 0xf]
  00d8:0a1a  PUSH ES
  00d8:0a1b  PUSH AX
  00d8:0a1c  LES BX,[BP + 0x4]
  00d8:0a1f  LES BX,ES:[BX + 0xe]
  00d8:0a23  PUSH ES
  00d8:0a24  PUSH BX
  00d8:0a25  LEA AX,[BP + -0x14]
  00d8:0a28  PUSH SS
  00d8:0a29  PUSH AX
  00d8:0a2a  LEA AX,[BP + -0x15]
  00d8:0a2d  PUSH SS
  00d8:0a2e  PUSH AX
  00d8:0a2f  CALLF 0x01f3:003f
  00d8:0a34  MOV word ptr [BP + -0x10],AX
  00d8:0a37  CMP AX,0x2
  00d8:0a3a  JZ 0x00d8:0a41
  00d8:0a3c  MOV AX,0xfefe
  00d8:0a3f  JMP 0x00d8:0aa6
  00d8:0a41  LES BX,[BP + 0x4]
  00d8:0a44  LES BX,ES:[BX]
  00d8:0a47  PUSH ES
  00d8:0a48  PUSH BX
  00d8:0a49  LES BX,[BP + -0x4]
  00d8:0a4c  PUSH word ptr ES:[BX + 0x2]
  00d8:0a50  PUSH word ptr ES:[BX]
  00d8:0a53  LEA AX,[BX + 0x13]
  00d8:0a56  PUSH ES
  00d8:0a57  PUSH AX
  00d8:0a58  LES BX,[BP + 0x4]
  00d8:0a5b  LES BX,ES:[BX + 0xe]
  00d8:0a5f  PUSH ES
  00d8:0a60  PUSH BX
  00d8:0a61  LEA AX,[BP + -0x14]
  00d8:0a64  PUSH SS
  00d8:0a65  PUSH AX
  00d8:0a66  CALLF 0x01f3:0048
  00d8:0a6b  MOV word ptr [BP + -0x10],AX
  00d8:0a6e  CMP AX,0x2
  00d8:0a71  JZ 0x00d8:0a78
  00d8:0a73  MOV AX,0xfefd
  00d8:0a76  JMP 0x00d8:0aa6
  00d8:0a78  LES BX,[BP + 0x4]
  00d8:0a7b  LES BX,ES:[BX + 0xe]
  00d8:0a7f  PUSH ES
  00d8:0a80  PUSH BX
  00d8:0a81  CALLF 0x01fa:0090
  00d8:0a86  MOV word ptr [BP + -0x10],AX
  00d8:0a89  CMP AX,0x2
  00d8:0a8c  JZ 0x00d8:0a93
  00d8:0a8e  MOV AX,0xfee8
  00d8:0a91  JMP 0x00d8:0aa6
  00d8:0a93  MOV AX,0x0
  00d8:0a96  MOV DX,AX
  00d8:0a98  LES BX,[BP + 0x4]
  00d8:0a9b  MOV word ptr ES:[BX + 0xe],AX
  00d8:0a9f  MOV word ptr ES:[BX + 0x10],DX
  00d8:0aa3  MOV AX,0x2
  00d8:0aa6  MOV SP,BP
  00d8:0aa8  POP BP
  00d8:0aa9  RET 0x4

LBUUT1_0aac:
  00d8:0aac  PUSH DS
  00d8:0aad  MOV DS,word ptr CS:[0x0]
  00d8:0ab2  PUSH BP
  00d8:0ab3  MOV BP,SP
  00d8:0ab5  CMP byte ptr [BP + 0xe],0x0
  00d8:0ab9  JNZ 0x00d8:0ac1
  00d8:0abb  MOV AX,0xfeeb
  00d8:0abe  JMP 0x00d8:0c75
  00d8:0ac1  LES BX,[BP + 0x14]
  00d8:0ac4  LEA AX,[BX + 0x20]
  00d8:0ac7  MOV [0x0],AX
  00d8:0aca  MOV word ptr [0x2],ES
  00d8:0ace  LES BX,[BP + 0x14]
  00d8:0ad1  LES AX,ES:[BX + 0x12]
  00d8:0ad5  MOV [0x4],AX
  00d8:0ad8  MOV word ptr [0x6],ES
  00d8:0adc  LES BX,[BP + 0x14]
  00d8:0adf  MOV byte ptr ES:[BX + 0x18],0x0
  00d8:0ae4  LES BX,[BP + 0x14]
  00d8:0ae7  PUSH ES
  00d8:0ae8  PUSH BX
  00d8:0ae9  CALLF 0x00d8:0034
  00d8:0aee  MOV [0x14],AX
  00d8:0af1  CMP AX,0x2
  00d8:0af4  JNZ 0x00d8:0abe
  00d8:0af6  LES BX,[BP + 0x14]
  00d8:0af9  PUSH ES
  00d8:0afa  PUSH BX
  00d8:0afb  CALLF 0x00dc:0002
  00d8:0b00  MOV [0x14],AX
  00d8:0b03  CMP AX,0x2
  00d8:0b06  JNZ 0x00d8:0abe
  00d8:0b08  LES BX,[BP + 0x14]
  00d8:0b0b  PUSH ES
  00d8:0b0c  PUSH BX
  00d8:0b0d  LES BX,[BP + 0x10]
  00d8:0b10  PUSH ES
  00d8:0b11  PUSH BX
  00d8:0b12  PUSH word ptr [BP + 0xe]
  00d8:0b15  CALLF 0x00dc:0170
  00d8:0b1a  MOV [0x14],AX
  00d8:0b1d  CMP AX,0x2
  00d8:0b20  JNZ 0x00d8:0abe
  00d8:0b22  LES BX,[BP + 0x14]
  00d8:0b25  MOV AX,word ptr ES:[BX + 0x1a]
  00d8:0b29  MOV CX,0x20
  00d8:0b2c  MUL CX
  00d8:0b2e  MOV SI,AX
  00d8:0b30  LES BX,[0x4]
  00d8:0b34  TEST byte ptr ES:[BX + SI + 0x1a],0x1
  00d8:0b39  JNZ 0x00d8:0b3e
  00d8:0b3b  JMP 0x00d8:0c72
  00d8:0b3e  LES BX,[BP + 0x14]
  00d8:0b41  MOV AX,word ptr ES:[BX + 0x1a]
  00d8:0b45  MOV CX,0x20
  00d8:0b48  MUL CX
  00d8:0b4a  LES BX,[0x4]
  00d8:0b4e  MOV SI,AX
  00d8:0b50  MOV AX,word ptr ES:[BX + SI + 0x10]
  00d8:0b54  MOV DX,word ptr ES:[BX + SI + 0x12]
  00d8:0b58  MOV [0x8],AX
  00d8:0b5b  MOV word ptr [0xa],DX
  00d8:0b5f  LES BX,[BP + 0x14]
  00d8:0b62  PUSH ES
  00d8:0b63  PUSH BX
  00d8:0b64  CALLF 0x00dc:0002
  00d8:0b69  JMP 0x00d8:0c65
  00d8:0b6c  LES BX,[BP + 0x14]
  00d8:0b6f  MOV AX,word ptr ES:[BX + 0x1c]
  00d8:0b73  MOV DX,word ptr ES:[BX + 0x1e]
  00d8:0b77  ADD AX,0x20
  00d8:0b7a  ADC DX,0x0
  00d8:0b7d  LES SI,[0x0]
  00d8:0b81  CMP DX,word ptr ES:[SI + 0xd]
  00d8:0b85  JNZ 0x00d8:0b8b
  00d8:0b87  CMP AX,word ptr ES:[SI + 0xb]
  00d8:0b8b  JBE 0x00d8:0b90
  00d8:0b8d  JMP 0x00d8:0c72
  00d8:0b90  LES BX,[BP + 0x14]
  00d8:0b93  PUSH ES
  00d8:0b94  PUSH BX
  00d8:0b95  PUSH word ptr [0xa]
  00d8:0b99  PUSH word ptr [0x8]
  00d8:0b9d  CALL 0x00d8:0816
  00d8:0ba0  MOV [0x14],AX
  00d8:0ba3  CMP AX,0xfeeb
  00d8:0ba6  JZ 0x00d8:0bb0
  00d8:0ba8  CMP AX,0x2
  00d8:0bab  JZ 0x00d8:0bb0
  00d8:0bad  JMP 0x00d8:0c75
  00d8:0bb0  CMP word ptr [0x14],0x2
  00d8:0bb5  JNZ 0x00d8:0bce
  00d8:0bb7  LES BX,[BP + 0x14]
  00d8:0bba  MOV AX,word ptr ES:[BX + 0x1a]
  00d8:0bbe  MOV CX,0x20
  00d8:0bc1  MUL CX
  00d8:0bc3  MOV SI,AX
  00d8:0bc5  LES BX,[0x4]
  00d8:0bc9  TEST byte ptr ES:[BX + SI + 0x1a],0x1
  00d8:0bce  JZ 0x00d8:0bd3
  00d8:0bd0  JMP 0x00d8:0c5b
  00d8:0bd3  MOV word ptr [0x10],CX
  00d8:0bd7  LES SI,[BP + 0x14]
  00d8:0bda  MOV AX,word ptr ES:[SI + 0x1a]
  00d8:0bde  MUL CX
  00d8:0be0  MOV SI,AX
  00d8:0be2  MOV AX,word ptr [BP + 0xa]
  00d8:0be5  MOV DX,word ptr [BP + 0xc]
  00d8:0be8  LES BX,[0x4]
  00d8:0bec  MOV word ptr ES:[BX + SI + 0x10],AX
  00d8:0bf0  MOV word ptr ES:[BX + SI + 0x12],DX
  00d8:0bf4  LES BX,[BP + 0x14]
  00d8:0bf7  MOV AX,word ptr ES:[BX + 0x1a]
  00d8:0bfb  MUL CX
  00d8:0bfd  MOV SI,AX
  00d8:0bff  MOV AX,word ptr [BP + 0x8]
  00d8:0c02  LES BX,[0x4]
  00d8:0c06  MOV word ptr ES:[BX + SI + 0x14],AX
  00d8:0c0a  LES BX,[BP + 0x14]
  00d8:0c0d  MOV AX,word ptr ES:[BX + 0x1c]
  00d8:0c11  MOV DX,word ptr ES:[BX + 0x1e]
  00d8:0c15  MOV [0xc],AX
  00d8:0c18  MOV word ptr [0xe],DX
  00d8:0c1c  LES BX,ES:[BX]
  00d8:0c1f  PUSH ES
  00d8:0c20  PUSH BX
  00d8:0c21  LES BX,[0x0]
  00d8:0c25  PUSH word ptr ES:[BX + 0x2]
  00d8:0c29  PUSH word ptr ES:[BX]
  00d8:0c2c  MOV AX,0xc
  00d8:0c2f  PUSH DS
  00d8:0c30  PUSH AX
  00d8:0c31  MOV AX,CX
  00d8:0c33  LES BX,[BP + 0x14]
  00d8:0c36  MUL word ptr ES:[BX + 0x1a]
  00d8:0c3a  LES BX,[0x4]
  00d8:0c3e  MOV SI,AX
  00d8:0c40  LEA AX,[BX + SI]
  00d8:0c42  PUSH ES
  00d8:0c43  PUSH AX
  00d8:0c44  MOV AX,0x10
  00d8:0c47  PUSH DS
  00d8:0c48  PUSH AX
  00d8:0c49  CALLF 0x01f3:0048
  00d8:0c4e  MOV [0x14],AX
  00d8:0c51  CMP AX,0x2
  00d8:0c54  JZ 0x00d8:0c5b
  00d8:0c56  MOV AX,0xfefd
  00d8:0c59  JMP 0x00d8:0c75
  00d8:0c5b  LES BX,[BP + 0x14]
  00d8:0c5e  PUSH ES
  00d8:0c5f  PUSH BX
  00d8:0c60  CALLF 0x00dc:009a
  00d8:0c65  MOV [0x14],AX
  00d8:0c68  CMP AX,0x2
  00d8:0c6b  JNZ 0x00d8:0c70
  00d8:0c6d  JMP 0x00d8:0b6c
  00d8:0c70  JMP 0x00d8:0c75
  00d8:0c72  MOV AX,0x2
  00d8:0c75  POP BP
  00d8:0c76  POP DS
  00d8:0c77  RETF 0x10

LBUUT1_0c7a:
  00d8:0c7a  PUSH DS
  00d8:0c7b  MOV DS,word ptr CS:[0x0]
  00d8:0c80  PUSH BP
  00d8:0c81  MOV BP,SP
  00d8:0c83  SUB SP,0x14
  00d8:0c86  CMP byte ptr [BP + 0x10],0x0
  00d8:0c8a  JNZ 0x00d8:0c92
  00d8:0c8c  MOV AX,0xfeeb
  00d8:0c8f  JMP 0x00d8:0eab
  00d8:0c92  LES BX,[BP + 0x16]
  00d8:0c95  LEA AX,[BX + 0x20]
  00d8:0c98  MOV word ptr [BP + -0x4],AX
  00d8:0c9b  MOV word ptr [BP + -0x2],ES
  00d8:0c9e  LES BX,[BP + 0x16]
  00d8:0ca1  LES AX,ES:[BX + 0x12]
  00d8:0ca5  MOV word ptr [BP + -0x8],AX
  00d8:0ca8  MOV word ptr [BP + -0x6],ES
  00d8:0cab  LES BX,[BP + 0x16]
  00d8:0cae  MOV byte ptr ES:[BX + 0x18],0x0
  00d8:0cb3  LES BX,[BP + 0x16]
  00d8:0cb6  PUSH ES
  00d8:0cb7  PUSH BX
  00d8:0cb8  CALLF 0x00d8:0034
  00d8:0cbd  MOV word ptr [BP + -0x10],AX
  00d8:0cc0  CMP AX,0x2
  00d8:0cc3  JNZ 0x00d8:0c8f
  00d8:0cc5  PUSH word ptr [BP + 0x1a]
  00d8:0cc8  LES BX,[BP + 0x16]
  00d8:0ccb  PUSH ES
  00d8:0ccc  PUSH BX
  00d8:0ccd  LES BX,[BP + 0x12]
  00d8:0cd0  PUSH ES
  00d8:0cd1  PUSH BX
  00d8:0cd2  PUSH word ptr [BP + 0x10]
  00d8:0cd5  CALLF 0x00d8:01e7
  00d8:0cda  MOV word ptr [BP + -0x10],AX
  00d8:0cdd  CMP AX,0x2
  00d8:0ce0  JZ 0x00d8:0ce7
  00d8:0ce2  CMP AX,0xfeeb
  00d8:0ce5  JMP 0x00d8:0d15
  00d8:0ce7  LES BX,[BP + -0x4]
  00d8:0cea  MOV AL,byte ptr ES:[BX + 0x8]
  00d8:0cee  MOV AH,0x0
  00d8:0cf0  MOV DX,0x0
  00d8:0cf3  ADD AX,word ptr ES:[BX + 0xb]
  00d8:0cf7  ADC DX,word ptr ES:[BX + 0xd]
  00d8:0cfb  CMP DX,word ptr ES:[BX + 0x11]
  00d8:0cff  JNZ 0x00d8:0d05
  00d8:0d01  CMP AX,word ptr ES:[BX + 0xf]
  00d8:0d05  JBE 0x00d8:0d1a
  00d8:0d07  LES BX,[BP + 0x16]
  00d8:0d0a  PUSH ES
  00d8:0d0b  PUSH BX
  00d8:0d0c  CALL 0x00d8:08aa
  00d8:0d0f  MOV word ptr [BP + -0x10],AX
  00d8:0d12  CMP AX,0x2
  00d8:0d15  JZ 0x00d8:0ce7
  00d8:0d17  JMP 0x00d8:0eab
  00d8:0d1a  MOV AX,0x0
  00d8:0d1d  MOV word ptr [BP + -0x12],AX
  00d8:0d20  MOV CX,0x20
  00d8:0d23  MUL CX
  00d8:0d25  LES BX,[BP + -0x8]
  00d8:0d28  MOV SI,AX
  00d8:0d2a  LEA DI,[BX + SI]
  00d8:0d2c  MOV AL,0x0
  00d8:0d2e  CLD
  00d8:0d2f  STOSB.REP ES:DI
  00d8:0d31  MOV AX,word ptr [BP + -0x12]
  00d8:0d34  MOV CX,0x20
  00d8:0d37  MUL CX
  00d8:0d39  LES BX,[BP + -0x4]
  00d8:0d3c  MOV DX,word ptr ES:[BX + 0x13]
  00d8:0d40  MOV DI,word ptr ES:[BX + 0x15]
  00d8:0d44  MOV SI,AX
  00d8:0d46  LES BX,[BP + -0x8]
  00d8:0d49  MOV word ptr ES:[BX + SI + 0x10],DX
  00d8:0d4d  MOV word ptr ES:[BX + SI + 0x12],DI
  00d8:0d51  MOV AX,word ptr [BP + -0x12]
  00d8:0d54  MUL CX
  00d8:0d56  MOV SI,AX
  00d8:0d58  MOV AL,byte ptr [BP + 0x10]
  00d8:0d5b  LES BX,[BP + -0x8]
  00d8:0d5e  MOV byte ptr ES:[BX + SI],AL
  00d8:0d61  MOV AX,word ptr [BP + -0x12]
  00d8:0d64  MUL CX
  00d8:0d66  LES BX,[BP + -0x8]
  00d8:0d69  MOV SI,AX
  00d8:0d6b  LEA DI,[BX + SI + 0x1]
  00d8:0d6e  PUSH ES
  00d8:0d6f  LES SI,[BP + 0x12]
  00d8:0d72  MOV CL,byte ptr [BP + 0x10]
  00d8:0d75  MOV CH,0x0
  00d8:0d77  PUSH DS
  00d8:0d78  PUSH ES
  00d8:0d79  MOV ES,word ptr [BP + -0x16]
  00d8:0d7c  POP DS
  00d8:0d7d  CLD
  00d8:0d7e  MOVSB.REP ES:DI,SI
  00d8:0d80  POP DS
  00d8:0d81  POP CX
  00d8:0d82  MOV AX,word ptr [BP + -0x12]
  00d8:0d85  MOV CX,0x20
  00d8:0d88  MUL CX
  00d8:0d8a  MOV SI,AX
  00d8:0d8c  MOV AX,0x0
  00d8:0d8f  LES BX,[BP + -0x8]
  00d8:0d92  MOV word ptr ES:[BX + SI + 0x16],AX
  00d8:0d96  MOV AX,word ptr [BP + -0x12]
  00d8:0d99  MUL CX
  00d8:0d9b  MOV SI,AX
  00d8:0d9d  MOV AX,0x0
  00d8:0da0  LES BX,[BP + -0x8]
  00d8:0da3  MOV word ptr ES:[BX + SI + 0x18],AX
  00d8:0da7  MOV AX,word ptr [BP + -0x12]
  00d8:0daa  MUL CX
  00d8:0dac  MOV SI,AX
  00d8:0dae  LES BX,[BP + -0x8]
  00d8:0db1  MOV byte ptr ES:[BX + SI + 0x1a],0x0
  00d8:0db6  MOV AX,word ptr [BP + -0x12]
  00d8:0db9  MUL CX
  00d8:0dbb  MOV SI,AX
  00d8:0dbd  MOV AX,word ptr [BP + 0xa]
  00d8:0dc0  LES BX,[BP + -0x8]
  00d8:0dc3  MOV word ptr ES:[BX + SI + 0x14],AX
  00d8:0dc7  MOV word ptr [BP + -0xe],CX
  00d8:0dca  LES BX,[BP + 0x16]
  00d8:0dcd  LES BX,ES:[BX]
  00d8:0dd0  PUSH ES
  00d8:0dd1  PUSH BX
  00d8:0dd2  LES BX,[BP + -0x4]
  00d8:0dd5  PUSH word ptr ES:[BX + 0x2]
  00d8:0dd9  PUSH word ptr ES:[BX]
  00d8:0ddc  LEA AX,[BX + 0xb]
  00d8:0ddf  PUSH ES
  00d8:0de0  PUSH AX
  00d8:0de1  LES BX,[BP + 0x16]
  00d8:0de4  LES BX,ES:[BX + 0x12]
  00d8:0de8  PUSH ES
  00d8:0de9  PUSH BX
  00d8:0dea  LEA AX,[BP + -0xe]
  00d8:0ded  PUSH SS
  00d8:0dee  PUSH AX
  00d8:0def  CALLF 0x01f3:0048
  00d8:0df4  MOV word ptr [BP + -0x10],AX
  00d8:0df7  CMP AX,0x2
  00d8:0dfa  JNZ 0x00d8:0e62
  00d8:0dfc  MOV AL,0x1
  00d8:0dfe  MOV byte ptr [BP + -0x13],AL
  00d8:0e01  MOV AH,0x0
  00d8:0e03  MOV word ptr [BP + -0xe],AX
  00d8:0e06  LES BX,[BP + 0x16]
  00d8:0e09  LES BX,ES:[BX]
  00d8:0e0c  PUSH ES
  00d8:0e0d  PUSH BX
  00d8:0e0e  LES BX,[BP + -0x4]
  00d8:0e11  PUSH word ptr ES:[BX + 0x2]
  00d8:0e15  PUSH word ptr ES:[BX]
  00d8:0e18  LEA AX,[BX + 0x13]
  00d8:0e1b  PUSH ES
  00d8:0e1c  PUSH AX
  00d8:0e1d  LEA AX,[BP + -0x13]
  00d8:0e20  PUSH SS
  00d8:0e21  PUSH AX
  00d8:0e22  LEA AX,[BP + -0xe]
  00d8:0e25  PUSH SS
  00d8:0e26  PUSH AX
  00d8:0e27  CALLF 0x01f3:0048
  00d8:0e2c  MOV word ptr [BP + -0x10],AX
  00d8:0e2f  CMP AX,0x2
  00d8:0e32  JNZ 0x00d8:0e62
  00d8:0e34  LES BX,[BP + 0x16]
  00d8:0e37  LES BX,ES:[BX]
  00d8:0e3a  PUSH ES
  00d8:0e3b  PUSH BX
  00d8:0e3c  LES BX,[BP + -0x4]
  00d8:0e3f  PUSH word ptr ES:[BX + 0x2]
  00d8:0e43  PUSH word ptr ES:[BX]
  00d8:0e46  LEA AX,[BX + 0x13]
  00d8:0e49  PUSH ES
  00d8:0e4a  PUSH AX
  00d8:0e4b  LES BX,[BP + 0xc]
  00d8:0e4e  PUSH ES
  00d8:0e4f  PUSH BX
  00d8:0e50  LEA AX,[BP + 0xa]
  00d8:0e53  PUSH SS
  00d8:0e54  PUSH AX
  00d8:0e55  CALLF 0x01f3:0048
  00d8:0e5a  MOV word ptr [BP + -0x10],AX
  00d8:0e5d  CMP AX,0x2
  00d8:0e60  JZ 0x00d8:0e67
  00d8:0e62  MOV AX,0xfefd
  00d8:0e65  JMP 0x00d8:0eab
  00d8:0e67  LES BX,[BP + -0x4]
  00d8:0e6a  INC word ptr ES:[BX + 0x9]
  00d8:0e6e  CMP byte ptr [BP + 0x1a],0x1
  00d8:0e72  JNZ 0x00d8:0ea8
  00d8:0e74  CMP byte ptr [BP + 0x8],0xff
  00d8:0e78  JNZ 0x00d8:0ea8
  00d8:0e7a  LES BX,[BP + 0x16]
  00d8:0e7d  PUSH ES
  00d8:0e7e  PUSH BX
  00d8:0e7f  LES BX,[BP + 0x12]
  00d8:0e82  PUSH ES
  00d8:0e83  PUSH BX
  00d8:0e84  PUSH word ptr [BP + 0x10]
  00d8:0e87  MOV AX,word ptr [BP + -0x12]
  00d8:0e8a  MOV CX,0x20
  00d8:0e8d  MUL CX
  00d8:0e8f  MOV SI,AX
  00d8:0e91  LES BX,[BP + -0x8]
  00d8:0e94  PUSH word ptr ES:[BX + SI + 0x12]
  00d8:0e98  PUSH word ptr ES:[BX + SI + 0x10]
  00d8:0e9c  PUSH word ptr ES:[BX + SI + 0x14]
  00d8:0ea0  CALLF 0x00d8:0aac
  00d8:0ea5  MOV word ptr [BP + -0x10],AX
  00d8:0ea8  MOV AX,word ptr [BP + -0x10]
  00d8:0eab  MOV SP,BP
  00d8:0ead  POP BP
  00d8:0eae  POP DS
  00d8:0eaf  RETF 0x14
