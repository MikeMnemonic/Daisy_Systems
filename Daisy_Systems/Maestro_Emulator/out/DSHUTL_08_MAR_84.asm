
DSHUTL_08_MAR_84_0144:
  00c5:0144  PUSH DS
  00c5:0145  MOV DS,word ptr CS:[0x0]
  00c5:014a  PUSH BP
  00c5:014b  MOV BP,SP
  00c5:014d  SUB SP,0x20
  00c5:0151  CMP word ptr [BP + 0x8],0x0
  00c5:0155  JZ 0x00c5:015a
  00c5:0157  JMP 0x00c5:0161
  00c5:015a  MOV SP,BP
  00c5:015c  POP BP
  00c5:015d  POP DS
  00c5:015e  RETF 0xe
  00c5:0161  LES BX,[BP + 0x12]
  00c5:0164  PUSH ES
  00c5:0165  PUSH BX
  00c5:0166  LES BX,[BP + 0xe]
  00c5:0169  PUSH ES
  00c5:016a  PUSH BX
  00c5:016b  LEA AX,[BP + -0x1a]
  00c5:016e  PUSH SS
  00c5:016f  PUSH AX
  00c5:0170  CALLF 0x00c5:04f7
  00c5:0175  CMP AX,0xffff
  00c5:0179  JLE 0x00c5:017e
  00c5:017b  JMP 0x00c5:0185
  00c5:017e  MOV SP,BP
  00c5:0180  POP BP
  00c5:0181  POP DS
  00c5:0182  RETF 0xe
  00c5:0185  LES AX,[BP + 0xa]
  00c5:0188  MOV word ptr [BP + -0x4],AX
  00c5:018b  MOV word ptr [BP + -0x2],ES
  00c5:018e  MOV word ptr [BP + -0x12],0x0
  00c5:0193  MOV AX,word ptr [BP + 0x8]
  00c5:0196  DEC AX
  00c5:0197  CMP AX,word ptr [BP + -0x12]
  00c5:019a  JNC 0x00c5:019f
  00c5:019c  JMP 0x00c5:035e
  00c5:019f  LES BX,[BP + -0x4]
  00c5:01a2  MOV AX,word ptr ES:[BX]
  00c5:01a5  CMP AX,word ptr [BP + -0x16]
  00c5:01a8  MOV AL,0xff
  00c5:01aa  JNC 0x00c5:01ad
  00c5:01ac  INC AX
  00c5:01ad  LES BX,[BP + -0x4]
  00c5:01b0  MOV CX,word ptr ES:[BX + 0x4]
  00c5:01b4  CMP CX,word ptr [BP + -0x1a]
  00c5:01b7  MOV CL,0xff
  00c5:01b9  JBE 0x00c5:01bc
  00c5:01bb  INC CX
  00c5:01bc  OR AL,CL
  00c5:01be  LES BX,[BP + -0x4]
  00c5:01c1  MOV CX,word ptr ES:[BX + 0x2]
  00c5:01c5  CMP CX,word ptr [BP + -0x14]
  00c5:01c8  MOV CL,0xff
  00c5:01ca  JNC 0x00c5:01cd
  00c5:01cc  INC CX
  00c5:01cd  OR AL,CL
  00c5:01cf  LES BX,[BP + -0x4]
  00c5:01d2  MOV CX,word ptr ES:[BX + 0x6]
  00c5:01d6  CMP CX,word ptr [BP + -0x18]
  00c5:01d9  MOV CL,0xff
  00c5:01db  JBE 0x00c5:01de
  00c5:01dd  INC CX
  00c5:01de  OR AL,CL
  00c5:01e0  RCR AL,0x1
  00c5:01e2  JC 0x00c5:01e7
  00c5:01e4  JMP 0x00c5:01ea
  00c5:01e7  JMP 0x00c5:033e
  00c5:01ea  LES BX,[BP + -0x4]
  00c5:01ed  MOV AX,word ptr ES:[BX]
  00c5:01f0  MOV word ptr [BP + -0x6],AX
  00c5:01f3  CMP AX,word ptr [BP + -0x1a]
  00c5:01f6  JC 0x00c5:01fb
  00c5:01f8  JMP 0x00c5:0201
  00c5:01fb  MOV AX,word ptr [BP + -0x1a]
  00c5:01fe  MOV word ptr [BP + -0x6],AX
  00c5:0201  LES BX,[BP + -0x4]
  00c5:0204  MOV AX,word ptr ES:[BX + 0x4]
  00c5:0208  MOV word ptr [BP + -0xa],AX
  00c5:020b  CMP AX,word ptr [BP + -0x16]
  00c5:020e  JA 0x00c5:0213
  00c5:0210  JMP 0x00c5:0219
  00c5:0213  MOV AX,word ptr [BP + -0x16]
  00c5:0216  MOV word ptr [BP + -0xa],AX
  00c5:0219  LES BX,[BP + -0x4]
  00c5:021c  MOV AX,word ptr ES:[BX + 0x2]
  00c5:0220  MOV word ptr [BP + -0x8],AX
  00c5:0223  CMP AX,word ptr [BP + -0x18]
  00c5:0226  JC 0x00c5:022b
  00c5:0228  JMP 0x00c5:0231
  00c5:022b  MOV AX,word ptr [BP + -0x18]
  00c5:022e  MOV word ptr [BP + -0x8],AX
  00c5:0231  LES BX,[BP + -0x4]
  00c5:0234  MOV AX,word ptr ES:[BX + 0x6]
  00c5:0238  MOV word ptr [BP + -0xc],AX
  00c5:023b  CMP AX,word ptr [BP + -0x14]
  00c5:023e  JA 0x00c5:0243
  00c5:0240  JMP 0x00c5:0249
  00c5:0243  MOV AX,word ptr [BP + -0x14]
  00c5:0246  MOV word ptr [BP + -0xc],AX
  00c5:0249  LES BX,[BP + 0x12]
  00c5:024c  CMP word ptr ES:[BX + 0x18],0x1
  00c5:0252  JNZ 0x00c5:0257
  00c5:0254  JMP 0x00c5:02d2
  00c5:0257  MOV AX,word ptr [BP + -0x6]
  00c5:025a  LES BX,[BP + 0x12]
  00c5:025d  SUB AX,word ptr ES:[BX + 0x22]
  00c5:0261  LES BX,[BP + 0x12]
  00c5:0264  XOR DX,DX
  00c5:0266  DIV word ptr ES:[BX + 0x18]
  00c5:026a  MOV word ptr [BP + -0x6],AX
  00c5:026d  MOV AX,word ptr [BP + -0xa]
  00c5:0270  LES BX,[BP + 0x12]
  00c5:0273  SUB AX,word ptr ES:[BX + 0x22]
  00c5:0277  LES BX,[BP + 0x12]
  00c5:027a  XOR DX,DX
  00c5:027c  DIV word ptr ES:[BX + 0x18]
  00c5:0280  SUB AX,word ptr [BP + -0x6]
  00c5:0283  MOV word ptr [BP + -0x10],AX
  00c5:0286  MOV AX,word ptr [BP + -0x8]
  00c5:0289  LES BX,[BP + 0x12]
  00c5:028c  SUB AX,word ptr ES:[BX + 0x24]
  00c5:0290  LES BX,[BP + 0x12]
  00c5:0293  XOR DX,DX
  00c5:0295  DIV word ptr ES:[BX + 0x18]
  00c5:0299  MOV word ptr [BP + -0x8],AX
  00c5:029c  MOV AX,word ptr [BP + -0xc]
  00c5:029f  LES BX,[BP + 0x12]
  00c5:02a2  SUB AX,word ptr ES:[BX + 0x24]
  00c5:02a6  LES BX,[BP + 0x12]
  00c5:02a9  XOR DX,DX
  00c5:02ab  DIV word ptr ES:[BX + 0x18]
  00c5:02af  SUB AX,word ptr [BP + -0x8]
  00c5:02b2  MOV word ptr [BP + -0xe],AX
  00c5:02b5  MOV AX,word ptr [BP + -0x6]
  00c5:02b8  LES BX,[BP + 0x12]
  00c5:02bb  ADD AX,word ptr ES:[BX + 0x2a]
  00c5:02bf  MOV word ptr [BP + -0x6],AX
  00c5:02c2  MOV AX,word ptr [BP + -0x8]
  00c5:02c5  LES BX,[BP + 0x12]
  00c5:02c8  ADD AX,word ptr ES:[BX + 0x2c]
  00c5:02cc  MOV word ptr [BP + -0x8],AX
  00c5:02cf  JMP 0x00c5:030c
  00c5:02d2  MOV AX,word ptr [BP + -0xa]
  00c5:02d5  SUB AX,word ptr [BP + -0x6]
  00c5:02d8  MOV word ptr [BP + -0x10],AX
  00c5:02db  MOV AX,word ptr [BP + -0xc]
  00c5:02de  SUB AX,word ptr [BP + -0x8]
  00c5:02e1  MOV word ptr [BP + -0xe],AX
  00c5:02e4  MOV AX,word ptr [BP + -0x6]
  00c5:02e7  LES BX,[BP + 0x12]
  00c5:02ea  SUB AX,word ptr ES:[BX + 0x22]
  00c5:02ee  LES BX,[BP + 0x12]
  00c5:02f1  ADD AX,word ptr ES:[BX + 0x2a]
  00c5:02f5  MOV word ptr [BP + -0x6],AX
  00c5:02f8  MOV AX,word ptr [BP + -0x8]
  00c5:02fb  LES BX,[BP + 0x12]
  00c5:02fe  SUB AX,word ptr ES:[BX + 0x24]
  00c5:0302  LES BX,[BP + 0x12]
  00c5:0305  ADD AX,word ptr ES:[BX + 0x2c]
  00c5:0309  MOV word ptr [BP + -0x8],AX
  00c5:030c  CMP word ptr [BP + -0x10],0x0
  00c5:0310  MOV AL,0xff
  00c5:0312  JNZ 0x00c5:0315
  00c5:0314  INC AX
  00c5:0315  CMP word ptr [BP + -0xe],0x0
  00c5:0319  MOV CL,0xff
  00c5:031b  JNZ 0x00c5:031e
  00c5:031d  INC CX
  00c5:031e  AND AL,CL
  00c5:0320  RCR AL,0x1
  00c5:0322  JC 0x00c5:0327
  00c5:0324  JMP 0x00c5:033e
  00c5:0327  PUSH word ptr [BP + -0x6]
  00c5:032a  PUSH word ptr [BP + -0x8]
  00c5:032d  MOV AL,0x1
  00c5:032f  PUSH AX
  00c5:0330  MOV AX,0x0
  00c5:0333  PUSH AX
  00c5:0334  LEA AX,[BP + -0x10]
  00c5:0337  PUSH SS
  00c5:0338  PUSH AX
  00c5:0339  CALLF 0x01f8:0009
  00c5:033e  LES BX,[BP + -0x4]
  00c5:0341  PUSH ES
  00c5:0342  PUSH BX
  00c5:0343  MOV AX,0x8
  00c5:0346  PUSH AX
  00c5:0347  CALLF 0x01e2:0002
  00c5:034c  MOV word ptr [BP + -0x4],BX
  00c5:034f  MOV word ptr [BP + -0x2],ES
  00c5:0352  MOV AX,word ptr [BP + -0x12]
  00c5:0355  INC AX
  00c5:0356  MOV word ptr [BP + -0x12],AX
  00c5:0359  JZ 0x00c5:035e
  00c5:035b  JMP 0x00c5:0193
  00c5:035e  MOV SP,BP
  00c5:0360  POP BP
  00c5:0361  POP DS
  00c5:0362  RETF 0xe

DSHUTL_08_MAR_84_0365:
  00c5:0365  PUSH DS
  00c5:0366  MOV DS,word ptr CS:[0x0]
  00c5:036b  PUSH BP
  00c5:036c  MOV BP,SP
  00c5:036e  SUB SP,0xa
  00c5:0372  MOV AL,byte ptr [BP + 0xc]
  00c5:0375  RCR AL,0x1
  00c5:0377  JC 0x00c5:037c
  00c5:0379  JMP 0x00c5:0397
  00c5:037c  MOV AX,word ptr [BP + 0x14]
  00c5:037f  MOV word ptr [BP + -0x2],AX
  00c5:0382  MOV AX,word ptr [BP + 0x12]
  00c5:0385  MOV word ptr [BP + -0x6],AX
  00c5:0388  MOV AX,word ptr [BP + 0x10]
  00c5:038b  MOV word ptr [BP + -0x4],AX
  00c5:038e  MOV AX,word ptr [BP + 0xe]
  00c5:0391  MOV word ptr [BP + -0x8],AX
  00c5:0394  JMP 0x00c5:03db
  00c5:0397  MOV AX,word ptr [BP + 0x14]
  00c5:039a  LES BX,[BP + 0x16]
  00c5:039d  XOR DX,DX
  00c5:039f  DIV word ptr ES:[BX + 0x3d]
  00c5:03a3  MOV word ptr [BP + -0x2],AX
  00c5:03a6  MOV AX,word ptr [BP + 0x12]
  00c5:03a9  LES BX,[BP + 0x16]
  00c5:03ac  XOR DX,DX
  00c5:03ae  DIV word ptr ES:[BX + 0x3d]
  00c5:03b2  MOV word ptr [BP + -0x6],AX
  00c5:03b5  MOV AX,word ptr [BP + 0x14]
  00c5:03b8  ADD AX,word ptr [BP + 0x10]
  00c5:03bb  DEC AX
  00c5:03bc  LES BX,[BP + 0x16]
  00c5:03bf  XOR DX,DX
  00c5:03c1  DIV word ptr ES:[BX + 0x3d]
  00c5:03c5  MOV word ptr [BP + -0x4],AX
  00c5:03c8  MOV AX,word ptr [BP + 0x12]
  00c5:03cb  ADD AX,word ptr [BP + 0xe]
  00c5:03ce  DEC AX
  00c5:03cf  LES BX,[BP + 0x16]
  00c5:03d2  XOR DX,DX
  00c5:03d4  DIV word ptr ES:[BX + 0x3d]
  00c5:03d8  MOV word ptr [BP + -0x8],AX
  00c5:03db  MOV byte ptr [BP + -0x9],0xff
  00c5:03df  LES BX,[BP + 0x16]
  00c5:03e2  MOV AX,word ptr ES:[BX + 0x4b]
  00c5:03e6  SUB AX,word ptr [BP + -0x4]
  00c5:03e9  MOV byte ptr [BP + -0xa],AL
  00c5:03ec  MOV AL,byte ptr [BP + -0x9]
  00c5:03ef  MOV CX,word ptr [BP + -0x2]
  00c5:03f2  SHL AL,CL
  00c5:03f4  MOV CL,byte ptr [BP + -0xa]
  00c5:03f7  SHL AL,CL
  00c5:03f9  MOV CL,byte ptr [BP + -0xa]
  00c5:03fc  SHR AL,CL
  00c5:03fe  LES BX,[BP + 0x8]
  00c5:0401  MOV byte ptr ES:[BX],AL
  00c5:0404  MOV byte ptr [BP + -0x9],0xff
  00c5:0408  LES BX,[BP + 0x16]
  00c5:040b  MOV AX,word ptr ES:[BX + 0x4d]
  00c5:040f  SUB AX,word ptr [BP + -0x8]
  00c5:0412  MOV byte ptr [BP + -0xa],AL
  00c5:0415  MOV AL,byte ptr [BP + -0x9]
  00c5:0418  MOV CX,word ptr [BP + -0x6]
  00c5:041b  SHL AL,CL
  00c5:041d  MOV CL,byte ptr [BP + -0xa]
  00c5:0420  SHL AL,CL
  00c5:0422  MOV CL,byte ptr [BP + -0xa]
  00c5:0425  SHR AL,CL
  00c5:0427  LES BX,[BP + 0x8]
  00c5:042a  MOV byte ptr ES:[BX + 0x1],AL
  00c5:042e  MOV SP,BP
  00c5:0430  POP BP
  00c5:0431  POP DS
  00c5:0432  RETF 0x12

DSHUTL_08_MAR_84_0435:
  00c5:0435  PUSH DS
  00c5:0436  MOV DS,word ptr CS:[0x0]
  00c5:043b  PUSH BP
  00c5:043c  MOV BP,SP
  00c5:043e  SUB SP,0x6
  00c5:0442  CMP word ptr [BP + 0xc],0x0
  00c5:0446  MOV AL,0xff
  00c5:0448  JZ 0x00c5:044b
  00c5:044a  INC AX
  00c5:044b  MOV DI,word ptr [BP + 0x10]
  00c5:044e  OR DI,word ptr [BP + 0xe]
  00c5:0451  MOV CL,0xff
  00c5:0453  JZ 0x00c5:0456
  00c5:0455  INC CX
  00c5:0456  OR AL,CL
  00c5:0458  MOV DI,word ptr [BP + 0xa]
  00c5:045b  OR DI,word ptr [BP + 0x8]
  00c5:045e  MOV CL,0xff
  00c5:0460  JZ 0x00c5:0463
  00c5:0462  INC CX
  00c5:0463  OR AL,CL
  00c5:0465  RCR AL,0x1
  00c5:0467  JC 0x00c5:046c
  00c5:0469  JMP 0x00c5:0473
  00c5:046c  MOV SP,BP
  00c5:046e  POP BP
  00c5:046f  POP DS
  00c5:0470  RETF 0xe
  00c5:0473  MOV word ptr [BP + -0x6],0x0
  00c5:0478  MOV AX,word ptr [BP + 0xc]
  00c5:047b  DEC AX
  00c5:047c  CMP AX,word ptr [BP + -0x6]
  00c5:047f  JNC 0x00c5:0484
  00c5:0481  JMP 0x00c5:04f0
  00c5:0484  MOV SI,word ptr [BP + -0x6]
  00c5:0487  SHL SI,0x1
  00c5:0489  SHL SI,0x1
  00c5:048b  LES BX,[BP + 0xe]
  00c5:048e  LES AX,ES:[BX + SI]
  00c5:0491  MOV word ptr [BP + -0x4],AX
  00c5:0494  MOV word ptr [BP + -0x2],ES
  00c5:0497  MOV AX,word ptr [BP + -0x2]
  00c5:049a  OR AX,word ptr [BP + -0x4]
  00c5:049d  JNZ 0x00c5:04a2
  00c5:049f  JMP 0x00c5:04d0
  00c5:04a2  LES BX,[BP + 0x12]
  00c5:04a5  PUSH ES
  00c5:04a6  PUSH BX
  00c5:04a7  LES BX,[BP + -0x4]
  00c5:04aa  PUSH word ptr ES:[BX + 0x8]
  00c5:04ae  LES BX,[BP + -0x4]
  00c5:04b1  PUSH word ptr ES:[BX + 0xa]
  00c5:04b5  LES BX,[BP + -0x4]
  00c5:04b8  PUSH word ptr ES:[BX + 0xe]
  00c5:04bc  LES BX,[BP + -0x4]
  00c5:04bf  PUSH word ptr ES:[BX + 0xc]
  00c5:04c3  MOV AL,0x0
  00c5:04c5  PUSH AX
  00c5:04c6  LES BX,[BP + 0x8]
  00c5:04c9  PUSH ES
  00c5:04ca  PUSH BX
  00c5:04cb  CALLF 0x00c5:0365
  00c5:04d0  LES BX,[BP + 0x8]
  00c5:04d3  PUSH ES
  00c5:04d4  PUSH BX
  00c5:04d5  MOV AX,0x2
  00c5:04d8  PUSH AX
  00c5:04d9  CALLF 0x01e2:0002
  00c5:04de  MOV word ptr [BP + 0x8],BX
  00c5:04e1  MOV word ptr [BP + 0xa],ES
  00c5:04e4  MOV AX,word ptr [BP + -0x6]
  00c5:04e7  INC AX
  00c5:04e8  MOV word ptr [BP + -0x6],AX
  00c5:04eb  JZ 0x00c5:04f0
  00c5:04ed  JMP 0x00c5:0478
  00c5:04f0  MOV SP,BP
  00c5:04f2  POP BP
  00c5:04f3  POP DS
  00c5:04f4  RETF 0xe

DSHUTL_08_MAR_84_04f7:
  00c5:04f7  PUSH DS
  00c5:04f8  MOV DS,word ptr CS:[0x0]
  00c5:04fd  PUSH BP
  00c5:04fe  MOV BP,SP
  00c5:0500  SUB SP,0x8
  00c5:0504  LES SI,[BP + 0xc]
  00c5:0507  PUSH ES
  00c5:0508  LES DI,[BP + 0x8]
  00c5:050b  MOV CX,0x8
  00c5:050e  PUSH DS
  00c5:050f  MOV DS,word ptr [BP + -0xa]
  00c5:0512  CLD
  00c5:0513  MOVSB.REP ES:DI,SI
  00c5:0515  POP DS
  00c5:0516  POP CX
  00c5:0517  LES BX,[BP + 0x10]
  00c5:051a  PUSH word ptr ES:[BX + 0x26]
  00c5:051e  LES BX,[BP + 0x10]
  00c5:0521  PUSH word ptr ES:[BX + 0x1c]
  00c5:0525  CALLF 0x01e2:0240
  00c5:052a  MOV word ptr [BP + -0x4],AX
  00c5:052d  LES BX,[BP + 0x10]
  00c5:0530  MOV AX,word ptr ES:[BX + 0x22]
  00c5:0534  MOV word ptr [BP + -0x2],AX
  00c5:0537  LES BX,[BP + 0x10]
  00c5:053a  PUSH word ptr ES:[BX + 0x28]
  00c5:053e  LES BX,[BP + 0x10]
  00c5:0541  PUSH word ptr ES:[BX + 0x1a]
  00c5:0545  CALLF 0x01e2:0240
  00c5:054a  MOV word ptr [BP + -0x8],AX
  00c5:054d  LES BX,[BP + 0x10]
  00c5:0550  MOV AX,word ptr ES:[BX + 0x24]
  00c5:0554  MOV word ptr [BP + -0x6],AX
  00c5:0557  LES BX,[BP + 0x8]
  00c5:055a  MOV AX,word ptr ES:[BX + 0x4]
  00c5:055e  CMP AX,word ptr [BP + -0x2]
  00c5:0561  MOV AL,0xff
  00c5:0563  JBE 0x00c5:0566
  00c5:0565  INC AX
  00c5:0566  LES BX,[BP + 0x8]
  00c5:0569  MOV CX,word ptr ES:[BX]
  00c5:056c  CMP CX,word ptr [BP + -0x4]
  00c5:056f  MOV CL,0xff
  00c5:0571  JNC 0x00c5:0574
  00c5:0573  INC CX
  00c5:0574  OR AL,CL
  00c5:0576  LES BX,[BP + 0x8]
  00c5:0579  MOV CX,word ptr ES:[BX + 0x6]
  00c5:057d  CMP CX,word ptr [BP + -0x6]
  00c5:0580  MOV CL,0xff
  00c5:0582  JBE 0x00c5:0585
  00c5:0584  INC CX
  00c5:0585  OR AL,CL
  00c5:0587  LES BX,[BP + 0x8]
  00c5:058a  MOV CX,word ptr ES:[BX + 0x2]
  00c5:058e  CMP CX,word ptr [BP + -0x8]
  00c5:0591  MOV CL,0xff
  00c5:0593  JNC 0x00c5:0596
  00c5:0595  INC CX
  00c5:0596  OR AL,CL
  00c5:0598  RCR AL,0x1
  00c5:059a  JC 0x00c5:059f
  00c5:059c  JMP 0x00c5:05a9
  00c5:059f  MOV AX,0xffff
  00c5:05a2  MOV SP,BP
  00c5:05a4  POP BP
  00c5:05a5  POP DS
  00c5:05a6  RETF 0xc
  00c5:05a9  LES BX,[BP + 0x8]
  00c5:05ac  MOV AX,word ptr ES:[BX]
  00c5:05af  CMP AX,word ptr [BP + -0x2]
  00c5:05b2  JC 0x00c5:05b7
  00c5:05b4  JMP 0x00c5:05c0
  00c5:05b7  MOV AX,word ptr [BP + -0x2]
  00c5:05ba  LES BX,[BP + 0x8]
  00c5:05bd  MOV word ptr ES:[BX],AX
  00c5:05c0  LES BX,[BP + 0x8]
  00c5:05c3  MOV AX,word ptr ES:[BX + 0x4]
  00c5:05c7  CMP AX,word ptr [BP + -0x4]
  00c5:05ca  JA 0x00c5:05cf
  00c5:05cc  JMP 0x00c5:05d9
  00c5:05cf  MOV AX,word ptr [BP + -0x4]
  00c5:05d2  LES BX,[BP + 0x8]
  00c5:05d5  MOV word ptr ES:[BX + 0x4],AX
  00c5:05d9  LES BX,[BP + 0x8]
  00c5:05dc  MOV AX,word ptr ES:[BX + 0x2]
  00c5:05e0  CMP AX,word ptr [BP + -0x6]
  00c5:05e3  JC 0x00c5:05e8
  00c5:05e5  JMP 0x00c5:05f2
  00c5:05e8  MOV AX,word ptr [BP + -0x6]
  00c5:05eb  LES BX,[BP + 0x8]
  00c5:05ee  MOV word ptr ES:[BX + 0x2],AX
  00c5:05f2  LES BX,[BP + 0x8]
  00c5:05f5  MOV AX,word ptr ES:[BX + 0x6]
  00c5:05f9  CMP AX,word ptr [BP + -0x8]
  00c5:05fc  JA 0x00c5:0601
  00c5:05fe  JMP 0x00c5:060b
  00c5:0601  MOV AX,word ptr [BP + -0x8]
  00c5:0604  LES BX,[BP + 0x8]
  00c5:0607  MOV word ptr ES:[BX + 0x6],AX
  00c5:060b  MOV AX,0x2
  00c5:060e  MOV SP,BP
  00c5:0610  POP BP
  00c5:0611  POP DS
  00c5:0612  RETF 0xc

DSHUTL_08_MAR_84_0615:
  00c5:0615  PUSH DS
  00c5:0616  MOV DS,word ptr CS:[0x0]
  00c5:061b  PUSH BP
  00c5:061c  MOV BP,SP
  00c5:061e  PUSH CX
  00c5:061f  CALLF 0x01fa:0000
  00c5:0624  PUSH word ptr [BP + 0x8]
  00c5:0627  MOV AX,word ptr [BP + 0x8]
  00c5:062a  NEG AX
  00c5:062c  ADD AX,0xff00
  00c5:0630  PUSH AX
  00c5:0631  MOV AX,0x0
  00c5:0634  MOV DX,AX
  00c5:0636  PUSH DX
  00c5:0637  PUSH AX
  00c5:0638  LES BX,[BP + 0xa]
  00c5:063b  PUSH ES
  00c5:063c  PUSH BX
  00c5:063d  MOV AX,0x2
  00c5:0640  PUSH AX
  00c5:0641  MOV AX,0x9a
  00c5:0644  PUSH AX
  00c5:0645  CALLF 0x01fa:0132
  00c5:064a  MOV byte ptr [BP + -0x1],AL
  00c5:064d  MOV SP,BP
  00c5:064f  POP BP
  00c5:0650  POP DS
  00c5:0651  RETF 0x6
