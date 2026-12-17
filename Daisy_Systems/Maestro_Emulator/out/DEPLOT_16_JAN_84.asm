
FUN_006b_0002:
  006b:0002  PUSH BP
  006b:0003  MOV BP,SP
  006b:0005  SUB SP,0x166
  006b:0009  LES BX,[BP + 0x8]
  006b:000c  LES BX,ES:[BX + 0x6]
  006b:0010  PUSH ES
  006b:0011  PUSH BX
  006b:0012  MOV AX,0x12
  006b:0015  PUSH AX
  006b:0016  CALLF 0x01e2:0002
  006b:001b  MOV word ptr [BP + -0x4],BX
  006b:001e  MOV word ptr [BP + -0x2],ES
  006b:0021  MOV AL,0x0
  006b:0023  LES DI,[BP + 0x4]
  006b:0026  MOV CX,0x41
  006b:0029  CLD
  006b:002a  STOSB.REP ES:DI
  006b:002c  LES BX,[BP + 0x8]
  006b:002f  PUSH ES
  006b:0030  PUSH BX
  006b:0031  MOV AX,0x29
  006b:0034  PUSH DS
  006b:0035  PUSH AX
  006b:0036  MOV AL,0x57
  006b:0038  PUSH AX
  006b:0039  LES BX,[BP + 0x4]
  006b:003c  LEA AX,[BX + 0xc]
  006b:003f  PUSH ES
  006b:0040  PUSH AX
  006b:0041  CALLF 0x0019:0239
  006b:0046  MOV word ptr [BP + 0xfe9a],AX
  006b:004a  CMP word ptr [BP + 0xfe9a],0xffff
  006b:0050  JLE 0x006b:0055
  006b:0052  JMP 0x006b:005f
  006b:0055  MOV AX,word ptr [BP + 0xfe9a]
  006b:0059  MOV SP,BP
  006b:005b  POP BP
  006b:005c  RET 0x8
  006b:005f  LEA AX,[BP + 0xfe9c]
  006b:0063  PUSH SS
  006b:0064  PUSH AX
  006b:0065  MOV AX,0x160
  006b:0068  PUSH AX
  006b:0069  CALLF 0x01fa:013b
  006b:006e  CMP AX,0xffff
  006b:0072  JLE 0x006b:0077
  006b:0074  JMP 0x006b:0080
  006b:0077  MOV AX,0xfdbf
  006b:007a  MOV SP,BP
  006b:007c  POP BP
  006b:007d  RET 0x8
  006b:0080  MOV AL,byte ptr [BP + 0xfeab]
  006b:0084  LES BX,[BP + 0x4]
  006b:0087  MOV byte ptr ES:[BX + 0x16],AL
  006b:008b  LES BX,[BP + -0x4]
  006b:008e  MOV AX,word ptr ES:[BX + 0xa]
  006b:0092  LES BX,[BP + 0x4]
  006b:0095  MOV word ptr ES:[BX],AX
  006b:0098  LES BX,[BP + -0x4]
  006b:009b  MOV AX,word ptr ES:[BX + 0xc]
  006b:009f  LES BX,[BP + 0x4]
  006b:00a2  MOV word ptr ES:[BX + 0x2],AX
  006b:00a6  LES BX,[BP + -0x4]
  006b:00a9  MOV AX,word ptr ES:[BX + 0x11]
  006b:00ad  LES BX,[BP + 0x4]
  006b:00b0  MOV word ptr ES:[BX + 0x4],AX
  006b:00b4  LES BX,[BP + -0x4]
  006b:00b7  MOV AX,word ptr ES:[BX + 0x13]
  006b:00bb  LES BX,[BP + 0x4]
  006b:00be  MOV word ptr ES:[BX + 0x6],AX
  006b:00c2  LES BX,[BP + 0x4]
  006b:00c5  MOV byte ptr ES:[BX + 0x8],0x2
  006b:00ca  LES BX,[BP + 0x4]
  006b:00cd  MOV byte ptr ES:[BX + 0x9],0x1
  006b:00d2  LES BX,[BP + 0x4]
  006b:00d5  MOV byte ptr ES:[BX + 0xb],0xff
  006b:00da  LES BX,[BP + 0x4]
  006b:00dd  MOV byte ptr ES:[BX + 0x14],0x0
  006b:00e2  LES BX,[BP + 0x4]
  006b:00e5  MOV byte ptr ES:[BX + 0x15],0xff
  006b:00ea  MOV AX,0x2
  006b:00ed  MOV SP,BP
  006b:00ef  POP BP
  006b:00f0  RET 0x8

FUN_006b_00f3:
  006b:00f3  PUSH BP
  006b:00f4  MOV BP,SP
  006b:00f6  PUSH CX
  006b:00f7  PUSH CX
  006b:00f8  LEA AX,[BP + -0x4]
  006b:00fb  PUSH SS
  006b:00fc  PUSH AX
  006b:00fd  MOV AX,0x3a
  006b:0100  PUSH AX
  006b:0101  MOV AX,0x3
  006b:0104  PUSH AX
  006b:0105  MOV AX,0x1
  006b:0108  PUSH AX
  006b:0109  LES BX,[BP + 0x8]
  006b:010c  PUSH word ptr ES:[BX + 0x50]
  006b:0110  CALLF 0x01fa:0009
  006b:0115  CMP AX,0xffff
  006b:0119  JLE 0x006b:011e
  006b:011b  JMP 0x006b:0127
  006b:011e  MOV AX,0xfeb7
  006b:0121  MOV SP,BP
  006b:0123  POP BP
  006b:0124  RET 0x8
  006b:0127  LES AX,[BP + -0x4]
  006b:012a  PUSH ES
  006b:012b  LES BX,[BP + 0x4]
  006b:012e  MOV word ptr ES:[BX + 0x2d],AX
  006b:0132  POP DX
  006b:0133  MOV word ptr ES:[BX + 0x2f],DX
  006b:0137  LES BX,[BP + 0x8]
  006b:013a  MOV AL,byte ptr ES:[BX + 0x58]
  006b:013e  LES BX,[BP + -0x4]
  006b:0141  MOV byte ptr ES:[BX + 0x1a],AL
  006b:0145  LES BX,[BP + 0x8]
  006b:0148  MOV AL,byte ptr ES:[BX + 0x59]
  006b:014c  LES BX,[BP + -0x4]
  006b:014f  MOV byte ptr ES:[BX + 0x1b],AL
  006b:0153  LES BX,[BP + 0x4]
  006b:0156  MOV AL,byte ptr ES:[BX + 0x8]
  006b:015a  LES BX,[BP + -0x4]
  006b:015d  MOV byte ptr ES:[BX + 0x24],AL
  006b:0161  LES BX,[BP + 0x4]
  006b:0164  MOV AL,byte ptr ES:[BX + 0xb]
  006b:0168  LES BX,[BP + -0x4]
  006b:016b  MOV byte ptr ES:[BX + 0x25],AL
  006b:016f  LES BX,[BP + 0x4]
  006b:0172  MOV AL,byte ptr ES:[BX + 0x9]
  006b:0176  LES BX,[BP + -0x4]
  006b:0179  MOV byte ptr ES:[BX + 0x26],AL
  006b:017d  LES BX,[BP + -0x4]
  006b:0180  MOV byte ptr ES:[BX + 0x27],0x3
  006b:0185  MOV AX,0x0
  006b:0188  MOV DX,AX
  006b:018a  LES BX,[BP + -0x4]
  006b:018d  MOV word ptr ES:[BX + 0x28],AX
  006b:0191  MOV word ptr ES:[BX + 0x2a],DX
  006b:0195  LES BX,[BP + -0x4]
  006b:0198  MOV word ptr ES:[BX + 0x2c],0x0
  006b:019e  MOV AX,0x0
  006b:01a1  MOV DX,AX
  006b:01a3  LES BX,[BP + -0x4]
  006b:01a6  MOV word ptr ES:[BX + 0x2e],AX
  006b:01aa  MOV word ptr ES:[BX + 0x30],DX
  006b:01ae  MOV AX,0x0
  006b:01b1  MOV DX,AX
  006b:01b3  LES BX,[BP + -0x4]
  006b:01b6  MOV word ptr ES:[BX + 0x32],AX
  006b:01ba  MOV word ptr ES:[BX + 0x34],DX
  006b:01be  MOV AX,0x0
  006b:01c1  LES BX,[BP + -0x4]
  006b:01c4  MOV word ptr ES:[BX + 0x36],AX
  006b:01c8  MOV word ptr ES:[BX + 0x38],DS
  006b:01cc  MOV AX,0x2
  006b:01cf  MOV SP,BP
  006b:01d1  POP BP
  006b:01d2  RET 0x8

FUN_006b_01d5:
  006b:01d5  PUSH BP
  006b:01d6  MOV BP,SP
  006b:01d8  SUB SP,0x18
  006b:01dc  LES BX,[BP + 0xc]
  006b:01df  PUSH ES
  006b:01e0  PUSH BX
  006b:01e1  LEA AX,[BP + -0x4]
  006b:01e4  PUSH SS
  006b:01e5  PUSH AX
  006b:01e6  CALLF 0x0045:0430
  006b:01eb  CMP AX,0xffff
  006b:01ef  JLE 0x006b:01f4
  006b:01f1  JMP 0x006b:01fd
  006b:01f4  MOV AX,0xfda5
  006b:01f7  MOV SP,BP
  006b:01f9  POP BP
  006b:01fa  RET 0xc
  006b:01fd  LES BX,[BP + -0x4]
  006b:0200  MOV AX,word ptr ES:[BX + 0x10]
  006b:0204  LES BX,[BP + 0x8]
  006b:0207  MOV word ptr ES:[BX],AX
  006b:020a  LES BX,[BP + -0x4]
  006b:020d  MOV AX,word ptr ES:[BX + 0x12]
  006b:0211  LES BX,[BP + 0x8]
  006b:0214  MOV word ptr ES:[BX + 0x2],AX
  006b:0218  LES BX,[BP + -0x4]
  006b:021b  MOV AX,word ptr ES:[BX + 0x4]
  006b:021f  LES BX,[BP + 0x8]
  006b:0222  MOV word ptr ES:[BX + 0x4],AX
  006b:0226  LES BX,[BP + -0x4]
  006b:0229  MOV AX,word ptr ES:[BX + 0x6]
  006b:022d  LES BX,[BP + 0x8]
  006b:0230  MOV word ptr ES:[BX + 0x6],AX
  006b:0234  LES BX,[BP + -0x4]
  006b:0237  MOV AX,word ptr ES:[BX + 0x1a]
  006b:023b  LES BX,[BP + 0x8]
  006b:023e  MOV word ptr ES:[BX + 0x8],AX
  006b:0242  LES BX,[BP + -0x4]
  006b:0245  MOV AX,word ptr ES:[BX + 0x1c]
  006b:0249  LES BX,[BP + 0x8]
  006b:024c  MOV word ptr ES:[BX + 0xa],AX
  006b:0250  LES BX,[BP + -0x4]
  006b:0253  MOV AX,word ptr ES:[BX + 0x1e]
  006b:0257  LES BX,[BP + 0x8]
  006b:025a  MOV word ptr ES:[BX + 0xc],AX
  006b:025e  LES BX,[BP + -0x4]
  006b:0261  MOV AX,word ptr ES:[BX + 0x20]
  006b:0265  LES BX,[BP + 0x8]
  006b:0268  MOV word ptr ES:[BX + 0xe],AX
  006b:026c  LES BX,[BP + -0x4]
  006b:026f  LES AX,ES:[BX + 0x22]
  006b:0273  PUSH ES
  006b:0274  LES BX,[BP + 0x8]
  006b:0277  MOV word ptr ES:[BX + 0x10],AX
  006b:027b  POP DX
  006b:027c  MOV word ptr ES:[BX + 0x12],DX
  006b:0280  LES BX,[BP + -0x4]
  006b:0283  MOV AX,word ptr ES:[BX + 0x27]
  006b:0287  LES BX,[BP + 0x8]
  006b:028a  MOV word ptr ES:[BX + 0x14],AX
  006b:028e  LES BX,[BP + -0x4]
  006b:0291  CMP word ptr ES:[BX + 0x27],0x1
  006b:0297  JNZ 0x006b:029c
  006b:0299  JMP 0x006b:034e
  006b:029c  LES BX,[BP + 0x4]
  006b:029f  MOV AX,word ptr ES:[BX]
  006b:02a2  LES BX,[BP + 0x4]
  006b:02a5  ADD AX,word ptr ES:[BX + 0x4]
  006b:02a9  DEC AX
  006b:02aa  LES BX,[BP + -0x4]
  006b:02ad  XOR DX,DX
  006b:02af  DIV word ptr ES:[BX + 0x27]
  006b:02b3  LES BX,[BP + -0x4]
  006b:02b6  MUL word ptr ES:[BX + 0x27]
  006b:02ba  MOV word ptr [BP + -0x6],AX
  006b:02bd  LES BX,[BP + 0x4]
  006b:02c0  MOV AX,word ptr ES:[BX]
  006b:02c3  LES BX,[BP + -0x4]
  006b:02c6  XOR DX,DX
  006b:02c8  DIV word ptr ES:[BX + 0x27]
  006b:02cc  LES BX,[BP + -0x4]
  006b:02cf  MUL word ptr ES:[BX + 0x27]
  006b:02d3  LES BX,[BP + 0x4]
  006b:02d6  MOV word ptr ES:[BX],AX
  006b:02d9  MOV AX,word ptr [BP + -0x6]
  006b:02dc  LES BX,[BP + 0x4]
  006b:02df  SUB AX,word ptr ES:[BX]
  006b:02e2  LES BX,[BP + -0x4]
  006b:02e5  XOR DX,DX
  006b:02e7  DIV word ptr ES:[BX + 0x27]
  006b:02eb  INC AX
  006b:02ec  LES BX,[BP + 0x4]
  006b:02ef  MOV word ptr ES:[BX + 0x4],AX
  006b:02f3  LES BX,[BP + 0x4]
  006b:02f6  MOV AX,word ptr ES:[BX + 0x2]
  006b:02fa  LES BX,[BP + 0x4]
  006b:02fd  ADD AX,word ptr ES:[BX + 0x6]
  006b:0301  DEC AX
  006b:0302  LES BX,[BP + -0x4]
  006b:0305  XOR DX,DX
  006b:0307  DIV word ptr ES:[BX + 0x27]
  006b:030b  LES BX,[BP + -0x4]
  006b:030e  MUL word ptr ES:[BX + 0x27]
  006b:0312  MOV word ptr [BP + -0x6],AX
  006b:0315  LES BX,[BP + 0x4]
  006b:0318  MOV AX,word ptr ES:[BX + 0x2]
  006b:031c  LES BX,[BP + -0x4]
  006b:031f  XOR DX,DX
  006b:0321  DIV word ptr ES:[BX + 0x27]
  006b:0325  LES BX,[BP + -0x4]
  006b:0328  MUL word ptr ES:[BX + 0x27]
  006b:032c  LES BX,[BP + 0x4]
  006b:032f  MOV word ptr ES:[BX + 0x2],AX
  006b:0333  MOV AX,word ptr [BP + -0x6]
  006b:0336  LES BX,[BP + 0x4]
  006b:0339  SUB AX,word ptr ES:[BX + 0x2]
  006b:033d  LES BX,[BP + -0x4]
  006b:0340  XOR DX,DX
  006b:0342  DIV word ptr ES:[BX + 0x27]
  006b:0346  INC AX
  006b:0347  LES BX,[BP + 0x4]
  006b:034a  MOV word ptr ES:[BX + 0x6],AX
  006b:034e  LES BX,[BP + 0x4]
  006b:0351  CMP word ptr ES:[BX + 0x4],0x0
  006b:0356  JZ 0x006b:035b
  006b:0358  JMP 0x006b:0364
  006b:035b  LES BX,[BP + 0x4]
  006b:035e  MOV word ptr ES:[BX + 0x4],0x1
  006b:0364  LES BX,[BP + 0x4]
  006b:0367  CMP word ptr ES:[BX + 0x6],0x0
  006b:036c  JZ 0x006b:0371
  006b:036e  JMP 0x006b:037a
  006b:0371  LES BX,[BP + 0x4]
  006b:0374  MOV word ptr ES:[BX + 0x6],0x1
  006b:037a  LES BX,[BP + -0x4]
  006b:037d  MOV AX,word ptr ES:[BX + 0x10]
  006b:0381  MOV word ptr [BP + -0x16],AX
  006b:0384  LES BX,[BP + -0x4]
  006b:0387  MOV AX,word ptr ES:[BX + 0x12]
  006b:038b  MOV word ptr [BP + -0x14],AX
  006b:038e  LES BX,[BP + -0x4]
  006b:0391  MOV AX,word ptr ES:[BX + 0x4]
  006b:0395  MOV word ptr [BP + -0x12],AX
  006b:0398  LES BX,[BP + -0x4]
  006b:039b  MOV AX,word ptr ES:[BX + 0x6]
  006b:039f  MOV word ptr [BP + -0x10],AX
  006b:03a2  LES BX,[BP + 0x4]
  006b:03a5  MOV AX,word ptr ES:[BX]
  006b:03a8  MOV word ptr [BP + -0xe],AX
  006b:03ab  LES BX,[BP + 0x4]
  006b:03ae  MOV AX,word ptr ES:[BX + 0x2]
  006b:03b2  MOV word ptr [BP + -0xc],AX
  006b:03b5  LES BX,[BP + 0x4]
  006b:03b8  MOV AX,word ptr ES:[BX + 0x6]
  006b:03bc  MOV word ptr [BP + -0xa],AX
  006b:03bf  LES BX,[BP + 0x4]
  006b:03c2  MOV AX,word ptr ES:[BX + 0x4]
  006b:03c6  MOV word ptr [BP + -0x8],AX
  006b:03c9  LEA AX,[BP + -0x16]
  006b:03cc  PUSH SS
  006b:03cd  PUSH AX
  006b:03ce  LEA AX,[BP + -0xe]
  006b:03d1  PUSH SS
  006b:03d2  PUSH AX
  006b:03d3  CALLF 0x0180:03b5
  006b:03d8  CMP AX,0x1
  006b:03dc  MOV AL,0xff
  006b:03de  JZ 0x006b:03e1
  006b:03e0  INC AX
  006b:03e1  LES BX,[BP + 0x4]
  006b:03e4  MOV byte ptr ES:[BX + 0x40],AL
  006b:03e8  LES BX,[BP + -0x4]
  006b:03eb  PUSH ES
  006b:03ec  PUSH BX
  006b:03ed  CALLF 0x01fa:0090
  006b:03f2  CMP AX,0xffff
  006b:03f6  JLE 0x006b:03fb
  006b:03f8  JMP 0x006b:0404
  006b:03fb  MOV AX,0xfeca
  006b:03fe  MOV SP,BP
  006b:0400  POP BP
  006b:0401  RET 0xc
  006b:0404  MOV AX,0x2
  006b:0407  MOV SP,BP
  006b:0409  POP BP
  006b:040a  RET 0xc

FUN_006b_040d:
  006b:040d  PUSH BP
  006b:040e  MOV BP,SP
  006b:0410  SUB SP,0x1a
  006b:0414  MOV SI,0x38
  006b:0417  LEA DI,[BP + -0x19]
  006b:041a  MOV CX,0x6
  006b:041d  PUSH SS
  006b:041e  POP ES
  006b:041f  CLD
  006b:0420  MOVSB.REP ES:DI,SI
  006b:0422  LEA AX,[BP + -0x13]
  006b:0425  PUSH SS
  006b:0426  PUSH AX
  006b:0427  CALLF 0x01f0:015f
  006b:042c  LEA AX,[BP + -0x19]
  006b:042f  PUSH SS
  006b:0430  PUSH AX
  006b:0431  MOV AL,0x15
  006b:0433  PUSH AX
  006b:0434  LES BX,[BP + 0x4]
  006b:0437  PUSH ES
  006b:0438  PUSH BX
  006b:0439  CALLF 0x01f0:006c
  006b:043e  CMP AX,0xffff
  006b:0442  JLE 0x006b:0447
  006b:0444  JMP 0x006b:0450
  006b:0447  MOV AX,0xfe82
  006b:044a  MOV SP,BP
  006b:044c  POP BP
  006b:044d  RET 0x8
  006b:0450  LES BX,[BP + 0x8]
  006b:0453  PUSH ES
  006b:0454  PUSH BX
  006b:0455  LES BX,[BP + 0x4]
  006b:0458  LES BX,ES:[BX]
  006b:045b  PUSH ES
  006b:045c  PUSH BX
  006b:045d  MOV AX,0xffff
  006b:0460  PUSH AX
  006b:0461  MOV AL,0x10
  006b:0463  PUSH AX
  006b:0464  MOV AX,0xeee
  006b:0467  PUSH AX
  006b:0468  CALLF 0x01f3:00ab
  006b:046d  CMP AX,0xffff
  006b:0471  JLE 0x006b:0476
  006b:0473  JMP 0x006b:047f
  006b:0476  MOV AX,0xfe7a
  006b:0479  MOV SP,BP
  006b:047b  POP BP
  006b:047c  RET 0x8
  006b:047f  MOV AX,0x2
  006b:0482  MOV SP,BP
  006b:0484  POP BP
  006b:0485  RET 0x8

FUN_006b_0488:
  006b:0488  PUSH BP
  006b:0489  MOV BP,SP
  006b:048b  SUB SP,0x16
  006b:048f  LES BX,[BP + 0x16]
  006b:0492  PUSH ES
  006b:0493  PUSH BX
  006b:0494  MOV AX,0x3e
  006b:0497  PUSH DS
  006b:0498  PUSH AX
  006b:0499  MOV AL,0x57
  006b:049b  PUSH AX
  006b:049c  LEA AX,[BP + -0x4]
  006b:049f  PUSH SS
  006b:04a0  PUSH AX
  006b:04a1  CALLF 0x0019:0239
  006b:04a6  MOV word ptr [BP + -0x16],AX
  006b:04a9  CMP AX,0xffff
  006b:04ad  JLE 0x006b:04b2
  006b:04af  JMP 0x006b:04bb
  006b:04b2  MOV AX,word ptr [BP + -0x16]
  006b:04b5  MOV SP,BP
  006b:04b7  POP BP
  006b:04b8  RET 0x16
  006b:04bb  MOV AX,0x0
  006b:04be  MOV DX,AX
  006b:04c0  LES BX,[BP + 0x4]
  006b:04c3  MOV word ptr ES:[BX],AX
  006b:04c6  MOV word ptr ES:[BX + 0x2],DX
  006b:04ca  CMP word ptr [BP + 0x8],0x0
  006b:04ce  MOV AL,0xff
  006b:04d0  JZ 0x006b:04d3
  006b:04d2  INC AX
  006b:04d3  CMP word ptr [BP + 0x10],0x0
  006b:04d7  MOV CL,0xff
  006b:04d9  JZ 0x006b:04dc
  006b:04db  INC CX
  006b:04dc  OR AL,CL
  006b:04de  RCR AL,0x1
  006b:04e0  JC 0x006b:04e5
  006b:04e2  JMP 0x006b:04ee
  006b:04e5  MOV AX,0x2
  006b:04e8  MOV SP,BP
  006b:04ea  POP BP
  006b:04eb  RET 0x16
  006b:04ee  CMP byte ptr [BP + 0xe],0x2
  006b:04f2  MOV AL,0xff
  006b:04f4  JNZ 0x006b:04f7
  006b:04f6  INC AX
  006b:04f7  CMP byte ptr [BP + 0xe],0x0
  006b:04fb  MOV CL,0xff
  006b:04fd  JNZ 0x006b:0500
  006b:04ff  INC CX
  006b:0500  AND AL,CL
  006b:0502  RCR AL,0x1
  006b:0504  JC 0x006b:0509
  006b:0506  JMP 0x006b:050d
  006b:0509  MOV byte ptr [BP + 0xe],0x0
  006b:050d  MOV AX,word ptr [BP + 0x8]
  006b:0510  XOR DX,DX
  006b:0512  DIV word ptr [BP + 0x10]
  006b:0515  MOV word ptr [BP + -0x6],AX
  006b:0518  MOV AX,word ptr [BP + 0x8]
  006b:051b  XOR DX,DX
  006b:051d  DIV word ptr [BP + 0x10]
  006b:0520  MOV word ptr [BP + -0xc],DX
  006b:0523  OR DX,DX
  006b:0525  JNZ 0x006b:052a
  006b:0527  JMP 0x006b:0531
  006b:052a  MOV AX,word ptr [BP + -0x6]
  006b:052d  INC AX
  006b:052e  MOV word ptr [BP + -0x6],AX
  006b:0531  MOV AX,word ptr [BP + 0x10]
  006b:0534  MUL word ptr [BP + -0x6]
  006b:0537  SHL AX,0x1
  006b:0539  ADD AX,0x16
  006b:053d  MOV word ptr [BP + -0x2],AX
  006b:0540  LEA AX,[BP + -0xa]
  006b:0543  PUSH SS
  006b:0544  PUSH AX
  006b:0545  MOV AX,word ptr [BP + -0x2]
  006b:0548  MOV DX,0x0
  006b:054b  PUSH DX
  006b:054c  PUSH AX
  006b:054d  MOV AX,0x0
  006b:0550  PUSH AX
  006b:0551  CALLF 0x01fa:0087
  006b:0556  CMP AX,0xffff
  006b:055a  JLE 0x006b:055f
  006b:055c  JMP 0x006b:0568
  006b:055f  MOV AX,0xfeee
  006b:0562  MOV SP,BP
  006b:0564  POP BP
  006b:0565  RET 0x16
  006b:0568  MOV AL,0x0
  006b:056a  LES DI,[BP + -0xa]
  006b:056d  MOV CX,word ptr [BP + -0x2]
  006b:0570  CLD
  006b:0571  STOSB.REP ES:DI
  006b:0573  LES AX,[BP + -0xa]
  006b:0576  PUSH ES
  006b:0577  LES BX,[BP + 0x4]
  006b:057a  MOV word ptr ES:[BX],AX
  006b:057d  POP DX
  006b:057e  MOV word ptr ES:[BX + 0x2],DX
  006b:0582  LES BX,[BP + -0xa]
  006b:0585  MOV byte ptr ES:[BX],0x1
  006b:0589  MOV AX,word ptr [BP + -0x2]
  006b:058c  LES BX,[BP + -0xa]
  006b:058f  MOV word ptr ES:[BX + 0x1],AX
  006b:0593  LES BX,[BP + -0xa]
  006b:0596  MOV byte ptr ES:[BX + 0x3],0x1
  006b:059b  LES BX,[BP + -0xa]
  006b:059e  MOV byte ptr ES:[BX + 0x4],0x0
  006b:05a3  MOV AX,word ptr [BP + -0x4]
  006b:05a6  AND AX,0xbfff
  006b:05aa  LES BX,[BP + -0xa]
  006b:05ad  MOV word ptr ES:[BX + 0x7],AX
  006b:05b1  LES BX,[BP + -0xa]
  006b:05b4  MOV word ptr ES:[BX + 0x5],0xfffe
  006b:05ba  LES BX,[BP + -0xa]
  006b:05bd  MOV byte ptr ES:[BX + 0x9],0x0
  006b:05c2  MOV AX,word ptr [BP + 0x14]
  006b:05c5  LES BX,[BP + -0xa]
  006b:05c8  MOV word ptr ES:[BX + 0xa],AX
  006b:05cc  MOV AX,word ptr [BP + 0x12]
  006b:05cf  LES BX,[BP + -0xa]
  006b:05d2  MOV word ptr ES:[BX + 0xc],AX
  006b:05d6  LES BX,[BP + -0xa]
  006b:05d9  MOV byte ptr ES:[BX + 0xe],0x0
  006b:05de  MOV AX,word ptr [BP + -0x2]
  006b:05e1  SUB AX,0xe
  006b:05e5  LES BX,[BP + -0xa]
  006b:05e8  MOV word ptr ES:[BX + 0xf],AX
  006b:05ec  CMP byte ptr [BP + 0xe],0x2
  006b:05f0  JZ 0x006b:05f5
  006b:05f2  JMP 0x006b:0614
  006b:05f5  LES BX,[BP + -0xa]
  006b:05f8  MOV byte ptr ES:[BX + 0x11],0x2
  006b:05fd  MOV AX,word ptr [BP + -0x6]
  006b:0600  LES BX,[BP + -0xa]
  006b:0603  MOV word ptr ES:[BX + 0x12],AX
  006b:0607  MOV AX,word ptr [BP + 0x10]
  006b:060a  LES BX,[BP + -0xa]
  006b:060d  MOV word ptr ES:[BX + 0x14],AX
  006b:0611  JMP 0x006b:0630
  006b:0614  LES BX,[BP + -0xa]
  006b:0617  MOV byte ptr ES:[BX + 0x11],0x1
  006b:061c  MOV AX,word ptr [BP + 0x10]
  006b:061f  LES BX,[BP + -0xa]
  006b:0622  MOV word ptr ES:[BX + 0x12],AX
  006b:0626  MOV AX,word ptr [BP + -0x6]
  006b:0629  LES BX,[BP + -0xa]
  006b:062c  MOV word ptr ES:[BX + 0x14],AX
  006b:0630  CMP word ptr [BP + -0xc],0x0
  006b:0634  JZ 0x006b:0639
  006b:0636  JMP 0x006b:063f
  006b:0639  MOV AX,word ptr [BP + 0x10]
  006b:063c  MOV word ptr [BP + -0xc],AX
  006b:063f  LES BX,[BP + -0xa]
  006b:0642  LEA AX,[BX + 0x16]
  006b:0645  MOV word ptr [BP + -0x10],AX
  006b:0648  MOV word ptr [BP + -0xe],ES
  006b:064b  CMP word ptr [BP + -0x6],0x0
  006b:064f  JNZ 0x006b:0654
  006b:0651  JMP 0x006b:06a4
  006b:0654  LES BX,[BP + 0xa]
  006b:0657  PUSH ES
  006b:0658  PUSH BX
  006b:0659  MOV AX,word ptr [BP + -0x6]
  006b:065c  DEC AX
  006b:065d  MUL word ptr [BP + 0x10]
  006b:0660  PUSH AX
  006b:0661  CALLF 0x01e2:0002
  006b:0666  MOV word ptr [BP + -0x14],BX
  006b:0669  MOV word ptr [BP + -0x12],ES
  006b:066c  LES BX,[BP + -0x14]
  006b:066f  PUSH ES
  006b:0670  PUSH BX
  006b:0671  LES BX,[BP + -0x10]
  006b:0674  PUSH ES
  006b:0675  PUSH BX
  006b:0676  PUSH word ptr [BP + -0xc]
  006b:0679  CALLF 0x0194:0002
  006b:067e  LES BX,[BP + -0x10]
  006b:0681  PUSH ES
  006b:0682  PUSH BX
  006b:0683  MOV AX,word ptr [BP + 0x10]
  006b:0686  SHL AX,0x1
  006b:0688  PUSH AX
  006b:0689  CALLF 0x01e2:0002
  006b:068e  MOV word ptr [BP + -0x10],BX
  006b:0691  MOV word ptr [BP + -0xe],ES
  006b:0694  MOV AX,word ptr [BP + 0x10]
  006b:0697  MOV word ptr [BP + -0xc],AX
  006b:069a  MOV AX,word ptr [BP + -0x6]
  006b:069d  DEC AX
  006b:069e  MOV word ptr [BP + -0x6],AX
  006b:06a1  JMP 0x006b:064b
  006b:06a4  MOV AX,0x2
  006b:06a7  MOV SP,BP
  006b:06a9  POP BP
  006b:06aa  RET 0x16

FUN_006b_06ad:
  006b:06ad  PUSH BP
  006b:06ae  MOV BP,SP
  006b:06b0  SUB SP,0x12
  006b:06b4  LES BX,[BP + 0xe]
  006b:06b7  LES AX,ES:[BX + 0x2]
  006b:06bb  MOV word ptr [BP + -0x4],AX
  006b:06be  MOV word ptr [BP + -0x2],ES
  006b:06c1  LEA AX,[BP + -0x11]
  006b:06c4  PUSH SS
  006b:06c5  PUSH AX
  006b:06c6  CALLF 0x01ee:0002
  006b:06cb  CMP AX,0x2
  006b:06cf  JZ 0x006b:06d4
  006b:06d1  JMP 0x006b:06e3
  006b:06d4  LEA AX,[BP + -0x11]
  006b:06d7  PUSH SS
  006b:06d8  PUSH AX
  006b:06d9  LES BX,[BP + 0xa]
  006b:06dc  PUSH ES
  006b:06dd  PUSH BX
  006b:06de  CALLF 0x01ee:00e9
  006b:06e3  MOV word ptr [BP + -0x6],0x10
  006b:06e8  MOV AX,word ptr [BP + 0x8]
  006b:06eb  SUB AX,word ptr [BP + -0x6]
  006b:06ee  MOV AL,AH
  006b:06f0  MOV byte ptr [BP + -0xb],AL
  006b:06f3  LES BX,[BP + -0x4]
  006b:06f6  LES BX,ES:[BX + 0x6e]
  006b:06fa  PUSH ES
  006b:06fb  PUSH BX
  006b:06fc  LES BX,[BP + 0xa]
  006b:06ff  MOV SI,word ptr [BP + -0x6]
  006b:0702  LEA AX,[BX + SI]
  006b:0704  PUSH ES
  006b:0705  PUSH AX
  006b:0706  LEA AX,[BP + -0xb]
  006b:0709  PUSH SS
  006b:070a  PUSH AX
  006b:070b  CALLF 0x01f1:00b4
  006b:0710  CMP AX,0xffff
  006b:0714  JLE 0x006b:0719
  006b:0716  JMP 0x006b:0722
  006b:0719  MOV AX,0xfec9
  006b:071c  MOV SP,BP
  006b:071e  POP BP
  006b:071f  RET 0xe
  006b:0722  MOV AL,byte ptr [BP + -0xb]
  006b:0725  MOV AH,0x0
  006b:0727  ADD AX,word ptr [BP + -0x6]
  006b:072a  INC AX
  006b:072b  MOV word ptr [BP + -0x6],AX
  006b:072e  CMP AX,word ptr [BP + 0x8]
  006b:0731  JNC 0x006b:0736
  006b:0733  JMP 0x006b:073f
  006b:0736  MOV AX,0xfe45
  006b:0739  MOV SP,BP
  006b:073b  POP BP
  006b:073c  RET 0xe
  006b:073f  MOV AX,word ptr [BP + 0x8]
  006b:0742  SUB AX,word ptr [BP + -0x6]
  006b:0745  MOV AL,AH
  006b:0747  MOV byte ptr [BP + -0xb],AL
  006b:074a  LES BX,[BP + -0x4]
  006b:074d  LES BX,ES:[BX + 0x6e]
  006b:0751  PUSH ES
  006b:0752  PUSH BX
  006b:0753  LES BX,[BP + 0xa]
  006b:0756  MOV SI,word ptr [BP + -0x6]
  006b:0759  LEA AX,[BX + SI]
  006b:075b  PUSH ES
  006b:075c  PUSH AX
  006b:075d  LEA AX,[BP + -0xb]
  006b:0760  PUSH SS
  006b:0761  PUSH AX
  006b:0762  CALLF 0x01f1:0036
  006b:0767  CMP AX,0xffff
  006b:076b  JLE 0x006b:0770
  006b:076d  JMP 0x006b:0779
  006b:0770  MOV AX,0xfec9
  006b:0773  MOV SP,BP
  006b:0775  POP BP
  006b:0776  RET 0xe
  006b:0779  LES BX,[BP + 0xa]
  006b:077c  MOV SI,word ptr [BP + -0x6]
  006b:077f  LEA DI,[BX + SI]
  006b:0781  MOV AL,0x2e
  006b:0783  MOV CL,byte ptr [BP + -0xb]
  006b:0786  MOV CH,0x0
  006b:0788  CLD
  006b:0789  MOV DX,CX
  006b:078b  JCXZ 0x006b:0793
  006b:078d  SCASB.REPNE ES:DI
  006b:078f  JNZ 0x006b:0789
  006b:0791  SUB DX,CX
  006b:0793  DEC DX
  006b:0794  CMP DX,0xffff
  006b:0798  JZ 0x006b:079d
  006b:079a  JMP 0x006b:07ff
  006b:079d  MOV AL,byte ptr [BP + -0xb]
  006b:07a0  MOV AH,0x0
  006b:07a2  ADD AX,word ptr [BP + -0x6]
  006b:07a5  MOV word ptr [BP + -0x6],AX
  006b:07a8  MOV AX,word ptr [BP + -0x6]
  006b:07ab  ADD AX,0x5
  006b:07af  CMP AX,word ptr [BP + 0x8]
  006b:07b2  JNC 0x006b:07b7
  006b:07b4  JMP 0x006b:07c0
  006b:07b7  MOV AX,0xfe45
  006b:07ba  MOV SP,BP
  006b:07bc  POP BP
  006b:07bd  RET 0xe
  006b:07c0  LES BX,[BP + -0x4]
  006b:07c3  MOV AL,byte ptr ES:[BX]
  006b:07c6  RCR AL,0x1
  006b:07c8  JC 0x006b:07cd
  006b:07ca  JMP 0x006b:07e1
  006b:07cd  LES BX,[BP + 0xa]
  006b:07d0  MOV SI,word ptr [BP + -0x6]
  006b:07d3  LEA DI,[BX + SI]
  006b:07d5  MOV SI,0x4d
  006b:07d8  MOV CX,0x5
  006b:07db  CLD
  006b:07dc  MOVSB.REP ES:DI,SI
  006b:07de  JMP 0x006b:07f2
  006b:07e1  LES BX,[BP + 0xa]
  006b:07e4  MOV SI,word ptr [BP + -0x6]
  006b:07e7  LEA DI,[BX + SI]
  006b:07e9  MOV SI,0x52
  006b:07ec  MOV CX,0x5
  006b:07ef  CLD
  006b:07f0  MOVSB.REP ES:DI,SI
  006b:07f2  MOV AX,word ptr [BP + -0x6]
  006b:07f5  ADD AX,0x5
  006b:07f9  MOV word ptr [BP + -0x6],AX
  006b:07fc  JMP 0x006b:080a
  006b:07ff  MOV AL,byte ptr [BP + -0xb]
  006b:0802  MOV AH,0x0
  006b:0804  ADD AX,word ptr [BP + -0x6]
  006b:0807  MOV word ptr [BP + -0x6],AX
  006b:080a  MOV AX,word ptr [BP + -0x6]
  006b:080d  LES BX,[BP + 0x4]
  006b:0810  MOV word ptr ES:[BX],AX
  006b:0813  MOV AX,0x2
  006b:0816  MOV SP,BP
  006b:0818  POP BP
  006b:0819  RET 0xe

FUN_006b_081c:
  006b:081c  PUSH BP
  006b:081d  MOV BP,SP
  006b:081f  SUB SP,0xa
  006b:0823  LES BX,[BP + 0x6]
  006b:0826  MOV AX,word ptr ES:[BX + 0x4]
  006b:082a  MOV word ptr [BP + -0x2],AX
  006b:082d  MOV AX,word ptr [BP + 0x4]
  006b:0830  LES BX,[BP + 0x6]
  006b:0833  XOR DX,DX
  006b:0835  DIV word ptr ES:[BX + 0x4]
  006b:0839  MOV word ptr [BP + -0x4],AX
  006b:083c  MOV AX,word ptr [BP + 0x4]
  006b:083f  LES BX,[BP + 0x6]
  006b:0842  XOR DX,DX
  006b:0844  DIV word ptr ES:[BX + 0x4]
  006b:0848  OR DX,DX
  006b:084a  JNZ 0x006b:084f
  006b:084c  JMP 0x006b:0856
  006b:084f  MOV AX,word ptr [BP + -0x4]
  006b:0852  INC AX
  006b:0853  MOV word ptr [BP + -0x4],AX
  006b:0856  LES BX,[BP + 0x6]
  006b:0859  PUSH ES
  006b:085a  PUSH BX
  006b:085b  LES BX,[BP + 0x6]
  006b:085e  PUSH word ptr ES:[BX + 0x4]
  006b:0862  MOV AX,word ptr [BP + -0x4]
  006b:0865  LES BX,[BP + 0x6]
  006b:0868  ADD AX,word ptr ES:[BX + 0x6]
  006b:086c  PUSH AX
  006b:086d  LEA AX,[BP + -0x9]
  006b:0870  PUSH SS
  006b:0871  PUSH AX
  006b:0872  CALL 0x006b:0bda
  006b:0875  LES BX,[BP + 0x6]
  006b:0878  MOV AX,word ptr ES:[BX + 0x6]
  006b:087c  MOV word ptr [BP + -0x8],AX
  006b:087f  MOV AX,word ptr [BP + 0x4]
  006b:0882  LES BX,[BP + 0x6]
  006b:0885  XOR DX,DX
  006b:0887  DIV word ptr ES:[BX + 0x6]
  006b:088b  MOV word ptr [BP + -0x6],AX
  006b:088e  MOV AX,word ptr [BP + 0x4]
  006b:0891  LES BX,[BP + 0x6]
  006b:0894  XOR DX,DX
  006b:0896  DIV word ptr ES:[BX + 0x6]
  006b:089a  OR DX,DX
  006b:089c  JNZ 0x006b:08a1
  006b:089e  JMP 0x006b:08a8
  006b:08a1  MOV AX,word ptr [BP + -0x6]
  006b:08a4  INC AX
  006b:08a5  MOV word ptr [BP + -0x6],AX
  006b:08a8  LES BX,[BP + 0x6]
  006b:08ab  PUSH ES
  006b:08ac  PUSH BX
  006b:08ad  MOV AX,word ptr [BP + -0x6]
  006b:08b0  LES BX,[BP + 0x6]
  006b:08b3  ADD AX,word ptr ES:[BX + 0x4]
  006b:08b7  PUSH AX
  006b:08b8  LES BX,[BP + 0x6]
  006b:08bb  PUSH word ptr ES:[BX + 0x6]
  006b:08bf  LEA AX,[BP + -0xa]
  006b:08c2  PUSH SS
  006b:08c3  PUSH AX
  006b:08c4  CALL 0x006b:0bda
  006b:08c7  MOV AL,byte ptr [BP + -0x9]
  006b:08ca  CMP AL,byte ptr [BP + -0xa]
  006b:08cd  JC 0x006b:08d2
  006b:08cf  JMP 0x006b:08f1
  006b:08d2  MOV AX,word ptr [BP + -0x2]
  006b:08d5  LES BX,[BP + 0x6]
  006b:08d8  MOV word ptr ES:[BX + 0x3b],AX
  006b:08dc  MOV AX,word ptr [BP + -0x4]
  006b:08df  LES BX,[BP + 0x6]
  006b:08e2  MOV word ptr ES:[BX + 0x3d],AX
  006b:08e6  LES BX,[BP + 0x6]
  006b:08e9  MOV byte ptr ES:[BX + 0x3f],0x0
  006b:08ee  JMP 0x006b:090d
  006b:08f1  MOV AX,word ptr [BP + -0x6]
  006b:08f4  LES BX,[BP + 0x6]
  006b:08f7  MOV word ptr ES:[BX + 0x3b],AX
  006b:08fb  MOV AX,word ptr [BP + -0x8]
  006b:08fe  LES BX,[BP + 0x6]
  006b:0901  MOV word ptr ES:[BX + 0x3d],AX
  006b:0905  LES BX,[BP + 0x6]
  006b:0908  MOV byte ptr ES:[BX + 0x3f],0x1
  006b:090d  MOV SP,BP
  006b:090f  POP BP
  006b:0910  RET 0x6

FUN_006b_0913:
  006b:0913  PUSH BP
  006b:0914  MOV BP,SP
  006b:0916  SUB SP,0xe
  006b:091a  LEA AX,[BP + -0x4]
  006b:091d  PUSH SS
  006b:091e  PUSH AX
  006b:091f  MOV AX,0x0
  006b:0922  PUSH AX
  006b:0923  MOV AX,0x1000
  006b:0926  PUSH AX
  006b:0927  MOV AX,0x0
  006b:092a  PUSH AX
  006b:092b  CALLF 0x01fa:0087
  006b:0930  CMP AX,0xffff
  006b:0934  JLE 0x006b:0939
  006b:0936  JMP 0x006b:0942
  006b:0939  MOV AX,0xfe87
  006b:093c  MOV SP,BP
  006b:093e  POP BP
  006b:093f  RET 0xc
  006b:0942  MOV AL,0x20
  006b:0944  LES DI,[BP + -0x4]
  006b:0947  MOV CX,0x1000
  006b:094a  CLD
  006b:094b  STOSB.REP ES:DI
  006b:094d  LES BX,[BP + 0xc]
  006b:0950  PUSH ES
  006b:0951  PUSH BX
  006b:0952  LES BX,[BP + -0x4]
  006b:0955  PUSH ES
  006b:0956  PUSH BX
  006b:0957  MOV AX,0x1000
  006b:095a  PUSH AX
  006b:095b  LEA AX,[BP + -0x6]
  006b:095e  PUSH SS
  006b:095f  PUSH AX
  006b:0960  CALL 0x006b:06ad
  006b:0963  MOV word ptr [BP + -0xe],AX
  006b:0966  CMP AX,0xffff
  006b:096a  JLE 0x006b:096f
  006b:096c  JMP 0x006b:0985
  006b:096f  LES BX,[BP + -0x4]
  006b:0972  PUSH ES
  006b:0973  PUSH BX
  006b:0974  CALLF 0x01fa:0090
  006b:0979  MOV word ptr [BP + -0xc],AX
  006b:097c  MOV AX,word ptr [BP + -0xe]
  006b:097f  MOV SP,BP
  006b:0981  POP BP
  006b:0982  RET 0xc
  006b:0985  LES BX,[BP + 0x8]
  006b:0988  PUSH ES
  006b:0989  PUSH BX
  006b:098a  PUSH word ptr [BP + -0x6]
  006b:098d  CALL 0x006b:081c
  006b:0990  LES BX,[BP + 0x8]
  006b:0993  CMP byte ptr ES:[BX + 0x3f],0x0
  006b:0998  JZ 0x006b:099d
  006b:099a  JMP 0x006b:09d2
  006b:099d  LES BX,[BP + 0xc]
  006b:09a0  PUSH ES
  006b:09a1  PUSH BX
  006b:09a2  LES BX,[BP + 0x8]
  006b:09a5  PUSH word ptr ES:[BX]
  006b:09a8  LES BX,[BP + 0x8]
  006b:09ab  PUSH word ptr ES:[BX + 0x2]
  006b:09af  LES BX,[BP + 0x8]
  006b:09b2  PUSH word ptr ES:[BX + 0x4]
  006b:09b6  MOV AL,0x0
  006b:09b8  PUSH AX
  006b:09b9  LES BX,[BP + -0x4]
  006b:09bc  PUSH ES
  006b:09bd  PUSH BX
  006b:09be  PUSH word ptr [BP + -0x6]
  006b:09c1  LES BX,[BP + 0x8]
  006b:09c4  LEA AX,[BX + 0x29]
  006b:09c7  PUSH ES
  006b:09c8  PUSH AX
  006b:09c9  CALL 0x006b:0488
  006b:09cc  MOV word ptr [BP + -0xe],AX
  006b:09cf  JMP 0x006b:0a04
  006b:09d2  LES BX,[BP + 0xc]
  006b:09d5  PUSH ES
  006b:09d6  PUSH BX
  006b:09d7  LES BX,[BP + 0x8]
  006b:09da  PUSH word ptr ES:[BX]
  006b:09dd  LES BX,[BP + 0x8]
  006b:09e0  PUSH word ptr ES:[BX + 0x2]
  006b:09e4  LES BX,[BP + 0x8]
  006b:09e7  PUSH word ptr ES:[BX + 0x6]
  006b:09eb  MOV AL,0x2
  006b:09ed  PUSH AX
  006b:09ee  LES BX,[BP + -0x4]
  006b:09f1  PUSH ES
  006b:09f2  PUSH BX
  006b:09f3  PUSH word ptr [BP + -0x6]
  006b:09f6  LES BX,[BP + 0x8]
  006b:09f9  LEA AX,[BX + 0x29]
  006b:09fc  PUSH ES
  006b:09fd  PUSH AX
  006b:09fe  CALL 0x006b:0488
  006b:0a01  MOV word ptr [BP + -0xe],AX
  006b:0a04  CMP word ptr [BP + -0xe],0xffff
  006b:0a09  JLE 0x006b:0a0e
  006b:0a0b  JMP 0x006b:0a24
  006b:0a0e  LES BX,[BP + -0x4]
  006b:0a11  PUSH ES
  006b:0a12  PUSH BX
  006b:0a13  CALLF 0x01fa:0090
  006b:0a18  MOV word ptr [BP + -0xc],AX
  006b:0a1b  MOV AX,word ptr [BP + -0xe]
  006b:0a1e  MOV SP,BP
  006b:0a20  POP BP
  006b:0a21  RET 0xc
  006b:0a24  LES BX,[BP + 0x8]
  006b:0a27  LES AX,ES:[BX + 0x29]
  006b:0a2b  MOV word ptr [BP + -0xa],AX
  006b:0a2e  MOV word ptr [BP + -0x8],ES
  006b:0a31  LES BX,[BP + 0x8]
  006b:0a34  MOV AX,word ptr ES:[BX + 0x39]
  006b:0a38  LES BX,[BP + -0xa]
  006b:0a3b  ADD AX,word ptr ES:[BX + 0x14]
  006b:0a3f  LES BX,[BP + 0x8]
  006b:0a42  MOV word ptr ES:[BX + 0x39],AX
  006b:0a46  LES BX,[BP + -0x4]
  006b:0a49  PUSH ES
  006b:0a4a  PUSH BX
  006b:0a4b  CALLF 0x01fa:0090
  006b:0a50  CMP AX,0xffff
  006b:0a54  JLE 0x006b:0a59
  006b:0a56  JMP 0x006b:0a62
  006b:0a59  MOV AX,0xfeca
  006b:0a5c  MOV SP,BP
  006b:0a5e  POP BP
  006b:0a5f  RET 0xc
  006b:0a62  MOV AX,0x2
  006b:0a65  MOV SP,BP
  006b:0a67  POP BP
  006b:0a68  RET 0xc

FUN_006b_0a6b:
  006b:0a6b  PUSH BP
  006b:0a6c  MOV BP,SP
  006b:0a6e  SUB SP,0xc
  006b:0a72  MOV AX,word ptr [BP + 0x4]
  006b:0a75  LES BX,[BP + 0x6]
  006b:0a78  XOR DX,DX
  006b:0a7a  DIV word ptr ES:[BX + 0xc]
  006b:0a7e  LES BX,[BP + 0x6]
  006b:0a81  MOV byte ptr ES:[BX + 0xa],AL
  006b:0a85  MOV AX,word ptr [BP + 0x4]
  006b:0a88  LES BX,[BP + 0x6]
  006b:0a8b  XOR DX,DX
  006b:0a8d  DIV word ptr ES:[BX + 0xc]
  006b:0a91  OR DX,DX
  006b:0a93  JNZ 0x006b:0a98
  006b:0a95  JMP 0x006b:0aa8
  006b:0a98  LES BX,[BP + 0x6]
  006b:0a9b  MOV AL,byte ptr ES:[BX + 0xa]
  006b:0a9f  INC AL
  006b:0aa1  LES BX,[BP + 0x6]
  006b:0aa4  MOV byte ptr ES:[BX + 0xa],AL
  006b:0aa8  MOV SP,BP
  006b:0aaa  POP BP
  006b:0aab  RET 0x6

FUN_006b_0aae:
  006b:0aae  PUSH BP
  006b:0aaf  MOV BP,SP
  006b:0ab1  PUSH CX
  006b:0ab2  PUSH CX
  006b:0ab3  LES BX,[BP + 0x8]
  006b:0ab6  CMP byte ptr ES:[BX + 0xb],0x1
  006b:0abb  JZ 0x006b:0ac0
  006b:0abd  JMP 0x006b:0ae1
  006b:0ac0  LES BX,[BP + 0x8]
  006b:0ac3  PUSH ES
  006b:0ac4  PUSH BX
  006b:0ac5  LES BX,[BP + 0x8]
  006b:0ac8  MOV AL,byte ptr ES:[BX + 0x8]
  006b:0acc  MOV AH,0x0
  006b:0ace  MUL word ptr [BP + 0x6]
  006b:0ad1  MOV CX,0x7
  006b:0ad4  MUL CX
  006b:0ad6  MOV CX,0x8
  006b:0ad9  XOR DX,DX
  006b:0adb  DIV CX
  006b:0add  PUSH AX
  006b:0ade  CALL 0x006b:0a6b
  006b:0ae1  LES BX,[BP + 0x8]
  006b:0ae4  CMP byte ptr ES:[BX + 0xb],0x0
  006b:0ae9  JZ 0x006b:0aee
  006b:0aeb  JMP 0x006b:0b0f
  006b:0aee  LES BX,[BP + 0x8]
  006b:0af1  PUSH ES
  006b:0af2  PUSH BX
  006b:0af3  LES BX,[BP + 0x8]
  006b:0af6  MOV AL,byte ptr ES:[BX + 0x8]
  006b:0afa  MOV AH,0x0
  006b:0afc  MUL word ptr [BP + 0x4]
  006b:0aff  MOV CX,0x7
  006b:0b02  MUL CX
  006b:0b04  MOV CX,0x8
  006b:0b07  XOR DX,DX
  006b:0b09  DIV CX
  006b:0b0b  PUSH AX
  006b:0b0c  CALL 0x006b:0a6b
  006b:0b0f  LES BX,[BP + 0x8]
  006b:0b12  CMP byte ptr ES:[BX + 0xb],0xff
  006b:0b17  JNZ 0x006b:0b1c
  006b:0b19  JMP 0x006b:0b22
  006b:0b1c  MOV SP,BP
  006b:0b1e  POP BP
  006b:0b1f  RET 0x8
  006b:0b22  PUSH word ptr [BP + 0x6]
  006b:0b25  PUSH word ptr [BP + 0x4]
  006b:0b28  CALLF 0x01e2:0259
  006b:0b2d  LES BX,[BP + 0x8]
  006b:0b30  PUSH AX
  006b:0b31  MOV AL,byte ptr ES:[BX + 0x8]
  006b:0b35  MOV AH,0x0
  006b:0b37  POP CX
  006b:0b38  MUL CX
  006b:0b3a  MOV CX,0x7
  006b:0b3d  MUL CX
  006b:0b3f  MOV CX,0x8
  006b:0b42  XOR DX,DX
  006b:0b44  DIV CX
  006b:0b46  MOV word ptr [BP + -0x2],AX
  006b:0b49  PUSH word ptr [BP + 0x6]
  006b:0b4c  PUSH word ptr [BP + 0x4]
  006b:0b4f  CALLF 0x01e2:0240
  006b:0b54  LES BX,[BP + 0x8]
  006b:0b57  PUSH AX
  006b:0b58  MOV AL,byte ptr ES:[BX + 0x8]
  006b:0b5c  MOV AH,0x0
  006b:0b5e  POP CX
  006b:0b5f  MUL CX
  006b:0b61  MOV CX,0x7
  006b:0b64  MUL CX
  006b:0b66  MOV CX,0x8
  006b:0b69  XOR DX,DX
  006b:0b6b  DIV CX
  006b:0b6d  MOV word ptr [BP + -0x4],AX
  006b:0b70  LES BX,[BP + 0x8]
  006b:0b73  MOV AX,word ptr ES:[BX + 0xc]
  006b:0b77  CMP AX,word ptr [BP + -0x2]
  006b:0b7a  JNC 0x006b:0b7f
  006b:0b7c  JMP 0x006b:0bab
  006b:0b7f  MOV AX,word ptr [BP + 0x6]
  006b:0b82  CMP AX,word ptr [BP + 0x4]
  006b:0b85  JNC 0x006b:0b8a
  006b:0b87  JMP 0x006b:0b95
  006b:0b8a  LES BX,[BP + 0x8]
  006b:0b8d  MOV byte ptr ES:[BX + 0xb],0x1
  006b:0b92  JMP 0x006b:0b9d
  006b:0b95  LES BX,[BP + 0x8]
  006b:0b98  MOV byte ptr ES:[BX + 0xb],0x0
  006b:0b9d  LES BX,[BP + 0x8]
  006b:0ba0  PUSH ES
  006b:0ba1  PUSH BX
  006b:0ba2  PUSH word ptr [BP + -0x2]
  006b:0ba5  CALL 0x006b:0a6b
  006b:0ba8  JMP 0x006b:0bd4
  006b:0bab  MOV AX,word ptr [BP + 0x6]
  006b:0bae  CMP AX,word ptr [BP + 0x4]
  006b:0bb1  JNC 0x006b:0bb6
  006b:0bb3  JMP 0x006b:0bc1
  006b:0bb6  LES BX,[BP + 0x8]
  006b:0bb9  MOV byte ptr ES:[BX + 0xb],0x0
  006b:0bbe  JMP 0x006b:0bc9
  006b:0bc1  LES BX,[BP + 0x8]
  006b:0bc4  MOV byte ptr ES:[BX + 0xb],0x1
  006b:0bc9  LES BX,[BP + 0x8]
  006b:0bcc  PUSH ES
  006b:0bcd  PUSH BX
  006b:0bce  PUSH word ptr [BP + -0x4]
  006b:0bd1  CALL 0x006b:0a6b
  006b:0bd4  MOV SP,BP
  006b:0bd6  POP BP
  006b:0bd7  RET 0x8

FUN_006b_0bda:
  006b:0bda  PUSH BP
  006b:0bdb  MOV BP,SP
  006b:0bdd  SUB SP,0x6
  006b:0be1  LES BX,[BP + 0xc]
  006b:0be4  CMP byte ptr ES:[BX + 0xb],0x1
  006b:0be9  JZ 0x006b:0bee
  006b:0beb  JMP 0x006b:0c3c
  006b:0bee  LES BX,[BP + 0xc]
  006b:0bf1  MOV AL,byte ptr ES:[BX + 0x8]
  006b:0bf5  MOV AH,0x0
  006b:0bf7  MUL word ptr [BP + 0xa]
  006b:0bfa  MOV CX,0x7
  006b:0bfd  MUL CX
  006b:0bff  MOV CX,0x8
  006b:0c02  XOR DX,DX
  006b:0c04  DIV CX
  006b:0c06  MOV word ptr [BP + -0x4],AX
  006b:0c09  MOV AX,word ptr [BP + -0x4]
  006b:0c0c  LES BX,[BP + 0xc]
  006b:0c0f  XOR DX,DX
  006b:0c11  DIV word ptr ES:[BX + 0xc]
  006b:0c15  LES BX,[BP + 0x4]
  006b:0c18  MOV byte ptr ES:[BX],AL
  006b:0c1b  MOV AX,word ptr [BP + -0x4]
  006b:0c1e  LES BX,[BP + 0xc]
  006b:0c21  XOR DX,DX
  006b:0c23  DIV word ptr ES:[BX + 0xc]
  006b:0c27  OR DX,DX
  006b:0c29  JNZ 0x006b:0c2e
  006b:0c2b  JMP 0x006b:0c3c
  006b:0c2e  LES BX,[BP + 0x4]
  006b:0c31  MOV AL,byte ptr ES:[BX]
  006b:0c34  INC AL
  006b:0c36  LES BX,[BP + 0x4]
  006b:0c39  MOV byte ptr ES:[BX],AL
  006b:0c3c  LES BX,[BP + 0xc]
  006b:0c3f  CMP byte ptr ES:[BX + 0xb],0x0
  006b:0c44  JZ 0x006b:0c49
  006b:0c46  JMP 0x006b:0c97
  006b:0c49  LES BX,[BP + 0xc]
  006b:0c4c  MOV AL,byte ptr ES:[BX + 0x8]
  006b:0c50  MOV AH,0x0
  006b:0c52  MUL word ptr [BP + 0x8]
  006b:0c55  MOV CX,0x7
  006b:0c58  MUL CX
  006b:0c5a  MOV CX,0x8
  006b:0c5d  XOR DX,DX
  006b:0c5f  DIV CX
  006b:0c61  MOV word ptr [BP + -0x4],AX
  006b:0c64  MOV AX,word ptr [BP + -0x4]
  006b:0c67  LES BX,[BP + 0xc]
  006b:0c6a  XOR DX,DX
  006b:0c6c  DIV word ptr ES:[BX + 0xc]
  006b:0c70  LES BX,[BP + 0x4]
  006b:0c73  MOV byte ptr ES:[BX],AL
  006b:0c76  MOV AX,word ptr [BP + -0x4]
  006b:0c79  LES BX,[BP + 0xc]
  006b:0c7c  XOR DX,DX
  006b:0c7e  DIV word ptr ES:[BX + 0xc]
  006b:0c82  OR DX,DX
  006b:0c84  JNZ 0x006b:0c89
  006b:0c86  JMP 0x006b:0c97
  006b:0c89  LES BX,[BP + 0x4]
  006b:0c8c  MOV AL,byte ptr ES:[BX]
  006b:0c8f  INC AL
  006b:0c91  LES BX,[BP + 0x4]
  006b:0c94  MOV byte ptr ES:[BX],AL
  006b:0c97  LES BX,[BP + 0xc]
  006b:0c9a  CMP byte ptr ES:[BX + 0xb],0xff
  006b:0c9f  JNZ 0x006b:0ca4
  006b:0ca1  JMP 0x006b:0caa
  006b:0ca4  MOV SP,BP
  006b:0ca6  POP BP
  006b:0ca7  RET 0xc
  006b:0caa  PUSH word ptr [BP + 0xa]
  006b:0cad  PUSH word ptr [BP + 0x8]
  006b:0cb0  CALLF 0x01e2:0259
  006b:0cb5  LES BX,[BP + 0xc]
  006b:0cb8  PUSH AX
  006b:0cb9  MOV AL,byte ptr ES:[BX + 0x8]
  006b:0cbd  MOV AH,0x0
  006b:0cbf  POP CX
  006b:0cc0  MUL CX
  006b:0cc2  MOV CX,0x7
  006b:0cc5  MUL CX
  006b:0cc7  MOV CX,0x8
  006b:0cca  XOR DX,DX
  006b:0ccc  DIV CX
  006b:0cce  MOV word ptr [BP + -0x2],AX
  006b:0cd1  PUSH word ptr [BP + 0xa]
  006b:0cd4  PUSH word ptr [BP + 0x8]
  006b:0cd7  CALLF 0x01e2:0240
  006b:0cdc  LES BX,[BP + 0xc]
  006b:0cdf  PUSH AX
  006b:0ce0  MOV AL,byte ptr ES:[BX + 0x8]
  006b:0ce4  MOV AH,0x0
  006b:0ce6  POP CX
  006b:0ce7  MUL CX
  006b:0ce9  MOV CX,0x7
  006b:0cec  MUL CX
  006b:0cee  MOV CX,0x8
  006b:0cf1  XOR DX,DX
  006b:0cf3  DIV CX
  006b:0cf5  MOV word ptr [BP + -0x6],AX
  006b:0cf8  LES BX,[BP + 0xc]
  006b:0cfb  MOV AX,word ptr ES:[BX + 0xc]
  006b:0cff  CMP AX,word ptr [BP + -0x2]
  006b:0d02  JNC 0x006b:0d07
  006b:0d04  JMP 0x006b:0d3d
  006b:0d07  MOV AX,word ptr [BP + -0x2]
  006b:0d0a  LES BX,[BP + 0xc]
  006b:0d0d  XOR DX,DX
  006b:0d0f  DIV word ptr ES:[BX + 0xc]
  006b:0d13  LES BX,[BP + 0x4]
  006b:0d16  MOV byte ptr ES:[BX],AL
  006b:0d19  MOV AX,word ptr [BP + -0x2]
  006b:0d1c  LES BX,[BP + 0xc]
  006b:0d1f  XOR DX,DX
  006b:0d21  DIV word ptr ES:[BX + 0xc]
  006b:0d25  OR DX,DX
  006b:0d27  JNZ 0x006b:0d2c
  006b:0d29  JMP 0x006b:0d3a
  006b:0d2c  LES BX,[BP + 0x4]
  006b:0d2f  MOV AL,byte ptr ES:[BX]
  006b:0d32  INC AL
  006b:0d34  LES BX,[BP + 0x4]
  006b:0d37  MOV byte ptr ES:[BX],AL
  006b:0d3a  JMP 0x006b:0d70
  006b:0d3d  MOV AX,word ptr [BP + -0x6]
  006b:0d40  LES BX,[BP + 0xc]
  006b:0d43  XOR DX,DX
  006b:0d45  DIV word ptr ES:[BX + 0xc]
  006b:0d49  LES BX,[BP + 0x4]
  006b:0d4c  MOV byte ptr ES:[BX],AL
  006b:0d4f  MOV AX,word ptr [BP + -0x6]
  006b:0d52  LES BX,[BP + 0xc]
  006b:0d55  XOR DX,DX
  006b:0d57  DIV word ptr ES:[BX + 0xc]
  006b:0d5b  OR DX,DX
  006b:0d5d  JNZ 0x006b:0d62
  006b:0d5f  JMP 0x006b:0d70
  006b:0d62  LES BX,[BP + 0x4]
  006b:0d65  MOV AL,byte ptr ES:[BX]
  006b:0d68  INC AL
  006b:0d6a  LES BX,[BP + 0x4]
  006b:0d6d  MOV byte ptr ES:[BX],AL
  006b:0d70  MOV SP,BP
  006b:0d72  POP BP
  006b:0d73  RET 0xc

FUN_006b_0d76:
  006b:0d76  PUSH BP
  006b:0d77  MOV BP,SP
  006b:0d79  SUB SP,0xc
  006b:0d7d  LES BX,[BP + 0x8]
  006b:0d80  LES AX,ES:[BX + 0x2]
  006b:0d84  MOV word ptr [BP + -0x4],AX
  006b:0d87  MOV word ptr [BP + -0x2],ES
  006b:0d8a  LES BX,[BP + 0x8]
  006b:0d8d  LES AX,ES:[BX + 0x1a]
  006b:0d91  MOV word ptr [BP + -0x8],AX
  006b:0d94  MOV word ptr [BP + -0x6],ES
  006b:0d97  LES BX,[BP + -0x4]
  006b:0d9a  CMP byte ptr ES:[BX],0x0
  006b:0d9e  JZ 0x006b:0da3
  006b:0da0  JMP 0x006b:0dac
  006b:0da3  MOV AX,0x2
  006b:0da6  MOV SP,BP
  006b:0da8  POP BP
  006b:0da9  RET 0x8
  006b:0dac  LES BX,[BP + -0x8]
  006b:0daf  LES BX,ES:[BX]
  006b:0db2  PUSH ES
  006b:0db3  PUSH BX
  006b:0db4  LES BX,[BP + 0x4]
  006b:0db7  LEA AX,[BX + 0x6]
  006b:0dba  PUSH ES
  006b:0dbb  PUSH AX
  006b:0dbc  MOV AX,0x0
  006b:0dbf  PUSH AX
  006b:0dc0  LES BX,[BP + -0x8]
  006b:0dc3  LEA AX,[BX + 0x4]
  006b:0dc6  PUSH ES
  006b:0dc7  PUSH AX
  006b:0dc8  CALLF 0x01f3:00bd
  006b:0dcd  MOV word ptr [BP + -0xc],AX
  006b:0dd0  CMP word ptr [BP + -0xc],0xffff
  006b:0dd5  JLE 0x006b:0dda
  006b:0dd7  JMP 0x006b:0dfe
  006b:0dda  LES BX,[BP + -0x8]
  006b:0ddd  LES BX,ES:[BX]
  006b:0de0  PUSH ES
  006b:0de1  PUSH BX
  006b:0de2  LES BX,[BP + 0x4]
  006b:0de5  PUSH word ptr ES:[BX + 0x4]
  006b:0de9  PUSH word ptr ES:[BX + 0x2]
  006b:0ded  CALLF 0x01f3:002d
  006b:0df2  MOV word ptr [BP + -0xc],AX
  006b:0df5  MOV AX,0xfe81
  006b:0df8  MOV SP,BP
  006b:0dfa  POP BP
  006b:0dfb  RET 0x8
  006b:0dfe  LES BX,[BP + 0x8]
  006b:0e01  PUSH ES
  006b:0e02  PUSH BX
  006b:0e03  CALLF 0x017a:0d4a
  006b:0e08  MOV word ptr [BP + -0xc],AX
  006b:0e0b  LES BX,[BP + 0x8]
  006b:0e0e  LES AX,ES:[BX + 0x1a]
  006b:0e12  MOV word ptr [BP + -0x8],AX
  006b:0e15  MOV word ptr [BP + -0x6],ES
  006b:0e18  CMP word ptr [BP + -0xc],0xffff
  006b:0e1d  JLE 0x006b:0e22
  006b:0e1f  JMP 0x006b:0e2b
  006b:0e22  MOV AX,word ptr [BP + -0xc]
  006b:0e25  MOV SP,BP
  006b:0e27  POP BP
  006b:0e28  RET 0x8
  006b:0e2b  LES BX,[BP + 0x8]
  006b:0e2e  PUSH ES
  006b:0e2f  PUSH BX
  006b:0e30  CALLF 0x0031:00ac
  006b:0e35  MOV word ptr [BP + -0xc],AX
  006b:0e38  CMP AX,0xffff
  006b:0e3c  JLE 0x006b:0e41
  006b:0e3e  JMP 0x006b:0e4a
  006b:0e41  MOV AX,word ptr [BP + -0xc]
  006b:0e44  MOV SP,BP
  006b:0e46  POP BP
  006b:0e47  RET 0x8
  006b:0e4a  LES BX,[BP + 0x4]
  006b:0e4d  MOV AL,byte ptr ES:[BX]
  006b:0e50  LES BX,[BP + -0x4]
  006b:0e53  MOV byte ptr ES:[BX + 0x5],AL
  006b:0e57  LES BX,[BP + 0x4]
  006b:0e5a  MOV AL,byte ptr ES:[BX + 0x1]
  006b:0e5e  LES BX,[BP + -0x4]
  006b:0e61  MOV byte ptr ES:[BX + 0x6],AL
  006b:0e65  LES BX,[BP + -0x4]
  006b:0e68  MOV byte ptr ES:[BX + 0x4],0xff
  006b:0e6d  LES BX,[BP + 0x8]
  006b:0e70  PUSH ES
  006b:0e71  PUSH BX
  006b:0e72  MOV AL,0x0
  006b:0e74  PUSH AX
  006b:0e75  CALLF 0x0045:021e
  006b:0e7a  MOV word ptr [BP + -0xc],AX
  006b:0e7d  CMP AX,0xffff
  006b:0e81  JLE 0x006b:0e86
  006b:0e83  JMP 0x006b:0e8f
  006b:0e86  MOV AX,word ptr [BP + -0xc]
  006b:0e89  MOV SP,BP
  006b:0e8b  POP BP
  006b:0e8c  RET 0x8
  006b:0e8f  LES BX,[BP + -0x8]
  006b:0e92  LES BX,ES:[BX]
  006b:0e95  PUSH ES
  006b:0e96  PUSH BX
  006b:0e97  LES BX,[BP + -0x8]
  006b:0e9a  PUSH word ptr ES:[BX + 0x6]
  006b:0e9e  PUSH word ptr ES:[BX + 0x4]
  006b:0ea2  CALLF 0x01f3:002d
  006b:0ea7  MOV word ptr [BP + -0xc],AX
  006b:0eaa  LES BX,[BP + 0x4]
  006b:0ead  MOV AX,word ptr ES:[BX + 0x2]
  006b:0eb1  MOV DX,word ptr ES:[BX + 0x4]
  006b:0eb5  LES BX,[BP + -0x8]
  006b:0eb8  MOV word ptr ES:[BX + 0x4],AX
  006b:0ebc  MOV word ptr ES:[BX + 0x6],DX
  006b:0ec0  LES BX,[BP + 0x4]
  006b:0ec3  MOV AX,0x0
  006b:0ec6  MOV word ptr ES:[BX + 0x2],AX
  006b:0eca  MOV word ptr ES:[BX + 0x4],AX
  006b:0ece  CMP word ptr [BP + -0xc],0xffff
  006b:0ed3  JLE 0x006b:0ed8
  006b:0ed5  JMP 0x006b:0ee1
  006b:0ed8  MOV AX,0xfe7f
  006b:0edb  MOV SP,BP
  006b:0edd  POP BP
  006b:0ede  RET 0x8
  006b:0ee1  LES BX,[BP + -0x8]
  006b:0ee4  LES BX,ES:[BX]
  006b:0ee7  PUSH ES
  006b:0ee8  PUSH BX
  006b:0ee9  LES BX,[BP + 0x4]
  006b:0eec  LEA AX,[BX + 0x6]
  006b:0eef  PUSH ES
  006b:0ef0  PUSH AX
  006b:0ef1  CALLF 0x01f3:00d8
  006b:0ef6  MOV word ptr [BP + -0xc],AX
  006b:0ef9  CMP word ptr [BP + -0xc],0xffff
  006b:0efe  JLE 0x006b:0f03
  006b:0f00  JMP 0x006b:0f0c
  006b:0f03  MOV AX,0xfe7f
  006b:0f06  MOV SP,BP
  006b:0f08  POP BP
  006b:0f09  RET 0x8
  006b:0f0c  MOV AX,0x2
  006b:0f0f  MOV SP,BP
  006b:0f11  POP BP
  006b:0f12  RET 0x8

FUN_006b_0f15:
  006b:0f15  PUSH BP
  006b:0f16  MOV BP,SP
  006b:0f18  SUB SP,0xc
  006b:0f1c  LES BX,[BP + 0x8]
  006b:0f1f  LES AX,ES:[BX + 0x2]
  006b:0f23  MOV word ptr [BP + -0x4],AX
  006b:0f26  MOV word ptr [BP + -0x2],ES
  006b:0f29  LES BX,[BP + 0x8]
  006b:0f2c  LES AX,ES:[BX + 0x1a]
  006b:0f30  MOV word ptr [BP + -0x8],AX
  006b:0f33  MOV word ptr [BP + -0x6],ES
  006b:0f36  LES BX,[BP + -0x4]
  006b:0f39  CMP byte ptr ES:[BX],0x0
  006b:0f3d  JZ 0x006b:0f42
  006b:0f3f  JMP 0x006b:0f4b
  006b:0f42  MOV AX,0x2
  006b:0f45  MOV SP,BP
  006b:0f47  POP BP
  006b:0f48  RET 0x8
  006b:0f4b  LES BX,[BP + 0x4]
  006b:0f4e  LEA AX,[BX + 0x6]
  006b:0f51  PUSH ES
  006b:0f52  PUSH AX
  006b:0f53  CALLF 0x01fb:0000
  006b:0f58  MOV word ptr [BP + -0xa],AX
  006b:0f5b  CMP word ptr [BP + -0xa],0xffff
  006b:0f60  JLE 0x006b:0f65
  006b:0f62  JMP 0x006b:0f6e
  006b:0f65  MOV AX,0xfe82
  006b:0f68  MOV SP,BP
  006b:0f6a  POP BP
  006b:0f6b  RET 0x8
  006b:0f6e  LES BX,[BP + 0x8]
  006b:0f71  PUSH ES
  006b:0f72  PUSH BX
  006b:0f73  MOV AX,0x57
  006b:0f76  PUSH DS
  006b:0f77  PUSH AX
  006b:0f78  MOV AL,0x42
  006b:0f7a  PUSH AX
  006b:0f7b  LEA AX,[BP + -0xb]
  006b:0f7e  PUSH SS
  006b:0f7f  PUSH AX
  006b:0f80  CALLF 0x0019:0239
  006b:0f85  MOV word ptr [BP + -0xa],AX
  006b:0f88  CMP word ptr [BP + -0xa],0xffff
  006b:0f8d  JLE 0x006b:0f92
  006b:0f8f  JMP 0x006b:0f9b
  006b:0f92  MOV AX,word ptr [BP + -0xa]
  006b:0f95  MOV SP,BP
  006b:0f97  POP BP
  006b:0f98  RET 0x8
  006b:0f9b  LES BX,[BP + -0x8]
  006b:0f9e  LES BX,ES:[BX]
  006b:0fa1  PUSH ES
  006b:0fa2  PUSH BX
  006b:0fa3  LES BX,[BP + 0x4]
  006b:0fa6  LEA AX,[BX + 0x6]
  006b:0fa9  PUSH ES
  006b:0faa  PUSH AX
  006b:0fab  MOV AX,0xffff
  006b:0fae  PUSH AX
  006b:0faf  PUSH word ptr [BP + -0xb]
  006b:0fb2  MOV AX,0xeee
  006b:0fb5  PUSH AX
  006b:0fb6  CALLF 0x01f3:00ab
  006b:0fbb  MOV word ptr [BP + -0xa],AX
  006b:0fbe  CMP word ptr [BP + -0xa],0xffff
  006b:0fc3  JLE 0x006b:0fc8
  006b:0fc5  JMP 0x006b:0fd1
  006b:0fc8  MOV AX,0xfe80
  006b:0fcb  MOV SP,BP
  006b:0fcd  POP BP
  006b:0fce  RET 0x8
  006b:0fd1  LES BX,[BP + -0x8]
  006b:0fd4  MOV AX,word ptr ES:[BX + 0x4]
  006b:0fd8  MOV DX,word ptr ES:[BX + 0x6]
  006b:0fdc  LES BX,[BP + 0x4]
  006b:0fdf  MOV word ptr ES:[BX + 0x2],AX
  006b:0fe3  MOV word ptr ES:[BX + 0x4],DX
  006b:0fe7  LES BX,[BP + -0x8]
  006b:0fea  MOV AX,0x0
  006b:0fed  MOV word ptr ES:[BX + 0x4],AX
  006b:0ff1  MOV word ptr ES:[BX + 0x6],AX
  006b:0ff5  LES BX,[BP + -0x8]
  006b:0ff8  LES BX,ES:[BX]
  006b:0ffb  PUSH ES
  006b:0ffc  PUSH BX
  006b:0ffd  LES BX,[BP + 0x4]
  006b:1000  LEA AX,[BX + 0x6]
  006b:1003  PUSH ES
  006b:1004  PUSH AX
  006b:1005  MOV AX,0x1
  006b:1008  PUSH AX
  006b:1009  LES BX,[BP + -0x8]
  006b:100c  LEA AX,[BX + 0x4]
  006b:100f  PUSH ES
  006b:1010  PUSH AX
  006b:1011  CALLF 0x01f3:00bd
  006b:1016  MOV word ptr [BP + -0xa],AX
  006b:1019  CMP word ptr [BP + -0xa],0xffff
  006b:101e  JLE 0x006b:1023
  006b:1020  JMP 0x006b:1050
  006b:1023  LES BX,[BP + 0x4]
  006b:1026  MOV AX,word ptr ES:[BX + 0x2]
  006b:102a  MOV DX,word ptr ES:[BX + 0x4]
  006b:102e  LES BX,[BP + -0x8]
  006b:1031  MOV word ptr ES:[BX + 0x4],AX
  006b:1035  MOV word ptr ES:[BX + 0x6],DX
  006b:1039  LES BX,[BP + 0x4]
  006b:103c  MOV AX,0x0
  006b:103f  MOV word ptr ES:[BX + 0x2],AX
  006b:1043  MOV word ptr ES:[BX + 0x4],AX
  006b:1047  MOV AX,0xfe81
  006b:104a  MOV SP,BP
  006b:104c  POP BP
  006b:104d  RET 0x8
  006b:1050  LES BX,[BP + -0x4]
  006b:1053  MOV AL,byte ptr ES:[BX + 0x5]
  006b:1057  LES BX,[BP + 0x4]
  006b:105a  MOV byte ptr ES:[BX],AL
  006b:105d  LES BX,[BP + -0x4]
  006b:1060  MOV AL,byte ptr ES:[BX + 0x6]
  006b:1064  LES BX,[BP + 0x4]
  006b:1067  MOV byte ptr ES:[BX + 0x1],AL
  006b:106b  LES BX,[BP + 0x8]
  006b:106e  PUSH ES
  006b:106f  PUSH BX
  006b:1070  CALLF 0x018c:1007
  006b:1075  MOV word ptr [BP + -0xa],AX
  006b:1078  LES BX,[BP + 0x8]
  006b:107b  LES AX,ES:[BX + 0x1a]
  006b:107f  MOV word ptr [BP + -0x8],AX
  006b:1082  MOV word ptr [BP + -0x6],ES
  006b:1085  LES BX,[BP + -0x8]
  006b:1088  LES BX,ES:[BX]
  006b:108b  PUSH ES
  006b:108c  PUSH BX
  006b:108d  LES BX,[BP + -0x8]
  006b:1090  PUSH word ptr ES:[BX + 0x6]
  006b:1094  PUSH word ptr ES:[BX + 0x4]
  006b:1098  CALLF 0x01f3:002d
  006b:109d  CMP AX,0xffff
  006b:10a1  JLE 0x006b:10a6
  006b:10a3  JMP 0x006b:10b5
  006b:10a6  CMP word ptr [BP + -0xa],0xffff
  006b:10ab  JG 0x006b:10b0
  006b:10ad  JMP 0x006b:10b5
  006b:10b0  MOV word ptr [BP + -0xa],0xfee3
  006b:10b5  LES BX,[BP + -0x8]
  006b:10b8  MOV AX,0x0
  006b:10bb  MOV word ptr ES:[BX + 0x4],AX
  006b:10bf  MOV word ptr ES:[BX + 0x6],AX
  006b:10c3  CMP word ptr [BP + -0xa],0xffff
  006b:10c8  JLE 0x006b:10cd
  006b:10ca  JMP 0x006b:10d6
  006b:10cd  MOV AX,word ptr [BP + -0xa]
  006b:10d0  MOV SP,BP
  006b:10d2  POP BP
  006b:10d3  RET 0x8
  006b:10d6  LES BX,[BP + 0x8]
  006b:10d9  PUSH ES
  006b:10da  PUSH BX
  006b:10db  CALLF 0x017a:062b
  006b:10e0  MOV word ptr [BP + -0xa],AX
  006b:10e3  CMP word ptr [BP + -0xa],0xffff
  006b:10e8  JLE 0x006b:10ed
  006b:10ea  JMP 0x006b:10f6
  006b:10ed  MOV AX,word ptr [BP + -0xa]
  006b:10f0  MOV SP,BP
  006b:10f2  POP BP
  006b:10f3  RET 0x8
  006b:10f6  LES BX,[BP + 0x8]
  006b:10f9  PUSH ES
  006b:10fa  PUSH BX
  006b:10fb  CALLF 0x0031:021b
  006b:1100  MOV word ptr [BP + -0xa],AX
  006b:1103  CMP AX,0xffff
  006b:1107  JLE 0x006b:110c
  006b:1109  JMP 0x006b:1115
  006b:110c  MOV AX,word ptr [BP + -0xa]
  006b:110f  MOV SP,BP
  006b:1111  POP BP
  006b:1112  RET 0x8
  006b:1115  MOV AX,0x2
  006b:1118  MOV SP,BP
  006b:111a  POP BP
  006b:111b  RET 0x8

FUN_006b_111e:
  006b:111e  PUSH BP
  006b:111f  MOV BP,SP
  006b:1121  SUB SP,0x6
  006b:1125  LES BX,[BP + 0x6]
  006b:1128  LES AX,ES:[BX + 0x2]
  006b:112c  MOV word ptr [BP + -0x4],AX
  006b:112f  MOV word ptr [BP + -0x2],ES
  006b:1132  LES BX,[BP + -0x4]
  006b:1135  LES BX,ES:[BX + 0x82]
  006b:113a  PUSH ES
  006b:113b  PUSH BX
  006b:113c  CALLF 0x01e4:002e
  006b:1141  PUSH word ptr [BP + 0x4]
  006b:1144  MOV AX,word ptr [BP + 0x4]
  006b:1147  NEG AX
  006b:1149  ADD AX,0xff00
  006b:114d  PUSH AX
  006b:114e  MOV AX,0x0
  006b:1151  MOV DX,AX
  006b:1153  PUSH DX
  006b:1154  PUSH AX
  006b:1155  LES BX,[BP + -0x4]
  006b:1158  LES BX,ES:[BX + 0x82]
  006b:115d  PUSH ES
  006b:115e  PUSH BX
  006b:115f  MOV AX,0x2
  006b:1162  PUSH AX
  006b:1163  MOV AX,0x6
  006b:1166  PUSH AX
  006b:1167  CALLF 0x01fa:0132
  006b:116c  MOV byte ptr [BP + -0x5],AL
  006b:116f  CALLF 0x01fa:0000
  006b:1174  LES BX,[BP + -0x4]
  006b:1177  CMP byte ptr ES:[BX + 0xac],0xff
  006b:117d  JZ 0x006b:1182
  006b:117f  JMP 0x006b:11bd
  006b:1182  LES BX,[BP + -0x4]
  006b:1185  LES BX,ES:[BX + 0x6a]
  006b:1189  PUSH ES
  006b:118a  PUSH BX
  006b:118b  CALLF 0x01e4:002e
  006b:1190  PUSH word ptr [BP + 0x4]
  006b:1193  MOV AX,word ptr [BP + 0x4]
  006b:1196  NEG AX
  006b:1198  ADD AX,0xff00
  006b:119c  PUSH AX
  006b:119d  MOV AX,0x0
  006b:11a0  MOV DX,AX
  006b:11a2  PUSH DX
  006b:11a3  PUSH AX
  006b:11a4  LES BX,[BP + -0x4]
  006b:11a7  LES BX,ES:[BX + 0x6a]
  006b:11ab  PUSH ES
  006b:11ac  PUSH BX
  006b:11ad  MOV AX,0x2
  006b:11b0  PUSH AX
  006b:11b1  MOV AX,0x6
  006b:11b4  PUSH AX
  006b:11b5  CALLF 0x01fa:0132
  006b:11ba  MOV byte ptr [BP + -0x5],AL
  006b:11bd  MOV AX,0xfda3
  006b:11c0  MOV SP,BP
  006b:11c2  POP BP
  006b:11c3  RET 0x6

FUN_006b_11c6:
  006b:11c6  PUSH BP
  006b:11c7  MOV BP,SP
  006b:11c9  SUB SP,0x3e
  006b:11cd  LES BX,[BP + 0x8]
  006b:11d0  LES AX,ES:[BX + 0x2]
  006b:11d4  MOV word ptr [BP + -0x8],AX
  006b:11d7  MOV word ptr [BP + -0x6],ES
  006b:11da  LES BX,[BP + 0x4]
  006b:11dd  LES AX,ES:[BX + 0x2d]
  006b:11e1  MOV word ptr [BP + -0x4],AX
  006b:11e4  MOV word ptr [BP + -0x2],ES
  006b:11e7  LES BX,[BP + 0x8]
  006b:11ea  PUSH ES
  006b:11eb  PUSH BX
  006b:11ec  LEA AX,[BP + -0x3d]
  006b:11ef  PUSH SS
  006b:11f0  PUSH AX
  006b:11f1  CALL 0x006b:0f15
  006b:11f4  MOV word ptr [BP + -0xa],AX
  006b:11f7  CMP word ptr [BP + -0xa],0xffff
  006b:11fc  JLE 0x006b:1201
  006b:11fe  JMP 0x006b:120a
  006b:1201  MOV AX,word ptr [BP + -0xa]
  006b:1204  MOV SP,BP
  006b:1206  POP BP
  006b:1207  RET 0x8
  006b:120a  LES BX,[BP + -0x8]
  006b:120d  PUSH word ptr ES:[BX + 0x56]
  006b:1211  LES BX,[BP + -0x4]
  006b:1214  PUSH ES
  006b:1215  PUSH BX
  006b:1216  CALLF 0x01fa:0012
  006b:121b  CMP AX,0xffff
  006b:121f  JLE 0x006b:1224
  006b:1221  JMP 0x006b:123d
  006b:1224  LES BX,[BP + 0x8]
  006b:1227  PUSH ES
  006b:1228  PUSH BX
  006b:1229  LEA AX,[BP + -0x3d]
  006b:122c  PUSH SS
  006b:122d  PUSH AX
  006b:122e  CALL 0x006b:0d76
  006b:1231  MOV word ptr [BP + -0xa],AX
  006b:1234  MOV AX,0xfe1a
  006b:1237  MOV SP,BP
  006b:1239  POP BP
  006b:123a  RET 0x8
  006b:123d  LES BX,[BP + -0x4]
  006b:1240  CMP word ptr ES:[BX + 0x18],0xffff
  006b:1246  JLE 0x006b:124b
  006b:1248  JMP 0x006b:1270
  006b:124b  LES BX,[BP + 0x8]
  006b:124e  PUSH ES
  006b:124f  PUSH BX
  006b:1250  LEA AX,[BP + -0x3d]
  006b:1253  PUSH SS
  006b:1254  PUSH AX
  006b:1255  CALL 0x006b:0d76
  006b:1258  MOV word ptr [BP + -0xa],AX
  006b:125b  LES BX,[BP + 0x8]
  006b:125e  PUSH ES
  006b:125f  PUSH BX
  006b:1260  LES BX,[BP + -0x4]
  006b:1263  PUSH word ptr ES:[BX + 0x18]
  006b:1267  CALL 0x006b:111e
  006b:126a  MOV SP,BP
  006b:126c  POP BP
  006b:126d  RET 0x8
  006b:1270  LES BX,[BP + 0x8]
  006b:1273  PUSH ES
  006b:1274  PUSH BX
  006b:1275  LEA AX,[BP + -0x3d]
  006b:1278  PUSH SS
  006b:1279  PUSH AX
  006b:127a  CALL 0x006b:0d76
  006b:127d  MOV word ptr [BP + -0xa],AX
  006b:1280  CMP word ptr [BP + -0xa],0xffff
  006b:1285  JLE 0x006b:128a
  006b:1287  JMP 0x006b:1293
  006b:128a  MOV AX,word ptr [BP + -0xa]
  006b:128d  MOV SP,BP
  006b:128f  POP BP
  006b:1290  RET 0x8
  006b:1293  MOV AX,0x2
  006b:1296  MOV SP,BP
  006b:1298  POP BP
  006b:1299  RET 0x8

FUN_006b_129c:
  006b:129c  PUSH BP
  006b:129d  MOV BP,SP
  006b:129f  SUB SP,0xe
  006b:12a3  LES BX,[BP + 0xc]
  006b:12a6  LES AX,ES:[BX + 0x1a]
  006b:12aa  MOV word ptr [BP + -0xc],AX
  006b:12ad  MOV word ptr [BP + -0xa],ES
  006b:12b0  LES BX,[BP + 0x8]
  006b:12b3  MOV AX,word ptr ES:[BX + 0x1d]
  006b:12b7  OR AX,word ptr ES:[BX + 0x1b]
  006b:12bb  JZ 0x006b:12c0
  006b:12bd  JMP 0x006b:12e8
  006b:12c0  LES BX,[BP + -0xc]
  006b:12c3  LES BX,ES:[BX]
  006b:12c6  PUSH ES
  006b:12c7  PUSH BX
  006b:12c8  LES BX,[BP + 0x8]
  006b:12cb  LEA AX,[BX + 0x1b]
  006b:12ce  PUSH ES
  006b:12cf  PUSH AX
  006b:12d0  CALL 0x006b:040d
  006b:12d3  MOV word ptr [BP + -0xe],AX
  006b:12d6  CMP AX,0xffff
  006b:12da  JLE 0x006b:12df
  006b:12dc  JMP 0x006b:12e8
  006b:12df  MOV AX,word ptr [BP + -0xe]
  006b:12e2  MOV SP,BP
  006b:12e4  POP BP
  006b:12e5  RET 0xc
  006b:12e8  LES BX,[BP + 0x8]
  006b:12eb  LES AX,ES:[BX + 0x2d]
  006b:12ef  MOV word ptr [BP + -0x4],AX
  006b:12f2  MOV word ptr [BP + -0x2],ES
  006b:12f5  LES BX,[BP + -0x4]
  006b:12f8  MOV word ptr ES:[BX + 0x10],0x6
  006b:12fe  LES BX,[BP + 0x8]
  006b:1301  LES AX,ES:[BX + 0x1b]
  006b:1305  PUSH ES
  006b:1306  LES BX,[BP + -0x4]
  006b:1309  MOV word ptr ES:[BX + 0x28],AX
  006b:130d  POP DX
  006b:130e  MOV word ptr ES:[BX + 0x2a],DX
  006b:1312  LES BX,[BP + -0x4]
  006b:1315  MOV word ptr ES:[BX + 0x1c],0x0
  006b:131b  LES BX,[BP + -0x4]
  006b:131e  MOV word ptr ES:[BX + 0x1e],0x0
  006b:1324  LES BX,[BP + 0x4]
  006b:1327  MOV AX,word ptr ES:[BX + 0x8]
  006b:132b  LES BX,[BP + -0x4]
  006b:132e  MOV word ptr ES:[BX + 0x20],AX
  006b:1332  LES BX,[BP + 0x4]
  006b:1335  MOV AX,word ptr ES:[BX + 0xa]
  006b:1339  LES BX,[BP + -0x4]
  006b:133c  MOV word ptr ES:[BX + 0x22],AX
  006b:1340  LES BX,[BP + 0xc]
  006b:1343  LES AX,ES:[BX + 0x2]
  006b:1347  MOV word ptr [BP + -0x8],AX
  006b:134a  MOV word ptr [BP + -0x6],ES
  006b:134d  LES BX,[BP + -0x8]
  006b:1350  PUSH word ptr ES:[BX + 0x56]
  006b:1354  LES BX,[BP + -0x4]
  006b:1357  PUSH ES
  006b:1358  PUSH BX
  006b:1359  CALLF 0x01fa:0012
  006b:135e  CMP AX,0xffff
  006b:1362  JLE 0x006b:1367
  006b:1364  JMP 0x006b:1370
  006b:1367  MOV AX,0xfe1a
  006b:136a  MOV SP,BP
  006b:136c  POP BP
  006b:136d  RET 0xc
  006b:1370  LES BX,[BP + -0x4]
  006b:1373  CMP word ptr ES:[BX + 0x18],0xffff
  006b:1379  JLE 0x006b:137e
  006b:137b  JMP 0x006b:1393
  006b:137e  LES BX,[BP + 0xc]
  006b:1381  PUSH ES
  006b:1382  PUSH BX
  006b:1383  LES BX,[BP + -0x4]
  006b:1386  PUSH word ptr ES:[BX + 0x18]
  006b:138a  CALL 0x006b:111e
  006b:138d  MOV SP,BP
  006b:138f  POP BP
  006b:1390  RET 0xc
  006b:1393  MOV AX,0x2
  006b:1396  MOV SP,BP
  006b:1398  POP BP
  006b:1399  RET 0xc

FUN_006b_139c:
  006b:139c  PUSH BP
  006b:139d  MOV BP,SP
  006b:139f  SUB SP,0x16
  006b:13a3  LES BX,[BP + 0x8]
  006b:13a6  LES AX,ES:[BX + 0x1a]
  006b:13aa  MOV word ptr [BP + -0x4],AX
  006b:13ad  MOV word ptr [BP + -0x2],ES
  006b:13b0  LES BX,[BP + 0x4]
  006b:13b3  MOV AX,word ptr ES:[BX + 0x19]
  006b:13b7  OR AX,word ptr ES:[BX + 0x17]
  006b:13bb  JZ 0x006b:13c0
  006b:13bd  JMP 0x006b:13e8
  006b:13c0  LES BX,[BP + -0x4]
  006b:13c3  LES BX,ES:[BX]
  006b:13c6  PUSH ES
  006b:13c7  PUSH BX
  006b:13c8  LES BX,[BP + 0x4]
  006b:13cb  LEA AX,[BX + 0x17]
  006b:13ce  PUSH ES
  006b:13cf  PUSH AX
  006b:13d0  CALL 0x006b:040d
  006b:13d3  MOV word ptr [BP + -0x14],AX
  006b:13d6  CMP AX,0xffff
  006b:13da  JLE 0x006b:13df
  006b:13dc  JMP 0x006b:13e8
  006b:13df  MOV AX,word ptr [BP + -0x14]
  006b:13e2  MOV SP,BP
  006b:13e4  POP BP
  006b:13e5  RET 0x8
  006b:13e8  LES BX,[BP + 0x4]
  006b:13eb  LES BX,ES:[BX + 0x17]
  006b:13ef  PUSH ES
  006b:13f0  PUSH BX
  006b:13f1  MOV AL,0x2
  006b:13f3  PUSH AX
  006b:13f4  MOV AL,0x0
  006b:13f6  PUSH AX
  006b:13f7  LEA AX,[BP + -0x12]
  006b:13fa  PUSH SS
  006b:13fb  PUSH AX
  006b:13fc  CALLF 0x01f9:0000
  006b:1401  CMP AX,0xffff
  006b:1405  JLE 0x006b:140a
  006b:1407  JMP 0x006b:1413
  006b:140a  MOV AX,0xfda4
  006b:140d  MOV SP,BP
  006b:140f  POP BP
  006b:1410  RET 0x8
  006b:1413  LES BX,[BP + -0x12]
  006b:1416  PUSH ES
  006b:1417  PUSH BX
  006b:1418  LES BX,[BP + 0x4]
  006b:141b  LEA AX,[BX + 0x31]
  006b:141e  PUSH ES
  006b:141f  PUSH AX
  006b:1420  CALLF 0x01f4:0000
  006b:1425  CMP AX,0xffff
  006b:1429  JLE 0x006b:142e
  006b:142b  JMP 0x006b:1437
  006b:142e  MOV AX,0xfeb4
  006b:1431  MOV SP,BP
  006b:1433  POP BP
  006b:1434  RET 0x8
  006b:1437  LEA AX,[BP + -0x8]
  006b:143a  PUSH SS
  006b:143b  PUSH AX
  006b:143c  MOV AX,0x0
  006b:143f  PUSH AX
  006b:1440  MOV AX,0x88
  006b:1443  PUSH AX
  006b:1444  MOV AX,0x0
  006b:1447  PUSH AX
  006b:1448  CALLF 0x01fa:0087
  006b:144d  CMP AX,0xffff
  006b:1451  JLE 0x006b:1456
  006b:1453  JMP 0x006b:1470
  006b:1456  LES BX,[BP + 0x4]
  006b:1459  LES BX,ES:[BX + 0x31]
  006b:145d  PUSH ES
  006b:145e  PUSH BX
  006b:145f  CALLF 0x01f4:001b
  006b:1464  MOV word ptr [BP + -0x14],AX
  006b:1467  MOV AX,0xfe87
  006b:146a  MOV SP,BP
  006b:146c  POP BP
  006b:146d  RET 0x8
  006b:1470  MOV AL,0x0
  006b:1472  LES DI,[BP + -0x8]
  006b:1475  MOV CX,0x88
  006b:1478  CLD
  006b:1479  STOSB.REP ES:DI
  006b:147b  LES BX,[BP + -0x8]
  006b:147e  MOV word ptr ES:[BX],0x0
  006b:1483  LES BX,[BP + 0x4]
  006b:1486  MOV AL,byte ptr ES:[BX + 0x16]
  006b:148a  LES BX,[BP + -0x8]
  006b:148d  MOV byte ptr ES:[BX + 0x2],AL
  006b:1491  LES BX,[BP + -0x8]
  006b:1494  MOV byte ptr ES:[BX + 0x3],0x0
  006b:1499  LES BX,[BP + 0x4]
  006b:149c  CMP byte ptr ES:[BX + 0x3f],0x0
  006b:14a1  JZ 0x006b:14a6
  006b:14a3  JMP 0x006b:14cc
  006b:14a6  LES BX,[BP + 0x4]
  006b:14a9  MOV AX,word ptr ES:[BX + 0x6]
  006b:14ad  LES BX,[BP + 0x4]
  006b:14b0  ADD AX,word ptr ES:[BX + 0x3d]
  006b:14b4  LES BX,[BP + -0x8]
  006b:14b7  MOV word ptr ES:[BX + 0x4],AX
  006b:14bb  LES BX,[BP + 0x4]
  006b:14be  MOV AX,word ptr ES:[BX + 0x4]
  006b:14c2  LES BX,[BP + -0x8]
  006b:14c5  MOV word ptr ES:[BX + 0x6],AX
  006b:14c9  JMP 0x006b:14ef
  006b:14cc  LES BX,[BP + 0x4]
  006b:14cf  MOV AX,word ptr ES:[BX + 0x6]
  006b:14d3  LES BX,[BP + -0x8]
  006b:14d6  MOV word ptr ES:[BX + 0x4],AX
  006b:14da  LES BX,[BP + 0x4]
  006b:14dd  MOV AX,word ptr ES:[BX + 0x4]
  006b:14e1  LES BX,[BP + 0x4]
  006b:14e4  ADD AX,word ptr ES:[BX + 0x3b]
  006b:14e8  LES BX,[BP + -0x8]
  006b:14eb  MOV word ptr ES:[BX + 0x6],AX
  006b:14ef  LES BX,[BP + 0x4]
  006b:14f2  MOV AX,0x0
  006b:14f5  MOV word ptr ES:[BX + 0x35],AX
  006b:14f9  MOV word ptr ES:[BX + 0x37],AX
  006b:14fd  MOV word ptr [BP + -0xa],0x88
  006b:1502  LES BX,[BP + 0x4]
  006b:1505  LES BX,ES:[BX + 0x31]
  006b:1509  PUSH ES
  006b:150a  PUSH BX
  006b:150b  PUSH word ptr [BP + -0xa]
  006b:150e  LEA AX,[BP + -0xa]
  006b:1511  PUSH SS
  006b:1512  PUSH AX
  006b:1513  LES BX,[BP + 0x4]
  006b:1516  LEA AX,[BX + 0x35]
  006b:1519  PUSH ES
  006b:151a  PUSH AX
  006b:151b  LES BX,[BP + -0x8]
  006b:151e  PUSH ES
  006b:151f  PUSH BX
  006b:1520  CALLF 0x01f4:0012
  006b:1525  MOV word ptr [BP + -0x14],AX
  006b:1528  LES BX,[BP + -0x8]
  006b:152b  PUSH ES
  006b:152c  PUSH BX
  006b:152d  CALLF 0x01fa:0090
  006b:1532  MOV word ptr [BP + -0x16],AX
  006b:1535  CMP word ptr [BP + -0x14],0xffff
  006b:153a  JLE 0x006b:153f
  006b:153c  JMP 0x006b:154b
  006b:153f  MOV AX,0xfeb2
  006b:1542  MOV SP,BP
  006b:1544  POP BP
  006b:1545  RET 0x8
  006b:154b  CMP word ptr [BP + -0x16],0xffff
  006b:1550  JLE 0x006b:1555
  006b:1552  JMP 0x006b:155e
  006b:1555  MOV AX,0xfeca
  006b:1558  MOV SP,BP
  006b:155a  POP BP
  006b:155b  RET 0x8
  006b:155e  MOV AX,0x2
  006b:1561  MOV SP,BP
  006b:1563  POP BP
  006b:1564  RET 0x8

FUN_006b_1567:
  006b:1567  PUSH BP
  006b:1568  MOV BP,SP
  006b:156a  SUB SP,0x18
  006b:156e  LES BX,[BP + 0x1a]
  006b:1571  LES AX,ES:[BX + 0x1a]
  006b:1575  MOV word ptr [BP + -0x14],AX
  006b:1578  MOV word ptr [BP + -0x12],ES
  006b:157b  LES BX,[BP + 0x12]
  006b:157e  LES BX,ES:[BX + 0x10]
  006b:1582  PUSH ES
  006b:1583  PUSH BX
  006b:1584  CALLF 0x01f8:001b
  006b:1589  MOV AX,word ptr [BP + 0xc]
  006b:158c  DEC AX
  006b:158d  LES BX,[BP + 0x12]
  006b:1590  MUL word ptr ES:[BX + 0x8]
  006b:1594  MOV word ptr [BP + -0x2],AX
  006b:1597  LES BX,[BP + 0x16]
  006b:159a  CMP byte ptr ES:[BX + 0x3f],0x0
  006b:159f  JZ 0x006b:15a4
  006b:15a1  JMP 0x006b:1605
  006b:15a4  LES BX,[BP + 0x16]
  006b:15a7  MOV AX,word ptr ES:[BX + 0x4]
  006b:15ab  MOV DX,0x0
  006b:15ae  MOV CX,word ptr [BP + -0x2]
  006b:15b1  MOV DI,0x0
  006b:15b4  CALLF 0x01fc:0050
  006b:15b9  PUSH AX
  006b:15ba  MOV AX,word ptr [BP + 0xa]
  006b:15bd  DEC AX
  006b:15be  MOV DI,0x0
  006b:15c1  LES BX,[BP + 0x12]
  006b:15c4  MOV CX,word ptr ES:[BX + 0xa]
  006b:15c8  MOV SI,0x0
  006b:15cb  XCHG DI,DX
  006b:15cd  XCHG SI,DI
  006b:15cf  PUSH SI
  006b:15d0  CALLF 0x01fc:0050
  006b:15d5  POP DI
  006b:15d6  POP CX
  006b:15d7  ADD AX,CX
  006b:15d9  ADC DX,DI
  006b:15db  SHL AX,0x1
  006b:15dd  RCL DX,0x1
  006b:15df  ADD AX,word ptr [BP + 0x6]
  006b:15e2  ADC DX,word ptr [BP + 0x8]
  006b:15e5  MOV word ptr [BP + -0x6],AX
  006b:15e8  MOV word ptr [BP + -0x4],DX
  006b:15eb  LES BX,[BP + 0x16]
  006b:15ee  MOV AX,word ptr ES:[BX + 0x4]
  006b:15f2  SUB AX,word ptr [BP + 0x10]
  006b:15f5  MOV DX,0x0
  006b:15f8  SHL AX,0x1
  006b:15fa  RCL DX,0x1
  006b:15fc  MOV word ptr [BP + -0xa],AX
  006b:15ff  MOV word ptr [BP + -0x8],DX
  006b:1602  JMP 0x006b:16b7
  006b:1605  CMP byte ptr [BP + 0x4],0x0
  006b:1609  JZ 0x006b:160e
  006b:160b  JMP 0x006b:165f
  006b:160e  LES BX,[BP + 0x16]
  006b:1611  MOV AX,word ptr ES:[BX + 0x4]
  006b:1615  LES BX,[BP + 0x16]
  006b:1618  ADD AX,word ptr ES:[BX + 0x3b]
  006b:161c  MOV DX,0x0
  006b:161f  MOV CX,word ptr [BP + -0x2]
  006b:1622  MOV DI,0x0
  006b:1625  CALLF 0x01fc:0050
  006b:162a  PUSH AX
  006b:162b  MOV AX,word ptr [BP + 0xa]
  006b:162e  DEC AX
  006b:162f  MOV DI,0x0
  006b:1632  LES BX,[BP + 0x12]
  006b:1635  MOV CX,word ptr ES:[BX + 0xa]
  006b:1639  MOV SI,0x0
  006b:163c  XCHG DI,DX
  006b:163e  XCHG SI,DI
  006b:1640  PUSH SI
  006b:1641  CALLF 0x01fc:0050
  006b:1646  POP DI
  006b:1647  POP CX
  006b:1648  ADD AX,CX
  006b:164a  ADC DX,DI
  006b:164c  SHL AX,0x1
  006b:164e  RCL DX,0x1
  006b:1650  ADD AX,word ptr [BP + 0x6]
  006b:1653  ADC DX,word ptr [BP + 0x8]
  006b:1656  MOV word ptr [BP + -0x6],AX
  006b:1659  MOV word ptr [BP + -0x4],DX
  006b:165c  JMP 0x006b:1699
  006b:165f  LES BX,[BP + 0x16]
  006b:1662  MOV AX,word ptr ES:[BX + 0x4]
  006b:1666  LES BX,[BP + 0x16]
  006b:1669  ADD AX,word ptr ES:[BX + 0x3b]
  006b:166d  MOV DX,0x0
  006b:1670  MOV CX,word ptr [BP + -0x2]
  006b:1673  MOV DI,0x0
  006b:1676  CALLF 0x01fc:0050
  006b:167b  LES BX,[BP + 0x16]
  006b:167e  MOV CX,word ptr ES:[BX + 0x4]
  006b:1682  MOV DI,0x0
  006b:1685  ADD AX,CX
  006b:1687  ADC DX,DI
  006b:1689  SHL AX,0x1
  006b:168b  RCL DX,0x1
  006b:168d  ADD AX,word ptr [BP + 0x6]
  006b:1690  ADC DX,word ptr [BP + 0x8]
  006b:1693  MOV word ptr [BP + -0x6],AX
  006b:1696  MOV word ptr [BP + -0x4],DX
  006b:1699  LES BX,[BP + 0x16]
  006b:169c  MOV AX,word ptr ES:[BX + 0x4]
  006b:16a0  LES BX,[BP + 0x16]
  006b:16a3  ADD AX,word ptr ES:[BX + 0x3b]
  006b:16a7  SUB AX,word ptr [BP + 0x10]
  006b:16aa  MOV DX,0x0
  006b:16ad  SHL AX,0x1
  006b:16af  RCL DX,0x1
  006b:16b1  MOV word ptr [BP + -0xa],AX
  006b:16b4  MOV word ptr [BP + -0x8],DX
  006b:16b7  MOV AX,word ptr [BP + 0xe]
  006b:16ba  LES BX,[BP + 0x12]
  006b:16bd  ADD AX,word ptr ES:[BX + 0xe]
  006b:16c1  DEC AX
  006b:16c2  MOV word ptr [BP + -0xc],AX
  006b:16c5  CMP word ptr [BP + -0xc],0x80
  006b:16ca  JNC 0x006b:16cf
  006b:16cc  JMP 0x006b:1743
  006b:16cf  LES BX,[0x16a]
  006b:16d3  LES BX,ES:[BX]
  006b:16d6  PUSH ES
  006b:16d7  PUSH BX
  006b:16d8  MOV AX,word ptr [BP + -0xc]
  006b:16db  SUB AX,0x80
  006b:16df  MOV CX,0x100
  006b:16e2  MUL CX
  006b:16e4  SHL AX,0x1
  006b:16e6  PUSH AX
  006b:16e7  CALLF 0x01e2:0002
  006b:16ec  MOV word ptr [BP + -0x10],BX
  006b:16ef  MOV word ptr [BP + -0xe],ES
  006b:16f2  LES BX,[BP + 0x16]
  006b:16f5  LES BX,ES:[BX + 0x31]
  006b:16f9  PUSH ES
  006b:16fa  PUSH BX
  006b:16fb  MOV AX,word ptr [BP + 0x10]
  006b:16fe  SHL AX,0x1
  006b:1700  PUSH AX
  006b:1701  LEA AX,[BP + -0x16]
  006b:1704  PUSH SS
  006b:1705  PUSH AX
  006b:1706  LEA AX,[BP + -0x6]
  006b:1709  PUSH SS
  006b:170a  PUSH AX
  006b:170b  LES BX,[BP + -0x10]
  006b:170e  PUSH ES
  006b:170f  PUSH BX
  006b:1710  CALLF 0x01f4:0012
  006b:1715  CMP AX,0xffff
  006b:1719  JLE 0x006b:171e
  006b:171b  JMP 0x006b:1727
  006b:171e  MOV AX,0xfeb2
  006b:1721  MOV SP,BP
  006b:1723  POP BP
  006b:1724  RET 0x1a
  006b:1727  MOV AX,word ptr [BP + -0x6]
  006b:172a  MOV DX,word ptr [BP + -0x4]
  006b:172d  ADD AX,word ptr [BP + -0xa]
  006b:1730  ADC DX,word ptr [BP + -0x8]
  006b:1733  MOV word ptr [BP + -0x6],AX
  006b:1736  MOV word ptr [BP + -0x4],DX
  006b:1739  MOV AX,word ptr [BP + -0xc]
  006b:173c  DEC AX
  006b:173d  MOV word ptr [BP + -0xc],AX
  006b:1740  JMP 0x006b:16c5
  006b:1743  LES BX,[BP + 0x12]
  006b:1746  MOV AX,word ptr ES:[BX + 0xe]
  006b:174a  CMP AX,word ptr [BP + -0xc]
  006b:174d  JBE 0x006b:1752
  006b:174f  JMP 0x006b:17c2
  006b:1752  LES BX,[0x166]
  006b:1756  LES BX,ES:[BX]
  006b:1759  PUSH ES
  006b:175a  PUSH BX
  006b:175b  MOV AX,word ptr [BP + -0xc]
  006b:175e  MOV CX,0x100
  006b:1761  MUL CX
  006b:1763  SHL AX,0x1
  006b:1765  PUSH AX
  006b:1766  CALLF 0x01e2:0002
  006b:176b  MOV word ptr [BP + -0x10],BX
  006b:176e  MOV word ptr [BP + -0xe],ES
  006b:1771  LES BX,[BP + 0x16]
  006b:1774  LES BX,ES:[BX + 0x31]
  006b:1778  PUSH ES
  006b:1779  PUSH BX
  006b:177a  MOV AX,word ptr [BP + 0x10]
  006b:177d  SHL AX,0x1
  006b:177f  PUSH AX
  006b:1780  LEA AX,[BP + -0x16]
  006b:1783  PUSH SS
  006b:1784  PUSH AX
  006b:1785  LEA AX,[BP + -0x6]
  006b:1788  PUSH SS
  006b:1789  PUSH AX
  006b:178a  LES BX,[BP + -0x10]
  006b:178d  PUSH ES
  006b:178e  PUSH BX
  006b:178f  CALLF 0x01f4:0012
  006b:1794  CMP AX,0xffff
  006b:1798  JLE 0x006b:179d
  006b:179a  JMP 0x006b:17a6
  006b:179d  MOV AX,0xfeb2
  006b:17a0  MOV SP,BP
  006b:17a2  POP BP
  006b:17a3  RET 0x1a
  006b:17a6  MOV AX,word ptr [BP + -0x6]
  006b:17a9  MOV DX,word ptr [BP + -0x4]
  006b:17ac  ADD AX,word ptr [BP + -0xa]
  006b:17af  ADC DX,word ptr [BP + -0x8]
  006b:17b2  MOV word ptr [BP + -0x6],AX
  006b:17b5  MOV word ptr [BP + -0x4],DX
  006b:17b8  MOV AX,word ptr [BP + -0xc]
  006b:17bb  DEC AX
  006b:17bc  MOV word ptr [BP + -0xc],AX
  006b:17bf  JMP 0x006b:1743
  006b:17c2  LES BX,[BP + 0x12]
  006b:17c5  LES BX,ES:[BX + 0x10]
  006b:17c9  PUSH ES
  006b:17ca  PUSH BX
  006b:17cb  CALLF 0x01f8:0024
  006b:17d0  MOV AX,0x2
  006b:17d3  MOV SP,BP
  006b:17d5  POP BP
  006b:17d6  RET 0x1a

FUN_006b_17d9:
  006b:17d9  PUSH BP
  006b:17da  MOV BP,SP
  006b:17dc  SUB SP,0x2c
  006b:17e0  LES BX,[BP + 0xc]
  006b:17e3  LES AX,ES:[BX + 0x1a]
  006b:17e7  MOV word ptr [BP + -0x4],AX
  006b:17ea  MOV word ptr [BP + -0x2],ES
  006b:17ed  LES BX,[BP + 0xc]
  006b:17f0  PUSH ES
  006b:17f1  PUSH BX
  006b:17f2  LES BX,[BP + 0x8]
  006b:17f5  PUSH ES
  006b:17f6  PUSH BX
  006b:17f7  CALL 0x006b:139c
  006b:17fa  MOV word ptr [BP + -0x2a],AX
  006b:17fd  CMP AX,0xffff
  006b:1801  JLE 0x006b:1806
  006b:1803  JMP 0x006b:180f
  006b:1806  MOV AX,word ptr [BP + -0x2a]
  006b:1809  MOV SP,BP
  006b:180b  POP BP
  006b:180c  RET 0xc
  006b:180f  LES BX,[BP + 0x8]
  006b:1812  CMP byte ptr ES:[BX + 0x3f],0x0
  006b:1817  JZ 0x006b:181c
  006b:1819  JMP 0x006b:188f
  006b:181c  LES BX,[BP + 0x8]
  006b:181f  MOV AX,word ptr ES:[BX + 0x4]
  006b:1823  LES BX,[BP + 0x4]
  006b:1826  XOR DX,DX
  006b:1828  DIV word ptr ES:[BX + 0xa]
  006b:182c  MOV word ptr [BP + -0x6],AX
  006b:182f  LES BX,[BP + 0x8]
  006b:1832  MOV AX,word ptr ES:[BX + 0x4]
  006b:1836  LES BX,[BP + 0x4]
  006b:1839  XOR DX,DX
  006b:183b  DIV word ptr ES:[BX + 0xa]
  006b:183f  OR DX,DX
  006b:1841  JNZ 0x006b:1846
  006b:1843  JMP 0x006b:184d
  006b:1846  MOV AX,word ptr [BP + -0x6]
  006b:1849  INC AX
  006b:184a  MOV word ptr [BP + -0x6],AX
  006b:184d  LES BX,[BP + 0x8]
  006b:1850  MOV AX,word ptr ES:[BX + 0x6]
  006b:1854  LES BX,[BP + 0x8]
  006b:1857  ADD AX,word ptr ES:[BX + 0x3d]
  006b:185b  LES BX,[BP + 0x4]
  006b:185e  XOR DX,DX
  006b:1860  DIV word ptr ES:[BX + 0x8]
  006b:1864  MOV word ptr [BP + -0x8],AX
  006b:1867  LES BX,[BP + 0x8]
  006b:186a  MOV AX,word ptr ES:[BX + 0x6]
  006b:186e  LES BX,[BP + 0x8]
  006b:1871  ADD AX,word ptr ES:[BX + 0x3d]
  006b:1875  LES BX,[BP + 0x4]
  006b:1878  XOR DX,DX
  006b:187a  DIV word ptr ES:[BX + 0x8]
  006b:187e  OR DX,DX
  006b:1880  JNZ 0x006b:1885
  006b:1882  JMP 0x006b:188c
  006b:1885  MOV AX,word ptr [BP + -0x8]
  006b:1888  INC AX
  006b:1889  MOV word ptr [BP + -0x8],AX
  006b:188c  JMP 0x006b:18ff
  006b:188f  LES BX,[BP + 0x8]
  006b:1892  MOV AX,word ptr ES:[BX + 0x4]
  006b:1896  LES BX,[BP + 0x8]
  006b:1899  ADD AX,word ptr ES:[BX + 0x3b]
  006b:189d  LES BX,[BP + 0x4]
  006b:18a0  XOR DX,DX
  006b:18a2  DIV word ptr ES:[BX + 0xa]
  006b:18a6  MOV word ptr [BP + -0x6],AX
  006b:18a9  LES BX,[BP + 0x8]
  006b:18ac  MOV AX,word ptr ES:[BX + 0x4]
  006b:18b0  LES BX,[BP + 0x8]
  006b:18b3  ADD AX,word ptr ES:[BX + 0x3b]
  006b:18b7  LES BX,[BP + 0x4]
  006b:18ba  XOR DX,DX
  006b:18bc  DIV word ptr ES:[BX + 0xa]
  006b:18c0  OR DX,DX
  006b:18c2  JNZ 0x006b:18c7
  006b:18c4  JMP 0x006b:18ce
  006b:18c7  MOV AX,word ptr [BP + -0x6]
  006b:18ca  INC AX
  006b:18cb  MOV word ptr [BP + -0x6],AX
  006b:18ce  LES BX,[BP + 0x8]
  006b:18d1  MOV AX,word ptr ES:[BX + 0x6]
  006b:18d5  LES BX,[BP + 0x4]
  006b:18d8  XOR DX,DX
  006b:18da  DIV word ptr ES:[BX + 0x8]
  006b:18de  MOV word ptr [BP + -0x8],AX
  006b:18e1  LES BX,[BP + 0x8]
  006b:18e4  MOV AX,word ptr ES:[BX + 0x6]
  006b:18e8  LES BX,[BP + 0x4]
  006b:18eb  XOR DX,DX
  006b:18ed  DIV word ptr ES:[BX + 0x8]
  006b:18f1  OR DX,DX
  006b:18f3  JNZ 0x006b:18f8
  006b:18f5  JMP 0x006b:18ff
  006b:18f8  MOV AX,word ptr [BP + -0x8]
  006b:18fb  INC AX
  006b:18fc  MOV word ptr [BP + -0x8],AX
  006b:18ff  LES BX,[BP + 0x8]
  006b:1902  MOV AX,word ptr ES:[BX]
  006b:1905  MOV word ptr [BP + -0xa],AX
  006b:1908  LES BX,[BP + 0x8]
  006b:190b  MOV AX,word ptr ES:[BX + 0x6]
  006b:190f  DEC AX
  006b:1910  LES BX,[BP + 0x4]
  006b:1913  MUL word ptr ES:[BX + 0x14]
  006b:1917  LES BX,[BP + 0x8]
  006b:191a  ADD AX,word ptr ES:[BX + 0x2]
  006b:191e  MOV word ptr [BP + -0xc],AX
  006b:1921  MOV word ptr [BP + -0x2a],0x2
  006b:1926  LES BX,[BP + 0x8]
  006b:1929  MOV AX,word ptr ES:[BX + 0x35]
  006b:192d  MOV DX,word ptr ES:[BX + 0x37]
  006b:1931  MOV word ptr [BP + -0x24],AX
  006b:1934  MOV word ptr [BP + -0x22],DX
  006b:1937  MOV byte ptr [BP + -0x2b],0x0
  006b:193b  LES BX,[BP + 0x8]
  006b:193e  LES AX,ES:[BX + 0x29]
  006b:1942  MOV word ptr [BP + -0x1c],AX
  006b:1945  MOV word ptr [BP + -0x1a],ES
  006b:1948  MOV word ptr [BP + -0xe],0x1
  006b:194d  MOV AX,word ptr [BP + -0x8]
  006b:1950  CMP AX,word ptr [BP + -0xe]
  006b:1953  MOV AL,0xff
  006b:1955  JNC 0x006b:1958
  006b:1957  INC AX
  006b:1958  CMP word ptr [BP + -0x2a],0x2
  006b:195d  MOV CL,0xff
  006b:195f  JGE 0x006b:1962
  006b:1961  INC CX
  006b:1962  AND AL,CL
  006b:1964  RCR AL,0x1
  006b:1966  JC 0x006b:196b
  006b:1968  JMP 0x006b:1c26
  006b:196b  MOV AX,word ptr [BP + -0x8]
  006b:196e  CMP AX,word ptr [BP + -0xe]
  006b:1971  JZ 0x006b:1976
  006b:1973  JMP 0x006b:19d1
  006b:1976  LES BX,[BP + 0x8]
  006b:1979  MOV AX,word ptr ES:[BX + 0x6]
  006b:197d  LES BX,[BP + 0x4]
  006b:1980  XOR DX,DX
  006b:1982  DIV word ptr ES:[BX + 0x8]
  006b:1986  MOV word ptr [BP + -0x14],DX
  006b:1989  OR DX,DX
  006b:198b  JZ 0x006b:1990
  006b:198d  JMP 0x006b:199a
  006b:1990  LES BX,[BP + 0x4]
  006b:1993  MOV AX,word ptr ES:[BX + 0x8]
  006b:1997  MOV word ptr [BP + -0x14],AX
  006b:199a  LES BX,[BP + 0x8]
  006b:199d  CMP byte ptr ES:[BX + 0x15],0xff
  006b:19a2  MOV AL,0xff
  006b:19a4  JZ 0x006b:19a7
  006b:19a6  INC AX
  006b:19a7  LES BX,[BP + 0x8]
  006b:19aa  MOV DI,word ptr ES:[BX + 0x2b]
  006b:19ae  OR DI,word ptr ES:[BX + 0x29]
  006b:19b2  MOV CL,0xff
  006b:19b4  JNZ 0x006b:19b7
  006b:19b6  INC CX
  006b:19b7  AND AL,CL
  006b:19b9  RCR AL,0x1
  006b:19bb  JC 0x006b:19c0
  006b:19bd  JMP 0x006b:19c4
  006b:19c0  MOV byte ptr [BP + -0x2b],0xff
  006b:19c4  LES BX,[BP + 0x8]
  006b:19c7  MOV AX,word ptr ES:[BX + 0x2]
  006b:19cb  MOV word ptr [BP + -0x18],AX
  006b:19ce  JMP 0x006b:19f5
  006b:19d1  LES BX,[BP + 0x4]
  006b:19d4  MOV AX,word ptr ES:[BX + 0x8]
  006b:19d8  MOV word ptr [BP + -0x14],AX
  006b:19db  MOV AX,word ptr [BP + -0xe]
  006b:19de  LES BX,[BP + 0x4]
  006b:19e1  MUL word ptr ES:[BX + 0x8]
  006b:19e5  LES BX,[BP + 0x4]
  006b:19e8  MUL word ptr ES:[BX + 0x14]
  006b:19ec  MOV CX,word ptr [BP + -0xc]
  006b:19ef  SUB CX,AX
  006b:19f1  INC CX
  006b:19f2  MOV word ptr [BP + -0x18],CX
  006b:19f5  MOV word ptr [BP + -0x10],0x1
  006b:19fa  MOV AX,word ptr [BP + -0x6]
  006b:19fd  CMP AX,word ptr [BP + -0x10]
  006b:1a00  MOV AL,0xff
  006b:1a02  JNC 0x006b:1a05
  006b:1a04  INC AX
  006b:1a05  CMP word ptr [BP + -0x2a],0x2
  006b:1a0a  MOV CL,0xff
  006b:1a0c  JGE 0x006b:1a0f
  006b:1a0e  INC CX
  006b:1a0f  AND AL,CL
  006b:1a11  RCR AL,0x1
  006b:1a13  JC 0x006b:1a18
  006b:1a15  JMP 0x006b:1c1c
  006b:1a18  MOV AX,word ptr [BP + -0x6]
  006b:1a1b  CMP AX,word ptr [BP + -0x10]
  006b:1a1e  JZ 0x006b:1a23
  006b:1a20  JMP 0x006b:1a4a
  006b:1a23  LES BX,[BP + 0x8]
  006b:1a26  MOV AX,word ptr ES:[BX + 0x4]
  006b:1a2a  LES BX,[BP + 0x4]
  006b:1a2d  XOR DX,DX
  006b:1a2f  DIV word ptr ES:[BX + 0xa]
  006b:1a33  MOV word ptr [BP + -0x12],DX
  006b:1a36  OR DX,DX
  006b:1a38  JZ 0x006b:1a3d
  006b:1a3a  JMP 0x006b:1a47
  006b:1a3d  LES BX,[BP + 0x4]
  006b:1a40  MOV AX,word ptr ES:[BX + 0xa]
  006b:1a44  MOV word ptr [BP + -0x12],AX
  006b:1a47  JMP 0x006b:1a54
  006b:1a4a  LES BX,[BP + 0x4]
  006b:1a4d  MOV AX,word ptr ES:[BX + 0xa]
  006b:1a51  MOV word ptr [BP + -0x12],AX
  006b:1a54  MOV AX,word ptr [BP + -0x10]
  006b:1a57  DEC AX
  006b:1a58  LES BX,[BP + 0x4]
  006b:1a5b  MUL word ptr ES:[BX + 0xa]
  006b:1a5f  LES BX,[BP + 0x4]
  006b:1a62  MUL word ptr ES:[BX + 0x14]
  006b:1a66  ADD AX,word ptr [BP + -0xa]
  006b:1a69  MOV word ptr [BP + -0x16],AX
  006b:1a6c  LES BX,[BP + 0xc]
  006b:1a6f  PUSH ES
  006b:1a70  PUSH BX
  006b:1a71  PUSH word ptr [BP + -0x16]
  006b:1a74  PUSH word ptr [BP + -0x18]
  006b:1a77  LES BX,[BP + 0x4]
  006b:1a7a  MOV AX,word ptr ES:[BX + 0xa]
  006b:1a7e  LES BX,[BP + 0x4]
  006b:1a81  MUL word ptr ES:[BX + 0x14]
  006b:1a85  PUSH AX
  006b:1a86  LES BX,[BP + 0x4]
  006b:1a89  MOV AX,word ptr ES:[BX + 0x8]
  006b:1a8d  LES BX,[BP + 0x4]
  006b:1a90  MUL word ptr ES:[BX + 0x14]
  006b:1a94  PUSH AX
  006b:1a95  CALLF 0x0045:0711
  006b:1a9a  MOV word ptr [BP + -0x2a],AX
  006b:1a9d  CMP word ptr [BP + -0x2a],0x2
  006b:1aa2  JGE 0x006b:1aa7
  006b:1aa4  JMP 0x006b:1ad1
  006b:1aa7  LES BX,[BP + 0xc]
  006b:1aaa  PUSH ES
  006b:1aab  PUSH BX
  006b:1aac  LES BX,[BP + 0x8]
  006b:1aaf  PUSH ES
  006b:1ab0  PUSH BX
  006b:1ab1  LES BX,[BP + 0x4]
  006b:1ab4  PUSH ES
  006b:1ab5  PUSH BX
  006b:1ab6  PUSH word ptr [BP + -0x12]
  006b:1ab9  PUSH word ptr [BP + -0x14]
  006b:1abc  PUSH word ptr [BP + -0xe]
  006b:1abf  PUSH word ptr [BP + -0x10]
  006b:1ac2  PUSH word ptr [BP + -0x22]
  006b:1ac5  PUSH word ptr [BP + -0x24]
  006b:1ac8  MOV AL,0x0
  006b:1aca  PUSH AX
  006b:1acb  CALL 0x006b:1567
  006b:1ace  MOV word ptr [BP + -0x2a],AX
  006b:1ad1  CMP word ptr [BP + -0x2a],0x2
  006b:1ad6  MOV AL,0xff
  006b:1ad8  JGE 0x006b:1adb
  006b:1ada  INC AX
  006b:1adb  LES BX,[BP + 0x8]
  006b:1ade  CMP byte ptr ES:[BX + 0x15],0xff
  006b:1ae3  MOV CL,0xff
  006b:1ae5  JZ 0x006b:1ae8
  006b:1ae7  INC CX
  006b:1ae8  AND AL,CL
  006b:1aea  RCR AL,0x1
  006b:1aec  JC 0x006b:1af1
  006b:1aee  JMP 0x006b:1c12
  006b:1af1  MOV AX,word ptr [BP + -0x8]
  006b:1af4  CMP AX,word ptr [BP + -0xe]
  006b:1af7  MOV AL,0xff
  006b:1af9  JZ 0x006b:1afc
  006b:1afb  INC AX
  006b:1afc  LES BX,[BP + 0x8]
  006b:1aff  CMP byte ptr ES:[BX + 0x3f],0x0
  006b:1b04  MOV CL,0xff
  006b:1b06  JZ 0x006b:1b09
  006b:1b08  INC CX
  006b:1b09  AND AL,CL
  006b:1b0b  MOV CX,word ptr [BP + -0x6]
  006b:1b0e  CMP CX,word ptr [BP + -0x10]
  006b:1b11  MOV CL,0xff
  006b:1b13  JZ 0x006b:1b16
  006b:1b15  INC CX
  006b:1b16  LES BX,[BP + 0x8]
  006b:1b19  CMP byte ptr ES:[BX + 0x3f],0x1
  006b:1b1e  MOV DL,0xff
  006b:1b20  JZ 0x006b:1b23
  006b:1b22  INC DX
  006b:1b23  AND CL,DL
  006b:1b25  OR AL,CL
  006b:1b27  RCR AL,0x1
  006b:1b29  JC 0x006b:1b2e
  006b:1b2b  JMP 0x006b:1c12
  006b:1b2e  LES BX,[BP + 0x8]
  006b:1b31  CMP byte ptr ES:[BX + 0x3f],0x0
  006b:1b36  JZ 0x006b:1b3b
  006b:1b38  JMP 0x006b:1bae
  006b:1b3b  LES BX,[BP + 0xc]
  006b:1b3e  PUSH ES
  006b:1b3f  PUSH BX
  006b:1b40  LES BX,[BP + -0x1c]
  006b:1b43  PUSH ES
  006b:1b44  PUSH BX
  006b:1b45  MOV AX,0x1
  006b:1b48  PUSH AX
  006b:1b49  CALLF 0x0116:0002
  006b:1b4e  LES BX,[BP + 0x8]
  006b:1b51  MOV AX,word ptr ES:[BX + 0x4]
  006b:1b55  MOV DX,0x0
  006b:1b58  LES BX,[BP + 0x8]
  006b:1b5b  MOV CX,word ptr ES:[BX + 0x6]
  006b:1b5f  MOV DI,0x0
  006b:1b62  CALLF 0x01fc:0050
  006b:1b67  SHL AX,0x1
  006b:1b69  RCL DX,0x1
  006b:1b6b  LES BX,[BP + 0x8]
  006b:1b6e  ADD AX,word ptr ES:[BX + 0x35]
  006b:1b72  ADC DX,word ptr ES:[BX + 0x37]
  006b:1b76  MOV word ptr [BP + -0x20],AX
  006b:1b79  MOV word ptr [BP + -0x1e],DX
  006b:1b7c  LES BX,[BP + 0xc]
  006b:1b7f  PUSH ES
  006b:1b80  PUSH BX
  006b:1b81  LES BX,[BP + 0x8]
  006b:1b84  PUSH ES
  006b:1b85  PUSH BX
  006b:1b86  LES BX,[BP + 0x4]
  006b:1b89  PUSH ES
  006b:1b8a  PUSH BX
  006b:1b8b  PUSH word ptr [BP + -0x12]
  006b:1b8e  LES BX,[BP + -0x1c]
  006b:1b91  PUSH word ptr ES:[BX + 0x14]
  006b:1b95  MOV AX,0x1
  006b:1b98  PUSH AX
  006b:1b99  PUSH word ptr [BP + -0x10]
  006b:1b9c  PUSH word ptr [BP + -0x1e]
  006b:1b9f  PUSH word ptr [BP + -0x20]
  006b:1ba2  MOV AL,0xff
  006b:1ba4  PUSH AX
  006b:1ba5  CALL 0x006b:1567
  006b:1ba8  MOV word ptr [BP + -0x2a],AX
  006b:1bab  JMP 0x006b:1bff
  006b:1bae  MOV AX,word ptr [BP + -0x16]
  006b:1bb1  LES BX,[BP + -0x1c]
  006b:1bb4  MOV word ptr ES:[BX + 0xa],AX
  006b:1bb8  LES BX,[BP + 0xc]
  006b:1bbb  PUSH ES
  006b:1bbc  PUSH BX
  006b:1bbd  LES BX,[BP + -0x1c]
  006b:1bc0  PUSH ES
  006b:1bc1  PUSH BX
  006b:1bc2  MOV AX,0x1
  006b:1bc5  PUSH AX
  006b:1bc6  CALLF 0x0116:0002
  006b:1bcb  LES BX,[BP + 0xc]
  006b:1bce  PUSH ES
  006b:1bcf  PUSH BX
  006b:1bd0  LES BX,[BP + 0x8]
  006b:1bd3  PUSH ES
  006b:1bd4  PUSH BX
  006b:1bd5  LES BX,[BP + 0x4]
  006b:1bd8  PUSH ES
  006b:1bd9  PUSH BX
  006b:1bda  LES BX,[BP + -0x1c]
  006b:1bdd  PUSH word ptr ES:[BX + 0x12]
  006b:1be1  PUSH word ptr [BP + -0x14]
  006b:1be4  PUSH word ptr [BP + -0xe]
  006b:1be7  MOV AX,0x1
  006b:1bea  PUSH AX
  006b:1beb  LES BX,[BP + 0x8]
  006b:1bee  PUSH word ptr ES:[BX + 0x37]
  006b:1bf2  PUSH word ptr ES:[BX + 0x35]
  006b:1bf6  MOV AL,0xff
  006b:1bf8  PUSH AX
  006b:1bf9  CALL 0x006b:1567
  006b:1bfc  MOV word ptr [BP + -0x2a],AX
  006b:1bff  LES BX,[BP + 0xc]
  006b:1c02  PUSH ES
  006b:1c03  PUSH BX
  006b:1c04  LES BX,[BP + -0x1c]
  006b:1c07  PUSH ES
  006b:1c08  PUSH BX
  006b:1c09  MOV AX,0x1
  006b:1c0c  PUSH AX
  006b:1c0d  CALLF 0x0114:0002
  006b:1c12  MOV AX,word ptr [BP + -0x10]
  006b:1c15  INC AX
  006b:1c16  MOV word ptr [BP + -0x10],AX
  006b:1c19  JMP 0x006b:19fa
  006b:1c1c  MOV AX,word ptr [BP + -0xe]
  006b:1c1f  INC AX
  006b:1c20  MOV word ptr [BP + -0xe],AX
  006b:1c23  JMP 0x006b:194d
  006b:1c26  CMP word ptr [BP + -0x2a],0x2
  006b:1c2b  JGE 0x006b:1c30
  006b:1c2d  JMP 0x006b:1c95
  006b:1c30  LES BX,[BP + 0x8]
  006b:1c33  MOV AX,word ptr ES:[BX + 0x4]
  006b:1c37  MOV DX,0x0
  006b:1c3a  LES BX,[BP + 0x8]
  006b:1c3d  MOV CX,word ptr ES:[BX + 0x6]
  006b:1c41  MOV DI,0x0
  006b:1c44  CALLF 0x01fc:0050
  006b:1c49  SHL AX,0x1
  006b:1c4b  RCL DX,0x1
  006b:1c4d  LES BX,[BP + 0x8]
  006b:1c50  ADD AX,word ptr ES:[BX + 0x35]
  006b:1c54  ADC DX,word ptr ES:[BX + 0x37]
  006b:1c58  LES BX,[BP + 0x8]
  006b:1c5b  MOV word ptr ES:[BX + 0x35],AX
  006b:1c5f  MOV word ptr ES:[BX + 0x37],DX
  006b:1c63  CMP byte ptr [BP + -0x2b],0xff
  006b:1c67  JZ 0x006b:1c6c
  006b:1c69  JMP 0x006b:1c95
  006b:1c6c  LES BX,[BP + -0x1c]
  006b:1c6f  MOV AX,word ptr ES:[BX + 0x12]
  006b:1c73  LES BX,[BP + -0x1c]
  006b:1c76  MUL word ptr ES:[BX + 0x14]
  006b:1c7a  SHL AX,0x1
  006b:1c7c  MOV DX,0x0
  006b:1c7f  LES BX,[BP + 0x8]
  006b:1c82  ADD AX,word ptr ES:[BX + 0x35]
  006b:1c86  ADC DX,word ptr ES:[BX + 0x37]
  006b:1c8a  LES BX,[BP + 0x8]
  006b:1c8d  MOV word ptr ES:[BX + 0x35],AX
  006b:1c91  MOV word ptr ES:[BX + 0x37],DX
  006b:1c95  LES BX,[BP + 0x4]
  006b:1c98  MOV AX,word ptr ES:[BX]
  006b:1c9b  CMP AX,word ptr [BP + -0x16]
  006b:1c9e  MOV AL,0xff
  006b:1ca0  JNZ 0x006b:1ca3
  006b:1ca2  INC AX
  006b:1ca3  LES BX,[BP + 0x4]
  006b:1ca6  MOV CX,word ptr ES:[BX + 0x2]
  006b:1caa  CMP CX,word ptr [BP + -0x18]
  006b:1cad  MOV CL,0xff
  006b:1caf  JNZ 0x006b:1cb2
  006b:1cb1  INC CX
  006b:1cb2  OR AL,CL
  006b:1cb4  LES BX,[BP + 0x4]
  006b:1cb7  PUSH AX
  006b:1cb8  MOV AX,word ptr ES:[BX + 0xa]
  006b:1cbc  LES BX,[BP + 0x4]
  006b:1cbf  MUL word ptr ES:[BX + 0x14]
  006b:1cc3  LES BX,[BP + 0x4]
  006b:1cc6  CMP AX,word ptr ES:[BX + 0x6]
  006b:1cca  MOV AL,0xff
  006b:1ccc  JNZ 0x006b:1ccf
  006b:1cce  INC AX
  006b:1ccf  POP CX
  006b:1cd0  OR AL,CL
  006b:1cd2  LES BX,[BP + 0x4]
  006b:1cd5  PUSH AX
  006b:1cd6  MOV AX,word ptr ES:[BX + 0x8]
  006b:1cda  LES BX,[BP + 0x4]
  006b:1cdd  MUL word ptr ES:[BX + 0x14]
  006b:1ce1  LES BX,[BP + 0x4]
  006b:1ce4  CMP AX,word ptr ES:[BX + 0x4]
  006b:1ce8  MOV AL,0xff
  006b:1cea  JNZ 0x006b:1ced
  006b:1cec  INC AX
  006b:1ced  POP CX
  006b:1cee  OR AL,CL
  006b:1cf0  RCR AL,0x1
  006b:1cf2  JC 0x006b:1cf7
  006b:1cf4  JMP 0x006b:1d22
  006b:1cf7  LES BX,[BP + 0xc]
  006b:1cfa  PUSH ES
  006b:1cfb  PUSH BX
  006b:1cfc  LES BX,[BP + 0x4]
  006b:1cff  PUSH word ptr ES:[BX]
  006b:1d02  LES BX,[BP + 0x4]
  006b:1d05  PUSH word ptr ES:[BX + 0x2]
  006b:1d09  LES BX,[BP + 0x4]
  006b:1d0c  PUSH word ptr ES:[BX + 0x6]
  006b:1d10  LES BX,[BP + 0x4]
  006b:1d13  PUSH word ptr ES:[BX + 0x4]
  006b:1d17  CALLF 0x0045:0711
  006b:1d1c  MOV word ptr [BP + -0x26],AX
  006b:1d1f  JMP 0x006b:1d27
  006b:1d22  MOV word ptr [BP + -0x26],0x2
  006b:1d27  LES BX,[BP + 0x8]
  006b:1d2a  LES BX,ES:[BX + 0x31]
  006b:1d2e  PUSH ES
  006b:1d2f  PUSH BX
  006b:1d30  CALLF 0x01f4:001b
  006b:1d35  MOV word ptr [BP + -0x28],AX
  006b:1d38  CMP word ptr [BP + -0x2a],0xffff
  006b:1d3d  JLE 0x006b:1d42
  006b:1d3f  JMP 0x006b:1d4b
  006b:1d42  MOV AX,word ptr [BP + -0x2a]
  006b:1d45  MOV SP,BP
  006b:1d47  POP BP
  006b:1d48  RET 0xc
  006b:1d4b  CMP word ptr [BP + -0x26],0xffff
  006b:1d50  JLE 0x006b:1d55
  006b:1d52  JMP 0x006b:1d5e
  006b:1d55  MOV AX,word ptr [BP + -0x26]
  006b:1d58  MOV SP,BP
  006b:1d5a  POP BP
  006b:1d5b  RET 0xc
  006b:1d5e  CMP word ptr [BP + -0x28],0xffff
  006b:1d63  JLE 0x006b:1d68
  006b:1d65  JMP 0x006b:1d71
  006b:1d68  MOV AX,0xfeb1
  006b:1d6b  MOV SP,BP
  006b:1d6d  POP BP
  006b:1d6e  RET 0xc
  006b:1d71  MOV AX,0x2
  006b:1d74  MOV SP,BP
  006b:1d76  POP BP
  006b:1d77  RET 0xc

FUN_006b_1d7a:
  006b:1d7a  PUSH BP
  006b:1d7b  MOV BP,SP
  006b:1d7d  SUB SP,0xe
  006b:1d81  LES BX,[BP + 0xc]
  006b:1d84  LES AX,ES:[BX + 0x1a]
  006b:1d88  MOV word ptr [BP + -0x4],AX
  006b:1d8b  MOV word ptr [BP + -0x2],ES
  006b:1d8e  LES BX,[BP + 0x8]
  006b:1d91  MOV AX,word ptr ES:[BX + 0x21]
  006b:1d95  OR AX,word ptr ES:[BX + 0x1f]
  006b:1d99  JZ 0x006b:1d9e
  006b:1d9b  JMP 0x006b:1dc6
  006b:1d9e  LES BX,[BP + -0x4]
  006b:1da1  LES BX,ES:[BX]
  006b:1da4  PUSH ES
  006b:1da5  PUSH BX
  006b:1da6  LES BX,[BP + 0x8]
  006b:1da9  LEA AX,[BX + 0x1f]
  006b:1dac  PUSH ES
  006b:1dad  PUSH AX
  006b:1dae  CALL 0x006b:040d
  006b:1db1  MOV word ptr [BP + -0xe],AX
  006b:1db4  CMP AX,0xffff
  006b:1db8  JLE 0x006b:1dbd
  006b:1dba  JMP 0x006b:1dc6
  006b:1dbd  MOV AX,word ptr [BP + -0xe]
  006b:1dc0  MOV SP,BP
  006b:1dc2  POP BP
  006b:1dc3  RET 0xc
  006b:1dc6  LES BX,[BP + 0x8]
  006b:1dc9  LES AX,ES:[BX + 0x2d]
  006b:1dcd  MOV word ptr [BP + -0x8],AX
  006b:1dd0  MOV word ptr [BP + -0x6],ES
  006b:1dd3  LES BX,[BP + 0x8]
  006b:1dd6  MOV AL,byte ptr ES:[BX + 0x40]
  006b:1dda  RCR AL,0x1
  006b:1ddc  JC 0x006b:1de1
  006b:1dde  JMP 0x006b:1e6f
  006b:1de1  LES BX,[BP + -0x8]
  006b:1de4  MOV word ptr ES:[BX + 0x10],0x3
  006b:1dea  LES BX,[BP + 0x8]
  006b:1ded  MOV AX,word ptr ES:[BX]
  006b:1df0  LES BX,[BP + 0x4]
  006b:1df3  SUB AX,word ptr ES:[BX]
  006b:1df6  LES BX,[BP + 0x4]
  006b:1df9  XOR DX,DX
  006b:1dfb  DIV word ptr ES:[BX + 0x14]
  006b:1dff  LES BX,[BP + -0x8]
  006b:1e02  MOV word ptr ES:[BX + 0x1c],AX
  006b:1e06  LES BX,[BP + 0x8]
  006b:1e09  MOV AX,word ptr ES:[BX + 0x2]
  006b:1e0d  LES BX,[BP + 0x4]
  006b:1e10  SUB AX,word ptr ES:[BX + 0x2]
  006b:1e14  LES BX,[BP + 0x4]
  006b:1e17  XOR DX,DX
  006b:1e19  DIV word ptr ES:[BX + 0x14]
  006b:1e1d  LES BX,[BP + -0x8]
  006b:1e20  MOV word ptr ES:[BX + 0x1e],AX
  006b:1e24  LES BX,[BP + 0x8]
  006b:1e27  LES AX,ES:[BX + 0x29]
  006b:1e2b  MOV word ptr [BP + -0xc],AX
  006b:1e2e  MOV word ptr [BP + -0xa],ES
  006b:1e31  LES BX,[BP + 0x8]
  006b:1e34  CMP byte ptr ES:[BX + 0x3f],0x1
  006b:1e39  JZ 0x006b:1e3e
  006b:1e3b  JMP 0x006b:1e59
  006b:1e3e  LES BX,[BP + 0x4]
  006b:1e41  MOV AX,word ptr ES:[BX + 0x14]
  006b:1e45  LES BX,[BP + 0x8]
  006b:1e48  MUL word ptr ES:[BX + 0x4]
  006b:1e4c  LES BX,[BP + 0x8]
  006b:1e4f  ADD AX,word ptr ES:[BX]
  006b:1e52  LES BX,[BP + -0xc]
  006b:1e55  MOV word ptr ES:[BX + 0xa],AX
  006b:1e59  LES BX,[BP + 0xc]
  006b:1e5c  PUSH ES
  006b:1e5d  PUSH BX
  006b:1e5e  LES BX,[BP + -0xc]
  006b:1e61  PUSH ES
  006b:1e62  PUSH BX
  006b:1e63  MOV AX,0x1
  006b:1e66  PUSH AX
  006b:1e67  CALLF 0x0116:0002
  006b:1e6c  JMP 0x006b:1e8a
  006b:1e6f  LES BX,[BP + -0x8]
  006b:1e72  MOV word ptr ES:[BX + 0x10],0x4
  006b:1e78  LES BX,[BP + -0x8]
  006b:1e7b  MOV word ptr ES:[BX + 0x1c],0x0
  006b:1e81  LES BX,[BP + -0x8]
  006b:1e84  MOV word ptr ES:[BX + 0x1e],0x0
  006b:1e8a  LES BX,[BP + 0x8]
  006b:1e8d  LES AX,ES:[BX + 0x17]
  006b:1e91  PUSH ES
  006b:1e92  LES BX,[BP + -0x8]
  006b:1e95  MOV word ptr ES:[BX + 0x2e],AX
  006b:1e99  POP DX
  006b:1e9a  MOV word ptr ES:[BX + 0x30],DX
  006b:1e9e  LES BX,[BP + 0x8]
  006b:1ea1  LES AX,ES:[BX + 0x1b]
  006b:1ea5  PUSH ES
  006b:1ea6  LES BX,[BP + -0x8]
  006b:1ea9  MOV word ptr ES:[BX + 0x32],AX
  006b:1ead  POP DX
  006b:1eae  MOV word ptr ES:[BX + 0x34],DX
  006b:1eb2  LES BX,[BP + 0x8]
  006b:1eb5  LES AX,ES:[BX + 0x1f]
  006b:1eb9  PUSH ES
  006b:1eba  LES BX,[BP + -0x8]
  006b:1ebd  MOV word ptr ES:[BX + 0x28],AX
  006b:1ec1  POP DX
  006b:1ec2  MOV word ptr ES:[BX + 0x2a],DX
  006b:1ec6  LES BX,[BP + 0x8]
  006b:1ec9  CMP byte ptr ES:[BX + 0x3f],0x0
  006b:1ece  JZ 0x006b:1ed3
  006b:1ed0  JMP 0x006b:1ef9
  006b:1ed3  LES BX,[BP + 0x8]
  006b:1ed6  MOV AX,word ptr ES:[BX + 0x6]
  006b:1eda  LES BX,[BP + 0x8]
  006b:1edd  ADD AX,word ptr ES:[BX + 0x3d]
  006b:1ee1  LES BX,[BP + -0x8]
  006b:1ee4  MOV word ptr ES:[BX + 0x20],AX
  006b:1ee8  LES BX,[BP + 0x8]
  006b:1eeb  MOV AX,word ptr ES:[BX + 0x4]
  006b:1eef  LES BX,[BP + -0x8]
  006b:1ef2  MOV word ptr ES:[BX + 0x22],AX
  006b:1ef6  JMP 0x006b:1f1c
  006b:1ef9  LES BX,[BP + 0x8]
  006b:1efc  MOV AX,word ptr ES:[BX + 0x6]
  006b:1f00  LES BX,[BP + -0x8]
  006b:1f03  MOV word ptr ES:[BX + 0x20],AX
  006b:1f07  LES BX,[BP + 0x8]
  006b:1f0a  MOV AX,word ptr ES:[BX + 0x4]
  006b:1f0e  LES BX,[BP + 0x8]
  006b:1f11  ADD AX,word ptr ES:[BX + 0x3b]
  006b:1f15  LES BX,[BP + -0x8]
  006b:1f18  MOV word ptr ES:[BX + 0x22],AX
  006b:1f1c  LES BX,[BP + 0x8]
  006b:1f1f  CMP word ptr ES:[BX + 0x27],0x0
  006b:1f24  MOV AL,0xff
  006b:1f26  JA 0x006b:1f29
  006b:1f28  INC AX
  006b:1f29  LES BX,[BP + 0x8]
  006b:1f2c  MOV CL,byte ptr ES:[BX + 0x14]
  006b:1f30  AND CL,0x4
  006b:1f33  OR CL,CL
  006b:1f35  MOV CL,0xff
  006b:1f37  JNZ 0x006b:1f3a
  006b:1f39  INC CX
  006b:1f3a  OR AL,CL
  006b:1f3c  RCR AL,0x1
  006b:1f3e  JC 0x006b:1f43
  006b:1f40  JMP 0x006b:1f4e
  006b:1f43  LES BX,[BP + -0x8]
  006b:1f46  MOV byte ptr ES:[BX + 0x27],0x3
  006b:1f4b  JMP 0x006b:1f56
  006b:1f4e  LES BX,[BP + -0x8]
  006b:1f51  MOV byte ptr ES:[BX + 0x27],0x1
  006b:1f56  LES BX,[BP + 0xc]
  006b:1f59  PUSH ES
  006b:1f5a  PUSH BX
  006b:1f5b  LES BX,[BP + 0x8]
  006b:1f5e  PUSH ES
  006b:1f5f  PUSH BX
  006b:1f60  CALL 0x006b:11c6
  006b:1f63  MOV SP,BP
  006b:1f65  POP BP
  006b:1f66  RET 0xc

FUN_006b_1f69:
  006b:1f69  PUSH BP
  006b:1f6a  MOV BP,SP
  006b:1f6c  SUB SP,0x14
  006b:1f70  LES BX,[BP + 0x8]
  006b:1f73  LES AX,ES:[BX + 0x2]
  006b:1f77  MOV word ptr [BP + -0x4],AX
  006b:1f7a  MOV word ptr [BP + -0x2],ES
  006b:1f7d  LES BX,[BP + 0x4]
  006b:1f80  MOV AX,word ptr ES:[BX + 0x19]
  006b:1f84  OR AX,word ptr ES:[BX + 0x17]
  006b:1f88  JNZ 0x006b:1f8d
  006b:1f8a  JMP 0x006b:1fc1
  006b:1f8d  LES BX,[BP + 0x4]
  006b:1f90  LES BX,ES:[BX + 0x17]
  006b:1f94  PUSH ES
  006b:1f95  PUSH BX
  006b:1f96  CALLF 0x01fa:0090
  006b:1f9b  MOV word ptr [BP + -0x14],AX
  006b:1f9e  MOV AX,0x0
  006b:1fa1  MOV DX,AX
  006b:1fa3  LES BX,[BP + 0x4]
  006b:1fa6  MOV word ptr ES:[BX + 0x17],AX
  006b:1faa  MOV word ptr ES:[BX + 0x19],DX
  006b:1fae  CMP word ptr [BP + -0x14],0xffff
  006b:1fb3  JLE 0x006b:1fb8
  006b:1fb5  JMP 0x006b:1fc1
  006b:1fb8  MOV AX,0xfeca
  006b:1fbb  MOV SP,BP
  006b:1fbd  POP BP
  006b:1fbe  RET 0x8
  006b:1fc1  LES BX,[BP + 0x4]
  006b:1fc4  MOV AX,word ptr ES:[BX + 0x1d]
  006b:1fc8  OR AX,word ptr ES:[BX + 0x1b]
  006b:1fcc  JNZ 0x006b:1fd1
  006b:1fce  JMP 0x006b:2005
  006b:1fd1  LES BX,[BP + 0x4]
  006b:1fd4  LES BX,ES:[BX + 0x1b]
  006b:1fd8  PUSH ES
  006b:1fd9  PUSH BX
  006b:1fda  CALLF 0x01fa:0090
  006b:1fdf  MOV word ptr [BP + -0x14],AX
  006b:1fe2  MOV AX,0x0
  006b:1fe5  MOV DX,AX
  006b:1fe7  LES BX,[BP + 0x4]
  006b:1fea  MOV word ptr ES:[BX + 0x1b],AX
  006b:1fee  MOV word ptr ES:[BX + 0x1d],DX
  006b:1ff2  CMP word ptr [BP + -0x14],0xffff
  006b:1ff7  JLE 0x006b:1ffc
  006b:1ff9  JMP 0x006b:2005
  006b:1ffc  MOV AX,0xfeca
  006b:1fff  MOV SP,BP
  006b:2001  POP BP
  006b:2002  RET 0x8
  006b:2005  LES BX,[BP + 0x4]
  006b:2008  MOV AX,word ptr ES:[BX + 0x21]
  006b:200c  OR AX,word ptr ES:[BX + 0x1f]
  006b:2010  JNZ 0x006b:2015
  006b:2012  JMP 0x006b:2049
  006b:2015  LES BX,[BP + 0x4]
  006b:2018  LES BX,ES:[BX + 0x1f]
  006b:201c  PUSH ES
  006b:201d  PUSH BX
  006b:201e  CALLF 0x01fa:0090
  006b:2023  MOV word ptr [BP + -0x14],AX
  006b:2026  MOV AX,0x0
  006b:2029  MOV DX,AX
  006b:202b  LES BX,[BP + 0x4]
  006b:202e  MOV word ptr ES:[BX + 0x1f],AX
  006b:2032  MOV word ptr ES:[BX + 0x21],DX
  006b:2036  CMP word ptr [BP + -0x14],0xffff
  006b:203b  JLE 0x006b:2040
  006b:203d  JMP 0x006b:2049
  006b:2040  MOV AX,0xfeca
  006b:2043  MOV SP,BP
  006b:2045  POP BP
  006b:2046  RET 0x8
  006b:2049  LES BX,[BP + 0x4]
  006b:204c  MOV AX,word ptr ES:[BX + 0x10]
  006b:2050  OR AX,word ptr ES:[BX + 0xe]
  006b:2054  JZ 0x006b:2059
  006b:2056  JMP 0x006b:20c5
  006b:2059  LES BX,[BP + 0x4]
  006b:205c  MOV AL,byte ptr ES:[BX + 0x14]
  006b:2060  AND AL,0x1
  006b:2063  OR AL,AL
  006b:2065  MOV AL,0xff
  006b:2067  JNZ 0x006b:206a
  006b:2069  INC AX
  006b:206a  LES BX,[BP + 0x4]
  006b:206d  MOV CL,byte ptr ES:[BX + 0x14]
  006b:2071  AND CL,0x2
  006b:2074  OR CL,CL
  006b:2076  MOV CL,0xff
  006b:2078  JNZ 0x006b:207b
  006b:207a  INC CX
  006b:207b  OR AL,CL
  006b:207d  LES BX,[BP + 0x4]
  006b:2080  MOV CL,byte ptr ES:[BX + 0x14]
  006b:2084  AND CL,0x4
  006b:2087  OR CL,CL
  006b:2089  MOV CL,0xff
  006b:208b  JNZ 0x006b:208e
  006b:208d  INC CX
  006b:208e  OR AL,CL
  006b:2090  RCR AL,0x1
  006b:2092  JC 0x006b:2097
  006b:2094  JMP 0x006b:20bc
  006b:2097  CALLF 0x01fa:0000
  006b:209c  LES BX,[BP + -0x4]
  006b:209f  LES BX,ES:[BX + 0x6a]
  006b:20a3  PUSH ES
  006b:20a4  PUSH BX
  006b:20a5  MOV AX,0x66
  006b:20a8  PUSH DS
  006b:20a9  PUSH AX
  006b:20aa  MOV AX,0x23
  006b:20ad  PUSH AX
  006b:20ae  CALLF 0x01e4:0002
  006b:20b3  MOV AX,0xfda3
  006b:20b6  MOV SP,BP
  006b:20b8  POP BP
  006b:20b9  RET 0x8
  006b:20bc  MOV AX,0x2
  006b:20bf  MOV SP,BP
  006b:20c1  POP BP
  006b:20c2  RET 0x8
  006b:20c5  LES BX,[BP + 0x4]
  006b:20c8  MOV AX,word ptr ES:[BX + 0x12]
  006b:20cc  MOV word ptr [BP + -0x6],AX
  006b:20cf  MOV AX,word ptr [BP + -0x6]
  006b:20d2  ADD AX,0x5
  006b:20d6  MOV word ptr [BP + -0xc],AX
  006b:20d9  LEA AX,[BP + -0xa]
  006b:20dc  PUSH SS
  006b:20dd  PUSH AX
  006b:20de  MOV AX,word ptr [BP + -0xc]
  006b:20e1  MOV DX,0x0
  006b:20e4  PUSH DX
  006b:20e5  PUSH AX
  006b:20e6  MOV AX,0x0
  006b:20e9  PUSH AX
  006b:20ea  CALLF 0x01fa:0087
  006b:20ef  CMP AX,0xffff
  006b:20f3  JLE 0x006b:20f8
  006b:20f5  JMP 0x006b:2101
  006b:20f8  MOV AX,0xfeee
  006b:20fb  MOV SP,BP
  006b:20fd  POP BP
  006b:20fe  RET 0x8
  006b:2101  LES BX,[BP + 0x4]
  006b:2104  LES SI,ES:[BX + 0xe]
  006b:2108  PUSH ES
  006b:2109  LES DI,[BP + -0xa]
  006b:210c  MOV CX,word ptr [BP + -0x6]
  006b:210f  PUSH DS
  006b:2110  MOV DS,word ptr [BP + -0x16]
  006b:2113  CLD
  006b:2114  MOVSB.REP ES:DI,SI
  006b:2116  POP DS
  006b:2117  POP CX
  006b:2118  LES BX,[BP + 0x8]
  006b:211b  LES BX,ES:[BX + 0xe]
  006b:211f  PUSH ES
  006b:2120  PUSH BX
  006b:2121  LEA AX,[BP + -0x10]
  006b:2124  PUSH SS
  006b:2125  PUSH AX
  006b:2126  CALLF 0x01f0:0105
  006b:212b  MOV word ptr [BP + -0x14],0x2
  006b:2130  LES BX,[BP + 0x4]
  006b:2133  TEST byte ptr ES:[BX + 0x14],0x1
  006b:2138  JNZ 0x006b:213d
  006b:213a  JMP 0x006b:216b
  006b:213d  LES BX,[BP + -0xa]
  006b:2140  MOV SI,word ptr [BP + -0x6]
  006b:2143  LEA DI,[BX + SI]
  006b:2145  MOV SI,0x89
  006b:2148  MOV CX,0x5
  006b:214b  CLD
  006b:214c  MOVSB.REP ES:DI,SI
  006b:214e  LES BX,[BP + -0xa]
  006b:2151  PUSH ES
  006b:2152  PUSH BX
  006b:2153  PUSH word ptr [BP + -0xc]
  006b:2156  LES BX,[BP + -0x10]
  006b:2159  PUSH ES
  006b:215a  PUSH BX
  006b:215b  LES BX,[BP + 0x4]
  006b:215e  LEA AX,[BX + 0x17]
  006b:2161  PUSH ES
  006b:2162  PUSH AX
  006b:2163  CALLF 0x01f0:0168
  006b:2168  MOV word ptr [BP + -0x14],AX
  006b:216b  CMP word ptr [BP + -0x14],0x2
  006b:2170  JGE 0x006b:2175
  006b:2172  JMP 0x006b:21b0
  006b:2175  LES BX,[BP + 0x4]
  006b:2178  TEST byte ptr ES:[BX + 0x14],0x2
  006b:217d  JNZ 0x006b:2182
  006b:217f  JMP 0x006b:21b0
  006b:2182  LES BX,[BP + -0xa]
  006b:2185  MOV SI,word ptr [BP + -0x6]
  006b:2188  LEA DI,[BX + SI]
  006b:218a  MOV SI,0x8e
  006b:218d  MOV CX,0x5
  006b:2190  CLD
  006b:2191  MOVSB.REP ES:DI,SI
  006b:2193  LES BX,[BP + -0xa]
  006b:2196  PUSH ES
  006b:2197  PUSH BX
  006b:2198  PUSH word ptr [BP + -0xc]
  006b:219b  LES BX,[BP + -0x10]
  006b:219e  PUSH ES
  006b:219f  PUSH BX
  006b:21a0  LES BX,[BP + 0x4]
  006b:21a3  LEA AX,[BX + 0x1b]
  006b:21a6  PUSH ES
  006b:21a7  PUSH AX
  006b:21a8  CALLF 0x01f0:0168
  006b:21ad  MOV word ptr [BP + -0x14],AX
  006b:21b0  CMP word ptr [BP + -0x14],0x2
  006b:21b5  JGE 0x006b:21ba
  006b:21b7  JMP 0x006b:21f5
  006b:21ba  LES BX,[BP + 0x4]
  006b:21bd  TEST byte ptr ES:[BX + 0x14],0x4
  006b:21c2  JNZ 0x006b:21c7
  006b:21c4  JMP 0x006b:21f5
  006b:21c7  LES BX,[BP + -0xa]
  006b:21ca  MOV SI,word ptr [BP + -0x6]
  006b:21cd  LEA DI,[BX + SI]
  006b:21cf  MOV SI,0x93
  006b:21d2  MOV CX,0x5
  006b:21d5  CLD
  006b:21d6  MOVSB.REP ES:DI,SI
  006b:21d8  LES BX,[BP + -0xa]
  006b:21db  PUSH ES
  006b:21dc  PUSH BX
  006b:21dd  PUSH word ptr [BP + -0xc]
  006b:21e0  LES BX,[BP + -0x10]
  006b:21e3  PUSH ES
  006b:21e4  PUSH BX
  006b:21e5  LES BX,[BP + 0x4]
  006b:21e8  LEA AX,[BX + 0x1f]
  006b:21eb  PUSH ES
  006b:21ec  PUSH AX
  006b:21ed  CALLF 0x01f0:0168
  006b:21f2  MOV word ptr [BP + -0x14],AX
  006b:21f5  LES BX,[BP + -0xa]
  006b:21f8  PUSH ES
  006b:21f9  PUSH BX
  006b:21fa  CALLF 0x01fa:0090
  006b:21ff  MOV word ptr [BP + -0x12],AX
  006b:2202  CMP word ptr [BP + -0x14],0xffff
  006b:2207  JLE 0x006b:220c
  006b:2209  JMP 0x006b:2215
  006b:220c  MOV AX,0xfe7e
  006b:220f  MOV SP,BP
  006b:2211  POP BP
  006b:2212  RET 0x8
  006b:2215  CMP word ptr [BP + -0x12],0xffff
  006b:221a  JLE 0x006b:221f
  006b:221c  JMP 0x006b:2228
  006b:221f  MOV AX,0xfeca
  006b:2222  MOV SP,BP
  006b:2224  POP BP
  006b:2225  RET 0x8
  006b:2228  MOV AX,0x2
  006b:222b  MOV SP,BP
  006b:222d  POP BP
  006b:222e  RET 0x8

FUN_006b_2231:
  006b:2231  PUSH BP
  006b:2232  MOV BP,SP
  006b:2234  PUSH CX
  006b:2235  CALLF 0x01fa:0000
  006b:223a  LES BX,[BP + 0x4]
  006b:223d  TEST byte ptr ES:[BX + 0x14],0x1
  006b:2242  JNZ 0x006b:2247
  006b:2244  JMP 0x006b:225a
  006b:2247  LES BX,[BP + 0x8]
  006b:224a  PUSH ES
  006b:224b  PUSH BX
  006b:224c  MOV AX,0x98
  006b:224f  PUSH DS
  006b:2250  PUSH AX
  006b:2251  MOV AX,0x25
  006b:2254  PUSH AX
  006b:2255  CALLF 0x01e4:0002
  006b:225a  LES BX,[BP + 0x4]
  006b:225d  TEST byte ptr ES:[BX + 0x14],0x2
  006b:2262  JNZ 0x006b:2267
  006b:2264  JMP 0x006b:227a
  006b:2267  LES BX,[BP + 0x8]
  006b:226a  PUSH ES
  006b:226b  PUSH BX
  006b:226c  MOV AX,0xbd
  006b:226f  PUSH DS
  006b:2270  PUSH AX
  006b:2271  MOV AX,0x22
  006b:2274  PUSH AX
  006b:2275  CALLF 0x01e4:0002
  006b:227a  LES BX,[BP + 0x4]
  006b:227d  CMP byte ptr ES:[BX + 0x14],0x0
  006b:2282  MOV AL,0xff
  006b:2284  JZ 0x006b:2287
  006b:2286  INC AX
  006b:2287  LES BX,[BP + 0x4]
  006b:228a  MOV CL,byte ptr ES:[BX + 0x14]
  006b:228e  AND CL,0x4
  006b:2291  OR CL,CL
  006b:2293  MOV CL,0xff
  006b:2295  JNZ 0x006b:2298
  006b:2297  INC CX
  006b:2298  OR AL,CL
  006b:229a  LES BX,[BP + 0x4]
  006b:229d  MOV CL,byte ptr ES:[BX + 0x14]
  006b:22a1  AND CL,0x8
  006b:22a4  OR CL,CL
  006b:22a6  MOV CL,0xff
  006b:22a8  JNZ 0x006b:22ab
  006b:22aa  INC CX
  006b:22ab  OR AL,CL
  006b:22ad  RCR AL,0x1
  006b:22af  JC 0x006b:22b4
  006b:22b1  JMP 0x006b:2383
  006b:22b4  LES BX,[BP + 0x8]
  006b:22b7  PUSH ES
  006b:22b8  PUSH BX
  006b:22b9  MOV AX,0xdf
  006b:22bc  PUSH DS
  006b:22bd  PUSH AX
  006b:22be  MOV AX,0x1e
  006b:22c1  PUSH AX
  006b:22c2  CALLF 0x01e4:0002
  006b:22c7  LES BX,[BP + 0x4]
  006b:22ca  CMP byte ptr ES:[BX + 0x14],0x0
  006b:22cf  MOV AL,0xff
  006b:22d1  JZ 0x006b:22d4
  006b:22d3  INC AX
  006b:22d4  LES BX,[BP + 0x4]
  006b:22d7  CMP byte ptr ES:[BX + 0x14],0x8
  006b:22dc  MOV CL,0xff
  006b:22de  JZ 0x006b:22e1
  006b:22e0  INC CX
  006b:22e1  OR AL,CL
  006b:22e3  RCR AL,0x1
  006b:22e5  JC 0x006b:22ea
  006b:22e7  JMP 0x006b:2300
  006b:22ea  LES BX,[BP + 0x8]
  006b:22ed  PUSH ES
  006b:22ee  PUSH BX
  006b:22ef  MOV AX,0xfd
  006b:22f2  PUSH DS
  006b:22f3  PUSH AX
  006b:22f4  MOV AX,0xd
  006b:22f7  PUSH AX
  006b:22f8  CALLF 0x01e4:0002
  006b:22fd  JMP 0x006b:2336
  006b:2300  LES BX,[BP + 0x4]
  006b:2303  TEST byte ptr ES:[BX + 0x14],0x8
  006b:2308  JZ 0x006b:230d
  006b:230a  JMP 0x006b:2323
  006b:230d  LES BX,[BP + 0x8]
  006b:2310  PUSH ES
  006b:2311  PUSH BX
  006b:2312  MOV AX,0x10a
  006b:2315  PUSH DS
  006b:2316  PUSH AX
  006b:2317  MOV AX,0xb
  006b:231a  PUSH AX
  006b:231b  CALLF 0x01e4:0002
  006b:2320  JMP 0x006b:2336
  006b:2323  LES BX,[BP + 0x8]
  006b:2326  PUSH ES
  006b:2327  PUSH BX
  006b:2328  MOV AX,0x115
  006b:232b  PUSH DS
  006b:232c  PUSH AX
  006b:232d  MOV AX,0x15
  006b:2330  PUSH AX
  006b:2331  CALLF 0x01e4:0002
  006b:2336  MOV byte ptr [BP + -0x2],0xd
  006b:233a  LES BX,[BP + 0x4]
  006b:233d  MOV AL,byte ptr ES:[BX + 0xa]
  006b:2341  ADD AL,0x30
  006b:2344  MOV byte ptr [BP + -0x1],AL
  006b:2347  LES BX,[BP + 0x8]
  006b:234a  PUSH ES
  006b:234b  PUSH BX
  006b:234c  LEA AX,[BP + -0x2]
  006b:234f  PUSH SS
  006b:2350  PUSH AX
  006b:2351  MOV AX,0x2
  006b:2354  PUSH AX
  006b:2355  CALLF 0x01e4:0002
  006b:235a  LES BX,[BP + 0x8]
  006b:235d  PUSH ES
  006b:235e  PUSH BX
  006b:235f  MOV AX,0x129
  006b:2362  PUSH DS
  006b:2363  PUSH AX
  006b:2364  MOV AX,0x31
  006b:2367  PUSH AX
  006b:2368  CALLF 0x01e4:0002
  006b:236d  LES BX,[BP + 0x4]
  006b:2370  CMP byte ptr ES:[BX + 0x14],0x0
  006b:2375  JZ 0x006b:237a
  006b:2377  JMP 0x006b:2383
  006b:237a  MOV AX,0x2
  006b:237d  MOV SP,BP
  006b:237f  POP BP
  006b:2380  RET 0x8
  006b:2383  MOV AX,0x2
  006b:2386  MOV SP,BP
  006b:2388  POP BP
  006b:2389  RET 0x8

FUN_006b_238c:
  006b:238c  PUSH BP
  006b:238d  MOV BP,SP
  006b:238f  PUSH CX
  006b:2390  LES BX,[BP + 0x4]
  006b:2393  MOV AX,word ptr ES:[BX + 0x2b]
  006b:2397  OR AX,word ptr ES:[BX + 0x29]
  006b:239b  JNZ 0x006b:23a0
  006b:239d  JMP 0x006b:23d8
  006b:23a0  LES BX,[BP + 0x8]
  006b:23a3  PUSH ES
  006b:23a4  PUSH BX
  006b:23a5  LES BX,[BP + 0x4]
  006b:23a8  LES BX,ES:[BX + 0x29]
  006b:23ac  PUSH ES
  006b:23ad  PUSH BX
  006b:23ae  MOV AX,0x1
  006b:23b1  PUSH AX
  006b:23b2  CALLF 0x0114:0002
  006b:23b7  LES BX,[BP + 0x4]
  006b:23ba  LES BX,ES:[BX + 0x29]
  006b:23be  PUSH ES
  006b:23bf  PUSH BX
  006b:23c0  CALLF 0x01fa:0090
  006b:23c5  MOV word ptr [BP + -0x2],AX
  006b:23c8  MOV AX,0x0
  006b:23cb  MOV DX,AX
  006b:23cd  LES BX,[BP + 0x4]
  006b:23d0  MOV word ptr ES:[BX + 0x29],AX
  006b:23d4  MOV word ptr ES:[BX + 0x2b],DX
  006b:23d8  LES BX,[BP + 0x4]
  006b:23db  MOV AX,word ptr ES:[BX + 0x10]
  006b:23df  OR AX,word ptr ES:[BX + 0xe]
  006b:23e3  JNZ 0x006b:23e8
  006b:23e5  JMP 0x006b:2409
  006b:23e8  LES BX,[BP + 0x4]
  006b:23eb  LES BX,ES:[BX + 0xe]
  006b:23ef  PUSH ES
  006b:23f0  PUSH BX
  006b:23f1  CALLF 0x01fa:0090
  006b:23f6  MOV word ptr [BP + -0x2],AX
  006b:23f9  MOV AX,0x0
  006b:23fc  MOV DX,AX
  006b:23fe  LES BX,[BP + 0x4]
  006b:2401  MOV word ptr ES:[BX + 0xe],AX
  006b:2405  MOV word ptr ES:[BX + 0x10],DX
  006b:2409  LES BX,[BP + 0x4]
  006b:240c  MOV AX,word ptr ES:[BX + 0x25]
  006b:2410  OR AX,word ptr ES:[BX + 0x23]
  006b:2414  JNZ 0x006b:2419
  006b:2416  JMP 0x006b:243a
  006b:2419  LES BX,[BP + 0x4]
  006b:241c  LES BX,ES:[BX + 0x23]
  006b:2420  PUSH ES
  006b:2421  PUSH BX
  006b:2422  CALLF 0x01fa:0090
  006b:2427  MOV word ptr [BP + -0x2],AX
  006b:242a  MOV AX,0x0
  006b:242d  MOV DX,AX
  006b:242f  LES BX,[BP + 0x4]
  006b:2432  MOV word ptr ES:[BX + 0x23],AX
  006b:2436  MOV word ptr ES:[BX + 0x25],DX
  006b:243a  LES BX,[BP + 0x4]
  006b:243d  MOV AX,word ptr ES:[BX + 0x1d]
  006b:2441  OR AX,word ptr ES:[BX + 0x1b]
  006b:2445  JNZ 0x006b:244a
  006b:2447  JMP 0x006b:246b
  006b:244a  LES BX,[BP + 0x4]
  006b:244d  LES BX,ES:[BX + 0x1b]
  006b:2451  PUSH ES
  006b:2452  PUSH BX
  006b:2453  CALLF 0x01fa:0090
  006b:2458  MOV word ptr [BP + -0x2],AX
  006b:245b  MOV AX,0x0
  006b:245e  MOV DX,AX
  006b:2460  LES BX,[BP + 0x4]
  006b:2463  MOV word ptr ES:[BX + 0x1b],AX
  006b:2467  MOV word ptr ES:[BX + 0x1d],DX
  006b:246b  LES BX,[BP + 0x4]
  006b:246e  MOV AX,word ptr ES:[BX + 0x19]
  006b:2472  OR AX,word ptr ES:[BX + 0x17]
  006b:2476  JNZ 0x006b:247b
  006b:2478  JMP 0x006b:249c
  006b:247b  LES BX,[BP + 0x4]
  006b:247e  LES BX,ES:[BX + 0x17]
  006b:2482  PUSH ES
  006b:2483  PUSH BX
  006b:2484  CALLF 0x01fa:0090
  006b:2489  MOV word ptr [BP + -0x2],AX
  006b:248c  MOV AX,0x0
  006b:248f  MOV DX,AX
  006b:2491  LES BX,[BP + 0x4]
  006b:2494  MOV word ptr ES:[BX + 0x17],AX
  006b:2498  MOV word ptr ES:[BX + 0x19],DX
  006b:249c  LES BX,[BP + 0x4]
  006b:249f  MOV AX,word ptr ES:[BX + 0x21]
  006b:24a3  OR AX,word ptr ES:[BX + 0x1f]
  006b:24a7  JNZ 0x006b:24ac
  006b:24a9  JMP 0x006b:24cd
  006b:24ac  LES BX,[BP + 0x4]
  006b:24af  LES BX,ES:[BX + 0x1f]
  006b:24b3  PUSH ES
  006b:24b4  PUSH BX
  006b:24b5  CALLF 0x01fa:0090
  006b:24ba  MOV word ptr [BP + -0x2],AX
  006b:24bd  MOV AX,0x0
  006b:24c0  MOV DX,AX
  006b:24c2  LES BX,[BP + 0x4]
  006b:24c5  MOV word ptr ES:[BX + 0x1f],AX
  006b:24c9  MOV word ptr ES:[BX + 0x21],DX
  006b:24cd  MOV AX,0x2
  006b:24d0  MOV SP,BP
  006b:24d2  POP BP
  006b:24d3  RET 0x8

FUN_006b_24d6:
  006b:24d6  PUSH BP
  006b:24d7  MOV BP,SP
  006b:24d9  SUB SP,0x2e
  006b:24dd  MOV word ptr [BP + -0x2a],0x2
  006b:24e2  MOV word ptr [BP + -0x2c],0x2
  006b:24e7  MOV word ptr [BP + -0x2e],0x2
  006b:24ec  MOV AX,0x0
  006b:24ef  MOV DX,AX
  006b:24f1  MOV word ptr [BP + -0x6],AX
  006b:24f4  MOV word ptr [BP + -0x4],DX
  006b:24f7  MOV AX,0x0
  006b:24fa  MOV DX,AX
  006b:24fc  MOV word ptr [BP + -0x10],AX
  006b:24ff  MOV word ptr [BP + -0xe],DX
  006b:2502  MOV AX,0x0
  006b:2505  MOV DX,AX
  006b:2507  MOV word ptr [BP + -0x14],AX
  006b:250a  MOV word ptr [BP + -0x12],DX
  006b:250d  MOV AX,0x0
  006b:2510  MOV DX,AX
  006b:2512  MOV word ptr [BP + -0x18],AX
  006b:2515  MOV word ptr [BP + -0x16],DX
  006b:2518  LES BX,[BP + 0x4]
  006b:251b  MOV AX,word ptr ES:[BX + 0x21]
  006b:251f  OR AX,word ptr ES:[BX + 0x1f]
  006b:2523  JZ 0x006b:2528
  006b:2525  JMP 0x006b:2531
  006b:2528  MOV AX,0x2
  006b:252b  MOV SP,BP
  006b:252d  POP BP
  006b:252e  RET 0x8
  006b:2531  MOV word ptr [BP + -0x2],0x4
  006b:2536  LES BX,[BP + 0x4]
  006b:2539  MOV AX,word ptr ES:[BX + 0x27]
  006b:253d  MOV word ptr [BP + -0x8],AX
  006b:2540  OR AX,AX
  006b:2542  MOV AL,0xff
  006b:2544  JNZ 0x006b:2547
  006b:2546  INC AX
  006b:2547  LES BX,[BP + 0x4]
  006b:254a  MOV DI,word ptr ES:[BX + 0x25]
  006b:254e  OR DI,word ptr ES:[BX + 0x23]
  006b:2552  MOV CL,0xff
  006b:2554  JNZ 0x006b:2557
  006b:2556  INC CX
  006b:2557  AND AL,CL
  006b:2559  RCR AL,0x1
  006b:255b  JC 0x006b:2560
  006b:255d  JMP 0x006b:256a
  006b:2560  MOV AX,word ptr [BP + -0x2]
  006b:2563  ADD AX,word ptr [BP + -0x8]
  006b:2566  INC AX
  006b:2567  MOV word ptr [BP + -0x2],AX
  006b:256a  LEA AX,[BP + -0x6]
  006b:256d  PUSH SS
  006b:256e  PUSH AX
  006b:256f  MOV AX,word ptr [BP + -0x2]
  006b:2572  MOV DX,0x0
  006b:2575  PUSH DX
  006b:2576  PUSH AX
  006b:2577  MOV AX,0x0
  006b:257a  PUSH AX
  006b:257b  CALLF 0x01fa:0087
  006b:2580  CMP AX,0xffff
  006b:2584  JLE 0x006b:2589
  006b:2586  JMP 0x006b:2592
  006b:2589  MOV AX,0xfeee
  006b:258c  MOV SP,BP
  006b:258e  POP BP
  006b:258f  RET 0x8
  006b:2592  MOV AL,0x20
  006b:2594  LES DI,[BP + -0x6]
  006b:2597  MOV CX,word ptr [BP + -0x2]
  006b:259a  CLD
  006b:259b  STOSB.REP ES:DI
  006b:259d  CMP word ptr [BP + -0x8],0x0
  006b:25a1  JNZ 0x006b:25a6
  006b:25a3  JMP 0x006b:25c4
  006b:25a6  LES BX,[BP + 0x4]
  006b:25a9  LES SI,ES:[BX + 0x23]
  006b:25ad  PUSH ES
  006b:25ae  LES DI,[BP + -0x6]
  006b:25b1  MOV CX,word ptr [BP + -0x8]
  006b:25b4  PUSH DS
  006b:25b5  MOV DS,word ptr [BP + -0x30]
  006b:25b8  CLD
  006b:25b9  MOVSB.REP ES:DI,SI
  006b:25bb  POP DS
  006b:25bc  POP CX
  006b:25bd  MOV AX,word ptr [BP + -0x8]
  006b:25c0  INC AX
  006b:25c1  MOV word ptr [BP + -0x8],AX
  006b:25c4  LES BX,[BP + 0x4]
  006b:25c7  CMP byte ptr ES:[BX + 0x8],0x4
  006b:25cc  JZ 0x006b:25d1
  006b:25ce  JMP 0x006b:25e5
  006b:25d1  LES BX,[BP + -0x6]
  006b:25d4  MOV SI,word ptr [BP + -0x8]
  006b:25d7  LEA DI,[BX + SI]
  006b:25d9  MOV SI,0x15a
  006b:25dc  MOV CX,0x4
  006b:25df  CLD
  006b:25e0  MOVSB.REP ES:DI,SI
  006b:25e2  JMP 0x006b:2617
  006b:25e5  LES BX,[BP + 0x4]
  006b:25e8  CMP byte ptr ES:[BX + 0x8],0x2
  006b:25ed  JZ 0x006b:25f2
  006b:25ef  JMP 0x006b:2606
  006b:25f2  LES BX,[BP + -0x6]
  006b:25f5  MOV SI,word ptr [BP + -0x8]
  006b:25f8  LEA DI,[BX + SI]
  006b:25fa  MOV SI,0x15e
  006b:25fd  MOV CX,0x4
  006b:2600  CLD
  006b:2601  MOVSB.REP ES:DI,SI
  006b:2603  JMP 0x006b:2617
  006b:2606  LES BX,[BP + -0x6]
  006b:2609  MOV SI,word ptr [BP + -0x8]
  006b:260c  LEA DI,[BX + SI]
  006b:260e  MOV SI,0x162
  006b:2611  MOV CX,0x4
  006b:2614  CLD
  006b:2615  MOVSB.REP ES:DI,SI
  006b:2617  LES BX,[BP + 0x4]
  006b:261a  LES BX,ES:[BX + 0x1f]
  006b:261e  PUSH ES
  006b:261f  PUSH BX
  006b:2620  MOV AL,0x1
  006b:2622  PUSH AX
  006b:2623  MOV AL,0x0
  006b:2625  PUSH AX
  006b:2626  LEA AX,[BP + -0x10]
  006b:2629  PUSH SS
  006b:262a  PUSH AX
  006b:262b  CALLF 0x01f9:0000
  006b:2630  CMP AX,0xffff
  006b:2634  JLE 0x006b:2639
  006b:2636  JMP 0x006b:263e
  006b:2639  MOV word ptr [BP + -0x2a],0xfda4
  006b:263e  LES BX,[BP + 0x8]
  006b:2641  LES BX,ES:[BX + 0xe]
  006b:2645  PUSH ES
  006b:2646  PUSH BX
  006b:2647  LEA AX,[BP + -0xc]
  006b:264a  PUSH SS
  006b:264b  PUSH AX
  006b:264c  CALLF 0x01f0:0105
  006b:2651  CMP word ptr [BP + -0x2a],0xffff
  006b:2656  JG 0x006b:265b
  006b:2658  JMP 0x006b:2680
  006b:265b  LES BX,[BP + -0x6]
  006b:265e  PUSH ES
  006b:265f  PUSH BX
  006b:2660  PUSH word ptr [BP + -0x2]
  006b:2663  LES BX,[BP + -0xc]
  006b:2666  PUSH ES
  006b:2667  PUSH BX
  006b:2668  LEA AX,[BP + -0x14]
  006b:266b  PUSH SS
  006b:266c  PUSH AX
  006b:266d  CALLF 0x01f0:0168
  006b:2672  CMP AX,0xffff
  006b:2676  JLE 0x006b:267b
  006b:2678  JMP 0x006b:2680
  006b:267b  MOV word ptr [BP + -0x2a],0xfe7e
  006b:2680  CMP word ptr [BP + -0x2a],0xffff
  006b:2685  JG 0x006b:268a
  006b:2687  JMP 0x006b:26ad
  006b:268a  LES BX,[BP + -0x14]
  006b:268d  PUSH ES
  006b:268e  PUSH BX
  006b:268f  MOV AL,0x2
  006b:2691  PUSH AX
  006b:2692  MOV AL,0x0
  006b:2694  PUSH AX
  006b:2695  LEA AX,[BP + -0x18]
  006b:2698  PUSH SS
  006b:2699  PUSH AX
  006b:269a  CALLF 0x01f9:0000
  006b:269f  CMP AX,0xffff
  006b:26a3  JLE 0x006b:26a8
  006b:26a5  JMP 0x006b:26ad
  006b:26a8  MOV word ptr [BP + -0x2a],0xfda4
  006b:26ad  CMP word ptr [BP + -0x2],0x4
  006b:26b2  JZ 0x006b:26b7
  006b:26b4  JMP 0x006b:26bf
  006b:26b7  LES BX,[BP + -0x18]
  006b:26ba  MOV byte ptr ES:[BX + 0x3],0x0
  006b:26bf  MOV word ptr [BP + -0x28],0x0
  006b:26c4  LES BX,[BP + 0x4]
  006b:26c7  MOV AL,byte ptr ES:[BX + 0x9]
  006b:26cb  MOV AH,0x0
  006b:26cd  CMP AX,word ptr [BP + -0x28]
  006b:26d0  MOV AL,0xff
  006b:26d2  JA 0x006b:26d5
  006b:26d4  INC AX
  006b:26d5  CMP word ptr [BP + -0x2c],0xffff
  006b:26da  MOV CL,0xff
  006b:26dc  JG 0x006b:26df
  006b:26de  INC CX
  006b:26df  AND AL,CL
  006b:26e1  CMP word ptr [BP + -0x2a],0xffff
  006b:26e6  MOV CL,0xff
  006b:26e8  JG 0x006b:26eb
  006b:26ea  INC CX
  006b:26eb  AND AL,CL
  006b:26ed  RCR AL,0x1
  006b:26ef  JC 0x006b:26f4
  006b:26f1  JMP 0x006b:27d9
  006b:26f4  MOV AX,0x0
  006b:26f7  MOV DX,AX
  006b:26f9  MOV word ptr [BP + -0x1c],AX
  006b:26fc  MOV word ptr [BP + -0x1a],DX
  006b:26ff  MOV AX,0x0
  006b:2702  MOV DX,AX
  006b:2704  MOV word ptr [BP + -0x20],AX
  006b:2707  MOV word ptr [BP + -0x1e],DX
  006b:270a  LES BX,[BP + -0x10]
  006b:270d  PUSH ES
  006b:270e  PUSH BX
  006b:270f  LEA AX,[BP + -0x1c]
  006b:2712  PUSH SS
  006b:2713  PUSH AX
  006b:2714  CALLF 0x00ea:0002
  006b:2719  CMP AX,0xffff
  006b:271d  JLE 0x006b:2722
  006b:271f  JMP 0x006b:2727
  006b:2722  MOV word ptr [BP + -0x2a],0xfeb4
  006b:2727  CMP word ptr [BP + -0x2a],0xffff
  006b:272c  JG 0x006b:2731
  006b:272e  JMP 0x006b:274e
  006b:2731  LES BX,[BP + -0x18]
  006b:2734  PUSH ES
  006b:2735  PUSH BX
  006b:2736  LEA AX,[BP + -0x20]
  006b:2739  PUSH SS
  006b:273a  PUSH AX
  006b:273b  CALLF 0x00ea:0002
  006b:2740  CMP AX,0xffff
  006b:2744  JLE 0x006b:2749
  006b:2746  JMP 0x006b:274e
  006b:2749  MOV word ptr [BP + -0x2a],0xfeb4
  006b:274e  CMP word ptr [BP + -0x2a],0x2
  006b:2753  MOV AL,0xff
  006b:2755  JGE 0x006b:2758
  006b:2757  INC AX
  006b:2758  CMP word ptr [BP + -0x2a],0x101
  006b:275d  MOV CL,0xff
  006b:275f  JNZ 0x006b:2762
  006b:2761  INC CX
  006b:2762  AND AL,CL
  006b:2764  RCR AL,0x1
  006b:2766  JC 0x006b:276b
  006b:2768  JMP 0x006b:2789
  006b:276b  LES BX,[BP + -0x1c]
  006b:276e  PUSH ES
  006b:276f  PUSH BX
  006b:2770  LES BX,[BP + -0x20]
  006b:2773  PUSH ES
  006b:2774  PUSH BX
  006b:2775  MOV AX,0x1400
  006b:2778  PUSH AX
  006b:2779  LEA AX,[BP + -0x22]
  006b:277c  PUSH SS
  006b:277d  PUSH AX
  006b:277e  CALLF 0x00ea:15de
  006b:2783  MOV word ptr [BP + -0x2a],AX
  006b:2786  JMP 0x006b:274e
  006b:2789  MOV AX,word ptr [BP + -0x1a]
  006b:278c  OR AX,word ptr [BP + -0x1c]
  006b:278f  JNZ 0x006b:2794
  006b:2791  JMP 0x006b:27ac
  006b:2794  LES BX,[BP + -0x1c]
  006b:2797  PUSH ES
  006b:2798  PUSH BX
  006b:2799  CALLF 0x00ea:00d6
  006b:279e  CMP AX,0xffff
  006b:27a2  JLE 0x006b:27a7
  006b:27a4  JMP 0x006b:27ac
  006b:27a7  MOV word ptr [BP + -0x2c],0xfeb1
  006b:27ac  MOV AX,word ptr [BP + -0x1e]
  006b:27af  OR AX,word ptr [BP + -0x20]
  006b:27b2  JNZ 0x006b:27b7
  006b:27b4  JMP 0x006b:27cf
  006b:27b7  LES BX,[BP + -0x20]
  006b:27ba  PUSH ES
  006b:27bb  PUSH BX
  006b:27bc  CALLF 0x00ea:00d6
  006b:27c1  CMP AX,0xffff
  006b:27c5  JLE 0x006b:27ca
  006b:27c7  JMP 0x006b:27cf
  006b:27ca  MOV word ptr [BP + -0x2c],0xfeb1
  006b:27cf  MOV AX,word ptr [BP + -0x28]
  006b:27d2  INC AX
  006b:27d3  MOV word ptr [BP + -0x28],AX
  006b:27d6  JMP 0x006b:26c4
  006b:27d9  LES BX,[BP + 0x4]
  006b:27dc  TEST byte ptr ES:[BX + 0x14],0x4
  006b:27e1  JZ 0x006b:27e6
  006b:27e3  JMP 0x006b:2817
  006b:27e6  LES BX,[BP + 0x8]
  006b:27e9  LES AX,ES:[BX + 0x1a]
  006b:27ed  MOV word ptr [BP + -0x26],AX
  006b:27f0  MOV word ptr [BP + -0x24],ES
  006b:27f3  LES BX,[BP + -0x26]
  006b:27f6  LES BX,ES:[BX]
  006b:27f9  PUSH ES
  006b:27fa  PUSH BX
  006b:27fb  LES BX,[BP + 0x4]
  006b:27fe  LES BX,ES:[BX + 0x1f]
  006b:2802  PUSH ES
  006b:2803  PUSH BX
  006b:2804  CALLF 0x01f3:00d8
  006b:2809  CMP AX,0xffff
  006b:280d  JLE 0x006b:2812
  006b:280f  JMP 0x006b:2817
  006b:2812  MOV word ptr [BP + -0x2c],0xfe89
  006b:2817  MOV AX,word ptr [BP + -0x4]
  006b:281a  OR AX,word ptr [BP + -0x6]
  006b:281d  JNZ 0x006b:2822
  006b:281f  JMP 0x006b:283a
  006b:2822  LES BX,[BP + -0x6]
  006b:2825  PUSH ES
  006b:2826  PUSH BX
  006b:2827  CALLF 0x01fa:0090
  006b:282c  CMP AX,0xffff
  006b:2830  JLE 0x006b:2835
  006b:2832  JMP 0x006b:283a
  006b:2835  MOV word ptr [BP + -0x2e],0xfeca
  006b:283a  MOV AX,word ptr [BP + -0xe]
  006b:283d  OR AX,word ptr [BP + -0x10]
  006b:2840  JNZ 0x006b:2845
  006b:2842  JMP 0x006b:285d
  006b:2845  LES BX,[BP + -0x10]
  006b:2848  PUSH ES
  006b:2849  PUSH BX
  006b:284a  CALLF 0x01fa:0090
  006b:284f  CMP AX,0xffff
  006b:2853  JLE 0x006b:2858
  006b:2855  JMP 0x006b:285d
  006b:2858  MOV word ptr [BP + -0x2e],0xfeca
  006b:285d  MOV AX,word ptr [BP + -0x16]
  006b:2860  OR AX,word ptr [BP + -0x18]
  006b:2863  JNZ 0x006b:2868
  006b:2865  JMP 0x006b:2880
  006b:2868  LES BX,[BP + -0x18]
  006b:286b  PUSH ES
  006b:286c  PUSH BX
  006b:286d  CALLF 0x01fa:0090
  006b:2872  CMP AX,0xffff
  006b:2876  JLE 0x006b:287b
  006b:2878  JMP 0x006b:2880
  006b:287b  MOV word ptr [BP + -0x2e],0xfeca
  006b:2880  MOV AX,word ptr [BP + -0x12]
  006b:2883  OR AX,word ptr [BP + -0x14]
  006b:2886  JNZ 0x006b:288b
  006b:2888  JMP 0x006b:28a3
  006b:288b  LES BX,[BP + -0x14]
  006b:288e  PUSH ES
  006b:288f  PUSH BX
  006b:2890  CALLF 0x01fa:0090
  006b:2895  CMP AX,0xffff
  006b:2899  JLE 0x006b:289e
  006b:289b  JMP 0x006b:28a3
  006b:289e  MOV word ptr [BP + -0x2e],0xfeca
  006b:28a3  CMP word ptr [BP + -0x2a],0x2
  006b:28a8  JL 0x006b:28ad
  006b:28aa  JMP 0x006b:28b6
  006b:28ad  MOV AX,word ptr [BP + -0x2a]
  006b:28b0  MOV SP,BP
  006b:28b2  POP BP
  006b:28b3  RET 0x8
  006b:28b6  CMP word ptr [BP + -0x2c],0x2
  006b:28bb  JL 0x006b:28c0
  006b:28bd  JMP 0x006b:28c9
  006b:28c0  MOV AX,word ptr [BP + -0x2c]
  006b:28c3  MOV SP,BP
  006b:28c5  POP BP
  006b:28c6  RET 0x8
  006b:28c9  CMP word ptr [BP + -0x2e],0x2
  006b:28ce  JL 0x006b:28d3
  006b:28d0  JMP 0x006b:28dc
  006b:28d3  MOV AX,word ptr [BP + -0x2e]
  006b:28d6  MOV SP,BP
  006b:28d8  POP BP
  006b:28d9  RET 0x8
  006b:28dc  MOV AX,0x2
  006b:28df  MOV SP,BP
  006b:28e1  POP BP
  006b:28e2  RET 0x8

FUN_006b_28e5:
  006b:28e5  PUSH BP
  006b:28e6  MOV BP,SP
  006b:28e8  SUB SP,0x20
  006b:28ec  LES BX,[BP + 0x8]
  006b:28ef  LES AX,ES:[BX + 0x2]
  006b:28f3  MOV word ptr [BP + -0x4],AX
  006b:28f6  MOV word ptr [BP + -0x2],ES
  006b:28f9  LES BX,[BP + 0x8]
  006b:28fc  PUSH ES
  006b:28fd  PUSH BX
  006b:28fe  LES BX,[BP + 0x4]
  006b:2901  PUSH ES
  006b:2902  PUSH BX
  006b:2903  CALL 0x006b:1f69
  006b:2906  MOV word ptr [BP + -0x20],AX
  006b:2909  CMP AX,0xffff
  006b:290d  JLE 0x006b:2912
  006b:290f  JMP 0x006b:291b
  006b:2912  MOV AX,word ptr [BP + -0x20]
  006b:2915  MOV SP,BP
  006b:2917  POP BP
  006b:2918  RET 0x8
  006b:291b  LES BX,[BP + 0x8]
  006b:291e  PUSH ES
  006b:291f  PUSH BX
  006b:2920  LEA AX,[BP + -0x1a]
  006b:2923  PUSH SS
  006b:2924  PUSH AX
  006b:2925  LES BX,[BP + 0x4]
  006b:2928  PUSH ES
  006b:2929  PUSH BX
  006b:292a  CALL 0x006b:01d5
  006b:292d  MOV word ptr [BP + -0x20],AX
  006b:2930  CMP AX,0xffff
  006b:2934  JLE 0x006b:2939
  006b:2936  JMP 0x006b:2942
  006b:2939  MOV AX,word ptr [BP + -0x20]
  006b:293c  MOV SP,BP
  006b:293e  POP BP
  006b:293f  RET 0x8
  006b:2942  LES BX,[BP + 0x4]
  006b:2945  MOV AX,word ptr ES:[BX + 0x2b]
  006b:2949  OR AX,word ptr ES:[BX + 0x29]
  006b:294d  JNZ 0x006b:2952
  006b:294f  JMP 0x006b:2982
  006b:2952  LES BX,[BP + 0x4]
  006b:2955  LES BX,ES:[BX + 0x29]
  006b:2959  PUSH ES
  006b:295a  PUSH BX
  006b:295b  CALLF 0x01fa:0090
  006b:2960  CMP AX,0xffff
  006b:2964  JLE 0x006b:2969
  006b:2966  JMP 0x006b:2972
  006b:2969  MOV AX,0xfeca
  006b:296c  MOV SP,BP
  006b:296e  POP BP
  006b:296f  RET 0x8
  006b:2972  MOV AX,0x0
  006b:2975  MOV DX,AX
  006b:2977  LES BX,[BP + 0x4]
  006b:297a  MOV word ptr ES:[BX + 0x29],AX
  006b:297e  MOV word ptr ES:[BX + 0x2b],DX
  006b:2982  LES BX,[BP + 0x4]
  006b:2985  MOV AX,word ptr ES:[BX + 0x6]
  006b:2989  LES BX,[BP + 0x4]
  006b:298c  MOV word ptr ES:[BX + 0x39],AX
  006b:2990  LES BX,[BP + 0x4]
  006b:2993  MOV byte ptr ES:[BX + 0x3f],0x0
  006b:2998  LES BX,[BP + 0x4]
  006b:299b  MOV word ptr ES:[BX + 0x3b],0x0
  006b:29a1  LES BX,[BP + 0x4]
  006b:29a4  MOV word ptr ES:[BX + 0x3d],0x0
  006b:29aa  LES BX,[BP + 0x4]
  006b:29ad  CMP byte ptr ES:[BX + 0x15],0xff
  006b:29b2  JZ 0x006b:29b7
  006b:29b4  JMP 0x006b:29de
  006b:29b7  LES BX,[BP + 0x8]
  006b:29ba  PUSH ES
  006b:29bb  PUSH BX
  006b:29bc  LES BX,[BP + 0x4]
  006b:29bf  PUSH ES
  006b:29c0  PUSH BX
  006b:29c1  LEA AX,[BP + -0x1a]
  006b:29c4  PUSH SS
  006b:29c5  PUSH AX
  006b:29c6  CALL 0x006b:0913
  006b:29c9  MOV word ptr [BP + -0x20],AX
  006b:29cc  CMP AX,0xffff
  006b:29d0  JLE 0x006b:29d5
  006b:29d2  JMP 0x006b:29de
  006b:29d5  MOV AX,word ptr [BP + -0x20]
  006b:29d8  MOV SP,BP
  006b:29da  POP BP
  006b:29db  RET 0x8
  006b:29de  LES BX,[BP + 0x4]
  006b:29e1  CMP byte ptr ES:[BX + 0x3f],0x0
  006b:29e6  JZ 0x006b:29eb
  006b:29e8  JMP 0x006b:2a0c
  006b:29eb  LES BX,[BP + 0x4]
  006b:29ee  PUSH ES
  006b:29ef  PUSH BX
  006b:29f0  LES BX,[BP + 0x4]
  006b:29f3  PUSH word ptr ES:[BX + 0x4]
  006b:29f7  LES BX,[BP + 0x4]
  006b:29fa  MOV AX,word ptr ES:[BX + 0x6]
  006b:29fe  LES BX,[BP + 0x4]
  006b:2a01  ADD AX,word ptr ES:[BX + 0x3d]
  006b:2a05  PUSH AX
  006b:2a06  CALL 0x006b:0aae
  006b:2a09  JMP 0x006b:2a2a
  006b:2a0c  LES BX,[BP + 0x4]
  006b:2a0f  PUSH ES
  006b:2a10  PUSH BX
  006b:2a11  LES BX,[BP + 0x4]
  006b:2a14  MOV AX,word ptr ES:[BX + 0x4]
  006b:2a18  LES BX,[BP + 0x4]
  006b:2a1b  ADD AX,word ptr ES:[BX + 0x3b]
  006b:2a1f  PUSH AX
  006b:2a20  LES BX,[BP + 0x4]
  006b:2a23  PUSH word ptr ES:[BX + 0x6]
  006b:2a27  CALL 0x006b:0aae
  006b:2a2a  LES BX,[BP + -0x4]
  006b:2a2d  LES BX,ES:[BX + 0x6a]
  006b:2a31  PUSH ES
  006b:2a32  PUSH BX
  006b:2a33  LES BX,[BP + 0x4]
  006b:2a36  PUSH ES
  006b:2a37  PUSH BX
  006b:2a38  CALL 0x006b:2231
  006b:2a3b  MOV word ptr [BP + -0x20],AX
  006b:2a3e  CMP AX,0xffff
  006b:2a42  JLE 0x006b:2a47
  006b:2a44  JMP 0x006b:2a50
  006b:2a47  MOV AX,word ptr [BP + -0x20]
  006b:2a4a  MOV SP,BP
  006b:2a4c  POP BP
  006b:2a4d  RET 0x8
  006b:2a50  LES BX,[BP + -0x4]
  006b:2a53  PUSH ES
  006b:2a54  PUSH BX
  006b:2a55  LES BX,[BP + 0x4]
  006b:2a58  PUSH ES
  006b:2a59  PUSH BX
  006b:2a5a  CALL 0x006b:00f3
  006b:2a5d  MOV word ptr [BP + -0x20],AX
  006b:2a60  CMP AX,0xffff
  006b:2a64  JLE 0x006b:2a69
  006b:2a66  JMP 0x006b:2a72
  006b:2a69  MOV AX,word ptr [BP + -0x20]
  006b:2a6c  MOV SP,BP
  006b:2a6e  POP BP
  006b:2a6f  RET 0x8
  006b:2a72  LES BX,[BP + 0x4]
  006b:2a75  CMP byte ptr ES:[BX + 0x14],0x1
  006b:2a7a  JNZ 0x006b:2a7f
  006b:2a7c  JMP 0x006b:2aa6
  006b:2a7f  LES BX,[BP + 0x8]
  006b:2a82  PUSH ES
  006b:2a83  PUSH BX
  006b:2a84  LES BX,[BP + 0x4]
  006b:2a87  PUSH ES
  006b:2a88  PUSH BX
  006b:2a89  LEA AX,[BP + -0x1a]
  006b:2a8c  PUSH SS
  006b:2a8d  PUSH AX
  006b:2a8e  CALL 0x006b:129c
  006b:2a91  MOV word ptr [BP + -0x20],AX
  006b:2a94  CMP AX,0xffff
  006b:2a98  JLE 0x006b:2a9d
  006b:2a9a  JMP 0x006b:2aa6
  006b:2a9d  MOV AX,word ptr [BP + -0x20]
  006b:2aa0  MOV SP,BP
  006b:2aa2  POP BP
  006b:2aa3  RET 0x8
  006b:2aa6  LES BX,[BP + 0x4]
  006b:2aa9  CMP byte ptr ES:[BX + 0x14],0x2
  006b:2aae  JNZ 0x006b:2ab3
  006b:2ab0  JMP 0x006b:2afd
  006b:2ab3  LES BX,[BP + 0x4]
  006b:2ab6  MOV AL,byte ptr ES:[BX + 0x40]
  006b:2aba  NOT AL
  006b:2abc  LES BX,[BP + 0x4]
  006b:2abf  MOV CL,byte ptr ES:[BX + 0x14]
  006b:2ac3  AND CL,0x1
  006b:2ac6  OR CL,CL
  006b:2ac8  MOV CL,0xff
  006b:2aca  JNZ 0x006b:2acd
  006b:2acc  INC CX
  006b:2acd  OR AL,CL
  006b:2acf  RCR AL,0x1
  006b:2ad1  JC 0x006b:2ad6
  006b:2ad3  JMP 0x006b:2afd
  006b:2ad6  LES BX,[BP + 0x8]
  006b:2ad9  PUSH ES
  006b:2ada  PUSH BX
  006b:2adb  LES BX,[BP + 0x4]
  006b:2ade  PUSH ES
  006b:2adf  PUSH BX
  006b:2ae0  LEA AX,[BP + -0x1a]
  006b:2ae3  PUSH SS
  006b:2ae4  PUSH AX
  006b:2ae5  CALL 0x006b:17d9
  006b:2ae8  MOV word ptr [BP + -0x20],AX
  006b:2aeb  CMP AX,0xffff
  006b:2aef  JLE 0x006b:2af4
  006b:2af1  JMP 0x006b:2afd
  006b:2af4  MOV AX,word ptr [BP + -0x20]
  006b:2af7  MOV SP,BP
  006b:2af9  POP BP
  006b:2afa  RET 0x8
  006b:2afd  LES BX,[BP + 0x4]
  006b:2b00  MOV AL,byte ptr ES:[BX + 0x14]
  006b:2b04  AND AL,0x4
  006b:2b07  OR AL,AL
  006b:2b09  MOV AL,0xff
  006b:2b0b  JNZ 0x006b:2b0e
  006b:2b0d  INC AX
  006b:2b0e  LES BX,[BP + 0x4]
  006b:2b11  MOV CL,byte ptr ES:[BX + 0x14]
  006b:2b15  AND CL,0x8
  006b:2b18  OR CL,CL
  006b:2b1a  MOV CL,0xff
  006b:2b1c  JNZ 0x006b:2b1f
  006b:2b1e  INC CX
  006b:2b1f  OR AL,CL
  006b:2b21  LES BX,[BP + 0x4]
  006b:2b24  CMP byte ptr ES:[BX + 0x14],0x0
  006b:2b29  MOV CL,0xff
  006b:2b2b  JZ 0x006b:2b2e
  006b:2b2d  INC CX
  006b:2b2e  OR AL,CL
  006b:2b30  RCR AL,0x1
  006b:2b32  JC 0x006b:2b37
  006b:2b34  JMP 0x006b:2b5e
  006b:2b37  LES BX,[BP + 0x8]
  006b:2b3a  PUSH ES
  006b:2b3b  PUSH BX
  006b:2b3c  LES BX,[BP + 0x4]
  006b:2b3f  PUSH ES
  006b:2b40  PUSH BX
  006b:2b41  LEA AX,[BP + -0x1a]
  006b:2b44  PUSH SS
  006b:2b45  PUSH AX
  006b:2b46  CALL 0x006b:1d7a
  006b:2b49  MOV word ptr [BP + -0x20],AX
  006b:2b4c  CMP AX,0xffff
  006b:2b50  JLE 0x006b:2b55
  006b:2b52  JMP 0x006b:2b5e
  006b:2b55  MOV AX,word ptr [BP + -0x20]
  006b:2b58  MOV SP,BP
  006b:2b5a  POP BP
  006b:2b5b  RET 0x8
  006b:2b5e  LES BX,[BP + 0x8]
  006b:2b61  LES AX,ES:[BX + 0x1a]
  006b:2b65  MOV word ptr [BP + -0x1e],AX
  006b:2b68  MOV word ptr [BP + -0x1c],ES
  006b:2b6b  LES BX,[BP + 0x4]
  006b:2b6e  MOV AX,word ptr ES:[BX + 0x1d]
  006b:2b72  OR AX,word ptr ES:[BX + 0x1b]
  006b:2b76  MOV AL,0xff
  006b:2b78  JNZ 0x006b:2b7b
  006b:2b7a  INC AX
  006b:2b7b  LES BX,[BP + 0x4]
  006b:2b7e  MOV CL,byte ptr ES:[BX + 0x14]
  006b:2b82  AND CL,0x2
  006b:2b85  OR CL,CL
  006b:2b87  MOV CL,0xff
  006b:2b89  JZ 0x006b:2b8c
  006b:2b8b  INC CX
  006b:2b8c  AND AL,CL
  006b:2b8e  RCR AL,0x1
  006b:2b90  JC 0x006b:2b95
  006b:2b92  JMP 0x006b:2bbd
  006b:2b95  LES BX,[BP + -0x1e]
  006b:2b98  LES BX,ES:[BX]
  006b:2b9b  PUSH ES
  006b:2b9c  PUSH BX
  006b:2b9d  LES BX,[BP + 0x4]
  006b:2ba0  LES BX,ES:[BX + 0x1b]
  006b:2ba4  PUSH ES
  006b:2ba5  PUSH BX
  006b:2ba6  CALLF 0x01f3:00d8
  006b:2bab  CMP AX,0xffff
  006b:2baf  JLE 0x006b:2bb4
  006b:2bb1  JMP 0x006b:2bbd
  006b:2bb4  MOV AX,0xfe89
  006b:2bb7  MOV SP,BP
  006b:2bb9  POP BP
  006b:2bba  RET 0x8
  006b:2bbd  LES BX,[BP + 0x4]
  006b:2bc0  MOV AX,word ptr ES:[BX + 0x19]
  006b:2bc4  OR AX,word ptr ES:[BX + 0x17]
  006b:2bc8  MOV AL,0xff
  006b:2bca  JNZ 0x006b:2bcd
  006b:2bcc  INC AX
  006b:2bcd  LES BX,[BP + 0x4]
  006b:2bd0  MOV CL,byte ptr ES:[BX + 0x14]
  006b:2bd4  AND CL,0x1
  006b:2bd7  OR CL,CL
  006b:2bd9  MOV CL,0xff
  006b:2bdb  JZ 0x006b:2bde
  006b:2bdd  INC CX
  006b:2bde  AND AL,CL
  006b:2be0  RCR AL,0x1
  006b:2be2  JC 0x006b:2be7
  006b:2be4  JMP 0x006b:2c0f
  006b:2be7  LES BX,[BP + -0x1e]
  006b:2bea  LES BX,ES:[BX]
  006b:2bed  PUSH ES
  006b:2bee  PUSH BX
  006b:2bef  LES BX,[BP + 0x4]
  006b:2bf2  LES BX,ES:[BX + 0x17]
  006b:2bf6  PUSH ES
  006b:2bf7  PUSH BX
  006b:2bf8  CALLF 0x01f3:00d8
  006b:2bfd  CMP AX,0xffff
  006b:2c01  JLE 0x006b:2c06
  006b:2c03  JMP 0x006b:2c0f
  006b:2c06  MOV AX,0xfe89
  006b:2c09  MOV SP,BP
  006b:2c0b  POP BP
  006b:2c0c  RET 0x8
  006b:2c0f  LES BX,[BP + 0x4]
  006b:2c12  CMP word ptr ES:[BX + 0x27],0x0
  006b:2c17  JNZ 0x006b:2c1c
  006b:2c19  JMP 0x006b:2c56
  006b:2c1c  LES BX,[BP + 0x4]
  006b:2c1f  CMP byte ptr ES:[BX + 0x14],0x0
  006b:2c24  MOV AL,0xff
  006b:2c26  JZ 0x006b:2c29
  006b:2c28  INC AX
  006b:2c29  LES BX,[BP + 0x4]
  006b:2c2c  MOV CL,byte ptr ES:[BX + 0x14]
  006b:2c30  AND CL,0x8
  006b:2c33  OR CL,CL
  006b:2c35  MOV CL,0xff
  006b:2c37  JNZ 0x006b:2c3a
  006b:2c39  INC CX
  006b:2c3a  OR AL,CL
  006b:2c3c  RCR AL,0x1
  006b:2c3e  JC 0x006b:2c43
  006b:2c40  JMP 0x006b:2c56
  006b:2c43  LES BX,[BP + 0x8]
  006b:2c46  PUSH ES
  006b:2c47  PUSH BX
  006b:2c48  LES BX,[BP + 0x4]
  006b:2c4b  PUSH ES
  006b:2c4c  PUSH BX
  006b:2c4d  CALL 0x006b:24d6
  006b:2c50  MOV SP,BP
  006b:2c52  POP BP
  006b:2c53  RET 0x8
  006b:2c56  MOV AX,0x2
  006b:2c59  MOV SP,BP
  006b:2c5b  POP BP
  006b:2c5c  RET 0x8

FUN_006b_2c5f:
  006b:2c5f  PUSH BP
  006b:2c60  MOV BP,SP
  006b:2c62  SUB SP,0xa
  006b:2c66  LES BX,[BP + 0x8]
  006b:2c69  MOV AX,word ptr ES:[BX + 0x6]
  006b:2c6d  MOV word ptr [BP + -0x2],AX
  006b:2c70  LES BX,[BP + 0x8]
  006b:2c73  MOV AX,word ptr ES:[BX + 0x6]
  006b:2c77  LES BX,[BP + 0x8]
  006b:2c7a  ADD AX,word ptr ES:[BX + 0x2]
  006b:2c7e  MOV word ptr [BP + -0x6],AX
  006b:2c81  MOV AX,word ptr [BP + -0x2]
  006b:2c84  CMP AX,word ptr [BP + -0x6]
  006b:2c87  JC 0x006b:2c8c
  006b:2c89  JMP 0x006b:2e58
  006b:2c8c  LES BX,[BP + 0x8]
  006b:2c8f  MOV SI,word ptr [BP + -0x2]
  006b:2c92  MOV AL,byte ptr ES:[BX + SI + 0x8]
  006b:2c96  MOV byte ptr [BP + -0x9],AL
  006b:2c99  MOV DI,0x20
  006b:2c9c  MOV CX,0x9
  006b:2c9f  PUSH DS
  006b:2ca0  POP ES
  006b:2ca1  CLD
  006b:2ca2  MOV DX,CX
  006b:2ca4  JCXZ 0x006b:2cac
  006b:2ca6  SCASB.REPNE ES:DI
  006b:2ca8  JNZ 0x006b:2ca2
  006b:2caa  SUB DX,CX
  006b:2cac  DEC DX
  006b:2cad  MOV word ptr [BP + -0x4],DX
  006b:2cb0  CMP DX,0xffff
  006b:2cb4  JNZ 0x006b:2cb9
  006b:2cb6  JMP 0x006b:2e11
  006b:2cb9  MOV BX,word ptr [BP + -0x4]
  006b:2cbc  SHL BX,0x1
  006b:2cbe  JMP word ptr CS:[BX + 0x2dfc]
  006b:2cc3  LES BX,[BP + 0x4]
  006b:2cc6  MOV AL,byte ptr ES:[BX]
  006b:2cc9  OR AL,0x1
  006b:2ccc  LES BX,[BP + 0x4]
  006b:2ccf  MOV byte ptr ES:[BX],AL
  006b:2cd2  JMP 0x006b:2e0e
  006b:2cd5  LES BX,[BP + 0x4]
  006b:2cd8  MOV AL,byte ptr ES:[BX]
  006b:2cdb  OR AL,0x2
  006b:2cde  LES BX,[BP + 0x4]
  006b:2ce1  MOV byte ptr ES:[BX],AL
  006b:2ce4  JMP 0x006b:2e0e
  006b:2ce7  LES BX,[BP + 0x4]
  006b:2cea  MOV AL,byte ptr ES:[BX]
  006b:2ced  OR AL,0x4
  006b:2cf0  LES BX,[BP + 0x4]
  006b:2cf3  MOV byte ptr ES:[BX],AL
  006b:2cf6  JMP 0x006b:2e0e
  006b:2cf9  LES BX,[BP + 0x4]
  006b:2cfc  MOV AL,byte ptr ES:[BX]
  006b:2cff  OR AL,0x8
  006b:2d02  LES BX,[BP + 0x4]
  006b:2d05  MOV byte ptr ES:[BX],AL
  006b:2d08  JMP 0x006b:2e0e
  006b:2d0b  LES BX,[BP + 0x4]
  006b:2d0e  MOV byte ptr ES:[BX + 0x1],0x4
  006b:2d13  JMP 0x006b:2e0e
  006b:2d16  LES BX,[BP + 0x4]
  006b:2d19  MOV byte ptr ES:[BX + 0x1],0x2
  006b:2d1e  JMP 0x006b:2e0e
  006b:2d21  LES BX,[BP + 0x4]
  006b:2d24  MOV byte ptr ES:[BX + 0x1],0x1
  006b:2d29  JMP 0x006b:2e0e
  006b:2d2c  LES BX,[BP + 0x4]
  006b:2d2f  MOV byte ptr ES:[BX + 0x3],0x0
  006b:2d34  JMP 0x006b:2e0e
  006b:2d37  MOV AX,word ptr [BP + -0x6]
  006b:2d3a  SUB AX,word ptr [BP + -0x2]
  006b:2d3d  CMP AX,0x1
  006b:2d41  JBE 0x006b:2d46
  006b:2d43  JMP 0x006b:2d4f
  006b:2d46  MOV AX,0xfda2
  006b:2d49  MOV SP,BP
  006b:2d4b  POP BP
  006b:2d4c  RET 0x8
  006b:2d4f  MOV CX,word ptr [BP + -0x6]
  006b:2d52  SUB CX,word ptr [BP + -0x2]
  006b:2d55  DEC CX
  006b:2d56  LES BX,[BP + 0x8]
  006b:2d59  MOV SI,word ptr [BP + -0x2]
  006b:2d5c  LEA DI,[BX + SI + 0x9]
  006b:2d5f  MOV AL,0x20
  006b:2d61  CLD
  006b:2d62  MOV DX,CX
  006b:2d64  JCXZ 0x006b:2d6c
  006b:2d66  SCASB.REPNE ES:DI
  006b:2d68  JNZ 0x006b:2d62
  006b:2d6a  SUB DX,CX
  006b:2d6c  DEC DX
  006b:2d6d  MOV word ptr [BP + -0x8],DX
  006b:2d70  CMP DX,0xffff
  006b:2d74  JZ 0x006b:2d79
  006b:2d76  JMP 0x006b:2d83
  006b:2d79  MOV AX,word ptr [BP + -0x6]
  006b:2d7c  SUB AX,word ptr [BP + -0x2]
  006b:2d7f  DEC AX
  006b:2d80  MOV word ptr [BP + -0x8],AX
  006b:2d83  CMP word ptr [BP + -0x8],0x0
  006b:2d87  JZ 0x006b:2d8c
  006b:2d89  JMP 0x006b:2d95
  006b:2d8c  MOV AX,0xfda2
  006b:2d8f  MOV SP,BP
  006b:2d91  POP BP
  006b:2d92  RET 0x8
  006b:2d95  MOV AX,word ptr [BP + -0x8]
  006b:2d98  INC AX
  006b:2d99  LES BX,[BP + 0x4]
  006b:2d9c  MOV word ptr ES:[BX + 0x8],AX
  006b:2da0  LES BX,[BP + 0x4]
  006b:2da3  LEA AX,[BX + 0x4]
  006b:2da6  PUSH ES
  006b:2da7  PUSH AX
  006b:2da8  LES BX,[BP + 0x4]
  006b:2dab  MOV AX,word ptr ES:[BX + 0x8]
  006b:2daf  MOV DX,0x0
  006b:2db2  PUSH DX
  006b:2db3  PUSH AX
  006b:2db4  MOV AX,0x0
  006b:2db7  PUSH AX
  006b:2db8  CALLF 0x01fa:0087
  006b:2dbd  CMP AX,0xffff
  006b:2dc1  JLE 0x006b:2dc6
  006b:2dc3  JMP 0x006b:2dcf
  006b:2dc6  MOV AX,0xfeee
  006b:2dc9  MOV SP,BP
  006b:2dcb  POP BP
  006b:2dcc  RET 0x8
  006b:2dcf  LES BX,[BP + 0x4]
  006b:2dd2  MOV CX,word ptr ES:[BX + 0x8]
  006b:2dd6  LES BX,[BP + 0x8]
  006b:2dd9  MOV SI,word ptr [BP + -0x2]
  006b:2ddc  LEA SI,[BX + SI + 0x8]
  006b:2ddf  PUSH ES
  006b:2de0  LES BX,[BP + 0x4]
  006b:2de3  LES DI,ES:[BX + 0x4]
  006b:2de7  PUSH DS
  006b:2de8  MOV DS,word ptr [BP + -0xc]
  006b:2deb  CLD
  006b:2dec  MOVSB.REP ES:DI,SI
  006b:2dee  POP DS
  006b:2def  POP CX
  006b:2df0  MOV AX,word ptr [BP + -0x2]
  006b:2df3  ADD AX,word ptr [BP + -0x8]
  006b:2df6  MOV word ptr [BP + -0x2],AX
  006b:2df9  JMP 0x006b:2e0e
  006b:2e0e  JMP 0x006b:2e4e
  006b:2e11  CMP byte ptr [BP + -0x9],0x30
  006b:2e15  MOV AL,0xff
  006b:2e17  JA 0x006b:2e1a
  006b:2e19  INC AX
  006b:2e1a  CMP byte ptr [BP + -0x9],0x39
  006b:2e1e  MOV CL,0xff
  006b:2e20  JBE 0x006b:2e23
  006b:2e22  INC CX
  006b:2e23  AND AL,CL
  006b:2e25  RCR AL,0x1
  006b:2e27  JC 0x006b:2e2c
  006b:2e29  JMP 0x006b:2e3c
  006b:2e2c  MOV AL,byte ptr [BP + -0x9]
  006b:2e2f  SUB AL,0x30
  006b:2e32  LES BX,[BP + 0x4]
  006b:2e35  MOV byte ptr ES:[BX + 0x2],AL
  006b:2e39  JMP 0x006b:2e4e
  006b:2e3c  CMP byte ptr [BP + -0x9],0x20
  006b:2e40  JNZ 0x006b:2e45
  006b:2e42  JMP 0x006b:2e4e
  006b:2e45  MOV AX,0xfebe
  006b:2e48  MOV SP,BP
  006b:2e4a  POP BP
  006b:2e4b  RET 0x8
  006b:2e4e  MOV AX,word ptr [BP + -0x2]
  006b:2e51  INC AX
  006b:2e52  MOV word ptr [BP + -0x2],AX
  006b:2e55  JMP 0x006b:2c81
  006b:2e58  MOV AX,0x2
  006b:2e5b  MOV SP,BP
  006b:2e5d  POP BP
  006b:2e5e  RET 0x8

FUN_006b_2e61:
  006b:2e61  PUSH BP
  006b:2e62  MOV BP,SP
  006b:2e64  SUB SP,0x10
  006b:2e68  LES BX,[BP + 0x8]
  006b:2e6b  LES AX,ES:[BX + 0x24]
  006b:2e6f  MOV word ptr [BP + -0x4],AX
  006b:2e72  MOV word ptr [BP + -0x2],ES
  006b:2e75  LES BX,[BP + -0x4]
  006b:2e78  CMP word ptr ES:[BX + 0x2],0x0
  006b:2e7d  JZ 0x006b:2e82
  006b:2e7f  JMP 0x006b:2e8b
  006b:2e82  MOV AX,0x2
  006b:2e85  MOV SP,BP
  006b:2e87  POP BP
  006b:2e88  RET 0x8
  006b:2e8b  LES BX,[BP + -0x4]
  006b:2e8e  PUSH ES
  006b:2e8f  PUSH BX
  006b:2e90  CALLF 0x0184:0002
  006b:2e95  MOV AL,0x0
  006b:2e97  LEA DI,[BP + -0xe]
  006b:2e9a  MOV CX,0xa
  006b:2e9d  PUSH SS
  006b:2e9e  POP ES
  006b:2e9f  CLD
  006b:2ea0  STOSB.REP ES:DI
  006b:2ea2  MOV byte ptr [BP + -0xb],0xff
  006b:2ea6  LES BX,[BP + -0x4]
  006b:2ea9  PUSH ES
  006b:2eaa  PUSH BX
  006b:2eab  LEA AX,[BP + -0xe]
  006b:2eae  PUSH SS
  006b:2eaf  PUSH AX
  006b:2eb0  CALL 0x006b:2c5f
  006b:2eb3  MOV word ptr [BP + -0x10],AX
  006b:2eb6  CMP AX,0xffff
  006b:2eba  JLE 0x006b:2ebf
  006b:2ebc  JMP 0x006b:2ec8
  006b:2ebf  MOV AX,word ptr [BP + -0x10]
  006b:2ec2  MOV SP,BP
  006b:2ec4  POP BP
  006b:2ec5  RET 0x8
  006b:2ec8  CMP byte ptr [BP + -0xc],0x0
  006b:2ecc  JNZ 0x006b:2ed1
  006b:2ece  JMP 0x006b:2edb
  006b:2ed1  MOV AL,byte ptr [BP + -0xc]
  006b:2ed4  LES BX,[BP + 0x4]
  006b:2ed7  MOV byte ptr ES:[BX + 0x9],AL
  006b:2edb  CMP byte ptr [BP + -0xe],0x0
  006b:2edf  JNZ 0x006b:2ee4
  006b:2ee1  JMP 0x006b:2ef5
  006b:2ee4  MOV AL,byte ptr [BP + -0xe]
  006b:2ee7  LES BX,[BP + 0x4]
  006b:2eea  OR AL,byte ptr ES:[BX + 0x14]
  006b:2eee  LES BX,[BP + 0x4]
  006b:2ef1  MOV byte ptr ES:[BX + 0x14],AL
  006b:2ef5  CMP byte ptr [BP + -0xd],0x0
  006b:2ef9  JNZ 0x006b:2efe
  006b:2efb  JMP 0x006b:2f08
  006b:2efe  MOV AL,byte ptr [BP + -0xd]
  006b:2f01  LES BX,[BP + 0x4]
  006b:2f04  MOV byte ptr ES:[BX + 0x8],AL
  006b:2f08  CMP byte ptr [BP + -0xb],0x0
  006b:2f0c  JZ 0x006b:2f11
  006b:2f0e  JMP 0x006b:2f19
  006b:2f11  LES BX,[BP + 0x4]
  006b:2f14  MOV byte ptr ES:[BX + 0x15],0x0
  006b:2f19  MOV AX,word ptr [BP + -0x8]
  006b:2f1c  OR AX,word ptr [BP + -0xa]
  006b:2f1f  MOV AL,0xff
  006b:2f21  JNZ 0x006b:2f24
  006b:2f23  INC AX
  006b:2f24  CMP word ptr [BP + -0x6],0x0
  006b:2f28  MOV CL,0xff
  006b:2f2a  JNZ 0x006b:2f2d
  006b:2f2c  INC CX
  006b:2f2d  AND AL,CL
  006b:2f2f  MOV CL,byte ptr [BP + -0xe]
  006b:2f32  AND CL,0x8
  006b:2f35  OR CL,CL
  006b:2f37  MOV CL,0xff
  006b:2f39  JNZ 0x006b:2f3c
  006b:2f3b  INC CX
  006b:2f3c  OR AL,CL
  006b:2f3e  RCR AL,0x1
  006b:2f40  JC 0x006b:2f45
  006b:2f42  JMP 0x006b:2fa3
  006b:2f45  LES BX,[BP + 0x4]
  006b:2f48  MOV AX,word ptr ES:[BX + 0x25]
  006b:2f4c  OR AX,word ptr ES:[BX + 0x23]
  006b:2f50  JNZ 0x006b:2f55
  006b:2f52  JMP 0x006b:2f89
  006b:2f55  LES BX,[BP + 0x4]
  006b:2f58  LES BX,ES:[BX + 0x23]
  006b:2f5c  PUSH ES
  006b:2f5d  PUSH BX
  006b:2f5e  CALLF 0x01fa:0090
  006b:2f63  MOV word ptr [BP + -0x10],AX
  006b:2f66  MOV AX,0x0
  006b:2f69  MOV DX,AX
  006b:2f6b  LES BX,[BP + 0x4]
  006b:2f6e  MOV word ptr ES:[BX + 0x23],AX
  006b:2f72  MOV word ptr ES:[BX + 0x25],DX
  006b:2f76  CMP word ptr [BP + -0x10],0xffff
  006b:2f7b  JLE 0x006b:2f80
  006b:2f7d  JMP 0x006b:2f89
  006b:2f80  MOV AX,0xfeca
  006b:2f83  MOV SP,BP
  006b:2f85  POP BP
  006b:2f86  RET 0x8
  006b:2f89  LES AX,[BP + -0xa]
  006b:2f8c  PUSH ES
  006b:2f8d  LES BX,[BP + 0x4]
  006b:2f90  MOV word ptr ES:[BX + 0x23],AX
  006b:2f94  POP DX
  006b:2f95  MOV word ptr ES:[BX + 0x25],DX
  006b:2f99  MOV AX,word ptr [BP + -0x6]
  006b:2f9c  LES BX,[BP + 0x4]
  006b:2f9f  MOV word ptr ES:[BX + 0x27],AX
  006b:2fa3  MOV AX,0x2
  006b:2fa6  MOV SP,BP
  006b:2fa8  POP BP
  006b:2fa9  RET 0x8

FUN_006b_2fac:
  006b:2fac  PUSH BP
  006b:2fad  MOV BP,SP
  006b:2faf  SUB SP,0xe
  006b:2fb3  LES BX,[BP + 0x8]
  006b:2fb6  LES AX,ES:[BX + 0x24]
  006b:2fba  MOV word ptr [BP + -0x4],AX
  006b:2fbd  MOV word ptr [BP + -0x2],ES
  006b:2fc0  LES BX,[BP + -0x4]
  006b:2fc3  PUSH ES
  006b:2fc4  PUSH BX
  006b:2fc5  CALLF 0x0184:0002
  006b:2fca  LES BX,[BP + -0x4]
  006b:2fcd  MOV AX,word ptr ES:[BX + 0x2]
  006b:2fd1  MOV word ptr [BP + -0xc],AX
  006b:2fd4  OR AX,AX
  006b:2fd6  JZ 0x006b:2fdb
  006b:2fd8  JMP 0x006b:2fe4
  006b:2fdb  MOV AX,0x2
  006b:2fde  MOV SP,BP
  006b:2fe0  POP BP
  006b:2fe1  RET 0x8
  006b:2fe4  LES BX,[BP + -0x4]
  006b:2fe7  PUSH ES
  006b:2fe8  LES SI,[BP + -0x4]
  006b:2feb  MOV SI,word ptr ES:[SI + 0x6]
  006b:2fef  POP ES
  006b:2ff0  LEA DI,[BX + SI + 0x8]
  006b:2ff3  MOV AL,0x2e
  006b:2ff5  MOV CX,word ptr [BP + -0xc]
  006b:2ff8  CLD
  006b:2ff9  MOV DX,CX
  006b:2ffb  JCXZ 0x006b:3003
  006b:2ffd  SCASB.REPNE ES:DI
  006b:2fff  JNZ 0x006b:2ff9
  006b:3001  SUB DX,CX
  006b:3003  DEC DX
  006b:3004  MOV word ptr [BP + -0xe],DX
  006b:3007  CMP DX,0xffff
  006b:300b  JNZ 0x006b:3010
  006b:300d  JMP 0x006b:3028
  006b:3010  CMP word ptr [BP + -0xe],0x0
  006b:3014  JZ 0x006b:3019
  006b:3016  JMP 0x006b:3022
  006b:3019  MOV AX,0xfe88
  006b:301c  MOV SP,BP
  006b:301e  POP BP
  006b:301f  RET 0x8
  006b:3022  MOV AX,word ptr [BP + -0xe]
  006b:3025  MOV word ptr [BP + -0xc],AX
  006b:3028  LES BX,[BP + 0x4]
  006b:302b  MOV AX,word ptr ES:[BX + 0x10]
  006b:302f  OR AX,word ptr ES:[BX + 0xe]
  006b:3033  JNZ 0x006b:3038
  006b:3035  JMP 0x006b:3075
  006b:3038  LES BX,[BP + 0x4]
  006b:303b  LES BX,ES:[BX + 0xe]
  006b:303f  PUSH ES
  006b:3040  PUSH BX
  006b:3041  CALLF 0x01fa:0090
  006b:3046  MOV word ptr [BP + -0xa],AX
  006b:3049  MOV AX,0x0
  006b:304c  MOV DX,AX
  006b:304e  LES BX,[BP + 0x4]
  006b:3051  MOV word ptr ES:[BX + 0xe],AX
  006b:3055  MOV word ptr ES:[BX + 0x10],DX
  006b:3059  LES BX,[BP + 0x4]
  006b:305c  MOV word ptr ES:[BX + 0x12],0x0
  006b:3062  CMP word ptr [BP + -0xa],0xffff
  006b:3067  JLE 0x006b:306c
  006b:3069  JMP 0x006b:3075
  006b:306c  MOV AX,0xfeca
  006b:306f  MOV SP,BP
  006b:3071  POP BP
  006b:3072  RET 0x8
  006b:3075  LES BX,[BP + 0x4]
  006b:3078  LEA AX,[BX + 0xe]
  006b:307b  PUSH ES
  006b:307c  PUSH AX
  006b:307d  MOV AX,word ptr [BP + -0xc]
  006b:3080  MOV DX,0x0
  006b:3083  PUSH DX
  006b:3084  PUSH AX
  006b:3085  MOV AX,0x0
  006b:3088  PUSH AX
  006b:3089  CALLF 0x01fa:0087
  006b:308e  CMP AX,0xffff
  006b:3092  JLE 0x006b:3097
  006b:3094  JMP 0x006b:30a0
  006b:3097  MOV AX,0xfeee
  006b:309a  MOV SP,BP
  006b:309c  POP BP
  006b:309d  RET 0x8
  006b:30a0  MOV AX,word ptr [BP + -0xc]
  006b:30a3  LES BX,[BP + 0x4]
  006b:30a6  MOV word ptr ES:[BX + 0x12],AX
  006b:30aa  LES BX,[BP + -0x4]
  006b:30ad  PUSH ES
  006b:30ae  LES SI,[BP + -0x4]
  006b:30b1  MOV SI,word ptr ES:[SI + 0x6]
  006b:30b5  POP ES
  006b:30b6  LEA SI,[BX + SI + 0x8]
  006b:30b9  PUSH ES
  006b:30ba  LES BX,[BP + 0x4]
  006b:30bd  LES DI,ES:[BX + 0xe]
  006b:30c1  MOV CX,word ptr [BP + -0xc]
  006b:30c4  PUSH DS
  006b:30c5  MOV DS,word ptr [BP + -0x10]
  006b:30c8  CLD
  006b:30c9  MOVSB.REP ES:DI,SI
  006b:30cb  POP DS
  006b:30cc  POP CX
  006b:30cd  MOV AX,0x2
  006b:30d0  MOV SP,BP
  006b:30d2  POP BP
  006b:30d3  RET 0x8

DEPLOT_16_JAN_84_30d6:
  006b:30d6  PUSH DS
  006b:30d7  MOV DS,word ptr CS:[0x0]
  006b:30dc  PUSH BP
  006b:30dd  MOV BP,SP
  006b:30df  SUB SP,0x44
  006b:30e3  LES BX,[BP + 0x8]
  006b:30e6  PUSH ES
  006b:30e7  PUSH BX
  006b:30e8  LEA AX,[BP + -0x43]
  006b:30eb  PUSH SS
  006b:30ec  PUSH AX
  006b:30ed  CALL 0x006b:0002
  006b:30f0  MOV word ptr [BP + -0x2],AX
  006b:30f3  CMP AX,0xffff
  006b:30f7  JLE 0x006b:30fc
  006b:30f9  JMP 0x006b:3106
  006b:30fc  MOV AX,word ptr [BP + -0x2]
  006b:30ff  MOV SP,BP
  006b:3101  POP BP
  006b:3102  POP DS
  006b:3103  RETF 0x4
  006b:3106  LES BX,[BP + 0x8]
  006b:3109  PUSH ES
  006b:310a  PUSH BX
  006b:310b  CALLF 0x004b:0a1c
  006b:3110  MOV AH,0x0
  006b:3112  SHL AX,0x1
  006b:3114  MOV BX,AX
  006b:3116  JMP word ptr CS:[BX + 0x31b9]
  006b:311b  MOV word ptr [BP + -0x2],0xfef9
  006b:3120  JMP 0x006b:31cd
  006b:3123  MOV word ptr [BP + -0x2],0xfef9
  006b:3128  JMP 0x006b:31cd
  006b:312b  MOV word ptr [BP + -0x2],0xfef9
  006b:3130  JMP 0x006b:31cd
  006b:3133  MOV word ptr [BP + -0x2],0xfef9
  006b:3138  JMP 0x006b:31cd
  006b:313b  LES BX,[BP + 0x8]
  006b:313e  PUSH ES
  006b:313f  PUSH BX
  006b:3140  LEA AX,[BP + -0x43]
  006b:3143  PUSH SS
  006b:3144  PUSH AX
  006b:3145  CALL 0x006b:2fac
  006b:3148  MOV word ptr [BP + -0x2],AX
  006b:314b  JMP 0x006b:31cd
  006b:314e  MOV word ptr [BP + -0x2],0xfeba
  006b:3153  JMP 0x006b:31cd
  006b:3156  LES BX,[BP + 0x8]
  006b:3159  PUSH ES
  006b:315a  PUSH BX
  006b:315b  LEA AX,[BP + -0x43]
  006b:315e  PUSH SS
  006b:315f  PUSH AX
  006b:3160  CALL 0x006b:28e5
  006b:3163  MOV word ptr [BP + -0x2],AX
  006b:3166  CMP word ptr [BP + -0x2],0x2
  006b:316b  JGE 0x006b:3170
  006b:316d  JMP 0x006b:3184
  006b:3170  LES BX,[BP + 0x8]
  006b:3173  PUSH ES
  006b:3174  PUSH BX
  006b:3175  LEA AX,[BP + -0x43]
  006b:3178  PUSH SS
  006b:3179  PUSH AX
  006b:317a  CALL 0x006b:238c
  006b:317d  MOV SP,BP
  006b:317f  POP BP
  006b:3180  POP DS
  006b:3181  RETF 0x4
  006b:3184  JMP 0x006b:31cd
  006b:3187  LES BX,[BP + 0x8]
  006b:318a  PUSH ES
  006b:318b  PUSH BX
  006b:318c  LEA AX,[BP + -0x43]
  006b:318f  PUSH SS
  006b:3190  PUSH AX
  006b:3191  CALL 0x006b:238c
  006b:3194  MOV SP,BP
  006b:3196  POP BP
  006b:3197  POP DS
  006b:3198  RETF 0x4
  006b:319e  MOV word ptr [BP + -0x2],0xfef9
  006b:31a3  JMP 0x006b:31cd
  006b:31a6  LES BX,[BP + 0x8]
  006b:31a9  PUSH ES
  006b:31aa  PUSH BX
  006b:31ab  LEA AX,[BP + -0x43]
  006b:31ae  PUSH SS
  006b:31af  PUSH AX
  006b:31b0  CALL 0x006b:2e61
  006b:31b3  MOV word ptr [BP + -0x2],AX
  006b:31b6  JMP 0x006b:31cd
  006b:31cd  CMP word ptr [BP + -0x2],0xffff
  006b:31d2  MOV AL,0xff
  006b:31d4  JLE 0x006b:31d7
  006b:31d6  INC AX
  006b:31d7  CMP word ptr [BP + -0x2],0xfda3
  006b:31dc  MOV CL,0xff
  006b:31de  JNZ 0x006b:31e1
  006b:31e0  INC CX
  006b:31e1  AND AL,CL
  006b:31e3  RCR AL,0x1
  006b:31e5  JC 0x006b:31ea
  006b:31e7  JMP 0x006b:31f7
  006b:31ea  LES BX,[BP + 0x8]
  006b:31ed  PUSH ES
  006b:31ee  PUSH BX
  006b:31ef  PUSH word ptr [BP + -0x2]
  006b:31f2  CALLF 0x0182:0002
  006b:31f7  JMP 0x006b:3106
