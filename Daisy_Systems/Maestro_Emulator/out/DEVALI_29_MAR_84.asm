
FUN_00a3_0002:
  00a3:0002  PUSH BP
  00a3:0003  MOV BP,SP
  00a3:0005  LES BX,[BP + 0xa]
  00a3:0008  PUSH ES
  00a3:0009  PUSH BX
  00a3:000a  LES BX,[BP + 0x6]
  00a3:000d  LES BX,ES:[BX + 0xa]
  00a3:0011  PUSH ES
  00a3:0012  PUSH BX
  00a3:0013  LES BX,[BP + 0x6]
  00a3:0016  LES BX,ES:[BX + 0xe]
  00a3:001a  PUSH ES
  00a3:001b  PUSH BX
  00a3:001c  CALLF 0x009f:011b
  00a3:0021  MOV [0x6],AX
  00a3:0024  CMP AX,-0x1
  00a3:0027  JG 0x00a3:0034
  00a3:0029  LES BX,[BP + 0xa]
  00a3:002c  PUSH ES
  00a3:002d  PUSH BX
  00a3:002e  PUSH AX
  00a3:002f  CALLF 0x0182:0002
  00a3:0034  LES BX,[BP + 0xa]
  00a3:0037  PUSH ES
  00a3:0038  PUSH BX
  00a3:0039  LES BX,[BP + 0x6]
  00a3:003c  PUSH ES
  00a3:003d  PUSH BX
  00a3:003e  CALL 0x00a3:135b
  00a3:0041  MOV [0x6],AX
  00a3:0044  LES BX,[BP + 0x6]
  00a3:0047  CMP byte ptr ES:[BX + 0x1a],0xff
  00a3:004c  JNZ 0x00a3:0065
  00a3:004e  LES BX,[BP + 0xa]
  00a3:0051  PUSH ES
  00a3:0052  PUSH BX
  00a3:0053  LES BX,[BP + 0x6]
  00a3:0056  LES BX,ES:[BX + 0x2]
  00a3:005a  PUSH ES
  00a3:005b  PUSH BX
  00a3:005c  MOV AX,0x0
  00a3:005f  PUSH AX
  00a3:0060  CALLF 0x0100:0002
  00a3:0065  MOV AX,[0x6]
  00a3:0068  POP BP
  00a3:0069  RET 0xa

FUN_00a3_006c:
  00a3:006c  PUSH BP
  00a3:006d  MOV BP,SP
  00a3:006f  LES BX,[BP + 0x8]
  00a3:0072  LES AX,ES:[BX + 0x2]
  00a3:0076  MOV [0x8],AX
  00a3:0079  MOV word ptr [0xa],ES
  00a3:007d  LES BX,[BP + 0x4]
  00a3:0080  MOV AX,word ptr ES:[BX]
  00a3:0083  TEST AX,0x8
  00a3:0086  JNZ 0x00a3:008d
  00a3:0088  TEST AX,0x10
  00a3:008b  JZ 0x00a3:00a5
  00a3:008d  LES BX,[BP + 0x8]
  00a3:0090  PUSH ES
  00a3:0091  PUSH BX
  00a3:0092  LES BX,[BP + 0x4]
  00a3:0095  PUSH ES
  00a3:0096  PUSH BX
  00a3:0097  CALL 0x00a3:122e
  00a3:009a  MOV [0x90],AX
  00a3:009d  CMP AX,-0x1
  00a3:00a0  JG 0x00a3:00b5
  00a3:00a2  JMP 0x00a3:02ca
  00a3:00a5  MOV AX,0x0
  00a3:00a8  MOV DX,AX
  00a3:00aa  LES BX,[BP + 0x4]
  00a3:00ad  MOV word ptr ES:[BX + 0x12],AX
  00a3:00b1  MOV word ptr ES:[BX + 0x14],DX
  00a3:00b5  MOV word ptr [0x8e],0x2
  00a3:00bb  MOV word ptr [0xc],0x28
  00a3:00c1  LES BX,[BP + 0x4]
  00a3:00c4  TEST word ptr ES:[BX],0x1
  00a3:00c9  JNZ 0x00a3:00ce
  00a3:00cb  JMP 0x00a3:0167
  00a3:00ce  LES BX,ES:[BX + 0x12]
  00a3:00d2  PUSH ES
  00a3:00d3  PUSH BX
  00a3:00d4  LES BX,[BP + 0x8]
  00a3:00d7  PUSH ES
  00a3:00d8  PUSH BX
  00a3:00d9  MOV AX,0xc
  00a3:00dc  PUSH DS
  00a3:00dd  PUSH AX
  00a3:00de  MOV AX,0xe
  00a3:00e1  PUSH DS
  00a3:00e2  PUSH AX
  00a3:00e3  CALLF 0x009d:0242
  00a3:00e8  MOV [0x90],AX
  00a3:00eb  CMP word ptr [0x8e],AX
  00a3:00ef  JLE 0x00a3:00f4
  00a3:00f1  MOV [0x8e],AX
  00a3:00f4  LES BX,[BP + 0x4]
  00a3:00f7  LES BX,ES:[BX + 0x12]
  00a3:00fb  PUSH ES
  00a3:00fc  PUSH BX
  00a3:00fd  LES BX,[BP + 0x8]
  00a3:0100  PUSH ES
  00a3:0101  PUSH BX
  00a3:0102  MOV AX,0xc
  00a3:0105  PUSH DS
  00a3:0106  PUSH AX
  00a3:0107  CALLF 0x009b:0179
  00a3:010c  MOV [0x90],AX
  00a3:010f  CMP word ptr [0x8e],AX
  00a3:0113  JLE 0x00a3:0118
  00a3:0115  MOV [0x8e],AX
  00a3:0118  LES BX,[BP + 0x4]
  00a3:011b  LES BX,ES:[BX + 0x12]
  00a3:011f  PUSH ES
  00a3:0120  PUSH BX
  00a3:0121  LES BX,[BP + 0x8]
  00a3:0124  PUSH ES
  00a3:0125  PUSH BX
  00a3:0126  MOV AX,0xc
  00a3:0129  PUSH DS
  00a3:012a  PUSH AX
  00a3:012b  CALLF 0x009b:027d
  00a3:0130  MOV [0x90],AX
  00a3:0133  CMP word ptr [0x8e],AX
  00a3:0137  JLE 0x00a3:013c
  00a3:0139  MOV [0x8e],AX
  00a3:013c  LES BX,[BP + 0x4]
  00a3:013f  LES BX,ES:[BX + 0x12]
  00a3:0143  PUSH ES
  00a3:0144  PUSH BX
  00a3:0145  LES BX,[BP + 0x8]
  00a3:0148  PUSH ES
  00a3:0149  PUSH BX
  00a3:014a  MOV AX,0xc
  00a3:014d  PUSH DS
  00a3:014e  PUSH AX
  00a3:014f  MOV AX,0x0
  00a3:0152  MOV DX,AX
  00a3:0154  PUSH DX
  00a3:0155  PUSH AX
  00a3:0156  CALLF 0x009b:05b1
  00a3:015b  MOV [0x90],AX
  00a3:015e  CMP word ptr [0x8e],AX
  00a3:0162  JLE 0x00a3:0167
  00a3:0164  MOV [0x8e],AX
  00a3:0167  LES BX,[BP + 0x4]
  00a3:016a  TEST word ptr ES:[BX],0x4
  00a3:016f  JNZ 0x00a3:0174
  00a3:0171  JMP 0x00a3:021c
  00a3:0174  CMP word ptr [0x8e],-0x3
  00a3:0179  JG 0x00a3:017e
  00a3:017b  JMP 0x00a3:021c
  00a3:017e  LES BX,[BP + 0x8]
  00a3:0181  PUSH ES
  00a3:0182  PUSH BX
  00a3:0183  LES BX,[BP + 0x4]
  00a3:0186  LEA AX,[BX + 0xa]
  00a3:0189  PUSH ES
  00a3:018a  PUSH AX
  00a3:018b  LES BX,[BP + 0x4]
  00a3:018e  LEA AX,[BX + 0xe]
  00a3:0191  PUSH ES
  00a3:0192  PUSH AX
  00a3:0193  CALLF 0x009f:0002
  00a3:0198  MOV [0x90],AX
  00a3:019b  CMP AX,-0x1
  00a3:019e  JG 0x00a3:01a3
  00a3:01a0  JMP 0x00a3:02ca
  00a3:01a3  LES BX,[BP + 0x4]
  00a3:01a6  LES BX,ES:[BX + 0x12]
  00a3:01aa  PUSH ES
  00a3:01ab  PUSH BX
  00a3:01ac  LES BX,[BP + 0x8]
  00a3:01af  PUSH ES
  00a3:01b0  PUSH BX
  00a3:01b1  LES BX,[BP + 0x4]
  00a3:01b4  LES BX,ES:[BX + 0xe]
  00a3:01b8  PUSH ES
  00a3:01b9  PUSH BX
  00a3:01ba  MOV AX,0xc
  00a3:01bd  PUSH DS
  00a3:01be  PUSH AX
  00a3:01bf  CALLF 0x009f:0166
  00a3:01c4  MOV [0x90],AX
  00a3:01c7  CMP word ptr [0x8e],AX
  00a3:01cb  JLE 0x00a3:01d0
  00a3:01cd  MOV [0x8e],AX
  00a3:01d0  LES BX,[BP + 0x4]
  00a3:01d3  LES BX,ES:[BX + 0x12]
  00a3:01d7  PUSH ES
  00a3:01d8  PUSH BX
  00a3:01d9  LES BX,[BP + 0x8]
  00a3:01dc  PUSH ES
  00a3:01dd  PUSH BX
  00a3:01de  LES BX,[BP + 0x4]
  00a3:01e1  LES BX,ES:[BX + 0xa]
  00a3:01e5  PUSH ES
  00a3:01e6  PUSH BX
  00a3:01e7  LES BX,[BP + 0x4]
  00a3:01ea  LES BX,ES:[BX + 0xe]
  00a3:01ee  PUSH ES
  00a3:01ef  PUSH BX
  00a3:01f0  MOV AX,0xc
  00a3:01f3  PUSH DS
  00a3:01f4  PUSH AX
  00a3:01f5  CALLF 0x009f:0226
  00a3:01fa  MOV [0x90],AX
  00a3:01fd  LES BX,[BP + 0x8]
  00a3:0200  PUSH ES
  00a3:0201  PUSH BX
  00a3:0202  LES BX,[BP + 0x4]
  00a3:0205  LES BX,ES:[BX + 0xa]
  00a3:0209  PUSH ES
  00a3:020a  PUSH BX
  00a3:020b  LES BX,[BP + 0x4]
  00a3:020e  LES BX,ES:[BX + 0xe]
  00a3:0212  PUSH ES
  00a3:0213  PUSH BX
  00a3:0214  CALLF 0x009f:011b
  00a3:0219  MOV [0x90],AX
  00a3:021c  MOV AX,0x28
  00a3:021f  SUB AX,word ptr [0xc]
  00a3:0223  MOV [0xc],AX
  00a3:0226  JNZ 0x00a3:0242
  00a3:0228  LES BX,[0x8]
  00a3:022c  LES BX,ES:[BX + 0x6a]
  00a3:0230  PUSH ES
  00a3:0231  PUSH BX
  00a3:0232  MOV AX,0x1ef
  00a3:0235  PUSH DS
  00a3:0236  PUSH AX
  00a3:0237  MOV AX,0x16
  00a3:023a  PUSH AX
  00a3:023b  CALLF 0x00e8:015b
  00a3:0240  JMP 0x00a3:029c
  00a3:0242  CMP word ptr [0xc],0x28
  00a3:0247  JNZ 0x00a3:026c
  00a3:0249  MOV byte ptr [0x1ae],0x2
  00a3:024e  MOV AX,0xc
  00a3:0251  MOV [0x1af],AX
  00a3:0254  MOV word ptr [0x1b1],DS
  00a3:0258  LES BX,[0x8]
  00a3:025c  LES BX,ES:[BX + 0x6a]
  00a3:0260  PUSH ES
  00a3:0261  PUSH BX
  00a3:0262  MOV AX,0x205
  00a3:0265  PUSH DS
  00a3:0266  PUSH AX
  00a3:0267  MOV AX,0x23
  00a3:026a  JMP 0x00a3:028d
  00a3:026c  MOV byte ptr [0x1ae],0x2
  00a3:0271  MOV AX,0xc
  00a3:0274  MOV [0x1af],AX
  00a3:0277  MOV word ptr [0x1b1],DS
  00a3:027b  LES BX,[0x8]
  00a3:027f  LES BX,ES:[BX + 0x6a]
  00a3:0283  PUSH ES
  00a3:0284  PUSH BX
  00a3:0285  MOV AX,0x228
  00a3:0288  PUSH DS
  00a3:0289  PUSH AX
  00a3:028a  MOV AX,0x21
  00a3:028d  PUSH AX
  00a3:028e  MOV AX,0x1
  00a3:0291  PUSH AX
  00a3:0292  MOV AX,0x1ae
  00a3:0295  PUSH DS
  00a3:0296  PUSH AX
  00a3:0297  CALLF 0x00e8:08ca
  00a3:029c  MOV [0x90],AX
  00a3:029f  LES BX,[BP + 0x4]
  00a3:02a2  TEST word ptr ES:[BX],0x10
  00a3:02a7  JZ 0x00a3:02ba
  00a3:02a9  LES BX,ES:[BX + 0x12]
  00a3:02ad  PUSH ES
  00a3:02ae  PUSH BX
  00a3:02af  MOV AX,0xe
  00a3:02b2  PUSH DS
  00a3:02b3  PUSH AX
  00a3:02b4  CALL 0x00a3:02ce
  00a3:02b7  MOV [0x90],AX
  00a3:02ba  CMP word ptr [0x8e],-0x1
  00a3:02bf  JG 0x00a3:02c7
  00a3:02c1  MOV word ptr [0x8e],0xfe4c
  00a3:02c7  MOV AX,[0x8e]
  00a3:02ca  POP BP
  00a3:02cb  RET 0x8

FUN_00a3_02ce:
  00a3:02ce  POP CX
  00a3:02cf  POP word ptr [0x92]
  00a3:02d3  POP word ptr [0x94]
  00a3:02d7  POP word ptr [0x96]
  00a3:02db  POP word ptr [0x98]
  00a3:02df  PUSH CX
  00a3:02e0  PUSH BP
  00a3:02e1  MOV BP,SP
  00a3:02e3  MOV AX,0x0
  00a3:02e6  MOV [0xa4],AX
  00a3:02e9  MOV DX,0x0
  00a3:02ec  MOV [0x9e],AX
  00a3:02ef  MOV word ptr [0xa0],DX
  00a3:02f3  MOV byte ptr [0x1e1],0x1
  00a3:02f8  MOV AL,[0x1e1]
  00a3:02fb  CMP AL,0x8
  00a3:02fd  JA 0x00a3:0332
  00a3:02ff  MOV AH,0x0
  00a3:0301  SHL AX,0x1
  00a3:0303  LES BX,[0x92]
  00a3:0307  MOV SI,AX
  00a3:0309  MOV AX,word ptr ES:[BX + SI + 0x8]
  00a3:030d  ADD word ptr [0xa4],AX
  00a3:0311  MOV AL,[0x1e1]
  00a3:0314  MOV AH,0x0
  00a3:0316  SHL AX,0x1
  00a3:0318  SHL AX,0x1
  00a3:031a  MOV SI,AX
  00a3:031c  MOV AX,word ptr ES:[BX + SI + 0x1a]
  00a3:0320  MOV DX,word ptr ES:[BX + SI + 0x1c]
  00a3:0324  ADD word ptr [0x9e],AX
  00a3:0328  ADC word ptr [0xa0],DX
  00a3:032c  INC byte ptr [0x1e1]
  00a3:0330  JNZ 0x00a3:02f8
  00a3:0332  MOV AX,0x0
  00a3:0335  MOV [0xa2],AX
  00a3:0338  MOV DX,0x0
  00a3:033b  MOV [0x9a],AX
  00a3:033e  MOV word ptr [0x9c],DX
  00a3:0342  MOV byte ptr [0x1e1],0x1
  00a3:0347  MOV AL,[0x1e1]
  00a3:034a  CMP AL,0xa
  00a3:034c  JA 0x00a3:0381
  00a3:034e  MOV AH,0x0
  00a3:0350  SHL AX,0x1
  00a3:0352  LES BX,[0x92]
  00a3:0356  MOV SI,AX
  00a3:0358  MOV AX,word ptr ES:[BX + SI + 0x3e]
  00a3:035c  ADD word ptr [0xa2],AX
  00a3:0360  MOV AL,[0x1e1]
  00a3:0363  MOV AH,0x0
  00a3:0365  SHL AX,0x1
  00a3:0367  SHL AX,0x1
  00a3:0369  MOV SI,AX
  00a3:036b  MOV AX,word ptr ES:[BX + SI + 0x54]
  00a3:036f  MOV DX,word ptr ES:[BX + SI + 0x56]
  00a3:0373  ADD word ptr [0x9a],AX
  00a3:0377  ADC word ptr [0x9c],DX
  00a3:037b  INC byte ptr [0x1e1]
  00a3:037f  JNZ 0x00a3:0347
  00a3:0381  MOV byte ptr [0x1b3],0x2
  00a3:0386  LES BX,[0x92]
  00a3:038a  LEA AX,[BX + 0x2]
  00a3:038d  MOV [0x1b4],AX
  00a3:0390  MOV word ptr [0x1b6],ES
  00a3:0394  LES BX,[0x96]
  00a3:0398  PUSH ES
  00a3:0399  PUSH BX
  00a3:039a  MOV AX,0x26b
  00a3:039d  PUSH DS
  00a3:039e  PUSH AX
  00a3:039f  MOV AX,0x30
  00a3:03a2  PUSH AX
  00a3:03a3  MOV AX,0x1
  00a3:03a6  PUSH AX
  00a3:03a7  MOV AX,0x1b3
  00a3:03aa  PUSH DS
  00a3:03ab  PUSH AX
  00a3:03ac  CALLF 0x00e8:0922
  00a3:03b1  MOV [0xd2],AX
  00a3:03b4  LES BX,[0x92]
  00a3:03b8  CMP word ptr ES:[BX + 0x2],0x0
  00a3:03bd  JNZ 0x00a3:03c2
  00a3:03bf  JMP 0x00a3:062d
  00a3:03c2  LES BX,[0x92]
  00a3:03c6  MOV AX,word ptr ES:[BX + 0x1a]
  00a3:03ca  MOV DX,word ptr ES:[BX + 0x1c]
  00a3:03ce  MOV [0xb2],AX
  00a3:03d1  MOV word ptr [0xb4],DX
  00a3:03d5  MOV AX,word ptr ES:[BX + 0x2]
  00a3:03d9  MOV CX,0xe
  00a3:03dc  MUL CX
  00a3:03de  MOV DX,0x0
  00a3:03e1  ADD AX,word ptr [0x9e]
  00a3:03e5  ADC DX,word ptr [0xa0]
  00a3:03e9  MOV [0xb6],AX
  00a3:03ec  MOV word ptr [0xb8],DX
  00a3:03f0  MOV CX,word ptr ES:[BX]
  00a3:03f3  MOV DI,0x0
  00a3:03f6  ADD CX,word ptr ES:[BX + 0x54]
  00a3:03fa  ADC DI,word ptr ES:[BX + 0x56]
  00a3:03fe  MOV word ptr [0xba],CX
  00a3:0402  MOV word ptr [0xbc],DI
  00a3:0406  SUB AX,CX
  00a3:0408  SBB DX,DI
  00a3:040a  MOV [0xc2],AX
  00a3:040d  MOV word ptr [0xc4],DX
  00a3:0411  ADD CX,word ptr [0xb2]
  00a3:0415  ADC DI,word ptr [0xb4]
  00a3:0419  MOV word ptr [0xbe],CX
  00a3:041d  MOV word ptr [0xc0],DI
  00a3:0421  MOV CX,0x64
  00a3:0424  MOV SI,0x0
  00a3:0427  MOV DI,SI
  00a3:0429  CALLF 0x01fc:0050
  00a3:042e  LES BX,[0x92]
  00a3:0432  MOV CX,word ptr ES:[BX + 0x4]
  00a3:0436  MOV DI,word ptr ES:[BX + 0x6]
  00a3:043a  PUSH CX
  00a3:043b  PUSH DI
  00a3:043c  CALLF 0x01fc:0000
  00a3:0441  MOV [0xd0],AX
  00a3:0444  MOV AX,[0xbe]
  00a3:0447  MOV DX,word ptr [0xc0]
  00a3:044b  MOV CX,0x64
  00a3:044e  MOV DI,0x0
  00a3:0451  CALLF 0x01fc:0050
  00a3:0456  POP DI
  00a3:0457  POP CX
  00a3:0458  CALLF 0x01fc:0000
  00a3:045d  MOV [0xce],AX
  00a3:0460  MOV byte ptr [0x1b3],0x4
  00a3:0465  LES BX,[0x92]
  00a3:0469  LEA AX,[BX + 0x4]
  00a3:046c  MOV [0x1b4],AX
  00a3:046f  MOV word ptr [0x1b6],ES
  00a3:0473  MOV AL,0x2
  00a3:0475  MOV [0x1b8],AL
  00a3:0478  MOV CX,0xd0
  00a3:047b  MOV word ptr [0x1b9],CX
  00a3:047f  MOV word ptr [0x1bb],DS
  00a3:0483  MOV [0x1bd],AL
  00a3:0486  MOV AX,0xce
  00a3:0489  MOV [0x1be],AX
  00a3:048c  MOV word ptr [0x1c0],DS
  00a3:0490  LES BX,[0x96]
  00a3:0494  PUSH ES
  00a3:0495  PUSH BX
  00a3:0496  MOV AX,0x29b
  00a3:0499  PUSH DS
  00a3:049a  PUSH AX
  00a3:049b  MOV AX,0x45
  00a3:049e  PUSH AX
  00a3:049f  MOV AX,0x3
  00a3:04a2  PUSH AX
  00a3:04a3  MOV AX,0x1b3
  00a3:04a6  PUSH DS
  00a3:04a7  PUSH AX
  00a3:04a8  CALLF 0x00e8:0922
  00a3:04ad  MOV [0xd2],AX
  00a3:04b0  MOV AX,[0xa4]
  00a3:04b3  MOV CX,0x12
  00a3:04b6  MUL CX
  00a3:04b8  PUSH AX
  00a3:04b9  MOV AX,[0xa2]
  00a3:04bc  MOV CX,0xe
  00a3:04bf  MUL CX
  00a3:04c1  POP DX
  00a3:04c2  ADD DX,AX
  00a3:04c4  MOV AX,CX
  00a3:04c6  LES BX,[0x92]
  00a3:04ca  PUSH DX
  00a3:04cb  MUL word ptr ES:[BX + 0x2]
  00a3:04cf  POP CX
  00a3:04d0  ADD AX,CX
  00a3:04d2  MOV DX,0x0
  00a3:04d5  MOV [0xc6],AX
  00a3:04d8  MOV word ptr [0xc8],DX
  00a3:04dc  MOV CX,word ptr [0xc2]
  00a3:04e0  MOV DI,word ptr [0xc4]
  00a3:04e4  SUB CX,AX
  00a3:04e6  SBB DI,DX
  00a3:04e8  MOV word ptr [0xca],CX
  00a3:04ec  MOV word ptr [0xcc],DI
  00a3:04f0  MOV CX,0x64
  00a3:04f3  MOV SI,0x0
  00a3:04f6  MOV DI,SI
  00a3:04f8  CALLF 0x01fc:0050
  00a3:04fd  MOV CX,word ptr [0xc2]
  00a3:0501  MOV DI,word ptr [0xc4]
  00a3:0505  CALLF 0x01fc:0000
  00a3:050a  MOV [0xc6],AX
  00a3:050d  MOV word ptr [0xc8],DX
  00a3:0511  MOV AX,[0xca]
  00a3:0514  MOV DX,word ptr [0xcc]
  00a3:0518  MOV CX,0x64
  00a3:051b  MOV DI,0x0
  00a3:051e  CALLF 0x01fc:0050
  00a3:0523  MOV CX,word ptr [0xc2]
  00a3:0527  MOV DI,word ptr [0xc4]
  00a3:052b  CALLF 0x01fc:0000
  00a3:0530  MOV [0xca],AX
  00a3:0533  MOV word ptr [0xcc],DX
  00a3:0537  MOV AL,0x4
  00a3:0539  MOV [0x1b3],AL
  00a3:053c  MOV CX,0xc2
  00a3:053f  MOV word ptr [0x1b4],CX
  00a3:0543  MOV word ptr [0x1b6],DS
  00a3:0547  MOV [0x1b8],AL
  00a3:054a  MOV CX,0xc6
  00a3:054d  MOV word ptr [0x1b9],CX
  00a3:0551  MOV word ptr [0x1bb],DS
  00a3:0555  MOV [0x1bd],AL
  00a3:0558  MOV CX,0xca
  00a3:055b  MOV word ptr [0x1be],CX
  00a3:055f  MOV word ptr [0x1c0],DS
  00a3:0563  MOV [0x1c2],AL
  00a3:0566  MOV CX,0xbe
  00a3:0569  MOV word ptr [0x1c3],CX
  00a3:056d  MOV word ptr [0x1c5],DS
  00a3:0571  LES BX,[0x96]
  00a3:0575  PUSH ES
  00a3:0576  PUSH BX
  00a3:0577  MOV CX,0x2e0
  00a3:057a  PUSH DS
  00a3:057b  PUSH CX
  00a3:057c  MOV DI,0x5e
  00a3:057f  PUSH DI
  00a3:0580  MOV AH,0x0
  00a3:0582  PUSH AX
  00a3:0583  MOV AX,0x1b3
  00a3:0586  PUSH DS
  00a3:0587  PUSH AX
  00a3:0588  CALLF 0x00e8:0922
  00a3:058d  MOV [0xd2],AX
  00a3:0590  MOV AX,[0xb2]
  00a3:0593  MOV DX,word ptr [0xb4]
  00a3:0597  ADD AX,word ptr [0xb6]
  00a3:059b  ADC DX,word ptr [0xb8]
  00a3:059f  LES BX,[0x92]
  00a3:05a3  CMP DX,word ptr ES:[BX + 0x6]
  00a3:05a7  JNZ 0x00a3:05ad
  00a3:05a9  CMP AX,word ptr ES:[BX + 0x4]
  00a3:05ad  JNZ 0x00a3:05dc
  00a3:05af  MOV CX,word ptr [0x9e]
  00a3:05b3  MOV DX,word ptr [0xa0]
  00a3:05b7  SUB CX,word ptr [0x9a]
  00a3:05bb  SBB DX,word ptr [0x9c]
  00a3:05bf  MOV AX,[0xa4]
  00a3:05c2  MOV BX,0x12
  00a3:05c5  PUSH DX
  00a3:05c6  MUL BX
  00a3:05c8  MOV DX,0x0
  00a3:05cb  SUB CX,AX
  00a3:05cd  POP DI
  00a3:05ce  SBB DI,DX
  00a3:05d0  CMP DI,word ptr [0xbc]
  00a3:05d4  JNZ 0x00a3:05da
  00a3:05d6  CMP CX,word ptr [0xba]
  00a3:05da  JZ 0x00a3:05f3
  00a3:05dc  LES BX,[0x96]
  00a3:05e0  PUSH ES
  00a3:05e1  PUSH BX
  00a3:05e2  MOV AX,0x249
  00a3:05e5  PUSH DS
  00a3:05e6  PUSH AX
  00a3:05e7  MOV AX,0x22
  00a3:05ea  PUSH AX
  00a3:05eb  CALLF 0x00e8:017f
  00a3:05f0  MOV [0xd2],AX
  00a3:05f3  LES BX,[0x92]
  00a3:05f7  CMP word ptr ES:[BX + 0x14],0x0
  00a3:05fc  JNZ 0x00a3:0603
  00a3:05fe  CALL 0x00a3:0632
  00a3:0601  JMP 0x00a3:062a
  00a3:0603  LES BX,[0x92]
  00a3:0607  CMP word ptr ES:[BX + 0xc],0x0
  00a3:060c  JNZ 0x00a3:061c
  00a3:060e  CMP word ptr ES:[BX + 0x10],0x0
  00a3:0613  JNZ 0x00a3:061c
  00a3:0615  CMP word ptr ES:[BX + 0x12],0x0
  00a3:061a  JZ 0x00a3:0627
  00a3:061c  CALL 0x00a3:0632
  00a3:061f  MOV [0xd2],AX
  00a3:0622  CALL 0x00a3:0bbd
  00a3:0625  JMP 0x00a3:062a
  00a3:0627  CALL 0x00a3:0941
  00a3:062a  MOV [0xd2],AX
  00a3:062d  MOV AX,0x2
  00a3:0630  POP BP
  00a3:0631  RET

FUN_00a3_0632:
  00a3:0632  PUSH BP
  00a3:0633  MOV BP,SP
  00a3:0635  MOV word ptr [0xa8],0x0
  00a3:063b  LES BX,[0x92]
  00a3:063f  LEA AX,[BX + 0x8]
  00a3:0642  MOV [0x1b9],AX
  00a3:0645  MOV word ptr [0x1bb],ES
  00a3:0649  LES BX,[0x92]
  00a3:064d  LEA AX,[BX + 0xa]
  00a3:0650  MOV [0x1be],AX
  00a3:0653  MOV word ptr [0x1c0],ES
  00a3:0657  LES BX,[0x92]
  00a3:065b  LEA AX,[BX + 0xc]
  00a3:065e  MOV [0x1c3],AX
  00a3:0661  MOV word ptr [0x1c5],ES
  00a3:0665  LES BX,[0x92]
  00a3:0669  LEA AX,[BX + 0xe]
  00a3:066c  MOV [0x1c8],AX
  00a3:066f  MOV word ptr [0x1ca],ES
  00a3:0673  LES BX,[0x92]
  00a3:0677  LEA AX,[BX + 0x10]
  00a3:067a  MOV [0x1cd],AX
  00a3:067d  MOV word ptr [0x1cf],ES
  00a3:0681  LES BX,[0x92]
  00a3:0685  LEA AX,[BX + 0x12]
  00a3:0688  MOV [0x1d2],AX
  00a3:068b  MOV word ptr [0x1d4],ES
  00a3:068f  LES BX,[0x92]
  00a3:0693  LEA AX,[BX + 0x16]
  00a3:0696  MOV [0x1d7],AX
  00a3:0699  MOV word ptr [0x1d9],ES
  00a3:069d  LES AX,[0x92]
  00a3:06a1  MOV [0x1dc],AX
  00a3:06a4  MOV word ptr [0x1de],ES
  00a3:06a8  LES BX,[0x96]
  00a3:06ac  PUSH ES
  00a3:06ad  PUSH BX
  00a3:06ae  MOV AX,0x42a
  00a3:06b1  PUSH DS
  00a3:06b2  PUSH AX
  00a3:06b3  MOV AX,0x6a
  00a3:06b6  PUSH AX
  00a3:06b7  CALLF 0x00e8:017f
  00a3:06bc  MOV [0xd2],AX
  00a3:06bf  MOV byte ptr [0x1e1],0x0
  00a3:06c4  MOV AL,[0x1e1]
  00a3:06c7  CMP AL,0x7
  00a3:06c9  JA 0x00a3:06f1
  00a3:06cb  MOV CL,0x5
  00a3:06cd  MUL CL
  00a3:06cf  MOV BX,AX
  00a3:06d1  MOV byte ptr [BX + 0x1b8],0x2
  00a3:06d6  MOV AL,[0x1e1]
  00a3:06d9  MOV AH,0x0
  00a3:06db  SHL AX,0x1
  00a3:06dd  LES BX,[0x92]
  00a3:06e1  MOV SI,AX
  00a3:06e3  MOV AX,word ptr ES:[BX + SI + 0x8]
  00a3:06e7  ADD word ptr [0xa8],AX
  00a3:06eb  INC byte ptr [0x1e1]
  00a3:06ef  JNZ 0x00a3:06c4
  00a3:06f1  MOV AX,0xa8
  00a3:06f4  MOV [0x1b4],AX
  00a3:06f7  MOV word ptr [0x1b6],DS
  00a3:06fb  MOV AL,0x2
  00a3:06fd  MOV [0x1b3],AL
  00a3:0700  MOV [0x1db],AL
  00a3:0703  LES BX,[0x96]
  00a3:0707  PUSH ES
  00a3:0708  PUSH BX
  00a3:0709  MOV AX,0x3a8
  00a3:070c  PUSH DS
  00a3:070d  PUSH AX
  00a3:070e  MOV AX,0x41
  00a3:0711  PUSH AX
  00a3:0712  MOV AX,0x8
  00a3:0715  PUSH AX
  00a3:0716  MOV AX,0x1b3
  00a3:0719  PUSH DS
  00a3:071a  PUSH AX
  00a3:071b  CALLF 0x00e8:0922
  00a3:0720  MOV [0xd2],AX
  00a3:0723  MOV AX,0x0
  00a3:0726  MOV DX,AX
  00a3:0728  MOV [0xae],AX
  00a3:072b  MOV word ptr [0xb0],DX
  00a3:072f  LES BX,[0x92]
  00a3:0733  LEA CX,[BX + 0x1a]
  00a3:0736  MOV word ptr [0x1b9],CX
  00a3:073a  MOV word ptr [0x1bb],ES
  00a3:073e  LES BX,[0x92]
  00a3:0742  LEA CX,[BX + 0x1e]
  00a3:0745  MOV word ptr [0x1be],CX
  00a3:0749  MOV word ptr [0x1c0],ES
  00a3:074d  LES BX,[0x92]
  00a3:0751  LEA CX,[BX + 0x22]
  00a3:0754  MOV word ptr [0x1c3],CX
  00a3:0758  MOV word ptr [0x1c5],ES
  00a3:075c  LES BX,[0x92]
  00a3:0760  LEA CX,[BX + 0x26]
  00a3:0763  MOV word ptr [0x1c8],CX
  00a3:0767  MOV word ptr [0x1ca],ES
  00a3:076b  LES BX,[0x92]
  00a3:076f  LEA CX,[BX + 0x2a]
  00a3:0772  MOV word ptr [0x1cd],CX
  00a3:0776  MOV word ptr [0x1cf],ES
  00a3:077a  LES BX,[0x92]
  00a3:077e  LEA CX,[BX + 0x2e]
  00a3:0781  MOV word ptr [0x1d2],CX
  00a3:0785  MOV word ptr [0x1d4],ES
  00a3:0789  LES BX,[0x92]
  00a3:078d  LEA CX,[BX + 0x36]
  00a3:0790  MOV word ptr [0x1d7],CX
  00a3:0794  MOV word ptr [0x1d9],ES
  00a3:0798  LES CX,[0x92]
  00a3:079c  MOV word ptr [0x1dc],CX
  00a3:07a0  MOV word ptr [0x1de],ES
  00a3:07a4  MOV [0x1e1],AL
  00a3:07a7  MOV AL,[0x1e1]
  00a3:07aa  CMP AL,0x7
  00a3:07ac  JA 0x00a3:07de
  00a3:07ae  MOV CL,0x5
  00a3:07b0  MUL CL
  00a3:07b2  MOV BX,AX
  00a3:07b4  MOV byte ptr [BX + 0x1b8],0x4
  00a3:07b9  MOV AL,[0x1e1]
  00a3:07bc  MOV AH,0x0
  00a3:07be  SHL AX,0x1
  00a3:07c0  SHL AX,0x1
  00a3:07c2  LES BX,[0x92]
  00a3:07c6  MOV SI,AX
  00a3:07c8  MOV AX,word ptr ES:[BX + SI + 0x1a]
  00a3:07cc  MOV DX,word ptr ES:[BX + SI + 0x1c]
  00a3:07d0  ADD word ptr [0xae],AX
  00a3:07d4  ADC word ptr [0xb0],DX
  00a3:07d8  INC byte ptr [0x1e1]
  00a3:07dc  JNZ 0x00a3:07a7
  00a3:07de  MOV AX,0xae
  00a3:07e1  MOV [0x1b4],AX
  00a3:07e4  MOV word ptr [0x1b6],DS
  00a3:07e8  MOV byte ptr [0x1b3],0x4
  00a3:07ed  MOV byte ptr [0x1db],0x2
  00a3:07f2  LES BX,[0x96]
  00a3:07f6  PUSH ES
  00a3:07f7  PUSH BX
  00a3:07f8  MOV AX,0x3e9
  00a3:07fb  PUSH DS
  00a3:07fc  PUSH AX
  00a3:07fd  MOV AX,0x41
  00a3:0800  PUSH AX
  00a3:0801  MOV AX,0x8
  00a3:0804  PUSH AX
  00a3:0805  MOV AX,0x1b3
  00a3:0808  PUSH DS
  00a3:0809  PUSH AX
  00a3:080a  CALLF 0x00e8:0922
  00a3:080f  MOV [0xd2],AX
  00a3:0812  MOV word ptr [0xa6],0x0
  00a3:0818  LES BX,[0x96]
  00a3:081c  PUSH ES
  00a3:081d  PUSH BX
  00a3:081e  MOV AX,0x345
  00a3:0821  PUSH DS
  00a3:0822  PUSH AX
  00a3:0823  MOV AX,0x63
  00a3:0826  PUSH AX
  00a3:0827  CALLF 0x00e8:017f
  00a3:082c  MOV [0xd2],AX
  00a3:082f  MOV byte ptr [0x1e0],0x1
  00a3:0834  MOV AL,[0x1e0]
  00a3:0837  CMP AL,0x7
  00a3:0839  JA 0x00a3:087d
  00a3:083b  DEC AL
  00a3:083d  MOV AH,0x0
  00a3:083f  MOV BX,AX
  00a3:0841  MOV AL,byte ptr [BX + 0x33e]
  00a3:0845  MOV [0x1e1],AL
  00a3:0848  MOV AH,0x0
  00a3:084a  SHL AX,0x1
  00a3:084c  PUSH AX
  00a3:084d  MOV AL,[0x1e0]
  00a3:0850  MOV CL,0x5
  00a3:0852  MUL CL
  00a3:0854  LES BX,[0x92]
  00a3:0858  POP SI
  00a3:0859  LEA CX,[BX + SI + 0x3e]
  00a3:085c  MOV BX,AX
  00a3:085e  MOV word ptr [BX + 0x1b4],CX
  00a3:0862  MOV word ptr [BX + 0x1b6],ES
  00a3:0866  MOV byte ptr [BX + 0x1b3],0x2
  00a3:086b  LES BX,[0x92]
  00a3:086f  MOV AX,word ptr ES:[BX + SI + 0x3e]
  00a3:0873  ADD word ptr [0xa6],AX
  00a3:0877  INC byte ptr [0x1e0]
  00a3:087b  JNZ 0x00a3:0834
  00a3:087d  MOV AX,0xa6
  00a3:0880  MOV [0x1b4],AX
  00a3:0883  MOV word ptr [0x1b6],DS
  00a3:0887  MOV byte ptr [0x1b3],0x2
  00a3:088c  LES BX,[0x96]
  00a3:0890  PUSH ES
  00a3:0891  PUSH BX
  00a3:0892  MOV AX,0x3a8
  00a3:0895  PUSH DS
  00a3:0896  PUSH AX
  00a3:0897  MOV AX,0x41
  00a3:089a  PUSH AX
  00a3:089b  MOV AX,0x8
  00a3:089e  PUSH AX
  00a3:089f  MOV AX,0x1b3
  00a3:08a2  PUSH DS
  00a3:08a3  PUSH AX
  00a3:08a4  CALLF 0x00e8:0922
  00a3:08a9  MOV [0xd2],AX
  00a3:08ac  MOV AX,0x0
  00a3:08af  MOV [0xaa],AX
  00a3:08b2  MOV [0xac],AX
  00a3:08b5  MOV byte ptr [0x1e0],0x1
  00a3:08ba  MOV AL,[0x1e0]
  00a3:08bd  CMP AL,0x7
  00a3:08bf  JA 0x00a3:090d
  00a3:08c1  DEC AL
  00a3:08c3  MOV AH,0x0
  00a3:08c5  MOV BX,AX
  00a3:08c7  MOV AL,byte ptr [BX + 0x33e]
  00a3:08cb  MOV [0x1e1],AL
  00a3:08ce  MOV AH,0x0
  00a3:08d0  SHL AX,0x1
  00a3:08d2  SHL AX,0x1
  00a3:08d4  PUSH AX
  00a3:08d5  MOV AL,[0x1e0]
  00a3:08d8  MOV CL,0x5
  00a3:08da  MUL CL
  00a3:08dc  LES BX,[0x92]
  00a3:08e0  POP SI
  00a3:08e1  LEA CX,[BX + SI + 0x54]
  00a3:08e4  MOV BX,AX
  00a3:08e6  MOV word ptr [BX + 0x1b4],CX
  00a3:08ea  MOV word ptr [BX + 0x1b6],ES
  00a3:08ee  MOV byte ptr [BX + 0x1b3],0x4
  00a3:08f3  LES BX,[0x92]
  00a3:08f7  MOV AX,word ptr ES:[BX + SI + 0x54]
  00a3:08fb  MOV DX,word ptr ES:[BX + SI + 0x56]
  00a3:08ff  ADD word ptr [0xaa],AX
  00a3:0903  ADC word ptr [0xac],DX
  00a3:0907  INC byte ptr [0x1e0]
  00a3:090b  JNZ 0x00a3:08ba
  00a3:090d  MOV AX,0xaa
  00a3:0910  MOV [0x1b4],AX
  00a3:0913  MOV word ptr [0x1b6],DS
  00a3:0917  MOV byte ptr [0x1b3],0x4
  00a3:091c  LES BX,[0x96]
  00a3:0920  PUSH ES
  00a3:0921  PUSH BX
  00a3:0922  MOV AX,0x3e9
  00a3:0925  PUSH DS
  00a3:0926  PUSH AX
  00a3:0927  MOV AX,0x41
  00a3:092a  PUSH AX
  00a3:092b  MOV AX,0x8
  00a3:092e  PUSH AX
  00a3:092f  MOV AX,0x1b3
  00a3:0932  PUSH DS
  00a3:0933  PUSH AX
  00a3:0934  CALLF 0x00e8:0922
  00a3:0939  MOV [0xd2],AX
  00a3:093c  MOV AX,0x2
  00a3:093f  POP BP
  00a3:0940  RET

FUN_00a3_0941:
  00a3:0941  PUSH BP
  00a3:0942  MOV BP,SP
  00a3:0944  MOV word ptr [0xa8],0x0
  00a3:094a  LES BX,[0x96]
  00a3:094e  PUSH ES
  00a3:094f  PUSH BX
  00a3:0950  MOV AX,0x549
  00a3:0953  PUSH DS
  00a3:0954  PUSH AX
  00a3:0955  MOV AX,0x4c
  00a3:0958  PUSH AX
  00a3:0959  CALLF 0x00e8:017f
  00a3:095e  MOV [0xd2],AX
  00a3:0961  MOV byte ptr [0x1e1],0x1
  00a3:0966  MOV AL,[0x1e1]
  00a3:0969  CMP AL,0x4
  00a3:096b  JA 0x00a3:09af
  00a3:096d  DEC AL
  00a3:096f  MOV AH,0x0
  00a3:0971  MOV BX,AX
  00a3:0973  MOV AL,byte ptr [BX + 0x499]
  00a3:0977  MOV [0x1e0],AL
  00a3:097a  MOV AH,0x0
  00a3:097c  SHL AX,0x1
  00a3:097e  PUSH AX
  00a3:097f  MOV AL,[0x1e1]
  00a3:0982  MOV CL,0x5
  00a3:0984  MUL CL
  00a3:0986  LES BX,[0x92]
  00a3:098a  POP SI
  00a3:098b  LEA CX,[BX + SI + 0x8]
  00a3:098e  MOV BX,AX
  00a3:0990  MOV word ptr [BX + 0x1b4],CX
  00a3:0994  MOV word ptr [BX + 0x1b6],ES
  00a3:0998  MOV byte ptr [BX + 0x1b3],0x2
  00a3:099d  LES BX,[0x92]
  00a3:09a1  MOV AX,word ptr ES:[BX + SI + 0x8]
  00a3:09a5  ADD word ptr [0xa8],AX
  00a3:09a9  INC byte ptr [0x1e1]
  00a3:09ad  JNZ 0x00a3:0966
  00a3:09af  MOV AX,0xa8
  00a3:09b2  MOV [0x1b4],AX
  00a3:09b5  MOV word ptr [0x1b6],DS
  00a3:09b9  MOV AL,0x2
  00a3:09bb  MOV [0x1b3],AL
  00a3:09be  LES CX,[0x92]
  00a3:09c2  MOV word ptr [0x1cd],CX
  00a3:09c6  MOV word ptr [0x1cf],ES
  00a3:09ca  MOV [0x1cc],AL
  00a3:09cd  LES BX,[0x96]
  00a3:09d1  PUSH ES
  00a3:09d2  PUSH BX
  00a3:09d3  MOV AX,0x4e9
  00a3:09d6  PUSH DS
  00a3:09d7  PUSH AX
  00a3:09d8  MOV AX,0x30
  00a3:09db  PUSH AX
  00a3:09dc  MOV AX,0x6
  00a3:09df  PUSH AX
  00a3:09e0  MOV AX,0x1b3
  00a3:09e3  PUSH DS
  00a3:09e4  PUSH AX
  00a3:09e5  CALLF 0x00e8:0922
  00a3:09ea  MOV [0xd2],AX
  00a3:09ed  MOV AX,0x0
  00a3:09f0  MOV [0xae],AX
  00a3:09f3  MOV [0xb0],AX
  00a3:09f6  MOV byte ptr [0x1e1],0x1
  00a3:09fb  MOV AL,[0x1e1]
  00a3:09fe  MOV CL,0x4
  00a3:0a00  CMP AL,CL
  00a3:0a02  JA 0x00a3:0a4f
  00a3:0a04  DEC AL
  00a3:0a06  MOV AH,0x0
  00a3:0a08  MOV BX,AX
  00a3:0a0a  MOV AL,byte ptr [BX + 0x499]
  00a3:0a0e  MOV [0x1e0],AL
  00a3:0a11  MOV AH,0x0
  00a3:0a13  SHL AX,0x1
  00a3:0a15  SHL AX,0x1
  00a3:0a17  PUSH AX
  00a3:0a18  MOV AL,[0x1e1]
  00a3:0a1b  MOV DL,0x5
  00a3:0a1d  MUL DL
  00a3:0a1f  LES BX,[0x92]
  00a3:0a23  POP SI
  00a3:0a24  LEA DX,[BX + SI + 0x1a]
  00a3:0a27  MOV BX,AX
  00a3:0a29  MOV word ptr [BX + 0x1b4],DX
  00a3:0a2d  MOV word ptr [BX + 0x1b6],ES
  00a3:0a31  MOV byte ptr [BX + 0x1b3],CL
  00a3:0a35  LES BX,[0x92]
  00a3:0a39  MOV AX,word ptr ES:[BX + SI + 0x1a]
  00a3:0a3d  MOV DX,word ptr ES:[BX + SI + 0x1c]
  00a3:0a41  ADD word ptr [0xae],AX
  00a3:0a45  ADC word ptr [0xb0],DX
  00a3:0a49  INC byte ptr [0x1e1]
  00a3:0a4d  JNZ 0x00a3:09fb
  00a3:0a4f  MOV AX,0xae
  00a3:0a52  MOV [0x1b4],AX
  00a3:0a55  MOV word ptr [0x1b6],DS
  00a3:0a59  MOV byte ptr [0x1b3],0x4
  00a3:0a5e  LES AX,[0x92]
  00a3:0a62  MOV [0x1cd],AX
  00a3:0a65  MOV word ptr [0x1cf],ES
  00a3:0a69  MOV byte ptr [0x1cc],0x2
  00a3:0a6e  LES BX,[0x96]
  00a3:0a72  PUSH ES
  00a3:0a73  PUSH BX
  00a3:0a74  MOV AX,0x519
  00a3:0a77  PUSH DS
  00a3:0a78  PUSH AX
  00a3:0a79  MOV AX,0x30
  00a3:0a7c  PUSH AX
  00a3:0a7d  MOV AX,0x6
  00a3:0a80  PUSH AX
  00a3:0a81  MOV AX,0x1b3
  00a3:0a84  PUSH DS
  00a3:0a85  PUSH AX
  00a3:0a86  CALLF 0x00e8:0922
  00a3:0a8b  MOV [0xd2],AX
  00a3:0a8e  MOV word ptr [0xa6],0x0
  00a3:0a94  LES BX,[0x96]
  00a3:0a98  PUSH ES
  00a3:0a99  PUSH BX
  00a3:0a9a  MOV AX,0x49d
  00a3:0a9d  PUSH DS
  00a3:0a9e  PUSH AX
  00a3:0a9f  MOV AX,0x4c
  00a3:0aa2  PUSH AX
  00a3:0aa3  CALLF 0x00e8:017f
  00a3:0aa8  MOV [0xd2],AX
  00a3:0aab  MOV byte ptr [0x1e0],0x1
  00a3:0ab0  MOV AL,[0x1e0]
  00a3:0ab3  MOV CL,0x5
  00a3:0ab5  CMP AL,CL
  00a3:0ab7  JA 0x00a3:0af9
  00a3:0ab9  DEC AL
  00a3:0abb  MOV AH,0x0
  00a3:0abd  MOV BX,AX
  00a3:0abf  MOV AL,byte ptr [BX + 0x494]
  00a3:0ac3  MOV [0x1e1],AL
  00a3:0ac6  MOV AH,0x0
  00a3:0ac8  SHL AX,0x1
  00a3:0aca  PUSH AX
  00a3:0acb  MOV AL,[0x1e0]
  00a3:0ace  MUL CL
  00a3:0ad0  LES BX,[0x92]
  00a3:0ad4  POP SI
  00a3:0ad5  LEA CX,[BX + SI + 0x3e]
  00a3:0ad8  MOV BX,AX
  00a3:0ada  MOV word ptr [BX + 0x1b4],CX
  00a3:0ade  MOV word ptr [BX + 0x1b6],ES
  00a3:0ae2  MOV byte ptr [BX + 0x1b3],0x2
  00a3:0ae7  LES BX,[0x92]
  00a3:0aeb  MOV AX,word ptr ES:[BX + SI + 0x3e]
  00a3:0aef  ADD word ptr [0xa6],AX
  00a3:0af3  INC byte ptr [0x1e0]
  00a3:0af7  JNZ 0x00a3:0ab0
  00a3:0af9  MOV AX,0xa6
  00a3:0afc  MOV [0x1b4],AX
  00a3:0aff  MOV word ptr [0x1b6],DS
  00a3:0b03  MOV byte ptr [0x1b3],0x2
  00a3:0b08  LES BX,[0x96]
  00a3:0b0c  PUSH ES
  00a3:0b0d  PUSH BX
  00a3:0b0e  MOV AX,0x4e9
  00a3:0b11  PUSH DS
  00a3:0b12  PUSH AX
  00a3:0b13  MOV AX,0x30
  00a3:0b16  PUSH AX
  00a3:0b17  MOV AX,0x6
  00a3:0b1a  PUSH AX
  00a3:0b1b  MOV AX,0x1b3
  00a3:0b1e  PUSH DS
  00a3:0b1f  PUSH AX
  00a3:0b20  CALLF 0x00e8:0922
  00a3:0b25  MOV [0xd2],AX
  00a3:0b28  MOV AX,0x0
  00a3:0b2b  MOV [0xaa],AX
  00a3:0b2e  MOV [0xac],AX
  00a3:0b31  MOV byte ptr [0x1e0],0x1
  00a3:0b36  MOV AL,[0x1e0]
  00a3:0b39  MOV CL,0x5
  00a3:0b3b  CMP AL,CL
  00a3:0b3d  JA 0x00a3:0b89
  00a3:0b3f  DEC AL
  00a3:0b41  MOV AH,0x0
  00a3:0b43  MOV BX,AX
  00a3:0b45  MOV AL,byte ptr [BX + 0x494]
  00a3:0b49  MOV [0x1e1],AL
  00a3:0b4c  MOV AH,0x0
  00a3:0b4e  SHL AX,0x1
  00a3:0b50  SHL AX,0x1
  00a3:0b52  PUSH AX
  00a3:0b53  MOV AL,[0x1e0]
  00a3:0b56  MUL CL
  00a3:0b58  LES BX,[0x92]
  00a3:0b5c  POP SI
  00a3:0b5d  LEA CX,[BX + SI + 0x54]
  00a3:0b60  MOV BX,AX
  00a3:0b62  MOV word ptr [BX + 0x1b4],CX
  00a3:0b66  MOV word ptr [BX + 0x1b6],ES
  00a3:0b6a  MOV byte ptr [BX + 0x1b3],0x4
  00a3:0b6f  LES BX,[0x92]
  00a3:0b73  MOV AX,word ptr ES:[BX + SI + 0x54]
  00a3:0b77  MOV DX,word ptr ES:[BX + SI + 0x56]
  00a3:0b7b  ADD word ptr [0xaa],AX
  00a3:0b7f  ADC word ptr [0xac],DX
  00a3:0b83  INC byte ptr [0x1e0]
  00a3:0b87  JNZ 0x00a3:0b36
  00a3:0b89  MOV AX,0xaa
  00a3:0b8c  MOV [0x1b4],AX
  00a3:0b8f  MOV word ptr [0x1b6],DS
  00a3:0b93  MOV byte ptr [0x1b3],0x4
  00a3:0b98  LES BX,[0x96]
  00a3:0b9c  PUSH ES
  00a3:0b9d  PUSH BX
  00a3:0b9e  MOV AX,0x519
  00a3:0ba1  PUSH DS
  00a3:0ba2  PUSH AX
  00a3:0ba3  MOV AX,0x30
  00a3:0ba6  PUSH AX
  00a3:0ba7  MOV AX,0x6
  00a3:0baa  PUSH AX
  00a3:0bab  MOV AX,0x1b3
  00a3:0bae  PUSH DS
  00a3:0baf  PUSH AX
  00a3:0bb0  CALLF 0x00e8:0922
  00a3:0bb5  MOV [0xd2],AX
  00a3:0bb8  MOV AX,0x2
  00a3:0bbb  POP BP
  00a3:0bbc  RET

FUN_00a3_0bbd:
  00a3:0bbd  PUSH BP
  00a3:0bbe  MOV BP,SP
  00a3:0bc0  LES BX,[0x96]
  00a3:0bc4  PUSH ES
  00a3:0bc5  PUSH BX
  00a3:0bc6  MOV AX,0x642
  00a3:0bc9  PUSH DS
  00a3:0bca  PUSH AX
  00a3:0bcb  MOV AX,0x26
  00a3:0bce  PUSH AX
  00a3:0bcf  CALLF 0x00e8:017f
  00a3:0bd4  MOV [0xd2],AX
  00a3:0bd7  LES BX,[0x92]
  00a3:0bdb  LEA AX,[BX + 0x14]
  00a3:0bde  MOV [0x1b9],AX
  00a3:0be1  MOV word ptr [0x1bb],ES
  00a3:0be5  MOV CL,0x2
  00a3:0be7  MOV byte ptr [0x1b8],CL
  00a3:0beb  MOV [0x1b4],AX
  00a3:0bee  MOV word ptr [0x1b6],ES
  00a3:0bf2  MOV byte ptr [0x1b3],CL
  00a3:0bf6  LES BX,[0x96]
  00a3:0bfa  PUSH ES
  00a3:0bfb  PUSH BX
  00a3:0bfc  MOV AX,0x60a
  00a3:0bff  PUSH DS
  00a3:0c00  PUSH AX
  00a3:0c01  MOV AX,0x1c
  00a3:0c04  PUSH AX
  00a3:0c05  MOV CH,0x0
  00a3:0c07  PUSH CX
  00a3:0c08  MOV AX,0x1b3
  00a3:0c0b  PUSH DS
  00a3:0c0c  PUSH AX
  00a3:0c0d  CALLF 0x00e8:0922
  00a3:0c12  MOV [0xd2],AX
  00a3:0c15  LES BX,[0x92]
  00a3:0c19  LEA AX,[BX + 0x32]
  00a3:0c1c  MOV [0x1b9],AX
  00a3:0c1f  MOV word ptr [0x1bb],ES
  00a3:0c23  MOV CL,0x4
  00a3:0c25  MOV byte ptr [0x1b8],CL
  00a3:0c29  MOV [0x1b4],AX
  00a3:0c2c  MOV word ptr [0x1b6],ES
  00a3:0c30  MOV byte ptr [0x1b3],CL
  00a3:0c34  LES BX,[0x96]
  00a3:0c38  PUSH ES
  00a3:0c39  PUSH BX
  00a3:0c3a  MOV AX,0x626
  00a3:0c3d  PUSH DS
  00a3:0c3e  PUSH AX
  00a3:0c3f  MOV AX,0x1c
  00a3:0c42  PUSH AX
  00a3:0c43  MOV AX,0x2
  00a3:0c46  PUSH AX
  00a3:0c47  MOV AX,0x1b3
  00a3:0c4a  PUSH DS
  00a3:0c4b  PUSH AX
  00a3:0c4c  CALLF 0x00e8:0922
  00a3:0c51  MOV [0xd2],AX
  00a3:0c54  LES BX,[0x96]
  00a3:0c58  PUSH ES
  00a3:0c59  PUSH BX
  00a3:0c5a  MOV AX,0x597
  00a3:0c5d  PUSH DS
  00a3:0c5e  PUSH AX
  00a3:0c5f  MOV AX,0x31
  00a3:0c62  PUSH AX
  00a3:0c63  CALLF 0x00e8:017f
  00a3:0c68  MOV [0xd2],AX
  00a3:0c6b  LES BX,[0x92]
  00a3:0c6f  LEA AX,[BX + 0x52]
  00a3:0c72  MOV [0x1b9],AX
  00a3:0c75  MOV word ptr [0x1bb],ES
  00a3:0c79  MOV AL,0x2
  00a3:0c7b  MOV [0x1b8],AL
  00a3:0c7e  LES BX,[0x92]
  00a3:0c82  LEA CX,[BX + 0x50]
  00a3:0c85  MOV word ptr [0x1be],CX
  00a3:0c89  MOV word ptr [0x1c0],ES
  00a3:0c8d  MOV [0x1bd],AL
  00a3:0c90  LES BX,[0x92]
  00a3:0c94  MOV CX,word ptr ES:[BX + 0x52]
  00a3:0c98  ADD CX,word ptr ES:[BX + 0x50]
  00a3:0c9c  MOV word ptr [0xa6],CX
  00a3:0ca0  MOV CX,0xa6
  00a3:0ca3  MOV word ptr [0x1b4],CX
  00a3:0ca7  MOV word ptr [0x1b6],DS
  00a3:0cab  MOV [0x1b3],AL
  00a3:0cae  LES BX,[0x96]
  00a3:0cb2  PUSH ES
  00a3:0cb3  PUSH BX
  00a3:0cb4  MOV AX,0x5c8
  00a3:0cb7  PUSH DS
  00a3:0cb8  PUSH AX
  00a3:0cb9  MOV AX,0x21
  00a3:0cbc  PUSH AX
  00a3:0cbd  MOV AX,0x3
  00a3:0cc0  PUSH AX
  00a3:0cc1  MOV AX,0x1b3
  00a3:0cc4  PUSH DS
  00a3:0cc5  PUSH AX
  00a3:0cc6  CALLF 0x00e8:0922
  00a3:0ccb  MOV [0xd2],AX
  00a3:0cce  LES BX,[0x92]
  00a3:0cd2  LEA AX,[BX + 0x7c]
  00a3:0cd5  MOV [0x1b9],AX
  00a3:0cd8  MOV word ptr [0x1bb],ES
  00a3:0cdc  MOV AL,0x4
  00a3:0cde  MOV [0x1b8],AL
  00a3:0ce1  LES BX,[0x92]
  00a3:0ce5  LEA CX,[BX + 0x78]
  00a3:0ce8  MOV word ptr [0x1b9],CX
  00a3:0cec  MOV word ptr [0x1bb],ES
  00a3:0cf0  MOV [0x1b8],AL
  00a3:0cf3  LES BX,[0x92]
  00a3:0cf7  MOV CX,word ptr ES:[BX + 0x7c]
  00a3:0cfb  MOV DX,word ptr ES:[BX + 0x7e]
  00a3:0cff  ADD CX,word ptr ES:[BX + 0x78]
  00a3:0d03  ADC DX,word ptr ES:[BX + 0x7a]
  00a3:0d07  MOV word ptr [0xaa],CX
  00a3:0d0b  MOV word ptr [0xac],DX
  00a3:0d0f  MOV CX,0xaa
  00a3:0d12  MOV word ptr [0x1b4],CX
  00a3:0d16  MOV word ptr [0x1b6],DS
  00a3:0d1a  MOV [0x1b3],AL
  00a3:0d1d  LES BX,[0x96]
  00a3:0d21  PUSH ES
  00a3:0d22  PUSH BX
  00a3:0d23  MOV AX,0x5e9
  00a3:0d26  PUSH DS
  00a3:0d27  PUSH AX
  00a3:0d28  MOV AX,0x21
  00a3:0d2b  PUSH AX
  00a3:0d2c  MOV AX,0x3
  00a3:0d2f  PUSH AX
  00a3:0d30  MOV AX,0x1b3
  00a3:0d33  PUSH DS
  00a3:0d34  PUSH AX
  00a3:0d35  CALLF 0x00e8:0922
  00a3:0d3a  MOV [0xd2],AX
  00a3:0d3d  LES BX,[0x96]
  00a3:0d41  PUSH ES
  00a3:0d42  PUSH BX
  00a3:0d43  MOV AX,0x668
  00a3:0d46  PUSH DS
  00a3:0d47  PUSH AX
  00a3:0d48  MOV AX,0x39
  00a3:0d4b  PUSH AX
  00a3:0d4c  CALLF 0x00e8:017f
  00a3:0d51  MOV [0xd2],AX
  00a3:0d54  MOV AX,0x2
  00a3:0d57  POP BP
  00a3:0d58  RET

FUN_00a3_0d59:
  00a3:0d59  PUSH BP
  00a3:0d5a  MOV BP,SP
  00a3:0d5c  LES BX,[BP + 0x4]
  00a3:0d5f  AND word ptr ES:[BX],0x7
  00a3:0d64  JZ 0x00a3:0d76
  00a3:0d66  LES BX,[BP + 0x8]
  00a3:0d69  PUSH ES
  00a3:0d6a  PUSH BX
  00a3:0d6b  LES BX,[BP + 0x4]
  00a3:0d6e  PUSH ES
  00a3:0d6f  PUSH BX
  00a3:0d70  CALL 0x00a3:006c
  00a3:0d73  MOV [0xda],AX
  00a3:0d76  LES BX,[BP + 0x8]
  00a3:0d79  PUSH ES
  00a3:0d7a  PUSH BX
  00a3:0d7b  LES BX,[BP + 0x4]
  00a3:0d7e  PUSH ES
  00a3:0d7f  PUSH BX
  00a3:0d80  PUSH word ptr [0xd8]
  00a3:0d84  CALL 0x00a3:0002
  00a3:0d87  MOV [0xda],AX
  00a3:0d8a  CMP AX,-0x1
  00a3:0d8d  JG 0x00a3:0d9a
  00a3:0d8f  LES BX,[BP + 0x8]
  00a3:0d92  PUSH ES
  00a3:0d93  PUSH BX
  00a3:0d94  PUSH AX
  00a3:0d95  CALLF 0x0182:0002
  00a3:0d9a  MOV AX,[0xda]
  00a3:0d9d  POP BP
  00a3:0d9e  RET 0x8

FUN_00a3_0da1:
  00a3:0da1  PUSH BP
  00a3:0da2  MOV BP,SP
  00a3:0da4  LES BX,[BP + 0x8]
  00a3:0da7  LES AX,ES:[BX + 0x2]
  00a3:0dab  MOV [0xdc],AX
  00a3:0dae  MOV word ptr [0xde],ES
  00a3:0db2  LES BX,[BP + 0x4]
  00a3:0db5  TEST word ptr ES:[BX],0x7
  00a3:0dba  JZ 0x00a3:0dd6
  00a3:0dbc  LES BX,[BP + 0x8]
  00a3:0dbf  PUSH ES
  00a3:0dc0  PUSH BX
  00a3:0dc1  LES BX,[BP + 0x4]
  00a3:0dc4  PUSH ES
  00a3:0dc5  PUSH BX
  00a3:0dc6  CALL 0x00a3:006c
  00a3:0dc9  MOV [0xe0],AX
  00a3:0dcc  LES BX,[BP + 0x4]
  00a3:0dcf  MOV word ptr ES:[BX],0x18
  00a3:0dd4  JMP 0x00a3:0e01
  00a3:0dd6  LES BX,[0xdc]
  00a3:0dda  LES BX,ES:[BX + 0x6a]
  00a3:0dde  PUSH ES
  00a3:0ddf  PUSH BX
  00a3:0de0  MOV AX,0x6a1
  00a3:0de3  PUSH DS
  00a3:0de4  PUSH AX
  00a3:0de5  MOV AX,0x28
  00a3:0de8  PUSH AX
  00a3:0de9  CALLF 0x00e8:017f
  00a3:0dee  MOV [0xe0],AX
  00a3:0df1  LES BX,[BP + 0x8]
  00a3:0df4  PUSH ES
  00a3:0df5  PUSH BX
  00a3:0df6  LES BX,[BP + 0x4]
  00a3:0df9  PUSH ES
  00a3:0dfa  PUSH BX
  00a3:0dfb  CALL 0x00a3:135b
  00a3:0dfe  MOV [0xe0],AX
  00a3:0e01  MOV AX,0x2
  00a3:0e04  POP BP
  00a3:0e05  RET 0x8

FUN_00a3_0e08:
  00a3:0e08  PUSH BP
  00a3:0e09  MOV BP,SP
  00a3:0e0b  LES BX,[BP + 0x8]
  00a3:0e0e  PUSH ES
  00a3:0e0f  PUSH BX
  00a3:0e10  LES BX,[BP + 0x4]
  00a3:0e13  PUSH ES
  00a3:0e14  PUSH BX
  00a3:0e15  PUSH word ptr [0xe2]
  00a3:0e19  CALL 0x00a3:0002
  00a3:0e1c  MOV [0xe4],AX
  00a3:0e1f  POP BP
  00a3:0e20  RET 0x8

FUN_00a3_0e23:
  00a3:0e23  PUSH BP
  00a3:0e24  MOV BP,SP
  00a3:0e26  CALLF 0x01fa:0000
  00a3:0e2b  MOV AX,0xfe70
  00a3:0e2e  POP BP
  00a3:0e2f  RET 0x4

FUN_00a3_0e32:
  00a3:0e32  PUSH BP
  00a3:0e33  MOV BP,SP
  00a3:0e35  LES BX,[BP + 0x8]
  00a3:0e38  LES BX,ES:[BX + 0x24]
  00a3:0e3c  MOV word ptr [0xe6],BX
  00a3:0e40  MOV word ptr [0xe8],ES
  00a3:0e44  MOV AX,word ptr ES:[BX + 0x2]
  00a3:0e48  MOV [0xea],AX
  00a3:0e4b  OR AX,AX
  00a3:0e4d  JNZ 0x00a3:0e7f
  00a3:0e4f  CALLF 0x01fa:0000
  00a3:0e54  LES BX,[BP + 0x8]
  00a3:0e57  LES BX,ES:[BX + 0x2]
  00a3:0e5b  MOV word ptr [0xf0],BX
  00a3:0e5f  MOV word ptr [0xf2],ES
  00a3:0e63  LES BX,ES:[BX + 0x6a]
  00a3:0e67  PUSH ES
  00a3:0e68  PUSH BX
  00a3:0e69  MOV AX,0x6c9
  00a3:0e6c  PUSH DS
  00a3:0e6d  PUSH AX
  00a3:0e6e  MOV AX,0x24
  00a3:0e71  PUSH AX
  00a3:0e72  CALLF 0x00e8:017f
  00a3:0e77  MOV [0xf4],AX
  00a3:0e7a  MOV AX,0x2
  00a3:0e7d  JMP 0x00a3:0ef1
  00a3:0e7f  CALLF 0x01f0:0000
  00a3:0e84  MOV word ptr [0xf0],BX
  00a3:0e88  MOV word ptr [0xf2],ES
  00a3:0e8c  MOV AX,ES
  00a3:0e8e  OR AX,BX
  00a3:0e90  JNZ 0x00a3:0e97
  00a3:0e92  MOV AX,0xfe15
  00a3:0e95  JMP 0x00a3:0ef1
  00a3:0e97  LES BX,[BP + 0x8]
  00a3:0e9a  PUSH ES
  00a3:0e9b  PUSH BX
  00a3:0e9c  LES BX,[BP + 0x4]
  00a3:0e9f  PUSH ES
  00a3:0ea0  PUSH BX
  00a3:0ea1  CALL 0x00a3:135b
  00a3:0ea4  MOV [0xf4],AX
  00a3:0ea7  CMP AX,-0x1
  00a3:0eaa  JLE 0x00a3:0ef1
  00a3:0eac  LES BX,[0xe6]
  00a3:0eb0  PUSH ES
  00a3:0eb1  PUSH BX
  00a3:0eb2  CALLF 0x0184:0002
  00a3:0eb7  LES SI,[0xe6]
  00a3:0ebb  MOV DI,word ptr ES:[SI + 0x6]
  00a3:0ebf  MOV BX,SI
  00a3:0ec1  LEA AX,[BX + DI + 0x8]
  00a3:0ec4  PUSH ES
  00a3:0ec5  PUSH AX
  00a3:0ec6  PUSH word ptr [0xea]
  00a3:0eca  LES BX,[0xf0]
  00a3:0ece  PUSH ES
  00a3:0ecf  PUSH BX
  00a3:0ed0  MOV AX,0x2
  00a3:0ed3  PUSH AX
  00a3:0ed4  LES BX,[BP + 0x4]
  00a3:0ed7  LEA AX,[BX + 0x16]
  00a3:0eda  PUSH ES
  00a3:0edb  PUSH AX
  00a3:0edc  CALLF 0x01ea:0177
  00a3:0ee1  MOV [0xf4],AX
  00a3:0ee4  CMP AX,-0x1
  00a3:0ee7  JG 0x00a3:0eee
  00a3:0ee9  MOV AX,0xfe16
  00a3:0eec  JMP 0x00a3:0ef1
  00a3:0eee  MOV AX,[0xf4]
  00a3:0ef1  POP BP
  00a3:0ef2  RET 0x8

FUN_00a3_0ef5:
  00a3:0ef5  PUSH BP
  00a3:0ef6  MOV BP,SP
  00a3:0ef8  LES BX,[BP + 0x8]
  00a3:0efb  LES AX,ES:[BX + 0x2]
  00a3:0eff  MOV [0xf6],AX
  00a3:0f02  MOV word ptr [0xf8],ES
  00a3:0f06  LES BX,[BP + 0x8]
  00a3:0f09  LES BX,ES:[BX + 0x24]
  00a3:0f0d  MOV word ptr [0xfa],BX
  00a3:0f11  MOV word ptr [0xfc],ES
  00a3:0f15  LES BX,[0xf6]
  00a3:0f19  MOV AL,byte ptr ES:[BX + 0x28]
  00a3:0f1d  MOV [0x1e2],AL
  00a3:0f20  CMP AL,0x5
  00a3:0f22  JNZ 0x00a3:0f44
  00a3:0f24  LES BX,[0xfa]
  00a3:0f28  PUSH word ptr ES:[BX + 0x2]
  00a3:0f2c  MOV SI,word ptr ES:[BX + 0x6]
  00a3:0f30  LEA AX,[BX + SI + 0x8]
  00a3:0f33  PUSH ES
  00a3:0f34  PUSH AX
  00a3:0f35  MOV AX,0x106
  00a3:0f38  PUSH DS
  00a3:0f39  PUSH AX
  00a3:0f3a  CALLF 0x01e6:0002
  00a3:0f3f  CMP AX,-0x1
  00a3:0f42  JLE 0x00a3:0f7e
  00a3:0f44  LES BX,[BP + 0x8]
  00a3:0f47  PUSH ES
  00a3:0f48  PUSH BX
  00a3:0f49  LES BX,[0xf6]
  00a3:0f4d  LEA AX,[BX + 0x20]
  00a3:0f50  PUSH ES
  00a3:0f51  PUSH AX
  00a3:0f52  PUSH word ptr [0x1e2]
  00a3:0f56  MOV AX,0x0
  00a3:0f59  MOV DX,AX
  00a3:0f5b  PUSH DX
  00a3:0f5c  PUSH AX
  00a3:0f5d  MOV AX,0xfe
  00a3:0f60  PUSH DS
  00a3:0f61  PUSH AX
  00a3:0f62  MOV AX,0x102
  00a3:0f65  PUSH DS
  00a3:0f66  PUSH AX
  00a3:0f67  MOV AL,0xff
  00a3:0f69  PUSH AX
  00a3:0f6a  CALLF 0x014c:0267
  00a3:0f6f  MOV [0x110],AX
  00a3:0f72  CMP AX,-0x1
  00a3:0f75  JG 0x00a3:0fa4
  00a3:0f77  CMP byte ptr [0x1e2],0x0
  00a3:0f7c  JZ 0x00a3:0f84
  00a3:0f7e  MOV AX,0xfedb
  00a3:0f81  JMP 0x00a3:1038
  00a3:0f84  MOV AX,0x0
  00a3:0f87  MOV DX,AX
  00a3:0f89  LES BX,[BP + 0x4]
  00a3:0f8c  MOV word ptr ES:[BX + 0x2],AX
  00a3:0f90  MOV word ptr ES:[BX + 0x4],DX
  00a3:0f94  MOV word ptr ES:[BX + 0x6],AX
  00a3:0f98  MOV word ptr ES:[BX + 0x8],DX
  00a3:0f9c  MOV byte ptr ES:[BX + 0x1a],0x0
  00a3:0fa1  JMP 0x00a3:1035
  00a3:0fa4  LES BX,[BP + 0x8]
  00a3:0fa7  PUSH ES
  00a3:0fa8  PUSH BX
  00a3:0fa9  LES BX,[BP + 0x4]
  00a3:0fac  PUSH ES
  00a3:0fad  PUSH BX
  00a3:0fae  CALL 0x00a3:135b
  00a3:0fb1  MOV [0x110],AX
  00a3:0fb4  LES BX,[BP + 0x4]
  00a3:0fb7  CMP byte ptr ES:[BX + 0x1a],0xff
  00a3:0fbc  JNZ 0x00a3:0fd5
  00a3:0fbe  LES BX,[BP + 0x8]
  00a3:0fc1  PUSH ES
  00a3:0fc2  PUSH BX
  00a3:0fc3  LES BX,[BP + 0x4]
  00a3:0fc6  LES BX,ES:[BX + 0x2]
  00a3:0fca  PUSH ES
  00a3:0fcb  PUSH BX
  00a3:0fcc  MOV AX,0x0
  00a3:0fcf  PUSH AX
  00a3:0fd0  CALLF 0x0100:0002
  00a3:0fd5  LES AX,[0x102]
  00a3:0fd9  PUSH ES
  00a3:0fda  LES BX,[BP + 0x4]
  00a3:0fdd  MOV word ptr ES:[BX + 0x6],AX
  00a3:0fe1  POP DX
  00a3:0fe2  MOV word ptr ES:[BX + 0x8],DX
  00a3:0fe6  PUSH ES
  00a3:0fe7  LES AX,[0xfe]
  00a3:0feb  PUSH ES
  00a3:0fec  MOV ES,word ptr [BP + -0x2]
  00a3:0fef  MOV word ptr ES:[BX + 0x2],AX
  00a3:0ff3  POP DX
  00a3:0ff4  MOV word ptr ES:[BX + 0x4],DX
  00a3:0ff8  LES BX,[BP + 0x8]
  00a3:0ffb  PUSH ES
  00a3:0ffc  PUSH BX
  00a3:0ffd  PUSH DX
  00a3:0ffe  PUSH AX
  00a3:0fff  MOV AX,0x4000
  00a3:1002  PUSH AX
  00a3:1003  CALLF 0x0100:0002
  00a3:1008  MOV AL,0xff
  00a3:100a  LES BX,[BP + 0x4]
  00a3:100d  MOV byte ptr ES:[BX + 0x1a],AL
  00a3:1011  MOV byte ptr ES:[BX + 0x1b],AL
  00a3:1015  MOV AL,0x4
  00a3:1017  MOV [0x1e3],AL
  00a3:101a  MOV [0x1e8],AL
  00a3:101d  LEA AX,[BX + 0x6]
  00a3:1020  MOV [0x1e4],AX
  00a3:1023  MOV word ptr [0x1e6],ES
  00a3:1027  LES BX,[BP + 0x4]
  00a3:102a  LEA AX,[BX + 0x2]
  00a3:102d  MOV [0x1e9],AX
  00a3:1030  MOV word ptr [0x1eb],ES
  00a3:1034  POP CX
  00a3:1035  MOV AX,0x2
  00a3:1038  POP BP
  00a3:1039  RET 0x8

FUN_00a3_103c:
  00a3:103c  PUSH BP
  00a3:103d  MOV BP,SP
  00a3:103f  LES BX,[BP + 0x8]
  00a3:1042  LES AX,ES:[BX + 0x24]
  00a3:1046  MOV [0x11c],AX
  00a3:1049  MOV word ptr [0x11e],ES
  00a3:104d  LES BX,[BP + 0x8]
  00a3:1050  LES AX,ES:[BX + 0x2]
  00a3:1054  MOV [0x120],AX
  00a3:1057  MOV word ptr [0x122],ES
  00a3:105b  LES BX,[0x11c]
  00a3:105f  PUSH ES
  00a3:1060  PUSH BX
  00a3:1061  CALLF 0x0184:0002
  00a3:1066  LES BX,[0x11c]
  00a3:106a  MOV SI,word ptr ES:[BX + 0x6]
  00a3:106e  LEA SI,[BX + SI + 0x8]
  00a3:1071  MOV DI,0x7a9
  00a3:1074  MOV CX,0x1
  00a3:1077  PUSH DS
  00a3:1078  PUSH ES
  00a3:1079  MOV ES,word ptr [BP + -0x2]
  00a3:107c  POP DS
  00a3:107d  CLD
  00a3:107e  MOV DX,CX
  00a3:1080  JCXZ 0x00a3:1088
  00a3:1082  CMPSB.REPE ES:DI,SI
  00a3:1084  JZ 0x00a3:107e
  00a3:1086  SUB DX,CX
  00a3:1088  DEC DX
  00a3:1089  POP DS
  00a3:108a  CMP DX,-0x1
  00a3:108d  JNZ 0x00a3:1099
  00a3:108f  LES BX,[BP + 0x4]
  00a3:1092  OR word ptr ES:[BX],0x4
  00a3:1097  JMP 0x00a3:10fd
  00a3:1099  LES BX,[0x11c]
  00a3:109d  MOV SI,word ptr ES:[BX + 0x6]
  00a3:10a1  LEA SI,[BX + SI + 0x8]
  00a3:10a4  MOV DI,0x7aa
  00a3:10a7  MOV CX,0x1
  00a3:10aa  PUSH DS
  00a3:10ab  PUSH ES
  00a3:10ac  MOV ES,word ptr [BP + -0x2]
  00a3:10af  POP DS
  00a3:10b0  CLD
  00a3:10b1  MOV DX,CX
  00a3:10b3  JCXZ 0x00a3:10bb
  00a3:10b5  CMPSB.REPE ES:DI,SI
  00a3:10b7  JZ 0x00a3:10b1
  00a3:10b9  SUB DX,CX
  00a3:10bb  DEC DX
  00a3:10bc  POP DS
  00a3:10bd  CMP DX,-0x1
  00a3:10c0  JNZ 0x00a3:10cc
  00a3:10c2  LES BX,[BP + 0x4]
  00a3:10c5  OR word ptr ES:[BX],0x2
  00a3:10ca  JMP 0x00a3:1130
  00a3:10cc  LES BX,[0x11c]
  00a3:10d0  MOV SI,word ptr ES:[BX + 0x6]
  00a3:10d4  LEA SI,[BX + SI + 0x8]
  00a3:10d7  MOV DI,0x7ab
  00a3:10da  MOV CX,0x1
  00a3:10dd  PUSH DS
  00a3:10de  PUSH ES
  00a3:10df  MOV ES,word ptr [BP + -0x2]
  00a3:10e2  POP DS
  00a3:10e3  CLD
  00a3:10e4  MOV DX,CX
  00a3:10e6  JCXZ 0x00a3:10ee
  00a3:10e8  CMPSB.REPE ES:DI,SI
  00a3:10ea  JZ 0x00a3:10e4
  00a3:10ec  SUB DX,CX
  00a3:10ee  DEC DX
  00a3:10ef  POP DS
  00a3:10f0  CMP DX,-0x1
  00a3:10f3  JNZ 0x00a3:10ff
  00a3:10f5  LES BX,[BP + 0x4]
  00a3:10f8  OR word ptr ES:[BX],0x1
  00a3:10fd  JMP 0x00a3:10ca
  00a3:10ff  LES BX,[0x11c]
  00a3:1103  MOV SI,word ptr ES:[BX + 0x6]
  00a3:1107  LEA SI,[BX + SI + 0x8]
  00a3:110a  MOV DI,0x7ac
  00a3:110d  MOV CX,0x1
  00a3:1110  PUSH DS
  00a3:1111  PUSH ES
  00a3:1112  MOV ES,word ptr [BP + -0x2]
  00a3:1115  POP DS
  00a3:1116  CLD
  00a3:1117  MOV DX,CX
  00a3:1119  JCXZ 0x00a3:1121
  00a3:111b  CMPSB.REPE ES:DI,SI
  00a3:111d  JZ 0x00a3:1117
  00a3:111f  SUB DX,CX
  00a3:1121  DEC DX
  00a3:1122  POP DS
  00a3:1123  CMP DX,-0x1
  00a3:1126  JNZ 0x00a3:1132
  00a3:1128  LES BX,[BP + 0x4]
  00a3:112b  MOV word ptr ES:[BX],0x1f
  00a3:1130  JMP 0x00a3:1193
  00a3:1132  LES BX,[0x11c]
  00a3:1136  MOV SI,word ptr ES:[BX + 0x6]
  00a3:113a  LEA SI,[BX + SI + 0x8]
  00a3:113d  MOV DI,0x7ad
  00a3:1140  MOV CX,0x1
  00a3:1143  PUSH DS
  00a3:1144  PUSH ES
  00a3:1145  MOV ES,word ptr [BP + -0x2]
  00a3:1148  POP DS
  00a3:1149  CLD
  00a3:114a  MOV DX,CX
  00a3:114c  JCXZ 0x00a3:1154
  00a3:114e  CMPSB.REPE ES:DI,SI
  00a3:1150  JZ 0x00a3:114a
  00a3:1152  SUB DX,CX
  00a3:1154  DEC DX
  00a3:1155  POP DS
  00a3:1156  CMP DX,-0x1
  00a3:1159  JZ 0x00a3:118b
  00a3:115b  CALLF 0x01fa:0000
  00a3:1160  LES BX,[0x120]
  00a3:1164  LES BX,ES:[BX + 0x6a]
  00a3:1168  PUSH ES
  00a3:1169  PUSH BX
  00a3:116a  MOV AX,0x61
  00a3:116d  PUSH AX
  00a3:116e  MOV AX,0x124
  00a3:1171  PUSH DS
  00a3:1172  PUSH AX
  00a3:1173  MOV AX,0x748
  00a3:1176  PUSH DS
  00a3:1177  PUSH AX
  00a3:1178  CALLF 0x01f4:002d
  00a3:117d  MOV [0x11a],AX
  00a3:1180  CMP AX,-0x1
  00a3:1183  JG 0x00a3:118b
  00a3:1185  MOV AX,0xfeb2
  00a3:1188  JMP 0x00a3:122a
  00a3:118b  LES BX,[BP + 0x4]
  00a3:118e  MOV word ptr ES:[BX],0x18
  00a3:1193  LES BX,[BP + 0x4]
  00a3:1196  TEST word ptr ES:[BX],0x7
  00a3:119b  JZ 0x00a3:120a
  00a3:119d  LES BX,[0x120]
  00a3:11a1  LES BX,ES:[BX + 0x6a]
  00a3:11a5  PUSH ES
  00a3:11a6  PUSH BX
  00a3:11a7  MOV AX,0x6ed
  00a3:11aa  PUSH DS
  00a3:11ab  PUSH AX
  00a3:11ac  MOV AX,0x13
  00a3:11af  PUSH AX
  00a3:11b0  CALLF 0x00e8:015b
  00a3:11b5  MOV [0x11a],AX
  00a3:11b8  LES BX,[BP + 0x4]
  00a3:11bb  TEST word ptr ES:[BX],0x1
  00a3:11c0  JZ 0x00a3:11dd
  00a3:11c2  LES BX,[0x120]
  00a3:11c6  LES BX,ES:[BX + 0x6a]
  00a3:11ca  PUSH ES
  00a3:11cb  PUSH BX
  00a3:11cc  MOV AX,0x700
  00a3:11cf  PUSH DS
  00a3:11d0  PUSH AX
  00a3:11d1  MOV AX,0x13
  00a3:11d4  PUSH AX
  00a3:11d5  CALLF 0x00e8:015b
  00a3:11da  MOV [0x11a],AX
  00a3:11dd  LES BX,[BP + 0x4]
  00a3:11e0  TEST word ptr ES:[BX],0x2
  00a3:11e5  JZ 0x00a3:1202
  00a3:11e7  LES BX,[0x120]
  00a3:11eb  LES BX,ES:[BX + 0x6a]
  00a3:11ef  PUSH ES
  00a3:11f0  PUSH BX
  00a3:11f1  MOV AX,0x713
  00a3:11f4  PUSH DS
  00a3:11f5  PUSH AX
  00a3:11f6  MOV AX,0x17
  00a3:11f9  PUSH AX
  00a3:11fa  CALLF 0x00e8:015b
  00a3:11ff  MOV [0x11a],AX
  00a3:1202  LES BX,[BP + 0x4]
  00a3:1205  TEST word ptr ES:[BX],0x4
  00a3:120a  JZ 0x00a3:1227
  00a3:120c  LES BX,[0x120]
  00a3:1210  LES BX,ES:[BX + 0x6a]
  00a3:1214  PUSH ES
  00a3:1215  PUSH BX
  00a3:1216  MOV AX,0x72a
  00a3:1219  PUSH DS
  00a3:121a  PUSH AX
  00a3:121b  MOV AX,0x1e
  00a3:121e  PUSH AX
  00a3:121f  CALLF 0x00e8:015b
  00a3:1224  MOV [0x11a],AX
  00a3:1227  MOV AX,0x2
  00a3:122a  POP BP
  00a3:122b  RET 0x8

FUN_00a3_122e:
  00a3:122e  PUSH BP
  00a3:122f  MOV BP,SP
  00a3:1231  LES BX,[BP + 0x8]
  00a3:1234  LES AX,ES:[BX + 0x2]
  00a3:1238  MOV [0x12a],AX
  00a3:123b  MOV word ptr [0x12c],ES
  00a3:123f  LES BX,[BP + 0x4]
  00a3:1242  MOV AX,word ptr ES:[BX + 0x18]
  00a3:1246  OR AX,word ptr ES:[BX + 0x16]
  00a3:124a  JNZ 0x00a3:1267
  00a3:124c  MOV AL,0x3
  00a3:124e  PUSH AX
  00a3:124f  LEA AX,[BX + 0x16]
  00a3:1252  PUSH ES
  00a3:1253  PUSH AX
  00a3:1254  CALLF 0x01f0:0012
  00a3:1259  MOV [0x12e],AX
  00a3:125c  CMP AX,-0x1
  00a3:125f  JG 0x00a3:1267
  00a3:1261  MOV AX,0xfe15
  00a3:1264  JMP 0x00a3:1357
  00a3:1267  LES BX,[BP + 0x4]
  00a3:126a  MOV AX,word ptr ES:[BX + 0x14]
  00a3:126e  OR AX,word ptr ES:[BX + 0x12]
  00a3:1272  JZ 0x00a3:1277
  00a3:1274  JMP 0x00a3:1338
  00a3:1277  LES BX,[BP + 0x8]
  00a3:127a  PUSH ES
  00a3:127b  PUSH BX
  00a3:127c  LES BX,[0x12a]
  00a3:1280  LEA AX,[BX + 0xa2]
  00a3:1284  PUSH ES
  00a3:1285  PUSH AX
  00a3:1286  CALLF 0x0085:00e2
  00a3:128b  MOV [0x12e],AX
  00a3:128e  CMP AX,-0x1
  00a3:1291  JG 0x00a3:129e
  00a3:1293  LES BX,[BP + 0x8]
  00a3:1296  PUSH ES
  00a3:1297  PUSH BX
  00a3:1298  PUSH AX
  00a3:1299  CALLF 0x0182:0002
  00a3:129e  LES BX,[BP + 0x8]
  00a3:12a1  PUSH ES
  00a3:12a2  PUSH BX
  00a3:12a3  LES BX,[BP + 0x4]
  00a3:12a6  LES BX,ES:[BX + 0x16]
  00a3:12aa  PUSH ES
  00a3:12ab  PUSH BX
  00a3:12ac  MOV AX,0x1ed
  00a3:12af  PUSH DS
  00a3:12b0  PUSH AX
  00a3:12b1  CALLF 0x0087:028a
  00a3:12b6  MOV [0x12e],AX
  00a3:12b9  CMP AX,-0x1
  00a3:12bc  JLE 0x00a3:1264
  00a3:12be  CMP byte ptr [0x1ed],0xff
  00a3:12c3  JNZ 0x00a3:1300
  00a3:12c5  LES BX,[BP + 0x8]
  00a3:12c8  PUSH ES
  00a3:12c9  PUSH BX
  00a3:12ca  MOV AX,0x0
  00a3:12cd  PUSH DS
  00a3:12ce  PUSH AX
  00a3:12cf  CALLF 0x0085:040b
  00a3:12d4  MOV [0x12e],AX
  00a3:12d7  CMP AX,-0x1
  00a3:12da  JLE 0x00a3:1357
  00a3:12dc  LES BX,[BP + 0x8]
  00a3:12df  PUSH ES
  00a3:12e0  PUSH BX
  00a3:12e1  LES BX,[BP + 0x4]
  00a3:12e4  LEA AX,[BX + 0x12]
  00a3:12e7  PUSH ES
  00a3:12e8  PUSH AX
  00a3:12e9  CALLF 0x0087:0002
  00a3:12ee  MOV [0x12e],AX
  00a3:12f1  CMP AX,-0x1
  00a3:12f4  JLE 0x00a3:132b
  00a3:12f6  LES BX,[BP + 0x4]
  00a3:12f9  MOV byte ptr ES:[BX + 0x1b],0x0
  00a3:12fe  JMP 0x00a3:1338
  00a3:1300  MOV AL,0x0
  00a3:1302  MOV DI,0x0
  00a3:1305  MOV CX,0x6
  00a3:1308  PUSH DS
  00a3:1309  POP ES
  00a3:130a  CLD
  00a3:130b  STOSB.REP ES:DI
  00a3:130d  LES BX,[BP + 0x4]
  00a3:1310  LES BX,ES:[BX + 0x16]
  00a3:1314  PUSH ES
  00a3:1315  PUSH BX
  00a3:1316  LES BX,[BP + 0x4]
  00a3:1319  LEA AX,[BX + 0x12]
  00a3:131c  PUSH ES
  00a3:131d  PUSH AX
  00a3:131e  CALLF 0x01f4:0063
  00a3:1323  MOV [0x12e],AX
  00a3:1326  CMP AX,-0x1
  00a3:1329  JG 0x00a3:1330
  00a3:132b  MOV AX,0xfeb4
  00a3:132e  JMP 0x00a3:1357
  00a3:1330  LES BX,[BP + 0x4]
  00a3:1333  MOV byte ptr ES:[BX + 0x1b],0xff
  00a3:1338  LES BX,[BP + 0x4]
  00a3:133b  CMP byte ptr ES:[BX + 0x1b],0x0
  00a3:1340  JNZ 0x00a3:1354
  00a3:1342  LES BX,[BP + 0x8]
  00a3:1345  PUSH ES
  00a3:1346  PUSH BX
  00a3:1347  CALLF 0x0087:0319
  00a3:134c  MOV [0x12e],AX
  00a3:134f  CMP AX,-0x1
  00a3:1352  JLE 0x00a3:1357
  00a3:1354  MOV AX,0x2
  00a3:1357  POP BP
  00a3:1358  RET 0x8

FUN_00a3_135b:
  00a3:135b  PUSH BP
  00a3:135c  MOV BP,SP
  00a3:135e  LES BX,[BP + 0x8]
  00a3:1361  LES AX,ES:[BX + 0x2]
  00a3:1365  MOV [0x130],AX
  00a3:1368  MOV word ptr [0x132],ES
  00a3:136c  LES BX,[BP + 0x4]
  00a3:136f  LES AX,ES:[BX + 0x12]
  00a3:1373  MOV DI,ES
  00a3:1375  OR DI,AX
  00a3:1377  JZ 0x00a3:1393
  00a3:1379  PUSH ES
  00a3:137a  PUSH AX
  00a3:137b  CALLF 0x01f4:006c
  00a3:1380  MOV [0x134],AX
  00a3:1383  MOV AX,0x0
  00a3:1386  MOV DX,AX
  00a3:1388  LES BX,[BP + 0x4]
  00a3:138b  MOV word ptr ES:[BX + 0x12],AX
  00a3:138f  MOV word ptr ES:[BX + 0x14],DX
  00a3:1393  LES BX,[BP + 0x4]
  00a3:1396  CMP byte ptr ES:[BX + 0x1b],0x0
  00a3:139b  JZ 0x00a3:13a0
  00a3:139d  JMP 0x00a3:1435
  00a3:13a0  LES BX,[BP + 0x8]
  00a3:13a3  PUSH ES
  00a3:13a4  PUSH BX
  00a3:13a5  CALLF 0x0089:0002
  00a3:13aa  MOV [0x134],AX
  00a3:13ad  CMP AX,-0x1
  00a3:13b0  JG 0x00a3:13bd
  00a3:13b2  LES BX,[BP + 0x8]
  00a3:13b5  PUSH ES
  00a3:13b6  PUSH BX
  00a3:13b7  PUSH AX
  00a3:13b8  CALLF 0x0182:0002
  00a3:13bd  LES BX,[BP + 0x8]
  00a3:13c0  PUSH ES
  00a3:13c1  PUSH BX
  00a3:13c2  LES BX,[0x130]
  00a3:13c6  LEA AX,[BX + 0xa2]
  00a3:13ca  PUSH ES
  00a3:13cb  PUSH AX
  00a3:13cc  CALLF 0x0085:022b
  00a3:13d1  MOV [0x134],AX
  00a3:13d4  CMP AX,-0x1
  00a3:13d7  JG 0x00a3:13e4
  00a3:13d9  LES BX,[BP + 0x8]
  00a3:13dc  PUSH ES
  00a3:13dd  PUSH BX
  00a3:13de  PUSH AX
  00a3:13df  CALLF 0x0182:0002
  00a3:13e4  LES BX,[BP + 0x8]
  00a3:13e7  PUSH ES
  00a3:13e8  PUSH BX
  00a3:13e9  MOV AX,0x0
  00a3:13ec  PUSH DS
  00a3:13ed  PUSH AX
  00a3:13ee  MOV AX,0x1ee
  00a3:13f1  PUSH DS
  00a3:13f2  PUSH AX
  00a3:13f3  CALLF 0x0085:050b
  00a3:13f8  MOV [0x134],AX
  00a3:13fb  CMP AX,-0x1
  00a3:13fe  JG 0x00a3:140b
  00a3:1400  LES BX,[BP + 0x8]
  00a3:1403  PUSH ES
  00a3:1404  PUSH BX
  00a3:1405  PUSH AX
  00a3:1406  CALLF 0x0182:0002
  00a3:140b  MOV AL,0x0
  00a3:140d  MOV DI,0x0
  00a3:1410  MOV CX,0x6
  00a3:1413  PUSH DS
  00a3:1414  POP ES
  00a3:1415  CLD
  00a3:1416  STOSB.REP ES:DI
  00a3:1418  LES BX,[BP + 0x8]
  00a3:141b  PUSH ES
  00a3:141c  PUSH BX
  00a3:141d  CALLF 0x0089:04c0
  00a3:1422  MOV [0x134],AX
  00a3:1425  CMP AX,-0x1
  00a3:1428  JG 0x00a3:1435
  00a3:142a  LES BX,[BP + 0x8]
  00a3:142d  PUSH ES
  00a3:142e  PUSH BX
  00a3:142f  PUSH AX
  00a3:1430  CALLF 0x0182:0002
  00a3:1435  LES BX,[BP + 0x4]
  00a3:1438  MOV byte ptr ES:[BX + 0x1b],0xff
  00a3:143d  MOV AX,0x2
  00a3:1440  POP BP
  00a3:1441  RET 0x8

DEVALI_29_MAR_84_1444:
  00a3:1444  PUSH DS
  00a3:1445  MOV DS,word ptr CS:[0x0]
  00a3:144a  PUSH BP
  00a3:144b  MOV BP,SP
  00a3:144d  MOV word ptr [0x136],0x7
  00a3:1453  MOV AX,0x0
  00a3:1456  MOV DX,AX
  00a3:1458  MOV [0x138],AX
  00a3:145b  MOV word ptr [0x13a],DX
  00a3:145f  MOV [0x13c],AX
  00a3:1462  MOV word ptr [0x13e],DX
  00a3:1466  MOV [0x148],AX
  00a3:1469  MOV word ptr [0x14a],DX
  00a3:146d  MOV byte ptr [0x150],0x0
  00a3:1472  MOV byte ptr [0x151],0xff
  00a3:1477  MOV [0x14c],AX
  00a3:147a  MOV word ptr [0x14e],DX
  00a3:147e  MOV [0x140],AX
  00a3:1481  MOV word ptr [0x142],DX
  00a3:1485  LES BX,[BP + 0x8]
  00a3:1488  PUSH ES
  00a3:1489  PUSH BX
  00a3:148a  MOV AX,0x136
  00a3:148d  PUSH DS
  00a3:148e  PUSH AX
  00a3:148f  CALL 0x00a3:006c
  00a3:1492  MOV [0x152],AX
  00a3:1495  LES BX,[BP + 0x8]
  00a3:1498  PUSH ES
  00a3:1499  PUSH BX
  00a3:149a  MOV AX,0x136
  00a3:149d  PUSH DS
  00a3:149e  PUSH AX
  00a3:149f  PUSH word ptr [0x154]
  00a3:14a3  CALL 0x00a3:0002
  00a3:14a6  MOV [0x156],AX
  00a3:14a9  MOV AX,[0x152]
  00a3:14ac  CMP AX,-0x1
  00a3:14af  JLE 0x00a3:14b4
  00a3:14b1  MOV AX,[0x156]
  00a3:14b4  POP BP
  00a3:14b5  POP DS
  00a3:14b6  RETF 0x4

DEVALI_29_MAR_84_14b9:
  00a3:14b9  PUSH DS
  00a3:14ba  MOV DS,word ptr CS:[0x0]
  00a3:14bf  PUSH BP
  00a3:14c0  MOV BP,SP
  00a3:14c2  LES BX,[BP + 0x8]
  00a3:14c5  LES AX,ES:[BX + 0x2]
  00a3:14c9  MOV [0x158],AX
  00a3:14cc  MOV word ptr [0x15a],ES
  00a3:14d0  MOV AL,0x0
  00a3:14d2  MOV DI,0x160
  00a3:14d5  MOV CX,0x1c
  00a3:14d8  PUSH DS
  00a3:14d9  POP ES
  00a3:14da  CLD
  00a3:14db  STOSB.REP ES:DI
  00a3:14dd  MOV word ptr [0x160],0x1f
  00a3:14e3  MOV AX,0x0
  00a3:14e6  MOV DX,AX
  00a3:14e8  MOV [0x162],AX
  00a3:14eb  MOV word ptr [0x164],DX
  00a3:14ef  MOV [0x166],AX
  00a3:14f2  MOV word ptr [0x168],DX
  00a3:14f6  MOV [0x172],AX
  00a3:14f9  MOV word ptr [0x174],DX
  00a3:14fd  MOV byte ptr [0x17a],0x0
  00a3:1502  MOV byte ptr [0x17b],0xff
  00a3:1507  MOV [0x176],AX
  00a3:150a  MOV word ptr [0x178],DX
  00a3:150e  MOV [0x16a],AX
  00a3:1511  MOV word ptr [0x16c],DX
  00a3:1515  LES BX,[BP + 0x8]
  00a3:1518  PUSH ES
  00a3:1519  PUSH BX
  00a3:151a  CALLF 0x004b:0a1c
  00a3:151f  MOV AH,0x0
  00a3:1521  SHL AX,0x1
  00a3:1523  MOV BX,AX
  00a3:1525  JMP word ptr CS:[BX + 0x152a]
  00a3:153e  LES BX,[BP + 0x8]
  00a3:1541  PUSH ES
  00a3:1542  PUSH BX
  00a3:1543  MOV AX,0x160
  00a3:1546  PUSH DS
  00a3:1547  PUSH AX
  00a3:1548  CALL 0x00a3:0ef5
  00a3:154b  JMP 0x00a3:15a6
  00a3:154d  LES BX,[BP + 0x8]
  00a3:1550  PUSH ES
  00a3:1551  PUSH BX
  00a3:1552  MOV AX,0x160
  00a3:1555  PUSH DS
  00a3:1556  PUSH AX
  00a3:1557  CALL 0x00a3:0e32
  00a3:155a  JMP 0x00a3:15a6
  00a3:155c  LES BX,[BP + 0x8]
  00a3:155f  PUSH ES
  00a3:1560  PUSH BX
  00a3:1561  MOV AX,0x160
  00a3:1564  PUSH DS
  00a3:1565  PUSH AX
  00a3:1566  CALL 0x00a3:0da1
  00a3:1569  JMP 0x00a3:15a6
  00a3:156b  LES BX,[BP + 0x8]
  00a3:156e  PUSH ES
  00a3:156f  PUSH BX
  00a3:1570  MOV AX,0x160
  00a3:1573  PUSH DS
  00a3:1574  PUSH AX
  00a3:1575  CALL 0x00a3:0d59
  00a3:1578  JMP 0x00a3:1587
  00a3:157a  LES BX,[BP + 0x8]
  00a3:157d  PUSH ES
  00a3:157e  PUSH BX
  00a3:157f  MOV AX,0x160
  00a3:1582  PUSH DS
  00a3:1583  PUSH AX
  00a3:1584  CALL 0x00a3:0e08
  00a3:1587  MOV [0x1ac],AX
  00a3:158a  POP BP
  00a3:158b  POP DS
  00a3:158c  RETF 0x4
  00a3:158f  LES BX,[BP + 0x8]
  00a3:1592  PUSH ES
  00a3:1593  PUSH BX
  00a3:1594  CALL 0x00a3:0e23
  00a3:1597  JMP 0x00a3:15a6
  00a3:1599  LES BX,[BP + 0x8]
  00a3:159c  PUSH ES
  00a3:159d  PUSH BX
  00a3:159e  MOV AX,0x160
  00a3:15a1  PUSH DS
  00a3:15a2  PUSH AX
  00a3:15a3  CALL 0x00a3:103c
  00a3:15a6  MOV [0x1ac],AX
  00a3:15a9  MOV AX,[0x1ac]
  00a3:15ac  CMP AX,-0x1
  00a3:15af  JG 0x00a3:15bc
  00a3:15b1  LES BX,[BP + 0x8]
  00a3:15b4  PUSH ES
  00a3:15b5  PUSH BX
  00a3:15b6  PUSH AX
  00a3:15b7  CALLF 0x0182:0002
  00a3:15bc  JMP 0x00a3:1515
