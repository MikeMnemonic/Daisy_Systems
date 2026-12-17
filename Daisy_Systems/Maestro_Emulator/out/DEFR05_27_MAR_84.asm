
FUN_0160_0002:
  0160:0002  PUSH BP
  0160:0003  MOV BP,SP
  0160:0005  SUB SP,0x6
  0160:0008  LES BX,[BP + 0x8]
  0160:000b  LES AX,ES:[BX + 0x60]
  0160:000f  MOV word ptr [BP + -0x4],AX
  0160:0012  MOV word ptr [BP + -0x2],ES
  0160:0015  MOV word ptr [BP + -0x6],0x0
  0160:001a  MOV AX,word ptr [BP + -0x6]
  0160:001d  MOV CX,0x5
  0160:0020  MUL CX
  0160:0022  MOV SI,AX
  0160:0024  LES BX,[BP + -0x4]
  0160:0027  CMP byte ptr ES:[BX + SI],0x3
  0160:002b  JZ 0x0160:003b
  0160:002d  MOV AX,word ptr ES:[BX + SI + 0x3]
  0160:0031  CMP AX,word ptr [BP + 0x6]
  0160:0034  JZ 0x0160:003b
  0160:0036  INC word ptr [BP + -0x6]
  0160:0039  JMP 0x0160:001a
  0160:003b  MOV AX,word ptr [BP + -0x6]
  0160:003e  MOV CX,0x5
  0160:0041  MUL CX
  0160:0043  MOV SI,AX
  0160:0045  LES BX,[BP + -0x4]
  0160:0048  CMP byte ptr ES:[BX + SI],0x3
  0160:004c  JNZ 0x0160:0053
  0160:004e  MOV word ptr [BP + -0x6],0xffff
  0160:0053  MOV AX,word ptr [BP + -0x6]
  0160:0056  MOV SP,BP
  0160:0058  POP BP
  0160:0059  RET 0x8

FUN_0160_005c:
  0160:005c  PUSH BP
  0160:005d  MOV BP,SP
  0160:005f  PUSH CX
  0160:0060  PUSH CX
  0160:0061  LES BX,[BP + 0x8]
  0160:0064  PUSH ES
  0160:0065  PUSH BX
  0160:0066  LES BX,[BP + 0x4]
  0160:0069  PUSH ES
  0160:006a  PUSH BX
  0160:006b  CALL 0x0160:0002
  0160:006e  MOV word ptr [BP + -0x2],AX
  0160:0071  LES AX,[BP + 0x8]
  0160:0074  PUSH ES
  0160:0075  PUSH AX
  0160:0076  MOV BX,AX
  0160:0078  LES DI,ES:[BX + 0x140]
  0160:007d  PUSH ES
  0160:007e  PUSH DI
  0160:007f  CALL 0x0160:0002
  0160:0082  MOV word ptr [BP + -0x4],AX
  0160:0085  CMP word ptr [BP + -0x2],AX
  0160:0088  JNC 0x0160:009c
  0160:008a  LES AX,[BP + 0x4]
  0160:008d  PUSH ES
  0160:008e  LES BX,[BP + 0x8]
  0160:0091  MOV word ptr ES:[BX + 0x140],AX
  0160:0096  POP DX
  0160:0097  MOV word ptr ES:[BX + 0x142],DX
  0160:009c  MOV AX,word ptr [BP + -0x2]
  0160:009f  CMP AX,word ptr [BP + -0x4]
  0160:00a2  JNZ 0x0160:00c5
  0160:00a4  LES BX,[BP + 0x8]
  0160:00a7  MOV AX,word ptr ES:[BX + 0x140]
  0160:00ac  CMP AX,word ptr [BP + 0x4]
  0160:00af  JBE 0x0160:00c5
  0160:00b1  PUSH ES
  0160:00b2  LES AX,[BP + 0x4]
  0160:00b5  PUSH ES
  0160:00b6  MOV ES,word ptr [BP + -0x6]
  0160:00b9  MOV word ptr ES:[BX + 0x140],AX
  0160:00be  POP DX
  0160:00bf  MOV word ptr ES:[BX + 0x142],DX
  0160:00c4  POP CX
  0160:00c5  MOV SP,BP
  0160:00c7  POP BP
  0160:00c8  RET 0x8

DEFR05_27_MAR_84_00cb:
  0160:00cb  PUSH DS
  0160:00cc  MOV DS,word ptr CS:[0x0]
  0160:00d1  PUSH BP
  0160:00d2  MOV BP,SP
  0160:00d4  SUB SP,0x1e
  0160:00d7  LES BX,[BP + 0x10]
  0160:00da  LES BX,ES:[BX + 0x2]
  0160:00de  MOV word ptr [BP + -0x4],BX
  0160:00e1  MOV word ptr [BP + -0x2],ES
  0160:00e4  MOV byte ptr ES:[BX + 0x5],0xff
  0160:00e9  LES BX,[BP + 0x10]
  0160:00ec  LES AX,ES:[BX + 0x60]
  0160:00f0  MOV word ptr [BP + -0x8],AX
  0160:00f3  MOV word ptr [BP + -0x6],ES
  0160:00f6  MOV word ptr [BP + -0x1a],0x0
  0160:00fb  MOV AX,word ptr [BP + -0x1a]
  0160:00fe  MOV CX,0x5
  0160:0101  MUL CX
  0160:0103  MOV SI,AX
  0160:0105  LES BX,[BP + -0x8]
  0160:0108  CMP byte ptr ES:[BX + SI],0x3
  0160:010c  JZ 0x0160:0139
  0160:010e  LES AX,ES:[BX + SI + 0x1]
  0160:0112  PUSH ES
  0160:0113  LES DX,[BP + 0xc]
  0160:0116  MOV DI,ES
  0160:0118  POP SI
  0160:0119  MOV CL,0x4
  0160:011b  MOV BX,AX
  0160:011d  SHR BX,CL
  0160:011f  ADD SI,BX
  0160:0121  MOV BX,DX
  0160:0123  SHR BX,CL
  0160:0125  ADD DI,BX
  0160:0127  CMP SI,DI
  0160:0129  JNZ 0x0160:0132
  0160:012b  AND AL,0xf
  0160:012d  AND DL,0xf
  0160:0130  CMP AL,DL
  0160:0132  JZ 0x0160:0139
  0160:0134  INC word ptr [BP + -0x1a]
  0160:0137  JMP 0x0160:00fb
  0160:0139  MOV AX,word ptr [BP + -0x1a]
  0160:013c  MOV CX,0x5
  0160:013f  MUL CX
  0160:0141  MOV SI,AX
  0160:0143  LES BX,[BP + -0x8]
  0160:0146  CMP byte ptr ES:[BX + SI],0x3
  0160:014a  JZ 0x0160:0154
  0160:014c  MOV AX,word ptr [BP + 0xe]
  0160:014f  CMP AX,word ptr [BP + 0xa]
  0160:0152  JZ 0x0160:015a
  0160:0154  MOV AX,0xfe9b
  0160:0157  JMP 0x0160:02d8
  0160:015a  MOV AX,word ptr [BP + 0xc]
  0160:015d  LES BX,[BP + 0xc]
  0160:0160  ADD AX,word ptr ES:[BX + 0x1]
  0160:0164  MOV CX,word ptr [BP + 0xe]
  0160:0167  MOV word ptr [BP + -0x18],AX
  0160:016a  MOV word ptr [BP + -0x16],CX
  0160:016d  MOV AX,word ptr ES:[BX + 0x5]
  0160:0171  MOV CX,word ptr [BP + -0x18]
  0160:0174  ADD AX,CX
  0160:0176  MOV DX,word ptr [BP + -0x16]
  0160:0179  MOV word ptr [BP + -0x14],AX
  0160:017c  MOV word ptr [BP + -0x12],DX
  0160:017f  MOV AX,word ptr [BP + 0x8]
  0160:0182  CMP AX,word ptr [BP + -0x14]
  0160:0185  JC 0x0160:018a
  0160:0187  JMP 0x0160:0281
  0160:018a  CMP AX,CX
  0160:018c  JNC 0x0160:0191
  0160:018e  JMP 0x0160:0281
  0160:0191  LES BX,[BP + 0xc]
  0160:0194  MOV word ptr ES:[BX + 0x7],0x0
  0160:019a  LES BX,[BP + 0x8]
  0160:019d  MOV AX,word ptr ES:[BX + 0x6]
  0160:01a1  MOV word ptr [BP + -0x1c],AX
  0160:01a4  MOV AX,word ptr [BP + 0x8]
  0160:01a7  ADD AX,word ptr ES:[BX + 0x6]
  0160:01ab  MOV CX,word ptr [BP + 0xa]
  0160:01ae  MOV word ptr [BP + -0xc],AX
  0160:01b1  MOV word ptr [BP + -0xa],CX
  0160:01b4  MOV DX,word ptr [BP + -0xc]
  0160:01b7  CMP DX,word ptr [BP + -0x14]
  0160:01ba  JNC 0x0160:01d4
  0160:01bc  MOV SI,AX
  0160:01be  MOV CX,ES
  0160:01c0  CMP byte ptr ES:[SI + 0x5],0x0
  0160:01c5  JNZ 0x0160:01d4
  0160:01c7  MOV BX,AX
  0160:01c9  MOV AX,word ptr ES:[BX + 0x6]
  0160:01cd  LES BX,[BP + 0x8]
  0160:01d0  ADD word ptr ES:[BX + 0x6],AX
  0160:01d4  LES BX,[BP + 0x10]
  0160:01d7  PUSH ES
  0160:01d8  PUSH BX
  0160:01d9  LES BX,[BP + 0x8]
  0160:01dc  PUSH ES
  0160:01dd  PUSH BX
  0160:01de  CALL 0x0160:005c
  0160:01e1  LES BX,[BP + 0x8]
  0160:01e4  MOV byte ptr ES:[BX + 0x5],0x0
  0160:01e9  LES BX,[BP + 0x8]
  0160:01ec  MOV AX,word ptr ES:[BX + 0x6]
  0160:01f0  MOV word ptr ES:[BX + 0x1],AX
  0160:01f4  LES AX,[BP + 0x8]
  0160:01f7  PUSH ES
  0160:01f8  LES DX,[BP + -0x18]
  0160:01fb  MOV DI,ES
  0160:01fd  POP SI
  0160:01fe  MOV CL,0x4
  0160:0200  MOV BX,AX
  0160:0202  SHR BX,CL
  0160:0204  ADD SI,BX
  0160:0206  MOV BX,DX
  0160:0208  SHR BX,CL
  0160:020a  ADD DI,BX
  0160:020c  CMP SI,DI
  0160:020e  JNZ 0x0160:0217
  0160:0210  AND AL,0xf
  0160:0212  AND DL,0xf
  0160:0215  CMP AL,DL
  0160:0217  JNZ 0x0160:021c
  0160:0219  JMP 0x0160:02b5
  0160:021c  LES AX,[BP + -0x18]
  0160:021f  MOV word ptr [BP + -0xc],AX
  0160:0222  MOV word ptr [BP + -0xa],ES
  0160:0225  LES AX,[BP + 0x8]
  0160:0228  PUSH ES
  0160:0229  LES DX,[BP + -0xc]
  0160:022c  MOV DI,ES
  0160:022e  POP SI
  0160:022f  MOV CL,0x4
  0160:0231  MOV BX,AX
  0160:0233  SHR BX,CL
  0160:0235  ADD SI,BX
  0160:0237  MOV BX,DX
  0160:0239  SHR BX,CL
  0160:023b  ADD DI,BX
  0160:023d  CMP SI,DI
  0160:023f  JNZ 0x0160:0248
  0160:0241  AND AL,0xf
  0160:0243  AND DL,0xf
  0160:0246  CMP AL,DL
  0160:0248  JZ 0x0160:0279
  0160:024a  MOV AX,word ptr [BP + -0xc]
  0160:024d  CMP AX,word ptr [BP + -0x14]
  0160:0250  JNC 0x0160:0279
  0160:0252  LES AX,[BP + -0xc]
  0160:0255  MOV word ptr [BP + -0x10],AX
  0160:0258  MOV word ptr [BP + -0xe],ES
  0160:025b  MOV BX,AX
  0160:025d  CMP word ptr ES:[BX + 0x6],0x0
  0160:0262  JZ 0x0160:0281
  0160:0264  MOV AX,word ptr [BP + -0x10]
  0160:0267  LES BX,[BP + -0x10]
  0160:026a  ADD AX,word ptr ES:[BX + 0x6]
  0160:026e  MOV CX,word ptr [BP + -0xe]
  0160:0271  MOV word ptr [BP + -0xc],AX
  0160:0274  MOV word ptr [BP + -0xa],CX
  0160:0277  JMP 0x0160:0225
  0160:0279  MOV AX,word ptr [BP + -0xc]
  0160:027c  CMP AX,word ptr [BP + -0x14]
  0160:027f  JC 0x0160:0286
  0160:0281  MOV AX,0xfe9c
  0160:0284  JMP 0x0160:02d8
  0160:0286  LES BX,[BP + -0x10]
  0160:0289  CMP byte ptr ES:[BX + 0x5],0x0
  0160:028e  JNZ 0x0160:02b5
  0160:0290  PUSH ES
  0160:0291  LES SI,[BP + 0x8]
  0160:0294  MOV AX,word ptr ES:[SI + 0x6]
  0160:0298  POP ES
  0160:0299  ADD word ptr ES:[BX + 0x6],AX
  0160:029d  LES BX,[BP + -0x10]
  0160:02a0  MOV AX,word ptr ES:[BX + 0x6]
  0160:02a4  MOV word ptr ES:[BX + 0x1],AX
  0160:02a8  LES BX,[BP + 0x10]
  0160:02ab  PUSH ES
  0160:02ac  PUSH BX
  0160:02ad  LES BX,[BP + -0x10]
  0160:02b0  PUSH ES
  0160:02b1  PUSH BX
  0160:02b2  CALL 0x0160:005c
  0160:02b5  LES BX,[BP + 0xc]
  0160:02b8  MOV AX,word ptr [BP + -0x1c]
  0160:02bb  ADD word ptr ES:[BX + 0x9],AX
  0160:02bf  LES BX,[BP + 0xc]
  0160:02c2  DEC word ptr ES:[BX + 0xb]
  0160:02c6  LES BX,[BP + 0x10]
  0160:02c9  PUSH ES
  0160:02ca  PUSH BX
  0160:02cb  LES BX,[BP + 0x8]
  0160:02ce  PUSH ES
  0160:02cf  PUSH BX
  0160:02d0  CALLF 0x0031:051c
  0160:02d5  MOV word ptr [BP + -0x1e],AX
  0160:02d8  MOV SP,BP
  0160:02da  POP BP
  0160:02db  POP DS
  0160:02dc  RETF 0xc
