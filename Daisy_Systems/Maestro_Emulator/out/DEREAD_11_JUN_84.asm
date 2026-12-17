
FUN_007b_0002:
  007b:0002  PUSH BP
  007b:0003  MOV BP,SP
  007b:0005  PUSH CX
  007b:0006  LES BX,[BP + 0x4]
  007b:0009  CMP word ptr ES:[BX + 0xa],0x0
  007b:000e  JNZ 0x007b:0017
  007b:0010  CMP word ptr ES:[BX + 0xc],0x0
  007b:0015  JZ 0x007b:0024
  007b:0017  LES BX,[BP + 0x8]
  007b:001a  PUSH ES
  007b:001b  PUSH BX
  007b:001c  MOV AL,0x0
  007b:001e  PUSH AX
  007b:001f  CALLF 0x006d:043f
  007b:0024  LES BX,[BP + 0x4]
  007b:0027  LES AX,ES:[BX]
  007b:002a  MOV DI,ES
  007b:002c  OR DI,AX
  007b:002e  JZ 0x007b:003a
  007b:0030  PUSH ES
  007b:0031  PUSH AX
  007b:0032  CALLF 0x01fa:0090
  007b:0037  MOV word ptr [BP + -0x2],AX
  007b:003a  MOV AX,0x0
  007b:003d  MOV DX,AX
  007b:003f  LES BX,[BP + 0x4]
  007b:0042  MOV word ptr ES:[BX],AX
  007b:0045  MOV word ptr ES:[BX + 0x2],DX
  007b:0049  MOV word ptr ES:[BX + 0x4],0x0
  007b:004f  MOV SP,BP
  007b:0051  POP BP
  007b:0052  RET 0x8

FUN_007b_0055:
  007b:0055  PUSH BP
  007b:0056  MOV BP,SP
  007b:0058  SUB SP,0x20
  007b:005b  LES BX,[BP + 0xc]
  007b:005e  LES AX,ES:[BX + 0x1a]
  007b:0062  MOV word ptr [BP + -0x6],AX
  007b:0065  MOV word ptr [BP + -0x4],ES
  007b:0068  LES BX,[BP + 0x8]
  007b:006b  LES AX,ES:[BX + 0x1a]
  007b:006f  MOV word ptr [BP + -0xa],AX
  007b:0072  MOV word ptr [BP + -0x8],ES
  007b:0075  LES BX,[BP + 0x8]
  007b:0078  LES AX,ES:[BX + 0x74]
  007b:007c  MOV word ptr [BP + -0xe],AX
  007b:007f  MOV word ptr [BP + -0xc],ES
  007b:0082  LES BX,[BP + -0xa]
  007b:0085  LEA AX,[BX + 0xf]
  007b:0088  PUSH ES
  007b:0089  PUSH AX
  007b:008a  LES BX,[BP + -0xa]
  007b:008d  PUSH word ptr ES:[BX + 0x11]
  007b:0091  CALLF 0x01e2:0002
  007b:0096  MOV word ptr [BP + -0x12],BX
  007b:0099  MOV word ptr [BP + -0x10],ES
  007b:009c  LES SI,[BP + 0x4]
  007b:009f  MOV AX,word ptr ES:[SI]
  007b:00a2  MOV CX,0x1a
  007b:00a5  MUL CX
  007b:00a7  LES BX,[BP + -0xe]
  007b:00aa  MOV SI,AX
  007b:00ac  MOV CX,word ptr ES:[BX + SI]
  007b:00af  MOV word ptr [BP + -0x2],CX
  007b:00b2  XCHG AX,CX
  007b:00b3  MOV CX,0x8
  007b:00b6  MUL CX
  007b:00b8  MOV CX,word ptr ES:[BX + SI + 0x2]
  007b:00bc  MOV DX,0x0
  007b:00bf  MOV DI,AX
  007b:00c1  LES BX,[BP + -0x12]
  007b:00c4  ADD CX,word ptr ES:[BX + DI + 0x2]
  007b:00c8  ADC DX,word ptr ES:[BX + DI + 0x4]
  007b:00cc  LES BX,[BP + -0xa]
  007b:00cf  MOV word ptr ES:[BX + 0x8],CX
  007b:00d3  MOV word ptr ES:[BX + 0xa],DX
  007b:00d7  LES BX,[BP + -0xe]
  007b:00da  MOV AX,word ptr ES:[BX + SI + 0x18]
  007b:00de  MOV word ptr [BP + -0x18],AX
  007b:00e1  MOV CX,0x0
  007b:00e4  MOV DX,CX
  007b:00e6  MOV word ptr [BP + -0x16],CX
  007b:00e9  MOV word ptr [BP + -0x14],DX
  007b:00ec  LEA CX,[BP + -0x16]
  007b:00ef  PUSH SS
  007b:00f0  PUSH CX
  007b:00f1  MOV DX,0x0
  007b:00f4  PUSH DX
  007b:00f5  PUSH AX
  007b:00f6  MOV AX,0x0
  007b:00f9  PUSH AX
  007b:00fa  CALLF 0x01fa:0087
  007b:00ff  MOV word ptr [BP + -0x20],AX
  007b:0102  CMP AX,-0x1
  007b:0105  JG 0x007b:010d
  007b:0107  MOV AX,0xfe87
  007b:010a  JMP 0x007b:01b5
  007b:010d  MOV AL,0x0
  007b:010f  LES DI,[BP + -0x16]
  007b:0112  MOV CX,word ptr [BP + -0x18]
  007b:0115  CLD
  007b:0116  STOSB.REP ES:DI
  007b:0118  LES BX,[BP + -0x6]
  007b:011b  LES BX,ES:[BX]
  007b:011e  PUSH ES
  007b:011f  PUSH BX
  007b:0120  LES BX,[BP + -0xa]
  007b:0123  PUSH word ptr ES:[BX + 0x6]
  007b:0127  PUSH word ptr ES:[BX + 0x4]
  007b:012b  LEA AX,[BX + 0x8]
  007b:012e  PUSH ES
  007b:012f  PUSH AX
  007b:0130  LES BX,[BP + -0x16]
  007b:0133  PUSH ES
  007b:0134  PUSH BX
  007b:0135  LEA AX,[BP + -0x18]
  007b:0138  PUSH SS
  007b:0139  PUSH AX
  007b:013a  LES BX,[BP + -0xa]
  007b:013d  LEA AX,[BX + 0xe]
  007b:0140  PUSH ES
  007b:0141  PUSH AX
  007b:0142  CALLF 0x01f3:003f
  007b:0147  MOV word ptr [BP + -0x20],AX
  007b:014a  CMP AX,-0x1
  007b:014d  JG 0x007b:0156
  007b:014f  MOV word ptr [BP + -0x20],0xfee6
  007b:0154  JMP 0x007b:018c
  007b:0156  LES BX,[BP + 0xc]
  007b:0159  PUSH ES
  007b:015a  PUSH BX
  007b:015b  LES BX,[BP + 0x4]
  007b:015e  MOV AX,word ptr ES:[BX]
  007b:0161  MOV CX,0x1a
  007b:0164  MUL CX
  007b:0166  MOV SI,AX
  007b:0168  LES BX,[BP + -0xe]
  007b:016b  LEA DX,[BX + SI + 0x5]
  007b:016e  PUSH ES
  007b:016f  PUSH DX
  007b:0170  LES BX,[BP + -0xe]
  007b:0173  PUSH word ptr ES:[BX + SI + 0x4]
  007b:0177  LES BX,[BP + 0x4]
  007b:017a  PUSH ES
  007b:017b  PUSH BX
  007b:017c  PUSH word ptr [BP + -0x18]
  007b:017f  LEA AX,[BP + -0x1c]
  007b:0182  PUSH SS
  007b:0183  PUSH AX
  007b:0184  CALLF 0x0015:021c
  007b:0189  MOV word ptr [BP + -0x20],AX
  007b:018c  CMP word ptr [BP + -0x20],-0x1
  007b:0190  JLE 0x007b:01a5
  007b:0192  LES SI,[BP + -0x16]
  007b:0195  PUSH ES
  007b:0196  LES DI,[BP + -0x1c]
  007b:0199  MOV CX,word ptr [BP + -0x18]
  007b:019c  PUSH DS
  007b:019d  MOV DS,word ptr [BP + -0x22]
  007b:01a0  CLD
  007b:01a1  MOVSB.REP ES:DI,SI
  007b:01a3  POP DS
  007b:01a4  POP CX
  007b:01a5  LES BX,[BP + -0x16]
  007b:01a8  PUSH ES
  007b:01a9  PUSH BX
  007b:01aa  CALLF 0x01fa:0090
  007b:01af  MOV word ptr [BP + -0x1e],AX
  007b:01b2  MOV AX,word ptr [BP + -0x20]
  007b:01b5  MOV SP,BP
  007b:01b7  POP BP
  007b:01b8  RET 0xc

FUN_007b_01bb:
  007b:01bb  PUSH BP
  007b:01bc  MOV BP,SP
  007b:01be  SUB SP,0x28
  007b:01c1  LES BX,[BP + 0x8]
  007b:01c4  LES AX,ES:[BX + 0x2]
  007b:01c8  MOV word ptr [BP + -0x8],AX
  007b:01cb  MOV word ptr [BP + -0x6],ES
  007b:01ce  LES BX,[BP + 0x4]
  007b:01d1  LES AX,ES:[BX + 0x12]
  007b:01d5  MOV word ptr [BP + -0x4],AX
  007b:01d8  MOV word ptr [BP + -0x2],ES
  007b:01db  LES BX,[BP + 0x8]
  007b:01de  LES AX,ES:[BX + 0x74]
  007b:01e2  MOV word ptr [BP + -0x18],AX
  007b:01e5  MOV word ptr [BP + -0x16],ES
  007b:01e8  LES BX,[BP + -0x4]
  007b:01eb  LES AX,ES:[BX + 0x74]
  007b:01ef  MOV word ptr [BP + -0x1c],AX
  007b:01f2  MOV word ptr [BP + -0x1a],ES
  007b:01f5  LES BX,[BP + 0x4]
  007b:01f8  MOV word ptr ES:[BX + 0x4],0x0
  007b:01fe  MOV AX,0x0
  007b:0201  MOV DX,AX
  007b:0203  PUSH DX
  007b:0204  PUSH AX
  007b:0205  LEA AX,[BP + -0xe]
  007b:0208  PUSH SS
  007b:0209  PUSH AX
  007b:020a  LES BX,[BP + -0x4]
  007b:020d  PUSH ES
  007b:020e  PUSH BX
  007b:020f  MOV AL,0xff
  007b:0211  PUSH AX
  007b:0212  CALLF 0x0136:0002
  007b:0217  MOV word ptr [BP + -0xc],BX
  007b:021a  MOV word ptr [BP + -0xa],ES
  007b:021d  LES AX,[BP + -0xc]
  007b:0220  MOV DI,ES
  007b:0222  OR DI,AX
  007b:0224  JNZ 0x007b:0229
  007b:0226  JMP 0x007b:036b
  007b:0229  LES BX,[BP + 0x4]
  007b:022c  INC word ptr ES:[BX + 0x4]
  007b:0230  LES BX,[BP + -0xc]
  007b:0233  MOV AL,byte ptr ES:[BX + 0x5]
  007b:0237  CMP AL,0x2
  007b:0239  JZ 0x007b:023f
  007b:023b  CMP AL,0x5
  007b:023d  JNZ 0x007b:027d
  007b:023f  MOV word ptr [BP + -0x22],0x0
  007b:0244  LES BX,[BP + -0xc]
  007b:0247  PUSH ES
  007b:0248  PUSH BX
  007b:0249  MOV AX,0x0
  007b:024c  MOV DX,AX
  007b:024e  PUSH DX
  007b:024f  PUSH AX
  007b:0250  MOV AL,0x1
  007b:0252  PUSH AX
  007b:0253  MOV AL,0xff
  007b:0255  PUSH AX
  007b:0256  CALLF 0x0130:0002
  007b:025b  MOV word ptr [BP + -0x12],BX
  007b:025e  MOV word ptr [BP + -0x10],ES
  007b:0261  MOV AX,ES
  007b:0263  OR AX,BX
  007b:0265  JNZ 0x007b:0280
  007b:0267  LES BX,[BP + -0xc]
  007b:026a  MOV byte ptr ES:[BX + 0x5],0x0
  007b:026f  LES BX,[BP + 0x8]
  007b:0272  PUSH ES
  007b:0273  PUSH BX
  007b:0274  MOV AX,0xfe9c
  007b:0277  PUSH AX
  007b:0278  CALLF 0x0182:0002
  007b:027d  JMP 0x007b:0363
  007b:0280  LES BX,[BP + -0x4]
  007b:0283  PUSH ES
  007b:0284  PUSH BX
  007b:0285  LES BX,[BP + -0x12]
  007b:0288  PUSH word ptr ES:[BX + 0xe]
  007b:028c  LEA AX,[BP + -0x22]
  007b:028f  PUSH SS
  007b:0290  PUSH AX
  007b:0291  LEA AX,[BP + -0x24]
  007b:0294  PUSH SS
  007b:0295  PUSH AX
  007b:0296  CALLF 0x0122:0002
  007b:029b  MOV word ptr [BP + -0x20],BX
  007b:029e  MOV word ptr [BP + -0x1e],ES
  007b:02a1  LES SI,[BP + -0x12]
  007b:02a4  MOV AX,word ptr ES:[SI + 0xe]
  007b:02a8  MOV CX,0x1a
  007b:02ab  MUL CX
  007b:02ad  LES BX,[BP + -0x1c]
  007b:02b0  MOV SI,AX
  007b:02b2  MOV AL,byte ptr ES:[BX + SI + 0x14]
  007b:02b6  MOV byte ptr [BP + -0x27],AL
  007b:02b9  LES BX,[BP + 0x8]
  007b:02bc  PUSH ES
  007b:02bd  PUSH BX
  007b:02be  LES BX,[BP + -0x20]
  007b:02c1  PUSH ES
  007b:02c2  PUSH BX
  007b:02c3  PUSH word ptr [BP + -0x22]
  007b:02c6  LEA CX,[BP + -0x14]
  007b:02c9  PUSH SS
  007b:02ca  PUSH CX
  007b:02cb  PUSH AX
  007b:02cc  CALLF 0x01a2:105a
  007b:02d1  MOV word ptr [BP + -0x26],AX
  007b:02d4  CMP AX,0x2
  007b:02d7  JGE 0x007b:032f
  007b:02d9  LES BX,[BP + 0x8]
  007b:02dc  PUSH ES
  007b:02dd  PUSH BX
  007b:02de  LES BX,[BP + -0x20]
  007b:02e1  PUSH ES
  007b:02e2  PUSH BX
  007b:02e3  PUSH word ptr [BP + -0x22]
  007b:02e6  LEA AX,[BP + -0x14]
  007b:02e9  PUSH SS
  007b:02ea  PUSH AX
  007b:02eb  CALLF 0x0015:083e
  007b:02f0  MOV word ptr [BP + -0x26],AX
  007b:02f3  CMP AX,0x2
  007b:02f6  JL 0x007b:0310
  007b:02f8  LES BX,[BP + 0x8]
  007b:02fb  PUSH ES
  007b:02fc  PUSH BX
  007b:02fd  PUSH word ptr [BP + -0x14]
  007b:0300  MOV AL,0xff
  007b:0302  PUSH AX
  007b:0303  MOV AL,0x0
  007b:0305  PUSH AX
  007b:0306  PUSH word ptr [BP + -0x27]
  007b:0309  CALLF 0x01a2:1111
  007b:030e  JMP 0x007b:032c
  007b:0310  LES BX,[BP + -0x12]
  007b:0313  MOV AX,word ptr ES:[BX + 0xe]
  007b:0317  MOV word ptr [BP + -0x14],AX
  007b:031a  LES BX,[BP + 0x8]
  007b:031d  PUSH ES
  007b:031e  PUSH BX
  007b:031f  LES BX,[BP + -0x4]
  007b:0322  PUSH ES
  007b:0323  PUSH BX
  007b:0324  LEA AX,[BP + -0x14]
  007b:0327  PUSH SS
  007b:0328  PUSH AX
  007b:0329  CALL 0x007b:0055
  007b:032c  MOV word ptr [BP + -0x26],AX
  007b:032f  MOV AX,word ptr [BP + -0x26]
  007b:0332  CMP AX,-0x1
  007b:0335  JG 0x007b:0359
  007b:0337  LES BX,[BP + 0x8]
  007b:033a  PUSH ES
  007b:033b  PUSH BX
  007b:033c  PUSH AX
  007b:033d  CALLF 0x0182:0002
  007b:0342  LES BX,[BP + -0x8]
  007b:0345  LES BX,ES:[BX + 0x82]
  007b:034a  PUSH ES
  007b:034b  PUSH BX
  007b:034c  LES BX,[BP + -0x20]
  007b:034f  PUSH ES
  007b:0350  PUSH BX
  007b:0351  PUSH word ptr [BP + -0x22]
  007b:0354  CALLF 0x01e4:0002
  007b:0359  MOV AX,word ptr [BP + -0x14]
  007b:035c  LES BX,[BP + -0x12]
  007b:035f  MOV word ptr ES:[BX + 0xe],AX
  007b:0363  LES BX,[BP + -0xc]
  007b:0366  PUSH ES
  007b:0367  PUSH BX
  007b:0368  JMP 0x007b:0205
  007b:036b  MOV SP,BP
  007b:036d  POP BP
  007b:036e  RET 0x8

FUN_007b_0371:
  007b:0371  PUSH BP
  007b:0372  MOV BP,SP
  007b:0374  SUB SP,0x1a
  007b:0377  LES BX,[BP + 0x8]
  007b:037a  LES AX,ES:[BX + 0x2]
  007b:037e  MOV word ptr [BP + -0x8],AX
  007b:0381  MOV word ptr [BP + -0x6],ES
  007b:0384  LES BX,[BP + 0x8]
  007b:0387  LES AX,ES:[BX + 0x1a]
  007b:038b  MOV word ptr [BP + -0xc],AX
  007b:038e  MOV word ptr [BP + -0xa],ES
  007b:0391  LES BX,[BP + 0x8]
  007b:0394  PUSH ES
  007b:0395  PUSH BX
  007b:0396  MOV AX,0x0
  007b:0399  PUSH DS
  007b:039a  PUSH AX
  007b:039b  MOV AL,0x42
  007b:039d  PUSH AX
  007b:039e  LEA AX,[BP + -0x19]
  007b:03a1  PUSH SS
  007b:03a2  PUSH AX
  007b:03a3  CALLF 0x0019:0239
  007b:03a8  MOV word ptr [BP + -0x18],AX
  007b:03ab  CMP AX,-0x1
  007b:03ae  JLE 0x007b:03d8
  007b:03b0  LES BX,[BP + -0x8]
  007b:03b3  LES BX,ES:[BX + 0x6e]
  007b:03b7  PUSH ES
  007b:03b8  PUSH BX
  007b:03b9  LES BX,[BP + 0x4]
  007b:03bc  LEA AX,[BX + 0x16]
  007b:03bf  PUSH ES
  007b:03c0  PUSH AX
  007b:03c1  LES BX,[BP + 0x4]
  007b:03c4  PUSH word ptr ES:[BX + 0x66]
  007b:03c8  CALLF 0x01f1:0075
  007b:03cd  MOV word ptr [BP + -0x18],AX
  007b:03d0  CMP AX,-0x1
  007b:03d3  JG 0x007b:03db
  007b:03d5  MOV AX,0xfdeb
  007b:03d8  JMP 0x007b:0500
  007b:03db  LES BX,[BP + -0x8]
  007b:03de  LES BX,ES:[BX + 0x6e]
  007b:03e2  PUSH ES
  007b:03e3  PUSH BX
  007b:03e4  MOV AL,0x0
  007b:03e6  PUSH AX
  007b:03e7  MOV BL,0x1
  007b:03e9  PUSH BX
  007b:03ea  PUSH AX
  007b:03eb  MOV AX,0xffff
  007b:03ee  PUSH AX
  007b:03ef  PUSH word ptr [BP + -0x19]
  007b:03f2  MOV AX,0xeee
  007b:03f5  PUSH AX
  007b:03f6  MOV AL,0xff
  007b:03f8  PUSH AX
  007b:03f9  LEA AX,[BP + -0x14]
  007b:03fc  PUSH SS
  007b:03fd  PUSH AX
  007b:03fe  CALLF 0x01f1:003f
  007b:0403  MOV word ptr [BP + -0x18],AX
  007b:0406  CMP AX,-0x1
  007b:0409  JG 0x007b:0410
  007b:040b  MOV word ptr [BP + -0x18],0xfee0
  007b:0410  MOV AX,0x0
  007b:0413  MOV DX,AX
  007b:0415  LES BX,[BP + 0x4]
  007b:0418  MOV word ptr ES:[BX + 0x12],AX
  007b:041c  MOV word ptr ES:[BX + 0x14],DX
  007b:0420  CMP word ptr [BP + -0x18],-0x1
  007b:0424  JLE 0x007b:0451
  007b:0426  LES SI,[BP + -0xc]
  007b:0429  LES BX,ES:[SI]
  007b:042c  PUSH ES
  007b:042d  PUSH BX
  007b:042e  PUSH word ptr [BP + -0x12]
  007b:0431  PUSH word ptr [BP + -0x14]
  007b:0434  LES BX,[BP + 0x4]
  007b:0437  LEA AX,[BX + 0x12]
  007b:043a  PUSH ES
  007b:043b  PUSH AX
  007b:043c  CALLF 0x017a:07ff
  007b:0441  MOV word ptr [BP + -0x18],AX
  007b:0444  LES BX,[BP + 0x8]
  007b:0447  LES AX,ES:[BX + 0x1a]
  007b:044b  MOV word ptr [BP + -0xc],AX
  007b:044e  MOV word ptr [BP + -0xa],ES
  007b:0451  LES BX,[BP + -0x8]
  007b:0454  LES BX,ES:[BX + 0x6e]
  007b:0458  PUSH ES
  007b:0459  PUSH BX
  007b:045a  MOV AX,0x1
  007b:045d  PUSH AX
  007b:045e  CALLF 0x01f1:007e
  007b:0463  MOV CX,0xffff
  007b:0466  CMP AX,CX
  007b:0468  JG 0x007b:0474
  007b:046a  CMP word ptr [BP + -0x18],CX
  007b:046d  JLE 0x007b:0474
  007b:046f  MOV word ptr [BP + -0x18],0xfdeb
  007b:0474  LES BX,[BP + -0x8]
  007b:0477  LES BX,ES:[BX + 0x6e]
  007b:047b  PUSH ES
  007b:047c  PUSH BX
  007b:047d  CALLF 0x00fe:00ed
  007b:0482  CMP word ptr [BP + -0x18],-0x1
  007b:0486  JLE 0x007b:0495
  007b:0488  LES BX,[BP + 0x8]
  007b:048b  PUSH ES
  007b:048c  PUSH BX
  007b:048d  LES BX,[BP + 0x4]
  007b:0490  PUSH ES
  007b:0491  PUSH BX
  007b:0492  CALL 0x007b:01bb
  007b:0495  LES BX,[BP + 0x4]
  007b:0498  LES AX,ES:[BX + 0x12]
  007b:049c  MOV word ptr [BP + -0x4],AX
  007b:049f  MOV word ptr [BP + -0x2],ES
  007b:04a2  MOV DI,ES
  007b:04a4  OR DI,AX
  007b:04a6  JZ 0x007b:04fd
  007b:04a8  MOV BX,AX
  007b:04aa  LES BX,ES:[BX + 0x1a]
  007b:04ae  MOV word ptr [BP + -0x10],BX
  007b:04b1  MOV word ptr [BP + -0xe],ES
  007b:04b4  MOV AX,word ptr [BP + -0x12]
  007b:04b7  OR AX,word ptr [BP + -0x14]
  007b:04ba  JZ 0x007b:04e5
  007b:04bc  LES SI,[BP + -0xc]
  007b:04bf  LES BX,ES:[SI]
  007b:04c2  PUSH ES
  007b:04c3  PUSH BX
  007b:04c4  LES BX,[BP + -0x10]
  007b:04c7  PUSH word ptr ES:[BX + 0x6]
  007b:04cb  PUSH word ptr ES:[BX + 0x4]
  007b:04cf  CALLF 0x01f3:002d
  007b:04d4  MOV CX,0xffff
  007b:04d7  CMP AX,CX
  007b:04d9  JG 0x007b:04e5
  007b:04db  CMP word ptr [BP + -0x18],CX
  007b:04de  JLE 0x007b:04e5
  007b:04e0  MOV word ptr [BP + -0x18],0xfee3
  007b:04e5  LES BX,[BP + -0x10]
  007b:04e8  MOV AX,word ptr ES:[BX + 0x6]
  007b:04ec  OR AX,word ptr ES:[BX + 0x4]
  007b:04f0  JZ 0x007b:04fd
  007b:04f2  MOV AX,0x0
  007b:04f5  MOV word ptr ES:[BX + 0x4],AX
  007b:04f9  MOV word ptr ES:[BX + 0x6],AX
  007b:04fd  MOV AX,word ptr [BP + -0x18]
  007b:0500  MOV SP,BP
  007b:0502  POP BP
  007b:0503  RET 0x8

FUN_007b_0506:
  007b:0506  PUSH BP
  007b:0507  MOV BP,SP
  007b:0509  SUB SP,0xa
  007b:050c  MOV AX,0x0
  007b:050f  MOV DX,AX
  007b:0511  PUSH DX
  007b:0512  PUSH AX
  007b:0513  LEA AX,[BP + -0x8]
  007b:0516  PUSH SS
  007b:0517  PUSH AX
  007b:0518  LES BX,[BP + 0xa]
  007b:051b  PUSH ES
  007b:051c  PUSH BX
  007b:051d  MOV AL,0xff
  007b:051f  PUSH AX
  007b:0520  CALLF 0x0136:0002
  007b:0525  MOV word ptr [BP + -0x4],BX
  007b:0528  MOV word ptr [BP + -0x2],ES
  007b:052b  CMP word ptr [BP + 0x8],0x0
  007b:052f  JZ 0x007b:0574
  007b:0531  MOV word ptr [BP + -0x6],0x0
  007b:0536  MOV AX,word ptr [BP + 0x8]
  007b:0539  DEC AX
  007b:053a  MOV CX,word ptr [BP + -0x6]
  007b:053d  CMP AX,CX
  007b:053f  JC 0x007b:0574
  007b:0541  SHL CX,0x1
  007b:0543  LES BX,[BP + -0x4]
  007b:0546  MOV AX,word ptr ES:[BX + 0x3]
  007b:054a  MOV SI,CX
  007b:054c  LES BX,[BP + 0x4]
  007b:054f  MOV word ptr ES:[BX + SI],AX
  007b:0552  LES BX,[BP + -0x4]
  007b:0555  PUSH ES
  007b:0556  PUSH BX
  007b:0557  LEA AX,[BP + -0x8]
  007b:055a  PUSH SS
  007b:055b  PUSH AX
  007b:055c  LES BX,[BP + 0xa]
  007b:055f  PUSH ES
  007b:0560  PUSH BX
  007b:0561  MOV AL,0xff
  007b:0563  PUSH AX
  007b:0564  CALLF 0x0136:0002
  007b:0569  MOV word ptr [BP + -0x4],BX
  007b:056c  MOV word ptr [BP + -0x2],ES
  007b:056f  INC word ptr [BP + -0x6]
  007b:0572  JNZ 0x007b:0536
  007b:0574  MOV SP,BP
  007b:0576  POP BP
  007b:0577  RET 0xa

FUN_007b_057a:
  007b:057a  PUSH BP
  007b:057b  MOV BP,SP
  007b:057d  SUB SP,0x14
  007b:0580  LES BX,[BP + 0x12]
  007b:0583  PUSH ES
  007b:0584  PUSH BX
  007b:0585  MOV AX,0xf
  007b:0588  PUSH DS
  007b:0589  PUSH AX
  007b:058a  MOV AL,0x42
  007b:058c  PUSH AX
  007b:058d  LEA AX,[BP + -0x13]
  007b:0590  PUSH SS
  007b:0591  PUSH AX
  007b:0592  CALLF 0x0019:0239
  007b:0597  MOV word ptr [BP + -0x12],AX
  007b:059a  CMP AX,-0x1
  007b:059d  JG 0x007b:05ad
  007b:059f  LES BX,[BP + 0x12]
  007b:05a2  PUSH ES
  007b:05a3  PUSH BX
  007b:05a4  MOV AX,0xfe77
  007b:05a7  PUSH AX
  007b:05a8  CALLF 0x0182:0002
  007b:05ad  MOV AL,0x1
  007b:05af  SHL AL,0x1
  007b:05b1  MOV AH,0x0
  007b:05b3  OR AX,0x8001
  007b:05b6  MOV DL,0x1
  007b:05b8  MOV CL,0x3
  007b:05ba  SHL DL,CL
  007b:05bc  MOV DH,0x0
  007b:05be  OR AX,DX
  007b:05c0  MOV DL,0x1
  007b:05c2  MOV CL,0x4
  007b:05c4  SHL DL,CL
  007b:05c6  MOV DH,0x0
  007b:05c8  OR AX,DX
  007b:05ca  MOV DL,0x1
  007b:05cc  MOV CL,0x5
  007b:05ce  SHL DL,CL
  007b:05d0  MOV DH,0x0
  007b:05d2  OR AX,DX
  007b:05d4  MOV DL,0x1
  007b:05d6  MOV CL,0x6
  007b:05d8  SHL DL,CL
  007b:05da  MOV DH,0x0
  007b:05dc  OR AX,DX
  007b:05de  MOV DL,0x1
  007b:05e0  MOV CL,0x7
  007b:05e2  SHL DL,CL
  007b:05e4  MOV DH,0x0
  007b:05e6  OR AX,DX
  007b:05e8  MOV word ptr [BP + -0xe],AX
  007b:05eb  CMP byte ptr [BP + -0x13],0xff
  007b:05ef  JNZ 0x007b:05f6
  007b:05f1  OR word ptr [BP + -0xe],0x4000
  007b:05f6  MOV AX,0x0
  007b:05f9  MOV DX,AX
  007b:05fb  PUSH DX
  007b:05fc  PUSH AX
  007b:05fd  LEA AX,[BP + -0xc]
  007b:0600  PUSH SS
  007b:0601  PUSH AX
  007b:0602  LES BX,[BP + 0xe]
  007b:0605  PUSH ES
  007b:0606  PUSH BX
  007b:0607  MOV AL,0xff
  007b:0609  PUSH AX
  007b:060a  CALLF 0x0136:0002
  007b:060f  MOV word ptr [BP + -0x6],BX
  007b:0612  MOV word ptr [BP + -0x4],ES
  007b:0615  MOV word ptr [BP + -0x2],0x0
  007b:061a  MOV word ptr [BP + -0x12],0x2
  007b:061f  MOV AX,word ptr [BP + 0xc]
  007b:0622  CMP AX,word ptr [BP + -0x2]
  007b:0625  JBE 0x007b:0696
  007b:0627  CMP word ptr [BP + -0x12],-0x1
  007b:062b  JLE 0x007b:0696
  007b:062d  LES BX,[BP + 0x12]
  007b:0630  PUSH ES
  007b:0631  PUSH BX
  007b:0632  LES BX,[BP + -0x6]
  007b:0635  PUSH ES
  007b:0636  PUSH BX
  007b:0637  LEA AX,[BP + -0xa]
  007b:063a  PUSH SS
  007b:063b  PUSH AX
  007b:063c  PUSH word ptr [BP + -0xe]
  007b:063f  CALLF 0x015c:02b0
  007b:0644  MOV word ptr [BP + -0x12],AX
  007b:0647  CMP AX,-0x1
  007b:064a  JLE 0x007b:065e
  007b:064c  MOV SI,word ptr [BP + -0x2]
  007b:064f  SHL SI,0x1
  007b:0651  LES BX,[BP + -0xa]
  007b:0654  MOV AX,word ptr ES:[BX + 0x3]
  007b:0658  LES BX,[BP + 0x8]
  007b:065b  MOV word ptr ES:[BX + SI],AX
  007b:065e  MOV SI,word ptr [BP + -0x2]
  007b:0661  SHL SI,0x1
  007b:0663  SHL SI,0x1
  007b:0665  LES AX,[BP + -0xa]
  007b:0668  PUSH ES
  007b:0669  LES BX,[BP + 0x4]
  007b:066c  MOV word ptr ES:[BX + SI],AX
  007b:066f  POP DX
  007b:0670  MOV word ptr ES:[BX + SI + 0x2],DX
  007b:0674  INC word ptr [BP + -0x2]
  007b:0677  LES BX,[BP + -0x6]
  007b:067a  PUSH ES
  007b:067b  PUSH BX
  007b:067c  LEA AX,[BP + -0xc]
  007b:067f  PUSH SS
  007b:0680  PUSH AX
  007b:0681  LES BX,[BP + 0xe]
  007b:0684  PUSH ES
  007b:0685  PUSH BX
  007b:0686  MOV AL,0xff
  007b:0688  PUSH AX
  007b:0689  CALLF 0x0136:0002
  007b:068e  MOV word ptr [BP + -0x6],BX
  007b:0691  MOV word ptr [BP + -0x4],ES
  007b:0694  JMP 0x007b:061f
  007b:0696  LES BX,[BP + 0x4]
  007b:0699  LES BX,ES:[BX]
  007b:069c  MOV word ptr [BP + -0xa],BX
  007b:069f  MOV word ptr [BP + -0x8],ES
  007b:06a2  CMP word ptr [BP + -0x12],-0x1
  007b:06a6  JLE 0x007b:06c2
  007b:06a8  LES BX,[BP + 0x12]
  007b:06ab  PUSH ES
  007b:06ac  PUSH BX
  007b:06ad  LES BX,[BP + -0xa]
  007b:06b0  LEA AX,[BX + 0x8]
  007b:06b3  PUSH ES
  007b:06b4  PUSH AX
  007b:06b5  LEA AX,[BP + -0x10]
  007b:06b8  PUSH SS
  007b:06b9  PUSH AX
  007b:06ba  CALLF 0x0180:00d0
  007b:06bf  MOV word ptr [BP + -0x12],AX
  007b:06c2  MOV AX,word ptr [BP + -0x12]
  007b:06c5  MOV SP,BP
  007b:06c7  POP BP
  007b:06c8  RET 0x12

FUN_007b_06cb:
  007b:06cb  PUSH BP
  007b:06cc  MOV BP,SP
  007b:06ce  SUB SP,0x1c
  007b:06d1  MOV AX,0x0
  007b:06d4  LES BX,[BP + 0xc]
  007b:06d7  MOV word ptr ES:[BX + 0xe],AX
  007b:06db  MOV word ptr ES:[BX + 0x10],AX
  007b:06df  LES CX,ES:[BX]
  007b:06e2  MOV word ptr [BP + -0xa],CX
  007b:06e5  MOV word ptr [BP + -0x8],ES
  007b:06e8  LES BX,[BP + 0xc]
  007b:06eb  CMP word ptr ES:[BX + 0x4],0x0
  007b:06f0  JNZ 0x007b:06f5
  007b:06f2  JMP 0x007b:086c
  007b:06f5  MOV word ptr [BP + -0x18],AX
  007b:06f8  LES BX,[BP + 0xc]
  007b:06fb  MOV AX,word ptr ES:[BX + 0x4]
  007b:06ff  DEC AX
  007b:0700  MOV CX,word ptr [BP + -0x18]
  007b:0703  CMP AX,CX
  007b:0705  JNC 0x007b:070a
  007b:0707  JMP 0x007b:086c
  007b:070a  SHL CX,0x1
  007b:070c  SHL CX,0x1
  007b:070e  LES BX,[BP + -0xa]
  007b:0711  MOV SI,CX
  007b:0713  LES BX,ES:[BX + SI]
  007b:0716  MOV word ptr [BP + -0xe],BX
  007b:0719  MOV word ptr [BP + -0xc],ES
  007b:071c  MOV AX,word ptr ES:[BX + 0x8]
  007b:0720  MOV CX,word ptr ES:[BX + 0xe]
  007b:0724  ADD AX,CX
  007b:0726  LES SI,[BP + 0xc]
  007b:0729  CMP AX,word ptr ES:[SI + 0x10]
  007b:072d  JBE 0x007b:0733
  007b:072f  MOV word ptr ES:[SI + 0x10],AX
  007b:0733  LES BX,[BP + -0xe]
  007b:0736  MOV AX,word ptr ES:[BX + 0xa]
  007b:073a  MOV CX,word ptr ES:[BX + 0xc]
  007b:073e  ADD AX,CX
  007b:0740  LES SI,[BP + 0xc]
  007b:0743  CMP AX,word ptr ES:[SI + 0xe]
  007b:0747  JBE 0x007b:074d
  007b:0749  MOV word ptr ES:[SI + 0xe],AX
  007b:074d  LES BX,[BP + -0xe]
  007b:0750  MOV AL,byte ptr ES:[BX + 0x5]
  007b:0754  CMP AL,0x4
  007b:0756  JZ 0x007b:075f
  007b:0758  CMP AL,0x3
  007b:075a  JZ 0x007b:075f
  007b:075c  JMP 0x007b:0864
  007b:075f  LES BX,[BP + -0xe]
  007b:0762  PUSH ES
  007b:0763  PUSH BX
  007b:0764  MOV AX,0x0
  007b:0767  MOV DX,AX
  007b:0769  PUSH DX
  007b:076a  PUSH AX
  007b:076b  MOV AL,0x6
  007b:076d  PUSH AX
  007b:076e  MOV AL,0xff
  007b:0770  PUSH AX
  007b:0771  CALLF 0x0130:0002
  007b:0776  MOV word ptr [BP + -0x12],BX
  007b:0779  MOV word ptr [BP + -0x10],ES
  007b:077c  PUSH ES
  007b:077d  PUSH BX
  007b:077e  MOV AX,0x12
  007b:0781  PUSH AX
  007b:0782  CALLF 0x01e2:0002
  007b:0787  MOV word ptr [BP + -0x16],BX
  007b:078a  MOV word ptr [BP + -0x14],ES
  007b:078d  MOV word ptr [BP + -0x1a],0x1
  007b:0792  LES BX,[BP + -0x12]
  007b:0795  MOV AX,word ptr ES:[BX + 0x10]
  007b:0799  CMP AX,word ptr [BP + -0x1a]
  007b:079c  JNC 0x007b:07a1
  007b:079e  JMP 0x007b:0864
  007b:07a1  LES BX,[BP + -0x16]
  007b:07a4  MOV AX,word ptr ES:[BX]
  007b:07a7  OR AX,AX
  007b:07a9  JZ 0x007b:07f4
  007b:07ab  LES SI,[BP + 0xc]
  007b:07ae  MOV CX,word ptr ES:[SI + 0x4]
  007b:07b2  LES DI,[BP + 0x8]
  007b:07b5  CLD
  007b:07b6  MOV DX,CX
  007b:07b8  JCXZ 0x007b:07c0
  007b:07ba  SCASW.REPNE ES:DI
  007b:07bc  JNZ 0x007b:07b6
  007b:07be  SUB DX,CX
  007b:07c0  DEC DX
  007b:07c1  MOV word ptr [BP + -0x2],DX
  007b:07c4  CMP DX,-0x1
  007b:07c7  JZ 0x007b:07db
  007b:07c9  SHL DX,0x1
  007b:07cb  LES BX,[BP + 0x4]
  007b:07ce  MOV SI,DX
  007b:07d0  MOV AX,word ptr ES:[BX + SI]
  007b:07d3  LES BX,[BP + -0x16]
  007b:07d6  MOV word ptr ES:[BX],AX
  007b:07d9  JMP 0x007b:07f4
  007b:07db  LES BX,[BP + 0x10]
  007b:07de  PUSH ES
  007b:07df  PUSH BX
  007b:07e0  LES BX,[BP + -0xe]
  007b:07e3  PUSH ES
  007b:07e4  PUSH BX
  007b:07e5  MOV AX,word ptr [BP + -0x1a]
  007b:07e8  SHL AX,0x1
  007b:07ea  DEC AX
  007b:07eb  PUSH AX
  007b:07ec  CALLF 0x0037:0002
  007b:07f1  MOV word ptr [BP + -0x1c],AX
  007b:07f4  LES BX,[BP + -0x16]
  007b:07f7  MOV AX,word ptr ES:[BX + 0x7]
  007b:07fb  OR AX,AX
  007b:07fd  JZ 0x007b:0848
  007b:07ff  LES SI,[BP + 0xc]
  007b:0802  MOV CX,word ptr ES:[SI + 0x4]
  007b:0806  LES DI,[BP + 0x8]
  007b:0809  CLD
  007b:080a  MOV DX,CX
  007b:080c  JCXZ 0x007b:0814
  007b:080e  SCASW.REPNE ES:DI
  007b:0810  JNZ 0x007b:080a
  007b:0812  SUB DX,CX
  007b:0814  DEC DX
  007b:0815  MOV word ptr [BP + -0x2],DX
  007b:0818  CMP DX,-0x1
  007b:081b  JZ 0x007b:0830
  007b:081d  SHL DX,0x1
  007b:081f  LES BX,[BP + 0x4]
  007b:0822  MOV SI,DX
  007b:0824  MOV AX,word ptr ES:[BX + SI]
  007b:0827  LES BX,[BP + -0x16]
  007b:082a  MOV word ptr ES:[BX + 0x7],AX
  007b:082e  JMP 0x007b:0848
  007b:0830  LES BX,[BP + 0x10]
  007b:0833  PUSH ES
  007b:0834  PUSH BX
  007b:0835  LES BX,[BP + -0xe]
  007b:0838  PUSH ES
  007b:0839  PUSH BX
  007b:083a  MOV AX,word ptr [BP + -0x1a]
  007b:083d  SHL AX,0x1
  007b:083f  PUSH AX
  007b:0840  CALLF 0x0037:0002
  007b:0845  MOV word ptr [BP + -0x1c],AX
  007b:0848  LES BX,[BP + -0x16]
  007b:084b  PUSH ES
  007b:084c  PUSH BX
  007b:084d  MOV AX,0xe
  007b:0850  PUSH AX
  007b:0851  CALLF 0x01e2:0002
  007b:0856  MOV word ptr [BP + -0x16],BX
  007b:0859  MOV word ptr [BP + -0x14],ES
  007b:085c  INC word ptr [BP + -0x1a]
  007b:085f  JZ 0x007b:0864
  007b:0861  JMP 0x007b:0792
  007b:0864  INC word ptr [BP + -0x18]
  007b:0867  JZ 0x007b:086c
  007b:0869  JMP 0x007b:06f8
  007b:086c  LES BX,[BP + 0xc]
  007b:086f  LES BX,ES:[BX]
  007b:0872  PUSH ES
  007b:0873  PUSH BX
  007b:0874  LES BX,[BP + 0xc]
  007b:0877  PUSH word ptr ES:[BX + 0x4]
  007b:087b  PUSH word ptr ES:[BX + 0x6]
  007b:087f  PUSH word ptr ES:[BX + 0x8]
  007b:0883  CALLF 0x015a:0062
  007b:0888  MOV SP,BP
  007b:088a  POP BP
  007b:088b  RET 0x10

FUN_007b_088e:
  007b:088e  PUSH BP
  007b:088f  MOV BP,SP
  007b:0891  SUB SP,0xc
  007b:0894  MOV AX,0x0
  007b:0897  MOV DX,AX
  007b:0899  MOV word ptr [BP + -0x4],AX
  007b:089c  MOV word ptr [BP + -0x2],DX
  007b:089f  LEA AX,[BP + -0x4]
  007b:08a2  PUSH SS
  007b:08a3  PUSH AX
  007b:08a4  LES BX,[BP + 0x4]
  007b:08a7  MOV AX,word ptr ES:[BX + 0x4]
  007b:08ab  SHL AX,0x1
  007b:08ad  MOV DX,0x0
  007b:08b0  PUSH DX
  007b:08b1  PUSH AX
  007b:08b2  MOV AX,0x0
  007b:08b5  PUSH AX
  007b:08b6  CALLF 0x01fa:0087
  007b:08bb  MOV word ptr [BP + -0xc],AX
  007b:08be  CMP AX,-0x1
  007b:08c1  JLE 0x007b:08d4
  007b:08c3  LES BX,[BP + 0x4]
  007b:08c6  MOV CX,word ptr ES:[BX + 0x4]
  007b:08ca  SHL CX,0x1
  007b:08cc  MOV AL,0x0
  007b:08ce  LES DI,[BP + -0x4]
  007b:08d1  CLD
  007b:08d2  STOSB.REP ES:DI
  007b:08d4  MOV AX,0x0
  007b:08d7  MOV DX,AX
  007b:08d9  MOV word ptr [BP + -0x8],AX
  007b:08dc  MOV word ptr [BP + -0x6],DX
  007b:08df  LEA AX,[BP + -0x8]
  007b:08e2  PUSH SS
  007b:08e3  PUSH AX
  007b:08e4  LES BX,[BP + 0x4]
  007b:08e7  MOV AX,word ptr ES:[BX + 0x4]
  007b:08eb  SHL AX,0x1
  007b:08ed  MOV DX,0x0
  007b:08f0  PUSH DX
  007b:08f1  PUSH AX
  007b:08f2  MOV AX,0x0
  007b:08f5  PUSH AX
  007b:08f6  CALLF 0x01fa:0087
  007b:08fb  MOV word ptr [BP + -0xc],AX
  007b:08fe  CMP AX,-0x1
  007b:0901  JLE 0x007b:0914
  007b:0903  LES BX,[BP + 0x4]
  007b:0906  MOV CX,word ptr ES:[BX + 0x4]
  007b:090a  SHL CX,0x1
  007b:090c  MOV AL,0x0
  007b:090e  LES DI,[BP + -0x8]
  007b:0911  CLD
  007b:0912  STOSB.REP ES:DI
  007b:0914  MOV AX,0x0
  007b:0917  MOV DX,AX
  007b:0919  LES BX,[BP + 0x4]
  007b:091c  MOV word ptr ES:[BX],AX
  007b:091f  MOV word ptr ES:[BX + 0x2],DX
  007b:0923  PUSH ES
  007b:0924  PUSH BX
  007b:0925  MOV AX,word ptr ES:[BX + 0x4]
  007b:0929  SHL AX,0x1
  007b:092b  SHL AX,0x1
  007b:092d  MOV DX,0x0
  007b:0930  PUSH DX
  007b:0931  PUSH AX
  007b:0932  MOV AX,0x0
  007b:0935  PUSH AX
  007b:0936  CALLF 0x01fa:0087
  007b:093b  MOV word ptr [BP + -0xc],AX
  007b:093e  CMP AX,-0x1
  007b:0941  JLE 0x007b:0956
  007b:0943  LES BX,[BP + 0x4]
  007b:0946  MOV CX,word ptr ES:[BX + 0x4]
  007b:094a  SHL CX,0x1
  007b:094c  SHL CX,0x1
  007b:094e  LES DI,ES:[BX]
  007b:0951  MOV AL,0x0
  007b:0953  CLD
  007b:0954  STOSB.REP ES:DI
  007b:0956  MOV AX,word ptr [BP + -0x2]
  007b:0959  OR AX,word ptr [BP + -0x4]
  007b:095c  JZ 0x007b:0972
  007b:095e  MOV AX,word ptr [BP + -0x6]
  007b:0961  OR AX,word ptr [BP + -0x8]
  007b:0964  JZ 0x007b:0972
  007b:0966  LES BX,[BP + 0x4]
  007b:0969  MOV AX,word ptr ES:[BX + 0x2]
  007b:096d  OR AX,word ptr ES:[BX]
  007b:0970  JNZ 0x007b:0977
  007b:0972  MOV word ptr [BP + -0xc],0xfe87
  007b:0977  CMP word ptr [BP + -0xc],-0x1
  007b:097b  JLE 0x007b:0995
  007b:097d  LES BX,[BP + 0x4]
  007b:0980  LES BX,ES:[BX + 0x12]
  007b:0984  PUSH ES
  007b:0985  PUSH BX
  007b:0986  LES BX,[BP + 0x4]
  007b:0989  PUSH word ptr ES:[BX + 0x4]
  007b:098d  LES BX,[BP + -0x4]
  007b:0990  PUSH ES
  007b:0991  PUSH BX
  007b:0992  CALL 0x007b:0506
  007b:0995  CMP word ptr [BP + -0xc],-0x1
  007b:0999  JLE 0x007b:09c3
  007b:099b  LES BX,[BP + 0x8]
  007b:099e  PUSH ES
  007b:099f  PUSH BX
  007b:09a0  LES BX,[BP + 0x4]
  007b:09a3  LES BX,ES:[BX + 0x12]
  007b:09a7  PUSH ES
  007b:09a8  PUSH BX
  007b:09a9  LES BX,[BP + 0x4]
  007b:09ac  PUSH word ptr ES:[BX + 0x4]
  007b:09b0  LES BX,[BP + -0x8]
  007b:09b3  PUSH ES
  007b:09b4  PUSH BX
  007b:09b5  LES BX,[BP + 0x4]
  007b:09b8  LES BX,ES:[BX]
  007b:09bb  PUSH ES
  007b:09bc  PUSH BX
  007b:09bd  CALL 0x007b:057a
  007b:09c0  MOV word ptr [BP + -0xc],AX
  007b:09c3  CMP word ptr [BP + -0xc],-0x1
  007b:09c7  JLE 0x007b:09e0
  007b:09c9  LES BX,[BP + 0x8]
  007b:09cc  PUSH ES
  007b:09cd  PUSH BX
  007b:09ce  LES BX,[BP + 0x4]
  007b:09d1  PUSH ES
  007b:09d2  PUSH BX
  007b:09d3  LES BX,[BP + -0x4]
  007b:09d6  PUSH ES
  007b:09d7  PUSH BX
  007b:09d8  LES BX,[BP + -0x8]
  007b:09db  PUSH ES
  007b:09dc  PUSH BX
  007b:09dd  CALL 0x007b:06cb
  007b:09e0  LES AX,[BP + -0x4]
  007b:09e3  MOV DI,ES
  007b:09e5  OR DI,AX
  007b:09e7  JZ 0x007b:09f3
  007b:09e9  PUSH ES
  007b:09ea  PUSH AX
  007b:09eb  CALLF 0x01fa:0090
  007b:09f0  MOV word ptr [BP + -0xa],AX
  007b:09f3  LES AX,[BP + -0x8]
  007b:09f6  MOV DI,ES
  007b:09f8  OR DI,AX
  007b:09fa  JZ 0x007b:0a06
  007b:09fc  PUSH ES
  007b:09fd  PUSH AX
  007b:09fe  CALLF 0x01fa:0090
  007b:0a03  MOV word ptr [BP + -0xa],AX
  007b:0a06  MOV AX,word ptr [BP + -0xc]
  007b:0a09  MOV SP,BP
  007b:0a0b  POP BP
  007b:0a0c  RET 0x8

FUN_007b_0a0f:
  007b:0a0f  PUSH BP
  007b:0a10  MOV BP,SP
  007b:0a12  PUSH CX
  007b:0a13  MOV word ptr [BP + -0x2],0x2
  007b:0a18  LES AX,[BP + 0x4]
  007b:0a1b  MOV DI,ES
  007b:0a1d  OR DI,AX
  007b:0a1f  JZ 0x007b:0a51
  007b:0a21  MOV BX,AX
  007b:0a23  LES CX,ES:[BX + 0x74]
  007b:0a27  MOV AX,ES
  007b:0a29  OR AX,CX
  007b:0a2b  JZ 0x007b:0a37
  007b:0a2d  PUSH ES
  007b:0a2e  PUSH CX
  007b:0a2f  CALLF 0x01fa:0090
  007b:0a34  MOV word ptr [BP + -0x2],AX
  007b:0a37  LES BX,[BP + 0x4]
  007b:0a3a  PUSH ES
  007b:0a3b  PUSH BX
  007b:0a3c  CALLF 0x017a:0ec0
  007b:0a41  MOV word ptr [BP + -0x2],AX
  007b:0a44  LES BX,[BP + 0x4]
  007b:0a47  PUSH ES
  007b:0a48  PUSH BX
  007b:0a49  CALLF 0x01fa:0090
  007b:0a4e  MOV word ptr [BP + -0x2],AX
  007b:0a51  MOV AX,word ptr [BP + -0x2]
  007b:0a54  MOV SP,BP
  007b:0a56  POP BP
  007b:0a57  RET 0x4

DEREAD_11_JUN_84_0a5a:
  007b:0a5a  PUSH DS
  007b:0a5b  MOV DS,word ptr CS:[0x0]
  007b:0a60  PUSH BP
  007b:0a61  MOV BP,SP
  007b:0a63  PUSH CX
  007b:0a64  LES BX,[BP + 0xc]
  007b:0a67  PUSH ES
  007b:0a68  PUSH BX
  007b:0a69  LES BX,[BP + 0x8]
  007b:0a6c  PUSH ES
  007b:0a6d  PUSH BX
  007b:0a6e  CALL 0x007b:0371
  007b:0a71  MOV word ptr [BP + -0x2],AX
  007b:0a74  CMP AX,-0x1
  007b:0a77  JLE 0x007b:0ab5
  007b:0a79  LES BX,[BP + 0xc]
  007b:0a7c  PUSH ES
  007b:0a7d  PUSH BX
  007b:0a7e  LES BX,[BP + 0x8]
  007b:0a81  PUSH ES
  007b:0a82  PUSH BX
  007b:0a83  CALL 0x007b:088e
  007b:0a86  MOV word ptr [BP + -0x2],AX
  007b:0a89  CMP AX,-0x1
  007b:0a8c  JLE 0x007b:0ab5
  007b:0a8e  LES BX,[BP + 0x8]
  007b:0a91  LES BX,ES:[BX + 0x12]
  007b:0a95  PUSH ES
  007b:0a96  PUSH BX
  007b:0a97  CALL 0x007b:0a0f
  007b:0a9a  MOV word ptr [BP + -0x2],AX
  007b:0a9d  CMP AX,-0x1
  007b:0aa0  JLE 0x007b:0ab5
  007b:0aa2  MOV AX,0x0
  007b:0aa5  MOV DX,AX
  007b:0aa7  LES BX,[BP + 0x8]
  007b:0aaa  MOV word ptr ES:[BX + 0x12],AX
  007b:0aae  MOV word ptr ES:[BX + 0x14],DX
  007b:0ab2  MOV AX,word ptr [BP + -0x2]
  007b:0ab5  MOV SP,BP
  007b:0ab7  POP BP
  007b:0ab8  POP DS
  007b:0ab9  RETF 0x8

FUN_007b_0abc:
  007b:0abc  PUSH BP
  007b:0abd  MOV BP,SP
  007b:0abf  SUB SP,0x8
  007b:0ac2  LES BX,[BP + 0x8]
  007b:0ac5  LES AX,ES:[BX + 0x2]
  007b:0ac9  MOV word ptr [BP + -0x4],AX
  007b:0acc  MOV word ptr [BP + -0x2],ES
  007b:0acf  MOV BX,AX
  007b:0ad1  LEA AX,[BX + 0x14]
  007b:0ad4  MOV word ptr [BP + -0x8],AX
  007b:0ad7  MOV word ptr [BP + -0x6],ES
  007b:0ada  LES BX,[BP + 0x8]
  007b:0add  PUSH ES
  007b:0ade  PUSH BX
  007b:0adf  MOV AL,0x0
  007b:0ae1  PUSH AX
  007b:0ae2  CALLF 0x006d:043f
  007b:0ae7  LES BX,[BP + -0x8]
  007b:0aea  MOV AX,word ptr ES:[BX]
  007b:0aed  LES SI,[BP + 0x4]
  007b:0af0  SUB AX,word ptr ES:[SI + 0x6]
  007b:0af4  MOV word ptr ES:[SI + 0xa],AX
  007b:0af8  PUSH ES
  007b:0af9  LES BX,[BP + -0x8]
  007b:0afc  MOV AX,word ptr ES:[BX + 0x2]
  007b:0b00  POP ES
  007b:0b01  SUB AX,word ptr ES:[SI + 0x8]
  007b:0b05  MOV word ptr ES:[SI + 0xc],AX
  007b:0b09  LES BX,[BP + 0x8]
  007b:0b0c  PUSH ES
  007b:0b0d  PUSH BX
  007b:0b0e  MOV AL,0x0
  007b:0b10  PUSH AX
  007b:0b11  MOV AL,0x1
  007b:0b13  PUSH AX
  007b:0b14  CALLF 0x006d:03e0
  007b:0b19  MOV AX,0x2
  007b:0b1c  MOV SP,BP
  007b:0b1e  POP BP
  007b:0b1f  RET 0x8

FUN_007b_0b22:
  007b:0b22  PUSH BP
  007b:0b23  MOV BP,SP
  007b:0b25  SUB SP,0x12
  007b:0b28  LES BX,[BP + 0x8]
  007b:0b2b  LES BX,ES:[BX + 0x2]
  007b:0b2f  MOV word ptr [BP + -0x4],BX
  007b:0b32  MOV word ptr [BP + -0x2],ES
  007b:0b35  LEA AX,[BX + 0x14]
  007b:0b38  MOV word ptr [BP + -0x8],AX
  007b:0b3b  MOV word ptr [BP + -0x6],ES
  007b:0b3e  LES BX,[BP + -0x4]
  007b:0b41  LEA AX,[BX + 0x18]
  007b:0b44  MOV word ptr [BP + -0xc],AX
  007b:0b47  MOV word ptr [BP + -0xa],ES
  007b:0b4a  LES BX,[BP + -0x8]
  007b:0b4d  MOV AX,word ptr ES:[BX + 0x2]
  007b:0b51  LES SI,[BP + 0x4]
  007b:0b54  SUB AX,word ptr ES:[SI + 0xc]
  007b:0b58  MOV word ptr [BP + -0x10],AX
  007b:0b5b  PUSH ES
  007b:0b5c  LES BX,[BP + -0x8]
  007b:0b5f  MOV CX,word ptr ES:[BX]
  007b:0b62  POP ES
  007b:0b63  SUB CX,word ptr ES:[SI + 0xa]
  007b:0b67  MOV word ptr [BP + -0xe],CX
  007b:0b6a  ADD AX,word ptr ES:[SI + 0xe]
  007b:0b6e  JC 0x007b:0b99
  007b:0b70  ADD CX,word ptr ES:[SI + 0x10]
  007b:0b74  JC 0x007b:0b99
  007b:0b76  LES BX,[BP + 0x8]
  007b:0b79  PUSH ES
  007b:0b7a  PUSH BX
  007b:0b7b  PUSH word ptr [BP + -0xe]
  007b:0b7e  PUSH word ptr [BP + -0x10]
  007b:0b81  LES BX,[BP + 0x4]
  007b:0b84  PUSH word ptr ES:[BX + 0xe]
  007b:0b88  PUSH word ptr ES:[BX + 0x10]
  007b:0b8c  CALLF 0x0180:004e
  007b:0b91  MOV word ptr [BP + -0x12],AX
  007b:0b94  CMP AX,-0x1
  007b:0b97  JG 0x007b:0b9f
  007b:0b99  MOV AX,0xfd95
  007b:0b9c  JMP 0x007b:0c6d
  007b:0b9f  LES BX,[BP + 0x8]
  007b:0ba2  PUSH ES
  007b:0ba3  PUSH BX
  007b:0ba4  MOV AL,0x1
  007b:0ba6  PUSH AX
  007b:0ba7  MOV AX,0x7ffe
  007b:0baa  PUSH AX
  007b:0bab  LES BX,[BP + 0x4]
  007b:0bae  PUSH word ptr ES:[BX + 0x4]
  007b:0bb2  LES BX,ES:[BX]
  007b:0bb5  PUSH ES
  007b:0bb6  PUSH BX
  007b:0bb7  CALLF 0x0045:05c3
  007b:0bbc  MOV word ptr [BP + -0x12],AX
  007b:0bbf  CMP AX,-0x1
  007b:0bc2  JG 0x007b:0bcf
  007b:0bc4  LES BX,[BP + 0x8]
  007b:0bc7  PUSH ES
  007b:0bc8  PUSH BX
  007b:0bc9  PUSH AX
  007b:0bca  CALLF 0x0182:0002
  007b:0bcf  LES BX,[BP + 0x8]
  007b:0bd2  PUSH ES
  007b:0bd3  PUSH BX
  007b:0bd4  MOV AL,0x0
  007b:0bd6  PUSH AX
  007b:0bd7  CALLF 0x006d:043f
  007b:0bdc  LES BX,[BP + 0x4]
  007b:0bdf  LES BX,ES:[BX]
  007b:0be2  PUSH ES
  007b:0be3  PUSH BX
  007b:0be4  LES BX,[BP + 0x4]
  007b:0be7  PUSH word ptr ES:[BX + 0x4]
  007b:0beb  MOV AX,word ptr [BP + -0xe]
  007b:0bee  SUB AX,word ptr ES:[BX + 0x6]
  007b:0bf2  PUSH AX
  007b:0bf3  MOV AX,word ptr [BP + -0x10]
  007b:0bf6  SUB AX,word ptr ES:[BX + 0x8]
  007b:0bfa  PUSH AX
  007b:0bfb  CALLF 0x015a:0062
  007b:0c00  MOV AX,word ptr [BP + -0xe]
  007b:0c03  LES BX,[BP + 0x4]
  007b:0c06  MOV word ptr ES:[BX + 0x6],AX
  007b:0c0a  MOV AX,word ptr [BP + -0x10]
  007b:0c0d  MOV word ptr ES:[BX + 0x8],AX
  007b:0c11  LES BX,[BP + 0x8]
  007b:0c14  PUSH ES
  007b:0c15  PUSH BX
  007b:0c16  MOV AL,0x1
  007b:0c18  PUSH AX
  007b:0c19  MOV AX,0x7ffe
  007b:0c1c  PUSH AX
  007b:0c1d  LES BX,[BP + 0x4]
  007b:0c20  PUSH word ptr ES:[BX + 0x4]
  007b:0c24  LES BX,ES:[BX]
  007b:0c27  PUSH ES
  007b:0c28  PUSH BX
  007b:0c29  CALLF 0x0045:04af
  007b:0c2e  MOV word ptr [BP + -0x12],AX
  007b:0c31  CMP AX,-0x1
  007b:0c34  JG 0x007b:0c41
  007b:0c36  LES BX,[BP + 0x8]
  007b:0c39  PUSH ES
  007b:0c3a  PUSH BX
  007b:0c3b  PUSH AX
  007b:0c3c  CALLF 0x0182:0002
  007b:0c41  LES BX,[BP + -0x8]
  007b:0c44  MOV AX,word ptr ES:[BX]
  007b:0c47  LES SI,[BP + -0xc]
  007b:0c4a  MOV word ptr ES:[SI],AX
  007b:0c4d  PUSH ES
  007b:0c4e  LES BX,[BP + -0x8]
  007b:0c51  MOV AX,word ptr ES:[BX + 0x2]
  007b:0c55  POP ES
  007b:0c56  MOV word ptr ES:[SI + 0x2],AX
  007b:0c5a  LES BX,[BP + 0x8]
  007b:0c5d  PUSH ES
  007b:0c5e  PUSH BX
  007b:0c5f  MOV AL,0x0
  007b:0c61  PUSH AX
  007b:0c62  MOV AL,0x1
  007b:0c64  PUSH AX
  007b:0c65  CALLF 0x006d:03e0
  007b:0c6a  MOV AX,0x2
  007b:0c6d  MOV SP,BP
  007b:0c6f  POP BP
  007b:0c70  RET 0x8

FUN_007b_0c73:
  007b:0c73  PUSH BP
  007b:0c74  MOV BP,SP
  007b:0c76  SUB SP,0x6
  007b:0c79  LES BX,[BP + 0x4]
  007b:0c7c  LES AX,ES:[BX]
  007b:0c7f  MOV word ptr [BP + -0x4],AX
  007b:0c82  MOV word ptr [BP + -0x2],ES
  007b:0c85  LES BX,[BP + 0x4]
  007b:0c88  MOV AX,word ptr ES:[BX + 0x8]
  007b:0c8c  ADD AX,word ptr ES:[BX + 0xe]
  007b:0c90  JC 0x007b:0cc1
  007b:0c92  MOV AX,word ptr ES:[BX + 0x6]
  007b:0c96  ADD AX,word ptr ES:[BX + 0x10]
  007b:0c9a  JC 0x007b:0cc1
  007b:0c9c  LES BX,[BP + 0x8]
  007b:0c9f  PUSH ES
  007b:0ca0  PUSH BX
  007b:0ca1  LES BX,[BP + 0x4]
  007b:0ca4  PUSH word ptr ES:[BX + 0x6]
  007b:0ca8  PUSH word ptr ES:[BX + 0x8]
  007b:0cac  PUSH word ptr ES:[BX + 0xe]
  007b:0cb0  PUSH word ptr ES:[BX + 0x10]
  007b:0cb4  CALLF 0x0180:004e
  007b:0cb9  MOV word ptr [BP + -0x6],AX
  007b:0cbc  CMP AX,-0x1
  007b:0cbf  JG 0x007b:0cc7
  007b:0cc1  MOV AX,0xfd95
  007b:0cc4  JMP 0x007b:0d4f
  007b:0cc7  LES BX,[BP + 0x8]
  007b:0cca  PUSH ES
  007b:0ccb  PUSH BX
  007b:0ccc  MOV AL,0x1
  007b:0cce  PUSH AX
  007b:0ccf  MOV AX,0x7ffe
  007b:0cd2  PUSH AX
  007b:0cd3  LES BX,[BP + 0x4]
  007b:0cd6  PUSH word ptr ES:[BX + 0x4]
  007b:0cda  LES BX,ES:[BX]
  007b:0cdd  PUSH ES
  007b:0cde  PUSH BX
  007b:0cdf  CALLF 0x0045:05c3
  007b:0ce4  MOV word ptr [BP + -0x6],AX
  007b:0ce7  CMP AX,-0x1
  007b:0cea  JG 0x007b:0cf7
  007b:0cec  LES BX,[BP + 0x8]
  007b:0cef  PUSH ES
  007b:0cf0  PUSH BX
  007b:0cf1  PUSH AX
  007b:0cf2  CALLF 0x0182:0002
  007b:0cf7  LES BX,[BP + 0x4]
  007b:0cfa  LES BX,ES:[BX]
  007b:0cfd  PUSH ES
  007b:0cfe  PUSH BX
  007b:0cff  LES BX,[BP + 0x4]
  007b:0d02  PUSH word ptr ES:[BX + 0x4]
  007b:0d06  MOV AX,0x0
  007b:0d09  PUSH AX
  007b:0d0a  CALLF 0x0174:0060
  007b:0d0f  LES BX,[BP + 0x8]
  007b:0d12  PUSH ES
  007b:0d13  PUSH BX
  007b:0d14  MOV AL,0x0
  007b:0d16  PUSH AX
  007b:0d17  MOV AX,0x7ffe
  007b:0d1a  PUSH AX
  007b:0d1b  LES BX,[BP + 0x4]
  007b:0d1e  PUSH word ptr ES:[BX + 0x4]
  007b:0d22  LES BX,ES:[BX]
  007b:0d25  PUSH ES
  007b:0d26  PUSH BX
  007b:0d27  CALLF 0x0045:04af
  007b:0d2c  MOV word ptr [BP + -0x6],AX
  007b:0d2f  CMP AX,-0x1
  007b:0d32  JG 0x007b:0d3f
  007b:0d34  LES BX,[BP + 0x8]
  007b:0d37  PUSH ES
  007b:0d38  PUSH BX
  007b:0d39  PUSH AX
  007b:0d3a  CALLF 0x0182:0002
  007b:0d3f  LES BX,[BP + 0x8]
  007b:0d42  PUSH ES
  007b:0d43  PUSH BX
  007b:0d44  LES BX,[BP + 0x4]
  007b:0d47  PUSH ES
  007b:0d48  PUSH BX
  007b:0d49  CALL 0x007b:0002
  007b:0d4c  MOV AX,word ptr [BP + -0x6]
  007b:0d4f  MOV SP,BP
  007b:0d51  POP BP
  007b:0d52  RET 0x8

FUN_007b_0d55:
  007b:0d55  PUSH BP
  007b:0d56  MOV BP,SP
  007b:0d58  SUB SP,0xa
  007b:0d5b  LES BX,[BP + 0x8]
  007b:0d5e  LES AX,ES:[BX + 0x2]
  007b:0d62  MOV word ptr [BP + -0x4],AX
  007b:0d65  MOV word ptr [BP + -0x2],ES
  007b:0d68  MOV BX,AX
  007b:0d6a  LEA AX,[BX + 0x14]
  007b:0d6d  MOV word ptr [BP + -0x8],AX
  007b:0d70  MOV word ptr [BP + -0x6],ES
  007b:0d73  LES BX,[BP + 0x8]
  007b:0d76  PUSH ES
  007b:0d77  PUSH BX
  007b:0d78  LES BX,[BP + 0x4]
  007b:0d7b  PUSH ES
  007b:0d7c  PUSH BX
  007b:0d7d  CALL 0x007b:0002
  007b:0d80  LES BX,[BP + 0x8]
  007b:0d83  PUSH ES
  007b:0d84  PUSH BX
  007b:0d85  LES BX,[BP + 0x4]
  007b:0d88  LEA AX,[BX + 0x16]
  007b:0d8b  PUSH ES
  007b:0d8c  PUSH AX
  007b:0d8d  LES BX,[BP + 0x4]
  007b:0d90  LEA AX,[BX + 0x66]
  007b:0d93  PUSH ES
  007b:0d94  PUSH AX
  007b:0d95  CALLF 0x0156:0002
  007b:0d9a  MOV word ptr [BP + -0xa],AX
  007b:0d9d  CMP AX,-0x1
  007b:0da0  JLE 0x007b:0daf
  007b:0da2  LES BX,[BP + 0x4]
  007b:0da5  CMP word ptr ES:[BX + 0x66],0x0
  007b:0daa  JNZ 0x007b:0db1
  007b:0dac  MOV AX,0xfedb
  007b:0daf  JMP 0x007b:0e25
  007b:0db1  LES BX,[BP + -0x8]
  007b:0db4  MOV AX,word ptr ES:[BX]
  007b:0db7  LES SI,[BP + 0x4]
  007b:0dba  MOV word ptr ES:[SI + 0x6],AX
  007b:0dbe  PUSH ES
  007b:0dbf  LES BX,[BP + -0x8]
  007b:0dc2  MOV AX,word ptr ES:[BX + 0x2]
  007b:0dc6  POP ES
  007b:0dc7  MOV word ptr ES:[SI + 0x8],AX
  007b:0dcb  MOV AX,0x0
  007b:0dce  MOV word ptr ES:[SI + 0xa],AX
  007b:0dd2  MOV word ptr ES:[SI + 0xc],AX
  007b:0dd6  LES BX,[BP + 0x8]
  007b:0dd9  PUSH ES
  007b:0dda  PUSH BX
  007b:0ddb  LES BX,[BP + 0x4]
  007b:0dde  PUSH ES
  007b:0ddf  PUSH BX
  007b:0de0  CALLF 0x007b:0a5a
  007b:0de5  MOV word ptr [BP + -0xa],AX
  007b:0de8  CMP AX,-0x1
  007b:0deb  JLE 0x007b:0e25
  007b:0ded  LES BX,[BP + 0x4]
  007b:0df0  LES BX,ES:[BX]
  007b:0df3  PUSH ES
  007b:0df4  PUSH BX
  007b:0df5  LES BX,[BP + 0x4]
  007b:0df8  PUSH word ptr ES:[BX + 0x4]
  007b:0dfc  MOV AX,0x4000
  007b:0dff  PUSH AX
  007b:0e00  CALLF 0x0174:0060
  007b:0e05  LES BX,[BP + 0x8]
  007b:0e08  PUSH ES
  007b:0e09  PUSH BX
  007b:0e0a  MOV AL,0x1
  007b:0e0c  PUSH AX
  007b:0e0d  MOV AX,0x7ffe
  007b:0e10  PUSH AX
  007b:0e11  LES BX,[BP + 0x4]
  007b:0e14  PUSH word ptr ES:[BX + 0x4]
  007b:0e18  LES BX,ES:[BX]
  007b:0e1b  PUSH ES
  007b:0e1c  PUSH BX
  007b:0e1d  CALLF 0x0045:04af
  007b:0e22  MOV word ptr [BP + -0xa],AX
  007b:0e25  MOV SP,BP
  007b:0e27  POP BP
  007b:0e28  RET 0x8

FUN_007b_0e2b:
  007b:0e2b  PUSH BP
  007b:0e2c  MOV BP,SP
  007b:0e2e  SUB SP,0xc
  007b:0e31  LES BX,[BP + 0x4]
  007b:0e34  LES AX,ES:[BX]
  007b:0e37  MOV word ptr [BP + -0x8],AX
  007b:0e3a  MOV word ptr [BP + -0x6],ES
  007b:0e3d  LES BX,[BP + 0x8]
  007b:0e40  PUSH ES
  007b:0e41  PUSH BX
  007b:0e42  MOV AL,0x1
  007b:0e44  PUSH AX
  007b:0e45  MOV AX,0x7ffe
  007b:0e48  PUSH AX
  007b:0e49  LES BX,[BP + 0x4]
  007b:0e4c  PUSH word ptr ES:[BX + 0x4]
  007b:0e50  LES BX,ES:[BX]
  007b:0e53  PUSH ES
  007b:0e54  PUSH BX
  007b:0e55  CALLF 0x0045:05c3
  007b:0e5a  MOV word ptr [BP + -0xc],AX
  007b:0e5d  LES BX,[BP + 0x4]
  007b:0e60  CMP word ptr ES:[BX + 0x4],0x0
  007b:0e65  JZ 0x007b:0ec6
  007b:0e67  MOV word ptr [BP + -0xa],0x0
  007b:0e6c  LES BX,[BP + 0x4]
  007b:0e6f  MOV AX,word ptr ES:[BX + 0x4]
  007b:0e73  DEC AX
  007b:0e74  MOV CX,word ptr [BP + -0xa]
  007b:0e77  CMP AX,CX
  007b:0e79  JC 0x007b:0ec6
  007b:0e7b  LES BX,[BP + 0x8]
  007b:0e7e  PUSH ES
  007b:0e7f  PUSH BX
  007b:0e80  SHL CX,0x1
  007b:0e82  SHL CX,0x1
  007b:0e84  MOV SI,CX
  007b:0e86  LES BX,[BP + -0x8]
  007b:0e89  LES BX,ES:[BX + SI]
  007b:0e8c  PUSH ES
  007b:0e8d  PUSH BX
  007b:0e8e  LEA AX,[BP + -0x4]
  007b:0e91  PUSH SS
  007b:0e92  PUSH AX
  007b:0e93  CALLF 0x012a:0002
  007b:0e98  MOV word ptr [BP + -0xc],AX
  007b:0e9b  CMP AX,0x2
  007b:0e9e  JL 0x007b:0ec1
  007b:0ea0  LES BX,[BP + 0x8]
  007b:0ea3  PUSH ES
  007b:0ea4  PUSH BX
  007b:0ea5  LES BX,[BP + -0x4]
  007b:0ea8  PUSH ES
  007b:0ea9  PUSH BX
  007b:0eaa  MOV SI,word ptr [BP + -0xa]
  007b:0ead  SHL SI,0x1
  007b:0eaf  SHL SI,0x1
  007b:0eb1  LES BX,[BP + -0x8]
  007b:0eb4  LES BX,ES:[BX + SI]
  007b:0eb7  PUSH ES
  007b:0eb8  PUSH BX
  007b:0eb9  CALLF 0x0160:00cb
  007b:0ebe  MOV word ptr [BP + -0xc],AX
  007b:0ec1  INC word ptr [BP + -0xa]
  007b:0ec4  JNZ 0x007b:0e6c
  007b:0ec6  LES BX,[BP + 0x8]
  007b:0ec9  PUSH ES
  007b:0eca  PUSH BX
  007b:0ecb  LES BX,[BP + 0x4]
  007b:0ece  PUSH ES
  007b:0ecf  PUSH BX
  007b:0ed0  CALL 0x007b:0002
  007b:0ed3  MOV AX,0x2
  007b:0ed6  MOV SP,BP
  007b:0ed8  POP BP
  007b:0ed9  RET 0x8

DEREAD_11_JUN_84_0edc:
  007b:0edc  PUSH DS
  007b:0edd  MOV DS,word ptr CS:[0x0]
  007b:0ee2  PUSH BP
  007b:0ee3  MOV BP,SP
  007b:0ee5  SUB SP,0x6a
  007b:0ee8  MOV AL,0x0
  007b:0eea  LEA DI,[BP + -0x68]
  007b:0eed  MOV CX,0x68
  007b:0ef0  PUSH SS
  007b:0ef1  POP ES
  007b:0ef2  CLD
  007b:0ef3  STOSB.REP ES:DI
  007b:0ef5  MOV word ptr [BP + -0x6a],0x2
  007b:0efa  LES BX,[BP + 0x8]
  007b:0efd  PUSH ES
  007b:0efe  PUSH BX
  007b:0eff  CALLF 0x004b:0a1c
  007b:0f04  MOV AH,0x0
  007b:0f06  SHL AX,0x1
  007b:0f08  MOV BX,AX
  007b:0f0a  JMP word ptr CS:[BX + 0xf0f]
  007b:0f23  LES BX,[BP + 0x8]
  007b:0f26  PUSH ES
  007b:0f27  PUSH BX
  007b:0f28  LEA AX,[BP + -0x68]
  007b:0f2b  PUSH SS
  007b:0f2c  PUSH AX
  007b:0f2d  CALL 0x007b:0abc
  007b:0f30  JMP 0x007b:0f4e
  007b:0f32  LES BX,[BP + 0x8]
  007b:0f35  PUSH ES
  007b:0f36  PUSH BX
  007b:0f37  LEA AX,[BP + -0x68]
  007b:0f3a  PUSH SS
  007b:0f3b  PUSH AX
  007b:0f3c  CALL 0x007b:0b22
  007b:0f3f  JMP 0x007b:0f4e
  007b:0f41  LES BX,[BP + 0x8]
  007b:0f44  PUSH ES
  007b:0f45  PUSH BX
  007b:0f46  LEA AX,[BP + -0x68]
  007b:0f49  PUSH SS
  007b:0f4a  PUSH AX
  007b:0f4b  CALL 0x007b:0d55
  007b:0f4e  MOV word ptr [BP + -0x6a],AX
  007b:0f51  JMP 0x007b:0f83
  007b:0f53  LES BX,[BP + 0x8]
  007b:0f56  PUSH ES
  007b:0f57  PUSH BX
  007b:0f58  LEA AX,[BP + -0x68]
  007b:0f5b  PUSH SS
  007b:0f5c  PUSH AX
  007b:0f5d  CALL 0x007b:0c73
  007b:0f60  MOV word ptr [BP + -0x6a],AX
  007b:0f63  CMP AX,0x2
  007b:0f66  JL 0x007b:0f83
  007b:0f68  JMP 0x007b:0f77
  007b:0f6a  LES BX,[BP + 0x8]
  007b:0f6d  PUSH ES
  007b:0f6e  PUSH BX
  007b:0f6f  LEA AX,[BP + -0x68]
  007b:0f72  PUSH SS
  007b:0f73  PUSH AX
  007b:0f74  CALL 0x007b:0e2b
  007b:0f77  MOV SP,BP
  007b:0f79  POP BP
  007b:0f7a  POP DS
  007b:0f7b  RETF 0x4
  007b:0f7e  MOV word ptr [BP + -0x6a],0xfef9
  007b:0f83  MOV AX,word ptr [BP + -0x6a]
  007b:0f86  CMP AX,-0x1
  007b:0f89  JG 0x007b:0f96
  007b:0f8b  LES BX,[BP + 0x8]
  007b:0f8e  PUSH ES
  007b:0f8f  PUSH BX
  007b:0f90  PUSH AX
  007b:0f91  CALLF 0x0182:0002
  007b:0f96  JMP 0x007b:0efa
