
LBUFND_0002:
  00dc:0002  PUSH DS
  00dc:0003  MOV DS,word ptr CS:[0x0]
  00dc:0008  PUSH BP
  00dc:0009  MOV BP,SP
  00dc:000b  SUB SP,0x2e
  00dc:000e  LES BX,[BP + 0x8]
  00dc:0011  LEA AX,[BX + 0x20]
  00dc:0014  MOV word ptr [BP + -0x4],AX
  00dc:0017  MOV word ptr [BP + -0x2],ES
  00dc:001a  LES BX,[BP + 0x8]
  00dc:001d  MOV word ptr ES:[BX + 0x1c],0x20
  00dc:0023  MOV word ptr ES:[BX + 0x1e],0x0
  00dc:0029  LES BX,[BP + 0x8]
  00dc:002c  MOV word ptr ES:[BX + 0x1a],0x0
  00dc:0032  LES BX,[BP + 0x8]
  00dc:0035  MOV AX,word ptr ES:[BX + 0x16]
  00dc:0039  MOV word ptr [BP + -0x2a],AX
  00dc:003c  MOV AX,word ptr ES:[BX + 0x1c]
  00dc:0040  MOV DX,word ptr ES:[BX + 0x1e]
  00dc:0044  MOV word ptr [BP + -0x28],AX
  00dc:0047  MOV word ptr [BP + -0x26],DX
  00dc:004a  LES BX,ES:[BX]
  00dc:004d  PUSH ES
  00dc:004e  PUSH BX
  00dc:004f  LES BX,[BP + 0x8]
  00dc:0052  MOV AL,byte ptr ES:[BX + 0x18]
  00dc:0056  MOV CL,0x26
  00dc:0058  MUL CL
  00dc:005a  MOV SI,AX
  00dc:005c  LES BX,[BP + -0x4]
  00dc:005f  PUSH word ptr ES:[BX + SI + 0x2]
  00dc:0063  PUSH word ptr ES:[BX + SI]
  00dc:0066  LEA AX,[BP + -0x28]
  00dc:0069  PUSH SS
  00dc:006a  PUSH AX
  00dc:006b  LES BX,[BP + 0x8]
  00dc:006e  LES BX,ES:[BX + 0x12]
  00dc:0072  PUSH ES
  00dc:0073  PUSH BX
  00dc:0074  LEA AX,[BP + -0x2a]
  00dc:0077  PUSH SS
  00dc:0078  PUSH AX
  00dc:0079  LEA AX,[BP + -0x2d]
  00dc:007c  PUSH SS
  00dc:007d  PUSH AX
  00dc:007e  CALLF 0x01f3:003f
  00dc:0083  MOV word ptr [BP + -0x2c],AX
  00dc:0086  CMP AX,0x2
  00dc:0089  JZ 0x00dc:0090
  00dc:008b  MOV AX,0xfefe
  00dc:008e  JMP 0x00dc:0093
  00dc:0090  MOV AX,0x2
  00dc:0093  MOV SP,BP
  00dc:0095  POP BP
  00dc:0096  POP DS
  00dc:0097  RETF 0x4

LBUFND_009a:
  00dc:009a  PUSH DS
  00dc:009b  MOV DS,word ptr CS:[0x0]
  00dc:00a0  PUSH BP
  00dc:00a1  MOV BP,SP
  00dc:00a3  SUB SP,0xe
  00dc:00a6  LES BX,[BP + 0x8]
  00dc:00a9  LEA AX,[BX + 0x20]
  00dc:00ac  MOV word ptr [BP + -0x4],AX
  00dc:00af  MOV word ptr [BP + -0x2],ES
  00dc:00b2  LES BX,[BP + 0x8]
  00dc:00b5  INC word ptr ES:[BX + 0x1a]
  00dc:00b9  LES BX,[BP + 0x8]
  00dc:00bc  MOV AL,byte ptr ES:[BX + 0x18]
  00dc:00c0  MOV CL,0x26
  00dc:00c2  MUL CL
  00dc:00c4  PUSH BX
  00dc:00c5  PUSH ES
  00dc:00c6  LES BX,[BP + -0x4]
  00dc:00c9  MOV SI,AX
  00dc:00cb  MOV AL,byte ptr ES:[BX + SI + 0x8]
  00dc:00cf  MOV AH,0x0
  00dc:00d1  MOV DX,0x0
  00dc:00d4  POP DI
  00dc:00d5  POP BX
  00dc:00d6  MOV DI,ES
  00dc:00d8  ADD word ptr ES:[BX + 0x1c],AX
  00dc:00dc  ADC word ptr ES:[BX + 0x1e],DX
  00dc:00e0  LES BX,[BP + 0x8]
  00dc:00e3  MOV AL,byte ptr ES:[BX + 0x18]
  00dc:00e7  MUL CL
  00dc:00e9  MOV DX,word ptr ES:[BX + 0x1a]
  00dc:00ed  INC DX
  00dc:00ee  LES BX,[BP + -0x4]
  00dc:00f1  MOV SI,AX
  00dc:00f3  MOV AL,byte ptr ES:[BX + SI + 0x8]
  00dc:00f7  MOV AH,0x0
  00dc:00f9  MUL DX
  00dc:00fb  LES BX,[BP + 0x8]
  00dc:00fe  CMP AX,word ptr ES:[BX + 0x16]
  00dc:0102  JBE 0x00dc:0166
  00dc:0104  MOV word ptr ES:[BX + 0x1a],0x0
  00dc:010a  LES BX,[BP + 0x8]
  00dc:010d  MOV AX,word ptr ES:[BX + 0x1c]
  00dc:0111  MOV DX,word ptr ES:[BX + 0x1e]
  00dc:0115  MOV word ptr [BP + -0x8],AX
  00dc:0118  MOV word ptr [BP + -0x6],DX
  00dc:011b  MOV AX,word ptr ES:[BX + 0x16]
  00dc:011f  MOV word ptr [BP + -0xa],AX
  00dc:0122  LES BX,ES:[BX]
  00dc:0125  PUSH ES
  00dc:0126  PUSH BX
  00dc:0127  MOV AX,CX
  00dc:0129  LES BX,[BP + 0x8]
  00dc:012c  MUL byte ptr ES:[BX + 0x18]
  00dc:0130  MOV SI,AX
  00dc:0132  LES BX,[BP + -0x4]
  00dc:0135  PUSH word ptr ES:[BX + SI + 0x2]
  00dc:0139  PUSH word ptr ES:[BX + SI]
  00dc:013c  LEA AX,[BP + -0x8]
  00dc:013f  PUSH SS
  00dc:0140  PUSH AX
  00dc:0141  LES BX,[BP + 0x8]
  00dc:0144  LES BX,ES:[BX + 0x12]
  00dc:0148  PUSH ES
  00dc:0149  PUSH BX
  00dc:014a  LEA AX,[BP + -0xa]
  00dc:014d  PUSH SS
  00dc:014e  PUSH AX
  00dc:014f  LEA AX,[BP + -0xd]
  00dc:0152  PUSH SS
  00dc:0153  PUSH AX
  00dc:0154  CALLF 0x01f3:003f
  00dc:0159  MOV word ptr [BP + -0xc],AX
  00dc:015c  CMP AX,0x2
  00dc:015f  JZ 0x00dc:0166
  00dc:0161  MOV AX,0xfefe
  00dc:0164  JMP 0x00dc:0169
  00dc:0166  MOV AX,0x2
  00dc:0169  MOV SP,BP
  00dc:016b  POP BP
  00dc:016c  POP DS
  00dc:016d  RETF 0x4

LBUFND_0170:
  00dc:0170  PUSH DS
  00dc:0171  MOV DS,word ptr CS:[0x0]
  00dc:0176  PUSH BP
  00dc:0177  MOV BP,SP
  00dc:0179  SUB SP,0xc
  00dc:017c  CMP byte ptr [BP + 0x8],0x0
  00dc:0180  JNZ 0x00dc:0185
  00dc:0182  JMP 0x00dc:023b
  00dc:0185  LES BX,[BP + 0xe]
  00dc:0188  LEA AX,[BX + 0x20]
  00dc:018b  MOV word ptr [BP + -0x4],AX
  00dc:018e  MOV word ptr [BP + -0x2],ES
  00dc:0191  LES BX,[BP + 0xe]
  00dc:0194  LES AX,ES:[BX + 0x12]
  00dc:0198  MOV word ptr [BP + -0x8],AX
  00dc:019b  MOV word ptr [BP + -0x6],ES
  00dc:019e  LES BX,[BP + 0xe]
  00dc:01a1  MOV AX,word ptr ES:[BX + 0x1c]
  00dc:01a5  MOV DX,word ptr ES:[BX + 0x1e]
  00dc:01a9  MOV CX,0x20
  00dc:01ac  MOV DI,0x0
  00dc:01af  ADD AX,CX
  00dc:01b1  ADC DX,DI
  00dc:01b3  PUSH AX
  00dc:01b4  MOV AL,byte ptr ES:[BX + 0x18]
  00dc:01b8  MOV CL,0x26
  00dc:01ba  MUL CL
  00dc:01bc  MOV SI,AX
  00dc:01be  POP AX
  00dc:01bf  LES BX,[BP + -0x4]
  00dc:01c2  CMP DX,word ptr ES:[BX + SI + 0xd]
  00dc:01c6  JNZ 0x00dc:01cc
  00dc:01c8  CMP AX,word ptr ES:[BX + SI + 0xb]
  00dc:01cc  JA 0x00dc:023b
  00dc:01ce  LES BX,[BP + 0xe]
  00dc:01d1  MOV AX,word ptr ES:[BX + 0x1a]
  00dc:01d5  MOV CX,0x20
  00dc:01d8  MUL CX
  00dc:01da  LES BX,[BP + -0x8]
  00dc:01dd  MOV SI,AX
  00dc:01df  LEA SI,[BX + SI + 0x1]
  00dc:01e2  PUSH ES
  00dc:01e3  LES DI,[BP + 0xa]
  00dc:01e6  MOV CL,byte ptr [BP + 0x8]
  00dc:01e9  MOV CH,0x0
  00dc:01eb  PUSH DS
  00dc:01ec  MOV DS,word ptr [BP + -0xe]
  00dc:01ef  CLD
  00dc:01f0  MOV DX,CX
  00dc:01f2  JCXZ 0x00dc:01fa
  00dc:01f4  CMPSB.REPE ES:DI,SI
  00dc:01f6  JZ 0x00dc:01f0
  00dc:01f8  SUB DX,CX
  00dc:01fa  DEC DX
  00dc:01fb  POP DS
  00dc:01fc  MOV word ptr [BP + -0xa],DX
  00dc:01ff  LES BX,[BP + 0xe]
  00dc:0202  MOV AX,word ptr ES:[BX + 0x1a]
  00dc:0206  MOV CX,0x20
  00dc:0209  MUL CX
  00dc:020b  MOV SI,AX
  00dc:020d  LES BX,[BP + -0x8]
  00dc:0210  MOV AL,byte ptr ES:[BX + SI]
  00dc:0213  CMP AL,byte ptr [BP + 0x8]
  00dc:0216  POP CX
  00dc:0217  JNZ 0x00dc:0224
  00dc:0219  CMP word ptr [BP + -0xa],-0x1
  00dc:021d  JNZ 0x00dc:0224
  00dc:021f  MOV AX,0x2
  00dc:0222  JMP 0x00dc:023e
  00dc:0224  LES BX,[BP + 0xe]
  00dc:0227  PUSH ES
  00dc:0228  PUSH BX
  00dc:0229  CALLF 0x00dc:009a
  00dc:022e  MOV word ptr [BP + -0xc],AX
  00dc:0231  CMP AX,0x2
  00dc:0234  JNZ 0x00dc:0239
  00dc:0236  JMP 0x00dc:019e
  00dc:0239  JMP 0x00dc:023e
  00dc:023b  MOV AX,0xfeeb
  00dc:023e  MOV SP,BP
  00dc:0240  POP BP
  00dc:0241  POP DS
  00dc:0242  RETF 0xa

LBUFND_0245:
  00dc:0245  PUSH DS
  00dc:0246  MOV DS,word ptr CS:[0x0]
  00dc:024b  PUSH BP
  00dc:024c  MOV BP,SP
  00dc:024e  SUB SP,0xc
  00dc:0251  CMP byte ptr [BP + 0x8],0x0
  00dc:0255  JNZ 0x00dc:025a
  00dc:0257  JMP 0x00dc:0344
  00dc:025a  LES BX,[BP + 0xe]
  00dc:025d  LEA AX,[BX + 0x20]
  00dc:0260  MOV word ptr [BP + -0x4],AX
  00dc:0263  MOV word ptr [BP + -0x2],ES
  00dc:0266  LES BX,[BP + 0xe]
  00dc:0269  LES AX,ES:[BX + 0x12]
  00dc:026d  MOV word ptr [BP + -0x8],AX
  00dc:0270  MOV word ptr [BP + -0x6],ES
  00dc:0273  MOV word ptr [BP + -0xa],0xfeeb
  00dc:0278  LES BX,[BP + 0xe]
  00dc:027b  MOV AX,word ptr ES:[BX + 0x1c]
  00dc:027f  MOV DX,word ptr ES:[BX + 0x1e]
  00dc:0283  MOV CX,0x20
  00dc:0286  MOV DI,0x0
  00dc:0289  ADD AX,CX
  00dc:028b  ADC DX,DI
  00dc:028d  PUSH AX
  00dc:028e  MOV AL,byte ptr ES:[BX + 0x18]
  00dc:0292  MOV CL,0x26
  00dc:0294  MUL CL
  00dc:0296  MOV SI,AX
  00dc:0298  POP AX
  00dc:0299  LES BX,[BP + -0x4]
  00dc:029c  CMP DX,word ptr ES:[BX + SI + 0xd]
  00dc:02a0  JNZ 0x00dc:02a6
  00dc:02a2  CMP AX,word ptr ES:[BX + SI + 0xb]
  00dc:02a6  JBE 0x00dc:02ab
  00dc:02a8  JMP 0x00dc:0344
  00dc:02ab  LES BX,[BP + 0xe]
  00dc:02ae  MOV AX,word ptr ES:[BX + 0x1a]
  00dc:02b2  MOV CX,0x20
  00dc:02b5  MUL CX
  00dc:02b7  MOV SI,AX
  00dc:02b9  LES BX,[BP + -0x8]
  00dc:02bc  TEST byte ptr ES:[BX + SI + 0x1a],0x1
  00dc:02c1  JNZ 0x00dc:032d
  00dc:02c3  LES BX,[BP + 0xa]
  00dc:02c6  PUSH ES
  00dc:02c7  PUSH BX
  00dc:02c8  MOV DL,byte ptr [BP + 0x8]
  00dc:02cb  PUSH DX
  00dc:02cc  LES BX,[BP + -0x8]
  00dc:02cf  LEA AX,[BX + SI + 0x1]
  00dc:02d2  PUSH ES
  00dc:02d3  PUSH AX
  00dc:02d4  PUSH DX
  00dc:02d5  CALLF 0x01f9:0087
  00dc:02da  MOV word ptr [BP + -0xa],AX
  00dc:02dd  MOV CX,0x100
  00dc:02e0  CMP AX,CX
  00dc:02e2  JNZ 0x00dc:02e8
  00dc:02e4  MOV AX,CX
  00dc:02e6  JMP 0x00dc:0347
  00dc:02e8  LES BX,[BP + 0xe]
  00dc:02eb  MOV AX,word ptr ES:[BX + 0x1a]
  00dc:02ef  MOV CX,0x20
  00dc:02f2  MUL CX
  00dc:02f4  LES BX,[BP + -0x8]
  00dc:02f7  MOV SI,AX
  00dc:02f9  MOV AL,byte ptr ES:[BX + SI]
  00dc:02fc  CMP AL,byte ptr [BP + 0x8]
  00dc:02ff  JNZ 0x00dc:0309
  00dc:0301  MOV AX,0x2
  00dc:0304  CMP word ptr [BP + -0xa],AX
  00dc:0307  JZ 0x00dc:0347
  00dc:0309  LES BX,[BP + 0xe]
  00dc:030c  MOV AX,word ptr ES:[BX + 0x1a]
  00dc:0310  MOV CX,0x20
  00dc:0313  MUL CX
  00dc:0315  LES BX,[BP + -0x8]
  00dc:0318  MOV SI,AX
  00dc:031a  MOV AL,byte ptr ES:[BX + SI]
  00dc:031d  CMP AL,byte ptr [BP + 0x8]
  00dc:0320  JBE 0x00dc:032d
  00dc:0322  CMP word ptr [BP + -0xa],0x2
  00dc:0326  JNZ 0x00dc:032d
  00dc:0328  MOV AX,0x102
  00dc:032b  JMP 0x00dc:0347
  00dc:032d  LES BX,[BP + 0xe]
  00dc:0330  PUSH ES
  00dc:0331  PUSH BX
  00dc:0332  CALLF 0x00dc:009a
  00dc:0337  MOV word ptr [BP + -0xc],AX
  00dc:033a  CMP AX,0x2
  00dc:033d  JNZ 0x00dc:0342
  00dc:033f  JMP 0x00dc:0278
  00dc:0342  JMP 0x00dc:0347
  00dc:0344  MOV AX,0xfeeb
  00dc:0347  MOV SP,BP
  00dc:0349  POP BP
  00dc:034a  POP DS
  00dc:034b  RETF 0xa

LBUFND_034e:
  00dc:034e  PUSH DS
  00dc:034f  MOV DS,word ptr CS:[0x0]
  00dc:0354  PUSH BP
  00dc:0355  MOV BP,SP
  00dc:0357  SUB SP,0x1c
  00dc:035a  CMP byte ptr [BP + 0xc],0x0
  00dc:035e  JNZ 0x00dc:0366
  00dc:0360  MOV AX,0xfeeb
  00dc:0363  JMP 0x00dc:0547
  00dc:0366  LES BX,[BP + 0x12]
  00dc:0369  LEA AX,[BX + 0x20]
  00dc:036c  MOV word ptr [BP + -0x4],AX
  00dc:036f  MOV word ptr [BP + -0x2],ES
  00dc:0372  LES BX,[BP + 0x12]
  00dc:0375  LES AX,ES:[BX + 0x12]
  00dc:0379  MOV word ptr [BP + -0x8],AX
  00dc:037c  MOV word ptr [BP + -0x6],ES
  00dc:037f  LES BX,[BP + 0x12]
  00dc:0382  MOV byte ptr ES:[BX + 0x18],0x0
  00dc:0387  MOV byte ptr [BP + -0x1a],0xff
  00dc:038b  MOV word ptr [BP + -0x10],0xfeeb
  00dc:0390  MOV AX,word ptr [BP + -0x10]
  00dc:0393  CMP AX,0x2
  00dc:0396  JZ 0x00dc:039b
  00dc:0398  CMP AX,0x100
  00dc:039b  JNZ 0x00dc:03a0
  00dc:039d  JMP 0x00dc:04a2
  00dc:03a0  LES BX,[BP + 0x12]
  00dc:03a3  MOV AL,byte ptr ES:[BX + 0x18]
  00dc:03a7  CMP AL,byte ptr ES:[BX + 0x19]
  00dc:03ab  JC 0x00dc:03b0
  00dc:03ad  JMP 0x00dc:04a2
  00dc:03b0  PUSH ES
  00dc:03b1  PUSH BX
  00dc:03b2  CALLF 0x00dc:0002
  00dc:03b7  MOV word ptr [BP + -0x18],AX
  00dc:03ba  CMP AX,0x2
  00dc:03bd  JNZ 0x00dc:0363
  00dc:03bf  MOV word ptr [BP + -0xe],0x102
  00dc:03c4  CMP word ptr [BP + -0xe],0x102
  00dc:03c9  JZ 0x00dc:03ce
  00dc:03cb  JMP 0x00dc:048b
  00dc:03ce  LES BX,[BP + 0x12]
  00dc:03d1  PUSH ES
  00dc:03d2  PUSH BX
  00dc:03d3  LES BX,[BP + 0xe]
  00dc:03d6  PUSH ES
  00dc:03d7  PUSH BX
  00dc:03d8  PUSH word ptr [BP + 0xc]
  00dc:03db  CALLF 0x00dc:0245
  00dc:03e0  MOV word ptr [BP + -0xe],AX
  00dc:03e3  CMP AX,0xfeeb
  00dc:03e6  JZ 0x00dc:03f0
  00dc:03e8  CMP AX,-0x1
  00dc:03eb  JG 0x00dc:03f0
  00dc:03ed  JMP 0x00dc:0547
  00dc:03f0  MOV AX,0x100
  00dc:03f3  CMP word ptr [BP + -0xe],AX
  00dc:03f6  JNZ 0x00dc:03fb
  00dc:03f8  MOV word ptr [BP + -0x10],AX
  00dc:03fb  MOV AX,0x2
  00dc:03fe  CMP word ptr [BP + -0xe],AX
  00dc:0401  JNZ 0x00dc:0406
  00dc:0403  MOV word ptr [BP + -0x10],AX
  00dc:0406  MOV AX,0x102
  00dc:0409  CMP word ptr [BP + -0xe],AX
  00dc:040c  JNZ 0x00dc:0418
  00dc:040e  CMP word ptr [BP + -0x10],AX
  00dc:0411  JNZ 0x00dc:0418
  00dc:0413  MOV word ptr [BP + -0x10],0x103
  00dc:0418  MOV AX,0x102
  00dc:041b  CMP word ptr [BP + -0xe],AX
  00dc:041e  JNZ 0x00dc:0469
  00dc:0420  LES BX,[BP + 0x12]
  00dc:0423  MOV AX,word ptr ES:[BX + 0x1a]
  00dc:0427  MOV CX,0x20
  00dc:042a  MUL CX
  00dc:042c  LES BX,[BP + -0x8]
  00dc:042f  MOV SI,AX
  00dc:0431  MOV AL,byte ptr ES:[BX + SI]
  00dc:0434  CMP AL,byte ptr [BP + -0x1a]
  00dc:0437  JNC 0x00dc:0469
  00dc:0439  LES SI,[BP + 0x12]
  00dc:043c  MOV AX,word ptr ES:[SI + 0x1c]
  00dc:0440  MOV DX,word ptr ES:[SI + 0x1e]
  00dc:0444  MOV word ptr [BP + -0xc],AX
  00dc:0447  MOV word ptr [BP + -0xa],DX
  00dc:044a  MOV BX,SI
  00dc:044c  MOV AL,byte ptr ES:[BX + 0x18]
  00dc:0450  MOV byte ptr [BP + -0x19],AL
  00dc:0453  MOV AX,CX
  00dc:0455  MUL word ptr ES:[BX + 0x1a]
  00dc:0459  MOV SI,AX
  00dc:045b  LES BX,[BP + -0x8]
  00dc:045e  MOV AL,byte ptr ES:[BX + SI]
  00dc:0461  MOV byte ptr [BP + -0x1a],AL
  00dc:0464  MOV word ptr [BP + -0x10],0x102
  00dc:0469  CMP word ptr [BP + -0xe],0x102
  00dc:046e  JZ 0x00dc:0473
  00dc:0470  JMP 0x00dc:03c4
  00dc:0473  LES BX,[BP + 0x12]
  00dc:0476  PUSH ES
  00dc:0477  PUSH BX
  00dc:0478  CALLF 0x00dc:009a
  00dc:047d  MOV word ptr [BP + -0x18],AX
  00dc:0480  CMP AX,0x2
  00dc:0483  JNZ 0x00dc:0488
  00dc:0485  JMP 0x00dc:03c4
  00dc:0488  JMP 0x00dc:0547
  00dc:048b  MOV AX,word ptr [BP + -0x10]
  00dc:048e  CMP AX,0x2
  00dc:0491  JZ 0x00dc:049f
  00dc:0493  CMP AX,0x100
  00dc:0496  JZ 0x00dc:049f
  00dc:0498  LES BX,[BP + 0x12]
  00dc:049b  INC byte ptr ES:[BX + 0x18]
  00dc:049f  JMP 0x00dc:0390
  00dc:04a2  MOV AX,word ptr [BP + -0x10]
  00dc:04a5  CMP AX,0x102
  00dc:04a8  JZ 0x00dc:04af
  00dc:04aa  CMP AX,0x103
  00dc:04ad  JNZ 0x00dc:0523
  00dc:04af  MOV AL,byte ptr [BP + -0x19]
  00dc:04b2  LES BX,[BP + 0x12]
  00dc:04b5  MOV byte ptr ES:[BX + 0x18],AL
  00dc:04b9  MOV AX,word ptr [BP + -0xc]
  00dc:04bc  MOV DX,word ptr [BP + -0xa]
  00dc:04bf  LES BX,[BP + 0x12]
  00dc:04c2  MOV word ptr ES:[BX + 0x1c],AX
  00dc:04c6  MOV word ptr ES:[BX + 0x1e],DX
  00dc:04ca  LES BX,[BP + 0x12]
  00dc:04cd  MOV word ptr ES:[BX + 0x1a],0x0
  00dc:04d3  LES BX,[BP + 0x12]
  00dc:04d6  MOV AX,word ptr ES:[BX + 0x16]
  00dc:04da  MOV word ptr [BP + -0x16],AX
  00dc:04dd  LES BX,ES:[BX]
  00dc:04e0  PUSH ES
  00dc:04e1  PUSH BX
  00dc:04e2  LES BX,[BP + 0x12]
  00dc:04e5  MOV AL,byte ptr ES:[BX + 0x18]
  00dc:04e9  MOV CL,0x26
  00dc:04eb  MUL CL
  00dc:04ed  MOV SI,AX
  00dc:04ef  LES BX,[BP + -0x4]
  00dc:04f2  PUSH word ptr ES:[BX + SI + 0x2]
  00dc:04f6  PUSH word ptr ES:[BX + SI]
  00dc:04f9  LEA AX,[BP + -0xc]
  00dc:04fc  PUSH SS
  00dc:04fd  PUSH AX
  00dc:04fe  LES BX,[BP + 0x12]
  00dc:0501  LES BX,ES:[BX + 0x12]
  00dc:0505  PUSH ES
  00dc:0506  PUSH BX
  00dc:0507  LEA AX,[BP + -0x16]
  00dc:050a  PUSH SS
  00dc:050b  PUSH AX
  00dc:050c  LEA AX,[BP + -0x1b]
  00dc:050f  PUSH SS
  00dc:0510  PUSH AX
  00dc:0511  CALLF 0x01f3:003f
  00dc:0516  MOV word ptr [BP + -0x18],AX
  00dc:0519  CMP AX,0x2
  00dc:051c  JZ 0x00dc:0523
  00dc:051e  MOV AX,0xfefe
  00dc:0521  JMP 0x00dc:0547
  00dc:0523  CMP word ptr [BP + -0x10],0x2
  00dc:0527  JL 0x00dc:0544
  00dc:0529  LES BX,[BP + 0x12]
  00dc:052c  MOV AX,word ptr ES:[BX + 0x1a]
  00dc:0530  MOV CX,0x20
  00dc:0533  MUL CX
  00dc:0535  LES BX,[BP + -0x8]
  00dc:0538  MOV SI,AX
  00dc:053a  MOV AX,word ptr ES:[BX + SI + 0x14]
  00dc:053e  LES BX,[BP + 0x8]
  00dc:0541  MOV word ptr ES:[BX],AX
  00dc:0544  MOV AX,word ptr [BP + -0x10]
  00dc:0547  MOV SP,BP
  00dc:0549  POP BP
  00dc:054a  POP DS
  00dc:054b  RETF 0xe
